/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BellamyPower.Pullback

/-!
# Transferring the obstruction along a light height map

A continuum between opposite corners of a cube pulls back to a continuum
in the product of the domain spaces. If the cube continuum admits only
constant maps from a given source and the height fibres do too, then so
does the lifted continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.BellamyPower

open unitInterval

variable {X Y : Type*} [MetricSpace X] [MetricSpace Y]
  [CompactSpace X] [CompactSpace Y] [ConnectedSpace X] [ConnectedSpace Y]
  {ι : Type*} [Finite ι] [Nonempty ι] {f : X → ι → I} {p : Y → I} {a b : X} {c d : Y}

/-- Transfer a prohibition of nonconstant maps to a finite product. -/
theorem transfer (hf : Continuous f) (hi : Injective f) (hp : Continuous p)
    (ha : ∀ i, f a i = 0) (hb : ∀ i, f b i = 1) (hc : p c = 0) (hd : p d = 1) :
    ∃ K : Set (ι → Y), IsCompact K ∧ IsConnected K ∧ K.Nontrivial ∧
      ∀ (T : Type*) [TopologicalSpace T],
        (∀ g : T → X, Continuous g → ∀ u v, g u = g v) →
        (∀ g : T → Y, Continuous g → (∀ u v, p (g u) = p (g v)) → ∀ u v, g u = g v) →
        ∀ g : T → K, Continuous g → ∀ u v, g u = g v := by
  obtain ⟨S, hs, hn, hl, hr, he⟩ := pullback hf hp ha hb hc hd
  let := isCompact_iff_compactSpace.mp hs
  let q (z : S) := z.val.2
  have hq : Continuous q := continuous_subtypeVal.snd
  have hqi : Injective q := by
    intro z w h
    apply Subtype.ext
    refine Prod.ext (hi (funext fun i ↦ ?_)) h
    rw [he _ z.property, he _ w.property]
    exact congrArg p (congrFun h i)
  let K := range q
  let e : S ≃ₜ K := Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofInjective q hqi)
    (hq.subtype_mk _)
  refine ⟨K, isCompact_range hq, ?_, ?_, ?_⟩
  · let := isConnected_iff_connectedSpace.mp hn
    exact isConnected_range hq
  · refine ⟨_, mem_range_self (f := q) ⟨_, hl⟩, _, mem_range_self (f := q) ⟨_, hr⟩, ?_⟩
    intro heq
    have hcd : c = d := congrFun heq (Classical.arbitrary ι)
    exact zero_ne_one (hc.symm.trans ((congrArg p hcd).trans hd))
  · intro T _ hX hY g hg u v
    let r := e.symm ∘ g
    have hr' : Continuous r := e.symm.continuous.comp hg
    have ha' : ∀ i j, (r i).val.1 = (r j).val.1 :=
      hX _ hr'.subtypeVal.fst
    apply e.symm.injective
    apply hqi
    funext i
    have hcoord : Continuous (fun t ↦ (r t).val.2 i) :=
      (continuous_apply i).comp hr'.subtypeVal.snd
    refine hY _ hcoord (fun s t ↦ ?_) u v
    rw [← he _ (r s).property, ← he _ (r t).property, ha' s t]

end TopologyByExample.BellamyPower
