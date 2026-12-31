/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitGap.Intervals
public import TopologyByExample.Forcing.OrbitGap.Traces
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Two families of separation problems

A bit of a label belongs to the lower node of a whole gap. A numbered interval instead
depends only on the levels. In each case a single separator handles all the gaps
simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitGap

open TransitiveModel OrbitTree OrbitUT

variable {V N : Set ZFSet.{u}} [TransitiveModel V]
  {X B b c A x z n D e : ZFSet.{u}}

local notation "W" => aleph1In V

/-- A test for the `n`th bit at the lower endpoint of every gap. -/
@[expose] def Bit (D A x n s : ZFSet.{u}) : Prop :=
  ∀ γ ∈ D, ∀ δ ∈ D, Gap D γ δ → Reads A γ δ s (ZFSet.pair n (zfNat 1) ∈ apply x γ)

/-- A test for subintervals numbered `n` in their respective gaps. -/
@[expose] def Interval (I D A e n s : ZFSet.{u}) : Prop :=
  ∀ γ ∈ D, ∀ δ ∈ D, ∀ a ∈ I, ∀ d ∈ I, Uses D e n γ δ a d → Selects A γ δ a d s

private def Inside (D e n a d : ZFSet.{u}) (_ : ZFSet.{u}) : Prop :=
  ∃ γ ∈ D, ∃ δ ∈ D, Uses D e n γ δ a d

private def Outside (I D e n a d : ZFSet.{u}) (_ : ZFSet.{u}) : Prop :=
  ∃ γ ∈ D, ∃ δ ∈ D, ∃ u ∈ I, ∃ v ∈ I, Uses D e n γ δ u v ∧
    (a = γ ∧ d = u ∨ a = v ∧ d = δ)

private theorem empty_read (A a s : ZFSet.{u}) : Reads A a a s False :=
  ⟨_, ZFSet.omega_zero, fun _ _ _ hm hn ↦ (hn hm).elim⟩

namespace Rows

variable (r : Rows V X B b c A)
include r

/-- The two bit instructions are orthogonal, even when they come from the same
gap, since in that case opposite answers require distinct lower nodes. -/
theorem bit (hs : Separates V N c) (hd : D ∈ V) (hD : D ⊆ W) (hz : z ∈ V)
    (hx : ∀ ξ ∈ W, apply x ξ = apply z (node b ξ)) (hn : n ∈ ZFSet.omega) :
    ∃ s ∈ N, s ⊆ ZFSet.omega ∧ Bit D A x n s := by
  have hm := trans (M := V) omega_mem hn
  have ho := zfNat_mem (M := V) 1
  obtain ⟨s, hv, hω, hp, hq⟩ := r.separate hs
    (P := fun a d t ↦ Gap D a d ∧ ZFSet.pair n (zfNat 1) ∈ apply z t)
    (Q := fun a d t ↦ Gap D a d ∧ ZFSet.pair n (zfNat 1) ∉ apply z t)
    (by unfold Gap; zfdef) (by unfold Gap; zfdef) (by
      intro a _ d _ t hp a' _ d' _ t' hq
      rcases gaps_equal_or_separate hD hp.1 hq.1 with hl | hg | he
      · exact .inl hl
      · exact .inr (.inl hg)
      exact .inr (.inr ⟨he, fun eq ↦ hq.2 (eq ▸ hp.2)⟩))
  refine ⟨s, hv, hω, fun γ hγ δ hδ hg ↦ ?_⟩
  rw [hx _ (hD hγ)]
  by_cases hb : ZFSet.pair n (zfNat 1) ∈ apply z (node b γ)
  · rw [propext (iff_true_intro hb)]
    exact hp _ (hD hδ) _ hg.2.2.1 ⟨hg, hb⟩
  rw [propext (iff_false_intro hb)]
  exact hq _ (hD hδ) _ hg.2.2.1 ⟨hg, hb⟩

/-- Within each gap the positive instruction names one interval. The negative
instruction names both of the remaining pieces, omitting empty intervals. -/
theorem interval (hs : Separates V N c) (hd : D ∈ V) (hD : D ⊆ W)
    (he : e ∈ V) (he' : Slots W e) (hn : n ∈ ZFSet.omega) :
    ∃ s ∈ N, s ⊆ ZFSet.omega ∧ Interval W D A e n s := by
  have hm := trans (M := V) omega_mem hn
  have hw := aleph1In_mem (M := V)
  obtain ⟨s, hv, hω, hp, hq⟩ := r.separate hs (P := Inside D e n) (Q := Outside W D e n)
    (by unfold Inside Uses Gap; zfdef) (by unfold Outside Uses Gap; zfdef) (by
      rintro a _ d hd t ⟨γ, -, δ, -, h⟩ a' _ d' _ t' ⟨γ', -, δ', -, u, -, v, hv, h', h₀⟩
      have hdis := h.disjoint hD he' hd hv h'
      rcases h₀ with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact hdis.1.imp_right Or.inl
      exact hdis.2.imp_right Or.inl)
  refine ⟨s, hv, hω, fun γ hγ δ hδ a ha d hd h ↦ ?_⟩
  refine ⟨hp _ hd _ h.2.2.1 ⟨γ, hγ, δ, hδ, h⟩, ?_, ?_⟩
  · rcases (isOrdinal_aleph1In.mem (hD hγ)).mem_trichotomous (isOrdinal_aleph1In.mem ha)
        with hl | rfl | hg
    · exact hq _ ha _ hl ⟨γ, hγ, δ, hδ, a, ha, d, hd, h, .inl ⟨rfl, rfl⟩⟩
    · exact empty_read _ _ _
    exact (ZFSet.mem_irrefl _ (h.2.1 hg)).elim
  rcases (isOrdinal_aleph1In.mem hd).mem_trichotomous (isOrdinal_aleph1In.mem (hD hδ))
      with hl | rfl | hg
  · exact hq _ (hD hδ) _ hl ⟨γ, hγ, δ, hδ, a, ha, d, hd, h, .inr ⟨rfl, rfl⟩⟩
  · exact empty_read _ _ _
  exact (ZFSet.mem_irrefl _ (h.2.2.2.1 hg)).elim

end Rows

end TopologyByExample.Forcing.OrbitGap
