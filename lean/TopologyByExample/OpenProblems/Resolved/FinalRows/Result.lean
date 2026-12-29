/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Labels
public import TopologyByExample.OpenProblems.Resolved.FinalRows.Small
public import TopologyByExample.OpenProblems.Resolved.FinalRows.Model
import TopologyByExample.OpenProblems.Resolved.FinalRows.Decode
import TopologyByExample.OpenProblems.Resolved.FinalRows.Parametrization
import TopologyByExample.OpenProblems.Resolved.FinalRows.Supported
import TopologyByExample.OpenProblems.Resolved.FinalRows.Topology
import TopologyByExample.Theorems.SparseTwin022

/-!
# Countably compact group topologies and the two algebraic conditions

Under the continuum hypothesis and the matrix principle, one obtains
a separable countably compact
topology for groups of cardinality up to two to the continuum. The
separable Hausdorff cardinal bound shows that this is the full range
of possible sizes for the separable version.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.FinalRows

open Opit2Ch38To55

private theorem build (hc : 𝔠 = (ℵ₁ : Cardinal.{0}))
    (hm : ∃ I : Type, 2 ^ 𝔠 ≤ #I ∧ Nonempty (Matrix I))
    (G : Type) [CommGroup G] (hg : #G ≤ 2 ^ 𝔠) (hps : SatisfiesPS G) (hcc : SatisfiesCC G) :
    ∃ t : TopologicalSpace G, @IsTopologicalGroup G t _ ∧ @T2Space G t ∧
      @SeparableSpace G t ∧ @CountablyCompactSpace G t := by
  obtain ⟨I, hI, ⟨M⟩⟩ := hm
  obtain ⟨A, hA, hd, hcount, a, ha⟩ := exists_alphabet
  obtain ⟨C⟩ := characters A
  obtain ⟨label, hl⟩ := exists_rich_label hc M C a ha character_at
  obtain ⟨e, he, hs⟩ := exists_supported (G := Additive G) hg hps hcc hI a ha label
  have hi := (eval_injective C M character_at).comp he
  obtain ⟨t, ht, h₂, hsep, hcompact⟩ :=
    topology ((eval C M).comp e) hi (hl e he hs) (DenseTails.comp (denseTails_eval C M) he)
  have htop : @IsTopologicalGroup (Multiplicative (Additive G)) t _ := inferInstance
  exact ⟨t, htop, h₂, hsep, hcompact⟩

/-- TBE-OP-0668. Countable compactness for abelian groups up to two to the continuum. -/
public theorem op668 (h : Forcing.FinalRows.Hypothesis) :
    DikranjanShakhmatovClassCSmallCardIffPsAndCcZFC := by
  have hc := h.1
  have hm := Forcing.FinalRows.matrix_of_univ hc h.2
  intro G _ hg
  constructor
  · rintro ⟨t, ht, h₂, h⟩
    exact necessary G
  rintro ⟨hps, hcc⟩
  obtain ⟨t, ht, h₂, -, h⟩ := build hc hm G hg hps hcc
  exact ⟨t, ht, h₂, h⟩

/-- TBE-OP-1543. Separable countably compact abelian groups. -/
public theorem op1543 (h : Forcing.FinalRows.Hypothesis) :
    DikranjanShakhmatovSeparableCCAbelianIffPsAndCcZFC := by
  have hc := h.1
  have hm := Forcing.FinalRows.matrix_of_univ hc h.2
  intro G _
  constructor
  · rintro ⟨t, ht, h₂, hs, h⟩
    exact ⟨cardinalityAtMostTwoToContinuum_of_separable_t2 (X := G), necessary G⟩
  rintro ⟨hg, hps, hcc⟩
  exact build hc hm G hg hps hcc

end TopologyByExample.OpenProblems.Resolved.FinalRows
