/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailPattern

/-!
# How many patterns can a set of coordinates distinguish?

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

variable {I : Type} [LinearOrder I] [WellFoundedLT I] {κ : Cardinal.{0}}
  {K : Set (WithTop I)}

/-- Tails cut down to a specified coordinate set. -/
def visible (K : Set (WithTop I)) := range (fun a : I ↦ tail a ∩ K)

theorem visible_le (hk : ℵ₀ ≤ κ) (hs : #K ≤ κ) : #(visible K) ≤ κ := by
  let d (i : K) := Ici i.val ∩ K
  have he : visible K ⊆ range d ∪ {{⊤} ∩ K} := by
    rintro _ ⟨a, rfl⟩
    let S : Set I := {i | a ≤ i ∧ (i : WithTop I) ∈ K}
    by_cases hn : S.Nonempty
    · left
      let m := wellFounded_lt.min S hn
      have hm : m ∈ S := wellFounded_lt.min_mem S hn
      refine ⟨⟨m, hm.2⟩, ?_⟩
      ext t
      change t ∈ Ici (m : WithTop I) ∩ K ↔ t ∈ tail a ∩ K
      cases t with
      | top => simp [top_mem_tail]
      | coe i =>
        rw [mem_inter_iff, mem_inter_iff, mem_Ici, mem_tail, WithTop.coe_le_coe]
        exact ⟨fun h ↦ ⟨hm.1.trans h.1, h.2⟩, fun h ↦
          ⟨le_of_not_gt (wellFounded_lt.not_lt_min S (show i ∈ S from h)), h.2⟩⟩
    right
    apply mem_singleton_iff.mpr
    ext t
    cases t with
    | top => simp [top_mem_tail]
    | coe i =>
      rw [mem_inter_iff, mem_tail, mem_inter_iff]
      exact iff_of_false (fun h ↦ hn ⟨i, h⟩) (fun h ↦ WithTop.coe_ne_top h.1)
  exact (mk_le_mk_of_subset he).trans ((mk_union_le _ _).trans
    ((add_le_add (mk_range_le.trans hs) ((countable_singleton _).le_aleph0.trans hk)).trans_eq
      (add_eq_self hk)))

omit [WellFoundedLT I] in
theorem trace_span : traces K ⊆ span (visible K) := by
  rintro _ ⟨x, rfl⟩
  obtain ⟨L, hL⟩ := x.mem
  change x.val ∩ K ∈ span (visible K)
  rw [← hL]
  clear hL
  induction L with
  | nil => rw [ThinBranch.add, empty_inter]; exact span_zero
  | cons t L ih =>
    obtain ⟨a, ha⟩ := t.mem
    rw [ThinBranch.add, ← ha]
    have he : (tail a ∆ ThinBranch.add L) ∩ K =
        (tail a ∩ K) ∆ (ThinBranch.add L ∩ K) := by
      ext i
      simp only [mem_symmDiff, mem_inter_iff]
      tauto
    rw [he]
    exact span_difference _ (span_contains (mem_range_self a)) _ ih

theorem pattern_le (hk : ℵ₀ ≤ κ) (hs : #K ≤ κ) : #(Pattern K) ≤ κ := by
  have hi : #(Pattern K) ≤ #(Row (span (visible K))) :=
    mk_le_of_injective (f := fun x ↦ (⟨x.val, trace_span x.mem⟩ : Row (span (visible K))))
      (fun _ _ h ↦ Row.ext (congrArg (fun y : Row (span (visible K)) ↦ y.val) h))
  have he : #(Row (visible K)) ≤ #(visible K) :=
    mk_le_of_injective (f := fun x ↦ (⟨x.val, x.mem⟩ : visible K))
      (fun _ _ h ↦ Row.ext (congrArg Subtype.val h))
  exact hi.trans (span_card.trans (max_le hk (he.trans (visible_le hk hs))))

theorem test_bound {Y : Type} (hk : ℵ₀ ≤ κ) (hs : #K ≤ κ) {f : Space I → Y}
    (he : ∀ x y, Agree x.val y.val K → f x = f y) : #(range f) ≤ κ := by
  choose u hu using onto K
  let g (t : Pattern K) : range f := ⟨f (u t), mem_range_self _⟩
  have hh : Function.Surjective g := by
    rintro ⟨_, x, rfl⟩
    exact ⟨pattern K x, Subtype.ext (he _ _ (pattern_eq.mp (hu _)))⟩
  exact (mk_le_of_surjective hh).trans (pattern_le hk hs)

end TopologyByExample.OrdinalTail
