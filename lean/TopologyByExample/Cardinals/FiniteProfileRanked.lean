/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.FiniteProfileBounds
public import Mathlib.Topology.Covering.Quotient

/-!
# Profiles from ranked finite covering spaces

A rank strictly increasing along proper generalizations descends along a covering
when the action preserves it. Each level loses the same factor in size. The
largest level still attains the width since an antichain lifts to an antichain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

open Cardinal Set Topology

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

open Classical in
/-- The size of a subset, as a sum for use in double counting. -/
def tally [Fintype X] (p : X → Prop) : ℕ := ∑ x, if p x then 1 else 0

open Classical in
omit [TopologicalSpace X] in
theorem tally_eq [Fintype X] (p : X → Prop) : tally p = Fintype.card {x // p x} := by
  simp only [tally, Finset.sum_boole, Nat.cast_id, Fintype.card_subtype]

/-- A ranking with extremal levels meeting every maximal chain and a level
attaining the upper bound on antichains. -/
structure Ranked [Fintype X] (r : X → ℕ) (lo mid hi d l s : ℕ) : Prop where
  strict : ∀ x y, x ⤳ y → x ≠ y → r y < r x
  above : ∀ x, ∃ y, r y = hi ∧ y ⤳ x
  below : ∀ x, ∃ y, r y = lo ∧ x ⤳ y
  upper : tally (fun x ↦ r x = hi) = d
  lower : tally (fun x ↦ r x = lo) = l
  middle : tally (fun x ↦ r x = mid) = s
  bound : ∀ p : X → Prop, (∀ x y, p x → p y → x ⤳ y → x = y) → tally p ≤ s

namespace Ranked

variable [Fintype X] {r : X → ℕ} {lo mid hi d l s n : ℕ}

theorem profile_t0 [T0Space X] (h : Ranked r lo mid hi d l s) (hn : Fintype.card X = n) :
    Profile X n n d l s l := by
  classical
  let enum (p : X → Prop) (j : ℕ) (c : tally p = j) :=
    (Fintype.equivFinOfCardEq ((tally_eq p).symm.trans c)).symm
  let he (i j : ℕ) (c : tally (fun x ↦ r x = i) = j) :=
    enum (fun x ↦ r x = i) j c
  have sep (i j : ℕ) (c : tally (fun x ↦ r x = i) = j)
      (x y : Fin j) (hxy : (he i j c x).val ⤳ (he i j c y).val) : x = y := by
    apply (he i j c).injective
    apply Subtype.ext
    by_contra hne
    have ht := h.strict _ _ hxy hne
    rw [(he i j c x).property, (he i j c y).property] at ht
    exact lt_irrefl _ ht
  have hl : lindelofDegree X = l := by
    refine lindelofDegree_of_generators (fun i ↦ (he lo l h.lower i).val) (sep lo l h.lower) ?_
    intro x
    obtain ⟨y, hy, hxy⟩ := h.below x
    exact ⟨(he lo l h.lower).symm ⟨y, hy⟩, by simpa using hxy⟩
  have hh : #X = n := by rw [mk_fintype, hn]
  refine profile hh ((weight_eq_mk X).trans hh)
    (density_of_generators (fun i ↦ (he hi d h.upper i).val) (sep hi d h.upper) ?_) hl ?_
    ((extent_eq_lindelofDegree X).trans hl)
  · intro x
    obtain ⟨y, hy, hyx⟩ := h.above x
    exact ⟨(he hi d h.upper).symm ⟨y, hy⟩, by simpa using hyx⟩
  · refine le_antisymm ((spread_le_iff X).mpr fun D hd ↦ ?_) ?_
    · have hb := h.bound (· ∈ D) (fun _ _ hx hy hxy ↦ hd.eq_of_specializes hxy hx hy)
      rw [tally_eq] at hb
      rw [mk_fintype]
      exact_mod_cast hb
    · rw [← mk_fin]
      exact mk_le_spread_of_specializes X (fun i ↦ (he mid s h.middle i).val) (sep mid s h.middle)

variable {G : Type} [Group G] [MulAction G X] {f : X → Y}

private theorem scale [Fintype Y] [Finite G] (hf : IsQuotientCoveringMap f G) (p : Y → Prop) :
    tally (fun x ↦ p (f x)) = Nat.card G * tally p := by
  classical
  unfold tally
  rw [← Fintype.sum_fiberwise f, Finset.mul_sum]
  refine Finset.sum_congr rfl fun y _ ↦ ?_
  obtain ⟨x, hx⟩ := hf.surjective y
  have hc : Fintype.card {x // f x = y} = Nat.card G := by
    rw [← Nat.card_eq_fintype_card]
    exact Nat.card_congr (hf.fiberEquivGroup (x := y) ⟨x, hx⟩)
  have e : ∀ z : {x // f x = y}, f z.val = y := fun z ↦ z.property
  simp only [e, Finset.sum_const, Finset.card_univ, hc, smul_eq_mul]

/-- For an invariant ranking the cardinalities and the width all divide
by the order of the deck group. -/
theorem quotient [Finite G] [T0Space Y] (h : Ranked r lo mid hi d l s)
    (hf : IsQuotientCoveringMap f G) (hr : ∀ g : G, ∀ x, r (g • x) = r x)
    {n' d' l' s' k : ℕ} (hk : Nat.card G = k) (hn : Fintype.card X = k * n')
    (hd : d = k * d') (hl : l = k * l') (hs : s = k * s') :
    Profile Y n' n' d' l' s' l' := by
  let : Finite Y := Finite.of_surjective _ hf.surjective
  let := Fintype.ofFinite Y
  subst k
  have hk : 0 < Nat.card G := Nat.card_pos
  let b := Function.surjInv hf.surjective
  have hb : ∀ y, f (b y) = y := Function.surjInv_eq hf.surjective
  let t := fun y ↦ r (b y)
  have ht (x) : t (f x) = r x := by
    obtain ⟨g, he⟩ := hf.apply_eq_iff_mem_orbit.mp (hb (f x))
    exact congrArg r he.symm |>.trans (hr g x)
  have count (i : ℕ) : tally (fun x ↦ r x = i) = Nat.card G * tally (fun y ↦ t y = i) := by
    simpa only [ht] using scale hf (fun y ↦ t y = i)
  have hn' := scale hf (fun _ ↦ True)
  simp only [tally, ↓reduceIte, Finset.sum_const, Finset.card_univ, smul_eq_mul, mul_one] at hn'
  refine profile_t0 (r := t) (lo := lo) (hi := hi) (mid := mid)
    ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ (Nat.eq_of_mul_eq_mul_left hk (hn'.symm.trans hn))
  · intro x y hxy hne
    have ho := hf.isCoveringMap.isOpenMap _ (isOpen_nhdsKer (s := {b y}))
    obtain ⟨z, hz, he⟩ := hxy.mem_open ho ⟨b y, subset_nhdsKer (mem_singleton _), hb y⟩
    rw [← he, ht]
    exact h.strict z (b y) (mem_nhdsKer_singleton.mp hz)
      (fun e ↦ hne (he.symm.trans ((congrArg f e).trans (hb y))))
  · intro x
    obtain ⟨y, hy, hxy⟩ := h.above (b x)
    exact ⟨f y, (ht y).trans hy, by simpa only [hb] using hxy.map hf.continuous⟩
  · intro x
    obtain ⟨y, hy, hxy⟩ := h.below (b x)
    exact ⟨f y, (ht y).trans hy, by simpa only [hb] using hxy.map hf.continuous⟩
  · exact Nat.eq_of_mul_eq_mul_left hk ((count hi).symm.trans (h.upper.trans hd))
  · exact Nat.eq_of_mul_eq_mul_left hk ((count lo).symm.trans (h.lower.trans hl))
  · exact Nat.eq_of_mul_eq_mul_left hk ((count mid).symm.trans (h.middle.trans hs))
  · intro p hp
    apply Nat.le_of_mul_le_mul_left _ hk
    rw [← scale hf, ← hs]
    refine h.bound _ fun x y hx hy hxy ↦ ?_
    have he := hp _ _ hx hy (hxy.map hf.continuous)
    by_contra hn
    apply (h.strict x y hxy hn).ne
    rw [← ht y, ← ht x, he]

end Ranked

end TopologyByExample.Cardinals.Unfloored
