/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.BadCover

/-!
# Labelling the point set by the second uncountable cardinal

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

/-- A Hausdorff basis of size at most ω₁ bounds the point set by the
size of the power set of ω₁. -/
theorem points_small (hp : PowBound V) (hx : X ∈ V) (hb : Sized V 1 B)
    (hs : SeparatedAt X B) : Sized V 2 X := by
  let Q (x U : ZFSet.{u}) := ∀ A ∈ B, A ∈ U ↔ x ∈ A
  have hm := hb.mem
  refine (hb.power hp).code hx (R := Q) (by unfold Q; zfdef) ?_ ?_
  · intro x hx'
    have h := trans hx hx'
    have hs : ZFSet.sep (fun A ↦ x ∈ A) B ∈ V := sep_mem_of_definable (by zfdef) hm
    exact ⟨_, (mem_powersetIn hm).mpr ⟨hs, ZFSet.sep_subset⟩,
      fun A ha ↦ ZFSet.mem_sep.trans (and_iff_right ha)⟩
  intro a ha b hb Y _ h₁ h₂
  by_contra h
  obtain ⟨U, hu, hau, Z, _, hbz, hd⟩ := hs a ha b hb h
  exact hd b ((h₂ _ hu).mp ((h₁ _ hu).mpr hau)) hbz

/-- The indices of points and opens need not be unique. -/
structure Labels (V : Set ZFSet.{u}) (κ Ω X B : ZFSet.{u}) where
  /-- Point labels. -/
  q : ZFSet.{u}
  /-- Open labels. -/
  g : ZFSet.{u}
  /-- The point map is internal. -/
  points : q ∈ V
  /-- The open map is internal. -/
  opens : g ∈ V
  /-- All points are labelled. -/
  onto : IsSurjection κ X q
  /-- All basic open sets are labelled. -/
  all : IsSurjection Ω B g

/-- Failure of finite coverage makes both sorts nonempty. -/
theorem labels (hx : Sized V 2 X) (hb : Sized V 1 B) (h : Good V X B) :
    Nonempty (Labels V (aleph2In V) (aleph1In V) X B) := by
  have hn : X ≠ ∅ := fun he ↦ h.2.2 _ (empty_mem _) (ZFSet.empty_subset _) isFiniteIn_empty
    (fun x h ↦ (ZFSet.notMem_empty x (he ▸ h)).elim)
  obtain ⟨x, h'⟩ := (ZFSet.eq_empty_or_nonempty X).resolve_left hn
  obtain ⟨U, hu, _⟩ := h.1.1.2.1 _ h'
  obtain ⟨q, hq, hq'⟩ := hasSurjectionIn_of_hasInjectionIn hx.mem aleph2In_mem h' hx.inj
  obtain ⟨g, hg, hg'⟩ := hasSurjectionIn_of_hasInjectionIn hb.mem aleph1In_mem hu hb.inj
  exact ⟨q, g, hq, hg, hq', hg'⟩

/-- C is exactly the family of inverse images. -/
structure Pulled (κ X B q C : ZFSet.{u}) : Prop where
  /-- Point map. -/
  onto : IsSurjection κ X q
  /-- All open sets are subsets of the index set. -/
  sub : ∀ U ∈ C, U ⊆ κ
  /-- Every new basic set is the inverse image of an old one. -/
  source : ∀ U ∈ C, ∃ A ∈ B, ∀ a ∈ κ, a ∈ U ↔ apply q a ∈ A
  /-- Every old basic set is represented. -/
  target : ∀ A ∈ B, ∃ U ∈ C, ∀ a ∈ κ, a ∈ U ↔ apply q a ∈ A

namespace Pulled

variable (d : Pulled κ X B q C)
include d

/-- The basis axioms pass to inverse images under a surjection. -/
theorem base (h : BaseAt X B) : BaseAt κ C := by
  refine ⟨d.sub, fun a ha ↦ ?_, fun U hu Z hz a hau haz ↦ ?_⟩
  · obtain ⟨A, ha', hx⟩ := h.2.1 _ (apply_mem_codomain d.onto.1 ha)
    obtain ⟨U, hu, he⟩ := d.target _ ha'
    exact ⟨_, hu, (he _ ha).mpr hx⟩
  have ha := d.sub _ hu hau
  obtain ⟨A, hA, h₁⟩ := d.source _ hu
  obtain ⟨D, hD, h₂⟩ := d.source _ hz
  obtain ⟨F, hf, hfa, hf₁, hf₂⟩ := h.2.2 _ hA _ hD _ ((h₁ _ ha).mp hau) ((h₂ _ ha).mp haz)
  obtain ⟨W, hw, h₃⟩ := d.target _ hf
  exact ⟨_, hw, (h₃ _ ha).mpr hfa, fun _ h ↦ (h₁ _ (d.sub _ hw h)).mpr
    (hf₁ ((h₃ _ (d.sub _ hw h)).mp h)), fun _ h ↦ (h₂ _ (d.sub _ hw h)).mpr
    (hf₂ ((h₃ _ (d.sub _ hw h)).mp h))⟩

/-- The regularity test passes to inverse images. -/
theorem regular (h : RegularAt X B) : RegularAt κ C := by
  intro U hu a ha
  obtain ⟨A, hA, h₁⟩ := d.source _ hu
  obtain ⟨D, hD, hda, hd⟩ := h _ hA _ ((h₁ _ (d.sub _ hu ha)).mp ha)
  obtain ⟨Z, hz, h₂⟩ := d.target _ hD
  refine ⟨_, hz, (h₂ _ (d.sub _ hu ha)).mpr hda, fun b hb hn ↦ ?_⟩
  obtain ⟨F, hf, hfb, hdf⟩ := hd _ (apply_mem_codomain d.onto.1 hb)
    (fun h ↦ hn ((h₁ _ hb).mpr h))
  obtain ⟨W, hw, h₃⟩ := d.target _ hf
  exact ⟨_, hw, (h₃ _ hb).mpr hfb, fun _ h h' ↦ hdf _
    ((h₂ _ (d.sub _ hz h)).mp h) ((h₃ _ (d.sub _ hw h')).mp h')⟩

end Pulled

end SpaceCase

end TopologyByExample.Forcing.TightIteration
