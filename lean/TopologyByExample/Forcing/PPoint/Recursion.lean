/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.PureBridges
public import TopologyByExample.Forcing.Internal.PairSelector

/-!
# Internal transfinite recursion with a definable choice of witnesses

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A B b : ZFSet.{u}}

/-- At stage α in an ordinal A, choose a value in B satisfying a definable
relation to α and the earlier graph, whenever such a value exists. -/
theorem exists_recursion_of_definable
    (hA : A ∈ M) (ho : ZFSet.IsOrdinal A) (hB : B ∈ M) (hb : b ∈ B)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable3 M R) :
    ∃ T ∈ M, ZFSet.IsFunc A B T ∧ ∀ α ∈ A, (∃ y ∈ B, R α (restrict T α) y) →
      R α (restrict T α) (apply T α) := by
  classical
  have ht := TransitiveModel.trans (M := M)
  let C := TransitiveModel.powersetIn M (ZFSet.prod A B)
  have hAB := TransitiveModel.prod_mem hA hB
  have hC : C ∈ M := TransitiveModel.powersetIn_mem hAB
  obtain ⟨D, hd, hDR, hu, hex⟩ := exists_definable_pair_selector hA hC hB hR
  let step (x r : ZFSet.{u}) :=
    if h : ∃ y ∈ B, D x r y then Classical.choose h else b
  have hs (x r) : step x r ∈ B := by
    unfold step
    split
    · exact (Classical.choose_spec ‹∃ y ∈ B, D x r y›).1
    exact hb
  have hw (x r) (h : ∃ y ∈ B, D x r y) : D x r (step x r) := by
    unfold step
    rw [dite_eq_left h]
    exact (Classical.choose_spec h).2
  have hg : Definable3 M (fun x r y ↦ y = step x r) := by
    have h₁ := (DefinablePred.mem_const hB 2).and hd
    have h₂ := DefinablePred.bex_const ht hB
      (hd.reindex (fun | 0 => 1 | 1 => 2 | _ => 0))
    have h₃ := (DefinablePred.eq TransitiveModel.nonempty 3 0).spec (ht hB hb)
    refine (h₁.or (h₂.not.and h₃)).of_iff fun ρ _ ↦ ?_
    change (ρ 2 ∈ B ∧ D (ρ 0) (ρ 1) (ρ 2) ∨
      (¬ ∃ y ∈ B, D (ρ 0) (ρ 1) y) ∧ ρ 2 = b) ↔ ρ 2 = step (ρ 0) (ρ 1)
    by_cases h : ∃ y ∈ B, D (ρ 0) (ρ 1) y
    · exact ⟨fun h' ↦ h'.elim (fun hh ↦ hu _ _ _ _ hh.2 (hw _ _ h))
        (fun hh ↦ (hh.1 h).elim), fun he ↦ .inl (he.symm ▸ And.intro (hs _ _) (hw _ _ h))⟩
    rw [show step (ρ 0) (ρ 1) = b from dite_eq_right h]
    exact ⟨fun h' ↦ h'.elim (fun hh ↦ (h ⟨_, hh⟩).elim) And.right, fun e ↦ .inr ⟨h, e⟩⟩
  have hstep : ∀ x ∈ M, ∀ r ∈ M, step x r ∈ M := fun x _ r _ ↦ ht hB (hs x r)
  let T := wfRecGraph step A
  have hT : T ∈ M := wfRecGraph_mem hstep hg hA
  have hF : ZFSet.IsFunc A B T := by
    refine ⟨fun z hz ↦ ?_, fun α hα ↦ ?_⟩
    · obtain ⟨x, hx, rfl⟩ := mem_wfRecGraph.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hx, by rw [wfRec_eq]; exact hs _ _⟩
    refine ⟨_, mem_wfRecGraph.mpr ⟨α, hα, rfl⟩, fun y hy ↦ ?_⟩
    obtain ⟨x, _, he⟩ := mem_wfRecGraph.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rfl
  refine ⟨T, hT, hF, fun α hα h ↦ ?_⟩
  have hres : restrict T α = wfRecGraph step α := by
    ext z
    rw [mem_restrict, mem_wfRecGraph, mem_wfRecGraph]
    constructor
    · rintro ⟨⟨x, _, rfl⟩, y, hy, v, he⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨_, hy, rfl⟩
    rintro ⟨x, hx, rfl⟩
    exact ⟨⟨x, ho.isTransitive _ hα hx, rfl⟩, x, hx, _, rfl⟩
  have hr : restrict T α ∈ C := (TransitiveModel.mem_powersetIn hAB).mpr
    ⟨restrict_mem hT (ht hA hα), fun _ hz ↦ hF.1 (mem_restrict.mp hz).1⟩
  have he : apply T α = wfRec step α :=
    apply_eq_of_mem (isFunction_of_isFunc hF) (mem_wfRecGraph.mpr ⟨α, hα, rfl⟩)
  rw [he, wfRec_eq, ← hres]
  exact hDR _ _ _ (hw _ _ (hex _ hα _ hr h))

end TopologyByExample.Forcing
