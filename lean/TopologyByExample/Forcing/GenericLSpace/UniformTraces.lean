/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.CountableTraces
public import TopologyByExample.Forcing.RandomSouslin.Bounding.Keep
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Uniform traces on countable sets of conditions

A table gives conditions witnessing unboundedly many ordinals. On any countable initial segment
there is a single condition whose trace is contained in the traces of witnesses to unboundedly
many ordinals. This form of uniformity passes to smaller models with the same `ω₁`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Some trace is contained in the traces of witnesses to unboundedly many ordinals. -/
@[expose] def UniformTraces (T : Set ZFSet.{u}) (W R : ZFSet.{u}) : Prop :=
  ∀ D ∈ T, (∀ β ∈ W, ∃ ξ ∈ W, β ∈ ξ ∧ ∃ p ∈ W, ZFSet.pair p ξ ∈ D) →
    ∀ δ ∈ W, ∃ r ∈ W, ∀ β ∈ W, ∃ ξ ∈ W, β ∈ ξ ∧ ∃ p ∈ W, ZFSet.pair p ξ ∈ D ∧
      ∀ z ∈ δ, Meets W R z r → Meets W R z p

/-- The uniform trace property is first order. -/
theorem pureFormula_uniformTraces (w r : ℕ) :
    PureFormula.{u} fun T ρ ↦ UniformTraces T (ρ w) (ρ r) := by
  have h1 := PureDelta0.ball.{u} (w + 1) (.bex (w + 2) ((PureDelta0.mem 1 0).and
    (.bex (w + 3) (.pair_mem 0 1 3))))
  have h2 := PureDelta0.ball.{u} (w + 1) (.bex (w + 2) (.ball (w + 3) (.bex (w + 4)
    ((PureDelta0.mem 1 0).and (.bex (w + 5) ((PureDelta0.pair_mem 0 1 5).and
      (.ball 4 ((pureDelta0_meets (w + 7) (r + 7) 0 4).imp
        (pureDelta0_meets (w + 7) (r + 7) 0 1)))))))))
  exact (h1.imp h2).toPureFormula.all

theorem UniformTraces.anti {T T' : Set ZFSet.{u}} {W R : ZFSet.{u}} (hs : T ⊆ T')
    (h : UniformTraces T' W R) : UniformTraces T W R := fun D hD ↦ h D (hs hD)

variable {N : Set ZFSet.{u}} [TransitiveModel N]

local notation "W" => aleph1In N

/-- Countable traces give the uniform trace property by taking an unbounded fibre. -/
theorem CountableTraces.uniform {R : ZFSet.{u}} (h : CountableTraces W R) (hR : R ∈ N) :
    UniformTraces N W R := by
  intro D hD hu δ hδ
  have hW := aleph1In_mem (M := N)
  have hδN := trans hW hδ
  obtain ⟨α, hα, hrep⟩ := h δ hδ
  let A (β r : ZFSet.{u}) := ∃ ξ ∈ W, β ∈ ξ ∧ ∃ p ∈ W, ZFSet.pair p ξ ∈ D ∧
    ∀ z ∈ δ, Meets W R z r → Meets W R z p
  have hA : Definable2 N A := by unfold A Meets; zfdef
  obtain ⟨r, hr, h⟩ := isCofinalAleph1In_aleph1In.exists_fibre hW (fun _ h ↦ h)
    (trans hW hα) (isCountableIn_of_mem_aleph1In hα) hA fun β hβ ↦ by
      obtain ⟨ξ, hξ, hβξ, p, hp, hd⟩ := hu β hβ
      obtain ⟨r, hr, he⟩ := hrep p hp
      exact ⟨r, hr, ξ, hξ, hβξ, p, hp, hd, fun z hz ↦ (he z hz).mpr⟩
  refine ⟨r, isOrdinal_aleph1In.isTransitive.mem_trans hr hα, fun β hβ ↦ ?_⟩
  obtain ⟨η, hη, hβη⟩ := h β hβ
  obtain ⟨-, ξ, hξ, hηξ, hp⟩ := ZFSet.mem_sep.mp hη
  exact ⟨ξ, hξ, mem_aleph1In_trans hξ hβη hηξ, hp⟩

/-- Pull back uniform families of conditions to a relation on `ω₁`. -/
theorem HasUniformFamilies.pullback {Q : ForcingPoset N} (h : HasUniformFamilies N Q)
    {π R : ZFSet.{u}} (hπ : π ∈ N) (hf : ZFSet.IsFunc W Q.P π)
    (hs : ∀ p ∈ Q.P, ∃ ξ ∈ W, apply π ξ = p)
    (hl : ∀ ξ ∈ W, ∀ η ∈ W, ZFSet.pair ξ η ∈ R ↔ Q.Le (apply π ξ) (apply π η)) :
    UniformTraces N W R := by
  intro D hD hu δ hδ
  have hW := aleph1In_mem (M := N)
  have hδN := trans hW hδ
  have hδW := isOrdinal_aleph1In.isTransitive _ hδ
  have hres := isFunc_restrict_of_subset hf hδW
  have hm := restrict_mem hπ hδN
  obtain ⟨f, hfm, hff, hfx⟩ := exists_selector_of_definable hW Q.P_mem
    (P := fun β p ↦ ∃ ξ ∈ W, β ∈ ξ ∧ ∃ t ∈ W, ZFSet.pair t ξ ∈ D ∧ ZFSet.pair t p ∈ π)
    (by zfdef) fun β hβ ↦ by
      obtain ⟨ξ, hξ, hβξ, t, ht, hd⟩ := hu β hβ
      exact ⟨_, apply_mem_codomain hf ht, ξ, hξ, hβξ, t, ht, hd, pair_apply_mem_of_isFunc hf ht⟩
  obtain ⟨K, -, hKW, hKu, p, hp, ht⟩ := h _ (ran_mem hm) (fun _ ha ↦ by
      obtain ⟨_, hx⟩ := mem_ran.mp ha
      exact (ZFSet.pair_mem_prod.mp (hres.1 hx)).2)
    (isCountableIn_ran hδN (isCountableIn_of_mem_aleph1In hδ) hm hres)
    f hfm hff W hW (fun _ h ↦ h) isCofinalAleph1In_aleph1In
  obtain ⟨r, hr, rfl⟩ := hs p hp
  refine ⟨r, hr, fun β hβ ↦ ?_⟩
  obtain ⟨η, hη, hβη⟩ := hKu β hβ
  obtain ⟨ξ, hξ, hηξ, t, htt, hd, htf⟩ := hfx η (hKW hη)
  refine ⟨ξ, hξ, mem_aleph1In_trans hξ hβη hηξ, t, htt, hd, fun z hz hzr ↦ ?_⟩
  have hzW := hδW hz
  obtain ⟨w, hw, hwz, hwr⟩ := hzr
  have hz' := mem_ran.mpr ⟨z, pair_mem_restrict.mpr ⟨pair_apply_mem_of_isFunc hf hzW, hz⟩⟩
  obtain ⟨v, hv, hvz, hvf⟩ := ht _ hz' ⟨_, apply_mem_codomain hf hw,
    (hl _ hw _ hzW).mp hwz, (hl _ hw _ hr).mp hwr⟩ η hη
  obtain ⟨u, hu, rfl⟩ := hs v hv
  rw [(pair_mem_iff_eq_apply hf htt).mp htf] at hvf
  exact ⟨u, hu, (hl _ hu _ hzW).mpr hvz, (hl _ hu _ htt).mpr hvf⟩

end TopologyByExample.Forcing
