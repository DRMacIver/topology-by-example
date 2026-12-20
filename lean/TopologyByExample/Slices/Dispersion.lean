/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Recognize
public import TopologyByExample.Theorems.UnionProfileFamily

/-!
# Dispersion constructions as catalogue profile families

The recognition theorem gives three families closed under unions of changes.
For bridges the initial profile has both arc signs negative. For the other
families the semilocal sign is fixed and the arc signs can change. The cut
point sign separates the smaller families from the bridges when local arc
connectedness fails.

The catalogue uses one-based labels for changes and zero-based property indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Pilot

/-- The property predicate in the order required by the catalogue. -/
def property (X : Type) [TopologicalSpace X] (i : Fin 16) : Prop := (prop i).Holds X

private def target (neg : List ℕ) (d : ℕ → Prop) (i : Fin 16) : Prop :=
  if i.val + 1 ∈ neg then d (i.val + 1) else ¬d (i.val + 1)

private theorem certify {seed : List ℕ → Prop} {neg fixed : List ℕ}
    (h : ∀ (ts : List (List ℕ)), (∀ t ∈ ts, seed t) →
      (∀ j ∈ fixed, ¬∃ t ∈ ts, j ∈ t) →
      ∀ r : Signs, (∀ i, r.toRow i = true ↔ target neg (fun j ↦ ∃ t ∈ ts, j ∈ t) i) →
        accepts r) : UnionProfileFamily 16 property seed neg fixed := by
  classical
  intro ts hs hf
  let p := target neg (fun j ↦ ∃ t ∈ ts, j ∈ t)
  let r : Slices.Row 16 := fun i ↦ decide (p i)
  have hr : ∀ i, (fromRow r).toRow i = true ↔ p i := by
    rw [show (fromRow r).toRow = r from rowEquiv.apply_symm_apply r]
    exact fun _ ↦ decide_eq_true_iff
  obtain ⟨X, top, hx⟩ := realize_of_accepts (h ts hs hf _ hr)
  exact ⟨X, top, fun i ↦ (matches_iff.mp hx i).trans (hr i)⟩

namespace Bridges

/-- Dependencies among the negative signs of the bridge and sum constructions. -/
abbrev seed (t : List ℕ) : Prop :=
  (9 ∈ t → 10 ∈ t) ∧ (16 ∈ t → 15 ∈ t) ∧ (5 ∈ t → 16 ∈ t) ∧
  (11 ∈ t → 6 ∈ t ∧ 12 ∈ t) ∧ (12 ∈ t → 16 ∈ t ∨ 11 ∈ t)

/-- Realise a finite union of compatible changes to the bridge profile. -/
theorem realise : UnionProfileFamily 16 property seed [7, 14] [7, 14] := by
  apply certify
  intro ts hs hf r h
  let d := fun j : ℕ ↦ ∃ t ∈ ts, j ∈ t
  have hsc : d 9 → d 10 := by
    rintro ⟨t, ht, hi⟩
    exact ⟨t, ht, (hs t ht).1 hi⟩
  have hcf : d 16 → d 15 := by
    rintro ⟨t, ht, hi⟩
    exact ⟨t, ht, (hs t ht).2.1 hi⟩
  have hgc : d 5 → d 16 := by
    rintro ⟨t, ht, hi⟩
    exact ⟨t, ht, (hs t ht).2.2.1 hi⟩
  have htd : d 11 → d 6 ∧ d 12 := by
    rintro ⟨t, ht, hi⟩
    obtain ⟨h₁, h₂⟩ := (hs t ht).2.2.2.1 hi
    exact ⟨⟨t, ht, h₁⟩, ⟨t, ht, h₂⟩⟩
  have hht : d 12 → d 16 ∨ d 11 := by
    rintro ⟨t, ht, hi⟩
    exact ((hs t ht).2.2.2.2 hi).imp (fun u ↦ ⟨t, ht, u⟩) fun u ↦ ⟨t, ht, u⟩
  have hl : r.l = true ↔ d 7 := h 6
  have ha : r.A = true ↔ d 14 := h 13
  have hg : r.g = true ↔ ¬d 5 := h 4
  have hd : r.D = true ↔ ¬d 6 := h 5
  have hs' : r.s = true ↔ ¬d 9 := h 8
  have hc : r.c = true ↔ ¬d 10 := h 9
  have ht : r.t = true ↔ ¬d 11 := h 10
  have hh : r.h = true ↔ ¬d 12 := h 11
  have hF : r.F = true ↔ ¬d 15 := h 14
  have hC : r.C = true ↔ ¬d 16 := h 15
  refine .inl ⟨Bool.eq_false_iff.mpr (mt hl.mp (hf 7 (by decide))),
    Bool.eq_false_iff.mpr (mt ha.mp (hf 14 (by decide))),
    fun x ↦ hs'.mpr (mt hsc (hc.mp x)), ?_⟩
  by_cases he : d 16
  · have hn := Bool.eq_false_iff.mpr (fun x ↦ hC.mp x he)
    have hn' := Bool.eq_false_iff.mpr (fun x ↦ hF.mp x (hcf he))
    by_cases k : d 11
    · exact .inr (.inr ⟨Bool.eq_false_iff.mpr (fun x ↦ ht.mp x k),
        Bool.eq_false_iff.mpr (fun x ↦ hh.mp x (htd k).2),
        Bool.eq_false_iff.mpr (fun x ↦ hd.mp x (htd k).1), .inr ⟨hn, hn'⟩⟩)
    exact .inr (.inl ⟨ht.mpr k, hn', hn⟩)
  have g := hg.mpr (mt hgc he)
  by_cases k : d 11
  · exact .inr (.inr ⟨Bool.eq_false_iff.mpr (fun x ↦ ht.mp x k),
      Bool.eq_false_iff.mpr (fun x ↦ hh.mp x (htd k).2),
      Bool.eq_false_iff.mpr (fun x ↦ hd.mp x (htd k).1), .inl ⟨hC.mpr he, g⟩⟩)
  exact .inl ⟨ht.mpr k, g, hh.mpr (fun e ↦ (hht e).elim he k), fun _ ↦ hC.mpr he⟩

/-- Change α₁. -/
theorem alpha : seed [1] := by simp [seed]
/-- Change the Baire sign. -/
theorem baire : seed [2] := by simp [seed]
/-- Change countable dimension. -/
theorem dimension : seed [3] := by simp [seed]
/-- Change countable π-weight. -/
theorem piWeight : seed [4] := by simp [seed]
/-- Change countable dispersion. -/
theorem dispersion : seed [6] := by simp [seed]
/-- Change semilocal contractibility. -/
theorem semilocal : seed [8] := by simp [seed]
/-- Lose both refinement properties. -/
theorem refinements : seed [9, 10] := by simp [seed]
/-- Lose subparacompactness. -/
theorem subpara : seed [10] := by simp [seed]
/-- Change the weight bound. -/
theorem weight : seed [13] := by simp [seed]
/-- Lose the fixed-point property. -/
theorem fixed : seed [15] := by simp [seed]
/-- Add an isolated point. -/
theorem point : seed [15, 16] := by simp [seed]
/-- Add infinitely many isolated points. -/
theorem naturals : seed [5, 15, 16] := by simp [seed]
/-- Add a disjoint circle. -/
theorem circle : seed [12, 15, 16] := by simp [seed]
/-- Attach a projective plane. -/
theorem projective : seed [6, 11, 12] := by simp [seed]

end Bridges

namespace Corners

/-- In the non-semilocal family a global arc sign or a cut point requires
local arcs. Without a cut point, local arcs require the Baire sign and one
of subparacompactness and global arc connectedness. -/
abbrev seed (t : List ℕ) : Prop :=
  (14 ∈ t → 7 ∈ t) ∧ (16 ∈ t → 7 ∈ t) ∧ (7 ∈ t → 16 ∈ t ∨ 2 ∈ t ∧ (10 ∈ t ∨ 14 ∈ t))

/-- Realise all unions of changes in the corner family. -/
theorem realise : UnionProfileFamily 16 property seed [2, 6, 7, 8, 10, 14, 16]
    [1, 3, 4, 5, 6, 8, 9, 11, 12, 13, 15] := by
  apply certify
  intro ts hs hf r h
  let d := fun j : ℕ ↦ ∃ t ∈ ts, j ∈ t
  have hb : r.b = true ↔ d 2 := h 1
  have hd : r.D = true ↔ d 6 := h 5
  have hl : r.l = true ↔ d 7 := h 6
  have hm : r.m = true ↔ d 8 := h 7
  have hc : r.c = true ↔ d 10 := h 9
  have ha : r.A = true ↔ d 14 := h 13
  have hk : r.C = true ↔ d 16 := h 15
  refine .inr ⟨(h 0).mpr (hf 1 (by decide)), (h 2).mpr (hf 3 (by decide)),
    (h 3).mpr (hf 4 (by decide)), (h 4).mpr (hf 5 (by decide)),
    Bool.eq_false_iff.mpr (mt hd.mp (hf 6 (by decide))), (h 8).mpr (hf 9 (by decide)),
    (h 10).mpr (hf 11 (by decide)), (h 11).mpr (hf 12 (by decide)),
    (h 12).mpr (hf 13 (by decide)), (h 14).mpr (hf 15 (by decide)),
    .inr ⟨mt hm.mp (hf 8 (by decide)), ?_⟩, ?_⟩
  · by_cases e : r.l
    · refine .inr ⟨e, ?_⟩
      obtain ⟨t, ht, hi⟩ := hl.mp e
      rcases (hs t ht).2.2 hi with u | ⟨u, v | v⟩
      · exact .inl (hk.mpr ⟨t, ht, u⟩)
      · exact .inr ⟨hb.mpr ⟨t, ht, u⟩, .inl (hc.mpr ⟨t, ht, v⟩)⟩
      · exact .inr ⟨hb.mpr ⟨t, ht, u⟩, .inr (ha.mpr ⟨t, ht, v⟩)⟩
    refine .inl ⟨e, fun a ↦ ?_⟩
    obtain ⟨t, ht, hi⟩ := ha.mp a
    exact e (hl.mpr ⟨t, ht, (hs t ht).1 hi⟩)
  · apply or_iff_not_imp_left.mpr
    intro e k
    obtain ⟨t, ht, hi⟩ := hk.mp k
    exact e (hl.mpr ⟨t, ht, (hs t ht).2.1 hi⟩)

/-- Retain Baireness. -/
theorem baire : seed [2] := by decide
/-- Retain subparacompactness. -/
theorem subpara : seed [10] := by decide
/-- Local arcs with a cut point. -/
theorem localCut : seed [7, 16] := by decide
/-- Both arc signs with a cut point. -/
theorem arcsCut : seed [7, 14, 16] := by decide
/-- Local arcs with Baireness and subparacompactness. -/
theorem restricted : seed [2, 7, 10] := by decide
/-- Both arc signs with Baireness. -/
theorem double : seed [2, 7, 14] := by decide

end Corners

namespace Squares

/-- The product with the Sierpiński space loses both arc signs. The family
keeps only the cases without a cut point when these signs are negative. -/
abbrev seed (t : List ℕ) : Prop :=
  (7 ∈ t ↔ 14 ∈ t) ∧ (7 ∈ t → 16 ∈ t)

/-- Realise all unions of changes to the semilocally contractible square profile. -/
theorem realise : UnionProfileFamily 16 property seed [6]
    [1, 3, 4, 5, 6, 8, 9, 10, 11, 12, 13, 15] := by
  apply certify
  intro ts hs hf r h
  let d := fun j : ℕ ↦ ∃ t ∈ ts, j ∈ t
  have hd : r.D = true ↔ d 6 := h 5
  have hl : r.l = true ↔ ¬d 7 := h 6
  have ha : r.A = true ↔ ¬d 14 := h 13
  have hk : r.C = true ↔ ¬d 16 := h 15
  have e : d 7 ↔ d 14 := exists_congr fun t ↦ and_congr_right fun ht ↦ (hs t ht).1
  refine .inr ⟨(h 0).mpr (hf 1 (by decide)), (h 2).mpr (hf 3 (by decide)),
    (h 3).mpr (hf 4 (by decide)), (h 4).mpr (hf 5 (by decide)),
    Bool.eq_false_iff.mpr (mt hd.mp (hf 6 (by decide))), (h 8).mpr (hf 9 (by decide)),
    (h 10).mpr (hf 11 (by decide)), (h 11).mpr (hf 12 (by decide)),
    (h 12).mpr (hf 13 (by decide)), (h 14).mpr (hf 15 (by decide)),
    .inl ⟨(h 7).mpr (hf 8 (by decide)), (h 9).mpr (hf 10 (by decide)),
      ha.trans (not_congr e.symm |>.trans hl.symm)⟩, ?_⟩
  by_cases k : r.C
  · refine .inl (hl.mpr ?_)
    rintro ⟨t, ht, hi⟩
    exact hk.mp k ⟨t, ht, (hs t ht).2 hi⟩
  exact .inr k

/-- Attach the finite-support space times an interval. -/
theorem tail : seed [2] := by decide
/-- Omit the final interval. -/
theorem noCut : seed [16] := by decide
/-- Omit the interval and take the Sierpiński product. -/
theorem product : seed [7, 14, 16] := by decide

end Squares

end TopologyByExample.Pilot
