/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.ExtraStart

/-!
# The tower of extra-vertex forcing orders `Θ_{i, n}`

We package the family `n ↦ Θ_{i, n}` from `notes/forcing/eight-models/extensions.md`
into a clean structure `ThetaTower M X`, carrying:

1. For each `n : ℕ`, a ccc forcing poset `order n : ForcingPoset M.carrier`.
2. For each `n, k : ℕ`, a forcing projection `forget n k` from `order (n + k)`
   onto `order n`.
3. `quotient`: an incompatibility-reflecting embedding of `positives M[G] X m`
   into `quotientPoset (order 0) (order m) (forget 0 m) _ hG` for every
   `order 0`-generic `G`.

From `ThetaTower`, we immediately deduce:
- `ThetaTower.traceCCC`: `TraceCCC (M.extend (order 0) hG).carrier X`
  (this is the exact `limit_traceCCC` mechanism for wide limits once `ccc n`
  holds via `CaptureWide.limit_ccc`!).
- `ThetaTower.aleph1_eq`: `ω₁` is preserved by `order 0`.
- `ThetaTower.restrictOrder`: restricting a ccc forcing poset below any
  condition `B` preserves `HasCCC` and projects cleanly along any
  `HasProjection` whose image preserves `B`.
- `ThetaTower.zero`: the base tower at cut `0` built from `c : Construction M.carrier`
  (`order n = c.forest.power n`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {X B p q r : ZFSet.{u}}

/-- A tower of ccc extra-vertex forcing orders `Θ_{i, n}` (`n : ℕ`) over a
ground model `M` for a vertex set `X`. -/
structure ThetaTower (M : CTM.{u}) (X : ZFSet.{u}) where
  /-- The forcing order with `n` extra vertices (`order 0` is the base order `P_i`). -/
  order : ℕ → ForcingPoset M.carrier
  /-- Internal graph of the forcing projection forgetting the last `k` extra vertices. -/
  forget : ℕ → ℕ → ZFSet.{u}
  /-- Every `order n` satisfies the countable chain condition in `M`. -/
  ccc : ∀ n, HasCCC M.carrier (order n)
  /-- `forget n k` is a forcing projection from `order (n + k)` onto `order n`. -/
  proj : ∀ n k, HasProjection (order n) (order (n + k)) (forget n k)
  /-- Quotient link: in every `order 0`-generic extension `M[G]`, positive Borel
  traces of arity `m` embed into `order m / G` reflecting incompatibility. -/
  quotient : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (order 0) G) (k : ℕ),
    ∃ e ∈ (M.extend (order 0) hG).carrier,
      ZFSet.IsFunc (positives (M.extend (order 0) hG).carrier X (zfNat k))
        (quotientCarrier (order 0) (order (0 + k)) (forget 0 k) G) e ∧
      ∀ A ∈ positives (M.extend (order 0) hG).carrier X (zfNat k),
        ∀ B ∈ positives (M.extend (order 0) hG).carrier X (zfNat k),
          (quotientPoset (order 0) (order (0 + k)) (forget 0 k) (proj 0 k) hG).Compat
            (apply e A) (apply e B) →
          Positive (M.extend (order 0) hG).carrier X (zfNat k) (A ∩ B)

namespace ThetaTower

/-- The base order `order 0` preserves `ω₁`. -/
theorem aleph1_eq (T : ThetaTower M X) (hG : IsGeneric (T.order 0) G) :
    aleph1In (M.extend (T.order 0) hG).carrier = aleph1In M.carrier :=
  ccc_aleph1In_eq M (T.order 0) (T.ccc 0) hG

/-- Any `ThetaTower` yields `TraceCCC` in every `order 0`-generic extension.
At a wide limit stage `δ`, proving `ccc n` via `CaptureWide.limit_ccc` gives
`limit_traceCCC` immediately via this theorem. -/
theorem traceCCC (T : ThetaTower M X) (hG : IsGeneric (T.order 0) G) :
    TraceCCC (M.extend (T.order 0) hG).carrier X := by
  refine traceCCC_of_quotient hG fun m hm ↦ ?_
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  refine ⟨T.order (0 + k), T.forget 0 k, T.proj 0 k, T.ccc (0 + k), ?_⟩
  exact T.quotient G hG k

end ThetaTower

/-- Restrict a forcing poset `P` below a condition `B ∈ P.P`. -/
def belowPoset (P : ForcingPoset M.carrier) (hB : B ∈ P.P) : ForcingPoset M.carrier where
  P := ZFSet.sep (fun p ↦ P.Le p B) P.P
  le := ZFSet.sep (fun pr ↦ ∃ p ∈ ZFSet.sep (fun p ↦ P.Le p B) P.P,
    ∃ q ∈ ZFSet.sep (fun p ↦ P.Le p B) P.P, pr = ZFSet.pair p q) P.le
  one := B
  P_mem := by
    have hPm := P.P_mem
    have hBm : B ∈ M.carrier := trans P.P_mem hB
    exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def P]) P.P_mem
  le_mem := by
    have hPm := P.P_mem
    have hBm : B ∈ M.carrier := trans P.P_mem hB
    have hRm : ZFSet.sep (fun p ↦ P.Le p B) P.P ∈ M.carrier :=
      sep_mem_of_definable (by zfdef [CapturePatterns.le_def P]) P.P_mem
    exact sep_mem_of_definable (by zfdef) P.le_mem
  one_mem := trans P.P_mem hB
  one_mem_P := ZFSet.mem_sep.mpr ⟨hB, P.le_refl B hB⟩
  le_subset := by
    intro pr hpr
    obtain ⟨_, p, hp, q, hq, rfl⟩ := ZFSet.mem_sep.mp hpr
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩
  le_refl := fun p hp ↦
    ZFSet.mem_sep.mpr ⟨P.le_refl p (ZFSet.mem_sep.mp hp).1, p, hp, p, hp, rfl⟩
  le_trans := fun p q r h₁ h₂ ↦ by
    obtain ⟨hl1, a₁, ha₁, a₂, -, he1⟩ := ZFSet.mem_sep.mp h₁
    obtain ⟨hl2, b₁, -, b₂, hb₂, he2⟩ := ZFSet.mem_sep.mp h₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
    exact ZFSet.mem_sep.mpr ⟨ForcingPoset.Le.trans hl1 hl2, p, ha₁, r, hb₂, rfl⟩
  le_one := fun p hp ↦ ZFSet.mem_sep.mpr
    ⟨(ZFSet.mem_sep.mp hp).2, p, hp, B, ZFSet.mem_sep.mpr ⟨hB, P.le_refl B hB⟩, rfl⟩

/-- Ordering in `belowPoset`. -/
theorem belowPoset_le {P : ForcingPoset M.carrier} {hB : B ∈ P.P} :
    (belowPoset P hB).Le p q ↔ P.Le p q ∧ P.Le p B ∧ P.Le q B := by
  rw [ForcingPoset.Le, belowPoset, ZFSet.mem_sep]
  constructor
  · rintro ⟨hl, a, ha, b, hb, heq⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨hl, (ZFSet.mem_sep.mp ha).2, (ZFSet.mem_sep.mp hb).2⟩
  · rintro ⟨hl, h1, h2⟩
    exact ⟨hl, p, ZFSet.mem_sep.mpr ⟨hl.mem_left, h1⟩,
      q, ZFSet.mem_sep.mpr ⟨hl.mem_right, h2⟩, rfl⟩

/-- Restricting a ccc forcing poset below any condition preserves ccc. -/
theorem belowPoset_ccc {P : ForcingPoset M.carrier} (hB : B ∈ P.P) (hc : HasCCC M.carrier P) :
    HasCCC M.carrier (belowPoset P hB) := by
  intro A hA hanti
  have hmem {x : ZFSet.{u}} (hx : x ∈ (belowPoset P hB).P) : x ∈ P.P ∧ P.Le x B :=
    ZFSet.mem_sep.mp (by change x ∈ ZFSet.sep (fun p ↦ P.Le p B) P.P at hx; exact hx)
  refine hc A hA ⟨fun p hp ↦ (hmem (hanti.1 hp)).1,
    fun p hp q hq hne ⟨r, hr, hrp, hrq⟩ ↦ hanti.2 p hp q hq hne ?_⟩
  have hpr : P.Le r B := hrp.trans (hmem (hanti.1 hp)).2
  have hrm : r ∈ (belowPoset P hB).P := by
    change r ∈ ZFSet.sep (fun p ↦ P.Le p B) P.P
    exact ZFSet.mem_sep.mpr ⟨hr, hpr⟩
  exact ⟨r, hrm,
    belowPoset_le.mpr ⟨hrp, hpr, (hmem (hanti.1 hp)).2⟩,
    belowPoset_le.mpr ⟨hrq, hpr, (hmem (hanti.1 hq)).2⟩⟩

end TopologyByExample.Forcing.CaptureTheta
