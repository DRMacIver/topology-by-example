/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Decode

/-!
# Removing bounded quantification at the last level

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr Record Cardinal Order

variable {L A : Type} [LinearOrder L] {f : Table L} {a : A → L}
    {v p : List (A → Record L)} {b : A → Record L} {k : Tag}

/-- A proper initial segment only involves countably many top tags.
Each may be quantified over by using the earlier ordinal coordinates. -/
theorem Each.cut (hc : (Iic k).Countable)
    {R : A → Record L → Prop} (h : Each f a v R) (hp : p ⊆ v) (hb : AtLevel a k p b) :
    Reads (Before f a) v (fun i ↦ ∃ t ≤ b i, R i t) := by
  let S (i : A) (t : Record L) := ¬ b i < t ∧ R i t
  have hs : Each f a v S := by
    intro B g u y e hy
    have hh : Described (a ∘ g) u (b ∘ g) := .top (e.sub hp) (hb.reindex _)
    exact (hh.lt hy).neg.and (h g u y e hy)
  have h1 : Reads (Before f a) v (fun i ↦ ∃ t < mark (a i), S i t) :=
    read_exists (R := S) fun g u y e hy hl ↦ hs g u y e (.earlier hy hl)
  have : Countable (Iic k) := hc.to_subtype
  have h2 := read_some fun j : Iic k ↦ hs.read_tag j.val
  apply (h1.or h2).congr
  intro i
  constructor
  · rintro (⟨t, _, he, ht⟩ | ⟨_, t, _, _, he, ht⟩) <;> exact ⟨t, le_of_not_gt he, ht⟩
  rintro ⟨t, ht, hr⟩
  have he : S i t := ⟨ht.not_gt, hr⟩
  by_cases hl : t < mark (a i)
  · exact .inl ⟨t, hl, he⟩
  have heq : t.level = a i := by
    have h' : ¬ (b i).level < t.level := fun h ↦ ht.not_gt (lt_iff.mpr (.inl h))
    rw [hb.level] at h'
    exact (le_of_not_gt h').antisymm (le_of_not_gt (mt lt_mark_iff.mpr hl))
  have hk : t.tag ≤ k := le_of_not_gt fun hn ↦ ht.not_gt
    (lt_iff.mpr (.inr ⟨(hb.level i).trans heq.symm, .inl ((hb.tag i).trans_lt hn)⟩))
  exact .inr ⟨⟨_, hk⟩, t, heq, rfl, he⟩

variable [WellFoundedLT L]

/-- Every query over the closed segment ending at b translates into a query
over the levels strictly below that of b. Arguments and parameters on the
last level are specified by their tags and earlier ordinal coordinates. -/
theorem cut_query (hf : Complete f) (hc : (Iic k).Countable)
    (q : Query) (hp : p ⊆ v) (hb : AtLevel a k p b)
    {w : List (A → Record L)} (hw : DescribesList a v w) :
    Reads (Before f a) v (fun i ↦ q.eval (view f (Iic (b i))) (values w i)) := by
  induction q generalizing A with
  | relation j => exact hw.atomic_query hf j
  | less => exact hw.less
  | equal => exact hw.equal
  | name c => exact hw.name c
  | subst l _ ih =>
    apply (ih hp hb (hw.select l)).congr
    intro i
    rw [Query.eval]
    simp only [values, select_map]
  | neg _ ih => exact (ih hp hb hw).neg.congr fun _ ↦ by rw [Query.eval]
  | conj _ _ ih ih' => exact ((ih hp hb hw).and (ih' hp hb hw)).congr fun _ ↦ by rw [Query.eval]
  | any _ ih => exact (read_some fun j ↦ ih j hp hb hw).congr fun _ ↦ by rw [Query.eval]
  | ex q ih =>
    let R (i) (x) := q.eval (view f (Iic (b i))) (x :: values w i)
    have h : Each f a v R := by
      intro B g u x e hx
      apply (ih (e.sub hp) (hb.reindex g) (described_cons.mpr ⟨hx, hw.lift e⟩)).congr
      intro i
      rw [values_cons, values_map]
      rfl
    exact Each.cut hc h hp hb

end TopologyByExample.Approachability
