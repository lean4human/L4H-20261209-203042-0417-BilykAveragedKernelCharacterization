import Mathlib

/-! The spherical-energy definitions in the fixed TrureTuring MultivariateEnergy/Defs.lean
(Apache-2.0), adapted to a standalone target for arXiv:2104.03410v1. -/

open MeasureTheory

/-- The unit sphere in real Euclidean dimension d, with its induced Borel structure. -/
abbrev BilykAveragedKernel.S (d : ℕ) := Metric.sphere (0 : EuclideanSpace ℝ (Fin d)) 1

/-- Surface measure obtained by radial disintegration of volume and normalized to mass one. -/
noncomputable def BilykAveragedKernel.sigma (d : ℕ) : Measure (BilykAveragedKernel.S d) :=
  ((volume : Measure (EuclideanSpace ℝ (Fin d))).toSphere Set.univ)⁻¹ •
    (volume : Measure (EuclideanSpace ℝ (Fin d))).toSphere

/-- The action of an orthogonal transformation on the unit sphere. -/
def BilykAveragedKernel.sphereAction {d : ℕ}
    (V : EuclideanSpace ℝ (Fin d) ≃ₗᵢ[ℝ] EuclideanSpace ℝ (Fin d))
    (x : BilykAveragedKernel.S d) : BilykAveragedKernel.S d :=
  ⟨V x, by simpa only [Metric.mem_sphere, dist_zero_right, V.norm_map] using x.property⟩

/-- The kernel is continuous, symmetric in its inputs, and invariant under all orthogonal maps. -/
def BilykAveragedKernel.IsAdmissible {d n : ℕ}
    (K : (Fin n → BilykAveragedKernel.S d) → ℝ) : Prop :=
  Continuous K ∧
  (∀ π : Equiv.Perm (Fin n), ∀ x, K (x ∘ π) = K x) ∧
  (∀ V : EuclideanSpace ℝ (Fin d) ≃ₗᵢ[ℝ] EuclideanSpace ℝ (Fin d),
    ∀ x, K (fun i => BilykAveragedKernel.sphereAction V (x i)) = K x)

/-- The n-input energy is the integral with respect to the n-fold product measure. -/
noncomputable def BilykAveragedKernel.energy {d n : ℕ}
    (K : (Fin n → BilykAveragedKernel.S d) → ℝ) (μ : Measure (BilykAveragedKernel.S d)) : ℝ :=
  ∫ x, K x ∂Measure.pi (fun _ : Fin n => μ)

/-- Global minimization over all Borel probability measures on the sphere. -/
def BilykAveragedKernel.IsMinimizer {d n : ℕ}
    (K : (Fin n → BilykAveragedKernel.S d) → ℝ) (μ₀ : Measure (BilykAveragedKernel.S d)) : Prop :=
  ∀ μ : Measure (BilykAveragedKernel.S d), IsProbabilityMeasure μ →
    BilykAveragedKernel.energy K μ₀ ≤ BilykAveragedKernel.energy K μ

/-- Integrate the first m inputs against surface probability, leaving the last two free. -/
noncomputable def BilykAveragedKernel.avgKernel {d m : ℕ}
    (K : (Fin (m + 2) → BilykAveragedKernel.S d) → ℝ)
    (x y : BilykAveragedKernel.S d) : ℝ :=
  ∫ z : Fin m → BilykAveragedKernel.S d, K (Fin.append (m := m) (n := 2) z ![x, y])
    ∂Measure.pi (fun _ : Fin m => BilykAveragedKernel.sigma d)

/-- For a symmetric pair kernel, the quadratic energy of μ₁ − μ₂ is nonnegative
whenever μ₁ and μ₂ are finite measures with equal mass. -/
def BilykAveragedKernel.IsCondPosDef {d : ℕ}
    (U : BilykAveragedKernel.S d → BilykAveragedKernel.S d → ℝ) : Prop :=
  ∀ μ₁ μ₂ : Measure (BilykAveragedKernel.S d), IsFiniteMeasure μ₁ → IsFiniteMeasure μ₂ →
    μ₁ Set.univ = μ₂ Set.univ →
    0 ≤ (∫ x, ∫ y, U x y ∂μ₁ ∂μ₁) -
      2 * (∫ x, ∫ y, U x y ∂μ₂ ∂μ₁) + (∫ x, ∫ y, U x y ∂μ₂ ∂μ₂)

/-- The equivalence conjectured immediately before Theorem 5.3, for n = m + 3. -/
def wishpool_target_prop : Prop :=
  ∀ d ≥ 2, ∀ m, ∀ K : (Fin (m + 3) → BilykAveragedKernel.S d) → ℝ,
    BilykAveragedKernel.IsAdmissible K →
      (BilykAveragedKernel.IsMinimizer K (BilykAveragedKernel.sigma d) ↔
        BilykAveragedKernel.IsCondPosDef (BilykAveragedKernel.avgKernel (m := m + 1) K))
