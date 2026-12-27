/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Masters.Prune
public import TopologyByExample.Forcing.Capture.Mixed.Masters.Single

/-!
# Prescribing protections above a model

Cut the paths to the height of the model and keep their restrictions
there. Every mark of the resulting master belongs to the model, so
this suffices even when some prescribed trees are outside the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- A ceiling may be raised. -/
theorem Short.mono (h : Short p δ) (hs : δ ⊆ γ) : Short p γ := by
  obtain ⟨_, _, rfl, _, _, rfl, hh⟩ := h
  exact ⟨_, _, rfl, _, _, rfl, hh.raise hs⟩

/-- Protection passes to an arbitrary cut. -/
theorem Clear.cut (h : Clear p B) (V : Set ZFSet.{u}) [TransitiveModel V] (δ : ZFSet.{u}) :
    Clear p (TreePoset.cut V B δ) := by
  obtain ⟨_, _, rfl, _, _, rfl, hh⟩ := h
  exact ⟨_, _, rfl, _, _, rfl, free_cut hh⟩

/-- Every model condition is short at and above the height of that model. -/
theorem short_of_model (ha : A ∈ V) (hk : Model V θ K) (hp : p ∈ conditions P A)
    (hpk : p ∈ K) (hγ : γ ∈ aleph1In V) (hs : Model.height V K ⊆ γ) : Short p γ := by
  obtain ⟨_, _, rfl⟩ := unpack hp
  exact short_pack.mpr (((pack_mem ha).mp hp).ceiling hk hpk hγ hs).1

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- A product master preserving an arbitrary finite set of nodes on a high level. -/
theorem Sound.high (h : Sound P A) (hf : Quiet P) (hk : Model M.carrier θ K)
    (hp : p ∈ conditions P A) (hpk : p ∈ K) (hs : Model.height M.carrier K ⊆ γ)
    (hb : B ∈ fins M.carrier) (hl : Level B γ) (hc : Clear p B) :
    ∃ q, (poset P h.mem).Le q p ∧ Master (poset P h.mem) P K q ∧ Short q γ ∧ Clear q B := by
  set δ := Model.height M.carrier K
  obtain ⟨hn, hb'⟩ := mem_fins.mp hb
  have hcut : cut M.carrier B δ ∈ fins M.carrier := cut_mem_fins (funs_of_nodes hn) hb'
  have hb₀ := select_paths (A := A) (K := K) hcut level_cut hk.height_mem
  obtain ⟨Q, hQ⟩ := h.single hf hk hp hpk hb₀ (trans fins_mem (select_fins hcut))
    ((hc.cut M.carrier δ).mono ZFSet.sep_subset)
  have hm := hQ.toSeries.model_marks h.mem hk hQ.model
  have hh := free_select hk hQ.condition.within hm (hQ.free hQ.clear_all)
  exact ⟨_, hQ.below hQ.start, hQ.master hk, hQ.short.mono hs,
    clear_pack.mpr (NoNewReals.free_of_cut hb hl hk.height_mem hs hQ.bound hh)⟩

end TopologyByExample.Forcing.CaptureMarks
