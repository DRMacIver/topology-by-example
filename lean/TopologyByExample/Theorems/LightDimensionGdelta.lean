/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EscapingContacts
public import TopologyByExample.Theorems.LightDimension
import Mathlib.Topology.Sets.VietorisTopology
import Mathlib.Topology.Compactness.Lindelof

/-!
# Light maps to one-dimensional spaces with Gδ points

A compact metrizable space mapping with totally disconnected fibres to a
space of covering dimension at most one with Gδ points has dimension at
most one. The image need not be closed. Use a countable list of disjoint
refinements on compact totally disconnected subsets. Contacts at singletons
give an open cover of the target, and contacts of decreasing closed sets
show that a finite initial segment suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.MonotoneLight

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y]

/-- For a fixed cover there is one countable list of disjoint open refinements
on compact totally disconnected subsets. -/
private theorem countable_splittings {m : ℕ} (U : Fin m → Set Y)
    (ho : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = univ) :
    ∃ O : ℕ → Fin m → Set Y, (∀ n i, IsOpen (O n i)) ∧ (∀ n i, O n i ⊆ U i) ∧
      (∀ n, Pairwise (Disjoint on O n)) ∧
      ∀ K : Set Y, IsClosed K → IsTotallyDisconnected K → ∃ n, K ⊆ ⋃ i, O n i := by
  let S := {K : Compacts Y | IsTotallyDisconnected (K : Set Y)}
  have : Nonempty S := ⟨⟨⟨∅, isCompact_empty⟩, isTotallyDisconnected_empty⟩⟩
  choose O hOo hOU hOd hOc using fun K : S ↦
    split_fibre K.val.isCompact.isClosed K.property U ho hc
  let V (K : S) := {F : Compacts Y | (F : Set Y) ⊆ ⋃ i, O K i}
  have hVo (K) : IsOpen (V K) := Compacts.isOpen_subsets_of_isOpen (isOpen_iUnion (hOo K))
  have hVc : S ⊆ ⋃ K, V K := fun K h ↦ mem_iUnion.mpr ⟨⟨K, h⟩, hOc ⟨K, h⟩⟩
  obtain ⟨e, he⟩ := (HereditarilyLindelofSpace.isLindelof S).indexed_countable_subcover V hVo hVc
  refine ⟨fun n ↦ O (e n), fun n ↦ hOo _, fun n ↦ hOU _, fun n ↦ hOd _, ?_⟩
  intro K hK hd
  exact mem_iUnion.mp (he (show (⟨K, hK.isCompact⟩ : Compacts Y) ∈ S from hd))

variable [T1Space X] [DimAtMostOneSpace X] {f : C(Y, X)}

/-- A list of open sets cofinal on compact totally disconnected subsets
gives a finite cover of the target by their upper inverse images. -/
private theorem finite_contact_cover (hf : ∀ x, IsTotallyDisconnected (f ⁻¹' {x}))
    (hg : ∀ x : X, IsGδ ({x} : Set X)) (W : ℕ → Set Y) (ho : ∀ n, IsOpen (W n))
    (hc : ∀ K : Set Y, IsClosed K → IsTotallyDisconnected K → ∃ n, K ⊆ W n) :
    ∃ k : ℕ, (⋃ j : Fin k, (closure (f '' (W j)ᶜ))ᶜ) = univ := by
  let V (n : ℕ) := (closure (f '' (W n)ᶜ))ᶜ
  let B (k : ℕ) := (⋃ j : Fin k, V j)ᶜ
  have hvo (n : ℕ) : IsOpen (V n) := isClosed_closure.isOpen_compl
  have hb (k) : IsClosed (B k) := (isOpen_iUnion fun j : Fin k ↦ hvo j).isClosed_compl
  have mem (n k : ℕ) (hn : n < k) {x : X} (hx : x ∈ V n) : x ∉ B k :=
    fun h ↦ h (mem_iUnion.mpr ⟨⟨n, hn⟩, hx⟩)
  have hm : Antitone B := by
    intro n k hnk
    refine compl_subset_compl.mpr (iUnion_subset fun j ↦ ?_)
    exact subset_iUnion (fun i : Fin k ↦ V i.val) ⟨j, j.isLt.trans_le hnk⟩
  have he (x : X) : ∃ n, x ∉ B n := by
    obtain ⟨i, hi⟩ := hc _ (isClosed_contact _ _)
      (totallyDisconnected_contact_singleton hf (hg x))
    exact ⟨i + 1, mem i _ (Nat.lt_succ_self i) (contact_subset (ho i) hi rfl)⟩
  have hd := totallyDisconnected_iInter_contact hm he hf hb
  obtain ⟨i, hi⟩ := hc _ (isClosed_iInter fun _ ↦ isClosed_contact _ _) hd
  have hdir : Antitone fun n ↦ contact f (B n) := (contact_mono f).comp_antitone hm
  obtain ⟨j, hj⟩ := (ho i).isClosed_compl.isCompact.elim_directed_family_closed
    (fun n ↦ contact f (B n)) (fun n ↦ isClosed_contact _ _)
    (disjoint_left.mpr fun _ h h' ↦ h (hi h')) hdir.directed_ge
  let k := max j (i + 1)
  have hk : contact f (B k) ⊆ W i := by
    intro y hy
    by_contra hn
    exact disjoint_left.mp hj hn (hdir (le_max_left _ _) hy)
  refine ⟨k, eq_univ_of_forall fun x ↦ ?_⟩
  by_contra h
  exact mem i k (lt_of_lt_of_le (Nat.lt_succ_self i) (le_max_right _ _))
    (contact_subset (ho i) hk h) h

/-- A light map from a compact metrizable space into a space of covering
dimension at most one with Gδ points bounds the dimension of the domain.
No separation of distinct points by disjoint neighbourhoods is required. -/
theorem dimAtMostOne_of_light_gdelta (f : C(Y, X))
    (hf : ∀ x, IsTotallyDisconnected (f ⁻¹' {x})) (hg : ∀ x : X, IsGδ ({x} : Set X)) :
    DimAtMostOneSpace Y := by
  refine ⟨fun m U ho hc ↦ ?_⟩
  obtain ⟨O, hOo, hOU, hOd, hOc⟩ := countable_splittings U ho hc
  obtain ⟨k, hk⟩ := finite_contact_cover hf hg (fun n ↦ ⋃ i, O n i)
    (fun n ↦ isOpen_iUnion (hOo n)) hOc
  refine shrink_of_split f DimAtMostOneSpace.out U _ (fun _ ↦ isClosed_closure.isOpen_compl)
    hk (fun j : Fin k ↦ O j) (fun j ↦ hOo _) (fun j ↦ hOU _) (fun j ↦ hOd _) ?_
  intro j y hy
  by_contra hn
  exact hy (subset_closure ⟨y, hn, rfl⟩)

end TopologyByExample.MonotoneLight
