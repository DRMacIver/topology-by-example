/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverPairs
public import TopologyByExample.Theorems.SmallClasses
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.ForbiddenTriples.Games
import TopologyByExample.Theorems.DimensionPairs
import Mathlib.Topology.Compactification.StoneCech
import Mathlib.Analysis.Real.Cardinality

/-!
# Iterated levels of free ultrafilters

At the next level every free ultrafilter on a level acquires a limit. Conversely, any
map from a level to a compact Hausdorff space extends continuously over the levels above it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterLevels
noncomputable section

/-- The interval used at the bottom level. -/
abbrev J := Icc (0 : ℝ) 5

instance : Nonempty J := ⟨⟨0, by norm_num⟩⟩

/-- Each new level consists of the free ultrafilters on the previous one. -/
def Level : ℕ → Type
  | 0 => J
  | n + 1 => {p : Ultrafilter (Level n) // (p : Filter (Level n)) ≤ cofinite}

/-- The disjoint union of all levels. -/
def Space := Σ n, Level n

/-- Inclusion of one level. -/
def inc (n : ℕ) (x : Level n) : Space := ⟨n, x⟩

/-- The ultrafilter represented by a point at a positive level. -/
def filterAt (n : ℕ) (p : Level (n + 1)) : Ultrafilter (Level n) := p.val

instance : TopologicalSpace Space where
  IsOpen U := ∀ n (p : Level (n + 1)), inc (n + 1) p ∈ U → inc n ⁻¹' U ∈ filterAt n p
  isOpen_univ _ _ _ := univ_mem
  isOpen_inter _ _ hu hv n p h := inter_mem (hu n p h.1) (hv n p h.2)
  isOpen_sUnion _ hu n p h := by
    obtain ⟨U, hU, h⟩ := mem_sUnion.mp h
    exact mem_of_superset (hu _ hU n p h) (preimage_mono (subset_sUnion_of_mem hU))

/-- Distinct points are closed since all the ultrafilters used are free. -/
instance : T1Space Space where
  t1 x := by
    apply isOpen_compl_iff.mp
    intro n p _
    have hi : Function.Injective (inc n) := by
      intro a b h
      exact eq_of_heq (Sigma.mk.inj h).2
    exact p.property (show inc n ⁻¹' {x}ᶜ ∈ cofinite from
      mem_cofinite.mpr (by
        rw [preimage_compl, compl_compl]
        exact (finite_singleton _).preimage hi.injOn))

/-- Each level can be covered by finitely many members of every open cover. -/
theorem relative_level (n : ℕ) (U : Set (Set Space)) (hU : CoverGames.Legal .point U) :
    ∃ V ⊆ U, V.Finite ∧ range (inc n) ⊆ ⋃₀ V := by
  let O (u : U) := {p : Ultrafilter (Level n) | inc n ⁻¹' u.val ∈ p}
  have hc : univ ⊆ ⋃ u, O u := by
    intro p _
    rcases p.le_cofinite_or_eq_pure with h | ⟨x, rfl⟩
    · let y : Level (n + 1) := ⟨p, h⟩
      obtain ⟨u, hu, hmu⟩ := hU.2.2.2 {inc (n + 1) y} ⟨_, rfl⟩
      exact mem_iUnion.mpr ⟨⟨u, hu⟩, (hU.2.1 _ hu) n y (hmu (mem_singleton _))⟩
    · obtain ⟨u, hu, hmu⟩ := hU.2.2.2 {inc n x} ⟨_, rfl⟩
      exact mem_iUnion.mpr ⟨⟨u, hu⟩, Ultrafilter.mem_pure.mpr (hmu (mem_singleton _))⟩
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover O
    (fun _ ↦ ultrafilter_isOpen_basic _) hc
  refine ⟨Subtype.val '' (s : Set U), image_subset_iff.mpr (fun u _ ↦ u.property),
    s.finite_toSet.image _, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨u, hu, hm⟩ := mem_iUnion₂.mp (hs (mem_univ (pure x)))
  exact mem_sUnion.mpr ⟨u.val, mem_image_of_mem _ hu, Ultrafilter.mem_pure.mp hm⟩

/-- The countable union of the levels is σ-relatively compact. -/
theorem relative : CoverGames.SigmaRelative Space := by
  refine ⟨fun n ↦ range (inc n), eq_univ_of_forall ?_, relative_level⟩
  rintro ⟨n, x⟩
  exact mem_iUnion.mpr ⟨n, mem_range_self x⟩

private def tail (n : ℕ) := {x : Space | n ≤ x.1}

private theorem closed_tail (n : ℕ) : IsClosed (tail n) := by
  apply isOpen_compl_iff.mp
  intro k p h
  change ¬n ≤ k + 1 at h
  exact mem_of_superset univ_mem fun _ _ hn ↦ h (Nat.le_succ_of_le hn)

private def step {k : ℕ} (g : Level k → J) (p : Level (k + 1)) : J :=
  ((filterAt k p).map g).lim

private def liftMap (n : ℕ) (f : Level n → J) (x : Space) : J :=
  if h : n ≤ x.1 then
    Nat.leRecOn (motive := fun k ↦ Level k → J) h (fun {_} ↦ step) f x.2
  else Classical.arbitrary J

private theorem atLevel (n : ℕ) (f : Level n → J) (x : Level n) :
    liftMap n f (inc n x) = f x := by
  simp [liftMap, inc, Nat.leRecOn_self]

private theorem lift_cont (n : ℕ) (f : Level n → J) :
    ContinuousOn (liftMap n f) (tail n) := by
  refine continuousOn_iff'.mpr fun s hs ↦
    ⟨liftMap n f ⁻¹' s ∪ (tail n)ᶜ, ?_, by simp [union_inter_distrib_right]⟩
  intro k p hp
  by_cases h : n ≤ k
  · let g := Nat.leRecOn (motive := fun k ↦ Level k → J) h (fun {_} ↦ step) f
    have he : liftMap n f (inc (k + 1) p) = step g p := by
      simp only [liftMap, inc, Nat.le_succ_of_le h, dite_true, Nat.leRecOn_succ h, g]
    have hm : step g p ∈ s := he ▸ hp.resolve_right (fun hh ↦ hh (Nat.le_succ_of_le h))
    have hu : g ⁻¹' s ∈ filterAt k p :=
      ((filterAt k p).map g).le_nhds_lim (hs.mem_nhds hm)
    refine mem_of_superset hu fun y hy ↦ Or.inl ?_
    change liftMap n f (inc k y) ∈ s
    rw [liftMap, dite_eq_left (show n ≤ (inc k y).1 from h)]
    exact hy
  · exact mem_of_superset univ_mem fun _ _ ↦ Or.inr h

instance : Uncountable J := by
  refine ⟨fun hc ↦ ?_⟩
  have h := Cardinal.mk_le_aleph0 (α := J)
  rw [Cardinal.mk_Icc_real (by norm_num : (0 : ℝ) < 5)] at h
  exact Cardinal.aleph0_lt_continuum.not_ge h

private theorem down {K : Set Space} (hK : IsCompact K) (n : ℕ)
    (hf : (K ∩ tail (n + 1)).Finite) : (K ∩ tail n).Finite := by
  classical
  let D := inc n ⁻¹' K
  suffices D.Finite by
    apply ((this.image (inc n)).union hf).subset
    rintro ⟨m, x⟩ ⟨hx, hm⟩
    change n ≤ m at hm
    rcases hm.eq_or_lt with rfl | h
    · exact Or.inl ⟨x, hx, rfl⟩
    · exact Or.inr ⟨hx, h⟩
  by_contra hi
  let u (j : ℕ) := ((Set.Infinite.natEmbedding D hi) j).val
  have hu : Function.Injective u :=
    Subtype.val_injective.comp (Set.Infinite.natEmbedding D hi).injective
  let f := denseSeq J ∘ Function.invFun u
  let F := liftMap n f
  have hc : IsCompact (F '' (K ∩ tail n)) :=
    (hK.inter_right (closed_tail n)).image_of_continuousOn
      ((lift_cont n f).mono inter_subset_right)
  have hd : range (denseSeq J) ⊆ F '' (K ∩ tail n) := by
    rintro _ ⟨j, rfl⟩
    refine ⟨inc n (u j), ⟨((Set.Infinite.natEmbedding D hi) j).property, Nat.le_refl n⟩, ?_⟩
    exact (atLevel n f _).trans (congrArg (denseSeq J) (Function.leftInverse_invFun hu j))
  apply not_countable_univ (α := J)
  apply ((countable_range (denseSeq J)).union (hf.image F).countable).mono
  intro z _
  obtain ⟨⟨k, x⟩, ⟨hx, hk⟩, rfl⟩ :=
    closure_minimal hd hc.isClosed (denseRange_denseSeq J z)
  change n ≤ k at hk
  rcases hk.eq_or_lt with rfl | h
  · exact Or.inl ⟨Function.invFun u x, (atLevel _ f x).symm⟩
  · exact Or.inr ⟨_, ⟨hx, h⟩, rfl⟩

/-- Compact sets are finite, by descending induction on their levels. -/
theorem anticompact : AnticompactSpace Space := by
  classical
  constructor
  intro K hK
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover (fun n ↦ (tail n)ᶜ)
    (fun n ↦ (closed_tail n).isOpen_compl)
    (fun x _ ↦ mem_iUnion.mpr ⟨x.1 + 1, Nat.not_succ_le_self x.1⟩)
  let N := s.sup id
  have he : (K ∩ tail N).Finite := by
    apply finite_empty.subset
    rintro x ⟨hx, hn⟩
    obtain ⟨m, hm, hl⟩ := mem_iUnion₂.mp (hs hx)
    exact (hl (le_trans (Finset.le_sup (f := id) hm) hn)).elim
  have hb : (K ∩ tail 0).Finite :=
    Nat.decreasingInduction (motive := fun k _ ↦ (K ∩ tail k).Finite)
      (fun k _ ↦ down hK k) he (Nat.zero_le N)
  exact hb.subset fun x hx ↦ ⟨hx, Nat.zero_le _⟩

/-- A continuous real-valued map covers the whole interval from zero to five. -/
theorem interval : ∃ f : Space → ℝ, Continuous f ∧ Icc 0 5 ⊆ range f := by
  have hc := lift_cont 0 id
  rw [show tail 0 = univ from eq_univ_of_forall fun _ ↦ Nat.zero_le _, continuousOn_univ] at hc
  refine ⟨fun x ↦ (liftMap 0 id x).val, continuous_subtypeVal.comp hc, fun x hx ↦ ?_⟩
  exact ⟨inc 0 ⟨x, hx⟩, congrArg Subtype.val (atLevel 0 id ⟨x, hx⟩)⟩

/-- Failure of the Rothberger selection principle. -/
theorem not_rothberger : ¬CoverGames.Wins .point .one .sequence Space := by
  obtain ⟨_, hf, hr⟩ := interval
  exact CoverGames.not_rothberger_of_interval hf hr

/-- The index of the level containing a point. -/
def height (x : Space) : ℕ := x.1

/-- The relatively compact subsets are precisely those of bounded height. -/
theorem bounded (A : Set Space) :
    (∀ U : Set (Set Space), CoverGames.Legal .point U →
      ∃ V ⊆ U, V.Finite ∧ A ⊆ ⋃₀ V) ↔ ∃ n : ℕ, ∀ x ∈ A, height x < n := by
  classical
  constructor
  · intro h
    let O (n : ℕ) := (tail n)ᶜ
    have ho : CoverGames.Legal .point (range O) := by
      refine ⟨range_nonempty _, ?_, fun h ↦ (h rfl).elim, ?_⟩
      · rintro _ ⟨n, rfl⟩
        exact (closed_tail _).isOpen_compl
      rintro _ ⟨x, rfl⟩
      exact ⟨_, mem_range_self (x.1 + 1), singleton_subset_iff.mpr (Nat.not_succ_le_self _)⟩
    obtain ⟨V, hv, hf, hc⟩ := h _ ho
    choose! k hk using fun v (h : v ∈ V) ↦ hv h
    obtain ⟨n, hn⟩ := (hf.image k).bddAbove
    refine ⟨n, fun x hx ↦ ?_⟩
    obtain ⟨v, hv, hm⟩ := mem_sUnion.mp (hc hx)
    rw [← hk v hv] at hm
    exact lt_of_lt_of_le (lt_of_not_ge hm) (hn (mem_image_of_mem k hv))
  · rintro ⟨n, hn⟩ U hU
    choose W hs hf hc using fun i ↦ relative_level i U hU
    refine ⟨⋃ i ∈ Finset.range n, W i, iUnion₂_subset (fun i _ ↦ hs i),
      (Finset.range n).finite_toSet.biUnion fun i _ ↦ hf i, ?_⟩
    rintro ⟨m, x⟩ hx
    obtain ⟨v, hv, hm⟩ := mem_sUnion.mp (hc m (mem_range_self x))
    exact mem_sUnion.mpr ⟨v, mem_iUnion₂.mpr ⟨m, Finset.mem_range.mpr (hn _ hx), hv⟩, hm⟩

theorem not_countable : ¬Countable Space := by
  intro hc
  have hi : Function.Injective (inc 0) := fun _ _ h ↦ eq_of_heq (Sigma.mk.inj h).2
  exact (inferInstance : Uncountable J).not_countable hi.countable

instance : Nontrivial Space := by
  by_contra! he
  exact not_countable inferInstance

open CoverGames

/-- The Markov k-Menger property holds without even the k-Rothberger selection principle. -/
theorem separation : Wins .compact .fin .current Space ∧ ¬Wins .compact .one .sequence Space := by
  have := anticompact
  have := relative
  exact ⟨markovK_of_anticompact_relative, fun h ↦ not_rothberger (rothberger_of_omega
    ((ForbiddenTriples.anticompact_games Space anticompact _ _).mpr h))⟩

/-- This relatively hemicompact space is not hemicompact. -/
theorem not_hemi : ¬CompactTests.Hemicompact Space := by
  intro h
  have := CompactTests.hemi_sigma (X := Space)
  have := anticompact
  exact not_countable (AnticompactSpace.countable (X := Space))

end
end TopologyByExample.UltrafilterLevels
