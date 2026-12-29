/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.VanDouwen.Base
import Mathlib.Tactic.DeriveCountable

/-!
# Compact sets from the selected sequences

Use finite unions and sums of singletons and convergent sequences. These
sets are compact in every group topology preserving those convergences.
We keep the intersections of these compact sets with the first array
confined to boundedly many rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.VanDouwen

open TopologicalSpace
open Cardinal hiding univ

/-- A family of sequences to keep convergent to zero. -/
abbrev Seqs := Set (ℕ → G)

/-- Expressions for the compact subsets used at a given step. -/
inductive Expr (J : Type)
  | pt (x : G)
  | seq (z : J)
  | pair (a b : Expr J)
  | sum (a b : Expr J)
  deriving Countable

/-- A compact set expression with sequences from the protected family. -/
abbrev Box (S : Seqs) := Expr S

variable {S T : Seqs}

/-- Evaluate the expression by adjoining limits, taking finite unions and adding sets. -/
def Expr.val : Box S → Set G
  | .pt x => {x}
  | .seq z => insert 0 (range z.val)
  | .pair a b => a.val ∪ b.val
  | .sum a b => {x | ∃ y ∈ a.val, ∃ z ∈ b.val, y + z = x}

theorem Expr.compact_in {t : TopologicalSpace G} (ht : @IsTopologicalAddGroup G t _)
    (hs : ∀ z ∈ S, Tendsto z atTop (@nhds G t 0)) (a : Box S) :
    @IsCompact G t a.val := by
  let _ := t
  induction a with
  | pt x => exact isCompact_singleton
  | seq z => exact (hs z.val z.property).isCompact_insert_range
  | pair a b ha hb => exact ha.union hb
  | sum a b ha hb =>
    have he : (a.sum b).val = (fun p : G × G ↦ p.1 + p.2) '' (a.val ×ˢ b.val) := by
      ext x
      constructor
      · rintro ⟨y,hy,z,hz,rfl⟩
        exact ⟨(y,z),⟨hy,hz⟩,rfl⟩
      · rintro ⟨⟨y,z⟩,⟨hy,hz⟩,rfl⟩
        exact ⟨y,hy,z,hz,rfl⟩
    rw [he]
    exact (ha.prod hb).image continuous_add

theorem Expr.mono (h : S ⊆ T) (a : Box S) : ∃ b : Box T, a.val = b.val := by
  induction a with
  | pt x => exact ⟨.pt x,rfl⟩
  | seq z => exact ⟨.seq ⟨z.val,h z.property⟩,rfl⟩
  | pair a b ha hb =>
    obtain ⟨c,hc⟩ := ha
    obtain ⟨d,hd⟩ := hb
    exact ⟨.pair c d,by rw [val,val,hc,hd]⟩
  | sum a b ha hb =>
    obtain ⟨c,hc⟩ := ha
    obtain ⟨d,hd⟩ := hb
    exact ⟨.sum c d,by simp only [val,hc,hd]⟩

/-- No compact expression contains first-array terms in unboundedly many rows. -/
def Bounded (S : Seqs) : Prop :=
  ∀ a : Box S, ∃ n, ∀ r ≥ n, ∀ k, u r k ∉ a.val

theorem Bounded.union {J : Type} [Nonempty J] (s : J → Seqs) (hd : Directed (· ⊆ ·) s)
    (h : ∀ j, Bounded (s j)) : Bounded (⋃ j, s j) := by
  intro a
  suffices ∃ j, ∃ b : Box (s j), a.val = b.val by
    obtain ⟨j,b,hb⟩ := this
    rw [hb]
    exact h j b
  induction a with
  | pt x => exact ⟨Classical.arbitrary J,.pt x,rfl⟩
  | seq z =>
    obtain ⟨j,hj⟩ := mem_iUnion.mp z.property
    exact ⟨j,.seq ⟨z.val,hj⟩,rfl⟩
  | pair a b ha hb =>
    obtain ⟨i,c,hc⟩ := ha
    obtain ⟨j,d,hd'⟩ := hb
    obtain ⟨k,hi,hj⟩ := hd i j
    obtain ⟨p,hp⟩ := c.mono hi
    obtain ⟨q,hq⟩ := d.mono hj
    exact ⟨k,.pair p q,by simp only [Expr.val,hc,hd',hp,hq]⟩
  | sum a b ha hb =>
    obtain ⟨i,c,hc⟩ := ha
    obtain ⟨j,d,hd'⟩ := hb
    obtain ⟨k,hi,hj⟩ := hd i j
    obtain ⟨p,hp⟩ := c.mono hi
    obtain ⟨q,hq⟩ := d.mono hj
    exact ⟨k,.sum p q,by simp only [Expr.val,hc,hd',hp,hq]⟩

theorem bounded_initial : Bounded (range u) := by
  intro a
  suffices ∃ n, ∀ r ≥ n, ∀ k, ∀ x ∈ a.val, x.val.1 (r,k) = 0 by
    obtain ⟨n,hn⟩ := this
    refine ⟨n,fun r hr k hk ↦ (show (1 : F) ≠ 0 from one_ne_zero) ?_⟩
    exact (u_coord r k).symm.trans (hn r hr k _ hk)
  induction a with
  | pt x =>
    obtain ⟨n,hn⟩ := (x.property.1.image Prod.fst).bddAbove
    refine ⟨n+1,fun r hr k y hy ↦ ?_⟩
    change y = x at hy
    subst y
    by_contra h
    exact Nat.not_succ_le_self n (hr.trans (hn ⟨(r,k),h,rfl⟩))
  | seq z =>
    obtain ⟨r,hr⟩ := z.property
    refine ⟨r+1,fun i hi k y hy ↦ ?_⟩
    rcases hy with rfl | ⟨m,rfl⟩
    · rfl
    rw [← hr]
    exact Pi.single_eq_of_ne (show (i,k) ≠ (r,m) from fun he ↦
      (Nat.ne_of_lt hi).symm (congrArg Prod.fst he)) _
  | pair a b ha hb =>
    obtain ⟨n,hn⟩ := ha
    obtain ⟨m,hm⟩ := hb
    exact ⟨max n m,fun r hr k x hx ↦ hx.elim (hn r (le_of_max_le_left hr) k x)
      (hm r (le_of_max_le_right hr) k x)⟩
  | sum a b ha hb =>
    obtain ⟨n,hn⟩ := ha
    obtain ⟨m,hm⟩ := hb
    refine ⟨max n m,fun r hr k x hx ↦ ?_⟩
    obtain ⟨y,hy,z,hz,rfl⟩ := hx
    exact (congrArg₂ (· + ·) (hn r (le_of_max_le_left hr) k y hy)
      (hm r (le_of_max_le_right hr) k z hz)).trans (zero_add _)

end TopologyByExample.OpenProblems.Resolved.VanDouwen
