/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.General.FinitePrefix
public import TopologyByExample.Theorems.Banach.General.DenseMap

/-!
# Compatible approximate splittings

At step n control the displacement in the original level and also
the displacement in the finite product to which it has already been
identified. The inverse maps then satisfy the same error bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach.Frechet

open Cardinals Frechet

universe u v w z

variable {Y : ℕ → Type*} [∀ n, MetricSpace (Y n)] (T : ∀ n, Y (n + 1) → Y n)

/-- Each map is approximated by dropping the newest coordinate. -/
def SplitsFinely : Prop :=
  ∀ n, ∀ U : Set (Y n × Y n), IsOpen U → (∀ y, (y, y) ∈ U) →
    ∃ e : Y (n + 1) ≃ₜ Y n × Y (n + 1), ∀ y, (T n y, (e y).1) ∈ U

/-- Simultaneous forward and backward control in the tower and the
finite-product presentation. -/
def Splittings (e : ∀ n, Y n ≃ₜ Block Y n) : Prop :=
  ∀ n, (∀ u, dist (e n (T n u)) (Block.drop n (e (n + 1) u)) ≤ 1 / (2 : ℝ) ^ n) ∧
    ∀ y : ∀ i, Y i, dist ((e n).symm (Block.take n y))
      (T n ((e (n + 1)).symm (Block.take (n + 1) y))) ≤ 1 / (2 : ℝ) ^ n

theorem SplitsFinely.exists_splittings (h : SplitsFinely T) :
    ∃ e : ∀ n, Y n ≃ₜ Block Y n, Splittings T e := by
  have step (n : ℕ) (a : Y n ≃ₜ Block Y n) : ∃ b : Y (n + 1) ≃ₜ Block Y (n + 1),
      (∀ u, dist (a (T n u)) (Block.drop n (b u)) ≤ 1 / (2 : ℝ) ^ n) ∧
      ∀ y : ∀ i, Y i, dist (a.symm (Block.take n y))
        (T n (b.symm (Block.take (n + 1) y))) ≤ 1 / (2 : ℝ) ^ n := by
    let r := 1 / (2 : ℝ) ^ n
    let U : Set (Y n × Y n) := {p | dist (a p.1) (a p.2) < r} ∩ {p | dist p.1 p.2 < r}
    have ho : IsOpen U := (isOpen_lt
      ((a.continuous.comp continuous_fst).dist (a.continuous.comp continuous_snd))
      continuous_const).inter (isOpen_lt (continuous_fst.dist continuous_snd) continuous_const)
    have hr : 0 < r := by unfold r; positivity
    obtain ⟨d, hd⟩ := h n U ho (fun y ↦ by simp [U, hr])
    let b := (d.trans (a.prodCongr (.refl _))).trans (Block.append n)
    have he (u) : Block.drop n (b u) = a (d u).1 := Block.drop_append _ _
    refine ⟨b, fun u ↦ by rw [he]; exact (hd u).1.le, fun y ↦ ?_⟩
    let z := b.symm (Block.take (n + 1) y)
    have hz : (d z).1 = a.symm (Block.take n y) := by
      apply a.injective
      rw [← he, a.apply_symm_apply]
      unfold z
      rw [b.apply_symm_apply]
      rfl
    rw [← hz, dist_comm]
    exact (hd z).2.le
  choose advance hadvance using step
  let e : ∀ n, Y n ≃ₜ Block Y n := Nat.rec (motive := fun n ↦ Y n ≃ₜ Block Y n)
    (Homeomorph.piUnique (fun i : Fin 1 ↦ Y i)).symm advance
  exact ⟨e, fun n ↦ hadvance n (e n)⟩

theorem splitsFinely_linear {E : ℕ → Type*} [∀ n, NormedAddCommGroup (E n)]
    [∀ n, NormedSpace ℝ (E n)] [∀ n, CompleteSpace (E n)]
    (t : ∀ n, E (n + 1) →L[ℝ] E n) (hd : ∀ n, DenseRange (t n))
    (hi : ∀ n, ¬ FiniteDimensional ℝ (E (n + 1))) :
    SplitsFinely (fun n ↦ t n) :=
  fun n _ ho hu ↦ approximates_projection_of_denseRange (hi n) (hd n) ho hu

end TopologyByExample.Banach.Frechet
