/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.MatveevSample
public import TopologyByExample.OpenProblems.Opit2Ch01To17

/-!
# Closed discrete stars for the space with a discrete boundary

Choose one permanent piece for each boundary point and finitely many
cover elements on each compact layer. A countable sample meets every
one of these requirements. Place finite subsets of the sample on the
layers, adding all the points required by the finite subcover on that
layer. A marker missed by the sample protects the entire boundary from
accumulation.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.Matveev

private theorem closed_discrete (R : ℕ → Set K) (hr : ∀ n, (R n).Finite)
    (b : Set D) (hb : ∀ n, ∀ k ∈ R n, k (univ, b) = false) :
    IsClosed (⋃ n, layer n '' R n) ∧ IsDiscrete (⋃ n, layer n '' R n) := by
  let C := ⋃ n, layer n '' R n
  have local_fin (x : X) : ∃ V, IsOpen V ∧ x ∈ V ∧ (V ∩ C).Finite := by
    rcases cases x with ⟨d, rfl⟩ | ⟨n, k, rfl⟩
    · refine ⟨_, open_marker univ b, Or.inl ⟨d, mem_univ _, rfl⟩, finite_empty.subset ?_⟩
      rintro x ⟨hx, hx'⟩
      obtain ⟨n, k, hk, rfl⟩ := mem_iUnion.mp hx'
      rcases hx with ⟨e, -, he⟩ | ⟨m, l, hl, he⟩
      · exact (top_ne_layer _ _ _ he.symm).elim
      obtain ⟨rfl, rfl⟩ := layer_eq he
      rw [hb n k hk] at hl
      contradiction
    refine ⟨_, (open_layer n).isOpen_range, mem_range_self k, ((hr n).image (layer n)).subset ?_⟩
    rintro _ ⟨⟨l, rfl⟩, h⟩
    obtain ⟨m, a, ha, he⟩ := mem_iUnion.mp h
    obtain ⟨rfl, rfl⟩ := layer_eq he
    exact ⟨_, ha, rfl⟩
  have closed (S : Set X) (hs : S ⊆ C) : IsClosed S := by
    apply isOpen_compl_iff.mp
    apply isOpen_iff_forall_mem_open.mpr
    intro x hx
    obtain ⟨V, hv, h, hf⟩ := local_fin x
    have hvs : (V ∩ S).Finite := hf.subset (inter_subset_inter_right _ hs)
    refine ⟨V \ (V ∩ S), fun y hy hys ↦ hy.2 ⟨hy.1, hys⟩, hv.sdiff hvs.isClosed, h, ?_⟩
    exact fun hy ↦ hx hy.2
  refine ⟨closed C Subset.rfl, isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_⟩
  intro x hx
  refine ⟨_, (closed (C \ {x}) sdiff_subset).isOpen_compl, ?_⟩
  ext y
  simp only [mem_inter_iff, mem_compl_iff, mem_sdiff, mem_singleton_iff]
  exact ⟨fun h ↦ Classical.byContradiction fun he ↦ h.1 ⟨h.2, he⟩,
    by rintro rfl; exact ⟨fun h ↦ h.2 rfl, hx⟩⟩

private theorem layer_cover (U : X → Set X) (ho : ∀ x, IsOpen (U x))
    (hu : ∀ x, x ∈ U x) (n : ℕ) :
    ∃ F : Finset K, ∀ k, ∃ a : F, layer n k ∈ U (layer n a) := by
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover
    (fun k ↦ trace (U (layer n k)) n)
    (fun k ↦ (ho _).preimage (continuous_layer n))
    (fun k _ ↦ mem_iUnion.mpr ⟨k, hu (layer n k)⟩)
  refine ⟨F, fun k ↦ ?_⟩
  obtain ⟨a, ha, h⟩ := mem_iUnion₂.mp (hF (mem_univ k))
  exact ⟨⟨a, ha⟩, h⟩

private theorem permanent (P : Patch) {d : D}
    (hp : pt d ∈ interior (closure (⋃ n, P.B n))) : ∃ m, (P.B m).Nonempty := by
  obtain ⟨k, -, hk⟩ := mem_closure_iff.mp (interior_subset hp) univ isOpen_univ (mem_univ _)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hk
  exact ⟨n, k, hn⟩

/-- A countable closed discrete set has full star for each given cover. -/
public theorem stars : Opit2Ch01To17.IsDiscretelyStarLindelof X := by
  classical
  intro 𝒰 ho hcov
  choose U hU hu using fun x : X ↦ mem_sUnion.mp (show x ∈ ⋃₀ 𝒰 by rw [hcov]; trivial)
  have hopen (x) := ho _ (hU x)
  choose P hp hd using fun d ↦ ((open_iff _).mp (hopen (top d))).2 d (hu _)
  choose m hm using fun d ↦ permanent _ (hd d)
  choose F hF using layer_cover U hopen hu
  let I := D ⊕ (Σ n, ↥(F n))
  have hi : #I ≤ 𝔠 := by
    unfold I
    rw [mk_sum, lift_id, lift_id, D, mk_real]
    exact add_le_of_le aleph0_le_continuum le_rfl (mk_le_aleph0.trans aleph0_le_continuum)
  let V : I → Set K := Sum.elim (fun d ↦ (P d).B (m d))
    (fun p ↦ trace (U (layer p.1 p.2)) p.1)
  have hv : ∀ i, IsOpen (V i) := by
    rintro (d | ⟨n, a⟩)
    · exact ((P d).clopen _).isOpen
    exact (hopen _).preimage (continuous_layer n)
  have hn : ∀ i, (V i).Nonempty := by
    rintro (d | ⟨n, a⟩)
    · exact hm d
    exact ⟨a.val, hu _⟩
  obtain ⟨b, g, hb, hg⟩ := sample hi V hv hn
  choose j hj using hg
  let R (n : ℕ) := (g '' Iic n) ∪ range (fun a : F n ↦ g (j (.inr ⟨n, a⟩)))
  have hr (n : ℕ) : (R n).Finite := ((finite_Iic n).image g).union (finite_range _)
  obtain ⟨hc, hdis⟩ := closed_discrete R hr b (by
    rintro n _ (⟨a, -, rfl⟩ | ⟨a, rfl⟩) <;> exact hb _)
  refine ⟨_, countable_iUnion fun n ↦ ((hr n).image (layer n)).countable,
    hc, hdis, eq_univ_of_forall fun x ↦ ?_⟩
  rcases cases x with ⟨d, rfl⟩ | ⟨n, k, rfl⟩
  · let l := j (.inl d)
    let n := max (m d) l
    have hg' : g l ∈ (P d).B n := (P d).mono (le_max_left _ l) (hj (.inl d))
    exact mem_sUnion.mpr ⟨_, ⟨hU (top d), layer n (g l),
      mem_iUnion.mpr ⟨n, _, Or.inl ⟨l, mem_Iic.mpr (le_max_right (m d) l), rfl⟩, rfl⟩,
      hp d n hg'⟩, hu _⟩
  obtain ⟨a, ha⟩ := hF n k
  exact mem_sUnion.mpr ⟨_, ⟨hU (layer n a), layer n (g (j (.inr ⟨n, a⟩))),
    mem_iUnion.mpr ⟨n, _, Or.inr ⟨a, rfl⟩, rfl⟩, hj (.inr ⟨n, a⟩)⟩, ha⟩

end TopologyByExample.OpenProblems.Resolved.Matveev
