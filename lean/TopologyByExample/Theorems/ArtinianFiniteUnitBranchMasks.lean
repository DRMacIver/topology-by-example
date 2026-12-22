/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitBranchMarks

/-!
# Restricting a moving marking with a distinguished closed point

Removing the isolated points from the marking omits only finitely
many more points. Retaining just the marked closed points instead
omits infinitely many points. Both choices retain a marked closed
witness to failure of pseudonormality, and either may keep a cut.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.MarkedFibres.Moving

open InfiniteBase

universe u

variable {X : Type u} [TopologicalSpace X] {P : X → Prop} {H D C : Prop}

/-- Keep no isolated points. Optionally keep only the closed points. -/
@[expose] def reducedMarks (P : X → Prop) (R : Prop) (x : X) : Prop :=
  P x ∧ ¬IsOpen ({x} : Set X) ∧ (R → IsClosed ({x} : Set X))

/-- The marked singleton at the closed point witnesses a conflict. -/
theorem ClosedMotion.conflict (f : ClosedMotion P H D C) : Conflict P := by
  obtain ⟨x, b, c, h, k, hb, hc, hn, hp, -⟩ := f.pair
  refine ⟨x, b, c, h, k, by rw [hb.closure_eq]; exact countable_singleton _, ?_, ?_⟩
  · intro a ha
    exact (show a = b from ha.mem_closed hb (mem_singleton _)).symm ▸ hp
  rintro ⟨a, ha, ha'⟩
  exact hn ((show a = c from ha'.mem_closed hc (mem_singleton _)).symm.trans
    (ha.mem_closed hb (mem_singleton _)))

variable [PreconnectedSpace X] [Infinite X]

private theorem keep (R : Prop) (x : X) (hx : IsClosed ({x} : Set X)) :
    reducedMarks P R x ↔ P x :=
  and_iff_left ⟨fun ho ↦ InfiniteBase.no_clopen x ⟨hx, ho⟩, fun _ ↦ hx⟩

/-- Restrict the marking while retaining all marked closed points. -/
theorem ClosedMotion.reduce (f : ClosedMotion P H D C) (R : Prop) :
    Marks (reducedMarks P R) False True H D C ∧ Conflict (reducedMarks P R) := by
  obtain ⟨e, he, hp, hm⟩ := f.move
  obtain ⟨a, ha, hna, -⟩ := f.high
  obtain ⟨u, hu⟩ := f.omitted
  obtain ⟨x, b, c, h, k, hb, hc, hn, pb, hcut⟩ := f.pair
  have pb' := (keep (P := P) R b hb).mpr pb
  refine ⟨⟨⟨u, fun h ↦ hu h.1⟩, ⟨e, he, ?_, fun y h ↦ hm y h.1⟩,
    ⟨a, ha, hna, False.elim⟩, fun _ h m ↦ m.2.1 h, iff_of_true ⟨b, hb, pb'⟩ trivial,
    ?_, ?_, ?_⟩, x, b, c, h, k, by rw [hb.closure_eq]; exact countable_singleton _, ?_, ?_⟩
  · intro y
    exact and_congr (hp y) (and_congr (not_congr (endpoint_image e y).1)
      (imp_congr_right fun _ ↦ (endpoint_image e y).2))
  · rw [← f.cwh]
    constructor
    · exact fun h x y z h₁ h₂ hy py hz pz ↦
        h x y z h₁ h₂ hy ((keep R y hy).mpr py) hz ((keep R z hz).mpr pz)
    exact fun h x y z h₁ h₂ hy py hz pz ↦ h x y z h₁ h₂ hy py.1 hz pz.1
  · rw [← f.kernel]
    exact forall_congr' fun y ↦ forall_congr' (keep R y)
  · exact ⟨fun ⟨h, y, hy, py⟩ ↦ f.cuts.mp ⟨h, y, hy, py.1⟩,
      fun h ↦ ⟨inferInstance, b, hcut h, pb'⟩⟩
  · intro z hz
    exact (show z = b from hz.mem_closed hb (mem_singleton _)).symm ▸ pb'
  rintro ⟨z, hz, hz'⟩
  exact hn ((show z = c from hz'.mem_closed hc (mem_singleton _)).symm.trans
    (hz.mem_closed hb (mem_singleton _)))

omit [PreconnectedSpace X] in
/-- The complement is infinite precisely in the closed-only variant
when there were only finitely many omissions to begin with. -/
theorem reduced_finite [ArtinianSpace X] (h : {x | ¬P x}.Finite) (R : Prop) :
    {x | ¬reducedMarks P R x}.Finite ↔ ¬R := by
  constructor
  · intro hs hr
    apply infinite_univ (α := X)
    apply (hs.union (finite_ends X)).subset
    intro x _
    exact or_iff_not_imp_left.mpr fun hx ↦ Or.inr ((not_not.mp hx).2.2 hr)
  intro hr
  apply (h.union (finite_ends X)).subset
  intro x hx
  exact or_iff_not_imp_left.mpr fun k ↦ Or.inl
    (by_contra fun ho ↦ hx ⟨not_not.mp k, ho, fun r ↦ (hr r).elim⟩)

end TopologyByExample.MarkedFibres.Moving
