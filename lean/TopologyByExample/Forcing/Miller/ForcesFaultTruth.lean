/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer007
public import TopologyByExample.Forcing.Layer015

/-!
# Semantic forcing of bounded relations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerApprox

open TransitiveModel

/-- A bounded relation true in one extension holds in all extensions
through some condition of the given generic. -/
theorem bounded_truth (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {R : (ℕ → ZFSet.{u}) → Prop} (hR : PureDelta0 R) {ρ : ℕ → ZFSet.{u}}
    (hm : ∀ j, ρ j ∈ M.carrier) (hn : ∀ j, IsName P.P (ρ j))
    {G} (hG : IsGeneric P G) :
    R (val G ∘ ρ) ↔ ∃ r ∈ G, ∀ H, IsGeneric P H → r ∈ H → R (val H ∘ ρ) := by
  obtain ⟨φ, -, hφ⟩ := hR.exists_formula
  have ht {H} (hH : IsGeneric P H) :
      R (val H ∘ ρ) ↔ ∃ r ∈ H, Forces P φ r ρ :=
    (hφ _ (M.extend P hH).model.trans (val H ∘ ρ)
      (fun j ↦ ⟨_, hm j, hn j, rfl⟩)).symm.trans (truth_lemma hH φ hm hn)
  refine ⟨fun h ↦ ?_, fun ⟨_, hr, hh⟩ ↦ hh G hG hr⟩
  obtain ⟨r, hr, hf⟩ := (ht hG).mp h
  exact ⟨r, hr, fun _ hH h ↦ (ht hH).mpr ⟨r, h, hf⟩⟩

/-- Substitute a canonical name for the first argument of a definable
relation, leaving the rest of the environment unchanged. -/
theorem insert_check {V : Set ZFSet.{u}} [TransitiveModel V] {one : ZFSet.{u}}
    {R : (ℕ → ZFSet.{u}) → Prop} (hr : DefinablePred V R) (ho : one ∈ V) (i : ℕ) :
    DefinablePred V (fun ρ ↦ R (envCons (check one (ρ i)) ρ)) := by
  have hc := (definable2_check ho).reindex (fun | 0 => i + 1 | _ => 0)
  refine (DefinablePred.ex (hc.and hr)).of_iff fun ρ hρ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, rfl, h⟩ ↦ h, fun h ↦ ⟨_, check_mem ho (hρ i), rfl, h⟩⟩

end TopologyByExample.Forcing.MillerApprox
