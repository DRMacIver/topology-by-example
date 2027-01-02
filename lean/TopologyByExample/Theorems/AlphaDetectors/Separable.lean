/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaDetectors.Classes
import all TopologyByExample.Theorems.AlphaMoving.Quotients

/-!
# Separable fibres detect the second property

Lift a converging subsequence of each row and close the set of
lifted limits in the compact fibre. A good diagonal after collapsing
that separable compact set projects to a good diagonal for the given
matrix.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [T2Space X] {f : X → Y} {b : Y}

/-- Only a single separable compact part of the fibre is used for
each diagonal test. -/
theorem FirstFibres.two_of_separable (h : FirstFibres f)
    (ht : ∀ F ⊆ f ⁻¹' {b}, IsCompact F → SeparableSpace F →
      ∀ x ∈ F, Selects .two (Collapse.mk F x)) : Selects .two b := by
  refine two_iff_diagonal.mpr fun s hs ↦ ?_
  choose x hx a c _ ha he using fun i ↦ h.lift_row (hs i)
  let F := closure (range x)
  have hk := h.proper.isCompact_preimage (isCompact_singleton (x := b))
  have hb : F ⊆ f ⁻¹' {b} := closure_minimal (range_subset_iff.mpr hx) hk.isClosed
  have hf : IsCompact F := hk.of_isClosed_subset isClosed_closure hb
  have hm (i) : x i ∈ F := subset_closure (mem_range_self _)
  have : Countable (range x) := countable_range x
  have hF : SeparableSpace F := SeparableSpace.of_denseRange (Set.inclusion subset_closure)
    ((denseRange_inclusion_iff subset_closure).mpr Subset.rfl)
  let q := Collapse.mk F
  have hq : Selects .two (q (x 0)) :=
    ht F hb hf hF _ (hm _)
  have hd (i) : Tendsto (q ∘ a i) atTop (𝓝 (q (x 0))) := by
    rw [← show q (x i) = q (x 0) from Collapse.mk_eq_mk_of_mem (hm i) (hm 0)]
    exact (Collapse.continuous_mk.tendsto _).comp (ha i)
  obtain ⟨g, hg⟩ := two_iff_diagonal.mp hq _ hd
  refine ⟨fun i ↦ c i (g i), tendsto_def.mpr fun U hu ↦ ?_⟩
  have hU : F ⊆ f ⁻¹' interior U := hb.trans (preimage_mono
    (singleton_subset_iff.mpr (mem_interior_iff_mem_nhds.mpr hu)))
  let V := f ⁻¹' interior U
  have ho : IsOpen (q '' Vᶜ)ᶜ :=
    (Collapse.isClosedMap_mk hf.isClosed _ (isOpen_interior.preimage
      h.proper.continuous).isClosed_compl).isOpen_compl
  have hw : q (x 0) ∈ (q '' Vᶜ)ᶜ := by
    rintro ⟨z, hz, he⟩
    exact hz (hU (Collapse.mem_of_mk_eq_mk_of_mem he (hm 0)))
  filter_upwards [hg (ho.mem_nhds hw)] with i hi
  change s i (c i (g i)) ∈ U
  rw [← he]
  exact interior_subset (show a i (g i) ∈ V from by_contra fun hn ↦ hi ⟨_, hn, rfl⟩)

/-- Separability of the first countable compact fibres may always
be assumed when testing the second property in proper images. -/
theorem separable_two_iff : SeparableImages .two X ↔ ProperImages .two X := by
  refine ⟨fun h Z _ p hp ↦ ⟨fun b ↦ hp.two_of_separable ?_⟩, ProperImages.restrict⟩
  intro F hf hc hs
  have := hp.first b
  have ht := (IsEmbedding.inclusion hf).isInducing.firstCountableTopology
  exact (fibreImages_iff (C := fun A _ ↦ SeparableSpace A)
    (fun _ ↦ inferInstance)).mp h F hc ht hs

end TopologyByExample.Alpha
