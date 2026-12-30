/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.MiddleRestriction
public import TopologyByExample.Spaces.LuzinResolution.InfiniteRank
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# A common fixed point of all homeomorphisms

The intrinsic copy of the countable ordinal interval has
exactly one point surviving all finite derivatives.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Midpoint

private theorem derivative_image {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) (hi : Injective f) (n : ℕ) :
    MapsTo f (cbDerivedSetIter n univ) (cbDerivedSetIter n univ) := by
  induction n with
  | zero => exact fun _ _ ↦ mem_univ _
  | succ n ih =>
    intro x hx
    refine ⟨ih hx.1, closure_mono ?_ (mem_closure_image hf.continuousAt hx.2)⟩
    rintro _ ⟨y, ⟨hy, hne⟩, rfl⟩
    exact ⟨ih hy, fun he ↦ hne (hi he)⟩

private theorem derivative_closed {X : Type*} [TopologicalSpace X] (n : ℕ) :
    IsClosed (cbDerivedSetIter n (univ : Set X)) := by
  induction n with
  | zero => exact isClosed_univ
  | succ n ih =>
    apply isClosed_of_closure_subset
    intro p hp
    have hs : cbDerivedSetIter (n + 1) (univ : Set X) ⊆ cbDerivedSetIter n univ :=
      fun _ hx ↦ hx.1
    refine ⟨ih.closure_subset (closure_mono hs hp), ?_⟩
    by_contra hn
    refine hn (closure_mono ?_ hp)
    exact fun x hx ↦ ⟨hx.1, fun he ↦ hn ((show x = p from he) ▸ hx.2)⟩

/-- A continuous injection of this ordinal into itself fixes the
point that survives all finite derivatives. -/
theorem last_point :
    ∃ p : CountableRank.Space, ∀ f : CountableRank.Space → CountableRank.Space,
      Continuous f → Injective f → f p = p := by
  let D (n : ℕ) := cbDerivedSetIter n (univ : Set CountableRank.Space)
  have hc : CompactSpace CountableRank.Space :=
    isCompact_iff_compactSpace.mp (OmegaOne.isCompact_Iic _)
  obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed D
    (fun n _ hx ↦ hx.1) (fun n ↦ Set.ne_empty_iff_nonempty.mp fun he ↦
      CountableRank.infinite_rank ⟨n, he⟩) isCompact_univ derivative_closed
  have bound (x : CountableRank.Space) (hx : ∀ n, x ∈ D n) : x.val = CountableRank.bound := by
    refine le_antisymm x.property (csSup_le (range_nonempty _) ?_)
    rintro _ ⟨n, rfl⟩
    exact WellFoundedLT.min_le (derivative_image continuous_subtypeVal
      Subtype.val_injective n (hx n))
  refine ⟨p, fun f hf hi ↦ Subtype.ext ?_⟩
  exact (bound _ fun n ↦ derivative_image hf hi n (mem_iInter.mp hp n)).trans
    (bound p (mem_iInter.mp hp)).symm

/-- The point is intrinsically specified on both the full resolution
and the midpoint section. -/
theorem universal {X : Type*} [TopologicalSpace X]
    (e : Components.singletons X ≃ₜ CountableRank.Space) :
    ∃ p : X, ∀ f : X ≃ₜ X, f p = p := by
  obtain ⟨q, hq⟩ := last_point
  refine ⟨(e.symm q).val, fun f ↦ ?_⟩
  let g := e.symm.trans ((Components.restrict f).trans e)
  have he : e (Components.restrict f (e.symm q)) = q := hq g g.continuous g.injective
  exact congrArg Subtype.val (e.injective (he.trans (e.apply_symm_apply q).symm))

theorem homeomorphism_fixed (h : SetTheory.ExistsLuzinSet) :
    HomeomorphismFixedPointProperty (Section (sitesOf h)) := by
  obtain ⟨U, hu⟩ := placed h
  obtain ⟨e⟩ := (choice h).choose_spec.2.2.2.2
  obtain ⟨p, hp⟩ := universal ((restriction (thin h) hu).trans e)
  exact ⟨fun f ↦ ⟨p, hp f⟩⟩

/-- For a suitable set of sites, one point of the midpoint section is
fixed by every homeomorphism of the section. -/
theorem common_fixed (h : SetTheory.ExistsLuzinSet) :
    ∃ E : Set ℝ, Thin E ∧ ¬E.Countable ∧ (∀ x ∈ E, |x| ≤ 1) ∧ (∃ U, Placed E U) ∧
      Nonempty (Components.singletons (Space E) ≃ₜ CountableRank.Space) ∧
      ∃ p : Section E, ∀ f : Section E ≃ₜ Section E, f p = p := by
  obtain ⟨E, ht, hn, hb, ⟨U, hu⟩, ⟨e⟩⟩ := choice h
  obtain ⟨p, hp⟩ := universal ((restriction ht hu).trans e)
  exact ⟨E, ht, hn, hb, ⟨U, hu⟩, ⟨e⟩, p, hp⟩

end Midpoint

end TopologyByExample.LuzinResolution
