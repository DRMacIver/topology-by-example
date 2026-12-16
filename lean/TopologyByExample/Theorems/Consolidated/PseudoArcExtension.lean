/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

import Mathlib.Data.Finset.Max
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.MetricSpace.Defs
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import all TopologyByExample.Theorems.PolishSpacesPseudoArc

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.PseudoArcExtension`

Consolidated from 8 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: PseudoArcExtension/Ambient.lean
section _Consolidated_001

/-!
# Paths near a connected set and compactness in an ambient product

An open set containing a preconnected set contains paths between its points when
the ambient space is locally path connected. Compactness also allows coordinate
constraints in open neighborhoods to pass to a closed set simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

open Set

/-- Two points of a preconnected set in an open neighborhood can be joined by an ambient path
inside that neighborhood. -/
theorem nearby_path {Y : Type*} [TopologicalSpace Y] [LocallyPathConnectedSpace Y]
    {K V : Set Y} (hk : IsPreconnected K) (hv : IsOpen V) (hkv : K ⊆ V)
    {a b : Y} (ha : a ∈ K) (hb : b ∈ K) :
    ∃ γ : C(unitInterval, Y), γ 0 = a ∧ γ 1 = b ∧ ∀ t, γ t ∈ V := by
  let : LocallyPathConnectedSpace V := hv.locallyPathConnectedSpace
  have hcomp := hk.subset_connectedComponentIn ha hkv hb
  rw [connectedComponentIn_eq_image (hkv ha)] at hcomp
  obtain ⟨b', hb', hbb'⟩ := hcomp
  have hsub : b' = (⟨b, hkv hb⟩ : V) := Subtype.ext hbb'
  have hp : (⟨b, hkv hb⟩ : V) ∈ pathComponent (⟨a, hkv ha⟩ : V) := by
    rw [pathComponent_eq_connectedComponent]
    exact hsub ▸ hb'
  obtain ⟨γ, hγ⟩ := (joinedIn_iff_joined (hkv ha) (hkv hb)).mpr (mem_pathComponent_iff.mp hp)
  exact ⟨γ.toContinuousMap, γ.source, γ.target, hγ⟩

/-- A closed set of sequences that meets the sequences in each open neighborhood of a closed
set contains a sequence with every term in that closed set. -/
theorem product_adherence {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    {K : Set Y} (hk : IsClosed K) {Z : Set (ℕ → Y)} (hz : IsClosed Z)
    (hne : ∀ V : Set Y, IsOpen V → K ⊆ V → ∃ y ∈ Z, ∀ i, y i ∈ V) :
    ∃ y ∈ Z, ∀ i, y i ∈ K := by
  let I := {V : Set Y // IsOpen V ∧ K ⊆ V}
  let U : I := ⟨univ, isOpen_univ, subset_univ _⟩
  let : Nonempty I := ⟨U⟩
  let F (V : I) : Set (ℕ → Y) := Z ∩ ⋂ i : ℕ, (fun y ↦ y i) ⁻¹' closure (V : Set Y)
  have hClosed (V : I) : IsClosed (F V) :=
    hz.inter (isClosed_iInter fun i ↦ isClosed_closure.preimage (continuous_apply i))
  have hNonempty (V : I) : (F V).Nonempty := by
    obtain ⟨y, hy, hyV⟩ := hne V V.property.1 V.property.2
    exact ⟨y, hy, mem_iInter.mpr fun i ↦ subset_closure (hyV i)⟩
  have hDirected : Directed (· ⊇ ·) F := by
    intro V W
    refine ⟨⟨(V : Set Y) ∩ (W : Set Y), V.property.1.inter W.property.1,
      fun _ hx ↦ ⟨V.property.2 hx, W.property.2 hx⟩⟩, ?_, ?_⟩
    · intro y hy
      exact ⟨hy.1, mem_iInter.mpr fun i ↦ closure_mono inter_subset_left (mem_iInter.mp hy.2 i)⟩
    · intro y hy
      exact ⟨hy.1, mem_iInter.mpr fun i ↦ closure_mono inter_subset_right (mem_iInter.mp hy.2 i)⟩
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    F hDirected hNonempty (fun V ↦ (hClosed V).isCompact) hClosed
  refine ⟨y, (mem_iInter.mp hy U).1, fun i ↦ ?_⟩
  by_contra hi
  have hsub : K ⊆ ({y i} : Set Y)ᶜ := fun _ hx hxi ↦ hi (mem_singleton_iff.mp hxi ▸ hx)
  obtain ⟨V, hv, hKV, hcV⟩ := normal_exists_closure_subset hk isClosed_singleton.isOpen_compl hsub
  have hyV : y i ∈ closure V := mem_iInter.mp (mem_iInter.mp hy ⟨V, hv, hKV⟩).2 i
  exact hcV hyV (mem_singleton _)

end TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

end
end _Consolidated_001

-- Source: PseudoArcExtension/Approximation.lean
section _Consolidated_002

/-!
# Fixed points from coordinatewise approximations

In the compact product, the closed sets of approximate fixed points have
nonempty intersection as the error bound tends to zero.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

open Set

/-- A continuous self-map of a compact product has a fixed point if the displacement in every
coordinate can be made simultaneously arbitrarily small. -/
theorem fixed_of_approx {X : Type*} [MetricSpace X] [CompactSpace X]
    {f : (ℕ → X) → (ℕ → X)} (hf : Continuous f)
    (ha : ∀ ε : ℝ, 0 < ε → ∃ x, ∀ i, dist (x i) (f x i) < ε) :
    ∃ x, f x = x := by
  have : Nonempty (Ioi (0 : ℝ)) := ⟨⟨1, zero_lt_one⟩⟩
  let A (ε : Ioi (0 : ℝ)) : Set (ℕ → X) :=
    ⋂ i : ℕ, {x | dist (x i) (f x i) ≤ ε.val}
  have hclosed (ε : Ioi (0 : ℝ)) : IsClosed (A ε) := by
    refine isClosed_iInter fun i => isClosed_le ?_ continuous_const
    exact (continuous_apply i).dist ((continuous_apply i).comp hf)
  have hnonempty (ε : Ioi (0 : ℝ)) : (A ε).Nonempty := by
    obtain ⟨x, hx⟩ := ha ε.val ε.property
    exact ⟨x, mem_iInter.mpr fun i => (hx i).le⟩
  have hdir : Directed (· ⊇ ·) A := by
    intro ε δ
    let r : Ioi (0 : ℝ) := ⟨min ε.val δ.val, lt_min ε.property δ.property⟩
    have hmono {a b : Ioi (0 : ℝ)} (h : a.val ≤ b.val) : A a ⊆ A b :=
      fun _ hx => mem_iInter.mpr fun i => (mem_iInter.mp hx i : _ ≤ a.val).trans h
    exact ⟨r, hmono (min_le_left _ _), hmono (min_le_right _ _)⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    A hdir hnonempty (fun ε => (hclosed ε).isCompact) hclosed
  refine ⟨x, funext fun i => (eq_of_forall_dist_le fun ε hε => ?_).symm⟩
  exact mem_iInter.mp (mem_iInter.mp hx ⟨ε, hε⟩) i

end TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

end
end _Consolidated_002

-- Source: PseudoArcExtension/Boundary.lean
section _Consolidated_003

/-!
# Boundaries of neighbourhoods of nested continua

If an open set meets a subcontinuum, that subcontinuum has arbitrarily small
neighbourhoods whose frontiers lie in the open set. Also, any two points in a
proper subcontinuum lie in a smallest subcontinuum.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

open Set Topology

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- A subcontinuum meeting an open set has a neighbourhood, inside any prescribed neighbourhood,
whose frontier lies in that open set. -/
theorem relative_boundary (hNest : HasNestedSubcontinua X) {K O V : Set X}
    (hk : IsCompact K) (hc : IsPreconnected K) (ho : IsOpen O) (hko : K ⊆ O)
    (hv : IsOpen V) (hi : (K ∩ V).Nonempty) :
    ∃ W : Set X, IsOpen W ∧ K ⊆ W ∧ closure W ⊆ O ∧ frontier W ⊆ V := by
  classical
  let F : Set X := Vᶜ
  let M : Set F := Subtype.val ⁻¹' K
  let N : Set F := Subtype.val ⁻¹' O
  have : CompactSpace F := isCompact_iff_compactSpace.mp hv.isClosed_compl.isCompact
  have hM : IsCompact M := (hk.isClosed.preimage continuous_subtypeVal).isCompact
  have hN : IsOpen N := ho.preimage continuous_subtypeVal
  have hcomponent (x : F) (hx : x ∈ M) : connectedComponent x ⊆ N := by
    let C := connectedComponentIn F x.val
    have hC : IsCompact C :=
      (isClosed_connectedComponentIn_of_isClosed hv.isClosed_compl x.val).isCompact
    have hCK : C ⊆ K := by
      rcases hNest C K hC isPreconnected_connectedComponentIn hk hc
          ⟨x.val, mem_connectedComponentIn x.property, hx⟩ with h | h
      · exact h
      · obtain ⟨y, hyK, hyV⟩ := hi
        exact (connectedComponentIn_subset F x.val (h hyK) hyV).elim
    intro y hy
    apply hko
    apply hCK
    change y.val ∈ connectedComponentIn F x.val
    rw [connectedComponentIn_eq_image x.property]
    exact mem_image_of_mem _ hy
  have hclopen : ∀ x ∈ M, ∃ A : Set F, IsClopen A ∧ x ∈ A ∧ A ⊆ N := by
    intro x hx
    let I := {A : Set F // IsClopen A ∧ x ∈ A}
    have hdisjoint : Disjoint Nᶜ (⋂ A : I, A.val) := by
      rw [← connectedComponent_eq_iInter_isClopen]
      exact disjoint_left.mpr fun _ hy hcomp ↦ hy (hcomponent x hx hcomp)
    obtain ⟨s, hs⟩ := hN.isClosed_compl.isCompact.elim_finite_subfamily_closed
      (fun A : I ↦ A.val) (fun A ↦ A.property.1.isClosed) hdisjoint
    exact ⟨⋂ A ∈ s, A.val, isClopen_biInter_finset fun A _ ↦ A.property.1,
      mem_iInter₂.mpr fun A _ ↦ A.property.2,
      fun y hy ↦ of_not_not fun hyN ↦ hs.notMem_of_mem_left hyN hy⟩
  let I := {A : Set F // IsClopen A ∧ A ⊆ N}
  obtain ⟨s, hs⟩ := hM.elim_finite_subcover (fun A : I ↦ A.val)
    (fun A ↦ A.property.1.isOpen) (by
      intro x hx
      obtain ⟨A, hA, hxA, hAN⟩ := hclopen x hx
      exact mem_iUnion.mpr ⟨⟨A, hA, hAN⟩, hxA⟩)
  let A : Set F := ⋃ i ∈ s, i.val
  have hA : IsClopen A := isClopen_biUnion_finset fun i _ ↦ i.property.1
  have hAN : A ⊆ N := iUnion₂_subset fun i _ ↦ i.property.2
  let S : Set X := Subtype.val '' A
  let T : Set X := Subtype.val '' Aᶜ
  have hS : IsClosed S := (hA.isClosed.isCompact.image continuous_subtypeVal).isClosed
  have hT : IsClosed T := (hA.compl.isClosed.isCompact.image continuous_subtypeVal).isClosed
  have hSO : S ⊆ O := by
    rintro _ ⟨x, hx, rfl⟩
    exact hAN hx
  have hST : Disjoint S T :=
    disjoint_image_of_injective Subtype.val_injective disjoint_compl_right
  have hKT : Disjoint K T := by
    rw [Set.disjoint_left]
    rintro _ hx ⟨y, hy, rfl⟩
    exact hy (hs hx)
  have hsep : Disjoint (K ∪ S) (Oᶜ ∪ T) :=
    disjoint_union_left.mpr
      ⟨disjoint_union_right.mpr ⟨disjoint_compl_right_iff_subset.mpr hko, hKT⟩,
        disjoint_union_right.mpr ⟨disjoint_compl_right_iff_subset.mpr hSO, hST⟩⟩
  obtain ⟨W, Z, hW, hZ, hWin, hZin, hWZ⟩ :=
    normal_separation (hk.isClosed.union hS) (ho.isClosed_compl.union hT) hsep
  have hcl : Disjoint (closure W) (Oᶜ ∪ T) := (hWZ.closure_left hZ).mono_right hZin
  refine ⟨W, hW, subset_union_left.trans hWin, ?_, ?_⟩
  · intro x hx
    by_contra hxo
    exact Set.disjoint_left.mp hcl hx (Or.inl hxo)
  · rw [hW.frontier_eq]
    intro x hx
    by_contra hxV
    let y : F := ⟨x, hxV⟩
    by_cases hy : y ∈ A
    · exact hx.2 (hWin (Or.inr ⟨y, hy, rfl⟩))
    · exact Set.disjoint_left.mp hcl hx.1 (Or.inr ⟨y, hy, rfl⟩)

/-- Points of the same composant lie in a smallest proper subcontinuum. Inside that
subcontinuum the second point lies outside the composant of the first. -/
theorem minimal_pair (hNest : HasNestedSubcontinua X) {p q : X} (h : q ∈ composant p) :
    ∃ K : Set X, IsCompact K ∧ IsPreconnected K ∧ K ≠ Set.univ ∧
      ∃ hp : p ∈ K, ∃ hq : q ∈ K, (⟨q, hq⟩ : K) ∉ composant (⟨p, hp⟩ : K) := by
  classical
  let I := {C : Set X // IsCompact C ∧ IsPreconnected C ∧ p ∈ C ∧ q ∈ C}
  obtain ⟨C₀, hC₀c, hC₀p, hC₀proper, hp₀, hq₀⟩ := h
  let i₀ : I := ⟨C₀, hC₀c, hC₀p, hp₀, hq₀⟩
  have : Nonempty I := ⟨i₀⟩
  let K : Set X := ⋂ i : I, i.val
  have hKclosed : IsClosed K := isClosed_iInter fun i ↦ i.property.1.isClosed
  have hp : p ∈ K := mem_iInter.mpr fun i ↦ i.property.2.2.1
  have hq : q ∈ K := mem_iInter.mpr fun i ↦ i.property.2.2.2
  have hdir : Directed (· ⊇ ·) (fun i : I ↦ i.val) := by
    intro i j
    rcases hNest i.val j.val i.property.1 i.property.2.1 j.property.1 j.property.2.1
        ⟨p, i.property.2.2.1, j.property.2.2.1⟩ with hij | hji
    · exact ⟨i, Subset.rfl, hij⟩
    · exact ⟨j, hji, Subset.rfl⟩
  have hKpc : IsPreconnected K := by
    rw [isPreconnected_iff_subset_of_fully_disjoint_closed hKclosed]
    intro A B hA hB hcov hAB
    by_contra! hn
    obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := normal_separation hA hB hAB
    have hKV : K ⊆ U ∪ V := hcov.trans (union_subset_union hAU hBV)
    obtain ⟨i, hi⟩ := exists_subset_nhds_of_compactSpace hdir
      (fun i ↦ i.property.1.isClosed)
      (mem_nhdsSet_iff_forall.mpr fun x hx ↦ (hU.union hV).mem_nhds (hKV hx))
    obtain ⟨x, hxK, hxA⟩ := not_subset.mp hn.1
    obtain ⟨y, hyK, hyB⟩ := not_subset.mp hn.2
    obtain ⟨z, _, hzU, hzV⟩ := i.property.2.1 U V hU hV hi
      ⟨y, iInter_subset _ i hyK, hAU ((hcov hyK).resolve_right hyB)⟩
      ⟨x, iInter_subset _ i hxK, hBV ((hcov hxK).resolve_left hxA)⟩
    exact Set.disjoint_left.mp hUV hzU hzV
  refine ⟨K, hKclosed.isCompact, hKpc, ?_, hp, hq, ?_⟩
  · intro he
    exact hC₀proper (eq_univ_of_univ_subset (he ▸ (iInter_subset _ i₀ : K ⊆ i₀.val)))
  · rintro ⟨D, hDc, hDp, hDproper, hpD, hqD⟩
    let f : K → X := Subtype.val
    let i : I := ⟨f '' D, hDc.image continuous_subtypeVal, hDp.image f
      continuous_subtypeVal.continuousOn, mem_image_of_mem f hpD, mem_image_of_mem f hqD⟩
    apply hDproper
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨y, hy, heq⟩ := iInter_subset (fun i : I ↦ i.val) i x.property
    exact (Subtype.val_injective heq : y = x) ▸ hy

end TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

end
end _Consolidated_003

-- Source: PseudoArcExtension/Cube.lean
section _Consolidated_004

/-!
# A coincidence theorem for the Hilbert cube

Adding the difference between two maps to the identity and projecting each
coordinate to the unit interval produces a continuous self-map. If one map
preserves each coordinate face, a fixed point of this self-map gives a
coincidence of the two maps.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

/-- A continuous Hilbert cube map preserving each coordinate face has a coincidence point with
every continuous Hilbert cube self-map. -/
theorem cube_coincidence (u v : (ℕ → unitInterval) → (ℕ → unitInterval))
    (hu : Continuous u) (hv : Continuous v)
    (hzero : ∀ x i, x i = 0 → u x i = 0) (hone : ∀ x i, x i = 1 → u x i = 1) :
    ∃ x, u x = v x := by
  let F (t : ℕ → unitInterval) (i : ℕ) : unitInterval :=
    Set.projIcc 0 1 zero_le_one ((t i : ℝ) + (v t i : ℝ) - (u t i : ℝ))
  have hF : Continuous F := continuous_pi fun i ↦ by
    have hcoord : Continuous (fun t : ℕ → unitInterval ↦ (t i : ℝ)) :=
      continuous_subtypeVal.comp (continuous_apply i)
    exact continuous_projIcc.comp ((hcoord.add (hcoord.comp hv)).sub (hcoord.comp hu))
  obtain ⟨x, hx⟩ := PolishSpaces.fixedPointProperty_hilbertCube.out F hF
  refine ⟨x, funext fun i ↦ ?_⟩
  let r := (x i : ℝ) + (v x i : ℝ) - (u x i : ℝ)
  have hi : Set.projIcc 0 1 zero_le_one r = x i := congrFun hx i
  by_cases h0 : r ≤ 0
  · have hx0 : x i = 0 := hi.symm.trans (projIcc_eq_zero.mpr h0)
    have hu0 := hzero x i hx0
    have hv0 : (v x i : ℝ) ≤ 0 := by simpa [r, hx0, hu0] using h0
    exact hu0.trans (Subtype.ext (le_antisymm hv0 (v x i).property.1) : v x i = 0).symm
  by_cases h1 : 1 ≤ r
  · have hx1 : x i = 1 := hi.symm.trans (projIcc_eq_one.mpr h1)
    have hu1 := hone x i hx1
    have hv1 : 1 ≤ (v x i : ℝ) := by
      change 1 ≤ (x i : ℝ) + (v x i : ℝ) - (u x i : ℝ) at h1
      rw [hx1, hu1] at h1
      change 1 ≤ 1 + (v x i : ℝ) - 1 at h1
      linarith
    exact hu1.trans (Subtype.ext (le_antisymm (v x i).property.2 hv1) : v x i = 1).symm
  have hr : r ∈ Set.Icc (0 : ℝ) 1 := ⟨le_of_lt (lt_of_not_ge h0), le_of_lt (lt_of_not_ge h1)⟩
  rw [Set.projIcc_of_mem zero_le_one hr] at hi
  have heq : r = (x i : ℝ) := congrArg Subtype.val hi
  apply Subtype.ext
  dsimp [r] at heq
  linarith

end TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

end
end _Consolidated_004

-- Source: PseudoArcExtension/Subchain.lean
section _Consolidated_005

/-!
# Restricting an open chain to a connected subset

The links meeting a connected subset form a consecutive block. Cutting the
chain between consecutive indices in this block shows that the corresponding
overlap meets the subset. Restricting the block therefore preserves the chain,
and preserves both its mesh bound and its closure separation.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

open TopologyByExample.PseudoArcChains Set

/-- Trimming an open chain cover to a connected subset preserves the strict mesh bound and the
disjointness of closures of nonadjacent links. -/
theorem subchain {X : Type*} [MetricSpace X] {K : Set X} (hk : IsConnected K) {ε : ℝ}
    (C : OpenChain X) (hcov : (univ : Set X) ⊆ C.support)
    (ht : ∀ i j, (closure (C.link i) ∩ closure (C.link j)).Nonempty →
      i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1) (hm : C.HasMesh ε) :
    ∃ D : OpenChain K, (univ : Set K) ⊆ D.support ∧
      (∀ i j, (closure (D.link i) ∩ closure (D.link j)).Nonempty →
        i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1) ∧ D.HasMesh ε := by
  classical
  have hcover (x : X) : ∃ i, x ∈ C.link i := mem_iUnion.mp (hcov (mem_univ x))
  let I := Finset.univ.filter fun i : Fin C.length => (K ∩ C.link i).Nonempty
  have hmeet (i : Fin C.length) : i ∈ I ↔ (K ∩ C.link i).Nonempty := by simp [I]
  have hI : I.Nonempty := by
    obtain ⟨x, hx⟩ := hk.1
    obtain ⟨i, hi⟩ := hcover x
    exact ⟨i, (hmeet i).mpr ⟨x, hx, hi⟩⟩
  let a := I.min' hI
  let b := I.max' hI
  have ha : a ∈ I := I.min'_mem hI
  have hb : b ∈ I := I.max'_mem hI
  have hab : a.val ≤ b.val := I.min'_le b hb
  have hbridge (i j : Fin C.length) (hai : a.val ≤ i.val) (hjb : j.val ≤ b.val)
      (hij : j.val = i.val + 1) : (K ∩ (C.link i ∩ C.link j)).Nonempty := by
    let U := ⋃ (s : Fin C.length), ⋃ (_ : s.val ≤ i.val), C.link s
    let V := ⋃ (s : Fin C.length), ⋃ (_ : i.val < s.val), C.link s
    have hU : IsOpen U := isOpen_iUnion fun s => isOpen_iUnion fun _ => C.isOpen_link s
    have hV : IsOpen V := isOpen_iUnion fun s => isOpen_iUnion fun _ => C.isOpen_link s
    have hUV : K ⊆ U ∪ V := by
      intro x _
      obtain ⟨s, hs⟩ := hcover x
      exact (le_or_gt s.val i.val).imp
        (fun h => mem_iUnion₂.mpr ⟨s, h, hs⟩) (fun h => mem_iUnion₂.mpr ⟨s, h, hs⟩)
    have hKU : (K ∩ U).Nonempty := by
      obtain ⟨x, hx, hxa⟩ := (hmeet a).mp ha
      exact ⟨x, hx, mem_iUnion₂.mpr ⟨a, hai, hxa⟩⟩
    have hKV : (K ∩ V).Nonempty := by
      obtain ⟨x, hx, hxb⟩ := (hmeet b).mp hb
      exact ⟨x, hx, mem_iUnion₂.mpr ⟨b, by omega, hxb⟩⟩
    obtain ⟨x, hxK, hxU, hxV⟩ := hk.2 U V hU hV hUV hKU hKV
    obtain ⟨s, hsi, hxs⟩ := mem_iUnion₂.mp hxU
    obtain ⟨t, hit, hxt⟩ := mem_iUnion₂.mp hxV
    obtain ⟨_, hts⟩ := (C.inter_nonempty s t).mp ⟨x, hxs, hxt⟩
    have hsi' : s = i := Fin.ext (by omega)
    have htj : t = j := Fin.ext (by omega)
    exact ⟨x, hxK, hsi' ▸ hxs, htj ▸ hxt⟩
  let n := b.val + 1 - a.val
  have hn : 0 < n := by dsimp [n]; omega
  have hindex (i : Fin n) : a.val + i.val ≤ b.val := by
    have hi := i.isLt
    dsimp [n] at hi
    omega
  let index (i : Fin n) : Fin C.length := ⟨a.val + i.val, (hindex i).trans_lt b.isLt⟩
  let link (i : Fin n) : Set K := Subtype.val ⁻¹' C.link (index i)
  have hadj (i j : Fin n) (hij : j.val = i.val + 1) : (link i ∩ link j).Nonempty := by
    obtain ⟨x, hxK, hxi, hxj⟩ := hbridge (index i) (index j) (by dsimp [index]; omega)
      (hindex j) (by dsimp [index]; omega)
    exact ⟨⟨x, hxK⟩, hxi, hxj⟩
  have hlink_nonempty (i : Fin n) : (link i).Nonempty := by
    by_cases hi : i.val = 0
    · obtain ⟨x, hxK, hx⟩ := (hmeet a).mp ha
      have hia : index i = a := Fin.ext (by simp [index, hi])
      exact ⟨⟨x, hxK⟩, show x ∈ C.link (index i) by rwa [hia]⟩
    · let j : Fin n := ⟨i.val - 1, by have := i.isLt; omega⟩
      exact (hadj j i (by dsimp [j]; omega)).mono inter_subset_right
  have hclosure (i j : Fin n) (h : (closure (link i) ∩ closure (link j)).Nonempty) :
      i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1 := by
    obtain ⟨x, hxi, hxj⟩ := h
    obtain ⟨hij, hji⟩ := ht (index i) (index j) ⟨x.val,
      continuous_subtypeVal.closure_preimage_subset _ hxi,
      continuous_subtypeVal.closure_preimage_subset _ hxj⟩
    dsimp [index] at hij hji
    exact ⟨by omega, by omega⟩
  let D : OpenChain K :=
    { length := n
      length_pos := hn
      link := link
      isOpen_link := fun i => (C.isOpen_link (index i)).preimage continuous_subtypeVal
      inter_nonempty := by
        intro i j
        refine ⟨fun h => hclosure i j (h.mono
          (inter_subset_inter subset_closure subset_closure)), ?_⟩
        rintro ⟨hij, hji⟩
        rcases lt_trichotomy i.val j.val with h | h | h
        · exact hadj i j (by omega)
        · obtain rfl := Fin.ext h
          simpa only [inter_self] using hlink_nonempty i
        · simpa only [inter_comm] using hadj j i (by omega) }
  refine ⟨D, ?_, hclosure, fun i x hx y hy => hm (index i) x.val hx y.val hy⟩
  intro x _
  obtain ⟨i, hi⟩ := hcover x.val
  have hiI := (hmeet i).mpr ⟨x.val, x.property, hi⟩
  have hmin : a.val ≤ i.val := I.min'_le i hiI
  have hmax : i.val ≤ b.val := I.le_max' i hiI
  let j : Fin n := ⟨i.val - a.val, by dsimp [n]; omega⟩
  have hj : index j = i := Fin.ext (by dsimp [index, j]; omega)
  exact mem_iUnion.mpr ⟨j, show x.val ∈ C.link (index j) by rwa [hj]⟩

end TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

end
end _Consolidated_005

-- Source: PseudoArcExtension/Trace.lean
section _Consolidated_006

/-!
# Extending finite chains of open sets from a compact subspace

Each link can be extended to an ambient open set with the prescribed trace, while
the closures of nonconsecutive links remain disjoint. A connected space covered by
a chain with prescribed first and last links meets every link and every
intersection of consecutive links.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

open Set

/-- Extend open links from a compact subspace with subordinate closures and no new intersections
between closures of nonconsecutive links. -/
theorem extend_trace {X : Type*} [MetricSpace X] {K : Set X}
    (hk : IsCompact K) {n : ℕ} (S : Fin n → Set K) (D : Fin n → Set X)
    (hop : ∀ i, IsOpen (S i)) (hd : ∀ i, IsOpen (D i))
    (hsub : ∀ i, ∀ x ∈ closure (S i), (x : X) ∈ D i)
    (ht : ∀ i j, (closure (S i) ∩ closure (S j)).Nonempty →
      i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1) :
    ∃ U : Fin n → Set X, (∀ i, IsOpen (U i)) ∧
      (∀ i, ∀ x : K, (x : X) ∈ U i ↔ x ∈ S i) ∧ (∀ i, closure (U i) ⊆ D i) ∧
      ∀ i j, (closure (U i) ∩ closure (U j)).Nonempty →
        i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1 := by
  classical
  let : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let C (i : Fin n) : Set X := Subtype.val '' closure (S i)
  have hC (i : Fin n) : IsClosed (C i) :=
    (isClosed_closure.isCompact.image continuous_subtypeVal).isClosed
  have hCD (i : Fin n) : C i ⊆ D i := by
    rintro _ ⟨x, hx, rfl⟩
    exact hsub i x hx
  choose V hV hCV hVD using fun i ↦ normal_exists_closure_subset (hC i) (hd i) (hCD i)
  choose O hO htrace using fun i ↦ isOpen_induced_iff.mp (hop i)
  have hseparate (i j : Fin n) :
      ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ C i ⊆ A ∧ C j ⊆ B ∧
        (¬ (i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1) → Disjoint (closure A) (closure B)) := by
    by_cases hij : i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1
    · exact ⟨univ, univ, isOpen_univ, isOpen_univ, subset_univ _, subset_univ _,
        fun h ↦ (h hij).elim⟩
    have hDC : Disjoint (C i) (C j) := by
      rw [Set.disjoint_left]
      rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, heq⟩
      have hxy : x = y := Subtype.ext heq.symm
      exact hij (ht i j ⟨x, hx, hxy ▸ hy⟩)
    have hCi : C i ⊆ (C j)ᶜ := fun _ hx hy ↦ Set.disjoint_left.mp hDC hx hy
    obtain ⟨A, ha, hAi, haC⟩ := normal_exists_closure_subset (hC i) (hC j).isOpen_compl hCi
    have hCj : C j ⊆ (closure A)ᶜ := fun _ hx hy ↦ haC hy hx
    obtain ⟨B, hb, hBj, hbC⟩ :=
      normal_exists_closure_subset (hC j) isClosed_closure.isOpen_compl hCj
    exact ⟨A, B, ha, hb, hAi, hBj, fun _ ↦
      Set.disjoint_left.mpr fun _ hx hy ↦ hbC hy hx⟩
  choose A B ha hb hAi hBj hAB using hseparate
  let U (i : Fin n) := (((O i ∩ V i) ∩ ⋂ j, A i j) ∩ ⋂ j, B j i)
  refine ⟨U, ?_, ?_, ?_, ?_⟩
  · intro i
    exact (((hO i).inter (hV i)).inter (isOpen_iInter_of_finite (ha i))).inter
      (isOpen_iInter_of_finite fun j ↦ hb j i)
  · intro i x
    have hOi : (x : X) ∈ O i ↔ x ∈ S i := by
      change x ∈ Subtype.val ⁻¹' O i ↔ _
      rw [htrace i]
    refine ⟨fun hx ↦ hOi.mp hx.1.1.1, fun hx ↦ ?_⟩
    have hxC : (x : X) ∈ C i := ⟨x, subset_closure hx, rfl⟩
    exact ⟨⟨⟨hOi.mpr hx, hCV i hxC⟩, mem_iInter.mpr fun j ↦ hAi i j hxC⟩,
      mem_iInter.mpr fun j ↦ hBj j i hxC⟩
  · intro i
    exact (closure_mono (show U i ⊆ V i from fun _ hx ↦ hx.1.1.2)).trans (hVD i)
  · rintro i j ⟨x, hxi, hxj⟩
    by_contra hn
    have hi : U i ⊆ A i j := fun _ hx ↦ mem_iInter.mp hx.1.2 j
    have hj : U j ⊆ B i j := fun _ hx ↦ mem_iInter.mp hx.2 i
    exact Set.disjoint_left.mp (hAB i j hn) (closure_mono hi hxi) (closure_mono hj hxj)

/-- A chain cover of a connected space whose endpoints belong only to the extreme links has
nonempty intersections exactly for equal or consecutive indices. -/
theorem consecutive_links {X : Type*} [TopologicalSpace X] [ConnectedSpace X] {n : ℕ}
    (U : Fin n → Set X) (hop : ∀ i, IsOpen (U i)) (hcov : ∀ x, ∃ i, x ∈ U i)
    (ht : ∀ i j, (closure (U i) ∩ closure (U j)).Nonempty →
      i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1)
    {p q : X} (hp : ∀ i, p ∈ U i → i.val = 0) (hq : ∀ i, q ∈ U i → i.val = n - 1) :
    ∀ i j, (U i ∩ U j).Nonempty ↔ i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1 := by
  have hbound {i j : Fin n} (h : (U i ∩ U j).Nonempty) :=
    ht i j (h.mono (Set.inter_subset_inter subset_closure subset_closure))
  obtain ⟨first, hpfirst⟩ := hcov p
  obtain ⟨last, hqlast⟩ := hcov q
  have hnext (i j : Fin n) (hij : j.val = i.val + 1) : (U i ∩ U j).Nonempty := by
    let A := ⋃ k : {k : Fin n // k.val ≤ i.val}, U k
    let B := ⋃ k : {k : Fin n // i.val < k.val}, U k
    have ha : IsOpen A := isOpen_iUnion fun k ↦ hop k
    have hb : IsOpen B := isOpen_iUnion fun k ↦ hop k
    have hab : A ∪ B = univ := by
      apply eq_univ_of_forall
      intro x
      obtain ⟨k, hx⟩ := hcov x
      by_cases hki : k.val ≤ i.val
      · exact Or.inl (mem_iUnion.mpr ⟨⟨k, hki⟩, hx⟩)
      · exact Or.inr (mem_iUnion.mpr ⟨⟨k, Nat.lt_of_not_ge hki⟩, hx⟩)
    have hfirst : first.val ≤ i.val := by rw [hp first hpfirst]; exact Nat.zero_le _
    have hlast : i.val < last.val := by
      have hj := j.isLt
      have hl := hq last hqlast
      omega
    obtain ⟨x, hxA, hxB⟩ := nonempty_inter ha hb hab
      ⟨p, mem_iUnion.mpr ⟨⟨first, hfirst⟩, hpfirst⟩⟩
      ⟨q, mem_iUnion.mpr ⟨⟨last, hlast⟩, hqlast⟩⟩
    obtain ⟨⟨k, hk⟩, hxk⟩ := mem_iUnion.mp hxA
    obtain ⟨⟨l, hl⟩, hxl⟩ := mem_iUnion.mp hxB
    have hkl := (hbound (i := k) (j := l) ⟨x, hxk, hxl⟩).2
    have hki : k = i := Fin.ext (by omega)
    have hlj : l = j := Fin.ext (by omega)
    exact ⟨x, hki ▸ hxk, hlj ▸ hxl⟩
  intro i j
  refine ⟨hbound, fun ⟨hij, hji⟩ ↦ ?_⟩
  rcases lt_trichotomy i.val j.val with h | h | h
  · exact hnext i j (by omega)
  · have heq : i = j := Fin.ext h
    subst j
    by_cases hi : i.val + 1 < n
    · obtain ⟨x, hx, _⟩ := hnext i ⟨i.val + 1, hi⟩ rfl
      exact ⟨x, hx, hx⟩
    · have hiN := i.isLt
      have hlast := hq last hqlast
      have hil : last = i := Fin.ext (by omega)
      exact ⟨q, hil ▸ hqlast, hil ▸ hqlast⟩
  · rw [inter_comm]
    exact hnext j i (by omega)

end TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

end
end _Consolidated_006

-- Source: PseudoArcExtension/Patch.lean
section _Consolidated_007

/-!
# Patching a finite chain along a subcontinuum

A prescribed trace can replace an ambient chain near a subcontinuum when the
two first links share a point there. A neighbourhood with frontier in the
intersection of the first links controls intersections between the two chains.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

open Set

/-- Patch open links prescribed on a subcontinuum into an ambient chain. The new links retain
their assigned ambient bounds, and any link containing the marked exterior point belonged to
the corresponding link of the original chain there. -/
theorem patch_trace {X : Type*} [MetricSpace X] [CompactSpace X]
    (hNest : HasNestedSubcontinua X) {K : Set X} (hk : IsCompact K) (hc : IsPreconnected K)
    {n : ℕ} (hpos : 0 < n) (S : Fin n → Set K) (D V : Fin n → Set X)
    (hop : ∀ i, IsOpen (S i)) (hd : ∀ i, IsOpen (D i))
    (hsub : ∀ i, ∀ x ∈ closure (S i), (x : X) ∈ D i)
    (ht : ∀ i j, (closure (S i) ∩ closure (S j)).Nonempty →
      i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1)
    (hs : ∀ x, ∃ i, x ∈ S i) (hvo : ∀ i, IsOpen (V i)) (hvs : ∀ i, closure (V i) ⊆ D i)
    (hvt : ∀ i j, (closure (V i) ∩ closure (V j)).Nonempty →
      i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1)
    (hv : ∀ x, ∃ i, x ∈ V i) (p : K) (q : X) (hq : q ∉ K)
    (hsp : p ∈ S ⟨0, hpos⟩) (hvp : (p : X) ∈ V ⟨0, hpos⟩) :
    ∃ U : Fin n → Set X, (∀ i, IsOpen (U i)) ∧
      (∀ i, ∀ x : K, (x : X) ∈ U i ↔ x ∈ S i) ∧
      (∀ i, closure (U i) ⊆ D i) ∧
      (∀ i j, (closure (U i) ∩ closure (U j)).Nonempty →
        i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1) ∧
      (∀ x, ∃ i, x ∈ U i) ∧ ∀ i, q ∈ U i → q ∈ V i := by
  obtain ⟨A, hao, hatrace, has, hat⟩ := extend_trace hk S D hop hd hsub ht
  let first : Fin n := ⟨0, hpos⟩
  let B := A first ∩ V first
  let O := (⋃ i, A i) \ {q}
  have hBo : IsOpen B := (hao first).inter (hvo first)
  have hOo : IsOpen O := (isOpen_iUnion hao).sdiff isClosed_singleton
  have hKO : K ⊆ O := by
    intro x hx
    obtain ⟨i, hix⟩ := hs ⟨x, hx⟩
    exact ⟨mem_iUnion.mpr ⟨i, (hatrace i ⟨x, hx⟩).mpr hix⟩,
      fun h ↦ hq (mem_singleton_iff.mp h ▸ hx)⟩
  obtain ⟨W, hWo, hKW, hWO, hWB⟩ := relative_boundary hNest hk hc hOo hKO hBo
    ⟨p.val, p.property, (hatrace first p).mpr hsp, hvp⟩
  have hinside : K ∪ (closure W \ B) ⊆ W := by
    refine union_subset hKW ?_
    intro x hx
    by_contra hxW
    exact hx.2 (hWB (hWo.frontier_eq.symm ▸ ⟨hx.1, hxW⟩))
  obtain ⟨Y, hYo, hYcovers, hYW⟩ := normal_exists_closure_subset
    (hk.isClosed.union (isClosed_closure.sdiff hBo)) hWo hinside
  have hKY : K ⊆ Y := subset_union_left.trans hYcovers
  have hWrest : closure W \ Y ⊆ B := by
    intro x hx
    by_contra hxB
    exact hx.2 (hYcovers (Or.inr ⟨hx.1, hxB⟩))
  let U (i : Fin n) := (A i ∩ W) ∪ (V i \ closure Y)
  have hUl (i : Fin n) : closure (A i ∩ W) ⊆ closure (A i) ∩ closure W :=
    subset_inter (closure_mono inter_subset_left) (closure_mono inter_subset_right)
  have hUr (i : Fin n) : closure (V i \ closure Y) ⊆ closure (V i) ∩ Yᶜ :=
    subset_inter (closure_mono sdiff_subset)
      (closure_minimal (fun _ hx hy ↦ hx.2 (subset_closure hy)) hYo.isClosed_compl)
  have hmixed (i j : Fin n) {x : X} (hxi : x ∈ closure (A i ∩ W))
      (hxj : x ∈ closure (V j \ closure Y)) : i.val ≤ 1 ∧ j.val ≤ 1 := by
    have hxB := hWrest ⟨(hUl i hxi).2, (hUr j hxj).2⟩
    exact ⟨(hat i first ⟨x, (hUl i hxi).1, subset_closure hxB.1⟩).1,
      (hvt j first ⟨x, (hUr j hxj).1, subset_closure hxB.2⟩).1⟩
  refine ⟨U, fun i ↦ ((hao i).inter hWo).union ((hvo i).sdiff isClosed_closure),
    ?_, ?_, ?_, ?_, ?_⟩
  · intro i x
    refine ⟨fun hx ↦ (hatrace i x).mp ?_,
      fun hx ↦ Or.inl ⟨(hatrace i x).mpr hx, hKW x.property⟩⟩
    exact hx.elim And.left fun h ↦ (h.2 (subset_closure (hKY x.property))).elim
  · intro i
    change closure ((A i ∩ W) ∪ (V i \ closure Y)) ⊆ D i
    rw [closure_union]
    exact union_subset (fun _ hx ↦ has i (hUl i hx).1) fun _ hx ↦ hvs i (hUr i hx).1
  · rintro i j ⟨x, hxi, hxj⟩
    change x ∈ closure ((A i ∩ W) ∪ (V i \ closure Y)) at hxi
    change x ∈ closure ((A j ∩ W) ∪ (V j \ closure Y)) at hxj
    rw [closure_union] at hxi hxj
    rcases hxi with hxi | hxi <;> rcases hxj with hxj | hxj
    · exact hat i j ⟨x, (hUl i hxi).1, (hUl j hxj).1⟩
    · obtain ⟨hi, hj⟩ := hmixed i j hxi hxj
      omega
    · obtain ⟨hj, hi⟩ := hmixed j i hxj hxi
      omega
    · exact hvt i j ⟨x, (hUr i hxi).1, (hUr j hxj).1⟩
  · intro x
    by_cases hx : x ∈ W
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hWO (subset_closure hx)).1
      exact ⟨i, Or.inl ⟨hi, hx⟩⟩
    · obtain ⟨i, hi⟩ := hv x
      exact ⟨i, Or.inr ⟨hi, fun h ↦ hx (hYW h)⟩⟩
  · intro i hqi
    exact hqi.elim (fun h ↦ ((hWO (subset_closure h.2)).2 (mem_singleton q)).elim) And.left

end TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

end
end _Consolidated_007

-- Source: PseudoArcExtension/Matching.lean
section _Consolidated_008


/-!
# Matching chains along two prescribed subcontinua

The first endpoint is a marked point of the distinguished subcontinuum.
The other lies outside the marked point's composant in the ambient space.
At each refinement we prescribe the trace of every link on the target
subcontinuum by transporting the source trace along the given homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

open Set Topology TopologicalSpace PolishSpaces PseudoArcChains

noncomputable section

variable {X : Type*} [MetricSpace X] [CompactSpace X] [ConnectedSpace X] [Nontrivial X]

/-- A compact subspace belongs only to the first link of an initial covering chain,
and the exterior point belongs only to the last link. -/
private theorem initial_chain {X : Type*} [MetricSpace X] [ConnectedSpace X]
    {K : Set X} (hk : IsCompact K) (hne : K.Nonempty) {q : X} (hq : q ∉ K) :
    ∃ C : TautCoverChain X, C.length = 2 ∧
      (∀ s : Fin C.length, ∀ p ∈ K, p ∈ C.link s ↔ s.val = 0) ∧
      (∀ s : Fin C.length, q ∈ C.link s → s.val = C.length - 1) := by
  let A : Set X := {q}ᶜ
  let B : Set X := Kᶜ
  have ha : IsOpen A := isClosed_singleton.isOpen_compl
  have hb : IsOpen B := hk.isClosed.isOpen_compl
  have hKA : K ⊆ A := fun p hp hpq ↦ hq (mem_singleton_iff.mp hpq ▸ hp)
  have hab : A ∪ B = univ := by
    apply eq_univ_of_forall
    intro p
    by_cases hp : p ∈ K
    · exact Or.inl (hKA hp)
    · exact Or.inr hp
  obtain ⟨x, hxA, hxB⟩ := nonempty_inter ha hb hab (hne.mono hKA) ⟨q, hq⟩
  let link (s : Fin 2) : Set X := if s.val = 0 then A else B
  have hx (s : Fin 2) : x ∈ link s := by
    unfold link
    split <;> assumption
  have hadj (s t : Fin 2) : s.val ≤ t.val + 1 ∧ t.val ≤ s.val + 1 := by
    have hs := s.isLt
    have ht := t.isLt
    omega
  let C : TautCoverChain X :=
    { length := 2
      length_pos := by decide
      link := link
      isOpen_link := fun s ↦ by unfold link; split <;> assumption
      inter_nonempty := fun s t ↦ ⟨fun _ ↦ hadj s t, fun _ ↦ ⟨x, hx s, hx t⟩⟩
      cover := by
        intro p _
        change p ∈ ⋃ s, link s
        by_cases hp : p ∈ K
        · exact mem_iUnion.mpr ⟨0, by simpa [link] using hKA hp⟩
        · exact mem_iUnion.mpr ⟨1, by simpa [link, B] using hp⟩
      taut := fun s t _ ↦ hadj s t }
  refine ⟨C, rfl, ?_, ?_⟩
  · intro s p hp
    change p ∈ link s ↔ _
    by_cases hs : s.val = 0
    · simpa only [link, ite_eq_left hs, hs, iff_true] using hKA hp
    · simpa only [link, ite_eq_right hs, B, mem_compl_iff, hs, iff_false] using not_not_intro hp
  · intro s hs
    change q ∈ link s at hs
    have hs0 : s.val ≠ 0 := by
      intro h
      have hqA : q ∈ A := by simpa only [link, ite_eq_left h] using hs
      exact hqA (mem_singleton q)
    change s.val = 2 - 1
    have hlt : s.val < 2 := s.isLt
    omega

/-- A proper subcontinuum with a distinguished point and an external endpoint. -/
private structure Marked (X : Type*) [MetricSpace X] where
  K : Set X
  compact : IsCompact K
  connected : IsPreconnected K
  proper : K ≠ univ
  p : K
  q : X
  outside : q ∉ composant (p : X)

omit [CompactSpace X] [ConnectedSpace X] [Nontrivial X] in
private theorem Marked.notMem (A : Marked X) : A.q ∉ A.K :=
  fun h ↦ A.outside ⟨A.K, A.compact, A.connected, A.proper, A.p.property, h⟩

/-- Opposite endpoints with exclusive membership in their links. -/
private structure Ends (A : Marked X) (C : TautCoverChain X) : Prop where
  left : ∀ i : Fin C.length, (A.p : X) ∈ C.link i → i.val = 0
  right : ∀ i : Fin C.length, A.q ∈ C.link i → i.val = C.length - 1

/-- Matching the restrictions exactly permits a new round of refinement in either direction. -/
private structure Matching (A B : Marked X) (e : A.K ≃ₜ B.K) where
  C : TautCoverChain X
  D : TautCoverChain X
  len : C.length = D.length
  two : 2 ≤ C.length
  source : Ends A C
  target : Ends B D
  trace : ∀ i : Fin C.length, ∀ x : A.K,
    (x : X) ∈ C.link i ↔ (e x : X) ∈ D.link (finCongr len i)

variable {A B : Marked X} {e : A.K ≃ₜ B.K}

private def Matching.flip (S : Matching A B e) : Matching B A e.symm where
  C := S.D
  D := S.C
  len := S.len.symm
  two := S.len ▸ S.two
  source := S.target
  target := S.source
  trace i y := by simpa using (S.trace (finCongr S.len.symm i) (e.symm y)).symm

/-- Both chains refine along the same map on the indices. -/
private def Refines (S T : Matching A B e) : Prop :=
  ∃ r : Fin T.C.length → Fin S.C.length,
    (∀ i, closure (T.C.link i) ⊆ S.C.link (r i)) ∧
    (∀ i, closure (T.D.link (finCongr T.len i)) ⊆ S.D.link (finCongr S.len (r i)))

omit [CompactSpace X] [ConnectedSpace X] [Nontrivial X] in
private theorem Refines.flip {S T : Matching A B e} (h : Refines S T) :
    Refines S.flip T.flip := by
  obtain ⟨r, hc, hd⟩ := h
  refine ⟨fun j ↦ finCongr S.len (r (finCongr T.len.symm j)), fun i ↦ ?_, fun i ↦ ?_⟩
  · change Fin T.D.length at i
    change closure (T.D.link i) ⊆ S.D.link (finCongr S.len (r (finCongr T.len.symm i)))
    simpa using hd (finCongr T.len.symm i)
  · change closure (T.C.link (finCongr T.len.symm i)) ⊆
      S.C.link (finCongr S.len.symm (finCongr S.len (r (finCongr T.len.symm i))))
    simpa using hc (finCongr T.len.symm i)

omit [CompactSpace X] [ConnectedSpace X] [Nontrivial X] in
private theorem Refines.trans {S T R : Matching A B e} (h : Refines S T) (g : Refines T R) :
    Refines S R := by
  obtain ⟨r, hc, hd⟩ := h
  obtain ⟨s, hc', hd'⟩ := g
  exact ⟨r ∘ s, fun i ↦ (hc' i).trans (subset_closure.trans (hc (s i))),
    fun i ↦ (hd' i).trans (subset_closure.trans (hd (s i)))⟩

omit [CompactSpace X] [ConnectedSpace X] [Nontrivial X] in
private theorem Refines.mesh {S T : Matching A B e} (h : Refines S T) {ε : ℝ}
    (hm : S.C.HasMesh ε) : T.C.HasMesh ε := by
  obtain ⟨r, hc, _⟩ := h
  exact fun i x hx y hy ↦ hm (r i) x (hc i (subset_closure hx)) y (hc i (subset_closure hy))

/-- Fine chains on the source determine endpoint-preserving walks. -/
private theorem fine_walk (hNest : HasNestedSubcontinua X)
    (hfine : ∀ ε > 0, ∃ C : TautCoverChain X, C.HasMesh ε)
    (S : Matching A B e) {ε : ℝ} (hε : 0 < ε) :
    ∃ C : TautCoverChain X, ∃ hC : 2 ≤ C.length, C.HasMesh ε ∧ Ends A C ∧
      ∃ r : Fin C.length → Fin S.C.length, IsWalk r ∧
        (∀ i, closure (C.link i) ⊆ S.C.link (r i)) ∧
        (r ⟨0, by omega⟩).val = 0 ∧
        (r ⟨C.length - 1, by omega⟩).val = S.C.length - 1 := by
  obtain ⟨δ, hδ, href⟩ := S.C.exists_fine_refinement_walk
  obtain ⟨C, hC, hm, hp, hq⟩ := endpoints_of_nested hNest hfine A.outside (lt_min hε hδ)
  obtain ⟨r, hw, hsub, _⟩ :=
    href C (fun i x hx y hy ↦ (hm i x hx y hy).trans_le (min_le_right _ _))
  refine ⟨C, hC, fun i x hx y hy ↦ (hm i x hx y hy).trans_le (min_le_left _ _),
    ⟨hp, hq⟩, r, hw, hsub, ?_, ?_⟩
  · obtain ⟨i, hi⟩ := C.exists_mem A.p
    rw [← show i = ⟨0, by omega⟩ from Fin.ext (hp i hi)]
    exact S.source.left _ (hsub i (subset_closure hi))
  · obtain ⟨i, hi⟩ := C.exists_mem A.q
    rw [← show i = ⟨C.length - 1, by omega⟩ from Fin.ext (hq i hi)]
    exact S.source.right _ (hsub i (subset_closure hi))

omit [CompactSpace X] [Nontrivial X] in
private theorem initial_matching (A B : Marked X) (e : A.K ≃ₜ B.K) :
    Nonempty (Matching A B e) := by
  obtain ⟨C, hc, hcp, hcq⟩ := initial_chain A.compact ⟨_, A.p.property⟩ A.notMem
  obtain ⟨D, hd, hdp, hdq⟩ := initial_chain B.compact ⟨_, B.p.property⟩ B.notMem
  refine ⟨C, D, hc.trans hd.symm, hc.ge,
    ⟨fun i ↦ (hcp i _ A.p.property).mp, hcq⟩, ⟨fun i ↦ (hdp i _ B.p.property).mp, hdq⟩, ?_⟩
  intro i x
  exact (hcp i _ x.property).trans (hdp (finCongr (hc.trans hd.symm) i) _ (e x).property).symm

/-- Realize the source refinement pattern on the target. Coordinates are reindexed
so the two fine chains can be compared without changing the pattern. -/
private theorem realize_walk (hNest : HasNestedSubcontinua X)
    (hfine : ∀ ε > 0, ∃ C : TautCoverChain X, C.HasMesh ε)
    (S : Matching A B e) {n : ℕ} (hn : 2 ≤ n) (r : Fin n → Fin S.C.length)
    (hw : IsWalk r) (hzero : (r ⟨0, by omega⟩).val = 0)
    (hlast : (r ⟨n - 1, by omega⟩).val = S.C.length - 1) :
    ∃ V : Fin n → Set X, (∀ i, IsOpen (V i)) ∧
      (∀ i, closure (V i) ⊆ S.D.link (finCongr S.len (r i))) ∧
      (∀ i j, (closure (V i) ∩ closure (V j)).Nonempty →
        i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1) ∧
      (∀ x, ∃ i, x ∈ V i) ∧ (B.p : X) ∈ V ⟨0, by omega⟩ ∧
      ∀ i, B.q ∈ V i → i.val = n - 1 := by
  have hchain : ∀ ε > 0, ∃ E : TautCoverChain X, E.HasMesh ε ∧
      (∀ i : Fin E.length, (B.p : X) ∈ E.link i → i.val = 0) ∧
      (∀ i : Fin E.length, B.q ∈ E.link i → i.val = E.length - 1) := by
    intro ε hε
    obtain ⟨E, _, hm, hp, hq⟩ := endpoints_of_nested hNest hfine B.outside hε
    exact ⟨E, hm, hp, hq⟩
  have hD : 2 ≤ S.D.length := S.len ▸ S.two
  let w := fun i ↦ finCongr S.len (r i)
  obtain ⟨D, hlen, hp, hq, hs⟩ := TautCoverChain.exists_pattern_realization hNest hchain
    (n - S.D.length) S.D hD S.target.left S.target.right hn w rfl hw hzero
      (by change (r _).val = S.D.length - 1; rw [hlast, S.len])
  let V := fun i ↦ D.link (finCongr hlen.symm i)
  have hcov : ∀ x, ∃ i, x ∈ V i := by
    intro x
    obtain ⟨i, hi⟩ := D.exists_mem x
    exact ⟨finCongr hlen i, by simpa [V] using hi⟩
  refine ⟨V, fun i ↦ D.isOpen_link _, fun i ↦ hs (finCongr hlen.symm i),
    fun i j h ↦ D.taut (finCongr hlen.symm i) (finCongr hlen.symm j) h, hcov, ?_, ?_⟩
  · obtain ⟨i, hi⟩ := hcov B.p
    exact (show i = ⟨0, by omega⟩ from Fin.ext (hp _ hi)) ▸ hi
  · intro i hi
    exact (hq (finCongr hlen.symm i) hi).trans (congrArg (· - 1) hlen)

/-- One refinement makes the source chain fine. On the target, patch the matching
trace into the realization of the refinement walk. Both chains start at the
distinguished point, so near it their first links can be used for the patch. -/
private theorem refine_source (hNest : HasNestedSubcontinua X)
    (hfine : ∀ ε > 0, ∃ C : TautCoverChain X, C.HasMesh ε)
    (he : e A.p = B.p) (S : Matching A B e) {ε : ℝ} (hε : 0 < ε) :
    ∃ T : Matching A B e, T.C.HasMesh ε ∧ Refines S T := by
  obtain ⟨C, hC, hm, hend, r, hw, hsub, hzero, hlast⟩ := fine_walk hNest hfine S hε
  obtain ⟨V, hvo, hvs, hvt, hv, hvp, hvq⟩ := realize_walk hNest hfine S hC r hw hzero hlast
  let f : B.K → X := fun y ↦ (e.symm y : X)
  have hf : Continuous f := continuous_subtypeVal.comp e.symm.continuous
  let F := fun i ↦ f ⁻¹' C.link i
  let D := fun i ↦ S.D.link (finCongr S.len (r i))
  have hcl (i : Fin C.length) : closure (F i) ⊆ f ⁻¹' closure (C.link i) :=
    closure_minimal (preimage_mono subset_closure) (isClosed_closure.preimage hf)
  have hFD : ∀ i, ∀ x ∈ closure (F i), (x : X) ∈ D i := by
    intro i x hx
    have h := (S.trace (r i) (e.symm x)).mp (hsub i (hcl i hx))
    rwa [e.apply_symm_apply x] at h
  have ht : ∀ i j, (closure (F i) ∩ closure (F j)).Nonempty →
      i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1 := by
    rintro i j ⟨x, hx, hy⟩
    exact C.taut i j ⟨f x, hcl i hx, hcl j hy⟩
  have hep : e.symm B.p = A.p := e.symm_apply_eq.mpr he.symm
  have hfp : B.p ∈ F ⟨0, C.length_pos⟩ := by
    obtain ⟨i, hi⟩ := C.exists_mem A.p
    change (e.symm B.p : X) ∈ C.link _
    rw [hep, ← show i = ⟨0, C.length_pos⟩ from Fin.ext (hend.left i hi)]
    exact hi
  obtain ⟨U, huo, htrace, hus, hut, hu, huq⟩ :=
    patch_trace hNest B.compact B.connected C.length_pos F D V
      (fun i ↦ (C.isOpen_link i).preimage hf) (fun i ↦ S.D.isOpen_link _)
      hFD ht (fun y ↦ C.exists_mem (f y)) hvo hvs hvt hv B.p B.q B.notMem hfp hvp
  have hp : ∀ i : Fin C.length, (B.p : X) ∈ U i → i.val = 0 := by
    intro i hi
    have hx : (e.symm B.p : X) ∈ C.link i := (htrace i B.p).mp hi
    exact hend.left _ (hep ▸ hx)
  have hq : ∀ i : Fin C.length, B.q ∈ U i → i.val = C.length - 1 :=
    fun i hi ↦ hvq i (huq i hi)
  let E : TautCoverChain X :=
    { length := C.length
      length_pos := C.length_pos
      link := U
      isOpen_link := huo
      inter_nonempty := consecutive_links U huo hu hut hp hq
      cover := fun x _ ↦ mem_iUnion.mpr (hu x)
      taut := hut }
  have htrace' : ∀ i : Fin C.length, ∀ x : A.K, (x : X) ∈ C.link i ↔ (e x : X) ∈ U i := by
    intro i x
    rw [htrace]
    change (x : X) ∈ C.link i ↔ (e.symm (e x) : X) ∈ C.link i
    rw [e.symm_apply_apply]
  exact ⟨⟨C, E, rfl, hC, hend, ⟨hp, hq⟩, htrace'⟩, hm, r, hsub, hus⟩

/-- Alternating the two directions produces a common refinement with both meshes small. -/
private theorem refine_both (hNest : HasNestedSubcontinua X)
    (hfine : ∀ ε > 0, ∃ C : TautCoverChain X, C.HasMesh ε)
    (he : e A.p = B.p) (S : Matching A B e) {ε : ℝ} (hε : 0 < ε) :
    ∃ T : Matching A B e, T.C.HasMesh ε ∧ T.D.HasMesh ε ∧ Refines S T := by
  obtain ⟨T, hm, hst⟩ := refine_source hNest hfine he S hε
  obtain ⟨R, hm', htr⟩ := refine_source hNest hfine (e.symm_apply_eq.mpr he.symm) T.flip hε
  exact ⟨R.flip, htr.flip.mesh hm, hm', hst.trans htr.flip⟩

/-- Refining in both directions produces a homeomorphism that respects all prescribed
pairs on the subcontinua and the two external endpoints. -/
private theorem extend_marked (hNest : HasNestedSubcontinua X)
    (hfine : ∀ ε > 0, ∃ C : TautCoverChain X, C.HasMesh ε) (he : e A.p = B.p) :
    ∃ h : X ≃ₜ X, (∀ x : A.K, h x = (e x : X)) ∧ h A.q = B.q := by
  let μ (m : ℕ) := 1 / (m + 1 : ℝ)
  have hμ (m : ℕ) : 0 < μ m := by dsimp [μ]; positivity
  choose next hm hn hr using fun (m : ℕ) (S : Matching A B e) ↦
    refine_both hNest hfine he S (hμ m)
  let base := Classical.choice (initial_matching A B e)
  let S : ℕ → Matching A B e := Nat.rec (next 0 base) (fun m ↦ next (m + 1))
  have hmesh (m : ℕ) : (S m).C.HasMesh (μ m) ∧ (S m).D.HasMesh (μ m) := by
    cases m with
    | zero => exact ⟨hm 0 base, hn 0 base⟩
    | succ m => exact ⟨hm (m + 1) (S m), hn (m + 1) (S m)⟩
  have hstep (m : ℕ) : Refines (S m) (S (m + 1)) := hr (m + 1) (S m)
  unfold Refines at hstep
  choose r hc hd using hstep
  obtain ⟨h, hmatch⟩ := matching_homeomorph (fun m ↦ (S m).C) (fun m ↦ (S m).D)
    (fun m ↦ (S m).len) (fun m ↦ (hmesh m).1) (fun m ↦ (hmesh m).2) r hc hd
  refine ⟨h, fun x ↦ hmatch x (e x) ?_, hmatch A.q B.q ?_⟩
  · intro m
    obtain ⟨i, hi⟩ := (S m).C.exists_mem x
    exact ⟨i, hi, ((S m).trace i x).mp hi⟩
  · intro m
    obtain ⟨i, hi⟩ := (S m).C.exists_mem A.q
    obtain ⟨j, hj⟩ := (S m).D.exists_mem B.q
    have heq : finCongr (S m).len i = j := Fin.ext (by
      change i.val = j.val
      rw [(S m).source.right i hi, (S m).target.right j hj, (S m).len])
    exact ⟨i, hi, heq ▸ hj⟩

/-- Arbitrarily fine finite covering chains with disjoint closures for
nonconsecutive links. -/
@[expose] public def FineChains (X : Type*) [MetricSpace X] : Prop :=
  ∀ ε > 0, ∃ C : OpenChain X, (univ : Set X) ⊆ C.support ∧
    (∀ i j, (closure (C.link i) ∩ closure (C.link j)).Nonempty →
      i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1) ∧ C.HasMesh ε

/-- Suppose a metric continuum admits arbitrarily fine taut covering chains and any
two intersecting subcontinua are nested. A prescribed homeomorphism between proper
subcontinua extends to the whole space. One more point can be matched outside the
corresponding composants. -/
public theorem extend_with_endpoint (hNest : HasNestedSubcontinua X) (hf : FineChains X)
    {K L : Set X} (hk : IsCompact K) (hkc : IsPreconnected K) (hkp : K ≠ univ)
    (hl : IsCompact L) (hlc : IsPreconnected L) (hlp : L ≠ univ)
    (e : K ≃ₜ L) (p : K) {q q' : X}
    (hq : q ∉ composant (p : X)) (hq' : q' ∉ composant (e p : X)) :
    ∃ h : X ≃ₜ X, (∀ x : K, h x = (e x : X)) ∧ h q = q' := by
  let A : Marked X := ⟨K, hk, hkc, hkp, p, q, hq⟩
  let B : Marked X := ⟨L, hl, hlc, hlp, e p, q', hq'⟩
  have hfine : ∀ ε > 0, ∃ C : TautCoverChain X, C.HasMesh ε := by
    intro ε hε
    obtain ⟨C, hc, ht, hm⟩ := hf ε hε
    exact ⟨⟨C, hc, ht⟩, hm⟩
  exact extend_marked (A := A) (B := B) (e := e) hNest hfine rfl

end

end TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

end _Consolidated_008
