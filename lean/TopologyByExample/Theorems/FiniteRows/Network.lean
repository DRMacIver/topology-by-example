/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteRows.Compact
public import TopologyByExample.Theorems.Networks
public import Mathlib.Analysis.Real.Cardinality
import all TopologyByExample.Cardinals.Basic

/-!
# Countable networks for finite row complements

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRows

open Cardinal

universe u

variable {X : Type u} {I : Type} [TopologicalSpace X] {p : X → I}

namespace Rows

/-- Code the labels by reals and number each row separately. The ordinary
countable real basis, intersected with the levels of this numbering,
then gives a network. -/
theorem network (h : Rows p) (hs : #(range p) ≤ 𝔠)
    (hr : ∀ i, (p ⁻¹' {i}).Countable) : CountableNetwork X := by
  obtain ⟨e⟩ := hs.trans mk_real.ge
  let q := fun x ↦ e (rangeFactorization p x)
  choose b hb using (fun i ↦ (hr i).to_subtype.exists_injective_nat)
  let c := fun x ↦ b (p x) ⟨x, rfl⟩
  let N := fun V : Set ℝ × ℕ ↦ q ⁻¹' V.1 ∩ c ⁻¹' {V.2}
  have hn := ((countable_countableBasis ℝ).prod (countable_univ (α := ℕ))).image N
  refine ⟨_, hn, fun x U ho hx ↦ ?_⟩
  have hf : (q '' Uᶜ).Finite := by
    have hfin : (rangeFactorization p '' Uᶜ).Finite := by
      apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
      rw [image_image]
      exact (h U).mp ho ⟨x, hx⟩
    rw [show q = e ∘ rangeFactorization p from rfl, image_comp]
    exact hfin.image _
  obtain ⟨V, hv, hvx, hsub⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open
    (show q x ∈ (q '' Uᶜ \ {q x})ᶜ from fun he ↦ he.2 rfl) hf.sdiff.isClosed.isOpen_compl
  refine ⟨_, mem_image_of_mem N (show (V, c x) ∈ countableBasis ℝ ×ˢ (univ : Set ℕ)
    from ⟨hv, trivial⟩),
    ⟨hvx, rfl⟩, fun y hy ↦ by_contra fun hu ↦ ?_⟩
  have hq : q y = q x := by_contra fun he ↦ hsub hy.1 ⟨mem_image_of_mem q hu, he⟩
  have hp : p y = p x := congrArg Subtype.val (e.injective hq)
  have hcy : c y = b (p x) ⟨y, hp⟩ := by
    generalize p x = i at hp ⊢
    subst i
    rfl
  have he : y = x := congrArg Subtype.val (hb (p x) (hcy.symm.trans (show c y = c x from hy.2)))
  exact hu (he.symm ▸ hx)

/-- A countable network is possible exactly when the rows are countable
and there are at most continuum many of them. -/
theorem network_iff (h : Rows p) :
    CountableNetwork X ↔ #(range p) ≤ 𝔠 ∧ ∀ i, (p ⁻¹' {i}).Countable := by
  refine ⟨fun hn ↦ ⟨?_, fun i ↦ ?_⟩, fun hs ↦ h.network hs.1 hs.2⟩
  · have := h.t1
    obtain ⟨N, hc, hb⟩ := hn.out
    obtain ⟨c, hci⟩ := hc.to_subtype.exists_injective_nat
    choose a ha using (fun i : range p ↦ i.property : ∀ i : range p, ∃ x, p x = i.val)
    let D := fun i : range p ↦ {n : ℕ | ∃ B : N, c B = n ∧ a i ∈ B.val}
    have hd : Injective D := by
      intro i j he
      by_contra hn
      have hne : a i ≠ a j := fun he ↦
        hn (Subtype.ext ((ha _).symm.trans ((congrArg p he).trans (ha _))))
      obtain ⟨B, hB, hi, hs⟩ := hb (a i) _ (isClosed_singleton (x := a j)).isOpen_compl hne
      have hm : c ⟨B, hB⟩ ∈ D i := ⟨_, rfl, hi⟩
      rw [he] at hm
      obtain ⟨V, hv, hj⟩ := hm
      obtain rfl : V = ⟨B, hB⟩ := hci hv
      exact hs hj rfl
    exact (mk_le_of_injective hd).trans_eq (by rw [mk_set, mk_nat, two_power_aleph0])
  · have hd := h.discrete_on ((finite_singleton i).subset (image_preimage_subset p _))
    rw [isDiscrete_iff_discreteTopology] at hd
    exact countable_coe_iff.mp
      (separableSpace_iff_countable.mp (CountableNetwork.hereditarilySeparable.out _))

end Rows

end TopologyByExample.FiniteRows
