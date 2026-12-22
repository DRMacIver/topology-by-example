/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteSubsetOrder.Upper
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Translations of the finite-subset orders have no fixed points

Every homeomorphism of the two topologies considered here is a translation. A translation with a
fixed point is the identity, and distinct one-element sets give distinct translations.
In the topology of upper sets each of the four levels is discrete.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Topology

namespace TopologyByExample.FiniteSubsetOrder

variable {I : Type} [LinearOrder I]

private theorem eq_empty_of_fixed {g : Subsets I} {p : Point I} (h : Point.translate g p = p) :
    g = ∅ := by
  have := congrArg Point.set h
  simpa using this

namespace Coarse

/-- A homeomorphism with a fixed point is the identity. -/
theorem eq_refl_of_fixed [WellFoundedLT I] (f : Coarse I ≃ₜ Coarse I) {p : Coarse I}
    (hp : f p = p) : f = Homeomorph.refl _ := by
  let e : Coarse I ≃ Point I := ⟨point, mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  let φ : Point I ≃o Point I :=
    { (e.symm.trans f.toEquiv).trans e with
      map_rel_iff' := fun {p q} ↦ by
        change (f ⟨p⟩).point ≤ (f ⟨q⟩).point ↔ p ≤ q
        rw [← specializes_iff, f.isInducing.specializes_iff, specializes_iff] }
  obtain ⟨g, hg⟩ := Point.eq_translate φ
  have hf (p : Coarse I) : (f p).point = Point.translate g p.point :=
    congrArg (fun ψ : Point I ≃o Point I ↦ ψ p.point) hg
  have h0 : g = ∅ := eq_empty_of_fixed ((hf p).symm.trans (congrArg point hp))
  refine Homeomorph.ext fun q ↦ ?_
  change f q = q
  ext1
  rw [hf, h0]
  exact Point.ext (by simp) rfl

/-- Point stabilizers are trivial. -/
theorem not_stabilizers [WellFoundedLT I] :
    ¬∀ p : Coarse I, ∃ e : Coarse I ≃ₜ Coarse I, e p = p ∧ e ≠ Homeomorph.refl _ := by
  intro h
  obtain ⟨e, he, hne⟩ := h ⟨⟨∅, 0⟩⟩
  exact hne (eq_refl_of_fixed e he)

end Coarse

namespace Upper

/-- A homeomorphism with a fixed point is the identity. -/
theorem eq_refl_of_fixed [WellFoundedLT I] (f : Upper I ≃ₜ Upper I) {p : Upper I}
    (hp : f p = p) : f = Homeomorph.refl _ := by
  obtain ⟨g, hg⟩ := Point.eq_translate (toOrderIso f)
  have hf (p : Point I) : f p = Point.translate g p :=
    congrArg (fun ψ : Point I ≃o Point I ↦ ψ p) hg
  have h0 : g = ∅ := eq_empty_of_fixed ((hf p).symm.trans hp)
  refine Homeomorph.ext fun q ↦ ?_
  change f q = q
  rw [hf, h0]
  exact Point.ext (by simp) rfl

/-- Point stabilizers are trivial. -/
theorem not_stabilizers [WellFoundedLT I] :
    ¬∀ p : Upper I, ∃ e : Upper I ≃ₜ Upper I, e p = p ∧ e ≠ Homeomorph.refl _ := by
  intro h
  obtain ⟨e, he, hne⟩ := h (pt ∅ 0)
  exact hne (eq_refl_of_fixed e he)

/-- Translations by one-element sets give uncountably many homeomorphisms. -/
theorem not_countableHomeo [Uncountable I] : ¬CountableHomeomorphismGroup (Upper I) := by
  intro h
  have := h.out
  refine not_countable (α := I) (Injective.countable (f := fun i ↦ translate {Sum.inl i}) ?_)
  intro i j h
  have := congrArg (fun f ↦ Point.set (f (pt ∅ 0))) h
  simpa [translate] using this

/-- Each of the four levels is discrete. -/
instance countableDimensional : CountableDimensionalSpace (Upper I) := by
  refine ⟨fun n ↦ {p | p.level.val = n}, eq_univ_of_forall fun p ↦ mem_iUnion.2 ⟨_, rfl⟩,
    fun n ↦ ?_⟩
  have : DiscreteTopology {p : Upper I | p.level.val = n} := by
    refine discreteTopology_iff_isOpen_singleton.2 fun p ↦ ⟨Ici p.val,
      Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici p.val), ?_⟩
    ext q
    constructor
    · intro h
      exact Subtype.ext (Point.le_of_level_eq h
        (Fin.ext (p.property.trans q.property.symm))).symm
    · rintro rfl
      exact mem_Ici.2 le_rfl
  infer_instance

end Upper

end TopologyByExample.FiniteSubsetOrder
