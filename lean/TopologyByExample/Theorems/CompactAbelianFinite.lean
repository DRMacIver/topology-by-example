/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Group.TransferInstance
public import Mathlib.Topology.Algebra.Group.Neighborhood
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Theorems.CompactAbelian.PeterWeyl
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.SparseTwin037

/-!
# `TopologyByExample.Theorems.CompactAbelianFinite`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CompactAbelianAction
section _Consolidated_001

/-!
# Compact semitopological groups and abelian homeomorphism groups

A double cluster point argument gives an open set of small uniform oscillation
for separately continuous real functions on compact products. Applied to translates
of a function separating the identity from a closed set, this proves the compact
case of Ellis's theorem. An abelian transitive homeomorphism group consequently
supplies a compatible group structure on any nonempty compact Hausdorff space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.HomeoGroups

section Oscillation

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace Y]
  (f : X → Y → ℝ) (hx : ∀ y, Continuous (fun x ↦ f x y)) (hy : ∀ x, Continuous (f x))

private def small : Prop :=
  ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ ∀ a ∈ U, ∀ b ∈ U, ∀ y, dist (f a y) (f b y) < 1

include hx hy in
private theorem find_pair (bad : ¬small f) (U : Set X) (hU : IsOpen U) (hne : U.Nonempty)
    (F : Finset X) :
    ∃ p : Y × Y, (∀ x ∈ F, dist (f x p.1) (f x p.2) < 1 / 8) ∧
      ∃ a ∈ U, 1 / 4 < dist (f a p.1) (f a p.2) := by
  by_contra! h
  let V (y : Y) := ⋂ x ∈ F, {z | dist (f x z) (f x y) < 1 / 8}
  have ho (y : Y) : IsOpen (V y) := isOpen_biInter_finset fun x _ ↦
    isOpen_lt ((hy x).dist continuous_const) continuous_const
  have cover : univ ⊆ ⋃ y, V y := by
    intro y _
    exact mem_iUnion.mpr ⟨y, mem_iInter₂.mpr fun x _ ↦ by simp⟩
  obtain ⟨T, hT⟩ := isCompact_univ.elim_finite_subcover V ho cover
  obtain ⟨c, hc⟩ := hne
  let W := U ∩ ⋂ y ∈ T, {x | dist (f x y) (f c y) < 1 / 8}
  have hW : IsOpen W := hU.inter (isOpen_biInter_finset fun y _ ↦
    isOpen_lt ((hx y).dist continuous_const) continuous_const)
  apply bad
  refine ⟨W, hW, ⟨c, hc, mem_iInter₂.mpr fun y _ ↦ by simp⟩, ?_⟩
  intro a ha b hb z
  obtain ⟨y, hyt, hzy⟩ := mem_iUnion₂.mp (hT (mem_univ z))
  have h' := h (z, y) (mem_iInter₂.mp hzy)
  have ha' : dist (f a y) (f c y) < 1 / 8 := mem_iInter₂.mp ha.2 y hyt
  have hb' : dist (f b y) (f c y) < 1 / 8 := mem_iInter₂.mp hb.2 y hyt
  have haz : dist (f a z) (f a y) ≤ 1 / 4 := h' a ha.1
  have hbz : dist (f b z) (f b y) ≤ 1 / 4 := h' b hb.1
  linarith [dist_triangle_right (f a z) (f b z) (f c y),
    dist_triangle (f a z) (f a y) (f c y), dist_triangle (f b z) (f b y) (f c y)]

private theorem closed_cluster {Z : Type*} [TopologicalSpace Z] {s : Set Z}
    {u : ℕ → Z} {z : Z} (hc : MapClusterPt z atTop u) (hs : IsClosed s)
    (n : ℕ) (h : ∀ m ≥ n, u m ∈ s) : z ∈ s :=
  closure_minimal (image_subset_iff.mpr fun _ hm ↦ h _ hm) hs
    (mapClusterPt_atTop_iff_forall_mem_closure.mp hc n)

include hx hy in
private theorem small_of_compact [CompactSpace X] [Nonempty X] : small f := by
  classical
  by_contra bad
  let S := {U : Set X // IsOpen U ∧ U.Nonempty} × Finset X
  have step (s : S) : ∃ (t : S) (x : X) (p : Y × Y),
      x ∈ s.1.val ∧ t.1.val ⊆ s.1.val ∧ x ∈ t.2 ∧ s.2 ⊆ t.2 ∧
      (∀ a ∈ s.2, dist (f a p.1) (f a p.2) < 1 / 8) ∧
      ∀ a ∈ t.1.val, 1 / 4 < dist (f a p.1) (f a p.2) := by
    obtain ⟨p, hp, a, ha, h⟩ := find_pair f hx hy bad _ s.1.property.1 s.1.property.2 s.2
    let V := s.1.val ∩ {z | 1 / 4 < dist (f z p.1) (f z p.2)}
    have ho : IsOpen V := s.1.property.1.inter
      (isOpen_lt continuous_const ((hx p.1).dist (hx p.2)))
    exact ⟨(⟨V, ho, a, ha, h⟩, insert a s.2), a, p, ha, inter_subset_left,
      Finset.mem_insert_self _ _, Finset.subset_insert _ _, hp, fun _ hz ↦ hz.2⟩
  choose next a p h using step
  let s : ℕ → S := Nat.rec (⟨univ, isOpen_univ, univ_nonempty⟩, ∅) (fun _ ↦ next)
  have hU : Antitone (fun n ↦ (s n).1.val) := antitone_nat_of_succ_le fun n ↦ (h (s n)).2.1
  have hF : Monotone (fun n ↦ (s n).2) := monotone_nat_of_le_succ fun n ↦ (h (s n)).2.2.2.1
  obtain ⟨x, hx'⟩ : ∃ x, MapClusterPt x atTop (a ∘ s) := exists_clusterPt_of_compactSpace _
  obtain ⟨q, hq⟩ : ∃ q, MapClusterPt q atTop (p ∘ s) := exists_clusterPt_of_compactSpace _
  have hd (z : X) : Continuous (fun r : Y × Y ↦ dist (f z r.1) (f z r.2)) :=
    ((hy z).comp continuous_fst).dist ((hy z).comp continuous_snd)
  have low : dist (f x q.1) (f x q.2) ≤ 1 / 8 := by
    refine closed_cluster hx' (isClosed_le ((hx q.1).dist (hx q.2)) continuous_const) 0 ?_
    intro n _
    change dist (f (a (s n)) q.1) (f (a (s n)) q.2) ≤ 1 / 8
    refine closed_cluster hq (isClosed_le (hd (a (s n))) continuous_const) (n + 1) ?_
    intro m hm
    exact ((h (s m)).2.2.2.2.1 _ (hF hm (h (s n)).2.2.1)).le
  have high : 1 / 4 ≤ dist (f x q.1) (f x q.2) := by
    refine closed_cluster hq (isClosed_le continuous_const (hd x)) 0 ?_
    intro n _
    change 1 / 4 ≤ dist (f x (p (s n)).1) (f x (p (s n)).2)
    refine closed_cluster hx' (isClosed_le continuous_const
      ((hx (p (s n)).1).dist (hx (p (s n)).2))) (n + 1) ?_
    intro m hm
    exact ((h (s n)).2.2.2.2.2 _ (hU hm (h (s m)).1)).le
  linarith

end Oscillation

section Ellis

variable {G : Type*} [Group G] [TopologicalSpace G] [CompactSpace G] [T2Space G]
  [SeparatelyContinuousMul G]

private theorem small_division {U : Set G} (hU : U ∈ 𝓝 (1 : G)) :
    ∃ V ∈ 𝓝 (1 : G), ∀ a ∈ V, ∀ b ∈ V, a * b⁻¹ ∈ U := by
  obtain ⟨W, hw, ho, h1⟩ := mem_nhds_iff.mp hU
  obtain ⟨f, h0, hf, _⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := (1 : G))) ho.isClosed_compl
    (disjoint_singleton_left.mpr (by simpa))
  obtain ⟨A, hA, ⟨c, hc⟩, hsmall⟩ := small_of_compact (fun a b : G ↦ f (a * b))
    (fun b ↦ f.continuous.comp (continuous_mul_const b))
    (fun a ↦ f.continuous.comp (continuous_const_mul a))
  refine ⟨(· * c) ⁻¹' A, (hA.preimage (continuous_mul_const c)).mem_nhds (by simpa), ?_⟩
  intro a ha b hb
  apply hw
  by_contra hn
  have h := hsmall (a * c) ha (b * c) hb (b * c)⁻¹
  have hf' : f (a * b⁻¹) = 1 := hf hn
  have h0' : f 1 = 0 := h0 rfl
  simp only [mul_inv_cancel] at h
  rw [mul_inv_rev, ← mul_assoc, mul_inv_cancel_right, hf', h0'] at h
  norm_num at h

/-- The compact case of Ellis's theorem: separate continuity of multiplication on a
compact Hausdorff group suffices for the operations to be continuous. -/
theorem isTopologicalGroup_of_compact_separatelyContinuousMul : IsTopologicalGroup G := by
  have hinv : Tendsto (fun a : G ↦ a⁻¹) (𝓝 1) (𝓝 1) := by
    intro U hU
    obtain ⟨V, hv, h⟩ := small_division hU
    rw [mem_map]
    exact mem_of_superset hv fun a ha ↦ show a⁻¹ ∈ U by
      simpa using h 1 (mem_of_mem_nhds hv) a ha
  refine IsTopologicalGroup.of_nhds_one' ?_ hinv
    (fun x ↦ by simpa using ((Homeomorph.mulLeft x).map_nhds_eq 1).symm)
    (fun x ↦ by simpa using ((Homeomorph.mulRight x).map_nhds_eq 1).symm)
  intro U hU
  obtain ⟨V, hv, h⟩ := small_division hU
  rw [mem_map]
  have hv' : (fun a : G ↦ a⁻¹) ⁻¹' V ∈ 𝓝 1 := hinv hv
  refine mem_of_superset (prod_mem_prod hv hv') ?_
  rintro ⟨a, b⟩ ⟨ha, hb⟩
  change a * b ∈ U
  simpa using h a ha b⁻¹ hb

end Ellis

/-- A nonempty compact Hausdorff homogeneous space with abelian homeomorphism group
admits a compatible topological group structure. -/
theorem compact_t2_homogeneous_abelian_admitsGroup {X : Type*} [TopologicalSpace X]
    [Nonempty X] [CompactSpace X] [T2Space X] [HomogeneousSpace X]
    [AbelianHomeomorphismGroup X] : AdmitsTopologicalGroupStructure X := by
  classical
  let x := Classical.arbitrary X
  have : UniquelyHomogeneousSpace X := homogeneous_abelian_uniquelyHomogeneous
  let e : (X ≃ₜ X) ≃ X := Equiv.ofBijective (fun h ↦ h x)
    ⟨fun h k hk ↦ (UniquelyHomogeneousSpace.out x (k x)).unique hk rfl,
      HomogeneousSpace.out x⟩
  let : Group X := e.symm.group
  have he (a b : X) : a * b = e.symm a b := by
    change e.symm a (e (e.symm b)) = e.symm a b
    rw [e.apply_symm_apply]
  have hc (a b : X) : a * b = b * a := by
    change ((e.symm b).trans (e.symm a)) x = ((e.symm a).trans (e.symm b)) x
    rw [AbelianHomeomorphismGroup.out]
  have : SeparatelyContinuousMul X := by
    constructor
    · intro a
      simpa only [he] using (show Continuous (fun b ↦ e.symm a b) from (e.symm a).continuous)
    · intro b
      simp_rw [fun a ↦ hc a b, he]
      exact (e.symm b).continuous
  exact ⟨inferInstance, isTopologicalGroup_of_compact_separatelyContinuousMul⟩

end TopologyByExample.HomeoGroups

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CompactAbelianFinite
section _Consolidated_002

/-!
# Finiteness of compact homogeneous spaces with abelian homeomorphism group

In a compatible group structure, sharp transitivity forces inversion to be the
identity. Characters then take only the values 1 and −1, so a nontrivial character
disconnects the space. Sharp transitivity now gives discreteness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open OpenProblems.Solutions.CompactAbelian

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]

private theorem disconnected_of_exponent_two [CommGroup X] [IsTopologicalGroup X]
    [Nontrivial X] (h : ∀ x : X, x⁻¹ = x) : ¬PreconnectedSpace X := by
  obtain ⟨x, hx⟩ := exists_ne (1 : X)
  obtain ⟨χ, hχ⟩ := charsSeparate_of_compact X x hx
  let f (z : X) := (χ z : ℂ)
  have hf : Continuous f := continuous_subtypeVal.comp χ.continuous
  have hf1 : f 1 = 1 := by simp [f]
  have hx1 : f x ≠ 1 := fun e ↦ hχ (Circle.coe_eq_one.mp e)
  have dichotomy (z : X) : f z = 1 ∨ f z = -1 := by
    apply sq_eq_one_iff.mp
    have hz : z ^ 2 = 1 := by simpa only [sq, h z] using inv_mul_cancel z
    exact congrArg (fun w : Circle ↦ (w : ℂ))
      ((map_pow χ z 2).symm.trans ((congrArg χ hz).trans (map_one χ)))
  have hc : IsClopen {z | f z = 1} := by
    refine ⟨isClosed_eq hf continuous_const, ?_⟩
    have he : {z | f z = 1} = {z | f z ≠ -1} := by
      ext z
      exact ⟨fun hz ↦ by change f z = 1 at hz; change f z ≠ -1; rw [hz]; norm_num,
        fun hz ↦ (dichotomy z).resolve_right hz⟩
    rw [he]
    exact isOpen_ne_fun hf continuous_const
  intro hconn
  rcases preconnectedSpace_iff_clopen.mp hconn _ hc with hempty | huniv
  · exact Set.ne_empty_iff_nonempty.mpr ⟨1, hf1⟩ hempty
  · exact hx1 (show x ∈ {z | f z = 1} from huniv.symm ▸ Set.mem_univ x)

/-- A compact Hausdorff uniquely homogeneous space admitting a compatible group
structure is discrete. -/
theorem compact_t2_uniquelyHomogeneous_admitsGroup_discrete [UniquelyHomogeneousSpace X]
    [AdmitsTopologicalGroupStructure X] : DiscreteTopology X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  have hi : Homeomorph.inv X = Homeomorph.refl X :=
    (UniquelyHomogeneousSpace.out 1 1).unique inv_one rfl
  have h (x : X) : x⁻¹ = x := DFunLike.congr_fun hi x
  rcases subsingleton_or_nontrivial X with _ | _
  · infer_instance
  have hc (x y : X) : x * y = y * x := by rw [← h (x * y), mul_inv_rev, h, h]
  let : CommGroup X := { g with mul_comm := hc }
  exact uniquelyHomogeneous_disconnected_discrete (disconnected_of_exponent_two h)

/-- A compact Hausdorff homogeneous space whose homeomorphism group is abelian
is finite. -/
theorem compact_t2_homogeneous_abelian_finite [HomogeneousSpace X]
    [AbelianHomeomorphismGroup X] : Finite X := by
  rcases isEmpty_or_nonempty X with _ | _
  · infer_instance
  have : UniquelyHomogeneousSpace X := homogeneous_abelian_uniquelyHomogeneous
  have : AdmitsTopologicalGroupStructure X := compact_t2_homogeneous_abelian_admitsGroup
  have : DiscreteTopology X := compact_t2_uniquelyHomogeneous_admitsGroup_discrete
  exact discrete_uniquelyHomogeneous_finite

end TopologyByExample.HomeoGroups

end
end _Consolidated_002
