/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IsolatedTwinBasic
public import TopologyByExample.Spaces.TwinPatchSelection

/-!
# Selections landing on the retained sheet

It is important to control the label of the limit since the
retained subspace need not be closed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedTwins

open Set Topology Filter TwinPatches

/-- Selections landing on the lower sheet. -/
def LowerSelection (M : System) (L : Set M.Space) : Prop :=
  ∀ F : ℕ → Set M.Space, (∀ n, F n ⊆ L) → ¬(⋂ n, closure (M.code '' F n)).Countable →
    ∃ (u : ℕ → M.Space) (a : Code), (∀ n, u n ∈ F n) ∧
      Tendsto u atTop (𝓝 (M.point (a, false))) ∧ ∀ n, M.code (u n) ≠ a

namespace Data

variable (D : Data)

/-- Common projected limits give convergent selections in the subspace itself. -/
def Selective : Prop :=
  ∀ F : ℕ → Set D.Space, ¬(⋂ n, closure (D.code '' F n)).Countable →
    ∃ u : ℕ → D.Space, (∀ n, u n ∈ F n) ∧ ∃ z,
      Tendsto u atTop (𝓝 z) ∧ ∀ n, D.code (u n) ≠ D.code z

theorem selective (h : LowerSelection D.system D.region) : D.Selective := by
  intro F hu
  let A (n : ℕ) := (Subtype.val : D.Space → D.system.Space) '' F n
  have he (n : ℕ) : D.system.code '' A n = D.code '' F n := image_image _ _ _
  obtain ⟨u, a, hm, ht, hn⟩ := h A
    (fun _ _ hx ↦ by obtain ⟨x, _, rfl⟩ := hx; exact x.property) (by simpa only [he] using hu)
  choose v hv hv' using (fun n ↦ show ∃ x ∈ F n, x.val = u n from hm n)
  refine ⟨v, hv, D.lower a, ?_, fun n e ↦ hn n ?_⟩
  · rw [IsEmbedding.subtypeVal.isInducing.tendsto_nhds_iff,
      show Subtype.val ∘ v = u from funext hv']
    exact ht
  rw [← hv' n]
  exact e

theorem extent (h : D.Selective) :
    ∀ A : Set D.Space, ¬A.Countable → ∃ x, AccPt x (𝓟 A) := by
  intro A ha
  have hu : ¬(closure (D.code '' A)).Countable :=
    fun hc ↦ ha ((D.countable_preimage hc).mono fun x hx ↦
      show D.code x ∈ closure (D.code '' A) from subset_closure (mem_image_of_mem D.code hx))
  obtain ⟨u, hm, z, ht, hn⟩ := h (fun _ ↦ A) (by simpa only [iInter_const] using hu)
  refine ⟨z, accPt_iff_nhds.mpr fun U hU ↦ ?_⟩
  obtain ⟨n, hh⟩ := (ht.eventually hU).exists
  exact ⟨_, ⟨hh, hm n⟩, fun e ↦ hn n (congrArg D.code e)⟩

end Data

end TopologyByExample.IsolatedTwins
