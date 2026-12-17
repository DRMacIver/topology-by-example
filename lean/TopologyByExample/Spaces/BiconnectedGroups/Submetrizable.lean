/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.BiconnectedGroups.Example
public import TopologyByExample.Theorems.Submetrizable
import Mathlib.Tactic.TypeStar

/-!
# A coarser metrizable topology on the biconnected group

The trace in one coordinate gives a countable fibre. Countably many coordinates
distinguish one point of this fibre from every other point. Translation then
shows that these coordinates together with the first one separate all pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.BiconnectedGroups

/-- A subgroup of a product of metrizable spaces is submetrizable if some
coordinate projection has a nonempty countable fibre. -/
theorem submetrizable_of_fibre {I X : Type*} [AddGroup X] [TopologicalSpace X]
    [MetrizableSpace X] (G : AddSubgroup (I → X)) (i : I) (z : G) (d : ℕ → I → X)
    (hd : ∀ x ∈ G, x i = z.val i → x ∈ range d) : SubmetrizableSpace G := by
  classical
  have h (n : ℕ) : ∃ j, d n j = z.val j → d n = z.val := by
    by_cases he : d n = z.val
    · exact ⟨i, fun _ ↦ he⟩
    obtain ⟨j, hj⟩ := Function.ne_iff.mp he
    exact ⟨j, fun hj' ↦ (hj hj').elim⟩
  choose j hj using h
  let u (x : G) : X × (ℕ → X) := (x.val i, fun n ↦ x.val (j n))
  have hc : Continuous u :=
    ((continuous_apply _).comp continuous_subtypeVal).prodMk
      (continuous_pi fun _ ↦ (continuous_apply _).comp continuous_subtypeVal)
  have hu : Injective u := by
    intro x y he
    obtain ⟨hi, hj'⟩ := Prod.mk.inj he
    let w := z.val + (x.val - y.val)
    have hw : w ∈ G := G.add_mem z.prop (G.sub_mem x.prop y.prop)
    have hw' (k : I) (hk : x.val k = y.val k) : w k = z.val k := by simp [w, hk]
    obtain ⟨n, hn⟩ := hd w hw (hw' i hi)
    have heq : w = z.val := hn.symm.trans (hj n (by rw [hn]; exact hw' _ (congrFun hj' n)))
    have hxy : x.val - y.val = 0 := add_left_cancel (heq.trans (add_zero z.val).symm)
    exact Subtype.ext (sub_eq_zero.mp hxy)
  refine ⟨⟨induced u inferInstance, hc.le_induced, ?_⟩⟩
  exact @IsEmbedding.metrizableSpace G _ (induced u inferInstance) _ _ u
    (@IsEmbedding.mk G _ (induced u inferInstance) _ u (IsInducing.induced u) hu)

/-- The subgroup of the product of planes admits a coarser metrizable topology. -/
theorem submetrizable_example : SubmetrizableSpace Example := by
  obtain ⟨d, m, ht, hw, hs⟩ := trace_example
  obtain ⟨i⟩ : Nonempty Coordinate :=
    mk_ne_zero_iff.mp (cardinal_coordinate.symm ▸ continuum_pos.ne')
  obtain ⟨n, -, hn, -⟩ := hw i ∅ (by simp) (by simp) _ isOpen_univ
    ⟨_, mem_univ _, parabola_param 0⟩ _ isOpen_univ univ_nonempty
  obtain ⟨_, hi⟩ := ht i
  refine submetrizable_of_fibre exampleGroup.toAddSubgroup i ⟨d n, hs (mem_range_self n)⟩ d ?_
  intro x hx he
  obtain ⟨k, hk, -⟩ := hi x hx (he.symm ▸ hn)
  exact ⟨k, hk⟩

instance : SubmetrizableSpace Example := submetrizable_example

end TopologyByExample.BiconnectedGroups
