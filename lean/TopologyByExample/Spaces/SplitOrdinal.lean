/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Theorems.VolterraSpaces
public import Mathlib.Analysis.Real.Cardinality

/-!
# A split endpoint with two sides of isolated leaves

The closed ordinal interval has a row of isolated points at each
coordinate on each side. The endpoint is replaced by two poles, each
of which sees only its own side. The ordinal part stays closed and
the uncountable rows ensure the almost P property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology OnePoint

namespace TopologyByExample.SplitOrdinal

/-- Coordinates of the leaves. -/
abbrev Index := OnePoint OmegaOne

/-- Original countable ordinals, the split endpoint and its two sides. -/
inductive Space
  | ord (x : OmegaOne)
  | pole (b : Bool)
  | leaf (b : Bool) (d : Index × ℝ)

open Space

instance : Nontrivial Space := ⟨pole false, pole true, by simp⟩

/-- On each side all rows converge to the original point, or to the
corresponding pole at the endpoint. -/
def root (b : Bool) : Index → Space :=
  OnePoint.rec (pole b) ord

/-- Forget the row and the side. -/
def proj : Space → Index
  | ord x => ↑x
  | pole _ => ∞
  | leaf _ d => d.1

@[simp] theorem proj_root (b : Bool) (x : Index) : proj (root b x) = x := by
  cases x using OnePoint.rec <;> rfl

/-- The open trace on the countable ordinals and the cofinite
condition over each side. -/
instance : TopologicalSpace Space where
  IsOpen U := IsOpen (ord ⁻¹' U) ∧ ∀ b y, root b y ∈ U →
    ∃ V : Set Index, IsOpen V ∧ y ∈ V ∧
      ∀ᶠ d : Index × ℝ in cofinite, d.1 ∈ V → leaf b d ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ ↦
    ⟨univ, isOpen_univ, trivial, Eventually.of_forall fun _ _ ↦ trivial⟩⟩
  isOpen_inter A B ha hb := by
    refine ⟨ha.1.inter hb.1, fun b y hy ↦ ?_⟩
    obtain ⟨U, hu, hx, he⟩ := ha.2 b y hy.1
    obtain ⟨V, hv, hy, hf⟩ := hb.2 b y hy.2
    exact ⟨U ∩ V, hu.inter hv, ⟨hx, hy⟩,
      (he.and hf).mono fun _ hh h ↦ ⟨hh.1 h.1, hh.2 h.2⟩⟩
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs _ hu).1
    rintro b y ⟨U, hu, hy⟩
    obtain ⟨V, hv, hx, he⟩ := (hs _ hu).2 b y hy
    exact ⟨V, hv, hx, he.mono fun _ h hm ↦ mem_sUnion.mpr ⟨U, hu, h hm⟩⟩

theorem continuous_proj : Continuous proj := by
  apply continuous_def.mpr
  intro U hu
  refine ⟨hu.preimage OnePoint.continuous_coe, fun b y hy ↦ ?_⟩
  change proj (root b y) ∈ U at hy
  rw [proj_root] at hy
  exact ⟨U, hu, hy, Eventually.of_forall fun _ h ↦ h⟩

/-- The side contains the pole and all leaves of the given colour. -/
def side (b : Bool) : Set Space :=
  insert (pole b) (range (leaf b))

theorem open_side (b : Bool) : IsOpen (side b) := by
  refine ⟨?_, fun c y h ↦ ?_⟩
  · have he : ord ⁻¹' side b = ∅ := by ext; simp [side]
    rw [he]
    exact isOpen_empty
  cases y using OnePoint.rec with
  | infty =>
    have he : c = b := by
      change pole c ∈ side b at h
      simpa [side] using h
    subst c
    exact ⟨univ, isOpen_univ, trivial,
      Eventually.of_forall fun d _ ↦ mem_insert_of_mem _ (mem_range_self d)⟩
  | coe y =>
    change ord y ∈ side b at h
    simp [side] at h

theorem clopen_leaf (b : Bool) (d : Index × ℝ) : IsClopen ({leaf b d} : Set Space) := by
  have he : ord ⁻¹' ({leaf b d} : Set Space) = ∅ := by ext; simp
  constructor
  · apply isOpen_compl_iff.mp
    refine ⟨?_, fun i y _ ↦ ⟨univ, isOpen_univ, trivial, ?_⟩⟩
    · rw [preimage_compl, he, compl_empty]
      exact isOpen_univ
    exact (eventually_cofinite_ne d).mono fun _ h _ he ↦ h (leaf.inj he).2
  refine ⟨by rw [he]; exact isOpen_empty, fun i y h ↦ ?_⟩
  cases y using OnePoint.rec with
  | infty => exact nomatch (show pole i = leaf b d from h)
  | coe y => exact nomatch (show ord y = leaf b d from h)

instance : T2Space Space where
  t2 x y hxy := by
    by_cases h : proj x = proj y
    · cases x with
      | leaf b d =>
        exact ⟨_, _, (clopen_leaf b d).isOpen, (clopen_leaf b d).isClosed.isOpen_compl,
          rfl, hxy.symm, disjoint_compl_right⟩
      | ord x =>
        cases y with
        | leaf b d =>
          exact ⟨_, _, (clopen_leaf b d).isClosed.isOpen_compl, (clopen_leaf b d).isOpen,
            hxy, rfl, disjoint_compl_left⟩
        | ord y => exact (hxy (congrArg ord (OnePoint.coe_injective h))).elim
        | pole b => exact (coe_ne_infty x h).elim
      | pole b =>
        cases y with
        | leaf c d =>
          exact ⟨_, _, (clopen_leaf c d).isClosed.isOpen_compl, (clopen_leaf c d).isOpen,
            hxy, rfl, disjoint_compl_left⟩
        | ord y => exact (infty_ne_coe y h).elim
        | pole c =>
          refine ⟨side b, side c, open_side b, open_side c, mem_insert _ _, mem_insert _ _,
            disjoint_left.mpr fun z hz hw ↦ ?_⟩
          cases z <;> simp_all [side]
    obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation h
    exact ⟨_, _, hu.preimage continuous_proj, hv.preimage continuous_proj, hx, hy,
      hd.preimage proj⟩

theorem closed_embedding : IsClosedEmbedding ord := by
  have hc : Continuous ord := continuous_def.mpr fun _ hu ↦ hu.1
  have he : IsEmbedding (proj ∘ ord) := OnePoint.isOpenEmbedding_coe.isEmbedding
  refine ⟨he.of_comp hc continuous_proj, isOpen_compl_iff.mp ?_⟩
  refine ⟨?_, fun b y h ↦ ?_⟩
  · rw [preimage_compl, preimage_range, compl_univ]
    exact isOpen_empty
  cases y using OnePoint.rec with
  | coe x => exact (h (mem_range_self x)).elim
  | infty =>
    exact ⟨univ, isOpen_univ, trivial, Eventually.of_forall fun _ _ ↦ by simp⟩

theorem row_limit (b : Bool) (t : Index) :
    Tendsto (fun r : ℝ ↦ leaf b (t, r)) cofinite (𝓝 (root b t)) := by
  refine (nhds_basis_opens _).tendsto_right_iff.mpr fun U h ↦ ?_
  obtain ⟨_, _, ht, he⟩ := h.2.2 b t h.1
  have hi : Function.Injective (fun r : ℝ ↦ (t, r)) :=
    fun _ _ e ↦ congrArg Prod.snd e
  exact (hi.tendsto_cofinite.eventually he).mono fun _ h ↦ h ht

/-- Any nonempty Gδ set contains a leaf. -/
theorem exists_leaf {A : Set Space} (ha : IsGδ A) (hn : A.Nonempty) :
    ∃ b d, leaf b d ∈ A := by
  have aux (b : Bool) (t : Index) (hx : root b t ∈ A) : ∃ d, leaf b d ∈ A := by
    obtain ⟨U, ho, rfl⟩ := ha.eq_iInter_nat
    let E (n : ℕ) := {r | leaf b (t, r) ∉ U n}
    have he (n) : (E n).Finite :=
      eventually_cofinite.mp ((row_limit b t).eventually
        ((ho n).eventually_mem (mem_iInter.mp hx n)))
    have hne : (⋃ n, E n) ≠ univ :=
      fun h ↦ not_countable_univ (h ▸ countable_iUnion fun n ↦ (he n).countable)
    obtain ⟨r, hr⟩ := (ne_univ_iff_exists_notMem _).mp hne
    exact ⟨(t, r), mem_iInter.mpr fun n ↦ by_contra fun h ↦ hr (mem_iUnion.mpr ⟨n, h⟩)⟩
  obtain ⟨x, hx⟩ := hn
  cases x with
  | ord x => exact ⟨false, aux false (↑x) hx⟩
  | pole b => exact ⟨b, aux b ∞ hx⟩
  | leaf b d => exact ⟨b, d, hx⟩

theorem almostP : AlmostPSpace Space := by
  intro A ha hn
  obtain ⟨b, d, h⟩ := exists_leaf ha hn
  exact ⟨_, interior_maximal (singleton_subset_iff.mpr h) (clopen_leaf b d).isOpen rfl⟩

end TopologyByExample.SplitOrdinal
