/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.SmallSets
public import TopologyByExample.Forcing.CohenSymmetry.Closure
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Countable Δ-systems inside a model of CH

Every sequence of countable subsets of ω₂ of length ω₂ has a Δ-system
of the same size. A closure point argument gives the root before the
members of the family are chosen.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {f : ZFSet.{u}}

/-- A proposed root occurs arbitrarily far out, with no other coordinates
below a prescribed bound. -/
def Petal (C f R β i : ZFSet.{u}) : Prop :=
  ∀ S ∈ C, ZFSet.pair i S ∈ f → R ⊆ S ∧ ∀ x ∈ S, x ∈ β → x ∈ R

private theorem petal_def {C : ZFSet.{u}} (hc : C ∈ M) (hf : f ∈ M) :
    Definable3 M (Petal C f) := by
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  exact DefinablePred.ball_const ht hc
    ((Delta0Pred.pair_mem_const ht hn hf 3 0).toDefinable.imp
      ((Delta0Pred.subset ht hn 1 0).toDefinable.and
        (DefinablePred.ball ht 0
          ((DefinablePred.mem hn 0 3).imp (DefinablePred.mem hn 0 2)))))

/-- Find the root by applying the closure point lemma to putative barriers. -/
theorem exists_root (hCH : CHIn M) (hf : f ∈ M)
    (h : ZFSet.IsFunc (aleph2In M) (cntSubsetsIn M (aleph2In M)) f) :
    ∃ R ∈ cntSubsetsIn M (aleph2In M), ∀ β ∈ aleph2In M, ∃ i ∈ aleph2In M,
      β ∈ i ∧ Petal (cntSubsetsIn M (aleph2In M)) f R β i := by
  let κ := aleph2In M
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have hk : κ ∈ M := aleph2In_mem
  have hc := cntSubsetsIn_mem hk
  by_contra hx
  push Not at hx
  let barrier (R β : ZFSet.{u}) := ∀ i ∈ κ, β ∈ i → ¬ Petal (cntSubsetsIn M κ) f R β i
  have hd : Definable2 M barrier :=
    DefinablePred.ball_const ht hk ((DefinablePred.mem hn 2 0).imp
      ((petal_def hc hf).reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).not)
  obtain ⟨b, hbm, hbf, hb⟩ := Singular.select_rel hc hk hd hx
  obtain ⟨δ, hδ, hd⟩ := closed_cut hCH hbm hbf
  have hS := apply_mem_codomain h hδ
  obtain ⟨hsm, hsub, hcnt⟩ := (mem_cntSubsetsIn hk).mp hS
  have hRM := inter_mem hsm (ht hk hδ)
  have hR : apply f δ ∩ δ ∈ cntSubsetsIn M κ :=
    (mem_cntSubsetsIn hk).mpr ⟨hRM, fun _ hx ↦ hsub (ZFSet.mem_inter.mp hx).1,
      isCountableIn_of_subset hRM hsm (fun _ hx ↦ (ZFSet.mem_inter.mp hx).1) hcnt⟩
  have hbδ := hd _ hR (fun _ hx ↦ (ZFSet.mem_inter.mp hx).2)
  refine hb _ _ (pair_apply_mem_of_isFunc hbf hR) δ hδ hbδ (fun S _ hpair ↦ ?_)
  rw [← apply_eq_of_mem (isFunction_of_isFunc h) hpair]
  exact ⟨fun _ hx ↦ (ZFSet.mem_inter.mp hx).1, fun _ hx hxb ↦
    ZFSet.mem_inter.mpr ⟨hx, (isOrdinal_aleph2In.mem hδ).isTransitive _ hbδ hxb⟩⟩

private theorem support_bounds (hf : f ∈ M)
    (h : ZFSet.IsFunc (aleph2In M) (cntSubsetsIn M (aleph2In M)) f) :
    ∃ b ∈ M, ZFSet.IsFunc (aleph2In M) (aleph2In M) b ∧
      ∀ i ∈ aleph2In M, apply f i ⊆ apply b i := by
  have hk : aleph2In M ∈ M := aleph2In_mem
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have hd : Definable2 M (fun i β ↦ ∀ s ∈ cntSubsetsIn M (aleph2In M),
      ZFSet.pair i s ∈ f → s ⊆ β) :=
    DefinablePred.ball_const ht (cntSubsetsIn_mem hk)
      ((Delta0Pred.pair_mem_const ht hn hf 1 0).toDefinable.imp
        (Delta0Pred.subset ht hn 0 2).toDefinable)
  obtain ⟨b, hbm, hbf, hb⟩ := Singular.select_rel hk hk hd (by
    intro i hi
    obtain ⟨hsm, hs, hsc⟩ := (mem_cntSubsetsIn hk).mp (apply_mem_codomain h hi)
    obtain ⟨β, hβ, hb⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 hsm hs
      (smallIn_of_isCountableIn hsm hsc)
    exact ⟨β, hβ, fun _ _ hp ↦ apply_eq_of_mem (isFunction_of_isFunc h) hp ▸ hb⟩)
  exact ⟨b, hbm, hbf, fun i hi ↦
    hb _ _ (pair_apply_mem_of_isFunc hbf hi) _ (apply_mem_codomain h hi)
      (pair_apply_mem_of_isFunc h hi)⟩

/-- A countable family of coordinates at each of ω₂ positions has a Δ-system
of size ω₂ in the model, assuming CH there. Repeated supports are allowed. -/
theorem countable_delta_system (hCH : CHIn M) (hf : f ∈ M)
    (h : ZFSet.IsFunc (aleph2In M) (cntSubsetsIn M (aleph2In M)) f) :
    ∃ R ∈ cntSubsetsIn M (aleph2In M), ∃ J ∈ M, J ⊆ aleph2In M ∧ ¬SmallIn M J ∧
      (∀ i ∈ J, R ⊆ apply f i) ∧ ∀ i ∈ J, ∀ j ∈ J, i ≠ j → apply f i ∩ apply f j = R := by
  let κ := aleph2In M
  have hk : κ ∈ M := aleph2In_mem
  have ho : ZFSet.IsOrdinal κ := isOrdinal_aleph2In
  have hc := cntSubsetsIn_mem hk
  obtain ⟨R, hR, hrep⟩ := exists_root hCH hf h
  obtain ⟨b, hbm, hbf, hb⟩ := support_bounds hf h
  have d : Definable2 M (Petal (cntSubsetsIn M κ) f R) :=
    (petal_def hc hf).spec (trans hc hR)
  obtain ⟨g, hgm, hgf, hg⟩ := separated_sequence hk ho (fun _ hz ↦ hz) hbm hbf d hrep
  have hr : ran g ⊆ κ := fun _ hi ↦ by
    obtain ⟨i, hiκ, rfl⟩ := (range_iff hgf).mp hi
    exact apply_mem_codomain hgf hiκ
  have hroot (i : ZFSet.{u}) (hi : i ∈ ran g) : R ⊆ apply f i := by
    have hik := hr hi
    obtain ⟨ξ, hξ, rfl⟩ := (range_iff hgf).mp hi
    obtain ⟨_, _, _, _, hp, _⟩ := hg ξ hξ
    exact (hp _ (apply_mem_codomain h hik) (pair_apply_mem_of_isFunc h hik)).1
  have hsep (ξ η : ZFSet.{u}) (hη : η ∈ κ) (hlt : ξ ∈ η) :
      apply f (apply g ξ) ∩ apply f (apply g η) = R := by
    have hξ := ho.isTransitive η hη hlt
    have hi := apply_mem_codomain hgf hξ
    have hj := apply_mem_codomain hgf hη
    obtain ⟨β, hβ, _, _, hp, hs⟩ := hg η hη
    have hpet := hp _ (apply_mem_codomain h hj) (pair_apply_mem_of_isFunc h hj)
    ext x
    rw [ZFSet.mem_inter]
    exact ⟨fun hx ↦ hpet.2 x hx.2 ((ho.mem hβ).isTransitive _ (hs _ hlt).2 (hb _ hi hx.1)),
      fun hx ↦ ⟨hroot _ (mem_ran.mpr ⟨ξ, pair_apply_mem_of_isFunc hgf hξ⟩) hx, hpet.1 hx⟩⟩
  refine ⟨R, hR, ran g, ran_mem hgm, hr, ?_, hroot, ?_⟩
  · intro hsmall
    obtain ⟨ξ, hξ, hlt⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 (ran_mem hgm) hr hsmall
    obtain ⟨β, _, hξβ, hβi, _⟩ := hg ξ hξ
    exact ZFSet.mem_irrefl ξ ((ho.mem hξ).isTransitive _
      (hlt (mem_ran.mpr ⟨ξ, pair_apply_mem_of_isFunc hgf hξ⟩))
      ((ho.mem (apply_mem_codomain hgf hξ)).isTransitive _ hβi hξβ))
  intro i hi j hj hne
  obtain ⟨ξ, hξ, rfl⟩ := (range_iff hgf).mp hi
  obtain ⟨η, hη, rfl⟩ := (range_iff hgf).mp hj
  rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem hξ) (ho.mem hη) with h | rfl | h
  · exact hsep ξ η hη h
  · exact (hne rfl).elim
  ext x
  rw [← hsep η ξ hξ h, ZFSet.mem_inter, ZFSet.mem_inter, and_comm]

end TopologyByExample.Forcing.CohenSymmetry
