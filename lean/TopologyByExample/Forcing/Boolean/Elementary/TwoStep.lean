/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.Generic
public import TopologyByExample.Forcing.Boolean.Factorization.Split
public import TopologyByExample.Forcing.Boolean.Total.Quotient
public import TopologyByExample.Forcing.Boolean.Quotient.Universal

/-!
# `IsElemGeneric` across `CompleteEmbedding`, `TwoStep.split`, and `Boolean` operations

1. Projection of `IsElemGeneric` along a `CompleteEmbedding i : CompleteEmbedding P Q`
   (`i.preimage G ∩ K`).
2. Coupling of `IsElemGeneric` across `TwoStep.split` (`TwoStep.Generics`) and
   `CompleteEmbedding.quotientStage`.
3. Closure and bridge-absoluteness of `P.hull`, `P.openCode` Boolean operations,
   `CompleteEmbedding.imageCode`, `CompleteEmbedding.mapCode`, and `retract` inside
   any `ElemModel V θ K`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Elementary

open TransitiveModel ForcingPoset

/-! ### 1. Projection along a `CompleteEmbedding` -/

/-- Projecting a `K`-generic filter `G` on `Q` back along a `CompleteEmbedding i : P ↪ Q`
with `P, Q, i.fn ∈ K` yields a `K`-generic filter on `P`. -/
theorem isElemGeneric_preimage {V : Set ZFSet.{u}} [TransitiveModel V]
    {P Q : ForcingPoset V} (i : CompleteEmbedding P Q) {θ K : ZFSet.{u}}
    (hK : ElemModel V θ K) (hPK : P.P ∈ K) (hPLe : P.le ∈ K) (h1PK : P.one ∈ K)
    (hQK : Q.P ∈ K) (hQLe : Q.le ∈ K) (hIF : i.fn ∈ K)
    {G : Set ZFSet.{u}} (hG : IsElemGeneric Q K G) :
    IsElemGeneric P K { p | p ∈ i.preimage G ∧ p ∈ K } := by
  have h1 : P.one ∈ i.preimage G := ⟨P.one_mem_P, i.map_one.symm ▸ hG.one_mem⟩
  refine ⟨fun p hp ↦ ⟨hp.1.1, hp.2⟩, ⟨h1, h1PK⟩, ?_, ?_, ?_⟩
  · rintro p r ⟨hp, _⟩ hrP hrK hle
    exact ⟨⟨hrP, hG.upward hp.2 (i.apply_mem_P hrP) (hK.lookup hIF hrK)
      (i.mono p hp.1 r hrP hle)⟩, hrK⟩
  · rintro p r ⟨⟨hpP, hpG⟩, hpK⟩ ⟨⟨hrP, hrG⟩, hrK⟩
    have hD0 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        (∃ s ∈ ρ 1, ZFSet.pair s (ρ 5) ∈ ρ 2 ∧ ZFSet.pair s (ρ 6) ∈ ρ 2 ∧
          ∃ t ∈ ρ 3, ZFSet.pair s t ∈ ρ 7 ∧ ZFSet.pair (ρ 0) t ∈ ρ 4) ∨
        (¬ ∃ u ∈ ρ 3, ∃ t ∈ ρ 3, ZFSet.pair (ρ 5) t ∈ ρ 7 ∧
          ZFSet.pair u (ρ 0) ∈ ρ 4 ∧ ZFSet.pair u t ∈ ρ 4) ∨
        (¬ ∃ u ∈ ρ 3, ∃ t ∈ ρ 3, ZFSet.pair (ρ 6) t ∈ ρ 7 ∧
          ZFSet.pair u (ρ 0) ∈ ρ 4 ∧ ZFSet.pair u t ∈ ρ 4) := by
      pure_delta0
    have hcompat_iff (q a : ZFSet.{u}) (haP : a ∈ P.P) :
        (∃ u ∈ Q.P, ∃ t ∈ Q.P, ZFSet.pair a t ∈ i.fn ∧ Q.Le u t ∧ Q.Le u q) ↔
          Q.Compat q (apply i.fn a) := by
      constructor
      · rintro ⟨u, huQ, t, _, hat, hut, huq⟩
        exact ⟨u, huQ, huq, apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hat ▸ hut⟩
      · rintro ⟨u, huQ, huq, hua⟩
        exact ⟨u, huQ, apply i.fn a, i.apply_mem_P haP, i.graph_pair haP, hua, huq⟩
    let E := ZFSet.sep (fun q ↦
      (∃ s ∈ P.P, P.Le s p ∧ P.Le s r ∧ Q.Le q (apply i.fn s)) ∨
      ¬ Q.Compat q (apply i.fn p) ∨ ¬ Q.Compat q (apply i.fn r)) Q.P
    have hEK : E ∈ K := hK.sep hD0 [P.P, P.le, Q.P, Q.le, p, r, i.fn]
      (by simp [hPK, hPLe, hQK, hQLe, hpK, hrK, hIF]) hQK fun q _ ↦ by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine or_congr ?_ (or_congr ?_ ?_)
        · refine exists_congr fun s ↦ and_congr_right fun hsP ↦
            and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
          exact ⟨fun ⟨t, _, hst, hqt⟩ ↦
              apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hst ▸ hqt,
            fun hqs ↦ ⟨apply i.fn s, i.apply_mem_P hsP, i.graph_pair hsP, hqs⟩⟩
        · exact not_congr <| (exists_congr fun u ↦ and_congr_right fun _ ↦
            exists_congr fun t ↦ and_congr_right fun _ ↦
            and_congr_right fun _ ↦ and_comm).trans (hcompat_iff q p hpP)
        · exact not_congr <| (exists_congr fun u ↦ and_congr_right fun _ ↦
            exists_congr fun t ↦ and_congr_right fun _ ↦
            and_congr_right fun _ ↦ and_comm).trans (hcompat_iff q r hrP)
    have hED : Q.IsDense E := fun q hq ↦ by
      by_cases hc1 : Q.Compat q (apply i.fn p)
      · obtain ⟨u, huQ, huq, hup⟩ := hc1
        by_cases hc2 : Q.Compat u (apply i.fn r)
        · obtain ⟨v, hvQ, hvu, hvr⟩ := hc2
          obtain ⟨s, hsP, hred⟩ := i.reduction v hvQ
          have hsp : P.Compat s p := by
            obtain ⟨w, hwQ, hws, hwv⟩ := hred s hsP (P.le_refl s hsP)
            exact i.compat_of_apply hsP hpP ⟨w, hwQ, hws, hwv.trans (hvu.trans hup)⟩
          obtain ⟨s₁, hs₁P, hs₁s, hs₁p⟩ := hsp
          have hs₁r : P.Compat s₁ r := by
            obtain ⟨w, hwQ, hws₁, hwv⟩ := hred s₁ hs₁P hs₁s
            exact i.compat_of_apply hs₁P hrP ⟨w, hwQ, hws₁, hwv.trans hvr⟩
          obtain ⟨s₂, hs₂P, hs₂1, hs₂r⟩ := hs₁r
          obtain ⟨w, hwQ, hws₂, hwv⟩ := hred s₂ hs₂P (hs₂1.trans hs₁s)
          exact ⟨w, ZFSet.mem_sep.mpr ⟨hwQ, .inl ⟨s₂, hs₂P, hs₂1.trans hs₁p, hs₂r, hws₂⟩⟩,
            hwv.trans (hvu.trans huq)⟩
        · exact ⟨u, ZFSet.mem_sep.mpr ⟨huQ, .inr (.inr hc2)⟩, huq⟩
      · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr (.inl hc1)⟩, Q.le_refl q hq⟩
    obtain ⟨q, hqG, hqE⟩ := hG.meets_dense E hEK hED
    rcases (ZFSet.mem_sep.mp hqE).2 with ⟨s, hsP, hsp, hsr, hqs⟩ | hnc | hnc
    · have hW0 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
          ρ 0 ∈ ρ 1 ∧ ZFSet.pair (ρ 0) (ρ 3) ∈ ρ 2 ∧ ZFSet.pair (ρ 0) (ρ 4) ∈ ρ 2 ∧
          ∃ t ∈ ρ 5, ZFSet.pair (ρ 0) t ∈ ρ 6 ∧ ZFSet.pair (ρ 7) t ∈ ρ 8 := by
        pure_delta0
      obtain ⟨s', hs'K, hs'P, hs'p, hs'r, t, _, hst, hqt⟩ := hK.find hW0
        [P.P, P.le, p, r, Q.P, i.fn, q, Q.le]
        (by simp [hPK, hPLe, hpK, hrK, hQK, hIF, hG.subset_K hqG, hQLe])
        (P := fun s' ↦ s' ∈ P.P ∧ P.Le s' p ∧ P.Le s' r ∧
          ∃ t ∈ Q.P, ZFSet.pair s' t ∈ i.fn ∧ Q.Le q t)
        (fun _ _ ↦ by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]; rfl)
        ⟨s, hK.down (hK.member hPK) hsP, hsP, hsp, hsr,
          apply i.fn s, i.apply_mem_P hsP, i.graph_pair hsP, hqs⟩
      have hteq : t = apply i.fn s' := (apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hst).symm
      exact ⟨s', ⟨⟨hs'P, hG.upward hqG (i.apply_mem_P hs'P) (hK.lookup hIF hs'K) (hteq ▸ hqt)⟩,
        hs'K⟩, hs'p, hs'r⟩
    · exact (hnc (hG.compat hqG hpG)).elim
    · exact (hnc (hG.compat hqG hrG)).elim
  · intro D hDK hDD
    have hD0 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        ∃ p ∈ ρ 1, p ∈ ρ 2 ∧ ∃ t ∈ ρ 3, ZFSet.pair p t ∈ ρ 4 ∧ ZFSet.pair (ρ 0) t ∈ ρ 5 := by
      pure_delta0
    let E := ZFSet.sep (fun q ↦ ∃ p ∈ D, p ∈ P.P ∧ Q.Le q (apply i.fn p)) Q.P
    have hEK : E ∈ K := hK.sep hD0 [D, P.P, Q.P, i.fn, Q.le]
      (by simp [hDK, hPK, hQK, hIF, hQLe]) hQK fun q _ ↦ by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun p ↦ and_congr_right fun _ ↦ and_congr_right fun hpP ↦ ?_
        exact ⟨fun ⟨t, _, hpt, hqt⟩ ↦
            apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hpt ▸ hqt,
          fun hqp ↦ ⟨apply i.fn p, i.apply_mem_P hpP, i.graph_pair hpP, hqp⟩⟩
    have hED : Q.IsDense E := fun q hq ↦ by
      obtain ⟨p, hpP, hred⟩ := i.reduction q hq
      obtain ⟨d, hdD, hdp⟩ := hDD p hpP
      obtain ⟨w, hwQ, hwd, hwq⟩ := hred d hdp.mem_left hdp
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hwQ, d, hdD, hdp.mem_left, hwd⟩, hwq⟩
    obtain ⟨q, hqG, hqE⟩ := hG.meets_dense E hEK hED
    obtain ⟨p₀, hp₀D, hp₀P, hqp₀⟩ := (ZFSet.mem_sep.mp hqE).2
    have hW0 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        ρ 0 ∈ ρ 1 ∧ ρ 0 ∈ ρ 2 ∧ ∃ t ∈ ρ 3, ZFSet.pair (ρ 0) t ∈ ρ 4 ∧ ZFSet.pair (ρ 5) t ∈ ρ 6 := by
      pure_delta0
    obtain ⟨p, hpK, hpD, hpP, t, _, hpt, hqt⟩ := hK.find hW0 [D, P.P, Q.P, i.fn, q, Q.le]
      (by simp [hDK, hPK, hQK, hIF, hG.subset_K hqG, hQLe])
      (P := fun p ↦ p ∈ D ∧ p ∈ P.P ∧ ∃ t ∈ Q.P, ZFSet.pair p t ∈ i.fn ∧ Q.Le q t)
      (fun _ _ ↦ by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]; rfl)
      ⟨p₀, hK.down (hK.member hDK) hp₀D, hp₀D, hp₀P,
        apply i.fn p₀, i.apply_mem_P hp₀P, i.graph_pair hp₀P, hqp₀⟩
    have hteq : t = apply i.fn p := (apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hpt).symm
    exact ⟨p, ⟨⟨hpP, hG.upward hqG (i.apply_mem_P hpP) (hK.lookup hIF hpK) (hteq ▸ hqt)⟩, hpK⟩,
      hpD⟩

/-! ### 2. Absoluteness of Boolean operations inside `ElemModel` -/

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
