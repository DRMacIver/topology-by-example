/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerClopen
public import TopologyByExample.Theorems.Consolidated.TbeOp0149

/-!
# Moving arbitrary points over a tail-saturated set

Use the clopen fans of the split Cantor space in Lucas Wiman's
formalisation of TBE-OP-0149. Even when the largest basic fan at a
point omits one side, disjoint smaller fans give a global swap.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open OpenProblems.Solutions.TbeOp0149

variable {Y : Set Cantor} {H : Set (Space Y)}

/-- Two distinct points admit disjoint fan neighbourhoods. -/
theorem fans {p q : Space Y} (h : p ≠ q) : ∃ k l, Disjoint (N p k) (N q l) := by
  obtain ⟨U, V, hu, hv, hp, hq, hd⟩ := t2_separation h
  obtain ⟨k, -, hk⟩ := (nhds_basis_N p).mem_iff.mp (hu.mem_nhds hp)
  obtain ⟨l, -, hl⟩ := (nhds_basis_N q).mem_iff.mp (hv.mem_nhds hq)
  exact ⟨k, l, hd.mono hk hl⟩

theorem global_move (hs : TailSaturated Y) (hy : NoEventuallyConst Y) (hH : BaseSat H)
    {p q : Space Y} (hp : p ∈ H) (hq : q ∈ H) : CanMove H p q univ := by
  by_cases h : p = q
  · exact h ▸ CanMove.refl H p univ
  obtain ⟨k, l, hd⟩ := fans h
  obtain ⟨e⟩ := nonempty_equiv_J hy p q k l
  let u := swap hs p q k l e hd
  have he : u p = q := swap_corner hs hd
  have he' : u q = p := u.symm_apply_eq.mpr he.symm
  refine ⟨u, he, fun _ h ↦ (h (mem_univ _)).elim, fun z ↦ ?_⟩
  by_cases hz : z = p ∨ z = q
  · rcases hz with rfl | rfl <;> simp [he, he', hp, hq]
  obtain ⟨ha, hb⟩ := not_or.mp hz
  have ht := tailEq_swap (e := e) hs hd ha hb
  exact ⟨fun h ↦ hH ht h, fun h ↦ hH ht.symm h⟩

theorem rich (hs : TailSaturated Y) (hy : NoEventuallyConst Y) (hH : BaseSat H) :
    Rich H := by
  refine ⟨fun _ hp _ hq ↦ global_move hs hy hH hp hq, ?_⟩
  intro p hp U hu
  obtain ⟨k, -, hk⟩ := (nhds_basis_N p).mem_iff.mp hu
  refine ⟨N p k, ⟨isClosed_N p k, isOpen_N p k⟩, mem_N_self p k, hk, fun q hq h ↦ ?_⟩
  by_cases he : q = p
  · exact he.symm ▸ CanMove.refl H p _
  exact exists_swap hs hy hH h he hp hq

end TopologyByExample.SplitPower
