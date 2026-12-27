/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactOuterCharacter

/-!
# Cantor space with discrete fibres

A countably infinite discrete fibre replaces each outer point in a
duplicate of Cantor space. Compact witnesses through individual points
exist by first countability. No compact witness of countable character
can contain the whole core.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CantorDiscreteFibres

/-- Cantor space. -/
abbrev C := ℕ → Bool

/-- A Cantor core with a row of isolated points at every point. -/
inductive Space where
  /-- A point of the compact core. -/
  | core (x : C)
  /-- A point of the discrete fibre over a core point. -/
  | outer (x : C) (n : ℕ)

open Space

instance : Nonempty Space := ⟨core fun _ ↦ true⟩

/-- An old neighbourhood augmented by every fibre except the central one. -/
def block (x : C) (U : Set C) : Set Space := {z | match z with
  | core y => y ∈ U
  | outer y _ => y ∈ U ∧ y ≠ x}

private theorem block_mono (x : C) : Monotone (block x) := by
  rintro U V huv (y | ⟨y, n⟩) h
  · exact huv h
  exact ⟨huv h.1, h.2⟩

instance : TopologicalSpace Space where
  IsOpen W := ∀ x, core x ∈ W → ∃ U : Set C, IsOpen U ∧ x ∈ U ∧ block x U ⊆ W
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, trivial, subset_univ _⟩
  isOpen_inter _ _ hv hw x hx := by
    obtain ⟨A, ha, hxA, hs⟩ := hv x hx.1
    obtain ⟨B, hb, hxB, ht⟩ := hw x hx.2
    exact ⟨A ∩ B, ha.inter hb, ⟨hxA, hxB⟩, subset_inter
      ((block_mono x inter_subset_left).trans hs)
      ((block_mono x inter_subset_right).trans ht)⟩
  isOpen_sUnion S h x hx := by
    obtain ⟨W, hw, hm⟩ := mem_sUnion.mp hx
    obtain ⟨U, ho, hu, hs⟩ := h W hw x hm
    exact ⟨U, ho, hu, hs.trans (subset_sUnion_of_mem hw)⟩

private theorem open_block (x : C) {U : Set C} (ho : IsOpen U) : IsOpen (block x U) := by
  intro y hy
  by_cases he : y = x
  · subst y
    exact ⟨U, ho, hy, Subset.rfl⟩
  refine ⟨U \ {x}, ho.sdiff isClosed_singleton, ⟨hy, he⟩, ?_⟩
  rintro (z | ⟨z, n⟩) h
  · exact h.1
  exact h.1

private theorem open_outer (y : C) (n : ℕ) : IsOpen ({outer y n} : Set Space) := by
  intro x h
  cases (show core x = outer y n from h)

/-- Every set containing the complement of one fibre is open. -/
private theorem open_away (y : C) {W : Set Space}
    (h : ∀ z ∉ W, ∃ n, z = outer y n) : IsOpen W := by
  intro x _
  by_cases he : x = y
  · subst x
    refine ⟨univ, isOpen_univ, trivial, fun z hz ↦ ?_⟩
    by_contra hn
    obtain ⟨n, rfl⟩ := h z hn
    exact hz.2 rfl
  refine ⟨{y}ᶜ, isClosed_singleton.isOpen_compl, he, fun z hz ↦ ?_⟩
  by_contra hn
  obtain ⟨n, rfl⟩ := h z hn
  exact hz.1 rfl

private theorem closed_outer (y : C) (n : ℕ) : IsClosed ({outer y n} : Set Space) :=
  isOpen_compl_iff.mp (open_away y fun _ h ↦ ⟨n, not_not.mp h⟩)

instance : T2Space Space where
  t2 := by
    rintro (x | ⟨x, m⟩) (y | ⟨y, n⟩) h
    · obtain ⟨U, V, hu, hv, hx, hy, hd⟩ :=
        t2_separation (show x ≠ y from fun e ↦ h (congrArg core e))
      refine ⟨_, _, open_block x hu, open_block y hv, hx, hy, disjoint_left.mpr ?_⟩
      rintro (z | ⟨z, j⟩) hz hw
      · exact disjoint_left.mp hd hz hw
      exact disjoint_left.mp hd hz.1 hw.1
    · exact ⟨_, _, (closed_outer y n).isOpen_compl, open_outer y n, h, rfl, disjoint_compl_left⟩
    · exact ⟨_, _, open_outer x m, (closed_outer x m).isOpen_compl, rfl, Ne.symm h,
        disjoint_compl_right⟩
    exact ⟨_, _, open_outer x m, (closed_outer x m).isOpen_compl, rfl, Ne.symm h,
      disjoint_compl_right⟩

instance : FirstCountableTopology Space where
  nhds_generated_countable := by
    rintro (x | ⟨x, n⟩)
    · obtain ⟨U, ho, hb⟩ := (nhds_basis_opens x).exists_antitone_subbasis
      have hh : (𝓝 (core x)).HasBasis (fun _ ↦ True) (fun i ↦ block x (U i)) := by
        refine hasBasis_iff.mpr fun W ↦ ⟨fun hw ↦ ?_, ?_⟩
        · obtain ⟨V, hs, hv, hx⟩ := mem_nhds_iff.mp hw
          obtain ⟨A, ha, hxa, ht⟩ := hv x hx
          obtain ⟨i, -, hi⟩ := hb.toHasBasis.mem_iff.mp (ha.mem_nhds hxa)
          exact ⟨i, trivial, ((block_mono x hi).trans ht).trans hs⟩
        rintro ⟨i, -, hi⟩
        exact mem_of_superset ((open_block x (ho i).2).mem_nhds (ho i).1) hi
      exact hh.isCountablyGenerated
    rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (open_outer x n)]
    infer_instance

private theorem compact_core : IsCompact (range core) := by
  refine isCompact_range (continuous_def.mpr ?_)
  intro W hw
  refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  obtain ⟨U, hu, hm, hs⟩ := hw x hx
  exact ⟨U, fun _ h ↦ hs h, hu, hm⟩

private theorem cofinite_fibres {W : Set Space} (hw : IsOpen W) (h : range core ⊆ W) :
    ∃ s : Finset C, ∀ y ∉ s, ∀ n, outer y n ∈ W := by
  choose U ho hm hs using fun x ↦ hw x (h (mem_range_self x))
  obtain ⟨s, ht⟩ := isCompact_univ.elim_finite_subcover U ho
    fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩
  refine ⟨s, fun y hy n ↦ ?_⟩
  obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.mp (ht (mem_univ y))
  exact hs x ⟨hxy, fun e ↦ hy (e.symm ▸ hx)⟩

private theorem misses_fibre {K : Set Space} (hk : IsCompact K) (x : C) :
    ∃ n, outer x n ∉ K := by
  let U (i : ℕ) := {z : Space | ∀ m, z = outer x m → m = i}
  have ho (i) : IsOpen (U i) := by
    apply open_away x
    intro z hz
    by_contra! hn
    exact hz fun m hm ↦ (hn m hm).elim
  have hs : K ⊆ ⋃ i, U i := by
    intro z _
    by_cases h : ∃ n, z = outer x n
    · obtain ⟨n, rfl⟩ := h
      exact mem_iUnion.mpr ⟨n, fun _ he ↦ (Space.outer.inj he).2.symm⟩
    exact mem_iUnion.mpr ⟨0, fun m hm ↦ (h ⟨m, hm⟩).elim⟩
  obtain ⟨s, ht⟩ := hk.elim_finite_subcover U ho hs
  obtain ⟨n, hn⟩ := s.finite_toSet.exists_notMem
  refine ⟨n, fun h ↦ ?_⟩
  obtain ⟨i, hi, he⟩ := mem_iUnion₂.mp (ht h)
  exact hn ((he n rfl).symm ▸ hi : n ∈ s)

/-- There is no compact set of countable character containing the core. -/
theorem not_countableType : ¬ CountableTypeSpace Space := by
  intro h
  obtain ⟨K, hs, hk, hb⟩ := h _ compact_core
  obtain ⟨U, ho, hu⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  choose s ht using fun n ↦ cofinite_fibres (ho n).1 (hs.trans (ho n).2)
  have hc := countable_iUnion (fun n ↦ (s n).finite_toSet.countable)
  have hsub : (univ : Set C) ⊆ ⋃ n, (s n : Set C) := by
    intro x _
    obtain ⟨m, hm⟩ := misses_fibre hk x
    have hn : {outer x m}ᶜ ∈ 𝓝ˢ K :=
      (closed_outer x m).isOpen_compl.mem_nhdsSet.mpr fun _ hz e ↦
        hm ((show _ = outer x m from e) ▸ hz)
    obtain ⟨n, -, hne⟩ := hu.toHasBasis.mem_iff.mp hn
    exact mem_iUnion.mpr ⟨n, Classical.byContradiction fun hnx ↦ hne (ht n x hnx m) rfl⟩
  obtain ⟨f, hf⟩ := (hc.mono hsub).exists_eq_range univ_nonempty
  obtain ⟨i, he⟩ := (show (fun n ↦ !(f n n)) ∈ range f from hf ▸ mem_univ _)
  have := congrFun he i
  simp at this

end TopologyByExample.CantorDiscreteFibres
