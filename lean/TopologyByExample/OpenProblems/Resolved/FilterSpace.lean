/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.DenseEmbedding
public import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Regular

/-!
# Spaces defined by filters on a discrete set

Let `D` be a set and `𝓕 ν`, for `ν : N`, pairwise disjoint free proper filters on `D`. A subset `Q`
of `D` is *good* if each filter `𝓕 ν` contains `Q` or its complement. If each filter has a base of
good sets, then there is a zero-dimensional Hausdorff topology on `D ⊕ N` in which the points of `D`
are isolated and dense and the trace of the neighbourhoods of `ν` on `D` is `𝓕 ν`. A real function
on the product of two such spaces is obtained from any function on the product of the discrete sets
that has a limit at every point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.FilterSpace

variable {D N : Type} {𝓕 : N → Filter D}

/-- The space with the isolated points `D` and one more point for each of the filters. -/
def Pts (_𝓕 : N → Filter D) : Type := D ⊕ N

/-- The isolated points. -/
def pt (𝓕 : N → Filter D) (p : D) : Pts 𝓕 := Sum.inl p

/-- The limit points. -/
def lim (𝓕 : N → Filter D) (ν : N) : Pts 𝓕 := Sum.inr ν

/-- The trace of the neighbourhoods of a point on the set of isolated points. -/
def tr : Pts 𝓕 → Filter D
  | Sum.inl p => pure p
  | Sum.inr ν => 𝓕 ν

/-- A set is good if each filter contains it or its complement. -/
def Good (𝓕 : N → Filter D) (Q : Set D) : Prop := ∀ ν, Q ∈ 𝓕 ν ∨ Qᶜ ∈ 𝓕 ν

/-- The basic open set given by a set of isolated points. -/
def cl (𝓕 : N → Filter D) (Q : Set D) : Set (Pts 𝓕) := {x | Q ∈ tr x}

instance : TopologicalSpace (Pts 𝓕) := generateFrom {U | ∃ Q, Good 𝓕 Q ∧ U = cl 𝓕 Q}

theorem Good.inter {Q R : Set D} (hQ : Good 𝓕 Q) (hR : Good 𝓕 R) : Good 𝓕 (Q ∩ R) := fun ν ↦ by
  rcases hQ ν with h | h
  · rcases hR ν with h' | h'
    · exact Or.inl (inter_mem h h')
    · exact Or.inr (mem_of_superset h' (compl_subset_compl.mpr inter_subset_right))
  · exact Or.inr (mem_of_superset h (compl_subset_compl.mpr inter_subset_left))

theorem Good.compl {Q : Set D} (hQ : Good 𝓕 Q) : Good 𝓕 Qᶜ := fun ν ↦ by
  rw [compl_compl]
  exact (hQ ν).symm

theorem cl_inter (Q R : Set D) : cl 𝓕 (Q ∩ R) = cl 𝓕 Q ∩ cl 𝓕 R := by
  ext x
  exact inter_mem_iff

/-- The basic open sets form a base. -/
theorem isTopologicalBasis : IsTopologicalBasis {U | ∃ Q, Good 𝓕 Q ∧ U = cl 𝓕 Q} := by
  refine ⟨?_, ?_, rfl⟩
  · rintro _ ⟨Q, hQ, rfl⟩ _ ⟨R, hR, rfl⟩ x hx
    exact ⟨_, ⟨Q ∩ R, hQ.inter hR, rfl⟩, by rwa [cl_inter], (cl_inter Q R).subset⟩
  · refine eq_univ_of_forall fun x ↦ ⟨_, ⟨univ, fun ν ↦ Or.inl univ_mem, rfl⟩, ?_⟩
    exact univ_mem (f := tr x)

theorem tr_neBot [∀ ν, NeBot (𝓕 ν)] (x : Pts 𝓕) : NeBot (tr x) := by
  rcases x with p | ν
  · exact pure_neBot
  · exact inferInstanceAs (NeBot (𝓕 ν))

theorem Good.isClopen [∀ ν, NeBot (𝓕 ν)] {Q : Set D} (hQ : Good 𝓕 Q) : IsClopen (cl 𝓕 Q) := by
  have h : (cl 𝓕 Q)ᶜ = cl 𝓕 Qᶜ := by
    ext x
    have := tr_neBot x
    refine ⟨fun hx ↦ ?_, fun (hx : Qᶜ ∈ tr x) (hx' : Q ∈ tr x) ↦ ?_⟩
    · rcases x with p | ν
      · exact hx
      · exact (hQ ν).resolve_left hx
    · exact compl_notMem hx' hx
  exact ⟨⟨h ▸ isTopologicalBasis.isOpen ⟨_, hQ.compl, rfl⟩⟩,
    isTopologicalBasis.isOpen ⟨_, hQ, rfl⟩⟩

/-- The hypotheses on the filters. -/
structure Admissible (𝓕 : N → Filter D) : Prop where
  neBot : ∀ ν, NeBot (𝓕 ν)
  free : ∀ ν p, {p}ᶜ ∈ 𝓕 ν
  disj : ∀ ν μ, ν ≠ μ → Disjoint (𝓕 ν) (𝓕 μ)
  good : ∀ ν, ∀ Q ∈ 𝓕 ν, ∃ R ⊆ Q, Good 𝓕 R ∧ R ∈ 𝓕 ν

theorem Admissible.good_singleton (h : Admissible 𝓕) (p : D) : Good 𝓕 {p} :=
  fun ν ↦ Or.inr (h.free ν p)

/-- The isolated points converge to each point along the trace of its neighbourhoods. -/
theorem tendsto_pt (x : Pts 𝓕) : Tendsto (pt 𝓕) (tr x) (𝓝 x) := by
  refine (isTopologicalBasis.nhds_hasBasis).tendsto_right_iff.mpr ?_
  rintro _ ⟨⟨Q, hQ, rfl⟩, hx⟩
  exact mem_of_superset hx fun p hp ↦ hp

/-- The trace of the neighbourhoods of a point. -/
theorem Admissible.comap_nhds (h : Admissible 𝓕) (x : Pts 𝓕) : comap (pt 𝓕) (𝓝 x) = tr x := by
  refine le_antisymm (fun Q hQ ↦ ?_) (tendsto_iff_comap.mp (tendsto_pt x))
  obtain ⟨R, hRQ, hR, hRx⟩ : ∃ R ⊆ Q, Good 𝓕 R ∧ R ∈ tr x := by
    rcases x with p | ν
    · exact ⟨{p}, singleton_subset_iff.mpr hQ, h.good_singleton p, mem_singleton p⟩
    · exact h.good ν Q hQ
  exact ⟨cl 𝓕 R, isTopologicalBasis.mem_nhds ⟨R, hR, rfl⟩ hRx, fun p hp ↦ hRQ hp⟩

/-- The space is a Tychonoff space. -/
theorem Admissible.t35Space (h : Admissible 𝓕) : T35Space (Pts 𝓕) := by
  have := h.neBot
  have hd (x y : Pts 𝓕) (hxy : x ≠ y) : Disjoint (tr x) (tr y) := by
    rcases x with p | ν <;> rcases y with q | μ
    · exact disjoint_pure_pure.mpr fun h ↦ hxy (congrArg _ h)
    · exact (Filter.disjoint_iff.mpr ⟨{p}, mem_singleton p, _, h.free μ p, disjoint_compl_right⟩)
    · exact (Filter.disjoint_iff.mpr ⟨{q}, mem_singleton q, _, h.free ν q,
        disjoint_compl_right⟩).symm
    · exact h.disj ν μ fun h ↦ hxy (congrArg _ h)
  have : T2Space (Pts 𝓕) := by
    refine ⟨fun x y hxy ↦ ?_⟩
    obtain ⟨Q, hQ, R, hR, hQR⟩ := Filter.disjoint_iff.mp (hd x y hxy)
    rw [← h.comap_nhds] at hQ
    obtain ⟨V, hV, hVQ⟩ := hQ
    obtain ⟨_, ⟨S, hS, rfl⟩, hxS, hSV⟩ := isTopologicalBasis.mem_nhds_iff.mp hV
    refine ⟨cl 𝓕 S, (cl 𝓕 S)ᶜ, hS.isClopen.isOpen, hS.isClopen.compl.isOpen, hxS, ?_,
      disjoint_compl_right⟩
    intro hyS
    have := tr_neBot y
    obtain ⟨p, hp, hp'⟩ := Filter.nonempty_of_mem (inter_mem (show S ∈ tr y from hyS) hR)
    exact Set.disjoint_left.mp hQR (hVQ (hSV (show pt 𝓕 p ∈ cl 𝓕 S from hp))) hp'
  have : ZeroDimensionalSpace (Pts 𝓕) := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr <|
    isTopologicalBasis.of_isOpen_of_subset (fun U hU ↦ hU.isOpen) (by
      rintro _ ⟨Q, hQ, rfl⟩
      exact hQ.isClopen)
  constructor

/-- The set of isolated points is dense. -/
theorem Admissible.isDenseInducing (h : Admissible 𝓕) :
    @IsDenseInducing D (Pts 𝓕) ⊥ _ (pt 𝓕) := by
  let _ : TopologicalSpace D := ⊥
  have : DiscreteTopology D := ⟨rfl⟩
  have := h.neBot
  refine ⟨isInducing_iff_nhds.mpr fun p ↦ ?_, fun x ↦ ?_⟩
  · rw [h.comap_nhds, nhds_discrete]
    rfl
  · have := tr_neBot x
    exact mem_closure_of_tendsto (tendsto_pt x) (Eventually.of_forall fun p ↦ mem_range_self p)

/-- A function on the product of the sets of isolated points that has a limit at every point of the
product of the spaces extends to a continuous function. -/
theorem exists_extension {D' N' : Type} {𝓖 : N' → Filter D'} (h : Admissible 𝓕)
    (h' : Admissible 𝓖) (f : D × D' → ℝ)
    (hf : ∀ (x : Pts 𝓕) (y : Pts 𝓖), ∃ c, Tendsto f (tr x ×ˢ tr y) (𝓝 c)) :
    ∃ g : C(Pts 𝓕 × Pts 𝓖, ℝ), ∀ x y c, Tendsto f (tr x ×ˢ tr y) (𝓝 c) → g (x, y) = c := by
  let _ : TopologicalSpace D := ⊥
  let _ : TopologicalSpace D' := ⊥
  have hd := h.isDenseInducing.prodMap h'.isDenseInducing
  have he (x : Pts 𝓕) (y : Pts 𝓖) :
      comap (Prod.map (pt 𝓕) (pt 𝓖)) (𝓝 (x, y)) = tr x ×ˢ tr y := by
    rw [nhds_prod_eq, ← h.comap_nhds, ← h'.comap_nhds, prod_comap_comap_eq]
    rfl
  refine ⟨⟨hd.extend f, hd.continuous_extend fun ⟨x, y⟩ ↦ ?_⟩, fun x y c hc ↦ ?_⟩
  · obtain ⟨c, hc⟩ := hf x y
    exact ⟨c, by rwa [he]⟩
  · exact hd.extend_eq_of_tendsto (by rwa [he])

end TopologyByExample.OpenProblems.Resolved.FilterSpace
