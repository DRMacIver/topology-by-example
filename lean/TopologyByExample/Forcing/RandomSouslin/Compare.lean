/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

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
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Comparison of the measures of random conditions in the model

For trees `S` and `T` of positive measure, `a μ(S) ≤ c μ(T)` if and only if for all `n` and `k`
there is `m` such that `a k |S ∩ 2ᵐ| 2ⁿ ≤ c (k + 1) |T ∩ 2ⁿ| 2ᵐ`. The model expresses the
inequality of natural numbers by an injection between finite products. So the comparison of
integral multiples of the measures of two random conditions is definable in the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

section Terms

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The members of `T` of length `n`. -/
def lvl (T n : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun s ↦ dom s = n) T

private theorem DefTerm.lvl {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm M t)
    (hs : DefTerm M s) : DefTerm M fun ρ ↦ lvl (t ρ) (s ρ) :=
  .sep ht (.eq' (DefTerm.var 0).dom hs.shift)

end Terms

/-- The set `X` has exactly `a` elements. -/
def HasCard (X : ZFSet.{u}) (a : ℕ) : Prop :=
  ∃ f : Fin a → ZFSet.{u}, Function.Injective f ∧ ∀ x, x ∈ X ↔ ∃ i, f i = x

private theorem HasCard.of_equiv {ι : Type*} [Fintype ι] {X : ZFSet.{u}} (f : ι → ZFSet.{u})
    (hf : Function.Injective f) (h : ∀ x, x ∈ X ↔ ∃ i, f i = x) : HasCard X (Fintype.card ι) :=
  let e := (Fintype.equivFin ι).symm
  ⟨f ∘ e, hf.comp e.injective, fun x ↦ (h x).trans
    ⟨fun ⟨i, hi⟩ ↦ ⟨e.symm i, by simpa using hi⟩, fun ⟨i, hi⟩ ↦ ⟨e i, hi⟩⟩⟩

theorem HasCard.prod {X Y : ZFSet.{u}} {a b : ℕ} (hX : HasCard X a) (hY : HasCard Y b) :
    HasCard (ZFSet.prod X Y) (a * b) := by
  obtain ⟨f, hf, hfX⟩ := hX
  obtain ⟨g, hg, hgY⟩ := hY
  have := HasCard.of_equiv (X := ZFSet.prod X Y)
    (fun i : Fin a × Fin b ↦ ZFSet.pair (f i.1) (g i.2)) (fun i j h ↦ by
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h
      exact Prod.ext (hf h1) (hg h2)) fun z ↦ by
    rw [ZFSet.mem_prod]
    constructor
    · rintro ⟨x, hx, y, hy, rfl⟩
      obtain ⟨i, rfl⟩ := (hfX x).mp hx
      obtain ⟨j, rfl⟩ := (hgY y).mp hy
      exact ⟨(i, j), rfl⟩
    · rintro ⟨i, rfl⟩
      exact ⟨_, (hfX _).mpr ⟨_, rfl⟩, _, (hgY _).mpr ⟨_, rfl⟩, rfl⟩
  simpa using this

theorem hasCard_zfNat (n : ℕ) : HasCard (zfNat.{u} n) n :=
  ⟨fun i ↦ zfNat i, fun i j h ↦ Fin.ext (zfNat_injective h), fun x ↦ by
    constructor
    · intro hx
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hx)
      exact ⟨⟨k, zfNat_mem_iff.mp hx⟩, rfl⟩
    · rintro ⟨i, rfl⟩
      exact zfNat_mem_iff.mpr i.isLt⟩

theorem hasCard_lvl {T : ZFSet.{u}} (hT : T ⊆ rndBinSeqs) (n : ℕ) :
    HasCard (lvl T (zfNat n)) (rndLevelSet T n).card := by
  have := HasCard.of_equiv (X := lvl T (zfNat n))
    (fun v : { v : Fin n → Bool // v ∈ rndLevelSet T n } ↦ rndOfFinBool v.val)
    (fun v w h ↦ Subtype.ext (rndOfFinBool_injective h)) fun x ↦ by
    rw [lvl, ZFSet.mem_sep]
    constructor
    · rintro ⟨hx, hd⟩
      obtain ⟨k, -, hf⟩ := mem_finSeqs.mp (hT hx)
      obtain rfl : k = zfNat n := (dom_eq_of_isFunc hf).symm.trans hd
      obtain ⟨v, rfl⟩ := exists_rndOfFinBool hf
      exact ⟨⟨v, mem_rndLevelSet.mpr hx⟩, rfl⟩
    · rintro ⟨v, rfl⟩
      exact ⟨mem_rndLevelSet.mp v.property, dom_eq_of_isFunc (rndOfFinBool_isFunc _)⟩
  simpa using this

theorem HasCard.hasInjectionIn_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {X Y : ZFSet.{u}} {a b : ℕ} (hX : HasCard X a) (hY : HasCard Y b) (hXM : X ∈ M) (hYM : Y ∈ M) :
    HasInjectionIn M X Y ↔ a ≤ b := by
  obtain ⟨f, hf, hfX⟩ := hX
  obtain ⟨g, hg, hgY⟩ := hY
  exact rnd_hasInjectionIn_of_fin_card hXM hYM f hf hfX g hg hgY

theorem rndLevelSet_rndBinSeqs (n : ℕ) :
    (rndLevelSet rndBinSeqs.{u} n).card = 2 ^ n := by
  have : rndLevelSet rndBinSeqs.{u} n = Finset.univ := by
    ext v
    simp only [mem_rndLevelSet, Finset.mem_univ, iff_true]
    exact mem_finSeqs.mpr ⟨_, zfNat_mem_omega n, rndOfFinBool_isFunc v⟩
  simp [this]

/-- Comparison of multiples of the measures of trees by means of their levels. -/
private theorem mul_rndMeas_le_iff {S T : ZFSet.{u}} (hS : 0 < rndMeas S) (a c : ℕ) :
    a * rndMeas S ≤ c * rndMeas T ↔ ∀ n k : ℕ, ∃ m : ℕ,
      a * (k * ((rndLevelSet S m).card * 2 ^ n)) ≤
        c * ((k + 1) * ((rndLevelSet T n).card * 2 ^ m)) := by
  have hiff (n k m : ℕ) : a * (k * ((rndLevelSet S m).card * 2 ^ n)) ≤
      c * ((k + 1) * ((rndLevelSet T n).card * 2 ^ m)) ↔
        a * k * rndDensity S m ≤ c * (k + 1) * rndDensity T n := by
    rw [rndDensity, rndDensity, ← mul_div_assoc, ← mul_div_assoc,
      div_le_div_iff₀ (by positivity) (by positivity), ← Nat.cast_le (α := ℝ)]
    push_cast
    constructor <;> intro h <;> linarith
  simp only [hiff]
  constructor
  · intro h n k
    rcases Nat.eq_zero_or_pos (a * k) with h0 | h0
    · refine ⟨0, ?_⟩
      have : (a : ℝ) * k = 0 := by exact_mod_cast h0
      rw [this, zero_mul]
      exact mul_nonneg (by positivity) (rndDensity_nonneg T n)
    have ha : 0 < (a : ℝ) := by exact_mod_cast Nat.pos_of_mul_pos_right h0
    have hk : 0 < (k : ℝ) := by exact_mod_cast Nat.pos_of_mul_pos_left h0
    have hak : 0 < (a : ℝ) * k := mul_pos ha hk
    have h1 : 0 < c * rndMeas T := (mul_pos ha hS).trans_le h
    have h2 : a * k * rndMeas S < c * (k + 1) * rndDensity T n := by
      have h3 : c * (k + 1) * rndMeas T ≤ c * (k + 1) * rndDensity T n :=
        mul_le_mul_of_nonneg_left (rndMeas_le_density T n) (by positivity)
      nlinarith [mul_le_mul_of_nonneg_left h hk.le]
    obtain ⟨m, hm⟩ := exists_rndDensity_lt ((lt_div_iff₀' hak).mpr h2)
    exact ⟨m, ((lt_div_iff₀' hak).mp hm).le⟩
  · intro h
    have hk (k : ℕ) : a * k * rndMeas S ≤ c * (k + 1) * rndMeas T := by
      by_contra hlt
      push Not at hlt
      have hall (n : ℕ) : a * k * rndMeas S ≤ c * (k + 1) * rndDensity T n := by
        obtain ⟨m, hm⟩ := h n k
        exact (mul_le_mul_of_nonneg_left (rndMeas_le_density S m) (by positivity)).trans hm
      rcases (show 0 ≤ (c : ℝ) * (k + 1) by positivity).eq_or_lt with h0 | h0
      · have := hall 0
        rw [← h0, zero_mul] at this hlt
        exact absurd hlt (not_lt.mpr this)
      · obtain ⟨n, hn⟩ := exists_rndDensity_lt ((lt_div_iff₀' h0).mpr hlt)
        exact absurd ((lt_div_iff₀' h0).mp hn) (not_lt.mpr (hall n))
    by_contra hlt
    push Not at hlt
    obtain ⟨k, hk'⟩ := exists_nat_gt (c * rndMeas T / (a * rndMeas S - c * rndMeas T))
    rw [div_lt_iff₀ (sub_pos.mpr hlt)] at hk'
    have := hk k
    linarith

/-- The set represented by a random condition: the tosses along its support follow its tree. -/
def randomSet (p : ZFSet.{u}) : Set (ZFSet.{u} → Bool) :=
  {x | ∃ e T, p = ZFSet.pair e T ∧
    ∀ n, rndOfFinBool (fun i : Fin n ↦ x (apply e (zfNat i))) ∈ T}

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ : ZFSet.{u}}

/-- The measure of a tree is a definable function of the tree, up to comparison of multiples. -/
theorem definable_mul_rndMeas_le (hκ : κ ∈ M) (hω : ZFSet.omega ⊆ κ) (B : ℕ) :
    DefinablePred M (fun ρ ↦ ρ 0 ∈ (randomPoset M κ hκ hω).P ∧ ρ 1 ∈ (randomPoset M κ hκ hω).P ∧
      ∃ a b : ℕ, ρ 2 = zfNat a ∧ ρ 3 = zfNat b ∧ ∃ e S e' T, ρ 0 = ZFSet.pair e S ∧
        ρ 1 = ZFSet.pair e' T ∧ (a : ℝ) * rndMeas S ≤ B * b * rndMeas T) := by
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hnat (n : ℕ) : zfNat.{u} n ∈ M := trans omega_mem (zfNat_mem_omega n)
  have hP := (randomPoset M κ hκ hω).P_mem
  -- order of the variables: `m`, `k`, `n`, `T`, `e'`, `S`, `e`, then the four arguments
  have h1 : DefinablePred M (fun ρ ↦ HasInjectionIn M
      (ZFSet.prod (ρ 9) (ZFSet.prod (ρ 1)
        (ZFSet.prod (lvl (ρ 5) (ρ 0)) (lvl rndBinSeqs (ρ 2)))))
      (ZFSet.prod (ZFSet.prod (zfNat B) (ρ 10)) (ZFSet.prod (insert (ρ 1) (ρ 1))
        (ZFSet.prod (lvl (ρ 3) (ρ 2)) (lvl rndBinSeqs (ρ 0)))))) :=
    Definable2.app (DefinablePred.ex (Delta0Pred.isInjection trans nonempty 1 2 0).toDefinable)
      ((DefTerm.var 9).prod ((DefTerm.var 1).prod
        (((DefTerm.var 5).lvl (DefTerm.var 0)).prod ((DefTerm.const hB).lvl (DefTerm.var 2)))))
      (((DefTerm.const (hnat B)).prod (DefTerm.var 10)).prod ((DefTerm.var 1).succ.prod
        (((DefTerm.var 3).lvl (DefTerm.var 2)).prod ((DefTerm.const hB).lvl (DefTerm.var 0)))))
  have h2 : DefinablePred M (fun ρ ↦ ∃ e ∈ M, ∃ S ∈ M, ρ 0 = ZFSet.pair e S ∧
      ∃ e' ∈ M, ∃ T ∈ M, ρ 1 = ZFSet.pair e' T ∧ ∀ n ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega,
        ∃ m ∈ ZFSet.omega, HasInjectionIn M
          (ZFSet.prod (ρ 2) (ZFSet.prod k (ZFSet.prod (lvl S m) (lvl rndBinSeqs n))))
          (ZFSet.prod (ZFSet.prod (zfNat B) (ρ 3)) (ZFSet.prod (insert k k)
            (ZFSet.prod (lvl T n) (lvl rndBinSeqs m))))) :=
    DefinablePred.ex (DefinablePred.ex ((PureDelta0.isPair 1 0 2).toDefinablePred.and
      (DefinablePred.ex (DefinablePred.ex ((PureDelta0.isPair 1 0 5).toDefinablePred.and
        (DefinablePred.ball_const trans omega_mem (DefinablePred.ball_const trans omega_mem
          (DefinablePred.bex_const trans omega_mem h1))))))))
  refine ((DefinablePred.mem_const hP 0).and ((DefinablePred.mem_const hP 1).and
    ((DefinablePred.mem_const omega_mem 2).and ((DefinablePred.mem_const omega_mem 3).and
      h2)))).of_iff fun ρ hρ ↦ and_congr_right fun hp ↦ and_congr_right fun hq ↦ ?_
  obtain ⟨e, he, S, hS, hpe, -, -, -, hSm⟩ := (mem_randomPoset_P hκ hω).mp hp
  obtain ⟨e', he', T, hT, hqe, -, -, -, -⟩ := (mem_randomPoset_P hκ hω).mp hq
  obtain ⟨hSM, hSB⟩ := (mem_powersetIn hB).mp hS
  obtain ⟨hTM, hTB⟩ := (mem_powersetIn hB).mp hT
  have heM := ((mem_funsIn omega_mem hκ).mp he).1
  have heM' := ((mem_funsIn omega_mem hκ).mp he').1
  have hlM (R : ZFSet.{u}) (hR : R ∈ M) (n : ℕ) : lvl R (zfNat n) ∈ M :=
    ((DefTerm.const hR).lvl (DefTerm.const (hnat n))).mem (fun _ ↦ zfNat 0) fun _ ↦ hnat 0
  have key (a b : ℕ) : (∀ n ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega,
      HasInjectionIn M
        (ZFSet.prod (zfNat a) (ZFSet.prod k (ZFSet.prod (lvl S m) (lvl rndBinSeqs n))))
        (ZFSet.prod (ZFSet.prod (zfNat B) (zfNat b)) (ZFSet.prod (insert k k)
          (ZFSet.prod (lvl T n) (lvl rndBinSeqs m))))) ↔
        (a : ℝ) * rndMeas S ≤ B * b * rndMeas T := by
    have hc (n k m : ℕ) : HasInjectionIn M
        (ZFSet.prod (zfNat a) (ZFSet.prod (zfNat k)
          (ZFSet.prod (lvl S (zfNat m)) (lvl rndBinSeqs (zfNat n)))))
        (ZFSet.prod (ZFSet.prod (zfNat B) (zfNat b)) (ZFSet.prod (zfNat (k + 1))
          (ZFSet.prod (lvl T (zfNat n)) (lvl rndBinSeqs (zfNat m))))) ↔
          a * (k * ((rndLevelSet S m).card * 2 ^ n)) ≤
            B * b * ((k + 1) * ((rndLevelSet T n).card * 2 ^ m)) := by
      refine ((hasCard_zfNat a).prod ((hasCard_zfNat k).prod ((hasCard_lvl hSB m).prod
        (rndLevelSet_rndBinSeqs n ▸ hasCard_lvl (fun _ h ↦ h) n)))).hasInjectionIn_iff
        (((hasCard_zfNat B).prod (hasCard_zfNat b)).prod ((hasCard_zfNat (k + 1)).prod
          ((hasCard_lvl hTB n).prod
            (rndLevelSet_rndBinSeqs m ▸ hasCard_lvl (fun _ h ↦ h) m)))) ?_ ?_
      · exact prod_mem (hnat a) (prod_mem (hnat k) (prod_mem (hlM S hSM m) (hlM _ hB n)))
      · exact prod_mem (prod_mem (hnat B) (hnat b)) (prod_mem (hnat _)
          (prod_mem (hlM T hTM n) (hlM _ hB m)))
    have := mul_rndMeas_le_iff (T := T) hSm a (B * b)
    push_cast at this
    rw [this]
    constructor
    · intro h n k
      obtain ⟨m, hm, h⟩ := h _ (zfNat_mem_omega n) _ (zfNat_mem_omega k)
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      exact ⟨m, (hc n k m).mp h⟩
    · intro h n hn k hk
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨m, h⟩ := h n k
      exact ⟨_, zfNat_mem_omega m, (hc n k m).mpr h⟩
  constructor
  · rintro ⟨ha, hb, e₁, -, S₁, -, h1, e₂, -, T₁, -, h2, h⟩
    obtain ⟨a, ha⟩ := mem_omega_iff.mp ha
    obtain ⟨b, hb⟩ := mem_omega_iff.mp hb
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hpe.symm.trans h1)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hqe.symm.trans h2)
    exact ⟨a, b, ha, hb, _, _, _, _, hpe, hqe, (key a b).mp (by rwa [← ha, ← hb])⟩
  · rintro ⟨a, b, ha, hb, e₁, S₁, e₂, T₁, h1, h2, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hpe.symm.trans h1)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hqe.symm.trans h2)
    refine ⟨ha ▸ zfNat_mem_omega a, hb ▸ zfNat_mem_omega b, _, heM, _, hSM, hpe, _, heM', _, hTM,
      hqe, ?_⟩
    have := (key a b).mpr h
    rwa [← ha, ← hb] at this

end TopologyByExample.Forcing
