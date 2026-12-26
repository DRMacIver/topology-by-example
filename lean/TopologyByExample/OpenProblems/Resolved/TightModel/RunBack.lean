/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.UpperRows

/-!
# Backward tests on the actual list

A single bound on all earlier projections of each label suffices
for every block used in the induction. Tables come from the
children of the chosen token.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

open PPointLimit ProperIteration ENS PartitionTight Parts

variable {P Z l c γ τ : ZFSet.{u}}

variable {A₀ : Deck V} {S : D.Filters} {u₀ : ZFSet.{u}}

variable {D} {Λ : Kit V} {hτ : τ ∈ V} {I₀ : Index V D.allRows}

/-- Requirements on the bounds and the pass relation of an array kit. -/
structure Rule (S : D.Filters) (I₀ : Index V D.allRows) (Λ : Kit V) : Prop where
  /-- The table codes are present. -/
  codes : S.stock ⊆ Λ.U
  /-- The required demand from each such code. -/
  demands : ∀ l ∈ Λ.L, ∀ p ∈ S.stock, Λ.pass l p → S.Demands I₀ (left l) (line l) p
  /-- Every earlier view is indexed below a sufficiently high later cut. -/
  bounds : ∀ l ∈ Λ.L, ∀ γ ∈ aleph1In V, apply Λ.b l ∈ γ →
    ∀ α ∈ left l, ∀ v ∈ level D.T (left l), D.view (level D.T α) v (line l) ∈ I₀.cut γ

namespace Run

variable (U₀ : D.Run (Λ.deck hτ) q e α w d)
include U₀

/-- All earlier projected values are visible at a strictly later height. -/
theorem below_cut (R₀ : Rule S I₀ Λ) (hi : i ∈ upper (Λ.deck hτ) q α)
    (hj : j ∈ upper (Λ.deck hτ) q α) (h : (Λ.deck hτ).ht j ∈ (Λ.deck hτ).ht i) :
    D.along (Λ.deck hτ) α d j ∈ I₀.cut ((Λ.deck hτ).ht i) := by
  have hlink := (Λ.deck hτ).fits U₀.list hj.1 i hi.1
  have hb := ((((Λ.copies hτ).link (U₀.entry hj) (U₀.entry hi)).mp hlink).1 h).1
  rw [Λ.deck_bound] at hb
  apply R₀.bounds _ (Λ.deck_member hτ (U₀.entry hj)) _
    ((Λ.deck hτ).countable _ (U₀.entry hi)) hb
  · rw [← Λ.ht_eq hτ (U₀.entry hj)]
    exact U₀.above hj
  rw [← Λ.ht_eq hτ (U₀.entry hj)]
  exact U₀.at_level hj.1

/-- Every actual high entry at the translated source gives the
backward implication for a block of strictly earlier values. -/
theorem backward (R₀ : Rule S I₀ Λ) (N : Model V θ K)
    (hc : Λ.Crown hτ K l m) (hr : Λ.Ready K) (hk : τ ∈ K)
    (he : (Λ.deck hτ).ht e = Model.height V K) (hf : (Λ.deck hτ).Fits m q)
    (hi : i ∈ upper (Λ.deck hτ) q α) (hx : X ∈ D.blocks α)
    (hs : ∀ x ∈ X, ∃ j ∈ upper (Λ.deck hτ) q α,
      (Λ.deck hτ).ht j ∈ (Λ.deck hτ).ht i ∧ D.along (Λ.deck hτ) α d j = x) :
    S.Back K α (replacePrefix (apply S.c α) d) X (D.along (Λ.deck hτ) α d i) := by
  have ha := U₀.above hi
  have hw := U₀.at_level hi.1
  obtain ⟨ht, hwt⟩ := U₀.translate (S.node U₀.small) hw ha ZFSet.sep_subset
  apply S.back_of_tables I₀ U₀.merging ha hw (U₀.display.row _ (U₀.entry hi)) hx _ ht hwt
  · intro g hg hgk
    have hst := S.mem_stock.mpr ⟨α, U₀.small, g, hg, rfl⟩
    have hak := (ZFSet.mem_inter.mp (show α ∈ Model.height V K from he ▸ U₀.low)).1
    have h := hc.imposes N hr hk (U₀.entry hi) (he ▸ U₀.high hi) (hf _ hi.1)
      (R₀.codes hst) (N.pair hak hgk)
    have h' := R₀.demands _ (Λ.deck_member hτ (U₀.entry hi)) _ hst h
    rw [← Λ.ht_eq hτ (U₀.entry hi)] at h'
    exact h' _ ha g hg rfl
  intro x h
  obtain ⟨j, hj, hji, rfl⟩ := hs x h
  exact U₀.below_cut R₀ hi hj hji

end Run

end Chart

end TopologyByExample.Forcing.LevelSelection
