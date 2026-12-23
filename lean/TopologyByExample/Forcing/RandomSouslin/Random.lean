/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.Compare
public import TopologyByExample.Forcing.RandomSouslin.Destroy
import all TopologyByExample.Forcing.Examples.RandomModel
import all TopologyByExample.Forcing.RandomSouslin.RandomMeasure
import all TopologyByExample.Forcing.RandomSouslin.Compare

/-!
# Random reals over a model of Martin's axiom add no Souslin tree

A condition for adding `κ` random reals, a countable support with a tree of positive measure,
represents the event that the coin tosses along the support follow the tree. These events satisfy
the axioms of a measure representation: they are closed under intersections of positive measure and
under finite unions, finitely many members of a maximal antichain cover almost everything, and
their measures can be compared in the model. So adding any number of random reals to a model of
Martin's axiom for `ℵ₁` dense sets gives a model without binary Souslin trees (Laver).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ : ZFSet.{u}}

private theorem randomSet_pair (e T : ZFSet.{u}) :
    randomSet (ZFSet.pair e T) = branches (place e) T := by
  ext x
  constructor
  · rintro ⟨e', T', h, hx⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact hx
  · exact fun hx ↦ ⟨e, T, rfl, hx⟩

/-- The measure of the set represented by a condition is the measure of its tree. -/
private theorem coinMeasure_randomSet {e T : ZFSet.{u}} (he : IsInjection ZFSet.omega κ e)
    (hT : rndIsTree T) : coinMeasure.real (randomSet (ZFSet.pair e T)) = rndMeas T := by
  rw [randomSet_pair, coinMeasure_branches (place_injective he) hT]

/-- Any two conditions have a common support. -/
private theorem exists_common_support (hκ : κ ∈ M) (hω : ZFSet.omega ⊆ κ) {p q : ZFSet.{u}}
    (hp : p ∈ (randomPoset M κ hκ hω).P) (hq : q ∈ (randomPoset M κ hκ hω).P) :
    ∃ e ∈ funsIn M ZFSet.omega κ, IsInjection ZFSet.omega κ e ∧ ZFSet.omega ⊆ ran e ∧
      ∃ e₁ S e₂ T, p = ZFSet.pair e₁ S ∧ q = ZFSet.pair e₂ T ∧ ran e₁ ⊆ ran e ∧ ran e₂ ⊆ ran e ∧
        rndIsPrunedTree (rndPullbackTree e₁ e S) ∧ rndIsPrunedTree (rndPullbackTree e₂ e T) ∧
        rndPullbackTree e₁ e S ∈ M ∧ rndPullbackTree e₂ e T ∈ M ∧
        0 < rndMeas (rndPullbackTree e₁ e S) ∧
        randomSet p = randomSet (ZFSet.pair e (rndPullbackTree e₁ e S)) ∧
        randomSet q = randomSet (ZFSet.pair e (rndPullbackTree e₂ e T)) := by
  obtain ⟨e₁, he₁, S, hS, rfl, hi₁, hω₁, hSp, hSm⟩ := (mem_randomPoset_P hκ hω).mp hp
  obtain ⟨e₂, he₂, T, hT, rfl, hi₂, -, hTp, -⟩ := (mem_randomPoset_P hκ hω).mp hq
  have hM₁ := ((mem_funsIn omega_mem hκ).mp he₁).1
  have hM₂ := ((mem_funsIn omega_mem hκ).mp he₂).1
  have hrκ {e : ZFSet.{u}} (he : IsInjection ZFSet.omega κ e) : ran e ⊆ κ := fun x hx ↦ by
    obtain ⟨i, hi⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (he.1.1 hi)).2
  have hrc {e : ZFSet.{u}} (heM : e ∈ M) (he : IsInjection ZFSet.omega κ e) :
      IsCountableIn M (ran e) :=
    isCountableIn_of_hasSurjectionIn (ran_mem heM) omega_mem ⟨e, heM, ⟨fun pr hpr ↦ by
      obtain ⟨i, hi, y, _, rfl⟩ := ZFSet.mem_prod.mp (he.1.1 hpr)
      exact ZFSet.pair_mem_prod.mpr ⟨hi, mem_ran.mpr ⟨i, hpr⟩⟩, he.1.2⟩, fun y hy ↦ by
      obtain ⟨i, hi⟩ := mem_ran.mp hy
      exact ⟨i, (ZFSet.pair_mem_prod.mp (he.1.1 hi)).1, hi⟩⟩ isCountableIn_omega
  obtain ⟨e, he, hi, hr⟩ := rnd_exists_enum_of_isCountableIn hκ
    (union_mem (ran_mem hM₁) (ran_mem hM₂)) (fun x hx ↦ ZFSet.mem_union.mpr (.inl (hω₁ hx)))
    (fun x hx ↦ (ZFSet.mem_union.mp hx).elim (fun h ↦ hrκ hi₁ h) fun h ↦ hrκ hi₂ h)
    (isCountableIn_union (ran_mem hM₁) (ran_mem hM₂) (hrc hM₁ hi₁) (hrc hM₂ hi₂))
  have hr₁ : ran e₁ ⊆ ran e := hr ▸ fun x hx ↦ ZFSet.mem_union.mpr (.inl hx)
  have hr₂ : ran e₂ ⊆ ran e := hr ▸ fun x hx ↦ ZFSet.mem_union.mpr (.inr hx)
  have heM := ((mem_funsIn omega_mem hκ).mp he).1
  have hSM := (mem_powersetIn rndBinSeqs_mem).mp hS
  have hTM := (mem_powersetIn rndBinSeqs_mem).mp hT
  refine ⟨e, he, hi, fun x hx ↦ hr₁ (hω₁ hx), e₁, S, e₂, T, rfl, rfl, hr₁, hr₂,
    rndPullbackTree_isPrunedTree hi₁ hi hSp, rndPullbackTree_isPrunedTree hi₂ hi hTp,
    rndPullbackTree_mem hM₁ heM hSM.1, rndPullbackTree_mem hM₂ heM hTM.1, ?_, ?_, ?_⟩
  · rwa [rndMeas_rndPullbackTree hi₁ hi hr₁ hSp]
  · rw [randomSet_pair, randomSet_pair, branches_pullback hi₁ hi hr₁ hSM.2]
  · rw [randomSet_pair, randomSet_pair, branches_pullback hi₂ hi hr₂ hTM.2]

private theorem randomSet_mono (hκ : κ ∈ M) (hω : ZFSet.omega ⊆ κ) {p q : ZFSet.{u}}
    (h : (randomPoset M κ hκ hω).Le p q) : randomSet p ⊆ randomSet q := by
  obtain ⟨e₂, -, T₂, -, rfl, hi₂, -⟩ := (mem_randomPoset_P hκ hω).mp h.mem_left
  obtain ⟨e₁, -, T₁, hT₁, rfl, hi₁, -⟩ := (mem_randomPoset_P hκ hω).mp h.mem_right
  obtain ⟨-, -, hr, hT⟩ := (randomPoset_le_iff hκ hω).mp h
  rw [randomSet_pair, randomSet_pair,
    ← branches_pullback hi₁ hi₂ hr ((mem_powersetIn rndBinSeqs_mem).mp hT₁).2]
  exact branches_mono _ hT

private theorem randomSet_inter (hκ : κ ∈ M) (hω : ZFSet.omega ⊆ κ) {p q : ZFSet.{u}}
    (hp : p ∈ (randomPoset M κ hκ hω).P) (hq : q ∈ (randomPoset M κ hκ hω).P)
    (h : 0 < coinMeasure.real (randomSet p ∩ randomSet q)) :
    ∃ r, (randomPoset M κ hκ hω).Le r p ∧ (randomPoset M κ hκ hω).Le r q ∧
      randomSet r = randomSet p ∩ randomSet q := by
  obtain ⟨e, he, hi, hωe, e₁, S, e₂, T, rfl, rfl, hr₁, hr₂, hS, hT, hSM, hTM, -, h1, h2⟩ :=
    exists_common_support hκ hω hp hq
  have htree : rndIsTree (rndPullbackTree e₁ e S ∩ rndPullbackTree e₂ e T) :=
    ⟨fun s hs ↦ hS.1.1 (ZFSet.mem_inter.mp hs).1, fun s hs m hm hd ↦ ZFSet.mem_inter.mpr
      ⟨hS.1.2 s (ZFSet.mem_inter.mp hs).1 m hm hd, hT.1.2 s (ZFSet.mem_inter.mp hs).2 m hm hd⟩⟩
  rw [h1, h2, randomSet_pair, randomSet_pair, ← branches_inter] at h ⊢
  rw [coinMeasure_branches (place_injective hi) htree] at h
  have hpr := rndPrune_isPrunedTree_of_pos htree h
  have hP : ZFSet.pair e (rndPrune (rndPullbackTree e₁ e S ∩ rndPullbackTree e₂ e T)) ∈
      (randomPoset M κ hκ hω).P :=
    (mem_randomPoset_P hκ hω).mpr ⟨e, he, _, (mem_powersetIn rndBinSeqs_mem).mpr
      ⟨rndPrune_mem (inter_mem hSM hTM), hpr.1.1⟩, rfl, hi, hωe, hpr,
      by rwa [rndMeas_rndPrune htree]⟩
  exact ⟨_, (randomPoset_le_iff hκ hω).mpr ⟨hP, hp, hr₁, fun s hs ↦
    (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).1⟩, (randomPoset_le_iff hκ hω).mpr ⟨hP, hq, hr₂,
    fun s hs ↦ (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).2⟩, by
      rw [randomSet_pair, branches_prune]⟩

private theorem randomSet_union (hκ : κ ∈ M) (hω : ZFSet.omega ⊆ κ) {p q : ZFSet.{u}}
    (hp : p ∈ (randomPoset M κ hκ hω).P) (hq : q ∈ (randomPoset M κ hκ hω).P) :
    ∃ r ∈ (randomPoset M κ hκ hω).P, randomSet r = randomSet p ∪ randomSet q := by
  obtain ⟨e, he, hi, hωe, e₁, S, e₂, T, rfl, rfl, -, -, hS, hT, hSM, hTM, hpos, h1, h2⟩ :=
    exists_common_support hκ hω hp hq
  set A := rndPullbackTree e₁ e S
  set B := rndPullbackTree e₂ e T
  have hpr : rndIsPrunedTree (A ∪ B) := by
    refine ⟨⟨fun s hs ↦ (ZFSet.mem_union.mp hs).elim (fun h ↦ hS.1.1 h) fun h ↦ hT.1.1 h,
      fun s hs m hm hd ↦ ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hs).imp
        (fun h ↦ hS.1.2 s h m hm hd) fun h ↦ hT.1.2 s h m hm hd)⟩,
      ZFSet.mem_union.mpr (.inl hS.2.1), fun s hs ↦ ?_⟩
    rcases ZFSet.mem_union.mp hs with h | h
    · obtain ⟨b, hb, h⟩ := hS.2.2 s h
      exact ⟨b, hb, ZFSet.mem_union.mpr (.inl h)⟩
    · obtain ⟨b, hb, h⟩ := hT.2.2 s h
      exact ⟨b, hb, ZFSet.mem_union.mpr (.inr h)⟩
  refine ⟨ZFSet.pair e (A ∪ B), (mem_randomPoset_P hκ hω).mpr ⟨e, he, _,
    (mem_powersetIn rndBinSeqs_mem).mpr ⟨union_mem hSM hTM, hpr.1.1⟩, rfl, hi, hωe, hpr,
    hpos.trans_le (rndMeas_mono fun s hs ↦ ZFSet.mem_union.mpr (.inl hs))⟩, ?_⟩
  rw [h1, h2, randomSet_pair, randomSet_pair, randomSet_pair]
  refine Set.Subset.antisymm (fun x hx ↦ ?_) (Set.union_subset
    (branches_mono _ fun s hs ↦ ZFSet.mem_union.mpr (.inl hs))
    (branches_mono _ fun s hs ↦ ZFSet.mem_union.mpr (.inr hs)))
  have := branches_subset_biUnion (place e) (T := A ∪ B) Finset.univ (fun b : Bool ↦ cond b A B)
    (fun b _ ↦ by cases b; exacts [hT.1, hS.1]) (fun s hs ↦ (ZFSet.mem_union.mp hs).elim
      (fun h ↦ ⟨true, Finset.mem_univ _, h⟩) fun h ↦ ⟨false, Finset.mem_univ _, h⟩) hx
  simpa [or_comm] using this

/-- Finitely many members of a maximal antichain cover almost everything. -/
private theorem randomSet_exhaust (hκ : κ ∈ M) (hω : ZFSet.omega ⊆ κ) {A : ZFSet.{u}} (hA : A ∈ M)
    (hanti : (randomPoset M κ hκ hω).IsAntichain A)
    (hmax : ∀ p ∈ (randomPoset M κ hκ hω).P, ∃ a ∈ A, (randomPoset M κ hκ hω).Compat p a)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ Q : Finset ZFSet.{u}, (∀ q ∈ Q, q ∈ A) ∧ coinMeasure.real (⋃ q ∈ Q, randomSet q)ᶜ < ε := by
  classical
  let F := ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega) {A}
  have hFf : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} ZFSet.omega)
      (antichainsIn M (randomPoset M κ hκ hω)) F := by
    refine ⟨fun z hz ↦ ?_, fun z hz ↦ ⟨A, ZFSet.pair_mem_prod.mpr
      ⟨hz, ZFSet.mem_singleton.mpr rfl⟩, fun y hy ↦
        ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mp hy ▸
      (mem_antichainsIn _).mpr ⟨hA, hanti⟩⟩
  have hF : F ∈ funsIn M (ZFSet.prod ZFSet.omega ZFSet.omega)
      (antichainsIn M (randomPoset M κ hκ hω)) :=
    (mem_funsIn (prod_mem omega_mem omega_mem) (antichainsIn_mem _)).mpr
      ⟨prod_mem (prod_mem omega_mem omega_mem) (singleton_mem hA), hFf⟩
  have hap {z : ZFSet.{u}} (hz : z ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega) : apply F z = A :=
    apply_eq_of_mem (isFunction_of_isFunc hFf)
      (ZFSet.pair_mem_prod.mpr ⟨hz, ZFSet.mem_singleton.mpr rfl⟩)
  have hU : ZFSet.sUnion (ran F) = A := by
    have h0 : ZFSet.pair ∅ ∅ ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega :=
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, ZFSet.omega_zero⟩
    ext x
    rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨y, hy, hx⟩
      obtain ⟨z, hz⟩ := mem_ran.mp hy
      exact ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hz).2 ▸ hx
    · exact fun hx ↦ ⟨A, mem_ran.mpr ⟨_, ZFSet.pair_mem_prod.mpr
        ⟨h0, ZFSet.mem_singleton.mpr rfl⟩⟩, hx⟩
  have hone := (randomPoset M κ hκ hω).one_mem_P
  change ZFSet.pair (idFunc ZFSet.omega.{u}) rndBinSeqs.{u} ∈ (randomPoset M κ hκ hω).P at hone
  have hi₀ := rnd_idFunc_isInjection hω
  have hω₀ : ZFSet.omega.{u} ⊆ ran (idFunc ZFSet.omega.{u}) := by
    obtain ⟨_, -, _, -, h, -, h', -⟩ := (mem_randomPoset_P hκ hω).mp hone
    rwa [← (ZFSet.pair_inj.mp h).1] at h'
  obtain ⟨e, he, hi, hr₀, hPM, hPsub, ⟨g, hgM, hg⟩, hran, pull, hpullF, hpull⟩ :=
    rnd_merge_F_supports hκ hω hone hF
  have heM := ((mem_funsIn omega_mem hκ).mp he).1
  have hSM := rndPullbackTree_mem (idFunc_mem omega_mem) heM (rndBinSeqs_mem.{u} (M := M))
  have hSp := rndPullbackTree_isPrunedTree hi₀ hi rndBinSeqs_isPrunedTree
  obtain ⟨U, hUf, hUc⟩ := rnd_build_UMap hκ hω hF hSM hSp.1.1 hgM hg hpullF
  -- the pulled back trees of the members of `A`
  have hmem {t : ZFSet.{u}} (ht : t ∈ A) : ∃ et Tt, t = ZFSet.pair et Tt ∧
      apply pull t = rndPullbackTree et e Tt ∧ rndIsTree (apply pull t) ∧
      randomSet t = branches (place e) (apply pull t) := by
    obtain ⟨et, Tt, rfl, hr⟩ := hran t (hU.symm ▸ ht)
    obtain ⟨_, -, _, hTt, h, hit, -, hTp, -⟩ :=
      (mem_randomPoset_P hκ hω).mp (hPsub (hU.symm ▸ ht))
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    have h1 := hpull et Tt (hU.symm ▸ ht)
    refine ⟨et, Tt, rfl, h1, h1 ▸ (rndPullbackTree_isPrunedTree hit hi hTp).1, ?_⟩
    rw [h1, randomSet_pair, branches_pullback hit hi hr
      ((mem_powersetIn rndBinSeqs_mem).mp hTt).2]
  have hUc' (n j : ℕ) (s : ZFSet.{u}) (hs : s ∈ apply U (ZFSet.pair (zfNat n) (zfNat j))) :
      s ∈ rndPullbackTree (idFunc ZFSet.omega) e rndBinSeqs ∧ ∃ t ∈ A,
        (∃ m ∈ zfNat j, t ∈ apply F (ZFSet.pair (zfNat n) m)) ∧ apply g t ∈ zfNat.{u} j ∧
          s ∈ apply pull t := by
    obtain ⟨hs, m, hm, t, ht, hgt, hst⟩ := (hUc n j s).mp hs
    have hmω := isOrdinal_omega.isTransitive _ (zfNat_mem_omega j) hm
    refine ⟨hs, t, ?_, ⟨m, hm, ht⟩, hgt, hst⟩
    rwa [hap (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hmω⟩)] at ht
  have hUt (n j : ℕ) : rndIsTree (apply U (ZFSet.pair (zfNat n) (zfNat j))) := by
    refine ⟨fun s hs ↦ hSp.1.1 (hUc' n j s hs).1, fun s hs l hl hd ↦ ?_⟩
    obtain ⟨hs, t, htA, ⟨m, hm, ht⟩, hgt, hst⟩ := hUc' n j s hs
    obtain ⟨-, -, -, -, hT, -⟩ := hmem htA
    exact (hUc n j _).mpr ⟨hSp.1.2 s hs l hl hd, m, hm, t, ht, hgt, hT.2 s hst l hl hd⟩
  obtain ⟨j, hj⟩ := rnd_um_approx hκ hω hone hω₀ he hi hr₀ hF hPsub hg hran hpull hSM hSp hUf hUc
    hUt (fun q hq _ n hn ↦ by
      obtain ⟨a, ha, h⟩ := hmax q hq
      exact ⟨∅, ZFSet.omega_zero, a, by
        rwa [hap (ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.omega_zero⟩)], h⟩) 0 hε
  rw [rndMeas_rndPullbackTree hi₀ hi hr₀ rndBinSeqs_isPrunedTree, rndMeas_rndBinSeqs] at hj
  -- the finitely many members of `A` with index below `j`
  have hfin : {t : ZFSet.{u} | t ∈ A ∧ apply g t ∈ zfNat.{u} j}.Finite := by
    refine Set.Finite.of_finite_image (f := apply g) ?_ fun s hs t ht h ↦
      (hU ▸ hg).apply_inj hs.1 ht.1 h
    refine ((Finset.range j).finite_toSet.image zfNat.{u}).subset ?_
    rintro _ ⟨t, ⟨-, ht⟩, rfl⟩
    obtain ⟨k, hk⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega j) ht)
    rw [hk] at ht ⊢
    exact ⟨k, by simpa using zfNat_mem_iff.mp ht, rfl⟩
  refine ⟨hfin.toFinset, fun q hq ↦ (hfin.mem_toFinset.mp hq).1, ?_⟩
  have hmeas : MeasurableSet (⋃ q ∈ hfin.toFinset, randomSet q) :=
    Finset.measurableSet_biUnion _ fun q hq ↦ by
      obtain ⟨-, -, -, -, -, h⟩ := hmem (hfin.mem_toFinset.mp hq).1
      exact h ▸ measurableSet_branches _ _
  have hsub : branches (place e) (apply U (ZFSet.pair (zfNat 0) (zfNat j))) ⊆
      ⋃ q ∈ hfin.toFinset, randomSet q := by
    refine (branches_subset_biUnion (place e) hfin.toFinset (apply pull) (fun q hq ↦ ?_)
      fun s hs ↦ ?_).trans (Set.iUnion₂_mono fun q hq ↦ ?_)
    · obtain ⟨-, -, -, -, h, -⟩ := hmem (hfin.mem_toFinset.mp hq).1
      exact h
    · obtain ⟨-, t, htA, -, hgt, hst⟩ := hUc' 0 j s hs
      exact ⟨t, hfin.mem_toFinset.mpr ⟨htA, hgt⟩, hst⟩
    · obtain ⟨-, -, -, -, -, h⟩ := hmem (hfin.mem_toFinset.mp hq).1
      exact h.ge
  have := measureReal_mono (μ := coinMeasure.{u}) hsub (measure_ne_top _ _)
  rw [coinMeasure_branches (place_injective hi) (hUt 0 j)] at this
  rw [probReal_compl_eq_one_sub hmeas]
  linarith

/-- The representation of the conditions for adding `κ` random reals by sets of sequences of
coin tosses. -/
noncomputable def randomMeasureRep (hκ : κ ∈ M) (hω : ZFSet.omega ⊆ κ) :
    MeasureRep.{u, u + 1} M (randomPoset M κ hκ hω) where
  X := ZFSet.{u} → Bool
  μ := coinMeasure
  c := randomSet
  meas p hp := by
    obtain ⟨e, -, T, -, rfl, -⟩ := (mem_randomPoset_P hκ hω).mp hp
    exact randomSet_pair e T ▸ measurableSet_branches _ _
  pos p hp := by
    obtain ⟨e, -, T, -, rfl, hi, -, hT, hpos⟩ := (mem_randomPoset_P hκ hω).mp hp
    rwa [coinMeasure_randomSet hi hT.1]
  mono _ _ h := randomSet_mono hκ hω h
  inter _ hp _ hq h := randomSet_inter hκ hω hp hq h
  union _ hp _ hq := randomSet_union hκ hω hp hq
  exhaust _ hA _ hanti hmax _ hε := randomSet_exhaust hκ hω hA hanti hmax hε
  compare B := (definable_mul_rndMeas_le hκ hω B).of_iff fun ρ _ ↦
    and_congr_right fun hp ↦ and_congr_right fun hq ↦ exists₂_congr fun a b ↦
      and_congr_right fun _ ↦ and_congr_right fun _ ↦ by
    obtain ⟨e, -, S, -, hpe, hi, -, hS, -⟩ := (mem_randomPoset_P hκ hω).mp hp
    obtain ⟨e', -, T, -, hqe, hi', -, hT, -⟩ := (mem_randomPoset_P hκ hω).mp hq
    rw [hpe, hqe, coinMeasure_randomSet hi hS.1, coinMeasure_randomSet hi' hT.1]
    constructor
    · rintro ⟨_, _, _, _, h1, h2, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      exact h
    · exact fun h ↦ ⟨_, _, _, _, rfl, rfl, h⟩

/-- Adding any infinite number of random reals to a model of Martin's axiom for `ℵ₁` dense sets
gives a model without binary Souslin trees. -/
theorem randomPoset_not_existsBinarySouslinTreeIn (M : CTM.{u}) {κ : ZFSet.{u}}
    (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ) (hMA : MartinAxiomAleph1In M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G) :
    ¬ ExistsBinarySouslinTreeIn (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier :=
  (randomMeasureRep hκ hω).not_existsBinarySouslinTreeIn (randomPoset_hasCCC hκ hω) hMA hG

end TopologyByExample.Forcing
