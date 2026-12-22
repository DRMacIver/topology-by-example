/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianInflation
public import TopologyByExample.Theorems.ArtinianSumActions
public import TopologyByExample.Theorems.FiniteCovers
import TopologyByExample.Theorems.SumRigidSeparation

/-!
# Indiscrete fibres on summands

An inducing projection on each summand induces the sum topology.
An infinite connected line through each point of the first quotient
prevents any exchange with a finite second quotient.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.HomeoGroups

universe u

variable {X Y S R : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace S] [TopologicalSpace R]

/-- The Kolmogorov quotient of a sum is the sum of the quotients. -/
theorem sum_quotient (e : SeparationQuotient X ≃ₜ S) (d : SeparationQuotient Y ≃ₜ R) :
    Nonempty (SeparationQuotient (X ⊕ Y) ≃ₜ (S ⊕ R)) := by
  have : T0Space S := e.t0Space
  have : T0Space R := d.t0Space
  let f := e ∘ SeparationQuotient.mk
  let g := d ∘ SeparationQuotient.mk
  let h := Sum.elim (Sum.inl ∘ f) (Sum.inr ∘ g)
  have hs : Surjective h := by
    rintro (s | r)
    · obtain ⟨x, hx⟩ := (e.surjective.comp SeparationQuotient.surjective_mk) s
      exact ⟨Sum.inl x, congrArg Sum.inl hx⟩
    obtain ⟨y, hy⟩ := (d.surjective.comp SeparationQuotient.surjective_mk) r
    exact ⟨Sum.inr y, congrArg Sum.inr hy⟩
  have hi : IsInducing h := by
    refine (IsEmbedding.inl.isInducing.comp (e.isInducing.comp SeparationQuotient.isInducing_mk))
      |>.sumElim_of_separatedNhds (IsEmbedding.inr.isInducing.comp
        (d.isInducing.comp SeparationQuotient.isInducing_mk)) ?_
    refine ⟨range Sum.inl, range Sum.inr, isOpen_range_inl, isOpen_range_inr, ?_, ?_, ?_⟩
    · rintro _ ⟨x, rfl⟩; exact mem_range_self _
    · rintro _ ⟨y, rfl⟩; exact mem_range_self _
    apply disjoint_left.mpr
    rintro _ ⟨x, rfl⟩ ⟨y, h⟩
    contradiction
  have hf : IndiscreteFibres (fun z ↦ Cardinal.mk {x // h x = z}) h :=
    ⟨hi, hs, fun _ ↦ rfl⟩
  exact ⟨hf.quotientHomeomorph⟩

private theorem finite_image [T0Space S] (q : X → S) (hq : Continuous q)
    (hf : Finite (Opens Y)) (e : X ⊕ Y ≃ₜ X ⊕ Y) (U : Set X)
    (hu : ∀ x ∈ U, ∃ y, e (Sum.inl x) = Sum.inr y) : (q '' U).Finite := by
  have := FiniteOpens.finite_separation hf
  have he (z : q '' U) : ∃ y x, q x = z.val ∧ e (Sum.inl x) = Sum.inr y := by
    obtain ⟨x, hx, h⟩ := z.property
    obtain ⟨y, hy⟩ := hu x hx
    exact ⟨y, x, h, hy⟩
  choose y x hx hy using he
  apply Set.finite_coe_iff.mp
  apply Finite.of_injective (SeparationQuotient.mk ∘ y)
  intro u v h
  have hi := (SeparationQuotient.mk_eq_mk.mp h).map (continuous_inr (X := X))
  rw [← hy u, ← hy v] at hi
  apply Subtype.ext
  rw [← hx u, ← hx v]
  exact ((IsEmbedding.inl.isInducing.inseparable_iff.mp
    (e.isInducing.inseparable_iff.mp hi)).map hq).eq

/-- A product with an infinite connected factor in the first Kolmogorov
quotient precludes exchange with any space having finitely many opens. -/
theorem sum_invariant_of_infinite_quotient_lines [Nonempty X] [Nonempty Y]
    [PreconnectedSpace R] [Infinite R]
    (t : SeparationQuotient X ≃ₜ S × R) (hf : Finite (Opens Y)) :
    (∀ e : X ⊕ Y ≃ₜ X ⊕ Y, e '' range Sum.inl = range Sum.inl) ∧
      ¬HomogeneousSpace (X ⊕ Y) := by
  suffices hi : ∀ e : X ⊕ Y ≃ₜ X ⊕ Y, e '' range Sum.inl = range Sum.inl from
    ⟨hi, sum_not_homogeneous_of_inv hi⟩
  let q := t ∘ SeparationQuotient.mk
  have : T0Space (S × R) := t.t0Space
  have keep (e : X ⊕ Y ≃ₜ X ⊕ Y) (x : X) : e (Sum.inl x) ∈ range Sum.inl := by
    cases hx : e (Sum.inl x) with
    | inl _ => exact mem_range_self _
    | inr y =>
      let U := (e ∘ Sum.inl) ⁻¹' range Sum.inr
      have hu : IsClopen U := isClopen_range_inr.preimage (e.continuous.comp continuous_inl)
      have hq : Continuous q := t.continuous.comp SeparationQuotient.continuous_mk
      have hv : IsClopen (q '' U) := ⟨(t.isClosedMap.comp SeparationQuotient.isClosedMap_mk)
        _ hu.isClosed, (t.isOpenMap.comp SeparationQuotient.isOpenMap_mk) _ hu.isOpen⟩
      have hfin := finite_image q hq hf e U (fun _ h ↦ by
        obtain ⟨z, hz⟩ := h
        exact ⟨z, hz.symm⟩)
      let f : R → S × R := Prod.mk (q x).1
      have hf' : Continuous f := continuous_const.prodMk continuous_id
      have hmem : (q x).2 ∈ f ⁻¹' (q '' U) := ⟨x, ⟨y, hx.symm⟩, rfl⟩
      have hall := (isClopen_iff.mp (hv.preimage hf')).resolve_left
        (ne_empty_iff_nonempty.mpr ⟨_, hmem⟩)
      have : Finite (q '' U) := hfin.to_subtype
      let g (r : R) : q '' U := ⟨f r, show r ∈ f ⁻¹' (q '' U) from hall.symm ▸ mem_univ _⟩
      have : Finite R := Finite.of_injective g fun _ _ h ↦
        congrArg Prod.snd (congrArg Subtype.val h)
      exact (_root_.not_finite R).elim
  intro e
  apply Subset.antisymm
  · rintro _ ⟨_, ⟨x, rfl⟩, rfl⟩
    exact keep e x
  rintro _ ⟨x, rfl⟩
  exact ⟨_, keep e.symm x, e.apply_symm_apply _⟩

end TopologyByExample.HomeoGroups
