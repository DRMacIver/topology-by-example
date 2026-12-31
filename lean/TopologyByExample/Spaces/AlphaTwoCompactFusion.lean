/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoCompactPairs
import TopologyByExample.Spaces.AlphaTwoGroupPick

/-!
# Fusing countably many reserve requirements

A null triangle with controlled rows can be thinned to preserve every
finite collection of old requirements at once. Repeating a null sequence
in every row gives a second application without any control hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.CompactRamsey

open RamseyGroup (D F Pos reserve reserve_large)


variable {A : Set (Set K)} {P Q : Set K}

private theorem Controlled.union (hp : Controlled A P) (hq : Controlled A Q) :
    Controlled A (P ∪ Q) := by
  obtain ⟨H, ha, hh, E, he, hp⟩ := hp
  obtain ⟨I, hb, hi, D', hd, hq⟩ := hq
  refine ⟨H ∪ I, union_subset ha hb, hh.union hi, E ∪ D', he.union hd, fun c hc h ↦
    fun x hx ↦ hx.elim (hp c hc ?_ x) (hq c hc ?_ x)⟩
  · exact fun y hy ↦ h y (union_subset_union (sUnion_mono subset_union_left)
      subset_union_left hy)
  exact fun y hy ↦ h y (union_subset_union (sUnion_mono subset_union_right)
    subset_union_right hy)

private theorem controlled_finite (A : Set (Set K)) (hp : P.Finite) :
    Controlled A P :=
  ⟨∅, empty_subset _, finite_empty, P, hp, fun _ _ h x hx ↦ h x (Or.inr hx)⟩

private theorem controlled_rows {x : D → K}
    (hx : ∀ i, Controlled A (range fun j ↦ x (i, j))) (n : ℕ) :
    Controlled A (⋃ i ∈ Iic n, range fun j ↦ x (i, j)) := by
  generalize hs : Iic n = S
  have hS : S.Finite := hs ▸ finite_Iic n
  clear hs
  induction S, hS using Set.Finite.induction_on with
  | empty => simpa using controlled_finite A (finite_empty (α := K))
  | @insert i S _ _ ih =>
    rw [biUnion_insert]
    exact (hx i).union ih

private abbrev Pool := {S : Set ℕ // S.Infinite}

private structure Step (x : D → K) (H : ℕ → Set (Set K)) (E : ℕ → Set K)
    (n : ℕ) (S : Pool) (b : ℕ) (T : Pool) : Prop where
  mem : b ∈ S.val
  sub : T.val ⊆ S.val
  lt : ∀ m ∈ T.val, b < m
  witness : ∃ L : Set ℕ, Free ((⋃₀ H n ∪ E b) ∪ x '' pairs L) ∧
    ∃ r ∈ L, ∀ m ∈ T.val, m ∈ L ∧ r < m

private theorem fuse (ha : A.Countable) (hg : Good A) {x : D → K}
    {S : Set ℕ} (hs : S.Infinite) (hx : Tendsto x (corners S) (𝓝 0))
    (W : Set ℕ → Set K) (E : ℕ → Set K) (he : ∀ i, Controlled A (E i))
    (hw : ∀ (M : Set ℕ) (b : ℕ) (L : Set ℕ) (r : ℕ), r ∈ L →
      (∀ m ∈ M, b < m → m ∈ L ∧ r < m) → W M ⊆ E b ∪ x '' pairs L) :
    ∃ f : ℕ → ℕ, StrictMono f ∧ range f ⊆ S ∧ Good (insert (W (range f)) A) := by
  obtain ⟨H, hh⟩ := RamseyGroup.lists ha
  let State := {T : Pool // T.val ⊆ S}
  have hstep (n : ℕ) (T : State) : ∃ b, ∃ U : State, Step x H E n T.val b U.val := by
    obtain ⟨b, hb⟩ := T.val.property.nonempty
    have hc : Controlled A (⋃₀ H n) :=
      ⟨H n, hh.sub n, hh.fin n, ∅, finite_empty, fun _ _ h x hx ↦ h x (.inl hx)⟩
    obtain ⟨L, hl, hi, hf⟩ := (hg.controlled (hc.union (he b))).thin_on
      (hx.mono_left (corners_mono T.property)) T.val.property
    obtain ⟨r, hr⟩ := hi.nonempty
    let U : Pool := ⟨L \ Iic (max b r), hi.sdiff (finite_Iic _)⟩
    have ht (m) (hm : m ∈ U.val) : max b r < m := lt_of_not_ge hm.2
    exact ⟨b, ⟨U, sdiff_subset.trans (hl.trans T.property)⟩, hb, fun m hm ↦ hl hm.1,
      fun m hm ↦ (le_max_left _ _).trans_lt (ht m hm), L, hf, r, hr, fun m hm ↦
        ⟨hm.1, (le_max_right _ _).trans_lt (ht m hm)⟩⟩
  obtain ⟨f, Z, -, h⟩ := RamseyGroup.steps (S := State) ⟨⟨S, hs⟩, Subset.rfl⟩
    (fun n s b t ↦ Step x H E n s.val b t.val) hstep
  have hm : Antitone (fun n ↦ (Z n).val.val) :=
    antitone_nat_of_succ_le fun n ↦ (h n).sub
  have hf : StrictMono f := fun i j hij ↦ (h i).lt _ (hm hij (h j).mem)
  refine ⟨f, hf, range_subset_iff.mpr fun n ↦ (Z n).property (h n).mem, ?_⟩
  intro B hB hb
  obtain ⟨n, hn⟩ := hh.fin_cover (s := B \ {W (range f)}) hb.sdiff
    fun _ hx ↦ (hB hx.1).resolve_left hx.2
  obtain ⟨L, hl, r, hr, ht⟩ := (h n).witness
  have hW : W (range f) ⊆ E (f n) ∪ x '' pairs L := by
    refine hw _ _ _ _ hr ?_
    rintro _ ⟨j, rfl⟩ hj
    exact ht _ (hm (hf.lt_iff_lt.mp hj) (h j).mem)
  apply hl.mono
  rintro y ⟨F, hF, hy⟩
  by_cases heq : F = W (range f)
  · exact (hW (heq ▸ hy)).imp_left Or.inr
  exact Or.inl (Or.inl (mem_sUnion.mpr ⟨F, hn ⟨hF, heq⟩, hy⟩))

/-- Preserve the reserve for a triangle of controlled rows. -/
theorem fuse_triangle (ha : A.Countable) (hg : Good A) {x : D → K}
    {S : Set ℕ} (hs : S.Infinite) (hx : Tendsto x (corners S) (𝓝 0))
    (hc : ∀ i, Controlled A (range fun j ↦ x (i, j))) :
    ∃ M ⊆ S, M.Infinite ∧ Good (insert (x '' pairs M) A) := by
  obtain ⟨f, hf, hr, hh⟩ := fuse ha hg hs hx (fun M ↦ x '' pairs M)
    (fun b ↦ ⋃ i ∈ Iic b, range fun j ↦ x (i, j)) (controlled_rows hc) (by
      rintro M b L r _ h _ ⟨⟨i, j⟩, ⟨hi, hj, hij⟩, rfl⟩
      rcases le_or_gt i b with h' | h'
      · exact Or.inl (mem_iUnion₂.mpr ⟨i, h', mem_range_self j⟩)
      exact Or.inr ⟨(i, j), ⟨(h _ hi h').1, (h _ hj (h'.trans hij)).1, hij⟩, rfl⟩)
  exact ⟨_, hr, infinite_range_of_injective hf.injective, hh⟩

/-- A null sequence has a subsequence that preserves the reserve. -/
theorem fuse_sequence (ha : A.Countable) (hg : Good A) {v : ℕ → K}
    (hv : Tendsto v atTop (𝓝 0)) :
    ∃ f : ℕ → ℕ, StrictMono f ∧ Good (insert (range (v ∘ f)) A) := by
  obtain ⟨f, hf, -, hh⟩ := fuse ha hg infinite_univ (hv.comp (snd_tends univ))
    (fun M ↦ v '' M) (fun b ↦ v '' Iic b)
    (fun b ↦ controlled_finite A ((finite_Iic b).image v)) (by
      rintro M b L r hr h _ ⟨j, hj, rfl⟩
      rcases le_or_gt j b with h' | h'
      · exact .inl (mem_image_of_mem _ h')
      exact .inr ⟨(r, j), ⟨hr, h j hj h'⟩, rfl⟩)
  exact ⟨f, hf, by rwa [range_comp]⟩

end TopologyByExample.Alpha.CompactRamsey
