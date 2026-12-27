/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsPatterns
public import TopologyByExample.Spaces.NarrowPFactor

/-!
# Real factorisation for tagged Boolean groups

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

namespace Data

variable {I D : Type} [LinearOrder I] (A : Data I D)


variable {K : Set (I ⊕ D)}

theorem continuous_pattern (hk : K.Countable) : Continuous (A.pattern K) := by
  apply continuous_def.mpr
  intro U _
  refine RankedP.isOpen_iff.mpr fun x hx ↦ ⟨K, hk, fun y hy ↦ ?_⟩
  change A.pattern K y ∈ U
  rw [A.pattern_eq.mpr hy]
  exact hx

theorem onto (K : Set (I ⊕ D)) : Function.Surjective (A.pattern K) := by
  intro y
  obtain ⟨x, hx⟩ := y.mem
  exact ⟨x, Row.ext hx⟩

variable [WellFoundedLT I]

theorem countable_pattern (hl : OrdinalTail.Long I) (hk : K.Countable) :
    Countable (A.Pattern K) := by
  have := (A.small hl hk).to_subtype
  let g (x : A.Pattern K) : A.traces K := ⟨x.val, x.mem⟩
  have hg : Function.Injective g := fun _ _ h ↦ Row.ext (congrArg Subtype.val h)
  exact mk_le_aleph0_iff.mp ((mk_le_of_injective hg).trans mk_le_aleph0)

variable [Nonempty I]

theorem factor (hl : OrdinalTail.Long I) : RFactorizableGroup A.Space := by
  intro f hf
  obtain ⟨K, hk, he⟩ := A.tested hl hf
  have := A.countable_pattern hl hk
  have : DiscreteTopology (A.Pattern K) := PSpace.discreteTopology_of_countable
  choose s hs using A.onto K
  refine ⟨A.Pattern K, inferInstance, inferInstance, A.pattern K, f ∘ s, inferInstance,
    inferInstance, inferInstance, A.continuous_pattern hk, A.onto K,
    continuous_of_discreteTopology, fun x ↦ ?_⟩
  exact he _ _ (A.pattern_eq.mp (hs _).symm)

end Data

end TopologyByExample.TaggedRows
