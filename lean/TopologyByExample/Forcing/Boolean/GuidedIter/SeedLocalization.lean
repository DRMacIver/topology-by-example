/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.GuidedIter.VertexSeed
public import TopologyByExample.Forcing.Capture.Localize.Words.Wide
public import TopologyByExample.Forcing.Boolean.Extension
public import TopologyByExample.Forcing.Boolean.ChainCondition
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Reading
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Thin

/-!
# The initial forcing in the localization induction

A dense presentation of the initial forcing preserves the chain
condition and the slalom property. In particular the finite powers
of the vertex forcing can start the wide guide induction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureIteration CaptureIteration.Plan CaptureWords
open PartitionForcing CaptureVertices

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {P : ForcingPoset M.carrier} {j f X : ZFSet.{u}}

namespace CaptureIteration.Plan.Seed

variable (S : Seed P wide) (I : C.Iter f (insert ∅ ∅)) (hf : apply f ∅ = S.row C ∅)

include hf

/-- A seed admits mixing throughout its initial cut. -/
theorem mixing : Mixing I := by
  intro k hk
  obtain rfl := (ZFSet.mem_insert_iff.mp hk).resolve_right (ZFSet.notMem_empty _)
  exact S.mixes hf

/-- A ccc initial forcing gives a ccc first cut. -/
theorem ccc (hc : HasCCC M.carrier P) : HasCCC M.carrier I.poset :=
  (S.embedding I hf).hasCCC hc

/-- Transfer the slalom property to the first cut. -/
theorem slalom {G : Set ZFSet.{u}} (hg : IsGeneric I.poset G)
    (h : ∀ H, IsGeneric P H → Slalom M.carrier (genericExtension M.carrier P.P H)) :
    Slalom M.carrier (M.extend _ hg).carrier := by
  have hd := S.embedding_dense I hf
  rw [← hd.extend_push hg]
  exact h _ (hd.push_isGeneric hg)

/-- The initial slalom property gives the required ordinary localization. -/
theorem localizes
    (h : ∀ H, IsGeneric P H → Slalom M.carrier (genericExtension M.carrier P.P H)) :
    PrefixLocalizes I := by
  intro G hg c γ hw hgr h₁ _ Y hy H _ _ _ F hF hfun _
  exact S.slalom I hf hg h c γ hw hgr h₁ Y hy F hF hfun

end CaptureIteration.Plan.Seed

namespace GuidedIter

variable {C : Plan M.carrier true} (c : Construction M.carrier) (n : ℕ)
  {J : C.Iter f j}

/-- The first cut of the tower of extra vertices has the chain condition. -/
theorem vertex_ccc (I : C.Iter f (insert ∅ ∅)) (hf : apply f ∅ = (vertexSeed c n).row C ∅) :
    HasCCC M.carrier I.poset :=
  (vertexSeed c n).ccc I hf (c.ccc n)

/-- Starting over any finite power, scalar discrepancy and localization hold
through all succeeding wide steps. No pure decision is needed in the first row. -/
theorem vertex_localizes (h₀ : ∅ ∈ j) (hf : apply f ∅ = (vertexSeed c n).row C ∅)
    (hs : C.Sound f j) (hx : X ∈ M.carrier) (h : WideSteps J (insert ∅ ∅) X) :
    SegmentsFrom J (insert ∅ ∅) ∅ ∧ PrefixLocalizes J := by
  let I := J.through ∅ h₀
  have hi : insert (∅ : ZFSet.{u}) ∅ ⊆ j := fun _ ha ↦
    (ZFSet.mem_insert_iff.mp ha).elim (fun e ↦ e ▸ h₀) fun h ↦ (ZFSet.notMem_empty _ h).elim
  exact h.localizes hi ((vertexSeed c n).mixing I hf) hs hx
    ((vertexSeed c n).localizes I hf fun _ hg ↦ c.slalom hg)

end GuidedIter

end TopologyByExample.Forcing
