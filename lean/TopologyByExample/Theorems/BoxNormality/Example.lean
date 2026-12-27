/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoxNormality.Real
public import TopologyByExample.Theorems.BoxNormality.Irrationals
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.HomeomorphInvariance

/-!
# The nonnormal subspace of the countable real box product

Van Douwen's example in Fundamenta Mathematicae 88 (1975), §2, uses
the ordinary topology on the irrational factor and the box topology
on the countable power of a convergent sequence and its limit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BoxNormality

open Topology

/-- The product of the irrationals and the box power of the reciprocal
sequence with its limit is not normal. -/
theorem vanDouwen :
    ¬ NormalSpace ({x : ℝ // Irrational x} × Power FortSpaces.harmonicSet) := by
  obtain ⟨e⟩ := irrationals
  obtain ⟨g, _⟩ := FortSpaces.exists_homeomorph_harmonicSet (X := ℕ)
  exact fun hn ↦ onePoint ((Homeomorph.normalSpace_iff
    (e.prodCongr (Power.congr g.symm))).mp hn)

/-- The explicit nonnormal product occurs as a subspace of the real box power. -/
theorem nonnormal_subspace :
    (∃ f : {x : ℝ // Irrational x} × Power FortSpaces.harmonicSet → BoxRealPower.Space,
      IsEmbedding f) ∧
      ¬ NormalSpace ({x : ℝ // Irrational x} × Power FortSpaces.harmonicSet) :=
  ⟨embedding {x | Irrational x} _, vanDouwen⟩

end TopologyByExample.BoxNormality
