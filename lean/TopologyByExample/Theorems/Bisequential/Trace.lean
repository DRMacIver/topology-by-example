/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Bisequential.Capacity
public import TopologyByExample.Theorems.Bisequential.Open
import Mathlib.Order.Filter.Finite

/-!
# Bisequentiality of the ideal of compactly bounded traces

Given an ultrafilter carried by a countable set and avoiding compact
sets, we find a decreasing sequence in the ultrafilter eventually
missing every compact set. This part uses neither compact coherence
nor fan tightness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Bisequential

universe u

open Set Filter Order
open SetTheory

open CoverGames Topology

variable {X : Type u} [TopologicalSpace X]

private theorem misses (hp : PFAFor.{u}) (h : Wins .compact .fin .sequence X)
    (q : Ultrafilter X) (hq : (q : Filter X) ≤ cocompact X)
    (B : Set X) (hb : B.Countable) (hB : B ∈ q) :
    ∃ F : Set (Set X), F.Countable ∧ F ⊆ {A | A ∈ q} ∧
      ∀ K : Set X, IsCompact K → ∃ A ∈ F, ¬(K ∩ (A ∩ B)).Nonempty := by
  by_contra! H
  have hn (A) (ha : A ∈ q) : ¬∃ K : Set X, IsCompact K ∧ A ∩ B ⊆ K := by
    rintro ⟨K, hk, hsub⟩
    obtain ⟨x, hx, hm⟩ := Filter.nonempty_of_mem
      (inter_mem (inter_mem ha hB) (hq hk.compl_mem_cocompact) :
        A ∩ B ∩ Kᶜ ∈ (q : Filter X))
    exact hm (hsub hx)
  exact impossible hp h.countable q (fun _ ↦ B) H
    (open_tests h q (fun _ ↦ B) hn) (fun _ ↦ hb)

/-- Pass from a countable family of tests to a decreasing sequence of tests. -/
theorem trace_of_family (q : Ultrafilter X) (B : Set X) (hB : B ∈ q)
    (F : Set (Set X)) (hf : F.Countable) (hqF : F ⊆ {A | A ∈ q})
    (hm : ∀ K : Set X, IsCompact K → ∃ A ∈ F, ¬(K ∩ (A ∩ B)).Nonempty) :
    ∃ S : ℕ → Set X, (∀ n, S n ∈ q) ∧ (∀ n, S n ⊆ B) ∧ Antitone S ∧
      ∀ K : Set X, IsCompact K → ∃ n, Disjoint (S n) K := by
  obtain ⟨A, ha, -⟩ := hm _ isCompact_empty
  obtain ⟨a, he⟩ := hf.exists_eq_range ⟨A, ha⟩
  let S (n : ℕ) := (⋂₀ (a '' Iic n)) ∩ B
  refine ⟨S, fun n ↦ inter_mem ?_ hB, fun _ ↦ inter_subset_right, ?_, ?_⟩
  · apply (Filter.sInter_mem ((finite_Iic n).image a)).mpr
    intro U hu
    exact hqF (he.symm ▸ (image_subset_range _ _ hu))
  · intro n m hnm
    exact inter_subset_inter_left _ (sInter_subset_sInter (image_mono (Iic_subset_Iic.mpr hnm)))
  · intro K hk
    obtain ⟨U, hu, hmiss⟩ := hm K hk
    rw [he] at hu
    obtain ⟨n, rfl⟩ := hu
    exact ⟨n, disjoint_left.mpr fun x hx hK ↦
      hmiss ⟨x, hK, mem_sInter.mp hx.1 _ (mem_image_of_mem a (self_mem_Iic)), hx.2⟩⟩

/-- A compactly escaping ultrafilter with countable support admits a
decreasing sequence of members eventually missing each compact set. -/
theorem trace (hp : PFAFor.{u}) (h : Wins .compact .fin .sequence X)
    (q : Ultrafilter X) (hq : (q : Filter X) ≤ cocompact X)
    (B : Set X) (hb : B.Countable) (hB : B ∈ q) :
    ∃ S : ℕ → Set X, (∀ n, S n ∈ q) ∧ (∀ n, S n ⊆ B) ∧ Antitone S ∧
      ∀ K : Set X, IsCompact K → ∃ n, Disjoint (S n) K := by
  obtain ⟨F, hf, hqF, hm⟩ := misses hp h q hq B hb hB
  exact trace_of_family q B hB F hf hqF hm

/-- Finite selections along such a sequence form a compact-finite set. -/
theorem finite_inter {S : ℕ → Set X} (hs : Antitone S)
    (hm : ∀ K : Set X, IsCompact K → ∃ n, Disjoint (S n) K)
    (T : ℕ → Set X) (ht : ∀ n, T n ⊆ S n) (hf : ∀ n, (T n).Finite) :
    ∀ K : Set X, IsCompact K → ((⋃ n, T n) ∩ K).Finite := by
  intro K hk
  obtain ⟨n, hn⟩ := hm K hk
  refine ((finite_Iio n).biUnion fun k _ ↦ hf k).subset ?_
  rintro x ⟨hx, hK⟩
  obtain ⟨k, hx⟩ := mem_iUnion.mp hx
  refine mem_iUnion₂.mpr ⟨k, ?_, hx⟩
  exact lt_of_not_ge fun he ↦ disjoint_left.mp hn (hs he (ht _ hx)) hK

end TopologyByExample.Bisequential
