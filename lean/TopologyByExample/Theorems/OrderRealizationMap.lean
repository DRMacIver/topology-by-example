/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart03

/-!
# Realisation of monotone maps between finite partial orders

Push barycentric coordinates forward by summing the weights in each fibre.
The positive support is the image of the old support. In particular the
greatest-vertex comparison is natural, and a section of a monotone map
realises to a section.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.McCord.Realization

variable {P Q R : Type*} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]
  [PartialOrder R] [Fintype R] (f : P →o Q)

open Classical in
omit [Fintype Q] in
theorem fiber_pos (w : Realization P) (b : Q) :
    0 < ∑ a, (if f a = b then w.weight a else 0) ↔ ∃ a, 0 < w.weight a ∧ f a = b := by
  constructor
  · intro h
    by_contra! hn
    apply h.not_ge
    refine Finset.sum_nonpos fun a _ ↦ ?_
    split_ifs with he
    · exact le_of_not_gt fun ha ↦ hn a ha he
    · exact le_rfl
  · rintro ⟨a, ha, rfl⟩
    exact Finset.sum_pos' (fun i _ ↦ by split <;> first | exact w.weight_nonneg i | exact le_rfl)
      ⟨a, Finset.mem_univ _, by simpa using ha⟩

open Classical in
/-- Push the weights of a point along a monotone map. -/
def map : C(Realization P, Realization Q) where
  toFun w := ⟨fun b ↦ ∑ a, if f a = b then w.weight a else 0, by
    refine ⟨fun _ ↦ Finset.sum_nonneg fun i _ ↦ ?_, ?_, fun b c hb hc ↦ ?_⟩
    · split <;> first | exact w.weight_nonneg i | exact le_rfl
    · rw [Finset.sum_comm]
      simp [sum_weight]
    · obtain ⟨a, ha, rfl⟩ := (fiber_pos f w b).mp hb
      obtain ⟨a', ha', rfl⟩ := (fiber_pos f w c).mp hc
      exact (w.weight_comparable ha ha').imp (fun h ↦ f.monotone h) (fun h ↦ f.monotone h)⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    refine continuous_pi fun b ↦ continuous_finsetSum _ fun a _ ↦ ?_
    by_cases h : f a = b
    · simp only [h, ↓reduceIte]
      exact continuous_weight _
    · simp only [h, ↓reduceIte]
      exact continuous_const

open Classical in
theorem map_weight (w : Realization P) (b : Q) :
    (map f w).weight b = ∑ a, if f a = b then w.weight a else 0 := rfl

/-- The support of the new point is the image of the original support. -/
theorem map_weight_pos (w : Realization P) (b : Q) :
    0 < (map f w).weight b ↔ ∃ a, 0 < w.weight a ∧ f a = b :=
  fiber_pos f w b

/-- The greatest supported vertex commutes with monotone maps. -/
@[simp] theorem greatestVertex_map (w : Realization P) :
    (map f w).greatestVertex = f w.greatestVertex := by
  refine le_antisymm ?_ ((map f w).le_greatestVertex ((map_weight_pos f w _).mpr
    ⟨_, w.weight_greatestVertex_pos, rfl⟩))
  obtain ⟨a, ha, he⟩ := (map_weight_pos f w _).mp (map f w).weight_greatestVertex_pos
  exact he.symm.trans_le (f.monotone (w.le_greatestVertex ha))

/-- Evaluating a function against the new weights is evaluating its pullback. -/
theorem sum_map_weight (w : Realization P) (g : Q → ℝ) :
    ∑ b, (map f w).weight b * g b = ∑ a, w.weight a * g (f a) := by
  simp_rw [map_weight, Finset.sum_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun a _ ↦ ?_
  rw [Finset.sum_eq_single (f a)]
  · simp
  · intro b _ h
    rw [ite_eq_right (Ne.symm h), zero_mul]
  · simp

@[simp] theorem map_id :
    map (OrderHom.id (α := P)) = ContinuousMap.id (Realization P) := by
  classical
  apply ContinuousMap.ext
  intro w
  apply Subtype.ext
  funext a
  change (map (OrderHom.id (α := P)) w).weight a = w.weight a
  rw [map_weight]
  change (∑ b, if b = a then w.weight b else 0) = w.weight a
  simp

/-- Composition of monotone maps realises to composition of continuous maps. -/
theorem map_comp (g : Q →o R) : map (g.comp f) = (map g).comp (map f) := by
  classical
  apply ContinuousMap.ext
  intro w
  apply Subtype.ext
  funext c
  change (map (g.comp f) w).weight c = (map g (map f w)).weight c
  rw [map_weight, map_weight]
  simpa [mul_ite] using (sum_map_weight f w (fun b ↦ if g b = c then 1 else 0)).symm

/-- An order retraction induces a retraction of order complexes. -/
theorem map_leftInverse {g : Q →o P} (h : Function.LeftInverse g f) :
    Function.LeftInverse (map g) (map f) := by
  have he : g.comp f = OrderHom.id := OrderHom.ext _ _ (funext h)
  intro w
  change ((map g).comp (map f)) w = w
  rw [← map_comp, he, map_id]
  rfl

end TopologyByExample.McCord.Realization
