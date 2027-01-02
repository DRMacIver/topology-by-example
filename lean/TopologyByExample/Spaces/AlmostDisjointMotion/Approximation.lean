/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlmostDisjointMotion.Schedule
import Mathlib.Tactic

/-!
# Finite approximations to a set on a schedule

An approximation consists of finitely many points that are in the set, finitely many points that
have been decided, and a group fixing the chosen points. A group element that no extension of an
approximation can refute is, on the points still available, the same map as the given permutation.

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

variable {G X : Type} [Group G] [MulAction G X] {Φ : Relative G X}
  (P : Plan Φ)

/-- A subgroup that is invariant under the retractions and that fixes a point of a late stage as
soon as its retraction does. -/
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

/-- At the stages of the other colour the elements of the subgroup belong to the band. -/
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

/-- A finite approximation of a set: finitely many points are decided, some of them belong to the
set, and the elements of a subgroup fix all its points. -/
structure Approx (P : Plan Φ) (r : Label) (B : Set ℕ) (i : Bool) where
  /-- The decided points. -/
  Z : Set X
  /-- The decided points that belong to the set. -/
  E : Set X
  /-- The elements that fix all points of the set. -/
  H : Subgroup G
  /-- The stage up to which the motions have been considered. -/
  n : ℕ
  small : Z.Finite
  fin : E.Finite
  sub : E ⊆ Z
  stable : Stable P H
  color : Color P r i H
  fix : ∀ g ∈ H, ∀ x ∈ E, g • x = x

variable {r : Label} {i : Bool}

/-- The approximation `d` extends `c`. -/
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

/-- Decide that a point does not belong to the set, unless it was decided before. -/
def Approx.widen (c : Approx P r B i) (x : X) : Approx P r B i :=
  { c with
    Z := c.Z ∪ {x}
    small := c.small.union (finite_singleton _)
    sub := c.sub.trans subset_union_left }

theorem Approx.ext_widen (c : Approx P r B i) (x : X) : Extends c (c.widen x) :=
  { Extends.refl c with Z := subset_union_left }

/-- Raise the stage. -/
def Approx.lift (c : Approx P r B i) (n : ℕ) : Approx P r B i := { c with n }

theorem Approx.ext_lift (c : Approx P r B i) {n : ℕ} (hn : c.n ≤ n) :
    Extends c (c.lift n) := { Extends.refl c with n := hn }

/-- Add a point that is fixed by the subgroup. -/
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

/-- The approximation ensures that `h` does not map the set onto its image under `g`. -/
def Kills (h : Equiv.Perm X) (c : Approx P r B i) (g : G) : Prop :=
  ∃ y ∈ c.E, ∃ z ∈ c.Z, z ∉ c.E ∧ g • z = h y

/-- No extension ensures that `h` does not map the set onto its image under `g`. -/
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

/-- A bound group element agrees with the permutation at almost all possible new points. -/
structure Match (h : Equiv.Perm X) (c : Approx P r B i) (g : G) : Prop where
  bound : Bound h c g
  agree : ∃ F : Set X, F.Finite ∧ ∀ y ∈ P.pool B, y ∉ F →
    (∀ u ∈ c.H, u • y = y) → h y = g • y

/-- Every approximation has an extension that is bound to some group element. -/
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

end Schedules

end

end TopologyByExample.AlmostDisjointMotion
