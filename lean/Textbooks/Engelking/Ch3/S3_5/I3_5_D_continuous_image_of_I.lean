import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_26
import Engelking.Ch3.S3_5.I3_5_13
open Set Topology
namespace Engelking

/-- Engelking 3.5.D.continuous-image-of-I (cited, not proved here). Every compact space `Y` that is a
continuous image of the unit interval `I` (Problem 6.3.14 in the book) is homeomorphic to the remainder of
some compactification of the real line `ℝ`. The book derives this from Theorem 3.5.13 and the
Alexandroff-type compactifications of `ℝ`. -/
def Cited.continuousImageOfI_remainder_real : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], IsCompactSpace Y →
    (∃ f : unitInterval → Y, Continuous f ∧ Function.Surjective f) →
    ∃ K : Compactification ℝ, Nonempty (Y ≃ₜ ↥K.remainder)

/-- Engelking 3.5.D.continuous-image-of-I (cited, not proved here). The same conclusion as
`Cited.continuousImageOfI_remainder_real`, with the remainder of a compactification of the discrete space
`D(ℵ₀)`. The book derives it from Theorem 3.5.13. -/
def Cited.continuousImageOfI_remainder_discrete_aleph0 : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], IsCompactSpace Y →
    (∃ f : unitInterval → Y, Continuous f ∧ Function.Surjective f) →
    ∃ K : Compactification (DiscreteSpace (Cardinal.aleph0.{0})), Nonempty (Y ≃ₜ ↥K.remainder)

/-- Engelking 3.5.D.continuous-image-of-I (cited, not proved here). The same conclusion for the discrete
space `D(𝔠)` of cardinality the continuum. The book obtains it from the `D(ℵ₀)` case together with
Example 3.1.26. -/
def Cited.continuousImageOfI_remainder_discrete_continuum : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], IsCompactSpace Y →
    (∃ f : unitInterval → Y, Continuous f ∧ Function.Surjective f) →
    ∃ K : Compactification (DiscreteSpace (Cardinal.continuum.{0})), Nonempty (Y ≃ₜ ↥K.remainder)

end Engelking
