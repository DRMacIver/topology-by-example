/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Omega
public import TopologyByExample.Forcing.LabelCovers.FiniteProducts
public import TopologyByExample.Forcing.LabelCovers.Tails

/-!
# Simultaneous coverage of finite sets of labels

A family of closed sets each omitting the corresponding term of a list has a cofinal
sublist on which every tail of the complements admits a countable ω-cover. Use all finite
tuple lengths so that the same open set can be required to contain several labels at once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B H n J f : ZFSet.{u}}
  {K : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The cover bounds apply simultaneously to every finite selection of terms. -/
theorem Good.finite_coverBounds (h : Good V B H) (hn : n ∈ ZFSet.omega)
    (hJ : J ∈ V) (hs : J ⊆ aleph1In V) (hf : f ∈ V)
    (hff : ∀ j ∈ J, apply f j ∈ funsIn V n B) (hd : Definable2 V K)
    (hc : ∀ i ∈ J, Closed V B H n (K i)) :
    CoverBounds V J (finSubsetsIn V J) (fun i F ↦ ∀ j ∈ F, ¬ K i (apply f j)) := by
  have hbij : Definable2 V (HasBijectionIn V) := definable_hasBijectionIn
  refine coverBounds_of_countable hJ hs (finSubsetsIn_mem hJ) (by zfdef [hd]) hbij
    (fun F hF ↦ ?_) (fun l hl ↦ ?_)
  · obtain ⟨k, hk⟩ := ((mem_finSubsetsIn hJ).mp hF).2.2
    exact ⟨_, zfNat_mem_omega k, hk⟩
  obtain ⟨m, hm, e, he, hef⟩ := array_order V hl hn
  let L (i : ZFSet.{u}) := SomeRow V B n l e (K i)
  have hlV := trans (omega_mem (M := V)) hl
  have hX := funsIn_mem (trans omega_mem hn) h.mem
  have hr := def_row (trans omega_mem hn) he
  have hL : Definable2 V L := by unfold L SomeRow; zfdef [hr, hd]
  have hw := (h.dense m hm).coverBounds (funsIn_mem (trans omega_mem hm) h.mem)
    hJ hs hL fun i hi ↦ (hc i hi).someRow (by
      have hiV := trans hJ hi
      zfdef [hd]) h.mem hn hm hl he hef.1.1
  refine hw.pullback fun F hF ↦ ?_
  obtain ⟨hF, hFl⟩ := ZFSet.mem_sep.mp hF
  have hsub := subset_of_mem_finSubsetsIn hJ hF
  obtain ⟨b, hb, hrow⟩ := exists_array h.mem hn hm hl he hef hf
    (fun _ hj ↦ hff _ (hsub hj)) hFl
  refine ⟨b, hb, fun i _ ↦ ?_⟩
  change (∀ j ∈ F, ¬ K i (apply f j)) ↔ ¬ SomeRow V B n l e (K i) b
  rw [hrow]
  simp only [not_exists, not_and]

/-- A cofinal sublist whose finite subsets can all be covered simultaneously, using
only boundedly many indices from any specified tail. -/
theorem Good.together (h : Good V B H) (hn : n ∈ ZFSet.omega)
    (hJ : J ∈ V) (hs : J ⊆ aleph1In V) (hu : IsCofinalAleph1In V J) (hf : f ∈ V)
    (hff : ∀ j ∈ J, apply f j ∈ funsIn V n B) (hd : Definable2 V K)
    (hc : ∀ i ∈ J, Closed V B H n (K i)) (ho : ∀ i ∈ J, ¬ K i (apply f i)) :
    ∃ L ∈ V, L ⊆ J ∧ IsCofinalAleph1In V L ∧ ∀ α ∈ aleph1In V, ∃ β ∈ aleph1In V,
      ∀ F ∈ finSubsetsIn V (aleph1In V), F ⊆ L →
        ∃ l ∈ J, α ∈ l ∧ l ∈ β ∧ ∀ j ∈ F, ¬ K l (apply f j) := by
  have hcov := h.finite_coverBounds hn hJ hs hf hff hd hc
  obtain ⟨γ, hγ, hrec⟩ := hcov.recurrent
  obtain ⟨δ, hδ, ht⟩ := (h.dense n hn).tails h.mem h.marks hn hJ hs hf hff
  obtain ⟨ξ, hξ, hγξ, hδξ⟩ := bound_pair hγ hδ
  obtain ⟨i, hi, hξi⟩ := hu ξ hξ
  have hiV := trans hJ hi
  let L := ZFSet.sep (fun j ↦ ¬ K i (apply f j)) J
  have hL : L ∈ V := sep_mem_of_definable (by zfdef [hd]) hJ
  refine ⟨L, hL, ZFSet.sep_subset, fun α hα ↦ ?_, fun α hα ↦ ?_⟩
  · by_contra! hno
    refine ho i hi (hc i hi _ (tail_mem hJ hα)
      (fun _ hj ↦ hs (mem_tail.mp hj).1) f hf (fun _ hj ↦ hff _ (mem_tail.mp hj).1)
      _ (hff i hi) ?_ (ht i hi (mem_aleph1In_trans (hs hi) hδξ hξi) α hα))
    intro j hj
    obtain ⟨hj, hαj⟩ := mem_tail.mp hj
    exact of_not_not fun he ↦ hno j (ZFSet.mem_sep.mpr ⟨hj, he⟩) hαj
  obtain ⟨β, hβ, hb⟩ := hcov.initial α hα
  refine ⟨β, hβ, fun F hF hFL ↦ ?_⟩
  have hFJ := mem_finSubsetsIn_of_finite hJ (finite_of_mem_finSubsetsIn aleph1In_mem hF)
    fun _ hj ↦ (ZFSet.mem_sep.mp (hFL hj)).1
  obtain ⟨k, hk, hαk, hw⟩ := hrec i hi (mem_aleph1In_trans (hs hi) hγξ hξi) F hFJ
    (fun _ hj ↦ (ZFSet.mem_sep.mp (hFL hj)).2) α hα
  exact hb k hk hαk F hFJ hw

end TopologyByExample.Forcing.LabelCovers
