/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.ProperForcingAxiom

/-!
# The Proper Forcing Axiom in the universe of a given space

When the conditions of an order name points of an arbitrary space,
the order can live in the same universe as the space. At level zero
this is definitionally the statement used by the model certificate.
Lifting smaller posets gives all the usual consequences in the base
universe.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.SetTheory

open Cardinal Set Order

universe u

/-- The Proper Forcing Axiom for orders in a specified universe. -/
def PFAFor : Prop :=
  ∀ (P : Type u) [Preorder P] [Nonempty P], IsProper P → ∀ D : Set (Set P),
    (∀ d ∈ D, IsUpperSet d ∧ IsCofinal d) → #D ≤ ℵ₁ →
      ∃ G : Set P, IsGenericFilter D G

namespace PFAFor

theorem zero : PFAFor.{0} ↔ PFA := Iff.rfl

/-- Cofinal sets need not be upward closed. -/
theorem cofinal (hp : PFAFor.{u}) (P : Type u) [Preorder P] [Nonempty P]
    (h : IsProper P) (D : Set (Set P)) (hd : ∀ d ∈ D, IsCofinal d)
    (hc : #D ≤ ℵ₁) : ∃ G : Set P, IsGenericFilter D G := by
  let up (d : Set P) := {p | ∃ q ∈ d, q ≤ p}
  have hu : ∀ d ∈ up '' D, IsUpperSet d ∧ IsCofinal d := by
    rintro _ ⟨d, hD, rfl⟩
    exact ⟨fun _ _ h ⟨q, hq, hl⟩ ↦ ⟨q, hq, hl.trans h⟩,
      fun p ↦ let ⟨q, hq, hl⟩ := hd d hD p; ⟨q, ⟨q, hq, le_rfl⟩, hl⟩⟩
  obtain ⟨G, hf, hg⟩ := hp P h _ hu (mk_image_le.trans hc)
  refine ⟨G, hf, fun d hD ↦ ?_⟩
  obtain ⟨_, hG, q, hq, hl⟩ := hg _ (mem_image_of_mem up hD)
  exact ⟨q, hf.2.2 hl hG, hq⟩

private theorem lift_proper {P : Type} [Preorder P] (h : IsProper P) :
    IsProper (ULift.{u} P) := by
  intro p
  obtain ⟨σ, hs, hw⟩ := h p.down
  let t (A : Set (ULift.{u} P)) := ULift.up ⁻¹' A
  refine ⟨fun L ↦ ULift.up '' σ (L.map t), fun _ ↦ (hs _).image _, fun D hd ↦ ?_⟩
  have hd' (n : ℕ) : IsCofinal (t (D n)) := by
    intro a
    obtain ⟨b, hb, hl⟩ := hd n ⟨a⟩
    exact ⟨b.down, hb, hl⟩
  obtain ⟨q, hq, hm⟩ := hw (t ∘ D) hd'
  refine ⟨⟨q⟩, hq, fun n r hr ↦ ?_⟩
  obtain ⟨s, ⟨hD, hS⟩, a, ha, ha'⟩ := hm n r.down hr
  obtain ⟨m, hm⟩ := mem_iUnion.mp hS
  exact ⟨⟨s⟩, ⟨hD, mem_iUnion.mpr ⟨m, s, by rw [List.map_map]; exact hm, rfl⟩⟩,
    ⟨a⟩, ha, ha'⟩

/-- The axiom applies in particular to posets in the base universe. -/
theorem base (hp : PFAFor.{u}) : PFA := by
  apply pfa_iff_cofinal.mpr
  intro P _ _ h D hd hc
  let f (A : Set P) : Set (ULift.{u} P) := ULift.down ⁻¹' A
  have he : ∀ E ∈ f '' D, IsCofinal E := by
    rintro _ ⟨A, ha, rfl⟩ p
    obtain ⟨q, hq, hl⟩ := hd A ha p.down
    exact ⟨⟨q⟩, hq, hl⟩
  have hc' : #(f '' D) ≤ ℵ₁ := by
    have h' := mk_image_le_lift (f := f) (s := D)
    exact (by simpa using h'.trans (lift_le.mpr hc))
  obtain ⟨G, ⟨⟨x, hx⟩, hdir, hl⟩, hg⟩ := hp.cofinal _ (lift_proper h) _ he hc'
  refine ⟨ULift.up ⁻¹' G, ⟨⟨x.down, hx⟩, ?_, fun _ _ hxy hy ↦ hl hxy hy⟩, ?_⟩
  · intro a ha b hb
    obtain ⟨z, hz, h₁, h₂⟩ := hdir ⟨a⟩ ha ⟨b⟩ hb
    exact ⟨z.down, hz, h₁, h₂⟩
  · intro A ha
    obtain ⟨x, h, h'⟩ := hg _ (mem_image_of_mem f ha)
    exact ⟨x.down, h, h'⟩

theorem martin (hp : PFAFor.{u}) : MartinsAxiomKappa ℵ₁ :=
  martinsAxiomKappa_alephOne_of_pfa hp.base

end PFAFor

end TopologyByExample.SetTheory
