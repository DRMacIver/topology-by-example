/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Uniform

/-!
# A compact family of scaled characteristic functions

For each rational height above zero take the Corson compactum of
the corresponding complex. Scale all its indicators to that height.
The closure of this countable union has only countable supports,
and every nonzero point still has a single positive height.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.CoverFamilies

open CorsonCcc

/-- Rational heights used to define the dense subspace. -/
abbrev Level := {s : ℚ // 0 < s ∧ s ≤ 1}

variable (H : CoverFamilies)

/-- Scale each indicator to a constant positive height. -/
def scaled (s : Level) (b : CccComplexSpace (H.faces s.val)) (i : OmegaOne) : ℝ :=
  if b.val i then (s.val : ℝ) else 0

/-- The closed family determined by a system of levels. -/
def cone : Set (OmegaOne → ℝ) := closure (⋃ s, range (H.scaled s))

theorem continuous_scaled (s) : Continuous (H.scaled s) := by
  refine continuous_pi fun i ↦ ?_
  let f (b : Bool) : ℝ := if b then (s.val : ℝ) else 0
  exact (continuous_of_discreteTopology (f := f)).comp
    ((continuous_apply i).comp continuous_subtypeVal)

theorem scaled_mem (s b) : H.scaled s b ∈ H.cone :=
  subset_closure (mem_iUnion.mpr ⟨s, mem_range_self _⟩)

theorem bounded {x} (hx : x ∈ H.cone) (i) : x i ∈ Icc (0 : ℝ) 1 := by
  refine closure_minimal ?_ (isClosed_Icc.preimage (continuous_apply i)) hx
  intro y hy
  obtain ⟨s, b, rfl⟩ := mem_iUnion.mp hy
  change H.scaled s b i ∈ Icc _ _
  unfold scaled
  split
  · exact ⟨by exact_mod_cast s.property.1.le, by exact_mod_cast s.property.2⟩
  simp

theorem height {x} (hx : x ∈ H.cone) :
    ∃ r ∈ Icc (0 : ℝ) 1, ∀ i, x i ≠ 0 → x i = r := by
  classical
  by_cases h : ∃ i, x i ≠ 0
  · obtain ⟨i, hi⟩ := h
    refine ⟨x i, H.bounded hx i, fun j hj ↦ ?_⟩
    have he : x j = 0 ∨ x i = 0 ∨ x j = x i := by
      refine closure_minimal ?_ ((isClosed_eq (continuous_apply j) continuous_const).union
        ((isClosed_eq (continuous_apply i) continuous_const).union
          (isClosed_eq (continuous_apply j) (continuous_apply i)))) hx
      intro y hy
      obtain ⟨s, b, rfl⟩ := mem_iUnion.mp hy
      change H.scaled s b j = 0 ∨ H.scaled s b i = 0 ∨ H.scaled s b j = H.scaled s b i
      unfold scaled
      split_ifs <;> simp
    exact (he.resolve_left hj).resolve_left hi
  exact ⟨0, by simp, fun i hi ↦ (h ⟨i, hi⟩).elim⟩

theorem cut {x} (hx : x ∈ H.cone) (s : ℚ) : H.allow s {i | (s : ℝ) < x i ∧ 0 < x i} := by
  apply of_finite
  intro F hF
  rcases F.eq_empty_or_nonempty with rfl | ⟨i, hi⟩
  · exact H.restrict le_rfl (by simp) (H.one s (Classical.arbitrary OmegaOne))
  let D := ⋂ i ∈ F, {y : OmegaOne → ℝ | (s : ℝ) < y i ∧ 0 < y i}
  have ho : IsOpen D := isOpen_biInter_finset fun i _ ↦
    (isOpen_lt continuous_const (continuous_apply i)).inter
      (isOpen_lt continuous_const (continuous_apply i))
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hx D ho (mem_iInter₂.mpr fun _ h ↦ hF h)
  obtain ⟨t, b, rfl⟩ := mem_iUnion.mp hy'
  have he (j) (hj : j ∈ F) : b.val j = true ∧ s < t.val := by
    have hz : (s : ℝ) < H.scaled t b j ∧ 0 < H.scaled t b j := mem_iInter₂.mp hy j hj
    cases hb : b.val j with
    | false => simp [scaled, hb] at hz
    | true => simpa [scaled, hb] using hz.1
  exact H.restrict (he i hi).2.le (fun j hj ↦ (he j hj).1) (below (b := b))

theorem unitFamily (hs : ∀ s E, H.allow s E → E.Countable) : UnitFamily H.cone := by
  have hK : IsCompact {x : OmegaOne → ℝ | ∀ i, x i ∈ Icc (0 : ℝ) 1} :=
    isCompact_pi_infinite fun _ ↦ isCompact_Icc
  refine ⟨hK.of_isClosed_subset isClosed_closure (fun _ h ↦ H.bounded h),
    fun _ h ↦ H.bounded h, fun x hx ↦ (hs _ _ (H.cut hx 0)).mono ?_⟩
  intro i hi
  have h := (H.bounded hx i).1.lt_of_ne (Ne.symm hi)
  exact ⟨by simpa using h, h⟩

/-- Allowed supports occur at every slightly lower positive height. -/
theorem realize {s t : ℚ} (hp : 0 < s) (hl : s ≤ 1) (hst : s < t)
    {D : Set OmegaOne} (hd : H.allow t D) :
    ∃ y ∈ H.cone, (∀ i ∈ D, y i = (s : ℝ)) ∧ (∀ i, 0 ≤ y i) := by
  classical
  let b (i : OmegaOne) := decide (i ∈ D)
  have hb : b ∈ cccComplexCarrier (H.faces s) := by
    intro F hF
    exact ⟨t, hst, H.restrict le_rfl (fun i hi ↦ of_decide_eq_true (hF i hi)) hd⟩
  let z := H.scaled ⟨s, hp, hl⟩ ⟨b, hb⟩
  have hz : z ∈ H.cone := H.scaled_mem _ _
  exact ⟨z, hz, fun i hi ↦ by simp [z, scaled, b, hi], fun i ↦ (H.bounded hz i).1⟩

theorem active : ¬{i | ∃ x ∈ H.cone, x i ≠ 0}.Countable := by
  intro hc
  refine not_countable_univ (α := OmegaOne) (hc.mono fun i _ ↦ ?_)
  obtain ⟨x, hx, he, -⟩ := H.realize (s := 1) zero_lt_one le_rfl (by norm_num : (1 : ℚ) < 2)
    (H.one 2 i)
  exact ⟨x, hx, by simp [he _ (mem_singleton i)]⟩

end TopologyByExample.ScottGame.CoverFamilies
