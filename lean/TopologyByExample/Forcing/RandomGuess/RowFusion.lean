/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.CodeProper
public import TopologyByExample.Forcing.RandomGuess.RowStep
import TopologyByExample.Forcing.CoherentTree.Branches
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep

/-!
# Row preservation for the forcing which codes a set

Continuous reading along a single walk suffices even if a row has infinitely many members.
Apply the generic condition theorem to each set name in the elementary submodel.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable IsGround
open RowHitting

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {ι r θ N Y E D H : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ} {Q : ForcingPoset W}
  {S : Set Str} {z z' : ℕ → ℕ → Bool} {f e e' : ℕ → Prop} {b : Set ℕ}

open LaverHitting (choices)

/-- A master for the coding forcing which retains a set hitting every transversal in the
submodel. -/
theorem exists_generic_row (h : IsGround V ι r U) (hc : Catching V W U)
    (hm : ArithModel W θ N) (hr : r ∈ N) (h1 : aleph1In V ∈ N) (hPV : powersetIn V ZFSet.omega ∈ N)
    (hY : Y ∈ W) (hP : IsCodes V W (points V U) (indices V Y) Q.P)
    (hle : ∀ p q, Q.Le p q ↔ p ∈ Q.P ∧ q ∈ Q.P ∧ p ⊆ q) (hPN : Q.P ∈ N) (hLN : Q.le ∈ N)
    (hE : E ∈ N) (hH : H ∈ W) (hit : ∀ A ∈ N, MeetsSet E A → ∃ i ∈ A, i ∈ H)
    {p : ZFSet.{u}} (hp : p ∈ Q.P) (hpN : p ∈ N) :
    ∃ S, Q.Le S p ∧ IsNGenericIn W Q N S ∧
      ∀ D ∈ N, SetTable Q E D → IsPredenseBelow Q (choices Q D H) S := by
  let A (D F : ZFSet.{u}) := SetTable Q E D →
    ∃ a ∈ Q.P, F ⊆ a ∧ ∃ i ∈ H, ZFSet.pair a i ∈ D
  have hA : Definable2 W A := by
    have hPW := Q.P_mem
    have hLW := Q.le_mem
    have hEW := hm.model.trans hE
    unfold A SetTable ForcingPoset.Le
    zfdef
  obtain ⟨q, hq, hg, hr⟩ := exists_generic_meeting h hc hm hr h1 hPV hY hP hle hPN hLN hA (by
    intro S z z' f e e' b hL k s hs D hD K hK hd
    by_cases ht : SetTable Q E D
    · obtain ⟨c, a, u, hcu, hh, hh'⟩ :=
        step_hit h hc hm hY hP hle hPN hPV hL hs (tabled_readsRow hm hPN hE hD) ht hit hK hd
      exact ⟨c, a, u, hcu, hh, fun _ ↦ hh'⟩
    · obtain ⟨c, a, u, hcu, hh⟩ := hs.exists_stepTo hm hP hPN hPV hL hK hd
      exact ⟨c, a, u, hcu, hh, fun h ↦ (ht h).elim⟩) hp hpN
  refine ⟨q, hq, hg, fun D hD ht y hy ↦ ?_⟩
  obtain ⟨F, -, hF, x, hx, hxy, hxF⟩ := hr D hD y hy
  obtain ⟨a, ha, hFa, hi⟩ := hF ht
  exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, hi⟩, x, hx, hxy,
    (hle _ _).mpr ⟨hx, ha, fun _ hz ↦ hFa (((hle _ _).mp hxF).2.2 hz)⟩⟩


/-- **The forcing which codes a set is row preserving.** -/
theorem rowPreserving_codePoset {M : CTM.{u}} (h : IsGround V ι r U) (hVM : V ⊆ M.carrier)
    (hY : Y ∈ M.carrier) : RowPreserving M.carrier (codePoset h hVM hY) := by
  by_cases hcount : IsCountableIn M.carrier (codePoset h hVM hY).P
  · exact rowPreserving_of_countable hcount
  by_cases hc : Catching V M.carrier U
  swap
  · refine (hcount (isCountableIn_of_finite (codePoset h hVM hY).P_mem ?_)).elim
    exact (Set.finite_singleton _).subset fun p hp ↦ (mem_codePoset_of_not h hVM hY hc).mp hp
  have hinj := CoherentTree.hasInjectionIn_omega_of_not_finite (codePoset h hVM hY).P_mem fun hf ↦
    hcount (isCountableIn_of_finite (codePoset h hVM hY).P_mem hf)
  obtain ⟨c, hcV, hcN⟩ := exists_fusion_param h
  intro E
  refine (ProperIteration.rowPreservingOn_of_param (e := E) (r := ∅) hinj (hVM hcV)
    ?_).rowPreservingFor
  intro θ N hm hcN' hPN hLN hE _ H hH _ hit p hpN hp
  obtain ⟨hm, hr, h1, hPV⟩ := hcN M.carrier θ N hm hcN'
  exact exists_generic_row h hc hm hr h1 hPV hY (isCodes_codePoset h hVM hY hc)
    (fun _ _ ↦ codePoset_le h hVM hY) hPN hLN hE hH hit hp hpN

end TopologyByExample.Forcing.RandomGuess
