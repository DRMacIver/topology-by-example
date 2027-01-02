/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Over
public import TopologyByExample.Forcing.Extension.Closure
public import TopologyByExample.Forcing.Logic.ConnectStatements

/-!
# Forcing model statements

Use the same closed sentence in ordinary and symmetric forcing. A
condition forcing a statement gives the property in a generic extension
through that condition. Over a countable ground the converse also holds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IsNameDomain

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M}
  {H : ZFSet.{u} → Prop} {p q : ZFSet.{u}} {G : Set ZFSet.{u}}
  {Q R : ZFProperty.{u}} {s : Statement Q} {t : Statement R}

/-- The usual definable forcing relation, with a closed statement. -/
def Forces (_D : IsNameDomain P H) (p : ZFSet.{u}) (s : Statement Q) : Prop :=
  ForcesOver P H s.sentence p (fun _ ↦ check P.one ∅)

variable {D : IsNameDomain P H}

theorem Forces.mem (h : D.Forces p s) : p ∈ P.P := ForcesOver.mem_P h

theorem Forces.mono (h : D.Forces p s) (hle : P.Le q p) : D.Forces q s := ForcesOver.mono h hle

/-- The assignment is immaterial for a sentence. -/
theorem forces_iff (D : IsNameDomain P H) (s : Statement Q) (ρ : ℕ → ZFSet.{u}) :
    D.Forces p s ↔ ForcesOver P H s.sentence p ρ :=
  ⟨fun h ↦ ForcesOver.congr h (fun _ hi ↦ (Nat.not_lt_zero _ (s.closed ▸ hi)).elim),
    fun h ↦ h.congr (fun _ hi ↦ (Nat.not_lt_zero _ (s.closed ▸ hi)).elim)⟩

theorem forces_and : D.Forces p (s.and t) ↔ D.Forces p s ∧ D.Forces p t := Iff.rfl

theorem forces_not : D.Forces p s.not ↔
    p ∈ P.P ∧ ∀ q ∈ P.P, P.Le q p → ¬ D.Forces q s := Iff.rfl

/-- The test on conditions is definable, including for the symmetric domain. -/
theorem definable_forces (D : IsNameDomain P H) (s : Statement Q) :
    Definable1 M (fun p ↦ D.Forces p s) :=
  definable1_forcesOver P D.definable s.sentence (ρ := fun _ ↦ check P.one ∅)
    (fun _ ↦ check_mem P.one_mem (empty_mem M))

theorem forcing_set_mem (D : IsNameDomain P H) (s : Statement Q) :
    ZFSet.sep (fun p ↦ D.Forces p s) P.P ∈ M :=
  sep_mem_of_definable (D.definable_forces s) P.P_mem

/-- The truth lemma for a model assertion. -/
theorem truth_statement (D : IsNameDomain P H) (hg : IsGeneric P G) (s : Statement Q) :
    @Q (nameExtension M H G) (D.model hg) ↔ ∃ p ∈ G, D.Forces p s := by
  let := D.model hg
  rw [← s.iff_satisfies (nameExtension M H G)]
  exact (realize_of_isSentence s.closed _).symm.trans (D.truth hg s.sentence
    (ρ := fun _ ↦ check P.one ∅) (fun _ ↦ check_mem P.one_mem (empty_mem M))
    (fun _ ↦ D.ground (empty_mem M)))

theorem Forces.in_extension (h : D.Forces p s) (hg : IsGeneric P G) (hp : p ∈ G) :
    @Q (nameExtension M H G) (D.model hg) :=
  (D.truth_statement hg s).mpr ⟨p, hp, h⟩

theorem Forces.at_top (h : D.Forces P.one s) (hg : IsGeneric P G) :
    @Q (nameExtension M H G) (D.model hg) :=
  h.in_extension hg hg.one_mem

/-- Recover the syntactic forcing relation from arbitrary generics. -/
theorem forces_iff_generic (D : IsNameDomain P H) (hm : M.Countable) (hp : p ∈ P.P)
    (s : Statement Q) : D.Forces p s ↔
      ∀ G, ∀ hg : IsGeneric P G, p ∈ G → @Q (nameExtension M H G) (D.model hg) := by
  refine ⟨fun h _ hg hp ↦ h.in_extension hg hp, fun h ↦ ?_⟩
  apply (D.forces_iff_all hm s.sentence hp (ρ := fun _ ↦ check P.one ∅)
    (fun _ ↦ check_mem P.one_mem (empty_mem M)) (fun _ ↦ D.ground (empty_mem M))).mpr
  intro G hg hp
  let := D.model hg
  exact (realize_of_isSentence s.closed _).mpr ((s.iff_satisfies _).mpr (h G hg hp))

theorem forces_top_iff (D : IsNameDomain P H) (hm : M.Countable) (s : Statement Q) :
    D.Forces P.one s ↔ ∀ G, ∀ hg : IsGeneric P G, @Q (nameExtension M H G) (D.model hg) :=
  ⟨fun h _ hg ↦ h.at_top hg,
    fun h ↦ (D.forces_iff_generic hm P.one_mem_P s).mpr fun G hg _ ↦ h G hg⟩

/-- Possibility is witnessed by a condition, without exhibiting a filter in the ground. -/
theorem possible_iff (D : IsNameDomain P H) (hm : M.Countable) (s : Statement Q) :
    (∃ p, D.Forces p s) ↔ ∃ G, ∃ hg : IsGeneric P G, @Q (nameExtension M H G) (D.model hg) := by
  constructor
  · rintro ⟨p, h⟩
    obtain ⟨G, hg, hp⟩ := exists_generic_of_countable hm P h.mem
    exact ⟨G, hg, h.in_extension hg hp⟩
  rintro ⟨G, hg, h⟩
  obtain ⟨p, _, hh⟩ := (D.truth_statement hg s).mp h
  exact ⟨p, hh⟩

end TopologyByExample.Forcing.IsNameDomain
