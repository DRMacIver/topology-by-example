/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.RadialMore

/-!
# Quotients and tests for closedness

Both compact Hausdorff probes and well-ordered nets detect closed sets on
indiscrete pairs. This allows the tests to pass back through the T₀ reflection.
Quotient stability also handles product projections and wedge retractions.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section

open Topology Set
namespace TopologyByExample.QuotientTests
open RadialMore

universe u
variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Pseudoradiality descends through quotient maps. -/
theorem pseudo_quotient {q : X → Y} (hq : IsQuotientMap q) [Pseudo X] : Pseudo Y :=
  ⟨fun _ h ↦ hq.isClosed_preimage.mp (Pseudo.out _ (h.preimage hq.continuous))⟩

/-- Compact generation descends through quotient maps. -/
theorem generated_quotient {q : X → Y} (hq : IsQuotientMap q) [CompactlyGeneratedSpace X] :
    CompactlyGeneratedSpace Y :=
  compactlyGeneratedSpace_of_coinduced hq.continuous hq.eq_coinduced

/-- A continuous split epimorphism is a quotient map. -/
private theorem split {q : X → Y} {i : Y → X} (hq : Continuous q) (hi : Continuous i)
    (h : Function.RightInverse i q) : IsQuotientMap q := by
  apply IsQuotientMap.of_comp hi hq
  rw [show q ∘ i = id from funext h]
  exact IsQuotientMap.id

/-- Each factor is a quotient when the opposite factor has a point. -/
theorem pseudo_factors [Nonempty X] [Nonempty Y] (h : Pseudo (X × Y)) :
    Pseudo X ∧ Pseudo Y :=
  ⟨pseudo_quotient (isQuotientMap_fst (Y := Y)), pseudo_quotient (isQuotientMap_snd (X := X))⟩

/-- A nonempty compactly generated product has compactly generated factors. -/
theorem generated_factors [Nonempty X] [Nonempty Y] (h : CompactlyGeneratedSpace (X × Y)) :
    CompactlyGeneratedSpace X ∧ CompactlyGeneratedSpace Y :=
  ⟨generated_quotient (isQuotientMap_fst (Y := Y)),
    generated_quotient (isQuotientMap_snd (X := X))⟩

/-- A section tests closedness downstairs once indiscrete pairs detect saturation upstairs. -/
private theorem closed_of_section {q : X → Y} (hq : IsInducing q) (hs : Function.Surjective q)
    {A : Set X} (test : ∀ (K : Type u) [TopologicalSpace K] [SequentialSpace K]
      (f : K → X), Continuous f → IsClosed (f ⁻¹' A))
    (sec : ∀ f : Y → X, Continuous f → IsClosed (f ⁻¹' A)) : IsClosed A := by
  let r := Function.surjInv hs
  have hr : q ∘ r = id := funext (Function.surjInv_eq hs)
  have hc : Continuous r := hq.continuous_iff.mpr (hr.symm ▸ continuous_id)
  have sat {x y : X} (e : q x = q y) (hx : x ∈ A) : y ∈ A := by
    let : TopologicalSpace (ULift.{u} Bool) := ⊤
    let f : ULift.{u} Bool → X := fun b ↦ if b.down then x else y
    have h : q ∘ f = fun _ ↦ q y := by
      funext b
      simp only [Function.comp_apply, f]
      split <;> simp_all only
    have hf := test _ f (hq.continuous_iff.mpr (h.symm ▸ continuous_const))
    have hu := (IndiscreteTopology.isClosed_iff _).mp hf
    have hx' : ULift.up true ∈ f ⁻¹' A := hx
    have hy' : ULift.up false ∈ f ⁻¹' A := by
      rcases hu with h0 | h1
      · rw [h0] at hx'
        exact False.elim hx'
      · rw [h1]
        exact mem_univ _
    exact hy'
  have eq : q ⁻¹' (r ⁻¹' A) = A := by
    ext x
    exact ⟨sat (congrFun hr (q x)), sat (congrFun hr (q x)).symm⟩
  rw [← eq]
  exact (sec r hc).preimage hq.continuous

/-- The T₀ reflection preserves and reflects pseudoradiality. -/
theorem pseudo_separation : Pseudo (SeparationQuotient X) ↔ Pseudo X := by
  refine ⟨fun h ↦ ⟨fun A ha ↦ ?_⟩, fun _ ↦ pseudo_quotient SeparationQuotient.isQuotientMap_mk⟩
  apply closed_of_section SeparationQuotient.isInducing_mk SeparationQuotient.surjective_mk
  · exact fun _ _ _ _ hf ↦ pseudo_seq.out _ (ha.preimage hf)
  · exact fun _ hf ↦ h.out _ (ha.preimage hf)

/-- The T₀ reflection preserves and reflects compact generation. -/
theorem generated_separation :
    CompactlyGeneratedSpace (SeparationQuotient X) ↔ CompactlyGeneratedSpace X := by
  refine ⟨fun _ ↦ compactlyGeneratedSpace_of_isClosed fun A ha ↦ ?_,
    fun _ ↦ generated_quotient SeparationQuotient.isQuotientMap_mk⟩
  have test {K : Type u} [TopologicalSpace K] [CompactlyGeneratedSpace K]
      (f : K → X) (hf : Continuous f) : IsClosed (f ⁻¹' A) :=
    CompactlyGeneratedSpace.isClosed' fun T _ _ _ p hp ↦ ha T (f ∘ p) (hf.comp hp)
  exact closed_of_section SeparationQuotient.isInducing_mk SeparationQuotient.surjective_mk
    (fun _ _ _ ↦ test) test

private theorem splitLeft (x : X) (y : Y) :
    IsQuotientMap (WedgeAt.retractLeft (x₀ := x) (y₀ := y)) :=
  split WedgeAt.continuous_retractLeft WedgeAt.continuous_inl WedgeAt.retractLeft_inl

private theorem splitRight (x : X) (y : Y) :
    IsQuotientMap (WedgeAt.retractRight (x₀ := x) (y₀ := y)) :=
  split WedgeAt.continuous_retractRight WedgeAt.continuous_inr WedgeAt.retractRight_inr

variable [hX : HasClosedPoint X] [hY : HasClosedPoint Y]

/-- For the closed-point wedge, both retractions are quotient maps. -/
theorem pseudo_wedge :
    Pseudo (ClosedPointWedge X Y) ↔ Pseudo X ∧ Pseudo Y := by
  rw [pseudo_iff (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))]
  constructor
  · intro h
    let x := ClosedPointWedge.canonicalBasepoint hX
    let y := ClosedPointWedge.canonicalBasepoint hY
    exact ⟨pseudo_quotient (splitLeft x y), pseudo_quotient (splitRight x y)⟩
  · rintro ⟨hX, hY⟩
    exact ⟨fun A ha ↦ (WedgeAt.isClosed_iff A).mpr
      ⟨hX.out _ (ha.preimage WedgeAt.continuous_inl),
       hY.out _ (ha.preimage WedgeAt.continuous_inr)⟩⟩

/-- Compact generation is also detected summand by summand. -/
theorem generated_wedge :
    CompactlyGeneratedSpace (ClosedPointWedge X Y) ↔
      CompactlyGeneratedSpace X ∧ CompactlyGeneratedSpace Y := by
  rw [Homeomorph.compactlyGenerated_iff (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))]
  constructor
  · intro h
    let x := ClosedPointWedge.canonicalBasepoint hX
    let y := ClosedPointWedge.canonicalBasepoint hY
    exact ⟨generated_quotient (splitLeft x y), generated_quotient (splitRight x y)⟩
  · rintro ⟨_, _⟩
    refine compactlyGeneratedSpace_of_isClosed fun A ha ↦ (WedgeAt.isClosed_iff A).mpr ⟨?_, ?_⟩
    · exact CompactlyGeneratedSpace.isClosed' fun K _ _ _ p hp ↦
        ha K (WedgeAt.inl ∘ p) (WedgeAt.continuous_inl.comp hp)
    · exact CompactlyGeneratedSpace.isClosed' fun K _ _ _ p hp ↦
        ha K (WedgeAt.inr ∘ p) (WedgeAt.continuous_inr.comp hp)

end TopologyByExample.QuotientTests
