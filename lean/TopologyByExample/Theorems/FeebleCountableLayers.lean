/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FeebleCompactness
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Cardinals.BasisMultiplicity
public import TopologyByExample.Theorems.LocalCountability

/-!
# Countable subfamilies of locally countable layers

An open cover formed from countably many locally countable families has a countable
subfamily with dense union. The same holds if the interiors cover the space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FeeblyCompactSpace

variable {X : Type*} [TopologicalSpace X]

/-- A countable union of locally countable families whose interiors cover a feebly compact
space has a countable subfamily with dense union. -/
theorem dense_subfamily (h : FeeblyCompactSpace X) (B : ℕ → Set (Set X))
    (hc : ∀ x : X, ∃ n, ∃ U ∈ B n, U ∈ 𝓝 x)
    (hl : ∀ (n : ℕ) (x : X), ∃ V ∈ 𝓝 x, {U ∈ B n | (U ∩ V).Nonempty}.Countable) :
    ∃ A ⊆ ⋃ n, B n, A.Countable ∧ Dense (⋃₀ A) := by
  classical
  by_contra hn
  let S := {A : Set (Set X) // A ⊆ ⋃ n, B n ∧ A.Countable}
  have step (n : ℕ) (A : S) : ∃ V : Set X, ∃ C : S,
      IsOpen V ∧ V.Nonempty ∧ V ⊆ (⋃₀ A.val)ᶜ ∧ A.val ⊆ C.val ∧
      ∀ k ≤ n, ∀ U ∈ B k, (U ∩ V).Nonempty → U ∈ C.val := by
    have hnd : ¬ Dense (⋃₀ A.val) := fun d ↦ hn ⟨_, A.property.1, A.property.2, d⟩
    obtain ⟨x, hx⟩ := not_forall.mp hnd
    choose W hw hcount using fun k ↦ hl k x
    have hi : (⋂ k ≤ n, W k) ∈ 𝓝 x :=
      (biInter_mem (finite_le_nat n)).mpr fun i _ ↦ hw i
    let V := (closure (⋃₀ A.val))ᶜ ∩ interior (⋂ k ≤ n, W k)
    let D := ⋃ k ≤ n, {U ∈ B k | (U ∩ W k).Nonempty}
    have hd : D.Countable := (finite_le_nat n).countable.biUnion fun k _ ↦ hcount k
    have hsub : D ⊆ ⋃ n, B n := by
      intro U hu
      obtain ⟨k, _, hk, -⟩ := mem_iUnion₂.mp hu
      exact mem_iUnion.mpr ⟨_, hk⟩
    refine ⟨V, ⟨A.val ∪ D, union_subset A.property.1 hsub, A.property.2.union hd⟩,
      isClosed_closure.isOpen_compl.inter isOpen_interior,
      ⟨x, hx, mem_interior_iff_mem_nhds.mpr hi⟩,
      fun _ hy hya ↦ hy.1 (subset_closure hya), subset_union_left, ?_⟩
    rintro k hk U hu ⟨y, hy, hyv⟩
    exact Or.inr (mem_iUnion₂.mpr ⟨k, hk, hu, y, hy,
      mem_iInter₂.mp (interior_subset hyv.2) k hk⟩)
  choose V C hstep using step
  let A : ℕ → S := Nat.rec ⟨∅, empty_subset _, countable_empty⟩ C
  have hi (n : ℕ) : (A n).val ⊆ (A (n + 1)).val := (hstep n (A n)).2.2.2.1
  have hm : Monotone fun n ↦ (A n).val := monotone_nat_of_le_succ hi
  obtain ⟨x, hx⟩ := h (fun n ↦ V n (A n)) (fun n ↦ (hstep n (A n)).1)
    (fun n ↦ (hstep n (A n)).2.1)
  obtain ⟨k, U, hu, hxU⟩ := hc x
  obtain ⟨i, hi, hmeet⟩ := frequently_atTop.mp (hx _ hxU) k
  have hsel : U ∈ (A (i + 1)).val := (hstep i (A i)).2.2.2.2 k hi U hu hmeet
  obtain ⟨j, hj, y, hy, hyv⟩ := frequently_atTop.mp (hx _ hxU) (i + 1)
  exact (hstep j (A j)).2.2.1 hyv (mem_sUnion.mpr ⟨_, hm hj hsel, hy⟩)

/-- A feebly compact space with a σ-locally countable base is weakly Lindelöf. -/
theorem weaklyLindelof_of_sigmaLocallyCountableBase (h : FeeblyCompactSpace X)
    (hb : HasSigmaLocallyCountableBase X) : WeaklyLindelofSpace X := by
  obtain ⟨B, hb, hl⟩ := hb
  constructor
  intro 𝒰 ho hc
  let D (n : ℕ) := {V ∈ B n | ∃ U ∈ 𝒰, V ⊆ U}
  have hd (x : X) : ∃ n, ∃ V ∈ D n, V ∈ 𝓝 x := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃₀ 𝒰)
    obtain ⟨V, hv, hxv, hsub⟩ := hb.mem_nhds_iff.mp ((ho U hu).mem_nhds hx)
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    exact ⟨n, V, ⟨hn, U, hu, hsub⟩, (hb.isOpen hv).mem_nhds hxv⟩
  have hloc (n : ℕ) (x : X) : ∃ W ∈ 𝓝 x, {V ∈ D n | (V ∩ W).Nonempty}.Countable := by
    obtain ⟨W, hw, hcount⟩ := hl n x
    refine ⟨W, hw, hcount.mono ?_⟩
    exact fun _ hv ↦ ⟨hv.1.1, hv.2⟩
  obtain ⟨A, ha, hcount, hdense⟩ := h.dense_subfamily D hd hloc
  have hsub (V : A) : ∃ U ∈ 𝒰, V.val ⊆ U := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp (ha V.property)
    exact hn.2
  choose U hu hs using hsub
  have : Countable A := hcount.to_subtype
  refine ⟨range U, range_subset_iff.mpr hu, countable_range _, hdense.mono ?_⟩
  intro x hx
  obtain ⟨V, hv, hxv⟩ := mem_sUnion.mp hx
  exact mem_sUnion.mpr ⟨_, mem_range_self _, hs ⟨V, hv⟩ hxv⟩

end TopologyByExample.FeeblyCompactSpace

namespace TopologyByExample

open BasisMultiplicity

/-- Restricting a σ-locally countable base to a Lindelöf neighbourhood makes that
neighbourhood second countable. -/
theorem HasSigmaLocallyCountableBase.locallySecondCountable_of_locallyLindelof
    {X : Type*} [TopologicalSpace X] [hl : LocallyLindelofSpace X]
    (hb : HasSigmaLocallyCountableBase X) : LocallySecondCountableSpace X := by
  refine hl.mono fun S hS ↦ ?_
  have := isLindelof_iff_lindelofSpace.mp hS
  have : WeaklyLindelofSpace S := WeaklyLindelofSpace.of_lindelof
  exact (sigmaLocallyCountable.mpr
    ((sigmaLocallyCountable.mp hb).of_isInducing IsInducing.subtypeVal)).secondCountable

end TopologyByExample
