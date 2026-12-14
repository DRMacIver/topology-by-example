/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Metrizable.Basic
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.Submetrizable

/-!
# σ-compact submetrizable spaces have a countable network

Let `X` be σ-compact and let `f` be a continuous injection of `X` into a second countable
Hausdorff space `Y`. If `K` is compact and `U` is open in `X`, the image of `K \ U` is compact,
hence closed, and by injectivity its complement contains the image of `K ∩ U`. So the sets
`f ⁻¹' v ∩ K`, with `v` in a countable basis of `Y` and `K` in a countable compact cover of `X`,
form a countable network for `X`.

A σ-compact submetrizable space satisfies the hypothesis: the coarser metrizable topology is
σ-compact as well, hence second countable. So such a space has a countable network. It is
therefore hereditarily separable and hereditarily Lindelöf, it has countable tightness and the
countable chain condition, and it has at most continuum many open sets, so its weight is at
most the continuum. No separation axiom beyond submetrizability is used.

## Main statements

* `CountableNetwork.of_continuous_injective`: the network from a continuous injection.
* `CountableNetwork.of_sigmaCompactSpace_of_submetrizableSpace`: σ-compact submetrizable spaces.
* `CountableNetwork.mk_isOpen_le_continuum`, `CountableNetwork.weightAtMostContinuum`: a space
  with a countable network has at most continuum many open sets.
* `hereditarilySeparableSpace_of_sigmaCompactSpace_of_submetrizableSpace` and its companions:
  the consequences for σ-compact submetrizable spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

open Cardinals CompactHausdorff

universe u

variable {X : Type u} [TopologicalSpace X]

/-! ### Second countability of σ-compact pseudometrizable spaces -/

/-- A σ-compact pseudometrizable space is second countable. -/
theorem secondCountableTopology_of_pseudoMetrizableSpace_of_sigmaCompactSpace (Y : Type*)
    [TopologicalSpace Y] [PseudoMetrizableSpace Y] [SigmaCompactSpace Y] :
    SecondCountableTopology Y := by
  let : PseudoMetricSpace Y := pseudoMetrizableSpacePseudoMetric Y
  exact EMetric.secondCountable_of_sigmaCompact Y

/-! ### Countable networks from continuous injections -/

/-- A σ-compact space with a continuous injection into a second countable Hausdorff space has a
countable network. -/
theorem CountableNetwork.of_continuous_injective {Y : Type*} [TopologicalSpace Y] [T2Space Y]
    [SecondCountableTopology Y] [SigmaCompactSpace X] {f : X → Y} (hf : Continuous f)
    (hinj : Function.Injective f) : CountableNetwork X := by
  obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis Y
  refine ⟨⟨⋃ n, (fun v ↦ f ⁻¹' v ∩ compactCovering X n) '' b,
    countable_iUnion fun n ↦ hbc.image _, fun x U hU hxU ↦ ?_⟩⟩
  obtain ⟨n, hn⟩ := iUnion_eq_univ_iff.1 (iUnion_compactCovering X) x
  have hcl : IsClosed (f '' (compactCovering X n ∩ Uᶜ)) :=
    (((isCompact_compactCovering X n).inter_right hU.isClosed_compl).image hf).isClosed
  have hxV : f x ∈ (f '' (compactCovering X n ∩ Uᶜ))ᶜ := by
    rintro ⟨y, hy, hyx⟩
    exact hy.2 (by rw [hinj hyx]; exact hxU)
  obtain ⟨v, hvb, hxv, hvV⟩ := hb.exists_subset_of_mem_open hxV hcl.isOpen_compl
  refine ⟨f ⁻¹' v ∩ compactCovering X n, mem_iUnion.2 ⟨n, mem_image_of_mem _ hvb⟩,
    ⟨hxv, hn⟩, fun y hy ↦ ?_⟩
  by_contra hyU
  exact hvV hy.1 (mem_image_of_mem f ⟨hy.2, hyU⟩)

/-- If a σ-compact topology `τ` is finer than a metrizable topology `t`, then `τ` has a
countable network: `t` is σ-compact too, hence second countable, and the identity is a
continuous injection from `τ` to `t`. -/
theorem CountableNetwork.of_le_metrizable {Z : Type*} {τ t : TopologicalSpace Z} (hle : τ ≤ t)
    (ht : @MetrizableSpace Z t) (hσ : @SigmaCompactSpace Z τ) : @CountableNetwork Z τ := by
  have hid : Continuous[τ, t] (id : Z → Z) := continuous_id_of_le hle
  have hσt : @SigmaCompactSpace Z t := by
    refine @SigmaCompactSpace.mk Z t ?_
    have := @isSigmaCompact_range Z Z τ t id hid hσ
    rwa [range_id] at this
  have hsc : @SecondCountableTopology Z t :=
    @secondCountableTopology_of_pseudoMetrizableSpace_of_sigmaCompactSpace Z t inferInstance hσt
  exact @CountableNetwork.of_continuous_injective Z τ Z t inferInstance hsc hσ id hid
    Function.injective_id

/-- A σ-compact submetrizable space has a countable network. -/
theorem CountableNetwork.of_sigmaCompactSpace_of_submetrizableSpace [SigmaCompactSpace X]
    [h : SubmetrizableSpace X] : CountableNetwork X :=
  let ⟨_, hle, ht⟩ := h.exists_metrizable_le
  CountableNetwork.of_le_metrizable hle ht inferInstance

/-! ### The number of open sets of a space with a countable network -/

/-- A space with a countable network has at most continuum many open sets: an open set is
determined by the members of the network that it contains. -/
theorem CountableNetwork.mk_isOpen_le_continuum [CountableNetwork X] :
    #{U : Set X | IsOpen U} ≤ 𝔠 := by
  obtain ⟨N, hNc, hN⟩ := CountableNetwork.out (X := X)
  let F : {U : Set X | IsOpen U} → Set N := fun U ↦ {A | (A : Set X) ⊆ U}
  have hsub : ∀ U V : {U : Set X | IsOpen U}, F U ⊆ F V → (U : Set X) ⊆ V := by
    intro U V h x hx
    obtain ⟨A, hAN, hxA, hAU⟩ := hN x U U.property hx
    exact h (a := ⟨A, hAN⟩) hAU hxA
  have hF : Function.Injective F := fun U V hUV ↦
    Subtype.ext ((hsub U V hUV.subset).antisymm (hsub V U hUV.superset))
  calc #{U : Set X | IsOpen U} ≤ #(Set N) := mk_le_of_injective hF
    _ = 2 ^ #N := mk_set
    _ ≤ 2 ^ ℵ₀ := power_le_power_left two_ne_zero hNc.le_aleph0
    _ = 𝔠 := two_power_aleph0

/-- A space with a countable network has weight at most the continuum: the family of all its
open sets is a basis of at most that size. -/
theorem CountableNetwork.weightAtMostContinuum [CountableNetwork X] : WeightAtMostContinuum X :=
  ⟨⟨{U : Set X | IsOpen U}, isTopologicalBasis_opens, CountableNetwork.mk_isOpen_le_continuum⟩⟩

/-! ### Consequences for σ-compact submetrizable spaces -/

section SigmaCompactSubmetrizable

variable [SigmaCompactSpace X] [SubmetrizableSpace X]

/-- A σ-compact submetrizable space is hereditarily separable. -/
theorem hereditarilySeparableSpace_of_sigmaCompactSpace_of_submetrizableSpace :
    HereditarilySeparableSpace X :=
  have := CountableNetwork.of_sigmaCompactSpace_of_submetrizableSpace (X := X)
  CountableNetwork.hereditarilySeparable

/-- A σ-compact submetrizable space is hereditarily Lindelöf. -/
theorem hereditarilyLindelofSpace_of_sigmaCompactSpace_of_submetrizableSpace :
    HereditarilyLindelofSpace X :=
  have := CountableNetwork.of_sigmaCompactSpace_of_submetrizableSpace (X := X)
  CountableNetwork.hereditarilyLindelof

/-- A σ-compact submetrizable space is separable. -/
theorem separableSpace_of_sigmaCompactSpace_of_submetrizableSpace : SeparableSpace X :=
  have := hereditarilySeparableSpace_of_sigmaCompactSpace_of_submetrizableSpace (X := X)
  hereditarilySeparable_separable

/-- A σ-compact submetrizable space has countable tightness. -/
theorem countablyTightSpace_of_sigmaCompactSpace_of_submetrizableSpace :
    CountablyTightSpace X :=
  have := hereditarilySeparableSpace_of_sigmaCompactSpace_of_submetrizableSpace (X := X)
  hereditarilySeparable_countablyTight

/-- A σ-compact submetrizable space has weight at most the continuum. -/
theorem weightAtMostContinuum_of_sigmaCompactSpace_of_submetrizableSpace :
    WeightAtMostContinuum X :=
  have := CountableNetwork.of_sigmaCompactSpace_of_submetrizableSpace (X := X)
  CountableNetwork.weightAtMostContinuum

/-- A σ-compact submetrizable space has the countable chain condition: every family of pairwise
disjoint nonempty open sets is countable. -/
theorem countable_of_pairwiseDisjoint_of_sigmaCompactSpace_of_submetrizableSpace
    {S : Set (Set X)} (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty) (hd : S.PairwiseDisjoint id) :
    S.Countable :=
  have := separableSpace_of_sigmaCompactSpace_of_submetrizableSpace (X := X)
  hd.countable_of_isOpen (fun s hs ↦ (hS s hs).1) fun s hs ↦ (hS s hs).2

end SigmaCompactSubmetrizable

end TopologyByExample
