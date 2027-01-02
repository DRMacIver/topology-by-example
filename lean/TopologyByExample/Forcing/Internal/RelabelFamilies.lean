/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Relabel
public import TopologyByExample.Forcing.Internal.Alpha

/-!
# Indexed families and the two amalgamation conditions

The lifted operation changes every set in an indexed family. Indexing
sets stay fixed. This calculation works both for countable families of
converging sets and for covers of any size.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Relabel

open TransitiveModel Internal

variable {M : Set ZFSet.{u}} [TransitiveZF M] {X τ A B U V x y f : ZFSet.{u}} (e : Relabel M X)

variable {I i : ZFSet.{u}}

/-- Apply the direct image to each value of a family with unchanged index set. -/
def indexed (hi : I ∈ M) (f : ZFSet.{u}) := ((fixed hi).prod e.power).image f

theorem forall_indexed (hi : I ∈ M) {P : ZFSet.{u} → Prop} :
    (∀ g ∈ funsIn M I (powersetIn M (e.image X)), P g) ↔
      ∀ f ∈ funsIn M I (powersetIn M X), P (e.indexed hi f) := by
  rw [e.powerset]
  simpa only [fixed_image, indexed] using (fixed hi).forall_functions e.power (P := P)

theorem exists_indexed (hi : I ∈ M) {P : ZFSet.{u} → Prop} :
    (∃ g ∈ funsIn M I (powersetIn M (e.image X)), P g) ↔
      ∃ f ∈ funsIn M I (powersetIn M X), P (e.indexed hi f) := by
  rw [e.powerset]
  simpa only [fixed_image, indexed] using (fixed hi).exists_functions e.power (P := P)

theorem indexed_apply (hi : I ∈ M) (hf : f ∈ funsIn M I (powersetIn M X)) (h : i ∈ I) :
    apply (e.indexed hi f) i = e.image (apply f i) :=
  (fixed hi).value e.power ((mem_funsIn hi e.power.mem).mp hf).2 h

include e in
theorem indexed_part (hi : I ∈ M) (hf : f ∈ funsIn M I (powersetIn M X)) (h : i ∈ I) :
    apply f i ∈ powersetIn M X :=
  apply_mem_codomain ((mem_funsIn hi e.power.mem).mp hf).2 h

theorem finite_diff (ha : A ∈ powersetIn M X) (hb : B ∈ powersetIn M X) :
    IsFiniteIn M (e.image A \ e.image B) ↔ IsFiniteIn M (A \ B) := by
  rw [e.sdiff (e.sub ha) (e.sub hb)]
  exact e.finite_part ((mem_powersetIn e.mem).mpr ⟨sdiff_mem (e.part ha).mem (e.part hb).mem,
    fun _ hx ↦ e.sub ha (ZFSet.mem_sdiff.mp hx).1⟩)

theorem finite_inter (ha : A ∈ powersetIn M X) (hb : B ∈ powersetIn M X) :
    IsFiniteIn M (e.image A ∩ e.image B) ↔ IsFiniteIn M (A ∩ B) := by
  rw [e.inter (e.sub ha) (e.sub hb)]
  exact e.finite_part ((mem_powersetIn e.mem).mpr ⟨inter_mem (e.part ha).mem (e.part hb).mem,
    fun _ hx ↦ e.sub ha (ZFSet.mem_inter.mp hx).1⟩)

variable (h : τ ∈ powersetIn M (powersetIn M X))
include h

theorem convergingSet (hx : x ∈ X) (ha : A ∈ powersetIn M X) :
    ConvergingSet M (e.family τ) (e.label x) (e.image A) ↔ ConvergingSet M τ x A := by
  rw [ConvergingSet, ConvergingSet, e.countable_part ha, e.finite_part ha, e.forall_family]
  refine and_congr_right' <| and_congr_right' <| forall₂_congr fun U hu ↦ ?_
  have ht := e.power.sub h hu
  rw [e.label_part hx ht, e.finite_diff ha ht]

theorem amalgamates {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : ∀ D ∈ powersetIn M X, ∀ A ∈ powersetIn M X, R (e.image D) (e.image A) ↔ R D A) :
    Amalgamates M R (e.image X) (e.family τ) ↔ Amalgamates M R X τ := by
  rw [Amalgamates, Amalgamates, e.forall_image]
  refine forall₂_congr fun x hx ↦ (e.forall_indexed omega_mem).trans <| forall₂_congr fun s hs ↦ ?_
  have hm := fun {n} (hn : n ∈ ZFSet.omega) ↦ e.indexed_part omega_mem hs hn
  have he := fun {n} (hn : n ∈ ZFSet.omega) ↦ e.indexed_apply omega_mem hs hn
  refine imp_congr (forall₂_congr fun n hn ↦ ?_) <| e.exists_power.trans <|
    exists_congr fun A ↦ and_congr_right fun ha ↦ and_congr ?_ <|
      and_congr (e.convergingSet h hx ha) (forall₂_congr fun n hn ↦ ?_)
  · rw [he hn, e.convergingSet h hx (hm hn)]
  · rw [e.forall_image]
    refine forall₂_congr fun y hy ↦ exists_congr fun n ↦ and_congr_right fun hn ↦ ?_
    rw [he hn, e.label_part (e.sub ha hy) (hm hn)]
  · rw [he hn, hr _ (hm hn) _ ha]

theorem alphaOne : AlphaOne M (e.image X) (e.family τ) ↔ AlphaOne M X τ :=
  e.amalgamates h fun _ hd _ ha ↦ e.finite_diff hd ha

theorem alphaTwo : AlphaTwo M (e.image X) (e.family τ) ↔ AlphaTwo M X τ :=
  e.amalgamates h fun _ hd _ ha ↦ not_congr (e.finite_inter hd ha)

end TopologyByExample.Forcing.Relabel
