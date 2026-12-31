/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RealDirectSumWedge
import all TopologyByExample.Spaces.RealDirectSumWedge
import all TopologyByExample.Spaces.RealDirectSum
public import TopologyByExample.Theorems.ChoquetPartitions
import TopologyByExample.Theorems.CWFixedCategoryEscape

/-!
# The finned direct sum

Inside the countable direct sum of real lines take the union of the planes supported on
the first n + 1 even coordinates and the single odd coordinate 2n + 1. The points with a
nonzero odd coordinate form a dense open locally compact subspace. In the strong Choquet
game the first player can keep marking points supported on even coordinates while requiring
successively more even coordinates to be nonzero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.FinnedDirectSum

open RealDirectSum RealDirectSumWedge

/-- The plane spanned by the even axes through index 2n and the axis of index 2n + 1. -/
def plane (n : ℕ) : Set RealDirectSum :=
  suppSet (fun k ↦ 2 * n + 1 < k ∨ (Odd k ∧ k ≠ 2 * n + 1))

/-- The union of the finite-dimensional coordinate planes. -/
def carrier : Set RealDirectSum := ⋃ n, plane n

/-- The finned direct sum, with the topology induced from the direct sum. -/
abbrev Space : Type := carrier

private theorem spine_subset : suppSet Odd ⊆ carrier := by
  intro x hx
  obtain ⟨n, hn⟩ := eventuallyZero x
  exact mem_iUnion.mpr ⟨n, fun k hk ↦ hk.elim (fun _ ↦ hn k (by omega)) (fun h ↦ hx k h.1)⟩

/-- The origin belongs to the space. -/
theorem nonempty : Nonempty Space := ⟨⟨0, spine_subset (zeroMem _)⟩⟩

/-- Both the origin and the first unit vector lie on the even axes. -/
theorem nontrivial : Nontrivial Space := by
  refine ⟨⟨⟨0, spine_subset (zeroMem _)⟩, ⟨axis 0, spine_subset (axisMem (by simp))⟩, ?_⟩⟩
  intro h
  have := congrArg (fun x : Space ↦ x.val 0) h
  simp [axis] at this

/-! ### The cubical subcomplex -/

private theorem cubical : IsClosed carrier ∧ CWComplexSpace Space := by
  let _ := cubicalCW
  let I (d : ℕ) : Set (CubicalCell d) :=
    {c | ∃ n, cubicalMapCell d c '' closedBall 0 1 ⊆ plane n}
  have hsub (d : ℕ) (c : I d) :
      CWComplex.closedCell (C := (univ : Set RealDirectSum)) d c.val ⊆ carrier := by
    obtain ⟨n, hn⟩ := c.property
    exact hn.trans (subset_iUnion plane n)
  have hcover : (⋃ (d : ℕ) (c : I d),
      CWComplex.openCell (C := (univ : Set RealDirectSum)) d c.val) = carrier := by
    refine Subset.antisymm (iUnion₂_subset fun d c ↦
      (CWComplex.openCell_subset_closedCell (C := (univ : Set RealDirectSum))
        d c.val).trans (hsub d c)) ?_
    intro x hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    let c : CubicalCell (activeDims (cubicalCodeOf x)).card := ⟨cubicalCodeOf x, rfl⟩
    have hc : c ∈ I _ := ⟨n, closedCellSubset hn c rfl⟩
    have ht := cubicalCodeOf_mem x
    exact mem_iUnion₂.mpr ⟨_, ⟨c, hc⟩, _, (cubicalMapCell _ c).map_target ht,
      (cubicalMapCell _ c).right_inv ht⟩
  let E := CWComplex.Subcomplex.mk' univ carrier I hsub hcover
  have : CWComplex carrier := inferInstanceAs (CWComplex (E : Set RealDirectSum))
  exact ⟨E.closed, cwComplexSpaceOfClosed E.closed 0 (spine_subset (zeroMem _))⟩

/-- The integer grid restricts to a CW decomposition of the union of the planes. -/
theorem cwComplexSpace : CWComplexSpace Space := cubical.2

/-! ### Perturbations in the coordinate planes -/

private theorem perturb {Q : ℕ → Prop} (hs : suppSet Q ⊆ carrier) {k : ℕ} (hk : ¬Q k)
    {U : Set Space} (hu : IsOpen U) {x : Space} (hxu : x ∈ U) (hx : x.val ∈ suppSet Q) :
    ∃ y ∈ U, y.val ∈ suppSet Q ∧ y.val k ≠ 0 := by
  by_cases hxk : x.val k = 0
  · let g : ℝ → Space := fun t ↦ ⟨seg x.val (axis k) t, hs (segMem hx (axisMem hk) t)⟩
    have hg : Continuous g := (continuousSeg _ _).subtype_mk _
    have hzero : g 0 = x := Subtype.ext (by simp [g, seg])
    have hmem : g ⁻¹' U ∈ 𝓝 (0 : ℝ) :=
      (hu.preimage hg).mem_nhds (show g 0 ∈ U by rwa [hzero])
    obtain ⟨t, hpos, ht⟩ := Filter.nonempty_of_mem (inter_mem_nhdsWithin (Ioi (0 : ℝ)) hmem)
    refine ⟨g t, ht, segMem hx (axisMem hk) t, ?_⟩
    change seg x.val (axis k) t k ≠ 0
    simpa [segApply, hxk, axis] using (show 0 < t from hpos).ne'
  · exact ⟨x, hxu, hx, hxk⟩

private theorem compact_nhds {n : ℕ} {x : Space} (hx : x.val (2 * n + 1) ≠ 0) :
    ∃ K ∈ 𝓝 x, IsCompact K := by
  let d := 2 * n + 2
  let p (y : Space) (i : Fin d) := y.val i.val
  have hp : Continuous p := continuous_pi fun i ↦ (continuous_eval _).comp continuous_subtypeVal
  let K := embedN d '' closedBall (p x) 1
  have hk : IsCompact K := (isCompact_closedBall _ _).image (continuous_embedN d)
  refine ⟨Subtype.val ⁻¹' K, ?_, cubical.1.isClosedEmbedding_subtypeVal.isCompact_preimage hk⟩
  have ho : IsOpen {y : Space | y.val (2 * n + 1) ≠ 0} :=
    isOpen_ne_fun ((continuous_eval _).comp continuous_subtypeVal) continuous_const
  refine mem_of_superset (inter_mem (ho.mem_nhds hx)
    (hp.continuousAt.preimage_mem_nhds (ball_mem_nhds (p x) one_pos))) ?_
  rintro y ⟨hy, hyb⟩
  obtain ⟨m, hm⟩ := mem_iUnion.mp y.property
  have heq : 2 * n + 1 = 2 * m + 1 := by
    by_contra h
    exact hy (hm _ (Or.inr ⟨⟨n, rfl⟩, h⟩))
  refine ⟨p y, ball_subset_closedBall hyb, RealDirectSum.ext fun k ↦ ?_⟩
  rw [embedN_apply]
  split
  · rfl
  · exact (hm k (Or.inl (by dsimp [d] at *; omega))).symm

/-- Perturbation along the last axis of each plane gives a dense set of points with
compact neighbourhoods. -/
theorem baireSpace : BaireSpace Space := by
  refine baireSpace_of_dense_compact_nhds (dense_iff_inter_open.mpr ?_)
  rintro U hu ⟨x, hx⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp x.property
  obtain ⟨y, hy, -, hne⟩ := perturb (subset_iUnion plane n) (k := 2 * n + 1)
    (by simp) hu hx hn
  exact ⟨y, hy, compact_nhds hne⟩

/-- The coordinate hyperplanes cover the space, yet none contains a relatively open
nonempty part of the subspace supported on even coordinates. -/
theorem not_stronglyChoquetSpace : ¬StronglyChoquetSpace Space := by
  intro h
  let A : Set Space := Subtype.val ⁻¹' suppSet Odd
  let F (n : ℕ) : Set Space := {x | x.val (2 * n) = 0}
  have hc (n) : IsClosed (F n) :=
    isClosed_eq ((continuous_eval _).comp continuous_subtypeVal) continuous_const
  have hcov (x : Space) : ∃ n, x ∈ F n := by
    obtain ⟨n, hn⟩ := eventuallyZero x.val
    exact ⟨n, hn _ (by omega)⟩
  have ha : A.Nonempty := ⟨⟨0, spine_subset (zeroMem _)⟩, zeroMem _⟩
  obtain ⟨U, hu, ⟨x, hx, hxA⟩, n, hn⟩ :=
    StronglyChoquetSpace.exists_relative_open_of_closed_cover F hc hcov ha
  obtain ⟨y, hy, hyA, hne⟩ := perturb spine_subset (k := 2 * n) (by simp) hu hx hxA
  exact hne (hn ⟨hy, hyA⟩)

end TopologyByExample.FinnedDirectSum
