/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FanChain
public import Mathlib.Basic.Finite.Sum
public import Mathlib.Data.Fintype.Option

/-!
# Decisions which are stable on a normal ultrafilter

Suppose that for each small subset `S` of `λ` and each ordinal `y` below `λ` a finite set of
ordinals is decided by Cohen conditions. Using a normal fine ultrafilter we find, densely often, a
condition `r` and a finite set `v` such that for almost all `S` the part in `S` of the set
belonging to `S` and `y` is contained in `v`, up to an extension of `r` off `S`. Finitely many of
these extensions are compatible with each other.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.FanReflection

open Forcing Forcing.TransitiveModel Forcing.CohenSymmetry

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ lam U p₀ : ZFSet.{u}}
  {D : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- The condition `r` carries, for almost every `S`, a chain of `n` bounds with values in `v`. -/
def Stable (M : Set ZFSet.{u}) [TransitiveModel M] {lam : ZFSet.{u}} (κ U : ZFSet.{u})
    (hl : lam ∈ M) (D : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (n : ℕ)
    (y r v : ZFSet.{u}) : Prop :=
  Often M κ lam U (fun S ↦ (∀ z ∈ r, BitOn S z) ∧ ChainIn hl D n S y r (· ∈ v) n (zfNat 0))

private theorem on_def : Definable2 M (fun S r ↦ ∀ z ∈ r, BitOn S z) :=
  DefinablePred.ball trans 1 (bitOn_def.reindex (fun | 0 => 1 | _ => 0))

private theorem chain_def (h : Setting M κ lam U)
    (hD : DefinablePred M (fun ρ ↦ D (ρ 0) (ρ 1) (ρ 2) (ρ 3))) (n : ℕ) :
    DefinablePred M (fun ρ ↦ ChainIn h.lambda D n (ρ 0) (ρ 1) (ρ 2) (· ∈ ρ 3) n (zfNat 0)) :=
  ((chainIn_def h.lambda hD n n).reindex
    (fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | _ => 0)).spec
      (trans omega_mem (zfNat_mem_omega 0))

theorem stable_def (h : Setting M κ lam U)
    (hD : DefinablePred M (fun ρ ↦ D (ρ 0) (ρ 1) (ρ 2) (ρ 3))) (n : ℕ) :
    Definable3 M (Stable M κ U h.lambda D n) := by
  have ht := trans (M := M)
  have d := (on_def.reindex (fun | 0 => 0 | _ => 3)).and ((chain_def h hD n).reindex
    (fun | 0 => 0 | 1 => 2 | 2 => 3 | _ => 4))
  refine (DefinablePred.bex_const ht h.normal.mem (DefinablePred.ball ht 0 d)).of_iff
    fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨A, hA, hs⟩
    refine h.normal.mem_of_superset h.kappa h.lambda hA (sep_mem_of_definable ?_ h.small_mem)
      ZFSet.sep_subset fun S hS ↦ ZFSet.mem_sep.mpr
        ⟨(h.normal.mem_subset_pKappaLambda h.kappa h.lambda hA).2 hS, hs S hS⟩
    exact (((d.reindex (fun | 0 => 3 | 1 => 0 | 2 => 2 | 3 => 1 | _ => 0)).spec
      (hρ 2)).spec (hρ 1)).spec (hρ 0)
  · intro hs
    have hA : ∀ S ∈ ZFSet.sep (fun S ↦ (∀ z ∈ ρ 1, BitOn S z) ∧
        ChainIn h.lambda D n S (ρ 0) (ρ 1) (· ∈ ρ 2) n (zfNat 0)) (pKappaLambdaIn M κ lam),
        (∀ z ∈ ρ 1, BitOn S z) ∧ ChainIn h.lambda D n S (ρ 0) (ρ 1) (· ∈ ρ 2) n (zfNat 0) :=
      fun S hS ↦ (ZFSet.mem_sep.mp hS).2
    exact ⟨_, hs, hA⟩

/-- Almost every small set contains the coordinates of a finite set of bits. -/
theorem often_on (h : Setting M κ lam U) {s : Set ZFSet.{u}} (hs : s.Finite)
    (hb : ∀ z ∈ s, z ∈ bits lam) : Often M κ lam U (fun S ↦ ∀ z ∈ s, BitOn S z) := by
  induction s, hs using Set.Finite.induction_on with
  | empty =>
    have : (fun S : ZFSet.{u} ↦ ∀ z ∈ (∅ : Set ZFSet.{u}), BitOn S z) = fun _ ↦ True := by
      funext S
      simp
    rw [this]
    unfold Often
    rw [show ZFSet.sep (fun _ ↦ True) (pKappaLambdaIn M κ lam) = pKappaLambdaIn M κ lam by
      ext; simp]
    exact h.normal.top_mem
  | @insert z s _ _ ih =>
    have hz := hb z (Set.mem_insert _ _)
    have h₁ : Often M κ lam U (fun S ↦ BitOn S z) := by
      obtain ⟨_, ha, b, hb', rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨ξ, hξ, m, hm, rfl⟩ := ZFSet.mem_prod.mp ha
      have hW : bits lam ∈ M :=
        prod_mem (prod_mem h.lambda omega_mem) (trans omega_mem (zfNat_mem_omega 2))
      exact h.mono (P := fun S ↦ ξ ∈ S) (h.normal.fine ξ hξ)
        ((bitOn_def.reindex (fun | 0 => 1 | _ => 0)).spec (trans hW hz))
        (fun S _ hS ↦ ⟨ξ, hS, m, hm, b, hb', rfl⟩)
    have h₂ := h.and h₁ (ih fun z hz ↦ hb z (Set.mem_insert_of_mem _ hz))
    have : (fun S ↦ ∀ w ∈ insert z s, BitOn S w) = fun S ↦ BitOn S z ∧ ∀ w ∈ s, BitOn S w := by
      funext S
      simp
    rw [this]
    exact h₂

/-- Stable conditions are dense. -/
theorem exists_stable (h : Setting M κ lam U)
    (hD : Deciding M h.lambda D (pKappaLambdaIn M κ lam) p₀) (n : ℕ) {y p : ZFSet.{u}}
    (hy : y ∈ lam) (hp : p ∈ (cohenPoset M lam h.lambda).P) (hp₀ : p₀ ⊆ p) :
    ∃ r ∈ (cohenPoset M lam h.lambda).P, p ⊆ r ∧ ∃ v ∈ M, IsFiniteIn M v ∧ v ⊆ lam ∧
      Stable M κ U h.lambda D n y r v := by
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have hP := (cohenPoset M lam h.lambda).P_mem
  have hpM := ht hP hp
  have hyM := ht h.lambda hy
  have dsub : DefinablePred M (fun ρ ↦ ρ 0 ⊆ ρ 1) := (Delta0Pred.subset ht hn 0 1).toDefinable
  have dc : DefinablePred M (fun ρ ↦
      ChainIn h.lambda D n (ρ 0) y (ρ 1) (· ∈ ρ 2) n (zfNat 0)) :=
    ((chain_def h hD.definable n).reindex (fun | 0 => 1 | 1 => 0 | 2 => 2 | _ => 3)).spec hyM
  have dv : DefinablePred M (fun ρ ↦ ∀ x ∈ ρ 1, x ∈ lam ∧ x ∈ ρ 0) :=
    DefinablePred.ball ht 1 ((DefinablePred.mem_const h.lambda 0).and (DefinablePred.mem hn 0 1))
  -- the property of the condition
  let R (S r : ZFSet.{u}) : Prop := (r ∈ (cohenPoset M lam h.lambda).P ∧ p ⊆ r) ∧
    ∃ v ∈ M, IsFiniteIn M v ∧ (∀ x ∈ v, x ∈ lam ∧ x ∈ S) ∧
      ChainIn h.lambda D n S y r (· ∈ v) n (zfNat 0)
  have dR : Definable2 M R := ((DefinablePred.mem_const hP 1).and
    ((dsub.reindex (fun | 0 => 0 | _ => 2)).spec hpM)).and
      (DefinablePred.ex ((definable1_isFiniteIn.reindex (fun _ ↦ 0)).and
        ((dv.reindex (fun | 0 => 1 | _ => 0)).and
          (dc.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)))))
  have hon := often_on h (finite_bits h.lambda hp)
    fun z hz ↦ ((mem_cohenPoset_P h.lambda).mp hp).2.1 hz
  obtain ⟨r, hr, _, _, hr'⟩ := h.selects_bit.finite h dR (by
    refine h.mono hon (DefinablePred.ex ((definable1_isFiniteIn.reindex (fun _ ↦ 0)).and
      ((DefinablePred.ball ht 0 ((DefinablePred.mem_const h.selects_bit.bound 0).and
        (bitOn_def.reindex (fun | 0 => 2 | _ => 0)))).and
          (dR.reindex (fun | 0 => 1 | _ => 0))))) fun S hS hSp ↦ ?_
    have hSl := ((mem_pKappaLambdaIn h.lambda).mp hS).2.1
    obtain ⟨r, hr, hpr, hro, v, hv, hf, hvS, hc⟩ :=
      exists_chainIn h.lambda hD hS h.small_mem hSl hy hp hp₀ hSp n
    have hrM := ht hP hr
    exact ⟨r, hrM, isFiniteIn_of_finite hrM (finite_bits h.lambda hr),
      fun z hz ↦ ⟨((mem_cohenPoset_P h.lambda).mp hr).2.1 hz, hro z hz⟩, ⟨hr, hpr⟩,
      v, hv, hf, fun x hx ↦ ⟨hSl (hvS x hx), hvS x hx⟩, hc⟩)
  obtain ⟨_, _, _, hrP, _⟩ := h.exists_mem hr'
  -- the property of the finite set of values
  let R' (S v : ZFSet.{u}) : Prop := (∀ z ∈ r, BitOn S z) ∧
    ChainIn h.lambda D n S y r (· ∈ v) n (zfNat 0)
  have dR' : Definable2 M R' := ((on_def.reindex (fun | 0 => 1 | _ => 0)).spec hr).and
    ((dc.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hr)
  obtain ⟨v, hv, hvf, hvl, hv'⟩ := h.selects_mem.finite h dR' (by
    refine h.mono hr' (DefinablePred.ex ((definable1_isFiniteIn.reindex (fun _ ↦ 0)).and
      ((dv.reindex (fun | 0 => 1 | _ => 0)).and (dR'.reindex (fun | 0 => 1 | _ => 0))))) ?_
    rintro S _ ⟨ho, _, v, hv, hf, hvS, hc⟩
    exact ⟨v, hv, hf, hvS, ho, hc⟩)
  refine ⟨r, hrP.1, hrP.2, v, hv, hvf, fun x hx ↦ hvl x hx, h.mono hv' ?_ fun S _ hS ↦ hS.2⟩
  exact (dR'.reindex (fun | 0 => 1 | _ => 0)).spec hv

/-- Finitely many stable conditions with a common extension `g` are realised simultaneously. -/
theorem stable_common (h : Setting M κ lam U) {n : ℕ} {g X : ZFSet.{u}} {y r v : Fin n → ZFSet.{u}}
    (hs : ∀ i, Stable M κ U h.lambda D n (y i) (r i) (v i))
    (hg : g ∈ (cohenPoset M lam h.lambda).P) (hr : ∀ i, r i ⊆ g) (hX : X ⊆ lam)
    (hXf : {x | x ∈ X}.Finite) :
    ∃ S ∈ pKappaLambdaIn M κ lam, X ⊆ S ∧ ∃ q ∈ (cohenPoset M lam h.lambda).P, g ⊆ q ∧
      ∀ i, ∃ v' ∈ M, IsFiniteIn M v' ∧ v' ⊆ lam ∧ (∀ x ∈ S, x ∈ v' → x ∈ v i) ∧
        D q S (y i) v' := by
  have hon := often_on h (finite_bits h.lambda hg)
    fun z hz ↦ ((mem_cohenPoset_P h.lambda).mp hg).2.1 hz
  have : Finite {x | x ∈ X} := hXf.to_subtype
  obtain ⟨S, hS, hall⟩ := h.all_finite (ι := Option (Fin n ⊕ {x | x ∈ X}))
    (P := fun | none => fun S ↦ ∀ z ∈ {x | x ∈ g}, BitOn S z
              | some (.inl i) => fun S ↦ (∀ z ∈ r i, BitOn S z) ∧
                  ChainIn h.lambda D n S (y i) (r i) (· ∈ v i) n (zfNat 0)
              | some (.inr x) => fun S ↦ x.val ∈ S) (by
    rintro (_ | i | x)
    · exact hon
    · exact hs i
    · exact h.normal.fine x.val (hX x.property))
  obtain ⟨q, hq, hgq, hd⟩ := common_decision h.lambda hg (hall none) hr
    fun i ↦ (hall (some (.inl i))).2
  exact ⟨S, hS, fun x hx ↦ hall (some (.inr ⟨x, hx⟩)), q, hq, hgq, hd⟩

end TopologyByExample.OpenProblems.Resolved.FanReflection
