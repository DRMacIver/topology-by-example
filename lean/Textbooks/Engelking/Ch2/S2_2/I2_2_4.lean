import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.2.4. If a space `X` is the union of a family `U` of pairwise disjoint open
subsets, then `X` is the topological sum of the family `U`: the sum of the subspaces `U s` is
homeomorphic to `X` by the map that forgets the index. -/
theorem homeomorph_sigma_subtype_of_isOpen_pairwiseDisjoint_iUnion_eq_univ
    {X : Type u} [TopologicalSpace X] {S : Type u}
    (U : S → Set X) (hopen : ∀ s, IsOpen (U s))
    (hdisj : Pairwise fun s t => Disjoint (U s) (U t))
    (hcover : ⋃ s, U s = univ) :
    ∃ h : (Σ s, ↥(U s)) ≃ₜ X, ∀ (s : S) (x : ↥(U s)), h ⟨s, x⟩ = (x : X) := by
  -- The book's point: the underlying sets agree, and the topologies agree because open sets
  -- can be read off summand by summand. We take the map that forgets the index as the candidate.
  let f : (Σ s, ↥(U s)) → X := fun p => p.2.1
  -- Injective: two points in different summands would lie in disjoint open sets, so they cannot
  -- have the same image.
  have hinj : Function.Injective f := by
    rintro ⟨s, x⟩ ⟨t, y⟩ h
    have hxy : (x : X) = y := h
    by_cases hst : s = t
    · subst hst
      have : x = y := Subtype.ext hxy
      rw [this]
    · exfalso
      have hx : (y : X) ∈ U s := hxy ▸ x.2
      exact Set.disjoint_left.1 (hdisj hst) hx y.2
  -- Surjective: the summands cover `X`.
  have hsurj : Function.Surjective f := by
    intro x
    have hx : x ∈ ⋃ s, U s := hcover ▸ mem_univ x
    obtain ⟨s, hs⟩ := mem_iUnion.1 hx
    exact ⟨⟨s, ⟨x, hs⟩⟩, rfl⟩
  let e : (Σ s, ↥(U s)) ≃ X := Equiv.ofBijective f ⟨hinj, hsurj⟩
  -- Continuity: each summand inclusion is continuous, so the map out of the sum is.
  have hcont : Continuous e :=
    continuous_sigma fun s => continuous_subtype_val
  -- Openness: the image of an open set `W` of the sum is the union over `s` of the images of
  -- `W ∩ X_s`, each open in `U s` and hence open in `X` since `U s` is open.
  have hopenMap : IsOpenMap e := by
    intro W hW
    have himage : e '' W =
        ⋃ s, Subtype.val '' ((fun y : ↥(U s) => (⟨s, y⟩ : Σ s, ↥(U s))) ⁻¹' W) := by
      ext x
      constructor
      · rintro ⟨⟨s, y⟩, hy, rfl⟩
        exact mem_iUnion.2 ⟨s, ⟨y, hy, rfl⟩⟩
      · intro hx
        obtain ⟨s, hs⟩ := mem_iUnion.1 hx
        obtain ⟨y, hy, rfl⟩ := hs
        exact ⟨⟨s, y⟩, hy, rfl⟩
    rw [himage]
    exact isOpen_iUnion fun s => (hopen s).isOpenMap_subtype_val _ (isOpen_sigma_iff.1 hW s)
  exact ⟨e.toHomeomorphOfContinuousOpen hcont hopenMap, fun _ _ => rfl⟩

end Engelking
