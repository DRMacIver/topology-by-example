/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MengerProductReal
public import TopologyByExample.Theorems.MengerProductSize
public import TopologyByExample.OpenProblems.SelectionAndReals
import TopologyByExample.OpenProblems.Resolved.SelectionAndReals
import all TopologyByExample.Theorems.CoverGames

/-!
# From productivity on sets of reals to additivity of finite ω-selection

The catalogue uses finite sets to express the selection constraint. For
ω-covers the whole space is excluded in both conventions. For ordinary
covers we use the equivalence proved for TBE-OP-0145.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Solutions

open CoverGames SelectionPrinciples SelectionAndReals

/-- The catalogue and open-cover game formulations of finite ω-selection agree. -/
theorem selectionSfin_omega_iff_wins {X : Type*} [TopologicalSpace X] :
    SelectionSfin (omegaCovers X) (omegaCovers X) ↔ Wins .omega .fin .sequence X := by
  have hc {U : Set (Set X)} (h : U ∈ omegaCovers X) : Legal .omega U := by
    refine ⟨h.1.nonempty, h.1.isOpen, fun _ ↦ h.1.not_univ, fun s hs ↦ ?_⟩
    change s.Finite at hs
    simpa only [hs.coe_toFinset] using h.2.finite_subset hs.toFinset
  constructor
  · intro h
    have aux (U : ℕ → Set (Set X)) (hu : ∀ n, Legal .omega (U n)) :=
      h U (fun n ↦ legal_omega (hu n))
    choose! F hf hw using aux
    exact ⟨F, fun U V n he ↦ congrArg (fun Z ↦ F Z n) (funext fun i ↦ he i trivial),
      fun U hu ↦ ⟨fun n ↦ (hf U hu n).symm, (hc (hw U hu)).2.2.2⟩⟩
  intro h U hu
  obtain ⟨F, -, hw⟩ := h.out
  obtain ⟨hf, hcov⟩ := hw U fun n ↦ hc (hu n)
  refine ⟨F U, fun n ↦ (hf n).symm,
    mem_omegaCovers_of_forall_finset_subset ?_ ?_ fun s ↦ hcov s s.finite_toSet⟩
  · intro V hv
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    exact (hu n).1.isOpen V ((hf n).1 hn)
  intro hfull
  obtain ⟨n, hn⟩ := mem_iUnion.mp hfull
  exact (hu n).1.not_univ ((hf n).1 hn)

/-- TBE-OP-0145 is equivalent to Menger productivity among separable
metrizable spaces. -/
theorem op0145_iff_mengerProductive : MengerConsistentlyProductive ↔ MengerProductive := by
  rw [mengerProductive_iff_real]
  simp only [MengerConsistentlyProductive, TbeOp0145.isMengerSpace_iff_wins]

/-- TBE-OP-2177 follows from Menger productivity among separable metrizable spaces. -/
theorem op2177_of_mengerProductive (hp : MengerProductive) :
    SfinOmegaOmegaConsistentlyAdditive := by
  intro A B ha hb
  exact selectionSfin_omega_iff_wins.mpr (hp.omega_union
    (selectionSfin_omega_iff_wins.mp ha) (selectionSfin_omega_iff_wins.mp hb))

/-- Productivity for subsets of the real line already implies additivity
of finite ω-selection for sets of reals. -/
theorem op2177_of_op0145 (hp : MengerConsistentlyProductive) :
    SfinOmegaOmegaConsistentlyAdditive :=
  op2177_of_mengerProductive (op0145_iff_mengerProductive.mp hp)

/-- TBE-OP-0397 holds under Menger productivity. -/
theorem op0397_of_mengerProductive (hp : MengerProductive) :
    SfinOmegaOmegaSetOfRealsOfCardD := by
  obtain ⟨A, ha, hw, -⟩ := hp.exists_real_omega
  exact ⟨A, ha, selectionSfin_omega_iff_wins.mpr hw⟩

/-- TBE-OP-2174 holds under Menger productivity. -/
theorem op2174_of_mengerProductive (hp : MengerProductive) :
    MengerSubgroupOfIntPowNatOfCardD := by
  obtain ⟨G, hg, hw⟩ := hp.exists_int_subgroup
  exact ⟨G, ⟨G.zero_mem, fun _ hx _ hy ↦ G.add_mem hx hy, fun _ hx ↦ G.neg_mem hx⟩,
    hg, TbeOp0145.isMengerSpace_iff_wins.mpr hw⟩

end TopologyByExample.OpenProblems.Solutions
