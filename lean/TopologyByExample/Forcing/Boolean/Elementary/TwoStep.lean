/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.Preimage
public import TopologyByExample.Forcing.Boolean.Factorization.Split
public import TopologyByExample.Forcing.Boolean.Total.Quotient
public import TopologyByExample.Forcing.Boolean.Quotient.Universal

/-!
# Boolean operations inside elementary submodels

The hull of a set, the open codes of Boolean operations, and the maps
induced by a complete embedding stay in an elementary submodel containing
the relevant parameters.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Elementary

open TransitiveModel ForcingPoset

/-- `p ∈ P.hull s` is `PureDelta0` in `(p, s, P.P, P.le)`. -/
theorem pure_mem_hull (p s pSet le : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ρ p ∈ ρ pSet ∧ ∀ q ∈ ρ pSet, ZFSet.pair q (ρ p) ∈ ρ le →
        ∃ r ∈ ρ s, ∃ u ∈ ρ pSet, ZFSet.pair u q ∈ ρ le ∧ ZFSet.pair u r ∈ ρ le := by
  pure_delta0

/-- `P.hull s` stays inside any `ElemModel V θ K` containing `P.P, P.le, s`. -/
theorem hull_mem_model {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
    {θ K s : ZFSet.{u}} (hK : ElemModel V θ K) (hPK : P.P ∈ K) (hLK : P.le ∈ K) (hsK : s ∈ K) :
    P.hull s ∈ K :=
  hK.sep (pure_mem_hull 0 1 2 3) [s, P.P, P.le] (by simp [hsK, hPK, hLK]) hPK fun _ _ ↦ by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    exact ⟨And.right, fun h ↦ ⟨by assumption, h⟩⟩

/-- `P.openCode aᶜ` stays inside `K` whenever `P.P, P.le, P.openCode a ∈ K`. -/
theorem openCode_compl_mem_model {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
    {θ K : ZFSet.{u}} {a : P.Values} (hK : ElemModel V θ K) (hPK : P.P ∈ K) (hLK : P.le ∈ K)
    (haK : P.openCode a ∈ K) : P.openCode aᶜ ∈ K := by
  rw [P.openCode_compl]
  have hD0 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∀ q ∈ ρ 1, ZFSet.pair q (ρ 0) ∉ ρ 2 := by
    pure_delta0
  exact hK.sep hD0 [P.openCode a, P.le] (by simp [haK, hLK]) hPK fun _ _ ↦ Iff.rfl

/-- `P.openCode (a ⊓ b)` stays inside `K` whenever `P.openCode a, P.openCode b ∈ K`. -/
theorem openCode_inf_mem_model {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
    {θ K : ZFSet.{u}} {a b : P.Values} (hK : ElemModel V θ K)
    (haK : P.openCode a ∈ K) (hbK : P.openCode b ∈ K) : P.openCode (a ⊓ b) ∈ K := by
  rw [P.openCode_inf]
  have heq : P.openCode a ∩ P.openCode b = ZFSet.sep (· ∈ P.openCode b) (P.openCode a) :=
    ZFSet.ext fun _ ↦ by simp [ZFSet.mem_inter]
  rw [heq]
  exact hK.sep (PureDelta0.mem 0 1) [P.openCode b] (by simp [hbK]) haK fun _ _ ↦ Iff.rfl

/-- `i.imageCode s` stays inside `K` whenever `Q.P, i.fn, s ∈ K`. -/
theorem imageCode_mem_model {V : Set ZFSet.{u}} [TransitiveModel V] {P Q : ForcingPoset V}
    (i : CompleteEmbedding P Q) {θ K s : ZFSet.{u}} (hK : ElemModel V θ K)
    (hQK : Q.P ∈ K) (hIF : i.fn ∈ K) (hsK : s ∈ K) : i.imageCode s ∈ K := by
  have hD0 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∃ p ∈ ρ 1, ZFSet.pair p (ρ 0) ∈ ρ 2 := by
    pure_delta0
  exact hK.sep hD0 [s, i.fn] (by simp [hsK, hIF]) hQK fun _ _ ↦ Iff.rfl

/-- `i.mapCode s` (hence `i.internalHom` on codes) stays inside `K`. -/
theorem mapCode_mem_model {V : Set ZFSet.{u}} [TransitiveModel V] {P Q : ForcingPoset V}
    (i : CompleteEmbedding P Q) {θ K s : ZFSet.{u}} (hK : ElemModel V θ K)
    (hQK : Q.P ∈ K) (hQL : Q.le ∈ K) (hIF : i.fn ∈ K) (hsK : s ∈ K) : i.mapCode s ∈ K :=
  hull_mem_model hK hQK hQL (imageCode_mem_model i hK hQK hIF hsK)

/-- `P.openCode (i.internalRetract a).val` stays inside `K` when `P, Q, i.fn, Q.openCode a ∈ K`. -/
theorem retract_openCode_mem_model {V : Set ZFSet.{u}} [TransitiveModel V] {P Q : ForcingPoset V}
    (i : CompleteEmbedding P Q) {θ K : ZFSet.{u}} {a : Q.completion}
    (hK : ElemModel V θ K) (hPK : P.P ∈ K) (hPL : P.le ∈ K)
    (hQK : Q.P ∈ K) (hQL : Q.le ∈ K) (hIF : i.fn ∈ K) (haK : Q.openCode a.val ∈ K) :
    P.openCode (i.internalRetract a).val ∈ K := by
  have heq : P.openCode (i.internalRetract a).val =
      ZFSet.sep (fun p ↦ ∀ r ∈ P.P, P.Le r p →
        ∃ q ∈ Q.openCode a.val, ∃ u ∈ Q.P, ∃ t ∈ Q.P,
          ZFSet.pair r t ∈ i.fn ∧ Q.Le u t ∧ Q.Le u q) P.P := by
    ext p; rw [ZFSet.mem_sep]
    have hiff (r : ZFSet.{u}) (hrP : r ∈ P.P) :
        (∃ q ∈ Q.openCode a.val, ∃ u ∈ Q.P, ∃ t ∈ Q.P,
          ZFSet.pair r t ∈ i.fn ∧ Q.Le u t ∧ Q.Le u q) ↔
        i.values (RO.principal (P.cond r hrP)) ⊓ a.val ≠ ⊥ := by
      rw [i.values_cond hrP]
      constructor
      · rintro ⟨q, hq, u, huQ, t, _, hrt, hut, huq⟩
        have hteq : t = apply i.fn r := (apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hrt).symm
        refine RO.ne_bot_iff.mpr ⟨Q.cond u huQ, ?_, ?_⟩
        · exact RO.mem_of_le (hteq ▸ hut) (RO.mem_principal _)
        · exact (Q.mem_openCode huQ).mp (Q.openCode_down hq huq)
      · intro hne
        obtain ⟨u, hu⟩ := RO.ne_bot_iff.mp hne
        have huQ := (OrderDual.ofDual u).property
        obtain ⟨hu1, hu2⟩ := RO.mem_inf.mp hu
        obtain ⟨v, hvu, hvr⟩ := RO.mem_principal_iff.mp hu1 u le_rfl
        have hvQ := (OrderDual.ofDual v).property
        have hq : (OrderDual.ofDual v).val ∈ Q.openCode a.val :=
          (Q.mem_openCode hvQ).mpr (RO.mem_of_le hvu hu2)
        exact ⟨_, hq, _, hvQ, apply i.fn r, i.apply_mem_P hrP, i.graph_pair hrP, hvr,
          Q.le_refl _ hvQ⟩
    constructor
    · intro hp
      have hpP := P.openCode_subset _ hp
      refine ⟨hpP, fun r hrP hrp ↦ (hiff r hrP).mpr ?_⟩
      exact (i.mem_retract _).mp ((P.mem_openCode hpP).mp hp) (P.cond r hrP) hrp
    · rintro ⟨hpP, h⟩
      refine (P.mem_openCode hpP).mpr ((i.mem_retract _).mpr fun r hr ↦ ?_)
      have hrP := (OrderDual.ofDual r).property
      exact (hiff _ hrP).mp (h _ hrP hr)
  rw [heq]
  have hD0 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∀ r ∈ ρ 1, ZFSet.pair r (ρ 0) ∈ ρ 2 →
        ∃ q ∈ ρ 3, ∃ u ∈ ρ 4, ∃ t ∈ ρ 4,
          ZFSet.pair r t ∈ ρ 5 ∧ ZFSet.pair u t ∈ ρ 6 ∧ ZFSet.pair u q ∈ ρ 6 := by
    pure_delta0
  exact hK.sep hD0 [P.P, P.le, Q.openCode a.val, Q.P, i.fn, Q.le]
    (by simp [hPK, hPL, haK, hQK, hIF, hQL]) hPK fun _ _ ↦ Iff.rfl

end TopologyByExample.Forcing.Elementary
