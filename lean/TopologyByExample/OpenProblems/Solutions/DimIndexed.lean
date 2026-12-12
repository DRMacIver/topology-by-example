/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.DimHereditary
public import TopologyByExample.OpenProblems.Solutions.DimWeakStep

/-!
# Stability for indexed systems of closed sets

For the reduction from `m + 1` to `m`, a nonempty family can be enumerated and padded
with empty sets. Conversely, in a pairwise disjoint indexed family only the empty set
can occur at several indices. Passing to the range therefore permits an expansion
to be assigned to a single representative of each member.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.CoverTests

variable {X : Type} [TopologicalSpace X] {m : ℕ}

private theorem systems_of_indexed (hm : 2 ≤ m)
    (h : ∀ k : ℕ → ℕ, (∀ n, 2 ≤ k n ∧ k n ≤ m) → ExpandsIndexed k X) :
    ExpandsSystems (· = univ) m X := by
  classical
  intro Φ hΦ hactive
  have hne (n : ℕ) : (Φ n).Nonempty :=
    show n ∈ {j | (Φ j).Nonempty} from hactive.symm ▸ mem_univ n
  choose base hbase using hne
  have (n : ℕ) : Finite (Φ n) := (hΦ n).2.2.1.to_subtype
  let N (n : ℕ) := (Φ n).ncard
  let k (n : ℕ) := max 2 (N n)
  let e (n : ℕ) : Φ n ≃ Fin (N n) := Finite.equivFin _
  let label (n : ℕ) (i : Fin (k n)) : Φ n :=
    if hi : i.val < N n then (e n).symm ⟨i.val, hi⟩ else ⟨base n, hbase n⟩
  let F (n : ℕ) (i : Fin (k n)) : Set X :=
    if i.val < N n then (label n i).val else ∅
  have hlabel (n : ℕ) (G : Φ n) : ∃ i, label n i = G ∧ F n i = G.val := by
    let j := e n G
    let i : Fin (k n) := ⟨j.val, j.isLt.trans_le (le_max_right 2 (N n))⟩
    have hi : i.val < N n := j.isLt
    have he : (⟨i.val, hi⟩ : Fin (N n)) = e n G := rfl
    refine ⟨i, ?_, ?_⟩
    · simp [label, hi, he]
    · simp [F, label, hi, he]
  have hcl (n : ℕ) (i : Fin (k n)) : IsClosed (F n i) := by
    by_cases hi : i.val < N n
    · simpa [F, hi] using (hΦ n).1 _ (label n i).property
    · simp [F, hi]
  have hdis (n : ℕ) : Pairwise fun i j ↦ Disjoint (F n i) (F n j) := by
    intro i j hij
    by_cases hi : i.val < N n
    · by_cases hj : j.val < N n
      · have hn : (label n i).val ≠ (label n j).val := by
          intro he
          have hl : label n i = label n j := Subtype.ext he
          have he' : (⟨i.val, hi⟩ : Fin (N n)) = ⟨j.val, hj⟩ :=
            (e n).symm.injective (by simpa [label, hi, hj] using hl)
          exact hij (Fin.ext (congrArg (fun a : Fin (N n) ↦ a.val) he'))
        have h' : Disjoint (label n i).val (label n j).val :=
          (hΦ n).2.1 (label n i).property (label n j).property hn
        simpa [F, hi, hj] using h'
      · simp [F, hj]
    · simp [F, hi]
  obtain ⟨O, ho, hd, hc⟩ := h k (fun n ↦ ⟨le_max_left _ _, max_le hm (hΦ n).2.2.2⟩)
    F hcl hdis
  let V (n : ℕ) (G : Set X) := ⋃ i, ⋃ _ : (label n i).val = G, O n i
  refine ⟨V, fun n ↦ ⟨?_, ?_⟩, eq_univ_of_forall fun x ↦ ?_⟩
  · intro G hG
    refine ⟨isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ (ho n i).1, ?_⟩
    obtain ⟨i, hi, he⟩ := hlabel n ⟨G, hG⟩
    intro x hx
    exact mem_iUnion₂.mpr ⟨i, congrArg Subtype.val hi, (ho n i).2 (he.symm ▸ hx)⟩
  · intro G _ H _ hGH
    refine disjoint_left.mpr fun x hxG hxH ↦ ?_
    obtain ⟨i, rfl, hi⟩ := mem_iUnion₂.mp hxG
    obtain ⟨j, rfl, hj⟩ := mem_iUnion₂.mp hxH
    exact disjoint_left.mp (hd n (fun he ↦ hGH (congrArg (fun i ↦ (label n i).val) he)))
      hi hj
  · obtain ⟨n, i, hi⟩ := hc x
    exact mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨_, (label n i).property,
      mem_iUnion₂.mpr ⟨i, rfl, hi⟩⟩⟩

private theorem indexed_of_systems (h : ExpandsSystems (· = univ) m X)
    (k : ℕ → ℕ) (hk : ∀ n, 2 ≤ k n ∧ k n ≤ m) : ExpandsIndexed k X := by
  classical
  intro F hF hdF
  let Φ (n : ℕ) := range (F n)
  have hΦ (n : ℕ) : (∀ G ∈ Φ n, IsClosed G) ∧ (Φ n).PairwiseDisjoint id ∧
      (Φ n).Finite ∧ (Φ n).ncard ≤ m := by
    refine ⟨?_, ?_, finite_range _, ?_⟩
    · rintro _ ⟨i, rfl⟩
      exact hF n i
    · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij
      exact hdF n (fun he ↦ hij (congrArg (F n) he))
    · have hcard : (Φ n).ncard ≤ k n := by
        simpa only [Φ, Nat.card_coe_set_eq, Nat.card_fin] using Finite.card_range_le (F n)
      exact hcard.trans (hk n).2
  have hne : {n | (Φ n).Nonempty} = univ := by
    refine eq_univ_of_forall fun n ↦ ?_
    let i : Fin (k n) := ⟨0, by have := (hk n).1; omega⟩
    exact ⟨F n i, mem_range_self i⟩
  obtain ⟨O, hO, hc⟩ := h Φ hΦ hne
  have hex (n : ℕ) (G : Φ n) : ∃ i, F n i = G.val := G.property
  choose r hr using hex
  let p (n : ℕ) (i : Fin (k n)) := r n ⟨F n i, mem_range_self i⟩
  have hp (n : ℕ) (i : Fin (k n)) : F n (p n i) = F n i :=
    hr n ⟨F n i, mem_range_self i⟩
  have hpp (n : ℕ) (i : Fin (k n)) : p n (p n i) = p n i :=
    congrArg (r n) (Subtype.ext (hp n i))
  let V (n : ℕ) (i : Fin (k n)) := if i = p n i then O n (F n i) else ∅
  have hyes (n : ℕ) (i : Fin (k n)) (hi : i = p n i) : V n i = O n (F n i) :=
    ite_eq_left hi
  have hno (n : ℕ) (i : Fin (k n)) (hi : i ≠ p n i) : V n i = ∅ :=
    ite_eq_right hi
  refine ⟨V, fun n i ↦ ?_, fun n i j hij ↦ ?_, fun x ↦ ?_⟩
  · by_cases hi : i = p n i
    · rw [hyes n i hi]
      exact (hO n).1 _ (mem_range_self i)
    · have hems : F n i = ∅ := by
        have hdis : Disjoint (F n i) (F n (p n i)) := hdF n hi
        rwa [hp, disjoint_self] at hdis
      rw [hno n i hi, hems]
      exact ⟨isOpen_empty, subset_rfl⟩
  · by_cases hi : i = p n i
    · by_cases hj : j = p n j
      · have hn : F n i ≠ F n j := by
          intro he
          have h' : p n i = p n j := congrArg (r n) (Subtype.ext he)
          exact hij (hi.trans (h'.trans hj.symm))
        change Disjoint (V n i) (V n j)
        rw [hyes n i hi, hyes n j hj]
        exact (hO n).2 (mem_range_self i) (mem_range_self j) hn
      · change Disjoint (V n i) (V n j)
        rw [hno n j hj]
        exact disjoint_empty _
    · change Disjoint (V n i) (V n j)
      rw [hno n i hi]
      exact empty_disjoint _
  · obtain ⟨n, hn⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ n, ⋃ G ∈ Φ n, O n G)
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := mem_iUnion₂.mp hn
    refine ⟨n, p n i, ?_⟩
    rwa [hyes n (p n i) (hpp n i).symm, hp]

/-- For normal spaces, expansion of every indexed sequence with row sizes between two and
`m` implies expansion with row sizes between two and `m + 1`. -/
theorem indexed_stability [NormalSpace X] (hm : 2 ≤ m)
    (h : ∀ k : ℕ → ℕ, (∀ n, 2 ≤ k n ∧ k n ≤ m) → ExpandsIndexed k X) :
    ∀ k : ℕ → ℕ, (∀ n, 2 ≤ k n ∧ k n ≤ m + 1) → ExpandsIndexed k X :=
  indexed_of_systems (expandsSystems_succ hm (systems_of_indexed hm h))

end TopologyByExample.OpenProblems.CoverTests
