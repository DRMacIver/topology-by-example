/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinUniform
public import TopologyByExample.Spaces.LeptinNetwork

/-!
# How many columns determine a continuous map

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open Cardinals

variable {I J X Z : Type} [TopologicalSpace X] [TopologicalSpace Z] {κ : Cardinal.{0}}

/-- A bound on the weight of a Urysohn target bounds the number of
columns involved in a continuous map on a Lindelöf product. -/
theorem columns [T25Space Z] [LindelofSpace (X × Power I J)]
    (hk : ℵ₀ ≤ κ) (hz : Cardinals.weight Z ≤ κ)
    {f : X × Power I J → Z} (hf : Continuous f) :
    ∃ A : Set I, #A ≤ κ ∧ ∀ (m : X) x y, Match A x y → f (m, x) = f (m, y) := by
  obtain ⟨B, hb, hc⟩ := (weight_le_iff hk).mp hz
  let P := {p ∈ B ×ˢ B | Disjoint (closure p.1) (closure p.2)}
  have hP : #P ≤ κ := by
    refine (mk_le_mk_of_subset (show P ⊆ B ×ˢ B from sep_subset _ _)).trans ?_
    rw [mk_setProd]
    exact mul_le_of_le hk hc hc
  choose A ha hg using fun p : P ↦ avoids hf p.property.2
  refine ⟨⋃ p, A p, (mk_iUnion_le _).trans
    (mul_le_of_le hk hP (ciSup_le' (fun p ↦ (ha p).le_aleph0.trans hk))), fun m x y he ↦ ?_⟩
  by_contra hn
  obtain ⟨U, hu, hou, V, hv, hov, hd⟩ := exists_open_nhds_disjoint_closure hn
  obtain ⟨b, hB, hxb, hbs⟩ := hb.exists_subset_of_mem_open hu hou
  obtain ⟨c, hC, hxc, hcs⟩ := hb.exists_subset_of_mem_open hv hov
  let p : P := ⟨(b, c), ⟨hB, hC⟩, hd.mono (closure_mono hbs) (closure_mono hcs)⟩
  exact hg p m x y (he.mono (subset_iUnion A p)) ⟨hxb, hxc⟩

/-- A continuous retraction in the array variable. -/
def retract (A : Set I) (x : Power I J) : onColumns J A :=
  ⟨fun j ↦ trim A (x j), fun _ ↦ inter_subset_right⟩

theorem continuous_retract (A : Set I) :
    Continuous (retract (J := J) A) :=
  (continuous_pi fun j ↦ (continuous_trim A).comp (continuous_apply j)).subtype_mk _

theorem match_retract (A : Set I) (x : Power I J) : Match A x (retract A x).val :=
  fun _ ↦ (trim_agree _).symm

theorem retract_fix (A : Set I) (x : onColumns J A) : retract A x.val = x := by
  exact Subtype.ext (funext fun j ↦ RankedP.Row.ext (inter_eq_self_of_subset_left (x.property j)))

end TopologyByExample.Leptin
