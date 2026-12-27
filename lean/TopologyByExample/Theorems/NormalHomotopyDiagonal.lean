/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalANRPolishFactor
public import TopologyByExample.Theorems.NormalHomotopyMetric
public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.GDeltaProperties

/-!
# Homotopy extension for targets with a Gδ diagonal

Factor the identity through an open Polish quotient. Injectivity
makes this quotient a homeomorphism and gives the homotopy extension
theorem. In particular this applies to submetrizable targets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace unitInterval

namespace TopologyByExample

variable {Y : Type*} [TopologicalSpace Y]

/-- An absolute neighbourhood retract for normal spaces with a Gδ
diagonal is Polish. -/
theorem IsNormalANR.polish_of_gdeltaDiagonal (hY : IsNormalANR Y)
    (hd : IsGδ (diagonal Y)) : PolishSpace Y := by
  have := hY.1
  have := hY.2.1
  have : T4Space Y := ⟨⟩
  obtain ⟨T, _, _, p, q, ho, -, he⟩ :=
    hY.open_polish_factor_of_diagonal (ContinuousMap.id _) hd
  have hi : Injective p := fun x y hxy ↦
    (he x).symm.trans ((congrArg q hxy).trans (he y))
  have := (IsOpenEmbedding.of_continuous_injective_isOpenMap p.continuous hi ho).isEmbedding
    |>.metrizableSpace
  exact hY.polish

/-- A submetrizable absolute neighbourhood retract for normal spaces
is Polish in its original topology. -/
theorem IsNormalANR.polish_of_submetrizable [SubmetrizableSpace Y] (hY : IsNormalANR Y) :
    PolishSpace Y :=
  hY.polish_of_gdeltaDiagonal gdeltaDiagonal_of_submetrizable

namespace NormalHomotopy

variable {X : Type*} [TopologicalSpace X] [NormalSpace X] {A : Set X}

/-- A Gδ diagonal on the absolute neighbourhood retract suffices for
homotopy extension from normal spaces. -/
theorem of_gdeltaDiagonal (hA : IsClosed A) (hY : IsNormalANR Y)
    (hd : IsGδ (diagonal Y)) (f : C(face A (0 : I), Y)) :
    ∃ F : C(X × I, Y), ∀ a : face A (0 : I), F a = f a := by
  have := hY.polish_of_gdeltaDiagonal hd
  exact of_polish hA hY f

/-- In particular, a coarser metrizable topology suffices. -/
theorem of_submetrizable [SubmetrizableSpace Y] (hA : IsClosed A) (hY : IsNormalANR Y)
    (f : C(face A (0 : I), Y)) :
    ∃ F : C(X × I, Y), ∀ a : face A (0 : I), F a = f a :=
  of_gdeltaDiagonal hA hY gdeltaDiagonal_of_submetrizable f

end NormalHomotopy

end TopologyByExample
