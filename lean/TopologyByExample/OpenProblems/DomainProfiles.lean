/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Spaces with prescribed order and compactness properties

The digits in each name give the 23 truth values in the order of the
non-Hausdorff domain theory study. Each conjunction uses a subset of the properties
that distinguishes that profile under the recorded implications.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.DomainProfiles

/-- Coherent core-compact spaces without local compactness, non-Tᴅ, non-Scott, non-d-space,
noncompact, countable, not first-countable, non-Baire [Topology by Example, Non-Hausdorff Domain
Theory, profile 00000000000100010001000; Type A (ZFC)]. Does there exist a $T_0$ space that is not
$T_D$, is core-compact, is not compact, is not locally compact, is coherent, is countable, is not
first countable, is not a Baire space, is not a $d$-space, does not have the Scott topology, and
is not second countable? -/
def DomainProfile00000000000100010001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      ¬(TopologyByExample.TDSpace X) ∧
      TopologyByExample.CoreCompactSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      Countable X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.DSpace X) ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      ¬(SecondCountableTopology X)

/-- Coherent core-compact spaces without local compactness, non-Tᴅ, non-Scott, non-d-space,
noncompact, countable, not first-countable, Baire [Topology by Example, Non-Hausdorff Domain
Theory, profile 00000000000100010001001; Type A (ZFC)]. Does there exist a $T_0$ space that is not
$T_D$, is core-compact, is not compact, is not locally compact, is coherent, is countable, is not
first countable, is a Baire space, is not a $d$-space, does not have the Scott topology, and is
not second countable? -/
def DomainProfile00000000000100010001001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      ¬(TopologyByExample.TDSpace X) ∧
      TopologyByExample.CoreCompactSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      Countable X ∧
      ¬(FirstCountableTopology X) ∧
      BaireSpace X ∧
      ¬(TopologyByExample.DSpace X) ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      ¬(SecondCountableTopology X)

/-- Coherent core-compact spaces without local compactness, non-Tᴅ, non-Scott, non-d-space,
noncompact, countable, second-countable, non-Baire [Topology by Example, Non-Hausdorff Domain
Theory, profile 00000000000100010001110; Type A (ZFC)]. Does there exist a $T_0$ space that is not
$T_D$, is core-compact, is not compact, is not locally compact, is coherent, is countable, is
second countable, is not a Baire space, is not a $d$-space, does not have the Scott topology, and
is first countable? -/
def DomainProfile00000000000100010001110 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      ¬(TopologyByExample.TDSpace X) ∧
      TopologyByExample.CoreCompactSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      Countable X ∧
      SecondCountableTopology X ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.DSpace X) ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      FirstCountableTopology X

/-- Coherent core-compact spaces without local compactness, non-Tᴅ, non-Scott, non-d-space,
noncompact, countable, second-countable, Baire [Topology by Example, Non-Hausdorff Domain Theory,
profile 00000000000100010001111; Type A (ZFC)]. Does there exist a $T_0$ space that is not $T_D$,
is core-compact, is not compact, is not locally compact, is coherent, is countable, is second
countable, is a Baire space, is not a $d$-space, does not have the Scott topology, and is first
countable? -/
def DomainProfile00000000000100010001111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      ¬(TopologyByExample.TDSpace X) ∧
      TopologyByExample.CoreCompactSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      Countable X ∧
      SecondCountableTopology X ∧
      BaireSpace X ∧
      ¬(TopologyByExample.DSpace X) ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      FirstCountableTopology X

/-- Coherent core-compact spaces without local compactness, non-Tᴅ, non-Scott, non-d-space,
compact, countable, not first-countable, non-Baire [Topology by Example, Non-Hausdorff Domain
Theory, profile 00000000000110010001000; Type A (ZFC)]. Does there exist a $T_0$ space that is not
$T_D$, is core-compact, is compact, is not locally compact, is coherent, is countable, is not
first countable, is not a Baire space, is not a $d$-space, does not have the Scott topology, and
is not second countable? -/
def DomainProfile00000000000110010001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      ¬(TopologyByExample.TDSpace X) ∧
      TopologyByExample.CoreCompactSpace X ∧
      CompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      Countable X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.DSpace X) ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      ¬(SecondCountableTopology X)

/-- Coherent core-compact spaces without local compactness, non-Tᴅ, non-Scott, non-d-space,
compact, countable, not first-countable, Baire [Topology by Example, Non-Hausdorff Domain Theory,
profile 00000000000110010001001; Type A (ZFC)]. Does there exist a $T_0$ space that is not $T_D$,
is core-compact, is compact, is not locally compact, is coherent, is countable, is not first
countable, is a Baire space, is not a $d$-space, does not have the Scott topology, and is not
second countable? -/
def DomainProfile00000000000110010001001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      ¬(TopologyByExample.TDSpace X) ∧
      TopologyByExample.CoreCompactSpace X ∧
      CompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      Countable X ∧
      ¬(FirstCountableTopology X) ∧
      BaireSpace X ∧
      ¬(TopologyByExample.DSpace X) ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      ¬(SecondCountableTopology X)

/-- Coherent core-compact spaces without local compactness, non-Tᴅ, non-Scott, non-d-space,
compact, countable, second-countable, non-Baire [Topology by Example, Non-Hausdorff Domain Theory,
profile 00000000000110010001110; Type A (ZFC)]. Does there exist a $T_0$ space that is not $T_D$,
is core-compact, is compact, is not locally compact, is coherent, is countable, is second
countable, is not a Baire space, is not a $d$-space, does not have the Scott topology, and is
first countable? -/
def DomainProfile00000000000110010001110 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      ¬(TopologyByExample.TDSpace X) ∧
      TopologyByExample.CoreCompactSpace X ∧
      CompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      Countable X ∧
      SecondCountableTopology X ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.DSpace X) ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      FirstCountableTopology X

/-- Coherent core-compact spaces without local compactness, non-Tᴅ, non-Scott, non-d-space,
compact, countable, second-countable, Baire [Topology by Example, Non-Hausdorff Domain Theory,
profile 00000000000110010001111; Type A (ZFC)]. Does there exist a $T_0$ space that is not $T_D$,
is core-compact, is compact, is not locally compact, is coherent, is countable, is second
countable, is a Baire space, is not a $d$-space, does not have the Scott topology, and is first
countable? -/
def DomainProfile00000000000110010001111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      ¬(TopologyByExample.TDSpace X) ∧
      TopologyByExample.CoreCompactSpace X ∧
      CompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      Countable X ∧
      SecondCountableTopology X ∧
      BaireSpace X ∧
      ¬(TopologyByExample.DSpace X) ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      FirstCountableTopology X

/-- Coherent core-compact spaces without local compactness, non-Tᴅ, Scott, non-d-space,
noncompact, uncountable, not first-countable, non-Baire [Topology by Example, Non-Hausdorff Domain
Theory, profile 00000000100100010000000; Type A (ZFC)]. Does there exist a $T_0$ space that is not
a $d$-space, has the Scott topology, is core-compact, is not compact, is not locally compact, is
coherent, is not first countable, is not a Baire space, is not $T_D$, is not countable, and is not
second countable? -/
def DomainProfile00000000100100010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      ¬(TopologyByExample.DSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      TopologyByExample.CoreCompactSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X) ∧
      ¬(SecondCountableTopology X)

/-- Coherent core-compact spaces without local compactness, non-Tᴅ, Scott, non-d-space,
noncompact, uncountable, not first-countable, Baire [Topology by Example, Non-Hausdorff Domain
Theory, profile 00000000100100010000001; Type A (ZFC)]. Does there exist a $T_0$ space that is not
a $d$-space, has the Scott topology, is core-compact, is not compact, is not locally compact, is
coherent, is not first countable, is a Baire space, is not $T_D$, is not countable, and is not
second countable? -/
def DomainProfile00000000100100010000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      ¬(TopologyByExample.DSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      TopologyByExample.CoreCompactSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(FirstCountableTopology X) ∧
      BaireSpace X ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X) ∧
      ¬(SecondCountableTopology X)

/-- Coherent core-compact spaces without local compactness, non-Tᴅ, Scott, non-d-space,
noncompact, uncountable, first but not second-countable, non-Baire [Topology by Example,
Non-Hausdorff Domain Theory, profile 00000000100100010000100; Type A (ZFC)]. Does there exist a
$T_0$ space that is not a $d$-space, has the Scott topology, is core-compact, is not compact, is
not locally compact, is coherent, is first countable, is not second countable, is not a Baire
space, is not $T_D$, and is not countable? -/
def DomainProfile00000000100100010000100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      ¬(TopologyByExample.DSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      TopologyByExample.CoreCompactSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      FirstCountableTopology X ∧
      ¬(SecondCountableTopology X) ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X)

/-- Coherent core-compact spaces without local compactness, non-Tᴅ, Scott, non-d-space,
noncompact, uncountable, first but not second-countable, Baire [Topology by Example, Non-Hausdorff
Domain Theory, profile 00000000100100010000101; Type A (ZFC)]. Does there exist a $T_0$ space that
is not a $d$-space, has the Scott topology, is core-compact, is not compact, is not locally
compact, is coherent, is first countable, is not second countable, is a Baire space, is not $T_D$,
and is not countable? -/
def DomainProfile00000000100100010000101 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      ¬(TopologyByExample.DSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      TopologyByExample.CoreCompactSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      FirstCountableTopology X ∧
      ¬(SecondCountableTopology X) ∧
      BaireSpace X ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X)

/-- Coherent core-compact spaces without local compactness, non-Tᴅ, Scott, non-d-space,
noncompact, uncountable, second-countable, non-Baire [Topology by Example, Non-Hausdorff Domain
Theory, profile 00000000100100010000110; Type A (ZFC)]. Does there exist a $T_0$ space that is not
a $d$-space, has the Scott topology, is core-compact, is not compact, is not locally compact, is
coherent, is second countable, is not a Baire space, is not $T_D$, is not countable, and is first
countable? -/
def DomainProfile00000000100100010000110 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      ¬(TopologyByExample.DSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      TopologyByExample.CoreCompactSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      SecondCountableTopology X ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X) ∧
      FirstCountableTopology X

/-- Coherent core-compact spaces without local compactness, non-Tᴅ, Scott, non-d-space,
noncompact, uncountable, second-countable, Baire [Topology by Example, Non-Hausdorff Domain
Theory, profile 00000000100100010000111; Type A (ZFC)]. Does there exist a $T_0$ space that is not
a $d$-space, has the Scott topology, is core-compact, is not compact, is not locally compact, is
coherent, is second countable, is a Baire space, is not $T_D$, is not countable, and is first
countable? -/
def DomainProfile00000000100100010000111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      ¬(TopologyByExample.DSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      TopologyByExample.CoreCompactSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      SecondCountableTopology X ∧
      BaireSpace X ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X) ∧
      FirstCountableTopology X

/-- Coherent core-compact spaces without local compactness, non-Tᴅ, Scott, non-d-space, compact,
uncountable, not first-countable, non-Baire [Topology by Example, Non-Hausdorff Domain Theory,
profile 00000000100110010000000; Type A (ZFC)]. Does there exist a $T_0$ space that is not a
$d$-space, has the Scott topology, is core-compact, is compact, is not locally compact, is
coherent, is not first countable, is not a Baire space, is not $T_D$, is not countable, and is not
second countable? -/
def DomainProfile00000000100110010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      ¬(TopologyByExample.DSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      TopologyByExample.CoreCompactSpace X ∧
      CompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X) ∧
      ¬(SecondCountableTopology X)

/-- Coherent core-compact spaces without local compactness, non-Tᴅ, Scott, non-d-space, compact,
uncountable, not first-countable, Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
00000000100110010000001; Type A (ZFC)]. Does there exist a $T_0$ space that is not a $d$-space,
has the Scott topology, is core-compact, is compact, is not locally compact, is coherent, is not
first countable, is a Baire space, is not $T_D$, is not countable, and is not second countable? -/
def DomainProfile00000000100110010000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      ¬(TopologyByExample.DSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      TopologyByExample.CoreCompactSpace X ∧
      CompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(FirstCountableTopology X) ∧
      BaireSpace X ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X) ∧
      ¬(SecondCountableTopology X)

/-- Coherent core-compact spaces without local compactness, non-Tᴅ, Scott, non-d-space, compact,
uncountable, first but not second-countable, non-Baire [Topology by Example, Non-Hausdorff Domain
Theory, profile 00000000100110010000100; Type A (ZFC)]. Does there exist a $T_0$ space that is not
a $d$-space, has the Scott topology, is core-compact, is compact, is not locally compact, is
coherent, is first countable, is not second countable, is not a Baire space, is not $T_D$, and is
not countable? -/
def DomainProfile00000000100110010000100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      ¬(TopologyByExample.DSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      TopologyByExample.CoreCompactSpace X ∧
      CompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      FirstCountableTopology X ∧
      ¬(SecondCountableTopology X) ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X)

/-- Coherent core-compact spaces without local compactness, non-Tᴅ, Scott, non-d-space, compact,
uncountable, first but not second-countable, Baire [Topology by Example, Non-Hausdorff Domain
Theory, profile 00000000100110010000101; Type A (ZFC)]. Does there exist a $T_0$ space that is not
a $d$-space, has the Scott topology, is core-compact, is compact, is not locally compact, is
coherent, is first countable, is not second countable, is a Baire space, is not $T_D$, and is not
countable? -/
def DomainProfile00000000100110010000101 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      ¬(TopologyByExample.DSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      TopologyByExample.CoreCompactSpace X ∧
      CompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      FirstCountableTopology X ∧
      ¬(SecondCountableTopology X) ∧
      BaireSpace X ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X)

/-- Coherent core-compact spaces without local compactness, non-Tᴅ, Scott, non-d-space, compact,
uncountable, second-countable, non-Baire [Topology by Example, Non-Hausdorff Domain Theory,
profile 00000000100110010000110; Type A (ZFC)]. Does there exist a $T_0$ space that is not a
$d$-space, has the Scott topology, is core-compact, is compact, is not locally compact, is
coherent, is second countable, is not a Baire space, is not $T_D$, is not countable, and is first
countable? -/
def DomainProfile00000000100110010000110 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      ¬(TopologyByExample.DSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      TopologyByExample.CoreCompactSpace X ∧
      CompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      SecondCountableTopology X ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X) ∧
      FirstCountableTopology X

/-- Coherent core-compact spaces without local compactness, non-Tᴅ, Scott, non-d-space, compact,
uncountable, second-countable, Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
00000000100110010000111; Type A (ZFC)]. Does there exist a $T_0$ space that is not a $d$-space,
has the Scott topology, is core-compact, is compact, is not locally compact, is coherent, is
second countable, is a Baire space, is not $T_D$, is not countable, and is first countable? -/
def DomainProfile00000000100110010000111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      ¬(TopologyByExample.DSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      TopologyByExample.CoreCompactSpace X ∧
      CompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      SecondCountableTopology X ∧
      BaireSpace X ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X) ∧
      FirstCountableTopology X

/-- Coherent core-compact spaces without local compactness, non-Tᴅ, non-Scott, d-space,
noncompact, uncountable, not first-countable, non-Baire [Topology by Example, Non-Hausdorff Domain
Theory, profile 00001000000100010000000; Type A (ZFC)]. Does there exist a $T_0$ space that is not
$T_D$, is a $d$-space, does not have the Scott topology, is core-compact, is not compact, is not
locally compact, is coherent, is not first countable, is not a Baire space, is not countable, is
not second countable, and is not well-filtered? -/
def DomainProfile00001000000100010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      ¬(TopologyByExample.TDSpace X) ∧
      TopologyByExample.DSpace X ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      TopologyByExample.CoreCompactSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(BaireSpace X) ∧
      ¬(Countable X) ∧
      ¬(SecondCountableTopology X) ∧
      ¬(TopologyByExample.WellFilteredSpace X)

/-- Coherent core-compact spaces without local compactness, non-Tᴅ, non-Scott, d-space,
noncompact, uncountable, not first-countable, Baire [Topology by Example, Non-Hausdorff Domain
Theory, profile 00001000000100010000001; Type A (ZFC)]. Does there exist a $T_0$ space that is not
$T_D$, is a $d$-space, does not have the Scott topology, is core-compact, is not compact, is not
locally compact, is coherent, is not first countable, is a Baire space, is not countable, is not
second countable, and is not well-filtered? -/
def DomainProfile00001000000100010000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      ¬(TopologyByExample.TDSpace X) ∧
      TopologyByExample.DSpace X ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      TopologyByExample.CoreCompactSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(FirstCountableTopology X) ∧
      BaireSpace X ∧
      ¬(Countable X) ∧
      ¬(SecondCountableTopology X) ∧
      ¬(TopologyByExample.WellFilteredSpace X)

/-- Coherent core-compact spaces without local compactness, non-Tᴅ, non-Scott, d-space, compact,
uncountable, not first-countable, non-Baire [Topology by Example, Non-Hausdorff Domain Theory,
profile 00001000000110010000000; Type A (ZFC)]. Does there exist a $T_0$ space that is not $T_D$,
is a $d$-space, does not have the Scott topology, is core-compact, is compact, is not locally
compact, is coherent, is not first countable, is not a Baire space, is not countable, is not
second countable, and is not well-filtered? -/
def DomainProfile00001000000110010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      ¬(TopologyByExample.TDSpace X) ∧
      TopologyByExample.DSpace X ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      TopologyByExample.CoreCompactSpace X ∧
      CompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(BaireSpace X) ∧
      ¬(Countable X) ∧
      ¬(SecondCountableTopology X) ∧
      ¬(TopologyByExample.WellFilteredSpace X)

/-- Coherent core-compact spaces without local compactness, non-Tᴅ, non-Scott, d-space, compact,
uncountable, not first-countable, Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
00001000000110010000001; Type A (ZFC)]. Does there exist a $T_0$ space that is not $T_D$, is a
$d$-space, does not have the Scott topology, is core-compact, is compact, is not locally compact,
is coherent, is not first countable, is a Baire space, is not countable, is not second countable,
and is not well-filtered? -/
def DomainProfile00001000000110010000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      ¬(TopologyByExample.TDSpace X) ∧
      TopologyByExample.DSpace X ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      TopologyByExample.CoreCompactSpace X ∧
      CompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(FirstCountableTopology X) ∧
      BaireSpace X ∧
      ¬(Countable X) ∧
      ¬(SecondCountableTopology X) ∧
      ¬(TopologyByExample.WellFilteredSpace X)

/-- First-countable coherent Scott dcpos failing well-filteredness and core compactness,
noncompact, uncountable, first but not second-countable, non-Baire [Topology by Example,
Non-Hausdorff Domain Theory, profile 00001000100000010000100; Type A (ZFC)]. Does there exist a
$T_0$ space that is a $d$-space, is not well-filtered, has the Scott topology, is not
core-compact, is not compact, is coherent, is first countable, is not second countable, is not a
Baire space, is not $T_D$, and is not countable? -/
def DomainProfile00001000100000010000100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.DSpace X ∧
      ¬(TopologyByExample.WellFilteredSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      ¬(TopologyByExample.CoreCompactSpace X) ∧
      ¬(CompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      FirstCountableTopology X ∧
      ¬(SecondCountableTopology X) ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X)

/-- First-countable coherent Scott dcpos failing well-filteredness and core compactness,
noncompact, uncountable, first but not second-countable, Baire [Topology by Example, Non-Hausdorff
Domain Theory, profile 00001000100000010000101; Type A (ZFC)]. Does there exist a $T_0$ space that
is a $d$-space, is not well-filtered, has the Scott topology, is not core-compact, is not compact,
is coherent, is first countable, is not second countable, is a Baire space, is not $T_D$, and is
not countable? -/
def DomainProfile00001000100000010000101 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.DSpace X ∧
      ¬(TopologyByExample.WellFilteredSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      ¬(TopologyByExample.CoreCompactSpace X) ∧
      ¬(CompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      FirstCountableTopology X ∧
      ¬(SecondCountableTopology X) ∧
      BaireSpace X ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X)

/-- First-countable coherent Scott dcpos failing well-filteredness and core compactness,
noncompact, uncountable, second-countable, non-Baire [Topology by Example, Non-Hausdorff Domain
Theory, profile 00001000100000010000110; Type A (ZFC)]. Does there exist a $T_0$ space that is a
$d$-space, is not well-filtered, has the Scott topology, is not core-compact, is not compact, is
coherent, is second countable, is not a Baire space, is not $T_D$, is not countable, and is first
countable? -/
def DomainProfile00001000100000010000110 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.DSpace X ∧
      ¬(TopologyByExample.WellFilteredSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      ¬(TopologyByExample.CoreCompactSpace X) ∧
      ¬(CompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      SecondCountableTopology X ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X) ∧
      FirstCountableTopology X

/-- First-countable coherent Scott dcpos failing well-filteredness and core compactness,
noncompact, uncountable, second-countable, Baire [Topology by Example, Non-Hausdorff Domain
Theory, profile 00001000100000010000111; Type A (ZFC)]. Does there exist a $T_0$ space that is a
$d$-space, is not well-filtered, has the Scott topology, is not core-compact, is not compact, is
coherent, is second countable, is a Baire space, is not $T_D$, is not countable, and is first
countable? -/
def DomainProfile00001000100000010000111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.DSpace X ∧
      ¬(TopologyByExample.WellFilteredSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      ¬(TopologyByExample.CoreCompactSpace X) ∧
      ¬(CompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      SecondCountableTopology X ∧
      BaireSpace X ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X) ∧
      FirstCountableTopology X

/-- First-countable coherent Scott dcpos failing well-filteredness and core compactness, compact,
uncountable, first but not second-countable, non-Baire [Topology by Example, Non-Hausdorff Domain
Theory, profile 00001000100010010000100; Type A (ZFC)]. Does there exist a $T_0$ space that is a
$d$-space, is not well-filtered, has the Scott topology, is not core-compact, is compact, is
coherent, is first countable, is not second countable, is not a Baire space, is not $T_D$, and is
not countable? -/
def DomainProfile00001000100010010000100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.DSpace X ∧
      ¬(TopologyByExample.WellFilteredSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      ¬(TopologyByExample.CoreCompactSpace X) ∧
      CompactSpace X ∧
      TopologyByExample.CoherentSpace X ∧
      FirstCountableTopology X ∧
      ¬(SecondCountableTopology X) ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X)

/-- First-countable coherent Scott dcpos failing well-filteredness and core compactness, compact,
uncountable, first but not second-countable, Baire [Topology by Example, Non-Hausdorff Domain
Theory, profile 00001000100010010000101; Type A (ZFC)]. Does there exist a $T_0$ space that is a
$d$-space, is not well-filtered, has the Scott topology, is not core-compact, is compact, is
coherent, is first countable, is not second countable, is a Baire space, is not $T_D$, and is not
countable? -/
def DomainProfile00001000100010010000101 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.DSpace X ∧
      ¬(TopologyByExample.WellFilteredSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      ¬(TopologyByExample.CoreCompactSpace X) ∧
      CompactSpace X ∧
      TopologyByExample.CoherentSpace X ∧
      FirstCountableTopology X ∧
      ¬(SecondCountableTopology X) ∧
      BaireSpace X ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X)

/-- First-countable coherent Scott dcpos failing well-filteredness and core compactness, compact,
uncountable, second-countable, non-Baire [Topology by Example, Non-Hausdorff Domain Theory,
profile 00001000100010010000110; Type A (ZFC)]. Does there exist a $T_0$ space that is a
$d$-space, is not well-filtered, has the Scott topology, is not core-compact, is compact, is
coherent, is second countable, is not a Baire space, is not $T_D$, is not countable, and is first
countable? -/
def DomainProfile00001000100010010000110 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.DSpace X ∧
      ¬(TopologyByExample.WellFilteredSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      ¬(TopologyByExample.CoreCompactSpace X) ∧
      CompactSpace X ∧
      TopologyByExample.CoherentSpace X ∧
      SecondCountableTopology X ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X) ∧
      FirstCountableTopology X

/-- First-countable coherent Scott dcpos failing well-filteredness and core compactness, compact,
uncountable, second-countable, Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
00001000100010010000111; Type A (ZFC)]. Does there exist a $T_0$ space that is a $d$-space, is not
well-filtered, has the Scott topology, is not core-compact, is compact, is coherent, is second
countable, is a Baire space, is not $T_D$, is not countable, and is first countable? -/
def DomainProfile00001000100010010000111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.DSpace X ∧
      ¬(TopologyByExample.WellFilteredSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      ¬(TopologyByExample.CoreCompactSpace X) ∧
      CompactSpace X ∧
      TopologyByExample.CoherentSpace X ∧
      SecondCountableTopology X ∧
      BaireSpace X ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X) ∧
      FirstCountableTopology X

/-- Coherent core-compact spaces without local compactness, non-Tᴅ, Scott, d-space, noncompact,
uncountable, not first-countable, non-Baire [Topology by Example, Non-Hausdorff Domain Theory,
profile 00001000100100010000000; Type A (ZFC)]. Does there exist a $T_0$ space that is a
$d$-space, has the Scott topology, is core-compact, is not compact, is not locally compact, is
coherent, is not first countable, is not a Baire space, is not $T_D$, is not countable, is not
second countable, and is not well-filtered? -/
def DomainProfile00001000100100010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.DSpace X ∧
      TopologyByExample.ScottTopologySpace X ∧
      TopologyByExample.CoreCompactSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X) ∧
      ¬(SecondCountableTopology X) ∧
      ¬(TopologyByExample.WellFilteredSpace X)

/-- Coherent core-compact spaces without local compactness, non-Tᴅ, Scott, d-space, noncompact,
uncountable, not first-countable, Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
00001000100100010000001; Type A (ZFC)]. Does there exist a $T_0$ space that is a $d$-space, has
the Scott topology, is core-compact, is not compact, is not locally compact, is coherent, is not
first countable, is a Baire space, is not $T_D$, is not countable, is not second countable, and is
not well-filtered? -/
def DomainProfile00001000100100010000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.DSpace X ∧
      TopologyByExample.ScottTopologySpace X ∧
      TopologyByExample.CoreCompactSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(FirstCountableTopology X) ∧
      BaireSpace X ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X) ∧
      ¬(SecondCountableTopology X) ∧
      ¬(TopologyByExample.WellFilteredSpace X)

/-- Locally compact first-countable nonsober Scott dcpos, incoherent, noncompact, uncountable,
first but not second-countable, non-Baire [Topology by Example, Non-Hausdorff Domain Theory,
profile 00001000100101000000100; Type A (ZFC)]. Does there exist a $T_0$ space that is a
$d$-space, has the Scott topology, is not compact, is locally compact, is not coherent, is first
countable, is not a Baire space, is not $T_D$, is not countable, is not second countable, is not
well-filtered, and is not sober? -/
def DomainProfile00001000100101000000100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.DSpace X ∧
      TopologyByExample.ScottTopologySpace X ∧
      ¬(CompactSpace X) ∧
      LocallyCompactSpace X ∧
      ¬(TopologyByExample.CoherentSpace X) ∧
      FirstCountableTopology X ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X) ∧
      ¬(SecondCountableTopology X) ∧
      ¬(TopologyByExample.WellFilteredSpace X) ∧
      ¬(TopologyByExample.SoberSpace X)

/-- Locally compact first-countable nonsober Scott dcpos, incoherent, noncompact, uncountable,
first but not second-countable, Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
00001000100101000000101; Type A (ZFC)]. Does there exist a $T_0$ space that is a $d$-space, is not
well-filtered, has the Scott topology, is not compact, is locally compact, is not coherent, is
first countable, is a Baire space, is not $T_D$, is not countable, is not second countable, and is
not sober? -/
def DomainProfile00001000100101000000101 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.DSpace X ∧
      ¬(TopologyByExample.WellFilteredSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      ¬(CompactSpace X) ∧
      LocallyCompactSpace X ∧
      ¬(TopologyByExample.CoherentSpace X) ∧
      FirstCountableTopology X ∧
      BaireSpace X ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X) ∧
      ¬(SecondCountableTopology X) ∧
      ¬(TopologyByExample.SoberSpace X)

/-- Locally compact first-countable nonsober Scott dcpos, coherent, noncompact, uncountable, first
but not second-countable, non-Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
00001000100101010000100; Type A (ZFC)]. Does there exist a $T_0$ space that is a $d$-space, has
the Scott topology, is not compact, is locally compact, is coherent, is first countable, is not a
Baire space, is not $T_D$, is not countable, is not second countable, is not well-filtered, and is
not sober? -/
def DomainProfile00001000100101010000100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.DSpace X ∧
      TopologyByExample.ScottTopologySpace X ∧
      ¬(CompactSpace X) ∧
      LocallyCompactSpace X ∧
      TopologyByExample.CoherentSpace X ∧
      FirstCountableTopology X ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X) ∧
      ¬(SecondCountableTopology X) ∧
      ¬(TopologyByExample.WellFilteredSpace X) ∧
      ¬(TopologyByExample.SoberSpace X)

/-- Locally compact first-countable nonsober Scott dcpos, coherent, noncompact, uncountable, first
but not second-countable, Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
00001000100101010000101; Type A (ZFC)]. Does there exist a $T_0$ space that is a $d$-space, is not
well-filtered, has the Scott topology, is not compact, is locally compact, is coherent, is first
countable, is a Baire space, is not $T_D$, is not countable, is not second countable, and is not
sober? -/
def DomainProfile00001000100101010000101 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.DSpace X ∧
      ¬(TopologyByExample.WellFilteredSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      ¬(CompactSpace X) ∧
      LocallyCompactSpace X ∧
      TopologyByExample.CoherentSpace X ∧
      FirstCountableTopology X ∧
      BaireSpace X ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X) ∧
      ¬(SecondCountableTopology X) ∧
      ¬(TopologyByExample.SoberSpace X)

/-- Coherent core-compact spaces without local compactness, non-Tᴅ, Scott, d-space, compact,
uncountable, not first-countable, non-Baire [Topology by Example, Non-Hausdorff Domain Theory,
profile 00001000100110010000000; Type A (ZFC)]. Does there exist a $T_0$ space that is a
$d$-space, has the Scott topology, is core-compact, is compact, is not locally compact, is
coherent, is not first countable, is not a Baire space, is not $T_D$, is not countable, is not
second countable, and is not well-filtered? -/
def DomainProfile00001000100110010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.DSpace X ∧
      TopologyByExample.ScottTopologySpace X ∧
      TopologyByExample.CoreCompactSpace X ∧
      CompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X) ∧
      ¬(SecondCountableTopology X) ∧
      ¬(TopologyByExample.WellFilteredSpace X)

/-- Coherent core-compact spaces without local compactness, non-Tᴅ, Scott, d-space, compact,
uncountable, not first-countable, Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
00001000100110010000001; Type A (ZFC)]. Does there exist a $T_0$ space that is a $d$-space, has
the Scott topology, is core-compact, is compact, is not locally compact, is coherent, is not first
countable, is a Baire space, is not $T_D$, is not countable, is not second countable, and is not
well-filtered? -/
def DomainProfile00001000100110010000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.DSpace X ∧
      TopologyByExample.ScottTopologySpace X ∧
      TopologyByExample.CoreCompactSpace X ∧
      CompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(FirstCountableTopology X) ∧
      BaireSpace X ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X) ∧
      ¬(SecondCountableTopology X) ∧
      ¬(TopologyByExample.WellFilteredSpace X)

/-- Locally compact first-countable nonsober Scott dcpos, incoherent, compact, uncountable, first
but not second-countable, non-Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
00001000100111000000100; Type A (ZFC)]. Does there exist a $T_0$ space that is a $d$-space, has
the Scott topology, is compact, is locally compact, is not coherent, is first countable, is not a
Baire space, is not $T_D$, is not countable, is not second countable, is not well-filtered, and is
not sober? -/
def DomainProfile00001000100111000000100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.DSpace X ∧
      TopologyByExample.ScottTopologySpace X ∧
      CompactSpace X ∧
      LocallyCompactSpace X ∧
      ¬(TopologyByExample.CoherentSpace X) ∧
      FirstCountableTopology X ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X) ∧
      ¬(SecondCountableTopology X) ∧
      ¬(TopologyByExample.WellFilteredSpace X) ∧
      ¬(TopologyByExample.SoberSpace X)

/-- Locally compact first-countable nonsober Scott dcpos, incoherent, compact, uncountable, first
but not second-countable, Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
00001000100111000000101; Type A (ZFC)]. Does there exist a $T_0$ space that is a $d$-space, is not
well-filtered, has the Scott topology, is compact, is locally compact, is not coherent, is first
countable, is a Baire space, is not $T_D$, is not countable, is not second countable, and is not
sober? -/
def DomainProfile00001000100111000000101 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.DSpace X ∧
      ¬(TopologyByExample.WellFilteredSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      CompactSpace X ∧
      LocallyCompactSpace X ∧
      ¬(TopologyByExample.CoherentSpace X) ∧
      FirstCountableTopology X ∧
      BaireSpace X ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X) ∧
      ¬(SecondCountableTopology X) ∧
      ¬(TopologyByExample.SoberSpace X)

/-- Locally compact first-countable nonsober Scott dcpos, coherent, compact, uncountable, first
but not second-countable, non-Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
00001000100111010000100; Type A (ZFC)]. Does there exist a $T_0$ space that is a $d$-space, has
the Scott topology, is compact, is locally compact, is coherent, is first countable, is not a
Baire space, is not $T_D$, is not countable, is not second countable, is not well-filtered, and is
not sober? -/
def DomainProfile00001000100111010000100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.DSpace X ∧
      TopologyByExample.ScottTopologySpace X ∧
      CompactSpace X ∧
      LocallyCompactSpace X ∧
      TopologyByExample.CoherentSpace X ∧
      FirstCountableTopology X ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X) ∧
      ¬(SecondCountableTopology X) ∧
      ¬(TopologyByExample.WellFilteredSpace X) ∧
      ¬(TopologyByExample.SoberSpace X)

/-- Locally compact first-countable nonsober Scott dcpos, coherent, compact, uncountable, first
but not second-countable, Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
00001000100111010000101; Type A (ZFC)]. Does there exist a $T_0$ space that is a $d$-space, is not
well-filtered, has the Scott topology, is compact, is locally compact, is coherent, is first
countable, is a Baire space, is not $T_D$, is not countable, is not second countable, and is not
sober? -/
def DomainProfile00001000100111010000101 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.DSpace X ∧
      ¬(TopologyByExample.WellFilteredSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      CompactSpace X ∧
      LocallyCompactSpace X ∧
      TopologyByExample.CoherentSpace X ∧
      FirstCountableTopology X ∧
      BaireSpace X ∧
      ¬(TopologyByExample.TDSpace X) ∧
      ¬(Countable X) ∧
      ¬(SecondCountableTopology X) ∧
      ¬(TopologyByExample.SoberSpace X)

/-- Coherent core-compact spaces without local compactness, Tᴅ, non-Scott, non-d-space,
noncompact, uncountable, not first-countable, non-Baire [Topology by Example, Non-Hausdorff Domain
Theory, profile 10000000000100010000000; Type A (ZFC)]. Does there exist a $T_0$ space that is
$T_D$, is not a $d$-space, is core-compact, is not compact, is not locally compact, is coherent,
is not countable, is not first countable, is not a Baire space, does not have the Scott topology,
and is not second countable? -/
def DomainProfile10000000000100010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      ¬(TopologyByExample.DSpace X) ∧
      TopologyByExample.CoreCompactSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(Countable X) ∧
      ¬(FirstCountableTopology X) ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      ¬(SecondCountableTopology X)

/-- Coherent core-compact spaces without local compactness, Tᴅ, non-Scott, non-d-space,
noncompact, uncountable, not first-countable, Baire [Topology by Example, Non-Hausdorff Domain
Theory, profile 10000000000100010000001; Type A (ZFC)]. Does there exist a $T_0$ space that is
$T_D$, is not a $d$-space, is core-compact, is not compact, is not locally compact, is coherent,
is not countable, is not first countable, is a Baire space, does not have the Scott topology, and
is not second countable? -/
def DomainProfile10000000000100010000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      ¬(TopologyByExample.DSpace X) ∧
      TopologyByExample.CoreCompactSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(Countable X) ∧
      ¬(FirstCountableTopology X) ∧
      BaireSpace X ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      ¬(SecondCountableTopology X)

/-- Coherent core-compact spaces without local compactness, Tᴅ, non-Scott, non-d-space,
noncompact, uncountable, first but not second-countable, non-Baire [Topology by Example,
Non-Hausdorff Domain Theory, profile 10000000000100010000100; Type A (ZFC)]. Does there exist a
$T_0$ space that is $T_D$, is not a $d$-space, is core-compact, is not compact, is not locally
compact, is coherent, is first countable, is not second countable, is not a Baire space, does not
have the Scott topology, and is not countable? -/
def DomainProfile10000000000100010000100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      ¬(TopologyByExample.DSpace X) ∧
      TopologyByExample.CoreCompactSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      FirstCountableTopology X ∧
      ¬(SecondCountableTopology X) ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      ¬(Countable X)

/-- Coherent core-compact spaces without local compactness, Tᴅ, non-Scott, non-d-space,
noncompact, uncountable, first but not second-countable, Baire [Topology by Example, Non-Hausdorff
Domain Theory, profile 10000000000100010000101; Type A (ZFC)]. Does there exist a $T_0$ space that
is $T_D$, is not a $d$-space, is core-compact, is not compact, is not locally compact, is
coherent, is first countable, is not second countable, is a Baire space, does not have the Scott
topology, and is not countable? -/
def DomainProfile10000000000100010000101 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      ¬(TopologyByExample.DSpace X) ∧
      TopologyByExample.CoreCompactSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      FirstCountableTopology X ∧
      ¬(SecondCountableTopology X) ∧
      BaireSpace X ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      ¬(Countable X)

/-- Coherent core-compact spaces without local compactness, Tᴅ, non-Scott, non-d-space,
noncompact, uncountable, second-countable, non-Baire [Topology by Example, Non-Hausdorff Domain
Theory, profile 10000000000100010000110; Type A (ZFC)]. Does there exist a $T_0$ space that is
$T_D$, is not a $d$-space, is core-compact, is not compact, is not locally compact, is coherent,
is not countable, is second countable, is not a Baire space, does not have the Scott topology, and
is first countable? -/
def DomainProfile10000000000100010000110 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      ¬(TopologyByExample.DSpace X) ∧
      TopologyByExample.CoreCompactSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(Countable X) ∧
      SecondCountableTopology X ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      FirstCountableTopology X

/-- Coherent core-compact spaces without local compactness, Tᴅ, non-Scott, non-d-space,
noncompact, uncountable, second-countable, Baire [Topology by Example, Non-Hausdorff Domain
Theory, profile 10000000000100010000111; Type A (ZFC)]. Does there exist a $T_0$ space that is
$T_D$, is not a $d$-space, is core-compact, is not compact, is not locally compact, is coherent,
is not countable, is second countable, is a Baire space, does not have the Scott topology, and is
first countable? -/
def DomainProfile10000000000100010000111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      ¬(TopologyByExample.DSpace X) ∧
      TopologyByExample.CoreCompactSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(Countable X) ∧
      SecondCountableTopology X ∧
      BaireSpace X ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      FirstCountableTopology X

/-- Coherent core-compact spaces without local compactness, Tᴅ, non-Scott, non-d-space,
noncompact, countable, not first-countable, non-Baire [Topology by Example, Non-Hausdorff Domain
Theory, profile 10000000000100010001000; Type A (ZFC)]. Does there exist a $T_0$ space that is
$T_D$, is core-compact, is not compact, is not locally compact, is coherent, is countable, is not
first countable, is not a Baire space, is not a $d$-space, does not have the Scott topology, and
is not second countable? -/
def DomainProfile10000000000100010001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      TopologyByExample.CoreCompactSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      Countable X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.DSpace X) ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      ¬(SecondCountableTopology X)

/-- Coherent core-compact spaces without local compactness, Tᴅ, non-Scott, non-d-space,
noncompact, countable, not first-countable, Baire [Topology by Example, Non-Hausdorff Domain
Theory, profile 10000000000100010001001; Type A (ZFC)]. Does there exist a $T_0$ space that is
$T_D$, is core-compact, is not compact, is not locally compact, is coherent, is countable, is not
first countable, is a Baire space, is not a $d$-space, does not have the Scott topology, and is
not second countable? -/
def DomainProfile10000000000100010001001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      TopologyByExample.CoreCompactSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      Countable X ∧
      ¬(FirstCountableTopology X) ∧
      BaireSpace X ∧
      ¬(TopologyByExample.DSpace X) ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      ¬(SecondCountableTopology X)

/-- Coherent core-compact spaces without local compactness, Tᴅ, non-Scott, non-d-space,
noncompact, countable, second-countable, non-Baire [Topology by Example, Non-Hausdorff Domain
Theory, profile 10000000000100010001110; Type A (ZFC)]. Does there exist a $T_0$ space that is
$T_D$, is core-compact, is not compact, is not locally compact, is coherent, is countable, is
second countable, is not a Baire space, is not a $d$-space, does not have the Scott topology, and
is first countable? -/
def DomainProfile10000000000100010001110 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      TopologyByExample.CoreCompactSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      Countable X ∧
      SecondCountableTopology X ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.DSpace X) ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      FirstCountableTopology X

/-- Coherent core-compact spaces without local compactness, Tᴅ, non-Scott, non-d-space,
noncompact, countable, second-countable, Baire [Topology by Example, Non-Hausdorff Domain Theory,
profile 10000000000100010001111; Type A (ZFC)]. Does there exist a $T_0$ space that is $T_D$, is
core-compact, is not compact, is not locally compact, is coherent, is countable, is second
countable, is a Baire space, is not a $d$-space, does not have the Scott topology, and is first
countable? -/
def DomainProfile10000000000100010001111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      TopologyByExample.CoreCompactSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      Countable X ∧
      SecondCountableTopology X ∧
      BaireSpace X ∧
      ¬(TopologyByExample.DSpace X) ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      FirstCountableTopology X

/-- Coherent locally compact Tᴅ spaces without a compact-open basis, noncompact, countable, not
first-countable, non-Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
10000000000101010001000; Type A (ZFC)]. Does there exist a $T_0$ space that is $T_D$, is not a
$d$-space, is not compact, is locally compact, does not have a basis of compact open sets, is
coherent, is countable, is not first countable, is not a Baire space, does not have the Scott
topology, and is not second countable? -/
def DomainProfile10000000000101010001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      ¬(TopologyByExample.DSpace X) ∧
      ¬(CompactSpace X) ∧
      LocallyCompactSpace X ∧
      ¬(PrespectralSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      Countable X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      ¬(SecondCountableTopology X)

/-- Coherent locally compact Tᴅ spaces without a compact-open basis, noncompact, countable, not
first-countable, Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
10000000000101010001001; Type A (ZFC)]. Does there exist a $T_0$ space that is $T_D$, is not a
$d$-space, is not compact, is locally compact, does not have a basis of compact open sets, is
coherent, is countable, is not first countable, is a Baire space, does not have the Scott
topology, and is not second countable? -/
def DomainProfile10000000000101010001001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      ¬(TopologyByExample.DSpace X) ∧
      ¬(CompactSpace X) ∧
      LocallyCompactSpace X ∧
      ¬(PrespectralSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      Countable X ∧
      ¬(FirstCountableTopology X) ∧
      BaireSpace X ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      ¬(SecondCountableTopology X)

/-- Coherent locally compact Tᴅ spaces without a compact-open basis, noncompact, countable,
second-countable, non-Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
10000000000101010001110; Type A (ZFC)]. Does there exist a $T_0$ space that is $T_D$, is not a
$d$-space, is not compact, is locally compact, does not have a basis of compact open sets, is
coherent, is countable, is second countable, is not a Baire space, does not have the Scott
topology, and is first countable? -/
def DomainProfile10000000000101010001110 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      ¬(TopologyByExample.DSpace X) ∧
      ¬(CompactSpace X) ∧
      LocallyCompactSpace X ∧
      ¬(PrespectralSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      Countable X ∧
      SecondCountableTopology X ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      FirstCountableTopology X

/-- Coherent locally compact Tᴅ spaces without a compact-open basis, noncompact, countable,
second-countable, Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
10000000000101010001111; Type A (ZFC)]. Does there exist a $T_0$ space that is $T_D$, is not a
$d$-space, is not compact, is locally compact, does not have a basis of compact open sets, is
coherent, is countable, is second countable, is a Baire space, does not have the Scott topology,
and is first countable? -/
def DomainProfile10000000000101010001111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      ¬(TopologyByExample.DSpace X) ∧
      ¬(CompactSpace X) ∧
      LocallyCompactSpace X ∧
      ¬(PrespectralSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      Countable X ∧
      SecondCountableTopology X ∧
      BaireSpace X ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      FirstCountableTopology X

/-- Coherent core-compact spaces without local compactness, Tᴅ, non-Scott, non-d-space, compact,
uncountable, not first-countable, non-Baire [Topology by Example, Non-Hausdorff Domain Theory,
profile 10000000000110010000000; Type A (ZFC)]. Does there exist a $T_0$ space that is $T_D$, is
not a $d$-space, is core-compact, is compact, is not locally compact, is coherent, is not
countable, is not first countable, is not a Baire space, does not have the Scott topology, and is
not second countable? -/
def DomainProfile10000000000110010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      ¬(TopologyByExample.DSpace X) ∧
      TopologyByExample.CoreCompactSpace X ∧
      CompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(Countable X) ∧
      ¬(FirstCountableTopology X) ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      ¬(SecondCountableTopology X)

/-- Coherent core-compact spaces without local compactness, Tᴅ, non-Scott, non-d-space, compact,
uncountable, not first-countable, Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
10000000000110010000001; Type A (ZFC)]. Does there exist a $T_0$ space that is $T_D$, is not a
$d$-space, is core-compact, is compact, is not locally compact, is coherent, is not countable, is
not first countable, is a Baire space, does not have the Scott topology, and is not second
countable? -/
def DomainProfile10000000000110010000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      ¬(TopologyByExample.DSpace X) ∧
      TopologyByExample.CoreCompactSpace X ∧
      CompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(Countable X) ∧
      ¬(FirstCountableTopology X) ∧
      BaireSpace X ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      ¬(SecondCountableTopology X)

/-- Coherent core-compact spaces without local compactness, Tᴅ, non-Scott, non-d-space, compact,
uncountable, first but not second-countable, non-Baire [Topology by Example, Non-Hausdorff Domain
Theory, profile 10000000000110010000100; Type A (ZFC)]. Does there exist a $T_0$ space that is
$T_D$, is not a $d$-space, is core-compact, is compact, is not locally compact, is coherent, is
first countable, is not second countable, is not a Baire space, does not have the Scott topology,
and is not countable? -/
def DomainProfile10000000000110010000100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      ¬(TopologyByExample.DSpace X) ∧
      TopologyByExample.CoreCompactSpace X ∧
      CompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      FirstCountableTopology X ∧
      ¬(SecondCountableTopology X) ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      ¬(Countable X)

/-- Coherent core-compact spaces without local compactness, Tᴅ, non-Scott, non-d-space, compact,
uncountable, first but not second-countable, Baire [Topology by Example, Non-Hausdorff Domain
Theory, profile 10000000000110010000101; Type A (ZFC)]. Does there exist a $T_0$ space that is
$T_D$, is not a $d$-space, is core-compact, is compact, is not locally compact, is coherent, is
first countable, is not second countable, is a Baire space, does not have the Scott topology, and
is not countable? -/
def DomainProfile10000000000110010000101 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      ¬(TopologyByExample.DSpace X) ∧
      TopologyByExample.CoreCompactSpace X ∧
      CompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      FirstCountableTopology X ∧
      ¬(SecondCountableTopology X) ∧
      BaireSpace X ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      ¬(Countable X)

/-- Coherent core-compact spaces without local compactness, Tᴅ, non-Scott, non-d-space, compact,
uncountable, second-countable, non-Baire [Topology by Example, Non-Hausdorff Domain Theory,
profile 10000000000110010000110; Type A (ZFC)]. Does there exist a $T_0$ space that is $T_D$, is
not a $d$-space, is core-compact, is compact, is not locally compact, is coherent, is not
countable, is second countable, is not a Baire space, does not have the Scott topology, and is
first countable? -/
def DomainProfile10000000000110010000110 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      ¬(TopologyByExample.DSpace X) ∧
      TopologyByExample.CoreCompactSpace X ∧
      CompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(Countable X) ∧
      SecondCountableTopology X ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      FirstCountableTopology X

/-- Coherent core-compact spaces without local compactness, Tᴅ, non-Scott, non-d-space, compact,
uncountable, second-countable, Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
10000000000110010000111; Type A (ZFC)]. Does there exist a $T_0$ space that is $T_D$, is not a
$d$-space, is core-compact, is compact, is not locally compact, is coherent, is not countable, is
second countable, is a Baire space, does not have the Scott topology, and is first countable? -/
def DomainProfile10000000000110010000111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      ¬(TopologyByExample.DSpace X) ∧
      TopologyByExample.CoreCompactSpace X ∧
      CompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(Countable X) ∧
      SecondCountableTopology X ∧
      BaireSpace X ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      FirstCountableTopology X

/-- Coherent core-compact spaces without local compactness, Tᴅ, non-Scott, non-d-space, compact,
countable, not first-countable, non-Baire [Topology by Example, Non-Hausdorff Domain Theory,
profile 10000000000110010001000; Type A (ZFC)]. Does there exist a $T_0$ space that is $T_D$, is
core-compact, is compact, is not locally compact, is coherent, is countable, is not first
countable, is not a Baire space, is not a $d$-space, does not have the Scott topology, and is not
second countable? -/
def DomainProfile10000000000110010001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      TopologyByExample.CoreCompactSpace X ∧
      CompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      Countable X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.DSpace X) ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      ¬(SecondCountableTopology X)

/-- Coherent core-compact spaces without local compactness, Tᴅ, non-Scott, non-d-space, compact,
countable, not first-countable, Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
10000000000110010001001; Type A (ZFC)]. Does there exist a $T_0$ space that is $T_D$, is
core-compact, is compact, is not locally compact, is coherent, is countable, is not first
countable, is a Baire space, is not a $d$-space, does not have the Scott topology, and is not
second countable? -/
def DomainProfile10000000000110010001001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      TopologyByExample.CoreCompactSpace X ∧
      CompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      Countable X ∧
      ¬(FirstCountableTopology X) ∧
      BaireSpace X ∧
      ¬(TopologyByExample.DSpace X) ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      ¬(SecondCountableTopology X)

/-- Coherent core-compact spaces without local compactness, Tᴅ, non-Scott, non-d-space, compact,
countable, second-countable, non-Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
10000000000110010001110; Type A (ZFC)]. Does there exist a $T_0$ space that is $T_D$, is
core-compact, is compact, is not locally compact, is coherent, is countable, is second countable,
is not a Baire space, is not a $d$-space, does not have the Scott topology, and is first
countable? -/
def DomainProfile10000000000110010001110 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      TopologyByExample.CoreCompactSpace X ∧
      CompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      Countable X ∧
      SecondCountableTopology X ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.DSpace X) ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      FirstCountableTopology X

/-- Coherent core-compact spaces without local compactness, Tᴅ, non-Scott, non-d-space, compact,
countable, second-countable, Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
10000000000110010001111; Type A (ZFC)]. Does there exist a $T_0$ space that is $T_D$, is
core-compact, is compact, is not locally compact, is coherent, is countable, is second countable,
is a Baire space, is not a $d$-space, does not have the Scott topology, and is first countable? -/
def DomainProfile10000000000110010001111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      TopologyByExample.CoreCompactSpace X ∧
      CompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      Countable X ∧
      SecondCountableTopology X ∧
      BaireSpace X ∧
      ¬(TopologyByExample.DSpace X) ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      FirstCountableTopology X

/-- Coherent locally compact Tᴅ spaces without a compact-open basis, compact, countable, not
first-countable, non-Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
10000000000111010001000; Type A (ZFC)]. Does there exist a $T_0$ space that is $T_D$, is not a
$d$-space, is compact, is locally compact, does not have a basis of compact open sets, is
coherent, is countable, is not first countable, is not a Baire space, does not have the Scott
topology, and is not second countable? -/
def DomainProfile10000000000111010001000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      ¬(TopologyByExample.DSpace X) ∧
      CompactSpace X ∧
      LocallyCompactSpace X ∧
      ¬(PrespectralSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      Countable X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      ¬(SecondCountableTopology X)

/-- Coherent locally compact Tᴅ spaces without a compact-open basis, compact, countable, not
first-countable, Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
10000000000111010001001; Type A (ZFC)]. Does there exist a $T_0$ space that is $T_D$, is not a
$d$-space, is compact, is locally compact, does not have a basis of compact open sets, is
coherent, is countable, is not first countable, is a Baire space, does not have the Scott
topology, and is not second countable? -/
def DomainProfile10000000000111010001001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      ¬(TopologyByExample.DSpace X) ∧
      CompactSpace X ∧
      LocallyCompactSpace X ∧
      ¬(PrespectralSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      Countable X ∧
      ¬(FirstCountableTopology X) ∧
      BaireSpace X ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      ¬(SecondCountableTopology X)

/-- Coherent locally compact Tᴅ spaces without a compact-open basis, compact, countable,
second-countable, non-Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
10000000000111010001110; Type A (ZFC)]. Does there exist a $T_0$ space that is $T_D$, is not a
$d$-space, is compact, is locally compact, does not have a basis of compact open sets, is
coherent, is countable, is second countable, is not a Baire space, does not have the Scott
topology, and is first countable? -/
def DomainProfile10000000000111010001110 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      ¬(TopologyByExample.DSpace X) ∧
      CompactSpace X ∧
      LocallyCompactSpace X ∧
      ¬(PrespectralSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      Countable X ∧
      SecondCountableTopology X ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      FirstCountableTopology X

/-- Coherent locally compact Tᴅ spaces without a compact-open basis, compact, countable,
second-countable, Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
10000000000111010001111; Type A (ZFC)]. Does there exist a $T_0$ space that is $T_D$, is not a
$d$-space, is compact, is locally compact, does not have a basis of compact open sets, is
coherent, is countable, is second countable, is a Baire space, does not have the Scott topology,
and is first countable? -/
def DomainProfile10000000000111010001111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      ¬(TopologyByExample.DSpace X) ∧
      CompactSpace X ∧
      LocallyCompactSpace X ∧
      ¬(PrespectralSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      Countable X ∧
      SecondCountableTopology X ∧
      BaireSpace X ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      FirstCountableTopology X

/-- Coherent core-compact spaces without local compactness, Tᴅ, non-Scott, d-space, noncompact,
uncountable, not first-countable, non-Baire [Topology by Example, Non-Hausdorff Domain Theory,
profile 10001000000100010000000; Type A (ZFC)]. Does there exist a $T_0$ space that is $T_D$, is
not T₁, is a $d$-space, is core-compact, is not compact, is not locally compact, is coherent, is
not first countable, is not a Baire space, does not have the Scott topology, is not countable, is
not second countable, and is not well-filtered? -/
def DomainProfile10001000000100010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      ¬(T1Space X) ∧
      TopologyByExample.DSpace X ∧
      TopologyByExample.CoreCompactSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      ¬(Countable X) ∧
      ¬(SecondCountableTopology X) ∧
      ¬(TopologyByExample.WellFilteredSpace X)

/-- Coherent core-compact spaces without local compactness, Tᴅ, non-Scott, d-space, noncompact,
uncountable, not first-countable, Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
10001000000100010000001; Type A (ZFC)]. Does there exist a $T_0$ space that is $T_D$, is not T₁,
is a $d$-space, is core-compact, is not compact, is not locally compact, is coherent, is not first
countable, is a Baire space, does not have the Scott topology, is not countable, is not second
countable, and is not well-filtered? -/
def DomainProfile10001000000100010000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      ¬(T1Space X) ∧
      TopologyByExample.DSpace X ∧
      TopologyByExample.CoreCompactSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(FirstCountableTopology X) ∧
      BaireSpace X ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      ¬(Countable X) ∧
      ¬(SecondCountableTopology X) ∧
      ¬(TopologyByExample.WellFilteredSpace X)

/-- Coherent core-compact spaces without local compactness, Tᴅ, non-Scott, d-space, compact,
uncountable, not first-countable, non-Baire [Topology by Example, Non-Hausdorff Domain Theory,
profile 10001000000110010000000; Type A (ZFC)]. Does there exist a $T_0$ space that is $T_D$, is
not T₁, is a $d$-space, is core-compact, is compact, is not locally compact, is coherent, is not
first countable, is not a Baire space, does not have the Scott topology, is not countable, is not
second countable, and is not well-filtered? -/
def DomainProfile10001000000110010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      ¬(T1Space X) ∧
      TopologyByExample.DSpace X ∧
      TopologyByExample.CoreCompactSpace X ∧
      CompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(BaireSpace X) ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      ¬(Countable X) ∧
      ¬(SecondCountableTopology X) ∧
      ¬(TopologyByExample.WellFilteredSpace X)

/-- Coherent core-compact spaces without local compactness, Tᴅ, non-Scott, d-space, compact,
uncountable, not first-countable, Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
10001000000110010000001; Type A (ZFC)]. Does there exist a $T_0$ space that is $T_D$, is not T₁,
is a $d$-space, is core-compact, is compact, is not locally compact, is coherent, is not first
countable, is a Baire space, does not have the Scott topology, is not countable, is not second
countable, and is not well-filtered? -/
def DomainProfile10001000000110010000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.TDSpace X ∧
      ¬(T1Space X) ∧
      TopologyByExample.DSpace X ∧
      TopologyByExample.CoreCompactSpace X ∧
      CompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(FirstCountableTopology X) ∧
      BaireSpace X ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      ¬(Countable X) ∧
      ¬(SecondCountableTopology X) ∧
      ¬(TopologyByExample.WellFilteredSpace X)

/-- Coherent core-compact spaces without local compactness, T₁, non-Scott, d-space, noncompact,
uncountable, not first-countable, non-Baire [Topology by Example, Non-Hausdorff Domain Theory,
profile 11001000000100010000000; Type A (ZFC)]. Does there exist a $T_0$ space that is T₁, is
core-compact, is not compact, is not locally compact, is coherent, is not first countable, is not
a Baire space, is $T_D$, is a $d$-space, does not have the Scott topology, is not countable, is
not second countable, and is not well-filtered? -/
def DomainProfile11001000000100010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      T1Space X ∧
      TopologyByExample.CoreCompactSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(BaireSpace X) ∧
      TopologyByExample.TDSpace X ∧
      TopologyByExample.DSpace X ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      ¬(Countable X) ∧
      ¬(SecondCountableTopology X) ∧
      ¬(TopologyByExample.WellFilteredSpace X)

/-- Coherent core-compact spaces without local compactness, T₁, non-Scott, d-space, noncompact,
uncountable, not first-countable, Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
11001000000100010000001; Type A (ZFC)]. Does there exist a $T_0$ space that is T₁, is
core-compact, is not compact, is not locally compact, is coherent, is a Baire space, is $T_D$, is
a $d$-space, does not have the Scott topology, is not countable, is not first countable, is not
second countable, and is not well-filtered? -/
def DomainProfile11001000000100010000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      T1Space X ∧
      TopologyByExample.CoreCompactSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      BaireSpace X ∧
      TopologyByExample.TDSpace X ∧
      TopologyByExample.DSpace X ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      ¬(Countable X) ∧
      ¬(FirstCountableTopology X) ∧
      ¬(SecondCountableTopology X) ∧
      ¬(TopologyByExample.WellFilteredSpace X)

/-- Coherent core-compact spaces without local compactness, T₁, non-Scott, d-space, compact,
uncountable, not first-countable, non-Baire [Topology by Example, Non-Hausdorff Domain Theory,
profile 11001000000110010000000; Type A (ZFC)]. Does there exist a $T_0$ space that is T₁, is
core-compact, is compact, is not locally compact, is coherent, is not first countable, is not a
Baire space, is $T_D$, is a $d$-space, does not have the Scott topology, is not countable, is not
second countable, and is not well-filtered? -/
def DomainProfile11001000000110010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      T1Space X ∧
      TopologyByExample.CoreCompactSpace X ∧
      CompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(BaireSpace X) ∧
      TopologyByExample.TDSpace X ∧
      TopologyByExample.DSpace X ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      ¬(Countable X) ∧
      ¬(SecondCountableTopology X) ∧
      ¬(TopologyByExample.WellFilteredSpace X)

/-- Coherent core-compact spaces without local compactness, T₁, non-Scott, d-space, compact,
uncountable, not first-countable, Baire [Topology by Example, Non-Hausdorff Domain Theory, profile
11001000000110010000001; Type A (ZFC)]. Does there exist a $T_0$ space that is T₁, is
core-compact, is compact, is not locally compact, is coherent, is a Baire space, is $T_D$, is a
$d$-space, does not have the Scott topology, is not countable, is not first countable, is not
second countable, and is not well-filtered? -/
def DomainProfile11001000000110010000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      T1Space X ∧
      TopologyByExample.CoreCompactSpace X ∧
      CompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.CoherentSpace X ∧
      BaireSpace X ∧
      TopologyByExample.TDSpace X ∧
      TopologyByExample.DSpace X ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      ¬(Countable X) ∧
      ¬(FirstCountableTopology X) ∧
      ¬(SecondCountableTopology X) ∧
      ¬(TopologyByExample.WellFilteredSpace X)

/-- Noncompact coherent locally compact nonsober Scott dcpos without first countability, non-Baire
[Topology by Example, Non-Hausdorff Domain Theory, profile 00001000100101010000000; Type A (ZFC)].
Does there exist a $T_0$ space that has the Scott topology, is a $d$-space, is locally compact, is
coherent, is not sober, is not first countable, is not compact, and is not a Baire space? -/
def DomainProfile00001000100101010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.ScottTopologySpace X ∧
      TopologyByExample.DSpace X ∧
      LocallyCompactSpace X ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(TopologyByExample.SoberSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      ¬(CompactSpace X) ∧
      ¬(BaireSpace X)

/-- Noncompact coherent locally compact nonsober Scott dcpos without first countability, Baire
[Topology by Example, Non-Hausdorff Domain Theory, profile 00001000100101010000001; Type A (ZFC)].
Does there exist a $T_0$ space that has the Scott topology, is a $d$-space, is locally compact, is
coherent, is not sober, is not first countable, is not compact, and is a Baire space? -/
def DomainProfile00001000100101010000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.ScottTopologySpace X ∧
      TopologyByExample.DSpace X ∧
      LocallyCompactSpace X ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(TopologyByExample.SoberSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      ¬(CompactSpace X) ∧
      BaireSpace X

/-- Compact coherent locally compact nonsober Scott dcpos without first countability, non-Baire
[Topology by Example, Non-Hausdorff Domain Theory, profile 00001000100111010000000; Type A (ZFC)].
Does there exist a $T_0$ space that has the Scott topology, is a $d$-space, is locally compact, is
coherent, is not sober, is not first countable, is compact, and is not a Baire space? -/
def DomainProfile00001000100111010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.ScottTopologySpace X ∧
      TopologyByExample.DSpace X ∧
      LocallyCompactSpace X ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(TopologyByExample.SoberSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      CompactSpace X ∧
      ¬(BaireSpace X)

/-- Compact coherent locally compact nonsober Scott dcpos without first countability, Baire
[Topology by Example, Non-Hausdorff Domain Theory, profile 00001000100111010000001; Type A (ZFC)].
Does there exist a $T_0$ space that has the Scott topology, is a $d$-space, is locally compact, is
coherent, is not sober, is not first countable, is compact, and is a Baire space? -/
def DomainProfile00001000100111010000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.ScottTopologySpace X ∧
      TopologyByExample.DSpace X ∧
      LocallyCompactSpace X ∧
      TopologyByExample.CoherentSpace X ∧
      ¬(TopologyByExample.SoberSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      CompactSpace X ∧
      BaireSpace X

end TopologyByExample.OpenProblems.DomainProfiles
