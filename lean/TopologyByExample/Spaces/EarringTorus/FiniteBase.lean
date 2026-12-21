/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EarringTorus.QEquiv
public import TopologyByExample.Spaces.EarringTorus.QNegative
public import TopologyByExample.Spaces.EarringTorus.QOrbits
public import TopologyByExample.Spaces.BeadHigman
import TopologyByExample.Spaces.EarringTorus.StepMoves
import TopologyByExample.Theorems.FiniteStepLoop
import TopologyByExample.Theorems.LeafBundle026
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Slices.FiniteT0.PromotedCorePart01

/-!
# The pinched earring over the finite four-block space

Use an essential loop constant on the complementary intervals of a finite
set. Reparametrisation within those intervals leaves finitely many orbits.
The base has nonabelian fundamental group but trivial first homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Topology unitInterval

namespace TopologyByExample.EarringTorus.FiniteBase

open CWComplexes FinitePoset.HigmanAspherical

theorem essential : ∃ x : hopCode.Space, ∃ a : Path x x, ¬a.Homotopic (Path.refl x) ∧
    ∃ D : Set I, D.Finite ∧ ∀ t : I, t ∉ D → ∀ᶠ u in 𝓝 t, a u = a t := by
  by_contra h
  have : SimplyConnectedSpace hopCode.Space := by
    refine simply_connected_iff_loops_nullhomotopic.mpr ⟨inferInstance, fun x p ↦ ?_⟩
    obtain ⟨q, hp, hd⟩ := finite_step_loop p
    apply hp.trans
    by_contra hn
    exact h ⟨x, q, hn, hd⟩
  exact hop_nonabelian simplyConnected_abelianFundamentalGroup

/-- A step representative of an essential loop. -/
def loop : Path essential.choose essential.choose := essential.choose_spec.choose

/-- The quotient attachment along the chosen loop. -/
abbrev Example := QSpace loop

theorem orbits : FinitelyManyOrbitsSpace Example :=
  qorbits loop (step_moves loop essential.choose_spec.choose_spec.2)

theorem semiContractible : LocalHomotopy.SemiContractible Example :=
  qsemi loop (LocalHomotopy.semi_of_lc
    (LocalHomotopy.lc_of_local LocalHomotopy.local_of_alexandrov))

theorem not_weak : ¬LocalHomotopy.WeakLocalSimple Example :=
  qnot_weak loop essential.choose_spec.choose_spec.1

theorem acyclic : AcyclicSpace Example :=
  (acyclicSpace_iff_of_homotopyEquiv (qequiv loop)).mpr hop_acyclic

theorem aspherical : AsphericalSpace Example :=
  (asphericalSpace_iff_of_homotopyEquiv (qequiv loop)).mpr asphericalSpace_hop

theorem torsionFree : TorsionFreeFundamentalGroupSpace Example :=
  (torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (qequiv loop)).mpr
    FinitePoset.torsionFreeFundamentalGroupSpace_of_aspherical

theorem nonabelian : ¬AbelianFundamentalGroupSpace Example :=
  fun h ↦ hop_nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv (qequiv loop)).mp h)

end TopologyByExample.EarringTorus.FiniteBase
