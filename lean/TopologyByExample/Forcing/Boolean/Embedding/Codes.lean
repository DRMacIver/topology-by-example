/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Embedding.Values

/-!
# Computing the induced Boolean map inside the ground model

On sets of conditions, take the image under the graph of the embedding
and then the regular open hull. This formula agrees with the external
map on all regular open codes. It is definable in the model, so it also
acts on coded families and restricts to the internal algebras.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

open TransitiveModel ForcingPoset

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q R : ForcingPoset M}
  (i : CompleteEmbedding P Q) {p q s : ZFSet.{u}}

/-- Direct image of a set of conditions under the graph. -/
def imageCode (s : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun q ↦ ∃ p ∈ s, ZFSet.pair p q ∈ i.fn) Q.P

theorem mem_imageCode :
    q ∈ i.imageCode s ↔ q ∈ Q.P ∧ ∃ p ∈ s, ZFSet.pair p q ∈ i.fn :=
  ZFSet.mem_sep

theorem imageCode_mem (hs : s ∈ M) : i.imageCode s ∈ M :=
  sep_mem_of_definable (P := fun q ↦ ∃ p ∈ s, ZFSet.pair p q ∈ i.fn)
    (Delta0Pred.bex_const TransitiveModel.trans hs
      (Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty
        i.fn_mem 0 1)).toDefinable Q.P_mem

theorem delta0_mem_imageCode (j k : ℕ) :
    Delta0Pred M (fun ρ ↦ ρ j ∈ i.imageCode (ρ k)) :=
  ((Delta0Pred.mem_const Q.P_mem j).and
    (Delta0Pred.bex TransitiveModel.trans k
      (Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty
        i.fn_mem 0 (j + 1)))).of_iff fun _ _ ↦ i.mem_imageCode.symm

theorem delta0_eq_imageCode (j k : ℕ) :
    Delta0Pred M (fun ρ ↦ ρ j = i.imageCode (ρ k)) := by
  have h₁ := Delta0Pred.ball TransitiveModel.trans j (i.delta0_mem_imageCode 0 (k + 1))
  have h₂ := Delta0Pred.ball_const TransitiveModel.trans Q.P_mem
    ((i.delta0_mem_imageCode 0 (k + 1)).imp
      (Delta0Pred.mem TransitiveModel.nonempty 0 (j + 1)))
  refine (h₁.and h₂).of_iff fun ρ _ ↦ ?_
  change ((ρ j ⊆ i.imageCode (ρ k)) ∧ ∀ q ∈ Q.P, q ∈ i.imageCode (ρ k) → q ∈ ρ j) ↔ _
  constructor
  · rintro ⟨h, h'⟩
    exact ZFSet.ext fun q ↦ ⟨fun hq ↦ h hq, fun hq ↦ h' q (i.mem_imageCode.mp hq).1 hq⟩
  · rintro h
    rw [h]
    exact ⟨fun _ hq ↦ hq, fun _ _ hq ↦ hq⟩

/-- Regularise the direct image. -/
def mapCode (s : ZFSet.{u}) : ZFSet.{u} := Q.hull (i.imageCode s)

theorem mapCode_mem (hs : s ∈ M) : i.mapCode s ∈ M := Q.hull_mem (i.imageCode_mem hs)

theorem mapCode_definable : Definable2 M (fun s t ↦ t = i.mapCode s) := by
  refine (DefinablePred.ex ((i.delta0_eq_imageCode 0 1).and
    (Q.delta0_eq_hull 2 0)).toDefinable).of_iff fun ρ hρ ↦ ?_
  change (∃ t ∈ M, t = i.imageCode (ρ 0) ∧ ρ 1 = Q.hull t) ↔ _
  exact ⟨fun ⟨_, _, ht, h⟩ ↦ h.trans (congrArg Q.hull ht),
    fun h ↦ ⟨_, i.imageCode_mem (hρ 0), rfl, h⟩⟩

theorem values_generatedValue (s : ZFSet.{u}) :
    i.values (P.generatedValue s) = Q.generatedValue (i.imageCode s) := by
  unfold generatedValue
  simp only [map_iSup, values_principal]
  apply le_antisymm
  · refine iSup_le fun p ↦ iSup_le fun hp ↦ ?_
    have h := i.apply_mem_P p.property
    have hm : apply i.fn p.val ∈ i.imageCode s :=
      i.mem_imageCode.mpr ⟨h, _, hp, i.graph_pair p.property⟩
    exact le_iSup₂_of_le (⟨_, h⟩ : Q.Conditions) hm le_rfl
  · refine iSup_le fun q ↦ iSup_le fun hq ↦ ?_
    obtain ⟨_, p, hp, hpair⟩ := i.mem_imageCode.mp hq
    have h := (ZFSet.pair_mem_prod.mp (i.isFunc.1 hpair)).1
    have he : i.condition (P.cond p h) = OrderDual.toDual q :=
      congrArg OrderDual.toDual (Subtype.ext
        (apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hpair))
    rw [← he]
    exact le_iSup₂_of_le (⟨_, h⟩ : P.Conditions) hp le_rfl

theorem mapCode_openCode (a : P.Values) :
    i.mapCode (P.openCode a) = Q.openCode (i.values a) := by
  rw [mapCode, ← openCode_generatedValue, ← i.values_generatedValue, generatedValue_openCode]

theorem values_mem {a : P.Values} (ha : a ∈ P.completion) : i.values a ∈ Q.completion := by
  rw [mem_completion, ← i.mapCode_openCode]
  exact i.mapCode_mem ha

theorem mapCode_basicOpen (hp : p ∈ P.P) :
    i.mapCode (P.basicOpen p) = Q.basicOpen (apply i.fn p) := by
  rw [basicOpen_eq hp, basicOpen_eq (i.apply_mem_P hp), i.mapCode_openCode, i.values_cond hp]

theorem mapCode_regular (hs : s ∈ P.regularCodes) : i.mapCode s ∈ Q.regularCodes := by
  obtain ⟨a, ha, rfl⟩ := P.mem_regularCodes.mp hs
  exact Q.mem_regularCodes.mpr ⟨_, i.values_mem ha, (i.mapCode_openCode a).symm⟩

theorem mapCode_positive (hs : s ∈ P.positive) : i.mapCode s ∈ Q.positive := by
  obtain ⟨a, ha, hne, rfl⟩ := P.mem_positive.mp hs
  exact Q.mem_positive.mpr ⟨_, i.values_mem ha, i.values_ne_bot hne, (i.mapCode_openCode a).symm⟩

theorem mapCode_id (hs : s ∈ P.regularCodes) : (id P).mapCode s = s := by
  obtain ⟨a, _, rfl⟩ := P.mem_regularCodes.mp hs
  rw [mapCode_openCode, values_id, CompleteLatticeHom.id_apply]

theorem mapCode_comp (j : CompleteEmbedding Q R) (hs : s ∈ P.regularCodes) :
    (j.comp i).mapCode s = j.mapCode (i.mapCode s) := by
  obtain ⟨a, _, rfl⟩ := P.mem_regularCodes.mp hs
  rw [mapCode_openCode, mapCode_openCode, mapCode_openCode, values_comp,
    CompleteLatticeHom.comp_apply]

end TopologyByExample.Forcing.CompleteEmbedding
