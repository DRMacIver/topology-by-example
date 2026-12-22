/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CorsonCompacta.Space
public import TopologyByExample.Theorems.CorsonPerfectlyNormal
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
import TopologyByExample.Theorems.Separation

/-!
# Point-countable compact levels from a Suslin double arrow

The binary version of the construction in `CorsonPerfectlyNormal` gives a compact
hereditarily Lindelöf space with an uncountable point-countable family of nonempty
clopen sets. The clopens distinguish every two points of the image.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.GruenhageKoszmider

open CorsonPerfectlyNormal.Construction

/-- Take the image of the closure of a left-separated sequence under clopen indicators. -/
theorem exists_layer_of_nonseparable {K : Type} [TopologicalSpace K] [CompactSpace K]
    [PerfectlyNormalSpace K] [ZeroDimensionalSpace K] (hK : ¬ SeparableSpace K) :
    ∃ L : Layer (Option OmegaOne), HereditarilyLindelofSpace L.Pt ∧
      (∀ a, (L.cone (some a)).Nonempty) ∧ ∀ x, {w | x ∈ L.cone w}.Countable := by
  classical
  choose V hv hx hs using fun a ↦
    exists_isClopen_mem_of_isOpen (isClosed_stage hK a).isOpen_compl (seq_notMem_stage hK a)
  let f : kernel hK → OmegaOne → Bool := fun x a ↦ (V a).boolIndicator x.val
  have hf : Continuous f :=
    continuous_pi fun a ↦ ((continuous_boolIndicator_iff_isClopen _).2 (hv a)).comp
      continuous_subtypeVal
  have : CompactSpace (kernel hK) := isCompact_iff_compactSpace.1 (isCompact_kernel hK)
  have : CompactSpace (range f) := isCompact_iff_compactSpace.1 (isCompact_range hf)
  have : PerfectlyNormalSpace (range f) := SuslinCantorCone.perfectlyNormalSpace_image
    hf.rangeFactorization rangeFactorization_surjective
  let W : Option OmegaOne → Set (range f)
    | none => univ
    | some a => {z | z.val a = true}
  have hw : ∀ w, IsClopen (W w) := by
    rintro (_ | a)
    · exact isClopen_univ
    · have hc : Continuous (fun z : range f ↦ z.val a) :=
        (continuous_apply a).comp continuous_subtypeVal
      exact (show IsClopen ({true} : Set Bool) from
        ⟨isClosed_singleton, isOpen_discrete _⟩).preimage hc
  have hsep : ∀ x y, (∀ w, x ∈ W w ↔ y ∈ W w) → x = y := by
    intro x y h
    refine Subtype.ext (funext fun a ↦ ?_)
    exact Bool.eq_iff_iff.mpr (h (some a))
  let L : Layer (Option OmegaOne) :=
    { Pt := range f, cone := W, clopen := hw, base := none, root := rfl, separates := hsep }
  refine ⟨L, hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
    (X := range f), fun a ↦ ?_, ?_⟩
  · let y : kernel hK := ⟨seq hK a, subset_closure (mem_range_self _)⟩
    exact ⟨⟨f y, mem_range_self _⟩, (mem_iff_boolIndicator _ _).1 (hx a)⟩
  · rintro ⟨_, y, rfl⟩
    obtain ⟨b, hb⟩ := exists_mem_stage hK y.property
    refine (((OmegaOne.countable_Iio b).image some).insert none).mono ?_
    rintro (_ | a) ha
    · exact Or.inl rfl
    · refine Or.inr ⟨a, ?_, rfl⟩
      by_contra hlt
      exact hs a ((mem_iff_boolIndicator _ _).2 ha) (stage_mono hK (not_lt.mp hlt) hb)

/-- The Suslin double arrow supplies a zero-dimensional nonseparable perfectly normal
compactum, hence a suitable compact level. -/
theorem exists_layer (hST : SuslinLine.ExistsBinarySouslinTree) :
    ∃ L : Layer (Option OmegaOne), HereditarilyLindelofSpace L.Pt ∧
      (∀ a, (L.cone (some a)).Nonempty) ∧ ∀ x, {w | x ∈ L.cone w}.Countable := by
  have := SuslinDoubleArrow.Conditional.compactSpace (h := hST)
  have := SuslinDoubleArrow.Conditional.t2Space (h := hST)
  have := SuslinDoubleArrow.Conditional.perfectlyNormalSpace (h := hST)
  have := SuslinDoubleArrow.Conditional.zeroDimensionalSpace (h := hST)
  exact exists_layer_of_nonseparable (SuslinDoubleArrow.Conditional.not_separableSpace (h := hST))

end TopologyByExample.GruenhageKoszmider
