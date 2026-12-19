/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ReznichenkoIndexed
public import TopologyByExample.Theorems.CpCountability
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Groupable ω-covers and the Reznichenko property of pointwise convergence

Omit one marker point for each precision. Including all markers for the
first few precisions in a finite test then forces a precise approximation.
Assigning a finite bound on the admissible precisions to each function
lets us thin the selected blocks to disjoint blocks of functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function TopologicalSpace Topology

namespace TopologyByExample.PointwiseFunctionSpace

open SelectionPrinciples

private theorem pointFinite_image {ι Z : Type*} {B : ℕ → Set ι}
    (hd : Pairwise fun i j ↦ Disjoint (B i) (B j)) {g : ι → Z} {z : Z}
    (h : (g ⁻¹' {z}).Finite) : ∀ᶠ n in atTop, z ∉ g '' B n := by
  have he (i : ι) : ∀ᶠ n in atTop, i ∉ B n := by
    have hs : {n | i ∈ B n}.Subsingleton := fun _ hi _ hj ↦
      by_contra fun h ↦ Set.disjoint_left.mp (hd h) hi hj
    rw [← Nat.cofinite_eq_atTop]
    exact hs.finite.compl_mem_cofinite
  refine ((eventually_all_finite h).mpr fun i _ ↦ he i).mono ?_
  rintro n hn ⟨i, hi, hiz⟩
  exact hn i hiz hi

variable {X : Type*} [TopologicalSpace X]

/-- Turn groupings from an interpolating family of open sets into
point-finite blocks of approximants. The exceptional sets for the successive
precisions must form a point-finite family. -/
theorem pointFinite_of_groupable {Y : Type*} [MetricSpace Y]
    (hl : CoverGames.CountableSubcover .omega X)
    (P : Set X → Prop) (hop : ∀ U, P U → IsOpen U)
    (h : ∀ U ∈ omegaCovers X, (∀ V ∈ U, P V) → ∃ W ⊆ U, OmegaGroupable W)
    (z : ℕ → X) (E : ℕ → Set X) (he : ∀ x, ∀ᶠ n in atTop, x ∉ E n)
    (hi : ∀ (n : ℕ) (V W : Set X), IsClosed V → IsOpen W → V ⊆ W →
      ∃ U, P U ∧ V \ E n ⊆ U ∧ U ⊆ W \ {z n})
    {A : Set (PointwiseFunctionSpace X Y)}
    {f : PointwiseFunctionSpace X Y} (hf : f ∈ closure A) (hn : f ∉ A) :
    ∃ B : ℕ → Set (PointwiseFunctionSpace X Y), (∀ n, (B n).Finite ∧ B n ⊆ A) ∧
      (∀ y, ∀ᶠ n in atTop, y ∉ B n) ∧
      ∀ U, IsOpen U → f ∈ U → ∀ᶠ n in atTop, (B n ∩ U).Nonempty := by
  classical
  have : T1Space (PointwiseFunctionSpace X Y) := t1Space inferInstance
  obtain ⟨C, hc, hcnt, hf'⟩ :=
    (countablyTight_of_omega hl (Y := Y) inferInstance).out A f hf
  obtain ⟨r, hr⟩ := countable_iff_exists_injOn.mp hcnt
  let ε (n : ℕ) := 1 / ((n : ℝ) + 1)
  let I := {p : PointwiseFunctionSpace X Y × ℕ // p.1 ∈ C ∧ p.2 ≤ r p.1}
  let g (i : I) := i.val.1
  let d (i : I) (x : X) := dist ((g i).toFun x) (f.toFun x)
  have hd (i : I) : Continuous (d i) :=
    (g i).toContinuousMap.continuous.dist f.toContinuousMap.continuous
  have hs (i : I) : ε i.val.2 / 2 < ε i.val.2 := half_lt_self (by unfold ε; positivity)
  choose U hU hu hsub using fun i : I ↦ hi i.val.2
    {x | d i x ≤ ε i.val.2 / 2} {x | d i x < ε i.val.2}
    (isClosed_le (hd i) continuous_const) (isOpen_lt (hd i) continuous_const)
    (fun _ hx ↦ lt_of_le_of_lt hx (hs i))
  have hp (i : I) : U i ≠ univ :=
    fun e ↦ (hsub i (show z i.val.2 ∈ U i from e.symm ▸ mem_univ _)).2 rfl
  have hw (s : Finset X) : ∃ i, (s : Set X) ⊆ U i := by
    obtain ⟨n, hn'⟩ := ((eventually_all_finset s).mpr fun x _ ↦ he x).exists
    let D := C ∩ r ⁻¹' Iio n
    have hd : D.Finite := Set.Finite.of_finite_image
      ((finite_Iio n).subset (image_subset_iff.mpr inter_subset_right))
      (hr.mono inter_subset_left)
    have hmem : f ∈ closure (C \ D) :=
      closure_sdiff ⟨hf', hd.isClosed.closure_eq.symm ▸ (fun he ↦ hn (hc he.1))⟩
    have hε : 0 < ε n / 2 := by unfold ε; positivity
    obtain ⟨p, ⟨hpc, hpd⟩, he⟩ := exists_mem_of_mem_closure hmem s.finite_toSet
      (fun x ↦ Metric.ball (f.toFun x) (ε n / 2)) (fun _ ↦ Metric.isOpen_ball)
      (fun _ ↦ Metric.mem_ball_self hε)
    refine ⟨⟨(p, n), hpc, le_of_not_gt fun hlt ↦ hpd ⟨hpc, hlt⟩⟩, fun x hx ↦ ?_⟩
    exact hu _ ⟨(Metric.mem_ball.mp (he x hx)).le, hn' x hx⟩
  obtain ⟨B, hb, hd, he⟩ := groupable_indexed h U (fun i ↦ hop _ (hU i)) hU hp hw
  refine ⟨fun n ↦ g '' B n, fun n ↦ ⟨(hb n).image _, image_subset_iff.mpr fun i _ ↦
    hc i.property.1⟩, fun y ↦ pointFinite_image hd ?_, fun W hW hfW ↦ ?_⟩
  · refine Set.Finite.of_finite_image (f := fun i : I ↦ i.val.2)
      ((finite_Iic (r y)).subset ?_) ?_
    · rintro _ ⟨i, hi, rfl⟩
      change i.val.1 = y at hi
      rw [← hi]
      exact i.property.2
    intro i hi j hj hij
    exact Subtype.ext (Prod.ext ((show i.val.1 = y from hi).trans
      (show j.val.1 = y from hj).symm) hij)
  obtain ⟨s, V, hv, hs⟩ := exists_finset_nhds (hW.mem_nhds hfW)
  have hv' : ∀ᶠ n in atTop, ∀ x ∈ s, Metric.ball (f.toFun x) (ε n) ⊆ V x := by
    refine (eventually_all_finset s).mpr fun x _ ↦ ?_
    obtain ⟨δ, hδ, hsub⟩ := Metric.mem_nhds_iff.mp (hv x)
    exact (tendsto_one_div_add_atTop_nhds_zero_nat.eventually_lt_const hδ).mono
      fun _ hn ↦ (Metric.ball_subset_ball hn.le).trans hsub
  obtain ⟨N, hN⟩ := eventually_atTop.mp hv'
  filter_upwards [he (s ∪ (Finset.range N).image z)] with n hn
  obtain ⟨i, hi, him⟩ := hn
  have hir : N ≤ i.val.2 := le_of_not_gt fun hlt ↦
    (hsub i (him (Finset.mem_union_right _ (Finset.mem_image_of_mem z
      (Finset.mem_range.mpr hlt))))).2 rfl
  exact ⟨_, mem_image_of_mem g hi, hs _ fun x hx ↦ hN _ hir x hx
    (hsub i (him (Finset.mem_union_left _ hx))).1⟩

/-- Groupable ω-subcovers on a T₁ domain imply the Reznichenko property
for functions into any metrizable target. -/
theorem reznichenko_of_groupable [T1Space X] {Y : Type*} [TopologicalSpace Y]
    (h : OmegaChooseGroupable X) (hy : MetrizableSpace Y) :
    ReznichenkoSpace (PointwiseFunctionSpace X Y) := by
  let := metrizableSpaceMetric Y
  cases finite_or_infinite X with
  | inl hfin =>
    have : FirstCountableTopology (PointwiseFunctionSpace X Y) :=
      firstCountable inferInstance inferInstance
    have : T1Space (PointwiseFunctionSpace X Y) := t1Space inferInstance
    exact ReznichenkoSpace.of_frechet
  | inr hinf =>
    let z := Infinite.natEmbedding X
    apply ReznichenkoSpace.of_pointFinite
    intro A f hf hn
    refine pointFinite_of_groupable h.omegaLindelof IsOpen (fun _ e ↦ e)
      (fun U hU _ ↦ h U hU) z (fun n ↦ {z n}) ?_ ?_ hf hn
    · intro x
      rw [← Nat.cofinite_eq_atTop]
      have hne : ∀ᶠ n in cofinite, z n ≠ x :=
        ((finite_singleton x).preimage z.injective.injOn).compl_mem_cofinite
      exact hne.mono
        fun n hne heq ↦ hne (show z n = x from (show x = z n from heq).symm)
    exact fun n _ W _ ho hs ↦ ⟨_, ho.sdiff (isClosed_singleton (x := z n)),
      sdiff_subset_sdiff_left hs, Subset.rfl⟩

end TopologyByExample.PointwiseFunctionSpace
