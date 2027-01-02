/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.WAnchors.Four
public import TopologyByExample.Theorems.ScottGames.ScottGame.Plain
public import TopologyByExample.Theorems.ScottGames.ScottGame.Lattice
public import TopologyByExample.Theorems.ScottGames.ScottGame.RowExample
public import TopologyByExample.Theorems.CoherentLocalScottSobriety

/-!
# Seven profiles for an extension of the domain-theory study

The coordinates have the order at PR 3098, with W-space appended.
Realization includes the ambient T₀ hypothesis. Each entry, including
the negative ones, is checked here.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ScottGame.Study

open SetTheory WAnchors.Profiles

/-- The original twenty-three coordinates, followed by the new one. -/
def values (X : Type) [TopologicalSpace X] : List Prop :=
  [TDSpace X, T1Space X, KCSpace X, T2Space X, DSpace X, WellFilteredSpace X,
    SoberSpace X, AlexandrovDiscrete X, ScottTopologySpace X, BSpace X, CSpace X,
    CoreCompactSpace X, CompactSpace X, LocallyCompactSpace X, PrespectralSpace X,
    CoherentSpace X, NoetherianSpace X, ZeroDimensionalSpace X, Finite X, Countable X,
    FirstCountableTopology X, SecondCountableTopology X, BaireSpace X, WSpace X]

/-- A realization in the study. -/
def Realized (v : List Prop) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), T0Space X ∧ values X = v

/-- The common pattern of the missing Scott profiles with no
compact-open basis, with a parameter for first countability. -/
def scottRow (d wf sober core compact lc coherent first baire : Prop) : List Prop :=
  [False, False, False, False, d, wf, sober, False, True, False, False, core, compact, lc,
    False, coherent, False, False, False, False, first, False, baire, True]

/-- The two 24-property profiles of the complete lattices. -/
def latticeRow (core : Prop) :=
  scottRow True True True core True core True False True

/-- The four profiles of the nonsober example and its extensions. -/
def nonsoberRow (compact baire : Prop) :=
  scottRow True False False True compact True False False baire

/-- The profile of the space of rows with tips. -/
def t1Row : List Prop :=
  [True, True, False, False, True, False, False, False, False, False, False, False,
    True, False, False, True, False, False, False, False, False, False, True, True]

variable {X : Type} [TopologicalSpace X] [T0Space X] [WSpace X]

private theorem common (hf : ¬FirstCountableTopology X) (hk : ¬KCSpace X)
    (hp : ¬PrespectralSpace X) :
    values X =
      [TDSpace X, T1Space X, False, False, DSpace X, WellFilteredSpace X, SoberSpace X,
       False, ScottTopologySpace X, False, False, CoreCompactSpace X, CompactSpace X,
       LocallyCompactSpace X, False, CoherentSpace X, False, False, False, False, False,
       False, BaireSpace X, True] := by
  have h2 : ¬T2Space X := fun _ ↦ hk kcSpace_of_t2Space
  have ha : ¬AlexandrovDiscrete X := fun _ ↦ hf inferInstance
  have hc : ¬CSpace X := fun _ ↦ hf first_of_c
  have hb : ¬BSpace X := fun _ ↦ hc cSpace_of_bSpace
  have hn : ¬NoetherianSpace X := fun _ ↦ hp inferInstance
  have hz : ¬ZeroDimensionalSpace X := fun _ ↦ h2 inferInstance
  have hcount : ¬Countable X := by
    intro h
    have : LocallyCountableSpace X := ⟨fun _ ↦ ⟨univ, Filter.univ_mem, to_countable _⟩⟩
    exact hf WSpace.of_locally_countable
  have hfin : ¬Finite X := fun _ ↦ hcount inferInstance
  have hs : ¬SecondCountableTopology X := fun _ ↦ hf inferInstance
  simp only [values, hf, hk, hp, h2, ha, hc, hb, hn, hz, hcount, hfin, hs,
    show WSpace X from inferInstance]

theorem scott [ScottTopologySpace X] [DSpace X] (hf : ¬FirstCountableTopology X) :
    values X = scottRow True (WellFilteredSpace X) (SoberSpace X) (CoreCompactSpace X)
      (CompactSpace X) (LocallyCompactSpace X) (CoherentSpace X) False (BaireSpace X) := by
  have ht : ¬TDSpace X := by
    intro h
    have : AlexandrovDiscrete X := alexandrovDiscrete_of_tdSpace_of_scott
    exact hf inferInstance
  have ht1 : ¬T1Space X := fun _ ↦ ht tdSpace_of_t1Space
  have hk : ¬KCSpace X := fun h ↦ ht1 ⟨fun _ ↦ h.isClosed_of_isCompact _ isCompact_singleton⟩
  have hp : ¬PrespectralSpace X := fun _ ↦ hf first_of_compact_open
  rw [common hf hk hp]
  simp only [scottRow, ht, ht1, show DSpace X from inferInstance,
    show ScottTopologySpace X from inferInstance]

theorem rows_t1 : Realized t1Row := by
  open RowsT1 in
    exact ⟨X, inferInstance, inferInstance, by
      have hl : ¬LocallyCompactSpace X := fun _ ↦ not_core coreCompactSpace_of_locallyCompactSpace
      have hp : ¬PrespectralSpace X := fun _ ↦ hl inferInstance
      have hs : ¬SoberSpace X := fun _ ↦ not_well_filtered wellFilteredSpace_of_soberSpace
      rw [common not_first not_kc hp]
      simp only [t1Row, tdSpace_of_t1Space (X := X), show T1Space X from inferInstance,
        dSpace_of_t1Space (X := X), not_well_filtered, hs, not_scott, not_core, hl,
        show CompactSpace X from inferInstance, show CoherentSpace X from inferInstance,
        show BaireSpace X from inferInstance]⟩

theorem plain : Realized (latticeRow False) := by
  let Y := Columns.X Columns.plain
  refine ⟨Y, inferInstance, inferInstance, ?_⟩
  have hl : ¬LocallyCompactSpace Y :=
    fun _ ↦ Columns.not_core coreCompactSpace_of_locallyCompactSpace
  have hn : ¬CoreCompactSpace Y := Columns.not_core
  rw [scott (X := Y) (Columns.not_first _)]
  simp only [latticeRow, wellFilteredSpace_of_soberSpace (X := Y),
    show SoberSpace Y from inferInstance, hn, show CompactSpace Y from inferInstance,
    hl, show CoherentSpace Y from inferInstance, show BaireSpace Y from inferInstance]

theorem lattice (h : ExistsLuzinSet) : Realized (latticeRow True) := by
  obtain ⟨Y, _, _, _, _, _, hs, hk, hc, hl, hb, _, hf, _⟩ := Columns.lattice_example h
  have : T0Space Y := DSpace.t0
  refine ⟨Y, inferInstance, inferInstance, ?_⟩
  rw [scott hf]
  simp only [latticeRow, wellFilteredSpace_of_soberSpace (X := Y), hs,
    coreCompactSpace_of_locallyCompactSpace (X := Y), hk, hl, hc, hb]

theorem nonsober_of_example {k b : Prop}
    (he : ∃ (B : Type) (_ : TopologicalSpace B), ExampleAt B k b) :
    Realized (nonsoberRow k b) := by
  obtain ⟨Y, _, hd, ht, hl, hw, _, _, hs, hk, hb⟩ := he
  have : T0Space Y := hd.t0
  have ho : CoreCompactSpace Y := coreCompactSpace_of_locallyCompactSpace
  have hnf : ¬FirstCountableTopology Y := fun _ ↦ hs FirstCountableScott.soberSpace
  have hn : ¬WellFilteredSpace Y := fun _ ↦ hs soberSpace_of_wellFiltered_of_locallyCompact
  have hc : ¬CoherentSpace Y := fun _ ↦ hs CoherentScott.soberSpace
  refine ⟨Y, inferInstance, inferInstance, ?_⟩
  rw [scott hnf, propext hk, propext hb]
  simp only [nonsoberRow, hn, hs, ho, hl, hc]

theorem nonsober (h : ExistsLuzinSet) (k b : Prop) : Realized (nonsoberRow k b) :=
  nonsober_of_example (four_luzin h k b)

end TopologyByExample.ScottGame.Study
