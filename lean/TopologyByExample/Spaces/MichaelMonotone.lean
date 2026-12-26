/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelBases
public import TopologyByExample.Theorems.Collectionwise

/-!
# Monotone normality of Michael modifications

At retained points restrict the ordinary neighbourhood operator to
the given open set. At each other point assign its singleton.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelModification

variable {X : Type} [TopologicalSpace X] {D L : Set X}

/-- The modified topology satisfies T₁ separation if the ambient space does. -/
theorem t1 [T1Space X] : T1Space (Space D L) := by
  refine ⟨fun {p} ↦ ?_⟩
  have he : {p} = out ⁻¹' {out p} := Set.ext fun _ ↦ injective_out.eq_iff.symm
  rw [he]
  exact isClosed_singleton.preimage continuous_out

/-- A monotone normality operator on the ambient space gives one on the modification. -/
theorem monotonicallyNormal [MonotonicallyNormalSpace X] :
    MonotonicallyNormalSpace (Space D L) := by
  classical
  obtain ⟨m, hm, hp⟩ := MonotonicallyNormalSpace.operator (X := X)
  let u (p : Space D L) (U : Set (Space D L)) :=
    if out p ∈ D then U ∩ out ⁻¹' m (out p) (ordinary U) else {p}
  have hs (p : Space D L) (U : Set (Space D L)) (hx : p ∈ U) : u p U ⊆ U := by
    unfold u
    split
    · exact inter_subset_left
    exact singleton_subset_iff.mpr hx
  have : T1Space (Space D L) := t1
  refine ⟨u, fun p U hu hx ↦ ?_, fun p U hu hx q V hv hy h ↦ ?_⟩
  · unfold u
    split
    next hd =>
      obtain ⟨ho, hm'⟩ := hm _ _ isOpen_interior (ordinary_mem hu hx hd)
      exact ⟨hu.inter (ho.preimage continuous_out), hx, hm'⟩
    next hd => exact ⟨open_singleton hd, rfl⟩
  obtain ⟨r, hr, ht⟩ := h
  by_cases ha : out p ∈ D
  · by_cases hb : out q ∈ D
    · rw [show u p U = _ from ite_eq_left ha] at hr
      rw [show u q V = _ from ite_eq_left hb] at ht
      exact (hp _ _ isOpen_interior (ordinary_mem hu hx ha) _ _ isOpen_interior
        (ordinary_mem hv hy hb) ⟨out r, hr.2, ht.2⟩).imp mem_of_ordinary mem_of_ordinary
    have he : r = q := by simpa [u, hb] using ht
    exact .inr (he ▸ hs p U hx hr)
  have he : r = p := by simpa [u, ha] using hr
  exact .inl (he ▸ hs q V hy ht)

end TopologyByExample.MichaelModification
