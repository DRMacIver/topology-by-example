/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Germs.Maps
public import TopologyByExample.Forcing.Capture.Signs.Models.LabelEvents
public import TopologyByExample.Forcing.Capture.Signs.Models.ListGraph

/-!
# The projected arrays of labels

Take the columns of the same ground relation at every earlier cut.
The resulting open graph reads exactly the projected list.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan

open TransitiveModel ForcingPoset CaptureVertices CaptureEvents Capture.Trace CaptureSmall.Germ

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {o i j f δ Y E X S A W : ZFSet.{u}} {K : C.Iter f δ} {I : C.Iter f i} {J : C.Iter f j}
  {L : LabelPlan K o Y E} {ho : o ⊆ i} {h : i ⊆ j} {hj : j ⊆ δ}

/-- The projected graph is an array of the projected variables. -/
theorem Projection.listGraph (P : L.Projection I J ho h hj) (hs : S ∈ M.carrier)
    (ha : ArrayCode J.augmented X S (apply Y j) A) {v : ZFSet.{u} → Variable Y J}
    (he : ∀ y : J.augmented.Generics, ∀ t ∈ S, ∀ n,
      (v (ZFSet.pair t (zfNat n))).eval y = seq (eval S A y.val) t n)
    (hw : W ∈ M.carrier) (eq : W = ZFSet.pairSep (L.ReadsLabel S i j A) (C.augmentedP i) S) :
    ListGraph S (fun t ↦ P.map.label (v t)) W := by
  have at_pair (t) (ht : t ∈ S) (n) (hn : n ∈ ZFSet.omega) :
      (P.map.label (v (ZFSet.pair t n))).Realizes
        (L.result i j (L.column j A (ZFSet.pair t n))) := by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    exact P.realizes _ _ (L.realizes_column ha hs ht hn (fun y ↦ he y t ht k))
  refine ⟨⟨hw, ?_, ?_⟩, ?_⟩
  · rw [eq]
    exact Filling.pairSep_subset
  · intro p q u hqp h
    rw [eq] at h ⊢
    obtain ⟨_, hu, t, ht, n, hn, z, hz, e, he⟩ := pair_mem_pairSep.mp h
    exact pair_mem_pairSep.mpr ⟨hqp.mem_left, hu, t, ht, n, hn, z, hz, e,
      (at_pair t ht n hn).code.down hqp he⟩
  intro x u hu
  rw [eq]
  constructor
  · rintro ⟨p, hp, hh⟩
    obtain ⟨_, _, t, ht, n, hn, z, hz, e, he⟩ := pair_mem_pairSep.mp hh
    exact ⟨t, ht, n, hn, z, hz, e, ((at_pair t ht n hn).iff x z).mp ⟨_, hp, he⟩⟩
  rintro ⟨t, ht, n, hn, z, hz, e, he⟩
  obtain ⟨p, hp, hh⟩ := ((at_pair t ht n hn).iff x z).mpr he
  exact ⟨p, hp, pair_mem_pairSep.mpr ⟨x.property.subset hp, hu,
    t, ht, n, hn, z, hz, e, hh⟩⟩

end TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan
