/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.UniformData

/-!
# Uniform descriptions of the two labelled orders

When both conditions are in the specified domain, block extension
can be tested on the two projections. This describes the order
independently of the proofs of membership in a transitive model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel FSFrame TreePoset CaptureFormula

/-- The conditions of the block order. -/
def blockDomain (V : Set ZFSet.{u}) [TransitiveModel V] (d H D : ZFSet.{u}) :=
  ZFSet.prod (finSubsetsIn V (blocks (finSubsetsIn V d) H D)) (finSubsetsIn V (tags d))

/-- The conditions of the colouring order. -/
def colourDomain (V : Set ZFSet.{u}) [TransitiveModel V] (d H : ZFSet.{u}) :=
  colourConditions (finSubsetsIn V (triples d)) d H

/-- Extension on the domain of the block order. -/
def Strengthens (d H p q : ZFSet.{u}) : Prop :=
  pairFst q ⊆ pairFst p ∧ pairSnd q ⊆ pairSnd p ∧
    ∀ b ∈ pairFst p, b ∉ pairFst q → ∀ a ∈ pairSnd q, Respects d H b a

/-- The block stage relation on labels. -/
def BlockRule (V : Set ZFSet.{u}) [TransitiveModel V] (W d H D e R : ZFSet.{u}) : Prop :=
  let P := blockDomain V d H D
  ∀ i ∈ W, ∀ j ∈ W, ZFSet.pair i j ∈ R ↔
    ∀ p ∈ P, ∀ q ∈ P, Decodes P (ZFSet.pair ∅ ∅) e i p →
      Decodes P (ZFSet.pair ∅ ∅) e j q → Strengthens d H p q

/-- The colouring stage relation on labels. -/
def ColourRule (V : Set ZFSet.{u}) [TransitiveModel V] (W d H e R : ZFSet.{u}) : Prop :=
  let P := colourDomain V d H
  ∀ i ∈ W, ∀ j ∈ W, ZFSet.pair i j ∈ R ↔
    ∀ p ∈ P, ∀ q ∈ P, Decodes P ∅ e i p → Decodes P ∅ e j q → q ⊆ p

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W d H D e R p q : ZFSet.{u}}

theorem strengthens_iff (hd : d ∈ V) (hH : H ∈ V) (hD : D ∈ V)
    (hp : p ∈ blockDomain V d H D) (hq : q ∈ blockDomain V d H D) :
    Strengthens d H p q ↔ (blockOrder hd hH hD).Le p q := by
  obtain ⟨s, hs, P, hP, rfl⟩ := ZFSet.mem_prod.mp hp
  obtain ⟨r, hr, Q, hQ, rfl⟩ := ZFSet.mem_prod.mp hq
  simp only [Strengthens, pairFst_pair, pairSnd_pair, block_le, hs, hP, hr, hQ, true_and]

theorem blockRule_iff (hd : d ∈ V) (hH : H ∈ V) (hD : D ∈ V) :
    BlockRule V W d H D e R ↔ Copy (blockOrder hd hH hD) W e R := by
  unfold BlockRule Copy Presents
  exact forall_congr' fun _ ↦ forall_congr' fun _ ↦ forall_congr' fun _ ↦ forall_congr' fun _ ↦
    iff_congr Iff.rfl (forall_congr' fun _ ↦ forall_congr' fun hp ↦
      forall_congr' fun _ ↦ forall_congr' fun hq ↦ forall_congr' fun _ ↦ forall_congr' fun _ ↦
        strengthens_iff hd hH hD hp hq)

theorem colourRule_iff (hd : d ∈ V) (hH : H ∈ V) :
    ColourRule V W d H e R ↔ Copy (colourOrder hd hH) W e R := by
  unfold ColourRule Copy Presents
  exact forall_congr' fun _ ↦ forall_congr' fun _ ↦ forall_congr' fun _ ↦ forall_congr' fun _ ↦
    iff_congr Iff.rfl (forall_congr' fun _ ↦ forall_congr' fun hp ↦
      forall_congr' fun _ ↦ forall_congr' fun hq ↦ forall_congr' fun _ ↦ forall_congr' fun _ ↦
        (Iff.trans (colour_le hd hH) ((and_iff_right hp).trans (and_iff_right hq))).symm)

private theorem term_blockDomain : Term.{u} fun V _ ρ ↦ blockDomain V (ρ 0) (ρ 1) (ρ 2) := by
  unfold blockDomain tags
  uform_auto [term_blocks]

private theorem uniform_strengthens : Uniform.{u} fun _ _ ρ ↦
    Strengthens (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold Strengthens Respects Inside Hit Forbids
  uform_auto [term_first, term_second]

theorem uniform_blockRule : Uniform.{u} fun V _ ρ ↦
    BlockRule V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  dsimp only [BlockRule]
  uform_auto [term_blockDomain, uniform_decodes, uniform_strengthens]

private theorem term_colourDomain : Term.{u} fun V _ ρ ↦ colourDomain V (ρ 0) (ρ 1) := by
  refine Term.of_mem (fun _ _ _ h ↦ (colourOrder (h 0) (h 1)).P_mem) ?_
  simp only [colourDomain, colourConditions, ZFSet.mem_sep, triples, Safe, mark]
  uform_auto

theorem uniform_colourRule : Uniform.{u} fun V _ ρ ↦
    ColourRule V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  dsimp only [ColourRule]
  uform_auto [term_colourDomain, uniform_decodes]

end TopologyByExample.Forcing.DowCompacta
