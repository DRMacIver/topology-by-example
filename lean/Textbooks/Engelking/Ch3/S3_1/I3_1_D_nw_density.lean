import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_3.I1_3_7

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.1.D.nw-density. If a space has a network `𝒩` with at most `m` members, then the
space has a dense subset of cardinality at most `m`. -/
theorem exists_dense_mk_le_of_isNetwork {X : Type u} [TopologicalSpace X]
    {m : Cardinal.{u}} {𝒩 : Set (Set X)} (h𝒩 : IsNetwork 𝒩) (hcard : Cardinal.mk 𝒩 ≤ m) :
    ∃ A : Set X, Dense A ∧ Cardinal.mk A ≤ m := by
  -- Pick one point from each non-empty member of the network; the picked points form `A`.
  let T := {M : 𝒩 // (M : Set X).Nonempty}
  let f : T → X := fun p => p.2.some
  have hA : Dense (Set.range f) := by
    rw [dense_iff_inter_open]
    intro V hV hVne
    obtain ⟨x, hxV⟩ := hVne
    -- A network member `M` with `x ∈ M ⊆ V` exists, and it is non-empty.
    obtain ⟨M, hM𝒩, hxM, hMV⟩ := h𝒩 x V ⟨hV, hxV⟩
    have hMne : (M : Set X).Nonempty := ⟨x, hxM⟩
    let p : T := ⟨⟨M, hM𝒩⟩, hMne⟩
    exact ⟨f p, hMV hMne.some_mem, p, rfl⟩
  -- `|A| ≤ |T| ≤ |𝒩| ≤ m`.
  have hcardA : Cardinal.mk (Set.range f) ≤ Cardinal.mk 𝒩 :=
    (Cardinal.mk_range_le).trans (Cardinal.mk_subtype_le _)
  exact ⟨Set.range f, hA, hcardA.trans hcard⟩

/-- Engelking 3.1.D.nw-density. For every topological space, its density is at most its
network weight. -/
theorem density_le_networkWeight (X : Type u) [TopologicalSpace X] :
    density X ≤ networkWeight X := by
  -- Take a network of cardinality `nw(X)` and apply the previous result.
  obtain ⟨𝒩, h𝒩, hcard⟩ := exists_isNetwork_mk_eq_networkWeight (X := X)
  obtain ⟨A, hA, hA'⟩ := exists_dense_mk_le_of_isNetwork h𝒩 hcard.le
  exact (density_le_iff (X := X)).2 ⟨A, hA, hA'⟩

end Engelking
