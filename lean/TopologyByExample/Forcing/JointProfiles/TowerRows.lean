/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.Tests
public import TopologyByExample.Forcing.SouslinFree.Countable.Family
public import TopologyByExample.Forcing.JointProfiles.MathiasTowers
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.Internal.ElementarySeparation
import all TopologyByExample.Forcing.Layer010
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PPoint.Chain
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Towers and the preservation of rows

A tower is a sequence of infinite sets of naturals of length `ω₁` which decreases modulo finite
sets. Let `y` be the set at the place `d` of a tower. If a proper forcing adds no infinite
pseudointersection of the tower, then it preserves the complement of `y` as a set which meets all
infinite sets of a countable elementary submodel: either `d` belongs to the submodel, and then `y`
is an infinite set there which misses the complement, or `y` is almost contained in all sets of the
tower at places in the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel RowHitting ProperPreservation PPointLimit
open LaverHitting (choices)

variable {T W A D d w x y ξ η i θ N : ZFSet.{u}}

/-- The relation `T` is a tower on `w`: it relates each member of `w` to some infinite set of
naturals, and these sets decrease modulo finite sets. -/
structure IsTowerOn (w T : ZFSet.{u}) : Prop where
  mem : ∀ ξ x, ZFSet.pair ξ x ∈ T → ξ ∈ w ∧ IsInfiniteSubOmega x
  total : ∀ ξ ∈ w, ∃ x, ZFSet.pair ξ x ∈ T
  anti : ∀ ξ η x y, ZFSet.pair ξ x ∈ T → ZFSet.pair η y ∈ T → (ξ ∈ η ∨ ξ = η) → AlmostSubset y x

/-- No infinite set in `V` is almost contained in all sets of the tower. -/
@[expose] def FreeIn (V : Set ZFSet.{u}) (T : ZFSet.{u}) : Prop :=
  ∀ A ∈ V, IsInfiniteSubOmega A → ∃ ξ x, ZFSet.pair ξ x ∈ T ∧ ¬ AlmostSubset A x

theorem FreeIn.mono {V V' : Set ZFSet.{u}} (h : FreeIn V' T) (hs : V ⊆ V') : FreeIn V T :=
  fun A hA hi ↦ h A (hs hA) hi

theorem freeIn_iff {V : Set ZFSet.{u}} : FreeIn V T ↔ NoPseudointersection V (ran T) :=
  forall₃_congr fun _ _ _ ↦ ⟨fun ⟨ξ, x, h, h'⟩ ↦ ⟨x, mem_ran.mpr ⟨ξ, h⟩, h'⟩, fun ⟨x, hx, h'⟩ ↦
    have ⟨ξ, h⟩ := mem_ran.mp hx
    ⟨ξ, x, h, h'⟩⟩

/-- The rows of this relation are the final segments of the natural numbers. -/
noncomputable def tailRows : ZFSet.{u} :=
  ZFSet.pairSep (fun m i ↦ m ∈ i) ZFSet.omega ZFSet.omega

theorem pair_mem_tailRows {m : ZFSet.{u}} :
    ZFSet.pair m i ∈ tailRows ↔ m ∈ ZFSet.omega ∧ i ∈ ZFSet.omega ∧ m ∈ i :=
  Filling.pair_mem_pairSep

theorem tailRows_mem {V : Set ZFSet.{u}} [TransitiveModel V] : tailRows ∈ V :=
  pairSep_mem (by zfdef) omega_mem omega_mem

/-- The sets which meet all final segments are the infinite sets. -/
theorem meetsSet_tailRows : MeetsSet tailRows W ↔ IsInfiniteSubOmega W :=
  and_congr_right fun hW ↦ forall₂_congr fun _ hm ↦ exists_congr fun _ ↦
    and_congr_right fun hi ↦ pair_mem_tailRows.trans
      ⟨fun h ↦ h.2.2, fun h ↦ ⟨hm, hW hi, h⟩⟩

theorem nonemptyRows_tailRows : NonemptyRows (tailRows.{u}) := by
  refine ⟨fun z hz ↦ ?_, fun m hm ↦ ⟨_, ZFSet.omega_succ hm, pair_mem_tailRows.mpr
    ⟨hm, ZFSet.omega_succ hm, ZFSet.mem_insert _ _⟩⟩⟩
  obtain ⟨m, hm, i, hi, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hm, hi⟩

/-- A final segment of an infinite set is infinite. -/
theorem IsInfiniteSubOmega.segment {n : ZFSet.{u}} (h : IsInfiniteSubOmega W)
    (hn : n ∈ ZFSet.omega) : IsInfiniteSubOmega (ZFSet.sep (fun k ↦ n ∈ k) W) := by
  refine ⟨fun k hk ↦ h.1 (ZFSet.sep_subset hk), fun m hm ↦ ?_⟩
  obtain ⟨c, hc, hmax⟩ := omega_max hm hn
  obtain ⟨k, hk, hck⟩ := h.2 c hc
  obtain ⟨hmk, hnk⟩ := hmax k (h.1 hk) hck
  exact ⟨k, ZFSet.mem_sep.mpr ⟨hk, hnk⟩, hmk⟩

/-- If `W` is not almost contained in `x`, and `y` is almost contained in `x`, then `W` is not
contained in `y`. -/
private theorem exists_notMem (hy : AlmostSubset y x) (hW : ¬ AlmostSubset W x) :
    ∃ i ∈ W, i ∉ y := by
  by_contra! h
  obtain ⟨n, hn, h'⟩ := hy
  exact hW ⟨n, hn, fun k hk hnk ↦ h' k (h k hk) hnk⟩

/-- The set at a place beyond an elementary submodel contains no infinite set of the submodel. -/
theorem IsTowerOn.exists_outside {V : Set ZFSet.{u}} [TransitiveModel V]
    (h : IsTowerOn w T) (hf : FreeIn V T) (hm : Model V θ N) (hT : T ∈ N)
    (hsub : ∀ ξ ∈ N, ξ ∈ w → ξ ∈ d) (hd : ZFSet.pair d y ∈ T) (hW : W ∈ N)
    (hi : IsInfiniteSubOmega W) : ∃ i ∈ W, i ∉ y := by
  have hωN := elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hT⟩
  have ht := heredCardLtIn_isTransitive hm.mem hm.regular.1
  have hf' : PureFormula fun U (ρ : ℕ → ZFSet.{u}) ↦ ∃ x ∈ U, ZFSet.pair (ρ 0) x ∈ ρ 1 ∧
      ∀ n ∈ ρ 2, ∃ k ∈ ρ 3, n ∈ k ∧ ¬ k ∈ x := by
    open CanjarIteration in pure_terms
  obtain ⟨φ, hφ⟩ := hf'.exists_formula
  let ρ : ℕ → ZFSet.{u} := fun | 0 => T | 1 => ZFSet.omega | _ => W
  have hρ (j) : ρ j ∈ N := by rcases j with _ | _ | _ <;> assumption
  have tr (ξ) (hξ : ξ ∈ heredCardLtIn V θ) := hφ {z | z ∈ heredCardLtIn V θ}
    (fun _ _ hu hv ↦ ht _ hu hv) (envCons ξ ρ)
    (fun | 0 => hξ | j + 1 => hm.elem.2.2.1 (hρ j))
  obtain ⟨ξ, x, hx, hWx⟩ := hf W (hm.trans hW) hi
  have hsub' {ξ x : ZFSet.{u}} (hx : ZFSet.pair ξ x ∈ T) :
      ξ ∈ heredCardLtIn V θ ∧ x ∈ heredCardLtIn V θ := by
    have h1 := ht _ (ht _ (hm.elem.2.2.1 hT) hx)
    have h2 := ht _ (h1 (ZFSet.mem_pair.mpr (.inr rfl)))
    exact ⟨h2 (ZFSet.mem_pair.mpr (.inl rfl)), h2 (ZFSet.mem_pair.mpr (.inr rfl))⟩
  obtain ⟨ξ', hξN, hr⟩ := elemSubmodel_witness hm.elem.2.2 hρ ⟨ξ, (hsub' hx).1,
    (tr ξ (hsub' hx).1).mpr ⟨x, (hsub' hx).2, hx, fun n hn ↦ by
      by_contra! hno
      exact hWx ⟨n, hn, hno⟩⟩⟩
  obtain ⟨x', -, hx', hno⟩ := (tr ξ' (hm.elem.2.2.1 hξN)).mp hr
  refine exists_notMem (h.anti _ _ _ _ hx' hd (.inl (hsub _ hξN (h.mem _ _ hx').1)))
    fun ⟨n, hn, h⟩ ↦ ?_
  obtain ⟨k, hk, hnk, hkx⟩ := hno n hn
  exact hkx (h k hk hnk)

section Rows

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier}

/-- Below `p` arbitrarily large numbers outside a set of the tower at the place `ξ` can be read
from `D`. -/
private def EscapesAt (U : Set ZFSet.{u}) (T ω P le D p ξ : ZFSet.{u}) : Prop :=
  ∃ x ∈ U, ZFSet.pair ξ x ∈ T ∧ ∀ m ∈ ω, ∀ r ∈ P, ZFSet.pair r p ∈ le → ∃ i ∈ ω, m ∈ i ∧
    ¬ i ∈ x ∧ ∃ q ∈ P, ZFSet.pair q r ∈ le ∧ ∃ a ∈ P, ZFSet.pair q a ∈ le ∧ ZFSet.pair a i ∈ D

private theorem pure_escapesAt : PureFormula fun U (ρ : ℕ → ZFSet.{u}) ↦
    EscapesAt U (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 1) (ρ 0) := by
  unfold EscapesAt
  open CanjarIteration in pure_terms

/-- Below `p` arbitrarily large numbers outside some set of the tower can be read from `D`. -/
private def Escapes (U : Set ZFSet.{u}) (T ω P le D p : ZFSet.{u}) : Prop :=
  ∃ ξ ∈ U, EscapesAt U T ω P le D p ξ

private theorem pure_escapes : PureFormula fun U (ρ : ℕ → ZFSet.{u}) ↦
    Escapes U (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 0) :=
  pure_escapesAt.ex.of_iff fun _ _ _ _ ↦ Iff.rfl

private theorem escapes_iff {U : Set ZFSet.{u}} (hU : ∀ x ∈ U, ∀ y ∈ x, y ∈ U) (hT : T ∈ U)
    {ω P le p : ZFSet.{u}} : Escapes U T ω P le D p ↔ Escapes Set.univ T ω P le D p := by
  constructor
  · rintro ⟨ξ, -, x, -, h⟩
    exact ⟨ξ, trivial, x, trivial, h⟩
  · rintro ⟨ξ, -, x, -, hx, h⟩
    have h2 := hU _ (hU _ hT _ hx) _ (ZFSet.mem_pair.mpr (.inr rfl))
    exact ⟨ξ, hU _ h2 _ (ZFSet.mem_pair.mpr (.inl rfl)), x,
      hU _ h2 _ (ZFSet.mem_pair.mpr (.inr rfl)), hx, h⟩

/-- If the tower stays free, then the conditions which escape from one of its sets are dense. -/
private theorem dense_escapes (hT : T ∈ M.carrier)
    (hf : ∀ G (hG : IsGeneric Q G), FreeIn (M.extend Q hG).carrier T) (hD : D ∈ M.carrier)
    (ht : SetTable Q tailRows D) :
    ∀ p ∈ Q.P, ∃ q, Q.Le q p ∧ Escapes M.carrier T ZFSet.omega Q.P Q.le D q := by
  intro p hp
  obtain ⟨G, hG, hpG⟩ := exists_generic M Q hp
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  let V := (M.extend Q hG).carrier
  have hgV : genericSet Q G ∈ V := genericSet_mem_genericExtension Q hG.toIsFilter
  have hDV : D ∈ V := subset_genericExtension Q hG.one_mem hD
  let W := ZFSet.sep (fun i ↦ ∃ a ∈ genericSet Q G, ZFSet.pair a i ∈ D) ZFSet.omega
  have hWV : W ∈ V := sep_mem_of_definable (M := V) (by zfdef) omega_mem
  have hWm {i : ZFSet.{u}} : i ∈ W ↔ i ∈ ZFSet.omega ∧ ∃ a ∈ G, ZFSet.pair a i ∈ D := by
    simp only [W, ZFSet.mem_sep, mem_genericSet hG.subset]
  have hWi : IsInfiniteSubOmega W := by
    refine ⟨ZFSet.sep_subset, fun m hm ↦ ?_⟩
    let Z := ZFSet.sep (fun a ↦ ∃ i ∈ ZFSet.omega, m ∈ i ∧ ZFSet.pair a i ∈ D) Q.P
    have hmM := trans hω hm
    have hZ : Z ∈ M.carrier := sep_mem_of_definable (by zfdef) Q.P_mem
    obtain ⟨a, haG, haZ⟩ := hG.meets_dense Z hZ fun r hr ↦ by
      obtain ⟨i, hi, hmi, a, ha, har, hai⟩ := ht r hr m hm
      exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, i, hi, (pair_mem_tailRows.mp hmi).2.2, hai⟩, har⟩
    obtain ⟨-, i, hi, hmi, hai⟩ := ZFSet.mem_sep.mp haZ
    exact ⟨i, hWm.mpr ⟨hi, a, haG, hai⟩, hmi⟩
  obtain ⟨ξ, x, hx, hWx⟩ := hf G hG W hWV hWi
  have hxM : ξ ∈ M.carrier ∧ x ∈ M.carrier := by
    have h2 := trans (trans hT hx) (ZFSet.mem_pair.mpr (.inr rfl))
    exact ⟨trans h2 (ZFSet.mem_pair.mpr (.inl rfl)), trans h2 (ZFSet.mem_pair.mpr (.inr rfl))⟩
  have hle := Q.le_mem
  have hP := Q.P_mem
  have hxM' := hxM.2
  -- Below a condition which does not escape some condition bounds the numbers outside `x`.
  let B := ZFSet.sep (fun r ↦ ∃ m ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, m ∈ i → i ∉ x →
    ∀ q ∈ Q.P, ZFSet.pair q r ∈ Q.le → ∀ a ∈ Q.P, ZFSet.pair q a ∈ Q.le →
      ZFSet.pair a i ∉ D) Q.P
  have hB : B ∈ M.carrier := sep_mem_of_definable (by zfdef) Q.P_mem
  let Z := ZFSet.sep (fun r ↦ r ∈ B ∨ ∀ b ∈ B, ZFSet.pair b r ∉ Q.le) Q.P
  have hZ : Z ∈ M.carrier := sep_mem_of_definable (by zfdef) Q.P_mem
  obtain ⟨r, hrG, hrZ⟩ := hG.meets_dense Z hZ fun r hr ↦ by
    by_cases h : ∃ b ∈ B, ZFSet.pair b r ∈ Q.le
    · obtain ⟨b, hb, hbr⟩ := h
      exact ⟨b, ZFSet.mem_sep.mpr ⟨ZFSet.sep_subset hb, .inl hb⟩, hbr⟩
    · push Not at h
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr h⟩, .refl hr⟩
  rcases (ZFSet.mem_sep.mp hrZ).2 with hrB | hrB
  · obtain ⟨-, m, hm, hno⟩ := ZFSet.mem_sep.mp hrB
    refine (hWx ⟨m, hm, fun i hi hmi ↦ ?_⟩).elim
    obtain ⟨hiω, a, ha, hai⟩ := hWm.mp hi
    by_contra hix
    obtain ⟨q, hq, hqr, hqa⟩ := hG.directed hrG ha
    exact hno i hiω hmi hix q (hG.subset hq) hqr a (hG.subset ha) hqa hai
  · obtain ⟨q, -, hqr, hqp⟩ := hG.directed hrG hpG
    refine ⟨q, hqp, ξ, hxM.1, x, hxM.2, hx, fun m hm r' hr' hr'q ↦ ?_⟩
    by_contra! hno
    refine hrB r' (ZFSet.mem_sep.mpr ⟨hr', m, hm, fun i hi hmi hix q hq hqr a ha hqa hai ↦
      hno i hi hmi hix q hq hqr a ha hqa hai⟩) (Q.le_trans hr'q hqr)

/-- **Towers and rows.** A proper forcing which adds no infinite pseudointersection of a tower
preserves the complements of its members. -/
theorem IsTowerOn.rowPreservingAt (h : IsTowerOn (aleph1In M.carrier) T)
    (hQ : IsProperIn M.carrier Q)
    (hf : ∀ G (hG : IsGeneric Q G), FreeIn (M.extend Q hG).carrier T)
    (hd : ZFSet.pair d y ∈ T) :
    RowPreservingAt M.carrier Q tailRows T (ZFSet.omega \ y) := by
  intro θ N t hθ hr h1 hpow hel hP hle he hTN _ hit htN ht
  have hm : Model M.carrier θ N := ⟨hθ, hr, h1, hel⟩
  have hT := hm.trans hTN
  have htr := heredCardLtIn_isTransitive hθ hr.1
  have hωN := elemSubmodel_omega_mem hθ hr hm.omega hel.2.2 ⟨_, hP⟩
  -- The place `d` lies beyond the submodel.
  have hpl (ξ) (hξ : ξ ∈ N) (hξw : ξ ∈ aleph1In M.carrier) : ξ ∈ d := by
    have hdw := (h.mem _ _ hd).1
    have hno : d ∉ N := fun hdN ↦ by
      -- Otherwise some set at the place `d` belongs to the submodel and misses the complement.
      have hf' : PureFormula fun _ (ρ : ℕ → ZFSet.{u}) ↦ ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 2 :=
        (PureDelta0.pair_mem 1 0 2).toPureFormula
      obtain ⟨φ, hφ⟩ := hf'.exists_formula
      let ρ : ℕ → ZFSet.{u} := fun | 0 => d | _ => T
      have hρ (j) : ρ j ∈ N := by rcases j with _ | _ <;> assumption
      have tr (x) (hx : x ∈ heredCardLtIn M.carrier θ) := hφ
        {z | z ∈ heredCardLtIn M.carrier θ} (fun _ _ hu hv ↦ htr _ hu hv) (envCons x ρ)
        (fun | 0 => hx | j + 1 => hel.2.2.1 (hρ j))
      have hyH : y ∈ heredCardLtIn M.carrier θ := htr _ (htr _ (htr _ (hel.2.2.1 hTN) hd)
        (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl))
      obtain ⟨z, hzN, hz⟩ := elemSubmodel_witness hel.2.2 hρ ⟨y, hyH, (tr y hyH).mpr hd⟩
      have hz : ZFSet.pair d z ∈ T := (tr z (hel.2.2.1 hzN)).mp hz
      obtain ⟨n, hn, hzy⟩ := h.anti _ _ _ _ hd hz (.inr rfl)
      have hzi := (h.mem _ _ hz).2
      have hnN := elemSubmodel_omega_subset hθ hr hm.omega hel.2.2 ⟨_, hP⟩ hn
      have hWN : ZFSet.sep (fun k ↦ n ∈ k) z ∈ N :=
        elemSubmodel_sep_mem_of_pureDelta0 hθ hr hm.omega hel hzN (PureDelta0.mem 1 0) [n]
          (by simpa using hnN) fun _ _ ↦ Iff.rfl
      obtain ⟨k, hk, hky⟩ := hit _ hWN (meetsSet_tailRows.mpr
        (hzi.segment hn))
      obtain ⟨hkz, hnk⟩ := ZFSet.mem_sep.mp hk
      exact (ZFSet.mem_sdiff.mp hky).2 (hzy k hkz hnk)
    rcases (isOrdinal_aleph1In.mem hξw).mem_trichotomous (isOrdinal_aleph1In.mem hdw)
      with h' | rfl | h'
    · exact h'
    · exact (hno hξ).elim
    · exact (hno (elemSubmodel_countable_subset hθ hr hm.omega hel.2.2 hξ
        (isCountableIn_of_mem_aleph1In hξw) h')).elim
  obtain ⟨S, -, hSt, hS⟩ := hQ θ hθ hr h1 hpow N hel hP hle t ht htN
  refine ⟨S, hSt, hS, fun D hD htab r hrS ↦ ?_⟩
  -- The conditions which escape from the tower form a dense set in the submodel.
  let ρ : ℕ → ZFSet.{u} := fun | 0 => T | 1 => ZFSet.omega | 2 => Q.P | 3 => Q.le | _ => D
  have hρ (j) : ρ j ∈ N := by rcases j with _ | _ | _ | _ | _ <;> assumption
  obtain ⟨φ, hφ⟩ := pure_escapes.{u}.exists_formula
  let E := ZFSet.sep (Escapes M.carrier T ZFSet.omega Q.P Q.le D) Q.P
  have hEM : E ∈ M.carrier := by
    have hd : Definable1 M.carrier (Escapes M.carrier T ZFSet.omega Q.P Q.le D) :=
      (pure_escapes.toDefinable1 (M := M.carrier) [T, ZFSet.omega, Q.P, Q.le, D] (by
        simp only [List.mem_cons, List.not_mem_nil, or_false]
        rintro _ (rfl | rfl | rfl | rfl | rfl) <;>
          exact hm.trans (by assumption))).of_iff fun _ _ ↦ Iff.rfl
    exact sep_mem_of_definable hd Q.P_mem
  have hEN : E ∈ N := by
    refine elemSubmodel_sep_mem hel.2.2 htr (φ := φ) hρ hP (subset_mem_heredCardLtIn_of_mem hθ
      hr.1 hEM (hel.2.2.1 hP) ZFSet.sep_subset) ZFSet.sep_subset fun p hp ↦ ?_
    rw [hφ {z | z ∈ heredCardLtIn M.carrier θ} (fun _ _ hu hv ↦ htr _ hu hv) (envCons p ρ)
      (fun | 0 => htr _ (hel.2.2.1 hP) hp | j + 1 => hel.2.2.1 (hρ j)), ZFSet.mem_sep,
      and_iff_right hp]
    exact (escapes_iff (fun _ hu _ hv ↦ trans hu hv) hT).trans
      (escapes_iff (fun _ hu _ hv ↦ htr _ hu hv) (hel.2.2.1 hTN)).symm
  obtain ⟨e, he', hc⟩ := hS.2 E hEN ZFSet.sep_subset (fun p hp ↦ by
    obtain ⟨q, hq, hq'⟩ := dense_escapes hT hf (hm.trans hD) htab p hp
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hq.mem_left, hq'⟩, hq⟩) r hrS
  obtain ⟨heE, heN⟩ := ZFSet.mem_inter.mp he'
  -- The set of the tower can be found at a place in the submodel.
  obtain ⟨ξ, hξ, hesc⟩ := (escapes_iff (fun _ hu _ hv ↦ htr _ hu hv) (hel.2.2.1 hTN)).mpr
    ((escapes_iff (fun _ hu _ hv ↦ trans hu hv) hT).mp (ZFSet.mem_sep.mp heE).2)
  obtain ⟨ψ, hψ⟩ := pure_escapesAt.{u}.exists_formula
  have hρ' (j) : envCons e ρ j ∈ N := by cases j <;> [exact heN; exact hρ _]
  have tr (ξ) (hξ : ξ ∈ heredCardLtIn M.carrier θ) := hψ
    {z | z ∈ heredCardLtIn M.carrier θ} (fun _ _ hu hv ↦ htr _ hu hv) (envCons ξ (envCons e ρ))
    (fun | 0 => hξ | j + 1 => hel.2.2.1 (hρ' j))
  obtain ⟨ξ', hξN, hr'⟩ := elemSubmodel_witness hel.2.2 hρ' ⟨ξ, hξ, (tr ξ hξ).mpr hesc⟩
  obtain ⟨x, -, hx, hx'⟩ := (tr ξ' (hel.2.2.1 hξN)).mp hr'
  obtain ⟨n, hn, hyx⟩ := h.anti _ _ _ _ hx hd (.inl (hpl _ hξN (h.mem _ _ hx).1))
  obtain ⟨v, hv, hvr, hve⟩ := hc
  obtain ⟨i, hi, hni, hix, q, hq, hqv, a, ha, hqa, hai⟩ := hx' n hn v hv hve
  refine ⟨a, ZFSet.mem_sep.mpr ⟨ha, i, ZFSet.mem_sdiff.mpr ⟨hi, fun hiy ↦ hix (hyx i hiy hni)⟩,
    hai⟩, q, hq, Q.le_trans hqv hvr, hqa⟩

end Rows

end TopologyByExample.Forcing
