/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module


public import TopologyByExample.OpenProblems.Solutions.TbeOp2703.Records

/-!
# A non-Baire product of hyperspace factors with an isolated alternative

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by
Claude agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2703

open Set Filter Topology TopologicalSpace Function

noncomputable section

open WijsmanBaire

/-- A component can contain a closed subset of the block or be inactive. -/
abbrev Entry (i : ℕ) := VietorisHyperspace (Block i) ⊕ Unit

private def allowed (i m : ℕ) (d : CTK) : Set (Entry i) :=
  Sum.inl '' recordSet i m d ∪ range Sum.inr

private theorem allowed_open (i m : ℕ) (d : CTK) : IsOpen (allowed i m d) :=
  (isOpenMap_inl _ (record_open i m d)).union isOpen_range_inr

private theorem can_adjust (i : ℕ) {W : Set (Entry i)} (ho : IsOpen W) (hne : W.Nonempty) :
    ∃ L : ℕ, ∀ m ≥ L, ∃ b : CTK, ∀ d > b, (W ∩ allowed i m d).Nonempty := by
  obtain ⟨v, hv⟩ := hne
  cases v with
  | inl F =>
    obtain ⟨L, hL⟩ := record_refine i (ho.preimage continuous_inl) ⟨F, hv⟩
    refine ⟨L, fun m hm ↦ ?_⟩
    obtain ⟨b, hb⟩ := hL m hm
    refine ⟨b, fun d hd ↦ ?_⟩
    obtain ⟨K, hk, hr⟩ := hb d hd
    exact ⟨.inl K, hk, Or.inl (mem_image_of_mem _ hr)⟩
  | inr v =>
    exact ⟨0, fun _ _ ↦ ⟨Classical.arbitrary CTK, fun _ _ ↦
      ⟨.inr v, hv, Or.inr (mem_range_self v)⟩⟩⟩

private def tests (n : ℕ) : Set (∀ i, Entry i) :=
  ⋃ m ≥ n, ⋃ d : CTK, (Finset.range (n + 1) : Set ℕ).pi (fun i ↦ allowed i m d)

private theorem tests_open (n : ℕ) : IsOpen (tests n) :=
  isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦
    isOpen_set_pi (Finset.finite_toSet _) (fun _ _ ↦ allowed_open ..)

private theorem tests_dense (n : ℕ) : Dense (tests n) := by
  classical
  rw [dense_iff_inter_open]
  intro U ho ⟨x, hx⟩
  obtain ⟨I, w, hw, hsub⟩ := isOpen_pi_iff.mp ho x hx
  let W (i : ℕ) : Set (Entry i) := if i ∈ I then w i else univ
  have wh (i : ℕ) : IsOpen (W i) ∧ x i ∈ W i := by
    by_cases hi : i ∈ I <;> simp [W, hi, hw]
  choose L hL using fun i ↦ can_adjust i (wh i).1 ⟨_, (wh i).2⟩
  let J := Finset.range (n + 1)
  let m := max n (J.sup L)
  have hm (i : ↥J) : L i ≤ m := (Finset.le_sup i.property).trans (le_max_right ..)
  choose b hb using fun i : ↥J ↦ hL i m (hm i)
  obtain ⟨d, hd⟩ := exists_gt_of_finite (finite_range b)
  choose y hy ha using fun i : ↥J ↦ hb i d (hd _ (mem_range_self i))
  let z (i : ℕ) : Entry i := if hi : i ∈ J then y ⟨i, hi⟩ else x i
  refine ⟨z, hsub (fun i hi ↦ ?_), mem_iUnion₂.mpr ⟨m, le_max_left ..,
    mem_iUnion.mpr ⟨d, fun i hi ↦ ?_⟩⟩⟩
  · have hz : z i ∈ W i := by
      by_cases hj : i ∈ J
      · simpa [z, hj] using hy ⟨i, hj⟩
      · simpa [z, hj] using (wh i).2
    simpa [W, show i ∈ I from hi] using hz
  · simpa [z, show i ∈ J from hi] using ha ⟨i, hi⟩

private def live (n : ℕ) : Set (∀ i, Entry i) :=
  ⋃ i ≥ n, (Function.eval i) ⁻¹' range Sum.inl

private theorem live_open (n : ℕ) : IsOpen (live n) :=
  isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ isOpen_range_inl.preimage (continuous_apply i)

private theorem live_dense (n : ℕ) : Dense (live n) := by
  classical
  rw [dense_iff_inter_open]
  intro U ho ⟨x, hx⟩
  obtain ⟨I, w, hw, hsub⟩ := isOpen_pi_iff.mp ho x hx
  let i := max n (I.sup id) + 1
  have hi : i ∉ I := fun h ↦ by have e := Finset.le_sup (f := id) h; dsimp [i] at *; omega
  let a := Classical.arbitrary (Block i)
  let F : VietorisHyperspace (Block i) := ⟨{a}, isClosed_singleton, singleton_nonempty a⟩
  refine ⟨Function.update x i (.inl F), hsub (fun j hj ↦ ?_),
    mem_iUnion₂.mpr ⟨i, by dsimp [i]; omega, F, by simp⟩⟩
  have ne : j ≠ i := fun e ↦ hi (e ▸ (show j ∈ I from hj))
  rw [Function.update_of_ne ne]
  exact (hw j hj).2

private theorem no_intersection (x : ∀ i, Entry i) (ht : ∀ n, x ∈ tests n)
    (hl : ∀ n, x ∈ live n) : False := by
  obtain ⟨j, _, F, hF⟩ := mem_iUnion₂.mp (hl 0)
  obtain ⟨a, ha⟩ := F.property.2
  obtain ⟨α, hα, hstar⟩ := block_star a
  obtain ⟨N, hN⟩ := tail_bounded hα
  obtain ⟨i, hi, E, hE⟩ := mem_iUnion₂.mp (hl N)
  obtain ⟨b, hb⟩ := E.property.2
  obtain ⟨β, hβ, hb'⟩ := block_star b
  have conv : IsStar (fOf b.val) α := by
    apply isStar_of_levels hstar
    intro k
    let n := max k (max i j)
    obtain ⟨m, hm, hd⟩ := mem_iUnion₂.mp (ht n)
    obtain ⟨d, hd⟩ := mem_iUnion.mp hd
    have pick {l : ℕ} (hle : l ≤ n) {G : VietorisHyperspace (Block l)}
        (hg : Sum.inl G = x l) : G ∈ recordSet l m d := by
      have h := hd l (Finset.mem_range.mpr (Nat.lt_succ_of_le hle))
      rw [← hg] at h
      simpa [allowed] using h
    have e₁ := pick ((le_max_right i j).trans (le_max_right ..)) hF a ha
    have e₂ := pick ((le_max_left i j).trans (le_max_right ..)) hE b hb
    exact ⟨m, (le_max_left ..).trans hm, e₁.1.trans e₂.1.symm,
      fun l h ↦ (e₁.2 l h).trans_le e₁.1.ge, fun l h ↦ (e₂.2 l h).trans_le e₂.1.ge⟩
  exact hN i hi (conv.unique hb' ▸ hβ)

/-- The countable product of the optional Vietoris factors is not Baire. -/
theorem not_baire_optional : ¬ BaireSpace (∀ i, Entry i) := by
  intro h
  have dense := dense_iInter_of_isOpen_nat (fun n ↦ (tests_open n).inter (live_open n))
    (fun n ↦ (tests_dense n).inter_of_isOpen_right (live_dense n) (live_open n))
  have : Nonempty (∀ i, Entry i) := ⟨fun _ ↦ .inr ()⟩
  obtain ⟨x, hx⟩ := dense.nonempty
  exact no_intersection x (fun n ↦ (mem_iInter.mp hx n).1) (fun n ↦ (mem_iInter.mp hx n).2)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2703

