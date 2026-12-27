/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Equality
public import TopologyByExample.Forcing.Capture.Signs.Letters.AssignedFamilies
public import TopologyByExample.Forcing.Capture.Iteration.Pure.SuccessorGerms
public import TopologyByExample.Forcing.Model.Elements

/-!
# Projected labels at a prescribed pattern

The label computation can be applied at an assignment that also records
coordinates before the cut. Only the old restrictions to the suffix
are visible in the generic filter and in the final readings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan

open TransitiveModel CapturePatterns ForcingPoset

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {G : Set ZFSet.{u}}
  {j f Y s k T T' : ZFSet.{u}} {I : C.Iter f (insert j j)} {W Z : I.prev.poset.Name}

/-- The total assignment records exactly the part visible on any later suffix. -/
theorem follows_total_tail {i : ZFSet.{u}} {hi : i ∈ M.carrier} (hj : j ∈ M.carrier)
    (h : i ⊆ j) (hh : IsGeneric (C.sys.tail hi) (C.follows i s)) :
    C.follows j (System.total hh) = C.follows j s := by
  ext p
  refine and_congr_right fun hp ↦ ⟨?_, fun hps ↦ System.sub_total hh ⟨?_, hps⟩⟩
  · intro ht z hz
    obtain ⟨w, hw, hw'⟩ := System.mem_total.mp (ht hz)
    exact hw.2 hw'
  exact System.mono (sdiff_mem C.sys.coords hi)
    (interval_sub h (fun _ h ↦ h : C.κ ⊆ C.κ)) (show _ ∈ (C.sys.tail hj).P from hp)

namespace GuideLink

variable {B : GuideLink I W Y} {ha : Answers I.prev I}
  {K : GermMap (ha.pureHom (subset_insert_self _)) T T'}
  (p : B.Selects Z K) (hg : IsGeneric I.prev.poset G)
  {Q : ForcingPoset (M.extend _ hg).carrier} (hQ : GuideCover Q C.indices (W.eval hg))
  (hc : C.Sound f (insert j j)) (hs : C.Pattern j s)

include p

/-- Read any upper name in the last forcing, with the actual projected label. -/
theorem Selects.at_pattern (ht : T ∈ M.carrier) (hk : ZFSet.pair j k ∈ s)
    (hl : LabelLaw Q T T' (apply (W.eval hg) k) (Z.eval hg) k)
    (a : I.augmented.ElementName T) :
    ∃ b : Q.ElementName T, (∀ x, b.eval x = a.eval (B.assignedPoint hg hQ hc hs x)) ∧
      ∃ F, b.Realizes F ∧ LabelAt (Z.eval hg) k F
        ((K.label a).eval (hs.point (hc.cut (subset_insert_self _)) ⟨G, hg⟩)) := by
  have hx := hs.joint (hc.cut (subset_insert_self _)) hg
  have hh : IsGeneric (C.sys.tail I.prev.mem) (C.follows j s) := by
    have h := (prod_generic_split hx).2.1
    rwa [preimage_right hg hx] at h
  have hsk : ZFSet.pair j k ∈ System.total hh := by
    obtain ⟨k', -, he⟩ :=
      (pattern_of_generic (C := C) hh).value I.last_mem (ZFSet.mem_irrefl _)
    obtain ⟨_, hu, hu'⟩ := System.mem_total.mp he
    exact (hs.fn.2 _ _ _ (hu.2 hu') hk) ▸ he
  obtain ⟨E, he⟩ := a.exists_realizes ht
  obtain ⟨b, hr⟩ := B.read_variable hg hQ hc hs ht ((ElementName.graph_iff ht).mpr ⟨_, he⟩)
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  obtain ⟨F, hf⟩ := b.exists_realizes (hv ht)
  refine ⟨b, fun x ↦ (hr x _).mp ((he.iff (B.assignedPoint hg hQ hc hs x) _).mpr rfl),
    _, hf, p.label_at ht hg hh hx hQ hsk hl he hf ?_⟩
  intro x t
  unfold assigned
  rw [follows_total_tail I.mem (subset_insert_self _) hh]
  exact hr x t

end GuideLink

end TopologyByExample.Forcing.CaptureIteration.Plan
