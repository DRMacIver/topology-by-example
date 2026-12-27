/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.MooreBasis
public import TopologyByExample.Theorems.MaltsevCompact.K.MooreTransfer

/-!
# Symmetrizing the transfer projector

Conjugate the block projector in cylinder coordinates. Since all
slots carry the same operator at the ends, conjugation respects the
quotient. At the last time it identifies every pair of points on
a common cyclic orbit, at all radii.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped unitInterval

namespace Moore

variable {G : Type} [Group G] {X : Base G} {V : Rep G}

open ContinuousLinearMap

variable (E : Bundle (X.prod (base G)))

/-- Symmetrize the seven slots by a continuous change of basis. -/
def symmetrize (t : I) (x : X) (r : I) (z : Circle) : (J → E.V) →L[ℂ] (J → E.V) :=
  (basis E.V t z).toContinuousLinearMap.comp
    (((transfer E).p (x,point r z)).comp (basis E.V t z).symm.toContinuousLinearMap)

theorem symmetrize_apply (t : I) (x : X) (r : I) (z : Circle) (v : J → E.V) :
    symmetrize E t x r z v =
      basis E.V t z ((transfer E).p (x,point r z) ((basis E.V t z).symm v)) := rfl

theorem symmetrize_basis (t : I) (x : X) (r : I) (z : Circle) (v : D → E.V) :
    symmetrize E t x r z (basis E.V t z v) =
      basis E.V t z ((transfer E).p (x,point r z) v) := by
  rw [symmetrize_apply,ContinuousLinearEquiv.symm_apply_apply]

theorem symmetrize_zero (t : I) (x : X) (z : Circle) (v : J → E.V) :
    symmetrize E t x 0 z v = E.p (x,bottom) ∘ v := by
  rw [symmetrize_apply,transfer_zero,basis_map,ContinuousLinearEquiv.apply_symm_apply]

theorem symmetrize_top (t : I) (x : X) (z : Circle) (v : J → E.V) :
    symmetrize E t x 1 z v = E.p (x,point 1 z) ∘ v := by
  rw [symmetrize_apply,transfer_top,basis_map,ContinuousLinearEquiv.apply_symm_apply]

theorem symmetrize_eq (x : X) (r : I) (d : D) (z : Circle) :
    symmetrize E 1 x r (phase d * z) = symmetrize E 1 x r z := by
  refine ContinuousLinearMap.ext fun v ↦ ?_
  obtain ⟨w,rfl⟩ := (basis E.V 1 z).surjective v
  rw [symmetrize_basis,← basis_shift z d w,symmetrize_basis,transfer_shift,basis_shift]

/-- The full family of conjugate block projectors in cylinder coordinates. -/
def turning :
    Projector (X.cylinder.prod (Base.trivial G (I × Circle))) (E.V.copies J) where
  p p := symmetrize E p.1.1 p.1.2 p.2.1 p.2.2
  cont := by
    have h : Continuous fun p : (I × X) × I × Circle ↦ (p.1.1,p.2.2) :=
      continuous_fst.fst.prodMk continuous_snd.snd
    have h' : Continuous fun p : (I × X) × I × Circle ↦ (p.1.2,point p.2.1 p.2.2) :=
      continuous_fst.snd.prodMk (continuous_point.comp continuous_snd)
    have ht : Continuous fun p : (I × X) × I × Circle ↦
        ((transfer E).p (p.1.2,point p.2.1 p.2.2) : (D → E.V) →L[ℂ] (D → E.V)) :=
      (transfer E).cont.comp h'
    have ha := ((continuous_basis E.V).comp h).clm_comp
      (ht.clm_comp ((continuous_basis_inv E.V).comp h))
    exact ha
  idem p v := by
    obtain ⟨⟨t,x⟩,r,z⟩ := p
    change symmetrize E t x r z (symmetrize E t x r z v) = symmetrize E t x r z v
    rw [symmetrize_apply E t x r z v, symmetrize_basis, (transfer E).idem]
  equiv g p v := by
    obtain ⟨⟨t,x⟩,r,z⟩ := p
    change symmetrize E t (X.act g x) r z (E.V.act g ∘ v) =
      E.V.act g ∘ symmetrize E t x r z v
    rw [symmetrize_apply,symmetrize_apply,basis_map_inv]
    have h (w : D → E.V) :
        (transfer E).p (X.act g x,point r z) (E.V.act g ∘ w) =
          E.V.act g ∘ (transfer E).p (x,point r z) w :=
      (transfer E).equiv g (x,point r z) w
    rw [h,basis_map]

theorem descend_turning : ∃ Q : Projector (X.cylinder.prod (base G)) (E.V.copies J),
    ∀ t x r z, Q.p ((t, x), point r z) = symmetrize E t x r z := by
  have h₀ (p : I × X) (z w) :
      (turning E).p (p, 0, z) = (turning E).p (p, 0, w) :=
    ContinuousLinearMap.ext fun v ↦ (symmetrize_zero E p.1 p.2 z v).trans
      (symmetrize_zero E p.1 p.2 w v).symm
  have h₁ (p : I × X) (d z) :
      (turning E).p (p, 1, phase d * z) = (turning E).p (p, 1, z) := by
    refine ContinuousLinearMap.ext fun v ↦ ?_
    refine (symmetrize_top E p.1 p.2 (phase d * z) v).trans
      (Eq.trans ?_ (symmetrize_top E p.1 p.2 z v).symm)
    rw [top]
  obtain ⟨Q,hQ⟩ := descend (turning E) h₀ h₁
  exact ⟨Q,fun t x r z ↦ hQ (t,x) r z⟩

end Moore

end TopologyByExample.MaltsevCompact.K
