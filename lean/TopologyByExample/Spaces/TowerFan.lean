/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TowerChoices
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.Disconnectedness

/-!
# The tower fan

The supports converge to a common limit. Compact subsets are bounded by
individual supports modulo finite sets. The tower therefore amalgamates
countably many convergent sets, while simultaneous choices of omissions
give single selections from sequences of compact covers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TowerFan

open Coloured (I)
open OrdinalCombinatorics CoverGames

/-- The isolated ordinals with one common limit for all the supports. -/
inductive Fan (d : System)
  /-- The common limit. -/
  | tip
  /-- An isolated ordinal. -/
  | pt (a : I)

/-- The tower fan associated to diamond. -/
abbrev Space (h : Diamond) := Fan (Classical.choice (exists_system h))

open Fan

variable {d : System}

instance : Nontrivial (Fan d) :=
  ⟨tip, pt (Classical.arbitrary I), by simp⟩

instance : TopologicalSpace (Fan d) where
  IsOpen U := tip ∈ U → ∀ i, {a ∈ (d.P i).a | pt a ∉ U}.Finite
  isOpen_univ := by simp
  isOpen_inter U V hu hv h i := by
    refine ((hu h.1 i).union (hv h.2 i)).subset fun a ha ↦ ?_
    by_cases h' : pt a ∈ U
    · exact Or.inr ⟨ha.1, fun h'' ↦ ha.2 ⟨h', h''⟩⟩
    exact Or.inl ⟨ha.1, h'⟩
  isOpen_sUnion S hs := by
    rintro ⟨U, hU, ht⟩ i
    exact (hs U hU ht i).subset fun _ h ↦ ⟨h.1, fun hx ↦ h.2 (mem_sUnion_of_mem hx hU)⟩

private theorem isolated (a : I) : IsOpen ({pt a} : Set (Fan d)) :=
  fun h ↦ nomatch (show (tip : Fan d) = pt a from h)

instance : T1Space (Fan d) where
  t1 x := by
    rw [← isOpen_compl_iff]
    cases x with
    | tip => exact fun h ↦ (h rfl).elim
    | pt a => exact fun _ _ ↦ (finite_singleton a).subset fun _ h ↦ pt.inj (not_not.mp h.2)

instance : ZeroDimensionalSpace (Fan d) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  apply isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h)
  rintro (_ | a) U hx hU
  · exact ⟨U, ⟨isOpen_compl_iff.mp fun hn ↦ (hn hx).elim, hU⟩, hx, Subset.rfl⟩
  exact ⟨_, ⟨isClosed_singleton, isolated a⟩, rfl, singleton_subset_iff.mpr hx⟩

instance : FrechetUrysohnSpace (Fan d) where
  closure_subset_seqClosure S x hx := by
    by_cases h : x ∈ S
    · exact subset_seqClosure h
    cases x with
    | pt a =>
      obtain ⟨_, rfl, hm⟩ := mem_closure_iff.mp hx _ (isolated a) rfl
      exact (h hm).elim
    | tip =>
      have hex : ∃ i, {a ∈ (d.P i).a | pt a ∈ S}.Infinite := by
        by_contra! hf
        have ho : IsOpen Sᶜ := fun _ i ↦ by simpa using hf i
        exact (h ((isOpen_compl_iff.mp ho).closure_eq ▸ hx : tip ∈ S)).elim
      obtain ⟨i, hi⟩ := hex
      let e := hi.natEmbedding
      refine ⟨fun n ↦ pt (e n), fun n ↦ (e n).property.2, ?_⟩
      refine tendsto_nhds.mpr fun U hu ht ↦ ?_
      have he := (Subtype.val_injective.comp e.injective).tendsto_cofinite.eventually
        (hu ht i).eventually_cofinite_notMem
      rw [Nat.cofinite_eq_atTop] at he
      exact he.mono fun n hn ↦ by_contra fun hh ↦ hn ⟨(e n).property.1, hh⟩

private def missed (U : Set (Fan d)) := {x | pt x ∉ U}

private theorem small {U : Set (Fan d)} (hu : IsOpen U) (ht : tip ∈ U) :
    (missed U).Countable := by
  by_contra h
  obtain ⟨i, hi⟩ := d.large _ h
  exact hi ((hu ht i).subset fun _ hx ↦ ⟨hx.2, hx.1⟩)

/-- Ordinary open covers admit a single choice leaving at most countably many points. -/
theorem strategicRothberger : Wins .point .one .history (Fan d) := by
  apply strategic_of_cocountable tip
  intro U hu ht
  refine ((small hu ht).image pt).mono ?_
  rintro (_ | x) hx
  · exact (hx ht).elim
  exact ⟨x, hx, rfl⟩

/-- A compact set is almost contained in a single support. -/
theorem compact_bound {K : Set (Fan d)} (hk : IsCompact K) :
    ∃ i, (pt ⁻¹' K \ (d.P i).a).Finite := by
  apply d.bounded
  intro i n
  let s := (d.P i).s n
  have hc : IsClosed (pt '' s : Set (Fan d)) := by
    rw [← isOpen_compl_iff]
    intro _ j
    exact ((d.ordered.2 i j).1 n).subset fun x hx ↦ by simpa [s] using hx
  have hd : IsDiscrete (K ∩ pt '' s) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨hx, a, ha, rfl⟩
    exact ⟨_, isolated a, inter_eq_left.mpr
      (singleton_subset_iff.mpr ⟨hx, mem_image_of_mem _ ha⟩)⟩
  have hf := (hk.inter_right hc).finite hd
  exact (hf.preimage (show Function.Injective pt from fun _ _ he ↦ pt.inj he).injOn).subset
    fun _ hx ↦ ⟨hx.1, mem_image_of_mem _ hx.2⟩

private theorem small_trace {K : Set (Fan d)} (hk : IsCompact K) :
    (pt ⁻¹' K).Countable := by
  obtain ⟨i, hi⟩ := compact_bound hk
  refine (hi.countable.union (d.P i).small).mono fun x hx ↦ ?_
  by_cases h : x ∈ (d.P i).a
  · exact Or.inr h
  exact Or.inl ⟨hx, h⟩

private theorem uncountable : ¬(univ : Set I).Countable := by
  intro h
  obtain ⟨a, ha⟩ := exists_bound_of_countable h
  exact lt_irrefl a (ha (mem_univ _))

/-- No compact set contains a neighbourhood of the tip. -/
theorem not_weaklyLocallyCompact : ¬WeaklyLocallyCompactSpace (Fan d) := by
  intro h
  obtain ⟨K, hk, ht⟩ := exists_compact_mem_nhds (tip : Fan d)
  obtain ⟨U, hs, ho, hu⟩ := mem_nhds_iff.mp ht
  refine uncountable (((small_trace hk).union (small ho hu)).mono fun x _ ↦ ?_)
  exact (em (pt x ∈ U)).imp_left fun h ↦ hs h

/-- Countably many compact sets cannot cover the isolated points. -/
theorem not_sigmaCompact : ¬SigmaCompactSpace (Fan d) := by
  rintro ⟨⟨K, hk, he⟩⟩
  apply uncountable
  refine (countable_iUnion fun n ↦ small_trace (hk n)).mono fun x _ ↦ ?_
  obtain ⟨n, hn⟩ := mem_iUnion.mp (show pt x ∈ ⋃ n, K n by rw [he]; trivial)
  exact mem_iUnion.mpr ⟨n, hn⟩

private theorem compact_converging {A : Set (Fan d)} (h : Alpha.Converges tip A) :
    IsCompact (insert tip A) := by
  have ht : Tendsto (Subtype.val : A → Fan d) cofinite (𝓝 tip) := by
    intro U hu
    exact ((h U hu).preimage Subtype.val_injective.injOn).subset fun x hx ↦ ⟨x.property, hx⟩
  simpa using ht.isCompact_insert_range_of_cofinite

private theorem converging (i : I) : Alpha.Converges tip (pt '' (d.P i).a : Set (Fan d)) := by
  intro U hu
  obtain ⟨V, hv, ho, ht⟩ := mem_nhds_iff.mp hu
  refine ((ho ht i).image pt).subset ?_
  rintro _ ⟨⟨x, hx, rfl⟩, hn⟩
  exact ⟨x, ⟨hx, fun h ↦ hn (hv h)⟩, rfl⟩

/-- A single support contains almost all of each converging set. -/
theorem alphaOne : Alpha.Space .one (Fan d) := by
  constructor
  rintro (_ | i) s hs _
  · have h (n : ℕ) : ∃ j, (pt ⁻¹' s n \ (d.P j).a).Finite := by
      obtain ⟨j, hj⟩ := compact_bound (compact_converging (hs n).2.2)
      exact ⟨j, hj.subset fun _ hx ↦ ⟨mem_insert_of_mem _ hx.1, hx.2⟩⟩
    choose j hj using h
    obtain ⟨a, ha⟩ := exists_bound_of_countable (countable_range j)
    let A := (⋃ n, s n) ∩ (pt '' (d.P a).a)
    have cap (n : ℕ) : (s n \ A).Finite := by
      have hf := (hj n).union (d.ordered.1 _ a (show j n < a from ha (mem_range_self _)).le)
      refine ((hf.image pt).insert tip).subset ?_
      rintro (_ | x) hx
      · exact mem_insert _ _
      refine mem_insert_of_mem _ ⟨x, ?_, rfl⟩
      have hn : x ∉ (d.P a).a := fun hx' ↦ hx.2
        ⟨mem_iUnion.mpr ⟨n, hx.1⟩, mem_image_of_mem _ hx'⟩
      by_cases h' : x ∈ (d.P (j n)).a
      · exact Or.inr ⟨h', hn⟩
      exact Or.inl ⟨hx.1, h'⟩
    refine ⟨A, inter_subset_left, ((d.P a).small.image pt).mono inter_subset_right,
      ?_, fun U hu ↦ (converging (d := d) a U hu).subset fun _ hx ↦ ⟨hx.1.2, hx.2⟩, cap⟩
    exact ((hs 0).2.1.sdiff (cap 0)).mono fun _ (hx : _ ∈ s 0 \ (s 0 \ A)) ↦
      by_contra fun hn ↦ hx.2 ⟨hx.1, hn⟩
  exact ((hs 0).2.1.sdiff (finite_singleton _)
    ((hs 0).2.2 _ ((isolated i).mem_nhds rfl))).elim

private theorem choose_sets (U : ℕ → Set (Set (Fan d))) (hu : ∀ n, Legal .compact (U n)) :
    ∃ W : ℕ → Set (Fan d), (∀ n, W n ∈ U n) ∧ ∀ K, IsCompact K → ∃ n, K ⊆ W n := by
  classical
  let V (n : ℕ) := missed '' {u ∈ U n | tip ∈ u}
  have hc (n : ℕ) : ∀ s ∈ V n, s.Countable := by
    rintro _ ⟨u, ⟨h, ht⟩, rfl⟩
    exact small ((hu n).2.1 u h) ht
  have hf (n : ℕ) : ∀ s ∈ V n, ∀ i, ((d.P i).a ∩ s).Finite := by
    rintro _ ⟨u, ⟨h, ht⟩, rfl⟩ i
    exact (hu n).2.1 u h ht i
  have he (n : ℕ) (i : I) (E : Finset I) : ∃ s ∈ V n, Disjoint s ((d.P i).a ∪ ↑E) := by
    let K := insert tip (pt '' (d.P i).a) ∪ (pt '' (↑E : Set I) : Set (Fan d))
    have hk : IsCompact K :=
      (compact_converging (converging i)).union (E.finite_toSet.image pt).isCompact
    obtain ⟨u, h, hs⟩ := (hu n).2.2.2 K hk
    refine ⟨_, ⟨u, ⟨h, hs (Or.inl (mem_insert _ _))⟩, rfl⟩,
      Set.disjoint_left.mpr fun x hx h' ↦ hx (hs ?_)⟩
    exact h'.imp (fun h ↦ mem_insert_of_mem _ (mem_image_of_mem _ h)) (mem_image_of_mem _)
  obtain ⟨i, hi⟩ := d.choose V hc hf he
  choose W hw heq using hi
  refine ⟨W, fun n ↦ (hw n).1, fun K hk ↦ ?_⟩
  obtain ⟨j, hj⟩ := compact_bound hk
  obtain ⟨n, hn⟩ := (d.ordered.2 i j).2 _ hj
  rw [← heq n] at hn
  refine ⟨n, ?_⟩
  rintro (_ | x) hx
  · exact (hw n).2
  by_contra hm
  apply Set.disjoint_left.mp hn (show x ∈ missed (W n) from hm)
  by_cases ha : x ∈ (d.P j).a
  · exact Or.inl ha
  exact Or.inr ⟨hx, ha⟩

/-- A single selection per compact cover suffices. -/
theorem kRothberger : Wins .compact .one .sequence (Fan d) := by
  classical
  choose! W hw hk using choose_sets (d := d)
  refine ⟨fun U n ↦ {W U n}, ?_, fun U hu ↦ ⟨fun n ↦
    ⟨singleton_subset_iff.mpr (hw U hu n), W U n, rfl⟩, ?_⟩⟩
  · intro U V n h
    rw [show U = V from funext fun i ↦ h i trivial]
  intro K hc
  obtain ⟨n, hn⟩ := hk U hu K hc
  exact ⟨W U n, mem_iUnion.mpr ⟨n, rfl⟩, hn⟩

end TopologyByExample.TowerFan
