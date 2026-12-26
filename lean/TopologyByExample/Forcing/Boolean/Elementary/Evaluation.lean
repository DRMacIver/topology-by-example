/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.Generic
public import TopologyByExample.Forcing.Boolean.Quotient.Evaluation
public import TopologyByExample.Forcing.Boolean.Quotient.Projection
import TopologyByExample.Forcing.FormulaMeta.ElemTactic

/-!
# Evaluating regular opens at a generic over an elementary submodel

If a set of generators belongs to the submodel, its regular open is hit exactly
when a generator is in the filter. This requires no chain condition. One must
reflect a witness into the submodel before using upward closure of the filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Elementary

open ForcingPoset

/-- The unique member of an old family obtained by restricting a graph in the
submodel also belongs to the submodel. -/
theorem ElemModel.restriction {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ K A q x : ZFSet.{u}} (hK : ElemModel V θ K) (hA : A ∈ K) (hq : q ∈ K)
    (hx : x ∈ A) (hu : ∀ p ∈ A, p ⊆ q ↔ x = p) : x ∈ K := by
  have he : ∃ p ∈ K, p ∈ A ∧ p ⊆ q := by
    elem_witness
    exact ⟨x, hK.down (hK.member hA) hx, hx, (hu x hx).mpr rfl⟩
  obtain ⟨p, hpK, hp, hpq⟩ := he
  exact ((hu p hp).mp hpq).symm ▸ hpK

namespace IsElemGeneric

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {θ K : ZFSet.{u}} {G : Set ZFSet.{u}} (hG : IsElemGeneric P K G)
  (hK : ElemModel V θ K) (hP : P.P ∈ K) (hl : P.le ∈ K)

include hG hK hP hl

/-- Membership of the family in the model lets us reflect compatibility with
every condition of an elementary generic to an actual hit. -/
theorem meets_of_compatible {D : ZFSet.{u}} (hD : D ∈ K)
    (hc : ∀ q ∈ G, ∃ d ∈ D, P.Compat q d) : ∃ p ∈ G, p ∈ D := by
  let E := ZFSet.sep (fun q ↦ (∃ d ∈ D, P.Le q d) ∨ ∀ d ∈ D, ¬ P.Compat q d) P.P
  have hE : E ∈ K := by
    unfold E ForcingPoset.Compat ForcingPoset.Le
    elem_sep_mem
  have hd : P.IsDense E := by
    intro q hq
    by_cases h : ∃ d ∈ D, P.Compat q d
    · obtain ⟨d, hd, r, hr, hrq, hrd⟩ := h
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inl ⟨d, hd, hrd⟩⟩, hrq⟩
    · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr fun d hd hc ↦ h ⟨d, hd, hc⟩⟩,
        P.le_refl _ hq⟩
  obtain ⟨q, hq, hqE⟩ := hG.meets_dense E hE hd
  rcases (ZFSet.mem_sep.mp hqE).2 with ⟨d, hd, hqd⟩ | hn
  · have hqK := hG.subset_K hq
    have he : ∃ y ∈ K, y ∈ D ∧ ZFSet.pair q y ∈ P.le := by
      elem_witness
      exact ⟨d, hK.down (hK.member hD) hd, hd, hqd⟩
    obtain ⟨y, hy, hyd, hqy⟩ := he
    have h : P.Le q y := hqy
    exact ⟨y, hG.upward hq h.mem_right hy h, hyd⟩
  · obtain ⟨d, hd, hqd⟩ := hc q hq
    exact (hn d hd hqd).elim

/-- A family in the model hit by a generic is already hit in the model
whenever the restriction of the generic is elementary generic. -/
theorem meets_in_model {H : Set ZFSet.{u}} (hh : IsGeneric P H) (hsub : G ⊆ H)
    {D : ZFSet.{u}} (hD : D ∈ K) (hit : ∃ p ∈ H, p ∈ D) : ∃ p ∈ G, p ∈ D := by
  obtain ⟨p, hp, hd⟩ := hit
  exact hG.meets_of_compatible hK hP hl hD fun _ hq ↦ ⟨p, hd, hh.compat (hsub hq) hp⟩

theorem hits_generated {D : ZFSet.{u}} (hD : D ∈ K) :
    P.hits G (P.generatedValue D) ↔ ∃ p ∈ G, p ∈ D := by
  unfold hits
  rw [openCode_generatedValue]
  constructor
  · rintro ⟨p, hp, hm⟩
    refine hG.meets_of_compatible hK hP hl hD fun q hq ↦ ?_
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
    obtain ⟨d, hd, s, hs, hsr, hsd⟩ := (mem_hull.mp hm).2 r (hG.subset_P hr) hrp
    exact ⟨d, hd, s, hs, hsr.trans hrq, hsd⟩
  · rintro ⟨p, hp, hd⟩
    exact ⟨p, hp, mem_hull.mpr ⟨hG.subset_P hp, fun _ _ h ↦ ⟨p, hd, .of_le h⟩⟩⟩

theorem hits_principal {p : ZFSet.{u}} (hp : p ∈ P.P) (hpK : p ∈ K) :
    P.hits G (RO.principal (P.cond p hp)) ↔ p ∈ G := by
  rw [← generatedValue_singleton, hG.hits_generated hK hP hl (hK.singleton hpK)]
  simp only [ZFSet.mem_singleton, exists_eq_right]

/-- For a restriction of functions, a projected open is hit iff it contains the
restriction of a condition from the model in the given open. Only the source
poset and the open code are needed as parameters of the elementary submodel. -/
theorem hits_retract_of_restriction {Q : ForcingPoset V} (i : CompleteEmbedding P Q)
    (π : ZFSet.{u} → ZFSet.{u}) (hπ : ∀ q ∈ Q.P, π q ∈ P.P)
    (hres : ∀ p ∈ P.P, ∀ q ∈ Q.P, p ⊆ q ↔ π q = p)
    (hpr : ∀ q (hq : q ∈ Q.P),
      BooleanForcing.retract i.values (RO.principal (Q.cond q hq)) =
        RO.principal (P.cond (π q) (hπ q hq)))
    {a : Q.Values} (ha : Q.openCode a ∈ K) :
    P.hits G (BooleanForcing.retract i.values a) ↔
      ∃ q ∈ K, q ∈ Q.openCode a ∧ π q ∈ G := by
  let D := ZFSet.sep (fun p ↦ ∃ q ∈ Q.openCode a, p ⊆ q) P.P
  have hD : D ∈ K := by
    unfold D
    elem_sep_mem
  have hd (p) : p ∈ D ↔ ∃ q ∈ Q.openCode a, π q = p := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨hp, q, hq, hpq⟩
      exact ⟨q, hq, (hres p hp q (openCode_subset _ hq)).mp hpq⟩
    · rintro ⟨q, hq, rfl⟩
      have hq' := openCode_subset _ hq
      exact ⟨hπ _ hq', q, hq, (hres _ (hπ _ hq') _ hq').mpr rfl⟩
  rw [i.retract_eq_generatedValue a π hπ hpr hd, hG.hits_generated hK hP hl hD]
  constructor
  · rintro ⟨p, hp, hpD⟩
    have hpK := hG.subset_K hp
    have he : ∃ q ∈ K, q ∈ Q.openCode a ∧ p ⊆ q := by
      elem_witness
      obtain ⟨-, q, hq, hpq⟩ := ZFSet.mem_sep.mp hpD
      exact ⟨q, hK.down (hK.member ha) hq, hq, hpq⟩
    obtain ⟨q, hqK, hq, hpq⟩ := he
    exact ⟨q, hqK, hq, ((hres _ (hG.subset_P hp) _ (openCode_subset _ hq)).mp hpq).symm ▸ hp⟩
  · rintro ⟨q, -, hq, hg⟩
    exact ⟨π q, hg, (hd _).mpr ⟨q, hq, rfl⟩⟩

theorem hits_sup {a b : P.Values} (ha : P.openCode a ∈ K) (hb : P.openCode b ∈ K) :
    P.hits G (a ⊔ b) ↔ P.hits G a ∨ P.hits G b := by
  have h := hG.hits_generated hK hP hl (hK.union ha hb)
  rw [generatedValue_union, generatedValue_openCode, generatedValue_openCode] at h
  rw [h]
  simp only [hits, ZFSet.mem_union, and_or_left, exists_or]

omit hK hP hl in
theorem hits_inf (a b : P.Values) : P.hits G (a ⊓ b) ↔ P.hits G a ∧ P.hits G b := by
  unfold hits
  rw [openCode_inf]
  constructor
  · rintro ⟨p, hp, h⟩
    exact ⟨⟨p, hp, (ZFSet.mem_inter.mp h).1⟩, p, hp, (ZFSet.mem_inter.mp h).2⟩
  · rintro ⟨⟨p, hp, hpa⟩, q, hq, hqb⟩
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
    exact ⟨r, hr, ZFSet.mem_inter.mpr ⟨openCode_down hpa hrp, openCode_down hqb hrq⟩⟩

end IsElemGeneric

end TopologyByExample.Forcing.Elementary
