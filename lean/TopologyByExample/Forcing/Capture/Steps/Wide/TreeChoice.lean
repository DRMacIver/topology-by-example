/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Alternative
public import TopologyByExample.Forcing.Capture.Steps.Branch.Presented
public import TopologyByExample.Forcing.Capture.Steps.Branch.Requests
public import TopologyByExample.Forcing.Capture.Steps.Wide.OrdersLift

/-!
# Serving a tree request by a tree or a positive cone

The choice is made inside the intermediate model. A tree can serve its
own request when it preserves the positive traces. Otherwise a positive
cone witnesses failure of the chain condition for the tree. A successful
test supplies guides and discharges the very same request in either case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CaptureTraces CaptureFrame CaptureBranch
open TreePoset (Uniform)

/-- Either keep the trace chain condition and use the tree, or destroy
the chain condition of the tree with a positive cone. -/
def TreeChoice (V : Set ZFSet.{u}) [TransitiveModel V] (X S B C K T W : ZFSet.{u}) : Prop :=
  ∃ π ∈ V, π = effective V (aleph1In V) T ∧
    ((Keeps V (regions V (aleph1In V) π) (nodes (aleph1In V)) X ∧
      Formula.Presents V (aleph1In V) π S B C K W) ∨
      ConeTest V X S B C K (regions V (aleph1In V) π) W)

theorem uniform_treeChoice : Uniform.{u} fun V _ ρ ↦
    TreeChoice V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) := by
  unfold TreeChoice nodes
  uform_auto [Formula.system, uniform_keeps, Formula.conditions, Formula.presents, uniform_coneTest]

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : CTM.{u}}
  {X S C K T W : ZFSet.{u}}

/-- Tree requests always have witnesses. -/
theorem treeChoice_exists (hv : M ⊆ V.carrier) (hb : Base V.carrier X S)
    (hf : Full V.carrier X) (hc : CHIn V.carrier) (hl : Localizes M V.carrier X)
    (hs : CaptureFormula.Scales M C K) (T : ZFSet.{u}) :
    ∃ W ∈ V.carrier, TreeChoice V.carrier X S (tests V.carrier X S) C K T W := by
  let J := effective_tall (V := V.carrier) (X := T) rfl
  rcases alternative J.ccc hb.mem_X hf.ccc (fun _ hg ↦ J.fixed hg) with h | ⟨n, D, h⟩
  · have F := hb.frame hf.sections
    obtain ⟨W, hw, hp⟩ := J.exists_presentation hv hs F (hb.stored hc)
      (Capture.Trace.ordinary_lists hv F (hb.localizes hv hl))
    exact ⟨W, hw, _, J.levels.mem, rfl, .inl ⟨(keeps_iff J.sets hb.mem_X).mpr h, hp⟩⟩
  obtain ⟨W, hw, hp⟩ := coneTest_exists hv hb hf hc hl hs J.sets D h
  exact ⟨W, hw, _, J.levels.mem, rfl, .inr hp⟩

private theorem present_tree {π : ZFSet.{u}} (hv : M ⊆ V.carrier)
    (hb : Base V.carrier X S) (hf : Full V.carrier X) (hs : CaptureFormula.Scales M C K)
    (J : Tall V.carrier (aleph1In V.carrier) π)
    (hk : Keeps V.carrier J.poset.P J.poset.one X)
    (hp : Formula.Presents V.carrier (aleph1In V.carrier) π S (tests V.carrier X S) C K W) :
    Guides M V X S W J.poset := by
  obtain ⟨U, hu, rfl, p, l, r⟩ :=
    (Formula.presents_iff hv hs (hb.algebra hf.sections) aleph1In_mem).mp hp
  exact .tree (p.data J rfl) r p l ((keeps_iff J.sets hb.mem_X).mp hk)

/-- Read off both the preservation data and the effect on the requested tree. -/
theorem TreeChoice.read (hv : M ⊆ V.carrier) (hb : Base V.carrier X S)
    (hf : Full V.carrier X) (hc : CHIn V.carrier) (hl : Localizes M V.carrier X)
    (hs : CaptureFormula.Scales M C K) (hw : W ∈ V.carrier)
    (h : TreeChoice V.carrier X S (tests V.carrier X S) C K T W) :
    ∃ Q : ForcingPoset V.carrier, Guides M V X S W Q ∧
      ∀ G, ∀ hg : IsGeneric Q G, Resolved V.carrier (V.extend _ hg).carrier T := by
  let J := effective_tall (V := V.carrier) (X := T) rfl
  obtain ⟨π, -, rfl, h⟩ := h
  rcases h with ⟨hk, hp⟩ | h
  · exact ⟨J.poset, present_tree hv hb hf hs J hk hp, fun G hg ↦
      .inl ⟨G, hg, genericSet_mem_genericExtension _ hg.toIsFilter⟩⟩
  obtain ⟨n, D, hp, ha⟩ := h.read hv hb hf hc hl hs J.sets hw
  exact ⟨D.poset, .cone D hp, fun G hg ↦ .inr (ha G hg)⟩

end TopologyByExample.Forcing.CaptureWide
