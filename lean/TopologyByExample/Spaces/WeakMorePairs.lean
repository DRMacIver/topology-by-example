/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakMoreSlots
public import Mathlib.Order.Filter.Cofinite

/-!
# One and two changes in the punctured mixed weak power

A cofinite family of two changes tends to its fixed change. In the
ambient space the single changes themselves converge to the centre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

variable {I G : Type} [One G] {L : Set I}

/-- Delete the centre, without changing the topology elsewhere. -/
abbrev Puncture (G : Type) [One G] (L : Set I) :=
  {x : Mixed G L // x ≠ centre G L}

theorem flipped_ne_centre {S : Set I} (hf : S.Finite) (hne : S.Nonempty) :
    flipped G L hf ≠ centre G L := by
  obtain ⟨i, hi⟩ := hne
  intro h
  have hm := (flipped_moved (G := G) (L := L) hf).mpr hi
  rw [h] at hm
  exact centre_not_moved hm

variable (G L) in
/-- A single change. -/
def singleChange (i : I) : Puncture G L :=
  ⟨flipped G L (finite_singleton i), flipped_ne_centre _ (singleton_nonempty _)⟩

variable (G L) in
/-- A pair of changes, allowing a repeated coordinate. -/
def doubleChange (i j : I) : Puncture G L :=
  ⟨flipped G L ((finite_singleton j).insert i), flipped_ne_centre _ (insert_nonempty _ _)⟩

theorem doubleChange_comm (i j : I) : doubleChange G L i j = doubleChange G L j i := by
  have he (s t : Set I) (hs : s.Finite) (ht : t.Finite) (hst : s = t) :
      flipped G L hs = flipped G L ht := by
    subst t
    rfl
  exact Subtype.ext (he _ _ ((finite_singleton j).insert i) ((finite_singleton i).insert j)
    (pair_comm i j))

variable [TopologicalSpace G]

theorem singleChange_limit :
    Tendsto (fun i ↦ (singleChange G L i).val) cofinite (𝓝 (centre G L)) := by
  apply tendsto_of_eventually_equal
  intro i
  filter_upwards [eventually_cofinite_ne i] with j hj
  exact flipped_out (finite_singleton j) (show i ∉ ({j} : Set I) from hj.symm)

theorem doubleChange_limit (i : I) :
    Tendsto (doubleChange G L i) cofinite (𝓝 (singleChange G L i)) := by
  rw [nhds_subtype_eq_comap, tendsto_comap_iff]
  apply tendsto_of_eventually_equal
  intro k
  filter_upwards [eventually_cofinite_ne k] with j hj
  change (flipped G L ((finite_singleton j).insert i)).val k =
    (flipped G L (finite_singleton i)).val k
  by_cases hk : k = i
  · subst k
    rw [flipped_in _ (mem_insert _ _), flipped_in _ (mem_singleton _)]
  rw [flipped_out _ (by simp [hk, hj.symm]), flipped_out _ hk]

end TopologyByExample.WeakProduct.Switch
