/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ProjectBranch
import TopologyByExample.Forcing.FormulaMeta.SmallSubsets
import TopologyByExample.Forcing.FormulaMeta.Combinators
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.FiniteNorm.Decide
import TopologyByExample.Forcing.Sequence.Finite
public meta import TopologyByExample.Forcing.FormulaMeta.Attr
import TopologyByExample.Crosswalk.AssertDecl

/-!
# One formula for the computation of a real

A set of natural numbers is computed from a set of tuples and a real by a recursion on the natural
numbers. We write the graph of this computation as one formula of set theory which has the same
meaning in all transitive models. Its parameters are natural numbers and the order of the codes of
pairs, which do not depend on the model.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Project

open Forcing Forcing.TransitiveModel Forcing.FSFrame Forcing.FilterMiller TrivialAutomorphisms
open RandomAutomorphisms
open Forcing.TreePoset (Uniform)

namespace Formula

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Some digit of the entry is not known to any extension. -/
def BlockedF (w t c0 c3 z j b : ZFSet.{u}) : Prop :=
  ∃ n ∈ w, ∀ b' ∈ w, tup c0 b' b c0 c0 ∈ z → ∀ d ∈ t, tup c3 b' j n d ∉ z

/-- Different digits of the entry are known to the two numbers. -/
def ClashF (w t c3 z j b c : ZFSet.{u}) : Prop :=
  ∃ n ∈ w, ∃ d ∈ t, ∃ e ∈ t, d ≠ e ∧ tup c3 b j n d ∈ z ∧ tup c3 c j n e ∈ z

/-- The pair may be used at a step. -/
def StepsF (w t c0 c1 c2 c3 z n v p q : ZFSet.{u}) : Prop :=
  tup c0 p v c0 c0 ∈ z ∧ tup c0 q v c0 c0 ∈ z ∧ tup c1 n p c0 c0 ∈ z ∧ tup c1 n q c0 c0 ∈ z ∧
    ∀ j ∈ n, tup c2 v j c0 c0 ∈ z →
      (ClashF w t c3 z j p q ∨ BlockedF w t c0 c3 z j p ∨ BlockedF w t c0 c3 z j q)

/-- The pair is the chosen one. -/
def NextF (w t c0 c1 c2 c3 r j1 j2 z n v p q : ZFSet.{u}) : Prop :=
  (StepsF w t c0 c1 c2 c3 z n v p q ∧ ∀ p' ∈ w, ∀ q' ∈ w, StepsF w t c0 c1 c2 c3 z n v p' q' →
    ZFSet.pair (ZFSet.pair p q) (ZFSet.pair p' q') ∈ r) ∨
  (∀ p' ∈ w, ∀ q' ∈ w, ¬ StepsF w t c0 c1 c2 c3 z n v p' q') ∧ p = j1 ∧ q = j2

/-- The number may belong to the sequence. -/
def FitsF (w t c0 c3 z y j b : ZFSet.{u}) : Prop :=
  (∀ n ∈ w, ∀ d ∈ t, tup c3 b j n d ∈ z → ZFSet.pair n d ∈ y) ∧ ¬ BlockedF w t c0 c3 z j b

/-- The graph of the computation. -/
def CompF (V : Set ZFSet.{u}) (w t c0 c1 c2 c3 r j1 j2 F k a j z y x : ZFSet.{u}) : Prop :=
  ∃ g ∈ V, ZFSet.IsFunc w w g ∧ ZFSet.pair k a ∈ g ∧
    (∀ i ∈ w, k ⊆ i → ∀ v ∈ w, ZFSet.pair i v ∈ g → ∀ p ∈ w, ∀ q ∈ w,
      NextF w t c0 c1 c2 c3 r j1 j2 z i v p q →
        (FitsF w t c0 c3 z y j q → ZFSet.pair (insert i i) q ∈ g) ∧
        (¬ FitsF w t c0 c3 z y j q → ZFSet.pair (insert i i) p ∈ g)) ∧
    ∀ i ∈ w, i ∈ x ↔ i ∈ F ∨ k ⊆ i ∧ ∃ v ∈ w, ZFSet.pair i v ∈ g ∧ ∃ p ∈ w, ∃ q ∈ w,
      NextF w t c0 c1 c2 c3 r j1 j2 z i v p q ∧ FitsF w t c0 c3 z y j q

theorem uniform_blocked : Uniform.{u} fun _ _ ρ ↦
    BlockedF (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) := by
  unfold BlockedF tup
  uform_auto

theorem uniform_clash : Uniform.{u} fun _ _ ρ ↦
    ClashF (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) := by
  unfold ClashF tup
  uform_auto

theorem uniform_steps : Uniform.{u} fun _ _ ρ ↦
    StepsF (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) (ρ 10) := by
  unfold StepsF tup
  uform_auto [uniform_blocked, uniform_clash]

theorem uniform_next : Uniform.{u} fun _ _ ρ ↦
    NextF (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) (ρ 10) (ρ 11) (ρ 12)
      (ρ 13) := by
  unfold NextF
  uform_auto [uniform_steps]

theorem uniform_fits : Uniform.{u} fun _ _ ρ ↦
    FitsF (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) := by
  unfold FitsF tup
  uform_auto [uniform_blocked]

theorem uniform_comp : Uniform.{u} fun V _ ρ ↦
    CompF V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) (ρ 10) (ρ 11) (ρ 12)
      (ρ 13) (ρ 14) (ρ 15) := by
  unfold CompF
  uform_auto [uniform_next, uniform_fits]

/-! ### The meaning of the formula -/

theorem ball_nat {Q : ZFSet.{u} → Prop} : (∀ n ∈ ZFSet.omega, Q n) ↔ ∀ n : ℕ, Q (zfNat n) :=
  ⟨fun h n ↦ h _ (zfNat_mem_omega n), fun h n hn ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.1 hn
    exact h n⟩

theorem bex_nat {Q : ZFSet.{u} → Prop} : (∃ n ∈ ZFSet.omega, Q n) ↔ ∃ n : ℕ, Q (zfNat n) :=
  ⟨fun ⟨n, hn, h⟩ ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.1 hn
    exact ⟨n, h⟩, fun ⟨n, h⟩ ↦ ⟨_, zfNat_mem_omega n, h⟩⟩

theorem ball_lt {Q : ZFSet.{u} → Prop} {m : ℕ} :
    (∀ n ∈ zfNat m, Q n) ↔ ∀ n : ℕ, n < m → Q (zfNat n) :=
  ⟨fun h n hn ↦ h _ (zfNat_mem_iff.2 hn), fun h n hn ↦ by
    obtain ⟨n, hn', rfl⟩ := mem_zfNat_nat_iff.1 hn
    exact h n hn'⟩

theorem bex_lt {Q : ZFSet.{u} → Prop} {m : ℕ} :
    (∃ n ∈ zfNat m, Q n) ↔ ∃ n : ℕ, n < m ∧ Q (zfNat n) :=
  ⟨fun ⟨n, hn, h⟩ ↦ by
    obtain ⟨n, hn', rfl⟩ := mem_zfNat_nat_iff.1 hn
    exact ⟨n, hn', h⟩, fun ⟨n, hn, h⟩ ↦ ⟨_, zfNat_mem_iff.2 hn, h⟩⟩

variable {z y x : ZFSet.{u}} {F : Finset ℕ} {i j k a b c n v p q : ℕ}

theorem blocked_iff : BlockedF ZFSet.omega (zfNat 2) (zfNat 0) (zfNat 3) z (zfNat j) (zfNat b) ↔
    (layout z).Blocked j b := by
  simp only [BlockedF, ball_nat, bex_nat, ball_lt]
  rfl

theorem clash_iff : ClashF ZFSet.omega (zfNat 2) (zfNat 3) z (zfNat j) (zfNat b) (zfNat c) ↔
    (layout z).Clash j b c := by
  simp only [ClashF, bex_nat, bex_lt, ne_eq, zfNat_injective.eq_iff]
  constructor
  · rintro ⟨n, d, hd, e, he, h, h1, h2⟩
    exact ⟨n, d, e, hd, he, h, h1, h2⟩
  · rintro ⟨n, d, e, hd, he, h, h1, h2⟩
    exact ⟨n, d, hd, e, he, h, h1, h2⟩

theorem steps_iff : StepsF ZFSet.omega (zfNat 2) (zfNat 0) (zfNat 1) (zfNat 2) (zfNat 3) z
    (zfNat n) (zfNat v) (zfNat p) (zfNat q) ↔ ((n, v), p, q) ∈ (layout z).steps := by
  simp only [StepsF, ball_lt, blocked_iff, clash_iff]
  rfl

/-- The order of the codes of pairs of natural numbers. -/
def pairLe : ZFSet.{u} := ZFSet.sep (fun s ↦ ∃ v v' : ℕ × ℕ, Coded.enc v ≤ Coded.enc v' ∧
    s = ZFSet.pair (ZFSet.pair (en v.1) (en v.2)) (ZFSet.pair (en v'.1) (en v'.2)))
  (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) (ZFSet.prod ZFSet.omega ZFSet.omega))

theorem mem_pairLe {m l : ℕ} : ZFSet.pair (ZFSet.pair (zfNat p) (zfNat q))
    (ZFSet.pair (zfNat m) (zfNat l)) ∈ pairLe.{u} ↔ Coded.enc (p, q) ≤ Coded.enc (m, l) := by
  have hw (n : ℕ) := zfNat_mem_omega.{u} n
  rw [pairLe, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, ⟨p', q'⟩, ⟨m', l'⟩, h, he⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.1 he
    obtain ⟨h3, h4⟩ := ZFSet.pair_inj.1 h1
    obtain ⟨h5, h6⟩ := ZFSet.pair_inj.1 h2
    obtain rfl : p = p' := en_injective h3
    obtain rfl : q = q' := en_injective h4
    obtain rfl : m = m' := en_injective h5
    obtain rfl : l = l' := en_injective h6
    exact h
  · intro h
    exact ⟨ZFSet.pair_mem_prod.2 ⟨ZFSet.pair_mem_prod.2 ⟨hw p, hw q⟩,
      ZFSet.pair_mem_prod.2 ⟨hw m, hw l⟩⟩, (p, q), (m, l), h, rfl⟩

theorem pairLe_mem : pairLe.{u} ∈ V := by
  have hw := omega_mem (M := V)
  have h0 : Term V (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
  have h1 : Term V (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 1)) := .ofDef (.var 1)
  have a1 := DefTerm.en h0.fst
  have a2 := DefTerm.en h0.snd
  have b1 := DefTerm.en h1.fst
  have b2 := DefTerm.en h1.snd
  refine sep_mem_of_definable ?_ (prod_mem (prod_mem hw hw) (prod_mem hw hw))
  exact ex_coded (ex_coded (.and (Term.le (.enc h1) (.enc h0)) (by zfdef [a1, a2, b1, b2])))

/-- The pair chosen if there is no admissible one. -/
def junk : ℕ × ℕ := Coded.dec 0

theorem eq_least_iff {S : Set (ℕ × ℕ)} {v : ℕ × ℕ} : least S = v ↔
    (v ∈ S ∧ ∀ v' ∈ S, Coded.enc v ≤ Coded.enc v') ∨ (∀ v', v' ∉ S) ∧ v = junk := by
  have hmin {v'} (h : v' ∈ S) : Coded.enc (least S) ≤ Coded.enc v' := by
    rw [least, Coded.enc_dec]
    exact Nat.sInf_le ⟨v', h, rfl⟩
  have hinj {v v' : ℕ × ℕ} (h : Coded.enc v = Coded.enc v') : v = v' := by
    rw [← Coded.dec_enc v, h, Coded.dec_enc]
  rcases S.eq_empty_or_nonempty with rfl | hS
  · have h0 : least (∅ : Set (ℕ × ℕ)) = junk := by simp [least, junk]
    rw [h0]
    simp [eq_comm]
  · have h := least_mem hS
    constructor
    · rintro rfl
      exact .inl ⟨h, fun _ ↦ hmin⟩
    · rintro (⟨hv, hle⟩ | ⟨hn, -⟩)
      · exact hinj (le_antisymm (hmin hv) (hle _ h))
      · exact (hn _ h).elim

theorem next_iff : NextF ZFSet.omega (zfNat 2) (zfNat 0) (zfNat 1) (zfNat 2) (zfNat 3) pairLe
    (zfNat junk.1) (zfNat junk.2) z (zfNat n) (zfNat v) (zfNat p) (zfNat q) ↔
      (layout z).next (n, v) = (p, q) := by
  rw [Layout.next, eq_least_iff]
  simp only [NextF, ball_nat, steps_iff, mem_pairLe, zfNat_injective.eq_iff, Prod.forall,
    Set.mem_ofPred_eq, Prod.ext_iff]

theorem fits_iff : FitsF ZFSet.omega (zfNat 2) (zfNat 0) (zfNat 3) z y (zfNat j) (zfNat b) ↔
    (layout z).Fits (digits y) j b := by
  simp only [FitsF, ball_nat, ball_lt, blocked_iff]
  rfl

theorem insert_nat (n : ℕ) : insert (zfNat.{u} n) (zfNat n) = zfNat (n + 1) := rfl

/-- The sequence used in the computation, as a function on the natural numbers. -/
def track (z y : ZFSet.{u}) (j k a : ℕ) : ZFSet.{u} :=
  ZFSet.pairSep (fun i v ↦ ∃ l, de ℕ i = k + l ∧ de ℕ v = (layout z).back (digits y) j k a l ∨
    de ℕ i < k ∧ de ℕ v = a) ZFSet.omega ZFSet.omega

theorem mem_track : ZFSet.pair (zfNat i) (zfNat v) ∈ track z y j k a ↔
    (∃ l, i = k + l ∧ v = (layout z).back (digits y) j k a l) ∨ i < k ∧ v = a := by
  have hd (n : ℕ) : de ℕ (zfNat.{u} n) = n := de_en (α := ℕ) n
  rw [track, pair_mem_pairSep, hd, hd, and_iff_right (zfNat_mem_omega i),
    and_iff_right (zfNat_mem_omega v), exists_or, exists_const]

theorem track_mem (hz : z ∈ V) (hy : y ∈ V) : track z y j k a ∈ V := by
  have h1 : STerm V fun _ : ℕ → ZFSet.{u} ↦ digits y := by
    have hv : Term V (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
    have h1 := DefTerm.en hv.fst
    have h2 := DefTerm.en hv.snd
    exact .setOf (by zfdef [h1, h2])
  have hl : Term V (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 0)) := .ofDef (.var 0)
  have hi : Term V (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 1)) := .ofDef (.var 1)
  have hv : Term V (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 2)) := .ofDef (.var 2)
  refine pairSep_mem ?_ omega_mem omega_mem
  exact ex_coded (.or (.and (Term.eq hi (.add (.const k) hl)) (Term.eq hv
    ((layout_in (.const hz)).back h1 (.const j) (.const k) (.const a) hl)))
      (.and (Term.lt hi (.const k)) (Term.eq hv (.const a))))

theorem track_func : ZFSet.IsFunc ZFSet.omega ZFSet.omega (track z y j k a) := by
  refine ⟨fun s hs ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨b, hb, c, hc, rfl, -⟩ := ZFSet.mem_pairSep.1 hs
    exact ZFSet.pair_mem_prod.2 ⟨hb, hc⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.1 hi
  have huniq {c} (hc : ZFSet.pair (zfNat i) c ∈ track z y j k a) : ∃ v, c = zfNat v := by
    obtain ⟨v, rfl⟩ := mem_omega_iff.1 (pair_mem_pairSep.1 hc).2.1
    exact ⟨v, rfl⟩
  by_cases h : i < k
  · refine ⟨zfNat a, mem_track.2 (.inr ⟨h, rfl⟩), fun c hc ↦ ?_⟩
    obtain ⟨v, rfl⟩ := huniq hc
    rcases mem_track.1 hc with ⟨l, h', -⟩ | ⟨-, rfl⟩
    exacts [by omega, rfl]
  · obtain ⟨l, rfl⟩ := Nat.exists_eq_add_of_le (not_lt.1 h)
    refine ⟨_, mem_track.2 (.inl ⟨l, rfl, rfl⟩), fun c hc ↦ ?_⟩
    obtain ⟨v, rfl⟩ := huniq hc
    rcases mem_track.1 hc with ⟨l', h', rfl⟩ | ⟨h', -⟩
    · rw [Nat.add_left_cancel h']
    · omega

/-- The formula with its fixed parameters. -/
def Comp (V : Set ZFSet.{u}) (j k a : ℕ) (F : Finset ℕ) (z y x : ZFSet.{u}) : Prop :=
  CompF V ZFSet.omega (zfNat 2) (zfNat 0) (zfNat 1) (zfNat 2) (zfNat 3) pairLe (zfNat junk.1)
    (zfNat junk.2) (st (F : Set ℕ)) (zfNat k) (zfNat a) (zfNat j) z y x

theorem nat_mem_st : zfNat.{u} i ∈ st (F : Set ℕ) ↔ i ∈ F := en_mem_st (α := ℕ)

open Classical in
theorem back_succ (L : Layout) (Y : Set (ℕ × ℕ)) (j k a l : ℕ) : L.back Y j k a (l + 1) =
    if L.Fits Y j (L.next (k + l, L.back Y j k a l)).2 then (L.next (k + l, L.back Y j k a l)).2
      else (L.next (k + l, L.back Y j k a l)).1 := rfl

theorem mem_recover (L : Layout) (Y : Set (ℕ × ℕ)) : i ∈ L.recover Y j k a F ↔
    i ∈ F ∨ ∃ l, i = k + l ∧ L.Fits Y j (L.next (k + l, L.back Y j k a l)).2 :=
  or_congr_right (exists_congr fun _ ↦ and_comm)

theorem comp_of_recover (hz : z ∈ V) (hy : y ∈ V)
    (h : (layout z).recover (digits y) j k a F = rd ℕ x) : Comp V j k a F z y x := by
  have htr {l v : ℕ} : ZFSet.pair (zfNat (k + l)) (zfNat v) ∈ track z y j k a ↔
      v = (layout z).back (digits y) j k a l := by
    rw [mem_track]
    constructor
    · rintro (⟨l', h', rfl⟩ | ⟨h', -⟩)
      · rw [Nat.add_left_cancel h']
      · omega
    · rintro rfl
      exact .inl ⟨l, rfl, rfl⟩
  refine ⟨track z y j k a, track_mem hz hy, track_func, mem_track.2 (.inl ⟨0, rfl, rfl⟩), ?_, ?_⟩
  · simp only [ball_nat, zfNat_subset_iff, next_iff, fits_iff, insert_nat]
    intro i hi v hv p q hn
    obtain ⟨l, rfl⟩ := Nat.exists_eq_add_of_le hi
    obtain rfl := htr.1 hv
    have hb := back_succ (layout z) (digits y) j k a l
    rw [hn] at hb
    rw [add_assoc, htr, htr, hb]
    exact ⟨fun h ↦ (ite_eq_left h).symm, fun h ↦ (ite_eq_right h).symm⟩
  · simp only [ball_nat, bex_nat, zfNat_subset_iff, next_iff, fits_iff, nat_mem_st]
    intro i
    change i ∈ rd ℕ x ↔ _
    rw [← h, mem_recover]
    refine or_congr_right ⟨?_, ?_⟩
    · rintro ⟨l, rfl, hf⟩
      exact ⟨Nat.le_add_right _ _, _, htr.2 rfl, _, _, rfl, hf⟩
    · rintro ⟨hi, v, hv, p, q, hn, hf⟩
      obtain ⟨l, rfl⟩ := Nat.exists_eq_add_of_le hi
      obtain rfl := htr.1 hv
      exact ⟨l, rfl, by rwa [hn]⟩

omit [TransitiveModel V] in
theorem Comp.recover (h : Comp V j k a F z y x) :
    (layout z).recover (digits y) j k a F = rd ℕ x := by
  obtain ⟨g, -, hg, h0, hs, hx⟩ := h
  simp only [ball_nat, bex_nat, zfNat_subset_iff, next_iff, fits_iff, nat_mem_st,
    insert_nat] at hs hx
  have hfn := isFunction_of_isFunc hg
  have hb (l : ℕ) :
      ZFSet.pair (zfNat (k + l)) (zfNat ((layout z).back (digits y) j k a l)) ∈ g := by
    induction l with
    | zero => exact h0
    | succ l ih =>
      have hl := hs (k + l) (Nat.le_add_right _ _) _ ih _ _ rfl
      rw [back_succ]
      split_ifs with hf
      exacts [hl.1 hf, hl.2 hf]
  ext i
  change _ ↔ zfNat i ∈ x
  rw [hx, mem_recover]
  refine or_congr_right ⟨?_, ?_⟩
  · rintro ⟨l, rfl, hf⟩
    exact ⟨Nat.le_add_right _ _, _, hb l, _, _, rfl, hf⟩
  · rintro ⟨hi, v, hv, p, q, hn, hf⟩
    obtain ⟨l, rfl⟩ := Nat.exists_eq_add_of_le hi
    obtain rfl : v = _ := zfNat_injective (hfn.2 _ _ _ hv (hb l))
    exact ⟨l, rfl, by rwa [hn]⟩

theorem comp_iff (hz : z ∈ V) (hy : y ∈ V) : Comp V j k a F z y x ↔
    (layout z).recover (digits y) j k a F = rd ℕ x :=
  ⟨Comp.recover, comp_of_recover hz hy⟩

/-- A computed set is given by the formula with suitable parameters. -/
theorem exists_comp (hz : z ∈ V) (hy : y ∈ V) (h : Recovers z y (rd ℕ x)) :
    ∃ j k a F, Comp V j k a F z y x := by
  obtain ⟨j, k, a, F, h⟩ := h
  exact ⟨j, k, a, F, comp_of_recover hz hy h⟩

omit [TransitiveModel V] in
/-- The set is determined by the other arguments. -/
theorem Comp.unique {x' : ZFSet.{u}} (h : Comp V j k a F z y x) (h' : Comp V j k a F z y x')
    (n : ℕ) : zfNat n ∈ x ↔ zfNat n ∈ x' := by
  have he := h.recover.symm.trans h'.recover
  exact Set.ext_iff.1 he n

end Formula

assert_standard_axioms Formula.comp_iff

end TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Project
