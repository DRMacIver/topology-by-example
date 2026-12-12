/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.ProperFsigma.Codes
public import Mathlib.Topology.Separation.GDelta

/-!
# A Baire parametrization of the valid Fσ codes

The two sequences witnessing failure to be Gδ are included as part of the parameter.
All their required properties can then be tested by countably many Borel conditions.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace MeasureTheory
namespace TopologyByExample.OpenProblems.Solutions.ProperFsigma

local instance : PolishSpace (Basic → Bool) := PolishSpace.mk
local instance : PolishSpace Bits := PolishSpace.mk
local instance : PolishSpace Witness := by
  have : IsCompletelyMetrizableSpace (ℕ → Baire) := inferInstance
  have : IsCompletelyMetrizableSpace ((ℕ → Baire) × (ℕ → Baire)) :=
    IsCompletelyMetrizableSpace.prod
  have : IsCompletelyMetrizableSpace Witness := IsCompletelyMetrizableSpace.prod
  exact PolishSpace.mk
/-- Use the Borel σ-algebra of the topology of witnesses. -/
local instance : MeasurableSpace Witness := borel _
local instance : BorelSpace Witness := ⟨rfl⟩

/-- Codes containing a certificate of failure to be Gδ. -/
def valid : Set Witness := {w | Cert (eval w.1) w.2.1 w.2.2}

private theorem measurable_eval (f : Witness → Baire) (hf : Continuous f) :
    MeasurableSet {w : Witness | f w ∈ eval w.1} := by
  change MeasurableSet {w : Witness | ∃ n, Row w.1 n (f w)}
  rw [ofPred_exists]
  exact MeasurableSet.iUnion fun n ↦
    ((closed_row n).preimage (continuous_fst.prodMk hf)).measurableSet

private theorem measurable_hits (f : Witness → ℕ → Baire) (hf : Continuous f) (U : Basic) :
    MeasurableSet {w : Witness | Hits (f w) U} := by
  change MeasurableSet {w : Witness | ∃ n, f w n ∈ U.val}
  rw [ofPred_exists]
  exact MeasurableSet.iUnion fun n ↦ ((isOpen_of_mem_countableBasis U.property).preimage
    ((continuous_apply n).comp hf)).measurableSet

/-- The witness conditions on the code form a Borel set. -/
theorem measurable_valid : MeasurableSet valid := by
  have he : valid = (⋂ n, {w : Witness | w.2.1 n ∈ eval w.1}) ∩
      (⋂ n, {w : Witness | w.2.2 n ∉ eval w.1}) ∩
      ⋂ U : Basic, {w : Witness | Hits w.2.1 U ↔ Hits w.2.2 U} := by
    ext w
    simp only [valid, Cert, mem_ofPred_eq, mem_inter_iff, mem_iInter, range_subset_iff,
      ← hits_iff_closures, mem_compl_iff, and_assoc]
  rw [he]
  exact ((MeasurableSet.iInter fun n ↦ measurable_eval _ ((continuous_apply n).comp
    (continuous_fst.comp continuous_snd))).inter (MeasurableSet.iInter fun n ↦
    (measurable_eval _ ((continuous_apply n).comp
      (continuous_snd.comp continuous_snd))).compl)).inter
    (MeasurableSet.iInter fun U ↦ (measurable_hits _ (continuous_fst.comp continuous_snd) U).iff
      (measurable_hits _ (continuous_snd.comp continuous_snd) U))

private theorem dense_compl_range (s : ℕ → Baire) : Dense (range s)ᶜ := by
  intro x
  let f (n k : ℕ) := if k < n then x k else s (k - n) k + 1
  have h : Tendsto f atTop (𝓝 x) := by
    apply tendsto_pi_nhds.mpr
    intro k
    apply tendsto_nhds_of_eventually_eq
    filter_upwards [eventually_gt_atTop k] with n hn
    simp [f,hn]
  apply mem_closure_of_tendsto h
  filter_upwards with n
  rintro ⟨j,hj⟩
  have := congrFun hj (j+n)
  simp [f, Nat.not_lt.mpr (show n ≤ j+n by omega)] at this

/-- There is a proper Fσ set in Baire space, namely the range of a dense sequence. -/
theorem valid_nonempty : valid.Nonempty := by
  obtain ⟨s,hs⟩ := exists_dense_seq Baire
  have hc := (countable_range s).isGδ_compl
  have hn : ¬ IsGδ (range s) := by
    intro h
    have a : range s ∈ residual Baire := mem_residual.mpr ⟨_, Subset.rfl,h,hs⟩
    have b : (range s)ᶜ ∈ residual Baire :=
      mem_residual.mpr ⟨_, Subset.rfl,hc,dense_compl_range s⟩
    obtain ⟨_,hx,hnx⟩ := (dense_of_mem_residual (inter_mem a b)).nonempty
    exact hnx hx
  obtain ⟨p,q,hpq⟩ := exists_cert hn
  obtain ⟨b,hb⟩ := code_for (fun n ↦ {s n}) (fun _ ↦ isClosed_singleton)
  have hr : eval b = range s := by
    ext x
    simp only [eval, mem_ofPred_eq, hb, mem_singleton_iff, mem_range]
    exact exists_congr fun _ ↦ eq_comm
  exact ⟨(b,p,q), show Cert (eval b) p q from hr ▸ hpq⟩

/-- Continuous parametrization of all valid codes with their certificates. -/
theorem parameterization : ∃ f : Baire → Witness, Continuous f ∧ range f = valid := by
  obtain ⟨Y,tY,hY,g,hg,hr⟩ :=
    analyticSet_iff_exists_polishSpace_range.mp measurable_valid.analyticSet
  obtain ⟨_,y,hy⟩ := hr.symm ▸ valid_nonempty
  have : Nonempty Y := ⟨y⟩
  obtain ⟨f,hf,hs⟩ := PolishSpace.exists_nat_nat_continuous_surjective Y
  exact ⟨g ∘ f, hg.comp hf, (hs.range_comp g).trans hr⟩

end TopologyByExample.OpenProblems.Solutions.ProperFsigma
