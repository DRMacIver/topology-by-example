/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.NoetherianSemiregular
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.TriageBatch4Theorems

/-!
# Noetherian semiregular spaces: thirteen catalogue questions

A Noetherian semiregular space has only finitely many open sets
(`TopologicalSpace.NoetherianSpace.finite_setOf_isOpen_of_semiregularSpace`). Such a space is
Alexandrov-discrete, second countable and Baire, so it is first countable, Fréchet–Urysohn,
sequential, radial, of countable tightness, hereditarily separable, separable, of weight at most
the continuum, a P-space and locally path connected, and it has a σ-locally finite base. This
answers TBE-OP-9070, 9729, 9731, 9767, 9805, 9870, 10228, 10504, 10605, 10606, 10618, 11008 and
11066 negatively.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.NoetherianSemiregular

open FrontierMined CompactHausdorff

/-- TBE-OP-9729. A Noetherian semiregular space is first countable. -/
theorem op9729 : ¬Curated100Frontier9729 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.secondCountableTopology_of_semiregularSpace (X := X)
  exact h inferInstance

/-- TBE-OP-9731. A Noetherian semiregular space is Fréchet–Urysohn. -/
theorem op9731 : ¬Curated100Frontier9731 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.secondCountableTopology_of_semiregularSpace (X := X)
  exact h inferInstance

/-- TBE-OP-9870. A Noetherian semiregular space is sequential. -/
theorem op9870 : ¬Curated100Frontier9870 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.secondCountableTopology_of_semiregularSpace (X := X)
  exact h inferInstance

/-- TBE-OP-9767. A Noetherian semiregular space has countable tightness. -/
theorem op9767 : ¬Curated100Frontier9767 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.secondCountableTopology_of_semiregularSpace (X := X)
  exact h sequential_countablyTight

/-- TBE-OP-10228. A Noetherian semiregular space is radial. -/
theorem op10228 : ¬Curated100Frontier10228 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.secondCountableTopology_of_semiregularSpace (X := X)
  exact h frechetUrysohn_radial

/-- TBE-OP-9805. A Noetherian semiregular space is Alexandrov-discrete. -/
theorem op9805 : ¬Curated100Frontier9805 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.alexandrovDiscrete_of_semiregularSpace (X := X)
  exact h inferInstance

/-- TBE-OP-10504. A Noetherian semiregular space is hereditarily separable: it is second
countable, and so is each of its subspaces. -/
theorem op10504 : ¬Curated100Frontier10504 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.secondCountableTopology_of_semiregularSpace (X := X)
  exact h ⟨fun _ ↦ inferInstance⟩

/-- TBE-OP-10605. A Noetherian semiregular space is separable. -/
theorem op10605 : ¬Curated100Frontier10605 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.secondCountableTopology_of_semiregularSpace (X := X)
  exact h inferInstance

/-- TBE-OP-10606. A Noetherian semiregular space has weight at most the continuum: its open sets
form a finite base. -/
theorem op10606 : ¬Curated100Frontier10606 := by
  rintro ⟨X, _, _, _, h⟩
  exact h ⟨⟨_, isTopologicalBasis_opens,
    (NoetherianSpace.finite_setOf_isOpen_of_semiregularSpace.countable.le_aleph0).trans
      Cardinal.aleph0_le_continuum⟩⟩

/-- TBE-OP-10618. A Noetherian semiregular space is a Baire space. -/
theorem op10618 : ¬Curated100Frontier10618 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.baireSpace_of_semiregularSpace (X := X)
  exact h inferInstance

/-- TBE-OP-9070. A Noetherian semiregular space has a σ-locally finite base. -/
theorem op9070 : ¬Curated100Frontier9070 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.secondCountableTopology_of_semiregularSpace (X := X)
  exact h inferInstance

/-- TBE-OP-11008. A Noetherian semiregular space is a P-space. -/
theorem op11008 : ¬Curated100Frontier11008 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.alexandrovDiscrete_of_semiregularSpace (X := X)
  exact h alexandrov_pSpace

/-- TBE-OP-11066. A Noetherian semiregular space is locally path connected. -/
theorem op11066 : ¬Curated100Frontier11066 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.alexandrovDiscrete_of_semiregularSpace (X := X)
  exact h inferInstance

end TopologyByExample.OpenProblems.Solutions.NoetherianSemiregular
