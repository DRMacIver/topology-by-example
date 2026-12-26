/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Cut

/-!
# The open test for the new entries

For each pair of old entries for which the centre passes,
use one coordinate on the common level. A finite conjunction
of these tests is open for simultaneous convergence.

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

namespace Cut

variable {D} (C₀ : D.Cut A₀ q e α w)
include C₀

/-- The gate for all insertions in the interval at once. -/
theorem gate (hm : Merging D.T) (hd : D.Display A₀) :
    ∃ Q, D.Near (level D.T α) Q ∧ Q (D.view (level D.T α) w (line (A₀.label e))) ∧
      ∀ i ∈ A₀.X, ¬ A₀.ht i ⊆ α → ∀ v ∈ level D.T (A₀.ht i), v ⊆ w →
        Q (D.view (level D.T α) v (line (A₀.label i))) → A₀.Accepts q e i := by
  let U := {j : ZFSet.{u} × ZFSet.{u} | j.1 ∈ q ∧ j.2 ∈ q ∧
    A₀.ht j.2 ⊆ A₀.ht j.1 ∧ A₀.ht e ⊆ A₀.ht j.2 ∧ A₀.Pass j.1 j.2 e}
  have hf := (A₀.mem_lists.mp C₀.list).2.1
  have hfin : U.Finite := (hf.prod hf).subset fun _ h ↦ ⟨h.1, h.2.1⟩
  have he := A₀.entry C₀.list C₀.centre
  have ha := isOrdinal_aleph1In.isTransitive _ (A₀.countable _ he) C₀.low
  have hw := level_mem D.tree ha
  have hl : α ⊆ A₀.ht e := (A₀.ordinal he).isTransitive _ C₀.low
  have node (j) (hj : j ∈ U) := hd.node _ (A₀.entry C₀.list hj.1)
  choose! f hlevel hsub using fun j (hj : j ∈ U) ↦
    C₀.common j.1 hj.1 (fun _ h ↦ hj.2.2.1 (hj.2.2.2.1 h))
  choose! k hk htest using fun j (hj : j ∈ U) ↦
    hd.test _ (A₀.entry C₀.list hj.1) _ (A₀.entry C₀.list hj.2.1) hj.2.2.1
  let P (j : ZFSet.{u} × ZFSet.{u}) (x : ZFSet.{u}) :=
    ¬ D.Miss (point (A₀.label j.1)) (apply x (f j)) (k j)
  refine ⟨fun x ↦ ∀ j ∈ U, P j x,
    D.near_all hfin (P := P) (fun j hj ↦ D.near_hit hw (hlevel j hj) (node j hj) (hk j hj)),
    ?_, ?_⟩
  · intro j hj
    unfold P
    rw [C₀.evaluation hm hd he hl (node j hj) (hlevel j hj) (hsub j hj) C₀.node (fun _ h ↦ h)]
    exact (htest j hj e he hj.2.2.2.1).mp hj.2.2.2.2
  intro i hi hn v hv hvw hp a ha' b hb hba heb h
  have hj : (a, b) ∈ U := ⟨ha', hb, hba, heb, h⟩
  have hai : α ⊆ A₀.ht i := by
    rcases (A₀.ordinal hi).mem_trichotomous (isOrdinal_aleph1In.mem ha) with h | h | h
    · exact (hn ((isOrdinal_aleph1In.mem ha).isTransitive _ h)).elim
    · rw [h]
    · exact (A₀.ordinal hi).isTransitive _ h
  have hie : A₀.ht i ⊆ A₀.ht e := by
    have hh := dom_sub hvw
    rwa [(ZFSet.mem_sep.mp hv).2, (ZFSet.mem_sep.mp C₀.node).2] at hh
  apply (htest _ hj _ hi (fun _ h ↦ heb (hie h))).mpr
  have hx := hp _ hj
  unfold P at hx
  rwa [C₀.evaluation hm hd hi hai (node _ hj) (hlevel _ hj) (hsub _ hj) hv hvw] at hx

end Cut

end Chart

end TopologyByExample.Forcing.LevelSelection
