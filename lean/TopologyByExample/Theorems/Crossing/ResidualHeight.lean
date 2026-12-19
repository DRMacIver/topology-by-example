/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Heights above nontrivial fibres

For a refinement which determines both the old projection and the height,
the nontrivial new fibres give an Fσ obstruction in the product. Distinct
heights above a fixed old centre yield disjoint nondegenerate subcontinua
of the old fibre. Thus Suslinian fibres give countable vertical sections.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Crossing

/-- The heights realised by nontrivial refined fibres form a countable set over each
centre if every original fibre is Suslinian. -/
theorem exists_residual_height {X Y : Type} [TopologicalSpace X] [CompactSpace X]
    [TopologicalSpace Y] [T2Space Y]
    {p : X → Y} (hp : Continuous p) {h : X → unitInterval} (hh : Continuous h)
    {q : X → (ℕ → ℝ)} (hq : Continuous q) (hconn : ∀ z, IsPreconnected (q ⁻¹' {z}))
    (hsub : ∀ x z, q x = q z → p x = p z ∧ h x = h z)
    (hg : IsGδ {z | (q ⁻¹' {z}).Subsingleton})
    (hs : ∀ y, ∀ 𝒞 : Set (Set X), (∀ K ∈ 𝒞, K ⊆ p ⁻¹' {y} ∧ IsCompact K ∧
      IsConnected K ∧ K.Nontrivial) → 𝒞.PairwiseDisjoint id → 𝒞.Countable) :
    ∃ D : Set (Y × unitInterval), IsGδ Dᶜ ∧ (∀ y, {r | (y, r) ∈ D}.Countable) ∧
      ∀ x, (p x, h x) ∉ D → (q ⁻¹' {q x}).Subsingleton := by
  let f (x : X) := (p x, h x)
  let G := q ⁻¹' {z | (q ⁻¹' {z}).Subsingleton}
  refine ⟨f '' Gᶜ, ?_, ?_, fun x hx ↦ by
    by_contra hn
    exact hx ⟨x, hn, rfl⟩⟩
  · obtain ⟨U, ho, hU⟩ := (hg.preimage hq).eq_iInter_nat
    change G = _ at hU
    rw [hU, compl_iInter, image_iUnion, compl_iUnion]
    exact IsGδ.iInter_of_isOpen fun n ↦
      (((ho n).isClosed_compl.isCompact.image (hp.prodMk hh)).isClosed).isOpen_compl
  · intro y
    let S := {r | (y, r) ∈ f '' Gᶜ}
    choose x hx he using fun r : S ↦ show ∃ x ∈ Gᶜ, f x = (y, r.val) from r.property
    let K (r : S) := q ⁻¹' {q (x r)}
    have hK (r : S) : K r ⊆ p ⁻¹' {y} ∧ IsCompact (K r) ∧ IsConnected (K r) ∧
        (K r).Nontrivial := by
      have hn : (K r).Nontrivial := not_subsingleton_iff.mp (hx r)
      exact ⟨fun z hz ↦ (hsub z (x r) hz).1.trans (congrArg Prod.fst (he r)),
        (isClosed_singleton.preimage hq).isCompact, ⟨hn.nonempty, hconn _⟩, hn⟩
    have heq (r s : S) (z : X) (hr : z ∈ K r) (hs : z ∈ K s) : r = s := by
      have eq (a : S) (ha : z ∈ K a) : h z = a.val :=
        (hsub z (x a) ha).2.trans (congrArg Prod.snd (he a))
      exact Subtype.ext ((eq r hr).symm.trans (eq s hs))
    have hc : (range K).Countable := by
      refine hs y _ (by rintro _ ⟨r, rfl⟩; exact hK r) ?_
      rintro _ ⟨r, rfl⟩ _ ⟨s, rfl⟩ hne
      exact disjoint_left.mpr fun z hr hz ↦ hne (congrArg K (heq r s z hr hz))
    have hinj : Function.Injective K :=
      fun r s h ↦ heq r s (x r) rfl (h.subset (show x r ∈ K r from rfl))
    exact countable_coe_iff.mp <| countable_univ_iff.mp <|
      countable_of_injective_of_countable_image hinj.injOn (by rwa [image_univ])

end TopologyByExample.Crossing
