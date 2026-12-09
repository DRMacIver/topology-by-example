/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.Theorems.CardinalityBounds
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# A locally compact group with no infinite separable metrizable quotient

A discrete simple group larger than the continuum acts by shifts on its circle
power. Every homomorphism into a group of size at most the continuum kills the
simple group. For a continuous homomorphism this also kills every single-coordinate
function, by translating that coordinate away from any finite set, and thus kills
the entire circle power. The semidirect product contains a copy of the circle.

The topology follows the shift construction in `Solutions.CompactGeneration`.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section
noncomputable section
open Set Function Topology Filter Cardinal TopologicalSpace
open TopologyByExample.OpenProblems.TopologicalGroups

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0244

private def shift (D : Type) [Group D] : D →* MulAut (D → Circle) where
  toFun g := {
    toFun := fun f i => f (i * g)
    invFun := fun f i => f (i * g⁻¹)
    left_inv := fun f => by funext i; simp
    right_inv := fun f => by funext i; simp
    map_mul' := fun _ _ => rfl }
  map_one' := by
    apply MulEquiv.ext
    intro f
    funext i
    change f (i * 1) = f i
    simp
  map_mul' g h := by
    apply MulEquiv.ext
    intro f
    funext i
    change f (i * (g * h)) = f ((i * g) * h)
    rw [mul_assoc]

private abbrev W (D : Type) [Group D] := SemidirectProduct (D → Circle) D (shift D)

variable {D : Type} [Group D] [TopologicalSpace D] [DiscreteTopology D]

private abbrev coords : W D ≃ (D → Circle) × D := SemidirectProduct.equivProd
private abbrev space : TopologicalSpace (W D) := TopologicalSpace.induced coords inferInstance
attribute [local instance] space

omit [DiscreteTopology D] in
private theorem inducing : IsInducing (coords (D := D)) := ⟨rfl⟩

private theorem t2 : T2Space (W D) := coords.injective.isEmbedding_induced.t2Space
attribute [local instance] t2

private theorem lc : LocallyCompactSpace (W D) :=
  (coords.toHomeomorphOfIsInducing (inducing (D := D))).isClosedEmbedding.locallyCompactSpace

omit [DiscreteTopology D] in
private theorem left_cont : Continuous (SemidirectProduct.left : W D → D → Circle) :=
  continuous_fst.comp inducing.continuous

omit [DiscreteTopology D] in
private theorem right_cont : Continuous (SemidirectProduct.right : W D → D) :=
  continuous_snd.comp inducing.continuous

private theorem shift_cont : Continuous (fun p : D × (D → Circle) => shift D p.1 p.2) :=
  continuous_prod_of_discrete_left.mpr fun g => continuous_pi fun i => continuous_apply (i * g)

private theorem topGroup : IsTopologicalGroup (W D) where
  continuous_mul := by
    apply inducing.continuous_iff.mpr
    exact ((left_cont.comp continuous_fst).mul
      (shift_cont.comp ((right_cont.comp continuous_fst).prodMk
        (left_cont.comp continuous_snd)))).prodMk
      ((right_cont.comp continuous_fst).mul (right_cont.comp continuous_snd))
  continuous_inv := by
    apply inducing.continuous_iff.mpr
    exact (shift_cont.comp (right_cont.inv.prodMk left_cont.inv)).prodMk right_cont.inv

attribute [local instance] topGroup

private abbrev inl : (D → Circle) →* W D := SemidirectProduct.inl
private abbrev inr : D →* W D := SemidirectProduct.inr

omit [DiscreteTopology D] in
private theorem cont_inl : Continuous (inl (D := D)) :=
  inducing.continuous_iff.mpr (continuous_id.prodMk continuous_const)

private def pulse (n : D) (g : Circle) (i : D) : Circle := by
  classical exact if i = n then g else 1

omit [Group D] [TopologicalSpace D] [DiscreteTopology D] in
private theorem cont_pulse (i : D) : Continuous (pulse i) := by
  classical
  apply continuous_pi
  intro j
  by_cases h : j = i
  · simp only [pulse, ite_eq_left h]
    exact continuous_id
  · simpa [pulse, h] using (continuous_const : Continuous (fun _ : Circle => (1 : Circle)))

omit [DiscreteTopology D] in
private theorem not_totallyDisconnected : ¬ TotallyDisconnectedSpace (W D) := by
  intro h
  let f (g : Circle) : W D := inl (pulse 1 g)
  have hc : Continuous f := cont_inl.comp (cont_pulse 1)
  have hs := (isConnected_range hc).isPreconnected.subsingleton
  let a := Circle.exp Real.pi
  let b : Circle := 1
  have hab : a ≠ b := Circle.exp_pi_ne_one
  have hh := hs (mem_range_self a) (mem_range_self b)
  have hh' := congrArg (fun x : W D => x.left 1) hh
  change pulse (1 : D) a 1 = pulse (1 : D) b 1 at hh'
  exact hab (by simpa [pulse] using hh')

omit [DiscreteTopology D] in
private theorem noQuotient [IsSimpleGroup D] [Infinite D] (hD : 𝔠 < #D) :
    ¬ HasInfiniteSeparableMetrizableQuotient (W D) := by
  classical
  rintro ⟨H, _, _, _, _, hInf, _, hMet, f, hf, _, hsurj⟩
  let _ := TopologicalSpace.metrizableSpaceMetric H
  have hcard : #H ≤ 𝔠 := TopologyByExample.cardinal_mk_le_continuum_of_secondCountable_t0
  have hker : (f.comp inr).ker = ⊤ := by
    refine (IsSimpleGroup.eq_bot_or_eq_top_of_normal _).resolve_left (fun he => ?_)
    have hin := (MonoidHom.ker_eq_bot_iff _).mp he
    exact (hD.trans_le (mk_le_of_injective hin)) |>.not_ge hcard
  have killR (d : D) : f (inr d) = 1 := by
    have hm : d ∈ (f.comp inr).ker := hker ▸ Subgroup.mem_top d
    exact hm
  let g : (D → Circle) →* H := f.comp inl
  have hg : Continuous g := hf.comp cont_inl
  have same (d : D) (a : Circle) : g (pulse d a) = g (pulse 1 a) := by
    have hsh : shift D d (pulse d a) = pulse 1 a := by
      funext i
      change pulse d a (i * d) = pulse 1 a i
      simp [pulse]
    change f (inl (pulse d a)) = f (inl (pulse 1 a))
    rw [← hsh, SemidirectProduct.inl_aut, map_mul, map_mul, killR, killR, one_mul, mul_one]
  have killP (d : D) (a : Circle) : g (pulse d a) = 1 := by
    have ht : Tendsto (fun j : D => pulse j a) cofinite (𝓝 1) := by
      apply tendsto_pi_nhds.mpr
      intro i
      apply tendsto_const_nhds.congr'
      filter_upwards [eventually_cofinite_ne i] with j hj
      simp [pulse, Ne.symm hj]
    rw [same d a]
    apply tendsto_nhds_unique (f := fun j : D => g (pulse j a)) (l := cofinite)
    · exact tendsto_const_nhds.congr' (Eventually.of_forall fun j => (same j a).symm)
    · simpa only [map_one, Function.comp_def] using (hg.continuousAt (x := 1)).tendsto.comp ht
  have killL (x : D → Circle) : g x = 1 := by
    let y (F : Finset D) (i : D) : Circle := if i ∈ F then x i else 1
    have hz (F : Finset D) : g (y F) = 1 := by
      induction F using Finset.induction_on with
      | empty =>
        have he : y ∅ = 1 := by funext i; simp [y]
        rw [he, map_one]
      | @insert i F hi ih =>
        have he : y (insert i F) = pulse i (x i) * y F := by
          funext j
          by_cases h : j = i
          · subst j; simp [y, pulse, hi]
          · simp [y, pulse, h]
        rw [he, map_mul, killP, ih, mul_one]
    have ht : Tendsto y atTop (𝓝 x) := by
      apply tendsto_pi_nhds.mpr
      intro i
      apply tendsto_const_nhds.congr'
      filter_upwards [eventually_ge_atTop ({i} : Finset D)] with F hF
      simp [y, Finset.singleton_subset_iff.mp hF]
    apply tendsto_nhds_unique (hg.continuousAt.tendsto.comp ht)
    exact tendsto_const_nhds.congr' (Eventually.of_forall fun F => (hz F).symm)
  obtain ⟨a, ha⟩ := exists_ne (1 : H)
  obtain ⟨w, rfl⟩ := hsurj a
  apply ha
  rw [← SemidirectProduct.inl_left_mul_inr_right w, map_mul, killR, mul_one]
  exact killL w.left

/-- A simple group larger than the continuum gives a counterexample by its shift action. -/
theorem disproved_of_large_simple (D : Type) [Group D] [IsSimpleGroup D] (hD : 𝔠 < #D) :
    ¬ LeidermanMorrisTkachenkoSeparableQuotientLocallyCompact := by
  let _ : TopologicalSpace D := ⊥
  let _ : DiscreteTopology D := ⟨rfl⟩
  let _ : Infinite D := Cardinal.aleph0_le_mk_iff.mp (Cardinal.aleph0_le_continuum.trans hD.le)
  intro h
  exact noQuotient hD (h (W D) topGroup t2 lc not_totallyDisconnected)

end TopologyByExample.OpenProblems.Solutions.TbeOp0244
