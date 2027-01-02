/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.FarRelation
public import TopologyByExample.Forcing.Internal.Compacta.CompactFip
import TopologyByExample.Forcing.Cardinals.FiniteSubsets
import TopologyByExample.Forcing.FormulaMeta.InModel

/-!
# From a free sequence of pairs to separated sets of points

For each cut `η`, impose all the right-hand closed conditions at or below `η`
and the left-hand conditions above it. By freeness, each finite subcollection
is realized by an integer row. Compactness gives a point realizing them all.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S : Space M}

/-- A sequence of pairs of index sets free for the disjoint-closure relation. -/
structure FreePairs (d : S.Sequence) where
  /-- First index set of each pair. -/
  left : ZFSet.{u}
  /-- Second index set of each pair. -/
  right : ZFSet.{u}
  left_mem : left ∈ M
  right_mem : right ∈ M
  free : IsFreeSequenceOn M (aleph1In M) (powersetIn M ZFSet.omega)
    ZFSet.omega d.farRelation left right

/-- The condition imposed by one pair on a point at the cut `η`. -/
def AtCut (τ f A B η ξ x : ZFSet.{u}) : Prop :=
  (ξ ⊆ η → TraceAdherent τ f (apply B ξ) x) ∧ (η ∈ ξ → TraceAdherent τ f (apply A ξ) x)

derive_zf AtCut

/-- The point simultaneously realizes all the conditions at the cut. -/
def RealizesCut (M : Set ZFSet.{u}) [TransitiveModel M] (τ f A B η x : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ aleph1In M, AtCut τ f A B η ξ x

derive_zf RealizesCut

namespace FreePairs

variable {d : S.Sequence} (p : FreePairs d) {η ξ : ZFSet.{u}}

theorem left_func : ZFSet.IsFunc (aleph1In M) (powersetIn M ZFSet.omega) p.left := p.free.1

theorem right_func : ZFSet.IsFunc (aleph1In M) (powersetIn M ZFSet.omega) p.right := p.free.2.1

theorem far (hξ : ξ ∈ aleph1In M) :
    TraceFar S.carrier S.opens d.graph (apply p.left ξ) (apply p.right ξ) :=
  d.of_mem_farRelation (p.free.2.2.1 ξ hξ _ (apply_mem_codomain p.left_func hξ)
    _ (apply_mem_codomain p.right_func hξ)
    (pair_apply_mem (isFunction_of_isFunc p.left_func)
      ((dom_eq_of_isFunc p.left_func).symm ▸ hξ))
    (pair_apply_mem (isFunction_of_isFunc p.right_func)
      ((dom_eq_of_isFunc p.right_func).symm ▸ hξ)))

/-- Every finite part of the cut conditions holds at some term of the sequence. -/
theorem realize_finite (hη : η ∈ aleph1In M) {F : ZFSet.{u}}
    (hF : F ∈ finSubsetsIn M (aleph1In M)) :
    ∃ x ∈ S.carrier, ∀ ξ ∈ F, AtCut S.opens d.graph p.left p.right η ξ x := by
  let s := ZFSet.sep (fun ξ ↦ ξ ⊆ η) F
  let t := ZFSet.sep (fun ξ ↦ η ∈ ξ) F
  have hm {a : ZFSet.{u}} (ha : a ⊆ F) :
      a ∈ M ∧ (a ⊆ aleph1In M ∧ ∃ n ∈ ZFSet.omega, HasInjectionIn M a n) := by
    obtain ⟨ham, has, haf⟩ := (mem_finSubsetsIn aleph1In_mem).mp
      (mem_finSubsetsIn_of_subset aleph1In_mem hF ha)
    exact ⟨ham, has, (isFiniteIn_iff_exists_hasInjectionIn_omega ham).mp haf⟩
  have hs := hm (a := s) ZFSet.sep_subset
  have ht := hm (a := t) ZFSet.sep_subset
  obtain ⟨n, hn, h₁, h₂⟩ := p.free.2.2.2 η hη s hs.1 t ht.1 hs.2 ht.2
    (fun _ h ↦ (ZFSet.mem_sep.mp h).2) (fun _ h ↦ (ZFSet.mem_sep.mp h).2)
  refine ⟨_, apply_mem_codomain d.func hn, fun ξ hξ ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
  · obtain ⟨b, -, hb, hnb⟩ := h₁ ξ (ZFSet.mem_sep.mpr ⟨hξ, h⟩)
    rw [apply_eq_of_mem (isFunction_of_isFunc p.right_func) hb]
    exact .of_mem hnb
  · obtain ⟨a, -, ha, hna⟩ := h₂ ξ (ZFSet.mem_sep.mpr ⟨hξ, h⟩)
    rw [apply_eq_of_mem (isFunction_of_isFunc p.left_func) ha]
    exact .of_mem hna

/-- Each cut is realized by at least one point. -/
theorem realize (hc : Compact M S.carrier S.opens) (hη : η ∈ aleph1In M) :
    ∃ x ∈ S.carrier, RealizesCut M S.opens d.graph p.left p.right η x := by
  refine hc.fip aleph1In_mem (P := AtCut S.opens d.graph p.left p.right η)
    (by in_model) (fun ξ _ x _ hn ↦ ?_) fun _ hf ↦ p.realize_finite hη hf
  by_cases h : ξ ⊆ η → TraceAdherent S.opens d.graph (apply p.right ξ) x
  · have h' : ¬ (η ∈ ξ → TraceAdherent S.opens d.graph (apply p.left ξ) x) :=
      fun h' ↦ hn ⟨h, h'⟩
    push Not at h'
    obtain ⟨U, hu, hxu, he⟩ := missing_trace h'.2
    refine ⟨U, hu, hxu, fun y hy hy' ↦ ?_⟩
    obtain ⟨n, hn, h⟩ := hy'.2 h'.1 U hu hy
    exact he n hn h
  · push Not at h
    obtain ⟨U, hu, hxu, he⟩ := missing_trace h.2
    refine ⟨U, hu, hxu, fun y hy hy' ↦ ?_⟩
    obtain ⟨n, hn, h⟩ := hy'.1 h.1 U hu hy
    exact he n hn h

end FreePairs

end TopologyByExample.Forcing.Internal
