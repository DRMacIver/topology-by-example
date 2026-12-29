/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Advance
import TopologyByExample.Forcing.SouslinFree.Catch

/-!
# Keeping an external promise while crossing a chain

Choose a set from a countable relative π-base, then a condition in
the union of the chain which reaches the required height. One pair of
choices works for unboundedly many entries of the given promise.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Chains

open PointProduct.Single (Total union_countable)
open FarRelationRows TransitiveModel TreePoset PPointLimit NoNewReals

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k I θ T O p q r z f x : ZFSet.{u}}

/-- A response to a task adds points only in the prescribed set. -/
def Response (P L k T z p O q : ZFSet.{u}) : Prop :=
  Ready P L T q ∧ Done P L T z q ∧ ZFSet.pair q p ∈ L ∧ Adds k q p O

/-- The definability used both for the counting argument and for the subsequent run. -/
theorem definable_response (hP : p ∈ V) (hL : r ∈ V) (hk : k ∈ V) (hT : T ∈ V)
    {t₁ t₂ t₃ t₄ : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h₁ : DefTerm V t₁) (h₂ : DefTerm V t₂) (h₃ : DefTerm V t₃) (h₄ : DefTerm V t₄) :
    DefinablePred V fun ρ ↦ Response p r k T (t₁ ρ) (t₂ ρ) (t₃ ρ) (t₄ ρ) := by
  have hu := sUnion_mem hT
  unfold Response Ready Done Total Adds In
  zfdef [definable_sup] <;> first
  | assumption
  | exact h₁.shift
  | exact h₂.shift
  | exact h₃.shift
  | exact h₄.shift
  | exact h₁.shift.shift
  | exact h₄.shift.shift
  | exact h₄.shift.shift.shift
  | exact fun _ ↦ sup_mem

variable (S : PointSetting V R k I)

include S

theorem refine_at (hT : IsChain V θ T) (hF : NoFree V R)
    (ha : Advances S T) (hp : Ready S.poset.P S.poset.le T p)
    (hz : z ∈ ZFSet.sUnion T) (hO : O ∈ realsIn V)
    (hx : x ∈ aleph1In V) (hxi : Inside V R k x O)
    (hxT : ∀ α ∈ Model.height V (ZFSet.sUnion T), At I x α)
    (h0 : ∅ ∈ Model.height V (ZFSet.sUnion T)) (hf : f ∈ V)
    (ho : Often V (Inside V R k x) f) :
    ∃ q, Response S.poset.P S.poset.le k T z p O q ∧
      ∃ Y ∈ realsIn V, Y ⊆ O ∧ Good V R k I (Model.height V (ZFSet.sUnion T)) Y ∧
        Kept V k I f q p Y := by
  obtain ⟨C, hC, hCs, hCc, hCg, hcov⟩ :=
    S.exists_family hF (union_height_mem hT) h0 hx hxT hO hxi
  have h1 := aleph1In_mem (M := V)
  have hr := realsIn_mem (V := V)
  have hk := S.filt_mem
  have hI := S.seq_mem
  have hpV := trans S.poset.P_mem hp.1
  have hxV := trans h1 hx
  have hin := S.definable_inside
  have hU := sUnion_mem hT.mem
  let A := ZFSet.sep (Response S.poset.P S.poset.le k T z p O) (ZFSet.sUnion T)
  have hA : A ∈ V := sep_mem_of_definable
    (definable_response S.poset.P_mem S.poset.le_mem hk hT.mem
      (.const (trans hU hz)) (.const hpV) (.const (mem_reals.mp hO).1) (.var 0)) hU
  have hc := isCountableIn_of_subset hA hU ZFSet.sep_subset (union_countable hT)
  let H := ZFSet.sep (fun α ↦ ∃ W ∈ realsIn V, ZFSet.pair α W ∈ f ∧ Inside V R k x W) (aleph1In V)
  have hH : H ∈ V := sep_mem_of_definable (by zfdef [hin]) h1
  obtain ⟨i, hi, h⟩ := exists_unbounded_piece (I := ZFSet.prod A C) (A := H)
    (R := fun i ξ ↦ ∃ q ∈ A, ∃ Y ∈ C, i = ZFSet.pair q Y ∧ ∃ W ∈ realsIn V,
      ZFSet.pair ξ W ∈ f ∧ Adds k q p W ∧ Below V k I Y (ht q) W)
    (prod_mem hA hC) (isCountableIn_prod hA hC hc hCc) hH
    (by unfold Adds Below At In; zfdef [definable_sup, definable_ht] <;>
      first | exact fun _ ↦ sup_mem | exact fun _ ↦ ht_mem)
    (fun γ hγ ↦ by
      obtain ⟨α, hα, W, hW, h, hi, h'⟩ := ho γ hγ
      exact ⟨α, ZFSet.mem_sep.mpr ⟨hα, W, hW, h, hi⟩, h'⟩) ZFSet.sep_subset fun ξ hξ ↦ by
        obtain ⟨-, W, hW, h, hi⟩ := ZFSet.mem_sep.mp hξ
        obtain ⟨Y, hY, α, hα, hs⟩ := hcov W hW hi
        obtain ⟨q, hq, hd, hl, hw, hh⟩ := ha p hp z hz α hα _ (inter_reals hO hW)
          (PointSetting.good_of_inside hx (S.inside_inter hO hW hxi hi) hxT)
        have hqA : q ∈ A := ZFSet.mem_sep.mpr ⟨hq.2.1, hq, hd, hl,
          fun η hη hn ↦ S.up (hw η hη hn) hO fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩
        exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hqA, hY⟩, q, hqA, Y, hY, rfl, W, hW, h,
          fun η hη hn ↦ S.up (hw η hη hn) hW fun _ h ↦ (ZFSet.mem_inter.mp h).2,
          hs.mono (fun _ _ h ↦ h) fun _ _ h ↦ S.at_le hh (ZFSet.mem_inter.mp hα).2 h⟩
  obtain ⟨q, hq, Y, hY, rfl⟩ := ZFSet.mem_prod.mp hi
  refine ⟨q, (ZFSet.mem_sep.mp hq).2, Y, hCs hY, (hCg Y hY).2, (hCg Y hY).1, fun γ hγ ↦ ?_⟩
  obtain ⟨ξ, hξ, ⟨q', -, Y', -, he, W, hW, h, hs⟩, hγξ⟩ := h γ hγ
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨ξ, ZFSet.sep_subset hξ, W, hW, h, hs, hγξ⟩

end TopologyByExample.Forcing.CompactPoints.Chains
