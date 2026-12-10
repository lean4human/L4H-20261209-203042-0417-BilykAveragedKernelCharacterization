-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Analytic.MultivariateEnergy.Result

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  simpa only [wishpool_target_prop,
    BilykAveragedKernel.IsAdmissible,
    BilykAveragedKernel.IsMinimizer,
    BilykAveragedKernel.energy,
    BilykAveragedKernel.avgKernel,
    BilykAveragedKernel.IsCondPosDef,
    BilykAveragedKernel.sigma,
    BilykAveragedKernel.sphereAction,
    D5.S3.Analytic.MultivariateEnergy.Defs.claim,
    D5.S3.Analytic.MultivariateEnergy.Defs.IsAdmissible,
    D5.S3.Analytic.MultivariateEnergy.Defs.IsMinimizer,
    D5.S3.Analytic.MultivariateEnergy.Defs.energy,
    D5.S3.Analytic.MultivariateEnergy.Defs.avgKernel,
    D5.S3.Analytic.MultivariateEnergy.Defs.IsCondPosDef,
    D5.S3.Analytic.MultivariateEnergy.Defs.sigma,
    D5.S3.Analytic.MultivariateEnergy.Defs.sphereAction] using
    D5.S3.Analytic.MultivariateEnergy.Result.result
