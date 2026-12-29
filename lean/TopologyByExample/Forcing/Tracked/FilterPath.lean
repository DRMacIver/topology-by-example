/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Cylinders
public import TopologyByExample.Forcing.Combinatorics.Centred
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Following an ultrafilter through the splittings

A deciding family specifies at most one finite label at each active node.
Use that label, taking the terminal value when there is no such label.
Continue with zeros after a terminal prefix. Deleting the zeros from
the resulting sequence gives a path.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {U H a s t i f : ZFSet.{u}}

private def Selected (V : Set ZFSet.{u}) [TransitiveModel V] (H U a s i : ZFSet.{u}) : Prop :=
  ∃ A ∈ U, ∀ x ∈ paths V, x ∈ A ↔ read H a s x = i

private theorem selected_iff (hU : DecidesOn V (paths V) U) :
    Selected V H U a s i ↔ test (paths V) H a s i ∈ U := by
  constructor
  · rintro ⟨A, hA, h⟩
    have he : A = test (paths V) H a s i := by
      ext x
      rw [mem_test]
      exact ⟨fun hx ↦ ⟨hU.sub _ hA hx, (h x (hU.sub _ hA hx)).mp hx⟩,
        fun hx ↦ (h x hx.1).mpr hx.2⟩
    exact he ▸ hA
  · exact fun h ↦ ⟨_, h, fun _ hx ↦ mem_test.trans (and_iff_right hx)⟩

private theorem exists_label (hU : DecidesOn V (paths V) U) (H a s : ZFSet.{u}) :
    ∃ i ∈ labels, ∀ n ∈ ZFSet.omega, i = n ↔ Selected V H U a s n := by
  by_cases h : ∃ i ∈ ZFSet.omega, Selected V H U a s i
  · obtain ⟨i, hi, h⟩ := h
    refine ⟨i, ZFSet.mem_insert_of_mem _ hi, fun n _ ↦ ⟨fun he ↦ he ▸ h, ?_⟩⟩
    rintro ⟨B, hB, hBn⟩
    obtain ⟨A, hA, hAi⟩ := h
    obtain ⟨x, hx, hm⟩ := hU.centred.exists_common hU.mem
      ((Set.finite_singleton B).insert A) fun _ hz ↦ hz.elim (· ▸ hA) (fun he ↦ he ▸ hB)
    exact ((hAi x hx).mp (hm A (.inl rfl))).symm.trans
      ((hBn x hx).mp (hm B (.inr rfl)))
  · refine ⟨_, ZFSet.mem_insert _ _, fun n hn ↦ iff_of_false ?_ (fun he ↦ h ⟨_, hn, he⟩)⟩
    rintro rfl
    exact (ZFSet.rank_lt_of_mem hn).false

private def Prefix (V : Set ZFSet.{u}) [TransitiveModel V] (f s : ZFSet.{u}) : Prop :=
  ∀ z ∈ marks V, z ∈ s ↔ z ∈ f ∧ ∀ b ∈ aleph1In V, z ≠ ZFSet.pair b ∅

private theorem prefix_unique (hs : s ∈ branches V) (ht : t ∈ branches V)
    (hp : Prefix V f s) (hq : Prefix V f t) : s = t := by
  ext z
  have h (hz : z ∈ marks V) := (hp _ hz).trans (hq _ hz).symm
  exact ⟨fun hz ↦ (h ((mem_branches.mp hs).1.sub hz)).mp hz,
    fun hz ↦ (h ((mem_branches.mp ht).1.sub hz)).mpr hz⟩

private def Step (V : Set ZFSet.{u}) [TransitiveModel V] (H U a f i : ZFSet.{u}) : Prop :=
  (i ≠ ∅ → ∃ s ∈ branches V, Prefix V f s) ∧
  ∀ s ∈ branches V, Prefix V f s → ∀ n ∈ ZFSet.omega, i = n ↔ Selected V H U a s n

private theorem definable_step (hH : H ∈ V) (hU : U ∈ V) : Definable3 V (Step V H U) := by
  have hκ := aleph1In_mem (M := V)
  have hm := marks_mem (V := V)
  have hR := branches_mem (V := V)
  have hK := paths_mem (V := V)
  have hw := omega_mem (M := V)
  have h0 := empty_mem V
  unfold Step Prefix Selected read
  zfdef

private theorem exists_step (hU : DecidesOn V (paths V) U) (H a f : ZFSet.{u}) :
    ∃ i ∈ labels, Step V H U a f i := by
  by_cases he : ∃ s ∈ branches V, Prefix V f s
  · obtain ⟨s, hs, hp⟩ := he
    obtain ⟨i, hi, h⟩ := exists_label hU H a s
    exact ⟨i, hi, fun _ ↦ ⟨_, hs, hp⟩,
      fun _ ht hq ↦ prefix_unique hs ht hp hq ▸ h⟩
  · exact ⟨∅, ZFSet.mem_insert_of_mem _ (zfNat_mem_omega 0), fun hn ↦ (hn rfl).elim,
      fun _ ht hq ↦ (he ⟨_, ht, hq⟩).elim⟩

/-- There is a path following all the finite labels selected by the family
at the successive active nodes on that path. -/
theorem exists_filter_path (hH : H ∈ V) (hU : DecidesOn V (paths V) U) :
    ∃ x ∈ paths V, ∀ a ∈ aleph1In V, ∀ s ∈ nodes V a, restrict x a = s →
      ∀ n ∈ ZFSet.omega, apply x a = n ↔ test (paths V) H a s n ∈ U := by
  have hκ := aleph1In_mem (M := V)
  have h0 := empty_mem V
  obtain ⟨f, hf, hstep⟩ := exists_ord_seq_of_step hκ isOrdinal_aleph1In labels_mem
    (ZFSet.mem_insert _ _) (definable_step hH hU.mem)
    fun a _ r _ _ _ ↦ exists_step hU H a r
  obtain ⟨hfV, hff⟩ := (mem_funsIn hκ labels_mem).mp hf
  have hfn := isFunction_of_isFunc hff
  let x := ZFSet.sep (fun z ↦ ∀ b ∈ aleph1In V, z ≠ ZFSet.pair b ∅) f
  have hx : x ∈ V := sep_mem_of_definable (by zfdef) hfV
  have hs : x ⊆ marks V := fun _ hz ↦ hff.1 (ZFSet.mem_sep.mp hz).1
  have hxfn : IsFunction x :=
    ⟨fun _ hz ↦ hfn.1 _ (ZFSet.mem_sep.mp hz).1,
      fun _ _ _ hi hj ↦ hfn.2 _ _ _ (ZFSet.mem_sep.mp hi).1 (ZFSet.mem_sep.mp hj).1⟩
  have hp : ∅ ∉ ran x := by
    intro hn
    obtain ⟨a, ha⟩ := mem_ran.mp hn
    exact (ZFSet.mem_sep.mp ha).2 _ (ZFSet.pair_mem_prod.mp (hs ha)).1 rfl
  have he (a z) (hz : z ∈ marks V) : z ∈ restrict x a ↔
      z ∈ restrict f a ∧ ∀ b ∈ aleph1In V, z ≠ ZFSet.pair b ∅ := by
    obtain ⟨b, -, i, -, rfl⟩ := ZFSet.mem_prod.mp hz
    rw [pair_mem_restrict, pair_mem_restrict, ZFSet.mem_sep, and_assoc, and_assoc]
    exact and_congr_right fun _ ↦ and_comm
  have hpath : Path V x := by
    refine ⟨hx, hs, hxfn, hp, fun a ha ↦ ?_⟩
    obtain ⟨i, hi⟩ := mem_dom.mp ha
    have hne : apply f a ≠ ∅ := by
      rw [apply_eq_of_mem hfn (ZFSet.mem_sep.mp hi).1]
      exact fun h ↦ hp (mem_ran.mpr ⟨a, h ▸ hi⟩)
    obtain ⟨s, hb, hpre⟩ := (hstep a (ZFSet.pair_mem_prod.mp (hs hi)).1).1 hne
    refine (mem_branches.mp hb).2.mono ?_
    intro z hz
    have hm := hs (mem_restrict.mp hz).1
    exact (hpre z hm).mpr ((he _ z hm).mp hz)
  refine ⟨x, mem_paths.mpr hpath, fun a ha s hs' hxs n hn ↦ ?_⟩
  have hv : apply x a = apply f a := by
    by_cases h : apply f a = ∅
    · rw [h]
      apply apply_eq_empty_of_notMem_dom
      intro hm
      obtain ⟨i, hi⟩ := mem_dom.mp hm
      rw [apply_eq_of_mem hfn (ZFSet.mem_sep.mp hi).1] at h
      exact hp (mem_ran.mpr ⟨a, h ▸ hi⟩)
    · apply apply_eq_of_mem hxfn
      exact ZFSet.mem_sep.mpr ⟨pair_apply_mem hfn ((dom_eq_of_isFunc hff).symm ▸ ha),
        fun _ _ he ↦ h (ZFSet.pair_inj.mp he).2⟩
  have hpre : Prefix V (restrict f a) s := by
    rw [← hxs]
    exact he a
  rw [hv, (hstep _ ha).2 s (mem_nodes.mp hs').1 hpre n hn, selected_iff hU]

end TopologyByExample.Forcing.Tracked
