/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardLimits
public import TopologyByExample.Theorems.CocountableTopology
public import Mathlib.Analysis.Real.Cardinality

/-!
# The network weight of a cocountable topology

Viewing incidence in a network from the side of points gives a family
of sets in which no member is covered by countably many others. This
gives a combinatorial expression for the network weight.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

variable {X I : Type u}

/-- Each set is separated from every countable union of the others. -/
def Separates (A : X → Set I) : Prop :=
  ∀ x : X, ∀ s : Set X, s.Countable → x ∉ s → ∃ i ∈ A x, ∀ y ∈ s, i ∉ A y

/-- The least infinite size of an index set supporting a family indexed by X
in which no member is covered by countably many others. -/
def countableSeparation (X : Type u) : Cardinal.{u} :=
  max ℵ₀ (sInf {κ : Cardinal.{u} | ∃ (I : Type u) (A : X → Set I), Separates A ∧ #I = κ})

theorem countableSeparation_le {A : X → Set I} (ha : Separates A) {κ : Cardinal.{u}}
    (hk : ℵ₀ ≤ κ) (hi : #I ≤ κ) : countableSeparation X ≤ κ := by
  apply max_le hk
  exact le_trans (b := #I) (csInf_le (OrderBot.bddBelow _) ⟨I, A, ha, rfl⟩) hi

private theorem separation_set_nonempty (X : Type u) :
    {κ : Cardinal.{u} | ∃ (I : Type u) (A : X → Set I), Separates A ∧ #I = κ}.Nonempty := by
  refine ⟨#X, X, fun x ↦ {x}, ?_, rfl⟩
  exact fun x s _ hx ↦ ⟨x, rfl, fun y hy h ↦ hx ((mem_singleton_iff.mp h).symm ▸ hy)⟩

/-- A network separates any point from any countable set missing it,
and such a separation family conversely supplies a network. -/
theorem networkWeight_cocountable (X : Type u) :
    networkWeight (CocountableTopology X) = countableSeparation X := by
  let e : X ≃ CocountableTopology X := CocountableTopology.of
  apply le_antisymm
  · obtain ⟨I, A, ha, hi⟩ := csInf_mem (separation_set_nonempty X)
    let N (i : I) := {x : CocountableTopology X | i ∈ A (e.symm x)}
    refine (networkWeight_le_iff (le_max_left _ _)).mpr
      ⟨range N, ?_, mk_range_le.trans (hi.trans_le (le_max_right _ _))⟩
    intro x U ho hx
    have hc := (CocountableTopology.isOpen_iff.mp ho ⟨x, hx⟩).preimage e.injective
    obtain ⟨i, hi, hs⟩ := ha (e.symm x) _ hc (by simpa using hx)
    refine ⟨N i, mem_range_self _, hi, fun y hy ↦ ?_⟩
    by_contra hn
    exact hs (e.symm y) (by simpa using hn) hy
  obtain ⟨N, hN, hn⟩ := exists_network_mk_le_networkWeight (CocountableTopology X)
  let A (x : X) := {i : N | e x ∈ i.val}
  refine countableSeparation_le (A := A) ?_ (aleph0_le_networkWeight _) hn
  intro x s hs hx
  have ho : IsOpen (e '' s)ᶜ := (hs.image e).isClosed_cocountableTopology.isOpen_compl
  obtain ⟨U, hu, hm, hsub⟩ := hN (e x) _ ho (by simpa using hx)
  exact ⟨⟨U, hu⟩, hm, fun y hy h ↦ hsub h (mem_image_of_mem e hy)⟩

theorem aleph_one_le_sepCountable : (ℵ₁ : Cardinal.{0}) ≤ countableSeparation ℝ := by
  rw [← networkWeight_cocountable]
  have hd : ℵ₀ < density (CocountableTopology ℝ) :=
    lt_of_le_of_ne (aleph0_le_density _) (fun he ↦ CocountableTopology.not_separableSpace
      (density_eq_aleph0_iff.mp he.symm))
  exact aleph_one_le_iff.mpr (hd.trans_le (density_le_networkWeight _))

theorem sepCountable_le_continuum : countableSeparation ℝ ≤ 𝔠 := by
  rw [← networkWeight_cocountable]
  refine (networkWeight_le_card _).trans (max_le aleph0_le_continuum ?_)
  exact ((mk_congr (CocountableTopology.of (X := ℝ))).symm.trans mk_real).le

end TopologyByExample.Cardinals.Standard
