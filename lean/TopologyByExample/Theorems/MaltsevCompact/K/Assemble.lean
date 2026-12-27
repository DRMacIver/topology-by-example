/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Compare
public import TopologyByExample.Theorems.MaltsevCompact.K.Chart

/-!
# Assembling disk charts of equivariant bundles

The two local projectors give a global bundle when they agree on the
rim. A family of maps on the equator has an ambient extension, obtained
in polar coordinates by multiplying by the radius.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped OnePoint unitInterval

variable {G : Type} [Group G] {X : Base G} {χ : G →* Circle}
  {E F : Bundle X} {V : Rep G}

/-- Extend a rim map to the ambient spaces, without requiring its
extension to be invertible. -/
theorem extend_rim (a : RimMap χ E F) :
    ∃ A : (Bundle.full (X.prod (disk χ)) E.V).Arrow (.full _ F.V),
      ∀ x z v, A.a (x, rim z) v = a.a (x, z) (E.p x v) := by
  let f := fun p : X × I × Circle ↦ ((p.2.1 : ℝ) : ℂ) • (a.a (p.1, p.2.2)).comp (E.p p.1)
  have hc : Continuous f := (Complex.continuous_ofReal.comp continuous_snd.fst.subtypeVal).smul
    ((a.cont.comp (continuous_fst.prodMk continuous_snd.snd)).clm_comp
      (E.cont.comp continuous_fst))
  obtain ⟨A, ha, e⟩ := polar_paste hc (fun x z w ↦ by simp [f])
  have he (x t z v) : A (x, polar t z) v = ((t : ℝ) : ℂ) • a.a (x, z) (E.p x v) :=
    DFunLike.congr_fun (e x t z) v
  refine ⟨⟨A, ha, fun _ _ _ ↦ rfl, ?_⟩, fun x z v ↦ ?_⟩
  · rintro g ⟨x, w⟩ v -
    obtain ⟨t, z, rfl⟩ := polar_surj w
    change A (X.act g x, rim (χ g) * polar t z) (E.V.act g v) = F.V.act g (A (x, polar t z) v)
    rw [← polar_rotate, he, he, map_smul, E.equiv]
    exact congrArg (((t : ℝ) : ℂ) • ·) (a.equiv g (x, z) _ (E.idem x v))
  · simpa [polar_one] using he x 1 z v

private theorem paste_projectors
    (L : Chart (E.over (disk χ)) V) (R : Chart (F.over (disk χ)) V)
    (h : ∀ x z, L.bundle.p (x, rim z) = R.bundle.p (x, rim z)) :
    ∃ p : X × OnePoint ℂ → V →L[ℂ] V, Continuous p ∧
      (∀ y v, p y (p y v) = p y v) ∧
      (∀ g y v, p ((X.prod (sphere χ)).act g y) (V.act g v) = V.act g (p y v)) ∧
      (∀ x z, p (x, inside z) = L.bundle.p (x, z)) ∧
      (∀ x z, p (x, outside z) = R.bundle.p (x, z)) := by
  obtain ⟨p, hp, hl, hr⟩ := paste L.bundle.cont R.bundle.cont h
  refine ⟨p, hp, ?_, ?_, hl, hr⟩
  · apply charts_induction
    · intro x z v
      rw [hl]
      exact L.bundle.idem _ _
    · intro x z v
      rw [hr]
      exact R.bundle.idem _ _
  · intro g
    apply charts_induction
    · intro x z v
      change p (X.act g x, (sphere χ).act g (inside z)) _ = _
      have e : (sphere χ).act g (inside z) = inside ((disk χ).act g z) := rfl
      rw [e, hl, hl]
      exact L.bundle.equiv g (x, z) v
    · intro x z v
      change p (X.act g x, (sphere χ).act g (outside z)) _ = _
      have e : (sphere χ).act g (outside z) = outside ((disk χ).act g z) :=
        ((outerChart χ).equiv _ _).symm
      rw [e, hr, hr]
      exact R.bundle.equiv g (x, z) v

/-- Matching graph projectors give a display of a single global image bundle. -/
theorem assemble (a : Clutch χ E F)
    (L : Chart (E.over (disk χ)) V) (R : Chart (F.over (disk χ)) V)
    (h : ∀ x z, L.bundle.p (x, rim z) = R.bundle.p (x, rim z))
    (hs : ∀ x z v, E.p x v = v →
      L.i.a (x, rim z) v = R.i.a (x, rim z) (a.f.a (x, z) v)) :
    ∃ P, Nonempty (Display a P) := by
  obtain ⟨p, hp, hi, he, hl, hr⟩ := paste_projectors L R h
  let P : Bundle (X.prod (sphere χ)) := ⟨V, p, hp, hi, he⟩
  let make {H : Bundle X} (C : Chart (H.over (disk χ)) V)
      (j : Base.Map (disk χ) (sphere χ))
      (hj : ∀ x z, p (x, j z) = C.bundle.p (x, z)) :
      Bridge (H.over (disk χ)) (P.pull (j.along X)) :=
    ⟨⟨C.i.a, C.i.cont, fun ⟨x,z⟩ v hv ↦
        (DFunLike.congr_fun (hj x z) (C.i.a _ v)).trans (C.bridge.f.maps (x, z) v hv),
        fun g y v hv ↦ C.i.equiv g y v hv⟩,
      ⟨C.r.a, C.r.cont, fun y v _ ↦ C.r.maps y v rfl, fun g y v _ ↦ C.r.equiv g y v rfl⟩,
      C.left, fun ⟨x,z⟩ v hv ↦ (DFunLike.congr_fun (hj x z).symm v).trans hv⟩
  exact ⟨P, ⟨⟨make L (innerChart χ) hl, make R (outerChart χ) hr, hs⟩⟩⟩

end TopologyByExample.MaltsevCompact.K
