/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScalePair
public import TopologyByExample.Spaces.MichaelScaleObstruction

/-!
# The closed relation of complementary pairs

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelScale

open MichaelModification ScaleSets

/-- Complement the subset coded by a Cantor point. -/
def flip (x : ℕ → Bool) : ℕ → Bool := fun n ↦ !(x n)

theorem continuous_flip : Continuous flip :=
  continuous_pi fun i ↦ (continuous_of_discreteTopology (f := Bool.not)).comp (continuous_apply i)

theorem support_flip (x : ℕ → Bool) : support (flip x) = (support x)ᶜ := by
  ext n
  simp [support, flip]

theorem flip_code {f g : ℕ → ℕ} (h : range g = (range f)ᶜ) :
    flip (rangeCode f) = rangeCode g := by
  have he : support (flip (rangeCode f)) = support (rangeCode g) := by
    rw [support_flip, support_rangeCode, support_rangeCode, h]
  funext n
  exact Bool.eq_iff_iff.mpr (Set.ext_iff.mp he n)

namespace Pair

variable (p : Pair)

/-- Complementation always gives an infinite set, even at points
of the countable core. -/
theorem infinite (x : p.Space) : flip (out x) ∉ finiteSupport := by
  rcases MichaelModification.mem x with hx | ⟨f, hf, h⟩
  · change (support (out x)).Finite at hx
    change (support (flip (out x))).Infinite
    rw [support_flip]
    exact hx.infinite_compl
  · obtain ⟨g, hg, he⟩ := p.forward _ hf
    rw [← h, flip_code he]
    exact rangeCode_notMem_finiteSupport (p.snd.family.increasing g hg)

/-- Complementary pairs form a closed set in the mixed product. -/
def graph := {z : p.Space × p.swap.Space | flip (out z.1) = out z.2}

theorem closed_graph : IsClosed p.graph :=
  isClosed_eq (continuous_flip.comp (continuous_out.comp continuous_fst))
    (continuous_out.comp continuous_snd)

end Pair

end TopologyByExample.MichaelScale
