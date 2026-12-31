/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecMartin.Filter
public import TopologyByExample.Theorems.NodecMartin.Collapse

/-!
# Hausdorff spaces of size aleph one cannot have both smallness properties

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecMartin

open Cardinal SetTheory

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- A separating family indexed by the first uncountable ordinal. -/
theorem separating (h : #X = ℵ₁) :
    ∃ U : OmegaOne → Set X, (∀ i, IsOpen (U i)) ∧
      ∀ x y : X, x ≠ y → ∃ i, x ∈ U i ∧ y ∉ closure (U i) := by
  have he : #OmegaOne = #(X × X) := by
    rw [mk_prod, lift_id, h, cardinal, Cardinal.mul_eq_self aleph0_lt_aleph_one.le]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  have sep (p : X × X) :
      ∃ V : Set X, IsOpen V ∧ p.1 ∈ V ∧ (p.1 ≠ p.2 → p.2 ∉ closure V) := by
    by_cases h : p.1 = p.2
    · exact ⟨univ, isOpen_univ, mem_univ _, fun hn ↦ (hn h).elim⟩
    obtain ⟨V, W, hv, hw, hx, hy, hd⟩ := t2_separation h
    refine ⟨V, hv, hx, fun _ hc ↦ ?_⟩
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hc W hw hy
    exact disjoint_left.mp hd hz' hz
  choose V hv hx hy using sep
  refine ⟨fun i ↦ V (e i), fun _ ↦ hv _, fun x y hn ↦ ⟨e.symm (x, y), ?_⟩⟩
  simp only [e.apply_symm_apply]
  exact ⟨hx (x, y), hy (x, y) hn⟩

/-- A Hausdorff space of size aleph one with countable nowhere dense
sets fails the countable chain condition under MA at aleph one. -/
theorem small (hm : MartinsAxiomKappa ℵ₁) (h : #X = ℵ₁)
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable)
    (ht : ∀ D : Set X, IsNowhereDense D → D.Countable) : False := by
  have : Uncountable X := aleph0_lt_mk_iff.mp (h.symm ▸ aleph0_lt_aleph_one)
  obtain ⟨R, hr, he, hs⟩ := uniform hc ht
  obtain ⟨U, hu, hsep⟩ := separating h
  obtain ⟨W, hw, ho, hi, hd⟩ := coherent hm hc ht hr he hs U hu
  obtain ⟨i, hdec⟩ := collapse hc hu ho hi hd
  apply hs (W i) (hw i) (ho i) ((hi i i).mono inter_subset_left)
  apply Set.Subsingleton.countable
  intro x hx y hy
  by_contra hn
  obtain ⟨j, hx', hy'⟩ := hsep x y hn
  rcases hdec j with h | h
  · exact hy' (h hy)
  exact disjoint_left.mp h hx hx'

end TopologyByExample.NodecMartin
