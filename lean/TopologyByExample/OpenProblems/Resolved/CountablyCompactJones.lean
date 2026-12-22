/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.FranklinRajagopalanPlank
import TopologyByExample.Spaces.SeqCompactTychonoffCorkscrew
import TopologyByExample.Spaces.VaughanSpace
import TopologyByExample.Theorems.DoubleJonesConnected

/-!
# Countably compact levels in the double Jones construction

For a continuous real function on the corkscrew, record the values at all levels
simultaneously. This gives a map of the level space into a countable product of lines.
The images of the two gluing sets are compact. When those sets have no disjoint
neighbourhoods, their images meet, forcing equality of the values at the ideal ends.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CountablyCompactJones

open FrontierMined DoubleJones

variable {Y : Type} [TopologicalSpace Y]

private theorem bad_pair (h : ¬ NormalSpace Y) : ∃ d : Data Y, ¬ SeparatedNhds d.H d.K := by
  by_contra! hs
  exact h ⟨fun s t h₁ h₂ hd ↦ hs ⟨s, t, h₁, h₂, hd⟩⟩

private theorem coincidence [CountablyCompactSpace Y] {d : Data Y}
    (h : ¬ SeparatedNhds d.H d.K) (F : Y → ℤ → ℝ) (hc : Continuous F) :
    ∃ u ∈ d.H, ∃ v ∈ d.K, F u = F v := by
  have closed (A : Set Y) (ha : IsClosed A) : IsClosed (F '' A) :=
    (ha.isCountablyCompact.image hc).isSeqCompact.isCompact.isClosed
  by_cases hd : Disjoint (F '' d.H) (F '' d.K)
  · obtain ⟨U, V, hu, hv, hu', hv', huv⟩ :=
      normal_separation (closed _ d.closedH) (closed _ d.closedK) hd
    exact (h ⟨_, _, hu.preimage hc, hv.preimage hc, fun u uh ↦ hu' (mem_image_of_mem _ uh),
      fun v vk ↦ hv' (mem_image_of_mem _ vk), huv.preimage F⟩).elim
  obtain ⟨_, ⟨u, hu, rfl⟩, v, hv, e⟩ := not_disjoint_iff.mp hd
  exact ⟨u, hu, v, hv, e.symm⟩

private theorem failure [CountablyCompactSpace Y] {d : Data Y}
    (h : ¬ SeparatedNhds d.H d.K) : ¬ CompletelyRegularSpace (Space d) := by
  intro ht
  obtain ⟨f, hf, hf₀, hf₁⟩ := ht.completely_regular .pos {.neg} d.isClosed_singleton_neg
    (by simp)
  let F (y : Y) (n : ℤ) : ℝ := f (d.chart n y)
  have hc : Continuous F := continuous_pi fun n ↦
    continuous_subtypeVal.comp (hf.comp (d.continuous_chart n))
  obtain ⟨u, hu, v, hv, e⟩ := coincidence h F hc
  have step (n : ℤ) : F u n = F u (n + 1) := by
    by_cases he : n % 2 = 0
    · exact congrArg (fun z ↦ (f z : ℝ)) (d.chart_add_one_of_even he hu)
    · rw [e]
      exact congrArg (fun z ↦ (f z : ℝ)) (d.chart_add_one_of_odd he hv)
  have eq (n : ℤ) : F u n = F u 0 := by
    induction n using Int.induction_on with
    | zero => rfl
    | succ i ih => exact (step _).symm.trans ih
    | pred i ih => rw [step, sub_add_cancel]; exact ih
  have same (n : ℤ) : f (d.chart n u) = f (d.chart 0 u) := Subtype.ext (eq n)
  have lo := (hf.tendsto _).comp (d.tendsto_neg fun _ ↦ u)
  have hi := (hf.tendsto _).comp (d.tendsto_pos fun _ ↦ u)
  have fix : (f ∘ fun n ↦ d.chart n u) = fun _ ↦ f (d.chart 0 u) := funext same
  rw [fix, hf₁ rfl] at lo
  rw [fix, hf₀] at hi
  exact one_ne_zero ((tendsto_nhds_unique lo tendsto_const_nhds).trans
    (tendsto_nhds_unique tendsto_const_nhds hi))

private theorem separable [SeparableSpace Y] (d : Data Y) : SeparableSpace (Space d) := by
  have cover : univ = ({Space.neg, Space.pos} : Set (Space d)) ∪ ⋃ n, range (d.chart n) := by
    symm
    apply eq_univ_of_forall
    intro z
    obtain ⟨a, rfl⟩ := d.surjective_quotient z
    cases a with
    | neg => exact Or.inl (Or.inl rfl)
    | pos => exact Or.inl (Or.inr rfl)
    | layer n y => exact Or.inr (mem_iUnion.mpr ⟨n, mem_range_self y⟩)
  apply isSeparable_univ_iff.mp
  rw [cover]
  exact ((finite_singleton _).insert _).isSeparable.union
    (IsSeparable.iUnion fun n ↦ isSeparable_range (d.continuous_chart n))

/-- TBE-OP-11688. Use the Franklin–Rajagopalan plank as level space. -/
public theorem op11688 : GeneralObstructionRowMUA11688 := by
  have := FranklinRajagopalan.seqCompactSpace_prod_onePoint
  have := FranklinRajagopalan.separableSpace_prod_onePoint
  obtain ⟨d, h⟩ := bad_pair FranklinRajagopalan.not_normalSpace_prod_onePoint
  exact ⟨Space d, inferInstance, inferInstance, failure h, separable d, inferInstance⟩

/-- TBE-OP-11701. Vaughan's space gives first countable levels. -/
public theorem op11701 : GeneralObstructionRowMUA11701 := by
  obtain ⟨d, h⟩ := bad_pair VaughanSpace.not_normalSpace
  exact ⟨Space d, inferInstance, inferInstance, failure h, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.CountablyCompactJones
