/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import Mathlib.Tactic
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Theorems.CubeRecursion
import TopologyByExample.Spaces.AlmostDisjointMotion.Extend
import all TopologyByExample.Spaces.AlmostDisjointMotion.Rigid
import all TopologyByExample.OpenProblems.Resolved.MotionSpace

/-!
# A strongly locally homogeneous space with a countably infinite, locally finite group

We remove the continuum hypothesis from the construction in `MotionSpace`. For each real we
reserve an infinite subset of the frame, almost disjoint from the translates of the other
reserves. Motions follow schedules independent over the reals. For each real two complementary
schedules suffice to rule out a prescribed permutation, using retractions to finite levels.

The approximation argument and the final application to topology adapt the corresponding
proofs from `MotionSystem`, `MotionExtend` and `MotionSpace`, written by Claude Opus 5.6
(Anthropic's AI model) working under the direction of Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function Filter
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Resolved.Motion

open TopologyByExample.AlmostDisjointMotion

namespace Schedules

noncomputable section

abbrev Label := Set ℕ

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

structure Table (X : Type) where
  pair : ℕ → X × X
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

def relative (Φ : Frame G X) : Relative G X where
  lev := Φ.lev
  ret := Φ.ret
  mono := Φ.mono
  fin := Φ.fin
  exh := Φ.exh
  ret_mem := Φ.ret_mem
  ret_eq := Φ.ret_eq
  ret_ret := Φ.ret_ret
  rich n H h _ := Φ.rich n H h
  swap := Φ.swap

theorem Relative.countable (Φ : Relative G X) : Countable G := by
  have h : (⋃ n, (Φ.lev n : Set G)) = Set.univ := eq_univ_of_forall fun g ↦ mem_iUnion.2 (Φ.exh g)
  exact countable_univ_iff.1 (h ▸ countable_iUnion fun n ↦ (Φ.fin n).countable)

structure Family (Φ : Relative G X) (𝒟 : Set (Set X)) : Prop where
  inv : ∀ g : G, ∀ D ∈ 𝒟, g • D ∈ 𝒟
  inf : ∀ D ∈ 𝒟, D.Infinite
  ad : ∀ D ∈ 𝒟, ∀ D' ∈ 𝒟, D ≠ D' → (D ∩ D').Finite
  move : ∀ C, Small 𝒟 C → ∀ a ∉ C, ∀ b ∉ C, ∀ n,
    ∃ t, Φ.ret n t = 1 ∧ (∀ x ∈ C, t • x = x) ∧ t • a = b
  co : ∀ C, Small 𝒟 C → ∃ a ∉ C, ∃ b ∉ C, a ≠ b

theorem Family.toSystem {Φ : Frame G X} {𝒟 : Set (Set X)} (h : Family (relative Φ) 𝒟) :
    System Φ 𝒟 := ⟨h.inv, h.inf, h.ad, h.move, h.co⟩

variable {Φ : Relative G X}

structure Plan (Φ : Relative G X) extends Table X where
  L : ℕ → ℕ
  strict : StrictMono L
  Y : ℕ → Set X
  fin : ∀ n, (Y n).Finite
  rich : ∀ n, ∀ H ≤ Φ.lev (L n), H ≤ (Φ.ret 0).ker → ∃ y ∈ Y n,
     ∀ g ∈ Φ.lev (L n), g • y = y ↔ g ∈ H
  sep : ∀ m n, m < n → ∀ g ∈ Φ.lev (L n), ∀ y ∈ Y m, g • y ∉ Y n
  t : ℕ → G
  lev : ∀ n, t n ∈ Φ.lev (L (n + 1))
  ker : ∀ n, Φ.ret (L n) (t n) = 1
  send : ∀ n, t n • (pair n).1 = (pair n).2
  points : ∀ x : X, ∀ᶠ n in atTop, x ≠ (pair n).1 → x ≠ (pair n).2 → t n • x = x
  act : ∀ m n, m ≤ n → ∀ g ∈ Φ.lev (L n), ∀ y ∈ Y m, g • y ≠ (pair n).1 →
    g • y ≠ (pair n).2 → t n • g • y = g • y
  band : ℕ → Subgroup G
  equal : ∀ n g, Φ.ret (L (n + 1)) g = Φ.ret (L n) g → g ∈ band n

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

structure Stable (H : Subgroup G) : Prop where
  ker : H ≤ (Φ.ret 0).ker
  ret : ∀ n, ∀ g ∈ H, Φ.ret (P.L n) g ∈ H
  large : ∀ᶠ n in atTop, ∀ y ∈ P.Y n, (∀ g ∈ H, Φ.ret (P.L n) g • y = y) →
    H ≤ MulAction.stabilizer G y

variable {P} {H K : Subgroup G}

theorem Stable.sup (hH : Stable P H) (hK : Stable P K) : Stable P (H ⊔ K) where
  ker := sup_le hH.ker hK.ker
  ret := by
    intro n
    have hh : H ⊔ K ≤ (H ⊔ K).comap (Φ.ret (P.L n)) :=
      sup_le (fun g hg ↦ Subgroup.mem_sup_left (hH.ret n g hg))
        fun g hg ↦ Subgroup.mem_sup_right (hK.ret n g hg)
    exact fun _ h ↦ hh h
  large := by
    filter_upwards [hH.large, hK.large] with n hn hn' y hy h
    exact sup_le (hn y hy fun g hg ↦ h g (Subgroup.mem_sup_left hg))
      (hn' y hy fun g hg ↦ h g (Subgroup.mem_sup_right hg))

variable {B : Set ℕ}

theorem Stable.fresh (hH : Stable P H) (hB : B.Infinite) {F : Set X} (hF : F.Finite) (m : ℕ) :
    ∃ y ∈ P.pool B, y ∉ F ∧ (∀ g ∈ H, g • y = y) ∧
      ∀ g ∈ Φ.lev (P.L m), g • y = y → g ∈ H := by
  obtain ⟨N, hN⟩ := eventually_atTop.1 ((hH.large.and (P.avoid hF)).and (eventually_ge_atTop m))
  obtain ⟨n, hn, hn'⟩ := hB.exists_gt N
  obtain ⟨⟨hl, ha⟩, hmn⟩ := hN n hn'.le
  obtain ⟨y, hy, hs⟩ := P.rich n (H ⊓ Φ.lev (P.L n)) inf_le_right
    (inf_le_left.trans hH.ker)
  refine ⟨y, mem_iUnion₂.2 ⟨n, hn, hy⟩, fun h ↦ disjoint_left.1 ha h hy,
    fun _ hg ↦ hl y hy ?_ hg, fun g hg h ↦ ((hs g (Φ.mono (P.strict.monotone hmn) hg)).1 h).1⟩
  exact fun g hg ↦ (hs _ (Φ.ret_mem _ g)).2 ⟨hH.ret n g hg, Φ.ret_mem _ g⟩

theorem Stable.bot (P : Plan Φ) : Stable P ⊥ where
  ker := bot_le
  ret n g hg := by rw [Subgroup.mem_bot.1 hg, map_one]; exact one_mem _
  large := Eventually.of_forall fun _ _ _ _ ↦ bot_le

def Color (P : Plan Φ) (r : Label) (i : Bool) (H : Subgroup G) : Prop :=
  ∀ n, P.color r n ≠ i → H ≤ P.band n

theorem Color.sup {r : Label} {i : Bool} (hH : Color P r i H) (hK : Color P r i K) :
    Color P r i (H ⊔ K) := fun n h ↦ sup_le (hH n h) (hK n h)

theorem tail (P : Plan Φ) (r : Label) (i : Bool) (k : G) (a b : X) {E : Set X} (hE : E.Finite)
    (ha : a ∉ k • E) (hb : b ∉ k • E) (m : ℕ) :
    ∃ H : Subgroup G, Stable P H ∧ Color P r i H ∧
      (∀ g ∈ H, Φ.ret (P.L m) g = 1) ∧ (∀ g ∈ H, ∀ y ∈ E, g • y = y) ∧
      ∀ᶠ j in atTop, P.pair j = (a, b) → P.color r j = i → k⁻¹ * P.t j * k ∈ H := by
  obtain ⟨N, hN⟩ := eventually_atTop.1 (((P.exh k).and (eventually_ge_atTop m)).and
    (((hE.smul_set (a := k)).eventually_all).2 fun x _ ↦ P.points x))
  let S := {j | N ≤ j ∧ P.pair j = (a, b) ∧ P.color r j = i}
  let f (j : ℕ) := k⁻¹ * P.t j * k
  let H := Subgroup.closure (f '' S)
  have low {n j} (h : n ≤ j) : Φ.ret (P.L n) (f j) = 1 := by
    have ht : Φ.ret (P.L n) (P.t j) = 1 := by
      rw [← Φ.ret_ret _ _ (P.strict.monotone h), P.ker, map_one]
    simp only [f, map_mul, map_inv, ht, mul_one, inv_mul_cancel]
  have high {n j} (hj : j ∈ S) (h : j < n) : Φ.ret (P.L n) (f j) = f j := by
    have hk := Φ.mono (P.strict.monotone h.le) ((hN j hj.1).1.1)
    exact Φ.ret_eq _ _ (mul_mem (mul_mem (inv_mem hk) (Φ.mono (P.strict.monotone h)
      (P.lev j))) hk)
  refine ⟨H, ⟨?_, ?_, ?_⟩, ?_, ?_, ?_, ?_⟩
  · apply (Subgroup.closure_le _).2
    rintro _ ⟨j, hj, rfl⟩
    change Φ.ret 0 (f j) = 1
    rw [← Φ.ret_ret 0 _ (Nat.zero_le (P.L j)), low (le_refl j), map_one]
  · intro n
    have h : H ≤ H.comap (Φ.ret (P.L n)) := by
      apply (Subgroup.closure_le _).2
      rintro _ ⟨j, hj, rfl⟩
      change Φ.ret (P.L n) (f j) ∈ H
      rcases le_or_gt n j with hnj | hnj
      · rw [low hnj]; exact one_mem _
      · rw [high hj hnj]; exact Subgroup.subset_closure ⟨j, hj, rfl⟩
    exact fun _ hg ↦ h hg
  · filter_upwards [P.avoid (toFinite ({k⁻¹ • a, k⁻¹ • b} : Set X))] with n hn y hy h
    apply (Subgroup.closure_le _).2
    rintro _ ⟨j, hj, rfl⟩
    change f j • y = y
    rcases lt_or_ge j n with hjn | hjn
    · simpa only [high hj hjn] using h (f j) (Subgroup.subset_closure ⟨j, hj, rfl⟩)
    have h1 := P.act n j hjn k (hN j hj.1).1.1 y hy
    simp only [hj.2.1] at h1
    have h2 := disjoint_left.1 hn.symm hy
    unfold f
    rw [mul_smul, mul_smul, h1 (fun e ↦ h2 (.inl (eq_inv_smul_iff.2 e)))
      (fun e ↦ h2 (.inr (eq_inv_smul_iff.2 e))), inv_smul_smul]
  · intro n hn
    apply (Subgroup.closure_le _).2
    rintro _ ⟨j, hj, rfl⟩
    apply P.equal
    rcases lt_trichotomy n j with h | rfl | h
    · rw [low h, low h.le]
    · exact absurd hj.2.2 hn
    · rw [high hj (Nat.lt_succ_of_lt h), high hj h]
  · have h : H ≤ (Φ.ret (P.L m)).ker := by
      apply (Subgroup.closure_le _).2
      rintro _ ⟨j, hj, rfl⟩
      exact low (hN j hj.1).1.2
    exact fun _ hg ↦ h hg
  · intro g hg y hy
    have h : H ≤ MulAction.stabilizer G y := by
      apply (Subgroup.closure_le _).2
      rintro _ ⟨j, hj, rfl⟩
      have hy' : k • y ∈ k • E := smul_mem_smul_set hy
      have h1 := (hN j hj.1).2 _ hy'
      simp only [hj.2.1] at h1
      change (k⁻¹ * P.t j * k) • y = y
      rw [mul_smul, mul_smul, h1 (fun e ↦ ha (e ▸ hy')) (fun e ↦ hb (e ▸ hy')), inv_smul_smul]
    exact h hg
  · exact (eventually_ge_atTop N).mono fun j hj hab hi ↦
      Subgroup.subset_closure ⟨j, ⟨hj, hab, hi⟩, rfl⟩

/-! ### Finite approximations with a prescribed schedule -/

structure Approx (P : Plan Φ) (r : Label) (B : Set ℕ) (i : Bool) where
  Z : Set X
  E : Set X
  H : Subgroup G
  n : ℕ
  small : Z.Finite
  fin : E.Finite
  sub : E ⊆ Z
  stable : Stable P H
  color : Color P r i H
  fix : ∀ g ∈ H, ∀ x ∈ E, g • x = x

variable {r : Label} {i : Bool}

structure Extends (c d : Approx P r B i) : Prop where
  Z : c.Z ⊆ d.Z
  E : d.E ∩ c.Z = c.E
  H : c.H ≤ d.H
  n : c.n ≤ d.n
  ret : ∀ g ∈ d.H, Φ.ret (P.L c.n) g ∈ c.H
  pool : ∀ y ∈ d.E, y ∉ c.E → y ∈ P.pool B
  fresh : ∀ y ∈ d.E, y ∉ c.E → ∀ g ∈ Φ.lev (P.L c.n), g • y ∈ d.E → g ∈ c.H

variable {c d e : Approx P r B i}

theorem Extends.sub (h : Extends c d) : c.E ⊆ d.E := h.E ▸ inter_subset_left

theorem Extends.refl (c : Approx P r B i) : Extends c c where
  Z := subset_rfl
  E := inter_eq_left.2 c.sub
  H := le_rfl
  n := le_rfl
  ret := c.stable.ret _
  pool _ hy hn := absurd hy hn
  fresh _ hy hn := absurd hy hn

theorem Extends.trans (h : Extends c d) (h' : Extends d e) : Extends c e where
  Z := h.Z.trans h'.Z
  E := by rw [← h.E, ← h'.E, inter_assoc, inter_eq_right.2 h.Z]
  H := h.H.trans h'.H
  n := h.n.trans h'.n
  ret g hg := Φ.ret_ret _ _ (P.strict.monotone h.n) g ▸ h.ret _ (h'.ret g hg)
  pool y hy hn := by
    by_cases h₁ : y ∈ d.E
    · exact h.pool y h₁ hn
    · exact h'.pool y hy h₁
  fresh := by
    have key (g : G) (hg : g ∈ Φ.lev (P.L c.n)) (hg' : g ∈ d.H) : g ∈ c.H :=
      Φ.ret_eq _ g hg ▸ h.ret g hg'
    intro y hy hyc g hg hgy
    have hg' := Φ.mono (P.strict.monotone h.n) hg
    by_cases h1 : y ∈ d.E
    · by_cases h2 : g • y ∈ d.E
      · exact h.fresh y h1 hyc g hg h2
      · have h3 := h'.fresh _ hgy h2 g⁻¹ (inv_mem hg') (by rwa [inv_smul_smul])
        exact key g hg (inv_mem_iff.1 h3)
    · exact key g hg (h'.fresh y hy h1 g hg' hgy)

def Approx.widen (c : Approx P r B i) (x : X) : Approx P r B i :=
  { c with
    Z := c.Z ∪ {x}
    small := c.small.union (finite_singleton _)
    sub := c.sub.trans subset_union_left }

theorem Approx.ext_widen (c : Approx P r B i) (x : X) : Extends c (c.widen x) :=
  { Extends.refl c with Z := subset_union_left }

def Approx.lift (c : Approx P r B i) (n : ℕ) : Approx P r B i := { c with n }

theorem Approx.ext_lift (c : Approx P r B i) {n : ℕ} (hn : c.n ≤ n) :
    Extends c (c.lift n) := { Extends.refl c with n := hn }

def Approx.add (c : Approx P r B i) (y : X) (hy : ∀ g ∈ c.H, g • y = y) :
    Approx P r B i where
  Z := c.Z ∪ {y}
  E := c.E ∪ {y}
  H := c.H
  n := c.n
  small := c.small.union (finite_singleton y)
  fin := c.fin.union (finite_singleton y)
  sub := union_subset_union_left _ c.sub
  stable := c.stable
  color := c.color
  fix := by
    rintro g hg x (hx | rfl)
    · exact c.fix g hg x hx
    · exact hy g hg

theorem Approx.next (c : Approx P r B i) (hB : B.Infinite) {F : Set X} (hF : F.Finite) :
    ∃ y ∈ P.pool B, y ∉ F ∧ y ∉ c.Z ∧
      ∃ hy : ∀ g ∈ c.H, g • y = y, Extends c (c.add y hy) := by
  obtain ⟨y, hp, hn, hy, hs⟩ := c.stable.fresh hB
    ((hF.union c.small).union ((Φ.fin (P.L c.n)).smul c.fin)) c.n
  have hyZ : y ∉ c.Z := fun h ↦ hn (.inl (.inr h))
  refine ⟨y, hp, fun h ↦ hn (.inl (.inl h)), hyZ, hy,
    ⟨subset_union_left, ?_, le_rfl, le_rfl, c.stable.ret _, ?_, ?_⟩⟩
  · change (c.E ∪ {y}) ∩ c.Z = c.E
    rw [union_inter_distrib_right, inter_eq_left.2 c.sub, singleton_inter_eq_empty.2 hyZ,
      union_empty]
  · rintro z (hz | rfl) h
    · contradiction
    · exact hp
  · rintro z (hz | rfl) hzc g hg (h | h)
    · contradiction
    · contradiction
    · exact absurd (.inr ⟨g⁻¹, inv_mem hg, _, h, inv_smul_smul g z⟩) hn
    · exact hs g hg h

def Kills (h : Equiv.Perm X) (c : Approx P r B i) (g : G) : Prop :=
  ∃ y ∈ c.E, ∃ z ∈ c.Z, z ∉ c.E ∧ g • z = h y

def Bound (h : Equiv.Perm X) (c : Approx P r B i) (g : G) : Prop :=
  ∀ d, Extends c d → ¬Kills h d g

variable {h : Equiv.Perm X} {g k : G}

theorem Bound.ext (hc : Bound h c g) (hd : Extends c d) : Bound h d g :=
  fun e he ↦ hc e (hd.trans he)

theorem Bound.mem (hc : Bound h c g) {y z : X} (hy : y ∈ c.E)
    (hz : g • z = h y) : z ∈ c.E := by
  by_contra h1
  exact hc _ (c.ext_widen z) ⟨y, hy, z, .inr rfl, h1, hz⟩

theorem Bound.agree (hc : Bound h c g) {y : X} (hp : y ∈ P.pool B) (hyZ : y ∉ c.Z)
    (hyo : y ∉ (Φ.lev (P.L c.n) : Set G) • c.E) (hyg : h y ∉ g • c.E)
    (hy : ∀ u ∈ c.H, u • y = y) (hs : ∀ u ∈ Φ.lev (P.L c.n), u • y = y → u ∈ c.H) :
    h y = g • y := by
  have h1 : Extends c (c.add y hy) := by
    refine ⟨subset_union_left, ?_, le_rfl, le_rfl, c.stable.ret _, ?_, ?_⟩
    · change (c.E ∪ {y}) ∩ c.Z = c.E
      rw [union_inter_distrib_right, inter_eq_left.2 c.sub, singleton_inter_eq_empty.2 hyZ,
        union_empty]
    · rintro z (hz | rfl) h
      · contradiction
      · exact hp
    · rintro z (hz | rfl) hzc u hu (h | h)
      · contradiction
      · contradiction
      · exact absurd ⟨u⁻¹, inv_mem hu, _, h, inv_smul_smul u z⟩ hyo
      · exact hs u hu h
  have h2 := (hc.ext h1).mem (y := y) (z := g⁻¹ • h y) (.inr rfl) (smul_inv_smul g _)
  rcases h2 with h2 | h2
  · exact absurd (mem_smul_set_iff_inv_smul_mem.2 h2) hyg
  · exact inv_smul_eq_iff.1 h2

theorem Bound.unique (hB : B.Infinite) (hH : c.H = d.H) (hn : c.n = d.n) (hc : Bound h c g)
    (hd : Bound h d k) : g⁻¹ * k ∈ c.H := by
  obtain ⟨m, hm⟩ := (P.exh (g⁻¹ * k)).exists
  let N := max c.n m
  have h1 := hc.ext (c.ext_lift (show c.n ≤ N from le_max_left _ _))
  have h2 := hd.ext (d.ext_lift (show d.n ≤ N from hn.symm.trans_le (le_max_left _ _)))
  obtain ⟨y, hp, hf, hy, hs⟩ := c.stable.fresh hB (((c.small.union d.small).union
    ((Φ.fin (P.L N)).smul (c.fin.union d.fin))).union
    (((c.fin.smul_set (a := g)).union (d.fin.smul_set (a := k))).preimage h.injective.injOn)) N
  have he := h1.agree hp (fun e ↦ hf (.inl (.inl (.inl e))))
    (fun e ↦ hf (.inl (.inr (smul_subset_smul_left subset_union_left e))))
    (fun e ↦ hf (.inr (.inl e))) hy hs
  have he' := h2.agree hp (fun e ↦ hf (.inl (.inl (.inr e))))
    (fun e ↦ hf (.inl (.inr (smul_subset_smul_left subset_union_right e))))
    (fun e ↦ hf (.inr (.inr e))) (show ∀ u ∈ d.H, u • y = y from hH ▸ hy)
    (show ∀ u ∈ Φ.lev (P.L N), u • y = y → u ∈ d.H from hH ▸ hs)
  refine hs _ (Φ.mono (P.strict.monotone (le_max_right c.n m)) hm) ?_
  rw [mul_smul, ← he', he, inv_smul_smul]

structure Match (h : Equiv.Perm X) (c : Approx P r B i) (g : G) : Prop where
  bound : Bound h c g
  agree : ∃ F : Set X, F.Finite ∧ ∀ y ∈ P.pool B, y ∉ F →
    (∀ u ∈ c.H, u • y = y) → h y = g • y

def Weak (P : Plan Φ) (r : Label) (B : Set ℕ) (h : Equiv.Perm X) : Prop :=
  ∀ i, ∀ c : Approx P r B i, ∃ d, Extends c d ∧ ∃ g, Bound h d g

theorem Weak.choose (hB : B.Infinite) (hb : Weak P r B h) (c : Approx P r B i) :
    ∃ d, Extends c d ∧ ∃ u, Match h d u := by
  obtain ⟨d, hcd, u, hu⟩ := hb _ c
  refine ⟨d, hcd, u, hu, d.Z ∪ h ⁻¹' (u • d.E), d.small.union
    (d.fin.smul_set.preimage h.injective.injOn), fun y hp hyF hy ↦ ?_⟩
  by_contra hne
  let z := u⁻¹ • h y
  have hzy : z ≠ y := fun h1 ↦ hne (inv_smul_eq_iff.1 h1)
  have hzE : z ∉ d.E := fun h1 ↦ hyF (.inr (mem_smul_set_iff_inv_smul_mem.2 h1))
  let e := (d.add y hy).widen z
  obtain ⟨e', hee', g, hg⟩ := hb _ e
  have hy' : y ∈ e'.E := hee'.sub (.inr rfl)
  let d' : Approx P r B i :=
    { e' with
      E := e'.E \ {y}
      fin := e'.fin.sdiff
      sub := sdiff_subset.trans e'.sub
      fix := fun g hg x hx ↦ e'.fix g hg x hx.1 }
  have hdd' : Extends d d' :=
    { Z := (subset_union_left.trans subset_union_left).trans hee'.Z
      E := by
        ext x
        constructor
        · rintro ⟨⟨h1, h2⟩, h3⟩
          rcases (hee'.E ▸ ⟨h1, .inl (.inl h3)⟩ : x ∈ e.E) with h4 | h4
          · exact h4
          · exact absurd h4 h2
        · exact fun h1 ↦ ⟨⟨hee'.sub (.inl h1), fun h2 ↦ hyF (.inl (h2 ▸ d.sub h1))⟩, d.sub h1⟩
      H := hee'.H
      n := hee'.n
      ret := hee'.ret
      pool := fun x hx hxd ↦ hee'.pool x hx.1 (fun h1 ↦ h1.elim hxd hx.2)
      fresh := fun x hx hxd k hk hkx ↦ hee'.fresh x hx.1 (fun h1 ↦ h1.elim hxd hx.2) k hk hkx.1 }
  have h1 : g⁻¹ * u ∈ e'.H := hg.unique hB (c := e') (d := d') rfl rfl (hu.ext hdd')
  have h2 : (g⁻¹ * u) • z ∈ e'.E := hg.mem hy' (by
    rw [mul_smul, smul_inv_smul, smul_inv_smul])
  have h3 : z ∈ e'.E := by
    have h4 := e'.fix _ (inv_mem h1) _ h2
    rw [inv_smul_smul] at h4
    rwa [h4]
  have h4 : z ∈ e.E := hee'.E ▸ ⟨h3, .inr rfl⟩
  exact h4.elim hzE hzy

theorem Match.compare {j : Bool} {d : Approx P r B j} (hB : B.Infinite) (hc : Match h c g)
    (hd : Match h d k) {m : ℕ} (hg : g ∈ Φ.lev (P.L m))
    (hdm : ∀ u ∈ d.H, Φ.ret (P.L m) u = 1) : g⁻¹ * Φ.ret (P.L m) k ∈ c.H := by
  obtain ⟨n, hn⟩ := (P.exh (g⁻¹ * k)).exists
  obtain ⟨F, hF, h1⟩ := hc.agree
  obtain ⟨F', hF', h2⟩ := hd.agree
  obtain ⟨y, hp, hy, hy', hs⟩ := (c.stable.sup d.stable).fresh hB (hF.union hF') n
  have h4 := h1 y hp (fun e ↦ hy (.inl e)) fun u hu ↦ hy' u (Subgroup.mem_sup_left hu)
  have h5 := h2 y hp (fun e ↦ hy (.inr e)) fun u hu ↦ hy' u (Subgroup.mem_sup_right hu)
  have h6 : g⁻¹ * k ∈ c.H ⊔ d.H := hs _ hn (by rw [mul_smul, ← h5, h4, inv_smul_smul])
  have h7 : c.H ⊔ d.H ≤ c.H.comap (Φ.ret (P.L m)) := by
    refine sup_le (fun u hu ↦ c.stable.ret m u hu) fun u hu ↦ ?_
    rw [Subgroup.mem_comap, hdm u hu]
    exact c.H.one_mem
  have h8 : Φ.ret (P.L m) (g⁻¹ * k) ∈ c.H := h7 h6
  rwa [map_mul, map_inv, Φ.ret_eq _ _ hg] at h8

theorem Color.equal {u v : G} (hP : Narrow P) (hH : Color P r i H) (h : u⁻¹ * v ∈ H) {n : ℕ}
    (hu : u ∈ Φ.lev (P.L n)) (hn : P.color r n ≠ i) :
    Φ.ret (P.L (n + 1)) v = Φ.ret (P.L n) v := by
  have h1 : Φ.ret (P.L (n + 1)) (u⁻¹ * v) = Φ.ret (P.L n) (u⁻¹ * v) := hP _ _ (hH n hn h)
  rwa [map_mul, map_inv, Φ.ret_eq _ _ (Φ.mono (P.strict (Nat.lt_succ_self n)).le hu),
    map_mul, map_inv, Φ.ret_eq _ _ hu, mul_right_inj] at h1

theorem Color.finite {u v : G} (hP : Narrow P) (hH : Color P r true H)
    (hK : Color P r false K) :
    {p | u⁻¹ * p ∈ H ∧ v⁻¹ * p ∈ K}.Finite := by
  obtain ⟨N, hu, hv⟩ := ((P.exh u).and (P.exh v)).exists
  refine (Φ.fin (P.L N)).subset ?_
  rintro p ⟨hp, hp'⟩
  have he (n : ℕ) (hn : N ≤ n) : Φ.ret (P.L n) p = Φ.ret (P.L N) p := by
    induction n, hn using Nat.le_induction with
    | base => rfl
    | succ n hn ih =>
      refine Eq.trans ?_ ih
      by_cases h : P.color r n = true
      · exact hK.equal hP hp' (Φ.mono (P.strict.monotone hn) hv) (by simp [h])
      · exact hH.equal hP hp (Φ.mono (P.strict.monotone hn) hu) h
  obtain ⟨n, hn, hn'⟩ := ((P.exh p).and (eventually_ge_atTop N)).exists
  exact (show p = Φ.ret (P.L N) p from (Φ.ret_eq _ _ hn).symm.trans (he n hn')) ▸ Φ.ret_mem _ p

def Approx.start (P : Plan Φ) (r : Label) (B : Set ℕ) (i : Bool) (m : ℕ) : Approx P r B i where
  Z := ∅
  E := ∅
  H := ⊥
  n := m
  small := finite_empty
  fin := finite_empty
  sub := subset_rfl
  stable := .bot P
  color := fun _ _ ↦ bot_le
  fix := fun _ _ x hx ↦ absurd hx (notMem_empty x)

def Foreign (G : Type) [Group G] [MulAction G X] (h : Equiv.Perm X) : Prop :=
  ∀ g : G, ∃ p, h p ≠ g • p

theorem beginAt (P : Plan Φ) (hP : Narrow P) (r : Label) (hB : B.Infinite)
    (hh : Foreign G h) :
    ∃ i, ∃ c : Approx P r B i, ∀ d, Extends c d → ∀ g, ∃ e, Extends d e ∧ Kills h e g := by
  by_contra! hno
  have hb : Weak P r B h := fun i c ↦ by
    obtain ⟨d, hcd, g, hg⟩ := hno i c
    exact ⟨d, hcd, g, hg⟩
  choose d hd u hu using fun m ↦ hb.choose hB (Approx.start P r B false m)
  have hdm (m : ℕ) (g : G) (hg : g ∈ (d m).H) : Φ.ret (P.L m) g = 1 :=
    Subgroup.mem_bot.1 ((hd m).ret g hg)
  let p (m : ℕ) := Φ.ret (P.L m) (u m)
  have key {j : Bool} (a : Approx P r B j) (v : G) (ha : Match h a v) :
      ∀ᶠ m in atTop, v⁻¹ * p m ∈ a.H := by
    filter_upwards [P.exh v] with m hm
    exact ha.compare hB (hu m) hm (hdm m)
  have hne (g : G) : ∀ᶠ m in atTop, p m ≠ g := by
    obtain ⟨x, hx⟩ := hh g
    let q := g⁻¹ • h x
    have hqx : q ≠ x := fun h1 ↦ hx (inv_smul_eq_iff.1 h1)
    let a := ((Approx.start P r B true 0).add x fun g hg ↦ by
      rw [Subgroup.mem_bot.1 hg, one_smul]).widen q
    obtain ⟨a', haa', v, hv⟩ := hb.choose hB a
    refine (key a' v hv).mono fun m hm hmg ↦ ?_
    rw [hmg] at hm
    have h1 : (v⁻¹ * g) • q ∈ a'.E := hv.bound.mem (haa'.sub (.inr rfl)) (by
      rw [mul_smul, smul_inv_smul, smul_inv_smul])
    have h2 : q ∈ a'.E := by
      have h3 := a'.fix _ (inv_mem hm) _ h1
      rw [inv_smul_smul] at h3
      rwa [h3]
    have h3 : q ∈ a.E := haa'.E ▸ ⟨h2, .inr rfl⟩
    exact h3.elim (notMem_empty q) hqx
  obtain ⟨a, -, v, hv⟩ := hb.choose hB (Approx.start P r B true 0)
  have hfin := a.color.finite (u := v) (v := u 0) hP (d 0).color
  obtain ⟨m, h1, h2, h3⟩ := ((key a v hv).and ((key (d 0) (u 0) (hu 0)).and
    (hfin.eventually_all.2 fun g _ ↦ hne g))).exists
  exact h3 _ ⟨h1, h2⟩ rfl

/-! ### Constructing a set on one schedule -/

def Supports (k : G) (a b : X) (c : Approx P r B i) : Prop :=
  a ∈ k • c.E ∨ b ∈ k • c.E ∨
    ∀ᶠ j in atTop, P.pair j = (a, b) → P.color r j = i → k⁻¹ * P.t j * k ∈ c.H

theorem support (k : G) (a b : X) (c : Approx P r B i) :
    ∃ d, Extends c d ∧ Supports k a b d := by
  by_cases ha : a ∈ k • c.E
  · exact ⟨c, .refl _, .inl ha⟩
  by_cases hb : b ∈ k • c.E
  · exact ⟨c, .refl _, .inr (.inl hb)⟩
  obtain ⟨H, hs, hc, hr, hf, he⟩ := tail P r i k a b c.fin ha hb c.n
  let d : Approx P r B i :=
    { c with
      H := c.H ⊔ H
      stable := c.stable.sup hs
      color := c.color.sup hc
      fix := fun g hg y hy ↦ by
        have h : c.H ⊔ H ≤ MulAction.stabilizer G y :=
          sup_le (fun u hu ↦ c.fix u hu y hy) (fun u hu ↦ hf u hu y hy)
        exact h hg }
  refine ⟨d, { Extends.refl c with H := le_sup_left, ret := ?_ },
    .inr (.inr (he.mono fun _ h h1 h2 ↦ Subgroup.mem_sup_right (h h1 h2)))⟩
  have h : c.H ⊔ H ≤ c.H.comap (Φ.ret (P.L c.n)) := by
    refine sup_le (fun u hu ↦ c.stable.ret _ u hu) fun u hu ↦ ?_
    rw [Subgroup.mem_comap, hr u hu]
    exact one_mem _
  exact fun _ hg ↦ h hg

theorem Kills.ext (hk : Kills h c g) (hd : Extends c d) : Kills h d g := by
  obtain ⟨x, hx, z, hz, hn, h⟩ := hk
  exact ⟨x, hd.sub hx, z, hd.Z hz, fun e ↦ hn (hd.E ▸ ⟨e, hz⟩), h⟩

theorem genericSeq [Countable X] (hB : B.Infinite) (c : Approx P r B i)
    (hc : ∀ d, Extends c d → ∀ g, ∃ e, Extends d e ∧ Kills h e g) :
    ∃ f : ℕ → Approx P r B i, Extends c (f 0) ∧ (∀ m n, m ≤ n → Extends (f m) (f n)) ∧
      (∀ g, ∃ n, g ∈ Φ.lev (P.L (f n).n) ∧ Kills h (f n) g) ∧
      (∀ F : Finset X, ∃ n, ∃ y ∈ (f n).E, y ∉ F) ∧
      ∀ k a b, ∃ n, Supports k a b (f n) := by
  obtain ⟨x, -⟩ := Φ.rich 0 ⊥ bot_le bot_le ∅ finite_empty
  have : Nonempty X := ⟨x⟩
  have := Φ.countable
  obtain ⟨u, hu⟩ := exists_surjective_nat (G × Finset X × G × X × X)
  let I := {d // Extends c d}
  have step (n : ℕ) (d : I) : ∃ e : I, Extends d.val e.val ∧
      (u n).1 ∈ Φ.lev (P.L e.val.n) ∧ Kills h e.val (u n).1 ∧
      (∃ y ∈ e.val.E, y ∉ (u n).2.1) ∧ Supports (u n).2.2.1 (u n).2.2.2.1 (u n).2.2.2.2 e.val := by
    obtain ⟨d', hd, hk⟩ := hc d.val d.property (u n).1
    obtain ⟨m, hm, hm'⟩ := ((P.exh (u n).1).and (eventually_ge_atTop d'.n)).exists
    obtain ⟨y, -, hy, -, hf, he⟩ := (d'.lift m).next hB (u n).2.1.finite_toSet
    obtain ⟨e, he', hs⟩ := support (u n).2.2.1 (u n).2.2.2.1 (u n).2.2.2.2 ((d'.lift m).add y hf)
    have h1 := (d'.ext_lift hm').trans (he.trans he')
    exact ⟨⟨e, d.property.trans (hd.trans h1)⟩, hd.trans h1, Φ.mono (P.strict.monotone he'.n) hm,
      hk.ext h1, ⟨y, he'.sub (.inr rfl), hy⟩, hs⟩
  choose s hs using step
  let f (n : ℕ) : I := Nat.rec ⟨c, .refl c⟩ s n
  have H (g : G) (F : Finset X) (k : G) (a b : X) : ∃ n,
      g ∈ Φ.lev (P.L (f n).val.n) ∧ Kills h (f n).val g ∧
      (∃ y ∈ (f n).val.E, y ∉ F) ∧ Supports k a b (f n).val := by
    obtain ⟨n, hn⟩ := hu (g, F, k, a, b)
    have h1 := (hs n (f n)).2
    rw [hn] at h1
    exact ⟨n + 1, h1⟩
  refine ⟨fun n ↦ (f n).val, (f 0).property, fun m n hmn ↦ ?_, ?_, ?_, ?_⟩
  · induction n, hmn using Nat.le_induction with
    | base => exact .refl _
    | succ n _ ih => exact ih.trans (hs n (f n)).1
  · exact fun g ↦ (H g ∅ 1 x x).imp fun _ h ↦ ⟨h.1, h.2.1⟩
  · exact fun F ↦ (H 1 F 1 x x).imp fun _ h ↦ h.2.2.1
  · exact fun k a b ↦ (H 1 ∅ k a b).imp fun _ h ↦ h.2.2.2

structure Good (P : Plan Φ) (B : Set ℕ) (r : Label) (D : Set X) : Prop where
  inf : D.Infinite
  near : (D \ P.pool B).Finite
  ad : ∀ g k : G, g • D ≠ k • D → (g • D ∩ k • D).Finite
  move : ∃ i : Bool, ∀ (k : G) (a b : X), a ∉ k • D → b ∉ k • D →
    ∀ᶠ j in atTop, P.pair j = (a, b) → P.color r j = i → ∀ y ∈ k • D, P.t j • y = y

theorem candidateFrom [Countable X] (hB : B.Infinite) (c : Approx P r B i)
    (hc : ∀ d, Extends c d → ∀ g, ∃ e, Extends d e ∧ Kills h e g) :
    ∃ D, Good P B r D ∧ (∀ g : G, h '' D ≠ g • D) ∧ (∀ g ∈ c.H, ∀ x ∈ D, g • x = x) := by
  obtain ⟨f, hc', hf, hg, hF, hm⟩ := genericSeq hB c hc
  let D : Set X := ⋃ n, (f n).E
  have hsub (n : ℕ) : (f n).E ⊆ D := subset_iUnion (fun n ↦ (f n).E) n
  have hdec {x : X} (hx : x ∈ D) {n : ℕ} (hn : x ∈ (f n).Z) : x ∈ (f n).E := by
    obtain ⟨m, hm⟩ := mem_iUnion.1 hx
    rw [← (hf n _ (le_max_left n m)).E]
    exact ⟨(hf m _ (le_max_right n m)).sub hm, hn⟩
  have hfix {n : ℕ} {g : G} (hg : g ∈ (f n).H) {x : X} (hx : x ∈ D) : g • x = x := by
    obtain ⟨m, hm⟩ := mem_iUnion.1 hx
    exact (f (max n m)).fix g ((hf n _ (le_max_left n m)).H hg) x
      ((hf m _ (le_max_right n m)).sub hm)
  have halt (g : G) : (∀ x ∈ D, g • x = x) ∨ {y | y ∈ D ∧ g • y ∈ D}.Finite := by
    obtain ⟨n, hn, -⟩ := hg g
    by_cases h1 : ∃ y ∈ D, g • y ∈ D ∧ y ∉ (f n).E
    · obtain ⟨y, hy, hgy, hyn⟩ := h1
      obtain ⟨m, hm⟩ := mem_iUnion.1 hy
      obtain ⟨k, hk⟩ := mem_iUnion.1 hgy
      let N := max n (max m k)
      have h2 := (hf m N ((le_max_left _ _).trans (le_max_right _ _))).sub hm
      have h3 := (hf k N ((le_max_right _ _).trans (le_max_right _ _))).sub hk
      exact .inl fun x hx ↦ hfix ((hf n N (le_max_left _ _)).fresh y h2 hyn g hn h3) hx
    · push Not at h1
      exact .inr ((f n).fin.subset fun y hy ↦ h1 y hy.1 hy.2)
  refine ⟨D, ⟨?_, ?_, ?_, ⟨i, ?_⟩⟩, ?_, fun _ h _ hx ↦ hfix (hc'.H h) hx⟩
  · intro hfin
    obtain ⟨n, y, hy, hyF⟩ := hF hfin.toFinset
    exact hyF (hfin.mem_toFinset.2 (hsub n hy))
  · refine (f 0).fin.subset fun x hx ↦ ?_
    obtain ⟨m, hm⟩ := mem_iUnion.1 hx.1
    exact by_contra fun h ↦ hx.2 ((hf 0 m (Nat.zero_le _)).pool x hm h)
  · intro g k hne
    rcases halt (k⁻¹ * g) with h1 | h1
    · refine absurd (image_congr fun x hx ↦ ?_) hne
      have h2 := h1 x hx
      rwa [mul_smul, inv_smul_eq_iff] at h2
    · refine (h1.smul_set (a := g)).subset ?_
      rintro _ ⟨⟨y, hy, rfl⟩, z, hz, hzy⟩
      refine smul_mem_smul_set ⟨hy, ?_⟩
      have h2 : (k⁻¹ * g) • y = z := by
        rw [mul_smul, inv_smul_eq_iff]
        exact hzy.symm
      rwa [h2]
  · intro k a b ha hb
    obtain ⟨n, hn⟩ := hm k a b
    rcases hn with h1 | h1 | h1
    · exact absurd (smul_set_mono (hsub n) h1) ha
    · exact absurd (smul_set_mono (hsub n) h1) hb
    filter_upwards [h1] with j hj hj' hc'
    rintro _ ⟨x, hx, rfl⟩
    have h2 := hfix (hj hj' hc') hx
    rwa [mul_smul, mul_smul, inv_smul_eq_iff] at h2
  · intro g he
    obtain ⟨n, -, y, hy, z, hz, hz', hgy⟩ := hg g
    have h1 : g • z ∈ g • D := by rw [hgy, ← he]; exact mem_image_of_mem _ (hsub n hy)
    exact hz' (hdec (smul_mem_smul_set_iff.1 h1) hz)

theorem candidate [Countable X] (P : Plan Φ) (hP : Narrow P) (r : Label)
    (hB : B.Infinite) (hh : Foreign G h) : ∃ D, Good P B r D ∧ ∀ g : G, h '' D ≠ g • D := by
  obtain ⟨i, c, hc⟩ := beginAt P hP r hB hh
  obtain ⟨D, hd, hk, -⟩ := candidateFrom hB c hc
  exact ⟨D, hd, hk⟩

theorem near_inter {D E : Set X} {C : Set ℕ} (hBC : (B ∩ C).Finite) (hD : (D \ P.pool B).Finite)
    (hE : (E \ P.pool C).Finite) (g k : G) : (g • D ∩ k • E).Finite := by
  refine (((P.cross hBC g k).union (hD.smul_set (a := g))).union
    (hE.smul_set (a := k))).subset ?_
  rintro x ⟨⟨y, hy, hyx⟩, z, hz, hzx⟩
  by_cases h1 : y ∈ P.pool B
  · by_cases h2 : z ∈ P.pool C
    · exact .inl (.inl ⟨⟨y, h1, hyx⟩, z, h2, hzx⟩)
    · exact .inr ⟨z, ⟨hz, h2⟩, hzx⟩
  · exact .inl (.inr ⟨y, ⟨hy, h1⟩, hyx⟩)

open Cardinal

/-! ### A diagonal choice over all permutations -/

variable {ι : Type}

theorem avoid_bans {A : Set Label} (hA : #A < 𝔠) : ∃ r : Label, r ∉ A := by
  by_contra! h
  have e : A = Set.univ := eq_univ_of_forall h
  rw [e, mk_univ, show #Label = 𝔠 from mk_set_nat] at hA
  exact lt_irrefl _ hA

theorem chooseLabels [LinearOrder ι] [WellFoundedLT ι] [Countable G]
    (hι : ∀ α : ι, #(Iio α) < 𝔠)
    (h : ι → Equiv.Perm X) (f : ι → Label → Set X)
    (hf : ∀ α, Injective (f α)) (hk : ∀ α r (g : G), h α '' f α r ≠ g • f α r) :
    ∃ s : ι → Label, Injective s ∧ (∀ α, s α ≠ ∅) ∧
      ∀ α β (g : G), h α '' f α (s α) ≠ g • f β (s β) := by
  let A (α β : ι) (r : Label) := {r} ∪
    range (fun g : G ↦ invFun (f α) ((h α).symm '' (g • f β r))) ∪
    range (fun g : G ↦ invFun (f α) (g • (h β '' f β r)))
  have hA (α β : ι) (r : Label) : (A α β r).Countable :=
    ((countable_singleton _).union (countable_range _)).union (countable_range _)
  obtain ⟨s, hs⟩ := CubeFaces.exists_rec (fun α (s : ι → Label) r ↦
      r ≠ ∅ ∧ ∀ β < α, r ∉ A α β (s β))
    (fun α f g r hfg hr ↦ ⟨hr.1, fun β hβ ↦ by rw [← hfg β hβ]; exact hr.2 β hβ⟩) fun α s ↦ by
      let S := ⋃ β : Iio α, A α β (s β)
      have hS : #S < 𝔠 := by
        refine (mk_iUnion_le (fun β : Iio α ↦ A α β (s β))).trans_lt ?_
        exact mul_lt_of_lt aleph0_lt_continuum.le (hι α)
          ((ciSup_le' fun β : Iio α ↦ (hA α β (s β)).le_aleph0).trans_lt aleph0_lt_continuum)
      obtain ⟨r, hr⟩ := avoid_bans ((mk_union_le S {∅}).trans_lt
        (add_lt_of_lt aleph0_lt_continuum.le hS
          ((countable_singleton _).le_aleph0.trans_lt aleph0_lt_continuum)))
      exact ⟨r, fun e ↦ hr (.inr e), fun β hβ e ↦ hr (.inl (mem_iUnion.2 ⟨⟨β, hβ⟩, e⟩))⟩
  have hne (α β : ι) (hβα : β < α) : s α ≠ s β :=
    fun e ↦ (hs α).2 β hβα (.inl (.inl e))
  refine ⟨s, fun α β e ↦ ?_, fun α ↦ (hs α).1, ?_⟩
  · exact le_antisymm (le_of_not_gt (fun h ↦ hne α β h e)) (le_of_not_gt (fun h ↦ hne β α h e.symm))
  · intro α β g e
    rcases lt_trichotomy α β with h1 | rfl | h1
    · refine (hs β).2 α h1 (.inr ⟨g⁻¹, ?_⟩)
      change invFun (f β) (g⁻¹ • (h α '' f α (s α))) = s β
      rw [e, inv_smul_smul, leftInverse_invFun (hf β)]
    · exact hk α _ g e
    · refine (hs α).2 β h1 (.inl (.inr ⟨g, ?_⟩))
      change invFun (f α) ((h α).symm '' (g • f β (s β))) = s α
      rw [← e, Equiv.symm_image_image, leftInverse_invFun (hf α)]

def orbitFamily (G : Type) [Group G] [MulAction G X] (D : ι → Set X) : Set (Set X) :=
  {A | ∃ α, ∃ g : G, g • D α = A}

theorem family_system [Nonempty ι] {paths : Label → Set ℕ}
    (hp : ∀ r s, r ≠ s → (paths r ∩ paths s).Finite) (h₀ : (paths ∅).Infinite)
    {s : ι → Label} (hs : Injective s) (hn : ∀ α, s α ≠ ∅)
    {D : ι → Set X} (hd : ∀ α, Good P (paths (s α)) (s α) (D α)) :
    Family Φ (orbitFamily G D) := by
  have hinf : (P.pool (paths ∅)).Infinite := by
    intro hf
    obtain ⟨y, hy, hy', -⟩ := (Stable.bot P).fresh h₀ hf 0
    exact hy' hy
  have hfin {C : Set X} (hC : Small (orbitFamily G D) C) :
      (P.pool (paths ∅) ∩ C).Finite := by
    obtain ⟨F, W, hF, hW, hc, rfl⟩ := hC
    rw [inter_union_distrib_left, sUnion_eq_biUnion, inter_iUnion₂]
    refine (hF.inter_of_right _).union (hW.biUnion ?_)
    intro A hA
    obtain ⟨α, k, rfl⟩ := hc hA
    simpa only [one_smul] using near_inter (P := P) (D := P.pool (paths ∅))
      (hp _ _ (hn α).symm) (by simp) (hd α).near 1 k
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rintro g _ ⟨α, k, rfl⟩
    exact ⟨α, g * k, mul_smul g k (D α)⟩
  · rintro _ ⟨α, k, rfl⟩
    exact (hd α).inf.image (MulAction.injective k).injOn
  · rintro _ ⟨α, g, rfl⟩ _ ⟨β, k, rfl⟩ hne
    by_cases hab : α = β
    · subst β
      exact (hd α).ad g k hne
    exact near_inter (hp _ _ (hs.ne hab)) (hd α).near (hd β).near g k
  · rintro _ ⟨F, W, hF, hW, hc, rfl⟩ a ha b hb n
    choose col hcol using fun α ↦ (hd α).move
    let c := invFun s
    let color : Label → Bool := fun r ↦ col (c r)
    have hW' : ∀ A : W, ∃ α, ∃ g : G, g • D α = A.val := fun A ↦ hc A.property
    choose α k hk using hW'
    have hWf : Finite W := hW.to_subtype
    have hm (A : W) : ∀ᶠ j in atTop, P.pair j = (a, b) →
        P.color (s (α A)) j = color (s (α A)) → ∀ y ∈ A.val, P.t j • y = y := by
      have h1 := hcol (α A) (k A) a b
      rw [show color (s (α A)) = col (α A) from congrArg col (leftInverse_invFun hs _)]
      rw [hk] at h1
      exact h1 (fun e ↦ ha (.inr ⟨_, A.property, e⟩)) (fun e ↦ hb (.inr ⟨_, A.property, e⟩))
    obtain ⟨N, hN⟩ := eventually_atTop.1 (((hF.eventually_all.2 fun x _ ↦ P.points x).and
      (eventually_all.2 hm)).and (eventually_ge_atTop n))
    obtain ⟨j, hj, hp, hs'⟩ := P.more (range (s ∘ α)) (finite_range _) color a b N
    obtain ⟨⟨h1, h2⟩, h3⟩ := hN j hj
    refine ⟨P.t j, ?_, ?_, ?_⟩
    · rw [← Φ.ret_ret n _ (h3.trans (P.strict.id_le j)), P.ker, map_one]
    · rintro y (hy | ⟨A, hA, hy⟩)
      · have hy' := h1 y hy
        simp only [hp] at hy'
        exact hy' (fun e ↦ ha (.inl (e ▸ hy))) (fun e ↦ hb (.inl (e ▸ hy)))
      · exact h2 ⟨A, hA⟩ hp (hs' _ ⟨⟨A, hA⟩, rfl⟩) _ hy
    · simpa only [hp] using P.send j
  · intro C hC
    have h : (P.pool (paths ∅) \ C).Infinite := by
      intro hf
      exact hinf ((hf.union (hfin hC)).subset fun x hx ↦
        (em (x ∈ C)).elim (fun e ↦ .inr ⟨hx, e⟩) fun e ↦ .inl ⟨hx, e⟩)
    obtain ⟨x, hx⟩ := h.nonempty
    obtain ⟨y, hy, hxy⟩ := not_subset.1 (show ¬P.pool (paths ∅) \ C ⊆ {x} from
      fun e ↦ h ((finite_singleton x).subset e))
    exact ⟨x, hx.2, y, hy.2, fun e ↦ hxy e.symm⟩

theorem rigid [Countable X] (Φ : Frame G X) :
    ∃ 𝒟 : Set (Set X), System Φ 𝒟 ∧ ∀ k : Equiv.Perm X, (∀ D ∈ 𝒟, k '' D ∈ 𝒟) →
      ∃ g : G, ∀ p, k p = g • p := by
  let BadPerm := {h : Equiv.Perm X // Foreign G h}
  by_cases hb : Nonempty BadPerm
  case neg =>
    refine ⟨∅, system_empty Φ, fun k _ ↦ ?_⟩
    by_contra! h
    exact hb ⟨k, h⟩
  have := Φ.countable
  let ι := continuum.{0}.ord.ToType
  have hι : #ι = 𝔠 := mk_ord_toType _
  have hI (ξ : ι) : #(Iio ξ) < 𝔠 := by
    exact (Cardinal.mk_Iio_lt ξ (by rw [hι, Ordinal.type_toType])).trans_eq hι
  have hle : #BadPerm ≤ #ι := by
    refine (mk_le_of_injective (f := fun σ : BadPerm ↦ (σ.val : X → X))
      (DFunLike.coe_injective.comp Subtype.val_injective)).trans ?_
    rw [hι, ← power_def, ← aleph0_power_aleph0]
    exact (power_le_power_right mk_le_aleph0).trans
      (power_le_power_left aleph0_ne_zero mk_le_aleph0)
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hle
  have : Nonempty ι := hb.map e
  let h (α : ι) := (invFun e α).val
  obtain ⟨P, hP⟩ := plan (relative Φ)
  obtain ⟨B, hB, hp⟩ := paths
  choose f hf hk using fun (α : ι) r ↦ candidate P hP r (hB r) (invFun e α).property
  have hinj (α : ι) : Injective (f α) := by
    intro r s he
    by_contra hne
    have h1 := near_inter (hp r s hne) (hf α r).near (hf α s).near (1 : G) 1
    rw [he, one_smul, inter_self] at h1
    exact (hf α s).inf h1
  obtain ⟨s, hs, hn, hd⟩ := chooseLabels (G := G) hI h f hinj hk
  let D (α : ι) := f α (s α)
  refine ⟨orbitFamily G D, (family_system hp (hB ∅) hs hn (fun α ↦ hf α (s α))).toSystem, ?_⟩
  intro k hpres
  by_contra! hbad
  obtain ⟨α, hα⟩ := invFun_surjective e.injective (⟨k, hbad⟩ : BadPerm)
  have he : h α = k := congrArg Subtype.val hα
  obtain ⟨β, g, hg⟩ := hpres (D α) ⟨α, 1, one_smul _ _⟩
  exact hd α β g (by rw [he]; exact hg.symm)

end

end Schedules

/-- A strongly locally homogeneous space whose infinite homeomorphism group is countable
and periodic, with continuous group operations in the compact-open topology. -/
theorem scheduled_space : ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧ ¬FiniteHomeomorphismGroup X ∧ CountableHomeomorphismGroup X ∧
      TorsionHomeomorphismGroup X ∧ CompactOpenHomeoGroup X ∧
        StronglyLocallyHomogeneousSpace X := by
  obtain ⟨G, X, _, _, hX, ⟨Φ⟩⟩ := exists_frame
  obtain ⟨𝒟, h𝒟, hrig⟩ := Schedules.rigid Φ
  let t := smallTopology 𝒟
  have ht : t = smallTopology 𝒟 := rfl
  have hhom (h : X ≃ₜ X) : ∃ g : G, ∀ p, h p = g • p :=
    hrig h.toEquiv fun D hD ↦ image_mem h𝒟 ht h hD
  have hT1 : T1Space X := ⟨fun x ↦ isClosed_small ht (small_of_finite 𝒟 (finite_singleton x))⟩
  have hinf : Infinite X := infinite_univ_iff.1 fun h ↦ by
    obtain ⟨a, ha, -⟩ := h𝒟.co _ (small_of_finite 𝒟 h)
    exact ha (mem_univ a)
  refine ⟨X, t, inferInstance, fun ⟨h⟩ ↦ ?_, ⟨?_⟩, ⟨fun h ↦ ?_⟩,
    compactOpenHomeoGroup (isCompact_all h𝒟 ht), ⟨fun x W hW hx ↦ ?_⟩⟩
  · obtain ⟨a⟩ := hinf.nonempty
    refine not_injective_infinite_finite (β := X ≃ₜ X)
      (fun b : X ↦ motion h𝒟 ht (h𝒟.move ∅ (small_of_finite 𝒟 finite_empty) a (notMem_empty a) b
        (notMem_empty b) 0).choose) fun b c hbc ↦ ?_
    have h1 (b : X) := (h𝒟.move ∅ (small_of_finite 𝒟 finite_empty) a (notMem_empty a) b
        (notMem_empty b) 0).choose_spec.2.2
    exact (h1 b).symm.trans ((congrArg (fun k : X ≃ₜ X ↦ k a) hbc).trans (h1 c))
  · have := Φ.countable
    choose g hg using hhom
    refine Injective.countable (f := g) fun h k hhk ↦ Homeomorph.ext fun p ↦ ?_
    rw [hg h, hg k, hhk]
  · obtain ⟨g, hg⟩ := hhom h
    obtain ⟨n, hn⟩ := Φ.exh g
    have hfin : Finite (Φ.lev n) := (Φ.fin n).to_subtype
    obtain ⟨m, hm, h1⟩ := (isOfFinOrder_of_finite (⟨g, hn⟩ : Φ.lev n)).exists_pow_eq_one
    refine ⟨m, hm, funext fun p ↦ ?_⟩
    have h2 : (h : X → X) = (g • ·) := funext hg
    rw [h2, smul_iterate_apply, show g ^ m = 1 from congrArg Subtype.val h1, one_smul]
    rfl
  · obtain ⟨C, hC, hxC, h1⟩ := exists_small ht hW.isClosed_compl (notMem_compl_iff.2 hx)
    refine ⟨Cᶜ, (isClosed_small ht hC).isOpen_compl, hxC, compl_subset_comm.1 h1,
      fun a ha b hb ↦ ?_⟩
    obtain ⟨g, -, hg, hgab⟩ := h𝒟.move C hC a ha b hb 0
    exact ⟨motion h𝒟 ht g, hgab, fun z hz ↦ hg z (notMem_compl_iff.1 hz)⟩

/-- **TBE-OP-11501.** A strongly locally homogeneous T₀ space can have a countably
infinite group of homeomorphisms. -/
public theorem op11501_zfc : FrontierMined.HomeomorphismObstructionRowMUA11501 := by
  obtain ⟨X, t, h1, h2, h3, -, -, h4⟩ := scheduled_space
  exact ⟨X, t, h1, h2, h3, h4⟩

assert_standard_axioms op11501_zfc

/-- **TBE-OP-11646.** The group can also be periodic and a topological group in the
compact-open topology. -/
public theorem op11646_zfc : FrontierMined.HomeomorphismObstructionRowMUA11646 := by
  obtain ⟨X, t, h1, h2, -, h3, h4, h5⟩ := scheduled_space
  exact ⟨X, t, h1, h2, h3, h4, h5⟩

assert_standard_axioms op11646_zfc

end TopologyByExample.OpenProblems.Resolved.Motion
