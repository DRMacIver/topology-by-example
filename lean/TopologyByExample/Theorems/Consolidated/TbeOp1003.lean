/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.List.GetD
public import Mathlib.Data.Nat.ChineseRemainder
public import Mathlib.Data.Nat.Nth
public import Mathlib.Data.Rat.Denumerable
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp1003`

Consolidated from 9 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp1003/BaireStep.lean
section _Consolidated_001

/-!
# Two topological steps for the necessity direction of TBE-OP-1003

* `exists_open_superset_regular`: a Lebesgue null set of reals lies in an open set `G` whose
  complement `F` is nonempty and meets every rational open interval that it meets in a set of
  positive measure (enlarge an open superset of measure `< 1` by the rational intervals that it
  covers up to a null set).
* `exists_rat_Ioo_subset_of_closed_cover`: if a nonempty closed set `F` is covered by countably
  many closed sets `C m`, then some rational open interval meets `F` and meets it inside one
  `C m` (the Baire category theorem in the complete space `F`).

These are the measure-theoretic and category steps of the argument of S. Shelah, *Every
null-additive set is meager-additive* (arXiv:math/9406228), Lemmas 7–9, in the form adapted to
the reals; the proofs here are routine and our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set MeasureTheory

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1003

/-- A null set of reals lies in an open set `G` with nonempty complement such that every rational
open interval meeting `Gᶜ` meets it in positive measure. -/
theorem exists_open_superset_regular {Z : Set ℝ} (hZ : volume Z = 0) :
    ∃ G : Set ℝ, IsOpen G ∧ Z ⊆ G ∧ (Gᶜ).Nonempty ∧
      ∀ q₁ q₂ : ℚ, (Ioo (q₁ : ℝ) q₂ ∩ Gᶜ).Nonempty → 0 < volume (Ioo (q₁ : ℝ) q₂ ∩ Gᶜ) := by
  obtain ⟨G₀, hZG₀, hG₀o, hG₀⟩ := Set.exists_isOpen_lt_of_lt Z 1 (by rw [hZ]; exact zero_lt_one)
  set G : Set ℝ := G₀ ∪ ⋃ (q : ℚ × ℚ) (_ : volume (Ioo (q.1 : ℝ) q.2 \ G₀) = 0),
    Ioo (q.1 : ℝ) q.2 with hG
  have hdiff : volume (G \ G₀) = 0 := by
    refine measure_mono_null (t := ⋃ (q : ℚ × ℚ) (_ : volume (Ioo (q.1 : ℝ) q.2 \ G₀) = 0),
      Ioo (q.1 : ℝ) q.2 \ G₀) ?_ ?_
    · rintro x ⟨hx | hx, hx₀⟩
      · exact absurd hx hx₀
      · obtain ⟨q, hq⟩ := mem_iUnion.1 hx
        obtain ⟨hq0, hxq⟩ := mem_iUnion.1 hq
        exact mem_iUnion.2 ⟨q, mem_iUnion.2 ⟨hq0, hxq, hx₀⟩⟩
    · refine (measure_iUnion_null fun q => ?_)
      by_cases hq : volume (Ioo (q.1 : ℝ) q.2 \ G₀) = 0
      · simp only [hq, iUnion_true]
      · simp only [hq, iUnion_of_empty, measure_empty]
  have hGo : IsOpen G :=
    hG₀o.union (isOpen_iUnion fun q => isOpen_iUnion fun _ => isOpen_Ioo)
  have hGlt : volume G < ⊤ := by
    calc volume G ≤ volume G₀ + volume (G \ G₀) := by
          calc volume G ≤ volume (G₀ ∪ G \ G₀) := by
                rw [union_sdiff_self]; exact measure_mono (μ := volume) subset_union_right
            _ ≤ _ := measure_union_le _ _
      _ < ⊤ := by rw [hdiff, add_zero]; exact hG₀.trans ENNReal.one_lt_top
  refine ⟨G, hGo, hZG₀.trans subset_union_left, ?_, fun q₁ q₂ hne => ?_⟩
  · by_contra h
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at h
    rw [h, Real.volume_univ] at hGlt
    exact lt_irrefl _ hGlt
  · refine pos_iff_ne_zero.2 fun h0 => ?_
    have hnull : volume (Ioo (q₁ : ℝ) q₂ \ G₀) = 0 := by
      refine measure_mono_null (t := (Ioo (q₁ : ℝ) q₂ ∩ Gᶜ) ∪ (G \ G₀)) ?_
        (measure_union_null h0 hdiff)
      rintro x ⟨hx, hx₀⟩
      by_cases hxG : x ∈ G
      · exact Or.inr ⟨hxG, hx₀⟩
      · exact Or.inl ⟨hx, hxG⟩
    obtain ⟨x, hx, hxG⟩ := hne
    exact hxG (Or.inr (mem_iUnion.2 ⟨(q₁, q₂), mem_iUnion.2 ⟨hnull, hx⟩⟩))

/-- If a nonempty closed set of reals is covered by countably many closed sets, some rational open
interval meets it, and meets it inside one of the closed sets. -/
theorem exists_rat_Ioo_subset_of_closed_cover {F : Set ℝ} (hF : IsClosed F) (hne : F.Nonempty)
    {C : ℕ → Set ℝ} (hC : ∀ m, IsClosed (C m)) (hcov : F ⊆ ⋃ m, C m) :
    ∃ q₁ q₂ : ℚ, ∃ m, (Ioo (q₁ : ℝ) q₂ ∩ F).Nonempty ∧ Ioo (q₁ : ℝ) q₂ ∩ F ⊆ C m := by
  have : CompleteSpace F := hF.completeSpace_coe
  have : Nonempty F := hne.to_subtype
  have hcl : ∀ m, IsClosed (((↑) : F → ℝ) ⁻¹' C m) := fun m =>
    (hC m).preimage continuous_subtypeVal
  have hU : ⋃ m, ((↑) : F → ℝ) ⁻¹' C m = univ := by
    refine eq_univ_of_forall fun y => ?_
    obtain ⟨m, hm⟩ := mem_iUnion.1 (hcov y.property)
    exact mem_iUnion.2 ⟨m, hm⟩
  obtain ⟨m, y, hy⟩ := nonempty_interior_of_iUnion_of_closed hcl hU
  obtain ⟨O, hOo, hOy⟩ : ∃ O : Set ℝ, IsOpen O ∧ (y : ℝ) ∈ O ∧ O ∩ F ⊆ C m := by
    have hint := isOpen_interior (s := ((↑) : F → ℝ) ⁻¹' C m)
    obtain ⟨O, hOo, hOeq⟩ := isOpen_induced_iff.1 hint
    refine ⟨O, hOo, ?_, fun z ⟨hzO, hzF⟩ => ?_⟩
    · have : y ∈ ((↑) : F → ℝ) ⁻¹' O := by rw [hOeq]; exact hy
      exact this
    · have hz : (⟨z, hzF⟩ : F) ∈ ((↑) : F → ℝ) ⁻¹' O := hzO
      rw [hOeq] at hz
      exact (interior_subset hz : (⟨z, hzF⟩ : F) ∈ ((↑) : F → ℝ) ⁻¹' C m)
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hOo _ hOy.1
  obtain ⟨q₁, hq₁⟩ := exists_rat_btwn (show (y : ℝ) - ε < y by linarith)
  obtain ⟨q₂, hq₂⟩ := exists_rat_btwn (show (y : ℝ) < y + ε by linarith)
  have hsub : Ioo (q₁ : ℝ) q₂ ⊆ O := by
    intro z hz
    refine hball ?_
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    constructor <;> linarith [hz.1, hz.2, hq₁.1, hq₁.2, hq₂.1, hq₂.2]
  exact ⟨q₁, q₂, m, ⟨y, ⟨hq₁.2, hq₂.1⟩, y.property⟩, fun z hz => hOy.2 ⟨hsub hz.1, hz.2⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1003

end
end _Consolidated_001

-- Source: TbeOp1003/Covers.lean
section _Consolidated_002

/-!
# Null sets by open boxes, and sets with small finite covers

Tools for TBE-OP-1003 (is the product of two null-additive sets of reals null-additive in the
plane?). This file sets up the vocabulary.

* `IsNull1` and `IsNull2` are the notions of Lebesgue null set used in the catalogue statement
  `TopologyByExample.OpenProblems.SelectionAndReals.NullAdditiveProductClosed`, copied verbatim
  from its local definitions: covers by sequences of open intervals (respectively open
  rectangles with ordered corners) all of whose partial sums of lengths (respectively areas)
  are below a prescribed `ε`.
* `HasSmallCovers h X` says that for every sequence of radii `ε n > 0` there are finite sets
  `F n` with at most `h n` points such that every point of `X` is eventually within `ε n` of
  `F n`. `HasSmallCovers2` is the planar analogue, measured coordinatewise (the sup metric).

These covering properties are modelled on a combinatorial form of null-additivity in
O. Zindulka, *Null-additive sets and packing measures* (preprint, arXiv:2610.05283): by its
Theorems 3.6 (iii) and 5.1, a set of reals is null-additive exactly when it has such small covers
with bound `h n = n`. Here only the elementary closure properties are proved: monotonicity and
the product rule `HasSmallCovers.prod`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1003

/-- A set of reals is null in the sense of the catalogue statement of TBE-OP-1003: for every
`ε > 0` it is covered by open intervals `(a n, b n)`, `a n ≤ b n`, all of whose partial sums of
lengths are `< ε`. -/
def IsNull1 (N : Set ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ a b : ℕ → ℝ, (∀ n, a n ≤ b n) ∧ N ⊆ ⋃ n, Ioo (a n) (b n) ∧
    ∀ k : ℕ, (Finset.range k).sum (fun n => b n - a n) < ε

/-- A planar set is null in the sense of the catalogue statement of TBE-OP-1003: for every
`ε > 0` it is covered by open rectangles with ordered corners all of whose partial sums of areas
are `< ε`. -/
def IsNull2 (N : Set (ℝ × ℝ)) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ a b c d : ℕ → ℝ, (∀ n, a n ≤ b n ∧ c n ≤ d n) ∧
    N ⊆ ⋃ n, Ioo (a n) (b n) ×ˢ Ioo (c n) (d n) ∧
    ∀ k : ℕ, (Finset.range k).sum (fun n => (b n - a n) * (d n - c n)) < ε

/-- `HasSmallCovers h X`: for every sequence of positive radii `ε` there are finite sets `F n` of
at most `h n` reals such that every point of `X` is, for all large `n`, within `ε n` of a point
of `F n`. -/
def HasSmallCovers (h : ℕ → ℕ) (X : Set ℝ) : Prop :=
  ∀ ε : ℕ → ℝ, (∀ n, 0 < ε n) → ∃ F : ℕ → Finset ℝ, (∀ n, (F n).card ≤ h n) ∧
    ∀ x ∈ X, ∀ᶠ n in atTop, ∃ y ∈ F n, |x - y| < ε n

/-- The planar analogue of `HasSmallCovers`, with distances measured coordinatewise: every point
of `Z` is, for all large `n`, within `ε n` in both coordinates of a point of `F n`. -/
def HasSmallCovers2 (h : ℕ → ℕ) (Z : Set (ℝ × ℝ)) : Prop :=
  ∀ ε : ℕ → ℝ, (∀ n, 0 < ε n) → ∃ F : ℕ → Finset (ℝ × ℝ), (∀ n, (F n).card ≤ h n) ∧
    ∀ z ∈ Z, ∀ᶠ n in atTop, ∃ y ∈ F n, |z.1 - y.1| < ε n ∧ |z.2 - y.2| < ε n

namespace HasSmallCovers

/-- Small covers pass to subsets and to larger bounds. -/
theorem mono {h h' : ℕ → ℕ} {X X' : Set ℝ} (H : HasSmallCovers h X) (hh : ∀ n, h n ≤ h' n)
    (hX : X' ⊆ X) : HasSmallCovers h' X' := by
  intro ε hε
  obtain ⟨F, hF, hcov⟩ := H ε hε
  exact ⟨F, fun n => (hF n).trans (hh n), fun x hx => hcov x (hX hx)⟩

/-- The product rule: if `X` has small covers with bound `h` and `Y` with bound `h'`, then
`X ×ˢ Y` has planar small covers with bound `h n * h' n` (use the products `F n ×ˢ F' n`). -/
theorem prod {h h' : ℕ → ℕ} {X Y : Set ℝ} (hX : HasSmallCovers h X)
    (hY : HasSmallCovers h' Y) : HasSmallCovers2 (fun n => h n * h' n) (X ×ˢ Y) := by
  intro ε hε
  obtain ⟨F, hF, hcovF⟩ := hX ε hε
  obtain ⟨G, hG, hcovG⟩ := hY ε hε
  refine ⟨fun n => F n ×ˢ G n, fun n => ?_, fun z hz => ?_⟩
  · rw [Finset.card_product]
    exact Nat.mul_le_mul (hF n) (hG n)
  · filter_upwards [hcovF z.1 hz.1, hcovG z.2 hz.2] with n ⟨y₁, hy₁, h₁⟩ ⟨y₂, hy₂, h₂⟩
    exact ⟨(y₁, y₂), Finset.mem_product.2 ⟨hy₁, hy₂⟩, h₁, h₂⟩

end HasSmallCovers

namespace HasSmallCovers2

/-- Planar small covers pass to subsets and to larger bounds. -/
theorem mono {h h' : ℕ → ℕ} {Z Z' : Set (ℝ × ℝ)} (H : HasSmallCovers2 h Z)
    (hh : ∀ n, h n ≤ h' n) (hZ : Z' ⊆ Z) : HasSmallCovers2 h' Z' := by
  intro ε hε
  obtain ⟨F, hF, hcov⟩ := H ε hε
  exact ⟨F, fun n => (hF n).trans (hh n), fun z hz => hcov z (hZ hz)⟩

/-- Planar small covers in indexed form: the points of `F n` are listed as `y n 0, …,
y n (h n - 1)`. -/
theorem exists_seq {h : ℕ → ℕ} {Z : Set (ℝ × ℝ)} (H : HasSmallCovers2 h Z) (ε : ℕ → ℝ)
    (hε : ∀ n, 0 < ε n) : ∃ y : ℕ → ℕ → ℝ × ℝ, ∀ z ∈ Z, ∀ᶠ n in atTop,
      ∃ i < h n, |z.1 - (y n i).1| < ε n ∧ |z.2 - (y n i).2| < ε n := by
  obtain ⟨F, hF, hcov⟩ := H ε hε
  refine ⟨fun n i => (F n).toList.getD i 0, fun z hz => ?_⟩
  filter_upwards [hcov z hz] with n ⟨w, hw, h₁, h₂⟩
  obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.1 (Finset.mem_toList.2 hw)
  refine ⟨i, lt_of_lt_of_le (by simpa only [Finset.length_toList] using hi) (hF n), ?_⟩
  rw [List.getD_eq_getElem _ _ hi]
  exact ⟨h₁, h₂⟩

end HasSmallCovers2

end TopologyByExample.OpenProblems.Solutions.TbeOp1003

end
end _Consolidated_002

-- Source: TbeOp1003/Gadget.lean
section _Consolidated_003

/-!
# Gadgets: digit-defined open sets of reals with independent translates

Vocabulary for the necessity direction of TBE-OP-1003 (every null-additive set of reals is
box-null). A *gadget* describes two consecutive mixed-radix digit slots: an index slot of radix
`R`, followed by a slot of radix `W = G * S` whose digit is a buffer digit (radix `G`) followed by
a digit of radix `S = ∏ q < R, p q`, the moduli `p q` being pairwise coprime. A cell index
`e : ℤ` has index digit `idx e = ⌊e / W⌋ mod R`; the predicate `PU` (resp. the shrunk predicate
`PV`) asks that the residue of `e` modulo `p (idx e)` be below `f (idx e)` (resp. lie in
`[1, f (idx e))`). A *gadget sequence* chains gadgets along a mixed-radix expansion of the reals:
gadget `j` reads slots `j` and `j + 1`. Its open sets `U j` are unions of open cells of width
`w j = 1 / M (j + 2)`, and `nullSet` is their upper limit.

The construction is our adaptation, to the reals, of the scheme of S. Shelah, *Every null-additive
set is meager-additive* (Israel J. Math. 89 (1995); arXiv:math/9406228), Lemma 10, where an
obstruction set with independent translates is built from disjoint blocks of binary digits. In
the reals translations carry, which T. Weiss, *Addendum* (Bull. Pol. Acad. Sci. Math. 62 (2014))
handles with prime radices; the gadgets here (moduli inside one slot, a buffer digit and a shrunk
predicate) are our own variant of that idea.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1003

/-- Data of one gadget: an index radix `R`, a buffer radix `G`, pairwise coprime moduli `p q`
and thresholds `1 ≤ f q ≤ p q` for `q < R`. -/
structure Gadget where
  /-- The radix of the index slot. -/
  R : ℕ
  /-- The radix of the buffer digit. -/
  G : ℕ
  /-- The moduli. -/
  p : ℕ → ℕ
  /-- The thresholds. -/
  f : ℕ → ℕ
  R_pos : 0 < R
  G_pos : 0 < G
  p_pos : ∀ q < R, 0 < p q
  p_coprime : ∀ q < R, ∀ q' < R, q ≠ q' → Nat.Coprime (p q) (p q')
  f_pos : ∀ q < R, 1 ≤ f q
  f_le : ∀ q < R, f q ≤ p q

namespace Gadget

variable (g : Gadget)

/-- The product of the moduli. -/
def S : ℕ := ∏ q ∈ Finset.range g.R, g.p q

/-- The radix of the second slot: a buffer digit followed by a digit of radix `S`. -/
def W : ℕ := g.G * g.S

/-- The number of cells in one period. -/
def Q : ℕ := g.R * g.W

/-- The index digit of a cell index. -/
def idx (e : ℤ) : ℕ := ((e / (g.W : ℤ)) % (g.R : ℤ)).toNat

/-- The predicate defining the open set of the gadget. -/
def PU (e : ℤ) : Prop := e % (g.p (g.idx e) : ℤ) < g.f (g.idx e)

/-- The shrunk predicate: it implies `PU e` and `PU (e - 1)`. -/
def PV (e : ℤ) : Prop :=
  1 ≤ e % (g.p (g.idx e) : ℤ) ∧ e % (g.p (g.idx e) : ℤ) < g.f (g.idx e)

instance : DecidablePred g.PU := fun e => by unfold PU; infer_instance

instance : DecidablePred g.PV := fun e => by unfold PV; infer_instance

end Gadget

/-- The union of the half-open cells `[c w, (c + 1) w)` over the integers `c` with `P c`. -/
def cellSet (w : ℝ) (P : ℤ → Prop) : Set ℝ := ⋃ (c : ℤ) (_ : P c), Ico (c * w) ((c + 1) * w)

/-- A sequence of gadgets along a mixed-radix expansion: the index radix of gadget `j + 1` is the
second radix of gadget `j`, the per-cell probabilities are at least `2⁻⁽ʲ⁺²⁾`, the densities at
most `2⁻ʲ`, and the buffer radix is at least `(j + 1)` times the index radix. -/
structure GadgetSeq where
  /-- The gadgets. -/
  gad : ℕ → Gadget
  chain : ∀ j, (gad (j + 1)).R = (gad j).W
  hε : ∀ j, ∀ q < (gad j).R, (1 / 2 : ℝ) ^ (j + 2) * (gad j).p q ≤ ((gad j).f q : ℝ) - 1
  hδ : ∀ j, ∀ q < (gad j).R, ((gad j).f q : ℝ) ≤ (1 / 2 : ℝ) ^ j * (gad j).p q
  hbuf : ∀ j, (j + 1) * (gad j).R ≤ (gad j).G

namespace GadgetSeq

variable (s : GadgetSeq)

/-- The radix of slot `j`. -/
def ρ (j : ℕ) : ℕ := (s.gad j).R

/-- The product of the first `j` radices. -/
def M (j : ℕ) : ℕ := ∏ i ∈ Finset.range j, s.ρ i

/-- The width of the cells of gadget `j`. -/
noncomputable def w (j : ℕ) : ℝ := ((s.M (j + 2) : ℕ) : ℝ)⁻¹

/-- The index digit of a real at gadget `j` (its digit in slot `j`). -/
noncomputable def dig (j : ℕ) (x : ℝ) : ℕ := (s.gad j).idx ⌊x / s.w j⌋

/-- The open set of gadget `j`. -/
noncomputable def U (j : ℕ) : Set ℝ :=
  ⋃ (c : ℤ) (_ : (s.gad j).PU c), Ioo (c * s.w j) ((c + 1) * s.w j)

/-- The upper limit of the open sets `U j`. -/
noncomputable def nullSet : Set ℝ := ⋂ m : ℕ, ⋃ (j : ℕ) (_ : m ≤ j), s.U j

end GadgetSeq

end TopologyByExample.OpenProblems.Solutions.TbeOp1003

end
end _Consolidated_003

-- Source: TbeOp1003/LebesgueBridge.lean
section _Consolidated_004

/-!
# Elementary null sets of reals are the Lebesgue null sets

Several catalogue statements define null subsets of `ℝ` elementarily: `N` is null when for every
`ε > 0` it is covered by open intervals `(a n, b n)` with `a n ≤ b n` whose lengths have all
partial sums below `ε`. This file proves that this is exactly `volume N = 0`
(`isElemNull_iff_volume_eq_zero`). The forward direction is countable subadditivity; the converse
unfolds Lebesgue measure as the Stieltjes outer measure of the identity (covers by half-open
intervals) and enlarges each half-open interval slightly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter MeasureTheory ENNReal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1003

/-- The elementary notion of a null set of reals used in the catalogue: for every `ε > 0` a cover
by open intervals `(a n, b n)`, `a n ≤ b n`, all of whose partial sums of lengths are `< ε`. -/
def IsElemNull (N : Set ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ a b : ℕ → ℝ, (∀ n, a n ≤ b n) ∧ N ⊆ ⋃ n, Ioo (a n) (b n) ∧
    ∀ k : ℕ, (Finset.range k).sum (fun n => b n - a n) < ε

/-- An elementary null set has measure at most every positive `ε`. -/
lemma volume_le_of_isElemNull {N : Set ℝ} (h : IsElemNull N) {ε : ℝ} (hε : 0 < ε) :
    volume N ≤ ENNReal.ofReal ε := by
  obtain ⟨a, b, hab, hcov, hsum⟩ := h ε hε
  have hnn : ∀ n, 0 ≤ b n - a n := fun n => sub_nonneg.2 (hab n)
  have hs : Summable fun n => b n - a n :=
    summable_of_sum_range_le hnn fun k => (hsum k).le
  calc volume N ≤ volume (⋃ n, Ioo (a n) (b n)) := measure_mono hcov
    _ ≤ ∑' n, volume (Ioo (a n) (b n)) := measure_iUnion_le _
    _ = ∑' n, ENNReal.ofReal (b n - a n) := by simp only [Real.volume_Ioo]
    _ = ENNReal.ofReal (∑' n, (b n - a n)) := (ENNReal.ofReal_tsum_of_nonneg hnn hs).symm
    _ ≤ ENNReal.ofReal ε :=
      ENNReal.ofReal_le_ofReal (hs.tsum_le_of_sum_range_le fun k => (hsum k).le)

/-- Elementary null sets have Lebesgue measure zero. -/
theorem volume_eq_zero_of_isElemNull {N : Set ℝ} (h : IsElemNull N) : volume N = 0 := by
  refine le_antisymm (ENNReal.le_of_forall_pos_le_add fun ε hε _ => ?_) bot_le
  rw [zero_add]
  have := volume_le_of_isElemNull h (ε := ε) (by exact_mod_cast hε)
  simpa only [ge_iff_le, ofReal_coe_nnreal] using this

/-- Lebesgue null sets are elementary null sets. -/
theorem isElemNull_of_volume_eq_zero {N : Set ℝ} (h : volume N = 0) : IsElemNull N := by
  intro ε hε
  -- a cover by sets of small total Stieltjes length
  have hout : StieltjesFunction.id.outer N = 0 := by
    obtain ⟨B, hNB, hBm, hB0⟩ := exists_measurable_superset_of_null h
    have hle : (inferInstance : MeasurableSpace ℝ) ≤
        StieltjesFunction.id.outer.caratheodory := by
      rw [BorelSpace.measurable_eq (α := ℝ)]; exact StieltjesFunction.id.borel_le_measurable
    have heq : (volume : Measure ℝ) = StieltjesFunction.id.outer.toMeasure hle :=
      Measure.ext_of_Ioc _ _ fun a b _ => by
        rw [MeasureTheory.toMeasure_apply _ _ measurableSet_Ioc, StieltjesFunction.outer_Ioc,
          Real.volume_Ioc]
        rfl
    have hB : StieltjesFunction.id.outer B = 0 := by
      rw [← MeasureTheory.toMeasure_apply _ hle hBm, ← heq, hB0]
    exact measure_mono_null hNB hB
  rw [StieltjesFunction.outer, OuterMeasure.ofFunction_apply] at hout
  have hpos : (0 : ℝ≥0∞) < ENNReal.ofReal (ε / 4) := ENNReal.ofReal_pos.2 (by linarith)
  rw [← hout] at hpos
  obtain ⟨t, ht⟩ := iInf_lt_iff.1 hpos
  obtain ⟨hcov, hsum⟩ := iInf_lt_iff.1 ht
  -- each piece lies in a half-open interval of almost the same length
  have hfin : ∀ n, StieltjesFunction.id.length (t n) < ⊤ := fun n =>
    lt_of_le_of_lt (le_tsum (fun i => StieltjesFunction.id.length (t i)) n)
      (hsum.trans ENNReal.ofReal_lt_top)
  have hpiece : ∀ n, ∃ c d : ℝ, t n ⊆ Ioc c d ∧ c ≤ d ∧
      ENNReal.ofReal (d - c) < StieltjesFunction.id.length (t n) +
        ENNReal.ofReal (ε / 8 * (1 / 2) ^ n) := by
    intro n
    have hδ : (0 : ℝ≥0∞) < ENNReal.ofReal (ε / 8 * (1 / 2) ^ n) :=
      ENNReal.ofReal_pos.2 (by positivity)
    have hlt : StieltjesFunction.id.length (t n) <
        StieltjesFunction.id.length (t n) + ENNReal.ofReal (ε / 8 * (1 / 2) ^ n) :=
      ENNReal.lt_add_right (hfin n).ne hδ.ne'
    rw [StieltjesFunction.length_eq] at hlt
    obtain ⟨c, hc⟩ := iInf_lt_iff.1 hlt
    obtain ⟨d, hd⟩ := iInf_lt_iff.1 hc
    obtain ⟨hsub, hcd⟩ := iInf_lt_iff.1 hd
    have hbot : (botSet : Set ℝ) = ∅ := by
      ext x; exact iff_of_false (fun hx => not_isBot x hx) (notMem_empty x)
    rw [hbot, sdiff_empty] at hsub
    refine ⟨c, max c d, hsub.trans (Ioc_subset_Ioc_right (le_max_right _ _)), le_max_left _ _,
      ?_⟩
    rw [StieltjesFunction.length_eq]
    rcases le_total c d with hle | hle
    · rw [max_eq_right hle]; exact hcd
    · rw [max_eq_left hle, sub_self, ENNReal.ofReal_zero]
      exact lt_of_le_of_lt bot_le hlt
  choose c d hsub hcd hlen using hpiece
  refine ⟨c, fun n => d n + ε / 8 * (1 / 2) ^ n, fun n => by
    have : 0 ≤ ε / 8 * (1 / 2 : ℝ) ^ n := by positivity
    linarith [hcd n], ?_, ?_⟩
  · intro x hx
    obtain ⟨n, hxn⟩ := mem_iUnion.1 (hcov hx)
    obtain ⟨h₁, h₂⟩ := hsub n hxn
    have : 0 < ε / 8 * (1 / 2 : ℝ) ^ n := by positivity
    exact mem_iUnion.2 ⟨n, h₁, by linarith⟩
  · intro k
    -- compare with the total length in `ℝ≥0∞`
    have hk : ENNReal.ofReal ((Finset.range k).sum fun n => d n - c n) ≤ ENNReal.ofReal (ε / 4) +
        ENNReal.ofReal (ε / 4) := by
      rw [ENNReal.ofReal_sum_of_nonneg fun n _ => sub_nonneg.2 (hcd n)]
      calc (Finset.range k).sum (fun n => ENNReal.ofReal (d n - c n))
          ≤ (Finset.range k).sum (fun n => StieltjesFunction.id.length (t n) +
              ENNReal.ofReal (ε / 8 * (1 / 2) ^ n)) :=
            Finset.sum_le_sum fun n _ => (hlen n).le
        _ = (Finset.range k).sum (fun n => StieltjesFunction.id.length (t n)) +
              (Finset.range k).sum (fun n => ENNReal.ofReal (ε / 8 * (1 / 2) ^ n)) :=
            Finset.sum_add_distrib
        _ ≤ ENNReal.ofReal (ε / 4) + ENNReal.ofReal (ε / 4) := by
          gcongr
          · exact (sum_le_tsum _).trans hsum.le
          · rw [← ENNReal.ofReal_sum_of_nonneg fun n _ => by positivity]
            refine ENNReal.ofReal_le_ofReal ?_
            rw [← Finset.mul_sum]
            have hg : (Finset.range k).sum (fun n => (1 / 2 : ℝ) ^ n) ≤ 2 := by
              have := sum_geometric_two_le k
              simpa only [one_div, inv_pow, ge_iff_le] using this
            nlinarith
    rw [← ENNReal.ofReal_add (by linarith) (by linarith)] at hk
    have hk' := (ENNReal.ofReal_le_ofReal_iff (by linarith)).1 hk
    have hgeom : (Finset.range k).sum (fun n => ε / 8 * (1 / 2 : ℝ) ^ n) ≤ ε / 4 := by
      rw [← Finset.mul_sum]
      have : (Finset.range k).sum (fun n => (1 / 2 : ℝ) ^ n) ≤ 2 := by
        have := sum_geometric_two_le k
        simpa only [one_div, inv_pow, ge_iff_le] using this
      nlinarith
    -- the enlarged lengths
    have hsplit : (Finset.range k).sum (fun n => d n + ε / 8 * (1 / 2) ^ n - c n) =
        (Finset.range k).sum (fun n => d n - c n) +
          (Finset.range k).sum (fun n => ε / 8 * (1 / 2 : ℝ) ^ n) := by
      rw [← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun n _ => by ring
    change (Finset.range k).sum (fun n => d n + ε / 8 * (1 / 2) ^ n - c n) < ε
    rw [hsplit]
    linarith

/-- **Elementary null sets of reals are exactly the Lebesgue null sets.** -/
theorem isElemNull_iff_volume_eq_zero (N : Set ℝ) : IsElemNull N ↔ volume N = 0 :=
  ⟨volume_eq_zero_of_isElemNull, isElemNull_of_volume_eq_zero⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1003

end
end _Consolidated_004

-- Source: TbeOp1003/Boxes.lean
section _Consolidated_005

/-!
# Covers by sequences of open rectangles

Bookkeeping for the planar null sets `IsNull2` of TBE-OP-1003. `RectCover N s` says that `N` is
covered by a sequence of open rectangles with ordered corners all of whose partial sums of areas
are at most `s`. The main facts are

* `rectCover_iUnion`: covers of countably many sets with summable bounds combine, through the
  pairing function `Nat.unpair`, into one cover of the union, bounded by the sum of the bounds;
* `rectCover_of_finite`: a finite doubly indexed family of rectangles is a cover;
* `isNull2_iUnion`: a countable union of null sets is null;
* `IsNull2.exists_frequently`: a null set is covered by one sequence of rectangles with summable
  areas such that each of its points lies in infinitely many of the rectangles.

All of this is the standard elementary measure theory of boxes, proved directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Finset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1003

/-- `RectCover N s`: `N` is covered by open rectangles `(a n, b n) × (c n, d n)` with
`a n ≤ b n` and `c n ≤ d n`, all of whose partial sums of areas are at most `s`. -/
def RectCover (N : Set (ℝ × ℝ)) (s : ℝ) : Prop :=
  ∃ a b c d : ℕ → ℝ, (∀ n, a n ≤ b n ∧ c n ≤ d n) ∧
    N ⊆ ⋃ n, Ioo (a n) (b n) ×ˢ Ioo (c n) (d n) ∧
    ∀ k : ℕ, ∑ n ∈ range k, (b n - a n) * (d n - c n) ≤ s

/-- Covers pass to subsets and to larger bounds. -/
theorem RectCover.mono {N N' : Set (ℝ × ℝ)} {s s' : ℝ} (H : RectCover N s) (hN : N' ⊆ N)
    (hs : s ≤ s') : RectCover N' s' := by
  obtain ⟨a, b, c, d, hab, hcov, hsum⟩ := H
  exact ⟨a, b, c, d, hab, hN.trans hcov, fun k => (hsum k).trans hs⟩

/-- `IsNull2` in terms of `RectCover`. -/
theorem isNull2_iff_rectCover {N : Set (ℝ × ℝ)} : IsNull2 N ↔ ∀ ε : ℝ, 0 < ε → RectCover N ε := by
  constructor
  · intro H ε hε
    obtain ⟨a, b, c, d, hab, hcov, hsum⟩ := H ε hε
    exact ⟨a, b, c, d, hab, hcov, fun k => (hsum k).le⟩
  · intro H ε hε
    obtain ⟨a, b, c, d, hab, hcov, hsum⟩ := H (ε / 2) (by positivity)
    exact ⟨a, b, c, d, hab, hcov, fun k => (hsum k).trans_lt (by linarith)⟩

/-- Null sets pass to subsets. -/
theorem IsNull2.mono {N N' : Set (ℝ × ℝ)} (H : IsNull2 N) (hN : N' ⊆ N) : IsNull2 N' :=
  isNull2_iff_rectCover.2 fun ε hε => (isNull2_iff_rectCover.1 H ε hε).mono hN le_rfl

/-- Partial sums along the enumeration `Nat.unpair` of `ℕ × ℕ` are bounded by any bound for the
sums over finite subsets of `ℕ × ℕ`. -/
theorem sum_range_unpair_le (g : ℕ × ℕ → ℝ) {S : ℝ}
    (h : ∀ t : Finset (ℕ × ℕ), ∑ x ∈ t, g x ≤ S) (k : ℕ) :
    ∑ j ∈ range k, g (Nat.unpair j) ≤ S := by
  rw [← Finset.sum_image (g := Nat.unpair) (fun x _ y _ hxy => by
    simpa only [Nat.pair_unpair] using congrArg (fun p : ℕ × ℕ => Nat.pair p.1 p.2) hxy)]
  exact h _

/-- A nonnegative double sequence whose rows have partial sums bounded by a summable sequence
`s` has all finite sums bounded by `∑' m, s m`. -/
theorem sum_finset_le_of_rows (g : ℕ × ℕ → ℝ) (hg : ∀ x, 0 ≤ g x) (s : ℕ → ℝ)
    (hs : Summable s) (hs0 : ∀ m, 0 ≤ s m) (hrow : ∀ m k, ∑ i ∈ range k, g (m, i) ≤ s m)
    (t : Finset (ℕ × ℕ)) : ∑ x ∈ t, g x ≤ ∑' m, s m := by
  set M := t.sup (fun x => max x.1 x.2) + 1
  have ht : t ⊆ range M ×ˢ range M := by
    intro x hx
    have hle : max x.1 x.2 ≤ t.sup (fun x => max x.1 x.2) :=
      Finset.le_sup (f := fun x => max x.1 x.2) hx
    simp only [Finset.mem_product, Finset.mem_range, M]
    omega
  calc ∑ x ∈ t, g x ≤ ∑ x ∈ range M ×ˢ range M, g x :=
        Finset.sum_le_sum_of_subset_of_nonneg ht fun x _ _ => hg x
    _ = ∑ m ∈ range M, ∑ i ∈ range M, g (m, i) := Finset.sum_product _ _ _
    _ ≤ ∑ m ∈ range M, s m := Finset.sum_le_sum fun m _ => hrow m M
    _ ≤ ∑' m, s m := hs.sum_le_tsum _ fun m _ => hs0 m

/-- Covers of countably many sets with summable bounds `s m` combine into a cover of the union
with bound `∑' m, s m`. -/
theorem rectCover_iUnion {N : ℕ → Set (ℝ × ℝ)} {s : ℕ → ℝ} (H : ∀ m, RectCover (N m) (s m))
    (hs : Summable s) (hs0 : ∀ m, 0 ≤ s m) : RectCover (⋃ m, N m) (∑' m, s m) := by
  choose a b c d hab hcov hsum using H
  refine ⟨fun j => a (Nat.unpair j).1 (Nat.unpair j).2,
    fun j => b (Nat.unpair j).1 (Nat.unpair j).2, fun j => c (Nat.unpair j).1 (Nat.unpair j).2,
    fun j => d (Nat.unpair j).1 (Nat.unpair j).2,
    fun j => hab _ _, ?_, fun k => ?_⟩
  · intro z hz
    obtain ⟨m, hm⟩ := mem_iUnion.1 hz
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov m hm)
    exact mem_iUnion.2 ⟨Nat.pair m i, by simpa [Nat.unpair_pair] using hi⟩
  · exact sum_range_unpair_le (fun x => (b x.1 x.2 - a x.1 x.2) * (d x.1 x.2 - c x.1 x.2))
      (sum_finset_le_of_rows _ (fun x => mul_nonneg (sub_nonneg.2 (hab x.1 x.2).1)
        (sub_nonneg.2 (hab x.1 x.2).2)) s hs hs0 (fun m k => hsum m k)) k

/-- A finite doubly indexed family of rectangles `(i, k)`, `i < H`, `k < L`, with ordered
corners, is a cover of any set it covers, with bound the total area. -/
theorem rectCover_of_finite {N : Set (ℝ × ℝ)} {H L : ℕ} {A B C D : ℕ → ℕ → ℝ} {s : ℝ}
    (hAB : ∀ i k, A i k ≤ B i k ∧ C i k ≤ D i k)
    (hcov : ∀ z ∈ N, ∃ i < H, ∃ k < L, z ∈ Ioo (A i k) (B i k) ×ˢ Ioo (C i k) (D i k))
    (hsum : ∑ i ∈ range H, ∑ k ∈ range L, (B i k - A i k) * (D i k - C i k) ≤ s) :
    RectCover N s := by
  classical
  let P : ℕ × ℕ → Prop := fun x => x.1 < H ∧ x.2 < L
  let pick : (ℕ → ℕ → ℝ) → ℕ → ℝ := fun F j =>
    if P (Nat.unpair j) then F (Nat.unpair j).1 (Nat.unpair j).2 else 0
  refine ⟨pick A, pick B, pick C, pick D, fun j => ?_, ?_, fun k => ?_⟩
  · simp only [pick]; split_ifs
    · exact hAB _ _
    · exact ⟨le_rfl, le_rfl⟩
  · intro z hz
    obtain ⟨i, hi, k, hk, hz⟩ := hcov z hz
    refine mem_iUnion.2 ⟨Nat.pair i k, ?_⟩
    have hP : P (i, k) := ⟨hi, hk⟩
    simpa [pick, hP, Nat.unpair_pair] using hz
  · let g : ℕ × ℕ → ℝ := fun x =>
      if P x then (B x.1 x.2 - A x.1 x.2) * (D x.1 x.2 - C x.1 x.2) else 0
    have hg0 : ∀ x, 0 ≤ g x := fun x => by
      simp only [g]; split_ifs
      · exact mul_nonneg (sub_nonneg.2 (hAB _ _).1) (sub_nonneg.2 (hAB _ _).2)
      · exact le_rfl
    have hterm : ∀ j, (pick B j - pick A j) * (pick D j - pick C j) = g (Nat.unpair j) := by
      intro j; simp only [pick, g]; split_ifs <;> ring
    simp only [hterm]
    refine sum_range_unpair_le g (fun t => ?_) k
    have hfin : ∑ x ∈ range H ×ˢ range L, g x ≤ s := by
      rw [Finset.sum_product]
      refine le_trans (le_of_eq ?_) hsum
      refine Finset.sum_congr rfl fun i hi => Finset.sum_congr rfl fun k hk => ?_
      simp only [Finset.mem_range.1 hi, Finset.mem_range.1 hk, and_self, ↓reduceIte, g, P]
    calc ∑ x ∈ t, g x = ∑ x ∈ t.filter P, g x := by
          rw [Finset.sum_filter]; exact Finset.sum_congr rfl fun x _ => by
            simp only [g]; split_ifs <;> rfl
      _ ≤ ∑ x ∈ range H ×ˢ range L, g x := by
          refine Finset.sum_le_sum_of_subset_of_nonneg (fun x hx => ?_) fun x _ _ => hg0 x
          obtain ⟨-, h1, h2⟩ := Finset.mem_filter.1 hx
          exact Finset.mem_product.2 ⟨Finset.mem_range.2 h1, Finset.mem_range.2 h2⟩
      _ ≤ s := hfin

/-- A countable union of planar null sets is null. -/
theorem isNull2_iUnion {S : ℕ → Set (ℝ × ℝ)} (H : ∀ m, IsNull2 (S m)) : IsNull2 (⋃ m, S m) := by
  refine isNull2_iff_rectCover.2 fun ε hε => ?_
  have hsum : Summable fun m : ℕ => ε / 4 * (1 / 2 : ℝ) ^ m :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  have htsum : ∑' m : ℕ, ε / 4 * (1 / 2 : ℝ) ^ m = ε / 2 := by
    rw [tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]; ring
  have := rectCover_iUnion (s := fun m : ℕ => ε / 4 * (1 / 2 : ℝ) ^ m)
    (fun m => isNull2_iff_rectCover.1 (H m) _ (by positivity)) hsum (fun m => by positivity)
  exact this.mono subset_rfl (by rw [htsum]; linarith)

/-- A null set is covered by a single sequence of open rectangles with ordered corners and
summable areas such that every point of the set lies in rectangles of arbitrarily large
index. -/
theorem IsNull2.exists_frequently {N : Set (ℝ × ℝ)} (H : IsNull2 N) :
    ∃ a b c d : ℕ → ℝ, (∀ n, a n ≤ b n ∧ c n ≤ d n) ∧
      Summable (fun n => (b n - a n) * (d n - c n)) ∧
      ∀ t ∈ N, ∀ J : ℕ, ∃ j ≥ J, t ∈ Ioo (a j) (b j) ×ˢ Ioo (c j) (d j) := by
  have H' := fun m : ℕ => isNull2_iff_rectCover.1 H ((1 / 2 : ℝ) ^ m) (by positivity)
  choose a b c d hab hcov hsum using H'
  have hgeo : Summable fun m : ℕ => (1 / 2 : ℝ) ^ m :=
    summable_geometric_of_lt_one (by norm_num) (by norm_num)
  refine ⟨fun j => a (Nat.unpair j).1 (Nat.unpair j).2,
    fun j => b (Nat.unpair j).1 (Nat.unpair j).2, fun j => c (Nat.unpair j).1 (Nat.unpair j).2,
    fun j => d (Nat.unpair j).1 (Nat.unpair j).2,
    fun j => hab _ _, ?_, fun t ht J => ?_⟩
  · refine summable_of_sum_range_le (c := ∑' m : ℕ, (1 / 2 : ℝ) ^ m)
      (fun j => mul_nonneg (sub_nonneg.2 (hab _ _).1) (sub_nonneg.2 (hab _ _).2)) fun k => ?_
    exact sum_range_unpair_le (fun x => (b x.1 x.2 - a x.1 x.2) * (d x.1 x.2 - c x.1 x.2))
      (sum_finset_le_of_rows _ (fun x => mul_nonneg (sub_nonneg.2 (hab x.1 x.2).1)
        (sub_nonneg.2 (hab x.1 x.2).2)) _ hgeo (fun m => by positivity)
        (fun m k => hsum m k)) k
  · obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov J ht)
    exact ⟨Nat.pair J i, Nat.left_le_pair J i, by simpa [Nat.unpair_pair] using hi⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1003

end
end _Consolidated_005

-- Source: TbeOp1003/CellMeasure.lean
section _Consolidated_006

/-!
# Measure of periodic unions of cells

For a cell width `w > 0` and a predicate `P` on the integers of period `Q`, the set
`cellSet w P` is a union of half-open cells `[c w, (c + 1) w)` whose pattern repeats every `Q`
cells, so its density is `A / Q`, where `A` counts the integers `c ∈ [0, Q)` with `P c`. The main
result, `volume_Ioo_inter_cellSet_le`, bounds the measure of its part inside an interval
`(a, b)` by `A / Q * (b - a + 3 Q w)`: the interval meets at most `(b - a) / w + 2` cells, which
are covered by `⌊L / Q⌋ + 1` windows of `Q` consecutive cells, each containing exactly `A` cells
of the union.

The counting is done by `card_filter_Ico_le`, which bounds the number of integers satisfying a
periodic predicate in an integer interval.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set MeasureTheory

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1003


/-- A predicate on the integers of period `Q` takes the same value at `c` and at `c % Q`. -/
theorem periodic_iff_emod {Q : ℕ} (P : ℤ → Prop) (hP : ∀ c : ℤ, P (c + Q) ↔ P c) (c : ℤ) :
    P c ↔ P (c % Q) := by
  have key : ∀ (d : ℤ) (k : ℤ), P (d + Q * k) ↔ P d := by
    intro d k
    induction k using Int.induction_on with
    | zero => simp only [mul_zero, add_zero]
    | succ k ih => rw [mul_add, mul_one, ← add_assoc, hP, ih]
    | pred k ih =>
      rw [← ih, ← hP (d + Q * (-(k : ℤ) - 1))]
      have : d + Q * (-(k : ℤ) - 1) + Q = d + Q * -(k : ℤ) := by ring
      rw [this]
  rw [← key (c % Q) (c / Q), Int.emod_add_mul_ediv]

/-- A window of `Q` consecutive integers contains as many integers satisfying a `Q`-periodic
predicate as `[0, Q)` does. -/
theorem card_filter_Ico_window {Q : ℕ} (hQ : 0 < Q) (P : ℤ → Prop) [DecidablePred P]
    (hP : ∀ c : ℤ, P (c + Q) ↔ P c) (n : ℤ) :
    ((Finset.Ico n (n + Q)).filter P).card =
      ((Finset.range Q).filter (fun c : ℕ => P (c : ℤ))).card := by
  have hQ' : (0 : ℤ) < Q := by exact_mod_cast hQ
  refine Finset.card_nbij' (fun c => (c % Q).toNat) (fun m => n + ((m - n) % Q)) ?_ ?_ ?_ ?_
  · intro c hc
    simp only [Finset.coe_filter, Finset.mem_Ico, Set.mem_ofPred_eq, Finset.mem_range] at hc ⊢
    have h0 := Int.emod_nonneg c hQ'.ne'
    have h1 := Int.emod_lt_of_pos c hQ'
    refine ⟨by omega, ?_⟩
    rw [Int.toNat_of_nonneg h0, ← periodic_iff_emod P hP]; exact hc.2
  · intro m hm
    simp only [Finset.coe_filter, Finset.mem_Ico, Set.mem_ofPred_eq, Finset.mem_range] at hm ⊢
    have h0 := Int.emod_nonneg ((m : ℤ) - n) hQ'.ne'
    have h1 := Int.emod_lt_of_pos ((m : ℤ) - n) hQ'
    refine ⟨⟨by omega, by omega⟩, ?_⟩
    rw [periodic_iff_emod P hP, Int.add_emod, Int.emod_emod_of_dvd _ (dvd_refl _),
      ← Int.add_emod, add_sub_cancel, Int.emod_eq_of_lt (by omega) (by omega)]
    exact hm.2
  · intro c hc
    simp only [Finset.coe_filter, Finset.mem_Ico, Set.mem_ofPred_eq] at hc
    have h0 := Int.emod_nonneg c hQ'.ne'
    simp only [Int.toNat_of_nonneg h0]
    rw [Int.sub_emod, Int.emod_emod_of_dvd _ (dvd_refl _), ← Int.sub_emod,
      Int.emod_eq_of_lt (by omega) (by omega)]
    ring
  · intro m hm
    simp only [Finset.coe_filter, Finset.mem_range, Set.mem_ofPred_eq] at hm
    have h0 := Int.emod_nonneg ((m : ℤ) - n) hQ'.ne'
    have h1 := Int.emod_lt_of_pos ((m : ℤ) - n) hQ'
    simp only
    rw [Int.add_emod, Int.emod_emod_of_dvd _ (dvd_refl _), ← Int.add_emod, add_sub_cancel,
      Int.emod_eq_of_lt (by omega) (by omega)]
    simp only [Int.toNat_natCast]

/-- An integer interval of length `m * Q` contains `m` times as many integers satisfying a
`Q`-periodic predicate as `[0, Q)` does. -/
theorem card_filter_Ico_mul {Q : ℕ} (hQ : 0 < Q) (P : ℤ → Prop) [DecidablePred P]
    (hP : ∀ c : ℤ, P (c + Q) ↔ P c) (n : ℤ) (m : ℕ) :
    ((Finset.Ico n (n + m * Q)).filter P).card =
      m * ((Finset.range Q).filter (fun c : ℕ => P (c : ℤ))).card := by
  induction m with
  | zero => simp only [CharP.cast_eq_zero, zero_mul, add_zero, Std.le_refl,
      Finset.Ico_eq_empty_of_le, Finset.filter_empty, Finset.card_empty]
  | succ m ih =>
    have hQ' : (0 : ℤ) ≤ Q := by positivity
    have hm : (0 : ℤ) ≤ m * Q := by positivity
    have hsplit : Finset.Ico n (n + ((m + 1 : ℕ) : ℤ) * Q) =
        Finset.Ico n (n + m * Q) ∪ Finset.Ico (n + m * Q) (n + m * Q + Q) := by
      rw [Finset.Ico_union_Ico_eq_Ico (by omega) (by omega)]; push_cast; ring_nf
    rw [hsplit, Finset.filter_union, Finset.card_union_of_disjoint
      (Finset.disjoint_filter_filter (Finset.Ico_disjoint_Ico_consecutive _ _ _)), ih,
      card_filter_Ico_window hQ P hP]
    ring

/-- An integer interval of length `L` contains at most `(L / Q + 1)` times as many integers
satisfying a `Q`-periodic predicate as `[0, Q)` does. -/
theorem card_filter_Ico_le {Q : ℕ} (hQ : 0 < Q) (P : ℤ → Prop) [DecidablePred P]
    (hP : ∀ c : ℤ, P (c + Q) ↔ P c) (n : ℤ) (L : ℕ) :
    ((Finset.Ico n (n + L)).filter P).card ≤
      (L / Q + 1) * ((Finset.range Q).filter (fun c : ℕ => P (c : ℤ))).card := by
  rw [← card_filter_Ico_mul hQ P hP n]
  refine Finset.card_le_card (Finset.filter_subset_filter _ (Finset.Ico_subset_Ico le_rfl ?_))
  have : L < (L / Q + 1) * Q := by
    rw [add_mul, one_mul]; exact Nat.lt_div_mul_add hQ
  have : (L : ℤ) < ((L / Q + 1 : ℕ) : ℤ) * Q := by exact_mod_cast this
  omega

/-- The part of a periodic union of cells inside an interval `(a, b)` has measure at most the
density of the cells times `b - a + 3 Q w`. -/
theorem volume_Ioo_inter_cellSet_le {w : ℝ} (hw : 0 < w) {Q : ℕ} (hQ : 0 < Q) (P : ℤ → Prop)
    [DecidablePred P] (hP : ∀ c : ℤ, P (c + Q) ↔ P c) {a b : ℝ} (hab : a ≤ b) :
    volume (Ioo a b ∩ cellSet w P) ≤
      ENNReal.ofReal ((((Finset.range Q).filter (fun c : ℕ => P (c : ℤ))).card : ℝ) / Q *
        (b - a + 3 * Q * w)) := by
  set A := ((Finset.range Q).filter (fun c : ℕ => P (c : ℤ))).card
  set n : ℤ := ⌊a / w⌋
  set L : ℕ := (⌊b / w⌋ - ⌊a / w⌋ + 1).toNat
  set S := (Finset.Ico n (n + L)).filter P
  have hfl : ⌊a / w⌋ ≤ ⌊b / w⌋ := Int.floor_mono (div_le_div_of_nonneg_right hab hw.le)
  have hL : (L : ℤ) = ⌊b / w⌋ - ⌊a / w⌋ + 1 := Int.toNat_of_nonneg (by omega)
  have hsub : Ioo a b ∩ cellSet w P ⊆ ⋃ c ∈ S, Ico (c * w) ((c + 1) * w) := by
    rintro x ⟨⟨hax, hxb⟩, hx⟩
    simp only [cellSet, mem_iUnion] at hx
    obtain ⟨c, hc, hcx, hxc⟩ := hx
    simp only [mem_iUnion]
    refine ⟨c, ?_, hcx, hxc⟩
    simp only [S, Finset.mem_filter, Finset.mem_Ico]
    refine ⟨⟨?_, ?_⟩, hc⟩
    · have h1 : a / w < c + 1 := by rw [div_lt_iff₀ hw]; linarith
      have h2 : (⌊a / w⌋ : ℝ) < c + 1 := lt_of_le_of_lt (Int.floor_le _) h1
      have h3 : ⌊a / w⌋ < c + 1 := by exact_mod_cast h2
      omega
    · have h1 : (c : ℝ) ≤ b / w := by rw [le_div_iff₀ hw]; linarith
      have h3 : c ≤ ⌊b / w⌋ := Int.le_floor.mpr h1
      omega
  have hcard : S.card ≤ (L / Q + 1) * A := card_filter_Ico_le hQ P hP n L
  have hvol : volume (Ioo a b ∩ cellSet w P) ≤ ENNReal.ofReal ((S.card : ℝ) * w) := by
    calc volume (Ioo a b ∩ cellSet w P)
        ≤ volume (⋃ c ∈ S, Ico ((c : ℝ) * w) ((c + 1) * w)) := measure_mono hsub
      _ ≤ ∑ c ∈ S, volume (Ico ((c : ℝ) * w) ((c + 1) * w)) := measure_biUnion_finset_le _ _
      _ = ∑ _c ∈ S, ENNReal.ofReal w := by
          refine Finset.sum_congr rfl fun c _ => ?_
          rw [Real.volume_Ico]; congr 1; ring
      _ = ENNReal.ofReal ((S.card : ℝ) * w) := by
          rw [Finset.sum_const, nsmul_eq_mul, ENNReal.ofReal_mul (by positivity),
            ENNReal.ofReal_natCast]
  refine hvol.trans (ENNReal.ofReal_le_ofReal ?_)
  set K := L / Q
  have hQr : (0 : ℝ) < Q := by exact_mod_cast hQ
  have hQ1 : (1 : ℝ) ≤ Q := by exact_mod_cast hQ
  have hKQ : (K : ℝ) * Q ≤ L := by exact_mod_cast Nat.div_mul_le_self L Q
  have hcardr : (S.card : ℝ) ≤ (K + 1) * A := by exact_mod_cast hcard
  have hLr : (L : ℝ) = ⌊b / w⌋ - ⌊a / w⌋ + 1 := by exact_mod_cast hL
  have hfb : (⌊b / w⌋ : ℝ) ≤ b / w := Int.floor_le _
  have hfa : a / w < ⌊a / w⌋ + 1 := Int.lt_floor_add_one _
  have hLw : (L : ℝ) * w ≤ b - a + 2 * w := by
    have : (L : ℝ) ≤ b / w - a / w + 2 := by linarith
    have h := mul_le_mul_of_nonneg_right this hw.le
    have e : (b / w - a / w + 2) * w = b - a + 2 * w := by field_simp
    linarith
  have hA : (0 : ℝ) ≤ A := Nat.cast_nonneg _
  rw [div_mul_eq_mul_div, le_div_iff₀ hQr]
  have h1 : (S.card : ℝ) * w * Q ≤ (K + 1) * A * w * Q := by
    have := mul_le_mul_of_nonneg_right hcardr (by positivity : (0 : ℝ) ≤ w * Q)
    linarith
  have h2 : ((K : ℝ) * Q + Q) * w ≤ b - a + 3 * Q * w := by nlinarith
  have h3 : (K + 1 : ℝ) * A * w * Q = A * (((K : ℝ) * Q + Q) * w) := by ring
  have h4 := mul_le_mul_of_nonneg_left h2 hA
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp1003

end
end _Consolidated_006

-- Source: TbeOp1003/GadgetCount.lean
section _Consolidated_007

/-!
# Counting cells of a gadget

Counting facts about the predicates `PU` and `PV` of a gadget `g`, over one period
`[0, Q)` of cell indices, `Q = R * W`, `W = G * S`.

* `idx_lt`, `PV.PU` and the `Q`-periodicity lemmas `idx_add_Q`, `PU_add_Q`, `PV_add_Q`;
* `card_PU_le`: the cells satisfying `PU` have density at most `δ` when every ratio
  `f q / p q` is at most `δ`;
* `card_bad_le`: for a finite set `C` of cell indices with distinct index digits, the cells `c`
  with `¬ PV (c - e)` for every `e ∈ C` have density at most
  `#C / G + (1 - ε) ^ ((#C + 1) / 2)` when every ratio `(f q - 1) / p q` is at least `ε`.

The second count writes a cell as `c = A * W + γ * S + b`. When the buffer digit `γ` differs
from those of the elements of `C`, the index digit of `c - e` does not depend on `b`, and the map
sending `e` to it is at most two-to-one; the residue of `c - e` modulo each modulus is that of
`b - e`. The Chinese remainder theorem (`card_filter_forall_mod_mem`) then counts the digits `b`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Finset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1003

/-- Counting by the Chinese remainder theorem: among the residues modulo the product of pairwise
coprime moduli `p q`, `q < n`, those whose residue modulo each `p q` lies in a prescribed set
`A q` number `∏ q, #(A q)`. -/
theorem card_filter_forall_mod_mem (p : ℕ → ℕ) (A : ℕ → Finset ℕ) (n : ℕ)
    (hp : ∀ q < n, 0 < p q) (hcop : ∀ q < n, ∀ q' < n, q ≠ q' → Nat.Coprime (p q) (p q'))
    (hA : ∀ q < n, A q ⊆ range (p q)) :
    ((range (∏ q ∈ range n, p q)).filter (fun b => ∀ q < n, b % p q ∈ A q)).card =
      ∏ q ∈ range n, (A q).card := by
  induction n with
  | zero => simp only [range_zero, prod_empty, range_one, not_lt_zero, IsEmpty.forall_iff,
      implies_true, filter_true, card_singleton]
  | succ n ih =>
    have ih' := ih (fun q hq => hp q (by omega))
      (fun q hq q' hq' h => hcop q (by omega) q' (by omega) h) (fun q hq => hA q (by omega))
    set P := ∏ q ∈ range n, p q with hP
    have hm : 0 < p n := hp n (by omega)
    have hPpos : 0 < P := prod_pos fun q hq => hp q (by simp only [mem_range] at hq; omega)
    have co : Nat.Coprime P (p n) :=
      Nat.Coprime.prod_left fun q hq => hcop q (by simp only [mem_range] at hq; omega) n (by omega)
        (by simp only [mem_range] at hq; omega)
    have hdvd : ∀ q < n, p q ∣ P := fun q hq => dvd_prod_of_mem _ (mem_range.2 hq)
    rw [prod_range_succ, prod_range_succ, ← hP, ← ih', ← card_product]
    refine card_bij' (fun b _ => (b % P, b % p n))
      (fun uv _ => (Nat.chineseRemainder co uv.1 uv.2 : ℕ)) ?_ ?_ ?_ ?_
    · intro b hb
      simp only [mem_filter, mem_range] at hb
      simp only [mem_product, mem_filter, mem_range]
      refine ⟨⟨Nat.mod_lt _ hPpos, fun q hq => ?_⟩, hb.2 n (by omega)⟩
      rw [Nat.mod_mod_of_dvd _ (hdvd q hq)]
      exact hb.2 q (by omega)
    · intro uv huv
      simp only [mem_product, mem_filter, mem_range] at huv
      have hv : uv.2 < p n := mem_range.1 (hA n (by omega) huv.2)
      have h1 := (Nat.chineseRemainder co uv.1 uv.2).prop.1
      have h2 := (Nat.chineseRemainder co uv.1 uv.2).prop.2
      simp only [mem_filter, mem_range]
      refine ⟨Nat.chineseRemainder_lt_mul co _ _ hPpos.ne' hm.ne', fun q hq => ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.1 hq with hq | rfl
      · rw [← Nat.mod_mod_of_dvd _ (hdvd q hq), h1, Nat.mod_eq_of_lt huv.1.1]
        exact huv.1.2 q hq
      · rw [h2, Nat.mod_eq_of_lt hv]
        exact huv.2
    · intro b hb
      simp only [mem_filter, mem_range] at hb
      have := Nat.chineseRemainder_modEq_unique co (a := b % P) (b := b % p n) (z := b)
        (Nat.mod_modEq b P).symm (Nat.mod_modEq b (p n)).symm
      have hlt := Nat.chineseRemainder_lt_mul co (b % P) (b % p n) hPpos.ne' hm.ne'
      unfold Nat.ModEq at this
      rwa [Nat.mod_eq_of_lt hb.1, Nat.mod_eq_of_lt hlt, eq_comm] at this
    · intro uv huv
      simp only [mem_product, mem_filter, mem_range] at huv
      have hv : uv.2 < p n := mem_range.1 (hA n (by omega) huv.2)
      have h1 := (Nat.chineseRemainder co uv.1 uv.2).prop.1
      have h2 := (Nat.chineseRemainder co uv.1 uv.2).prop.2
      unfold Nat.ModEq at h1 h2
      rw [h1, h2, Nat.mod_eq_of_lt huv.1.1, Nat.mod_eq_of_lt hv]

/-- Splitting a sum over `range (a * b)` into blocks of length `b`. -/
theorem sum_range_mul_eq {M : Type*} [AddCommMonoid M] (f : ℕ → M) (a b : ℕ) :
    ∑ c ∈ range (a * b), f c = ∑ i ∈ range a, ∑ j ∈ range b, f (i * b + j) := by
  induction a with
  | zero => simp only [zero_mul, range_zero, sum_empty]
  | succ a ih => rw [Nat.succ_mul, sum_range_add, ih, sum_range_succ]

/-- Floor division determined by bounds. -/
theorem int_ediv_eq_of_le_of_lt {y k m : ℤ} (hm : 0 < m) (h1 : k * m ≤ y) (h2 : y < (k + 1) * m) :
    y / m = k := by
  rw [show y = (y - k * m) + k * m by ring, Int.add_mul_ediv_right _ _ hm.ne',
    Int.ediv_eq_zero_of_lt (by linarith) (by linarith), zero_add]

/-- Subtracting one does not change the quotient when the remainder is positive. -/
theorem int_sub_one_ediv {e m : ℤ} (hm : 0 < m) (h : 1 ≤ e % m) : (e - 1) / m = e / m := by
  have h1 := Int.emod_lt_of_pos e hm
  have h2 := Int.ediv_mul_add_emod e m
  apply int_ediv_eq_of_le_of_lt hm <;> nlinarith

/-- Subtracting one lowers a positive remainder by one. -/
theorem int_sub_one_emod {e m : ℤ} (hm : 0 < m) (h : 1 ≤ e % m) : (e - 1) % m = e % m - 1 := by
  have h2 := Int.ediv_mul_add_emod e m
  have h3 := Int.ediv_mul_add_emod (e - 1) m
  rw [int_sub_one_ediv hm h] at h3
  linarith

/-- In `k` full periods of length `m`, exactly `k * f` numbers have residue below `f ≤ m`. -/
theorem card_filter_mod_lt (k m f : ℕ) (hf : f ≤ m) :
    ((range (k * m)).filter (fun r => r % m < f)).card = k * f := by
  rw [card_filter, sum_range_mul_eq]
  simp only [Nat.mul_add_mod_self_right]
  have : (range m).filter (fun j => j % m < f) = range f := by
    ext j
    simp only [mem_filter, mem_range]
    constructor
    · rintro ⟨h1, h2⟩; rwa [Nat.mod_eq_of_lt h1] at h2
    · intro h; exact ⟨by omega, by rwa [Nat.mod_eq_of_lt (by omega)]⟩
  rw [sum_congr rfl fun i _ => (card_filter _ _).symm, this, card_range, sum_const, card_range,
    smul_eq_mul]

namespace Gadget

variable (g : Gadget)

/-- The product of the moduli is positive. -/
theorem S_pos : 0 < g.S := prod_pos fun q hq => g.p_pos q (mem_range.1 hq)

/-- The second radix is positive. -/
theorem W_pos : 0 < g.W := Nat.mul_pos g.G_pos g.S_pos

/-- Each modulus divides `S`. -/
theorem p_dvd_S {q : ℕ} (hq : q < g.R) : g.p q ∣ g.S := dvd_prod_of_mem _ (mem_range.2 hq)

/-- `S` divides `W`. -/
theorem S_dvd_W : g.S ∣ g.W := Dvd.intro_left _ rfl

/-- Each modulus divides `W`, as integers. -/
theorem p_dvd_W {q : ℕ} (hq : q < g.R) : (g.p q : ℤ) ∣ (g.W : ℤ) :=
  Int.natCast_dvd_natCast.2 ((g.p_dvd_S hq).trans g.S_dvd_W)

/-- Each modulus divides the period `Q`, as integers. -/
theorem p_dvd_Q {q : ℕ} (hq : q < g.R) : (g.p q : ℤ) ∣ (g.Q : ℤ) :=
  (g.p_dvd_W hq).trans (Int.natCast_dvd_natCast.2 (Dvd.intro_left _ rfl))

/-- The index digit is below the index radix. -/
theorem idx_lt (e : ℤ) : g.idx e < g.R := by
  have hR : (0 : ℤ) < g.R := by exact_mod_cast g.R_pos
  unfold idx
  have h1 := Int.emod_nonneg (e / (g.W : ℤ)) hR.ne'
  have h2 := Int.emod_lt_of_pos (e / (g.W : ℤ)) hR
  omega

/-- The shrunk predicate at `e` gives the predicate at `e` and at `e - 1`. -/
theorem PV.PU {e : ℤ} (h : g.PV e) : g.PU e ∧ g.PU (e - 1) := by
  obtain ⟨h1, h2⟩ := h
  have hq := g.idx_lt e
  have hp : (0 : ℤ) < g.p (g.idx e) := by exact_mod_cast g.p_pos _ hq
  have hW : (0 : ℤ) < g.W := by exact_mod_cast g.W_pos
  have hWe : 1 ≤ e % (g.W : ℤ) := by
    have h0 := Int.emod_nonneg e hW.ne'
    by_contra hc
    have he : e % (g.W : ℤ) = 0 := by omega
    have : (g.p (g.idx e) : ℤ) ∣ e := (g.p_dvd_W hq).trans (Int.dvd_of_emod_eq_zero he)
    rw [Int.emod_eq_zero_of_dvd this] at h1
    omega
  have hidx : g.idx (e - 1) = g.idx e := by
    unfold idx
    rw [int_sub_one_ediv hW hWe]
  refine ⟨h2, ?_⟩
  unfold Gadget.PU
  rw [hidx, int_sub_one_emod hp h1]
  omega

/-- The index digit is `Q`-periodic. -/
theorem idx_add_Q (e : ℤ) : g.idx (e + g.Q) = g.idx e := by
  have hW : (g.W : ℤ) ≠ 0 := by exact_mod_cast g.W_pos.ne'
  unfold idx Q
  push_cast
  rw [Int.add_mul_ediv_right _ _ hW, Int.add_emod_right]

/-- Residues modulo the moduli are `Q`-periodic. -/
theorem emod_add_Q (e : ℤ) {q : ℕ} (hq : q < g.R) : (e + g.Q) % (g.p q : ℤ) = e % g.p q := by
  obtain ⟨k, hk⟩ := g.p_dvd_Q hq
  rw [hk, Int.add_mul_emod_self_left]

/-- The predicate `PU` is `Q`-periodic. -/
theorem PU_add_Q (e : ℤ) : g.PU (e + g.Q) ↔ g.PU e := by
  unfold PU
  rw [g.idx_add_Q, g.emod_add_Q e (g.idx_lt e)]

/-- The predicate `PV` is `Q`-periodic. -/
theorem PV_add_Q (e : ℤ) : g.PV (e + g.Q) ↔ g.PV e := by
  unfold PV
  rw [g.idx_add_Q, g.emod_add_Q e (g.idx_lt e)]

/-- The index digit of `A * W + r`, for `A < R` and `r < W`, is `A`. -/
theorem idx_block {A r : ℕ} (hA : A < g.R) (hr : r < g.W) :
    g.idx (((A * g.W + r : ℕ) : ℤ)) = A := by
  have hW : (0 : ℤ) < g.W := by exact_mod_cast g.W_pos
  unfold idx
  push_cast
  rw [add_comm, Int.add_mul_ediv_right _ _ hW.ne',
    Int.ediv_eq_zero_of_lt (by positivity) (by exact_mod_cast hr), zero_add,
    Int.emod_eq_of_lt (by positivity) (by exact_mod_cast hA)]
  simp only [Int.toNat_natCast]

/-- Multiples of `W` do not change residues modulo the moduli. -/
theorem emod_block (A : ℕ) (x : ℤ) {q : ℕ} (hq : q < g.R) :
    ((A : ℤ) * g.W + x) % (g.p q : ℤ) = x % g.p q := by
  obtain ⟨k, hk⟩ := g.p_dvd_W hq
  rw [hk, show (A : ℤ) * (g.p q * k) + x = x + g.p q * (A * k) by ring,
    Int.add_mul_emod_self_left]

/-- In the block of index digit `A`, exactly `(W / p A) * f A` cells satisfy `PU`. -/
theorem card_PU_block {A : ℕ} (hA : A < g.R) :
    ((range g.W).filter (fun r : ℕ => g.PU (((A * g.W + r : ℕ) : ℤ)))).card =
      g.W / g.p A * g.f A := by
  have hpA := g.p_pos A hA
  have hcongr : ∀ r ∈ range g.W, g.PU (((A * g.W + r : ℕ) : ℤ)) ↔ r % g.p A < g.f A := by
    intro r hr
    unfold Gadget.PU
    rw [g.idx_block hA (mem_range.1 hr)]
    push_cast
    rw [g.emod_block A _ hA]
    exact_mod_cast Iff.rfl
  rw [filter_congr hcongr]
  obtain ⟨k, hk⟩ := (g.p_dvd_S hA).trans g.S_dvd_W
  rw [hk, Nat.mul_div_cancel_left _ hpA, mul_comm (g.p A) k]
  exact card_filter_mod_lt k _ _ (g.f_le A hA)

/-- The density of `PU` in one period is at most `δ` when every `f q / p q` is at most `δ`. -/
theorem card_PU_le {δ : ℝ} (hδ : ∀ q < g.R, (g.f q : ℝ) ≤ δ * g.p q) :
    (((Finset.range g.Q).filter (fun c : ℕ => g.PU (c : ℤ))).card : ℝ) ≤ δ * g.Q := by
  rw [card_filter, Q, sum_range_mul_eq]
  rw [sum_congr rfl fun A hA => (card_filter _ _).symm]
  rw [sum_congr rfl fun A hA => g.card_PU_block (mem_range.1 hA)]
  push_cast
  calc ∑ A ∈ range g.R, ((g.W / g.p A : ℕ) : ℝ) * (g.f A : ℝ)
      ≤ ∑ A ∈ range g.R, ((g.W / g.p A : ℕ) : ℝ) * (δ * g.p A) := by
        refine sum_le_sum fun A hA => ?_
        exact mul_le_mul_of_nonneg_left (hδ A (mem_range.1 hA)) (by positivity)
    _ = ∑ _A ∈ range g.R, δ * g.W := by
        refine sum_congr rfl fun A hA => ?_
        have h : (g.W / g.p A : ℕ) * g.p A = g.W :=
          Nat.div_mul_cancel ((g.p_dvd_S (mem_range.1 hA)).trans g.S_dvd_W)
        have h' : ((g.W / g.p A : ℕ) : ℝ) * (g.p A : ℝ) = g.W := by exact_mod_cast h
        rw [← h']; ring
    _ = δ * (g.R * g.W) := by rw [sum_const, card_range, nsmul_eq_mul]; ring

/-- `W = G * S`, as integers. -/
theorem W_eq : (g.W : ℤ) = g.G * g.S := by unfold W; push_cast; rfl

/-- The quotient of `A W + γ S - e` by `W`. -/
theorem cell_ediv (A γ : ℕ) (e : ℤ) (hγ : γ < g.G) :
    ((A : ℤ) * g.W + γ * g.S - e) / g.W =
      A - e / g.W - (if (γ : ℤ) * g.S < e % g.W then 1 else 0) := by
  have hW : (0 : ℤ) < g.W := by exact_mod_cast g.W_pos
  have hS : (0 : ℤ) < g.S := by exact_mod_cast g.S_pos
  have h1 := Int.emod_nonneg e hW.ne'
  have h2 := Int.emod_lt_of_pos e hW
  have h3 := Int.ediv_mul_add_emod e (g.W : ℤ)
  have hγ' : ((γ : ℤ) + 1) * g.S ≤ g.W := by
    rw [g.W_eq]; exact mul_le_mul_of_nonneg_right (by exact_mod_cast hγ) hS.le
  have h0 : (0 : ℤ) ≤ γ * g.S := by positivity
  split_ifs with h
  · apply int_ediv_eq_of_le_of_lt hW <;> nlinarith
  · apply int_ediv_eq_of_le_of_lt hW <;> nlinarith

/-- Away from the buffer digit of `e`, adding `b < S` does not change the index digit. -/
theorem cell_shift (A γ b : ℕ) (e : ℤ) (hγ : γ < g.G) (hb : b < g.S)
    (hne : (γ : ℤ) ≠ e % g.W / g.S) :
    g.idx (((A * g.W + (γ * g.S + b) : ℕ) : ℤ) - e) = g.idx ((A : ℤ) * g.W + γ * g.S - e) := by
  have hW : (0 : ℤ) < g.W := by exact_mod_cast g.W_pos
  have hS : (0 : ℤ) < g.S := by exact_mod_cast g.S_pos
  have h1 := Int.emod_nonneg e hW.ne'
  have h2 := Int.emod_lt_of_pos e hW
  have h3 := Int.ediv_mul_add_emod e (g.W : ℤ)
  have h4 := Int.ediv_mul_le (e % g.W) hS.ne'
  have h5 := Int.lt_ediv_add_one_mul_self (e % g.W) hS
  have hγ' : ((γ : ℤ) + 1) * g.S ≤ g.W := by
    rw [g.W_eq]; exact mul_le_mul_of_nonneg_right (by exact_mod_cast hγ) hS.le
  have hb' : (b : ℤ) < g.S := by exact_mod_cast hb
  have hb0 : (0 : ℤ) ≤ b := by positivity
  have h0 : (0 : ℤ) ≤ γ * g.S := by positivity
  suffices H : ((A : ℤ) * g.W + γ * g.S + b - e) / g.W = ((A : ℤ) * g.W + γ * g.S - e) / g.W by
    unfold idx; push_cast; rw [← add_assoc, H]
  rw [g.cell_ediv A γ e hγ]
  set d := e % g.W / g.S
  rcases lt_or_gt_of_ne hne with h | h
  · have h' : ((γ : ℤ) + 1) * g.S ≤ d * g.S :=
      mul_le_mul_of_nonneg_right (by omega) hS.le
    split_ifs with hc
    · apply int_ediv_eq_of_le_of_lt hW <;> nlinarith
    · exfalso; nlinarith
  · have h' : (d + 1) * g.S ≤ (γ : ℤ) * g.S :=
      mul_le_mul_of_nonneg_right (by omega) hS.le
    split_ifs with hc
    · exfalso; nlinarith
    · apply int_ediv_eq_of_le_of_lt hW <;> nlinarith

/-- Residue of a cell index modulo a modulus. -/
theorem cell_emod (A γ b : ℕ) (e : ℤ) {q : ℕ} (hq : q < g.R) :
    (((A * g.W + (γ * g.S + b) : ℕ) : ℤ) - e) % (g.p q : ℤ) =
      (((b % g.p q : ℕ) : ℤ) - e) % g.p q := by
  obtain ⟨k, hk⟩ := g.p_dvd_W hq
  obtain ⟨l, hl⟩ : (g.p q : ℤ) ∣ g.S := Int.natCast_dvd_natCast.2 (g.p_dvd_S hq)
  have hb : (b : ℤ) = g.p q * (b / g.p q : ℕ) + (b % g.p q : ℕ) := by
    exact_mod_cast (Nat.div_add_mod b (g.p q)).symm
  rw [show ((A * g.W + (γ * g.S + b) : ℕ) : ℤ) = (A : ℤ) * g.W + (γ * g.S + b) by push_cast; ring,
    hk, hl, hb, show (A : ℤ) * (g.p q * k) + (γ * (g.p q * l) + (g.p q * ((b / g.p q : ℕ) : ℤ) +
    ((b % g.p q : ℕ) : ℤ))) - e = ((b % g.p q : ℕ) : ℤ) - e + g.p q * (A * k + γ * l +
    ((b / g.p q : ℕ) : ℤ)) by ring, Int.add_mul_emod_self_left]

end Gadget

/-- Residues avoiding a window of `f - 1` consecutive classes number at most `m - (f - 1)`. -/
theorem card_avoid_le (m f : ℕ) (e : ℤ) (hfm : f ≤ m) (T : Finset ℕ)
    (hT : T ⊆ (range m).filter
      (fun r : ℕ => ¬(1 ≤ ((r : ℤ) - e) % m ∧ ((r : ℤ) - e) % m < f))) :
    T.card + (f - 1) ≤ m := by
  have hY : f - 1 ≤ ((range m).filter
      (fun r : ℕ => 1 ≤ ((r : ℤ) - e) % m ∧ ((r : ℤ) - e) % m < f)).card := by
    rcases Nat.eq_zero_or_pos m with h | h
    · subst h
      have : f = 0 := by omega
      subst this
      simp only [zero_tsub, range_zero, CharP.cast_eq_zero, EuclideanDomain.mod_zero, sub_neg,
          filter_empty, card_empty, Std.le_refl]
    have hm : (0 : ℤ) < m := by exact_mod_cast h
    have key : ∀ t ∈ range (f - 1),
        ((((t + 1 : ℕ) + e) % m).toNat - e : ℤ) % m = (t + 1 : ℕ) := by
      intro t ht
      simp only [mem_range] at ht
      rw [Int.toNat_of_nonneg (Int.emod_nonneg _ hm.ne')]
      rw [Int.sub_emod, Int.emod_emod, ← Int.sub_emod, add_sub_cancel_right,
        Int.emod_eq_of_lt (by positivity) (by omega)]
    have := card_le_card_of_injOn (s := range (f - 1)) (t := (range m).filter
      (fun r : ℕ => 1 ≤ ((r : ℤ) - e) % m ∧ ((r : ℤ) - e) % m < f))
      (fun t : ℕ => ((((t + 1 : ℕ) : ℤ) + e) % m).toNat) (fun t ht => ?_) (fun t ht t' ht' h => ?_)
    · simpa only [tsub_le_iff_right, ge_iff_le, card_range] using this
    · have := key t ht
      simp only [coe_range, Set.mem_Iio] at ht
      simp only [coe_filter, mem_range, Set.mem_ofPred_eq]
      refine ⟨?_, ?_⟩
      · have := Int.emod_lt_of_pos (((t + 1 : ℕ) : ℤ) + e) hm
        omega
      · rw [this]; omega
    · have h1 := key t ht
      have h2 := key t' ht'
      simp only at h
      rw [h] at h1
      have : ((t + 1 : ℕ) : ℤ) = (t' + 1 : ℕ) := h1.symm.trans h2
      omega
  have hT' := card_le_card hT
  have := card_filter_add_card_filter_not (s := range m)
    (fun r : ℕ => 1 ≤ ((r : ℤ) - e) % m ∧ ((r : ℤ) - e) % m < f)
  rw [card_range] at this
  omega

namespace Gadget
variable (g : Gadget)

/-- Two indices of `C` with the same carry and the same index digit after subtraction from a
cell coincide. -/
theorem cell_inj {C : Finset ℤ} (hC : Set.InjOn g.idx C) (A γ : ℕ) (hγ : γ < g.G) {e e' : ℤ}
    (he : e ∈ C) (he' : e' ∈ C)
    (hβ : (γ : ℤ) * g.S < e % g.W ↔ (γ : ℤ) * g.S < e' % g.W)
    (h : g.idx ((A : ℤ) * g.W + γ * g.S - e) = g.idx ((A : ℤ) * g.W + γ * g.S - e')) :
    e = e' := by
  have hR : (0 : ℤ) < g.R := by exact_mod_cast g.R_pos
  apply hC he he'
  unfold idx at h ⊢
  rw [g.cell_ediv A γ e hγ, g.cell_ediv A γ e' hγ] at h
  set u := e / (g.W : ℤ)
  set u' := e' / (g.W : ℤ)
  have key : ∀ c : ℤ, (c - u) % g.R = (c - u') % g.R → u % g.R = u' % g.R := by
    intro c hc
    rw [Int.emod_eq_emod_iff_emod_sub_eq_zero] at hc ⊢
    have : (g.R : ℤ) ∣ (c - u) - (c - u') := Int.dvd_of_emod_eq_zero hc
    have h2 : (g.R : ℤ) ∣ u - u' := by
      have := dvd_neg.2 this
      rwa [show -((c - u) - (c - u')) = u - u' by ring] at this
    exact Int.emod_eq_zero_of_dvd h2
  have n1 := Int.emod_nonneg ((A : ℤ) - u - (if (γ : ℤ) * g.S < e % g.W then 1 else 0)) hR.ne'
  have n2 := Int.emod_nonneg ((A : ℤ) - u' - (if (γ : ℤ) * g.S < e' % g.W then 1 else 0)) hR.ne'
  have h' : ((A : ℤ) - u - (if (γ : ℤ) * g.S < e % g.W then 1 else 0)) % g.R =
      ((A : ℤ) - u' - (if (γ : ℤ) * g.S < e' % g.W then 1 else 0)) % g.R := by omega
  rw [show ((A : ℤ) - u - (if (γ : ℤ) * g.S < e % g.W then 1 else 0)) =
      ((A : ℤ) - (if (γ : ℤ) * g.S < e % g.W then 1 else 0)) - u by ring,
    show ((A : ℤ) - u' - (if (γ : ℤ) * g.S < e' % g.W then 1 else 0)) =
      ((A : ℤ) - (if (γ : ℤ) * g.S < e % g.W then 1 else 0)) - u' by
        rw [if_congr hβ rfl rfl]; ring] at h'
  rw [key _ h']

/-- The fibres of the index digit of `c - e`, as `e` runs over `C`, have at most two elements. -/
theorem cell_fibre {C : Finset ℤ} (hC : Set.InjOn g.idx C) (A γ : ℕ) (hγ : γ < g.G) (q : ℕ) :
    (C.filter (fun e => g.idx ((A : ℤ) * g.W + γ * g.S - e) = q)).card ≤ 2 := by
  rw [← card_filter_add_card_filter_not (fun e : ℤ => (γ : ℤ) * g.S < e % g.W)]
  have h1 : ∀ P : Prop, ∀ [Decidable P], ((C.filter
      (fun e => g.idx ((A : ℤ) * g.W + γ * g.S - e) = q)).filter
      (fun e : ℤ => ((γ : ℤ) * g.S < e % g.W ↔ P))).card ≤ 1 := by
    intro P _
    refine card_le_one.2 fun e he e' he' => ?_
    simp only [mem_filter] at he he'
    exact g.cell_inj hC A γ hγ he.1.1 he'.1.1 (he.2.trans he'.2.symm) (he.1.2.trans he'.1.2.symm)
  have a := h1 True
  have b := h1 False
  simp only [iff_true, iff_false] at a b
  omega

/-- The hypothesis of `card_bad_le` forces `ε ≤ 1`. -/
theorem one_sub_eps_nonneg {ε : ℝ} (hε : ∀ q < g.R, ε * g.p q ≤ (g.f q : ℝ) - 1) :
    0 ≤ 1 - ε := by
  have h1 := hε 0 g.R_pos
  have h2 : (g.f 0 : ℝ) ≤ g.p 0 := by exact_mod_cast g.f_le 0 g.R_pos
  have h3 : (0 : ℝ) < g.p 0 := by exact_mod_cast g.p_pos 0 g.R_pos
  nlinarith

/-- For a cell `A * W + γ * S + b` whose buffer digit `γ` differs from those of the elements
of `C`, at most a fraction `(1 - ε) ^ ((#C + 1) / 2)` of the `b < S` avoid `PV` at every
`c - e`. -/
theorem card_cell_bad_le {C : Finset ℤ} (hC : Set.InjOn g.idx C) {ε : ℝ} (hε0 : 0 ≤ ε)
    (hε : ∀ q < g.R, ε * g.p q ≤ (g.f q : ℝ) - 1) (A γ : ℕ) (hγ : γ < g.G)
    (hΓ : ∀ e ∈ C, (γ : ℤ) ≠ e % g.W / g.S) :
    (((range g.S).filter (fun b : ℕ =>
        ∀ e ∈ C, ¬ g.PV (((A * g.W + (γ * g.S + b) : ℕ) : ℤ) - e))).card : ℝ) ≤
      g.S * (1 - ε) ^ ((C.card + 1) / 2) := by
  set qf : ℤ → ℕ := fun e => g.idx ((A : ℤ) * g.W + γ * g.S - e) with hqf
  set I := C.image qf with hI
  set As : ℕ → Finset ℕ := fun q => (range (g.p q)).filter (fun r : ℕ =>
    ∀ e ∈ C, qf e = q → ¬(1 ≤ ((r : ℤ) - e) % g.p q ∧ ((r : ℤ) - e) % g.p q < g.f q)) with hAs
  have hsub : (range g.S).filter (fun b : ℕ =>
        ∀ e ∈ C, ¬ g.PV (((A * g.W + (γ * g.S + b) : ℕ) : ℤ) - e)) ⊆
      (range (∏ q ∈ range g.R, g.p q)).filter (fun b => ∀ q < g.R, b % g.p q ∈ As q) := by
    intro b hb
    simp only [mem_filter, mem_range] at hb
    simp only [hAs, mem_filter, mem_range]
    refine ⟨hb.1, fun q hq => ⟨Nat.mod_lt _ (g.p_pos q hq), fun e he hqe => ?_⟩⟩
    have := hb.2 e he
    unfold Gadget.PV at this
    rw [g.cell_shift A γ b e hγ hb.1 (hΓ e he)] at this
    have hqe' : g.idx ((A : ℤ) * g.W + γ * g.S - e) = q := hqe
    rw [hqe', g.cell_emod A γ b e hq] at this
    exact this
  have hcount := card_filter_forall_mod_mem g.p As g.R g.p_pos g.p_coprime
    (fun q _ => filter_subset _ _)
  have hle : (((range g.S).filter (fun b : ℕ =>
        ∀ e ∈ C, ¬ g.PV (((A * g.W + (γ * g.S + b) : ℕ) : ℤ) - e))).card : ℝ) ≤
      ∏ q ∈ range g.R, ((As q).card : ℝ) := by
    rw [← Nat.cast_prod, ← hcount]
    exact_mod_cast card_le_card hsub
  have hone := g.one_sub_eps_nonneg hε
  have hterm : ∀ q ∈ range g.R,
      ((As q).card : ℝ) ≤ (if q ∈ I then 1 - ε else 1) * g.p q := by
    intro q hq
    rw [mem_range] at hq
    split_ifs with hqI
    · obtain ⟨e, he, hqe⟩ := mem_image.1 hqI
      have hT : As q ⊆ (range (g.p q)).filter (fun r : ℕ =>
          ¬(1 ≤ ((r : ℤ) - e) % g.p q ∧ ((r : ℤ) - e) % g.p q < g.f q)) := by
        intro r hr
        simp only [hAs, mem_filter] at hr ⊢
        exact ⟨hr.1, hr.2 e he hqe⟩
      have h1 := card_avoid_le (g.p q) (g.f q) e (g.f_le q hq) (As q) hT
      have h2 := g.f_pos q hq
      have h3 : ((As q).card : ℝ) + ((g.f q : ℝ) - 1) ≤ g.p q := by
        have : ((As q).card + (g.f q - 1) : ℕ) ≤ (g.p q : ℝ) := by exact_mod_cast h1
        push_cast [Nat.cast_sub h2] at this
        linarith
      have h4 := hε q hq
      nlinarith
    · rw [one_mul]
      have : (As q).card ≤ (range (g.p q)).card := card_le_card (filter_subset _ _)
      rw [card_range] at this
      exact_mod_cast this
  have hprod : ∏ q ∈ range g.R, ((As q).card : ℝ) ≤ (1 - ε) ^ I.card * g.S := by
    refine (prod_le_prod₀ (fun q _ => by positivity) hterm).trans_eq ?_
    rw [prod_mul_distrib, prod_ite_mem, prod_const, S, Nat.cast_prod]
    congr 2
    rw [inter_eq_right.2]
    intro q hq
    obtain ⟨e, _, rfl⟩ := mem_image.1 hq
    exact mem_range.2 (g.idx_lt _)
  have hCI : C.card ≤ 2 * I.card :=
    card_le_mul_card_image C 2 fun q _ => g.cell_fibre hC A γ hγ q
  have hpow : (1 - ε) ^ I.card ≤ (1 - ε) ^ ((C.card + 1) / 2) :=
    pow_le_pow_of_le_one hone (by linarith) (by omega)
  have hS : (0 : ℝ) ≤ g.S := by positivity
  nlinarith

/-- Counting in one period digit by digit: `c = A * W + γ * S + b`. -/
theorem card_filter_range_Q (P : ℕ → Prop) [DecidablePred P] :
    ((range g.Q).filter P).card = ∑ A ∈ range g.R, ∑ γ ∈ range g.G,
      ((range g.S).filter (fun b => P (A * g.W + (γ * g.S + b)))).card := by
  rw [card_filter, Q, sum_range_mul_eq]
  refine sum_congr rfl fun A _ => ?_
  refine (sum_range_mul_eq (fun j => if P (A * g.W + j) then 1 else 0) g.G g.S).trans ?_
  simp only [card_filter]

/-- Few cells `c` of a period have `¬ PV (c - e)` for every `e ∈ C`: at most a fraction
`#C / G + (1 - ε) ^ ((#C + 1) / 2)` of them. -/
theorem card_bad_le (C : Finset ℤ) (hC : Set.InjOn g.idx C) {ε : ℝ} (hε0 : 0 ≤ ε)
    (hε : ∀ q < g.R, ε * g.p q ≤ (g.f q : ℝ) - 1) :
    (((Finset.range g.Q).filter (fun c : ℕ => ∀ e ∈ C, ¬ g.PV ((c : ℤ) - e))).card : ℝ) ≤
      g.Q * ((C.card : ℝ) / g.G + (1 - ε) ^ ((C.card + 1) / 2)) := by
  set x : ℝ := (1 - ε) ^ ((C.card + 1) / 2) with hx
  have hx0 : 0 ≤ x := pow_nonneg (g.one_sub_eps_nonneg hε) _
  set Γ := C.image (fun e : ℤ => (e % g.W / g.S).toNat) with hΓ
  have hS : (0 : ℝ) ≤ g.S := by positivity
  have hG : (0 : ℝ) < g.G := by exact_mod_cast g.G_pos
  rw [card_filter_range_Q]
  push_cast
  have hcell : ∀ A γ, γ < g.G → (((range g.S).filter (fun b : ℕ =>
      ∀ e ∈ C, ¬ g.PV (((A * g.W + (γ * g.S + b) : ℕ) : ℤ) - e))).card : ℝ) ≤
        if γ ∈ Γ then (g.S : ℝ) else g.S * x := by
    intro A γ hγ
    split_ifs with h
    · have : ((range g.S).filter (fun b : ℕ =>
          ∀ e ∈ C, ¬ g.PV (((A * g.W + (γ * g.S + b) : ℕ) : ℤ) - e))).card ≤ (range g.S).card :=
        card_le_card (filter_subset _ _)
      rw [card_range] at this
      exact_mod_cast this
    · refine g.card_cell_bad_le hC hε0 hε A γ hγ fun e he heq => h ?_
      refine mem_image.2 ⟨e, he, ?_⟩
      rw [← heq]
      simp only [Int.toNat_natCast]
  have hA : ∀ A, ∑ γ ∈ range g.G, (((range g.S).filter (fun b : ℕ =>
      ∀ e ∈ C, ¬ g.PV (((A * g.W + (γ * g.S + b) : ℕ) : ℤ) - e))).card : ℝ) ≤
        g.S * C.card + g.G * (g.S * x) := by
    intro A
    calc _ ≤ ∑ γ ∈ range g.G, ((if γ ∈ Γ then (g.S : ℝ) else 0) + g.S * x) := by
          refine sum_le_sum fun γ hγ => (hcell A γ (mem_range.1 hγ)).trans ?_
          split_ifs <;> nlinarith
      _ = g.S * ((range g.G ∩ Γ).card : ℝ) + g.G * (g.S * x) := by
          rw [sum_add_distrib, sum_ite_mem, sum_const, sum_const, card_range, nsmul_eq_mul,
            nsmul_eq_mul]
          ring
      _ ≤ g.S * C.card + g.G * (g.S * x) := by
          have : (range g.G ∩ Γ).card ≤ C.card :=
            (card_le_card inter_subset_right).trans card_image_le
          have : ((range g.G ∩ Γ).card : ℝ) ≤ C.card := by exact_mod_cast this
          nlinarith
  calc _ ≤ ∑ _A ∈ range g.R, ((g.S : ℝ) * C.card + g.G * (g.S * x)) :=
        sum_le_sum fun A _ => hA A
    _ = g.Q * ((C.card : ℝ) / g.G + x) := by
        rw [sum_const, card_range, nsmul_eq_mul, Q, W]
        push_cast
        field_simp

end Gadget

end TopologyByExample.OpenProblems.Solutions.TbeOp1003

end
end _Consolidated_007

-- Source: TbeOp1003/SeqFacts.lean
section _Consolidated_008

/-!
# Gadget sequences: digit counting and existence

Basic facts about gadget sequences. The radices `ρ j` and their partial products `M j` are
positive; the index digit `dig j x` of a real `x` is its digit in slot `j` of the mixed-radix
expansion, namely `⌊x * M (j + 1)⌋ mod ρ j`. Consequently, for a unit interval `[n, n + 1)` and
prescribed sets `K j` of allowed digits from slot `m` on, the cells of width `w J` met by the
reals of the interval whose digits are allowed are at most `M m * ∏ i ∈ [m, J + 2), #K i` in
number. Finally, gadget sequences exist with radices bounded below by any prescribed sequence:
the moduli are distinct primes at least `2 ^ (j + 2)` and the thresholds are `p / 2 ^ (j + 1) + 1`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1003

namespace GadgetSeq

/-- The radices are positive. -/
theorem ρ_pos (s : GadgetSeq) (j : ℕ) : 0 < s.ρ j := (s.gad j).R_pos

/-- The partial products of the radices are positive. -/
theorem M_pos (s : GadgetSeq) (j : ℕ) : 0 < s.M j :=
  Finset.prod_pos fun i _ => s.ρ_pos i

/-- The partial products satisfy `M (j + 1) = M j * ρ j`. -/
theorem M_succ (s : GadgetSeq) (j : ℕ) : s.M (j + 1) = s.M j * s.ρ j :=
  Finset.prod_range_succ _ _

/-- Dividing by `w j` is multiplying by `M (j + 2)`. -/
theorem div_w (s : GadgetSeq) (j : ℕ) (x : ℝ) : x / s.w j = x * s.M (j + 2) := by
  simp only [w, div_eq_mul_inv, inv_inv]

/-- Truncating the expansion one slot earlier: `⌊x * M (t + 1)⌋ / ρ t = ⌊x * M t⌋`. -/
theorem floor_M_succ_div (s : GadgetSeq) (t : ℕ) (x : ℝ) :
    ⌊x * s.M (t + 1)⌋ / (s.ρ t : ℤ) = ⌊x * s.M t⌋ := by
  rw [s.M_succ, Nat.cast_mul, ← mul_assoc]
  exact Int.mul_natCast_floor_div_cancel (s.ρ_pos t).ne' _

/-- The index digit of gadget `j` is the digit of slot `j`. -/
theorem dig_eq (s : GadgetSeq) (j : ℕ) (x : ℝ) :
    (s.dig j x : ℤ) = ⌊x * s.M (j + 1)⌋ % (s.ρ j : ℤ) := by
  have hW : (s.gad j).W = s.ρ (j + 1) := (s.chain j).symm
  have h : ⌊x / s.w j⌋ / ((s.gad j).W : ℤ) = ⌊x * s.M (j + 1)⌋ := by
    rw [hW, s.div_w]; exact s.floor_M_succ_div (j + 1) x
  simp only [dig, Gadget.idx, h]
  exact Int.toNat_of_nonneg (Int.emod_nonneg _ (by exact_mod_cast (s.ρ_pos j).ne'))

/-- One more slot of the expansion: `⌊x * M (t + 1)⌋ = ⌊x * M t⌋ * ρ t + dig t x`. -/
theorem floor_M_succ (s : GadgetSeq) (t : ℕ) (x : ℝ) :
    ⌊x * s.M (t + 1)⌋ = ⌊x * s.M t⌋ * (s.ρ t : ℤ) + (s.dig t x : ℤ) := by
  rw [s.dig_eq, ← s.floor_M_succ_div t x]
  exact (Int.ediv_mul_add_emod _ _).symm

/-- On a unit interval, `⌊x * M m⌋` takes at most `M m` values. -/
theorem card_base (s : GadgetSeq) (m : ℕ) (n : ℤ) :
    ∃ F : Finset ℤ, F.card ≤ s.M m ∧ ∀ x ∈ Ico (n : ℝ) (n + 1), ⌊x * s.M m⌋ ∈ F := by
  refine ⟨Finset.Ico (n * s.M m) ((n + 1) * s.M m), ?_, ?_⟩
  · rw [Int.card_Ico]
    have : (n + 1) * (s.M m : ℤ) - n * s.M m = s.M m := by ring
    rw [this, Int.toNat_natCast]
  · intro x ⟨h1, h2⟩
    have hM : (0 : ℝ) < s.M m := by exact_mod_cast s.M_pos m
    rw [Finset.mem_Ico, Int.le_floor, Int.floor_lt]
    push_cast
    constructor
    · exact mul_le_mul_of_nonneg_right h1 hM.le
    · exact mul_lt_mul_of_pos_right h2 hM

/-- Counting cells with prescribed digits: on a unit interval, the reals whose digits from slot
`m` on are allowed meet at most `M m * ∏ i ∈ [m, J + 2), #K i` cells of width `w J`. -/
theorem card_cells_le (s : GadgetSeq) (m : ℕ) (K : ℕ → Finset ℕ) (n : ℤ) (J : ℕ) :
    ∃ F : Finset ℤ, F.card ≤ s.M m * ∏ i ∈ Finset.Ico m (J + 2), (K i).card ∧
      ∀ x ∈ Ico (n : ℝ) (n + 1), (∀ j ≥ m, s.dig j x ∈ K j) → ⌊x / s.w J⌋ ∈ F := by
  simp_rw [s.div_w]
  rcases le_or_gt m (J + 2) with hle | hlt
  · obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le hle
    rw [hk]
    clear hk hle
    induction k with
    | zero =>
      obtain ⟨F, hF, hmem⟩ := s.card_base m n
      exact ⟨F, by simpa using hF, fun x hx _ => hmem x hx⟩
    | succ k ih =>
      obtain ⟨F, hF, hmem⟩ := ih
      refine ⟨(F ×ˢ (K (m + k)).image (fun a : ℕ => (a : ℤ))).image
        (fun p => p.1 * (s.ρ (m + k) : ℤ) + p.2), ?_, ?_⟩
      · rw [← add_assoc, Finset.prod_Ico_succ_top (by omega), ← mul_assoc]
        calc _ ≤ (F ×ˢ (K (m + k)).image (fun a : ℕ => (a : ℤ))).card := Finset.card_image_le
          _ = F.card * ((K (m + k)).image (fun a : ℕ => (a : ℤ))).card := Finset.card_product _ _
          _ ≤ F.card * (K (m + k)).card := Nat.mul_le_mul_left _ Finset.card_image_le
          _ ≤ _ := Nat.mul_le_mul_right _ hF
      · intro x hx hK
        rw [← add_assoc, s.floor_M_succ]
        exact Finset.mem_image.2 ⟨(⌊x * s.M (m + k)⌋, s.dig (m + k) x),
          Finset.mem_product.2 ⟨hmem x hx hK,
            Finset.mem_image.2 ⟨_, hK (m + k) (by omega), rfl⟩⟩, rfl⟩
  · rw [Finset.Ico_eq_empty (by omega), Finset.prod_empty, mul_one]
    suffices H : ∀ k t, t + k = m →
        ∃ F : Finset ℤ, F.card ≤ s.M m ∧ ∀ x ∈ Ico (n : ℝ) (n + 1), ⌊x * s.M t⌋ ∈ F by
      obtain ⟨F, hF, hmem⟩ := H (m - (J + 2)) (J + 2) (by omega)
      exact ⟨F, hF, fun x hx _ => hmem x hx⟩
    intro k
    induction k with
    | zero =>
      intro t ht
      subst ht
      exact s.card_base t n
    | succ k ih =>
      intro t ht
      obtain ⟨F, hF, hmem⟩ := ih (t + 1) (by omega)
      refine ⟨F.image (· / (s.ρ t : ℤ)), Finset.card_image_le.trans hF, fun x hx => ?_⟩
      rw [← s.floor_M_succ_div]
      exact Finset.mem_image_of_mem _ (hmem x hx)

/-! ### Existence -/

/-- The `q`-th prime at least `2 ^ (j + 2)`: the moduli of gadget `j`. -/
noncomputable def primeSeq (j q : ℕ) : ℕ := Nat.nth (fun n => n.Prime ∧ 2 ^ (j + 2) ≤ n) q

/-- There are infinitely many primes at least `2 ^ (j + 2)`. -/
theorem primeSeq_infinite (j : ℕ) :
    {n | n.Prime ∧ 2 ^ (j + 2) ≤ n}.Infinite := by
  refine Set.infinite_of_forall_exists_gt fun a => ?_
  obtain ⟨p, hp, hpp⟩ := Nat.exists_infinite_primes (max (a + 1) (2 ^ (j + 2)))
  exact ⟨p, ⟨hpp, le_trans (le_max_right _ _) hp⟩, lt_of_lt_of_le (by omega) hp⟩

/-- The `q`-th modulus of gadget `j` is a prime at least `2 ^ (j + 2)`. -/
theorem primeSeq_spec (j q : ℕ) : (primeSeq j q).Prime ∧ 2 ^ (j + 2) ≤ primeSeq j q :=
  Nat.nth_mem_of_infinite (primeSeq_infinite j) q

/-- The moduli of gadget `j` are distinct. -/
theorem primeSeq_injective (j : ℕ) : Function.Injective (primeSeq j) :=
  (Nat.nth_strictMono (primeSeq_infinite j)).injective

/-- The thresholds of gadget `j`. -/
def thr (p j : ℕ) : ℕ := p / 2 ^ (j + 1) + 1

/-- The buffer radix of gadget `j` over an index radix `r`. -/
def bufR (L : ℕ → ℕ) (j r : ℕ) : ℕ := max ((j + 1) * r) (L (j + 1) + 1)

/-- The product of the first `r` moduli of gadget `j`. -/
noncomputable def radS (j r : ℕ) : ℕ := ∏ q ∈ Finset.range r, primeSeq j q

/-- The index radices of the constructed gadget sequence. -/
noncomputable def radR (L : ℕ → ℕ) : ℕ → ℕ
  | 0 => L 0 + 1
  | j + 1 => bufR L j (radR L j) * radS j (radR L j)

/-- The product of moduli is positive. -/
theorem radS_pos (j r : ℕ) : 0 < radS j r :=
  Finset.prod_pos fun q _ => (primeSeq_spec j q).1.pos

/-- The buffer radix is positive. -/
theorem bufR_pos (L : ℕ → ℕ) (j r : ℕ) : 0 < bufR L j r :=
  lt_of_lt_of_le (Nat.succ_pos _) (le_max_right _ _)

/-- The index radices exceed the prescribed bounds. -/
theorem le_radR (L : ℕ → ℕ) (j : ℕ) : L j < radR L j := by
  cases j with
  | zero => exact Nat.lt_succ_self _
  | succ j =>
    calc L (j + 1) < bufR L j (radR L j) := Nat.lt_of_succ_le (le_max_right _ _)
      _ ≤ _ := Nat.le_mul_of_pos_right _ (radS_pos _ _)

/-- Arithmetic for the thresholds, in the naturals. -/
theorem thr_arith (j p : ℕ) (hp : 2 ^ (j + 2) ≤ p) :
    p ≤ 2 ^ (j + 2) * (p / 2 ^ (j + 1)) ∧ 2 ^ j * (p / 2 ^ (j + 1) + 1) ≤ p := by
  have hb1 : 2 ^ (j + 1) = 2 * 2 ^ j := by rw [pow_succ]; ring
  have hb2 : 2 ^ (j + 2) = 4 * 2 ^ j := by rw [pow_succ, pow_succ]; ring
  rw [hb2] at hp
  rw [hb1, hb2]
  have hc : 0 < 2 ^ j := by positivity
  have h1 := Nat.div_add_mod p (2 * 2 ^ j)
  have h2 : p % (2 * 2 ^ j) < 2 * 2 ^ j := Nat.mod_lt _ (by omega)
  have h3 : 1 ≤ p / (2 * 2 ^ j) := by
    rw [Nat.le_div_iff_mul_le (by omega)]; omega
  generalize p / (2 * 2 ^ j) = a at *
  generalize p % (2 * 2 ^ j) = r at *
  generalize 2 ^ j = c at *
  constructor <;> nlinarith

/-- The thresholds are at least `1`. -/
theorem thr_pos (j p : ℕ) : 1 ≤ thr p j := Nat.le_add_left _ _

/-- The threshold is at most the modulus. -/
theorem thr_le (j p : ℕ) (hp : 2 ^ (j + 2) ≤ p) : thr p j ≤ p := by
  have h2 : 1 < 2 ^ (j + 1) := Nat.one_lt_two_pow (by omega)
  have h4 : 0 < 2 ^ (j + 2) := by positivity
  have : p / 2 ^ (j + 1) < p := Nat.div_lt_self (by omega) h2
  unfold thr; omega

/-- The probability lower bound for the thresholds. -/
theorem thr_hε (j p : ℕ) (hp : 2 ^ (j + 2) ≤ p) :
    (1 / 2 : ℝ) ^ (j + 2) * p ≤ (thr p j : ℝ) - 1 := by
  have h := (thr_arith j p hp).1
  unfold thr
  push_cast
  rw [add_sub_cancel_right, one_div_pow, one_div_mul_eq_div, div_le_iff₀ (by positivity),
    mul_comm]
  exact_mod_cast h

/-- The density upper bound for the thresholds. -/
theorem thr_hδ (j p : ℕ) (hp : 2 ^ (j + 2) ≤ p) :
    (thr p j : ℝ) ≤ (1 / 2 : ℝ) ^ j * p := by
  have h := (thr_arith j p hp).2
  unfold thr
  rw [one_div_pow, one_div_mul_eq_div, le_div_iff₀ (by positivity), mul_comm]
  exact_mod_cast h

/-- The gadgets of the constructed sequence. -/
noncomputable def mkGad (L : ℕ → ℕ) (j : ℕ) : Gadget where
  R := radR L j
  G := bufR L j (radR L j)
  p := primeSeq j
  f q := thr (primeSeq j q) j
  R_pos := lt_of_le_of_lt (Nat.zero_le _) (le_radR L j)
  G_pos := bufR_pos _ _ _
  p_pos q _ := (primeSeq_spec j q).1.pos
  p_coprime q _ q' _ hne :=
    (Nat.coprime_primes (primeSeq_spec j q).1 (primeSeq_spec j q').1).2
      fun h => hne (primeSeq_injective j h)
  f_pos _ _ := thr_pos _ _
  f_le q _ := thr_le _ _ (primeSeq_spec j q).2

/-- Gadget sequences exist with radices bounded below by any prescribed sequence. -/
theorem exists_gadgetSeq (L : ℕ → ℕ) : ∃ s : GadgetSeq, ∀ j, L j ≤ s.ρ j :=
  ⟨{ gad := mkGad L
     chain := fun _ => rfl
     hε := fun j q _ => thr_hε j _ (primeSeq_spec j q).2
     hδ := fun j q _ => thr_hδ j _ (primeSeq_spec j q).2
     hbuf := fun _ => le_max_left _ _ },
   fun j => (le_radR L j).le⟩

end GadgetSeq

end TopologyByExample.OpenProblems.Solutions.TbeOp1003

end
end _Consolidated_008

-- Source: TbeOp1003/BlockDigits.lean
section _Consolidated_009

/-!
# Block digits of null-additive sets of reals

Fix a gadget sequence `s`. We prove that the upper limit `s.nullSet` of its open sets is null
(`GadgetSeq.volume_nullSet`), and that every null-additive set `X ⊆ ℝ` is a countable union of
pieces on which, from some slot on, the mixed-radix digit of slot `j` takes at most `j 2ʲ⁺³`
values for all large `j` (`GadgetSeq.blockDigits`).

The proof follows the scheme of S. Shelah, *Every null-additive set is meager-additive*
(Israel J. Math. 89 (1995); arXiv:math/9406228), Lemma 10, transported to the reals. Since
`X + s.nullSet` is null, it lies in an open set `G` whose complement `F` meets every rational
interval that it meets in positive measure. For `x ∈ X` the closed sets
`{y | ∀ j ≥ m, y - x ∉ U j}` cover `F`, so by the Baire category theorem some rational
interval `τ` meets `F` inside one of them: this defines the countably many pieces `(τ, m)`.
For a fixed piece and level `j`, the witnesses of distinct digits have translates of `U j`
missing `τ ∩ F`; the single-level count `GadgetSeq.level_bound` (from `Gadget.card_bad_le`)
then bounds the number of digits by comparing with the measure of `τ ∩ F`, as in Shelah's
inequality comparing `a · 2^(n_(j+1))` with the size of an intersection of translates. Only one
level is counted at a time, so no independence between levels is needed. In the reals the role
of Shelah's disjoint binary blocks is played by the gadgets; the treatment of carries (prime
moduli inside one slot, a buffer digit, and rounding real translates to cells) is our own
variant of the prime-radix method of T. Weiss, *Addendum* (Bull. Pol. Acad. Sci. Math. 62
(2014)), Theorem 1, and is not taken from a published proof.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set MeasureTheory Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1003

namespace GadgetSeq

variable (s : GadgetSeq)

/-- The cells have positive width. -/
theorem w_pos (j : ℕ) : 0 < s.w j := inv_pos.2 (Nat.cast_pos.2 (s.M_pos _))

/-- A period of gadget `j` has `ρ j * ρ (j + 1)` cells. -/
theorem Q_eq (j : ℕ) : (s.gad j).Q = s.ρ j * s.ρ (j + 1) := by
  simp only [Gadget.Q, ρ, s.chain j]

/-- A period of gadget `j` has length `1 / M j`. -/
theorem Q_mul_w (j : ℕ) : ((s.gad j).Q : ℝ) * s.w j = ((s.M j : ℕ) : ℝ)⁻¹ := by
  have h1 := s.ρ_pos j
  have h2 := s.ρ_pos (j + 1)
  have h3 := s.M_pos j
  rw [w, Q_eq, M_succ, M_succ]
  push_cast
  field_simp

/-- A period has at least one cell. -/
theorem Q_pos (j : ℕ) : 0 < (s.gad j).Q := by
  rw [Q_eq]; exact Nat.mul_pos (s.ρ_pos _) (s.ρ_pos _)

/-- The radices grow: `ρ (j + 1) ≥ j + 1` (from the buffer condition). -/
theorem ρ_succ_ge (j : ℕ) : j + 1 ≤ s.ρ (j + 1) := by
  have hS : 0 < (s.gad j).S := Finset.prod_pos fun q hq => (s.gad j).p_pos q
    (Finset.mem_range.1 hq)
  have hR := s.ρ_pos j
  have := s.hbuf j
  rw [ρ, s.chain j, Gadget.W]
  calc j + 1 ≤ (j + 1) * (s.gad j).R := Nat.le_mul_of_pos_right _ hR
    _ ≤ (s.gad j).G := this
    _ ≤ (s.gad j).G * (s.gad j).S := Nat.le_mul_of_pos_right _ hS

/-- The partial products tend to infinity: `M j ≥ j - 1`. -/
theorem M_ge (j : ℕ) : (j : ℝ) - 1 ≤ s.M j := by
  rcases j with _ | j
  · have : (0 : ℝ) ≤ s.M 0 := Nat.cast_nonneg _
    push_cast; linarith
  · rcases j with _ | j
    · have := s.M_pos 1; push_cast; linarith [show (0:ℝ) < s.M 1 from by exact_mod_cast this]
    · rw [M_succ]
      have h1 : (1 : ℝ) ≤ s.M (j + 1) := by exact_mod_cast s.M_pos _
      have h2 : ((j + 1 : ℕ) : ℝ) ≤ s.ρ (j + 1) := by exact_mod_cast s.ρ_succ_ge j
      push_cast at h2 ⊢
      nlinarith

/-- The sets `U j` are open. -/
theorem isOpen_U (j : ℕ) : IsOpen (s.U j) :=
  isOpen_iUnion fun _ => isOpen_iUnion fun _ => isOpen_Ioo

/-- `U j` lies in the corresponding union of half-open cells. -/
theorem U_subset (j : ℕ) : s.U j ⊆ cellSet (s.w j) (s.gad j).PU :=
  iUnion₂_mono fun _ _ => Ioo_subset_Ico_self

/-- On `(-n, n)`, the set `U j` has measure at most `2⁻ʲ (2n + 3)`. -/
theorem volume_inter_U_le (j n : ℕ) :
    volume (Ioo (-(n : ℝ)) n ∩ s.U j) ≤ ENNReal.ofReal ((1 / 2) ^ j * (2 * n + 3)) := by
  have hQ := s.Q_pos j
  have hQr : (0 : ℝ) < (s.gad j).Q := by exact_mod_cast hQ
  refine (measure_mono (inter_subset_inter_right _ (s.U_subset j))).trans
    ((volume_Ioo_inter_cellSet_le (s.w_pos j) hQ _ (s.gad j).PU_add_Q (by linarith
      [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)])).trans (ENNReal.ofReal_le_ofReal ?_))
  have hc := (s.gad j).card_PU_le (δ := (1 / 2) ^ j) (s.hδ j)
  have hQw : 3 * ((s.gad j).Q : ℝ) * s.w j ≤ 3 := by
    rw [mul_assoc, Q_mul_w]
    have : (1 : ℝ) ≤ s.M j := by exact_mod_cast s.M_pos j
    have := inv_le_one_of_one_le₀ this
    linarith
  have hd : (((Finset.range (s.gad j).Q).filter (fun c : ℕ => (s.gad j).PU (c : ℤ))).card : ℝ)
      / (s.gad j).Q ≤ (1 / 2) ^ j := by rw [div_le_iff₀ hQr]; exact hc
  have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  have h0 : 0 ≤ (n : ℝ) - -(n : ℝ) + 3 * ((s.gad j).Q : ℝ) * s.w j := by
    have := s.w_pos j; nlinarith
  calc _ ≤ (1 / 2 : ℝ) ^ j * ((n : ℝ) - -(n : ℝ) + 3 * ((s.gad j).Q : ℝ) * s.w j) :=
        mul_le_mul_of_nonneg_right hd h0
    _ ≤ _ := by gcongr; linarith

/-- The upper limit of the sets `U j` is Lebesgue null. -/
theorem volume_nullSet : volume s.nullSet = 0 := by
  have hn : ∀ n : ℕ, volume (s.nullSet ∩ Ioo (-(n : ℝ)) n) = 0 := by
    intro n
    set c : ℝ := 2 * n + 3
    have hc : 0 ≤ c := by positivity
    have hle : ∀ m : ℕ, volume (s.nullSet ∩ Ioo (-(n : ℝ)) n) ≤
        ENNReal.ofReal (2 * c * (1 / 2) ^ m) := by
      intro m
      have hsub : s.nullSet ∩ Ioo (-(n : ℝ)) n ⊆ ⋃ i : ℕ, Ioo (-(n : ℝ)) n ∩ s.U (m + i) := by
        rintro x ⟨hx, hxn⟩
        obtain ⟨j, hj⟩ := mem_iUnion.1 (mem_iInter.1 hx m)
        obtain ⟨hmj, hxj⟩ := mem_iUnion.1 hj
        exact mem_iUnion.2 ⟨j - m, hxn, by rwa [Nat.add_sub_cancel' hmj]⟩
      have hsum : Summable fun i : ℕ => (1 / 2 : ℝ) ^ (m + i) * c := by
        simp_rw [pow_add, mul_assoc]
        exact (summable_geometric_two.mul_right c).mul_left _
      calc _ ≤ volume (⋃ i : ℕ, Ioo (-(n : ℝ)) n ∩ s.U (m + i)) := measure_mono hsub
        _ ≤ ∑' i, volume (Ioo (-(n : ℝ)) n ∩ s.U (m + i)) := measure_iUnion_le _
        _ ≤ ∑' i : ℕ, ENNReal.ofReal ((1 / 2) ^ (m + i) * c) :=
            tsum_le_tsum fun i => s.volume_inter_U_le _ _
        _ = ENNReal.ofReal (∑' i : ℕ, (1 / 2) ^ (m + i) * c) :=
            (ENNReal.ofReal_tsum_of_nonneg (fun i => by positivity) hsum).symm
        _ = ENNReal.ofReal (2 * c * (1 / 2) ^ m) := by
            congr 1
            simp_rw [pow_add, mul_assoc]
            rw [tsum_mul_left, tsum_mul_right, tsum_geometric_two]; ring
    refine le_antisymm (ge_of_tendsto' (f := fun m : ℕ => ENNReal.ofReal (2 * c * (1 / 2) ^ m))
      (x := atTop) ?_ hle) bot_le
    have : Tendsto (fun m : ℕ => 2 * c * (1 / 2 : ℝ) ^ m) atTop (nhds (2 * c * 0)) :=
      (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)).const_mul _
    rw [mul_zero] at this
    simpa only [one_div, inv_pow, ENNReal.ofReal_zero] using (ENNReal.tendsto_ofReal this)
  refine measure_mono_null (t := ⋃ n : ℕ, s.nullSet ∩ Ioo (-(n : ℝ)) n) ?_
    (measure_iUnion_null hn)
  intro x hx
  obtain ⟨n, hn⟩ := exists_nat_gt |x|
  exact mem_iUnion.2 ⟨n, hx, neg_lt_of_abs_lt hn, lt_of_abs_lt hn⟩

/-- A Bernoulli-type bound: `(1 - ε)ⁿ (1 + n ε) ≤ 1` for `0 ≤ ε ≤ 1`. -/
theorem pow_mul_one_add_le {ε : ℝ} (h0 : 0 ≤ ε) (h1 : ε ≤ 1) (n : ℕ) :
    (1 - ε) ^ n * (1 + n * ε) ≤ 1 := by
  have hb : 1 + n * ε ≤ (1 + ε) ^ n := one_add_mul_le_pow (by linarith) n
  calc (1 - ε) ^ n * (1 + n * ε) ≤ (1 - ε) ^ n * (1 + ε) ^ n :=
        mul_le_mul_of_nonneg_left hb (pow_nonneg (by linarith) _)
    _ = (1 - ε ^ 2) ^ n := by rw [← mul_pow]; ring
    _ ≤ 1 := pow_le_one₀ (by nlinarith) (by nlinarith)

/-- **The single-level count.** If `T ⊆ (a, b)` and every digit `d ∈ K` (at gadget `j`) is the
index digit of some real `x` with `T` disjoint from `x + U j`, then the measure of `T` is at most
`(|K| / G + (1 - 2⁻⁽ʲ⁺²⁾)^⌈|K|/2⌉) (b - a + 3 / M j)`. The translates of the witnesses, rounded
to cells, leave only the cells counted by `Gadget.card_bad_le`, up to a countable set. -/
theorem level_bound (j : ℕ) {T : Set ℝ} {a b : ℝ} (hT : T ⊆ Ioo a b) (hab : a ≤ b)
    (K : Finset ℕ) (hK : ∀ d ∈ K, ∃ x, s.dig j x = d ∧ ∀ y ∈ T, y - x ∉ s.U j) :
    volume T ≤ ENNReal.ofReal (((K.card : ℝ) / (s.gad j).G +
      (1 - (1 / 2 : ℝ) ^ (j + 2)) ^ ((K.card + 1) / 2)) * (b - a + 3 / s.M j)) := by
  classical
  choose! xs hxs using hK
  set w := s.w j with hw_def
  set g := s.gad j with hg
  have hw : 0 < w := s.w_pos j
  have hidx : ∀ d ∈ K, g.idx ⌊xs d / w⌋ = d := fun d hd => (hxs d hd).1
  set C : Finset ℤ := K.image (fun d => ⌊xs d / w⌋) with hC
  have hinj : Set.InjOn g.idx C := by
    rintro _ he _ he' h
    obtain ⟨d, hd, rfl⟩ := Finset.mem_image.1 he
    obtain ⟨d', hd', rfl⟩ := Finset.mem_image.1 he'
    rw [hidx d hd, hidx d' hd'] at h
    rw [h]
  have hcard : C.card = K.card := by
    refine Finset.card_image_of_injOn fun d hd d' hd' h => ?_
    have := congrArg g.idx h
    rwa [hidx d hd, hidx d' hd'] at this
  set E : Set ℝ := ⋃ d ∈ K, range (fun n : ℤ => xs d + n * w) with hE
  have hEc : E.Countable := (K.countable_toSet).biUnion fun _ _ => countable_range _
  set Bad : ℤ → Prop := fun c => ∀ e ∈ C, ¬ g.PV (c - e) with hBad
  have hsub : T ⊆ (Ioo a b ∩ cellSet w Bad) ∪ E := by
    intro y hy
    by_cases hyE : y ∈ E
    · exact Or.inr hyE
    refine Or.inl ⟨hT hy, mem_iUnion₂.2 ⟨⌊y / w⌋, ?_, ?_⟩⟩
    · intro e he hPV
      obtain ⟨d, hd, rfl⟩ := Finset.mem_image.1 he
      refine (hxs d hd).2 y hy ?_
      set t := (y - xs d) / w with ht
      have htint : ∀ n : ℤ, t ≠ n := by
        intro n hn
        refine hyE (mem_iUnion₂.2 ⟨d, hd, n, ?_⟩)
        change xs d + (n : ℝ) * w = y
        rw [← hn, ht]; field_simp; ring
      have ht' : t = y / w - xs d / w := by rw [ht, sub_div]
      have h1 := Int.floor_le (y / w)
      have h2 := Int.lt_floor_add_one (y / w)
      have h3 := Int.floor_le (xs d / w)
      have h4 := Int.lt_floor_add_one (xs d / w)
      have hlo : ⌊y / w⌋ - ⌊xs d / w⌋ - 1 ≤ ⌊t⌋ := by
        apply Int.le_floor.2; push_cast; linarith
      have hhi : ⌊t⌋ ≤ ⌊y / w⌋ - ⌊xs d / w⌋ := by
        have : ⌊t⌋ < ⌊y / w⌋ - ⌊xs d / w⌋ + 1 := by
          apply Int.floor_lt.2; push_cast; linarith
        omega
      have hPU : g.PU ⌊t⌋ := by
        obtain ⟨hA, hB⟩ := hPV.PU
        rcases (show ⌊t⌋ = ⌊y / w⌋ - ⌊xs d / w⌋ - 1 ∨ ⌊t⌋ = ⌊y / w⌋ - ⌊xs d / w⌋ by omega)
          with h | h <;> rw [h] <;> assumption
      have hlt : (⌊t⌋ : ℝ) < t := lt_of_le_of_ne (Int.floor_le t) (htint _).symm
      have hlt2 := Int.lt_floor_add_one t
      refine mem_iUnion₂.2 ⟨⌊t⌋, hPU, ?_, ?_⟩
      · have : (⌊t⌋ : ℝ) * w < t * w := mul_lt_mul_of_pos_right hlt hw
        rw [ht, div_mul_cancel₀ _ hw.ne'] at this; exact this
      · have : t * w < ((⌊t⌋ : ℝ) + 1) * w := mul_lt_mul_of_pos_right hlt2 hw
        rw [ht, div_mul_cancel₀ _ hw.ne'] at this; exact this
    · constructor
      · have := mul_le_mul_of_nonneg_right (Int.floor_le (y / w)) hw.le
        rwa [div_mul_cancel₀ _ hw.ne'] at this
      · have := mul_lt_mul_of_pos_right (Int.lt_floor_add_one (y / w)) hw
        rwa [div_mul_cancel₀ _ hw.ne'] at this
  have hper : ∀ c : ℤ, Bad (c + g.Q) ↔ Bad c := by
    intro c
    refine forall₂_congr fun e _ => ?_
    rw [show c + (g.Q : ℤ) - e = (c - e) + g.Q by ring, g.PV_add_Q]
  have hQ := s.Q_pos j
  have hQr : (0 : ℝ) < g.Q := by exact_mod_cast hQ
  have hε0 : (0 : ℝ) ≤ (1 / 2) ^ (j + 2) := by positivity
  have hcnt := g.card_bad_le C hinj hε0 (s.hε j)
  rw [hcard] at hcnt
  have hM : (0 : ℝ) < s.M j := by exact_mod_cast s.M_pos j
  calc volume T ≤ volume ((Ioo a b ∩ cellSet w Bad) ∪ E) := measure_mono hsub
    _ ≤ volume (Ioo a b ∩ cellSet w Bad) + volume E := measure_union_le _ _
    _ = volume (Ioo a b ∩ cellSet w Bad) := by rw [hEc.measure_zero, add_zero]
    _ ≤ _ := @volume_Ioo_inter_cellSet_le _ hw _ hQ Bad
          (fun c => (inferInstance : Decidable (∀ e ∈ C, ¬ g.PV (c - e)))) hper _ _ hab
    _ ≤ _ := by
        refine ENNReal.ofReal_le_ofReal ?_
        have hQw : ((s.gad j).Q : ℝ) * s.w j = ((s.M j : ℕ) : ℝ)⁻¹ := s.Q_mul_w j
        rw [mul_assoc 3, hQw, ← div_eq_mul_inv]
        have hnn : 0 ≤ b - a + 3 / (s.M j : ℝ) := by positivity
        refine mul_le_mul_of_nonneg_right ?_ hnn
        rw [div_le_iff₀ hQr, mul_comm]
        exact hcnt

open Classical in
/-- If a rational interval meets `F` in positive measure, then for all large `j` at most
`j 2ʲ⁺³` digits of slot `j` are index digits of reals `x` with `x + U j` disjoint from that
part of `F`. -/
theorem eventually_card_le {F : Set ℝ} {q₁ q₂ : ℚ} (hne : (Ioo (q₁ : ℝ) q₂ ∩ F).Nonempty)
    (hpos : 0 < volume (Ioo (q₁ : ℝ) q₂ ∩ F)) :
    ∀ᶠ j in atTop, ((Finset.range (s.ρ j)).filter (fun d => ∃ x, s.dig j x = d ∧
      ∀ y ∈ Ioo (q₁ : ℝ) q₂ ∩ F, y - x ∉ s.U j)).card ≤ j * 2 ^ (j + 3) := by
  classical
  obtain ⟨y₀, hy₀, -⟩ := hne
  have hℓ : (0 : ℝ) < q₂ - q₁ := by linarith [hy₀.1, hy₀.2]
  set ℓ : ℝ := q₂ - q₁
  set T := Ioo (q₁ : ℝ) q₂ ∩ F
  have hfin : volume T ≠ ⊤ :=
    ((measure_mono inter_subset_left).trans_lt (by simp [Real.volume_Ioo])).ne
  set lam := (volume T).toReal
  have hlam : 0 < lam := ENNReal.toReal_pos hpos.ne' hfin
  set c := lam / (4 * ℓ)
  have hc : 0 < c := by positivity
  obtain ⟨N, hN⟩ := exists_nat_ge (max (3 / ℓ + 2) (1 / c))
  filter_upwards [eventually_ge_atTop N] with j hj
  set K := (Finset.range (s.ρ j)).filter (fun d => ∃ x, s.dig j x = d ∧
      ∀ y ∈ Ioo (q₁ : ℝ) q₂ ∩ F, y - x ∉ s.U j)
  have hjr : (N : ℝ) ≤ j := by exact_mod_cast hj
  have hj1 : 3 / ℓ + 2 ≤ (j : ℝ) := (le_max_left _ _).trans (hN.trans hjr)
  have hj2 : 1 / c ≤ (j : ℝ) := (le_max_right _ _).trans (hN.trans hjr)
  have hlev := s.level_bound j (T := T) inter_subset_left (by linarith) K
    (fun d hd => (Finset.mem_filter.1 hd).2)
  have hk : K.card ≤ s.ρ j := (Finset.card_filter_le _ _).trans (by simp)
  have hG : (0 : ℝ) < (s.gad j).G := by exact_mod_cast (s.gad j).G_pos
  have hkG : (K.card : ℝ) / (s.gad j).G ≤ 1 / (j + 1) := by
    rw [div_le_div_iff₀ hG (by positivity), one_mul]
    have : (j + 1) * K.card ≤ (s.gad j).G :=
      (Nat.mul_le_mul_left _ hk).trans (s.hbuf j)
    exact_mod_cast (by linarith [this] : (K.card : ℕ) * (j + 1) ≤ (s.gad j).G)
  set ε : ℝ := (1 / 2) ^ (j + 2)
  have hε0 : 0 ≤ ε := by positivity
  have hε1 : ε ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  set n := (K.card + 1) / 2
  set Ex := (1 - ε) ^ n
  have hEx : 0 ≤ Ex := pow_nonneg (by linarith) _
  have hM : 3 / (s.M j : ℝ) ≤ ℓ := by
    have hMj := s.M_ge j
    have hMp : (0 : ℝ) < s.M j := by exact_mod_cast s.M_pos j
    rw [div_le_iff₀ hMp]
    have : 3 / ℓ ≤ s.M j := by linarith
    rw [div_le_iff₀ hℓ] at this; linarith
  have hlev' : lam ≤ ((K.card : ℝ) / (s.gad j).G + Ex) * (ℓ + 3 / s.M j) :=
    ENNReal.toReal_le_of_le_ofReal (by positivity) hlev
  have hj1c : 1 / ((j : ℝ) + 1) ≤ c := by
    rw [div_le_iff₀ (by positivity)]
    rw [div_le_iff₀ hc] at hj2
    nlinarith
  have hExc : c ≤ Ex := by
    have h2 : lam ≤ (c + Ex) * (2 * ℓ) := by
      calc lam ≤ ((K.card : ℝ) / (s.gad j).G + Ex) * (ℓ + 3 / s.M j) := hlev'
        _ ≤ (c + Ex) * (2 * ℓ) := by
            apply mul_le_mul (by linarith) (by linarith) (by positivity) (by positivity)
    have : lam = c * (4 * ℓ) := by simp only [c]; field_simp
    nlinarith
  have hbern := pow_mul_one_add_le hε0 hε1 n
  have hnε : (n : ℝ) * ε ≤ j := by
    have : c * (1 + n * ε) ≤ 1 :=
      (mul_le_mul_of_nonneg_right hExc (by positivity)).trans hbern
    have hcj : 1 ≤ c * j := by rw [div_le_iff₀ hc] at hj2; linarith
    nlinarith
  have hn : (n : ℝ) ≤ j * 2 ^ (j + 2) := by
    have h2 : ε * 2 ^ (j + 2) = 1 := by simp only [ε]; rw [← mul_pow]; norm_num
    calc (n : ℝ) = n * ε * 2 ^ (j + 2) := by rw [mul_assoc, h2, mul_one]
      _ ≤ j * 2 ^ (j + 2) := by gcongr
  have hn' : n ≤ j * 2 ^ (j + 2) := by exact_mod_cast hn
  have : K.card ≤ 2 * n := by omega
  calc K.card ≤ 2 * (j * 2 ^ (j + 2)) := by omega
    _ = j * 2 ^ (j + 3) := by ring

open Classical in
/-- **Block digits of a null-additive set.** Every null-additive set of reals is a countable union
of pieces `P i` such that, from some slot `m` on, the digit of slot `j` of each point of `P i`
lies in a set `K j` with at most `j 2ʲ⁺³` elements for all large `j`. -/
theorem blockDigits {X : Set ℝ}
    (hX : ∀ N : Set ℝ, volume N = 0 → volume {z : ℝ | ∃ x ∈ X, ∃ t ∈ N, z = x + t} = 0) :
    ∃ P : ℕ → Set ℝ, X ⊆ ⋃ i, P i ∧ ∀ i, ∃ m, ∃ K : ℕ → Finset ℕ,
      (∀ᶠ j in atTop, (K j).card ≤ j * 2 ^ (j + 3)) ∧ ∀ x ∈ P i, ∀ j ≥ m, s.dig j x ∈ K j := by
  obtain ⟨G, hGo, hZG, hFne, hpos⟩ := exists_open_superset_regular (hX _ s.volume_nullSet)
  let good : ℚ × ℚ → ℕ → ℝ → Prop := fun τ j x =>
    ∀ y ∈ Ioo (τ.1 : ℝ) τ.2 ∩ Gᶜ, y - x ∉ s.U j
  let piece : ℚ × ℚ → ℕ → Set ℝ := fun τ m =>
    if (Ioo (τ.1 : ℝ) τ.2 ∩ Gᶜ).Nonempty then {x | ∀ j ≥ m, good τ j x} else ∅
  let Kτ : ℚ × ℚ → ℕ → Finset ℕ := fun τ j =>
    if (Ioo (τ.1 : ℝ) τ.2 ∩ Gᶜ).Nonempty then
      (Finset.range (s.ρ j)).filter (fun d => ∃ x, s.dig j x = d ∧ good τ j x) else ∅
  let dec : ℕ → (ℚ × ℚ) × ℕ := fun i => (Denumerable.eqv ((ℚ × ℚ) × ℕ)).symm i
  refine ⟨fun i => piece (dec i).1 (dec i).2, ?_, fun i => ⟨(dec i).2, Kτ (dec i).1, ?_, ?_⟩⟩
  · intro x hx
    have hcl : ∀ m, IsClosed {y : ℝ | ∀ j ≥ m, y - x ∉ s.U j} := by
      intro m
      have : {y : ℝ | ∀ j ≥ m, y - x ∉ s.U j} =
          ⋂ (j) (_ : j ≥ m), (fun y => y - x) ⁻¹' (s.U j)ᶜ := by
        ext y; simp only [ge_iff_le, mem_ofPred_eq, preimage_compl, mem_iInter, mem_compl_iff,
            mem_preimage]
      rw [this]
      exact isClosed_iInter fun j => isClosed_iInter fun _ =>
        (s.isOpen_U j).isClosed_compl.preimage (continuous_sub_right x)
    have hcov : Gᶜ ⊆ ⋃ m, {y : ℝ | ∀ j ≥ m, y - x ∉ s.U j} := by
      intro y hy
      by_contra hno
      have hN : y - x ∈ s.nullSet := by
        refine mem_iInter.2 fun m => ?_
        by_contra hm
        refine hno (mem_iUnion.2 ⟨m, fun j hj hyj => hm (mem_iUnion₂.2 ⟨j, hj, hyj⟩)⟩)
      exact hy (hZG ⟨x, hx, y - x, hN, by ring⟩)
    obtain ⟨q₁, q₂, m, hne, hsub⟩ :=
      exists_rat_Ioo_subset_of_closed_cover hGo.isClosed_compl hFne hcl hcov
    refine mem_iUnion.2 ⟨Denumerable.eqv ((ℚ × ℚ) × ℕ) ((q₁, q₂), m), ?_⟩
    simp only [dec, Equiv.symm_apply_apply, piece, hne, ↓reduceIte]
    exact fun j hj y hy => hsub hy j hj
  · by_cases hne : (Ioo ((dec i).1.1 : ℝ) (dec i).1.2 ∩ Gᶜ).Nonempty
    · simp only [Kτ, hne, ↓reduceIte]
      exact s.eventually_card_le hne (hpos _ _ hne)
    · simp only [Kτ, hne, ↓reduceIte]
      exact Eventually.of_forall fun j => by simp only [Finset.card_empty, zero_le]
  · intro x hx j hj
    by_cases hne : (Ioo ((dec i).1.1 : ℝ) (dec i).1.2 ∩ Gᶜ).Nonempty
    · simp only [piece, hne, ↓reduceIte] at hx
      simp only [Kτ, hne, ↓reduceIte, Finset.mem_filter, Finset.mem_range]
      exact ⟨(s.gad j).idx_lt _, x, rfl, hx j hj⟩
    · simp only [piece, hne, ↓reduceIte] at hx
      exact absurd hx (notMem_empty x)

end GadgetSeq

end TopologyByExample.OpenProblems.Solutions.TbeOp1003

end
end _Consolidated_009
