/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FlaggedCube

/-!
# Interior of countable tests

To give a countable test interior, turn on an unused flag that
imposes exactly the required countable restrictions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FlaggedCube

open ArrayCube

private theorem fresh (d : Demand) {D : Set Key} (hc : D.Countable) :
    ∃ i ∉ D, request i = d := by
  have := uncountable_bits
  obtain ⟨b, -, hb⟩ := not_subset.mp
    (show ¬ univ ⊆ Prod.snd '' D from fun h ↦ not_countable_univ ((hc.image _).mono h))
  exact ⟨(code.symm d, b), fun h ↦ hb (mem_image_of_mem _ h), code.apply_symm_apply d⟩

private theorem split_test (p : Space) {S : Set Key} (hc : S.Countable) :
    ∃ (i : Key) (q r : Space), Agrees S p.val r.val ∧ r.val.2 i = false ∧
      q.val.2 i = true ∧ ∀ u : Space, u.val.2 i = true → Agrees S p.val u.val := by
  classical
  obtain ⟨e, he⟩ := countable_iff_exists_subset_range.mp hc
  obtain ⟨D, hD, hd, hs⟩ := enlarge (countable_range e)
  let d : Demand := (p.val.1.val.1, e, p.val.1.val.2 ∘ e, p.val.2 ∘ e)
  obtain ⟨i, hi, hr⟩ := fresh d hd
  let r : Space := ⟨(p.val.1, trim D p.val.2), valid_trim hs p _ rfl (fun _ _ ↦ rfl)⟩
  let t := Function.update r.val.2 i true
  have hag : Agrees D p.val (p.val.1, t) := by
    refine ⟨rfl, fun j hj ↦ ⟨rfl, ?_⟩⟩
    have hne : j ≠ i := fun h ↦ hi (h ▸ hj)
    exact (trim_eq hj _).symm.trans (Function.update_of_ne hne _ _).symm
  have ht : (p.val.1, t) ∈ carrier := by
    intro j hj
    by_cases h : j = i
    · rw [h, hr]
      exact ⟨rfl, fun n ↦ ⟨rfl, (hag.2 _ (hD (mem_range_self n))).2.symm⟩⟩
    refine hag.meets hs p.property ?_ hj
    by_contra h'
    simp [t, r, Function.update_of_ne h, trim, h'] at hj
  let q : Space := ⟨(p.val.1, t), ht⟩
  refine ⟨i, q, r, ⟨rfl, fun j hj ↦ ⟨rfl, (trim_eq (hD (he hj)) _).symm⟩⟩,
    by simp [r, trim, hi], by simp [q, t], fun u hu ↦ ?_⟩
  have hm := u.property i hu
  rw [hr] at hm
  refine ⟨hm.1.symm, fun j hj ↦ ?_⟩
  obtain ⟨n, rfl⟩ := he hj
  exact ⟨(hm.2 n).1.symm, (hm.2 n).2.symm⟩

/-- One fresh flag suffices to specify a nonempty open subset of any nonempty Gδ. -/
theorem almostP : AlmostPSpace Space := by
  rintro A ha ⟨p, hp⟩
  obtain ⟨U, ho, rfl⟩ := isGδ_iff_eq_iInter_nat.mp ha
  choose S hc hs using fun n ↦ cylinder ((ho n).mem_nhds (mem_iInter.mp hp n))
  obtain ⟨i, q, -, -, -, hq, ht⟩ := split_test p (countable_iUnion hc)
  let V := {x : Space | x.val.2 i = true}
  have hi : Continuous (fun x : Space ↦ x.val.2 i) :=
    (continuous_apply _).comp continuous_subtypeVal.snd
  have hv : IsOpen V := (isOpen_discrete ({true} : Set Bool)).preimage hi
  have hsub : V ⊆ ⋂ n, U n :=
    fun x hx ↦ mem_iInter.mpr fun n ↦ hs n x ((ht x hx).mono (subset_iUnion S n))
  exact ⟨q, interior_maximal hsub hv hq⟩

theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint Space := by
  rintro ⟨p, hp⟩
  obtain ⟨S, hc, hs⟩ := cylinder (hp.mem_nhds (mem_singleton p))
  obtain ⟨i, q, r, he, hr, hq, ht⟩ := split_test p hc
  have h : q = r := (show q = p from hs q (ht q hq)).trans (show r = p from hs r he).symm
  exact Bool.false_ne_true (hr.symm.trans (h ▸ hq))

end TopologyByExample.FlaggedCube
