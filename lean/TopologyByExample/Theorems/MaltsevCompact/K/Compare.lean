/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Bridge

/-!
# Comparing equivariant clutching displays

Use the inverse of one disk chart followed by the corresponding chart
of a second bundle. The ambient linear families agree on the rim once
precomposed with the projector of the source, hence paste continuously.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped OnePoint

variable {G : Type} [Group G] {X : Base G} {χ : G →* Circle}
  {E F : Bundle X} {P Q : Bundle (X.prod (sphere χ))}

theorem charts_induction {p : X × OnePoint ℂ → Prop}
    (h : ∀ x z, p (x, inside z)) (k : ∀ x z, p (x, outside z)) (q : X × OnePoint ℂ) : p q := by
  rcases q with ⟨x, w⟩
  rcases charts_cover w with ⟨z, rfl⟩ | ⟨z, rfl⟩
  · apply h
  · apply k

private theorem paste_arrows
    (f : (P.pull ((innerChart χ).along X)).Arrow (Q.pull ((innerChart χ).along X)))
    (g : (P.pull ((outerChart χ).along X)).Arrow (Q.pull ((outerChart χ).along X)))
    (he : ∀ x z v, P.p (x, inside (rim z)) v = v → f.a (x, rim z) v = g.a (x, rim z) v) :
    ∃ a : P.Arrow Q,
      (∀ x z v, P.p (x, inside z) v = v → a.a (x, inside z) v = f.a (x, z) v) ∧
      (∀ x z v, P.p (x, outside z) v = v → a.a (x, outside z) v = g.a (x, z) v) := by
  let l := (innerChart χ).along X
  let r := (outerChart χ).along X
  let L := fun q : X × Disk ↦ (f.a q).comp (P.p (l q))
  let R := fun q : X × Disk ↦ (g.a q).comp (P.p (r q))
  have hl : Continuous L := f.cont.clm_comp (P.cont.comp l.cont)
  have hr : Continuous R := g.cont.clm_comp (P.cont.comp r.cont)
  have eq (x z) : L (x, rim z) = R (x, rim z) := by
    ext v
    change f.a _ (P.p (x, inside (rim z)) v) = g.a _ (P.p (x, outside (rim z)) v)
    rw [← agree_rim]
    exact he _ _ _ (P.idem _ _)
  obtain ⟨A, hA, ea, eb⟩ := paste hl hr eq
  have el (x z v) (hv : P.p (x, inside z) v = v) : A (x, inside z) v = f.a (x, z) v :=
    (DFunLike.congr_fun (ea x z) v).trans (congrArg (f.a _) hv)
  have er (x z v) (hv : P.p (x, outside z) v = v) : A (x, outside z) v = g.a (x, z) v :=
    (DFunLike.congr_fun (eb x z) v).trans (congrArg (g.a _) hv)
  refine ⟨⟨A, hA, ?_, ?_⟩, el, er⟩
  · apply charts_induction
    · intro x z v hv
      rw [el _ _ _ hv]
      exact f.maps (x,z) v hv
    · intro x z v hv
      rw [er _ _ _ hv]
      exact g.maps (x,z) v hv
  · intro a
    apply charts_induction
    · intro x z v hv
      have e : (X.prod (sphere χ)).act a (x, inside z) =
          (X.act a x, inside ((disk χ).act a z)) := rfl
      have h : P.p ((X.prod (sphere χ)).act a (x, inside z)) (P.V.act a v) = P.V.act a v :=
        (P.equiv _ _ _).trans (congrArg (P.V.act a) hv)
      rw [e] at h ⊢
      rw [el _ _ _ h, el _ _ _ hv]
      exact f.equiv a (x,z) v hv
    · intro x z v hv
      have e : (X.prod (sphere χ)).act a (x, outside z) =
          (X.act a x, outside ((disk χ).act a z)) :=
        Prod.ext rfl ((outerChart χ).equiv a z).symm
      have h : P.p ((X.prod (sphere χ)).act a (x, outside z)) (P.V.act a v) = P.V.act a v :=
        (P.equiv _ _ _).trans (congrArg (P.V.act a) hv)
      rw [e] at h ⊢
      rw [er _ _ _ h, er _ _ _ hv]
      exact g.equiv a (x,z) v hv

namespace Display

variable {a b : Clutch χ E F} (d : Display a P) (e : Display b Q)
include d e

private theorem compare_arrow
    (h : ∀ x z v, E.p x v = v → a.f.a (x, z) v = b.f.a (x, z) v) :
    ∃ f : P.Arrow Q,
      (∀ x z v, P.p (x, inside z) v = v →
        f.a (x, inside z) v = e.lo.f.a (x, z) (d.lo.r.a (x, z) v)) ∧
      (∀ x z v, P.p (x, outside z) v = v →
        f.a (x, outside z) v = e.hi.f.a (x, z) (d.hi.r.a (x, z) v)) := by
  refine paste_arrows (P := P) (Q := Q) (e.lo.f.comp d.lo.r) (e.hi.f.comp d.hi.r) ?_
  intro x z v hv
  let w := d.lo.r.a (x, rim z) v
  have hw : E.p x w = w := d.lo.r.maps (x, rim z) v hv
  have h₀ : d.lo.f.a (x, rim z) w = v := d.lo.right (x, rim z) v hv
  have h₁ : d.hi.f.a (x, rim z) (a.f.a (x, z) w) = v := (d.seam x z w hw).symm.trans h₀
  have h₂ : a.f.a (x, z) w = d.hi.r.a (x, rim z) v :=
    (d.hi.left (x, rim z) _ (a.f.maps (x,z) w hw)).symm.trans (congrArg (d.hi.r.a (x,rim z)) h₁)
  exact (e.seam x z _ hw).trans (congrArg (e.hi.f.a (x,rim z)) ((h x z w hw).symm.trans h₂))

/-- Identical clutch maps on the actual fibres give isomorphic bundles. -/
theorem compare (h : ∀ x z v, E.p x v = v → a.f.a (x, z) v = b.f.a (x, z) v) :
    P.Iso Q := by
  obtain ⟨f, fl, fr⟩ := d.compare_arrow e h
  obtain ⟨g, gl, gr⟩ := e.compare_arrow d (fun x z v hv ↦ (h x z v hv).symm)
  refine ⟨f, g, ?_, ?_⟩
  · apply charts_induction
    · intro x z v hv
      rw [gl _ _ _ (f.maps _ _ hv), fl _ _ _ hv, e.lo.left _ _ (d.lo.r.maps _ _ hv)]
      exact d.lo.right _ _ hv
    · intro x z v hv
      rw [gr _ _ _ (f.maps _ _ hv), fr _ _ _ hv, e.hi.left _ _ (d.hi.r.maps _ _ hv)]
      exact d.hi.right _ _ hv
  · apply charts_induction
    · intro x z v hv
      rw [fl _ _ _ (g.maps _ _ hv), gl _ _ _ hv, d.lo.left _ _ (e.lo.r.maps _ _ hv)]
      exact e.lo.right _ _ hv
    · intro x z v hv
      rw [fr _ _ _ (g.maps _ _ hv), gr _ _ _ hv, d.hi.left _ _ (e.hi.r.maps _ _ hv)]
      exact e.hi.right _ _ hv

end Display

end TopologyByExample.MaltsevCompact.K
