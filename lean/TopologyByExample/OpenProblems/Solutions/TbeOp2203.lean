/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
import TopologyByExample.OpenProblems.Solutions.TbeOp2203.Application
import TopologyByExample.OpenProblems.Solutions.TbeOp2203.Local

/-!
# Nonhomogeneity of a product with the Stone–Čech remainder

For a nonempty compact Hausdorff space Y of countable cellularity, the product
ℕ* × Y is not homogeneous. This answers the question after Theorem 4.6 in
Arhangel’skii and van Mill, *Topological homogeneity* (TBE-OP-2203), in ZFC.

The conclusion follows from I. Farah, *Nonhomogeneity in products with βℕ-spaces*,
Theorem 2, by taking the exponent zero. We prove it directly using the two-factor
case of his Theorem 4. On a neighbourhood of a given pair, the first projection
after a homeomorphism depends on only one factor. Countable cellularity rules out
the second factor. Thus a weak P-point in the first coordinate must map to a pair
with the same property, but ℕ* has points of both kinds.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2203

open TbeOp2653

/-- The countable-cellularity case of the homogeneous factor problem for ℕ*. -/
theorem proved : RecentProgress3Part1.BetaNatRemainderTimesCccCompactNonHomogeneousZfc := by
  intro Y _ hne _ _ hc hh
  obtain ⟨p, hp⟩ := exists_weak
  obtain ⟨q, hq⟩ := exists_not_weak
  obtain ⟨y⟩ := hne
  let e := remainderHomeomorph.prodCongr (Homeomorph.refl Y)
  obtain ⟨g, hg⟩ := hh (e.symm (p, y)) (e.symm (q, y))
  let h := e.symm.trans (g.trans e)
  have he : h (p, y) = (q, y) := by
    change e (g (e.symm (p, y))) = _
    rw [hg, e.apply_symm_apply]
  have hw := weak_image hc h (y := y) hp (local_factor h.continuous.fst p y)
  rw [he] at hw
  exact hq hw

end TopologyByExample.OpenProblems.Solutions.TbeOp2203
