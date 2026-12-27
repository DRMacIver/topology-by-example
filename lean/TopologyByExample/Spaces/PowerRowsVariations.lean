/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideMenger
public import TopologyByExample.Theorems.OmegaLindelofPowers

/-!
# Variation of a single bit prevents countable ω-subcovers

The finite-variation rows give a Menger example in contrast with
the rows prepared for finite products. A column indistinguishable
from another column by each finite sample yields an explicit ω-cover.
Two rows differing at that column defeat each countable selection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Cardinal TopologicalSpace

namespace TopologyByExample.PowerRows

open WideLindelof CoverGames

/-- Some column cannot be distinguished from all other columns
by any finite sample of rows. -/
theorem exists_column (m : Matrix) :
    ∃ x : Column, ∀ F : Finset I, ∃ y ≠ x, ∀ i ∈ F, m.row i y = m.row i x := by
  classical
  by_contra! h
  choose F hF using h
  let g : Column → Finset I × Finset I :=
    fun x ↦ (F x, (F x).filter (fun i ↦ m.row i x = true))
  have hg : Injective g := by
    intro x y he
    by_contra hxy
    obtain ⟨i, hi, hn⟩ := hF x y (Ne.symm hxy)
    have hf : F x = F y := congrArg Prod.fst he
    have hiff : i ∈ (g x).2 ↔ i ∈ (g y).2 := by rw [he]
    have hi' : i ∈ F y := hf ▸ hi
    exact hn (Bool.eq_iff_iff.mpr (by simpa only [g, Finset.mem_filter, hi, hi',
      true_and] using hiff.symm))
  have hc := mk_le_of_injective hg
  rw [Column, mk_set, mk_prod, lift_id, mk_finset_of_infinite, mk_index,
    mul_eq_self aleph0_lt_aleph_one.le] at hc
  exact (cantor ℵ₁).not_ge hc

variable {m : Matrix}

/-- Change one bit without changing any prescribed countable set of others. -/
theorem flip (h : m.HasVariations) {D : Set Column} (hc : D.Countable) {x : Column}
    (hx : x ∉ D) :
    ∃ v w : m.space, v.val x ≠ w.val x ∧ ∀ z ∈ D, v.val z = w.val z := by
  classical
  obtain ⟨a, ha⟩ := distinguish (hc.insert x)
  let t : Test (insert x D) a :=
    ⟨∅, {x}, by simp, ⟨fun _ ↦ false, by simp [Realizes]⟩, by simp, by simp⟩
  obtain ⟨u, _, V, hv⟩ := t.variations h ha
  obtain ⟨v, _, h₀⟩ := hv (fun _ ↦ false)
  obtain ⟨w, _, h₁⟩ := hv (fun _ ↦ true)
  refine ⟨v, w, ?_, fun z hz ↦ ?_⟩
  · simpa only [h₀ x (mem_insert _ _), h₁ x (mem_insert _ _), t,
      Finset.mem_singleton, ↓reduceIte] using Bool.false_ne_true
  have hne : z ≠ x := fun he ↦ hx (he ▸ hz)
  simp only [h₀ z (mem_insert_of_mem _ hz), h₁ z (mem_insert_of_mem _ hz), t,
    Finset.mem_singleton, hne, ↓reduceIte]

/-- The row space with simultaneous finite variations is never ω-Lindelöf. -/
theorem not_omega (h : m.HasVariations) : ¬CountableSubcover .omega m.space := by
  classical
  intro hl
  obtain ⟨x, hx⟩ := exists_column m
  let J := {y : Column // y ≠ x}
  let U : J → Set m.space := fun y ↦ {v | v.val y.val = v.val x}
  have ho (y : J) : IsOpen (U y) := by
    have hv (z : Column) : Continuous (fun p : m.space ↦ p.val z) :=
      (continuous_apply z).comp continuous_subtypeVal
    exact (isOpen_discrete (diagonal Bool)).preimage ((hv y.val).prodMk (hv x))
  choose e he using fun v : m.space ↦ v.property
  have hc (s : Set m.space) (hs : s.Finite) : ∃ y, s ⊆ U y := by
    obtain ⟨y, hne, hy⟩ := hx (hs.image e).toFinset
    refine ⟨⟨y, hne⟩, fun v hv ↦ ?_⟩
    have ha := hy (e v) (Set.Finite.mem_toFinset _ |>.mpr (mem_image_of_mem e hv))
    rw [he v] at ha
    exact ha
  obtain ⟨S, hs, hcov⟩ := hl.thin_omega U ho hc
  have hn : x ∉ Subtype.val '' S := by
    rintro ⟨y, _, he⟩
    exact y.property he
  obtain ⟨v, w, hne, hag⟩ := flip h (hs.image Subtype.val) hn
  obtain ⟨y, hy, hm⟩ := hcov {v, w} (by simp)
  have hv : v.val y.val = v.val x := hm (by simp : v ∈ ({v, w} : Set m.space))
  have hw : w.val y.val = w.val x := hm (by simp : w ∈ ({v, w} : Set m.space))
  exact hne (hv.symm.trans ((hag _ (mem_image_of_mem _ hy)).trans hw))

end TopologyByExample.PowerRows
