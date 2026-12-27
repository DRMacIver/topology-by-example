/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSupportMixed
public import TopologyByExample.Theorems.SparseCubePowers
public import TopologyByExample.Spaces.RankedSupportSequences
public import TopologyByExample.Spaces.RankedSupportSize

/-!
# Coordinates for arbitrary mixed products of ranked supports

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.RankedSupports

namespace Rich

variable {V : Label → Prop} (hv : Rich V)

include hv in
/-- The admitted coordinates have cardinality continuum. -/
theorem card : #{d // V d} = 𝔠 := by
  obtain ⟨f, hf⟩ := hv.many
  refine le_antisymm ((mk_set_le _).trans labels_le_continuum) ?_
  simpa only [mk_set, mk_nat, two_power_aleph0] using mk_le_of_injective hf

open Classical in
/-- Restore zero on invalid coordinates. -/
def fill (y : {d // V d} → Bool) (d : Label) :=
  if h : V d then y ⟨d, h⟩ else false

include hv in
/-- Restricting a point to its permitted coordinates loses no information. -/
theorem fill_restrict (x : ↥(rows V)) : fill (fun d : {d // V d} ↦ x.val d.val) = x.val := by
  funext d
  by_cases hd : V d
  · simp [fill, hd]
  simp only [fill, dite_eq_right hd]
  obtain ⟨a, ha, he⟩ := x.property
  rw [← he, eq_comm, Bool.eq_false_iff, ne_eq, code_true]
  exact fun hi ↦ hd (hv.child ha _ hi)

include hv in
/-- On the admitted labels the space lies between the finite and countable
support products. -/
def model : SparseCube.Model ↥(rows V) {d // V d} Bool where
  f x d := x.val d.val
  embedding := by
    have hc : Continuous (fill (V := V)) := by
      apply continuous_pi
      intro d
      by_cases hd : V d
      · simp only [fill, dite_eq_left hd]
        exact continuous_apply _
      simp only [fill, dite_eq_right hd]
      exact continuous_const
    refine IsEmbedding.of_comp (continuous_pi fun d ↦
      (continuous_apply d.val).comp continuous_subtypeVal) hc ?_
    rw [show fill ∘ (fun (x : ↥(rows V)) (d : {d // V d}) ↦ x.val d.val) = Subtype.val from
      funext hv.fill_restrict]
    exact IsEmbedding.subtypeVal
  small x := by
    obtain ⟨a, -, h⟩ := x.property
    rw [← h]
    exact (countable_support_code _).preimage Subtype.val_injective
  finite y hy := by
    have he (d : Label) (hd : fill y d = true) : d ∈ Subtype.val '' support y := by
      by_cases h : V d
      · refine ⟨⟨d, h⟩, ?_, rfl⟩
        rw [fill, dite_eq_left h] at hd
        exact hd.trans_ne (by decide : true ≠ false)
      simp [fill, h] at hd
    have hm : fill y ∈ rows V := hv.mem_rows
      ((hy.image Subtype.val).subset fun d hd ↦ he d hd) (by
        intro d hd
        obtain ⟨u, _, rfl⟩ := he d hd
        exact u.property)
    exact ⟨⟨_, hm⟩, funext fun d ↦ by simp [fill, d.property]⟩

end Rich

namespace Mixed

variable {J : Type} (k : J → Bool)

/-- Use just the admitted coordinates at each factor. -/
abbrev Index := Σ j, {d // rule (k j) d}

/-- Coordinate model of the mixed product. -/
def model [Countable J] : SparseCube.Model (Mixed k) (Index k) Bool :=
  SparseCube.Model.product fun j ↦ (rich_rule (k j)).model

/-- Any nonempty countable product still uses continuum many coordinates. -/
theorem index_card [Countable J] [Nonempty J] : #(Index k) = 𝔠 := by
  obtain ⟨j⟩ := ‹Nonempty J›
  apply le_antisymm
  · unfold Index
    rw [mk_sigma]
    exact (sum_le_mk_mul_iSup _).trans (mul_le_of_le aleph0_le_continuum
      ((mk_le_aleph0_iff.mpr inferInstance).trans aleph0_le_continuum)
      (ciSup_le' fun i ↦ (rich_rule (k i)).card.le))
  exact (rich_rule (k j)).card.symm.trans_le
    (mk_le_of_injective (show Injective (fun d : {d // rule (k j) d} ↦
      (⟨j, d⟩ : Index k)) from fun _ _ e ↦ eq_of_heq (Sigma.mk.inj e).2))

end Mixed

end TopologyByExample.RankedSupports
