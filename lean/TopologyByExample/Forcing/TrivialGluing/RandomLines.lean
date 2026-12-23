/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TrivialGluing.MeasureLines
public import TopologyByExample.Forcing.TrivialGluing.RandomMeasure
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.PartitionPromise.Fusion
import TopologyByExample.Forcing.PPoint.LimitPairs
import TopologyByExample.Forcing.ProperModels.TraceReflect
import all TopologyByExample.Forcing.Examples.RandomModel
import all TopologyByExample.Forcing.RandomSouslin.Compare
import all TopologyByExample.Forcing.TrivialGluing.RandomTrees
import all TopologyByExample.Forcing.TrivialGluing.RandomMeasure

/-!
# Random forcing preserves that positive trees meet a line

The relation `a < b μ(T)` between natural numbers `a`, `b` and trees `T` of positive measure in an
extension `W` of `M` is given by a bounded formula with parameters in `M`: there are `a'` and `b'`
with `a b' < a' b` such that for each `n` some set of `k` sequences of length `n` is contained in
`T` and satisfies `a' 2ⁿ ≤ b' k`. The parameters are the comparison of the products of numbers, and
the relation of `a'`, `b'`, `n` and finite sets of sequences. So the relation belongs to all
submodels with these parameters. As the poset of trees of positive measure is a ccc poset of sets
of positive measure, it has the one-step preservation property for lines.

* `measureParams M`: the parameters.
* `preservesLines_randomTrees`: the theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.TrivialGluing

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.PartitionForcing MeasureTheory
open Forcing.ProperIteration (prod_mem_submodel)

section Parameters

variable (M : Set ZFSet.{u}) [TransitiveModel M]

/-- The pairs of natural numbers. -/
private noncomputable def pairs : ZFSet.{u} := ZFSet.prod ZFSet.omega ZFSet.omega

/-- The finite sets of finite binary sequences. -/
private noncomputable def finSets : ZFSet.{u} := b3FinSubsetsIn M rndBinSeqs

/-- The set of all `(a, (b, (a', b')))` such that the product of `a'` and `b` cannot be mapped into
the product of `a` and `b'`. -/
private noncomputable def lessSet : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u}, ∃ a' ∈ ZFSet.omega.{u},
    ∃ b' ∈ ZFSet.omega.{u}, z = ZFSet.pair a (ZFSet.pair b (ZFSet.pair a' b')) ∧
      ∃ X ∈ M, ∃ Y ∈ M, X = ZFSet.prod a' b ∧ Y = ZFSet.prod a b' ∧ ¬ HasInjectionIn M X Y)
    (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega pairs))

/-- The set of all `((a, b), (n, F))` such that `F` consists of sequences of length `n` and the
product of `a` and the set of all these sequences can be mapped into the product of `b`
and `F`. -/
private noncomputable def levelSet : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u},
    ∃ F ∈ finSets M, z = ZFSet.pair (ZFSet.pair a b) (ZFSet.pair n F) ∧ (∀ s ∈ F, dom s = n) ∧
      ∃ L ∈ M, ∃ X ∈ M, ∃ Y ∈ M, L = lvl rndBinSeqs n ∧ X = ZFSet.prod a L ∧
        Y = ZFSet.prod b F ∧ HasInjectionIn M X Y)
    (ZFSet.prod pairs (ZFSet.prod ZFSet.omega (finSets M)))

/-- The parameters used to compare the measures of trees with rational numbers. -/
noncomputable def measureParams : ZFSet.{u} :=
  ZFSet.pair (lessSet M) (ZFSet.pair (levelSet M) (finSets M))

variable {M}

private theorem pairs_mem : pairs.{u} ∈ M := prod_mem omega_mem omega_mem

private theorem finSets_mem : finSets M ∈ M := b3FinSubsetsIn_mem rndBinSeqs_mem

private theorem definable_prod : Definable3 M (fun X a b ↦ X = ZFSet.prod a b) :=
  (DefTerm.prod (.var 0) (.var 1)).graph.of_iff fun _ _ ↦ Iff.rfl

private theorem definable_lvl : Definable3 M (fun X a b ↦ X = lvl a b) := by
  have h : Definable3 M (fun X a b ↦ (∀ z ∈ X, z ∈ a ∧ dom z = b) ∧
      ∀ z ∈ a, dom z = b → z ∈ X) := by zfdef
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨h1, h2⟩ ↦ ZFSet.ext fun z ↦ ?_, fun h ↦ ?_⟩
  · exact ⟨fun h ↦ ZFSet.mem_sep.mpr (h1 z h), fun h ↦ h2 z (ZFSet.mem_sep.mp h).1
      (ZFSet.mem_sep.mp h).2⟩
  · rw [h]
    exact ⟨fun z hz ↦ ZFSet.mem_sep.mp hz, fun z hz hd ↦ ZFSet.mem_sep.mpr ⟨hz, hd⟩⟩

private theorem definable_inj : Definable2 M (HasInjectionIn M) :=
  DefinablePred.ex (Delta0Pred.isInjection trans nonempty 1 2 0).toDefinable

theorem measureParams_mem : measureParams M ∈ M := by
  have h1 := pairs_mem (M := M)
  have h2 := finSets_mem (M := M)
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hp := definable_prod (M := M)
  have hl := definable_lvl (M := M)
  have hi := definable_inj (M := M)
  refine pair_mem (sep_mem_of_definable ?_ (prod_mem hω (prod_mem hω h1)))
    (pair_mem (sep_mem_of_definable ?_ (prod_mem h1 (prod_mem hω h2))) h2)
  · zfdef [hp, hi]
  · zfdef [hp, hi, hl]

private theorem mem_lessSet {a b a' b' : ℕ} : ZFSet.pair (zfNat a) (ZFSet.pair (zfNat b)
    (ZFSet.pair (zfNat a') (zfNat b'))) ∈ lessSet M ↔ a * b' < a' * b := by
  have hn (n : ℕ) : zfNat.{u} n ∈ M := trans omega_mem (zfNat_mem_omega n)
  have hiff := ((hasCard_zfNat.{u} a').prod (hasCard_zfNat b)).hasInjectionIn_iff (M := M)
    ((hasCard_zfNat a).prod (hasCard_zfNat b')) (prod_mem (hn _) (hn _))
      (prod_mem (hn _) (hn _))
  constructor
  · intro h
    obtain ⟨-, x, -, y, -, x', -, y', -, he, _, -, _, -, rfl, rfl, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨h1, he⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h2, he⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h3, h4⟩ := ZFSet.pair_inj.mp he
    subst h1 h2 h3 h4
    exact not_le.mp fun h' ↦ h (hiff.mpr h')
  · intro h
    have ho := zfNat_mem_omega.{u}
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ho a, ZFSet.pair_mem_prod.mpr ⟨ho b,
      ZFSet.pair_mem_prod.mpr ⟨ho a', ho b'⟩⟩⟩, _, ho a, _, ho b, _, ho a', _, ho b', rfl, _,
        prod_mem (hn _) (hn _), _, prod_mem (hn _) (hn _), rfl, rfl,
          fun h' ↦ (hiff.mp h').not_gt h⟩

private theorem mem_levelSet {a b n : ℕ} {F : ZFSet.{u}} : ZFSet.pair (ZFSet.pair (zfNat a)
    (zfNat b)) (ZFSet.pair (zfNat n) F) ∈ levelSet M ↔ F ∈ finSets M ∧
      (∀ s ∈ F, dom s = zfNat n) ∧ a * 2 ^ n ≤ b * (rndLevelSet F n).card := by
  have hn (n : ℕ) : zfNat.{u} n ∈ M := trans omega_mem (zfNat_mem_omega n)
  have hL : lvl rndBinSeqs.{u} (zfNat n) ∈ M := by
    have := hn n
    exact sep_mem_of_definable (by zfdef) rndBinSeqs_mem
  have hiff (hF : F ∈ finSets M) (hd : ∀ s ∈ F, dom s = zfNat n) :
      HasInjectionIn M (ZFSet.prod (zfNat a) (lvl rndBinSeqs (zfNat n)))
        (ZFSet.prod (zfNat b) F) ↔ a * 2 ^ n ≤ b * (rndLevelSet F n).card := by
    obtain ⟨hFM, hFB, -⟩ := (mem_b3FinSubsetsIn rndBinSeqs_mem).mp hF
    have he : lvl F (zfNat n) = F := by
      ext s
      exact ZFSet.mem_sep.trans ⟨And.left, fun h ↦ ⟨h, hd s h⟩⟩
    have h1 := hasCard_lvl hFB n
    rw [he] at h1
    exact ((hasCard_zfNat a).prod (rndLevelSet_rndBinSeqs n ▸
      hasCard_lvl (fun _ h ↦ h) n)).hasInjectionIn_iff ((hasCard_zfNat b).prod h1)
        (prod_mem (hn a) hL) (prod_mem (hn b) hFM)
  constructor
  · intro h
    obtain ⟨-, _, -, _, -, _, -, F', hF, he, hd, _, -, _, -, _, -, rfl, rfl, rfl, h⟩ :=
      ZFSet.mem_sep.mp h
    obtain ⟨he, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ⟨hF, hd, (hiff hF hd).mp h⟩
  · rintro ⟨hF, hd, h⟩
    have ho := zfNat_mem_omega.{u}
    have hFM := ((mem_b3FinSubsetsIn rndBinSeqs_mem).mp hF).1
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ho a, ho b⟩,
      ZFSet.pair_mem_prod.mpr ⟨ho n, hF⟩⟩, _, ho a, _, ho b, _, ho n, F, hF, rfl, hd, _, hL, _,
        prod_mem (hn a) hL, _, prod_mem (hn b) hFM, rfl, rfl, rfl, (hiff hF hd).mpr h⟩

/-- The bounded formula for `a ≤ b μ(T)`. -/
private theorem le_rndMeas_iff_levels {T : ZFSet.{u}} (hT : T ⊆ rndBinSeqs) {a b : ℕ}
    (hb : 0 < b) : (a : ℝ) ≤ b * rndMeas T ↔ ∀ n ∈ ZFSet.omega.{u}, ∃ F ∈ finSets M,
      ZFSet.pair (ZFSet.pair (zfNat a) (zfNat b)) (ZFSet.pair n F) ∈ levelSet M ∧
        ∀ s ∈ F, s ∈ T := by
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  have h1 : (a : ℝ) ≤ b * rndMeas T ↔ ∀ n : ℕ, a * 2 ^ n ≤ b * (rndLevelSet T n).card := by
    rw [← div_le_iff₀' hb', le_rndMeas_iff]
    refine forall_congr' fun n ↦ ?_
    rw [rndDensity, div_le_div_iff₀ hb' (by positivity), mul_comm ((rndLevelSet T n).card : ℝ)]
    exact_mod_cast Iff.rfl
  rw [h1]
  constructor
  · intro h n hn
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨f, -, hf⟩ := hasCard_lvl hT n
    have hsub : lvl T (zfNat n) ⊆ rndBinSeqs := fun s hs ↦ hT (ZFSet.mem_sep.mp hs).1
    have hfin : {s | s ∈ lvl T (zfNat n)}.Finite :=
      (Set.finite_range f).subset fun s hs ↦ (hf s).mp hs
    obtain ⟨A, hA, hAs⟩ := finite_mem (V := M) hfin fun s hs ↦
      TransitiveModel.trans rndBinSeqs_mem (hsub hs)
    obtain rfl : A = lvl T (zfNat n) := ZFSet.ext hAs
    have hF : lvl T (zfNat n) ∈ finSets M := (mem_b3FinSubsetsIn rndBinSeqs_mem).mpr
      ⟨hA, hsub, PartitionPromise.isFiniteIn_of_finite hA hfin⟩
    refine ⟨_, hF, mem_levelSet.mpr ⟨hF, fun s hs ↦ (ZFSet.mem_sep.mp hs).2, (h n).trans ?_⟩,
      fun s hs ↦ (ZFSet.mem_sep.mp hs).1⟩
    refine Nat.mul_le_mul_left _ (Finset.card_le_card fun v hv ↦ ?_)
    exact mem_rndLevelSet.mpr (ZFSet.mem_sep.mpr
      ⟨mem_rndLevelSet.mp hv, dom_eq_of_isFunc (rndOfFinBool_isFunc _)⟩)
  · intro h n
    obtain ⟨F, -, h2, h3⟩ := h _ (zfNat_mem_omega n)
    refine (mem_levelSet.mp h2).2.2.trans
      (Nat.mul_le_mul_left _ (Finset.card_le_card fun v hv ↦ ?_))
    exact mem_rndLevelSet.mpr (h3 _ (mem_rndLevelSet.mp hv))

/-- A strict inequality with a real number is witnessed by a rational number. -/
private theorem lt_mul_iff_exists {x : ℝ} (a b : ℕ) :
    (a : ℝ) < b * x ↔ ∃ a' b' : ℕ, a * b' < a' * b ∧ (a' : ℝ) ≤ b' * x := by
  constructor
  · intro h
    have hb : (0 : ℝ) < b := by
      by_contra! hb
      have : (b : ℝ) = 0 := le_antisymm hb (by positivity)
      rw [this, zero_mul] at h
      exact h.not_ge (by positivity)
    obtain ⟨q, hq, hqx⟩ := exists_rat_btwn ((div_lt_iff₀' hb).mpr h)
    have hq0 : 0 ≤ q := by
      have : (0 : ℝ) ≤ q := (by positivity : (0 : ℝ) ≤ a / b).trans hq.le
      exact_mod_cast this
    have hd : (0 : ℝ) < q.den := by exact_mod_cast q.den_pos
    have he : (q : ℝ) = q.num.toNat / q.den := by
      have h1 : ((q.num.toNat : ℤ) : ℚ) = q.num := by
        rw [Int.toNat_of_nonneg (Rat.num_nonneg.mpr hq0)]
      have h2 : (q : ℚ) = q.num.toNat / q.den := by
        rw [← Int.cast_natCast q.num.toNat, h1, Rat.num_div_den]
      have h3 := congrArg (Rat.cast (K := ℝ)) h2
      push_cast at h3
      exact h3
    rw [he] at hq hqx
    refine ⟨q.num.toNat, q.den, ?_, ?_⟩
    · rw [div_lt_div_iff₀ hb hd] at hq
      exact_mod_cast hq
    · rw [div_lt_iff₀' hd] at hqx
      exact hqx.le
  · rintro ⟨a', b', h1, h2⟩
    have h3 : (a : ℝ) * b' < a' * b := by exact_mod_cast h1
    have hb : (0 : ℝ) ≤ b := by positivity
    have hb' : (0 : ℝ) < b' := by
      by_contra! hb'
      have h0 : (b' : ℝ) = 0 := le_antisymm hb' (by positivity)
      rw [h0, zero_mul] at h2
      rw [h0, mul_zero] at h3
      nlinarith
    have h4 : (a' : ℝ) * b ≤ b' * x * b := mul_le_mul_of_nonneg_right h2 hb
    have h5 : (a : ℝ) * b' < b * x * b' := by linarith
    exact lt_of_mul_lt_mul_right h5 hb'.le

end Parameters

/-- The set of all `(a, (b, T))` with `a < b μ(T)`. -/
private noncomputable def largeSet (M : Set ZFSet.{u}) [TransitiveModel M] (P : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ a ∈ ZFSet.omega.{u}, ∃ y ∈ ZFSet.prod ZFSet.omega P, z = ZFSet.pair a y ∧
    ∃ b ∈ ZFSet.omega.{u}, ∃ T ∈ P, y = ZFSet.pair b T ∧ ∃ e ∈ pairs,
      ZFSet.pair a (ZFSet.pair b e) ∈ lessSet M ∧ ∀ n ∈ ZFSet.omega.{u}, ∃ F ∈ finSets M,
        ZFSet.pair e (ZFSet.pair n F) ∈ levelSet M ∧ ∀ s ∈ F, s ∈ T)
    (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega P))

private theorem mem_largeSet {M : Set ZFSet.{u}} [TransitiveModel M] {W : Set ZFSet.{u}}
    [TransitiveModel W] {a b : ℕ} {T : ZFSet.{u}} :
    ZFSet.pair (zfNat a) (ZFSet.pair (zfNat b) T) ∈ largeSet M (randomTreesP W) ↔
      T ∈ randomTreesP W ∧ (a : ℝ) < b * rndMeas T := by
  have key (hT : T ∈ randomTreesP W) : (a : ℝ) < b * rndMeas T ↔ ∃ e ∈ pairs,
      ZFSet.pair (zfNat a) (ZFSet.pair (zfNat b) e) ∈ lessSet M ∧ ∀ n ∈ ZFSet.omega.{u},
        ∃ F ∈ finSets M, ZFSet.pair e (ZFSet.pair n F) ∈ levelSet M ∧ ∀ s ∈ F, s ∈ T := by
    rw [lt_mul_iff_exists]
    have hpos {a' b' : ℕ} (h1 : a * b' < a' * b) (h2 : (a' : ℝ) ≤ b' * rndMeas T) : 0 < b' := by
      rcases Nat.eq_zero_or_pos b' with rfl | h
      · rw [Nat.cast_zero, zero_mul] at h2
        have : a' = 0 := by exact_mod_cast le_antisymm h2 (by positivity)
        simp [this] at h1
      · exact h
    constructor
    · rintro ⟨a', b', h1, h2⟩
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega a', zfNat_mem_omega b'⟩,
        mem_lessSet.mpr h1, (le_rndMeas_iff_levels (randomTreesP_subset hT) (hpos h1 h2)).mp h2⟩
    · rintro ⟨e, he, h1, h2⟩
      obtain ⟨a', ha', b', hb', rfl⟩ := ZFSet.mem_prod.mp he
      obtain ⟨a', rfl⟩ := mem_omega_iff.mp ha'
      obtain ⟨b', rfl⟩ := mem_omega_iff.mp hb'
      have h1 := mem_lessSet.mp h1
      refine ⟨a', b', h1, ?_⟩
      rcases Nat.eq_zero_or_pos b' with rfl | h
      · -- The set of all sequences of length `0` is not empty.
        obtain ⟨F, -, h3, -⟩ := h2 _ (zfNat_mem_omega 0)
        have := (mem_levelSet.mp h3).2.2
        simp only [pow_zero, mul_one, zero_mul, nonpos_iff_eq_zero] at this
        simp [this]
      · exact (le_rndMeas_iff_levels (randomTreesP_subset hT) h).mpr h2
  constructor
  · intro h
    obtain ⟨-, _, -, _, -, he, _, -, _, hT, he', h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ⟨hT, (key hT).mpr h⟩
  · rintro ⟨hT, h⟩
    have h1 := ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega.{u} b, hT⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega a, h1⟩, _,
      zfNat_mem_omega a, _, h1, rfl, _, zfNat_mem_omega b, T, hT, rfl, (key hT).mp h⟩

/-- **Random forcing for one real** has the one-step preservation property for lines, for each
parameter `X` such that suitable submodels containing `X` contain the parameters for the measure. -/
theorem preservesLines_randomTrees {M W : CTM.{u}} {C Ω B X : ZFSet.{u}}
    (hX : ∀ θ N, ArithModel W.carrier θ N → X ∈ N → measureParams M.carrier ∈ N) :
    PreservesLines W.carrier (randomTrees W.carrier) C Ω B X := by
  refine preservesLines_of_measureRep (treesMeasureRep W.carrier)
    (separable_randomTrees W).sigmaLinkedIn.hasCCC
    (Λ := largeSet M.carrier (randomTreesP W.carrier)) (fun a b T ↦ ?_)
    fun θ N A hP hl hXN ↦ ?_
  · refine mem_largeSet.trans (and_congr_right fun hT ↦ ?_)
    rw [treesMeasureRep_measure hT]
  · have hP : randomTreesP W.carrier ∈ N := hP
    have hm := A.model
    have hne := A.nonempty
    have hω := A.omega
    obtain ⟨h1, h2⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 (hX θ N A hXN)
    obtain ⟨h2, h3⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h2
    have h4 : pairs ∈ N := prod_mem_submodel hm hω hω
    have h5 := prod_mem_submodel hm hω hP
    exact sep_mem_model hm (prod_mem_submodel hm hω h5) (by bdef hne)

end TopologyByExample.TrivialGluing
