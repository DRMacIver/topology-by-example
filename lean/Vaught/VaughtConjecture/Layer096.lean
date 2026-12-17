/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer027
public import VaughtConjecture.Layer029
public import VaughtConjecture.Layer032
public import VaughtConjecture.Layer038
public import VaughtConjecture.Layer067
public import VaughtConjecture.Layer070
public import VaughtConjecture.Layer077
public import VaughtConjecture.Layer093

/-!
# `VaughtConjecture.Layer096`

DAG-level consolidated bundle of 5 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.OrbitBlock
section _Consolidated_001

/-! # The orbit-block witness

A `gTop 2`-witness that reproduces the grade-two replacement orbit of one value `a` on one block:
`⊥` below the block floor `ω·b`, the orbit `R₂ⁱ a` at the point `ω·b + i` of the block (with
`i` clipped at `2`), and the orbit's top `R₂² a` from the next block floor on
(`orbitBlock a b`, `witness_orbitBlock`; `a` self-visible at grade one).  This is the shape a
witness table must have at a source block carrying two labels that clause 5 couples — the proper
label `ω + 1` and a request `ω + 2` — so it is the generic piece of every level-two table of the
lift.  Constants are spliced above it at limit cuts (`witness_spliceAt`).

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-- The block floor `ω·b`. -/
noncomputable abbrev bfloor (b : ℕ) : Ordinal.{0} := Ordinal.omega0 * (b : Ordinal)

theorem bfloor_succ (b : ℕ) : bfloor (b + 1) = bfloor b + Ordinal.omega0 := by
  unfold bfloor; rw [Nat.cast_succ, mul_add_one]

theorem limitPart_bfloor (b : ℕ) : limitPart (bfloor b) = bfloor b :=
  limitPart_mul_nat b

/-- The limit part of a point of the block `[ω·b, ω·(b+1))` is the floor. -/
theorem limitPart_of_mem_block {b : ℕ} {α : Ordinal.{0}} (h1 : bfloor b ≤ α)
    (h2 : α < bfloor (b + 1)) : limitPart α = bfloor b := by
  have := limitPart_eq_of_mem_block (x := bfloor b) (q := α)
    (by rw [limitPart_bfloor]; exact h1) (by rw [limitPart_bfloor, ← bfloor_succ]; exact h2)
  rwa [limitPart_bfloor] at this

theorem mem_block_add {b i : ℕ} :
    bfloor b ≤ bfloor b + (i : Ordinal) ∧ bfloor b + (i : Ordinal) < bfloor (b + 1) := by
  refine ⟨le_self_add, ?_⟩
  rw [bfloor_succ]
  exact add_lt_add_right (Ordinal.natCast_lt_omega0 i) _

/-! ## Replacement orbits of a grade-one self-visible value -/

/-- The orbit is monotone in the offset. -/
theorem evr_mono_offset {a : ExtOrd} (ha : SelfVis 1 a) {i j : ℕ} (hij : i ≤ j) :
    extVisibilityReplace a 2 i ≤ extVisibilityReplace a 2 j := by
  rcases ExtOrd.cases a with rfl | rfl | ⟨α, rfl⟩
  · rw [extVisibilityReplace_bot, extVisibilityReplace_bot]
  · rw [extVisibilityReplace_top, extVisibilityReplace_top]
  · by_cases h : finitePart α < 2
    · rw [extVisibilityReplace_of_finitePart_lt h, extVisibilityReplace_of_finitePart_lt h,
        ofOrd_le_ofOrd]
      exact add_le_add_right (Nat.cast_le.mpr hij) _
    · rw [extVisibilityReplace_of_le_finitePart (not_lt.mp h),
        extVisibilityReplace_of_le_finitePart (not_lt.mp h)]

/-- Replacing the orbit point `R₂ʲ a` at a threshold `k ≤ 2` above `j` gives the orbit point. -/
theorem evr_evr_of_lt {a : ExtOrd} {k i j : ℕ} (hk : k ≤ 2) (hj : j < k) :
    extVisibilityReplace (extVisibilityReplace a 2 j) k i = extVisibilityReplace a 2 i := by
  rcases ExtOrd.cases a with rfl | rfl | ⟨α, rfl⟩
  · rw [extVisibilityReplace_bot, extVisibilityReplace_bot, extVisibilityReplace_bot]
  · rw [extVisibilityReplace_top, extVisibilityReplace_top, extVisibilityReplace_top]
  · by_cases h : finitePart α < 2
    · rw [extVisibilityReplace_of_finitePart_lt h, extVisibilityReplace_of_finitePart_lt h,
        extVisibilityReplace_of_finitePart_lt (by rw [finitePart_limitPart_add_nat]; exact hj),
        limitPart_limitPart_add_nat]
    · have h' := not_lt.mp h
      rw [extVisibilityReplace_of_le_finitePart h', extVisibilityReplace_of_le_finitePart h',
        extVisibilityReplace_of_le_finitePart (hk.trans h')]

/-- The orbit point `R₂ᵐ a` is fixed by replacement at thresholds `k ≤ m`, `k ≤ 2`. -/
theorem evr_evr_of_le {a : ExtOrd} {k i m : ℕ} (hk : k ≤ 2) (hkm : k ≤ m) :
    extVisibilityReplace (extVisibilityReplace a 2 m) k i = extVisibilityReplace a 2 m := by
  rcases ExtOrd.cases a with rfl | rfl | ⟨α, rfl⟩
  · rw [extVisibilityReplace_bot, extVisibilityReplace_bot]
  · rw [extVisibilityReplace_top, extVisibilityReplace_top]
  · by_cases h : finitePart α < 2
    · rw [extVisibilityReplace_of_finitePart_lt h,
        extVisibilityReplace_of_le_finitePart (by rw [finitePart_limitPart_add_nat]; exact hkm)]
    · have h' := not_lt.mp h
      rw [extVisibilityReplace_of_le_finitePart h',
        extVisibilityReplace_of_le_finitePart (hk.trans h')]

theorem evr_eq_bot_iff {a : ExtOrd} (k i : ℕ) : extVisibilityReplace a k i = ⊥ ↔ a = ⊥ := by
  constructor
  · intro h; by_contra ha; exact extVisibilityReplace_ne_bot ha k i h
  · rintro rfl; exact extVisibilityReplace_bot _ _

/-! ## The orbit-block map -/

/-- **The orbit block**: `⊥` below `ω·b`, the orbit of `a` on the block, its top above. -/
noncomputable def orbitBlock (a : ExtOrd) (b : ℕ) : ExtOrd → ExtOrd
  | ⊥ => ⊥
  | some ⊤ => extVisibilityReplace a 2 2
  | some (some α) =>
      if α < bfloor b then ⊥
      else if α < bfloor (b + 1) then extVisibilityReplace a 2 (min (finitePart α) 2)
      else extVisibilityReplace a 2 2

theorem orbitBlock_bot (a : ExtOrd) (b : ℕ) : orbitBlock a b ⊥ = ⊥ := rfl

theorem orbitBlock_top (a : ExtOrd) (b : ℕ) : orbitBlock a b ⊤ = extVisibilityReplace a 2 2 := rfl

theorem orbitBlock_of_lt (a : ExtOrd) {b : ℕ} {α : Ordinal.{0}} (h : α < bfloor b) :
    orbitBlock a b (ofOrd α) = ⊥ := by
  change (if α < bfloor b then ⊥ else _) = ⊥
  rw [ite_eq_left h]

theorem orbitBlock_of_mem (a : ExtOrd) {b : ℕ} {α : Ordinal.{0}} (h1 : bfloor b ≤ α)
    (h2 : α < bfloor (b + 1)) :
    orbitBlock a b (ofOrd α) = extVisibilityReplace a 2 (min (finitePart α) 2) := by
  change (if α < bfloor b then ⊥ else if α < bfloor (b + 1) then _ else _) = _
  rw [ite_eq_right (not_lt.mpr h1), ite_eq_left h2]

theorem orbitBlock_of_ge (a : ExtOrd) {b : ℕ} {α : Ordinal.{0}} (h : bfloor (b + 1) ≤ α) :
    orbitBlock a b (ofOrd α) = extVisibilityReplace a 2 2 := by
  have h1 : ¬ α < bfloor b := not_lt.mpr ((le_self_add.trans (bfloor_succ b).symm.le).trans h)
  change (if α < bfloor b then ⊥ else if α < bfloor (b + 1) then _ else _) = _
  rw [ite_eq_right h1, ite_eq_right (not_lt.mpr h)]

theorem orbitBlock_le_top {a : ExtOrd} (ha : SelfVis 1 a) (b : ℕ) (x : ExtOrd) :
    orbitBlock a b x ≤ extVisibilityReplace a 2 2 := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · rw [orbitBlock_bot]; exact bot_le
  · rw [orbitBlock_top]
  · by_cases h1 : α < bfloor b
    · rw [orbitBlock_of_lt a h1]; exact bot_le
    · by_cases h2 : α < bfloor (b + 1)
      · rw [orbitBlock_of_mem a (not_lt.mp h1) h2]
        exact evr_mono_offset ha (min_le_right _ _)
      · rw [orbitBlock_of_ge a (not_lt.mp h2)]

/-- The orbit's top is self-visible at grade two. -/
theorem evr_two_two_selfVis {a : ExtOrd} (ha : SelfVis 1 a) :
    SelfVis 2 (extVisibilityReplace a 2 2) := by
  rcases ExtOrd.cases a with rfl | rfl | ⟨α, rfl⟩
  · rw [extVisibilityReplace_bot]; exact selfVis_bot _
  · rw [extVisibilityReplace_top]; exact extVisibilityReplace_top _ _
  · by_cases h : finitePart α < 2
    · rw [extVisibilityReplace_of_finitePart_lt h, selfVis_ofOrd_iff, finitePart_limitPart_add_nat]
    · rw [extVisibilityReplace_of_le_finitePart (not_lt.mp h), selfVis_ofOrd_iff]
      exact not_lt.mp h

/-- **The orbit block is a `gTop 2`-witness** for `a` self-visible at grade one. -/
theorem witness_orbitBlock {a : ExtOrd} (ha : SelfVis 1 a) (b : ℕ) :
    Witness (gTop 2) (orbitBlock a b) where
  anti := (witness_id 2).anti
  vis := (witness_id 2).vis
  bot := orbitBlock_bot a b
  mono := by
    intro x y hxy
    rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
    · rw [orbitBlock_bot]; exact bot_le
    · rw [top_le_iff.mp hxy]
    · rcases ExtOrd.cases y with rfl | rfl | ⟨β, rfl⟩
      · exact absurd hxy (not_ofOrd_le_bot _)
      · rw [orbitBlock_top]; exact orbitBlock_le_top ha b _
      · have hαβ : α ≤ β := ofOrd_le_ofOrd.mp hxy
        by_cases h1 : α < bfloor b
        · rw [orbitBlock_of_lt a h1]; exact bot_le
        · have h1' := not_lt.mp h1
          by_cases h2 : α < bfloor (b + 1)
          · rw [orbitBlock_of_mem a h1' h2]
            by_cases h3 : β < bfloor (b + 1)
            · rw [orbitBlock_of_mem a (h1'.trans hαβ) h3]
              refine evr_mono_offset ha (min_le_min_right _ ?_)
              have eα := limitPart_add_finitePart α
              have eβ := limitPart_add_finitePart β
              rw [limitPart_of_mem_block h1' h2] at eα
              rw [limitPart_of_mem_block (h1'.trans hαβ) h3] at eβ
              have : bfloor b + (finitePart α : Ordinal) ≤ bfloor b + (finitePart β : Ordinal) := by
                rw [eα, eβ]; exact hαβ
              exact Nat.cast_le.mp ((add_le_add_iff_left _).mp this)
            · rw [orbitBlock_of_ge a (not_lt.mp h3)]
              exact evr_mono_offset ha (min_le_right _ _)
          · rw [orbitBlock_of_ge a (not_lt.mp h2), orbitBlock_of_ge a ((not_lt.mp h2).trans hαβ)]
  clause5 := by
    intro x k hx i hi
    by_cases hk : k ≤ 2
    · rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
      · rw [extVisibilityReplace_bot, orbitBlock_bot, extVisibilityReplace_bot]
      · rw [extVisibilityReplace_top, orbitBlock_top, evr_evr_of_le hk hk]
      · by_cases h1 : α < bfloor b
        · rw [orbitBlock_of_lt a h1, extVisibilityReplace_bot]
          have := extVisibilityReplace_lt_floor (limitPart_bfloor b) (ofOrd_lt_ofOrd.mpr h1) k i
          rcases ExtOrd.cases (extVisibilityReplace (ofOrd α) k i) with h | h | ⟨β, h⟩
          · rw [h, orbitBlock_bot]
          · rw [h] at this; exact absurd this not_top_lt
          · rw [h] at this ⊢; exact orbitBlock_of_lt a (ofOrd_lt_ofOrd.mp this)
        · have h1' := not_lt.mp h1
          by_cases h2 : α < bfloor (b + 1)
          · rw [orbitBlock_of_mem a h1' h2]
            by_cases hfp : finitePart α < k
            · have hmin : min (finitePart α) 2 = finitePart α := min_eq_left (by omega)
              rw [extVisibilityReplace_of_finitePart_lt hfp, limitPart_of_mem_block h1' h2,
                orbitBlock_of_mem a mem_block_add.1 mem_block_add.2, finitePart_mul_add, hmin,
                min_eq_left (by omega), evr_evr_of_lt hk hfp]
            · have hfp' := not_lt.mp hfp
              rw [extVisibilityReplace_of_le_finitePart hfp', orbitBlock_of_mem a h1' h2,
                evr_evr_of_le hk (by omega)]
          · have h2' := not_lt.mp h2
            rw [orbitBlock_of_ge a h2', evr_evr_of_le hk hk]
            have := floor_le_extVisibilityReplace (limitPart_bfloor (b + 1))
              (ofOrd_le_ofOrd.mpr h2') k i
            rcases ExtOrd.cases (extVisibilityReplace (ofOrd α) k i) with h | h | ⟨β, h⟩
            · rw [h] at this; exact absurd this (not_ofOrd_le_bot _)
            · rw [h, orbitBlock_top]
            · rw [h] at this ⊢; exact orbitBlock_of_ge a (ofOrd_le_ofOrd.mp this)
    · rw [gTop_of_gt (not_le.mp hk)] at hx
      have h0 := le_bot_iff.mp hx
      rw [h0, extVisibilityReplace_bot]
      rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
      · rw [extVisibilityReplace_bot, orbitBlock_bot]
      · rw [orbitBlock_top, evr_eq_bot_iff] at h0
        subst h0
        rw [extVisibilityReplace_top, orbitBlock_top, extVisibilityReplace_bot]
      · by_cases h1 : α < bfloor b
        · have := extVisibilityReplace_lt_floor (limitPart_bfloor b) (ofOrd_lt_ofOrd.mpr h1) k i
          rcases ExtOrd.cases (extVisibilityReplace (ofOrd α) k i) with h | h | ⟨β, h⟩
          · rw [h, orbitBlock_bot]
          · rw [h] at this; exact absurd this not_top_lt
          · rw [h] at this ⊢; exact orbitBlock_of_lt a (ofOrd_lt_ofOrd.mp this)
        · have ha0 : a = ⊥ := by
            have h1' := not_lt.mp h1
            by_cases h2 : α < bfloor (b + 1)
            · rw [orbitBlock_of_mem a h1' h2, evr_eq_bot_iff] at h0; exact h0
            · rw [orbitBlock_of_ge a (not_lt.mp h2), evr_eq_bot_iff] at h0; exact h0
          subst ha0
          rcases ExtOrd.cases (extVisibilityReplace (ofOrd α) k i) with h | h | ⟨β, h⟩
          · rw [h, orbitBlock_bot]
          · rw [h, orbitBlock_top, extVisibilityReplace_bot]
          · rw [h]
            by_cases hb1 : β < bfloor b
            · exact orbitBlock_of_lt _ hb1
            · by_cases hb2 : β < bfloor (b + 1)
              · rw [orbitBlock_of_mem _ (not_lt.mp hb1) hb2, extVisibilityReplace_bot]
              · rw [orbitBlock_of_ge _ (not_lt.mp hb2), extVisibilityReplace_bot]

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.RelativeLiftData
section _Consolidated_002

/-! # Data for the relative lifting theorem of pattern-guarded probes

The reviewer's notes3 (`guarded_probe_construction.md` §§1–4, 2026-09-18) separate three
things: a *reference template* (one lawful labelling of the unchanged candidate scheme), the
*allowed* inherited pairs (lawful on the old and candidate faces, agreeing on the root, and
correct whenever the old labelling has the distinguished bottom pattern), and the *relative
lifting lemma* (every allowed pair has every relative old-face lift, using the original
candidate's bountifulness).  This file fixes the data and proves the ingredients:

* scalar facts about replacement under an `N`-visible cap (`evr_min_of_selfVis`,
  `lt_of_evr_lt`, `le_evr_zero_of_le`, `evr_zero_le`);
* a whole labelling from a lawful section below the top index (`RespectsSemantics.of_below_top`);
* the **same-bottom-pattern transport** (`map_respects_of_same_bottom_pattern`, from the
  reviewer's uncompiled helper `PatternTransport.lean` in the notes3 package): a bounded
  replacement-commuting image of a lawful section with the bottom flags of a lawful section is
  lawful — this is what makes long semantic source rows harmless;
* the request data `Requests` (old cap `C` of grade `N`, the marker offset `R < N`,
  requested-bottom `Z`, exact `F` with references and offsets, high `T` with the marker `a`;
  references and marker live **below the cap**), the target relations `Correct`, the
  distinguished class `InClass` (a bottom pattern on the **lower domain below the cap**), the
  relative data `RelativeData` (old and candidate schemes, a full-scope grade-`N` cap inside a
  possibly larger private context, the cleaned donor `e` on the cap's lower domain with bottom
  set exactly the class and literal elsewhere, the root transport `κ` into that domain, the
  candidate's bountifulness, the coverage of the candidate cells, and the template `V` with its
  frame inequalities), `Allowed`;
* the root lift from candidate bountifulness (`RelativeData.lift_root`) and the capped decoder
  of a lawful old labelling at the cap (`RelativeData.decoder`);
* **the selector** `g(u) = u(C)` in the class, `⊥` outside (`selector`; the reviewer's notes7
  §3): positive exactly in the class (`selector_ne_bot_iff`), equal to the cap when positive
  (`selector_eq_cap`), retained under cap agreement (`selector_cap_agree`), and the
  positive-triggered form of `Allowed` (`allowed_iff_selector`).

**General cap (notes7, 2026-09-19).**  The old scheme may have cells above grade `N`; they are
part of the protected private context but outside the pattern test, the donor, and the
decoder, all of which live on `DA.below (DA.cell C)`.  The marker reads at offset `R < N`
(plan 21); the block-floor version is `R = 0` (`dOf_zero`).

The cleaned donor's construction and the template's construction are in
`Knight/ReceivingTemplate.lean`.  Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

/-! ## Replacement under a visible cap -/

theorem evr_monotone (k i : ℕ) (hi : i ≤ k) :
    Monotone (fun x : ExtOrd => extVisibilityReplace x k i) :=
  fun _ _ h => evr_mono h hi

/-- Replacement at grade at most `N` commutes with meets against an `N`-visible value. -/
theorem evr_min_of_selfVis {γ : ExtOrd} {N : ℕ} (hγ : SelfVis N γ) {k i : ℕ} (hk : k ≤ N)
    (hi : i ≤ k) (x : ExtOrd) :
    extVisibilityReplace (min x γ) k i = min (extVisibilityReplace x k i) γ := by
  rw [(evr_monotone k i hi).map_min, evr_eq_self_of_selfVis (hγ.mono hk) i]

/-- The offset-`0` replacement is at most the value. -/
theorem evr_zero_le (x : ExtOrd) (N : ℕ) : extVisibilityReplace x N 0 ≤ x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rw [extVisibilityReplace_bot]
  · rw [extVisibilityReplace_top]
  · by_cases h : N ≤ finitePart a
    · rw [extVisibilityReplace_of_le_finitePart h]
    · rw [extVisibilityReplace_of_finitePart_lt (not_le.mp h), Nat.cast_zero, add_zero]
      exact ofOrd_le_ofOrd.mpr (limitPart_le a)

/-- A replacement strictly below an `N`-visible value comes from a value strictly below it. -/
theorem lt_of_evr_lt {x γ : ExtOrd} {N i : ℕ} (hγ : SelfVis N γ)
    (h : extVisibilityReplace x N i < γ) : x < γ := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rwa [extVisibilityReplace_bot] at h
  · rw [extVisibilityReplace_top] at h; exact absurd h not_top_lt
  · by_cases hfp : N ≤ finitePart a
    · rwa [extVisibilityReplace_of_le_finitePart hfp] at h
    · rw [extVisibilityReplace_of_finitePart_lt (not_le.mp hfp)] at h
      rcases ExtOrd.cases γ with rfl | rfl | ⟨g, rfl⟩
      · exact absurd h (not_lt_bot)
      · exact lt_top_iff_ne_top.mpr (ofOrd_ne_top _)
      · rw [selfVis_ofOrd_iff] at hγ
        rw [ofOrd_lt_ofOrd] at h
        apply ofOrd_lt_ofOrd.mpr
        have hl : limitPart a ≤ limitPart g := by
          have := limitPart_mono h.le
          rwa [limitPart_limitPart_add_nat] at this
        rcases hl.lt_or_eq with hlt | heq
        · have h1 := limitPart_add_nat_le_of_lt hlt (finitePart a)
          rw [limitPart_add_finitePart] at h1
          refine lt_of_le_of_ne (h1.trans (limitPart_le g)) fun heq => hlt.ne ?_
          rw [heq]
        · have h1 : a < limitPart a + (finitePart g : Ordinal.{0}) := by
            conv_lhs => rw [← limitPart_add_finitePart a]
            exact add_lt_add_right (Nat.cast_lt.mpr ((not_le.mp hfp).trans_le hγ)) _
          rwa [heq, limitPart_add_finitePart] at h1

/-- Above an `N`-visible value, every replacement at grade `N` stays above it. -/
theorem le_evr_of_le {x γ : ExtOrd} {N : ℕ} (hγ : SelfVis N γ) (hx : γ ≤ x) (R : ℕ) :
    γ ≤ extVisibilityReplace x N R := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rw [extVisibilityReplace_bot]; exact hx
  · rw [extVisibilityReplace_top]; exact le_top
  · by_cases hfp : N ≤ finitePart a
    · rwa [extVisibilityReplace_of_le_finitePart hfp]
    · rw [extVisibilityReplace_of_finitePart_lt (not_le.mp hfp)]
      rcases ExtOrd.cases γ with rfl | rfl | ⟨g, rfl⟩
      · exact bot_le
      · exact absurd hx (not_le.mpr (lt_top_iff_ne_top.mpr (ofOrd_ne_top _)))
      · rw [selfVis_ofOrd_iff] at hγ
        rw [ofOrd_le_ofOrd] at hx
        apply ofOrd_le_ofOrd.mpr
        have hl : limitPart g ≤ limitPart a := limitPart_mono hx
        rcases hl.lt_or_eq with hlt | heq
        · exact (limitPart_add_nat_le_of_lt hlt (finitePart g)).trans' (by
            rw [limitPart_add_finitePart]) |>.trans le_self_add
        · exfalso
          have h1 : limitPart a + (finitePart g : Ordinal.{0}) ≤
              limitPart a + (finitePart a : Ordinal.{0}) := by
            rw [← heq, limitPart_add_finitePart]
            conv_rhs => rw [heq, limitPart_add_finitePart]
            exact hx
          have h2 : finitePart g ≤ finitePart a := Nat.cast_le.mp (le_of_add_le_add_left h1)
          exact hfp (hγ.trans h2)

/-- Above an `N`-visible value, the offset-`0` replacement stays above it. -/
theorem le_evr_zero_of_le {x γ : ExtOrd} {N : ℕ} (hγ : SelfVis N γ) (hx : γ ≤ x) :
    γ ≤ extVisibilityReplace x N 0 :=
  le_evr_of_le hγ hx 0

/-- An `N`-visible value below a replacement at offset `R < N` is below the value itself. -/
theorem le_of_le_evr {x γ : ExtOrd} {N R : ℕ} (hγ : SelfVis N γ) (hR : R < N)
    (h : γ ≤ extVisibilityReplace x N R) : γ ≤ x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rwa [extVisibilityReplace_bot] at h
  · exact le_top
  · by_cases hfp : N ≤ finitePart a
    · rwa [extVisibilityReplace_of_le_finitePart hfp] at h
    · rw [extVisibilityReplace_of_finitePart_lt (not_le.mp hfp)] at h
      rcases ExtOrd.cases γ with rfl | rfl | ⟨g, rfl⟩
      · exact bot_le
      · exact absurd h (not_le.mpr (lt_top_iff_ne_top.mpr (ofOrd_ne_top _)))
      · rw [selfVis_ofOrd_iff] at hγ
        rw [ofOrd_le_ofOrd] at h
        apply ofOrd_le_ofOrd.mpr
        have hl : limitPart g ≤ limitPart a := by
          have := limitPart_mono h
          rwa [limitPart_limitPart_add_nat] at this
        rcases hl.lt_or_eq with hlt | heq
        · exact ((limitPart_add_nat_le_of_lt hlt (finitePart g)).trans' (by
            rw [limitPart_add_finitePart])).trans (limitPart_le a)
        · exfalso
          have h1 : limitPart g + (finitePart g : Ordinal.{0}) ≤
              limitPart g + (R : Ordinal.{0}) := by
            rw [limitPart_add_finitePart, heq]; exact h
          have h2 : finitePart g ≤ R := Nat.cast_le.mp (le_of_add_le_add_left h1)
          omega

/-! ## A whole labelling from a section below the top index -/

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {sem : Semantics D}

/-- A lawful section below an index dominating every cell is a lawful whole labelling. -/
theorem RespectsSemantics.of_below_top {top : Finset ι × ℕ} (htop : ∀ d, GradedLe (D.cell d) top)
    {r : D.below top → ExtOrd} (hr : RespectsSemanticsBelow sem top r) :
    RespectsSemantics sem (fun d => r ⟨d, htop d⟩) where
  orderly d := hr.orderly ⟨d, htop d⟩
  locality Sig := hr.locality ⟨Sig, htop Sig⟩
  availability Sig Xi₀ hs hg := by
    obtain ⟨Xi, hc, hle⟩ := hr.availability ⟨Sig, htop Sig⟩ ⟨Xi₀, htop Xi₀⟩ hs hg
    exact ⟨Xi.1, hc, hle⟩

/-- **Same-bottom-pattern transport** (the reviewer's helper, notes3): a bounded
replacement-commuting image of a lawful section having the bottom flags of a lawful section is
lawful.  No bottom reflection of the scalar map is needed. -/
theorem map_respects_of_same_bottom_pattern {BJ : Finset ι × ℕ} {r q : D.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r) (hq : RespectsSemanticsBelow sem BJ q) {K : ℕ}
    {ν : ExtOrd → ExtOrd} (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K) (hν : BoundedMap K ν)
    (hpattern : ∀ d, ν (r d) = ⊥ ↔ q d = ⊥) :
    RespectsSemanticsBelow sem BJ (fun d => ν (r d)) :=
  (map_respects_iff_rowBlockBottom hr hK hν).mpr
    (rowBlockBottom_of_same_pattern (rowBlockBottom_of_respects hq) hpattern)

/-! ## Requests, correctness, the distinguished class -/

variable {ιA ιQ : Type*} [DecidableEq ιA] [DecidableEq ιQ] {A : Finset ιA} {Q : Finset ιQ}

/-- **The request data**: the old cap `C` of grade `N`, the marker offset `R < N`, the
requested-bottom cells `Z`, the exactly requested cells `F` with their old references `ρ` and
offsets `off`, the high cells `T`, and the old marker `a`.  References and marker lie below
the cap. -/
structure Requests (DA : CellScheme A) (DQ : CellScheme Q) where
  /-- The old cap. -/
  C : Cell DA
  /-- The threshold, the cap's grade. -/
  N : ℕ
  /-- The marker offset (plan 21); the block-floor version is `R = 0`. -/
  R : ℕ
  R_lt_N : R < N
  /-- Requested bottom. -/
  Z : Set (Cell DQ)
  /-- Exactly requested proper values. -/
  F : Set (Cell DQ)
  /-- High values, read by a cutoff. -/
  T : Set (Cell DQ)
  /-- The old reference of an exact request, below the cap. -/
  ρ : Cell DQ → DA.below (DA.cell C)
  /-- Its offset. -/
  off : Cell DQ → ℕ
  /-- The old marker, below the cap. -/
  a : DA.below (DA.cell C)

namespace Requests

variable {DA : CellScheme A} {DQ : CellScheme Q} (r : Requests DA DQ)

/-- The cap as a cell of its own lower domain. -/
def capCell : DA.below (DA.cell r.C) := ⟨r.C, GradedLe.refl _⟩

/-- The restriction of an old labelling to the cap's lower domain. -/
def sec (u : Cell DA → ExtOrd) (d : DA.below (DA.cell r.C)) : ExtOrd := u d.1

@[simp] theorem sec_apply (u : Cell DA → ExtOrd) (d : DA.below (DA.cell r.C)) :
    r.sec u d = u d.1 := rfl

@[simp] theorem sec_capCell (u : Cell DA → ExtOrd) : r.sec u r.capCell = u r.C := rfl

/-- `t_f(s)`: the capped replacement of the reference, for a section `s` below the cap. -/
noncomputable def tOf (s : DA.below (DA.cell r.C) → ExtOrd) (f : Cell DQ) : ExtOrd :=
  min (extVisibilityReplace (s (r.ρ f)) r.N (r.off f)) (s r.capCell)

/-- `d(s)`: the capped offset-`R` replacement of the marker. -/
noncomputable def dOf (s : DA.below (DA.cell r.C) → ExtOrd) : ExtOrd :=
  min (extVisibilityReplace (s r.a) r.N r.R) (s r.capCell)

/-- At `R = 0` the marker reads its capped block floor: the original correctness relation. -/
theorem dOf_zero (hR : r.R = 0) (s : DA.below (DA.cell r.C) → ExtOrd) :
    r.dOf s = min (extVisibilityReplace (s r.a) r.N 0) (s r.capCell) := by
  rw [dOf, hR]

/-- **The target relations** between an old section `s` below the cap and a candidate
labelling `v`. -/
def Correct (s : DA.below (DA.cell r.C) → ExtOrd) (v : Cell DQ → ExtOrd) : Prop :=
  (∀ z ∈ r.Z, min (v z) (s r.capCell) = ⊥) ∧
    (∀ f ∈ r.F, min (v f) (s r.capCell) = r.tOf s f) ∧
    ∀ y ∈ r.T, r.dOf s ≤ min (v y) (s r.capCell)

end Requests

/-- The distinguished old bottom-pattern class, tested on a lower domain only. -/
def InClass {DA : CellScheme A} {BJ : Finset ιA × ℕ} (ZA : Set (DA.below BJ))
    (u : Cell DA → ExtOrd) : Prop :=
  ∀ d : DA.below BJ, u d.1 = ⊥ ↔ d ∈ ZA

/-! ## The relative data -/

/-- **The relative data**: the old scheme with a full-scope grade-`N` cap (cells above the
cap are allowed and untouched), the cleaned donor on the cap's lower domain, the candidate
scheme with its root face, its bountifulness, and the reference template. -/
structure RelativeData (DA : CellScheme A) (semA : Semantics DA) (DQ : CellScheme Q)
    (semQ : Semantics DQ) where
  /-- The requests. -/
  req : Requests DA DQ
  /-- The cap has grade `N`. -/
  grade_C : DA.grade req.C = req.N
  /-- The distinguished bottom pattern, on the lower domain below the cap. -/
  ZA : Set (DA.below (DA.cell req.C))
  C_notin : req.capCell ∉ ZA
  a_notin : req.a ∉ ZA
  ρ_notin : ∀ f ∈ req.F, req.ρ f ∉ ZA
  off_lt : ∀ f ∈ req.F, req.off f ≤ req.N
  /-- The cleaned donor: bottom exactly on the class, the cap's row elsewhere. -/
  e : DA.below (DA.cell req.C) → ExtOrd
  e_bot : ∀ d, e d = ⊥ ↔ d ∈ ZA
  e_eq : ∀ d, d ∉ ZA → e d = semA.E req.C d
  /-- The candidate's root and top indices. -/
  root : Finset ιQ × ℕ
  top : Finset ιQ × ℕ
  root_mem : root ∈ Plan.gradedPlan DQ.plan
  top_mem : top ∈ Plan.gradedPlan DQ.plan
  root_le : GradedLe root top
  root_ne : root ≠ top
  below_top : ∀ d, GradedLe (DQ.cell d) top
  top_le_N : top.2 ≤ req.N
  /-- Root cells are old cells below the cap, and lawful old sections below the cap pull back
  to lawful root sections. -/
  κ : DQ.below root → DA.below (DA.cell req.C)
  hroot : ∀ s : DA.below (DA.cell req.C) → ExtOrd, RespectsSemanticsBelow semA (DA.cell req.C) s →
    RespectsSemanticsBelow semQ root (fun d => s (κ d))
  /-- The candidate is bountiful. -/
  bountiful : semQ.IsBountiful
  /-- Every candidate cell is requested or a root cell. -/
  cover : ∀ d, d ∈ req.Z ∨ d ∈ req.F ∨ d ∈ req.T ∨ ∃ r : DQ.below root, r.1 = d
  /-- The reference template: lawful, the donor on the root, correct against the donor. -/
  V : Cell DQ → ExtOrd
  V_respects : RespectsSemantics semQ V
  V_root : ∀ r : DQ.below root, V r.1 = e (κ r)
  V_correct : req.Correct e V
  /-- The frame inequalities, when high values are requested. -/
  frame : req.T.Nonempty → ∀ f ∈ req.F, req.tOf e f ≤ req.dOf e

namespace RelativeData

variable {DA : CellScheme A} {semA : Semantics DA} {DQ : CellScheme Q} {semQ : Semantics DQ}
  (X : RelativeData DA semA DQ semQ)

/-- An **allowed** pair: lawful on both faces, agreeing on the root, correct in the class. -/
def Allowed (u : Cell DA → ExtOrd) (v : Cell DQ → ExtOrd) : Prop :=
  RespectsSemantics semA u ∧ RespectsSemantics semQ v ∧
    (∀ r : DQ.below X.root, v r.1 = u (X.κ r).1) ∧
    (InClass X.ZA u → X.req.Correct (X.req.sec u) v)

theorem grade_le (d : Cell DQ) : DQ.grade d ≤ X.req.N :=
  (X.below_top d).2.trans X.top_le_N

/-- Lawful old labellings pull back to lawful root sections. -/
theorem hroot' (u : Cell DA → ExtOrd) (hu : RespectsSemantics semA u) :
    RespectsSemanticsBelow semQ X.root (fun d => u (X.κ d).1) :=
  X.hroot (fun d => u d.1) (hu.toBelow _)

/-- In the class the cap is nonbottom. -/
theorem cap_ne_bot {u : Cell DA → ExtOrd} (hcls : InClass X.ZA u) : u X.req.C ≠ ⊥ :=
  fun h => X.C_notin ((hcls X.req.capCell).mp h)

/-! ## The selector -/

open Classical in
/-- **The selector** `g(u)`: the cap's label in the distinguished class, bottom outside. -/
noncomputable def selector (u : Cell DA → ExtOrd) : ExtOrd :=
  if InClass X.ZA u then u X.req.C else ⊥

theorem selector_of_inClass {u : Cell DA → ExtOrd} (h : InClass X.ZA u) :
    X.selector u = u X.req.C := by
  unfold selector; exact ite_eq_left h

theorem selector_of_not_inClass {u : Cell DA → ExtOrd} (h : ¬ InClass X.ZA u) :
    X.selector u = ⊥ := by
  unfold selector; exact ite_eq_right h

/-- **Positivity of the selector is exactly membership in the class.** -/
theorem selector_ne_bot_iff (u : Cell DA → ExtOrd) : X.selector u ≠ ⊥ ↔ InClass X.ZA u := by
  constructor
  · intro h
    by_contra hn
    exact h (X.selector_of_not_inClass hn)
  · intro h
    rw [X.selector_of_inClass h]
    exact X.cap_ne_bot h

/-- A positive selector is the cap. -/
theorem selector_eq_cap {u : Cell DA → ExtOrd} (h : X.selector u ≠ ⊥) :
    X.selector u = u X.req.C :=
  X.selector_of_inClass ((X.selector_ne_bot_iff u).mp h)

/-- **The selector's cap is retained under cap agreement**: two old labellings agreeing below
`γ` have selectors agreeing below `γ`. -/
theorem selector_cap_agree {u u' : Cell DA → ExtOrd} {γ : ExtOrd}
    (hag : ∀ d, min (u' d) γ = min (u d) γ) :
    min (X.selector u') γ = min (X.selector u) γ := by
  rcases eq_or_ne γ ⊥ with rfl | hγ
  · simp
  have hcls : InClass X.ZA u' ↔ InClass X.ZA u := by
    unfold InClass
    have := fun d : DA.below (DA.cell X.req.C) => bottom_pattern_of_cap_agreement hγ hag d.1
    exact ⟨fun h d => (this d).symm.trans (h d), fun h d => (this d).trans (h d)⟩
  by_cases h : InClass X.ZA u
  · rw [X.selector_of_inClass h, X.selector_of_inClass (hcls.mpr h), hag]
  · rw [X.selector_of_not_inClass h, X.selector_of_not_inClass (fun h' => h (hcls.mp h'))]

/-- **The positive-triggered form of `Allowed`**: correctness is required exactly when the
selector is positive. -/
theorem allowed_iff_selector (u : Cell DA → ExtOrd) (v : Cell DQ → ExtOrd) :
    X.Allowed u v ↔ RespectsSemantics semA u ∧ RespectsSemantics semQ v ∧
      (∀ r : DQ.below X.root, v r.1 = u (X.κ r).1) ∧
      (X.selector u ≠ ⊥ → X.req.Correct (X.req.sec u) v) := by
  unfold Allowed
  rw [X.selector_ne_bot_iff]

/-- **The root lift**: candidate bountifulness at the root–top pair installs a lawful old root
into a lawful candidate ambient at any `N`-visible cap, retaining the ambient's cap reading. -/
theorem lift_root {u' : Cell DA → ExtOrd} (hu' : RespectsSemantics semA u')
    {w : Cell DQ → ExtOrd} (hw : RespectsSemantics semQ w) {γ : ExtOrd}
    (hγ : SelfVis X.req.N γ)
    (hagr : ∀ r : DQ.below X.root, min (w r.1) γ = min (u' (X.κ r).1) γ) :
    ∃ v' : Cell DQ → ExtOrd, RespectsSemantics semQ v' ∧
      (∀ r : DQ.below X.root, v' r.1 = u' (X.κ r).1) ∧ ∀ d, min (v' d) γ = min (w d) γ := by
  obtain ⟨q', hq', hcap, hface⟩ := X.bountiful X.root X.top X.root_mem X.top_mem X.root_le
    X.root_ne (fun d => u' (X.κ d).1) (fun d => w d.1) γ (X.hroot' u' hu') (hw.toBelow X.top)
    (hγ.mono X.top_le_N) (fun d => hagr d)
  refine ⟨fun d => q' ⟨d, X.below_top d⟩, RespectsSemantics.of_below_top X.below_top hq', ?_, ?_⟩
  · intro r
    exact hface r
  · intro d
    exact hcap ⟨d, X.below_top d⟩

/-- **The capped decoder** of a lawful old labelling at the cap: the exact capped shifter of its
locality at the cap's row, capped at the cap's label — a bounded map reading the donor as the
capped labelling on the distinguished class. -/
theorem decoder {u' : Cell DA → ExtOrd} (hu' : RespectsSemantics semA u')
    (hcls : InClass X.ZA u') :
    ∃ θ : ExtOrd → ExtOrd, BoundedMap X.req.N θ ∧ (∀ x, θ x ≤ u' X.req.C) ∧
      ∀ d, θ (X.e d) = min (X.req.sec u' d) (u' X.req.C) := by
  have hvis : SelfVis (DA.grade X.req.C) (u' X.req.C) := (hu'.orderly X.req.C).symm
  obtain ⟨τ, hbot, hmono, hread, hcomm, -⟩ := exists_exact_capped_shifter
    (D := DA.below (DA.cell X.req.C)) (grade := fun d => DA.grade d.1) (p := fun d => u' d.1)
    (c := ⟨X.req.C, GradedLe.refl _⟩) (fun d => d.2.2) hvis (hu'.locality X.req.C)
  have hvisN : SelfVis X.req.N (u' X.req.C) := by rwa [X.grade_C] at hvis
  refine ⟨fun x => min (τ x) (u' X.req.C), ⟨?_, ?_, ?_⟩, fun x => min_le_right _ _, ?_⟩
  · simp only [hbot]; exact min_eq_left bot_le
  · intro x y h; exact min_le_min_right _ (hmono h)
  · intro x k i hk hi
    rw [hcomm x k i (by rw [X.grade_C]; exact hk) hi, evr_min_of_selfVis hvisN hk hi]
  · intro d
    by_cases hd : d ∈ X.ZA
    · have h1 : X.e d = ⊥ := (X.e_bot d).mpr hd
      have h2 : u' d.1 = ⊥ := (hcls d).mpr hd
      simp only [h1, h2, hbot, Requests.sec_apply]
    · rw [X.e_eq d hd]
      change min (τ (semA.E X.req.C d)) (u' X.req.C) = min (u' d.1) (u' X.req.C)
      rw [hread d, min_assoc, min_self]

end RelativeData

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.BlockCode
section _Consolidated_003

/-! # The finite block-relabelling witness

The reviewer's notes7 (`mixed_proper_top_charts.md` §6, 2026-09-19): the encoding
`⊥ ↦ ⊥`, `μ + i ↦ λ_μ + i`, `⊤ ↦ h` of a candidate labelling by *source strips* must be a
bounded replacement-commuting map, so that the encoded candidate is lawful on its unchanged
rows (`map_respects_of_same_bottom_pattern`).

A **block code** assigns to every block (limit part) `μ` either no target (`Λ μ = none`: a
low block, sent to bottom) or a target strip `Λ μ = some λ`, monotonically, with the *listed*
blocks — those carrying requests — sent strictly increasingly.  On a listed block the offset
is kept up to `N`; on an unlisted block with a target the whole block is sent to `λ + N`, the
supremum of the listed image, which keeps the map monotone across the gaps.  Top goes to a
code `h` with finite part at least `R`, above every strip's `λ + N`.  The code commutes with
replacement through grade `R` (`boundedMap_code`): the top code need only be `R`-visible, so
the encoding is a grade-`R` witness, **not** a grade-`N` one — the candidate's grades must be
at most `R` (`q ≤ R < N`).

`BlockCode.ofFinset` builds a code from a finite set of listed blocks and a strip function
strictly increasing on them: every block is sent to the strip of the largest listed block
below it, and to nothing if there is none.

The code reflects bottom exactly on the blocks with a target (`code_ofOrd_eq_bot_iff`); the
candidate's values must avoid low blocks, which the requests arrange by listing every block
occurring in the candidate.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd SharpWitnessComposition

/-! ## Limit arithmetic -/

theorem limitPart_add_nat_of_limit {l : Ordinal.{0}} (hl : limitPart l = l) (n : ℕ) :
    limitPart (l + n) = l := by
  conv_lhs => rw [← hl]
  rw [limitPart_limitPart_add_nat, hl]

theorem finitePart_add_nat_of_limit {l : Ordinal.{0}} (hl : limitPart l = l) (n : ℕ) :
    finitePart (l + n) = n := by
  conv_lhs => rw [← hl]
  rw [finitePart_limitPart_add_nat]

/-- Below a larger limit, a limit plus any natural stays below. -/
theorem add_nat_lt_of_lt_limit {l l' : Ordinal.{0}} (hl : limitPart l = l)
    (hl' : limitPart l' = l') (h : l < l') (n : ℕ) : l + n < l' := by
  have h1 : limitPart l < limitPart l' := by rw [hl, hl']; exact h
  have h2 := limitPart_add_nat_le_of_lt h1 (n + 1)
  rw [hl, hl'] at h2
  refine lt_of_lt_of_le ?_ h2
  exact (add_lt_add_iff_left l).mpr (Nat.cast_lt.mpr (Nat.lt_succ_self n))

/-! ## Block codes -/

/-- **A block code**: target strips for blocks, the listed blocks, and the top code's block. -/
structure BlockCode where
  /-- The listed-offset bound. -/
  N : ℕ
  /-- The grade through which the code commutes; the top code's finite part. -/
  R : ℕ
  R_lt_N : R < N
  /-- The target strip of a block, if any. -/
  Λ : Ordinal.{0} → Option Ordinal.{0}
  /-- The listed blocks. -/
  listed : Ordinal.{0} → Prop
  [dec : DecidablePred listed]
  /-- The top code. -/
  htop : Ordinal.{0}
  R_le_htop : R ≤ finitePart htop
  Λ_limit : ∀ μ l, Λ μ = some l → limitPart l = l
  Λ_le : ∀ μ l, Λ μ = some l → l + N ≤ htop
  low_down : ∀ μ μ', μ ≤ μ' → Λ μ' = none → Λ μ = none
  Λ_mono : ∀ μ μ' l l', μ ≤ μ' → Λ μ = some l → Λ μ' = some l' → l ≤ l'
  Λ_strict : ∀ μ μ' l l', μ < μ' → listed μ' → Λ μ = some l → Λ μ' = some l' → l < l'

namespace BlockCode

variable (B : BlockCode)

attribute [instance] BlockCode.dec

/-- The offset kept on a value: its finite part up to `N` on a listed block, `N` otherwise. -/
noncomputable def off (a : Ordinal.{0}) : ℕ :=
  if B.listed (limitPart a) then min (finitePart a) B.N else B.N

theorem off_le_N (a : Ordinal.{0}) : B.off a ≤ B.N := by
  unfold off; split_ifs
  · exact min_le_right _ _
  · exact le_rfl

theorem off_of_listed {a : Ordinal.{0}} (h : B.listed (limitPart a)) :
    B.off a = min (finitePart a) B.N := by
  unfold off; exact ite_eq_left h

theorem off_of_not_listed {a : Ordinal.{0}} (h : ¬ B.listed (limitPart a)) : B.off a = B.N := by
  unfold off; exact ite_eq_right h

/-- The top code. -/
noncomputable def topCode : ExtOrd := ofOrd B.htop

/-- **The code.** -/
noncomputable def code (x : ExtOrd) : ExtOrd :=
  match x with
  | none => ⊥
  | some none => B.topCode
  | some (some a) =>
    match B.Λ (limitPart a) with
    | none => ⊥
    | some l => ofOrd (l + B.off a)

@[simp] theorem code_bot : B.code ⊥ = ⊥ := rfl

@[simp] theorem code_top : B.code ⊤ = B.topCode := rfl

theorem code_ofOrd_of_none {a : Ordinal.{0}} (h : B.Λ (limitPart a) = none) :
    B.code (ofOrd a) = ⊥ := by
  change (match B.Λ (limitPart a) with | none => ⊥ | some l => ofOrd (l + B.off a)) = ⊥
  rw [h]

theorem code_ofOrd_of_some {a l : Ordinal.{0}} (h : B.Λ (limitPart a) = some l) :
    B.code (ofOrd a) = ofOrd (l + B.off a) := by
  change (match B.Λ (limitPart a) with | none => ⊥ | some l => ofOrd (l + B.off a)) = _
  rw [h]

theorem code_ofOrd_eq_bot_iff (a : Ordinal.{0}) :
    B.code (ofOrd a) = ⊥ ↔ B.Λ (limitPart a) = none := by
  rcases h : B.Λ (limitPart a) with _ | l
  · simp [B.code_ofOrd_of_none h]
  · simp [B.code_ofOrd_of_some h]

/-- On a listed block with a target, a value with finite part at most `N` is sent to the
same offset on the target strip. -/
theorem code_listed {a l : Ordinal.{0}} (hl : B.listed (limitPart a))
    (h : B.Λ (limitPart a) = some l) (hfp : finitePart a ≤ B.N) :
    B.code (ofOrd a) = ofOrd (l + finitePart a) := by
  rw [B.code_ofOrd_of_some h, B.off_of_listed hl, min_eq_left hfp]

/-- The top code is `R`-visible. -/
theorem selfVis_topCode : SelfVis B.R B.topCode :=
  extVisibilityReplace_of_le_finitePart B.R_le_htop _

/-- Every strip value with offset at most `N` lies below the top code. -/
theorem strip_le_topCode {μ l : Ordinal.{0}} (h : B.Λ μ = some l) {n : ℕ} (hn : n ≤ B.N) :
    l + n ≤ B.htop :=
  (add_le_add_right (Nat.cast_le.mpr hn) _).trans (B.Λ_le μ l h)

/-! ## Monotonicity -/

theorem code_mono : Monotone B.code := by
  intro x y hxy
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rw [code_bot]; exact bot_le
  · have : y = ⊤ := top_le_iff.mp hxy
    rw [this]
  rcases ExtOrd.cases y with rfl | rfl | ⟨b, rfl⟩
  · exact absurd (le_bot_iff.mp hxy) (ofOrd_ne_bot a)
  · rw [code_top]
    rcases h : B.Λ (limitPart a) with _ | l
    · rw [B.code_ofOrd_of_none h]; exact bot_le
    · rw [B.code_ofOrd_of_some h, topCode, ofOrd_le_ofOrd]
      exact B.strip_le_topCode h (B.off_le_N a)
  rw [ofOrd_le_ofOrd] at hxy
  have hlp : limitPart a ≤ limitPart b := limitPart_mono hxy
  rcases ha : B.Λ (limitPart a) with _ | l
  · rw [B.code_ofOrd_of_none ha]; exact bot_le
  rcases hb : B.Λ (limitPart b) with _ | l'
  · exact absurd (B.low_down _ _ hlp hb) (by rw [ha]; exact Option.some_ne_none l)
  rw [B.code_ofOrd_of_some ha, B.code_ofOrd_of_some hb, ofOrd_le_ofOrd]
  have hll' : l ≤ l' := B.Λ_mono _ _ l l' hlp ha hb
  rcases hll'.lt_or_eq with hlt | heq
  · exact ((add_nat_lt_of_lt_limit (B.Λ_limit _ l ha) (B.Λ_limit _ l' hb) hlt _).trans_le
      le_self_add).le
  · subst heq
    apply add_le_add_right
    apply Nat.cast_le.mpr
    rcases hlp.lt_or_eq with hlt | heq
    · have hnl : ¬ B.listed (limitPart b) := fun hl =>
        lt_irrefl l (B.Λ_strict _ _ l l hlt hl ha hb)
      rw [B.off_of_not_listed hnl]
      exact B.off_le_N a
    · have hfp : finitePart a ≤ finitePart b := finitePart_le_of_le_of_limitPart_eq hxy heq
      unfold off
      rw [heq]
      split_ifs
      · exact min_le_min_right _ hfp
      · exact le_rfl

/-! ## Commutation with replacement through grade `R` -/

theorem code_comm (x : ExtOrd) (k i : ℕ) (hk : k ≤ B.R) (hi : i ≤ k) :
    B.code (extVisibilityReplace x k i) = extVisibilityReplace (B.code x) k i := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rw [extVisibilityReplace_bot, code_bot, extVisibilityReplace_bot]
  · rw [extVisibilityReplace_top, code_top, topCode,
      extVisibilityReplace_of_le_finitePart (hk.trans B.R_le_htop)]
  by_cases hfp : k ≤ finitePart a
  · rw [extVisibilityReplace_of_le_finitePart hfp]
    rcases h : B.Λ (limitPart a) with _ | l
    · rw [B.code_ofOrd_of_none h, extVisibilityReplace_bot]
    · rw [B.code_ofOrd_of_some h]
      refine (extVisibilityReplace_of_le_finitePart ?_ _).symm
      rw [finitePart_add_nat_of_limit (B.Λ_limit _ l h)]
      unfold off
      split_ifs
      · exact le_min hfp (hk.trans B.R_lt_N.le)
      · exact hk.trans B.R_lt_N.le
  · have hfp' := not_le.mp hfp
    rw [extVisibilityReplace_of_finitePart_lt hfp']
    rcases h : B.Λ (limitPart a) with _ | l
    · have h' : B.Λ (limitPart (limitPart a + i)) = none := by
        rw [limitPart_limitPart_add_nat]; exact h
      rw [B.code_ofOrd_of_none h, B.code_ofOrd_of_none h', extVisibilityReplace_bot]
    · have h' : B.Λ (limitPart (limitPart a + i)) = some l := by
        rw [limitPart_limitPart_add_nat]; exact h
      rw [B.code_ofOrd_of_some h, B.code_ofOrd_of_some h']
      have hlim := B.Λ_limit _ l h
      by_cases hl : B.listed (limitPart a)
      · have hl' : B.listed (limitPart (limitPart a + i)) := by
          rw [limitPart_limitPart_add_nat]; exact hl
        rw [B.off_of_listed hl, B.off_of_listed hl', finitePart_limitPart_add_nat,
          min_eq_left (hfp'.le.trans (hk.trans B.R_lt_N.le)),
          min_eq_left ((hi.trans hk).trans B.R_lt_N.le),
          extVisibilityReplace_of_finitePart_lt
            (by rw [finitePart_add_nat_of_limit hlim]; exact hfp'),
          limitPart_add_nat_of_limit hlim]
      · have hl' : ¬ B.listed (limitPart (limitPart a + i)) := by
          rw [limitPart_limitPart_add_nat]; exact hl
        rw [B.off_of_not_listed hl, B.off_of_not_listed hl',
          extVisibilityReplace_of_le_finitePart
            (by rw [finitePart_add_nat_of_limit hlim]; exact hk.trans B.R_lt_N.le)]

/-- **The code is a bounded replacement-commuting map through grade `R`.** -/
theorem boundedMap_code : BoundedMap B.R B.code where
  bot := B.code_bot
  mono := B.code_mono
  comm := B.code_comm

/-! ## Construction from a finite set of listed blocks -/

section OfFinset

variable (N R : ℕ) (hR : R < N) (S : Finset Ordinal.{0}) (strip : Ordinal.{0} → Ordinal.{0})
  (htop : Ordinal.{0})

open Classical in
/-- The target of a block: the strip of the largest listed block at or below it. -/
noncomputable def targetOf (μ : Ordinal.{0}) : Option Ordinal.{0} :=
  if h : (S.filter fun μ' => μ' ≤ μ).Nonempty then some (strip ((S.filter fun μ' => μ' ≤ μ).max' h))
  else none

open Classical in
theorem targetOf_eq_none_iff (μ : Ordinal.{0}) :
    targetOf S strip μ = none ↔ ¬ (S.filter fun μ' => μ' ≤ μ).Nonempty := by
  unfold targetOf
  split_ifs with h
  · simp [h]
  · simp [h]

open Classical in
theorem targetOf_eq_some {μ : Ordinal.{0}} (h : (S.filter fun μ' => μ' ≤ μ).Nonempty) :
    targetOf S strip μ = some (strip ((S.filter fun μ' => μ' ≤ μ).max' h)) := by
  unfold targetOf
  rw [dite_eq_left h]

open Classical in
/-- The largest listed block at or below `μ` is listed, at most `μ`, and above every listed
block at most `μ`. -/
theorem max'_filter_spec {μ : Ordinal.{0}} (h : (S.filter fun μ' => μ' ≤ μ).Nonempty) :
    (S.filter fun μ' => μ' ≤ μ).max' h ∈ S ∧ (S.filter fun μ' => μ' ≤ μ).max' h ≤ μ ∧
      ∀ μ' ∈ S, μ' ≤ μ → μ' ≤ (S.filter fun μ' => μ' ≤ μ).max' h := by
  have hm := Finset.max'_mem _ h
  rw [Finset.mem_filter] at hm
  refine ⟨hm.1, hm.2, fun μ' hμ' hle => ?_⟩
  have hmem : μ' ∈ S.filter fun ν => ν ≤ μ := Finset.mem_filter.mpr ⟨hμ', hle⟩
  exact Finset.le_max' _ _ hmem

open Classical in
/-- **A block code from a finite set of listed blocks** with a strip function strictly
increasing on them, limit-valued, and with `strip μ + N ≤ htop`. -/
noncomputable def ofFinset (hlim : ∀ μ ∈ S, limitPart (strip μ) = strip μ)
    (hle : ∀ μ ∈ S, strip μ + N ≤ htop) (hstrict : ∀ μ ∈ S, ∀ μ' ∈ S, μ < μ' → strip μ < strip μ')
    (hRtop : R ≤ finitePart htop) : BlockCode where
  N := N
  R := R
  R_lt_N := hR
  Λ := targetOf S strip
  listed := fun μ => μ ∈ S
  dec := fun _ => Classical.propDecidable _
  htop := htop
  R_le_htop := hRtop
  Λ_limit := by
    intro μ l hl
    by_cases h : (S.filter fun μ' => μ' ≤ μ).Nonempty
    · rw [targetOf_eq_some S strip h, Option.some.injEq] at hl
      rw [← hl]
      exact hlim _ (max'_filter_spec S h).1
    · rw [(targetOf_eq_none_iff S strip μ).mpr h] at hl
      exact absurd hl (Option.some_ne_none l).symm
  Λ_le := by
    intro μ l hl
    by_cases h : (S.filter fun μ' => μ' ≤ μ).Nonempty
    · rw [targetOf_eq_some S strip h, Option.some.injEq] at hl
      rw [← hl]
      exact hle _ (max'_filter_spec S h).1
    · rw [(targetOf_eq_none_iff S strip μ).mpr h] at hl
      exact absurd hl (Option.some_ne_none l).symm
  low_down := by
    intro μ μ' hμμ' hnone
    rw [targetOf_eq_none_iff] at hnone ⊢
    intro ⟨ν, hν⟩
    rw [Finset.mem_filter] at hν
    exact hnone ⟨ν, Finset.mem_filter.mpr ⟨hν.1, hν.2.trans hμμ'⟩⟩
  Λ_mono := by
    intro μ μ' l l' hμμ' hl hl'
    by_cases h : (S.filter fun ν => ν ≤ μ).Nonempty
    swap
    · rw [(targetOf_eq_none_iff S strip μ).mpr h] at hl
      exact absurd hl (Option.some_ne_none l).symm
    by_cases h' : (S.filter fun ν => ν ≤ μ').Nonempty
    swap
    · rw [(targetOf_eq_none_iff S strip μ').mpr h'] at hl'
      exact absurd hl' (Option.some_ne_none l').symm
    rw [targetOf_eq_some S strip h, Option.some.injEq] at hl
    rw [targetOf_eq_some S strip h', Option.some.injEq] at hl'
    rw [← hl, ← hl']
    obtain ⟨hm1, hm2, -⟩ := max'_filter_spec S h
    obtain ⟨hm1', -, hm3'⟩ := max'_filter_spec S h'
    have hle' := hm3' _ hm1 (hm2.trans hμμ')
    rcases hle'.lt_or_eq with hlt | heq
    · exact (hstrict _ hm1 _ hm1' hlt).le
    · rw [heq]
  Λ_strict := by
    intro μ μ' l l' hμμ' hμ'S hl hl'
    by_cases h : (S.filter fun ν => ν ≤ μ).Nonempty
    swap
    · rw [(targetOf_eq_none_iff S strip μ).mpr h] at hl
      exact absurd hl (Option.some_ne_none l).symm
    have h' : (S.filter fun ν => ν ≤ μ').Nonempty := ⟨μ', Finset.mem_filter.mpr ⟨hμ'S, le_rfl⟩⟩
    rw [targetOf_eq_some S strip h, Option.some.injEq] at hl
    rw [targetOf_eq_some S strip h', Option.some.injEq] at hl'
    rw [← hl, ← hl']
    obtain ⟨hm1, hm2, -⟩ := max'_filter_spec S h
    obtain ⟨hm1', -, hm3'⟩ := max'_filter_spec S h'
    have hmax' : (S.filter fun ν => ν ≤ μ').max' h' = μ' :=
      le_antisymm (max'_filter_spec S h').2.1 (hm3' _ hμ'S le_rfl)
    rw [hmax']
    exact hstrict _ hm1 _ hμ'S (hm2.trans_lt hμμ')

/-- A listed block's target is its own strip. -/
theorem ofFinset_Λ_listed (hlim : ∀ μ ∈ S, limitPart (strip μ) = strip μ)
    (hle : ∀ μ ∈ S, strip μ + N ≤ htop)
    (hstrict : ∀ μ ∈ S, ∀ μ' ∈ S, μ < μ' → strip μ < strip μ')
    (hRtop : R ≤ finitePart htop) {μ : Ordinal.{0}} (hμ : μ ∈ S) :
    (ofFinset N R hR S strip htop hlim hle hstrict hRtop).Λ μ = some (strip μ) := by
  classical
  have h : (S.filter fun ν => ν ≤ μ).Nonempty := ⟨μ, Finset.mem_filter.mpr ⟨hμ, le_rfl⟩⟩
  change targetOf S strip μ = some (strip μ)
  rw [targetOf_eq_some S strip h]
  congr 2
  exact le_antisymm (max'_filter_spec S h).2.1 ((max'_filter_spec S h).2.2 _ hμ le_rfl)

theorem ofFinset_listed (hlim : ∀ μ ∈ S, limitPart (strip μ) = strip μ)
    (hle : ∀ μ ∈ S, strip μ + N ≤ htop)
    (hstrict : ∀ μ ∈ S, ∀ μ' ∈ S, μ < μ' → strip μ < strip μ')
    (hRtop : R ≤ finitePart htop) (μ : Ordinal.{0}) :
    (ofFinset N R hR S strip htop hlim hle hstrict hRtop).listed μ ↔ μ ∈ S := Iff.rfl

end OfFinset

end BlockCode

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.PositiveFloor
section _Consolidated_004

/-! # The common visible positive floor, and bottom-reflecting transport on long rows

The reviewer's notes5 (`plan13.md` §2, 2026-09-18).  For a nonbottom `K`-visible `w`, the
**positive floor** `F_w x = ⊥` if `x = ⊥`, `max x w` otherwise, is a bottom-reflecting
normalized grade-`K` witness (`witness_positiveFloor`): replacement at any grade at most `K`
commutes with it (`positiveFloor_evr`), because replacement is monotone and fixes `w`.  The
visibility of `w` at `K` is what makes one common floor respect every active grade below `K`;
a floor visible only at a lower grade would not.

**Transport on unchanged long rows** (`map_respects_of_bottom_reflecting`,
`positiveFloor_respects`): a bounded replacement-commuting, bottom-reflecting scalar image of a
lawful section is lawful — from the ported source-block theorem
`map_respects_iff_rowBlockBottom`, since a bottom-reflecting map preserves the row-block bottom
law.  No source-shortness is assumed.  Also `flat_section`: replacing every positive value of a
lawful section by one `K`-visible `w` is lawful (a cap at a visible value).

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

/-! ## The floor -/

/-- The positive floor at `w`. -/
noncomputable def positiveFloor (w x : ExtOrd) : ExtOrd := if x = ⊥ then ⊥ else max x w

theorem positiveFloor_bot (w : ExtOrd) : positiveFloor w ⊥ = ⊥ := ite_eq_left rfl

theorem positiveFloor_of_ne {w x : ExtOrd} (hx : x ≠ ⊥) : positiveFloor w x = max x w :=
  ite_eq_right hx

theorem positiveFloor_eq_bot_iff {w x : ExtOrd} : positiveFloor w x = ⊥ ↔ x = ⊥ := by
  constructor
  · intro h
    by_contra hx
    rw [positiveFloor_of_ne hx] at h
    exact hx (le_bot_iff.mp ((le_max_left x w).trans h.le))
  · rintro rfl; exact positiveFloor_bot w

theorem positiveFloor_mono (w : ExtOrd) : Monotone (positiveFloor w) := by
  intro x y hxy
  by_cases hx : x = ⊥
  · rw [hx, positiveFloor_bot]; exact bot_le
  · have hy : y ≠ ⊥ := fun h => hx (le_bot_iff.mp (h ▸ hxy))
    rw [positiveFloor_of_ne hx, positiveFloor_of_ne hy]
    exact max_le_max hxy le_rfl

theorem le_positiveFloor {w x : ExtOrd} (hx : x ≠ ⊥) : w ≤ positiveFloor w x := by
  rw [positiveFloor_of_ne hx]; exact le_max_right _ _

theorem self_le_positiveFloor (w x : ExtOrd) : x ≤ positiveFloor w x := by
  by_cases hx : x = ⊥
  · rw [hx]; exact bot_le
  · rw [positiveFloor_of_ne hx]; exact le_max_left _ _

theorem positiveFloor_of_le {w x : ExtOrd} (hx : x ≠ ⊥) (h : w ≤ x) : positiveFloor w x = x := by
  rw [positiveFloor_of_ne hx]; exact max_eq_left h

/-- **Replacement commutes with the floor** at every grade at most the floor's visibility. -/
theorem positiveFloor_evr {w : ExtOrd} {K : ℕ} (hw : SelfVis K w) {k i : ℕ} (hk : k ≤ K)
    (hi : i ≤ k) (x : ExtOrd) :
    positiveFloor w (extVisibilityReplace x k i) =
      extVisibilityReplace (positiveFloor w x) k i := by
  by_cases hx : x = ⊥
  · rw [hx, extVisibilityReplace_bot, positiveFloor_bot, extVisibilityReplace_bot]
  · have hne : extVisibilityReplace x k i ≠ ⊥ := fun h => hx ((evr_eq_bot_iff k i).mp h)
    rw [positiveFloor_of_ne hne, positiveFloor_of_ne hx, (evr_monotone k i hi).map_max,
      evr_eq_self_of_selfVis (hw.mono hk) i]

/-- **The positive floor is a normalized grade-`K` witness.** -/
theorem witness_positiveFloor {w : ExtOrd} {K : ℕ} (hw : SelfVis K w) :
    Witness (gTop K) (positiveFloor w) where
  anti := (witness_id K).anti
  vis := (witness_id K).vis
  bot := positiveFloor_bot w
  mono := positiveFloor_mono w
  clause5 α k hle i hi := by
    by_cases hk : k ≤ K
    · exact positiveFloor_evr hw hk hi α
    · have h0 : positiveFloor w α = ⊥ := by
        rw [gTop, ite_eq_right hk] at hle
        exact le_bot_iff.mp hle
      have hα : α = ⊥ := positiveFloor_eq_bot_iff.mp h0
      rw [hα, extVisibilityReplace_bot, positiveFloor_bot, extVisibilityReplace_bot]

theorem boundedMap_positiveFloor {w : ExtOrd} {K : ℕ} (hw : SelfVis K w) :
    BoundedMap K (positiveFloor w) :=
  boundedMap_of_witness (witness_positiveFloor hw)

/-! ## Transport on unchanged long rows -/

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {sem : Semantics D}

/-- **Bottom-reflecting transport**: a bounded replacement-commuting, bottom-reflecting scalar
image of a lawful section is lawful on the unchanged rows. -/
theorem map_respects_of_bottom_reflecting {BJ : Finset ι × ℕ} {r : D.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r) {K : ℕ} (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K)
    {ν : ExtOrd → ExtOrd} (hν : BoundedMap K ν) (hrefl : ∀ x, ν x = ⊥ → x = ⊥) :
    RespectsSemanticsBelow sem BJ (fun d => ν (r d)) := by
  refine (map_respects_iff_rowBlockBottom hr hK hν).mpr ?_
  intro c d e hb hz
  have h0 := rowBlockBottom_of_respects hr c d e hb
  change min (ν (r (CellScheme.below.incl c d))) (ν (r c)) = ⊥ at hz
  change min (ν (r (CellScheme.below.incl c e))) (ν (r c)) = ⊥
  rw [← hν.mono.map_min] at hz ⊢
  rw [h0 (hrefl _ hz), hν.bot]

/-- **The floor transports lawfulness** through grade `K` on arbitrary unchanged rows. -/
theorem positiveFloor_respects {BJ : Finset ι × ℕ} {r : D.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r) {K : ℕ} (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K)
    {w : ExtOrd} (hw : SelfVis K w) :
    RespectsSemanticsBelow sem BJ (fun d => positiveFloor w (r d)) :=
  map_respects_of_bottom_reflecting hr hK (boundedMap_positiveFloor hw)
    (fun _ h => positiveFloor_eq_bot_iff.mp h)

/-- The whole-labelling form, on a scheme dominated by a top index. -/
theorem positiveFloor_respects_whole {top : Finset ι × ℕ} (htop : ∀ d, GradedLe (D.cell d) top)
    {r : Cell D → ExtOrd} (hr : RespectsSemantics sem r) {K : ℕ} (hK : top.2 ≤ K) {w : ExtOrd}
    (hw : SelfVis K w) : RespectsSemantics sem (fun d => positiveFloor w (r d)) :=
  RespectsSemantics.of_below_top htop
    (positiveFloor_respects (hr.toBelow top) (fun d => d.2.2.trans hK) hw)

/-- **The flat section**: capping every value at a `K`-visible `w` is lawful; on a section whose
positive values are all at least `w` this replaces every positive value by `w`. -/
theorem flat_section {BJ : Finset ι × ℕ} {r : D.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r) {K : ℕ} (hK : BJ.2 ≤ K) {w : ExtOrd}
    (hw : SelfVis K w) :
    RespectsSemanticsBelow sem BJ (fun d => min (r d) w) ∧
      ∀ d, w ≤ r d → min (r d) w = w :=
  ⟨hr.gradeCap (fun _ => w) (fun _ _ _ => le_rfl) (fun _ hk => hw.mono (hk.trans hK)),
    fun _ h => min_eq_right h⟩

end VaughtConjecture.Knight

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.RelativeLift
section _Consolidated_005

-- Ported from V-C 4d2e8cb. Only the unrelated model-side GuardActivation
-- import is removed; its scalar cancellation helper is proved locally.

/-! # The relative lifting theorem from one lawful reference template

The reviewer's notes3 relative lifting lemma (`guarded_probe_construction.md` §4), in full:
**every allowed pair has every relative old-face lift.**  Given an allowed pair `(u, v)`
(`RelativeData.Allowed`) and an arbitrary lawful replacement `u'` of the entire old face
agreeing with `u` below an `N`-visible cap `γ`, there is a lawful candidate labelling `v'`
with the literal root `u'|_B`, the same `γ`-reading as `v`, and `(u', v')` allowed
(`relative_lift`).  The four cases:

* **Case 0** — `u'` is outside the distinguished bottom-pattern class: install the new root by
  the candidate's bountifulness at `γ`; correctness is vacuous (`lift_case0`).
* **Case 1** — `u'` in the class, `c' = u'(C) ≤ γ`: the same lift; every relation at `c'` is
  retained since `c' ≤ γ`, `c'` is `N`-visible, and the references agree at `c'`
  (`correct_of_cap_le`).
* **Case 2** — in the class, `c' > γ`, high values requested, `d' = d(u') < γ`: the frame puts
  every exact value below `γ`, so the lift at `γ` fixes them literally; the high values keep a
  reading at least `d'` (`correct_of_dOf_lt`).
* **Case 3** — in the class, `c' > γ`, and no high values or `γ ≤ d'`: the **template image**
  `w = θ ∘ V` under the capped decoder of `u'` at the cap is lawful by same-bottom-pattern
  transport (long rows harmless: every reference is nonbottom in the class), has the
  `γ`-reading of `v`, and its root is `u'|_B ∧ c'`; the candidate's bountifulness at `c'`
  restores the literal root, retaining every `c'`-reading and hence the `γ`-reading
  (`template_image_respects`, `lift_case3`).  At `γ = ⊥` the `γ`-agreement is trivial and
  the lawfulness of `w` comes from its bottom pattern, not from a positive-cap argument.

The proof uses the **original candidate's** bountifulness and the template only; no
controller is added and no row changed.  Existence of the template and existence of the
legal guarded probe are separate conclusions, not supplied here.

**General cap (notes7).**  The cap is a full-scope grade-`N` cell of a possibly larger private
context; the pattern test, the donor and the decoder live on its lower domain, and the
correctness relations read only cells there (`Requests.sec`).  The marker reads at offset
`R < N`.  Cells above the cap are carried along untouched by `u'`, which is a lawful labelling
of the whole private scheme.  The selector's cap is retained by every lift
(`RelativeData.selector_cap_agree`).

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

/-! ## Meets under nested caps -/

theorem min_cap_of_le {x x' c' γ : ExtOrd} (h : c' ≤ γ) (hag : min x γ = min x' γ) :
    min x c' = min x' c' := by
  calc min x c' = min (min x γ) c' := by rw [min_assoc, min_eq_right h]
    _ = min (min x' γ) c' := by rw [hag]
    _ = min x' c' := by rw [min_assoc, min_eq_right h]

theorem min_min_of_le {x c c' : ExtOrd} (h : c' ≤ c) : min (min x c) c' = min x c' := by
  rw [min_assoc, min_eq_right h]

/-- `min e c = v` with `v < c` forces `e = v`. -/
theorem eq_of_min_eq_of_lt' {e c v : ExtOrd} (h : min e c = v) (hv : v < c) : e = v :=
by
  rcases le_total e c with he | he
  · simpa only [min_eq_left he] using h
  · exact (hv.ne ((min_eq_right he).symm.trans h).symm).elim

namespace RelativeData

variable {ιA ιQ : Type*} [DecidableEq ιA] [DecidableEq ιQ] {A : Finset ιA} {Q : Finset ιQ}
  {DA : CellScheme A} {semA : Semantics DA} {DQ : CellScheme Q} {semQ : Semantics DQ}
  (X : RelativeData DA semA DQ semQ)

theorem tOf_eq (u : Cell DA → ExtOrd) (f : Cell DQ) : X.req.tOf (X.req.sec u) f =
    min (extVisibilityReplace (u (X.req.ρ f).1) X.req.N (X.req.off f)) (u X.req.C) := rfl

theorem dOf_eq (u : Cell DA → ExtOrd) : X.req.dOf (X.req.sec u) =
    min (extVisibilityReplace (u X.req.a.1) X.req.N X.req.R) (u X.req.C) := rfl

/-- The correctness relations of a whole old labelling, read at the cap's label. -/
theorem correct_sec_iff (u : Cell DA → ExtOrd) (v : Cell DQ → ExtOrd) :
    X.req.Correct (X.req.sec u) v ↔
      (∀ z ∈ X.req.Z, min (v z) (u X.req.C) = ⊥) ∧
      (∀ f ∈ X.req.F, min (v f) (u X.req.C) = X.req.tOf (X.req.sec u) f) ∧
      ∀ y ∈ X.req.T, X.req.dOf (X.req.sec u) ≤ min (v y) (u X.req.C) := Iff.rfl

theorem R_le_N : X.req.R ≤ X.req.N := X.req.R_lt_N.le

/-- The cap's label is `N`-visible. -/
theorem cap_selfVis {u : Cell DA → ExtOrd} (hu : RespectsSemantics semA u) :
    SelfVis X.req.N (u X.req.C) := by
  have := (hu.orderly X.req.C).symm
  rwa [X.grade_C] at this

/-! ## Case 0 -/

/-- **Case 0**: outside the class, the root lift at `γ` suffices. -/
theorem lift_case0 {u v u' : _} (hall : X.Allowed u v) (hu' : RespectsSemantics semA u')
    {γ : ExtOrd} (hγ : SelfVis X.req.N γ) (hag : ∀ d, min (u' d) γ = min (u d) γ)
    (hcls : ¬ InClass X.ZA u') :
    ∃ v' : Cell DQ → ExtOrd, X.Allowed u' v' ∧ ∀ d, min (v' d) γ = min (v d) γ := by
  obtain ⟨-, hv, hroot, -⟩ := hall
  obtain ⟨v', hv', hr', hcap⟩ := X.lift_root hu' hv hγ
    (fun r => by rw [hroot r]; exact (hag _).symm)
  exact ⟨v', ⟨hu', hv', hr', fun h => absurd h hcls⟩, hcap⟩

/-! ## Case 1 -/

/-- **Case 1**: in the class with `c' ≤ γ`, correctness transfers to any `γ`-agreeing lift. -/
theorem correct_of_cap_le {u v u' v' : _} (hu' : RespectsSemantics semA u')
    (hC : X.req.Correct (X.req.sec u) v) {γ : ExtOrd} (hag : ∀ d, min (u' d) γ = min (u d) γ)
    (hc'γ : u' X.req.C ≤ γ) (hcap : ∀ d, min (v' d) γ = min (v d) γ) :
    X.req.Correct (X.req.sec u') v' := by
  rw [X.correct_sec_iff] at hC ⊢
  have hvisc' := X.cap_selfVis hu'
  have hc'c : u' X.req.C ≤ u X.req.C := by
    have h := hag X.req.C
    rw [min_eq_left hc'γ] at h
    exact h.trans_le (min_le_left _ _)
  refine ⟨?_, ?_, ?_⟩
  · intro z hz
    rw [min_cap_of_le hc'γ (hcap z), ← min_min_of_le hc'c, hC.1 z hz]
    exact min_eq_left bot_le
  · intro f hf
    have hi := X.off_lt f hf
    have e3 : min (u (X.req.ρ f).1) (u' X.req.C) = min (u' (X.req.ρ f).1) (u' X.req.C) :=
      (min_cap_of_le hc'γ (hag (X.req.ρ f).1)).symm
    rw [min_cap_of_le hc'γ (hcap f), ← min_min_of_le hc'c, hC.2.1 f hf, X.tOf_eq, X.tOf_eq,
      min_min_of_le hc'c, ← evr_min_of_selfVis hvisc' le_rfl hi, e3,
      evr_min_of_selfVis hvisc' le_rfl hi]
  · intro y hy
    have e1 : min (v' y) (u' X.req.C) = min (min (v y) (u X.req.C)) (u' X.req.C) :=
      (min_cap_of_le hc'γ (hcap y)).trans (min_min_of_le hc'c).symm
    have e2 : X.req.dOf (X.req.sec u') = min (X.req.dOf (X.req.sec u)) (u' X.req.C) := by
      rw [X.dOf_eq, X.dOf_eq, ← evr_min_of_selfVis hvisc' le_rfl X.R_le_N,
        min_cap_of_le hc'γ (hag X.req.a.1), evr_min_of_selfVis hvisc' le_rfl X.R_le_N,
        min_min_of_le hc'c]
    rw [e1, e2]
    exact min_le_min_right _ (hC.2.2 y hy)

/-! ## Case 2 -/

/-- **Case 2**: in the class with `c' > γ`, high values requested, and `d' < γ`: the frame
fixes every exact value below `γ`, so correctness transfers to any `γ`-agreeing lift. -/
theorem correct_of_dOf_lt {u v u' v' : _}
    (hcls : InClass X.ZA u) (hC : X.req.Correct (X.req.sec u) v) {γ : ExtOrd}
    (hγ : SelfVis X.req.N γ) (hag : ∀ d, min (u' d) γ = min (u d) γ)
    (hγc' : γ < u' X.req.C) (hd' : X.req.dOf (X.req.sec u') < γ)
    (hframe' : ∀ f ∈ X.req.F, X.req.tOf (X.req.sec u') f ≤ X.req.dOf (X.req.sec u'))
    (hcap : ∀ d, min (v' d) γ = min (v d) γ) :
    X.req.Correct (X.req.sec u') v' := by
  rw [X.correct_sec_iff] at hC ⊢
  have hcne : u X.req.C ≠ ⊥ := X.cap_ne_bot hcls
  have hγne : γ ≠ ⊥ := ne_bot_of_gt hd'
  have hcγ : γ ≤ u X.req.C := by
    have h := hag X.req.C
    rw [min_eq_right hγc'.le] at h
    exact min_eq_right_iff.mp h.symm
  -- `d' = R_{N,R}(u' a)` and `u a = u' a`
  have hd'eq : X.req.dOf (X.req.sec u') =
      extVisibilityReplace (u' X.req.a.1) X.req.N X.req.R := by
    rw [X.dOf_eq] at hd' ⊢
    rcases le_total (extVisibilityReplace (u' X.req.a.1) X.req.N X.req.R) (u' X.req.C)
      with h | h
    · rw [min_eq_left h]
    · rw [min_eq_right h] at hd'; exact absurd (hγc'.trans hd') (lt_irrefl _)
  have hua : u X.req.a.1 = u' X.req.a.1 := by
    have hlt : u' X.req.a.1 < γ := lt_of_evr_lt hγ (hd'eq ▸ hd')
    have h := hag X.req.a.1
    rw [min_eq_left hlt.le] at h
    exact eq_of_min_eq_of_lt' h.symm hlt
  have hdu : X.req.dOf (X.req.sec u) = X.req.dOf (X.req.sec u') := by
    rw [X.dOf_eq, hua, hd'eq]
    exact min_eq_left ((hd'eq ▸ hd').le.trans hcγ)
  refine ⟨?_, ?_, ?_⟩
  · intro z hz
    have hvz : v z = ⊥ := by
      rcases min_eq_bot.mp (hC.1 z hz) with h | h
      · exact h
      · exact absurd h hcne
    have h := hcap z
    rw [hvz, min_eq_left bot_le] at h
    rcases min_eq_bot.mp h with h' | h'
    · rw [h']; exact min_eq_left bot_le
    · exact absurd h' hγne
  · intro f hf
    have ht' : X.req.tOf (X.req.sec u') f < γ := (hframe' f hf).trans_lt hd'
    have ht'eq : X.req.tOf (X.req.sec u') f =
        extVisibilityReplace (u' (X.req.ρ f).1) X.req.N (X.req.off f) := by
      rw [X.tOf_eq] at ht' ⊢
      rcases le_total (extVisibilityReplace (u' (X.req.ρ f).1) X.req.N (X.req.off f))
        (u' X.req.C) with h | h
      · rw [min_eq_left h]
      · rw [min_eq_right h] at ht'; exact absurd (hγc'.trans ht') (lt_irrefl _)
    have huρ : u (X.req.ρ f).1 = u' (X.req.ρ f).1 := by
      have hlt : u' (X.req.ρ f).1 < γ := lt_of_evr_lt hγ (ht'eq ▸ ht')
      have h := hag (X.req.ρ f).1
      rw [min_eq_left hlt.le] at h
      exact eq_of_min_eq_of_lt' h.symm hlt
    have htu : X.req.tOf (X.req.sec u) f = X.req.tOf (X.req.sec u') f := by
      rw [X.tOf_eq, huρ, ht'eq]
      exact min_eq_left ((ht'eq ▸ ht').le.trans hcγ)
    have hvf : v f = X.req.tOf (X.req.sec u') f :=
      eq_of_min_eq_of_lt' ((hC.2.1 f hf).trans htu) (ht'.trans_le hcγ)
    have hv'f : v' f = X.req.tOf (X.req.sec u') f := by
      have h := hcap f
      rw [hvf, min_eq_left ht'.le] at h
      exact eq_of_min_eq_of_lt' h ht'
    rw [hv'f]
    exact min_eq_left (ht'.trans hγc').le
  · intro y hy
    have h1 : X.req.dOf (X.req.sec u') ≤ v y :=
      hdu ▸ (hC.2.2 y hy).trans (min_le_left _ _)
    have h2 : X.req.dOf (X.req.sec u') ≤ min (v' y) γ := by
      rw [hcap y]; exact le_min h1 hd'.le
    exact le_min (h2.trans (min_le_left _ _)) (hd'.trans hγc').le

/-! ## Case 3: the template image -/

section Template

variable {u' : Cell DA → ExtOrd} (hu' : RespectsSemantics semA u') (hcls' : InClass X.ZA u')
  {θ : ExtOrd → ExtOrd} (hθ : BoundedMap X.req.N θ) (hθle : ∀ x, θ x ≤ u' X.req.C)
  (hθe : ∀ d, θ (X.e d) = min (X.req.sec u' d) (u' X.req.C))

include hθ in
theorem θ_min (x y : ExtOrd) : θ (min x y) = min (θ x) (θ y) := hθ.mono.map_min

include hθ in
theorem θ_evr (x : ExtOrd) {i : ℕ} (hi : i ≤ X.req.N) :
    θ (extVisibilityReplace x X.req.N i) = extVisibilityReplace (θ x) X.req.N i :=
  hθ.comm x X.req.N i le_rfl hi

include hθe in
theorem θ_cap : θ (X.e X.req.capCell) = u' X.req.C := by
  rw [hθe, Requests.sec_capCell, min_self]

theorem tOf_e_eq (f : Cell DQ) : X.req.tOf X.e f =
    min (extVisibilityReplace (X.e (X.req.ρ f)) X.req.N (X.req.off f)) (X.e X.req.capCell) := rfl

theorem dOf_e_eq : X.req.dOf X.e =
    min (extVisibilityReplace (X.e X.req.a) X.req.N X.req.R) (X.e X.req.capCell) := rfl

include hu' hθ hθe in
/-- The decoder sends `t_f(e)` to `t_f(u')`. -/
theorem θ_tOf {f : Cell DQ} (hf : f ∈ X.req.F) :
    θ (X.req.tOf X.e f) = X.req.tOf (X.req.sec u') f := by
  rw [X.tOf_e_eq, X.tOf_eq, θ_min X hθ, θ_evr X hθ _ (X.off_lt f hf), θ_cap X hθe, hθe,
    Requests.sec_apply, evr_min_of_selfVis (X.cap_selfVis hu') le_rfl (X.off_lt f hf),
    min_assoc, min_self]

include hu' hθ hθe in
/-- The decoder sends `d(e)` to `d(u')`. -/
theorem θ_dOf : θ (X.req.dOf X.e) = X.req.dOf (X.req.sec u') := by
  rw [X.dOf_e_eq, X.dOf_eq, θ_min X hθ, θ_evr X hθ _ X.R_le_N, θ_cap X hθe, hθe,
    Requests.sec_apply, evr_min_of_selfVis (X.cap_selfVis hu') le_rfl X.R_le_N, min_assoc,
    min_self]

include hu' hθ hθe in
/-- The frame inequalities transport to `u'`. -/
theorem frame_transport (hT : X.req.T.Nonempty) {f : Cell DQ} (hf : f ∈ X.req.F) :
    X.req.tOf (X.req.sec u') f ≤ X.req.dOf (X.req.sec u') := by
  rw [← θ_tOf X hu' hθ hθe hf, ← θ_dOf X hu' hθ hθe]
  exact hθ.mono (X.frame hT f hf)

include hu' hθ hθe in
/-- On the exact requests, the template image reads `t_f(u')` under the cap. -/
theorem image_tOf {f : Cell DQ} (hf : f ∈ X.req.F) :
    min (θ (X.V f)) (u' X.req.C) = X.req.tOf (X.req.sec u') f := by
  rw [← θ_cap X hθe, ← θ_min X hθ, X.V_correct.2.1 f hf, θ_tOf X hu' hθ hθe hf]

include hu' hθ hθe in
/-- On the high requests, the template image reads at least `d(u')` under the cap. -/
theorem image_dOf {y : Cell DQ} (hy : y ∈ X.req.T) :
    X.req.dOf (X.req.sec u') ≤ min (θ (X.V y)) (u' X.req.C) := by
  rw [← θ_cap X hθe, ← θ_min X hθ, ← θ_dOf X hu' hθ hθe]
  exact hθ.mono (X.V_correct.2.2 y hy)

/-- The template is bottom on the requested-bottom cells. -/
theorem V_bot {z : Cell DQ} (hz : z ∈ X.req.Z) : X.V z = ⊥ := by
  rcases min_eq_bot.mp (X.V_correct.1 z hz) with h | h
  · exact h
  · exact absurd ((X.e_bot _).mp h) X.C_notin

include hθe in
/-- On the root, the template image is the capped old labelling. -/
theorem image_root (r : DQ.below X.root) :
    θ (X.V r.1) = min (u' (X.κ r).1) (u' X.req.C) := by
  rw [X.V_root r, hθe, Requests.sec_apply]

include hu' hcls' hθ hθe in
/-- **The template image is lawful** on the candidate, by same-bottom-pattern transport: in the
class every reference, the marker, and the cap are nonbottom, so the image has exactly the
template's bottom pattern. -/
theorem template_image_respects : RespectsSemantics semQ (fun d => θ (X.V d)) := by
  have hc'ne := X.cap_ne_bot hcls'
  have hpat : ∀ d : DQ.below X.top, θ (X.V d.1) = ⊥ ↔ X.V d.1 = ⊥ := by
    intro d
    constructor
    · intro h
      rcases X.cover d.1 with hz | hf | hy | ⟨r, hr⟩
      · exact X.V_bot hz
      · exfalso
        have h1 := image_tOf X hu' hθ hθe hf
        rw [h, min_eq_left bot_le, X.tOf_eq] at h1
        rcases min_eq_bot.mp h1.symm with h2 | h2
        · exact X.ρ_notin _ hf ((hcls' _).mp ((evr_eq_bot_iff _ _).mp h2))
        · exact hc'ne h2
      · exfalso
        have h1 := image_dOf X hu' hθ hθe hy
        rw [h, min_eq_left bot_le, le_bot_iff, X.dOf_eq] at h1
        rcases min_eq_bot.mp h1 with h2 | h2
        · exact X.a_notin ((hcls' _).mp ((evr_eq_bot_iff _ _).mp h2))
        · exact hc'ne h2
      · rw [← hr, image_root X hθe r] at h
        rcases min_eq_bot.mp h with h2 | h2
        · rw [← hr, X.V_root r]
          exact (X.e_bot _).mpr ((hcls' _).mp h2)
        · exact absurd h2 hc'ne
    · intro h
      rw [h, hθ.bot]
  exact RespectsSemantics.of_below_top X.below_top
    (map_respects_of_same_bottom_pattern (X.V_respects.toBelow X.top) (X.V_respects.toBelow X.top)
      (fun d => X.grade_le d.1) hθ hpat)

end Template

/-! ## The theorem -/

/-- **The relative lifting theorem** (notes3 §4): every allowed pair has every relative
old-face lift at every `N`-visible comparison cap, bottom included. -/
theorem relative_lift {u v u' : _} (hall : X.Allowed u v) (hu' : RespectsSemantics semA u')
    {γ : ExtOrd} (hγ : SelfVis X.req.N γ) (hag : ∀ d, min (u' d) γ = min (u d) γ) :
    ∃ v' : Cell DQ → ExtOrd, X.Allowed u' v' ∧ ∀ d, min (v' d) γ = min (v d) γ := by
  by_cases hcls' : InClass X.ZA u'
  swap
  · exact X.lift_case0 hall hu' hγ hag hcls'
  obtain ⟨hu, hv, hroot, hcorr⟩ := hall
  obtain ⟨θ, hθ, hθle, hθe⟩ := X.decoder hu' hcls'
  have hc'ne := X.cap_ne_bot hcls'
  have hvisc' := X.cap_selfVis hu'
  -- in the class with a positive cap, `u` is in the class too
  have hclsu : γ ≠ ⊥ → InClass X.ZA u := by
    intro hγne d
    rw [← bottom_pattern_of_cap_agreement hγne hag d.1]
    exact hcls' d
  by_cases hc'γ : u' X.req.C ≤ γ
  · -- Case 1
    have hγne : γ ≠ ⊥ := fun h => hc'ne (le_bot_iff.mp (h ▸ hc'γ))
    obtain ⟨v', hv', hr', hcap⟩ := X.lift_root hu' hv hγ
      (fun r => by rw [hroot r]; exact (hag _).symm)
    exact ⟨v', ⟨hu', hv', hr', fun _ =>
      X.correct_of_cap_le hu' (hcorr (hclsu hγne)) hag hc'γ hcap⟩, hcap⟩
  have hγc' : γ < u' X.req.C := not_le.mp hc'γ
  by_cases hcase2 : X.req.T.Nonempty ∧ X.req.dOf (X.req.sec u') < γ
  · -- Case 2
    obtain ⟨hT, hd'⟩ := hcase2
    have hγne : γ ≠ ⊥ := ne_bot_of_gt hd'
    obtain ⟨v', hv', hr', hcap⟩ := X.lift_root hu' hv hγ
      (fun r => by rw [hroot r]; exact (hag _).symm)
    exact ⟨v', ⟨hu', hv', hr', fun _ =>
      X.correct_of_dOf_lt (hclsu hγne) (hcorr (hclsu hγne)) hγ hag hγc' hd'
        (fun f hf => frame_transport X hu' hθ hθe hT hf) hcap⟩, hcap⟩
  -- Case 3
  have hT : X.req.T.Nonempty → γ ≤ X.req.dOf (X.req.sec u') := fun hT =>
    not_lt.mp fun h => hcase2 ⟨hT, h⟩
  set w : Cell DQ → ExtOrd := fun d => θ (X.V d) with hw
  have hwr : RespectsSemantics semQ w := template_image_respects X hu' hcls' hθ hθe
  have hwle : ∀ d, w d ≤ u' X.req.C := fun d => hθle _
  obtain ⟨v', hv', hr', hcap'⟩ := X.lift_root hu' hwr hvisc'
    (fun r => by
      change min (θ (X.V r.1)) (u' X.req.C) = _
      rw [image_root X hθe r, min_assoc, min_self])
  have hcapw : ∀ d, min (v' d) (u' X.req.C) = w d := fun d =>
    (hcap' d).trans (min_eq_left (hwle d))
  refine ⟨v', ⟨hu', hv', hr', fun _ => (X.correct_sec_iff u' v').mpr ⟨?_, ?_, ?_⟩⟩, ?_⟩
  · intro z hz
    rw [hcapw z]
    change θ (X.V z) = ⊥
    rw [X.V_bot hz, hθ.bot]
  · intro f hf
    rw [hcapw f, ← image_tOf X hu' hθ hθe hf]
    exact (min_eq_left (hwle f)).symm
  · intro y hy
    rw [hcapw y]
    exact (image_dOf X hu' hθ hθe hy).trans (min_le_left _ _)
  · -- the `γ`-reading
    intro d
    rw [← min_min_of_le hγc'.le (x := v' d), hcapw d]
    rcases eq_or_ne γ ⊥ with rfl | hγne
    · simp
    have hcls := hclsu hγne
    have hC := (X.correct_sec_iff u v).mp (hcorr hcls)
    have hcne := X.cap_ne_bot hcls
    have hcγ : γ ≤ u X.req.C := by
      have h := hag X.req.C
      rw [min_eq_right hγc'.le] at h
      exact min_eq_right_iff.mp h.symm
    rcases X.cover d with hz | hf | hy | ⟨r, hr⟩
    · have h1 : w d = ⊥ := by change θ (X.V d) = ⊥; rw [X.V_bot hz, hθ.bot]
      have h2 : v d = ⊥ := by
        rcases min_eq_bot.mp (hC.1 d hz) with h | h
        · exact h
        · exact absurd h hcne
      rw [h1, h2]
    · have h1 : min (w d) γ =
          min (extVisibilityReplace (u (X.req.ρ d).1) X.req.N (X.req.off d)) γ := by
        have hw' : min (w d) (u' X.req.C) = X.req.tOf (X.req.sec u') d :=
          image_tOf X hu' hθ hθe hf
        rw [← min_min_of_le hγc'.le (x := w d), hw', X.tOf_eq, min_min_of_le hγc'.le,
          ← evr_min_of_selfVis hγ le_rfl (X.off_lt d hf), hag,
          evr_min_of_selfVis hγ le_rfl (X.off_lt d hf)]
      have h2 : min (v d) γ =
          min (extVisibilityReplace (u (X.req.ρ d).1) X.req.N (X.req.off d)) γ := by
        rw [← min_min_of_le hcγ (x := v d), hC.2.1 d hf, X.tOf_eq, min_min_of_le hcγ]
      rw [h1, h2]
    · have hγd := hT ⟨d, hy⟩
      have h1 : min (w d) γ = γ := min_eq_right
        (hγd.trans ((image_dOf X hu' hθ hθe hy).trans (min_le_left _ _)))
      have hu'a : γ ≤ u' X.req.a.1 :=
        le_of_le_evr hγ X.req.R_lt_N (hγd.trans (min_le_left _ _))
      have hua : γ ≤ u X.req.a.1 := by
        have h := hag X.req.a.1
        rw [min_eq_right hu'a] at h
        exact min_eq_right_iff.mp h.symm
      have hdu : γ ≤ X.req.dOf (X.req.sec u) := by
        rw [X.dOf_eq]
        exact le_min (le_evr_of_le hγ hua _) hcγ
      have h2 : min (v d) γ = γ :=
        min_eq_right (hdu.trans ((hC.2.2 d hy).trans (min_le_left _ _)))
      rw [h1, h2]
    · rw [← hr]
      change min (θ (X.V r.1)) γ = min (v r.1) γ
      rw [image_root X hθe r, min_min_of_le hγc'.le, hag, hroot r]

end RelativeData

end VaughtConjecture.Knight

end

end _Consolidated_005
