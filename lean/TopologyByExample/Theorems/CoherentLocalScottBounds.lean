/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.CoherentLocalScottGrid
import all TopologyByExample.Theorems.SparseTwin047

/-!
# Lower bounds in Scott spaces

The sequence argument of He and Zhang (arXiv:2610.17759, Lemma 4.1) applies to
sets way below an open set. It yields finite lower covers. For decreasing sequences
in a coherent dcpo we also use their greatest lower bound argument (Theorem 3.2,
Claim 1).

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CoherentScott

variable {X : Type*} [TopologicalSpace X] {A V U : Set X}

/-- In a Scott space a sequence in a set way below an open set has a lower bound
in that open set for arbitrarily late terms of the sequence. -/
theorem exists_lower_bound [ScottTopologySpace X] (ho : IsOpen U) (hw : WayBelowOpen V U)
    (a : ℕ → X) (ha : ∀ n, a n ∈ V) :
    ∃ d ∈ U, ∀ n : ℕ, ∃ j ≥ n, SpecLE d (a j) := by
  by_contra! h
  have hcov : U ⊆ ⋃₀ (CountableScott.avoid U a '' univ) := by
    intro d hd
    obtain ⟨k, hk⟩ := h d hd
    exact mem_sUnion.mpr ⟨_, ⟨k, trivial, rfl⟩, hd, hk⟩
  obtain ⟨T, hT, hf, hv⟩ := hw.2 _ (by
    rintro _ ⟨k, _, rfl⟩
    exact CountableScott.isOpen_avoid ho a h k) hcov
  obtain ⟨I, _, hI, rfl⟩ := hf.exists_subset_finite_image_eq hT
  obtain ⟨n, hn⟩ := hI.bddAbove
  obtain ⟨_, ⟨k, hk, rfl⟩, hm⟩ := mem_sUnion.mp (hv (ha n))
  exact hm.2 n (hn hk) (specLE_refl _)

/-- Within a lower set, every subset of a set way below an open set admits
finitely many representatives for sharing lower bounds in the open set. -/
theorem finiteLowerCovers [ScottTopologySpace X] (ha : ∀ x ∈ A, ∀ y, SpecLE y x → y ∈ A)
    (ho : IsOpen U) (hw : WayBelowOpen V U) :
    FiniteLowerCovers SpecLE (A ∩ V) (A ∩ U) := by
  intro T ht
  by_contra! h
  let S := {F : Set X // F.Finite ∧ F ⊆ T}
  choose a ham hbad using fun F : S ↦ h F.val F.property.1 F.property.2
  let F : ℕ → S := Nat.rec ⟨∅, finite_empty, empty_subset _⟩ fun _ s ↦
    ⟨insert (a s) s.val, s.property.1.insert _, insert_subset (ham s) s.property.2⟩
  have hm : Monotone (fun n ↦ (F n).val) :=
    monotone_nat_of_le_succ fun _ ↦ subset_insert _ _
  obtain ⟨d, hd, hl⟩ := exists_lower_bound ho hw (fun n ↦ a (F n))
    (fun n ↦ (ht (ham _)).2)
  obtain ⟨i, _, hi⟩ := hl 0
  obtain ⟨j, hj, hj'⟩ := hl (i + 1)
  have hdA : d ∈ A := ha _ (ht (ham (F i))).1 _ hi
  exact hbad (F j) _ (hm hj (mem_insert _ _)) d ⟨hdA, hd⟩ hj' hi

/-- Every decreasing sequence bounded below in the specialization order has an infimum. -/
@[expose] def HasDescendingInfs (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ a : ℕ → X, (∀ n, SpecLE (a (n + 1)) (a n)) → (∃ x, ∀ n, SpecLE x (a n)) →
    ∃ d, (∀ n, SpecLE d (a n)) ∧ ∀ x, (∀ n, SpecLE x (a n)) → SpecLE x d

/-- Compact intersections of pairs of principal upper sets suffice for infima of
bounded decreasing sequences in a dcpo. -/
theorem hasDescendingInfs_of_compact_cones [DSpace X]
    (h : ∀ x y : X, IsCompact (saturation {x} ∩ saturation {y})) :
    HasDescendingInfs X := by
  intro a hdec hne
  let L := {x | ∀ n, SpecLE x (a n)}
  have hle (i j : ℕ) (hij : i ≤ j) : SpecLE (a j) (a i) := by
    induction hij with
    | refl => exact specLE_refl _
    | step _ ih => exact (hdec _).trans ih
  have hd : DirectedOn SpecLE L := by
    intro x hx y hy
    have hk := h x y
    rw [saturation_singleton_eq, saturation_singleton_eq] at hk
    obtain ⟨z, ⟨hxz, hyz⟩, hz⟩ := hk.inter_iInter_nonempty
      (fun i ↦ closure ({a i} : Set X)) (fun _ ↦ isClosed_closure) (by
        intro s
        obtain ⟨n, hn⟩ := s.finite_toSet.bddAbove
        exact ⟨a n, ⟨hx n, hy n⟩, mem_iInter₂.mpr fun i hi ↦ hle i n (hn hi)⟩)
    exact ⟨z, fun i ↦ mem_iInter.mp hz i, hxz, hyz⟩
  obtain ⟨d, hu, _⟩ := DSpace.exists_lub_and_mem_closure L hne hd
  exact ⟨d, fun n ↦ hu.2 (a n) (fun _ hx ↦ hx n), hu.1⟩

/-- In particular, a coherent dcpo has infima of bounded decreasing sequences. -/
theorem hasDescendingInfs [DSpace X] [CoherentSpace X] : HasDescendingInfs X :=
  hasDescendingInfs_of_compact_cones fun x y ↦ CoherentSpace.isCompact_inter _ _
    (isCompact_saturation_singleton x) (isSaturated_saturation _)
    (isCompact_saturation_singleton y) (isSaturated_saturation _)

end TopologyByExample.CoherentScott
