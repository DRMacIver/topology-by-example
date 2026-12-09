/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Dimension.WageSup
public import TopologyByExample.OpenProblems.Solutions.Dimension.WageNCardinality

/-!
# The combinatorial data of Wage's example

`WageData` collects what the transfinite construction of M. Wage's example provides, on the
Cantor space `ℕ → Bool` with its graph topology `rho` (see `WageSup`):

* a set `A` meeting every uncountable `rho`-closed set in more than countably many points, whose
  complement meets every closed `n`-uncountable subset of `(ℕ → Bool)ⁿ` in an `n`-tuple
  (Przymusiński's weak `n`-Bernstein property, used to make the finite powers of the refined
  space Lindelöf);
* a countable `rho`-dense set `D ⊆ A`;
* for every point of `A`, a sequence in `D` converging to it in `rho` (constant on `D`), such
  that every splitting of `D` whose two halves have uncountably many common `rho`-closure points
  is realised by the two parities of the sequence at some point of `A \ D`.

The refined space and the product counterexample are built from any such data; the data are
constructed in `WageRecursion`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Dimension.Wage

/-- The data from which Wage's refined Cantor space and its metrizable partner are built. -/
structure WageData where
  /-- The set of points refined by convergent-sequence neighbourhoods; also the metrizable
  factor. -/
  A : Set (ℕ → Bool)
  /-- A countable `rho`-dense subset of `A`; its points become isolated. -/
  D : Set (ℕ → Bool)
  /-- The convergent sequences attached to the points of `A`. -/
  seq : (ℕ → Bool) → ℕ → (ℕ → Bool)
  /-- `D` is contained in `A`. -/
  D_subset : D ⊆ A
  /-- `D` is countable. -/
  D_countable : D.Countable
  /-- `D` is dense in the graph topology. -/
  D_dense : ∀ x, x ∈ closure[rho] D
  /-- `A` meets every uncountable `rho`-closed set outside every countable set. -/
  A_fat : ∀ F : Set (ℕ → Bool), IsClosed[rho] F → ¬ F.Countable →
    ∀ G : Set (ℕ → Bool), G.Countable → ∃ x ∈ A ∩ F, x ∉ G
  /-- The complement of `A` is weakly `n`-Bernstein for every `n`. -/
  compl_bernstein : ∀ (n : ℕ) (K : Set (Fin n → ℕ → Bool)), IsClosed K →
    (∀ p ∈ K, ∃ i, p i ∈ A) → IsNCountable K
  /-- The sequences attached to points of `A` lie in `D`. -/
  seq_mem : ∀ x ∈ A, ∀ m, seq x m ∈ D
  /-- The sequence attached to a point of `A` converges to it in the graph topology. -/
  seq_tendsto : ∀ x ∈ A, Tendsto (seq x) atTop (@nhds _ rho x)
  /-- The sequence attached to a point of `D` is constant. -/
  seq_of_mem_D : ∀ x ∈ D, ∀ m, seq x m = x
  /-- Every splitting of `D` with uncountably many common closure points is realised by a
  sequence that is frequently in each half. -/
  split : ∀ E ⊆ D, ¬ (closure[rho] E ∩ closure[rho] (D \ E)).Countable →
    ∃ x ∈ A \ D, ∀ N, (∃ m ≥ N, seq x m ∈ E) ∧ (∃ m ≥ N, seq x m ∉ E)

end TopologyByExample.Dimension.Wage
