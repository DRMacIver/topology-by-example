/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.Projection
public import TopologyByExample.Theorems.CpExtraDensity

/-!
# Controlling disjoint families by the compact factor

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints

variable {X K J : Type} [TopologicalSpace X] [TopologicalSpace K]

/-- In a Boolean cube only countably many members of a pairwise
disjoint open family can be nonempty. -/
theorem nonempty_sections {ι : Type} (V : ι → Set (J → Bool)) (ho : ∀ i, IsOpen (V i))
    (hd : Pairwise (Function.onFun Disjoint V)) :
    {i | (V i).Nonempty}.Countable := by
  let T := {i | (V i).Nonempty}
  have hc : (V '' T).Countable := by
    refine ccc_pi_of_separable (Y := fun _ : J ↦ Bool) _ ?_ ?_
    · rintro _ ⟨i, hi, rfl⟩
      exact ⟨ho i, hi⟩
    · rintro _ ⟨i, -, rfl⟩ _ ⟨j, -, rfl⟩ hn
      exact hd (ne_of_apply_ne _ hn)
  refine countable_of_injective_of_countable_image ?_ hc
  intro i hi j _ he
  by_contra hn
  have h : Disjoint (V i) (V j) := hd hn
  rw [he, disjoint_self] at h
  exact (show (V i).Nonempty from hi).ne_empty (he.trans h)

/-- A dense subspace of a product of a small space with a Boolean
cube has no disjoint open family larger than the size bound. -/
theorem Full.cellularity {κ θ : Cardinal.{0}} {e : X → K × (J → Bool)}
    (h : Full e κ) (hk : ℵ₀ ≤ κ) (hi : IsInducing e)
    (ht : ℵ₀ ≤ θ) (hc : #K ≤ θ)
    (D : Set (Set X)) (ho : ∀ V ∈ D, IsOpen V ∧ V.Nonempty)
    (hd : D.PairwiseDisjoint id) : #D ≤ θ := by
  choose O hO he using fun i : D ↦ isOpen_induced_iff.mp
    (show IsOpen[induced e inferInstance] i.val by
      rw [← hi.eq_induced]
      exact (ho _ i.property).1)
  let V (k : K) (i : D) := (fun b ↦ (k, b)) ⁻¹' O i
  have count (k : K) : {i | (V k i).Nonempty}.Countable := by
    refine nonempty_sections _ (fun i ↦
      (hO i).preimage (continuous_const.prodMk continuous_id)) ?_
    intro i j hn
    refine disjoint_left.mpr fun b hb hb' ↦ ?_
    obtain ⟨x, hx, hx'⟩ := h.hit hk ((hO i).inter (hO j)) ⟨(k, b), hb, hb'⟩
    have hh : Disjoint i.val j.val := hd i.property j.property (fun he ↦ hn (Subtype.ext he))
    exact disjoint_left.mp hh (show x ∈ i.val by rw [← he]; exact hx)
      (show x ∈ j.val by rw [← he]; exact hx')
  have hs : (Set.univ : Set D) ⊆ ⋃ k, {i | (V k i).Nonempty} := by
    intro i _
    obtain ⟨x, hx⟩ := (ho _ i.property).2
    rw [← he] at hx
    exact mem_iUnion.mpr ⟨(e x).1, (e x).2, hx⟩
  exact (mk_univ (α := D)).ge.trans ((mk_le_mk_of_subset hs).trans
    (small_union ht hc (fun k ↦ (le_aleph0_iff_set_countable.mpr (count k)).trans ht)))

end

end TopologyByExample.StarUltrafilters
