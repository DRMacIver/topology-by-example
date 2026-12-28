/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KatetovExtension
public import TopologyByExample.Theorems.CozeroComplements
import Mathlib.Topology.UnitInterval

/-!
# Extending compact-valued maps across the Katětov extension

Take ultrafilter limits at the added points. In particular cozero sets
on the original space extend. Their disjointness and density tests
can be made on the dense open copy of the original space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.KatetovExtension

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The old space inherits Gδ points from the extension. -/
theorem reflect_gdeltaPoints (h : ∀ y : KatetovExtension X, IsGδ ({y} : Set (KatetovExtension X))) :
    ∀ x : X, IsGδ ({x} : Set X) := by
  intro x
  have he : base ⁻¹' {base x} = ({x} : Set X) := by ext; simp
  exact he ▸ (h (base x)).preimage embedding.continuous


/-- Choose limits in the compact target, one for each added point. -/
theorem extend_compact [CompactSpace Y] {f : X → Y} (hf : Continuous f) :
    ∃ g : KatetovExtension X → Y, Continuous g ∧ ∀ x, g (base x) = f x := by
  let g : KatetovExtension X → Y
    | base x => f x
    | added p => (p.representative.map f).lim
  refine ⟨g, continuous_def.mpr fun V hv ↦ ⟨hv.preimage hf, fun p hp ↦ ?_⟩, fun x ↦ rfl⟩
  exact p.mem_iff.mpr ⟨hv.preimage hf,
    (p.representative.map f).le_nhds_lim (hv.mem_nhds hp)⟩

/-- Every cozero set in the old space is the trace of one in the extension. -/
theorem exists_cozero_trace {U : Set X} (hu : IsCozero U) :
    ∃ V : Set (KatetovExtension X), IsCozero V ∧ base ⁻¹' V = U := by
  obtain ⟨f, hf, he⟩ := hu
  let k (x : X) : I := ⟨min |f x| 1, le_min (abs_nonneg _) zero_le_one, min_le_right _ _⟩
  have hk : Continuous k := (hf.abs.min continuous_const).subtype_mk _
  obtain ⟨g, hg, h⟩ := extend_compact hk
  let F (y) := (g y).val
  refine ⟨(F ⁻¹' {0})ᶜ, ⟨F, continuous_subtypeVal.comp hg, (compl_compl _).symm⟩, ?_⟩
  apply compl_injective
  rw [← preimage_compl, compl_compl, ← he]
  ext x
  simp only [mem_preimage, mem_singleton_iff, F, h, k]
  by_cases hx : f x = 0
  · simp [hx]
  exact iff_of_false (lt_min (abs_pos.mpr hx) zero_lt_one).ne' hx

/-- Cozero complementation is preserved and reflected by Katětov extension. -/
theorem cozeroComplemented_iff :
    CozeroComplementedSpace (KatetovExtension X) ↔ CozeroComplementedSpace X := by
  constructor
  · intro h
    refine ⟨fun U hu ↦ ?_⟩
    obtain ⟨V, hv, rfl⟩ := exists_cozero_trace hu
    obtain ⟨W, hw, hd, hh⟩ := h.out _ hv
    exact ⟨_, hw.preimage embedding.continuous, hd.preimage base, hh.preimage embedding.isOpenMap⟩
  intro h
  refine ⟨fun U hu ↦ ?_⟩
  obtain ⟨V, hv, hd, hh⟩ := h.out _ (hu.preimage embedding.continuous)
  obtain ⟨W, hw, rfl⟩ := exists_cozero_trace hv
  refine ⟨W, hw, disjoint_left.mpr (fun x hx hy ↦ ?_), dense_iff_inter_open.mpr ?_⟩
  · obtain ⟨a, ha, hb⟩ := trace_nonempty (hu.isOpen.inter hw.isOpen) ⟨x, hx, hy⟩
    exact disjoint_left.mp hd (show a ∈ base ⁻¹' U from ha) hb
  intro S hs hn
  obtain ⟨a, ha, hb⟩ := hh.inter_open_nonempty _ (hs.preimage embedding.continuous)
    (trace_nonempty hs hn)
  exact ⟨base a, ha, hb⟩

end TopologyByExample.KatetovExtension
