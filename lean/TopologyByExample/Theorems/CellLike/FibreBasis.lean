/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.NormalData

/-!
# A fibre basis with chosen extensions

Work one homogeneous degree at a time. A basis of the fibre cohomology
is represented by cochains extending over the total space, closed through
the first filtration step. Multiplying them by base cochains computes
the first differential in the base filtration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {B E X : SSet.{0}} {p q : ℕ} {f : E ⟶ B} {C : Charts f X}
  {I : Type*} [Fintype I]

/-- A homogeneous fibre basis with extensions over the total space whose
differentials vanish over vertices and edges. -/
structure FibreBasis (C : Charts f X) (q : ℕ) (I : Type*) [Fintype I] where
  /-- The chosen extensions. -/
  b : I → Co E
  /-- The corresponding fibre representatives. -/
  v : I → Co X
  normal : ∀ i, Normal q (b i)
  degree : ∀ i, Pure q (v i)
  cycle : ∀ i, d (v i) = 0
  trace : ∀ i, Trace C (b i) (v i)
  weight : ∀ i, W f 2 (d (b i))
  independent : ∀ u : I → F, (∑ i, u i • cl (v i)) = 0 → ∀ i, u i = 0
  spans : ∀ y : H X, Pure q y.val → ∃ u : I → F, y = ∑ i, u i • cl (v i)

namespace FibreBasis

variable (G : FibreBasis C q I) {t : I → Co B}

/-- The linear combination with cochain coefficients from the base. -/
def combine (t : I → Co B) : Co E := ∑ i, cup (pull f (t i)) (G.b i)

/-- The corresponding fibre classes at each nondegenerate base simplex. -/
def front (p : ℕ) (t : I → Co B) (x : B.nonDegenerate p) : H X :=
  ∑ i, t i (.mk x.val) • cl (G.v i)

theorem normal_combine (h : ∀ i, Normal p (t i)) : Normal (p + q) (G.combine t) :=
  Normal.sum fun i _ ↦ ((h i).pull f).cup (G.normal i)

theorem layer (h : ∀ i, Normal p (t i)) :
    Layer C p (G.combine t) (G.front p t) := by
  have he (i : I) (_ : i ∈ Finset.univ) :
      Layer C p (cup (pull f (t i)) (G.b i)) (fun x ↦ t i (.mk x.val) • cl (G.v i)) :=
    (G.trace i).layer (h i).pure (h i).nrm (G.normal i).pure (G.degree i) (G.cycle i)
  have e : G.front p t = ∑ i, fun x : B.nonDegenerate p ↦ t i (.mk x.val) • cl (G.v i) := by
    funext x
    rw [Finset.sum_apply]
    rfl
  rw [e]
  exact Layer.sum he

theorem front_zero (h : ∀ i, Normal p (t i)) (he : G.front p t = 0) : ∀ i, t i = 0 := by
  intro i
  refine (h i).ext (Normal.zero _) fun x ↦ ?_
  exact G.independent (fun j ↦ t j (.mk x.val)) (congrFun he x) i

theorem d_combine (t : I → Co B) :
    d (G.combine t) = G.combine (fun i ↦ d (t i)) +
      ∑ i, cup (pull f (t i)) (d (G.b i)) := by
  simp only [combine, map_sum, d_cup, d_pull, Finset.sum_add_distrib]

theorem error_weight (h : ∀ i, Normal p (t i)) :
    W f (p + 2) (∑ i, cup (pull f (t i)) (d (G.b i))) :=
  W.sum fun i _ ↦ (weight_pull f (h i).pure (h i).nrm).on_cup (G.weight i)

theorem d_layer (h : ∀ i, Normal p (t i)) :
    Layer C (p + 1) (d (G.combine t)) (G.front (p + 1) (fun i ↦ d (t i))) := by
  rw [d_combine]
  simpa only [add_zero] using (G.layer fun i ↦ (h i).diff).add
    (Layer.higher C (G.error_weight h))

theorem d_weight (h : ∀ i, Normal p (t i)) (hd : ∀ i, d (t i) = 0) :
    W f (p + 2) (d (G.combine t)) := by
  rw [d_combine]
  have hz : G.combine (fun i ↦ d (t i)) = 0 := by simp [combine, hd]
  rw [hz, zero_add]
  exact G.error_weight h

theorem realize {u : B.nonDegenerate p → H X} (hu : ∀ x, Pure q (u x).val) :
    ∃ t, (∀ i, Normal p (t i)) ∧ G.front p t = u := by
  choose k hk using fun x ↦ G.spans _ (hu x)
  refine ⟨fun i ↦ ndCo (fun x ↦ k x i), fun _ ↦ normal_ndCo _, ?_⟩
  funext x
  rw [front, hk x]
  simp only [ndCo_apply]

end FibreBasis

end TopologyByExample.CellLike
