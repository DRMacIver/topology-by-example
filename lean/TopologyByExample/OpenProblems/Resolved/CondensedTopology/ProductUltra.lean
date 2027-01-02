/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
public import TopologyByExample.Forcing.Combinatorics.InfiniteSets
import TopologyByExample.Forcing.Combinatorics.FiniteCover
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Ultrafilters containing a given family, and their Mathias reals

A family of sets of natural numbers in a transitive model, of which any finitely many have
arbitrarily large common elements, is contained in a nonprincipal ultrafilter of the model. The
Mathias–Prikry forcing of an ultrafilter adds an infinite set which is almost contained in all
members of the ultrafilter. Hence it decides all sets of natural numbers of the model.

The first construction follows `TopologyByExample.Forcing.RandomFree.Ultra`, by Codex (OpenAI's AI
model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProductModel

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {U : ZFSet.{u}}

/-- A nonprincipal ultrafilter on the natural numbers in the sense of a model. -/
structure Ultra (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u}) : Prop where
  /-- The members are sets of natural numbers. -/
  sub : U ⊆ powersetIn V ZFSet.omega
  /-- The members are unbounded. -/
  often : ∀ A ∈ U, ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ∈ n ∧ n ∈ A
  /-- Closure under intersections. -/
  inter : ∀ A ∈ U, ∀ B ∈ U, A ∩ B ∈ U
  /-- Each set or its complement is a member. -/
  ultra : ∀ A ∈ powersetIn V ZFSet.omega, A ∈ U ∨ ZFSet.omega \ A ∈ U

/-- **Extension to an ultrafilter.** -/
theorem exists_ultra {I : ZFSet.{u}} (hI : I ∈ V) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hp : Definable2 V P) (h : ∀ F ∈ finSubsetsIn V I, ∀ k ∈ ZFSet.omega,
      ∃ n ∈ ZFSet.omega, k ∈ n ∧ ∀ i ∈ F, P i n) :
    ∃ U ∈ V, Ultra V U ∧ ∀ i ∈ I, ZFSet.sep (P i) ZFSet.omega ∈ U := by
  classical
  have hw := omega_mem (M := V)
  have he := powersetIn_mem hw
  let E := powersetIn V ZFSet.omega
  have hE {X : ZFSet.{u}} : X ∈ E ↔ X ∈ V ∧ X ⊆ ZFSet.omega := mem_powersetIn hw
  let A := ZFSet.sep (fun X ↦ ∃ k ∈ ZFSet.omega, (∀ n ∈ X, k ∉ n) ∨
    ∃ i ∈ I, ∀ n ∈ X, k ∈ n → ¬ P i n) E
  have ha : A ∈ V := sep_mem_of_definable (by zfdef [hp]) he
  have hn (F) (hf : F ∈ finSubsetsIn V E) (hs : F ⊆ A) : ∃ x ∈ ZFSet.omega, ∀ X ∈ F, x ∉ X := by
    have hfin : Finite {X // X ∈ F} := finite_of_mem_finSubsetsIn he hf
    have hex (X : {X // X ∈ F}) : ∃ k : ℕ, (∀ n ∈ X.val, zfNat k ∉ n) ∨
        ∃ i ∈ I, ∀ n ∈ X.val, zfNat k ∈ n → ¬ P i n := by
      obtain ⟨-, k, hk, h⟩ := ZFSet.mem_sep.1 (hs X.property)
      obtain ⟨k, rfl⟩ := mem_omega_iff.1 hk
      exact ⟨k, h⟩
    choose k hk using hex
    have hb := (Set.finite_range k).bddAbove
    obtain ⟨K, hK⟩ := hb
    let i (X : {X // X ∈ F}) : Option ZFSet.{u} :=
      if h : ∃ i ∈ I, ∀ n ∈ X.val, zfNat (k X) ∈ n → ¬ P i n then some h.choose else none
    obtain ⟨G, hg, hGm⟩ := exists_mem_finSubsetsIn hI (S := {j | ∃ X, i X = some j})
      ((Set.finite_range i).preimage (Option.some_injective _).injOn |>.subset
        fun j ⟨X, h⟩ ↦ ⟨X, h⟩) (by
        rintro j ⟨X, hX⟩
        by_cases h : ∃ i ∈ I, ∀ n ∈ X.val, zfNat (k X) ∈ n → ¬ P i n
        · simp only [i, h, dite_eq_left, Option.some.injEq] at hX
          exact hX ▸ h.choose_spec.1
        · simp [i, h] at hX)
    obtain ⟨n, hnw, hKn, hnP⟩ := h G hg (zfNat K) (zfNat_mem_omega K)
    refine ⟨n, hnw, fun X hX hnX ↦ ?_⟩
    have hkn : zfNat (k ⟨X, hX⟩) ∈ n := by
      obtain ⟨m, rfl⟩ := mem_omega_iff.1 hnw
      exact zfNat_mem_iff.2 ((hK ⟨_, rfl⟩).trans_lt (zfNat_mem_iff.1 hKn))
    rcases hk ⟨X, hX⟩ with h1 | h1
    · exact h1 n hnX hkn
    · refine h1.choose_spec.2 n hnX hkn (hnP _ ((hGm _).2 ⟨⟨X, hX⟩, ?_⟩))
      simp only [i, h1, dite_eq_left]
  obtain ⟨J, hj, hAJ⟩ := FiniteCover.exists_maximal hw he ha ZFSet.sep_subset hn
  have covered {X F : ZFSet.{u}} (hx : X ∈ E) (hf : F ∈ finSubsetsIn V E) (hs : F ⊆ J)
      (hc : ∀ x ∈ X, ∃ Y ∈ F, x ∈ Y) : X ∈ J := by
    by_contra hno
    obtain ⟨G, hg, hgJ, hgx⟩ := hj.covers X hx hno
    obtain ⟨x, hx, hh⟩ := hj.avoids _ (union_mem_finSubsetsIn he hf hg)
      fun _ h ↦ (ZFSet.mem_union.1 h).elim (fun h ↦ hs h) (fun h ↦ hgJ h)
    by_cases h : x ∈ X
    · obtain ⟨Y, hy, hyx⟩ := hc x h
      exact hh Y (ZFSet.mem_union.2 (.inl hy)) hyx
    · obtain ⟨Y, hy, hyx⟩ := hgx x hx h
      exact hh Y (ZFSet.mem_union.2 (.inr hy)) hyx
  have one {X Y : ZFSet.{u}} (hy : Y ∈ J) (hx : X ∈ E) (hs : X ⊆ Y) : X ∈ J :=
    covered hx (singleton_mem_finSubsetsIn he (hj.sub hy))
      (fun Z hZ ↦ ZFSet.mem_singleton.1 hZ ▸ hy) fun x hx ↦ ⟨Y, ZFSet.mem_singleton.2 rfl, hs hx⟩
  have cp {X : ZFSet.{u}} (hx : X ∈ E) : ZFSet.omega \ X ∈ E :=
    hE.2 ⟨sdiff_mem hw (hE.1 hx).1, fun _ h ↦ (ZFSet.mem_sdiff.1 h).1⟩
  have two {X Y : ZFSet.{u}} (hx : X ∈ J) (hy : Y ∈ J) : insert X ({Y} : ZFSet.{u}) ⊆ J := by
    intro z hz
    rcases ZFSet.mem_insert_iff.1 hz with rfl | h
    · exact hx
    · rwa [ZFSet.mem_singleton.1 h]
  have hJ := hj.mem
  let U := ZFSet.sep (fun X ↦ ∃ Y ∈ J, ∀ n ∈ ZFSet.omega, n ∈ Y ↔ n ∉ X) E
  have hUJ {X : ZFSet.{u}} (hX : X ∈ E) : X ∈ U ↔ ZFSet.omega \ X ∈ J := by
    refine ZFSet.mem_sep.trans ((and_iff_right hX).trans ⟨?_, fun h ↦ ⟨_, h, fun n hn ↦ ?_⟩⟩)
    · rintro ⟨Y, hY, h⟩
      exact one hY (cp hX) fun n hn ↦ (h n (ZFSet.mem_sdiff.1 hn).1).2 (ZFSet.mem_sdiff.1 hn).2
    · rw [ZFSet.mem_sdiff]
      exact and_iff_right hn
  have hUE {X : ZFSet.{u}} (hX : X ∈ U) : X ∈ E := (ZFSet.mem_sep.1 hX).1
  refine ⟨U, sep_mem_of_definable (by zfdef) he, ⟨fun _ h ↦ hUE h, fun X hX k hk ↦ ?_,
    fun X hX Y hY ↦ ?_, fun X hX ↦ ?_⟩, fun i hi ↦ ?_⟩
  · have hXE := hUE hX
    by_contra! hno
    have hXA : X ∈ J := hAJ (ZFSet.mem_sep.2 ⟨hXE, k, hk, .inl fun n hn hkn ↦
      hno n ((hE.1 hXE).2 hn) hkn hn⟩)
    obtain ⟨x, hx, hh⟩ := hj.avoids _ (insert_mem_finSubsetsIn he hXE
      (singleton_mem_finSubsetsIn he (cp hXE))) (two hXA ((hUJ hXE).1 hX))
    exact hh _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.2 rfl))
      (ZFSet.mem_sdiff.2 ⟨hx, hh _ (ZFSet.mem_insert _ _)⟩)
  · have hXE := hUE hX
    have hYE := hUE hY
    have hXY : X ∩ Y ∈ E := hE.2 ⟨inter_mem (hE.1 hXE).1 (hE.1 hYE).1,
      fun _ h ↦ (hE.1 hXE).2 (ZFSet.mem_inter.1 h).1⟩
    refine (hUJ hXY).2 (covered (cp hXY) (insert_mem_finSubsetsIn he (cp hXE)
      (singleton_mem_finSubsetsIn he (cp hYE))) (two ((hUJ hXE).1 hX) ((hUJ hYE).1 hY))
        fun x hx ↦ ?_)
    obtain ⟨hx, hn⟩ := ZFSet.mem_sdiff.1 hx
    by_cases h : x ∈ X
    · exact ⟨_, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.2 rfl),
        ZFSet.mem_sdiff.2 ⟨hx, fun hy ↦ hn (ZFSet.mem_inter.2 ⟨h, hy⟩)⟩⟩
    · exact ⟨_, ZFSet.mem_insert _ _, ZFSet.mem_sdiff.2 ⟨hx, h⟩⟩
  · by_cases h : ZFSet.omega \ X ∈ J
    · exact .inl ((hUJ hX).2 h)
    refine .inr ((hUJ (cp hX)).2 ?_)
    obtain ⟨F, hF, hFJ, hc⟩ := hj.covers _ (cp hX) h
    refine covered (cp (cp hX)) hF hFJ fun x hx ↦ ?_
    obtain ⟨hx, h'⟩ := ZFSet.mem_sdiff.1 hx
    exact hc x hx h'
  · have hiV := trans hI hi
    have hS : ZFSet.sep (P i) ZFSet.omega ∈ E :=
      hE.2 ⟨sep_mem_of_definable (by zfdef [hp]) hw, ZFSet.sep_subset⟩
    refine (hUJ hS).2 (hAJ (ZFSet.mem_sep.2 ⟨cp hS, ∅, ZFSet.omega_zero, .inr ⟨i, hi,
      fun n hn _ hP ↦ ?_⟩⟩))
    obtain ⟨hn, h'⟩ := ZFSet.mem_sdiff.1 hn
    exact h' (ZFSet.mem_sep.2 ⟨hn, hP⟩)

namespace Ultra

variable (h : Ultra V U) {A B : ZFSet.{u}}
include h

theorem mem_iff (hA : A ∈ U) : A ∈ V ∧ A ⊆ ZFSet.omega := (mem_powersetIn omega_mem).1 (h.sub hA)

theorem upward (hA : A ∈ U) (hB : B ∈ V) (hBw : B ⊆ ZFSet.omega) (hs : A ⊆ B) : B ∈ U := by
  refine (h.ultra B ((mem_powersetIn omega_mem).2 ⟨hB, hBw⟩)).resolve_right fun hn ↦ ?_
  obtain ⟨n, -, -, hn⟩ := h.often _ (h.inter _ hA _ hn) ∅ ZFSet.omega_zero
  obtain ⟨h1, h2⟩ := ZFSet.mem_inter.1 hn
  exact (ZFSet.mem_sdiff.1 h2).2 (hs h1)

/-- Finitely many members have arbitrarily large common elements. -/
theorem often_fin (hU : U ∈ V) {F : ZFSet.{u}} (hF : F ∈ finSubsetsIn V U) {k : ZFSet.{u}}
    (hk : k ∈ ZFSet.omega) : ∃ n ∈ ZFSet.omega, k ∈ n ∧ ∀ A ∈ F, n ∈ A := by
  have hw := omega_mem (M := V)
  have hwU : ZFSet.omega ∈ U := by
    refine (h.ultra _ ((mem_powersetIn hw).2 ⟨hw, fun _ h ↦ h⟩)).resolve_right fun hn ↦ ?_
    obtain ⟨n, -, -, hn⟩ := h.often _ hn ∅ ZFSet.omega_zero
    exact (ZFSet.mem_sdiff.1 hn).2 (ZFSet.mem_sdiff.1 hn).1
  have key (S : Set ZFSet.{u}) (hS : S.Finite) : (∀ A ∈ S, A ∈ U) →
      ∃ B ∈ U, ∀ A ∈ S, B ⊆ A := by
    induction S, hS using Set.Finite.induction_on with
    | empty => exact fun _ ↦ ⟨_, hwU, fun A hA ↦ hA.elim⟩
    | insert _ _ ih =>
      intro hs
      obtain ⟨B, hB, hBs⟩ := ih fun A hA ↦ hs A (.inr hA)
      refine ⟨_, h.inter _ (hs _ (.inl rfl)) _ hB, fun A hA n hn ↦ ?_⟩
      obtain ⟨h1, h2⟩ := ZFSet.mem_inter.1 hn
      rcases hA with rfl | hA
      · exact h1
      · exact hBs A hA h2
  obtain ⟨B, hB, hs⟩ := key {A | A ∈ F} (finite_of_mem_finSubsetsIn hU hF)
    fun A hA ↦ subset_of_mem_finSubsetsIn hU hF hA
  obtain ⟨n, hn, hkn, hnB⟩ := h.often B hB k hk
  exact ⟨n, hn, hkn, fun A hA ↦ hs A hA hnB⟩

end Ultra

/-- The set of the numbers in the stems of a filter. -/
def InStem (G : Set ZFSet.{u}) (n : ZFSet.{u}) : Prop := ∃ s F, ZFSet.pair s F ∈ G ∧ n ∈ s

/-- **Mathias reals.** The union of the stems is infinite, and it is almost contained in each member
of the ultrafilter. -/
theorem mathias_real (h : Ultra V U) (hU : U ∈ V) {G : Set ZFSet.{u}}
    (hG : IsGeneric (mathiasPrikryPoset V U hU) G) {Y : ZFSet.{u}}
    (hY : ∀ n, n ∈ Y ↔ InStem G n) :
    IsInfiniteSubOmega Y ∧ ∀ A ∈ U, AlmostSubset Y A := by
  have hw := omega_mem (M := V)
  have hS := finSubsetsIn_mem hw
  have hF := finSubsetsIn_mem hU
  have of {p : ZFSet.{u}} (hp : p ∈ (mathiasPrikryPoset V U hU).P) :
      ∃ s ∈ finSubsetsIn V ZFSet.omega, ∃ F ∈ finSubsetsIn V U, p = ZFSet.pair s F := by
    obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.1 hp
    exact ⟨s, hs, F, hF, rfl⟩
  have hYw : Y ⊆ ZFSet.omega := fun n hn ↦ by
    obtain ⟨s, F, hp, hns⟩ := (hY n).1 hn
    obtain ⟨s', hs', F', -, he⟩ := of (hG.subset hp)
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.1 he
    exact subset_of_mem_finSubsetsIn hw hs' hns
  refine ⟨⟨hYw, fun k hk ↦ ?_⟩, fun A hA ↦ ?_⟩
  · have hkV : k ∈ V := trans hw hk
    obtain ⟨p, hp, ⟨s, -, F, -, rfl, n, hn, hkn⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
      (Q := fun p ↦ ∃ s ∈ finSubsetsIn V ZFSet.omega, ∃ F ∈ finSubsetsIn V U,
        p = ZFSet.pair s F ∧ ∃ n ∈ s, k ∈ n) (by zfdef) fun q hq _ ↦ by
          obtain ⟨s, hs, F, hF, rfl⟩ := of hq
          obtain ⟨n, hn, hkn, hnF⟩ := h.often_fin hU hF hk
          have hs' := insert_mem_finSubsetsIn hw hn hs
          exact ⟨ZFSet.pair (insert n s) F, ZFSet.pair_mem_prod.2 ⟨hs', hF⟩,
            (mathiasPrikryPoset_le_iff hU _ _ _ _).2 ⟨hs', hF, hs, hF,
              fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun _ h ↦ h, fun m hm hms X hX ↦
                (ZFSet.mem_insert_iff.1 hm).elim (fun h ↦ h ▸ hnF X hX) fun h ↦ (hms h).elim⟩,
            _, hs', F, hF, rfl, n, ZFSet.mem_insert _ _, hkn⟩
    exact ⟨n, (hY n).2 ⟨s, F, hp, hn⟩, hkn⟩
  · have hAV := trans hU hA
    obtain ⟨p, hp, ⟨s, hs, F, -, rfl, hAF⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
      (Q := fun p ↦ ∃ s ∈ finSubsetsIn V ZFSet.omega, ∃ F ∈ finSubsetsIn V U,
        p = ZFSet.pair s F ∧ A ∈ F) (by zfdef) fun q hq _ ↦ by
          obtain ⟨s, hs, F, hF, rfl⟩ := of hq
          have hF' := insert_mem_finSubsetsIn hU hA hF
          exact ⟨ZFSet.pair s (insert A F), ZFSet.pair_mem_prod.2 ⟨hs, hF'⟩,
            (mathiasPrikryPoset_le_iff hU _ _ _ _).2 ⟨hs, hF', hs, hF, fun _ h ↦ h,
              fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun _ h h' ↦ (h' h).elim⟩,
            _, hs, _, hF', rfl, ZFSet.mem_insert _ _⟩
    obtain ⟨N, hN, hsN⟩ := finSubset_omega_bounded hs
    refine ⟨N, hN, fun n hn hNn ↦ ?_⟩
    obtain ⟨t, F', hq, hnt⟩ := (hY n).1 hn
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
    obtain ⟨r, hr', D, hD, rfl⟩ := of (hG.subset hr)
    exact ((mathiasPrikryPoset_le_iff hU _ _ _ _).1 hrp).2.2.2.2.2.2 n
      (((mathiasPrikryPoset_le_iff hU _ _ _ _).1 hrq).2.2.2.2.1 hnt)
      (fun h ↦ ZFSet.mem_asymm hNn (hsN n h)) A hAF

/-- Conditions with the same stem are compatible. -/
theorem mathias_compat (hU : U ∈ V) {s F D : ZFSet.{u}} (hs : s ∈ finSubsetsIn V ZFSet.omega)
    (hF : F ∈ finSubsetsIn V U) (hD : D ∈ finSubsetsIn V U) :
    (mathiasPrikryPoset V U hU).Compat (ZFSet.pair s F) (ZFSet.pair s D) := by
  have hE := union_mem_finSubsetsIn hU hF hD
  exact ⟨ZFSet.pair s (F ∪ D), ZFSet.pair_mem_prod.2 ⟨hs, hE⟩,
    (mathiasPrikryPoset_le_iff hU _ _ _ _).2 ⟨hs, hE, hs, hF, fun _ h ↦ h,
      fun _ h ↦ ZFSet.mem_union.2 (.inl h), fun _ h h' ↦ (h' h).elim⟩,
    (mathiasPrikryPoset_le_iff hU _ _ _ _).2 ⟨hs, hE, hs, hD, fun _ h ↦ h,
      fun _ h ↦ ZFSet.mem_union.2 (.inr h), fun _ h h' ↦ (h' h).elim⟩⟩

end TopologyByExample.Forcing.ProductModel
