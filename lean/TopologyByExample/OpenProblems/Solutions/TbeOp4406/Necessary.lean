/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module
public import TopologyByExample.OpenProblems.Solutions.RealPowerBasis
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Locally compact generators imply a small dominating family

The Lean proof in this file was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean; it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4406

open ArhangelskiiTkachenkoGroups1

/-- A pointwise dominating family indexed by the first uncountable cardinal. -/
def SmallDom : Prop :=
  ∃ b : (ℵ₁ : Cardinal.{0}).out → ℕ → ℕ, ∀ g : ℕ → ℕ, ∃ j, ∀ n, g n ≤ b j n

private theorem bounded_cover {I : Type} [Infinite I] (A : Set (SigmaProduct I ℝ 0))
    [LocallyCompactSpace A] :
    ∃ (J : Type) (_ : #J ≤ #I) (b : J → I → ℝ), ∀ x : A, ∃ j, ∀ i, |x.val.val i| ≤ b j i := by
  obtain ⟨B, base, size⟩ := RealPowerBasis.realPowerBasis I
  let f (a : A) := a.val.val
  have he : IsInducing (Subtype.val : SigmaProduct I ℝ 0 → I → ℝ) := ⟨rfl⟩
  have emb : IsInducing f := he.comp (show IsInducing (Subtype.val : A → _) from ⟨rfl⟩)
  let J := {V : B // IsCompact (closure (f ⁻¹' V.val))}
  have bounds (j : J) (i : I) : BddAbove
      ((fun a : A ↦ |f a i|) '' closure (f ⁻¹' j.val.val)) :=
    j.property.bddAbove_image (((continuous_apply i).comp emb.continuous).abs.continuousOn)
  choose b hb using bounds
  refine ⟨J, (mk_le_of_injective Subtype.val_injective).trans size, b, fun a ↦ ?_⟩
  obtain ⟨C, hc, ha⟩ := exists_compact_mem_nhds a
  obtain ⟨_, ⟨V, hV, rfl⟩, hav, hsub⟩ :=
    (emb.isTopologicalBasis base).mem_nhds_iff.mp ha
  let j : J := ⟨⟨V, hV⟩, hc.of_isClosed_subset isClosed_closure
    (closure_minimal hsub hc.isClosed)⟩
  exact ⟨j, fun i ↦ hb j i (mem_image_of_mem _ (subset_closure hav))⟩

/-- Restriction to countably many coordinates turns finite sums of compact-set bounds
into a dominating family for Baire space. -/
theorem necessary (h : At468SigmaProductRealsOmegaOneLocallyCompactGeneratingSubspace) :
    SmallDom := by
  classical
  let I := (ℵ₁ : Cardinal.{0}).out
  have size : #I = ℵ₁ := mk_out _
  have : Infinite I := aleph0_le_mk_iff.mp (size ▸ aleph0_lt_aleph_one.le)
  obtain ⟨A, _, gen⟩ := h I size
  obtain ⟨J, hJ, b, cover⟩ := bounded_cover A
  let e := Infinite.natEmbedding I
  let B (w : List J) (n : ℕ) := (w.map (fun j ↦ b j (e n))).sum
  let H : AddSubgroup (I → ℝ) := {
    carrier := {x | ∃ w, ∀ n, |x (e n)| ≤ B w n}
    zero_mem' := ⟨[], by simp [B]⟩
    neg_mem' := by rintro x ⟨w, hw⟩; exact ⟨w, by simpa using hw⟩
    add_mem' := by
      rintro x y ⟨u, hu⟩ ⟨v, hv⟩
      refine ⟨u ++ v, fun n ↦ ?_⟩
      simpa [B] using (abs_add_le (x (e n)) (y (e n))).trans (add_le_add (hu n) (hv n)) }
  have incl : ∀ a ∈ A, a.val ∈ H := by
    intro a ha
    obtain ⟨j, hj⟩ := cover ⟨a, ha⟩
    exact ⟨[j], fun n ↦ by simpa [B] using hj (e n)⟩
  have hj : #(List J) ≤ #I := (mk_list_le_max _).trans (max_le (aleph0_le_mk I) hJ)
  obtain ⟨key⟩ := hj
  let bound (i : I) (n : ℕ) := if h : ∃ w, key w = i then ⌈B h.choose n⌉₊ else 0
  refine ⟨bound, fun g ↦ ?_⟩
  let x (i : I) := if h : ∃ n, e n = i then (g h.choose : ℝ) else 0
  have hx (n : ℕ) : x (e n) = g n := by
    simp [x]
  have count : {i | x i ≠ 0}.Countable := (countable_range e).mono (by
    intro i hi
    by_contra hn
    exact hi (dite_eq_right hn))
  obtain ⟨w, hw⟩ := gen H incl ⟨x, count⟩
  refine ⟨key w, fun n ↦ ?_⟩
  have he : ∃ v, key v = key w := ⟨w, rfl⟩
  simp only [bound, dite_eq_left he, key.injective he.choose_spec]
  have hh := hw n
  change |x (e n)| ≤ B w n at hh
  rw [hx, abs_of_nonneg (Nat.cast_nonneg _)] at hh
  exact_mod_cast hh.trans (Nat.le_ceil _)

end TopologyByExample.OpenProblems.Solutions.TbeOp4406
