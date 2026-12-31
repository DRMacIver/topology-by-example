/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteRows.Compact
public import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.FiniteRows.Obstruction
import TopologyByExample.Theorems.NetworkHemicompact
import all TopologyByExample.Theorems.CoverGames

/-!
# Necessary row bounds from compact-cover selections

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRows

open CoverGames

universe u v w

variable {X : Type u} {I : Type v} [TopologicalSpace X] {p : X → I}

namespace Rows

/-- A k-Lindelöf space with finite row complements has countable rows. -/
theorem countable_row (h : Rows p) (hl : CountableSubcover .compact X) (i : I) :
    (p ⁻¹' {i}).Countable := by
  let D := p ⁻¹' {i}
  by_cases hd : D.Finite
  · exact hd.countable
  let U := {V : Set X | IsOpen V ∧ (V ∩ D).Finite}
  have hc : Covers .compact U := by
    intro K hk
    have hf : (p '' (D \ K)).Finite :=
      (finite_singleton i).subset (fun _ ⟨_, hx, he⟩ ↦ he ▸ hx.1)
    refine ⟨(D \ K)ᶜ, ⟨(h.closed hf).isOpen_compl, (h.row_finite hk i).subset ?_⟩, ?_⟩
    · rintro x ⟨hn, hx⟩
      exact ⟨by_contra fun hm ↦ hn ⟨hx, hm⟩, hx⟩
    · exact fun _ hx hn ↦ hn.2 hx
  obtain ⟨V, hv, -⟩ := hc _ isCompact_empty
  have hu : Legal .compact U := by
    refine ⟨⟨V, hv⟩, fun _ h ↦ h.1, fun _ h ↦ hd ?_, hc⟩
    simpa using h.2
  obtain ⟨A, ha, hcount, hcov⟩ := hl.out _ hu
  refine (hcount.biUnion fun W hw ↦ (ha hw).2.countable).mono ?_
  intro x hx
  obtain ⟨W, hw, hs⟩ := hcov _ (isCompact_singleton (x := x))
  exact mem_iUnion₂.mpr ⟨W, hw, hs rfl, hx⟩

private def marks {J : Type w} (e : J ↪ large p) (j : J) (n : ℕ) : X :=
  (Set.Infinite.natEmbedding (p ⁻¹' {(e j).val}) (e j).property n).val

omit [TopologicalSpace X] in
private theorem marks_label {J : Type w} (e : J ↪ large p) (j : J) (n : ℕ) :
    p (marks e j n) = (e j).val :=
  (Set.Infinite.natEmbedding (p ⁻¹' {(e j).val}) (e j).property n).property

private theorem tails {J : Type w} (h : Rows p) (e : J ↪ large p) (j : J) (n : ℕ) :
    IsClosed (marks e j '' Ici n) := by
  apply h.closed
  refine (finite_singleton (e j).val).subset ?_
  rintro _ ⟨_, ⟨m, -, rfl⟩, rfl⟩
  exact marks_label e j m

private theorem escape {J : Type w} (h : Rows p) (e : J ↪ large p)
    (K : Set X) (hk : IsCompact K) (j : J) : (marks e j ⁻¹' K).Finite := by
  have hi : Injective (marks e j) := fun _ _ he ↦
    (Set.Infinite.natEmbedding _ (e j).property).injective (Subtype.ext he)
  exact ((h.row_finite hk (e j).val).preimage hi.injOn).subset
    fun n hn ↦ ⟨hn, marks_label e j n⟩

private theorem fit {J : Type w} (h : Rows p) (e : J ↪ large p)
    (s : J → Set ℕ) (hf : ∀ j, (s j).Finite) :
    ∃ K : Set X, IsCompact K ∧ ∀ j, marks e j '' s j ⊆ K := by
  let K := ⋃ j, marks e j '' s j
  refine ⟨K, (h.compact_iff K).mpr (fun i ↦ ?_), fun j ↦ subset_iUnion (fun k ↦ marks e k '' s k) j⟩
  rcases (K ∩ p ⁻¹' {i}).eq_empty_or_nonempty with he | ⟨x, hx, hi⟩
  · rw [he]
    exact finite_empty
  obtain ⟨j, n, -, rfl⟩ := mem_iUnion.mp hx
  refine ((hf j).image (marks e j)).subset ?_
  rintro y ⟨hy, hi'⟩
  obtain ⟨k, m, hm, rfl⟩ := mem_iUnion.mp hy
  have he : k = j := e.injective (Subtype.ext ((marks_label e k m).symm.trans
    ((show p (marks e k m) = i from hi').trans
      ((show p (marks e j n) = i from hi).symm.trans (marks_label e j n)))))
  subst k
  exact mem_image_of_mem _ hm

/-- Only countably many rows may be infinite in a k-Lindelöf example. -/
theorem large_countable (h : Rows p) (hl : CountableSubcover .compact X) :
    (large p).Countable :=
  Set.countable_coe_iff.mp (countable_of_finite_selections hl (marks (Embedding.refl (large p)))
    (h.tails _) (h.escape _) (h.fit _))

/-- Only finitely many rows may be infinite in a k-Menger example. -/
theorem large_finite (h : Rows p) (hm : Wins .compact .fin .sequence X) :
    (large p).Finite := by
  by_contra hn
  let e := Set.Infinite.natEmbedding (large p) hn
  have hb : ∀ D : ℕ → Set X, (∀ j, (D j).Finite) → (∀ j, D j ⊆ p ⁻¹' {(e j).val}) →
      ∃ K : Set X, IsCompact K ∧ (⋃ j, D j) ⊆ K := by
    intro D hf hs
    refine ⟨⋃ j, D j, (h.compact_iff _).mpr fun i ↦ ?_, Subset.rfl⟩
    rcases ((⋃ j, D j) ∩ p ⁻¹' {i}).eq_empty_or_nonempty with he | ⟨x, hx, hi⟩
    · rw [he]
      exact finite_empty
    obtain ⟨j, hj⟩ := mem_iUnion.mp hx
    refine (hf j).subset ?_
    rintro y ⟨hy, hi'⟩
    obtain ⟨k, hk⟩ := mem_iUnion.mp hy
    have hky : p y = (e k).val := hs k hk
    have hjx : p x = (e j).val := hs j hj
    have hyi : p y = i := hi'
    have hxi : p x = i := hi
    have hkj : k = j := e.injective
      (Subtype.ext (hky.symm.trans (hyi.trans (hxi.symm.trans hjx))))
    exact hkj ▸ hk
  obtain ⟨j, C, hc, hs⟩ := compact_bound_of_finite_blocks hm _ hb
  have hj : ¬(p ⁻¹' {(e j).val}).Finite := (e j).property
  exact hj ((h.row_finite hc (e j).val).subset fun x hx ↦ ⟨hs hx, hx⟩)

end Rows

end TopologyByExample.FiniteRows
