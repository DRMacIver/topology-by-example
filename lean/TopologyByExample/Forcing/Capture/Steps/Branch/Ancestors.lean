/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Meet
public import TopologyByExample.Forcing.Capture.Steps.Branch.Numbered

/-!
# Commuting surjections by numbered ancestors

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureGuides
open CaptureVertices (def_app app_mem graph)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {Ω π α β γ η ξ k l a b n B D E X Y R S T p q x y z f m t L A g d u v e : ZFSet.{u}}

namespace Numbered

variable (H : Numbered V S L π)
include H

/-- Each projected letter is again a letter. -/
theorem down_mem (hb : β ∈ aleph1In V) (ha : α ∈ aleph1In V) (hs : α ⊆ β)
    (hl : l ∈ ZFSet.omega) : down π β α l ∈ ZFSet.omega :=
  apply_mem_codomain (H.connects _ hb _ ha hs).1 hl

/-- An extension projects to the unique number of the smaller node. -/
theorem ancestor (hb : β ∈ aleph1In V) (ha : α ∈ aleph1In V) (hl : l ∈ ZFSet.omega)
    (hk : k ∈ ZFSet.omega) (hy : y ∈ S) (hey : nameOf L β l = ZFSet.pair y n)
    (hex : nameOf L α k = ZFSet.pair x n) (hxy : x ⊆ y) : down π β α l = k := by
  have hs : α ⊆ β := by
    rw [← H.dom_eq ha hk hex, ← H.dom_eq hb hl hey]
    exact finSeqs_subset_dom_of_subset hxy
  obtain ⟨u, -, v, -, m, -, hu, hv, huv⟩ := (H.connects _ hb _ ha hs).2 _ hl
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hv.symm.trans hey)
  have hh := H.down_mem hb ha hs hl
  have he := TreePoset.eq_of_dom (TreePoset.tree_isFunction H.souslin hy) huv hxy
    ((H.dom_eq ha hh hu).trans (H.dom_eq ha hk hex).symm)
  subst u
  exact (H.level _ ha).2.2 _ hh _ hk (hu.trans hex.symm)

/-- The numbered tree gives a system of commuting surjections. -/
theorem levels : Levels V (aleph1In V) π where
  height := .inl rfl
  mem := H.table
  func _ hb _ ha hs := (H.connects _ hb _ ha hs).1
  onto β hb α ha hs k hk := by
    obtain ⟨x, hx, hdx, n, hn, hex⟩ := (H.level _ ha).1 _ hk
    obtain ⟨y, hy, hdy, hxy⟩ := H.souslin.2.2.2.2.1 _ hx β hb (hdx.symm ▸ hs)
    obtain ⟨l, hl, hey⟩ := (H.level _ hb).2.1 _ hy hdy _ hn
    exact ⟨_, hl, H.ancestor hb ha hl hk hy hey hex hxy⟩
  refl β hb l hl := by
    obtain ⟨x, hx, -, n, -, he⟩ := (H.level _ hb).1 _ hl
    exact H.ancestor hb hb hl hl hx he he (fun _ h ↦ h)
  comp γ hg β hb α ha hab hbg l hl := by
    obtain ⟨y, -, z, hz, n, -, hey, hez, hyz⟩ := (H.connects _ hg _ hb hbg).2 _ hl
    have hk := H.down_mem hg hb hbg hl
    obtain ⟨x, -, u, -, m, -, hex, heu, hxu⟩ := (H.connects _ hb _ ha hab).2 _ hk
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (heu.symm.trans hey)
    exact (H.ancestor hg ha hl (H.down_mem hb ha hab hk) hz hez hex
      (fun _ h ↦ hyz (hxu h))).symm

/-- Regions containing comparable nodes of the same copy are compatible. -/
theorem compat (hp : p ∈ (order H.levels).P) (hq : q ∈ (order H.levels).P)
    (ha : α ∈ aleph1In V) (hb : β ∈ aleph1In V) (hk : k ∈ ZFSet.omega) (hl : l ∈ ZFSet.omega)
    (hk' : ZFSet.pair α k ∈ p) (hl' : ZFSet.pair β l ∈ q)
    (hy : y ∈ S) (hex : nameOf L α k = ZFSet.pair x n)
    (hey : nameOf L β l = ZFSet.pair y n) (hxy : x ⊆ y) :
    (order H.levels).Compat p q := by
  have hs : α ⊆ β := by
    rw [← H.dom_eq ha hk hex, ← H.dom_eq hb hl hey]
    exact finSeqs_subset_dom_of_subset hxy
  have hd := H.ancestor hb ha hl hk hy hey hex hxy
  have ht := mem_cones H.levels ha hk
  exact ⟨_, mem_cones H.levels hb hl,
    (cone_le H.levels ht (mem_cone.mpr ⟨hb, hl, hs, hd⟩)).trans (cone_le H.levels hp hk'),
    cone_le H.levels hq hl'⟩

end Numbered

end TopologyByExample.Forcing.CaptureBranch
