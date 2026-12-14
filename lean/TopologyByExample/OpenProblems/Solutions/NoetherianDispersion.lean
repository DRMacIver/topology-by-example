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
import TopologyByExample.Theorems.NoetherianDispersion
import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Theorems.TriageBatch4Theorems
import TopologyByExample.Theorems.WeightBounds

/-!
# Size obstructions for Noetherian spaces

Biconnected Noetherian spaces are finite. This also applies when a single point
disperses the space. For a countable dispersion set the complement is finite,
so the whole space is countable.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

open Set Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.NoetherianDispersion

open FrontierMined CompactHausdorff

/-- TBE-OP-7490 — biconnected, Noetherian, not anticompact. -/
public theorem op7490 : ¬ Curated100Frontier7490 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (⟨fun s _ ↦ s.toFinite⟩)

/-- TBE-OP-7676 — biconnected, Noetherian, not second countable. -/
public theorem op7676 : ¬ Curated100Frontier7676 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-7683 — biconnected, Noetherian, not first countable. -/
public theorem op7683 : ¬ Curated100Frontier7683 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-7707 — biconnected, Noetherian, not countable. -/
public theorem op7707 : ¬ Curated100Frontier7707 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-7737 — has a dispersion point, Noetherian, not second countable. -/
public theorem op7737 : ¬ Curated100Frontier7737 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-7776 — has a dispersion point, Noetherian, not cardinality at most
$2^{\mathfrak{c}}$. -/
public theorem op7776 : ¬ Curated100Frontier7776 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (mk_le_aleph0.trans (aleph0_le_continuum.trans (cantor _).le))

/-- TBE-OP-7806 — has a dispersion point, Noetherian, not weight at most $\mathfrak{c}$. -/
public theorem op7806 : ¬ Curated100Frontier7806 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (countable_weightAtMostContinuum)

/-- TBE-OP-7861 — has a dispersion point, Noetherian, not anticompact. -/
public theorem op7861 : ¬ Curated100Frontier7861 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (⟨fun s _ ↦ s.toFinite⟩)

/-- TBE-OP-8120 — has a dispersion point, Noetherian, not countable tightness. -/
public theorem op8120 : ¬ Curated100Frontier8120 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (⟨fun s _ h ↦ ⟨s, Subset.rfl, s.to_countable, h⟩⟩)

/-- TBE-OP-8157 — has a dispersion point, Noetherian, not cardinality less than $\mathfrak{c}$.
-/
public theorem op8157 : ¬ Curated100Frontier8157 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (mk_le_aleph0.trans_lt aleph0_lt_continuum)

/-- TBE-OP-8169 — has a dispersion point, Noetherian, not Fréchet–Urysohn. -/
public theorem op8169 : ¬ Curated100Frontier8169 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-8320 — has a dispersion point, Noetherian, not radial. -/
public theorem op8320 : ¬ Curated100Frontier8320 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (frechetUrysohn_radial)

/-- TBE-OP-8332 — has a dispersion point, Noetherian, not sequential. -/
public theorem op8332 : ¬ Curated100Frontier8332 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-8343 — has a dispersion point, Noetherian, not hereditarily separable. -/
public theorem op8343 : ¬ Curated100Frontier8343 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (countable_hereditarilySeparable)

/-- TBE-OP-8498 — cardinality equal to $\mathfrak{c}$, has a dispersion point, Noetherian. -/
public theorem op8498 : ¬ Curated100Frontier8498 := by
  rintro ⟨X, _, h, _, _⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact (mk_le_aleph0.trans_lt aleph0_lt_continuum).ne h

/-- TBE-OP-8522 — has a countable dispersion set, Noetherian, not countable. -/
public theorem op8522 : ¬ Curated100Frontier8522 := by
  rintro ⟨X, _, _, _, h⟩
  have : Countable X := HasCountableDispersionSet.countable_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-8647 — biconnected, Noetherian, not cardinality less than $\mathfrak{c}$. -/
public theorem op8647 : ¬ Curated100Frontier8647 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (mk_le_aleph0.trans_lt aleph0_lt_continuum)

/-- TBE-OP-8667 — biconnected, Noetherian, not Fréchet–Urysohn. -/
public theorem op8667 : ¬ Curated100Frontier8667 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-8708 — biconnected, Noetherian, not separable. -/
public theorem op8708 : ¬ Curated100Frontier8708 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-8761 — biconnected, Noetherian, not cardinality at most $2^{\mathfrak{c}}$. -/
public theorem op8761 : ¬ Curated100Frontier8761 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (mk_le_aleph0.trans (aleph0_le_continuum.trans (cantor _).le))

/-- TBE-OP-8762 — biconnected, Noetherian, not countable tightness. -/
public theorem op8762 : ¬ Curated100Frontier8762 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (⟨fun s _ h ↦ ⟨s, Subset.rfl, s.to_countable, h⟩⟩)

/-- TBE-OP-8852 — biconnected, Noetherian, not weight at most $\mathfrak{c}$. -/
public theorem op8852 : ¬ Curated100Frontier8852 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (countable_weightAtMostContinuum)

/-- TBE-OP-8868 — biconnected, Noetherian, not sequential. -/
public theorem op8868 : ¬ Curated100Frontier8868 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-8869 — biconnected, Noetherian, not hereditarily separable. -/
public theorem op8869 : ¬ Curated100Frontier8869 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (countable_hereditarilySeparable)

/-- TBE-OP-9055 — biconnected, cardinality equal to $\mathfrak{c}$, Noetherian. -/
public theorem op9055 : ¬ Curated100Frontier9055 := by
  rintro ⟨X, _, _, h, _⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact (mk_le_aleph0.trans_lt aleph0_lt_continuum).ne h

/-- TBE-OP-9115 — biconnected, Noetherian, not path connected. -/
public theorem op9115 : ¬ Curated100Frontier9115 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (pathPreconnectedSpace_of_locallyPathConnectedSpace)

/-- TBE-OP-9270 — biconnected, Noetherian, not radial. -/
public theorem op9270 : ¬ Curated100Frontier9270 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (frechetUrysohn_radial)

/-- TBE-OP-9376 — biconnected, Noetherian, not P-space. -/
public theorem op9376 : ¬ Curated100Frontier9376 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (alexandrov_pSpace)

/-- TBE-OP-9496 — biconnected, Noetherian, not Baire. -/
public theorem op9496 : ¬ Curated100Frontier9496 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (SizeTwoGapResolutions.baireSpace_of_finite)

/-- TBE-OP-9525 — has a dispersion point, Noetherian, not P-space. -/
public theorem op9525 : ¬ Curated100Frontier9525 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (alexandrov_pSpace)

/-- TBE-OP-9877 — has a countable dispersion set, Noetherian, not cardinality at most
$2^{\mathfrak{c}}$. -/
public theorem op9877 : ¬ Curated100Frontier9877 := by
  rintro ⟨X, _, _, _, h⟩
  have : Countable X := HasCountableDispersionSet.countable_of_noetherianSpace
  exact h (mk_le_aleph0.trans (aleph0_le_continuum.trans (cantor _).le))

/-- TBE-OP-9881 — has a countable dispersion set, Noetherian, not cardinality less than
$\mathfrak{c}$. -/
public theorem op9881 : ¬ Curated100Frontier9881 := by
  rintro ⟨X, _, _, _, h⟩
  have : Countable X := HasCountableDispersionSet.countable_of_noetherianSpace
  exact h (mk_le_aleph0.trans_lt aleph0_lt_continuum)

/-- TBE-OP-10026 — has a countable dispersion set, Noetherian, not hereditarily separable. -/
public theorem op10026 : ¬ Curated100Frontier10026 := by
  rintro ⟨X, _, _, _, h⟩
  have : Countable X := HasCountableDispersionSet.countable_of_noetherianSpace
  exact h (countable_hereditarilySeparable)

/-- TBE-OP-10090 — has a countable dispersion set, Noetherian, not weight at most
$\mathfrak{c}$. -/
public theorem op10090 : ¬ Curated100Frontier10090 := by
  rintro ⟨X, _, _, _, h⟩
  have : Countable X := HasCountableDispersionSet.countable_of_noetherianSpace
  exact h (countable_weightAtMostContinuum)

/-- TBE-OP-10379 — has a countable dispersion set, Noetherian, not countable tightness. -/
public theorem op10379 : ¬ Curated100Frontier10379 := by
  rintro ⟨X, _, _, _, h⟩
  have : Countable X := HasCountableDispersionSet.countable_of_noetherianSpace
  exact h (⟨fun s _ h ↦ ⟨s, Subset.rfl, s.to_countable, h⟩⟩)

/-- TBE-OP-10658 — cardinality equal to $\mathfrak{c}$, has a countable dispersion set,
Noetherian. -/
public theorem op10658 : ¬ Curated100Frontier10658 := by
  rintro ⟨X, _, h, _, _⟩
  have : Countable X := HasCountableDispersionSet.countable_of_noetherianSpace
  exact (mk_le_aleph0.trans_lt aleph0_lt_continuum).ne h

/-- TBE-OP-10756 — has a countable dispersion set, Noetherian, not separable. -/
public theorem op10756 : ¬ Curated100Frontier10756 := by
  rintro ⟨X, _, _, _, h⟩
  have : Countable X := HasCountableDispersionSet.countable_of_noetherianSpace
  exact h (inferInstance)

end TopologyByExample.OpenProblems.Solutions.NoetherianDispersion
