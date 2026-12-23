/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Probability.ProductMeasure
public import Mathlib.Probability.Martingale.Convergence

/-!
# A density theorem for infinite products of probability measures

Let `G 0 ⊆ G 1 ⊆ ⋯` be sets of coordinates which cover all coordinates of a product of probability
spaces, and let `S` be a measurable set. For almost every `x` in `S` the conditional probability of
`S`, given the coordinates of `x` in `G m`, tends to `1`. This is Lévy's upward theorem, with the
conditional probability written as the measure of the set of `z` such that the point with
coordinates `x i` for `i` in `G m` and `z i` for other `i` lies in `S`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open MeasureTheory Filter Set Topology

namespace TopologyByExample.RandomDensity

variable {Z X : Type*} [MeasurableSpace X] {ν : Z → Measure X}
  [∀ i, IsProbabilityMeasure (ν i)]

/-- The point with the coordinates of `x` in `G` and the coordinates of `z` elsewhere. -/
noncomputable def merge (G : Set Z) (x z : Z → X) : Z → X :=
  open Classical in fun i ↦ if i ∈ G then x i else z i

omit [MeasurableSpace X] in
theorem merge_of_mem {G : Set Z} {i : Z} (h : i ∈ G) (x z : Z → X) : merge G x z i = x i := by
  simp [merge, h]

omit [MeasurableSpace X] in
theorem merge_of_notMem {G : Set Z} {i : Z} (h : i ∉ G) (x z : Z → X) : merge G x z i = z i := by
  simp [merge, h]

theorem measurable_merge (G : Set Z) :
    Measurable fun p : (Z → X) × (Z → X) ↦ merge G p.1 p.2 := by
  refine measurable_pi_iff.mpr fun i ↦ ?_
  by_cases h : i ∈ G
  · simp only [merge_of_mem h]
    exact (measurable_pi_apply i).comp measurable_fst
  · simp only [merge_of_notMem h]
    exact (measurable_pi_apply i).comp measurable_snd

variable (ν) in
theorem map_merge (G : Set Z) : ((Measure.infinitePi ν).prod (Measure.infinitePi ν)).map
    (fun p ↦ merge G p.1 p.2) = Measure.infinitePi ν := by
  classical
  refine Measure.eq_infinitePi ν fun s t ht ↦ ?_
  rw [Measure.map_apply (measurable_merge G)
    (.pi s.countable_toSet fun i _ ↦ ht i)]
  have h : (fun p : (Z → X) × (Z → X) ↦ merge G p.1 p.2) ⁻¹' (Set.pi s t) =
      (Set.pi (s.filter (· ∈ G) : Finset Z) t) ×ˢ (Set.pi (s.filter (· ∉ G) : Finset Z) t) := by
    ext ⟨x, z⟩
    simp only [mem_preimage, Set.mem_pi, Finset.mem_coe, mem_prod, Finset.mem_filter]
    constructor
    · exact fun h ↦ ⟨fun i hi ↦ merge_of_mem hi.2 x z ▸ h i hi.1,
        fun i hi ↦ merge_of_notMem hi.2 x z ▸ h i hi.1⟩
    · intro h i hi
      by_cases hG : i ∈ G
      · exact merge_of_mem hG x z ▸ h.1 i ⟨hi, hG⟩
      · exact merge_of_notMem hG x z ▸ h.2 i ⟨hi, hG⟩
  rw [h, Measure.prod_prod, Measure.infinitePi_pi ν fun i _ ↦ ht i,
    Measure.infinitePi_pi ν fun i _ ↦ ht i, Finset.prod_filter_mul_prod_filter_not]

/-- The `σ`-algebra of the coordinates in `G`. -/
@[instance_reducible] private def alg (G : Set Z) : MeasurableSpace (Z → X) :=
  MeasurableSpace.comap (fun x (i : G) ↦ x i) MeasurableSpace.pi

private theorem alg_le (G : Set Z) : alg (X := X) G ≤ MeasurableSpace.pi :=
  Measurable.comap_le (measurable_pi_iff.mpr fun i ↦ measurable_pi_apply i.val)

private theorem alg_mono {G G' : Set Z} (h : G ⊆ G') : alg (X := X) G ≤ alg G' := by
  have : (fun (x : Z → X) (i : G) ↦ x i) =
    (fun (y : G' → X) (i : G) ↦ y ⟨i, h i.property⟩) ∘ fun x i ↦ x i := rfl
  rw [alg, this, ← MeasurableSpace.comap_comp]
  exact MeasurableSpace.comap_mono
    (Measurable.comap_le (measurable_pi_iff.mpr fun i ↦ measurable_pi_apply _))

/-- The conditional probability of a measurable set, given the coordinates in `G`. -/
private theorem condExp_eq (G : Set Z) {S : Set (Z → X)} (hS : MeasurableSet S) :
    (fun x ↦ (Measure.infinitePi ν).real {z | merge G x z ∈ S}) =ᵐ[Measure.infinitePi ν]
      (Measure.infinitePi ν)[S.indicator fun _ ↦ (1 : ℝ) | alg G] := by
  set μ := Measure.infinitePi ν
  have hm := measurable_merge (X := X) G
  have hle (x : Z → X) : μ.real {z | merge G x z ∈ S} ≤ 1 := measureReal_le_one
  have hsm : Measurable[alg G] fun x ↦ μ.real {z | merge G x z ∈ S} := by
    classical
    let j (p : (G → X) × (Z → X)) : Z → X := fun i ↦ if h : i ∈ G then p.1 ⟨i, h⟩ else p.2 i
    have hj : Measurable j := measurable_pi_iff.mpr fun i ↦ by
      by_cases h : i ∈ G
      · simp only [j, h, dite_true]
        exact (measurable_pi_apply _).comp measurable_fst
      · simp only [j, h, dite_false]
        exact (measurable_pi_apply _).comp measurable_snd
    have h : Measurable fun y : G → X ↦ (μ (Prod.mk y ⁻¹' (j ⁻¹' S))).toReal :=
      (measurable_measure_prodMk_left (hj hS)).ennreal_toReal
    have he : (fun x ↦ μ.real {z | merge G x z ∈ S}) =
        (fun y : G → X ↦ (μ (Prod.mk y ⁻¹' (j ⁻¹' S))).toReal) ∘ fun x i ↦ x i := funext fun x ↦ by
      simp only [Function.comp_apply, Measure.real]
      congr 2
    rw [he]
    exact h.comp (comap_measurable _)
  have hint : Integrable (fun x ↦ μ.real {z | merge G x z ∈ S}) μ :=
    .of_bound (hsm.mono (alg_le G) le_rfl).aestronglyMeasurable 1 (.of_forall fun x ↦ by
      rw [Real.norm_of_nonneg measureReal_nonneg]
      exact hle x)
  refine ae_eq_condExp_of_forall_setIntegral_eq (alg_le G)
    ((integrable_const 1).indicator hS) (fun _ _ _ ↦ hint.integrableOn) (fun T hT _ ↦ ?_)
    hsm.stronglyMeasurable.aestronglyMeasurable
  have hTm := alg_le G T hT
  obtain ⟨B, hB, rfl⟩ := hT
  rw [integral_indicator_const _ hS, smul_eq_mul, mul_one, measureReal_restrict_apply hS,
    ← integral_indicator hTm]
  have h1 : μ.real (S ∩ (fun x (i : G) ↦ x i) ⁻¹' B) =
      ((μ.prod μ) {p | p.1 ∈ (fun x (i : G) ↦ x i) ⁻¹' B ∧ merge G p.1 p.2 ∈ S}).toReal := by
    have hmap : μ (S ∩ (fun x (i : G) ↦ x i) ⁻¹' B) = _ :=
      (congrArg (fun m : Measure (Z → X) ↦ m (S ∩ (fun x (i : G) ↦ x i) ⁻¹' B))
        (map_merge ν G)).symm.trans (Measure.map_apply hm (hS.inter hTm))
    rw [measureReal_def, hmap]
    congr 2
    ext ⟨x, z⟩
    have : (fun i : G ↦ merge G x z i) = fun i : G ↦ x i :=
      funext fun i ↦ merge_of_mem i.property x z
    simp only [mem_preimage, mem_inter_iff, mem_ofPred, this]
    exact and_comm
  rw [h1]
  change _ = ((μ.prod μ) (Prod.fst ⁻¹' ((fun x (i : G) ↦ x i) ⁻¹' B) ∩
    (fun p ↦ merge G p.1 p.2) ⁻¹' S)).toReal
  rw [Measure.prod_apply ((measurable_fst hTm).inter (hm hS)),
    ← integral_toReal (measurable_measure_prodMk_left
      ((measurable_fst hTm).inter (hm hS))).aemeasurable (.of_forall fun x ↦ measure_lt_top _ _)]
  refine integral_congr_ae (.of_forall fun x ↦ ?_)
  by_cases hx : x ∈ (fun x (i : G) ↦ x i) ⁻¹' B
  · simp only [indicator_of_mem hx, Measure.real]
    congr 2
    ext z
    exact ⟨fun h ↦ ⟨hx, h⟩, fun h ↦ h.2⟩
  · simp only [indicator_of_notMem hx]
    have : Prod.mk x ⁻¹' (Prod.fst ⁻¹' ((fun x (i : G) ↦ x i) ⁻¹' B) ∩
        (fun p : (Z → X) × (Z → X) ↦ merge G p.1 p.2) ⁻¹' S) = ∅ :=
      eq_empty_of_forall_notMem fun z h ↦ hx h.1
    rw [this, measure_empty, ENNReal.toReal_zero]

/-- For almost every point `x` of a measurable set `S`, the conditional probability of `S` given
the coordinates of `x` in `G m` is eventually larger than `r < 1`. -/
theorem ae_eventually_lt {G : ℕ → Set Z} (hG : Monotone G) (hu : ∀ i, ∃ m, i ∈ G m)
    {S : Set (Z → X)} (hS : MeasurableSet S) {r : ℝ} (hr : r < 1) :
    ∀ᵐ x ∂Measure.infinitePi ν, x ∈ S →
      ∀ᶠ m in atTop, r < (Measure.infinitePi ν).real {z | merge (G m) x z ∈ S} := by
  let ℱ : Filtration ℕ (MeasurableSpace.pi : MeasurableSpace (Z → X)) :=
    { seq := fun m ↦ alg (G m)
      mono' := fun _ _ h ↦ alg_mono (hG h)
      le' := fun _ ↦ alg_le _ }
  have hsup : (⨆ m, ℱ m) = (MeasurableSpace.pi : MeasurableSpace (Z → X)) := by
    refine le_antisymm (iSup_le fun m ↦ alg_le _) (iSup_le fun i ↦ ?_)
    obtain ⟨m, hm⟩ := hu i
    refine le_trans ?_ (le_iSup (fun m ↦ (ℱ m : MeasurableSpace (Z → X))) m)
    have : (fun x : Z → X ↦ x i) = (fun y : G m → X ↦ y ⟨i, hm⟩) ∘ fun x i ↦ x i := rfl
    rw [this, ← MeasurableSpace.comap_comp]
    exact MeasurableSpace.comap_mono (measurable_pi_apply _).comap_le
  have hint : Integrable (S.indicator fun _ ↦ (1 : ℝ)) (Measure.infinitePi ν) :=
    (integrable_const 1).indicator hS
  have h1 := hint.tendsto_ae_condExp (ℱ := ℱ) (by
    rw [hsup]
    exact stronglyMeasurable_const.indicator hS)
  have h2 := ae_all_iff.mpr fun m ↦ condExp_eq (ν := ν) (G m) hS
  filter_upwards [h1, h2] with x h1 h2 hx
  rw [indicator_of_mem hx] at h1
  filter_upwards [h1.eventually_const_lt hr] with m hm
  exact hm.trans_eq (h2 m).symm

/-- Let the set of naturals `H x` depend only on the coordinates in `G 0`. For almost every `x`, if
for infinitely many `m` some `n` in `H x` is such that `Q n` has conditional probability at least
`1 / 2` given the coordinates of `x` in `G m`, then `x` belongs to `Q n` for some `n` in `H x`. -/
theorem ae_exists_mem {G : ℕ → Set Z} (hG : Monotone G) (hu : ∀ i, ∃ m, i ∈ G m)
    {H : (Z → X) → Set ℕ} (hH : ∀ n, MeasurableSet {x | n ∈ H x})
    (hd : ∀ x y, (∀ i ∈ G 0, x i = y i) → H x = H y) {Q : ℕ → Set (Z → X)}
    (hQ : ∀ n, MeasurableSet (Q n)) : ∀ᵐ x ∂Measure.infinitePi ν,
      {m | ∃ n ∈ H x, 1 / 2 ≤ (Measure.infinitePi ν).real {z | merge (G m) x z ∈ Q n}}.Infinite →
      ∃ n ∈ H x, x ∈ Q n := by
  have hS : MeasurableSet {x | ∀ n, n ∈ H x → x ∉ Q n} := by
    rw [ofPred_forall]
    exact .iInter fun n ↦ (hH n).imp (hQ n).compl
  filter_upwards [ae_eventually_lt (ν := ν) hG hu hS (by norm_num : (1 / 2 : ℝ) < 1)] with x hx hi
  by_contra! hno
  obtain ⟨m₀, hm₀⟩ := eventually_atTop.mp (hx hno)
  obtain ⟨m, ⟨n, hn, hm⟩, hmm⟩ := hi.exists_gt m₀
  have h1 : 1 / 2 < (Measure.infinitePi ν).real
      {z | merge (G m) x z ∈ {x | ∀ n, n ∈ H x → x ∉ Q n}} := hm₀ m hmm.le
  have hSm : MeasurableSet {z | merge (G m) x z ∈ {x | ∀ n, n ∈ H x → x ∉ Q n}} :=
    (measurable_merge (G m)).comp measurable_prodMk_left hS
  have hdis : Disjoint {z | merge (G m) x z ∈ Q n}
      {z | merge (G m) x z ∈ {x | ∀ n, n ∈ H x → x ∉ Q n}} := by
    refine disjoint_left.mpr fun z hz hz' ↦ hz' n ?_ hz
    rwa [hd _ x fun i hi ↦ merge_of_mem (hG (Nat.zero_le m) hi) x z]
  have h2 := measureReal_union (μ := Measure.infinitePi ν) hdis hSm
  have h3 : (Measure.infinitePi ν).real ({z | merge (G m) x z ∈ Q n} ∪
    {z | merge (G m) x z ∈ {x | ∀ n, n ∈ H x → x ∉ Q n}}) ≤ 1 := measureReal_le_one
  linarith

end TopologyByExample.RandomDensity
