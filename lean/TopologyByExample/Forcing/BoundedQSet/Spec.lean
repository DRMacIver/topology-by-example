/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Mixed
public import TopologyByExample.Forcing.Iteration.Iterand.SmallNames

/-!
# The iteration with two kinds of tasks

We define the countable support iteration of length `ω₂` in which each stage forces with the
poset for the task given by a bookkeeping function. The names of the conditions are small.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing

/-- The sets of the ground model used by the coding forcings. -/
structure Ground (M : Set ZFSet.{u}) where
  /-- The tower. -/
  B : ZFSet.{u}
  /-- The almost disjoint family. -/
  A : ZFSet.{u}
  /-- The code for pairs. -/
  e : ZFSet.{u}
  memB : B ∈ M
  memA : A ∈ M
  meme : e ∈ M

variable {M : Set ZFSet.{u}} [TransitiveModel M] (D : Ground M)

/-- The constants of the formula. -/
def consts (D : Ground M) : ℕ → ZFSet.{u}
  | 11 => D.B
  | 12 => D.A
  | 13 => D.e
  | i => constants (aleph1In M) i

/-- The constants of the formula belong to the model. -/
theorem consts_mem (i : ℕ) : consts D i ∈ M := by
  unfold consts
  split
  exacts [D.memB, D.memA, D.meme, constants_mem aleph1In_mem i]

/-- The forcings for the tasks, as posets given by a formula. -/
def mixData (D : Ground M) (mode : GapDemand := .rapid) : Iterand.Described M where
  form := fun W ρ ↦ MixOn W ρ mode
  par := consts D
  X := rndBinSeqs
  one := rndBinSeqs
  pure := pure_mixOn mode
  par_mem := consts_mem D
  X_mem := rndBinSeqs_mem
  one_mem := rndBinSeqs_mem
  one_subset := fun _ h ↦ h
  poset := fun N _ hN _ _ hc hg ↦
    mixPoset N (hN aleph1In_mem) (hN D.memB) (hN D.memA) (hN D.meme) hc hg mode
  poset_one := fun _ _ _ _ _ _ _ ↦ mixPoset_one
  poset_subset := fun _ _ _ _ _ _ _ _ ↦ mixPoset_subset
  form_iff := fun N _ hN c g hc hg σ hσ τ hτ ↦ by
    refine mixOn_iff (I := aleph1In M) (ρ := Iterand.assign (consts D) c g σ τ) (fun i ↦ ?_)
      (hI := hN aleph1In_mem) (hB := hN D.memB) (hA := hN D.memA) (he := hN D.meme) (hc := hc)
      (hg := hg) fun i h2 h8 ↦ ?_
    · have h (i) : consts D i ∈ N := hN (consts_mem D i)
      unfold Iterand.assign
      split
      exacts [hσ, hτ, hc, hg, h _]
    · rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | i <;> first | omega | rfl

variable (M : CTM.{u}) (D : Ground M.carrier) {b : ZFSet.{u}} (hb : b ∈ M.carrier)

/-- The forcing used at stage `β`. -/
abbrev stagePoset (P : ForcingPoset M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hb : b ∈ M.carrier) {β : ZFSet.{u}} (hβ : β ∈ M.carrier) (mode : GapDemand := .rapid) :
    ForcingPoset (M.extend P hG).carrier :=
  mixPoset (M.extend P hG).carrier (subset_genericExtension P hG.one_mem aleph1In_mem)
    (subset_genericExtension P hG.one_mem D.memB) (subset_genericExtension P hG.one_mem D.memA)
    (subset_genericExtension P hG.one_mem D.meme)
    (subset_genericExtension P hG.one_mem (entry_mem hb hβ))
    (genericSet_mem_genericExtension P hG.toIsFilter) mode

/-- The iteration of length `ω₂` with bookkeeping function `b`. -/
abbrev spec (mode : GapDemand := .rapid) : CSIterSpec M (aleph2In M.carrier) :=
  (mixData D mode).spec hb

/-- The names of the conditions are small. -/
theorem mixData_small {P : ForcingPoset M.carrier} (hcc : HasAleph2CC M.carrier P)
    (hs : P.P ⊆ PartitionForcing.Small M.carrier) :
    (mixData D).names P.P P.le ⊆ PartitionForcing.Small M.carrier := by
  have h1 := aleph1In_mem (M := M.carrier)
  have hB := rndBinSeqs_mem (M := M.carrier)
  have hBf : (finSeqs ZFSet.omega.{u}) ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  exact (mixData D).names_small hcc hs (fun t ht ↦ small_trans
    (finSeqs_mem_heredCardLtIn aleph2In_mem aleph2_regular omega_mem_aleph2 omega_small)
      (rndBinSeqs_subset_finSeqs ht))
    (hasInjectionIn_trans hB hBf h1 (hasInjectionIn_of_subset hB rndBinSeqs_subset_finSeqs)
      (hasInjectionIn_trans hBf omega_mem h1 isCountableIn_finSeqs_omega
        (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1))))

/-- The ordinal `ω₁` of `M` can be used as set of indices in larger models. -/
theorem isIndex_of_subset {M : CTM.{u}} {N : Set ZFSet.{u}} (hN : M.carrier ⊆ N) :
    IsIndex N (aleph1In M.carrier) := by
  refine ⟨isOrdinal_aleph1In, fun i hi ↦ ?_⟩
  obtain ⟨f, hf, h⟩ := isCountableIn_of_mem_aleph1In hi
  exact ⟨f, hN hf, h⟩

/-- The first uncountable ordinal of the ground model is an index set in every extension. -/
theorem isIndex_extend {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    IsIndex (M.extend P hG).carrier (aleph1In M.carrier) :=
  isIndex_of_subset (subset_genericExtension P hG.one_mem)

end TopologyByExample.Forcing.BoundedQSet
