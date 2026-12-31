/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MadMarkers
public import TopologyByExample.Theorems.RadialMore

/-!
# Weak bases from tests at the markers

An open set containing one marker contains every marker of sufficiently
high level. Each such level tests every injective sequence of rows. In the
flat version each level also tests every injective sequence of markers.
These tests force the cofinite conditions, without requiring the weak
basic sets to be open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.MadMarkers

open Arrangement Space MadSequentialNoetherian

private theorem exists_samples {Y : Type} [Infinite Y] (hy : #Y ≤ 𝔠) :
    ∃ s : ℝ → (ℕ ↪ Y), Function.Surjective s := by
  have hi : Function.Injective (fun f : ℕ ↪ Y ↦ (f : ℕ → Y)) := by
    intro f g he
    exact Function.Embedding.ext (congrFun he)
  have h : #(ℕ ↪ Y) ≤ #ℝ := by
    refine (mk_le_of_injective hi).trans ?_
    simp only [mk_arrow, lift_id, mk_nat, mk_real]
    exact (power_le_power_right hy).trans_eq continuum_power_aleph0
  obtain ⟨e⟩ := h
  have : Nonempty (ℕ ↪ Y) := ⟨Infinite.natEmbedding Y⟩
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

variable {a : Arrangement} (s : ℝ → (ℕ ↪ mad)) (t : ℝ → (ℕ ↪ Marker))

private def rowMarks : Arrangement → ℕ → Set Marker
  | flat, k => {p | k ≤ p.level}
  | layered, _ => ∅

private def markerMarks : Arrangement → Marker → ℕ → Set Marker
  | flat, p, k => rowMarks flat k ∪ t p.label '' Ici k
  | layered, p, _ => above layered p

private def weakSet : Space a → ℕ → Set (Space a)
  | hub, _ => {hub}
  | cell n, _ => {hub, cell n}
  | row A, k => insert hub (insert (row A)
      ((mark '' rowMarks a k) ∪ cell '' (A.val ∩ Ici k)))
  | mark p, k => insert hub (insert (mark p)
      ((mark '' markerMarks t a p k) ∪ row '' (s p.label '' Ici k)))

private theorem weakSet_self (x : Space a) (k : ℕ) : x ∈ weakSet s t x k := by
  cases x with
  | hub => rfl
  | cell _ => exact Or.inr rfl
  | _ => exact Or.inr (Or.inl rfl)

private theorem weakSet_hub (x : Space a) (k : ℕ) : hub ∈ weakSet s t x k := by
  cases x with
  | hub => rfl
  | _ => exact Or.inl rfl

private theorem rowMarks_antitone (a : Arrangement) : Antitone (rowMarks a) := by
  intro k m h
  cases a with
  | flat => exact fun _ hp ↦ h.trans hp
  | layered => exact Subset.rfl

private theorem markerMarks_antitone (a : Arrangement) (p : Marker) :
    Antitone (markerMarks t a p) := by
  intro k m h
  cases a with
  | flat => exact union_subset_union (rowMarks_antitone _ h) (image_mono (Ici_subset_Ici.mpr h))
  | layered => exact Subset.rfl

private theorem weakSet_antitone (x : Space a) : Antitone (weakSet s t x) := by
  intro k m h
  cases x with
  | hub | cell _ => exact Subset.rfl
  | row _ =>
    exact insert_subset_insert (insert_subset_insert
      (union_subset_union (image_mono (rowMarks_antitone _ h))
        (image_mono (inter_subset_inter Subset.rfl (Ici_subset_Ici.mpr h)))))
  | mark _ =>
    exact insert_subset_insert (insert_subset_insert
      (union_subset_union (image_mono (markerMarks_antitone _ _ _ h))
        (image_mono (image_mono (Ici_subset_Ici.mpr h)))))

private theorem tail_subset {Y : Type} (f : ℕ ↪ Y) {C : Set Y} (hf : Cᶜ.Finite) :
    ∃ k, f '' Ici k ⊆ C := by
  obtain ⟨k, hk⟩ := (hf.preimage f.injective.injOn).bddAbove
  refine ⟨k + 1, ?_⟩
  rintro _ ⟨n, hn, rfl⟩
  exact by_contra fun he ↦ (Nat.not_succ_le_self k) (hn.trans (hk he))

private theorem high_subset {C : Set Marker} (hf : Cᶜ.Finite) :
    ∃ k, rowMarks flat k ⊆ C := by
  obtain ⟨k, hk⟩ := (hf.image Marker.level).bddAbove
  refine ⟨k + 1, fun p hp ↦ ?_⟩
  exact by_contra fun he ↦ (Nat.not_succ_le_self k)
    ((show k + 1 ≤ p.level from hp).trans (hk ⟨p, he, rfl⟩))

private theorem weakSet_of_isOpen {U : Set (Space a)} (ho : IsOpen U) (x : Space a) (hx : x ∈ U) :
    ∃ k, weakSet s t x k ⊆ U := by
  have hb := ho.1 x hx
  cases x with
  | hub => exact ⟨0, singleton_subset_iff.mpr hx⟩
  | cell _ => exact ⟨0, insert_subset hb (singleton_subset_iff.mpr hx)⟩
  | row A =>
    obtain ⟨hf, hm⟩ := ho.2.1 A hx
    have hw : ∃ m, rowMarks a m ⊆ marks U := by
      cases a with
      | flat => exact high_subset (hm rfl)
      | layered => exact ⟨0, empty_subset _⟩
    obtain ⟨m, hm⟩ := hw
    obtain ⟨k, hk⟩ := hf.bddAbove
    refine ⟨max m (k + 1), insert_subset hb (insert_subset hx (union_subset
      (image_subset_iff.mpr fun _ h ↦ hm (rowMarks_antitone _ (le_max_left _ _) h))
      (image_subset_iff.mpr fun n hn ↦ ?_)))⟩
    have hn' := (le_max_right m (k + 1)).trans hn.2
    exact by_contra fun he ↦ (Nat.not_succ_le_self k) (hn'.trans (hk ⟨hn.1, he⟩))
  | mark p =>
    obtain ⟨hf, hm, hn⟩ := ho.2.2 p hx
    have hw : ∃ m, markerMarks t a p m ⊆ marks U := by
      cases a with
      | layered => exact ⟨0, hn rfl⟩
      | flat =>
        obtain ⟨i, hi⟩ := high_subset (hm rfl)
        obtain ⟨j, hj⟩ := tail_subset (t p.label) (hm rfl)
        exact ⟨max i j, union_subset ((rowMarks_antitone flat (le_max_left _ _)).trans hi)
          ((image_mono (Ici_subset_Ici.mpr (le_max_right _ _))).trans hj)⟩
    obtain ⟨m, hm⟩ := hw
    obtain ⟨k, hk⟩ := tail_subset (s p.label) hf
    refine ⟨max m k, insert_subset hb (insert_subset hx (union_subset
      (image_subset_iff.mpr fun _ h ↦ hm (markerMarks_antitone t _ _ (le_max_left _ _) h))
      (image_subset_iff.mpr fun _ h ↦ hk ?_)))⟩
    exact image_mono (Ici_subset_Ici.mpr (le_max_right _ _)) h

private theorem isOpen_of_weakSet (hs : Function.Surjective s) (ht : Function.Surjective t)
    {U : Set (Space a)} (h : ∀ x ∈ U, ∃ k, weakSet s t x k ⊆ U) : IsOpen U := by
  have high (p : Marker) (hp : mark p ∈ U) : ∃ m, ∀ r, mark (.test m r) ∈ U := by
    obtain ⟨k, hk⟩ := h _ hp
    have hv (q) (hq : q ∈ markerMarks t a p k) : mark q ∈ U :=
      hk (Or.inr (Or.inr (Or.inl ⟨q, hq, rfl⟩)))
    cases a with
    | flat => exact ⟨k, fun r ↦ hv (.test k r) (Or.inl (Nat.le_succ k))⟩
    | layered =>
      exact ⟨p.level, fun r ↦ hv (.test p.level r) (Or.inr (Or.inr (Nat.lt_succ_self _)))⟩
  have fm (ha : a = flat) (m : ℕ) (hh : ∀ r, mark (.test m r) ∈ U) : (marks U)ᶜ.Finite := by
    subst a
    by_contra hi
    let g := Set.Infinite.natEmbedding _ hi
    obtain ⟨r, hr⟩ := ht ⟨fun n ↦ (g n).val, Subtype.val_injective.comp g.injective⟩
    obtain ⟨k, hk⟩ := h _ (hh r)
    have hm : (g k).val ∈ t r '' Ici k := ⟨k, Nat.le_refl k, DFunLike.congr_fun hr k⟩
    exact (g k).property (hk (Or.inr (Or.inr (Or.inl ⟨_, Or.inr hm, rfl⟩))))
  refine ⟨fun x hx ↦ ?_, fun A ha ↦ ?_, fun p hp ↦ ?_⟩
  · obtain ⟨k, hk⟩ := h x hx
    exact hk (weakSet_hub s t x k)
  · obtain ⟨k, hk⟩ := h (row A) ha
    refine ⟨(finite_Iio k).subset fun n hn ↦ ?_, fun he ↦ fm he k ?_⟩
    · change n < k
      exact lt_of_not_ge fun hn' ↦ hn.2 (hk (Or.inr (Or.inr (Or.inr ⟨n, ⟨hn.1, hn'⟩, rfl⟩))))
    subst a
    exact fun r ↦ hk (Or.inr (Or.inr (Or.inl ⟨.test k r, Nat.le_succ k, rfl⟩)))
  obtain ⟨m, hm⟩ := high p hp
  refine ⟨?_, fun he ↦ fm he m hm, ?_⟩
  · by_contra hi
    let g := Set.Infinite.natEmbedding _ hi
    obtain ⟨r, hr⟩ := hs ⟨fun n ↦ (g n).val, Subtype.val_injective.comp g.injective⟩
    obtain ⟨k, hk⟩ := h _ (hm r)
    have hh : (g k).val ∈ s r '' Ici k := ⟨k, Nat.le_refl k, DFunLike.congr_fun hr k⟩
    exact (g k).property (hk (Or.inr (Or.inr (Or.inr ⟨_, hh, rfl⟩))))
  rintro rfl q hq
  obtain ⟨k, hk⟩ := h (mark p) hp
  exact hk (Or.inr (Or.inr (Or.inl ⟨q, hq, rfl⟩)))

/-- Each marker tests the sequences assigned to its real label. -/
public instance {a : Arrangement} : RadialMore.Weak (Space a) := by
  have : Infinite mad := mad_infinite.to_subtype
  obtain ⟨s, hs⟩ := exists_samples mk_rows
  obtain ⟨t, ht⟩ := exists_samples mk_marker
  exact ⟨weakSet s t, weakSet_self s t, weakSet_antitone s t,
    fun _ ↦ ⟨weakSet_of_isOpen s t, isOpen_of_weakSet s t hs ht⟩⟩

end TopologyByExample.MadMarkers
