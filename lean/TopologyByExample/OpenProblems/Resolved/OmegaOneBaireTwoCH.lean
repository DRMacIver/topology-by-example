/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.MetricSpace.ThickenedIndicator
public import TopologyByExample.OpenProblems.RecentProgress3Part1

/-!
# The compact ordinal interval through ω₁ in Baire class two under CH

Use a well ordering of Cantor space of type ω₁. The indicators of strict initial
segments are second class by countability. At the last point take the constant
function one. Each evaluation sees just the jump after its index.

This file was written by GPT-6.3 Astra (OpenAI's AI model) via Codex working under
the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.OmegaOneBaireTwoCH

open Set Topology Filter RecentProgress3Part1
open scoped Cardinal _root_.OnePoint NNReal

private abbrev P := ℕ → Bool

private theorem closed_indicator {A : Set P} (ha : IsClosed A) :
    IsBaireOneFun (A.indicator fun _ => 1) := by
  let : MetricSpace P := TopologicalSpace.metrizableSpaceMetric P
  obtain ⟨ε, -, he, ht⟩ := exists_seq_strictAnti_tendsto (0 : ℝ)
  have hh := thickenedIndicator_tendsto_indicator_closure he ht A
  rw [ha.closure_eq] at hh
  refine ⟨fun n => ⟨fun x => (thickenedIndicator (he n) A x : ℝ),
    NNReal.continuous_coe.comp (thickenedIndicator (he n) A).continuous⟩, fun x => ?_⟩
  have h := (NNReal.continuous_coe.tendsto _).comp (tendsto_pi_nhds.mp hh x)
  by_cases hx : x ∈ A <;> simpa [Function.comp_def, hx] using h

private theorem countable_indicator {A : Set P} (ha : A.Countable) :
    IsBaireTwoFun (A.indicator fun _ => 1) := by
  obtain ⟨f, hf⟩ := ha
  let F (n : ℕ) := {x : A | f x ≤ n}
  have hfin (n : ℕ) : (F n).Finite := (finite_Iic n).preimage hf.injOn
  refine ⟨fun n => (Subtype.val '' F n).indicator fun _ => 1,
    fun n => closed_indicator ((hfin n).image _).isClosed, fun x => ?_⟩
  apply tendsto_nhds_of_eventually_eq
  by_cases hx : x ∈ A
  · filter_upwards [eventually_ge_atTop (f ⟨x, hx⟩)] with n hn
    have h : x ∈ Subtype.val '' F n := ⟨⟨x, hx⟩, hn, rfl⟩
    simp [h, hx]
  · have h (n) : x ∉ Subtype.val '' F n := by rintro ⟨y, _, rfl⟩; exact hx y.property
    exact Eventually.of_forall fun n => by simp [h, hx]

private noncomputable def cut (i : OmegaOne) : Set (OnePoint OmegaOne) :=
  (OnePoint.some '' Iic i)ᶜ

private theorem clopen_cut (i : OmegaOne) : IsClopen (cut i) := by
  apply IsClopen.compl
  exact ⟨((OmegaOne.isCompact_Iic i).image OnePoint.continuous_coe).isClosed,
    OnePoint.isOpenMap_coe _ (OmegaOne.isOpen_Iic i)⟩

private theorem sep {a b : OnePoint OmegaOne} (h : ∀ i, a ∈ cut i ↔ b ∈ cut i) : a = b := by
  have aux {i j : OmegaOne} (hx : ∀ k, (i : OnePoint OmegaOne) ∈ cut k ↔
      (j : OnePoint OmegaOne) ∈ cut k) : j ≤ i := by
    simpa [cut] using (hx i).not.mp (by simp [cut])
  induction a using OnePoint.rec with
  | infty =>
    induction b using OnePoint.rec with
    | infty => rfl
    | coe j => simpa [cut] using h j
  | coe i =>
    induction b using OnePoint.rec with
    | infty => simpa [cut] using h i
    | coe j => exact congrArg OnePoint.some (le_antisymm (aux fun k => (h k).symm) (aux h))

/-- TBE-OP-1326 has a positive answer under CH. -/
theorem embeds (hc : 𝔠 = (ℵ₁ : Cardinal.{0})) : OmegaOnePlusOneEmbedsInBaireClassTwo := by
  have hcard : #P = #OmegaOne := by
    change #(ℕ → Bool) = #((Ordinal.omega 1 : Ordinal.{0}).ToType)
    rw [← Cardinal.power_def, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.two_power_aleph0,
      Cardinal.mk_toType, Ordinal.card_omega, hc]
  obtain ⟨e⟩ := Cardinal.eq.mp hcard
  let E (x : OnePoint OmegaOne) (p : P) := (cut (e p)).indicator (fun _ => (1 : ℝ)) x
  have hcont : Continuous E := continuous_pi fun p =>
    (clopen_cut (e p)).continuous_indicator continuous_const
  have hinj : Function.Injective E := by
    intro x y h
    apply sep
    intro i
    obtain ⟨p, rfl⟩ := e.surjective i
    have he := congrFun h p
    by_cases hx : x ∈ cut (e p) <;> by_cases hy : y ∈ cut (e p) <;>
      simp [E, hx, hy] at he ⊢
  refine ⟨E, (hcont.isClosedEmbedding hinj).isEmbedding, fun x => ?_⟩
  induction x using OnePoint.rec with
  | infty =>
    have he : E ∞ = fun _ => 1 := by ext; simp [E, cut]
    rw [he]
    exact ⟨fun _ _ => 1, fun _ => ⟨fun _ => ⟨_, continuous_const⟩, fun _ => tendsto_const_nhds⟩,
      fun _ => tendsto_const_nhds⟩
  | coe i =>
    have he : E i = (e ⁻¹' Iio i).indicator (fun _ => 1) := by
      ext p
      simp [E, cut, Set.indicator, not_le]
    rw [he]
    exact countable_indicator ((OmegaOne.countable_Iio i).preimage e.injective)

end TopologyByExample.OpenProblems.Resolved.OmegaOneBaireTwoCH
