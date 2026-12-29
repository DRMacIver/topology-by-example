/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Lines
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A line of single marks avoiding a closed set

Suppose a closed set of branches meets every positive line above a fixed
branch at arbitrarily high levels. The levels of these meetings are closed
by continuity. A common level of all these closed unbounded sets would
put every positive mark there into the closed set. But then it must also
contain the terminal mark.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H G p a i : ZFSet.{u}}

/-- All marks of one positive value from the indicated height on miss `G`. -/
structure Avoids (V : Set ZFSet.{u}) [TransitiveModel V] (G p a i : ZFSet.{u}) : Prop where
  height : a ∈ aleph1In V
  node : p ∈ nodes V a
  value : i ∈ ZFSet.omega
  pos : i ≠ ∅
  disjoint : ∀ c ∈ aleph1In V, a ⊆ c → mark p c i ∉ G

private theorem terminal_adheres (h : Splits V H (aleph1In V)) (ha : a ∈ aleph1In V)
    (hp : p ∈ nodes V a) (hall : ∀ i ∈ ZFSet.omega, i ≠ ∅ → mark p a i ∈ G) :
    (space V H).Adh G (mark p a ZFSet.omega) := by
  intro U hU hu
  have ho := isOrdinal_aleph1In (M := V)
  have hm := trans aleph1In_mem ha
  have ha' := isLimitOrdinal_aleph1In.2.2 a ha
  have hx := mark_end hp ha
  have hdom := mark_dom_sub (i := ZFSet.omega) (mem_nodes.mp hp).2
    (ZFSet.mem_insert a a) (ho.mem ha')
  obtain ⟨A, hA, hxA, hAU⟩ := h.at_terminal hx ha' hdom hU hu
  obtain ⟨B, hB, hxB, E, he, hw, hs⟩ :=
    (h.sub (ho.subset_of_mem ha')).one_step hm hA hxA
  obtain ⟨i, hi, hi'⟩ := exists_omega_bound_finite (he.insert ∅) fun j hj ↦ by
    rcases hj with rfl | hj
    exacts [ZFSet.omega_zero, hw _ hj]
  have hn : i ≠ ∅ := fun e ↦ ZFSet.notMem_empty _ (e ▸ hi' ∅ (.inl rfl))
  have hy := mem_paths.mpr (mem_branches.mp (mark_branch hp ha hi hn)).1
  have hxy : restrict (mark p a ZFSet.omega) a = restrict (mark p a i) a :=
    (mark_initial hp).trans (mark_initial hp).symm
  have hyB := (h.sub (ho.subset_of_mem ha)).agree hm (ho.mem ha)
    (mem_paths.mpr (mem_ends.mp hx).1) hy hxy hB hxB
  refine ⟨_, hall i hi hn, hAU (hs _ hyB ?_)⟩
  intro _ j hj
  rw [mark_initial hp, h.on_node a ha p hp _ hy (mark_initial hp), mark_value hp, mark_value hp]
  exact iff_of_false (fun e ↦ ZFSet.mem_irrefl _ (e ▸ hi' j (.inr hj)))
    (fun e ↦ ZFSet.mem_irrefl _ (e.symm ▸ hw j hj))

private theorem common_level (hG : G ∈ V) (hp : p ∈ branches V)
    (hu : ∀ i ∈ ZFSet.omega, i ≠ ∅ → ∀ b ∈ aleph1In V,
      ∃ c ∈ aleph1In V, b ∈ c ∧ dom p ⊆ c ∧ mark p c i ∈ G) :
    ∃ d ∈ aleph1In V, d ≠ ∅ ∧ p ∈ nodes V d ∧ ∀ i ∈ ZFSet.omega, i ≠ ∅ →
      ∀ b ∈ d, ∃ c ∈ d, b ∈ c ∧ dom p ⊆ c ∧ mark p c i ∈ G := by
  have hω := omega_mem (M := V)
  have hm := trans branches_mem hp
  let R (b i c : ZFSet.{u}) := i ≠ ∅ → b ∈ c ∧ dom p ⊆ c ∧ mark p c i ∈ G
  have h0 := empty_mem V
  have hd : Definable2 V fun b t ↦ ∀ i ∈ ZFSet.omega, ∃ c ∈ t, R b i c := by
    unfold R mark
    zfdef
  obtain ⟨C, -, hC, hcl⟩ := exists_club_closed hd fun b hb ↦ by
    have hb' := trans aleph1In_mem hb
    refine exists_countable_bound hω isCountableIn_omega (R := R b)
      (by unfold R mark; zfdef) fun i hi ↦ ?_
    by_cases hn : i = ∅
    · exact ⟨b, hb, fun h ↦ (h hn).elim⟩
    obtain ⟨c, hc, h'⟩ := hu i hi hn b hb
    exact ⟨c, hc, fun _ ↦ h'⟩
  obtain ⟨a, ha, hpa⟩ := (mem_branches.mp hp).1.bounded
  obtain ⟨d, hd, had⟩ := hC.2.1 a ha
  have ho := isOrdinal_aleph1In.mem (hC.1 hd)
  refine ⟨d, hC.1 hd, fun e ↦ ZFSet.notMem_empty _ (e ▸ had),
    mem_nodes.mpr ⟨hp, fun _ hx ↦ ho.mem_trans (hpa hx) had⟩, fun i hi hn b hb ↦ ?_⟩
  obtain ⟨u, hu, -, t, ht, hh⟩ := (hcl d hd).2 b hb
  obtain ⟨c, hc, hc'⟩ := hh i hi
  exact ⟨c, ho.mem_trans hc (ho.mem_trans ht hu), hc' hn⟩

/-- At least one positive value gives a line eventually avoiding the closed set. -/
theorem Lines.exists_avoiding (hl : Lines V H (aleph1In V)) (h : Splits V H (aleph1In V))
    (hG : G ∈ V) (hg : (space V H).Closed G) (hr : G ⊆ branches V) (hp : p ∈ branches V) :
    ∃ a i, Avoids V G p a i := by
  have hb : ∃ i ∈ ZFSet.omega, i ≠ ∅ ∧ ∃ b ∈ aleph1In V,
      ∀ c ∈ aleph1In V, b ∈ c → dom p ⊆ c → mark p c i ∉ G := by
    by_contra hu
    push Not at hu
    obtain ⟨d, hd, hd', hp', hall⟩ := common_level hG hp hu
    have hx := mark_end hp' hd
    have hx' := ZFSet.mem_sdiff.mp hx
    refine hx'.2 (hr (hg.2 _ hx'.1 (terminal_adheres h hd hp' ?_)))
    intro i hi hn
    refine hg.2 _ (mem_paths.mpr (mem_branches.mp (mark_branch hp' hd hi hn)).1) ?_
    intro B hB hxb
    obtain ⟨e, he, hnear⟩ := hl d hd hd' p hp' i hi hn B hB hxb
    obtain ⟨c, hc, hec, hpc, hc'⟩ := hall i hi hn e he
    exact ⟨_, hc', hnear c hc hec hpc⟩
  obtain ⟨i, hi, hn, b, hb, hmiss⟩ := hb
  obtain ⟨u, hu, hu'⟩ := (mem_branches.mp hp).1.bounded
  obtain ⟨a, ha, hba, hua⟩ := exists_mem_aleph1In_above hb hu
  have hs : dom p ⊆ a := fun _ hx ↦ (isOrdinal_aleph1In.mem ha).mem_trans (hu' hx) hua
  exact ⟨a, i, ha, mem_nodes.mpr ⟨hp, hs⟩, hi, hn, fun c hc hac ↦
    hmiss c hc (hac hba) fun _ hx ↦ hac (hs hx)⟩

end TopologyByExample.Forcing.Tracked
