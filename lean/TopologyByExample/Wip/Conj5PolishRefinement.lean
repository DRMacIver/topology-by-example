/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5SpikeConnected
public import TopologyByExample.Wip.Conj5DiscreteTransfer
public import TopologyByExample.Theorems.CompletelyMetrizableUnion

/-!
# Making any countable set closed and discrete

For any countable set in a Polish space we construct a finer Polish
topology making the set closed and discrete. The identity to the
original space is represented by a continuous bijection. Connected
Gδ subsets remain connected and total disconnectedness is preserved
and reflected on Gδ subsets. In particular this applies to the
complements of all countable sets at once.

This formalizes the refinement of the countable graph note in the
connectedness study. The construction here uses radial truncation by
a minimum and protects a finite list of exact threshold values.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Metric Filter

namespace TopologyByExample.Conj5Spikes

universe u

/-- A finer Polish topology, represented on another carrier by a continuous
bijection, in which all subsets of T are closed. -/
theorem exists_refinement {X : Type u} [TopologicalSpace X] [PolishSpace X]
    {T : Set X} (ht : T.Countable) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), PolishSpace Y ∧
      ∃ f : Y → X, Continuous f ∧ Function.Bijective f ∧
        (∀ A ⊆ T, IsClosed (f ⁻¹' A)) ∧
        (∀ M : Set X, IsGδ M → IsPreconnected M → IsPreconnected (f ⁻¹' M)) ∧
        (∀ M : Set X, IsGδ M →
          (IsTotallyDisconnected (f ⁻¹' M) ↔ IsTotallyDisconnected M)) := by
  classical
  rcases T.eq_empty_or_nonempty with rfl | hn
  · refine ⟨X, inferInstance, inferInstance, id, continuous_id, Function.bijective_id,
      ?_, fun _ _ h ↦ h, fun _ _ ↦ Iff.rfl⟩
    exact fun A ha ↦ by rw [subset_empty_iff.mp ha, preimage_empty]; exact isClosed_empty
  let : Countable T := ht.to_subtype
  let : Nonempty T := hn.to_subtype
  let := metrizableSpaceMetric X
  let e : T → X := Subtype.val
  have he : Function.Injective e := Subtype.val_injective
  obtain ⟨s⟩ := exists_schedule e
  obtain ⟨g, h⟩ := s.realize he
  let Y := ↥(Function.graph g)
  let f : Y → X := fun p ↦ p.val.1
  have hf : Continuous f := continuous_fst.comp continuous_subtypeVal
  have hb : Function.Bijective f := by
    constructor
    · intro a b hab
      apply Subtype.ext
      apply Prod.ext hab
      exact (show g (f a) = a.val.2 from a.property).symm.trans
        ((congrArg g hab).trans b.property)
    · exact fun x ↦ ⟨⟨(x, g x), rfl⟩, rfl⟩
  have hlift (M : Set X) (hm : IsGδ M) (hc : IsPreconnected M) :
      IsPreconnected (f ⁻¹' M) := by
    have hi : Subtype.val '' (f ⁻¹' M) = (fun x ↦ (x, g x)) '' M := by
      ext p
      constructor
      · rintro ⟨a, ha, rfl⟩
        exact ⟨f a, ha, Prod.ext rfl a.property⟩
      · rintro ⟨x, hx, rfl⟩
        exact ⟨⟨(x, g x), rfl⟩, hx, rfl⟩
    rw [← IsInducing.subtypeVal.isPreconnected_image, hi]
    exact h.preconnected hc hm
  refine ⟨Y, inferInstance, h.polish, f, hf, hb, ?_, hlift, ?_⟩
  · intro A ha
    have hi : f ⁻¹' A = Subtype.val ⁻¹' ((fun i ↦ (e i, g (e i))) '' (e ⁻¹' A)) := by
      ext p
      constructor
      · intro hp
        exact ⟨⟨f p, ha hp⟩, hp, Prod.ext rfl p.property⟩
      · rintro ⟨i, hi, heq⟩
        have hp : e i = f p := congrArg Prod.fst heq
        change f p ∈ A
        exact hp ▸ (show e i ∈ A from hi)
    rw [hi]
    exact (closed_marked h.mark _).preimage continuous_subtypeVal
  · intro M hm
    exact isTotallyDisconnected_preimage_iff_of_preconnected_lifts f hf hb
      (fun S _ ↦ hlift S isGδ_of_isCompletelyMetrizableSpace) hm

/-- In a candidate, a prescribed countable dispersion set can be made closed
discrete by a Polish refinement preserving biconnectedness and the absence
of dispersion points. -/
theorem refine_dispersion {X : Type u} [TopologicalSpace X] [PolishSpace X]
    [Nontrivial X] [BiconnectedSpace X] (hnd : ¬HasDispersionPoint X) {T : Set X}
    (hc : T.Countable) (ht : IsTotallyDisconnected Tᶜ) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), PolishSpace Y ∧ Nontrivial Y ∧
      BiconnectedSpace Y ∧ ¬HasDispersionPoint Y ∧
      ∃ f : Y → X, Continuous f ∧ Function.Bijective f ∧
        IsTotallyDisconnected (f ⁻¹' T)ᶜ ∧ IsClosed (f ⁻¹' T) ∧ IsDiscrete (f ⁻¹' T) := by
  obtain ⟨Y, t, hy, f, hf, hb, hcl, hl, _⟩ := exists_refinement hc
  obtain ⟨hn, hbc, hd, htd, hct, hdt⟩ := discrete_transfer hnd ht f hf hb hl hcl
  exact ⟨Y, t, hy, hn, hbc, hd, f, hf, hb, htd, hct, hdt⟩

end TopologyByExample.Conj5Spikes
