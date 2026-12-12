/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KannanConvergence

/-!
# Propagation between adjacent layers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Kannan

open Space

private theorem next {i : ℤ} {A : Set Node} (ha : TreeOpen i A) {x : Node} (hx : x ∈ A) :
    ∃ d, d :: x ∈ A := (ha _ hx).exists

private theorem both_levels {i : ℤ} {A : Set Node} (ha : TreeOpen i A) (h : A.Nonempty)
    (s : Bool) : ∃ y ∈ A, y ≠ [] ∧ y.length % 2 = if s then 0 else 1 := by
  obtain ⟨x, hx⟩ := h
  obtain ⟨d, hd⟩ := next ha hx
  obtain ⟨e, he⟩ := next ha hd
  by_cases hp : (d :: x).length % 2 = if s then 0 else 1
  · exact ⟨_, hd, by simp, hp⟩
  refine ⟨_, he, by simp, ?_⟩
  simp only [List.length_cons] at hp ⊢
  cases s <;> simp at hp ⊢ <;> omega

private theorem many_in_row {i : ℤ} {A : Set Node} (ha : TreeOpen i A)
    {y : Node} (hy : y ∈ A) (m : ℕ) :
    ∃ n > m, {b : Branch | (n, b) :: y ∈ A}.Infinite := by
  by_contra! hn
  have hu := ha y hy
  apply Filter.nonempty_of_mem (inter_mem hu (show {d | d :: y ∉ A} ∈ (u i y : Filter D) from
    u_le i y (mem_bind.mpr ⟨Ioi m, Ioi_mem_atTop _, fun n h ↦
      mem_map.mpr (mem_cofinite.mpr ?_)⟩))) |>.elim
  · exact fun _ h ↦ h.2 h.1
  simpa only [preimage, mem_ofPred_eq, compl_ofPred, not_not] using
    (hn n h).preimage (f := fun a : Aux ↦ ((0 : Fin 3), a))
      (Function.Injective.injOn fun _ _ he ↦ congrArg Prod.snd he)

/-- The closure in either adjacent even layer escapes any one prescribed point. -/
theorem hit_even {i j : ℤ} (hi : i % 2 = 1) (hj : j = i + 1 ∨ j = i - 1)
    {A : Set Node} (ha : TreeOpen i A) (h : A.Nonempty) (t : Space) :
    ∃ x, pt j x ≠ t ∧ pt j x ∈ closure (pt i '' A) := by
  obtain ⟨s, hs⟩ : ∃ s, adj j s = i := by
    rcases hj with rfl | rfl
    · exact ⟨true, by simp [adj]⟩
    exact ⟨false, by simp [adj]⟩
  let bound : Space → ℕ
    | pt _ z => (port s z).2
    | _ => 0
  obtain ⟨y, hy, hn, hp⟩ := both_levels ha h s
  obtain ⟨n, hlt, hI⟩ := many_in_row ha hy (bound t)
  obtain ⟨x, hx, he⟩ := reach s y n hn hp
  refine ⟨x, fun ht ↦ hlt.ne ?_, mem_closure_iff.mpr ?_⟩
  · rw [← ht]
    exact congrArg Prod.snd he
  intro U ho hu
  have hj' : j % 2 = 0 := by omega
  have hf := (open_iff.mp ho).bridge j hj' x hx hu s
  rw [he, hs] at hf
  obtain ⟨b, hb, hb'⟩ := (hI.sdiff (mem_cofinite.mp hf)).nonempty
  exact ⟨_, (not_not.mp hb') _ (List.suffix_refl _), _, hb, rfl⟩

/-- Any neighbourhood at an even node meets both adjacent layers. -/
theorem hit_odd {i j : ℤ} (hi : i % 2 = 0) (hj : j = i + 1 ∨ j = i - 1)
    (x : Node) : pt i x ∈ closure (layer j) := by
  obtain ⟨s, hs⟩ : ∃ s, adj i s = j := by
    rcases hj with rfl | rfl
    · exact ⟨false, rfl⟩
    exact ⟨true, rfl⟩
  apply mem_closure_iff.mpr
  intro U ho hu
  obtain ⟨d, hd⟩ := ((open_iff.mp ho).tree _ _ hu).exists
  obtain ⟨b, hb⟩ := ((open_iff.mp ho).bridge i hi _ (by simp) hd s).exists
  exact ⟨_, hb _ (List.suffix_refl _), in_layer.mpr hs.symm⟩

/-- If an open set hits a layer its closure hits either neighbour. -/
theorem propagate {i j : ℤ} (hj : j = i + 1 ∨ j = i - 1) {U : Set Space} (ho : IsOpen U)
    (h : ∃ x, pt i x ∈ U) : ∃ y, pt j y ∈ closure U := by
  by_cases hi : i % 2 = 1
  · have ha : TreeOpen i (pt i ⁻¹' U) := fun x hx ↦ (open_iff.mp ho).tree _ _ hx
    obtain ⟨x, _, hx⟩ := hit_even hi hj ha h bot
    exact ⟨x, closure_mono (image_preimage_subset _ _) hx⟩
  obtain ⟨x, hx⟩ := h
  obtain ⟨_, hu, y, rfl⟩ := mem_closure_iff.mp (hit_odd (by omega) hj x) U ho hx
  exact ⟨y, subset_closure hu⟩

end TopologyByExample.Kannan
