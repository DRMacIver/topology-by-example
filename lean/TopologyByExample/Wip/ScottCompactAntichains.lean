/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoherentLocalScottBounds
public import TopologyByExample.Theorems.SecondScottSobriety
public import Mathlib.Order.Antichain
public import Mathlib.SetTheory.Cardinal.Continuum
import TopologyByExample.Theorems.CompactBlockers
import all TopologyByExample.Theorems.ScottRanks

/-!
# Compact antichains below the terms of a universal sequence

In a locally compact Scott dcpo, a sequence converging
to every point with no upper bound forces large compact antichains
inside every nonempty open set. In fact each sufficiently late term
dominates such an antichain there.

Apply the compact finite transversal theorem to the minimal points of
compact sets inside individual point closures. The finite lower covers
obtained from the Scott lower-bound lemma of He and Zhang reduce the
problem to finitely many such point closures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.SecondScott

namespace TopologyByExample.OpenProblems.Scott6120

variable {X : Type*} [TopologicalSpace X]

/-- A compact antichain of size at least continuum in `V` below `x`. -/
@[expose] def LargeBelow (V : Set X) (x : X) : Prop :=
  ∃ M : Set X, IsCompact M ∧ M ⊆ V ∩ closure {x} ∧
    IsAntichain SpecLE M ∧ continuum ≤ #M

private theorem minima [T0Space X] {K : Set X} (hk : IsCompact K) :
    ∃ M ⊆ K, IsCompact M ∧ IsAntichain SpecLE M ∧ K ⊆ saturation M := by
  let M := {x ∈ K | ∀ y ∈ K, SpecLE y x → y = x}
  have sub : M ⊆ K := fun _ h ↦ h.1
  have cov : K ⊆ saturation M := by
    intro x hx
    obtain ⟨m, hm, hmx, hmin⟩ := exists_minimal_below hk hx
    exact mem_saturation_iff.mpr ⟨m, ⟨hm, hmin⟩, hmx⟩
  refine ⟨M, sub, ?_, fun x hx y hy hne hxy ↦ hne (hy.2 x hx.1 hxy), cov⟩
  apply isCompact_of_finite_subcover
  intro ι U ho hm
  obtain ⟨t, ht⟩ := hk.elim_finite_subcover U ho
    (fun _ h ↦ cov h _ ⟨isOpen_iUnion ho, hm⟩)
  exact ⟨t, sub.trans ht⟩

variable [DSpace X] [ScottTopologySpace X]

/-- Within one principal ideal, small minimal sets suffice for the
finite transversal argument even if the ideal itself is large. -/
private theorem slice {V K L : Set X} {x : X} (hx : ¬ LargeBelow V x)
    (hk : IsCompact K) (hl : IsCompact L) (hkv : K ⊆ V) (hlk : L ⊆ interior K) :
    ∃ T : Set X, T.Finite ∧ T ⊆ K ∩ closure {x} ∧ L ∩ closure {x} ⊆ saturation T := by
  have : T0Space X := DSpace.t0
  obtain ⟨M, hm, hc, ha, hcov⟩ := minima (hk.inter_right (isClosed_closure (s := {x})))
  have hsmall : #M < continuum :=
    lt_of_not_ge fun h ↦ hx ⟨M, hc, fun _ hy ↦ ⟨hkv (hm hy).1, (hm hy).2⟩, ha, h⟩
  let S := L ∩ closure ({x} : Set X)
  let F (y : S) := closure ({y.val} : Set X)
  have visits (s : ℕ → S) : ∃ d ∈ M, ∃ᶠ n in atTop, d ∈ F (s n) := by
    obtain ⟨d, hd, h⟩ := SecondScott.lower_bound hl isOpen_interior hlk (fun n ↦ (s n).val)
      (fun n ↦ (s n).property.1)
    obtain ⟨i, -, hi⟩ := h 0
    obtain ⟨m, hm, hmd⟩ := mem_saturation_iff.mp (hcov
      ⟨interior_subset hd, hi.trans (s i).property.2⟩)
    refine ⟨m, hm, frequently_atTop.mpr fun n ↦ ?_⟩
    obtain ⟨k, hk, hdk⟩ := h n
    exact ⟨k, hk, hmd.trans hdk⟩
  obtain ⟨T, ht, htm, hit⟩ :=
    compact_finite_transversal hc hsmall F (fun _ ↦ isClosed_closure) visits
  exact ⟨T, ht, htm.trans hm, fun y hy ↦ mem_saturation_iff.mpr (hit ⟨y, hy⟩)⟩

variable [LocallyCompactSpace X]

/-- The representatives given by finite lower covers reduce approximation
on an arbitrary set of points to approximation in finitely many ideals. -/
private theorem approx {D V : Set X} (hD : ∀ x ∈ D, ¬ LargeBelow V x)
    {U : Set X} (hu : IsOpen U) (huv : U ⊆ V) {x : X} (hx : x ∈ U) :
    ∃ F : Set X, F.Finite ∧ F ⊆ U ∧
      (∀ y ∈ F, ∃ z ∈ D, SpecLE y z) ∧ ∃ W ∈ 𝓝 x, W ∩ D ⊆ saturation F := by
  have : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
  obtain ⟨K, hxk, hku, hk⟩ := LocallyCompactSpace.local_compact_nhds _ _ (hu.mem_nhds hx)
  obtain ⟨L, hxl, hlk, hl⟩ := LocallyCompactSpace.local_compact_nhds _ _
    (isOpen_interior.mem_nhds (mem_interior_iff_mem_nhds.mpr hxk))
  obtain ⟨W, hw, hxw, hwl⟩ := CoreCompactSpace.exists_wayBelowOpen _ isOpen_interior x
    (mem_interior_iff_mem_nhds.mpr hxl)
  obtain ⟨S, hs, hsub, hcov⟩ := CoherentScott.finiteLowerCovers (A := univ)
    (fun _ _ _ _ ↦ trivial) isOpen_interior hwl (W ∩ D) (fun _ h ↦ ⟨trivial, h.1⟩)
  choose T ht htk htl using fun s : S ↦
    slice (hD s.val (hsub s.property).2) hk hl (hku.trans huv) hlk
  have : Finite S := hs
  refine ⟨⋃ s, T s, finite_iUnion ht, ?_, ?_, W, hw.mem_nhds hxw, ?_⟩
  · intro y hy
    obtain ⟨s, h⟩ := mem_iUnion.mp hy
    exact hku (htk s h).1
  · intro y hy
    obtain ⟨s, h⟩ := mem_iUnion.mp hy
    exact ⟨s.val, (hsub s.property).2, (htk s h).2⟩
  intro y hy
  obtain ⟨s, hs, d, hd, hdy, hds⟩ := hcov y hy
  obtain ⟨a, ha, had⟩ := mem_saturation_iff.mp (htl ⟨s, hs⟩ ⟨interior_subset hd.2, hds⟩)
  exact mem_saturation_iff.mpr ⟨a, mem_iUnion.mpr ⟨_, ha⟩, had.trans hdy⟩

/-- A locally compact Scott dcpo is sober if every compact antichain
bounded above has size strictly below continuum. -/
theorem soberSpace_of_small_antichains
    (h : ∀ M : Set X, IsCompact M → IsAntichain SpecLE M →
      (∃ x : X, ∀ y ∈ M, SpecLE y x) → #M < continuum) : SoberSpace X := by
  have small : ∀ x ∈ (univ : Set X), ¬ LargeBelow univ x := by
    rintro x - ⟨M, hk, hs, ha, hsize⟩
    exact (h M hk ha ⟨x, fun _ hy ↦ (hs hy).2⟩).not_ge hsize
  apply CountableScott.soberSpace_of_approx
  intro U ho x hx
  obtain ⟨F, hf, hfu, -, W, hw, hc⟩ := approx small ho (subset_univ _) hx
  exact ⟨F, hf, hfu, mem_interior_iff_mem_nhds.mpr
    (mem_of_superset hw fun _ hy ↦ hc ⟨hy, trivial⟩)⟩

/-- In an irreducible space without a greatest point, the points with
only small compact antichains below them in an open set cannot be dense. -/
theorem large_in_open [IrreducibleSpace X] (htop : ¬ ∃ z : X, ∀ y, SpecLE y z)
    {V : Set X} (hv : IsOpen V) (hne : V.Nonempty) :
    ∃ W ⊆ V, IsOpen W ∧ W.Nonempty ∧ ∀ x ∈ W, LargeBelow V x := by
  by_contra! h
  let D := {x ∈ V | ¬ LargeBelow V x}
  have hd : Dense D := by
    rw [dense_iff_inter_open]
    intro U ho hu
    obtain ⟨x, hx, hx'⟩ := h _ inter_subset_right (ho.inter hv)
      ((dense_iff_inter_open.mp (hv.dense hne)) U ho hu)
    exact ⟨x, hx.1, hx.2, hx'⟩
  have hi : IsIrreducible D := isIrreducible_iff_closure.mp
    (hd.closure_eq.symm ▸ IrreducibleSpace.isIrreducible_univ X)
  have : IrreducibleSpace D := Subtype.irreducibleSpace hi
  have finite_approx {U : Set D} (hu : IsOpen U) {x : D} (hx : x ∈ U) :
      ∃ F : Set D, F.Finite ∧ F ⊆ U ∧ x ∈ interior (saturation F) := by
    obtain ⟨B, hb, rfl⟩ := isOpen_induced_iff.mp hu
    obtain ⟨F, hf, hfu, hfd, W, hw, hcov⟩ :=
      approx (D := D) (V := V) (fun _ hy ↦ hy.2) (hb.inter hv) inter_subset_right
        (show x.val ∈ B ∩ V from ⟨hx, x.property.1⟩)
    have sub : F ⊆ D := by
      intro y hy
      obtain ⟨z, hz, hyz⟩ := hfd y hy
      refine ⟨(hfu hy).2, ?_⟩
      rintro ⟨M, hk, hs, ha, hsize⟩
      exact hz.2 ⟨M, hk, fun a hm ↦ ⟨(hs hm).1,
        (show SpecLE a y from (hs hm).2).trans hyz⟩, ha, hsize⟩
    refine ⟨Subtype.val ⁻¹' F, hf.preimage Subtype.val_injective.injOn,
      fun _ hy ↦ (hfu hy).1, mem_interior_iff_mem_nhds.mpr ?_⟩
    have hw' : Subtype.val ⁻¹' W ∈ 𝓝 x := continuous_subtypeVal.continuousAt hw
    apply mem_of_superset hw'
    intro y hy
    obtain ⟨a, ha, hay⟩ := mem_saturation_iff.mp (hcov ⟨hy, y.property⟩)
    exact mem_saturation_iff.mpr ⟨⟨a, sub ha⟩, ha, specLE_iff_specializes.mpr
      (IsInducing.subtypeVal.specializes_iff.mp (specLE_iff_specializes.mp hay))⟩
  obtain ⟨E, -, he, hed, hec⟩ := CountableScott.dense_directed_of_approx finite_approx
    (IrreducibleSpace.isIrreducible_univ D) isClosed_univ
  have dir : DirectedOn SpecLE (Subtype.val '' E) := by
    rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
    obtain ⟨c, hc, hac, hbc⟩ := hed a ha b hb
    exact ⟨_, mem_image_of_mem _ hc, hac.map continuous_subtypeVal, hbc.map continuous_subtypeVal⟩
  obtain ⟨z, hz, -⟩ := DSpace.exists_lub_and_mem_closure _ (he.image Subtype.val) dir
  have sub : D ⊆ closure ({z} : Set X) := by
    intro y hy
    have h' := hec (mem_univ (⟨y, hy⟩ : D))
    rw [closure_subtype] at h'
    exact closure_minimal hz.1 isClosed_closure h'
  exact htop ⟨z, fun y ↦ closure_minimal sub isClosed_closure (hd y)⟩

/-- Every sufficiently late term dominates a compact antichain of size
at least continuum within any prescribed nonempty open set. -/
theorem eventually_large (p : ℕ → X) (hp : ∀ x, Tendsto p atTop (𝓝 x))
    (hb : ¬ ∃ z, ∀ i, SpecLE (p i) z) {V : Set X} (hv : IsOpen V) (hne : V.Nonempty) :
    ∀ᶠ i in atTop, LargeBelow V (p i) := by
  have hi : IsIrreducible (univ : Set X) := by
    refine ⟨⟨p 0, trivial⟩, ?_⟩
    rintro U W hu hw ⟨x, -, hx⟩ ⟨y, -, hy⟩
    obtain ⟨i, hi⟩ := (((hp x).eventually (hu.mem_nhds hx)).and
      ((hp y).eventually (hw.mem_nhds hy))).exists
    exact ⟨p i, trivial, hi⟩
  have : IrreducibleSpace X := { isPreirreducible_univ := hi.2, toNonempty := ⟨p 0⟩ }
  have htop : ¬ ∃ z : X, ∀ y, SpecLE y z := fun ⟨z, hz⟩ ↦ hb ⟨z, fun i ↦ hz (p i)⟩
  obtain ⟨W, -, hw, ⟨x, hx⟩, h⟩ := large_in_open htop hv hne
  exact ((hp x).eventually (hw.mem_nhds hx)).mono fun _ hi ↦ h _ hi

end TopologyByExample.OpenProblems.Scott6120
