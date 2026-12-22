/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Disconnectedness
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Compactness.Lindelof
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Isolated points in extremally disconnected Lindelöf spaces

If the isolated points are uncountable, their condensation points have
no relatively isolated point. This rules out scatteredness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.ScatteredED

variable {X : Type*} [TopologicalSpace X] [LindelofSpace X]

private def cond (A : Set X) : Set X := {x | ∀ U ∈ 𝓝 x, ¬ (U ∩ A).Countable}

private theorem exists_cond {A : Set X} (h : ¬ A.Countable) : (cond A).Nonempty := by
  classical
  by_contra hn
  have local_cover (x : X) : ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ (V ∩ A).Countable := by
    have hx : ¬ ∀ U ∈ 𝓝 x, ¬ (U ∩ A).Countable := fun hx ↦ hn ⟨x, hx⟩
    push Not at hx
    obtain ⟨U, hu, hc⟩ := hx
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    exact ⟨V, ho, hx, hc.mono (inter_subset_inter_left A hv)⟩
  choose V ho hv hc using local_cover
  obtain ⟨s, hs, hcov⟩ := isLindelof_univ.elim_countable_subcover V ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hv x⟩)
  apply h
  refine (hs.biUnion fun x _ ↦ hc x).mono ?_
  intro y hy
  obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.mp (hcov (mem_univ y))
  exact mem_iUnion₂.mpr ⟨x, hx, hyx, hy⟩

omit [TopologicalSpace X] [LindelofSpace X] in
private lemma split {A : Set X} (h : ¬ A.Countable) :
    ∃ B ⊆ A, ∃ C ⊆ A, ¬ B.Countable ∧ ¬ C.Countable ∧ Disjoint B C := by
  classical
  have : Infinite A := Set.infinite_coe_iff.mpr (fun hf ↦ h hf.countable)
  obtain ⟨e⟩ := Cardinal.eq.mp (show #(A ⊕ A) = #A by
    rw [mk_sum, lift_id, Cardinal.add_eq_self (aleph0_le_mk _)])
  let f (z : A ⊕ A) : X := (e z).val
  have hi : Function.Injective f := Subtype.val_injective.comp e.injective
  have hu (g : A → A ⊕ A) (hg : Function.Injective g) : ¬ (range (f ∘ g)).Countable := by
    intro hc
    have hh := hc.preimage (hi.comp hg)
    rw [preimage_range, countable_univ_iff, countable_coe_iff] at hh
    exact h hh
  refine ⟨range (f ∘ Sum.inl), range_subset_iff.mpr (fun i ↦ (e (.inl i)).property),
    range (f ∘ Sum.inr), range_subset_iff.mpr (fun i ↦ (e (.inr i)).property),
    hu _ Sum.inl_injective, hu _ Sum.inr_injective, Set.disjoint_left.mpr ?_⟩
  rintro _ ⟨a, rfl⟩ ⟨b, he⟩
  cases hi he

/-- A regular extremally disconnected scattered Lindelöf space is separable. -/
theorem separable [RegularSpace X] [ExtremallyDisconnected X] [ScatteredSpace X] :
    SeparableSpace X := by
  let I := {x : X | IsOpen ({x} : Set X)}
  have hd : Dense I := by
    rw [dense_iff_inter_open]
    intro U hu hne
    obtain ⟨x, hx, V, hv, he⟩ := ScatteredSpace.exists_isolated hne
    have hm : {x} ∈ 𝓝 x := mem_of_superset (inter_mem hv (hu.mem_nhds hx)) he
    exact ⟨x, hx, isOpen_iff_mem_nhds.mpr (by rintro _ rfl; exact hm)⟩
  refine ⟨I, ?_, hd⟩
  by_contra hn
  obtain ⟨x, hx, V, hv, he⟩ := ScatteredSpace.exists_isolated (exists_cond hn)
  obtain ⟨K, hk, hkc, hkv⟩ := exists_mem_nhds_isClosed_subset hv
  have aux (B : Set X) (hb : B ⊆ K ∩ I) (hu : ¬ B.Countable) :
      IsOpen B ∧ x ∈ closure B := by
    have ho : IsOpen B := isOpen_iff_mem_nhds.mpr fun b h ↦
      mem_of_superset ((show IsOpen ({b} : Set X) from (hb h).2).mem_nhds rfl)
        (singleton_subset_iff.mpr h)
    obtain ⟨y, hy⟩ := exists_cond hu
    have hyc : y ∈ closure B := mem_closure_iff_nhds.mpr fun W hw ↦
      Set.ne_empty_iff_nonempty.mp fun h ↦ hy W hw (h ▸ countable_empty)
    have hyk := closure_minimal (hb.trans inter_subset_left) hkc hyc
    have hyi : y ∈ cond I := fun W hw hc ↦ hy W hw
      (Set.Countable.mono (show W ∩ B ⊆ W ∩ I from fun _ h ↦ ⟨h.1, (hb h.2).2⟩) hc)
    have heq : y = x := he ⟨hkv hyk, hyi⟩
    exact ⟨ho, heq ▸ hyc⟩
  obtain ⟨B, hb, C, hc, hu, hv', hdis⟩ := split (hx K hk)
  obtain ⟨ho, hxB⟩ := aux B hb hu
  obtain ⟨ho', hxC⟩ := aux C hc hv'
  exact Set.disjoint_left.mp
    (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hdis ho ho') hxB hxC

end TopologyByExample.ScatteredED
