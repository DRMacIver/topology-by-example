/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.IndexedEval
public import TopologyByExample.Forcing.Capture.Iteration.Pure.ProjectedLabels

/-!
# Names for the projected variables

Choose one name at the lower cut for every open graph code at the upper cut.
The internal description lets the maximum principle make the choices
simultaneously, including when the table of labels varies with the prefix generic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.GuideLink

open TransitiveModel CapturePatterns ForcingPoset.ElementName
open ForcingPoset.Name ForcingPoset.IndexedName

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {j f X T T' : ZFSet.{u}} {I : C.Iter f (insert j j)} {W : I.prev.poset.Name}
  (B : GuideLink I W X) (Z : I.prev.poset.Name)

/-- The table name is valid at every prefix generic, for every guide. -/
def Labels (I : C.Iter f (insert j j)) (W Z : I.prev.poset.Name) (T T' : ZFSet.{u}) :=
  ∀ G, ∀ hg : IsGeneric I.prev.poset G, ∃ Q : ForcingPoset (M.extend _ hg).carrier,
    GuideCover Q C.indices (W.eval hg) ∧
      ∀ k ∈ C.indices, LabelLaw Q T T' (apply (W.eval hg) k) (Z.eval hg) k

/-- A simultaneous table of choices on all upper graphs. -/
theorem choose_labels (hc : C.Sound f (insert j j)) (ht : T ∈ M.carrier)
    (ht' : T' ∈ M.carrier) (h : Labels I W Z T T') :
    ∃ R ∈ M.carrier, (∀ E ∈ graphs I.augmented T, IsName I.prev.augmented.P (apply R E)) ∧
      ∀ E ∈ graphs I.augmented T, ∀ G, ∀ hg : IsGeneric I.prev.poset G,
        ∀ H, ∀ hh : IsGeneric (C.sys.tail I.prev.mem) H,
          ∀ hx : IsGeneric I.prev.augmented (joint G H),
            B.Choice Z hg hh hx T T' E (val (joint G H) (apply R E)) := by
  let P := I.prev.augmented
  let L := prodInl I.prev.poset (C.sys.tail I.prev.mem)
  let R := prodInr I.prev.poset (C.sys.tail I.prev.mem)
  have ha := graphs_mem I.augmented ht
  have choose := witnesses% P ha [m := .const (P.checkName C.indices_mem),
    w := .const (W.map L), p := .const (P.checkName I.poset.P_mem),
    r := .const (P.checkName I.poset.le_mem),
    y := .const (P.checkName (C.tails_internal _ I.mem)),
    x := .const (P.checkName B.table.names.mem),
    d := .const (B.reader.map L), g := .const (I.prev.poset.genericName.map L),
    a := .const ((C.sys.tail I.prev.mem).genericName.map R).sUnion,
    i := .const (P.checkName I.prev.mem), t := .const (P.checkName ht),
    u := .const (P.checkName ht'), b := .const (Z.map L), e := .index P ha] in V for z =>
      SelectedLabel V m w p r y x d g a i t u b e z
  simp only [L, R, ForcingPoset.IndexedName.env_zero, ForcingPoset.IndexedName.env_succ,
    entry_const, entry_index, eval_checkName, eval_sUnion] at choose
  obtain ⟨R, hr, hn, he⟩ := choose (by
    intro E hE J hx
    obtain ⟨G, H, hg, hh, rfl⟩ := Product.exists_eq_joint hx
    obtain ⟨k, hk, hsk⟩ :=
      (pattern_of_generic (C := C) hh).value I.last_mem (ZFSet.mem_irrefl _)
    obtain ⟨Q, hQ, hl⟩ := h G hg
    obtain ⟨z, hz, hv⟩ := B.exists_choice Z hg hh hx hQ hc ht
      (ZFSet.mem_sep.mp hE).2 hk hsk (hl _ hk)
    refine ⟨z, subset_genericExtension _ hx.one_mem (trans ht' hz), ?_⟩
    simp only [eval_left hg hh hx, eval_right hg hh hx, eval_genericName]
    exact hv)
  refine ⟨R, hr, hn, fun E hE G hg H hh hx ↦ ?_⟩
  have hv := he E hE _ hx
  simp only [eval_left hg hh hx, eval_right hg hh hx, eval_genericName] at hv
  exact hv

end TopologyByExample.Forcing.CaptureIteration.Plan.GuideLink
