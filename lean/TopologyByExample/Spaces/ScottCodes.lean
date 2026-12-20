/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.CantorSet

/-!
# Cantor codes for rapid sequences

A point of the Cantor space records a centre and a sequence of entries.
The entry in position i gives a term agreeing with the centre on the
first i bits. Blanking successive entries gives the cuts of the code.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ScottTower

/-- The space serving as each level of the tower. -/
abbrev C := ℕ → Bool

/-- Turn a bit stream into a sequence of bit streams. -/
def unpack : C ≃ₜ (ℕ → C) := cantorSpaceHomeomorphNatToCantorSpace

/-- The centre is the zeroth row. -/
def centre (x : C) : C := unpack x 0

/-- The remaining rows are the sequence entries. -/
def entry (x : C) (i : ℕ) : C := unpack x (i + 1)

/-- The blank entry. -/
def blank : C := fun _ ↦ false

/-- Combine a centre and entries into a code. -/
def make (c : C) (h : ℕ → C) : C := unpack.symm (fun i ↦ Nat.casesOn i c h)

@[simp] theorem centre_make (c : C) (h : ℕ → C) : centre (make c h) = c := by
  simp [centre, make]

@[simp] theorem entry_make (c : C) (h : ℕ → C) (i : ℕ) : entry (make c h) i = h i := by
  simp [entry, make]

theorem code_ext {x y : C} (h : centre x = centre y)
    (g : ∀ i, entry x i = entry y i) : x = y := by
  apply unpack.injective
  funext i
  cases i
  · exact h
  exact g _

/-- The fully cut code. -/
def endCode (c : C) : C := make c (fun _ ↦ blank)

/-- Delete the entries preceding k. -/
def cut (k : ℕ) (x : C) : C :=
  make (centre x) fun i ↦ if i < k then blank else entry x i

/-- Decode the ith term, using the centre when the leading flag is false. -/
def term (i : ℕ) (x : C) : C := fun j ↦
  if j < i || !(entry x i 0) then centre x j else entry x i (j + 1)

@[simp] theorem centre_cut (k : ℕ) (x : C) : centre (cut k x) = centre x := by simp [cut]

@[simp] theorem entry_cut (k : ℕ) (x : C) (i : ℕ) :
    entry (cut k x) i = if i < k then blank else entry x i := by simp [cut]

@[simp] theorem cut_zero (x : C) : cut 0 x = x := code_ext (by simp) fun _ ↦ by simp

@[simp] theorem cut_cut (i j : ℕ) (x : C) : cut i (cut j x) = cut (max i j) x := by
  apply code_ext (by simp)
  intro k
  simp only [entry_cut, lt_max_iff]
  split_ifs <;> first | rfl | omega

@[fun_prop] theorem continuous_centre : Continuous centre :=
  (continuous_apply 0).comp unpack.continuous

@[fun_prop] theorem continuous_entry (i : ℕ) : Continuous fun x ↦ entry x i :=
  (continuous_apply (i + 1)).comp unpack.continuous

private theorem continuous_make (c : C → C) (h : C → ℕ → C)
    (hc : Continuous c) (hh : ∀ i, Continuous fun x ↦ h x i) :
    Continuous fun x ↦ make (c x) (h x) := by
  unfold make
  apply unpack.symm.continuous.comp
  refine continuous_pi fun i ↦ ?_
  cases i
  · exact hc
  exact hh _

@[fun_prop] theorem continuous_endCode : Continuous endCode :=
  continuous_make id (fun _ _ ↦ blank) continuous_id fun _ ↦ continuous_const

@[fun_prop] theorem continuous_cut (k : ℕ) : Continuous (cut k) := by
  refine continuous_make _ _ continuous_centre fun i ↦ ?_
  by_cases h : i < k
  · simpa only [ite_eq_left h] using (show Continuous fun _ : C ↦ blank from continuous_const)
  simpa only [ite_eq_right h] using continuous_entry i

@[fun_prop] theorem continuous_term (i : ℕ) : Continuous (term i) := by
  apply continuous_pi
  intro j
  have h : Continuous fun x ↦ entry x i 0 := (continuous_apply _).comp (continuous_entry i)
  have g : Continuous fun x ↦ (centre x j, entry x i (j + 1)) :=
    ((continuous_apply _).comp continuous_centre).prodMk
      ((continuous_apply _).comp (continuous_entry i))
  exact (continuous_of_discreteTopology
    (f := fun p : Bool × Bool × Bool ↦ if j < i || !p.1 then p.2.1 else p.2.2)).comp (h.prodMk g)

private theorem closed_graph {Z : Type} [TopologicalSpace Z] [T2Space Z]
    (p : ℕ → C → Z) (hp : ∀ i, Continuous (p i))
    (he : ∀ x y, (∀ i, p i x = p i y) → x = y)
    (f : ℕ → C → C) (g : C → C) (hf : ∀ i, Continuous (f i)) (hg : Continuous g)
    (h : ∀ i n, i < n → ∀ x, p i (f n x) = p i (g x)) :
    IsClosed {a : C × C | a.2 = g a.1 ∨ ∃ i, a.2 = f i a.1} := by
  let S (i : ℕ) := {a : C × C | p i a.2 = p i (g a.1)} ∪
    ⋃ n ∈ Iic i, {a : C × C | a.2 = f n a.1}
  suffices {a : C × C | a.2 = g a.1 ∨ ∃ i, a.2 = f i a.1} = ⋂ i, S i by
    rw [this]
    exact isClosed_iInter fun i ↦
      (isClosed_eq ((hp i).comp continuous_snd) ((hp i).comp (hg.comp continuous_fst))).union
      ((finite_Iic i).isClosed_biUnion fun n _ ↦
        isClosed_eq continuous_snd ((hf n).comp continuous_fst))
  ext ⟨x, y⟩
  constructor
  · rintro (e | ⟨n, e⟩)
    · exact mem_iInter.mpr fun i ↦ .inl (congrArg (p i) e)
    refine mem_iInter.mpr fun i ↦ ?_
    rcases lt_or_ge i n with h' | h'
    · exact .inl ((congrArg (p i) e).trans (h i n h' x))
    exact .inr (mem_iUnion₂.mpr ⟨n, h', e⟩)
  intro ha
  by_cases h' : ∃ i, y = f i x
  · exact .inr h'
  refine .inl (he y (g x) fun i ↦ ?_)
  rcases mem_iInter.mp ha i with e | e
  · exact e
  obtain ⟨n, _, hn⟩ := mem_iUnion₂.mp e
  exact False.elim (h' ⟨n, hn⟩)

/-- Same-level order, given by removing a prefix of entries. -/
def Cut (x y : C) := y = endCode (centre x) ∨ ∃ k, y = cut k x

/-- A jump from one level to the preceding level. -/
def Jump (x y : C) := y = centre x ∨ ∃ i, y = term i x

theorem isClosed_cut : IsClosed {a : C × C | Cut a.1 a.2} := by
  refine closed_graph (fun i x ↦ unpack x i) (fun i ↦ (continuous_apply _).comp unpack.continuous)
    (fun _ _ h ↦ unpack.injective (funext h)) cut (endCode ∘ centre) continuous_cut
    (continuous_endCode.comp continuous_centre) ?_
  rintro (_|i) k h x
  · change centre (cut k x) = centre (endCode (centre x))
    simp [endCode]
  change entry (cut k x) i = entry (endCode (centre x)) i
  simp [endCode, show i < k by omega]

theorem isClosed_jump : IsClosed {a : C × C | Jump a.1 a.2} :=
  closed_graph (fun i x ↦ x i) (fun i ↦ continuous_apply _)
    (fun _ _ h ↦ funext h) term centre continuous_term continuous_centre
    (fun i n h x ↦ by simp [term, h])

theorem countable_cut (x : C) : {y | Cut x y}.Countable :=
  (countable_range fun k ↦ cut k x).insert (endCode (centre x)) |>.mono
    fun _ h ↦ h.imp_right fun ⟨k, e⟩ ↦ ⟨k, e.symm⟩

theorem countable_jump (x : C) : {y | Jump x y}.Countable :=
  (countable_range fun k ↦ term k x).insert (centre x) |>.mono
    fun _ h ↦ h.imp_right fun ⟨k, e⟩ ↦ ⟨k, e.symm⟩

theorem cut_refl (x : C) : Cut x x := .inr ⟨0, (cut_zero _).symm⟩

theorem cut_trans {x y z : C} (h : Cut x y) (g : Cut y z) : Cut x z := by
  rcases h with rfl | ⟨i, rfl⟩ <;> rcases g with rfl | ⟨j, rfl⟩
  · exact .inl (by simp [endCode])
  · exact .inl (code_ext (by simp [endCode]) fun _ ↦ by simp [endCode])
  · exact .inl (by simp)
  exact .inr ⟨max j i, cut_cut _ _ _⟩

theorem centre_eq_of_cut {x y : C} (h : Cut x y) : centre x = centre y := by
  rcases h with rfl | ⟨i, rfl⟩ <;> simp [endCode]

theorem cut_antisymm {x y : C} (h : Cut x y) (g : Cut y x) : x = y := by
  have aux {a b : C} (h : Cut a b) (i : ℕ) :
      entry b i = blank ∨ entry b i = entry a i := by
    rcases h with rfl | ⟨k, rfl⟩
    · exact .inl (by simp [endCode])
    rw [entry_cut]
    split <;> simp
  refine code_ext (centre_eq_of_cut h) fun i ↦ ?_
  rcases aux h i with e | e
  · rcases aux g i with d | d
    · exact d.trans e.symm
    exact d
  exact e.symm

theorem jump_of_cut {x y z : C} (h : Cut x y) (g : Jump y z) : Jump x z := by
  rcases g with rfl | ⟨i, rfl⟩
  · exact .inl (centre_eq_of_cut h).symm
  rcases h with rfl | ⟨k, rfl⟩
  · exact .inl (funext fun _ ↦ by simp [term, endCode, blank])
  by_cases hi : i < k
  · exact .inl (funext fun _ ↦ by simp [term, hi, blank])
  exact .inr ⟨i, funext fun _ ↦ by simp [term, hi]⟩

/-- Group codes according to the position of the first nonblank entry. -/
def part : Option ℕ → Set C
  | none => {x | x = endCode (centre x)}
  | some k => {x | entry x k ≠ blank ∧ ∀ i < k, entry x i = blank}

theorem mem_part (x : C) : ∃ i, x ∈ part i := by
  classical
  by_cases h : ∃ i, entry x i ≠ blank
  · exact ⟨some (Nat.find h), Nat.find_spec h, fun i hi ↦ not_not.mp (Nat.find_min h hi)⟩
  exact ⟨none, code_ext (by simp [endCode]) fun i ↦ by
    rw [endCode, entry_make]
    exact not_not.mp fun hi ↦ h ⟨i, hi⟩⟩

private theorem cut_eq_of_mem {x y : C} {k : ℕ} (h : Cut x y) (hy : y ∈ part (some k)) :
    y = cut k x := by
  rcases h with rfl | ⟨i, rfl⟩
  · exact False.elim (hy.1 (by simp [endCode]))
  have hi : i ≤ k := le_of_not_gt fun h' ↦ hy.1 (by simp [h'])
  refine code_ext (by simp) fun j ↦ ?_
  rcases lt_or_ge j k with hj | hj
  · exact (hy.2 j hj).trans (by simp [hj])
  simp [not_lt.mpr hj, not_lt.mpr (hi.trans hj)]

/-- A principal upper set meets each part at most once. -/
theorem unique_of_mem {x y z : C} {i : Option ℕ} (hy : y ∈ part i) (hz : z ∈ part i)
    (h : Cut x y) (g : Cut x z) : y = z := by
  cases i with
  | none =>
    have he := (centre_eq_of_cut h).symm.trans (centre_eq_of_cut g)
    exact Eq.trans hy ((congrArg endCode he).trans (Eq.symm hz))
  | some _ => exact (cut_eq_of_mem h hy).trans (cut_eq_of_mem g hz).symm

theorem tendsto_cut (x : C) : Tendsto (fun k ↦ cut k x) atTop (𝓝 (endCode (centre x))) := by
  rw [unpack.isEmbedding.tendsto_nhds_iff]
  apply tendsto_pi_nhds.mpr
  rintro (_|i)
  · apply tendsto_const_nhds.congr
    intro k
    change centre (endCode (centre x)) = centre (cut k x)
    simp [endCode]
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_gt_atTop i] with k hk
  change entry (endCode (centre x)) i = entry (cut k x) i
  simp [endCode, hk]

/-- Every sequence agreeing on the prescribed initial segments is decoded
from one code, even after any prefix is removed. -/
theorem encode (c : C) (a : ℕ → C) (h : ∀ i j, j < i → a i j = c j) :
    ∃ x, centre x = c ∧ ∀ k, Jump (cut k x) (a k) := by
  refine ⟨make c (fun i ↦ fun j ↦ Nat.casesOn j true (a i)), centre_make _ _,
    fun k ↦ .inr ⟨k, ?_⟩⟩
  funext j
  by_cases hj : j < k
  · simp [term, hj, h k j hj]
  simp [term, hj]

end TopologyByExample.ScottTower
