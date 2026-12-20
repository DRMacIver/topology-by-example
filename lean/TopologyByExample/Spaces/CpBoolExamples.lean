/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Theorems.CpBoolCover
public import TopologyByExample.Theorems.CpBoolCriterion
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Theorems.CompactHausdorffCore
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Piecewise

/-!
# Two Boolean pointwise function spaces

Boolean functions on the Cantor set give a countable space which fails
both the compact and sequential tests for closedness. Boolean functions on
the discrete reals give a Cantor cube which is compact and lacks countable
tightness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

open PointwiseFunctionSpace

namespace CpBoolCantor

/-- Boolean functions on the Cantor set with pointwise convergence. -/
abbrev Space := PointwiseFunctionSpace (ℕ → Bool) Bool

private theorem clopen_singleton (b : Bool) : IsClopen ({b} : Set Bool) :=
  ⟨isClosed_singleton, isOpen_discrete _⟩

/-- The clopen fibre over true determines the function. -/
theorem countable : Countable Space := by
  have : Countable (Clopens (ℕ → Bool)) := Clopens.countable_iff_secondCountable.mpr inferInstance
  let p (f : Space) : Clopens (ℕ → Bool) :=
    ⟨f.toFun ⁻¹' {true}, (clopen_singleton true).preimage f.toContinuousMap.continuous⟩
  refine Function.Injective.countable (f := p) fun f g he ↦ isEmbedding_toFun.injective ?_
  funext x
  have h : f.toFun x = true ↔ g.toFun x = true :=
    show x ∈ p f ↔ x ∈ p g by rw [he]
  exact Bool.eq_iff_iff.mpr h

/-- Every Boolean function is the limit of an injective sequence of
other functions obtained by changing it on disjoint cylinders. -/
theorem exists_convergent_sequence (f : Space) :
    ∃ u : ℕ → Space, Function.Injective u ∧ (∀ n, u n ≠ f) ∧ Tendsto u atTop (𝓝 f) := by
  classical
  let D (n : ℕ) := {x : ℕ → Bool | x n = true} ∩
    ⋂ i ∈ Finset.range n, {x : ℕ → Bool | x i = false}
  have hd (n : ℕ) : IsClopen (D n) :=
    ((clopen_singleton true).preimage (continuous_apply n)).inter
      (isClopen_biInter_finset fun i _ ↦ (clopen_singleton false).preimage (continuous_apply i))
  have hne (n : ℕ) : (D n).Nonempty := by
    refine ⟨fun i ↦ decide (i = n), by simp, mem_iInter₂.mpr fun i hi ↦ ?_⟩
    exact decide_eq_false (ne_of_lt (Finset.mem_range.mp hi))
  have huniq {x : ℕ → Bool} {i j : ℕ} (hi : x ∈ D i) (hj : x ∈ D j) : i = j := by
    have aux {m n : ℕ} (hm : x ∈ D m) (hn : x ∈ D n) : ¬m < n := by
      intro h
      have hz : x m = false := mem_iInter₂.mp hn.2 m (Finset.mem_range.mpr h)
      exact Bool.false_ne_true (hz.symm.trans hm.1)
    exact le_antisymm (le_of_not_gt (aux hj hi)) (le_of_not_gt (aux hi hj))
  let v (n : ℕ) (x : ℕ → Bool) := if x ∈ D n then !(f.toFun x) else f.toFun x
  have hv (n : ℕ) : Continuous (v n) :=
    continuous_if (fun x hx ↦ by simp [(hd n).frontier_eq] at hx)
      ((continuous_of_discreteTopology (f := Bool.not)).comp
        f.toContinuousMap.continuous).continuousOn f.toContinuousMap.continuous.continuousOn
  let u (n : ℕ) : Space := ⟨⟨v n, hv n⟩⟩
  have hdiff (n : ℕ) (x : ℕ → Bool) : (u n).toFun x ≠ f.toFun x ↔ x ∈ D n := by
    change v n x ≠ f.toFun x ↔ _
    cases he : f.toFun x <;> simp [v, he]
  refine ⟨u, fun i j hij ↦ ?_, fun n he ↦ ?_, isEmbedding_toFun.tendsto_nhds_iff.mpr
    (tendsto_pi_nhds.mpr fun x ↦ ?_)⟩
  · obtain ⟨x, hx⟩ := hne i
    exact huniq hx ((hdiff j x).mp (hij ▸ (hdiff i x).mpr hx))
  · obtain ⟨x, hx⟩ := hne n
    exact (hdiff n x).mpr hx (congrArg (fun g : Space ↦ g.toFun x) he)
  · refine tendsto_const_nhds.congr' ?_
    by_cases hex : ∃ i, x ∈ D i
    · obtain ⟨i, hi⟩ := hex
      exact (eventually_gt_atTop i).mono fun n hn ↦ Eq.symm <|
        by_contra fun h ↦ hn.ne (huniq hi ((hdiff n x).mp h))
    exact Eventually.of_forall fun n ↦ Eq.symm <|
      by_contra fun h ↦ hex ⟨n, (hdiff n x).mp h⟩

/-- There are nontrivial convergent sequences of Boolean functions. -/
theorem hasNontrivialConvergentSequence : HasNontrivialConvergentSequence Space := by
  let f : Space := ⟨ContinuousMap.const _ false⟩
  obtain ⟨u, hu, -, ht⟩ := exists_convergent_sequence f
  exact ⟨u, f, hu, ht⟩

/-- No function is isolated. -/
theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint Space := by
  rintro ⟨f, hf⟩
  obtain ⟨u, -, hu, ht⟩ := exists_convergent_sequence f
  obtain ⟨n, hn⟩ := (ht.eventually (hf.mem_nhds (mem_singleton f))).exists
  exact hu n hn

/-- The Cantor domain itself gives the compact obstruction. -/
theorem not_compactlyGenerated : ¬ CompactlyGeneratedSpace Space := by
  intro h
  have := scattered_compact_of_totallySeparated h isCompact_univ
  have : CompactSpace (univ : Set (ℕ → Bool)) := isCompact_iff_compactSpace.mp isCompact_univ
  have hs : ScatteredSpace (ℕ → Bool) :=
    ScatteredSpace.of_continuous_surjective
      (continuous_subtypeVal (p := fun x : ℕ → Bool ↦ x ∈ univ)) fun x ↦ ⟨⟨x, trivial⟩, rfl⟩
  exact Bool.false_ne_true ((scatteredSpace_pi_nat_iff.mp hs).allEq false true)

/-- The function space is Hausdorff, so the compact subspace test also fails. -/
theorem not_compactlyCoherent : ¬ CompactlyCoherentSpace Space := by
  have : T2Space Space := PointwiseFunctionSpace.t2Space inferInstance
  exact fun _ ↦ not_compactlyGenerated inferInstance

/-- Sequentiality would imply compact generation. -/
theorem not_sequential : ¬ SequentialSpace Space := fun _ ↦ not_compactlyGenerated inferInstance

end CpBoolCantor

/-- Boolean functions on the discrete real line give the Cantor cube of
weight continuum, a compact function space which is not Fréchet–Urysohn. -/
theorem CantorCubeContinuum.pointwise_functions :
    Nonempty (PointwiseFunctionSpace (WithDiscreteTopology ℝ) Bool ≃ₜ CantorCubeContinuum.Space) ∧
    CompactSpace (PointwiseFunctionSpace (WithDiscreteTopology ℝ) Bool) ∧
    ¬CountablyTightSpace (PointwiseFunctionSpace (WithDiscreteTopology ℝ) Bool) ∧
    ¬FrechetUrysohnSpace (PointwiseFunctionSpace (WithDiscreteTopology ℝ) Bool) := by
  have : Uncountable (WithDiscreteTopology ℝ) := ⟨DiscreteReals.not_countable⟩
  have hn := not_countablyTight_of_discrete (X := WithDiscreteTopology ℝ) (Y := Bool)
  refine ⟨⟨discreteHomeomorph.trans ?_⟩, compact_of_discrete inferInstance inferInstance,
    hn, fun _ ↦ hn CompactHausdorff.sequential_countablyTight⟩
  exact _root_.Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) (WithTopology.equiv ℝ ⊥)

end TopologyByExample
