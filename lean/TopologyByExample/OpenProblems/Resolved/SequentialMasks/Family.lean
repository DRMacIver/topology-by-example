/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SequentialMasks.Choose
public import TopologyByExample.OpenProblems.Resolved.RowFormsGraph

/-!
# A family of characters preserving subsequences under CH

At each stage choose countably many characters and a subsequence to protect
from that stage onward. Every set of positions in unboundedly many rows
meets one character support infinitely often. Each individual row is
eventually invisible to each character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.SequentialMasks

open RowForms Masks

/-- The character properties needed for the graph. -/
structure Good (χ : Family) : Prop where
  rows : ∀ i r, ∀ᶠ k in atTop, χ i (unit r k) = 0
  detects : ∀ S : Set I, (∀ i, (S ∩ hits (χ i)).Finite) → BddAbove (Prod.fst '' S)
  tail : ∀ z : ℕ → K, Tendsto z atTop (𝓝 0) →
    ∃ (g : ℕ → ℕ) (E : Set OmegaOne), Tendsto g atTop atTop ∧ E.Countable ∧
      ∀ i ∉ E, ∀ᶠ n in atTop, χ i (z (g n)) = 0

private theorem bounded {C : Set Character} {S : Set I} (hs : (ideal C).small S)
    (h : ∀ χ ∈ C, (S ∩ hits χ).Finite) : BddAbove (Prod.fst '' S) := by
  obtain ⟨p, D, hd, hdc, hp⟩ := hs
  have hf := (hd.biUnion fun χ hχ ↦ h χ (hdc hχ)).image Prod.fst
  obtain ⟨q, hq⟩ := hf.bddAbove
  refine ⟨max p q, ?_⟩
  rintro _ ⟨i, hi, rfl⟩
  rcases hp i hi with h | ⟨χ,hχ,hx⟩
  · exact h.le.trans (le_max_left _ _)
  exact (hq ⟨i, mem_iUnion₂.mpr ⟨χ,hχ,hi,hx⟩,rfl⟩).trans (le_max_right _ _)

private abbrev Node := (ℕ → Character) × (ℕ → K)

private def oldRows {α : OmegaOne} (s : Iio α → Node) := ⋃ i, range (s i).1

private def oldSeq {α : OmegaOne} (s : Iio α → Node) := range (fun i ↦ (s i).2)

private structure Stage (z : ℕ → K) (S : Set I) {α : OmegaOne}
    (s : Iio α → Node) (q : Node) : Prop where
  selected : Tendsto z atTop (𝓝 0) → ∃ g, Tendsto g atTop atTop ∧ q.2 = z ∘ g
  null : Tendsto q.2 atTop (𝓝 0)
  compatible : ∀ n, admits (oldSeq s) (q.1 n)
  suitable : Suitable (ideal (oldRows s ∪ range q.1)) (insert q.2 (oldSeq s))
  detects : (∀ χ ∈ oldRows s ∪ range q.1, (S ∩ hits χ).Finite) → BddAbove (Prod.fst '' S)

private theorem step {α : OmegaOne} (s : Iio α → Node)
    (ha : Suitable (ideal (oldRows s)) (oldSeq s))
    (hz : ∀ w ∈ oldSeq s, Tendsto w atTop (𝓝 0)) (z : ℕ → K) (S : Set I) :
    ∃ q, Stage z S s q := by
  classical
  have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
  let u := if Tendsto z atTop (𝓝 0) then z else 0
  have hu : Tendsto u atTop (𝓝 0) := by
    unfold u
    split
    · assumption
    exact tendsto_const_nhds
  have hc : (oldSeq s).Countable := countable_range _
  obtain ⟨D, g, hd, had, hg, hs⟩ := SequentialMasks.thin ha hc hz u hu
  obtain ⟨χ, hχ, hr, hdet⟩ := detect ha hc hz S
  obtain ⟨e, he⟩ := (hd.insert χ).exists_eq_range (insert_nonempty _ _)
  have ht : Tendsto g atTop atTop := tendsto_atTop_mono hg tendsto_id
  refine ⟨(e, u ∘ g), fun h ↦ ⟨g, ht, by simp [u, h]⟩, hu.comp ht, ?_, ?_, ?_⟩
  · intro n
    have hn : e n ∈ insert χ D := by rw [he]; exact mem_range_self _
    rcases hn with hn | hn
    · change admits _ (e n)
      rw [show e n = χ from hn]
      exact ⟨hχ,hr⟩
    exact had _ hn
  · exact enlarge_suitable (union_subset_union_right _ (he ▸ subset_insert χ D)) hs
  · intro h
    have hx : χ ∈ range e := by rw [← he]; exact mem_insert _ _
    exact bounded (hdet (h χ (.inr hx))) (fun a ha ↦ h a (.inl ha))

private theorem recursion (z : OmegaOne → ℕ → K) (S : OmegaOne → Set I) :
    ∃ p : OmegaOne → Node, ∀ α, Stage (z α) (S α) (α := α) (fun i ↦ p i.val) (p α) := by
  classical
  let Valid {α : OmegaOne} (s : Iio α → Node) :=
    Suitable (ideal (oldRows s)) (oldSeq s) ∧ ∀ w ∈ oldSeq s, Tendsto w atTop (𝓝 0)
  have ex (α : OmegaOne) (s : Iio α → Node) :
      ∃ q, Valid s → Stage (z α) (S α) s q := by
    by_cases h : Valid s
    · obtain ⟨q, hq⟩ := step s h.1 h.2 (z α) (S α)
      exact ⟨q, fun _ ↦ hq⟩
    exact ⟨0, fun hv ↦ (h hv).elim⟩
  obtain ⟨p, hp⟩ := select (E := Node) (fun α s q ↦ Valid s → Stage (z α) (S α) s q) ex
  refine ⟨p, fun α ↦ ?_⟩
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    let t (β : OmegaOne) (i : Iio β) := p i.val
    refine hp α ⟨?_, ?_⟩
    · intro B hb hf
      by_cases h : B.Nonempty
      swap
      · exact suitable_empty _ B (fun x hx ↦ (h ⟨x, hx⟩).elim) hf
      choose i hi using fun w : B ↦ hb w.property
      have : Finite B := hf.to_subtype
      let _ := Fintype.ofFinite B
      obtain ⟨u, hu⟩ := h
      obtain ⟨w, _, hm⟩ := Finset.univ.exists_max_image i ⟨⟨u, hu⟩, Finset.mem_univ _⟩
      have hsub : oldRows (t (i w)) ∪ range (p (i w)).1 ⊆ oldRows (t α) := by
        rintro χ (hc | hc)
        · obtain ⟨j, hj⟩ := mem_iUnion.mp hc
          exact mem_iUnion.mpr ⟨⟨j.val,
            lt_trans (show j.val < (i w).val from j.property) (i w).property⟩, hj⟩
        exact mem_iUnion.mpr ⟨i w, hc⟩
      refine enlarge_suitable hsub (ih (i w) (i w).property).suitable B ?_ hf
      intro x hx
      let v : B := ⟨x,hx⟩
      rcases (hm v (Finset.mem_univ _)).eq_or_lt with he | hl
      · exact .inl ((hi v).symm.trans (congrArg (fun b ↦ (p b.val).2) he))
      exact .inr ⟨⟨(i v).val, hl⟩, hi v⟩
    · rintro _ ⟨i, rfl⟩
      exact (ih i i.property).null

/-- Under CH a family can meet all the convergence and detection requirements. -/
theorem exists_good (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) : ∃ χ, Good χ := by
  have hΩ : #OmegaOne = 𝔠 := by simp [OmegaOne, hCH]
  have hc : #((ℕ → K) × Set I) ≤ #OmegaOne := by
    simp [I, K, F, hΩ, mk_prod, ZMod.card, mul_eq_self aleph0_le_continuum]
  obtain ⟨e⟩ := hc
  let b : OmegaOne → (ℕ → K) × Set I := invFun e
  have hb : Surjective b := invFun_surjective e.injective
  obtain ⟨p, hp⟩ := recursion (Prod.fst ∘ b) (Prod.snd ∘ b)
  obtain ⟨a⟩ := Cardinal.eq.mp (show #OmegaOne = #(OmegaOne × ℕ) by
    simp [hΩ, mk_prod])
  let χ (i : OmegaOne) := (p (a i).1).1 (a i).2
  refine ⟨χ, fun i ↦ ((hp _).compatible _).2, ?_, ?_⟩
  · intro S hs
    obtain ⟨α, hα⟩ := hb (0,S)
    have h := (hp α).detects
    simp only [comp_apply, hα] at h
    have hm (β : OmegaOne) (n : ℕ) : (S ∩ hits ((p β).1 n)).Finite := by
      simpa only [χ, a.apply_symm_apply] using hs (a.symm (β,n))
    apply h
    rintro ξ (hc | ⟨n, rfl⟩)
    · obtain ⟨i, n, rfl⟩ := mem_iUnion.mp hc
      exact hm _ _
    exact hm _ _
  · intro z hz
    obtain ⟨α, hα⟩ := hb (z,∅)
    have h := (hp α).selected
    simp only [comp_apply, hα] at h
    obtain ⟨g, hg, he⟩ := h hz
    let E := a.symm '' (Iic α ×ˢ (univ : Set ℕ))
    refine ⟨g, E, hg, ((OmegaOne.countable_Iic α).prod countable_univ).image _, ?_⟩
    intro i hi
    have hlt : α < (a i).1 := lt_of_not_ge fun h ↦ hi ⟨a i, ⟨h, mem_univ _⟩, a.symm_apply_apply _⟩
    have hk := ((hp (a i).1).compatible (a i).2).1 _ ⟨⟨α,hlt⟩, rfl⟩
    simpa only [χ, he, comp_apply] using hk

end TopologyByExample.OpenProblems.Resolved.SequentialMasks
