/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.CantorBendixsonRank
import all TopologyByExample.Theorems.CantorBendixsonRank
import TopologyByExample.Cardinals.SpacesAdvanced

/-!
# Local bases modulo finite sets

A neighbourhood can be refined up to a finite error. In a Hausdorff
space this still detects the character of the subspace of nonisolated
points. After passing to interiors, the members separate x from every
other nonisolated point. Thus finite intersections can remove all the
remaining exceptions in the derivative.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open Cardinals

universe u

variable {X : Type u} [TopologicalSpace X] {x : X} {B : Set (Set X)} {κ : Cardinal.{u}}

/-- A family of neighbourhoods refining every neighbourhood modulo a
finite set. -/
def BaseModFinite (x : X) (B : Set (Set X)) : Prop :=
  (∀ V ∈ B, V ∈ 𝓝 x) ∧ ∀ U ∈ 𝓝 x, ∃ V ∈ B, (V \ U).Finite

/-- A cardinal bound on local bases modulo finite sets. -/
def HasBaseModFinite (x : X) (κ : Cardinal.{u}) : Prop :=
  ∃ B : Set (Set X), BaseModFinite x B ∧ #B ≤ κ

/-- The singletons suffice at isolated points. -/
theorem baseModFinite_of_isolated (h : IsOpen {x}) (hk : ℵ₀ ≤ κ) :
    HasBaseModFinite x κ :=
  ⟨{{x}}, ⟨fun _ hv ↦ (mem_singleton_iff.mp hv).symm ▸ h.mem_nhds rfl,
    fun _ _ ↦ ⟨_, mem_singleton _, (finite_singleton x).sdiff⟩⟩,
    (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans hk⟩

variable [T2Space X]

/-- The interiors of the given family separate nonisolated points. -/
theorem BaseModFinite.excludes (h : BaseModFinite x B) {y : X}
    (hy : y ∈ cbDerivedSet univ) (hn : y ≠ x) : ∃ V : B, y ∉ interior V.val := by
  obtain ⟨U, W, hu, hw, hyu, hxw, hd⟩ := t2_separation hn
  obtain ⟨V, hv, hf⟩ := h.2 W (hw.mem_nhds hxw)
  refine ⟨⟨V, hv⟩, fun hm ↦ ?_⟩
  have hi := isOpen_singleton_of_finite_mem_nhds y
    (inter_mem (hu.mem_nhds hyu) (mem_interior_iff_mem_nhds.mp hm))
    (hf.subset fun _ hz ↦ ⟨hz.2, disjoint_left.mp hd hz.1⟩)
  exact not_mem_cbDerivedSet_univ_iff_isOpen_singleton.mpr hi hy

/-- On the derivative, one obtains an actual base of at most the
same infinite cardinality. -/
theorem HasBaseModFinite.derived {y : cbDerivedSet (univ : Set X)}
    (h : HasBaseModFinite y.val κ) (hk : ℵ₀ ≤ κ) :
    localCharacter _ y ≤ κ := by
  classical
  obtain ⟨B, hb, hc⟩ := h
  let D := cbDerivedSet (univ : Set X)
  let V (F : Finset B) : Set D := Subtype.val ⁻¹' ⋂ b ∈ F, interior b.val
  refine (localCharacter_le_of_basis (B := range V) ?_ ?_).trans (mk_range_le.trans
    ((mk_finset_le_max_aleph0 B).trans (max_le hk hc)))
  · rintro _ ⟨F, rfl⟩
    exact ⟨(isOpen_biInter_finset (fun _ _ ↦ isOpen_interior)).preimage continuous_subtypeVal,
      mem_iInter₂.mpr fun b _ ↦ mem_interior_iff_mem_nhds.mpr (hb.1 _ b.property)⟩
  intro U ho hy
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨b, hm, hf⟩ := hb.2 W (hw.mem_nhds hy)
  let C := (Subtype.val : D → X) ⁻¹' (b \ W)
  have hC : C.Finite := hf.preimage Subtype.val_injective.injOn
  have : Nonempty B := ⟨⟨b, hm⟩⟩
  choose! t ht using fun z (hz : z ∈ C) ↦
    hb.excludes z.property (show z.val ≠ y.val from fun h ↦ hz.2 (h.symm ▸ hy))
  let F : Finset B := insert ⟨b, hm⟩ (hC.toFinset.image t)
  refine ⟨V F, mem_range_self _, fun z hz ↦ by_contra fun hn ↦ ?_⟩
  have he : z ∈ C := ⟨interior_subset (mem_iInter₂.mp hz ⟨b, hm⟩
    (Finset.mem_insert_self _ _)), hn⟩
  exact ht _ he (mem_iInter₂.mp hz _ (Finset.mem_insert_of_mem
    (Finset.mem_image_of_mem t (hC.mem_toFinset.mpr he))))

/-- A global bound for bases modulo finite sets bounds the character of
the first derivative, without any compactness assumption. -/
theorem character_derived_le (hk : ℵ₀ ≤ κ) (h : ∀ x : X, HasBaseModFinite x κ) :
    character ↥(cbDerivedSet (univ : Set X)) ≤ κ :=
  (character_le_iff hk).mpr fun y ↦ by
    obtain ⟨B, hb, hc, he⟩ := exists_nhds_basis_mk_eq_localCharacter y
    exact ⟨B, hb, hc, he.trans_le ((h y.val).derived hk)⟩

end TopologyByExample.Alpha
