/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.JointNames
public import TopologyByExample.Forcing.Capture.Iteration.Pure.LabelSelection
public import TopologyByExample.Forcing.Model.Elements

/-!
# Suffix choices and guide labels

An answer chosen using a frozen suffix is valid for any equivalent
reading of the variable in the final forcing. This permits later use of
a joint Borel reading even when the graph used for the original choice
was selected separately for each input.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.GuideLink

open TransitiveModel CapturePatterns ForcingPoset.ElementName

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {G H : Set ZFSet.{u}}
  {j f X T T' E F k z : ZFSet.{u}} {I : C.Iter f (insert j j)} {W : I.prev.poset.Name}
  (B : GuideLink I W X) (Z : I.prev.poset.Name) (hg : IsGeneric I.prev.poset G)
  (hh : IsGeneric (C.sys.tail I.prev.mem) H)
  (hx : IsGeneric I.prev.augmented (joint G H))
  {Q : ForcingPoset (M.extend _ hg).carrier} (hQ : GuideCover Q C.indices (W.eval hg))

/-- An internal answer calculated at the given product generic. -/
def Choice (T T' E z : ZFSet.{u}) :=
  SelectedLabel (M.extend _ hx).carrier C.indices (W.eval hg) I.poset.P I.poset.le
    (C.tails (insert j j)) X (B.reader.eval hg) (genericSet I.prev.poset G)
    (System.total hh) j T T' (Z.eval hg) E z

/-- A label coming from some graph of the name read at the given assignment. -/
def LocalLabel (T T' E k z : ZFSet.{u}) :=
  z ∈ T' ∧ ∃ a : Q.ElementName T, B.Reads hg hQ (System.total hh) E a ∧
    ∃ F, a.Realizes F ∧ LabelAt (Z.eval hg) k F z

/-- Any internal answer admits a local reading at the actual guide index. -/
theorem local_of_choice (hk : ZFSet.pair j k ∈ System.total hh)
    (ht : T ∈ M.carrier) (he : Graph I.augmented T E)
    (h : B.Choice Z hg hh hx T T' E z) : B.LocalLabel Z hg hh hQ T T' E k z := by
  obtain ⟨hz, i, -, hi, y, hy, hys, hd, F, -, hf, ha⟩ := h
  obtain rfl := (System.total_function hh).2 _ _ _ hk hi
  obtain rfl := (B.lastGraph_iff hg hQ).mp hf
  obtain ⟨a, hr, hv⟩ := B.read_slice hg hQ (pattern_of_generic hh) ht he hy hys hd
  exact ⟨hz, a, hv, _, hr, ha⟩

include hQ in
/-- The totality of the label table gives an answer in the product extension. -/
theorem exists_choice (hc : C.Sound f (insert j j)) (ht : T ∈ M.carrier)
    (he : Graph I.augmented T E) (hk : k ∈ C.indices)
    (hsk : ZFSet.pair j k ∈ System.total hh)
    (hl : LabelLaw Q T T' (apply (W.eval hg) k) (Z.eval hg) k) :
    ∃ z ∈ T', B.Choice Z hg hh hx T T' E z := by
  have hs := pattern_of_generic (C := C) hh
  obtain ⟨y, hy, hys, hd⟩ := I.total_slice (hs.tail I.prev.mem I.mem (subset_insert_self _)) hc he
  obtain ⟨a, hr, -⟩ := B.read_slice hg hQ hs ht he hy hys hd
  obtain ⟨z, hz, ha⟩ := hl.total a _ hr
  have hv : (M.extend _ hg).carrier ⊆ (M.extend _ hx).carrier := by
    rintro t ⟨τ, hm, hn, rfl⟩
    let b : I.prev.poset.Name := ⟨τ, hm, hn⟩
    change b.eval hg ∈ (M.extend _ hx).carrier
    rw [← eval_left hg hh hx b]
    exact (b.map (prodInl _ _)).mem_extend hx
  exact ⟨_, hz, hz, _, hk, hsk, y, hy, hys, hd, _, hv hr.code.mem,
    (B.lastGraph_iff hg hQ).mpr rfl, ha⟩

namespace LocalLabel

variable {B Z hg hh hQ}
  (hl : LabelLaw Q T T' (apply (W.eval hg) k) (Z.eval hg) k)

include hl

/-- Use any other reading of the same variable in place of the chosen one. -/
theorem at_graph (h : B.LocalLabel Z hg hh hQ T T' E k z)
    {b : Q.ElementName T} (hb : b.Realizes F) (hr : B.Reads hg hQ (System.total hh) E b) :
    LabelAt (Z.eval hg) k F z := by
  obtain ⟨hz, a, he, A, ha, hw⟩ := h
  obtain ⟨p, hp, -⟩ := (hl.eq a a A A ha ha z hz hw z hz hw).mp rfl
  obtain ⟨u, hu, h'⟩ := hl.total b F hb
  have e := (hl.eq a b A F ha hb z hz hw u hu h').mpr
    ⟨p, hp, fun x _ ↦ (he x _).mp ((hr x _).mpr rfl)⟩
  exact e ▸ h'

theorem fixed (h : B.LocalLabel Z hg hh hQ T T' E k z)
    {a : I.augmented.ElementName T} (ha : a.Realizes E)
    {t} (ht : ∀ x, a.eval x = t) : z = t := by
  obtain ⟨hz, b, hr, _, hb, hw⟩ := h
  exact hl.fixed b _ hb z hz hw t (Reads.fixed B hg hQ (pattern_of_generic hh) ha hr ht)

theorem eq_iff {w} (h : B.LocalLabel Z hg hh hQ T T' E k z)
    (h' : B.LocalLabel Z hg hh hQ T T' F k w)
    (ha : Answers I.prev I) (hc : C.Sound f (insert j j))
    (hk : k ∈ C.indices) (hsk : ZFSet.pair j k ∈ System.total hh) (ht : T ∈ M.carrier)
    {a b : I.augmented.ElementName T} (ha' : a.Realizes E) (hb : b.Realizes F) :
    z = w ↔ hx.point (ha.pureHom (subset_insert_self _) (a.name.equal b.name)) := by
  obtain ⟨hz, c, hr, _, hc', hw⟩ := h
  obtain ⟨hw', d, hr', _, hd', hu⟩ := h'
  exact (hl.eq c d _ _ hc' hd' _ hz hw _ hw' hu).trans
    (Reads.point_equal B hg hQ ha hc hh hx hk hsk ht ha' hb hr hr').symm

end LocalLabel

end TopologyByExample.Forcing.CaptureIteration.Plan.GuideLink
