/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Collection
public import TopologyByExample.Forcing.Cichon.InternalCategory.Links
public import TopologyByExample.Forcing.Cichon.InternalCategory.Stage

/-!
# Closed nowhere dense trees of a meagre code

For a valid code every stage tree has holes above arbitrary binary
words. Avoiding its tree bodies forces arbitrarily many blocks, and a
linked Baire real must then meet the dense open sets at every stage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.Cantor

open ZFSet BooleanCategory Cylinder

variable {N : Set ZFSet.{u}} [TransitiveModel N] {c f y : ZFSet.{u}}
variable {a x : ℕ → ℕ}

theorem tree_nowhereDense (ha : ReadsReal c a) (hd : (wordCode a).Dense) (n : ℕ) :
    IsNowhereDenseTree (tree c n) := by
  refine ⟨sep_subset, fun u hu => ?_⟩
  obtain ⟨s, hs⟩ := extension hu
  obtain ⟨t, ht, hc⟩ := hd n s
  let v := t ++ List.replicate (n + 1) 0
  have hp : t <+: v := List.prefix_append _ _
  have hv : n < v.length := by simp only [v, List.length_append, List.length_replicate]; omega
  have he := (prefix_iff.{u} _ _).mpr ((prefix_encode s v).mpr (ht.trans hp))
  have hw := binary_graph.{u} (binary_encode v)
  exact ⟨_, hw, fun _ hz => he (hs hz),
    (outside_tree ha n hw).mpr ⟨t, v, hp, hv, fun _ hz => hz, hc⟩⟩

theorem escape (ha : ReadsReal c a) {n : ℕ} (he : ¬ InTreeBody y (tree c n)) :
    ∃ s v : Word, s <+: v ∧ n < v.length ∧ graph (encode v) ⊆ y ∧ wordCode a n s := by
  by_contra hm
  refine he fun u hu hy => ?_
  by_contra ht
  obtain ⟨s, v, hp, hlen, hs, hg⟩ := (outside_tree ha n hu).mp ht
  exact hm ⟨s, v, hp, hlen, fun _ hz => hy (hs hz), hg⟩

theorem escape_unbounded (ha : ReadsReal c a) (he : ∀ n, ¬ InTreeBody y (tree c n)) :
    Unbounded encode y := by
  intro n
  obtain ⟨_, v, _, hv, hs, _⟩ := escape ha (he n)
  exact ⟨v, hv, hs⟩

theorem covered (ha : ReadsReal c a) (hx : ReadsReal f x) (hm : MeagreRegion a x)
    (hl : Links f y) : ∃ n, InTreeBody y (tree c n) := by
  obtain ⟨n, hn⟩ := hm.2
  refine ⟨n, ?_⟩
  by_contra ht
  obtain ⟨s, v, hp, _, hv, hc⟩ := escape ha ht
  exact hn n le_rfl ⟨s, hc, ((begins_iff hx v).mp ((hl v).mpr hv)).of_prefix hp⟩

theorem nowhereDense_definable : Definable1 N IsNowhereDenseTree := by
  have ht := TransitiveModel.trans (M := N)
  have hn := TransitiveModel.nonempty (M := N)
  have hr : rndBinSeqs ∈ N := rndBinSeqs_mem
  have hs := (Delta0Pred.subset ht hn 1 0).spec hr
  exact (hs.and (Delta0Pred.ball_const ht hr (Delta0Pred.bex_const ht hr
    ((Delta0Pred.subset ht hn 1 0).and (Delta0Pred.mem hn 0 2).not)))).toDefinable

/-- Collect all the trees, retaining only the nowhere dense ones.
This allows invalid codes in the input family. -/
theorem trees {D K : ZFSet.{u}} (hs : stageChart ∈ N) (hK : K ∈ N)
    (ho : IsOrdinal K) (hi : omega ⊆ K) (hd : Small N K D) :
    ∃ F, Small N K F ∧ (∀ T ∈ F, IsNowhereDenseTree T) ∧
      ∀ c ∈ D, ∀ a, ReadsReal c a → (wordCode a).Dense → ∀ n, tree c n ∈ F := by
  obtain ⟨F, hf, he⟩ := hd.collect_omega hK ho hi rndBinSeqs_mem (avoids_definable hs)
  have hu := TransitiveModel.sep_mem_of_definable nowhereDense_definable hf.1
  have hj := hasInjectionIn_trans hu hf.1 hK (hasInjectionIn_of_subset hu sep_subset) hf.2
  refine ⟨_, ⟨hu, hj⟩, fun _ h => (mem_sep.mp h).2, fun c hc a ha hv n => ?_⟩
  exact mem_sep.mpr ⟨(he _).mpr ⟨c, hc, n, rfl⟩, tree_nowhereDense ha hv n⟩

end TopologyByExample.Forcing.Reflection.Cantor
