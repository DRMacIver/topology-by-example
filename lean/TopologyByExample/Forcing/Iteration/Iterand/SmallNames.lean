/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Iterand.Described
public import TopologyByExample.Forcing.Iteration.Iterand.Mix
public import TopologyByExample.Forcing.Iteration.SequenceNames
public import TopologyByExample.Forcing.PartitionForcing.Hereditary
import TopologyByExample.Forcing.Cardinals.FiniteSequences
import TopologyByExample.Forcing.Iteration.SequenceIterands

/-!
# Small names for the conditions of an iterand

A nice name is given by antichains. So over a poset with the `ℵ₂`-chain condition a nice name for a
subset of a set of size at most `ℵ₁` has size at most `ℵ₁` (`Iterand.niceN_card`). If moreover the
conditions of the poset are hereditarily of size at most `ℵ₁`, then so are the nice names
(`Iterand.niceN_small`). It follows that all conditions of a countable support iteration of length
`ω₂` with such iterands are hereditarily of size at most `ℵ₁` (`Iterand.small_conditions_of_stage`).
So a bookkeeping function which takes all these sets as values also treats all names.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Iterand

open TransitiveModel PartitionForcing

section

variable {V : Set ZFSet.{u}} [TransitiveModel V] {C X τ : ZFSet.{u}}

/-- The set of canonical names of the elements of `X` is not larger than `X`. -/
theorem hasInjectionIn_checkN (hX : X ∈ V) : HasInjectionIn V (checkN X) X := by
  have hck : Definable2 V fun y x ↦ y = check ∅ x :=
    ((definable2_check (M := V) (empty_mem _)).reindex (fun | 0 => 1 | _ => 0)).of_iff
      fun _ _ ↦ Iff.rfl
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable
    (P := fun z y ↦ z = check ∅ y) (checkN_mem hX) hX hck fun z hz ↦ mem_checkN.mp hz
  refine ⟨F, hF, hFf, fun z hz z' hz' c _ h h' ↦ ?_⟩
  have hn := isFunction_of_isFunc hFf
  rw [hFs z hz, hFs z' hz', apply_eq_of_mem hn h, apply_eq_of_mem hn h']

/-- A nice name is given by a function which assigns an antichain to each element of `C`. -/
theorem exists_antichains {P : ForcingPoset V} (hC : C ∈ V) (hτ : τ ∈ niceN V C P.P P.le) :
    ∃ F ∈ V, ZFSet.IsFunc C (antichainsIn V P) F ∧ τ ⊆ ZFSet.prod C (ZFSet.sUnion (ran F)) := by
  have hP := P.P_mem
  obtain ⟨hτ, hanti⟩ := ZFSet.mem_sep.mp hτ
  obtain ⟨hτV, hτs⟩ := (mem_powN hP hC).mp hτ
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable
    (P := fun c A ↦ ∀ q ∈ P.P, q ∈ A ↔ ZFSet.pair c q ∈ τ) hC (antichainsIn_mem P) (by zfdef)
    (fun c hc ↦ by
      have hcV := trans hC hc
      refine ⟨ZFSet.sep (fun q ↦ ZFSet.pair c q ∈ τ) P.P, (mem_antichainsIn P).mpr
        ⟨sep_mem_of_definable (by zfdef) hP, ZFSet.sep_subset, fun p hp q hq ↦ ?_⟩,
        fun q hq ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hq, h⟩⟩⟩
      obtain ⟨hp, h⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨hq, h'⟩ := ZFSet.mem_sep.mp hq
      exact hanti c hc p hp q hq h h')
  refine ⟨F, hF, hFf, fun z hz ↦ ?_⟩
  obtain ⟨c, hc, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hτs hz)
  exact ZFSet.pair_mem_prod.mpr ⟨hc, ZFSet.mem_sUnion.mpr ⟨apply F c, mem_ran.mpr ⟨c,
    pair_apply_mem (isFunction_of_isFunc hFf) ((dom_eq_of_isFunc hFf).symm ▸ hc)⟩,
    (hFs c hc q hq).mpr hz⟩⟩

/-- Over a poset with the `ℵ₂`-chain condition nice names have size at most `ℵ₁`. -/
theorem niceN_card {P : ForcingPoset V} (hcc : HasAleph2CC V P) (hC : C ∈ V)
    (hC1 : HasInjectionIn V C (aleph1In V)) (hτ : τ ∈ niceN V C P.P P.le) :
    HasInjectionIn V τ (aleph1In V) := by
  have h1 := aleph1In_mem (M := V)
  have hs : ZFSet.omega ⊆ aleph1In V := omega_subset_alephNatIn 1
  obtain ⟨F, hF, hFf, hτs⟩ := exists_antichains hC hτ
  have hU := sUnion_mem (ran_mem hF)
  have hp := prod_mem hC hU
  have hτV := trans (niceN_mem hC P.P_mem P.le_mem) hτ
  refine hasInjectionIn_trans hτV hp h1 (hasInjectionIn_of_subset hτV hτs) (hasInjectionIn_trans hp
    (prod_mem h1 h1) h1 (hasInjectionIn_prod_map hC hU h1 h1 hC1 ?_)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In hs))
  refine hasInjectionIn_sUnion_of_indexed_card h1 isCardinalIn_aleph1In hs hC hC1 hF
    (isFunction_of_isFunc hFf) (dom_eq_of_isFunc hFf) fun c hc ↦ ?_
  obtain ⟨hA, hAa⟩ := (mem_antichainsIn P).mp (apply_mem_codomain hFf hc)
  exact hcc _ hA hAa

/-- Nice names over a small poset with the `ℵ₂`-chain condition are small. -/
theorem niceN_small {P : ForcingPoset V} (hcc : HasAleph2CC V P) (hs : P.P ⊆ Small V)
    (hC : C ∈ V) (hCs : C ⊆ Small V) (hC1 : HasInjectionIn V C (aleph1In V)) :
    niceN V C P.P P.le ⊆ Small V := by
  intro τ hτ
  refine small_of_subset (trans (niceN_mem hC P.P_mem P.le_mem) hτ) (fun z hz ↦ ?_)
    (niceN_card hcc hC hC1 hτ)
  obtain ⟨c, hc, q, hq, rfl⟩ := ZFSet.mem_prod.mp
    (((mem_powN P.P_mem hC).mp (ZFSet.mem_sep.mp hτ).1).2 hz)
  exact small_pair (hCs hc) (hs hq)

/-- The canonical names of the elements of a small set `X` form a small set. -/
theorem checkN_small (hX : X ∈ V) (hXs : X ⊆ Small V) (hX1 : HasInjectionIn V X (aleph1In V)) :
    checkN X ⊆ Small V ∧ HasInjectionIn V (checkN X) (aleph1In V) := by
  refine ⟨fun z hz ↦ ?_, hasInjectionIn_trans (checkN_mem hX) hX aleph1In_mem
    (hasInjectionIn_checkN hX) hX1⟩
  obtain ⟨x, hx, rfl⟩ := mem_checkN.mp hz
  exact small_check (hXs hx)

variable (V) in
/-- The canonical names of finite sequences form a set of size at most `ℵ₁`. -/
theorem hasInjectionIn_checkN_finSeqs :
    HasInjectionIn V (checkN (finSeqs ZFSet.omega.{u})) (aleph1In V) := by
  have hω := omega_mem (M := V)
  have hF := finSeqs_mem_of_mem hω
  exact hasInjectionIn_trans (checkN_mem hF) hω aleph1In_mem (hasInjectionIn_trans (checkN_mem hF)
    hF hω (hasInjectionIn_checkN hF) isCountableIn_finSeqs_omega)
      (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1))

/-- Nice names for sets of finite sequences are small. -/
theorem small_niceName {P : ForcingPoset V} (hcc : HasAleph2CC V P) (hs : P.P ⊆ Small V) :
    laverNiceB V P.P P.le ⊆ Small V :=
  niceN_small hcc hs (checkN_mem (finSeqs_mem_of_mem omega_mem)) (fun z hz ↦ by
    obtain ⟨x, hx, rfl⟩ := mem_checkN.mp hz
    exact small_check (small_trans (finSeqs_mem_heredCardLtIn aleph2In_mem aleph2_regular
      omega_mem_aleph2 omega_small) hx)) (hasInjectionIn_checkN_finSeqs V)

end

variable {M : CTM.{u}}

/-- Nice names for subsets of a set of size at most `ℵ₁` are small. -/
theorem Described.names_small (E : Described M.carrier) {P : ForcingPoset M.carrier}
    (hcc : HasAleph2CC M.carrier P) (hs : P.P ⊆ Small M.carrier) (hXs : E.X ⊆ Small M.carrier)
    (hX : HasInjectionIn M.carrier E.X (aleph1In M.carrier)) :
    E.names P.P P.le ⊆ Small M.carrier :=
  have h := checkN_small E.X_mem hXs hX
  niceN_small hcc hs (checkN_mem E.X_mem) h.1 h.2

/-- Over posets with the `ℵ₂`-chain condition and small conditions, the names of the conditions of
the iterands are small. -/
@[expose] def HasSmallNames {κ : ZFSet.{u}} (S : CSIterSpec M κ) : Prop :=
  ∀ γ, ∀ P : ForcingPoset M.carrier, HasAleph2CC M.carrier P → P.P ⊆ Small M.carrier →
    S.stageB γ P.P P.le ⊆ Small M.carrier

/-- If two iterations have small names, then so does their mixture. -/
theorem HasSmallNames.mix {κ s : ZFSet.{u}} {A B : CSIterSpec M κ}
    (hs : s ∈ M.carrier) (hA : HasSmallNames A) (hB : HasSmallNames B) :
    HasSmallNames (ProperIteration.mix A B hs) := fun γ P hcc hP ↦ by
  by_cases h : γ ∈ s
  · simpa only [ProperIteration.mix, ite_eq_left h] using hA γ P hcc hP
  · simpa only [ProperIteration.mix, ite_eq_right h] using hB γ P hcc hP

/-- The conditions of an iteration are small if the names of the conditions of the iterands are
small. -/
theorem small_conditions_of_stage (S : CSIterSpec M (aleph2In M.carrier))
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hB : HasSmallNames S) :
    ∀ α (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)),
      (csIterPoset M S hα).P ⊆ Small M.carrier := by
  intro α
  induction α using ZFSet.inductionOn with
  | h α ih =>
    intro hα p hp
    obtain ⟨hpM, hpf, hd, hc, hv⟩ := (mem_csIterP S hα).mp hp
    have h2 := aleph2In_mem (M := M.carrier)
    have h1 := aleph1In_mem (M := M.carrier)
    refine small_of_subset hpM (fun z hz ↦ ?_) (hasInjectionIn_trans hpM (dom_mem hpM) h1 ?_
      (hasInjectionIn_trans (dom_mem hpM) omega_mem h1 hc
        (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1))))
    · obtain ⟨β, y, rfl⟩ := hpf.1 z hz
      have hβd := mem_dom.mpr ⟨y, hz⟩
      have hβα := hd hβd
      have hβ := csIter_subset_kappa S hα hβα
      have h := (hv β hβα hβd).1
      rw [apply_eq_of_mem hpf hz, csIterStageQ_B] at h
      exact small_pair (ordinal_mem_heredCardLtIn h2 isCardinalIn_aleph2In hβ)
        (hB β (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ))
          (csIter_stage_hasAleph2CC S hcc _) (ih β hβα _) h)
    · obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable
        (P := fun z β ↦ ∃ y ∈ M.carrier, z = ZFSet.pair β y) hpM (dom_mem hpM) (by zfdef)
        (fun z hz ↦ by
          obtain ⟨β, y, rfl⟩ := hpf.1 z hz
          exact ⟨β, mem_dom.mpr ⟨y, hz⟩, y, trans (ran_mem hpM) (mem_ran.mpr ⟨β, hz⟩), rfl⟩)
      refine ⟨F, hF, hFf, fun z hz z' hz' c hc h h' ↦ ?_⟩
      have hn := isFunction_of_isFunc hFf
      obtain ⟨y, -, hy⟩ := hFs z hz
      obtain ⟨y', -, hy'⟩ := hFs z' hz'
      rw [apply_eq_of_mem hn h] at hy
      rw [apply_eq_of_mem hn h'] at hy'
      subst hy hy'
      rw [hpf.2 _ _ _ hz hz']

end TopologyByExample.Forcing.Iterand
