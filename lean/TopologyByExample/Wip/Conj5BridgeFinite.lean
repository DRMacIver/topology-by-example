/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5BridgeCarrier
public import TopologyByExample.Wip.Conj5DiscreteReduction
public import TopologyByExample.Wip.Conj5BridgePacking
public import TopologyByExample.Wip.Conj5BridgeNormalize
public import TopologyByExample.Wip.Conj5BridgeLinked

/-!
# Arbitrarily many disjoint closed discrete dispersion sets

Fix a candidate. Either its Polish subcandidates admit arbitrarily large
finite families, or the finite packing argument gives a subcandidate with
a countable set meeting each pair of nondegenerate connected subsets in
at least two points. In the latter case the construction on words produces
a single witness with countably infinitely many disjoint dispersion sets.

Consequently, for each prescribed finite size there is a witness with that
many disjoint dispersion sets whose union is closed discrete. The witness
may depend on the requested size.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Bridge

open Conj5Spikes Conj5Restoration OpenProblems.FrontierMined

variable {X : Type} [TopologicalSpace X] [PolishSpace X] [BiconnectedSpace X]
  [Nontrivial X] {n : ℕ}

private theorem good_univ (hd : ¬HasDispersionPoint X) : Good (univ : Set X) := by
  refine ⟨IsGδ.univ, isPreconnected_univ, ?_⟩
  rintro ⟨F, hf, ht⟩
  exact not_isTotallyDisconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion
    hd hf (by simpa only [← compl_eq_univ_sdiff] using ht)

omit [Nontrivial X] [PolishSpace X] [BiconnectedSpace X] in
private theorem Shared.pull {T : Set X} (hm : Shared T)
    {Y : Type} [TopologicalSpace Y] {f : Y → X} (hf : Continuous f)
    (hi : Function.Injective f) : Shared (f ⁻¹' T) := by
  intro C D hc hn hd hn'
  have h := hm _ _ (hc.image f hf.continuousOn) (hn.image hi)
    (hd.image f hf.continuousOn) (hn'.image hi)
  rw [← image_inter hi, ← image_inter_preimage] at h
  obtain ⟨_, ⟨x, hx, rfl⟩, _, ⟨y, hy, rfl⟩, hxy⟩ := h
  exact ⟨x, hx, y, hy, fun e ↦ hxy (congrArg f e)⟩

/-- A single witness carrying infinitely many disjoint dispersion sets
with closed discrete union. -/
def InfiniteDiscrete : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y), PolishSpace Y ∧ Nontrivial Y ∧
    BiconnectedSpace Y ∧ ¬HasDispersionPoint Y ∧ ∃ D : ℕ → Set Y,
      Pairwise (fun i j ↦ Disjoint (D i) (D j)) ∧ (⋃ i, D i).Countable ∧
      IsClosed (⋃ i, D i) ∧ IsDiscrete (⋃ i, D i) ∧ ∀ i, IsTotallyDisconnected (D i)ᶜ

/-- If a countable set contains two common points of every pair of
nondegenerate connected sets, a single witness with a countably infinite
family can be constructed. -/
theorem infinite_of_shared {T : Set X} (hc : T.Countable) (hm : Shared T) :
    InfiniteDiscrete := by
  have ht : IsTotallyDisconnected Tᶜ := by
    intro A ha hpre
    apply not_nontrivial_iff.mp
    intro hn
    obtain ⟨_, ⟨hx, _⟩, hT⟩ := (hm A A hpre hn hpre hn).nonempty
    exact ha hx hT
  obtain ⟨Y, _, _, _, _, _, f, hf, hb, _, hcl, hdis⟩ :=
    refine_dispersion hm.no_dispersion hc ht
  obtain ⟨W, _, _, _, _, S, D, hcnt, hclosed, hdisc, _, hp, hw, htd, _⟩ :=
    exists_countable_family (hc.preimage hb.injective) hcl hdis (hm.pull hf hb.injective)
  obtain ⟨V, hV, he⟩ := isDiscrete_iff_forall_mem_exists_isClosed.mp hdisc _
    subset_union_right
  exact ⟨W, inferInstance, inferInstance, inferInstance, hw.biconnected, hw.no_dispersion,
    D, hp, hcnt.mono subset_union_right, he ▸ hV.inter hclosed, hdisc.mono subset_union_right, htd⟩

omit [Nontrivial X] in
/-- If n is the last attainable size on Polish subcandidates of X, a
different space can carry a countably infinite family. -/
theorem infinite_of_maximal (h : HasPacking X n) (hno : ¬HasPacking X (n + 1)) :
    InfiniteDiscrete := by
  obtain ⟨Y, hy, D, hp, hd⟩ := h
  have split (j) (A : Set X) (ha : A ⊆ Y) :=
    packing_split hno hp (fun i ↦ ⟨(hd i).1, totallyDisconnected_mono (hd i).2
      (sdiff_subset_sdiff_left ha)⟩) j
  obtain ⟨i, Z, hzY, hz, hpair⟩ := linked_index hy (packing_link hno hp hd) split
  have ht : IsTotallyDisconnected (Z \ D i) :=
    totallyDisconnected_mono (hd i).2 (sdiff_subset_sdiff_left hzY)
  obtain ⟨C, _, hc, hshare⟩ := shared_of_linked hz (hd i).1 ht hpair
    (fun A ha ↦ split i A (ha.trans hzY))
  obtain ⟨_, hconn, hn, _⟩ := hc.profile
  have : Nontrivial C := hn.coe_sort
  have : BiconnectedSpace C := biconnectedSpace_of_isPreconnected hconn.isPreconnected
  exact infinite_of_shared ((hd i).1.preimage Subtype.val_injective) hshare

/-- Either the original space has Polish subcandidates carrying arbitrarily
many disjoint countable dispersion sets, or there is a witness with a
countably infinite family whose union is closed discrete. -/
theorem finite_or_infinite (hnd : ¬HasDispersionPoint X) :
    (∀ m, HasPacking X m) ∨ InfiniteDiscrete := by
  by_cases hi : InfiniteDiscrete
  · exact Or.inr hi
  left
  intro m
  induction m with
  | zero => exact ⟨univ, good_univ hnd, Fin.elim0, fun i ↦ Fin.elim0 i, fun i ↦ Fin.elim0 i⟩
  | succ _ ih => exact by_contra fun h ↦ hi (infinite_of_maximal ih h)

/-- An affirmative answer to TBE-OP-0169 is equivalent to the existence, for
each finite size, of a witness with that many disjoint dispersion sets whose
union is countable, closed and discrete. -/
theorem lipham_iff_finite_discrete : LiphamPolishBiconnectedNoDispersion ↔
    ∀ k : ℕ, ∃ (Y : Type) (_ : TopologicalSpace Y), PolishSpace Y ∧ Nontrivial Y ∧
      BiconnectedSpace Y ∧ ¬HasDispersionPoint Y ∧ ∃ D : Fin k → Set Y,
        Pairwise (fun i j ↦ Disjoint (D i) (D j)) ∧ (⋃ i, D i).Countable ∧
        IsClosed (⋃ i, D i) ∧ IsDiscrete (⋃ i, D i) ∧
        ∀ i, IsTotallyDisconnected (D i)ᶜ := by
  constructor
  · rintro ⟨Y, _, _, _, _, _, hy⟩ k
    rcases finite_or_infinite hy with h | ⟨W, _, _, _, _, hw, D, hp, hc, hcl, hd, ht⟩
    · obtain ⟨Z, hz, d, hp, hd⟩ := h k
      obtain ⟨_, hconn, hn, hnd⟩ := hz.profile
      have : Nontrivial Z := hn.coe_sort
      have : BiconnectedSpace Z := biconnectedSpace_of_isPreconnected hconn.isPreconnected
      let D : Fin k → Set Z := fun i ↦ Subtype.val ⁻¹' d i
      have hc : (⋃ i, D i).Countable :=
        countable_iUnion fun i ↦ (hd i).1.preimage Subtype.val_injective
      obtain ⟨V, _, _, _, _, hv, f, _, hb, hcl, hdis, _, ht⟩ :=
        refine_family hnd D hc fun i ↦ dispersion_subtype (hd i).2
      refine ⟨V, inferInstance, inferInstance, inferInstance, inferInstance, hv, fun i ↦ f ⁻¹' D i,
        fun _ _ h ↦ ((hp h).preimage Subtype.val).preimage f, ?_, ?_, ?_, fun i ↦ (ht i).1⟩
      · rw [← preimage_iUnion]
        exact hc.preimage hb.injective
      · rwa [← preimage_iUnion]
      · rwa [← preimage_iUnion]
    · have hs : (⋃ i : Fin k, D i.val) ⊆ ⋃ i, D i := iUnion_subset fun i ↦ subset_iUnion D i.val
      obtain ⟨V, hV, he⟩ := isDiscrete_iff_forall_mem_exists_isClosed.mp hd _ hs
      exact ⟨W, inferInstance, inferInstance, inferInstance, inferInstance, hw, fun i ↦ D i.val,
        fun _ _ h ↦ hp (Fin.val_injective.ne h), hc.mono hs, he ▸ hV.inter hcl, hd.mono hs,
        fun i ↦ ht i.val⟩
  · intro h
    obtain ⟨Y, _, _, hn, hb, hd, _⟩ := h 1
    exact ⟨Y, inferInstance, hn, inferInstance, inferInstance, hb, hd⟩

end TopologyByExample.Conj5Bridge
