/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MoscowInitial.ExtendRows

/-!
# A C-embedded subgroup of a Moscow group need not be Moscow

Use the initial-segment subgroup of the product of discrete groups. The
two open sets distinguished by the leading nonzero coefficient both
approach the zero vector along every Gδ containing zero.

The result is Example 6.8.8 of Arhangel'skii and Tkachenko, *Topological Groups and Related
Structures* (2008), which uses a different Moscow group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.MoscowInitial

open TopologicalSpace

private def leading (c : ZMod 3) : Set H :=
  ⋃ a : OmegaOne, {x : H | unwrap (x.val a) a = c ∧ ∀ i < a, unwrap (x.val a) i = 0}

private theorem leading_open (c : ZMod 3) : IsOpen (leading c) := by
  apply isOpen_iUnion
  intro a
  let W := {u : Factor | unwrap u a = c ∧ ∀ i < a, unwrap u i = 0}
  exact (isOpen_discrete W).preimage ((continuous_apply a).comp
    (continuous_subtypeVal : Continuous (Subtype.val : H → G)))

private theorem mem_leading (c : ZMod 3) (v : V) :
    row v ∈ leading c ↔ ∃ a, v a = c ∧ ∀ i < a, v i = 0 := by
  simp only [leading, mem_iUnion, mem_ofPred_eq, coord]
  refine exists_congr fun a ↦ ?_
  rw [ite_eq_left (le_refl a)]
  exact and_congr_right fun _ ↦ forall_congr' fun i ↦ forall_congr' fun hi ↦ by
    rw [ite_eq_left hi.le]

private theorem separate : Disjoint (leading 1) (leading 2) := by
  apply disjoint_left.mpr
  intro x h₁ h₂
  obtain ⟨v,rfl⟩ := row_surj x
  obtain ⟨a, ha, ha'⟩ := (mem_leading _ _).mp h₁
  obtain ⟨b, hb, hb'⟩ := (mem_leading _ _).mp h₂
  rcases lt_trichotomy a b with h | rfl | h
  · exact one_ne_zero (ha.symm.trans (hb' _ h))
  · exact (by decide : (1 : ZMod 3) ≠ 2) (ha.symm.trans hb)
  exact (by decide : (2 : ZMod 3) ≠ 0) (hb.symm.trans (ha' _ h))

private theorem hit (c : ZMod 3) {U : Set H} (h : IsGδ U) (hx : row 0 ∈ U) :
    (U ∩ leading c).Nonempty := by
  obtain ⟨a,ha⟩ := bound h hx
  obtain ⟨b,hb⟩ := exists_gt a
  refine ⟨row (Finsupp.single b c), ha _ (fun i hi ↦ ?_),
    (mem_leading _ _).mpr ⟨b, Finsupp.single_eq_same, fun i hi ↦ ?_⟩⟩
  · exact Finsupp.single_eq_of_ne (lt_of_le_of_lt hi hb).ne
  exact Finsupp.single_eq_of_ne hi.ne

theorem not_moscow : ¬ IsMoscowSpace H := by
  intro h
  have hz : row 0 ∈ closure (leading 1) :=
    mem_closure_iff.mpr fun _ ho hx ↦ hit _ ho.isGδ hx
  obtain ⟨U,ho,hx,hs⟩ := h _ (leading_open 1) _ hz
  obtain ⟨y,hy,hy'⟩ := hit 2 ho hx
  obtain ⟨z,hz,hz'⟩ := mem_closure_iff.mp (hs hy) _ (leading_open 2) hy'
  exact disjoint_left.mp separate hz' hz

/-- TBE-OP-4426 has a negative answer. -/
theorem op4426 : ¬ RecentProgress2.ArhangelskiiCEmbeddedSubgroupMoscowGroupIsMoscow :=
  fun h ↦ not_moscow (h G H inferInstance inferInstance moscow embedded)

end TopologyByExample.OpenProblems.Resolved.MoscowInitial
