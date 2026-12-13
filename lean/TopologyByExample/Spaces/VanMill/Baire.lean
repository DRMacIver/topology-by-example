/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.SetTheory.Cardinal.Continuum

/-!
# The Baire property of van Mill's subgroup

A set meeting every uncountable closed set in a perfect Polish space meets every
uncountable Gδ set, since such a set contains a compact copy of Cantor space. In
particular it intersects every dense Gδ set densely, which makes it a Baire space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Filter Set Topology Cardinal

namespace TopologyByExample.VanMill

variable {X : Type} [TopologicalSpace X] [PolishSpace X] {S : Set X}
  (h : ∀ K : Set X, IsClosed K → ¬ K.Countable → (K ∩ S).Nonempty)

private theorem residual_compl_countable [PerfectSpace X] {A : Set X} (hA : A.Countable) :
    Aᶜ ∈ residual X := by
  have : Countable A := hA.to_subtype
  have hr : (⋂ x : A, {x.val}ᶜ) ∈ residual X :=
    countable_iInter_mem.mpr fun x ↦
      residual_of_dense_open isOpen_compl_singleton (dense_compl_singleton x.val)
  exact mem_of_superset hr fun x hx hxA ↦ mem_iInter.mp hx ⟨x, hxA⟩ rfl

/-- Removing countably many points from a square leaves a dense path-connected grid.
Use every row and column that misses the deleted points. -/
public theorem dense_grid [Nontrivial X] [PathConnectedSpace X]
    (K : Set (X × X)) (hK : K.Countable) :
    ∃ D : Set (X × X), Dense D ∧ IsPathConnected D ∧ Disjoint D K := by
  let A := (Prod.fst '' K)ᶜ
  let B := (Prod.snd '' K)ᶜ
  have ha : Dense A := dense_of_mem_residual (residual_compl_countable (hK.image Prod.fst))
  have hb : Dense B := dense_of_mem_residual (residual_compl_countable (hK.image Prod.snd))
  obtain ⟨a, ha'⟩ := ha.nonempty
  obtain ⟨b, hb'⟩ := hb.nonempty
  refine ⟨A ×ˢ Set.univ ∪ Set.univ ×ˢ B,
    (ha.prod dense_univ).mono subset_union_left, ?_, ?_⟩
  · refine ⟨(a, b), Or.inl ⟨ha', trivial⟩, ?_⟩
    rintro ⟨x, y⟩ hxy
    have hx := joinedIn_univ.mpr (PathConnectedSpace.joined a x)
    have hy := joinedIn_univ.mpr (PathConnectedSpace.joined b y)
    rcases hxy with h | h
    · exact ((hx.prod (JoinedIn.refl hb')).mono subset_union_right).trans
        (((JoinedIn.refl h.1).prod hy).mono subset_union_left)
    · exact (((JoinedIn.refl ha').prod hy).mono subset_union_left).trans
        ((hx.prod (JoinedIn.refl h.2)).mono subset_union_right)
  · apply disjoint_left.mpr
    rintro p (hp | hp) h
    · exact hp.1 ⟨p, h, rfl⟩
    · exact hp.2 ⟨p, h, rfl⟩

include h

/-- Meeting all uncountable closed sets suffices to meet all uncountable Gδ sets. -/
public theorem meets_gdelta_of_meets_closed {A : Set X} (hA : IsGδ A) (hc : ¬ A.Countable) :
    (A ∩ S).Nonempty := by
  have := hA.polishSpace
  have hu : ¬ (univ : Set A).Countable :=
    fun h' ↦ hc (countable_coe_iff.mp (countable_univ_iff.mp h'))
  obtain ⟨f, _, hf, hi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable hu
  have hi' := Subtype.val_injective.comp hi
  have hr : ¬ (range (Subtype.val ∘ f)).Countable := by
    intro hcount
    have hcard : #(ℕ → Bool) = 𝔠 := by simp [Cardinal.mk_pi, Cardinal.two_power_aleph0]
    have : Countable (ℕ → Bool) := by
      apply countable_univ_iff.mp
      apply (hcount.preimage hi').mono
      intro x _
      exact ⟨x, rfl⟩
    have hle := Cardinal.mk_le_aleph0 (α := ℕ → Bool)
    rw [hcard] at hle
    exact aleph0_lt_continuum.not_ge hle
  obtain ⟨_, ⟨t, rfl⟩, ht⟩ := h _ (isCompact_range (continuous_subtypeVal.comp hf)).isClosed hr
  exact ⟨_, (f t).property, ht⟩

variable [PerfectSpace X]

/-- Every dense Gδ set intersects the subgroup densely in the ambient space. -/
public theorem dense_inter_of_meets_closed {D : Set X} (hD : IsGδ D) (hd : Dense D) :
    Dense (D ∩ S) := by
  apply dense_iff_inter_open.mpr
  intro U ho hu
  rw [← inter_assoc]
  apply meets_gdelta_of_meets_closed h (ho.isGδ.inter hD)
  intro hc
  have hr := residual_compl_countable hc
  obtain ⟨x, hx, hxD, hx'⟩ := (dense_of_mem_residual
    (inter_mem (residual_of_dense_Gδ hD hd) hr)).inter_open_nonempty U ho hu
  exact hx' ⟨hx, hxD⟩

/-- A subset of a perfect Polish space meeting every uncountable closed set is Baire. -/
public theorem baireSpace_of_meets_closed : BaireSpace S := by
  have hd : Dense S := by
    simpa using dense_inter_of_meets_closed h isOpen_univ.isGδ dense_univ
  constructor
  intro f ho hf
  choose g hgo hgd hg using fun n ↦ exists_open_dense_of_open_dense_subtype hd (ho n) (hf n)
  have hi := dense_inter_of_meets_closed h (IsGδ.iInter_of_isOpen hgo)
    (dense_iInter_of_isOpen hgo hgd)
  apply Subtype.dense_iff.mpr
  have he : Subtype.val '' (⋂ n, f n) = (⋂ n, g n) ∩ S := by
    simp_rw [← hg, ← preimage_iInter, image_preimage_eq_inter_range, Subtype.range_val]
  rw [he]
  exact fun x _ ↦ hi x

/-- Every open subspace also has the Baire property. -/
public theorem baireSpace_open_of_meets_closed {U : Set S} (ho : IsOpen U) :
    BaireSpace U := by
  have := baireSpace_of_meets_closed h
  exact ho.baireSpace

end TopologyByExample.VanMill
