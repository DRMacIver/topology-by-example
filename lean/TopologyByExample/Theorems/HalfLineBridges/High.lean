/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Contact
public import TopologyByExample.Theorems.ContactDimension
import all TopologyByExample.Theorems.EuclideanCharts

/-!
# Three neighbourhoods obstruct small dimension

A triple of distinct points whose neighbourhoods always meet
forces covering dimension at least two in a T1 space. The two
poles and any non-leaf supply such a triple.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

theorem triple_obstruction {Y : Type*} [TopologicalSpace Y] [T1Space Y] {a b c : Y}
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (h : ∀ U V W : Set Y, IsOpen U → IsOpen V → IsOpen W →
      a ∈ U → b ∈ V → c ∈ W → ∃ y, y ∈ U ∧ y ∈ V ∧ y ∈ W) :
    ¬DimAtMostOneSpace Y := by
  intro _
  let E (x y : Y) := ({x} : Set Y)ᶜ ∩ ({y} : Set Y)ᶜ
  have he (x y : Y) : IsOpen (E x y) :=
    isOpen_compl_singleton.inter isOpen_compl_singleton
  have hc (y : Y) : y ∈ E b c ∨ y ∈ E a c ∨ y ∈ E a b := by
    change (y ≠ b ∧ y ≠ c) ∨ (y ≠ a ∧ y ≠ c) ∨ (y ≠ a ∧ y ≠ b)
    grind
  obtain ⟨U, V, W, hu, hv, hw, hu', hv', hw', hc', hd⟩ :=
    MonotoneLight.shrink_three (he b c) (he a c) (he a b) hc
  have ha := (hc' a).resolve_right
    (fun hg ↦ hg.elim (fun t ↦ (hv' t).1 rfl) (fun t ↦ (hw' t).1 rfl))
  have hb := ((hc' b).resolve_left (fun t ↦ (hu' t).1 rfl)).resolve_right
    (fun t ↦ (hw' t).2 rfl)
  have hc'' := ((hc' c).resolve_left (fun t ↦ (hu' t).2 rfl)).resolve_left
    (fun t ↦ (hv' t).2 rfl)
  obtain ⟨y, hy, hy', hy''⟩ := h U V W hu hv hw ha hb hc''
  exact hd y hy hy' hy''

variable {X : Type} (T : Layout X) [Countable T.leaf]

theorem t1 : T1Space (Space T) := by
  have := (LocalModels.real_fixed (line_charts T)).variable.local_metric_space
  have := LocallyMetrizableSpace.locally_hausdorff (X := Space T)
  exact LocallyHausdorffSpace.t1

theorem not_dim_one [TopologicalSpace X] [T1Space X] (h : Realizes T) {x : X}
    (hx : x ∉ T.leaf) : ¬DimAtMostOneSpace (Space T) := by
  have := t1 T
  exact triple_obstruction (Bands.separate T) (Bands.p_ne T x) (Bands.q_ne T x)
    (fun _ _ _ hu hv hw ha hb hc ↦ Bands.triple T h hx (hu.mem_nhds ha) hv hb hw hc)

end TopologyByExample.HalfLineBridges
