/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.OpenProblems.Solutions.ColumnProperties
import TopologyByExample.Theorems.AntiSequential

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
