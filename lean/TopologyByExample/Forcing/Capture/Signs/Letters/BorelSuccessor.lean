/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Letters.AssignedFamilies
public import TopologyByExample.Forcing.Capture.Iteration.Basic.BorelLabels
public import TopologyByExample.Forcing.Capture.Iteration.Pure.SuccessorGerms
public import TopologyByExample.Forcing.Model.Elements

/-!
# Borel families of variables across one guided step

Read the whole input graph in the last forcing. Its projected value is
known at every member of the family by the pointwise label computation.
The local measurability hypothesis then supplies a single test in the
prefix extension for all of these values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureEvents CapturePatterns CaptureFrame CaptureTraces ForcingPoset

variable {M : CTM.{u}}

/-- The product extension contains the extension by the left factor. -/
theorem CapturePatterns.left_sub {P Q : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
    (hg : IsGeneric P G) (hh : IsGeneric Q H) (hx : IsGeneric (prodPoset P Q) (joint G H)) :
    (M.extend _ hg).carrier ⊆ (M.extend _ hx).carrier := by
  rintro t ⟨τ, hm, hn, rfl⟩
  let b : P.Name := ⟨τ, hm, hn⟩
  change b.eval hg ∈ (M.extend _ hx).carrier
  rw [← eval_left hg hh hx b]
  exact (b.map (prodInl _ _)).mem_extend hx

namespace CaptureIteration.Plan.GuideLink

variable {wide : Bool} {C : Plan M.carrier wide} {j f X Y S T T' : ZFSet.{u}}
  {I : C.Iter f (insert j j)} {W Z : I.prev.poset.Name}
  {B : GuideLink I W Y} {ha : Answers I.prev I}
  {K : GermMap (ha.pureHom (subset_insert_self _)) T T'}

/-- Local Borel labelling for every possible guide suffices at a successor. -/
theorem Selects.borelVariables (p : B.Selects Z K) (h : Base M.carrier X S)
    (hs : Sections M.carrier X) (hc : C.Sound f (insert j j))
    (ht : T ∈ M.carrier) (hsub : T ⊆ S)
    (hl : ∀ G, ∀ hg : IsGeneric I.prev.poset G, ∃ Q : ForcingPoset (M.extend _ hg).carrier,
      GuideCover Q C.indices (W.eval hg) ∧ ∀ k ∈ C.indices,
        LabelLaw Q T T' (apply (W.eval hg) k) (Z.eval hg) k ∧
          BorelLabels Q X S T T' (Z.eval hg) k) : BorelVariables X S K := by
  rintro v ⟨A, hA, hv⟩ hb ⟨J, hx⟩
  obtain ⟨G, H, hg, hh, rfl⟩ := split_generic hx
  obtain ⟨Q, hQ, ha⟩ := hl G hg
  have hpat := pattern_of_generic (C := C) hh
  obtain ⟨k, hk, hsk⟩ := hpat.value I.last_mem (ZFSet.mem_irrefl _)
  obtain ⟨b, ⟨F, hf, hw⟩, hb', hr⟩ := B.read_variables hg hQ hc hpat h hs ht hsub hA hv hb
  let x : I.prev.augmented.Generics := ⟨_, hx⟩
  obtain ⟨g, hmem, he⟩ := (ha k hk).2 b F hf hw hb' (fun t ↦ (K.label (v t)).eval x)
    fun t ht' ↦ ⟨(K.label (v t)).mem x, p.label_at ht hg hh hx hQ hsk (ha k hk).1
      (hv _ ht') (hw _ ht') (hr _ ht')⟩
  have hm : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  exact ⟨g, (h.lift hm).tests_mono (left_sub hg hh hx) hmem, he⟩

end CaptureIteration.Plan.GuideLink

end TopologyByExample.Forcing
