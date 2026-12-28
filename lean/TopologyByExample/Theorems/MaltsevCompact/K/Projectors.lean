/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Conjugate

/-!
# Addition of disjoint equivariant projectors

For idempotents in a common ambient bundle, disjointness means that the
two composites vanish. The sum of finitely many pairwise disjoint
projectors has class the sum of their classes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y Z : Base G}

/-- A bundle with specified ambient space. -/
structure Projector (X : Base G) (V : Rep G) where
  /-- Projection onto the image. -/
  p : X → V →L[ℂ] V
  cont : Continuous p
  idem : ∀ x v, p x (p x v) = p x v
  equiv : ∀ g x v, p (X.act g x) (V.act g v) = V.act g (p x v)

namespace Projector

open ContinuousLinearMap

variable {V : Rep G}

/-- Regard the image as a bundle. -/
abbrev bundle (A : Projector X V) : Bundle X := ⟨V, A.p, A.cont, A.idem, A.equiv⟩

/-- A bundle as a projector. -/
def ofBundle (E : Bundle X) : Projector X E.V := ⟨E.p,E.cont,E.idem,E.equiv⟩

/-- The zero projector. -/
def zero (X : Base G) (V : Rep G) : Projector X V :=
  ⟨fun _ ↦ 0, continuous_const, fun _ _ ↦ rfl, fun _ _ _ ↦ (map_zero _).symm⟩

theorem congr {A B : Projector X V} (h : ∀ x v, A.p x v = B.p x v) :
    k A.bundle = k B.bundle := by
  have e : A.p = B.p := funext fun x ↦ ContinuousLinearMap.ext (h x)
  cases A with
  | mk a _ _ _ =>
    cases B with
    | mk b _ _ _ =>
      obtain rfl : a = b := e
      rfl

variable (A B : Projector X V)

/-- The projectors annihilate each other. -/
def Apart : Prop := ∀ x v, A.p x (B.p x v) = 0 ∧ B.p x (A.p x v) = 0

/-- The sum of disjoint projections. -/
def add (h : A.Apart B) : Projector X V where
  p x := A.p x + B.p x
  cont := A.cont.add B.cont
  idem x v := by
    simp only [add_apply, map_add, A.idem, B.idem, (h x v).1, (h x v).2, add_zero, zero_add]
  equiv g x v := by simp only [add_apply, A.equiv, B.equiv, map_add]

theorem k_sum (h : A.Apart B) :
    k (A.add B h).bundle = k A.bundle + k B.bundle := by
  rw [← k_add]
  let f : (A.add B h).bundle.Arrow (A.bundle.add B.bundle) := {
    a x := (A.p x).prod (B.p x)
    cont := continuous_clm_apply.mpr fun _ ↦ (A.cont.clm_apply continuous_const).prodMk
      (B.cont.clm_apply continuous_const)
    maps x v _ := Prod.ext (A.idem x v) (B.idem x v)
    equiv g x v _ := Prod.ext (A.equiv g x v) (B.equiv g x v) }
  let r : (A.bundle.add B.bundle).Arrow (A.add B h).bundle := {
    a _ := fst ℂ V V + snd ℂ V V
    cont := continuous_const
    maps x v hv := by
      have hv₁ : A.p x v.1 = v.1 := Bundle.left hv
      have hv₂ : B.p x v.2 = v.2 := Bundle.right hv
      change A.p x (v.1 + v.2) + B.p x (v.1 + v.2) = v.1 + v.2
      rw [map_add, map_add, ← hv₂, (h x _).1, B.idem, ← hv₁, (h x _).2, A.idem,
        add_zero, zero_add]
    equiv g x v _ := (map_add (V.act g) v.1 v.2).symm }
  refine Bundle.Iso.eq ⟨f,r,fun _ _ hv ↦ hv,?_⟩
  intro x v hv
  have hv₁ : A.p x v.1 = v.1 := Bundle.left hv
  have hv₂ : B.p x v.2 = v.2 := Bundle.right hv
  refine Prod.ext (show A.p x (v.1 + v.2) = v.1 from ?_)
    (show B.p x (v.1 + v.2) = v.2 from ?_)
  · rw [map_add, hv₁, ← hv₂, (h x _).1, add_zero]
  · rw [map_add, hv₂, ← hv₁, (h x _).2, zero_add]

theorem exists_sum {ι : Type} (P : ι → Projector X V) (s : Finset ι)
    (h : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → (P i).Apart (P j)) :
    ∃ Q : Projector X V, (∀ x v, Q.p x v = ∑ i ∈ s, (P i).p x v) ∧
      k Q.bundle = ∑ i ∈ s, k (P i).bundle := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    exact ⟨zero X V, fun _ _ ↦ by simp [zero],
      (Bundle.null_zero X V).trans (Finset.sum_empty.symm)⟩
  | @insert i s hi ih =>
    obtain ⟨Q,hQ,hk⟩ := ih (fun j hj k hk ↦ h j (Finset.mem_insert_of_mem hj) k
      (Finset.mem_insert_of_mem hk))
    have ha : (P i).Apart Q := by
      intro x v
      have hd (j) (hj : j ∈ s) := h i (Finset.mem_insert_self i s) j
        (Finset.mem_insert_of_mem hj) (fun e ↦ hi (e.symm ▸ hj)) x v
      rw [hQ, map_sum, hQ]
      exact ⟨Finset.sum_eq_zero fun j hj ↦ (hd j hj).1,
        Finset.sum_eq_zero fun j hj ↦ (hd j hj).2⟩
    refine ⟨(P i).add Q ha, ?_, ?_⟩
    · intro x v
      rw [Finset.sum_insert hi, ← hQ]
      rfl
    · rw [k_sum, hk, Finset.sum_insert hi]

theorem k_eq_sum {ι : Type} (P : ι → Projector X V) (s : Finset ι)
    (h : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → (P i).Apart (P j))
    (e : ∀ x v, A.p x v = ∑ i ∈ s, (P i).p x v) :
    k A.bundle = ∑ i ∈ s, k (P i).bundle := by
  obtain ⟨Q,hQ,hk⟩ := exists_sum P s h
  exact (congr fun x v ↦ (e x v).trans (hQ x v).symm).trans hk

end Projector

end TopologyByExample.MaltsevCompact.K
