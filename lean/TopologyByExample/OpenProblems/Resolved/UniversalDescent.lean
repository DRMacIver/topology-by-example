/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.Resolved.Opit2Ch38To55

/-!
# Universal U-3-surjectivity implies effective descent (TBE-OP-4109)

A point of `ConvSpace Y` is a convergent ultrafilter together with a chosen limit.
Given an ultrafilter V on these pairs, U-3-surjectivity lifts its two marginals.
The difficulty is to lift V itself.

Use a pullback to give each pair p its own isolated tag. Attach the tag to both
the ultrafilter and the limit. The tags themselves must converge along V, so use
the single-ultrafilter topology of TBE-OP-3077 with its extra point at infinity.
Now a tagged ultrafilter can only converge to a tagged point with the same tag.
This forces any joint lift of the two tagged marginals to recover V on projection.

This file was written by Codex (OpenAI GPT-6) working under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.UniversalDescent

open Opit2Ch38To55 Set Filter Topology

variable {X Y D : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace D]

private def pushPair {f : D → X} (hf : Continuous f) (p : ConvSpace D) : ConvSpace X :=
  ⟨(p.val.1.map f, f p.val.2), (hf.tendsto _).mono_left p.property⟩

private def tagged (p : ConvSpace Y) : Ultrafilter (Y × Option (ConvSpace Y)) :=
  p.val.1.map (fun y => (y, some p))

private def endpoint (p : ConvSpace Y) : Y × Option (ConvSpace Y) :=
  (p.val.2, some p)

/-- Knowing both tagged marginals of a family of convergences determines its
projection to the original space of convergence pairs. -/
private theorem recover (V : Ultrafilter (ConvSpace Y))
    (r : D → Y × Option (ConvSpace Y)) (W : Ultrafilter (ConvSpace D))
    (h₁ : W.map (fun p => p.val.1.map r) = V.map tagged)
    (h₂ : W.map (fun p => r p.val.2) = V.map endpoint)
    (hr : letI := TbeOp3077.ultraTop V; Continuous r) :
    W.map (fun p => (p.val.1.map (Prod.fst ∘ r), (r p.val.2).1)) = V.map Subtype.val := by
  let : TopologicalSpace (Option (ConvSpace Y)) := TbeOp3077.ultraTop V
  have hrc : Continuous r := hr
  apply Ultrafilter.eq_of_le
  intro A hA
  change Subtype.val ⁻¹' A ∈ V at hA
  change (fun p : ConvSpace D => (p.val.1.map (Prod.fst ∘ r), (r p.val.2).1)) ⁻¹' A ∈ W
  have htag : tagged '' (Subtype.val ⁻¹' A) ∈ W.map (fun p => p.val.1.map r) := by
    rw [h₁, Ultrafilter.mem_map]
    exact Filter.mem_of_superset hA (fun p hp => ⟨p, hp, rfl⟩)
  have hend : range endpoint ∈ W.map (fun p => r p.val.2) := by
    rw [h₂, Ultrafilter.mem_map]
    exact Filter.mem_of_superset Filter.univ_mem (fun p _ => ⟨p, rfl⟩)
  rw [Ultrafilter.mem_map] at htag hend
  refine Filter.mem_of_superset (Filter.inter_mem htag hend) ?_
  rintro t ⟨⟨p, hp, he⟩, ⟨q, hq⟩⟩
  have ht : (t.val.1.map r : Filter (Y × Option (ConvSpace Y))) ≤ 𝓝 (r t.val.2) :=
    (hrc.tendsto _).mono_left t.property
  change tagged p = t.val.1.map r at he
  change endpoint q = r t.val.2 at hq
  rw [← he, ← hq] at ht
  have heq : (tagged p).map Prod.snd = pure (some q) :=
    TbeOp3077.conv_ultraTop_some V q _ ((continuous_snd.tendsto (endpoint q)).mono_left ht)
  have hpure : (tagged p).map Prod.snd = pure (some p) := by
    apply Ultrafilter.coe_injective
    change Filter.map Prod.snd (Filter.map (fun y => (y, some p)) (p.val.1 : Filter Y)) = _
    rw [Filter.map_map]
    exact Filter.map_const
  have hpq : p = q := Option.some.inj (Ultrafilter.pure_injective (hpure.symm.trans heq))
  subst q
  change (t.val.1.map (Prod.fst ∘ r), (r t.val.2).1) ∈ A
  rw [← Ultrafilter.map_map, ← he, ← hq]
  have hfst : (tagged p).map Prod.fst = p.val.1 := by
    unfold tagged
    rw [Ultrafilter.map_map]
    exact Ultrafilter.map_id _
  rw [hfst]
  exact hp

/-- Apply U-3-surjectivity after adjoining a coordinate for the tags. -/
private theorem liftPair (f : X → Y)
    (h : ∀ (Z : Type) [TopologicalSpace Z] (g : Z → Y), Continuous g →
      IsUThreeSurjective (fun p : {q : X × Z // f q.1 = g q.2} => p.val.2))
    (V : Ultrafilter (ConvSpace Y)) (v : Ultrafilter Y) (y : Y)
    (hv : (v : Filter Y) ≤ 𝓝 y) (hV : V.map (fun p => p.val.2) = v) :
    ∃ (U : Ultrafilter (ConvSpace X)) (u : Ultrafilter X) (x : X),
      (u : Filter X) ≤ 𝓝 x ∧ f x = y ∧ u.map f = v ∧
      U.map (fun p => p.val.2) = u ∧
      U.map (fun p => (p.val.1.map f, f p.val.2)) = V.map Subtype.val := by
  let : TopologicalSpace (Option (ConvSpace Y)) := TbeOp3077.ultraTop V
  let Z := Y × Option (ConvSpace Y)
  let B := {q : X × Z // f q.1 = q.2.1}
  let l : B → X := fun q => q.val.1
  let r : B → Z := fun q => q.val.2
  have hl : Continuous l := continuous_fst.comp continuous_subtypeVal
  have hr : Continuous r := continuous_snd.comp continuous_subtypeVal
  have hs : IsUThreeSurjective r := h Z Prod.fst continuous_fst
  have hlimit : (V.map endpoint : Filter Z) ≤ 𝓝 (y, none) := by
    have hfirst : Tendsto (fun p : ConvSpace Y => p.val.2) (V : Filter (ConvSpace Y)) (𝓝 y) := by
      rw [← hV] at hv
      exact hv
    exact hfirst.prodMk_nhds (TbeOp3077.map_some_conv_none V)
  have htag (p : ConvSpace Y) : (tagged p : Filter Z) ≤ 𝓝 (endpoint p) := by
    have hi : Tendsto id (p.val.1 : Filter Y) (𝓝 p.val.2) := tendsto_id.mono_left p.property
    exact hi.prodMk_nhds tendsto_const_nhds
  let pair (p : ConvSpace Y) : ConvSpace Z := ⟨(tagged p, endpoint p), htag p⟩
  obtain ⟨Φ, u, b, hu, ⟨W, hW₁, hW₂⟩, hb, hur, hΦ⟩ :=
    hs.2.2 (V.map tagged) (V.map endpoint) (y, none) hlimit
      ⟨V.map pair, Ultrafilter.map_map _ _ _, Ultrafilter.map_map _ _ _⟩
  have h₁ : W.map (fun p => p.val.1.map r) = V.map tagged := by
    rw [← hΦ, ← hW₁, Ultrafilter.map_map]
    rfl
  have h₂ : W.map (fun p => r p.val.2) = V.map endpoint := by
    rw [← hur, ← hW₂, Ultrafilter.map_map]
    rfl
  have comm : f ∘ l = Prod.fst ∘ r := funext fun q => q.property
  refine ⟨W.map (pushPair hl), u.map l, l b, (hl.tendsto _).mono_left hu,
    b.property.trans (congrArg Prod.fst hb), ?_, ?_, ?_⟩
  · rw [Ultrafilter.map_map, comm, ← Ultrafilter.map_map, hur, Ultrafilter.map_map]
    exact hV
  · rw [Ultrafilter.map_map, ← hW₂, Ultrafilter.map_map]
    rfl
  · rw [Ultrafilter.map_map]
    change W.map (fun p => ((p.val.1.map l).map f, (f ∘ l) p.val.2)) = _
    simp only [Ultrafilter.map_map, comm]
    exact recover V r W h₁ h₂ hr

/-- TBE-OP-4109. Universal U-3-surjectivity implies effective descent. -/
public theorem op4109 : ClementinoHofmannUniversalUThreeSurjectiveIsEffectiveDescent := by
  intro X Y _ _ f hf h
  refine ⟨hf, ?_, ?_, liftPair f h⟩
  · intro y
    obtain ⟨p, hp⟩ := (h Y id continuous_id).2.1 y
    exact ⟨p.val.1, p.property.trans hp⟩
  · intro v y hv
    let principal (z : Y) : ConvSpace Y := ⟨(pure z, z), pure_le_nhds z⟩
    have he : (v.map principal).map (fun p => p.val.2) = v := by
      rw [Ultrafilter.map_map]
      exact Ultrafilter.map_id _
    obtain ⟨_, u, x, hu, hx, heq, _, _⟩ := liftPair f h (v.map principal) v y hv he
    exact ⟨u, x, hu, hx, heq⟩

end TopologyByExample.OpenProblems.Solutions.UniversalDescent
