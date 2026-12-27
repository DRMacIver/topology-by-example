/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.AllReadings
public import TopologyByExample.OpenProblems.Resolved.TightModel.BasisName
public import TopologyByExample.OpenProblems.Resolved.TightModel.Mandate

/-!
# Testing subsequence convergence by the forcing relation

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageReflection TreePromises LevelSelection CoherentTree

variable {T α β γ δ Ω μ a b e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]
  {hg : FinalGeneric I G} {H : Set ZFSet.{u}}

open SmallCompact CohenSymmetry

namespace SpaceCase

variable {U U' D' F Z m n w k s v : ZFSet.{u}} {K : Set ZFSet.{u}}

/-- The five parameters of the convergence formula. -/
def five (X B f x r : ZFSet.{u}) :=
  envCons X (envCons B (envCons f (inputs x r)))

/-- A choice of names and formula for testing the correctness of witnesses. -/
structure Recipe (D : Reading V) where
  /-- Name of the whole family. -/
  σ : ZFSet.{u}
  /-- Internal name. -/
  mem : σ ∈ V
  /-- Well-formedness. -/
  named : IsName D.T σ
  /-- Interpretation. -/
  eval : ∀ H, IsGeneric D.poset H → val H σ = D.basis H
  /-- A single formula. -/
  φ : ZFFormula
  /-- The intended interpretation at the five arguments. -/
  spec : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ W) →
    (Realize W φ ρ ↔ ConvergesAt ZFSet.omega (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4))

/-- Existence by definability and the basis name construction. -/
theorem recipe (D : Reading V) : Nonempty (Recipe D) := by
  have hf : TreePoset.Uniform.{u} fun _ _ ρ ↦
      ConvergesAt ZFSet.omega (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
    unfold ConvergesAt
    udef
  obtain ⟨φ, hφ⟩ := hf
  obtain ⟨σ, hm, hn, he⟩ := basis_name D
  exact ⟨σ, hm, hn, he, φ, hφ⟩

namespace Recipe

variable {D : Reading V} {E : Reading M.carrier}

/-- The names used as parameters. -/
def params (d : Recipe D) (f x r : ZFSet.{u}) :=
  five (check ∅ D.X) d.σ (check ∅ f) (check ∅ x) (check ∅ r)

/-- The test that t forces the proposed limit and subsequence to work. -/
def confirms (d : Recipe D) (f t x r : ZFSet.{u}) :=
  Forces D.poset d.φ t (d.params f x r)

variable (d : Recipe E)

/-- The existential search over nodes exactly recovers convergence. -/
theorem realizes (hh : IsGeneric E.poset H) (hf : f ∈ M.carrier)
    (hx : x ∈ M.carrier) (hr : r ∈ M.carrier) :
    ConvergesAt ZFSet.omega E.X (E.basis H) f x r ↔ ∃ t ∈ H, d.confirms f t x r := by
  have h0 : ∅ ∈ H := hh.one_mem
  have hP := b2_empty_mem_souslinTree E.souslin
  have hm (i) : d.params f x r i ∈ M.carrier := by
    cases i with
    | zero => exact check_mem (empty_mem _) E.points
    | succ i =>
      rcases i with _ | _ | _ | i
      · exact d.mem
      · exact check_mem (empty_mem _) hf
      · exact check_mem (empty_mem _) hx
      · exact check_mem (empty_mem _) hr
  have hn (i) : IsName E.poset.P (d.params f x r i) := by
    rcases i with _ | _ | _ | _ | i
    · exact isName_check hP _
    · exact d.named
    all_goals exact isName_check hP _
  have h := d.spec (M.extend _ hh).carrier (val H ∘ d.params f x r) fun i ↦
    ⟨_, hm i, hn i, rfl⟩
  refine Iff.trans ?_ (truth_lemma hh d.φ hm hn)
  refine Iff.trans ?_ h.symm
  change _ ↔ ConvergesAt _ (val H (check ∅ E.X)) (val H d.σ) (val H (check ∅ f))
    (val H (check ∅ x)) (val H (check ∅ r))
  rw [val_check h0, d.eval H hh, val_check h0, val_check h0, val_check h0]

end Recipe

end SpaceCase

end TopologyByExample.Forcing.TightIteration
