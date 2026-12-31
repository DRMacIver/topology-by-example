/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Limit

/-!
# A common lower bound for two chains

Two chains with identical labels at each stage can use one table, provided
they agree at every coordinate active on both sides. The same construction
also gives a lower bound for a single chain.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I J a b x y : ZFSet.{u}} {p q : ℕ → ZFSet.{u}}

theorem Coherent.restrict (he : Coherent a b) (ha : Below a x) (hb : Below b y) :
    Coherent x y := by
  intro α h h' i hi hi'
  exact (ha.agree α h i hi).trans ((he α (ha.length h) (hb.length h') i (ha.coords hi)
    (hb.coords hi')).trans (hb.agree α h' i hi').symm)

theorem Chain.cross (C : Chain V I J p) (D : Chain V I J q)
    (he : ∀ n, Coherent (p n) (q n)) (m n : ℕ) :
    Coherent (p m) (q n) :=
  (he (max m n)).restrict (C.below (le_max_left _ _)) (D.below (le_max_right _ _))

theorem Chain.coherent (C : Chain V I J p) (m n : ℕ) : Coherent (p m) (p n) :=
  C.cross C (fun _ _ _ _ _ _ _ ↦ rfl) m n

theorem Chain.common (C : Chain V I J p) (D : Chain V I J q) (H : Ideal V I J)
    (hl : ∀ n, len (p n) = len (q n)) (he : ∀ n, Coherent (p n) (q n)) :
    ∃ t, ∀ n, H.poset.Le t (p n) ∧ H.poset.Le t (q n) := by
  obtain ⟨A, ha, hac, ha'⟩ := C.range
  obtain ⟨B, hb, hbc, hb'⟩ := D.range
  have h (x : ZFSet.{u}) : x ∈ A ∪ B ↔ (∃ n, x = p n) ∨ ∃ n, x = q n :=
    ZFSet.mem_union.trans (or_congr (ha' x) (hb' x))
  have hs : History V I J (A ∪ B) := by
    refine ⟨union_mem ha hb, isCountableIn_union ha hb hac hbc, fun x hx ↦ ?_⟩
    rcases (h x).mp hx with ⟨n, rfl⟩ | ⟨n, rfl⟩
    exacts [C.valid n, D.valid n]
  obtain ⟨r, T⟩ := hs.table H fun x hx y hy ↦ by
    rcases (h x).mp hx with ⟨m, rfl⟩ | ⟨m, rfl⟩ <;>
      rcases (h y).mp hy with ⟨n, rfl⟩ | ⟨n, rfl⟩
    exacts [C.coherent m n, C.cross D he m n, (C.cross D he n m).symm, D.coherent m n]
  have hf (α) (hα : α ∈ len r) : ∃ n, α ∈ len (p n) := by
    rw [T.length] at hα
    obtain ⟨x, hx, hα⟩ := hs.mem_labels.mp hα
    rcases (h x).mp hx with ⟨n, rfl⟩ | ⟨n, rfl⟩
    · exact ⟨n, hα⟩
    exact ⟨n, (hl n).symm ▸ hα⟩
  have hp : Tracks V I J (A ∪ B) r p :=
    ⟨C, fun n ↦ (h _).mpr (.inl ⟨n, rfl⟩), hf⟩
  have hq : Tracks V I J (A ∪ B) r q := by
    refine ⟨D, fun n ↦ (h _).mpr (.inr ⟨n, rfl⟩), fun α hα ↦ ?_⟩
    obtain ⟨n, hα⟩ := hf _ hα
    exact ⟨n, hl n ▸ hα⟩
  have hr : ∃ t, ∀ x ∈ A ∪ B, H.poset.Le t x := by
    refine hs.finish H T ?_ ?_ ?_
    · intro i hi
      by_cases hh : i ∈ coords I (A ∪ B)
      · obtain ⟨x, hx, hh⟩ := (hs.mem_coords H.mem).mp hh
        rcases (h x).mp hx with ⟨n, rfl⟩ | ⟨n, rfl⟩
        exacts [hp.small T H hi hh, hq.small T H hi hh]
      exact T.inactive H.toSystem hi hh
    · intro x hx U hu α hα hn
      rcases (h x).mp hx with ⟨n, rfl⟩ | ⟨n, rfl⟩
      exacts [hp.avoids T hu hα hn, hq.avoids T hu hα hn]
    intro x hx P hP
    rcases (h x).mp hx with ⟨n, rfl⟩ | ⟨n, rfl⟩
    exacts [hp.retained T H hP, hq.retained T H hP]
  obtain ⟨t, ht⟩ := hr
  exact ⟨t, fun n ↦ ⟨ht _ (hp.member n), ht _ (hq.member n)⟩⟩

end TopologyByExample.Forcing.CompactPoints.Joint
