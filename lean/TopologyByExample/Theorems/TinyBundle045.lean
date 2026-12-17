/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Maps.Basic
public import Mathlib.Topology.Metrizable.Basic
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.RationalErdosDimension
public import TopologyByExample.Theorems.ArcLikeStages
public import TopologyByExample.Theorems.PolishSpacesOrderDim
public import TopologyByExample.Theorems.TinyBundle043

/-!
# `TopologyByExample.Theorems.TinyBundle045`

Antichain bundle of 5 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.Composants
section _Consolidated_001

/-!
# Composants of indecomposable metric continua

A composant consists of points sharing a proper subcontinuum with its base
point. A countable basis gives a compact exhaustion. For indecomposable
continua, Baire category makes each composant proper; paths remain within it.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Points sharing a proper compact connected subset with a chosen point. -/
def composant (x : X) : Set X :=
  {y | ∃ K : Set X, IsCompact K ∧ IsPreconnected K ∧ K ≠ univ ∧ x ∈ K ∧ y ∈ K}

/-- Membership in a composant is symmetric. -/
theorem mem_composant_symm {x y : X} (h : y ∈ composant x) : x ∈ composant y := by
  obtain ⟨K, hKc, hK, hp, hx, hy⟩ := h
  exact ⟨K, hKc, hK, hp, hy, hx⟩

/-- In a nontrivial space every point belongs to its own composant. -/
theorem mem_composant_self [Nontrivial X] (x : X) : x ∈ composant x := by
  refine ⟨{x}, isCompact_singleton, isPreconnected_singleton, ?_, rfl, rfl⟩
  intro he
  obtain ⟨y, hy⟩ := exists_ne x
  exact hy (mem_singleton_iff.mp (he ▸ mem_univ y))

/-- A union of intersecting proper subcontinua is proper in an indecomposable space. -/
theorem IndecomposableSpace.union_ne_univ (h : IndecomposableSpace X) {A B : Set X}
    (hAc : IsCompact A) (hA : IsPreconnected A) (hAp : A ≠ univ)
    (hBc : IsCompact B) (hB : IsPreconnected B) (hBp : B ≠ univ) : A ∪ B ≠ univ := by
  intro he
  exact (h A B hAc hA hBc hB he).elim hAp hBp

/-- Sharing a composant is transitive in an indecomposable space. -/
theorem IndecomposableSpace.mem_composant_trans (h : IndecomposableSpace X) {x y z : X}
    (hxy : y ∈ composant x) (hyz : z ∈ composant y) : z ∈ composant x := by
  obtain ⟨A, hAc, hA, hAp, hx, hy⟩ := hxy
  obtain ⟨B, hBc, hB, hBp, hy', hz⟩ := hyz
  exact ⟨A ∪ B, hAc.union hBc, hA.union y hy hy' hB,
    h.union_ne_univ hAc hA hAp hBc hB hBp, Or.inl hx, Or.inr hz⟩

/-- Two composants that meet are equal. -/
theorem IndecomposableSpace.composant_eq_of_inter_nonempty (h : IndecomposableSpace X)
    {x y : X} (hxy : (composant x ∩ composant y).Nonempty) : composant x = composant y := by
  obtain ⟨z, hxz, hyz⟩ := hxy
  ext w
  constructor
  · intro hxw
    exact h.mem_composant_trans hyz (h.mem_composant_trans (mem_composant_symm hxz) hxw)
  · intro hyw
    exact h.mem_composant_trans hxz (h.mem_composant_trans (mem_composant_symm hyz) hyw)

/-- A component in a closed subset is closed, including the empty component convention. -/
theorem isClosed_connectedComponentIn_of_isClosed {F : Set X} (hF : IsClosed F) (x : X) :
    IsClosed (connectedComponentIn F x) := by
  by_cases hx : x ∈ F
  · apply closure_subset_iff_isClosed.mp
    exact isPreconnected_connectedComponentIn.closure.subset_connectedComponentIn
      (subset_closure (mem_connectedComponentIn hx))
      (closure_minimal (connectedComponentIn_subset F x) hF)
  · rw [connectedComponentIn_eq_empty hx]
    exact isClosed_empty

/-- Every composant of a nondegenerate compact connected Hausdorff space is dense. -/
theorem dense_composant [CompactSpace X] [T2Space X] [ConnectedSpace X] [Nontrivial X]
    (x : X) : Dense (composant x) := by
  apply dense_iff_inter_open.mpr
  intro U hU hUne
  by_cases hxU : x ∈ U
  · exact ⟨x, hxU, mem_composant_self x⟩
  obtain ⟨y, hy⟩ := hUne
  obtain ⟨F, hFy, hFc, hFU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hy)
  let V := interior F
  have hyV : y ∈ V := mem_interior_iff_mem_nhds.mpr hFy
  have hVU : closure V ⊆ U := (closure_minimal interior_subset hFc).trans hFU
  have hxV : x ∉ V := fun hx ↦ hxU (hVU (subset_closure hx))
  obtain ⟨z, hzC, hzV⟩ := connectedComponentIn_diff_inter_closure_nonempty
    isPreconnected_univ isCompact_univ isOpen_interior ⟨y, trivial, hyV⟩
    (show x ∈ (univ : Set X) \ V from ⟨trivial, hxV⟩)
  let C := connectedComponentIn ((univ : Set X) \ V) x
  have hCc : IsCompact C :=
    (isClosed_connectedComponentIn_of_isClosed
      (isClosed_univ.inter isOpen_interior.isClosed_compl) x).isCompact
  have hCp : C ≠ univ := by
    intro he
    have hyC : y ∈ C := he ▸ mem_univ y
    exact (connectedComponentIn_subset _ x hyC).2 hyV
  exact ⟨z, hVU hzV, C, hCc, isPreconnected_connectedComponentIn, hCp,
    mem_connectedComponentIn ⟨trivial, hxV⟩, hzC⟩

variable [CompactSpace X] [T2Space X] [SecondCountableTopology X]

/-- The component used by a basis element in the compact composant exhaustion. -/
def composantPiece (x : X) (U : countableBasis X) : Set X :=
  connectedComponentIn (U.val)ᶜ x

omit [T2Space X] in
/-- Each composant-exhaustion piece is compact. -/
theorem isCompact_composantPiece (x : X) (U : countableBasis X) :
    IsCompact (composantPiece x U) :=
  (isClosed_connectedComponentIn_of_isClosed
    (isOpen_of_mem_countableBasis U.property).isClosed_compl x).isCompact

omit [CompactSpace X] [T2Space X] in
/-- No basis piece fills the space, since the basis element is nonempty. -/
theorem composantPiece_ne_univ (x : X) (U : countableBasis X) : composantPiece x U ≠ univ := by
  obtain ⟨u, hu⟩ := nonempty_of_mem_countableBasis U.property
  intro he
  have huc : u ∈ composantPiece x U := he ▸ mem_univ u
  exact connectedComponentIn_subset U.valᶜ x huc hu

/-- A composant is a countable union of proper compact connected sets. -/
theorem composant_eq_iUnion (x : X) : composant x = ⋃ U : countableBasis X, composantPiece x U := by
  ext y
  constructor
  · rintro ⟨K, hKc, hK, hKp, hxK, hyK⟩
    obtain ⟨z, hz⟩ := (ne_univ_iff_exists_notMem K).mp hKp
    obtain ⟨U, hU, hzU, hUK⟩ := (isBasis_countableBasis X).mem_nhds_iff.mp
      (hKc.isClosed.isOpen_compl.mem_nhds hz)
    have hKU : K ⊆ Uᶜ := fun w hw hu ↦ hUK hu hw
    apply mem_iUnion.mpr
    exact ⟨⟨U, hU⟩, hK.subset_connectedComponentIn hxK hKU hyK⟩
  · intro hy
    obtain ⟨U, hyU⟩ := mem_iUnion.mp hy
    have hx : x ∈ U.valᶜ := by
      by_contra hx
      have hempty : composantPiece x U = ∅ := connectedComponentIn_eq_empty hx
      simp only [hempty, mem_empty_iff_false] at hyU
    exact ⟨composantPiece x U, isCompact_composantPiece x U, isPreconnected_connectedComponentIn,
      composantPiece_ne_univ x U, mem_connectedComponentIn hx, hyU⟩

/-- Every composant in a compact second-countable Hausdorff space is sigma compact. -/
theorem isSigmaCompact_composant (x : X) : IsSigmaCompact (composant x) := by
  rw [composant_eq_iUnion]
  exact isSigmaCompact_iUnion_of_isCompact _ (isCompact_composantPiece x)

/-- Each composant has a G-delta complement, giving its F-sigma description. -/
theorem isGδ_compl_composant (x : X) : IsGδ (composant x)ᶜ := by
  rw [composant_eq_iUnion, compl_iUnion]
  exact IsGδ.iInter fun U ↦ (isCompact_composantPiece x U).isClosed.isOpen_compl.isGδ

/-- In an indecomposable continuum each composant has empty interior. -/
theorem IndecomposableSpace.interior_composant_eq_empty [PreconnectedSpace X]
    (h : IndecomposableSpace X) (x : X) : interior (composant x) = ∅ := by
  rw [composant_eq_iUnion]
  apply interior_iUnion_of_isClosed
  · intro U
    exact (isCompact_composantPiece x U).isClosed
  · intro U
    exact h.isNowhereDense (isCompact_composantPiece x U) isPreconnected_connectedComponentIn
      (composantPiece_ne_univ x U)

/-- Every composant of a nonempty indecomposable continuum is proper. -/
theorem IndecomposableSpace.composant_ne_univ [ConnectedSpace X]
    (h : IndecomposableSpace X) (x : X) : composant x ≠ univ := by
  intro he
  have hi := h.interior_composant_eq_empty x
  rw [he, interior_univ] at hi
  exact Set.univ_nonempty.ne_empty hi

omit [SecondCountableTopology X] in
/-- Every path stays in the composant of its initial endpoint. -/
theorem IndecomposableSpace.path_mem_composant [PreconnectedSpace X] [Nontrivial X]
    (h : IndecomposableSpace X) {x y : X} (p : Path x y) : y ∈ composant x := by
  let : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  refine ⟨range p, isCompact_range p.continuous, (isConnected_range p.continuous).isPreconnected,
    ?_, ⟨0, p.source⟩, ⟨1, p.target⟩⟩
  intro he
  exact h.not_surjective_of_locallyConnected p.continuous (range_eq_univ.mp he)

/-- A nondegenerate compact second-countable indecomposable continuum is not path connected. -/
theorem IndecomposableSpace.not_pathPreconnectedSpace [ConnectedSpace X] [Nontrivial X]
    (h : IndecomposableSpace X) : ¬PathPreconnectedSpace X := by
  intro hp
  let x : X := Classical.choice inferInstance
  apply h.composant_ne_univ x
  apply eq_univ_of_forall
  intro y
  obtain ⟨p⟩ := PathPreconnectedSpace.joined x y
  exact h.path_mem_composant p

end TopologyByExample
end
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.SparseTwin018
section _Consolidated_002

/-!
# `TopologyByExample.Theorems.SparseTwin018`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ArcLikeRepresentation
section _Consolidated_001

/-!
# An actual inverse-sequence representation of arc-like compact metric spaces

The recursively extended finite stages determine actual bonding maps and
surjective coordinate approximations. Their quantitative bounds give a
homeomorphism to the interval inverse limit. The initial bonding maps are
not required to be onto; that normalization is a separate step.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval
open TopologyByExample.InverseApproximation

namespace TopologyByExample.ArcLike

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- Arbitrarily small-fiber interval maps construct a quantitatively controlled inverse system. -/
theorem HasIntervalMaps.exists_smallRadiusSystem (hX : HasIntervalMaps X) :
    ∃ D : ApproximateSystem X, (∀ i, D.radius i ≤ 1 / 8) ∧
      ∀ (i : ℕ) x y, 1 / ((i : ℝ) + 1) ≤ dist x y →
        2 * D.radius i < dist (D.coordinate i x) (D.coordinate i y) := by
  classical
  choose next bond hradius hearlier hstep using exists_next_stage hX
  let P : (n : ℕ) → Stage X n := Nat.rec (exists_initial_stage hX).some next
  let f : ℕ → C(I, I) := fun n ↦ bond n (P n)
  let g : ℕ → C(X, I) := fun n ↦ (P n).map
  let r : ℕ → ℝ := fun n ↦ (P n).radius n
  have radius_eq (i n : ℕ) (hin : i ≤ n) : (P n).radius i = r i := by
    induction n with
    | zero =>
      have hi : i = 0 := by omega
      subst i
      rfl
    | succ n ih =>
      by_cases he : i = n + 1
      · subst i
        rfl
      · have hn : i ≤ n := by omega
        exact (hradius n (P n) i hn).trans (ih hn)
  have earlier_eq (i n : ℕ) (hin : i ≤ n) : (P n).earlier i = transition f i n := by
    induction n with
    | zero =>
      have hi : i = 0 := by omega
      subst i
      exact (P 0).earlier_self
    | succ n ih =>
      by_cases he : i = n + 1
      · subst i
        rw [transition_eq_id f (n + 1) (n + 1) le_rfl]
        exact (P (n + 1)).earlier_self
      · have hn : i ≤ n := by omega
        rw [transition_succ f i n hn]
        exact (hearlier n (P n) i hn).trans (congrArg (fun k : C(I, I) ↦ k.comp (f n)) (ih hn))
  refine ⟨{ bonding := f
            coordinate := g
            radius := r
            radius_pos := fun i ↦ (P i).radius_pos i
            onto := fun i ↦ (P i).onto
            step_bound := ?_
            separates := ?_ }, (fun i ↦ (P i).radius_small i),
      fun i x y hxy ↦ (P i).separates x y hxy⟩
  · intro i n hin x
    have h := hstep n (P n) i hin x
    rw [radius_eq i n hin, earlier_eq i n hin,
      show (next n (P n)).earlier i = (P (n + 1)).earlier i from rfl,
      earlier_eq i (n + 1) (by omega)] at h
    simpa only [coordinateApproximation_eq_transition f g i n hin,
      coordinateApproximation_eq_transition f g i (n + 1) (by omega),
      ContinuousMap.comp_apply, g] using h
  · intro x y hxy
    obtain ⟨i, hi⟩ := exists_nat_one_div_lt (dist_pos.mpr hxy)
    exact ⟨i, (P i).separates x y hi.le⟩

/-- Arc-like compact metric spaces admit an actual interval inverse-limit homeomorphism. -/
theorem HasIntervalMaps.exists_inverse_limit_homeomorph (hX : HasIntervalMaps X) :
    ∃ f : ℕ → C(I, I), Nonempty (X ≃ₜ SequentialInverseLimit.Limit (X := fun _ ↦ I) f) := by
  obtain ⟨D, _, _⟩ := hX.exists_smallRadiusSystem
  exact ⟨D.bonding, ⟨D.homeomorph⟩⟩

/-- Arc-like maps construct exact compatible interval coordinates
with a prescribed shrinking scale. -/
theorem HasIntervalMaps.exists_exact_coordinates (hX : HasIntervalMaps X) :
    ∃ (f : ℕ → C(I, I)) (g : ℕ → C(X, I)),
      (∀ n, HasSmallFibers (g n) (1 / ((n : ℝ) + 1))) ∧
      ∀ n x, f n (g (n + 1) x) = g n x := by
  obtain ⟨D, _, hsep⟩ := hX.exists_smallRadiusSystem
  refine ⟨D.bonding, D.limitCoordinate, ?_, D.bonding_limitCoordinate⟩
  intro n x y he
  by_contra hd
  have hs := hsep n x y (not_lt.mp hd)
  have htri := dist_triangle (D.coordinate n x) (D.limitCoordinate n x) (D.coordinate n y)
  have hx := D.dist_coordinate_limit_le n x
  have hy := D.dist_coordinate_limit_le n y
  rw [he] at htri hx
  rw [dist_comm (D.limitCoordinate n y)] at htri
  linarith

end TopologyByExample.ArcLike

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.SmallFiberEmbeddings
section _Consolidated_002

/-!
# Embeddings from arbitrarily close maps with small fibers

Suppose a nonempty family of continuous maps from a compact metric space to a
complete metric space can be approximated, within that family, by maps with
arbitrarily small fibers. Choosing successive approximations with retained
positive separation radii gives a uniformly convergent sequence whose limit
is injective. The construction keeps every earlier separation estimate, so
injectivity is proved independently of mere uniform convergence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Filter

namespace TopologyByExample.SmallFiberEmbeddings

variable {X Y : Type*} [MetricSpace X] [CompactSpace X] [MetricSpace Y]

/-- A map approximation with positive radii retained for every earlier stage. -/
structure Stage (F : Set C(X, Y)) (n : ℕ) where
  /-- The current continuous map. -/
  map : C(X, Y)
  /-- The map stays in the specified approximation family. -/
  mem : map ∈ F
  /-- Positive separation radii, with unused entries after the current stage. -/
  radius : ℕ → ℝ
  /-- Every radius is positive. -/
  radius_pos : ∀ i, 0 < radius i
  /-- Points separated at the current domain scale have a strict image separation. -/
  separates : ∀ x y, 1 / ((n : ℝ) + 1) ≤ dist x y →
    2 * radius n < dist (map x) (map y)

variable (F : Set C(X, Y))
variable (hF : ∀ f ∈ F, ∀ ε > 0, ∀ η > 0,
  ∃ g ∈ F, dist f g < ε ∧ ArcLike.HasSmallFibers g η)

include hF in
/-- The approximation hypothesis supplies an initial separating stage. -/
theorem exists_initial_stage (hne : F.Nonempty) : Nonempty (Stage F 0) := by
  obtain ⟨f, hf⟩ := hne
  obtain ⟨g, hg, _, hsmall⟩ := hF f hf 1 zero_lt_one 1 zero_lt_one
  obtain ⟨r, hr, _, hsep⟩ := ArcLike.HasSmallFibers.exists_separation_radius hsmall
  exact ⟨{ map := g
           mem := hg
           radius := fun _ ↦ r
           radius_pos := fun _ ↦ hr
           separates := by simpa using hsep }⟩

include hF in
/-- Each new map preserves all earlier error allowances and stores its own separation radius. -/
theorem exists_next_stage (n : ℕ) (P : Stage F n) :
    ∃ Q : Stage F (n + 1), (∀ i, i ≤ n → Q.radius i = P.radius i) ∧
      ∀ i, i ≤ n → dist P.map Q.map ≤ P.radius i / 2 / 2 ^ n := by
  classical
  let δ : Fin (n + 1) → ℝ := fun i ↦ P.radius i / 2 / 2 ^ n
  have hδ (i : Fin (n + 1)) : 0 < δ i := by
    have := P.radius_pos i
    dsimp [δ]
    positivity
  let ε := Finset.univ.inf' Finset.univ_nonempty δ
  have hε : 0 < ε := (Finset.lt_inf'_iff _).mpr fun i _ ↦ hδ i
  obtain ⟨g, hg, hdist, hsmall⟩ := hF P.map P.mem ε hε
    (1 / (((n + 1 : ℕ) : ℝ) + 1)) (by positivity)
  obtain ⟨r, hr, _, hsep⟩ := ArcLike.HasSmallFibers.exists_separation_radius hsmall
  let Q : Stage F (n + 1) :=
    { map := g
      mem := hg
      radius := Function.update P.radius (n + 1) r
      radius_pos := by
        intro i
        by_cases hi : i = n + 1
        · simp only [hi, Function.update_self]; exact hr
        · simpa only [Function.update_of_ne hi] using P.radius_pos i
      separates := by simpa only [Function.update_self] using hsep }
  refine ⟨Q, (fun i hi ↦ Function.update_of_ne (by omega) _ _), ?_⟩
  intro i hi
  exact hdist.le.trans (Finset.inf'_le _ (Finset.mem_univ (⟨i, by omega⟩ : Fin (n + 1))))

include hF in
/-- Arbitrarily close small-fiber approximations construct an actual closed embedding. -/
theorem exists_embedding [CompleteSpace Y] (hne : F.Nonempty) :
    ∃ e : C(X, Y), IsClosedEmbedding e := by
  classical
  choose next hradius hstep using exists_next_stage F hF
  let P : (n : ℕ) → Stage F n := Nat.rec (exists_initial_stage F hF hne).some next
  let r : ℕ → ℝ := fun i ↦ (P i).radius i
  let u : ℕ → C(X, Y) := fun n ↦ (P n).map
  have rpos (i : ℕ) : 0 < r i := (P i).radius_pos i
  have radius_eq (i n : ℕ) (hin : i ≤ n) : (P n).radius i = r i := by
    induction n with
    | zero =>
      have hi : i = 0 := by omega
      subst i
      rfl
    | succ n ih =>
      by_cases he : i = n + 1
      · subst i
        rfl
      · have hn : i ≤ n := by omega
        exact (hradius n (P n) i hn).trans (ih hn)
  have hbound (i n : ℕ) (hin : i ≤ n) : dist (u n) (u (n + 1)) ≤ r i / 2 / 2 ^ n := by
    have h := hstep n (P n) i hin
    rw [radius_eq i n hin] at h
    exact h
  have hcauchy : CauchySeq u :=
    cauchySeq_of_le_geometric_two (C := r 0) (fun n ↦ hbound 0 n (Nat.zero_le n))
  obtain ⟨e, he⟩ := cauchySeq_tendsto_of_complete hcauchy
  have herror (i : ℕ) : dist (u i) e ≤ r i := by
    let v : ℕ → C(X, Y) := fun n ↦ u (max i n)
    have hvs (n : ℕ) : dist (v n) (v (n + 1)) ≤ r i / 2 / 2 ^ n := by
      have hr := rpos i
      by_cases hin : i ≤ n
      · simpa only [v, max_eq_right hin, max_eq_right (show i ≤ n + 1 by omega)]
          using hbound i n hin
      · simp only [v, max_eq_left (show n ≤ i by omega),
          max_eq_left (show n + 1 ≤ i by omega), dist_self]
        positivity
    have heq : v =ᶠ[atTop] u := by
      filter_upwards [eventually_ge_atTop i] with n hn
      exact congrArg u (max_eq_right hn)
    have hv : Tendsto v atTop (𝓝 e) := he.congr' heq.symm
    have hb := dist_le_of_le_geometric_two_of_tendsto₀ (C := r i) hvs hv
    simpa only [v, max_eq_left (Nat.zero_le i)] using hb
  have hinj : Function.Injective e := by
    intro x y hxy
    by_contra hne
    obtain ⟨i, hi⟩ := exists_nat_one_div_lt (dist_pos.mpr hne)
    have hsep := (P i).separates x y hi.le
    have hx := (ContinuousMap.dist_apply_le_dist x).trans (herror i)
    have hy := (ContinuousMap.dist_apply_le_dist y).trans (herror i)
    have htri := dist_triangle (u i x) (e x) (u i y)
    rw [hxy] at htri hx
    rw [dist_comm (e y)] at htri
    change 2 * r i < dist (u i x) (u i y) at hsep
    linarith
  exact ⟨e, e.continuous.isClosedEmbedding hinj⟩

end TopologyByExample.SmallFiberEmbeddings

end
end
end _Consolidated_002

end _Consolidated_002

-- Source: TopologyByExample.Theorems.SplitInverseSequenceDensity
section _Consolidated_003

/-!
# Density of the retained finite stages

In a split inverse sequence, retaining the nth projection of a point converges
to that point: every fixed earlier coordinate eventually agrees exactly.
Thus the increasing union of retained stages is dense. When the stages are
connected, deleting a point outside that union leaves a connected set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Filter

namespace TopologyByExample.SequentialInverseLimit

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)] [∀ n, Nonempty (X n)]
variable (f : ∀ n, C(X (n + 1), X n)) (s : ∀ n, C(X n, X (n + 1)))
variable (hfs : ∀ n x, f n (s n x) = x)

/-- Retained copies of the finite stages form an increasing family. -/
theorem monotone_retainedStage_range : Monotone (fun n ↦ range (retainedStage f s hfs n)) := by
  apply monotone_nat_of_le_succ
  intro n z hz
  obtain ⟨x, rfl⟩ := hz
  exact ⟨s n x, retainedStage_inclusion f s hfs n x⟩

/-- Retaining successive projections converges to the original inverse-limit point. -/
theorem tendsto_retainedStage_projection (z : Limit f) :
    Tendsto (fun n ↦ retainedStage f s hfs n (projection f n z)) atTop (𝓝 z) := by
  apply tendsto_subtype_rng.mpr
  apply tendsto_pi_nhds.mpr
  intro i
  have he : (fun n ↦ (retainedStage f s hfs n (projection f n z)).val i)
      =ᶠ[atTop] (fun _ ↦ z.val i) := by
    filter_upwards [eventually_ge_atTop i] with n hn
    exact projection_eq_of_le f hn (projection_retainedStage_self f s hfs n _)
  exact tendsto_const_nhds.congr' he.symm

/-- The retained-stage union is dense in the actual inverse limit. -/
theorem dense_retainedStage_union : Dense (⋃ n, range (retainedStage f s hfs n)) := by
  intro z
  exact mem_closure_of_tendsto (tendsto_retainedStage_projection f s hfs z)
    (Eventually.of_forall fun n ↦ mem_iUnion.mpr ⟨n, mem_range_self _⟩)

variable [∀ n, PreconnectedSpace (X n)]

/-- The increasing retained-stage union is connected. -/
theorem isPreconnected_retainedStage_union :
    IsPreconnected (⋃ n, range (retainedStage f s hfs n)) := by
  let x : X 0 := Classical.choice inferInstance
  apply isPreconnected_iUnion ⟨retainedStage f s hfs 0 x, ?_⟩
    (fun n ↦ isPreconnected_range (retainedStage f s hfs n).continuous)
  exact mem_iInter.mpr fun n ↦ monotone_retainedStage_range f s hfs
    (Nat.zero_le n) (mem_range_self x)

/-- A point outside every retained stage is an endpoint in the connected-complement sense. -/
theorem isPreconnected_puncture_of_not_retained {c : Limit f}
    (hc : c ∉ ⋃ n, range (retainedStage f s hfs n)) :
    IsPreconnected ({c}ᶜ : Set (Limit f)) := by
  apply (isPreconnected_retainedStage_union f s hfs).subset_closure
  · intro x hx he
    exact hc ((mem_singleton_iff.mp he) ▸ hx)
  · intro x _
    exact dense_retainedStage_union f s hfs x

end TopologyByExample.SequentialInverseLimit
end
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.StoneFactors
section _Consolidated_004

/-!
# `TopologyByExample.Theorems.StoneFactors`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ClosedDiscreteNaturals
section _Consolidated_001

/-!
# Closed copies of the naturals from failure of countable compactness

A T1 space that is not countably compact has an infinite set without an
accumulation point. Every subset of that set is closed. Selecting a countably
infinite subset therefore gives a closed embedding of the discrete naturals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample

/-- Failure of countable compactness in a T1 space supplies a closed discrete
copy of the naturals. -/
theorem exists_isClosedEmbedding_nat_of_not_countablyCompact
    {X : Type*} [TopologicalSpace X] [T1Space X] (hX : ¬CountablyCompactSpace X) :
    ∃ f : ℕ → X, IsClosedEmbedding f := by
  classical
  have hex : ∃ S : Set X, S.Infinite ∧ ∀ x, ¬AccPt x (𝓟 S) := by
    by_contra! hn
    apply hX
    apply isCountablyCompact_univ_iff.1
    apply isCountablyCompact_iff_infinite_subset_has_accPt.2
    intro S _ hS
    obtain ⟨x, hx⟩ := hn S hS
    exact ⟨x, mem_univ x, hx⟩
  obtain ⟨S, hS, hno⟩ := hex
  let : Infinite S := hS.to_subtype
  let e : ℕ ↪ S := Infinite.natEmbedding S
  let f : ℕ → X := fun n ↦ (e n).val
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  have hclosed (A : Set X) (hAS : A ⊆ S) : IsClosed A := by
    apply isClosed_iff_accPt.2
    intro x hx
    exact False.elim (hno x (hx.mono (principal_mono.2 hAS)))
  refine ⟨f, .of_continuous_injective_isClosedMap continuous_of_discreteTopology hf ?_⟩
  intro A _
  apply hclosed
  rintro _ ⟨n, _, rfl⟩
  exact (e n).property

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.StoneFactors
section _Consolidated_002

/-!
# The factor obstruction for normal products

A normal product of nonempty T1 spaces has at most countably many factors
which fail countable compactness. Closed copies of the discrete naturals in
the exceptional factors would otherwise embed an uncountable nonnormal power
as a closed subspace of the product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

/-- Stone's factor obstruction for arbitrary normal products of nonempty T1 spaces. -/
theorem countable_non_countablyCompact_factors_of_normal_pi
    {ι : Type*} (X : ι → Type*) [∀ i, TopologicalSpace (X i)]
    [∀ i, T1Space (X i)] [∀ i, Nonempty (X i)] [NormalSpace (∀ i, X i)] :
    {i | ¬CountablyCompactSpace (X i)}.Countable := by
  classical
  let B : Set ι := {i | ¬CountablyCompactSpace (X i)}
  by_contra hcount
  have hB : ¬Countable B := fun h ↦ hcount (countable_coe_iff.1 h)
  have hex (i : B) := exists_isClosedEmbedding_nat_of_not_countablyCompact i.property
  choose f hf using hex
  have hprod : IsClosedEmbedding (Pi.map f) := IsClosedEmbedding.piMap hf
  let e := Homeomorph.piEquivPiSubtypeProd (fun i ↦ i ∈ B) X
  let q : ∀ i : {i // i ∉ B}, X i := fun _ ↦ Classical.choice inferInstance
  have hslice : IsClosedEmbedding (fun a : (∀ i : B, X i) ↦ (a, q)) :=
    .of_continuous_injective_isClosedMap (continuous_id.prodMk continuous_const)
      (fun _ _ h ↦ congrArg Prod.fst h) (isClosedMap_prodMk_right q)
  have he := e.symm.isClosedEmbedding.comp (hslice.comp hprod)
  exact StoneProduct.not_normalSpace hB he.normalSpace

end TopologyByExample

end
end _Consolidated_002

end _Consolidated_004

-- Source: TopologyByExample.Theorems.EuclideanEmbedding
section _Consolidated_005

/-!
# Embeddings in finite powers of the real line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample

/-- Embeddability in a finite product of copies of the real line. -/
class EuclideanEmbeddable (X : Type*) [TopologicalSpace X] : Prop where
  /-- The coordinate set and the embedding. -/
  out : ∃ (ι : Type) (_ : Finite ι) (f : X → ι → ℝ), IsEmbedding f

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Restrict a Euclidean embedding along an embedding. -/
theorem EuclideanEmbeddable.of_embedding {f : X → Y} (hf : IsEmbedding f)
    (h : EuclideanEmbeddable Y) : EuclideanEmbeddable X := by
  obtain ⟨ι, hi, g, hg⟩ := h.out
  exact ⟨ι, hi, g ∘ f, hg.comp hf⟩

/-- Homeomorphisms preserve embeddability in Euclidean space. -/
theorem Homeomorph.euclideanEmbeddable_iff (e : X ≃ₜ Y) :
    EuclideanEmbeddable X ↔ EuclideanEmbeddable Y :=
  ⟨EuclideanEmbeddable.of_embedding e.symm.isEmbedding,
    EuclideanEmbeddable.of_embedding e.isEmbedding⟩

namespace EuclideanEmbeddable

/-- The real line is a one-coordinate space. -/
theorem real : EuclideanEmbeddable ℝ :=
  ⟨Unit, inferInstance, _, (_root_.Homeomorph.funUnique Unit ℝ).symm.isEmbedding⟩

/-- One coordinate suffices for subspaces of the line. -/
theorem of_real_line [h : EmbeddableInRealLine X] : EuclideanEmbeddable X := by
  obtain ⟨_, hf⟩ := h.out
  exact of_embedding hf real

/-- Join the two finite sets of coordinates. -/
theorem prod (hx : EuclideanEmbeddable X) (hy : EuclideanEmbeddable Y) :
    EuclideanEmbeddable (X × Y) := by
  obtain ⟨ι, hi, f, hf⟩ := hx.out
  obtain ⟨κ, hk, g, hg⟩ := hy.out
  let e : (ι ⊕ κ → ℝ) ≃ₜ (ι → ℝ) × (κ → ℝ) := _root_.Homeomorph.sumArrowHomeomorphProdArrow
  exact ⟨ι ⊕ κ, inferInstance, _, e.symm.isEmbedding.comp (hf.prodMap hg)⟩

/-- Subsets of the plane carry the induced topology. -/
theorem planar {s : Set (ℝ × ℝ)} : EuclideanEmbeddable s :=
  of_embedding IsEmbedding.subtypeVal (prod real real)

/-- The same applies to a subset of a planar subspace. -/
theorem planar_subspace {s : Set (ℝ × ℝ)} {t : Set s} : EuclideanEmbeddable t :=
  of_embedding IsEmbedding.subtypeVal planar

/-- Subsets of three-dimensional space in product coordinates. -/
theorem spatial {s : Set (ℝ × ℝ × ℝ)} : EuclideanEmbeddable s :=
  of_embedding IsEmbedding.subtypeVal (prod real (prod real real))

/-- The Euclidean norm induces the product topology. -/
theorem euclidean_subspace {n : ℕ} {s : Set (EuclideanSpace ℝ (Fin n))} :
    EuclideanEmbeddable s :=
  ⟨Fin n, inferInstance, _,
    (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin n ↦ ℝ)).toHomeomorph.isEmbedding.comp
    IsEmbedding.subtypeVal⟩

/-- A product of the line and one of its subspaces. -/
theorem strip {s : Set ℝ} : EuclideanEmbeddable (ℝ × s) :=
  prod real (of_embedding IsEmbedding.subtypeVal real)

/-- The ambient metric induces a metric. -/
theorem metrizable [h : EuclideanEmbeddable X] : MetrizableSpace X := by
  obtain ⟨_, _, _, hf⟩ := h.out
  exact hf.metrizableSpace

/-- A countable base restricts to a countable base. -/
theorem second_countable [h : EuclideanEmbeddable X] : SecondCountableTopology X := by
  obtain ⟨_, _, _, hf⟩ := h.out
  exact hf.secondCountableTopology

private theorem sequences (A : Type) [TopologicalSpace A] [MetrizableSpace A] [Countable A] :
    EuclideanEmbeddable (ℕ → A) := by
  have : EmbeddableInRealLine (ℕ → A) :=
    PolishSpaces.zeroDimensional_secondCountable_t1_embeddableInRealLine
  exact of_real_line

/-- Use a real coordinate for the sequence and a second for its density. -/
theorem duncan : EuclideanEmbeddable DuncanSpace :=
  of_embedding IsEmbedding.subtypeVal (prod (sequences ℕ) real)

/-- Record the rational coordinates and the norm. -/
theorem erdos : EuclideanEmbeddable ErdosSpace := by
  let f : ErdosSpace → (ℕ → ℚ) × ℝ :=
    fun x ↦ (ErdosSpace.coordinate x, ‖ErdosSpace.inclusion x‖)
  let g : (ℕ → ℚ) × ℝ → (ℕ → ℝ) × ℝ := fun x ↦ (fun i ↦ (x.1 i : ℝ), x.2)
  have hg : IsEmbedding g :=
    (IsEmbedding.piMap fun _ : ℕ ↦ Rat.isEmbedding_coe_real).prodMap .id
  refine of_embedding (f := f) ((IsEmbedding.of_comp_iff hg).mp ?_) (prod (sequences ℚ) real)
  have he : g ∘ f = HilbertNormGraph.graph ∘ ErdosSpace.inclusion := by
    ext x i
    · exact ErdosSpace.coordinate_cast x i
    · rfl
  rw [he]
  exact HilbertNormGraph.isEmbedding_graph.comp ErdosSpace.isometry_inclusion.isEmbedding

end EuclideanEmbeddable

end TopologyByExample
end

end _Consolidated_005
