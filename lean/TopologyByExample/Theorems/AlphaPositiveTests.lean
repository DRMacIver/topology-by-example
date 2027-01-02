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
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaReflection

/-!
# A parametrization of the converging sets

Suppose a second countable hereditarily Baire family of converging sets
can supply the witnesses to α₂. Remove each open set on which no
parameter serves some countable family of rows. In the closed
remainder, the union on each basic open patch contains almost every
point of every converging row. The complements of these unions are
a countable family of tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.Alpha

variable {X P : Type*} [TopologicalSpace X] [TopologicalSpace P] [SecondCountableTopology P]
  {x : X} {D : Set X} {B : P → Set X}

private theorem large_remainder [Nonempty P]
    (h : ∀ s : ℕ → Set X, Rows x s → (∀ i, s i ⊆ D) →
      ∃ p, ∀ i, (s i ∩ B p).Infinite) :
    ∃ K : Set P, IsClosed K ∧ K.Nonempty ∧ ∀ V : Set K, IsOpen V → V.Nonempty →
      ∀ A ⊆ D, Converges x A → (A \ ⋃ p ∈ V, B p.val).Finite := by
  let F := {W : Set P | ∃ A ⊆ D, A.Countable ∧ A.Infinite ∧ Converges x A ∧
    ∀ p ∈ W, (A ∩ B p).Finite}
  have hn : ¬ Tests.Small F univ := by
    rintro ⟨G, hg, hc, hcov⟩
    obtain ⟨p⟩ := ‹Nonempty P›
    obtain ⟨U, hu, -⟩ := hcov (mem_univ p)
    obtain ⟨v, hv⟩ := hc.exists_eq_range ⟨U, hu⟩
    subst G
    choose s hs hsc hi hl hm using fun n ↦ hg (mem_range_self n)
    obtain ⟨q, hq⟩ := h s (fun i ↦ ⟨hsc i, hi i, hl i⟩) hs
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hcov (mem_univ q)
    exact hq i (hm i q hi)
  obtain ⟨K, hk, hne, hu⟩ := Tests.remainder hn
  refine ⟨K, hk, hne, fun V ho hv A ha hl ↦ ?_⟩
  by_contra hi
  obtain ⟨S, hs, hc, hin⟩ := Set.Infinite.exists_subset_countable_infinite hi
  apply hu V ho hv (Subtype.val '' V) _ Subset.rfl
  refine ⟨S, hs.trans (sdiff_subset.trans ha), hc, hin, ?_, ?_⟩
  · exact fun U hU ↦ (hl _ hU).subset
      (sdiff_subset_sdiff (hs.trans sdiff_subset) Subset.rfl)
  rintro _ ⟨p, hp, rfl⟩
  exact finite_empty.subset fun _ hz ↦ ((hs hz.1).2 (mem_iUnion₂.mpr ⟨p, hp, hz.2⟩)).elim

/-- It suffices that the parametrized converging family provide the
infinite-intersection selections on the support. -/
theorem countablyTested_of_positive [Nonempty P]
    (baire : ∀ K : Set P, IsClosed K → BaireSpace K)
    (ho : ∀ z ∈ D, IsOpen {p | z ∈ B p}) (hf : ∀ p, Converges x (B p))
    (h : ∀ s : ℕ → Set X, Rows x s → (∀ i, s i ⊆ D) →
      ∃ p, ∀ i, (s i ∩ B p).Infinite) : CountablyTested x D := by
  obtain ⟨K, hk, hne, hu⟩ := large_remainder h
  have : Nonempty K := hne.to_subtype
  have : BaireSpace K := baire K hk
  obtain ⟨v, hv, hnv⟩ := Tests.basis K
  let E n := D \ ⋃ p ∈ v n, B p.val
  refine ⟨E, fun A ha ↦ ⟨fun hl n ↦ ?_, fun he U hU ↦ ?_⟩⟩
  · exact (hu _ (hv.isOpen (mem_range_self n)) (hnv n) A ha hl).subset fun _ hz ↦
      ⟨hz.1, hz.2.2⟩
  obtain ⟨V, hV, hne, hsmall⟩ := Tests.uniform (B := fun p : K ↦ B p.val) (A := D \ U)
    (fun z hz ↦ (ho z hz.1).preimage continuous_subtypeVal)
    (fun p ↦ (hf p.val U hU).subset fun _ hz ↦ ⟨hz.2, hz.1.2⟩)
  obtain ⟨_, ⟨n, rfl⟩, -, hnv⟩ := hv.exists_nonempty_subset hne hV
  refine ((he n).union hsmall).subset fun z hz ↦ ?_
  by_cases hm : z ∈ ⋃ p ∈ v n, B p.val
  · obtain ⟨p, hp, hb⟩ := mem_iUnion₂.mp hm
    exact .inr ⟨⟨ha hz.1, hz.2⟩, p, hnv hp, hb⟩
  exact .inl ⟨hz.1, ha hz.1, hm⟩

/-- In particular one may parametrize a family cofinal among the
countable converging subsets of D. -/
theorem SelectsOn.countablyTested_of_positive (h : SelectsOn .two x D)
    (baire : ∀ K : Set P, IsClosed K → BaireSpace K)
    (ho : ∀ z ∈ D, IsOpen {p | z ∈ B p}) (hf : ∀ p, Converges x (B p))
    (hc : ∀ A ⊆ D, A.Countable → Converges x A → ∃ p, A ⊆ B p) :
    CountablyTested x D := by
  obtain ⟨p, -⟩ := hc ∅ (empty_subset _) countable_empty fun _ _ ↦ finite_empty.sdiff
  have : Nonempty P := ⟨p⟩
  refine Alpha.countablyTested_of_positive baire ho hf fun s hs hd ↦ ?_
  obtain ⟨A, ha, hcA, -, hl, ht⟩ := h s hs hd (by intro e; cases e)
  obtain ⟨q, hq⟩ := hc A (ha.trans (iUnion_subset hd)) hcA hl
  exact ⟨q, fun i ↦ (ht i).mono (inter_subset_inter Subset.rfl hq)⟩

end TopologyByExample.Alpha
