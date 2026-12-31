/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FSpaceDeletion.Bands
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.ClosedRetracts
import all TopologyByExample.Theorems.CozeroComplements

/-!
# F-spaces at points with a countable neighbourhood base modulo countable sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FSpaceDeletion

variable {X : Type*} [TopologicalSpace X] {x : X}

/-- Every neighbourhood contains one of countably many fixed
neighbourhoods up to countably many exceptions. -/
def BasisAt (x : X) : Prop :=
  ∃ B : ℕ → Set X, (∀ n, B n ∈ 𝓝 x) ∧ ∀ U ∈ 𝓝 x, ∃ n, (B n \ U).Countable

variable [FSpace X]

private theorem disjoint_preimages {g : X → ℝ} (hg : Continuous g)
    {A C : Set ℝ} (ha : IsOpen A) (hc : IsOpen C) (hd : Disjoint A C) :
    Disjoint (closure (g ⁻¹' A)) (closure (g ⁻¹' C)) := by
  have ca : IsCozero A := isZeroSet_of_closed_perfectlyNormal ha.isClosed_compl
  have cc : IsCozero C := isZeroSet_of_closed_perfectlyNormal hc.isClosed_compl
  obtain ⟨f, hf⟩ := cozero_repr (ca.preimage hg)
  obtain ⟨k, hk⟩ := cozero_repr (cc.preimage hg)
  have he := FSpace.out f k
  rw [hf, hk] at he
  exact he (hd.preimage g)

/-- Every continuous real function on an F-space is constant, up
to countably many exceptions, on a neighbourhood of such a point. -/
theorem near_constant (hx : BasisAt x) {f : X → ℝ} (hf : Continuous f) :
    ∃ U ∈ 𝓝 x, (U \ f ⁻¹' {f x}).Countable := by
  obtain ⟨B, hb, hs⟩ := hx
  let g (t : X) := |f t - f x|
  have hg : Continuous g := (hf.sub continuous_const).abs
  by_contra! hn
  have hu (n : ℕ) (b : ℝ) (h : 0 < b) : ¬ (B n ∩ g ⁻¹' Ioo 0 b).Countable := by
    have hm : g ⁻¹' Iio b ∈ 𝓝 x :=
      (hg.tendsto x) (Iio_mem_nhds (by simpa [g] using h))
    intro hc
    apply hn _ (inter_mem (hb n) hm)
    refine hc.mono ?_
    rintro t ⟨⟨ht, ht'⟩, hne⟩
    exact ⟨ht, abs_pos.mpr (sub_ne_zero.mpr hne), ht'⟩
  obtain ⟨A, C, ha, hc, hd, ha', hc'⟩ := bands B hu
  have hit (S : Set ℝ) (he : ∀ n, ¬ (B n ∩ g ⁻¹' S).Countable) :
      x ∈ closure (g ⁻¹' S) := by
    refine mem_closure_iff_nhds.mpr fun U hU ↦ ?_
    obtain ⟨n, hn⟩ := hs U hU
    by_contra h
    apply he n
    refine hn.mono ?_
    intro y hy
    exact ⟨hy.1, fun hu ↦ h ⟨y, hu, hy.2⟩⟩
  exact disjoint_left.mp (disjoint_preimages hg ha hc hd) (hit A ha') (hit C hc')

/-- If all countable sets are closed the countable exception can
be discarded. -/
theorem constant [CountableSetsClosed X] (hx : BasisAt x) {f : X → ℝ} (hf : Continuous f) :
    f ⁻¹' {f x} ∈ 𝓝 x := by
  obtain ⟨U, hu, hc⟩ := near_constant hx hf
  have ho := (CountableSetsClosed.out _ hc).isOpen_compl
  have hx' : x ∈ (U \ f ⁻¹' {f x})ᶜ := fun h ↦ h.2 rfl
  exact mem_of_superset (inter_mem hu (ho.mem_nhds hx')) fun _ h ↦
    by_contra fun hn ↦ h.2 ⟨h.1, hn⟩

/-- A continuous real function is constant near such a point up to countably many
exceptions, and without exceptions if all countable sets are closed. -/
theorem near_constant_and_constant (hx : BasisAt x) {f : X → ℝ} (hf : Continuous f) :
    (∃ U ∈ 𝓝 x, (U \ f ⁻¹' {f x}).Countable) ∧
      (CountableSetsClosed X → f ⁻¹' {f x} ∈ 𝓝 x) :=
  ⟨near_constant hx hf, fun _ ↦ constant hx hf⟩

/-- A countable fibre of a continuous real function isolates the
point if countable sets are closed. -/
theorem isolated [CountableSetsClosed X] (hx : BasisAt x) {f : X → ℝ} (hf : Continuous f)
    (hc : (f ⁻¹' {f x}).Countable) : IsOpen ({x} : Set X) := by
  have ho := (CountableSetsClosed.out ((f ⁻¹' {f x}) \ {x}) (hc.mono sdiff_subset)).isOpen_compl
  have hx' : x ∈ ((f ⁻¹' {f x}) \ {x})ᶜ := fun h ↦ h.2 rfl
  apply isOpen_iff_mem_nhds.mpr
  rintro _ rfl
  exact mem_of_superset (inter_mem (constant hx hf) (ho.mem_nhds hx')) fun _ h ↦
    by_contra fun hn ↦ h.2 ⟨h.1, hn⟩

omit [FSpace X] in
/-- This local hypothesis passes to subspaces. -/
theorem BasisAt.subtype {A : Set X} (a : A) (h : BasisAt a.val) : BasisAt a := by
  obtain ⟨B, hb, hs⟩ := h
  refine ⟨fun n ↦ Subtype.val ⁻¹' B n, fun n ↦ continuous_subtypeVal.continuousAt (hb n), ?_⟩
  intro U hu
  obtain ⟨V, hv, ho, hm⟩ := mem_nhds_iff.mp hu
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨n, hn⟩ := hs W (hw.mem_nhds hm)
  exact ⟨n, (hn.preimage Subtype.val_injective).mono (sdiff_subset_sdiff_right hv)⟩

omit [FSpace X] in
/-- Countable sets remain closed in subspaces. -/
theorem closed_subtype [CountableSetsClosed X] (A : Set X) : CountableSetsClosed A := by
  constructor
  intro E he
  have hc := (CountableSetsClosed.out _ (he.image Subtype.val)).preimage
    (continuous_subtypeVal (p := (· ∈ A)))
  rwa [preimage_image_eq _ Subtype.val_injective] at hc

end TopologyByExample.FSpaceDeletion
