/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.ClosedPartition
import TopologyByExample.Axioms.Independence.ClosedPartition.Interval
import TopologyByExample.Crosswalk.AssertDecl
import all TopologyByExample.Theorems.CofiniteProfiles
import Mathlib.Topology.MetricSpace.HausdorffAlexandroff

/-!
# Closed partitions of Cantor space and of the interval

Binary expansion pulls a partition back from the interval. For the converse, start with
the induced compact partition of Baire space. For a binary sequence that is not eventually
constant, record its first disagreement with each eventually constant sequence. The graph
is closed, so pulling back the compact pieces and adding singletons gives closed pieces
whose images under binary expansion are disjoint or equal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample

/-- The preimages under binary expansion give a closed partition of Cantor space
of the same cardinality as the given partition of the interval. -/
theorem IntervalAlephOnePartition.cantor (h : IntervalAlephOnePartition) :
    ∃ S : Set (Set (ℕ → Bool)), #S = ℵ₁ ∧
      (∀ s ∈ S, IsClosed s ∧ s.Nonempty) ∧ S.PairwiseDisjoint id ∧ ⋃₀ S = Set.univ := by
  obtain ⟨S, hc, hs, hd, hcov⟩ := h
  have hf := Real.fromBinary_surjective
  refine ⟨Set.preimage Real.fromBinary '' S, (mk_image_eq hf.preimage_injective).trans hc,
    ?_, ?_, ?_⟩
  · rintro _ ⟨s, hS, rfl⟩
    exact ⟨(hs s hS).1.preimage Real.fromBinary_continuous, (hs s hS).2.preimage hf⟩
  · rintro _ ⟨s, hS, rfl⟩ _ ⟨t, hT, rfl⟩ hne
    exact (hd hS hT (fun e ↦ hne (congrArg _ e))).preimage Real.fromBinary
  · rw [sUnion_image, ← preimage_sUnion, hcov, preimage_univ]

assert_standard_axioms IntervalAlephOnePartition.cantor

namespace ClosedPartition

/-- A binary sequence which avoids the countable family `d` has a unique record of its
first disagreements. Each test on a fixed pair of coordinates is clopen. -/
private def Disagrees (d : ℕ → ℕ → Bool) (x : ℕ → Bool) (f : ℕ → ℕ) : Prop :=
  ∀ n k, (x k ≠ d n k → f n ≤ k) ∧ (f n = k → x k ≠ d n k)

private theorem Disagrees.unique {d : ℕ → ℕ → Bool} {x : ℕ → Bool} {f g : ℕ → ℕ}
    (hf : Disagrees d x f) (hg : Disagrees d x g) : f = g :=
  funext fun n ↦ le_antisymm ((hf n _).1 ((hg n _).2 rfl)) ((hg n _).1 ((hf n _).2 rfl))

private theorem exists_disagrees {d : ℕ → ℕ → Bool} {x : ℕ → Bool} (hx : x ∉ range d) :
    ∃ f, Disagrees d x f := by
  have h (n : ℕ) : ∃ k, x k ≠ d n k := Function.ne_iff.mp fun e ↦ hx ⟨n, e.symm⟩
  exact ⟨fun n ↦ Nat.find (h n), fun n k ↦
    ⟨fun hk ↦ Nat.find_min' (h n) hk, fun e ↦ e ▸ Nat.find_spec (h n)⟩⟩

private def pull (d : ℕ → ℕ → Bool) (K : Set (ℕ → ℕ)) : Set (ℕ → Bool) :=
  {x | ∃ f ∈ K, Disagrees d x f}

/-- Project the closed graph restricted to a compact set of records. -/
private theorem isClosed_pull (d : ℕ → ℕ → Bool) {K : Set (ℕ → ℕ)} (hK : IsCompact K) :
    IsClosed (pull d K) := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let R := {p : (ℕ → Bool) × K | Disagrees d p.1 p.2}
  have he : pull d K = Prod.fst '' R := by
    ext x
    exact ⟨fun ⟨f, hf, h⟩ ↦ ⟨(x, ⟨f, hf⟩), h, rfl⟩,
      fun ⟨⟨_, f⟩, h, rfl⟩ ↦ ⟨f, f.property, h⟩⟩
  rw [he]
  apply isClosedMap_fst_of_compactSpace
  simp only [R, Disagrees, ofPred_forall]
  refine isClosed_iInter fun n ↦ isClosed_iInter fun k ↦ ?_
  have hx : Continuous (fun p : (ℕ → Bool) × K ↦ p.1 k) :=
    (continuous_apply k).comp continuous_fst
  have hg : Continuous (fun p : (ℕ → Bool) × K ↦ p.2.val n) :=
    (continuous_apply n).comp (continuous_subtypeVal.comp continuous_snd)
  exact (isClosed_discrete {p : Bool × ℕ |
    (p.1 ≠ d n k → p.2 ≤ k) ∧ (p.2 = k → p.1 ≠ d n k)}).preimage (hx.prodMk hg)

private theorem countable_eventuallyConst : {x | EventuallyConst x}.Countable := by
  let seq (n : ℕ) (b : Bool) (v : Fin n → Bool) (i : ℕ) := if h : i < n then v ⟨i, h⟩ else b
  refine (countable_iUnion fun n ↦ countable_iUnion fun b ↦ countable_range (seq n b)).mono ?_
  rintro x ⟨n, b, h⟩
  refine mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨b, fun i ↦ x i, funext fun i ↦ ?_⟩⟩
  unfold seq
  split
  · rfl
  · exact (h i (by omega)).symm

/-- Pull the compact pieces back by first disagreement and add the exceptional singletons. -/
theorem interval_of_baire (h : BaireCompactPartition) : IntervalAlephOnePartition := by
  obtain ⟨K, hK, hc, hd, hu⟩ := h
  obtain ⟨d, he⟩ := countable_eventuallyConst.exists_eq_range
    ⟨fun _ ↦ false, 0, false, fun _ _ ↦ rfl⟩
  let S := (pull d '' K) ∪ range (fun n ↦ ({d n} : Set (ℕ → Bool)))
  have hmiss (s : Set (ℕ → ℕ)) (n : ℕ) : d n ∉ pull d s := by
    rintro ⟨f, -, hf⟩
    exact (hf n _).2 rfl rfl
  refine intervalAlephOnePartition (K := S) ((mk_union_le _ _).trans
    (add_le_of_le aleph0_lt_aleph_one.le (mk_image_le.trans hK)
      (mk_range_le.trans (by simp)))) ?_ ?_ ?_ ?_
  · rintro _ (⟨s, hs, rfl⟩ | ⟨n, rfl⟩)
    · exact isClosed_pull d (hc s hs)
    · exact isClosed_singleton
  · intro s hs t ht hne
    refine disjoint_left.mpr fun x hx hy ↦ ?_
    change x ∈ s at hx
    change x ∈ t at hy
    rcases hs with ⟨s, hs, rfl⟩ | ⟨n, rfl⟩ <;> rcases ht with ⟨t, ht, rfl⟩ | ⟨m, rfl⟩
    · obtain ⟨f, hf, hf'⟩ := hx
      obtain ⟨g, hg, hg'⟩ := hy
      exact hne (congrArg _ (hd.elim_set hs ht f hf (hf'.unique hg' ▸ hg)))
    · exact hmiss s m (mem_singleton_iff.mp hy ▸ hx)
    · exact hmiss t n (mem_singleton_iff.mp hx ▸ hy)
    · exact hne (congrArg (fun y ↦ ({y} : Set (ℕ → Bool)))
        ((mem_singleton_iff.mp hx).symm.trans (mem_singleton_iff.mp hy)))
  · intro x hx
    obtain ⟨n, rfl⟩ := (he ▸ (show x ∈ {x | EventuallyConst x} from hx) : x ∈ range d)
    exact Or.inr ⟨n, rfl⟩
  · intro x
    by_cases hx : x ∈ range d
    · obtain ⟨n, rfl⟩ := hx
      exact ⟨_, Or.inr ⟨n, rfl⟩, rfl⟩
    obtain ⟨f, hf⟩ := exists_disagrees hx
    obtain ⟨s, hs, hfs⟩ := mem_sUnion.mp (hu ▸ mem_univ f)
    exact ⟨_, Or.inl ⟨s, hs, rfl⟩, f, hfs, hf⟩

end ClosedPartition

/-- Cantor space and the interval agree about partitions into `ℵ₁` nonempty closed pieces. -/
theorem intervalAlephOnePartition_iff_cantor :
    IntervalAlephOnePartition ↔ ∃ S : Set (Set (ℕ → Bool)), #S = ℵ₁ ∧
      (∀ s ∈ S, IsClosed s ∧ s.Nonempty) ∧ S.PairwiseDisjoint id ∧ ⋃₀ S = Set.univ :=
  ⟨IntervalAlephOnePartition.cantor, fun ⟨_, hc, hs, hd, hu⟩ ↦
    ClosedPartition.interval_of_baire (baireCompactPartition_of_closed hc hs hd hu)⟩

assert_standard_axioms intervalAlephOnePartition_iff_cantor

end TopologyByExample
