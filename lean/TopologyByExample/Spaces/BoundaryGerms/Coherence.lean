/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.Supports

/-!
# The patches are closed and agree near common points

Away from a patch centre the first differing bit is locally
constant. Thus near the point in question we have either the
empty set or a patch of strictly smaller rank.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Assignment

open PiNat

variable (D : Assignment)

theorem shell {x z : Bits} (h : x ≠ z) :
    ∀ᶠ y in 𝓝 x, y ≠ z ∧ firstDiff y z = firstDiff x z := by
  let n := firstDiff x z
  filter_upwards [(isOpen_cylinder (fun _ ↦ Bool) x (n + 1)).mem_nhds
    (self_mem_cylinder _ _)] with y hy
  have e := mem_cylinder_iff.mp hy
  have hn : y n ≠ z n :=
    fun he ↦ apply_firstDiff_ne h ((e n (Nat.lt_succ_self n)).symm.trans he)
  have yz : y ≠ z := fun he ↦ hn (congrFun he n)
  refine ⟨yz, le_antisymm (le_of_not_gt fun hlt ↦ hn (apply_eq_of_lt_firstDiff hlt)) ?_⟩
  exact (mem_cylinder_iff_le_firstDiff yz n).mp (mem_cylinder_iff.mpr fun i hi ↦
    (e i (Nat.lt_succ_of_lt hi)).trans (apply_eq_of_lt_firstDiff hi))

private theorem local_branch {x z : Bits} (h : z ≠ x) :
    D.patch x =ᶠ[𝓝 z] D.branch x (firstDiff z x) := by
  filter_upwards [shell h] with y hy
  exact (D.mem x y).trans (by rw [ite_eq_right hy.1, hy.2])

private theorem local_patch (x z : Bits) :
    (z ∈ D.patch x ∧ D.patch x =ᶠ[𝓝 z] D.patch z) ∨
    (z ∉ D.patch x ∧ D.patch x =ᶠ[𝓝 z] (∅ : Set Bits)) := by
  induction x using D.wf.induction
  rename_i x ih
  by_cases h : z = x
  · subst z
    exact .inl ⟨D.own x, Eventually.of_forall fun _ ↦ Iff.rfl⟩
  have he := D.local_branch h
  by_cases hp : ∃ y, D.candidate x (firstDiff z x) y
  · obtain ⟨y, hy, hb⟩ := D.pick hp
    rw [hb] at he
    have hz : z ∈ D.patch x ↔ z ∈ D.patch y := he.self_of_nhds
    rcases ih y hy.1 with ⟨hm, ht⟩ | ⟨hm, ht⟩
    · exact .inl ⟨hz.mpr hm, he.trans ht⟩
    exact .inr ⟨mt hz.mp hm, he.trans ht⟩
  rw [D.empty hp] at he
  exact .inr ⟨fun hm ↦ (he.self_of_nhds).mp hm, he⟩

theorem closed (x : Bits) : IsClosed (D.patch x) := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff_mem_nhds.mpr
  intro z hz
  rcases D.local_patch x z with ⟨hm, -⟩ | ⟨-, he⟩
  · exact (hz hm).elim
  exact he.mono fun _ h hm ↦ h.mp hm

theorem agree {x y z : Bits} (hx : z ∈ D.patch x) (hy : z ∈ D.patch y) :
    D.patch x =ᶠ[𝓝 z] D.patch y := by
  have h {w : Bits} (hw : z ∈ D.patch w) : D.patch w =ᶠ[𝓝 z] D.patch z :=
    ((D.local_patch w z).resolve_right fun he ↦ he.1 hw).2
  exact (h hx).trans (h hy).symm

theorem relative_open (x y : Bits) : IsOpen (Subtype.val ⁻¹' D.patch y : Set (D.patch x)) := by
  apply isOpen_iff_mem_nhds.mpr
  intro z hz
  have he := D.agree z.property hz
  have hl := (continuous_subtypeVal.tendsto z).eventually he
  exact hl.mono fun p h ↦ h.mp p.property

end Assignment

end TopologyByExample.BoundaryGerms
