/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SierpinskiProduct
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.CutPoints
import Mathlib.Tactic.TypeStar

/-!
# The Sierpiński product

Each vertical pair consists of comparable points. They obstruct embedded arcs,
force a dispersion set to meet every fibre, and allow a continuous choice of
fixed point for the vertical coordinate of a self-map.
An intact horizontal copy and the remaining vertical fibres rule out cut points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Function

namespace TopologyByExample.PilotSierpinski

variable {X : Type*} [TopologicalSpace X]

/-- Every neighbourhood of the bottom contains the top. -/
theorem top_specializes (x : X) (p : Prop) : (x, True) ⤳ (x, p) :=
  SierpinskiProduct.specializes_true x p

/-- A horizontal level of the product. -/
def level (p : Prop) (x : X) : X × Prop := (x, p)

/-- The horizontal levels are embedded copies of the original space. -/
theorem embedding_level (p : Prop) : IsEmbedding (level (X := X) p) :=
  .of_leftInverse (f := Prod.fst) (fun _ ↦ rfl) continuous_fst
    (continuous_id.prodMk continuous_const)

/-- The vertical coordinate at the upper point selects a fixed point of the
vertical function. Apply the horizontal fixed-point property along that section. -/
theorem fixedPointProperty_iff :
    FixedPointProperty (X × Prop) ↔ FixedPointProperty X := by
  constructor
  · exact fun h ↦ by_contra fun hn ↦ PolishSpaces.prod_not_fixedPointProperty_of_left hn h
  intro h
  refine ⟨fun f hf ↦ ?_⟩
  let p (x : X) := (f (x, True)).2
  have hp : Continuous p := continuous_snd.comp (hf.comp (embedding_level True).continuous)
  obtain ⟨x, hx⟩ := h.out (fun x ↦ (f (x, p x)).1)
    (continuous_fst.comp (hf.comp (continuous_id.prodMk hp)))
  refine ⟨(x, p x), Prod.ext hx ?_⟩
  change (f (x, p x)).2 = p x
  by_cases e : p x
  · exact congrArg (fun q ↦ (f (x, q)).2) (eq_true e)
  · have hft := (top_specializes x (p x)).map hf
    have hs := (specializes_prod.mp hft).2
    exact (eq_false fun h ↦ e (of_eq_true (hs.mem_open isOpen_singleton_true
      (eq_true h)))).trans (eq_false e).symm

private theorem no_arc {x y : X} (hs : x ⤳ y) (hne : x ≠ y) (h : ArcConnectedSpace X) :
    False := by
  obtain ⟨p, hp⟩ := h.exists_arc _ _ hne
  have h' : p 0 ⤳ p 1 := by rwa [p.source, p.target]
  exact zero_ne_one (hp.isInducing.specializes_iff.mp h').eq

/-- The vertical pair cannot lie together on an embedded arc. -/
theorem not_arcConnectedSpace [Nonempty X] : ¬ ArcConnectedSpace (X × Prop) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact no_arc (top_specializes x False) (by simp)

/-- Every open neighbourhood of a bottom point contains the obstructing pair. -/
theorem not_locallyArcConnectedSpace [Nonempty X] :
    ¬ LocallyArcConnectedSpace (X × Prop) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  intro h
  obtain ⟨U, hu, hx, _, ha⟩ := h.exists_open (x, False) univ isOpen_univ trivial
  let a : U := ⟨(x, True), (top_specializes x False).mem_open hu hx⟩
  let b : U := ⟨(x, False), hx⟩
  exact no_arc ((subtype_specializes_iff a b).mpr (top_specializes x False))
    (fun he ↦ (show (x, True) ≠ (x, False) by simp) (congrArg Subtype.val he)) ha

private theorem fibre_preconnected (x : X) :
    IsPreconnected (range (fun p : Prop ↦ (x, p))) := by
  intro U V hu hv _ h₁ h₂
  obtain ⟨_, ⟨p, rfl⟩, hp⟩ := h₁
  obtain ⟨_, ⟨q, rfl⟩, hq⟩ := h₂
  exact ⟨(x, True), mem_range_self _, (top_specializes x p).mem_open hu hp,
    (top_specializes x q).mem_open hv hq⟩

/-- A dispersion set must meet each vertical pair. -/
theorem hasCountableDispersionSet_iff :
    HasCountableDispersionSet (X × Prop) ↔ Countable X := by
  constructor
  · intro h
    obtain ⟨D, hd, ht⟩ := h.exists_set
    refine countable_univ_iff.mp ((hd.image Prod.fst).mono ?_)
    intro x _
    by_contra hn
    have hs : range (fun p : Prop ↦ (x, p)) ⊆ Dᶜ := by
      rintro _ ⟨p, rfl⟩ hm
      exact hn ⟨_, hm, rfl⟩
    exact (show (x, True) ≠ (x, False) by simp)
      (ht _ hs (fibre_preconnected x) (mem_range_self _) (mem_range_self _))
  · intro h
    exact HasCountableDispersionSet.of_countable

/-- The horizontal copy of the base at the level opposite the deletion is intact.
Each remaining point can be joined to that copy inside its own fibre. -/
theorem not_hasCutPoint : ¬ HasCutPoint (X × Prop) := by
  intro h
  obtain ⟨⟨x, p⟩, hn⟩ := h.exists_point
  let := (isPreconnected_univ (α := X × Prop)).image Prod.fst continuous_fst.continuousOn
  have hc : PreconnectedSpace X :=
    ⟨by simpa [image_univ, Prod.fst_surjective.range_eq] using this⟩
  let S : Set (X × Prop) := range (level (¬p))
  have hS : IsPreconnected S := isPreconnected_range (embedding_level _).continuous
  have hs : S ⊆ {(x, p)}ᶜ := by
    rintro _ ⟨y, rfl⟩ he
    exact (show (¬p) ≠ p by simp) (congrArg Prod.snd he)
  apply hn
  apply isPreconnected_of_forall (x, ¬p)
  rintro ⟨y, q⟩ hy
  by_cases he : y = x
  · subst y
    have hq : q = (¬p) := by
      have hne : q ≠ p := fun e ↦ hy (Prod.ext rfl e)
      by_cases hp : p <;> by_cases hq : q <;> simp_all
    subst q
    exact ⟨S, hs, mem_range_self _, mem_range_self _, hS⟩
  let T := range (fun q : Prop ↦ (y, q))
  have ht : T ⊆ {(x, p)}ᶜ := by
    rintro _ ⟨r, rfl⟩ hz
    exact he (congrArg Prod.fst hz)
  exact ⟨S ∪ T, union_subset hs ht, Or.inl (mem_range_self _), Or.inr (mem_range_self _),
    hS.union (y, ¬p) (mem_range_self _) (mem_range_self _) (fibre_preconnected y)⟩

/-- A closed point supplies a closed attachment point at the bottom level. -/
theorem closed_bottom {x : X} (hx : IsClosed ({x} : Set X)) :
    IsClosed ({(x, False)} : Set (X × Prop)) := by
  rw [← singleton_prod_singleton]
  refine hx.prod ?_
  rw [show ({False} : Set Prop) = {True}ᶜ by ext p; simp]
  exact isOpen_singleton_true.isClosed_compl

/-- A base without a countable dispersion set retains that sign. -/
theorem not_hasCountableDispersionSet (h : ¬ HasCountableDispersionSet X) :
    ¬ HasCountableDispersionSet (X × Prop) := by
  intro hp
  let := hasCountableDispersionSet_iff.mp hp
  exact h HasCountableDispersionSet.of_countable

end TopologyByExample.PilotSierpinski
