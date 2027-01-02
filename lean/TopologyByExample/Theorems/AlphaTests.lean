/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCountableTests
public import TopologyByExample.Theorems.AlphaTestKernel
import all TopologyByExample.Theorems.AlphaCountableTests
import all TopologyByExample.Theorems.AlphaTestKernel
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaReflection

/-!
# Second countable families of tests for convergence

A test meets each convergent set on the support in a finite set.
Under α₂, a hereditarily Baire second countable family of tests with
open membership is covered by countably many tests. If the family
detects convergence, the countable family does too.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.Alpha

variable {X P : Type*} [TopologicalSpace X] [TopologicalSpace P] [SecondCountableTopology P]
  {x : X} {D : Set X} {s : ℕ → Set X} {B : P → Set X}

namespace Tests

/-- Sets orthogonal to the converging subsets of D. -/
def testFamily (x : X) (D : Set X) : Set (Set X) :=
  {E | ∀ A ⊆ D, Converges x A → (A ∩ E).Finite}

omit [TopologicalSpace X] [TopologicalSpace P] [SecondCountableTopology P] in
/-- Enumerate the witnesses to a countable cover, allowing an empty family
of parameters. -/
theorem enumerate_on {J : Set (Set X)} {V : Set P} (h₀ : ∅ ∈ J)
    (h : Small ((fun E ↦ {p | D ∩ B p ⊆ E}) '' J) V) :
    ∃ E : ℕ → Set X, (∀ n, E n ∈ J) ∧ ∀ p ∈ V, ∃ n, D ∩ B p ⊆ E n := by
  obtain ⟨G, hg, hc, hcov⟩ := h
  choose! A ha he using fun U hu ↦ hg (show U ∈ G from hu)
  obtain ⟨E, hE⟩ := ((hc.image A).insert ∅).exists_eq_range (insert_nonempty _ _)
  refine ⟨E, fun n ↦ ?_, fun p hv ↦ ?_⟩
  · have hm : E n ∈ insert ∅ (A '' G) := hE.symm ▸ mem_range_self n
    rcases mem_insert_iff.mp hm with hn | ⟨U, hu, hn⟩
    · rw [hn]
      exact h₀
    rw [← hn]
    exact ha U hu
  obtain ⟨U, hu, hp⟩ := hcov hv
  have hm : A U ∈ range E := hE ▸ mem_insert_of_mem _ (mem_image_of_mem _ hu)
  obtain ⟨n, hn⟩ := hm
  rw [← he U hu] at hp
  exact ⟨n, hn.symm ▸ hp⟩

omit [TopologicalSpace X] [TopologicalSpace P] [SecondCountableTopology P] in
/-- The cover of the full parameter space. -/
theorem enumerate {J : Set (Set X)} (h₀ : ∅ ∈ J)
    (h : Small ((fun E ↦ {p | D ∩ B p ⊆ E}) '' J) univ) :
    ∃ E : ℕ → Set X, (∀ n, E n ∈ J) ∧ ∀ p, ∃ n, D ∩ B p ⊆ E n := by
  obtain ⟨E, he, hc⟩ := enumerate_on h₀ h
  exact ⟨E, he, fun p ↦ hc p (mem_univ _)⟩

end Tests

/-- Every member of the parametrized family lies, on D, in one of a
countable list of tests. The same list works on every matrix on D. -/
theorem SelectsOn.cover_tests (h : SelectsOn .two x D)
    (baire : ∀ K : Set P, IsClosed K → BaireSpace K) (B : P → Set X)
    (ho : ∀ z ∈ D, IsOpen {p | z ∈ B p}) (hf : ∀ p, B p ∈ Tests.testFamily x D) :
    ∃ E : ℕ → Set X, (∀ n, E n ∈ Tests.testFamily x D) ∧
      ∀ p, ∃ n, D ∩ B p ⊆ E n := by
  apply Tests.enumerate (fun _ _ _ ↦ finite_empty.subset inter_subset_right)
  by_contra hn
  obtain ⟨K, hk, hne, hu⟩ := Tests.remainder hn
  have : Nonempty K := hne.to_subtype
  have : BaireSpace K := baire K hk
  obtain ⟨v, hv, hnv⟩ := Tests.basis K
  have hex (n) : ∃ S : Set X, S.Countable ∧ S.Infinite ∧ Converges x S ∧ S ⊆ D ∧
      ∀ z ∈ S, ∃ p ∈ v n, z ∈ B p.val := by
    let T := {z ∈ D | ∃ p ∈ v n, z ∈ B p.val}
    have hT : T ∉ Tests.testFamily x D := by
      intro ht
      apply hu (v n) (hv.isOpen (mem_range_self n)) (hnv n) _ ⟨T, ht, rfl⟩
      rintro _ ⟨p, hp, rfl⟩ z hz
      exact ⟨hz.1, p, hp, hz.2⟩
    change ¬ ∀ A ⊆ D, Converges x A → (A ∩ T).Finite at hT
    push Not at hT
    obtain ⟨A, ha, hl, hi⟩ := hT
    obtain ⟨S, hs, hc, hi⟩ := hi.exists_subset_countable_infinite
    refine ⟨S, hc, hi, fun U hU ↦ (hl _ hU).subset
      (sdiff_subset_sdiff (hs.trans inter_subset_left) Subset.rfl),
      hs.trans (inter_subset_left.trans ha), fun _ hz ↦ (hs hz).2.2⟩
  choose S hc hi hl hs hm using hex
  obtain ⟨A, ha, -, -, hlim, hhit⟩ := h S (fun n ↦ ⟨hc n, hi n, hl n⟩) hs (by intro e; cases e)
  have hsub := ha.trans (iUnion_subset hs)
  obtain ⟨V, hV, hne, hsmall⟩ :=
    Tests.uniform (B := fun p : K ↦ B p.val) (A := A)
      (fun z hz ↦ (ho z (hsub hz)).preimage continuous_subtypeVal)
      (fun p ↦ hf p.val A hsub hlim)
  obtain ⟨_, ⟨n, rfl⟩, -, hnv⟩ := hv.exists_nonempty_subset hne hV
  refine hhit n (hsmall.subset ?_)
  intro z hz
  obtain ⟨p, hp, hb⟩ := hm n z hz.1
  exact ⟨hz.2, p, hnv hp, hb⟩

/-- Countable recognition of convergence from a parametrization of
the sets which obstruct convergence. -/
theorem SelectsOn.countablyTested_of_tests (h : SelectsOn .two x D)
    (baire : ∀ K : Set P, IsClosed K → BaireSpace K) (ht : TestedBy x D B)
    (ho : ∀ z ∈ D, IsOpen {p | z ∈ B p}) : CountablyTested x D := by
  obtain ⟨E, he, hc⟩ := h.cover_tests baire B ho fun p A ha hl ↦ (ht _ ha).mp hl p
  refine ⟨E, fun A ha ↦ ⟨fun hl n ↦ he n A ha hl, fun hm ↦ (ht _ ha).mpr fun p ↦ ?_⟩⟩
  obtain ⟨n, hn⟩ := hc p
  exact (hm n).subset fun z hz ↦ ⟨hz.1, hn ⟨ha hz.1, hz.2⟩⟩

/-- A cofinite selection passing a family of tests. The descriptive
hypothesis concerns the tests and leaves the ambient space arbitrary. -/
theorem Selects.trim_tests (h : Selects .two x) (hs : Rows x s)
    (baire : ∀ K : Set P, IsClosed K → BaireSpace K) (B : P → Set X)
    (ho : ∀ z ∈ ⋃ n, s n, IsOpen {p | z ∈ B p})
    (hf : ∀ p, ∀ A ⊆ ⋃ n, s n, Converges x A → (A ∩ B p).Finite) :
    ∃ C ⊆ ⋃ n, s n, (∀ i, (s i \ C).Finite) ∧ ∀ p, (C ∩ B p).Finite := by
  obtain ⟨E, he, hc⟩ := (h.on _).cover_tests baire B ho hf
  obtain ⟨C, hC, htrim, ht⟩ := Tests.trim s E fun i j ↦ he j _ (subset_iUnion s i) (hs i).2.2
  refine ⟨C, hC, htrim, fun p ↦ ?_⟩
  obtain ⟨n, hn⟩ := hc p
  exact (ht n).subset fun z hz ↦ ⟨hz.1, hn ⟨hC hz.1, hz.2⟩⟩

end TopologyByExample.Alpha
