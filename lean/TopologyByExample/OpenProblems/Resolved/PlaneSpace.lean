/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblemsPart02
public import TopologyByExample.OpenProblems.Resolved.PlaneColoring

/-!
# A union of planes in a product of `ω₁` planes

Given a colouring of the pairs of countable ordinals, a copy of the plane is attached to every
countable ordinal. On its own copy a coordinate is the identity; on the copies attached to smaller
ordinals it is a map with values on a line chosen by the colouring, and on later copies it is
constant. The coordinates give an uncountable discrete family in the square of the function space
`C_p(X)`, for every colouring. This file also records the finite data of a neighbourhood in
`C_p(X)`.

The construction is the one used on `ω₂` in the solution of `TBE-OP-0442`, written by Codex
(OpenAI's AI model) working under the direction of Deklan Webster; the proofs here are adapted
from it.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.PlaneSpace

open TkachukCpOpenProblems
open Solutions.TbeOp0442 (Plane OnLine LineMap along sample sample_hits scalar_tests Basic
  basic_subset)

noncomputable section

variable (c : OmegaOne → OmegaOne → ℕ)

/-- Coordinate `j` on the plane indexed by `i`. -/
def coord (i j : OmegaOne) : Plane → Plane :=
  if i = j then id else if i < j then (sample (c i j)).val else fun _ ↦ 0

theorem coord_self (i) : coord c i i = id := by simp only [coord, ↓reduceIte]

theorem coord_above {i j} (h : i < j) : coord c i j = (sample (c i j)).val := by
  simp only [coord, h.ne, ↓reduceIte, h, mem_ofPred_eq]

theorem coord_below {i j} (h : j < i) : coord c i j = fun _ ↦ 0 := by
  simp only [coord, h.ne', ↓reduceIte, h.not_gt]

theorem coord_continuous (i j) : Continuous (coord c i j) := by
  rcases lt_trichotomy i j with h | rfl | h
  · rw [coord_above c h]
    exact (sample _).val.continuous
  · rw [coord_self]
    exact continuous_id
  · rw [coord_below c h]
    exact continuous_const

theorem coord_onLine {i j} (h : i ≠ j) : OnLine (coord c i j) := by
  rcases h.lt_or_gt with hh | hh
  · rw [coord_above c hh]
    exact (sample _).property
  · rw [coord_below c hh]
    exact ⟨0, 0, fun _ ↦ ⟨0, by simp only [along, sub_self, smul_zero, add_zero]⟩⟩

/-- Applying a coordinate map to a line-valued map still gives a line-valued map. -/
def composed (i j : OmegaOne) (u : LineMap) : LineMap := by
  refine ⟨⟨coord c i j ∘ u.val, (coord_continuous c i j).comp u.val.continuous⟩, ?_⟩
  change OnLine (coord c i j ∘ u.val)
  by_cases h : i = j
  · rw [h, coord_self]
    exact u.property
  · obtain ⟨v, w, he⟩ := coord_onLine c h
    exact ⟨v, w, fun t ↦ he (u.val t)⟩

/-- The union of the copies of the plane, with the subspace topology from the product. -/
def carrier : Set (OmegaOne → Plane) :=
  {x | ∃ (i : OmegaOne) (t : Plane), ∀ j, x j = coord c i j t}

/-- The point parametrized by `t` on the `i`-th copy of the plane. -/
def point (i : OmegaOne) (t : Plane) : carrier c :=
  ⟨fun j ↦ coord c i j t, i, t, fun _ ↦ rfl⟩

theorem point_continuous (i) : Continuous (point c i) :=
  (continuous_pi fun j ↦ coord_continuous c i j).subtype_mk _

theorem point_exists (x : carrier c) : ∃ i t, point c i t = x := by
  obtain ⟨i, t, he⟩ := x.property
  exact ⟨i, t, Subtype.ext (funext fun j ↦ (he j).symm)⟩

private def area (p q r : Plane) : ℝ :=
  (q.1 - p.1) * (r.2 - p.2) - (q.2 - p.2) * (r.1 - p.1)

private theorem area_eq_zero {u : Plane → Plane} (h : OnLine u) (p q r : Plane) :
    area (u p) (u q) (u r) = 0 := by
  obtain ⟨v, w, h⟩ := h
  obtain ⟨a, ha⟩ := h p
  obtain ⟨b, hb⟩ := h q
  obtain ⟨d, hd⟩ := h r
  rw [ha, hb, hd]
  simp only [area, along, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
    Prod.fst_sub, Prod.snd_sub, smul_eq_mul]
  ring

private abbrev Pairs := CpSpace (carrier c) × CpSpace (carrier c)

private def proj (i : OmegaOne) : Pairs c :=
  (⟨fun x ↦ (x.val i).1, ((continuous_apply i).comp continuous_subtypeVal).fst⟩,
   ⟨fun x ↦ (x.val i).2, ((continuous_apply i).comp continuous_subtypeVal).snd⟩)

private def readPair (i : OmegaOne) (g : Pairs c) (p : Plane) : Plane :=
  (g.1.val (point c i p), g.2.val (point c i p))

private def test (i : OmegaOne) (g : Pairs c) : ℝ :=
  area (readPair c i g 0) (readPair c i g (1, 0)) (readPair c i g (0, 1))

private theorem test_continuous (i : OmegaOne) : Continuous (test c i) := by
  have hd (p : Plane) : Continuous fun g ↦ readPair c i g p :=
    ((Solutions.TbeOp3534.continuous_eval _).comp continuous_fst).prodMk
      ((Solutions.TbeOp3534.continuous_eval _).comp continuous_snd)
  unfold test area
  exact (((hd _).fst.sub (hd _).fst).mul ((hd _).snd.sub (hd _).snd)).sub
    (((hd _).snd.sub (hd _).snd).mul ((hd _).fst.sub (hd _).fst))

private theorem test_ne_zero (i j) : test c i (proj c j) ≠ 0 ↔ i = j := by
  have he : readPair c i (proj c j) = coord c i j := rfl
  unfold test
  rw [he]
  by_cases h : i = j
  · subst j
    rw [coord_self]
    norm_num [area]
  · rw [area_eq_zero (coord_onLine c h)]
    simp only [ne_eq, not_true_eq_false, h]

/-- The square of the function space contains an uncountable discrete set, for every colouring. -/
theorem exists_discrete_square : ∃ D : Set (CpSpace (carrier c) × CpSpace (carrier c)),
    IsDiscrete D ∧ ¬ D.Countable := by
  have hi : Function.Injective (proj c) := by
    intro i j h
    apply (test_ne_zero c i j).mp
    rw [← h]
    exact (test_ne_zero c i i).mpr rfl
  refine ⟨range (proj c), isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_, fun h ↦ ?_⟩
  · rintro _ ⟨i, rfl⟩
    refine ⟨{g | test c i g ≠ 0}, isOpen_ne_fun (test_continuous c i) continuous_const,
      eq_singleton_iff_unique_mem.mpr ⟨⟨(test_ne_zero c i i).mpr rfl,
      mem_range_self _⟩, ?_⟩⟩
    rintro _ ⟨h, j, rfl⟩
    exact congrArg (proj c) ((test_ne_zero c i j).mp h).symm
  · rw [← image_univ] at h
    exact not_countable_univ (countable_of_injective_of_countable_image hi.injOn h)

end

end TopologyByExample.OpenProblems.Resolved.PlaneSpace

end
