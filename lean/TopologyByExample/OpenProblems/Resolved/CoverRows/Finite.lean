/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CoverRows.Tasks
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Finite data appear at a finite stage

Although the union support may be larger than every finite-stage support, each
request uses only finitely many labels, so is already available at a finite stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoverRows

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {f q t u A : ZFSet.{u}}

theorem Chain.fin_mem (h : Chain M f) (hq : q ∈ pool M)
    (hcov : ∀ x ∈ labels q, ∃ n : ℕ, x ∈ labels (apply f (zfNat n)))
    (hu : u ∈ finSubsetsIn M (bits (labels q))) :
    ∃ n : ℕ, ∀ k ≥ n, u ∈ finSubsetsIn M (bits (labels (apply f (zfNat k)))) := by
  have hm := bits_mem (labels_mem (obj hq))
  have hf := finite_of_mem_finSubsetsIn hm hu
  have ha : ∀ S : Set ZFSet.{u}, S.Finite → (∀ b ∈ S, b ∈ bits (labels q)) →
      ∃ n : ℕ, ∀ b ∈ S, b ∈ bits (labels (apply f (zfNat n))) := by
    intro S hs
    induction S, hs using Set.Finite.induction_on with
    | empty => exact fun _ ↦ ⟨0, fun _ h ↦ h.elim⟩
    | @insert b S _ _ ih =>
      intro hs
      obtain ⟨n, hn⟩ := ih fun _ hi ↦ hs _ (.inr hi)
      obtain ⟨j, hj, m, hm, rfl⟩ := mem_prod.mp (hs _ (.inl rfl))
      obtain ⟨k, hk⟩ := hcov _ hj
      refine ⟨max k n, fun i hi ↦ ?_⟩
      rcases hi with rfl | hi
      · exact pair_mem_bits.mpr ⟨(h.mono (le_max_left k n)).1 hk, hm⟩
      exact bits_mono (h.mono (le_max_right k n)).1 (hn _ hi)
  obtain ⟨n, hn⟩ := ha _ hf fun _ hi ↦ subset_of_mem_finSubsetsIn hm hu hi
  exact ⟨n, fun k hk ↦ mem_finSubsetsIn_of_finite (bits_mem (labels_mem (obj (h.in_pool k))))
    hf fun _ hi ↦ bits_mono (h.mono hk).1 (hn _ hi)⟩

theorem Chain.tasks_mem (h : Chain M f) (hq : q ∈ pool M)
    (hcov : ∀ x ∈ labels q, ∃ n : ℕ, x ∈ labels (apply f (zfNat n)))
    (ht : t ∈ tasks M (labels q)) : ∃ n : ℕ, t ∈ tasks M (labels (apply f (zfNat n))) := by
  obtain ⟨x, hx, y, hy, rfl⟩ := mem_prod.mp ht
  obtain ⟨d, hd, e, he, rfl⟩ := mem_prod.mp hy
  obtain ⟨s, hs, v, hv, rfl⟩ := mem_prod.mp he
  obtain ⟨i, hi⟩ := hcov _ hx
  obtain ⟨j, hj⟩ : ∃ j : ℕ, d ∈ insert (K M) (labels (apply f (zfNat j))) := by
    rcases mem_insert_iff.mp hd with rfl | hd
    · exact ⟨0, mem_insert _ _⟩
    obtain ⟨l, hl⟩ := hcov _ hd
    exact ⟨l, mem_insert_iff.mpr (.inr hl)⟩
  obtain ⟨k, hk⟩ := h.fin_mem hq hcov hs
  obtain ⟨l, hl⟩ := h.fin_mem hq hcov hv
  let n := max (max i j) (max k l)
  have hle := (h.mono (show j ≤ n by omega)).1
  exact ⟨n, pair_mem_prod.mpr ⟨(h.mono (show i ≤ n by omega)).1 hi, pair_mem_prod.mpr
      ⟨mem_insert_iff.mpr ((mem_insert_iff.mp hj).imp_right (hle ·)), pair_mem_prod.mpr
        ⟨hk n (by omega), hl n (by omega)⟩⟩⟩⟩

theorem sound_of_done (hq : q ∈ pool M)
    (h : ∀ t ∈ tasks M (labels q), ∃ u ∈ A, Done q t u) :
    ∀ x ∈ labels q, Sound M (labels q) x (row q x) A := by
  intro x hx
  constructor
  · obtain ⟨u, hu, hh⟩ := h (pair x (pair (K M) (pair ∅ ∅))) (pair_mem_prod.mpr
      ⟨hx, pair_mem_prod.mpr ⟨mem_insert _ _, empty_test (labels_mem (obj hq))⟩⟩)
    simp only [Done, left_pair, right_pair] at hh
    exact ⟨u, hu, hh.2 fun h ↦ mem_irrefl _ (h (sub hq hx))⟩
  intro d hd hdx e he
  obtain ⟨u, hu, hh⟩ := h (pair x (pair d e)) (pair_mem_prod.mpr
    ⟨hx, pair_mem_prod.mpr ⟨mem_insert_iff.mpr (.inr hd), he⟩⟩)
  simp only [Done, left_pair, right_pair] at hh
  exact ⟨u, hu, hh.1 hdx⟩

theorem promise (hq : q ∈ pool M) (ha : A ∈ M) (hs : A ⊆ tests M (labels q))
    (h : ∀ x ∈ labels q, Sound M (labels q) x (row q x) A) :
    ∃ p ∈ pool M, Extends p q ∧ A ∈ promises p := by
  have hm := obj hq
  have hD := promises_mem hm
  have hv := pack_mem (labels_mem hm) (mat_mem hm) (insert_mem ha hD)
    (show Valid M (labels q) (mat q) (insert A (promises q)) from
      ⟨zero_mem hq, sub hq, small hq, isCountableIn_insert ha hD (count hq), mat_sub hq,
        fun _ hx _ hj ↦ diag hq hx hj, fun C hc ↦ by
          rcases mem_insert_iff.mp hc with rfl | hc
          · exact ⟨hs, h⟩
          exact ⟨supported hq hc, fun _ hx ↦ sound hq hc hx⟩⟩)
  refine ⟨_, hv, ?_, by rw [promises_pack]; exact mem_insert _ _⟩
  simp only [Extends, labels_pack, promises_pack, row_pack]
  exact ⟨subset_rfl, fun _ h ↦ mem_insert_iff.mpr (.inr h), fun _ _ ↦ EqOn.refl _ _,
    fun _ _ _ _ _ _ h ↦ h⟩

end TopologyByExample.Forcing.CoverRows
