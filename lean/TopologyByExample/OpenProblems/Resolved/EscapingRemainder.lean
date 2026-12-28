/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.EscapingRows
import Mathlib.Tactic.Choose

/-!
# A sequence escaping the remainder

Let Y be a σ-para-Lindelöf subspace of a compact Hausdorff space K
missing a point z. Refine the cover of Y by traces of open sets whose
closures miss z. If every layer has only countably many nonempty sets,
a countable subcover gives a sequence of neighbourhoods of z escaping Y.
Otherwise use the Burke–Davis recursion in `EscapingRows`.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.GroupRemainders

open QagtPartQ2

variable {K Y : Type} [TopologicalSpace K] [TopologicalSpace Y]

/-- Each point of the image has a neighbourhood missing all sufficiently late terms. -/
def Escapes (e : Y → K) (O : ℕ → Set K) : Prop :=
  (∀ n, IsOpen (O n) ∧ (O n).Nonempty) ∧
    ∀ y, ∃ U, IsOpen U ∧ e y ∈ U ∧ ∀ᶠ n in atTop, Disjoint U (O n)

private theorem lift_open {e : Y → K} (he : IsEmbedding e) (hd : Dense (range e))
    {G : ℕ → Set Y} (ho : ∀ n, IsOpen (G n) ∧ (G n).Nonempty)
    (hg : ∀ y, ∃ U, IsOpen U ∧ y ∈ U ∧ ∀ᶠ n in atTop, Disjoint U (G n)) :
    ∃ O, Escapes e O := by
  choose O hO hG using fun n ↦ he.isInducing.isOpen_iff.mp (ho n).1
  refine ⟨O, fun n ↦ ⟨hO n, ?_⟩, fun y ↦ ?_⟩
  · obtain ⟨x, hx⟩ := (ho n).2
    rw [← hG n] at hx
    exact ⟨e x, hx⟩
  obtain ⟨U, hu, hy, hh⟩ := hg y
  obtain ⟨W, hw, rfl⟩ := he.isInducing.isOpen_iff.mp hu
  refine ⟨W, hw, hy, ?_⟩
  filter_upwards [hh] with n hn
  apply disjoint_left.mpr
  intro z hz hnz
  obtain ⟨_, ⟨hx, hxn⟩, x, rfl⟩ := hd.inter_open_nonempty _ (hw.inter (hO n)) ⟨z, hz, hnz⟩
  rw [← hG n] at hn
  exact disjoint_left.mp hn (show x ∈ e ⁻¹' W from hx) hxn

omit [TopologicalSpace Y] in
private theorem escape_countable (e : Y → K) (z : K)
    {T : Set (Set K)} (ht : T.Countable) (hs : ∀ v ∈ T, IsOpen v ∧ z ∉ closure v)
    (he : ∀ y, ∃ v ∈ T, e y ∈ v) : ∃ O, Escapes e O := by
  obtain ⟨w, hw⟩ := (ht.insert ∅).exists_eq_range (insert_nonempty _ _)
  have hn (k) : z ∉ closure (w k) := by
    have hm : w k ∈ insert ∅ T := hw.symm ▸ mem_range_self k
    rcases (show w k = ∅ ∨ w k ∈ T from hm) with h | h
    · simp [h]
    · exact (hs _ h).2
  let O (n : ℕ) := ⋂ k ∈ Finset.range n, (closure (w k))ᶜ
  refine ⟨O, fun n ↦ ⟨isOpen_biInter_finset fun _ _ ↦ isClosed_closure.isOpen_compl,
    z, mem_iInter₂.mpr fun k _ ↦ hn k⟩, fun y ↦ ?_⟩
  obtain ⟨v, hv, hy⟩ := he y
  obtain ⟨k, rfl⟩ := show v ∈ range w by rw [← hw]; exact mem_insert_of_mem _ hv
  refine ⟨w k, (hs _ hv).1, hy, ?_⟩
  filter_upwards [eventually_gt_atTop k] with n hkn
  exact disjoint_left.mpr fun _ hx hx' ↦
    mem_iInter₂.mp hx' k (Finset.mem_range.mpr hkn) (subset_closure hx)

/-- A proper σ-para-Lindelöf subspace of a compact Hausdorff space
admits an escaping sequence of ambient nonempty open sets. -/
theorem escaping [CompactSpace K] [T2Space K] {e : Y → K} (he : IsEmbedding e)
    {z : K} (hz : z ∉ range e) (h : IsSigmaParaLindelof Y) : ∃ O, Escapes e O := by
  classical
  by_cases hd : Dense (range e)
  · let T := {v : Set K | IsOpen v ∧ z ∉ closure v}
    let U := (fun v ↦ e ⁻¹' v) '' T
    have ho : ∀ u ∈ U, IsOpen u := by
      rintro _ ⟨v, hv, rfl⟩
      exact hv.1.preimage he.continuous
    have hu : ⋃₀ U = univ := by
      refine eq_univ_of_forall fun y ↦ ?_
      have hn : e y ≠ z := fun heq ↦ hz ⟨y, heq⟩
      obtain ⟨v, w, hv, hw, hy, hz', hs⟩ := t2_separation hn
      have hmiss : z ∉ closure v := by
        intro h'
        obtain ⟨x, hx, hx'⟩ := mem_closure_iff.mp h' w hw hz'
        exact disjoint_left.mp hs hx' hx
      exact mem_sUnion.mpr ⟨_, ⟨v, ⟨hv, hmiss⟩, rfl⟩, hy⟩
    obtain ⟨I, V, hv, hc⟩ := h U ho hu
    by_cases hb : ∀ n, {i | (V n i).Nonempty}.Countable
    · have hV (n) (i : I n) : ∃ v ∈ T, V n i ⊆ e ⁻¹' v := by
        obtain ⟨_, u, ⟨v, htv, rfl⟩, hv'⟩ := (hv n).2 i
        exact ⟨v, htv, hv'⟩
      choose w hw hs using hV
      refine escape_countable e z (countable_iUnion fun n ↦ (hb n).image (w n)) ?_ ?_
      · intro v h'
        obtain ⟨n, h''⟩ := mem_iUnion.mp h'
        obtain ⟨i, _, rfl⟩ := h''
        exact hw n i
      · intro y
        obtain ⟨n, hn⟩ := mem_iUnion.mp (hc.ge (mem_univ y))
        obtain ⟨i, hi⟩ := mem_iUnion.mp hn
        exact ⟨w n i, mem_iUnion.mpr ⟨n, mem_image_of_mem _ ⟨y, hi⟩⟩, hs n i hi⟩
    obtain ⟨n, hn⟩ := not_forall.mp hb
    obtain ⟨G, hg, hg'⟩ := open_escape h (fun i ↦ ((hv n).2 i).1) (hv n).1 hn
    exact lift_open he hd hg hg'
  obtain ⟨x, hx⟩ := not_forall.mp (show ¬ ∀ x, x ∈ closure (range e) from hd)
  obtain ⟨V, hv, hvx, hv'⟩ := normal_exists_closure_subset
    (show IsClosed ({x} : Set K) from isClosed_singleton) isClosed_closure.isOpen_compl
    (singleton_subset_iff.mpr hx)
  refine ⟨fun _ ↦ V, fun _ ↦ ⟨hv, x, hvx rfl⟩, fun y ↦
    ⟨(closure V)ᶜ, isClosed_closure.isOpen_compl, fun hy ↦ ?_, Eventually.of_forall fun _ ↦ ?_⟩⟩
  · exact hv' hy (subset_closure (mem_range_self y))
  · exact disjoint_left.mpr fun _ hn hh ↦ hn (subset_closure hh)

end TopologyByExample.OpenProblems.Resolved.GroupRemainders
