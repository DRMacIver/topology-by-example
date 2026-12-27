/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.GermTables
public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.StationSigns
public import TopologyByExample.Forcing.Capture.Signs.Steps.Fan.LabelInduction
public import TopologyByExample.Forcing.Capture.Steps.Fan.StemFilter

/-!
# Comparing fan labels

First compare a computed label with a constant, then compare two
derivations. At an internal node the two comparisons agree on a
filter set of children. A comparison at a leaf follows from the
directedness of trees with that stem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFan.Labelling

open TransitiveModel

open CaptureIteration CaptureEvents Capture.Trace CaptureSmall CaptureSmall.Germ Filter

open CaptureRank LabelRule

variable {M : CTM.{u}} {F : System M.carrier} {S X B T : ZFSet.{u}}
  {E A s t y z f x C : ZFSet.{u}} (p : Labelling F S X B T)

variable {a b : F.poset.ElementName T} {D : ZFSet.{u}}

private theorem atStem_const (hs : s ∈ finSeqs ZFSet.omega) (hz : z ∈ M.carrier) :
    (F.AtStem s fun x ↦ a.eval x = z) ↔
      Large (F.fan s) fun k ↦ F.AtStem (snoc s k) fun x ↦ a.eval x = z :=
  System.atStem_children (a := a.name.equal (F.poset.checkName hz)) hs fun x ↦
    (a.name.point_equal _ x.property).trans (by rw [ForcingPoset.Name.eval_checkName]; rfl)

include p in
private theorem atStem_leaf (ha : a.Realizes E) (hy : y ∈ T) (hv : Value F (At E) s y) :
    F.AtStem s fun x ↦ a.eval x = y :=
  (System.atStem_event ha.code (trans p.alphabet hy)
    (fun x ↦ (ha.iff x y).symm)).mpr hv

/-- A label agrees with an incoming letter exactly for a pure decision of that letter. -/
theorem constant_iff (ha : a.Realizes E) (h : p.Computes E s y) (hz : z ∈ T) :
    y = z ↔ F.AtStem s fun x ↦ a.eval x = z := by
  refine p.induct ha.code.mem (fun u t ↦ t = z ↔ F.AtStem u fun x ↦ a.eval x = z) ?_ ?_ s y h
  · intro u hu t ht hv
    have hh := (System.atStem_iff hu).mp (p.atStem_leaf ha ht hv)
    rw [System.atStem_iff hu]
    refine ⟨fun he ↦ he ▸ hh, fun hc ↦ ?_⟩
    obtain ⟨_, hx, hy⟩ := (hh.and hc).exists
    exact hx.symm.trans hy
  intro u hu t ht _ f hf x hx hl hh
  have hfresh : ¬ HasTag (p.node u hu).k z := by rw [p.tag]; exact p.fresh _ hu _ hz
  rw [(p.node u hu).label_const_iff hf hx ht (p.sub hz) hl hfresh,
    atStem_const hu (trans p.alphabet hz), ← p.children_iff hu]
  exact eventually_congr (hh.mono fun _ h ↦ h.2)

private theorem compare_leaf (hs : s ∈ finSeqs ZFSet.omega) (ha : a.Realizes E)
    (hy : y ∈ T) (hv : Value F (At E) s y) (hb : b.Realizes D) (hz : p.Computes D s z) :
    y = z ↔ F.AtStem s fun x ↦ a.eval x = b.eval x := by
  have hh := (System.atStem_iff hs).mp (p.atStem_leaf ha hy hv)
  rw [eq_comm, p.constant_iff hb hz hy, System.atStem_iff hs, System.atStem_iff hs]
  exact eventually_congr (hh.mono fun _ h ↦ by rw [h, eq_comm])

/-- The comparison is independent of the choices of presentations and arrays. -/
theorem eq_iff (ha : a.Realizes E) (hb : b.Realizes D)
    (hy : p.Computes E s y) (hz : p.Computes D s z) :
    y = z ↔ F.AtStem s fun x ↦ a.eval x = b.eval x := by
  refine p.induct ha.code.mem (fun u t ↦ ∀ v, p.Computes D u v →
    (t = v ↔ F.AtStem u fun x ↦ a.eval x = b.eval x)) ?_ ?_ s y hy z hz
  · exact fun _ hu _ ht hv _ h ↦ p.compare_leaf hu ha ht hv hb h
  intro u hu t ht hcomp f hf x hx hl hh v hv
  obtain ⟨A, hA⟩ := p.graph hb.code.mem
  have hv' := hA.holds_iff.mp hv
  obtain ⟨C, -, hc, he⟩ := hA.cases hv'
  rcases (p.step_iff hu).mp he with ⟨hvT, h⟩ | ⟨g, hg, w, hw, hk, hd⟩
  · rw [eq_comm, p.compare_leaf hu hb hvT h ha hcomp,
      System.atStem_iff hu, System.atStem_iff hu]
    exact eventually_congr (Eventually.of_forall fun _ ↦ eq_comm)
  have hgc := hd.mono fun _ h ↦ hA.holds_iff.mpr (hc h)
  have hfc := hh.mono fun _ h ↦ p.fresh_child ha.code.mem hu h.1
  have hvS := (ZFSet.pair_mem_prod.mp (hA.sub hv')).2
  rw [(p.node u hu).label_eq_iff hf hg hx hw ht hvS hl hk hfc
      (hgc.mono fun _ h ↦ p.fresh_child hb.code.mem hu h)]
  change _ ↔ F.AtStem u fun x ↦ a.name.eval x.property = b.name.eval x.property
  rw [System.atStem_equal hu, ← p.children_iff hu]
  exact eventually_congr ((hh.and hgc).mono fun _ h ↦ h.1.2 _ h.2)

/-- In particular the label of a name at a stem is unique. -/
theorem unique (ha : a.Realizes E) (hy : p.Computes E s y) (hz : p.Computes E s z) :
    y = z := by
  rw [p.eq_iff ha ha hy hz, System.atStem_iff (p.parts ha.code.mem hy).1]
  exact Eventually.of_forall fun _ ↦ rfl

end TopologyByExample.Forcing.CaptureFan.Labelling
