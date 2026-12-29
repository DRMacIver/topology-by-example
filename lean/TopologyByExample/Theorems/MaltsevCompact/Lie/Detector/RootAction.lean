/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Detector.Minimal
public import TopologyByExample.Theorems.MaltsevCompact.Lie.Detector.Decompose
public import TopologyByExample.Theorems.MaltsevCompact.Lie.ChainAction

/-!
# A special unitary action supported in one ideal

A root triple considered as a chain of length one yields a matrix
action with image in the ideal. Choosing a coroot of minimal norm makes
the decomposition theorem applicable. The integrated conjugation is
trivial on every matrix commuting with that ideal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

namespace TopologyByExample.MaltsevCompact.Lie

attribute [local instance 100] LieRing.ofAssociativeRing

variable {ι : Type} [Fintype ι] [DecidableEq ι] {S : Closed ι}

attribute [local instance] tracePair

open scoped InnerProductSpace

variable {I : Submodule ℂ (Mat ι)}

open SpecialTwo

namespace Cartan.Triple

variable {T : Cartan S} {α : T.Weight} (p : Triple α)

/-- The chain of length one associated to a single triple. -/
def singleton : Family T (Fin 1) where
  α _ := α
  p _ := p
  d := p.h
  pos _ := by rw [p.value]; norm_num
  lower i j hij := (hij (Subsingleton.elim i j)).elim

theorem chain : p.singleton.Chain := by
  intro i j
  rw [Subsingleton.elim i j, Family.entry, Family.value]
  simp [Diagram.chain]

/-- The two-by-two matrix action of a root triple. -/
def action := p.singleton.action p.chain

theorem action_one : p.action.ρ 1 = 0 :=
  (p.singleton.operators p.chain).assign_one

theorem action_h : p.action.hh = p.h.val := p.singleton.action_coroot p.chain 0

theorem action_e : p.action.ee = p.e :=
  ((p.singleton.operators p.chain).assign_e (show 0 < 1 by decide)).trans
    (p.singleton.op_e p.chain 0)

theorem action_f : p.action.ff = p.eᴴ := by
  rw [← p.action_e, Action.ee, Action.ff, ← p.action.adj, Standard.mu_adj]

theorem resides (hi : MatrixIdeal S I) (ha : T.RootIn I α) (X : Mat₂) :
    p.action.ρ X ∈ I := by
  obtain ⟨he, hh, hf⟩ := hi.triple_mem ha p
  rw [p.action.expand p.action_one, p.action_h, p.action_e, p.action_f]
  exact I.add_mem (I.add_mem (I.smul_mem _ hh) (I.smul_mem _ he)) (I.smul_mem _ hf)

end Cartan.Triple

namespace MatrixIdeal

variable (h : MatrixIdeal S I)

include h

theorem root_action (hc : CentreFree S) (hn : I ≠ ⊥) :
    ∃ R : Action S 1, R.ρ 1 = 0 ∧ (∀ X, R.ρ X ∈ I) ∧ R.Short I ∧
      ∃ x ∈ I, ⁅R.hh, x⁆ ≠ 0 := by
  obtain ⟨T, _⟩ := Cartan.exists_mem (S.herm.zero_mem)
  obtain ⟨α, ha, p, hp⟩ := T.minimal (h.root_in hc hn T)
  refine ⟨p.action, p.action_one, p.resides h ha, ?_, p.e, (h.triple_mem ha p).1, ?_⟩
  · intro X hx hne z he
    rw [p.action_h] at he
    exact p.short h hp hx hne he
  · rw [p.action_h, IsSl2Triple.lie_h_e_smul ℂ p.sl]
    exact smul_ne_zero two_ne_zero p.e_ne

theorem detector (hc : CentreFree S) (hn : I ≠ ⊥) :
    ∃ (b : C(SU, S.carrier)) (f : SU → I → I) (n : ℕ), 0 < n ∧ Shape f n ∧
      (b 1).val = 1 ∧ (∀ g x, (f g x).val = (b g).val * x.val * (b g).valᴴ) ∧
      ∀ g Y, (∀ X ∈ I, ⁅X, Y⁆ = (0 : Mat ι)) → (b g).val * Y * (b g).valᴴ = Y := by
  obtain ⟨R, ho, hi, ht, he⟩ := h.root_action hc hn
  have hs : R.Stable I := fun X ↦ h.bracket (R.mem X)
  obtain ⟨n, hn, hp⟩ := Action.decompose hs ht ho
  let b : C(SU, S.carrier) := ⟨fun g ↦ ⟨R.integrate g, R.integrate_mem g⟩,
    R.continuous_integrate.subtype_mk _⟩
  exact ⟨b, _, n, hp he, hn, R.integrate_one, hs.onSpace_val,
    fun g Y hY ↦ R.integrate_fixed (fun X ↦ hY _ (hi X)) g⟩

end MatrixIdeal

end TopologyByExample.MaltsevCompact.Lie
