/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Moore
public import TopologyByExample.Theorems.MaltsevCompact.K.Projectors
public import TopologyByExample.Theorems.MaltsevCompact.K.Homotopy

/-!
# Descending bundles to the Moore space

A projection family on the cylinder that agrees on the fibres of
the quotient descends to a bundle, also in the presence of compact
parameters. Full rotation invariance then permits radial contraction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped unitInterval

namespace Moore

variable {G : Type} [Group G] {X : Base G} {V : Rep G}

/-- Evaluate a family on the common point at radius zero. -/
def start (X : Base G) := Base.sectionAt (Y := base G) X (y := bottom) (fun _ ↦ rfl)

/-- The quotient map with parameter. -/
def quotient (X : Base G) : Base.Map (X.prod (Base.trivial G (I × Circle))) (X.prod (base G)) :=
  ⟨fun p ↦ (p.1, point p.2.1 p.2.2), continuous_fst.prodMk (continuous_point.comp continuous_snd),
    fun _ _ ↦ rfl⟩

theorem descend (P : Projector (X.prod (Base.trivial G (I × Circle))) V)
    (h₀ : ∀ x z w, P.p (x, 0, z) = P.p (x, 0, w))
    (h₁ : ∀ x d z, P.p (x, 1, phase d * z) = P.p (x, 1, z)) :
    ∃ Q : Projector (X.prod (base G)) V, ∀ x r z, Q.p (x, point r z) = P.p (x,r,z) := by
  obtain ⟨q,hq,e⟩ := paste (A := X) P.cont h₀ h₁
  have hidem (p : X × M) (v : V) : q p (q p v) = q p v := by
    obtain ⟨x,y⟩ := p
    obtain ⟨r,z,rfl⟩ := cases y
    rw [e]
    exact P.idem _ _
  have hequiv (g : G) (p : X × M) (v : V) :
      q (X.act g p.1,p.2) (V.act g v) = V.act g (q p v) := by
    obtain ⟨x,y⟩ := p
    obtain ⟨r,z,rfl⟩ := cases y
    change q (X.act g x,point r z) _ = V.act g (q (x,point r z) v)
    rw [e,e]
    exact P.equiv g (x,r,z) v
  exact ⟨⟨q,hq,hidem,hequiv⟩,e⟩

theorem congr {P Q : Projector (X.prod (base G)) V}
    (h : ∀ x r z, P.p (x, point r z) = Q.p (x, point r z)) :
    k P.bundle = k Q.bundle := by
  refine Projector.congr ?_
  rintro ⟨x,y⟩ v
  obtain ⟨r,z,rfl⟩ := cases y
  rw [h]

theorem homotopy (P : Projector (X.cylinder.prod (Base.trivial G (I × Circle))) V)
    (h₀ : ∀ p z w, P.p (p, 0, z) = P.p (p, 0, w))
    (h₁ : ∀ p d z, P.p (p, 1, phase d * z) = P.p (p, 1, z))
    {Q R : Projector (X.prod (base G)) V}
    (e₀ : ∀ x r z, P.p ((0, x), r, z) = Q.p (x, point r z))
    (e₁ : ∀ x r z, P.p ((1, x), r, z) = R.p (x, point r z)) :
    k Q.bundle = k R.bundle := by
  obtain ⟨S,hS⟩ := descend P h₀ h₁
  let f := fun t ↦ (X.atTime t).across (base G)
  have hf : Continuous fun p : I × (X.prod (base G)) ↦ f p.1 p.2 :=
    (continuous_fst.prodMk continuous_snd.fst).prodMk continuous_snd.snd
  refine Eq.trans (congr (Q := Projector.ofBundle (S.bundle.pull (f 0))) ?_)
    ((S.bundle.family_iso f hf 0 1).eq.trans
      (congr (P := Projector.ofBundle (S.bundle.pull (f 1))) ?_))
  · exact fun x r z ↦ ((hS (0,x) r z).trans (e₀ x r z)).symm
  · exact fun x r z ↦ (hS (1,x) r z).trans (e₁ x r z)

theorem radial (P : Projector (X.prod (base G)) V)
    (h : ∀ x r d z, P.p (x, point r (phase d * z)) = P.p (x, point r z)) :
    pull (X.fst (base G)) (pull (start X) (k P.bundle)) = k P.bundle := by
  rw [pull_k,pull_k]
  let f : Base.Map (X.cylinder.prod (Base.trivial G (I × Circle))) (X.prod (base G)) :=
    ⟨fun p ↦ (p.1.2, point (p.1.1 * p.2.1) p.2.2),
      continuous_fst.snd.prodMk (continuous_point.comp
        ((continuous_fst.fst.mul continuous_snd.fst).prodMk continuous_snd.snd)), fun _ _ ↦ rfl⟩
  refine homotopy (Projector.ofBundle (P.bundle.pull f)) ?_ ?_
    (Q := Projector.ofBundle ((P.bundle.pull (start X)).pull (X.fst (base G)))) (R := P) ?_ ?_
  · intro p z w
    change P.p (p.2, point (p.1 * 0) z) = P.p (p.2, point (p.1 * 0) w)
    rw [mul_zero,zero z w]
  · exact fun p d z ↦ h p.2 (p.1 * 1) d z
  · intro x r z
    change P.p (x, point (0 * r) z) = P.p (x, point 0 1)
    rw [zero_mul,zero z 1]
  · intro x r z
    change P.p (x, point (1 * r) z) = P.p (x, point r z)
    rw [one_mul]

end Moore

end TopologyByExample.MaltsevCompact.K
