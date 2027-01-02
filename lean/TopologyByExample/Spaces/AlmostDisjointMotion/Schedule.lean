/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlmostDisjointMotion.System
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Algebra.Group.Action.Pointwise.Set.Basic
public import Mathlib.GroupTheory.GroupAction.Defs
import Mathlib.Tactic

/-!
# Finite groups with motions on a schedule

For each real number we fix an infinite set of stages, almost disjoint from the sets of the others,
and a sequence of two colours. Any finitely many of the colour sequences are independent. A plan
enumerates the pairs of points of a countable set and lists, for each pair, a motion exchanging the
pair that lies deep in the kernels of the retractions and fixes the points used before. At each
stage one commuting involution may also be allowed.

The approximation argument adapts the corresponding proofs from `MotionSystem`, `MotionExtend` and
`MotionSpace`, written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver. Reorganised as a library module by Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace
open scoped Pointwise

namespace TopologyByExample.AlmostDisjointMotion

noncomputable section

namespace Schedules

/-- The names of the schedules: sets of natural numbers. -/
abbrev Label := Set ℕ

/-- The part of a label below `n`. -/
def bits (r : Label) (n : ℕ) : Finset ℕ := by
  classical
  exact (Finset.range n).filter (· ∈ r)

theorem bits_ne {r s : Label} (hne : r ≠ s) : ∀ᶠ n in atTop, bits r n ≠ bits s n := by
  classical
  obtain ⟨m, hm⟩ := not_forall.mp (mt Set.ext hne)
  filter_upwards [eventually_gt_atTop m] with n hn e
  apply hm
  simpa [bits, hn] using (show m ∈ bits r n ↔ m ∈ bits s n by rw [e])

theorem paths : ∃ B : Label → Set ℕ, (∀ r, (B r).Infinite) ∧
    ∀ r s, r ≠ s → (B r ∩ B s).Finite := by
  obtain ⟨e, he⟩ := Countable.exists_injective_nat (ℕ × Finset ℕ)
  let f (r : Label) (n : ℕ) := e (n, bits r n)
  refine ⟨fun r ↦ range (f r), fun r ↦ infinite_range_of_injective ?_, fun r s hrs ↦ ?_⟩
  · intro m n hmn
    exact congrArg Prod.fst (he hmn)
  · obtain ⟨N, hN⟩ := eventually_atTop.1 (bits_ne hrs)
    refine ((finite_lt_nat N).image (f r)).subset ?_
    rintro _ ⟨⟨m, rfl⟩, ⟨n, hn⟩⟩
    have h := he hn
    obtain rfl : n = m := congrArg Prod.fst h
    exact ⟨n, lt_of_not_ge (fun hle ↦ hN _ hle (congrArg Prod.snd h).symm), rfl⟩

variable {X : Type}

/-- An enumeration of the pairs of points, with a sequence of two colours for every label, such that
any finitely many of the colour sequences are independent. -/
structure Table (X : Type) where
  /-- The pair of points treated at a stage. -/
  pair : ℕ → X × X
  /-- The colour of a stage for a label. -/
  color : Label → ℕ → Bool
  more : ∀ (P : Set Label) (_ : P.Finite) (c : Label → Bool) (a b : X) (N : ℕ),
    ∃ n ≥ N, pair n = (a, b) ∧ ∀ r ∈ P, color r n = c r

theorem table [Countable X] [Nonempty X] : Nonempty (Table X) := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat (X × X × ℕ × Finset (Finset ℕ))
  let f (n : ℕ) := e (Nat.unpair n).1
  refine ⟨fun n ↦ ((f n).1, (f n).2.1), fun r n ↦ decide (bits r (f n).2.2.1 ∈ (f n).2.2.2),
    fun P hP c a b N ↦ ?_⟩
  obtain ⟨m, hm⟩ := (hP.eventually_all.2 fun r _ ↦ hP.eventually_all.2 fun s _ ↦
    show ∀ᶠ m in atTop, r ≠ s → bits r m ≠ bits s m from by
      by_cases hrs : r = s
      · exact Eventually.of_forall fun _ h ↦ absurd hrs h
      · exact (bits_ne hrs).mono fun _ h _ ↦ h).exists
  have hF : ((fun r ↦ bits r m) '' {r ∈ P | c r = true}).Finite :=
    (hP.inter_of_left {r | c r = true}).image _
  obtain ⟨i, hi⟩ := he (a, b, m, hF.toFinset)
  have hfi : f (Nat.pair i N) = (a, b, m, hF.toFinset) := by simp [f, hi]
  refine ⟨Nat.pair i N, Nat.right_le_pair _ _, ?_, ?_⟩
  · rw [hfi]
  · intro r hr
    rw [hfi, Bool.eq_iff_iff, decide_eq_true_iff, hF.mem_toFinset]
    constructor
    · rintro ⟨s, ⟨hs, hc⟩, hs'⟩
      rwa [show r = s from by_contra fun hn ↦ hm r hr s hs hn hs'.symm]
    · exact fun hc ↦ ⟨r, ⟨hr, hc⟩, rfl⟩

variable {G : Type} [Group G] [MulAction G X]

/-- The prescribed stabilisers need only be realised inside the kernel of the first
retraction. This allows the first finite group to act freely. -/
structure Relative (G X : Type) [Group G] [MulAction G X] where
  /-- The finite subgroups. -/
  lev : ℕ → Subgroup G
  /-- The retractions onto the finite subgroups. -/
  ret : ℕ → G →* G
  mono : Monotone lev
  fin : ∀ n, (lev n : Set G).Finite
  exh : ∀ g, ∃ n, g ∈ lev n
  ret_mem : ∀ n g, ret n g ∈ lev n
  ret_eq : ∀ n, ∀ g ∈ lev n, ret n g = g
  ret_ret : ∀ m n, m ≤ n → ∀ g, ret m (ret n g) = ret m g
  rich : ∀ n, ∀ H ≤ lev n, H ≤ (ret 0).ker →
    ∀ E : Set X, E.Finite → ∃ y ∉ E, ∀ g ∈ lev n, g • y = y ↔ g ∈ H
  swap : ∀ E : Set X, E.Finite → ∀ a ∉ E, ∀ b ∉ E, ∀ n,
    ∃ t, ret n t = 1 ∧ (∀ x ∈ E, t • x = x) ∧ t • a = b

theorem Relative.countable (Φ : Relative G X) : Countable G := by
  have h : (⋃ n, (Φ.lev n : Set G)) = Set.univ := eq_univ_of_forall fun g ↦ mem_iUnion.2 (Φ.exh g)
  exact countable_univ_iff.1 (h ▸ countable_iUnion fun n ↦ (Φ.fin n).countable)

/-- An invariant family of infinite sets with finite intersections, for which motions fix all points
of a small set and move any point outside it to any other. -/
structure Family (Φ : Relative G X) (𝒟 : Set (Set X)) : Prop where
  inv : ∀ g : G, ∀ D ∈ 𝒟, g • D ∈ 𝒟
  inf : ∀ D ∈ 𝒟, D.Infinite
  ad : ∀ D ∈ 𝒟, ∀ D' ∈ 𝒟, D ≠ D' → (D ∩ D').Finite
  move : ∀ C, Small 𝒟 C → ∀ a ∉ C, ∀ b ∉ C, ∀ n,
    ∃ t, Φ.ret n t = 1 ∧ (∀ x ∈ C, t • x = x) ∧ t • a = b
  co : ∀ C, Small 𝒟 C → ∃ a ∉ C, ∃ b ∉ C, a ≠ b

variable {Φ : Relative G X}

/-- A table together with a motion for the pair of each stage, and finite sets of points, one
for each stage, which realise all stabilisers that are possible at that stage. -/
structure Plan (Φ : Relative G X) extends Table X where
  /-- The levels of the stages. -/
  L : ℕ → ℕ
  strict : StrictMono L
  /-- The finite set of points of a stage. -/
  Y : ℕ → Set X
  fin : ∀ n, (Y n).Finite
  rich : ∀ n, ∀ H ≤ Φ.lev (L n), H ≤ (Φ.ret 0).ker → ∃ y ∈ Y n,
     ∀ g ∈ Φ.lev (L n), g • y = y ↔ g ∈ H
  sep : ∀ m n, m < n → ∀ g ∈ Φ.lev (L n), ∀ y ∈ Y m, g • y ∉ Y n
  /-- The motion of a stage. -/
  t : ℕ → G
  lev : ∀ n, t n ∈ Φ.lev (L (n + 1))
  ker : ∀ n, Φ.ret (L n) (t n) = 1
  send : ∀ n, t n • (pair n).1 = (pair n).2
  points : ∀ x : X, ∀ᶠ n in atTop, x ≠ (pair n).1 → x ≠ (pair n).2 → t n • x = x
  act : ∀ m n, m ≤ n → ∀ g ∈ Φ.lev (L n), ∀ y ∈ Y m, g • y ≠ (pair n).1 →
    g • y ≠ (pair n).2 → t n • g • y = g • y
  /-- The elements whose retraction is allowed to change in a prescribed way at a stage. -/
  band : ℕ → Subgroup G
  equal : ∀ n g, Φ.ret (L (n + 1)) g = Φ.ret (L n) g → g ∈ band n

/-- The elements of the band of a stage have the same retraction before and after the stage. -/
def Narrow (P : Plan Φ) : Prop :=
  ∀ n g, g ∈ P.band n → Φ.ret (P.L (n + 1)) g = Φ.ret (P.L n) g

theorem representatives (Φ : Relative G X) (l : ℕ) {F : Set X} (hF : F.Finite) :
    ∃ Y : Set X, Y.Finite ∧ Disjoint F Y ∧ ∀ H ≤ Φ.lev l, H ≤ (Φ.ret 0).ker → ∃ y ∈ Y,
      ∀ g ∈ Φ.lev l, g • y = y ↔ g ∈ H := by
  let S := {H : Subgroup G | H ≤ Φ.lev l ∧ H ≤ (Φ.ret 0).ker}
  have hS : S.Finite := Set.Finite.of_injOn (f := fun H : Subgroup G ↦ (H : Set G))
    (fun _ h ↦ h.1) SetLike.coe_injective.injOn (Φ.fin l).powerset
  obtain ⟨x, -⟩ := Φ.rich 0 ⊥ bot_le bot_le ∅ finite_empty
  have : Nonempty X := ⟨x⟩
  choose! p hp hp' using fun H (h : H ∈ S) ↦ Φ.rich l H h.1 h.2 F hF
  refine ⟨p '' S, hS.image p, disjoint_left.2 ?_, fun H h k ↦
    ⟨p H, ⟨H, ⟨h, k⟩, rfl⟩, hp' H ⟨h, k⟩⟩⟩
  rintro _ h ⟨H, hH, rfl⟩
  exact hp H hH h

/-- Allow the higher retraction to differ by one prescribed commuting involution. -/
def band (Φ : Relative G X) (l m : ℕ) (s : G) (hs : s * s = 1)
    (hc : ∀ g ∈ Φ.lev l, Commute s g) : Subgroup G where
  carrier := {g | Φ.ret m g = Φ.ret l g ∨ Φ.ret m g = Φ.ret l g * s}
  one_mem' := .inl (by rw [map_one, map_one])
  mul_mem' {g k} hg hk := by
    simp only [mem_ofPred_eq, map_mul]
    have h := (hc _ (Φ.ret_mem l k)).eq
    rcases hg with hg | hg <;> rcases hk with hk | hk <;> rw [hg, hk]
    · exact .inl rfl
    · exact .inr (mul_assoc _ _ _).symm
    · right; rw [mul_assoc, h, mul_assoc]
    · left; rw [← mul_assoc, mul_assoc _ s, h, ← mul_assoc, mul_assoc, hs, mul_one]
  inv_mem' {g} hg := by
    simp only [mem_ofPred_eq, map_inv]
    rcases hg with hg | hg
    · exact .inl (congrArg Inv.inv hg)
    · right
      rw [hg, mul_inv_rev, inv_eq_of_mul_eq_one_right hs]
      exact (hc _ (inv_mem (Φ.ret_mem l g))).eq

/-- Commuting involutions, one for each stage, by which the retractions of the elements of the band
may change. -/
structure Shifts (P : Plan Φ) (s : ℕ → G) : Prop where
  lev : ∀ n, s n ∈ Φ.lev (P.L (n + 1))
  ker : ∀ n, Φ.ret (P.L n) (s n) = 1
  sq : ∀ n, s n * s n = 1
  comm : ∀ n, ∀ g ∈ Φ.lev (P.L n), Commute (s n) g
  points : ∀ x : X, ∀ᶠ n in atTop, s n • x = x
  act : ∀ m n, m ≤ n → ∀ g ∈ Φ.lev (P.L n), ∀ y ∈ P.Y m, s n • g • y = g • y
  step : ∀ n g, g ∈ P.band n ↔ Φ.ret (P.L (n + 1)) g = Φ.ret (P.L n) g ∨
    Φ.ret (P.L (n + 1)) g = Φ.ret (P.L n) g * s n

theorem planWith [Countable X] (Φ : Relative G X) (Q : G → Prop)
    (hext : ∀ n (E : Set X), E.Finite → ∃ s : G, Φ.ret n s = 1 ∧ Q s ∧ s * s = 1 ∧
      (∀ g ∈ Φ.lev n, Commute s g) ∧ ∀ x ∈ E, s • x = x) :
    ∃ (P : Plan Φ) (s : ℕ → G), Shifts P s ∧ ∀ n, Q (s n) := by
  classical
  obtain ⟨x, -⟩ := Φ.rich 0 ⊥ bot_le bot_le ∅ finite_empty
  have : Nonempty X := ⟨x⟩
  obtain ⟨T⟩ := table (X := X)
  obtain ⟨e, he⟩ := exists_surjective_nat X
  let I := ℕ × {F : Set X // F.Finite}
  have step (n : ℕ) (i : I) : ∃ (Z : Set X) (w s : G) (l : ℕ),
      Z.Finite ∧ Disjoint ((Φ.lev i.1 : Set G) • i.2.val) Z ∧
      (∀ H ≤ Φ.lev i.1, H ≤ (Φ.ret 0).ker →
        ∃ y ∈ Z, ∀ g ∈ Φ.lev i.1, g • y = y ↔ g ∈ H) ∧
      i.1 < l ∧ w ∈ Φ.lev l ∧ Φ.ret i.1 w = 1 ∧ w • (T.pair n).1 = (T.pair n).2 ∧
      (∀ y ∈ (Φ.lev i.1 : Set G) • (i.2.val ∪ Z) ∪ e '' Iic n,
        y ≠ (T.pair n).1 → y ≠ (T.pair n).2 → w • y = y) ∧
      s ∈ Φ.lev l ∧ Φ.ret i.1 s = 1 ∧ Q s ∧ s * s = 1 ∧ (∀ g ∈ Φ.lev i.1, Commute s g) ∧
      ∀ y ∈ (Φ.lev i.1 : Set G) • (i.2.val ∪ Z) ∪ e '' Iic n, s • y = y := by
    obtain ⟨Z, hZ, hd, hr⟩ := representatives Φ i.1 ((Φ.fin i.1).smul i.2.property)
    have hF := ((Φ.fin i.1).smul (i.2.property.union hZ)).union ((finite_Iic n).image e)
    obtain ⟨w, hw, hf, hs⟩ := Φ.swap _ (hF.sdiff (t := {(T.pair n).1, (T.pair n).2}))
      (T.pair n).1 (fun h ↦ h.2 (.inl rfl)) (T.pair n).2 (fun h ↦ h.2 (.inr rfl)) i.1
    obtain ⟨m, hm⟩ := Φ.exh w
    obtain ⟨s, h⟩ := hext i.1 _ hF
    obtain ⟨k, hk⟩ := Φ.exh s
    exact ⟨Z, w, s, max (i.1 + 1) (max m k), hZ, hd, hr, lt_of_lt_of_le (Nat.lt_succ_self _)
      (le_max_left _ _), Φ.mono ((le_max_left _ _).trans (le_max_right _ _)) hm, hw, hs,
      fun y hy h₁ h₂ ↦ hf y ⟨hy, fun h ↦ h.elim h₁ h₂⟩,
      Φ.mono ((le_max_right _ _).trans (le_max_right _ _)) hk, h⟩
  choose Z w s l h using step
  let f (n : ℕ) : I := Nat.rec (motive := fun _ ↦ I) (0, ⟨∅, finite_empty⟩)
    (fun j i ↦ (l j i, ⟨i.2.val ∪ Z j i, i.2.property.union (h j i).1⟩)) n
  have hf : Monotone fun n ↦ (f n).2.val :=
    monotone_nat_of_le_succ fun _ ↦ subset_union_left
  have hprev {m n} (hmn : m < n) : Z m (f m) ⊆ (f n).2.val :=
    Subset.trans (show Z m (f m) ⊆ (f (m + 1)).2.val from subset_union_right) (hf hmn)
  have hstep (n : ℕ) := (h n (f n)).2.2.2.2.2.2.2.2
  refine ⟨⟨T, fun n ↦ (f n).1, strictMono_nat_of_lt_succ (fun n ↦ (h n (f n)).2.2.2.1),
    fun n ↦ Z n (f n), fun n ↦ (h n (f n)).1, fun n ↦ (h n (f n)).2.2.1, ?_,
    fun n ↦ w n (f n), fun n ↦ (h n (f n)).2.2.2.2.1, fun n ↦ (h n (f n)).2.2.2.2.2.1,
    fun n ↦ (h n (f n)).2.2.2.2.2.2.1, ?_, ?_,
    fun n ↦ band Φ (f n).1 (f (n + 1)).1 (s n (f n)) (hstep n).2.2.2.1
      (hstep n).2.2.2.2.1, fun _ _ h ↦ .inl h⟩,
    fun n ↦ s n (f n), ⟨fun n ↦ (hstep n).1, fun n ↦ (hstep n).2.1,
      fun n ↦ (hstep n).2.2.2.1, fun n ↦ (hstep n).2.2.2.2.1, ?_, ?_, fun _ _ ↦ Iff.rfl⟩,
    fun n ↦ (hstep n).2.2.1⟩
  · intro m n hmn g hg y hy
    exact disjoint_left.1 (h n (f n)).2.1 (smul_mem_smul hg (hprev hmn hy))
  · intro y
    obtain ⟨k, rfl⟩ := he y
    filter_upwards [eventually_ge_atTop k] with n hn
    exact (h n (f n)).2.2.2.2.2.2.2.1 _ (.inr ⟨k, hn, rfl⟩)
  · intro m n hmn g hg y hy
    exact (h n (f n)).2.2.2.2.2.2.2.1 _
      (.inl (smul_mem_smul hg (hprev (Nat.lt_succ_of_le hmn) hy)))
  · intro y
    obtain ⟨k, rfl⟩ := he y
    filter_upwards [eventually_ge_atTop k] with n hn
    exact (hstep n).2.2.2.2.2 _ (.inr ⟨k, hn, rfl⟩)
  · intro m n hmn g hg y hy
    exact (hstep n).2.2.2.2.2 _ (.inl (smul_mem_smul hg (hprev (Nat.lt_succ_of_le hmn) hy)))

theorem plan [Countable X] (Φ : Relative G X) : ∃ P : Plan Φ, Narrow P := by
  obtain ⟨P, s, hs, he⟩ := planWith Φ (· = 1) fun _ _ _ ↦
    ⟨1, map_one _, rfl, one_mul _, fun g _ ↦ Commute.one_left g, fun _ _ ↦ one_smul _ _⟩
  refine ⟨P, fun n g hg ↦ ?_⟩
  simpa [he] using (hs.step n g).1 hg

variable (P : Plan Φ)

theorem Plan.exh (g : G) : ∀ᶠ n in atTop, g ∈ Φ.lev (P.L n) := by
  obtain ⟨m, hm⟩ := Φ.exh g
  exact (eventually_ge_atTop m).mono fun n hn ↦ Φ.mono (hn.trans (P.strict.id_le n)) hm

theorem Plan.avoid {F : Set X} (hF : F.Finite) : ∀ᶠ n in atTop, Disjoint F (P.Y n) := by
  suffices ∀ᶠ n in atTop, ∀ y ∈ F, y ∉ P.Y n from this.mono fun _ ↦ disjoint_left.2
  apply hF.eventually_all.2
  intro y _
  by_cases h : ∃ m, y ∈ P.Y m
  · obtain ⟨m, hm⟩ := h
    filter_upwards [eventually_gt_atTop m] with n hn
    simpa only [one_smul] using P.sep m n hn 1 (one_mem _) y hm
  · exact Eventually.of_forall (not_exists.1 h)

/-- The points belonging to the stages in `B`. -/
def Plan.pool (B : Set ℕ) := ⋃ n ∈ B, P.Y n

theorem Plan.cross {B C : Set ℕ} (h : (B ∩ C).Finite) (g k : G) :
    (g • P.pool B ∩ k • P.pool C).Finite := by
  obtain ⟨N, hN⟩ := eventually_atTop.1 ((P.exh (k⁻¹ * g)).and (P.exh (g⁻¹ * k)))
  refine (((h.union (finite_lt_nat N)).biUnion (fun n _ ↦ (P.fin n).smul_set (a := g))).union
    ((finite_lt_nat N).biUnion (fun n _ ↦ (P.fin n).smul_set (a := k)))).subset ?_
  rintro _ ⟨⟨x, hx, rfl⟩, y, hy, hyx⟩
  change k • y = g • x at hyx
  obtain ⟨m, hm, hx⟩ := mem_iUnion₂.1 hx
  obtain ⟨n, hn, hy⟩ := mem_iUnion₂.1 hy
  rcases lt_or_ge m N with hmN | hmN
  · exact .inl (mem_biUnion (.inr hmN) (smul_mem_smul_set hx))
  rcases lt_or_ge n N with hnN | hnN
  · exact .inr (mem_biUnion hnN (show g • x ∈ k • P.Y n from hyx ▸ smul_mem_smul_set hy))
  rcases lt_trichotomy m n with hmn | rfl | hmn
  · have h1 := P.sep m n hmn _ (hN n hnN).1 x hx
    rw [mul_smul, ← hyx, inv_smul_smul] at h1
    contradiction
  · exact .inl (mem_biUnion (.inl ⟨hm, hn⟩) (smul_mem_smul_set hx))
  · have h1 := P.sep n m hmn _ (hN m hmN).2 y hy
    rw [mul_smul, hyx, inv_smul_smul] at h1
    contradiction

end Schedules

end

end TopologyByExample.AlmostDisjointMotion
