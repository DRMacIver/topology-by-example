/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Basic

/-!
# Bounded formulas for the basic notions of set theory

Explicit `Δ₀` formulas for inclusion, the empty set, pairs, successors, transitive sets, ordinals
and functions, and the matching closure rules for definable predicates.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-! ### Concrete `Δ₀` Formulas for Basic Set-Theoretic Predicates -/

namespace ZFFormula

/-- `v_i ⊆ v_j`, i.e. `∀ x ∈ v_i, x ∈ v_j`. -/
def subset (i j : ℕ) : ZFFormula :=
  ball i (.mem 0 (j + 1))

theorem isDelta0_subset (i j : ℕ) : IsDelta0Formula (subset i j) :=
  .ball i (.mem 0 (j + 1))

theorem realize_subset {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {i j : ℕ} {ρ : ℕ → ZFSet.{u}} (hi : ρ i ∈ M) :
    Realize M (subset i j) ρ ↔ ρ i ⊆ ρ j := by
  rw [subset, realize_ball_of_transitive hM hi]
  rfl

/-- `v_i = ∅`, i.e. `∀ x ∈ v_i, ⊥`. -/
def isEmpty (i : ℕ) : ZFFormula :=
  ball i bot

theorem isDelta0_isEmpty (i : ℕ) : IsDelta0Formula (isEmpty i) :=
  .ball i .bot

theorem realize_isEmpty {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {i : ℕ} {ρ : ℕ → ZFSet.{u}} (hi : ρ i ∈ M) :
    Realize M (isEmpty i) ρ ↔ ρ i = ∅ := by
  rw [isEmpty, realize_ball_of_transitive hM hi]
  simp [realize_bot, ZFSet.eq_empty]

/-- `v_u = {v_x, v_y}`. -/
def isUPair (x y u : ℕ) : ZFFormula :=
  .and (.and (.mem x u) (.mem y u))
    (ball u ((ZFFormula.eq 0 (x + 1)).or (ZFFormula.eq 0 (y + 1))))

theorem isDelta0_isUPair (x y u : ℕ) : IsDelta0Formula (isUPair x y u) :=
  .and (.and (.mem x u) (.mem y u)) (.ball u (.or (.eq 0 (x + 1)) (.eq 0 (y + 1))))

theorem realize_isUPair {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {x y u : ℕ} {ρ : ℕ → ZFSet.{u}} (hu : ρ u ∈ M) :
    Realize M (isUPair x y u) ρ ↔ ρ u = ({ρ x, ρ y} : ZFSet.{u}) := by
  rw [isUPair, realize_and, realize_and, realize_mem, realize_mem,
    realize_ball_of_transitive hM hu]
  simp only [realize_or, realize_eq, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨⟨hx, hy⟩, hall⟩
    ext z
    rw [ZFSet.mem_pair]
    exact ⟨hall z, by rintro (rfl | rfl) <;> assumption⟩
  · intro h
    rw [ZFSet.ext_iff] at h
    exact ⟨⟨(h _).mpr (ZFSet.mem_pair.mpr (Or.inl rfl)),
      (h _).mpr (ZFSet.mem_pair.mpr (Or.inr rfl))⟩,
      fun z hz => ZFSet.mem_pair.mp ((h z).mp hz)⟩

/-- `v_s = {v_x}`. -/
def isSingleton (x s : ℕ) : ZFFormula :=
  isUPair x x s

theorem isDelta0_isSingleton (x s : ℕ) : IsDelta0Formula (isSingleton x s) :=
  isDelta0_isUPair x x s

theorem realize_isSingleton {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {x s : ℕ} {ρ : ℕ → ZFSet.{u}} (hs : ρ s ∈ M) :
    Realize M (isSingleton x s) ρ ↔ ρ s = ({ρ x} : ZFSet.{u}) := by
  rw [isSingleton, realize_isUPair hM hs, ZFSet.pair_eq_singleton]

/-- `v_p = ZFSet.pair v_x v_y = { {v_x}, {v_x, v_y} }`. -/
def isPair (x y p : ℕ) : ZFFormula :=
  .and
    (bex p (isSingleton (x + 1) 0))
    (.and
      (bex p (isUPair (x + 1) (y + 1) 0))
      (ball p ((isSingleton (x + 1) 0).or (isUPair (x + 1) (y + 1) 0))))

theorem isDelta0_isPair (x y p : ℕ) : IsDelta0Formula (isPair x y p) :=
  .and (.bex p (isDelta0_isSingleton _ _))
    (.and (.bex p (isDelta0_isUPair _ _ _))
      (.ball p (.or (isDelta0_isSingleton _ _) (isDelta0_isUPair _ _ _))))

theorem realize_isPair {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {x y p : ℕ} {ρ : ℕ → ZFSet.{u}} (hp : ρ p ∈ M) :
    Realize M (isPair x y p) ρ ↔ ρ p = ZFSet.pair (ρ x) (ρ y) := by
  rw [isPair, realize_and, realize_and, realize_bex_of_transitive hM hp,
    realize_bex_of_transitive hM hp, realize_ball_of_transitive hM hp]
  have h1 : ∀ z ∈ ρ p, Realize M (isSingleton (x + 1) 0) (envCons z ρ) ↔ z = {ρ x} :=
    fun z hz => realize_isSingleton hM (hM hp hz)
  have h2 : ∀ z ∈ ρ p, Realize M (isUPair (x + 1) (y + 1) 0) (envCons z ρ) ↔ z = {ρ x, ρ y} :=
    fun z hz => realize_isUPair hM (hM hp hz)
  constructor
  · rintro ⟨⟨a, ha, ha'⟩, ⟨b, hb, hb'⟩, hall⟩
    rw [h1 a ha] at ha'
    rw [h2 b hb] at hb'
    ext z
    simp only [ZFSet.pair, ZFSet.mem_pair]
    constructor
    · intro hz
      have h' := hall z hz
      rw [realize_or, h1 z hz, h2 z hz] at h'
      exact h'
    · rintro (rfl | rfl)
      · exact ha' ▸ ha
      · exact hb' ▸ hb
  · intro heq
    refine ⟨⟨{ρ x}, ?_, ?_⟩, ⟨{ρ x, ρ y}, ?_, ?_⟩, ?_⟩
    · rw [heq, ZFSet.pair]; exact ZFSet.mem_pair.mpr (Or.inl rfl)
    · rw [h1 _ (by rw [heq, ZFSet.pair]; exact ZFSet.mem_pair.mpr (Or.inl rfl))]
    · rw [heq, ZFSet.pair]; exact ZFSet.mem_pair.mpr (Or.inr rfl)
    · rw [h2 _ (by rw [heq, ZFSet.pair]; exact ZFSet.mem_pair.mpr (Or.inr rfl))]
    · intro z hz
      rw [realize_or, h1 z hz, h2 z hz]
      rw [heq, ZFSet.pair, ZFSet.mem_pair] at hz
      exact hz

/-- `v_y = insert v_x v_x` (ordinal successor). -/
def isSucc (x y : ℕ) : ZFFormula :=
  .and (.mem x y)
    (.and (subset x y)
      (ball y ((ZFFormula.eq 0 (x + 1)).or (ZFFormula.mem 0 (x + 1)))))

theorem isDelta0_isSucc (x y : ℕ) : IsDelta0Formula (isSucc x y) :=
  .and (.mem x y) (.and (isDelta0_subset x y) (.ball y (.or (.eq 0 (x + 1)) (.mem 0 (x + 1)))))

theorem realize_isSucc {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {x y : ℕ} {ρ : ℕ → ZFSet.{u}} (hx : ρ x ∈ M) (hy : ρ y ∈ M) :
    Realize M (isSucc x y) ρ ↔ ρ y = insert (ρ x) (ρ x) := by
  rw [isSucc, realize_and, realize_and, realize_mem, realize_subset hM hx,
    realize_ball_of_transitive hM hy]
  simp only [realize_or, realize_eq, realize_mem, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨hxy, hsub, hall⟩
    ext z
    rw [ZFSet.mem_insert_iff]
    exact ⟨hall z, fun h => h.elim (fun h => h ▸ hxy) (fun h => hsub h)⟩
  · intro h
    rw [ZFSet.ext_iff] at h
    exact ⟨(h _).mpr (ZFSet.mem_insert_iff.mpr (Or.inl rfl)),
      fun z hz => (h z).mpr (ZFSet.mem_insert_iff.mpr (Or.inr hz)),
      fun z hz => ZFSet.mem_insert_iff.mp ((h z).mp hz)⟩

/-- `ZFSet.IsTransitive v_x`: every element of `v_x` is a subset of `v_x`. -/
def isTransitive (x : ℕ) : ZFFormula :=
  ball x (subset 0 (x + 1))

theorem isDelta0_isTransitive (x : ℕ) : IsDelta0Formula (isTransitive x) :=
  .ball x (isDelta0_subset 0 (x + 1))

theorem realize_isTransitive {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {x : ℕ} {ρ : ℕ → ZFSet.{u}} (hx : ρ x ∈ M) :
    Realize M (isTransitive x) ρ ↔ ZFSet.IsTransitive (ρ x) := by
  rw [isTransitive, realize_ball_of_transitive hM hx]
  refine forall_congr' fun y => imp_congr_right fun hy => ?_
  exact realize_subset hM (hM hx hy)

/-- `ZFSet.IsOrdinal v_x`: transitive set of transitive sets. -/
def isOrdinal (x : ℕ) : ZFFormula :=
  .and (isTransitive x) (ball x (isTransitive 0))

theorem isDelta0_isOrdinal (x : ℕ) : IsDelta0Formula (isOrdinal x) :=
  .and (isDelta0_isTransitive x) (.ball x (isDelta0_isTransitive 0))

theorem realize_isOrdinal {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {x : ℕ} {ρ : ℕ → ZFSet.{u}} (hx : ρ x ∈ M) :
    Realize M (isOrdinal x) ρ ↔ ZFSet.IsOrdinal (ρ x) := by
  rw [isOrdinal, realize_and, realize_isTransitive hM hx, realize_ball_of_transitive hM hx,
    ZFSet.isOrdinal_iff_forall_mem_isTransitive]
  refine and_congr_right fun _ => forall_congr' fun y => imp_congr_right fun hy => ?_
  exact realize_isTransitive hM (hM hx hy)

/-- `ZFSet.IsFunc v_a v_b v_f`: `v_f` is a ZFC function from `v_a` to `v_b`. -/
def isFunc (a b f : ℕ) : ZFFormula :=
  .and
    (ball f (bex (a + 1) (bex (b + 2) (isPair 1 0 2))))
    (ball a
      (bex (b + 1)
        (.and
          (bex (f + 2) (isPair 2 1 0))
          (ball (b + 2)
            ((bex (f + 3) (isPair 3 1 0)).imp (.eq 0 1))))))

theorem isDelta0_isFunc (a b f : ℕ) : IsDelta0Formula (isFunc a b f) :=
  .and
    (.ball f (.bex _ (.bex _ (isDelta0_isPair _ _ _))))
    (.ball a (.bex _ (.and (.bex _ (isDelta0_isPair _ _ _))
      (.ball _ (.imp (.bex _ (isDelta0_isPair _ _ _)) (.eq 0 1))))))

theorem realize_isFunc {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {a b f : ℕ} {ρ : ℕ → ZFSet.{u}} (ha : ρ a ∈ M) (hb : ρ b ∈ M) (hf : ρ f ∈ M) :
    Realize M (isFunc a b f) ρ ↔ ZFSet.IsFunc (ρ a) (ρ b) (ρ f) := by
  rw [isFunc, realize_and, realize_ball_of_transitive hM hf, realize_ball_of_transitive hM ha]
  unfold ZFSet.IsFunc
  have hsub : (∀ z ∈ ρ f, Realize M (bex (a + 1) (bex (b + 2) (isPair 1 0 2))) (envCons z ρ)) ↔
      ρ f ⊆ ZFSet.prod (ρ a) (ρ b) := by
    refine forall_congr' fun z => imp_congr_right fun hz => ?_
    rw [realize_bex_of_transitive hM (by simpa using ha), ZFSet.mem_prod]
    refine exists_congr fun x => and_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hM (by simpa using hb)]
    refine exists_congr fun y => and_congr_right fun _ => ?_
    exact realize_isPair hM (hM hf hz)
  rw [hsub]
  refine and_congr_right fun hfp => forall_congr' fun x => imp_congr_right fun hx => ?_
  rw [realize_bex_of_transitive hM (by simpa using hb)]
  constructor
  · rintro ⟨w, _, hconj⟩
    rw [realize_and, realize_bex_of_transitive hM (by simpa using hf),
      realize_ball_of_transitive hM (by simpa using hb)] at hconj
    obtain ⟨⟨p, hpf, hp⟩, huniq⟩ := hconj
    rw [realize_isPair hM (hM hf hpf)] at hp
    simp only [envCons_zero, envCons_succ] at hp
    have hxw : ZFSet.pair x w ∈ ρ f := hp ▸ hpf
    refine ⟨w, hxw, fun w' hxw' => ?_⟩
    have hw'b : w' ∈ ρ b := (ZFSet.pair_mem_prod.mp (hfp hxw')).2
    have h' := huniq w' hw'b
    rw [realize_imp, realize_bex_of_transitive hM (by simpa using hf), realize_eq] at h'
    exact h' ⟨ZFSet.pair x w', hxw', (realize_isPair hM (hM hf hxw')).mpr rfl⟩
  · rintro ⟨w, hxw, huniq⟩
    have hwb : w ∈ ρ b := (ZFSet.pair_mem_prod.mp (hfp hxw)).2
    refine ⟨w, hwb, ?_⟩
    rw [realize_and, realize_bex_of_transitive hM (by simpa using hf),
      realize_ball_of_transitive hM (by simpa using hb)]
    refine ⟨⟨ZFSet.pair x w, hxw, (realize_isPair hM (hM hf hxw)).mpr rfl⟩, fun w' _ => ?_⟩
    rw [realize_imp, realize_bex_of_transitive hM (by simpa using hf), realize_eq]
    rintro ⟨p, hpf, hp⟩
    rw [realize_isPair hM (hM hf hpf)] at hp
    simp only [envCons_zero, envCons_succ] at hp
    rw [hp] at hpf
    exact huniq w' hpf

end ZFFormula

/-! ### `Delta0Pred` and `DefinablePred` Combinators for Concrete Predicates -/

namespace Delta0Pred

variable {M : Set ZFSet.{u}}

theorem subset (hM : IsTransitiveClass M) (hne : M.Nonempty) (i j : ℕ) :
    Delta0Pred M (fun ρ => ρ i ⊆ ρ j) := by
  obtain ⟨c, hc⟩ := hne
  refine ⟨ZFFormula.subset (2 * i) (2 * j), fun _ => c, isDelta0_subset _ _, fun _ => hc,
    fun ρ hρ => ?_⟩
  rw [realize_subset hM (by simpa using hρ i)]
  simp

theorem isEmpty (hM : IsTransitiveClass M) (hne : M.Nonempty) (i : ℕ) :
    Delta0Pred M (fun ρ => ρ i = ∅) := by
  obtain ⟨c, hc⟩ := hne
  refine ⟨ZFFormula.isEmpty (2 * i), fun _ => c, isDelta0_isEmpty _, fun _ => hc, fun ρ hρ => ?_⟩
  rw [realize_isEmpty hM (by simpa using hρ i)]
  simp

theorem isUPair (hM : IsTransitiveClass M) (hne : M.Nonempty) (x y u : ℕ) :
    Delta0Pred M (fun ρ => ρ u = ({ρ x, ρ y} : ZFSet.{u})) := by
  obtain ⟨c, hc⟩ := hne
  refine ⟨ZFFormula.isUPair (2 * x) (2 * y) (2 * u), fun _ => c, isDelta0_isUPair _ _ _,
    fun _ => hc, fun ρ hρ => ?_⟩
  rw [realize_isUPair hM (by simpa using hρ u)]
  simp

theorem isPair (hM : IsTransitiveClass M) (hne : M.Nonempty) (x y p : ℕ) :
    Delta0Pred M (fun ρ => ρ p = ZFSet.pair (ρ x) (ρ y)) := by
  obtain ⟨c, hc⟩ := hne
  refine ⟨ZFFormula.isPair (2 * x) (2 * y) (2 * p), fun _ => c, isDelta0_isPair _ _ _,
    fun _ => hc, fun ρ hρ => ?_⟩
  rw [realize_isPair hM (by simpa using hρ p)]
  simp

theorem isSucc (hM : IsTransitiveClass M) (hne : M.Nonempty) (x y : ℕ) :
    Delta0Pred M (fun ρ => ρ y = insert (ρ x) (ρ x)) := by
  obtain ⟨c, hc⟩ := hne
  refine ⟨ZFFormula.isSucc (2 * x) (2 * y), fun _ => c, isDelta0_isSucc _ _, fun _ => hc,
    fun ρ hρ => ?_⟩
  rw [realize_isSucc hM (by simpa using hρ x) (by simpa using hρ y)]
  simp

theorem isTransitive (hM : IsTransitiveClass M) (hne : M.Nonempty) (x : ℕ) :
    Delta0Pred M (fun ρ => ZFSet.IsTransitive (ρ x)) := by
  obtain ⟨c, hc⟩ := hne
  refine ⟨ZFFormula.isTransitive (2 * x), fun _ => c, isDelta0_isTransitive _, fun _ => hc,
    fun ρ hρ => ?_⟩
  rw [realize_isTransitive hM (by simpa using hρ x)]
  simp

theorem isOrdinal (hM : IsTransitiveClass M) (hne : M.Nonempty) (x : ℕ) :
    Delta0Pred M (fun ρ => ZFSet.IsOrdinal (ρ x)) := by
  obtain ⟨c, hc⟩ := hne
  refine ⟨ZFFormula.isOrdinal (2 * x), fun _ => c, isDelta0_isOrdinal _, fun _ => hc,
    fun ρ hρ => ?_⟩
  rw [realize_isOrdinal hM (by simpa using hρ x)]
  simp

theorem isFunc (hM : IsTransitiveClass M) (hne : M.Nonempty) (a b f : ℕ) :
    Delta0Pred M (fun ρ => ZFSet.IsFunc (ρ a) (ρ b) (ρ f)) := by
  obtain ⟨c, hc⟩ := hne
  refine ⟨ZFFormula.isFunc (2 * a) (2 * b) (2 * f), fun _ => c, isDelta0_isFunc _ _ _,
    fun _ => hc, fun ρ hρ => ?_⟩
  rw [realize_isFunc hM (by simpa using hρ a) (by simpa using hρ b) (by simpa using hρ f)]
  simp

/-- `ZFSet.pair (ρ x) (ρ y) ∈ ρ r` is `Δ₀`. -/
theorem pair_mem (hM : IsTransitiveClass M) (hne : M.Nonempty) (x y r : ℕ) :
    Delta0Pred M (fun ρ => ZFSet.pair (ρ x) (ρ y) ∈ ρ r) := by
  have h : Delta0Pred M (fun ρ => ∃ p ∈ ρ r, p = ZFSet.pair (ρ x) (ρ y)) :=
    bex hM r (isPair hM hne (x + 1) (y + 1) 0)
  exact h.of_iff fun ρ _ => ⟨fun ⟨p, hp, hpeq⟩ => hpeq ▸ hp, fun hp => ⟨_, hp, rfl⟩⟩

/-- `ZFSet.pair (ρ x) (ρ y) ∈ c` for a fixed constant `c ∈ M` is `Δ₀`. -/
theorem pair_mem_const (hM : IsTransitiveClass M) (hne : M.Nonempty) {c : ZFSet.{u}}
    (hc : c ∈ M) (x y : ℕ) :
    Delta0Pred M (fun ρ => ZFSet.pair (ρ x) (ρ y) ∈ c) := by
  have h : Delta0Pred M (fun ρ => ∃ p ∈ c, p = ZFSet.pair (ρ x) (ρ y)) :=
    bex_const hM hc (isPair hM hne (x + 1) (y + 1) 0)
  exact h.of_iff fun ρ _ => ⟨fun ⟨p, hp, hpeq⟩ => hpeq ▸ hp, fun hp => ⟨_, hp, rfl⟩⟩

end Delta0Pred

end TopologyByExample.Forcing
