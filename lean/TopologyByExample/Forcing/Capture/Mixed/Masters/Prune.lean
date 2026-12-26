/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Masters.Reflection
public import TopologyByExample.Forcing.NoNewReals.TreeChain

/-!
# Restricting finite protections

A condition in a model can threaten only paths in designated trees of
that model. In a tower, a finite set of protections can therefore be
cut down and reflected into a model containing the preceding height.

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

variable {Q : ZFSet.{u}}

/-- Discard protections on trees outside the model or outside the targets. -/
def selectPaths (A K B : ZFSet.{u}) :=
  ZFSet.sep (fun d ↦ ∃ T x, d = ZFSet.pair T x ∧ T ∈ A ∧ T ∈ K) B

/-- A finite set of nodes on a common level gives paths after restricting the labels. -/
theorem select_paths (hb : B ∈ fins V) (hl : Level B δ) (hδ : δ ∈ aleph1In V) :
    Paths V A K δ (selectPaths A K B) := by
  obtain ⟨hn, hf⟩ := mem_fins.mp hb
  refine ⟨hf.subset fun _ h ↦ (ZFSet.mem_sep.mp h).1, fun d hd ↦ ?_, ?_, ?_⟩
  · have h := (ZFSet.mem_sep.mp hd).1
    exact isBranch_of_node hδ (hn h) (hl d h)
  · intro T x hx
    obtain ⟨-, _, _, he, h, -⟩ := ZFSet.mem_sep.mp hx
    exact (ZFSet.pair_inj.mp he).1.symm ▸ h
  intro T x hx
  obtain ⟨-, _, _, he, -, h⟩ := ZFSet.mem_sep.mp hx
  exact (ZFSet.pair_inj.mp he).1.symm ▸ h

/-- The selected paths are still a finite set of nodes. -/
theorem select_fins (hb : B ∈ fins V) : selectPaths A K B ∈ fins V := by
  obtain ⟨hn, hf⟩ := mem_fins.mp hb
  exact mem_fins.mpr ⟨fun _ h ↦ hn (ZFSet.mem_sep.mp h).1,
    hf.subset fun _ h ↦ (ZFSet.mem_sep.mp h).1⟩

/-- If all marks are in the model, the discarded paths are automatically safe. -/
theorem free_select (hk : Model V θ K) (hw : Within A a) (hs : a ⊆ K)
    (hf : Free (selectPaths A K B) a) : Free B a := by
  intro d hd c hc he
  obtain ⟨T, ht, x, -, rfl⟩ := hw _ hc
  obtain ⟨_, _, h, _, _, rfl, rfl, hxy⟩ := he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  exact hf _ (ZFSet.mem_sep.mpr ⟨hd, _, _, rfl, ht, (hk.unpair (hs hc)).1⟩) _ hc
    (nodeLe_pair.mpr ⟨rfl, hxy⟩)

/-- All marks of a model condition lie in the model. -/
theorem Condition.model_marks (h : Condition P A a F) (hk : Model V θ K)
    (hp : pack P A a F ∈ K) : a ⊆ K :=
  hk.countable_subset (hk.unpair (hk.unpair hp).2).1 h.small

/-- All marks of a series of model conditions lie in that model. -/
theorem Series.model_marks (h : Series P A Q) (ha : A ∈ V) (hk : Model V θ K)
    (hs : Q ⊆ K) : marks Q ⊆ K := by
  intro c hc
  obtain ⟨_, _, hp, hc⟩ := h.mark hc
  exact ((pack_mem ha).mp (h.sub hp)).model_marks hk (hs hp) hc

/-- A finite set of protected nodes at a higher level can be retained while finding
an extension in a prescribed set inside the elementary submodel. -/
theorem reflect_clear (ha : A ∈ V) (hk : Model V θ K) (hp : p ∈ K)
    (hx : X ∈ K) (hs : X ⊆ conditions P A) (hα : α ∈ K) (hα' : α ∈ γ)
    (hγ : γ ∈ aleph1In V) (hb : B ∈ fins V) (hl : Level B γ) (hf : Clear p B)
    (he : ∀ s ∈ fins V, Level s α → Clear p s →
      ∃ q ∈ X, Further q p ∧ Short q α ∧ Clear q s) :
    ∃ q ∈ X, q ∈ K ∧ Further q p ∧ Clear q B := by
  have hb' := select_paths (A := A) (K := K) hb hl hγ
  have hcut := hb'.cut_mem hk hα
  let C := cut V (selectPaths A K B) α
  have hfc : Clear p C := by
    obtain ⟨_, _, rfl, _, _, rfl, h⟩ := hf
    exact ⟨_, _, rfl, _, _, rfl, free_cut (h.of_subset ZFSet.sep_subset)⟩
  obtain ⟨q, hqk, hq, hqp, hh, hq'⟩ := hk.witness hx
    (P := fun q ↦ Further q p ∧ Short q α ∧ Clear q C)
    ((pure_further 0 1).and ((pure_short 0 2).and (pure_clear 0 3))) [p, α, C]
    (by simp [hp, hα, show C ∈ K from hcut]) (fun _ _ ↦ Iff.rfl)
    (he C hb'.fins level_cut hfc)
  obtain ⟨a, F, rfl⟩ := unpack (hs hq)
  have hc := (pack_mem ha).mp (hs hq)
  exact ⟨_, hq, hqk, hqp, clear_pack.mpr (free_select hk hc.within (hc.model_marks hk hqk)
    (hb'.free_of_cut hα' (short_pack.mp hh) (clear_pack.mp hq')))⟩

end TopologyByExample.Forcing.CaptureMarks
