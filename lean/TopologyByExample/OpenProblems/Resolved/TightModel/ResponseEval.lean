/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Response

/-!
# Properties of the selected order

Extract a valid datum for the countable support iteration, bound
its ambient pool, and read the choice rule in any interpretation
of the order names.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageChoice

variable {ξ η z u v d e y : ZFSet.{u}} {φ : ZFFormula}

namespace Response

variable (h : Response φ M.carrier P.P P.le ξ (record B σ τ))

include h

/-- Read the response record. -/
theorem fields :
    B ∈ M.carrier ∧ σ ∈ M.carrier ∧ τ ∈ M.carrier ∧ IsName P.P σ ∧ IsName P.P τ ∧
      Preferred M.carrier P.P P.le σ B ∧
      UniformForces M.carrier P.P P.le (decision.{u} φ) ∅
        (arguments (aleph2In M.carrier) ξ σ τ) := by
  obtain ⟨_, hb, _, hs, _, ht, he, hh⟩ := h
  simp only [record, ZFSet.pair_inj] at he
  rcases he with ⟨rfl, rfl, rfl⟩
  exact ⟨hb, hs, ht, hh⟩

variable (ho : P.one = ∅) (hx : ξ ∈ M.carrier) (hn : IsName P.P ξ)

include ho hx hn

/-- The forced statement in an arbitrary generic extension. -/
theorem evaluates (hg : IsGeneric P G) :
    Chosen φ (M.extend _ hg).carrier (aleph2In M.carrier) (val G ξ) (val G σ) (val G τ) := by
  obtain ⟨_, hs, ht, hsn, htn, _, hf⟩ := h.fields
  let ν := arguments (aleph2In M.carrier) ξ σ τ
  have hm (i : ℕ) : ν i ∈ M.carrier := by
    rcases i with _ | _ | _ | _
    exacts [ht, hs, hx, check_mem (empty_mem _) aleph2In_mem]
  have hi (i : ℕ) : IsName P.P (ν i) := by
    rcases i with _ | _ | _ | _
    exacts [htn, hsn, hn, isName_check (ho ▸ P.one_mem_P) _]
  have hp := (uniformForces_iff_forces P _ (empty_mem _) hm).mp hf
  rw [← ho] at hp
  have hr := (forces_iff_forall_generic M P _ P.one_mem_P hm hi).mp hp G hg hg.one_mem
  have hv (i : ℕ) : (val G ∘ ν) i ∈ (M.extend _ hg).carrier := ⟨ν i, hm i, hi i, rfl⟩
  have hh := ((chosen φ).choose_spec (M.extend _ hg).carrier _ hv).mp hr
  change Chosen φ _ (val G (check ∅ (aleph2In M.carrier))) (val G ξ) (val G σ) (val G τ) at hh
  rwa [val_check (show ∅ ∈ G from ho ▸ hg.one_mem)] at hh

/-- All fields of the iteration specification are supplied. -/
theorem forced :
    ∃ Q : ForcedPosetData M P, Q.B = B ∧ Q.qP = σ ∧ Q.qLe = τ ∧ Q.qOne = ∅ := by
  obtain ⟨hb, hs, ht, hsn, htn, he, _⟩ := h.fields
  obtain ⟨h₀, hn', hf⟩ := (envelope_iff hs hb).mp he.1
  refine ⟨⟨_, _, _, _, hb, hs, ht, empty_mem _, hn', hsn, htn, isName_empty _, h₀,
    ?_, hf⟩, rfl, rfl, rfl, rfl⟩
  intro G hg
  have hσ : val G σ ∈ (M.extend P hg).carrier := ⟨σ, hs, hsn, rfl⟩
  have hτ : val G τ ∈ (M.extend P hg).carrier := ⟨τ, ht, htn, rfl⟩
  exact ⟨asPoset hσ hτ (h.evaluates ho hx hn hg).1, rfl, rfl, (val_empty G).symm⟩

/-- A small prefix with the chain condition gets a small pool. -/
theorem size (hc : GCHIn M.carrier) (hcc : HasAleph2CC M.carrier P)
    (hp : HasInjectionIn M.carrier P.P (aleph2In M.carrier)) :
    HasInjectionIn M.carrier B (aleph2In M.carrier) := by
  obtain ⟨_, hs, _, hsn, _, he, _⟩ := h.fields
  exact preferred_size hc hcc hp hs hsn (fun _ hg ↦ (h.evaluates ho hx hn hg).2.2.1) he

/-- The iteration may have used any proof that the three names suffice. -/
theorem property (Q : ForcedPosetData M P) (hp : Q.qP = σ) (hl : Q.qLe = τ)
    (hg : IsGeneric P G) :
    Chosen φ (M.extend _ hg).carrier (aleph2In M.carrier) (val G ξ)
      (Q.eval hg).P (Q.eval hg).le := by
  rw [Q.eval_P, Q.eval_le, hp, hl]
  exact h.evaluates ho hx hn hg

end Response

end TopologyByExample.Forcing.TightIteration
