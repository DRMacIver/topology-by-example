/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FanCriterion2.Branchwise
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Joining two tables above a finite sequence

We join two tables at the finite sequences which extend a given sequence `t`. In a generic extension
we choose for each `t` a condition and an interpretation of the joined table below this condition.
These choices can be made in the extension of an elementary submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PPointLimit PartitionTight
open RandomGuess (Table Proj Has)
open PartitionPromise (Widths Guide)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {b v : ℕ → ZFSet.{u}}
  {A B D Δ E K N U W X Z k r s t u θ : ZFSet.{u}}

/-- The set `U` is a value at `u` of the table which joins the values of `D` and `Z` at the
extensions of `t`. -/
def JoinAt (B D Z t r u U : ZFSet.{u}) : Prop :=
  ((∀ x ∈ t, x ∈ u) ∧ ∃ X ∈ B, ∃ X' ∈ B, ZFSet.pair r (ZFSet.pair u X) ∈ D ∧
    ZFSet.pair r (ZFSet.pair u X') ∈ Z ∧ (∀ a ∈ U, a ∈ X ∨ a ∈ X') ∧ (∀ a ∈ X, a ∈ U) ∧
      ∀ a ∈ X', a ∈ U) ∨
  (¬ (∀ x ∈ t, x ∈ u) ∧ ZFSet.pair r (ZFSet.pair u U) ∈ D)

/-- The joined table. -/
noncomputable def joint (A B QP D Z t : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ r ∈ QP, ∃ u ∈ finSeqs A, ∃ U ∈ B, ∃ c ∈ ZFSet.prod (finSeqs A) B,
    c = ZFSet.pair u U ∧ z = ZFSet.pair r c ∧ JoinAt B D Z t r u U)
      (ZFSet.prod QP (ZFSet.prod (finSeqs A) B))

theorem mem_joint {QP : ZFSet.{u}} : ZFSet.pair r (ZFSet.pair u U) ∈ joint A B QP D Z t ↔
    r ∈ QP ∧ u ∈ finSeqs A ∧ U ∈ B ∧ JoinAt B D Z t r u U := by
  constructor
  · intro h
    obtain ⟨-, r', hr, u', hu, U', hU, _, -, rfl, he, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, he₁⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    exact ⟨hr, hu, hU, h⟩
  · rintro ⟨hr, hu, hU, h⟩
    have hc := ZFSet.pair_mem_prod.mpr ⟨hu, hU⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hr, hc⟩, r, hr, u, hu, U, hU, _, hc, rfl,
      rfl, h⟩

theorem joint_mem {QP : ZFSet.{u}} (hS : finSeqs A ∈ V) (hB : B ∈ V) (hQ : QP ∈ V) (hD : D ∈ V)
    (hZ : Z ∈ V) (ht : t ∈ V) : joint A B QP D Z t ∈ V := by
  have h1 := prod_mem hS hB
  exact sep_mem_of_definable (by unfold JoinAt; zfdef) (prod_mem hQ h1)

theorem joint_in {QP : ZFSet.{u}} (hm : Model V θ N) (hS : finSeqs A ∈ N) (hB : B ∈ N)
    (hQ : QP ∈ N) (hD : D ∈ N) (hZ : Z ∈ N) (ht : t ∈ N) : joint A B QP D Z t ∈ N := by
  have h1 := RandomGuess.prod_in hm hS hB
  have hne : ∃ a, a ∈ N := ⟨_, hS⟩
  exact sep_mem_model hm (RandomGuess.prod_in hm hQ h1) (by unfold JoinAt; bdef hne)

/-- The joined value is a union at extensions of `t`. -/
theorem JoinAt.eq_union (h : JoinAt B D Z t r u U) (htu : t ⊆ u) : ∃ X ∈ B, ∃ X' ∈ B,
    ZFSet.pair r (ZFSet.pair u X) ∈ D ∧ ZFSet.pair r (ZFSet.pair u X') ∈ Z ∧ U = X ∪ X' := by
  rcases h with ⟨-, X, hX, X', hX', h1, h2, h3, h4, h5⟩ | ⟨h, -⟩
  · refine ⟨X, hX, X', hX', h1, h2, ZFSet.ext fun a ↦ ⟨fun h ↦ ZFSet.mem_union.mpr (h3 a h),
      fun h ↦ (ZFSet.mem_union.mp h).elim (h4 a) (h5 a)⟩⟩
  · exact (h fun x hx ↦ htu hx).elim

/-- The joined value is the value of the first table at other sequences. -/
theorem JoinAt.of_not (h : JoinAt B D Z t r u U) (htu : ¬ t ⊆ u) :
    ZFSet.pair r (ZFSet.pair u U) ∈ D := by
  rcases h with ⟨h, -⟩ | ⟨-, h⟩
  · exact (htu fun x hx ↦ h x hx).elim
  · exact h

/-- The joined value contains the value of the first table. -/
theorem JoinAt.left {Q : ForcingPoset V} {C : ZFSet.{u}} (h : JoinAt B D Z t r u U)
    (hD : Table Q (finSeqs A) B C D) (hX : ZFSet.pair r (ZFSet.pair u X) ∈ D) : X ⊆ U := by
  by_cases htu : t ⊆ u
  · obtain ⟨X₁, -, X₂, -, h1, -, rfl⟩ := h.eq_union htu
    obtain rfl := hD.unique h1 hX
    exact fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  · obtain rfl := hD.unique (h.of_not htu) hX
    exact fun _ h ↦ h

/-- The joined value contains the value of the second table at extensions of `t`. -/
theorem JoinAt.right {Q : ForcingPoset V} {C : ZFSet.{u}} (h : JoinAt B D Z t r u U) (htu : t ⊆ u)
    (hZ : Table Q (finSeqs A) B C Z) (hX : ZFSet.pair r (ZFSet.pair u X) ∈ Z) : X ⊆ U := by
  obtain ⟨X₁, -, X₂, -, -, h1, rfl⟩ := h.eq_union htu
  obtain rfl := hZ.unique h1 hX
  exact fun _ h ↦ ZFSet.mem_union.mpr (.inr h)

/-- Joining two tables gives a table of the next width. -/
theorem Tab.joint {Q : ForcingPoset V} (hW : Widths V A B K W) {m : ℕ}
    (hD : Tab A B W Q (zfNat m) D) (hZ : Tab A B W Q (zfNat m) Z) :
    Tab A B W Q (zfNat (m + 1)) (joint A B Q.P D Z t) := by
  have small {r u U : ZFSet.{u}} (h : JoinAt B D Z t r u U) :
      ZFSet.pair (zfNat (m + 1)) (ZFSet.pair u U) ∈ W := by
    by_cases htu : t ⊆ u
    · obtain ⟨X, -, X', -, h1, h2, rfl⟩ := h.eq_union htu
      exact hW.union ((mem_slice hW).mp (hD.small h1)) ((mem_slice hW).mp (hZ.small h2))
    · exact hW.mono ((mem_slice hW).mp (hD.small (h.of_not htu)))
  refine ⟨ZFSet.sep_subset, fun {p q x} hle h₀ ↦ ?_, fun {r u U U'} h h' ↦ ?_, fun h ↦ ?_,
    fun r hr u hu ↦ ?_⟩
  · obtain ⟨-, r, hr, u, hu, U, hU, _, -, rfl, he, h⟩ := ZFSet.mem_sep.mp h₀
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    refine mem_joint.mpr ⟨hle.mem_left, hu, hU, ?_⟩
    rcases h with ⟨h, X, hX, X', hX', h1, h2, h3⟩ | ⟨h, h1⟩
    · exact .inl ⟨h, X, hX, X', hX', hD.down hle h1, hZ.down hle h2, h3⟩
    · exact .inr ⟨h, hD.down hle h1⟩
  · obtain ⟨-, -, -, h⟩ := mem_joint.mp h
    obtain ⟨-, -, -, h'⟩ := mem_joint.mp h'
    by_cases htu : t ⊆ u
    · obtain ⟨X, -, X', -, h1, h2, rfl⟩ := h.eq_union htu
      obtain ⟨Y, -, Y', -, h3, h4, rfl⟩ := h'.eq_union htu
      rw [hD.unique h1 h3, hZ.unique h2 h4]
    · exact hD.unique (h.of_not htu) (h'.of_not htu)
  · exact (mem_slice hW).mpr (small (mem_joint.mp h).2.2.2)
  · obtain ⟨r₁, X, h1, h2⟩ := hD.dense r hr u hu
    by_cases htu : t ⊆ u
    · obtain ⟨r₂, X', h3, h4⟩ := hZ.dense r₁ h1.mem_left u hu
      have h5 : JoinAt B D Z t r₂ u (X ∪ X') := .inl ⟨fun x hx ↦ htu hx, X, (hD.mem h2).2.2, X',
        (hZ.mem h4).2.2, hD.down h3 h2, h4, fun a h ↦ ZFSet.mem_union.mp h,
        fun a h ↦ ZFSet.mem_union.mpr (.inl h), fun a h ↦ ZFSet.mem_union.mpr (.inr h)⟩
      obtain ⟨_, -, _, -, U, hU, he⟩ := hW.sub _ (small h5)
      obtain ⟨-, he₁⟩ := ZFSet.pair_inj.mp he
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he₁
      exact ⟨r₂, _, h3.trans h1, mem_joint.mpr ⟨h3.mem_left, hu, hU, h5⟩⟩
    · exact ⟨r₁, X, h1, mem_joint.mpr ⟨h1.mem_left, hu, (hD.mem h2).2.2,
        .inr ⟨fun h ↦ htu fun x hx ↦ h x hx, h2⟩⟩⟩

/-! ### Choices in the generic extension -/

/-- A condition `r` below `s` follows the interpretation up to `t` and lies in the set `Δ` with some
extension of `t`, and `mem` is an interpretation of the joined table below `r`. -/
def SpreadAt (S B QP Ql R 𝔾 E D Z Δ s t : ZFSet.{u})
    (mem : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∃ r ∈ QP, ZFSet.pair r s ∈ Ql ∧ (∃ w ∈ 𝔾, ZFSet.pair r w ∈ R) ∧
    (∀ t' ∈ S, (∀ x ∈ t', x ∈ t) → ∃ X ∈ B, (∃ w ∈ 𝔾, ZFSet.pair w (ZFSet.pair t' X) ∈ E) ∧
      ZFSet.pair r (ZFSet.pair t' X) ∈ D) ∧
    (∃ t' ∈ S, (∀ x ∈ t, x ∈ t') ∧ ZFSet.pair r t' ∈ Δ) ∧
    (∀ r' ∈ QP, ∀ u ∈ S, ∀ X ∈ B, mem r' u X → r' = r) ∧
    (∀ u ∈ S, ∀ X ∈ B, ∀ X' ∈ B, mem r u X → mem r u X' → X = X') ∧
    ∀ u ∈ S, ∃ r' ∈ QP, ZFSet.pair r' r ∈ Ql ∧ (∃ w ∈ 𝔾, ZFSet.pair r' w ∈ R) ∧
      ∀ t' ∈ S, (∀ x ∈ t', x ∈ u) → ∃ X ∈ B, mem r t' X ∧ JoinAt B D Z t r' t' X

/-- Membership of quadruples, by a formula. -/
def Quad (C J Ω t r u X : ZFSet.{u}) : Prop :=
  ∃ c ∈ C, c = ZFSet.pair u X ∧ ∃ y ∈ J, y = ZFSet.pair r c ∧ ZFSet.pair t y ∈ Ω

theorem quad_iff {S QP Ω : ZFSet.{u}} (hr : r ∈ QP) (hu : u ∈ S) (hX : X ∈ B) :
    Quad (ZFSet.prod S B) (ZFSet.prod QP (ZFSet.prod S B)) Ω t r u X ↔
      ZFSet.pair t (ZFSet.pair r (ZFSet.pair u X)) ∈ Ω := by
  constructor
  · rintro ⟨_, -, rfl, _, -, rfl, h⟩
    exact h
  · intro h
    have hc := ZFSet.pair_mem_prod.mpr ⟨hu, hX⟩
    exact ⟨_, hc, rfl, _, ZFSet.pair_mem_prod.mpr ⟨hr, hc⟩, rfl, h⟩

section Generic

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {j : ZFSet.{u}}

/-- **Choices in the extension of the submodel** for all finite sequences. -/
theorem exists_spread (hW : Widths M.carrier A B K W) (hm : Model M.carrier θ N)
    (hIn : InN N A B K W) (hP : Has N P) (hQ : Has N Q) (hk : k ∈ N) (ho : P.one ∈ N)
    (hpr : Proj P Q k) {m : ℕ} (hEN : E ∈ N)
    (hD : Tab A B W Q (zfNat m) D) (hDN : D ∈ N) (hZ : Tab A B W Q (zfNat m) Z) (hZN : Z ∈ N)
    (hΔ : Δ ∈ N) (hΔd : ∀ r ∈ Q.P, ∀ t ∈ finSeqs A, ∃ r' ∈ Q.P, ∃ t' ∈ finSeqs A, Q.Le r' r ∧
      t ⊆ t' ∧ ZFSet.pair r' t' ∈ Δ)
    (hs : s ∈ Q.P) (hsN : s ∈ N) (hG : IsGeneric P G)
    (hm' : Model (M.extend P hG).carrier θ (genericSubmodel P N G))
    (hr : ∃ w ∈ G, Reads A B P Q k E D w s) :
    ∃ Ω ∈ genericSubmodel P N G, ∀ t ∈ finSeqs A,
      SpreadAt (finSeqs A) B Q.P Q.le (RandomGuess.resSet P Q k) (genericSet P G) E D Z Δ s t
        fun r u X ↦ ZFSet.pair t (ZFSet.pair r (ZFSet.pair u X)) ∈ Ω := by
  have hS := hIn.seqs
  have hB := hIn.values
  have hGm {x : ZFSet.{u}} : x ∈ genericSet P G ↔ x ∈ G := mem_genericSet hG.subset
  have up {x : ZFSet.{u}} (hx : x ∈ N) := RandomGuess.sub_extend hm ho hG.one_mem hG hx
  have hRk := RandomGuess.resSet_in hm hP hQ hk
  have hRm {r w : ZFSet.{u}} (hr : r ∈ Q.P) (h : ZFSet.pair r w ∈ RandomGuess.resSet P Q k) :
      w = restrict r k := ((RandomGuess.mem_resSet hpr).mp h).2
  have hRm' {r : ZFSet.{u}} (hr : r ∈ Q.P) :
      ZFSet.pair r (restrict r k) ∈ RandomGuess.resSet P Q k :=
    (RandomGuess.mem_resSet hpr).mpr ⟨hr, rfl⟩
  have hSM := hm.trans hS
  have hBM := hm.trans hB
  have hkM := hm.trans hk
  have hDM := hm.trans hDN
  have hZM := hm.trans hZN
  have hΔM := hm.trans hΔ
  have hle := definable_le Q
  have hC := RandomGuess.prod_in hm hS hB
  have hJ := RandomGuess.prod_in hm hQ.carrier hC
  -- The choice for one sequence.
  have one (t) (ht : t ∈ finSeqs A) : ∃ Y ∈ powersetIn (M.extend P hG).carrier
      (ZFSet.prod Q.P (ZFSet.prod (finSeqs A) B)), SpreadAt (finSeqs A) B Q.P Q.le
        (RandomGuess.resSet P Q k) (genericSet P G) E D Z Δ s t
          fun r u X ↦ ZFSet.pair r (ZFSet.pair u X) ∈ Y := by
    have htM := trans hSM ht
    obtain ⟨w, hw, hr⟩ := hr
    obtain ⟨r₁, hr₁, h1, h2, h3⟩ := hr.follows hSM hBM (hm.trans hEN) hDM hkM hs hG hw ht
    have hQM := Q.P_mem
    have hr₁M := trans hQM hr₁
    obtain ⟨w', hw', ⟨r, hrQ, h4, rfl, t', ht', h5, h6⟩, -⟩ := hG.meets_definable_denseBelow h2
      (Q := fun w ↦ ∃ r ∈ Q.P, Q.Le r r₁ ∧ w = restrict r k ∧ ∃ t' ∈ finSeqs A, t ⊆ t' ∧
        ZFSet.pair r t' ∈ Δ) (by zfdef [hle]) fun v hv hvr ↦ by
        obtain ⟨r₂, h4, rfl⟩ := hpr.glue hr₁ hvr
        obtain ⟨r, hrQ, t', ht', h5, h6, h7⟩ := hΔd r₂ h4.mem_left t ht
        have h8 := hpr.mono h5
        exact ⟨_, h8.mem_left, h8, r, hrQ, h5.trans h4, rfl, t', ht', h6, h7⟩
    have hJt := Tab.joint (t := t) hW hD hZ
    have hJtM := joint_mem (QP := Q.P) hSM hBM Q.P_mem hDM hZM htM
    have hω : ZFSet.omega.{u} ∈ (M.extend P hG).carrier := omega_mem
    have h0 : (∅ : ZFSet.{u}) ∈ (M.extend P hG).carrier := trans hω (zfNat_mem_omega 0)
    obtain ⟨e, he, h7, h8, -⟩ := exists_follow hpr hSM hBM hkM hJt hJtM hG hrQ hw' h0
      fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim
    have hsub {x : ZFSet.{u}} (hx : x ∈ M.carrier) : x ∈ (M.extend P hG).carrier :=
      subset_genericExtension _ hG.one_mem hx
    have hC' := hsub (hm.trans hC)
    have hJ' := hsub (hm.trans hJ)
    have hrM' := hsub (trans Q.P_mem hrQ)
    let Y := ZFSet.sep (fun z ↦ ∃ c ∈ ZFSet.prod (finSeqs A) B, z = ZFSet.pair r c ∧ c ∈ e)
      (ZFSet.prod Q.P (ZFSet.prod (finSeqs A) B))
    have hY : Y ∈ (M.extend P hG).carrier := sep_mem_of_definable (by zfdef) hJ'
    have hYm {r' u X : ZFSet.{u}} (hr' : r' ∈ Q.P) (hu : u ∈ finSeqs A) (hX : X ∈ B) :
        ZFSet.pair r' (ZFSet.pair u X) ∈ Y ↔ r' = r ∧ ZFSet.pair u X ∈ e := by
      constructor
      · intro h
        obtain ⟨-, c, -, he, h⟩ := ZFSet.mem_sep.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨rfl, h⟩
      · rintro ⟨rfl, h⟩
        have hc := ZFSet.pair_mem_prod.mpr ⟨hu, hX⟩
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hr', hc⟩, _, hc, rfl, h⟩
    refine ⟨Y, (mem_powersetIn hJ').mpr ⟨hY, ZFSet.sep_subset⟩, r, hrQ, h4.trans h1,
      ⟨_, hGm.mpr hw', hRm' hrQ⟩, fun t₁ ht₁ h ↦ ?_, ⟨t', ht', fun x hx ↦ h5 hx, h6⟩,
      fun r' hr' u hu X hX h ↦ ((hYm hr' hu hX).mp h).1, fun u hu X hX X' hX' h h' ↦ ?_,
      fun u hu ↦ ?_⟩
    · obtain ⟨X, hX, ⟨w, hw, h9⟩, h10⟩ := h3 t₁ ht₁ fun x hx ↦ h x hx
      exact ⟨X, hX, ⟨w, hGm.mpr hw, h9⟩, hD.down h4 h10⟩
    · obtain ⟨X₀, -, -, h9⟩ := h7 u hu
      rw [h9 X ((hYm hrQ hu hX).mp h).2, h9 X' ((hYm hrQ hu hX').mp h').2]
    · obtain ⟨r', hr', h9, h10, h11⟩ := h8 u hu
      refine ⟨r', hr', h9, ⟨_, hGm.mpr h10, hRm' hr'⟩, fun t₁ ht₁ h ↦ ?_⟩
      obtain ⟨X, hX, h12, h13⟩ := h11 t₁ ht₁ fun x hx ↦ h x hx
      exact ⟨X, hX, (hYm hrQ ht₁ hX).mpr ⟨rfl, h12⟩, (mem_joint.mp h13).2.2.2⟩
  -- All choices together.
  have hGE : genericSet P G ∈ (M.extend P hG).carrier :=
    genericSet_mem_genericExtension P hG.toIsFilter
  have hsub {x : ZFSet.{u}} (hx : x ∈ N) : x ∈ (M.extend P hG).carrier :=
    subset_genericExtension _ hG.one_mem (hm.trans hx)
  have a1 := hsub hS
  have a2 := hsub hB
  have a3 := hsub hQ.carrier
  have a4 := hsub hQ.order
  have a5 := hsub hRk
  have a6 := hsub hEN
  have a7 := hsub hDN
  have a8 := hsub hZN
  have a9 := hsub hΔ
  have a10 := hsub hsN
  have a11 := hsub hC
  have a12 := hsub hJ
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable a1 (powersetIn_mem a12)
    (P := fun t Y ↦ SpreadAt (finSeqs A) B Q.P Q.le (RandomGuess.resSet P Q k) (genericSet P G)
      E D Z Δ s t fun r u X ↦ ZFSet.pair r (ZFSet.pair u X) ∈ Y)
    (by unfold SpreadAt JoinAt; zfdef) one
  let Ω₀ := ZFSet.pairSep (fun t y ↦ ∃ Y ∈ powersetIn (M.extend P hG).carrier
    (ZFSet.prod Q.P (ZFSet.prod (finSeqs A) B)), ZFSet.pair t Y ∈ F ∧ y ∈ Y) (finSeqs A)
      (ZFSet.prod Q.P (ZFSet.prod (finSeqs A) B))
  have a13 := powersetIn_mem a12
  have hΩ₀ : Ω₀ ∈ (M.extend P hG).carrier := pairSep_mem (by zfdef) a1 a12
  have hFp {t : ZFSet.{u}} (ht : t ∈ finSeqs A) : ZFSet.pair t (apply F t) ∈ F :=
    pair_apply_mem (isFunction_of_isFunc hFf) ((dom_eq_of_isFunc hFf).symm ▸ ht)
  have hΩm {t y : ZFSet.{u}} (ht : t ∈ finSeqs A) : ZFSet.pair t y ∈ Ω₀ ↔ y ∈ apply F t := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, he, Y, -, h1, h2⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain rfl := (isFunction_of_isFunc hFf).2 _ _ _ h1 (hFp ht)
      exact h2
    · intro h
      have h1 := apply_mem_codomain hFf ht
      exact ZFSet.mem_pairSep.mpr ⟨t, ht, y, ((mem_powersetIn a12).mp h1).2 h, rfl, _, h1, hFp ht,
        h⟩
  -- Reflection.
  have b1 := up hS
  have b2 := up hB
  have b3 := up hQ.carrier
  have b4 := up hQ.order
  have b5 := up hRk
  have b6 := up hEN
  have b7 := up hDN
  have b8 := up hZN
  have b9 := up hΔ
  have b10 := up hsN
  have b11 := up hC
  have b12 := up hJ
  have b13 := RandomGuess.genericSet_extend hm ho hG.one_mem hP.carrier hG
  have hne : ∃ a, a ∈ genericSubmodel P N G := ⟨_, b1⟩
  have hquad {Ω t : ZFSet.{u}} :
      SpreadAt (finSeqs A) B Q.P Q.le (RandomGuess.resSet P Q k) (genericSet P G) E D Z Δ s t
        (Quad (ZFSet.prod (finSeqs A) B) (ZFSet.prod Q.P (ZFSet.prod (finSeqs A) B)) Ω t) ↔
      SpreadAt (finSeqs A) B Q.P Q.le (RandomGuess.resSet P Q k) (genericSet P G) E D Z Δ s t
        fun r u X ↦ ZFSet.pair t (ZFSet.pair r (ZFSet.pair u X)) ∈ Ω := by
    refine exists_congr fun r ↦ and_congr_right fun hr ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr ?_
        (and_congr ?_ ?_)
    · exact forall₂_congr fun r' hr' ↦ forall₂_congr fun u hu ↦ forall₂_congr fun X hX ↦
        imp_congr_left (quad_iff hr' hu hX)
    · exact forall₂_congr fun u hu ↦ forall₂_congr fun X hX ↦ forall₂_congr fun X' hX' ↦
        imp_congr (quad_iff hr hu hX) (imp_congr_left (quad_iff hr hu hX'))
    · exact forall₂_congr fun u hu ↦ exists_congr fun r' ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ forall₂_congr fun t' ht' ↦
          imp_congr_right fun _ ↦ exists_congr fun X ↦ and_congr_right fun hX ↦
            and_congr_left fun _ ↦ quad_iff hr ht' hX
  obtain ⟨Ω, hΩ, h⟩ := exists_mem_model hm' (RandomGuess.prod_in hm' b1 b12) (R := fun Ω ↦
    ∀ t ∈ finSeqs A, SpreadAt (finSeqs A) B Q.P Q.le (RandomGuess.resSet P Q k) (genericSet P G)
      E D Z Δ s t (Quad (ZFSet.prod (finSeqs A) B) (ZFSet.prod Q.P (ZFSet.prod (finSeqs A) B)) Ω t))
    (by unfold SpreadAt JoinAt Quad; bdef hne) hΩ₀ (fun z hz ↦ by
      obtain ⟨t, ht, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ht, hy⟩) fun t ht ↦ hquad.mpr (by
        have h := hFs t ht
        simpa only [hΩm ht] using h)
  exact ⟨Ω, hΩ, fun t ht ↦ hquad.mp (h t ht)⟩

end Generic

end TopologyByExample.Forcing.FanIteration
