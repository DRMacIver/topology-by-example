/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Order
public import TopologyByExample.Forcing.Capture.Iteration.Wide.PrefixPool
import TopologyByExample.Forcing.Boolean.Equality

/-!
# Moving an iteration between preparations

The law of a single row depends only on the conditions up to that row
and the indexing sets. Hence an earlier comparison book defines an
iteration in the smaller preparation exactly when it defines one in
the full preparation, and the two posets agree after lifting.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CapturePatterns CaptureIteration CaptureIteration.Plan

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {D E F j f : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The local laws transfer as soon as the prefix and index sets agree. -/
theorem CaptureIteration.Plan.Law.transfer {wide : Bool} {C : Plan V wide} {A : Plan W wide}
    (h : C.Law f j) (ha : aleph1In V = aleph1In W) (hp : C.pool j = A.pool j) :
    A.Law f j := by
  have hi : C.indices = A.indices := by cases wide <;> first | rfl | exact ha
  have he : entries V wide = entries W wide := congrArg₂ ZFSet.prod hi ha
  have hv : ∀ {u}, A.Valid j u → C.Valid j u :=
    fun {_} hu ↦ mem_pool.mp (hp.symm ▸ mem_pool.mpr hu)
  refine ⟨fun _ _ hu ha ↦ h.refl (hv hu) (he.symm ▸ ha), ?_, ?_, ?_⟩
  · exact fun _ _ _ _ hu ha hb hc ↦
      h.trans (hv hu) (he.symm ▸ ha) (he.symm ▸ hb) (he.symm ▸ hc)
  · exact fun _ _ _ _ hu hv' hs ha hb ↦
      h.mono (hv hu) (hv hv') hs (he.symm ▸ ha) (he.symm ▸ hb)
  intro n ξ η hn hξ hη
  rw [← ha, ← hp]
  exact h.meet (hi.symm ▸ hn) (ha.symm ▸ hξ) (ha.symm ▸ hη)

namespace CaptureWide.Division

variable (d : Division M.carrier D E F) (hg : IsGeneric (prep d.whole true) G)
  (ho : D.IsOrdinal) (he : E.IsOrdinal)
include d hg ho he

/-- Initial iteration laws agree in the two preparations. -/
theorem iter_iff (hf : f ∈ (d.earlier hg).carrier) :
    (widePlan hg ho).Iter f E ↔ (widePlan (d.first hg) he).Iter f E := by
  have h := (d.over hg).fixed
  have hi := (d.earlier_fixed hg).sub d.left
  constructor
  · intro I
    refine ⟨hi, he, fun _ h ↦ h, hf, I.fn, I.domain, ?_⟩
    exact fun _ hj ↦ (I.laws _ hj).transfer h.aleph1
      (d.pool_eq hg ho he (he.isTransitive _ hj))
  intro I
  refine ⟨h.sub hi, he, d.sub_left, h.sub hf, I.fn, I.domain, ?_⟩
  exact fun _ hj ↦ (I.laws _ hj).transfer h.aleph1.symm
    (d.pool_eq hg ho he (he.isTransitive _ hj)).symm

/-- The smaller presentation of the iteration with just the rows in use. -/
theorem earlierIter (I : (widePlan hg ho).Iter f E)
    (hf : restrict f E ∈ (d.earlier hg).carrier) :
    (widePlan (d.first hg) he).Iter (restrict f E) E :=
  (d.iter_iff hg ho he hf).mp I.truncate

/-- The smaller forcing lifts to the full prefix with exactly the same order. -/
theorem poset_eq_lift (I : (widePlan hg ho).Iter f E)
    (hf : restrict f E ∈ (d.earlier hg).carrier) :
    I.poset = (d.earlierIter hg ho he I hf).poset.lift (d.over hg).fixed.sub := by
  rw [← I.poset_truncate]
  have hs : E ⊆ E := fun _ h ↦ h
  exact ForcingPoset.ext_fields (d.pool_eq hg ho he hs) (d.rel_eq hg ho he hs) rfl

end CaptureWide.Division

end TopologyByExample.Forcing
