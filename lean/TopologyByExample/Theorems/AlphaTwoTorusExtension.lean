/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoTorusFull
public import TopologyByExample.Theorems.AlphaTwoTorusTests
public import TopologyByExample.Theorems.AlphaTwoSequentialRamsey

/-!
# A connected pseudocompact extension by translated copies

Take the sum of a given subspace of the first factor with the
group of finite combinations of the paired rows. Every fibre of
the second projection is closed and homeomorphic to the original
space. A convergent sequence eventually lies in a single fibre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology Finsupp

namespace TopologyByExample.Alpha.Torus.Matrix

variable (a : Matrix) (S : Set K)

/-- The sum of the given set in the first factor with the group of paired rows. -/
def extension : Set Pair :=
  {p | ∃ x ∈ S, ∃ w : Vector, (x, (0 : K)) + a.combine w = p}

private theorem translated (x : K) :
    Full (range fun i ↦ (x, (0 : K)) + a.row i) := by
  intro J hj u
  obtain ⟨_, ⟨i, rfl⟩, h₁, h₂⟩ := a.full J hj (u.1 - x, u.2)
  refine ⟨_, mem_range_self i, fun j h ↦ ?_, fun j h ↦ ?_⟩
  · change x j + (a.row i).1 j = u.1 j
    rw [h₁ h]
    exact add_sub_cancel _ _
  change 0 + (a.row i).2 j = u.2 j
  rw [zero_add]
  exact h₂ h

private theorem contains {x : K} (hx : x ∈ S) :
    (range fun i ↦ (x, (0 : K)) + a.row i) ⊆ a.extension S := by
  rintro _ ⟨i, rfl⟩
  refine ⟨x, hx, single i 1, ?_⟩
  rw [combine, linearCombination_single, one_smul]

/-- The translated paired rows realize all countable restrictions. -/
theorem full_extension (hs : S.Nonempty) : Full (a.extension S) := by
  obtain ⟨x, hx⟩ := hs
  intro J hj u
  obtain ⟨y, hy, he⟩ := a.translated x J hj u
  exact ⟨y, a.contains S hx hy, he⟩

/-- A dense connected set of translated rows gives connectedness. -/
theorem connected_extension (hs : S.Nonempty) : ConnectedSpace (a.extension S) := by
  obtain ⟨x, hx⟩ := hs
  have hp : IsPreconnected (range fun i ↦ (x, (0 : K)) + a.row i) := by
    rw [show (fun i ↦ (x, (0 : K)) + a.row i) =
      (fun p ↦ (x, (0 : K)) + p) ∘ a.row from rfl, range_comp]
    exact a.connected.image _ (continuous_const.add continuous_id).continuousOn
  exact isConnected_iff_connectedSpace.mp
    ⟨(range_nonempty _).mono (a.contains S hx), hp.subset_closure (a.contains S hx)
      fun p _ ↦ (a.translated x).dense p⟩

/-- Parametrization of one closed fibre. -/
def copy (w : Vector) (x : S) : a.extension S :=
  ⟨(x.val, (0 : K)) + a.combine w, x.val, x.property, w, rfl⟩

private theorem range_copy (w : Vector) :
    range (a.copy S w) = {p | p.val.2 = (a.combine w).2} := by
  ext p
  constructor
  · rintro ⟨x, rfl⟩
    change (0 : K) + (a.combine w).2 = _
    exact zero_add _
  rintro (h : p.val.2 = _)
  obtain ⟨x, hx, v, hv⟩ := p.property
  rw [← hv] at h
  change (0 : K) + (a.combine v).2 = _ at h
  rw [zero_add] at h
  have he : v = w := sub_eq_zero.mp (a.zero (by
    rw [map_sub]
    exact sub_eq_zero.mpr h))
  exact ⟨⟨x, hx⟩, Subtype.ext (he ▸ hv)⟩

/-- Every translated copy is closed and embedded. -/
theorem closed_copy (w : Vector) : IsClosedEmbedding (a.copy S w) := by
  refine ⟨IsEmbedding.subtypeVal.of_comp_iff.mp ?_, ?_⟩
  · exact (Homeomorph.addRight (a.combine w)).isEmbedding.comp
      ((isEmbedding_prodMkLeft (0 : K)).comp IsEmbedding.subtypeVal)
  rw [a.range_copy]
  exact isClosed_eq (continuous_snd.comp continuous_subtypeVal) continuous_const

/-- Convergent sequences eventually keep the coefficient vector fixed. -/
theorem copies : SequentialCopies (a.extension S) S := by
  intro p
  obtain ⟨x, hx, w, hw⟩ := p.property
  refine ⟨a.copy S w, (a.closed_copy S _).isEmbedding, ⟨⟨x, hx⟩, Subtype.ext hw⟩, ?_⟩
  intro y u hu
  choose z hz v hv using fun n ↦ (u n).property
  have hl : Tendsto (fun n ↦ (a.combine (v n)).2) atTop (𝓝 (a.combine w).2) := by
    have ht := ((continuous_snd.comp continuous_subtypeVal).tendsto _).comp hu
    have hm (n) : (u n).val.2 = (a.combine (v n)).2 := by rw [← hv]; exact zero_add _
    change Tendsto (fun n ↦ (u n).val.2) atTop (𝓝 ((0 : K) + (a.combine w).2)) at ht
    rw [zero_add] at ht
    exact ht.congr hm
  have hd : Tendsto (fun n ↦ (a.combine (v n - w)).2) atTop (𝓝 0) := by
    simpa only [map_sub, Prod.snd_sub, sub_self] using hl.sub
      (tendsto_const_nhds (x := (a.combine w).2))
  filter_upwards [a.eventually_zero _ hd] with n hn
  exact ⟨⟨z n, hz n⟩, Subtype.ext (show (z n, (0 : K)) + a.combine w = _ by
    rw [← sub_eq_zero.mp hn]; exact hv n)⟩

end TopologyByExample.Alpha.Torus.Matrix
