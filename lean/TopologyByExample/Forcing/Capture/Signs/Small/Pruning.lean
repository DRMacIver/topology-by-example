/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Syntax
public import TopologyByExample.Forcing.Capture.Frame.Rank.Stop
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Stored

/-!
# Pruning finite approximations to a function

A finite set is retained if it can be extended at every argument and
all the required tests continue to hold. On each chart the successive
removals stabilize by the trace chain condition. This gives both
measurability and agreement with the external greatest fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Pruning

open CaptureFrame CaptureVertices CaptureRank CaptureTraces

variable {H E f m A C t d x y : ZFSet.{u}}

/-- The index set is closed under adjoining a pair. -/
def Stable (H : ZFSet.{u}) :=
  ∀ d ∈ H, ∀ x ∈ H, ∀ y ∈ H, insert (ZFSet.pair x y) d ∈ H

/-- A family of permitted finite approximations through which every entry
of the desired function can be decided. -/
def Good (H E t : ZFSet.{u}) (P : ZFSet.{u} → Prop) :=
  ∀ d ∈ H, P d → row E t d ∧ ∀ x ∈ H, ∃ y ∈ H, P (insert (ZFSet.pair x y) d)

/-- The largest such family in the model. -/
def Live (V : Set ZFSet.{u}) (H E t d : ZFSet.{u}) :=
  ∃ A ∈ V, d ∈ A ∧ Good H E t (fun s ↦ s ∈ A)

theorem added_mem : ∀ x ∈ V, ∀ d ∈ V, insert x d ∈ V :=
  fun _ hx _ hd ↦ insert_mem hx hd

theorem added_def : Definable3 V fun a x d ↦ a = insert x d := by
  refine definable_op₂ (fun x d ↦ insert x d) added_mem ?_
  have h : Definable3 V fun a x d ↦ a = x ∨ a ∈ d := by zfdef
  exact h.of_iff fun _ _ ↦ ZFSet.mem_insert_iff.symm

theorem live_def (hh : H ∈ V) (he : E ∈ V) : Definable2 V (Live V H E) := by
  unfold Live Good row
  zfdef [added_def, added_mem]

theorem live_good (V : Set ZFSet.{u}) (H E t : ZFSet.{u}) : Good H E t (Live V H E t) := by
  rintro d hd ⟨A, ha, hd', hg⟩
  refine ⟨(hg d hd hd').1, fun x hx ↦ ?_⟩
  obtain ⟨y, hy, h⟩ := (hg d hd hd').2 x hx
  exact ⟨y, hy, A, ha, h, hg⟩

/-- Remove a finite set failing its test or missing all extensions at some argument. -/
def Remove (H E f A d t : ZFSet.{u}) :=
  ¬ row E (apply f t) d ∨
    ∃ x ∈ H, ∀ y ∈ H, ZFSet.pair (insert (ZFSet.pair x y) d) t ∈ A

theorem remove_def (hh : H ∈ V) (he : E ∈ V) (hf : f ∈ V) :
    Definable3 V (Remove H E f) := by
  unfold Remove row
  zfdef [def_app, app_mem, added_def, added_mem]

theorem pointwise (hs : Stable H) :
    Pointwise V H (tuples V X m) (Remove H E f) := by
  intro A _ B _ t _ h d hd he
  refine he.imp_right ?_
  rintro ⟨x, hx, hy⟩
  exact ⟨x, hx, fun y hy' ↦ h _ (hs d hd x hx y hy') (hy y hy')⟩

variable {G : ZFSet.{u}} {P : ZFSet.{u} → Prop} {α : ZFSet.{u}}

theorem survives (hs : Stable H) (hg : CaptureRank.Chain V H (tuples V X m) (Remove H E f) G)
    (ht : t ∈ tuples V X m) (hp : Good H E (apply f t) P) (hα : α ∈ aleph1In V) :
    ∀ d ∈ H, P d → ZFSet.pair d t ∉ apply G α := by
  revert hα
  induction α using ZFSet.inductionOn with
  | h α ih =>
    intro hα d hd hp' he
    obtain ⟨β, hβ, he⟩ := (hg.iff α hα d hd t ht).mp he
    obtain ⟨x, hx, hz⟩ := he.resolve_left (not_not.mpr (hp d hd hp').1)
    obtain ⟨y, hy, hy'⟩ := (hp d hd hp').2 x hx
    exact ih β hβ (smaller hα hβ) _ (hs d hd x hx y hy) hy' (hz _ hy)

theorem live_iff (hs : Stable H) (hg : CaptureRank.Chain V H (tuples V X m) (Remove H E f) G)
    (ht : t ∈ tuples V X m) (ha : α ∈ aleph1In V)
    (h : ∀ d ∈ H, Remove H E f (apply G α) d t → ZFSet.pair d t ∈ apply G α) (hd : d ∈ H) :
    Live V H E (apply f t) d ↔ ZFSet.pair d t ∉ apply G α := by
  refine ⟨survives hs hg ht (live_good V H E _) ha d hd, fun he ↦ ?_⟩
  have ht' := trans hg.params ht
  have hh := hg.stage ha
  let Q (a : ZFSet.{u}) := ZFSet.pair a t ∉ apply G α
  have hQ : Definable1 V Q := by
    change Definable1 V (fun a ↦ ZFSet.pair a t ∉ apply G α)
    generalize apply G α = K at hh ⊢
    zfdef
  refine ⟨_, sep_mem_of_definable hQ hg.indices, ZFSet.mem_sep.mpr ⟨hd, he⟩,
    fun a ha' hap ↦ ?_⟩
  have h' := (ZFSet.mem_sep.mp hap).2
  have hn : ¬ Remove H E f (apply G α) a t := fun he ↦ h' (h a ha' he)
  refine ⟨of_not_not fun hr ↦ hn (.inl hr), fun x hx ↦ ?_⟩
  by_contra! hy
  exact hn (.inr ⟨x, hx, fun y hy' ↦ by_contra fun hq ↦
    hy y hy' (ZFSet.mem_sep.mpr ⟨hs _ ha' _ hx _ hy', hq⟩)⟩)

end Pruning

end TopologyByExample.Forcing.CaptureSmall
