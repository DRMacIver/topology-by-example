/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProductMeasuresDecide
public import TopologyByExample.OpenProblems.Resolved.FanStable
import TopologyByExample.Forcing.Cardinals.Finite

/-!
# Stable bounds on a normal ultrafilter

Let `U` be a normal fine ultrafilter on the sets of size less than `κ` contained in `λ`. The
condition, the finite set and the bound that are good for a small set `S` can densely often be
chosen constant for almost every `S`. This replaces the elementary embedding given by `U`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.FiniteControl

open Forcing Forcing.TransitiveModel Forcing.CohenSymmetry FanReflection

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ lam U p₀ Λ : ZFSet.{u}} (hk : κ ∈ M)
  {D : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

private theorem subset_def (i j : ℕ) : DefinablePred M (fun ρ ↦ ρ i ⊆ ρ j) :=
  (Delta0Pred.subset trans nonempty i j).toDefinable

private theorem inj_def (i j : ℕ) : DefinablePred M (fun ρ ↦ HasInjectionIn M (ρ i) (ρ j)) :=
  DefinablePred.ex (Delta0Pred.isInjection trans nonempty (i + 1) (j + 1) 0).toDefinable

theorem slot_def (hΛ : Λ ∈ M) (s i ξ : ℕ) :
    DefinablePred M (fun ρ ↦ Slot Λ (ρ s) (ρ i) (ρ ξ)) := by
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  refine (DefinablePred.ex ((Delta0Pred.isPair ht hn (s + 1) (i + 1) 0).toDefinable.and
    (Delta0Pred.pair_mem_const ht hn hΛ 0 (ξ + 1)).toDefinable)).of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨w, _, hw, h⟩
    change w = ZFSet.pair (ρ s) (ρ i) at hw
    subst hw
    exact h
  · exact fun h ↦ ⟨_, pair_mem (hρ s) (hρ i), rfl, h⟩

/-- The value `b` at the slot `ξ`, as a definable relation. -/
theorem slotBit_def (z ξ b : ℕ) : DefinablePred M (fun ρ ↦
    ρ z = ZFSet.pair (ZFSet.pair (ρ ξ) (zfNat 0)) (ρ b)) :=
  (assign_def (z + 1) (ξ + 1) 0 (b + 1)).spec (trans omega_mem (zfNat_mem_omega 0))

theorem free_def (hk : κ ∈ M) (hΛ : Λ ∈ M) : Definable3 M (Free Λ κ) :=
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  DefinablePred.bex ht 0 ((DefinablePred.mem hn 0 2).not.and (DefinablePred.bex_const ht hk
    (DefinablePred.bex_const ht (ht omega_mem (zfNat_mem_omega 2))
      ((slot_def hΛ 3 2 1).and (slotBit_def 5 1 0)))))

theorem decidesBelow_def (hD : DefinablePred M (fun ρ ↦ D (ρ 0) (ρ 1) (ρ 2) (ρ 3))) :
    DefinablePred M (fun ρ ↦ DecidesBelow hk D (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) :=
  have ht := trans (M := M)
  DefinablePred.bex_const ht omega_mem ((subset_def 0 4).and
    (DefinablePred.ball_const ht (cohenPoset M κ hk).P_mem ((subset_def 4 0).imp
      ((subset_def 6 0).imp (hD.reindex (fun | 0 => 0 | 1 => 2 | 2 => 3 | _ => 1))))))

theorem good_def (hD : DefinablePred M (fun ρ ↦ D (ρ 0) (ρ 1) (ρ 2) (ρ 3))) (hΛ : Λ ∈ M) :
    DefinablePred M (fun ρ ↦ Good hk D Λ (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5)) := by
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have hP := (cohenPoset M κ hk).P_mem
  exact DefinablePred.ball_const ht hP ((off_def.reindex (fun | 0 => 1 | _ => 0)).imp
    (DefinablePred.ball_const ht hP (DefinablePred.ball_const ht hP
      ((inj_def 1 5).imp ((inj_def 0 5).imp ((DefinablePred.ball ht 2
        ((DefinablePred.mem hn 0 2).or ((DefinablePred.mem hn 0 1).or
          ((free_def hk hΛ).reindex (fun | 0 => 4 | 1 => 8 | _ => 0))))).imp
        (DefinablePred.bex_const ht hP ((subset_def 3 0).and
          ((off_def.reindex (fun | 0 => 4 | _ => 0)).and (DefinablePred.bex_const ht hP
            ((subset_def 0 1).and ((inj_def 0 10).and ((decidesBelow_def hk hD).reindex
              (fun | 0 => 5 | 1 => 6 | 2 => 8 | 3 => 10 | _ => 0))))))))))))))

/-- The condition `r`, the finite set `E` and the bound `m` are good for almost every small set. -/
def Stable (lam U : ZFSet.{u}) (D : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (Λ x k r E m : ZFSet.{u}) : Prop :=
  Often M κ lam U (fun S ↦ (∀ z ∈ r, BitOn S z) ∧ Good hk D Λ S x k r E m)

private theorem on_def : Definable2 M (fun S r ↦ ∀ z ∈ r, BitOn S z) :=
  DefinablePred.ball trans 1 (bitOn_def.reindex (fun | 0 => 1 | _ => 0))

theorem stable_def (h : Setting M κ lam U)
    (hD : DefinablePred M (fun ρ ↦ D (ρ 0) (ρ 1) (ρ 2) (ρ 3))) (hΛ : Λ ∈ M) :
    DefinablePred M (fun ρ ↦ Stable hk lam U D Λ (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  have ht := trans (M := M)
  have d := (on_def.reindex (fun | 0 => 0 | _ => 4)).and ((good_def hk hD hΛ).reindex
    (fun | 0 => 0 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 5 | _ => 6))
  refine (DefinablePred.bex_const ht h.normal.mem (DefinablePred.ball ht 0 d)).of_iff
    fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨A, hA, hs⟩
    refine h.normal.mem_of_superset h.kappa h.lambda hA (sep_mem_of_definable ?_ h.small_mem)
      ZFSet.sep_subset fun S hS ↦ ZFSet.mem_sep.mpr
        ⟨(h.normal.mem_subset_pKappaLambda h.kappa h.lambda hA).2 hS, hs S hS⟩
    exact (((((d.reindex
      (fun | 0 => 5 | 1 => 0 | 2 => 4 | 3 => 3 | 4 => 2 | 5 => 1 | _ => 0)).spec
        (hρ 4)).spec (hρ 3)).spec (hρ 2)).spec (hρ 1)).spec (hρ 0)
  · intro hs
    have hA : ∀ S ∈ ZFSet.sep (fun S ↦ (∀ z ∈ ρ 2, BitOn S z) ∧
        Good hk D Λ S (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) (pKappaLambdaIn M κ lam),
        (∀ z ∈ ρ 2, BitOn S z) ∧ Good hk D Λ S (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) :=
      fun S hS ↦ (ZFSet.mem_sep.mp hS).2
    exact ⟨_, hs, hA⟩

/-- The bits of a condition are bits over the larger index set. -/
theorem bits_lam (hkl : κ ⊆ lam) {p z : ZFSet.{u}} (hp : p ∈ (cohenPoset M κ hk).P)
    (hz : z ∈ p) : z ∈ bits lam := by
  obtain ⟨_, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (((mem_cohenPoset_P hk).mp hp).2.1 hz)
  obtain ⟨ξ, hξ, m, hm, rfl⟩ := ZFSet.mem_prod.mp ha
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hkl hξ, hm⟩, hb⟩

/-- Stable triples are dense. -/
theorem exists_stable (h : Setting M κ lam U) (hkl : κ ⊆ lam)
    (hD : Deciding M hk D (pKappaLambdaIn M κ lam) lam p₀)
    (hΛ : Slots κ (pKappaLambdaIn M κ lam) Λ) (hΛM : Λ ∈ M) (k : ℕ) {x p : ZFSet.{u}}
    (hx : x ∈ lam) (hp : p ∈ (cohenPoset M κ hk).P) (hp₀ : p₀ ⊆ p) :
    ∃ r ∈ (cohenPoset M κ hk).P, p ⊆ r ∧ ∃ E ∈ M, IsFiniteIn M E ∧ E ⊆ lam ∧
      ∃ m ∈ ZFSet.omega, Stable hk lam U D Λ x (zfNat k) r E m := by
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have hP := (cohenPoset M κ hk).P_mem
  have hpM := ht hP hp
  have hxM := ht h.lambda hx
  have hkM : zfNat.{u} k ∈ M := ht omega_mem (zfNat_mem_omega k)
  have hg := good_def hk hD.definable hΛM
  have dc : DefinablePred M (fun ρ ↦ Good hk D Λ (ρ 0) x (zfNat k) (ρ 1) (ρ 2) (ρ 3)) :=
    ((hg.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | 3 => 3 | 4 => 4 | _ => 5)).spec hkM).spec hxM
  have dE : DefinablePred M (fun ρ ↦ ∀ i ∈ ρ 1, i ∈ lam ∧ i ∈ ρ 0) :=
    DefinablePred.ball ht 1 ((DefinablePred.mem_const h.lambda 0).and (DefinablePred.mem hn 0 1))
  -- the property of the condition
  let R (S r : ZFSet.{u}) : Prop := (r ∈ (cohenPoset M κ hk).P ∧ p ⊆ r) ∧
    ∃ E ∈ M, IsFiniteIn M E ∧ (∀ i ∈ E, i ∈ lam ∧ i ∈ S) ∧
      ∃ m ∈ ZFSet.omega, Good hk D Λ S x (zfNat k) r E m
  have dR : Definable2 M R := ((DefinablePred.mem_const hP 1).and
    (((subset_def 0 1).reindex (fun | 0 => 0 | _ => 2)).spec hpM)).and
      (DefinablePred.ex ((definable1_isFiniteIn.reindex (fun _ ↦ 0)).and
        ((dE.reindex (fun | 0 => 1 | _ => 0)).and (DefinablePred.bex_const ht omega_mem
          (dc.reindex (fun | 0 => 2 | 1 => 3 | 2 => 1 | _ => 0))))))
  have hon := often_on h (finite_bits hk hp) fun z hz ↦ bits_lam hk hkl hp hz
  obtain ⟨r, hr, _, _, hr'⟩ := h.selects_bit.finite h dR (by
    refine h.mono hon (DefinablePred.ex ((definable1_isFiniteIn.reindex (fun _ ↦ 0)).and
      ((DefinablePred.ball ht 0 ((DefinablePred.mem_const h.selects_bit.bound 0).and
        (bitOn_def.reindex (fun | 0 => 2 | _ => 0)))).and
          (dR.reindex (fun | 0 => 1 | _ => 0))))) fun S hS hSp ↦ ?_
    have hSl := ((mem_pKappaLambdaIn h.lambda).mp hS).2.1
    obtain ⟨r, hr, hpr, hro, E, hE, hf, hES, hc⟩ :=
      exists_good hk hD hΛ hS h.small_mem hx hp hp₀ hSp k
    have hrM := ht hP hr
    exact ⟨r, hrM, isFiniteIn_of_finite hrM (finite_bits hk hr),
      fun z hz ↦ ⟨bits_lam hk hkl hr hz, hro z hz⟩, ⟨hr, hpr⟩,
      E, hE, hf, fun i hi ↦ ⟨hSl (hES i hi), hES i hi⟩, hc⟩)
  obtain ⟨_, _, _, hrP, _⟩ := h.exists_mem hr'
  -- the property of the finite set
  let R' (S E : ZFSet.{u}) : Prop := (∀ z ∈ r, BitOn S z) ∧
    ∃ m ∈ ZFSet.omega, Good hk D Λ S x (zfNat k) r E m
  have dR' : Definable2 M R' := ((on_def.reindex (fun | 0 => 1 | _ => 0)).spec hr).and
    (DefinablePred.bex_const ht omega_mem
      ((dc.reindex (fun | 0 => 2 | 1 => 0 | 2 => 3 | _ => 1)).spec hr))
  obtain ⟨E, hE, hEf, hEl, hE'⟩ := h.selects_mem.finite h dR' (by
    refine h.mono hr' (DefinablePred.ex ((definable1_isFiniteIn.reindex (fun _ ↦ 0)).and
      ((dE.reindex (fun | 0 => 1 | _ => 0)).and (dR'.reindex (fun | 0 => 1 | _ => 0))))) ?_
    rintro S _ ⟨ho, _, E, hE, hf, hES, hc⟩
    exact ⟨E, hE, hf, hES, ho, hc⟩)
  -- the bound
  let R'' (S m : ZFSet.{u}) : Prop := (∀ z ∈ r, BitOn S z) ∧ Good hk D Λ S x (zfNat k) r E m
  have dR'' : Definable2 M R'' := ((on_def.reindex (fun | 0 => 1 | _ => 0)).spec hr).and
    (((dc.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | _ => 3)).spec hE).spec hr)
  obtain ⟨m, hm, hm'⟩ := h.integer dR'' (by
    refine h.mono hE' (DefinablePred.bex_const ht omega_mem
      (dR''.reindex (fun | 0 => 1 | _ => 0))) ?_
    rintro S _ ⟨_, ho, m, hm, hg⟩
    exact ⟨m, hm, ho, hg⟩)
  exact ⟨r, hrP.1, hrP.2, E, hE, hEf, fun i hi ↦ hEl i hi, m, hm, hm'⟩

/-- Two stable triples are realised simultaneously, together with prescribed values at the slots of
a finite set. -/
theorem stable_common (h : Setting M κ lam U) (hkl : κ ⊆ lam)
    (hΛ : Slots κ (pKappaLambdaIn M κ lam) Λ) {x y r r' E E' g : ZFSet.{u}} {k l m m' : ℕ}
    (hs : Stable hk lam U D Λ x (zfNat k) r E (zfNat m))
    (hs' : Stable hk lam U D Λ y (zfNat l) r' E' (zfNat m'))
    (hg : g ∈ (cohenPoset M κ hk).P) (hr : r ⊆ g) (hr' : r' ⊆ g) (hml : m ≤ l)
    {t : Finset ZFSet.{u}} (htl : ∀ i ∈ t, i ∈ lam) (htc : t.card ≤ l)
    (htk : ∀ c ⊆ t, (∀ i ∈ c, i ∈ E) → c.card ≤ k)
    {b : ZFSet.{u} → ZFSet.{u}} (hb : ∀ i ∈ t, b i ∈ zfNat 2) :
    ∃ S ∈ pKappaLambdaIn M κ lam, (∀ i ∈ t, i ∈ S) ∧ ∃ q ∈ (cohenPoset M κ hk).P, g ⊆ q ∧
      (∀ i ∈ t, ∃ ξ ∈ κ, Slot Λ S i ξ ∧ ZFSet.pair (ZFSet.pair ξ (zfNat 0)) (b i) ∈ q) ∧
      (∃ v ∈ ZFSet.omega, v ⊆ zfNat m ∧ D q S x v) ∧
      ∃ v ∈ ZFSet.omega, v ⊆ zfNat m' ∧ D q S y v := by
  have hon := often_on h (finite_bits hk hg) fun z hz ↦ bits_lam hk hkl hg hz
  obtain ⟨S, hS, hall⟩ := h.all_finite (ι := Option (Option (Option t)))
    (P := fun | none => fun S ↦ ∀ z ∈ {x | x ∈ g}, BitOn S z
              | some none => fun S ↦ (∀ z ∈ r, BitOn S z) ∧ Good hk D Λ S x (zfNat k) r E (zfNat m)
              | some (some none) => fun S ↦
                  (∀ z ∈ r', BitOn S z) ∧ Good hk D Λ S y (zfNat l) r' E' (zfNat m')
              | some (some (some i)) => fun S ↦ i.val ∈ S) (by
    rintro (_ | _ | _ | i)
    · exact hon
    · exact hs
    · exact hs'
    · exact h.normal.fine i.val (htl i.val i.property))
  have htS : ∀ i ∈ t, i ∈ S := fun i hi ↦ hall (some (some (some ⟨i, hi⟩)))
  exact ⟨S, hS, htS, good_common hk hΛ hS hg (hall none) hr hr' (hall (some none)).2
    (hall (some (some none))).2 hml htS htc htk hb⟩

end TopologyByExample.OpenProblems.Resolved.FiniteControl
