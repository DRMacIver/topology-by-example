/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Block
public import TopologyByExample.Slices.Dispersion.BridgePiece
public import TopologyByExample.Slices.Dispersion.SierpinskiProfile
public import TopologyByExample.Slices.Dispersion.Assembly
import all TopologyByExample.Slices.Dispersion.TailCover
import TopologyByExample.Theorems.PolishSpacesClassic1

/-!
# Assembling bridges with both dispersion signs

All factors here are simply connected and acyclic. After joining the chosen
factors, join the result to a Sierpiński space. This last step supplies a cut
point and prevents global and local arc connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal
open scoped unitInterval

namespace TopologyByExample.Pilot

open CWComplexes LocalHomotopy PilotBridge PolishSpaces Refinements

/-- Data retained on the intermediate space. The arc and cut signs are set at the end. -/
def Factor (X : Type) [TopologicalSpace X] (a b z p D m s c w F : Prop) : Prop :=
  (AlphaOne X ↔ a) ∧ (BaireSpace X ↔ b) ∧ (CountableDimensionalSpace X ↔ z) ∧
    (CountablePiWeight X ↔ p) ∧ (HasCountableDispersionSet X ↔ D) ∧
    (SemiContractible X ↔ m) ∧ (StronglyParacompactSpace X ↔ s) ∧
    (SubparacompactSpace X ↔ c) ∧ (WeightAtMostContinuum X ↔ w) ∧
    SimplyConnectedSpace X ∧ AcyclicSpace X ∧ (FixedPointProperty X ↔ F) ∧
    ∃ x : X, IsClosed {x}

/-- A space is available for this intermediate step. -/
def Supply (a b z p D m s c w F : Prop) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), Factor X a b z p D m s c w F

variable {a b z p D m s c w F a' b' z' p' D' m' s' c' w' F' : Prop}
  {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every contractible block supplies a simply connected acyclic factor. -/
theorem Block.factor (h : Block X a b p s c) :
    Factor X a b True p True True s c True True := by
  obtain ⟨ha, hb, hz, hp, hd, hs, hc, hw, ht, hf, hx⟩ := h
  exact ⟨ha, hb, iff_true_intro hz, hp, iff_true_intro hd,
    iff_true_intro (semi_of_weak weak_of_contractible), hs, hc, iff_true_intro hw,
    contractible_simplyConnected, contractible_acyclic, iff_true_intro hf, hx⟩

/-- Forget contractibility after recording its consequences. -/
theorem Available.supply (h : Available a b p s c) :
    Supply a b True p True True s c True True := by
  obtain ⟨Z, t, hh⟩ := h
  exact ⟨Z, t, hh.factor⟩

/-- A piece from the other half of the pilot can be used in a bridge too. -/
theorem Piece.supply {l A C : Prop} (h : Piece X b l m c A C) {x : X}
    (hx : IsClosed ({x} : Set X)) : Supply True b True True False m True c True True := by
  obtain ⟨ha, hb, hz, hp, hd, _, hm, hs, hc, ht, hh, hw, _, hf, _⟩ := h
  exact ⟨X, inferInstance, iff_true_intro ha, hb, iff_true_intro hz, iff_true_intro hp,
    iff_false_intro hd, hm, iff_true_intro hs, hc, iff_true_intro hw, ht, hh,
    iff_true_intro hf, x, hx⟩

/-- All ten variable signs are conjunctions. -/
theorem Factor.bridge {x : X} {y : Y} (h : Factor X a b z p D m s c w F)
    (k : Factor Y a' b' z' p' D' m' s' c' w' F') (hx : IsClosed ({x} : Set X))
    (hy : IsClosed ({y} : Set Y)) :
    Factor (Space x y) (a ∧ a') (b ∧ b') (z ∧ z') (p ∧ p') (D ∧ D') (m ∧ m')
      (s ∧ s') (c ∧ c') (w ∧ w') (F ∧ F') := by
  obtain ⟨ha, hb, hz, hp, hd, hm, hs, hc, hw, ht, hh, hf, _⟩ := h
  obtain ⟨ka, kb, kz, kp, kd, km, ks, kc, kw, kt, kh, kf, _⟩ := k
  have := simplyConnected x y
  refine ⟨(alpha_iff hx hy).trans (and_congr ha ka), (baire_iff hx hy).trans (and_congr hb kb),
    (countableDimensional_iff hx hy).trans (and_congr hz kz),
    (pi_iff hx hy).trans (and_congr hp kp),
    (hasCountableDispersionSet_iff hx hy).trans (and_congr hd kd),
    (semiContractible_iff hx hy).trans (and_congr hm km),
    (strong_iff hx hy).trans (and_congr hs ks), (subpara_iff hx hy).trans (and_congr hc kc),
    (weight_iff hx hy).trans (and_congr hw kw), inferInstance, ⟨inferInstance, ?_⟩,
    (fixedPointProperty_iff x y).trans (and_congr hf kf), _, closed_midpoint hx hy⟩
  intro n hn
  have := hh.vanish n hn
  have := kh.vanish n hn
  exact (assembly_surjective x y n).subsingleton

/-- Retrieve a point for the next join. -/
theorem Factor.point (h : Factor X a b z p D m s c w F) : ∃ x : X, IsClosed {x} := by
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, hx⟩ := h
  exact hx

/-- Compose two existence theorems without selecting the underlying types in advance. -/
theorem Supply.join (h : Supply a b z p D m s c w F) (k : Supply a' b' z' p' D' m' s' c' w' F') :
    Supply (a ∧ a') (b ∧ b') (z ∧ z') (p ∧ p') (D ∧ D') (m ∧ m')
      (s ∧ s') (c ∧ c') (w ∧ w') (F ∧ F') := by
  obtain ⟨Z, t, hZ⟩ := h
  obtain ⟨W, u, hW⟩ := k
  obtain ⟨x, hx⟩ := hZ.point
  obtain ⟨y, hy⟩ := hW.point
  exact ⟨Space x y, inferInstance, hZ.bridge hW hx hy⟩

/-- The one-point block makes no changes to the signs under conjunction. -/
theorem pointBlock : Block Unit True True True True True := by
  exact ⟨iff_true_intro alphaOne_of_firstCountable, iff_true_intro inferInstance,
    countableDimensional_of_subsingleton, iff_true_intro CountablePiWeight.of_second,
    ⟨univ, countable_univ, by simp [isTotallyDisconnected_empty]⟩,
    iff_true_intro strong_of_paracompact, iff_true_intro subparacompact_compact,
    ⟨_, isBasis_countableBasis _, (le_aleph0_iff_set_countable.mpr
      (countable_countableBasis _)).trans aleph0_le_continuum⟩,
    inferInstance, ⟨fun _ _ ↦ ⟨(), Subsingleton.elim _ _⟩⟩, (), isClosed_singleton⟩

/-- An identity for all ten signs. -/
theorem neutral : Supply True True True True True True True True True True :=
  ⟨Unit, inferInstance, pointBlock.factor⟩

/-- The Hilbert cube switches off dimension and countable dispersion. -/
theorem hilbert : Supply True True False True False True True True True True := by
  have := hilbertCube_contractible
  refine ⟨ℕ → I, inferInstance, iff_true_intro alphaOne_of_firstCountable,
    iff_true_intro inferInstance, iff_false_intro ?_, iff_true_intro CountablePiWeight.of_second,
    iff_false_intro hilbertCube_not_hasCountableDispersionSet,
    iff_true_intro (semi_of_weak weak_of_contractible), iff_true_intro strong_of_paracompact,
    iff_true_intro subparacompact_compact,
    iff_true_intro ⟨_, isBasis_countableBasis _, (le_aleph0_iff_set_countable.mpr
      (countable_countableBasis _)).trans aleph0_le_continuum⟩,
    contractible_simplyConnected, contractible_acyclic,
    iff_true_intro fixedPointProperty_hilbertCube, 0, isClosed_singleton⟩
  exact fun _ ↦ not_weaklyInfiniteDimensionalSpace_hilbertCube
    countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional


private theorem real_subpara : SubparacompactSpace ℝ := by
  let S (n : ℕ) := Icc (-(n : ℝ)) n
  refine subparacompact_of_closed_cover (fun n ↦ (Subtype.val : S n → ℝ))
    (fun _ ↦ isClosed_Icc.isClosedEmbedding_subtypeVal) ?_
    (fun n ↦ subparacompact_compact)
  intro x
  obtain ⟨n, hn⟩ := exists_nat_gt |x|
  exact ⟨n, ⟨x, abs_le.mp hn.le⟩, rfl⟩

/-- Use the real line to switch off the fixed-point property. -/
theorem line : Supply True True True True True True True True True False := by
  have := realLine_embeddableInRealLine
  exact ⟨ℝ, inferInstance, iff_true_intro alphaOne_of_firstCountable,
    iff_true_intro inferInstance, iff_true_intro embeddableInRealLine_countableDimensional,
    iff_true_intro CountablePiWeight.of_second,
    iff_true_intro embeddableInRealLine_hasCountableDispersionSet,
    iff_true_intro (semi_of_weak weak_of_contractible), iff_true_intro strong_of_paracompact,
    iff_true_intro real_subpara,
    iff_true_intro ⟨_, isBasis_countableBasis _, (le_aleph0_iff_set_countable.mpr
      (countable_countableBasis _)).trans aleph0_le_continuum⟩,
    contractible_simplyConnected, contractible_acyclic, iff_false_intro
      realLine_not_fixedPointProperty, 0, isClosed_singleton⟩

/-- A Sierpiński factor with a specified closed point. -/
theorem hub : Factor (Unit × Prop) True True True True True True True True True True := by
  obtain ⟨ha, hb, hz, hp, _, hs, hc, hw, ht, hf, _⟩ := pointBlock
  have := (PilotSierpinski.equivalence (X := Unit)).contractibleSpace
  exact ⟨PilotSierpinski.alphaOne_iff.trans ha, PilotSierpinski.baireSpace_iff.trans hb,
    iff_true_intro (PilotSierpinski.countableDimensionalSpace_iff.mpr hz),
    PilotSierpinski.countablePiWeight_iff.trans hp,
    iff_true_intro (PilotSierpinski.hasCountableDispersionSet_iff.mpr inferInstance),
    iff_true_intro (semi_of_weak weak_of_contractible),
    PilotSierpinski.stronglyParacompactSpace_iff.trans hs,
    PilotSierpinski.subparacompactSpace_iff.trans hc,
    iff_true_intro (PilotSierpinski.weightAtMostContinuum_iff.mpr hw),
    contractible_simplyConnected, contractible_acyclic,
    iff_true_intro (PilotSierpinski.fixedPointProperty_iff.mpr hf), ((), False),
    PilotSierpinski.closed_bottom isClosed_singleton⟩

/-- All sixteen signs after the final join. -/
def BridgeRow (X : Type) [TopologicalSpace X] (a b z p D m s c w F C : Prop) : Prop :=
  (Alpha.Space .one X ↔ a) ∧ (BaireSpace X ↔ b) ∧ (CountableDimensionalSpace X ↔ z) ∧
    (CountablePiWeight X ↔ p) ∧ FinitelyGeneratedHomologySpace X ∧
    (HasCountableDispersionSet X ↔ D) ∧ ¬LocallyArcConnectedSpace X ∧ (SemiContractible X ↔ m) ∧
    (StronglyParacompactSpace X ↔ s) ∧ (SubparacompactSpace X ↔ c) ∧
    TorsionFreeFundamentalGroupSpace X ∧ TrivialFirstHomologySpace X ∧
    (WeightAtMostContinuum X ↔ w) ∧ ¬ArcConnectedSpace X ∧ (FixedPointProperty X ↔ F) ∧
    (HasCutPoint X ↔ C)

/-- Join the specified factors to the hub, retaining all ten requested signs. -/
theorem Supply.realize (h : Supply a b z p D m s c w F) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), BridgeRow Z a b z p D m s c w F True := by
  obtain ⟨Z, t, hZ⟩ := h
  obtain ⟨x, hx⟩ := hZ.point
  let y : Unit × Prop := ((), False)
  have hy : IsClosed {y} := PilotSierpinski.closed_bottom isClosed_singleton
  have hjoined : Factor (Space x y) a b z p D m s c w F := by
    simpa only [and_true] using hZ.bridge hub hx hy
  obtain ⟨ha, hb, hz, hp, hd, hm, hs, hc, hw, ht, hh, hf, _⟩ := hjoined
  refine ⟨Space x y, inferInstance, alphaOne_iff.symm.trans ha, hb, hz, hp,
    acyclic_finitelyGeneratedHomology, hd,
    fun he ↦ PilotSierpinski.not_locallyArcConnectedSpace ((local_iff hx hy).mp he).2,
    hm, hs, hc, simplyConnected_torsionFreeFundamentalGroup, acyclic_trivialFirstHomology, hw,
    fun he ↦ PilotSierpinski.not_arcConnectedSpace ((arc_iff hx hy).mp he).2, hf, ?_⟩
  obtain ⟨_, _, _, _, _, _, _, _, _, hsimple, _⟩ := hZ
  have := (PilotSierpinski.equivalence (X := Unit)).contractibleSpace
  exact iff_true_intro ((hasCutPoint_iff hx hy).mpr ⟨inferInstance, inferInstance⟩)

end TopologyByExample.Pilot
