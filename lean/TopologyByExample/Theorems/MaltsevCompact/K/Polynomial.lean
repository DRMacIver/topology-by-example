/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Fibre

/-!
# Polynomial matrices as maps on sequences

A bounded-degree polynomial with coefficients Aᵢ is encoded by the
linear operation sending u to the sum of Aᵢuᵢ. This puts evaluation,
forward recurrence and changes of degree in a common notation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X : Base G} {E F : Bundle X} {χ : G →* Circle}

/-- A continuous linear operation on sequences, with the i-th input
transforming by the i-th power of the circle character. -/
structure Poly (χ : G →* Circle) (E F : Bundle X) where
  /-- Apply the coefficient matrix to the input sequence. -/
  a : X → (ℕ → E.V) →ₗ[ℂ] F.V
  cont : Continuous fun p : X × (ℕ → E.V) ↦ a p.1 p.2
  maps : ∀ x u, (∀ i, E.p x (u i) = u i) → F.p x (a x u) = a x u
  equiv : ∀ g x u, (∀ i, E.p x (u i) = u i) →
    a (X.act g x) (fun i ↦ (χ g : ℂ)^i • E.V.act g (u i)) = F.V.act g (a x u)

namespace Poly

variable (T : Poly χ E F)

/-- Degree at most d. -/
def Degree (d : ℕ) : Prop :=
  ∀ x u v, (∀ i, i ≤ d → u i = v i) → T.a x u = T.a x v

theorem Degree.mono {T : Poly χ E F} {d e : ℕ} (h : T.Degree d) (he : d ≤ e) :
    T.Degree e := fun x u v hv ↦ h x u v fun i hi ↦ hv i (hi.trans he)

/-- Geometric input sequence. -/
def geom {V : Type} [NormedAddCommGroup V] [NormedSpace ℂ V] (z : ℂ) :
    V →ₗ[ℂ] (ℕ → V) where
  toFun v i := z ^ i • v
  map_add' _ _ := funext fun _ ↦ smul_add _ _ _
  map_smul' _ _ := funext fun _ ↦ smul_comm _ _ _

theorem geom_apply (z : ℂ) (v : E.V) (i : ℕ) : geom z v i = z ^ i • v := rfl

/-- Evaluate a polynomial at z. -/
def eval (x : X) (z : ℂ) : E.V →L[ℂ] F.V :=
  ((T.a x).comp (geom z)).toContinuousLinearMap

theorem eval_apply (x : X) (z : ℂ) (v : E.V) : T.eval x z v = T.a x (geom z v) := rfl

theorem eval_cont : Continuous (fun p : X × ℂ ↦ T.eval p.1 p.2) :=
  continuous_clm_apply.mpr fun _ ↦ T.cont.comp (continuous_fst.prodMk
    (continuous_pi fun i ↦ (continuous_snd.pow i).smul continuous_const))

theorem eval_maps (x : X) (z : ℂ) (v : E.V) (hv : E.p x v = v) :
    F.p x (T.eval x z v) = T.eval x z v :=
  T.maps x _ fun i ↦ by rw [geom_apply, map_smul, hv]

theorem eval_equiv (g : G) (x : X) (z : ℂ) (v : E.V) (hv : E.p x v = v) :
    T.eval (X.act g x) ((χ g : ℂ) * z) (E.V.act g v) = F.V.act g (T.eval x z v) := by
  change T.a _ (geom _ _) = F.V.act g (T.a _ _)
  rw [← T.equiv g x _ (fun i ↦ by rw [geom_apply, map_smul, hv])]
  exact congrArg (T.a _) (funext fun i ↦ by
    rw [geom_apply, mul_pow, mul_smul, geom_apply, map_smul])

/-- Restriction of a polynomial to the unit circle. -/
def rim : RimMap χ E F where
  a p := T.eval p.1 p.2
  cont := T.eval_cont.comp (continuous_fst.prodMk continuous_snd.subtypeVal)
  maps p := T.eval_maps p.1 p.2
  equiv g p := T.eval_equiv g p.1 p.2

/-- The polynomial agrees with the given clutching function on the fibres. -/
def Matches (a : Clutch χ E F) : Prop :=
  ∀ x z v, E.p x v = v → a.f.a (x, z) v = T.eval x z v

/-- Forward solutions to a polynomial matrix recurrence. -/
structure Solution (x : X) (u : ℕ → E.V) : Prop where
  fixed : ∀ i, E.p x (u i) = u i
  bounded : ∃ R : ℝ, ∀ i, ‖u i‖ ≤ R
  equation : ∀ n : ℕ, T.a x (fun i ↦ u (n + i)) = 0

/-- A vector bundle parametrizing the bounded forward solutions exactly. -/
structure Param (P : Bundle X) where
  /-- The i-th entry of the solution. -/
  value : ∀ i : ℕ, P.Arrow (E.twist (χ ^ i))
  valid : ∀ x v, P.p x v = v → T.Solution x (fun i ↦ (value i).a x v)
  onto : ∀ x u, T.Solution x u → ∃ v, P.p x v = v ∧ ∀ i, (value i).a x v = u i
  inject : ∀ x v, P.p x v = v → (∀ i, (value i).a x v = 0) → v = 0

/-- Precomposition of a matrix family on sequences. -/
abbrev pull {Y : Base G} (f : Base.Map Y X) (T : Poly χ E F) :
    Poly χ (E.pull f) (F.pull f) where
  a y := T.a (f y)
  cont := T.cont.comp ((f.cont.comp continuous_fst).prodMk continuous_snd)
  maps y := T.maps (f y)
  equiv g y u h := by
    change T.a (f (Y.act g y)) _ = F.V.act g (T.a (f y) u)
    rw [f.equiv]
    exact T.equiv _ _ _ h

/-- The parametrization commutes with pullback. -/
def Param.pull {T : Poly χ E F} {P : Bundle X} (s : T.Param P) {Y : Base G} (f : Base.Map Y X) :
    (T.pull f).Param (P.pull f) where
  value i := (s.value i).pull f
  valid y v h := by
    have e := s.valid (f y) v h
    exact ⟨e.fixed, e.bounded, e.equation⟩
  onto y u h := s.onto _ _ ⟨h.fixed, h.bounded, h.equation⟩
  inject y := s.inject (f y)

end Poly

end TopologyByExample.MaltsevCompact.K
