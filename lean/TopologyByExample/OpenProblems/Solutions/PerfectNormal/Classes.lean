/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Cofinal

/-!
# Countable choices of coordinates in a Souslin order

For an equivalence relation on the nodes, consider those nodes whose entire
extension cone belongs to one class. Distinct classes give incomparable
nodes, so a countable set represents all classes containing such a cone.
In each represented class we can then choose countably many cofinal points.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]

variable {L B : ZFSet.{0}} {r Q : ZFSet.{0} → ZFSet.{0} → Prop}

/-- Countably many representatives suffice for all monochromatic cones. -/
theorem cone_representatives (hl : L ∈ M) (hs : IsBinarySouslinTreeIn M L)
    (hq : Definable2 M Q) (heq : Equivalence Q) :
    ∃ B ∈ M, B ⊆ L ∧ IsCountableIn M B ∧
      ∀ t ∈ L, (∀ u ∈ L, t ⊆ u → Q t u) → ∃ b ∈ B, Q t b := by
  let A := ZFSet.sep (fun t ↦ ∀ u ∈ L, t ⊆ u → Q t u) L
  have ha : A ∈ M := by
    apply sep_mem_of_definable _ hl
    exact DefinablePred.ball_const trans hl
      ((Delta0Pred.subset trans nonempty 1 0).toDefinable.imp
        (DefinablePred.reindex hq (fun | 0 => 1 | _ => 0)))
  have hal : A ⊆ L := ZFSet.sep_subset
  by_contra hn
  apply tree_obstruction hs ha hal (show Definable2 M (fun t u ↦ ¬ Q t u) from
    DefinablePred.not hq)
  · intro i hi j hj h
    exact ⟨fun hij ↦ h ((ZFSet.mem_sep.mp hi).2 j (hal hj) hij),
      fun hji ↦ h (heq.symm ((ZFSet.mem_sep.mp hj).2 i (hal hi) hji))⟩
  intro C hc hca hcc
  by_contra h
  apply hn
  refine ⟨C, hc, hca.trans hal, hcc, fun t ht hmono ↦ ?_⟩
  by_contra hnone
  exact h ⟨t, ZFSet.mem_sep.mpr ⟨ht, hmono⟩,
    fun x hx hxt ↦ hnone ⟨x, hx, heq.symm hxt⟩⟩

/-- Simultaneous cofinal subsets in the classes meeting a countable set.
The union of the choices still belongs to the model. -/
theorem cofinal_classes
    (hl : L ∈ M) (hs : IsBinarySouslinTreeIn M L) (hr : Definable2 M r)
    (irr : ∀ i ∈ L, ¬ r i i)
    (tr : ∀ i ∈ L, ∀ j ∈ L, ∀ k ∈ L, r i j → r j k → r i k)
    (inside : ∀ a ∈ L, ∀ b ∈ L, r a b → ∃ t ∈ L, ∀ u ∈ L, t ⊆ u → r a u ∧ r u b)
    (hq : Definable2 M Q) (hb : B ∈ M) (hbc : IsCountableIn M B) :
    ∃ E ∈ M, E ⊆ L ∧ IsCountableIn M E ∧
      ∀ b ∈ B, ∀ x ∈ L, Q b x → ∃ y ∈ E, Q b y ∧ ¬ r y x := by
  let R (b C : ZFSet.{0}) : Prop := IsCountableIn M C ∧
    ∀ x ∈ L, Q b x → ∃ y ∈ C, Q b y ∧ ¬ r y x
  have hd : Definable2 M R :=
    (DefinablePred.reindex (definable1_isCountableIn (M := M)) (fun _ ↦ 1)).and
      (DefinablePred.ball_const trans hl
        ((DefinablePred.reindex hq (fun | 0 => 1 | _ => 0)).imp (DefinablePred.bex trans 2
          ((DefinablePred.reindex hq (fun | 0 => 2 | _ => 0)).and (DefinablePred.not hr)))))
  have hex : ∀ b ∈ B, ∃ C ∈ powersetIn M L, R b C := by
    intro b h
    let A := ZFSet.sep (fun x ↦ Q b x) L
    have hm : A ∈ M := by
      apply sep_mem_of_definable _ hl
      exact DefinablePred.spec hq (trans hb h)
    have hal : A ⊆ L := ZFSet.sep_subset
    obtain ⟨C, hc, hca, hcc, hco⟩ := tree_cofinal hl hs hr irr tr inside hm hal
    refine ⟨C, (mem_powersetIn hl).mpr ⟨hc, hca.trans hal⟩, hcc, fun x hx hbx ↦ ?_⟩
    obtain ⟨y, hy, hny⟩ := hco x (ZFSet.mem_sep.mpr ⟨hx, hbx⟩)
    exact ⟨y, hy, (ZFSet.mem_sep.mp (hca hy)).2, hny⟩
  obtain ⟨D, hm, hds, hc, hhit, hsmall⟩ :=
    selectCountable hb (powersetIn_mem hl) hbc hd hex
  refine ⟨_, sUnion_mem hm, ?_, isCountableIn_sUnion_of_isCountableIn hm hc ?_, ?_⟩
  · intro y hy
    obtain ⟨C, hC, hyc⟩ := ZFSet.mem_sUnion.mp hy
    exact ((mem_powersetIn hl).mp (hds hC)).2 hyc
  · intro C hC
    obtain ⟨_, _, hcc, _⟩ := hsmall C hC
    exact hcc
  · intro b hbb x hx hbx
    obtain ⟨C, hC, _, hco⟩ := hhit b hbb
    obtain ⟨y, hy, h⟩ := hco x hx hbx
    exact ⟨y, ZFSet.mem_sUnion.mpr ⟨C, hC, hy⟩, h⟩

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
