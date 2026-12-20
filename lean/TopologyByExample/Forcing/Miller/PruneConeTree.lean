/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.PruneConeBase

/-!
# The pruned cones form a Miller tree

A node outside the changed cones keeps every immediate successor unless
it is the root s of the operation. At s the retained family witnesses
unbounded splitting. Within a changed cone the chosen tree decides all
further splitting.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace MillerPruneCone

variable {T s m J F i u v k : ZFSet.{u}}

namespace Outside

theorem root (s m : ZFSet.{u}) : Outside s m s :=
  fun i _ _ ↦ snoc_not_subset_self s i

theorem mem (ho : Outside s m u) (hu : u ∈ T) : u ∈ prune T s m J F :=
  ZFSet.mem_sep.mpr ⟨hu, fun i hi hmi hsu ↦ (ho i hi hmi hsu).elim⟩

theorem before (ho : Outside s m u) (hs : s ∈ finSeqs ZFSet.omega)
    (hu : u ∈ finSeqs ZFSet.omega) (hv : v ∈ finSeqs ZFSet.omega) (huv : u ⊆ v)
    (hi : i ∈ ZFSet.omega) (hmi : m ∈ i) (hsv : snoc s i ⊆ v) : u ⊆ s := by
  have hus := (finSeqs_prefix_linear hu (snoc_mem_finSeqs hs hi) hv huv hsv).resolve_right
    (ho _ hi hmi)
  exact ((subset_snoc_iff hu hs hi).mp hus).resolve_left fun he ↦
    ho _ hi hmi (he ▸ fun _ hx ↦ hx)

theorem child (ho : Outside s m u) (hs : s ∈ finSeqs ZFSet.omega)
    (hu : u ∈ finSeqs ZFSet.omega) (hne : u ≠ s) (hk : k ∈ ZFSet.omega) :
    Outside s m (snoc u k) := by
  intro i hi hmi hsub
  have hus := ho.before hs hu (snoc_mem_finSeqs hu hk) (subset_snoc _ _) hi hmi hsub
  have hsu := ((subset_snoc_iff hs hu hk).mp
    (fun _ hx ↦ hsub (subset_snoc s i hx))).resolve_left (fun he ↦
      snoc_not_subset_self s i (he.symm ▸ hsub))
  exact hne (ZFSet.ext fun _ ↦ ⟨fun h ↦ hus h, fun h ↦ hsu h⟩)

theorem inside_of_not (h : ¬ Outside s m u) :
    ∃ i ∈ ZFSet.omega, m ∈ i ∧ snoc s i ⊆ u := by
  by_contra hh
  exact h fun i hi hmi hsub ↦ hh ⟨i, hi, hmi, hsub⟩

end Outside

namespace Data

variable (h : Data M T s J F)
include h

theorem outside_split (ho : Outside s m u) (hu : u ∈ T) (hsp : MillerSplit T u) :
    MillerSplit (prune T s m J F) u := by
  by_cases he : u = s
  · subst u
    exact h.split
  intro N hn
  obtain ⟨k, hk, hnk, hchild⟩ := hsp _ hn
  exact ⟨k, hk, hnk, (ho.child (h.tree.2.1 h.base) (h.tree.2.1 hu) he hk).mem hchild⟩

theorem extend_split (hu : u ∈ prune T s m J F) :
    ∃ v ∈ prune T s m J F, u ⊆ v ∧ MillerSplit (prune T s m J F) v := by
  by_cases ho : Outside s m u
  · by_cases hus : u ⊆ s
    · exact ⟨s, (Outside.root _ _).mem h.base, hus, h.split⟩
    have ht := (h.mem_iff.mp hu).1
    obtain ⟨v, hv, huv, hsp⟩ := h.tree.exists_split ht
    have hvo : Outside s m v := fun _ hi hmi hsub ↦ hus
      (ho.before (h.tree.2.1 h.base) (h.tree.2.1 ht) (h.tree.2.1 hv) huv hi hmi hsub)
    exact ⟨v, hvo.mem hv, huv, h.outside_split hvo hv hsp⟩
  obtain ⟨i, hi, hmi, hsu⟩ := Outside.inside_of_not ho
  obtain ⟨hij, hf⟩ := (h.mem_iff.mp hu).2 _ hi hmi hsu
  obtain ⟨v, hv, huv, hsp⟩ := (h.piece hij).exists_split hf
  exact ⟨v, h.piece_survives hij hv, huv, hsp.mono (h.piece_survives hij)⟩

theorem pruned_tree (hm : m ∈ ZFSet.omega) : IsMillerTree M (prune T s m J F) := by
  refine ⟨h.internal hm, fun _ hu ↦ h.tree.2.1 (h.mem_iff.mp hu).1,
    ?_, ?_, fun _ hu ↦ h.extend_split hu, ?_⟩
  · exact Outside.mem (s := s) (m := m) (fun i _ _ hsub ↦
      snoc_not_subset_self s i (fun _ hx ↦ ZFSet.empty_subset _ (hsub hx))) h.tree.2.2.1
  · intro v hv u hu huv
    obtain ⟨ht, hr⟩ := h.mem_iff.mp hv
    refine h.mem_iff.mpr ⟨h.tree.prefix_mem ht hu huv, fun i hi hmi hsu ↦ ?_⟩
    obtain ⟨hij, hfv⟩ := hr i hi hmi (fun _ hx ↦ huv (hsu hx))
    exact ⟨hij, (h.piece hij).prefix_mem hfv hu huv⟩
  intro u hu j hj k hk hne hj' hk'
  by_cases ho : Outside s m u
  · have htu := (h.mem_iff.mp hu).1
    exact h.outside_split ho htu (h.tree.split_of_two htu hj hk hne
      (h.mem_iff.mp hj').1 (h.mem_iff.mp hk').1)
  obtain ⟨i, hi, hmi, hsu⟩ := Outside.inside_of_not ho
  obtain ⟨hij, hf⟩ := (h.mem_iff.mp hu).2 _ hi hmi hsu
  have hjf := ((h.mem_iff.mp hj').2 _ hi hmi (fun _ hx ↦ subset_snoc u j (hsu hx))).2
  have hkf := ((h.mem_iff.mp hk').2 _ hi hmi (fun _ hx ↦ subset_snoc u k (hsu hx))).2
  exact ((h.piece hij).split_of_two hf hj hk hne hjf hkf).mono (h.piece_survives hij)

end Data

end MillerPruneCone

end TopologyByExample.Forcing
