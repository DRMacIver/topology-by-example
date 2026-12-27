/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinMetric
public import TopologyByExample.Spaces.IncidentTwinJoint

/-!
# Separable weakly continuously Urysohn spaces

A countable dense set in the deleted square already supplies a
separating family of real functions, giving a separable compression.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.UrysohnSeparators

open Set Topology TopologicalSpace

variable {X : Type*} [TopologicalSpace X]

theorem Weak.compression [SeparableSpace X] (h : Weak X) : SeparableCompression X := by
  obtain ⟨ht, f, hf, he⟩ := h
  have ho : IsOpen {p : X × X | p.1 ≠ p.2} := isClosed_diagonal.isOpen_compl
  have := ho.isOpenEmbedding_subtypeVal.separableSpace
  obtain ⟨D, hd, hs⟩ := exists_countable_dense (Pairs X)
  have := hd.to_subtype
  let g := fun x : X ↦ fun d : D ↦ f (d.val, x)
  have hg : Continuous g := continuous_pi fun _ ↦
    hf.comp (continuous_const.prodMk continuous_id)
  apply SeparableCompression.of_injection hg
  intro x y hxy
  by_contra hn
  let p : Pairs X := ⟨(x, y), hn⟩
  have hc : IsClosed {q : Pairs X | f (q, x) = f (q, y)} :=
    isClosed_eq (hf.comp (continuous_id.prodMk continuous_const))
      (hf.comp (continuous_id.prodMk continuous_const))
  have hh : f (p, x) = f (p, y) :=
    closure_minimal (fun q hq ↦ congrFun hxy ⟨q, hq⟩) hc (hs p)
  exact zero_ne_one ((he p).1.symm.trans (hh.trans (he p).2))

theorem Weak.strong [SeparableSpace X] (h : Weak X) : Strong X := by
  refine strong_of_submetrizable ?_
  constructor
  obtain ⟨t, ht, hm, -⟩ := h.compression.exists_topology
  exact ⟨t, ht, hm⟩

end TopologyByExample.UrysohnSeparators
