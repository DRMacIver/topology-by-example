/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.HereditaryCovering

/-!
# The cofinite topology is hereditarily separable

In the cofinite topology every infinite set is dense. So a subset `S` lies in the closure of a
countable subset of `S`: of `S` itself if `S` is finite, and of any countably infinite subset of
`S` otherwise. Hence the cofinite topology on any type is hereditarily separable.

Since the cofinite topology is T₁, this gives for every cardinal `κ` a hereditarily separable
T₁ space of cardinality `κ`: hereditary separability puts no bound on the cardinality of a T₁
space.

## Main statements

* `TopologyByExample.CofiniteTopology.hereditarilySeparableSpace`.
* `TopologyByExample.exists_cofinite_space`: the spaces of prescribed cardinality.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

universe u

namespace CofiniteTopology

variable {X : Type u}

/-- The cofinite topology on any type is hereditarily separable. -/
theorem hereditarilySeparableSpace :
    HereditarilySeparableSpace (_root_.CofiniteTopology X) := by
  refine hereditarilySeparableSpace_of_forall_subset_closure fun S ↦ ?_
  rcases S.finite_or_infinite with hS | hS
  · exact ⟨S, Subset.rfl, hS.countable, subset_closure⟩
  · let f := hS.natEmbedding S
    have hinf : (range fun n ↦ (f n : _root_.CofiniteTopology X)).Infinite :=
      infinite_range_of_injective (Subtype.val_injective.comp f.injective)
    refine ⟨range fun n ↦ (f n : _root_.CofiniteTopology X), ?_, countable_range _, ?_⟩
    · rintro _ ⟨n, rfl⟩
      exact (f n).property
    · rw [(dense_of_infinite hinf).closure_eq]
      exact subset_univ S

end CofiniteTopology

/-- For every cardinal `κ` there is a hereditarily separable T₁ space of cardinality `κ`: a
type of that cardinality with the cofinite topology. -/
theorem exists_cofinite_space (κ : Cardinal.{u}) :
    ∃ (X : Type u) (_ : TopologicalSpace X), #X = κ ∧ HereditarilySeparableSpace X ∧
      T1Space X ∧ SeparableSpace X :=
  ⟨_root_.CofiniteTopology κ.out, inferInstance,
    (mk_congr _root_.CofiniteTopology.of).symm.trans (mk_out κ),
    CofiniteTopology.hereditarilySeparableSpace, inferInstance, CofiniteTopology.separableSpace⟩

end TopologyByExample
