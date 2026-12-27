/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupAffine
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Homeomorphism groups of additive and splitting Bernstein sets

Additive Bernstein subgroups admit translations of infinite order.
In higher dimension the splitting property forces every point
stabilizer to be countable, excluding two-transitivity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

open CDHBernstein

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [CompleteSpace V]
  [Nontrivial V] [SeparableSpace V] {X : Set V}

/-- Any additive Bernstein set admits a translation of infinite order. -/
theorem infinite_order (hx : Bernstein X) (ha : Additive X) :
    ¬TorsionHomeomorphismGroup X := by
  obtain ⟨H, rfl⟩ := ha
  have : PerfectSpace V := perfectSpace_of_module ℝ V
  have : Uncountable H := hx.uncountable
  obtain ⟨v, hv⟩ := exists_ne (0 : H)
  intro ht
  obtain ⟨n, hn, he⟩ := ht.out (Homeomorph.addLeft v)
  have he' : (v + ·)^[n] (0 : H) = 0 := congrFun he 0
  rw [add_left_iterate_apply, add_zero] at he'
  have hn' : (n : ℝ) ≠ 0 := by positivity
  apply hn'
  apply smul_left_injective ℝ (show v.val ≠ 0 from fun h ↦ hv (Subtype.ext h))
  change (n : ℝ) • v.val = (0 : ℝ) • v.val
  rw [Nat.cast_smul_eq_nsmul, zero_smul]
  exact congrArg Subtype.val he'

/-- The point stabilizer injects into the rational slope parameter. -/
theorem stabilizer (hx : Bernstein X) (ho : Splits X) (hr : 1 < Module.rank ℝ V)
    (x : X) : {h : X ≃ₜ X | h x = x}.Countable := by
  let S := {h : X ≃ₜ X | h x = x}
  choose q hq b he using fun h : S ↦ affine hx ho hr h.val
  have hi : Injective q := by
    intro h g e
    have hb : b h = b g := by
      apply add_left_cancel (a := (q g : ℝ) • x.val)
      rw [← he g, ← e, ← he h, h.property, g.property]
    apply Subtype.ext
    ext y
    rw [he h, he g, e, hb]
  exact countable_coe_iff.mp (hi.countable)

theorem not_two (hx : Bernstein X) (ho : Splits X) (hr : 1 < Module.rank ℝ V) :
    ¬StronglyTwoHomogeneousSpace X := by
  have : PerfectSpace V := perfectSpace_of_module ℝ V
  have : Uncountable X := hx.uncountable
  obtain ⟨x, y, hn⟩ := exists_pair_ne X
  intro ht
  have hc := ((stabilizer hx ho hr x).image fun h ↦ h y).insert x
  apply not_countable_univ (α := X)
  apply hc.mono
  intro z _
  by_cases hz : x = z
  · exact Or.inl hz.symm
  obtain ⟨h, he, he'⟩ := ht.out x y x z hn hz
  exact Or.inr ⟨h, he, he'⟩

theorem not_local (hx : Bernstein X) (ho : Splits X) (hr : 1 < Module.rank ℝ V) :
    ¬StronglyLocallyHomogeneousSpace X := by
  have : PerfectSpace V := perfectSpace_of_module ℝ V
  have : Uncountable X := hx.uncountable
  obtain ⟨x, y, hn⟩ := exists_pair_ne X
  have ho' : IsOpen ({x, y} : Set X)ᶜ := ((finite_singleton y).insert x).isClosed.isOpen_compl
  have hne : ¬(univ : Set X) ⊆ {x, y} :=
    fun h' ↦ not_countable_univ (((countable_singleton y).insert x).mono h')
  obtain ⟨z, -, hz⟩ := not_subset.mp hne
  intro hs
  obtain ⟨U, hu, hz', hU, hl⟩ := hs.out z _ ho' hz
  have hw : ¬U ⊆ {z} := by
    intro he
    have hq : U = {z} := Subset.antisymm he (singleton_subset_iff.mpr hz')
    exact hx.crowded ⟨z, hq ▸ hu⟩
  obtain ⟨w, hw', hwz⟩ := not_subset.mp hw
  obtain ⟨h, he, hf⟩ := hl w hw' z hz'
  exact hwz ((fixed_pair hx ho hr h hn (hf x (fun h' ↦ hU h' (by simp)))
    (hf y (fun h' ↦ hU h' (by simp))) w).symm.trans he)

end TopologyByExample.BernsteinGroup
