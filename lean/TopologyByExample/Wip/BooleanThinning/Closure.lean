/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.BooleanThinning.Blocks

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

private theorem blocks_step (hδ : ℵ₀ ≤ δ) (hB : #B ≤ δ) (hsB : ∀ A ∈ B, A ⊆ Y)
    (hlocal : BlockBounds h R m B) (v : Set X) :
    ∃ t ⊆ Y, #t ≤ δ ∧ ∀ j, j.val < m → ∀ A ∈ B, v ⊆ A → #v < h.hi j →
      ∃ y ∈ A ∩ t, ∀ x ∈ v, R j x y := by
  let I (j : Fin n) := {A | A ∈ B ∧ j.val < m ∧ v ⊆ A ∧ #v < h.hi j}
  have H (j : Fin n) (a : I j) : ∃ y ∈ a.val, ∀ x ∈ v, R j x y :=
    hlocal j a.property.2.1 _ a.property.1 _ a.property.2.2.1 a.property.2.2.2
  choose f hf hf' using H
  have hsmall (j : Fin n) : #(range (f j)) ≤ δ :=
    mk_range_le.trans ((mk_le_mk_of_subset (show I j ⊆ B from fun _ ha ↦ ha.1)).trans hB)
  refine ⟨⋃ j, range (f j), iUnion_subset ?_, Size.finite hδ hsmall, ?_⟩
  · rintro j _ ⟨a, rfl⟩
    exact hsB _ a.property.1 (hf j a)
  · intro j hj A hA hsub hv
    let a : I j := ⟨A, hA, hj, hsub, hv⟩
    exact ⟨f j a, ⟨hf j a, mem_iUnion.mpr ⟨j, mem_range_self a⟩⟩, hf' j a⟩

/-- Close a stage, with a uniform size bound. The local bounds must survive
in the intersections with each old block. -/
theorem close_stage (hδ : δ.IsRegular) (hu : ℵ₀ < δ) (hp : δ ^< δ ≤ δ)
    (hs : s ⊆ Y) (hsize : #s ≤ δ) (hops : #ops ≤ δ) (hc : ClosedUnder ops Y)
    (hB : #B ≤ δ) (hsB : ∀ A ∈ B, A ⊆ Y) (hlocal : BlockBounds h R m B)
    (hhi : ∀ j, j.val < m → h.hi j ≤ δ) :
    ∃ Z ⊆ Y, #Z ≤ δ ∧ s ⊆ Z ∧ ClosedUnder ops Z ∧
      ∀ j, j.val < m → ∀ A ∈ B, Bounds (R j) (h.hi j) (A ∩ Z) (A ∩ Z) := by
  let P (v w : Set X) :=
    (∀ f ∈ ops, ∀ a : ℕ → X, (∀ k, a k ∈ v) → f a ∈ w) ∧
    ∀ j, j.val < m → ∀ A ∈ B, v ⊆ A → #v < h.hi j → ∃ y ∈ A ∩ w, ∀ x ∈ v, R j x y
  have mono : ∀ {a t u}, t ⊆ u → P a t → P a u := by
    intro a t u htu hP
    refine ⟨fun f hf b hb ↦ htu (hP.1 f hf b hb), ?_⟩
    intro j hj A hA ha hsmall
    obtain ⟨y, hy, hR⟩ := hP.2 j hj A hA ha hsmall
    exact ⟨y, ⟨hy.1, htu hy.2⟩, hR⟩
  have grow : ∀ a ⊆ Y, #a < δ → ∃ t ⊆ Y, #t ≤ δ ∧ P a t := by
    intro a ha hsmall
    obtain ⟨u, huY, huc, hop⟩ :=
      ops_step hu.le ((le_powerlt δ hu).trans hp) ha hsmall.le hops hc
    obtain ⟨v, hvY, hvc, hbd⟩ := blocks_step hu.le hB hsB hlocal a
    refine ⟨u ∪ v, union_subset huY hvY, Size.union hu.le huc hvc,
      fun f hf b hb ↦ Or.inl (hop f hf b hb), ?_⟩
    intro j hj A hA haA hcard
    obtain ⟨y, hy, hR⟩ := hbd j hj A hA haA hcard
    exact ⟨y, ⟨hy.1, Or.inr hy.2⟩, hR⟩
  obtain ⟨Z, hZY, hZ, hsZ, hcl⟩ := exists_closed hδ le_rfl hp hs hsize P mono grow
  refine ⟨Z, hZY, hZ, hsZ, ?_, ?_⟩
  · intro f hf a ha
    exact (hcl _ (range_subset_iff.mpr ha) ((mk_range_countable a).trans_lt hu)).1 f hf a
      (mem_range_self (f := a))
  · intro j hj A hA a ha hsmall
    exact (hcl a (ha.trans inter_subset_right) (hsmall.trans_le (hhi j hj))).2
      j hj A hA (ha.trans inter_subset_left) hsmall

end TopologyByExample.Forcing.Thinning
