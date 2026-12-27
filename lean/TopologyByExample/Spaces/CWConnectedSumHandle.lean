/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWConnectedSumAxisCells
public import TopologyByExample.Spaces.CWConnectedSumDecompositionCells
public import TopologyByExample.Theorems.RankOneHomologyCover
public import TopologyByExample.Spaces.CWConnectedSumSplitting
import TopologyByExample.Theorems.TinyBundle013

/-!
# Connected sum with a sphere product

When the two lower skeleta are simply connected, so is the sum. When
their positive homology groups have one generator in disjoint sets of
degrees strictly below the boundary dimension, the sum acquires just
one further generator in the top dimension. If one summand is a product
of spheres both coordinate spheres are retracts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample

open CWComplexes CWManifolds

namespace WedgeAt

/-- A wedge of simply connected spaces at points with pointed contractible
open neighbourhoods is simply connected. -/
theorem simplyConnected_of_summands {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [T1Space X] [T1Space Y] [SimplyConnectedSpace X] [SimplyConnectedSpace Y]
    {x : X} {y : Y} {A : Set X} {B : Set Y}
    (hA : IsOpen A) (hB : IsOpen B) (hx : x ∈ A) (hy : y ∈ B)
    (cA : PointedContraction (⟨x, hx⟩ : A)) (cB : PointedContraction (⟨y, hy⟩ : B)) :
    SimplyConnectedSpace (WedgeAt X Y x y) := by
  let U := wedgeRegion x y univ B
  let V := wedgeRegion x y A univ
  have hU : IsOpen U := isOpen_univ.inter (hB.preimage continuous_retractRight)
  have hV : IsOpen V := (hA.preimage continuous_retractLeft).inter isOpen_univ
  have : ContractibleSpace (U ∩ V : Set (WedgeAt X Y x y)) := by
    rw [show U ∩ V = _ from region_inter]
    exact regionContractible hx hy cA cB
  have : SimplyConnectedSpace U :=
    (regionHomotopyEquivLeft (x := x) hy cB).simplyConnectedSpace_iff.mpr inferInstance
  have : SimplyConnectedSpace V :=
    (regionSwap.toHomotopyEquiv.trans
      (regionHomotopyEquivLeft (x := y) hx cA)).simplyConnectedSpace_iff.mpr inferInstance
  exact simplyConnected_of_open_simplyConnected_cover hU hV (region_cover hx hy)

end WedgeAt

namespace CWConnectedSum

section Sums

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [T2Space X] [T2Space Y]
  [CompactSpace X] [CompactSpace Y] {A : Set X} {B : Set Y}
  {d : ℕ} (a : CellAttach X A (d + 2)) (b : CellAttach Y B (d + 2))

/-- A sum in dimension at least two with simply connected lower skeleta
is simply connected. -/
theorem simple_of_skeleta [SimplyConnectedSpace A] [SimplyConnectedSpace B] :
    SimplyConnectedSpace (Space a b) := by
  have := pathConnected_inter a b
  have : SimplyConnectedSpace (left a b) :=
    (leftEquiv a b).simplyConnectedSpace_iff.mpr inferInstance
  have : SimplyConnectedSpace (right a b) :=
    (rightEquiv a b).simplyConnectedSpace_iff.mpr inferInstance
  exact simplyConnected_of_open_simplyConnected_cover (open_left a b) (open_right a b) (cover a b)

/-- In the absence of adjacent or coincident degrees, the lower skeleta
supply all generators below the top degree. -/
theorem homology_of_skeleta {R : Type} [CommRing R] {s t : Finset ℕ}
    (hs : RankOneHomology R A s) (ht : RankOneHomology R B t)
    (hst : Disjoint s t) (h₁ : d + 1 ∉ s ∪ t) (h₂ : d + 2 ∉ s ∪ t) :
    RankOneHomology R (Space a b) (insert (d + 2) (s ∪ t)) := by
  have := pathConnected_inter a b
  have hi := (RankOneHomology.sphere R d.succ_pos).of_homotopyEquiv (interEquiv a b)
  have ho := RankOneHomology.openCover (open_left a b) (open_right a b) (cover a b)
    (hs.of_homotopyEquiv (leftEquiv a b)) (ht.of_homotopyEquiv (rightEquiv a b)) hi
    (by simpa only [Finset.disjoint_singleton_left]) (by
      simpa only [Finset.image_singleton, Finset.disjoint_singleton_left]) hst
  simpa only [Finset.image_singleton, Finset.union_singleton] using ho

end Sums

/-- Coordinate spheres of dimension at least two have simply connected union. -/
theorem axes_simple (m n : ℕ) : SimplyConnectedSpace (axes (m + 2) (n + 2)) := by
  obtain ⟨U, hU, hp, ⟨cp⟩⟩ := poleNeighbourhood (n + 2)
  obtain ⟨V, hV, hq, ⟨cq⟩⟩ := poleNeighbourhood (m + 2)
  have := euclSphere_simplyConnected m
  have := euclSphere_simplyConnected n
  exact (axesEquiv (m + 2) (n + 2)).toHomotopyEquiv.simplyConnectedSpace_iff.mp
    (WedgeAt.simplyConnected_of_summands hU hV hp hq cp cq)

/-- The two coordinate spheres of distinct dimensions give generators in
two distinct positive degrees. -/
theorem axes_homology (R : Type) [CommRing R] {m n : ℕ} (hm : 0 < m) (hn : 0 < n)
    (h : m ≠ n) : RankOneHomology R (axes m n) {n, m} := by
  have h' : RankOneHomology R (SphereWedge m n) ({n} ∪ {m}) := by
    refine (RankOneHomology.sphere R hn).of_sum (RankOneHomology.sphere R hm)
      (by simp [Ne.symm h]) ?_
    rintro (_ | k) hk
    · exact (lt_irrefl _ hk).elim
    · exact ⟨axesHomology m n R k⟩
  simpa using h'.of_homotopyEquiv (axesEquiv m n).symm.toHomotopyEquiv

section Product

variable {X : Type} [TopologicalSpace X] {A : Set X} {m n : ℕ}

/-- With a sphere as the first skeleton, the whole sum has a seven-cell
CW structure. -/
theorem cw_of_sphere_product [T2Space X] {k : ℕ} (a : CellAttach X A (m + (n + 1)))
    (e : A ≃ₜ EuclSphere k) (hk : 0 < k) (h : k < m + (n + 1)) (hm : 0 < m) :
    CWComplexSpace (Space a (productAttach m (n + 1))) := by
  have : NeZero m := ⟨hm.ne'⟩
  let p := diskCorner m (n + 1)
  let c := sphereCell e (endpoint a p)
  have hp : endpoint (productAttach m (n + 1)) p = poles m (n + 1) :=
    Subtype.ext (ray_diskCorner m (n + 1))
  exact cw_of_decompositions (d := m + n) a (productAttach m (n + 1))
    (Decomposition.ofSphere hk c) (axisCells hm n.succ_pos) p (Nat.add_pos_left hm _)
    (fun i ↦ (Decomposition.ofSphere_bound hk c i).trans_lt h)
    (axisCells_bound hm n.succ_pos) (Decomposition.ofSphere_vertex hk c)
    (by rw [hp]; exact axisCells_vertex hm n.succ_pos)

variable (a : CellAttach X A (m + n))

/-- Projection onto the first coordinate sphere. -/
@[expose] def projection : C(Space a (productAttach m n), EuclSphere m) :=
  ⟨fun z ↦ z.val.2.1, (snd a (productAttach m n)).continuous.fst⟩

/-- The coordinate sphere inside the lower skeleton of the product. -/
@[expose] def sectionMap : C(EuclSphere m, Space a (productAttach m n)) :=
  (rightEnd a (productAttach m n)).comp (firstAxis m n)

theorem projection_section : Function.LeftInverse (projection a) (sectionMap a) :=
  fun _ ↦ rfl

/-- The sphere retract rules out asphericity. -/
theorem not_aspherical_product (hm : 2 ≤ m) :
    ¬AsphericalSpace (Space a (productAttach m n)) :=
  fun _ ↦ euclSphere_not_aspherical m hm
    (asphericalSpace_of_retract (sectionMap a) (projection a) (projection_section a))

/-- Project onto the first sphere, take antipodes and return along the section. -/
theorem no_fixed_product : ¬FixedPointProperty (Space a (productAttach m n)) := by
  intro h
  let f : C(EuclSphere m, EuclSphere m) :=
    ⟨fun x ↦ ⟨-x.val, by simp⟩, by fun_prop⟩
  obtain ⟨x, hx⟩ := h.out _ ((sectionMap a).comp (f.comp (projection a))).continuous
  have he : f (projection a x) = projection a x :=
    (projection_section a _).symm.trans (congrArg (projection a) hx)
  have ha : -(projection a x).val = (projection a x).val := congrArg Subtype.val he
  apply ne_zero_of_mem_unit_sphere (projection a x)
  ext i
  have hi : -(projection a x).val i = (projection a x).val i :=
    congrArg (fun v ↦ v i) ha
  exact (CharZero.eq_neg_self_iff.mp hi.symm)

end Product

end CWConnectedSum

end TopologyByExample
