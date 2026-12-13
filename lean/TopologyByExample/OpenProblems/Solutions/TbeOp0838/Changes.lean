/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0838.Missing

/-!
# One obstruction for each countable support

Changing one row, only in columns at or above a prescribed ordinal, gives a
vector which no member of the dense family realizes on a countable set.
The countable support also includes all columns needed by the function.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter Function
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

/-- Data for testing a continuous function against a modified matrix. -/
structure Test (x : Index → Cube) (i : Index) where
  /-- A countable set controlling the function and the missing projection. -/
  U : Set Index
  /-- The extension of a member of the dense family to the cube. -/
  f : Cube → ℝ
  /-- The matrix after modifying a row. -/
  y : Index → Cube
  count : U.Countable
  self : i ∈ U
  cont : Continuous f
  control : ∀ u v, EqOn u v U → f u = f v
  rows : ∀ k, k < i → y k = x k
  columns : ∀ k, EqOn (y k) (x k) (Iio i)

variable {x : Index → Cube} {D : Set (CpSpace (range x))}

/-- Pick a function with well-separated values on the designated pair. -/
private theorem pick_function (hd : Dense D) (a b : range x) (hne : a ≠ b) :
    ∃ f : D, f.val.val a < 1 ∧ 1 < f.val.val b := by
  classical
  have ho : IsOpen {z : range x → ℝ | z a < 1 ∧ 1 < z b} :=
    (isOpen_lt (continuous_apply a) continuous_const).inter
      (isOpen_lt continuous_const (continuous_apply b))
  exact (dense_evaluations hd).exists_mem_open ho
    ⟨fun k ↦ if k = a then 0 else 2, by simp [hne.symm]⟩

/-- The clopen obstruction can be realized by altering only one row. -/
private theorem make_test (hx : RowData x) (hd : Dense D) [ZeroDimensionalSpace D]
    (i : Index) :
    ∃ w : Test x i,
      (∃ f : D, ∀ k, w.f (x k) = f.val.val (rangeFactorization x k)) ∧
      ∀ g : D, ¬∀ k ∈ w.U, g.val.val (rangeFactorization x k) = w.f (w.y k) := by
  classical
  obtain ⟨a, b, hia, hne, hab⟩ := hx.pairs i
  let p := rangeFactorization x a
  obtain ⟨f, hfa, hfb⟩ := pick_function hd p (rangeFactorization x b)
    (fun h ↦ hne (congrArg Subtype.val h))
  obtain ⟨F, H, hF, hc, he, hs⟩ := extend_rows hx.full f.val
  -- Use the entire connected cube as parameter, keeping the low coordinates fixed.
  let r (t : Cube) := (Iio i).piecewise (x a) t
  have hr : Continuous r := by
    refine continuous_pi fun j ↦ ?_
    by_cases h : j ∈ Iio i
    · simp only [r, piecewise_eq_of_mem _ _ _ h, continuous_const]
    simpa only [r, piecewise_eq_of_notMem _ _ _ h] using continuous_apply j
  have hra : r (x a) = x a := piecewise_same _ _
  have hrb : r (x b) = x b := by
    funext j
    by_cases h : j ∈ Iio i
    · exact (piecewise_eq_of_mem _ _ _ h).trans (hab h)
    exact piecewise_eq_of_notMem _ _ _ h
  let G (t : Cube) (k : range x) := if k = p then H (r t) else f.val.val k
  have hg : Continuous G := by
    refine continuous_pi fun k ↦ ?_
    by_cases h : k = p
    · simpa only [G, ite_eq_left h, Function.comp_def] using hc.comp hr
    simp only [G, ite_eq_right h, continuous_const]
  have ha : G (x a) = f.val.val := by
    funext k
    by_cases h : k = p
    · rw [h]
      simp only [G, ↓reduceIte, hra, he, p]
    exact ite_eq_right h
  have hb : 1 < G (x b) p := by
    simpa only [G, ↓reduceIte, hrb, he] using hfb
  let ρ := fun z : D ↦ z.val.val
  have hind : IsInducing (fun f : CpSpace (range x) ↦ f.val) := ⟨rfl⟩
  have hρ : IsInducing ρ := hind.comp IsInducing.subtypeVal
  obtain ⟨A, t, hA, hmiss⟩ := missing_projection hρ (dense_evaluations hd)
    f p hfa hg (x a) (x b) ha hb
  -- Representatives of rows need not be unique. The changed row must represent p.
  let key (k : range x) := if k = p then a else k.property.choose
  have hkey (k : range x) : rangeFactorization x (key k) = k := by
    by_cases h : k = p
    · simp only [h, key, ↓reduceIte, p]
    simp only [key, ite_eq_right h]
    exact Subtype.ext k.property.choose_spec
  let y := fun k ↦ if k = a then r t else x k
  let U := insert i (F ∪ key '' A)
  have hU : U.Countable := (hF.union (hA.image key)).insert i
  have low (k) (hk : k < i) : y k = x k := ite_eq_right (hk.trans_le hia).ne
  have fixed (k) : EqOn (y k) (x k) (Iio i) := by
    intro j hj
    by_cases h : k = a
    · simp only [h, y, ↓reduceIte, r, piecewise_eq_of_mem _ _ _ hj]
    simp only [y, ite_eq_right h]
  have ctl (u v) (h : EqOn u v U) : H u = H v :=
    hs u v (h.mono (subset_union_left.trans (subset_insert _ _)))
  refine ⟨⟨U, H, y, hU, mem_insert _ _, hc, ctl, low, fixed⟩, ⟨f, he⟩, ?_⟩
  intro g hg'
  apply hmiss g
  intro k hk
  have h : ρ g (rangeFactorization x (key k)) = H (y (key k)) :=
    hg' _ (mem_insert_of_mem _ (Or.inr (mem_image_of_mem key hk)))
  rw [hkey] at h
  rw [h]
  by_cases hkp : k = p
  · simp only [hkp, G, key, ↓reduceIte, y]
  have hka : key k ≠ a := fun h ↦ hkp ((hkey k).symm.trans (congrArg _ h))
  simp only [y, ite_eq_right hka, he, hkey, G, ite_eq_right hkp]

/-- Distinct tests would have to avoid every cross realization. -/
theorem exists_incompatible (hx : RowData x) (hd : Dense D) [ZeroDimensionalSpace D] :
    ∃ w : ∀ i, Test x i,
      ∀ i j, ¬∀ k ∈ (w i).U, (w j).f (x k) = (w i).f ((w i).y k) := by
  choose w hf hmiss using make_test hx hd
  refine ⟨w, fun i j h ↦ ?_⟩
  obtain ⟨f, he⟩ := hf j
  exact hmiss i f fun k hk ↦ (he k).symm.trans (h k hk)

end TopologyByExample.OpenProblems.Solutions.TbeOp0838
