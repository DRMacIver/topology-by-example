/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwoColumnCardinals
public import TopologyByExample.Axioms.CichonDiagram
import all TopologyByExample.Theorems.TwoColumnCardinals
import Mathlib.Probability.BorelCantelli
import Mathlib.Probability.Distributions.Uniform
import Mathlib.Probability.Independence.InfinitePi
import Mathlib.Probability.Kernel.Representation
import Mathlib.SetTheory.Cardinal.Regular

/-!
# The covering number of the null ideal and the two-column principle

The two-column principle fails if `cov(𝒩) = 𝔠`.

Choose `ω n < 2 ^ n` independently and uniformly. Let `L` be the filter of the sets which almost
surely contain almost all of the pairs `(n, ω n)`. By the Borel–Cantelli lemmas, a set not in `L`
almost surely misses infinitely many of these pairs, and `ω` almost surely differs almost
everywhere from any given function. Fewer than `cov(𝒩)` such conditions can be satisfied at once.
So the graphs of functions can be used in place of the strips which refute the principle if
`𝔟 = 𝔠`. The principle itself implies that `𝔠` is regular.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set Filter MeasureTheory ProbabilityTheory
open TopologyByExample.CardinalCharacteristics
open scoped ENNReal

namespace TopologyByExample

namespace SetTheory

/-- Fewer than `cov(𝒩)` properties, each holding almost surely for a probability measure on a
standard Borel space, hold together at some point. -/
theorem exists_forall_of_cardinal_lt_nullCoveringNumber {Y J : Type} [MeasurableSpace Y]
    [StandardBorelSpace Y] (μ : Measure Y) [IsProbabilityMeasure μ] (hJ : #J < nullCoveringNumber)
    {p : J → Y → Prop} (hp : ∀ j, ∀ᵐ y ∂μ, p j y) : ∃ y, ∀ j, p j y := by
  have : Nonempty Y := nonempty_of_isProbabilityMeasure μ
  obtain ⟨T, hT, hTμ⟩ := μ.exists_measurable_map_eq
  let N (j : J) : Set ℝ := ⋃ k : ℤ, (· + (k : ℝ)) ⁻¹' (Subtype.val '' (T ⁻¹' {y | ¬p j y}))
  have hN (j : J) : volume (N j) = 0 := by
    refine measure_iUnion_null fun k ↦ ?_
    rw [measure_preimage_add_right]
    have h1 : volume (T ⁻¹' {y | ¬p j y}) = 0 :=
      QuasiMeasurePreserving.preimage_null
        (⟨hT.aemeasurable, hTμ.le.absolutelyContinuous⟩ : QuasiMeasurePreserving T volume μ) (hp j)
    rwa [← comap_subtypeVal_apply measurableSet_Icc]
  have hne : ⋃₀ range N ≠ Set.univ := fun h ↦ (mk_range_le.trans_lt hJ).not_ge <|
    csInf_le' ⟨range N, forall_mem_range.mpr hN, h, rfl⟩
  obtain ⟨x, hx⟩ := (ne_univ_iff_exists_notMem _).mp hne
  have hxI : Int.fract x ∈ unitInterval := ⟨Int.fract_nonneg x, (Int.fract_lt_one x).le⟩
  refine ⟨T ⟨_, hxI⟩, fun j ↦ by_contra fun h ↦ hx ?_⟩
  refine mem_sUnion.mpr ⟨_, ⟨j, rfl⟩, mem_iUnion.mpr ⟨-⌊x⌋, ⟨_, hxI⟩, h, ?_⟩⟩
  simp [Int.fract, sub_eq_add_neg]

end SetTheory

namespace CompactHausdorff.Cohen

open SetTheory

/-- The uniform distribution on the numbers below `2 ^ n`. -/
private noncomputable def coin (n : ℕ) : Measure ℕ :=
  .uniformOfFinset (Finset.range (2 ^ n))

private instance (n : ℕ) : IsProbabilityMeasure (coin n) := ⟨by
  rw [coin, Measure.uniformOfFinset_apply]
  simp only [mem_univ, Finset.filter_true, Finset.card_range]
  exact ENNReal.div_self (by simp) (ENNReal.natCast_ne_top _)⟩

private theorem coin_singleton_le (n k : ℕ) : coin n {k} ≤ (2 ^ n : ℝ≥0∞)⁻¹ := by
  rw [coin, Measure.uniformOfFinset_apply_singleton]
  split_ifs <;> simp

/-- The distribution of a sequence of independent numbers below the powers of two. -/
private noncomputable def coins : Measure (ℕ → ℕ) := Measure.infinitePi coin

private instance : IsProbabilityMeasure coins := by unfold coins; infer_instance

private theorem coins_apply (n : ℕ) (A : Set ℕ) : coins {ω | ω n ∈ A} = coin n A := by
  have := Measure.infinitePi_pi coin (s := {n}) (t := fun _ ↦ A) fun _ _ ↦ .of_discrete
  simpa [Set.pi, coins] using this

private theorem ae_eventually_ne (f : ℕ → ℕ) : ∀ᵐ ω ∂coins, ∀ᶠ n in cofinite, ω n ≠ f n := by
  have hs : ∑' n, coins {ω | ω n ∈ ({f n} : Set ℕ)} ≠ ∞ := by
    have h2 : ∑' n : ℕ, (2 ^ n : ℝ≥0∞)⁻¹ ≠ ∞ := by
      simp_rw [ENNReal.inv_pow, ENNReal.tsum_geometric, ENNReal.one_sub_inv_two, inv_inv]
      exact ENNReal.ofNat_ne_top
    exact ne_top_of_le_ne_top h2 (tsum_le_tsum fun n ↦
      (coins_apply n _).trans_le (coin_singleton_le n _))
  exact (ae_finite_setOfPred_mem hs).mono fun ω h ↦ h.subset fun n hn ↦ by simpa using hn

/-- For each sequence of sets, almost surely almost all members lie in the sets, or almost surely
infinitely many do not. -/
private theorem ae_eventually_or_ae_frequently (A : ℕ → Set ℕ) :
    (∀ᵐ ω ∂coins, ∀ᶠ n in atTop, ω n ∈ A n) ∨ ∀ᵐ ω ∂coins, ∃ᶠ n in atTop, ω n ∉ A n := by
  let s (n : ℕ) : Set (ℕ → ℕ) := {ω | ω n ∈ (A n)ᶜ}
  have hm (n : ℕ) : MeasurableSet (s n) := measurable_pi_apply n .of_discrete
  by_cases h : ∑' n, coins (s n) = ∞
  · right
    have hind : iIndepSet s coins := by
      rw [iIndepSet_iff_meas_biInter hm]
      intro t
      have := Measure.infinitePi_pi coin (s := t) (t := fun n ↦ (A n)ᶜ) fun _ _ ↦ .of_discrete
      simp only [s, coins_apply]
      rw [← this, coins]
      congr 1
      ext ω
      simp [Set.pi]
    have h1 := measure_limsup_eq_one hm hind h
    have h2 := (mem_ae_iff_prob_eq_one (MeasurableSet.measurableSet_limsup hm)).mpr h1
    filter_upwards [h2] with ω hω
    simpa [mem_limsup_iff_frequently_mem, s] using hω
  · left
    filter_upwards [ae_finite_setOfPred_mem h] with ω hω
    rw [← Nat.cofinite_eq_atTop]
    exact hω.subset fun n hn ↦ hn

/-- The filter of the sets which almost surely contain almost all of the graph. -/
private def graphFilter : Filter ℕ where
  sets := {E | ∀ᵐ ω ∂coins, ∀ᶠ n in atTop, ω n ∈ {k | Nat.pair n k ∈ E}}
  univ_sets := by simp
  sets_of_superset {E F} (h : ∀ᵐ ω ∂coins, _) hEF := h.mono fun _ hω ↦ hω.mono fun _ hn ↦ hEF hn
  inter_sets {E F} (h : ∀ᵐ ω ∂coins, _) (h' : ∀ᵐ ω ∂coins, _) :=
    (h.and h').mono fun _ hω ↦ Filter.Eventually.and hω.1 hω.2

private theorem mem_graphFilter {E : Set ℕ} :
    E ∈ graphFilter ↔ ∀ᵐ ω ∂coins, ∀ᶠ n in atTop, ω n ∈ {k | Nat.pair n k ∈ E} := Iff.rfl

private instance : graphFilter.NeBot := by
  rw [neBot_iff, ne_eq, ← empty_mem_iff_bot, mem_graphFilter]
  intro h
  obtain ⟨ω, hω⟩ := h.exists
  obtain ⟨n, hn⟩ := hω.exists
  exact hn

/-- The graph of a function. -/
private def graph (f : ℕ → ℕ) : Set ℕ := range fun n ↦ Nat.pair n (f n)

private theorem finite_graph_inter {f g : ℕ → ℕ} (h : ∀ᶠ n in cofinite, f n ≠ g n) :
    (graph f ∩ graph g).Finite := by
  refine (h.image fun n ↦ Nat.pair n (f n)).subset ?_
  rintro _ ⟨⟨n, rfl⟩, m, hm⟩
  obtain ⟨rfl, hm⟩ := Nat.pair_eq_pair.mp hm
  exact ⟨m, fun hne ↦ hne hm.symm, rfl⟩

private theorem infinite_graph_sdiff {f : ℕ → ℕ} {E : Set ℕ}
    (h : ∃ᶠ n in atTop, f n ∉ {k | Nat.pair n k ∈ E}) : (graph f \ E).Infinite := by
  refine ((Nat.frequently_atTop_iff_infinite.mp h).image (f := fun n ↦ Nat.pair n (f n))
    fun m _ n _ hmn ↦ (Nat.pair_eq_pair.mp hmn).1).mono ?_
  rintro _ ⟨n, hn, rfl⟩
  exact ⟨⟨n, rfl⟩, hn⟩

/-- For a well-ordered list of sets with initial segments shorter than `cov(𝒩)` there are almost
disjoint pairs of disjoint sets leaving all earlier sets which are not in the filter. -/
private theorem exists_graph_columns {K : Type} [LinearOrder K] [WellFoundedLT K]
    (hK : ∀ i : K, #(Iio i) < nullCoveringNumber) (E : K → Set ℕ) :
    ∃ A B : K → Set ℕ, (∀ i, Disjoint (A i) (B i)) ∧ (∀ i j, i ≠ j → (A i ∩ A j).Finite) ∧
      ∀ v i, v < i → E v ∉ graphFilter → ¬A i ⊆ E v ∧ ¬B i ⊆ E v := by
  classical
  have hpick (i : K) (old : Iio i → ℕ → ℕ) : ∃ ω : ℕ → ℕ, ∀ j : Iio i,
      (∀ᶠ n in cofinite, old j n ≠ ω n) ∧ (E j ∉ graphFilter → (graph ω \ E j).Infinite) := by
    refine exists_forall_of_cardinal_lt_nullCoveringNumber coins (hK i) fun j ↦ ?_
    refine ((ae_eventually_ne (old j)).mono fun ω h ↦ h.mono fun _ ↦ Ne.symm).and ?_
    by_cases hj : E j ∈ graphFilter
    · exact .of_forall fun _ h ↦ (h hj).elim
    · exact ((ae_eventually_or_ae_frequently _).resolve_left hj).mono fun ω h _ ↦
        infinite_graph_sdiff h
  choose step hstep using hpick
  let f : K → ℕ → ℕ := wellFounded_lt.fix fun i old ↦ step i fun j ↦ old j j.property
  have hf (i : K) : f i = step i fun j ↦ f j := WellFounded.fix_eq _ _ _
  have hf1 (i j : K) (h : j < i) : (graph (f j) ∩ graph (f i)).Finite := by
    rw [hf i]
    exact finite_graph_inter (hstep i (fun j ↦ f j) ⟨j, h⟩).1
  let g (i : K) : ℕ → ℕ := step i fun _ ↦ f i
  refine ⟨fun i ↦ graph (f i), fun i ↦ graph (g i) \ graph (f i), fun i ↦ disjoint_sdiff_right,
    fun i j hij ↦ ?_, fun v i hv hE ↦ ⟨fun hs ↦ ?_, fun hs ↦ ?_⟩⟩
  · rcases hij.lt_or_gt with h | h
    · exact hf1 j i h
    · rw [inter_comm]
      exact hf1 i j h
  · have h1 := (hstep i (fun j ↦ f j) ⟨v, hv⟩).2 hE
    rw [← hf i] at h1
    obtain ⟨x, hx, hxE⟩ := h1.nonempty
    exact hxE (hs hx)
  · obtain ⟨h1, h2⟩ := hstep i (fun _ ↦ f i) ⟨v, hv⟩
    obtain ⟨x, ⟨hx, hxE⟩, hx'⟩ := ((h2 hE).sdiff (finite_graph_inter h1)).nonempty
    exact hxE (hs ⟨hx, fun hxf ↦ hx' ⟨hxf, hx⟩⟩)

/-- The two-column principle implies that the continuum is regular. -/
private theorem isRegular_of_cover {I : Type} [LinearOrder I] {D : I → Set (Set ℕ)}
    (hD : Monotone D) (hcov : ∀ E, ∃ i, E ∈ D i) (hpow : ∀ i, 2 ^ #(D i) ≤ 𝔠) :
    (𝔠 : Cardinal.{0}).IsRegular := by
  refine ⟨aleph0_le_continuum, le_of_not_gt fun hlt ↦ ?_⟩
  set c : Cardinal.{0} := (𝔠 : Cardinal.{0}).ord.cof with hc
  have hcω : ℵ₀ ≤ c := Ordinal.aleph0_le_cof_iff.mpr
    (Ordinal.one_lt_cof_iff.mpr (isSuccLimit_ord aleph0_le_continuum))
  -- No member of the cover has size `cof 𝔠`, by König's theorem.
  have hsmall (i : I) : #(D i) < c := by
    by_contra! h
    refine (lt_power_cof_ord aleph0_le_continuum).not_ge ?_
    rw [← hc, ← two_power_aleph0, ← power_mul, aleph0_mul_eq hcω, two_power_aleph0]
    exact (power_le_power_left two_ne_zero h).trans (hpow i)
  obtain ⟨S, hS⟩ := le_mk_iff_exists_set.mp (hlt.le.trans_eq (by simp : 𝔠 = #(Set ℕ)))
  choose f hf using hcov
  have hall : (⋃ s : S, D (f s)) = Set.univ := by
    refine eq_univ_of_forall fun E ↦ ?_
    have : ¬S ⊆ D (f E) := fun hsub ↦
      ((mk_le_mk_of_subset hsub).trans_lt (hsmall _)).ne hS
    obtain ⟨s, hs, hsE⟩ := not_subset.mp this
    exact mem_iUnion.mpr ⟨⟨s, hs⟩, hD (le_of_not_ge fun hle ↦ hsE (hD hle (hf s))) (hf E)⟩
  refine hlt.not_ge ?_
  calc 𝔠 = #(Set ℕ) := by simp
    _ = #(⋃ s : S, D (f s)) := by rw [hall, mk_univ]
    _ ≤ #S * ⨆ s : S, #(D (f s)) := mk_iUnion_le _
    _ ≤ c * c := mul_le_mul' hS.le (ciSup_le' fun s ↦ (hsmall _).le)
    _ = c := mul_eq_self hcω

/-- The two-column principle fails if every list of `𝔠` sets has almost disjoint pairs of disjoint
sets which leave all earlier sets not in some filter. -/
private theorem not_hypothesis_of_columns (hcol : ∀ E : (𝔠 : Cardinal.{0}).ord.ToType → Set ℕ,
    ∃ (L : Filter ℕ) (A B : (𝔠 : Cardinal.{0}).ord.ToType → Set ℕ), L.NeBot ∧
      (∀ i, Disjoint (A i) (B i)) ∧ (∀ i j, i ≠ j → (A i ∩ A j).Finite) ∧
        ∀ v i, v < i → E v ∉ L → ¬A i ⊆ E v ∧ ¬B i ⊆ E v) : ¬Hypothesis := by
  classical
  intro h
  obtain ⟨I, hI, D, hD, hcov, hpow, hT⟩ := h.exists_cover
  have hX : #(Set ℕ) = 𝔠 := by simp
  have hreg : (#(Set ℕ)).IsRegular := hX ▸ isRegular_of_cover hD hcov hpow
  have hlt (i : I) : #(D i) < #(Set ℕ) := hX ▸ (cantor _).trans_le (hpow i)
  let K : Type := (𝔠 : Cardinal.{0}).ord.ToType
  have hK (i : K) : #(Iio i) < 𝔠 := by
    simpa only [K, mk_ord_toType] using mk_Iio_lt i (by simp [K])
  obtain ⟨e⟩ : Nonempty (K ≃ Set ℕ) := Cardinal.eq.mp (by rw [hX, mk_ord_toType])
  obtain ⟨L, A, B, hL, hAB, hA, hE⟩ := hcol e
  -- The first set in the list which is not in the `i`th member of the cover.
  have hne (i : I) : {v : K | e v ∉ D i}.Nonempty := by
    by_contra hc
    refine (hlt i).ne ?_
    rw [eq_univ_of_forall (s := D i) fun E ↦ ?_, mk_univ]
    by_contra hE
    exact hc ⟨e.symm E, by simpa using hE⟩
  let φ (i : I) : K := wellFounded_lt.min _ (hne i)
  have hφ (v : K) : ∃ i, ∀ j ≥ i, v < φ j := by
    obtain ⟨i, hi⟩ := exists_subset_of_directed_cover hD hcov hreg hlt (S := e '' Iic v) (by
      refine mk_image_le.trans_lt ?_
      rw [hX, ← insert_Iio]
      exact mk_insert_le.trans_lt (add_lt_of_lt aleph0_le_continuum (hK v)
        (one_lt_aleph0.trans_le aleph0_le_continuum)))
    refine ⟨i, fun j hj ↦ lt_of_not_ge fun hle ↦ ?_⟩
    exact wellFounded_lt.min_mem _ (hne j) (hD hj (hi (mem_image_of_mem e hle)))
  obtain ⟨u, hu⟩ := hT (fun i ↦ A (φ i)) (fun i ↦ B (φ i)) L hL fun E hE' ↦ by
    by_contra hEL
    obtain ⟨i, hi⟩ := hφ (e.symm E)
    obtain ⟨j, hj, hjE⟩ := hE' i
    have := hE (e.symm E) (φ j) (hi j hj) (by simpa using hEL)
    rw [Equiv.apply_symm_apply] at this
    exact hjE.elim this.1 this.2
  have hinj : φ (u ∅) ≠ φ (u Set.univ) := fun heq ↦ by
    obtain ⟨n, h₁, h₂⟩ := hu {∅} {Set.univ} (by simp)
    have h₃ := h₁ ∅ (by simp)
    have h₄ := h₂ Set.univ (by simp)
    rw [heq] at h₃
    exact disjoint_left.mp (hAB _) h₃ h₄
  exact not_independent (A := fun S ↦ A (φ (u S))) (B := fun S ↦ B (φ (u S))) (fun S ↦ hAB _)
    (hA _ _ hinj) hu

/-- If the covering number of the null ideal is the continuum, then the two-column principle
fails. -/
theorem not_hypothesis_of_nullCoveringNumber_eq_continuum (h : nullCoveringNumber = 𝔠) :
    ¬Hypothesis := by
  refine not_hypothesis_of_columns fun E ↦ ?_
  obtain ⟨A, B, hAB⟩ := exists_graph_columns (fun i ↦ by
    simpa only [mk_ord_toType, h] using
      mk_Iio_lt (α := (𝔠 : Cardinal.{0}).ord.ToType) i (by simp)) E
  exact ⟨graphFilter, A, B, inferInstance, hAB⟩

end CompactHausdorff.Cohen

end TopologyByExample
