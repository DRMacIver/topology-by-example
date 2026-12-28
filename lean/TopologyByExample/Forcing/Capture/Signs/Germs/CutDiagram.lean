/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.GermChart
public import TopologyByExample.Forcing.Capture.Signs.Germs.Coherent
public import TopologyByExample.Forcing.Capture.Signs.Germs.Induct

/-!
# The diagram at a limit of the mixed iteration

Use all proper cuts in the interval. The label maps already available
between them commute by the composition rule. At a limit the single
step rule cannot apply at the endpoint, so the simultaneous relation
gives generated charts in this diagram.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan

open TransitiveModel ForcingPoset CaptureEvents Filter

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {o i j k f δ Y E A : ZFSet.{u}} {K : C.Iter f δ}
  (L : LabelPlan K o Y E) (J : C.Iter f j) (hj : j ⊆ δ) (D : L.Below J hj)

/-- Proper cuts of the interval. -/
abbrev Proper (o j : ZFSet.{u}) := {i : ZFSet.{u} // o ⊆ i ∧ i ∈ j}

/-- The diagram furnished by the earlier projections. -/
def diagram : GermDiagram J.augmented (apply Y j) (Proper o j) where
  before i k := i.val ⊆ k.val
  total i k := ((J.ord.mem i.property.2).mem_or_subset (J.ord.mem k.property.2)).imp_left
    fun h ↦ (J.ord.mem k.property.2).isTransitive _ h
  trans h g := fun _ e ↦ g (h e)
  poset i := (J.stage _ i.property.2).augmented
  pool i := apply Y i.val
  mem i := L.alphabet (J.stage _ i.property.2)
  sub i := L.shrink (J.stage _ i.property.2) J i.property.1
    (J.ord.isTransitive _ i.property.2) hj
  upper i := L.hom (J.stage _ i.property.2) J i.property.1
    (J.ord.isTransitive _ i.property.2) hj
  route {i k} h := L.hom (J.stage _ i.property.2) (J.stage _ k.property.2) i.property.1 h
    (fun _ e ↦ hj (J.ord.isTransitive _ k.property.2 e))
  upper_comp {i _} h := L.hom_comp _ _ _ i.property.1 h _ _
  route_comp {i _ _} h g := L.hom_comp _ _ _ i.property.1 h g _
  labels {i k} h := (D (J.stage _ i.property.2) (J.stage _ k.property.2)
    i.property.1 h k.property.2).map
  coherent {i k m} h g := Projection.coherent
    (D _ _ i.property.1 h k.property.2) (D _ _ k.property.1 g m.property.2)
    (D _ _ i.property.1 (fun _ e ↦ g (h e)) m.property.2)

variable (hl : ∀ i ∈ j, insert i i ∈ j) {a : Variable Y J}

/-- At a limit, a fixed input code gives a chart in the diagram of proper cuts. -/
def chart (ha : a.Realizes A) : (L.diagram J hj D).Chart a where
  entry i x t := Happens (L.result i.val j A) x.val t
  terminal i x _ he := L.terminal i.property.1 (J.ord.isTransitive _ i.property.2) hj ha x he
  step {i k} h x c he := by
    let P := D (J.stage _ i.property.2) (J.stage _ k.property.2) i.property.1 h k.property.2
    obtain ⟨H, hc⟩ := c.exists_realizes (L.alphabet (J.stage _ k.property.2))
    exact L.compose i.property.1 h k.property.2 hj ha hc x
      (((P.realizes c H hc).iff x _).mpr rfl) he
  graph i := L.result i.val j A
  code i := L.code (J.stage _ i.property.2) J ha.code.mem
  iff _ _ _ := Iff.rfl
  ind R start step := by
    let T (i) (I : C.Iter f i) (ho : o ⊆ i) (_ : i ⊆ j)
        (x : I.augmented.Generics) (t : ZFSet.{u}) := ∀ hi : i ∈ j, R ⟨i, ho, hi⟩ x t
    intro i x t ht
    refine L.induction hj ha T ⟨?_, ?_, ?_⟩ i.property.1
      (J.ord.isTransitive _ i.property.2) x ht i.property.2
    · intro i I ho h x t he hi
      exact start ⟨i, ho, hi⟩ x t he
    · intro i I ho h x t p hp hs hi
      have hn := hl i hi
      rw [← hs.1] at hn
      exact (ZFSet.mem_irrefl _ hn).elim
    intro i I ho k N h hk x t H b hb ht' he hi
    have e := ((D I N ho h hk).realizes b H hb).iff x t
    rw [← e.mp ht']
    exact step (i := ⟨i, ho, hi⟩) (j := ⟨k, fun _ e ↦ h (ho e), hk⟩)
      h x b (he.mono fun _ hy ↦ ⟨hy.1, hy.2 hk⟩)

end TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan
