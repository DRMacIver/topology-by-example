/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanGuessing.PathLevels
import Mathlib.Data.Fintype.EquivFin

/-!
# Finite readings and small bases

The coordinates seen at length n form a set of size at most n. Code their traces by
subsets of the first n natural numbers. Requiring a correct prediction from a fixed
length onwards defines a closed set, small on every fan along which the rate grows
sufficiently slowly. This remains true when finitely many successor stages intervene.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter
open scoped Finset

namespace TopologyByExample.Capturing.Guided

open OrdinalCombinatorics (OmegaOne)

variable {t : Finset OmegaOne} {x y : Point} {n i : ℕ} {R : Run}
  {L D C : ℕ → Finset OmegaOne} {Z : Set Point} {F : ℕ → Fan}
  {P : Prediction} {H : OmegaOne → ℕ} {a b : OmegaOne}

/-- A natural number for each of the finitely many coordinates. -/
def index (t : Finset OmegaOne) : t ≃ Fin t.card :=
  Fintype.equivFinOfCardEq (Fintype.card_coe t)

/-- The finite code of a trace. -/
@[expose] def read (t : Finset OmegaOne) (x : Point) : Finset ℕ :=
  ((Finset.univ : Finset t).filter fun a : t ↦ x a = true).image fun a ↦ (index t a).val

theorem read_subset (h : #t ≤ n) (x : Point) : read t x ⊆ Finset.range n := by
  intro j hj
  obtain ⟨a, -, rfl⟩ := Finset.mem_image.mp hj
  exact Finset.mem_range.mpr ((index t a).isLt.trans_le h)

private theorem mem_read (a : t) : (index t a).val ∈ read t x ↔ x a = true := by
  refine ⟨fun h ↦ ?_, fun h ↦ Finset.mem_image.mpr ⟨a, Finset.mem_filter.mpr
    ⟨Finset.mem_univ _, h⟩, rfl⟩⟩
  obtain ⟨d, hd, he⟩ := Finset.mem_image.mp h
  obtain rfl := (index t).injective (Fin.ext he)
  exact (Finset.mem_filter.mp hd).2

theorem read_eq_iff : read t x = read t y ↔ Agree t x y := by
  refine ⟨fun h a ha ↦ Bool.eq_iff_iff.mpr ?_, fun h ↦ ?_⟩
  · have he := mem_read (x := x) (t := t) ⟨a, ha⟩
    rw [h, mem_read] at he
    exact he.symm
  · unfold read
    exact congrArg (fun s : Finset t ↦ s.image fun a ↦ (index t a).val)
      (Finset.filter_congr fun (a : t) _ ↦ by rw [h a a.property])

/-- The base for a prediction, allowing errors up to length `i`. -/
@[expose] def base (P : Prediction) (D : ℕ → Finset OmegaOne) (i : ℕ) : Set Point :=
  {x | ∀ n ≥ i, read (D n) x ∈ P.choices n}

theorem base_closed (hd : IsLevel b D) (hl : IsLevel a L) (hb : b ≤ a)
    (x : Point) (h : ∀ m, ∃ y ∈ base P D i, Agree (L m) x y) : x ∈ base P D i := by
  intro n hn
  obtain ⟨m, hm⟩ := hl.exists_subset fun c hc ↦ (hd.lt n c hc).trans_le hb
  obtain ⟨y, hy, he⟩ := h m
  rw [read_eq_iff.mpr (he.mono hm)]
  exact hy n hn

private theorem representatives (Z : Set Point) (t : Finset OmegaOne) :
    ∃ f : Finset OmegaOne → Point, ∀ s ∈ traces Z t, f s ∈ Z ∧ trace t (f s) = s := by
  classical
  have h (s : Finset OmegaOne) (hs : s ∈ traces Z t) : ∃ x ∈ Z, trace t x = s :=
    (Finset.mem_filter.mp hs).2
  choose! f hf using h
  exact ⟨f, hf⟩

theorem base_slim (hv : Valid H P b) (hs : Slow P (fun k ↦ (F k).1)) (D : ℕ → Finset OmegaOne)
    (i : ℕ) : Slim (base P D i) D F := by
  intro r
  obtain ⟨l, hl⟩ := eventually_atTop.mp (hv.grows.eventually (eventually_ge_atTop r))
  filter_upwards [hs, eventually_ge_atTop i, eventually_ge_atTop l] with k hk hi hlk hF
  let n := (F k).1
  obtain ⟨f, hf⟩ := representatives (base P D i) (D n)
  have hc : #(traces (base P D i) (D n)) ≤ #(P.choices n) := by
    refine Finset.card_le_card_of_injOn (fun s ↦ read (D n) (f s))
      (fun s h ↦ (hf s h).1 n (hi.trans hF)) fun s h t h' he ↦ ?_
    rw [← (hf s h).2, ← (hf t h').2]
    exact trace_eq_iff.mpr (read_eq_iff.mp he)
  exact (Nat.pow_le_pow_left (hc.trans (hv.small n)) r).trans
    ((Nat.pow_le_pow_right (show 0 < width (P.rate n) from Nat.one_le_two_pow)
      ((hl n (hlk.trans hF)).trans (Nat.le_succ _))).trans (hk hF))

private theorem card_traces (Z : Set Point) {c d : Finset OmegaOne} (h : c ⊆ d)
    (t : Finset OmegaOne) : #(traces Z t) ≤ #(traces Z d) * 2 ^ #(t \ c) := by
  classical
  obtain ⟨f, hf⟩ := representatives Z t
  rw [← Finset.card_powerset, ← Finset.card_product]
  refine Finset.card_le_card_of_injOn (fun s ↦ (trace d (f s), trace (t \ c) (f s)))
    (fun s hs ↦ Finset.mem_product.mpr ⟨trace_mem_traces (hf s hs).1 _,
      Finset.mem_powerset.mpr trace_subset⟩) fun s hs u hu he ↦ ?_
  obtain ⟨h₁, h₂⟩ := Prod.mk.inj he
  rw [← (hf s hs).2, ← (hf u hu).2]
  refine trace_eq_iff.mpr fun a ha ↦ ?_
  by_cases hc : a ∈ c
  · exact trace_eq_iff.mp h₁ a (h hc)
  · exact trace_eq_iff.mp h₂ a (Finset.mem_sdiff.mpr ⟨ha, hc⟩)

/-- An estimate on the old coordinates and an estimate on the new coordinates together
give the estimate on the union. -/
theorem slim_later (hs : Slim Z D F) (ht : Thin C L F) (hc : ∀ᶠ n in atTop, C n ⊆ D n) :
    Slim Z L F := by
  intro r
  obtain ⟨n, hn⟩ := eventually_atTop.mp hc
  filter_upwards [hs (r * 2), ht (r * 2), eventually_ge_atTop n] with k hk hk' hn' hF
  refine (Nat.pow_le_pow_left (card_traces Z (hn _ (hn'.trans hF)) _) r).trans ?_
  apply (Nat.pow_le_pow_iff_left two_ne_zero).mp
  rw [← pow_mul, mul_pow, pow_two k]
  exact Nat.mul_le_mul (hk hF) (hk' hF)

end TopologyByExample.Capturing.Guided
