/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import Mathlib.Topology.AlexandrovDiscrete
public import TopologyByExample.Spaces.LeafBundle007
public import TopologyByExample.Spaces.BinaryPrefix
public import TopologyByExample.Theorems.SparseTwin051

/-!
# Coherent products with an Alexandrov factor

In a coherent Alexandrov space any two limits of an ultrafilter
have a common generalisation which is itself a limit. This property
is stable under products and implies coherence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If each ultrafilter's limits in the first factor are directed in the specialisation
order, its product with a coherent Alexandrov space is coherent. -/
theorem coherentSpace_prod_of_directed_limits [AlexandrovDiscrete Y] [CoherentSpace Y]
    (h : ∀ (f : Ultrafilter X) (x y : X), f.toFilter ≤ 𝓝 x → f.toFilter ≤ 𝓝 y →
      ∃ z : X, f.toFilter ≤ 𝓝 z ∧ z ⤳ x ∧ z ⤳ y) : CoherentSpace (X × Y) := by
  refine ⟨fun K L hk sk hl sl ↦ isCompact_iff_ultrafilter_le_nhds.mpr fun f hf ↦ ?_⟩
  obtain ⟨⟨a, b⟩, ha, hfa⟩ :=
    hk.ultrafilter_le_nhds f (hf.trans (principal_mono.mpr inter_subset_left))
  obtain ⟨⟨c, d⟩, hc, hfc⟩ :=
    hl.ultrafilter_le_nhds f (hf.trans (principal_mono.mpr inter_subset_right))
  obtain ⟨x, hx, hxa, hxc⟩ := h (f.map Prod.fst) a c
    ((continuous_fst.tendsto (a, b)).mono_left hfa)
    ((continuous_fst.tendsto (c, d)).mono_left hfc)
  have mem (y : Y) : saturation {y} ∈ 𝓝 y :=
    (show IsOpen (saturation {y}) from isOpen_sInter fun _ hu ↦ hu.1).mem_nhds
      (mem_saturation_singleton _)
  have hbd := CoherentSpace.isCompact_inter _ _
    (isCompact_saturation_singleton b) (isSaturated_saturation _)
    (isCompact_saturation_singleton d) (isSaturated_saturation _)
  obtain ⟨y, ⟨hyb, hyd⟩, hy⟩ := hbd.ultrafilter_le_nhds (f.map Prod.snd)
    (le_principal_iff.mpr (inter_mem
      (hfa (continuous_snd.continuousAt.preimage_mem_nhds (mem b)))
      (hfc (continuous_snd.continuousAt.preimage_mem_nhds (mem d)))))
  rw [saturation_singleton_eq, mem_ofPred, specLE_iff_specializes] at hyb hyd
  refine ⟨(x, y), ⟨isSaturated_iff_forall_specLE.mp sk _ ha _ ?_,
    isSaturated_iff_forall_specLE.mp sl _ hc _ ?_⟩, ?_⟩
  · exact specLE_iff_specializes.mpr (specializes_prod.mpr ⟨hxa, hyb⟩)
  · exact specLE_iff_specializes.mpr (specializes_prod.mpr ⟨hxc, hyd⟩)
  have ht : Tendsto Prod.fst f.toFilter (𝓝 x) := hx
  have hu : Tendsto Prod.snd f.toFilter (𝓝 y) := hy
  exact tendsto_id'.mp (ht.prodMk_nhds hu)

/-- A Hausdorff left factor and a coherent Alexandrov right factor have coherent product. -/
theorem coherentSpace_prod_of_t2_alexandrov [T2Space X] [AlexandrovDiscrete Y]
    [CoherentSpace Y] : CoherentSpace (X × Y) := by
  refine coherentSpace_prod_of_directed_limits fun f x y hx hy ↦ ?_
  have he : x = y := tendsto_nhds_unique (show Tendsto id f.toFilter (𝓝 x) from
    tendsto_id.mono_right hx) (tendsto_id.mono_right hy)
  subst y
  exact ⟨x, hx, specializes_refl _, specializes_refl _⟩

/-- A coherent Alexandrov left factor and a Hausdorff right factor have coherent product. -/
theorem coherentSpace_prod_of_alexandrov_t2 [AlexandrovDiscrete X] [CoherentSpace X]
    [T2Space Y] : CoherentSpace (X × Y) :=
  (Homeomorph.coherentSpace_iff (_root_.Homeomorph.prodComm X Y)).mpr
    coherentSpace_prod_of_t2_alexandrov

private theorem fan_limit {f : Ultrafilter KhalimskyFan} {x : KhalimskyFan}
    (hx : f.toFilter ≤ 𝓝 x) (hn : ¬∃ y, f = pure y) : x = KhalimskyFan.top := by
  cases x with
  | top => rfl
  | ray i n =>
    exfalso
    apply hn
    by_cases h : n % 2 = 0
    · obtain ⟨y, _, he⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton _)
        (hx ((KhalimskyFan.isOpen_singleton_even i n h).mem_nhds rfl))
      exact ⟨y, he⟩
    have hf : (KhalimskyFan.oddNbhd i n).Finite := by
      unfold KhalimskyFan.oddNbhd
      exact ((finite_singleton _).insert _).insert _
    obtain ⟨y, _, he⟩ := Ultrafilter.eq_pure_of_finite_mem hf
      (hx ((KhalimskyFan.isOpen_oddNbhd i n (by omega)).mem_nhds (Or.inr (Or.inl rfl))))
    exact ⟨y, he⟩

/-- The Khalimsky fan times a coherent Alexandrov space is coherent. -/
theorem coherentSpace_prod_khalimskyFan [AlexandrovDiscrete Y] [CoherentSpace Y] :
    CoherentSpace (KhalimskyFan × Y) := by
  refine coherentSpace_prod_of_directed_limits fun f x y hx hy ↦ ?_
  by_cases h : ∃ z, f = pure z
  · obtain ⟨z, rfl⟩ := h
    exact ⟨z, pure_le_nhds _, specializes_iff_pure.mpr hx, specializes_iff_pure.mpr hy⟩
  have he := (fan_limit hx h).trans (fan_limit hy h).symm
  subst y
  exact ⟨x, hx, specializes_refl _, specializes_refl _⟩

/-- The product of the Khalimsky fan and the binary prefix tree is coherent. -/
theorem coherentSpace_khalimskyFan_binaryPrefix : CoherentSpace (KhalimskyFan × BinaryPrefix) :=
  coherentSpace_prod_khalimskyFan

end TopologyByExample
