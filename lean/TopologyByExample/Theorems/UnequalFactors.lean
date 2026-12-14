/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.Irreducible
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Splitting homeomorphisms of products by cardinality

Let X be uncountable with all proper closed subsets countable, and let Y be
countable. Assume both are T₁ and hyperconnected. The horizontal fibres are
the minimal uncountable closed irreducible sets. Once a homeomorphism is
known to permute them, the rectangle property of irreducible sets forces
the vertical fibres to be preserved as a family too.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.HomeoGroups

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Homeomorphisms of the product act separately on the two factors. -/
@[expose] public def SplitsProduct (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  ∀ e : X × Y ≃ₜ X × Y, ∃ (f : X ≃ₜ X) (g : Y ≃ₜ Y), e = f.prodCongr g

private theorem rectangle {B : Set (X × Y)} (hB : IsClosed B) (hir : IsPreirreducible B)
    {p q : X × Y} (hp : p ∈ B) (hq : q ∈ B) : (p.1, q.2) ∈ B := by
  by_contra hn
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ :=
    isOpen_prod_iff.mp hB.isOpen_compl p.1 q.2 hn
  obtain ⟨z, hz, h1, h2⟩ := hir _ _ (hu.preimage continuous_fst)
    (hv.preimage continuous_snd) ⟨p, hp, hx⟩ ⟨q, hq, hy⟩
  exact hd (show z ∈ U ×ˢ V from ⟨h1, h2⟩) hz

variable [Uncountable X] [Countable Y] [PreirreducibleSpace X] [T1Space Y]
  (hc : ∀ A : Set X, IsClosed A → A ≠ univ → A.Countable)

include hc in
private theorem maps_line (e : X × Y ≃ₜ X × Y) (x : X) (y : Y) (u : X) :
    (e.symm (u, (e (x, y)).2)).2 = y := by
  let B := e '' (Prod.snd ⁻¹' {y})
  have hb : IsClosed B := e.isClosedMap _ (isClosed_singleton.preimage continuous_snd)
  have hi : IsPreirreducible B := by
    have he : (Prod.snd ⁻¹' {y} : Set (X × Y)) = (fun z ↦ (z, y)) '' univ := by
      ext ⟨a,b⟩
      simp [eq_comm]
    unfold B
    rw [he]
    exact (PreirreducibleSpace.isPreirreducible_univ.image _
      (continuous_id.prodMk continuous_const).continuousOn).image
      _ e.continuous.continuousOn
  let A := {z | (z, (e (x, y)).2) ∈ B}
  have hu : A = univ := by
    by_contra hn
    have ha := hc A (hb.preimage (continuous_id.prodMk continuous_const)) hn
    have hbc : B.Countable := (ha.prod (countable_univ (α := Y))).mono (by
      intro z hz
      exact ⟨rectangle hb hi hz (mem_image_of_mem e (show (x,y) ∈ Prod.snd ⁻¹' {y} from rfl)),
        mem_univ _⟩)
    have hsub : (univ : Set X) ⊆ Prod.fst '' (e ⁻¹' B) :=
      fun z _ ↦ ⟨(z,y), mem_image_of_mem e (show (z,y) ∈ Prod.snd ⁻¹' {y} from rfl), rfl⟩
    exact not_countable_univ (((hbc.preimage e.injective).image _).mono hsub)
  obtain ⟨p, hp, he⟩ := (show u ∈ A by rw [hu]; trivial)
  rw [← he, e.symm_apply_apply]
  exact hp

variable [PreirreducibleSpace Y] [T1Space X]

include hc in
private theorem first (e : X × Y ≃ₜ X × Y) (x : X) (y z : Y) :
    (e (x, y)).1 = (e (x, z)).1 := by
  let B := e '' (Prod.fst ⁻¹' {x})
  have hb : IsClosed B := e.isClosedMap _ (isClosed_singleton.preimage continuous_fst)
  have hi : IsPreirreducible B := by
    have he : (Prod.fst ⁻¹' {x} : Set (X × Y)) = Prod.mk x '' univ := by
      ext ⟨a,b⟩
      simp [eq_comm]
    unfold B
    rw [he]
    exact (PreirreducibleSpace.isPreirreducible_univ.image _
      (continuous_const.prodMk continuous_id).continuousOn).image _ e.continuous.continuousOn
  have hm (t : Y) : e (x,t) ∈ B := ⟨(x,t), rfl, rfl⟩
  obtain ⟨⟨u,v⟩, hp, he⟩ := rectangle hb hi (hm y) (hm z)
  change u = x at hp
  subst u
  have hv := maps_line hc e x z (e (x,y)).1
  rw [← he, e.symm_apply_apply] at hv
  change v = z at hv
  subst v
  exact (congrArg Prod.fst he).symm

include hc in
/-- Countability of proper closed sets distinguishes the factors intrinsically. -/
public theorem splits_of_countable_closed [Nonempty Y] : SplitsProduct X Y := by
  intro e
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  have fst (g : X × Y ≃ₜ X × Y) (a : X) :
      (g.symm ((g (a, y)).1, y)).1 = a := by
    rw [first hc _ _ y (g (a, y)).2, Prod.mk.eta, g.symm_apply_apply]
  let f : X ≃ₜ X :=
    { toFun := fun a ↦ (e (a, y)).1
      invFun := fun a ↦ (e.symm (a, y)).1
      left_inv := fst e
      right_inv := fst e.symm
      continuous_toFun := continuous_fst.comp (e.continuous.comp
        (continuous_id.prodMk continuous_const))
      continuous_invFun := continuous_fst.comp (e.symm.continuous.comp
        (continuous_id.prodMk continuous_const)) }
  let g : Y ≃ₜ Y :=
    { toFun := fun b ↦ (e (x, b)).2
      invFun := fun b ↦ (e.symm (x, b)).2
      left_inv := fun b ↦ maps_line hc e x b x
      right_inv := fun b ↦ maps_line hc e.symm x b x
      continuous_toFun := continuous_snd.comp (e.continuous.comp
        (continuous_const.prodMk continuous_id))
      continuous_invFun := continuous_snd.comp (e.symm.continuous.comp
        (continuous_const.prodMk continuous_id)) }
  refine ⟨f, g, Homeomorph.ext ?_⟩
  rintro ⟨a,b⟩
  refine Prod.ext (first hc e a b y) ?_
  exact g.symm.injective ((maps_line hc e a b x).trans (g.symm_apply_apply b).symm)

end TopologyByExample.HomeoGroups
