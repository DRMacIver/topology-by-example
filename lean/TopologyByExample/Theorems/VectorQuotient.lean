/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VectorRecognition
public import TopologyByExample.Theorems.FibreRecognition
public import TopologyByExample.Operators.KolmogorovQuotient
public import TopologyByExample.Theorems.SparseTwin009
public import Mathlib.Topology.Algebra.SeparationQuotient.Basic
import all TopologyByExample.Theorems.NetworkMultiplicity

/-!
# Finite covering dimension without separation

Covering dimension is unchanged by passage to the Kolmogorov quotient.
In a real topological vector space the fibres are translates of a vector
subspace with the indiscrete topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology SeparationQuotient

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace KolmogorovQuotient

private theorem transfer {f : X → Y} {g : Y → X} (hf : Continuous f) (hg : Continuous g)
    (he : ∀ x, Inseparable (g (f x)) x) {n : ℕ} (hd : CoveringDimLe Y n) :
    CoveringDimLe X n := by
  intro m U ho hu
  obtain ⟨V, hv, hs, hc, hm⟩ := hd m (fun i ↦ g ⁻¹' U i)
    (fun i ↦ (ho i).preimage hg) (by rw [← preimage_iUnion, hu, preimage_univ])
  exact ⟨fun i ↦ f ⁻¹' V i, fun i ↦ (hv i).preimage hf,
    fun i x hx ↦ ((he x).mem_open_iff (ho i)).mp (hs i hx),
    by rw [← preimage_iUnion, hc, preimage_univ], fun x ↦ hm (f x)⟩

/-- The quotient and its domain have the same covering dimension. -/
theorem coveringDimLe_iff {n : ℕ} : CoveringDimLe (SeparationQuotient X) n ↔ CoveringDimLe X n :=
  ⟨transfer continuous_mk continuous_mkSection (fun x ↦ mk_eq_mk.mp (mk_mkSection (mk x))),
    transfer continuous_mkSection continuous_mk (fun x ↦ by rw [mk_mkSection])⟩

/-- In particular, finite covering dimension passes both ways. -/
theorem finiteDimensional_iff :
    FiniteDimensionalSpace (SeparationQuotient X) ↔ FiniteDimensionalSpace X := by
  constructor
  · rintro ⟨n, hn⟩
    exact ⟨n, coveringDimLe_iff.mp hn⟩
  rintro ⟨n, hn⟩
  exact ⟨n, coveringDimLe_iff.mpr hn⟩

end KolmogorovQuotient

namespace VectorRecognition

section Linear

variable [AddCommGroup X] [Module ℝ X] [IsTopologicalAddGroup X] [ContinuousSMul ℝ X]

/-- The kernel of the quotient projection is an indiscrete vector subspace. -/
theorem indiscrete_kernel :
    IndiscreteTopology (LinearMap.ker (mkCLM ℝ X).toLinearMap) := by
  refine IndiscreteTopology.of_forall_inseparable fun x y ↦
    IsInducing.subtypeVal.inseparable_iff.mp (mk_eq_mk.mp ?_)
  exact (show mk x.val = 0 from x.property).trans (show mk y.val = 0 from y.property).symm

/-- Splitting off the indiscrete vector subspace. -/
theorem split :
    Nonempty (X ≃ₜ SeparationQuotient X × LinearMap.ker (mkCLM ℝ X).toLinearMap) := by
  have := indiscrete_kernel (X := X)
  apply nonempty_homeomorph_prod_of_equiv
  intro x
  refine ⟨(Equiv.addLeft x).symm.subtypeEquiv fun y ↦ ?_⟩
  change Inseparable x y ↔ mk (-x + y) = 0
  rw [← mk_eq_mk, mk_add, mk_neg, neg_add_eq_zero]

/-- In finite covering dimension the Hausdorff factor is Euclidean. -/
theorem split_euclidean [FiniteDimensionalSpace X] :
    ∃ n : ℕ, Nonempty (X ≃ₜ (Fin n → ℝ) × LinearMap.ker (mkCLM ℝ X).toLinearMap) := by
  have : RealVectorTopologySpace (SeparationQuotient X) := vectorTopology
  have := KolmogorovQuotient.finiteDimensional_iff.mpr (inferInstance : FiniteDimensionalSpace X)
  obtain ⟨n, ⟨e⟩⟩ := of_finite (X := SeparationQuotient X)
  exact ⟨n, ⟨(split (X := X)).some.trans (e.prodCongr (.refl _))⟩⟩

end Linear

variable [h : RealVectorTopologySpace X]

/-- The quotient carries a real vector topology. -/
theorem quotient_vector : RealVectorTopologySpace (SeparationQuotient X) := by
  obtain ⟨a, b, c, d⟩ := h.out
  exact vectorTopology

/-- Local compactness implies finite covering dimension even without separation. -/
theorem finite_of_weak [WeaklyLocallyCompactSpace X] : FiniteDimensionalSpace X := by
  have := quotient_vector (X := X)
  have := isOpenQuotientMap_mk.weaklyLocallyCompactSpace (X := X)
  exact KolmogorovQuotient.finiteDimensional_iff.mp finite_of_localCompact

/-- Finite covering dimension implies local compactness even without separation. -/
theorem localCompact_of_finite [hf : FiniteDimensionalSpace X] : LocallyCompactSpace X := by
  have := quotient_vector (X := X)
  have := KolmogorovQuotient.finiteDimensional_iff.mpr hf
  obtain ⟨n, ⟨e⟩⟩ := of_finite (X := SeparationQuotient X)
  exact KolmogorovQuotient.locallyCompactSpace_iff.mp
    ((Homeomorph.locallyCompactSpace_iff e).mpr inferInstance)

/-- If separation fails then every fibre contains a copy of the underlying set of ℝ. -/
theorem large_fibre (ht : ¬T0Space X) (z : X) :
    Nonempty (ℝ ↪ {y : X // Inseparable y z}) := by
  obtain ⟨a, b, c, d⟩ := h.out
  rw [t0Space_iff_inseparable] at ht
  push Not at ht
  obtain ⟨x, y, hxy, hne⟩ := ht
  have hv : Inseparable (x - y) 0 := by
    simpa using hxy.map (continuous_id.sub continuous_const : Continuous fun t : X ↦ t - y)
  have he (r : ℝ) : Inseparable (z + r • (x - y)) z := by
    simpa using (hv.const_smul r).map
      (continuous_const.add continuous_id : Continuous fun t : X ↦ z + t)
  refine ⟨⟨fun r ↦ ⟨_, he r⟩, fun r s hrs ↦ ?_⟩⟩
  exact smul_left_injective ℝ (sub_ne_zero.mpr hne) (add_left_cancel (congrArg Subtype.val hrs))

private theorem separated (hf : ∀ x : X, {y : X | Inseparable y x}.Countable) : T0Space X := by
  by_contra hn
  have hne : Nonempty X := by
    by_contra! he
    exact hn inferInstance
  obtain ⟨z⟩ := hne
  have := (hf z).to_subtype
  exact not_countable (α := ℝ) (large_fibre hn z).some.injective.countable

/-- Countably many homeomorphisms force separation. -/
theorem t0_countable [CountableHomeomorphismGroup X] : T0Space X :=
  separated NetworkMultiplicity.countable

/-- Commuting homeomorphisms force separation. -/
theorem t0_abelian [AbelianHomeomorphismGroup X] : T0Space X :=
  separated NetworkMultiplicity.abelian

/-- A torsion homeomorphism group forces separation. -/
theorem t0_torsion [TorsionHomeomorphismGroup X] : T0Space X :=
  separated NetworkMultiplicity.torsion

/-- A countable dispersion set forces separation. -/
theorem t0_dispersion [HasCountableDispersionSet X] : T0Space X :=
  separated NetworkMultiplicity.dispersion

/-- Countable neighbourhoods force separation. -/
theorem t0_local [LocallyCountableSpace X] : T0Space X :=
  separated FibreRecognition.countable_fibre

/-- A failure of separation gives a nontrivial convergent sequence. -/
theorem t0_sequence (hs : ¬HasNontrivialConvergentSequence X) : T0Space X :=
  separated (NetworkMultiplicity.sequence hs)

/-- A nontrivial real vector space with a countable dispersion set is a line.
Otherwise uncountably many disjoint parallel lines would meet the dispersion set. -/
theorem line_of_dispersion [Nontrivial X] [HasCountableDispersionSet X] :
    Nonempty (X ≃ₜ ℝ) := by
  have := t0_dispersion (X := X)
  obtain ⟨a, b, c, d⟩ := h.out
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  obtain ⟨v, hv⟩ := exists_ne (0 : X)
  have he : Module.finrank ℝ X = 1 := by
    apply (finrank_eq_one_iff_of_ne_zero' v hv).mpr
    intro w
    let f (r s : ℝ) := r • w + s • v
    have hmeet (r : ℝ) : ∃ s, f r s ∈ D := by
      by_contra! hn
      have hsub : range (f r) ⊆ Dᶜ := by rintro _ ⟨s, rfl⟩; exact hn s
      have hf : Continuous (f r) := by unfold f; fun_prop
      have h01 := hd _ hsub (isPreconnected_range hf)
        (mem_range_self 1) (mem_range_self 0)
      exact hv (by simpa [f] using h01)
    choose s hs using hmeet
    have hn : ¬ Function.Injective (fun r ↦ f r (s r)) := by
      intro hi
      have := hc.to_subtype
      apply not_countable (α := ℝ)
      exact (show Function.Injective (fun r ↦ (⟨f r (s r), hs r⟩ : D)) from
        fun _ _ he ↦ hi (congrArg Subtype.val he)).countable
    obtain ⟨r, t, heq, hne⟩ := Function.not_injective_iff.mp hn
    have heq' : (r - t) • w = (s t - s r) • v := by
      rw [sub_smul, sub_smul, sub_eq_sub_iff_add_eq_add]
      exact heq.trans (add_comm _ _)
    exact ⟨(r - t)⁻¹ * (s t - s r), by
      rw [mul_smul, ← heq', inv_smul_smul₀ (sub_ne_zero.mpr hne)]⟩
  have : FiniteDimensional ℝ X := Module.finite_of_finrank_pos (he ▸ Nat.one_pos)
  have he' : Module.finrank ℝ X = Module.finrank ℝ ℝ := by rw [Module.finrank_self, he]
  exact ⟨(LinearEquiv.ofFinrankEq _ _ he').toContinuousLinearEquiv.toHomeomorph⟩

/-- Translation by a nonzero vector has infinite order. -/
theorem not_torsion [Nontrivial X] : ¬ TorsionHomeomorphismGroup X := by
  intro ht
  obtain ⟨a, b, c, d⟩ := h.out
  obtain ⟨v, hv⟩ := exists_ne (0 : X)
  obtain ⟨n, hn, he⟩ := ht.out (Homeomorph.addLeft v)
  have he' : (v + ·)^[n] (0 : X) = 0 := congrFun he 0
  rw [add_left_iterate_apply, add_zero] at he'
  have hreal : (n : ℝ) ≠ 0 := by positivity
  apply hreal
  apply smul_left_injective ℝ hv
  exact (Nat.cast_smul_eq_nsmul ℝ n v).trans (he'.trans (zero_smul ℝ v).symm)

end VectorRecognition

end TopologyByExample
