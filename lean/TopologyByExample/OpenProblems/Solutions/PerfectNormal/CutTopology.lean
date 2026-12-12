/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Cuts

/-!
# Constructing the topology of an interval of cuts

The interval of cuts and its topology are obtained by separation from internal powersets.
The neighbourhood condition uses one included and one excluded coordinate. Comparable
coordinates allow two neighbourhoods to be refined using the same form of data.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]
variable {L a b : ZFSet.{0}} {r : ZFSet.{0} → ZFSet.{0} → Prop}

private def BoundedCut (L a b : ZFSet.{0}) (r : ZFSet.{0} → ZFSet.{0} → Prop)
    (d : ZFSet.{0}) : Prop :=
  a ∈ d ∧ b ∉ d ∧ ∀ i ∈ L, ∀ j ∈ d, r i j → i ∈ d

private theorem definable_boundedCut (hl : L ∈ M) (hr : Definable2 M r)
    (ha : a ∈ L) (hb : b ∈ L) : Definable1 M (BoundedCut L a b r) :=
  (DefinablePred.const_mem (trans hl ha) 0).and
    ((DefinablePred.const_mem (trans hl hb) 0).not.and
      (DefinablePred.ball_const trans hl (DefinablePred.ball trans 1
        ((DefinablePred.reindex hr (fun | 0 => 1 | _ => 0)).imp
          (DefinablePred.mem nonempty 1 2)))))

private def CutOpen (X L U : ZFSet.{0}) : Prop :=
  ∀ d ∈ U, ∃ i ∈ d, ∃ j ∈ L, j ∉ d ∧ ∀ e ∈ X, i ∈ e → j ∉ e → e ∈ U

private theorem definable_cutOpen {X : ZFSet.{0}} (hx : X ∈ M) (hl : L ∈ M) :
    Definable1 M (CutOpen X L) := by
  have hBasic := DefinablePred.ball_const trans hx ((DefinablePred.mem nonempty 2 0).imp
    ((DefinablePred.mem nonempty 1 0).not.imp (DefinablePred.mem nonempty 0 4)))
  exact DefinablePred.ball trans 0 (DefinablePred.bex trans 0
    (DefinablePred.bex_const trans hl ((DefinablePred.mem nonempty 0 2).not.and hBasic)))

/-- Every internally definable strict linear order admits the indicated space of cuts
between two of its points. -/
theorem exists_cutSystem (hl : L ∈ M) (hr : Definable2 M r) (ha : a ∈ L) (hb : b ∈ L)
    (hab : r a b) (irr : ∀ i ∈ L, ¬ r i i)
    (total : ∀ i ∈ L, ∀ j ∈ L, i ≠ j → r i j ∨ r j i)
    (tr : ∀ i ∈ L, ∀ j ∈ L, ∀ k ∈ L, r i j → r j k → r i k) :
    ∃ X T, CutSystem M L X T a b r := by
  classical
  let X := ZFSet.sep (BoundedCut L a b r) (powersetIn M L)
  have hx : X ∈ M := sep_mem_of_definable (definable_boundedCut hl hr ha hb) (powersetIn_mem hl)
  have cut (d : ZFSet.{0}) :
      d ∈ X ↔ d ∈ M ∧ d ⊆ L ∧ a ∈ d ∧ b ∉ d ∧ ∀ i ∈ L, ∀ j ∈ d, r i j → i ∈ d := by
    change d ∈ ZFSet.sep _ _ ↔ _
    rw [ZFSet.mem_sep, mem_powersetIn hl, and_assoc]
    rfl
  let T := ZFSet.sep (CutOpen X L) (powersetIn M X)
  have ht : T ∈ M := sep_mem_of_definable (definable_cutOpen hx hl) (powersetIn_mem hx)
  have hOpen (U : ZFSet.{0}) : U ∈ T ↔ U ∈ M ∧ U ⊆ X ∧ CutOpen X L U := by
    change U ∈ ZFSet.sep _ _ ↔ _
    rw [ZFSet.mem_sep, mem_powersetIn hx, and_assoc]
  have hcoord {i j : ZFSet.{0}} (hi : i ∈ L) (hj : j ∈ L) :
      (∀ d ∈ X, j ∈ d → i ∈ d) ∨ (∀ d ∈ X, i ∈ d → j ∈ d) := by
    by_cases hij : i = j
    · exact Or.inl fun _ _ h ↦ hij.symm ▸ h
    rcases total i hi j hj hij with hij | hji
    · exact Or.inl fun d hd h ↦ ((cut d).mp hd).2.2.2.2 i hi j h hij
    · exact Or.inr fun d hd h ↦ ((cut d).mp hd).2.2.2.2 j hj i h hji
  refine ⟨X, T, hl, hx, ht, hr, ha, hb, hab, irr, total, tr, cut, ⟨?_, ?_, ?_, ?_⟩, ?_, ?_, ?_⟩
  · exact (hOpen X).mpr ⟨hx, fun _ h ↦ h, fun d hd ↦
      ⟨a, ((cut d).mp hd).2.2.1, b, hb, ((cut d).mp hd).2.2.2.1, fun _ he _ _ ↦ he⟩⟩
  · exact fun U hu ↦ ((hOpen U).mp hu).2.1
  · intro U hu V hv
    obtain ⟨huM, huX, hU⟩ := (hOpen U).mp hu
    obtain ⟨hvM, _, hV⟩ := (hOpen V).mp hv
    refine ⟨V ∩ U, (hOpen _).mpr ⟨inter_mem hvM huM,
      fun _ hd ↦ huX (ZFSet.mem_inter.mp hd).2, ?_⟩, fun _ _ ↦ ZFSet.mem_inter⟩
    intro d hd
    obtain ⟨hdV, hdU⟩ := ZFSet.mem_inter.mp hd
    obtain ⟨i, hi, j, hj, hjd, hUi⟩ := hU d hdU
    obtain ⟨i', hi', j', hj', hj'd, hVi⟩ := hV d hdV
    have hdL := ((cut d).mp (huX hdU)).2.1
    have hpos : ∃ k ∈ d, ∀ e ∈ X, k ∈ e → i ∈ e ∧ i' ∈ e := by
      rcases hcoord (hdL hi) (hdL hi') with h | h
      · exact ⟨i', hi', fun e he hk ↦ ⟨h e he hk, hk⟩⟩
      · exact ⟨i, hi, fun e he hk ↦ ⟨hk, h e he hk⟩⟩
    have hneg : ∃ k ∈ L, k ∉ d ∧ ∀ e ∈ X, k ∉ e → j ∉ e ∧ j' ∉ e := by
      rcases hcoord hj hj' with h | h
      · exact ⟨j, hj, hjd, fun e he hk ↦ ⟨hk, fun h' ↦ hk (h e he h')⟩⟩
      · exact ⟨j', hj', hj'd, fun e he hk ↦ ⟨fun h' ↦ hk (h e he h'), hk⟩⟩
    obtain ⟨k, hk, hpos⟩ := hpos
    obtain ⟨l, hl, hld, hneg⟩ := hneg
    refine ⟨k, hk, l, hl, hld, fun e he hke hle ↦ ?_⟩
    obtain ⟨hie, hi'e⟩ := hpos e he hke
    obtain ⟨hje, hj'e⟩ := hneg e he hle
    exact ZFSet.mem_inter.mpr ⟨hVi e he hi'e hj'e, hUi e he hie hje⟩
  · intro F hf hfT
    refine ⟨ZFSet.sUnion F, (hOpen _).mpr ⟨sUnion_mem hf, ?_, ?_⟩,
      fun _ _ ↦ ZFSet.mem_sUnion⟩
    · intro d hd
      obtain ⟨U, hu, hdU⟩ := ZFSet.mem_sUnion.mp hd
      exact ((hOpen U).mp (hfT hu)).2.1 hdU
    · intro d hd
      obtain ⟨U, hu, hdU⟩ := ZFSet.mem_sUnion.mp hd
      obtain ⟨i, hi, j, hj, hjd, hUi⟩ := ((hOpen U).mp (hfT hu)).2.2 d hdU
      exact ⟨i, hi, j, hj, hjd, fun e he hie hje ↦ ZFSet.mem_sUnion.mpr
        ⟨U, hu, hUi e he hie hje⟩⟩
  · exact fun U hu ↦ ((hOpen U).mp hu).2.2
  · intro i hi
    have hdef : Definable1 M (fun d ↦ i ∈ d) := DefinablePred.const_mem (trans hl hi) 0
    refine (hOpen _).mpr ⟨sep_mem_of_definable hdef hx,
      fun _ hd ↦ (ZFSet.mem_sep.mp hd).1, ?_⟩
    intro d hd
    obtain ⟨hdX, hid⟩ := ZFSet.mem_sep.mp hd
    exact ⟨i, hid, b, hb, ((cut d).mp hdX).2.2.2.1,
      fun e he hie _ ↦ ZFSet.mem_sep.mpr ⟨he, hie⟩⟩
  · intro j hj
    have hdef : Definable1 M (fun d ↦ j ∉ d) := (DefinablePred.const_mem (trans hl hj) 0).not
    refine (hOpen _).mpr ⟨sep_mem_of_definable hdef hx, fun _ hd ↦ (ZFSet.mem_sep.mp hd).1, ?_⟩
    intro d hd
    obtain ⟨hdX, hjd⟩ := ZFSet.mem_sep.mp hd
    exact ⟨a, ((cut d).mp hdX).2.2.1, j, hj, hjd, fun e he _ hje ↦
      ZFSet.mem_sep.mpr ⟨he, hje⟩⟩

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
