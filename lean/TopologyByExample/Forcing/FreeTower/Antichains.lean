/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeTower.Parts
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.CoveredNodes.Delta
import TopologyByExample.Forcing.FreeHechler.Souslin
import TopologyByExample.Forcing.HereditaryRows.FreeReduction

/-!
# Colouring an unbounded part of each thin forest excludes Souslin trees

From a Souslin order remove the outgoing edges of a countable set to make
the order thin. This operation preserves both transitivity and the tree
property. A colouring pulled back along an embedding would cover an
uncountable subset of the original tree by countably many antichains.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeTower

open TransitiveModel FreePoset FreeBranches PnRows

/-- The relation embeds on an unbounded domain into a countably colourable relation. -/
def Coloured (V : Set ZFSet.{u}) [TransitiveModel V] (S : ZFSet.{u}) : Prop :=
  ∃ U, ∃ e ∈ V, Embeds V S e U ∧ ∃ X ∈ V,
    (∀ i ∈ aleph1In V, ∃ n ∈ ZFSet.omega, ZFSet.pair n i ∈ X) ∧
    ∀ n ∈ ZFSet.omega, ∀ i ∈ aleph1In V, ∀ j ∈ aleph1In V,
      ZFSet.pair n i ∈ X → ZFSet.pair n j ∈ X → ZFSet.pair i j ∉ U

/-- Just the partial edge-preserving map is needed. -/
def PartlyColoured (V : Set ZFSet.{u}) [TransitiveModel V] (S : ZFSet.{u}) : Prop :=
  ∃ U, ∃ e ∈ V, Lift (aleph1In V) S e U ∧ ∃ X ∈ V,
    (∀ i ∈ aleph1In V, ∃ n ∈ ZFSet.omega, ZFSet.pair n i ∈ X) ∧
    ∀ n ∈ ZFSet.omega, ∀ i ∈ aleph1In V, ∀ j ∈ aleph1In V,
      ZFSet.pair n i ∈ X → ZFSet.pair n j ∈ X → ZFSet.pair i j ∉ U

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R S z : ZFSet.{u}}

local notation "W" => aleph1In V

private theorem thin_forest (hr : R ∈ V) (h : IsSouslinOrder V W R) :
    ∃ S, Thin V S ∧ (∀ y ∈ W, OrderedBelow W S y) ∧
      ∃ z ∈ V, z ⊆ W ∧ IsCountableIn V z ∧
        ∀ x ∈ W, ∀ y ∈ W, x ∉ z → ZFSet.pair x y ∈ R → ZFSet.pair x y ∈ S := by
  obtain ⟨T, ht, -, z, hz, hs, hc, hT⟩ := exists_thin hr fun _ hm hs ↦ h.countable_bounded hm hs
  let S := ZFSet.pairSep (fun x y ↦ x ∉ z ∧ ZFSet.pair x y ∈ R) W W
  have hm : S ∈ V := pairSep_mem (by zfdef) aleph1In_mem aleph1In_mem
  have hsub : S ⊆ T := by
    intro p hp
    obtain ⟨x, hx, y, hy, rfl, hn, he⟩ := ZFSet.mem_pairSep.mp hp
    exact hT _ hx _ hy (h.mem he).2.2 hn he
  refine ⟨S, ⟨hm, fun p hp ↦ ht.sub p (hsub hp), fun a ha hs hb ↦ ?_, fun c hc hf γ hγ ↦ ?_⟩,
    fun y hy x hx t h₀ hxt hty ↦ ?_, z, hz, hs, hc, fun x hx y hy hn he ↦
      pair_mem_pairSep.mpr ⟨hx, hy, hn, he⟩⟩
  · refine ht.bounded _ ha hs fun c hc hf ↦ ?_
    obtain ⟨β, hβ, h⟩ := hb c hc hf
    exact ⟨β, hβ, fun α hα ↦ ⟨(h α hα).1, hsub (h α hα).2⟩⟩
  · obtain ⟨β, hβ, hγβ, h⟩ := ht.above c hc hf γ hγ
    exact ⟨β, hβ, hγβ, fun a ha he ↦ h a ha (hsub he)⟩
  have he := (pair_mem_pairSep.mp hty).2.2.2
  constructor
  · intro hxt'
    obtain ⟨-, -, hn, he'⟩ := pair_mem_pairSep.mp hxt'
    exact pair_mem_pairSep.mpr ⟨hx, hy, hn, h.trans _ hx _ h₀ _ hy he' he⟩
  intro hxy
  obtain ⟨-, -, hn, he'⟩ := pair_mem_pairSep.mp hxy
  exact pair_mem_pairSep.mpr ⟨hx, h₀, hn, h.pred _ hx _ h₀ _ hy he' he hxt⟩

theorem Coloured.partly (h : Coloured V S) (ht : Thin V S) : PartlyColoured V S := by
  obtain ⟨U, e, he, h, hcol⟩ := h
  refine ⟨U, e, he, ⟨h.sub, ?_, fun _ _ _ _ _ _ _ _ hx hy ha ↦
    (h.step hx hy (ht.lt _ _ ha)).2 ha⟩, hcol⟩
  intro γ hγ
  obtain ⟨β, hβ, y, hy, hb, hγβ, -⟩ := h.above ∅ (empty_mem _)
    ((finitePartIn_iff (empty_mem _)).mpr ⟨ZFSet.empty_subset _, by simp⟩) γ hγ
  exact ⟨β, hβ, hγβ, y, hy, hb⟩

private theorem bounded_anti (ht : IsSouslinOrder V W R)
    (hz : z ∈ V) (hc : IsCountableIn V z)
    (hr : ∀ x ∈ W, ∀ y ∈ W, x ∉ z → ZFSet.pair x y ∈ R → ZFSet.pair x y ∈ S) :
    BoundedAnti V S := by
  intro A hA hs hn
  have hm := sdiff_mem hA hz
  have hd := ht.countable_antichain hm (fun _ h ↦ hs (ZFSet.mem_sdiff.mp h).1) (by
    intro x hx y hy he
    obtain ⟨hx, hx'⟩ := ZFSet.mem_sdiff.mp hx
    exact hn _ hx _ (ZFSet.mem_sdiff.mp hy).1
      (hr _ (hs hx) _ (hs (ZFSet.mem_sdiff.mp hy).1) hx' he))
  refine exists_bound_of_isCountableIn_aleph1 hA hs
    (isCountableIn_of_subset hA (union_mem hm hz) ?_ (isCountableIn_union hm hz hd hc))
  intro a ha
  by_cases h : a ∈ z
  · exact ZFSet.mem_union.mpr (.inr h)
  exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_sdiff.mpr ⟨ha, h⟩))

private theorem PartlyColoured.exclude (h : PartlyColoured V S) (ht : IsSouslinOrder V W R)
    (hz : z ∈ V) (hs : z ⊆ W) (hc : IsCountableIn V z)
    (hr : ∀ x ∈ W, ∀ y ∈ W, x ∉ z → ZFSet.pair x y ∈ R → ZFSet.pair x y ∈ S) : False := by
  obtain ⟨U, e, he, h, X, hx, hcol, hd⟩ := h
  have ha := sdiff_mem (dom_mem he) hz
  have has : dom e \ z ⊆ W := fun _ ha ↦ by
    obtain ⟨_, h'⟩ := mem_dom.mp (ZFSet.mem_sdiff.mp ha).1
    exact (ZFSet.pair_mem_prod.mp (h.1 h')).1
  have hu : IsCofinalAleph1In V (dom e \ z) := by
    obtain ⟨δ, hδ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hz hs hc
    intro γ hγ
    obtain ⟨ξ, hξ, hγξ, hδξ⟩ := exists_mem_aleph1In_above hγ hδ
    obtain ⟨β, hβ, hξβ, y, -, hy⟩ := h.2.1 ξ hξ
    have hlt := (isOrdinal_aleph1In.mem hβ).isTransitive _ hξβ
    exact ⟨_, ZFSet.mem_sdiff.mpr ⟨mem_dom.mpr ⟨_, hy⟩,
      fun h ↦ ZFSet.mem_asymm (hlt hδξ) (hb _ h)⟩, hlt hγξ⟩
  let C (n x : ZFSet.{u}) := ∃ i ∈ W, ZFSet.pair x i ∈ e ∧ ZFSet.pair n i ∈ X
  have hd' : Definable2 V C := by unfold C; zfdef
  refine not_isCountableIn_of_cofinal ha has hu
    (isCountableIn_of_cover omega_mem ha isCountableIn_omega hd' ?_ fun x h' ↦ ?_)
  · intro n hn
    have hnm := trans (omega_mem (M := V)) hn
    have hm : ZFSet.sep (C n) (dom e \ z) ∈ V := sep_mem_of_definable (by zfdef [hd']) ha
    refine ht.countable_antichain hm (fun _ h ↦ has (ZFSet.mem_sep.mp h).1) ?_
    intro x hx y hy hxy
    obtain ⟨hx, i, hi, hxi, hni⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨hy, j, hj, hyj, hnj⟩ := ZFSet.mem_sep.mp hy
    exact hd _ hn _ hi _ hj hni hnj (h.2.2 _ (has hx) _ (has hy) _ hi _ hj hxi hyj
      (hr _ (has hx) _ (has hy) (ZFSet.mem_sdiff.mp hx).2 hxy))
  obtain ⟨i, hi⟩ := mem_dom.mp (ZFSet.mem_sdiff.mp h').1
  have hw := (ZFSet.pair_mem_prod.mp (h.1 hi)).2
  obtain ⟨n, hn, hni⟩ := hcol _ hw
  exact ⟨_, hn, _, hw, hi, hni⟩

/-- It suffices to handle the forests whose antichains are all bounded. -/
theorem noTree_of_partlyColoured (h : ∀ S, Thin V S → (∀ y ∈ W, OrderedBelow W S y) →
    BoundedAnti V S → PartlyColoured V S) :
    ¬ ExistsBinarySouslinTreeIn V := by
  rintro ⟨T, ht, hT⟩
  obtain ⟨R, hr, hR⟩ := exists_souslinOrder ht hT
  obtain ⟨S, hs, ho, z, hz, hz', hc, hr'⟩ := thin_forest hr hR
  exact (h S hs ho (bounded_anti hR hz hc hr')).exclude hR hz hz' hc hr'

/-- Countably colouring an unbounded part of each thin forest suffices. -/
theorem noTree_of_coloured (h : ∀ S, Thin V S → (∀ y ∈ W, OrderedBelow W S y) → Coloured V S) :
    ¬ ExistsBinarySouslinTreeIn V :=
  noTree_of_partlyColoured fun S hs ho _ ↦ (h S hs ho).partly hs

end TopologyByExample.Forcing.FreeTower
