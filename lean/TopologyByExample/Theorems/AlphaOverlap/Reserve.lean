/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Filter

/-!
# An ultrafilter of rich sets admitting all row bounds

Under 𝔥 = 𝔠 process every short array. At each step adjoin
the complement of an infinite subunion. At the end extend the
generators to an ultrafilter of rich sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Cardinal

namespace TopologyByExample.Alpha.Overlap

open TopologyByExample.Alpha.Matrix CardinalCharacteristics

private abbrev Stage := continuum.{0}.ord.ToType
private abbrev Task (δ : Scale) := {t : ℕ → Set D // Short δ t}

variable {δ : Scale}

private theorem card : #Stage = 𝔠 := by simp [Stage]

private theorem small (h : distributivityNumber = 𝔠) (a : Stage) :
    #(Iio a) < distributivityNumber :=
  (mk_Iio_lt a (by rw [card, Ordinal.type_toType])).trans_eq (card.trans h.symm)

private theorem enumerate : ∃ e : Stage → Task δ, Surjective e := by
  have : Nonempty (Task δ) := ⟨fun _ ↦ ∅, 1, δ.one_lt, fun _ _ ↦ 0,
    fun _ ↦ by simp, fun _ _ hz ↦ (notMem_empty _ hz).elim, fun _ _ _ hz ↦ (notMem_empty _ hz).elim⟩
  have he : #(ℕ → Set D) = #Stage := by
    simp only [card, mk_arrow, mk_nat, lift_id, mk_set, mk_eq_aleph0 D, two_power_aleph0,
      continuum_power_aleph0]
  obtain ⟨f⟩ := (show #(Task δ) ≤ #Stage from (mk_subtype_le _).trans_eq he)
  exact ⟨invFun f, invFun_surjective f.injective⟩

variable (s : ℕ → Set D)

private def Next {ι : Type} (U : ι → Set D) (t : Task δ) (A : Set D) : Prop :=
  (∀ F, Rich δ s (joint U F) → Rich δ s (joint U F ∩ A)) ∧
    (Centered δ s U → ∃ J : Set ℕ, J.Infinite ∧ A = (portion t.val J)ᶜ)

private theorem step {ι : Type} (hi : #ι < distributivityNumber) (U : ι → Set D)
    (t : Task δ) : ∃ A, Next s U t A := by
  by_cases h : Centered δ s U
  · obtain ⟨J, hj, hc⟩ := h.add hi t.property
    exact ⟨(portion t.val J)ᶜ, fun F _ ↦ hc F, fun _ ↦ ⟨J, hj, rfl⟩⟩
  exact ⟨univ, fun _ h ↦ h.mono fun _ hz ↦ ⟨hz, trivial⟩, fun hc ↦ (h hc).elim⟩

private theorem build (h : distributivityNumber = 𝔠) (e : Stage → Task δ) :
    ∃ U : Stage → Set D, ∀ a, Next s (fun b : Iio a ↦ U b.val) (e a) (U a) := by
  let U : Stage → Set D := wellFounded_lt.fix fun a old ↦
    (step s (small h a) (fun b ↦ old b.val b.property) (e a)).choose
  refine ⟨U, fun a ↦ ?_⟩
  conv => arg 4; unfold U; rw [WellFounded.fix_eq]
  exact (step s (small h a) (fun b ↦ U b.val) (e a)).choose_spec

private theorem valid {e : Stage → Task δ} {U : Stage → Set D} (hs : Rich δ s univ)
    (h : ∀ a, Next s (fun b : Iio a ↦ U b.val) (e a) (U a)) : Centered δ s U := by
  classical
  intro F
  induction F using Finset.induction_on_max with
  | empty => exact hs.mono fun _ _ i hi ↦ (Finset.notMem_empty i hi).elim
  | insert a F ha ih =>
    let f (i : F) : Iio a := ⟨i.val, ha _ i.property⟩
    let G := F.attach.image f
    have he : joint (fun b : Iio a ↦ U b.val) G = joint U F := by
      ext z
      constructor
      · intro hz i hi
        exact hz (f ⟨i, hi⟩) (Finset.mem_image_of_mem _ (Finset.mem_attach _ _))
      intro hz i hi
      obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hi
      exact hz _ j.property
    have hh := (h a).1 G
    rw [he] at hh
    refine (hh ih).mono fun z hz i hi ↦ ?_
    rcases Finset.mem_insert.mp hi with rfl | hi
    · exact hz.2
    exact hz.1 i hi

/-- A rich matrix admits an ultrafilter all of whose members remain
rich, while every short array admits an infinite subunion
outside the ultrafilter. -/
theorem rich_ultrafilter (h : distributivityNumber = 𝔠) (hs : Rich δ s univ) :
    ∃ u : Ultrafilter D, (∀ C ∈ u, Rich δ s C) ∧ ∀ (t : ℕ → Set D), Short δ t →
      ∃ J : Set ℕ, J.Infinite ∧ portion t J ∉ u := by
  classical
  obtain ⟨e, he⟩ := enumerate (δ := δ)
  obtain ⟨U, hu⟩ := build s h e
  have hc := valid s hs hu
  obtain ⟨u, hU, hr⟩ := hc.extend
  refine ⟨u, hr, fun t ht ↦ ?_⟩
  obtain ⟨a, ha⟩ := he ⟨t, ht⟩
  have hold : Centered δ s (fun b : Iio a ↦ U b.val) := by
    intro F
    apply (hc (F.image Subtype.val)).mono
    exact fun _ hz i hi ↦ hz i.val (Finset.mem_image_of_mem _ hi)
  obtain ⟨J, hj, hh⟩ := (hu a).2 hold
  rw [ha] at hh
  have hm := hU a
  rw [hh] at hm
  exact ⟨J, hj, Ultrafilter.compl_mem_iff_notMem.mp hm⟩

end TopologyByExample.Alpha.Overlap
