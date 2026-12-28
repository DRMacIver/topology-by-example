/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Total.Labels
import TopologyByExample.Forcing.Definability.Choice

/-!
# A uniform choice of total replacements in the ground

Select a replacement for each pool name using the ground model's choice
operation. A name already total must be fixed literally.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcedPosetData

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (D : ForcedPosetData M P)
  {σ : ZFSet.{u}}

/-- A replacement agrees wherever the old label was valid and fixes total labels. -/
def Replaces (σ τ : ZFSet.{u}) : Prop :=
  (σ ∈ D.totalLabels.X → τ = σ) ∧
    ∀ p ∈ P.P, ForcesMem P p σ D.qP → ForcesEq P p τ σ

theorem definable_replaces : Definable2 M.carrier D.Replaces := by
  have h₁ := (DefinablePred.mem_const D.totalLabels.mem 0).imp (DefinablePred.eq nonempty 1 0)
  have h₂ := ((definable3_forcesMem P).reindex
    (fun | 0 => 1 | 1 => 2 | _ => 0)).spec D.Q_P_mem
  have h₃ := (definable3_forcesEq P).reindex (fun | 0 => 0 | 1 => 2 | _ => 1)
  exact h₁.and (DefinablePred.ball_const trans P.P_mem (h₂.imp h₃))

theorem exists_replacement (hσ : σ ∈ D.B) :
    ∃ τ ∈ D.totalLabels.X, D.Replaces σ τ := by
  by_cases h : σ ∈ D.totalLabels.X
  · have hm := trans D.B_mem hσ
    have hn := D.B_names _ hσ
    exact ⟨σ, h, fun _ ↦ rfl, fun _ hp _ ↦
      (forcesEq_iff_forall_generic M P hp hm hm hn hn).mpr fun _ _ _ ↦ rfl⟩
  obtain ⟨τ, ht, he⟩ := D.exists_total hσ
  exact ⟨τ, ht, fun hs ↦ (h hs).elim, fun _ _ ↦ he _⟩

theorem exists_totalizer :
    ∃ f ∈ M.carrier, ZFSet.IsFunc D.B D.totalLabels.X f ∧
      ∀ σ ∈ D.B, D.Replaces σ (apply f σ) :=
  exists_selector_of_definable D.B_mem D.totalLabels.mem D.definable_replaces
    (fun _ ↦ D.exists_replacement)

/-- A ground graph selecting a total replacement for each name of the pool. -/
def totalizer : ZFSet.{u} := D.exists_totalizer.choose

theorem totalizer_mem : D.totalizer ∈ M.carrier := D.exists_totalizer.choose_spec.1

theorem totalizer_isFunc : ZFSet.IsFunc D.B D.totalLabels.X D.totalizer :=
  D.exists_totalizer.choose_spec.2.1

theorem totalizer_apply (hσ : σ ∈ D.B) : apply D.totalizer σ ∈ D.totalLabels.X :=
  apply_mem_codomain D.totalizer_isFunc hσ

theorem totalizer_spec (hσ : σ ∈ D.B) : D.Replaces σ (apply D.totalizer σ) :=
  D.exists_totalizer.choose_spec.2.2 σ hσ

theorem totalizer_fix (hσ : σ ∈ D.totalLabels.X) : apply D.totalizer σ = σ :=
  (D.totalizer_spec (D.mem_totalLabels.mp hσ).1).1 hσ

theorem val_totalizer (hσ : σ ∈ D.B) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hv : val G σ ∈ (D.eval hG).P) : val G (apply D.totalizer σ) = val G σ := by
  have ht := (D.mem_totalLabels.mp (D.totalizer_apply hσ)).1
  rw [D.eval_P hG] at hv
  obtain ⟨p, hp, hf⟩ := (truth_mem hG (trans D.B_mem hσ) D.Q_P_mem (D.B_names _ hσ)
    D.Q_P_name).mp hv
  exact (truth_eq hG (trans D.B_mem ht) (trans D.B_mem hσ) (D.B_names _ ht)
    (D.B_names _ hσ)).mpr ⟨p, hp, (D.totalizer_spec hσ).2 p (hG.subset hp) hf⟩

/-- One replacement agrees on every generic where the given name is a condition. -/
theorem exists_total_reading (hσ : σ ∈ D.B) :
    ∃ τ ∈ D.totalLabels.X, ∀ G (hG : IsGeneric P G),
      val G σ ∈ (D.eval hG).P → val G τ = val G σ :=
  ⟨_, D.totalizer_apply hσ, fun _ ↦ D.val_totalizer hσ⟩

end TopologyByExample.Forcing.ForcedPosetData
