/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Labels
import Mathlib.Topology.DenseEmbedding
import Mathlib.Topology.Connected.Clopen
import Mathlib.Tactic.FunProp

/-!
# Homotopies preserve almost all exceptional fibres

Label each point by the current time and the entire projected
trajectory, using a countable dense set of times. At a saturated
site every trajectory visiting the fibre has a companion with
the same projection but a different fibre coordinate. The set
of times spent on that fibre is therefore open as well as closed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

variable {E : Set ℝ} {P M : Type*} [TopologicalSpace P] [TopologicalSpace M]
  [CompactSpace P] [T2Space P] [ConnectedSpace P] [SecondCountableTopology P]
  [PseudocompactSpace M]

/-- Select a distinct value on the same exceptional fibre. -/
private theorem companion {p : Space E} {x : E} (h : Over p x) :
    ∃ q, Over q x ∧ z x q ≠ z x p := by
  by_cases hz : z x p = 0
  · obtain ⟨q, hq, hv⟩ := h.exists_value 1 (by simp)
    exact ⟨q, hq, hv.trans_ne (hz.symm ▸ one_ne_zero)⟩
  obtain ⟨q, hq, hv⟩ := h.exists_value 0 (by simp)
  exact ⟨q, hq, hv.trans_ne (Ne.symm hz)⟩

/-- No trajectory may enter or leave an exceptional fibre outside
a common countable set of sites. The parameter space can be any
second countable compact Hausdorff continuum. -/
theorem Thin.stability (h : Thin E) {H : P × M → Space E} (hc : Continuous H) :
    ∃ C : Set E, C.Countable ∧ ∀ x ∉ C, ∀ (m : M) (s t : P),
      Over (H (s, m)) x → Over (H (t, m)) x := by
  let F (m : M) (s : P) := base (H (s, m))
  have hf (m : M) : Continuous (F m) :=
    continuous_base.comp (hc.comp (continuous_id.prodMk continuous_const))
  let g (a : P × M) := (a.1, F a.2 ∘ denseSeq P)
  have hg : Continuous g :=
    continuous_fst.prodMk (continuous_pi fun _ ↦
      continuous_base.comp (hc.comp (continuous_const.prodMk continuous_snd)))
  have : PseudocompactSpace (P × M) := PseudocompactSpace.prod_of_compactSpace_left
  obtain ⟨C, hC, hfull⟩ := h.labelled hc hg
  refine ⟨C, hC, fun x hx m s r hs ↦ ?_⟩
  let V := {a | Over (H (a, m)) x}
  have cm (n : M) : Continuous fun a ↦ H (a, n) :=
    hc.comp (continuous_id.prodMk continuous_const)
  have hv : IsClosed V :=
    (isClosed_eq (continuous_t.comp (cm m)) continuous_const).inter
      (isClosed_eq (continuous_v.comp (cm m)) continuous_const)
  have ho : IsOpen V := by
    refine isOpen_iff_mem_nhds.mpr fun a ha ↦ ?_
    obtain ⟨q, hq, hne⟩ := companion ha
    obtain ⟨⟨b, n⟩, hn, he⟩ := hfull x hx (a, m) ha q hq
    obtain ⟨rfl, htraj⟩ := Prod.mk.inj he
    have heq := (denseRange_denseSeq P).equalizer (hf n) (hf m) htraj
    have hdiff := (isOpen_ne_fun ((continuous_z x).comp (cm n))
      ((continuous_z x).comp (cm m))).mem_nhds
      (show z x (H (b, n)) ≠ z x (H (b, m)) by rw [hn]; exact hne)
    refine mem_of_superset hdiff fun t ht ↦ ?_
    by_contra hh
    exact ht (determined (congrFun heq t).symm hh).symm
  have he := (show IsClopen V from ⟨hv, ho⟩).eq_univ ⟨s, hs⟩
  exact show r ∈ V from he.symm ▸ mem_univ r

end TopologyByExample.LuzinResolution
