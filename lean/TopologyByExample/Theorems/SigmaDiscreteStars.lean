/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.FunctionallyCountable
public import TopologyByExample.Theorems.StarFiniteImages
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Sequences
import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# Discrete layers and strong star-compactness

A sequence taking infinitely many distinct values under a continuous
map to a Hausdorff space has a cluster point. Closed sets have countably
compact images. For any closed set with uncountable real image,
one can omit a prescribed discrete layer and keep a closed subset with
uncountable image. Repeating this along a countable cover would produce
a descending sequence of closed sets with empty intersection, yet the
cluster point argument gives a common point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.StarCover.StronglyStarCompact

variable {X : Type*} [TopologicalSpace X]

section Hausdorff

variable {Y : Type*} [TopologicalSpace Y] [T2Space Y] {f : X → Y}

/-- A sequence with infinitely many distinct values in a Hausdorff image
has a cluster point in the domain. -/
theorem exists_cluster_of_infinite_image (h : StronglyStarCompact X) (hf : Continuous f)
    {x : ℕ → X} (hi : (range (f ∘ x)).Infinite) : ∃ z, MapClusterPt z atTop x := by
  by_contra! hn
  apply hi
  refine h.finite_values hf (x := x) ?_
  intro z
  by_contra! hz
  apply hn z
  refine mapClusterPt_iff_frequently.mpr fun U hu ↦ ?_
  rw [← Nat.cofinite_eq_atTop, frequently_cofinite_iff_infinite]
  refine (show {n | (({x n} : Set X) ∩ U).Nonempty}.Infinite from hz U hu).mono ?_
  rintro n ⟨_, rfl, hx⟩
  exact hx

/-- Under a continuous map to a Hausdorff space all closed sets have countably
compact images. -/
theorem isCountablyCompact_image_of_isClosed (h : StronglyStarCompact X) (hf : Continuous f)
    {F : Set X} (hc : IsClosed F) : IsCountablyCompact (f '' F) := by
  refine isCountablyCompact_iff_seq_clusterPt.mpr fun y hy ↦ ?_
  obtain ⟨N, hN⟩ := eventually_atTop.mp hy
  choose x hx he using fun n ↦ hN (n + N) (Nat.le_add_left _ _)
  have hcl : ∃ t ∈ f '' F, MapClusterPt t atTop (f ∘ x) := by
    by_cases hfin : (range (f ∘ x)).Finite
    · obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hfin.isCompact.exists_mapClusterPt_of_frequently
        (l := atTop) (f := f ∘ x) (Eventually.of_forall mem_range_self).frequently
      exact ⟨_, mem_image_of_mem _ (hx n), hn⟩
    obtain ⟨z, hz⟩ := h.exists_cluster_of_infinite_image hf (x := x) hfin
    exact ⟨_, mem_image_of_mem _ (hc.mem_of_mapClusterPt hz (Eventually.of_forall hx)),
      hz.continuousAt_comp hf.continuousAt⟩
  obtain ⟨t, ht, ht'⟩ := hcl
  rw [show f ∘ x = y ∘ (fun n ↦ n + N) from funext he] at ht'
  exact ⟨t, ht, ht'.of_comp (tendsto_add_atTop_nat N)⟩

/-- Every continuous map to a sequential Hausdorff space is closed. -/
theorem isClosedMap [SequentialSpace Y] (h : StronglyStarCompact X) (hf : Continuous f) :
    IsClosedMap f := by
  intro F hc
  refine IsSeqClosed.isClosed fun y t hy ht ↦ ?_
  obtain ⟨s, hs, hs'⟩ := isCountablyCompact_iff_seq_clusterPt.mp
    (h.isCountablyCompact_image_of_isClosed hf hc) y (Eventually.of_forall hy)
  exact eq_of_nhds_neBot (hs'.clusterPt.mono ht).neBot ▸ hs

/-- Decreasing closed sets on each of which a continuous function assumes
infinitely many values have a common point. -/
theorem nonempty_iInter_of_infinite_images (h : StronglyStarCompact X) (hf : Continuous f)
    {F : ℕ → Set X} (hc : ∀ n, IsClosed (F n)) (hm : Antitone F)
    (hi : ∀ n, (f '' F n).Infinite) : (⋂ n, F n).Nonempty := by
  let R (p q : ℕ × X) := p.1 ≠ q.1 ∧ f p.2 ≠ f q.2
  have : Std.Symm R := ⟨fun _ _ h ↦ ⟨h.1.symm, h.2.symm⟩⟩
  have step (S : Finset (ℕ × X)) (_ : ∀ p ∈ S, p.2 ∈ F p.1) :
      ∃ q : ℕ × X, q.2 ∈ F q.1 ∧ ∀ p ∈ S, R p q := by
    obtain ⟨n, hn⟩ := (S.finite_toSet.image Prod.fst).exists_notMem
    obtain ⟨_, ⟨x, hx, rfl⟩, hfx⟩ :=
      (hi n).exists_notMem_finite (S.finite_toSet.image fun p ↦ f p.2)
    exact ⟨(n, x), hx, fun p hp ↦
      ⟨fun he ↦ hn ⟨p, hp, he⟩, fun he ↦ hfx ⟨p, hp, he⟩⟩⟩
  obtain ⟨p, hp, hr⟩ := exists_seq_of_forall_finset_exists' _ R step
  have he : Injective (fun n ↦ (p n).1) := fun _ _ he ↦ by_contra fun hn ↦ (hr hn).1 he
  have hq : Injective (fun n ↦ f (p n).2) := fun _ _ he ↦ by_contra fun hn ↦ (hr hn).2 he
  obtain ⟨z, hz⟩ := h.exists_cluster_of_infinite_image hf (x := fun n ↦ (p n).2)
    (infinite_range_of_injective hq)
  have ht := he.tendsto_cofinite
  rw [Nat.cofinite_eq_atTop] at ht
  refine ⟨z, mem_iInter.mpr fun n ↦ (hc n).mem_of_mapClusterPt hz ?_⟩
  exact (ht.eventually (eventually_ge_atTop n)).mono fun i hi ↦ hm hi (hp i)

end Hausdorff

variable {f : X → ℝ}

private theorem lift_limit (h : StronglyStarCompact X) (hf : Continuous f)
    {F D : Set X} (hc : IsClosed F) {U : D → Set X} (ho : ∀ a, IsOpen (U a))
    (hu : ∀ a, U a ∩ D = {a.val}) {t : ℝ} (ht : t ∈ closure (f '' (F ∩ D) \ {t})) :
    t ∈ f '' (F \ ⋃ a, U a) := by
  obtain ⟨v, hv, hvlim⟩ := mem_closure_iff_seq_limit.mp ht
  choose x hx he using fun n ↦ (hv n).1
  have ht' : Tendsto (f ∘ x) atTop (𝓝 t) := (show f ∘ x = v from funext he).symm ▸ hvlim
  have hne (n) : f (x n) ≠ t := fun h ↦ (hv n).2 ((he n).symm.trans h)
  have hi : (range (f ∘ x)).Infinite := by
    intro hfin
    obtain ⟨n, hn⟩ := hfin.isClosed.mem_of_tendsto ht' (Eventually.of_forall mem_range_self)
    exact hne n hn
  obtain ⟨z, hz⟩ := h.exists_cluster_of_infinite_image hf hi
  have hzt : f z = t :=
    eq_of_nhds_neBot ((hz.continuousAt_comp hf.continuousAt).clusterPt.mono ht').neBot
  refine ⟨z, ⟨hc.mem_of_mapClusterPt hz (Eventually.of_forall fun n ↦ (hx n).1), ?_⟩, hzt⟩
  intro hm
  obtain ⟨a, ha⟩ := mem_iUnion.mp hm
  have hfreq : ∃ᶠ n in atTop, f (x n) = f a :=
    (mapClusterPt_iff_frequently.mp hz _ ((ho a).mem_nhds ha)).mono fun n hn ↦
      congrArg f (show x n ∈ ({a.val} : Set X) from
        hu a ▸ (show x n ∈ U a ∩ D from ⟨hn, (hx n).2⟩))
  obtain ⟨n, hn⟩ := hfreq.exists
  exact hne n (hn.trans (tendsto_nhds_unique_of_frequently_eq ht' tendsto_const_nhds hfreq).symm)

private theorem countable_closure_sdiff {A B : Set ℝ}
    (h : ∀ t, t ∈ closure (A \ {t}) → t ∈ B) : (closure A \ B).Countable := by
  apply (HereditarilyLindelofSpace.isLindelof _).countable_of_isDiscrete
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro t ht
  have hsub : closure A ⊆ closure (A \ {t}) ∪ ({t} : Set ℝ) := by
    refine closure_minimal (fun x hx ↦ ?_) (isClosed_closure.union isClosed_singleton)
    by_cases he : x = t
    · exact Or.inr he
    exact Or.inl (subset_closure ⟨hx, he⟩)
  exact ⟨_, isClosed_closure.isOpen_compl, Subset.antisymm
    (fun _ hx ↦ (hsub hx.2.1).resolve_left hx.1)
    (singleton_subset_iff.mpr ⟨fun he ↦ ht.2 (h t he), ht⟩)⟩

/-- From a closed set with uncountable real image remove a discrete subspace
while retaining a closed subset with uncountable image. -/
theorem exists_closed_avoiding_discrete (h : StronglyStarCompact X) (hf : Continuous f)
    {F D : Set X} (hc : IsClosed F) (hi : ¬ (f '' F).Countable) (hd : IsDiscrete D) :
    ∃ G : Set X, IsClosed G ∧ G ⊆ F ∧ Disjoint G D ∧ ¬ (f '' G).Countable := by
  by_contra hn
  have hsmall (G : Set X) (hgc : IsClosed G) (hs : G ⊆ F) (hg : Disjoint G D) :
      (f '' G).Countable := by_contra fun hl ↦ hn ⟨G, hgc, hs, hg, hl⟩
  choose U ho hu using fun a : D ↦ isDiscrete_iff_forall_mem_exists_isOpen.mp hd a a.property
  let G := F \ ⋃ a, U a
  have hg : (f '' G).Countable := by
    refine hsmall G (hc.sdiff (isOpen_iUnion ho)) sdiff_subset (disjoint_left.mpr ?_)
    intro x hx hd
    let a : D := ⟨x, hd⟩
    have hm : x ∈ U a ∩ D := (hu a).symm ▸ mem_singleton a.val
    exact hx.2 (mem_iUnion.mpr ⟨a, hm.1⟩)
  let T := closure (f '' (F ∩ D))
  have ht : (T \ f '' G).Countable :=
    countable_closure_sdiff fun _ hy ↦ h.lift_limit hf hc ho hu hy
  obtain ⟨V, hv, he⟩ := (show IsClosed T from isClosed_closure).isGδ.eq_iInter_nat
  have hsub (n : ℕ) : T ⊆ V n := he.subset.trans (iInter_subset V n)
  have hrest (n : ℕ) : (f '' (F \ f ⁻¹' V n)).Countable := by
    refine hsmall _ (hc.sdiff ((hv n).preimage hf)) sdiff_subset (disjoint_left.mpr ?_)
    exact fun x hx hx' ↦ hx.2 (hsub n (subset_closure ⟨x, ⟨hx.1, hx'⟩, rfl⟩))
  apply hi
  refine ((hg.union ht).union (countable_iUnion hrest)).mono ?_
  rintro _ ⟨x, hx, rfl⟩
  by_cases hxt : f x ∈ T
  · by_cases hxg : f x ∈ f '' G
    · exact Or.inl (Or.inl hxg)
    exact Or.inl (Or.inr ⟨hxt, hxg⟩)
  rw [he, mem_iInter] at hxt
  obtain ⟨n, hn⟩ := not_forall.mp hxt
  exact Or.inr (mem_iUnion.mpr ⟨n, x, ⟨hx, hn⟩, rfl⟩)

/-- A strongly star-compact space covered by countably many discrete subspaces
is functionally countable. -/
theorem functionallyCountable_of_sigmaDiscrete [SigmaDiscreteSpace X]
    (h : StronglyStarCompact X) : FunctionallyCountable X := by
  intro f hf
  by_contra hn
  obtain ⟨D, hcov, hd⟩ := SigmaDiscreteSpace.out (X := X)
  let P := {A : Set X // IsClosed A ∧ ¬ (f '' A).Countable}
  have step (n : ℕ) (A : P) : ∃ B : P, B.val ⊆ A.val ∧ Disjoint B.val (D n) := by
    obtain ⟨B, hc, hs, hdis, hi⟩ :=
      h.exists_closed_avoiding_discrete hf A.property.1 A.property.2 (hd n)
    exact ⟨⟨B, hc, hi⟩, hs, hdis⟩
  choose next hsub hdis using step
  let F : ℕ → P := Nat.rec ⟨univ, isClosed_univ, by rwa [image_univ]⟩ next
  have hm : Antitone (fun n ↦ (F n).val) := antitone_nat_of_succ_le fun n ↦ hsub n (F n)
  obtain ⟨z, hz⟩ := h.nonempty_iInter_of_infinite_images hf (fun n ↦ (F n).property.1) hm
    (fun n hfin ↦ (F n).property.2 hfin.countable)
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov.symm.subset (mem_univ z))
  exact disjoint_left.mp (hdis n (F n)) (mem_iInter.mp hz (n + 1)) hn

end TopologyByExample.StarCover.StronglyStarCompact
