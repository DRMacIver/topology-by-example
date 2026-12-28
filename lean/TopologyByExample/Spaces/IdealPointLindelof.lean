/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointBasic

/-!
# A Lindelöf criterion for pointwise convergence

At a function truncated to a countable set of coordinates, the
external tests can all ask for membership in a single basic open set.
For the original function only an ideal member fails that test. Avoid
this member while moving all the conditions to internal coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IdealPoint

namespace System

variable {D Y ι : Type} [TopologicalSpace Y] (I : System D)

/-- Functions converging to their value at the extra point along the
filter dual to the ideal. -/
def convergent (Y : Type) [TopologicalSpace Y] : Set (Option D → Y) :=
  {x | ∀ V : Set Y, IsOpen V → x none ∈ V → I.Small {d | x (some d) ∉ V}}

open Classical in
private theorem internal (hl : LindelofSpace I.bits) (U : ι → Set (Option D → Y))
    (ho : ∀ i, IsOpen (U i)) (hc : I.convergent Y ⊆ ⋃ i, U i)
    {B : Set (Set Y)} (hb : IsTopologicalBasis B) (hb' : B.Countable) :
    ∃ M : Set D, M.Countable ∧ ∀ x ∈ I.convergent Y, ∃ P ∈ tests M B,
      ∃ V ∈ B, ∃ S ∈ choices U P V, S ⊆ M ∧ x ∈ basic P V S := by
  obtain ⟨M, hm, h⟩ := I.hull hl U hb'
  refine ⟨M, hm, fun x hx ↦ ?_⟩
  let y (z : Option D) := if z ∈ some '' M then x z else x none
  have hn : y none = x none := ite_eq_right (by simp)
  have hy (d : D) (hd : d ∉ M) : y (some d) = y none := by
    rw [hn]
    exact ite_eq_right (by simpa using hd)
  have he (d : D) (hd : d ∈ M) : y (some d) = x (some d) :=
    ite_eq_left (mem_image_of_mem _ hd)
  have hy' : y ∈ I.convergent Y := by
    intro V hV hv
    apply I.mono _ (hx V hV (hn ▸ hv))
    intro d hd
    change y (some d) ∉ V at hd
    by_cases hm : d ∈ M
    · rwa [he d hm] at hd
    exact (hd ((hy d hm).symm ▸ hv)).elim
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hy')
  obtain ⟨P, hp, V, hv, T, ht, ht', ⟨hp', hv', -⟩, hs⟩ :=
    basic_at hb hy (ho i) hi
  have hvx : x none ∈ V := hn ▸ hv'
  obtain ⟨S, hs, hm', hd⟩ := h P hp V hv T ⟨ht, i, hs⟩ ht' _ (hx _ (hb.isOpen hv) hvx)
  refine ⟨P, hp, V, hv, S, hs, hm', ?_, hvx, fun d hd' ↦ ?_⟩
  · intro p hpm
    rw [← he _ (hp.2 hpm).1]
    exact hp' _ hpm
  exact not_not.mp (disjoint_left.mp hd hd')

/-- If the ideal is Lindelöf as a subspace of the binary cube, the space
of convergent functions is Lindelöf for every second countable target. -/
theorem isLindelof_convergent (hl : LindelofSpace I.bits) (Y : Type)
    [TopologicalSpace Y] [SecondCountableTopology Y] : IsLindelof (I.convergent Y) := by
  apply isLindelof_iff_countable_subcover.mpr
  intro ι U ho hc
  let B := countableBasis Y
  have hb := countable_countableBasis Y
  obtain ⟨M, hm, h⟩ := I.internal hl U ho hc (isBasis_countableBasis Y) hb
  let L := {S : Set D | S.Finite ∧ S ⊆ M}
  have : Countable L := (countable_ofPred_finite_subset hm).to_subtype
  have : Countable B := hb.to_subtype
  have : Countable (tests M B) := (countable_tests hm hb).to_subtype
  let G := {p : tests M B × B × L | ∃ i, basic p.1.val p.2.1.val p.2.2.val ⊆ U i}
  choose i hi using fun p : G ↦ p.property
  refine ⟨range i, countable_range _, fun x hx ↦ ?_⟩
  obtain ⟨P, hp, V, hv, S, ⟨hs, ht⟩, hm', hb'⟩ := h x hx
  let p : G := ⟨(⟨P, hp⟩, ⟨V, hv⟩, ⟨S, hs, hm'⟩), ht⟩
  exact mem_biUnion (mem_range_self p) (hi p hb')

end System

end TopologyByExample.IdealPoint
