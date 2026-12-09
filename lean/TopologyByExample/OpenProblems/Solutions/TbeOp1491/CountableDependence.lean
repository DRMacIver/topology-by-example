/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Logic.Function.DependsOn
public import Mathlib.Probability.Distributions.Gaussian.Real
public import Mathlib.Probability.ProductMeasure
public import TopologyByExample.Spaces.SorgenfreyLine

/-!
# Countable dependence on powers of the Sorgenfrey line

Every power `J → ℝₗ` of the Sorgenfrey line satisfies the countable chain condition. Instead of
the usual `Δ`-system argument for products of separable spaces, we use the product of Gaussian
probability measures: every nonempty open set contains a basic cylinder `∏_{j ∈ F} [a j, b j)`,
which has positive measure, and a disjoint family of sets of positive measure is countable.
Consequently every clopen subset of `J → ℝₗ` depends on countably many coordinates, and so does
every continuous map `(J → ℝₗ) → ℝₗ`. Coordinate-dependence arguments of this kind underlie
Ridderbos's reduction of group structures on powers to powers of exponent the `π`-weight.

## Main results

* `countable_of_pairwise_disjoint`: the countable chain condition for `J → ℝₗ`.
* `exists_countable_dependsOn_of_isClopen`: a clopen set depends on countably many coordinates.
* `exists_countable_dependsOn_of_continuous`: so does a continuous map `(J → ℝₗ) → ℝₗ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function MeasureTheory ProbabilityTheory
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1491

open TopologyByExample.SorgenfreyLine


variable {J : Type*}

/-- The basic cylinder of the points `x` with `x j ∈ [a j, b j)` for every `j ∈ F`. -/
noncomputable def basicCylinder (F : Finset J) (a b : J → ℝₗ) : Set (J → ℝₗ) :=
  (F : Set J).pi fun j => Ico (a j) (b j)

/-- Every open set contains a basic cylinder around each of its points. -/
theorem exists_basicCylinder_subset {U : Set (J → ℝₗ)} (hU : IsOpen U) {x : J → ℝₗ}
    (hx : x ∈ U) :
    ∃ F : Finset J, ∃ b : J → ℝₗ, (∀ j, x j < b j) ∧ basicCylinder F x b ⊆ U := by
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hU x hx
  have : ∀ j, ∃ y, x j < y ∧ (j ∈ I → Ico (x j) y ⊆ u j) := by
    intro j
    by_cases hj : j ∈ I
    · obtain ⟨y, hy, h⟩ := SorgenfreyLine.isOpen_iff.1 (hu j hj).1 (x j) (hu j hj).2
      exact ⟨y, hy, fun _ => h⟩
    · obtain ⟨y, hy⟩ := exists_gt (x j)
      exact ⟨y, hy, fun h => absurd h hj⟩
  choose b hb hbu using this
  exact ⟨I, b, hb, fun z hz => hsub fun j hj => hbu j hj (hz j hj)⟩

/-- The Borel `σ`-algebra of the real line, transported to the Sorgenfrey line (it is only used
as an auxiliary measurable structure). -/
@[instance_reducible] noncomputable def sorgenfreyMeasurableSpace : MeasurableSpace ℝₗ :=
  inferInstanceAs (MeasurableSpace ℝ)

attribute [local instance] sorgenfreyMeasurableSpace

/-- Half-open intervals are measurable for `sorgenfreyMeasurableSpace`. -/
theorem measurableSet_Ico_sorgenfrey (a b : ℝₗ) : MeasurableSet (Ico a b) :=
  (measurableSet_Ico : MeasurableSet (Ico (toReal a) (toReal b)))

/-- The standard Gaussian measure, as a probability measure on the Sorgenfrey line. -/
noncomputable def gaussianMeasure : Measure ℝₗ := gaussianReal 0 1

local instance : IsProbabilityMeasure gaussianMeasure :=
  inferInstanceAs (IsProbabilityMeasure (gaussianReal 0 1))

/-- A nondegenerate half-open interval has positive Gaussian measure. -/
theorem gaussianMeasure_Ico_pos {a b : ℝₗ} (h : a < b) : 0 < gaussianMeasure (Ico a b) := by
  have hv : (volume : Measure ℝ) (Ico (toReal a) (toReal b)) ≠ 0 := by
    rw [Real.volume_Ico]; simpa using (toReal_lt_toReal.2 h)
  exact pos_iff_ne_zero.2 fun h0 => hv (gaussianReal_absolutelyContinuous' 0 one_ne_zero h0)

/-- A basic cylinder has positive measure for the product of Gaussian measures. -/
theorem infinitePi_basicCylinder_pos (F : Finset J) {a b : J → ℝₗ} (h : ∀ j, a j < b j) :
    0 < Measure.infinitePi (fun _ : J => gaussianMeasure) (basicCylinder F a b) := by
  have := Measure.infinitePi_pi (μ := fun _ : J => gaussianMeasure) (s := F)
    (t := fun j => Ico (a j) (b j)) (fun j _ => measurableSet_Ico_sorgenfrey _ _)
  rw [basicCylinder, this]
  exact pos_iff_ne_zero.2
    (Finset.prod_ne_zero_iff.2 fun j _ => (gaussianMeasure_Ico_pos (h j)).ne')

/-- Basic cylinders are measurable for the product `σ`-algebra. -/
theorem measurableSet_basicCylinder (F : Finset J) (a b : J → ℝₗ) :
    MeasurableSet (basicCylinder F a b) :=
  MeasurableSet.pi F.countable_toSet fun _ _ => measurableSet_Ico_sorgenfrey _ _

/-- Every power of the Sorgenfrey line satisfies the countable chain condition: a family of
pairwise disjoint nonempty open sets is countable. Each member contains a basic cylinder, and
basic cylinders have positive measure for the product of Gaussian measures. -/
theorem countable_of_pairwise_disjoint {ι : Type*} (U : ι → Set (J → ℝₗ))
    (hU : ∀ i, IsOpen (U i)) (hne : ∀ i, (U i).Nonempty) (hd : Pairwise (Disjoint on U)) :
    Countable ι := by
  have h : ∀ i, ∃ F : Finset J, ∃ a b : J → ℝₗ,
      (∀ j, a j < b j) ∧ basicCylinder F a b ⊆ U i := by
    intro i
    obtain ⟨x, hx⟩ := hne i
    obtain ⟨F, b, hb, hs⟩ := exists_basicCylinder_subset (hU i) hx
    exact ⟨F, x, b, hb, hs⟩
  choose F a b hab hs using h
  have := Measure.countable_meas_pos_of_disjoint_iUnion
    (μ := Measure.infinitePi (fun _ : J => gaussianMeasure))
    (fun i => measurableSet_basicCylinder (F i) (a i) (b i))
    (fun i k hik => (hd hik).mono (hs i) (hs k))
  exact countable_univ_iff.1 (this.mono fun i _ => infinitePi_basicCylinder_pos (F i) (hab i))

/-- Basic cylinders are open. -/
theorem isOpen_basicCylinder (F : Finset J) (a b : J → ℝₗ) : IsOpen (basicCylinder F a b) :=
  isOpen_set_pi F.finite_toSet fun _ _ => isOpen_Ico _ _

/-- The corner `a` belongs to the basic cylinder `basicCylinder F a b` when `a < b`. -/
theorem self_mem_basicCylinder (F : Finset J) {a b : J → ℝₗ} (h : ∀ j, a j < b j) :
    a ∈ basicCylinder F a b :=
  fun j _ => ⟨le_rfl, h j⟩

/-- Every clopen subset of a power of the Sorgenfrey line depends on countably many
coordinates: it is the closure of the union of a maximal disjoint family of basic cylinders
inside it, which is countable by the countable chain condition. -/
theorem exists_countable_dependsOn_of_isClopen {C : Set (J → ℝₗ)} (hC : IsClopen C) :
    ∃ A : Set J, A.Countable ∧ DependsOn (· ∈ C) A := by
  classical
  -- a maximal disjoint family of basic cylinders inside `C`
  let B : Set (Set (J → ℝₗ)) :=
    {V | ∃ F : Finset J, ∃ a b : J → ℝₗ, (∀ j, a j < b j) ∧ V = basicCylinder F a b ∧ V ⊆ C}
  let S : Set (Set (Set (J → ℝₗ))) := {𝓕 | 𝓕 ⊆ B ∧ 𝓕.PairwiseDisjoint id}
  obtain ⟨𝓕, h𝓕⟩ := zorn_subset S fun c hcS hc => by
    refine ⟨⋃₀ c, ⟨sUnion_subset fun 𝓖 h𝓖 => (hcS h𝓖).1, ?_⟩, fun _ => subset_sUnion_of_mem⟩
    rintro V ⟨𝓖, h𝓖, hV⟩ W ⟨𝓗, h𝓗, hW⟩ hVW
    rcases hc.total h𝓖 h𝓗 with h | h
    · exact (hcS h𝓗).2 (h hV) hW hVW
    · exact (hcS h𝓖).2 hV (h hW) hVW
  have hB : ∀ V ∈ 𝓕, ∃ F : Finset J, ∃ a b : J → ℝₗ,
      (∀ j, a j < b j) ∧ V = basicCylinder F a b ∧ V ⊆ C :=
    fun V hV => h𝓕.prop.1 hV
  choose! F a b hab hV hVC using hB
  have hcount : 𝓕.Countable := by
    have := countable_of_pairwise_disjoint (fun V : 𝓕 => (V : Set (J → ℝₗ)))
      (fun V => (hV V V.prop).symm ▸ isOpen_basicCylinder _ _ _)
      (fun V => (hV V V.prop).symm ▸ ⟨_, self_mem_basicCylinder _ (hab V V.prop)⟩)
      (fun V W hVW => h𝓕.prop.2 V.prop W.prop (Subtype.coe_ne_coe.2 hVW))
    exact countable_coe_iff.1 this
  refine ⟨⋃ V ∈ 𝓕, (F V : Set J), hcount.biUnion fun V _ => (F V).countable_toSet, ?_⟩
  set A := ⋃ V ∈ 𝓕, (F V : Set J)
  -- the union `W` of the family depends on `A`
  have hW : ∀ z z' : J → ℝₗ, (∀ j ∈ A, z j = z' j) → z ∈ ⋃₀ 𝓕 → z' ∈ ⋃₀ 𝓕 := by
    rintro z z' hzz' ⟨V, hV𝓕, hzV⟩
    refine ⟨V, hV𝓕, ?_⟩
    rw [hV V hV𝓕] at hzV ⊢
    intro j hj
    rw [← hzz' j (mem_biUnion hV𝓕 hj)]
    exact hzV j hj
  -- `W` is dense in `C`
  have hdense : C ⊆ closure (⋃₀ 𝓕) := by
    intro x hx
    rw [mem_closure_iff]
    intro o ho hxo
    obtain ⟨G, c, hc, hGc⟩ := exists_basicCylinder_subset (ho.inter hC.isOpen) ⟨hxo, hx⟩
    by_contra hdisj
    have hmem : basicCylinder G x c ∈ B := ⟨G, x, c, hc, rfl, hGc.trans inter_subset_right⟩
    have hnot : basicCylinder G x c ∉ 𝓕 := fun h => hdisj
      ⟨x, hGc (self_mem_basicCylinder G hc) |>.1, ⟨_, h, self_mem_basicCylinder G hc⟩⟩
    have hins : insert (basicCylinder G x c) 𝓕 ∈ S := by
      refine ⟨insert_subset hmem h𝓕.prop.1, h𝓕.prop.2.insert fun V hV _ => ?_⟩
      refine disjoint_left.2 fun z hz hzV => hdisj ⟨z, (hGc hz).1, ⟨V, hV, hzV⟩⟩
    exact hnot (h𝓕.2 hins (subset_insert _ _) (mem_insert _ _))
  intro x y hxy
  apply propext
  suffices ∀ x y : J → ℝₗ, (∀ j ∈ A, x j = y j) → x ∈ C → y ∈ C from
    ⟨this x y hxy, this y x fun j hj => (hxy j hj).symm⟩
  intro x y hxy hx
  rw [← hC.isClosed.closure_eq]
  refine closure_mono (sUnion_subset fun V hV => hVC V hV) ?_
  rw [mem_closure_iff]
  intro o ho hyo
  obtain ⟨G, c, hc, hGc⟩ := exists_basicCylinder_subset ho hyo
  obtain ⟨z, hzN, hzW⟩ := mem_closure_iff.1 (hdense hx)
    (basicCylinder (G.filter (· ∈ A)) y c) (isOpen_basicCylinder _ _ _) fun j hj => by
      rw [Finset.coe_filter] at hj
      rw [hxy j hj.2]
      exact ⟨le_rfl, hc j⟩
  refine ⟨fun j => if j ∈ A then z j else y j, hGc fun j hj => ?_,
    hW z _ (fun j hj => by simp [hj]) hzW⟩
  by_cases hjA : j ∈ A
  · simp only [hjA, ite_true]
    exact hzN j (Finset.mem_coe.2 (Finset.mem_filter.2 ⟨Finset.mem_coe.1 hj, hjA⟩))
  · simp only [hjA, ite_false]
    exact ⟨le_rfl, hc j⟩

/-- Every continuous map from a power of the Sorgenfrey line to the Sorgenfrey line depends on
countably many coordinates: the clopen rays `(-∞, q)`, `q` rational, separate points. -/
theorem exists_countable_dependsOn_of_continuous {f : (J → ℝₗ) → ℝₗ} (hf : Continuous f) :
    ∃ A : Set J, A.Countable ∧ DependsOn f A := by
  have h := fun q : ℚ =>
    exists_countable_dependsOn_of_isClopen ((isClopen_Iio (q : ℝₗ)).preimage hf)
  choose A hA hdep using h
  refine ⟨⋃ q, A q, countable_iUnion hA, ?_⟩
  have key : ∀ x y : J → ℝₗ, (∀ j ∈ ⋃ q, A q, x j = y j) → ¬ f x < f y := by
    intro x y hxy hlt
    obtain ⟨q, hxq, hqy⟩ := exists_rat_btwn hlt
    have : (x ∈ f ⁻¹' Iio (q : ℝₗ)) = (y ∈ f ⁻¹' Iio (q : ℝₗ)) :=
      hdep q fun j hj => hxy j (mem_iUnion_of_mem q hj)
    exact (lt_asymm hqy) (this ▸ hxq : y ∈ f ⁻¹' Iio (q : ℝₗ))
  intro x y hxy
  exact le_antisymm (not_lt.1 (key y x fun j hj => (hxy j hj).symm)) (not_lt.1 (key x y hxy))

end TopologyByExample.OpenProblems.Solutions.TbeOp1491
