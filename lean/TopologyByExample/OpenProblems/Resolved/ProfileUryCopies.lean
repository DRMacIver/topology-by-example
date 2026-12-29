/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
import Mathlib.Tactic

/-!
# Finite isometric copies in the Urysohn space

Split each point into two copies. Increase their cross distances using
a Lipschitz function. Passing to the metric quotient identifies the
points where the function vanishes.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.UrysohnIsometries

@[expose] public noncomputable section

open RecentProgress3Part1

variable {U G : Type} [MetricSpace U] [Group G]


/-- A presentation of the full group of isometries. -/
structure Model (U G : Type) [MetricSpace U] [Group G] where
  /-- The metric space. -/
  univ : IsUrysohnUniversalSpace U
  /-- The action. -/
  act : G → U → U
  /-- Isometric action. -/
  iso : ∀ g, Isometry (act g)
  /-- The identity fixes each point. -/
  one : ∀ x, act 1 x = x
  /-- The action respects multiplication. -/
  mul : ∀ a b x, act (a * b) x = act a (act b x)
  /-- Every surjective isometry belongs to the group. -/
  full : ∀ f : U → U, Bijective f → Isometry f → ∃ g, act g = f

namespace Model

variable (M : Model U G)

theorem inv (g : G) (x : U) : M.act g⁻¹ (M.act g x) = x := by
  rw [← M.mul, inv_mul_cancel, M.one]

theorem inv' (g : G) (x : U) : M.act g (M.act g⁻¹ x) = x := by
  rw [← M.mul, mul_inv_cancel, M.one]

theorem inverse_dist (g : G) (x y : U) : dist (M.act g⁻¹ x) y = dist x (M.act g y) := by
  rw [← (M.iso g).dist_eq, M.inv']

theorem move {I : Type} [Finite I] (a b : I → U)
    (h : ∀ i j, dist (a i) (a j) = dist (b i) (b j)) :
    ∃ g, ∀ i, M.act g (a i) = b i := by
  classical
  let F := (finite_range a).toFinset
  have hf (x : F) : ∃ i, a i = x.val := (finite_range a).mem_toFinset.mp x.property
  choose i hi using hf
  obtain ⟨f, hb, he, hf⟩ := M.univ.2.2.1 F (b ∘ i) (fun x y ↦ by
    rw [comp_apply, comp_apply, ← h, hi, hi])
  obtain ⟨g, rfl⟩ := M.full f hb he
  refine ⟨g, fun j ↦ ?_⟩
  let x : F := ⟨a j, (finite_range a).mem_toFinset.mpr (mem_range_self _)⟩
  change M.act g x.val = b j
  rw [hf, comp_apply, ← dist_eq_zero, ← h, hi]
  exact dist_self _

theorem transitive (x y : U) : ∃ g, M.act g x = y := by
  obtain ⟨g, hg⟩ := M.move (fun _ : Unit ↦ x) (fun _ ↦ y) (by simp)
  exact ⟨g, hg ()⟩

end Model

/-- A pair of labelled copies of the space. -/
def Double (U : Type) := U × Bool

instance [Finite U] : Finite (Double U) := inferInstanceAs (Finite (U × Bool))

/-- Split points according to a function of Lipschitz constant at most one. -/
@[instance_reducible] def split (r : U → ℝ) (hr : ∀ x y, r x ≤ dist x y + r y) :
    PseudoMetricSpace (Double U) where
  dist p q := if p.2 = q.2 then dist p.1 q.1 else max (dist p.1 q.1) (r p.1 + r q.1)
  dist_self p := by simp
  dist_comm p q := by simp only [eq_comm (a := p.2), dist_comm p.1, add_comm (r p.1)]
  dist_triangle p q s := by
    have h := dist_triangle p.1 q.1 s.1
    by_cases he : p.2 = s.2
    · simp only [ite_eq_left he]
      exact h.trans (add_le_add (by split_ifs; exacts [le_rfl, le_max_left _ _])
        (by split_ifs; exacts [le_rfl, le_max_left _ _]))
    simp only [ite_eq_right he]
    refine max_le (h.trans (add_le_add (by split_ifs; exacts [le_rfl, le_max_left _ _])
      (by split_ifs; exacts [le_rfl, le_max_left _ _]))) ?_
    split_ifs with h₁ h₂
    · exact False.elim (he (h₁.trans h₂))
    · exact le_trans (by linarith [hr p.1 q.1] :
        r p.1 + r s.1 ≤ dist p.1 q.1 + (r q.1 + r s.1)) (by gcongr; exact le_max_right _ _)
    · have h' := hr s.1 q.1
      rw [dist_comm] at h'
      exact le_trans (by linarith :
        r p.1 + r s.1 ≤ r p.1 + r q.1 + dist q.1 s.1) (by gcongr; exact le_max_right _ _)
    have h' := hr s.1 q.1
    rw [dist_comm] at h'
    exact le_trans (by linarith : r p.1 + r s.1 ≤ r p.1 + r q.1 + dist q.1 s.1)
      (add_le_add (le_max_right _ _) (le_max_left _ _))

/-- Realize both copies simultaneously and identify the first with the
original set. This gives a global isometry with the required displacements. -/
theorem Model.copies (M : Model U G) {A : Set U} (ha : A.Finite)
    (r : U → ℝ) (hr : ∀ x y, r x ≤ dist x y + r y) :
    ∃ g, ∀ x ∈ A, ∀ y ∈ A, dist (M.act g x) y = max (dist x y) (r x + r y) := by
  have := ha.to_subtype
  let d : PseudoMetricSpace (Double A) := split (fun x : A ↦ r x) (fun x y ↦ hr x y)
  have : Finite (SeparationQuotient (Double A)) :=
    Finite.of_surjective _ SeparationQuotient.surjective_mk
  obtain ⟨e, he⟩ := M.univ.2.2.2 (SeparationQuotient (Double A)) inferInstance
  let c (b : Bool) (x : A) : Double A := (x, b)
  let a (b : Bool) (x : A) := e (SeparationQuotient.mk (c b x))
  have h (b : Bool) (x y : A) : dist (a b x) (a b y) = dist x.val y.val := by
    unfold a
    rw [he.dist_eq, SeparationQuotient.dist_mk]
    change (if b = b then dist x.val y.val else
      max (dist x.val y.val) (r x.val + r y.val)) = _
    exact ite_eq_left rfl
  obtain ⟨g, hg⟩ := M.move (a false) (Subtype.val : A → U) (h false)
  obtain ⟨k, hk⟩ := M.move (Subtype.val : A → U) (a true) (fun x y ↦ (h true x y).symm)
  refine ⟨g * k, fun x hx y hy ↦ ?_⟩
  rw [M.mul, show M.act k x = _ from hk ⟨x, hx⟩]
  calc
    _ = dist (M.act g (a true ⟨x, hx⟩)) (M.act g (a false ⟨y, hy⟩)) := by rw [hg]
    _ = _ := by
      rw [(M.iso g).dist_eq]
      unfold a
      rw [he.dist_eq, SeparationQuotient.dist_mk]
      rfl

end

end TopologyByExample.OpenProblems.Resolved.UrysohnIsometries
