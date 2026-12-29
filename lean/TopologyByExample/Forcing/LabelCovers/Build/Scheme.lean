/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Build.Schedule

/-!
# The distinguished codes

Remove finitely many later sets from a distinguished code in increasing order.
The positive remainder at each step is protected by one of the reservations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Build

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {c r a F : ZFSet.{u}}

/-- The two properties of the list before passing to an algebra of actual sets. -/
structure Scheme (V : Set ZFSet.{u}) [TransitiveModel V] (r : ZFSet.{u}) : Prop where
  /-- The list belongs to the model. -/
  mem : r ∈ V
  /-- Its entries are codes. -/
  func : ZFSet.IsFunc (aleph1In V) (codes V) r
  /-- Every request is met eventually. -/
  late : ∀ f ∈ jobs V, ∃ b ∈ aleph1In V, ∀ d ∈ aleph1In V, d ∉ b → Escapes f (apply r d)
  /-- Removing finitely many later entries leaves a non-null part. -/
  free : ∀ i ∈ aleph1In V, ∀ F ∈ finSubsetsIn V (aleph1In V), (∀ j ∈ F, i ∈ j) →
    ¬ Null (apply r i \ join r F)

theorem Scheme.code (h : Scheme V r) (ha : a ∈ aleph1In V) : Code V (apply r a) :=
  mem_codes.mp (apply_mem_codomain h.func ha)

private theorem cut_join (hr : ZFSet.IsFunc (aleph1In V) (codes V) r) (ha : a ∈ aleph1In V)
    (hs : F ⊆ a) : join (restrict r a) F = join r F := by
  ext s
  rw [join, join, ZFSet.mem_sep, ZFSet.mem_sep]
  exact and_congr_right fun _ ↦ exists_congr fun i ↦ and_congr_right fun hi ↦ by
    rw [apply_restrict (isFunction_of_isFunc hr)
      ((dom_eq_of_isFunc hr).symm ▸ isOrdinal_aleph1In.subset_of_mem ha (hs hi)) (hs hi)]

private theorem remove_last (hr : ZFSet.IsFunc (aleph1In V) (codes V) r)
    (h : ∀ a ∈ aleph1In V, Step V c a (restrict r a) (apply r a)) :
    ∀ a : ZFSet.{u}, a ⊆ aleph1In V → ∀ i ∈ a, ∀ F ∈ finSubsetsIn V (aleph1In V),
      F ⊆ a → (∀ j ∈ F, i ∈ j) → ¬ Null (apply r i \ join r F) := by
  intro a
  refine ZFSet.inductionOn a fun a ih ha i hi F hF hs ht hn ↦ ?_
  by_cases he : {j | j ∈ F}.Nonempty
  · have hv := finite_of_mem_finSubsetsIn aleph1In_mem hF
    obtain ⟨j, hj, hmax⟩ := hv.toFinset.exists_max_image ZFSet.rank
      (hv.toFinset_nonempty.mpr he)
    simp only [Set.Finite.mem_toFinset] at hj hmax
    have hj' := ha (hs hj)
    have hg : F ∩ j ⊆ F := fun _ hx ↦ (ZFSet.mem_inter.mp hx).1
    have hf : F ∩ j ⊆ j := fun _ hx ↦ (ZFSet.mem_inter.mp hx).2
    have hfg := mem_finSubsetsIn_of_subset aleph1In_mem hF hg
    have hi' := ht j hj
    have h₁ := ih _ (hs hj) (isOrdinal_aleph1In.subset_of_mem hj') i hi' _ hfg hf
      (fun l hl ↦ ht l (hg hl))
    have h₂ := (h _ hj').2.2 i hi' _ hfg hf
    rw [cut_join hr hj' hf, apply_restrict (isFunction_of_isFunc hr)
      ((dom_eq_of_isFunc hr).symm ▸ ha hi) hi'] at h₂
    refine h₂ h₁ (hn.mono fun s hx ↦ ?_)
    obtain ⟨h', hjm⟩ := ZFSet.mem_sdiff.mp hx
    obtain ⟨hi'', hnone⟩ := ZFSet.mem_sdiff.mp h'
    refine ZFSet.mem_sdiff.mpr ⟨hi'', fun hh ↦ ?_⟩
    obtain ⟨hb, l, hl, he⟩ := ZFSet.mem_sep.mp hh
    rcases (isOrdinal_aleph1In.mem (ha (hs hl))).mem_trichotomous
        (isOrdinal_aleph1In.mem hj') with hlt | rfl | hlt
    · exact hnone (ZFSet.mem_sep.mpr ⟨hb, l, ZFSet.mem_inter.mpr ⟨hl, hlt⟩, he⟩)
    · exact hjm he
    exact (hmax l hl).not_gt (ZFSet.rank_lt_of_mem hlt)
  refine (h _ (ha hi)).1 (hn.mono fun s hx ↦ ZFSet.mem_sdiff.mpr ⟨hx, fun hj ↦ ?_⟩)
  obtain ⟨_, j, hj, _⟩ := ZFSet.mem_sep.mp hj
  exact he ⟨j, hj⟩

theorem exists_scheme (h : CHIn V) : ∃ r, Scheme V r := by
  obtain ⟨c, _, hi, r, hr, he⟩ := schedule h
  obtain ⟨hm, hf⟩ := (mem_funsIn aleph1In_mem codes_mem).mp hr
  refine ⟨r, hm, hf, fun f hj ↦ ?_, fun i h F hF ↦
    remove_last hf he _ (fun _ h ↦ h) i h F hF (subset_of_mem_finSubsetsIn aleph1In_mem hF)⟩
  have hb := apply_mem_codomain hi.1 hj
  refine ⟨_, succ_mem_aleph1 hb, fun d hd hn ↦ (he d hd).2.1 f hj ?_⟩
  rcases (isOrdinal_aleph1In.mem hb).mem_trichotomous (isOrdinal_aleph1In.mem hd)
    with h | h | h
  · exact h
  · exact (hn (ZFSet.mem_insert_iff.mpr (.inl h.symm))).elim
  exact (hn (ZFSet.mem_insert_of_mem _ h)).elim

end TopologyByExample.Forcing.LabelCovers.Build
