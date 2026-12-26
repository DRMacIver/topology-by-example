/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17

/-!
# A winning Banach–Mazur strategy gives Baire box powers

Play a copy of the strategy in each coordinate. After each answer take a
smaller open box inside the next dense open set. Points winning all the
coordinate plays together meet every prescribed dense open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Galvin

open Opit2Ch01To17

/-- Baireness for the box topology on a power. -/
public abbrev BoxBaire (I X : Type) [TopologicalSpace X] :=
  @IsBaireSpace (I → X) (boxPowerTopology I X)

/-- The basic open boxes of the box topology. -/
@[expose] public def boxes (I X : Type) [TopologicalSpace X] : Set (Set (I → X)) :=
  {S | ∃ U : I → Set X, (∀ i, IsOpen (U i)) ∧ S = pi univ U}

/-- Open boxes form a basis. -/
public theorem basis (I X : Type) [TopologicalSpace X] :
    @IsTopologicalBasis (I → X) (boxPowerTopology I X) (boxes I X) := by
  let _ := boxPowerTopology I X
  refine isTopologicalBasis_of_subbasis_of_finiteInter rfl ⟨?_, ?_⟩
  · exact ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ, (pi_univ _).symm⟩
  rintro _ ⟨U, hu, rfl⟩ _ ⟨V, hv, rfl⟩
  exact ⟨fun i ↦ U i ∩ V i, fun i ↦ (hu i).inter (hv i), pi_inter_distrib.symm⟩

variable {I X : Type} [TopologicalSpace X]

/-- One move in each coordinate. -/
public abbrev Moves (I X : Type) [TopologicalSpace X] :=
  {U : I → Set X // ∀ i, IsOpen (U i) ∧ (U i).Nonempty}

/-- Every move gives a nonempty basic box. -/
public theorem move_nonempty (U : Moves I X) : (pi univ U.val).Nonempty :=
  univ_pi_nonempty_iff.mpr fun i ↦ (U.property i).2

/-- Every move gives an open box. -/
public theorem move_open (U : Moves I X) :
    @IsOpen (I → X) (boxPowerTopology I X) (pi univ U.val) := by
  let _ := boxPowerTopology I X
  exact (basis I X).isOpen ⟨U.val, fun i ↦ (U.property i).1, rfl⟩

/-- Every nonempty open set contains a move. -/
public theorem refine_open {S : Set (I → X)}
    (ho : @IsOpen _ (boxPowerTopology I X) S) (hn : S.Nonempty) :
    ∃ U : Moves I X, pi univ U.val ⊆ S := by
  let _ := boxPowerTopology I X
  obtain ⟨x, hx⟩ := hn
  obtain ⟨_, ⟨U, hu, rfl⟩, hx', hs⟩ := (basis I X).exists_subset_of_mem_open hx ho
  exact ⟨⟨U, fun i ↦ ⟨hu i, x i, hx' i (mem_univ _)⟩⟩, hs⟩

private theorem move_mono (U V : Moves I X) (h : pi univ U.val ⊆ pi univ V.val) (i : I) :
    U.val i ⊆ V.val i :=
  (subset_eval_image_pi (move_nonempty U) i).trans ((image_mono h).trans eval_image_univ_pi_subset)

private theorem play {A : Type} (a : A) (next : ∀ n : ℕ, (Fin (n + 1) → A) → A) :
    ∃ p : ℕ → A, p 0 = a ∧ ∀ n, p (n + 1) = next n (fun i ↦ p i.val) := by
  let p : ℕ → A := wellFounded_lt.fix fun n old ↦
    match n with
    | 0 => a
    | n + 1 => next n (fun i ↦ old i.val i.isLt)
  exact ⟨p, WellFounded.fix_eq _ _ _, fun _ ↦ WellFounded.fix_eq _ _ _⟩

/-- A strategy winning the game on one space makes every box power Baire. -/
public theorem all_box_powers (h : TwoWinsBM X) (I : Type) : BoxBaire I X := by
  let _ := boxPowerTopology I X
  obtain ⟨τ, hτ, hw⟩ := h
  intro U hU
  refine dense_iff_inter_open.mpr fun S ho hn ↦ ?_
  obtain ⟨A, ha⟩ := refine_open ho hn
  let reply (n : ℕ) (p : Fin (n + 1) → Moves I X) : Moves I X :=
    ⟨fun i ↦ τ n (fun j ↦ (p j).val i), fun i ↦
      ⟨(hτ n _ (fun j ↦ (p j).property i)).1, (hτ n _ (fun j ↦ (p j).property i)).2.1⟩⟩
  have step (n) (p : Fin (n + 1) → Moves I X) :
      ∃ V : Moves I X, pi univ V.val ⊆ pi univ (reply n p).val ∩ U n := by
    have hr := move_open (reply n p)
    exact refine_open (hr.inter (hU n).1)
      ((hU n).2.inter_open_nonempty _ hr (move_nonempty _))
  choose next hn using step
  obtain ⟨p, hp, he⟩ := play A next
  let R n := reply n (fun i ↦ p i.val)
  have hs (n) : pi univ (p (n + 1)).val ⊆ pi univ (R n).val ∩ U n := by
    rw [he n]
    exact hn n _
  have hm (i : I) (n : ℕ) : (p (n + 1)).val i ⊆ (R n).val i :=
    move_mono _ _ ((hs n).trans inter_subset_left) i
  have hx (i) : ∃ x, ∀ n, x ∈ (p n).val i := by
    obtain ⟨x, hx⟩ := hw (fun n ↦ (p n).val i) (fun n ↦ (p n).property i) (hm i)
    exact ⟨x, fun n ↦ (hτ n (fun j ↦ (p j.val).val i)
      (fun j ↦ (p j.val).property i)).2.2 (mem_iInter.mp hx n)⟩
  choose x hx' using hx
  refine ⟨x, ha ?_, mem_iInter.mpr fun n ↦ (hs n (fun i _ ↦ hx' i (n + 1))).2⟩
  rw [← hp]
  exact fun i _ ↦ hx' i 0

end TopologyByExample.OpenProblems.Resolved.Galvin
