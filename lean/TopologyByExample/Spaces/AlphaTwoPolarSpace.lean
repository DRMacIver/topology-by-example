/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoPolarAmalgam
public import TopologyByExample.Spaces.FiniteEndsAlpha
public import TopologyByExample.Theorems.FrechetAlpha
public import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.TinyBundle015

/-!
# Two ends with mutually polar ideals

The natural numbers are isolated. Each extra point omits the members
of one ideal, and the other ideal describes its converging sets. The
absence of a separator for the gap prevents Hausdorff separation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.PolarGap

open TwoSidedGap

variable (G : Data)

/-- The countable space with the two polar ends. -/
abbrev Carrier := FiniteEnds.Space (ends G)

theorem compact : CompactSpace (Carrier G) :=
  FiniteEnds.compact _ (both_finite G)

theorem frechet : FrechetUrysohnSpace (Carrier G) :=
  FiniteEnds.frechet _ (frechet_test G)

theorem unique : UniqueSequentialLimitsSpace (Carrier G) :=
  FiniteEnds.unique _ (disjoint_polar G)

theorem kc : KCSpace (Carrier G) := by
  have := frechet G
  have := unique G
  exact kcSpace_of_sequentialSpace_uniqueSequentialLimitsSpace

theorem not_t2 : ¬ T2Space (Carrier G) := by
  intro h
  have hn := (FiniteEnds.tip_injective (ends G)).ne (by decide : false ≠ true)
  obtain ⟨U,V,hu,hv,hp,hq,hd⟩ := t2_separation hn
  apply inseparable G ((FiniteEnds.isOpen_iff _ _).mp hu _ hp)
    ((FiniteEnds.isOpen_iff _ _).mp hv _ hq)
  intro n
  exact or_iff_not_imp_left.mpr fun h ↦ disjoint_left.mp hd (not_not.mp h)

theorem not_kc_square : ¬ KCSpace (Carrier G × Carrier G) := by
  intro h
  have := compact G
  have : KCSquare (Carrier G) := ⟨h⟩
  exact not_t2 G t2Space_of_compactSpace_of_kcSquare

theorem alpha {k : Kind} (h : Amalgam (orth G) k) (h' : Amalgam (dual (orth G)) k) :
    Space k (Carrier G) := by
  apply FiniteEnds.alpha
  intro i S hs
  cases i with
  | false =>
    obtain ⟨A,ha,hi,hm,hc⟩ := h S (fun n ↦ ⟨(hs n).1,(dual_orth G).mp (hs n).2⟩)
    exact ⟨A,ha,hi,(dual_orth G).mpr hm,hc⟩
  | true => exact h' S hs

theorem strict_of_two (h : Space .two (Carrier G)) : StrictlyFrechetUrysohn (Carrier G) := by
  have := frechet G
  exact StrictlyFrechetUrysohn.of_alphaTwo

end TopologyByExample.Alpha.PolarGap
