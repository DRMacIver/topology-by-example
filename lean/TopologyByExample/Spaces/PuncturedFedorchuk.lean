/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CoCompact
public import TopologyByExample.Spaces.CompactHausdorffFedorchuk
import Mathlib.Tactic.TypeStar

/-!
# Removing a point of Fedorchuk's compactum

A nonisolated point of a compact sequentially discrete Hausdorff space leaves
a noncompact countably compact space. Its compact-complement topology is
sequentially discrete as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample
open OrdinalCombinatorics
variable {X : Type*} [TopologicalSpace X] [T2Space X]

omit [T2Space X] in
/-- Deleting a point of a sequentially discrete compactum preserves countable compactness. -/
theorem countablyCompactSpace_puncture [CompactSpace X] [SequentiallyDiscreteSpace X] (p : X) :
    CountablyCompactSpace ({p}ᶜ : Set X) := by
  apply isCountablyCompact_iff_countablyCompactSpace.mp
  apply IsCountablyCompact.of_seq_clusterPt
  intro u hu
  have hn : ¬Tendsto u atTop (𝓝 p) := by
    intro ht
    obtain ⟨n, hn, he⟩ :=
      (hu.and (SequentiallyDiscreteSpace.eventually_eq_of_tendsto u p ht)).exists
    exact hn he
  rw [tendsto_nhds] at hn
  push Not at hn
  obtain ⟨U, ho, hp, h⟩ := hn
  have hf : ∃ᶠ n in atTop, u n ∈ Uᶜ := not_eventually.mp h
  obtain ⟨f, ht, hf⟩ := frequently_iff_seq_forall.mp hf
  obtain ⟨x, hx, hc⟩ := ho.isClosed_compl.isCompact.isCountablyCompact.seq_clusterPt
    (u ∘ f) (Eventually.of_forall hf)
  exact ⟨x, fun he ↦ hx (he.symm ▸ hp), hc.of_comp ht⟩

namespace CompactComplementCopy

/-- Local compactness and countable compactness place infinitely many terms of every
sequence in one compact set. This suffices to test sequential discreteness. -/
theorem sequentiallyDiscreteSpace_of_countablyCompact [SequentiallyDiscreteSpace X]
    [WeaklyLocallyCompactSpace X] [CountablyCompactSpace X] :
    SequentiallyDiscreteSpace (CompactComplementCopy X) where
  eventually_eq_of_tendsto u x hu := by
    by_contra h
    have hf : ∃ᶠ n in atTop, u n ≠ x := not_eventually.mp h
    obtain ⟨f, ht, hf⟩ := frequently_iff_seq_forall.mp hf
    obtain ⟨y, -, hy⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt
      (of.symm ∘ u ∘ f) (Eventually.of_forall fun _ ↦ mem_univ _)
    obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds y
    have hfreq : ∃ᶠ n in atTop, of.symm (u (f n)) ∈ K :=
      hy.frequently (p := (· ∈ K)) hn
    obtain ⟨g, hg, hK⟩ := frequently_iff_seq_forall.mp hfreq
    let L := insert (of.symm x) K
    have hx : x ∈ of '' L := ⟨_, mem_insert _ _, of.apply_symm_apply x⟩
    have hu' : Tendsto (u ∘ f ∘ g) atTop (𝓝[of '' L] x) :=
      tendsto_nhdsWithin_iff.mpr ⟨hu.comp (ht.comp hg), Eventually.of_forall fun n ↦
        ⟨_, mem_insert_of_mem _ (hK n), of.apply_symm_apply _⟩⟩
    obtain ⟨n, he⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
      ((continuousOn_symm (hk.insert _) x hx).tendsto.comp hu')).exists
    exact hf (g n) (of.symm.injective he)

theorem hereditarilySeparableSpace [HereditarilySeparableSpace X] :
    HereditarilySeparableSpace (CompactComplementCopy X) where
  out A := by
    let B := of ⁻¹' A
    have : SeparableSpace B := HereditarilySeparableSpace.out B
    let f : B → A := fun x ↦ ⟨of x, x.property⟩
    have hs : Function.Surjective f := by
      rintro ⟨x, hx⟩
      exact ⟨⟨of.symm x, by simpa [B]⟩, Subtype.ext (of.apply_symm_apply x)⟩
    exact hs.denseRange.separableSpace
      ((continuous_of.comp continuous_subtypeVal).subtype_mk _)

end CompactComplementCopy

namespace PuncturedFedorchuk
variable (d : Diamond)

theorem exists_point : ∃ p : Fedorchuk.Space d, ¬IsOpen {p} := by
  by_contra! h
  have : DiscreteTopology (Fedorchuk.Space d) := discreteTopology_iff_isOpen_singleton.mpr h
  exact Fedorchuk.not_finite d finite_of_compact_of_discrete

/-- A nonisolated point of the compactum. -/
def point := (exists_point d).choose

/-- Fedorchuk's compactum with a nonisolated point removed. -/
abbrev Space := ↥({point d}ᶜ : Set (Fedorchuk.Space d))

theorem t2Space : T2Space (Space d) := inferInstance

instance locallyCompactSpace : LocallyCompactSpace (Space d) :=
  isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal.locallyCompactSpace

theorem not_compactSpace : ¬CompactSpace (Space d) := by
  intro h
  exact (exists_point d).choose_spec
    (isClosed_compl_iff.mp (isCompact_iff_compactSpace.mpr h).isClosed)

instance sequentiallyDiscreteAmbient : SequentiallyDiscreteSpace (Fedorchuk.Space d) :=
  CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
    Fedorchuk.not_hasNontrivialConvergentSequence

instance countablyCompactSpace : CountablyCompactSpace (Space d) :=
  countablyCompactSpace_puncture (point d)

instance sequentiallyDiscreteSpace : SequentiallyDiscreteSpace (Space d) where
  eventually_eq_of_tendsto u x hu :=
    (SequentiallyDiscreteSpace.eventually_eq_of_tendsto (Subtype.val ∘ u) x.val
      (continuous_subtypeVal.continuousAt.tendsto.comp hu)).mono fun _ he ↦ Subtype.ext he

instance hereditarilySeparableSpace : HereditarilySeparableSpace (Space d) where
  out A := by
    have he : IsEmbedding (fun x : A ↦ x.val.val) :=
      IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
    exact (Homeomorph.separableSpace_iff he.toHomeomorph).mpr
      (HereditarilySeparableSpace.out _)

theorem countablyTightSpace : CountablyTightSpace (Space d) :=
  CompactHausdorff.hereditarilySeparable_countablyTight

/-- The same puncture with compact complements as nonempty open sets. -/
abbrev CoSpace := CompactComplementCopy (Space d)

theorem coCompactSpace : CompactSpace (CoSpace d) := inferInstance
theorem coLocallyCompactSpace : LocallyCompactSpace (CoSpace d) := inferInstance
theorem coCoherentSpace : CoherentSpace (CoSpace d) := inferInstance

theorem coSequentiallyDiscreteSpace : SequentiallyDiscreteSpace (CoSpace d) :=
  CompactComplementCopy.sequentiallyDiscreteSpace_of_countablyCompact

theorem coNot_kcSpace : ¬KCSpace (CoSpace d) :=
  CompactComplementCopy.not_kcSpace (not_compactSpace d)

theorem coCountablyTightSpace : CountablyTightSpace (CoSpace d) := by
  have : HereditarilySeparableSpace (CoSpace d) := CompactComplementCopy.hereditarilySeparableSpace
  exact CompactHausdorff.hereditarilySeparable_countablyTight

end PuncturedFedorchuk
end TopologyByExample
