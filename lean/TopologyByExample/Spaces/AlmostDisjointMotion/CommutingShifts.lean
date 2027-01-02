/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlmostDisjointMotion.Selection
import Mathlib.Tactic
public import TopologyByExample.Spaces.AlmostDisjointMotion.CommutingInvolutions

/-!
# Limits of group elements with one commuting involution per stage

The plan allows one commuting involution at each stage. Comparing the two colours of a schedule
shows that a permutation preserving the almost disjoint system is a pointwise limit of group
elements with a common exponent.

The construction of transpositions adapts the corresponding argument in `MotionFrame`,
written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver. Reorganised as a library module by Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace
open scoped Pointwise

namespace TopologyByExample.AlmostDisjointMotion

noncomputable section

namespace Many

open Schedules

variable {G X : Type} [Group G] [MulAction G X] {Φ : Relative G X}

variable {P : Plan Φ} {s : ℕ → G} {r : Label} {B : Set ℕ} {i : Bool}
  {h : Equiv.Perm X}

/-- From the stage `N` on the element belongs to all bands. -/
def Limited (P : Plan Φ) (N : ℕ) (g : G) : Prop := ∀ n ≥ N, g ∈ P.band n

/-- The permutation is a pointwise limit of group elements that are limited from a common stage
on. -/
def Admissible (P : Plan Φ) (h : Equiv.Perm X) : Prop :=
  ∃ (N : ℕ) (p : ℕ → G), (∀ᶠ m in atTop, Limited P N (p m)) ∧
    ∀ x : X, ∀ᶠ m in atTop, p m • x = h x

variable (hs : Shifts P s)
include hs

theorem on_point {N M : ℕ} {g : G} (hg : Limited P N g) (hle : N ≤ M) {x : X}
    (hx : ∀ j ≥ M, s j • x = x) : g • x = Φ.ret (P.L M) g • x := by
  have he (n : ℕ) (hn : M ≤ n) : Φ.ret (P.L n) g • x = Φ.ret (P.L M) g • x := by
    induction n, hn using Nat.le_induction with
    | base => rfl
    | succ n hn ih =>
      rcases (hs.step n g).1 (hg n (hle.trans hn)) with h | h
      · rwa [h]
      · rwa [h, mul_smul, hx n hn]
  obtain ⟨n, hn, hn'⟩ := ((P.exh g).and (eventually_ge_atTop M)).exists
  simpa only [Φ.ret_eq _ _ hn] using he n hn'

theorem marker (n : ℕ) {x : X} (hx : x ∈ P.Y n) : ∀ j ≥ n, s j • x = x := by
  intro j hj
  simpa only [one_smul] using hs.act n j hj 1 (one_mem _) x hx

theorem square {N : ℕ} {g : G} (hg : Limited P N g) : g ^ 2 = Φ.ret (P.L N) g ^ 2 := by
  have he (n : ℕ) (hn : N ≤ n) : Φ.ret (P.L n) g ^ 2 = Φ.ret (P.L N) g ^ 2 := by
    induction n, hn using Nat.le_induction with
    | base => rfl
    | succ n hn ih =>
      rcases (hs.step n g).1 (hg n hn) with h | h
      · rwa [h]
      · rw [h, (hs.comm n _ (Φ.ret_mem _ g)).symm.mul_pow, ih, pow_two (s n), hs.sq, mul_one]
  obtain ⟨n, hn, hn'⟩ := ((P.exh g).and (eventually_ge_atTop N)).exists
  simpa only [Φ.ret_eq _ _ hn] using he n hn'

theorem fixed (h₀ : ∀ g, Φ.ret 0 g = 1) (hh : Admissible P h) : ∃ x, h x = x := by
  obtain ⟨N, p, hp, he⟩ := hh
  obtain ⟨x, hx, hf⟩ := P.rich N _ le_rfl fun g _ ↦ h₀ g
  obtain ⟨m, hm, he'⟩ := (hp.and (he x)).exists
  exact ⟨x, he'.symm.trans ((on_point hs hm le_rfl (marker hs _ hx)).trans
    ((hf _ (Φ.ret_mem _ _)).2 (Φ.ret_mem _ _)))⟩

theorem torsion (hh : Admissible P h) : ∃ k : ℕ, 0 < k ∧ (h : X → X)^[k] = id := by
  obtain ⟨N, p, hp, he⟩ := hh
  have : Finite (Φ.lev (P.L N)) := (Φ.fin _).to_subtype
  let := Fintype.ofFinite (Φ.lev (P.L N))
  let k := Fintype.card (Φ.lev (P.L N))
  refine ⟨2 * k, Nat.mul_pos (by decide) Fintype.card_pos, funext fun x ↦ ?_⟩
  have step (i : ℕ) : ∀ᶠ m in atTop, p m ^ i • x = (h : X → X)^[i] x := by
    induction i with
    | zero => simp
    | succ i ih =>
      filter_upwards [ih, he ((h : X → X)^[i] x)] with m h₁ h₂
      rw [pow_succ', mul_smul, h₁, h₂, iterate_succ_apply']
  obtain ⟨m, hm, he'⟩ := (hp.and (step (2 * k))).exists
  have h1 : Φ.ret (P.L N) (p m) ^ k = 1 :=
    congrArg Subtype.val (pow_card_eq_one (x := (⟨_, Φ.ret_mem (P.L N) (p m)⟩ :
      Φ.lev (P.L N))))
  rw [← he', pow_mul, square hs hm, ← pow_mul, Nat.mul_comm, pow_mul, h1, one_pow, one_smul]
  rfl

theorem bad_exists : ∃ h : Equiv.Perm X, ¬Admissible P h := by
  classical
  obtain ⟨a, -⟩ := Φ.rich 0 ⊥ bot_le bot_le ∅ finite_empty
  obtain ⟨b, hb, -⟩ := Φ.rich 0 ⊥ bot_le bot_le _ (finite_singleton a)
  refine ⟨Equiv.swap a b, ?_⟩
  rintro ⟨N, p, hp, he⟩
  obtain ⟨M, hM⟩ := eventually_atTop.1 ((hs.points a).and ((eventually_ge_atTop N).and
    (P.avoid (toFinite ({a, b} : Set X)))))
  obtain ⟨-, hle, hd⟩ := hM M le_rfl
  obtain ⟨x, hx, hf⟩ := P.rich M ⊥ bot_le bot_le
  obtain ⟨m, hm, h₁, h₂⟩ := (hp.and ((he x).and (he a))).exists
  have hne := disjoint_left.1 hd.symm hx
  rw [Equiv.swap_apply_of_ne_of_ne (fun e ↦ hne (.inl e)) (fun e ↦ hne (.inr e)),
    on_point hs hm hle (marker hs M hx)] at h₁
  have h1 := Subgroup.mem_bot.1 ((hf _ (Φ.ret_mem _ _)).1 h₁)
  rw [on_point hs hm hle (fun j hj ↦ (hM j hj).1), h1, one_smul, Equiv.swap_apply_left] at h₂
  exact hb h₂.symm


theorem beginAt (r : Label) (hB : B.Infinite) (hh : ¬Admissible P h) :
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
  obtain ⟨a, -, v, hv⟩ := hb.choose hB (Approx.start P r B true 0)
  obtain ⟨N, hvN, huN⟩ := ((P.exh v).and (P.exh (u 0))).exists
  have mem {w : G} (hw : w ∈ Φ.lev (P.L N)) {n : ℕ} (hn : N ≤ n) : w ∈ P.band n := by
    have h1 := Φ.mono (P.strict.monotone hn) hw
    exact P.equal n w ((Φ.ret_eq _ _ (Φ.mono (P.strict (Nat.lt_succ_self n)).le h1)).trans
      (Φ.ret_eq _ _ h1).symm)
  have lim : ∀ᶠ m in atTop, Limited P N (p m) := by
    filter_upwards [key a v hv, key (d 0) (u 0) (hu 0)] with m hm hm' n hn
    by_cases h : P.color r n = true
    · simpa only [mul_inv_cancel_left] using
        mul_mem (mem huN hn) ((d 0).color n (by simp [h]) hm')
    · simpa only [mul_inv_cancel_left] using mul_mem (mem hvN hn) (a.color n h hm)
  refine hh ⟨N, p, lim, fun x ↦ ?_⟩
  obtain ⟨M, hM⟩ := eventually_atTop.1 ((eventually_ge_atTop N).and (hs.points (h x)))
  let F := (Φ.lev (P.L M) : Set G) • ({h x} : Set X)
  let c : Approx P r B true := {
    Z := F ∪ {x}
    E := {x}
    H := ⊥
    n := 0
    small := ((Φ.fin _).smul (finite_singleton _)).union (finite_singleton _)
    fin := finite_singleton _
    sub := subset_union_right
    stable := .bot P
    color := fun _ _ ↦ bot_le
    fix := fun g hg y _ ↦ by rw [Subgroup.mem_bot.1 hg, one_smul] }
  obtain ⟨c', hc, w, hw⟩ := hb.choose hB c
  filter_upwards [key c' w hw, lim] with m hm hp
  let q := (p m)⁻¹ • h x
  have hq : q ∈ F := by
    have h1 : Limited P N ((p m)⁻¹) := fun n hn ↦ inv_mem (hp n hn)
    exact ⟨_, Φ.ret_mem _ _, _, rfl, (on_point hs h1 (hM M le_rfl).1
      (fun j hj ↦ (hM j hj).2)).symm⟩
  have h1 : (w⁻¹ * p m) • q ∈ c'.E := hw.bound.mem (hc.sub rfl) (by
    rw [mul_smul, smul_inv_smul, smul_inv_smul])
  have h2 : q ∈ c'.E := by
    have h3 := c'.fix _ (inv_mem hm) _ h1
    rw [inv_smul_smul] at h3
    rwa [h3]
  have h3 : q ∈ c.E := hc.E ▸ ⟨h2, .inl hq⟩
  exact (inv_smul_eq_iff.1 (show (p m)⁻¹ • h x = x from h3)).symm

theorem shifts_extend (c : Approx P r B i) :
    ∃ d, Extends c d ∧ ∀ᶠ j in atTop, s j ∈ d.H := by
  obtain ⟨N, hN⟩ := eventually_atTop.1 ((eventually_ge_atTop c.n).and
    (c.fin.eventually_all.2 fun x _ ↦ hs.points x))
  let H := Subgroup.closure (s '' Ici N)
  have low {n j} (h : n ≤ j) : Φ.ret (P.L n) (s j) = 1 := by
    rw [← Φ.ret_ret _ _ (P.strict.monotone h), hs.ker, map_one]
  have high {n j} (h : j < n) : Φ.ret (P.L n) (s j) = s j :=
    Φ.ret_eq _ _ (Φ.mono (P.strict.monotone h) (hs.lev j))
  have stable : Stable P H := by
    refine ⟨?_, ?_, ?_⟩
    · apply (Subgroup.closure_le _).2
      rintro _ ⟨j, -, rfl⟩
      change Φ.ret 0 (s j) = 1
      rw [← Φ.ret_ret 0 _ (Nat.zero_le (P.L j)), hs.ker, map_one]
    · intro n
      have h : H ≤ H.comap (Φ.ret (P.L n)) := by
        apply (Subgroup.closure_le _).2
        rintro _ ⟨j, hj, rfl⟩
        change Φ.ret (P.L n) (s j) ∈ H
        rcases le_or_gt n j with hnj | hnj
        · rw [low hnj]; exact one_mem _
        · rw [high hnj]; exact Subgroup.subset_closure ⟨j, hj, rfl⟩
      exact fun _ hg ↦ h hg
    · refine Eventually.of_forall fun n y hy h ↦ ?_
      apply (Subgroup.closure_le _).2
      rintro _ ⟨j, hj, rfl⟩
      change s j • y = y
      rcases lt_or_ge j n with hjn | hjn
      · simpa only [high hjn] using h (s j) (Subgroup.subset_closure ⟨j, hj, rfl⟩)
      exact marker hs n hy j hjn
  have col : Color P r i H := by
    intro n _
    apply (Subgroup.closure_le _).2
    rintro _ ⟨j, -, rfl⟩
    apply (hs.step _ _).2
    rcases lt_trichotomy n j with h | rfl | h
    · exact .inl ((low h).trans (low h.le).symm)
    · right; rw [high (Nat.lt_succ_self _), hs.ker, one_mul]
    · exact .inl ((high (Nat.lt_succ_of_lt h)).trans (high h).symm)
  let d : Approx P r B i :=
    { c with
      H := c.H ⊔ H
      stable := c.stable.sup stable
      color := c.color.sup col
      fix := fun g hg y hy ↦ by
        have h : c.H ⊔ H ≤ MulAction.stabilizer G y := by
          refine sup_le (fun u hu ↦ c.fix u hu y hy) ((Subgroup.closure_le _).2 ?_)
          rintro _ ⟨j, hj, rfl⟩
          exact (hN j hj).2 y hy
        exact h hg }
  refine ⟨d, { Extends.refl c with H := le_sup_left, ret := ?_ },
    (eventually_ge_atTop N).mono fun j hj ↦
      Subgroup.mem_sup_right (Subgroup.subset_closure ⟨j, hj, rfl⟩)⟩
  have h : c.H ⊔ H ≤ c.H.comap (Φ.ret (P.L c.n)) := by
    refine sup_le (fun u hu ↦ c.stable.ret _ u hu) ((Subgroup.closure_le _).2 ?_)
    rintro _ ⟨j, hj, rfl⟩
    change Φ.ret (P.L c.n) (s j) ∈ c.H
    rw [low (hN j hj).1]
    exact one_mem _
  exact fun _ hg ↦ h hg


open Reserve

/-- Almost all of the involutions fix all points of the set. -/
def Quiet (s : ℕ → G) (D : Set X) : Prop := ∀ᶠ j in atTop, ∀ x ∈ D, s j • x = x

theorem quiet_translate (D : Set X) (hd : Quiet s D) (g : G) : Quiet s (g • D) := by
  filter_upwards [hd, P.exh g] with n hn hg
  rintro _ ⟨x, hx, rfl⟩
  rw [← mul_smul, (hs.comm _ _ hg).eq, mul_smul, hn x hx]

theorem quiet_reserve {E : Set X} (he : Reserved P E) (x : X) (hx : x ∈ E) (j : ℕ) :
    s j • x = x := by
  obtain ⟨n, y, hy, ⟨k, hk, rfl⟩, h⟩ := he x hx
  rcases le_or_gt n j with hn | hn
  · exact hs.act _ _ hn _ (Φ.mono (Nat.zero_le _) hk) _ hy
  · have ht := Φ.mono (P.strict.monotone hn) (hs.lev j)
    rw [h _ ht, ← Φ.ret_ret 0 _ (Nat.zero_le (P.L j)), hs.ker, map_one, one_smul]

/-- Admissible permutations have finite order, and they have fixed points if the first finite group
is trivial. Some permutation is not admissible. -/
theorem admissible_properties :
    (∀ h : Equiv.Perm X, Admissible P h → ∃ k : ℕ, 0 < k ∧ (h : X → X)^[k] = id) ∧
      ((∀ g, Φ.ret 0 g = 1) → ∀ h : Equiv.Perm X, Admissible P h → ∃ x, h x = x) ∧
      ∃ h : Equiv.Perm X, ¬Admissible P h :=
  ⟨fun _ ↦ torsion hs, fun h₀ _ ↦ fixed hs h₀, bad_exists hs⟩

/-- For a permutation that is not admissible there is a set on any given schedule that is not mapped
onto an image of itself under the group. -/
theorem exists_good [Countable X] (hh : ¬Admissible P h) (r : Label) (hB : B.Infinite) :
    ∃ D, Good P B r D ∧ (∀ g : G, h '' D ≠ g • D) ∧ Quiet s D := by
  obtain ⟨i, c, hc⟩ := beginAt hs r hB hh
  obtain ⟨d, hd, hj⟩ := shifts_extend hs c
  obtain ⟨D, hD, hk, hf⟩ := candidateFrom hB d fun e he ↦ hc e (hd.trans he)
  exact ⟨D, hD, hk, hj.mono fun _ h ↦ hf _ h⟩

theorem system [Countable X] :
    ∃ 𝒟 E, Protected Φ 𝒟 E ∧ Reserved P E ∧ (∀ D ∈ 𝒟, Quiet s D) ∧
      ∀ k : Equiv.Perm X, (∀ D ∈ 𝒟, k '' D ∈ 𝒟) → Admissible P k := by
  exact select_system P _ _ (bad_exists hs) (fun h hh r B hB ↦ exists_good hs hh r hB)
    (quiet_translate hs)

end Many

end

end TopologyByExample.AlmostDisjointMotion
