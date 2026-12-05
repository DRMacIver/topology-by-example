import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_17

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.3.18. In a Cartesian product of separable spaces, every family of pairwise disjoint
non-empty open sets is countable. The family is indexed by `ι`, and the conclusion is that `ι` is
countable (counting by index, as in D1). -/
theorem countable_index_of_pairwise_disjoint_nonempty_open_in_separable_pi
    {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hX : ∀ s, Separable (X s))
    {ι : Type u} (U : ι → Set (∀ s, X s))
    (hopen : ∀ i, IsOpen (U i))
    (hne : ∀ i, (U i).Nonempty)
    (hdisj : Pairwise fun i j => Disjoint (U i) (U j)) :
    Countable ι := by
  -- Separable factors have density at most ℵ₀, so 2.3.17 with `m = ℵ₀` bounds `#ι` by ℵ₀.
  have hd : ∀ s, density (X s) ≤ Cardinal.aleph0 := fun s => hX s
  have h := pairwise_disjoint_open_card_le_of_density_le (le_refl Cardinal.aleph0) hd U hopen hne
    hdisj
  exact Cardinal.mk_le_aleph0_iff.mp h

end Engelking
