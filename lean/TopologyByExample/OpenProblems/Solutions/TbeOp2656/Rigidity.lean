/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2656.Words
public import TopologyByExample.OpenProblems.Solutions.TbeOp2656.Coding

/-!
# Continuous selections on the product of fresh coordinates

The coordinate images on a transverse slice are small and therefore constant. Each
coordinate determines both the selected element and whether it acts on the point or
on zero. Comparing slices makes these choices global.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

variable {H : Subgroup Motion} {B : Set Plane} {c : Code}

/-- The fresh points of the plane. -/
def region (H : Subgroup Motion) (B : Set Plane) : Set Plane :=
  {x | ∀ i, Fresh H B i (x i)}

theorem Good.dense_region (h : Good H) (hH : #H < 𝔠) (hB : #B < 𝔠) :
    Dense (region H B) := by
  apply Dense.mono _ (dense_pi (s := fun i ↦ {x | Fresh H B i x}) Set.univ
    fun i _ ↦ (h.large_fresh hH hB i).dense)
  exact fun _ hx i ↦ hx i (mem_univ _)

/-- The two sorts of allowable formulas at this stage are constants and actions. -/
def formula (a : H × Bool) (x : Plane) : Plane :=
  if a.2 then act a.1 x else pt a.1

theorem formula_coord (a : H × Bool) (x : Plane) (i : Bool) :
    formula a x i = frac a.1 i (if a.2 then x i else 0) := by
  rcases a with ⟨g, _ | _⟩ <;> rfl

theorem Fresh.ne_old {i : Bool} {u : ℂ} (hf : Fresh H B i u) (h : Good H) (a b : H) :
    frac a i u ≠ frac b i 0 := by
  intro he
  apply hf.2.1 (b.val⁻¹ * a.val) (H.mul_mem (H.inv_mem b.property) a.property)
  rw [frac_mul _ _ _ (hf.1 _ a.property).1, he, frac_inverse _ _ (h _ b.property i).1]

theorem formula_injective (h : Good H) {x : Plane} (hx : x ∈ region H B) (i : Bool) :
    Function.Injective fun a : H × Bool ↦ formula a x i := by
  rintro ⟨a, _ | _⟩ ⟨b, _ | _⟩ he
  · exact Prod.ext (Subtype.ext ((h.freeAt_zero i).eq_of_frac_eq a.property b.property he)) rfl
  · exact ((hx i).ne_old h b a he.symm).elim
  · exact ((hx i).ne_old h a b he).elim
  · exact Prod.ext (Subtype.ext ((hx i).1.eq_of_frac_eq a.property b.property he)) rfl

/-- Equality of the choices for any two fresh points sharing one coordinate. -/
theorem formula_slice (h : Good H) (hH : #H < 𝔠) (hB : #B < 𝔠)
    (hd : region H B ⊆ domain c)
    (hp : ∀ x ∈ region H B, ∃ a : H × Bool, readCode c x = formula a x)
    {x y : Plane} (hx : x ∈ region H B) (hy : y ∈ region H B)
    {a b : H × Bool} (ha : readCode c x = formula a x) (hb : readCode c y = formula b y)
    {i : Bool} (hi : x i = y i) : a = b := by
  let f : ℂ → Plane := fun u j ↦ if j = i then x j else u
  have hf : Continuous f := by
    apply continuous_pi
    intro j
    by_cases hji : j = i
    · simp only [f, hji, ↓reduceIte]
      exact continuous_const
    · simp only [f, hji, ↓reduceIte]
      exact continuous_id
  have hmem (u : ℂ) (hu : Fresh H B (!i) u) : f u ∈ region H B := by
    intro j
    by_cases hji : j = i
    · simpa [f, hji] using hx i
    · have hj : j = (!i) := by cases i <;> cases j <;> simp_all
      simpa [f, hji, hj] using hu
  let v : ℂ → ℂ := fun u ↦ readCode c (f u) i
  have hv : ContinuousOn v {u | Fresh H B (!i) u} :=
    (continuous_apply i).comp_continuousOn
      ((continuousOn_readCode c).comp hf.continuousOn fun u hu ↦ hd (hmem u hu))
  let S := range fun t : H × Bool ↦ formula t x i
  have hS : #S < 𝔠 := by
    refine mk_range_le.trans_lt ?_
    simp only [mk_prod, lift_id]
    exact mul_lt_of_lt aleph0_lt_continuum.le hH (mk_le_aleph0.trans_lt aleph0_lt_continuum)
  have hvS (u : ℂ) (hu : Fresh H B (!i) u) : v u ∈ S := by
    obtain ⟨t, ht⟩ := hp _ (hmem u hu)
    exact ⟨t, by simp [v, ht, formula_coord, f]⟩
  have he := (h.large_fresh hH hB (!i)).eq_of_small_range (hx _) (hy _) hv hS hvS
  have hx' : f (x (!i)) = x := by
    funext j
    cases i <;> cases j <;> rfl
  have hy' : f (y (!i)) = y := by
    funext j
    cases i <;> cases j <;> simp_all [f]
  apply formula_injective h hx i
  simpa only [v, hx', hy', ha, hb, formula_coord, hi] using he

theorem formula_global (h : Good H) (hH : #H < 𝔠) (hB : #B < 𝔠)
    (hd : region H B ⊆ domain c)
    (hp : ∀ x ∈ region H B, ∃ a : H × Bool, readCode c x = formula a x) :
    ∃ a : H × Bool, EqOn (readCode c) (formula a) (region H B) := by
  obtain ⟨x, hx⟩ := (h.dense_region hH hB).nonempty
  obtain ⟨a, ha⟩ := hp x hx
  refine ⟨a, ?_⟩
  intro y hy
  let z : Plane := fun i ↦ if i then x i else y i
  have hz : z ∈ region H B := by
    intro i
    cases i
    · exact hy false
    · exact hx true
  obtain ⟨b, hb⟩ := hp z hz
  obtain ⟨d, hd'⟩ := hp y hy
  have hab := formula_slice h hH hB hd hp hx hz ha hb (i := true) rfl
  have hbd := formula_slice h hH hB hd hp hz hy hb hd' (i := false) rfl
  rwa [hab, hbd]

end TopologyByExample.OpenProblems.Solutions.TbeOp2656
