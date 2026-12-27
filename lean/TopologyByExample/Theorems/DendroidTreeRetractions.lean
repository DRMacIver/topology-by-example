/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendroidTrim
public import TopologyByExample.Theorems.DendriteMaps
import Mathlib.Tactic.Linarith

/-!
# Small tree retractions avoid every endpoint

Use a tree retraction moving points by less than half the desired
distance. A second retraction cuts off the extremities of that tree.
Every remaining point lies on two branches, even in the original
space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.Dendroids

open scoped unitInterval

variable {X : Type} [TopologicalSpace X]


/-- No arc passes through the given point at an interior parameter. -/
@[expose] def IsArcEnd {Y : Type*} [TopologicalSpace Y] (x : Y) : Prop :=
  ∀ f : I → Y, IsEmbedding f → ∀ t : I, f t = x → t = 0 ∨ t = 1

/-- A dendrite with only finitely many endpoints, allowing a singleton. -/
@[expose] def FiniteTree (Y : Type*) [TopologicalSpace Y] : Prop :=
  DendriteSpace Y ∧ {x : Y | IsArcEnd x}.Finite

/-- Dendroid endpoints are exactly the points which cannot be interior to an arc. -/
theorem end_iff_arcEnd (hX : Dendroid X) (x : X) : IsEnd x ↔ IsArcEnd x := by
  have : T2Space X := hX.1.1.2.2.2
  constructor
  · intro h f hf t ht
    have he : x ∈ hull (f 0) (f 1) := by
      rw [hull_eq_range hX hf.continuous hf.injective]
      exact ⟨t, ht⟩
    exact (h _ _ he).imp (fun e ↦ hf.injective (ht.trans e))
      (fun e ↦ hf.injective (ht.trans e))
  intro h a b hx
  rcases eq_or_ne a b with rfl | hab
  · rw [hull_self] at hx
    exact .inl hx
  obtain ⟨f, hc, hi, rfl, rfl⟩ := exists_arc hX hab
  rw [hull_eq_range hX hc hi] at hx
  obtain ⟨t, ht⟩ := hx
  rcases h f (hc.isClosedEmbedding hi).isEmbedding t ht with rfl | rfl
  · exact .inl ht.symm
  · exact .inr ht.symm

/-- Every nondegenerate dendrite is a dendroid. -/
theorem of_dendrite [Nontrivial X] (hX : DendriteSpace X) : Dendroid X := by
  obtain ⟨hc, hm, hn, hl, ho⟩ := hX
  have hu := ho.hereditarilyUnicoherentSpace
  have h : Continuum X := ⟨inferInstance, hc, hn, inferInstance⟩
  exact ⟨⟨h, hm⟩, arcConnectedSpace_iff_injectivelyPathConnectedSpace.mpr
    Peano.injectivelyPathConnectedSpace, h, fun A B ha hb ↦
    hu A B ha.1 ha.2.isPreconnected hb.1 hb.2.isPreconnected⟩

/-- A retraction onto a finite tree with fibres of diameter less than the given scale. -/
@[expose] def SmallRetraction (Y : Type*) [MetricSpace Y] (ε : ℝ) : Prop :=
  ∃ (T : Set Y) (r : Y → ↥T), IsCompact T ∧ FiniteTree ↥T ∧ Continuous r ∧
    (∀ t : ↥T, r t.val = t) ∧ ∀ t : ↥T, ∀ x y : Y, r x = t → r y = t → dist x y < ε

/-- In any space admitting small tree retractions there are arbitrarily small
retractions all of whose values lie on two branches of the ambient space. -/
theorem twoBranches_retraction {Y : Type} [MetricSpace Y] [Nontrivial Y]
    (hs : ∀ δ : ℝ, 0 < δ → SmallRetraction Y δ) {ε : ℝ} (he : 0 < ε) :
    ∃ f : C(Y, Y), (∀ x, f (f x) = f x) ∧ (∀ x, dist x (f x) < ε) ∧
      f.Nullhomotopic ∧ ∀ x, TwoBranches (f x) := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  obtain ⟨T, r, -, hT, hr, hfix, hfib⟩ := hs _ (lt_min (half_pos he) (dist_pos.mpr hab))
  have ht : Nontrivial T := ⟨r a, r b, fun h ↦
    (lt_irrefl _ ((hfib _ _ _ rfl h.symm).trans_le (min_le_right ..)))⟩
  have hD := of_dendrite hT.1
  have hf : {t : T | IsEnd t}.Finite :=
    hT.2.subset fun t h ↦ (end_iff_arcEnd hD t).mp h
  obtain ⟨u, hu, hdist, hm⟩ := trim hD hf (half_pos he)
  refine ⟨⟨fun x ↦ u (r x), continuous_subtypeVal.comp (u.continuous.comp hr)⟩, ?_, ?_, ?_, ?_⟩
  · intro x
    exact congrArg Subtype.val (show u (r (u (r x))) = u (r x) by rw [hfix, hu])
  · intro x
    have h₁ := (hfib (r x) x _ rfl (hfix (r x))).trans_le (min_le_left ..)
    have h₂ : dist (r x : Y) (u (r x) : Y) < ε / 2 := hdist (r x)
    change dist x (u (r x) : Y) < ε
    linarith [dist_triangle x (r x : Y) (u (r x) : Y)]
  · have := hT.1.contractibleSpace
    exact ((id_nullhomotopic ↥T).comp_left (u.comp ⟨r, hr⟩)).comp_right
      ⟨Subtype.val, continuous_subtypeVal⟩
  · intro x
    have h : TwoBranches (u (r x)) :=
      of_not_not fun h ↦ hm _ ((end_iff_no_branches hD _).mpr h)
    exact h.map continuous_subtypeVal Subtype.val_injective

end TopologyByExample.Dendroids
