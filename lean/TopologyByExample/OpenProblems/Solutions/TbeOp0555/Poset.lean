/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Preservation
public import TopologyByExample.Forcing.Internal.Axioms
public import TopologyByExample.Theorems.Towers

/-!
# The forcing of infinite sets modulo finite changes

This forcing adds a selective ultrafilter. Here we define it in a transitive
model of ZFC and prove σ-closure. The diagonal set uses the least witness for
each finite list of conditions so that the construction is internal.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555.FilterModel

open Forcing

/-- The set ω in the universe used for the forcing certificate. -/
abbrev natDomain : ZFSet.{0} := ZFSet.omega

local notation "W" => natDomain

variable {M : Set ZFSet.{0}} [TransitiveModel M]

/-- Decode the naturals in a set. -/
def decode (p : ZFSet.{0}) : Set ℕ := {n | zfNat n ∈ p}

theorem infinite_iff {p : ZFSet.{0}} (hp : p ⊆ W) :
    IsInfiniteSubOmega p ↔ (decode p).Infinite := by
  constructor
  · intro h
    apply infinite_of_forall_exists_gt
    intro n
    obtain ⟨y, hy, hy'⟩ := h.2 _ (zfNat_mem_omega n)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (hp hy)
    exact ⟨m, hy, zfNat_mem_iff.mp hy'⟩
  · intro h
    refine ⟨hp, fun x hx => ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
    obtain ⟨m, hm, hnm⟩ := h.exists_gt n
    exact ⟨_, hm, zfNat_mem_iff.mpr hnm⟩

theorem almost_iff {p q : ZFSet.{0}} (hp : p ⊆ W) :
    Forcing.AlmostSubset p q ↔ decode p ⊆* decode q := by
  constructor
  · rintro ⟨x, hx, h⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
    exact (finite_Iic n).subset fun m hm =>
      not_lt.mp fun hnm => hm.2 (h _ hm.1 (zfNat_mem_iff.mpr hnm))
  · intro h
    obtain ⟨n, hn⟩ := h.bddAbove
    refine ⟨_, zfNat_mem_omega n, fun x hx hnx => ?_⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (hp hx)
    exact by_contra fun he => not_le_of_gt (zfNat_mem_iff.mp hnx)
      (hn (show m ∈ decode p \ decode q from ⟨hx, he⟩))

/-- The infinite subsets of ω belonging to the model. -/
def conditions (M : Set ZFSet.{0}) [TransitiveModel M] :=
  ZFSet.sep IsInfiniteSubOmega (TransitiveModel.powersetIn M W)

theorem conditions_mem : conditions M ∈ M := by
  have t := TransitiveModel.trans (M := M)
  have e := TransitiveModel.nonempty (M := M)
  have w : W ∈ M := TransitiveModel.omega_mem
  have defn : Delta0Pred M (fun ρ => IsInfiniteSubOmega (ρ 0)) :=
    ((Delta0Pred.ball t 0 (Delta0Pred.mem_const w 0)).and
      (Delta0Pred.ball_const t w (Delta0Pred.bex t 1 (Delta0Pred.mem e 1 0))))
  exact TransitiveModel.sep_mem_of_definable defn.toDefinable
    (TransitiveModel.powersetIn_mem w)

theorem condition_iff {p : ZFSet.{0}} :
    p ∈ conditions M ↔ p ∈ M ∧ p ⊆ W ∧ (decode p).Infinite := by
  rw [conditions, ZFSet.mem_sep, TransitiveModel.mem_powersetIn TransitiveModel.omega_mem]
  exact ⟨fun h => ⟨h.1.1, h.1.2, (infinite_iff h.1.2).mp h.2⟩,
    fun h => ⟨⟨h.1, h.2.1⟩, (infinite_iff h.2.1).mpr h.2.2⟩⟩

theorem omega_condition : W ∈ conditions M := by
  refine condition_iff.mpr ⟨TransitiveModel.omega_mem, fun _ h => h, ?_⟩
  exact infinite_univ.mono fun n _ => zfNat_mem_omega n

/-- The relation of almost inclusion on conditions. -/
def order (M : Set ZFSet.{0}) [TransitiveModel M] :=
  ZFSet.sep (fun z => ∃ p ∈ conditions M, ∃ q ∈ conditions M,
    z = ZFSet.pair p q ∧ Forcing.AlmostSubset p q)
    (ZFSet.prod (conditions M) (conditions M))

theorem order_mem : order M ∈ M := by
  have t := TransitiveModel.trans (M := M)
  have e := TransitiveModel.nonempty (M := M)
  have w : W ∈ M := TransitiveModel.omega_mem
  have c : conditions M ∈ M := conditions_mem
  have h : Delta0Pred M (fun ρ => Forcing.AlmostSubset (ρ 1) (ρ 0)) :=
    Delta0Pred.bex_const t w (Delta0Pred.ball t 2
      ((Delta0Pred.mem e 1 0).imp (Delta0Pred.mem e 0 2)))
  unfold order
  apply TransitiveModel.sep_mem_of_definable _ (TransitiveModel.prod_mem c c)
  exact
    (Delta0Pred.bex_const t c (Delta0Pred.bex_const t c
      ((Delta0Pred.isPair t e 1 0 2).and h))).toDefinable

theorem order_iff {p q : ZFSet.{0}} :
    ZFSet.pair p q ∈ order M ↔
      p ∈ conditions M ∧ q ∈ conditions M ∧ decode p ⊆* decode q := by
  rw [order, ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hp, hq⟩, a, _, b, _, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hp, hq, (almost_iff (condition_iff.mp hp).2.1).mp h⟩
  · rintro ⟨hp, hq, h⟩
    exact ⟨⟨hp, hq⟩, _, hp, _, hq, rfl, (almost_iff (condition_iff.mp hp).2.1).mpr h⟩

/-- Infinite subsets of ω ordered by almost inclusion. -/
def poset (M : Set ZFSet.{0}) [TransitiveModel M] : ForcingPoset M where
  P := conditions M
  le := order M
  one := W
  P_mem := conditions_mem
  le_mem := order_mem
  one_mem := TransitiveModel.omega_mem
  one_mem_P := omega_condition
  le_subset := ZFSet.sep_subset
  le_refl _ hp := order_iff.mpr ⟨hp, hp, .rfl⟩
  le_trans _ _ _ hpq hqr := by
    obtain ⟨hp, _, h⟩ := order_iff.mp hpq
    obtain ⟨_, hr, h'⟩ := order_iff.mp hqr
    exact order_iff.mpr ⟨hp, hr, h.trans h'⟩
  le_one _ hp := order_iff.mpr ⟨hp, omega_condition,
    almostSubset_of_subset (fun n _ => zfNat_mem_omega n)⟩

theorem le_iff {p q : ZFSet.{0}} : (poset M).Le p q ↔
    p ∈ conditions M ∧ q ∈ conditions M ∧ decode p ⊆* decode q := order_iff


/-- A candidate above the index that meets the preceding finitely many tests. -/
def hits (M : Set ZFSet.{0}) [TransitiveModel M] (s k m : ZFSet.{0}) : Prop :=
  k ∈ m ∧ ∀ j ∈ k, ∃ V ∈ conditions M, ZFSet.pair j V ∈ s ∧ m ∈ V

theorem hits_def {s : ZFSet.{0}} (hs : s ∈ M) (k m : ℕ) :
    Delta0Pred M (fun ρ => hits M s (ρ k) (ρ m)) := by
  have t := TransitiveModel.trans (M := M)
  have e := TransitiveModel.nonempty (M := M)
  exact (Delta0Pred.mem e k m).and (Delta0Pred.ball t k
    (Delta0Pred.bex_const t conditions_mem
      ((Delta0Pred.pair_mem_const t e hs 1 0).and (Delta0Pred.mem e (m+2) 0))))

/-- All first hits. -/
def firstHits (M : Set ZFSet.{0}) [TransitiveModel M] (s : ZFSet.{0}) :=
  ZFSet.sep (fun m => ∃ k ∈ m, hits M s k m ∧ ∀ i ∈ m, ¬hits M s k i) W

theorem firstHits_mem {s : ZFSet.{0}} (hs : s ∈ M) : firstHits M s ∈ M := by
  have t := TransitiveModel.trans (M := M)
  unfold firstHits
  apply TransitiveModel.sep_mem_of_definable _ TransitiveModel.omega_mem
  exact (Delta0Pred.bex t 0 ((hits_def hs 0 1).and
    (Delta0Pred.ball t 1 (hits_def hs 1 0).not))).toDefinable

theorem hits_iff {s : ZFSet.{0}} (hf : ZFSet.IsFunc W (conditions M) s) (k m : ℕ) :
    hits M s (zfNat k) (zfNat m) ↔
      k < m ∧ ∀ j < k, m ∈ decode (apply s (zfNat j)) := by
  constructor
  · rintro ⟨h, he⟩
    refine ⟨zfNat_mem_iff.mp h, fun j hj => ?_⟩
    obtain ⟨V, _, hv, hm⟩ := he _ (zfNat_mem_iff.mpr hj)
    rw [apply_eq_of_mem (isFunction_of_isFunc hf) hv]
    exact hm
  · rintro ⟨h, he⟩
    refine ⟨zfNat_mem_iff.mpr h, fun j hj => ?_⟩
    have hjw : j ∈ W := isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hj
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hjw
    exact ⟨_, apply_mem_codomain hf hjw, pair_apply_mem (isFunction_of_isFunc hf)
      (by rw [dom_eq_of_isFunc hf]; exact hjw), he i (zfNat_mem_iff.mp hj)⟩

/-- The first hits form a pseudointersection in the model. -/
theorem sigmaClosed : IsSigmaClosed M (poset M) := by
  classical
  intro s hs hf hdesc
  let T (n : ℕ) := decode (apply s (zfNat n))
  have hT (n : ℕ) : apply s (zfNat n) ∈ conditions M :=
    apply_mem_codomain hf (zfNat_mem_omega n)
  have hm {n m : ℕ} (h : n ≤ m) : T m ⊆* T n := by
    induction h with
    | refl => exact .rfl
    | step h ih => exact (le_iff.mp (hdesc _)).2.2.trans ih
  have ex (k : ℕ) : ∃ m : ℕ, hits M s (zfNat k) (zfNat m) := by
    have ha : T k ⊆* ⋂ j ∈ Iio k, T j :=
      almostSubset_biInter (finite_Iio k) fun _ h => hm (le_of_lt h)
    obtain ⟨m, hmem, hlt⟩ := (ha.infinite (condition_iff.mp (hT k)).2.2).exists_gt k
    exact ⟨m, (hits_iff hf k m).mpr ⟨hlt, mem_iInter₂.mp hmem⟩⟩
  let d (k : ℕ) := Nat.find (ex k)
  have hd (k : ℕ) : k < d k ∧ ∀ j < k, d k ∈ T j :=
    (hits_iff hf k _).mp (Nat.find_spec (ex k))
  have he : decode (firstHits M s) = range d := by
    ext n
    change zfNat n ∈ ZFSet.sep _ W ↔ _
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨_, k, hk, h1, h2⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hk)
      exact ⟨i, (Nat.find_eq_iff (ex i)).mpr
        ⟨h1, fun j hj => h2 _ (zfNat_mem_iff.mpr hj)⟩⟩
    · rintro ⟨k, rfl⟩
      refine ⟨zfNat_mem_omega _, _, zfNat_mem_iff.mpr (hd k).1,
        Nat.find_spec (ex k), fun i hi => ?_⟩
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hi)
      exact Nat.find_min (ex k) (zfNat_mem_iff.mp hi)
  have hq : firstHits M s ∈ conditions M := by
    refine condition_iff.mpr ⟨firstHits_mem hs, ZFSet.sep_subset, ?_⟩
    rw [he]
    exact infinite_of_forall_exists_gt fun k => ⟨d k, mem_range_self k, (hd k).1⟩
  refine ⟨_, hq, fun n => le_iff.mpr ⟨hq, hT n, ?_⟩⟩
  rw [he]
  refine ((finite_Iic n).image d).subset ?_
  rintro _ ⟨⟨k, rfl⟩, hk⟩
  exact mem_image_of_mem _ (show k ≤ n from not_lt.mp fun h => hk ((hd k).2 n h))

end TopologyByExample.OpenProblems.Solutions.TbeOp0555.FilterModel
