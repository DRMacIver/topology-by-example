/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.ReduceNames

/-!
# Writing finitely many requests at one parameter

Use one earlier code per name or field. Distinct germs ensure
that the codes for the names are distinct, so that their positive
subcollection specifies all the requested signs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Diagram

open Germ Walsh Program CaptureGuides CaptureVertices Filter

variable {E W Y U Z f v g u x y t l : ZFSet.{u}} {R T : ZFSet.{u} → Prop}

variable {F F' : Name.{u}} {G : Field.{u}} {σ : Name.{u} → Prop}
  {A : Set (Name.{u})} {H : Set (Field.{u})} {d n : ℕ}

theorem collect {ι : Type*} {I : Set ι} (hi : I.Finite) {f : ι → ZFSet.{u}}
    (h : ∀ i ∈ I, f i ∈ E) :
    ∃ A, Small E A ∧ ∀ x, x ∈ A ↔ ∃ i ∈ I, f i = x := by
  refine ⟨ZFSet.sep (fun x ↦ x ∈ f '' I) E,
    ⟨(hi.image f).subset (fun _ he ↦ (ZFSet.mem_sep.mp he).2), ZFSet.sep_subset⟩, ?_⟩
  exact fun _ ↦ ZFSet.mem_sep.trans (and_iff_right_of_imp fun ⟨_, he, hh⟩ ↦ hh ▸ h _ he)

/-- An earlier finite list of names with designated positive entries. -/
structure Naming (S B E W U t A c : ZFSet.{u}) : Prop where
  /-- There are finitely many names. -/
  listed : Small E A
  /-- The positive entries also form a finite set. -/
  yes : Small E c
  /-- Each entry is an array. -/
  arrays : ∀ f ∈ A, Array S B f
  /-- Each variable is in the indicated pool. -/
  allowed : ∀ f ∈ A, ∀ l ∈ ZFSet.omega, atLetter f t l ∈ W
  /-- Each variable escapes every fixed assignment. -/
  moving : ∀ f ∈ A, ∀ x ∈ S, Large U fun l ↦ atLetter f t l ≠ x
  /-- Pairs of names are distinct on the filter. -/
  apart : ∀ f ∈ A, ∀ g ∈ A, f ≠ g → Large U fun l ↦ atLetter f t l ≠ atLetter g t l

theorem record_names (hu : Ultra V U) (hc : Compatible U σ)
    (ha : A.Finite) (hsep : Separated U A) (hm : ∀ F ∈ A, Moves S B E W U F)
    (ht : ∀ F ∈ A, Names S B E F t) :
    ∃ a c, Naming S B E W U t a c ∧ ∀ Z, ∀ l ∈ ZFSet.omega,
      (∀ f ∈ a, atLetter f t l ∈ Z ↔ f ∈ c) → ∀ F ∈ A, Matches σ Z F l := by
  classical
  unfold Names at ht
  choose! f hf hh he using ht
  obtain ⟨a, ha', ha''⟩ := collect ha hf
  let C := {F ∈ A | σ F}
  obtain ⟨c, hc', hc''⟩ := collect (ha.subset (show C ⊆ A from fun _ h ↦ h.1))
    (f := f) fun _ h ↦ hf _ h.1
  refine ⟨_, _, ⟨ha', hc', ?_, ?_, ?_, ?_⟩, ?_⟩
  · intro x hx
    obtain ⟨F, hF, rfl⟩ := (ha'' _).mp hx
    exact hh _ hF
  · intro x hx l hl
    obtain ⟨F, hF, rfl⟩ := (ha'' _).mp hx
    rw [he _ hF _ hl]
    exact (hm _ hF).range _ hl
  · intro x hx z hz
    obtain ⟨F, hF, rfl⟩ := (ha'' _).mp hx
    exact hu.mono ((hm _ hF).moves _ hz) fun l hl h ↦ by rw [he _ hF _ hl]; exact h
  · intro x hx y hy hne
    obtain ⟨F, hF, rfl⟩ := (ha'' _).mp hx
    obtain ⟨G, hG, rfl⟩ := (ha'' _).mp hy
    exact hu.mono (hsep _ hF _ hG (fun e ↦ hne (congrArg f e))) fun l hl h ↦ by
      rw [he _ hF _ hl, he _ hG _ hl]
      exact h
  intro Z l hl hp F hF
  unfold Matches
  rw [← he _ hF _ hl, hp _ ((ha'' _).mpr ⟨_, hF, rfl⟩), hc'']
  constructor
  · rintro ⟨G, hG, heq⟩
    have h₁ : Large U fun l ↦ G l = F l := by
      refine ⟨_, hu.top, fun l hl ↦ ?_⟩
      beta_reduce
      rw [← he _ hG.1 _ hl, heq, he _ hF _ hl]
    exact (hc _ _ h₁).mp hG.2
  exact fun h ↦ ⟨F, ⟨hF, h⟩, rfl⟩

/-- A finite list of earlier numerical fields. -/
structure Listing (S B E W U t H : ZFSet.{u}) (d : ℕ) : Prop where
  /-- The pair codes form a finite set. -/
  written : Small (ZFSet.prod E E) H
  /-- Each basis uses names from the pool. -/
  basis : ∀ z ∈ H, Basis S B W (unpack z).1
  /-- The degree and weight bounds hold on the filter. -/
  bounded : ∀ z ∈ H, Large U fun l ↦ Weight (series (unpack z).2 (ZFSet.pair t l)) d d
  /-- All coefficient bounds hold on the filter. -/
  faint : ∀ z ∈ H, ∀ m, Large U fun l ↦
    ∀ s, |series (unpack z).2 (ZFSet.pair t l) s| ≤ threshold m

theorem record_fields (hu : Ultra V U) (hh : H.Finite) (hm : ∀ G ∈ H, Light S B E W U d G)
    (ht : ∀ G ∈ H, Reads S B E W G t) :
    ∃ h, Listing S B E W U t h d ∧ ∀ Z n, ∀ l ∈ ZFSet.omega,
      (∀ z ∈ h, |value (series (unpack z).2 (ZFSet.pair t l)) (signs Z (unpack z).1 t)| <
        threshold n) → ∀ G ∈ H, Near Z n G l := by
  classical
  unfold Reads at ht
  choose! v hv hb hv' h using ht
  choose! e he he' using h
  obtain ⟨a, ha, ha'⟩ := collect hh (f := fun G ↦ ZFSet.pair (v G) (e G))
    (fun G hG ↦ ZFSet.pair_mem_prod.mpr ⟨hv _ hG, he _ hG⟩)
  refine ⟨_, ⟨ha, ?_, ?_, ?_⟩, ?_⟩
  · intro z hz
    obtain ⟨G, hG, rfl⟩ := (ha' _).mp hz
    rw [unpack_pair]
    exact hb _ hG
  · intro z hz
    obtain ⟨G, hG, rfl⟩ := (ha' _).mp hz
    exact hu.mono (hm _ hG).bounded fun l hl h ↦ by rw [unpack_pair, he' _ hG _ hl]; exact h
  · intro z hz m
    obtain ⟨G, hG, rfl⟩ := (ha' _).mp hz
    exact hu.mono ((hm _ hG).faint m) fun l hl h ↦ by rw [unpack_pair, he' _ hG _ hl]; exact h
  intro Z n l hl hp G hG
  have h' := hp _ ((ha' _).mpr ⟨_, hG, rfl⟩)
  rw [unpack_pair, he' _ hG _ hl] at h'
  unfold Near
  rw [← hv' _ hG]
  exact h'

end Diagram

end TopologyByExample.Forcing.CaptureSmall
