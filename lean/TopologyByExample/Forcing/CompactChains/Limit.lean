/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Advance

/-!
# Lower bound for a sequence in a chain of models

Only the range of the sequence has to belong to the model. This will
also apply to a sequence of values of names in a generic extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Chains

open PointProduct.Single (union_countable)
open FarRelationRows TransitiveModel TreePoset PPointLimit NoNewReals

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k I θ T p W O b γ : ZFSet.{u}}

/-- The membership information needed in the union. -/
theorem parts (S : PointSetting V R k I) (hT : IsChain V θ T) (hp : p ∈ S.poset.P)
    (hu : p ∈ ZFSet.sUnion T) : ht p ⊆ Model.height V (ZFSet.sUnion T) ∧
      sup p ⊆ Model.height V (ZFSet.sUnion T) ∧
      ∀ f ∈ pro p, f ∈ ZFSet.sUnion T ∧ ZFSet.pair p f ∈ ZFSet.sUnion T := by
  obtain ⟨K, hK, hpK⟩ := ZFSet.mem_sUnion.mp hu
  have h := hT.model K hK
  obtain ⟨-, -, hs, hh, hf⟩ := PointSetting.pars_mem_model h hp hpK
  obtain ⟨hc, hp₁, hc', -⟩ := mem_conds hp
  have hin {x} (hx : x ∈ K) : x ∈ ZFSet.sUnion T := ZFSet.mem_sUnion.mpr ⟨K, hK, hx⟩
  have h₁ := (mem_ctbl aleph1In_mem).mp hc
  refine ⟨(isOrdinal_aleph1In.mem (union_height_mem hT)).isTransitive _
    (ZFSet.mem_inter.mpr ⟨hin hh, hp₁⟩), fun ξ hξ ↦ ZFSet.mem_inter.mpr
      ⟨hin (h.countable_subset hs h₁.2.2 hξ), h₁.2.1 hξ⟩, fun f hfp ↦ ?_⟩
  have hfK := h.countable_subset hf ((mem_ctbl S.proms_mem).mp hc').2.2 hfp
  exact ⟨hin hfK, hin (h.pair hpK hfK)⟩

/-- The late support stays apart from one level. -/
def Separates (V : Set ZFSet.{u}) [TransitiveModel V] (R k I : ZFSet.{u})
    (P : ℕ → ZFSet.{u}) : Prop :=
  ∃ n, ∃ O ∈ realsIn V, ∃ b ∈ realsIn V, Far R O b ∧
    ∃ γ ∈ aleph1In V, Within V k I γ b ∧ ∀ m ≥ n, Adds k (P m) (P n) O

/-- Unboundedly many entries of each promise remain valid throughout the tail. -/
def Satisfies (V : Set ZFSet.{u}) [TransitiveModel V] (k : ZFSet.{u})
    (P : ℕ → ZFSet.{u}) : Prop :=
  ∀ n, ∀ f ∈ pro (P n), Often V (fun W ↦ ∀ m ≥ n, Adds k (P m) (P n) W) f

/-- **Common lower bound.** -/
theorem exists_lower (S : PointSetting V R k I) (hT : IsChain V θ T)
    {P : ℕ → ZFSet.{u}} (hc : ∀ n, P n ∈ S.poset.P) (hu : ∀ n, P n ∈ ZFSet.sUnion T)
    (hle : ∀ ⦃m n⦄, m ≤ n → S.poset.Le (P n) (P m))
    (hW : W ∈ V) (he : ∀ p, p ∈ W ↔ ∃ n, p = P n)
    (ha : Separates V R k I P) (hf : Satisfies V k P) :
    ∃ q, (∀ n, S.poset.Le q (P n)) ∧ ∀ ξ, ξ ∈ sup q ↔ ∃ n, ξ ∈ sup (P n) := by
  have h1 := aleph1In_mem (M := V)
  have hδ := union_height_mem hT
  have hpart (n) := parts S hT (hc n) (hu n)
  let s := ZFSet.sep (fun ξ ↦ ∃ p ∈ W, ξ ∈ sup p) (aleph1In V)
  have hsV : s ∈ V := sep_mem_of_definable
    (by zfdef [definable_sup]; exact fun _ ↦ sup_mem) h1
  have hs (ξ) : ξ ∈ s ↔ ∃ n, ξ ∈ sup (P n) := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, p, hp, h⟩
      obtain ⟨n, rfl⟩ := (he p).mp hp
      exact ⟨n, h⟩
    · rintro ⟨n, hn⟩
      exact ⟨(ZFSet.mem_inter.mp ((hpart n).2.1 hn)).2, _, (he _).mpr ⟨n, rfl⟩, hn⟩
  have hsc : IsCountableIn V s :=
    isCountableIn_of_subset hsV (trans h1 hδ) (fun ξ hξ ↦ by
      obtain ⟨n, hn⟩ := (hs ξ).mp hξ
      exact (hpart n).2.1 hn) (isCountableIn_of_mem_aleph1In hδ)
  have hnew (n) {ξ} (hξ : ξ ∈ s) : ∃ m ≥ n, ξ ∈ sup (P m) := by
    obtain ⟨m, hm⟩ := (hs ξ).mp hξ
    exact ⟨_, le_max_left n m, (S.le_iff.mp (hle (le_max_right n m))).2.2.1 hm⟩
  have hall {n O} (h : ∀ m ≥ n, Adds k (P m) (P n) O) : Follows k s (P n) O := by
    intro ξ hξ hn
    obtain ⟨m, hnm, hm⟩ := hnew n hξ
    exact h m hnm ξ hm hn
  obtain ⟨n, O, hO, b, hb, hOb, γ, hγ, hγb, hlate⟩ := ha
  obtain ⟨q, hq, heq, hl⟩ := S.exists_bound_at (sUnion_mem hT.mem) (union_countable hT)
    hδ hsV ZFSet.sep_subset hsc (hc n) (hpart n).1 hO hb hOb hγ hγb (hall hlate)
  refine ⟨q, fun i ↦ S.le_iff.mpr ⟨hq, hc i, hl _ (hu i) (hc i)
    (fun ξ h ↦ (hs ξ).mpr ⟨i, h⟩) (hpart i).1 ?_ ?_⟩, heq ▸ hs⟩
  · intro ξ hξ hn
    obtain ⟨m, him, hm⟩ := hnew i hξ
    exact (S.le_iff.mp (hle him)).2.2.2.2.1 ξ hm hn
  · exact fun f h ↦ ⟨((hpart i).2.2 f h).1, (hf i f h).mono fun _ _ _ hn h ↦ ⟨hn, hall h⟩⟩

end TopologyByExample.Forcing.CompactPoints.Chains
