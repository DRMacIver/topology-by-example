/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.CaptureLetters.ConeBorelLabels
public import TopologyByExample.Forcing.CaptureWide.ConeColumns

/-!
# Borel labels on the consecutive pools of a cone column

The signed station at each guide reads a joint variable family by a
single array on the input pool, and projects it to the pool allowing
the fresh tag of the column.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide.ConeColumn

open TransitiveModel CaptureTraces CaptureFrame CaptureIteration CaptureSmall TreePoset

variable {M V : CTM.{u}} {n A i W R I e η Z : ZFSet.{u}}
  {c : ColumnSetup M} {D : PositiveCone V.carrier c.X n}

/-- A cone column preserves joint measurability at a given guide. -/
theorem borelLabels (p : ConeColumn c D i W R) (h : Prefix M V c.X c.S)
    (he : e ∈ M.carrier) (hin : IsInjection I (aleph1In M.carrier) e)
    (ha : A ∈ M.carrier) (hsub : A ⊆ I) (hi : i ∈ A) (hη : η ∈ aleph1In M.carrier)
    (hz : ∀ F ∈ V.carrier, F ⊆ ZFSet.prod D.poset.P
      (stagePool c.S c.spec.w e A (insert i i)) → ∀ y ∈ stagePool c.S c.spec.w e A i,
        LabelAt Z η F y ↔ ConeEntry V.carrier D.poset.P c.S (tests V.carrier c.X c.S)
          (stagePool c.S c.spec.w e A (insert i i)) R c.spec.w e i η F y) :
    BorelLabels D.poset c.X c.S (stagePool c.S c.spec.w e A (insert i i))
      (stagePool c.S c.spec.w e A i) Z η := by
  obtain ⟨a⟩ := p.station η hη
  have f := h.base.frame h.sections
  have hg := f.vertex (apply_mem_codomain c.spec.distinct.1 hη)
  have hk := tag.mem f c.spec.distinct hin (hsub hi) hg
  have hi' := trans ha hi
  have ht := h.sub (stagePool.mem c.base.mem_S c.spec.vertices he ha (insert_mem hi' hi'))
  exact a.borelLabels hk h.base h.sections h.full.fresh h.full.ccc ht
    (fun _ ht ↦ (mem_tagPool.mp ht).1) hz

end TopologyByExample.Forcing.CaptureWide.ConeColumn
