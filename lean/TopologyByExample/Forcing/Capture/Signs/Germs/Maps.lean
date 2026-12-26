/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Germs.Induct

/-!
# Realizing the simultaneous relation by maps of germs

A realization of the relation on one interval gives the intended
graph for each possible input code. Two realizations therefore agree
at every point. A realization on a zero-length interval simply reads
the original variable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ForcingPoset CaptureEvents Filter

variable {M : CTM.{u}}

/-- Change the presentation of a Boolean map while keeping the same labels. -/
def ForcingPoset.GermMap.rebase {P Q : ForcingPoset M.carrier} {S T : ZFSet.{u}}
    {f g : BoundedLatticeHom Q.completion P.completion} (A : GermMap f S T) (h : f = g) :
    GermMap g S T where
  label := A.label
  equal := by rw [← h]; exact A.equal
  fixed := by rw [← h]; exact A.fixed

namespace CaptureIteration.Plan.LabelPlan

variable {wide : Bool} {C : Plan M.carrier wide}
  {o i j k f δ Y E A p t : ZFSet.{u}} {K : C.Iter f δ}
  (L : LabelPlan K o Y E)
  {I : C.Iter f i} {J : C.Iter f j} {a : Variable Y J}

/-- A map of germs realizing exactly the generated relation on this interval. -/
structure Projection (I : C.Iter f i) (J : C.Iter f j)
    (ho : o ⊆ i) (h : i ⊆ j) (hj : j ⊆ δ) where
  /-- The map of names. -/
  map : GermMap (L.hom I J ho h hj) (apply Y j) (apply Y i)
  /-- Every input representative gives an output representative. -/
  realizes : ∀ a A, a.Realizes A → (map.label a).Realizes (L.result i j A)

/-- All projections whose upper endpoint is a proper predecessor of the given cut. -/
abbrev Below (J : C.Iter f j) (hj : j ⊆ δ) :=
  ∀ {i k}, ∀ I : C.Iter f i, ∀ N : C.Iter f k, ∀ ho : o ⊆ i, ∀ h : i ⊆ k, ∀ hk : k ∈ j,
    L.Projection I N ho h (fun _ e ↦ hj (J.ord.isTransitive _ hk e))

/-- At a cut the graph represents its original input. -/
theorem result_self (ho : o ⊆ j) (hj : j ⊆ δ) (ha : a.Realizes A) :
    a.Realizes (L.result j j A) := by
  refine ⟨L.code J J ha.code.mem, fun x t ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
  · obtain ⟨-, p, hp, hf⟩ := (L.happens_layer J x).mp h
    let P (z : ZFSet.{u}) := ∀ q ∈ x.val, z = fact j j A q t → a.eval x = t
    refine L.closure.ind P ?_ _ hf p hp rfl
    intro B _ _ _ z _ hr q hq e
    subst z
    rcases L.rule_cases hr with ⟨ht, he⟩ | ⟨he, -⟩ | ⟨k, hk, h, -⟩
    · exact (ha.iff x t).mp ((J.rho_self x.property (L.alphabet J) ht ha.code).mp
        ⟨q, hq, Filling.pair_mem_pairSep.mpr ⟨x.property.subset hq, ht, he⟩⟩)
    · have hn := ZFSet.mem_insert j j
      rw [← he] at hn
      exact (ZFSet.mem_irrefl _ hn).elim
    exact (ZFSet.mem_irrefl k (h hk)).elim
  have ht : t ∈ apply Y j := h ▸ a.mem x
  exact L.terminal ho (fun _ e ↦ e) hj ha x
    ((L.eventually_constant ho _ hj ha x ht).mpr
      ((J.rho_self x.property (L.alphabet J) ht ha.code).mpr ((ha.iff x _).mpr h)))

/-- The zero-length projection. -/
def refl (J : C.Iter f j) (ho : o ⊆ j) (hj : j ⊆ δ) :
    L.Projection J J ho (fun _ e ↦ e) hj where
  map := (GermMap.id _ _).rebase ((L.answers J J ho (fun _ e ↦ e) hj).pureHom_self).symm
  realizes _ _ ha := L.result_self ho hj ha

end CaptureIteration.Plan.LabelPlan

end TopologyByExample.Forcing
