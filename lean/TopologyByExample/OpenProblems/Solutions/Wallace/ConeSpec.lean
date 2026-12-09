/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Algebra.Group.Finsupp
public import Mathlib.Order.Filter.Ultrafilter.Defs
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Order.Filter.Cofinite

/-!
# Group topologies with ordered ultrafilter limits

Let `I` be a linearly ordered set and `G = I →₀ ℤ` the free abelian group on `I`, with basis
vectors `e_i = Finsupp.single i 1`. An *ordered limit topology* on `G` is a Hausdorff group
topology with two properties:

* every injective sequence `s` has a subsequence `s ∘ φ` converging along a free ultrafilter to
  a basis vector `e_i` whose index lies strictly above every coordinate occurring in `s`;
* every convergent sequence is eventually constant.

Fraga and Rodrigues construct such a topology in ZFC on the free abelian group of rank `𝔠`, with `I`
the initial ordinal of `𝔠` (arXiv:2608.17317, preprint, Sections 5 and 8: the enumeration `(s_α)`,
the coordinates `ι(α)` above the supports of `s_α`, and the limits `p_α-lim h_α = e_ι(α)`). The
first property implies the conclusion of Banakh and Ravsky's Lemma 3.21 (arXiv:1003.5343), from
which their Example 3.22 builds a countably compact paratopological group that is not a topological
group. This file only records the interface; the construction is connected to it elsewhere in this
directory.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample.Wallace

/-- A Hausdorff group topology on `I →₀ ℤ` in which every injective sequence has a subsequence
converging along a free ultrafilter to a basis vector lying above all coordinates of the
sequence, and in which every convergent sequence is eventually constant. -/
structure OrderedLimitTopology (I : Type) [LinearOrder I] where
  /-- The topology. -/
  topology : TopologicalSpace (I →₀ ℤ)
  /-- It is a group topology. -/
  isTopologicalAddGroup : @IsTopologicalAddGroup (I →₀ ℤ) topology _
  /-- It is Hausdorff. -/
  t2Space : @T2Space (I →₀ ℤ) topology
  /-- Ordered free-ultrafilter limits of subsequences of injective sequences. -/
  limit : ∀ s : ℕ → I →₀ ℤ, Function.Injective s →
    ∃ (φ : ℕ → ℕ) (p : Ultrafilter ℕ) (i : I),
      StrictMono φ ∧ (p : Filter ℕ) ≤ cofinite ∧
        Tendsto (s ∘ φ) p (@nhds (I →₀ ℤ) topology (Finsupp.single i 1)) ∧
        ∀ n, ∀ j ∈ (s n).support, j < i
  /-- Every convergent sequence is eventually constant. -/
  eventually_eq : ∀ (s : ℕ → I →₀ ℤ) (x : I →₀ ℤ),
    Tendsto s atTop (@nhds (I →₀ ℤ) topology x) → ∀ᶠ n in atTop, s n = x

end TopologyByExample.Wallace
