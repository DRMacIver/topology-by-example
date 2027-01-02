/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.CompactSequential
public import TopologyByExample.Forcing.Internal.PerfectSequential
public import TopologyByExample.Forcing.Internal.Cube.Compact
public import TopologyByExample.Forcing.Internal.Cube.PatternDensity
public import TopologyByExample.Forcing.Internal.Cube.PatternNormal

/-!
# A single internal diamond compactum refuting A and B

Under diamond, take the closure of countably many rows in the first uncountable
Cantor cube. The guessed patterns give hereditary separability and complete
normality, while the integer rows themselves have no convergent subsequence.
The construction needs only binary splittings, in the spirit of Fedorchuk's
compactum. It uses the weaker goal of one explicitly bad sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

open InternalCube.Binary

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A compact Hausdorff counterexample with both hereditary properties. -/
structure DiamondExample (S : Space M) : Prop where
  compact : Compact M S.carrier S.opens
  hausdorff : Hausdorff S.carrier S.opens
  hereditarilySeparable : HereditarilySeparable M S.carrier S.opens
  completelyNormal : CompletelyNormal M S.carrier S.opens
  not_seqCompact : ¬ SeqCompact M S.carrier S.opens

/-- The witnessing compactum is a closed subspace of the model's Cantor cube. -/
theorem exists_diamond_subspace (hd : DiamondIn M) :
    ∃ X : (ambient M).Part, X.IsClosed ∧ DiamondExample X.subspace := by
  obtain ⟨D, hD, hg, Γ, hΓ, hp⟩ := exists_predictions hd
  obtain ⟨r, hr⟩ := exists_run hΓ hD
  obtain ⟨d⟩ := InternalCube.Binary.exists_rows hr.mem
  have hcl := d.seq.range.isClosed_closure
  exact ⟨d.compactum, hcl,
    Compact.closed_subspace (S := ambient M) (InternalCube.compact aleph1In_mem) hcl,
    Hausdorff.subspace (S := ambient M) (InternalCube.hausdorff aleph1In_mem) d.compactum,
    hr.hereditarilySeparable hp d, hr.completelyNormal hp d, hr.not_seqCompact hg d⟩

/-- The countably tight compactum cannot be sequential. -/
theorem DiamondExample.not_A {S : Space M} (h : DiamondExample S) : ¬ A M := fun ha ↦
  h.not_seqCompact (Sequential.seqCompact (S := S)
    (ha.on S h.compact h.hausdorff h.hereditarilySeparable.countablyTight) h.compact h.hausdorff)

/-- The completely normal compactum is not sequentially compact. -/
theorem DiamondExample.not_B {S : Space M} (h : DiamondExample S) : ¬ B M := fun hb ↦
  h.not_seqCompact (hb.on S h.compact h.hausdorff h.completelyNormal)

/-- The Moore–Mrówka assertion fails in every transitive model of diamond. -/
theorem not_A_of_diamond (hd : DiamondIn M) : ¬ A M := by
  obtain ⟨_, -, h⟩ := exists_diamond_subspace hd
  exact h.not_A

/-- Complete normality does not ensure sequential compactness under diamond. -/
theorem not_B_of_diamond (hd : DiamondIn M) : ¬ B M := by
  obtain ⟨_, -, h⟩ := exists_diamond_subspace hd
  exact h.not_B

/-- The hereditary separability of this compactum does not make it perfectly normal. -/
theorem DiamondExample.not_K {S : Space M} (h : DiamondExample S) : ¬ K M := fun hk ↦
  h.not_seqCompact (PerfectlyNormal.seqCompact (S := S)
    (hk.on S h.compact h.hausdorff h.hereditarilySeparable) h.compact h.hausdorff)

/-- The perfect normality assertion for hereditarily separable compacta fails under diamond. -/
theorem not_K_of_diamond (hd : DiamondIn M) : ¬ K M := by
  obtain ⟨_, -, h⟩ := exists_diamond_subspace hd
  exact h.not_K

end TopologyByExample.Forcing.Internal
