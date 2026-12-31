/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CoverRows.Poset
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Adding one point

The new row may be prescribed on an initial segment and finitely many bits of
the tail. On the new column all old rows receive the same value.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoverRows

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {A D m p q C x y j d e z w : ZFSet.{u}}

/-- Old and new rows as seen by the old columns. -/
structure Link (M : Set ZFSet.{u}) [TransitiveModel M] (p A m : ZFSet.{u}) : Prop where
  old : ∀ x ∈ labels p, EqOn (bits (labels p)) (line m x) (row p x)
  added : ∀ x ∈ A, x ∉ labels p → ∃ w, Fresh M (K M) (labels p) (promises p) w ∧
    EqOn (bits (labels p)) (line m x) w

theorem Link.diag (l : Link M p A m) (hp : p ∈ pool M) (hx : x ∈ A) (hj : j ∈ labels p) :
    (∃ n ∈ omega, pair j n ∈ line m x) ↔ x ≠ j := by
  by_cases h : x ∈ labels p
  · rw [← CoverRows.diag hp h hj]
    exact exists_congr fun _ ↦ and_congr_right fun hn ↦ l.old _ h _ (pair_mem_bits.mpr ⟨hj, hn⟩)
  obtain ⟨w, hw, he⟩ := l.added _ hx h
  obtain ⟨n, hn, hv⟩ := hw.1 _ hj
  exact ⟨fun _ hi ↦ h (hi.symm ▸ hj), fun _ ↦
    ⟨n, hn, (he _ (pair_mem_bits.mpr ⟨hj, hn⟩)).mpr hv⟩⟩

theorem Link.sound (l : Link M p A m) (hp : p ∈ pool M) (ha : A ∈ M) (hs : A ⊆ K M)
    (hc : C ∈ promises p) (hx : x ∈ A) : Sound M A x (line m x) C := by
  by_cases h : x ∈ labels p
  · exact (CoverRows.sound hp hc h).lift (ord M) (labels_mem (obj hp)) ha (sub hp) hs
      (supported hp hc) ((ord M).mem (hs hx)) (.inl h) subset_rfl (l.old _ h)
  obtain ⟨w, hw, he⟩ := l.added _ hx h
  exact (hw.2 _ hc).lift (ord M) (labels_mem (obj hp)) ha (sub hp) hs
    (supported hp hc) (ord M) (.inr (sub hp)) ((ord M).subset_of_mem (hs hx)) he

theorem Link.extends (l : Link M p A m) (hq : pack A m D ∈ pool M)
    (hs : labels p ⊆ A) (ht : promises p ⊆ D)
    (h : ∀ x ∈ labels p, ∀ y ∈ labels p, ∀ d ∈ labels p,
      EqOn (bits d) (row p x) (row p y) →
      ∀ j ∈ A, j ∉ labels p → j ∈ d → ∀ n ∈ omega,
        (pair j n ∈ line m x ↔ pair j n ∈ line m y)) :
    Extends (pack A m D) p := by
  have hb (x) : line m x ⊆ bits A := by
    simpa only [labels_pack, row_pack] using row_sub hq x
  simp only [Extends, labels_pack, promises_pack, row_pack]
  refine ⟨hs, ht, l.old, fun x hx y hy d hd he b hb' ↦ ?_⟩
  obtain ⟨j, hj, n, hn, rfl⟩ := mem_prod.mp hb'
  by_cases hjp : j ∈ labels p
  · have hi := pair_mem_bits.mpr ⟨hjp, hn⟩
    exact (l.old _ hx _ hi).trans ((he _ (pair_mem_bits.mpr ⟨hj, hn⟩)).trans
      (l.old _ hy _ hi).symm)
  by_cases hja : j ∈ A
  · exact h _ hx _ hy _ hd he _ hja hjp hj _ hn
  exact iff_of_false (fun e ↦ hja (pair_mem_bits.mp (hb x e)).1)
    (fun e ↦ hja (pair_mem_bits.mp (hb y e)).1)

theorem choose_fresh (hp : p ∈ pool M) (hy : y ∈ labels p)
    (hd : d ∈ M) (ho : d.IsOrdinal) (hdy : d ⊆ y) (he : e ∈ tests M (labels p)) :
    ∃ w ∈ M, Fresh M (K M) (labels p) (promises p) w ∧ EqOn (bits d) w (row p y) ∧
      ∀ i ∈ left e, i ∉ bits d → (i ∈ w ↔ i ∈ right e) := by
  have ha := labels_mem (obj hp)
  exact fresh (km M) (ord M) ha (small hp) (sub hp) (promises_mem (obj hp))
    (count hp) (fun _ ↦ supported hp) (row_mem (obj hp) (trans ha hy)) hy
    (fun _ hc ↦ sound hp hc hy) hd ho hdy (fun _ hj hjd ↦
      (diag hp hy hj).mpr fun he ↦ mem_irrefl _ (he ▸ hdy hjd)) he

/-- Add a new column filled with ones off the diagonal. -/
def plus (p z w : ZFSet.{u}) :=
  ZFSet.pairSep (fun x i ↦
    (x = z ∧ i ∈ w ∧ i ∈ bits (labels p)) ∨
    (x ≠ z ∧ (i ∈ row p x ∨ i ∈ bits {z})))
    (insert z (labels p)) (bits (insert z (labels p)))

theorem plus_mem (hp : p ∈ M) (hz : z ∈ M) (hw : w ∈ M) : plus p z w ∈ M := by
  have ha := insert_mem hz (labels_mem hp)
  exact pairSep_mem (by unfold row line mat labels bits left right; zfdef) ha (bits_mem ha)

theorem plus_old (hx : x ∈ labels p) (hz : z ∉ labels p) (hb : y ∈ bits (labels p)) :
    y ∈ line (plus p z w) x ↔ y ∈ row p x := by
  have hne : x ≠ z := fun he ↦ hz (he ▸ hx)
  have hno : y ∉ bits {z} := by
    obtain ⟨j, hj, n, _, rfl⟩ := mem_prod.mp hb
    exact fun h ↦ hz ((mem_singleton.mp (pair_mem_bits.mp h).1) ▸ hj)
  rw [mem_line, plus, pair_mem_pairSep]
  exact ⟨fun h ↦ h.2.2.elim (fun e ↦ (hne e.1).elim)
    (fun e ↦ e.2.elim id fun g ↦ (hno g).elim),
    fun h ↦ ⟨mem_insert_iff.mpr (.inr hx), bits_mono (fun _ hi ↦ mem_insert_iff.mpr (.inr hi)) hb,
      .inr ⟨hne, .inl h⟩⟩⟩

theorem plus_new (hb : y ∈ bits (labels p)) :
    y ∈ line (plus p z w) z ↔ y ∈ w := by
  rw [mem_line, plus, pair_mem_pairSep]
  exact ⟨fun h ↦ h.2.2.elim (fun e ↦ e.2.1) (fun e ↦ (e.1 rfl).elim),
    fun h ↦ ⟨mem_insert _ _, bits_mono (fun _ hi ↦ mem_insert_iff.mpr (.inr hi)) hb,
      .inl ⟨rfl, h, hb⟩⟩⟩

theorem plus_column {n : ZFSet.{u}} (hz : z ∉ labels p)
    (hx : x ∈ insert z (labels p)) (hn : n ∈ omega) :
    pair z n ∈ line (plus p z w) x ↔ x ≠ z := by
  rw [mem_line, plus, pair_mem_pairSep]
  exact ⟨fun h ↦ h.2.2.elim (fun e ↦ (hz (pair_mem_bits.mp e.2.2).1).elim) And.left,
    fun h ↦ ⟨hx, pair_mem_bits.mpr ⟨mem_insert _ _, hn⟩,
      .inr ⟨h, .inr (pair_mem_bits.mpr ⟨mem_singleton.mpr rfl, hn⟩)⟩⟩⟩

theorem add (hp : p ∈ pool M) (hz : z ∈ K M) (hn : z ∉ labels p) (hw : w ∈ M)
    (hf : Fresh M (K M) (labels p) (promises p) w) :
    (poset M).Le (pack (insert z (labels p)) (plus p z w) (promises p)) p := by
  let A := insert z (labels p)
  have hzM := trans (km M) hz
  have ha := insert_mem hzM (labels_mem (obj hp))
  have hs : A ⊆ K M := fun _ hi ↦ (mem_insert_iff.mp hi).elim (fun he ↦ he.symm ▸ hz) (sub hp ·)
  have ht : labels p ⊆ A := fun _ hi ↦ mem_insert_iff.mpr (.inr hi)
  have l : Link M p A (plus p z w) := by
    refine ⟨fun _ hx _ hb ↦ plus_old hx hn hb, fun x hx h ↦ ?_⟩
    obtain rfl := (mem_insert_iff.mp hx).resolve_right h
    exact ⟨w, hf, fun _ hb ↦ plus_new hb⟩
  have hq : pack A (plus p z w) (promises p) ∈ pool M := by
    refine pack_mem ha (plus_mem (obj hp) hzM hw) (promises_mem (obj hp))
      ⟨ht (zero_mem hp), hs, isCountableIn_insert hzM (labels_mem (obj hp)) (small hp),
        count hp, ?_, ?_, fun C hc ↦ ⟨(supported hp hc).trans
          (tests_mono (labels_mem (obj hp)) ha ht), fun _ hx ↦ l.sound hp ha hs hc hx⟩⟩
    · intro i hi
      obtain ⟨x, hx, b, hb, rfl, _⟩ := mem_pairSep.mp hi
      exact pair_mem_prod.mpr ⟨hx, hb⟩
    intro x hx j hj
    rcases mem_insert_iff.mp hj with rfl | hj
    · exact ⟨fun ⟨_, hn', h⟩ ↦ (plus_column hn hx hn').mp h, fun h ↦
        ⟨_, omega_zero, (plus_column hn hx omega_zero).mpr h⟩⟩
    exact l.diag hp hx hj
  refine le_iff.mpr ⟨hq, hp, l.extends hq ht subset_rfl ?_⟩
  intro x hx y hy d _ _ j hj h _ n hn'
  obtain rfl := (mem_insert_iff.mp hj).resolve_right h
  rw [plus_column hn (ht hx) hn', plus_column hn (ht hy) hn']
  exact iff_of_true (fun he ↦ hn (he ▸ hx)) (fun he ↦ hn (he ▸ hy))

theorem include_point (hp : p ∈ pool M) (hz : z ∈ K M) :
    ∃ q, (poset M).Le q p ∧ z ∈ labels q := by
  by_cases h : z ∈ labels p
  · exact ⟨p, .refl hp, h⟩
  obtain ⟨w, hw, hf, _⟩ := choose_fresh hp (zero_mem hp) (empty_mem M) isOrdinal_empty
    subset_rfl (empty_test (labels_mem (obj hp)))
  exact ⟨_, add hp hz h hw hf, by rw [labels_pack]; exact mem_insert _ _⟩

end TopologyByExample.Forcing.CoverRows
