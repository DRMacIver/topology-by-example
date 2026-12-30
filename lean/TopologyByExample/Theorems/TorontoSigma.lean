/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle004
public import TopologyByExample.Theorems.LeafBundle026
public import TopologyByExample.Theorems.TorontoTypes
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.SeparationMore

/-!
# Sigma-connected Toronto spaces with closed Gδ sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TorontoSpace

noncomputable section

open Cardinal

variable {X : Type*} [TopologicalSpace X]

/-- A σ-connected Toronto space whose closed sets are Gδ is indiscrete.
The cardinal argument works even at singular cardinalities of countable cofinality. -/
theorem indiscrete_of_sigma [ht : TorontoSpace X] [hg : GDeltaSpace X]
    [hp : RadialMore.SigmaConnected X] : IndiscreteTopology X := by
  classical
  by_contra hnd
  have hr : R0Space X := GDeltaSpace.r0
  have : PreconnectedSpace X := RadialMore.connected
  have hunc : Uncountable X := by
    by_contra! h
    exact not_sigma_of_countable hnd hp
  have h0 : T0Space X := by_contra fun h ↦
    hnd (TorontoSpace.indiscrete_of_not_t0 h (not_finite_iff_infinite.mpr inferInstance))
  have h1 : T1Space X := t1Space_iff_t0Space_and_r0Space.mpr ⟨h0, hr⟩
  have hi : ¬ HasIsolatedPoint X := by
    rintro ⟨x, h⟩
    have hc : IsClopen ({x} : Set X) := ⟨isClosed_singleton, h⟩
    obtain ⟨y, hy⟩ := exists_ne x
    exact hy (show y ∈ ({x} : Set X) by rw [hc.eq_univ (singleton_nonempty _)]; trivial)
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  let C := {H : Set X // IsClosed H ∧ x ∈ H ∧ H ≠ Set.univ}
  have full (H : C) : #(H.valᶜ : Set X) = #X :=
    mk_compl_of_infinite H.val (TorontoBeta.small_closed hi H.property.1 H.property.2.2)
  have cover (H : C) : ∃ F : ℕ → Set X, (∀ i, IsClosed (F i)) ∧ ⋃ i, F i = H.valᶜ := by
    obtain ⟨U, ho, hu⟩ := (hg.out H.property.1).eq_iInter_nat
    exact ⟨fun n ↦ (U n)ᶜ, fun n ↦ (ho n).isClosed_compl, by rw [hu, compl_iInter]⟩
  have hxp : ({x} : Set X) ≠ Set.univ := by
    obtain ⟨y, hy⟩ := exists_ne x
    intro he
    exact hy (show y ∈ ({x} : Set X) from he.symm ▸ mem_univ y)
  let H₀ : C := ⟨{x}, isClosed_singleton, rfl, hxp⟩
  obtain ⟨F, hf, he⟩ := cover H₀
  have small (n : ℕ) : #(F n) < #X := by
    refine TorontoBeta.small_closed hi (hf _) ?_
    intro h
    exact (show x ∈ H₀.valᶜ from he ▸ (show x ∈ ⋃ i, F i from
      mem_iUnion.mpr ⟨n, h.symm ▸ mem_univ x⟩)) H₀.property.2.1
  have step (n : ℕ) (H : C) :
      ∃ D : Set X, IsClosed D ∧ D ⊆ H.valᶜ ∧ #(F n) < #D := by
    obtain ⟨G, hc, he⟩ := cover H
    let b := max ℵ₀ #(F n)
    have hb : ℵ₀ ≤ b := le_max_left _ _
    have hx : b < #X := max_lt aleph0_lt_mk (small n)
    by_contra! h
    have le (i : ℕ) : #(G i) ≤ b := by
      have hs : G i ⊆ H.valᶜ := he ▸ (subset_iUnion G i)
      exact (h _ (hc i) hs).trans (le_max_right _ _)
    exact hx.not_ge (calc
      #X = #(⋃ i, G i) := by rw [he, full]
      _ ≤ Cardinal.sum fun i ↦ #(G i) := by
        simpa only [lift_uzero] using mk_iUnion_le_sum_mk_lift (f := G)
      _ ≤ Cardinal.sum fun _ : ℕ ↦ b := Cardinal.sum_le_sum _ _ le
      _ = b := by
        rw [sum_const, mk_nat, lift_aleph0, lift_uzero, Cardinal.mul_eq_right hb hb aleph0_ne_zero])
  choose D hc hs hd using step
  have proper (n : ℕ) (H : C) : H.val ∪ D n H ≠ Set.univ := by
    have hne : (D n H)ᶜ.Nonempty := ⟨x, fun h ↦ hs n H h H.property.2.1⟩
    have hd' := TorontoBeta.small_closed hi (hc n H) hne.ssubset_univ.ne
    intro he'
    have hs' : H.valᶜ ⊆ D n H := fun y hy ↦
      (show y ∈ H.val ∪ D n H from he'.symm ▸ mem_univ y).resolve_left hy
    exact hd'.not_ge ((full H).ge.trans (mk_le_mk_of_subset hs'))
  let seq : ℕ → C := Nat.rec (motive := fun _ ↦ C) H₀
    (fun n H ↦ ⟨H.val ∪ D n H, H.property.1.union (hc n H), Or.inl H.property.2.1, proper n H⟩)
  let G (n : ℕ) := D n (seq n)
  have mon : Monotone (fun n ↦ (seq n).val) :=
    monotone_nat_of_le_succ fun n ↦ (show (seq n).val ⊆ (seq n).val ∪ G n from subset_union_left)
  have dis {n m : ℕ} (h : n < m) : Disjoint (G n) (G m) := by
    have sub : G n ⊆ (seq m).val :=
      (show G n ⊆ (seq (n + 1)).val from subset_union_right).trans (mon h)
    exact disjoint_left.mpr fun x hx hy ↦ hs _ _ hy (sub hx)
  have pw : Pairwise (Function.onFun Disjoint G) :=
    fun _ _ h ↦ h.lt_or_gt.elim dis (fun h ↦ (dis h).symm)
  let A := ⋃ n, G n
  have hA : #X ≤ #A := calc
    #X = #(⋃ i, F i) := by rw [he, full]
    _ ≤ Cardinal.sum fun i ↦ #(F i) := by
      simpa only [lift_uzero] using mk_iUnion_le_sum_mk_lift (f := F)
    _ ≤ Cardinal.sum fun i ↦ #(G i) := Cardinal.sum_le_sum _ _ fun i ↦ (hd i _).le
    _ = #A := by simpa only [A, lift_uzero] using (mk_iUnion_eq_sum_mk_lift pw).symm
  obtain ⟨e⟩ := ht.out A (Cardinal.eq.mp (le_antisymm hA (mk_set_le _)))
  let g := Subtype.val ∘ e
  have hg' : Continuous g := continuous_subtypeVal.comp e.continuous
  refine RadialMore.partition (fun n ↦ g ⁻¹' G n) (fun n ↦ (hc _ _).preimage hg')
    (fun _ _ h ↦ (pw h).preimage _)
    (fun x ↦ show ∃ n, (e x).val ∈ G n from mem_iUnion.mp (e x).property) ?_ hp
  intro n
  obtain ⟨⟨z, hz⟩⟩ := mk_ne_zero_iff.mp (ne_of_gt (lt_of_le_of_lt bot_le (hd n (seq n))))
  obtain ⟨y, hy⟩ := e.surjective (⟨z, mem_iUnion.mpr ⟨n, hz⟩⟩ : A)
  exact ⟨y, show (e y).val ∈ G n from by rw [hy]; exact hz⟩

end

end TopologyByExample.TorontoSpace
