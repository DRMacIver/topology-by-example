/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenEscape.Statement
public import TopologyByExample.Forcing.Layer007
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.Constructible.Condensation
import TopologyByExample.Forcing.CohenSymmetry.Syntax
import TopologyByExample.Forcing.Bridge.MillerPrinciplesSyntax

/-!
# A closed sentence for escape from finite positive observations

Finite observations below a stage belong to the transitive model.
We express finiteness by an internal bijection and read the closure
and escape inequalities directly from the two function graphs.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenEscape

open PureDelta0 MillerSyntax

private theorem record_def (R a n k s : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ZFSet.pair (ρ a) (ZFSet.pair (ρ n) (ZFSet.pair (ρ k) (ρ s))) ∈ ρ R) := by
  refine (bex_pair_mem R ((eq 1 (a + 2)).and
    (bex_pair 0 ((eq 1 (n + 4)).and (isPair (k + 4) (s + 4) 0))))).of_iff fun ρ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  constructor
  · rintro ⟨_, _, h, rfl, _, _, rfl, rfl, rfl⟩
    exact h
  exact fun h ↦ ⟨_, _, h, rfl, _, _, rfl, rfl, rfl⟩

/-- The rule `R` offers the value `k` at `(a, n)` for some finite subset of `a` and `X`. -/
@[expose] public def OfferAt (T : Set ZFSet.{u}) (w R X a n k : ZFSet.{u}) : Prop :=
  ∃ s ∈ T, (∃ m ∈ w, HasBijectionIn T m s) ∧ s ⊆ a ∧ s ⊆ X ∧
    ZFSet.pair a (ZFSet.pair n (ZFSet.pair k s)) ∈ R

public theorem offer_def (w R X a n k : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      OfferAt T (ρ w) (ρ R) (ρ X) (ρ a) (ρ n) (ρ k)) :=
  PureFormula.ex ((CohenSymmetry.finite_def (w + 1) 0).and
    ((subset 0 (a + 1)).and ((subset 0 (X + 1)).and
      (record_def (R + 1) (a + 1) (n + 1) (k + 1) 0))).toPureFormula)

public theorem offer_iff {T : Set ZFSet.{u}} [TransitiveModel T] {R X a n k : ZFSet.{u}}
    (ha : a ∈ aleph1In T) : OfferAt T ZFSet.omega R X a n k ↔ Offers R X a n k := by
  constructor
  · rintro ⟨s, _, hf, h⟩
    exact ⟨s, CohenSymmetry.finite_out ((CohenSymmetry.finite_iff T s).mp hf), h⟩
  rintro ⟨s, hf, hs, h⟩
  have ham := TransitiveModel.trans (M := T) aleph1In_mem ha
  obtain ⟨z, hz, hzfin, he⟩ := CohenSymmetry.realise_finite hf
    (fun _ hx ↦ TransitiveModel.trans ham (hs hx))
  obtain rfl : z = s := ZFSet.ext he
  exact ⟨z, hz, (CohenSymmetry.finite_iff T z).mpr hzfin, hs, h⟩

private def ClosedAt (κ b a : ZFSet.{u}) : Prop :=
  ∀ i ∈ a, ∀ y ∈ κ, ZFSet.pair i y ∈ b → y ∈ a

private theorem closed_def (κ b a : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ClosedAt (ρ κ) (ρ b) (ρ a)) :=
  ball a (ball (κ + 1) ((pair_mem 1 0 (b + 2)).imp (mem 0 (a + 2))))

/-- The value at `n` of the function which `g` assigns to `a` is above `k`. -/
@[expose] public def AboveAt (w W g a n k : ZFSet.{u}) : Prop :=
  ∀ f ∈ W, ZFSet.pair a f ∈ g → ∀ y ∈ w, ZFSet.pair n y ∈ f → k ∈ y

public theorem above_def (w W g a n k : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ AboveAt (ρ w) (ρ W) (ρ g) (ρ a) (ρ n) (ρ k)) :=
  ball W ((pair_mem (a + 1) 0 (g + 1)).imp
    (ball (w + 1) ((pair_mem (n + 2) 0 1).imp (mem (k + 2) 0))))

public theorem above_iff {T : Set ZFSet.{u}} [TransitiveModel T] {g a n k : ZFSet.{u}}
    (hg : ZFSet.IsFunc (aleph1In T) (omegaFunsIn T) g)
    (ha : a ∈ aleph1In T) (hn : n ∈ ZFSet.omega) :
    AboveAt ZFSet.omega (omegaFunsIn T) g a n k ↔ k ∈ apply (apply g a) n := by
  unfold AboveAt
  rw [value_iff hg ha, value_iff (mem_omegaFunsIn.mp (apply_mem_codomain hg ha)).2 hn]

private def StageAt (T : Set ZFSet.{u}) (w κ W R g X b a : ZFSet.{u}) : Prop :=
  ClosedAt κ b a →
    (∀ n ∈ w, ∃ k ∈ w, OfferAt T w R X a n k) →
      ∀ N ∈ w, ∃ n ∈ w, n ∉ N ∧
        ∃ k ∈ w, OfferAt T w R X a n k ∧ AboveAt w W g a n k

private theorem stage_def (w κ W R g X b a : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      StageAt T (ρ w) (ρ κ) (ρ W) (ρ R) (ρ g) (ρ X) (ρ b) (ρ a)) := by
  have ht := PureFormula.ball w (PureFormula.bex (w + 1)
    (offer_def (w + 2) (R + 2) (X + 2) (a + 2) 1 0))
  have he := PureFormula.ball w (PureFormula.bex (w + 1)
    ((mem 0 1).not.toPureFormula.and (PureFormula.bex (w + 2)
      ((offer_def (w + 3) (R + 3) (X + 3) (a + 3) 1 0).and
        (above_def (w + 3) (W + 3) (g + 3) (a + 3) 1 0).toPureFormula))))
  exact (closed_def κ b a).toPureFormula.imp (ht.imp he)

private def Statement : Body.{0} := fun T w κ _ W _ _ ↦
  ∀ R ∈ T, ∃ g ∈ T, ZFSet.IsFunc κ W g ∧
    ∀ X ∈ T, X ⊆ κ → ∃ b ∈ T, ZFSet.IsFunc κ κ b ∧
      ∀ a ∈ κ, StageAt T w κ W R g X b a

private theorem statement_def : Expressible Statement :=
  PureFormula.all (PureFormula.ex ((isFunc 6 4 0).toPureFormula.and
    (PureFormula.all ((subset 0 7).toPureFormula.imp
      (PureFormula.ex ((isFunc 8 8 0).toPureFormula.and
        (PureFormula.ball 8 (stage_def 10 9 7 4 3 2 1 0))))))))

private theorem statement_iff (T : Set ZFSet.{0}) [TransitiveModel T] :
    Interpreted Statement T ↔ EscapeIn T := by
  unfold Interpreted Statement EscapeIn
  refine forall_congr' fun R ↦ imp_congr_right fun _ ↦ exists_congr fun g ↦ ?_
  rw [TransitiveModel.mem_funsIn aleph1In_mem omegaFunsIn_mem, and_assoc]
  refine and_congr_right fun _ ↦ and_congr_right fun hg ↦ forall_congr' fun X ↦
    imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ exists_congr fun b ↦
    and_congr_right fun _ ↦ and_congr_right fun hb ↦
    forall_congr' fun a ↦ imp_congr_right fun ha ↦ ?_
  have hc : ClosedAt (aleph1In T) b a ↔ ∀ i ∈ a, apply b i ∈ a :=
    forall_congr' fun i ↦ imp_congr_right fun hi ↦
      value_iff hb (isOrdinal_aleph1In.isTransitive _ ha hi) (fun v ↦ v ∈ a)
  simp only [StageAt, hc, offer_iff ha]
  refine imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ forall_congr' fun N ↦
    imp_congr_right fun _ ↦ exists_congr fun n ↦ and_congr_right fun hn ↦
    and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ above_iff hg ha hn

/-- A single first-order sentence expresses escape from finite positive
observations in every transitive model. -/
public theorem exists_sentence : ∃ σ : ZFFormula, σ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M σ ↔ EscapeIn M) :=
  MillerSyntax.closed statement_def EscapeIn statement_iff

end TopologyByExample.Forcing.CohenEscape
