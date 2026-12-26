/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.ResolutionLift
public import TopologyByExample.Forcing.Capture.Steps.Wide.Comparison
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Projection
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Last
import TopologyByExample.Forcing.Boolean.ChainCondition

/-!
# A marked tree request at a single coordinate

It suffices to resolve each tree code over some intermediate model
containing the code and having the final first uncountable ordinal.
This conclusion persists in all further ccc extensions. The request
in the calendar is obtained by adjoining a fixed marker outside the
space of tree codes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureWide CaptureIteration CaptureBranch

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M N : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {A τ : ZFSet.{u}}

namespace CaptureBranch

/-- A resolution over an intermediate model with the same first uncountable ordinal. -/
def Settled (W : Set ZFSet.{u}) [TransitiveModel W] (A : ZFSet.{u}) : Prop :=
  ∃ V : Set ZFSet.{u}, ∃ _ : TransitiveModel V, V ⊆ W ∧ aleph1In W = aleph1In V ∧
    A ∈ V ∧ Resolved V W A

/-- The resolution is independent of the presentation of the extension. -/
theorem Settled.congr (h : Settled V A) (e : V = W) : Settled W A := by
  subst W
  exact h

/-- The intermediate model stays available in any subsequent extension
preserving the first uncountable ordinal. -/
theorem Settled.mono (h : Settled V A) (hs : V ⊆ W) (ho : aleph1In W = aleph1In V) :
    Settled W A := by
  obtain ⟨U, hu, e, he, ha, hr⟩ := h
  exact ⟨_, hu, e.trans hs, ho.trans he, ha, hr.mono hs ho⟩

/-- A resolution over an earlier prefix settles the request when the
same forcing is used over a larger one. -/
theorem Settled.lift (h : Accurate M.carrier N.carrier) (hc : HasCCC M.carrier P)
    (ha : A ∈ M.carrier)
    (hr : ∀ G, ∀ hg : IsGeneric P G, Resolved M.carrier (M.extend _ hg).carrier A)
    (hg : IsGeneric (P.lift h.sub) G) : Settled (N.extend _ hg).carrier A :=
  ⟨M.carrier, inferInstance, h.sub.trans (subset_genericExtension _ hg.one_mem),
    (ccc_aleph1In_eq N _ (h.ccc hc) hg).trans h.aleph1, ha,
    Resolved.lift h.toFixedCounts rfl (h.ccc hc) hr _ hg⟩

/-- The original code belongs to any model containing the marked request. -/
theorem mem_of_marked (h : insert τ A ∈ V) (ht : τ ∉ A) : A ∈ V := by
  have he : insert τ A \ {τ} = A := by
    ext t
    rw [ZFSet.mem_sdiff, ZFSet.mem_singleton, ZFSet.mem_insert_iff]
    exact ⟨fun ⟨h, hn⟩ ↦ h.resolve_left hn, fun h ↦ ⟨.inr h, fun e ↦ ht (e ▸ h)⟩⟩
  exact he ▸ sdiff_mem h (singleton_mem (trans h (ZFSet.mem_insert _ _)))

end CaptureBranch

/-- The row settles every tree request carried by its slot, even when
used in a larger preparation over the lifted prefix. -/
def CaptureWide.Discharges (P : ForcingPoset M.carrier) (i y r τ : ZFSet.{u}) : Prop :=
  ∀ {N : CTM.{u}} {B : Plan N.carrier true} {g}, ∀ J : B.Iter g (insert i i),
    Comparison P J.prev.poset → apply g i = y → ∀ H, ∀ hh : IsGeneric J.poset H,
    ∀ A, A ⊆ slots (aleph1In M.carrier) → val (B.project i H) r = insert τ A →
      Settled (N.extend _ hh).carrier A

end TopologyByExample.Forcing
