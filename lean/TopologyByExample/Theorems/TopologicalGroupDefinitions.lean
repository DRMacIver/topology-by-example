/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Algebra.Ring.Real

/-!
# Completeness, minimality and factorisation predicates for topological groups

* `TopologyByExample.TotallyMinimalGroup`: every continuous surjective homomorphism onto a
  Hausdorff topological group is open;
* `TopologyByExample.RaikovCompleteGroup`: the group is closed in every Hausdorff topological
  group containing it as a topological subgroup;
* `TopologyByExample.RFactorizableGroup`: Tkachenko's `ℝ`-factorisable groups.

These definitions were written by Antigravity (Google's AI model) and factored out by
Claude (Anthropic's AI model) under the direction of David R. MacIver, who reviews this file
and is responsible for it.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

universe u

/-- A topological group `G` is *`ℝ`-factorizable* (Tkachenko) if every continuous `f : G → ℝ`
factors as `g ∘ π` for a continuous homomorphism `π : G → H` onto a second-countable Hausdorff
topological group `H` and continuous `g : H → ℝ`. -/
def RFactorizableGroup (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  ∀ f : G → ℝ, Continuous f →
    ∃ (H : Type u) (_ : Group H) (_ : TopologicalSpace H) (π : G →* H) (g : H → ℝ),
      IsTopologicalGroup H ∧ T2Space H ∧ SecondCountableTopology H ∧
      Continuous π ∧ Surjective π ∧ Continuous g ∧ ∀ x : G, f x = g (π x)

/-- A Hausdorff topological group `G` is *totally minimal* if every continuous surjective
homomorphism `G → H` onto a Hausdorff topological group is an open map. -/
def TotallyMinimalGroup (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧
    ∀ (H : Type u) [Group H] [TopologicalSpace H] (φ : G →* H),
      IsTopologicalGroup H → T2Space H → Continuous φ → Surjective φ → IsOpenMap φ

/-- A Hausdorff topological group `G` is *Raĭkov-complete* if it is closed in every Hausdorff
topological group containing it as a topological subgroup. -/
def RaikovCompleteGroup (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧
    ∀ (H : Type u) [Group H] [TopologicalSpace H] (φ : G →* H),
      IsTopologicalGroup H → T2Space H → IsEmbedding (φ : G → H) → IsClosed (range φ)

/-- Universal property of the Markov free topological group `F(X)` on a Tychonoff space `X`. -/
def IsMarkovFreeTopGroup (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G]
    (ι : X → G) : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧ IsEmbedding ι ∧
  ∀ (H : Type) [Group H] [TopologicalSpace H],
    IsTopologicalGroup H → T2Space H → ∀ f : X → H, Continuous f →
      ∃! φ : G →* H, Continuous φ ∧ ∀ x : X, φ (ι x) = f x

/-- Two Tychonoff spaces `X` and `Y` are *`M`-equivalent* if their Markov free topological groups
are topologically isomorphic. -/
def AreMEquivalent (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  ∀ (GX GY : Type) [Group GX] [Group GY] [TopologicalSpace GX] [TopologicalSpace GY]
    (ιX : X → GX) (ιY : Y → GY),
    IsMarkovFreeTopGroup X GX ιX → IsMarkovFreeTopGroup Y GY ιY →
    ∃ φ : GX ≃* GY, Continuous φ ∧ Continuous φ.symm

end TopologyByExample
