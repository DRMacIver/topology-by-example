/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformSpikesPoles
public import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# Products with a rigid continuum

The points over the poles are intrinsically distinguished by the lack
of compact neighbourhoods. Their components are copies of the rigid
continuum, so all symmetries preserve the second coordinate there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Equiv unitInterval

namespace TopologyByExample.UniformSpikes

namespace Product

variable (J : Type) [Infinite J] (s : Bool)
variable (Y : Type) [TopologicalSpace Y] [CompactSpace Y]

/-- The hedgehog with the extra compact factor. -/
abbrev Thick := Space J s × Y

/-- The product still recognises the poles in the first component. -/
theorem preserves (g : Thick J s Y ≃ₜ Thick J s Y)
    {x : Space J s} (hx : x ∈ poles J s) (y : Y) : (g (x, y)).1 ∈ poles J s := by
  by_contra hn
  obtain ⟨i, t, he⟩ := exists_arm J s (g (x, y)).1
  have hm : (g (x, y)).1 ∈ strip J s i := by
    rw [← he] at hn ⊢
    exact (mem_strip _ _ _ _ _).mpr ⟨rfl, hn⟩
  let K := range (arm J s i) ×ˢ (univ : Set Y)
  have hk : IsCompact K := (isCompact_range (continuous_arm J s i)).prod isCompact_univ
  apply no_compact J s hx ((hk.image g.symm.continuous).image continuous_fst)
  have ho : IsOpen {z : Space J s | (g (z, y)).1 ∈ strip J s i} :=
    (open_strip J s i).preimage (g.continuous.comp (continuous_id.prodMk continuous_const)).fst
  refine Filter.mem_of_superset (ho.mem_nhds hm) fun z hz ↦ ?_
  exact ⟨(z, y), ⟨g (z, y), ⟨⟨_, arm_of_mem J s hz⟩, trivial⟩,
    g.symm_apply_apply _⟩, rfl⟩

variable [PreconnectedSpace Y]

/-- The first projection on each copy of Y is constant after any symmetry. -/
theorem constant (g : Thick J s Y ≃ₜ Thick J s Y)
    {x : Space J s} (hx : x ∈ poles J s) (y z : Y) :
    (g (x, y)).1 = (g (x, z)).1 := by
  let f := fun a : Y ↦ (g (x, a)).1
  have hc : Continuous f := (g.continuous.comp (continuous_const.prodMk continuous_id)).fst
  have hf : (range f).Finite := (finite_poles J s).subset
    (by rintro _ ⟨a, rfl⟩; exact preserves J s Y g hx a)
  exact ((isPreconnected_range hc).isDiscrete_iff_subsingleton.mp hf.isDiscrete)
    (mem_range_self y) (mem_range_self z)

/-- The second projection restricts to a homeomorphism on each distinguished copy. -/
def fibre (g : Thick J s Y ≃ₜ Thick J s Y)
    {x : Space J s} (hx : x ∈ poles J s) (y : Y) : Y ≃ₜ Y where
  toFun a := (g (x, a)).2
  invFun b := (g.symm ((g (x, y)).1, b)).2
  left_inv a := by
    rw [constant J s Y g hx y a]
    exact congrArg Prod.snd (g.symm_apply_apply (x, a))
  right_inv b := by
    have he := constant J s Y g.symm (preserves J s Y g hx y) (g (x, y)).2 b
    rw [Prod.mk.eta, g.symm_apply_apply] at he
    have hs := congrArg Prod.snd (g.apply_symm_apply ((g (x, y)).1, b))
    exact (congrArg (fun z ↦ (g (z, (g.symm ((g (x, y)).1, b)).2)).2) he).trans hs
  continuous_toFun := (g.continuous.comp (continuous_const.prodMk continuous_id)).snd
  continuous_invFun := (g.symm.continuous.comp (continuous_const.prodMk continuous_id)).snd

variable [RigidSpace Y]

theorem unchanged (g : Thick J s Y ≃ₜ Thick J s Y)
    {x : Space J s} (hx : x ∈ poles J s) (y : Y) : (g (x, y)).2 = y :=
  DFunLike.congr_fun (RigidSpace.out (fibre J s Y g hx y)) y

theorem many [Infinite Y] : ¬FinitelyManyOrbitsSpace (Thick J s Y) := by
  intro h
  obtain ⟨F, hf, ho⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp h
  refine infinite_univ (α := Y) ((hf.image Prod.snd).subset ?_)
  intro y _
  let x := axis J s 0
  obtain ⟨z, hz, g, hg⟩ := ho (x, y)
  have hp : x ∈ poles J s := (width_zero _ _).mpr (Or.inl rfl)
  have he := unchanged J s Y g.symm hp y
  rw [← hg, g.symm_apply_apply] at he
  exact ⟨z, hz, he⟩

theorem fixed [Nonempty Y] : HomeomorphismFixedPointProperty (Thick J false Y) := by
  constructor
  intro g
  let y := Classical.arbitrary Y
  let x := axis J false 0
  have hp : x ∈ poles J false := (width_zero _ _).mpr (Or.inl rfl)
  refine ⟨(x, y), Prod.ext ?_ (unchanged J false Y g hp y)⟩
  have hm := preserves J false Y g hp y
  obtain ⟨j, t, he⟩ := exists_arm J false (g (x, y)).1
  rw [← he] at hm
  have ht : t = 0 := hm
  subst t
  exact he.symm.trans (collapse J false j _ hm)

end Product

end TopologyByExample.UniformSpikes
