/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamond
public import TopologyByExample.Theorems.FanGuessing.Guessing

/-!
# Fan guessing implies the splitting diamond

We use the version of the splitting diamond with finite sets. A guess at `δ` proposes for each `k` a
finite set `P k` of numbers above `k` and a finite set of ordinals below `δ`, such that each member
of `P k` is chosen as soon as these ordinals belong to `A`. The set `P k` is so large that `k + 1`
of its members are not in `P j` for `j < k`. So there is one partition of `ℕ` which divides each
`P k` such that the first `k + 1` pieces meet it. If the guess is correct for infinitely many `k`,
then all pieces contain infinitely many chosen numbers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter
open scoped Finset

namespace TopologyByExample.Capturing

/-- The number of members of the first `k` sets. -/
private def total : ℕ → ℕ
  | 0 => 0
  | k + 1 => total k + (total k + (k + 1))

/-- One function divides large finite sets into many pieces. -/
private theorem exists_partition (P : ℕ → Finset ℕ) : ∃ c : ℕ → ℕ,
    ∀ k, (∀ j < k, #(P j) ≤ total j + (j + 1)) → #(P k) = total k + (k + 1) →
      ∀ l ≤ k, ∃ n ∈ P k, c n = l := by
  classical
  let U (k : ℕ) := (Finset.range k).biUnion P
  have hU (k : ℕ) (h : ∀ j < k, #(P j) ≤ total j + (j + 1)) : #(U k) ≤ total k := by
    induction k with
    | zero => simp [U, total]
    | succ k ih =>
      have h1 : U (k + 1) = P k ∪ U k := by
        simp only [U, Finset.range_add_one, Finset.biUnion_insert]
      have h2 := ih fun j hj ↦ h j (hj.trans k.lt_succ_self)
      have h3 := h k k.lt_succ_self
      have h4 := Finset.card_union_le (P k) (U k)
      rw [h1, total]
      omega
  have hφ (k : ℕ) : ∃ φ : ℕ → ℕ, k + 1 ≤ #(P k \ U k) → ∀ l ≤ k, ∃ n ∈ P k \ U k, φ n = l := by
    by_cases h : k + 1 ≤ #(P k \ U k)
    · let e := (P k \ U k).equivFin
      refine ⟨fun n ↦ if hn : n ∈ P k \ U k then (e ⟨n, hn⟩ : ℕ) else 0, fun _ l hl ↦ ?_⟩
      have hl' : l < #(P k \ U k) := by omega
      exact ⟨e.symm ⟨l, hl'⟩, (e.symm ⟨l, hl'⟩).property, by simp⟩
    · exact ⟨id, fun h' ↦ (h h').elim⟩
  choose φ hφ using hφ
  refine ⟨fun n ↦ if h : ∃ k, n ∈ P k then φ (Nat.find h) n else 0, fun k hj hk l hl ↦ ?_⟩
  obtain ⟨n, hn, hnl⟩ := hφ k (by
    have h1 := Finset.le_card_sdiff (U k) (P k)
    have h2 := hU k hj
    omega) l hl
  obtain ⟨hnP, hnU⟩ := Finset.mem_sdiff.mp hn
  refine ⟨n, hnP, ?_⟩
  have h : ∃ k, n ∈ P k := ⟨k, hnP⟩
  have hf : Nat.find h = k := (Nat.find_eq_iff h).mpr ⟨hnP, fun j hj hjn ↦
    hnU (Finset.mem_biUnion.mpr ⟨j, Finset.mem_range.mpr hj, hjn⟩)⟩
  simp only [dite_eq_left h, hf, hnl]

/-- The two orders of type `ω₁` are isomorphic. -/
private theorem exists_orderIso : Nonempty (OrdinalCombinatorics.OmegaOne ≃o OmegaOne) := by
  have h : Ordinal.type (α := OrdinalCombinatorics.OmegaOne) (· < ·) =
      Ordinal.type (α := OmegaOne) (· < ·) := by
    change Ordinal.type (α := (Ordinal.omega _).ToType) (· < ·) =
      Ordinal.type (α := (Ordinal.omega 1).ToType) (· < ·)
    simp [Ordinal.type_toType]
  exact (Ordinal.type_eq.mp h).map OrderIso.ofRelIsoLT

private theorem exists_enum : ∃ e : OmegaOne → ℕ → OmegaOne, ∀ δ, ∀ ξ < δ, ∃ i, e δ i = ξ := by
  have h (δ : OmegaOne) : ∃ e : ℕ → OmegaOne, ∀ ξ < δ, ∃ i, e i = ξ := by
    obtain ⟨e, he⟩ := (OmegaOne.countable_Iio δ).insert δ |>.exists_eq_range ⟨δ, mem_insert _ _⟩
    exact ⟨e, fun ξ hξ ↦ (he ▸ mem_insert_of_mem δ hξ : ξ ∈ range e)⟩
  exact ⟨fun δ ↦ (h δ).choose, fun δ ↦ (h δ).choose_spec⟩

/-- A proposal consists of numbers and of indices of ordinals. -/
private noncomputable def decode (m : ℕ) : Finset ℕ × Finset ℕ :=
  ((Encodable.decode m : Option (Finset ℕ × Finset ℕ))).getD (∅, ∅)

private theorem exists_decode (p : Finset ℕ × Finset ℕ) : ∃ m, decode m = p :=
  ⟨Encodable.encode p, by simp [decode]⟩

/-- The proposal is large, and its numbers are chosen when its ordinals belong to the set. -/
private def Good (C : ℕ → Set (Finset OmegaOne)) (e : ℕ → OmegaOne) (δ : OmegaOne) (k : ℕ)
    (p : Finset ℕ × Finset ℕ) : Prop :=
  #p.1 = total k + (k + 1) ∧ ∀ n ∈ p.1, k < n ∧ ∃ s ∈ C n, ∀ ξ ∈ s, ξ < δ ∧ ∃ i ∈ p.2, e i = ξ

private def forbidden (C : ℕ → Set (Finset OmegaOne)) (e : ℕ → OmegaOne) (δ : OmegaOne) (k : ℕ)
    (r : ℕ × ℕ) : Set (ℕ × Finset ℕ) :=
  {q | ¬ Good C e δ k (decode r.2) ∨ ∃ i ∈ (decode r.2).2, i < q.1 ∧ i ∉ q.2}

private theorem admits_iff {C : ℕ → Set (Finset OmegaOne)} {e : ℕ → OmegaOne} {δ : OmegaOne}
    {k : ℕ} {r : ℕ × ℕ} {y : Set ℕ} : Admits (forbidden C e δ k r) y ↔
      Good C e δ k (decode r.2) ∧ ∀ i ∈ (decode r.2).2, i ∈ y := by
  constructor
  · intro h
    refine ⟨by_contra fun h' ↦ h 0 (.inl h'), fun i hi ↦ by_contra fun h' ↦ h (i + 1) (.inr
      ⟨i, hi, i.lt_succ_self, fun h'' ↦ h' (mem_part.mp h'').2⟩)⟩
  · rintro ⟨h1, h2⟩ n (h | ⟨i, hi, hin, h⟩)
    · exact h h1
    · exact h (mem_part.mpr ⟨hin, h2 i hi⟩)

/-- **The fan guessing principle implies the splitting diamond.** -/
theorem FanGuessing.splittingDiamond (h : FanGuessing) : SplittingDiamond := by
  classical
  refine splittingDiamond_iff_fin.mpr fun C ↦ ?_
  obtain ⟨e, he⟩ := exists_enum
  obtain ⟨φ⟩ := exists_orderIso
  obtain ⟨T, hT⟩ := h ⟨fun δ _ i ↦ φ.symm (e (φ δ) i),
    fun δ _ ↦ forbidden (C (φ δ)) (e (φ δ)) (φ δ), fun _ _ _ _ ↦ ⟨rfl, rfl⟩⟩
  let p (δ : OmegaOne) (k : ℕ) := decode ((T (φ.symm δ)).1 k).2
  let P (δ : OmegaOne) (k : ℕ) : Finset ℕ :=
    if #(p δ k).1 = total k + (k + 1) then (p δ k).1 else ∅
  have hP (δ : OmegaOne) (k : ℕ) : #(P δ k) ≤ total k + (k + 1) := by
    unfold P
    split_ifs with h
    exacts [h.le, by simp]
  choose c hc using fun δ ↦ exists_partition (P δ)
  refine ⟨c, fun A E hE ↦ ?_⟩
  have hnext (ξ : OmegaOne) : ∃ η ∈ E, ξ < η := by
    obtain ⟨ζ, hζ⟩ := exists_gt ξ
    obtain ⟨η, hη, h⟩ := hE.isCofinal ζ
    exact ⟨η, hη, hζ.trans_le h⟩
  choose g hgE hg using hnext
  obtain ⟨δ', ⟨β, hβ⟩, hgδ, hδ⟩ := hT (fun ξ ↦ decide (φ ξ ∈ A)) (fun _ ↦ false)
    fun ξ ↦ φ.symm (g (φ ξ))
  obtain ⟨δ, rfl⟩ := φ.symm.surjective δ'
  have hgδ (ξ : OmegaOne) (hξ : ξ < δ) : g ξ < δ := by
    simpa using hgδ (φ.symm ξ) (φ.symm.lt_iff_lt.mpr hξ)
  replace hβ : φ β < δ := by simpa using φ.lt_iff_lt.mpr hβ
  have hδE : δ ∈ E := by
    refine hE.isLUB_mem (t := g '' Iio δ) ?_ ⟨_, _, hβ, rfl⟩ ⟨?_, fun b hb ↦ ?_⟩
    · rintro _ ⟨ξ, -, rfl⟩
      exact hgE ξ
    · rintro _ ⟨ξ, hξ, rfl⟩
      exact (hgδ ξ hξ).le
    · by_contra hlt
      exact (hb ⟨b, not_le.mp hlt, rfl⟩).not_gt (hg b)
  refine ⟨δ, ?_, hδE⟩
  let X : Set ℕ := {n | ∃ s ∈ C δ n, ↑s ⊆ A ∩ Iio δ}
  change X.Infinite → SplitsAll (c δ) X
  intro hX
  have hread (i : ℕ) : i ∈ reading (fun i ↦ φ.symm (e (φ (φ.symm δ)) i)) (φ.symm δ)
      (fun ξ ↦ decide (φ ξ ∈ A)) ↔ e δ i < δ ∧ e δ i ∈ A := by
    simp [mem_reading]
  have hfreq := hδ.event fun k ↦ by
    obtain ⟨Q, hQ, hQc⟩ := (hX.sdiff (finite_Iic k)).exists_subset_card_eq (total k + (k + 1))
    have hs (n : ℕ) : ∃ s : Finset OmegaOne, n ∈ Q → s ∈ C δ n ∧ ↑s ⊆ A ∩ Iio δ := by
      by_cases hn : n ∈ Q
      · obtain ⟨s, h⟩ := (hQ hn).1
        exact ⟨s, fun _ ↦ h⟩
      · exact ⟨∅, fun h ↦ (hn h).elim⟩
    choose s hs using hs
    have hi (ξ : OmegaOne) : ∃ i, ξ < δ → e δ i = ξ := by
      by_cases hξ : ξ < δ
      · exact (he δ ξ hξ).imp fun _ h _ ↦ h
      · exact ⟨0, fun h ↦ (hξ h).elim⟩
    choose i hi using hi
    obtain ⟨m, hm⟩ := exists_decode (Q, (Q.biUnion s).image i)
    refine ⟨(0, m), admits_iff.mpr ⟨?_, ?_⟩⟩ <;> dsimp only <;>
      simp only [hm, OrderIso.apply_symm_apply]
    · refine ⟨hQc, fun n hn ↦ ⟨not_le.mp (hQ hn).2, s n, (hs n hn).1, fun ξ hξ ↦ ?_⟩⟩
      have hξδ := ((hs n hn).2 hξ).2
      exact ⟨hξδ, i ξ, Finset.mem_image_of_mem _ (Finset.mem_biUnion.mpr ⟨n, hn, hξ⟩), hi ξ hξδ⟩
    · intro j hj
      obtain ⟨ξ, hξ, rfl⟩ := Finset.mem_image.mp hj
      obtain ⟨n, hn, hξ⟩ := Finset.mem_biUnion.mp hξ
      obtain ⟨hξA, hξδ⟩ := (hs n hn).2 hξ
      have h' := (hread (i ξ)).mpr (by rw [hi ξ hξδ]; exact ⟨hξδ, hξA⟩)
      simpa only [OrderIso.apply_symm_apply] using h'
  intro l
  refine infinite_of_forall_exists_gt fun m ↦ ?_
  obtain ⟨k, hk, hadm⟩ := frequently_atTop.mp hfreq (max m l)
  obtain ⟨hG, hy⟩ := admits_iff.mp hadm
  simp only [OrderIso.apply_symm_apply] at hG
  obtain ⟨hcard, hgood⟩ := hG
  have hPk : P δ k = (p δ k).1 := ite_eq_left hcard
  obtain ⟨n, hn, hnl⟩ := hc δ k (fun j _ ↦ hP δ j) (hPk ▸ hcard) l ((le_max_right m l).trans hk)
  obtain ⟨hkn, s, hs, hsJ⟩ := hgood n (hPk ▸ hn)
  refine ⟨n, ⟨⟨s, hs, fun ξ hξ ↦ ?_⟩, hnl⟩, ((le_max_left m l).trans hk).trans_lt hkn⟩
  obtain ⟨hξδ, i, hi, rfl⟩ := hsJ ξ hξ
  exact ⟨((hread i).mp (hy i hi)).2, hξδ⟩

end TopologyByExample.Capturing
