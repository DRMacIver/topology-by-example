/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Wip.FiniteT0FullWedgeRetract

/-!
# Homology of a wedge along an open point

If `W` is the union of open sets `A` and `B` meeting exactly in a point, the Mayer–Vietoris
sequence of the cover `{A, B}` shows that the inclusions induce an isomorphism
`H_n(A) × H_n(B) ≅ H_n(W)` in every positive degree `n`, with any coefficient ring. In degree one
this uses that the point includes injectively into `A` on `H_0`, since it is a retract of `A`.

## Main results

* `TopologyByExample.Wedge.IsOpenWedge.bijective_mayerVietorisOut`: the sum of the maps induced
  by the inclusions is bijective in positive degrees.
* `TopologyByExample.Wedge.IsOpenWedge.singularHomologyEquiv`: the resulting linear equivalence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology CategoryTheory

namespace TopologyByExample.Wedge.IsOpenWedge

universe u

variable {W : Type u} [TopologicalSpace W] {A B : Set W} {p : W}

/-- The two pieces of an open wedge meet in a single point. -/
theorem subsingleton_inter (h : IsOpenWedge A B p) : Subsingleton (A ∩ B : Set W) := by
  rw [h.inter_eq]
  infer_instance

/-- The intersection of the pieces has no positive-degree homology. -/
theorem subsingleton_singularHomology_inter (h : IsOpenWedge A B p) (R : Type) [CommRing R]
    {n : ℕ} (hn : 1 ≤ n) : Subsingleton (SingularHomology R (A ∩ B : Set W) n) := by
  have := h.subsingleton_inter
  exact totallyDisconnected_singularHomology_subsingleton R hn

/-- The wedge point includes injectively into the first piece on homology. -/
theorem injective_singularHomologyMap_inter (h : IsOpenWedge A B p) (R : Type) [CommRing R]
    (n : ℕ) : Function.Injective (singularHomologyMap R (mvInclUVToU A B) n) := by
  have := h.subsingleton_inter
  let r : C(A, (A ∩ B : Set W)) := ContinuousMap.const _ ⟨p, h.mem_inter⟩
  have hr : r.comp (mvInclUVToU A B) = ContinuousMap.id _ :=
    ContinuousMap.ext fun _ ↦ Subsingleton.elim _ _
  intro x y hxy
  have hx : singularHomologyMap R r n (singularHomologyMap R (mvInclUVToU A B) n x) = x := by
    rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp, hr, singularHomologyMap_id,
      ConcreteCategory.id_apply]
  have hy : singularHomologyMap R r n (singularHomologyMap R (mvInclUVToU A B) n y) = y := by
    rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp, hr, singularHomologyMap_id,
      ConcreteCategory.id_apply]
  rw [← hx, ← hy, hxy]

/-- In positive degrees the sum of the maps induced by the inclusions of the pieces is
bijective. -/
theorem bijective_mayerVietorisOut (h : IsOpenWedge A B p) (R : Type) [CommRing R] (n : ℕ) :
    Function.Bijective (mayerVietorisOut R A B (n + 1)) := by
  have hA := h.isOpen_left
  have hB := h.isOpen_right
  have hAB := h.union_eq
  constructor
  · rw [injective_iff_map_eq_zero]
    intro x hx
    obtain ⟨y, rfl⟩ := (mayerVietoris_exact_mid R hA hB hAB (n + 1) x).1 hx
    have := h.subsingleton_singularHomology_inter R (n := n + 1) (by omega)
    rw [Subsingleton.elim y 0, map_zero]
  · intro z
    refine (mayerVietoris_exact_right R hA hB hAB n z).1 ?_
    cases n with
    | zero =>
      apply h.injective_singularHomologyMap_inter R 0
      have h0 := (mayerVietoris_exact_left R hA hB hAB 0
        (mayerVietorisBoundary R hA hB hAB 0 z)).2 ⟨z, rfl⟩
      rw [mayerVietorisIn_apply, Prod.ext_iff] at h0
      exact h0.1.trans (map_zero _).symm
    | succ n =>
      have := h.subsingleton_singularHomology_inter R (n := n + 1) (by omega)
      exact Subsingleton.elim _ _

/-- The homology of an open wedge in a positive degree is the product of the homology of its
pieces. -/
def singularHomologyEquiv (h : IsOpenWedge A B p) (R : Type) [CommRing R] (n : ℕ) :
    (SingularHomology R A (n + 1) × SingularHomology R B (n + 1)) ≃ₗ[R]
      SingularHomology R W (n + 1) :=
  LinearEquiv.ofBijective _ (h.bijective_mayerVietorisOut R n)

end TopologyByExample.Wedge.IsOpenWedge
