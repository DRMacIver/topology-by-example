/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.ChooseLabels
public import TopologyByExample.Forcing.Capture.Frame.Events.NameGermMap
public import TopologyByExample.Forcing.Model.Elements

/-!
# Projecting germs across a guided successor

Choose lower names for all upper graph codes at once. The guide law and
the formula for pure projection prove the germ equations, hence also
independence from the graph presentation and the choice of a total slice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.GuideLink

open TransitiveModel CapturePatterns ForcingPoset ForcingPoset.ElementName

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {j f X T T' : ZFSet.{u}} {I : C.Iter f (insert j j)} {W : I.prev.poset.Name}
  (B : GuideLink I W X) (Z : I.prev.poset.Name) {ha : Answers I.prev I}

/-- Every graph of every name is sent to a label computed in the prefix. -/
def Selects (K : GermMap (ha.pureHom (subset_insert_self _)) T T') :=
  ∀ (a : I.augmented.ElementName T) E, a.Realizes E →
    ∀ G, ∀ hg : IsGeneric I.prev.poset G,
      ∀ H, ∀ hh : IsGeneric (C.sys.tail I.prev.mem) H,
        ∀ hx : IsGeneric I.prev.augmented (joint G H),
          B.Choice Z hg hh hx T T' E ((K.label a).eval ⟨_, hx⟩)

/-- A uniform guide table yields a represented map of germs at a successor. -/
theorem germMap (ha : Answers I.prev I) (hc : C.Sound f (insert j j)) (ht : T ∈ M.carrier)
    (ht' : T' ∈ M.carrier) (h : Labels I W Z T T') :
    ∃ K : GermMap (ha.pureHom (subset_insert_self _)) T T', (∃ D ∈ M.carrier, K.Represents D) ∧
      B.Selects Z K := by
  obtain ⟨R, hr, hn, he⟩ := B.choose_labels Z hc ht ht' h
  have hm (A) (hA : A ∈ graphs I.augmented T) (x : I.prev.augmented.Generics) :
      val x.val (apply R A) ∈ T' := by
    obtain ⟨J, hx⟩ := x
    obtain ⟨G, H, hg, hh, rfl⟩ := Product.exists_eq_joint hx
    exact (he A hA G hg H hh hx).1
  have local_at (a : I.augmented.ElementName T) A (hA : a.Realizes A)
      {G} (hg : IsGeneric I.prev.poset G) {H} (hh : IsGeneric (C.sys.tail I.prev.mem) H)
      (hx : IsGeneric I.prev.augmented (joint G H))
      {Q : ForcingPoset (M.extend _ hg).carrier} (hQ : GuideCover Q C.indices (W.eval hg))
      {k} (hsk : ZFSet.pair j k ∈ System.total hh) :
      B.LocalLabel Z hg hh hQ T T' A k (val (joint G H) (apply R A)) :=
    B.local_of_choice Z hg hh hx hQ hsk ht ((graph_iff ht).mpr ⟨a, hA⟩)
      (he A ((mem_graphs ht).mpr ⟨a, hA⟩) G hg H hh hx)
  obtain ⟨K, hd, hv⟩ := GermMap.of_names (f := ha.pureHom (subset_insert_self _)) ht ht' hr hn hm
      (by
        rintro a b A D hA hD ⟨J, hx⟩
        obtain ⟨G, H, hg, hh, rfl⟩ := Product.exists_eq_joint hx
        obtain ⟨k, hk, hsk⟩ :=
          (pattern_of_generic (C := C) hh).value I.last_mem (ZFSet.mem_irrefl _)
        obtain ⟨Q, hQ, hl⟩ := h G hg
        exact (LocalLabel.eq_iff hx (hl _ hk) (local_at a A hA hg hh hx hQ hsk)
          (local_at b D hD hg hh hx hQ hsk) ha hc hk hsk ht hA hD).trans
            (a.eventually_eq b (hx.point.comp (ha.pureHom (subset_insert_self _)))).symm)
      (by
        rintro a A hA t hv ⟨J, hx⟩
        obtain ⟨G, H, hg, hh, rfl⟩ := Product.exists_eq_joint hx
        obtain ⟨k, hk, hsk⟩ :=
          (pattern_of_generic (C := C) hh).value I.last_mem (ZFSet.mem_irrefl _)
        obtain ⟨Q, hQ, hl⟩ := h G hg
        exact LocalLabel.fixed (hl _ hk) (local_at a A hA hg hh hx hQ hsk) hA hv)
  refine ⟨K, hd, fun a E hE G hg H hh hx ↦ ?_⟩
  rw [hv a E hE]
  exact he E ((mem_graphs ht).mpr ⟨a, hE⟩) G hg H hh hx

variable {B Z} {K : GermMap (ha.pureHom (subset_insert_self _)) T T'}

/-- A variable read jointly with others at the last step receives the
same label as the one used to define the map. -/
theorem Selects.label_at (h : B.Selects Z K) (ht : T ∈ M.carrier)
    {G} (hg : IsGeneric I.prev.poset G) {H} (hh : IsGeneric (C.sys.tail I.prev.mem) H)
    (hx : IsGeneric I.prev.augmented (joint G H))
    {Q : ForcingPoset (M.extend _ hg).carrier} (hQ : GuideCover Q C.indices (W.eval hg))
    {k} (hsk : ZFSet.pair j k ∈ System.total hh)
    (hl : LabelLaw Q T T' (apply (W.eval hg) k) (Z.eval hg) k)
    {a : I.augmented.ElementName T} {E F : ZFSet.{u}} (hE : a.Realizes E)
    {b : Q.ElementName T} (hF : b.Realizes F) (hr : B.Reads hg hQ (System.total hh) E b) :
    LabelAt (Z.eval hg) k F ((K.label a).eval ⟨_, hx⟩) :=
  LocalLabel.at_graph hl (B.local_of_choice Z hg hh hx hQ hsk ht
    ((graph_iff ht).mpr ⟨a, hE⟩) (h a E hE G hg H hh hx)) hF hr

end TopologyByExample.Forcing.CaptureIteration.Plan.GuideLink
