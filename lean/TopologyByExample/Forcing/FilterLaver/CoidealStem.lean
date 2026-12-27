/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
public import Mathlib.MeasureTheory.Covering.Besicovitch
public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.FilterLaver.CoidealProper
public import TopologyByExample.Forcing.FilterLaver.CoidealSequential
public import TopologyByExample.Forcing.Model.Sections
public import TopologyByExample.Forcing.PartitionForcing.Different.Copy
public import TopologyByExample.Forcing.StemForcing.Basic
import TopologyByExample.Forcing.Model.DependentChoice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Stems for Laver forcing with selective coideals

We consider copies of the Laver forcing given by a family of selective coideals, and we prove the
properties of the stems which concern one step: late immediate successors, decision along the
successors, and fronts. If the coideals satisfy a condition about sequences of infinite
sets, then there are rich sequences of sets of immediate successors.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CoidealTree

open TransitiveModel Mathias CreatureTower RandomKept.Stem
open PartitionForcing.Different (Copy)

variable {N : Set ZFSet.{u}} [TransitiveModel N]
  {A B C D F G X Y Z e s t u k l : ZFSet.{u}} {ℙ : ForcingPoset N}

/-- Each member of a coideal of the family contains the sections of a countable sequence of infinite
sets such that each subset meeting all of them in infinite sets is a member of the coideal. -/
def HasSequences (N : Set ZFSet.{u}) (C : ZFSet.{u}) : Prop :=
  ∀ t ∈ finSeqs ZFSet.omega, ∀ A ∈ sectionOf C t, ∃ E ∈ N,
    (∀ i ∈ ZFSet.omega, (∀ n ∈ ZFSet.omega, ZFSet.pair i n ∈ E → n ∈ A) ∧
      ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ∈ n ∧ ZFSet.pair i n ∈ E) ∧
    ∀ B ∈ N, B ⊆ A → (∀ i ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
      k ∈ n ∧ n ∈ B ∧ ZFSet.pair i n ∈ E) → B ∈ sectionOf C t

/-- The condition `X` of a copy corresponds to the condition `(t, F)`. -/
abbrev Lifts (e t F X : ZFSet.{u}) : Prop := ZFSet.pair (ZFSet.pair t F) X ∈ e

/-- The condition `X` of a copy corresponds to a condition with the stem `t`. -/
def StemOf (e X t : ZFSet.{u}) : Prop := ∃ F, Lifts e t F X

section

variable {hC : Family N C} (he : Copy (poset hC) ℙ e)

include he

/-- The parts of a condition of a copy. -/
theorem Lifts.parts (h : Lifts e t F X) : t ∈ finSeqs ZFSet.omega ∧ Body N C F ∧ X ∈ ℙ.P := by
  obtain ⟨h1, h2⟩ := he.mem_P h
  obtain ⟨s, hs, G, hG, h3⟩ := (mem_poset hC).mp h1
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h3
  exact ⟨hs, hG, h2⟩

/-- Every condition of a copy corresponds to a condition. -/
theorem exists_lifts (hX : X ∈ ℙ.P) : ∃ t F, Lifts e t F X := by
  obtain ⟨p, hp⟩ := he.surj X hX
  obtain ⟨s, -, G, -, rfl⟩ := (mem_poset hC).mp (he.mem_P hp).1
  exact ⟨s, G, hp⟩

/-- Every condition has a counterpart. -/
theorem Body.exists_lifts (hF : Body N C F) (ht : t ∈ finSeqs ZFSet.omega) :
    ∃ X, Lifts e t F X := he.image (hF.mem_P hC ht)

/-- The order of a copy. -/
theorem lifts_le (h : Lifts e t G Y) (h' : Lifts e s F X) :
    ℙ.Le Y X ↔ Reach s F t ∧ Thin t G F := by
  rw [← he.le _ _ _ _ h h']
  obtain ⟨ht, hG, -⟩ := h.parts he
  obtain ⟨hs, hF, -⟩ := h'.parts he
  refine ⟨fun h1 ↦ ?_, fun h1 ↦ hF.le hC hs hG ht h1.1 h1.2⟩
  obtain ⟨t', -, G', -, h2, h3⟩ := of_le hC h1
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
  exact h3

/-- The parts of a condition of a copy are unique. -/
theorem Lifts.unique (h : Lifts e t F X) (h' : Lifts e s G X) : t = s ∧ F = G :=
  ZFSet.pair_inj.mp (he.inj _ _ _ h h')

/-- Conditions with the same parts are equal. -/
theorem Lifts.eq (h : Lifts e t F X) (h' : Lifts e t F Y) : X = Y :=
  (isFunction_of_isFunc he.func).2 _ _ _ h h'

omit [TransitiveModel N] in
omit he in
/-- An immediate successor is reached when its last term is permitted. -/
theorem reach_snoc : Reach t F (snoc t k) → t ∈ finSeqs ZFSet.omega → k ∈ ZFSet.omega →
    k ∈ sectionOf F t := fun h ht hk ↦ h.2 t ht k hk (fun _ h ↦ h) fun _ h ↦ h

omit he in
/-- An immediate successor with a permitted last term is reached. -/
theorem reach_of_mem (ht : t ∈ finSeqs ZFSet.omega) (hk : k ∈ ZFSet.omega) (h : k ∈ sectionOf F t) :
    Reach t F (snoc t k) := Reach.refl.step ht hk h

/-- Stems in a copy are definable. -/
theorem definable_stemOf : Definable2 N (StemOf e) := by
  have heN := he.mem
  have h : Definable2 N fun X t ↦ ∃ F ∈ N, ZFSet.pair (ZFSet.pair t F) X ∈ e := by zfdef
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨F, _, h⟩ ↦ ⟨F, h⟩, fun ⟨F, h⟩ ↦ ⟨F, (h.parts he).2.1.mem, h⟩⟩

/-- There are extensions at late immediate successors. -/
theorem exists_succ_copy (h : StemOf e X t) (b : ℕ) :
    ∃ k > b, ∃ Y, ℙ.Le Y X ∧ StemOf e Y (snoc t (zfNat k)) := by
  obtain ⟨F, hX⟩ := h
  obtain ⟨ht, hF, -⟩ := hX.parts he
  obtain ⟨k, hk, hkF, hbk⟩ := hF.exists_large hC ht (zfNat_mem_omega b)
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨Y, hY⟩ := hF.exists_lifts he (snoc_mem_finSeqs ht hk)
  exact ⟨k, zfNat_mem_iff.mp hbk, Y, (lifts_le he hY hX).mpr ⟨reach_of_mem ht hk hkF, .refl⟩,
    F, hY⟩

/-- Fewer terms may be permitted at the stem. -/
theorem exists_restrict (hX : Lifts e t F X) (hB : B ∈ sectionOf C t) (hBF : B ⊆ sectionOf F t) :
    ∃ W, ℙ.Le W X ∧ StemOf e W t ∧ ∀ k ∈ ZFSet.omega, ∀ Y, ℙ.Le Y W → StemOf e Y (snoc t k) →
      k ∈ B := by
  obtain ⟨ht, hF, -⟩ := hX.parts he
  obtain ⟨G, hG, hGF, hGt, -⟩ := hF.exists_glue hC ht hB hBF (Q := fun k _ ↦ k = k) (by zfdef)
    fun k _ ↦ ⟨F, hF, .refl, rfl⟩
  obtain ⟨W, hW⟩ := hG.exists_lifts he ht
  refine ⟨W, (lifts_le he hW hX).mpr ⟨.refl, hGF⟩, ⟨G, hW⟩, fun k hk Y hY ⟨G', hY'⟩ ↦ ?_⟩
  exact hGt ▸ reach_snoc ((lifts_le he hY' hW).mp hY).1 ht hk

/-- There are rich sequences of sets of immediate successors. -/
theorem exists_isRich (hR : HasSequences N C) (h : StemOf e X t) :
    ∃ E ∈ N, IsRich ℙ (StemOf e) X t E := by
  obtain ⟨F, hX⟩ := h
  obtain ⟨ht, hF, -⟩ := hX.parts he
  have hω := omega_mem (M := N)
  have hA := hF.part t ht
  have hAN := (hC.coideal t ht).trans_mem hA
  obtain ⟨E, hE, h1, h2⟩ := hR t ht _ hA
  have hE' {j k : ZFSet.{u}} : ZFSet.pair j k ∈ E ∩ ZFSet.prod ZFSet.omega ZFSet.omega ↔
      ZFSet.pair j k ∈ E ∧ j ∈ ZFSet.omega ∧ k ∈ ZFSet.omega := by
    rw [ZFSet.mem_inter, ZFSet.pair_mem_prod]
  refine ⟨E ∩ ZFSet.prod ZFSet.omega ZFSet.omega, inter_mem hE (prod_mem hω hω),
    fun z hz ↦ (ZFSet.mem_inter.mp hz).2, fun j hj n hn ↦ ?_, fun j hj k hk hjk ↦ ?_,
    fun B hB hBm ↦ ?_⟩
  · obtain ⟨k, hk, hnk, h⟩ := (h1 j hj).2 n hn
    exact ⟨k, hk, hnk, hE'.mpr ⟨h, hj, hk⟩⟩
  · obtain ⟨Y, hY⟩ := hF.exists_lifts he (snoc_mem_finSeqs ht hk)
    exact ⟨Y, (hY.parts he).2.2, (lifts_le he hY hX).mpr
      ⟨reach_of_mem ht hk ((h1 j hj).1 k hk (hE'.mp hjk).1), .refl⟩, F, hY⟩
  · obtain ⟨hBN, hBω⟩ := (mem_powersetIn hω).mp hB
    have h3 : B ∩ sectionOf F t ∈ sectionOf C t := h2 _ (inter_mem hBN hAN)
      (fun k hk ↦ (ZFSet.mem_inter.mp hk).2) fun j hj n hn ↦ by
        obtain ⟨k, hk, hnk, hjk⟩ := hBm j hj n hn
        have h4 := (hE'.mp hjk).1
        exact ⟨k, hBω hk, hnk, ZFSet.mem_inter.mpr ⟨hk, (h1 j hj).1 k (hBω hk) h4⟩, h4⟩
    obtain ⟨W, hW, hWt, h4⟩ := exists_restrict he hX h3 fun k hk ↦ (ZFSet.mem_inter.mp hk).2
    exact ⟨W, hW.mem_left, hW, hWt, fun k hk Y _ hY hYs ↦
      (ZFSet.mem_inter.mp (h4 k hk Y hY hYs)).1⟩

/-- **Fronts.** -/
theorem exists_fronted_copy (h : StemOf e X t) (hD : D ∈ N) (hDd : ℙ.IsDense D) :
    ∃ V, ℙ.Le V X ∧ StemOf e V t ∧ Fronted ℙ (StemOf e) D V := by
  obtain ⟨F, hX⟩ := h
  obtain ⟨ht, hF, -⟩ := hX.parts he
  have heN := he.mem
  have hP := ℙ.P_mem
  have hle := ℙ.le_mem
  have hBN : bodies N C ∈ N := bodies_mem hC.mem
  have hth := definable_thin (N := N)
  let Bd (t F : ZFSet.{u}) : Prop := ∃ d ∈ D, ∃ Z ∈ ℙ.P, ZFSet.pair (ZFSet.pair t F) Z ∈ e ∧
    ZFSet.pair Z d ∈ ℙ.le
  have hBd : Definable2 N Bd := by unfold Bd; zfdef
  have hmono {u F G : ZFSet.{u}} (hu : u ∈ finSeqs ZFSet.omega) (hG : Body N C G)
      (hGF : Thin u G F) (h : Bd u F) : Bd u G := by
    obtain ⟨d, hd, Z, -, hZ, hZd⟩ := h
    obtain ⟨Y, hY⟩ := hG.exists_lifts he hu
    exact ⟨d, hd, Y, (hY.parts he).2.2, hY,
      ((lifts_le he hY hZ).mpr ⟨.refl, hGF⟩).trans hZd⟩
  obtain ⟨G, hG, hGF, hGQ⟩ := hF.fusion ht
    (Q := fun u F ↦ ∀ X ∈ bodies N C, Thin u X F → Bd u X → Bd u F) (by zfdef [hth, hBd])
    (fun u hu F G _ hG hGF h X hX hXG hXB ↦ hmono hu hG hGF (h X hX (hXG.trans hGF) hXB))
    hBN (fun X hX ↦ mem_bodies.mp hX) (mem_bodies.mpr hF) fun u hu _ X hX _ ↦ by
      by_cases h : ∃ Y ∈ bodies N C, Thin u Y X ∧ Bd u Y
      · obtain ⟨Y, hY, hYX, hYB⟩ := h
        exact ⟨Y, hY, hYX, fun _ _ _ _ ↦ hYB⟩
      · exact ⟨X, hX, .refl, fun Y hY hYX hYB ↦ (h ⟨Y, hY, hYX, hYB⟩).elim⟩
  obtain ⟨V, hV⟩ := hG.exists_lifts he ht
  refine ⟨V, (lifts_le he hV hX).mpr ⟨.refl, hGF⟩, ⟨G, hV⟩, fun R hR ↦ ?_⟩
  obtain ⟨d, hd, hdR⟩ := hDd R hR.mem_left
  obtain ⟨u, H, hdu⟩ := exists_lifts he hdR.mem_left
  obtain ⟨hu, hH, hdP⟩ := hdu.parts he
  obtain ⟨h1, h2⟩ := (lifts_le he hdu hV).mp (hdR.trans hR)
  obtain ⟨d', hd', Y, hY, hYu, hYd⟩ := hGQ u hu h1 H (mem_bodies.mpr hH) h2
    ⟨d, hd, d, hdP, hdu, ForcingPoset.Le.refl hdP⟩
  refine ⟨u, hu, Y, ⟨(lifts_le he hYu hV).mpr ⟨h1, .refl⟩, ⟨G, hYu⟩, fun Z _ hZV ⟨H', hZ⟩ ↦ ?_⟩,
    d', hd', hYd, d, hdR, (lifts_le he hdu hYu).mpr ⟨.refl, h2⟩⟩
  exact (lifts_le he hZ hYu).mpr ⟨.refl, ((lifts_le he hZ hV).mp hZV).2⟩

/-- Pure decision for one index. -/
private theorem exists_pure {T U : ZFSet.{u}} {Φ : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (h : Decidable ℙ T Φ) (hU : ℙ.Le U T) (hUt : Lifts e t F U) {j : ZFSet.{u}}
    (hj : j ∈ ZFSet.omega) :
    ∃ G, Body N C G ∧ Thin t G F ∧ ∃ i ∈ ZFSet.omega, ∃ Z ∈ ℙ.P, Lifts e t G Z ∧ Φ j i Z := by
  obtain ⟨ht, hF, -⟩ := hUt.parts he
  obtain ⟨n, hn⟩ := h.finite j hj
  have hjN : j ∈ N := trans omega_mem hj
  have heN := he.mem
  have hP := ℙ.P_mem
  have hd := h.definable
  let E (i : Fin n) : ZFSet.{u} := ZFSet.sep (fun r ↦ ∃ Z ∈ ℙ.P, ZFSet.pair r Z ∈ e ∧
    Φ j (zfNat i) Z) (poset hC).P
  obtain ⟨G, hG, hGF, i, hi⟩ := hF.exists_colour hC ht E (fun i ↦ by
    have hi := trans (M := N) omega_mem (zfNat_mem_omega i.val)
    exact sep_mem_of_definable (by zfdef [hd]) (poset hC).P_mem) fun r hr ↦ by
      obtain ⟨R, hR⟩ := he.image hr.mem_left
      obtain ⟨R', hR', i, hin, hΦ⟩ := hn R (((he.le _ _ _ _ hR hUt).mp hr).trans hU)
      obtain ⟨r', hr'⟩ := he.surj R' hR'.mem_left
      exact ⟨⟨i, hin⟩, r', ZFSet.mem_sep.mpr ⟨(he.mem_P hr').1, R', hR'.mem_left, hr', hΦ⟩,
        (he.le _ _ _ _ hr' hR).mpr hR'⟩
  obtain ⟨Z, hZ⟩ := hG.exists_lifts he ht
  refine ⟨G, hG, hGF, _, zfNat_mem_omega i, Z, (hZ.parts he).2.2, hZ,
    h.closed _ _ _ (hZ.parts he).2.2 fun q hq ↦ ?_⟩
  obtain ⟨q₀, hq₀⟩ := he.surj q hq.mem_left
  obtain ⟨a, ha, c, hc, hcq, hca⟩ := hi q₀ ((he.le _ _ _ _ hq₀ hZ).mpr hq)
  obtain ⟨-, A, -, hA, hΦ⟩ := ZFSet.mem_sep.mp ha
  obtain ⟨c', hc'⟩ := he.image hc
  exact ⟨c', (he.le _ _ _ _ hc' hq₀).mp hcq, h.mono _ _ _ _ ((he.le _ _ _ _ hc' hA).mp hca) hΦ⟩

/-- **Decision along the immediate successors.** -/
theorem exists_readsAt_copy {T U : ZFSet.{u}} {Φ : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (h : Decidable ℙ T Φ) (hU : ℙ.Le U T) (hUt : StemOf e U t) :
    ∃ V, ℙ.Le V U ∧ StemOf e V t ∧ ReadsAt ℙ (StemOf e) Φ V t := by
  classical
  obtain ⟨F, hUt⟩ := hUt
  obtain ⟨ht, hF, -⟩ := hUt.parts he
  have hω := omega_mem (M := N)
  have htN := seq_mem (N := N) ht
  have hFN := hF.mem
  have heN := he.mem
  have hP := ℙ.P_mem
  have hd := h.definable
  have hth := definable_thin (N := N)
  have hBN : bodies N C ∈ N := bodies_mem hC.mem
  let S := ZFSet.sep (fun X ↦ Thin t X F) (bodies N C)
  have hS : S ∈ N := sep_mem_of_definable (by zfdef [hth]) hBN
  have hSi {X : ZFSet.{u}} : X ∈ S ↔ Body N C X ∧ Thin t X F :=
    ZFSet.mem_sep.trans (and_congr_left' mem_bodies)
  obtain ⟨f, hf, hff, hf0, hfs⟩ := exists_sequence_of_definable hS (hSi.mpr ⟨hF, .refl⟩)
    (R := fun j x y ↦ Thin t y x ∧ ∃ i ∈ ZFSet.omega, ∃ Z ∈ ℙ.P,
      ZFSet.pair (ZFSet.pair t y) Z ∈ e ∧ Φ j i Z) (by zfdef [hth, hd]) fun j hj x hx ↦ by
      obtain ⟨hx, hxF⟩ := hSi.mp hx
      obtain ⟨X, hX⟩ := hx.exists_lifts he ht
      obtain ⟨G, hG, hGx, h1⟩ := exists_pure he h
        (((lifts_le he hX hUt).mpr ⟨.refl, hxF⟩).trans hU) hX hj
      exact ⟨G, hSi.mpr ⟨hG, hGx.trans hxF⟩, hGx, h1⟩
  have hfi := isFunction_of_isFunc hff
  have hfn (n : ℕ) := hSi.mp (apply_mem_codomain hff (zfNat_mem_omega n))
  have hfp (n : ℕ) : ZFSet.pair (zfNat n) (apply f (zfNat n)) ∈ f :=
    pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n)
  have hfm {m n : ℕ} (hmn : m ≤ n) : Thin t (apply f (zfNat n)) (apply f (zfNat m)) := by
    induction n, hmn using Nat.le_induction with
    | base => exact .refl
    | succ n _ ih => exact (hfs _ (zfNat_mem_omega n)).1.trans ih
  -- the diagonal intersection of the sets of successors
  have hCt := hC.coideal t ht
  let φ := ZFSet.pairSep (fun n A ↦ ∃ X ∈ S, ZFSet.pair n X ∈ f ∧ A = sectionOf X t) ZFSet.omega
    (sectionOf C t)
  have hφ : φ ∈ N := pairSep_mem (by zfdef [DefTerm.sectionOf (N := N) (.var 0) (.const htN)]) hω
    hCt.mem
  have hφi {n A : ZFSet.{u}} : ZFSet.pair n A ∈ φ ↔ n ∈ ZFSet.omega ∧ A =
    sectionOf (apply f n) t := by
    refine ZFSet.mem_pairSep.trans ⟨?_, ?_⟩
    · rintro ⟨n', hn, A', -, h1, X, -, hX, h2⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      exact ⟨hn, apply_eq_of_mem hfi hX ▸ h2⟩
    · rintro ⟨hn, rfl⟩
      have h1 := apply_mem_codomain hff hn
      exact ⟨n, hn, _, (hSi.mp h1).1.part t ht, rfl, _, h1,
        pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hn), rfl⟩
  have hφf : ZFSet.IsFunc ZFSet.omega (sectionOf C t) φ := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ⟨_, hφi.mpr ⟨hn, rfl⟩, fun A hA ↦ (hφi.mp hA).2⟩⟩
    obtain ⟨n, hn, A, hA, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hA⟩
  have hφa (n : ℕ) : apply φ (zfNat n) = sectionOf (apply f (zfNat n)) t :=
    apply_eq_of_mem (isFunction_of_isFunc hφf) (hφi.mpr ⟨zfNat_mem_omega n, rfl⟩)
  obtain ⟨B, hB, hB0, hBd⟩ := hCt.diag φ hφ hφf fun n ↦ by
    rw [hφa, hφa]
    exact hfm (Nat.le_succ n) t ht fun _ h ↦ h
  have hB0 : B ⊆ sectionOf F t := by
    have := hφa 0
    rw [show (zfNat 0 : ZFSet.{u}) = ∅ from rfl, hf0] at this
    exact this ▸ hB0
  have hBN' := hCt.trans_mem hB
  have hBinf := hCt.inf B hB
  -- the conditions at the successors
  obtain ⟨G, hG, hGF, hGt, hGk⟩ := hF.exists_glue hC ht hB hB0
    (Q := fun k G ↦ ∃ m ∈ ZFSet.omega, (∀ n ∈ ZFSet.omega, n ∈ B → n ∈ k → n ∈ m) ∧
      ∃ X ∈ S, ZFSet.pair m X ∈ f ∧ k ∈ sectionOf X t ∧ Thin (snoc t k) G X)
    (by zfdef [hth, DefTerm.sectionOf (N := N) (.var 0) (.const htN),
      DefTerm.snoc (V := N) (.const htN) (.var 2)])
    fun k hk ↦ by
      obtain ⟨K, rfl⟩ := mem_omega_iff.mp (hBinf.1 hk)
      obtain ⟨m, h1, h2⟩ : ∃ m : ℕ, (∀ n : ℕ, zfNat n ∈ B → n < K → n < m) ∧
          zfNat K ∈ sectionOf (apply f (zfNat m)) t := by
        by_cases h3 : ∃ n < K, zfNat n ∈ B
        · have h4 : ∃ n < K, zfNat n ∈ B ∧ ∀ l < K, zfNat l ∈ B → l ≤ n := by
            let W := (Finset.range K).filter fun n ↦ zfNat n ∈ B
            have hW : W.Nonempty := h3.imp fun n h ↦ Finset.mem_filter.mpr
              ⟨Finset.mem_range.mpr h.1, h.2⟩
            obtain ⟨h5, h6⟩ := Finset.mem_filter.mp (W.max'_mem hW)
            exact ⟨_, Finset.mem_range.mp h5, h6, fun l hl hlB ↦ W.le_max' l
              (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hl, hlB⟩)⟩
          obtain ⟨n, hnK, hnB, h5⟩ := h4
          refine ⟨n + 1, fun l hl hlK ↦ Nat.lt_succ_of_le (h5 l hlK hl), ?_⟩
          exact hφa _ ▸ hBd n hnB _ hk (zfNat_mem_iff.mpr hnK)
        · refine ⟨0, fun n hn hnK ↦ (h3 ⟨n, hnK, hn⟩).elim, ?_⟩
          rw [show (zfNat 0 : ZFSet.{u}) = ∅ from rfl, hf0]
          exact hB0 hk
      have h3 := hfn m
      refine ⟨_, h3.1, h3.2.mono (subset_snoc _ _), _, zfNat_mem_omega m, fun n hn hnB hnK ↦ ?_, _,
        hSi.mpr h3, hfp m, h2, .refl⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact zfNat_mem_iff.mpr (h1 n hnB (zfNat_mem_iff.mp hnK))
  obtain ⟨V, hV⟩ := hG.exists_lifts he ht
  refine ⟨V, (lifts_le he hV hUt).mpr ⟨.refl, hGF⟩, ⟨G, hV⟩, fun j hj ↦ ?_⟩
  obtain ⟨J, rfl⟩ := mem_omega_iff.mp hj
  obtain ⟨-, i, hi, Z, hZ, hZt, hΦ⟩ := hfs _ hj
  obtain ⟨b, hbB, hJb⟩ := hBinf.2 _ hj
  refine ⟨i, hi, b, hBinf.1 hbB, fun k hk hbk X hX ⟨H, hXk⟩ ↦ h.mono _ _ _ _ ?_ hΦ⟩
  obtain ⟨h1, h2⟩ := (lifts_le he hXk hV).mp hX
  have hkB : k ∈ B := hGt ▸ reach_snoc h1 ht hk
  obtain ⟨Y, -, ⟨m, hm, hmB, X', hX', hX'f, hkX, hYX⟩, hGY⟩ := hGk k hkB
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain rfl := apply_eq_of_mem hfi hX'f
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp (hBinf.1 hbB)
  have h3 := zfNat_mem_iff.mp (hmB _ (zfNat_mem_omega b) hbB hbk)
  have h4 := zfNat_mem_iff.mp hJb
  have h5 : Thin t (apply f (zfNat m)) (apply f (insert (zfNat J) (zfNat J))) :=
    hfm (m := J + 1) (n := m) (by omega)
  exact (lifts_le he hXk hZt).mpr ⟨reach_of_mem ht hk (h5 t ht (fun _ h ↦ h) hkX),
    ((h2.trans hGY).trans hYX).trans (h5.mono (subset_snoc _ _))⟩

end

end TopologyByExample.Forcing.CoidealTree
