/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Tests
public import TopologyByExample.Theorems.AlphaTests
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaTestKernel
import all TopologyByExample.Theorems.AlphaCountableTests
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Parametrising the negative tests for one matrix

Each test is contained, on the support, in a member of a countable
family of sets meeting only finitely many rows infinitely. Otherwise a
closed Baire remainder would demand a full transversal having infinite
intersection with the union on every patch.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function TopologicalSpace Topology

namespace TopologyByExample.Alpha.Transversal

variable {X P : Type*} [TopologicalSpace X] [TopologicalSpace P] [SecondCountableTopology P]
  {x : X} {s : ℕ → Set X} {D : Set X} {B : P → Set X}

/-- If convergence is tested by finite intersection with sets having
a suitable parametrisation, one can keep tails of **all** rows. -/
theorem HasFull.of_negative (h : HasFull x s) (hs : Rows x s)
    (hd : Pairwise (Disjoint on s)) (her : ∀ i, s i ⊆ D)
    (baire : ∀ K : Set P, IsClosed K → BaireSpace K)
    (ho : ∀ z ∈ D, IsOpen {p | z ∈ B p}) (ht : TestedBy x D B) :
    ∃ A, Converges x A ∧ Captures s A .one := by
  let J := {E | ¬ Large s E}
  have h₀ : ∅ ∈ J := by simp [J, Large]
  have cover : Tests.Small ((fun E ↦ {p | D ∩ B p ⊆ E}) '' J) univ := by
    by_contra hn
    obtain ⟨K, hk, hne, hu⟩ := Tests.remainder hn
    have : Nonempty K := hne.to_subtype
    have : BaireSpace K := baire K hk
    obtain ⟨v, hv, hnv⟩ := Tests.basis K
    let T j := ⋃ p ∈ v j, B p.val
    have hT (j) : Large s (T j) := by
      by_contra hm
      apply hu (v j) (hv.isOpen (mem_range_self j)) (hnv j) _ ⟨T j, hm, rfl⟩
      rintro _ ⟨p, hp, rfl⟩ z hz
      exact mem_iUnion₂.mpr ⟨p, hp, hz.2⟩
    obtain ⟨A, ha, hl, he⟩ := h.simultaneous hs hd T hT
    have hA := ha.trans (iUnion_subset her)
    obtain ⟨V, hV, hne, hsmall⟩ := Tests.uniform (B := fun p : K ↦ B p.val) (A := A)
      (fun z hz ↦ (ho z (hA hz)).preimage continuous_subtypeVal)
      (fun p ↦ (ht A hA).mp hl p.val)
    obtain ⟨_, ⟨j, rfl⟩, -, hsub⟩ := hv.exists_nonempty_subset hne hV
    refine he j (hsmall.subset ?_)
    intro z hz
    obtain ⟨p, hp, hm⟩ := mem_iUnion₂.mp hz.2
    exact ⟨hz.1, p, hsub hp, hm⟩
  obtain ⟨E, he, hcov⟩ := Tests.enumerate h₀ cover
  obtain ⟨A, ha, hcut, hb⟩ := trim E he
  have hA := ha.trans (iUnion_subset her)
  refine ⟨A, (ht _ hA).mpr fun p ↦ ?_, hcut⟩
  obtain ⟨j, hj⟩ := hcov p
  have hf (i) : (s i ∩ (D ∩ B p)).Finite :=
    ((ht _ (her i)).mp (hs i).2.2 p).subset fun _ hz ↦ ⟨hz.1, hz.2.2⟩
  exact (hb _ hf j (finite_empty.subset fun _ hz ↦ (hz.2 (hj hz.1)).elim)).subset
    fun _ hz ↦ ⟨hz.1, hA hz.1, hz.2⟩

end TopologyByExample.Alpha.Transversal
