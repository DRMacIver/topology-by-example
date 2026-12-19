/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Theorems.ProjectionTag
import all TopologyByExample.Spaces.RigidDendrite
import TopologyByExample.Theorems.SparseTwin007

/-!
# The finite edges of the rigid dendrite

Remove the points of infinite support. The resulting tree still contains all
the branch points and contracts radially to the root. Every path in an open
subset of the dendrite with endpoints in the tree can be replaced by a path
in the same open set using only finitely many edges. Indeed, sufficiently
large coordinate truncations preserve the endpoints and take the compact
image of the path into the given open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.IndependentProjection.MeagreTree

open RigidDendriteConstruction

/-- The points supported on some finite initial set of edges. -/
def carrier : Set RigidDendrite := {x | ∃ N, ∀ e ≥ N, coord x e = 0}

/-- The finite-support subtree, including all finite endpoints. -/
abbrev Tree := ↥carrier

/-- The endpoint of the first edge. -/
def root : Tree := ⟨rootPt, 0, fun e _ ↦ coord_rootPt e⟩

private theorem edge_mem (e : ℕ) {t : ℝ} (ht : 0 ≤ t) (ht' : t ≤ edgeLen e) :
    edgePoint e t ht ht' ∈ carrier := by
  refine ⟨e + 1, fun d hd ↦ coord_edgePoint_notMem _ _ _ _ fun ha ↦ ?_⟩
  exact (Nat.not_lt_of_ge (le_of_mem_ancestors ha)) hd

/-- The point with branch number `k + 3`. -/
def branch (k : ℕ) : Tree := ⟨branchPoint k, edge_mem _ _ _⟩

theorem nontrivial : Nontrivial Tree :=
  ⟨branch 0, root, fun he ↦ branchPoint_ne_root 0 (congrArg Subtype.val he)⟩

theorem dense : Dense carrier :=
  dense_range_branchPoint.mono (range_subset_iff.mpr fun k ↦ (branch k).property)

theorem dense_branch : Dense (range branch) := by
  apply dense_iff_inter_open.mpr
  rintro U hu ⟨x, hx⟩
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨_, hp, k, rfl⟩ := dense_range_branchPoint.inter_open_nonempty V hv ⟨x.val, hx⟩
  exact ⟨branch k, hp, k, rfl⟩

/-- Move radially along each finite path from the root. -/
def contraction : Tag.Contraction root where
  toFun p := ⟨geodesic ((p.1 : ℝ) * totalLen p.2.val) p.2.val, by
    obtain ⟨N, hn⟩ := p.2.property
    exact ⟨N, fun e he ↦ le_antisymm
      ((coord_geodesic_le _ _ e).trans_eq (hn e he)) (coord_nonneg _ _)⟩⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    exact continuous_geodesic.comp
      (((continuous_subtypeVal.comp continuous_fst).mul
        (continuous_totalLen.comp (continuous_subtypeVal.comp continuous_snd))).prodMk
          (continuous_subtypeVal.comp continuous_snd))
  map_zero_left x := by
    apply Subtype.ext
    change geodesic ((0 : I) * totalLen x.val) x.val = rootPt
    rw [Icc.coe_zero, zero_mul, geodesic_zero]
  map_one_left x := by
    apply Subtype.ext
    change geodesic ((1 : I) * totalLen x.val) x.val = x.val
    rw [Icc.coe_one, one_mul, geodesic_totalLen]
  prop' t x hx := by
    change x = root at hx
    subst x
    apply Subtype.ext
    apply ext_coord
    intro e
    change coord (geodesic (t * totalLen rootPt) rootPt) e = coord rootPt e
    exact le_antisymm (coord_geodesic_le _ _ e) (coord_nonneg _ _)

theorem contractible : ContractibleSpace Tree :=
  (contractible_iff_id_nullhomotopic _).mpr ⟨root, ⟨contraction.toHomotopy.symm⟩⟩

private theorem eventually_fixed (x : Tree) : ∀ᶠ n in atTop, trunc n x.val = x.val := by
  obtain ⟨N, hn⟩ := x.property
  filter_upwards [eventually_ge_atTop N] with n h
  apply ext_coord
  intro e
  rcases lt_or_ge e n with he | he
  · exact coord_trunc_lt he _
  rw [coord_trunc_ge he, hn e (h.trans he)]

private theorem eventually_mapsTo {U K : Set RigidDendrite} (ho : IsOpen U)
    (hk : IsCompact K) (hs : K ⊆ U) : ∀ᶠ n in atTop, MapsTo (trunc n) K U := by
  refine hk.induction_on (p := fun A ↦ ∀ᶠ n in atTop, MapsTo (trunc n) A U)
    (Eventually.of_forall fun _ ↦ mapsTo_empty _ _) ?_ ?_ ?_
  · exact fun _ _ h ht ↦ ht.mono fun _ he ↦ he.mono_left h
  · exact fun _ _ ha hb ↦ (ha.and hb).mono fun _ h ↦ h.1.union h.2
  intro x hx
  obtain ⟨F, ε, hε, hsub⟩ := exists_coord_box_subset ho (hs hx)
  let V := {y : RigidDendrite | ∀ e ∈ F, |coord y e - coord x e| < ε}
  have hv : V ∈ 𝓝 x := by
    apply (eventually_all_finset F).mpr
    intro e _
    exact (isOpen_lt ((continuous_coord e).sub continuous_const).abs continuous_const).mem_nhds
      (by simp [hε])
  refine ⟨V, mem_nhdsWithin_of_mem_nhds hv, ?_⟩
  filter_upwards [eventually_gt_atTop (F.sup id)] with n hn
  intro y hy
  apply hsub
  intro e he
  have he' : e < n := lt_of_le_of_lt (Finset.le_sup (f := id) he) hn
  rw [coord_trunc_lt he']
  exact hy e he

/-- Open subsets induce the same path relation between finite-support points. -/
theorem joinedIn {x y : Tree} {U : Set RigidDendrite} (hu : IsOpen U)
    (h : JoinedIn U x.val y.val) : JoinedIn (Subtype.val ⁻¹' U) x y := by
  obtain ⟨γ, hγ⟩ := h
  obtain ⟨n, hn, hx, hy⟩ := ((eventually_mapsTo hu
    (isCompact_range γ.continuous) (range_subset_iff.mpr hγ)).and
      ((eventually_fixed x).and (eventually_fixed y))).exists
  refine ⟨{
    toFun := fun t ↦ ⟨trunc n (γ t), n, fun e he ↦ coord_trunc_ge he _⟩
    continuous_toFun := ((continuous_trunc n).comp γ.continuous).subtype_mk _
    source' := Subtype.ext ((congrArg (trunc n) γ.source).trans hx)
    target' := Subtype.ext ((congrArg (trunc n) γ.target).trans hy)
  }, fun t ↦ hn (mem_range_self t)⟩

theorem ambient_locallyPathConnected : LocallyPathConnectedSpace RigidDendrite := by
  have := RigidDendrite.isCompletelyMetrizableSpace
  have := RigidDendrite.locallyConnectedSpace
  exact locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected

theorem locallyPathConnected : LocallyPathConnectedSpace Tree := by
  have := ambient_locallyPathConnected
  apply locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds.mpr
  intro x U hu hx
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  exact mem_of_superset (continuous_subtypeVal.continuousAt
    (pathComponentIn_mem_nhds (hv.mem_nhds hx))) fun _ h ↦ joinedIn hv h

end TopologyByExample.IndependentProjection.MeagreTree
