/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.FinitePosetRefinement.Refinement

/-!
# Multiplicities of connected indecomposable factors

At one base point compare the two families of coordinate slices. A connected slice is
a rectangle in any binary splitting of the target. Thus a directly indecomposable slice
varying in one target coordinate must be constant in all the others. Applying this in
both directions matches the slices. This argument needs no zigzag connectivity of the
whole product and no finiteness of its factors.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.FinitePoset.Refinement

universe u

variable {A B C D : Type u} [PartialOrder A] [PartialOrder B] [PartialOrder C] [PartialOrder D]

private theorem rectangle (e : A × B ≃o C × D) (ha : ZigzagConnected A) (b : B) :
    Nonempty (A ≃o Set.range (fun a ↦ (e (a, b)).1) × Set.range (fun a ↦ (e (a, b)).2)) := by
  refine ⟨{ toFun := fun a ↦ (⟨_, a, rfl⟩, ⟨_, a, rfl⟩)
            invFun := fun p ↦ (e.symm (p.1, p.2)).1
            left_inv := ?_
            right_inv := ?_
            map_rel_iff' := ?_ }⟩
  · intro a
    change (e.symm (e (a, b))).1 = a
    rw [e.symm_apply_apply]
  · rintro ⟨⟨_, x, rfl⟩, ⟨_, y, rfl⟩⟩
    let p := ((e (x, b)).1, (e (y, b)).2)
    have h : e ((e.symm p).1, b) = p := by
      have t : ((e.symm p).1, b) = e.symm p := Prod.ext rfl (slice_closed e ha b x y).symm
      rw [t, e.apply_symm_apply]
    have h₁ := congrArg Prod.fst h
    have h₂ := congrArg Prod.snd h
    exact Prod.ext (Subtype.ext h₁) (Subtype.ext h₂)
  · intro x y
    change e (x, b) ≤ e (y, b) ↔ x ≤ y
    rw [e.le_iff_le]
    exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, le_rfl⟩⟩

private theorem constant (e : A × B ≃o C × D) (ha : ZigzagConnected A)
    (ia : Indecomposable A) (x y : A × B) (h : y.2 = x.2) (n : (e y).1 ≠ (e x).1) :
    ∀ z : A × B, z.2 = x.2 → (e z).2 = (e x).2 := by
  obtain ⟨f⟩ := rectangle e ha x.2
  rcases ia f with l | r
  · exfalso
    apply n
    have t : ((⟨_, y.1, rfl⟩ : Set.range (fun a ↦ (e (a, x.2)).1)) : C) =
        ((⟨_, x.1, rfl⟩ : Set.range (fun a ↦ (e (a, x.2)).1)) : C) :=
      congrArg Subtype.val (Subsingleton.elim _ _)
    simpa only [Prod.mk.eta, show (y.1, x.2) = y from Prod.ext rfl h.symm] using t
  · intro z hz
    have t : ((⟨_, z.1, rfl⟩ : Set.range (fun a ↦ (e (a, x.2)).2)) : D) =
        ((⟨_, x.1, rfl⟩ : Set.range (fun a ↦ (e (a, x.2)).2)) : D) :=
      congrArg Subtype.val (Subsingleton.elim _ _)
    simpa only [Prod.mk.eta, show (z.1, x.2) = z from Prod.ext rfl hz.symm] using t

/-- A connected indecomposable slice varying in a connected indecomposable target axis
maps onto that entire axis through the corresponding point. -/
theorem matchSlice (e : A × B ≃o C × D) (ha : ZigzagConnected A) (hc : ZigzagConnected C)
    (ia : Indecomposable A) (ic : Indecomposable C) (x y : A × B)
    (h : y.2 = x.2) (n : (e y).1 ≠ (e x).1) :
    Nonempty (A ≃o C) ∧ ∀ z : A × B, z.2 = x.2 ↔ (e z).2 = (e x).2 := by
  have l := constant e ha ia x y h n
  have ne : (e.symm (e y)).1 ≠ (e.symm (e x)).1 := by
    rw [e.symm_apply_apply, e.symm_apply_apply]
    exact fun eq ↦ n (congrArg (fun z ↦ (e z).1) (Prod.ext eq h))
  have r := constant e.symm hc ic (e x) (e y) (l y h) ne
  rw [e.symm_apply_apply] at r
  refine ⟨?_, fun z ↦ ⟨l z, fun hz ↦ by simpa only [e.symm_apply_apply] using r (e z) hz⟩⟩
  refine ⟨{ toFun := fun a ↦ (e (a, x.2)).1
            invFun := fun c ↦ (e.symm (c, (e x).2)).1
            left_inv := ?_
            right_inv := ?_
            map_rel_iff' := ?_ }⟩
  · intro a
    change (e.symm ((e (a, x.2)).1, (e x).2)).1 = a
    rw [← l (a, x.2) rfl, Prod.mk.eta, e.symm_apply_apply]
  · intro c
    change (e ((e.symm (c, (e x).2)).1, x.2)).1 = c
    rw [← r (c, (e x).2) rfl, Prod.mk.eta, e.apply_symm_apply]
  · intro a b
    constructor
    · intro h
      have t : e (a, x.2) ≤ e (b, x.2) :=
        ⟨h, ((l (a, x.2) rfl).trans (l (b, x.2) rfl).symm).le⟩
      exact (e.le_iff_le.mp t).1
    · exact fun h ↦ (e.monotone (show (a, x.2) ≤ (b, x.2) from ⟨h, le_rfl⟩)).1

variable {I J : Type u} {X : I → Type u} {Y : J → Type u}
  [∀ i, PartialOrder (X i)] [∀ j, PartialOrder (Y j)]

private def axis [DecidableEq I] (X : I → Type u) [∀ i, PartialOrder (X i)] (i : I) :
    (∀ k, X k) ≃o X i × ∀ k : {k // k ≠ i}, X k where
  toEquiv := Equiv.piSplitAt i X
  map_rel_iff' := by
    intro f g
    constructor
    · intro h k
      by_cases hk : k = i
      · subst k
        exact h.1
      exact h.2 ⟨k, hk⟩
    · exact fun h ↦ ⟨h i, fun k ↦ h k⟩

private theorem matchFactor [Nontrivial A] (e : A × B ≃o ∀ i, X i)
    (ha : ZigzagConnected A) (hx : ∀ i, ZigzagConnected (X i))
    (ia : Indecomposable A) (ix : ∀ i, Indecomposable (X i)) (x : A × B) :
    ∃ i, Nonempty (A ≃o X i) ∧ ∀ z, z.2 = x.2 ↔ ∀ k, k ≠ i → e z k = e x k := by
  classical
  obtain ⟨a, h⟩ := exists_ne x.1
  have n : e (a, x.2) ≠ e x := fun t ↦ h (congrArg Prod.fst (e.injective t))
  obtain ⟨i, hi⟩ := Function.ne_iff.mp n
  obtain ⟨f, hf⟩ := matchSlice (e.trans (axis X i)) ha (hx i) ia (ix i) x (a, x.2) rfl hi
  refine ⟨i, f, fun z ↦ (hf z).trans ?_⟩
  exact ⟨fun t k hk ↦ congrFun t ⟨k, hk⟩, fun t ↦ funext fun k ↦ t k k.property⟩

private def outAxis [DecidableEq J] (Y : J → Type u) [∀ j, PartialOrder (Y j)]
    (B : Type u) [PartialOrder B] (j : J) :
    ((∀ k, Y k) × B) ≃o Y j × ((∀ k : {k // k ≠ j}, Y k) × B) :=
  ((axis Y j).prodCongr (OrderIso.refl B)).trans (OrderIso.prodAssoc _ _ _)

private theorem matchIndex [∀ j, Nontrivial (Y j)] (e : (∀ i, X i) ≃o (∀ j, Y j) × B)
    (hx : ∀ i, ZigzagConnected (X i)) (hy : ∀ j, ZigzagConnected (Y j))
    (ix : ∀ i, Indecomposable (X i)) (iy : ∀ j, Indecomposable (Y j))
    (x : (∀ j, Y j) × B) (j : J) :
    ∃ i, Nonempty (X i ≃o Y j) ∧ ∀ z : (∀ j, Y j) × B,
      ((∀ k, k ≠ j → z.1 k = x.1 k) ∧ z.2 = x.2) ↔
      ∀ k, k ≠ i → e.symm z k = e.symm x k := by
  classical
  let l := outAxis Y B j
  obtain ⟨i, ⟨f⟩, hf⟩ := matchFactor (l.symm.trans e.symm) (hy j) hx (iy j) ix (l x)
  refine ⟨i, ⟨f.symm⟩, fun z ↦ ?_⟩
  have t := hf (l z)
  simp only [OrderIso.trans_apply, OrderIso.symm_apply_apply] at t
  refine Iff.trans ?_ t
  exact ⟨fun h ↦ Prod.ext (funext fun k ↦ h.1 k k.property) h.2,
    fun h ↦ ⟨fun k hk ↦ congrFun (congrArg Prod.fst h) ⟨k, hk⟩, by
      have t := congrArg Prod.snd h
      exact t⟩⟩

/-- Any family of nontrivial connected indecomposable factors split off a product of
connected indecomposables can be matched to distinct isomorphic product coordinates. -/
theorem matchFactors [Nonempty B] [∀ j, Nontrivial (Y j)]
    (e : (∀ i, X i) ≃o (∀ j, Y j) × B)
    (hx : ∀ i, ZigzagConnected (X i)) (hy : ∀ j, ZigzagConnected (Y j))
    (ix : ∀ i, Indecomposable (X i)) (iy : ∀ j, Indecomposable (Y j)) :
    ∃ f : J ↪ I, ∀ j, Nonempty (X (f j) ≃o Y j) := by
  classical
  obtain ⟨x⟩ : Nonempty ((∀ j, Y j) × B) := inferInstance
  choose f hf h using matchIndex e hx hy ix iy x
  refine ⟨⟨f, ?_⟩, hf⟩
  intro j k eq
  by_contra n
  obtain ⟨a, ha⟩ := exists_ne (x.1 j)
  let z := (Function.update x.1 j a, x.2)
  have t := (h j z).mp ⟨fun i hi ↦ Function.update_of_ne hi _ _, rfl⟩
  rw [eq] at t
  have p := ((h k z).mpr t).1 j n
  exact ha (by simpa [z] using p)

/-- In particular, splitting off a power requires as many different matching indices
as there are copies in that power. -/
theorem multiplicity [Nonempty B] [Nontrivial D] (e : (∀ i, X i) ≃o (J → D) × B)
    (hx : ∀ i, ZigzagConnected (X i)) (hd : ZigzagConnected D)
    (ix : ∀ i, Indecomposable (X i)) (id : Indecomposable D) :
    ∃ f : J ↪ I, ∀ j, Nonempty (X (f j) ≃o D) :=
  matchFactors (Y := fun _ ↦ D) e hx (fun _ ↦ hd) ix (fun _ ↦ id)

end TopologyByExample.FinitePoset.Refinement
