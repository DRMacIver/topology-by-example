/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Expressions
public import TopologyByExample.Forcing.Capture.Iteration.Guides.Family
public import TopologyByExample.Forcing.Capture.Signs.Small.Change
public import TopologyByExample.Forcing.Capture.Signs.Small.Envelope
public import TopologyByExample.Forcing.Capture.Signs.Small.Relations

/-!
# Equality at common levels

Every array of variable names is now specified at a level. The
germs of two arrays can be compared at any common upper level
with the same result.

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

/-- The indices of all the arrays on all levels. -/
def indices (S B Ω : ZFSet.{u}) := ZFSet.prod Ω (arrays S B)

/-- The level of an array. -/
def height (i : ZFSet.{u}) := (unpack i).1

/-- The underlying array. -/
def array (i : ZFSet.{u}) := (unpack i).2

theorem components (hi : i ∈ indices S B Ω) : height i ∈ Ω ∧ Array S B (array i) := by
  obtain ⟨α, hα, f, hf, rfl⟩ := ZFSet.mem_prod.mp hi
  simp only [height, array, unpack_pair]
  exact ⟨hα, mem_arrays.mp hf⟩

theorem index (hα : α ∈ Ω) (hf : Array S B f) : ZFSet.pair α f ∈ indices S B Ω :=
  ZFSet.pair_mem_prod.mpr ⟨hα, mem_arrays.mpr hf⟩

theorem indices_mem (hs : Stored V S B) (hΩ : Ω ∈ V) : indices S B Ω ∈ V :=
  prod_mem hΩ (arrays_mem hs)

/-- Read the variable supplied by a letter on a higher level. -/
def read (π γ i x l : ZFSet.{u}) := atLetter (array i) x (down π γ (height i) l)

/-- Comparison by testing at every common higher level. -/
def Match (Ω π D i j x y : ZFSet.{u}) :=
  ∀ γ ∈ Ω, height i ⊆ γ → height j ⊆ γ →
    Large (apply D γ) fun l ↦ read π γ i x l = read π γ j y l

/-- The test for being a constant needs no change of level. -/
def Fixed (D i x y : ZFSet.{u}) := Principal (apply D (height i)) (array i) x y

theorem common (T : CaptureGuides.Levels V Ω π) (hα : α ∈ Ω) (hβ : β ∈ Ω) :
    ∃ γ ∈ Ω, α ⊆ γ ∧ β ⊆ γ ∧ (γ = α ∨ γ = β) := by
  rcases T.total hα hβ with h | h
  · exact ⟨β, hβ, h, fun _ h ↦ h, .inr rfl⟩
  exact ⟨α, hα, fun _ h ↦ h, h, .inl rfl⟩

theorem decide (hu : Ultra V a) (h : Definable1 V R) :
    Large a R ∨ Large a (fun l ↦ ¬ R l) := by
  have hm := sep_mem_of_definable h omega_mem
  rcases decides hu hm ZFSet.sep_subset with h | h
  · exact .inl (h.mono fun _ h ↦ (ZFSet.mem_sep.mp h).2)
  exact .inr (hu.mono h fun _ hl h he ↦ h (ZFSet.mem_sep.mpr ⟨hl, he⟩))

theorem congr (hu : Ultra V a) {T : ZFSet.{u} → Prop}
    (h : ∀ l ∈ ZFSet.omega, R l ↔ T l) : Large a R ↔ Large a T :=
  ⟨fun he ↦ hu.mono he fun _ hl ↦ (h _ hl).mp,
    fun he ↦ hu.mono he fun _ hl ↦ (h _ hl).mpr⟩

variable (K : Context V S X B Ω π P I) (H : Family V S B Ω π P D)

include H in
theorem change (hα : α ∈ Ω) (hβ : β ∈ Ω) (he : α ⊆ β) (hd : Definable1 V R) :
    Large (apply D β) (fun l ↦ R (down π β α l)) ↔ Large (apply D α) R := by
  refine ⟨fun h ↦ (decide (H.ultra _ hα) hd).resolve_right fun hn ↦ ?_, H.lift hβ hα he⟩
  exact (H.ultra _ hβ).disjoint h (H.lift hβ hα he hn)

include K H

theorem match_change (hi : i ∈ indices S B Ω) (hj : j ∈ indices S B Ω) (hx : x ∈ S)
    (hy : y ∈ S) (hγ : γ ∈ Ω) (hδ : δ ∈ Ω) (h : γ ⊆ δ)
    (ha : height i ⊆ γ) (hb : height j ⊆ γ) :
    Large (apply D δ) (fun l ↦ read π δ i x l = read π δ j y l) ↔
      Large (apply D γ) (fun l ↦ read π γ i x l = read π γ j y l) := by
  have T := K.levels
  have hm := indices_mem K.stored T.indices
  have hπ := T.mem
  have hg := trans T.indices hγ
  have hi' := trans hm hi
  have hj' := trans hm hj
  have hx' := trans K.stored.domain hx
  have hy' := trans K.stored.domain hy
  have hd : Definable1 V fun l ↦ read π γ i x l = read π γ j y l := by
    unfold read atLetter down array height
    zfdef [def_app, app_mem,
      internal_left.mem, internal_left.defn, internal_right.mem, internal_right.defn]
  rw [← change H hγ hδ h hd]
  refine congr (H.ultra _ hδ) fun l hl ↦ ?_
  unfold read
  rw [T.comp _ hδ _ hγ _ (components hi).1 ha h _ hl,
    T.comp _ hδ _ hγ _ (components hj).1 hb h _ hl]

theorem match_iff (hi : i ∈ indices S B Ω) (hj : j ∈ indices S B Ω) (hx : x ∈ S)
    (hy : y ∈ S) (hγ : γ ∈ Ω) (ha : height i ⊆ γ) (hb : height j ⊆ γ) :
    Match Ω π D i j x y ↔
      Large (apply D γ) (fun l ↦ read π γ i x l = read π γ j y l) := by
  refine ⟨fun h ↦ h γ hγ ha hb, fun he δ hδ h₁ h₂ ↦ ?_⟩
  rcases K.levels.total hγ hδ with h | h
  · exact (match_change K H hi hj hx hy hγ hδ h ha hb).mpr he
  exact (match_change K H hi hj hx hy hδ hγ h h₁ h₂).mp he

theorem fixed_iff (hi : i ∈ indices S B Ω) (hx : x ∈ S) (hz : z ∈ S)
    (hγ : γ ∈ Ω) (ha : height i ⊆ γ) :
    Fixed D i x z ↔ Large (apply D γ) (fun l ↦ read π γ i x l = z) := by
  have hm := indices_mem K.stored K.levels.indices
  have hi' := trans hm hi
  have hx' := trans K.stored.domain hx
  have hz' := trans K.stored.domain hz
  have hd : Definable1 V fun l ↦ atLetter (array i) x l = z := by
    unfold atLetter array
    zfdef [def_app, app_mem, internal_right.mem, internal_right.defn]
  exact (change H (components hi).1 hγ ha hd).symm

theorem match_test (hi : i ∈ indices S B Ω) (hj : j ∈ indices S B Ω) :
    Binary S B (Match Ω π D i j) := by
  obtain ⟨ha, hf⟩ := components hi
  obtain ⟨hb, hg⟩ := components hj
  obtain ⟨γ, hγ, h₁, h₂, -⟩ := common K.levels ha hb
  have hu := H.ultra _ hγ
  obtain ⟨f, hf', he⟩ := change_array K.frame hf .var
    (projection K.frame K.stored K.levels hγ ha h₁)
  obtain ⟨g, hg', he'⟩ := change_array K.frame hg .var
    (projection K.frame K.stored K.levels hγ hb h₂)
  refine Read.of_iff K.frame.alg.toDomain
    (equal_test K.frame.alg hu (H.limits _ hγ) hf' hg') fun ρ hρ ↦ ?_
  refine Iff.trans ?_ (match_iff K H hi hj (hρ 0) (hρ 1) hγ h₁ h₂).symm
  refine congr hu fun _ hl ↦ ?_
  rw [he _ (hρ 0) _ hl, he' _ (hρ 1) _ hl]
  rfl

theorem fixed_test (hi : i ∈ indices S B Ω) : Binary S B (Fixed D i) :=
  principal_test K.frame.alg (H.ultra _ (components hi).1) (H.limits _ (components hi).1)
    (components hi).2

end Levels

end TopologyByExample.Forcing.CaptureSmall
