/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Projection.Descent
public import TopologyByExample.Forcing.Capture.Iteration.Projection.ProjectionLimit
public import TopologyByExample.Forcing.Capture.Iteration.Projection.ReplacementLimit
public import TopologyByExample.Forcing.Capture.Iteration.Projection.TraceLimit
public import TopologyByExample.Forcing.Capture.Iteration.Wide.Preserved

/-!
# Trace preservation at a wide limit

The ordinary chain condition gives stability at the upper cut. Borel
projection can now use the trace hypotheses only at strictly earlier
cuts. The resulting projections give positive patterns and both kinds
of section witnesses, and the positive patterns imply the trace chain
condition at the limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureTraces CaptureIteration CaptureIteration.Plan
open CaptureProjection CaptureWide CaptureLocate

variable {M : CTM.{u}} {C : Plan M.carrier true} {G : Set ZFSet.{u}}
  {δ f X : ZFSet.{u}} {K : C.Iter f δ}

/-- Both section properties transfer by the same replacement argument. -/
theorem CaptureProjection.ProjectionLimit.full (h : ProjectionLimit K X)
    (h₀ : ∅ ∈ δ) (hb : Below K X) (hd : Descends K X)
    (ih : ∀ i, ∀ hi : i ∈ δ, ∀ G, ∀ hg : IsGeneric (K.stage i hi).poset G,
      Full (M.extend _ hg).carrier X) (hg : IsGeneric K.poset G) :
    Full (M.extend _ hg).carrier X := by
  have hx := h.vertices
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  refine ⟨⟨traceCCC_limit K h₀ h.limit hx hb hd h.earlier h.trace hg,
    (sections_iff (hv hx)).mpr ?_⟩, (freshSections_iff (hv hx)).mpr ?_⟩
  · intro n hn
    refine replacement_limit K h₀ h.limit h.sound h.mixing hx hb h.earlier
      (ZFSet.omega_succ hn) (reuse_rule (trans omega_mem hn)) ?_ _ hg
    intro i hi L hl
    have hs : M.carrier ⊆ (M.extend _ hl).carrier := subset_genericExtension _ hl.one_mem
    exact (sections_iff (hs hx)).mp (ih _ hi _ hl).sections _ hn
  intro n hn
  refine replacement_limit K h₀ h.limit h.sound h.mixing hx hb h.earlier
    (ZFSet.omega_succ hn) (fresh_rule (trans omega_mem hn)) ?_ _ hg
  intro i hi L hl
  have hs : M.carrier ⊆ (M.extend _ hl).carrier := subset_genericExtension _ hl.one_mem
  exact (freshSections_iff (hs hx)).mp (ih _ hi _ hl).fresh _ hn

namespace CaptureWide.Preserved

/-- The proper prefixes supply everything needed by the projection argument. -/
theorem projectionLimit (p : Presentation K X) (h₀ : ∅ ∈ δ)
    (hl : ∀ i ∈ δ, insert i i ∈ δ) (ih : ∀ i, ∀ hi : i ∈ δ, Preserved (K.stage _ hi) X) :
    ProjectionLimit K X := by
  have hs : ∀ i, ∀ hi : i ∈ δ, Safe (K.stage _ hi) := fun _ hi ↦ (ih _ hi).safe
  have ht : Safe K := ⟨p.prepared, limit_ccc K h₀ hl hs⟩
  refine ⟨hl, p.vertices, sound_of_safe ht hs, ?_, ?_, ht, hs, fun _ hi ↦ (ih _ hi).stable,
    fun _ hi ↦ (ih _ hi).below⟩
  · intro i hi
    exact (ih _ (hl i hi)).mixing i (ZFSet.mem_insert i i)
  intro i I hi
  have hi' := hi (ZFSet.mem_insert i i)
  exact (ih _ (hl i hi')).answers i I fun _ h ↦ h

/-- The induction step for any nonzero limit. -/
theorem limit (p : Presentation K X) (h₀ : ∅ ∈ δ)
    (hl : ∀ i ∈ δ, insert i i ∈ δ) (ih : ∀ i, ∀ hi : i ∈ δ, Preserved (K.stage _ hi) X) :
    Preserved K X := by
  have h := projectionLimit p h₀ hl ih
  have hb := h.projects
  have hd := descends_limit K h₀ hl h.sound h.mixing h.vertices hb h.earlier
    fun _ hi ↦ (ih _ hi).descends
  exact ⟨p, h.safe.ccc, h.sound, h.mixing, h.answers, hb, hd,
    fun _ hg ↦ h.full h₀ hb hd (fun _ hi ↦ (ih _ hi).full) hg⟩

end CaptureWide.Preserved

end TopologyByExample.Forcing
