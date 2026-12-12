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

If a given size is attainable but its successor is not, the finite
packing argument yields a Polish subcandidate where one of the sets
meets every pair of nondegenerate connected subsets in at least two points.
Mark the entire union. After the graph refinement, the two-coordinate
construction carries all the old sets along and gives a further one
disjoint from them. This contradicts the bound.

The witness may depend on the requested size. This does not construct a
single space with infinitely many disjoint countable dispersion sets.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Bridge

open Conj5Spikes Conj5Restoration OpenProblems.FrontierMined

variable {X : Type} [TopologicalSpace X] [PolishSpace X] [BiconnectedSpace X]
  [Nontrivial X] {n : ℕ} {d : Fin n → Set X}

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

/-- If the union carries all pairwise intersections in at least two points,
one can change the witness and enlarge the family. -/
theorem enlarge_of_shared (hnd : ¬HasDispersionPoint X)
    (hp : Pairwise fun i j ↦ Disjoint (d i) (d j))
    (hd : ∀ i, (d i).Countable ∧ IsTotallyDisconnected (d i)ᶜ)
    (hm : Shared (⋃ i, d i)) : HasPacking (n + 1) := by
  have hc := countable_iUnion fun i ↦ (hd i).1
  obtain ⟨Y, _, _, _, _, _, f, hf, hb, hcl, hdis, _, ht⟩ :=
    refine_family hnd d hc fun i ↦ (hd i).2
  obtain ⟨W, _, _, _, _, S, P, Q, hcnt, _, _, hsep, _, hw, hP, _, g, hg, hgd, hgt⟩ :=
    exists_three_sets (hc.preimage hb.injective) hcl hdis (hm.pull hf hb.injective)
  have : BiconnectedSpace W := hw.biconnected
  let e : Fin n → Set W := fun i ↦ g (f ⁻¹' d i)
  have hs : S ⊆ S ∪ P ∪ Q := subset_union_left.trans subset_union_left
  have hps : P ⊆ S ∪ P ∪ Q := subset_union_right.trans subset_union_left
  have hed (i) : (e i).Countable ∧ IsTotallyDisconnected (univ \ e i) := by
    rw [← compl_eq_univ_sdiff]
    exact ⟨hcnt.mono ((hg _).trans hs),
      hgt _ (preimage_mono (subset_iUnion d i)) (ht i).1⟩
  refine pack_cons (good_univ hw.no_dispersion)
    (fun i j h ↦ hgd _ _ ((hp h).preimage f)) hed (hcnt.mono hps)
    (fun i ↦ hsep.symm.mono subset_union_left (hg _)) ?_
  rwa [← compl_eq_univ_sdiff]

/-- There is no last attainable finite size. -/
theorem HasPacking.succ (h : HasPacking n) : HasPacking (n + 1) := by
  obtain ⟨Y, _, _, _, _, hy, D, hp, hd⟩ := h
  by_contra hno
  obtain ⟨i, Z, _, hz, hpair⟩ :=
    linked_index (d := D) (good_univ hy)
      (fun A B _ _ ↦ packing_link hno hp hd A B)
      (fun j _ _ hg ↦ packing_split hno hp hd j hg)
  have ht : IsTotallyDisconnected (Z \ D i) :=
    totallyDisconnected_mono (hd i).2 fun _ hx ↦ hx.2
  obtain ⟨C, _, hc, hshare⟩ :=
    shared_of_linked hz (hd i).1 ht hpair (fun _ _ hg ↦ packing_split hno hp hd i hg)
  obtain ⟨_, hconn, hn, hnd⟩ := hc.profile
  have : Nontrivial C := hn.coe_sort
  have : BiconnectedSpace C := biconnectedSpace_of_isPreconnected hconn.isPreconnected
  let e : Fin n → Set C := fun j ↦ Subtype.val ⁻¹' D j
  have he (j) : (e j).Countable ∧ IsTotallyDisconnected (e j)ᶜ :=
    ⟨(hd j).1.preimage Subtype.val_injective,
      dispersion_subtype (totallyDisconnected_mono (hd j).2 fun _ hx ↦ hx.2)⟩
  apply hno
  apply enlarge_of_shared hnd (fun _ _ h ↦ (hp h).preimage Subtype.val) he
  intro M N hm hmn hn hnn
  exact (hshare M N hm hmn hn hnn).mono (inter_subset_inter_right _ (subset_iUnion e i))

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
    have h (m : ℕ) : HasPacking m := by
      induction m with
      | zero =>
        exact ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance, hy,
          Fin.elim0, fun i ↦ Fin.elim0 i, fun i ↦ Fin.elim0 i⟩
      | succ _ ih => exact ih.succ
    obtain ⟨W, _, _, _, _, hw, D, hp, hd⟩ := h k
    have hc := countable_iUnion fun i ↦ (hd i).1
    obtain ⟨V, _, _, _, _, hv, f, _, hb, hcl, hdis, _, ht⟩ :=
      refine_family hw D hc fun i ↦ (hd i).2
    refine ⟨V, inferInstance, inferInstance, inferInstance, inferInstance, hv, fun i ↦ f ⁻¹' D i,
      fun _ _ h ↦ (hp h).preimage f, ?_, ?_, ?_, fun i ↦ (ht i).1⟩
    · rw [← preimage_iUnion]
      exact hc.preimage hb.injective
    · rwa [← preimage_iUnion]
    · rwa [← preimage_iUnion]
  · intro h
    obtain ⟨Y, _, _, hn, hb, hd, _⟩ := h 1
    exact ⟨Y, inferInstance, hn, inferInstance, inferInstance, hb, hd⟩

end TopologyByExample.Conj5Bridge
