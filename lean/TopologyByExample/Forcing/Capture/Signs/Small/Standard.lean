/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Move
public import TopologyByExample.Forcing.Capture.Signs.Small.Device
public import TopologyByExample.Forcing.Capture.Signs.Small.Envelope
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Reflection
public import TopologyByExample.Forcing.Capture.Signs.Small.Ranked
public import TopologyByExample.Forcing.Capture.Signs.Small.Tagged

/-!
# Canonical transversals for level comparisons

Choose the first transversal for each equality test in a fixed
numbering of the tests. Thus an initial segment of the comparison
tables suffices to determine all the corresponding labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Levels

open Germ Program CaptureGuides CaptureVertices CaptureFrame Filter

variable {Ω π D I α β γ δ ε i j k f g h x y z E Q r w c s t a L : ZFSet.{u}} {P : Size.{u}}
  {R : ZFSet.{u} → Prop}

variable {A d d' E' Q' c' : ZFSet.{u}}

/-- A transversal of least rank. -/
def First (S B r E i d : ZFSet.{u}) :=
  Chooses S E i d ∧ ∀ d' ∈ B, apply r d' ∈ apply r d → ¬ Chooses S E i d'

/-- A table of first transversals. -/
def Standard (S B r A E c : ZFSet.{u}) :=
  ∀ i ∈ A, apply c i ∈ B ∧ First S B r E i (apply c i)

theorem first_exists (hr : Ranked V B r) (h : ∃ d ∈ B, Chooses S E i d) :
    ∃ d ∈ B, First S B r E i d := by
  have step (δ : ZFSet.{u}) (he : ∃ d ∈ B, apply r d ∈ δ ∧ Chooses S E i d) :
      ∃ d ∈ B, First S B r E i d := by
    induction δ using ZFSet.inductionOn with
    | h δ ih =>
      obtain ⟨d, hd, hi, hh⟩ := he
      by_cases h' : ∃ e ∈ B, apply r e ∈ apply r d ∧ Chooses S E i e
      · exact ih _ hi h'
      exact ⟨_, hd, hh, fun e he he' hp ↦ h' ⟨e, he, he', hp⟩⟩
  obtain ⟨d, hd, he⟩ := h
  exact step _ ⟨_, hd, hr.rank hd, he⟩

theorem same_chooses (a : Algebra S B) (hd : d ∈ B)
    (h : ∀ x ∈ S, ∀ y ∈ S, same E i i x y ↔ same E' i i x y) :
    Chooses S E i d ↔ Chooses S E' i d := by
  unfold Chooses
  exact and_congr (forall_congr' fun _ ↦ forall_congr' fun hx ↦
    exists_congr fun _ ↦ and_congr_right fun hy ↦ h _ hx _ (a.sub hd hy))
    (forall_congr' fun _ ↦ forall_congr' fun hx ↦ forall_congr' fun _ ↦
      forall_congr' fun hy ↦ imp_congr_left (h _ (a.sub hd hx) _ (a.sub hd hy)))

theorem Standard.agree (a : Algebra S B) (hr : Ranked V B r) (h : Standard S B r A E c)
    (h' : Standard S B r A E' c') (hi : i ∈ A)
    (he : ∀ x ∈ S, ∀ y ∈ S, same E i i x y ↔ same E' i i x y) :
    apply c i = apply c' i := by
  obtain ⟨hd, h₁, h₂⟩ := h i hi
  obtain ⟨hd', h₁', h₂'⟩ := h' i hi
  have ho := isOrdinal_aleph1In (M := V)
  rcases (ho.mem (hr.rank hd)).mem_trichotomous (ho.mem (hr.rank hd')) with e | e | e
  · exact (h₂' _ hd e ((same_chooses a hd he).mp h₁)).elim
  · exact hr.inj.apply_inj hd hd' e
  exact (h₂ _ hd' e ((same_chooses a hd' he).mpr h₁')).elim

theorem standard (F : Frame V S X B) (hs : Stored V S B) (C : Classes V S B A E Q)
    (hr : Ranked V B r) :
    ∃ c ∈ V, ZFSet.IsFunc A B c ∧ Standard S B r A E c := by
  have h := chooses_def hs.domain C.comparisons
  have hm := hr.mem
  have hg := hr.graph
  have hd : Definable2 V (First S B r E) := by
    unfold First
    zfdef [h, def_app, app_mem]
  have he (i) (hi : i ∈ A) : ∃ d ∈ B, First S B r E i d := by
    obtain ⟨d, hd⟩ := Partition.transversal F (C.related hi) (C.meas F.alg hi hi)
    exact first_exists hr ⟨d, hd.mem, hd.hits, fun _ hx _ hy ↦ hd.unique hx hy⟩
  obtain ⟨c, hc, hf, he⟩ := exists_selector_of_definable C.arrays hr.mem hd he
  exact ⟨_, hc, hf, fun _ hi ↦ ⟨apply_mem_codomain hf hi, he _ hi⟩⟩

theorem Standard.catalogue (C : Classes V S B A E Q) (hs : Ranked V A s)
    (hw : w ∈ V) (hw' : IsInjection (aleph1In V) X w)
    (hc : c ∈ V) (h : Standard S B r A E c) : Catalogue V S X B A E Q s w c := by
  refine ⟨C, hs.graph, hs.inj, hw, hw', hc, fun i hi ↦ ?_⟩
  obtain ⟨hd, ⟨h₁, h₂⟩, -⟩ := h _ hi
  exact ⟨hd, h₁, fun _ _ hx hy ↦ h₂ _ hx _ hy⟩

/-- Tables agree through the specified initial segment. -/
structure Agreement (S A s δ E Q c E' Q' c' : ZFSet.{u}) : Prop where
  /-- The same pairs are identified. -/
  eq : ∀ i ∈ early A s δ, ∀ j ∈ early A s δ, ∀ x ∈ S, ∀ y ∈ S,
    same E i j x y ↔ same E' i j x y
  /-- The same constants are recognized. -/
  fix : ∀ i ∈ early A s δ, ∀ x ∈ S, ∀ y ∈ S, fixed Q i x y ↔ fixed Q' i x y
  /-- The same transversals are chosen. -/
  pick : ∀ i ∈ early A s δ, apply c i = apply c' i

theorem Agreement.symm (h : Agreement S A s δ E Q c E' Q' c') :
    Agreement S A s δ E' Q' c' E Q c :=
  ⟨fun _ hi _ hj _ hx _ hy ↦ (h.eq _ hi _ hj _ hx _ hy).symm,
    fun _ hi _ hx _ hy ↦ (h.fix _ hi _ hx _ hy).symm, fun _ hi ↦ (h.pick _ hi).symm⟩

theorem Agreement.transfer (h : Agreement S A s δ E Q c E' Q' c')
    (hs : Ranked V A s) (hδ : δ ∈ aleph1In V) (hi : i ∈ early A s δ)
    (hx : x ∈ S) (hz : z ∈ S) (hr : same E i i x x)
    (p : Tagged S A E Q s w c k i x z) : Tagged S A E' Q' s w c' k i x z := by
  rcases p with hp | ⟨hn, j, hj, y, hy, ⟨-, he, heq, no⟩, rfl⟩
  · exact .inl ((h.fix _ hi _ hx _ hz).mp hp)
  have hj' : j ∈ early A s δ := by
    have ho := isOrdinal_aleph1In (M := V)
    refine mem_early.mpr ⟨hj, ?_⟩
    rcases (ho.mem (hs.rank hj)).mem_or_subset (ho.mem hδ) with e | e
    · exact e
    exact (no ⟨_, early_sub hi, e (mem_early.mp hi).2, x, hx, hr⟩).elim
  refine .inr ⟨fun ⟨_, hy, hh⟩ ↦ hn ⟨_, hy, (h.fix _ hi _ hx _ hy).mpr hh⟩,
    _, hj, _, hy, ⟨hj, h.pick _ hj' ▸ he, (h.eq _ hi _ hj' _ hx _ hy).mp heq, ?_⟩, rfl⟩
  rintro ⟨a, ha, ha', b, hb, hb'⟩
  have ha'' := mem_early.mpr ⟨ha, sub_stage hδ (mem_early.mp hj').2 ha'⟩
  exact no ⟨_, ha, ha', _, hb, (h.eq _ hi _ ha'' _ hx _ hb).mpr hb'⟩

end Levels

end TopologyByExample.Forcing.CaptureSmall
