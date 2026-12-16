/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottPairs
public import TopologyByExample.Theorems.K3Pairs
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Cardinals.Inequalities
import TopologyByExample.Theorems.DowkerTransfers
import TopologyByExample.Theorems.Disconnectedness
import all TopologyByExample.Theorems.RadialMore

/-!
# Pseudoradiality of Sierpiński powers and large Cantor cubes

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample

open RadialMore

/-- In a weak Hausdorff space an embedded copy of βℕ is closed. -/
theorem not_pseudo_of_beta {X : Type*} [TopologicalSpace X] [WeakHausdorffSpace X]
    [h : ContainsBetaNat X] : ¬Pseudo X := by
  intro hp
  obtain ⟨f, hf⟩ := h.out
  have := Pseudo.of_closedEmbedding (show IsClosedEmbedding f from
    ⟨hf, WeakHausdorffSpace.isClosed_range hf.continuous⟩)
  have := StoneCechNaturals.extremallyDisconnected
  have := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := Ultrafilter ℕ)
  have := countableSetsClosed_of_pseudo (X := Ultrafilter ℕ)
  have := anticompact_of_countableSetsClosed (X := Ultrafilter ℕ)
  have : Infinite (Ultrafilter ℕ) := Infinite.of_injective pure Ultrafilter.pure_injective
  exact infinite_univ (AnticompactSpace.finite_of_isCompact (univ : Set (Ultrafilter ℕ))
    isCompact_univ)

/-- A chain closed family containing every finite part of x contains x. -/
private theorem finite_parts {I : Type*} {A : Set (I → Prop)} (ha : ChainClosed A)
    (x : I → Prop) (hfin : ∀ F : Finset I, (fun i ↦ i ∈ F ∧ x i) ∈ A) : x ∈ A := by
  classical
  let : LinearOrder I := linearOrderOfSTO WellOrderingRel
  let : WellFoundedLT I := IsWellOrder.wf (r := WellOrderingRel)
  let P (s : Set I) := ∀ F : Finset I, (fun i ↦ (i ∈ s ∨ i ∈ F) ∧ x i) ∈ A
  have step (s : Set I) (ih : ∀ i ∈ s, P (Iio i)) : P s := by
    intro F
    rcases s.eq_empty_or_nonempty with rfl | hs
    · simpa using hfin F
    have := hs.to_subtype
    let g (j : s) := fun i ↦ (i < j.val ∨ i ∈ insert j.val F) ∧ x i
    refine ha.mem (f := g) (fun j ↦ ih j.val j.property (insert j.val F)) ?_
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_nhds_Prop.mpr fun hi ↦ ?_
    rcases hi with ⟨hi | hi, hx⟩
    · filter_upwards [eventually_ge_atTop (⟨i, hi⟩ : s)] with j hj
      exact ⟨(show i ≤ j.val from hj).lt_or_eq.imp_right
        (fun he ↦ Finset.mem_insert.mpr (.inl he)), hx⟩
    · exact Eventually.of_forall fun _ ↦ ⟨.inr (Finset.mem_insert_of_mem hi), hx⟩
  have all (i : I) : P (Iio i) :=
    wellFounded_lt.induction i (fun j ih ↦ step _ fun k hk ↦ ih k hk)
  simpa using step univ (fun i _ ↦ all i) ∅

/-- Every power of the Sierpiński space is pseudoradial. -/
theorem pseudo_sierpinski_power (I : Type*) : Pseudo (I → Prop) := by
  classical
  refine ⟨fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ finite_parts ha x fun F ↦ ?_⟩
  let U := ⋂ i ∈ (↑F : Set I), {z : I → Prop | x i → z i}
  have ho : IsOpen U := by
    refine F.finite_toSet.isOpen_biInter fun i _ ↦ ?_
    by_cases hi : x i
    · simpa [hi] using (continuous_Prop.mp (continuous_apply i : Continuous fun z : I → Prop ↦ z i))
    · simp [hi]
  obtain ⟨y, hy, hya⟩ := mem_closure_iff.mp hx U ho (mem_iInter₂.mpr fun _ _ ↦ id)
  refine ha.mem (f := fun _ : ℕ ↦ y) (fun _ ↦ hya) ?_
  refine tendsto_pi_nhds.mpr fun i ↦ tendsto_nhds_Prop.mpr fun hi ↦ ?_
  exact Eventually.of_forall fun _ ↦ mem_iInter₂.mp hy i hi.1 hi.2

/-- The power indexed by subsets of the naturals is pseudoradial. -/
theorem SierpinskiPower.pseudoradial : Pseudo SierpinskiPower.Space :=
  pseudo_sierpinski_power _

namespace LargeCantorCube

/-- A Cantor cube on the double power set of the real line. -/
abbrev Space := Set (Set ℝ) → Bool

/-- The identity witnesses dyadicity. -/
theorem dyadic : DyadicSpace Space :=
  ⟨⟨inferInstance, inferInstance, Or.inr ⟨Set (Set ℝ), id, continuous_id, Function.surjective_id⟩⟩⟩

/-- The cardinality exceeds the double power of the continuum. -/
theorem size : #Space = 2 ^ ((2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ 𝔠)) := by
  rw [Space, mk_arrow, lift_id, lift_id, mk_bool, mk_set, mk_set, mk_real]

/-- Pospíšil's bound rules out any dense subset of size at most continuum. -/
theorem large_density : ¬Cardinals.density Space ≤ 𝔠 := by
  intro h
  have hle := (Cardinals.mk_le_card Space).trans (Cardinals.card_le_two_pow_two_pow_density Space)
  rw [size] at hle
  exact (cantor _).not_ge (hle.trans
    (power_le_power_left two_ne_zero (power_le_power_left two_ne_zero h)))

end LargeCantorCube

end TopologyByExample
