/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.OpenProblems.Solutions.TbeOp0088.Lifting

/-!
# A minimal connected restriction of a two-to-one map

As in Heath's reduction to a crisp restriction, minimize the image with
connected full preimage. Confluence then forces injectivity on each
subcontinuum whose image is a proper part of that minimum.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

open HoustonAndNadlerContinua

private theorem connected_inter {X ι : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [Nonempty ι] (V : ι → Set X) (hd : Directed (· ⊇ ·) V)
    (hc : ∀ i, IsClosed (V i)) (hp : ∀ i, IsConnected (V i)) :
    IsConnected (⋂ i, V i) := by
  have hk (i) := (hc i).isCompact
  refine ⟨IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed V
    hd (fun i => (hp i).1) hk hc, ?_⟩
  apply (isPreconnected_iff_subset_of_fully_disjoint_closed (isClosed_iInter hc)).mpr
  intro A B ha hb hcov hdis
  obtain ⟨U, W, hu, hw, hau, hbw, hd'⟩ := normal_separation ha hb hdis
  obtain ⟨i, hi⟩ := exists_subset_nhds_of_isCompact' hd hk hc
    ((hu.union hw).mem_nhdsSet.mpr (hcov.trans (union_subset_union hau hbw)))
  rcases isPreconnected_iff_subset_of_disjoint.mp (hp i).2 U W hu hw hi
    (by rw [hd'.inter_eq, inter_empty]) with h | h
  · left
    intro x hx
    exact (hcov hx).resolve_right fun hB => disjoint_left.mp hd' (h (mem_iInter.mp hx i)) (hbw hB)
  · right
    intro x hx
    exact (hcov hx).resolve_left fun hA => disjoint_left.mp hd' (hau hA) (h (mem_iInter.mp hx i))

variable {X Y : Type} {f : X → Y}

/-- A fiber can be given by naming its two distinct points. -/
theorem pair (h : IsExactlyKToOne 2 f) (z : Y) :
    ∃ x y, x ≠ y ∧ f x = z ∧ f y = z ∧ ∀ u, f u = z → u = x ∨ u = y := by
  obtain ⟨x, y, he, hp⟩ := Set.ncard_eq_two.mp (h z).2
  have eq (u : X) : f u = z ↔ u = x ∨ u = y := by
    simpa only [mem_preimage, mem_singleton_iff, mem_insert_iff] using
      (show u ∈ f ⁻¹' {z} ↔ u ∈ ({x,y} : Set X) from hp ▸ Iff.rfl)
  exact ⟨x, y, he, (eq x).mpr (.inl rfl), (eq y).mpr (.inr rfl), fun u => (eq u).mp⟩

theorem pair_unique (h : IsExactlyKToOne 2 f) {x y z : X} (hne : x ≠ y)
    (hx : f y = f x) (hz : f z = f x) : z = x ∨ z = y := by
  obtain ⟨a, b, _, _, _, hab⟩ := pair h (f x)
  rcases hab x rfl with ha | ha <;> rcases hab y hx with hb | hb <;>
    rcases hab z hz with hc | hc <;> grind

variable [TopologicalSpace X] [TopologicalSpace Y]

/-- The preimage is connected and a duplicate pair in a subcontinuum forces it
to map onto all of K. -/
structure Reduced (f : X → Y) (K : Set Y) : Prop where
  closed : IsClosed K
  conn : IsConnected K
  pre : IsConnected (f ⁻¹' K)
  inj : ∀ H : Set X, IsCompact H → IsPreconnected H → f '' H ⊆ K → f '' H ≠ K → InjOn f H

variable [CompactSpace X] [T2Space X] [CompactSpace Y] [T2Space Y]

/-- A two-to-one map onto a space with nested intersecting subcontinua has a
minimal connected restriction. -/
theorem reduce [ConnectedSpace X] [ConnectedSpace Y] (hn : HasNestedSubcontinua Y)
    (hf : Continuous f) (h : IsExactlyKToOne 2 f) : ∃ K, Reduced f K := by
  let S : Set (Set Y) := {K | IsClosed K ∧ IsConnected K ∧ IsConnected (f ⁻¹' K)}
  have hs : univ ∈ S := ⟨isClosed_univ, isConnected_univ, by
    rw [preimage_univ]; exact isConnected_univ⟩
  have chain (c : Set (Set Y)) (hc : c ⊆ S) (hd : IsChain (· ⊆ ·) c) (hne : c.Nonempty) :
      ∃ K ∈ S, ∀ s ∈ c, K ⊆ s := by
    let := hne.to_subtype
    have dir : Directed (· ⊇ ·) (fun s : c => s.val) :=
      (show IsChain (· ⊇ ·) c from hd.symm).directedOn.directed_val
    have dir' : Directed (· ⊇ ·) (fun s : c => f ⁻¹' s.val) := by
      intro i j
      obtain ⟨k, hki, hkj⟩ := dir i j
      exact ⟨k, preimage_mono hki, preimage_mono hkj⟩
    have cl (s : c) : IsClosed s.val := (hc s.property).1
    refine ⟨⋂ s : c, s.val, ⟨isClosed_iInter cl, connected_inter _ dir cl
      (fun s => (hc s.property).2.1), ?_⟩, fun s hsc =>
        iInter_subset (fun t : c => t.val) ⟨s, hsc⟩⟩
    rw [preimage_iInter]
    exact connected_inter _ dir' (fun s => (cl s).preimage hf)
      (fun s => (hc s.property).2.2)
  obtain ⟨K, _, hk⟩ := zorn_superset_nonempty S chain univ hs
  obtain ⟨ck, hk', pk⟩ := hk.prop
  refine ⟨K, ck, hk', pk, ?_⟩
  intro H ch hh hsub hne x hx y hy he
  by_contra hxy
  apply hne
  apply Subset.antisymm hsub
  apply hk.le_of_le
  · refine ⟨(ch.image hf).isClosed, ⟨⟨_, mem_image_of_mem _ hx⟩, hh.image _ hf.continuousOn⟩,
      ⟨⟨x, mem_image_of_mem _ hx⟩, ?_⟩⟩
    have reach (a : X) (ha : a ∈ f ⁻¹' (f '' H)) :
        ∃ U ⊆ f ⁻¹' (f '' H), a ∈ U ∧ (U ∩ H).Nonempty ∧ IsPreconnected U := by
      have onto : f '' H ⊆ f '' (f ⁻¹' K) := image_mono (image_subset_iff.mp hsub)
      obtain ⟨U, _, _, hu, hau, heq⟩ := TierS.Op0088.lift_through hn hf
        (ck.preimage hf) pk.2 onto (ch.image hf) (hh.image _ hf.continuousOn)
        (hsub ha) ha
      obtain ⟨z, hz, hz'⟩ := (show f x ∈ f '' U from heq.symm ▸ mem_image_of_mem f hx)
      refine ⟨U, image_subset_iff.mp heq.subset, hau, ⟨z, hz, ?_⟩, hu⟩
      rcases pair_unique h hxy he.symm hz' with rfl | rfl <;> assumption
    refine isPreconnected_of_forall_pair fun a ha b hb => ?_
    obtain ⟨U, us, au, um, uc⟩ := reach a ha
    obtain ⟨V, vs, bv, vm, vc⟩ := reach b hb
    have hs' : H ⊆ f ⁻¹' (f '' H) := subset_preimage_image _ _
    exact ⟨(U ∪ H) ∪ V, union_subset (union_subset us hs') vs, .inl (.inl au), .inr bv,
      (uc.union' um hh).union' (vm.imp fun _ h => ⟨.inr h.2, h.1⟩) vc⟩
  · exact hsub

end TopologyByExample.OpenProblems.Solutions.TbeOp0336
