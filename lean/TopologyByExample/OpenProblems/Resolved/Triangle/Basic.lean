/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CoverRows.Model
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Triangular matrices

Rows are finite sets of labels. The value of a bit in column j depends only on
row labels at most j. We keep the same set of labels for both bit indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Triangle

open ZFSet TransitiveModel

open CoverRows (left right left_pair right_pair left_mem right_mem EqOn line line_mem mem_line
  prm K km pieces pieces_mem pieces_bound mem_pieces)

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {A B s t p q r b i j m : ZFSet.{u}}

/-- The first component of a condition. -/
abbrev labels (p : ZFSet.{u}) := left p

/-- The row with label set s. -/
def row (p s : ZFSet.{u}) := line (right p) s

/-- The bits in the square on A. -/
def bits (A : ZFSet.{u}) := prod A A

@[simp] theorem row_pair (A m s : ZFSet.{u}) : row (pair A m) s = line m s := by
  rw [row, right_pair]

theorem lab_pair (A m : ZFSet.{u}) : labels (pair A m) = A := left_pair _ _

theorem bits_mem (ha : A ∈ M) : bits A ∈ M := prod_mem ha ha

theorem bits_mono (h : A ⊆ B) : bits A ⊆ bits B := by
  intro b hb
  obtain ⟨j, hj, i, hi, rfl⟩ := mem_prod.mp hb
  exact pair_mem_prod.mpr ⟨h hj, h hi⟩

theorem fin_mono (ha : A ∈ M) (hb : B ∈ M) (h : A ⊆ B) :
    finSubsetsIn M A ⊆ finSubsetsIn M B := fun _ hs ↦
  mem_finSubsetsIn_of_finite hb (finite_of_mem_finSubsetsIn ha hs)
    ((subset_of_mem_finSubsetsIn ha hs).trans h)

theorem fin_cut (ha : A ∈ M) (hb : B ∈ M) (hs : s ∈ finSubsetsIn M A) :
    s ∩ B ∈ finSubsetsIn M B :=
  mem_finSubsetsIn_of_finite hb ((finite_of_mem_finSubsetsIn ha hs).subset
    (fun _ h ↦ (mem_inter.mp h).1)) (fun _ h ↦ (mem_inter.mp h).2)

theorem cut_self (h : s ⊆ A) : s ∩ A = s := by
  ext a
  exact mem_inter.trans ⟨And.left, fun e ↦ ⟨e, h e⟩⟩

/-- Equal initial sets up to and including j. -/
def Agree (j s t : ZFSet.{u}) : Prop := EqOn (insert j j) s t

theorem Agree.at_self (e : Agree j s t) : j ∈ s ↔ j ∈ t := e _ (mem_insert _ _)

theorem Agree.cut (e : Agree j s t) (A : ZFSet.{u}) : Agree j (s ∩ A) (t ∩ A) :=
  fun _ h ↦ by rw [mem_inter, mem_inter, e _ h]

/-- A triangular assignment, zero in columns belonging to the row. -/
def Good (M : Set ZFSet.{u}) [TransitiveModel M] (A m : ZFSet.{u}) : Prop :=
  m ⊆ prod (finSubsetsIn M A) (bits A) ∧
  ∀ s ∈ finSubsetsIn M A, ∀ j ∈ A, ∀ i ∈ A,
    (pair j i ∈ line m s → j ∉ s ∧ i ∈ aleph1In M) ∧ ∀ t ∈ finSubsetsIn M A, Agree j s t →
      (pair j i ∈ line m s ↔ pair j i ∈ line m t)

/-- Every row has a representative on each earlier square. -/
def Extends (M : Set ZFSet.{u}) [TransitiveModel M] (q p : ZFSet.{u}) : Prop :=
  labels p ⊆ labels q ∧
  (∀ s ∈ finSubsetsIn M (labels p), EqOn (bits (labels p)) (row q s) (row p s)) ∧
  ∀ s ∈ finSubsetsIn M (labels q), ∃ t ∈ finSubsetsIn M (labels p),
    EqOn (bits (labels p)) (row q s) (row p t)

theorem Extends.refl (p : ZFSet.{u}) : Extends M p p :=
  ⟨subset_rfl, fun _ _ ↦ .refl _ _, fun s hs ↦ ⟨s, hs, .refl _ _⟩⟩

theorem Extends.trans (e : Extends M r q) (h : Extends M q p)
    (hp : labels p ∈ M) (hq : labels q ∈ M) : Extends M r p := by
  refine ⟨h.1.trans e.1, fun s hs ↦ ((e.2.1 _ (fin_mono hp hq h.1 hs)).mono
    (bits_mono h.1)).trans (h.2.1 _ hs), fun s hs ↦ ?_⟩
  obtain ⟨t, ht, he⟩ := e.2.2 _ hs
  obtain ⟨w, hw, hw'⟩ := h.2.2 _ ht
  exact ⟨_, hw, (he.mono (bits_mono h.1)).trans hw'⟩

theorem extends_def : Definable2 M (Extends M) := by
  have hf := definable1_isFiniteIn (M := M)
  unfold Extends EqOn row line labels bits left right finSubsetsIn
  zfdef [hf]

variable (M)

/-- The conditions supported inside B. -/
def part (B : ZFSet.{u}) :=
  ZFSet.sep (fun p ↦ Good M (labels p) (right p))
    (prod (pieces M B) (pieces M (prod (finSubsetsIn M B) (bits B))))

/-- The full forcing. -/
abbrev pool := part M (K M)

variable {M}

theorem part_mem (hb : B ∈ M) : part M B ∈ M := by
  refine sep_mem_of_definable ?_ (prod_mem (pieces_mem hb)
    (pieces_mem (prod_mem (finSubsetsIn_mem hb) (bits_mem hb))))
  have hf := definable1_isFiniteIn (M := M)
  have hw := aleph1In_mem (M := M)
  unfold Good Agree EqOn line labels bits left right finSubsetsIn
  zfdef [hf]

theorem pool_mem (M : Set ZFSet.{u}) [TransitiveModel M] : pool M ∈ M := part_mem (km M)

theorem obj (hp : p ∈ pool M) : p ∈ M := trans (pool_mem M) hp
theorem lm (hp : p ∈ pool M) : labels p ∈ M := left_mem (obj hp)

theorem valid (hp : p ∈ pool M) : Good M (labels p) (right p) := (mem_sep.mp hp).2

theorem support (hp : p ∈ part M B) : labels p ∈ pieces M B := by
  obtain ⟨A, ha, _, _, rfl⟩ := mem_prod.mp (mem_sep.mp hp).1
  rwa [lab_pair]

theorem sub (hp : p ∈ pool M) : labels p ⊆ K M :=
  ((mem_pieces (km M)).mp (support hp)).2.1

theorem small (hp : p ∈ pool M) : IsCountableIn M (labels p) :=
  ((mem_pieces (km M)).mp (support hp)).2.2

theorem mat_sub (hp : p ∈ pool M) :
    right p ⊆ prod (finSubsetsIn M (labels p)) (bits (labels p)) := (valid hp).1

theorem pack (hb : B ∈ M) (ha : A ∈ M) (hs : A ⊆ B) (hc : IsCountableIn M A)
    (hm : m ∈ M) (hg : Good M A m) : pair A m ∈ part M B := by
  have h := prod_mem (finSubsetsIn_mem hb) (bits_mem hb)
  have ht := isCountableIn_prod (finSubsetsIn_mem ha) (bits_mem ha)
    (isCountableIn_finSubsetsIn ha hc) (isCountableIn_prod ha ha hc hc)
  refine mem_sep.mpr ⟨pair_mem_prod.mpr ⟨(mem_pieces hb).mpr ⟨ha, hs, hc⟩,
    (mem_pieces h).mpr ⟨hm, ?_, hasInjectionIn_trans hm
      (prod_mem (finSubsetsIn_mem ha) (bits_mem ha)) omega_mem
        (hasInjectionIn_of_subset hm hg.1) ht⟩⟩, by simpa only [lab_pair, right_pair]⟩
  intro z hz
  obtain ⟨x, hx, b, he, rfl⟩ := mem_prod.mp (hg.1 hz)
  exact pair_mem_prod.mpr ⟨fin_mono ha hb hs hx, bits_mono hs he⟩

end TopologyByExample.Forcing.Triangle
