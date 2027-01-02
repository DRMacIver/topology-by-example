/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.BinaryRows
import TopologyByExample.Forcing.Model.Ordinals

/-!
# Lifting a guessed accumulation point through the construction

A point of the row closure which is reached by positive patterns at one stage
continues to be reached on every finite support. The successor argument uses
the protected split. At limits the finite support was already available earlier.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube.Binary

open TransitiveModel
open Internal

variable {M : Set ZFSet.{u}} [TransitiveModel M] {Γ D r α δ x : ZFSet.{u}}

/-- A point of the closure chooses an available bit at every split. -/
theorem Run.compatible (h : Run M Γ D r) (d : Rows M r) (hx : x ∈ d.compactum.val)
    (hα : α ∈ aleph1In M) : Compatible M α (restrict r α) x (apply r α) := by
  intro E hE
  have hE' := finSubsets_mono (trans aleph1In_mem hα) aleph1In_mem
    (isOrdinal_aleph1In.subset_of_mem hα) hE
  obtain ⟨n, hn, hnr⟩ := d.hits hx (insert_mem_finSubsetsIn aleph1In_mem hα hE')
  refine ⟨n, hn, fun i hi ↦ ?_, hnr α (ZFSet.mem_insert _ _)⟩
  rw [h.restrict_eq hα i (subset_of_mem_finSubsetsIn (trans aleph1In_mem hα) hE hi)]
  exact hnr i (ZFSet.mem_insert_of_mem _ hi)

/-- Extend the witnesses through one new column. -/
theorem Run.reaches_succ (h : Run M Γ D r) (d : Rows M r) (hx : x ∈ d.compactum.val)
    (hα : α ∈ aleph1In M) (hn : α ∉ ZFSet.omega) (hδ : δ ∈ insert α α)
    (hr : Reaches M Γ δ α r x) : Reaches M Γ δ (insert α α) r x := by
  have hαM := trans aleph1In_mem hα
  have hδM := trans (insert_mem hαM hαM) hδ
  have hδα := subset_of_stage (isOrdinal_aleph1In.mem hα) hδ
  have hres := h.restrict_eq hα
  have hr' := hr.congr (t := restrict r α) hδM hαM hδα fun i hi ↦ (hres i hi).symm
  have hp := ((h.step α hα).resolve_left fun h ↦ hn h.1).2.1
  intro E hE
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff (insert_mem hαM hαM)).mp hE
  have he : E ∩ α ∈ finSubsetsIn M α := mem_finSubsetsIn_of_finite hαM
    (hf.subset fun _ h ↦ (ZFSet.mem_inter.mp h).1) fun _ h ↦ (ZFSet.mem_inter.mp h).2
  obtain ⟨F, hF, G, hG, hm, hp⟩ := hp δ hδ x (d.compactum.subset hx) hr'
    (h.compatible d hx hα) _ he
  refine ⟨F, hF, G, hG, hm, fun n hn hrow i hi ↦ ?_⟩
  obtain ⟨hold, hnew⟩ := hp n hn (hrow.congr fun i hi ↦
    (hres i (hδα (subset_of_mem_finSubsetsIn hδM hF hi))).symm)
  rcases ZFSet.mem_insert_iff.mp (hs hi) with rfl | hi'
  · exact hnew
  · rw [← hres i hi']
    exact hold i (ZFSet.mem_inter.mpr ⟨hi, hi'⟩)

/-- Positive patterns accumulating at the projection suffice for the whole point. -/
theorem Run.reaches (h : Run M Γ D r) (d : Rows M r) (hx : x ∈ d.compactum.val)
    (hδ : δ ∈ aleph1In M) (hw : ZFSet.omega ⊆ δ) (hr : Reaches M Γ δ δ r x) :
    Reaches M Γ δ (aleph1In M) r x := by
  have ho := isOrdinal_aleph1In (M := M)
  have hδM := trans aleph1In_mem hδ
  suffices ∀ α ∈ M, α.IsOrdinal → α ⊆ aleph1In M → Reaches M Γ δ α r x from
    this _ aleph1In_mem ho subset_rfl
  intro α hα hk hs
  induction α using ZFSet.inductionOn with
  | _ α ih =>
    rcases hk.mem_trichotomous (ho.mem hδ) with hlt | rfl | hlt
    · exact hr.mono hα hδM ((ho.mem hδ).subset_of_mem hlt)
    · exact hr
    · have hprev (β) (hb : β ∈ α) := ih β hb (trans hα hb) (hk.mem hb)
        (ho.subset_of_mem (hs hb))
      by_cases hlim : ∀ β ∈ α, insert β β ∈ α
      · intro E hE
        obtain ⟨-, he, hf⟩ := (mem_finSubsetsIn hα).mp hE
        obtain ⟨β, hb, he'⟩ := exists_bound_finite_subset_limit hk
          (fun e ↦ ZFSet.notMem_empty δ (e ▸ hlt)) hlim he hf
        exact hprev β hb E (mem_finSubsetsIn_of_finite (trans hα hb) hf.finite he')
      · push Not at hlim
        obtain ⟨β, hb, hn⟩ := hlim
        have he := eq_succ_of_notMem hk hb hn
        have hδβ : δ ∈ insert β β := he.symm ▸ hlt
        have hn' : β ∉ ZFSet.omega := fun h ↦ ZFSet.mem_irrefl β
          (subset_of_stage (hk.mem hb) hδβ (hw h))
        exact he ▸ h.reaches_succ d hx (hs hb) hn' hδβ (hprev β hb)

end TopologyByExample.Forcing.InternalCube.Binary
