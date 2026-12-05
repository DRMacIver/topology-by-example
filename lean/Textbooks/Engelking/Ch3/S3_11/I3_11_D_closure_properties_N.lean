import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_11.I3_11_D_aleph0_in_N
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.11.D.closure-properties-N (cited, not proved here). If `𝔪` is non-measurable, then every
cardinal number below `𝔪` is non-measurable, i.e. lies in `𝒩` (`nonMeasurableCardinals`). This rests on the
book's "one can prove" with no reference given, so it is stated as a `Cited` proposition. -/
def Cited.cardinal_lt_mem_nonMeasurable : Prop :=
  ∀ m : Cardinal.{u}, m ∈ nonMeasurableCardinals →
    ∀ n : Cardinal.{u}, n < m → n ∈ nonMeasurableCardinals

/-- Engelking 3.11.D.closure-properties-N (cited, not proved here). If `𝔪` is non-measurable, then for every
family `{𝔪_s}_{s ∈ S}` of non-measurable cardinals with `|S| ≤ 𝔪`, the sum of the family lies in `𝒩`. The sum is
expressed as the cardinality of the union of a family of pairwise disjoint sets `A s` with `|A s| = 𝔪_s`. This is
the book's "one can prove" claim, stated as a `Cited` proposition. -/
def Cited.sum_mem_nonMeasurable : Prop :=
  ∀ m : Cardinal.{u}, m ∈ nonMeasurableCardinals →
    ∀ (S : Type u) (ms : S → Cardinal.{u}), Cardinal.mk S ≤ m →
      (∀ s : S, ms s ∈ nonMeasurableCardinals) →
      ∀ (β : Type u) (A : S → Set β), (∀ s : S, Cardinal.mk (A s) = ms s) →
        (∀ s s' : S, s ≠ s' → A s ∩ A s' = ∅) →
        Cardinal.mk (⋃ s : S, A s) ∈ nonMeasurableCardinals

/-- Engelking 3.11.D.closure-properties-N (cited, not proved here). If `𝔪` is non-measurable, then the cardinal
`2^𝔪` is non-measurable, i.e. lies in `𝒩`. This is the book's "one can prove" claim, stated as a `Cited`
proposition. -/
def Cited.two_pow_mem_nonMeasurable : Prop :=
  ∀ m : Cardinal.{u}, m ∈ nonMeasurableCardinals → (2 : Cardinal.{u}) ^ m ∈ nonMeasurableCardinals

end Engelking
