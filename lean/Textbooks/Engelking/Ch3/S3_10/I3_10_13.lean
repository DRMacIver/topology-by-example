import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_10.I3_10_3
import Engelking.Ch3.S3_10.I3_10_12

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.10.13. The product of a countably compact space with a countably compact k-space is
countably compact. -/
theorem isCountablyCompactSpace_prod {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsCountablyCompactSpace X) (hY : IsCountablyCompactSpace Y) (hYk : IsKSpace Y) :
    IsCountablyCompactSpace (X × Y) := by
  have : T2Space X := hX.1
  have : T2Space Y := hY.1
  -- Condition (iii) of 3.10.3 holds for `X` and for `Y`.
  have hiiiX := ((tfae_isCountablyCompactSpace (X := X)).out 1 3).1 hX
  have hiiiY := ((tfae_isCountablyCompactSpace (X := Y)).out 1 3).1 hY
  refine ((tfae_isCountablyCompactSpace (X := X × Y)).out 1 3).2 ?_
  intro S A hA hsing
  by_contra hS
  have hinf : Infinite S := not_finite_iff_infinite.1 hS
  have hcard : Cardinal.aleph0 ≤ Cardinal.mk S := Cardinal.infinite_iff.1 hinf
  -- Each `A s` is a singleton `{(x s, y s)}`; split it into the product of two singletons.
  choose p hp using hsing
  have hfam : (fun s => ({(p s).1} : Set X) ×ˢ ({(p s).2} : Set Y)) = A := by
    funext s
    rw [hp s, Set.singleton_prod_singleton]
  have hloc : LocallyFiniteFamily (fun s => ({(p s).1} : Set X) ×ˢ ({(p s).2} : Set Y)) := by
    rw [hfam]
    exact hA
  have hne : ∀ s, (({(p s).1} : Set X) ×ˢ ({(p s).2} : Set Y)).Nonempty :=
    fun s => ⟨p s, Set.mk_mem_prod (Set.mem_singleton _) (Set.mem_singleton _)⟩
  -- Engelking 3.10.12 gives an infinite `S₀` on which one of the two projections is locally finite.
  obtain ⟨S₀, hS₀inf, hor⟩ := exists_infinite_locallyFinite_fst_or_snd_of_locallyFinite_prod
    hYk hcard (fun s => ({(p s).1} : Set X)) (fun s => ({(p s).2} : Set Y)) hne hloc
  rcases hor with hX' | hY'
  · have hfin : Finite (↥S₀) :=
      hiiiX ↥S₀ (fun s => ({(p s.1).1} : Set X)) hX' (fun s => ⟨(p s.1).1, rfl⟩)
    exact hS₀inf (Set.finite_coe_iff.1 hfin)
  · have hfin : Finite (↥S₀) :=
      hiiiY ↥S₀ (fun s => ({(p s.1).2} : Set Y)) hY' (fun s => ⟨(p s.1).2, rfl⟩)
    exact hS₀inf (Set.finite_coe_iff.1 hfin)

end Engelking
