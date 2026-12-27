/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Block
public import TopologyByExample.Theorems.MaltsevCompact.K.ConvolutionEval

/-!
# Prescribing endpoint polynomials on a cylinder

Subtract the linear interpolation of the two endpoint errors. This
keeps equivariance and the degree bound and gives exact equality of
operators on sequences at both endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped unitInterval

variable {G : Type} [Group G] {X : Base G} {E F : Bundle X} {χ : G →* Circle}

namespace Poly

variable (T : Poly χ E.cyl F.cyl) (A B : Poly χ E F)

/-- Correct the two endpoint values of a polynomial over the cylinder. -/
def correct : Poly χ E.cyl F.cyl where
  a p := T.a p + (1 - ((p.1 : ℝ) : ℂ)) • (A.a p.2 - T.a (0,p.2)) +
    ((p.1 : ℝ) : ℂ) • (B.a p.2 - T.a (1,p.2))
  cont := by
    have ht : Continuous (fun p : X.cylinder × (ℕ → E.V) ↦ ((p.1.1 : ℝ) : ℂ)) :=
      Complex.continuous_ofReal.comp continuous_fst.fst.subtypeVal
    have hx : Continuous (fun p : X.cylinder × (ℕ → E.V) ↦ (p.1.2, p.2)) :=
      continuous_fst.snd.prodMk continuous_snd
    have hi (t : I) : Continuous (fun p : X.cylinder × (ℕ → E.V) ↦ ((t,p.1.2),p.2)) :=
      (continuous_const.prodMk continuous_fst.snd).prodMk continuous_snd
    exact (T.cont.add ((continuous_const.sub ht).smul
      ((A.cont.comp hx).sub (T.cont.comp (hi 0))))).add
      (ht.smul ((B.cont.comp hx).sub (T.cont.comp (hi 1))))
  maps := by
    rintro ⟨t,x⟩ u h
    have he (s : I) : F.p x (T.a (s,x) u) = T.a (s,x) u := T.maps (s,x) u h
    change F.p x _ = _
    simp only [LinearMap.add_apply, LinearMap.smul_apply, LinearMap.sub_apply,
      map_add, map_smul, map_sub, he, A.maps x u h, B.maps x u h]
  equiv := by
    rintro g ⟨t,x⟩ u h
    let v := fun i ↦ (χ g : ℂ)^i • E.V.act g (u i)
    have he (s : I) : T.a (s,X.act g x) v = F.V.act g (T.a (s,x) u) := T.equiv g (s,x) u h
    change (T.a (t, X.act g x) + (1 - ((t : ℝ) : ℂ)) • (A.a (X.act g x) -
      T.a (0,X.act g x)) + ((t : ℝ) : ℂ) • (B.a (X.act g x) - T.a (1,X.act g x))) v =
      F.V.act g _
    have ha : A.a (X.act g x) v = F.V.act g (A.a x u) := A.equiv g x u h
    have hb : B.a (X.act g x) v = F.V.act g (B.a x u) := B.equiv g x u h
    simp only [LinearMap.add_apply, LinearMap.smul_apply, LinearMap.sub_apply,
      map_add, map_smul, map_sub, he, ha, hb]

theorem correct_apply (t : I) (x : X) (u : ℕ → E.V) :
    (T.correct A B).a (t,x) u = T.a (t,x) u + (1 - ((t : ℝ) : ℂ)) •
      (A.a x u - T.a (0,x) u) + ((t : ℝ) : ℂ) • (B.a x u - T.a (1,x) u) := rfl

@[ext] theorem ext {P Q : Poly χ E F} (e : ∀ x u, P.a x u = Q.a x u) : P = Q := by
  have h : P.a = Q.a := funext fun x ↦ LinearMap.ext (e x)
  cases P
  cases Q
  exact mk.injEq .. |>.mpr h

theorem correct_zero : (T.correct A B).pull (X.atTime 0) = A := by
  apply ext
  intro x u
  change (T.correct A B).a (0,x) u = A.a x u
  rw [correct_apply, show ((0 : I) : ℝ) = 0 from rfl]
  simp

theorem correct_one : (T.correct A B).pull (X.atTime 1) = B := by
  apply ext
  intro x u
  change (T.correct A B).a (1,x) u = B.a x u
  rw [correct_apply, show ((1 : I) : ℝ) = 1 from rfl]
  simp

theorem correct_degree {d : ℕ} (ht : T.Degree d) (ha : A.Degree d) (hb : B.Degree d) :
    (T.correct A B).Degree d := by
  rintro ⟨t,x⟩ u v e
  rw [correct_apply, correct_apply, ht _ u v e, ht _ u v e, ht _ u v e, ha _ u v e, hb _ u v e]

theorem correct_eval (t : I) (x : X) (z : ℂ) :
    (T.correct A B).eval (t,x) z = T.eval (t,x) z +
      (1 - ((t : ℝ) : ℂ)) • (A.eval x z - T.eval (0,x) z) +
      ((t : ℝ) : ℂ) • (B.eval x z - T.eval (1,x) z) := by
  ext
  rfl

end Poly

end TopologyByExample.MaltsevCompact.K
