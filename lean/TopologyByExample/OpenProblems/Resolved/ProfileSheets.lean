/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.ProfileTwist
import Mathlib.Tactic

/-!
# A normal two-sheeted space over the countable ordinals

The two sheets over each initial segment use the local labels supplied
by diamond. Their compatibility gives compact open neighbourhoods.
An unbounded closed set contains the whole fibre over some limit
ordinal at which any given unbounded set accumulates. So one of any two
disjoint closed sets is bounded, hence compact, and the space is normal.
Such spaces are the monolithic symmetrical sprats of P. Nyikos, *Closed
2-1 preimages of ω₁ and coherent 2-coloring systems* (draft, 2007).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Order Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.ProfileTwist

local notation "Ω" => OmegaOne

/-- Two points over each countable ordinal, with the labellings specified by `A`. -/
structure X (A : Atlas) where
  /-- Projection onto the countable ordinals. -/
  rank : Ω
  /-- The unadjusted label. -/
  bit : Bool

variable {A : Atlas}

/-- A sheet, parametrised by the ordinals up to `a`. -/
def chart (A : Atlas) (a : Ω) (c : Bool) (x : Ω) : X A :=
  ⟨x, c ^^ A.f a x⟩

@[simp] theorem chart_top (a : Ω) (c : Bool) : chart A a c a = ⟨a, c⟩ := by
  simp [chart, A.self]

instance : TopologicalSpace (X A) where
  IsOpen U := ∀ a c, (⟨a, c⟩ : X A) ∈ U → ∀ᶠ x in 𝓝 a, chart A a c x ∈ U
  isOpen_univ _ _ _ := Eventually.of_forall fun _ ↦ mem_univ _
  isOpen_inter _ _ hu hv a c h := (hu a c h.1).and (hv a c h.2)
  isOpen_sUnion _ hu a c h := by
    obtain ⟨u, hu', hx⟩ := mem_sUnion.mp h
    exact (hu u hu' a c hx).mono fun _ hh ↦ mem_sUnion.mpr ⟨u, hu', hh⟩

theorem chart_continuous (a : Ω) (c : Bool) : ContinuousOn (chart A a c) (Iic a) := by
  intro b hb
  apply ContinuousAt.continuousWithinAt
  rw [continuousAt_def]
  intro U hU
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hU
  have hm : ∀ᶠ x in 𝓝 b, chart A b (c ^^ A.f a b) x ∈ V := ho b _ hx
  filter_upwards [hm, A.compat a b hb] with x hx he
  apply hv
  simpa only [chart, Bool.xor_assoc, he] using hx

private theorem sheet_open (a : Ω) (c : Bool) (U : Set Ω) (ho : IsOpen U) :
    IsOpen (chart A a c '' (U ∩ Iic a)) := by
  intro b d h
  obtain ⟨b', ⟨hb, le⟩, he⟩ := h
  obtain ⟨rfl, rfl⟩ := X.mk.inj he
  filter_upwards [ho.mem_nhds hb, (OmegaOne.isOpen_Iic a).mem_nhds le,
    A.compat a b' le] with x hx hx' he
  exact ⟨x, ⟨hx, hx'⟩, by simp [chart, he]⟩

theorem nhds_eq (a : Ω) (c : Bool) :
    𝓝 (⟨a, c⟩ : X A) = map (chart A a c) (𝓝 a) := by
  apply le_antisymm
  · intro U hU
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp (mem_map.mp hU)
    refine mem_of_superset ((sheet_open a c V ho).mem_nhds ?_) ?_
    · exact ⟨a, ⟨hx, mem_Iic.mpr le_rfl⟩, chart_top _ _⟩
    · rintro _ ⟨x, ⟨h, _⟩, rfl⟩
      exact hv h
  · intro U hU
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hU
    exact mem_map.mpr ((ho a c hx).mono fun _ h ↦ hv h)

instance : FirstCountableTopology (X A) where
  nhds_generated_countable := by
    rintro ⟨a, c⟩
    rw [nhds_eq]
    infer_instance

instance : T2Space (X A) := by
  rw [t2Space_iff_nhds]
  rintro ⟨a, c⟩ ⟨b, d⟩ hne
  rw [nhds_eq, nhds_eq]
  by_cases hab : a = b
  · subst b
    refine ⟨range (chart A a c), range_mem_map, range (chart A a d), range_mem_map,
      disjoint_left.mpr ?_⟩
    rintro _ ⟨x, rfl⟩ ⟨y, he⟩
    obtain ⟨rfl, he'⟩ := X.mk.inj he
    have : d = c := by cases A.f a y <;> simp_all
    exact hne (this ▸ rfl)
  obtain ⟨U, V, hu, hv, ha, hb, hd⟩ := t2_separation hab
  refine ⟨chart A a c '' U, image_mem_map (hu.mem_nhds ha),
    chart A b d '' V, image_mem_map (hv.mem_nhds hb), disjoint_left.mpr ?_⟩
  rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
  exact disjoint_left.mp hd hx ((X.mk.inj he).1 ▸ hy)

instance : WeaklyLocallyCompactSpace (X A) where
  exists_compact_mem_nhds := by
    rintro ⟨a, c⟩
    refine ⟨chart A a c '' Iic a, (OmegaOne.isCompact_Iic a).image_of_continuousOn
      (chart_continuous _ _), ?_⟩
    rw [nhds_eq]
    exact image_mem_map ((OmegaOne.isOpen_Iic _).mem_nhds (mem_Iic.mpr le_rfl))

theorem compact_band (A : Atlas) (a : Ω) : IsCompact {x : X A | x.rank ≤ a} := by
  have he : {x : X A | x.rank ≤ a} = ⋃ c, chart A a c '' Iic a := by
    ext ⟨x, d⟩
    constructor
    · intro h
      exact mem_iUnion.mpr ⟨d ^^ A.f a x, x, h, by cases d <;> simp [chart]⟩
    · intro h
      obtain ⟨c, y, hy, he⟩ := mem_iUnion.mp h
      exact (X.mk.inj he).1 ▸ (show y ≤ a from hy)
  rw [he]
  exact isCompact_iUnion fun c ↦ (OmegaOne.isCompact_Iic a).image_of_continuousOn
    (chart_continuous _ _)

theorem unbounded_bit {C : Set (X A)} (hc : IsClosed C) (hk : ¬ IsCompact C) :
    ∃ c : Bool, ¬ BddAbove {x : Ω | (⟨x, c⟩ : X A) ∈ C} := by
  by_contra! h
  obtain ⟨i, hi⟩ := h false
  obtain ⟨j, hj⟩ := h true
  apply hk
  apply (compact_band A (max i j)).of_isClosed_subset hc
  rintro ⟨x, _ | _⟩ hx
  · exact (hi hx).trans (le_max_left _ _)
  · exact (hj hx).trans (le_max_right _ _)

/-- A closed unbounded set contains the entire fibre at some nonzero
ordinal closed under a prescribed function. -/
theorem full_fibre {C : Set (X A)} (hc : IsClosed C) (hk : ¬ IsCompact C) (g : Ω → Ω) :
    ∃ a, ⊥ < a ∧ (∀ b < a, g b < a) ∧ ∀ d, (⟨a, d⟩ : X A) ∈ C := by
  obtain ⟨c, ht⟩ := unbounded_bit hc hk
  obtain ⟨a, ha, hf⟩ := A.twist _ ht g
  refine ⟨a, (hf c).1, ha, fun d ↦ ?_⟩
  by_contra h
  have hh : ∀ᶠ x in 𝓝 a, chart A a d x ∈ Cᶜ := hc.isOpen_compl a d h
  obtain ⟨b, hb, he⟩ := exists_Ioc_subset_of_mem_nhds hh ⟨⊥, (hf c).1⟩
  obtain ⟨x, ⟨hx, hl⟩, hbx, hxa⟩ := (hf (d ^^ c)).2 b hb
  have h' : chart A a d x ∉ C := he ⟨hbx, hxa.le⟩
  apply h'
  simpa [chart, hl] using hx

instance : NormalSpace (X A) where
  normal C D hc hd hv := by
    by_cases h : IsCompact C
    · exact .of_isCompact_isClosed h hd hv
    by_cases h' : IsCompact D
    · exact (SeparatedNhds.of_isCompact_isClosed h' hc hv.symm).symm
    obtain ⟨c, hu⟩ := unbounded_bit hd h'
    choose g hg hl using not_bddAbove_iff.mp hu
    obtain ⟨a, ha, hcl, hs⟩ := full_fibre hc h g
    have H : ∀ᶠ x in 𝓝 a, ∀ d : Bool, chart A a d x ∉ D := by
      apply eventually_all.mpr
      exact fun d ↦ hd.isOpen_compl a d (disjoint_left.mp hv (hs d))
    obtain ⟨b, hb, he⟩ := exists_Ioc_subset_of_mem_nhds H ⟨⊥, ha⟩
    apply (he (a := g b) ⟨hl b, (hcl b hb).le⟩ (c ^^ A.f a (g b))).elim
    simpa [chart] using hg b

theorem rank_continuous : Continuous (X.rank (A := A)) := by
  rw [continuous_def]
  intro U hu a c h
  exact hu.mem_nhds h

/-- The involution swapping the two points in each fibre. -/
def flip (p : X A) : X A := ⟨p.rank, !p.bit⟩

theorem flip_continuous : Continuous (flip (A := A)) := by
  rw [continuous_def]
  intro U hu a c h
  have hh : ∀ᶠ x in 𝓝 a, chart A a (!c) x ∈ U := hu a _ h
  filter_upwards [hh] with x hx
  change flip (chart A a c x) ∈ U
  simpa [flip, chart] using hx

end TopologyByExample.OpenProblems.Resolved.ProfileTwist
