/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.SigmaLabels
import all TopologyByExample.Theorems.LuzinResolution.Stability
import Mathlib.Topology.DenseEmbedding
import Mathlib.Topology.Connected.Clopen

/-!
# Nullhomotopies on Lindelöf Σ spaces

The compact cover controls all trajectories at once. Stability holds
even with noncompact connected separable metric parameter spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

variable {E : Set ℝ} {P M : Type*} [TopologicalSpace P] [TopologicalSpace M]

/-- A family indexed by a connected separable metrizable space
preserves membership in almost every exceptional fibre. -/
theorem Thin.sigma_stable [T3Space P] [ConnectedSpace P] [SecondCountableTopology P]
    (h : Thin E) (hs : LindelofSigma M) {H : P × M → Space E} (hc : Continuous H) :
    ∃ C : Set E, C.Countable ∧ ∀ x ∉ C, ∀ (m : M) (s t : P),
      Over (H (s, m)) x → Over (H (t, m)) x := by
  have : CountableNetwork P :=
    ⟨_, countable_countableBasis _, (IsKNetwork.of_basis (isBasis_countableBasis _)).network⟩
  have hprod := (LindelofSigma.of_countableNetwork (X := P)).prod hs
  let F (m : M) (s : P) := base (H (s, m))
  have cm (m : M) : Continuous fun a ↦ H (a, m) :=
    hc.comp (continuous_id.prodMk continuous_const)
  have hf (m : M) : Continuous (F m) := continuous_base.comp (cm m)
  let g (a : P × M) := (a.1, F a.2 ∘ denseSeq P)
  have hg : Continuous g :=
    continuous_fst.prodMk (continuous_pi fun _ ↦
      continuous_base.comp (hc.comp (continuous_const.prodMk continuous_snd)))
  obtain ⟨C, hC, hfull⟩ := h.sigma_labelled hprod hc hg
  refine ⟨C, hC, fun x hx m s r hs ↦ ?_⟩
  let V := {a | Over (H (a, m)) x}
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
    exact mem_of_superset hdiff fun t ht ↦ by_contra fun hh ↦
      ht (determined (congrFun heq t).symm hh).symm
  exact show r ∈ V from ((show IsClopen V from ⟨hv, ho⟩).eq_univ ⟨s, hs⟩).symm ▸ mem_univ r

/-- The metrizable-image criterion extends to every Lindelöf Σ domain. -/
theorem Thin.lindelofSigma_null_iff (h : Thin E) (hs : LindelofSigma M)
    (f : C(M, Space E)) : f.Nullhomotopic ↔ MetrizableSpace (range f) := by
  rw [← h.sites_metrizable_iff]
  refine ⟨fun hn ↦ ?_, null_of_sites f⟩
  obtain ⟨q, ⟨H⟩⟩ := hn
  obtain ⟨C, hc, hstable⟩ := h.sigma_stable hs H.continuous
  have hq : {x | Over q x}.Subsingleton := fun _ hx _ hy ↦ Over.unique hx hy
  refine (hc.union hq.countable).mono ?_
  rintro x ⟨_, ⟨m, rfl⟩, hx⟩
  refine or_iff_not_imp_left.mpr fun he ↦ ?_
  have ht := hstable x he m 0 1 (by rw [H.apply_zero]; exact hx)
  rw [H.apply_one] at ht
  exact ht

end TopologyByExample.LuzinResolution
