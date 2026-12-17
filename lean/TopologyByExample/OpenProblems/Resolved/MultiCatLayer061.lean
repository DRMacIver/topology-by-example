/-
Copyright (c) 2026 Evgenii Pavlov, Deklan Webster, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Deklan Webster, Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer052
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer055
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ3Part02
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.Theorems.Consolidated.GeneralLayer025
public import TopologyByExample.Theorems.Consolidated.GeneralLayer029
public import TopologyByExample.Theorems.Consolidated.TreeLike
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.SparseTwin016
import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer061`

DAG-level domain-clustered bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: ColumnExamples.lean
section _Consolidated_001

/-!
# Pseudocompact and fixed point examples from column refinements

Use a column refinement of the rigid dendrite for the fixed point and rigidity
requirements. For total separation use the same construction over Cantor space.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.ColumnExamples

open ColumnRefinement FrontierMined

/-- TBE-OP-7350. Rigid, sequentially discrete, not metacompact. -/
public theorem op7350 : Curated100Frontier7350 := by
  obtain ⟨X, t, h, -, rigid⟩ := dendrite
  exact ⟨X, t, rigid, h.seqDiscrete, fun _ ↦ h.countMeta inferInstance⟩

/-- TBE-OP-7463. Rigid, sequentially discrete, not countably metacompact. -/
public theorem op7463 : Curated100Frontier7463 := by
  obtain ⟨X, t, h, -, rigid⟩ := dendrite
  exact ⟨X, t, rigid, h.seqDiscrete, h.countMeta⟩

/-- TBE-OP-7725. Pseudocompact, submetrizable, not second countable. -/
public theorem op7725 : Curated100Frontier7725 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, fun _ ↦ h.not_first inferInstance⟩

/-- TBE-OP-7747. Rigid, submetrizable, not countably metacompact. -/
public theorem op7747 : Curated100Frontier7747 := by
  obtain ⟨X, t, h, -, rigid⟩ := dendrite
  exact ⟨X, t, rigid, h.submetric, h.countMeta⟩

/-- TBE-OP-7798. Rigid, submetrizable, not metacompact. -/
public theorem op7798 : Curated100Frontier7798 := by
  obtain ⟨X, t, h, -, rigid⟩ := dendrite
  exact ⟨X, t, rigid, h.submetric, fun _ ↦ h.countMeta inferInstance⟩

/-- TBE-OP-7832. Pseudocompact, submetrizable, not Fréchet–Urysohn. -/
public theorem op7832 : Curated100Frontier7832 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, h.not_frechet⟩

/-- TBE-OP-7837. Pseudocompact, submetrizable, not first countable. -/
public theorem op7837 : Curated100Frontier7837 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, h.not_first⟩

/-- TBE-OP-7953. Pseudocompact, submetrizable, not radial. -/
public theorem op7953 : Curated100Frontier7953 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, h.not_radial⟩

/-- TBE-OP-7954. Pseudocompact, submetrizable, not sequential. -/
public theorem op7954 : Curated100Frontier7954 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, h.not_sequential⟩

/-- TBE-OP-8000. Pseudocompact, submetrizable, no σ-locally finite base. -/
public theorem op8000 : Curated100Frontier8000 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, fun _ ↦ h.not_first inferInstance⟩

/-- TBE-OP-8001. Pseudocompact, submetrizable, not hereditarily separable. -/
public theorem op8001 : Curated100Frontier8001 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  refine ⟨X, t, h.pseudo, h.submetric, fun hs ↦ h.not_separable ?_⟩
  have := hs.out Set.univ
  exact (Homeomorph.Set.univ X).surjective.denseRange.separableSpace
    (Homeomorph.Set.univ X).continuous

/-- TBE-OP-8147. Fixed-point property, Urysohn, not Baire. -/
public theorem op8147 : Curated100Frontier8147 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  have := h.submetric
  exact ⟨X, t, fixed, inferInstance, h.not_baire⟩

/-- TBE-OP-8156. Pseudocompact, submetrizable, not separable. -/
public theorem op8156 : Curated100Frontier8156 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, h.not_separable⟩

/-- TBE-OP-8170. Pseudocompact, submetrizable, not hereditarily Lindelöf. -/
public theorem op8170 : Curated100Frontier8170 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, fun _ ↦ h.lindelof inferInstance⟩

/-- TBE-OP-8179. Fixed-point property, functionally Hausdorff, not Baire. -/
public theorem op8179 : Curated100Frontier8179 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  have := h.submetric
  exact ⟨X, t, fixed, inferInstance, h.not_baire⟩

/-- TBE-OP-8284. Pseudocompact, submetrizable, uncountable tightness. -/
public theorem op8284 : Curated100Frontier8284 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, h.tight⟩

/-- TBE-OP-8309. Fixed-point property, submetrizable, not semiregular. -/
public theorem op8309 : Curated100Frontier8309 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.submetric, h.semi⟩

/-- TBE-OP-8323. Pseudocompact, submetrizable, not semiregular. -/
public theorem op8323 : Curated100Frontier8323 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, h.semi⟩

/-- TBE-OP-8324. Fixed-point property, Hausdorff, not Baire. -/
public theorem op8324 : Curated100Frontier8324 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  have := h.submetric
  exact ⟨X, t, fixed, inferInstance, h.not_baire⟩

/-- TBE-OP-8336. Pseudocompact, submetrizable, not Lindelöf. -/
public theorem op8336 : Curated100Frontier8336 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, h.lindelof⟩

/-- TBE-OP-8346. Pseudocompact, submetrizable, weight above $\mathfrak{c}$. -/
public theorem op8346 : Curated100Frontier8346 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, h.weight⟩

/-- TBE-OP-8350. Pseudocompact, submetrizable, not metacompact. -/
public theorem op8350 : Curated100Frontier8350 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, fun _ ↦ h.countMeta inferInstance⟩

/-- TBE-OP-8506. Fixed-point property, not Baire, not strongly connected. -/
public theorem op8506 : Curated100Frontier8506 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.not_baire, h.not_strong⟩

/-- TBE-OP-8508. Pseudocompact, submetrizable, uncountably many disjoint nonempty opens. -/
public theorem op8508 : Curated100Frontier8508 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, h.ccc⟩

/-- TBE-OP-8509. Pseudocompact, submetrizable, not countably metacompact. -/
public theorem op8509 : Curated100Frontier8509 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, h.countMeta⟩

/-- TBE-OP-8603. Fixed-point property, Urysohn, meagre. -/
public theorem op8603 : Curated100Frontier8603 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  have := h.submetric
  exact ⟨X, t, fixed, inferInstance, fun hn ↦ hn h.meagre⟩

/-- TBE-OP-8651. Fixed-point property, functionally Hausdorff, meagre. -/
public theorem op8651 : Curated100Frontier8651 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  have := h.submetric
  exact ⟨X, t, fixed, inferInstance, fun hn ↦ hn h.meagre⟩

/-- TBE-OP-8706. Fixed-point property, submetrizable, not countably metacompact. -/
public theorem op8706 : Curated100Frontier8706 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.submetric, h.countMeta⟩

/-- TBE-OP-8716. Rigid, uncountably many disjoint nonempty opens, not countably metacompact. -/
public theorem op8716 : Curated100Frontier8716 := by
  obtain ⟨X, t, h, -, rigid⟩ := dendrite
  exact ⟨X, t, rigid, h.ccc, h.countMeta⟩

/-- TBE-OP-8766. Fixed-point property, functionally Hausdorff, not semiregular. -/
public theorem op8766 : Curated100Frontier8766 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  have := h.submetric
  exact ⟨X, t, fixed, inferInstance, h.semi⟩

/-- TBE-OP-8803. Fixed-point property, Hausdorff, meagre. -/
public theorem op8803 : Curated100Frontier8803 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  have := h.submetric
  exact ⟨X, t, fixed, inferInstance, fun hn ↦ hn h.meagre⟩

/-- TBE-OP-8823. Rigid, uncountably many disjoint nonempty opens, not countably paracompact. -/
public theorem op8823 : Curated100Frontier8823 := by
  obtain ⟨X, t, h, -, rigid⟩ := dendrite
  exact ⟨X, t, rigid, h.ccc, fun _ ↦ h.countMeta inferInstance⟩

/-- TBE-OP-8824. Rigid, uncountably many disjoint nonempty opens, not metacompact. -/
public theorem op8824 : Curated100Frontier8824 := by
  obtain ⟨X, t, h, -, rigid⟩ := dendrite
  exact ⟨X, t, rigid, h.ccc, fun _ ↦ h.countMeta inferInstance⟩

/-- TBE-OP-8863. Fixed-point property, functionally Hausdorff, not countably metacompact. -/
public theorem op8863 : Curated100Frontier8863 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  have := h.submetric
  exact ⟨X, t, fixed, inferInstance, h.countMeta⟩

/-- TBE-OP-8932. Fixed-point property, Urysohn, not countably metacompact. -/
public theorem op8932 : Curated100Frontier8932 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  have := h.submetric
  exact ⟨X, t, fixed, inferInstance, h.countMeta⟩

/-- TBE-OP-8989. Rigid, not countably metacompact, meagre. -/
public theorem op8989 : Curated100Frontier8989 := by
  obtain ⟨X, t, h, -, rigid⟩ := dendrite
  exact ⟨X, t, rigid, h.countMeta, fun hn ↦ hn h.meagre⟩

/-- TBE-OP-9034. Fixed-point property, meagre, not strongly connected. -/
public theorem op9034 : Curated100Frontier9034 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, fun hn ↦ hn h.meagre, h.not_strong⟩

/-- TBE-OP-9064. Fixed-point property, submetrizable, meagre. -/
public theorem op9064 : Curated100Frontier9064 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.submetric, fun hn ↦ hn h.meagre⟩

/-- TBE-OP-9163. Fixed-point property, Hausdorff, not countably metacompact. -/
public theorem op9163 : Curated100Frontier9163 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  have := h.submetric
  exact ⟨X, t, fixed, inferInstance, h.countMeta⟩

/-- TBE-OP-9252. Pseudocompact, submetrizable, not Baire. -/
public theorem op9252 : Curated100Frontier9252 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, h.not_baire⟩

/-- TBE-OP-9300. Fixed-point property, Urysohn, not semiregular. -/
public theorem op9300 : Curated100Frontier9300 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  have := h.submetric
  exact ⟨X, t, fixed, inferInstance, h.semi⟩

/-- TBE-OP-9427. Pseudocompact, submetrizable, not σ-compact. -/
public theorem op9427 : Curated100Frontier9427 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, fun _ ↦ h.lindelof inferInstance⟩

/-- TBE-OP-9616. Fixed-point property, sequentially discrete, not strongly connected. -/
public theorem op9616 : Curated100Frontier9616 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.seqDiscrete, h.not_strong⟩

/-- TBE-OP-9643. Cardinality equal to $\mathfrak{c}$, submetrizable, weight above
$\mathfrak{c}$. -/
public theorem op9643 : Curated100Frontier9643 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.card, h.submetric, h.weight⟩

/-- TBE-OP-9647. Fixed-point property, submetrizable, no σ-locally finite base. -/
public theorem op9647 : Curated100Frontier9647 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.submetric, fun _ ↦ h.not_first inferInstance⟩

/-- TBE-OP-9688. Fixed-point property, submetrizable, not Fréchet–Urysohn. -/
public theorem op9688 : Curated100Frontier9688 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.submetric, h.not_frechet⟩

/-- TBE-OP-9704. Fixed-point property, submetrizable, not Baire. -/
public theorem op9704 : Curated100Frontier9704 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.submetric, h.not_baire⟩

/-- TBE-OP-9726. Fixed-point property, submetrizable, not first countable. -/
public theorem op9726 : Curated100Frontier9726 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.submetric, h.not_first⟩

/-- TBE-OP-9756. Functionally Hausdorff, pseudocompact, not Baire. -/
public theorem op9756 : Curated100Frontier9756 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  have := h.submetric
  exact ⟨X, t, inferInstance, h.pseudo, h.not_baire⟩

/-- TBE-OP-9757. Pseudocompact, totally disconnected, not Baire. -/
public theorem op9757 : Curated100Frontier9757 := by
  obtain ⟨X, t, h, sep⟩ := cantor
  exact ⟨X, t, h.pseudo, inferInstance, h.not_baire⟩

/-- TBE-OP-9813. Fixed-point property, submetrizable, uncountable tightness. -/
public theorem op9813 : Curated100Frontier9813 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.submetric, h.tight⟩

/-- TBE-OP-9856. Fixed-point property, submetrizable, not metacompact. -/
public theorem op9856 : Curated100Frontier9856 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.submetric, fun _ ↦ h.countMeta inferInstance⟩

/-- TBE-OP-9857. Fixed-point property, submetrizable, not sequential. -/
public theorem op9857 : Curated100Frontier9857 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.submetric, h.not_sequential⟩

/-- TBE-OP-9875. Rigid, not Baire, not countably metacompact. -/
public theorem op9875 : Curated100Frontier9875 := by
  obtain ⟨X, t, h, -, rigid⟩ := dendrite
  exact ⟨X, t, rigid, h.not_baire, h.countMeta⟩

/-- TBE-OP-10088. Fixed-point property, Hausdorff, not semiregular. -/
public theorem op10088 : Curated100Frontier10088 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  have := h.submetric
  exact ⟨X, t, fixed, inferInstance, h.semi⟩

/-- TBE-OP-10120. Pseudocompact, totally separated, not Baire. -/
public theorem op10120 : Curated100Frontier10120 := by
  obtain ⟨X, t, h, sep⟩ := cantor
  exact ⟨X, t, h.pseudo, sep, h.not_baire⟩

/-- TBE-OP-10175. Functionally Hausdorff, pseudocompact, not countably metacompact. -/
public theorem op10175 : Curated100Frontier10175 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  have := h.submetric
  exact ⟨X, t, inferInstance, h.pseudo, h.countMeta⟩

/-- TBE-OP-10176. Pseudocompact, totally separated, not countably metacompact. -/
public theorem op10176 : Curated100Frontier10176 := by
  obtain ⟨X, t, h, sep⟩ := cantor
  exact ⟨X, t, h.pseudo, sep, h.countMeta⟩

/-- TBE-OP-10207. Cardinality equal to $\mathfrak{c}$, rigid, weight above $\mathfrak{c}$. -/
public theorem op10207 : Curated100Frontier10207 := by
  obtain ⟨X, t, h, -, rigid⟩ := dendrite
  exact ⟨X, t, h.card, rigid, h.weight⟩

/-- TBE-OP-10219. Fixed-point property, no nontrivial convergent sequence, not strongly
connected. -/
public theorem op10219 : Curated100Frontier10219 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  have := h.anti
  exact ⟨X, t, fixed, not_hasNontrivialConvergentSequence_of_anticompactSpace, h.not_strong⟩

/-- TBE-OP-10224. Fixed-point property, submetrizable, not radial. -/
public theorem op10224 : Curated100Frontier10224 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.submetric, h.not_radial⟩

/-- TBE-OP-10531. Pseudocompact, totally disconnected, not countably metacompact. -/
public theorem op10531 : Curated100Frontier10531 := by
  obtain ⟨X, t, h, sep⟩ := cantor
  exact ⟨X, t, h.pseudo, inferInstance, h.countMeta⟩

/-- TBE-OP-10593. Fixed-point property, not semiregular, not strongly connected. -/
public theorem op10593 : Curated100Frontier10593 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.semi, h.not_strong⟩

/-- TBE-OP-10615. Fixed-point property, not Baire, not metacompact. -/
public theorem op10615 : Curated100Frontier10615 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.not_baire, fun _ ↦ h.countMeta inferInstance⟩

/-- TBE-OP-10632. Rigid, uncountably many disjoint nonempty opens, not semiregular. -/
public theorem op10632 : Curated100Frontier10632 := by
  obtain ⟨X, t, h, -, rigid⟩ := dendrite
  exact ⟨X, t, rigid, h.ccc, h.semi⟩

/-- TBE-OP-10635. Fixed-point property, not countably metacompact, meagre. -/
public theorem op10635 : Curated100Frontier10635 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.countMeta, fun hn ↦ hn h.meagre⟩

/-- TBE-OP-10733. Cardinality equal to $\mathfrak{c}$, sequentially discrete, weight above
$\mathfrak{c}$. -/
public theorem op10733 : Curated100Frontier10733 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.card, h.seqDiscrete, h.weight⟩

/-- TBE-OP-10734. Cardinality equal to $\mathfrak{c}$, no nontrivial convergent sequence,
weight above $\mathfrak{c}$. -/
public theorem op10734 : Curated100Frontier10734 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  have := h.anti
  exact ⟨X, t, h.card, not_hasNontrivialConvergentSequence_of_anticompactSpace, h.weight⟩

/-- TBE-OP-10817. Anticompact, fixed-point property, not strongly connected. -/
public theorem op10817 : Curated100Frontier10817 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, h.anti, fixed, h.not_strong⟩

/-- TBE-OP-10849. Fixed-point property, not metacompact, meagre. -/
public theorem op10849 : Curated100Frontier10849 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, fun _ ↦ h.countMeta inferInstance, fun hn ↦ hn h.meagre⟩

/-- TBE-OP-10880. Fixed-point property, not Baire, not countably metacompact. -/
public theorem op10880 : Curated100Frontier10880 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.not_baire, h.countMeta⟩

/-- TBE-OP-10924. Anticompact, cardinality equal to $\mathfrak{c}$, weight above
$\mathfrak{c}$. -/
public theorem op10924 : Curated100Frontier10924 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.anti, h.card, h.weight⟩

end TopologyByExample.OpenProblems.Solutions.ColumnExamples

end _Consolidated_001

-- Source: InitialSegmentCantor/Cases.lean
section _Consolidated_002

/-!
# Catalogue applications of a refined well-ordered Cantor subspace

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor

open FrontierMined

private theorem has_t2 : T2Space InitialFacts.Space := by
  have := InitialFacts.has_totallySeparated
  exact inferInstance

private theorem has_kcSquare : KCSquare InitialFacts.Space := by
  have := has_t2
  exact kcSquare_of_t2Space

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace InitialFacts.Space) := by
  intro h
  apply InitialFacts.no_lindelof
  exact inferInstance

private theorem has_urysohn : T25Space InitialFacts.Space := by
  have := InitialFacts.has_totallySeparated
  exact inferInstance

private theorem has_functionallyHausdorff : FunctionallyHausdorffSpace InitialFacts.Space := by
  have := InitialFacts.has_totallySeparated
  exact inferInstance

private theorem has_kcSpace : KCSpace InitialFacts.Space := by
  have := has_t2
  exact kcSpace_of_t2Space

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace InitialFacts.Space := by
  have := has_kcSpace
  exact uniqueSequentialLimitsSpace_of_kcSpace

private theorem has_t1 : T1Space InitialFacts.Space := by
  have := has_t2
  exact inferInstance

private theorem has_totallyDisconnected : TotallyDisconnectedSpace InitialFacts.Space := by
  have := InitialFacts.has_totallySeparated
  exact inferInstance

private theorem has_totallyPathDisconnected : TotallyPathDisconnectedSpace InitialFacts.Space := by
  have := has_totallyDisconnected
  exact inferInstance

private theorem has_hasCountableDispersionSet : HasCountableDispersionSet InitialFacts.Space := by
  have := has_totallyDisconnected
  exact inferInstance

/-- TBE-OP-7673 follows from the Cantor subspace refined by initial segments. -/
theorem op7673 : Curated100Frontier7673 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_kcSquare,
    no_hereditarilyLindelof⟩

/-- TBE-OP-7681 follows from the Cantor subspace refined by initial segments. -/
theorem op7681 : Curated100Frontier7681 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_t2,
    no_hereditarilyLindelof⟩

/-- TBE-OP-7694 follows from the Cantor subspace refined by initial segments. -/
theorem op7694 : Curated100Frontier7694 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_urysohn,
    no_hereditarilyLindelof⟩

/-- TBE-OP-7705 follows from the Cantor subspace refined by initial segments. -/
theorem op7705 : Curated100Frontier7705 :=
  ⟨InitialFacts.Space, inferInstance, has_functionallyHausdorff,
    InitialFacts.has_hereditarilySeparable, no_hereditarilyLindelof⟩

/-- TBE-OP-7797 follows from the Cantor subspace refined by initial segments. -/
theorem op7797 : Curated100Frontier7797 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    has_uniqueSequentialLimits, no_hereditarilyLindelof⟩

/-- TBE-OP-7817 follows from the Cantor subspace refined by initial segments. -/
theorem op7817 : Curated100Frontier7817 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_kcSpace,
    no_hereditarilyLindelof⟩

/-- TBE-OP-7882 follows from the Cantor subspace refined by initial segments. -/
theorem op7882 : Curated100Frontier7882 :=
  ⟨InitialFacts.Space, inferInstance, has_functionallyHausdorff,
    InitialFacts.has_hereditarilySeparable, InitialFacts.no_lindelof⟩

/-- TBE-OP-7911 follows from the Cantor subspace refined by initial segments. -/
theorem op7911 : Curated100Frontier7911 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_t1,
    no_hereditarilyLindelof⟩

/-- TBE-OP-8030 follows from the Cantor subspace refined by initial segments. -/
theorem op8030 : Curated100Frontier8030 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_kcSpace,
    InitialFacts.no_lindelof⟩

/-- TBE-OP-8038 follows from the Cantor subspace refined by initial segments. -/
theorem op8038 : Curated100Frontier8038 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_kcSquare,
    InitialFacts.no_lindelof⟩

/-- TBE-OP-8055 follows from the Cantor subspace refined by initial segments. -/
theorem op8055 : Curated100Frontier8055 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_t2,
    InitialFacts.no_lindelof⟩

/-- TBE-OP-8056 follows from the Cantor subspace refined by initial segments. -/
theorem op8056 : Curated100Frontier8056 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_urysohn,
    InitialFacts.no_lindelof⟩

/-- TBE-OP-8155 follows from the Cantor subspace refined by initial segments. -/
theorem op8155 : Curated100Frontier8155 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_t1,
    InitialFacts.no_lindelof⟩

/-- TBE-OP-8189 follows from the Cantor subspace refined by initial segments. -/
theorem op8189 : Curated100Frontier8189 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    has_uniqueSequentialLimits, InitialFacts.no_lindelof⟩

/-- TBE-OP-8280 follows from the Cantor subspace refined by initial segments. -/
theorem op8280 : Curated100Frontier8280 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    InitialFacts.has_totallySeparated, InitialFacts.no_lindelof⟩

/-- TBE-OP-8727 follows from the Cantor subspace refined by initial segments. -/
theorem op8727 : Curated100Frontier8727 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    InitialFacts.has_submetrizable, InitialFacts.no_lindelof⟩

/-- TBE-OP-8745 follows from the Cantor subspace refined by initial segments. -/
theorem op8745 : Curated100Frontier8745 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    has_totallyDisconnected, InitialFacts.no_lindelof⟩

/-- TBE-OP-8779 follows from the Cantor subspace refined by initial segments. -/
theorem op8779 : Curated100Frontier8779 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    InitialFacts.has_totallySeparated, no_hereditarilyLindelof⟩

/-- TBE-OP-9455 follows from the Cantor subspace refined by initial segments. -/
theorem op9455 : Curated100Frontier9455 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    has_totallyDisconnected, no_hereditarilyLindelof⟩

/-- TBE-OP-9527 follows from the Cantor subspace refined by initial segments. -/
theorem op9527 : Curated100Frontier9527 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    has_totallyDisconnected, InitialFacts.no_metacompact⟩

/-- TBE-OP-9595 follows from the Cantor subspace refined by initial segments. -/
theorem op9595 : Curated100Frontier9595 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    InitialFacts.has_submetrizable, no_hereditarilyLindelof⟩

/-- TBE-OP-9596 follows from the Cantor subspace refined by initial segments. -/
theorem op9596 : Curated100Frontier9596 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    has_totallyPathDisconnected, no_hereditarilyLindelof⟩

/-- TBE-OP-9696 follows from the Cantor subspace refined by initial segments. -/
theorem op9696 : Curated100Frontier9696 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    has_totallyPathDisconnected, InitialFacts.no_lindelof⟩

/-- TBE-OP-9797 follows from the Cantor subspace refined by initial segments. -/
theorem op9797 : Curated100Frontier9797 :=
  ⟨InitialFacts.Space, inferInstance, has_hasCountableDispersionSet,
    InitialFacts.has_hereditarilySeparable, no_hereditarilyLindelof⟩

/-- TBE-OP-10028 follows from the Cantor subspace refined by initial segments. -/
theorem op10028 : Curated100Frontier10028 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    InitialFacts.has_totallySeparated, InitialFacts.no_metacompact⟩

/-- TBE-OP-10321 follows from the Cantor subspace refined by initial segments. -/
theorem op10321 : Curated100Frontier10321 :=
  ⟨InitialFacts.Space, inferInstance, has_hasCountableDispersionSet,
    InitialFacts.has_hereditarilySeparable, InitialFacts.no_lindelof⟩

end TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor

end

end _Consolidated_002

-- Source: PolTypical.lean
section _Consolidated_003

/-!
# Typical interval functions on the domain of a light map

For a light map of compact Hausdorff spaces, a comeagre set of continuous functions
to the interval take each fiber to a zero-dimensional set. Finite images on each fiber
are sufficient for density. A compact subset of the real line has dimension zero if
it contains no nondegenerate closed interval.

This proves TBE-OP-2091, the category version of Pol's question, without a dimension
hypothesis on the target.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.PolTypical

private theorem dim_zero_of_no_interval {K : Set unitInterval} (hc : IsCompact K)
    (h : ∀ a b : ℝ, a < b → ¬ Icc a b ⊆ Subtype.val '' K) :
    SmallInductiveDimLe 0 K := by
  have ht : IsTotallyDisconnected (Subtype.val '' K : Set ℝ) := by
    intro S hS hpre x hx y hy
    have hord := isPreconnected_iff_ordConnected.mp hpre
    rcases lt_trichotomy x y with hlt | heq | hgt
    · exact (h x y hlt ((hord.out hx hy).trans hS)).elim
    · exact heq
    · exact (h y x hgt ((hord.out hy hx).trans hS)).elim
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc
  have : TotallyDisconnectedSpace K :=
    totallyDisconnectedSpace_subtype_iff.mpr (IsEmbedding.subtypeVal.isTotallyDisconnected ht)
  intro x U hU hx
  obtain ⟨V, hV, hxV, hVU⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open hx hU
  change IsClopen V at hV
  exact ⟨V, hV.isOpen, hxV, hVU, hV.frontier_eq⟩

/-- For light maps between compact Hausdorff spaces, a comeagre set of functions
send all fibers to zero-dimensional sets. -/
theorem comeager_zero_dim {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [T2Space X] [CompactSpace Y] [T2Space Y] {f : X → Y} (hf : IsLightMap f) :
    IsMeagre ({u : C(X, unitInterval) |
      ∀ y : Y, SmallInductiveDimLe 0 (u '' (f ⁻¹' {y}))}ᶜ) := by
  have hd (y : Y) : CoveringDimLe 0 ↥(f ⁻¹' {y}) := by
    have : CompactSpace ↥(f ⁻¹' {y}) :=
      isCompact_iff_compactSpace.mp (isClosed_singleton.preimage hf.1).isCompact
    have := hf.2 y
    exact TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
      PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero
  apply (PolResidual.comeager_no_interval hf.1 (PolLight.dense_interval hf.1 hd)).mono
  apply compl_subset_compl.mpr
  intro u hu y
  refine dim_zero_of_no_interval ((isClosed_singleton.preimage hf.1).isCompact.image
    u.continuous) ?_
  rw [image_image]
  exact hu y

/-- TBE-OP-2091 is the compact metrizable case. -/
theorem proved : RecentProgress2.PolTorunczykLightMapTypicalRealFunctionZeroDimFiberImages := by
  intro X Y _ _ f _ _ _ _ hf
  exact comeager_zero_dim hf

end TopologyByExample.OpenProblems.Solutions.PolTypical

end

end _Consolidated_003

-- Source: ScottBool/Basic.lean
section _Consolidated_004

/-!
# Complete Boolean algebras with a countable vanishing base have non-sober Scott squares

Following Xi, Shen and Zhao (*The complete Boolean algebra of regular open subsets in the real
line is not sober*, arXiv:2608.00408, preprint, Section 3), a complete Boolean algebra `B` has
the *countable vanishing-base property* (`HasCountableVanishingBase`) if there are nonzero
elements `g₀, g₁, …`, below every nonzero element of `B` some `gₙ`, and below each `gₙ` a
decreasing sequence of nonzero elements with meet `0`.

* `exists_mem_compl_mem` (their Theorem 3.3): in such an algebra, any two nonempty Scott-open sets
  `U`, `V` contain complementary elements `u ∈ U`, `uᶜ ∈ V`.
* `scottClosed_diag` (Proposition 3.4): in any complete Boolean algebra `B`, the set
  `Δ = {(p, q) | p ⊓ q = ⊥}` is Scott closed in `B × B`.
* `ordIrred_diag` (Theorem 3.5): if `B` has the vanishing-base property, `Δ` is irreducible.
* `exists_not_le_of_mem_diag` (Proposition 3.6): if `B` is nontrivial, `Δ` has no greatest
  element, so it is not the closure of a point.
* `not_isSoberSpace_of_orderIso`: hence every poset order isomorphic to `B × B`, with any
  topology satisfying the catalogue's definition of the Scott topology, is not sober.

The proofs follow the paper. In Theorem 3.3 we work with the complements `cₙ = bₙᶜ` of the
paper's sequence `bₙ`, which lie in `U` itself, so the dual Scott topology is not needed.

The arXiv version (v1) of the paper of Xi, Shen and Zhao was read directly in writing this file.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.ScottBool

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.TbeOp0221

section Algebra

variable {B : Type*} [CompleteBooleanAlgebra B]

/-- The countable vanishing-base property of a complete Boolean algebra (Xi–Shen–Zhao,
Definition 3.1): a sequence `g` of nonzero elements, order dense among the nonzero elements,
with a decreasing sequence of nonzero elements below each `g n` whose meet is `⊥`. -/
def HasCountableVanishingBase (B : Type*) [CompleteBooleanAlgebra B] : Prop :=
  ∃ g : ℕ → B, (∀ n, g n ≠ ⊥) ∧ (∀ b, b ≠ ⊥ → ∃ n, g n ≤ b) ∧
    ∀ n, ∃ a : ℕ → B, Antitone a ∧ (∀ j, a j ≠ ⊥) ∧ (∀ j, a j ≤ g n) ∧ ⨅ j, a j = ⊥

/-- Meeting with a fixed element preserves least upper bounds. -/
theorem isLUB_inf_image {d : Set B} {s : B} (hs : IsLUB d s) (p : B) :
    IsLUB ((p ⊓ ·) '' d) (p ⊓ s) := by
  rw [← hs.sSup_eq, inf_sSup_eq, ← sSup_image]
  exact isLUB_sSup _

/-- One step of the recursion of Theorem 3.3: if `c` lies in a Scott-open set `U` and `a` is a
decreasing sequence with meet `⊥`, then some `c ⊓ (a j)ᶜ` lies in `U`. -/
theorem exists_inf_compl_mem {U : Set B} (hU : DirSupInacc U) {c : B} (hc : c ∈ U)
    {a : ℕ → B} (ha : Antitone a) (ha0 : ⨅ j, a j = ⊥) : ∃ j, c ⊓ (a j)ᶜ ∈ U := by
  have hmono : Monotone fun j ↦ c ⊓ (a j)ᶜ := fun i j hij ↦
    inf_le_inf_left c (compl_le_compl (ha hij))
  have hlub : IsLUB (range fun j ↦ c ⊓ (a j)ᶜ) c := by
    have hsup : (⨆ j, c ⊓ (a j)ᶜ) = c := by
      rw [← inf_iSup_eq, ← compl_iInf, ha0, compl_bot, inf_top_eq]
    have := isLUB_iSup (f := fun j ↦ c ⊓ (a j)ᶜ)
    rwa [hsup] at this
  obtain ⟨_, ⟨j, rfl⟩, hj⟩ := hU (range_nonempty _) (directedOn_range.2 hmono.directed_le)
    hlub hc
  exact ⟨j, hj⟩

/-- **Xi–Shen–Zhao, Theorem 3.3.** In a complete Boolean algebra with the countable
vanishing-base property, any two nonempty Scott-open sets contain complementary elements. -/
theorem exists_mem_compl_mem (hB : HasCountableVanishingBase B) {U V : Set B}
    (hU : IsUpperSet U) (hU' : DirSupInacc U) (hUne : U.Nonempty)
    (hV : IsUpperSet V) (hV' : DirSupInacc V) (hVne : V.Nonempty) :
    ∃ u ∈ U, uᶜ ∈ V := by
  obtain ⟨g, -, hgd, ha⟩ := hB
  choose a ha_anti ha_ne ha_le ha_inf using ha
  have htopU : (⊤ : B) ∈ U := by
    obtain ⟨x, hx⟩ := hUne; exact hU le_top hx
  have htopV : (⊤ : B) ∈ V := by
    obtain ⟨x, hx⟩ := hVne; exact hV le_top hx
  have step : ∀ n, ∀ c : B, c ∈ U → ∃ j, c ⊓ (a n j)ᶜ ∈ U := fun n c hc ↦
    exists_inf_compl_mem hU' hc (ha_anti n) (ha_inf n)
  choose J hJ using step
  -- the decreasing sequence `c n` of elements of `U` (complements of the paper's `bₙ`)
  let c : ℕ → {x : B // x ∈ U} := fun n ↦ Nat.rec ⟨⊤, htopU⟩
    (fun n x ↦ ⟨x.val ⊓ (a n (J n x.val x.prop))ᶜ, hJ n x.val x.prop⟩) n
  have hc_succ : ∀ n, (c (n + 1)).val = (c n).val ⊓ (a n (J n (c n).val (c n).prop))ᶜ :=
    fun _ ↦ rfl
  have hc_anti : Antitone fun n ↦ (c n).val := antitone_nat_of_succ_le fun n ↦ by
    rw [hc_succ]; exact inf_le_left
  have hinf : ⨅ n, (c n).val = ⊥ := by
    by_contra hne
    obtain ⟨m, hm⟩ := hgd _ hne
    set j := J m (c m).val (c m).prop
    have h1 : a m j ≤ (c (m + 1)).val :=
      (ha_le m j).trans (hm.trans (iInf_le (fun n ↦ (c n).val) (m + 1)))
    have h2 : (c (m + 1)).val ≤ (a m j)ᶜ := by rw [hc_succ]; exact inf_le_right
    exact ha_ne m j (le_compl_self.1 (h1.trans h2))
  have hmono : Monotone fun n ↦ (c n).valᶜ := fun i j hij ↦ compl_le_compl (hc_anti hij)
  have hlub : IsLUB (range fun n ↦ (c n).valᶜ) ⊤ := by
    have : (⨆ n, (c n).valᶜ) = ⊤ := by rw [← compl_iInf, hinf, compl_bot]
    rw [← this]
    exact isLUB_iSup
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hV' (range_nonempty _) (directedOn_range.2 hmono.directed_le)
    hlub htopV
  exact ⟨(c n).val, (c n).prop, hn⟩

/-- The antidiagonal-type set `Δ = {(p, q) | p ⊓ q = ⊥}` of `B × B`. -/
def diag (B : Type*) [CompleteBooleanAlgebra B] : Set (B × B) := {x | x.fst ⊓ x.snd = ⊥}

theorem mem_diag {x : B × B} : x ∈ diag B ↔ x.fst ⊓ x.snd = ⊥ := Iff.rfl

theorem isLowerSet_diag : IsLowerSet (diag B) := fun _ _ hxy hy ↦
  le_bot_iff.1 ((inf_le_inf hxy.1 hxy.2).trans (le_of_eq hy))

/-- `Δ` is closed under existing directed suprema. -/
theorem dirSupClosed_diag : DirSupClosed (diag B) := by
  intro d hd hne hdir a ha
  have ha' := isLUB_prod.1 ha
  have h1 : a.fst = ⨆ x ∈ d, x.fst := by rw [← ha'.1.sSup_eq, sSup_image]
  have h2 : a.snd = ⨆ x ∈ d, x.snd := by rw [← ha'.2.sSup_eq, sSup_image]
  rw [mem_diag, h1, h2, iSup₂_inf_eq, ← le_bot_iff]
  refine iSup₂_le fun x hx ↦ ?_
  rw [inf_iSup₂_eq]
  refine iSup₂_le fun y hy ↦ ?_
  obtain ⟨z, hz, hxz, hyz⟩ := hdir x hx y hy
  exact (inf_le_inf hxz.1 hyz.2).trans (le_of_eq (hd hz))

end Algebra

variable {B : Type} [CompleteBooleanAlgebra B]

/-- **Xi–Shen–Zhao, Proposition 3.4.** `Δ` is Scott closed in `B × B`. -/
theorem scottClosed_diag : ScottClosed (diag B) := ⟨isLowerSet_diag, dirSupClosed_diag⟩

/-- For a Scott-closed `F ⊆ B × B` and `p q : B`, the set of `t` with `(p ⊓ t, q ⊓ t) ∉ F` is
Scott open (the map `t ↦ (p ⊓ t, q ⊓ t)` is Scott continuous). -/
theorem scottOpen_preimage {F : Set (B × B)} (hF : ScottClosed F) (p q : B) :
    IsUpperSet {t : B | (p ⊓ t, q ⊓ t) ∉ F} ∧ DirSupInacc {t : B | (p ⊓ t, q ⊓ t) ∉ F} := by
  refine ⟨fun t t' htt' ht ht' ↦ ht (hF.1 ⟨inf_le_inf_left p htt', inf_le_inf_left q htt'⟩ ht'),
    ?_⟩
  intro d hne hdir s hs hsF
  by_contra hempty
  rw [not_nonempty_iff_eq_empty] at hempty
  have hsub : (fun t ↦ (p ⊓ t, q ⊓ t)) '' d ⊆ F := by
    rintro _ ⟨t, ht, rfl⟩
    by_contra h
    exact (eq_empty_iff_forall_notMem.1 hempty) t ⟨ht, h⟩
  have hmono : Monotone fun t : B ↦ (p ⊓ t, q ⊓ t) := fun t t' h ↦
    ⟨inf_le_inf_left p h, inf_le_inf_left q h⟩
  have hdir' : DirectedOn (· ≤ ·) ((fun t ↦ (p ⊓ t, q ⊓ t)) '' d) :=
    hdir.mono_comp (fun _ _ h ↦ hmono h)
  have hlub : IsLUB ((fun t ↦ (p ⊓ t, q ⊓ t)) '' d) (p ⊓ s, q ⊓ s) := by
    rw [isLUB_prod, image_image, image_image]
    exact ⟨isLUB_inf_image hs p, isLUB_inf_image hs q⟩
  exact hsF (hF.2 hsub (hne.image _) hdir' hlub)

/-- **Xi–Shen–Zhao, Theorem 3.5.** If `B` has the countable vanishing-base property (through
Theorem 3.3), `Δ` is irreducible in the Scott space of `B × B`. -/
theorem ordIrred_diag (hB : HasCountableVanishingBase B) : OrdIrred (diag B) := by
  refine ⟨⟨(⊥, ⊥), inf_bot_eq ⊥⟩, fun F₁ F₂ hF₁ hF₂ hsub ↦ ?_⟩
  by_contra hcon
  rw [not_or] at hcon
  obtain ⟨hx, hy⟩ := hcon
  rw [not_subset] at hx hy
  obtain ⟨⟨p, q⟩, hpq, hx⟩ := hx
  obtain ⟨⟨r, s⟩, hrs, hy⟩ := hy
  obtain ⟨hU, hU'⟩ := scottOpen_preimage hF₁ p q
  obtain ⟨hV, hV'⟩ := scottOpen_preimage hF₂ r s
  have h1U : (⊤ : B) ∈ {t : B | (p ⊓ t, q ⊓ t) ∉ F₁} := by simpa using hx
  have h1V : (⊤ : B) ∈ {t : B | (r ⊓ t, s ⊓ t) ∉ F₂} := by simpa using hy
  obtain ⟨u, hu, hv⟩ := exists_mem_compl_mem hB hU hU' ⟨_, h1U⟩ hV hV' ⟨_, h1V⟩
  -- `z = (p ⊓ u, q ⊓ u) ⊔ (r ⊓ uᶜ, s ⊓ uᶜ)` lies in `Δ` but in neither `F₁` nor `F₂`
  set z : B × B := (p ⊓ u ⊔ r ⊓ uᶜ, q ⊓ u ⊔ s ⊓ uᶜ) with hz
  have hpq' : p ⊓ q = ⊥ := hpq
  have hrs' : r ⊓ s = ⊥ := hrs
  have hzΔ : z ∈ diag B := by
    rw [mem_diag, ← le_bot_iff]
    simp only [hz, inf_sup_left, inf_sup_right, sup_le_iff]
    refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
    · calc p ⊓ u ⊓ (q ⊓ u) ≤ p ⊓ q := inf_le_inf inf_le_left inf_le_left
        _ = ⊥ := hpq'
    · calc r ⊓ uᶜ ⊓ (q ⊓ u) ≤ uᶜ ⊓ u := inf_le_inf inf_le_right inf_le_right
        _ = ⊥ := compl_inf_self u
    · calc p ⊓ u ⊓ (s ⊓ uᶜ) ≤ u ⊓ uᶜ := inf_le_inf inf_le_right inf_le_right
        _ = ⊥ := inf_compl_self u
    · calc r ⊓ uᶜ ⊓ (s ⊓ uᶜ) ≤ r ⊓ s := inf_le_inf inf_le_left inf_le_left
        _ = ⊥ := hrs'
  rcases hsub hzΔ with h | h
  · exact hu (hF₁.1 (show (p ⊓ u, q ⊓ u) ≤ z from ⟨le_sup_left, le_sup_left⟩) h)
  · exact hv (hF₂.1 (show (r ⊓ uᶜ, s ⊓ uᶜ) ≤ z from ⟨le_sup_right, le_sup_right⟩) h)

/-- **Xi–Shen–Zhao, Proposition 3.6.** If `B` is nontrivial, `Δ` has no greatest element. -/
theorem exists_not_le_of_mem_diag [Nontrivial B] :
    ∀ x ∈ diag B, ∃ y ∈ diag B, ¬ y ≤ x := by
  rintro ⟨p, q⟩ hx
  by_contra h
  push Not at h
  have h1 : ((⊤ : B), (⊥ : B)) ≤ (p, q) := h _ (by simp [mem_diag])
  have h2 : ((⊥ : B), (⊤ : B)) ≤ (p, q) := h _ (by simp [mem_diag])
  have hp : p = ⊤ := top_le_iff.1 h1.1
  have hq : q = ⊤ := top_le_iff.1 h2.2
  have hx' : p ⊓ q = ⊥ := hx
  rw [hp, hq, inf_top_eq] at hx'
  exact top_ne_bot hx'

/-- A complete Boolean algebra with the countable vanishing-base property is nontrivial. -/
theorem nontrivial_of_hasCountableVanishingBase (hB : HasCountableVanishingBase B) :
    Nontrivial B := by
  obtain ⟨g, hg, -⟩ := hB
  exact ⟨⟨g 0, ⊥, hg 0⟩⟩

/-- The Scott space of `B × B` is not sober when `B` has the countable vanishing-base
property. -/
theorem not_isSoberSpace_prod (hB : HasCountableVanishingBase B) :
    ¬ @IsSoberSpace (B × B) (scottTop (B × B)) :=
  have := nontrivial_of_hasCountableVanishingBase hB
  not_isSoberSpace_of scottClosed_diag (ordIrred_diag hB) exists_not_le_of_mem_diag

section Transfer

variable {α β : Type} [PartialOrder α] [PartialOrder β]

/-- `scottTop` satisfies the catalogue's definition of the Scott topology. -/
theorem isScottTopology_scottTop : SpmAndArxivSurveys.IsScottTopology (scottTop α) := by
  intro U
  rw [scottTop_eq]
  let _ : TopologicalSpace α := Topology.scott α univ
  have : Topology.IsScott α univ := ⟨rfl⟩
  rw [Topology.IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ), dirSupInaccOn_univ]
  exact ⟨fun h ↦ ⟨fun x hx y hxy ↦ h.1 hxy hx, fun D hD hdir s hs hsU ↦ h.2 hD hdir hs hsU⟩,
    fun h ↦ ⟨fun x y hxy hx ↦ h.1 x hx y hxy, fun D hD hdir s hs hsU ↦ h.2 D hD hdir s hs hsU⟩⟩

/-- A topology satisfying the catalogue's definition of the Scott topology is `scottTop`. -/
theorem eq_scottTop_of_isScottTopology {t : TopologicalSpace α}
    (ht : SpmAndArxivSurveys.IsScottTopology t) : t = scottTop α := by
  ext U
  rw [ht U, isScottTopology_scottTop U]

/-- Scott-closed sets pull back along order isomorphisms. -/
theorem scottClosed_preimage (e : α ≃o β) {F : Set β} (hF : ScottClosed F) :
    ScottClosed (e ⁻¹' F) := by
  refine ⟨hF.1.preimage e.monotone, fun d hd hne hdir a ha ↦ ?_⟩
  exact hF.2 (image_subset_iff.2 hd) (hne.image _)
    (hdir.mono_comp fun _ _ h ↦ e.monotone h) (e.isLUB_image'.2 ha)

/-- Irreducibility (with respect to Scott-closed sets) pulls back along order isomorphisms. -/
theorem ordIrred_preimage (e : α ≃o β) {F : Set β} (hF : OrdIrred F) : OrdIrred (e ⁻¹' F) := by
  refine ⟨?_, fun F₁ F₂ h₁ h₂ hsub ↦ ?_⟩
  · obtain ⟨x, hx⟩ := hF.1
    exact ⟨e.symm x, by simpa using hx⟩
  · have hsub' : F ⊆ e.symm ⁻¹' F₁ ∪ e.symm ⁻¹' F₂ := fun x hx ↦
      hsub (show e (e.symm x) ∈ F by simpa using hx)
    rcases hF.2 _ _ (scottClosed_preimage e.symm h₁) (scottClosed_preimage e.symm h₂) hsub'
      with h | h
    · exact Or.inl fun x hx ↦ by simpa using h hx
    · exact Or.inr fun x hx ↦ by simpa using h hx

/-- **Main abstract result.** If a poset `α` is order isomorphic to `B × B` for a complete
Boolean algebra `B` with the countable vanishing-base property, no topology on `α` satisfying
the catalogue's definition of the Scott topology is sober. -/
theorem not_isSoberSpace_of_orderIso (hB : HasCountableVanishingBase B) (e : α ≃o B × B)
    {t : TopologicalSpace α} (ht : SpmAndArxivSurveys.IsScottTopology t) :
    ¬ @IsSoberSpace α t := by
  have := nontrivial_of_hasCountableVanishingBase hB
  rw [eq_scottTop_of_isScottTopology ht]
  refine not_isSoberSpace_of (scottClosed_preimage e scottClosed_diag)
    (ordIrred_preimage e (ordIrred_diag hB)) fun x hx ↦ ?_
  obtain ⟨y, hy, hyx⟩ := exists_not_le_of_mem_diag (e x) hx
  exact ⟨e.symm y, by simpa using hy, fun h ↦ hyx (by simpa using e.monotone h)⟩

end Transfer

end TopologyByExample.OpenProblems.Solutions.ScottBool

end

end _Consolidated_004

-- Source: TbeOp0502/Projection.lean
section _Consolidated_005

/-!
# Hereditary indecomposability from nesting under iterates

The projection argument in P. Minc, *A hereditarily indecomposable tree-like continuum
without the fixed point property*, Proposition 2.9, can be separated from the geometry
of the arcs. To detect two incomparable intersecting subcontinua it suffices to project
them to a common level. It then suffices to rule out their realization as images of
intersecting subcontinua under a suitable iterate of the bonding map.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Topology TopologicalSpace
open TopologyByExample.TreeLike

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502

open Opit1GeneralContinuaAlgCp

variable {X : Type} [TopologicalSpace X]

/-- It suffices to check that intersecting subcontinua are nested. -/
theorem hereditary_of_nested (hX : IsContinuum X)
    (h : ∀ A B : Set X, IsCompact A → IsConnected A → IsCompact B → IsConnected B →
      (A ∩ B).Nonempty → A ⊆ B ∨ B ⊆ A) : IsHereditarilyIndecomposable X := by
  have : T2Space X := hX.2.2.2
  refine ⟨hX, fun K hc hk hn => ⟨⟨nontrivial_coe_sort.mpr hn, isCompact_iff_compactSpace.mp hc,
    isConnected_iff_connectedSpace.mp hk, inferInstance⟩, ?_⟩⟩
  rintro ⟨_, A, B, ha, hca, na, hb, hcb, nb, hab⟩
  have : ConnectedSpace K := isConnected_iff_connectedSpace.mp hk
  obtain ⟨z, -, hz⟩ := isPreconnected_closed_iff.mp isPreconnected_univ A B
    ha.isClosed hb.isClosed hab.ge (by simpa using hca.nonempty) (by simpa using hcb.nonempty)
  have au : A ⊆ B ∨ B ⊆ A := by
    have hi := h _ _ (ha.image continuous_subtypeVal)
      (hca.image _ continuous_subtypeVal.continuousOn)
      (hb.image continuous_subtypeVal) (hcb.image _ continuous_subtypeVal.continuousOn)
      ⟨z.val, mem_image_of_mem _ hz.1, mem_image_of_mem _ hz.2⟩
    simpa only [image_subset_image_iff Subtype.val_injective] using hi
  rcases au with h | h
  · exact nb ((union_eq_self_of_subset_left h).symm.trans hab)
  · exact na ((union_eq_self_of_subset_right h).symm.trans hab)

variable (f : C(X, X))

/-- Points outside a closed set are separated from it at every sufficiently late level. -/
theorem separate_projection {A : Set (natExt f)} (ha : IsClosed A) {x : natExt f} (hx : x ∉ A) :
    ∃ n, ∀ k ≥ n, proj f k x ∉ proj f k '' A := by
  obtain ⟨n, U, ho, hu, hs⟩ := exists_projection_nhds (X := fun _ => X) (constSys f)
    ha.isOpen_compl (show x ∈ Aᶜ from hx)
  refine ⟨n, fun k hk => ?_⟩
  obtain ⟨V, -, he⟩ := exists_open_preimage_projection (X := fun _ => X) (constSys f) hk ho
  rw [he] at hu hs
  rintro ⟨y, hy, hyx⟩
  exact hs (show proj f k y ∈ V from hyx.symm ▸ (show proj f k x ∈ V from hu)) hy

/-- A projection factors through any later level. -/
theorem image_iterate_projection (A : Set (natExt f)) (k n : ℕ) :
    f^[n] '' (proj f (k + n) '' A) = proj f k '' A := by
  rw [image_image]
  suffices ∀ x, f^[n] (proj f (k+n) x) = proj f k x from by simp [this]
  intro x
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [iterate_succ_apply, ← Nat.add_assoc, proj_succ, ih]

/-- The pair lifts to intersecting subcontinua through every iterate. -/
def CanLift (A B : Set X) : Prop :=
  ∀ n : ℕ, ∃ C D : Set X, IsCompact C ∧ IsConnected C ∧ IsCompact D ∧ IsConnected D ∧
    (C ∩ D).Nonempty ∧ f^[n] '' C = A ∧ f^[n] '' D = B

/-- Nesting for pairs with lifts which themselves lift through every iterate.
The two successive lifting steps allow us first to shrink the height span and
then to test nesting of the projected intervals. -/
def NestedImages : Prop :=
  ∀ A B : Set X, IsCompact A → IsCompact B →
    (∀ n : ℕ, ∃ C D : Set X, IsCompact C ∧ IsConnected C ∧ IsCompact D ∧ IsConnected D ∧
      (C ∩ D).Nonempty ∧ CanLift f C D ∧ f^[n] '' C = A ∧ f^[n] '' D = B) → A ⊆ B ∨ B ⊆ A

/-- The criterion gives hereditary indecomposability of the natural extension. -/
theorem hereditary_natExt (hc : IsContinuum (natExt f)) (hn : NestedImages f) :
    IsHereditarilyIndecomposable (natExt f) := by
  have : T2Space (natExt f) := hc.2.2.2
  apply hereditary_of_nested hc
  rintro A B ha hca hb hcb ⟨z, hz, hz'⟩
  by_contra! h
  obtain ⟨x, hx, hx'⟩ := not_subset.mp h.1
  obtain ⟨y, hy, hy'⟩ := not_subset.mp h.2
  obtain ⟨m, hm⟩ := separate_projection f hb.isClosed hx'
  obtain ⟨n, hnn⟩ := separate_projection f ha.isClosed hy'
  let k := max m n
  have ov (j : ℕ) : (proj f j '' A ∩ proj f j '' B).Nonempty :=
    ⟨_, mem_image_of_mem _ hz, mem_image_of_mem _ hz'⟩
  have can (j : ℕ) : CanLift f (proj f j '' A) (proj f j '' B) := fun i =>
    ⟨_, _, ha.image (proj f (j+i)).continuous, hca.image _ (proj f (j+i)).continuous.continuousOn,
      hb.image (proj f (j+i)).continuous, hcb.image _ (proj f (j+i)).continuous.continuousOn, ov _,
      image_iterate_projection f A j i, image_iterate_projection f B j i⟩
  have H := hn _ _ (ha.image (proj f k).continuous) (hb.image (proj f k).continuous) fun i =>
    ⟨_, _, ha.image (proj f (k+i)).continuous, hca.image _ (proj f (k+i)).continuous.continuousOn,
      hb.image (proj f (k+i)).continuous, hcb.image _ (proj f (k+i)).continuous.continuousOn, ov _,
      can _, image_iterate_projection f A k i, image_iterate_projection f B k i⟩
  rcases H with h | h
  · exact hm k (le_max_left _ _) (h (mem_image_of_mem _ hx))
  · exact hnn k (le_max_right _ _) (h (mem_image_of_mem _ hy))

end TopologyByExample.OpenProblems.Solutions.TbeOp0502

end

end _Consolidated_005

-- Source: TreeLike/SimplicialLadder.lean
section _Consolidated_006

/-!
# Ladders of finite trees

A *simplicial ladder* (`SimplicialLadder`) is a sequence of finite trees `G n` on vertex types
`V n` with two families of vertex maps `φ n, ψ n : V (n + 1) → V n`, each sending edges to vertices
or edges, surjective on vertices and on edges, and commuting: `φ n ∘ ψ (n + 1) = ψ n ∘ φ (n + 1)`.
Some tree has an edge.

The inverse limit `L.Limit` of the geometric realizations with the simplicial bonding maps of the
`φ n` is a tree-like continuum (`isTreeLikeContinuum_limit`), and the simplicial maps of the `ψ n`
induce a continuous surjection `L.map` of it (`surjective_map`). Its iterates are computed from
the composite vertex maps, so by the description of coincidence points of simplicial maps
(`exists_simplicialMap_eq_iff`) it has no periodic point as soon as the combinatorial
condition `NoPeriodicCondition` holds: for every `k > 0` there is a level `n` at which the
`k`-fold composites of the `φ`'s and of the `ψ`'s, maps `V (n + k) → V n`, agree at no vertex and
exchange the endpoints of no edge (`not_periodic_map`).

Combined with the natural-extension reduction `PeriodicPoint.not_all_three_of_surjective_ppf`, a
single ladder satisfying `NoPeriodicCondition` would give negative answers to the three catalogue
forms of the periodic-point question for tree-like continua (`SimplicialLadder.not_all_three`). This
file thus gives a sufficient condition for the existence of a tree-like continuum with a
periodic-point-free surjection: a combinatorial condition on ladders of finite trees, consisting
of one finite check for each period. It is a conditional reduction: no ladder
satisfying `NoPeriodicCondition` is constructed here, and none of the three questions is settled
here. They are answered negatively by P. Minc (Trans. Amer. Math. Soc. 348 (1996)), whose
construction uses building blocks taken from his 1992 paper, itself a modification of
D. P. Bellamy's 1980 tree-like continuum without the fixed-point property; those two papers could
not be obtained, and the construction is not formalized. Hernández-Gutiérrez and Hoehn
(arXiv:1608.08094) construct a fixed-point-free map of a tree-like continuum as an inverse limit of
finite trees; they treat fixed points only. Simple attempts to design a ladder satisfying
`NoPeriodicCondition` directly were not successful.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function Topology TopologicalSpace TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike

/-! ### Surjectivity of induced maps -/

section Surjective

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
variable {f g : ∀ n, C(X (n + 1), X n)}

/-- For nonempty compact Hausdorff coordinate spaces with surjective bonding maps, a ladder of
surjective maps induces a surjective self-map of the limit. -/
theorem surjective_inducedMap [∀ n, T2Space (X n)] [∀ n, CompactSpace (X n)]
    [∀ n, Nonempty (X n)] (hsurj : ∀ n, Surjective (f n)) (hg : ∀ n, Surjective (g n))
    (hc : ∀ n y, f n (g (n + 1) y) = g n (f (n + 1) y)) :
    Surjective (inducedMap f g hc) := by
  intro y
  let S : ℕ → Set (Limit f) :=
    fun n ↦ {x | projection f n (inducedMap f g hc x) = projection f n y}
  have hanti : Antitone S := by
    refine antitone_nat_of_succ_le fun n x hx ↦ ?_
    change projection f n _ = projection f n y
    rw [← bonding_projection, ← bonding_projection f n y]
    exact congrArg (f n) hx
  have hclosed (n : ℕ) : IsClosed (S n) :=
    isClosed_eq ((projection f n).continuous.comp (inducedMap f g hc).continuous)
      continuous_const
  have hne (n : ℕ) : (S n).Nonempty := by
    obtain ⟨z, hz⟩ := hg n (projection f n y)
    obtain ⟨x, rfl⟩ := surjective_projection f hsurj (n + 1) z
    exact ⟨x, hz⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    S hanti.directed_ge hne (fun n ↦ (hclosed n).isCompact) hclosed
  exact ⟨x, Subtype.ext (funext fun n ↦ mem_iInter.mp hx n)⟩

end Surjective

/-! ### Ladders of finite trees -/

/-- A ladder of finite trees: trees `G n` with two commuting families of vertex maps
`φ n, ψ n : V (n + 1) → V n`, each sending edges to vertices or edges and surjective on vertices
and on edges, with an edge in some tree. -/
structure SimplicialLadder where
  /-- The vertex types. -/
  V : ℕ → Type
  /-- The vertex types are finite. -/
  [instFintype : ∀ n, Fintype (V n)]
  /-- The vertex types have decidable equality. -/
  [instDecEq : ∀ n, DecidableEq (V n)]
  /-- The trees. -/
  G : ∀ n, SimpleGraph (V n)
  /-- Each graph is a tree. -/
  isTree : ∀ n, (G n).IsTree
  /-- The bonding vertex maps. -/
  φ : ∀ n, V (n + 1) → V n
  /-- The ladder vertex maps. -/
  ψ : ∀ n, V (n + 1) → V n
  /-- The bonding maps send edges to vertices or edges. -/
  φ_adj : ∀ n a b, (G (n + 1)).Adj a b → φ n a = φ n b ∨ (G n).Adj (φ n a) (φ n b)
  /-- The ladder maps send edges to vertices or edges. -/
  ψ_adj : ∀ n a b, (G (n + 1)).Adj a b → ψ n a = ψ n b ∨ (G n).Adj (ψ n a) (ψ n b)
  /-- The bonding maps are surjective on vertices. -/
  φ_surj : ∀ n, Surjective (φ n)
  /-- Every edge is the image of an edge under the bonding map. -/
  φ_edge : ∀ n c d, (G n).Adj c d → ∃ a b, (G (n + 1)).Adj a b ∧ φ n a = c ∧ φ n b = d
  /-- The ladder maps are surjective on vertices. -/
  ψ_surj : ∀ n, Surjective (ψ n)
  /-- Every edge is the image of an edge under the ladder map. -/
  ψ_edge : ∀ n c d, (G n).Adj c d → ∃ a b, (G (n + 1)).Adj a b ∧ ψ n a = c ∧ ψ n b = d
  /-- The bonding maps and the ladder maps commute. -/
  comm : ∀ n x, φ n (ψ (n + 1) x) = ψ n (φ (n + 1) x)
  /-- Some tree has an edge. -/
  nontrivial : ∃ n a b, (G n).Adj a b

namespace SimplicialLadder

attribute [instance] instFintype instDecEq

variable (L : SimplicialLadder)

/-- The vertex types of a ladder are nonempty, since trees are connected. -/
instance instNonemptyV (n : ℕ) : Nonempty (L.V n) := (L.isTree n).connected.nonempty

/-- The realizations of the trees of a ladder are connected. -/
instance instConnectedSpace (n : ℕ) : ConnectedSpace (Realization (L.G n)) :=
  connectedSpace_realization (L.isTree n).connected

/-- The coordinate spaces: the geometric realizations of the trees. -/
abbrev X (n : ℕ) : Type := Realization (L.G n)

/-- The bonding maps: the simplicial maps of the `φ n`. -/
def bond (n : ℕ) : C(L.X (n + 1), L.X n) := simplicialMap (L.φ n) (L.φ_adj n)

/-- The ladder maps: the simplicial maps of the `ψ n`. -/
def rung (n : ℕ) : C(L.X (n + 1), L.X n) := simplicialMap (L.ψ n) (L.ψ_adj n)

/-- The inverse limit of the realizations of the trees under the bonding maps. -/
abbrev Limit : Type := SequentialInverseLimit.Limit L.bond

/-- The bonding maps of a ladder are surjective. -/
theorem surjective_bond (n : ℕ) : Surjective (L.bond n) :=
  simplicialMap_surjective (L.φ_surj n) (L.φ_edge n)

/-- The ladder maps of a ladder are surjective. -/
theorem surjective_rung (n : ℕ) : Surjective (L.rung n) :=
  simplicialMap_surjective (L.ψ_surj n) (L.ψ_edge n)

/-- The bonding maps and the ladder maps of the realizations commute. -/
theorem bond_rung (n : ℕ) (y : L.X (n + 2)) :
    L.bond n (L.rung (n + 1) y) = L.rung n (L.bond (n + 1) y) := by
  refine Subtype.ext ?_
  change pushforward (L.φ n) (pushforward (L.ψ (n + 1)) y) =
    pushforward (L.ψ n) (pushforward (L.φ (n + 1)) y)
  rw [pushforward_pushforward, pushforward_pushforward]
  congr 1
  funext x
  exact L.comm n x

/-- The self-map of the limit induced by the ladder maps. -/
def map : C(L.Limit, L.Limit) := inducedMap L.bond L.rung L.bond_rung

/-- The inverse limit of a ladder is a tree-like continuum. -/
theorem isTreeLikeContinuum_limit :
    OpenProblems.Opit1GeneralContinuaAlgCp.IsTreeLikeContinuum L.Limit := by
  obtain ⟨n, a, b, hab⟩ := L.nontrivial
  have : Nontrivial (L.X n) := nontrivial_realization hab
  exact treeLike_limit L.bond L.surjective_bond (fun n ↦ hasTreeCovers_realization (L.isTree n))
    (surjective_projection L.bond L.surjective_bond n).nontrivial

/-- The self-map of the limit induced by the ladder maps is surjective. -/
theorem surjective_map : Surjective L.map :=
  surjective_inducedMap L.surjective_bond L.surjective_rung L.bond_rung

/-- The combinatorial condition excluding periodic points: for every `k > 0` there is a level `n`
at which the `k`-fold composite vertex maps `V (n + k) → V n` of the bonding maps and of the
ladder maps agree at no vertex and exchange the endpoints of no edge. -/
def NoPeriodicCondition : Prop :=
  ∀ k, 0 < k → ∃ n, (∀ v, vIter L.φ k n v ≠ vIter L.ψ k n v) ∧
    ∀ a b, (L.G (n + k)).Adj a b →
      ¬ (vIter L.φ k n a = vIter L.ψ k n b ∧ vIter L.φ k n b = vIter L.ψ k n a)

/-- Under `NoPeriodicCondition`, the self-map of the limit induced by the ladder maps has no
periodic point. -/
theorem not_periodic_map (hL : L.NoPeriodicCondition) (k : ℕ) (hk : 0 < k) (x : L.Limit) :
    (⇑L.map)^[k] x ≠ x := by
  refine not_periodic_inducedMap L.bond_rung (fun k hk ↦ ?_) x k hk
  obtain ⟨n, hv, he⟩ := hL k hk
  refine ⟨n, fun y hy ↦ ?_⟩
  have hφ := iter_simplicialMap (G := L.G) (h := L.φ) L.φ_adj k n
  have hψ := iter_simplicialMap (G := L.G) (h := L.ψ) L.ψ_adj k n
  have hy' : simplicialMap (vIter L.φ k n) (vIter_adj L.φ_adj k n) y =
      simplicialMap (vIter L.ψ k n) (vIter_adj L.ψ_adj k n) y := by
    rw [← hφ, ← hψ]
    exact hy
  rcases (exists_simplicialMap_eq_iff _ _).mp ⟨y, hy'⟩ with ⟨v, hv'⟩ | ⟨a, b, hab, h1, h2⟩
  · exact hv v hv'
  · exact he a b hab ⟨h1, h2⟩

/-- A ladder of finite trees satisfying `NoPeriodicCondition` gives negative answers to the three
catalogue forms of the periodic-point question for tree-like continua. -/
theorem not_all_three (hL : L.NoPeriodicCondition) :
    ¬ OpenProblems.PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint ∧
      ¬ OpenProblems.PearlTopologyProceedings2.Lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint ∧
      ¬ OpenProblems.Opit1GeneralContinuaAlgCp.CookIngramLelekTreeLikePeriodicPoint :=
  PeriodicPoint.not_all_three_of_surjective_ppf ⟨L.Limit, inferInstance, L.map,
    L.isTreeLikeContinuum_limit, L.map.continuous, L.surjective_map,
    fun k hk x ↦ L.not_periodic_map hL k hk x⟩

end SimplicialLadder

end TopologyByExample.TreeLike

end

end _Consolidated_006
