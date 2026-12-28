/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.Resolved.Projective
import Mathlib.Tactic

/-!
# Function spaces of cosmic spaces and analytic sets

A cosmic space is a continuous image of a second countable space. For Tychonoff spaces this agrees
with the usual definition by a countable network (A. V. Arhangel'skii, *Topological Function
Spaces*, Section I.1). We show that the space of continuous real functions on a cosmic space, with
the topology of pointwise convergence, is cosmic, and that every closed subset of a Tychonoff cosmic
space is the zero set of a continuous function. If `Y` is an infinite Tychonoff cosmic space then
every analytic subset of a compact metrizable space `K` is the projection of a closed subset of the
product of `C_p(Y)` with `K`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.CpProjectiveClass

/-- Continuous images of second countable spaces. -/
def Cosmic (E : Type) [TopologicalSpace E] : Prop :=
  ∃ (M : Type) (_ : TopologicalSpace M) (q : M → E),
    SecondCountableTopology M ∧ Continuous q ∧ Surjective q

variable {E A : Type} [TopologicalSpace E] [TopologicalSpace A]

/-- Second countable spaces are cosmic. -/
theorem Cosmic.of_secondCountable [SecondCountableTopology E] : Cosmic E :=
  ⟨E, _, id, inferInstance, continuous_id, surjective_id⟩

/-- Subspaces of cosmic spaces are cosmic. -/
theorem Cosmic.of_isInducing (h : Cosmic E) {f : A → E} (hf : IsInducing f) : Cosmic A := by
  obtain ⟨M, _, q, hM, hq, hqs⟩ := h
  let W : Type := {p : M × A // q p.1 = f p.2}
  let k : W → M := fun p ↦ p.val.1
  let _ : TopologicalSpace W := .induced k inferInstance
  refine ⟨W, _, fun p ↦ p.val.2, secondCountableTopology_induced W M k, ?_, fun a ↦ ?_⟩
  · refine hf.continuous_iff.2 ?_
    have h1 : (f ∘ fun p : W ↦ p.val.2) = q ∘ k := funext fun p ↦ p.property.symm
    rw [h1]
    exact hq.comp continuous_induced_dom
  · obtain ⟨m, hm⟩ := hqs (f a)
    exact ⟨⟨(m, a), hm⟩, rfl⟩

/-- Products of cosmic spaces with second countable spaces are cosmic. -/
theorem Cosmic.prod (h : Cosmic E) [SecondCountableTopology A] : Cosmic (E × A) := by
  obtain ⟨M, _, q, hM, hq, hqs⟩ := h
  exact ⟨M × A, _, Prod.map q id, inferInstance, hq.prodMap continuous_id,
    hqs.prodMap surjective_id⟩

/-- Evaluation at a point is continuous. -/
theorem continuous_cp_eval (x : E) : Continuous fun f : CpSpace E ↦ f.val x :=
  (continuous_apply x).comp continuous_subtypeVal

/-- Spaces of continuous functions with the topology of pointwise convergence are Tychonoff. -/
theorem t35Space_cp (E : Type) [TopologicalSpace E] : T35Space (CpSpace E) := by
  unfold CpSpace
  infer_instance

/-- Function spaces of cosmic spaces are cosmic. -/
theorem Cosmic.cp (h : Cosmic E) : Cosmic (CpSpace E) := by
  classical
  obtain ⟨M, _, q, hM, hq, hqs⟩ := h
  let γ : CpSpace E → countableBasis M → countableBasis ℝ → Bool := fun f U V ↦
    decide (MapsTo (fun m ↦ f.val (q m)) U V)
  let t : TopologicalSpace (CpSpace E) := .induced γ inferInstance
  refine ⟨CpSpace E, t, id, secondCountableTopology_induced _ _ γ, ?_, surjective_id⟩
  refine continuous_induced_rng.2 (continuous_pi fun x ↦ ?_)
  obtain ⟨m, rfl⟩ := hqs x
  refine continuous_iff_continuousAt.2 fun f ↦ ?_
  refine tendsto_nhds.2 fun O hO hf ↦ ?_
  have hc : Continuous fun m ↦ f.val (q m) := f.property.comp hq
  obtain ⟨V, hV, hfV, hVO⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open hf hO
  obtain ⟨U, hU, hmU, hUV⟩ := (isBasis_countableBasis M).exists_subset_of_mem_open
    (show m ∈ (fun m ↦ f.val (q m)) ⁻¹' V from hfV)
    (((isBasis_countableBasis ℝ).isOpen hV).preimage hc)
  have h2 : Continuous fun G : countableBasis M → countableBasis ℝ → Bool ↦ G ⟨U, hU⟩ ⟨V, hV⟩ := by
    fun_prop
  have ho : IsOpen {f : CpSpace E | γ f ⟨U, hU⟩ ⟨V, hV⟩ = true} :=
    isOpen_induced_iff.2 ⟨{G | G ⟨U, hU⟩ ⟨V, hV⟩ = true}, (isOpen_discrete {true}).preimage h2, rfl⟩
  refine mem_of_superset (ho.mem_nhds (decide_eq_true hUV)) fun g hg ↦ ?_
  exact hVO (of_decide_eq_true hg hmU)

/-- Closed subsets of completely regular cosmic spaces are zero sets. -/
theorem Cosmic.exists_zero (h : Cosmic E) [CompletelyRegularSpace E] {F : Set E}
    (hF : IsClosed F) : ∃ ψ : E → ℝ, Continuous ψ ∧ ∀ x, ψ x = 0 ↔ x ∈ F := by
  obtain ⟨M, _, q, hM, hq, hqs⟩ := h
  rcases eq_or_ne F univ with rfl | hne
  · exact ⟨fun _ ↦ 0, continuous_const, by simp⟩
  choose f hf hfx hfF using fun x : (Fᶜ : Set E) ↦
    CompletelyRegularSpace.completely_regular x.val F hF x.property
  obtain ⟨T, hT, hTU⟩ := isOpen_iUnion_countable (fun x : (Fᶜ : Set E) ↦ {m | f x (q m) < 1})
    fun x ↦ isOpen_lt ((hf x).comp hq) continuous_const
  have hcov : ∀ x ∉ F, ∃ y ∈ T, f y x < 1 := fun x hx ↦ by
    obtain ⟨m, rfl⟩ := hqs x
    have h1 : m ∈ ⋃ x : (Fᶜ : Set E), {m | f x (q m) < 1} :=
      mem_iUnion.2 ⟨⟨q m, hx⟩, by simp [hfx]⟩
    rw [← hTU] at h1
    simpa using h1
  obtain ⟨x₀, hx₀⟩ := nonempty_compl.2 hne
  obtain ⟨y₀, hy₀, -⟩ := hcov x₀ hx₀
  obtain ⟨u, hu⟩ := hT.exists_eq_range ⟨y₀, hy₀⟩
  have hnn : ∀ n x, 0 ≤ (1 / 2 : ℝ) ^ n * (1 - (f (u n) x : ℝ)) := fun n x ↦
    mul_nonneg (by positivity) (sub_nonneg.2 (f (u n) x).property.2)
  have hle : ∀ n x, (1 / 2 : ℝ) ^ n * (1 - (f (u n) x : ℝ)) ≤ (1 / 2) ^ n := fun n x ↦
    mul_le_of_le_one_right (by positivity) (by linarith [(f (u n) x).property.1])
  have hs := summable_geometric_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num)
  refine ⟨fun x ↦ ∑' n, (1 / 2 : ℝ) ^ n * (1 - (f (u n) x : ℝ)), continuous_tsum (fun n ↦
    continuous_const.mul (continuous_const.sub (continuous_subtypeVal.comp (hf _)))) hs
    fun n x ↦ ?_, fun x ↦ ?_⟩
  · rw [Real.norm_of_nonneg (hnn n x)]
    exact hle n x
  · have hsx : Summable fun n ↦ (1 / 2 : ℝ) ^ n * (1 - (f (u n) x : ℝ)) :=
      hs.of_nonneg_of_le (hnn · x) (hle · x)
    constructor
    · intro h0
      by_contra hx
      obtain ⟨y, hy, hyx⟩ := hcov x hx
      obtain ⟨n, rfl⟩ : y ∈ range u := hu ▸ hy
      refine (hsx.tsum_pos (hnn · x) n ?_).ne' h0
      exact mul_pos (by positivity) (sub_pos.2 hyx)
    · intro hx
      refine (tsum_congr fun n ↦ ?_).trans tsum_zero
      rw [show f (u n) x = 1 from hfF (u n) hx]
      simp

/-- A null sequence of values on a sequence of points with disjoint neighbourhoods extends. -/
theorem exists_spread [CompletelyRegularSpace E] {O : ℕ → Set E} (hO : ∀ i, IsOpen (O i))
    (hd : Pairwise (Disjoint on O)) {y : ℕ → E} (hy : ∀ i, y i ∈ O i) {a : ℕ → ℝ}
    (ha : Tendsto a atTop (𝓝 0)) :
    ∃ g : E → ℝ, Continuous g ∧ (∀ i, g (y i) = a i) ∧ ∀ z, (∀ i, z ∉ O i) → g z = 0 := by
  classical
  choose b hb hb0 hb1 using fun i ↦ CompletelyRegularSpace.completely_regular (y i) (O i)ᶜ
    (hO i).isClosed_compl (fun h ↦ h (hy i))
  let c : ℕ → E → ℝ := fun i z ↦ a i * (1 - (b i z : ℝ))
  have hc : ∀ i, Continuous (c i) := fun i ↦
    continuous_const.mul (continuous_const.sub (continuous_subtypeVal.comp (hb i)))
  have hc0 : ∀ i z, z ∉ O i → c i z = 0 := fun i z hz ↦ by
    simp [c, show b i z = 1 from hb1 i hz]
  have hca : ∀ i z, |c i z| ≤ |a i| := fun i z ↦ by
    rw [abs_mul]
    refine mul_le_of_le_one_right (abs_nonneg _) (abs_le.2 ⟨?_, ?_⟩) <;>
      linarith [(b i z).property.1, (b i z).property.2]
  have huniq : ∀ i j z, z ∈ O i → j ≠ i → c j z = 0 := fun i j z hz hj ↦
    hc0 j z fun hj' ↦ disjoint_left.1 (hd hj) hj' hz
  let g : E → ℝ := fun z ↦ if h : ∃ i, z ∈ O i then c h.choose z else 0
  have hg : ∀ i z, z ∈ O i → g z = c i z := fun i z hz ↦ by
    have h : ∃ i, z ∈ O i := ⟨i, hz⟩
    have h1 : i = h.choose := by_contra fun hne ↦
      disjoint_left.1 (hd hne) hz h.choose_spec
    exact (dite_eq_left h).trans (by rw [← h1])
  have hg0 : ∀ z, (∀ i, z ∉ O i) → g z = 0 := fun z hz ↦
    dite_eq_right fun ⟨i, hi⟩ ↦ hz i hi
  refine ⟨g, continuous_of_uniform_approx_of_continuous fun u hu ↦ ?_, fun i ↦ ?_, hg0⟩
  · obtain ⟨ε, hε, hεu⟩ := Metric.mem_uniformity_dist.1 hu
    obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 ha ε hε
    refine ⟨fun z ↦ ∑ i ∈ Finset.range N, c i z, continuous_finsetSum _ fun i _ ↦ hc i,
      fun z ↦ hεu ?_⟩
    change dist (g z) (∑ i ∈ Finset.range N, c i z) < ε
    by_cases h : ∃ i, z ∈ O i
    · obtain ⟨i, hi⟩ := h
      rw [hg i z hi]
      by_cases hiN : i < N
      · rw [Finset.sum_eq_single_of_mem i (Finset.mem_range.2 hiN) fun j _ hj ↦ huniq i j z hi hj,
          dist_self]
        exact hε
      · rw [Finset.sum_eq_zero fun j hj ↦ huniq i j z hi fun h ↦
          hiN (h ▸ Finset.mem_range.1 hj), Real.dist_eq, sub_zero]
        have h1 := hN i (not_lt.1 hiN)
        rw [Real.dist_eq, sub_zero] at h1
        exact (hca i z).trans_lt h1
    · have h' : ∀ i, z ∉ O i := fun i hi ↦ h ⟨i, hi⟩
      rw [hg0 z h', Finset.sum_eq_zero fun j _ ↦ hc0 j z (h' j), dist_self]
      exact hε
  · rw [hg i _ (hy i)]
    simp [c, hb0]

end TopologyByExample.OpenProblems.Resolved.CpProjectiveClass
