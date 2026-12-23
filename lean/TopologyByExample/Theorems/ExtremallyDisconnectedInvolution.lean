/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Algebra.Group.Basic

/-!
# Involutions of extremally disconnected spaces

An involution of a Hausdorff space with a single fixed point that is not isolated gives two
disjoint open sets with a common boundary point. So the space, and each dense subspace containing
the fixed point, is not extremally disconnected. The inversion of a topological group without
elements of order two is such an involution.

## Main results

* `TopologyByExample.not_extremallyDisconnected_of_involution`
* `TopologyByExample.not_extremallyDisconnected_of_group`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Two disjoint open sets with the fixed point of an involution in both closures. -/
theorem exists_disjoint_open_of_involution [T2Space X] {σ : X → X} (hc : Continuous σ)
    (hσ : Function.Involutive σ) {p : X} (hp : σ p = p) (hfix : ∀ x, σ x = x → x = p)
    [(𝓝[≠] p).NeBot] :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ p ∈ closure U ∧ p ∈ closure V := by
  let F : Set (Set X) := {U | IsOpen U ∧ Disjoint U (σ ⁻¹' U)}
  obtain ⟨U, hU⟩ : ∃ U, Maximal (· ∈ F) U := by
    refine zorn_subset F fun c hcF hc' ↦ ⟨⋃₀ c, ⟨isOpen_sUnion fun s hs ↦ (hcF hs).1, ?_⟩,
      fun s hs ↦ subset_sUnion_of_mem hs⟩
    rw [Set.disjoint_left]
    rintro x ⟨s, hs, hxs⟩ ⟨t, ht, hxt⟩
    rcases hc'.total hs ht with h | h
    · exact Set.disjoint_left.mp (hcF ht).2 (h hxs) hxt
    · exact Set.disjoint_left.mp (hcF hs).2 hxs (h hxt)
  have hUo : IsOpen U := hU.prop.1
  have hUd : Disjoint U (σ ⁻¹' U) := hU.prop.2
  have hswap : ∀ x, x ∈ closure (σ ⁻¹' U) → σ x ∈ closure U := fun x hx ↦
    hc.closure_preimage_subset U hx
  have hmem : p ∈ closure U := by
    by_contra hn
    have hn' : p ∉ closure (σ ⁻¹' U) := fun h ↦ hn (hp ▸ hswap p h)
    let W : Set X := (closure U)ᶜ ∩ (closure (σ ⁻¹' U))ᶜ
    have hW : W ∈ 𝓝 p := inter_mem (isClosed_closure.isOpen_compl.mem_nhds hn)
      (isClosed_closure.isOpen_compl.mem_nhds hn')
    obtain ⟨y, hyW, hyp⟩ : ∃ y ∈ W, y ≠ p := by
      obtain ⟨y, hy⟩ := NeBot.nonempty_of_mem ‹(𝓝[≠] p).NeBot›
        (inter_mem (mem_nhdsWithin_of_mem_nhds hW) self_mem_nhdsWithin)
      exact ⟨y, hy.1, hy.2⟩
    obtain ⟨A, B, hA, hB, hyA, hyB, hAB⟩ := t2_separation (fun h ↦ hyp (hfix y h.symm))
    let O : Set X := A ∩ σ ⁻¹' B ∩ W
    have hO : IsOpen O := (hA.inter (hB.preimage hc)).inter
      (isClosed_closure.isOpen_compl.inter isClosed_closure.isOpen_compl)
    have hbig : U ∪ O ∈ F := by
      refine ⟨hUo.union hO, Set.disjoint_left.mpr ?_⟩
      rintro x (hx | hx) (hx' | hx')
      · exact Set.disjoint_left.mp hUd hx hx'
      · refine hx'.2.2 (subset_closure ?_)
        change σ (σ x) ∈ U
        rwa [hσ x]
      · exact hx.2.2 (subset_closure hx')
      · exact Set.disjoint_left.mp hAB hx'.1.1 hx.1.2
    have hyU : y ∈ U := hU.le_of_ge hbig subset_union_left (Or.inr ⟨⟨hyA, hyB⟩, hyW⟩)
    exact hyW.1 (subset_closure hyU)
  refine ⟨U, σ ⁻¹' U, hUo, hUo.preimage hc, hUd, hmem, mem_closure_iff_nhds.mpr fun t ht ↦ ?_⟩
  have ht' : σ ⁻¹' t ∈ 𝓝 p := hc.continuousAt (by rwa [hp])
  obtain ⟨x, hxt, hxU⟩ := mem_closure_iff_nhds.mp hmem _ ht'
  exact ⟨σ x, hxt, by change σ (σ x) ∈ U; rwa [hσ x]⟩

/-- Let `Y` embed densely in a Hausdorff space with an involution having exactly one fixed point,
which is not isolated and lies in `Y`. Then `Y` is not extremally disconnected. -/
theorem not_extremallyDisconnected_of_involution [T2Space X] {σ : X → X} (hc : Continuous σ)
    (hσ : Function.Involutive σ) {p : X} (hp : σ p = p) (hfix : ∀ x, σ x = x → x = p)
    [(𝓝[≠] p).NeBot] {i : Y → X} (hi : IsDenseInducing i) {q : Y} (hq : i q = p) :
    ¬ ExtremallyDisconnected Y := by
  intro hE
  obtain ⟨U, V, hU, hV, hd, hpU, hpV⟩ := exists_disjoint_open_of_involution hc hσ hp hfix
  have key : ∀ W : Set X, IsOpen W → p ∈ closure W → q ∈ closure (i ⁻¹' W) := by
    intro W hW hpW
    rw [hi.isInducing.closure_eq_preimage_closure_image, mem_preimage, hq,
      image_preimage_eq_inter_range]
    exact closure_minimal (Dense.open_subset_closure_inter hi.dense hW) isClosed_closure hpW
  exact Set.disjoint_left.mp
    (hE.disjoint_closure_of_disjoint_isOpen (hd.preimage i) (hU.preimage hi.continuous)
      (hV.preimage hi.continuous)) (key U hU hpU) (key V hV hpV)

/-- A Hausdorff topological group without elements of order two is extremally disconnected only
if it is discrete. -/
theorem not_extremallyDisconnected_of_group {G : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] (h : ∀ g : G, g⁻¹ = g → g = 1) (hd : ¬ DiscreteTopology G) :
    ¬ ExtremallyDisconnected G := by
  have : (𝓝[≠] (1 : G)).NeBot := by
    rw [neBot_iff, ne_eq, ← isOpen_singleton_iff_punctured_nhds]
    exact fun ho ↦ hd (discreteTopology_of_isOpen_singleton_one ho)
  exact not_extremallyDisconnected_of_involution (X := G) continuous_inv inv_involutive inv_one h
    (i := id) ⟨.id, denseRange_id⟩ (q := (1 : G)) rfl

end TopologyByExample
