/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.ClassSize
public import TopologyByExample.Theorems.ClassSplit
public import TopologyByExample.Theorems.ClassOdd
public import TopologyByExample.Theorems.HasClosedPoint
import all TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.CountableActionsReflection

/-!
# Compact-open groups for products with a fixed second coordinate up to inseparability

Restriction to a slice recovers the action on the first factor. Its lift
agrees with the original action up to pointwise inseparability, which
suffices for the compact-open topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.ClassSize

universe u v

/-- If every homeomorphism acts as a change of the first coordinate up to
inseparability, the compact-open group property passes to the product. -/
public theorem compactOpen {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    [Nonempty Y] [CompactOpenHomeoGroup X]
    (h : ∀ e : X × Y ≃ₜ X × Y, ∃ f : X ≃ₜ X, ∀ p : X × Y,
      Inseparable (e p) (f p.1, p.2)) : CompactOpenHomeoGroup (X × Y) := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace (Y × X ≃ₜ Y × X) := compactOpenHomeoTopology (Y × X)
  let : TopologicalSpace (X × Y ≃ₜ X × Y) := compactOpenHomeoTopology (X × Y)
  let L (g : X ≃ₜ X) := g.prodCongr (Homeomorph.refl Y)
  have hL : Continuous L := by
    apply ((Homeomorph.continuous_conjEquiv (Homeomorph.prodComm Y X)).comp
      (HomeoGroups.ProductAction.continuous_extend Y X)).congr
    exact fun g ↦ Homeomorph.ext fun _ ↦ rfl
  choose f hf using h
  obtain ⟨b⟩ := ‹Nonempty Y›
  have hc : Continuous f := by
    let i : C(X, X × Y) := ⟨fun x ↦ (x, b), continuous_id.prodMk continuous_const⟩
    let π : C(X × Y, X) := ⟨Prod.fst, continuous_fst⟩
    have hu : Continuous (fun e : X × Y ≃ₜ X × Y ↦ π.comp (e.toContinuousMap.comp i)) :=
      (ContinuousMap.continuous_postcomp π).comp
        ((ContinuousMap.continuous_precomp i).comp continuous_induced_dom)
    apply continuous_induced_rng.mpr
    refine (continuous_congr_of_inseparable ?_).mp hu
    exact fun e ↦ ContinuousMap.inseparable_coe.mp
      (inseparable_pi.mpr fun x ↦ (hf e (x, b)).map continuous_fst)
  have test {T : Type (max u v)} [TopologicalSpace T] {u : T → X × Y ≃ₜ X × Y}
      (r : T → X ≃ₜ X) (hr : Continuous r)
      (he : ∀ t p, Inseparable (u t p) (L (r t) p)) : Continuous u := by
    rw [continuous_induced_rng]
    have hm : Continuous (fun t ↦ (L (r t)).toContinuousMap) :=
      continuous_induced_dom.comp (hL.comp hr)
    refine (continuous_congr_of_inseparable ?_).mpr hm
    exact fun t ↦ ContinuousMap.inseparable_coe.mp (inseparable_pi.mpr (he t))
  constructor
  · refine test (fun q ↦ (f q.1).trans (f q.2))
      (CompactOpenHomeoGroup.continuous_comp.comp (hc.prodMap hc)) ?_
    exact fun q p ↦ ((hf q.1 p).map q.2.continuous).trans (hf q.2 _)
  · refine test (fun e ↦ (f e).symm) (CompactOpenHomeoGroup.continuous_symm.comp hc) ?_
    intro e p
    have hi : Inseparable (e (e.symm p)) (L (f e) (e.symm p)) := hf e _
    have hs := hi.map (L (f e)).symm.continuous
    rw [e.apply_symm_apply, Homeomorph.symm_apply_apply] at hs
    exact hs.symm

/-- In a finite connected second factor, distinct cardinalities of the
inseparability classes make the compact-open group property pass to the product. -/
public theorem compactOpen_prod {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [T0Space X] [CompactOpenHomeoGroup X] [Finite Y] [ConnectedSpace Y]
    (h : Distinct Y) : CompactOpenHomeoGroup (X × Y) := by
  apply compactOpen
  intro e
  obtain ⟨f, hf⟩ := split (snd h) e
  exact ⟨f, fun p ↦ (inseparable_iff_eq.mpr (hf p)).prod (snd h e p)⟩

/-- A closed point supplies an invariant layer even if the first factor
has pairs of indistinguishable points. Odd sizes distinguish the layers
when the classes of the first factor have at most two points. -/
public theorem compactOpen_odd {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactOpenHomeoGroup X] [Finite Y] [ConnectedSpace Y] [HasClosedPoint Y]
    (hx : Few X) (hy : Distinct Y) (ho : ∀ y : Y, Odd (Nat.card ↥{z : Y | Inseparable z y})) :
    CompactOpenHomeoGroup (X × Y) := by
  obtain ⟨y, h⟩ := HasClosedPoint.exists_isClosed (X := Y)
  exact compactOpen (split_layer ⟨y, fun _ hz ↦ (hz.mem_closed_iff h).mpr rfl⟩
    (snd_odd hx hy ho))

end TopologyByExample.ClassSize
