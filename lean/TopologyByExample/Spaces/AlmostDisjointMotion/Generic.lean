/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlmostDisjointMotion.Approximation
import Mathlib.Tactic

/-!
# Sets that are not permuted

A permutation that is not given by a group element sends some set on a prescribed schedule to a set
that is not a translate of it. The set is the union of a generic sequence of approximations, and it
is compatible with the motions of one of the two colours.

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

variable {G X : Type} [Group G] [MulAction G X] {Φ : Relative G X} {P : Plan Φ}
  {H K : Subgroup G} {B : Set ℕ} {r : Label} {i : Bool} {c d e : Approx P r B i}
  {h : Equiv.Perm X} {g k : G}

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

/-- The approximation without decided points. -/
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

/-- The permutation is not given by an element of the group. -/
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

/-- The approximation ensures that the motions exchanging `a` and `b` fix all points of the image of
the set under `k`, unless one of the two points belongs to the image. -/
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

/-- The properties of a set constructed on one schedule. -/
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

end Schedules

end

end TopologyByExample.AlmostDisjointMotion
