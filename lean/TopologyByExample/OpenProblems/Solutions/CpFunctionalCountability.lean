/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.Instances.CantorSet
public import TopologyByExample.OpenProblems.Definitions

/-!
# Dense functionally countable subspaces of `C_p(K)` for separable compact `K`

A space is functionally countable if every continuous real-valued function on it has countable
range. We show that if a compact Hausdorff space `K` is separable and `C_p(K)` has a dense
functionally countable subspace, then `K` is second countable (hence metrizable).

If `{xₙ}` is dense in `K` and `D ⊆ C_p(K)` is functionally countable, the evaluations
`f ↦ f(xₙ)` have countable ranges on `D` and jointly separate its points. Cutting each range at
a countable dense set of reals that it avoids gives countably many clopen subsets of `D`
separating points, hence a continuous injection of `D` into Cantor space and so into `ℝ`.
Functional countability makes its range countable, so `D` is countable. A compact Hausdorff `K`
for which `C_p(K)` has a countable dense subset embeds in `ℝ^D` and so is second countable.

The argument is the agents' own; it is not claimed as new.

## Main results

* `exists_continuous_injective_real`: countably many real functions with countable ranges that
  separate points give a continuous injective real function.
* `countable_of_countable_range`: a functionally countable space carrying such a family is
  countable.
* `secondCountableTopology_of_countable_dense`: a compact Hausdorff `K` is second countable if
  `C_p(K)` has a countable dense subset.
* `secondCountableTopology_of_dense_functionallyCountable`: a separable compact Hausdorff `K` is
  second countable if `C_p(K)` has a dense functionally countable subspace.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.CpFunctionalCountability

/-- For a countable set `R` of reals there is a sequence of reals outside `R` that meets every
open interval with both endpoints in `R`. -/
theorem exists_cuts {R : Set ℝ} (hR : R.Countable) :
    ∃ q : ℕ → ℝ, (∀ k, q k ∉ R) ∧
      ∀ a ∈ R, ∀ b ∈ R, a < b → ∃ k, a < q k ∧ q k < b := by
  obtain ⟨t, htR, htc, htd⟩ := (hR.dense_compl ℝ).exists_countable_dense_subset
  obtain ⟨q, rfl⟩ := htc.exists_eq_range htd.nonempty
  refine ⟨q, fun k => htR (mem_range_self k), fun a _ b _ hab => ?_⟩
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ := htd.exists_between hab
  exact ⟨k, hk.1, hk.2⟩

variable {D : Type*} [TopologicalSpace D]

/-- Countably many real functions with countable ranges that jointly separate points give a
continuous injection into Cantor space: the coordinates record on which side of each cut a value
lies. -/
theorem exists_continuous_injective_bool (e : ℕ → C(D, ℝ)) (he : ∀ n, (range (e n)).Countable)
    (hinj : ∀ x y, (∀ n, e n x = e n y) → x = y) :
    ∃ c : D → ℕ → Bool, Continuous c ∧ Injective c := by
  choose q hqR hq using fun n => exists_cuts (he n)
  let U : ℕ → Set D := fun m => {x | q m.unpair.1 m.unpair.2 < e m.unpair.1 x}
  refine ⟨fun x m => (U m).boolIndicator x, continuous_pi fun m => ?_, fun x y hxy => ?_⟩
  · refine (continuous_boolIndicator_iff_isClopen _).mpr ⟨?_, ?_⟩
    · have : (U m)ᶜ = {x | e m.unpair.1 x < q m.unpair.1 m.unpair.2} := by
        ext x
        simp only [U, mem_compl_iff, mem_ofPred_eq, not_lt]
        refine ⟨fun h => lt_of_le_of_ne h fun h' => hqR _ _ ⟨x, h'⟩, le_of_lt⟩
      exact isOpen_compl_iff.1 (this ▸ isOpen_lt (by fun_prop) continuous_const)
    · exact isOpen_lt continuous_const (by fun_prop)
  · by_contra hne
    obtain ⟨n, hn⟩ : ∃ n, e n x ≠ e n y := by
      by_contra h
      push Not at h
      exact hne (hinj x y h)
    have key : ∀ x y, (fun m => (U m).boolIndicator x) = (fun m => (U m).boolIndicator y) →
        e n x < e n y → False := by
      intro x y h hlt
      obtain ⟨k, hk1, hk2⟩ := hq n _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hlt
      have := congrFun h (Nat.pair n k)
      simp [Set.boolIndicator, U, Nat.unpair_pair, not_lt.2 hk1.le, hk2] at this
    rcases lt_or_gt_of_ne hn with h | h
    · exact key x y hxy h
    · exact key y x hxy.symm h

/-- Countably many real functions with countable ranges that jointly separate points give a
continuous injective real function, through the Cantor set. -/
theorem exists_continuous_injective_real (e : ℕ → C(D, ℝ)) (he : ∀ n, (range (e n)).Countable)
    (hinj : ∀ x y, (∀ n, e n x = e n y) → x = y) :
    ∃ g : C(D, ℝ), Injective g := by
  obtain ⟨c, hc, hci⟩ := exists_continuous_injective_bool e he hinj
  refine ⟨⟨fun x => (cantorSetHomeomorphNatToBool.symm (c x) : ℝ), by fun_prop⟩, ?_⟩
  intro x y h
  exact hci (cantorSetHomeomorphNatToBool.symm.injective (Subtype.ext h))

/-- A functionally countable space (every continuous real function has countable range) carrying
countably many continuous real functions that jointly separate points is countable. -/
theorem countable_of_countable_range (hD : ∀ f : C(D, ℝ), (range f).Countable)
    (e : ℕ → C(D, ℝ)) (hinj : ∀ x y, (∀ n, e n x = e n y) → x = y) : Countable D := by
  obtain ⟨g, hg⟩ := exists_continuous_injective_real e (fun n => hD (e n)) hinj
  have := (hD g).to_subtype
  exact (show Injective (rangeFactorization g) from
    fun a b hab => hg (congrArg Subtype.val hab)).countable

/-- A compact Hausdorff space `K` is second countable if `C_p(K)` has a countable dense subset:
evaluation at the dense subset embeds `K` in a countable power of `ℝ`. -/
theorem secondCountableTopology_of_countable_dense {K : Type*} [TopologicalSpace K]
    [CompactSpace K] [T2Space K] {D : Set (CpSpace K)} (hD : Dense D) (hc : D.Countable) :
    SecondCountableTopology K := by
  have := hc.to_subtype
  let Φ : K → D → ℝ := fun x f => (f : CpSpace K).val x
  have hΦ : Continuous Φ := continuous_pi fun f => (f : CpSpace K).property
  have hinj : Injective Φ := by
    intro x y hxy
    by_contra hne
    obtain ⟨f, hfx, hfy, -⟩ := exists_continuous_zero_one_of_isClosed isClosed_singleton
      isClosed_singleton (disjoint_singleton.2 hne)
    have hev : ∀ z : K, Continuous fun g : CpSpace K => g.val z := fun z =>
      (continuous_apply z).comp continuous_subtypeVal
    have hV : IsOpen {g : CpSpace K | g.val x < 1 / 2 ∧ 1 / 2 < g.val y} :=
      (isOpen_lt (hev x) continuous_const).inter (isOpen_lt continuous_const (hev y))
    obtain ⟨g, hgD, hgx, hgy⟩ := hD.exists_mem_open hV
      ⟨⟨f, f.continuous⟩, show f x < 1 / 2 ∧ 1 / 2 < f y by
        rw [show f x = 0 from hfx rfl, show f y = 1 from hfy rfl]
        norm_num⟩
    have := congrFun hxy ⟨g, hgD⟩
    simp only [Φ] at this
    linarith
  exact (hΦ.isClosedEmbedding hinj).isEmbedding.secondCountableTopology

/-- A separable compact Hausdorff space `K` is second countable if `C_p(K)` has a dense
functionally countable subspace: such a subspace is countable. -/
theorem secondCountableTopology_of_dense_functionallyCountable {K : Type*} [TopologicalSpace K]
    [CompactSpace K] [T2Space K] [SeparableSpace K] {D : Set (CpSpace K)} (hD : Dense D)
    (hfc : ∀ f : C(D, ℝ), (range f).Countable) : SecondCountableTopology K := by
  rcases isEmpty_or_nonempty K with hK | hK
  · infer_instance
  obtain ⟨x, hx⟩ := exists_dense_seq K
  let e : ℕ → C(D, ℝ) := fun n =>
    ⟨fun f => (f : CpSpace K).val (x n),
      (continuous_apply (x n)).comp (continuous_subtypeVal.comp continuous_subtypeVal)⟩
  have hinj : ∀ f g : D, (∀ n, e n f = e n g) → f = g := fun f g hfg =>
    Subtype.ext <| Subtype.ext <| Continuous.ext_on hx
      (f : CpSpace K).property (g : CpSpace K).property (by rintro _ ⟨n, rfl⟩; exact hfg n)
  have := countable_of_countable_range hfc e hinj
  exact secondCountableTopology_of_countable_dense hD (Set.countable_coe_iff.1 this)

end TopologyByExample.OpenProblems.Solutions.CpFunctionalCountability
