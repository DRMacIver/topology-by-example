/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderedCantorPairs.Cuts
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Clopen

/-!
# Open charts obtained by identifying one pair

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OrderedCantorPairs

universe u

namespace Extension

variable {X : Type u}

/-- Replace the two endpoints by the associated new point. -/
def patch (e : Edge X) : Set (Extension X) :=
  insert (tip e) (base '' ({e.left, e.right} : Set X)ᶜ)

open scoped Classical in
/-- Identify the endpoints, retaining every other old point. -/
def collapse (e : Edge X) (x : X) : Extension X :=
  if x ∈ ({e.left, e.right} : Set X) then tip e else base x

theorem collapse_range (e : Edge X) : range (collapse e) = patch e := by
  classical
  ext z
  constructor
  · rintro ⟨x, rfl⟩
    unfold collapse
    split_ifs with hx
    · exact Or.inl rfl
    exact Or.inr ⟨_, hx, rfl⟩
  rintro (rfl | ⟨x, hx, rfl⟩)
  · exact ⟨e.left, by simp [collapse]⟩
  exact ⟨x, ite_eq_right hx⟩

theorem tip_preimage_patch (e : Edge X) : tip ⁻¹' (patch e) = {e} := by
  ext a
  simp [patch]

theorem base_preimage_patch (e : Edge X) :
    base ⁻¹' (patch e) = ({e.left, e.right} : Set X)ᶜ := by
  ext x
  simp [patch]

variable [TopologicalSpace X] [T1Space X]

private theorem avoid (e : Edge X) (x : X) : ({e.left, e.right} : Set X)ᶜ ∈ 𝓝[≠] x := by
  refine mem_of_superset (inter_mem
    (nhdsWithin_compl_singleton_le x e.left self_mem_nhdsWithin)
    (nhdsWithin_compl_singleton_le x e.right self_mem_nhdsWithin)) ?_
  exact fun _ hy h ↦ h.elim hy.1 hy.2

theorem patch_open (e : Edge X) : IsOpen (patch e) := by
  rw [open_iff, base_preimage_patch]
  refine ⟨((finite_singleton _).insert _).isClosed.isOpen_compl, fun f hf ↦ ?_⟩
  obtain rfl : f = e := show f ∈ ({e} : Set (Edge X)) by rwa [← tip_preimage_patch]
  exact ⟨avoid _ _, avoid _ _⟩

theorem collapse_continuous (e : Edge X) : Continuous (collapse e) := by
  classical
  refine continuous_iff_continuousAt.mpr fun x ↦ continuousAt_iff_punctured_nhds.mpr ?_
  have h : Tendsto base (𝓝[≠] x) (𝓝 (collapse e x)) := by
    unfold collapse
    split_ifs with hx
    · rcases hx with rfl | rfl
      exacts [left_limit e, right_limit e]
    exact (embedding.continuous.tendsto _).mono_left nhdsWithin_le_nhds
  refine h.congr' (mem_of_superset (avoid e x) ?_)
  exact fun _ hx ↦ (ite_eq_right hx).symm

theorem patch_compact [CompactSpace X] (e : Edge X) : IsCompact (patch e) := by
  rw [← collapse_range]
  exact isCompact_range (collapse_continuous e)

variable [ZeroDimensionalSpace X]

/-- The patch is totally separated. The new point is the only point in
it that cannot be cut off as a base point away from both endpoints. -/
theorem patch_separated (e : Edge X) : TotallySeparatedSpace (patch e) := by
  have hf : (tip ⁻¹' patch e).Finite := by rw [tip_preimage_patch]; exact finite_singleton _
  have hx : ∀ x : X, base x ∈ patch e → x ∉ ends (patch e) := by
    intro x hm
    have hnot : x ∈ ({e.left, e.right} : Set X)ᶜ :=
      base_preimage_patch e ▸ (show x ∈ base ⁻¹' patch e from hm)
    simp only [ends, tip_preimage_patch, image_singleton]
    exact hnot
  apply totallySeparatedSpace_iff_exists_isClopen.mpr
  rintro ⟨a, ha⟩ ⟨b, hb⟩ hab
  have hne : a ≠ b := fun he ↦ hab (Subtype.ext he)
  rcases a with x | f
  · exact cut hf (hx x ha) ha ⟨b, hb⟩ hne
  rcases b with y | g
  · obtain ⟨U, hu, hy, hf⟩ := cut hf (hx y hb) hb ⟨tip f, ha⟩ hne.symm
    exact ⟨Uᶜ, hu.compl, hf, fun h ↦ h hy⟩
  have he : f = e := show f ∈ ({e} : Set (Edge X)) by rwa [← tip_preimage_patch]
  have hg : g = e := show g ∈ ({e} : Set (Edge X)) by rwa [← tip_preimage_patch]
  exact (hne (congrArg tip (he.trans hg.symm))).elim

end Extension

end TopologyByExample.OrderedCantorPairs
