/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.BlockErrors
public import TopologyByExample.Forcing.RandomAutomorphisms.LinkedNames

/-!
# Countably many liftings from Cohen and σ-linked forcing

Let a sequence of events depend locally in measure on the rows of a real. Evaluate it
at a Cohen real and represent the events on each finite block by a single natural number.
A σ-linked stage containing this function gives countably many approximations in the
Cohen extension. A second application of the linked approximation lemma, this time
prescribing Cohen rows, gives countably many liftings in the original model.

At each step we allow three times the previous error. One acceptable code and two codes
close to it give a bound by the triangle inequality.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.FilterMiller IndependentSplitting Filter MeasureTheory

/-- Every real of the larger model belongs to a σ-linked extension of the smaller
one. This includes a union of stages as far as reals are concerned. -/
structure LinkedStages (W V : Set ZFSet.{u}) [TransitiveModel W] [TransitiveModel V] : Prop where
  subset : W ⊆ V
  reads : ∀ u : ℕ → ℕ, RealFun V u → ∃ K : CTM.{u}, RealFun K.carrier u ∧
    ∃ P R H, IsGenExt W K.carrier P R H ∧ ∃ c ∈ W, IsLinked P R c

variable {U W V : Set ZFSet.{u}} [TransitiveModel U] [TransitiveModel W] [TransitiveModel V]
  {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsFiniteMeasure μ]
  {E : EventModel U μ} {J x : ℕ → Finset ℕ} {e : ℕ → Set Ω}
  {Z : (ℕ → Finset ℕ) → ℕ → Set Ω} {q : ℕ}

private theorem linked_approx (hUW : U ⊆ W) (hWV : LinkedStages W V)
    (hJ : RealFun U J) (hx : RealFun W x) (he : e ∈ E.seqs)
    (hZ : ∀ b, RealFun U b → Z b ∈ E.seqs) (hZX : Z x ∈ gen V e)
    (hlocal : IsLocal V μ J Z) (hq : 0 < q) :
    ∃ f : ℕ × ℕ → ℕ, Real W {p : (ℕ × ℕ) × ℕ | p.2 = f p.1} ∧
      ∀ b, RealFun U b → ∃ n, ∀ᶠ j in atTop, x j = b j →
        (j, f (n, j)) ∈ Block.good μ J e (Z b) q := by
  obtain ⟨u, hu, huZ⟩ := Block.exists_codes (hWV.subset (hUW hJ)) hZX
  obtain ⟨K, hu', P, R, H, hX, c, hc, hL⟩ := hWV.reads u hu
  have hu'' : Real K.carrier {p : (ℕ × ℕ) × ℕ | p.2 = u p.1.2} := by
    have hp : Term K.carrier (fun ρ ↦ de ((ℕ × ℕ) × ℕ) (ρ 0)) := .ofDef (.var 0)
    exact STerm.real (.setOf (hp.snd.eq (Term.app hu' hp.fst.snd)))
  obtain ⟨g, hg, h⟩ := exists_linked_family hX hc hL (Rows.trivial W P R H)
    (u := fun p ↦ u p.2) hu'' (hUW (Block.real_near hJ he (3 * q)))
  let f (p : ℕ × ℕ) := g ((0, p.1), p.2, ∅)
  have hf : Real W {p : (ℕ × ℕ) × ℕ | p.2 = f p.1} := by
    have hp : Term W (fun ρ ↦ de ((ℕ × ℕ) × ℕ) (ρ 0)) := .ofDef (.var 0)
    exact STerm.real (.setOf (hp.snd.eq (Term.app hg
      (((Term.const 0).prodMk hp.fst.fst).prodMk (hp.fst.snd.prodMk (.const ∅))))))
  refine ⟨f, hf, fun b hb ↦ ?_⟩
  let T := {p : ℕ × ℕ | x p.1 = b p.1 → p ∈ Block.good μ J e (Z b) (3 * q)}
  have hT : Real W T := by
    have hp : Term W (fun ρ ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
    exact STerm.real (.setOf (.imp ((Term.app hx hp.fst).eq (Term.app (hUW hb) hp.fst))
      (hp.mem (.const (hUW (Block.real_good hJ he (hZ b hb) _))))))
  have h0 : RealFun W (fun _ ↦ (∅ : Finset ℕ)) := by
    have hp : Term W (fun ρ ↦ de (ℕ × Finset ℕ) (ρ 0)) := .ofDef (.var 0)
    exact STerm.real (.setOf (hp.snd.eq (.const ∅)))
  have hgood : ∀ᶠ j in atTop, ∅ = (∅ : Finset ℕ) → (j, u j) ∈ T := by
    have hq' : (0 : ℝ) < ((3 * q : ℕ) : ℝ) := by positivity
    filter_upwards [hlocal x b (hWV.subset hx) (hWV.subset (hUW hb))
      (1 / ((3 * q : ℕ) : ℝ)) (by positivity)] with j hj _ heq
    change ((3 * q : ℕ) : ℝ) * μ.real (differ (J j) (Block.row e (u j)) (Z b)) ≤ 1
    rw [huZ, mul_comm]
    exact (le_div_iff₀ hq').mp (hj heq)
  obtain ⟨n, hn⟩ := h 0 _ h0 (fun _ ↦ Set.mem_singleton _) _ hT hgood
  refine ⟨n, ?_⟩
  filter_upwards [hn] with j hj heq
  obtain ⟨v, hv, hw⟩ := hj fun _ _ ha hb' ↦ Block.diameter (ha heq) (hb' heq)
  exact Block.approx (hv heq) hw

/-- Countably many liftings from a generic sequence of free rows and a σ-linked tail. -/
theorem covered_of_rows {P R c : ZFSet.{u}} {H : Set ZFSet.{u}}
    (hX : IsGenExt U W P R H) (hc : c ∈ U) (hL : IsLinked P R c)
    (S : Rows U P R H x Set.univ) (hx : RealFun W x)
    (hWV : LinkedStages W V) (hJ : RealFun U J) (he : e ∈ E.seqs)
    (hZ : ∀ b, RealFun U b → Z b ∈ E.seqs) (hZX : Z x ∈ gen V e)
    (hlocal : IsLocal V μ J Z) (hq : 0 < q) : Covered E J Z q := by
  obtain ⟨f, hf, h⟩ := linked_approx hX.subset_model hWV hJ hx he hZ hZX hlocal
    (show 0 < 3 * q by positivity)
  obtain ⟨g, hg, hg'⟩ := exists_linked_family hX hc hL S hf (Block.real_near hJ he (3 * q))
  let F (p : ℕ × ℕ × Finset ℕ × ℕ) :=
    Block.row e (g (Coded.dec p.1, p.2.1, p.2.2.1)) p.2.2.2
  have hF : E.Fam F := by
    have hp : Term U (fun ρ ↦ de (ℕ × ℕ × Finset ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
    exact E.fam he (Block.evTerm (Term.app hg
      (hp.fst.dec.prodMk (hp.snd.fst.prodMk hp.snd.snd.fst))) hp.snd.snd.snd)
  refine ⟨F, hF, fun b hb ↦ ?_⟩
  obtain ⟨i, hi⟩ := h b hb
  obtain ⟨n, hn⟩ := hg' i b hb (fun _ ↦ Set.mem_univ _) _
    (Block.real_good hJ he (hZ b hb) _) hi
  refine ⟨Coded.enc (i, n), ?_⟩
  filter_upwards [hn] with j hj
  obtain ⟨v, hv, hw⟩ := hj fun _ _ ↦ Block.diameter
  simp only [F, Coded.dec_enc]
  exact Block.approx hv hw

end TopologyByExample.RandomAutomorphisms
