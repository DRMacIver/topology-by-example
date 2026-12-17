/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.FiniteProfileBounds
public import TopologyByExample.Cardinals.SparseTwin002
public import TopologyByExample.Spaces.TinyBundle013
import TopologyByExample.Crosswalk.AssertDecl

/-!
# `TopologyByExample.Cardinals.TinyBundle003`

Antichain bundle of 2 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.FiniteProfileCheck
section _Consolidated_001

/-!
# Certificates from a specialization table

A table gives decidable specialization for a chosen numbering of points.
The certificate checks generators for both extremal families, and an
antichain and chain cover witnessing the same width. In the presence of
indistinguishable points it also checks a transversal and the list of
closed points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

open Cardinal

/-- An enumeration of X with a computable specialization relation. -/
structure Table (I X : Type) [TopologicalSpace X] where
  /-- The bijection between indices and points. -/
  point : I ≃ X
  /-- The entry in row i, column j records whether i specializes to j. -/
  rel : I → I → Bool
  /-- Correctness of the relation. -/
  spec : ∀ i j, point i ⤳ point j ↔ rel i j = true

namespace Table

variable {I X : Type} [TopologicalSpace X] {n w d l s e : ℕ}

/-- Checks for the size, minimal opens, maximal kernels and width. -/
abbrev Valid [Fintype I] (t : Table I X) (n : ℕ) (a : Fin d → I) (b : Fin l → I)
    (u : Fin s → I) (c : I → Fin s) : Prop :=
  Fintype.card I = n ∧
  (∀ i j, t.rel (a i) (a j) = true → i = j) ∧ (∀ x, ∃ i, t.rel (a i) x = true) ∧
  (∀ i j, t.rel (b i) (b j) = true → i = j) ∧ (∀ x, ∃ i, t.rel x (b i) = true) ∧
  (∀ i j, t.rel (u i) (u j) = true → i = j) ∧
  ∀ x y, c x = c y → t.rel x y = true ∨ t.rel y x = true

/-- Additional checks for the number of classes and the closed points. -/
abbrev Classes (t : Table I X) (p : Fin w → I) (z : Fin e → I) : Prop :=
  (∀ i j, t.rel (p i) (p j) = true → t.rel (p j) (p i) = true → i = j) ∧
  (∀ x, ∃ i, t.rel x (p i) = true ∧ t.rel (p i) x = true) ∧
  (∀ i j, z i = z j → i = j) ∧
  ∀ x, (∀ y, t.rel x y = true → y = x) ↔ ∃ i, z i = x

variable [Fintype I]

private theorem values (t : Table I X) (a : Fin d → I) (b : Fin l → I)
    (u : Fin s → I) (c : I → Fin s) (h : t.Valid n a b u c) :
    #X = n ∧ density X = d ∧ lindelofDegree X = l ∧ spread X = s := by
  have : Finite X := Finite.of_equiv I t.point
  obtain ⟨hn, ha, hca, hb, hcb, hu, hc⟩ := h
  refine ⟨by rw [← mk_congr t.point, mk_fintype, hn],
    density_of_generators (t.point ∘ a) (fun i j h ↦ ha i j ((t.spec _ _).mp h)) ?_,
    lindelofDegree_of_generators (t.point ∘ b) (fun i j h ↦ hb i j ((t.spec _ _).mp h)) ?_,
    spread_of_chains (t.point ∘ u) (c ∘ t.point.symm)
      (fun i j h ↦ hu i j ((t.spec _ _).mp h)) ?_⟩
  · intro x
    obtain ⟨i, rfl⟩ := t.point.surjective x
    obtain ⟨j, h⟩ := hca i
    exact ⟨j, (t.spec _ _).mpr h⟩
  · intro x
    obtain ⟨i, rfl⟩ := t.point.surjective x
    obtain ⟨j, h⟩ := hcb i
    exact ⟨j, (t.spec _ _).mpr h⟩
  · intro x y
    obtain ⟨i, rfl⟩ := t.point.surjective x
    obtain ⟨j, rfl⟩ := t.point.surjective y
    simpa only [Function.comp_apply, Equiv.symm_apply_apply, t.spec] using hc i j

theorem profile_t0 [T0Space X] (t : Table I X) (a : Fin d → I) (b : Fin l → I)
    (u : Fin s → I) (c : I → Fin s) (h : t.Valid n a b u c) :
    Profile X n n d l s l := by
  have : Finite X := Finite.of_equiv I t.point
  obtain ⟨hn, hd, hl, hs⟩ := t.values a b u c h
  exact profile hn ((weight_eq_mk X).trans hn) hd hl hs ((extent_eq_lindelofDegree X).trans hl)

theorem profile_all (t : Table I X) (a : Fin d → I) (b : Fin l → I)
    (u : Fin s → I) (c : I → Fin s) (p : Fin w → I) (z : Fin e → I)
    (h : t.Valid n a b u c) (h' : t.Classes p z) : Profile X n w d l s e := by
  have : Finite X := Finite.of_equiv I t.point
  obtain ⟨hn, hd, hl, hs⟩ := t.values a b u c h
  obtain ⟨hp, hcp, hz, hcz⟩ := h'
  refine profile hn (weight_of_representatives (t.point ∘ p) ?_ ?_) hd hl hs
    (extent_of_closed (t.point ∘ z) ?_ ?_)
  · exact fun i j h h' ↦ hp i j ((t.spec _ _).mp h) ((t.spec _ _).mp h')
  · intro x
    obtain ⟨i, rfl⟩ := t.point.surjective x
    obtain ⟨j, h1, h2⟩ := hcp i
    exact ⟨j, (t.spec _ _).mpr h1, (t.spec _ _).mpr h2⟩
  · exact fun i j h ↦ hz i j (t.point.injective h)
  · intro x
    obtain ⟨i, rfl⟩ := t.point.surjective x
    rw [← t.point.forall_congr_right]
    simpa only [t.spec, Equiv.apply_eq_iff_eq, Function.comp_apply] using hcz i

end Table

end TopologyByExample.Cardinals.Unfloored
end

end _Consolidated_001

-- Source: TopologyByExample.Cardinals.StandardNovakModels
section _Consolidated_002

/-!
# Varying the choices in Novák's construction

Keep the enumeration fixed and allow every legal selection of accumulation
points. The extent of the square and that of the countable power are
considered together for the same selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set

namespace TopologyByExample.Cardinals.Standard

open NovakSpace NovakAccumulation

/-- The allowed point choices, expressed in terms of the full sequence. -/
def NovakSelection (f : NovakRecursion.Index κ → Ultrafilter ℕ) : Prop :=
  Function.Injective f ∧ (∀ a, f a ∈ eligible (enumeration a)) ∧
    Disjoint (range f) (NovakInvolution.extension '' range f)

/-- The extent pair realised by a common legal selection in Novák's construction. -/
def AdmitsNovakExtents (square power : Cardinal.{0}) : Prop :=
  ∃ f, NovakSelection f ∧
    let X := ↥(principals ∪ range f)
    extent (X × X) = square ∧ extent (ℕ → X) = power

/-- The point choices used for Novák's space are legal. -/
theorem novakSelection_chosen : NovakSelection chosen :=
  ⟨NovakRecursion.points_injective κ aleph0_lt_kappa.le NovakInvolution.extension
    (fun a ↦ eligible (enumeration a)) (fun a ↦ (cardinal_eligible (enumeration a)).ge),
    chosen_mem, selected_disjoint_image⟩

/-- In particular the invariants of the specified example constitute one admissible pair. -/
theorem admits_novakExtents :
    AdmitsNovakExtents (extent (Carrier × Carrier)) (extent (ℕ → Carrier)) :=
  ⟨chosen, novakSelection_chosen, rfl, rfl⟩

assert_standard_axioms admits_novakExtents

end TopologyByExample.Cardinals.Standard
end

end _Consolidated_002
