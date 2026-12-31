/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FillingAxiom.Axiom
public import TopologyByExample.Forcing.CoherentNormality.Principles
import TopologyByExample.Forcing.FillingAxiom.Sparse
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# The colouring principle from Martin's axiom for filling posets

Use finite sets of triples `(a, n, m)` where `n` is a possible colour of the ordinal `a`. For
distinct ordinals of the same colour the corresponding points must miss the other ordinal's set.
The hypothesis on centred families makes these conditions amalgamate. A dense requirement for
`(a, n, k)` either rules out colour `n` for `a` or gives a triple of that colour with `m ≥ k`.
Every ordinal occurs, so one can choose any of its colours.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.FillingAxiom

local notation "Idx" => OrdinalCombinatorics.OmegaOne
local notation "Triple" => Idx × ℕ × ℕ

variable (R : Idx → ℕ → Idx → Prop) (e : OmegaOne ≃ Triple)

private def Compatible (x y : OmegaOne) : Prop :=
  (e x).1 ≠ (e y).1 → (e x).2.1 = (e y).2.1 →
    ¬ R (e x).1 (e x).2.2 (e y).1 ∧ ¬ R (e y).1 (e y).2.2 (e x).1

private theorem compatible_symm (x y : OmegaOne) (h : Compatible R e x y) :
    Compatible R e y x :=
  fun hne hc ↦ (h hne.symm hc.symm).symm

private theorem amalgam_compatible
    (hR : ∀ A : Set Idx, (∀ H : Finset Idx, (∀ b ∈ H, b ∈ A) →
      ∃ a m, ∀ b ∈ H, R a m b) → A.Countable) : Amalgam (Compatible R e) := by
  classical
  refine amalgam_of_sparse (compatible_symm R e)
    (fun x y ↦ R (e x).1 (e x).2.2 (e y).1) (fun A hA ↦ ?_) fun _ _ h₁ h₂ _ _ ↦ ⟨h₁, h₂⟩
  let B := (fun x ↦ (e x).1) '' A
  have hc : B.Countable := by
    choose! g hg he using fun b (hb : b ∈ B) ↦ hb
    refine hR B fun H hH ↦ ?_
    obtain ⟨x, hx⟩ := hA (H.image g) (by
      intro y hy
      obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp hy
      exact hg b (hH b hb))
    refine ⟨(e x).1, (e x).2.2, fun b hb ↦ ?_⟩
    simpa only [he b (hH b hb)] using hx (g b) (Finset.mem_image_of_mem g hb)
  refine ((hc.prod (to_countable (univ : Set (ℕ × ℕ)))).image e.symm).mono ?_
  exact fun x hx ↦ ⟨e x, ⟨mem_image_of_mem _ hx, mem_univ _⟩, e.symm_apply_apply _⟩

private theorem free_insert {p : Finset OmegaOne} (hp : Free (Compatible R e) p)
    (x : OmegaOne) (hx : ∀ y ∈ p, Compatible R e x y) :
    Free (Compatible R e) (insert x p) := by
  intro y hy z hz hne
  rcases Finset.mem_insert.mp hy with rfl | hy'
  · rcases Finset.mem_insert.mp hz with rfl | hz
    · exact (hne rfl).elim
    · exact hx z hz
  rcases Finset.mem_insert.mp hz with rfl | hz
  · exact compatible_symm R e _ _ (hx y hy')
  exact hp hy' hz hne

private def Blocked (p : Finset OmegaOne) (a : Idx) (n : ℕ) : Prop :=
  ∃ x ∈ p, (e x).1 ≠ a ∧ (e x).2.1 = n ∧ R (e x).1 (e x).2.2 a

private def Request (t : Triple) (p : Finset OmegaOne) : Prop :=
  (∃ x ∈ p, (e x).1 = t.1) ∧
    (Blocked R e p t.1 t.2.1 ∨ ∃ m, t.2.2 ≤ m ∧ e.symm (t.1, t.2.1, m) ∈ p)

private theorem dense_request
    (hR : ∀ a, ∀ H : Finset Idx, a ∉ H → ∀ k : ℕ, ∃ m, k ≤ m ∧ ∀ b ∈ H, ¬ R a m b)
    (t : Triple) (p : Finset OmegaOne) (hp : Free (Compatible R e) p) :
    ∃ q, Free (Compatible R e) q ∧ p ⊆ q ∧ Request R e t q := by
  classical
  obtain ⟨a, n, k⟩ := t
  obtain ⟨l, hl⟩ := (p.image fun x ↦ (e x).2.1).exists_nat_subset_range
  let x := e.symm (a, l, 0)
  let s := insert x p
  have hex : e x = (a, l, 0) := e.apply_symm_apply _
  have hs : Free (Compatible R e) s := by
    refine free_insert R e hp x fun y hy _ hc ↦ ?_
    rw [hex] at hc
    exact ((Finset.mem_range.mp (hl (Finset.mem_image_of_mem (fun z ↦ (e z).2.1) hy))).ne
      hc.symm).elim
  have hps : p ⊆ s := Finset.subset_insert _ _
  have hxs : x ∈ s := Finset.mem_insert_self _ _
  have hxa : (e x).1 = a := congrArg Prod.fst hex
  by_cases hb : Blocked R e s a n
  · exact ⟨s, hs, hps, ⟨x, hxs, hxa⟩, Or.inl hb⟩
  let H := (s.image fun z ↦ (e z).1).erase a
  obtain ⟨m, hkm, hm⟩ := hR a H (Finset.notMem_erase _ _) k
  let y := e.symm (a, n, m)
  refine ⟨insert y s, free_insert R e hs y ?_, hps.trans (Finset.subset_insert _ _),
    ⟨x, Finset.mem_insert_of_mem hxs, hxa⟩, Or.inr ⟨m, hkm, Finset.mem_insert_self _ _⟩⟩
  intro z hz
  simp only [Compatible, y, Equiv.apply_symm_apply]
  exact fun hne hc ↦ ⟨hm _ (Finset.mem_erase.mpr ⟨hne.symm, Finset.mem_image_of_mem _ hz⟩),
    fun hr ↦ hb ⟨z, hz, hne.symm, hc.symm, hr⟩⟩

/-- Martin's axiom for filling posets implies the colouring principle of Gruenhage and Koszmider
for families indexed by `ω₁`. -/
theorem FillingMartinAxiom.colouringPrinciple (hf : FillingMartinAxiom) :
    CoherentNormality.ColouringPrinciple := by
  classical
  intro R hc hr
  obtain ⟨e⟩ : Nonempty (OmegaOne ≃ Triple) := by
    apply Cardinal.eq.mp
    have h : #Idx = #OmegaOne := by
      simp [OmegaOne, OrdinalCombinatorics.OmegaOne, RudinDowker.Index]
    rw [mk_prod, lift_id, lift_id, h]
    exact (mul_eq_left (aleph0_le_mk _) (mk_le_aleph0.trans (aleph0_le_mk _))
      (mk_ne_zero _)).symm
  have he : Free (Compatible R e) ∅ := by simp [Free]
  obtain ⟨S, hs, hd⟩ := hf.exists_meeting (amalgam_compatible R e hc) he
    (fun x ↦ Request R e (e x)) fun x p hp _ ↦ dense_request R e hr (e x) p hp
  have hD (a : Idx) (n k : ℕ) :
      ∃ p : Finset OmegaOne, (p : Set OmegaOne) ⊆ S ∧ Request R e (a, n, k) p := by
    simpa only [Equiv.apply_symm_apply] using hd (e.symm (a, n, k))
  have hS (a : Idx) : ∃ x ∈ S, (e x).1 = a := by
    obtain ⟨p, hp, ⟨x, hx, hxa⟩, -⟩ := hD a 0 0
    exact ⟨x, hp hx, hxa⟩
  choose x hx hxa using hS
  have hcomp {y z : OmegaOne} (hy : y ∈ S) (hz : z ∈ S) : Compatible R e y z := by
    by_cases h : y = z
    · exact fun hn ↦ (hn (congrArg (fun t ↦ (e t).1) h)).elim
    exact hs hy hz h
  refine ⟨fun a ↦ (e (x a)).2.1, fun a k ↦ ?_⟩
  obtain ⟨p, hp, -, hb | ⟨m, hkm, hm⟩⟩ := hD a (e (x a)).2.1 k
  · obtain ⟨z, hz, hne, hn, hR⟩ := hb
    have h := hcomp (hp hz) (hx a)
    unfold Compatible at h
    rw [hxa] at h
    exact ((h hne hn).1 hR).elim
  · refine ⟨m, hkm, fun b hne hb ↦ ?_⟩
    have h := hcomp (hp hm) (hx b)
    simp only [Compatible, Equiv.apply_symm_apply, hxa] at h
    exact (h hne.symm hb.symm).1

assert_standard_axioms FillingMartinAxiom.colouringPrinciple

end TopologyByExample.FillingAxiom
