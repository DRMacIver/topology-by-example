/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubOstaszewski.Space

/-!
# Systems of neighbourhoods on a well-order

Attach to each point `a` of a well-order a decreasing sequence of sets `N a n` which contain `a` and
are bounded by `a`, such that distinct points have disjoint sets, and such that each difference
`N a m \ N a n` is a finite union of sets attached to smaller points. These sets are a base of
compact open sets of a locally compact Hausdorff topology, and compactness does not appear in the
conditions. If moreover every uncountable set meets all the sets `N a n`, for all but countably many
`a`, then the space is sub-Ostaszewski.

The conditions other than the last concern only finite sets, so they do not depend on
the model of set theory in which they are evaluated.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Topology

universe u

namespace TopologyByExample.NeighbourhoodSystem

variable {X : Type u} [LinearOrder X]

/-- The conditions on the sets attached to a point `a`. -/
structure IsRow (N : X → ℕ → Set X) (a : X) : Prop where
  /-- The sets contain the point. -/
  mem (n : ℕ) : a ∈ N a n
  /-- The point is the largest member of its sets. -/
  le {n : ℕ} {b : X} (hb : b ∈ N a n) : b ≤ a
  /-- The sets decrease. -/
  anti {m n : ℕ} (h : m ≤ n) : N a n ⊆ N a m
  /-- The point is separated from each smaller point. -/
  disjoint {b : X} (hb : b < a) : ∃ n, Disjoint (N a n) (N b n)
  /-- Differences are finite unions of earlier sets. -/
  sdiff (m n : ℕ) : ∃ s : Finset (X × ℕ), (∀ p ∈ s, p.1 < a) ∧
    N a m \ N a n = ⋃ p ∈ s, N p.1 p.2

/-- A system of neighbourhoods. -/
@[expose] def IsSystem (N : X → ℕ → Set X) : Prop := ∀ a, IsRow N a

/-- A system in which each uncountable set meets every neighbourhood of all but countably many
points. -/
@[expose] def IsDenseSystem (N : X → ℕ → Set X) : Prop :=
  IsSystem N ∧ ∀ Y : Set X, ¬ Y.Countable → ∃ c, ∀ a, c < a → ∀ n, (N a n ∩ Y).Nonempty

/-- The topology given by a system. -/
@[expose, reducible] def topology (N : X → ℕ → Set X) (h : IsSystem N) : TopologicalSpace X where
  IsOpen U := ∀ a ∈ U, ∃ n, N a n ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter U V hU hV a ha := by
    obtain ⟨m, hm⟩ := hU a ha.1
    obtain ⟨n, hn⟩ := hV a ha.2
    exact ⟨max m n, subset_inter (((h a).anti (le_max_left _ _)).trans hm)
      (((h a).anti (le_max_right _ _)).trans hn)⟩
  isOpen_sUnion S hS a := by
    rintro ⟨U, hU, ha⟩
    obtain ⟨n, hn⟩ := hS U hU a ha
    exact ⟨n, hn.trans (subset_sUnion_of_mem hU)⟩

namespace IsSystem

variable {N : X → ℕ → Set X} (h : IsSystem N)

include h

private theorem iInter_eq {a b : X} (hb : ∀ n, b ∈ N a n) : b = a := by
  by_contra hne
  obtain ⟨n, hn⟩ := (h a).disjoint (((h a).le (hb 0)).lt_of_ne hne)
  exact disjoint_left.mp hn (hb n) ((h b).mem n)

variable [WellFoundedLT X]

/-- Each set of the system is open. -/
theorem isOpen (a : X) (n : ℕ) : IsOpen[topology N h] (N a n) := by
  induction a using WellFoundedLT.induction generalizing n with
  | ind a ih =>
    intro b hb
    by_cases hba : b = a
    · exact ⟨n, hba ▸ subset_rfl⟩
    obtain ⟨m, hm⟩ : ∃ m, b ∉ N a m := by
      by_contra! hc
      exact hba (h.iInter_eq hc)
    obtain ⟨s, hs, he⟩ := (h a).sdiff n m
    have hb' : b ∈ ⋃ p ∈ s, N p.1 p.2 := he ▸ ⟨hb, hm⟩
    obtain ⟨p, hp, hbp⟩ := mem_iUnion₂.mp hb'
    obtain ⟨k, hk⟩ := ih p.1 (hs p hp) p.2 b hbp
    refine ⟨k, hk.trans fun x hx ↦ ?_⟩
    have hx' : x ∈ N a n \ N a m := he ▸ mem_iUnion₂.mpr ⟨p, hp, hx⟩
    exact hx'.1

/-- The sets attached to a point are a base of its neighbourhoods. -/
theorem hasBasis (a : X) :
    (@nhds X (topology N h) a).HasBasis (fun _ : ℕ ↦ True) (N a) := by
  let _ := topology N h
  refine ⟨fun t ↦ ⟨fun ht ↦ ?_, fun ⟨n, _, hn⟩ ↦
    Filter.mem_of_superset ((h.isOpen a n).mem_nhds ((h a).mem n)) hn⟩⟩
  obtain ⟨U, hUt, hU, ha⟩ := mem_nhds_iff.mp ht
  obtain ⟨n, hn⟩ := hU a ha
  exact ⟨n, trivial, hn.trans hUt⟩

/-- Each set of the system is compact. -/
theorem isCompact (a : X) (n : ℕ) : @IsCompact X (topology N h) (N a n) := by
  let _ := topology N h
  induction a using WellFoundedLT.induction generalizing n with
  | ind a ih =>
    rw [isCompact_iff_ultrafilter_le_nhds']
    intro f hf
    by_cases hc : ∀ m, N a m ∈ f
    · exact ⟨a, (h a).mem n, (h.hasBasis a).ge_iff.mpr fun m _ ↦ hc m⟩
    push Not at hc
    obtain ⟨m, hm⟩ := hc
    obtain ⟨s, hs, he⟩ := (h a).sdiff n m
    have hd : N a n \ N a m ∈ f := Filter.inter_mem hf (Ultrafilter.compl_mem_iff_notMem.mpr hm)
    have hK : IsCompact (N a n \ N a m) := he ▸ s.isCompact_biUnion fun p hp ↦ ih p.1 (hs p hp) p.2
    obtain ⟨x, hx, hfx⟩ := isCompact_iff_ultrafilter_le_nhds'.mp hK f hd
    exact ⟨x, hx.1, hfx⟩

/-- The topology of a system is Hausdorff. -/
theorem t2Space : @T2Space X (topology N h) := by
  let _ := topology N h
  refine ⟨fun a b hab ↦ ?_⟩
  obtain ⟨n, hn⟩ : ∃ n, Disjoint (N a n) (N b n) := by
    rcases hab.lt_or_gt with hlt | hlt
    · exact ((h b).disjoint hlt).imp fun _ hd ↦ hd.symm
    · exact (h a).disjoint hlt
  exact ⟨_, _, h.isOpen a n, h.isOpen b n, (h a).mem n, (h b).mem n, hn⟩

/-- The topology of a system is locally compact. -/
theorem locallyCompactSpace : @LocallyCompactSpace X (topology N h) := by
  let _ := topology N h
  exact .of_hasBasis h.hasBasis fun a n _ ↦ h.isCompact a n

omit [WellFoundedLT X] in
/-- Initial segments are open. -/
theorem isOpen_Iio (a : X) : IsOpen[topology N h] (Iio a) :=
  fun b hb ↦ ⟨0, fun _ hx ↦ ((h b).le hx).trans_lt hb⟩

/-- A compact open set is a finite union of sets of the system. -/
theorem exists_finset_of_isCompact {K : Set X} (hK : @IsCompact X (topology N h) K)
    (hKo : IsOpen[topology N h] K) :
    ∃ s : Finset (X × ℕ), (∀ p ∈ s, p.1 ∈ K) ∧ K = ⋃ p ∈ s, N p.1 p.2 := by
  classical
  let _ := topology N h
  choose! n hn using hKo
  obtain ⟨t, htK, ht⟩ := hK.elim_nhds_subcover (fun a ↦ N a (n a))
    fun a _ ↦ (h.hasBasis a).mem_of_mem trivial
  refine ⟨t.image fun a ↦ (a, n a), fun p hp ↦ ?_, Subset.antisymm (ht.trans ?_) ?_⟩
  · obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hp
    exact htK a ha
  · exact iUnion₂_subset fun a ha x hx ↦
      mem_iUnion₂.mpr ⟨(a, n a), Finset.mem_image_of_mem _ ha, hx⟩
  · refine iUnion₂_subset fun p hp ↦ ?_
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hp
    exact hn a (htK a ha)

end IsSystem

/-- A dense system on an uncountable well-order with countable initial segments gives a
sub-Ostaszewski space. -/
theorem IsDenseSystem.isSubOstaszewski {N : X → ℕ → Set X} (h : IsDenseSystem N)
    [WellFoundedLT X] [Uncountable X] (hc : ∀ a : X, (Iio a).Countable) :
    @IsSubOstaszewski X (topology N h.1) _ := by
  let _ := topology N h.1
  refine ⟨inferInstance, inferInstance, hc, h.1.isOpen_Iio, h.1.t2Space, h.1.locallyCompactSpace,
    fun Y hY ↦ ?_⟩
  obtain ⟨c, hc'⟩ := h.2 Y hY
  refine ((hc c).union (countable_singleton c)).mono fun a ha ↦ ?_
  by_contra hac
  refine ha ((mem_closure_iff_nhds_basis (h.1.hasBasis a)).mpr fun n _ ↦ ?_)
  obtain ⟨x, hx, hxY⟩ := hc' a (not_le.mp fun hle ↦ hac (hle.lt_or_eq.imp id id)) n
  exact ⟨x, hxY, hx⟩

end TopologyByExample.NeighbourhoodSystem
