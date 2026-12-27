/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigma
public import Mathlib.Topology.Bases

/-!
# Coordinate lines in Σ-products

Each projection is open. Near any tuple, a prescribed fibre over the
base contains a coordinate line avoiding any countable exceptional set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

variable {A X I : Type*} [TopologicalSpace X] {b : A → X}

theorem open_project (i : A) : IsOpenMap (project (b := b) i) := by
  intro V hv
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨x, hx, rfl⟩
  refine mem_of_superset ((hv.preimage (continuous_line x i)).mem_nhds ?_) ?_
  · simpa only [mem_preimage, line_project] using hx
  exact fun z hz ↦ ⟨_, hz, project_line x i z⟩

theorem quotient_project (i : A) : IsQuotientMap (project (b := b) i) :=
  (open_project i).isQuotientMap (continuous_project i) (surjective_project i)

/-- A neighbourhood contains every tuple agreeing on some finite set. -/
theorem finite_control (x : sigmaSet b) {V : Set (sigmaSet b)} (hv : V ∈ 𝓝 x) :
    ∃ F : Finset A, ∀ y : sigmaSet b, (∀ i ∈ F, y.val i = x.val i) → y ∈ V := by
  obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hv
  obtain ⟨U, hu, rfl⟩ :=
    (isOpen_induced_iff (f := (Subtype.val : sigmaSet b → A → X))).mp ho
  obtain ⟨F, u, hf, hs⟩ := isOpen_pi_iff.mp hu x.val hx
  exact ⟨F, fun y h ↦ hw (hs (fun i hi ↦ (h i hi).symm ▸ (hf i hi).2))⟩

omit [TopologicalSpace X] in
open Classical in
theorem line_away (x : sigmaSet b) (i : A) (z : X) {j : A} (hj : j ≠ i) :
    (line x i z).val j = x.val j :=
  Function.update_of_ne hj _ _

theorem outside_countable [Uncountable I] {D : Set I} (hd : D.Countable) :
    ∃ i, i ∉ D := by
  by_contra! h
  exact not_countable_univ (hd.mono fun i _ ↦ h i)

/-- Within any neighbourhood, vary a coordinate over a prescribed
base value, avoiding a chosen countable set of coordinates. -/
theorem exists_line [Uncountable I] (x : Space X I) {V : Set (Space X I)} (hv : V ∈ 𝓝 x)
    (a : X) {C : Set (X × I)} (hc : C.Countable) :
    ∃ i : I, (a, i) ∉ C ∧ ∀ z, line x (a, i) z ∈ V := by
  obtain ⟨F, hf⟩ := finite_control x hv
  have hinj : Function.Injective (fun i : I ↦ (a, i)) :=
    fun _ _ h ↦ (Prod.mk.inj h).2
  obtain ⟨i, hi⟩ := outside_countable ((hc.union F.countable_toSet).preimage hinj)
  refine ⟨i, fun h ↦ hi (.inl h), fun z ↦ hf _ fun j hj ↦ line_away _ _ _ ?_⟩
  exact fun he ↦ hi (.inr (show (a, i) ∈ F from he ▸ hj))

end TopologyByExample.HomogeneousSigma
