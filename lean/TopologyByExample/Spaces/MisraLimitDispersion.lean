/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Theorems.CountableDispersionSet

/-!
# Deleting countable sets from Misra's spaces

The two apices of Misra's two-sheet space are not separated by a continuous two-valued function,
even after the deletion of a countable set of other points. So the all-pairs limit remains
connected if countably many points are deleted, and it has no countable dispersion set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

/-- A continuous function to the two-point discrete space takes the same value at both apices, even
if it is defined only outside a countable set. -/
theorem MisraE0.apply_apex_eq_of_countable {D : Set MisraE0} (hD : D.Countable)
    (hf : MisraE0.apex false ∉ D) (ht : MisraE0.apex true ∉ D) {f : MisraE0 → Bool}
    (h : ContinuousOn f Dᶜ) : f (.apex false) = f (.apex true) := by
  have hDo : IsOpen Dᶜ := (PSpace.isClosed_of_countable hD).isOpen_compl
  have hop (b : Bool) : IsOpen (Dᶜ ∩ f ⁻¹' {b}) := h.isOpen_inter_preimage hDo (isOpen_discrete _)
  obtain ⟨δ, hδ⟩ := exists_tail_rows_mem_closure (s := false) (hop (f (.apex false))) ⟨hf, rfl⟩
  obtain ⟨ε, hε⟩ := exists_tail_rows_mem_closure (s := true) (hop (f (.apex true))) ⟨ht, rfl⟩
  have hrow : (row ⁻¹' D).Countable := hD.preimage fun _ _ h ↦ row.inj h
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable hrow
  obtain ⟨α, hα⟩ := exists_gt (max γ (max δ ε))
  have hαD : row α ∉ D := fun hm ↦ (hγ hm).not_gt ((le_max_left _ _).trans_lt hα)
  have key {b : Bool} (hb : row α ∈ closure (Dᶜ ∩ f ⁻¹' {b})) : f (row α) = b := by
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.1 hb _ (hop (f (row α))) ⟨hαD, rfl⟩
    exact hz.2.symm.trans hz'.2
  have h1 := (le_max_right γ (max δ ε)).trans_lt hα
  exact (key (hδ α ((le_max_left _ _).trans_lt h1))).symm.trans
    (key (hε α ((le_max_right _ _).trans_lt h1)))

namespace MisraAllPairs

open MisraAttachment

/-- The point of the attached copy, for points that are not apices. -/
private def freshPoint {X : Type*} : Space (allPairs (X := X)) → Option MisraE0 :=
  Quot.lift (Sum.elim (fun _ ↦ none) fun p ↦ match p.2 with
    | .apex _ => none
    | z => some z) (by
    intro a b h
    cases h
    rfl)

private theorem countable_preimage_copy {X : Type*} (p : X × X)
    {D : Set (Space (allPairs (X := X)))} (hD : D.Countable) :
    (copy allPairs p ⁻¹' D).Countable := by
  have hinj : InjOn (copy (allPairs (X := X)) p) (range MisraE0.apex)ᶜ := fun z hz w hw h ↦ by
    have h' := congrArg freshPoint h
    cases z with
    | apex s => exact (hz ⟨s, rfl⟩).elim
    | row α =>
      cases w with
      | apex s => exact (hw ⟨s, rfl⟩).elim
      | row β => exact Option.some.inj h'
      | cell s β γ => exact Option.some.inj h'
    | cell s α β =>
      cases w with
      | apex s => exact (hw ⟨s, rfl⟩).elim
      | row γ => exact Option.some.inj h'
      | cell t γ δ => exact Option.some.inj h'
  have h1 : (copy (allPairs (X := X)) p ⁻¹' D ∩ (range MisraE0.apex)ᶜ).Countable :=
    countable_of_injective_of_countable_image (hinj.mono inter_subset_right)
      (hD.mono (by rintro _ ⟨z, hz, rfl⟩; exact hz.1))
  refine (h1.union (countable_range MisraE0.apex)).mono fun z hz ↦ ?_
  by_cases h : z ∈ range MisraE0.apex
  exacts [Or.inr h, Or.inl ⟨hz, h⟩]

private theorem apply_toLimit_eq_of_countable {D : Set Limit} (hD : D.Countable) {f : Limit → Bool}
    (h : ContinuousOn f Dᶜ) (n : ℕ) (x y : Stage n) (hx : toLimit n x ∉ D)
    (hy : toLimit n y ∉ D) : f (toLimit n x) = f (toLimit n y) := by
  let g : MisraE0 → Limit := fun z ↦ toLimit (n + 1) (copy allPairs (x, y) z)
  have hg : Continuous g := (continuous_toLimit (n + 1)).comp (continuous_copy allPairs (x, y))
  have hfalse : g (.apex false) = toLimit n x := by
    change toLimit (n + 1) (copy allPairs (x, y) (MisraE0.apex false)) = _
    rw [copy_apex]
    exact (toLimit_step n x).symm
  have htrue : g (.apex true) = toLimit n y := by
    change toLimit (n + 1) (copy allPairs (x, y) (MisraE0.apex true)) = _
    rw [copy_apex]
    exact (toLimit_step n y).symm
  have hc : (g ⁻¹' D).Countable :=
    countable_preimage_copy (x, y) (hD.preimage (toLimit_injective (n + 1)))
  have := MisraE0.apply_apex_eq_of_countable hc (by rwa [mem_preimage, hfalse])
    (by rwa [mem_preimage, htrue]) (f := f ∘ g) (h.comp hg.continuousOn fun _ hz ↦ hz)
  simpa only [Function.comp_apply, hfalse, htrue] using this

/-- The all-pairs limit remains connected if a countable set is deleted. -/
theorem isPreconnected_compl_of_countable {D : Set Limit} (hD : D.Countable) :
    IsPreconnected Dᶜ := by
  refine isPreconnected_of_forall_constant fun f hf x hx y hy ↦ ?_
  obtain ⟨⟨n, a⟩, rfl⟩ := Quot.exists_rep x
  obtain ⟨⟨m, b⟩, rfl⟩ := Quot.exists_rep y
  change toLimit n a ∈ Dᶜ at hx
  change toLimit m b ∈ Dᶜ at hy
  change f (toLimit n a) = f (toLimit m b)
  rw [← toLimit_advance (Nat.le_max_left n m) a] at hx ⊢
  rw [← toLimit_advance (Nat.le_max_right n m) b] at hy ⊢
  exact apply_toLimit_eq_of_countable hD hf _ _ _ hx hy

/-- The all-pairs limit has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet Limit := by
  rintro ⟨D, hD, h⟩
  have hs := h _ Subset.rfl (isPreconnected_compl_of_countable hD)
  have hc : (univ : Set Limit).Countable := by
    rw [← union_compl_self D]
    exact hD.union hs.countable
  have hf : Function.Injective fun α : OmegaOne ↦ toLimit 0 (MisraE0.row α) := fun a b hab ↦
    MisraE0.row.inj (toLimit_injective 0 hab)
  exact not_countable_univ (by simpa using hc.preimage hf)

end MisraAllPairs

end TopologyByExample
