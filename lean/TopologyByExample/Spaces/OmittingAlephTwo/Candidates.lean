/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmittingAlephTwo.Active

/-!
# Coding large families of prospective limit points

A limit branch codes all earlier restrictions of the family. It uses a high rank,
which allows recursion on the active rows, and one extra bit at each stage, which
provides the required number of distinct limits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.OmittingAlephTwo

/-- Beyond some stage equality of the restrictions of two fixed branches forces equality. -/
theorem eventually_eq (x y : Branch) : ∃ b, ∀ a, b < a → cut a x = cut a y → x = y := by
  by_cases h : x.2 = y.2
  · exact ⟨x.1, fun _ _ he ↦ Prod.ext (cut_iff.mp he).1 h⟩
  obtain ⟨b, hb⟩ := Function.ne_iff.mp h
  exact ⟨b, fun _ ha he ↦ (hb ((cut_iff.mp he).2 _ ha)).elim⟩

namespace Coding

/-- A proposed limit point of an injective family of `ℵ₁` branches. -/
structure Candidate (C : Coding) (x : Branch) (F : Idx → Branch) : Prop where
  /-- The source branches have smaller rank. -/
  rank : ∀ i, (F i).1 < x.1
  /-- The rank suffices to distinguish the source branches. -/
  distinct : Injective (cut x.1 ∘ F)
  /-- The coordinates encode successive restrictions of the source. -/
  decode : ∀ a, (C.read (x.2 a)).1 = C.num a ∘ F
  /-- The code also bounds the source coordinates and their numbers. -/
  bounds : ∀ a i, max ((F i).2 a) (C.num a (F i)) < x.2 a

variable {C : Coding} {d : Stage} {x y : Branch} {F G : Idx → Branch}

/-- Every sequence of free bits can be included in such a code. -/
theorem exists_candidate (C : Coding) (hF : Injective F) (v : Stage → Bool) :
    ∃ x, C.Candidate x F ∧ ∀ a, (C.read (x.2 a)).2 = v a := by
  choose b hb using eventually_eq
  obtain ⟨r, hr⟩ := stage_bound (mk_prod_one mk_idx.le mk_idx.le) fun p ↦
    max (F p.1).1 (b (F p.1) (F p.2))
  have step (a : Stage) : ∃ c, (∀ i, max ((F i).2 a) (C.num a (F i)) < c) ∧
      C.read c = (C.num a ∘ F, v a) := by
    obtain ⟨t, ht⟩ := stage_bound mk_idx.le fun i ↦ max ((F i).2 a) (C.num a (F i))
    obtain ⟨c, hc, h⟩ := C.high (C.num a ∘ F, v a) t
    exact ⟨c, fun i ↦ (ht i).trans hc, h⟩
  choose f hf he using step
  refine ⟨(r, f), ⟨fun i ↦ (max_lt_iff.mp (hr (i, i))).1, ?_, fun a ↦ ?_, hf⟩, fun a ↦ ?_⟩
  · intro i j hij
    exact hF (hb _ _ _ (max_lt_iff.mp (hr (i, j))).2 hij)
  · exact congrArg Prod.fst (he a)
  · exact congrArg Prod.snd (he a)

theorem mk_candidates (C : Coding) (hF : Injective F) :
    2 ^ aleph 2 ≤ #{x | C.Candidate x F} := by
  choose f hf he using C.exists_candidate hF
  have hi : Injective (fun v ↦ (⟨f v, hf v⟩ : {x | C.Candidate x F})) := by
    intro v w h
    have ht : f v = f w := congrArg Subtype.val h
    funext a
    rw [← he v a, ← he w a, ht]
  simpa only [mk_arrow, lift_id, mk_bool, mk_stage] using mk_le_of_injective hi

theorem Candidate.active (h : C.Candidate x F) (hx : C.Active d x) (i : Idx) :
    C.Active d (F i) :=
  ⟨hx.ladder, (h.rank i).trans hx.rank,
    fun a ha ↦ (max_lt_iff.mp (h.bounds a i)).1.trans (hx.value a ha),
    fun a ha ↦ (max_lt_iff.mp (h.bounds a i)).2.trans (hx.value a ha)⟩

theorem Candidate.inj (h : C.Candidate x F) (hx : C.Active d x) : Injective (cut d ∘ F) :=
  fun _ _ he ↦ h.distinct (cut_mono hx.rank.le he)

/-- The active restriction of a proposed limit determines the active source restrictions. -/
theorem Candidate.same (h : C.Candidate x F) (k : C.Candidate y G) (hx : C.Active d x)
    (he : cut d x = cut d y) (i : Idx) : cut d (F i) = cut d (G i) := by
  have hs (a) (ha : a < d) : cut a (F i) = cut a (G i) := by
    apply (C.num_eq _ _ _).mp
    exact congrFun ((h.decode a).symm.trans (by
      rw [(cut_iff.mp he).2 a ha, k.decode a])) i
  refine cut_iff.mpr ⟨(cut_iff.mp (hs _ hx.rank)).1, fun b hb ↦ ?_⟩
  obtain ⟨u, hu, hv⟩ := hx.ladder
  obtain ⟨n, hn⟩ := hv b hb
  exact (cut_iff.mp (hs _ (hu n))).2 _ hn

end Coding

end TopologyByExample.OmittingAlephTwo
