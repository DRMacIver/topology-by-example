/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Patch
public import TopologyByExample.Theorems.ScottGames.ScottGame.Equivalence

/-!
# Compactness of the patch and games at every compact set

Use coherence and well-filteredness on the compact saturated sets
in an ultrafilter. On the negative side of the Scott question one
may ask for a win around every compact target simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame

open SequentialScott.Tokens

namespace Patch

variable {X : Type} [TopologicalSpace X]

theorem compact [CompactSpace X] [CoherentSpace X] [WellFilteredSpace X] :
    CompactSpace (Patch X) := by
  refine ⟨isCompact_iff_ultrafilter_le_nhds'.mpr fun f _ ↦ ?_⟩
  let F := {K : Set X | IsCompact K ∧ IsSaturated K ∧ val ⁻¹' K ∈ f}
  let D := {V : Set X | IsOpen V ∧ val ⁻¹' V ∉ f}
  have hn : F.Nonempty := ⟨univ, isCompact_univ,
    TopologyByExample.IsOpen.isSaturated isOpen_univ, univ_mem⟩
  have hd : DirectedOn (· ⊇ ·) F := by
    rintro K ⟨hk, hs, hf⟩ L ⟨hl, ht, hg⟩
    exact ⟨K ∩ L, ⟨CoherentSpace.isCompact_inter _ _ hk hs hl ht, hs.inter ht,
      inter_mem hf hg⟩, inter_subset_left, inter_subset_right⟩
  have h : ¬⋂₀ F ⊆ ⋃₀ D := by
    intro he
    obtain ⟨K, hk, hK⟩ := WellFilteredSpace.exists_subset_of_sInter_subset F hn hd
      (fun _ h ↦ ⟨h.1, h.2.1⟩) (⋃₀ D) (isOpen_sUnion fun _ h ↦ h.1) he
    have hc : K ⊆ ⋃ V : D, V.val := by simpa [sUnion_eq_biUnion] using hK
    obtain ⟨S, hs⟩ := hk.1.elim_finite_subcover (fun V : D ↦ V.val) (fun V ↦ V.property.1) hc
    have hb : ∀ᶠ p in (f : Filter (Patch X)), ∀ V ∈ S, p.val ∉ (V : D).val :=
      (eventually_all_finset S).mpr fun V _ ↦ Ultrafilter.eventually_not.mpr V.property.2
    have hf : ∀ᶠ p in (f : Filter (Patch X)), p.val ∈ K := hk.2.2
    obtain ⟨p, hp, hi⟩ := (hf.and hb).exists
    obtain ⟨i, hsi, he⟩ := mem_iUnion₂.mp (hs hp)
    exact hi i hsi he
  obtain ⟨x, hx, h'⟩ := not_subset.mp h
  refine ⟨mk x, mem_univ _, ?_⟩
  change Tendsto id (f : Filter (Patch X)) (𝓝 (mk x))
  refine tendsto (tendsto_nhds.mpr fun V ho hv ↦ ?_) fun K hk hs hm ↦
    Ultrafilter.eventually_not.mpr fun hf ↦ hm (mem_sInter.mp hx K ⟨hk, hs, hf⟩)
  exact show val ⁻¹' V ∈ f from by_contra fun hn ↦
    h' (mem_sUnion.mpr ⟨V, ⟨ho, hn⟩, hv⟩)

end Patch

/-- The neighbourhood player may be required to win at each compact
set as a target. This changes none of the negative answers. -/
def CompactTargets (X : Type) [TopologicalSpace X] :=
  ∀ K : Set X, IsCompact K → WinsAround K

theorem CompactTargets.wSpace {X : Type} [TopologicalSpace X] (h : CompactTargets X) :
    WSpace X := wSpace_iff.mpr fun _ ↦ h _ isCompact_singleton

theorem CoverFamilies.targets (H : CoverFamilies) : CompactTargets H.Space := by
  intro K hk
  refine (tests (X := H.Space) X.ht X.E open_height open_miss CoverFamilies.countable ?_).wins hk
  intro V ho x hx
  obtain ⟨s, F, hw, hs⟩ := basis ho hx
  exact ⟨s, F, hw.1, hw.2, fun _ hy he ↦ hs ⟨hy, he⟩⟩

theorem targets_iff :
    Sobriety ↔ ∀ (X : Type) [TopologicalSpace X] [DSpace X] [ScottTopologySpace X]
      [LocallyCompactSpace X], CompactTargets X → SoberSpace X := by
  constructor
  · intro h X _ _ _ _ ht
    have := ht.wSpace
    exact h X
  intro h
  apply equivalences.2.2.2.2.2.2.2.mpr
  rintro ⟨H⟩
  exact not_sober _ (h H.Space H.targets)

end TopologyByExample.ScottGame
