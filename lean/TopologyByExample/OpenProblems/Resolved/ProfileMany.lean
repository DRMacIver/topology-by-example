/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import Mathlib.Tactic
import Mathlib.Topology.Spectral.Prespectral
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Spaces.AlmostDisjointMotion.Extend
import all TopologyByExample.OpenProblems.Resolved.MotionSpace
import all TopologyByExample.Spaces.AlmostDisjointMotion.Rigid
import all TopologyByExample.OpenProblems.Resolved.ProfileMotions
import all TopologyByExample.OpenProblems.Resolved.ProfileNoncompact
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Theorems.TorsionLocalOrbits
import TopologyByExample.Theorems.PrespectralHomeomorphisms

/-!
# Uncountable periodic homeomorphism groups from commuting involutions

At each level of a scheduled construction, allow one more motion commuting with all preceding
ones. Infinite products of these motions give uncountably many homeomorphisms. In the converse
direction, comparing complementary schedules forces every homeomorphism to be a pointwise
limit of permutations with a common exponent.

The construction of transpositions adapts the corresponding argument in `MotionFrame`,
written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function Filter Topology TopologicalSpace
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Resolved.Motion

open TopologyByExample.AlmostDisjointMotion
open Schedules
noncomputable section

variable {G X : Type} [Group G] [MulAction G X] {Φ : Relative G X}

def Extra (Φ : Relative G X) : Prop :=
  ∀ n (E : Set X), E.Finite → ∃ s : G, Φ.ret n s = 1 ∧ s ≠ 1 ∧ s * s = 1 ∧
    (∀ g ∈ Φ.lev n, Commute s g) ∧ ∀ x ∈ E, s • x = x

namespace Marked

theorem at_zero (g : Lim) : ret 0 g = 1 ∨ ret 0 g = flip := by
  have h : ∀ p : Equiv.Perm Bool, p = 1 ∨ p = Equiv.swap false true := by
    intro p
    have hn := p.injective.ne (show false ≠ true by decide)
    cases e : p false <;> cases f : p true
    · exact absurd (e.trans f.symm) hn
    · left; ext b; cases b <;> simp [e, f]
    · right; ext b; cases b <;> simp [e, f]
    · exact absurd (e.trans f.symm) hn
  rcases h (g.val 0) with h' | h'
  · exact .inl (eq_of_lev (follows_cut 0 g) (one_mem _) h')
  · exact .inr (eq_of_lev (follows_cut 0 g) (show flip ∈ lev 0 from follows_cut _ _) h')

theorem pair_exists (n : ℕ) (E : Set Points) (hE : E.Finite) :
    ∃ a ∉ E, ∃ b ∉ E, a ≠ b ∧ ∀ g ∈ lev n,
      (g • a = a ∧ g • b = b) ∨ (g • a = b ∧ g • b = a) := by
  have hf : flip ∈ lev n := lev_mono (Nat.zero_le n) (show flip ∈ lev 0 from follows_cut _ _)
  obtain ⟨a, ha, hs⟩ := exists_stabilizer n (lev n ⊓ (ret 0).ker) inf_le_left inf_le_right _
    (hE.union (hE.smul_set (a := flip⁻¹)))
  have hne : a ≠ flip • a := (free a).symm
  refine ⟨a, fun h ↦ ha (.inl h), flip • a, fun h ↦ ha (.inr ?_), hne, ?_⟩
  · exact mem_smul_set_iff_inv_smul_mem.2 (by rwa [inv_inv])
  have horb (g : Lim) (hg : g ∈ lev n) : g • a = a ∨ g • a = flip • a := by
    rcases at_zero g with h | h
    · exact .inl ((hs g hg).2 ⟨hg, h⟩)
    right
    have hm := mul_mem (inv_mem hf) hg
    have he : ret 0 (flip⁻¹ * g) = 1 := by
      rw [map_mul, map_inv, h, show ret 0 flip = flip from frame.ret_eq 0 flip
        (follows_cut _ _), inv_mul_cancel]
    have he' := (hs _ hm).2 ⟨hm, he⟩
    rwa [mul_smul, inv_smul_eq_iff] at he'
  intro g hg
  have hn := (MulAction.injective g).ne hne
  have hb := horb _ (mul_mem hg hf)
  rw [mul_smul] at hb
  rcases horb _ hg with h | h <;> rcases hb with h' | h'
  · exact absurd (h.trans h'.symm) hn
  · exact .inl ⟨h, h'⟩
  · exact .inr ⟨h, h'⟩
  · exact absurd (h.trans h'.symm) hn

theorem extra : Extra frame := by
  classical
  intro n E hE
  obtain ⟨a, ha, b, hb, hab, hpair⟩ := pair_exists n E hE
  obtain ⟨N, ⟨hnN, ⟨x, hx, rfl⟩, ⟨y, hy, rfl⟩⟩, hN⟩ := (((eventually_ge_atTop n).and
    ((eventually_born a).and (eventually_born b))).and
      ((hE.eventually_all).2 fun p _ ↦ eventually_born p)).exists
  let σ : Equiv.Perm (Pt N) := Equiv.swap (x N) (y N)
  let t : Lim := ⟨jump N σ, fun _ ↦ rfl, N + 1, follows_jump N σ⟩
  have ht (z : ∀ n, Pt n) (hz : Stays N z) (w : ∀ n, Pt n) (hw : Stays N w)
      (h : σ (z N) = w N) : t • Points.mk z ⟨N, hz⟩ = .mk w ⟨N, hw⟩ := by
    rw [smul_mk]
    refine (mk_eq_iff (stays_act (follows_jump N σ) (hz.mono N.le_succ))
      (hw.mono N.le_succ)).2 ?_
    rw [hz N le_rfl, hw N le_rfl, act_old, perm_jump, h]
  have ht' : t ∈ lev (N + 1) := follows_jump _ _
  have he : t.val N = 1 := jump_eq_one _ le_rfl
  have hp : perm N (t.val (N + 1)) = σ := perm_jump _ _
  refine ⟨t, Subtype.ext (funext (cut_jump hnN σ)), ?_, ?_, ?_, ?_⟩
  · intro e
    have h := ht x hx y hy (Equiv.swap_apply_left _ _)
    rw [e, one_smul] at h
    exact hab h
  · apply eq_of_lev (mul_mem ht' ht') (one_mem _)
    change t.val (N + 1) * t.val (N + 1) = 1
    apply gr_ext
    · rw [map_mul, map_one, t.property.1, he, one_mul]
    · rw [map_mul, map_one, hp]
      exact Equiv.swap_mul_self _ _
  · intro g hg
    have hg' := lev_mono hnN hg
    have hg'' := lev_mono N.le_succ hg'
    apply eq_of_lev (mul_mem ht' hg'') (mul_mem hg'' ht')
    change t.val (N + 1) * g.val (N + 1) = g.val (N + 1) * t.val (N + 1)
    apply gr_ext
    · rw [map_mul, map_mul, t.property.1, he, one_mul, mul_one]
    · rw [map_mul, map_mul, hp, hg' N le_rfl]
      unfold σ
      rw [Equiv.mul_swap_eq_swap_mul]
      have ax := stays_act hg' hx
      have ay := stays_act hg' hy
      rcases hpair _ hg with ⟨h, k⟩ | ⟨h, k⟩
      · rw [show act N (g.val N) (x N) = x N from (mk_eq_iff ax hx).1 h,
          show act N (g.val N) (y N) = y N from (mk_eq_iff ay hy).1 k]
      · rw [show act N (g.val N) (x N) = y N from (mk_eq_iff ax hy).1 h,
          show act N (g.val N) (y N) = x N from (mk_eq_iff ay hx).1 k, Equiv.swap_comm]
  · intro p hp
    obtain ⟨z, hz, rfl⟩ := hN p hp
    refine ht z hz z hz (Equiv.swap_apply_of_ne_of_ne (fun h ↦ ha ?_) fun h ↦ hb ?_)
    · rwa [(mk_eq_iff hx hz).2 h.symm]
    · rwa [(mk_eq_iff hy hz).2 h.symm]

end Marked

namespace Many

def core (Φ : Relative G X) : Relative (Φ.ret 0).ker X where
  lev n := (Φ.lev n).comap (Φ.ret 0).ker.subtype
  ret n := ((Φ.ret n).comp (Φ.ret 0).ker.subtype).codRestrict (Φ.ret 0).ker fun g ↦ by
    change Φ.ret 0 (Φ.ret n g.val) = 1
    rw [Φ.ret_ret 0 n (Nat.zero_le n)]
    exact g.property
  mono _ _ h _ hg := Φ.mono h hg
  fin n := (Φ.fin n).preimage (Subtype.val_injective.injOn)
  exh g := Φ.exh g
  ret_mem _ _ := Φ.ret_mem _ _
  ret_eq _ _ hg := Subtype.ext (Φ.ret_eq _ _ hg)
  ret_ret _ _ h _ := Subtype.ext (Φ.ret_ret _ _ h _)
  rich n H hl _ E hf := by
    have hl' : H.map (Φ.ret 0).ker.subtype ≤ Φ.lev n := (Subgroup.map_le_iff_le_comap).2 hl
    have hk : H.map (Φ.ret 0).ker.subtype ≤ (Φ.ret 0).ker := by
      rintro _ ⟨g, -, rfl⟩
      exact g.property
    obtain ⟨x, hx, hp⟩ := Φ.rich n _ hl' hk E hf
    refine ⟨x, hx, fun g hg ↦ (hp g.val hg).trans ?_⟩
    constructor
    · rintro ⟨k, hk, he⟩
      exact (show k = g from Subtype.ext he) ▸ hk
    · exact fun h ↦ ⟨g, h, rfl⟩
  swap E hf a ha b hb n := by
    obtain ⟨t, ht, he, hs⟩ := Φ.swap E hf a ha b hb n
    have hk : Φ.ret 0 t = 1 := by
      rw [← Φ.ret_ret 0 n (Nat.zero_le n), ht, map_one]
    exact ⟨⟨t, hk⟩, Subtype.ext ht, he, hs⟩

theorem core_zero (Φ : Relative G X) (g : (Φ.ret 0).ker) : (core Φ).ret 0 g = 1 :=
  Subtype.ext g.property

theorem core_extra (he : Extra Φ) : Extra (core Φ) := by
  intro n E hf
  obtain ⟨s, hs, hn, h2, hc, hf⟩ := he n E hf
  have hk : Φ.ret 0 s = 1 := by
    rw [← Φ.ret_ret 0 n (Nat.zero_le n), hs, map_one]
  exact ⟨⟨s, hk⟩, Subtype.ext hs, fun h ↦ hn (congrArg Subtype.val h), Subtype.ext h2,
    fun g hg ↦ Subtype.ext (hc g.val hg).eq, hf⟩


variable {P : Plan Φ} {s : ℕ → G} {r : Label} {B : Set ℕ} {i : Bool}
  {h : Equiv.Perm X}

def Limited (P : Plan Φ) (N : ℕ) (g : G) : Prop := ∀ n ≥ N, g ∈ P.band n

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

theorem system [Countable X] :
    ∃ 𝒟 E, Protected Φ 𝒟 E ∧ Reserved P E ∧ (∀ D ∈ 𝒟, Quiet s D) ∧
      ∀ k : Equiv.Perm X, (∀ D ∈ 𝒟, k '' D ∈ 𝒟) → Admissible P k := by
  refine select_system P _ _ (bad_exists hs) ?_ (quiet_translate hs)
  intro h hh r B hB
  obtain ⟨i, c, hc⟩ := beginAt hs r hB hh
  obtain ⟨d, hd, hj⟩ := shifts_extend hs c
  obtain ⟨D, hD, hk, hf⟩ := candidateFrom hB d fun e he ↦ hc e (hd.trans he)
  exact ⟨D, hD, hk, hj.mono fun _ h ↦ hf _ h⟩


/-! ### Infinite subproducts -/

open Classical in
def prod (s : ℕ → G) (B : Set ℕ) : ℕ → G
  | 0 => 1
  | j + 1 => if j ∈ B then prod s B j * s j else prod s B j

theorem prod_lev (B : Set ℕ) (n : ℕ) : prod s B n ∈ Φ.lev (P.L n) := by
  induction n with
  | zero => exact one_mem _
  | succ n ih =>
    have h := Φ.mono (P.strict (Nat.lt_succ_self n)).le ih
    rw [prod]
    split
    · exact mul_mem h (hs.lev _)
    · exact h

theorem prod_involution (B : Set ℕ) (n : ℕ) : prod s B n * prod s B n = 1 := by
  induction n with
  | zero => simp [prod]
  | succ n ih =>
    rw [prod]
    split
    · rw [← mul_assoc, mul_assoc _ (s n), (hs.comm n _ (prod_lev hs B n)).eq,
        ← mul_assoc, ih, one_mul, hs.sq]
    · exact ih

omit hs in
theorem prod_act (s : ℕ → G) (B : Set ℕ) {x : X} {N : ℕ} (hx : ∀ j ≥ N, s j • x = x) :
    ∀ᶠ m in atTop, prod s B m • x = prod s B N • x := by
  filter_upwards [eventually_ge_atTop N] with m hm
  induction m, hm using Nat.le_induction with
  | base => rfl
  | succ m hm ih =>
    rw [prod]
    split
    · rwa [mul_smul, hx m hm]
    · exact ih

theorem quiet_small {𝒟 : Set (Set X)} {C : Set X} (hd : ∀ D ∈ 𝒟, Quiet s D)
    (hc : Small 𝒟 C) : Quiet s C := by
  obtain ⟨F, W, hF, hW, h1, rfl⟩ := hc
  filter_upwards [hF.eventually_all.2 fun x _ ↦ hs.points x,
    hW.eventually_all.2 fun D hD ↦ hd D (h1 hD)] with j hj hj'
  rintro x (hx | ⟨D, hD, hx⟩)
  · exact hj _ hx
  · exact hj' _ hD _ hx

theorem uncountable [t : TopologicalSpace X] {𝒟 : Set (Set X)} {E : Set X}
    (hn : ∀ n, s n ≠ 1) (H : Protected Φ 𝒟 E) (he : Reserved P E)
    (hd : ∀ D ∈ 𝒟, Quiet s D) (ht : t = newTopology 𝒟 E ⊥) :
    ¬CountableHomeomorphismGroup X := by
  classical
  have point (B : Set ℕ) (x : X) : ∃ y, ∀ᶠ m in atTop, prod s B m • x = y := by
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hs.points x)
    exact ⟨_, prod_act s B hN⟩
  choose f hf using point
  have value (B : Set ℕ) {x : X} {N : ℕ} (hx : ∀ j ≥ N, s j • x = x) :
      f B x = prod s B N • x := by
    obtain ⟨m, hm, hm'⟩ := ((hf B x).and (prod_act s B hx)).exists
    exact hm.symm.trans hm'
  have hinv (B : Set ℕ) : Involutive (f B) := by
    intro x
    obtain ⟨m, hm, hm'⟩ := ((hf B x).and (hf B (f B x))).exists
    rw [← hm', ← hm, ← mul_smul, prod_involution hs, one_smul]
  have hi : Invariant Φ ⊥ := fun _ _ _ _ ↦ by simp
  have hcont (B : Set ℕ) : Continuous (f B) := by
    refine continuous_def.2 fun U hU ↦ isOpen_iff_forall_mem_open.2 fun x hx ↦ ?_
    obtain ⟨C, A, hC, hA, hnot, hsub⟩ :=
      cover ht hU.isClosed_compl (x := f B x) (notMem_compl_iff.2 hx)
    obtain ⟨N, hN⟩ := eventually_atTop.1 (quiet_small hs hd hC)
    have agree (y : X) (hy : y ∈ C ∪ A) : f B y = prod s B N • y := by
      refine value B fun j hj ↦ ?_
      rcases hy with hy | hy
      · exact hN j hj _ hy
      · exact quiet_reserve hs he y (hA.1 hy) j
    have hclosed : IsClosed (f B '' (C ∪ A)) := by
      rw [image_congr agree]
      exact closed_moved H ht hi _ hC hA
    refine ⟨_, ?_, hclosed.isOpen_compl, ?_⟩
    · exact fun y hy ↦ notMem_compl_iff.1 fun h ↦ hy ⟨f B y, hsub h, hinv B y⟩
    · rintro ⟨y, hy, rfl⟩
      exact hnot (by rwa [hinv B y])
  let w (B : Set ℕ) : X ≃ₜ X :=
    ⟨⟨f B, f B, hinv B, hinv B⟩, hcont B, hcont B⟩
  have inj : Injective w := by
    intro B C heq
    have eq (n : ℕ) : prod s B n = prod s C n := by
      obtain ⟨x, hx, hfree⟩ := P.rich n ⊥ bot_le bot_le
      have h1 : f B x = f C x := congrArg (fun a : X ≃ₜ X ↦ a x) heq
      rw [value B (marker hs n hx), value C (marker hs n hx)] at h1
      have h2 := (hfree _ (mul_mem (inv_mem (prod_lev hs B n)) (prod_lev hs C n))).1
      exact (inv_mul_eq_one.mp (Subgroup.mem_bot.1
        (h2 (by rw [mul_smul, ← h1, inv_smul_smul]))))
    ext n
    have he := eq (n + 1)
    by_cases hb : n ∈ B <;> by_cases hc : n ∈ C
    · exact iff_of_true hb hc
    · simp only [prod, ite_eq_left hb, ite_eq_right hc, eq n, mul_eq_left] at he
      exact absurd he (hn n)
    · simp only [prod, ite_eq_right hb, ite_eq_left hc, eq n, eq_comm (a := prod s C n),
        mul_eq_left] at he
      exact absurd he (hn n)
    · exact iff_of_false hb hc
  intro h
  have := h.out
  have hle : Cardinal.mk (Set ℕ) ≤ Cardinal.aleph0 := by
    have := inj.countable
    exact Cardinal.mk_le_aleph0
  rw [Cardinal.mk_set_nat] at hle
  exact Cardinal.aleph0_lt_continuum.not_ge hle


omit hs

def Example (X : Type) [TopologicalSpace X] (C : Prop) : Prop :=
  StronglyTwoHomogeneousSpace X ∧ TorsionHomeomorphismGroup X ∧ ¬CompactSpace X ∧
  ¬T2Space X ∧ T1Space X ∧ ¬CountableHomeomorphismGroup X ∧ CompactOpenHomeoGroup X ∧
  (HomeomorphismFixedPointProperty X ↔ C) ∧ StronglyLocallyHomogeneousSpace X ∧
  ¬CountableDenseHomogeneousSpace X

theorem example_of_frame [Countable X] (hext : Extra Φ) (C : Prop)
    (hfix : C → ∀ g, Φ.ret 0 g = 1) (hfree : ¬C → ∃ g : G, ∀ x : X, g • x ≠ x) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Example Y C := by
  obtain ⟨P, s, hs, hn⟩ := planWith Φ (· ≠ 1) hext
  obtain ⟨𝒟, E, H, he, hd, hper⟩ := system hs
  let t := newTopology 𝒟 E ⊥
  have ht : t = newTopology 𝒟 E ⊥ := rfl
  have hi : Invariant Φ ⊥ := fun _ _ _ _ ↦ by simp
  have ok (f : X ≃ₜ X) : Admissible P f.toEquiv :=
    hper f.toEquiv fun _ hD ↦ image_member H ht f hD
  have htor : TorsionHomeomorphismGroup X := ⟨fun f ↦ torsion hs (ok f)⟩
  have : PrespectralSpace X := prespectral H ht rfl
  refine ⟨X, t, two_transitive H ht hi, htor, ?_, not_t2 H ht,
    ⟨fun x ↦ closed_old ht (small_of_finite _ (finite_singleton x))⟩,
    uncountable hs hn H he hd ht, compactOpen_of_prespectral_torsion,
    ⟨?_, fun hc ↦ ⟨fun f ↦ fixed hs (hfix hc) (ok f)⟩⟩, slh H ht hi, not_cdh H ht⟩
  · intro h
    have he : Thin E ⊥ E := ⟨subset_rfl, by simp⟩
    exact H.inf (by simpa using thin_compact ht he isCompact_univ)
  · intro hh
    by_contra hc
    obtain ⟨g, hg⟩ := hfree hc
    obtain ⟨x, hx⟩ := hh.out (moved H ht hi g)
    exact hg x hx

open HomeomorphismProfiles HomeoGroups

/-- **TBE-OP-6329.** Infinite subproducts give an uncountable periodic group.
The initial transposition has no fixed points. -/
public theorem op6329 : HomeomorphismProfile00001111101101001001000 := by
  obtain ⟨X, t, a, b, c, d, e, f, g, h, i, j⟩ :=
    example_of_frame Marked.extra False False.elim fun _ ↦ ⟨Marked.flip, Marked.free⟩
  exact ⟨X, t, a, b, c, d, e, f, g, h.mp, i, j⟩

assert_standard_axioms op6329

/-- **TBE-OP-6349.** Restriction to the first kernel gives the fixed point property. -/
public theorem op6349 : HomeomorphismProfile00001111101111001001000 := by
  obtain ⟨X, t, a, b, c, d, e, f, g, h, i, j⟩ :=
    example_of_frame (core_extra Marked.extra) True (fun _ ↦ core_zero _) fun h ↦
      absurd trivial h
  exact ⟨X, t, a, b, c, d, e, f, g, h.mpr trivial, i, j⟩

assert_standard_axioms op6349

/-- **TBE-OP-6611.** Adjoin two isolated points to the example without HFPP. -/
public theorem op6611 : HomeomorphismProfile00001100001101001000000 := by
  obtain ⟨X, t, h2, htor, hk, ht, h1, hh, hc, hf, hl, hcd⟩ := op6329
  have : SeparableSpace X := by
    by_contra hn
    exact hcd ⟨fun A _ h d _ _ ↦ (hn ⟨⟨A, h, d⟩⟩).elim⟩
  have : Nonempty X := not_isEmpty_iff.mp fun _ ↦ hk inferInstance
  have hi : ¬ HasIsolatedPoint X := by
    rintro ⟨x, hx⟩
    have hd : DiscreteTopology X := by
      apply discreteTopology_iff_isOpen_singleton.2
      intro y
      obtain ⟨f, he, -⟩ := (stronglyTwoHomogeneous_bihomogeneous (X := X)).out x y
      simpa [he] using f.isOpenMap _ hx
    exact ht inferInstance
  let D := Unit ⊕ Unit
  have hD : ¬ HomeomorphismFixedPointProperty D := by
    intro h
    obtain ⟨x, hx⟩ := h.out (Homeomorph.sumComm Unit Unit)
    cases x <;> cases hx
  have : FiniteHomeomorphismGroup D := finite_finiteHomeomorphismGroup
  have : TorsionHomeomorphismGroup D := finiteHomeomorphismGroup_torsionHomeomorphismGroup
  have : CompactOpenHomeoGroup D := discrete_compactOpenHomeoGroup
  have : StronglyLocallyHomogeneousSpace D := discrete_slh
  have : StronglyLocallyHomogeneousSpace (X ⊕ D) :=
    sum_slh_iff.mpr ⟨inferInstance, inferInstance⟩
  have hinv := sum_preserves_inl_of_noIso_discrete (Y := D) hi
  have htor := sum_torsion_of_inv hinv
  have hn : ¬ T2Space (X ⊕ D) := fun _ ↦ ht (IsEmbedding.inl (Y := D)).t2Space
  refine ⟨X ⊕ D, inferInstance, inferInstance, hn, fun _ ↦
    hk (IsClosedEmbedding.inl (Y := D)).compactSpace, fun _ ↦ hn inferInstance,
    fun _ ↦ hh (sum_countableHomeo_reflects (X := X) (Y := D)).1,
    ?_, htor, sum_compactOpenHomeoGroup_of_inv hinv, sum_not_homogeneous_of_inv hinv,
    finitelyManyOrbits_of_slh_torsion, slh_openOrbits, sum_not_hfpp_of_both hf hD,
    inferInstance, ?_⟩
  · intro h
    have := slh_abelian_t0_discrete (X := X ⊕ D)
    exact hn inferInstance
  · intro h
    have := separable_t1_cdh_torsion_discrete (X := X ⊕ D)
    exact hn inferInstance

assert_standard_axioms op6611

end Many

end

end TopologyByExample.OpenProblems.Resolved.Motion
