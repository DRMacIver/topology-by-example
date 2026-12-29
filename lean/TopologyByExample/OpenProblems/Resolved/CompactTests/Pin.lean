/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompactTests.Petals
import Mathlib.Tactic

/-!
# Finite separation from uncountably many local tests

Fix a point of condensation of the centres after one thinning. A second
thinning of both families together gives compatible root values. The
pattern property then allows finite tests to isolate one accumulation
point from the rest of a tail.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.CompactTests

@[expose] public noncomputable section

local notation "Ω" => OmegaOne
open FinallyDense

variable {Y I : Type} {x : Ω → Cube} {p : Y → Ω} {r : I → Ω} {z : I → Y}

private theorem many {S : Set I} (h : ¬ S.Countable) {p : I → Ω}
    (hp : ∀ α, {i | p i < α}.Countable) {β : Ω} :
    ¬ {p i | (i ∈ S) (_ : β ≤ p i)}.Countable := by
  intro he
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable he
  obtain ⟨γ, hγ⟩ := exists_gt (max α β)
  apply h
  refine (hp γ).mono fun i hi ↦ ?_
  rcases lt_or_ge (p i) β with hl | hl
  · exact hl.trans ((le_max_right _ _).trans_lt hγ)
  exact ((hα ⟨i, hi, hl, rfl⟩).trans (le_max_left _ _)).trans_lt hγ

private theorem large (hr : Injective r)
    (hz : ∀ i, r i ≤ p (z i)) (α : Ω) :
    {i | p (z i) < α}.Countable :=
  ((OmegaOne.countable_Iio α).preimage hr).mono fun i hi ↦ (hz i).trans_lt hi

/-- Apply the double Δ-system argument to high tests at the moving centres
and low tests at one fixed centre. -/
theorem Rich.contrast [Uncountable I] (hx : Rich x) (hr : Injective r)
    (hz : ∀ i, r i ≤ p (z i)) (H : I → Finset Ω) (L : I → Y → Finset Ω) :
    ∃ A : Set Y, Uncountable A ∧ ∀ B : Finset A, ∀ e : Ω → Bool,
      ∃ i v, p v < r i ∧ ∀ b ∈ B,
        if e (p b.val) then EqOn (x (p b.val)) (x (p (z i))) (H i : Set Ω)
        else EqOn (x (p b.val)) (x (p v)) (L i v : Set Ω) := by
  classical
  obtain ⟨S, hS, R, hd, hr'⟩ := blocks H (x ∘ p ∘ z)
  let q (i : S) := p (z i.val)
  have hq : ∀ α, {i | q i < α}.Countable :=
    large (hr.comp (Subtype.val_injective (p := (· ∈ S)))) (fun i ↦ hz i.val)
  obtain ⟨c, hc⟩ := hx.cluster q hq
  let v := z c.val
  let V := {i : S | p v < r i.val}
  have hV : Uncountable V := keep _ (((OmegaOne.countable_Iic (p v)).preimage
    (hr.comp Subtype.val_injective)).mono (fun _ hi ↦ le_of_not_gt hi))
  let F (i : S) := H i.val ∪ L i.val v
  obtain ⟨U, hU, T, hT⟩ := petals (fun i : V ↦ F i.val)
  let G (i : U) := H i.val.val.val \ R
  have hG : Pairwise (Disjoint on G) := by
    intro i j hn
    exact hd (i := i.val.val) (j := j.val.val)
      (fun he ↦ hn (Subtype.ext (Subtype.ext he)))
  let J := {i : U | Disjoint (G i) T}
  have hJ : Uncountable J := avoid G hG T
  let f (i : J) : S := i.val.val.val
  let P (i : J) := F (f i) \ T
  have hP : Pairwise (Disjoint on P) := by
    intro i j hn
    exact hT (i := i.val) (j := j.val) (fun he ↦ hn (Subtype.ext he))
  obtain ⟨D, -, β, hβ⟩ := hx J P (fun i ↦ x (q (f i))) (fun _ ↦ x (p v)) hP
  let A := {y | β ≤ p y ∧ EqOn (x (p y)) (x (p v)) (T : Set Ω)}
  have hA : Uncountable A := by
    rw [uncountable_iff_not_countable, countable_coe_iff]
    intro he
    apply many (hc T) hq (β := β)
    refine (he.image p).mono ?_
    rintro _ ⟨i, hi, hb, rfl⟩
    exact ⟨z i.val, ⟨hb, hi⟩, rfl⟩
  refine ⟨A, hA, fun B e ↦ ?_⟩
  obtain ⟨u, -, hu⟩ := hβ (B.image (fun b ↦ p b.val)) (by
    intro α hα
    obtain ⟨b, -, rfl⟩ := Finset.mem_image.mp hα
    exact b.property.1) e
  let i := f u
  refine ⟨i.val, v, u.val.val.property, fun b hb ↦ ?_⟩
  have ht := hu (p b.val) (Finset.mem_image_of_mem (fun b : A ↦ p b.val) hb)
  split
  next he =>
    rw [ite_eq_left he] at ht
    intro t h
    by_cases h' : t ∈ T
    · have hR : t ∈ R := by
        by_contra hn
        exact Finset.disjoint_left.mp u.property (Finset.mem_sdiff.mpr ⟨h, hn⟩) h'
      exact (b.property.2 h').trans (hr' c i hR)
    exact ht (Finset.mem_sdiff.mpr ⟨Finset.mem_union_left _ h, h'⟩)
  next he =>
    rw [ite_eq_right he] at ht
    intro t h
    by_cases h' : t ∈ T
    · exact b.property.2 h'
    exact ht (Finset.mem_sdiff.mpr ⟨Finset.mem_union_right _ h, h'⟩)

end

end TopologyByExample.OpenProblems.Resolved.CompactTests
