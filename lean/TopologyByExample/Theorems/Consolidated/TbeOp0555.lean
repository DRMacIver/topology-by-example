/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Collapse.CH
public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Sentences.Blocks
public import TopologyByExample.Theorems.SparseTwin010
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp0555`

Consolidated from 10 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0555/Poset.lean
section _Consolidated_001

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
open TopologyByExample.Forcing (isOrdinal_omega)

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

end
end _Consolidated_001

-- Source: TbeOp0555/Structure.lean
section _Consolidated_002

/-!
# Coding an extremally disconnected topological group

Two ternary relations encode multiplication and an indexed neighborhood basis.
The indices need not be points, and each index specifies one neighborhood
of every point. The closure test ranges over the subsets in the given model.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555

open Forcing

/-- A coded ternary relation. -/
def Trip (R a x y : ZFSet.{0}) : Prop :=
  ZFSet.pair a (ZFSet.pair x y) ∈ R

/-- The product graph is single-valued and total on the group. -/
def GroupData (X e P : ZFSet.{0}) : Prop :=
  e ∈ X ∧
  (∀ x ∈ X, ∀ y ∈ X, ∃ z ∈ X, Trip P x y z ∧
    ∀ t ∈ X, Trip P x y t → t = z) ∧
  (∀ x ∈ X, Trip P e x x ∧ Trip P x e x) ∧
  (∀ x ∈ X, ∃ y ∈ X, Trip P y x e) ∧
  ∀ x ∈ X, ∀ y ∈ X, ∀ z ∈ X, ∀ a ∈ X, ∀ b ∈ X, ∀ c ∈ X,
    Trip P x y a → Trip P y z b → Trip P a z c → Trip P x b c

/-- Each point has an open neighborhood basis indexed by U. -/
def BasisData (X U R : ZFSet.{0}) : Prop :=
  (∃ a ∈ U, a = a) ∧
  (∀ a ∈ U, ∀ x ∈ X, Trip R a x x) ∧
  (∀ a ∈ U, ∀ b ∈ U, ∀ x ∈ X, ∃ c ∈ U, ∀ y ∈ X,
    Trip R c x y → Trip R a x y ∧ Trip R b x y) ∧
  ∀ a ∈ U, ∀ x ∈ X, ∀ y ∈ X, Trip R a x y →
    ∃ b ∈ U, ∀ z ∈ X, Trip R b y z → Trip R a x z

/-- Pointwise continuity of multiplication and inversion. -/
def ContinuousData (X e P U R : ZFSet.{0}) : Prop :=
  (∀ x ∈ X, ∀ y ∈ X, ∀ z ∈ X, Trip P x y z → ∀ a ∈ U, ∃ b ∈ U, ∃ c ∈ U,
    ∀ s ∈ X, ∀ t ∈ X, ∀ w ∈ X, Trip R b x s → Trip R c y t → Trip P s t w →
      Trip R a z w) ∧
  ∀ x ∈ X, ∀ y ∈ X, Trip P y x e → ∀ a ∈ U, ∃ b ∈ U,
    ∀ s ∈ X, ∀ t ∈ X, Trip R b x s → Trip P t s e → Trip R a y t

/-- Openness relative to the pointwise bases. -/
def OpenData (X U R O : ZFSet.{0}) : Prop :=
  ∀ x ∈ X, x ∈ O → ∃ a ∈ U, ∀ y ∈ X, Trip R a x y → y ∈ O

/-- Membership in the closure. -/
def CloseData (X U R O x : ZFSet.{0}) : Prop :=
  ∀ a ∈ U, ∃ y ∈ X, Trip R a x y ∧ y ∈ O

/-- Hausdorffness, nondiscreteness at the identity, and extremal disconnection. -/
def SpaceData (M : Set ZFSet.{0}) (X e U R : ZFSet.{0}) : Prop :=
  (∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ a ∈ U, ∃ b ∈ U,
    ∀ z ∈ X, Trip R a x z → ¬ Trip R b y z) ∧
  (∀ a ∈ U, ∃ x ∈ X, Trip R a e x ∧ x ≠ e) ∧
  ∀ O ∈ M, OpenData X U R O → ∀ x ∈ X, CloseData X U R O x →
    ∃ a ∈ U, ∀ y ∈ X, Trip R a x y → CloseData X U R O y

/-- Internal version of Simon's question. -/
def ExistsGroup (M : Set ZFSet.{0}) [TransitiveModel M] : Prop :=
  ∃ X ∈ M, ∃ e ∈ M, ∃ P ∈ M, ∃ U ∈ M, ∃ R ∈ M,
    HasInjectionIn M X (aleph1In M) ∧ HasInjectionIn M (aleph1In M) X ∧
    GroupData X e P ∧ BasisData X U R ∧ ContinuousData X e P U R ∧ SpaceData M X e U R

end TopologyByExample.OpenProblems.Solutions.TbeOp0555

end
end _Consolidated_002

-- Source: TbeOp0555/Generic.lean
section _Consolidated_003

/-!
# Ground-model decisions of the generic filter

Closure under intersections and the presence of cofinite sets follow from
the order on conditions. A dense set of conditions decides each subset
of the naturals belonging to the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555.FilterModel

open Forcing

local notation "W" => natDomain

variable {M : Set ZFSet.{0}} [TransitiveModel M] {G : Set ZFSet.{0}}

theorem inter_mem (h : IsFilter (poset M) G) {p q} (hp : p ∈ G) (hq : q ∈ G) :
    p ∩ q ∈ G := by
  obtain ⟨r, hr, ha, hb⟩ := h.directed hp hq
  obtain ⟨hr', hp', ha'⟩ := le_iff.mp ha
  obtain ⟨_, hq', hb'⟩ := le_iff.mp hb
  have hsub : decode r ⊆* decode (p ∩ q) := by
    refine (ha'.union hb').subset ?_
    rintro i ⟨hi, hnot⟩
    by_cases he : zfNat i ∈ p
    · exact .inr ⟨hi, fun he' => hnot (ZFSet.mem_inter.mpr ⟨he, he'⟩)⟩
    exact .inl ⟨hi, he⟩
  have hc : p ∩ q ∈ conditions M := condition_iff.mpr
    ⟨TransitiveModel.inter_mem (condition_iff.mp hp').1 (condition_iff.mp hq').1,
      fun _ hx => (condition_iff.mp hp').2.1 (ZFSet.mem_inter.mp hx).1,
      hsub.infinite (condition_iff.mp hr').2.2⟩
  exact h.upward hr hc (le_iff.mpr ⟨hr', hc, hsub⟩)

theorem omit_mem (h : IsFilter (poset M) G) (n : ℕ) :
    W \ {zfNat n} ∈ G := by
  have w : W ∈ M := TransitiveModel.omega_mem
  have hc : W \ {zfNat n} ∈ conditions M := by
    refine condition_iff.mpr ⟨TransitiveModel.sdiff_mem w
      (TransitiveModel.singleton_mem (TransitiveModel.trans w (zfNat_mem_omega n))),
      fun _ hx => (ZFSet.mem_sdiff.mp hx).1, ?_⟩
    refine ((infinite_univ (α := ℕ)).sdiff (finite_singleton n)).mono ?_
    exact fun i hi =>
      ZFSet.mem_sdiff.mpr ⟨zfNat_mem_omega _, fun he =>
        hi.2 (zfNat_injective (ZFSet.mem_singleton.mp he))⟩
  refine h.upward h.one_mem hc (le_iff.mpr ⟨omega_condition, hc, ?_⟩)
  refine (finite_singleton n).subset fun i hi => ?_
  by_contra hn
  exact hi.2 (ZFSet.mem_sdiff.mpr ⟨zfNat_mem_omega _, fun he =>
    hn (zfNat_injective (ZFSet.mem_singleton.mp he))⟩)

theorem decide_ground (h : IsGeneric (poset M) G) {a : ZFSet.{0}} (ha : a ∈ M)
    (hw : a ⊆ W) : a ∈ G ∨ W \ a ∈ G := by
  have t := TransitiveModel.trans (M := M)
  have w : W ∈ M := TransitiveModel.omega_mem
  have hd : Definable1 M (fun p => p ⊆ a ∨ ∀ x ∈ p, x ∉ a) :=
    ((Delta0Pred.ball t 0 (Delta0Pred.mem_const ha 0)).or
      (Delta0Pred.ball t 0 (Delta0Pred.mem_const ha 0).not)).toDefinable
  obtain ⟨p, hp, hpa, _⟩ := h.meets_definable_denseBelow h.one_mem hd (by
    intro q hq _
    obtain ⟨hqM, hqw, hi⟩ := (condition_iff (M := M)).mp hq
    rcases Set.infinite_or_finite (decode (q ∩ a)) with hx | hx
    · have hc : q ∩ a ∈ conditions M := condition_iff.mpr ⟨TransitiveModel.inter_mem hqM ha,
        fun _ hm => hqw (ZFSet.mem_inter.mp hm).1, hx⟩
      exact ⟨_, hc, le_iff.mpr ⟨hc, hq,
        almostSubset_of_subset fun _ hm => (ZFSet.mem_inter.mp hm).1⟩,
        Or.inl fun _ hm => (ZFSet.mem_inter.mp hm).2⟩
    have hc : q \ a ∈ conditions M := by
      refine condition_iff.mpr ⟨TransitiveModel.sdiff_mem hqM ha,
        fun _ hm => hqw (ZFSet.mem_sdiff.mp hm).1, (hi.sdiff hx).mono ?_⟩
      exact fun _ hm => ZFSet.mem_sdiff.mpr ⟨hm.1, fun ha' =>
        hm.2 (ZFSet.mem_inter.mpr ⟨hm.1, ha'⟩)⟩
    exact ⟨_, hc, le_iff.mpr ⟨hc, hq,
      almostSubset_of_subset fun _ hm => (ZFSet.mem_sdiff.mp hm).1⟩,
      Or.inr fun _ hm => (ZFSet.mem_sdiff.mp hm).2⟩)
  have hp' : p ∈ conditions M := h.subset hp
  obtain ⟨_, hpw, hi⟩ := condition_iff.mp hp'
  have lift (b : ZFSet.{0}) (hb : b ∈ M) (hbw : b ⊆ W) (hpb : p ⊆ b) : b ∈ G := by
    have hs : decode p ⊆* decode b := almostSubset_of_subset fun _ hx => hpb hx
    have hc : b ∈ conditions M := condition_iff.mpr ⟨hb, hbw, hs.infinite hi⟩
    exact h.upward hp hc (le_iff.mpr ⟨hp', hc, hs⟩)
  rcases hpa with hpa | hpa
  · exact Or.inl (lift _ ha hw hpa)
  exact Or.inr (lift _ (TransitiveModel.sdiff_mem w ha) (fun _ hx => (ZFSet.mem_sdiff.mp hx).1)
    (fun x hx => ZFSet.mem_sdiff.mpr ⟨hpw hx, hpa x hx⟩))

end TopologyByExample.OpenProblems.Solutions.TbeOp0555.FilterModel

end
end _Consolidated_003

-- Source: TbeOp0555/Code.lean
section _Consolidated_004

/-!
# Formulas with an interpretation in every transitive model

Each constructor pairs set-theoretic syntax with a predicate and a proof
that the formula realizes it. In particular the code for cardinality uses
the internal successor of ω and injections in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555

open Forcing

open ZFFormula

/-- A formula with its verified interpretation. -/
structure Code where
  /-- Set-theoretic formula, with de Bruijn indices. -/
  formula : ZFFormula
  /-- Interpretation on assignments. -/
  pred : ∀ M : Set ZFSet.{0}, [TransitiveModel M] → (ℕ → ZFSet.{0}) → Prop
  /-- Agreement with first-order semantics. -/
  realizes : ∀ {M : Set ZFSet.{0}} [TransitiveModel M] (ρ : ℕ → ZFSet.{0}),
    (∀ i, ρ i ∈ M) → (Realize M formula ρ ↔ pred M ρ)

namespace Code

variable {M : Set ZFSet.{0}}

theorem good_env {ρ : ℕ → ZFSet.{0}} (h : ∀ i, ρ i ∈ M) {x} (hx : x ∈ M) :
    ∀ i, envCons x ρ i ∈ M
  | 0 => hx
  | i+1 => h i

/-- Conjunction. -/
def conj (p q : Code) : Code where
  formula := .and p.formula q.formula
  pred M _ ρ := p.pred M ρ ∧ q.pred M ρ
  realizes ρ h := (realize_and ..).trans (and_congr (p.realizes ρ h) (q.realizes ρ h))

/-- Implication. -/
def implies (p q : Code) : Code where
  formula := .imp p.formula q.formula
  pred M _ ρ := p.pred M ρ → q.pred M ρ
  realizes ρ h := (realize_imp ..).trans (imp_congr (p.realizes ρ h) (q.realizes ρ h))

/-- Negation. -/
def neg (p : Code) : Code where
  formula := .not p.formula
  pred M _ ρ := ¬ p.pred M ρ
  realizes ρ h := (realize_not ..).trans (not_congr (p.realizes ρ h))

/-- Universal quantification in the model. -/
def every (p : Code) : Code where
  formula := .all p.formula
  pred M _ ρ := ∀ x ∈ M, p.pred M (envCons x ρ)
  realizes _ h := (realize_all ..).trans <| forall_congr' fun _ => forall_congr' fun hx =>
    p.realizes _ (good_env h hx)

/-- Existential quantification in the model. -/
def someVar (p : Code) : Code where
  formula := .ex p.formula
  pred M _ ρ := ∃ x ∈ M, p.pred M (envCons x ρ)
  realizes _ h := (realize_ex ..).trans <| exists_congr fun _ => and_congr_right fun hx =>
    p.realizes _ (good_env h hx)

/-- Bounded universal quantification. -/
def allIn (i : ℕ) (p : Code) : Code where
  formula := ball i p.formula
  pred M _ ρ := ∀ x ∈ ρ i, p.pred M (envCons x ρ)
  realizes _ h := (realize_ball_of_transitive TransitiveModel.trans (h i)).trans <|
    forall_congr' fun _ => forall_congr' fun hx =>
      p.realizes _ (good_env h (TransitiveModel.trans (h i) hx))

/-- Bounded existential quantification. -/
def someIn (i : ℕ) (p : Code) : Code where
  formula := bex i p.formula
  pred M _ ρ := ∃ x ∈ ρ i, p.pred M (envCons x ρ)
  realizes _ h := (realize_bex_of_transitive TransitiveModel.trans (h i)).trans <|
    exists_congr fun _ => and_congr_right fun hx =>
      p.realizes _ (good_env h (TransitiveModel.trans (h i) hx))

/-- Equality. -/
def same (i j : ℕ) : Code where
  formula := .eq i j
  pred _ _ ρ := ρ i = ρ j
  realizes _ _ := realize_eq ..

/-- Membership. -/
def belongs (i j : ℕ) : Code where
  formula := .mem i j
  pred _ _ ρ := ρ i ∈ ρ j
  realizes _ _ := realize_mem ..

/-- Ternary relation represented by nested ordered pairs. -/
def trip (r a x y : ℕ) : Code where
  formula := .ex (.and (.isPair (x+1) (y+1) 0) (pairMemF (a+1) 0 (r+1)))
  pred _ _ ρ := Trip (ρ r) (ρ a) (ρ x) (ρ y)
  realizes {M} _ ρ h := by
    have t := TransitiveModel.trans (M := M)
    rw [realize_ex]
    constructor
    · rintro ⟨p, hp, hh⟩
      rw [realize_and, realize_isPair t hp, realize_pairMemF (by simpa using h r)] at hh
      simp only [envCons_zero, envCons_succ] at hh
      obtain ⟨rfl, he⟩ := hh
      exact he
    intro hh
    have hp := TransitiveModel.pair_mem (h x) (h y)
    refine ⟨_, hp, ?_⟩
    rw [realize_and, realize_isPair t hp, realize_pairMemF (by simpa using h r)]
    exact ⟨rfl, hh⟩

/-- Injections witnessing the equality of the carrier's size with ℵ₁. -/
def cardinality (i : ℕ) : Code where
  formula := .ex (.and (.isOmega 0) (.ex (.and (isCardSuccF 1 0)
    (.and (hasInjectionF (i+2) 0) (hasInjectionF 0 (i+2))))))
  pred M _ ρ := HasInjectionIn M (ρ i) (aleph1In M) ∧ HasInjectionIn M (aleph1In M) (ρ i)
  realizes {M} _ ρ h := by
    have t := TransitiveModel.trans (M := M)
    rw [realize_ex]
    constructor
    · rintro ⟨w, hw, H⟩
      rw [realize_and, realize_isOmega_iff t hw, realize_ex] at H
      obtain ⟨rfl, k, hk, H'⟩ := H
      rw [realize_and, realize_isCardSuccF_omega rfl hk, realize_and,
        realize_hasInjectionF t (by simpa using h i) hk,
        realize_hasInjectionF t hk (by simpa using h i)] at H'
      obtain ⟨rfl, h'⟩ := H'
      exact h'
    intro hh
    have hw : ZFSet.omega ∈ M := TransitiveModel.omega_mem
    have hk : aleph1In M ∈ M := aleph1In_mem
    refine ⟨_, hw, ?_⟩
    rw [realize_and, realize_isOmega_iff t hw, realize_ex]
    refine ⟨rfl, _, hk, ?_⟩
    rw [realize_and, realize_isCardSuccF_omega rfl hk, realize_and,
      realize_hasInjectionF t (by simpa using h i) hk,
      realize_hasInjectionF t hk (by simpa using h i)]
    exact ⟨rfl, hh⟩

end Code

end TopologyByExample.OpenProblems.Solutions.TbeOp0555

end
end _Consolidated_004

-- Source: TbeOp0555/Diagonal.lean
section _Consolidated_005

/-!
# Diagonalization in the generic ultrafilter

Countable closure brings a sequence of members back to the ground model.
There the conditions disjoint from one of its terms or diagonal for all
of them are dense. The diagonal condition is constructed by recursion with
choice inside the model.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555

open Forcing

local notation "W" => FilterModel.natDomain

open FilterModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]

/-- The reals of the model, represented by subsets of ω. -/
abbrev reals (M : Set ZFSet.{0}) [TransitiveModel M] :=
  TransitiveModel.powersetIn M W

theorem reals_mem : reals M ∈ M :=
  TransitiveModel.powersetIn_mem TransitiveModel.omega_mem

theorem real_iff {A : ZFSet.{0}} : A ∈ reals M ↔ A ∈ M ∧ A ⊆ W :=
  TransitiveModel.mem_powersetIn TransitiveModel.omega_mem

/-- The next element is above earlier ones and belongs to the sets they index. -/
def Next (M : Set ZFSet.{0}) [TransitiveModel M] (s p n r y : ZFSet.{0}) : Prop :=
  y ∈ p ∧ n ∈ y ∧ ∀ i ∈ n, ∀ j ∈ W, ZFSet.pair i j ∈ r →
    j ∈ y ∧ ∀ B ∈ reals M, ZFSet.pair j B ∈ s → y ∈ B

theorem next_def {s p} (hs : s ∈ M) (hp : p ∈ M) : Definable3 M (Next M s p) := by
  have t := TransitiveModel.trans (M := M)
  have e := TransitiveModel.nonempty (M := M)
  exact ((Delta0Pred.mem_const hp 2).and ((Delta0Pred.mem e 0 2).and
    (Delta0Pred.ball t 0 (Delta0Pred.ball_const t TransitiveModel.omega_mem
      ((Delta0Pred.pair_mem t e 1 0 3).imp ((Delta0Pred.mem e 0 4).and
        (Delta0Pred.ball_const t reals_mem
          ((Delta0Pred.pair_mem_const t e hs 1 0).imp (Delta0Pred.mem e 5 0))))))))).toDefinable

theorem next_ex {p s} (hp : p ∈ conditions M) (hf : ZFSet.IsFunc W (reals M) s)
    (hsub : ∀ j ∈ W, decode p ⊆* decode (apply s j))
    {n r} (hn : n ∈ W) (hr : ZFSet.IsFunc n W r) :
    ∃ y ∈ W, Next M s p n r y := by
  classical
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  let T (i : ℕ) := {m : ℕ | apply r (zfNat i) ∈ zfNat m ∧
    m ∈ decode (apply s (apply r (zfNat i)))}
  have ht : decode p ⊆* ⋂ i ∈ Iio n, T i := by
    apply almostSubset_biInter (finite_Iio n)
    intro i hi
    have ha := apply_mem_codomain hr (zfNat_mem_iff.mpr hi)
    obtain ⟨k, hk⟩ := mem_omega_iff.mp ha
    refine ((finite_Iic k).union (hsub _ ha)).subset ?_
    intro m hm
    by_cases hkm : k < m
    · exact Or.inr ⟨hm.1, fun he => hm.2 ⟨hk.symm ▸ zfNat_mem_iff.mpr hkm, he⟩⟩
    exact Or.inl (not_lt.mp hkm)
  have hp' : decode p ⊆* decode p ∩ ⋂ i ∈ Iio n, T i :=
    ht.subset fun _ h => ⟨h.1, fun h' => h.2 ⟨h.1, h'⟩⟩
  obtain ⟨y, ⟨hy, hT⟩, hny⟩ := (hp'.infinite (condition_iff.mp hp).2.2).exists_gt n
  refine ⟨_, zfNat_mem_omega y, hy, zfNat_mem_iff.mpr hny, ?_⟩
  intro i hi j _ hij
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hi)
  rw [← apply_eq_of_mem (isFunction_of_isFunc hr) hij]
  have h := mem_iInter₂.mp hT a (zfNat_mem_iff.mp hi)
  refine ⟨h.1, fun B _ hb => ?_⟩
  rw [← apply_eq_of_mem (isFunction_of_isFunc hf) hb]
  exact h.2

/-- Either one term is avoided entirely, or every two points in order meet
the diagonal test. -/
def Good (M : Set ZFSet.{0}) [TransitiveModel M] (s q : ZFSet.{0}) : Prop :=
  (∃ i ∈ W, ∃ B ∈ reals M, ZFSet.pair i B ∈ s ∧ ∀ j ∈ q, j ∉ B) ∨
  ∀ i ∈ q, ∀ j ∈ q, i ∈ j → ∀ B ∈ reals M, ZFSet.pair i B ∈ s → j ∈ B

theorem good_def {s} (hs : s ∈ M) : Definable1 M (Good M s) := by
  have t := TransitiveModel.trans (M := M)
  have e := TransitiveModel.nonempty (M := M)
  exact ((Delta0Pred.bex_const t TransitiveModel.omega_mem
    (Delta0Pred.bex_const t reals_mem ((Delta0Pred.pair_mem_const t e hs 1 0).and
      (Delta0Pred.ball t 2 (Delta0Pred.mem e 0 1).not)))).or
    (Delta0Pred.ball t 0 (Delta0Pred.ball t 1 ((Delta0Pred.mem e 1 0).imp
      (Delta0Pred.ball_const t reals_mem
        ((Delta0Pred.pair_mem_const t e hs 2 0).imp (Delta0Pred.mem e 1 0))))))).toDefinable

theorem dense_good {p s} (hp : p ∈ conditions M) (hs : s ∈ M)
    (hf : ZFSet.IsFunc W (reals M) s) :
    ∃ q ∈ conditions M, (poset M).Le q p ∧ Good M s q := by
  obtain ⟨hpm, hpw, _⟩ := condition_iff.mp hp
  have w : W ∈ M := TransitiveModel.omega_mem
  by_cases hsub : ∀ j ∈ W, decode p ⊆* decode (apply s j)
  · obtain ⟨f, hfm, step⟩ := exists_ord_seq_of_step w isOrdinal_omega w (zfNat_mem_omega 0)
      (next_def hs hpm) (fun _ hn _ _ hr _ => next_ex hp hf hsub hn hr)
    obtain ⟨hfM, hfun⟩ := (TransitiveModel.mem_funsIn w w).mp hfm
    have hff := isFunction_of_isFunc hfun
    have hf' {i} (hi : i ∈ W) : ZFSet.pair i (apply f i) ∈ f :=
      pair_apply_mem hff (by rwa [dom_eq_of_isFunc hfun])
    have hin {x} (hx : x ∈ ran f) : ∃ i ∈ W, apply f i = x := by
      obtain ⟨i, hi⟩ := mem_ran.mp hx
      exact ⟨i, (ZFSet.pair_mem_prod.mp (hfun.1 hi)).1, apply_eq_of_mem hff hi⟩
    have hr : ran f ⊆ p := by
      intro x hx
      obtain ⟨i, hi, rfl⟩ := hin hx
      exact (step i hi).1
    have hc : ran f ∈ conditions M := by
      refine condition_iff.mpr ⟨ran_mem hfM, fun _ hx => hpw (hr hx),
        (infinite_iff (fun _ hx => hpw (hr hx))).mp ⟨fun _ hx => hpw (hr hx), ?_⟩⟩
      exact fun n hn => ⟨_, mem_ran.mpr ⟨_, hf' hn⟩, (step n hn).2.1⟩
    refine ⟨_, hc, le_iff.mpr ⟨hc, hp, almostSubset_of_subset fun _ hx => hr hx⟩,
      Or.inr ?_⟩
    intro x hx y hy hxy
    obtain ⟨i, hi, rfl⟩ := hin hx
    obtain ⟨j, hj, rfl⟩ := hin hy
    have hlt {a b} (ha : a ∈ W) (hb : b ∈ W) (hab : a ∈ b) :=
      (step _ hb).2.2 _ hab _ (apply_mem_codomain hfun ha)
        (pair_mem_restrict.mpr ⟨hf' ha, hab⟩)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    rcases lt_trichotomy i j with h | rfl | h
    · exact (hlt hi hj (zfNat_mem_iff.mpr h)).2
    · exact (ZFSet.mem_irrefl _ hxy).elim
    exact (ZFSet.mem_asymm hxy (hlt hj hi (zfNat_mem_iff.mpr h)).1).elim
  push Not at hsub
  obtain ⟨i, hi, h⟩ := hsub
  have hb := apply_mem_codomain hf hi
  have hc : p \ apply s i ∈ conditions M := by
    refine condition_iff.mpr ⟨TransitiveModel.sdiff_mem hpm (real_iff.mp hb).1,
      fun _ hx => hpw (ZFSet.mem_sdiff.mp hx).1, ?_⟩
    exact fun hfin => h (hfin.subset fun _ hx => ZFSet.mem_sdiff.mpr hx)
  exact ⟨_, hc, le_iff.mpr ⟨hc, hp,
    almostSubset_of_subset fun _ hx => (ZFSet.mem_sdiff.mp hx).1⟩,
    Or.inl ⟨_, hi, _, hb, pair_apply_mem (isFunction_of_isFunc hf)
      (by rwa [dom_eq_of_isFunc hf]), fun _ hx => (ZFSet.mem_sdiff.mp hx).2⟩⟩

/-- The parts of selectivity needed for the group. -/
structure DiagonalBase (M : Set ZFSet.{0}) [TransitiveModel M] (U : ZFSet.{0}) : Prop where
  mem : U ∈ M
  full : W ∈ U
  real : ∀ A ∈ U, A ∈ reals M
  infinite : ∀ A ∈ U, (decode A).Infinite
  inter : ∀ A ∈ U, ∀ B ∈ U, A ∩ B ∈ U
  avoids : ∀ i : ℕ, W \ {zfNat i} ∈ U
  decide : ∀ A ∈ reals M, A ∈ U ∨ W \ A ∈ U
  diagonal : ∀ s ∈ M, ZFSet.IsFunc W (reals M) s → (∀ i ∈ W, apply s i ∈ U) →
    ∃ D ∈ U, ∀ i ∈ D, ∀ j ∈ D, i ∈ j → j ∈ apply s i

theorem generic_diagonal (N : CTM.{0}) {G} (h : IsGeneric (poset N.carrier) G) :
    DiagonalBase (N.extend _ h).carrier (genericSet (poset N.carrier) G) := by
  have hm := @mem_genericSet _ _ _ _ h.subset
  have hc {p} (hp : p ∈ G) := (condition_iff (M := N.carrier)).mp (h.subset hp)
  have hr : reals (N.extend _ h).carrier = reals N.carrier :=
    sigmaClosed_powersetIn_omega_eq N _ sigmaClosed h
  refine ⟨genericSet_mem_genericExtension _ h.toIsFilter, hm.mpr h.one_mem, ?_,
    fun _ hp => (hc (hm.mp hp)).2.2,
    fun _ hp _ hq => hm.mpr (inter_mem h.toIsFilter (hm.mp hp) (hm.mp hq)),
    fun i => hm.mpr (omit_mem h.toIsFilter i), ?_, ?_⟩
  · intro A ha
    rw [hr]
    exact real_iff.mpr ⟨(hc (hm.mp ha)).1, (hc (hm.mp ha)).2.1⟩
  · intro A ha
    rw [hr] at ha
    exact (decide_ground h (real_iff.mp ha).1 (real_iff.mp ha).2).imp hm.mpr hm.mpr
  intro s hs hf hU
  rw [hr] at hf
  have hsM := sigmaClosed_no_new_omega_seq N _ sigmaClosed h reals_mem hs hf
  obtain ⟨p, hp, hg, _⟩ := h.meets_definable_denseBelow h.one_mem (good_def hsM)
    (fun _ hq _ => dense_good hq hsM hf)
  rcases hg with ⟨i, hi, B, _, he, hdis⟩ | hg
  · have hb := hm.mp (hU i hi)
    rw [apply_eq_of_mem (isFunction_of_isFunc hf) he] at hb
    obtain ⟨j, hj⟩ := (hc (inter_mem h.toIsFilter hp hb)).2.2.nonempty
    exact (hdis _ (ZFSet.mem_inter.mp hj).1 (ZFSet.mem_inter.mp hj).2).elim
  refine ⟨_, hm.mpr hp, fun i hi j hj hij => ?_⟩
  exact hg i hi j hj hij _ (apply_mem_codomain hf ((hc hp).2.1 hi))
    (pair_apply_mem (isFunction_of_isFunc hf) (by
      rw [dom_eq_of_isFunc hf]
      exact (hc hp).2.1 hi))

variable {U : ZFSet.{0}}

/-- Apply diagonalization to a definable request for one set per number. -/
theorem DiagonalBase.choose (h : DiagonalBase M U)
    {P : ZFSet.{0} → ZFSet.{0} → Prop} (hd : Definable3 M (fun i _ A => A ∈ U ∧ P i A))
    (he : ∀ i ∈ W, ∃ A ∈ U, P i A) :
    ∃ D ∈ U, ∀ i ∈ D, ∃ A ∈ U, P i A ∧ ∀ j ∈ D, i ∈ j → j ∈ A := by
  have w : W ∈ M := TransitiveModel.omega_mem
  obtain ⟨s, hs, H⟩ := exists_ord_seq_of_step w isOrdinal_omega reals_mem
    (h.real _ h.full) hd (by
      intro i hi _ _ _ _
      obtain ⟨A, ha, hp⟩ := he i hi
      exact ⟨_, h.real _ ha, ha, hp⟩)
  obtain ⟨hsM, hf⟩ := (TransitiveModel.mem_funsIn w reals_mem).mp hs
  obtain ⟨D, hD, h'⟩ := h.diagonal _ hsM hf (fun i hi => (H i hi).1)
  refine ⟨_, hD, fun i hi => ?_⟩
  have ha := H _ ((real_iff.mp (h.real D hD)).2 hi)
  exact ⟨_, ha.1, ha.2, h' _ hi⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0555

end
end _Consolidated_005

-- Source: TbeOp0555/Sentence.lean
section _Consolidated_006

/-!
# A closed first-order sentence for Simon’s question

The five outer variables are X, e, P, U and R, in this order. In each
component their de Bruijn indices are thus 4, 3, 2, 1 and 0 before any
further quantifiers. P codes multiplication and R the neighborhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555

open Forcing

namespace Code

local infixr:35 " ⋏ " => Code.conj
local infixr:30 " ⟹ " => Code.implies

/-- The identity, product, inverse and associativity clauses. -/
def group : Code :=
  belongs 3 4 ⋏
  (allIn 4 <| allIn 5 <| someIn 6 <| trip 5 2 1 0 ⋏
    allIn 7 (trip 6 3 2 0 ⟹ same 0 1)) ⋏
  (allIn 4 (trip 3 4 0 0 ⋏ trip 3 0 4 0)) ⋏
  (allIn 4 <| someIn 5 <| trip 4 0 1 5) ⋏
  (allIn 4 <| allIn 5 <| allIn 6 <| allIn 7 <| allIn 8 <| allIn 9 <|
    trip 8 5 4 2 ⟹ trip 8 4 3 1 ⟹ trip 8 2 3 0 ⟹ trip 8 5 1 0)

/-- Nonempty, centered and directed indices and openness of basic neighborhoods. -/
def basis : Code :=
  (someIn 1 <| same 0 0) ⋏
  (allIn 1 <| allIn 5 <| trip 2 1 0 0) ⋏
  (allIn 1 <| allIn 2 <| allIn 6 <| someIn 4 <| allIn 8 <|
    trip 5 1 2 0 ⟹ trip 5 4 2 0 ⋏ trip 5 3 2 0) ⋏
  (allIn 1 <| allIn 5 <| allIn 6 <| trip 3 2 1 0 ⟹
    (someIn 4 <| allIn 8 <| trip 5 1 2 0 ⟹ trip 5 4 3 0))

/-- Continuity at each pair, and continuity of inversion at each point. -/
def continuous : Code :=
  (allIn 4 <| allIn 5 <| allIn 6 <| trip 5 2 1 0 ⟹
    (allIn 4 <| someIn 5 <| someIn 6 <| allIn 10 <| allIn 11 <| allIn 12 <|
      trip 9 4 8 2 ⟹ trip 9 3 7 1 ⟹ trip 11 2 1 0 ⟹ trip 9 5 6 0)) ⋏
  (allIn 4 <| allIn 5 <| trip 4 0 1 5 ⟹
    (allIn 3 <| someIn 4 <| allIn 8 <| allIn 9 <|
      trip 6 2 5 1 ⟹ trip 8 0 1 9 ⟹ trip 6 3 4 0))

/-- The set at index 0 is relatively open. -/
def opened : Code :=
  allIn 5 (belongs 0 1 ⟹ (someIn 3 <| allIn 7 <| trip 4 1 2 0 ⟹ belongs 0 3))

/-- With d new variables, the newest point is in the closure of the first set. -/
def closeAt (d : ℕ) : Code :=
  allIn (1+d) (someIn (5+d) (trip (2+d) 1 2 0 ⋏ belongs 0 (1+d)))

/-- Separation, nondiscreteness, and openness of closures of open sets. -/
def space : Code :=
  (allIn 4 <| allIn 5 <| (same 1 0).neg ⟹
    (someIn 3 <| someIn 4 <| allIn 8 <| trip 5 2 4 0 ⟹ (trip 5 1 3 0).neg)) ⋏
  (allIn 1 <| someIn 5 <| trip 2 1 5 0 ⋏ (same 0 5).neg) ⋏
  (every (opened ⟹ allIn 5 (closeAt 2 ⟹
    (someIn 3 <| allIn 7 <| trip 4 1 2 0 ⟹ closeAt 4))))

/-- Quantify over the five components of the encoded group. -/
def existence : Code :=
  someVar <| someVar <| someVar <| someVar <| someVar <|
    cardinality 4 ⋏ group ⋏ basis ⋏ continuous ⋏ space

end Code

/-- Existence of a nondiscrete extremally disconnected Hausdorff topological
group of size ℵ₁. -/
def sentence := Code.existence.formula

theorem sentence_closed : sentence.IsSentence := rfl

theorem satisfies_sentence {M : Set ZFSet.{0}} [TransitiveModel M] :
    Satisfies M sentence ↔ ExistsGroup M := by
  refine (Code.existence.realizes (fun _ => ∅) (fun _ => TransitiveModel.empty_mem M)).trans ?_
  change (∃ X ∈ M, ∃ e ∈ M, ∃ P ∈ M, ∃ U ∈ M, ∃ R ∈ M,
    (HasInjectionIn M X (aleph1In M) ∧ HasInjectionIn M (aleph1In M) X) ∧
    GroupData X e P ∧ BasisData X U R ∧ ContinuousData X e P U R ∧ SpaceData M X e U R) ↔ _
  simp only [ExistsGroup, and_assoc]

end TopologyByExample.OpenProblems.Solutions.TbeOp0555

end
end _Consolidated_006

-- Source: TbeOp0555/Cubes.lean
section _Consolidated_007

/-!
# Finite changes of subsets of the naturals

The group consists of all reals of the model, with symmetric difference.
Each basic neighborhood allows finitely many coordinates to change in an
assigned set. The multiplication and basis relations are sets of triples
in the given model.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555

open Forcing

local notation "W" => FilterModel.natDomain

open FilterModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]
variable {x y z a b i U : ZFSet.{0}}

/-- Symmetric difference of two sets. -/
def add (x y : ZFSet.{0}) := (x \ y) ∪ (y \ x)

theorem bit {i x y : ZFSet.{0}} : i ∈ add x y ↔ ¬(i ∈ x ↔ i ∈ y) := by
  simp only [add, ZFSet.mem_union, ZFSet.mem_sdiff]
  tauto

theorem add_real (hx : x ∈ reals M) (hy : y ∈ reals M) : add x y ∈ reals M := by
  obtain ⟨hxM, hx'⟩ := real_iff.mp hx
  obtain ⟨hyM, hy'⟩ := real_iff.mp hy
  refine real_iff.mpr ⟨TransitiveModel.union_mem (TransitiveModel.sdiff_mem hxM hyM)
    (TransitiveModel.sdiff_mem hyM hxM), ?_⟩
  exact fun i hi => (ZFSet.mem_union.mp hi).elim
    (fun h => hx' (ZFSet.mem_sdiff.mp h).1) (fun h => hy' (ZFSet.mem_sdiff.mp h).1)

theorem zero_real : (∅ : ZFSet.{0}) ∈ reals M :=
  real_iff.mpr ⟨TransitiveModel.empty_mem M, fun i hi => (ZFSet.notMem_empty i hi).elim⟩

theorem single_real (hi : i ∈ W) : ({i} : ZFSet.{0}) ∈ reals M := by
  refine real_iff.mpr ⟨TransitiveModel.singleton_mem
    (TransitiveModel.trans TransitiveModel.omega_mem hi), fun j hj => ?_⟩
  rwa [ZFSet.mem_singleton.mp hj]

theorem eq_of_bits (hx : x ∈ reals M) (hy : y ∈ reals M)
    (h : ∀ i ∈ W, i ∈ x ↔ i ∈ y) : x = y :=
  ZFSet.ext fun _ => ⟨fun hi => (h _ ((real_iff.mp hx).2 hi)).mp hi,
    fun hi => (h _ ((real_iff.mp hy).2 hi)).mpr hi⟩

theorem add_zero (x : ZFSet.{0}) : add x ∅ = x :=
  ZFSet.ext fun i => by simp [bit]

theorem zero_add (x : ZFSet.{0}) : add ∅ x = x :=
  ZFSet.ext fun i => by simp [bit]

theorem add_eq_zero : add x y = ∅ ↔ x = y := by
  rw [ZFSet.eq_empty]
  simp only [bit, not_not]
  exact ⟨ZFSet.ext, by rintro rfl i; rfl⟩

theorem add_assoc (x y z : ZFSet.{0}) : add (add x y) z = add x (add y z) := by
  refine ZFSet.ext fun i => ?_
  simp only [bit]
  tauto

/-- Support of a difference as an ordinary set of natural numbers. -/
def delta (x y : ZFSet.{0}) := decode (add x y)

theorem delta_bit {n : ℕ} : n ∈ delta x y ↔ ¬(zfNat n ∈ x ↔ zfNat n ∈ y) := bit

theorem delta_empty (hx : x ∈ reals M) (hy : y ∈ reals M)
    (h : delta x y = ∅) : x = y := by
  refine eq_of_bits hx hy fun i hi => ?_
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hi
  exact of_not_not fun he => Set.notMem_empty j (h ▸ delta_bit.mpr he)

theorem delta_tri : delta x z ⊆ delta x y ∪ delta y z := by
  intro n
  simp only [mem_union, delta_bit]
  tauto

theorem delta_add : delta (add x y) (add a b) ⊆ delta x a ∪ delta y b := by
  intro n
  simp only [mem_union, delta_bit, bit]
  tauto

theorem delta_step {n : ℕ} (hn : n ∈ delta x y) :
    delta (add x {zfNat n}) y = delta x y \ {n} := by
  ext i
  simp only [mem_sdiff, mem_singleton_iff, delta_bit, bit, ZFSet.mem_singleton,
    zfNat_injective.eq_iff]
  by_cases hi : i = n
  · subst i
    rw [delta_bit] at hn
    tauto
  tauto

theorem delta_one (x : ZFSet.{0}) (n : ℕ) : delta x (add x {zfNat n}) = {n} := by
  ext i
  simp only [mem_singleton_iff, delta_bit, bit, ZFSet.mem_singleton, zfNat_injective.eq_iff]
  tauto

/-- Allow only a finite number of changes drawn from a. -/
def Tube (a x y : ZFSet.{0}) : Prop :=
  ∃ n ∈ W, ∀ j ∈ W, ¬(j ∈ x ↔ j ∈ y) → j ∈ n ∧ j ∈ a

theorem tube_iff : Tube a x y ↔ (delta x y).Finite ∧ delta x y ⊆ decode a := by
  constructor
  · rintro ⟨n, hn, h⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    have hh {j : ℕ} (hj : j ∈ delta x y) :=
      h _ (zfNat_mem_omega _) (delta_bit.mp hj)
    exact ⟨(finite_Iio n).subset fun _ hj => zfNat_mem_iff.mp (hh hj).1,
      fun _ hj => (hh hj).2⟩
  · rintro ⟨hf, hs⟩
    obtain ⟨n, hn⟩ := hf.bddAbove
    refine ⟨_, zfNat_mem_omega (n+1), fun j hj h => ?_⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    have hd : j ∈ delta x y := delta_bit.mpr h
    exact ⟨zfNat_mem_iff.mpr (Nat.lt_succ_of_le (hn hd)), hs hd⟩

theorem tube_self (a x : ZFSet.{0}) : Tube a x x :=
  ⟨_, zfNat_mem_omega 0, fun _ _ h => (h Iff.rfl).elim⟩

theorem tube_union {u v : ZFSet.{0}} (h : Tube a x y) (h' : Tube a u v)
    (hd : delta z b ⊆ delta x y ∪ delta u v) : Tube a z b := by
  obtain ⟨hf, hs⟩ := tube_iff.mp h
  obtain ⟨hf', hs'⟩ := tube_iff.mp h'
  exact tube_iff.mpr ⟨(hf.union hf').subset hd, hd.trans (union_subset hs hs')⟩

theorem tube_one {n : ℕ} (x : ZFSet.{0}) (hn : zfNat n ∈ a) : Tube a x (add x {zfNat n}) := by
  rw [tube_iff, delta_one]
  exact ⟨finite_singleton _, singleton_subset_iff.mpr hn⟩

theorem tube_def (M : Set ZFSet.{0}) [TransitiveModel M] (a x y : ℕ) :
    Delta0Pred M (fun ρ => Tube (ρ a) (ρ x) (ρ y)) := by
  have t := TransitiveModel.trans (M := M)
  have e := TransitiveModel.nonempty (M := M)
  exact Delta0Pred.bex_const t TransitiveModel.omega_mem
    (Delta0Pred.ball_const t TransitiveModel.omega_mem
      (((Delta0Pred.mem e 0 (x+2)).iff (Delta0Pred.mem e 0 (y+2))).not.imp
        ((Delta0Pred.mem e 0 1).and (Delta0Pred.mem e 0 (a+2)))))

end TopologyByExample.OpenProblems.Solutions.TbeOp0555

end
end _Consolidated_007

-- Source: TbeOp0555/Group.lean
section _Consolidated_008

/-!
# The internal Boolean topological group

A bounded separation for each ternary relation places both the group law
and the basis in the model. The Hausdorff and continuity tests reduce to
individual coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555

open Forcing

local notation "W" => FilterModel.natDomain

open FilterModel

variable {M : Set ZFSet.{0}} [TransitiveModel M] {x y z U : ZFSet.{0}}

/-- The relation on reals given by a predicate on three reals. -/
def relation (M : Set ZFSet.{0}) [TransitiveModel M]
    (P : ZFSet.{0} → ZFSet.{0} → ZFSet.{0} → Prop) :=
  ZFSet.sep (fun t => ∃ a ∈ reals M, ∃ b ∈ reals M, ∃ c ∈ reals M,
    ∃ p ∈ ZFSet.prod (reals M) (reals M), p = ZFSet.pair b c ∧ t = ZFSet.pair a p ∧ P a b c)
    (ZFSet.prod (reals M) (ZFSet.prod (reals M) (reals M)))

theorem relation_mem {P : ZFSet.{0} → ZFSet.{0} → ZFSet.{0} → Prop}
    (hd : Delta0Pred M (fun ρ => P (ρ 3) (ρ 2) (ρ 1))) : relation M P ∈ M := by
  have t := TransitiveModel.trans (M := M)
  have e := TransitiveModel.nonempty (M := M)
  have hm : reals M ∈ M := reals_mem
  have hp := TransitiveModel.prod_mem hm hm
  unfold relation
  apply TransitiveModel.sep_mem_of_definable _ (TransitiveModel.prod_mem hm hp)
  exact (Delta0Pred.bex_const t hm (Delta0Pred.bex_const t hm (Delta0Pred.bex_const t hm
    (Delta0Pred.bex_const t hp ((Delta0Pred.isPair t e 2 1 0).and
      ((Delta0Pred.isPair t e 3 0 4).and hd)))))).toDefinable

theorem trip_relation {P : ZFSet.{0} → ZFSet.{0} → ZFSet.{0} → Prop} (hx : x ∈ reals M)
    (hy : y ∈ reals M) (hz : z ∈ reals M) :
    Trip (relation M P) x y z ↔ P x y z := by
  rw [Trip, relation, ZFSet.mem_sep]
  have hp := ZFSet.pair_mem_prod.mpr ⟨hy, hz⟩
  constructor
  · rintro ⟨_, a, _, b, _, c, _, _, _, rfl, he, h⟩
    simp only [ZFSet.pair_inj] at he
    obtain ⟨rfl, rfl, rfl⟩ := he
    exact h
  exact fun h => ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hp⟩, _, hx, _, hy, _, hz, _, hp, rfl, rfl, h⟩

/-- Multiplication graph on the internal power set. -/
def law (M : Set ZFSet.{0}) [TransitiveModel M] :=
  relation M (fun x y z => ∀ i ∈ W, i ∈ z ↔ ¬(i ∈ x ↔ i ∈ y))

theorem law_mem : law M ∈ M := by
  have t := TransitiveModel.trans (M := M)
  have e := TransitiveModel.nonempty (M := M)
  apply relation_mem
  exact Delta0Pred.ball_const t TransitiveModel.omega_mem
    ((Delta0Pred.mem e 0 2).iff ((Delta0Pred.mem e 0 4).iff (Delta0Pred.mem e 0 3)).not)

theorem trip_law (hx : x ∈ reals M) (hy : y ∈ reals M) (hz : z ∈ reals M) :
    Trip (law M) x y z ↔ z = add x y := by
  rw [law, trip_relation hx hy hz]
  exact ⟨fun h => eq_of_bits hz (add_real hx hy) fun i hi => (h i hi).trans bit.symm,
    fun h i _ => by rw [h, bit]⟩

theorem group_law : GroupData (reals M) ∅ (law M) := by
  refine ⟨zero_real, ?_, ?_, ?_, ?_⟩
  · intro x hx y hy
    have h := add_real hx hy
    exact ⟨_, h, (trip_law hx hy h).mpr rfl, fun _ ht => (trip_law hx hy ht).mp⟩
  · intro x hx
    exact ⟨(trip_law zero_real hx hx).mpr (zero_add x).symm,
      (trip_law hx zero_real hx).mpr (add_zero x).symm⟩
  · intro x hx
    exact ⟨_, hx, (trip_law hx hx zero_real).mpr (add_eq_zero.mpr rfl).symm⟩
  intro x hx y hy z hz a ha b hb c hc hxy hyz hh
  rw [trip_law hx hy ha] at hxy
  rw [trip_law hy hz hb] at hyz
  rw [trip_law ha hz hc] at hh
  rw [trip_law hx hb hc, hh, hxy, hyz, add_assoc]

/-- The basic neighborhoods. Only indices in U will be used. -/
def tubes (M : Set ZFSet.{0}) [TransitiveModel M] := relation M Tube

theorem tubes_mem : tubes M ∈ M := relation_mem (tube_def M 3 2 1)

theorem trip_tubes (hx : x ∈ reals M) (hy : y ∈ reals M) (hz : z ∈ reals M) :
    Trip (tubes M) x y z ↔ Tube x y z := trip_relation hx hy hz

theorem basis_tubes (h : DiagonalBase M U) : BasisData (reals M) U (tubes M) := by
  refine ⟨⟨_, h.full, rfl⟩, ?_, ?_, ?_⟩
  · exact fun _ ha _ hx => (trip_tubes (h.real _ ha) hx hx).mpr (tube_self _ _)
  · intro a ha b hb x hx
    have hc := h.inter a ha b hb
    refine ⟨_, hc, fun y hy hh => ?_⟩
    obtain ⟨hf, hs⟩ := tube_iff.mp ((trip_tubes (h.real _ hc) hx hy).mp hh)
    exact ⟨(trip_tubes (h.real _ ha) hx hy).mpr (tube_iff.mpr
      ⟨hf, fun _ hi => (ZFSet.mem_inter.mp (hs hi)).1⟩),
      (trip_tubes (h.real _ hb) hx hy).mpr (tube_iff.mpr
        ⟨hf, fun _ hi => (ZFSet.mem_inter.mp (hs hi)).2⟩)⟩
  intro a ha x hx y hy hxy
  have hr := h.real a ha
  exact ⟨_, ha, fun _ hz hyz => (trip_tubes hr hx hz).mpr <|
    tube_union ((trip_tubes hr hx hy).mp hxy) ((trip_tubes hr hy hz).mp hyz) delta_tri⟩

theorem continuous_law (h : DiagonalBase M U) :
    ContinuousData (reals M) ∅ (law M) U (tubes M) := by
  constructor
  · intro x hx y hy z hz hxy a ha
    have hr := h.real a ha
    refine ⟨_, ha, _, ha, fun s hs t ht w hw hxs hyt hst => ?_⟩
    rw [trip_tubes hr hz hw, (trip_law hx hy hz).mp hxy, (trip_law hs ht hw).mp hst]
    exact tube_union ((trip_tubes hr hx hs).mp hxs) ((trip_tubes hr hy ht).mp hyt) delta_add
  intro x hx y hy hxy a ha
  have he := add_eq_zero.mp ((trip_law hy hx zero_real).mp hxy).symm
  subst y
  refine ⟨_, ha, fun s hs t ht hh hst => ?_⟩
  rwa [add_eq_zero.mp ((trip_law ht hs zero_real).mp hst).symm]

theorem separate_tubes (h : DiagonalBase M U) (hx : x ∈ reals M) (hy : y ∈ reals M)
    (hne : x ≠ y) :
    ∃ a ∈ U, ∃ b ∈ U, ∀ z ∈ reals M, Trip (tubes M) a x z → ¬Trip (tubes M) b y z := by
  obtain ⟨i, hi⟩ := Set.ne_empty_iff_nonempty.mp
    (show delta x y ≠ ∅ from fun he => hne (delta_empty hx hy he))
  have ha := h.avoids i
  have hr := h.real _ ha
  refine ⟨_, ha, _, ha, fun z hz hxz hyz => ?_⟩
  have miss {s} (hs : s ∈ reals M) (hh : Trip (tubes M) (W \ {zfNat i}) s z) :
      zfNat i ∈ s ↔ zfNat i ∈ z := by
    have H := (tube_iff.mp ((trip_tubes hr hs hz).mp hh)).2
    exact of_not_not fun he =>
      (ZFSet.mem_sdiff.mp (H (delta_bit.mpr he))).2 (ZFSet.mem_singleton.mpr rfl)
  exact (delta_bit.mp hi) ((miss hx hxz).trans (miss hy hyz).symm)

theorem nondiscrete_tubes (h : DiagonalBase M U) {a} (ha : a ∈ U) :
    ∃ x ∈ reals M, Trip (tubes M) a ∅ x ∧ x ≠ ∅ := by
  obtain ⟨i, hi⟩ := (h.infinite _ ha).nonempty
  have hr : ({zfNat i} : ZFSet.{0}) ∈ reals M := single_real (zfNat_mem_omega i)
  have ht := tube_one ∅ (a := a) hi
  rw [zero_add] at ht
  exact ⟨_, hr, (trip_tubes (h.real _ ha) zero_real hr).mpr ht,
    fun he => (ZFSet.eq_empty _).mp he _ (ZFSet.mem_singleton.mpr rfl)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0555

end
end _Consolidated_008

-- Source: TbeOp0555/Closure.lean
section _Consolidated_009

/-!
# One-coordinate changes at closure points

At each point of the closure of an internal open set, almost every one-point
change stays in this closure. Otherwise diagonalization gives a basic
neighborhood avoiding the open set, by removing the first change.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555

open Forcing

local notation "W" => FilterModel.natDomain

open FilterModel

variable {M : Set ZFSet.{0}} [TransitiveModel M] {U O x y i : ZFSet.{0}}

/-- Closure at a point for the internal power set topology. -/
def Near (M : Set ZFSet.{0}) [TransitiveModel M] (U O x : ZFSet.{0}) : Prop :=
  ∀ a ∈ U, ∃ y ∈ reals M, Tube a x y ∧ y ∈ O

theorem close_iff (h : DiagonalBase M U) (hx : x ∈ reals M) :
    CloseData (reals M) U (tubes M) O x ↔ Near M U O x := by
  refine forall_congr' fun a => forall_congr' fun ha => exists_congr fun y =>
    and_congr_right fun hy => and_congr (trip_tubes (h.real _ ha) hx hy) Iff.rfl

theorem near_def (h : DiagonalBase M U) (ho : O ∈ M) (x : ℕ) :
    Delta0Pred M (fun ρ => Near M U O (ρ x)) := by
  have t := TransitiveModel.trans (M := M)
  exact Delta0Pred.ball_const t h.mem (Delta0Pred.bex_const t reals_mem
    ((tube_def M 1 (x+2) 0).and (Delta0Pred.mem_const ho 0)))

/-- Toggle exactly one coordinate. -/
def Step (x i y : ZFSet.{0}) : Prop :=
  ∀ j ∈ W, (j ∈ x ↔ j ∈ y) ↔ j ≠ i

theorem step_def (M : Set ZFSet.{0}) [TransitiveModel M] (x i y : ℕ) :
    Delta0Pred M (fun ρ => Step (ρ x) (ρ i) (ρ y)) := by
  have e := TransitiveModel.nonempty (M := M)
  exact Delta0Pred.ball_const TransitiveModel.trans TransitiveModel.omega_mem
    (((Delta0Pred.mem e 0 (x+1)).iff (Delta0Pred.mem e 0 (y+1))).iff
      (Delta0Pred.eq e 0 (i+1)).not)

theorem step_iff (hx : x ∈ reals M) (hi : i ∈ W) (hy : y ∈ reals M) :
    Step x i y ↔ y = add x {i} := by
  constructor
  · intro h
    apply eq_of_bits hy (add_real hx (single_real hi))
    intro j hj
    rw [bit, ZFSet.mem_singleton]
    specialize h j hj
    tauto
  · rintro rfl j _
    rw [bit, ZFSet.mem_singleton]
    tauto

/-- One-point changes which remain in the closure. -/
def hitsClosure (M : Set ZFSet.{0}) [TransitiveModel M] (U O x : ZFSet.{0}) :=
  ZFSet.sep (fun i => ∀ y ∈ reals M, Step x i y → Near M U O y) W

theorem hits_definable (h : DiagonalBase M U) (ho : O ∈ M) (hx : x ∈ reals M) :
    hitsClosure M U O x ∈ reals M := by
  have t := TransitiveModel.trans (M := M)
  apply real_iff.mpr
  refine ⟨?_, ZFSet.sep_subset⟩
  unfold hitsClosure
  apply TransitiveModel.sep_mem_of_definable _ TransitiveModel.omega_mem
  exact ((Delta0Pred.ball_const t reals_mem
    ((step_def M 1 2 0).imp (near_def h ho 0))).spec (real_iff.mp hx).1).toDefinable

theorem step_member (hx : x ∈ reals M) (hi : i ∈ W) :
    i ∈ hitsClosure M U O x ↔ Near M U O (add x {i}) := by
  rw [hitsClosure, ZFSet.mem_sep]
  exact ⟨fun h => h.2 _ (add_real hx (single_real hi))
    ((step_iff hx hi (add_real hx (single_real hi))).mpr rfl),
    fun h => ⟨hi, fun _ hy he => ((step_iff hx hi hy).mp he).symm ▸ h⟩⟩

/-- If a change leaves the closure, a certifies its failure. -/
def Avoid (M : Set ZFSet.{0}) [TransitiveModel M] (U O x i a : ZFSet.{0}) : Prop :=
  ∀ y ∈ reals M, Step x i y →
    Near M U O y ∨ ∀ z ∈ reals M, Tube a y z → z ∉ O

theorem avoid_def (h : DiagonalBase M U) (ho : O ∈ M) (hx : x ∈ reals M) :
    Definable3 M (fun i _ A => A ∈ U ∧ Avoid M U O x i A) := by
  have t := TransitiveModel.trans (M := M)
  exact ((Delta0Pred.mem_const h.mem 2).and
    ((Delta0Pred.ball_const t reals_mem ((step_def M 1 2 0).imp
      ((near_def h ho 0).or (Delta0Pred.ball_const t reals_mem
        ((tube_def M 5 1 0).imp (Delta0Pred.mem_const ho 0).not))))).spec
          (real_iff.mp hx).1)).toDefinable

theorem avoid_exists (h : DiagonalBase M U) (hx : x ∈ reals M) (hi : i ∈ W) :
    ∃ a ∈ U, Avoid M U O x i a := by
  by_cases hn : Near M U O (add x {i})
  · refine ⟨_, h.full, fun y hy hstep => Or.inl ?_⟩
    rwa [(step_iff hx hi hy).mp hstep]
  unfold Near at hn
  push Not at hn
  obtain ⟨a, ha, hh⟩ := hn
  refine ⟨_, ha, fun y hy hstep => Or.inr ?_⟩
  rwa [(step_iff hx hi hy).mp hstep]

/-- The one-step lemma, proved with witnesses chosen in the model. -/
theorem hits_large (h : DiagonalBase M U) (ho : O ∈ M) (hx : x ∈ reals M)
    (hop : OpenData (reals M) U (tubes M) O) (hc : Near M U O x) :
    hitsClosure M U O x ∈ U := by
  classical
  rcases h.decide _ (hits_definable h ho hx) with he | hb
  · exact he
  have hno : x ∉ O := by
    intro hxo
    obtain ⟨a, ha, ht⟩ := hop x hx hxo
    obtain ⟨n, hn⟩ := (h.infinite _ (h.inter _ ha _ hb)).nonempty
    have hi := zfNat_mem_omega.{0} n
    have hr := add_real hx (single_real hi)
    have hin := ht _ hr ((trip_tubes (h.real _ ha) hx hr).mpr
      (tube_one x (ZFSet.mem_inter.mp hn).1))
    apply (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp hn).2).2
    exact (step_member hx hi).mpr fun a _ => ⟨_, hr, tube_self a _, hin⟩
  obtain ⟨D, hd, H⟩ := h.choose (P := Avoid M U O x) (avoid_def h ho hx)
    (fun _ hi => avoid_exists h hx hi)
  obtain ⟨y, hy, ht, hyo⟩ := hc _ (h.inter _ hd _ hb)
  obtain ⟨hf, hs⟩ := tube_iff.mp ht
  have hne : delta x y ≠ ∅ := fun he => hno ((delta_empty hx hy he).symm ▸ hyo)
  obtain ⟨n, hn, hmin⟩ := Set.exists_min_image (delta x y) id hf
    (Set.ne_empty_iff_nonempty.mp hne)
  have hi := zfNat_mem_omega.{0} n
  have hr := add_real hx (single_real hi)
  obtain ⟨hnD, hnb⟩ := ZFSet.mem_inter.mp (hs hn)
  obtain ⟨a, _, ha, hall⟩ := H _ hnD
  rcases ha _ hr ((step_iff hx hi hr).mpr rfl) with hh | hh
  · exact ((ZFSet.mem_sdiff.mp hnb).2 ((step_member hx hi).mpr hh)).elim
  exfalso
  refine hh _ hy (tube_iff.mpr ?_) hyo
  rw [delta_step hn]
  refine ⟨hf.sdiff, fun j hj => ?_⟩
  exact hall _ (ZFSet.mem_inter.mp (hs hj.1)).1
    (zfNat_mem_iff.mpr (lt_of_le_of_ne (hmin _ hj.1) (Ne.symm hj.2)))

end TopologyByExample.OpenProblems.Solutions.TbeOp0555

end
end _Consolidated_009

-- Source: TbeOp0555/Model.lean
section _Consolidated_010

/-!
# A countable transitive model containing the group

Diagonalize over the finitely many possible changes up to each coordinate.
The closure of every internal open set is then open. The forcing is applied
over a model of CH so that the internal power set has cardinality ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555

open Forcing

local notation "W" => FilterModel.natDomain

open FilterModel

variable {M : Set ZFSet.{0}} [TransitiveModel M] {U O x y i : ZFSet.{0}}

/-- Changes confined to coordinates through i. -/
def Initial (x i y : ZFSet.{0}) : Prop :=
  ∀ j ∈ W, ¬(j ∈ x ↔ j ∈ y) → j ∈ i ∨ j = i

theorem initial_iff {n : ℕ} : Initial x (zfNat n) y ↔ delta x y ⊆ Iic n := by
  constructor
  · intro h j hj
    rcases h _ (zfNat_mem_omega j) (delta_bit.mp hj) with he | he
    · exact le_of_lt (zfNat_mem_iff.mp he)
    exact le_of_eq (zfNat_injective he)
  intro h j hj hh
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hj
  rcases lt_or_eq_of_le (show k ≤ n from h (delta_bit.mpr hh)) with hl | rfl
  · exact Or.inl (zfNat_mem_iff.mpr hl)
  exact Or.inr rfl

theorem initial_finite (M : Set ZFSet.{0}) [TransitiveModel M] (x : ZFSet.{0}) (n : ℕ) :
    {y | y ∈ reals M ∧ Initial x (zfNat n) y}.Finite := by
  refine Set.Finite.of_injOn (f := delta x) (fun _ h => initial_iff.mp h.2) ?_
    (finite_Iic n).powerset
  intro y hy z hz he
  apply eq_of_bits hy.1 hz.1
  intro j hj
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  have hh := Set.ext_iff.mp he j
  simp only [delta_bit] at hh
  tauto

/-- Intersect finitely many large sets, without requiring the indexing type
to be small. -/
theorem DiagonalBase.finite {α : Type*} (h : DiagonalBase M U) {s : Set α} (hs : s.Finite)
    {P : α → ZFSet.{0} → Prop} (hp : ∀ x ∈ s, ∃ a ∈ U, ∀ j ∈ a, P x j) :
    ∃ a ∈ U, ∀ x ∈ s, ∀ j ∈ a, P x j := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨_, h.full, by simp⟩
  | @insert x s _ _ ih =>
    obtain ⟨a, ha, hx⟩ := hp x (mem_insert _ _)
    obtain ⟨b, hb, h'⟩ := ih fun y hy => hp y (mem_insert_of_mem _ hy)
    refine ⟨_, h.inter _ ha _ hb, fun y hy j hj => ?_⟩
    rcases hy with rfl | hy
    · exact hx _ (ZFSet.mem_inter.mp hj).1
    exact h' _ hy _ (ZFSet.mem_inter.mp hj).2

/-- The simultaneous good changes from the initial segment. -/
def Request (M : Set ZFSet.{0}) [TransitiveModel M] (U O x i a : ZFSet.{0}) : Prop :=
  ∀ y ∈ reals M, Initial x i y → Near M U O y →
    ∀ j ∈ a, ∀ z ∈ reals M, Step y j z → Near M U O z

theorem request_def (h : DiagonalBase M U) (ho : O ∈ M) (hx : x ∈ reals M) :
    Definable3 M (fun i _ a => a ∈ U ∧ Request M U O x i a) := by
  have t := TransitiveModel.trans (M := M)
  have e := TransitiveModel.nonempty (M := M)
  have hi : Delta0Pred M (fun ρ => Initial (ρ 1) (ρ 2) (ρ 0)) :=
    Delta0Pred.ball_const t TransitiveModel.omega_mem
      (((Delta0Pred.mem e 0 2).iff (Delta0Pred.mem e 0 1)).not.imp
        ((Delta0Pred.mem e 0 3).or (Delta0Pred.eq e 0 3)))
  exact ((Delta0Pred.mem_const h.mem 2).and
    ((Delta0Pred.ball_const t reals_mem (hi.imp ((near_def h ho 0).imp
      (Delta0Pred.ball t 4 (Delta0Pred.ball_const t reals_mem
        ((step_def M 2 1 0).imp (near_def h ho 0))))))).spec (real_iff.mp hx).1)).toDefinable

theorem request_exists (h : DiagonalBase M U) (ho : O ∈ M)
    (hop : OpenData (reals M) U (tubes M) O) (x : ZFSet.{0}) (hi : i ∈ W) :
    ∃ a ∈ U, Request M U O x i a := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
  let P (y j : ZFSet.{0}) := Near M U O y → ∀ z ∈ reals M, Step y j z → Near M U O z
  obtain ⟨a, ha, hh⟩ := h.finite (P := P) (initial_finite M x n) (by
    intro y hy
    by_cases hc : Near M U O y
    · exact ⟨_, hits_large h ho hy.1 hop hc, fun _ hj _ => (ZFSet.mem_sep.mp hj).2⟩
    exact ⟨_, h.full, fun _ _ he => (hc he).elim⟩)
  exact ⟨_, ha, fun y hy hs hc j hj => hh y ⟨hy, hs⟩ j hj hc⟩

theorem delta_swap (x y : ZFSet.{0}) : delta x y = delta y x := by
  ext n
  simp only [delta_bit]
  tauto

theorem toggle_twice (x i : ZFSet.{0}) : add (add x {i}) {i} = x := by
  rw [add_assoc, add_eq_zero.mpr rfl, add_zero]

theorem open_closure (h : DiagonalBase M U) (ho : O ∈ M)
    (hop : OpenData (reals M) U (tubes M) O) (hx : x ∈ reals M) (hc : Near M U O x) :
    ∃ a ∈ U, ∀ y ∈ reals M, Tube a x y → Near M U O y := by
  obtain ⟨D, hd, H⟩ := h.choose (P := Request M U O x) (request_def h ho hx)
    (fun _ hi => request_exists h ho hop x hi)
  let a := D ∩ hitsClosure M U O x
  have ha : a ∈ U := h.inter _ hd _ (hits_large h ho hx hop hc)
  refine ⟨_, ha, fun y hy ht => ?_⟩
  obtain ⟨hf, hs⟩ := tube_iff.mp ht
  obtain ⟨n, hn⟩ := hf.bddAbove
  clear ht hf
  induction n generalizing y with
  | zero =>
    by_cases he : delta x y = ∅
    · rwa [← delta_empty hx hy he]
    obtain ⟨j, hj⟩ := Set.ne_empty_iff_nonempty.mp he
    have hj0 := Nat.eq_zero_of_le_zero (hn hj)
    subst j
    have hh := (step_member hx (zfNat_mem_omega 0)).mp (ZFSet.mem_inter.mp (hs hj)).2
    have he' : delta (add x {zfNat 0}) y = ∅ := by
      rw [delta_step hj]
      exact eq_empty_of_forall_notMem fun k hk => hk.2 (Nat.eq_zero_of_le_zero (hn hk.1))
    rwa [← delta_empty (add_real hx (single_real (zfNat_mem_omega 0))) hy he']
  | succ n ih =>
    by_cases hj : n+1 ∈ delta x y
    case neg =>
      exact ih _ hy hs fun j h' => Nat.le_of_lt_succ
        (lt_of_le_of_ne (hn h') fun he => hj (by rw [he] at h'; exact h'))
    have hi := zfNat_mem_omega.{0} (n+1)
    let z := add y {zfNat (n+1)}
    have hz : z ∈ reals M := add_real hy (single_real hi)
    have he : delta x z = delta x y \ {n+1} := by
      rw [delta_swap x z, delta_swap x y]
      exact delta_step (by rwa [delta_swap])
    have hs' : delta x z ⊆ decode a := he ▸ sdiff_subset.trans hs
    have hb : n ∈ upperBounds (delta x z) := by
      rw [he]
      exact fun _ h' => Nat.le_of_lt_succ (lt_of_le_of_ne (hn h'.1) h'.2)
    have hz' := ih _ hz hs' hb
    obtain ⟨hjd, hjg⟩ := ZFSet.mem_inter.mp (hs hj)
    have hzy : y = add z {zfNat (n+1)} := (toggle_twice y _).symm
    by_cases he' : delta x z = ∅
    · rw [hzy, ← delta_empty hx hz he']
      exact (step_member hx hi).mp hjg
    obtain ⟨k, hk, hmax⟩ := Set.exists_max_image (delta x z) id
      ((finite_Iic n).subset hb) (Set.ne_empty_iff_nonempty.mp he')
    obtain ⟨b, _, hreq, hall⟩ := H _ (ZFSet.mem_inter.mp (hs' hk)).1
    exact hreq _ hz (initial_iff.mpr (fun _ h' => hmax _ h')) hz' _
      (hall _ hjd (zfNat_mem_iff.mpr (Nat.lt_succ_of_le (hb hk)))) _ hy
      ((step_iff hz hi hy).mpr hzy)

theorem space_tubes (h : DiagonalBase M U) : SpaceData M (reals M) ∅ U (tubes M) := by
  refine ⟨fun _ hx _ hy => separate_tubes h hx hy, fun _ ha => nondiscrete_tubes h ha, ?_⟩
  intro O ho hop x hx hc
  obtain ⟨a, ha, hh⟩ := open_closure h ho hop hx ((close_iff h hx).mp hc)
  exact ⟨_, ha, fun _ hy ht => (close_iff h hy).mpr (hh _ hy
    ((trip_tubes (h.real _ ha) hx hy).mp ht))⟩

theorem group_of_ch (h : DiagonalBase M U) (hch : CHIn M) : ExistsGroup M :=
  ⟨_, reals_mem, _, TransitiveModel.empty_mem M, _, law_mem, _, h.mem, _, tubes_mem,
    hch, hasInjectionIn_cardSuccIn_powersetIn TransitiveModel.omega_mem,
    group_law, basis_tubes h, continuous_law h, space_tubes h⟩

/-- The generic extension of a model of CH has the required group. -/
theorem group_model : ∃ N : CTM.{0}, ExistsGroup N.carrier := by
  obtain ⟨M, hch⟩ := exists_ctm_CH.{0}
  obtain ⟨G, h, _⟩ := exists_generic M (poset M.carrier) (poset M.carrier).one_mem_P
  exact ⟨_, group_of_ch (generic_diagonal M h) (countablyClosed_preserves_chIn M _
    ((isCountablyClosedIn_iff_isSigmaClosed _).mpr sigmaClosed) h hch)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0555

end
end _Consolidated_010
