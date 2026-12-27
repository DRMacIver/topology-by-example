/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Probability.Distributions.Uniform
public import Mathlib.Probability.ProductMeasure
public import TopologyByExample.Forcing.Random.Bounding
public import TopologyByExample.Forcing.Random.BoundingTree
public import TopologyByExample.Forcing.Random.ChainCondition
public import TopologyByExample.Forcing.Random.Counting
public import TopologyByExample.Forcing.Random.Definable
public import TopologyByExample.Forcing.Random.Exhaustion
public import TopologyByExample.Forcing.Random.Levels
public import TopologyByExample.Forcing.Random.Merge
public import TopologyByExample.Forcing.Random.Model
public import TopologyByExample.Forcing.Random.Poset
public import TopologyByExample.Forcing.Random.Pullback
public import TopologyByExample.Forcing.Random.Reals
public import TopologyByExample.Forcing.Random.Supports
public import TopologyByExample.Forcing.Random.TreeMeasure

/-!
# The product measure and binary trees

Coins are tossed independently, one for each set. An injective sequence of indices and a binary
tree determine the event that all initial segments of the tosses along the sequence lie in the
tree. Its probability is the measure of the tree, the infimum of the densities of its levels. The
event does not change if the tree is pruned, or pulled back to a larger sequence of indices.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory Filter Topology

/-- A fair coin. -/
noncomputable def fairCoin : Measure Bool := Measure.uniformOfFinset Finset.univ

instance : IsProbabilityMeasure fairCoin := ⟨by
  rw [fairCoin, Measure.uniformOfFinset_apply]
  simp [ENNReal.div_self]⟩

theorem fairCoin_singleton (b : Bool) : fairCoin {b} = 2⁻¹ := by
  rw [fairCoin, Measure.uniformOfFinset_apply_singleton]
  simp

/-- Independent fair coins, one for each set. -/
noncomputable def coinMeasure : Measure (ZFSet.{u} → Bool) :=
  Measure.infinitePi fun _ ↦ fairCoin

instance : IsProbabilityMeasure coinMeasure.{u} := by
  unfold coinMeasure
  infer_instance

theorem coinMeasure_word {n : ℕ} {a : Fin n → ZFSet.{u}} (ha : Function.Injective a)
    (v : Fin n → Bool) : coinMeasure {x | (fun i ↦ x (a i)) = v} = 2⁻¹ ^ n := by
  classical
  have he : {x : ZFSet.{u} → Bool | (fun i ↦ x (a i)) = v} =
      Set.pi (Finset.univ.image a : Finset ZFSet.{u}) fun z ↦ {b | ∀ i, a i = z → b = v i} := by
    ext x
    simp only [Set.mem_ofPred, funext_iff, Set.mem_pi, Finset.coe_image, Finset.coe_univ,
      Set.image_univ, Set.mem_range, forall_exists_index]
    exact ⟨fun h z i _ j hj ↦ hj ▸ h j, fun h i ↦ h _ i rfl i rfl⟩
  rw [he, coinMeasure, Measure.infinitePi_pi _ fun _ _ ↦ (Set.toFinite _).measurableSet,
    Finset.prod_image fun i _ j _ h ↦ ha h]
  have (i : Fin n) : {b | ∀ j, a j = a i → b = v j} = {v i} := by
    ext b
    exact ⟨fun h ↦ h i rfl, fun h j hj ↦ (ha hj).symm ▸ h⟩
  simp only [this, fairCoin_singleton, Finset.prod_const, Finset.card_univ, Fintype.card_fin]

theorem measurable_word {n : ℕ} (a : Fin n → ZFSet.{u}) :
    Measurable fun (x : ZFSet.{u} → Bool) i ↦ x (a i) :=
  Measurable.of_eval fun i ↦ measurable_pi_apply (a i)

theorem coinMeasure_level {n : ℕ} {a : Fin n → ZFSet.{u}} (ha : Function.Injective a)
    (S : Finset (Fin n → Bool)) :
    coinMeasure.real {x | (fun i ↦ x (a i)) ∈ S} = S.card / 2 ^ n := by
  have he : {x : ZFSet.{u} → Bool | (fun i ↦ x (a i)) ∈ S} =
      ⋃ v ∈ S, {x | (fun i ↦ x (a i)) = v} := by
    ext x
    simp
  rw [he, measureReal_biUnion_finset]
  · simp only [measureReal_def, coinMeasure_word ha, ENNReal.toReal_pow, ENNReal.toReal_inv,
      ENNReal.toReal_ofNat, Finset.sum_const, nsmul_eq_mul]
    rw [inv_pow, div_eq_mul_inv]
  · intro v _ w _ hvw
    exact Set.disjoint_left.mpr fun x hx hx' ↦ hvw (Eq.trans (Eq.symm hx) hx')
  · exact fun v _ ↦ measurable_word a (measurableSet_singleton v)

/-- The points all of whose initial segments along the indices `a` lie in `T`. -/
def branches (a : ℕ → ZFSet.{u}) (T : ZFSet.{u}) : Set (ZFSet.{u} → Bool) :=
  {x | ∀ n, rndOfFinBool (fun i : Fin n ↦ x (a i)) ∈ T}

theorem branches_eq (a : ℕ → ZFSet.{u}) (T : ZFSet.{u}) :
    branches a T = ⋂ n, {x | (fun i : Fin n ↦ x (a i)) ∈ rndLevelSet T n} := by
  ext x
  simp [branches, mem_rndLevelSet]

theorem measurableSet_level (a : ℕ → ZFSet.{u}) (T : ZFSet.{u}) (n : ℕ) :
    MeasurableSet {x : ZFSet.{u} → Bool | (fun i : Fin n ↦ x (a i)) ∈ rndLevelSet T n} :=
  measurable_word (fun i : Fin n ↦ a i) (rndLevelSet T n).measurableSet

theorem measurableSet_branches (a : ℕ → ZFSet.{u}) (T : ZFSet.{u}) :
    MeasurableSet (branches a T) :=
  branches_eq a T ▸ MeasurableSet.iInter (measurableSet_level a T)

/-- Initial segments of a word in a tree lie in the tree. -/
theorem rndIsTree.word_mem {T : ZFSet.{u}} (hT : rndIsTree T) {m n : ℕ} (hmn : m ≤ n)
    {y : ℕ → Bool} (h : rndOfFinBool (fun i : Fin n ↦ y i) ∈ T) :
    rndOfFinBool (fun i : Fin m ↦ y i) ∈ T := by
  have := hT.2 _ h (zfNat m) (zfNat_mem_omega m) (by
    rw [dom_eq_of_isFunc (rndOfFinBool_isFunc _)]
    intro z hz
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hz)
    exact zfNat_mem_iff.mpr ((zfNat_mem_iff.mp hz).trans_le hmn))
  rwa [rndOfFinBool_restrict hmn] at this

/-- The probability of the branches of a tree is the measure of the tree. -/
theorem coinMeasure_branches {a : ℕ → ZFSet.{u}} (ha : Function.Injective a)
    {T : ZFSet.{u}} (hT : rndIsTree T) : coinMeasure.real (branches a T) = rndMeas T := by
  have h1 (n : ℕ) : coinMeasure.real {x | (fun i : Fin n ↦ x (a i)) ∈ rndLevelSet T n} =
      rndDensity T n :=
    coinMeasure_level (a := fun i : Fin n ↦ a i) (fun i j h ↦ Fin.ext (ha h)) _
  have hanti : Antitone fun n ↦ {x : ZFSet.{u} → Bool |
      (fun i : Fin n ↦ x (a i)) ∈ rndLevelSet T n} := fun m n hmn x hx ↦
    mem_rndLevelSet.mpr (hT.word_mem (y := fun i ↦ x (a i)) hmn (mem_rndLevelSet.mp hx))
  have h2 := tendsto_measure_iInter_atTop (μ := coinMeasure.{u})
    (fun n ↦ (measurableSet_level a T n).nullMeasurableSet) hanti ⟨0, measure_ne_top _ _⟩
  rw [← branches_eq] at h2
  have h3 := (ENNReal.tendsto_toReal (measure_ne_top coinMeasure (branches a T))).comp h2
  refine tendsto_nhds_unique (h3.congr h1) ?_
  exact tendsto_atTop_ciInf (fun m n hmn ↦ rndDensity_antitone hT hmn)
    ⟨0, fun _ ⟨n, hn⟩ ↦ hn ▸ rndDensity_nonneg T n⟩

theorem branches_mono (a : ℕ → ZFSet.{u}) {S T : ZFSet.{u}} (h : S ⊆ T) :
    branches a S ⊆ branches a T := fun _ hx n ↦ h (hx n)

theorem branches_inter (a : ℕ → ZFSet.{u}) (S T : ZFSet.{u}) :
    branches a (S ∩ T) = branches a S ∩ branches a T := by
  ext x
  simp only [branches, Set.mem_ofPred, Set.mem_inter_iff, ZFSet.mem_inter]
  exact forall_and

/-- If finitely many trees cover a set, their branches cover its branches. -/
theorem branches_subset_biUnion (a : ℕ → ZFSet.{u}) {T : ZFSet.{u}} {ι : Type*}
    (F : Finset ι) (R : ι → ZFSet.{u}) (hR : ∀ i ∈ F, rndIsTree (R i))
    (h : ∀ s ∈ T, ∃ i ∈ F, s ∈ R i) : branches a T ⊆ ⋃ i ∈ F, branches a (R i) := by
  intro x hx
  by_contra hno
  simp only [Set.mem_iUnion, not_exists, branches, Set.mem_ofPred, not_forall] at hno
  have hex (i : ι) : ∃ n, i ∈ F → rndOfFinBool (fun j : Fin n ↦ x (a j)) ∉ R i := by
    by_cases hi : i ∈ F
    · obtain ⟨n, hn⟩ := hno i hi
      exact ⟨n, fun _ ↦ hn⟩
    · exact ⟨0, fun h ↦ (hi h).elim⟩
  choose n hn using hex
  obtain ⟨i, hi, hiR⟩ := h _ (hx (F.sup n))
  exact hn i hi ((hR i hi).word_mem (y := fun i ↦ x (a i)) (Finset.le_sup hi) hiR)

theorem branches_prune (a : ℕ → ZFSet.{u}) (A : ZFSet.{u}) :
    branches a (rndPrune A) = branches a A := by
  refine (branches_mono a ZFSet.sep_subset).antisymm fun x hx n ↦
    ZFSet.mem_sep.mpr ⟨hx n, fun N hN ↦ ?_⟩
  obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
  refine ⟨_, hx (max n N), ?_, ?_⟩
  · rw [dom_eq_of_isFunc (rndOfFinBool_isFunc _)]
    intro z hz
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega N) hz)
    exact zfNat_mem_iff.mpr ((zfNat_mem_iff.mp hz).trans_le (le_max_right _ _))
  · intro z hz
    rw [← rndOfFinBool_restrict (le_max_left n N) (fun i : Fin (max n N) ↦ x (a i))] at hz
    exact (mem_restrict.mp hz).1

/-- The index at place `i` of a support. -/
noncomputable def place (e : ZFSet.{u}) (i : ℕ) : ZFSet.{u} := apply e (zfNat i)

theorem place_injective {κ e : ZFSet.{u}} (he : IsInjection ZFSet.omega κ e) :
    Function.Injective (place e) := fun i j h ↦
  zfNat_injective (he.apply_inj (zfNat_mem_omega i) (zfNat_mem_omega j) h)

theorem pair_place {κ e : ZFSet.{u}} (he : IsInjection ZFSet.omega κ e) (i : ℕ) :
    ZFSet.pair (zfNat i) (place e i) ∈ e :=
  pair_apply_mem (isFunction_of_isFunc he.1) ((dom_eq_of_isFunc he.1).symm ▸ zfNat_mem_omega i)

/-- The branches of the pullback of a set are the branches of the set. -/
theorem branches_pullback {κ e₁ e₂ T : ZFSet.{u}} (he₁ : IsInjection ZFSet.omega κ e₁)
    (he₂ : IsInjection ZFSet.omega κ e₂) (hr : ran e₁ ⊆ ran e₂) (hT : T ⊆ rndBinSeqs) :
    branches (place e₂) (rndPullbackTree e₁ e₂ T) = branches (place e₁) T := by
  have hf₁ := isFunction_of_isFunc he₁.1
  have hf₂ := isFunction_of_isFunc he₂.1
  ext x
  constructor
  · intro hx n
    -- the first `n` indices of `e₁` occur early in `e₂`
    have hex (i : ℕ) : ∃ j, place e₁ i = place e₂ j := by
      obtain ⟨j, hj⟩ := mem_ran.mp (hr (mem_ran.mpr ⟨_, pair_place he₁ i⟩))
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (he₂.1.1 hj)).1
      exact ⟨j, (apply_eq_of_mem hf₂ hj).symm⟩
    choose j hj using hex
    obtain ⟨s, hs, hd, h⟩ := (ZFSet.mem_sep.mp (hx ((Finset.range n).sup j + 1))).2 (zfNat n)
      (zfNat_mem_omega n)
    obtain ⟨m, -, hf⟩ := mem_finSeqs.mp (hT hs)
    obtain rfl : m = zfNat n := (dom_eq_of_isFunc hf).symm.trans hd
    obtain ⟨v, rfl⟩ := exists_rndOfFinBool hf
    have hv : (fun i : Fin n ↦ x (place e₁ i)) = v := by
      funext i
      have hji : j i < (Finset.range n).sup j + 1 :=
        Nat.lt_succ_of_le (Finset.le_sup (f := j) (Finset.mem_range.mpr i.isLt))
      have hw := (pair_mem_rndOfFinBool_iff (fun k : Fin ((Finset.range n).sup j + 1) ↦
        x (place e₂ k)) (zfNat (j i)) _).mpr ⟨⟨j i, hji⟩, rfl, rfl⟩
      have := h (zfNat (j i)) (mem_dom.mpr ⟨_, hw⟩) (zfNat i) (zfNat_mem_iff.mpr i.isLt)
        (place e₁ i) (mem_ran.mpr ⟨_, pair_place he₁ i⟩) (hj i ▸ pair_place he₂ (j i))
        (pair_place he₁ i) _ (by
          split_ifs
          · exact zfNat_mem_iff.mpr (by omega)
          · exact zfNat_mem_iff.mpr (show 0 < 2 by omega)) hw
      obtain ⟨k, hk, hb⟩ := (pair_mem_rndOfFinBool_iff v _ _).mp this
      obtain rfl : i = k := Fin.ext (zfNat_injective hk)
      have hne : zfNat.{u} 1 ≠ ∅ := fun h ↦
        one_ne_zero (zfNat_injective (show zfNat.{u} 1 = zfNat 0 from h))
      rw [hj i]
      cases h1 : x (place e₂ (j i)) <;> cases h2 : v i <;> simp_all [hne.symm]
    exact hv ▸ hs
  · intro hx m
    refine ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨_, zfNat_mem_omega m, rndOfFinBool_isFunc _⟩,
      fun n hn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine ⟨_, hx n, dom_eq_of_isFunc (rndOfFinBool_isFunc _),
      fun j _ i hi z _ hjz hiz b _ hjb ↦ ?_⟩
    obtain ⟨k, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff _ _ _).mp hjb
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi)
    refine (pair_mem_rndOfFinBool_iff _ _ _).mpr ⟨⟨i, zfNat_mem_iff.mp hi⟩, rfl, ?_⟩
    have h1 : place e₂ k = z := apply_eq_of_mem hf₂ hjz
    have h2 : place e₁ i = z := apply_eq_of_mem hf₁ hiz
    simp only [h1, h2]

end TopologyByExample.Forcing
