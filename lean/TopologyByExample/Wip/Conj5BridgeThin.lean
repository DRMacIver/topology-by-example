/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5BridgePacking

/-!
# Thinning disjoint sets with small complements

Each member of the family becomes a dispersion set on adding at most one
point. If one point serves infinitely often, remove it from the space.
Otherwise we can pass to an infinite subfamily whose enlarged sets are
pairwise disjoint. One refinement then makes their union closed discrete.

This file was written by Codex (OpenAI's AI model) working under the direction
of Lucas Wiman.
-/

@[expose] public section

open Set

namespace TopologyByExample.Conj5Bridge

open Conj5Restoration Conj5Spikes

variable {X : Type}

private theorem thin_insert (d : ℕ → Set X) (hp : Pairwise fun i j ↦ Disjoint (d i) (d j))
    (p : ℕ → X) (hf : ∀ x, {i | p i = x}.Finite) :
    ∃ f : ℕ → ℕ, Pairwise fun i j ↦
      Disjoint (insert (p (f i)) (d (f i))) (insert (p (f j)) (d (f j))) := by
  -- If many points land in one member, retain those indices and omit that member.
  have aux : ∃ I : Set ℕ, I.Infinite ∧ ∀ i ∈ I, {j | j ∈ I ∧ p j ∈ d i}.Finite := by
    by_cases h : ∀ i, {j | p j ∈ d i}.Finite
    · exact ⟨univ, infinite_univ, fun i _ ↦ (h i).subset fun _ hj ↦ hj.2⟩
    push Not at h
    obtain ⟨k, hk⟩ := h
    refine ⟨{j | p j ∈ d k} \ {k}, hk.sdiff (finite_singleton _), fun i hi ↦ ?_⟩
    exact finite_empty.subset fun j hj ↦
      (disjoint_left.mp (hp (show i ≠ k from hi.2)) hj.2 hj.1.1).elim
  obtain ⟨I, hI, hi⟩ := aux
  let e (i : ℕ) := insert (p i) (d i)
  let r (i j : ℕ) := Disjoint (e i) (e j)
  have : Std.Symm r := ⟨fun _ _ h ↦ Disjoint.symm h⟩
  have bad (i) (hiI : i ∈ I) : {j | j ∈ I ∧ ¬r i j}.Finite := by
    have hs : {j | p i ∈ d j}.Subsingleton :=
      fun _ hj _ hk ↦ by_contra fun h ↦ disjoint_left.mp (hp h) hj hk
    refine ((((hf (p i)).union hs.finite).union (hi i hiI)).insert i).subset ?_
    intro j hj
    by_contra hn
    apply hj.2
    refine disjoint_left.mpr ?_
    rintro x (rfl | hx) (he | hy)
    · exact hn (Or.inr (Or.inl (Or.inl he.symm)))
    · exact hn (Or.inr (Or.inl (Or.inr hy)))
    · exact hn (Or.inr (Or.inr ⟨hj.1, he ▸ hx⟩))
    · exact disjoint_left.mp (hp (fun h ↦ hn (Or.inl h.symm))) hx hy
  obtain ⟨f, _, h⟩ := exists_seq_of_forall_finset_exists' (· ∈ I) r (by
    intro s hs
    have hfin : (⋃ i ∈ (s : Set ℕ), {j | j ∈ I ∧ ¬r i j}).Finite :=
      s.finite_toSet.biUnion fun i h ↦ bad i (hs i h)
    obtain ⟨j, hj, hj'⟩ := hI.exists_notMem_finite hfin
    exact ⟨j, hj, fun i h ↦ by_contra fun hn ↦ hj' (mem_iUnion₂.mpr ⟨i, h, hj, hn⟩)⟩)
  exact ⟨f, h⟩

variable [TopologicalSpace X] [PolishSpace X] [BiconnectedSpace X] {Y : Set X}

/-- A countable family of disjoint countable dispersion sets on a Polish
subcandidate can be made closed discrete in a single witness. -/
theorem infinite_of_dispersions (hy : Good Y) (d : ℕ → Set X) (hd : ∀ i, (d i).Countable)
    (hp : Pairwise fun i j ↦ Disjoint (d i) (d j))
    (ht : ∀ i, IsTotallyDisconnected (Y \ d i)) : InfiniteDiscrete := by
  obtain ⟨_, hconn, hn, hnd⟩ := hy.profile
  have : Nontrivial Y := hn.coe_sort
  have : BiconnectedSpace Y := biconnectedSpace_of_isPreconnected hconn.isPreconnected
  let D : ℕ → Set Y := fun i ↦ Subtype.val ⁻¹' d i
  have hc : (⋃ i, D i).Countable :=
    countable_iUnion fun i ↦ (hd i).preimage Subtype.val_injective
  obtain ⟨V, _, _, _, _, hv, f, _, hb, hcl, hdis, _, hf⟩ :=
    refine_family hnd D hc fun i ↦ dispersion_subtype (ht i)
  refine ⟨V, inferInstance, inferInstance, inferInstance, inferInstance, hv, fun i ↦ f ⁻¹' D i,
    fun _ _ h ↦ ((hp h).preimage Subtype.val).preimage f, ?_, ?_, ?_, fun i ↦ (hf i).1⟩
  · rw [← preimage_iUnion]
    exact hc.preimage hb.injective
  · rwa [← preimage_iUnion]
  · rwa [← preimage_iUnion]

/-- It suffices for each member to disperse the same Polish subcandidate
after an additional finite deletion that may depend on the member. -/
theorem infinite_of_small_complements (hy : Good Y) (d : ℕ → Set X)
    (hd : ∀ i, (d i).Countable) (hp : Pairwise fun i j ↦ Disjoint (d i) (d j))
    (hs : ∀ i, Small (Y \ d i)) : InfiniteDiscrete := by
  have hpt (i) : ∃ x : X, IsTotallyDisconnected (Y \ insert x (d i)) := by
    obtain ⟨F, hf, ht⟩ := small_iff_subsingleton_dispersion.mp (hs i)
    obtain ⟨x, hx⟩ : ∃ x, F ⊆ {x} := by
      rcases F.eq_empty_or_nonempty with h | ⟨x, hx⟩
      · obtain ⟨x, _⟩ := hy.nontrivial.nonempty
        exact ⟨x, h ▸ empty_subset _⟩
      · exact ⟨x, fun _ hy ↦ hf hy hx⟩
    exact ⟨x, totallyDisconnected_mono ht fun _ h ↦
      ⟨⟨h.1, fun h' ↦ h.2 (Or.inr h')⟩, fun h' ↦ h.2 (Or.inl (hx h'))⟩⟩
  choose p ht using hpt
  by_cases hf : ∀ x, {i | p i = x}.Finite
  · obtain ⟨f, h⟩ := thin_insert d hp p hf
    exact infinite_of_dispersions hy _ (fun i ↦ (hd (f i)).insert (p (f i))) h
      (fun i ↦ ht (f i))
  push Not at hf
  obtain ⟨x, hx⟩ := hf
  let f := hx.natEmbedding _
  refine infinite_of_dispersions (hy.diff_finite (finite_singleton x))
    (fun i ↦ d (f i)) (fun i ↦ hd (f i))
    (fun _ _ h ↦ hp ((Subtype.val_injective.comp f.injective).ne h)) ?_
  intro i
  have h := ht (f i)
  rw [show p (f i) = x from (f i).property] at h
  exact totallyDisconnected_mono h fun _ hy ↦
    ⟨hy.1.1, fun h' ↦ h'.elim hy.1.2 hy.2⟩

end TopologyByExample.Conj5Bridge
