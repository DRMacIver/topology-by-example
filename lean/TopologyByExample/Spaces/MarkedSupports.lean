/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.CountablyMetacompactDecreasing
import all TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import Mathlib.Analysis.Real.Cardinality

/-!
# The punctured Σ-product of real lines

In the Σ-product indexed by the reals, remove the origin. The closed sets
of points vanishing on successive left rays have empty intersection. A
Δ-system argument at single-coordinate spikes shows that open expansions
of these sets must always have a point in common.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MarkedSupports

/-- Select compatible spikes from finite coordinate tests at cofinally many levels. -/
theorem compatible (B : ℕ → ℝ → Finset ℝ) :
    ∃ f : ℕ → ℕ × ℝ, (∀ k, k ≤ (f k).1 ∧ ((f k).1 : ℝ) < (f k).2) ∧
      ∀ k j, k ≠ j → (f j).2 ∉ B (f k).1 (f k).2 := by
  classical
  have hu (n : ℕ) : ¬(Ioi (n : ℝ)).Countable := by
    intro h
    have hh := Cardinal.mk_le_aleph0_iff.mpr h
    rw [Cardinal.mk_Ioi_real] at hh
    exact Cardinal.aleph0_lt_continuum.not_ge hh
  choose A R ha hA hd using fun n ↦
    CompactHausdorff.delta_system_uncountable _ (hu n) (B n)
  let C := ⋃ n, (R n : Set ℝ)
  have hc : C.Countable := countable_iUnion fun n ↦ (R n).finite_toSet.countable
  let P (p : ℕ × ℝ) := p.2 ∈ A p.1 ∧ p.2 ∉ C
  let rel (p q : ℕ × ℝ) := p.1 < q.1 ∧ q.2 ∉ B p.1 p.2 ∧ p.2 ∉ B q.1 q.2
  have extend (S : Finset (ℕ × ℝ)) (hs : ∀ p ∈ S, P p) :
      ∃ q, P q ∧ ∀ p ∈ S, rel p q := by
    let n := S.sup Prod.fst + 1
    let bad (p : ℕ × ℝ) := {a ∈ A n | p.2 ∈ B n a}
    have small (p : ℕ × ℝ) (hp : p ∈ S) : (bad p).Countable := by
      apply Set.Subsingleton.countable
      rintro a ⟨ha, ha'⟩ b ⟨hb, hb'⟩
      by_contra hn
      apply (hs p hp).2
      exact mem_iUnion.mpr ⟨n, by rw [← hd n a ha b hb hn]; exact Finset.mem_inter.mpr ⟨ha', hb'⟩⟩
    let Z := C ∪ ⋃ p ∈ (S : Set (ℕ × ℝ)), (B p.1 p.2 : Set ℝ) ∪ bad p
    have hz : Z.Countable := hc.union (S.finite_toSet.countable.biUnion fun p hp ↦
      (B p.1 p.2).finite_toSet.countable.union (small p hp))
    obtain ⟨x, hx, hZ⟩ := not_subset.mp (show ¬A n ⊆ Z from fun h ↦ hA n (hz.mono h))
    refine ⟨(n, x), ⟨hx, fun h ↦ hZ (Or.inl h)⟩, fun p hp ↦ ?_⟩
    have h : x ∉ (B p.1 p.2 : Set ℝ) ∪ bad p :=
      fun h ↦ hZ (Or.inr (mem_iUnion₂.mpr ⟨p, hp, h⟩))
    exact ⟨Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hp), fun h' ↦ h (Or.inl h'),
      fun h' ↦ h (Or.inr ⟨hx, h'⟩)⟩
  obtain ⟨f, hf, hr⟩ := exists_seq_of_forall_finset_exists P rel extend
  refine ⟨f, fun k ↦ ⟨?_, ha _ (hf k).1⟩, fun k j h ↦ ?_⟩
  · exact (show StrictMono (fun i ↦ (f i).1) from fun _ _ h ↦ (hr _ _ h).1).id_le k
  rcases lt_or_gt_of_ne h with h|h
  · exact (hr _ _ h).2.1
  exact (hr _ _ h).2.2

/-- The Σ-product of continuum many real lines, punctured at zero. -/
abbrev Space := {x : PointGames.sigmaGroup ℝ // x ≠ 0}

private def point (A : Set ℝ) (hc : A.Countable) (hn : A.Nonempty) : Space := by
  classical
  refine ⟨⟨fun i ↦ if i ∈ A then 1 else 0, by
    change {i | (if i ∈ A then (1 : ℝ) else 0) ≠ 0}.Countable
    exact hc.mono fun i hi ↦ by_contra fun h ↦
      hi (ite_eq_right h)⟩, fun he ↦ ?_⟩
  obtain ⟨a, ha⟩ := hn
  have h := congrArg (fun x : PointGames.sigmaGroup ℝ ↦ x.val a) he
  change (if a ∈ A then (1 : ℝ) else 0) = 0 at h
  simp [ha] at h

private def spike (i : ℝ) : Space := point {i} (countable_singleton _) (singleton_nonempty _)

instance : Nonempty Space := ⟨spike 0⟩

instance : Nontrivial Space := by
  refine ⟨spike 0, spike 1, fun h ↦ ?_⟩
  have he := congrArg (fun x : Space ↦ x.val.val 0) h
  simp [spike, point] at he

/-- The inclusion into the entire Σ-product gives the embedding. -/
theorem embed : EmbedsInWGroup Space := by
  have := PointGames.sigma_wgroup (Γ := ℝ)
  exact EmbedsInWGroup.of_embedding IsEmbedding.subtypeVal

private def value (x : Space) : ℝ → ℝ := x.val.val

private theorem emb : IsEmbedding value := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal

private theorem finite_test {U : Set Space} (h : IsOpen U) {x : Space} (hx : x ∈ U) :
    ∃ B : Finset ℝ, ∀ y : Space, (∀ i ∈ B, value y i = value x i) → y ∈ U := by
  have hn := h.mem_nhds hx
  rw [emb.toIsInducing.nhds_eq_comap, mem_comap, nhds_pi] at hn
  obtain ⟨V, hV, hs⟩ := hn
  obtain ⟨B, t, ht, hb⟩ := Filter.mem_pi'.mp hV
  refine ⟨B, fun y hy ↦ hs (hb fun i hi ↦ ?_)⟩
  rw [hy i hi]
  exact mem_of_mem_nhds (ht i)

/-- Closed sets of vectors supported to the right of successive cutoffs. -/
private def tails (n : ℕ) := {x : Space | ∀ i : ℝ, i ≤ n → value x i = 0}

private theorem closed (n : ℕ) : IsClosed (tails n) := by
  simp only [tails, ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    isClosed_eq ((continuous_apply i).comp emb.continuous) continuous_const

private theorem dec : Antitone tails :=
  fun _ _ h _ hx i hi ↦ hx i (hi.trans (Nat.cast_le.mpr h))

private theorem empty : ⋂ n, tails n = ∅ := by
  apply eq_empty_of_forall_notMem
  intro x hx
  apply x.property
  apply Subtype.ext
  funext i
  obtain ⟨n, hn⟩ := exists_nat_gt i
  exact mem_iInter.mp hx n i hn.le

private theorem spike_mem {n : ℕ} {i : ℝ} (hi : (n : ℝ) < i) : spike i ∈ tails n := by
  intro j hj
  exact ite_eq_right (show j ∉ ({i} : Set ℝ) from (hj.trans_lt hi).ne)

/-- Deleting zero destroys countable metacompactness. -/
theorem fails : ¬ CountablyMetacompactSpace Space := by
  classical
  intro h
  obtain ⟨G, ho, hg, he⟩ :=
    exists_open_supersets_of_countablyMetacompactSpace tails closed dec empty
  let H (n : ℕ) := ⋂ m ∈ Iic n, G m
  have hh (n) : IsOpen (H n) := (finite_Iic n).isOpen_biInter fun m _ ↦ ho m
  have ex (n : ℕ) (i : ℝ) :
      ∃ B : Finset ℝ, (n : ℝ) < i → ∀ y : Space,
        (∀ j ∈ B, value y j = value (spike i) j) → y ∈ H n := by
    by_cases hi : (n : ℝ) < i
    · obtain ⟨B, hB⟩ := finite_test (hh n) (x := spike i)
        (mem_iInter₂.mpr fun m hm ↦ hg m (dec hm (spike_mem hi)))
      exact ⟨B, fun _ ↦ hB⟩
    exact ⟨∅, fun hi' ↦ (hi hi').elim⟩
  choose B hb using ex
  obtain ⟨f, hf, hd⟩ := compatible B
  let A := range (fun k ↦ (f k).2)
  let x := point A (countable_range _) (range_nonempty _)
  have hx : x ∈ ⋂ n, G n := by
    refine mem_iInter.mpr fun k ↦ mem_iInter₂.mp
      (hb _ _ (hf k).2 x fun j hj ↦ ?_) k (hf k).1
    have he : j ∈ A ↔ j ∈ ({(f k).2} : Set ℝ) := by
      constructor
      · rintro ⟨m, rfl⟩
        obtain rfl : k = m := by_contra fun h ↦ hd _ _ h hj
        exact rfl
      · rintro rfl
        exact mem_range_self _
    by_cases hm : j ∈ A
    · simp [x, value, point, spike, A, show j = (f k).2 from he.mp hm]
    have hn := mt he.mpr hm
    simp [x, value, point, spike, hm, show j ≠ (f k).2 from hn]
  exact (show x ∉ ⋂ n, G n by simp [he]) hx

end TopologyByExample.MarkedSupports
