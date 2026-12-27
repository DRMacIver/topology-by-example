/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Descent
public import TopologyByExample.Theorems.CellLike.UniversalClass
public import TopologyByExample.Theorems.CellLike.Point
public import TopologyByExample.Theorems.CellLike.Prism

/-!
# Cohomology along a simplicial loop

Integrate a cocycle along a family of simplicial loops by the
prism operator. The common endpoint removes the boundary term.
For the loop classified by a cocycle on the parameter space the
effect on words is descent of all their lower indices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {X Y : SSet.{0}} {p : ℕ} {x : Co X}

theorem cl_prism_d (a : Co (Simplex 1 ⊗ X)) :
    cl (prism (d a)) = cl (pull (along (0 : Fin 2) X) a) +
      cl (pull (along (1 : Fin 2) X) a) := by
  rw [← map_add, ← prism_identity, map_add, cl_d, zero_add]

/-- Take the class of the integral of a pulled-back representative. -/
def integrate (f : Simplex 1 ⊗ X ⟶ Y) : H Y →ₗ[F] H X :=
  cl.comp (prism.comp ((pull f).comp (fixed Y).subtype))

theorem integrate_cl {f : Simplex 1 ⊗ X ⟶ Y}
    (hf : along (0 : Fin 2) X ≫ f = along (1 : Fin 2) X ≫ f) {c : Co Y}
    (hc : d c = 0) : integrate f (cl c) = cl (prism (pull f c)) := by
  obtain ⟨b, hb⟩ := cl_exact hc
  change cl (prism (pull f (cl c).val)) = _
  rw [hb, map_add, map_add, map_add, ← d_pull, cl_prism_d, ← pull_comp, ← pull_comp,
    hf, twice_zero, add_zero]

namespace Space

/-- The loop of cocycles obtained by differentiating an interpolation. -/
def traverse (hx : Normal p x) : Simplex 1 ⊗ X ⟶ Space (p + 1) :=
  classify hx.interpolate.diff (d_d _)

theorem traverse_ends (hx : Normal p x) (hd : d x = 0) :
    along (0 : Fin 2) X ≫ traverse hx = along (1 : Fin 2) X ≫ traverse hx := by
  apply ext
  rw [pull_comp, pull_comp, traverse, pull_classify, ← d_pull, ← d_pull,
    interpolate_zero, interpolate_one, map_zero, hd]

theorem traverse_word (hx : Normal p x) (hd : d x = 0) (w : List ℕ) :
    integrate (traverse hx) (Iterated.eval w (fundamental (p + 1))) =
      Iterated.descent w (cl x) := by
  rw [fundamental, ← Iterated.cl_total _ (closed_generator _),
    integrate_cl (traverse_ends hx hd) (Iterated.total_cycle _ (closed_generator _)),
    ← Iterated.total_pull, traverse, pull_classify, ← Iterated.d_lower, cl_prism_d,
    ← Iterated.lower_pull, ← Iterated.lower_pull, interpolate_zero, interpolate_one,
    Iterated.cl_lower _ (map_zero _), Iterated.cl_lower _ hd, map_zero, map_zero, zero_add]

end Space

end TopologyByExample.CellLike
