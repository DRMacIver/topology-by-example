/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.Resolved.CantorCubes
import TopologyByExample.OpenProblems.Resolved.WeaklyPointFinite

/-!
# Metacompact function spaces and closed subspaces

We show that `C_p(X)` may be metacompact for a compact space `X` although `C_p(Y)` is
not metacompact for some closed subspace `Y`. The space `X` is a Cantor cube, for which
`C_p(X)` is always metacompact, and `Y` is a copy of the space of ultrafilters on an
uncountable Cantor cube.

Let `Y` be an extremally disconnected compact space which maps onto an uncountable
Cantor cube. The compositions with the coordinate projections form an uncountable family
in `C_p(Y)`, and every function has a neighbourhood which contains only finitely many of
them. If `C_p(Y)` were metacompact, there would be a point-finite cover by open sets
with this property, and it would be uncountable. But point-finite families of nonempty
open sets in `C_p(Y)` are countable.

This answers two questions of Tkachuk in the negative.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.ClosedSubspaceMetacompact

open TkachukCpOpenProblems

/-- The coordinate functions are locally finite in the function space. -/
private theorem exists_nhds_finite {Y κ : Type} [TopologicalSpace Y] [CompactSpace Y]
    {q : Y → κ → Bool} (hq : Continuous q) (hs : Function.Surjective q)
    (e : κ → CpSpace Y) (he : ∀ α y, (e α).val y = if q y α then 1 else 0) (f : CpSpace Y) :
    ∃ U, IsOpen U ∧ f ∈ U ∧ {α | e α ∈ U}.Finite := by
  classical
  have hU (y : Y) : IsOpen {g : CpSpace Y | |g.val y - f.val y| < 1 / 2} := by
    have : Continuous fun g : CpSpace Y ↦ g.val y :=
      (continuous_apply y).comp continuous_subtypeVal
    exact isOpen_lt (this.sub continuous_const).abs continuous_const
  have hfU (y : Y) : f ∈ {g : CpSpace Y | |g.val y - f.val y| < 1 / 2} := by
    simp
  by_cases h : ∃ B : Finset κ, ∀ y, (∀ α ∈ B, q y α = false) → f.val y ≤ 1 / 2
  · obtain ⟨B, hB⟩ := h
    obtain ⟨y, hy⟩ := hs fun α ↦ decide (α ∉ B)
    refine ⟨_, hU y, hfU y, B.finite_toSet.subset fun α hα ↦ ?_⟩
    by_contra hαB
    have h1 : f.val y ≤ 1 / 2 := hB y fun α hα ↦ by simp [hy, hα]
    have h2 : q y α = true := by simpa [hy] using hαB
    have h3 : |(e α).val y - f.val y| < 1 / 2 := hα
    rw [he, h2, ite_eq_left rfl] at h3
    linarith [(abs_lt.1 h3).2]
  · push Not at h
    have hcl (B : Finset κ) : IsClosed {y | (∀ α ∈ B, q y α = false) ∧ 1 / 2 ≤ f.val y} := by
      simp only [ofPred_and, ofPred_forall]
      exact (isClosed_biInter fun α _ ↦ isClosed_eq ((continuous_apply α).comp hq)
        continuous_const).inter (isClosed_le continuous_const f.property)
    obtain ⟨y, hy⟩ :
        (⋂ B : Finset κ, {y | (∀ α ∈ B, q y α = false) ∧ 1 / 2 ≤ f.val y}).Nonempty := by
      refine IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _ (fun B B' ↦ ?_)
        (fun B ↦ ?_) (fun B ↦ ?_) fun B ↦ ?_
      · exact ⟨B ∪ B', fun y hy ↦ ⟨fun α hα ↦ hy.1 α (Finset.mem_union_left _ hα), hy.2⟩,
          fun y hy ↦ ⟨fun α hα ↦ hy.1 α (Finset.mem_union_right _ hα), hy.2⟩⟩
      · obtain ⟨y, hy, hfy⟩ := h B
        exact ⟨y, hy, hfy.le⟩
      · exact (hcl B).isCompact
      · exact hcl B
    rw [mem_iInter] at hy
    refine ⟨_, hU y, hfU y, finite_empty.subset fun α hα ↦ ?_⟩
    have h2 : q y α = false := (hy {α}).1 α (Finset.mem_singleton_self α)
    have h3 : |(e α).val y - f.val y| < 1 / 2 := hα
    rw [he, h2, ite_eq_right Bool.false_ne_true] at h3
    linarith [(abs_lt.1 h3).1, (hy ∅).2]

private theorem not_metacompactSpace {Y κ : Type} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    [ExtremallyDisconnected Y] [Uncountable κ] {q : Y → κ → Bool} (hq : Continuous q)
    (hs : Function.Surjective q) : ¬ MetacompactSpace (CpSpace Y) := by
  intro hm
  have hc (α : κ) : Continuous fun y ↦ if q y α then (1 : ℝ) else 0 :=
    (continuous_of_discreteTopology (f := fun b : Bool ↦ if b then (1 : ℝ) else 0)).comp
      ((continuous_apply α).comp hq)
  let e : κ → CpSpace Y := fun α ↦ ⟨_, hc α⟩
  obtain ⟨𝒱, h𝒱o, h𝒱c, h𝒱f, h𝒱r⟩ := hm.pointFinite_refinement
    {U | IsOpen U ∧ {α | e α ∈ U}.Finite} (fun U hU ↦ hU.1)
    (eq_univ_of_forall fun f ↦ by
      obtain ⟨U, hU, hf, hfin⟩ := exists_nhds_finite hq hs e (fun _ _ ↦ rfl) f
      exact ⟨U, ⟨hU, hfin⟩, hf⟩)
  have h1 : {V ∈ 𝒱 | V.Nonempty}.Countable :=
    WeaklyPointFinite.countable_of_pointFinite (fun V hV ↦ ⟨h𝒱o V hV.1, hV.2⟩)
      fun f ↦ ((h𝒱f f).image Subtype.val).subset fun V hV ↦ ⟨⟨V, hV.1.1⟩, hV.2, rfl⟩
  refine not_countable (α := κ) (countable_univ_iff.1 ((h1.biUnion (t := fun V _ ↦ {α | e α ∈ V})
    fun V hV ↦ ?_).mono fun α _ ↦ ?_))
  · obtain ⟨U, hU, hVU⟩ := h𝒱r V hV.1
    exact (hU.2.subset fun α hα ↦ hVU hα).countable
  · obtain ⟨V, hV, hα⟩ := mem_sUnion.1 (h𝒱c ▸ mem_univ (e α))
    exact mem_iUnion₂.2 ⟨V, ⟨hV, _, hα⟩, hα⟩

private theorem exists_subspace : ∃ (ι : Type) (Y : Set (ι → Bool)), IsClosed Y ∧
    ¬ MetacompactSpace (CpSpace Y) := by
  have : Uncountable (Set ℕ) := by
    refine ⟨fun h ↦ ?_⟩
    obtain ⟨f, hf⟩ := exists_surjective_nat (Set ℕ)
    exact Function.cantor_surjective f hf
  let D := Set ℕ → Bool
  have := WeaklyPointFinite.extremallyDisconnected_ultrafilter D
  classical
  let i : Ultrafilter D → Set D → Bool := fun u S ↦ decide (S ∈ u)
  have hi : Continuous i := by
    refine continuous_pi fun S ↦ continuous_bool_rng (true) |>.2 ?_
    have : (fun u ↦ i u S) ⁻¹' {true} = {u : Ultrafilter D | S ∈ u} := by
      ext u
      simp [i]
    rw [this]
    exact ⟨ultrafilter_isClosed_basic S, ultrafilter_isOpen_basic S⟩
  have hinj : Function.Injective i := fun u v h ↦ Ultrafilter.ext fun S ↦ by
    simpa [i] using congrFun h S
  let h : Ultrafilter D ≃ₜ range i := (hi.isClosedEmbedding hinj).isEmbedding.toHomeomorph
  have : ExtremallyDisconnected (range i) := extremallyDisconnected_of_homeo h
  have : CompactSpace (range i) := h.compactSpace
  refine ⟨Set D, range i, (isCompact_range hi).isClosed, not_metacompactSpace (κ := Set ℕ)
    (q := Ultrafilter.extend id ∘ h.symm)
    ((continuous_ultrafilter_extend id).comp h.symm.continuous)
    (Function.Surjective.comp (fun d ↦ ⟨pure d, ?_⟩) h.symm.surjective)⟩
  exact congrFun (ultrafilter_extend_extends id) d

/-- **TBE-OP-4142**, negative answer. -/
theorem op4142 : ¬ CpTheoryAndFunctionSpaces.CpMetacompactCompactClosedSubspace := fun h ↦ by
  obtain ⟨ι, Y, hY, hn⟩ := exists_subspace
  exact hn (h (ι → Bool) inferInstance inferInstance inferInstance
    (CantorCubes.metacompactSpace_cp_cantorCube ι) Y hY)

/-- **TBE-OP-2287**, negative answer. -/
theorem op2287 : ¬ Opit2Ch38To55.TkachukCpMetacompactGeneralClosedSubspace := fun h ↦ by
  obtain ⟨ι, Y, hY, hn⟩ := exists_subspace
  exact hn (h (ι → Bool) inferInstance (CantorCubes.metacompactSpace_cp_cantorCube ι) Y hY)

end TopologyByExample.OpenProblems.Resolved.ClosedSubspaceMetacompact

end
