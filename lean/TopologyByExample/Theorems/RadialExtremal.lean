/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.SparseTwin083
import TopologyByExample.Theorems.Connectedness

/-!
# Radial extremally disconnected spaces are locally connected

At a point take a maximal disjoint family of open sets whose closures
miss the point. A linearly ordered net from their union cannot approach the
point. Indeed the labels of the sets it visits eventually avoid each fixed label.
Split these visits into two cofinal parts with disjoint labels by packing the
index order with disjoint intervals. The two unions would be disjoint open sets
with intersecting closures.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open Set Filter Topology

namespace TopologyByExample.RadialExtremal

/-- A net eventually avoiding each label has two disjoint cofinal sets of labels. -/
private theorem split {I L : Type*} [LinearOrder I] [Nonempty I] (f : I → L)
    (avoid : ∀ i, ∀ᶠ j in atTop, f j ≠ f i) :
    ∃ A : Set L, (∀ k, ∃ i ≥ k, f i ∈ A) ∧ ∀ k, ∃ i ≥ k, f i ∉ A := by
  classical
  choose b hb using fun i ↦ eventually_atTop.1 (avoid i)
  have lt (i : I) : i < b i := lt_of_not_ge fun h ↦ hb i i h rfl
  let J := fun i ↦ Icc i (b (b i))
  have ends (i : I) : b (b i) ∈ J i := ⟨((lt i).trans (lt _)).le, le_rfl⟩
  have starts (i : I) : i ∈ J i := ⟨le_rfl, ((lt i).trans (lt _)).le⟩
  obtain ⟨M, hM, hd, hm⟩ := exists_maximal_disjoint_subfamily (range J)
  have far (k : I) : ∃ i, J i ∈ M ∧ k ≤ b (b i) := by
    by_contra! h
    have hk : J k ∈ M := hm _ (mem_range_self _) fun V hv ↦ by
      obtain ⟨i, rfl⟩ := hM hv
      exact disjoint_left.2 fun j hj hj' ↦ (h i hv).not_ge (hj.1.trans hj'.2)
    exact (h k hk).not_ge (starts k).2
  have later (k : I) : ∃ i ≥ k, J i ∈ M := by
    obtain ⟨i, hi, hki⟩ := far k
    obtain ⟨j, hj, hij⟩ := far (b (b (b i)))
    have hlt := (lt _).trans_le hij
    have hn : J i ≠ J j := fun e ↦ hlt.not_ge
      (show b (b j) ∈ J i from e.symm ▸ ends j).2
    have h : b (b i) < j := lt_of_not_ge fun h ↦
      disjoint_left.1 (hd hi hj hn) (ends i) ⟨h, hlt.le⟩
    exact ⟨j, hki.trans h.le, hj⟩
  refine ⟨f '' {i | J i ∈ M}, fun k ↦ ?_, fun k ↦ ?_⟩
  · obtain ⟨i, hi, hm'⟩ := later k
    exact ⟨i, hi, i, hm', rfl⟩
  · obtain ⟨i, hi, hm'⟩ := later k
    refine ⟨b i, hi.trans (lt i).le, ?_⟩
    rintro ⟨j, hj, he⟩
    change J j ∈ M at hj
    rcases le_total (b (b i)) j with h | h
    · exact hb (b i) j h he
    have hji : j ≤ i := by
      by_contra! h'
      have hn : J i ≠ J j := fun e ↦ h'.not_ge
        (show i ∈ J j from e ▸ starts i).1
      exact disjoint_left.1 (hd hm' hj hn) ⟨h'.le, h⟩ (starts j)
    rcases hji.eq_or_lt with e | h'
    · subst j
      exact hb i (b i) le_rfl he.symm
    have hn : J i ≠ J j := fun e ↦ h'.not_ge
      (show j ∈ J i from e.symm ▸ starts j).1
    have hlt : b (b j) < i := lt_of_not_ge fun hle ↦
      disjoint_left.1 (hd hm' hj hn) (starts i) ⟨hji, hle⟩
    exact hb j (b i) ((lt _).trans (hlt.trans (lt i))).le he.symm

/-- Each point has an open neighbourhood all of whose nonempty open parts
have that point in their closure. -/
public theorem neighbourhood {X : Type*} [TopologicalSpace X]
    [he : ExtremallyDisconnected X] [hr : RadialSpace X] (x : X) :
    ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ ∀ U : Set X, IsOpen U → (W ∩ U).Nonempty → x ∈ closure U := by
  classical
  let F := {U : Set X | IsOpen U ∧ x ∉ closure U}
  obtain ⟨M, hM, hd, hm⟩ := exists_maximal_disjoint_subfamily F
  suffices hx : x ∉ closure (⋃₀ M) by
    refine ⟨_, isClosed_closure.isOpen_compl, hx, ?_⟩
    rintro U hu ⟨y, hy, hyu⟩
    by_contra h
    let V := U ∩ (closure (⋃₀ M))ᶜ
    have hmem : V ∈ M := by
      apply hm
      · exact ⟨hu.inter isClosed_closure.isOpen_compl,
          fun hz ↦ h (closure_mono inter_subset_left hz)⟩
      · exact fun T ht ↦ disjoint_left.2 fun z hz hzt ↦
          hz.2 (subset_closure (mem_sUnion_of_mem hzt ht))
    exact hy (subset_closure (mem_sUnion_of_mem (show y ∈ V from ⟨hyu, hy⟩) hmem))
  intro hx
  obtain ⟨S, hne, hl, _, hs, ht⟩ := hr.out _ x hx
  choose f hf hfin using fun i : S ↦ mem_sUnion.1 (hs i.property)
  have avoid (i : S) : ∀ᶠ j in atTop, f j ≠ f i := by
    filter_upwards [ht (isClosed_closure.isOpen_compl.mem_nhds (hM (hf i)).2)] with j hj
    exact fun e ↦ hj (subset_closure (e ▸ hfin j : j.val ∈ f i))
  obtain ⟨A, ha, hb⟩ := split f avoid
  let V := ⋃₀ (M ∩ A)
  have hv : IsOpen V := isOpen_sUnion fun U h ↦ (hM h.1).1
  have hxv : x ∈ closure V := by
    rw [mem_closure_iff]
    intro U hu hx'
    obtain ⟨k, hk⟩ := eventually_atTop.1 (ht (hu.mem_nhds hx'))
    obtain ⟨i, hi, hia⟩ := ha k
    exact ⟨i.val, hk i hi, mem_sUnion_of_mem (hfin i) ⟨hf i, hia⟩⟩
  obtain ⟨k, hk⟩ := eventually_atTop.1 (ht ((he.open_closure V hv).mem_nhds hxv))
  obtain ⟨i, hi, hia⟩ := hb k
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.1 (hk i hi) (f i) (hM (hf i)).1 (hfin i)
  obtain ⟨U, hu, hzu⟩ := mem_sUnion.1 hz'
  exact disjoint_left.1 (hd (hf i) hu.1 (fun e ↦ hia (e.symm ▸ hu.2))) hz hzu

/-- Every radial extremally disconnected space is locally connected. -/
public theorem locallyConnected {X : Type*} [TopologicalSpace X]
    [he : ExtremallyDisconnected X] [RadialSpace X] : LocallyConnectedSpace X := by
  apply locallyConnectedSpace_iff_subsets_isOpen_isConnected.2
  intro x U hu
  obtain ⟨W, hw, hx, h⟩ := neighbourhood x
  have hxo : x ∈ interior U := mem_interior_iff_mem_nhds.2 hu
  have ho := hw.inter (isOpen_interior (s := U))
  refine ⟨W ∩ interior U, inter_subset_right.trans interior_subset, ho, ⟨hx, hxo⟩,
    ⟨x, hx, hxo⟩, IsPreirreducible.isPreconnected ?_⟩
  rintro A B ha hb ⟨a, ha', haa⟩ ⟨b, hb', hbb⟩
  have hxA := h _ (ho.inter ha) ⟨a, ha'.1, ha', haa⟩
  have hxB := h _ (ho.inter hb) ⟨b, hb'.1, hb', hbb⟩
  obtain ⟨y, hy, hyb⟩ := mem_closure_iff.1 hxB _ (he.open_closure _ (ho.inter ha)) hxA
  obtain ⟨z, hz, hza⟩ := mem_closure_iff.1 hy _ (ho.inter hb) hyb
  exact ⟨z, hz.1, hza.2, hz.2⟩

/-- The Hausdorff case. -/
public theorem discrete {X : Type*} [TopologicalSpace X] [T2Space X]
    [ExtremallyDisconnected X] [RadialSpace X] : DiscreteTopology X := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  obtain ⟨W, hw, hx, h⟩ := neighbourhood x
  have hsub : W ⊆ {x} := by
    intro y hy
    by_contra hne
    obtain ⟨V, U, hv, hu, hyv, hxu, hd⟩ := t2_separation (show y ≠ x from hne)
    obtain ⟨z, hz, hzv⟩ := mem_closure_iff.1 (h _ hv ⟨y, hy, hyv⟩) U hu hxu
    exact disjoint_left.1 hd hzv hz
  rwa [← hsub.antisymm (singleton_subset_iff.mpr hx)]

end TopologyByExample.RadialExtremal
