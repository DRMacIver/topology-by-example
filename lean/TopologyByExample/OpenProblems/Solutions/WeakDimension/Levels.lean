/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WeakDimension.Fiber
public import TopologyByExample.OpenProblems.Solutions.WeakDimension.Separation

/-!
# Using real levels to thin a compactum

For one continuous real function, choose disjoint open intervals in `(0, 1)`.
Each interval is assigned to a local solution of the selection problem. It
suffices to arrange countably many local solutions, because the compact subspaces
covered by such a solution already fit inside a finite union of basic open sets.

Repeating this construction for a separating sequence of functions leaves a closed
remainder whose compact C-subspaces are totally disconnected.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

open RecentProgress3Part1

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X]
  {ι : ℕ → Type} {U : ∀ n, ι n → Set X}

private theorem intervals (A : Type) [Countable A] :
    ∃ O : A → Set ℝ, (∀ a, IsOpen (O a)) ∧
      (Pairwise fun a b ↦ Disjoint (O a) (O b)) ∧ ∀ a, ∃ c ∈ Icc (0 : ℝ) 1, c ∈ O a := by
  obtain ⟨e⟩ := nonempty_encodable A
  let t (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  have ht : StrictAnti t := by
    intro i j h
    exact one_div_lt_one_div_of_lt (by positivity)
      (add_lt_add_left (Nat.cast_lt.mpr h) _)
  let I (n : ℕ) := Ioo (t (n+1)) (t n)
  have hdis {n m : ℕ} (h : n < m) : Disjoint (I n) (I m) :=
    disjoint_left.mpr fun _ hn hm ↦ (not_lt_of_ge (ht.antitone h)) (hn.1.trans hm.2)
  refine ⟨fun a ↦ I (Encodable.encode a), fun _ ↦ isOpen_Ioo, ?_, fun a ↦ ?_⟩
  · intro a b hab
    rcases lt_or_gt_of_ne (Encodable.encode_injective.ne hab) with h | h
    · exact hdis h
    · exact (hdis h).symm
  · let n := Encodable.encode a
    obtain ⟨c, h₁, h₂⟩ := exists_between (ht (Nat.lt_succ_self n))
    have hpos : 0 < t (n+1) := by unfold t; positivity
    have hb : t n ≤ 1 := (ht.antitone (Nat.zero_le n)).trans_eq (by simp [t])
    exact ⟨c, ⟨(hpos.trans h₁).le, h₂.le.trans hb⟩, h₁, h₂⟩

omit [CompactSpace X] [MetrizableSpace X] in
private theorem compact_network [SecondCountableTopology X] :
    ∃ B : Set (Set X), B.Countable ∧ ∀ K O : Set X, IsCompact K → IsOpen O → K ⊆ O →
      ∃ W ∈ B, K ⊆ W ∧ W ⊆ O := by
  obtain ⟨b, hb, _, hbase⟩ := exists_countable_basis X
  have := hb.to_subtype
  let D (s : Finset b) : Set X := ⋃ i ∈ s, i.val
  refine ⟨range D, countable_range _, fun K O hk ho hsub ↦ ?_⟩
  have h (x : K) : ∃ i : b, x.val ∈ i.val ∧ i.val ⊆ O := by
    obtain ⟨U, hu, hx, hs⟩ := hbase.exists_subset_of_mem_open (hsub x.property) ho
    exact ⟨⟨U, hu⟩, hx, hs⟩
  choose p hp hp' using h
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover (fun x ↦ (p x).val)
    (fun x ↦ hbase.isOpen (p x).property)
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hp _⟩)
  classical
  refine ⟨_, mem_range_self (s.image p), fun x hx ↦ ?_, iUnion₂_subset ?_⟩
  · obtain ⟨y, hy, hm⟩ := mem_iUnion₂.mp (hs hx)
    exact mem_iUnion₂.mpr ⟨p y, Finset.mem_image_of_mem p hy, hm⟩
  · intro i hi
    obtain ⟨y, _, rfl⟩ := Finset.mem_image.mp hi
    exact hp' y

/-- For each compact subspace on which the covers admit a disjoint selection,
cover all its points at some level of the given function. The level may depend on
the subspace and need not be attained there. -/
theorem select_compact_levels (hu : Rows U) {t : X → ℝ} (ht : Continuous t) :
    ∃ V : ∀ n, ι n → Set X, (∀ n i, IsOpen (V n i) ∧ V n i ⊆ U n i) ∧
      (∀ n, Pairwise fun i j ↦ Disjoint (V n i) (V n j)) ∧
      ∀ K : Set X, IsCompact K →
        Screens (fun n i ↦ (Subtype.val : K → X) ⁻¹' U n i) →
        ∃ c ∈ Icc (0 : ℝ) 1, ∀ x ∈ K, t x = c → ∃ n i, x ∈ V n i := by
  obtain ⟨B, hb, hnet⟩ := compact_network (X := X)
  let good (D : Set X) := ∃ V : ∀ n, ι n → Set X, (∀ n i, IsOpen (V n i) ∧ V n i ⊆ U n i) ∧
    (∀ n, Pairwise fun i j ↦ Disjoint (V n i) (V n j)) ∧ D ⊆ ⋃ n, ⋃ i, V n i
  let A := {D ∈ B | good D}
  have : Countable A := (hb.mono (show A ⊆ B from fun _ h ↦ h.1)).to_subtype
  choose W hw hd hc using fun a : A ↦ a.property.2
  obtain ⟨O, ho, hdis, hlev⟩ := intervals A
  let Z (n : ℕ) (i : ι n) := ⋃ a : A, (t ⁻¹' O a) ∩ W a n i
  have hz (n : ℕ) : (∀ i, IsOpen (Z n i) ∧ Z n i ⊆ U n i) ∧
      Pairwise fun i j ↦ Disjoint (Z n i) (Z n j) :=
    paste_row _ (fun a ↦ (ho a).preimage ht) (fun _ _ h ↦ Disjoint.preimage t (hdis h))
      (fun a ↦ W a n) (fun a ↦ hw a n) (fun a ↦ hd a n)
  refine ⟨Z, fun n ↦ (hz n).1, fun n ↦ (hz n).2, fun K hk hK ↦ ?_⟩
  obtain ⟨V, hv, hV, hcov⟩ := ambient_selections hu hK
  obtain ⟨D, hD, hKD, hDs⟩ := hnet K (⋃ n, ⋃ i, V n i) hk
    (isOpen_iUnion fun n ↦ isOpen_iUnion fun i ↦ (hv n i).1)
    (fun x hx ↦ mem_iUnion₂.mpr (hcov x hx))
  let a : A := ⟨D, hD, V, hv, hV, hDs⟩
  obtain ⟨c, hcc, hco⟩ := hlev a
  refine ⟨c, hcc, fun x hx he ↦ ?_⟩
  obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp (hc a (hKD hx))
  exact ⟨n, i, mem_iUnion.mpr ⟨a, show t x ∈ O a by rwa [he], hi⟩⟩

end TopologyByExample.OpenProblems.CoverTests
