/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
import TopologyByExample.OpenProblems.Resolved.MooreStable

/-!
# Submetrizable subspaces of Moore's L-space

Any coarser metric topology on a subspace of Moore's L-space is Lindelöf,
so a countable family of open sets separates its points. Lift each set to
an open set in the power of the circle and use the coordinate dependence
and projection lemmas for Moore's space. A countable initial segment
separates the points, but the projection onto it has countable range.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace Function
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.OpenProblems.Resolved.MooreSubspace

open PairedMoore

private theorem separating {X : Type} [τ : TopologicalSpace X] [LindelofSpace X]
    (hm : SubmetrizableSpace X) :
    ∃ B : Set (Set X), B.Countable ∧ (∀ U ∈ B, IsOpen U) ∧
      ∀ x y : X, x ≠ y → ∃ U ∈ B, x ∈ U ∧ y ∉ U := by
  obtain ⟨t, ht, hmet⟩ := hm.exists_metrizable_le
  have := @LindelofSpace.of_continuous_surjective X X τ t id _
    (continuous_id_of_le ht) surjective_id
  let : TopologicalSpace X := t
  obtain ⟨B, hc, -, hb⟩ := exists_countable_basis X
  refine ⟨B, hc, fun U hU ↦ ht _ (hb.isOpen hU), fun x y hxy ↦ ?_⟩
  obtain ⟨U, hu, hx, hs⟩ := hb.mem_nhds_iff.mp (isOpen_compl_singleton.mem_nhds hxy)
  exact ⟨U, hu, hx, fun hy ↦ hs hy rfl⟩

private theorem countable (S : Set (Copy false)) (hm : SubmetrizableSpace S) :
    S.Countable := by
  have := hereditarily_lindelof false
  obtain ⟨B, hc, ho, hs⟩ := separating hm
  let e := embed z (colour false)
  have hi : IsInducing (e ∘ (Subtype.val : S → Copy false)) :=
    (isInducing_embed _ _).comp IsInducing.subtypeVal
  have bound (U : B) : ∃ δ : Ω, ∀ x y : S, x ∈ U.val → y ∉ U.val →
      ¬ (∀ α ≤ δ, e y.val α = e x.val α) := by
    obtain ⟨O, hO, hu⟩ := hi.isOpen_iff.mp (ho _ U.property)
    obtain ⟨δ, hδ⟩ := MooreStable.dependence false hO
    refine ⟨δ, ?_⟩
    rw [← hu]
    exact fun x y hx hy he ↦ hy (hδ x.val hx (e y.val) he)
  choose δ hδ using bound
  have := hc.to_subtype
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (countable_range δ)
  let p := fun (x : Copy false) (α : Iic γ) ↦ e x α
  refine countable_of_injective_of_countable_image (f := p) ?_
    ((MooreStable.countable_projection false γ).mono (image_subset_range _ _))
  intro x hx y hy he
  by_contra hne
  obtain ⟨U, hu, hxU, hyU⟩ := hs ⟨x, hx⟩ ⟨y, hy⟩ (fun h ↦ hne (congrArg Subtype.val h))
  apply hδ ⟨U, hu⟩ _ _ hxU hyU
  exact fun α hα ↦ congrFun he.symm ⟨α, hα.trans (hγ (mem_range_self _))⟩

/-- Moore's L-space refutes Statement (γ), TBE-OP-2541. -/
public theorem counterexample :
    ¬ CardinalInvariantsAndPartitions.TodorcevicStatementGammaUncountableSubmetrizable := by
  intro h
  have : T2Space (Copy false) := (isEmbedding_embed false).t2Space
  have hu : ¬ Countable (Copy false) := by
    intro hc
    have : Countable Ω := Injective.countable (f := fun α ↦ (⟨α⟩ : Copy false))
      fun _ _ e ↦ congrArg MooreSpace.toΩ e
    exact not_bddAbove_univ (α := Ω) (OmegaOne.bddAbove_of_countable countable_univ)
  obtain ⟨S, hs, hm⟩ := h (Copy false) inferInstance inferInstance hu
  exact hs (countable S hm)

end TopologyByExample.OpenProblems.Resolved.MooreSubspace
