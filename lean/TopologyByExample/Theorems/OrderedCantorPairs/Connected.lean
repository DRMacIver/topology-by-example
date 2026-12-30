/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderedCantorPairs.Cuts
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.GridProperties

/-!
# Hausdorff images and compact connected subsets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OrderedCantorPairs

universe u

namespace Extension

variable {X : Type u} [TopologicalSpace X]

section Maps

variable [∀ x : X, (𝓝[≠] x).NeBot]

/-- Every continuous Hausdorff-valued map is constant. The value
at a new point agrees with both endpoints by uniqueness of limits. -/
theorem constant {Y : Type*} [TopologicalSpace Y] [T2Space Y]
    (f : Extension X → Y) (hf : Continuous f) (x y : Extension X) : f x = f y := by
  have hb : ∀ x : X, Tendsto (f ∘ base) (𝓝[≠] x) (𝓝 (f (base x))) := fun x ↦
    ((hf.comp embedding.continuous).tendsto x).mono_left nhdsWithin_le_nhds
  have hl (e : Edge X) : f (base e.left) = f (tip e) :=
    tendsto_nhds_unique (hb _) ((hf.tendsto _).comp (left_limit e))
  have hr (e : Edge X) : f (base e.right) = f (tip e) :=
    tendsto_nhds_unique (hb _) ((hf.tendsto _).comp (right_limit e))
  have he (a b : X) : f (base a) = f (base b) := by
    by_cases h : a = b
    · rw [h]
    exact (hl ⟨a, b, h⟩).trans (hr _).symm
  rcases x with a | a <;> rcases y with b | b
  · exact he _ _
  · exact (he _ _).trans (hl b)
  · exact (hl a).symm.trans (he _ _)
  exact (hl a).symm.trans ((he _ _).trans (hl b))

theorem strong : StronglyConnectedSpace (Extension X) :=
  ⟨fun f ↦ constant f f.continuous⟩

end Maps

/-- If the base has a clopen basis and is T₁, no compact connected
subset of the extension has more than one point. -/
theorem punctiform [T1Space X] [ZeroDimensionalSpace X] :
    PunctiformSpace (Extension X) := by
  refine ⟨fun K hk hp ↦ ?_⟩
  have := isPreconnected_iff_preconnectedSpace.mp hp
  have hf := finite_tips hk
  by_contra hn
  have hn' : K.Nontrivial := Set.not_subsingleton_iff.mp hn
  have hbase : base ⁻¹' K ⊆ ends K := by
    intro x hx
    by_contra hne
    have hnon := nontrivial_coe_sort.mpr hn'
    obtain ⟨y, hy⟩ := exists_ne (⟨base x, hx⟩ : K)
    obtain ⟨U, hu, hx', hy'⟩ := cut hf hne hx y (fun he ↦ hy (Subtype.ext he.symm))
    exact hy' ((hu.eq_univ ⟨_, hx'⟩).symm ▸ mem_univ y)
  have hfin : K.Finite := by
    refine (((ends_finite hf).image base).union (hf.image tip)).subset ?_
    rintro (x | e) hz
    · exact Or.inl ⟨x, hbase hz, rfl⟩
    exact Or.inr ⟨e, hz, rfl⟩
  have := hfin.to_subtype
  have := nontrivial_coe_sort.mpr hn'
  obtain ⟨u, v, huv⟩ := exists_pair_ne K
  have hu : IsClopen ({u} : Set K) := ⟨isClosed_singleton, isOpen_discrete _⟩
  exact huv.symm (show v ∈ ({u} : Set K) by rw [hu.eq_univ ⟨u, rfl⟩]; trivial)

end Extension

end TopologyByExample.OrderedCantorPairs
