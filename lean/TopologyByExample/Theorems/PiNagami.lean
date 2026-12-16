/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SemimetrizableProperties
public import TopologyByExample.Theorems.Metacompactness

/-!
# The Michael–Nagami theorem

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.Nagami

variable {X : Type*} [TopologicalSpace X]

private theorem partial_cover [CollectionwiseNormalSpace X] (V : Set (Set X))
    (ho : ∀ v ∈ V, IsOpen v) (hc : ⋃₀ V = univ)
    (hf : ∀ x, {v : V | x ∈ (v : Set X)}.Finite) (n : ℕ) :
    ∃ W : Set (Set X), (∀ w ∈ W, IsOpen w) ∧ LocallyFinite (fun w : W ↦ (w : Set X)) ∧
      (∀ w ∈ W, ∃ v ∈ V, w ⊆ v) ∧
      ∀ x, {v : V | x ∈ (v : Set X)}.ncard ≤ n → x ∈ ⋃₀ W := by
  classical
  let M (x : X) := {v : V | x ∈ (v : Set X)}
  have hm (x : X) : (M x).Nonempty := by
    obtain ⟨v, hv, hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ x)
    exact ⟨⟨v, hv⟩, hx⟩
  induction n with
  | zero =>
    exact ⟨∅, by simp, locallyFinite_of_finite _, by simp,
      fun x h ↦ ((ncard_pos (hf x)).mpr (hm x) |>.not_ge h).elim⟩
  | succ n ih =>
    obtain ⟨W, hw, hl, hr, hwc⟩ := ih
    let I := {s : Set V // s.Finite ∧ s.ncard = n + 1}
    let F (s : I) := {x | x ∉ ⋃₀ W ∧ M x ⊆ s.val}
    have key (x : X) (hx : x ∉ ⋃₀ W) (s : I) (h : M x ⊆ s.val) : M x = s.val :=
      eq_of_subset_of_ncard_le h (s.property.2.le.trans
        (Nat.succ_le_of_lt (lt_of_not_ge fun h ↦ hx (hwc x h)))) s.property.1
    have hclosed (s : I) : IsClosed (F s) := by
      have he : F s = (⋃₀ W)ᶜ ∩ ⋂ v ∈ s.valᶜ, (v : Set X)ᶜ := by
        ext x
        simp only [F, mem_ofPred_eq, mem_inter_iff, mem_compl_iff, mem_iInter]
        exact and_congr_right fun _ ↦ ⟨fun h v hv hvx ↦ hv (h hvx),
          fun h v hv ↦ of_not_not fun hn ↦ h v hn hv⟩
      rw [he]
      exact (isOpen_sUnion hw).isClosed_compl.inter
        (isClosed_biInter fun v _ ↦ (ho _ v.property).isClosed_compl)
    have hd : IsDiscreteFamily F := by
      intro x
      by_cases hx : x ∈ ⋃₀ W
      · exact ⟨_, isOpen_sUnion hw, hx, fun _ _ ⟨_, hy, hf'⟩ _ ↦ (hf'.1 hy).elim⟩
      refine ⟨⋂ v ∈ M x, (v : Set X), (hf x).isOpen_biInter (fun v _ ↦ ho _ v.property),
        mem_iInter₂.mpr fun _ h ↦ h, ?_⟩
      have aux (s : I) (h : ((⋂ v ∈ M x, (v : Set X)) ∩ F s).Nonempty) : M x = s.val := by
        obtain ⟨y, hy, hys⟩ := h
        exact key x hx s fun v hv ↦ hys.2 (mem_iInter₂.mp hy v hv)
      exact fun a b ha hb ↦ Subtype.ext ((aux a ha).symm.trans (aux b hb))
    have hn (s : I) : s.val.Nonempty :=
      (ncard_pos s.property.1).mp (s.property.2.symm ▸ Nat.succ_pos n)
    choose a ha using hn
    obtain ⟨G, hg, hgv, hfg, hlf⟩ := SatD.exists_locallyFinite_expansion
      (fun s ↦ (a s : Set X)) F (fun s ↦ ho _ (a s).property) hclosed
      (fun s x h ↦ show a s ∈ M x from (key x h.1 s h.2).symm ▸ ha s) hd
    let D := Sum.elim (fun w : W ↦ (w : Set X)) G
    refine ⟨range D, forall_mem_range.mpr (Sum.forall.mpr ⟨fun w ↦ hw _ w.property, hg⟩),
      (hl.sumElim hlf).on_range, forall_mem_range.mpr (Sum.forall.mpr
        ⟨fun w ↦ hr _ w.property, fun i ↦ ⟨_, (a i).property, hgv i⟩⟩), ?_⟩
    intro x h
    by_cases hx : x ∈ ⋃₀ W
    · obtain ⟨w, hw', hxw⟩ := mem_sUnion.mp hx
      exact mem_sUnion.mpr ⟨_, mem_range_self (Sum.inl (⟨w, hw'⟩ : W)), hxw⟩
    let s : I := ⟨M x, hf x, le_antisymm h (Nat.succ_le_of_lt
      (lt_of_not_ge fun h' ↦ hx (hwc x h')))⟩
    exact mem_sUnion.mpr ⟨_, mem_range_self (Sum.inr s), hfg s ⟨hx, subset_rfl⟩⟩

/-- The Michael–Nagami paracompactness criterion. -/
theorem paracompact [MetacompactSpace X] [CollectionwiseNormalSpace X] [RegularSpace X] :
    ParacompactSpace X := by
  refine paracompactSpace_of_sigma_locallyFinite fun U ho hc ↦ ?_
  obtain ⟨V, hv, he, hf, hr⟩ := MetacompactSpace.pointFinite_refinement U ho hc
  choose W hw hl hwr hwc using partial_cover V hv he hf
  refine ⟨W, hw, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨_, hwc _ x le_rfl⟩, hl, ?_⟩
  intro n w h
  obtain ⟨v, hv', hwv⟩ := hwr n w h
  obtain ⟨u, hu, hvu⟩ := hr v hv'
  exact ⟨u, hu, hwv.trans hvu⟩

end TopologyByExample.Nagami
