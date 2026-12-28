/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ReflectCovers

/-!
# Restricting the basic sets to a smaller set of point labels

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageReflection TreePromises LevelSelection CoherentTree

variable {T α β γ δ Ω μ a b e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]
  {hg : FinalGeneric I G} {H : Set ZFSet.{u}}

open SmallCompact CohenSymmetry

namespace SpaceCase

variable {U U' D' F Z m n w k s v : ZFSet.{u}} {K : Set ZFSet.{u}}

/-- The same open labels read on a smaller point set. -/
structure Agrees (D : Reading V) (E : Reading W) (H : Set ZFSet.{u}) : Prop where
  /-- Inclusion of point labels. -/
  sub : D.X ⊆ E.X
  /-- Same index set. -/
  indices : D.I = E.I
  /-- Same incidence. -/
  opens : ∀ a ∈ D.X, ∀ i ∈ D.I, D.InOpen H a i ↔ E.InOpen H a i

namespace Agrees

variable {D₀ : Reading V} {E : Reading W} (d : Agrees D₀ E H)
include d

/-- Each small basic set has its corresponding large basic set. -/
theorem large (hu : U ∈ D₀.basis H) :
    ∃ A ∈ E.basis H, U ⊆ D₀.X ∧ ∀ a ∈ D₀.X, a ∈ U ↔ a ∈ A := by
  obtain ⟨i, hi, rfl⟩ := D₀.basis_index hu
  refine ⟨_, E.mem_basis (d.indices ▸ hi), ZFSet.sep_subset, fun a ha ↦ ?_⟩
  rw [Reading.basic, Reading.basic, ZFSet.mem_sep, ZFSet.mem_sep, and_iff_right ha,
    and_iff_right (d.sub ha)]
  exact d.opens a ha i hi

/-- Each large basic set restricts to a small one. -/
theorem small (ha : A ∈ E.basis H) :
    ∃ U ∈ D₀.basis H, U ⊆ D₀.X ∧ ∀ a ∈ D₀.X, a ∈ U ↔ a ∈ A := by
  obtain ⟨i, hi, rfl⟩ := E.basis_index ha
  have hi' : i ∈ D₀.I := d.indices.symm ▸ hi
  refine ⟨_, D₀.mem_basis hi', ZFSet.sep_subset, fun a ha ↦ ?_⟩
  rw [Reading.basic, Reading.basic, ZFSet.mem_sep, ZFSet.mem_sep, and_iff_right ha,
    and_iff_right (d.sub ha)]
  exact d.opens a ha i hi'

/-- The basis axioms hold on the restriction. -/
theorem base (h : BaseAt E.X (E.basis H)) : BaseAt D₀.X (D₀.basis H) := by
  refine ⟨fun _ hu ↦ (d.large hu).choose_spec.2.1, fun a ha ↦ ?_,
    fun U hu Z hz a hau haz ↦ ?_⟩
  · obtain ⟨A, ha', hx⟩ := h.2.1 _ (d.sub ha)
    obtain ⟨U, hu, _, he⟩ := d.small ha'
    exact ⟨_, hu, (he _ ha).mpr hx⟩
  obtain ⟨A, hA, hs, h₁⟩ := d.large hu
  obtain ⟨B, hB, _, h₂⟩ := d.large hz
  obtain ⟨F, hf, hfa, hf₁, hf₂⟩ := h.2.2 _ hA _ hB _ ((h₁ _ (hs hau)).mp hau)
    ((h₂ _ (hs hau)).mp haz)
  obtain ⟨W, hw, hw', h₃⟩ := d.small hf
  exact ⟨_, hw, (h₃ _ (hs hau)).mpr hfa, fun _ h ↦ (h₁ _ (hw' h)).mpr
    (hf₁ ((h₃ _ (hw' h)).mp h)), fun _ h ↦ (h₂ _ (hw' h)).mpr (hf₂ ((h₃ _ (hw' h)).mp h))⟩

/-- Basic regularity passes to the restriction. -/
theorem regular (h : RegularAt E.X (E.basis H)) : RegularAt D₀.X (D₀.basis H) := by
  intro U hu a ha
  obtain ⟨A, hA, hs, h₁⟩ := d.large hu
  obtain ⟨D, hD, hda, hd⟩ := h _ hA _ ((h₁ _ (hs ha)).mp ha)
  obtain ⟨Z, hz, hz', h₂⟩ := d.small hD
  refine ⟨_, hz, (h₂ _ (hs ha)).mpr hda, fun b hb hn ↦ ?_⟩
  obtain ⟨F, hf, hfb, hdf⟩ := hd _ (d.sub hb) (fun h ↦ hn ((h₁ _ hb).mpr h))
  obtain ⟨W, hw, hw', h₃⟩ := d.small hf
  exact ⟨_, hw, (h₃ _ hb).mpr hfb, fun _ h h' ↦ hdf _
    ((h₂ _ (hz' h)).mp h) ((h₃ _ (hw' h')).mp h')⟩

/-- Convergence to a point which was retained. -/
theorem convergence (ha : a ∈ D₀.X) (h : ConvergesAt ZFSet.omega E.X (E.basis H) f a r) :
    ConvergesAt ZFSet.omega D₀.X (D₀.basis H) f a r := by
  intro U hu hau
  obtain ⟨A, hA, _, he⟩ := d.large hu
  obtain ⟨m, hm, ht⟩ := h _ hA ((he _ ha).mp hau)
  exact ⟨_, hm, fun n hn hmn j hj hnj b hb hjb ↦ (he _ hb).mpr
    (ht n hn hmn j hj hnj b (d.sub hb) hjb)⟩

/-- Failure of finite coverage descends if the smaller point set contains witnesses. -/
theorem misses (h : Misses E H D₀.X) : Misses D₀ H D₀.X := by
  intro F hf
  obtain ⟨_, hs, hi⟩ := (mem_finSubsetsIn D₀.opens).mp hf
  obtain ⟨a, ha, hu⟩ := h _ (fin_mem E.opens (d.indices ▸ hs) (IsFiniteIn.finite hi))
  exact ⟨_, ha, fun i hi h ↦ hu _ hi ((d.opens a ha i (hs hi)).mp h)⟩

/-- Agreement supplies exactly the trace condition used by the iterand. -/
theorem traces : D₀.Traces H E.X (E.basis H) :=
  ⟨d.sub, fun i hi ↦ ⟨_, E.mem_basis (d.indices ▸ hi), fun a ha ↦
    (ZFSet.mem_sep.trans (and_iff_right (d.sub ha))).trans (d.opens a ha i hi).symm⟩⟩

end Agrees

end SpaceCase

end TopologyByExample.Forcing.TightIteration
