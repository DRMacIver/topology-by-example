/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchBasic
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Local topology of labelled patches

The countable open patches are compact by the continuity of the
inverse to the code on each. They are closed for Hausdorff labels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches.System

open Set Topology PiNat Filter TopologicalSpace
open TwinPatches (cyl_clopen)

variable {Y : Type} [TopologicalSpace Y] (M : System Y)

instance [T2Space Y] : T2Space M.Space where
  t2 p q h := by
    obtain ⟨U, V, hu, hv, hp, hq, hd⟩ := t2_separation
      (show p.val ≠ q.val from fun he ↦ h (Space.ext he))
    exact ⟨_, _, hu.preimage M.continuous_val, hv.preimage M.continuous_val,
      hp, hq, hd.preimage Space.val⟩

theorem basis (x : Point Y) : (𝓝 (M.point x)).HasBasis (fun _ ↦ True) (M.cut x) := by
  refine ⟨fun U ↦ ⟨fun hu ↦ ?_, ?_⟩⟩
  · obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨n, hn⟩ := M.open_iff.mp ho x hx
    exact ⟨n, trivial, hn.trans hv⟩
  rintro ⟨n, -, hn⟩
  exact mem_of_superset ((M.open_cut x n).mem_nhds (M.cut_mem _ _)) hn

instance : FirstCountableTopology M.Space where
  nhds_generated_countable p := by
    obtain ⟨x, rfl⟩ := M.point.surjective p
    exact (M.basis x).isCountablyGenerated

theorem sheet_compact (x : Point Y) : IsCompact (M.sheet x) := by
  let S := Prod.fst '' M.patch x
  have : CompactSpace S := isCompact_iff_compactSpace.mp (M.compact x)
  choose g hg he using (fun a : S ↦ show ∃ y ∈ M.patch x, y.1 = a.val from a.property)
  let f : S → M.Space := fun a ↦ M.point (g a)
  have hf : Continuous f := by
    refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun a ha ↦ ?_
    obtain ⟨m, hm⟩ := M.open_iff.mp hu (g a) ha
    obtain ⟨n, hn⟩ := M.agree x _ (hg a)
    have hc : a.val ∈ cylinder (g a).1 (max n m) :=
      (he a) ▸ self_mem_cylinder a.val (max n m)
    refine mem_of_superset (continuous_subtypeVal.continuousAt.preimage_mem_nhds
      ((cyl_clopen _ _).2.mem_nhds hc)) ?_
    intro b hb
    have h : (g b).1 ∈ cylinder (g a).1 (max n m) := (he b).symm ▸ hb
    exact hm ⟨mem_image_of_mem _ ((hn _ (cylinder_anti _ (le_max_left _ _) h)).mp (hg b)),
      cylinder_anti _ (le_max_right _ _) h⟩
  have hr : range f = M.sheet x := by
    refine Subset.antisymm ?_ ?_
    · rintro _ ⟨a, rfl⟩
      exact mem_image_of_mem _ (hg a)
    rintro _ ⟨y, hy, rfl⟩
    let a : S := ⟨y.1, mem_image_of_mem _ hy⟩
    exact ⟨a, congrArg M.point (M.injective x (hg a) hy (he a))⟩
  exact hr ▸ isCompact_range hf

theorem sheet_clopen [T2Space Y] (x : Point Y) : IsClopen (M.sheet x) :=
  ⟨(M.sheet_compact x).isClosed, M.open_sheet x⟩

theorem cut_compact (x : Point Y) (n : ℕ) : IsCompact (M.cut x n) :=
  (M.sheet_compact x).inter_right ((cyl_clopen _ _).1.preimage M.continuous_code)

theorem sheet_countable (x : Point Y) : (M.sheet x).Countable := (M.countable x).image _

instance : WeaklyLocallyCompactSpace M.Space where
  exists_compact_mem_nhds p := by
    obtain ⟨x, rfl⟩ := M.point.surjective p
    exact ⟨_, M.sheet_compact x, (M.open_sheet x).mem_nhds (M.sheet_mem x)⟩

theorem sheet_inj (x : Point Y) : InjOn M.code (M.sheet x) := by
  rintro _ ⟨y, hy, rfl⟩ _ ⟨z, hz, rfl⟩ he
  exact congrArg M.point (M.injective x hy hz he)

theorem tendsto {a : Point Y} {u : ℕ → M.Space} (hs : ∀ n, u n ∈ M.sheet a)
    (hc : Tendsto (M.code ∘ u) atTop (𝓝 a.1)) : Tendsto u atTop (𝓝 (M.point a)) := by
  refine (M.basis a).tendsto_right_iff.mpr fun n _ ↦ ?_
  filter_upwards [hc.eventually ((cyl_clopen a.1 n).2.mem_nhds (self_mem_cylinder _ _))]
    with k hk using ⟨hs k, hk⟩

end TopologyByExample.FibrePatches.System
