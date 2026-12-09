/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Logic.Function.DependsOn
public import Mathlib.Topology.UniformSpace.HeineCantor
public import Mathlib.Topology.UniformSpace.Pi
public import Mathlib.Topology.UniformSpace.Separation
public import Mathlib.Topology.UnitInterval

/-!
# Continuous functions on compact products depend on countably many coordinates

Let `X = ∀ i, α i` be a product of uniform spaces which is compact, and let `g : X → β` be a
continuous map into a Hausdorff (T₀) uniform space whose uniformity is countably generated (for
instance a metric space). Then there is a countable set `A` of coordinates such that `g x` depends
only on the coordinates of `x` in `A` (`exists_countable_dependsOn_of_compactSpace`). The special
case of maps from the Tychonoff cube `[0, 1]^J` to `[0, 1]` is `exists_countable_dependsOn`.

This is Theorem 2 in P. Koszmider, Canad. Math. Bull. 35 (1992), stated there for products of
compact spaces with values in a metric space and attributed to Y. Mibu (1944). The argument is
the standard one: `g` is uniformly continuous, each basic entourage of the target pulls back to
an entourage of the product that is controlled by finitely many coordinates, and the countably
many finite sets so obtained form `A`. The result is classical and not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.CompleteInvariance

open Filter Set
open scoped Uniformity

/-- **Mibu's theorem**, general form: a continuous map from a compact product of uniform spaces
into a T₀ uniform space with countably generated uniformity depends on countably many
coordinates. -/
theorem exists_countable_dependsOn_of_compactSpace {ι : Type*} {α : ι → Type*}
    [∀ i, UniformSpace (α i)] [CompactSpace (∀ i, α i)] {β : Type*} [UniformSpace β]
    [T0Space β] [(𝓤 β).IsCountablyGenerated] (g : (∀ i, α i) → β) (hg : Continuous g) :
    ∃ A : Set ι, A.Countable ∧ DependsOn g A := by
  obtain ⟨t, ht⟩ := (𝓤 β).exists_antitone_basis
  have hu := CompactSpace.uniformContinuous_of_continuous hg
  have hmem : ∀ n, (fun p : (∀ i, α i) × (∀ i, α i) ↦ (g p.1, g p.2)) ⁻¹' t n ∈
      ⨅ i, comap (fun a : (∀ i, α i) × (∀ i, α i) ↦ (a.1 i, a.2 i)) (𝓤 (α i)) := by
    intro n
    rw [← Pi.uniformity]
    exact hu (ht.mem n)
  choose I hIfin V hV hVeq using fun n ↦ Filter.mem_iInf.1 (hmem n)
  refine ⟨⋃ n, I n, countable_iUnion fun n ↦ (hIfin n).countable, ?_⟩
  intro x y hxy
  refine eq_of_uniformity_basis ht.toHasBasis fun {n} _ ↦ ?_
  have hx : (x, y) ∈ ⋂ i, V n i := by
    refine mem_iInter.2 fun i ↦ ?_
    obtain ⟨s, hs, hsV⟩ := hV n i
    apply hsV
    have hi : x i = y i := hxy i (mem_iUnion.2 ⟨n, i.property⟩)
    simp only [mem_preimage, hi]
    exact refl_mem_uniformity hs
  rw [← hVeq n] at hx
  exact hx

/-- **Mibu's theorem** for the Tychonoff cube: a continuous map `[0, 1]^J → [0, 1]` depends on
countably many coordinates. -/
theorem exists_countable_dependsOn {J : Type*} (g : (J → unitInterval) → unitInterval)
    (hg : Continuous g) : ∃ A : Set J, A.Countable ∧ DependsOn g A :=
  exists_countable_dependsOn_of_compactSpace g hg

end TopologyByExample.CompleteInvariance
