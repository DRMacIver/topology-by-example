/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Thinning.Blocks
public import TopologyByExample.Forcing.Cichon.Thinning.Cofinal

/-!
# Choosing closed stages

Close a seed simultaneously under countable operations and under choosing
small-family bounds inside each of the old blocks. This is a direct closure
argument in place of elementary submodels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Cardinal Set

namespace TopologyByExample.Forcing.Thinning

variable {X : Type u} {δ : Cardinal.{u}} {Y s : Set X} {ops : Set ((ℕ → X) → X)}

private theorem ops_step (hδ : ℵ₀ ≤ δ) (hp : δ ^ ℵ₀ ≤ δ) (hs : s ⊆ Y) (hsize : #s ≤ δ)
    (hops : #ops ≤ δ) (hc : ClosedUnder ops Y) :
    ∃ t ⊆ Y, #t ≤ δ ∧ ∀ f ∈ ops, ∀ a : ℕ → X, (∀ k, a k ∈ s) → f a ∈ t := by
  let A (f : ops) := range fun a : ℕ → s ↦ f.val fun k ↦ (a k).val
  have hA (f : ops) : #(A f) ≤ δ := by
    refine mk_range_le.trans ?_
    rw [mk_arrow, lift_uzero, mk_nat, lift_aleph0]
    exact (power_le_power_right hsize).trans hp
  refine ⟨⋃ f, A f, iUnion_subset ?_, Size.indexed hδ hops hA, ?_⟩
  · rintro f _ ⟨a, rfl⟩
    exact hc _ f.property _ fun k ↦ hs (a k).property
  · intro f hf a ha
    exact mem_iUnion.mpr ⟨⟨f, hf⟩, fun k ↦ ⟨a k, ha k⟩, rfl⟩

private theorem mk_range_countable (a : ℕ → X) : #(range a) ≤ ℵ₀ := by
  have h := mk_range_le_lift (f := a)
  rwa [lift_uzero, mk_nat, lift_aleph0] at h

/-- At the final step, closure under countable operations suffices, even if
the desired size `δ` is singular. -/
theorem ClosedUnder.shrink (hc : ClosedUnder ops Y) (hs : s ⊆ Y) (hsize : #s ≤ δ)
    (hops : #ops ≤ δ) (hδ : ℵ₀ < δ) (hp : δ ^ ℵ₀ ≤ δ) :
    ∃ Z ⊆ Y, #Z ≤ δ ∧ s ⊆ Z ∧ ClosedUnder ops Z := by
  let P (v w : Set X) := ∀ f ∈ ops, ∀ a : ℕ → X, (∀ k, a k ∈ v) → f a ∈ w
  have hle : ℵ₁ ≤ δ := by rw [← succ_aleph0]; exact Order.succ_le_of_lt hδ
  have hpow : δ ^< ℵ₁ ≤ δ := by
    rwa [← succ_aleph0, powerlt_succ (aleph0_pos.trans hδ).ne']
  obtain ⟨Z, hZY, hZ, hsZ, hcl⟩ := exists_closed isRegular_aleph_one hle hpow hs hsize P
    (fun h hP f hf a ha ↦ h (hP f hf a ha))
    (fun _ ht hsmall ↦ ops_step hδ.le hp ht (hsmall.le.trans hle) hops hc)
  refine ⟨Z, hZY, hZ, hsZ, fun f hf a ha ↦ ?_⟩
  have hω : ℵ₀ < ℵ₁ := by rw [← succ_aleph0]; exact Order.lt_succ _
  exact hcl _ (range_subset_iff.mpr ha) ((mk_range_countable a).trans_lt hω)
    f hf a (mem_range_self (f := a))

variable {n m : ℕ} {p : Targets.{u} n} {h : Heights p} {R : Fin n → X → X → Prop}
  {B : Set (Set X)}

private theorem block_step {κ : Cardinal.{u}} {r : X → X → Prop}
    (hδ : δ.IsRegular) (hB : #B ≤ δ) (hsB : ∀ A ∈ B, A ⊆ Y)
    (hlocal : ∀ A ∈ B, Bounds r κ A A) (hκ : κ ≤ δ) (hp : κ = δ ∨ δ ^< κ ≤ δ)
    {v : Set X} (hv : #v ≤ δ) :
    ∃ t ⊆ Y, #t ≤ δ ∧ ∀ A ∈ B, ∀ a ⊆ A ∩ v, #a < κ →
      ∃ y ∈ A ∩ t, ∀ x ∈ a, r x y := by
  obtain ⟨T, hT, hsmall, hcov⟩ := small_cover hδ hκ hp hv
  have H (A : B) (s : T) : ∃ y ∈ A.val, ∀ x ∈ A.val ∩ s.val, r x y :=
    hlocal _ A.property _ inter_subset_left
      ((mk_le_mk_of_subset inter_subset_right).trans_lt (hsmall _ s.property))
  choose f hf hf' using H
  refine ⟨⋃ A, range (f A), iUnion_subset ?_,
    Size.indexed hδ.aleph0_le hB (fun _ => mk_range_le.trans hT), ?_⟩
  · rintro A _ ⟨s, rfl⟩
    exact hsB _ A.property (hf A s)
  · intro A hA a ha h
    obtain ⟨s, hs, has⟩ := hcov a (ha.trans inter_subset_right) h
    exact ⟨f ⟨A, hA⟩ ⟨s, hs⟩,
      ⟨hf ⟨A, hA⟩ ⟨s, hs⟩, mem_iUnion.mpr ⟨⟨A, hA⟩, mem_range_self _⟩⟩,
      fun x hx => hf' ⟨A, hA⟩ ⟨s, hs⟩ x ⟨(ha hx).1, has hx⟩⟩

private theorem blocks_step (hδ : δ.IsRegular) (hB : #B ≤ δ) (hsB : ∀ A ∈ B, A ⊆ Y)
    (hlocal : BlockBounds h R m B)
    (hhi : ∀ j, j.val < m → h.hi j ≤ δ)
    (hp : ∀ j, j.val < m → h.hi j = δ ∨ δ ^< h.hi j ≤ δ)
    {v : Set X} (hv : #v ≤ δ) :
    ∃ t ⊆ Y, #t ≤ δ ∧ ∀ j, j.val < m → ∀ A ∈ B, ∀ a ⊆ A ∩ v, #a < h.hi j →
      ∃ y ∈ A ∩ t, ∀ x ∈ a, R j x y := by
  let I := {j : Fin n // j.val < m}
  choose f hf hsmall hbound using fun j : I =>
    block_step hδ hB hsB (hlocal j.val j.property) (hhi j.val j.property) (hp j.val j.property) hv
  refine ⟨⋃ j, f j, iUnion_subset hf, Size.finite hδ.aleph0_le hsmall, ?_⟩
  intro j hj A hA a ha h
  obtain ⟨y, hy, hR⟩ := hbound ⟨j, hj⟩ A hA a ha h
  exact ⟨y, ⟨hy.1, mem_iUnion.mpr ⟨⟨j, hj⟩, hy.2⟩⟩, hR⟩

/-- Close a stage under all countable operations and retain local bounds
in its intersections with every old block. In the case `h.hi j = δ` only a
cofinal family of small sets enters each step. -/
theorem close_stage (hδ : δ.IsRegular) (hu : ℵ₀ < δ) (hp : δ ^ ℵ₀ ≤ δ)
    (hs : s ⊆ Y) (hsize : #s ≤ δ) (hops : #ops ≤ δ) (hc : ClosedUnder ops Y)
    (hB : #B ≤ δ) (hsB : ∀ A ∈ B, A ⊆ Y) (hlocal : BlockBounds h R m B)
    (hhi : ∀ j, j.val < m → h.hi j ≤ δ)
    (hpow : ∀ j, j.val < m → h.hi j = δ ∨ δ ^< h.hi j ≤ δ) :
    ∃ Z ⊆ Y, #Z ≤ δ ∧ s ⊆ Z ∧ ClosedUnder ops Z ∧
      ∀ j, j.val < m → ∀ A ∈ B, Bounds (R j) (h.hi j) (A ∩ Z) (A ∩ Z) := by
  let P (v w : Set X) := s ⊆ w ∧
    (∀ f ∈ ops, ∀ a : ℕ → X, (∀ k, a k ∈ v) → f a ∈ w) ∧
    ∀ j, j.val < m → ∀ A ∈ B, Bounds (R j) (h.hi j) (A ∩ v) (A ∩ w)
  have grow : ∀ a ⊆ Y, #a ≤ δ → ∃ t ⊆ Y, #t ≤ δ ∧ a ⊆ t ∧ P a t := by
    intro a ha hsmall
    obtain ⟨u, huY, huc, hop⟩ := ops_step hu.le hp ha hsmall hops hc
    obtain ⟨v, hvY, hvc, hbd⟩ := blocks_step hδ hB hsB hlocal hhi hpow hsmall
    refine ⟨a ∪ s ∪ (u ∪ v), union_subset (union_subset ha hs) (union_subset huY hvY),
      Size.union hu.le (Size.union hu.le hsmall hsize) (Size.union hu.le huc hvc),
      fun _ hx => Or.inl (Or.inl hx), fun _ hx => Or.inl (Or.inr hx),
      fun f hf b hb => Or.inr (Or.inl (hop f hf b hb)), ?_⟩
    intro j hj A hA t ht ht'
    obtain ⟨y, hy, hR⟩ := hbd j hj A hA t ht ht'
    exact ⟨y, ⟨hy.1, Or.inr (Or.inr hy.2)⟩, hR⟩
  obtain ⟨c, hcl⟩ := exists_chain hδ.aleph0_le le_rfl P grow
  obtain ⟨i⟩ := Ordinal.nonempty_toType_iff.mpr hδ.ord_pos.ne'
  refine ⟨⋃ j, c j, iUnion_subset fun j => (hcl j).1,
    Size.indexed hu.le (mk_ord_toType δ).le (fun j => (hcl j).2.1),
    (hcl i).2.2.2.1.trans (subset_iUnion c i), ?_, ?_⟩
  · intro f hf a ha
    obtain ⟨k, hk⟩ := subset_before hδ (range_subset_iff.mpr ha)
      ((mk_range_countable a).trans_lt hu)
    exact mem_iUnion.mpr ⟨k, (hcl k).2.2.2.2.1 f hf a fun n => hk (mem_range_self n)⟩
  · intro j hj A hA a ha hsmall
    obtain ⟨k, hk⟩ := subset_before hδ (ha.trans inter_subset_right)
      (hsmall.trans_le (hhi j hj))
    obtain ⟨y, hy, hR⟩ := (hcl k).2.2.2.2.2 j hj A hA a
      (subset_inter (ha.trans inter_subset_left) hk) hsmall
    exact ⟨y, ⟨hy.1, mem_iUnion.mpr ⟨k, hy.2⟩⟩, hR⟩

end TopologyByExample.Forcing.Thinning
