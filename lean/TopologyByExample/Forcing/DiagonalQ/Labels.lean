/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiagonalQ.Matrix
public import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import TopologyByExample.Forcing.Capture.Steps.Branch.Bijection
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Sequence.BinaryAll

/-!
# Static labels for the separation forcing

Number the ordinary separation conditions for a set of size ℵ₁, giving label zero to
the top. All labels remain available at every stage with the same first uncountable
ordinal. At a particular stage, some of the negative promises will be ignored.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.DiagonalQ

open TransitiveModel FSFrame

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X e i : ZFSet.{u}}

/-- Finite positive promises, each covering a basic open set in one row. -/
@[expose] def pos (e i : ZFSet.{u}) := pairFst (apply e i)
/-- Finite promises excluding a point in one row. -/
@[expose] def neg (e i : ZFSet.{u}) := pairSnd (apply e i)

/-- A bijective enumeration of the separation conditions starting at the top. -/
structure Labels (V : Set ZFSet.{u}) [TransitiveModel V] (X e : ZFSet.{u}) : Prop where
  points : X ∈ V
  mem : e ∈ V
  bij : IsBijection (aleph1In V) (sepP V X) e
  top : apply e ∅ = ZFSet.pair ∅ ∅

theorem Labels.up (h : Labels V X e) {N : Set ZFSet.{u}} [TransitiveModel N] (hs : V ⊆ N)
    (hw : aleph1In N = aleph1In V) : Labels N X e := by
  refine ⟨hs h.points, hs h.mem, ?_, h.top⟩
  unfold sepP sepA sepB
  rw [hw, finSubsetsIn_eq_of_subset hs (prod_mem omega_mem rndBinSeqs_mem),
    finSubsetsIn_eq_of_subset hs (prod_mem omega_mem h.points)]
  exact h.bij

theorem Labels.code (h : Labels V X e) (hi : i ∈ aleph1In V) :
    apply e i = ZFSet.pair (pos e i) (neg e i) := by
  obtain ⟨a, _, E, _, he, _⟩ := exists_of_mem_sepP (apply_mem_codomain h.bij.1.1 hi)
  rw [pos, neg, he, pairFst_pair, pairSnd_pair]

theorem Labels.parts (h : Labels V X e) (hi : i ∈ aleph1In V) :
    pos e i ∈ sepA V ∧ neg e i ∈ sepB V X ∧ NoConflict (pos e i) (neg e i) := by
  rw [← mem_sepP, ← h.code hi]
  exact apply_mem_codomain h.bij.1.1 hi

theorem Labels.realize (h : Labels V X e) {a E : ZFSet.{u}} (ha : a ∈ sepA V)
    (hE : E ∈ sepB V X) (hc : NoConflict a E) :
    ∃ i ∈ aleph1In V, pos e i = a ∧ neg e i = E := by
  obtain ⟨i, hi, he⟩ := h.bij.2.2 _ (mem_sepP.mpr ⟨ha, hE, hc⟩)
  exact ⟨_, hi, ZFSet.pair_inj.mp ((h.code hi).symm.trans
    (apply_eq_of_mem (isFunction_of_isFunc h.bij.1.1) he))⟩

theorem countable_sepA : IsCountableIn V (sepA V) :=
  isCountableIn_finSubsetsIn (prod_mem omega_mem rndBinSeqs_mem)
    (isCountableIn_prod omega_mem rndBinSeqs_mem isCountableIn_omega isCountableIn_rndBinSeqs)

private theorem upper (hx : X ∈ V) (hi : HasInjectionIn V X (aleph1In V)) :
    HasInjectionIn V (sepP V X) (aleph1In V) := by
  have hw := aleph1In_mem (M := V)
  have ho : ZFSet.omega.{u} ∈ V := omega_mem
  have h : HasInjectionIn V ZFSet.omega (aleph1In V) :=
    hasInjectionIn_of_subset ho omega_subset_aleph1In
  refine hasInjectionIn_trans (sepP_mem hx) (prod_mem sepA_mem (sepB_mem hx)) hw
    (hasInjectionIn_of_subset (sepP_mem hx) ?_)
    (hasInjectionIn_prod_of_bounds hw isCardinalIn_aleph1In omega_subset_aleph1In
      sepA_mem (sepB_mem hx) (hasInjectionIn_trans sepA_mem ho hw countable_sepA h)
      (hasInjectionIn_finSubsetsIn (prod_mem ho hx) hw isCardinalIn_aleph1In omega_subset_aleph1In
        (hasInjectionIn_prod_of_bounds hw isCardinalIn_aleph1In omega_subset_aleph1In ho hx h hi)))
  intro z hz
  obtain ⟨a, ha, E, hE, rfl, -⟩ := exists_of_mem_sepP hz
  exact ZFSet.pair_mem_prod.mpr ⟨ha, hE⟩

private theorem lower (hx : X ∈ V) (hi : HasInjectionIn V (aleph1In V) X) :
    HasInjectionIn V (aleph1In V) (sepP V X) := by
  refine hasInjectionIn_trans aleph1In_mem hx (sepP_mem hx) hi
    (hasInjectionIn_of_selector (P := fun x p ↦ p = ZFSet.pair ∅ {ZFSet.pair ∅ x})
      hx (sepP_mem hx) (by zfdef) ?_ ?_)
  · intro x hx'
    exact ⟨_, mem_sepP.mpr ⟨empty_mem_finSubsetsIn (prod_mem omega_mem rndBinSeqs_mem),
      singleton_mem_finSubsetsIn (prod_mem omega_mem hx)
        (ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, hx'⟩),
      fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩, rfl⟩
  · intro x _ y _ p _ hp hq
    have he := (ZFSet.pair_inj.mp (hp.symm.trans hq)).2
    exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp
      (show ZFSet.pair ∅ x ∈ ({ZFSet.pair ∅ y} : ZFSet.{u}) by
        rw [← he]; exact ZFSet.mem_singleton.mpr rfl))).2

private theorem pointed {A B b : ZFSet.{u}} (ha : A ∈ V) (hb : B ∈ V)
    (h0 : ∅ ∈ A) (h1 : b ∈ B) (h : HasBijectionIn V A B) :
    ∃ e ∈ V, IsBijection A B e ∧ apply e ∅ = b := by
  classical
  obtain ⟨f, hf, hinj, _, hs⟩ := h
  obtain ⟨t, ht, htf⟩ := hs b h1
  have htv := trans ha ht
  let σ := Equiv.swap (∅ : ZFSet.{u}) t
  have hm {x} (hx : x ∈ A) : σ x ∈ A := by
    simp only [σ, Equiv.swap_apply_def]
    split_ifs <;> assumption
  have hp : Definable2 V (fun x y ↦ y = apply f (σ x)) := by
    suffices h : Definable2 V (fun x y ↦ (x = ∅ ∧ y = apply f t) ∨
        (x ≠ ∅ ∧ x = t ∧ y = apply f ∅) ∨ (x ≠ ∅ ∧ x ≠ t ∧ y = apply f x)) from
      h.of_iff fun ρ _ ↦ by
        simp only [σ, Equiv.swap_apply_def]
        split_ifs <;> tauto
    zfdef
  obtain ⟨e, he, hfun, hval⟩ := exists_selector_of_definable ha hb hp fun x hx ↦
    ⟨_, apply_mem_codomain hinj.1 (hm hx), rfl⟩
  refine ⟨e, he, ⟨isInjection_of_apply_inj hfun ?_, hfun, ?_⟩, ?_⟩
  · intro x hx y hy heq
    rw [hval _ hx, hval _ hy] at heq
    exact σ.injective (hinj.apply_inj (hm hx) (hm hy) heq)
  · intro b hb'
    obtain ⟨a, ha', hab⟩ := hs b hb'
    refine ⟨_, hm ha', (pair_mem_iff_apply_eq hfun (hm ha')).mpr ?_⟩
    rw [hval _ (hm ha'), show σ (σ a) = a by simp [σ]]
    exact apply_eq_of_mem (isFunction_of_isFunc hinj.1) hab
  · rw [hval _ h0, show σ ∅ = t from Equiv.swap_apply_left _ _]
    exact apply_eq_of_mem (isFunction_of_isFunc hinj.1) htf

theorem exists_labels (hx : X ∈ V) (hi : HasInjectionIn V X (aleph1In V))
    (hj : HasInjectionIn V (aleph1In V) X) : ∃ e, Labels V X e := by
  have hw := aleph1In_mem (M := V)
  have hp := sepP_mem hx
  have ht : ZFSet.pair ∅ ∅ ∈ sepP V X := (sepPoset V X hx).one_mem_P
  obtain ⟨e, he, hb, ht'⟩ := pointed hw hp (omega_subset_aleph1In ZFSet.omega_zero) ht
    (CaptureBranch.bijection_of_injections hw hp (lower hx hj) (upper hx hi))
  exact ⟨e, hx, he, hb, ht'⟩

end TopologyByExample.Forcing.DiagonalQ
