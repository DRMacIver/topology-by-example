/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Principle
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.Theorems.PointFamilies.Principle
import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers

/-!
# Compactness and sequentiality under CH and three free set principles

The principles hold together with CH in the ladder iteration. They imply sequentiality
of countably tight compacta and compactness of countably compact perfectly normal spaces.
The former implication also rules out noncompact locally compact countably compact
hereditarily separable spaces, by considering their one-point compactifications.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.ChFreePoints

open PearlTopologyProceedings1 SetTheoreticFlagship

/-- CH and the three point principles obtained in the same extension. -/
@[expose] def Hypotheses : Prop :=
  Cardinal.continuum.{0} = Cardinal.aleph 1 ∧ PointFamiliesFree ∧
    SplittingFarHasFreeSequence ∧ SeqCompactPointsFull

private theorem sequential (h : Hypotheses) (X : Type) [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [CountablyTightSpace X] : SequentialSpace X := by
  have : SeqCompactSpace X := seqCompactSpace_of_splittingFarHasFreeSequence h.2.2.1
  exact sequentialSpace_of_seqCompactPointsFull h.2.2.2

/-- TBE-OP-0048. CH holds, while every countably tight compact Hausdorff space is sequential. -/
theorem not_mooreMrowkaExample (h : Hypotheses) :
    ¬ PearlClassic6ChImpliesCompactCtNonSequential := by
  intro H
  obtain ⟨X, _, _, _, _, hn⟩ := H h.1
  exact hn (sequential h X)

/-- TBE-OP-0378. CH holds together with compactness of every perfectly normal
countably compact Hausdorff space. -/
theorem nyikos (h : Hypotheses) : NyikosChPerfectlyNormalCountablyCompact :=
  ⟨h.1, fun _ _ _ _ _ ↦ h.2.1.compactSpace⟩

/-- TBE-OP-0132. A space as in the question would be perfectly normal. -/
theorem no_ostaszewski (h : Hypotheses) : ¬ NyikosChOstaszewskiSpace := by
  intro H
  obtain ⟨X, _, _, _, _, hn, hloc, hd⟩ := H h.1
  choose U ho hu hc using hloc
  have hcompact {F : Set X} (hf : IsClosed F) (hc : F.Countable) : IsCompact F :=
    hc.isLindelof.isCompact hf.isCountablyCompact
  apply hn
  refine (nyikos h).2 X inferInstance
    { normal := ?_, closed_gdelta := ?_ } inferInstance
  · intro F G hf hg hfg
    rcases hd Fᶜ hf.isOpen_compl with hF | hF
    · exact (SeparatedNhds.of_isCompact_isClosed
        (hcompact hg (hF.mono hfg.subset_compl_left)) hf hfg.symm).symm
    · rw [compl_compl] at hF
      exact SeparatedNhds.of_isCompact_isClosed (hcompact hf hF) hg hfg
  · intro F hf
    rcases hd Fᶜ hf.isOpen_compl with hF | hF
    · simpa only [compl_compl] using hF.isGδ_compl
    rw [compl_compl] at hF
    let V := ⋃ x ∈ F, U x
    have hfv : F ⊆ V := fun x hx ↦ mem_iUnion₂.mpr ⟨x, hx, hu x⟩
    have hv : IsOpen V := isOpen_biUnion fun x _ ↦ ho x
    have hvc : V.Countable := hF.biUnion fun x _ ↦ hc x
    have he : V ∩ (V \ F)ᶜ = F := by grind
    exact he ▸ hv.isGδ.inter (hvc.mono sdiff_subset).isGδ_compl

/-- TBE-OP-1013. The original space is sequentially closed in its compactification, so
sequentiality there forces it to be compact. -/
theorem no_locallyCompactExample (h : Hypotheses) :
    ¬ PearlC35ChImpliesLocallyCompactCcHsNoncompact := by
  intro H
  obtain ⟨X, _, _, _, _, hs, hn⟩ := H h.1
  have : HereditarilySeparableSpace (OnePoint X) :=
    CompactHausdorff.onePoint_hereditarilySeparable_iff.mpr hs
  have : CountablyTightSpace (OnePoint X) := CompactHausdorff.hereditarilySeparable_countablyTight
  have : SequentialSpace (OnePoint X) := sequential h _
  let Y := ((↑) : X → OnePoint X) '' univ
  have hc : IsCountablyCompact Y := isClosed_univ.isCountablyCompact.image OnePoint.continuous_coe
  have hy : IsSeqClosed Y := by
    intro u y hu hy
    obtain ⟨z, hz, hz'⟩ := hc.seq_clusterPt u (Eventually.of_forall hu)
    have he : z = y := eq_of_nhds_neBot (ClusterPt.mono hz' hy)
    exact he ▸ hz
  exact hn ⟨(OnePoint.isClosed_image_coe.mp hy.isClosed).2⟩

end TopologyByExample.OpenProblems.Resolved.ChFreePoints
