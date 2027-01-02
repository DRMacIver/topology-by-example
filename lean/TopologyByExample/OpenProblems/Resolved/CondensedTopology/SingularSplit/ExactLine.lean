/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Exact
import all TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Basic
import all TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Codes
import Mathlib.Topology.Instances.CantorSet

/-!
# Coding and decoding the lower bound on the real line

An injection of Cantor space into the line pulls a splitting family back
to an array of basic-open codes. The same embedding converts any
sequence unsplit by the pullback to an unsplit sequence on the line.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Exact

open Forcing Forcing.TransitiveModel

open Forcing.CantorTree Forcing.UniverseCode Forcing.OpenSplit
open Filter Set Function Topology
open Cardinal hiding univ

variable {B : Set (Set ℝ)} {κ f : ZFSet.{0}}

/-- The standard embedding of binary sequences into the real Cantor set. -/
def embed : (ℕ → Bool) → ℝ := Subtype.val ∘ cantorSetHomeomorphNatToBool.symm

theorem inj : Injective embed :=
  Subtype.val_injective.comp cantorSetHomeomorphNatToBool.symm.injective

/-- Basic cylinders contained in the inverse image of an open set. -/
def code (V : Set ℝ) := ZFSet.sep (fun s ↦ basic s ⊆ (embed ⁻¹' V)ᶜᶜ) rndBinSeqs

theorem code_iff {V : Set ℝ} (ho : IsOpen V) (x : ℕ → Bool) :
    Avoids (code V) (cantor.enc x) ↔ embed x ∉ V :=
  avoids_holes (ho.preimage
    (continuous_subtypeVal.comp cantorSetHomeomorphNatToBool.symm.continuous)).isClosed_compl x

theorem decode (hf : IsInjection ZFSet.omega (cantorRealsIn univ) f) :
    ∃ g : ℕ → ℕ → Bool, Injective g ∧ nat.graph cantor g = f := by
  obtain ⟨g, rfl⟩ := ((nat.maps cantor).mem_iff f).1
    ((mem_funsIn (mem_univ _) (mem_univ _)).2 ⟨mem_univ _, hf.1⟩)
  exact ⟨g, fun a b h ↦ nat.inj (hf.2 _ (nat.mem a) _ (nat.mem b) _ (cantor.mem (g b))
    ((nat.pair_mem_graph cantor).2 h) ((nat.pair_mem_graph cantor).2 rfl)), rfl⟩

theorem lower_line (h : Lower univ κ) (hb : IsOpenSplittingFamily B) : ZFSet.card κ ≤ #B := by
  by_contra! hsmall
  let A := ZFSet.range (fun V : B ↦ code V.val)
  have hA : A ⊆ powersetIn univ rndBinSeqs := by
    intro K hK
    obtain ⟨V, rfl⟩ := ZFSet.mem_range.1 hK
    exact mem_powersetIn_univ.2 ZFSet.sep_subset
  have hlt : ZFSet.card A ≤ #B := by
    simpa only [lift_id] using (ZFSet.lift_card_range_le (f := fun V : B ↦ code V.val))
  obtain ⟨f, _, hf, he⟩ := h A (mem_univ _) hA
    (fun hi ↦ (hlt.trans_lt hsmall).not_ge (hasInjectionIn_univ_iff.1 hi))
  obtain ⟨g, hg, rfl⟩ := decode hf
  obtain ⟨V, hV, h₁, h₂⟩ := hb.2 _ (infinite_range_of_injective (inj.comp hg))
  rcases he (code V) (ZFSet.mem_range.2 ⟨⟨V, hV⟩, rfl⟩) with ⟨m, hm, ha⟩ | ⟨m, hm, ha⟩
  · obtain ⟨j, rfl⟩ := mem_omega_iff.1 hm
    apply freq_of_range h₁
    filter_upwards [eventually_gt_atTop j] with k hk
    have h' := ha _ (nat.mem k) (zfNat_mem_iff.2 hk)
    rw [nat.apply_graph, code_iff (hb.1 _ hV)] at h'
    exact h'
  obtain ⟨j, rfl⟩ := mem_omega_iff.1 hm
  apply freq_of_range (V := Vᶜ) h₂
  filter_upwards [eventually_gt_atTop j] with k hk
  have h' := ha _ (nat.mem k) (zfNat_mem_iff.2 hk)
  rw [nat.apply_graph, code_iff (hb.1 _ hV)] at h'
  exact h'

theorem read (h : Statement (univ : Set ZFSet.{0})) : OpenSplittingCountableCofinality := by
  obtain ⟨κ, _, f, _, U, _, hc, hs, hq⟩ := h
  obtain ⟨ι, ⟨c⟩⟩ := UniverseCode.exists_type κ
  obtain ⟨hi, hcf⟩ := hc.read
  obtain ⟨B, hb, hcard⟩ := lineFamily (hs.read c) (c.card_eq ▸ hi)
  have hn : {μ | ∃ C : Set (Set ℝ), IsOpenSplittingFamily C ∧ #C = μ}.Nonempty :=
    ⟨_, B, hb, rfl⟩
  have he : openSplittingNumber = ZFSet.card κ := by
    refine le_antisymm (le_trans (b := #B) (csInf_le' ⟨B, hb, rfl⟩) ?_) ?_
    · exact hcard.trans_eq c.card_eq.symm
    obtain ⟨C, hC, h⟩ := csInf_mem hn
    exact (lower_line hq hC).trans_eq h
  unfold OpenSplittingCountableCofinality
  rwa [he]

theorem row_iff {V : Set ℝ} (ho : IsOpen V) (x : ℕ → Bool) :
    Covered (ZFSet.prod ZFSet.omega (code V)) ∅ (cantor.enc x) ↔ embed x ∈ V := by
  rw [← not_iff_not, ← code_iff ho]
  constructor
  · intro h s hs hh
    exact h ⟨s, ZFSet.sep_subset hs, ZFSet.pair_mem_prod.2 ⟨ZFSet.omega_zero, hs⟩, hh⟩
  rintro h ⟨s, _, hs, hh⟩
  exact h s (ZFSet.pair_mem_prod.1 hs).2 hh

theorem upper_line (hb : IsOpenSplittingFamily B) (hB : ZFSet.card κ = #B) :
    ∃ U, CantorSplitIn univ κ U := by
  obtain ⟨ι, ⟨c⟩⟩ := UniverseCode.exists_type κ
  obtain ⟨e⟩ := Cardinal.eq.1 (c.card_eq.symm.trans hB)
  let u (i : κ) := ZFSet.prod ZFSet.omega (code (e (c.decode i)).val)
  refine ⟨funGraph κ u, fun f _ hf _ _ _ ↦ ?_⟩
  obtain ⟨g, hg, rfl⟩ := decode hf
  obtain ⟨V, hV, h₁, h₂⟩ := hb.2 _ (infinite_range_of_injective (inj.comp hg))
  let i := e.symm ⟨V, hV⟩
  have he : u ⟨_, c.mem i⟩ = ZFSet.prod ZFSet.omega (code V) := by
    unfold u
    rw [show c.decode ⟨_, c.mem i⟩ = i from c.inj (c.enc_decode _), e.apply_symm_apply]
  refine ⟨_, c.mem i, ∅, ZFSet.omega_zero, ?_, ?_⟩
  · intro m hm
    obtain ⟨k, rfl⟩ := mem_omega_iff.1 hm
    obtain ⟨j, hj, h⟩ := frequently_atTop.1 (freq_of_range h₁) (k + 1)
    refine ⟨_, nat.mem j, zfNat_mem_iff.2 hj, ?_⟩
    rw [apply_funGraph u (c.mem i), he, nat.apply_graph, row_iff (hb.1 _ hV)]
    exact h
  intro m hm
  obtain ⟨k, rfl⟩ := mem_omega_iff.1 hm
  obtain ⟨j, hj, h⟩ := frequently_atTop.1 (freq_of_range (V := Vᶜ) h₂) (k + 1)
  refine ⟨_, nat.mem j, zfNat_mem_iff.2 hj, ?_⟩
  rw [apply_funGraph u (c.mem i), he, nat.apply_graph, row_iff (hb.1 _ hV)]
  exact h

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Exact
