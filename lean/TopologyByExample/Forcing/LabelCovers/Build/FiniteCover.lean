/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Build.Greedy
public import TopologyByExample.Forcing.LabelCovers.Build.Remainder
public import TopologyByExample.Forcing.LabelCovers.Build.Use
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# Coverage by finitely many earlier labels

Choose finite unions that nearly cover every finite union. Their successive
additions form one avoidance request. At a sufficiently high index all
the chosen unions use earlier labels and their traces eventually decrease.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Build

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H f g J : ZFSet.{u}}

private theorem bound_support (hJ : J ∈ V) (hs : J ⊆ aleph1In V)
    (hg : g ∈ V) (hf : ZFSet.IsFunc ZFSet.omega (finSubsetsIn V J) g) :
    ∃ a ∈ aleph1In V, ∀ k ∈ ZFSet.omega, apply g k ⊆ a := by
  obtain ⟨a, ha, hb⟩ := exists_countable_bound (M := V) omega_mem isCountableIn_omega
    (R := fun k b ↦ apply g k ⊆ b) (by zfdef) (by
      intro k hk
      have hm := apply_mem_codomain hf hk
      exact exists_aleph1In_above_finite (finite_of_mem_finSubsetsIn hJ hm)
        fun _ hx ↦ hs (subset_of_mem_finSubsetsIn hJ hm hx))
  refine ⟨a, ha, fun k hk ↦ ?_⟩
  obtain ⟨b, hb, he⟩ := hb k hk
  exact fun _ hx ↦ (isOrdinal_aleph1In.mem ha).subset_of_mem hb (he hx)

private theorem almost_cover (h : Marks V H) (hJ : J ∈ V) (hs : J ⊆ aleph1In V)
    (hu : IsCofinalAleph1In V J) (hm : f ∈ V) (hf : ZFSet.IsFunc J (codes V) f)
    (hl : ∀ i ∈ J, label V (apply f i) ⊆ apply H i) :
    ∃ i ∈ J, ∃ F ∈ finSubsetsIn V J, F ⊆ i ∧ label V (apply f i) ⊆ label V (join f F) := by
  obtain ⟨g, hg, hgf, he⟩ := finite_approximations hJ hm hf
  have hb : rndBinSeqs ∈ V := rndBinSeqs_mem
  have hc (k) (hk : k ∈ ZFSet.omega) := finite_join hJ hf (apply_mem_codomain hgf hk)
  obtain ⟨b, hB, hv⟩ := h.avoid
    (P := fun k T ↦ T = join f (apply g (insert k k)) \ join f (apply g k))
    (by simp only [join, diff_eq]; zfdef) (by
      intro k hk
      have hk' := ZFSet.omega_succ hk
      exact ⟨_, mem_codes.mpr ((hc _ hk').diff (hc _ hk)),
        he k hk _ (apply_mem_codomain hgf hk'), rfl⟩)
  obtain ⟨a, ha, hb'⟩ := bound_support hJ hs hg hgf
  obtain ⟨c, hC, hac, hbc⟩ := exists_aleph1In_upper ha hB
  obtain ⟨i, hi, hci⟩ := hu c hC
  have hsub := (isOrdinal_aleph1In.mem (hs hi)).subset_of_mem hci
  obtain ⟨L, hL⟩ := hv i (hs hi) (fun hh ↦
    (lt_irrefl _ ((ZFSet.rank_lt_of_mem (hbc hh)).trans (ZFSet.rank_lt_of_mem hci))))
  have ht := mem_codes.mp (apply_mem_codomain hf hi)
  refine ⟨i, hi, _, apply_mem_codomain hgf (zfNat_mem_omega L), fun _ hx ↦
    hsub (hac (hb' _ (zfNat_mem_omega L) hx)), ht.decreasing
      (U := fun n ↦ join f (apply g (zfNat n))) (fun n ↦ hc _ (zfNat_mem_omega n)) ?_ ?_⟩
  · intro n
    refine (he _ (zfNat_mem_omega n) _ (singleton_mem_finSubsetsIn hJ hi)).mono ?_
    intro s h'
    obtain ⟨hm, hn⟩ := ZFSet.mem_sdiff.mp h'
    exact ZFSet.mem_sdiff.mpr ⟨ZFSet.mem_sep.mpr ⟨ht.sub hm, i, ZFSet.mem_singleton.mpr rfl,
      hm⟩, hn⟩
  intro n hn x hx hx'
  obtain ⟨T, _, rfl, hno⟩ := hL n hn
  by_contra he'
  exact hno x ((label_diff (hc _ (zfNat_mem_omega (n + 1))) (hc _ (zfNat_mem_omega n))).symm ▸
    ZFSet.mem_sdiff.mpr ⟨hx', he'⟩) (hl i hi hx)

theorem Marks.cover (h : Marks V H) (hJ : J ∈ V) (hs : J ⊆ aleph1In V)
    (hu : IsCofinalAleph1In V J) (hm : f ∈ V) (hf : ZFSet.IsFunc J (labels V) f)
    (hl : ∀ i ∈ J, apply f i ⊆ apply H i) : HasCover V J f := by
  have hp : points V ∈ V := points_mem
  obtain ⟨g, hg, hgf, he⟩ := exists_selector_of_definable hJ codes_mem
    (P := fun i T ↦ apply f i = label V T) (by unfold label; zfdef)
    fun i hi ↦ mem_labels.mp (apply_mem_codomain hf hi)
  obtain ⟨i, hi, F, hF, hfi, hc⟩ := almost_cover h hJ hs hu hg hgf
    fun i hi ↦ (he i hi) ▸ hl i hi
  obtain ⟨hFJ, ht⟩ := (mem_finSubsetsIn_iff hJ).mp hF
  refine ⟨i, hi, F, mem_finSubsetsIn_of_finite aleph1In_mem ht (fun _ hx ↦ hs (hFJ hx)),
    fun _ hx ↦ ZFSet.mem_inter.mpr ⟨hFJ hx, hfi hx⟩, fun x hx ↦ ?_⟩
  rw [he i hi] at hx
  obtain ⟨j, hj, hj'⟩ := (mem_label_join ((mem_finSubsetsIn hJ).mp hF).2.2
    (fun j hj ↦ mem_codes.mp (apply_mem_codomain hgf (hFJ hj)))).mp (hc hx)
  exact ⟨j, hj, (he j (hFJ hj)).symm ▸ hj'⟩

end TopologyByExample.Forcing.LabelCovers.Build
