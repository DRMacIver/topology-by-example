/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SmallClasses
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Data.Set.Card.Arithmetic

/-!
# Isolated points with ultrafilter limits of sequences

Let `s j` be injective sequences in a set `D`, one for each `j` in a set `J`, such that the ranges
of any two of them have finite intersection. Take the points of `D` as isolated points and add for
each `j` one point, whose neighbourhoods contain `s j k` for almost all `k` with respect to a fixed
free ultrafilter on the natural numbers.

The space is zero-dimensional, Hausdorff and extremally disconnected, the added points form a
closed discrete set, all compact sets are finite and all convergent sequences are eventually
constant.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LimitPoints

variable {D J : Type}

/-- The set `D` together with a point for each of the sequences `s j`. -/
inductive Space (s : J → ℕ → D) : Type
  | /-- An isolated point. -/ pt (d : D) : Space s
  | /-- The limit of a sequence. -/ lim (j : J) : Space s

namespace Space

variable {s : J → ℕ → D}

instance : TopologicalSpace (Space s) where
  IsOpen W := ∀ j, lim j ∈ W → ∀ᶠ k in (hyperfilter ℕ : Filter ℕ), pt (s j k) ∈ W
  isOpen_univ _ _ := Eventually.of_forall fun _ ↦ mem_univ _
  isOpen_inter U V hU hV j hj := (hU j hj.1).and (hV j hj.2)
  isOpen_sUnion C hC j hj := by
    obtain ⟨U, hUC, hU⟩ := hj
    exact (hC U hUC j hU).mono fun k hk ↦ ⟨U, hUC, hk⟩

theorem isOpen_iff {W : Set (Space s)} :
    IsOpen W ↔ ∀ j, lim j ∈ W → ∀ᶠ k in (hyperfilter ℕ : Filter ℕ), pt (s j k) ∈ W := Iff.rfl

theorem isOpen_image_pt (T : Set D) : IsOpen (pt '' T : Set (Space s)) := fun j hj ↦ by
  obtain ⟨_, _, h⟩ := hj
  cases h

theorem isClosed_iff {W : Set (Space s)} :
    IsClosed W ↔ ∀ j, lim j ∉ W → ∀ᶠ k in (hyperfilter ℕ : Filter ℕ), pt (s j k) ∉ W := by
  rw [← isOpen_compl_iff]
  exact Iff.rfl

theorem isClosed_image_lim (L : Set J) : IsClosed (lim '' L : Set (Space s)) :=
  isClosed_iff.mpr fun _ _ ↦ Eventually.of_forall fun _ ⟨_, _, h⟩ ↦ by cases h

theorem isClosed_range_lim : IsClosed (range (lim : J → Space s)) :=
  image_univ ▸ isClosed_image_lim univ

theorem lim_injective : Function.Injective (lim : J → Space s) := fun _ _ h ↦ by cases h; rfl

theorem pt_injective : Function.Injective (pt : D → Space s) := fun _ _ h ↦ by cases h; rfl

/-- The closure of an open set is open. -/
instance extremallyDisconnected : ExtremallyDisconnected (Space s) := by
  refine ⟨fun U hU j hj ↦ ?_⟩
  by_cases h : ∀ᶠ k in (hyperfilter ℕ : Filter ℕ), pt (s j k) ∈ U
  · exact h.mono fun k hk ↦ subset_closure hk
  · have h1 : ∀ᶠ k in (hyperfilter ℕ : Filter ℕ), pt (s j k) ∉ U := Ultrafilter.eventually_not.mpr h
    have hjU : lim j ∉ U := fun h' ↦ h (hU j h')
    have hopen : IsOpen (insert (lim j) (range pt \ U) : Set (Space s)) := by
      rintro i (hi | ⟨⟨_, hi⟩, -⟩)
      · cases hi
        exact h1.mono fun k hk ↦ Or.inr ⟨⟨_, rfl⟩, hk⟩
      · cases hi
    obtain ⟨x, hx, hxU⟩ := mem_closure_iff.mp hj _ hopen (Or.inl rfl)
    rcases hx with rfl | ⟨-, hx⟩
    · exact (hjU hxU).elim
    · exact (hx hxU).elim

/-- The sequences are injective and have almost disjoint ranges. -/
structure Sparse (s : J → ℕ → D) : Prop where
  injective : ∀ j, Function.Injective (s j)
  almostDisjoint : ∀ i j, i ≠ j → {k | s i k ∈ range (s j)}.Finite

theorem eventually_of_finite {T : Set ℕ} (h : T.Finite) :
    ∀ᶠ k in (hyperfilter ℕ : Filter ℕ), k ∉ T :=
  hyperfilter_le_cofinite h.compl_mem_cofinite

variable (hs : Sparse s)
include hs

theorem isClopen_pt (d : D) : IsClopen ({pt d} : Set (Space s)) := by
  refine ⟨isClosed_iff.mpr fun j _ ↦ ?_, image_singleton (f := (pt : D → Space s)) (a := d) ▸
    isOpen_image_pt {d}⟩
  have h : {k | s j k = d}.Finite := Set.Subsingleton.finite fun a ha b hb ↦
    hs.injective j (Eq.trans ha (Eq.symm hb))
  exact (eventually_of_finite h).mono fun k hk h' ↦ hk (pt_injective h')

/-- A limit together with a large part of its sequence. -/
theorem isClopen_tail (j : J) {M : Set ℕ} (hM : M ∈ (hyperfilter ℕ : Filter ℕ)) :
    IsClopen (insert (lim j) (pt '' (s j '' M)) : Set (Space s)) := by
  constructor
  · refine isClosed_iff.mpr fun i hi ↦ ?_
    have hij : i ≠ j := fun h ↦ hi (Or.inl (congrArg lim h))
    refine (eventually_of_finite (hs.almostDisjoint i j hij)).mono fun k hk h ↦ ?_
    rcases h with h | ⟨_, ⟨m, _, rfl⟩, h⟩
    · cases h
    · exact hk ⟨m, pt_injective h⟩
  · rintro i (hi | ⟨_, _, hi⟩)
    · cases hi
      exact mem_of_superset hM fun k hk ↦ Or.inr ⟨_, ⟨k, hk, rfl⟩, rfl⟩
    · cases hi

theorem zeroDimensionalSpace : ZeroDimensionalSpace (Space s) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun U hU ↦ hU.isOpen) ?_
  rintro (d | j) U hx hU
  · exact ⟨{pt d}, isClopen_pt hs d, rfl, singleton_subset_iff.mpr hx⟩
  · refine ⟨_, isClopen_tail hs j (hU j hx), Or.inl rfl, ?_⟩
    rintro _ (rfl | ⟨_, ⟨k, hk, rfl⟩, rfl⟩)
    · exact hx
    · exact hk

theorem t1Space : T1Space (Space s) := by
  refine ⟨?_⟩
  rintro (d | j)
  · exact (isClopen_pt hs d).isClosed
  · exact image_singleton (f := (lim : J → Space s)) (a := j) ▸ isClosed_image_lim {j}

omit hs in
private theorem mk_eq_iff_infinite {A B : Set ℕ} (h : Cardinal.mk A = Cardinal.mk B) :
    A.Infinite ↔ B.Infinite := by
  rw [← infinite_coe_iff, ← infinite_coe_iff, Cardinal.infinite_iff, Cardinal.infinite_iff, h]

/-- An infinite set contains an infinite set all of whose subsets are closed. -/
theorem exists_closed_discrete {K : Set (Space s)} (hK : K.Infinite) :
    ∃ B ⊆ K, B.Infinite ∧ ∀ T ⊆ B, IsClosed T := by
  by_cases h1 : (K ∩ range lim).Infinite
  · refine ⟨_, inter_subset_left, h1, fun T hT ↦ ?_⟩
    have h2 : lim '' (lim ⁻¹' T) = T :=
      image_preimage_eq_of_subset (hT.trans inter_subset_right)
    exact h2 ▸ isClosed_image_lim _
  have hKD : (pt ⁻¹' K).Infinite := by
    refine fun h ↦ hK (((not_infinite.mp h1).union (h.image pt)).subset ?_)
    rintro (d | j) hx
    · exact Or.inr ⟨d, hx, rfl⟩
    · exact Or.inl ⟨hx, j, rfl⟩
  by_cases h2 : ∃ j, {k | pt (s j k) ∈ K}.Infinite
  · obtain ⟨j, hj⟩ := h2
    obtain ⟨M, hMsub, hMinf, hM⟩ : ∃ M ⊆ {k | pt (s j k) ∈ K}, M.Infinite ∧
        ∀ᶠ k in (hyperfilter ℕ : Filter ℕ), k ∉ M := by
      obtain ⟨A, B, hAB, hA, hB⟩ : ∃ A B : Set ℕ, Disjoint A B ∧
          (A.Infinite ∧ A ⊆ {k | pt (s j k) ∈ K}) ∧ (B.Infinite ∧ B ⊆ {k | pt (s j k) ∈ K}) := by
        obtain ⟨A, B, h, hAB, hc⟩ := Set.Infinite.exists_union_disjoint_cardinal_eq_of_infinite hj
        have hA' : A.Infinite := by
          by_contra hA
          have hB := mt (mk_eq_iff_infinite hc).mpr hA
          exact hj (h ▸ (not_infinite.mp hA).union (not_infinite.mp hB))
        have hB' : B.Infinite := (mk_eq_iff_infinite hc).mp hA'
        exact ⟨A, B, hAB, ⟨hA', h ▸ subset_union_left⟩, ⟨hB', h ▸ subset_union_right⟩⟩
      by_cases h : A ∈ (hyperfilter ℕ : Filter ℕ)
      · exact ⟨B, hB.2, hB.1, mem_of_superset h fun k hk hkB ↦ hAB.le_bot ⟨hk, hkB⟩⟩
      · exact ⟨A, hA.2, hA.1, Ultrafilter.compl_mem_iff_notMem.mpr h⟩
    refine ⟨pt '' (s j '' M), ?_, (hMinf.image (hs.injective j).injOn).image pt_injective.injOn,
      fun T hT ↦ isClosed_iff.mpr fun i _ ↦ ?_⟩
    · rintro _ ⟨_, ⟨k, hk, rfl⟩, rfl⟩
      exact hMsub hk
    · by_cases hij : i = j
      · subst hij
        refine hM.mono fun k hk h ↦ hk ?_
        obtain ⟨_, ⟨m, hm, rfl⟩, h'⟩ := hT h
        exact hs.injective i (pt_injective h') ▸ hm
      · refine (eventually_of_finite (hs.almostDisjoint i j hij)).mono fun k hk h ↦ hk ?_
        obtain ⟨_, ⟨m, hm, rfl⟩, h'⟩ := hT h
        exact ⟨m, pt_injective h'⟩
  · refine ⟨pt '' (pt ⁻¹' K), image_preimage_subset _ _, hKD.image pt_injective.injOn,
      fun T hT ↦ isClosed_iff.mpr fun i _ ↦ ?_⟩
    have h3 := not_infinite.mp (not_exists.mp h2 i)
    exact (eventually_of_finite h3).mono fun k hk h ↦
      hk (image_preimage_subset pt K (hT h))

theorem anticompactSpace : AnticompactSpace (Space s) := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra h
  obtain ⟨B, hBK, hB, hc⟩ := exists_closed_discrete hs h
  have h1 : IsCompact B := hK.of_isClosed_subset (hc B subset_rfl) hBK
  have h2 : DiscreteTopology B := by
    refine discreteTopology_iff_forall_isClosed.mpr fun T ↦ ?_
    exact isClosed_induced_iff.mpr ⟨Subtype.val '' T, hc _ (image_subset_iff.mpr fun x _ ↦
      x.property), preimage_image_eq _ Subtype.val_injective⟩
  exact hB (h1.finite ⟨h2⟩)

theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace (Space s) := by
  have := t1Space hs
  have := anticompactSpace hs
  refine ⟨fun u x hu ↦ ?_⟩
  have h1 : (insert x (range u)).Finite :=
    AnticompactSpace.finite_of_isCompact _ hu.isCompact_insert_range
  have h2 : IsClosed (range u \ {x}) :=
    (h1.subset (sdiff_subset.trans (subset_insert _ _))).isClosed
  have h3 : (range u \ {x})ᶜ ∈ 𝓝 x := h2.isOpen_compl.mem_nhds fun h ↦ h.2 rfl
  exact (hu.eventually h3).mono fun n hn ↦ by_contra fun h ↦ hn ⟨⟨n, rfl⟩, h⟩

end Space

end TopologyByExample.OpenProblems.Resolved.LimitPoints
