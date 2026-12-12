/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Algebra.Order.Floor.Ring
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
public import Mathlib.Topology.MetricSpace.Pseudo.Pi
public import TopologyByExample.OpenProblems.QagtPartQ1

/-!
# Property C in a finite product of real lines

For a compact subspace of a finite product of real lines, take a common mesh
smaller than the Lebesgue numbers of the first covers. Give the grid in each row
a different shift. Each coordinate of a point can lie on the boundary of the
grid in at most one row. One more row than the number of coordinates is therefore
enough, and the open grid cells in that row give disjoint refinements.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set
open TopologyByExample.OpenProblems.QagtPartQ1

namespace TopologyByExample.OpenProblems.Solutions.AlexFinite

variable {ι : Type}

private def cell (Y : Set (ι → ℝ)) (ε s : ℝ) (k : ι → ℤ) : Set Y :=
  ⋂ i, (fun x : Y ↦ x.val i / ε) ⁻¹' Ioo ((k i : ℝ) + s) ((k i : ℝ) + s + 1)

private theorem mem_cell {Y : Set (ι → ℝ)} {ε s : ℝ} {k : ι → ℤ} {x : Y} :
    x ∈ cell Y ε s k ↔
      ∀ i, (k i : ℝ) + s < x.val i / ε ∧ x.val i / ε < (k i : ℝ) + s + 1 :=
  mem_iInter

private theorem isOpen_cell [Finite ι] (Y : Set (ι → ℝ)) (ε s : ℝ) (k : ι → ℤ) :
    IsOpen (cell Y ε s k) := by
  refine isOpen_iInter_of_finite fun i ↦ isOpen_Ioo.preimage ?_
  have hc : Continuous (fun x : Y ↦ x.val i) := (continuous_apply i).comp continuous_subtypeVal
  exact hc.div_const ε

private theorem disjoint_cell {Y : Set (ι → ℝ)} (ε s : ℝ) {k l : ι → ℤ} (hne : k ≠ l) :
    Disjoint (cell Y ε s k) (cell Y ε s l) := by
  apply Set.disjoint_left.mpr
  intro x hx hxl
  apply hne
  funext i
  obtain ⟨hk₁, hk₂⟩ := mem_cell.mp hx i
  obtain ⟨hl₁, hl₂⟩ := mem_cell.mp hxl i
  rcases lt_trichotomy (k i) (l i) with hlt | heq | hgt
  · have h : (k i : ℝ) + 1 ≤ (l i : ℝ) := by
      exact_mod_cast (show k i + 1 ≤ l i by omega)
    linarith
  · exact heq
  · have h : (l i : ℝ) + 1 ≤ (k i : ℝ) := by
      exact_mod_cast (show l i + 1 ≤ k i by omega)
    linarith

private theorem dist_lt_of_mem_cell [Fintype ι] {Y : Set (ι → ℝ)} {ε s : ℝ} (hε : 0 < ε)
    {k : ι → ℤ} {x y : Y} (hx : x ∈ cell Y ε s k) (hy : y ∈ cell Y ε s k) :
    dist y x < ε := by
  rw [Subtype.dist_eq]
  refine (dist_pi_lt_iff hε).mpr fun i ↦ ?_
  obtain ⟨hx₁, hx₂⟩ := mem_cell.mp hx i
  obtain ⟨hy₁, hy₂⟩ := mem_cell.mp hy i
  have hlo : -1 < y.val i / ε - x.val i / ε := by linarith
  have hhi : y.val i / ε - x.val i / ε < 1 := by linarith
  rw [← sub_div] at hlo hhi
  rw [Real.dist_eq, abs_lt]
  constructor
  · linarith [(lt_div_iff₀ hε).mp hlo]
  · linarith [(div_lt_iff₀ hε).mp hhi]

private theorem integer_eq_of_translate_eq {a b : ℤ} {s t : ℝ}
    (hs : s ∈ Ico 0 1) (ht : t ∈ Ico 0 1) (h : (a : ℝ) + s = (b : ℝ) + t) : a = b := by
  rcases lt_trichotomy a b with hab | hab | hab
  · have hstep : (a : ℝ) + 1 ≤ (b : ℝ) := by
      exact_mod_cast (show a + 1 ≤ b by omega)
    linarith [hs.2, ht.1]
  · exact hab
  · have hstep : (b : ℝ) + 1 ≤ (a : ℝ) := by
      exact_mod_cast (show b + 1 ≤ a by omega)
    linarith [ht.2, hs.1]

private theorem exists_cell [Fintype ι] {Y : Set (ι → ℝ)} (ε : ℝ) (x : Y) :
    ∃ r : Fin (Fintype.card ι + 1), ∃ k : ι → ℤ,
      x ∈ cell Y ε ((r.val : ℝ) / (Fintype.card ι + 1 : ℕ)) k := by
  classical
  let N := Fintype.card ι + 1
  have hN : 0 < (N : ℝ) := by dsimp [N]; positivity
  let shift (r : Fin N) : ℝ := (r.val : ℝ) / N
  have hshift (r : Fin N) : shift r ∈ Ico (0 : ℝ) 1 :=
    ⟨by dsimp [shift]; positivity, (div_lt_one hN).mpr (by exact_mod_cast r.isLt)⟩
  change ∃ r : Fin N, ∃ k : ι → ℤ, x ∈ cell Y ε (shift r) k
  by_contra! h
  have hbad (r : Fin N) :
      ∃ i : ι, ∃ a : ℤ, x.val i / ε = (a : ℝ) + shift r := by
    by_contra! hgood
    let k (i : ι) : ℤ := ⌊x.val i / ε - shift r⌋
    apply h r k
    apply mem_cell.mpr
    intro i
    have hfloor := Int.floor_le (x.val i / ε - shift r)
    have hceil := Int.lt_floor_add_one (x.val i / ε - shift r)
    change (k i : ℝ) ≤ _ at hfloor
    change _ < (k i : ℝ) + 1 at hceil
    exact ⟨lt_of_le_of_ne (by linarith) (Ne.symm (hgood i (k i))), by linarith⟩
  choose i a he using hbad
  have hinj : Function.Injective i := by
    intro r s hrs
    have hrs' : (a r : ℝ) + shift r = (a s : ℝ) + shift s := by
      rw [← he r, ← he s, hrs]
    have ha : a r = a s := integer_eq_of_translate_eq (hshift r) (hshift s) hrs'
    have heq : shift r = shift s := by rw [ha] at hrs'; linarith
    apply Fin.ext
    exact_mod_cast ((div_left_inj₀ hN.ne').mp heq)
  have hcard := Fintype.card_le_of_injective i hinj
  simp [N] at hcard

/-- A compact subspace of a finite product of real lines has property C. -/
theorem propertyC [Finite ι] (Y : Set (ι → ℝ)) [CompactSpace Y] : QagtPartQ1.IsCSpace ↥Y := by
  classical
  let := Fintype.ofFinite ι
  intro U hU
  let N := Fintype.card ι + 1
  have hLeb (r : Fin N) : ∃ d : ℝ, 0 < d ∧ ∀ x : Y, ∃ W ∈ U r.val,
      Metric.ball x d ⊆ W := by
    obtain ⟨d, hd, hcover⟩ := lebesgue_number_lemma_of_metric_sUnion
      (s := (univ : Set Y)) isCompact_univ (hU r.val).1 (hU r.val).2.ge
    exact ⟨d, hd, fun x ↦ hcover x (mem_univ x)⟩
  choose d hd hcover using hLeb
  obtain ⟨r₀, _, hmin⟩ := Finset.exists_min_image Finset.univ d Finset.univ_nonempty
  let ε := d r₀
  have hε : 0 < ε := hd r₀
  let shift (m : ℕ) : ℝ := (m : ℝ) / (N : ℝ)
  let V (m : ℕ) : Set (Set Y) :=
    {W | m < N ∧ ∃ k, W = cell Y ε (shift m) k ∧ W.Nonempty}
  refine ⟨V, ?_, eq_univ_of_forall fun x ↦ ?_⟩
  · intro m
    constructor
    · rintro _ ⟨hm, k, rfl, x, hx⟩
      obtain ⟨W, hW, hball⟩ := hcover ⟨m, hm⟩ x
      refine ⟨isOpen_cell Y ε (shift m) k, W, hW, fun y hy ↦ hball ?_⟩
      apply Metric.mem_ball.mpr
      exact (dist_lt_of_mem_cell hε hx hy).trans_le (hmin _ (Finset.mem_univ _))
    · rintro _ ⟨_, k, rfl, _⟩ _ ⟨_, l, rfl, _⟩ hne
      exact disjoint_cell ε (shift m) (fun e ↦ hne (congrArg (cell Y ε (shift m)) e))
  · obtain ⟨r, k, hx⟩ := exists_cell ε x
    exact mem_iUnion.mpr ⟨r.val, mem_sUnion.mpr ⟨_, ⟨r.isLt, k, rfl, x, hx⟩, hx⟩⟩

end TopologyByExample.OpenProblems.Solutions.AlexFinite
