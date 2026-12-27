/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlsterCovers
import Mathlib.Topology.Compactness.Compact

/-!
# Countably many Gδ sets and compact tubes

A family containing a Gδ neighbourhood in the sense of inclusion
for every compact subset of an Alster space has a countable
subcover. Compact tubes allow the use of this observation in
product selection arguments.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alster

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A Gδ cover capturing every compact subset in a single member admits
a countable subcover, here enumerated with repetitions allowed. -/
theorem sequence (h : Alster X) {ι : Type*} (G : ι → Set X) (hg : ∀ i, IsGδ (G i))
    (hc : ∀ K, IsCompact K → ∃ i, K ⊆ G i) : ∃ a : ℕ → ι, ∀ x, ∃ n, x ∈ G (a n) := by
  classical
  have hf (K : Set X) (hk : IsCompact K) :
      ∃ D : Finset (Set X), (∀ U ∈ D, U ∈ range G) ∧ K ⊆ ⋃ U ∈ D, U := by
    obtain ⟨i, hi⟩ := hc K hk
    refine ⟨{G i}, ?_, ?_⟩
    · simpa only [Finset.mem_singleton, forall_eq] using mem_range_self (f := G) i
    simpa using hi
  obtain ⟨D, hd, hdc, he⟩ := h _ (forall_mem_range.mpr hg) hf
  obtain ⟨i₀, _⟩ := hc _ isCompact_empty
  have := hdc.to_subtype
  obtain ⟨a, ha⟩ := exists_surjective_nat (Option D)
  choose b hb using fun U : D ↦ hd U.property
  refine ⟨fun n ↦ (a n).elim i₀ b, fun x ↦ ?_⟩
  obtain ⟨U, hu, hx⟩ := mem_sUnion.mp (he.ge (mem_univ x))
  obtain ⟨n, hn⟩ := ha (some ⟨U, hu⟩)
  refine ⟨n, ?_⟩
  change x ∈ G ((a n).elim i₀ b)
  rw [hn]
  change x ∈ G (b ⟨U, hu⟩)
  rw [hb]
  exact hx

/-- Every compact slice has an open rectangle around it covered by finitely
many members of the given open cover. -/
theorem tube {K : Set X} (hk : IsCompact K) {ι : Type*} (U : ι → Set (X × Y))
    (ho : ∀ i, IsOpen (U i)) (hc : ∀ z, ∃ i, z ∈ U i) (y : Y) :
    ∃ (A : Set X) (B : Set Y) (F : Finset ι), IsOpen A ∧ IsOpen B ∧ K ⊆ A ∧
      y ∈ B ∧ A ×ˢ B ⊆ ⋃ i ∈ F, U i := by
  have hy := isCompact_singleton (x := y)
  obtain ⟨F, hF⟩ := (hk.prod hy).elim_finite_subcover U ho
    (fun z _ ↦ mem_iUnion.mpr (hc z))
  obtain ⟨A, B, ha, hb, hs, hm, he⟩ :=
    generalized_tube_lemma hk hy (isOpen_biUnion fun i _ ↦ ho i) hF
  exact ⟨A, B, F, ha, hb, hs, hm (mem_singleton _), he⟩

end TopologyByExample.Alster
