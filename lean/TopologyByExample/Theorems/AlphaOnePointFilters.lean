/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.AlphaProperties
public import Mathlib.Topology.Compactification.OnePoint.Basic
import all TopologyByExample.Theorems.AlphaThreeSelection
import all TopologyByExample.Operators.AlphaTransfers

/-!
# An ultrafilter test for the third α-property at infinity

Only countably supported ultrafilters need be checked. A countable
open cover outside such an ultrafilter supplies the required base.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.Alpha

variable {X : Type*}

/-- A witness to the third α-property gives a countably generated filter
meeting the same rows infinitely. -/
private theorem filter_of_selection [TopologicalSpace X] {x : X} {s : ℕ → Set X}
    {A : Set X} (hc : A.Countable) (ha : Converges x A) (hk : Captures s A .three) :
    ∃ f : Filter X, f.IsCountablyGenerated ∧ f ≤ 𝓝 x ∧
      ∀ P ∈ f, ∀ j : ℕ, ∃ n > j, (s n ∩ P).Infinite := by
  have : Countable A := hc.to_subtype
  let f := map (Subtype.val : A → X) cofinite
  refine ⟨f, inferInstance, ?_, ?_⟩
  · intro W hw
    apply mem_cofinite.mpr
    exact ((ha W hw).preimage Subtype.val_injective.injOn).subset fun a h ↦ ⟨a.property, h⟩
  intro P hP j
  have hfin : (A \ P).Finite := by
    have ht : ((Subtype.val : A → X) ⁻¹' P)ᶜ.Finite := mem_cofinite.mp hP
    exact (ht.image Subtype.val).subset fun y hy ↦ ⟨⟨y, hy.1⟩, hy.2, rfl⟩
  have hmany : {n | (s n ∩ A).Infinite}.Infinite := hk
  obtain ⟨n, hn, hj⟩ := hmany.exists_gt j
  exact ⟨n, hj, (hn.inter_of_finite_sdiff (t := P)
    (hfin.subset (sdiff_subset_sdiff_left inter_subset_right))).mono
      (inter_subset_inter_left _ inter_subset_left)⟩

/-- Test preservation under one-point compactification using countably
supported ultrafilters on the ground space. -/
theorem three_onePoint_of_filter [TopologicalSpace X] [h : Space .three X]
    (test : ∀ q : Ultrafilter X, (q : Filter X) ≤ coclosedCompact X →
      ∀ C ∈ q, C.Countable →
        ∃ f : Filter X, f.IsCountablyGenerated ∧ (q : Filter X) ≤ f ∧ f ≤ coclosedCompact X) :
    Space .three (OnePoint X) := by
  apply three_of_row_filters
  intro x s hs
  cases x with
  | coe x =>
    obtain ⟨A, -, hc, -, ha, hk⟩ := amalgamate OnePoint.isOpenEmbedding_coe h x s hs
      (fun he ↦ nomatch he)
    exact filter_of_selection hc ha hk
  | infty =>
    have hv (n : ℕ) : (s n \ range ((↑) : X → OnePoint X)).Finite :=
      (finite_singleton _).subset fun _ hy ↦ OnePoint.notMem_range_coe_iff.mp hy.2
    obtain ⟨p, hp, hc, hr, hit⟩ := row_ultrafilter hs hv
    let j := ((↑) : X → OnePoint X)
    let q := p.comap coe_injective hr
    have hq : (q : Filter X) ≤ coclosedCompact X := by
      rw [← comap_coe_nhds_infty]
      exact comap_mono hp
    have hct := countable_iUnion fun n ↦ (hs n).1
    obtain ⟨f, hf, hqf, hfi⟩ := test q hq (j ⁻¹' ⋃ n, s n) (preimage_mem_comap hc)
      (hct.preimage coe_injective)
    have hpf : (p : Filter (OnePoint X)) ≤ map j f := by
      rw [← map_comap_of_mem (show range j ∈ (p : Filter (OnePoint X)) from hr)]
      exact map_mono hqf
    exact ⟨map j f, inferInstance, tendsto_coe_infty.mono_left hfi, fun P hP ↦ hit P (hpf hP)⟩

/-- In a space with closed compact neighbourhoods it suffices to cover
the space by countably many open sets outside each countably supported
ultrafilter with no limit. -/
theorem three_onePoint_of_open_covers [TopologicalSpace X] [hl : LocallyRelativelyCompactSpace X]
    [Space .three X] (h : ∀ p : Ultrafilter X, (∀ x, ¬(p : Filter X) ≤ 𝓝 x) →
      ∀ C ∈ p, C.Countable → ∃ D : Set (Set X), D.Countable ∧
        (∀ U ∈ D, IsOpen U ∧ U ∉ p) ∧ univ ⊆ ⋃₀ D) :
    Space .three (OnePoint X) := by
  apply three_onePoint_of_filter
  intro p hp C hc hct
  have hn (x : X) : ¬(p : Filter X) ≤ 𝓝 x := by
    intro hx
    obtain ⟨K, hK, hk, hkc⟩ := locallyRelativelyCompactSpace_iff_closed.mp hl x
    exact Ultrafilter.compl_mem_iff_notMem.mp
      (hasBasis_coclosedCompact.ge_iff.mp hp K ⟨hk, hkc⟩) (hx hK)
  obtain ⟨D, hd, ho, hs⟩ := h p hn C hc hct
  let f := generate ((fun U : Set X ↦ Uᶜ) '' D)
  refine ⟨f, ⟨_, hd.image _, rfl⟩, le_generate_iff.mpr ?_,
    hasBasis_coclosedCompact.ge_iff.mpr ?_⟩
  · rintro _ ⟨U, hu, rfl⟩
    exact Ultrafilter.compl_mem_iff_notMem.mpr (ho U hu).2
  intro K hk
  rw [sUnion_eq_biUnion] at hs
  obtain ⟨F, hF, hf, hcover⟩ := hk.2.elim_finite_subcover_image (fun U hU ↦ (ho U hU).1)
    ((subset_univ K).trans hs)
  have hi : (⋂ U ∈ F, Uᶜ) ∈ f := (biInter_mem hf).mpr fun U hu ↦
    mem_generate_of_mem ⟨U, hF hu, rfl⟩
  refine mem_of_superset hi fun x hx hxk ↦ ?_
  obtain ⟨U, hu, hxu⟩ := mem_iUnion₂.mp (hcover hxk)
  exact mem_iInter₂.mp hx U hu hxu

end TopologyByExample.Alpha
