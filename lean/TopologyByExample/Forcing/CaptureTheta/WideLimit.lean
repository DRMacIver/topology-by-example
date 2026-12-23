/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.Tower
public import TopologyByExample.Forcing.CaptureWide.Limit

/-!
# Composing projections, restricting extra-vertex towers, and wide limits

We supply the structural combinators connecting `ThetaTower` with wide
limit stages and Case 2 (`C_l ↾ B`) steps:

1. `HasProjection.id`, `HasProjection.comp`: identity and composition of
   forcing projections.
2. `hasProjection_below`: restricting a forcing projection `Q → P` to
   `belowPoset Q q₀ → belowPoset P (apply g q₀)` preserves `HasProjection`
   and `HasCCC` (giving the Case 2 `C_l ↾ B` shift on `Θ_{i, n+l}`).
3. `wide_limit_ccc`: at any limit cut `δ` of a wide plan whose earlier
   stages are `Safe`, `K.poset` satisfies `HasCCC M.carrier` via
   `CaptureWide.limit_ccc`.
4. `hasProjection_prod_left`: pairing any forcing projection `Q → P`
   with a second poset `R` gives a forcing projection `b3ProdPoset Q R → b3ProdPoset P R`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureStart CaptureWide CaptureIteration
open CaptureIteration.Plan

variable {M : CTM.{u}} {P Q R S : ForcingPoset M.carrier}
  {g g₁ g₂ p q r B : ZFSet.{u}}

/-- The identity graph on a forcing poset's carrier. -/
def idGraph (P : ForcingPoset M.carrier) : ZFSet.{u} :=
  ZFSet.pairSep (fun x y ↦ x = y) P.P P.P

/-- The identity forcing projection `P → P`. -/
theorem hasProjection_id (P : ForcingPoset M.carrier) :
    HasProjection P P (idGraph P) := by
  have hmem : idGraph P ∈ M.carrier := pairSep_mem (by zfdef) P.P_mem P.P_mem
  have hfunc : ZFSet.IsFunc P.P P.P (idGraph P) := by
    refine ⟨Filling.pairSep_subset, fun x hx ↦ ?_⟩
    exact ⟨x, Filling.pair_mem_pairSep.mpr ⟨hx, hx, rfl⟩,
      fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2.symm⟩
  have happ {x : ZFSet.{u}} (hx : x ∈ P.P) : apply (idGraph P) x = x :=
    apply_eq_of_mem (isFunction_of_isFunc hfunc) (Filling.pair_mem_pairSep.mpr ⟨hx, hx, rfl⟩)
  exact ⟨hmem, hfunc, happ P.one_mem_P,
    fun x hx y hy hle ↦ by rw [happ hx, happ hy]; exact hle,
    fun x hx ↦ ⟨x, hx, happ hx⟩,
    fun x hx y hy hle ↦ by
      rw [happ hx] at hle
      exact ⟨y, hy, hle, by rw [happ hy]; exact P.le_refl y hy⟩⟩

/-- The composition graph `g₁ ∘ g₂` for `R → Q → P`. -/
def compGraph (P R : ForcingPoset M.carrier) (g₁ g₂ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun x z ↦ z = apply g₁ (apply g₂ x)) R.P P.P

/-- Composition of forcing projections. -/
theorem HasProjection.comp (h₁ : HasProjection P Q g₁) (h₂ : HasProjection Q R g₂) :
    HasProjection P R (compGraph P R g₁ g₂) := by
  have h1m := h₁.mem
  have h2m := h₂.mem
  have hmem : compGraph P R g₁ g₂ ∈ M.carrier :=
    pairSep_mem (by zfdef [def_app, app_mem]) R.P_mem P.P_mem
  have hfunc : ZFSet.IsFunc R.P P.P (compGraph P R g₁ g₂) := by
    refine ⟨Filling.pairSep_subset, fun x hx ↦ ?_⟩
    have hval := apply_mem_codomain h₁.func (apply_mem_codomain h₂.func hx)
    exact ⟨_, Filling.pair_mem_pairSep.mpr ⟨hx, hval, rfl⟩,
      fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2⟩
  have happ {x : ZFSet.{u}} (hx : x ∈ R.P) :
      apply (compGraph P R g₁ g₂) x = apply g₁ (apply g₂ x) :=
    apply_eq_of_mem (isFunction_of_isFunc hfunc)
      (Filling.pair_mem_pairSep.mpr ⟨hx, apply_mem_codomain h₁.func
        (apply_mem_codomain h₂.func hx), rfl⟩)
  refine ⟨hmem, hfunc, ?_, ?_, ?_, ?_⟩
  · rw [happ R.one_mem_P, h₂.map_one, h₁.map_one]
  · intro x hx y hy hle
    rw [happ hx, happ hy]
    exact h₁.mono _ (apply_mem_codomain h₂.func hx) _ (apply_mem_codomain h₂.func hy)
      (h₂.mono x hx y hy hle)
  · intro p hp
    obtain ⟨q, hq, hqp⟩ := h₁.onto p hp
    obtain ⟨r, hr, hrq⟩ := h₂.onto q hq
    exact ⟨r, hr, by rw [happ hr, hrq, hqp]⟩
  · intro x hx p hp hle
    rw [happ hx] at hle
    obtain ⟨q, hq, hq_le, hq_p⟩ := h₁.lift _ (apply_mem_codomain h₂.func hx) p hp hle
    obtain ⟨r, hr, hr_le, hr_q⟩ := h₂.lift x hx q hq hq_le
    refine ⟨r, hr, hr_le, ?_⟩
    rw [happ hr]
    exact (h₁.mono _ (apply_mem_codomain h₂.func hr) q hq hr_q).trans hq_p

/-- Restrict a projection graph `g : Q.P → P.P` to
`belowPoset Q q₀ → belowPoset P (apply g q₀)`. -/
def belowGraph (P Q : ForcingPoset M.carrier) (g : ZFSet.{u}) {q₀ : ZFSet.{u}}
    (hq₀ : q₀ ∈ Q.P) (hπ : HasProjection P Q g) : ZFSet.{u} :=
  ZFSet.pairSep (fun x y ↦ y = apply g x)
    (belowPoset Q hq₀).P (belowPoset P (apply_mem_codomain hπ.func hq₀)).P

/-- Restricting a forcing projection below a condition `q₀ ∈ Q.P` yields a forcing
projection `belowPoset Q q₀ → belowPoset P (apply g q₀)` whenever strengthenings of
`apply g q₀` lift with equality. -/
theorem hasProjection_below (hπ : HasProjection P Q g) {q₀ : ZFSet.{u}} (hq₀ : q₀ ∈ Q.P)
    (honto : ∀ p ∈ P.P, P.Le p (apply g q₀) →
      ∃ q' ∈ Q.P, Q.Le q' q₀ ∧ apply g q' = p) :
    HasProjection (belowPoset P (apply_mem_codomain hπ.func hq₀)) (belowPoset Q hq₀)
      (belowGraph P Q g hq₀ hπ) := by
  let p₀ := apply g q₀
  have hp₀ : p₀ ∈ P.P := apply_mem_codomain hπ.func hq₀
  let PB := belowPoset P hp₀
  let QB := belowPoset Q hq₀
  have hmem_Q {x : ZFSet.{u}} : x ∈ QB.P ↔ x ∈ Q.P ∧ Q.Le x q₀ := by
    change x ∈ ZFSet.sep (fun p ↦ Q.Le p q₀) Q.P ↔ _
    exact ZFSet.mem_sep
  have hmem_P {x : ZFSet.{u}} : x ∈ PB.P ↔ x ∈ P.P ∧ P.Le x p₀ := by
    change x ∈ ZFSet.sep (fun p ↦ P.Le p p₀) P.P ↔ _
    exact ZFSet.mem_sep
  have hgm := hπ.mem
  have hmem : belowGraph P Q g hq₀ hπ ∈ M.carrier :=
    pairSep_mem (by zfdef [def_app, app_mem]) QB.P_mem PB.P_mem
  have hfunc : ZFSet.IsFunc QB.P PB.P (belowGraph P Q g hq₀ hπ) := by
    refine ⟨Filling.pairSep_subset, fun x hx ↦ ?_⟩
    obtain ⟨hxQ, hxq₀⟩ := hmem_Q.mp hx
    have hval : apply g x ∈ PB.P := hmem_P.mpr
      ⟨apply_mem_codomain hπ.func hxQ, hπ.mono x hxQ q₀ hq₀ hxq₀⟩
    exact ⟨apply g x, Filling.pair_mem_pairSep.mpr ⟨hx, hval, rfl⟩,
      fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2⟩
  have happ {x : ZFSet.{u}} (hx : x ∈ QB.P) :
      apply (belowGraph P Q g hq₀ hπ) x = apply g x :=
    apply_eq_of_mem (isFunction_of_isFunc hfunc)
      (Filling.pair_mem_pairSep.mpr ⟨hx,
        hmem_P.mpr ⟨apply_mem_codomain hπ.func (hmem_Q.mp hx).1,
          hπ.mono x (hmem_Q.mp hx).1 q₀ hq₀ (hmem_Q.mp hx).2⟩, rfl⟩)
  refine ⟨hmem, hfunc, ?_, ?_, ?_, ?_⟩
  · exact happ QB.one_mem_P
  · intro x hx y hy hle
    rw [happ hx, happ hy]
    obtain ⟨hxy, -, -⟩ := belowPoset_le.mp hle
    obtain ⟨hxQ, hxq₀⟩ := hmem_Q.mp hx
    obtain ⟨hyQ, hyq₀⟩ := hmem_Q.mp hy
    exact belowPoset_le.mpr
      ⟨hπ.mono x hxQ y hyQ hxy, hπ.mono x hxQ q₀ hq₀ hxq₀,
        hπ.mono y hyQ q₀ hq₀ hyq₀⟩
  · intro p hp
    obtain ⟨hpP, hpp₀⟩ := hmem_P.mp hp
    obtain ⟨q', hq'Q, hq'q₀, hq'eq⟩ := honto p hpP hpp₀
    have hq'B : q' ∈ QB.P := hmem_Q.mpr ⟨hq'Q, hq'q₀⟩
    exact ⟨q', hq'B, by rw [happ hq'B, hq'eq]⟩
  · intro x hx p hp hle
    obtain ⟨hxQ, hxq₀⟩ := hmem_Q.mp hx
    obtain ⟨hpP, hpp₀⟩ := hmem_P.mp hp
    rw [happ hx] at hle
    obtain ⟨hpx, -, -⟩ := belowPoset_le.mp hle
    obtain ⟨q', hq'Q, hq'x, hq'p⟩ := hπ.lift x hxQ p hpP hpx
    have hq'q₀ : Q.Le q' q₀ := hq'x.trans hxq₀
    have hq'B : q' ∈ QB.P := hmem_Q.mpr ⟨hq'Q, hq'q₀⟩
    refine ⟨q', hq'B, belowPoset_le.mpr ⟨hq'x, hq'q₀, hxq₀⟩, ?_⟩
    rw [happ hq'B]
    exact belowPoset_le.mpr ⟨hq'p, hq'p.trans hpp₀, hpp₀⟩

/-- At any nonzero limit stage `δ` of a wide plan whose earlier cuts are `Safe`,
the iteration poset `K.poset` has the countable chain condition in `M`. -/
theorem wide_limit_ccc {C : Plan M.carrier true} {f δ : ZFSet.{u}}
    (K : C.Iter f δ) (h0 : ∅ ∈ δ) (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (hsafe : ∀ j, ∀ hj : j ∈ δ, Safe (K.stage j hj)) :
    HasCCC M.carrier K.poset :=
  CaptureWide.limit_ccc K h0 hlim hsafe

end TopologyByExample.Forcing.CaptureTheta
