/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Solutions.TbeOp0327

/-!
# Subgroups containing the sigma product

Finite supports suffice to meet basic open sets. The countable-support subgroup
is countably compact by the argument for 0327. Elements with just one nontrivial
coordinate give a discrete subspace witnessing the lower bound for weight.

This proof was developed with Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public section
namespace TopologyByExample.OpenProblems.Solutions.CriticalPowers
open Set Function Topology TopologicalSpace Cardinal
open TbeOp0327

/-- Density, strong pseudocompactness and weight from the sigma product. -/
theorem sigma_properties {ι B : Type} [CommGroup B] [TopologicalSpace B]
    [IsTopologicalGroup B] [CompactSpace B] [T2Space B] [Nontrivial B]
    (H : Subgroup (ι → B))
    (h : ∀ x : ι → B, (Function.mulSupport x).Countable → x ∈ H) :
    Dense (H : Set (ι → B)) ∧ QagtPartQ3.IsStronglyPseudocompactGroup H ∧
      PseudocompactSpace H ∧ #ι ≤ topWeight H := by
  classical
  let S := sigmaProduct ι B
  have hS : S ≤ H := fun {x} hx ↦ h x hx
  have hd : Dense (S : Set (ι → B)) := by
    intro x
    apply mem_closure_iff.mpr
    intro U hu hx
    obtain ⟨_, ⟨V, F, _, rfl⟩, hxF, hFU⟩ :=
      (isTopologicalBasis_pi fun _ : ι ↦
        isTopologicalBasis_opens (α := B)).mem_nhds_iff.mp (hu.mem_nhds hx)
    refine ⟨(F : Set ι).mulIndicator x, hFU ?_, F.countable_toSet.mono
      mulSupport_mulIndicator_subset⟩
    intro i hi
    rw [mulIndicator_of_mem hi]
    exact hxF i hi
  let A := S.comap H.subtype
  have he : Subtype.val '' (A : Set H) = (S : Set (ι → B)) := by
    ext x
    exact ⟨by rintro ⟨a, ha, rfl⟩; exact ha, fun hx ↦ ⟨⟨x, hS hx⟩, hx, rfl⟩⟩
  have ha : Dense (A : Set H) := by
    intro x
    rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image, he]
    exact hd _
  have hc : CountablyCompactSpace (A : Set H) := by
    rw [← isCountablyCompact_iff_countablyCompactSpace,
      Subtype.isCountablyCompact_iff, he, isCountablyCompact_iff_countablyCompactSpace]
    exact (inferInstance : CountablyCompactSpace (sigmaProduct ι B))
  refine ⟨hd.mono hS, ⟨inferInstance, inferInstance, A, ha, hc⟩, ⟨?_⟩, ?_⟩
  · intro f
    let g : C((A : Set H), ℝ) := ⟨fun a ↦ f a.val, f.continuous.comp continuous_subtypeVal⟩
    obtain ⟨⟨u, hu⟩, ⟨l, hl⟩⟩ := PseudocompactSpace.bddAbove_and_bddBelow_range g
    refine ⟨⟨u, ?_⟩, ⟨l, ?_⟩⟩
    · rintro _ ⟨x, rfl⟩
      exact ha.denseRange_subtypeVal.induction_on (p := fun x ↦ f x ≤ u) x
        (isClosed_le f.continuous continuous_const) fun a ↦ hu (mem_range_self a)
    · rintro _ ⟨x, rfl⟩
      exact ha.denseRange_subtypeVal.induction_on (p := fun x ↦ l ≤ f x) x
        (isClosed_le continuous_const f.continuous) fun a ↦ hl (mem_range_self a)
  · obtain ⟨b, hb⟩ := exists_ne (1 : B)
    let e (i : ι) : H := ⟨({i} : Set ι).mulIndicator (fun _ ↦ b),
      h _ ((countable_singleton i).mono mulSupport_mulIndicator_subset)⟩
    apply le_csInf
    · exact ⟨_, _, isTopologicalBasis_opens, rfl⟩
    rintro _ ⟨T, ht, rfl⟩
    have aux (i : ι) : ∃ W ∈ T, e i ∈ W ∧ W ⊆ {x : H | x.val i ≠ 1} := by
      apply ht.mem_nhds_iff.mp
      apply (isOpen_ne_fun ((continuous_apply i).comp continuous_subtypeVal)
        continuous_const).mem_nhds
      change ({i} : Set ι).mulIndicator (fun _ ↦ b) i ≠ 1
      rwa [mulIndicator_of_mem (mem_singleton i)]
    choose W hw hm hs using aux
    refine mk_le_of_injective (f := fun i ↦ (⟨W i, hw i⟩ : T)) ?_
    intro i j hij
    by_contra hne
    have heq : W i = W j := congrArg Subtype.val hij
    have hh := hs j (show e i ∈ W j by rw [← heq]; exact hm i)
    exact hh (mulIndicator_of_notMem (show j ∉ ({i} : Set ι) from Ne.symm hne) (fun _ ↦ b))

end TopologyByExample.OpenProblems.Solutions.CriticalPowers
