/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Polynomial
public import TopologyByExample.Theorems.MaltsevCompact.K.Pencil

/-!
# The pencil of a degree-one matrix polynomial

Two single-coordinate evaluations recover both coefficients. The action
on the second input includes the character. Agreement with an isomorphism
on the circle yields a regular pencil of equal-rank bundles.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X : Base G} {E F : Bundle X} {χ : G →* Circle}

namespace Poly

variable (T : Poly χ E F)

/-- A single-coordinate input. -/
def slot {V : Type} [NormedAddCommGroup V] [NormedSpace ℂ V] (i : ℕ) :
    V →ₗ[ℂ] (ℕ → V) where
  toFun v j := if j = i then v else 0
  map_add' v w := funext fun j ↦ by by_cases h : j = i <;> simp [h]
  map_smul' c v := funext fun j ↦ by by_cases h : j = i <;> simp [h]

theorem slot_apply (i : ℕ) (v : E.V) (j : ℕ) : slot i v j = if j = i then v else 0 := rfl

/-- The i-th coefficient matrix. -/
def coeff (i : ℕ) (x : X) : E.V →L[ℂ] F.V :=
  ((T.a x).comp (slot i)).toContinuousLinearMap

theorem coeff_cont (i : ℕ) : Continuous (T.coeff i) :=
  continuous_clm_apply.mpr fun _ ↦ T.cont.comp (continuous_id.prodMk continuous_const)

theorem coeff_maps (i : ℕ) (x : X) (v : E.V) (hv : E.p x v = v) :
    F.p x (T.coeff i x v) = T.coeff i x v :=
  T.maps x _ fun j ↦ by by_cases h : j = i <;> simp [slot_apply, h, hv]

theorem coeff_equiv (i : ℕ) (g : G) (x : X) (v : E.V) (hv : E.p x v = v) :
    T.coeff i (X.act g x) ((χ g : ℂ) ^ i • E.V.act g v) = F.V.act g (T.coeff i x v) := by
  have h (j : ℕ) : E.p x (slot i v j) = slot i v j := by
    by_cases e : j = i <;> simp [slot_apply, e, hv]
  refine Eq.trans (congrArg (T.a _) ?_) (T.equiv g x _ h)
  funext j
  by_cases e : j = i <;> simp [slot_apply, e]

theorem two_terms (h : T.Degree 1) (x : X) (u : ℕ → E.V) :
    T.a x u = T.coeff 0 x (u 0) + T.coeff 1 x (u 1) := by
  refine (h x u (slot 0 (u 0) + slot 1 (u 1)) ?_).trans (map_add _ _ _)
  intro i hi
  interval_cases i <;> simp [slot_apply]

theorem two_eval (h : T.Degree 1) (x : X) (z : ℂ) (v : E.V) :
    T.eval x z v = T.coeff 0 x v + z • T.coeff 1 x v := by
  rw [eval_apply, T.two_terms h, geom_apply, geom_apply, pow_zero, one_smul, pow_one, map_smul]

/-- Read a degree-one family as a pencil. -/
def pencil (h : T.Degree 1) {a : Clutch χ E F} (ha : T.Matches a) : Pencil χ E F where
  A := ⟨T.coeff 0, T.coeff_cont _, T.coeff_maps _, fun g x v hv ↦
    by simpa using T.coeff_equiv 0 g x v hv⟩
  B := ⟨T.coeff 1, T.coeff_cont _, T.coeff_maps _, fun g x v hv ↦ by
    have q := T.coeff_equiv 1 g x v hv
    rw [pow_one] at q
    exact q⟩
  rank x := a.rank (x, 1)
  regular := by
    intro x z hz v hv e
    let w : Circle := ⟨z, by simpa [Submonoid.unitSphere, Metric.mem_sphere] using hz⟩
    apply a.mono (x, w) v hv
    rw [ha x w v hv, T.two_eval h]
    exact e

end Poly

end TopologyByExample.MaltsevCompact.K
