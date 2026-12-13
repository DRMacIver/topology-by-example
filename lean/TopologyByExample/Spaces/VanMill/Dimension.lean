/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VanMill.Connected
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Strong infinite dimension of large subspaces of a square

A trace meeting every uncountable closed set carries the strong infinite dimension of the
factor. Lift the sides of a sequence of partitions to the square. Only countably many points
can witness failure of the required inclusions, so some horizontal section preserves them all.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology

namespace TopologyByExample.VanMill

variable {X Y : Type} [TopologicalSpace X] [PolishSpace X] [Nontrivial X] [ConnectedSpace X]
  [TopologicalSpace Y] {f : Y → X × X}

omit [TopologicalSpace Y] [PolishSpace X] [Nontrivial X] [ConnectedSpace X] in
private theorem countable_error (hit : Hits (range f)) {C U : Set (X × X)}
    (hc : IsClosed C) (hu : IsOpen U) (h : f ⁻¹' C ⊆ f ⁻¹' U) : (C \ U).Countable := by
  by_contra he
  obtain ⟨_, ⟨hx, hn⟩, y, rfl⟩ := hit _ (hc.sdiff hu) he
  exact hn (h hx)

private theorem lift_partition (hi : IsInducing f) (hit : Hits (range f))
    {A B : Set X} (ha : IsClosed A) (hb : IsClosed B) {L : Set Y}
    (hp : IsPartitionBetween L ((Prod.fst ∘ f) ⁻¹' A) ((Prod.fst ∘ f) ⁻¹' B)) :
    ∃ U V : Set (X × X), IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
      (Prod.fst ⁻¹' A \ U).Countable ∧ (Prod.fst ⁻¹' B \ V).Countable ∧ f ⁻¹' (U ∪ V) = Lᶜ := by
  obtain ⟨-, R, S, hr, hs, hd, har, hbs, he⟩ := hp
  obtain ⟨U, hu, rfl⟩ := hi.isOpen_iff.mp hr
  obtain ⟨V, hv, rfl⟩ := hi.isOpen_iff.mp hs
  refine ⟨U, V, hu, hv, ?_, countable_error hit (ha.preimage continuous_fst) hu har,
    countable_error hit (hb.preimage continuous_fst) hv hbs, he⟩
  refine disjoint_left.mpr fun x hx hx' ↦ ?_
  obtain ⟨_, ⟨hy, hy'⟩, y, rfl⟩ := hit.dense.inter_open_nonempty _
    (hu.inter hv) ⟨x, hx, hx'⟩
  exact disjoint_left.mp hd (show y ∈ f ⁻¹' U from hy) hy'

/-- If the factor is strongly infinite-dimensional, so is any subspace of its square
meeting all uncountable closed sets. -/
public theorem not_weaklyInfiniteDimensional_of_hits (hi : IsInducing f)
    (hit : Hits (range f)) (hd : ¬WeaklyInfiniteDimensionalSpace X) :
    ¬WeaklyInfiniteDimensionalSpace Y := by
  intro hY
  apply hd
  refine ⟨fun A B hAB ↦ ?_⟩
  have hc := continuous_fst.comp hi.continuous
  have hpre (n : ℕ) : IsClosed ((Prod.fst ∘ f) ⁻¹' A n) ∧
      IsClosed ((Prod.fst ∘ f) ⁻¹' B n) ∧
      Disjoint ((Prod.fst ∘ f) ⁻¹' A n) ((Prod.fst ∘ f) ⁻¹' B n) :=
    ⟨(hAB n).1.preimage hc, (hAB n).2.1.preimage hc, (hAB n).2.2.preimage _⟩
  obtain ⟨L, hpart, hempty⟩ := WeaklyInfiniteDimensionalSpace.out _ _ hpre
  choose U V hu hv hdisj hA hB heq using fun n ↦
    lift_partition hi hit (hAB n).1 (hAB n).2.1 (hpart n)
  let W := ⋃ n, U n ∪ V n
  have hcover : (univ \ W).Countable := by
    apply countable_error hit isClosed_univ (isOpen_iUnion fun n ↦ (hu n).union (hv n))
    rw [preimage_iUnion, preimage_univ]
    simp_rw [heq]
    rw [← compl_iInter, hempty, compl_empty]
  let bad := (univ \ W) ∪ (⋃ n, (Prod.fst ⁻¹' A n \ U n) ∪ (Prod.fst ⁻¹' B n \ V n))
  have hbad : bad.Countable := hcover.union (countable_iUnion fun n ↦ (hA n).union (hB n))
  obtain ⟨y, hy⟩ : ∃ y : X, y ∉ Prod.snd '' bad := by
    by_contra! h
    have hu : (univ : Set X).Countable := (hbad.image Prod.snd).mono fun y _ ↦ h y
    exact Cardinal.aleph0_lt_continuum.not_ge
      ((large_open isOpen_univ univ_nonempty).trans hu.le_aleph0)
  let g : X → X × X := fun x ↦ (x, y)
  have hg : Continuous g := continuous_id.prodMk continuous_const
  have good (x : X) : g x ∉ bad := fun hx ↦ hy ⟨g x, hx, rfl⟩
  refine ⟨fun n ↦ (g ⁻¹' (U n ∪ V n))ᶜ, fun n ↦ ?_, ?_⟩
  · refine ⟨((hu n).union (hv n) |>.preimage hg).isClosed_compl, g ⁻¹' U n, g ⁻¹' V n,
      (hu n).preimage hg, (hv n).preimage hg, (hdisj n).preimage g, ?_, ?_, ?_⟩
    · intro x hx
      by_contra hn
      exact good x (.inr (mem_iUnion.mpr ⟨n, Or.inl ⟨hx, hn⟩⟩))
    · intro x hx
      by_contra hn
      exact good x (.inr (mem_iUnion.mpr ⟨n, Or.inr ⟨hx, hn⟩⟩))
    · rw [compl_compl, preimage_union]
  · refine eq_empty_of_forall_notMem fun x hx ↦ good x (.inl ⟨mem_univ _, ?_⟩)
    intro h
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    exact mem_iInter.mp hx n hn

end TopologyByExample.VanMill
