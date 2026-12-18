/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KnasterNonUrysohnBouquet
public import TopologyByExample.Spaces.KModifiedMiller
public import TopologyByExample.Spaces.MixedRay
public import TopologyByExample.Spaces.OpenNatHewittStar
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.RayExtensionRudinArc
public import TopologyByExample.Spaces.ScottArensBernsteinSpace
public import TopologyByExample.Spaces.SparseTwin025
import all TopologyByExample.Spaces.SparseTwin025
public import TopologyByExample.Spaces.UltrafilterRudinDowker
public import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
public import TopologyByExample.Theorems.KCSquare
import Mathlib.Tactic.TypeStar

/-!
# Main-property closures for ten base spaces

This file closes unknown main-property cells across ten base spaces:
* `TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point`
* `TopologyByExample.MixedRay`
* `TopologyByExample.OpenNatIndiscreteLoopCircle`
* `TopologyByExample.OpenNatIndiscreteLoopCube`
* `TopologyByExample.OpenNatHewittStar`
* `TopologyByExample.RayExtensionRudinArc`
* `TopologyByExample.UltrafilterRudinDowker`
* `TopologyByExample.KnasterNonUrysohnBouquet`
* `TopologyByExample.ScottArensBernsteinSpace`
* `TopologyByExample.S2MillerRefinements.KModifiedMiller.Space`

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.MediumCluster4MainClosures

/-! ## General helpers -/

/-- A topological space with an open singleton is of second category (`¬IsMeagre univ`). -/
theorem not_isMeagre_univ_of_isOpen_singleton {X : Type*} [TopologicalSpace X] {x : X}
    (hx : IsOpen ({x} : Set X)) : ¬IsMeagre (univ : Set X) := by
  intro hm
  rw [isMeagre_iff_countable_union_isNowhereDense] at hm
  obtain ⟨S, hSnd, -, hcov⟩ := hm
  obtain ⟨s, hsS, hxs⟩ := mem_sUnion.1 (hcov (mem_univ x))
  have hsub : ({x} : Set X) ⊆ closure s := singleton_subset_iff.2 (subset_closure hxs)
  have hxint : x ∈ interior (closure s) :=
    interior_maximal hsub hx (mem_singleton x)
  have hempty : interior (closure s) = ∅ := hSnd s hsS
  exact (hempty ▸ hxint : x ∈ (∅ : Set X))

/-- If a nonempty open subspace is of second category, so is the whole space. -/
theorem not_isMeagre_univ_of_isOpenEmbedding {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsOpenEmbedding f) (hX : ¬IsMeagre (univ : Set X)) :
    ¬IsMeagre (univ : Set Y) := by
  intro hm
  apply hX
  rw [isMeagre_iff_countable_union_isNowhereDense] at hm ⊢
  obtain ⟨S, hSnd, hSc, hcov⟩ := hm
  refine ⟨(fun s ↦ f ⁻¹' s) '' S, ?_, hSc.image _, fun x _ ↦ ?_⟩
  · rintro _ ⟨s, hsS, rfl⟩
    change interior (closure (f ⁻¹' s)) = ∅
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    have hfx : f x ∈ f '' interior (closure (f ⁻¹' s)) := ⟨x, hx, rfl⟩
    have hopen : IsOpen (f '' interior (closure (f ⁻¹' s))) :=
      hf.isOpenMap _ isOpen_interior
    have hsub : f '' interior (closure (f ⁻¹' s)) ⊆ closure s := by
      rintro _ ⟨y, hy, rfl⟩
      have hyc : y ∈ closure (f ⁻¹' s) := interior_subset hy
      exact hf.continuous.closure_preimage_subset s hyc
    have hmem : f x ∈ interior (closure s) := interior_maximal hsub hopen hfx
    have hempty : interior (closure s) = ∅ := hSnd s hsS
    exact (hempty ▸ hmem : f x ∈ (∅ : Set Y))
  · obtain ⟨s, hsS, hxs⟩ := mem_sUnion.1 (hcov (mem_univ (f x)))
    exact mem_sUnion.2 ⟨f ⁻¹' s, ⟨s, hsS, rfl⟩, hxs⟩

/-- Every nonempty Baire space is of second category (`¬IsMeagre univ`). -/
theorem not_isMeagre_univ_of_baireSpace {X : Type*} [TopologicalSpace X] [BaireSpace X]
    [Nonempty X] : ¬IsMeagre (univ : Set X) := by
  intro hm
  rw [isMeagre_iff_countable_union_isNowhereDense] at hm
  obtain ⟨S, hSnd, hSc, hcov⟩ := hm
  have hdense : Dense (⋂ s ∈ S, (closure s)ᶜ) :=
    dense_biInter_of_isOpen (fun s _ ↦ isClosed_closure.isOpen_compl) hSc fun s hs ↦ by
      rw [dense_iff_closure_eq, closure_compl, show interior (closure s) = ∅ from hSnd s hs,
        compl_empty]
  obtain ⟨x, hx⟩ := hdense.nonempty
  obtain ⟨s, hsS, hxs⟩ := mem_sUnion.1 (hcov (mem_univ x))
  exact mem_iInter₂.1 hx s hsS (subset_closure hxs)

/-! ## 1. `TorsionHomeoNonCompactOpenSpace.Point` -/

namespace TorsionHomeoNonCompactOpenSpaceClosures

open TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace
open TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point

private theorem isOpen_tail (m : ℕ) : IsOpen (tail m) := by
  refine ⟨fun j hj ↦ ?_, False.elim⟩
  rintro (_ | k | ⟨k, t⟩) hk
  · exact hk
  · exact Nat.le_trans (show m ≤ j from hj) hk
  · exact Nat.le_trans (show m ≤ j from hj) hk

private theorem isOpen_hood (n : ℕ) : IsOpen (hood n) :=
  ⟨fun _ ↦ False.elim, fun _ ↦ ⟨n, Subset.rfl⟩⟩

private theorem isOpen_leaf (i : ℕ) (t : Fin 3) : IsOpen ({leaf i t} : Set Point) :=
  ⟨by simp, by simp⟩

private theorem hood_anti {m n : ℕ} (hmn : m ≤ n) : hood n ⊆ hood m := by
  rintro (_ | j | ⟨j, t⟩) h
  · trivial
  · exact h
  · exact h.imp (And.imp_right (hmn.trans ·)) (And.imp_right (hmn.trans ·))

private theorem specializes_mark {x : Point} {m : ℕ} (hx : x ∈ tail m) : x ⤳ mark m :=
  specializes_iff_forall_open.2 fun _ hU hm ↦ hU.1 m hm hx

private theorem isCompact_tail (m : ℕ) : IsCompact (tail m) := by
  refine isCompact_iff_finite_subcover.2 fun U hUo hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (by change m ≤ m; exact le_rfl : mark m ∈ tail m))
  exact ⟨{i}, by simpa only [Finset.mem_singleton, iUnion_iUnion_eq_left] using (hUo i).1 m hi⟩

/-- `TorsionHomeoNonCompactOpenSpace.Point` is second countable. -/
theorem secondCountableTopology : SecondCountableTopology Point := by
  let B : Set (Set Point) :=
    range (fun p : ℕ × Fin 3 ↦ ({leaf p.1 p.2} : Set Point)) ∪ range tail ∪ range hood
  have hBc : B.Countable :=
    ((countable_range _).union (countable_range _)).union (countable_range _)
  have hBo : ∀ s ∈ B, IsOpen s := by
    rintro s ((⟨⟨i, t⟩, rfl⟩ | ⟨m, rfl⟩) | ⟨n, rfl⟩)
    · exact isOpen_leaf i t
    · exact isOpen_tail m
    · exact isOpen_hood n
  have hB : IsTopologicalBasis B := isTopologicalBasis_of_isOpen_of_nhds hBo fun x U hxU hU ↦ by
    cases x with
    | apex =>
      obtain ⟨n, hn⟩ := hU.2 hxU
      exact ⟨hood n, Or.inr ⟨n, rfl⟩, trivial, hn⟩
    | mark m =>
      exact ⟨tail m, Or.inl (Or.inr ⟨m, rfl⟩), show m ≤ m from le_rfl, hU.1 m hxU⟩
    | leaf i t =>
      exact ⟨{leaf i t}, Or.inl (Or.inl ⟨(i, t), rfl⟩), rfl, singleton_subset_iff.2 hxU⟩
  exact ⟨⟨B, hBc, hB.eq_generateFrom⟩⟩

/-- `TorsionHomeoNonCompactOpenSpace.Point` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace Point := by
  refine ⟨fun f x y ↦ ?_⟩
  have hle : ∀ z : Point, f z = f (mark 0) := fun z ↦ by
    cases z with
    | mark m =>
      exact ((specializes_mark (x := mark m) (m := 0) (Nat.zero_le m)).map f.continuous).eq
    | leaf i t =>
      exact ((specializes_mark (x := leaf i t) (m := 0) (Nat.zero_le i)).map f.continuous).eq
    | apex =>
      have htend : Tendsto (fun n : ℕ ↦ leaf n 0) atTop (𝓝 apex) := by
        rw [tendsto_nhds]
        intro U hU hapex
        obtain ⟨N, hN⟩ := hU.2 hapex
        exact eventually_atTop.2 ⟨N, fun n hn ↦ hN (Or.inl ⟨rfl, hn⟩)⟩
      have hf1 : Tendsto (fun n : ℕ ↦ f (leaf n 0)) atTop (𝓝 (f apex)) :=
        (f.continuous.tendsto apex).comp htend
      have hf2 : Tendsto (fun n : ℕ ↦ f (leaf n 0)) atTop (𝓝 (f (mark 0))) := by
        have hconst : (fun n : ℕ ↦ f (leaf n 0)) = fun _ ↦ f (mark 0) :=
          funext fun n ↦ ((specializes_mark (x := leaf n 0) (m := 0) (Nat.zero_le n)).map
            f.continuous).eq
        rw [hconst]
        exact tendsto_const_nhds
      exact tendsto_nhds_unique hf1 hf2
  exact (hle x).trans (hle y).symm

/-- `TorsionHomeoNonCompactOpenSpace.Point` is of second category. -/
theorem not_isMeagre_univ : ¬IsMeagre (univ : Set Point) :=
  not_isMeagre_univ_of_isOpen_singleton (isOpen_leaf 0 0)

/-- `TorsionHomeoNonCompactOpenSpace.Point` is not coherent. -/
theorem not_coherentSpace : ¬CoherentSpace Point := by
  intro hc
  let K₁ : Set Point := tail 0
  let K₂ : Set Point := insert apex (range (fun j : ℕ ↦ leaf j 0))
  have hK₁c : IsCompact K₁ := isCompact_tail 0
  have hK₁s : IsSaturated K₁ := TopologyByExample.IsOpen.isSaturated (isOpen_tail 0)
  have hK₂c : IsCompact K₂ := by
    classical
    refine isCompact_iff_finite_subcover.2 fun U hUo hcov ↦ ?_
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov (mem_insert apex _))
    obtain ⟨N, hN⟩ := (hUo i₀).2 hi₀
    have hcov_fin : ∀ j < N, ∃ i, leaf j 0 ∈ U i := fun j _ ↦
      mem_iUnion.1 (hcov (Or.inr ⟨j, rfl⟩))
    choose g hg using fun j : Fin N ↦ hcov_fin j.val j.isLt
    refine ⟨insert i₀ (Finset.univ.image g), fun x hx ↦ ?_⟩
    rcases hx with rfl | ⟨j, rfl⟩
    · exact mem_biUnion (Finset.mem_insert_self _ _) hi₀
    · by_cases hj : j < N
      · exact mem_biUnion
          (Finset.mem_insert_of_mem (Finset.mem_image_of_mem g (Finset.mem_univ ⟨j, hj⟩)))
          (hg ⟨j, hj⟩)
      · exact mem_biUnion (Finset.mem_insert_self _ _) (hN (Or.inl ⟨rfl, not_lt.1 hj⟩))
  have hK₂s : IsSaturated K₂ := by
    rw [isSaturated_iff_forall_specLE]
    intro x hx y hxy
    rw [specLE_iff_forall_isOpen] at hxy
    rcases hx with rfl | ⟨j, rfl⟩
    · cases y with
      | apex => exact mem_insert _ _
      | mark m => exact False.elim (hxy (hood 0) (isOpen_hood 0) trivial)
      | leaf i t =>
        have h := hxy (hood (i + 1)) (isOpen_hood (i + 1)) trivial
        change (t = 0 ∧ i + 1 ≤ i) ∨ (t = 1 ∧ i + 1 ≤ i.unpair.1) at h
        have := Nat.unpair_left_le i
        omega
    · have hy := hxy ({leaf j 0}) (isOpen_leaf j 0) rfl
      rw [mem_singleton_iff] at hy
      exact Or.inr ⟨j, hy.symm⟩
  have hcomp : IsCompact (K₁ ∩ K₂) := hc.isCompact_inter K₁ K₂ hK₁c hK₁s hK₂c hK₂s
  have heq : K₁ ∩ K₂ = range (fun j : ℕ ↦ leaf j 0) := by
    ext x
    cases x with
    | apex =>
      simp only [tail, zero_le, Fin.isValue, mem_inter_iff, mem_ofPred_eq, mem_insert_iff,
          mem_range, reduceCtorEq, exists_const, or_false, and_true, K₁, K₂]
    | mark m =>
      simp only [tail, zero_le, Fin.isValue, mem_inter_iff, mem_ofPred_eq, mem_insert_iff,
          reduceCtorEq, mem_range, exists_const, or_self, and_false, K₁, K₂]
    | leaf i t =>
      simp only [K₁, K₂, mem_inter_iff, mem_insert_iff, mem_range, reduceCtorEq, false_or]
      constructor
      · rintro ⟨_, j, hj⟩
        exact ⟨j, hj⟩
      · rintro ⟨j, hj⟩
        exact ⟨Nat.zero_le i, j, hj⟩
  rw [heq] at hcomp
  obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover (fun j : ℕ ↦ ({leaf j 0} : Set Point))
    (fun j ↦ isOpen_leaf j 0) (fun _ ⟨j, hj⟩ ↦ mem_iUnion.2 ⟨j, hj.symm⟩)
  let M := t.sup id + 1
  obtain ⟨j, hjt, hjM⟩ := mem_iUnion₂.1 (ht ⟨M, rfl⟩)
  have hle : j ≤ t.sup id := Finset.le_sup (f := id) hjt
  have hMeq : M = j := (Point.leaf.inj hjM).1
  omega

/-- `TorsionHomeoNonCompactOpenSpace.Point` is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace Point := by
  intro hb
  let A : Set Point := {mark 1, leaf 1 2}
  let B : Set Point := Aᶜ
  have hAc : IsPreconnected A := by
    intro U V hU hV hcov hAU hAV
    have h1 : mark 1 ∈ U ∨ mark 1 ∈ V := hcov (mem_insert _ _)
    rcases h1 with hmU | hmV
    · have hlU : leaf 1 2 ∈ U := hU.1 1 hmU (le_refl 1)
      obtain ⟨x, hxA, hxV⟩ := hAV
      rcases hxA with rfl | rfl
      · exact ⟨mark 1, mem_insert _ _, hmU, hxV⟩
      · exact ⟨leaf 1 2, Or.inr rfl, hlU, hxV⟩
    · have hlV : leaf 1 2 ∈ V := hV.1 1 hmV (le_refl 1)
      obtain ⟨x, hxA, hxU⟩ := hAU
      rcases hxA with rfl | rfl
      · exact ⟨mark 1, mem_insert _ _, hxU, hmV⟩
      · exact ⟨leaf 1 2, Or.inr rfl, hxU, hlV⟩
  have hBc : IsPreconnected B := by
    intro U V hU hV hcov hBU hBV
    have hm0B : mark 0 ∈ B := by simp only [Fin.isValue, mem_compl_iff, mem_insert_iff, mark.injEq,
        zero_ne_one, mem_singleton_iff, reduceCtorEq, or_self, not_false_eq_true, B, A]
    rcases hcov hm0B with hmU | hmV
    · have htailU : tail 0 ⊆ U := hU.1 0 hmU
      obtain ⟨x, hxB, hxV⟩ := hBV
      cases x with
      | mark m => exact ⟨mark m, hxB, htailU (Nat.zero_le m), hxV⟩
      | leaf i t => exact ⟨leaf i t, hxB, htailU (Nat.zero_le i), hxV⟩
      | apex =>
        obtain ⟨n, hn⟩ := hV.2 hxV
        have hlnB : leaf n 0 ∈ B := by simp only [Fin.isValue, mem_compl_iff, mem_insert_iff,
            reduceCtorEq, mem_singleton_iff, leaf.injEq, Fin.reduceEq, and_false, or_self,
            not_false_eq_true, B, A]
        exact ⟨leaf n 0, hlnB, htailU (Nat.zero_le n), hn (Or.inl ⟨rfl, le_rfl⟩)⟩
    · have htailV : tail 0 ⊆ V := hV.1 0 hmV
      obtain ⟨x, hxB, hxU⟩ := hBU
      cases x with
      | mark m => exact ⟨mark m, hxB, hxU, htailV (Nat.zero_le m)⟩
      | leaf i t => exact ⟨leaf i t, hxB, hxU, htailV (Nat.zero_le i)⟩
      | apex =>
        obtain ⟨n, hn⟩ := hU.2 hxU
        have hlnB : leaf n 0 ∈ B := by simp only [Fin.isValue, mem_compl_iff, mem_insert_iff,
            reduceCtorEq, mem_singleton_iff, leaf.injEq, Fin.reduceEq, and_false, or_self,
            not_false_eq_true, B, A]
        exact ⟨leaf n 0, hlnB, hn (Or.inl ⟨rfl, le_rfl⟩), htailV (Nat.zero_le n)⟩
  rcases hb.partition_subsingleton A B hAc hBc disjoint_compl_right (union_compl_self A) with
    hAs | hBs
  · have := hAs (mem_insert _ _) (Or.inr rfl)
    cases this
  · have h1 : mark 0 ∈ B := by simp only [Fin.isValue, mem_compl_iff, mem_insert_iff, mark.injEq,
      zero_ne_one, mem_singleton_iff, reduceCtorEq, or_self, not_false_eq_true, B, A]
    have h2 : apex ∈ B := by simp only [Fin.isValue, mem_compl_iff, mem_insert_iff, reduceCtorEq,
        mem_singleton_iff, or_self, not_false_eq_true, B, A]
    have := hBs h1 h2
    cases this

/-- `TorsionHomeoNonCompactOpenSpace.Point` is not extremally disconnected. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected Point := by
  intro hed
  have hcl_open : IsOpen (closure ({leaf 0 0} : Set Point)) := hed.open_closure _ (isOpen_leaf 0 0)
  have hm0 : mark 0 ∈ closure ({leaf 0 0} : Set Point) :=
    (specializes_mark (x := leaf 0 0) (m := 0) (show 0 ≤ 0 from le_rfl)).mem_closure
  have hm1 : mark 1 ∈ closure ({leaf 0 0} : Set Point) :=
    hcl_open.1 0 hm0 (Nat.zero_le 1)
  have hdisj : Disjoint (tail 1) ({leaf 0 0} : Set Point) := by
    rw [disjoint_singleton_right]
    change ¬(1 ≤ 0)
    omega
  exact (mem_closure_iff.1 hm1 (tail 1) (isOpen_tail 1)
    (by change 1 ≤ 1; exact le_rfl)).ne_empty
    (disjoint_iff_inter_eq_empty.1 hdisj)

/-- `TorsionHomeoNonCompactOpenSpace.Point` is not hyperconnected. -/
theorem not_preirreducibleSpace : ¬PreirreducibleSpace Point := by
  intro hp
  have hne := hp.isPreirreducible_univ {leaf 0 0} {leaf 0 1} (isOpen_leaf 0 0) (isOpen_leaf 0 1)
    ⟨leaf 0 0, trivial, rfl⟩ ⟨leaf 0 1, trivial, rfl⟩
  obtain ⟨x, _, hx0, hx1⟩ := hne
  have := hx0.symm.trans hx1
  simp only [Fin.isValue, leaf.injEq, zero_ne_one, and_false] at this

/-- `TorsionHomeoNonCompactOpenSpace.Point` is not locally compact. -/
theorem not_locallyCompactSpace : ¬LocallyCompactSpace Point := by
  intro hlc
  obtain ⟨K, hKnhd, hKsub, hKc⟩ :=
    hlc.local_compact_nhds apex (hood 0) ((isOpen_hood 0).mem_nhds trivial)
  obtain ⟨U, hUK, hUo, haU⟩ := mem_nhds_iff.1 hKnhd
  obtain ⟨n, hn⟩ := hUo.2 haU
  let ι := Option ↥(K \ hood (n + 1))
  let cov : ι → Set Point := fun
    | none => hood (n + 1)
    | some x => {x.val}
  have hcovo : ∀ i, IsOpen (cov i) := by
    rintro (_ | ⟨x, hxK, hxn⟩)
    · exact isOpen_hood (n + 1)
    · have hx0 : x ∈ hood 0 := hKsub hxK
      cases x with
      | apex => exact False.elim (hxn trivial)
      | mark m => exact False.elim hx0
      | leaf j t => exact isOpen_leaf j t
  have hcov : K ⊆ ⋃ i, cov i := fun x hxK ↦ by
    by_cases hxn : x ∈ hood (n + 1)
    · exact mem_iUnion.2 ⟨none, hxn⟩
    · exact mem_iUnion.2 ⟨some ⟨x, hxK, hxn⟩, rfl⟩
  obtain ⟨t, ht⟩ := hKc.elim_finite_subcover cov hcovo hcov
  have hmemK : ∀ k : ℕ, leaf (Nat.pair n k) 1 ∈ K := fun k ↦
    hUK (hn (Or.inr ⟨rfl, by simp only [Nat.unpair_pair, Std.le_refl]⟩))
  have hnot : ∀ k : ℕ, leaf (Nat.pair n k) 1 ∉ hood (n + 1) := fun k h ↦ by
    change (1 = (0 : Fin 3) ∧ n + 1 ≤ Nat.pair n k) ∨
      (1 = (1 : Fin 3) ∧ n + 1 ≤ (Nat.pair n k).unpair.1) at h
    rw [Nat.unpair_pair] at h
    rcases h with ⟨h, _⟩ | ⟨_, h⟩
    · cases h
    · omega
  let f : ℕ → ι := fun k ↦ some ⟨leaf (Nat.pair n k) 1, hmemK k, hnot k⟩
  have hfinj : Function.Injective f := fun k₁ k₂ h ↦ by
    have h1 := congrArg (fun o : ι ↦ o.map Subtype.val) h
    simp only [f, Option.map_some, Option.some.injEq] at h1
    have h2 := (Point.leaf.inj h1).1
    have h3 := congrArg (fun z ↦ z.unpair.2) h2
    simpa only [Nat.unpair_pair] using h3
  have hfmem : ∀ k : ℕ, f k ∈ t := fun k ↦ by
    obtain ⟨i, hit, hi⟩ := mem_iUnion₂.1 (ht (hmemK k))
    cases i with
    | none => exact False.elim (hnot k hi)
    | some x =>
      have hxeq : x = ⟨leaf (Nat.pair n k) 1, hmemK k, hnot k⟩ := Subtype.ext hi.symm
      simpa only [Fin.isValue, hxeq, f] using hit
  exact Set.not_infinite.2 t.finite_toSet ((Set.infinite_range_of_injective hfinj).mono
    (range_subset_iff.2 hfmem))

/-- `TorsionHomeoNonCompactOpenSpace.Point` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace Point := by
  intro hlc
  obtain ⟨U, ⟨hUo, haU, hUc⟩, hUsub⟩ :=
    (LocallyConnectedSpace.open_connected_basis apex).mem_iff.1
      ((isOpen_hood 0).mem_nhds trivial)
  obtain ⟨n, hn⟩ := hUo.2 haU
  have hlnU : leaf n 0 ∈ U := hn (Or.inl ⟨rfl, le_rfl⟩)
  have hopen1 : IsOpen ({leaf n 0} : Set Point) := isOpen_leaf n 0
  have hopen2 : IsOpen (U \ {leaf n 0}) := by
    refine ⟨fun m hm ↦ ?_, fun ha ↦ ?_⟩
    · exact False.elim (hUsub hm.1)
    · refine ⟨max n (n + 1), fun x hx ↦ ⟨hn (hood_anti (le_max_left _ _) hx), ?_⟩⟩
      intro hxeq
      subst hxeq
      have h1 : leaf n 0 ∈ hood (n + 1) := hood_anti (le_max_right _ _) hx
      change (0 = (0 : Fin 3) ∧ n + 1 ≤ n) ∨ (0 = (1 : Fin 3) ∧ n + 1 ≤ n.unpair.1) at h1
      rcases h1 with ⟨_, h⟩ | ⟨h, _⟩
      · omega
      · cases h
  have hcov : U ⊆ {leaf n 0} ∪ (U \ {leaf n 0}) := fun x hx ↦
    (em (x = leaf n 0)).elim Or.inl fun hne ↦ Or.inr ⟨hx, hne⟩
  have hne1 : (U ∩ {leaf n 0}).Nonempty := ⟨leaf n 0, hlnU, rfl⟩
  have hne2 : (U ∩ (U \ {leaf n 0})).Nonempty := ⟨apex, haU, haU, by simp⟩
  obtain ⟨x, _, hx1, _, hx2⟩ := hUc.isPreconnected _ _ hopen1 hopen2 hcov hne1 hne2
  exact hx2 hx1

/-- `TorsionHomeoNonCompactOpenSpace.Point` is not normal. -/
theorem not_normalSpace : ¬NormalSpace Point := by
  intro hnorm
  have hcl1 : IsClosed ({apex} : Set Point) := by
    rw [← isOpen_compl_iff]
    have heq : ({apex}ᶜ : Set Point) = tail 0 := by
      ext x; cases x <;> simp [tail]
    rw [heq]
    exact isOpen_tail 0
  have hcl2 : IsClosed ({mark 0, leaf 0 2} : Set Point) := by
    rw [← isOpen_compl_iff]
    refine ⟨fun m hm ↦ ?_, fun _ ↦ ⟨0, fun x hx hmem ↦ ?_⟩⟩
    · rcases m with _ | m
      · exact False.elim (hm (mem_insert _ _))
      · intro x hx hmem
        rcases hmem with rfl | rfl <;> exact Nat.not_succ_le_zero m hx
    · rcases hmem with rfl | rfl
      · exact hx
      · change (2 = (0 : Fin 3) ∧ 0 ≤ 0) ∨ (2 = (1 : Fin 3) ∧ 0 ≤ (0 : ℕ).unpair.1) at hx
        rcases hx with ⟨h, _⟩ | ⟨h, _⟩ <;> cases h
  have hdisj : Disjoint ({apex} : Set Point) {mark 0, leaf 0 2} := by
    rw [disjoint_singleton_left]
    simp only [Fin.isValue, mem_insert_iff, reduceCtorEq, mem_singleton_iff, or_self,
        not_false_eq_true]
  obtain ⟨U, V, hU, hV, h1U, h2V, hUV⟩ := normal_separation hcl1 hcl2 hdisj
  obtain ⟨n, hn⟩ := hU.2 (h1U rfl)
  have htailV : tail 0 ⊆ V := hV.1 0 (h2V (mem_insert _ _))
  exact disjoint_left.1 hUV (hn (Or.inl ⟨rfl, le_rfl⟩))
    (htailV (show leaf n 0 ∈ tail 0 from Nat.zero_le n))

/-- `TorsionHomeoNonCompactOpenSpace.Point` is not path connected. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace Point := by
  intro hp
  obtain ⟨γ⟩ := hp.joined apex (mark 0)
  let A : Set unitInterval := γ ⁻¹' {apex}
  have hcl_apex : IsClosed ({apex} : Set Point) := by
    rw [← isOpen_compl_iff]
    have heq : ({apex}ᶜ : Set Point) = tail 0 := by
      ext x; cases x <;> simp [tail]
    rw [heq]
    exact isOpen_tail 0
  have hAcl : IsClosed A := hcl_apex.preimage γ.continuous
  have hAne : A.Nonempty := ⟨0, γ.source⟩
  let t₀ : unitInterval := sSup A
  have ht₀A : t₀ ∈ A := hAcl.csSup_mem hAne (OrderTop.bddAbove A)
  have ht₀_lt : (t₀ : ℝ) < 1 := by
    have hne : t₀ ≠ 1 := fun h ↦ by
      have : γ 1 = apex := h ▸ ht₀A
      rw [γ.target] at this
      cases this
    exact lt_of_le_of_ne t₀.property.2 (fun h ↦ hne (Subtype.ext h))
  have hopen0 : IsOpen (γ ⁻¹' hood 0) := (isOpen_hood 0).preimage γ.continuous
  have ht₀0 : t₀ ∈ γ ⁻¹' hood 0 := by
    change γ t₀ ∈ hood 0
    rw [show γ t₀ = apex from ht₀A]
    trivial
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hopen0 t₀ ht₀0
  let t₁ : unitInterval := ⟨min 1 ((t₀ : ℝ) + ε / 2),
    ⟨le_min zero_le_one (by linarith [t₀.property.1]), min_le_left _ _⟩⟩
  have ht₀_lt₁ : t₀ < t₁ := by
    change (t₀ : ℝ) < min 1 ((t₀ : ℝ) + ε / 2)
    exact lt_min ht₀_lt (by linarith)
  have hIoc_sub : Ioc t₀ t₁ ⊆ γ ⁻¹' hood 0 := fun t ht ↦ by
    apply hball
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq,
      abs_of_pos (sub_pos.2 (show (t₀ : ℝ) < (t : ℝ) from ht.1))]
    have hle : (t : ℝ) ≤ (t₀ : ℝ) + ε / 2 :=
      (show (t : ℝ) ≤ (t₁ : ℝ) from ht.2).trans (min_le_right _ _)
    linarith
  have hIoc_ne_apex : ∀ t ∈ Ioc t₀ t₁, γ t ≠ apex := fun t ht h ↦
    not_le_of_gt ht.1 (le_csSup (OrderTop.bddAbove A) h)
  have ht₁_mem : t₁ ∈ Ioc t₀ t₁ := ⟨ht₀_lt₁, le_rfl⟩
  have hγt₁_hood : γ t₁ ∈ hood 0 := hIoc_sub ht₁_mem
  have hγt₁_ne : γ t₁ ≠ apex := hIoc_ne_apex t₁ ht₁_mem
  rcases hγt₁ : γ t₁ with _ | m | ⟨j, c⟩
  · exact hγt₁_ne hγt₁
  · rw [hγt₁] at hγt₁_hood
    exact False.elim hγt₁_hood
  · have hconst : ∀ t ∈ Ioc t₀ t₁, γ t = leaf j c := by
      have hconn : IsPreconnected (Ioc t₀ t₁) := isPreconnected_Ioc
      let U : Set unitInterval := γ ⁻¹' {leaf j c}
      let V : Set unitInterval := γ ⁻¹' (hood 0 \ {leaf j c})
      have hUo : IsOpen U := (isOpen_leaf j c).preimage γ.continuous
      have hVo : IsOpen V := by
        have hopen_diff : IsOpen (hood 0 \ {leaf j c}) := by
          refine ⟨fun m hm ↦ False.elim hm.1, fun _ ↦ ⟨j + 1, fun x hx ↦
            ⟨hood_anti (Nat.zero_le _) hx, fun hxeq ↦ ?_⟩⟩⟩
          subst hxeq
          change (c = 0 ∧ j + 1 ≤ j) ∨ (c = 1 ∧ j + 1 ≤ j.unpair.1) at hx
          have := Nat.unpair_left_le j
          omega
        exact hopen_diff.preimage γ.continuous
      intro t ht
      by_contra hne
      have hcov : Ioc t₀ t₁ ⊆ U ∪ V := fun s hs ↦ by
        by_cases h : γ s = leaf j c
        · exact Or.inl h
        · exact Or.inr ⟨hIoc_sub hs, h⟩
      obtain ⟨s, _, hsU, _, hsV⟩ := hconn U V hUo hVo hcov ⟨t₁, ht₁_mem, hγt₁⟩
        ⟨t, ht, hIoc_sub ht, hne⟩
      exact hsV hsU
    have hopenj : IsOpen (γ ⁻¹' hood (j + 1)) := (isOpen_hood (j + 1)).preimage γ.continuous
    have ht₀j : t₀ ∈ γ ⁻¹' hood (j + 1) := by
      change γ t₀ ∈ hood (j + 1)
      rw [show γ t₀ = apex from ht₀A]
      trivial
    obtain ⟨δ, hδ, hballj⟩ := Metric.isOpen_iff.1 hopenj t₀ ht₀j
    let s : unitInterval := ⟨min (t₁ : ℝ) ((t₀ : ℝ) + δ / 2),
      ⟨le_min t₁.property.1 (by linarith [t₀.property.1]), (min_le_left _ _).trans t₁.property.2⟩⟩
    have hs_mem : s ∈ Ioc t₀ t₁ := ⟨lt_min ht₀_lt₁ (by linarith), min_le_left _ _⟩
    have hs_hood : γ s ∈ hood (j + 1) := by
      apply hballj
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq,
        abs_of_pos (sub_pos.2 (show (t₀ : ℝ) < (s : ℝ) from hs_mem.1))]
      have hle : (s : ℝ) ≤ (t₀ : ℝ) + δ / 2 := min_le_right _ _
      linarith
    rw [hconst s hs_mem] at hs_hood
    change (c = 0 ∧ j + 1 ≤ j) ∨ (c = 1 ∧ j + 1 ≤ j.unpair.1) at hs_hood
    have := Nat.unpair_left_le j
    omega

/-- `TorsionHomeoNonCompactOpenSpace.Point` is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace Point := by
  intro hs
  have hpp : Preperfect (range mark) := by
    rintro _ ⟨m, rfl⟩
    rw [accPt_iff_nhds]
    intro U hU
    obtain ⟨V, hVU, hVo, hmV⟩ := mem_nhds_iff.1 hU
    exact ⟨mark (m + 1), ⟨hVU (hVo.1 m hmV (Nat.le_succ m)), m + 1, rfl⟩, by simp⟩
  have hempty := hs.eq_empty_of_preperfect (range mark) hpp
  exact (range_nonempty mark).ne_empty hempty

/-- `TorsionHomeoNonCompactOpenSpace.Point` is not semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace Point := by
  intro hsr
  obtain ⟨U, hUreg, hmU, hUsub⟩ :=
    hsr.isTopologicalBasis.exists_subset_of_mem_open
      (by change 0 ≤ 0; exact le_rfl : mark 0 ∈ tail 0) (isOpen_tail 0)
  have hUo : IsOpen U := hsr.isTopologicalBasis.isOpen hUreg
  have htailU : tail 0 ⊆ U := hUo.1 0 hmU
  have hhood_cl : hood 0 ⊆ closure U := by
    intro x hx
    cases x with
    | apex =>
      rw [mem_closure_iff]
      intro V hV hapex
      obtain ⟨n, hn⟩ := hV.2 hapex
      exact ⟨leaf n 0, hn (Or.inl ⟨rfl, le_rfl⟩), htailU (Nat.zero_le n)⟩
    | mark m => exact subset_closure (htailU (Nat.zero_le m))
    | leaf j t => exact subset_closure (htailU (Nat.zero_le j))
  have hapexU : apex ∈ U := by
    rw [← hUreg]
    exact interior_maximal hhood_cl (isOpen_hood 0) trivial
  exact hUsub hapexU

/-- `TorsionHomeoNonCompactOpenSpace.Point` is not ultraconnected. -/
theorem not_ultraconnectedSpace : ¬UltraconnectedSpace Point := by
  intro hu
  have hcl1 : IsClosed ({apex} : Set Point) := by
    rw [← isOpen_compl_iff]
    have heq : ({apex}ᶜ : Set Point) = tail 0 := by
      ext x; cases x <;> simp [tail]
    rw [heq]
    exact isOpen_tail 0
  have hcl2 : IsClosed ({mark 0, leaf 0 2} : Set Point) := by
    rw [← isOpen_compl_iff]
    refine ⟨fun m hm ↦ ?_, fun _ ↦ ⟨0, fun x hx hmem ↦ ?_⟩⟩
    · rcases m with _ | m
      · exact False.elim (hm (mem_insert _ _))
      · intro x hx hmem
        rcases hmem with rfl | rfl <;> exact Nat.not_succ_le_zero m hx
    · rcases hmem with rfl | rfl
      · exact hx
      · change (2 = (0 : Fin 3) ∧ 0 ≤ 0) ∨ (2 = (1 : Fin 3) ∧ 0 ≤ (0 : ℕ).unpair.1) at hx
        rcases hx with ⟨h, _⟩ | ⟨h, _⟩ <;> cases h
  obtain ⟨x, hx1, hx2⟩ := hu.closure_inter_closure_nonempty apex (leaf 0 2)
  rw [hcl1.closure_eq, mem_singleton_iff] at hx1
  subst hx1
  have hsub : closure ({leaf 0 2} : Set Point) ⊆ {mark 0, leaf 0 2} :=
    closure_minimal (singleton_subset_iff.2 (Or.inr rfl)) hcl2
  have := hsub hx2
  simp only [Fin.isValue, mem_insert_iff, reduceCtorEq, mem_singleton_iff, or_self] at this

end TorsionHomeoNonCompactOpenSpaceClosures

/-! ## 2. `MixedRay` -/

namespace MixedRayClosures

open TopologyByExample.MixedRay

private theorem isOpen_ofReal_Ioo {a b : ℝ} (h : b ≤ 0 ∨ a < 0) :
    IsOpen (ofReal '' Ioo a b) := by
  refine ⟨?_, fun x y hx hxy hy ↦ ?_⟩
  · simpa only [Equiv.preimage_image] using (isOpen_Ioo : IsOpen (Ioo a b))
  · rw [ofReal.injective.mem_set_image] at hy ⊢
    rcases h with hb | ha
    · linarith [hy.2]
    · exact ⟨ha.trans_le hx, hxy.trans_lt hy.2⟩

private theorem isOpen_ofReal_Iio (b : ℝ) : IsOpen (ofReal '' Iio b) := by
  refine ⟨?_, fun x y _ hxy hy ↦ ?_⟩
  · simpa only [Equiv.preimage_image] using (isOpen_Iio : IsOpen (Iio b))
  · rw [ofReal.injective.mem_set_image] at hy ⊢
    exact hxy.trans_lt hy

private theorem isOpen_ofReal_Ioi {a : ℝ} (ha : a < 0) : IsOpen (ofReal '' Ioi a) := by
  refine ⟨?_, fun x y hx _ _ ↦ ?_⟩
  · simpa only [Equiv.preimage_image] using (isOpen_Ioi : IsOpen (Ioi a))
  · rw [ofReal.injective.mem_set_image]
    exact ha.trans_le hx

private theorem specializes_nonneg {x y : ℝ} (hx : 0 ≤ x) (hxy : x ≤ y) :
    ofReal x ⤳ ofReal y :=
  specializes_iff_forall_open.2 fun _ hU hy ↦ hU.2 hx hxy hy

/-- `MixedRay` has cardinality `𝔠`. -/
theorem mk_eq_continuum : #MixedRay = 𝔠 := by
  rw [← Cardinal.mk_real]
  exact Cardinal.mk_congr ofReal.symm

/-- `MixedRay` is second countable. -/
theorem secondCountableTopology : SecondCountableTopology MixedRay := by
  let B : Set (Set MixedRay) :=
    range (fun p : {q : ℚ × ℚ // (q.2 : ℝ) ≤ 0 ∨ (q.1 : ℝ) < 0} ↦
      ofReal '' Ioo (p.val.1 : ℝ) (p.val.2 : ℝ))
  have hBc : B.Countable := countable_range _
  have hBo : ∀ s ∈ B, IsOpen s := by
    rintro _ ⟨⟨⟨a, b⟩, h⟩, rfl⟩
    exact isOpen_ofReal_Ioo h
  have hB : IsTopologicalBasis B := isTopologicalBasis_of_isOpen_of_nhds hBo fun p U hpU hU ↦ by
    set x : ℝ := ofReal.symm p
    have hxU : x ∈ ofReal ⁻¹' U := by simpa [x] using hpU
    by_cases hx : x < 0
    · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU.1 x hxU
      obtain ⟨a, ha1, ha2⟩ := exists_rat_btwn (show max (x - ε) (x - 1) < x by
        exact max_lt (by linarith) (by linarith))
      obtain ⟨b, hb1, hb2⟩ := exists_rat_btwn (show x < min (x + ε) 0 by
        exact lt_min (by linarith) hx)
      refine ⟨ofReal '' Ioo (a : ℝ) (b : ℝ),
        ⟨⟨(a, b), Or.inl (hb2.le.trans (min_le_right _ _))⟩, rfl⟩,
        ⟨x, ⟨ha2, hb1⟩, ofReal.apply_symm_apply p⟩, ?_⟩
      rintro _ ⟨y, ⟨hya, hyb⟩, rfl⟩
      exact hball (show y ∈ Metric.ball x ε by
        rw [Metric.mem_ball, Real.dist_eq, abs_lt]
        constructor <;> linarith [le_max_left (x - ε) (x - 1), min_le_left (x + ε) 0])
    · push Not at hx
      have h0U : (0 : ℝ) ∈ ofReal ⁻¹' U := hU.2 le_rfl hx hxU
      obtain ⟨ε₀, hε₀, hball₀⟩ := Metric.isOpen_iff.1 hU.1 0 h0U
      obtain ⟨ε₁, hε₁, hball₁⟩ := Metric.isOpen_iff.1 hU.1 x hxU
      obtain ⟨a, ha1, ha2⟩ := exists_rat_btwn (show -ε₀ < 0 by linarith)
      obtain ⟨b, hb1, hb2⟩ := exists_rat_btwn (show x < x + ε₁ by linarith)
      refine ⟨ofReal '' Ioo (a : ℝ) (b : ℝ),
        ⟨⟨(a, b), Or.inr ha2⟩, rfl⟩,
        ⟨x, ⟨ha2.trans_le hx, hb1⟩, ofReal.apply_symm_apply p⟩, ?_⟩
      rintro _ ⟨y, ⟨hya, hyb⟩, rfl⟩
      by_cases hy0 : y < 0
      · exact hball₀ (show y ∈ Metric.ball 0 ε₀ by
          rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_lt]
          constructor <;> linarith)
      · push Not at hy0
        have hb' : (x + (b : ℝ)) / 2 ∈ ofReal ⁻¹' U := hball₁ (by
          rw [Metric.mem_ball, Real.dist_eq, abs_lt]
          constructor <;> linarith)
        by_cases hyx : y ≤ (x + (b : ℝ)) / 2
        · exact hU.2 hy0 hyx hb'
        · exact hball₁ (show y ∈ Metric.ball x ε₁ by
            rw [Metric.mem_ball, Real.dist_eq, abs_lt]
            constructor <;> linarith)
  exact ⟨⟨B, hBc, hB.eq_generateFrom⟩⟩

/-- `MixedRay` is σ-compact. -/
theorem sigmaCompactSpace : SigmaCompactSpace MixedRay := by
  refine ⟨⟨fun n : ℕ ↦ ofReal '' Icc (-(n : ℝ)) (n : ℝ),
    fun n ↦ isCompact_Icc.image continuous_ofReal, ?_⟩⟩
  refine eq_univ_of_forall fun p ↦ ?_
  obtain ⟨n, hn⟩ := exists_nat_gt |ofReal.symm p|
  refine mem_iUnion.2 ⟨n, ofReal.symm p, ?_, ofReal.apply_symm_apply p⟩
  have h := abs_lt.1 hn
  exact ⟨h.1.le, h.2.le⟩

/-- `MixedRay` is locally compact. -/
theorem locallyCompactSpace : LocallyCompactSpace MixedRay := by
  refine ⟨fun p U hU ↦ ?_⟩
  obtain ⟨V, hVU, hVo, hpV⟩ := mem_nhds_iff.1 hU
  set x : ℝ := ofReal.symm p
  have hxV : x ∈ ofReal ⁻¹' V := by simpa [x] using hpV
  by_cases hx : x < 0
  · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hVo.1 x hxV
    set δ := min (ε / 2) (-x / 2)
    have hδ : 0 < δ := lt_min (by linarith) (by linarith)
    refine ⟨ofReal '' Icc (x - δ) (x + δ), ?_, ?_, isCompact_Icc.image continuous_ofReal⟩
    · refine mem_nhds_iff.2 ⟨ofReal '' Ioo (x - δ) (x + δ),
        image_mono Ioo_subset_Icc_self,
        isOpen_ofReal_Ioo (Or.inl (by linarith [min_le_right (ε / 2) (-x / 2)])),
        ⟨x, ⟨by linarith, by linarith⟩, ofReal.apply_symm_apply p⟩⟩
    · rintro _ ⟨y, ⟨hy1, hy2⟩, rfl⟩
      exact hVU (hball (show y ∈ Metric.ball x ε by
        rw [Metric.mem_ball, Real.dist_eq, abs_lt]
        have hδε : δ ≤ ε / 2 := min_le_left _ _
        constructor <;> linarith))
  · push Not at hx
    have h0V : (0 : ℝ) ∈ ofReal ⁻¹' V := hVo.2 le_rfl hx hxV
    obtain ⟨ε₀, hε₀, hball₀⟩ := Metric.isOpen_iff.1 hVo.1 0 h0V
    obtain ⟨ε₁, hε₁, hball₁⟩ := Metric.isOpen_iff.1 hVo.1 x hxV
    refine ⟨ofReal '' Icc (-(ε₀ / 2)) (x + ε₁ / 2),
      ?_, ?_, isCompact_Icc.image continuous_ofReal⟩
    · refine mem_nhds_iff.2 ⟨ofReal '' Ioo (-(ε₀ / 2)) (x + ε₁ / 2),
        image_mono Ioo_subset_Icc_self,
        isOpen_ofReal_Ioo (Or.inr (by linarith)),
        ⟨x, ⟨by linarith, by linarith⟩, ofReal.apply_symm_apply p⟩⟩
    · rintro _ ⟨y, ⟨hy1, hy2⟩, rfl⟩
      apply hVU
      by_cases hy0 : y < 0
      · exact hball₀ (show y ∈ Metric.ball 0 ε₀ by
          rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_lt]
          constructor <;> linarith)
      · push Not at hy0
        have hx' : x + ε₁ / 2 ∈ ofReal ⁻¹' V := hball₁ (by
          rw [Metric.mem_ball, Real.dist_eq, abs_lt]
          constructor <;> linarith)
        exact hVo.2 hy0 hy2 hx'

/-- `MixedRay` is not anticompact. -/
theorem not_anticompactSpace : ¬AnticompactSpace MixedRay := by
  intro ha
  have hfin : (ofReal '' Icc (0 : ℝ) 1).Finite :=
    ha.finite_of_isCompact _ (isCompact_Icc.image continuous_ofReal)
  have hinf : (Icc (0 : ℝ) 1).Infinite := Set.Icc_infinite (by norm_num)
  exact hinf (hfin.of_finite_image ofReal.injective.injOn)

/-- `MixedRay` is not locally relatively compact. -/
theorem not_locallyRelativelyCompactSpace : ¬LocallyRelativelyCompactSpace MixedRay := by
  intro h
  obtain ⟨U, hUo, h0U, hcl⟩ := h.exists_isOpen_isCompact_closure (ofReal 0)
  have hsub : ofReal '' Ici (0 : ℝ) ⊆ closure U := by
    rintro _ ⟨y, hy, rfl⟩
    exact closure_mono (singleton_subset_iff.2 h0U) (specializes_nonneg le_rfl hy).mem_closure
  have hclosed : IsClosed (ofReal '' Ici (0 : ℝ)) := by
    rw [← isOpen_compl_iff]
    have heq : (ofReal '' Ici (0 : ℝ))ᶜ = ofReal '' Iio (0 : ℝ) := by
      ext p
      simp only [mem_compl_iff, mem_image, mem_Ici, mem_Iio]
      constructor
      · intro hp
        exact ⟨ofReal.symm p,
          lt_of_not_ge fun h0 ↦ hp ⟨ofReal.symm p, h0, ofReal.apply_symm_apply p⟩,
          ofReal.apply_symm_apply p⟩
      · rintro ⟨y, hy, rfl⟩ ⟨z, hz, hzy⟩
        have := ofReal.injective hzy
        linarith
    rw [heq]
    exact isOpen_ofReal_Iio 0
  have hcomp : IsCompact (ofReal '' Ici (0 : ℝ)) := hcl.of_isClosed_subset hclosed hsub
  obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover (fun n : ℕ ↦ ofReal '' Iio (n : ℝ))
    (fun n ↦ isOpen_ofReal_Iio n) (fun _ ⟨y, _, hy⟩ ↦ by
      obtain ⟨n, hn⟩ := exists_nat_gt y
      exact mem_iUnion.2 ⟨n, y, hn, hy⟩)
  let M := t.sup id
  obtain ⟨n, hnt, y, hyn, hyM⟩ := mem_iUnion₂.1 (ht ⟨(M : ℝ), Nat.cast_nonneg M, rfl⟩)
  have hyeq : y = M := ofReal.injective hyM
  subst hyeq
  have hle : n ≤ M := Finset.le_sup (f := id) hnt
  exact not_lt_of_ge (show (n : ℝ) ≤ M by exact_mod_cast hle) hyn

/-- Every compact saturated subset of `MixedRay` is Euclidean-compact. -/
private theorem isCompact_preimage_of_isCompact_isSaturated {K : Set MixedRay}
    (hKc : IsCompact K) (hKs : IsSaturated K) : IsCompact (ofReal ⁻¹' K) := by
  -- Bounded above by `Iio n` and below by `Ioi (-n)`
  obtain ⟨t₁, ht₁⟩ := hKc.elim_finite_subcover (fun n : ℕ ↦ ofReal '' Iio (n : ℝ))
    (fun n ↦ isOpen_ofReal_Iio n) (fun p _ ↦ by
      obtain ⟨n, hn⟩ := exists_nat_gt (ofReal.symm p)
      exact mem_iUnion.2 ⟨n, ofReal.symm p, hn, ofReal.apply_symm_apply p⟩)
  obtain ⟨t₂, ht₂⟩ := hKc.elim_finite_subcover (fun n : ℕ ↦ ofReal '' Ioi (-(n : ℝ) - 1))
    (fun n ↦ isOpen_ofReal_Ioi (by linarith [Nat.cast_nonneg (α := ℝ) n])) (fun p _ ↦ by
      obtain ⟨n, hn⟩ := exists_nat_gt (-(ofReal.symm p))
      exact mem_iUnion.2 ⟨n, ofReal.symm p, by change -(n : ℝ) - 1 < ofReal.symm p; linarith,
        ofReal.apply_symm_apply p⟩)
  let M₁ : ℝ := (t₁.sup id : ℕ)
  let M₂ : ℝ := -(t₂.sup id : ℕ) - 1
  have hsub : ofReal ⁻¹' K ⊆ Icc M₂ M₁ := fun x hx ↦ by
    constructor
    · obtain ⟨n, hnt, y, hyn, hyx⟩ := mem_iUnion₂.1 (ht₂ hx)
      have hyeq : y = x := ofReal.injective hyx
      subst hyeq
      have hle : (n : ℝ) ≤ (t₂.sup id : ℕ) := by exact_mod_cast Finset.le_sup (f := id) hnt
      dsimp only [M₂]
      linarith [show -(n : ℝ) - 1 < y from hyn]
    · obtain ⟨n, hnt, y, hyn, hyx⟩ := mem_iUnion₂.1 (ht₁ hx)
      have hyeq : y = x := ofReal.injective hyx
      subst hyeq
      have hle : (n : ℝ) ≤ (t₁.sup id : ℕ) := by exact_mod_cast Finset.le_sup (f := id) hnt
      dsimp only [M₁]
      linarith [show y < (n : ℝ) from hyn]
  have hcl : IsClosed (ofReal ⁻¹' K) := by
    rw [← isOpen_compl_iff, Metric.isOpen_iff]
    intro x hx
    change ofReal x ∉ K at hx
    by_cases hx0 : x < 0
    · -- Separate `x < 0` from each `y ∈ K`
      have hsep : ∀ p ∈ K, ∃ U V : Set MixedRay, IsOpen U ∧ IsOpen V ∧
          ofReal x ∈ U ∧ p ∈ V ∧ Disjoint U V := fun p hp ↦ by
        set y := ofReal.symm p
        have hxy : x ≠ y := fun h ↦ hx (by simpa only [h, Equiv.apply_symm_apply, y] using hp)
        rcases lt_or_gt_of_ne hxy with hlt | hgt
        · let m := (x + min y 0) / 2
          have hxm : x < m := by dsimp only [m]; linarith [lt_min hlt hx0]
          have hm0 : m < 0 := by dsimp only [m]; linarith [min_le_right y 0]
          have hmy : m < y := by dsimp only [m]; linarith [min_le_left y 0]
          refine ⟨ofReal '' Iio m, ofReal '' Ioi m, isOpen_ofReal_Iio m,
            isOpen_ofReal_Ioi hm0, ⟨x, hxm, rfl⟩,
            ⟨y, hmy, ofReal.apply_symm_apply p⟩, ?_⟩
          rw [disjoint_image_iff ofReal.injective]
          exact disjoint_left.2 fun z hz1 hz2 ↦ not_lt_of_gt hz1 hz2
        · let m := (x + y) / 2
          refine ⟨ofReal '' Ioo m 0, ofReal '' Iio m, isOpen_ofReal_Ioo (Or.inl le_rfl),
            isOpen_ofReal_Iio m, ⟨x, ⟨by dsimp only [m]; linarith, hx0⟩, rfl⟩,
            ⟨y, by change y < (x + y) / 2; linarith, ofReal.apply_symm_apply p⟩, ?_⟩
          rw [disjoint_image_iff ofReal.injective]
          exact disjoint_left.2 fun z hz1 hz2 ↦ not_lt_of_gt hz1.1 hz2
      choose U V hUo hVo hxU hpV hUV using fun p : K ↦ hsep p.val p.property
      obtain ⟨t, ht⟩ := hKc.elim_finite_subcover V hVo fun p hp ↦
        mem_iUnion.2 ⟨⟨p, hp⟩, hpV ⟨p, hp⟩⟩
      let W : Set MixedRay := ⋂ i ∈ t, U i
      have hWo : IsOpen W := isOpen_biInter_finset fun i _ ↦ hUo i
      have hxW : ofReal x ∈ W := mem_iInter₂.2 fun i _ ↦ hxU i
      have hWdisj : Disjoint W K := disjoint_left.2 fun p hpW hpK ↦ by
        obtain ⟨i, hit, hpVi⟩ := mem_iUnion₂.1 (ht hpK)
        exact disjoint_left.1 (hUV i) (mem_iInter₂.1 hpW i hit) hpVi
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hWo.1 x hxW
      exact ⟨ε, hε, fun y hy hyK ↦ disjoint_left.1 hWdisj (hball hy) hyK⟩
    · push Not at hx0
      -- Since `K` is saturated and `ofReal x ∉ K`, no `y ≥ x` lies in `ofReal ⁻¹' K`.
      have hlt : ∀ p ∈ K, ofReal.symm p < x := fun p hp ↦ by
        by_contra hge
        push Not at hge
        have hspec : SpecLE p (ofReal x) :=
          specLE_iff_specializes.2 (by simpa using specializes_nonneg hx0 hge)
        exact hx (isSaturated_iff_forall_specLE.1 hKs p hp (ofReal x) hspec)
      let ι := {r : ℝ // r < x}
      obtain ⟨t, ht⟩ := hKc.elim_finite_subcover (fun r : ι ↦ ofReal '' Iio r.val)
        (fun r ↦ isOpen_ofReal_Iio r.val) (fun p hp ↦ by
          let r := (ofReal.symm p + x) / 2
          exact mem_iUnion.2 ⟨⟨r, by dsimp only [r]; linarith [hlt p hp]⟩, ofReal.symm p,
            by change ofReal.symm p < (ofReal.symm p + x) / 2; linarith [hlt p hp],
            ofReal.apply_symm_apply p⟩)
      rcases t.eq_empty_or_nonempty with rfl | htne
      · refine ⟨1, one_pos, fun y _ hyK ↦ ?_⟩
        have hmem := ht hyK
        simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty] at hmem
        exact hmem
      · let r₀ : ℝ := t.sup' htne (fun r : ι ↦ r.val)
        have hr₀_lt : r₀ < x := (Finset.sup'_lt_iff htne).2 fun r _ ↦ r.property
        refine ⟨x - r₀, sub_pos.2 hr₀_lt, fun y hy hyK ↦ ?_⟩
        obtain ⟨r, hrt, z, hzr, hzy⟩ := mem_iUnion₂.1 (ht hyK)
        have hzeq : z = y := ofReal.injective hzy
        subst hzeq
        have hle : r.val ≤ r₀ := Finset.le_sup' (fun r : ι ↦ r.val) hrt
        rw [Metric.mem_ball, Real.dist_eq, abs_lt] at hy
        linarith [show z < r.val from hzr]
  exact isCompact_Icc.of_isClosed_subset hcl hsub

/-- `MixedRay` is coherent. -/
theorem coherentSpace : CoherentSpace MixedRay where
  isCompact_inter K₁ K₂ hK₁c hK₁s hK₂c hK₂s := by
    have h1 := isCompact_preimage_of_isCompact_isSaturated hK₁c hK₁s
    have h2 := isCompact_preimage_of_isCompact_isSaturated hK₂c hK₂s
    have h12 : IsCompact (ofReal ⁻¹' (K₁ ∩ K₂)) := h1.inter h2
    have himg : ofReal '' (ofReal ⁻¹' (K₁ ∩ K₂)) = K₁ ∩ K₂ :=
      Equiv.image_preimage ofReal (K₁ ∩ K₂)
    rw [← himg]
    exact h12.image continuous_ofReal

/-- `MixedRay` is not limit point compact. -/
theorem not_limitPointCompact : ¬(∀ s : Set MixedRay, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  let s : Set MixedRay := range (fun n : ℕ ↦ ofReal (-(n : ℝ) - 1))
  have hsinf : s.Infinite := Set.infinite_range_of_injective fun m n heq ↦ by
    have h1 := ofReal.injective heq
    have h2 : (m : ℝ) = (n : ℝ) := by linarith
    exact_mod_cast h2
  obtain ⟨p, hp⟩ := h s hsinf
  set x := ofReal.symm p
  by_cases hx : x < 0
  · let U : Set MixedRay := ofReal '' Ioo (x - 1 / 2) (min (x + 1 / 2) 0)
    have hUo : IsOpen U := isOpen_ofReal_Ioo (Or.inl (min_le_right _ _))
    have hpU : p ∈ U := ⟨x, ⟨by linarith, lt_min (by linarith) hx⟩, ofReal.apply_symm_apply p⟩
    obtain ⟨q, ⟨⟨y, ⟨hy1, hy2⟩, rfl⟩, ⟨n, hn⟩⟩, hqp⟩ :=
      accPt_iff_nhds.1 hp U (hUo.mem_nhds hpU)
    have hyeq : y = -(n : ℝ) - 1 := (ofReal.injective hn).symm
    subst hyeq
    have hneq : x ≠ -(n : ℝ) - 1 := fun h ↦ hqp (by rw [← h, ofReal.apply_symm_apply])
    -- Pick a smaller open interval avoiding `-(n : ℝ) - 1`
    let δ := min (1 / 2) (|x - (-(n : ℝ) - 1)| / 2)
    have hδ : 0 < δ := lt_min (by norm_num) (half_pos (abs_pos.2 (sub_ne_zero.2 hneq)))
    let V : Set MixedRay := ofReal '' Ioo (x - δ) (min (x + δ) 0)
    have hVo : IsOpen V := isOpen_ofReal_Ioo (Or.inl (min_le_right _ _))
    have hpV : p ∈ V := ⟨x, ⟨by linarith, lt_min (by linarith) hx⟩, ofReal.apply_symm_apply p⟩
    obtain ⟨q', ⟨⟨z, ⟨hz1, hz2⟩, rfl⟩, ⟨m, hm⟩⟩, hq'p⟩ :=
      accPt_iff_nhds.1 hp V (hVo.mem_nhds hpV)
    have hzeq : z = -(m : ℝ) - 1 := (ofReal.injective hm).symm
    subst hzeq
    have hlt1 : (-(n : ℝ) - 1) < x + 1 / 2 := hy2.trans_le (min_le_left _ _)
    have hlt2 : (-(m : ℝ) - 1) < x + δ := hz2.trans_le (min_le_left _ _)
    have hδ1 : δ ≤ 1 / 2 := min_le_left _ _
    have hmn : m = n := by
      have habs : |((m : ℝ) - (n : ℝ))| < 1 := by
        rw [abs_lt]
        constructor <;> linarith
      have habs' : |(m : ℤ) - (n : ℤ)| < 1 := by exact_mod_cast habs
      rw [abs_lt] at habs'
      omega
    subst hmn
    have hδ2 : δ ≤ |x - (-(m : ℝ) - 1)| / 2 := min_le_right _ _
    have hdiff : |x - (-(m : ℝ) - 1)| < δ := by
      rw [abs_lt]
      constructor <;> linarith
    linarith
  · push Not at hx
    let U : Set MixedRay := ofReal '' Ioi (-1 / 2 : ℝ)
    have hUo : IsOpen U := isOpen_ofReal_Ioi (by norm_num)
    have hpU : p ∈ U := ⟨x, by change (-1 / 2 : ℝ) < x; linarith, ofReal.apply_symm_apply p⟩
    obtain ⟨q, ⟨⟨y, hy, rfl⟩, ⟨n, hn⟩⟩, _⟩ :=
      accPt_iff_nhds.1 hp U (hUo.mem_nhds hpU)
    have hyeq : y = -(n : ℝ) - 1 := (ofReal.injective hn).symm
    subst hyeq
    have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    linarith [show (-1 / 2 : ℝ) < -(n : ℝ) - 1 from hy]

/-- `MixedRay` is not pseudocompact. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace MixedRay := by
  intro hp
  let f : C(MixedRay, ℝ) :=
    ⟨fun p ↦ min (ofReal.symm p) 0, by
      rw [continuous_def]
      intro U hU
      refine ⟨?_, fun x y hx _ hy ↦ ?_⟩
      · exact hU.preimage (continuous_id.min continuous_const)
      · have hx0 : min x 0 = 0 := min_eq_right hx
        have hy0 : min y 0 = 0 := min_eq_right (hx.trans (by assumption))
        simpa only [mem_preimage, Equiv.symm_apply_apply, hx0, hy0] using hy⟩
  obtain ⟨_, ⟨C, hC⟩⟩ := hp.bddAbove_and_bddBelow_range f
  obtain ⟨n, hn⟩ := exists_nat_gt (-C)
  have hmem : C ≤ f (ofReal (-(n : ℝ))) := hC ⟨ofReal (-(n : ℝ)), rfl⟩
  have hmin : min (-(n : ℝ)) 0 = -(n : ℝ) := min_eq_left (neg_nonpos.2 (Nat.cast_nonneg n))
  change C ≤ min (-(n : ℝ)) 0 at hmem
  rw [hmin] at hmem
  linarith

/-- `MixedRay` is of second category. -/
theorem not_isMeagre_univ : ¬IsMeagre (univ : Set MixedRay) := by
  let f : Iio (0 : ℝ) → MixedRay := fun x ↦ ofReal x.val
  have hf : IsOpenEmbedding f := by
    refine IsOpenEmbedding.of_continuous_injective_isOpenMap
      (continuous_ofReal.comp continuous_subtypeVal)
      (ofReal.injective.comp Subtype.val_injective) fun U hU ↦ ?_
    obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.1 hU
    have heq : f '' (Subtype.val ⁻¹' V) = ofReal '' (V ∩ Iio 0) := by
      ext p
      simp only [f, mem_image, mem_preimage, mem_inter_iff, Subtype.exists]
      constructor
      · rintro ⟨x, hx0, hxV, rfl⟩
        exact ⟨x, ⟨hxV, hx0⟩, rfl⟩
      · rintro ⟨x, ⟨hxV, hx0⟩, rfl⟩
        exact ⟨x, hx0, hxV, rfl⟩
    rw [heq]
    refine ⟨?_, fun x y hx hxy hy ↦ ?_⟩
    · simpa only [Equiv.preimage_image] using hVo.inter isOpen_Iio
    · rw [ofReal.injective.mem_set_image] at hy
      have : y < 0 := hy.2
      linarith
  have _ : BaireSpace (Iio (0 : ℝ)) := isOpen_Iio.baireSpace
  have _ : Nonempty (Iio (0 : ℝ)) := ⟨⟨-1, by norm_num⟩⟩
  exact not_isMeagre_univ_of_isOpenEmbedding hf not_isMeagre_univ_of_baireSpace

/-- `MixedRay` is not semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace MixedRay := by
  intro hsr
  have hopen : IsOpen (ofReal '' Iio (1 : ℝ)) := isOpen_ofReal_Iio 1
  obtain ⟨U, hUreg, h0U, hUsub⟩ :=
    hsr.isTopologicalBasis.exists_subset_of_mem_open
      (show ofReal 0 ∈ ofReal '' Iio (1 : ℝ) from ⟨0, by norm_num, rfl⟩) hopen
  have hUo : IsOpen U := hsr.isTopologicalBasis.isOpen hUreg
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hUo.1 0 h0U
  have hsub : ofReal '' Ioi (-ε) ⊆ closure U := by
    rintro _ ⟨y, hy, rfl⟩
    by_cases hy0 : y < 0
    · exact subset_closure (hball (show y ∈ Metric.ball 0 ε by
        rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_lt]
        exact ⟨hy, by linarith⟩))
    · push Not at hy0
      exact closure_mono (singleton_subset_iff.2 h0U) (specializes_nonneg le_rfl hy0).mem_closure
  have h2U : ofReal 2 ∈ U := by
    rw [← hUreg]
    exact interior_maximal hsub (isOpen_ofReal_Ioi (neg_lt_zero.2 hε))
      ⟨2, by change -ε < (2 : ℝ); linarith, rfl⟩
  obtain ⟨y, hy1, hy2⟩ := hUsub h2U
  have := ofReal.injective hy2
  linarith [show y < 1 from hy1]

/-- `MixedRay` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet MixedRay := by
  intro ⟨D, hDc, hDt⟩
  have hunc : ¬(ofReal '' Ici (0 : ℝ)).Countable := fun hc ↦ by
    have h1 : (Ici (0 : ℝ)).Countable := by
      simpa only [Equiv.preimage_image] using hc.preimage ofReal.injective
    have h2 : (Icc (0 : ℝ) 1).Countable := h1.mono (fun x hx ↦ hx.1)
    have h3 := Cardinal.mk_Icc_real (show (0 : ℝ) < 1 by norm_num)
    have h4 : #(Icc (0 : ℝ) 1) ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.2 h2
    rw [h3] at h4
    exact not_lt_of_ge h4 Cardinal.aleph0_lt_continuum
  have hinf : ((ofReal '' Ici (0 : ℝ)) \ D).Infinite := fun hfin ↦
    hunc (by
      have hsub : ofReal '' Ici (0 : ℝ) ⊆ ((ofReal '' Ici (0 : ℝ)) \ D) ∪ D :=
        fun x hx ↦ (em (x ∈ D)).elim Or.inr fun h ↦ Or.inl ⟨hx, h⟩
      exact (hfin.countable.union hDc).mono hsub)
  obtain ⟨p, hp, q, hq, hpq⟩ := hinf.nontrivial
  obtain ⟨⟨x, hx0, hxp⟩, hxD⟩ := hp
  obtain ⟨⟨y, hy0, hyq⟩, hyD⟩ := hq
  have hpre : IsPreconnected ({p, q} : Set MixedRay) := by
    rcases le_total x y with hxy | hyx
    · intro U V hU hV hcov hneU hneV
      have hp_eq : p = ofReal x := hxp.symm
      have hq_eq : q = ofReal y := hyq.symm
      rcases hcov (Or.inr rfl) with hqU | hqV
      · have hpU : p ∈ U := hp_eq ▸ hU.2 hx0 hxy (hq_eq ▸ hqU)
        obtain ⟨z, hz, hzV⟩ := hneV
        rcases hz with hzp | hzq
        · exact ⟨z, Or.inl hzp, hzp ▸ hpU, hzV⟩
        · exact ⟨z, Or.inr hzq, hzq ▸ hqU, hzV⟩
      · have hpV : p ∈ V := hp_eq ▸ hV.2 hx0 hxy (hq_eq ▸ hqV)
        obtain ⟨z, hz, hzU⟩ := hneU
        rcases hz with hzp | hzq
        · exact ⟨z, Or.inl hzp, hzU, hzp ▸ hpV⟩
        · exact ⟨z, Or.inr hzq, hzU, hzq ▸ hqV⟩
    · intro U V hU hV hcov hneU hneV
      have hp_eq : p = ofReal x := hxp.symm
      have hq_eq : q = ofReal y := hyq.symm
      rcases hcov (Or.inl rfl) with hpU | hpV
      · have hqU : q ∈ U := hq_eq ▸ hU.2 hy0 hyx (hp_eq ▸ hpU)
        obtain ⟨z, hz, hzV⟩ := hneV
        rcases hz with hzp | hzq
        · exact ⟨z, Or.inl hzp, hzp ▸ hpU, hzV⟩
        · exact ⟨z, Or.inr hzq, hzq ▸ hqU, hzV⟩
      · have hqV : q ∈ V := hq_eq ▸ hV.2 hy0 hyx (hp_eq ▸ hpV)
        obtain ⟨z, hz, hzU⟩ := hneU
        rcases hz with hzp | hzq
        · exact ⟨z, Or.inl hzp, hzU, hzp ▸ hpV⟩
        · exact ⟨z, Or.inr hzq, hzU, hzq ▸ hqV⟩
  exact hpq (hDt _ (insert_subset hxD (singleton_subset_iff.2 hyD)) hpre (Or.inl rfl) (Or.inr rfl))

end MixedRayClosures

/-! ## 3. General `OpenNatExtension` and `PointBlowUp` transfer lemmas -/

namespace OpenNatExtensionClosures

open TopologyByExample.OpenNatExtension

variable {B : Type} [TopologicalSpace B]

/-- Every basic open set `upTo n` in `OpenNatExtension B` is compact. -/
theorem isCompact_upTo (n : ℕ) : IsCompact (upTo (B := B) n) := by
  refine isCompact_iff_finite_subcover.2 fun U hUo hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (by change n ≤ n; exact le_rfl : inr n ∈ upTo n))
  refine ⟨{i}, fun z hz ↦ mem_biUnion (Finset.mem_singleton_self i) ?_⟩
  rcases z with b | k
  · exact (hUo i).2.2 ⟨n, hi⟩ b
  · exact (hUo i).2.1 n k hz hi

/-- `OpenNatExtension B` is always σ-compact. -/
theorem sigmaCompactSpace : SigmaCompactSpace (OpenNatExtension B) := by
  refine ⟨⟨fun n : ℕ ↦ upTo n, isCompact_upTo, eq_univ_of_forall fun z ↦ ?_⟩⟩
  rcases z with b | k
  · exact mem_iUnion.2 ⟨0, trivial⟩
  · exact mem_iUnion.2 ⟨k, show k ≤ k from le_rfl⟩

/-- `OpenNatExtension B` is never locally relatively compact. -/
theorem not_locallyRelativelyCompactSpace :
    ¬LocallyRelativelyCompactSpace (OpenNatExtension B) := by
  intro h
  obtain ⟨U, hUo, h0U, hcl⟩ := h.exists_isOpen_isCompact_closure (inr 0)
  have hsub : range (inr (B := B)) ⊆ closure U := by
    rintro _ ⟨n, rfl⟩
    exact closure_mono (singleton_subset_iff.2 h0U)
      (specializes_inr_inr (B := B) (Nat.zero_le n)).mem_closure
  have hclosed : IsClosed (range (inr (B := B))) := by
    rw [← isOpen_compl_iff]
    have heq : (range (inr (B := B)))ᶜ = range (inl (B := B)) := by
      ext z
      rcases z with b | n
      · exact ⟨fun _ ↦ ⟨b, rfl⟩, fun _ ⟨k, hk⟩ ↦ inl_ne_inr b k hk.symm⟩
      · exact ⟨fun h ↦ (h ⟨n, rfl⟩).elim, fun ⟨b, hb⟩ ↦ (inl_ne_inr b n hb).elim⟩
    rw [heq]
    exact isOpenEmbedding_inl.isOpen_range
  have hcomp : IsCompact (range (inr (B := B))) := hcl.of_isClosed_subset hclosed hsub
  obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover (fun n : ℕ ↦ upTo (B := B) n) isOpen_upTo
    (fun _ ⟨n, hn⟩ ↦ hn ▸ mem_iUnion.2 ⟨n, show n ≤ n from le_rfl⟩)
  let M := t.sup id + 1
  obtain ⟨n, hnt, hnM⟩ := mem_iUnion₂.1 (ht ⟨M, rfl⟩)
  have hle : n ≤ t.sup id := Finset.le_sup (f := id) hnt
  have hM : M ≤ n := hnM
  omega

/-- `OpenNatExtension B` is never semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace (OpenNatExtension B) := by
  intro hsr
  obtain ⟨U, hUreg, h0U, hUsub⟩ :=
    hsr.isTopologicalBasis.exists_subset_of_mem_open
      (by change 0 ≤ 0; exact le_rfl : inr 0 ∈ upTo (B := B) 0) (isOpen_upTo 0)
  have hUo : IsOpen U := hsr.isTopologicalBasis.isOpen hUreg
  have hcl : closure U = Set.univ := eq_univ_of_forall fun z ↦ by
    rcases z with b | n
    · exact subset_closure (hUo.2.2 ⟨0, h0U⟩ b)
    · exact closure_mono (singleton_subset_iff.2 h0U)
        (specializes_inr_inr (B := B) (Nat.zero_le n)).mem_closure
  have h1U : inr 1 ∈ U := by
    rw [← hUreg, hcl, interior_univ]
    trivial
  have h10 : 1 ≤ 0 := hUsub h1U
  omega

/-- If `B` is infinite, `OpenNatExtension B` is not anticompact. -/
theorem not_anticompactSpace [Infinite B] : ¬AnticompactSpace (OpenNatExtension B) := by
  intro ha
  have hfin : (upTo (B := B) 0).Finite := ha.finite_of_isCompact _ (isCompact_upTo 0)
  have hsub : range (inl (B := B)) ⊆ upTo 0 := by rintro _ ⟨b, rfl⟩; trivial
  exact Set.infinite_range_of_injective inl_injective (hfin.subset hsub)

/-- If `B` is not hyperconnected, neither is `OpenNatExtension B`. -/
theorem not_preirreducibleSpace (hB : ¬PreirreducibleSpace B) :
    ¬PreirreducibleSpace (OpenNatExtension B) := by
  intro hp
  apply hB
  refine ⟨fun u v hu hv hu' hv' ↦ ?_⟩
  rw [univ_inter] at hu' hv' ⊢
  obtain ⟨z, _, ⟨a, ha, rfl⟩, ⟨b, hb, hba⟩⟩ :=
    hp.isPreirreducible_univ (inl '' u) (inl '' v)
      (isOpenEmbedding_inl.isOpenMap u hu) (isOpenEmbedding_inl.isOpenMap v hv)
      (by obtain ⟨x, hx⟩ := hu'; exact ⟨inl x, trivial, x, hx, rfl⟩)
      (by obtain ⟨y, hy⟩ := hv'; exact ⟨inl y, trivial, y, hy, rfl⟩)
  exact ⟨a, ha, inl_injective hba ▸ hb⟩

/-- If `B` is not hyperconnected, `OpenNatExtension B` is not extremally disconnected. -/
theorem not_extremallyDisconnected (hB : ¬PreirreducibleSpace B) :
    ¬ExtremallyDisconnected (OpenNatExtension B) := by
  intro hed
  apply hB
  refine ⟨fun u v hu hv hu' hv' ↦ ?_⟩
  rw [univ_inter] at hu' hv' ⊢
  obtain ⟨a, ha⟩ := hu'
  obtain ⟨b, hb⟩ := hv'
  have hopen : IsOpen (closure (inl '' u : Set (OpenNatExtension B))) :=
    hed.open_closure _ (isOpenEmbedding_inl.isOpenMap u hu)
  have h0 : inr 0 ∈ closure (inl '' u : Set (OpenNatExtension B)) :=
    closure_mono (singleton_subset_iff.2 (show inl a ∈ inl '' u from ⟨a, ha, rfl⟩))
      (specializes_inl_inr a 0).mem_closure
  have hbcl : inl b ∈ closure (inl '' u : Set (OpenNatExtension B)) :=
    (isOpen_iff.1 hopen).2.2 ⟨0, h0⟩ b
  obtain ⟨z, hz1, hz2⟩ :=
    mem_closure_iff.1 hbcl (inl '' v) (isOpenEmbedding_inl.isOpenMap v hv) ⟨b, hb, rfl⟩
  obtain ⟨x, hx, rfl⟩ := hz1
  obtain ⟨y, hy, hxy⟩ := hz2
  exact ⟨x, inl_injective hxy ▸ hy, hx⟩

/-- `OpenNatExtension B` is locally compact whenever `B` is locally compact. -/
theorem locallyCompactSpace [LocallyCompactSpace B] :
    LocallyCompactSpace (OpenNatExtension B) := by
  refine ⟨fun z U hU ↦ ?_⟩
  obtain ⟨V, hVU, hVo, hzV⟩ := mem_nhds_iff.1 hU
  rcases z with b | n
  · obtain ⟨K, hKnhd, hKsub, hKc⟩ :=
      LocallyCompactSpace.local_compact_nhds b (inl ⁻¹' V) (hVo.1.mem_nhds hzV)
    refine ⟨inl '' K, ?_, (image_mono hKsub).trans ((image_preimage_subset _ _).trans hVU),
      hKc.image continuous_inl⟩
    obtain ⟨W, hWK, hWo, hbW⟩ := mem_nhds_iff.1 hKnhd
    exact mem_nhds_iff.2 ⟨inl '' W, image_mono hWK, isOpenEmbedding_inl.isOpenMap W hWo,
      ⟨b, hbW, rfl⟩⟩
  · refine ⟨upTo n, (isOpen_upTo n).mem_nhds (show n ≤ n from le_rfl), ?_, isCompact_upTo n⟩
    intro w hw
    apply hVU
    rcases w with b | k
    · exact hVo.2.2 ⟨n, hzV⟩ b
    · exact hVo.2.1 n k hw hzV

/-- If `B` is not locally compact, neither is `OpenNatExtension B`. -/
theorem not_locallyCompactSpace (hB : ¬LocallyCompactSpace B) :
    ¬LocallyCompactSpace (OpenNatExtension B) := fun _ ↦
  hB isOpenEmbedding_inl.locallyCompactSpace

/-- `OpenNatExtension B` is coherent whenever `B` is coherent. -/
theorem coherentSpace [CoherentSpace B] : CoherentSpace (OpenNatExtension B) where
  isCompact_inter K₁ K₂ hK₁c hK₁s hK₂c hK₂s := by
    have hstruct : ∀ {K : Set (OpenNatExtension B)}, IsCompact K → IsSaturated K →
        (∃ n : ℕ, K = upTo n) ∨ (K ⊆ range inl ∧ IsCompact (inl ⁻¹' K) ∧
          IsSaturated (inl ⁻¹' K)) := by
      intro K hKc hKs
      by_cases h : ∃ n : ℕ, inr n ∈ K
      · left
        have hfin : (inr (B := B) ⁻¹' K).Finite := by
          obtain ⟨t, ht⟩ := hKc.elim_finite_subcover (fun n : ℕ ↦ upTo (B := B) n) isOpen_upTo
            (fun z _ ↦ by
              rcases z with b | k
              · exact mem_iUnion.2 ⟨0, trivial⟩
              · exact mem_iUnion.2 ⟨k, show k ≤ k from le_rfl⟩)
          refine (finite_le_nat (t.sup id)).subset fun k hk ↦ ?_
          obtain ⟨m, hmt, hkm⟩ := mem_iUnion₂.1 (ht hk)
          exact le_trans hkm (Finset.le_sup (f := id) hmt)
        have hne : hfin.toFinset.Nonempty := by
          obtain ⟨n, hn⟩ := h
          exact ⟨n, hfin.mem_toFinset.2 hn⟩
        let N := hfin.toFinset.max' hne
        have hNK : inr N ∈ K := hfin.mem_toFinset.1 (Finset.max'_mem _ hne)
        refine ⟨N, subset_antisymm (fun z hz ↦ ?_) (fun z hz ↦ ?_)⟩
        · rcases z with b | k
          · trivial
          · exact Finset.le_max' _ k (hfin.mem_toFinset.2 hz)
        · rcases z with b | k
          · exact isSaturated_iff_forall_specLE.1 hKs (inr N) hNK (inl b)
              (specLE_iff_specializes.2 (specializes_inl_inr b N))
          · exact isSaturated_iff_forall_specLE.1 hKs (inr N) hNK (inr k)
              (specLE_iff_specializes.2 (specializes_inr_inr hz))
      · right
        push Not at h
        have hsub : K ⊆ range inl := fun z hz ↦ by
          rcases z with b | n
          · exact ⟨b, rfl⟩
          · exact (h n hz).elim
        have himg : inl '' (inl ⁻¹' K) = K := image_preimage_eq_iff.2 hsub
        refine ⟨hsub, ?_, ?_⟩
        · exact isOpenEmbedding_inl.isEmbedding.isInducing.isCompact_iff.2 (himg.symm ▸ hKc)
        · rw [isSaturated_iff_forall_specLE]
          intro x hx y hxy
          have hspec : SpecLE (inl x : OpenNatExtension B) (inl y) :=
            specLE_iff_specializes.2 ((specLE_iff_specializes.1 hxy).map continuous_inl)
          exact isSaturated_iff_forall_specLE.1 hKs (inl x) hx (inl y) hspec
    rcases hstruct hK₁c hK₁s with ⟨n₁, rfl⟩ | ⟨hsub₁, hc₁, hs₁⟩
    · rcases hstruct hK₂c hK₂s with ⟨n₂, rfl⟩ | ⟨hsub₂, _, _⟩
      · have heq : upTo (B := B) n₁ ∩ upTo n₂ = upTo (min n₁ n₂) := by
          ext z
          rcases z with b | k
          · exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨trivial, trivial⟩⟩
          · change k ≤ n₁ ∧ k ≤ n₂ ↔ k ≤ min n₁ n₂
            exact le_min_iff.symm
        rw [heq]
        exact isCompact_upTo (min n₁ n₂)
      · have heq : upTo (B := B) n₁ ∩ K₂ = K₂ := inter_eq_right.2 fun z hz ↦ by
          obtain ⟨b, rfl⟩ := hsub₂ hz
          trivial
        rw [heq]
        exact hK₂c
    · rcases hstruct hK₂c hK₂s with ⟨n₂, rfl⟩ | ⟨hsub₂, hc₂, hs₂⟩
      · have heq : K₁ ∩ upTo (B := B) n₂ = K₁ := inter_eq_left.2 fun z hz ↦ by
          obtain ⟨b, rfl⟩ := hsub₁ hz
          trivial
        rw [heq]
        exact hK₁c
      · have hc12 : IsCompact (inl ⁻¹' K₁ ∩ inl ⁻¹' K₂) :=
          CoherentSpace.isCompact_inter _ _ hc₁ hs₁ hc₂ hs₂
        have himg : inl '' (inl ⁻¹' K₁ ∩ inl ⁻¹' K₂) = K₁ ∩ K₂ := by
          rw [← preimage_inter]
          exact image_preimage_eq_iff.2 (inter_subset_left.trans hsub₁)
        rw [← himg]
        exact hc12.image continuous_inl

/-- If `B` is not coherent, neither is `OpenNatExtension B`. -/
theorem not_coherentSpace (hB : ¬CoherentSpace B) : ¬CoherentSpace (OpenNatExtension B) := by
  intro hc
  apply hB
  refine ⟨fun K₁ K₂ hK₁c hK₁s hK₂c hK₂s ↦ ?_⟩
  have hsat : ∀ {K : Set B}, IsSaturated K → IsSaturated (inl '' K : Set (OpenNatExtension B)) := by
    intro K hKs
    rw [isSaturated_iff_forall_specLE]
    rintro _ ⟨b, hbK, rfl⟩ z hbz
    rcases z with b' | n
    · have hspec : SpecLE b b' := by
        rw [specLE_iff_forall_isOpen]
        intro U hU hbU
        have hmem := (specLE_iff_forall_isOpen.1 hbz) (inl '' U)
          (isOpenEmbedding_inl.isOpenMap U hU) ⟨b, hbU, rfl⟩
        exact inl_injective.mem_set_image.1 hmem
      exact ⟨b', isSaturated_iff_forall_specLE.1 hKs b hbK b' hspec, rfl⟩
    · have hmem := (specLE_iff_forall_isOpen.1 hbz) (range inl) isOpenEmbedding_inl.isOpen_range
        ⟨b, rfl⟩
      obtain ⟨b', hb'⟩ := hmem
      exact (inl_ne_inr b' n hb').elim
  have h12 : IsCompact (inl '' K₁ ∩ inl '' K₂ : Set (OpenNatExtension B)) :=
    hc.isCompact_inter _ _ (hK₁c.image continuous_inl) (hsat hK₁s)
      (hK₂c.image continuous_inl) (hsat hK₂s)
  rw [← image_inter inl_injective] at h12
  exact isOpenEmbedding_inl.isEmbedding.isInducing.isCompact_iff.2 h12

/-- `OpenNatExtension B` is second countable whenever `B` is second countable. -/
theorem secondCountableTopology [SecondCountableTopology B] :
    SecondCountableTopology (OpenNatExtension B) := by
  obtain ⟨S, hSc, -, hS⟩ := exists_countable_basis B
  let T : Set (Set (OpenNatExtension B)) := (fun u ↦ inl '' u) '' S ∪ range upTo
  have hTc : T.Countable := (hSc.image _).union (countable_range _)
  have hTo : ∀ t ∈ T, IsOpen t := by
    rintro _ (⟨u, hu, rfl⟩ | ⟨n, rfl⟩)
    · exact isOpenEmbedding_inl.isOpenMap u (hS.isOpen hu)
    · exact isOpen_upTo n
  have hT : IsTopologicalBasis T := isTopologicalBasis_of_isOpen_of_nhds hTo fun z U hzU hU ↦ by
    rcases z with b | n
    · obtain ⟨u, huS, hbu, huU⟩ := hS.exists_subset_of_mem_open hzU hU.1
      refine ⟨inl '' u, Or.inl ⟨u, huS, rfl⟩, ⟨b, hbu, rfl⟩, ?_⟩
      rintro _ ⟨x, hx, rfl⟩
      exact huU hx
    · refine ⟨upTo n, Or.inr ⟨n, rfl⟩, show n ≤ n from le_rfl, fun w hw ↦ ?_⟩
      rcases w with b | k
      · exact hU.2.2 ⟨n, hzU⟩ b
      · exact hU.2.1 n k hw hzU
  exact ⟨⟨T, hTc, hT.eq_generateFrom⟩⟩

/-- `OpenNatExtension B` is separable whenever `B` is nonempty and separable. -/
theorem separableSpace [Nonempty B] [SeparableSpace B] :
    SeparableSpace (OpenNatExtension B) := by
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense B
  refine ⟨⟨inl '' D, hDc.image _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨z, hzU⟩
  rcases z with b | n
  · obtain ⟨x, hxU, hxD⟩ := dense_iff_inter_open.1 hDd (inl ⁻¹' U) hUo.1 ⟨b, hzU⟩
    exact ⟨inl x, hxU, x, hxD, rfl⟩
  · obtain ⟨x, hxD⟩ := hDd.nonempty
    exact ⟨inl x, hUo.2.2 ⟨n, hzU⟩ x, x, hxD, rfl⟩

/-- If `B` does not have countable tightness, neither does `OpenNatExtension B`. -/
theorem not_countablyTightSpace (hB : ¬CountablyTightSpace B) :
    ¬CountablyTightSpace (OpenNatExtension B) := by
  intro hct
  apply hB
  refine ⟨fun A x hx ↦ ?_⟩
  have hx' : inl x ∈ closure (inl '' A : Set (OpenNatExtension B)) :=
    continuous_inl.closure_preimage_subset (inl '' A) (by rwa [preimage_image_eq A inl_injective])
  obtain ⟨C, hCA, hCc, hxC⟩ := hct.out (inl '' A) (inl x) hx'
  refine ⟨inl ⁻¹' C, fun y hy ↦ inl_injective.mem_set_image.1 (hCA hy),
    hCc.preimage inl_injective, ?_⟩
  rw [mem_closure_iff]
  intro U hUo hxU
  obtain ⟨_, ⟨y, hyU, rfl⟩, hyC⟩ :=
    mem_closure_iff.1 hxC (inl '' U) (isOpenEmbedding_inl.isOpenMap U hUo) ⟨x, hxU, rfl⟩
  exact ⟨y, hyU, hyC⟩

/-- If `B` is nonempty and not second countable, `OpenNatExtension B` has no σ-locally finite
base. -/
theorem not_sigmaLocallyFiniteBase [Nonempty B] (hB : ¬SecondCountableTopology B) :
    ¬SigmaLocallyFiniteBase (OpenNatExtension B) := by
  intro ⟨F, hFbasis, hFlf⟩
  apply hB
  have hfin : ∀ n : ℕ, {U ∈ F n | U.Nonempty}.Finite := fun n ↦ by
    obtain ⟨W, hWnhd, hWfin⟩ := hFlf n (inr 0)
    obtain ⟨V, hVW, hVo, h0V⟩ := mem_nhds_iff.1 hWnhd
    have hsub : {U : F n | (U : Set (OpenNatExtension B)).Nonempty} ⊆
        {U : F n | ((U : Set (OpenNatExtension B)) ∩ W).Nonempty} := by
      intro U ⟨z, hzU⟩
      have hUo : IsOpen (U : Set (OpenNatExtension B)) :=
        hFbasis.isOpen (mem_iUnion.2 ⟨n, U.property⟩)
      rcases z with b | k
      · exact ⟨inl b, hzU, hVW (hVo.2.2 ⟨0, h0V⟩ b)⟩
      · obtain ⟨b⟩ := ‹Nonempty B›
        exact ⟨inl b, hUo.2.2 ⟨k, hzU⟩ b, hVW (hVo.2.2 ⟨0, h0V⟩ b)⟩
    have hfin' : {U : F n | (U : Set (OpenNatExtension B)).Nonempty}.Finite := hWfin.subset hsub
    have himg : Subtype.val '' {U : F n | (U : Set (OpenNatExtension B)).Nonempty} =
        {U ∈ F n | U.Nonempty} := by
      ext U
      simp only [mem_image, mem_ofPred_eq, and_comm, Subtype.exists, exists_and_left, exists_prop,
          exists_eq_left]
    rw [← himg]
    exact hfin'.image Subtype.val
  let T : Set (Set (OpenNatExtension B)) := insert ∅ (⋃ n, {U ∈ F n | U.Nonempty})
  have hTc : T.Countable := (countable_iUnion fun n ↦ (hfin n).countable).insert ∅
  have hTeq : ⋃ n, F n ⊆ T := by
    rintro U hU
    obtain ⟨n, hn⟩ := mem_iUnion.1 hU
    rcases U.eq_empty_or_nonempty with rfl | hne
    · exact mem_insert _ _
    · exact Or.inr (mem_iUnion.2 ⟨n, hn, hne⟩)
  have hsc : SecondCountableTopology (OpenNatExtension B) :=
    ⟨⟨⋃ n, F n, hTc.mono hTeq, hFbasis.eq_generateFrom⟩⟩
  exact isOpenEmbedding_inl.isEmbedding.isInducing.secondCountableTopology

/-- `OpenNatExtension B` has a countable dispersion set iff `B` does. -/
theorem hasCountableDispersionSet_iff :
    HasCountableDispersionSet (OpenNatExtension B) ↔ HasCountableDispersionSet B := by
  constructor
  · rintro ⟨D, hDc, hDt⟩
    refine ⟨inl ⁻¹' D, hDc.preimage inl_injective, ?_⟩
    intro s hs hsp
    have hsub : inl '' s ⊆ Dᶜ := by
      rintro _ ⟨x, hx, rfl⟩
      exact hs hx
    have hss := hDt (inl '' s) hsub (hsp.image inl continuous_inl.continuousOn)
    intro x hx y hy
    exact inl_injective (hss ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩)
  · rintro ⟨D, hDc, hDt⟩
    refine ⟨inl '' D ∪ range inr, (hDc.image _).union (countable_range _), ?_⟩
    have heq : (inl '' D ∪ range (inr (B := B)))ᶜ = inl '' Dᶜ := by
      ext z
      rcases z with b | n
      · constructor
        · intro h
          refine ⟨b, fun hb ↦ h (Or.inl ⟨b, hb, rfl⟩), rfl⟩
        · rintro ⟨b', hb', hbb'⟩ (⟨b'', hb'', hbb''⟩ | ⟨k, hk⟩)
          · exact hb' (inl_injective (hbb'.trans hbb''.symm) ▸ hb'')
          · exact inl_ne_inr b' k (hbb'.trans hk.symm)
      · constructor
        · intro h
          exact (h (Or.inr ⟨n, rfl⟩)).elim
        · rintro ⟨b, _, hb⟩
          exact (inl_ne_inr b n hb).elim
    rw [heq]
    exact isOpenEmbedding_inl.isEmbedding.isTotallyDisconnected_image.2 hDt

/-- `OpenNatExtension B` is of second category whenever `B` is. -/
theorem not_isMeagre_univ (hB : ¬IsMeagre (univ : Set B)) :
    ¬IsMeagre (univ : Set (OpenNatExtension B)) :=
  not_isMeagre_univ_of_isOpenEmbedding isOpenEmbedding_inl hB

/-- `OpenNatExtension B` fails CCC whenever `B` fails CCC. -/
theorem not_ccc
    (hB : ¬(∀ S : Set (Set B), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable)) :
    ¬(∀ S : Set (Set (OpenNatExtension B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro h
  apply hB
  intro S hSo hSdj
  have hS' : ((fun s ↦ inl '' s) '' S).Countable := by
    apply h
    · rintro _ ⟨s, hs, rfl⟩
      exact ⟨isOpenEmbedding_inl.isOpenMap s (hSo s hs).1, (hSo s hs).2.image inl⟩
    · rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hne
      have hst : s ≠ t := fun h ↦ hne (congrArg (image inl) h)
      exact disjoint_image_of_injective inl_injective (hSdj hs ht hst)
  have hinj : Function.Injective (fun s : Set B ↦ inl '' s) :=
    Set.image_injective.2 inl_injective
  simpa only [Set.preimage_image_eq S hinj] using hS'.preimage hinj

/-- `OpenNatExtension B` is sequential whenever `B` is sequential. -/
theorem sequentialSpace [SequentialSpace B] : SequentialSpace (OpenNatExtension B) := by
  refine ⟨fun s hs ↦ ?_⟩
  rw [← isOpen_compl_iff]
  refine ⟨?_, fun n m hmn hm hms ↦ ?_, fun ⟨n, hn⟩ b hbs ↦ ?_⟩
  · rw [preimage_compl, isOpen_compl_iff]
    refine IsSeqClosed.isClosed ?_
    intro u x hu hux
    exact hs (fun k ↦ hu k) ((continuous_inl.tendsto x).comp hux)
  · exact hm (hs (fun _ ↦ hms) (tendsto_const_nhds.mono_right (specializes_inr_inr hmn)))
  · exact hn (hs (fun _ ↦ hbs) (tendsto_const_nhds.mono_right (specializes_inl_inr b n)))

/-- If `B` is not Fréchet–Urysohn, neither is `OpenNatExtension B`. -/
theorem not_frechetUrysohnSpace (hB : ¬FrechetUrysohnSpace B) :
    ¬FrechetUrysohnSpace (OpenNatExtension B) := by
  intro hfu
  apply hB
  refine ⟨fun A x hx ↦ ?_⟩
  have hx' : inl x ∈ closure (inl '' A : Set (OpenNatExtension B)) :=
    continuous_inl.closure_preimage_subset (inl '' A) (by rwa [preimage_image_eq A inl_injective])
  obtain ⟨u, huA, hux⟩ := hfu.closure_subset_seqClosure (inl '' A) hx'
  have hmem : ∀ n, ∃ a ∈ A, inl a = u n := fun n ↦ huA n
  choose a haA hau using hmem
  refine ⟨a, haA, ?_⟩
  rw [isOpenEmbedding_inl.isEmbedding.isInducing.tendsto_nhds_iff]
  simpa only [Function.comp_def, hau] using hux

end OpenNatExtensionClosures

/-! ## 4. Helpers for `PointBlowUp` and `WedgeAt` -/

namespace PointBlowUpHelpers

open TopologyByExample.PointBlowUp

variable {X : Type} [TopologicalSpace X] {p : X}

theorem compactSpace [CompactSpace X] : CompactSpace (PointBlowUp X p) := by
  refine ⟨isInducing_retract.isCompact_iff.2 ?_⟩
  rw [image_univ, retract_surjective.range_eq]
  exact isCompact_univ

theorem locallyCompactSpace [LocallyCompactSpace X] : LocallyCompactSpace (PointBlowUp X p) := by
  refine ⟨fun z U hU ↦ ?_⟩
  obtain ⟨V, hVU, hVo, hzV⟩ := mem_nhds_iff.1 hU
  obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.1 hVo
  obtain ⟨K, hKnhd, hKsub, hKc⟩ :=
    LocallyCompactSpace.local_compact_nhds (retract z) W (hWo.mem_nhds hzV)
  refine ⟨retract ⁻¹' K, continuous_retract.continuousAt hKnhd,
    (preimage_mono hKsub).trans hVU, ?_⟩
  rw [isInducing_retract.isCompact_iff, image_preimage_eq K retract_surjective]
  exact hKc

theorem coherentSpace [CoherentSpace X] : CoherentSpace (PointBlowUp X p) where
  isCompact_inter K₁ K₂ hK₁c hK₁s hK₂c hK₂s := by
    have hsat : ∀ {K : Set (PointBlowUp X p)}, IsSaturated K →
        K = retract ⁻¹' (retract '' K) ∧ IsSaturated (retract '' K) := by
      intro K hKs
      have heq : K = retract ⁻¹' (retract '' K) := by
        refine subset_antisymm (subset_preimage_image _ _) fun z ⟨y, hyK, hyz⟩ ↦ ?_
        have hspec : SpecLE y z := by
          rw [specLE_iff_forall_isOpen]
          rintro U hU hyU
          obtain ⟨V, _, rfl⟩ := isOpen_induced_iff.1 hU
          simpa only [mem_preimage, hyz] using hyU
        exact isSaturated_iff_forall_specLE.1 hKs y hyK z hspec
      refine ⟨heq, isSaturated_iff_forall_specLE.2 ?_⟩
      rintro _ ⟨y, hyK, rfl⟩ x hyx
      have hspec : SpecLE y (of x) := by
        rw [specLE_iff_forall_isOpen]
        rintro U hU hyU
        obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.1 hU
        exact specLE_iff_forall_isOpen.1 hyx V hVo hyU
      exact ⟨of x, isSaturated_iff_forall_specLE.1 hKs y hyK (of x) hspec, rfl⟩
    obtain ⟨heq₁, hs₁⟩ := hsat hK₁s
    obtain ⟨heq₂, hs₂⟩ := hsat hK₂s
    have hc₁ : IsCompact (retract '' K₁) := hK₁c.image continuous_retract
    have hc₂ : IsCompact (retract '' K₂) := hK₂c.image continuous_retract
    have hc12 : IsCompact (retract '' K₁ ∩ retract '' K₂) :=
      CoherentSpace.isCompact_inter _ _ hc₁ hs₁ hc₂ hs₂
    have heq12 : K₁ ∩ K₂ = retract ⁻¹' (retract '' K₁ ∩ retract '' K₂) := by
      rw [preimage_inter, ← heq₁, ← heq₂]
    rw [heq12, isInducing_retract.isCompact_iff, image_preimage_eq _ retract_surjective]
    exact hc12

theorem secondCountableTopology [SecondCountableTopology X] :
    SecondCountableTopology (PointBlowUp X p) :=
  (isInducing_retract (X := X) (p := p)).secondCountableTopology

theorem separableSpace [SeparableSpace X] : SeparableSpace (PointBlowUp X p) := by
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  refine ⟨⟨of '' D, hDc.image _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨z, hzU⟩
  obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.1 hUo
  obtain ⟨x, hxV, hxD⟩ := dense_iff_inter_open.1 hDd V hVo ⟨retract z, hzU⟩
  exact ⟨of x, hxV, x, hxD, rfl⟩

theorem not_isMeagre_univ (hX : ¬IsMeagre (univ : Set X)) :
    ¬IsMeagre (univ : Set (PointBlowUp X p)) := by
  intro hm
  apply hX
  rw [isMeagre_iff_countable_union_isNowhereDense] at hm ⊢
  obtain ⟨S, hSnd, hSc, hcov⟩ := hm
  refine ⟨(fun s ↦ of ⁻¹' s) '' S, ?_, hSc.image _, fun x _ ↦ ?_⟩
  · rintro _ ⟨s, hsS, rfl⟩
    change interior (closure (of ⁻¹' s)) = ∅
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    let V : Set X := interior (closure (of ⁻¹' s))
    have hVo : IsOpen V := isOpen_interior
    have hU : IsOpen (retract (p := p) ⁻¹' V) := hVo.preimage continuous_retract
    have hsub : retract ⁻¹' V ⊆ closure s := by
      intro z hzV
      rw [mem_closure_iff]
      intro W hWo hzW
      obtain ⟨O, hOo, rfl⟩ := isOpen_induced_iff.1 hWo
      have hzcl : retract z ∈ closure (of ⁻¹' s) := interior_subset hzV
      obtain ⟨y, hyO, hys⟩ := mem_closure_iff.1 hzcl O hOo hzW
      exact ⟨of y, hyO, hys⟩
    have hmem : of x ∈ interior (closure s) := interior_maximal hsub hU hx
    have hempty : interior (closure s) = ∅ := hSnd s hsS
    exact (hempty ▸ hmem : of x ∈ (∅ : Set (PointBlowUp X p)))
  · obtain ⟨s, hsS, hxs⟩ := mem_sUnion.1 (hcov (mem_univ (of x)))
    exact mem_sUnion.2 ⟨of ⁻¹' s, ⟨s, hsS, rfl⟩, hxs⟩

theorem wedge_compactSpace {Y : Type} [TopologicalSpace Y] [CompactSpace X] [CompactSpace Y]
    {x₀ : X} {y₀ : Y} : CompactSpace (WedgeAt X Y x₀ y₀) := by
  refine ⟨?_⟩
  rw [← WedgeAt.range_inl_union_range_inr (x₀ := x₀) (y₀ := y₀)]
  exact (isCompact_range WedgeAt.continuous_inl).union (isCompact_range WedgeAt.continuous_inr)

theorem wedge_secondCountable {Y : Type} [TopologicalSpace Y]
    [SecondCountableTopology X] [SecondCountableTopology Y]
    {x₀ : X} {y₀ : Y} (hx₀ : IsClosed ({x₀} : Set X)) (hy₀ : IsClosed ({y₀} : Set Y)) :
    SecondCountableTopology (WedgeAt X Y x₀ y₀) := by
  obtain ⟨Sx, hSxc, -, hSx⟩ := exists_countable_basis X
  obtain ⟨Sy, hSyc, -, hSy⟩ := exists_countable_basis Y
  let T₁ : Set (Set (WedgeAt X Y x₀ y₀)) :=
    (fun u ↦ WedgeAt.inl '' u) '' {u ∈ Sx | x₀ ∉ u}
  let T₂ : Set (Set (WedgeAt X Y x₀ y₀)) :=
    (fun v ↦ WedgeAt.inr '' v) '' {v ∈ Sy | y₀ ∉ v}
  let T₃ : Set (Set (WedgeAt X Y x₀ y₀)) :=
    (fun p : Set X × Set Y ↦ WedgeAt.inl '' p.1 ∪ WedgeAt.inr '' p.2) ''
      ({u ∈ Sx | x₀ ∈ u} ×ˢ {v ∈ Sy | y₀ ∈ v})
  let T := T₁ ∪ T₂ ∪ T₃
  have hTc : T.Countable := by
    refine (((hSxc.mono (sep_subset _ _)).image _).union
      ((hSyc.mono (sep_subset _ _)).image _)).union ?_
    exact ((hSxc.mono (sep_subset _ _)).prod (hSyc.mono (sep_subset _ _))).image _
  have hTo : ∀ t ∈ T, IsOpen t := by
    rintro _ ((⟨u, ⟨hu, hxu⟩, rfl⟩ | ⟨v, ⟨hv, hyv⟩, rfl⟩) | ⟨⟨u, v⟩, ⟨⟨hu, hxu⟩, ⟨hv, hyv⟩⟩, rfl⟩)
    · exact WedgeAt.isOpen_image_inl_of_notMem (hSx.isOpen hu) hxu
    · exact WedgeAt.isOpen_image_inr_of_notMem (hSy.isOpen hv) hyv
    · exact WedgeAt.isOpen_union_image (hSx.isOpen hu) (hSy.isOpen hv) hxu hyv
  have hT : IsTopologicalBasis T := isTopologicalBasis_of_isOpen_of_nhds hTo fun z W hzW hW ↦ by
    have hWl : IsOpen (WedgeAt.inl ⁻¹' W) := hW.preimage WedgeAt.continuous_inl
    have hWr : IsOpen (WedgeAt.inr ⁻¹' W) := hW.preimage WedgeAt.continuous_inr
    cases z with
    | glue =>
      have hx₀W : x₀ ∈ WedgeAt.inl (Y := Y) (x₀ := x₀) (y₀ := y₀) ⁻¹' W := by
        simpa only [mem_preimage, WedgeAt.inl, ↓reduceDIte] using hzW
      have hy₀W : y₀ ∈ WedgeAt.inr (X := X) (x₀ := x₀) (y₀ := y₀) ⁻¹' W := by
        simpa only [mem_preimage, WedgeAt.inr, ↓reduceDIte] using hzW
      obtain ⟨u, huS, hxu, huW⟩ := hSx.exists_subset_of_mem_open hx₀W hWl
      obtain ⟨v, hvS, hyv, hvW⟩ := hSy.exists_subset_of_mem_open hy₀W hWr
      refine ⟨WedgeAt.inl '' u ∪ WedgeAt.inr '' v,
        Or.inr ⟨(u, v), ⟨⟨huS, hxu⟩, ⟨hvS, hyv⟩⟩, rfl⟩,
        Or.inl ⟨x₀, hxu, by simp only [WedgeAt.inl, ↓reduceDIte]⟩, ?_⟩
      rintro _ (⟨x, hx, rfl⟩ | ⟨y, hy, rfl⟩)
      · exact huW hx
      · exact hvW hy
    | left x =>
      have hxW : x.val ∈ WedgeAt.inl (Y := Y) (x₀ := x₀) (y₀ := y₀) ⁻¹' W \ {x₀} :=
        ⟨by simpa [WedgeAt.inl_of_ne x.property] using hzW, x.property⟩
      obtain ⟨u, huS, hxu, huW⟩ :=
        hSx.exists_subset_of_mem_open hxW (hWl.sdiff hx₀)
      refine ⟨WedgeAt.inl '' u, Or.inl (Or.inl ⟨u, ⟨huS, fun h0 ↦ (huW h0).2 rfl⟩, rfl⟩),
        ⟨x.val, hxu, WedgeAt.inl_of_ne x.property⟩, ?_⟩
      rintro _ ⟨x', hx', rfl⟩
      exact (huW hx').1
    | right y =>
      have hyW : y.val ∈ WedgeAt.inr (X := X) (x₀ := x₀) (y₀ := y₀) ⁻¹' W \ {y₀} :=
        ⟨by simpa [WedgeAt.inr_of_ne y.property] using hzW, y.property⟩
      obtain ⟨v, hvS, hyv, hvW⟩ :=
        hSy.exists_subset_of_mem_open hyW (hWr.sdiff hy₀)
      refine ⟨WedgeAt.inr '' v, Or.inl (Or.inr ⟨v, ⟨hvS, fun h0 ↦ (hvW h0).2 rfl⟩, rfl⟩),
        ⟨y.val, hyv, WedgeAt.inr_of_ne y.property⟩, ?_⟩
      rintro _ ⟨y', hy', rfl⟩
      exact (hvW hy').1
  exact ⟨⟨T, hTc, hT.eq_generateFrom⟩⟩

theorem wedge_separable {Y : Type} [TopologicalSpace Y]
    [SeparableSpace X] [SeparableSpace Y] {x₀ : X} {y₀ : Y} :
    SeparableSpace (WedgeAt X Y x₀ y₀) := by
  obtain ⟨Dx, hDxc, hDxd⟩ := exists_countable_dense X
  obtain ⟨Dy, hDyc, hDyd⟩ := exists_countable_dense Y
  refine ⟨⟨WedgeAt.inl '' Dx ∪ WedgeAt.inr '' Dy, (hDxc.image _).union (hDyc.image _), ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨z, hzU⟩
  have hUl : IsOpen (WedgeAt.inl ⁻¹' U) := hUo.preimage WedgeAt.continuous_inl
  have hUr : IsOpen (WedgeAt.inr ⁻¹' U) := hUo.preimage WedgeAt.continuous_inr
  cases z with
  | glue =>
    obtain ⟨x, hxU, hxD⟩ := dense_iff_inter_open.1 hDxd _ hUl ⟨x₀, by simpa [WedgeAt.inl] using hzU⟩
    exact ⟨WedgeAt.inl x, hxU, Or.inl ⟨x, hxD, rfl⟩⟩
  | left x =>
    obtain ⟨x', hx'U, hx'D⟩ :=
      dense_iff_inter_open.1 hDxd _ hUl ⟨x.val, by simpa [WedgeAt.inl_of_ne x.property] using hzU⟩
    exact ⟨WedgeAt.inl x', hx'U, Or.inl ⟨x', hx'D, rfl⟩⟩
  | right y =>
    obtain ⟨y', hy'U, hy'D⟩ :=
      dense_iff_inter_open.1 hDyd _ hUr ⟨y.val, by simpa [WedgeAt.inr_of_ne y.property] using hzU⟩
    exact ⟨WedgeAt.inr y', hy'U, Or.inr ⟨y', hy'D, rfl⟩⟩

theorem coherentSpace_of_t2 [T2Space X] : CoherentSpace X where
  isCompact_inter _ _ hK₁c _ hK₂c _ := hK₁c.inter_right hK₂c.isClosed

end PointBlowUpHelpers

/-! ## 5. `OpenNatIndiscreteLoopCircle` -/

namespace OpenNatIndiscreteLoopCircleClosures

open TopologyByExample.OpenNatExtension
open OpenNatExtensionClosures PointBlowUpHelpers

private instance hasClosedPoint_circle : HasClosedPoint Circle := ⟨1, isClosed_singleton⟩

private abbrev Base := IndiscreteLoopBlowUp Circle
private abbrev W :=
  WedgeAt Circle Circle (ClosedPointWedge.canonicalBasepoint hasClosedPoint_circle) (1 : Circle)

private def equivBase : Base ≃ₜ PointBlowUp W (WedgeAt.inr (-1 : Circle)) :=
  IndiscreteLoopBlowUp.equivBlowUp

private instance compactSpace_W : CompactSpace W := wedge_compactSpace
private instance t2Space_W : T2Space W :=
  (WedgeAt.t2Space_iff isClosed_singleton isClosed_singleton).2 ⟨inferInstance, inferInstance⟩

private instance secondCountable_base : SecondCountableTopology Base := by
  have _ : SecondCountableTopology W :=
    wedge_secondCountable isClosed_singleton isClosed_singleton
  have _ : SecondCountableTopology (PointBlowUp W (WedgeAt.inr (-1 : Circle))) :=
    PointBlowUpHelpers.secondCountableTopology
  exact equivBase.isInducing.secondCountableTopology

private instance locallyCompact_base : LocallyCompactSpace Base := by
  have _ : LocallyCompactSpace (PointBlowUp W (WedgeAt.inr (-1 : Circle))) :=
    PointBlowUpHelpers.locallyCompactSpace
  exact equivBase.isOpenEmbedding.locallyCompactSpace

private instance coherent_base : CoherentSpace Base := by
  have _ : CoherentSpace W := coherentSpace_of_t2
  exact (Homeomorph.coherentSpace_iff equivBase).2 coherentSpace

private instance infinite_base : Infinite Base := by
  have hinj : Function.Injective
      (fun z : Circle ↦ equivBase.symm (PointBlowUp.of (WedgeAt.inl z))) :=
    equivBase.symm.injective.comp (PointBlowUp.of_injective.comp WedgeAt.inl_injective)
  have _ : Infinite Circle := Infinite.of_injective (fun n : ℕ ↦ Circle.exp (1 / ((n : ℝ) + 4)))
    fun m n h ↦ by
      have hlt : (1 : ℝ) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
      have hm : 1 / ((m : ℝ) + 4) ∈ Icc (0 : ℝ) 1 :=
        ⟨by positivity, (div_le_one (by positivity)).2 (by linarith)⟩
      have hn : 1 / ((n : ℝ) + 4) ∈ Icc (0 : ℝ) 1 :=
        ⟨by positivity, (div_le_one (by positivity)).2 (by linarith)⟩
      have heq := Circle.exp_injOn_Icc hlt hm hn h
      have hcast : (m : ℝ) + 4 = (n : ℝ) + 4 := by
        have := congrArg Inv.inv heq
        simpa only [add_left_inj, Nat.cast_inj, one_div, inv_inv] using this
      exact_mod_cast (show (m : ℝ) = (n : ℝ) by linarith)
  exact Infinite.of_injective _ hinj

/-- `OpenNatIndiscreteLoopCircle` has cardinality `𝔠`. -/
theorem mk_eq_continuum : #OpenNatIndiscreteLoopCircle = 𝔠 := by
  have hC : #Circle = 𝔠 := by
    apply le_antisymm
    · calc #Circle ≤ #ℂ := Cardinal.mk_le_of_injective Subtype.val_injective
        _ = 𝔠 := Cardinal.mk_complex
    · have hinj : Function.Injective (fun x : Icc (0 : ℝ) 1 ↦ Circle.exp x.val) := fun x y h ↦
        Subtype.ext (Circle.exp_injOn_Icc (by linarith [Real.two_le_pi]) x.property y.property h)
      calc 𝔠 = #(Icc (0 : ℝ) 1) := (Cardinal.mk_Icc_real (by norm_num)).symm
        _ ≤ #Circle := Cardinal.mk_le_of_injective hinj
  have hW : #W ≤ 𝔠 := by
    let f : Circle ⊕ Circle → W := Sum.elim WedgeAt.inl WedgeAt.inr
    have hf : Function.Surjective f := fun z ↦ by
      cases z with
      | glue => exact ⟨Sum.inr 1, by simp only [Sum.elim_inr, WedgeAt.inr, ↓reduceDIte, f]⟩
      | left x => exact ⟨Sum.inl x.val, WedgeAt.inl_of_ne x.property⟩
      | right y => exact ⟨Sum.inr y.val, WedgeAt.inr_of_ne y.property⟩
    calc #W ≤ #(Circle ⊕ Circle) := Cardinal.mk_le_of_surjective hf
      _ = #Circle + #Circle := by rw [Cardinal.mk_sum]; simp only [Cardinal.lift_uzero]
      _ = 𝔠 + 𝔠 := by rw [hC]
      _ = 𝔠 := Cardinal.add_eq_self Cardinal.aleph0_le_continuum
  have hB_le : #Base ≤ 𝔠 := by
    have heq : #Base = #(PointBlowUp W (WedgeAt.inr (-1 : Circle))) :=
      Cardinal.mk_congr equivBase.toEquiv
    rw [heq]
    let g : Option W → PointBlowUp W (WedgeAt.inr (-1 : Circle)) :=
      Option.elim' PointBlowUp.dup PointBlowUp.of
    have hg : Function.Surjective g := fun z ↦ by
      cases z with
      | dup => exact ⟨none, rfl⟩
      | of x => exact ⟨some x, rfl⟩
    calc #(PointBlowUp W (WedgeAt.inr (-1 : Circle))) ≤ #(Option W) :=
        Cardinal.mk_le_of_surjective hg
      _ = #W + 1 := by simp only [mk_option]
      _ ≤ 𝔠 + 1 := by gcongr
      _ = 𝔠 := Cardinal.add_eq_left Cardinal.aleph0_le_continuum
          (one_le_aleph0.trans Cardinal.aleph0_le_continuum)
  have hB_ge : 𝔠 ≤ #Base := by
    have hinj : Function.Injective
        (fun z : Circle ↦ equivBase.symm (PointBlowUp.of (WedgeAt.inl z))) :=
      equivBase.symm.injective.comp (PointBlowUp.of_injective.comp WedgeAt.inl_injective)
    exact hC ▸ Cardinal.mk_le_of_injective hinj
  apply le_antisymm
  · change #(Base ⊕ ℕ) ≤ 𝔠
    rw [Cardinal.mk_sum, Cardinal.mk_nat]
    simp only [Cardinal.lift_uzero]
    calc #Base + ℵ₀ ≤ 𝔠 + ℵ₀ := by gcongr
      _ = 𝔠 := Cardinal.add_eq_left Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
  · change 𝔠 ≤ #(Base ⊕ ℕ)
    exact hB_ge.trans (Cardinal.mk_le_of_injective Sum.inl_injective)

/-- `OpenNatIndiscreteLoopCircle` is second countable. -/
theorem secondCountableTopology : SecondCountableTopology OpenNatIndiscreteLoopCircle :=
  OpenNatExtensionClosures.secondCountableTopology

/-- `OpenNatIndiscreteLoopCircle` is σ-compact. -/
theorem sigmaCompactSpace : SigmaCompactSpace OpenNatIndiscreteLoopCircle :=
  OpenNatExtensionClosures.sigmaCompactSpace

/-- `OpenNatIndiscreteLoopCircle` is locally compact. -/
theorem locallyCompactSpace : LocallyCompactSpace OpenNatIndiscreteLoopCircle :=
  OpenNatExtensionClosures.locallyCompactSpace

/-- `OpenNatIndiscreteLoopCircle` is coherent. -/
theorem coherentSpace : CoherentSpace OpenNatIndiscreteLoopCircle :=
  OpenNatExtensionClosures.coherentSpace

/-- `OpenNatIndiscreteLoopCircle` is of second category. -/
theorem not_isMeagre_univ : ¬IsMeagre (univ : Set OpenNatIndiscreteLoopCircle) := by
  have hW : ¬IsMeagre (univ : Set W) := not_isMeagre_univ_of_baireSpace
  have hPB : ¬IsMeagre (univ : Set (PointBlowUp W (WedgeAt.inr (-1 : Circle)))) :=
    PointBlowUpHelpers.not_isMeagre_univ hW
  have hB : ¬IsMeagre (univ : Set Base) :=
    not_isMeagre_univ_of_isOpenEmbedding equivBase.symm.isOpenEmbedding hPB
  exact OpenNatExtensionClosures.not_isMeagre_univ hB

/-- `OpenNatIndiscreteLoopCircle` has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet OpenNatIndiscreteLoopCircle := by
  rw [OpenNatExtensionClosures.hasCountableDispersionSet_iff]
  rw [Homeomorph.hasCountableDispersionSet_iff equivBase]
  -- Countable dispersion set of `Circle`: points with rational real or imaginary part.
  let DC : Set Circle := {z : Circle | ∃ q : ℚ, (z : ℂ).re = q ∨ (z : ℂ).im = q}
  have hDC_count : DC.Countable := by
    have hre : ∀ q : ℚ, {z : Circle | (z : ℂ).re = q}.Countable := fun q ↦ by
      have hfin : {z : Circle | (z : ℂ).re = q}.Finite := by
        let f : {z : Circle // (z : ℂ).re = q} → Bool := fun z ↦ decide (0 ≤ (z.val : ℂ).im)
        have hfinj : Function.Injective f := fun z₁ z₂ h ↦ by
          apply Subtype.ext; apply Subtype.ext; apply Complex.ext
          · exact z₁.property.trans z₂.property.symm
          · have h1 : (z₁.val : ℂ).re ^ 2 + (z₁.val : ℂ).im ^ 2 = 1 := by
              have := Complex.normSq_eq_norm_sq (z₁.val : ℂ)
              rw [Circle.norm_coe, one_pow, Complex.normSq_apply] at this; nlinarith
            have h2 : (z₂.val : ℂ).re ^ 2 + (z₂.val : ℂ).im ^ 2 = 1 := by
              have := Complex.normSq_eq_norm_sq (z₂.val : ℂ)
              rw [Circle.norm_coe, one_pow, Complex.normSq_apply] at this; nlinarith
            have hsq : (z₁.val : ℂ).im ^ 2 = (z₂.val : ℂ).im ^ 2 := by
              have hz1 : (z₁.val : ℂ).re = q := z₁.property
              have hz2 : (z₂.val : ℂ).re = q := z₂.property
              rw [hz1] at h1; rw [hz2] at h2; linarith
            rcases sq_eq_sq_iff_eq_or_eq_neg.1 hsq with heq | hneg
            · exact heq
            · have hd : (0 ≤ (z₁.val : ℂ).im) ↔ (0 ≤ (z₂.val : ℂ).im) := by
                simpa only [decide_eq_decide, f] using h
              by_cases hs : 0 ≤ (z₁.val : ℂ).im
              · have hs2 : 0 ≤ (z₂.val : ℂ).im := hd.1 hs
                linarith
              · push Not at hs
                have hs2 : (z₂.val : ℂ).im < 0 := lt_of_not_ge (fun h2 ↦ hs.not_ge (hd.2 h2))
                linarith
        exact Set.finite_coe_iff.1 (Finite.of_injective f hfinj)
      exact hfin.countable
    have him : ∀ q : ℚ, {z : Circle | (z : ℂ).im = q}.Countable := fun q ↦ by
      have hfin : {z : Circle | (z : ℂ).im = q}.Finite := by
        let f : {z : Circle // (z : ℂ).im = q} → Bool := fun z ↦ decide (0 ≤ (z.val : ℂ).re)
        have hfinj : Function.Injective f := fun z₁ z₂ h ↦ by
          apply Subtype.ext; apply Subtype.ext; apply Complex.ext
          · have h1 : (z₁.val : ℂ).re ^ 2 + (z₁.val : ℂ).im ^ 2 = 1 := by
              have := Complex.normSq_eq_norm_sq (z₁.val : ℂ)
              rw [Circle.norm_coe, one_pow, Complex.normSq_apply] at this; nlinarith
            have h2 : (z₂.val : ℂ).re ^ 2 + (z₂.val : ℂ).im ^ 2 = 1 := by
              have := Complex.normSq_eq_norm_sq (z₂.val : ℂ)
              rw [Circle.norm_coe, one_pow, Complex.normSq_apply] at this; nlinarith
            have hsq : (z₁.val : ℂ).re ^ 2 = (z₂.val : ℂ).re ^ 2 := by
              have hz1 : (z₁.val : ℂ).im = q := z₁.property
              have hz2 : (z₂.val : ℂ).im = q := z₂.property
              rw [hz1] at h1; rw [hz2] at h2; linarith
            rcases sq_eq_sq_iff_eq_or_eq_neg.1 hsq with heq | hneg
            · exact heq
            · have hd : (0 ≤ (z₁.val : ℂ).re) ↔ (0 ≤ (z₂.val : ℂ).re) := by
                simpa only [decide_eq_decide, f] using h
              by_cases hs : 0 ≤ (z₁.val : ℂ).re
              · have hs2 : 0 ≤ (z₂.val : ℂ).re := hd.1 hs
                linarith
              · push Not at hs
                have hs2 : (z₂.val : ℂ).re < 0 := lt_of_not_ge (fun h2 ↦ hs.not_ge (hd.2 h2))
                linarith
          · exact z₁.property.trans z₂.property.symm
        exact Set.finite_coe_iff.1 (Finite.of_injective f hfinj)
      exact hfin.countable
    have heq : DC = ⋃ q : ℚ, ({z : Circle | (z : ℂ).re = q} ∪ {z : Circle | (z : ℂ).im = q}) := by
      ext z; simp only [mem_ofPred_eq, mem_iUnion, mem_union, DC]
    rw [heq]
    exact countable_iUnion fun q ↦ (hre q).union (him q)
  have hDC_td : IsTotallyDisconnected DCᶜ := by
    intro s hs hsp x hx y hy
    by_contra hne
    have hneq : (x : ℂ) ≠ (y : ℂ) := fun h ↦ hne (Subtype.ext h)
    have hsplit : (x : ℂ).re ≠ (y : ℂ).re ∨ (x : ℂ).im ≠ (y : ℂ).im := by
      by_contra hall; push Not at hall
      exact hneq (Complex.ext hall.1 hall.2)
    rcases hsplit with hre | him
    · wlog hlt : (x : ℂ).re < (y : ℂ).re generalizing x y
      · exact this hy hx (Ne.symm hne) (Ne.symm hneq) hre.symm
          (lt_of_le_of_ne (not_lt.1 hlt) hre.symm)
      obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hlt
      let U : Set Circle := {z | (z : ℂ).re < q}
      let V : Set Circle := {z | (q : ℝ) < (z : ℂ).re}
      have hUo : IsOpen U :=
        isOpen_lt (Complex.continuous_re.comp continuous_subtypeVal) continuous_const
      have hVo : IsOpen V :=
        isOpen_lt continuous_const (Complex.continuous_re.comp continuous_subtypeVal)
      have hcov : s ⊆ U ∪ V := fun z hz ↦ by
        rcases lt_trichotomy (z : ℂ).re q with h1 | h2 | h3
        · exact Or.inl h1
        · exact False.elim (hs hz ⟨q, Or.inl h2⟩)
        · exact Or.inr h3
      obtain ⟨z, _, hzU, hzV⟩ := hsp U V hUo hVo hcov ⟨x, hx, hq1⟩ ⟨y, hy, hq2⟩
      exact not_lt_of_gt (show (z : ℂ).re < q from hzU) (show (q : ℝ) < (z : ℂ).re from hzV)
    · wlog hlt : (x : ℂ).im < (y : ℂ).im generalizing x y
      · exact this hy hx (Ne.symm hne) (Ne.symm hneq) him.symm
          (lt_of_le_of_ne (not_lt.1 hlt) him.symm)
      obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hlt
      let U : Set Circle := {z | (z : ℂ).im < q}
      let V : Set Circle := {z | (q : ℝ) < (z : ℂ).im}
      have hUo : IsOpen U :=
        isOpen_lt (Complex.continuous_im.comp continuous_subtypeVal) continuous_const
      have hVo : IsOpen V :=
        isOpen_lt continuous_const (Complex.continuous_im.comp continuous_subtypeVal)
      have hcov : s ⊆ U ∪ V := fun z hz ↦ by
        rcases lt_trichotomy (z : ℂ).im q with h1 | h2 | h3
        · exact Or.inl h1
        · exact False.elim (hs hz ⟨q, Or.inr h2⟩)
        · exact Or.inr h3
      obtain ⟨z, _, hzU, hzV⟩ := hsp U V hUo hVo hcov ⟨x, hx, hq1⟩ ⟨y, hy, hq2⟩
      exact not_lt_of_gt (show (z : ℂ).im < q from hzU) (show (q : ℝ) < (z : ℂ).im from hzV)
  let DW : Set W := insert WedgeAt.glue (WedgeAt.inl '' DC ∪ WedgeAt.inr '' DC)
  have hDW_count : DW.Countable := ((hDC_count.image _).union (hDC_count.image _)).insert _
  let DPB : Set (PointBlowUp W (WedgeAt.inr (-1 : Circle))) :=
    insert PointBlowUp.dup (PointBlowUp.of '' DW)
  refine ⟨DPB, (hDW_count.image _).insert _, fun s hs hsp x hx y hy ↦ ?_⟩
  have hret_sub : PointBlowUp.retract '' s ⊆ DWᶜ := by
    rintro _ ⟨z, hzs, rfl⟩ hmem
    cases z with
    | dup => exact hs hzs (mem_insert _ _)
    | of w => exact hs hzs (Or.inr ⟨w, hmem, rfl⟩)
  have hret_pre : IsPreconnected (PointBlowUp.retract '' s) :=
    hsp.image PointBlowUp.retract PointBlowUp.continuous_retract.continuousOn
  have hDW_td : IsTotallyDisconnected DWᶜ := by
    intro t ht htp a ha b hb
    -- `DWᶜ` is a disjoint union of two open sets `inl '' (DCᶜ \ {x₀})` and `inr '' (DCᶜ \ {1})`
    let O₁ : Set W := WedgeAt.inl ''
      {z : Circle | z ≠ ClosedPointWedge.canonicalBasepoint hasClosedPoint_circle}
    let O₂ : Set W := WedgeAt.inr '' {z : Circle | z ≠ (1 : Circle)}
    have hO₁ : IsOpen O₁ := WedgeAt.isOpen_image_inl_of_notMem isOpen_compl_singleton (by simp)
    have hO₂ : IsOpen O₂ := WedgeAt.isOpen_image_inr_of_notMem isOpen_compl_singleton (by simp)
    have hdisj : Disjoint O₁ O₂ := disjoint_left.2 fun w hw1 hw2 ↦ by
      obtain ⟨x₁, hx₁, rfl⟩ := hw1
      obtain ⟨x₂, hx₂, hxeq⟩ := hw2
      exact hx₁ ((WedgeAt.inl_eq_inr_iff.1 hxeq.symm).1)
    have hcov : t ⊆ O₁ ∪ O₂ := fun w hw ↦ by
      cases w with
      | glue => exact False.elim (ht hw (mem_insert _ _))
      | left z => exact Or.inl ⟨z.val, z.property, WedgeAt.inl_of_ne z.property⟩
      | right z => exact Or.inr ⟨z.val, z.property, WedgeAt.inr_of_ne z.property⟩
    have hcase : t ⊆ O₁ ∨ t ⊆ O₂ := by
      by_cases h1 : (t ∩ O₁).Nonempty
      · by_cases h2 : (t ∩ O₂).Nonempty
        · obtain ⟨w, _, hw1, hw2⟩ := htp O₁ O₂ hO₁ hO₂ hcov h1 h2
          exact False.elim (disjoint_left.1 hdisj hw1 hw2)
        · left; intro w hw
          rcases hcov hw with h | h
          · exact h
          · exact False.elim (h2 ⟨w, hw, h⟩)
      · right; intro w hw
        rcases hcov hw with h | h
        · exact False.elim (h1 ⟨w, hw, h⟩)
        · exact h
    rcases hcase with hsub | hsub
    · have h1 : WedgeAt.retractLeft '' t ⊆ DCᶜ := by
        rintro _ ⟨w, hwt, rfl⟩ hmem
        obtain ⟨z, hz, rfl⟩ := hsub hwt
        have hret : WedgeAt.retractLeft (WedgeAt.inl z : W) = z := by
          simp only [WedgeAt.retractLeft, WedgeAt.inl_of_ne hz, ne_eq]
        rw [hret] at hmem
        exact ht hwt (Or.inr (Or.inl ⟨z, hmem, rfl⟩))
      have heq := hDC_td _ h1 (htp.image _ WedgeAt.continuous_retractLeft.continuousOn)
        ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩
      obtain ⟨za, hza, rfl⟩ := hsub ha
      obtain ⟨zb, hzb, rfl⟩ := hsub hb
      have heq' : za = zb := by
        simpa only [WedgeAt.retractLeft, WedgeAt.inl_of_ne hza, ne_eq,
            WedgeAt.inl_of_ne hzb] using heq
      exact congrArg WedgeAt.inl heq'
    · have h2 : WedgeAt.retractRight '' t ⊆ DCᶜ := by
        rintro _ ⟨w, hwt, rfl⟩ hmem
        obtain ⟨z, hz, rfl⟩ := hsub hwt
        have hret : WedgeAt.retractRight (WedgeAt.inr z : W) = z := by
          simp only [WedgeAt.retractRight, WedgeAt.inr_of_ne hz, ne_eq]
        rw [hret] at hmem
        exact ht hwt (Or.inr (Or.inr ⟨z, hmem, rfl⟩))
      have heq := hDC_td _ h2 (htp.image _ WedgeAt.continuous_retractRight.continuousOn)
        ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩
      obtain ⟨za, hza, rfl⟩ := hsub ha
      obtain ⟨zb, hzb, rfl⟩ := hsub hb
      have heq' : za = zb := by
        simpa only [WedgeAt.retractRight, WedgeAt.inr_of_ne hza, ne_eq,
            WedgeAt.inr_of_ne hzb] using heq
      exact congrArg WedgeAt.inr heq'
  have hret_eq : PointBlowUp.retract x = PointBlowUp.retract y :=
    hDW_td _ hret_sub hret_pre ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩
  cases x with
  | dup => exact False.elim (hs hx (mem_insert _ _))
  | of wx =>
    cases y with
    | dup => exact False.elim (hs hy (mem_insert _ _))
    | of wy => exact congrArg PointBlowUp.of hret_eq

/-- `OpenNatIndiscreteLoopCircle` is not anticompact. -/
theorem not_anticompactSpace : ¬AnticompactSpace OpenNatIndiscreteLoopCircle :=
  OpenNatExtensionClosures.not_anticompactSpace

/-- `OpenNatIndiscreteLoopCircle` is not extremally disconnected. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected OpenNatIndiscreteLoopCircle :=
  OpenNatExtensionClosures.not_extremallyDisconnected IndiscreteLoopBlowUp.not_preirreducibleSpace

/-- `OpenNatIndiscreteLoopCircle` is not hyperconnected. -/
theorem not_preirreducibleSpace : ¬PreirreducibleSpace OpenNatIndiscreteLoopCircle :=
  OpenNatExtensionClosures.not_preirreducibleSpace IndiscreteLoopBlowUp.not_preirreducibleSpace

/-- `OpenNatIndiscreteLoopCircle` is not locally relatively compact. -/
theorem not_locallyRelativelyCompactSpace :
    ¬LocallyRelativelyCompactSpace OpenNatIndiscreteLoopCircle :=
  OpenNatExtensionClosures.not_locallyRelativelyCompactSpace

/-- `OpenNatIndiscreteLoopCircle` is not semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace OpenNatIndiscreteLoopCircle :=
  OpenNatExtensionClosures.not_semiregularSpace

end OpenNatIndiscreteLoopCircleClosures

/-! ## 6. `OpenNatIndiscreteLoopCube` -/

namespace OpenNatIndiscreteLoopCubeClosures

open TopologyByExample.OpenNatExtension
open OpenNatExtensionClosures PointBlowUpHelpers

private instance hasClosedPoint_cube : HasClosedPoint ContinuumCube :=
  ⟨fun _ ↦ 0, isClosed_singleton⟩

private abbrev Base := IndiscreteLoopBlowUp ContinuumCube
private abbrev W :=
  WedgeAt ContinuumCube Circle
    (ClosedPointWedge.canonicalBasepoint hasClosedPoint_cube) (1 : Circle)

private def equivBase : Base ≃ₜ PointBlowUp W (WedgeAt.inr (-1 : Circle)) :=
  IndiscreteLoopBlowUp.equivBlowUp

private instance compactSpace_W : CompactSpace W := wedge_compactSpace
private instance t2Space_W : T2Space W :=
  (WedgeAt.t2Space_iff isClosed_singleton isClosed_singleton).2 ⟨inferInstance, inferInstance⟩

private instance locallyCompact_base : LocallyCompactSpace Base := by
  have _ : LocallyCompactSpace (PointBlowUp W (WedgeAt.inr (-1 : Circle))) :=
    PointBlowUpHelpers.locallyCompactSpace
  exact equivBase.isOpenEmbedding.locallyCompactSpace

private instance coherent_base : CoherentSpace Base := by
  have _ : CoherentSpace W := coherentSpace_of_t2
  exact (Homeomorph.coherentSpace_iff equivBase).2 coherentSpace

private instance separable_base : SeparableSpace Base := by
  have _ : SeparableSpace ContinuumCube := ContinuumCube.separableSpace
  have _ : SeparableSpace W := wedge_separable
  exact (Homeomorph.separableSpace_iff equivBase).2 separableSpace

private instance infinite_base : Infinite Base := by
  have hinj : Function.Injective
      (fun x : ContinuumCube ↦ equivBase.symm (PointBlowUp.of (WedgeAt.inl x))) :=
    equivBase.symm.injective.comp (PointBlowUp.of_injective.comp WedgeAt.inl_injective)
  have _ : Infinite ContinuumCube := Infinite.of_injective
    (fun n : ℕ ↦ fun _ : unitInterval ↦ (⟨1 / ((n : ℝ) + 1), by positivity,
      (div_le_one (by positivity)).2 (by linarith)⟩ : unitInterval))
    fun m n h ↦ by
      have h1 := congrArg (fun f : ContinuumCube ↦ (f 0 : ℝ)) h
      simp only [one_div, inv_inj] at h1
      exact_mod_cast (show (m : ℝ) = (n : ℝ) by linarith)
  exact Infinite.of_injective _ hinj

/-- `OpenNatIndiscreteLoopCube` has cardinality `≤ 2 ^ 𝔠`. -/
theorem mk_le_two_pow_continuum : #OpenNatIndiscreteLoopCube ≤ 2 ^ 𝔠 := by
  have hCube : #ContinuumCube ≤ 2 ^ 𝔠 := ContinuumCube.cardinality.le
  have hC : #Circle ≤ 2 ^ 𝔠 := by
    calc #Circle ≤ #ℂ := Cardinal.mk_le_of_injective Subtype.val_injective
      _ = 𝔠 := Cardinal.mk_complex
      _ ≤ 2 ^ 𝔠 := (Cardinal.cantor 𝔠).le
  have hinf : ℵ₀ ≤ (2 ^ 𝔠 : Cardinal.{0}) :=
    Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le
  have hW : #W ≤ 2 ^ 𝔠 := by
    let f : ContinuumCube ⊕ Circle → W := Sum.elim WedgeAt.inl WedgeAt.inr
    have hf : Function.Surjective f := fun z ↦ by
      cases z with
      | glue => exact ⟨Sum.inr 1, by simp only [Sum.elim_inr, WedgeAt.inr, ↓reduceDIte, f]⟩
      | left x => exact ⟨Sum.inl x.val, WedgeAt.inl_of_ne x.property⟩
      | right y => exact ⟨Sum.inr y.val, WedgeAt.inr_of_ne y.property⟩
    calc #W ≤ #(ContinuumCube ⊕ Circle) := Cardinal.mk_le_of_surjective hf
      _ = #ContinuumCube + #Circle := by rw [Cardinal.mk_sum]; simp only [Cardinal.lift_uzero]
      _ ≤ 2 ^ 𝔠 + 2 ^ 𝔠 := by gcongr
      _ = 2 ^ 𝔠 := Cardinal.add_eq_self hinf
  have hB : #Base ≤ 2 ^ 𝔠 := by
    rw [Cardinal.mk_congr equivBase.toEquiv]
    let g : Option W → PointBlowUp W (WedgeAt.inr (-1 : Circle)) :=
      Option.elim' PointBlowUp.dup PointBlowUp.of
    have hg : Function.Surjective g := fun z ↦ by
      cases z with
      | dup => exact ⟨none, rfl⟩
      | of x => exact ⟨some x, rfl⟩
    calc #(PointBlowUp W (WedgeAt.inr (-1 : Circle))) ≤ #(Option W) :=
        Cardinal.mk_le_of_surjective hg
      _ = #W + 1 := by simp only [mk_option]
      _ ≤ 2 ^ 𝔠 + 1 := by gcongr
      _ = 2 ^ 𝔠 := Cardinal.add_eq_left hinf (one_le_aleph0.trans hinf)
  change #(Base ⊕ ℕ) ≤ 2 ^ 𝔠
  rw [Cardinal.mk_sum, Cardinal.mk_nat]
  simp only [Cardinal.lift_uzero]
  calc #Base + ℵ₀ ≤ 2 ^ 𝔠 + ℵ₀ := by gcongr
    _ = 2 ^ 𝔠 := Cardinal.add_eq_left hinf hinf

/-- `OpenNatIndiscreteLoopCube` does not have cardinality `𝔠`. -/
theorem mk_ne_continuum : #OpenNatIndiscreteLoopCube ≠ 𝔠 := by
  intro heq
  have hge : 2 ^ 𝔠 ≤ #OpenNatIndiscreteLoopCube := by
    have hinj2 : Function.Injective (fun x : ContinuumCube ↦
        inl (equivBase.symm (PointBlowUp.of (WedgeAt.inl x))) :
          ContinuumCube → OpenNatIndiscreteLoopCube) :=
      inl_injective.comp (equivBase.symm.injective.comp
        (PointBlowUp.of_injective.comp WedgeAt.inl_injective))
    rw [← ContinuumCube.cardinality]
    exact Cardinal.mk_le_of_injective hinj2
  rw [heq] at hge
  exact not_lt_of_ge hge (Cardinal.cantor 𝔠)

/-- `OpenNatIndiscreteLoopCube` is separable. -/
theorem separableSpace : SeparableSpace OpenNatIndiscreteLoopCube :=
  OpenNatExtensionClosures.separableSpace

/-- `OpenNatIndiscreteLoopCube` is σ-compact. -/
theorem sigmaCompactSpace : SigmaCompactSpace OpenNatIndiscreteLoopCube :=
  OpenNatExtensionClosures.sigmaCompactSpace

/-- `OpenNatIndiscreteLoopCube` is locally compact. -/
theorem locallyCompactSpace : LocallyCompactSpace OpenNatIndiscreteLoopCube :=
  OpenNatExtensionClosures.locallyCompactSpace

/-- `OpenNatIndiscreteLoopCube` is coherent. -/
theorem coherentSpace : CoherentSpace OpenNatIndiscreteLoopCube :=
  OpenNatExtensionClosures.coherentSpace

/-- `OpenNatIndiscreteLoopCube` is of second category. -/
theorem not_isMeagre_univ : ¬IsMeagre (univ : Set OpenNatIndiscreteLoopCube) := by
  have hW : ¬IsMeagre (univ : Set W) := not_isMeagre_univ_of_baireSpace
  have hPB : ¬IsMeagre (univ : Set (PointBlowUp W (WedgeAt.inr (-1 : Circle)))) :=
    PointBlowUpHelpers.not_isMeagre_univ hW
  have hB : ¬IsMeagre (univ : Set Base) :=
    not_isMeagre_univ_of_isOpenEmbedding equivBase.symm.isOpenEmbedding hPB
  exact OpenNatExtensionClosures.not_isMeagre_univ hB

/-- `OpenNatIndiscreteLoopCube` does not have countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace OpenNatIndiscreteLoopCube := by
  refine OpenNatExtensionClosures.not_countablyTightSpace fun hct ↦ ?_
  have hct_cube : CountablyTightSpace ContinuumCube := by
    have hinj : IsEmbedding (fun x : ContinuumCube ↦
        equivBase.symm (PointBlowUp.of (WedgeAt.inl x))) :=
      equivBase.symm.isEmbedding.comp (PointBlowUp.isEmbedding_of.comp
        (WedgeAt.isClosedEmbedding_inl isClosed_singleton).isEmbedding)
    refine ⟨fun A x hx ↦ ?_⟩
    have hx' : equivBase.symm (PointBlowUp.of (WedgeAt.inl x)) ∈
        closure ((fun y : ContinuumCube ↦ equivBase.symm (PointBlowUp.of (WedgeAt.inl y))) '' A) :=
      hinj.continuous.closure_preimage_subset _ (by rwa [preimage_image_eq A hinj.injective])
    obtain ⟨C, hCA, hCc, hxC⟩ := hct.out _ _ hx'
    refine ⟨(fun y : ContinuumCube ↦ equivBase.symm (PointBlowUp.of (WedgeAt.inl y))) ⁻¹' C,
      fun y hy ↦ hinj.injective.mem_set_image.1 (hCA hy),
      hCc.preimage hinj.injective, ?_⟩
    rw [mem_closure_iff]
    intro U hUo hxU
    obtain ⟨V, hVo, rfl⟩ := hinj.isInducing.isOpen_iff.1 hUo
    obtain ⟨z, hzV, hzC⟩ := mem_closure_iff.1 hxC V hVo hxU
    obtain ⟨y, hyA, rfl⟩ := hCA hzC
    exact ⟨y, hzV, hzC⟩
  -- `ContinuumCube` fails countable tightness: `{f | finite support}` has `1` in its closure.
  let A : Set ContinuumCube := {f | {r : unitInterval | f r ≠ 0}.Finite}
  have h1cl : (fun _ : unitInterval ↦ (1 : unitInterval)) ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo h1U
    rw [isOpen_pi_iff] at hUo
    obtain ⟨I, u, hu, hIu⟩ := hUo _ h1U
    let f : ContinuumCube := fun r ↦ if r ∈ I then 1 else 0
    have hfA : f ∈ A := I.finite_toSet.subset fun r hr ↦ by
      by_contra hrI
      simp only [ne_eq, ite_eq_right_iff, one_ne_zero, imp_false, Decidable.not_not,
          SetLike.setOfPred_mem_eq, hrI, f] at hr
    have hfU : f ∈ U := hIu fun r hr ↦ by
      have h1 : (1 : unitInterval) ∈ u r := (hu r hr).2
      have hr' : r ∈ I := Finset.mem_coe.1 hr
      change (if r ∈ I then (1 : unitInterval) else 0) ∈ u r
      simpa only [hr', ↓reduceIte] using h1
    exact ⟨f, hfU, hfA⟩
  obtain ⟨C, hCA, hCc, h1C⟩ := hct_cube.out A (fun _ ↦ 1) h1cl
  let S : Set unitInterval := ⋃ f ∈ C, {r : unitInterval | f r ≠ 0}
  have hSc : S.Countable := hCc.biUnion fun f hf ↦ (hCA hf).countable
  have hne : Sᶜ.Nonempty := by
    by_contra hempty
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hempty
    have h4 : #(unitInterval : Type) ≤ ℵ₀ := by
      rw [← Cardinal.mk_univ]
      exact Cardinal.le_aleph0_iff_set_countable.2 (hempty ▸ hSc)
    rw [show #(unitInterval : Type) = #(Icc (0 : ℝ) 1) from rfl,
      Cardinal.mk_Icc_real (by norm_num)] at h4
    exact not_lt_of_ge h4 Cardinal.aleph0_lt_continuum
  obtain ⟨r₀, hr₀⟩ := hne
  let U : Set ContinuumCube := {f | (f r₀ : ℝ) > 1 / 2}
  have hUo : IsOpen U :=
    isOpen_lt continuous_const (continuous_subtypeVal.comp (continuous_apply r₀))
  have h1U : (fun _ : unitInterval ↦ (1 : unitInterval)) ∈ U := by change (1 / 2 : ℝ) < 1; norm_num
  obtain ⟨f, hfU, hfC⟩ := mem_closure_iff.1 h1C U hUo h1U
  have hfr₀ : f r₀ = 0 := by
    by_contra hne0
    exact hr₀ (mem_biUnion hfC hne0)
  have hlt : (1 / 2 : ℝ) < (f r₀ : ℝ) := hfU
  rw [hfr₀] at hlt
  norm_num at hlt

/-- `OpenNatIndiscreteLoopCube` has no σ-locally finite base. -/
theorem not_sigmaLocallyFiniteBase : ¬SigmaLocallyFiniteBase OpenNatIndiscreteLoopCube :=
  OpenNatExtensionClosures.not_sigmaLocallyFiniteBase fun _ ↦
    not_countablyTightSpace (by
      have _ : SecondCountableTopology OpenNatIndiscreteLoopCube :=
        OpenNatExtensionClosures.secondCountableTopology
      have _ : FirstCountableTopology OpenNatIndiscreteLoopCube := inferInstance
      exact ⟨fun A x hx ↦ by
        obtain ⟨u, huA, hux⟩ := mem_closure_iff_seq_limit.1 hx
        exact ⟨range u, range_subset_iff.2 huA, countable_range u,
          mem_closure_of_tendsto hux (Eventually.of_forall fun n ↦ mem_range_self n)⟩⟩)

/-- `OpenNatIndiscreteLoopCube` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet OpenNatIndiscreteLoopCube := by
  intro ⟨D, hDc, hDt⟩
  -- Embed `unitInterval × unitInterval` into `ContinuumCube` and `OpenNatIndiscreteLoopCube`
  let emb : unitInterval × unitInterval → OpenNatIndiscreteLoopCube :=
    fun p ↦ inl (equivBase.symm (PointBlowUp.of (WedgeAt.inl
      (fun r : unitInterval ↦ if r = 0 then p.1 else if r = 1 then p.2 else 0))))
  have hemb_cont : Continuous emb := by
    refine continuous_inl.comp (equivBase.symm.continuous.comp
      (PointBlowUp.continuous_of.comp (WedgeAt.continuous_inl.comp (continuous_pi fun r ↦ ?_))))
    split_ifs
    · exact continuous_fst
    · exact continuous_snd
    · exact continuous_const
  have hemb_inj : Function.Injective emb := fun p q h ↦ by
    have h1 := WedgeAt.inl_injective (PointBlowUp.of_injective
      (equivBase.symm.injective (inl_injective h)))
    have h0 := congrFun h1 0
    have h2 := congrFun h1 1
    simp only [↓reduceIte, one_ne_zero] at h0 h2
    exact Prod.ext h0 h2
  let D' : Set (unitInterval × unitInterval) := emb ⁻¹' D
  have hD'c : D'.Countable := hDc.preimage hemb_inj
  have hunc : ¬(Set.univ : Set unitInterval).Countable := fun hc ↦ by
    have h4 : #(unitInterval : Type) ≤ ℵ₀ := by
      rw [← Cardinal.mk_univ]
      exact Cardinal.le_aleph0_iff_set_countable.2 hc
    rw [show #(unitInterval : Type) = #(Icc (0 : ℝ) 1) from rfl,
      Cardinal.mk_Icc_real (by norm_num)] at h4
    exact not_lt_of_ge h4 Cardinal.aleph0_lt_continuum
  let badX : Set unitInterval := Prod.fst '' D'
  let badY : Set unitInterval := Prod.snd '' D'
  have hXinf : badXᶜ.Infinite := fun hfin ↦
    hunc (by
      have : (Set.univ : Set unitInterval) = badXᶜ ∪ badX := (compl_union_self _).symm
      rw [this]
      exact hfin.countable.union (hD'c.image _))
  have hYne : badYᶜ.Nonempty := by
    by_contra hempty
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hempty
    exact hunc (hempty ▸ hD'c.image _)
  obtain ⟨a₁, ha₁, a₂, ha₂, ha₁₂⟩ := hXinf.nontrivial
  obtain ⟨b, hb⟩ := hYne
  let L : Set (unitInterval × unitInterval) :=
    ((Set.univ : Set unitInterval) ×ˢ ({b} : Set unitInterval))
  have hLsub : L ⊆ D'ᶜ := fun p hp hpD ↦ hb ⟨p, hpD, hp.2⟩
  have hLconn : IsPreconnected L := isPreconnected_univ.prod isPreconnected_singleton
  have himg_sub : emb '' L ⊆ Dᶜ := by
    rintro _ ⟨p, hp, rfl⟩
    exact hLsub hp
  have hss := hDt (emb '' L) himg_sub (hLconn.image emb hemb_cont.continuousOn)
  have heq := hemb_inj (hss ⟨(a₁, b), ⟨trivial, rfl⟩, rfl⟩ ⟨(a₂, b), ⟨trivial, rfl⟩, rfl⟩)
  exact ha₁₂ (congrArg Prod.fst heq)

/-- `OpenNatIndiscreteLoopCube` is not anticompact. -/
theorem not_anticompactSpace : ¬AnticompactSpace OpenNatIndiscreteLoopCube :=
  OpenNatExtensionClosures.not_anticompactSpace

/-- `OpenNatIndiscreteLoopCube` is not extremally disconnected. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected OpenNatIndiscreteLoopCube :=
  OpenNatExtensionClosures.not_extremallyDisconnected IndiscreteLoopBlowUp.not_preirreducibleSpace

/-- `OpenNatIndiscreteLoopCube` is not hyperconnected. -/
theorem not_preirreducibleSpace : ¬PreirreducibleSpace OpenNatIndiscreteLoopCube :=
  OpenNatExtensionClosures.not_preirreducibleSpace IndiscreteLoopBlowUp.not_preirreducibleSpace

/-- `OpenNatIndiscreteLoopCube` is not locally relatively compact. -/
theorem not_locallyRelativelyCompactSpace :
    ¬LocallyRelativelyCompactSpace OpenNatIndiscreteLoopCube :=
  OpenNatExtensionClosures.not_locallyRelativelyCompactSpace

/-- `OpenNatIndiscreteLoopCube` is not semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace OpenNatIndiscreteLoopCube :=
  OpenNatExtensionClosures.not_semiregularSpace

end OpenNatIndiscreteLoopCubeClosures

/-! ## 7. `OpenNatHewittStar` -/

namespace OpenNatHewittStarClosures

open TopologyByExample.OpenNatExtension
open OpenNatExtensionClosures
open HewittBaseCondensation DoubleJones CircleDoubledSequence

private abbrev B := HewittStarDoubledCircle

private instance infinite_B : Infinite B :=
  Infinite.of_injective (fun n : ℕ ↦ base HewittStarDoubledCircle.starAttach (twin n))
    (base_injective.comp fun _ _ h ↦ by cases h; rfl)

/-- `OpenNatHewittStar` has cardinality `𝔠`. -/
theorem mk_eq_continuum : #OpenNatHewittStar = 𝔠 := by
  have hC : #Circle = 𝔠 := by
    apply le_antisymm
    · calc #Circle ≤ #ℂ := Cardinal.mk_le_of_injective Subtype.val_injective
        _ = 𝔠 := Cardinal.mk_complex
    · have hinj : Function.Injective (fun x : Icc (0 : ℝ) 1 ↦ Circle.exp x.val) := fun x y h ↦
        Subtype.ext (Circle.exp_injOn_Icc (by linarith [Real.two_le_pi]) x.property y.property h)
      calc 𝔠 = #(Icc (0 : ℝ) 1) := (Cardinal.mk_Icc_real (by norm_num)).symm
        _ ≤ #Circle := Cardinal.mk_le_of_injective hinj
  have hCDS : #CircleDoubledSequence = 𝔠 := by
    let e : CircleDoubledSequence ≃ Circle ⊕ ℕ :=
      { toFun := fun | .pt z => .inl z | .twin n => .inr n
        invFun := fun | .inl z => .pt z | .inr n => .twin n
        left_inv := fun | .pt _ => rfl | .twin _ => rfl
        right_inv := fun | .inl _ => rfl | .inr _ => rfl }
    rw [Cardinal.mk_congr e, Cardinal.mk_sum, hC, Cardinal.mk_nat]
    simp only [Cardinal.lift_uzero]
    exact Cardinal.add_eq_left Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
  have hB : #B = 𝔠 := by
    let e : B ≃ RawPoint CircleDoubledSequence :=
      { toFun := fun | ⟨x⟩ => x
        invFun := fun x ↦ ⟨x⟩
        left_inv := fun | ⟨_⟩ => rfl
        right_inv := fun _ ↦ rfl }
    rw [Cardinal.mk_congr e, cardinal_rawPoint, Cardinal.mk_sum, hCDS, Cardinal.mk_real]
    simp only [Cardinal.lift_uzero]
    exact Cardinal.add_eq_self Cardinal.aleph0_le_continuum
  change #(B ⊕ ℕ) = 𝔠
  rw [Cardinal.mk_sum, hB, Cardinal.mk_nat]
  simp only [Cardinal.lift_uzero]
  exact Cardinal.add_eq_left Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum

/-- Every open neighbourhood of `tip b` in `BernsteinNiemytzkiCorkscrew.Space` contains a
point `gluing.chart k y` with `k` arbitrarily large (for `b = true`) or arbitrarily small
(for `b = false`). -/
private theorem exists_chart_mem_of_isOpen_tip {U : Set BernsteinNiemytzkiCorkscrew.Space}
    (hUo : IsOpen U) {b : Bool} (hb : tip b ∈ U) (y : Niemytzki) :
    ∀ M : ℤ, ∃ k : ℤ, (if b then M ≤ k else k ≤ M) ∧
      BernsteinNiemytzkiCorkscrew.gluing.chart k y ∈ U := by
  intro M
  have h := BernsteinNiemytzkiCorkscrew.gluing.isOpen_iff.1 hUo
  cases b with
  | false =>
    obtain ⟨N, hN⟩ := h.2.1 hb
    exact ⟨min M N, by simp, hN (min M N) (min_le_right M N) y⟩
  | true =>
    obtain ⟨N, hN⟩ := h.2.2 hb
    exact ⟨max M N, by simp only [↓reduceIte, le_sup_left], hN (max M N) (le_max_right M N) y⟩

/-- `HewittStarDoubledCircle` is meagre (`IsMeagre univ`). -/
private theorem isMeagre_hewitt : IsMeagre (Set.univ : Set B) := by
  rw [isMeagre_iff_countable_union_isNowhereDense]
  let S : Set (Set B) :=
    insert (range (base HewittStarDoubledCircle.starAttach))
      (range fun n : ℤ ↦ range (bandMap HewittStarDoubledCircle.starAttach n))
  refine ⟨S, ?_, (countable_range _).insert _, fun x _ ↦ ?_⟩
  · rintro s (rfl | ⟨n, rfl⟩)
    · change interior (closure (range (base HewittStarDoubledCircle.starAttach))) = ∅
      rw [isClosedEmbedding_base.isClosed_range.closure_eq]
      refine eq_empty_of_forall_notMem fun x hx ↦ ?_
      obtain ⟨b, rfl⟩ := interior_subset hx
      by_cases hb : b = HewittStarDoubledCircle.anchorBase
      · subst hb
        let i : CircleDoubledSequence ⊕ ℝ := .inr 0
        have hopen : IsOpen (copy HewittStarDoubledCircle.starAttach i ⁻¹'
            interior (range (base HewittStarDoubledCircle.starAttach))) :=
          isOpen_interior.preimage (continuous_copy i)
        have hneg : tip false ∈ copy HewittStarDoubledCircle.starAttach i ⁻¹'
            interior (range (base HewittStarDoubledCircle.starAttach)) := hx
        obtain ⟨k, _, hk⟩ := exists_chart_mem_of_isOpen_tip hopen hneg (Niemytzki.axisPt 0) 0
        obtain ⟨b', hb'⟩ := interior_subset hk
        cases hb'
      · let x₀ : HewittStarDoubledCircle.NonAnchor :=
          ⟨.base b, fun h ↦ hb (by cases h; rfl)⟩
        let i := HewittStarDoubledCircle.starEnum.symm (0, x₀)
        have hopen : IsOpen (copy HewittStarDoubledCircle.starAttach i ⁻¹'
            interior (range (base HewittStarDoubledCircle.starAttach))) :=
          isOpen_interior.preimage (continuous_copy i)
        have hpos : tip true ∈ copy HewittStarDoubledCircle.starAttach i ⁻¹'
            interior (range (base HewittStarDoubledCircle.starAttach)) := by
          change (⟨(HewittStarDoubledCircle.starAttach i).1⟩ : B) ∈
            interior (range (base HewittStarDoubledCircle.starAttach))
          have hi : (HewittStarDoubledCircle.starAttach i).1 = .base b := by
            simp only [HewittStarDoubledCircle.starAttach, ne_eq, Fin.isValue,
                Equiv.apply_symm_apply, i, x₀]
          rw [hi]
          exact hx
        obtain ⟨k, _, hk⟩ := exists_chart_mem_of_isOpen_tip hopen hpos (Niemytzki.axisPt 0) 0
        obtain ⟨b', hb'⟩ := interior_subset hk
        cases hb'
    · change interior (closure (range (bandMap HewittStarDoubledCircle.starAttach n))) = ∅
      rw [(closedEmbedding_bandMap n).isClosed_range.closure_eq]
      refine eq_empty_of_forall_notMem fun x hx ↦ ?_
      obtain ⟨⟨j, y⟩, rfl⟩ := interior_subset hx
      let x₀ : HewittStarDoubledCircle.NonAnchor :=
        ⟨.cork j (BernsteinNiemytzkiCorkscrew.gluing.slot n y) y, fun h ↦ by cases h⟩
      let i := HewittStarDoubledCircle.starEnum.symm (0, x₀)
      have hopen : IsOpen (copy HewittStarDoubledCircle.starAttach i ⁻¹'
          interior (range (bandMap HewittStarDoubledCircle.starAttach n))) :=
        isOpen_interior.preimage (continuous_copy i)
      have hpos : tip true ∈ copy HewittStarDoubledCircle.starAttach i ⁻¹'
          interior (range (bandMap HewittStarDoubledCircle.starAttach n)) := by
        have hcopy : copy HewittStarDoubledCircle.starAttach i (tip true) =
            bandMap HewittStarDoubledCircle.starAttach n ⟨j, y⟩ := by
          change (⟨(HewittStarDoubledCircle.starAttach i).1⟩ : B) =
            ⟨.cork j (BernsteinNiemytzkiCorkscrew.gluing.slot n y) y⟩
          simp only [HewittStarDoubledCircle.starAttach, ne_eq, Fin.isValue,
              Equiv.apply_symm_apply, i, x₀]
        have hmem : copy HewittStarDoubledCircle.starAttach i (tip true) ∈
            interior (range (bandMap HewittStarDoubledCircle.starAttach n)) := by
          rw [hcopy]
          exact hx
        exact hmem
      let y₀ : Niemytzki := Niemytzki.axisPt 0
      obtain ⟨k, hkM, hk⟩ := exists_chart_mem_of_isOpen_tip hopen hpos y₀ (n + 4)
      obtain ⟨⟨j', z'⟩, hjz⟩ := interior_subset hk
      have hjz' : (⟨.cork j' (BernsteinNiemytzkiCorkscrew.gluing.slot n z') z'⟩ : B) =
          ⟨.cork i (BernsteinNiemytzkiCorkscrew.gluing.slot k y₀) y₀⟩ := hjz
      obtain ⟨-, hslot, hz⟩ := RawPoint.cork.inj (Condensed.mk.inj hjz')
      subst hz
      have hge : n + 4 ≤ k := by simpa only [↓reduceIte] using hkM
      have hne_slot : BernsteinNiemytzkiCorkscrew.gluing.slot n y₀ ≠
          BernsteinNiemytzkiCorkscrew.gluing.slot k y₀ := by
        intro heq
        dsimp only [Data.slot] at heq
        split_ifs at heq <;> omega
      exact hne_slot hslot
  · have hcov := range_base_union_iUnion_band (attach := HewittStarDoubledCircle.starAttach)
    have hx : x ∈ range (base HewittStarDoubledCircle.starAttach) ∪
        ⋃ n : ℤ, range (bandMap HewittStarDoubledCircle.starAttach n) := hcov.symm ▸ trivial
    rcases hx with h1 | h2
    · exact mem_sUnion.2 ⟨_, mem_insert _ _, h1⟩
    · obtain ⟨n, hn⟩ := mem_iUnion.1 h2
      exact mem_sUnion.2 ⟨_, Or.inr ⟨n, rfl⟩, hn⟩

/-- `OpenNatHewittStar` is meagre (not of second category). -/
theorem isMeagre_univ : IsMeagre (Set.univ : Set OpenNatHewittStar) := by
  have hB := isMeagre_hewitt
  rw [isMeagre_iff_countable_union_isNowhereDense] at hB ⊢
  obtain ⟨S, hSnd, hSc, hcov⟩ := hB
  refine ⟨insert (range inr) ((fun s ↦ inl '' s) '' S), ?_, (hSc.image _).insert _, fun z _ ↦ ?_⟩
  · rintro t (rfl | ⟨s, hsS, rfl⟩)
    · change interior (closure (range (inr (B := B)))) = ∅
      have hcl : IsClosed (range (inr (B := B))) := by
        rw [← isOpen_compl_iff]
        have heq : (range (inr (B := B)))ᶜ = range (inl (B := B)) := by
          ext z; rcases z with b | n
          · exact ⟨fun _ ↦ ⟨b, rfl⟩, fun _ ⟨k, hk⟩ ↦ inl_ne_inr b k hk.symm⟩
          · exact ⟨fun h ↦ (h ⟨n, rfl⟩).elim, fun ⟨b, hb⟩ ↦ (inl_ne_inr b n hb).elim⟩
        rw [heq]; exact isOpenEmbedding_inl.isOpen_range
      rw [hcl.closure_eq]
      refine eq_empty_of_forall_notMem fun z hz ↦ ?_
      rcases z with b | n
      · obtain ⟨k, hk⟩ := interior_subset hz
        exact inl_ne_inr b k hk.symm
      · have hb : inl (HewittStarDoubledCircle.anchorPt) ∈ interior (range (inr (B := B))) :=
          (OpenNatExtension.isOpen_iff.1 isOpen_interior).2.2 ⟨n, hz⟩ _
        obtain ⟨k, hk⟩ := interior_subset hb
        exact inl_ne_inr _ k hk.symm
    · change interior (closure (inl '' s : Set OpenNatHewittStar)) = ∅
      refine eq_empty_of_forall_notMem fun z hz ↦ ?_
      have hsub : inl ⁻¹' interior (closure (inl '' s : Set OpenNatHewittStar)) ⊆ closure s := by
        intro b hb
        have hcl : inl b ∈ closure (inl '' s : Set OpenNatHewittStar) := interior_subset hb
        rw [mem_closure_iff]
        intro U hUo hbU
        obtain ⟨w, hw1, hw2⟩ :=
          mem_closure_iff.1 hcl (inl '' U) (isOpenEmbedding_inl.isOpenMap U hUo) ⟨b, hbU, rfl⟩
        obtain ⟨x, hxU, rfl⟩ := hw1
        obtain ⟨y, hys, hxy⟩ := hw2
        exact ⟨x, hxU, inl_injective hxy ▸ hys⟩
      have hopen : IsOpen (inl ⁻¹' interior (closure (inl '' s : Set OpenNatHewittStar))) :=
        isOpen_interior.preimage OpenNatExtension.continuous_inl
      have hne : (inl ⁻¹' interior (closure (inl '' s : Set OpenNatHewittStar))).Nonempty := by
        rcases z with b | n
        · exact ⟨b, hz⟩
        · exact ⟨HewittStarDoubledCircle.anchorPt,
            (OpenNatExtension.isOpen_iff.1 isOpen_interior).2.2 ⟨n, hz⟩ _⟩
      obtain ⟨b, hb⟩ := hne
      have hint : b ∈ interior (closure s) := interior_maximal hsub hopen hb
      have hempty : interior (closure s) = ∅ := hSnd s hsS
      exact (hempty ▸ hint : b ∈ (∅ : Set B))
  · rcases z with b | n
    · obtain ⟨s, hsS, hbs⟩ := mem_sUnion.1 (hcov (mem_univ b))
      exact mem_sUnion.2 ⟨inl '' s, Or.inr ⟨s, hsS, rfl⟩, b, hbs, rfl⟩
    · exact mem_sUnion.2 ⟨range inr, mem_insert _ _, n, rfl⟩

/-- `HewittStarDoubledCircle` is not locally compact (at `anchorPt`). -/
private theorem not_locallyCompact_hewitt : ¬LocallyCompactSpace B := by
  intro hlc
  obtain ⟨K, hKnhd, _, hKc⟩ :=
    hlc.local_compact_nhds HewittStarDoubledCircle.anchorPt Set.univ univ_mem
  obtain ⟨U, hUK, hUo, haU⟩ := mem_nhds_iff.1 hKnhd
  have hpick : ∀ r : ℝ, ∃ k : ℤ,
      copy HewittStarDoubledCircle.starAttach (.inr r)
        (BernsteinNiemytzkiCorkscrew.gluing.chart k (Niemytzki.axisPt 0)) ∈ U := fun r ↦ by
    have hopen : IsOpen (copy HewittStarDoubledCircle.starAttach (.inr r) ⁻¹' U) :=
      hUo.preimage (continuous_copy _)
    have hneg : tip false ∈ copy HewittStarDoubledCircle.starAttach (.inr r) ⁻¹' U := haU
    obtain ⟨k, _, hk⟩ := exists_chart_mem_of_isOpen_tip hopen hneg (Niemytzki.axisPt 0) 0
    exact ⟨k, hk⟩
  choose k hk using hpick
  let f : ℝ → B := fun r ↦
    copy HewittStarDoubledCircle.starAttach (.inr r)
      (BernsteinNiemytzkiCorkscrew.gluing.chart (k r) (Niemytzki.axisPt 0))
  have hfinj : Function.Injective f := fun r₁ r₂ h ↦ by
    have h1 := (RawPoint.cork.inj (Condensed.mk.inj h)).1
    exact Sum.inr.inj h1
  -- Every subset of `range f` is closed in `B`!
  have hcl_sub : ∀ S ⊆ range f, IsClosed S := fun S hS ↦ by
    rw [HewittBaseCondensation.isClosed_iff]
    refine ⟨?_, fun j ↦ ?_⟩
    · have hpre : base HewittStarDoubledCircle.starAttach ⁻¹' S = ∅ :=
        eq_empty_of_forall_notMem fun b hb ↦ by
          obtain ⟨r, hr⟩ := hS hb
          cases hr
      rw [hpre]; exact isClosed_empty
    · have hfin : (copy HewittStarDoubledCircle.starAttach j ⁻¹' S).Finite := by
        cases j with
        | inl b =>
          refine (show ({DoubleJones.Space.neg, .pos} :
              Set BernsteinNiemytzkiCorkscrew.Space).Finite by simp).subset ?_
          rintro (_ | _ | ⟨m, y⟩) hx
          · simp only [mem_insert_iff, mem_singleton_iff, reduceCtorEq, or_false]
          · simp only [mem_insert_iff, reduceCtorEq, mem_singleton_iff, or_true]
          · obtain ⟨r, hr⟩ := hS hx
            cases hr
        | inr r =>
          refine (show ({DoubleJones.Space.neg, .pos,
              BernsteinNiemytzkiCorkscrew.gluing.chart (k r) (Niemytzki.axisPt 0)} :
              Set BernsteinNiemytzkiCorkscrew.Space).Finite by simp).subset ?_
          rintro (_ | _ | ⟨m, y⟩) hx
          · simp only [mem_insert_iff, reduceCtorEq, mem_singleton_iff, false_or, true_or]
          · simp only [mem_insert_iff, reduceCtorEq, mem_singleton_iff, true_or, or_true]
          · obtain ⟨r', hr'⟩ := hS hx
            obtain ⟨hr_eq, hm_eq, hy_eq⟩ := RawPoint.cork.inj (Condensed.mk.inj hr')
            have hr'r : r' = r := Sum.inr.inj hr_eq
            subst hr'r; subst hm_eq; subst hy_eq
            exact Or.inr (Or.inr rfl)
      exact hfin.isClosed
  have hrf_sub : range f ⊆ K := by rintro _ ⟨r, rfl⟩; exact hUK (hk r)
  have hrf_comp : IsCompact (range f) := hKc.of_isClosed_subset (hcl_sub _ Subset.rfl) hrf_sub
  obtain ⟨t, ht⟩ := hrf_comp.elim_finite_subcover (fun r : ℝ ↦ (range f \ {f r})ᶜ)
    (fun r ↦ (hcl_sub _ sdiff_subset).isOpen_compl) (fun _ ⟨r, hr⟩ ↦ by
      subst hr
      exact mem_iUnion.2 ⟨r, fun h ↦ h.2 rfl⟩)
  have hsub : (Set.univ : Set ℝ) ⊆ t := fun r _ ↦ by
    obtain ⟨r', hr't, hr'mem⟩ := mem_iUnion₂.1 (ht ⟨r, rfl⟩)
    by_cases hrr' : r = r'
    · exact hrr' ▸ hr't
    · exact (hr'mem ⟨⟨r, rfl⟩, fun h ↦ hrr' (hfinj h)⟩).elim
  exact Cardinal.not_countable_real (t.finite_toSet.countable.mono hsub)

/-- `OpenNatHewittStar` is not locally compact. -/
theorem not_locallyCompactSpace : ¬LocallyCompactSpace OpenNatHewittStar :=
  OpenNatExtensionClosures.not_locallyCompactSpace not_locallyCompact_hewitt

/-- `HewittStarDoubledCircle` is not coherent. -/
private theorem not_coherent_hewitt : ¬CoherentSpace B := by
  classical
  intro hc
  have _ : T1Space B := HewittStarDoubledCircle.t1Space
  let f₁ : Circle → CircleDoubledSequence := pt
  let f₂ : Circle → CircleDoubledSequence := fun z ↦ if z = seqPt 0 then twin 0 else pt z
  have hf₁ : Continuous f₁ := by
    rw [continuous_def]
    intro U hU
    rw [Metric.isOpen_iff]
    intro z hz
    obtain ⟨ε, hε, hball⟩ := hU.1 z hz
    exact ⟨ε, hε, fun w hw ↦ hball (pt w) hw fun m _ h ↦ by cases h⟩
  have hf₂ : Continuous f₂ := by
    rw [continuous_def]
    intro U hU
    rw [Metric.isOpen_iff]
    intro z hz
    by_cases hz0 : z = seqPt 0
    · subst hz0
      have htw : twin 0 ∈ U := by simpa [f₂] using hz
      obtain ⟨ε, hε, hball⟩ := hU.2 0 htw
      refine ⟨ε, hε, fun w hw ↦ ?_⟩
      change f₂ w ∈ U
      by_cases hw0 : w = seqPt 0
      · simpa [f₂, hw0] using htw
      · have h1 := hball (pt w) hw (by intro h; exact hw0 (by cases h; rfl))
        simpa [f₂, hw0] using h1
    · have hpt : pt z ∈ U := by simpa [f₂, hz0] using hz
      obtain ⟨ε, hε, hball⟩ := hU.1 z hpt
      refine ⟨min ε (dist z (seqPt 0)), lt_min hε (dist_pos.2 hz0), fun w hw ↦ ?_⟩
      have hw0 : w ≠ seqPt 0 := fun h ↦ by
        rw [Metric.mem_ball, h, dist_comm] at hw
        exact not_lt_of_ge (min_le_right ε (dist z (seqPt 0))) hw
      have hwε : dist w z < ε := lt_of_lt_of_le (Metric.mem_ball.1 hw) (min_le_left _ _)
      have h1 := hball (pt w) hwε (fun m _ h ↦ by cases h)
      simpa [f₂, hw0] using h1
  let K₁ : Set B := range (base HewittStarDoubledCircle.starAttach ∘ f₁)
  let K₂ : Set B := range (base HewittStarDoubledCircle.starAttach ∘ f₂)
  have hK₁c : IsCompact K₁ := isCompact_range (continuous_base.comp hf₁)
  have hK₂c : IsCompact K₂ := isCompact_range (continuous_base.comp hf₂)
  have hsat : ∀ S : Set B, IsSaturated S := fun S ↦
    isSaturated_iff_forall_specLE.2 fun x hx y hxy ↦
      (specLE_iff_specializes.1 hxy).eq ▸ hx
  have h12 : IsCompact (K₁ ∩ K₂) := hc.isCompact_inter K₁ K₂ hK₁c (hsat K₁) hK₂c (hsat K₂)
  have hpre : IsCompact (base HewittStarDoubledCircle.starAttach ⁻¹' (K₁ ∩ K₂)) :=
    isClosedEmbedding_base.isCompact_preimage h12
  have hproj_cont : Continuous proj := by
    rw [continuous_def]
    intro U hU
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU z hz
      exact ⟨ε, hε, fun x hx _ ↦ hball hx⟩
    · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU (seqPt n) hn
      exact ⟨ε, hε, fun x hx _ ↦ hball hx⟩
  have hCcomp : IsCompact (proj '' (base HewittStarDoubledCircle.starAttach ⁻¹' (K₁ ∩ K₂))) :=
    hpre.image hproj_cont
  have heq : proj '' (base HewittStarDoubledCircle.starAttach ⁻¹' (K₁ ∩ K₂)) =
      ({seqPt 0}ᶜ : Set Circle) := by
    ext z
    constructor
    · rintro ⟨x, ⟨⟨z₁, hz₁⟩, ⟨z₂, hz₂⟩⟩, rfl⟩
      have hx1 : x = pt z₁ := (base_injective hz₁).symm
      have hx2 : x = f₂ z₂ := (base_injective hz₂).symm
      have hz2_ne : z₂ ≠ seqPt 0 := fun h ↦ by
        rw [hx1, h] at hx2
        simp only [↓reduceIte, reduceCtorEq, f₂] at hx2
      have hz12 : z₁ = z₂ := by
        rw [hx1] at hx2
        dsimp only [f₂] at hx2
        rw [ite_eq_right_iff.2 fun h ↦ (hz2_ne h).elim] at hx2
        cases hx2; rfl
      subst hx1; subst hz12
      exact hz2_ne
    · intro hz
      refine ⟨pt z, ⟨⟨z, rfl⟩, ⟨z, ?_⟩⟩, rfl⟩
      have hz' : z ≠ seqPt 0 := hz
      change base HewittStarDoubledCircle.starAttach (if z = seqPt 0 then twin 0 else pt z) = _
      simp only [hz', ↓reduceIte]
  rw [heq] at hCcomp
  have hopen : IsOpen ({seqPt 0} : Set Circle) := by
    simpa only [compl_compl] using hCcomp.isClosed.isOpen_compl
  have hopen_exp : IsOpen (Circle.exp ⁻¹' ({seqPt 0} : Set Circle)) :=
    hopen.preimage (by fun_prop)
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hopen_exp (seqAngle 0) rfl
  let θ := seqAngle 0 + min (ε / 2) (1 / 4)
  have hθ_ball : θ ∈ Metric.ball (seqAngle 0) ε := by
    rw [Metric.mem_ball, Real.dist_eq]
    dsimp only [θ]
    rw [add_sub_cancel_left, abs_of_pos (lt_min (by linarith) (by norm_num))]
    exact lt_of_le_of_lt (min_le_left _ _) (by linarith)
  have heq_pt : Circle.exp θ = seqPt 0 := hball hθ_ball
  have hlt : (1 : ℝ) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
  have hθ_mem : θ ∈ Icc (0 : ℝ) 1 := by
    have h0 : 0 < seqAngle 0 := by dsimp only [seqAngle]; positivity
    have hle : seqAngle 0 ≤ 1 / 4 := by
      dsimp only [seqAngle]; exact (div_le_div_iff₀ (by norm_num) (by norm_num)).2 (by norm_num)
    have hmin_pos : 0 < min (ε / 2) (1 / 4 : ℝ) := lt_min (by linarith) (by norm_num)
    exact ⟨by dsimp only [θ]; linarith,
      by dsimp only [θ]; linarith [min_le_right (ε / 2) (1 / 4 : ℝ)]⟩
  have h0_mem : seqAngle 0 ∈ Icc (0 : ℝ) 1 := by
    have h0 : 0 < seqAngle 0 := by dsimp only [seqAngle]; positivity
    have hle : seqAngle 0 ≤ 1 / 4 := by
      dsimp only [seqAngle]; exact (div_le_div_iff₀ (by norm_num) (by norm_num)).2 (by norm_num)
    exact ⟨h0.le, hle.trans (by norm_num)⟩
  have hθeq := Circle.exp_injOn_Icc hlt hθ_mem h0_mem heq_pt
  dsimp only [θ] at hθeq
  linarith [lt_min (by linarith : 0 < ε / 2) (by norm_num : (0 : ℝ) < 1 / 4)]

/-- `OpenNatHewittStar` is not coherent. -/
theorem not_coherentSpace : ¬CoherentSpace OpenNatHewittStar :=
  OpenNatExtensionClosures.not_coherentSpace not_coherent_hewitt

/-- `OpenNatHewittStar` is σ-compact. -/
theorem sigmaCompactSpace : SigmaCompactSpace OpenNatHewittStar :=
  OpenNatExtensionClosures.sigmaCompactSpace

/-- `OpenNatHewittStar` is not anticompact. -/
theorem not_anticompactSpace : ¬AnticompactSpace OpenNatHewittStar :=
  OpenNatExtensionClosures.not_anticompactSpace

/-- `OpenNatHewittStar` is not locally relatively compact. -/
theorem not_locallyRelativelyCompactSpace : ¬LocallyRelativelyCompactSpace OpenNatHewittStar :=
  OpenNatExtensionClosures.not_locallyRelativelyCompactSpace

/-- `OpenNatHewittStar` is not semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace OpenNatHewittStar :=
  OpenNatExtensionClosures.not_semiregularSpace

/-- For each `z : Circle` with `z ≠ -1`, the index of the 0-th corkscrew attached to `pt z`. -/
private def circleIdx (z : {z : Circle // z ≠ (-1 : Circle)}) : CircleDoubledSequence ⊕ ℝ :=
  HewittStarDoubledCircle.starEnum.symm
    (0, ⟨.base (pt z.val), fun h ↦ z.property (CircleDoubledSequence.pt.inj (RawPoint.base.inj h))⟩)

private theorem circleIdx_injective : Function.Injective circleIdx := fun z₁ z₂ h ↦ by
  have h1 := HewittStarDoubledCircle.starEnum.symm.injective h
  have h2 := congrArg (fun p : Fin 3 × HewittStarDoubledCircle.NonAnchor ↦ p.2.val) h1
  exact Subtype.ext (CircleDoubledSequence.pt.inj (RawPoint.base.inj h2))

open Classical in
/-- The open set grown from the interior of corkscrew `circleIdx z`. -/
private def branchOpen (z : {z : Circle // z ≠ (-1 : Circle)}) : Set B :=
  grow HewittStarDoubledCircle.starAttach ∅
    (fun j ↦ if j = circleIdx z then
      ({DoubleJones.Space.neg, DoubleJones.Space.pos} : Set BernsteinNiemytzkiCorkscrew.Space)ᶜ
      else ∅)
    (fun _ b ↦ endTail b)

private theorem isOpen_endTail' (b : Bool) : IsOpen (endTail b) := by
  let h := t2_separation
    (show (DoubleJones.Space.neg : BernsteinNiemytzkiCorkscrew.Space) ≠ .pos by intro h; cases h)
  cases b
  · exact h.choose_spec.choose_spec.1
  · exact h.choose_spec.choose_spec.2.1

private theorem tip_mem_endTail_iff' (b c : Bool) : tip c ∈ endTail b ↔ c = b := by
  let h := t2_separation
    (show (DoubleJones.Space.neg : BernsteinNiemytzkiCorkscrew.Space) ≠ .pos by intro h; cases h)
  have hneg : tip false ∈ endTail false := h.choose_spec.choose_spec.2.2.1
  have hpos : tip true ∈ endTail true := h.choose_spec.choose_spec.2.2.2.1
  have hdisj : Disjoint (endTail false) (endTail true) := h.choose_spec.choose_spec.2.2.2.2
  cases b <;> cases c
  · simp only [hneg]
  · simp only [disjoint_right.mp hdisj hpos, Bool.true_eq_false]
  · simp only [disjoint_left.mp hdisj hneg, Bool.false_eq_true]
  · simp only [hpos]

private theorem isOpen_branchOpen (z : {z : Circle // z ≠ (-1 : Circle)}) :
    IsOpen (branchOpen z) := by
  classical
  unfold branchOpen
  refine isOpen_grow (fun j c ↦ ?_) (fun _ b c ↦ tip_mem_endTail_iff' b c)
    isOpen_empty (fun j ↦ ?_) (fun _ b ↦ isOpen_endTail' b)
  · by_cases h : j = circleIdx z
    · simp only [h, ↓reduceIte]; cases c <;> simp [tip]
    · simp only [h, ↓reduceIte]; exact notMem_empty _
  · by_cases h : j = circleIdx z
    · simp only [h, ↓reduceIte]; exact (isClosed_singleton.union isClosed_singleton).isOpen_compl
    · simp only [h, ↓reduceIte]; exact isOpen_empty

private theorem branchOpen_no_base {z : {z : Circle // z ≠ (-1 : Circle)}} {p : B}
    (hp : p ∈ branchOpen z) :
    ∀ b : CircleDoubledSequence, p ≠ base HewittStarDoubledCircle.starAttach b := by
  induction hp with
  | baseSeed _ hb => exact False.elim hb
  | corkSeed _ _ _ _ => intro _ heq; cases heq
  | child _ _ _ _ _ _ _ => intro _ heq; cases heq

private theorem branchOpen_disjoint {z₁ z₂ : {z : Circle // z ≠ (-1 : Circle)}} (hne : z₁ ≠ z₂) :
    Disjoint (branchOpen z₁) (branchOpen z₂) := by
  refine disjoint_left.2 fun p hp₁ hp₂ ↦ hne ?_
  induction hp₁ with
  | baseSeed _ hb => exact False.elim hb
  | corkSeed j k y hx =>
    have hj : j = circleIdx z₁ := by
      by_contra h
      simp only [h, ↓reduceIte] at hx
      exact notMem_empty _ hx
    subst hj
    cases hp₂ with
    | corkSeed _ _ _ hx' =>
      have hj' : circleIdx z₁ = circleIdx z₂ := by
        by_contra h
        simp only [h, ↓reduceIte] at hx'
        exact notMem_empty _ hx'
      exact circleIdx_injective hj'
    | child _ _ _ b' hanch _ =>
      cases b' with
      | false =>
        exact (branchOpen_no_base hanch HewittStarDoubledCircle.anchorBase rfl).elim
      | true =>
        have h1 : anchor HewittStarDoubledCircle.starAttach (circleIdx z₁) true =
            base HewittStarDoubledCircle.starAttach (pt z₁.val) := by
          change (⟨(HewittStarDoubledCircle.starAttach (circleIdx z₁)).1⟩ : B) = ⟨.base _⟩
          simp only [HewittStarDoubledCircle.starAttach, ne_eq, circleIdx, Fin.isValue,
              Equiv.apply_symm_apply]
        exact (branchOpen_no_base hanch (pt z₁.val) h1).elim
  | child j k y b hanch _ ih =>
    cases b with
    | false =>
      exact (branchOpen_no_base hanch HewittStarDoubledCircle.anchorBase rfl).elim
    | true =>
      cases hp₂ with
      | corkSeed _ _ _ hx' =>
        have hj' : j = circleIdx z₂ := by
          by_contra h
          simp only [h, ↓reduceIte] at hx'
          exact notMem_empty _ hx'
        subst hj'
        have h1 : anchor HewittStarDoubledCircle.starAttach (circleIdx z₂) true =
            base HewittStarDoubledCircle.starAttach (pt z₂.val) := by
          change (⟨(HewittStarDoubledCircle.starAttach (circleIdx z₂)).1⟩ : B) = ⟨.base _⟩
          simp only [HewittStarDoubledCircle.starAttach, ne_eq, circleIdx, Fin.isValue,
              Equiv.apply_symm_apply]
        exact (branchOpen_no_base hanch (pt z₂.val) h1).elim
      | child _ _ _ b' hanch' _ =>
        cases b' with
        | false =>
          exact (branchOpen_no_base hanch' HewittStarDoubledCircle.anchorBase rfl).elim
        | true => exact ih hanch'

private theorem mem_branchOpen_chart (z : {z : Circle // z ≠ (-1 : Circle)}) (y : Niemytzki) :
    copy HewittStarDoubledCircle.starAttach (circleIdx z)
      (BernsteinNiemytzkiCorkscrew.gluing.chart 0 y) ∈ branchOpen z := by
  refine Reached.corkSeed (circleIdx z) (BernsteinNiemytzkiCorkscrew.gluing.slot 0 y) y ?_
  simp only [↓reduceIte, mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or]
  exact ⟨(fun h ↦ by cases h), (fun h ↦ by cases h)⟩

private theorem not_ccc_hewitt :
    ¬(∀ S : Set (Set B), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  let ι := {z : Circle // z ≠ (-1 : Circle)}
  have hinj : Function.Injective branchOpen := fun z₁ z₂ h ↦ by
    by_contra hne
    have hmem := mem_branchOpen_chart z₁ (Niemytzki.axisPt 0)
    exact disjoint_left.1 (branchOpen_disjoint hne) hmem (h ▸ hmem)
  have hcount : (range branchOpen).Countable := by
    apply hccc
    · rintro _ ⟨z, rfl⟩
      exact ⟨isOpen_branchOpen z, ⟨_, mem_branchOpen_chart z (Niemytzki.axisPt 0)⟩⟩
    · rintro _ ⟨z₁, rfl⟩ _ ⟨z₂, rfl⟩ hne
      exact branchOpen_disjoint fun h ↦ hne (congrArg branchOpen h)
  have hιc : (Set.univ : Set ι).Countable := by
    simpa only [ne_eq, preimage_range] using hcount.preimage hinj
  have hCc : Countable Circle := by
    classical
    have _ : Countable ι := Set.countable_univ_iff.1 hιc
    have hsurj : Function.Surjective (Option.elim' (-1 : Circle) Subtype.val : Option ι → Circle) :=
      fun z ↦ if hz : z = -1 then ⟨none, hz.symm⟩ else ⟨some ⟨z, hz⟩, rfl⟩
    exact hsurj.countable
  have hle : #Circle ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.2 hCc
  have hge : 𝔠 ≤ #Circle := by
    have hinj' : Function.Injective (fun x : Icc (0 : ℝ) 1 ↦ Circle.exp x.val) := fun x y h ↦
      Subtype.ext (Circle.exp_injOn_Icc (by linarith [Real.two_le_pi]) x.property y.property h)
    calc 𝔠 = #(Icc (0 : ℝ) 1) := (Cardinal.mk_Icc_real (by norm_num)).symm
      _ ≤ #Circle := Cardinal.mk_le_of_injective hinj'
  exact not_lt_of_ge (hge.trans hle) Cardinal.aleph0_lt_continuum

/-- `OpenNatHewittStar` fails the countable chain condition. -/
theorem not_ccc :
    ¬(∀ S : Set (Set OpenNatHewittStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :=
  OpenNatExtensionClosures.not_ccc not_ccc_hewitt

private theorem not_preirreducible_hewitt : ¬PreirreducibleSpace B := fun hp ↦ by
  let z₁ : {z : Circle // z ≠ (-1 : Circle)} := ⟨1, by
    intro h; have := congrArg Subtype.val h; change (1 : ℂ) = -1 at this; norm_num at this⟩
  let z₂ : {z : Circle // z ≠ (-1 : Circle)} := ⟨Circle.exp (Real.pi / 2), by
    intro h; have := congrArg (fun c : Circle ↦ (c : ℂ).re) h
    rw [Circle.coe_exp, Complex.exp_ofReal_mul_I_re, Real.cos_pi_div_two] at this
    change (0 : ℝ) = -1 at this; norm_num at this⟩
  have hne : z₁ ≠ z₂ := fun h ↦ by
    have := congrArg (fun z : {z : Circle // z ≠ (-1 : Circle)} ↦ (z.val : ℂ).re) h
    rw [Circle.coe_exp, Complex.exp_ofReal_mul_I_re, Real.cos_pi_div_two] at this
    change (1 : ℝ) = 0 at this; norm_num at this
  obtain ⟨p, _, hp1, hp2⟩ := hp.isPreirreducible_univ (branchOpen z₁) (branchOpen z₂)
    (isOpen_branchOpen z₁) (isOpen_branchOpen z₂)
    ⟨_, trivial, mem_branchOpen_chart z₁ (Niemytzki.axisPt 0)⟩
    ⟨_, trivial, mem_branchOpen_chart z₂ (Niemytzki.axisPt 0)⟩
  exact disjoint_left.1 (branchOpen_disjoint hne) hp1 hp2

/-- `OpenNatHewittStar` is not hyperconnected. -/
theorem not_preirreducibleSpace : ¬PreirreducibleSpace OpenNatHewittStar :=
  OpenNatExtensionClosures.not_preirreducibleSpace not_preirreducible_hewitt

/-- `OpenNatHewittStar` is not extremally disconnected. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected OpenNatHewittStar :=
  OpenNatExtensionClosures.not_extremallyDisconnected not_preirreducible_hewitt

/-- `OpenNatHewittStar` has no σ-locally finite base. -/
theorem not_sigmaLocallyFiniteBase : ¬SigmaLocallyFiniteBase OpenNatHewittStar :=
  OpenNatExtensionClosures.not_sigmaLocallyFiniteBase fun _ ↦
    not_ccc_hewitt fun S hSo hSdj ↦ by
      obtain ⟨D, hDc, hDd⟩ := exists_countable_dense B
      have hpick : ∀ s : S, ∃ d ∈ D, d ∈ s.val := fun s ↦
        let ⟨x, hx1, hx2⟩ := dense_iff_inter_open.1 hDd s.val (hSo s.val s.property).1
          (hSo s.val s.property).2
        ⟨x, hx2, hx1⟩
      choose f hfD hfs using hpick
      have hfinj : Function.Injective f := fun s₁ s₂ h ↦ by
        by_contra hne
        have hsne : s₁.val ≠ s₂.val := fun h' ↦ hne (Subtype.ext h')
        exact disjoint_left.1 (hSdj s₁.property s₂.property hsne) (hfs s₁) (h ▸ hfs s₂)
      have _ : Countable D := hDc.to_subtype
      have _ : Countable S := Function.Injective.countable
        (f := fun s : S ↦ (⟨f s, hfD s⟩ : D)) fun s₁ s₂ h ↦ hfinj (congrArg Subtype.val h)
      exact Set.countable_coe_iff.1 inferInstance

/-- `OpenNatHewittStar` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet OpenNatHewittStar := by
  rw [OpenNatExtensionClosures.hasCountableDispersionSet_iff]
  intro ⟨D, hDc, hDt⟩
  let ι := {z : Circle // z ≠ (-1 : Circle)}
  -- Some `branchOpen z` is disjoint from `D` (since `branchOpen z` are uncountably many).
  have hex : ∃ z : ι, Disjoint (branchOpen z) D := by
    by_contra hall; push Not at hall
    have hpick : ∀ z : ι, ∃ d ∈ D, d ∈ branchOpen z := fun z ↦ by
      have hne : (branchOpen z ∩ D).Nonempty := Set.not_disjoint_iff_nonempty_inter.1 (hall z)
      obtain ⟨d, hd1, hd2⟩ := hne
      exact ⟨d, hd2, hd1⟩
    choose f hfD hfB using hpick
    have hfinj : Function.Injective f := fun z₁ z₂ h ↦ by
      by_contra hne
      exact disjoint_left.1 (branchOpen_disjoint hne) (hfB z₁) (h ▸ hfB z₂)
    have _ : Countable D := hDc.to_subtype
    have _ : Countable ι := Function.Injective.countable
      (f := fun z : ι ↦ (⟨f z, hfD z⟩ : D)) fun z₁ z₂ h ↦ hfinj (congrArg Subtype.val h)
    have hCc : Countable Circle := by
      classical
      have hsurj : Function.Surjective
          (Option.elim' (-1 : Circle) Subtype.val : Option ι → Circle) :=
        fun z ↦ if hz : z = -1 then ⟨none, hz.symm⟩ else ⟨some ⟨z, hz⟩, rfl⟩
      exact hsurj.countable
    have hle : #Circle ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.2 hCc
    have hge : 𝔠 ≤ #Circle := by
      have hinj' : Function.Injective (fun x : Icc (0 : ℝ) 1 ↦ Circle.exp x.val) := fun x y h ↦
        Subtype.ext (Circle.exp_injOn_Icc (by linarith [Real.two_le_pi]) x.property y.property h)
      calc 𝔠 = #(Icc (0 : ℝ) 1) := (Cardinal.mk_Icc_real (by norm_num)).symm
        _ ≤ #Circle := Cardinal.mk_le_of_injective hinj'
    exact not_lt_of_ge (hge.trans hle) Cardinal.aleph0_lt_continuum
  obtain ⟨z, hzD⟩ := hex
  -- The upper half-plane inside `gluing.chart 0` of `copy (circleIdx z)` is a connected
  -- non-subsingleton subset of `branchOpen z ⊆ Dᶜ`.
  let emb : ℝ → B := fun t ↦
    copy HewittStarDoubledCircle.starAttach (circleIdx z)
      (BernsteinNiemytzkiCorkscrew.gluing.chart 0 (Niemytzki.ofPlane (0, t)))
  have hemb_cont : Continuous emb :=
    (continuous_copy _).comp ((BernsteinNiemytzkiCorkscrew.gluing.continuous_chart 0).comp
      (Niemytzki.continuous_ofPlane_vertical 0))
  have hsub : range emb ⊆ Dᶜ := by
    rintro _ ⟨t, rfl⟩ hd
    exact disjoint_left.1 hzD (mem_branchOpen_chart z _) hd
  have hss := hDt (range emb) hsub (isPreconnected_range hemb_cont)
  have heq := hss ⟨1, rfl⟩ ⟨2, rfl⟩
  have h1 := (RawPoint.cork.inj (Condensed.mk.inj heq)).2.2
  have h2 := congrArg (fun y : Niemytzki ↦ (Niemytzki.toPlane y).2) h1
  simp only [zero_le_one, Niemytzki.toPlane_ofPlane, Nat.ofNat_nonneg, OfNat.one_ne_ofNat] at h2

/-- `CircleDoubledSequence` is sequential (in fact first countable). -/
private theorem sequentialSpace_circleDoubled : SequentialSpace CircleDoubledSequence := by
  refine ⟨fun s hs ↦ ?_⟩
  rw [← isOpen_compl_iff]
  refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
  · by_contra hno; push Not at hno
    have hex : ∀ k : ℕ, ∃ x : CircleDoubledSequence,
        dist (proj x) z < 1 / ((k : ℝ) + 1) ∧ (∀ m, z = seqPt m → x ≠ twin m) ∧ x ∈ s := fun k ↦ by
      obtain ⟨x, hx1, hx2, hx3⟩ := hno (1 / ((k : ℝ) + 1)) (by positivity)
      exact ⟨x, hx1, hx2, not_not.1 hx3⟩
    choose u hu1 hu2 hu3 using hex
    have htend : Tendsto u atTop (𝓝 (pt z)) := by
      rw [tendsto_nhds]
      intro U hUo hzU
      obtain ⟨ε, hε, hball⟩ := hUo.1 z hzU
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
      exact eventually_atTop.2 ⟨N, fun k hk ↦
        hball (u k) ((hu1 k).trans (lt_of_le_of_lt
          (one_div_le_one_div_of_le (by positivity)
            (by exact_mod_cast Nat.add_le_add_right hk 1))
          hN)) (hu2 k)⟩
    exact hz (hs (fun k ↦ hu3 k) htend)
  · by_contra hno; push Not at hno
    have hex : ∀ k : ℕ, ∃ x : CircleDoubledSequence,
        dist (proj x) (seqPt n) < 1 / ((k : ℝ) + 1) ∧ x ≠ pt (seqPt n) ∧ x ∈ s := fun k ↦ by
      obtain ⟨x, hx1, hx2, hx3⟩ := hno (1 / ((k : ℝ) + 1)) (by positivity)
      exact ⟨x, hx1, hx2, not_not.1 hx3⟩
    choose u hu1 hu2 hu3 using hex
    have htend : Tendsto u atTop (𝓝 (twin n)) := by
      rw [tendsto_nhds]
      intro U hUo hnU
      obtain ⟨ε, hε, hball⟩ := hUo.2 n hnU
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
      exact eventually_atTop.2 ⟨N, fun k hk ↦
        hball (u k) ((hu1 k).trans (lt_of_le_of_lt
          (one_div_le_one_div_of_le (by positivity)
            (by exact_mod_cast Nat.add_le_add_right hk 1))
          hN)) (hu2 k)⟩
    exact hn (hs (fun k ↦ hu3 k) htend)

/-- `BernsteinNiemytzkiCorkscrew.Space` is sequential. -/
private theorem sequentialSpace_corkscrew :
    SequentialSpace BernsteinNiemytzkiCorkscrew.Space := by
  refine ⟨fun s hs ↦ ?_⟩
  rw [← isOpen_compl_iff]
  rw [BernsteinNiemytzkiCorkscrew.gluing.isOpen_iff]
  refine ⟨fun n ↦ ?_, fun hneg ↦ ?_, fun hpos ↦ ?_⟩
  · rw [preimage_compl, isOpen_compl_iff]
    refine IsSeqClosed.isClosed ?_
    intro u y hu huy
    exact hs (fun k ↦ hu k)
      (((BernsteinNiemytzkiCorkscrew.gluing.continuous_chart n).tendsto y).comp huy)
  · by_contra hno; push Not at hno
    have hex : ∀ m : ℕ, ∃ k ≤ -(m : ℤ), ∃ y : Niemytzki,
        BernsteinNiemytzkiCorkscrew.gluing.chart k y ∈ s := fun m ↦ by
      obtain ⟨k, hk, y, hy⟩ := hno (-(m : ℤ))
      exact ⟨k, hk, y, not_not.1 hy⟩
    choose k hk y hy using hex
    have htend : Tendsto (fun m ↦ BernsteinNiemytzkiCorkscrew.gluing.chart (k m) (y m))
        atTop (𝓝 DoubleJones.Space.neg) := by
      rw [tendsto_nhds]
      intro U hUo hnegU
      obtain ⟨N, hN⟩ := (BernsteinNiemytzkiCorkscrew.gluing.isOpen_iff.1 hUo).2.1 hnegU
      refine eventually_atTop.2 ⟨(-N).toNat, fun m hm ↦ hN (k m) ?_ (y m)⟩
      have h1 : -(m : ℤ) ≤ N := by omega
      exact (hk m).trans h1
    exact hneg (hs hy htend)
  · by_contra hno; push Not at hno
    have hex : ∀ m : ℕ, ∃ k ≥ (m : ℤ), ∃ y : Niemytzki,
        BernsteinNiemytzkiCorkscrew.gluing.chart k y ∈ s := fun m ↦ by
      obtain ⟨k, hk, y, hy⟩ := hno (m : ℤ)
      exact ⟨k, hk, y, not_not.1 hy⟩
    choose k hk y hy using hex
    have htend : Tendsto (fun m ↦ BernsteinNiemytzkiCorkscrew.gluing.chart (k m) (y m))
        atTop (𝓝 DoubleJones.Space.pos) := by
      rw [tendsto_nhds]
      intro U hUo hposU
      obtain ⟨N, hN⟩ := (BernsteinNiemytzkiCorkscrew.gluing.isOpen_iff.1 hUo).2.2 hposU
      refine eventually_atTop.2 ⟨N.toNat, fun m hm ↦ hN (k m) ?_ (y m)⟩
      have h1 : N ≤ (m : ℤ) := by omega
      exact h1.trans (hk m)
    exact hpos (hs hy htend)

/-- `OpenNatHewittStar` is sequential. -/
theorem sequentialSpace : SequentialSpace OpenNatHewittStar := by
  have _ : SequentialSpace B := by
    have _ := sequentialSpace_circleDoubled
    have _ := sequentialSpace_corkscrew
    refine ⟨fun s hs ↦ ?_⟩
    rw [HewittBaseCondensation.isClosed_iff]
    refine ⟨IsSeqClosed.isClosed fun u b hu hub ↦ hs hu ((continuous_base.tendsto b).comp hub),
      fun i ↦ IsSeqClosed.isClosed fun u x hu hux ↦
        hs hu (((continuous_copy i).tendsto x).comp hux)⟩
  exact OpenNatExtensionClosures.sequentialSpace

/-- `HewittStarDoubledCircle` is not Fréchet–Urysohn (at `base (pt 1)`). -/
private theorem not_frechetUrysohn_hewitt : ¬FrechetUrysohnSpace B := by
  intro hfu
  have hne_neg1 : ∀ n : ℕ, seqPt n ≠ (-1 : Circle) := fun n h ↦ by
    have hre : 0 < (seqPt n : ℂ).re := by
      rw [seqPt, Circle.coe_exp, Complex.exp_ofReal_mul_I_re]
      apply Real.cos_pos_of_mem_Ioo
      have h0 : 0 < seqAngle n := by dsimp only [seqAngle]; positivity
      have hle : seqAngle n ≤ 1 / 4 := by
        dsimp only [seqAngle]; exact (div_le_div_iff₀ (by positivity) (by norm_num)).2 (by linarith)
      exact ⟨by linarith [Real.two_le_pi], by linarith [Real.two_le_pi]⟩
    rw [h] at hre
    change (0 : ℝ) < -1 at hre
    norm_num at hre
  let idx (n : ℕ) : CircleDoubledSequence ⊕ ℝ := circleIdx ⟨seqPt n, hne_neg1 n⟩
  let A : Set B := {p | ∃ (n : ℕ) (k : ℕ),
    p = copy HewittStarDoubledCircle.starAttach (idx n)
      (BernsteinNiemytzkiCorkscrew.gluing.chart (k : ℤ) (Niemytzki.axisPt 0))}
  have hpt1_cl : base HewittStarDoubledCircle.starAttach (pt 1) ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo h1U
    have hbaseU : IsOpen (base HewittStarDoubledCircle.starAttach ⁻¹' U) :=
      hUo.preimage continuous_base
    obtain ⟨ε, hε, hball⟩ := hbaseU.1 1 h1U
    have hseq_tend : Tendsto seqPt atTop (𝓝 (1 : Circle)) := by
      have h0 : Tendsto seqAngle atTop (𝓝 (0 : ℝ)) := by
        have h := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp
          (tendsto_add_atTop_nat 3)
        refine h.congr fun n ↦ ?_
        dsimp only [Function.comp_apply, seqAngle]
        push_cast
        ring_nf
      have h1 : Tendsto (fun n ↦ Circle.exp (seqAngle n)) atTop (𝓝 (Circle.exp 0)) :=
        (Circle.exp.continuous.tendsto 0).comp h0
      rwa [Circle.exp_zero] at h1
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hseq_tend (Metric.ball_mem_nhds (1 : Circle) hε))
    have hseqN_U : base HewittStarDoubledCircle.starAttach (pt (seqPt N)) ∈ U := by
      apply hball (pt (seqPt N))
      · exact Metric.mem_ball.1 (hN N le_rfl)
      · intro m _ h; cases h
    have hcopyU : IsOpen (copy HewittStarDoubledCircle.starAttach (idx N) ⁻¹' U) :=
      hUo.preimage (continuous_copy _)
    have hposU : tip true ∈ copy HewittStarDoubledCircle.starAttach (idx N) ⁻¹' U := by
      have hcopy : copy HewittStarDoubledCircle.starAttach (idx N) (tip true) =
          base HewittStarDoubledCircle.starAttach (pt (seqPt N)) := by
        change (⟨(HewittStarDoubledCircle.starAttach (idx N)).1⟩ : B) = ⟨.base _⟩
        simp only [HewittStarDoubledCircle.starAttach, ne_eq, circleIdx, Fin.isValue,
            Equiv.apply_symm_apply, idx]
      change copy HewittStarDoubledCircle.starAttach (idx N) (tip true) ∈ U
      rw [hcopy]
      exact hseqN_U
    obtain ⟨k, hk0, hkU⟩ := exists_chart_mem_of_isOpen_tip hcopyU hposU (Niemytzki.axisPt 0) 0
    have hk_nonneg : 0 ≤ k := by simpa only [↓reduceIte] using hk0
    lift k to ℕ using hk_nonneg
    exact ⟨_, hkU, N, k, rfl⟩
  obtain ⟨u, huA, hutend⟩ := hfu.closure_subset_seqClosure A hpt1_cl
  -- For each `n`, `u` visits `branchOpen ⟨seqPt n, _⟩` only finitely many times
  -- because `base (pt 1)` has an open neighbourhood disjoint from `branchOpen ⟨seqPt n, _⟩`!
  -- Actually even simpler: `copy (idx n) ⁻¹' (range u)` is finite for every `n`, because
  -- `W_n = grow starAttach ({pt (seqPt n), anchorBase}ᶜ) ∅ endTail` is open, contains `base (pt 1)`
  -- and misses `branchOpen ⟨seqPt n, _⟩`!
  have hfin_visit : ∀ n : ℕ, {m : ℕ | ∃ k : ℕ, u m = copy HewittStarDoubledCircle.starAttach (idx n)
      (BernsteinNiemytzkiCorkscrew.gluing.chart (k : ℤ) (Niemytzki.axisPt 0))}.Finite := fun n ↦ by
    let V : Set CircleDoubledSequence := ({pt (seqPt n), HewittStarDoubledCircle.anchorBase} :
      Set CircleDoubledSequence)ᶜ
    have hVo : IsOpen V := (isClosed_singleton.union isClosed_singleton).isOpen_compl
    let W : Set B := grow HewittStarDoubledCircle.starAttach V (fun _ ↦ ∅) (fun _ b ↦ endTail b)
    have hWo : IsOpen W := isOpen_grow (fun _ _ ↦ notMem_empty _)
      (fun _ b c ↦ tip_mem_endTail_iff' b c) hVo (fun _ ↦ isOpen_empty)
      (fun _ b ↦ isOpen_endTail' b)
    have h1W : base HewittStarDoubledCircle.starAttach (pt 1) ∈ W := by
      refine Reached.baseSeed (pt 1) ?_
      rintro (h1 | h2)
      · have hseq : seqPt n = 1 := CircleDoubledSequence.pt.inj h1.symm
        have hlt : (1 : ℝ) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
        have h0 : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
        have hn : seqAngle n ∈ Icc (0 : ℝ) 1 :=
          ⟨by dsimp only [seqAngle]; positivity,
           by dsimp only [seqAngle]; exact (div_le_one (by positivity)).2 (by linarith)⟩
        have := Circle.exp_injOn_Icc hlt hn h0 (by simpa only [Circle.exp_zero, seqPt] using hseq)
        have hpos : 0 < seqAngle n := by dsimp only [seqAngle]; positivity
        linarith
      · have h1neg : (1 : Circle) = -1 := CircleDoubledSequence.pt.inj h2
        have := congrArg Subtype.val h1neg; change (1 : ℂ) = -1 at this; norm_num at this
    have hW_no_cork : ∀ p ∈ W, ∀ k : ℕ, p ≠ copy HewittStarDoubledCircle.starAttach (idx n)
        (BernsteinNiemytzkiCorkscrew.gluing.chart (k : ℤ) (Niemytzki.axisPt 0)) := by
      have hW_no_bad : ∀ p ∈ W, p ≠ base HewittStarDoubledCircle.starAttach (pt (seqPt n)) ∧
          p ≠ HewittStarDoubledCircle.anchorPt := by
        intro p hp
        induction hp with
        | baseSeed b hb =>
          exact ⟨fun h ↦ hb (Or.inl (base_injective h)), fun h ↦ hb (Or.inr (base_injective h))⟩
        | corkSeed _ _ _ hx => exact False.elim hx
        | child _ _ _ _ _ _ _ =>
          exact ⟨(fun h ↦ by cases Condensed.mk.inj h), (fun h ↦ by cases Condensed.mk.inj h)⟩
      intro p hp k heq
      induction hp with
      | baseSeed _ _ => cases heq
      | corkSeed _ _ _ hx => exact False.elim hx
      | child j _ _ b hanch _ _ =>
        have hj : j = idx n := (RawPoint.cork.inj (Condensed.mk.inj heq)).1
        subst hj
        cases b with
        | false => exact (hW_no_bad _ hanch).2 rfl
        | true =>
          have h1 : anchor HewittStarDoubledCircle.starAttach (idx n) true =
              base HewittStarDoubledCircle.starAttach (pt (seqPt n)) := by
            change (⟨(HewittStarDoubledCircle.starAttach (idx n)).1⟩ : B) = ⟨.base _⟩
            simp only [HewittStarDoubledCircle.starAttach, ne_eq, circleIdx, Fin.isValue,
                Equiv.apply_symm_apply, idx]
          exact (hW_no_bad _ hanch).1 h1
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hutend (hWo.mem_nhds h1W))
    refine (finite_lt_nat N).subset fun m ⟨k, hmk⟩ ↦ ?_
    by_contra hge
    exact hW_no_cork (u m) (hN m (not_lt.1 hge)) k hmk
  -- Therefore `range u` is closed in `B`!
  have hcl : IsClosed (range u) := by
    rw [HewittBaseCondensation.isClosed_iff]
    refine ⟨?_, fun j ↦ ?_⟩
    · have hpre : base HewittStarDoubledCircle.starAttach ⁻¹' range u = ∅ :=
        eq_empty_of_forall_notMem fun b ⟨m, hm⟩ ↦ by
          obtain ⟨n, k, hnk⟩ := huA m
          rw [hnk] at hm; cases hm
      rw [hpre]; exact isClosed_empty
    · have hfin : (copy HewittStarDoubledCircle.starAttach j ⁻¹' range u).Finite := by
        by_cases hj : ∃ n : ℕ, j = idx n
        · obtain ⟨n, rfl⟩ := hj
          let M := {m : ℕ | ∃ k : ℕ, u m = copy HewittStarDoubledCircle.starAttach (idx n)
            (BernsteinNiemytzkiCorkscrew.gluing.chart (k : ℤ) (Niemytzki.axisPt 0))}
          have hMf : M.Finite := hfin_visit n
          have _ : Finite M := hMf.to_subtype
          let g : M → BernsteinNiemytzkiCorkscrew.Space := fun m ↦
            BernsteinNiemytzkiCorkscrew.gluing.chart
              ((show ∃ k : ℕ, u m.val = copy HewittStarDoubledCircle.starAttach (idx n)
                (BernsteinNiemytzkiCorkscrew.gluing.chart (k : ℤ) (Niemytzki.axisPt 0)) from
                  m.property).choose : ℤ)
              (Niemytzki.axisPt 0)
          have hsub : copy HewittStarDoubledCircle.starAttach (idx n) ⁻¹' range u ⊆
              ({DoubleJones.Space.neg, .pos} : Set BernsteinNiemytzkiCorkscrew.Space) ∪
                range g := by
            rintro (_ | _ | ⟨k, y⟩) ⟨m, hm⟩
            · exact Or.inl (Or.inl rfl)
            · exact Or.inl (Or.inr rfl)
            · obtain ⟨n', k', hnk'⟩ := huA m
              rw [hnk'] at hm
              have hidx : idx n' = idx n := (RawPoint.cork.inj (Condensed.mk.inj hm)).1
              have hmM : m ∈ M := ⟨k', hidx ▸ hnk'⟩
              refine Or.inr ⟨⟨m, hmM⟩, ?_⟩
              have hspec := (show ∃ k : ℕ, u m = copy HewittStarDoubledCircle.starAttach (idx n)
                (BernsteinNiemytzkiCorkscrew.gluing.chart (k : ℤ) (Niemytzki.axisPt 0)) from
                  hmM).choose_spec
              have h3 : copy HewittStarDoubledCircle.starAttach (idx n)
                  (BernsteinNiemytzkiCorkscrew.gluing.chart
                    ((show ∃ k : ℕ, u m = copy HewittStarDoubledCircle.starAttach (idx n)
                      (BernsteinNiemytzkiCorkscrew.gluing.chart (k : ℤ) (Niemytzki.axisPt 0)) from
                        hmM).choose : ℤ) (Niemytzki.axisPt 0)) =
                  copy HewittStarDoubledCircle.starAttach (idx n) (DoubleJones.Space.point k y) :=
                hspec.symm.trans (hnk'.trans hm)
              obtain ⟨-, hslot, hy⟩ := RawPoint.cork.inj (Condensed.mk.inj h3)
              dsimp only [Data.chart, g]
              exact congrArg₂ DoubleJones.Space.point hslot hy
          exact ((show ({DoubleJones.Space.neg, .pos} :
            Set BernsteinNiemytzkiCorkscrew.Space).Finite by simp).union
            (Set.finite_range g)).subset hsub
        · refine (show ({DoubleJones.Space.neg, .pos} :
              Set BernsteinNiemytzkiCorkscrew.Space).Finite by simp).subset ?_
          rintro (_ | _ | ⟨k, y⟩) ⟨m, hm⟩
          · simp only [mem_insert_iff, mem_singleton_iff, reduceCtorEq, or_false]
          · simp only [mem_insert_iff, reduceCtorEq, mem_singleton_iff, or_true]
          · obtain ⟨n, k', hnk⟩ := huA m
            rw [hnk] at hm
            exact (hj ⟨n, (RawPoint.cork.inj (Condensed.mk.inj hm)).1.symm⟩).elim
      exact hfin.isClosed
  have hmem : base HewittStarDoubledCircle.starAttach (pt 1) ∈ range u :=
    hcl.mem_of_tendsto hutend (Eventually.of_forall fun m ↦ mem_range_self m)
  obtain ⟨m, hm⟩ := hmem
  obtain ⟨n, k, hnk⟩ := huA m
  rw [hnk] at hm; cases hm

/-- `OpenNatHewittStar` is not Fréchet–Urysohn. -/
theorem not_frechetUrysohnSpace : ¬FrechetUrysohnSpace OpenNatHewittStar :=
  OpenNatExtensionClosures.not_frechetUrysohnSpace not_frechetUrysohn_hewitt

end OpenNatHewittStarClosures

/-! ## 8. `RayExtensionRudinArc` -/

namespace RayExtensionRudinArcClosures

open TopologyByExample.RayExtension

/-- The closed upper ray `X ⊔ [a, ∞)` in `RayExtension X`. -/
def closedRay {X : Type*} (a : ℝ) : Set (RayExtension X) :=
  {z | match z with
    | Sum.inl _ => True
    | Sum.inr r => a ≤ r}

/-- Every `closedRay a` is compact in `RayExtension X`. -/
theorem isCompact_closedRay {X : Type*} [TopologicalSpace X] (a : ℝ) :
    IsCompact (closedRay (X := X) a) := by
  refine isCompact_iff_finite_subcover.2 fun U hUo hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (by change a ≤ a; exact le_rfl : inr a ∈ closedRay a))
  refine ⟨{i}, fun z hz ↦ mem_biUnion (Finset.mem_singleton_self i) ?_⟩
  rcases z with x | r
  · exact (hUo i).2.2 ⟨a, hi⟩ x
  · obtain ⟨b, hba, hb⟩ := (hUo i).2.1 a hi
    exact hb r (hba.trans_le hz)

/-- `RayExtension X` is always σ-compact. -/
theorem sigmaCompactSpace_ray {X : Type*} [TopologicalSpace X] :
    SigmaCompactSpace (RayExtension X) := by
  refine ⟨⟨fun n : ℕ ↦ closedRay (-(n : ℝ)), fun n ↦ isCompact_closedRay _,
    eq_univ_of_forall fun z ↦ ?_⟩⟩
  rcases z with x | r
  · exact mem_iUnion.2 ⟨0, trivial⟩
  · obtain ⟨n, hn⟩ := exists_nat_gt (-r)
    exact mem_iUnion.2 ⟨n, by change -(n : ℝ) ≤ r; linarith⟩

/-- `RayExtension X` is always weakly locally compact. -/
theorem weaklyLocallyCompactSpace_ray {X : Type*} [TopologicalSpace X] :
    WeaklyLocallyCompactSpace (RayExtension X) := by
  refine ⟨fun z ↦ ?_⟩
  rcases z with x | r
  · refine ⟨closedRay 0, isCompact_closedRay 0, ?_⟩
    exact mem_nhds_iff.2 ⟨ray 0, fun w hw ↦ by
      rcases w with _ | s
      · trivial
      · exact le_of_lt (show (0 : ℝ) < s from hw), isOpen_ray 0, trivial⟩
  · refine ⟨closedRay (r - 1), isCompact_closedRay (r - 1), ?_⟩
    exact mem_nhds_iff.2 ⟨ray (r - 1), fun w hw ↦ by
      rcases w with _ | s
      · trivial
      · exact le_of_lt (show r - 1 < s from hw), isOpen_ray (r - 1),
      by change r - 1 < r; linarith⟩

/-- `RayExtension X` is never anticompact. -/
theorem not_anticompactSpace_ray {X : Type*} [TopologicalSpace X] :
    ¬AnticompactSpace (RayExtension X) := by
  intro ha
  have hfin : (closedRay (X := X) 0).Finite := ha.finite_of_isCompact _ (isCompact_closedRay 0)
  have hsub : range (fun n : ℕ ↦ (inr (n : ℝ) : RayExtension X)) ⊆ closedRay 0 := by
    rintro _ ⟨n, rfl⟩
    exact Nat.cast_nonneg (α := ℝ) n
  have hinf : (range (fun n : ℕ ↦ (inr (n : ℝ) : RayExtension X))).Infinite :=
    Set.infinite_range_of_injective fun m n h ↦ by
      have h' : (m : ℝ) = (n : ℝ) := inr_injective h
      exact_mod_cast h'
  exact hinf (hfin.subset hsub)

/-- `RayExtension X` is never locally relatively compact. -/
theorem not_locallyRelativelyCompactSpace_ray {X : Type*} [TopologicalSpace X] :
    ¬LocallyRelativelyCompactSpace (RayExtension X) := by
  intro h
  obtain ⟨U, hUo, h0U, hcl⟩ := h.exists_isOpen_isCompact_closure (inr 0)
  have hsub : inr '' Iic (0 : ℝ) ⊆ closure U := by
    rintro _ ⟨r, hr, rfl⟩
    exact closure_mono (singleton_subset_iff.2 h0U)
      (specializes_inr_inr (X := X) hr).mem_closure
  have hclosed : IsClosed (inr (X := X) '' Iic (0 : ℝ)) := by
    rw [← isOpen_compl_iff]
    have heq : (inr (X := X) '' Iic (0 : ℝ))ᶜ = ray 0 := by
      ext z
      rcases z with x | r
      · exact ⟨fun _ ↦ trivial, fun _ ⟨s, _, hs⟩ ↦ inl_ne_inr x s hs.symm⟩
      · constructor
        · intro h
          change (0 : ℝ) < r
          by_contra hle
          exact h ⟨r, not_lt.1 hle, rfl⟩
        · rintro hr ⟨s, hs, hsr⟩
          have heq := inr_injective hsr
          subst heq
          exact not_lt_of_ge hs hr
    rw [heq]
    exact isOpen_ray 0
  have hcomp : IsCompact (inr (X := X) '' Iic (0 : ℝ)) := hcl.of_isClosed_subset hclosed hsub
  obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover (fun n : ℕ ↦ ray (X := X) (-(n : ℝ)))
    (fun n ↦ isOpen_ray _) (fun _ ⟨r, _, hr⟩ ↦ by
      obtain ⟨n, hn⟩ := exists_nat_gt (-r)
      exact hr ▸ mem_iUnion.2 ⟨n, by change -(n : ℝ) < r; linarith⟩)
  let M : ℕ := t.sup id + 1
  obtain ⟨n, hnt, hnM⟩ := mem_iUnion₂.1
    (ht ⟨-(M : ℝ), neg_nonpos.2 (Nat.cast_nonneg M), rfl⟩)
  have hle : (n : ℝ) ≤ (t.sup id : ℕ) := by exact_mod_cast Finset.le_sup (f := id) hnt
  have hlt : -(n : ℝ) < -(M : ℝ) := hnM
  have hM : ((t.sup id : ℕ) : ℝ) + 1 = (M : ℝ) := by dsimp only [M]; push_cast; rfl
  linarith

/-- `RayExtension X` is never semiregular. -/
theorem not_semiregularSpace_ray {X : Type*} [TopologicalSpace X] :
    ¬SemiregularSpace (RayExtension X) := by
  intro hsr
  obtain ⟨U, hUreg, h1U, hUsub⟩ :=
    hsr.isTopologicalBasis.exists_subset_of_mem_open
      (by change (0 : ℝ) < 1; norm_num : inr (1 : ℝ) ∈ ray (X := X) 0) (isOpen_ray 0)
  have hUo : IsOpen U := hsr.isTopologicalBasis.isOpen hUreg
  have hcl : closure U = Set.univ := eq_univ_of_forall fun z ↦ by
    rcases z with x | r
    · exact subset_closure (hUo.2.2 ⟨1, h1U⟩ x)
    · obtain ⟨a, ha1, ha⟩ := hUo.2.1 1 h1U
      have hs : inr (max r 1) ∈ U := ha (max r 1) (ha1.trans_le (le_max_right r 1))
      exact closure_mono (singleton_subset_iff.2 hs)
        (specializes_inr_inr (X := X) (le_max_left r 1)).mem_closure
  have h0U : inr (0 : ℝ) ∈ U := by
    rw [← hUreg, hcl, interior_univ]
    trivial
  exact lt_irrefl (0 : ℝ) (hUsub h0U)

/-- `RayExtension X` never has a countable dispersion set. -/
theorem not_hasCountableDispersionSet_ray {X : Type*} [TopologicalSpace X] :
    ¬HasCountableDispersionSet (RayExtension X) := by
  intro ⟨D, hDc, hDt⟩
  have hinf : (range (inr (X := X)) \ D).Infinite := fun hfin ↦ by
    have hrc : (range (inr (X := X))).Countable := by
      have hsub : range (inr (X := X)) ⊆ (range inr \ D) ∪ D :=
        fun z hz ↦ (em (z ∈ D)).elim Or.inr fun h ↦ Or.inl ⟨hz, h⟩
      exact (hfin.countable.union hDc).mono hsub
    have hreal : (Set.univ : Set ℝ).Countable := by
      simpa only [preimage_range] using hrc.preimage inr_injective
    exact Cardinal.not_countable_real hreal
  obtain ⟨p, ⟨⟨r, rfl⟩, hrD⟩, q, ⟨⟨s, rfl⟩, hsD⟩, hpq⟩ := hinf.nontrivial
  have hpre : IsPreconnected ({inr r, inr s} : Set (RayExtension X)) := by
    rcases le_total r s with hrs | hsr
    · intro U V hU hV hcov hneU hneV
      rcases hcov (Or.inl rfl) with hrU | hrV
      · have hsU : inr s ∈ U := (specializes_inr_inr hrs).mem_open hU hrU
        obtain ⟨z, hz, hzV⟩ := hneV
        rcases hz with hzr | hzs
        · exact ⟨z, Or.inl hzr, hzr ▸ hrU, hzV⟩
        · exact ⟨z, Or.inr hzs, hzs ▸ hsU, hzV⟩
      · have hsV : inr s ∈ V := (specializes_inr_inr hrs).mem_open hV hrV
        obtain ⟨z, hz, hzU⟩ := hneU
        rcases hz with hzr | hzs
        · exact ⟨z, Or.inl hzr, hzU, hzr ▸ hrV⟩
        · exact ⟨z, Or.inr hzs, hzU, hzs ▸ hsV⟩
    · intro U V hU hV hcov hneU hneV
      rcases hcov (Or.inr rfl) with hsU | hsV
      · have hrU : inr r ∈ U := (specializes_inr_inr hsr).mem_open hU hsU
        obtain ⟨z, hz, hzV⟩ := hneV
        rcases hz with hzr | hzs
        · exact ⟨z, Or.inl hzr, hzr ▸ hrU, hzV⟩
        · exact ⟨z, Or.inr hzs, hzs ▸ hsU, hzV⟩
      · have hrV : inr r ∈ V := (specializes_inr_inr hsr).mem_open hV hsV
        obtain ⟨z, hz, hzU⟩ := hneU
        rcases hz with hzr | hzs
        · exact ⟨z, Or.inl hzr, hzU, hzr ▸ hrV⟩
        · exact ⟨z, Or.inr hzs, hzU, hzs ▸ hsV⟩
  exact hpq (hDt _ (insert_subset hrD (singleton_subset_iff.2 hsD)) hpre (Or.inl rfl) (Or.inr rfl))

/-- `RayExtension X` is coherent whenever `X` is coherent. -/
theorem coherentSpace_ray {X : Type*} [TopologicalSpace X] [CoherentSpace X] :
    CoherentSpace (RayExtension X) where
  isCompact_inter K₁ K₂ hK₁c hK₁s hK₂c hK₂s := by
    have hstruct : ∀ {K : Set (RayExtension X)}, IsCompact K → IsSaturated K →
        (∃ a : ℝ, K = closedRay a) ∨
        (K ⊆ range inl ∧ IsCompact (inl ⁻¹' K) ∧ IsSaturated (inl ⁻¹' K)) := by
      intro K hKc hKs
      by_cases h : ∃ r : ℝ, inr r ∈ K
      · left
        let S : Set ℝ := inr ⁻¹' K
        have hSne : S.Nonempty := h
        have hSbd : BddBelow S := by
          obtain ⟨t, ht⟩ := hKc.elim_finite_subcover (fun n : ℕ ↦ ray (X := X) (-(n : ℝ)))
            (fun n ↦ isOpen_ray _) (fun z _ ↦ by
              rcases z with x | r
              · exact mem_iUnion.2 ⟨0, trivial⟩
              · obtain ⟨n, hn⟩ := exists_nat_gt (-r)
                exact mem_iUnion.2 ⟨n, by change -(n : ℝ) < r; linarith⟩)
          refine ⟨-(t.sup id : ℕ), fun r hr ↦ ?_⟩
          obtain ⟨n, hnt, hnr⟩ := mem_iUnion₂.1 (ht hr)
          have hle : (n : ℝ) ≤ (t.sup id : ℕ) := by exact_mod_cast Finset.le_sup (f := id) hnt
          have hlt : -(n : ℝ) < r := hnr
          linarith
        let a : ℝ := sInf S
        have haS : a ∈ S := by
          by_contra ha_not
          have hgt : ∀ r ∈ S, a < r := fun r hr ↦
            lt_of_le_of_ne (csInf_le hSbd hr) (fun h' ↦ ha_not (h' ▸ hr))
          let ι := {b : ℝ // a < b}
          obtain ⟨t, ht⟩ := hKc.elim_finite_subcover (fun b : ι ↦ ray (X := X) b.val)
            (fun b ↦ isOpen_ray b.val) (fun z hz ↦ by
              rcases z with x | r
              · exact mem_iUnion.2 ⟨⟨a + 1, by linarith⟩, trivial⟩
              · exact mem_iUnion.2 ⟨⟨(a + r) / 2, by linarith [hgt r hz]⟩,
                  by change (a + r) / 2 < r; linarith [hgt r hz]⟩)
          rcases t.eq_empty_or_nonempty with rfl | htne
          · obtain ⟨r, hr⟩ := hSne
            have hmem := ht hr
            simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty] at hmem
            exact hmem
          · let b₀ : ℝ := t.inf' htne (fun b : ι ↦ b.val)
            have hb₀_gt : a < b₀ := (Finset.lt_inf'_iff htne).2 fun b _ ↦ b.property
            have hle_b₀ : b₀ ≤ a := le_csInf hSne fun r hr ↦ by
              obtain ⟨b, hbt, hbr⟩ := mem_iUnion₂.1 (ht hr)
              exact (Finset.inf'_le (fun b : ι ↦ b.val) hbt).trans (le_of_lt hbr)
            linarith
        refine ⟨a, subset_antisymm (fun z hz ↦ ?_) (fun z hz ↦ ?_)⟩
        · rcases z with x | r
          · trivial
          · exact csInf_le hSbd hz
        · rcases z with x | r
          · exact isSaturated_iff_forall_specLE.1 hKs (inr a) haS (inl x)
              (specLE_iff_specializes.2 (specializes_inl_inr x a))
          · exact isSaturated_iff_forall_specLE.1 hKs (inr a) haS (inr r)
              (specLE_iff_specializes.2 (specializes_inr_inr hz))
      · right
        push Not at h
        have hsub : K ⊆ range inl := fun z hz ↦ by
          rcases z with x | r
          · exact ⟨x, rfl⟩
          · exact (h r hz).elim
        have himg : inl '' (inl ⁻¹' K) = K := image_preimage_eq_iff.2 hsub
        refine ⟨hsub, ?_, ?_⟩
        · exact isOpenEmbedding_inl.isEmbedding.isInducing.isCompact_iff.2 (himg.symm ▸ hKc)
        · rw [isSaturated_iff_forall_specLE]
          intro x hx y hxy
          have hspec : SpecLE (inl x : RayExtension X) (inl y) :=
            specLE_iff_specializes.2 ((specLE_iff_specializes.1 hxy).map continuous_inl)
          exact isSaturated_iff_forall_specLE.1 hKs (inl x) hx (inl y) hspec
    rcases hstruct hK₁c hK₁s with ⟨a₁, rfl⟩ | ⟨hsub₁, hc₁, hs₁⟩
    · rcases hstruct hK₂c hK₂s with ⟨a₂, rfl⟩ | ⟨hsub₂, _, _⟩
      · have heq : closedRay (X := X) a₁ ∩ closedRay a₂ = closedRay (max a₁ a₂) := by
          ext z
          rcases z with x | r
          · exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨trivial, trivial⟩⟩
          · change a₁ ≤ r ∧ a₂ ≤ r ↔ max a₁ a₂ ≤ r
            exact max_le_iff.symm
        rw [heq]
        exact isCompact_closedRay (max a₁ a₂)
      · have heq : closedRay (X := X) a₁ ∩ K₂ = K₂ := inter_eq_right.2 fun z hz ↦ by
          obtain ⟨x, rfl⟩ := hsub₂ hz
          trivial
        rw [heq]
        exact hK₂c
    · rcases hstruct hK₂c hK₂s with ⟨a₂, rfl⟩ | ⟨hsub₂, hc₂, hs₂⟩
      · have heq : K₁ ∩ closedRay (X := X) a₂ = K₁ := inter_eq_left.2 fun z hz ↦ by
          obtain ⟨x, rfl⟩ := hsub₁ hz
          trivial
        rw [heq]
        exact hK₁c
      · have hc12 : IsCompact (inl ⁻¹' K₁ ∩ inl ⁻¹' K₂) :=
          CoherentSpace.isCompact_inter _ _ hc₁ hs₁ hc₂ hs₂
        have himg : inl '' (inl ⁻¹' K₁ ∩ inl ⁻¹' K₂) = K₁ ∩ K₂ := by
          rw [← preimage_inter]
          exact image_preimage_eq_iff.2 (inter_subset_left.trans hsub₁)
        rw [← himg]
        exact hc12.image continuous_inl

/-- Every countable subset of a `T₁` P-space is closed. -/
theorem isClosed_of_countable_rudinDowker {C : Set RudinDowker.Space} (hCc : C.Countable) :
    IsClosed C := by
  rw [← isOpen_compl_iff]
  have _ : Countable C := hCc.to_subtype
  have heq : Cᶜ = ⋂ y : C, ({y.val}ᶜ : Set RudinDowker.Space) := by
    ext z
    simp only [mem_compl_iff, mem_iInter, Subtype.forall]
    exact ⟨fun hz y hy hzy ↦ hz (hzy ▸ hy), fun h hz ↦ h z hz rfl⟩
  rw [heq]
  exact PSpace.isOpen_iInter _ fun y ↦ isClosed_singleton.isOpen_compl

/-- `RudinDowker.Space` is anticompact. -/
theorem anticompactSpace_rudinDowker : AnticompactSpace RudinDowker.Space := by
  refine ⟨fun K hKc ↦ ?_⟩
  by_contra hinf
  have hinf' : K.Infinite := hinf
  let f : ℕ → RudinDowker.Space := fun n ↦ ((hinf'.natEmbedding) n).val
  have hfinj : Function.Injective f := Subtype.val_injective.comp hinf'.natEmbedding.injective
  have hcl_sub : ∀ S ⊆ range f, IsClosed S := fun S hS ↦
    isClosed_of_countable_rudinDowker ((countable_range f).mono hS)
  have hrf_comp : IsCompact (range f) :=
    hKc.of_isClosed_subset (hcl_sub _ Subset.rfl)
      (by rintro _ ⟨n, rfl⟩; exact ((hinf'.natEmbedding) n).property)
  obtain ⟨t, ht⟩ := hrf_comp.elim_finite_subcover (fun n : ℕ ↦ (range f \ {f n})ᶜ)
    (fun n ↦ (hcl_sub _ sdiff_subset).isOpen_compl) (fun _ ⟨n, hn⟩ ↦ by
      subst hn; exact mem_iUnion.2 ⟨n, fun h ↦ h.2 rfl⟩)
  let M := t.sup id + 1
  obtain ⟨n, hnt, hnM⟩ := mem_iUnion₂.1 (ht ⟨M, rfl⟩)
  have hle : n ≤ t.sup id := Finset.le_sup (f := id) hnt
  have hne : f M ≠ f n := fun h ↦ by
    have hMn : M = n := hfinj h
    omega
  exact hnM ⟨⟨M, rfl⟩, hne⟩

/-- `RudinDowker.Space` does not have countable tightness. -/
theorem not_countablyTightSpace_rudinDowker : ¬CountablyTightSpace RudinDowker.Space := by
  intro hct
  have hnot_iso : ∃ x : RudinDowker.Space, ¬IsOpen ({x} : Set RudinDowker.Space) := by
    by_contra hall
    push Not at hall
    apply RudinDowker.not_scatteredSpace
    refine ⟨fun s hs ↦ eq_empty_of_forall_notMem fun x hxs ↦ ?_⟩
    obtain ⟨y, ⟨hy1, _⟩, hyx⟩ := accPt_iff_nhds.1 (hs x hxs) {x} ((hall x).mem_nhds rfl)
    exact hyx hy1
  obtain ⟨x, hx_not_open⟩ := hnot_iso
  have hxcl : x ∈ closure ({x}ᶜ : Set RudinDowker.Space) := by
    rw [mem_closure_iff]
    intro U hUo hxU
    by_contra hempty
    apply hx_not_open
    have heq : U = {x} := subset_antisymm (fun y hyU ↦ by
      by_contra hyx
      exact hempty ⟨y, hyU, hyx⟩) (singleton_subset_iff.2 hxU)
    exact heq ▸ hUo
  obtain ⟨C, hCsub, hCc, hxC⟩ := hct.out ({x}ᶜ) x hxcl
  have hCcl : IsClosed C := isClosed_of_countable_rudinDowker hCc
  rw [hCcl.closure_eq] at hxC
  exact hCsub hxC rfl

/-- `RudinDowker.Space` is not locally compact. -/
theorem not_locallyCompactSpace_rudinDowker : ¬LocallyCompactSpace RudinDowker.Space := by
  intro hlc
  have hnot_iso : ∃ x : RudinDowker.Space, ¬IsOpen ({x} : Set RudinDowker.Space) := by
    by_contra hall
    push Not at hall
    apply RudinDowker.not_scatteredSpace
    refine ⟨fun s hs ↦ eq_empty_of_forall_notMem fun x hxs ↦ ?_⟩
    obtain ⟨y, ⟨hy1, _⟩, hyx⟩ := accPt_iff_nhds.1 (hs x hxs) {x} ((hall x).mem_nhds rfl)
    exact hyx hy1
  obtain ⟨x, hx_not_open⟩ := hnot_iso
  obtain ⟨K, hKnhd, _, hKc⟩ := hlc.local_compact_nhds x Set.univ univ_mem
  have hKfin : K.Finite := anticompactSpace_rudinDowker.finite_of_isCompact K hKc
  obtain ⟨U, hUK, hUo, hxU⟩ := mem_nhds_iff.1 hKnhd
  have hUfin : (U \ {x}).Finite := (hKfin.subset hUK).sdiff
  have hopen : IsOpen ({x} : Set RudinDowker.Space) := by
    have heq : ({x} : Set RudinDowker.Space) = U \ (U \ {x}) := by
      ext y; simp only [mem_singleton_iff, Set.mem_sdiff, not_and, not_not]
      constructor
      · rintro rfl; exact ⟨hxU, fun _ ↦ rfl⟩
      · rintro ⟨hyU, h⟩; exact h hyU
    rw [heq]
    exact hUo.sdiff hUfin.isClosed
  exact hx_not_open hopen

/-- `RayExtensionRudinArc` is σ-compact. -/
theorem sigmaCompactSpace : SigmaCompactSpace RayExtensionRudinArc := sigmaCompactSpace_ray

/-- `RayExtensionRudinArc` is weakly locally compact. -/
theorem weaklyLocallyCompactSpace : WeaklyLocallyCompactSpace RayExtensionRudinArc :=
  weaklyLocallyCompactSpace_ray

/-- `RayExtensionRudinArc` is coherent. -/
theorem coherentSpace : CoherentSpace RayExtensionRudinArc := by
  have _ : CoherentSpace RudinArcSpace := PointBlowUpHelpers.coherentSpace_of_t2
  exact coherentSpace_ray

/-- `RayExtensionRudinArc` is of second category. -/
theorem not_isMeagre_univ : ¬IsMeagre (Set.univ : Set RayExtensionRudinArc) := by
  -- `RudinArcSpace` contains an open copy of `Ioo (0 : ℝ) 1` (a nonempty Baire space).
  obtain ⟨a, b, hab⟩ := (inferInstance : Nontrivial RudinDowker.Space).exists_pair_ne
  let e : CompleteArcSpace.Edge RudinDowker.Space := ⟨(a, b), hab⟩
  have hopen : IsOpenEmbedding (inl ∘ CompleteArcSpace.edgePt e :
      CompleteArcSpace.OpenI → RayExtensionRudinArc) :=
    isOpenEmbedding_inl.comp (CompleteArcSpace.isOpenEmbedding_edgePt e)
  have hbaire : BaireSpace CompleteArcSpace.OpenI := isOpen_Ioo.baireSpace
  have hne : Nonempty CompleteArcSpace.OpenI := ⟨⟨1 / 2, by norm_num, by norm_num⟩⟩
  exact not_isMeagre_univ_of_isOpenEmbedding hopen not_isMeagre_univ_of_baireSpace

/-- `RayExtensionRudinArc` is not anticompact. -/
theorem not_anticompactSpace : ¬AnticompactSpace RayExtensionRudinArc :=
  not_anticompactSpace_ray

/-- `RayExtensionRudinArc` is not locally relatively compact. -/
theorem not_locallyRelativelyCompactSpace :
    ¬LocallyRelativelyCompactSpace RayExtensionRudinArc :=
  not_locallyRelativelyCompactSpace_ray

/-- `RayExtensionRudinArc` is not semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace RayExtensionRudinArc :=
  not_semiregularSpace_ray

/-- `RayExtensionRudinArc` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet RayExtensionRudinArc :=
  not_hasCountableDispersionSet_ray

/-- `RayExtensionRudinArc` is not locally compact. -/
theorem not_locallyCompactSpace : ¬LocallyCompactSpace RayExtensionRudinArc := fun _ ↦ by
  have _ : LocallyCompactSpace RudinArcSpace := isOpenEmbedding_inl.locallyCompactSpace
  have _ : LocallyCompactSpace RudinDowker.Space :=
    (CompleteArcSpace.isClosedEmbedding_vertex (X := RudinDowker.Space)).locallyCompactSpace
  exact not_locallyCompactSpace_rudinDowker inferInstance

/-- `RayExtensionRudinArc` does not have countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace RayExtensionRudinArc := fun hct ↦ by
  have hemb : IsEmbedding (inl ∘ CompleteArcSpace.vertex :
      RudinDowker.Space → RayExtensionRudinArc) :=
    isOpenEmbedding_inl.isEmbedding.comp
      (CompleteArcSpace.isClosedEmbedding_vertex (X := RudinDowker.Space)).isEmbedding
  apply not_countablyTightSpace_rudinDowker
  refine ⟨fun A x hx ↦ ?_⟩
  let f := inl ∘ CompleteArcSpace.vertex (X := RudinDowker.Space)
  have hx' : f x ∈ closure (f '' A) :=
    hemb.continuous.closure_preimage_subset (f '' A) (by rwa [preimage_image_eq A hemb.injective])
  obtain ⟨C, hCA, hCc, hxC⟩ := hct.out (f '' A) (f x) hx'
  refine ⟨f ⁻¹' C, fun y hy ↦ hemb.injective.mem_set_image.1 (hCA hy),
    hCc.preimage hemb.injective, ?_⟩
  rw [mem_closure_iff]
  intro U hUo hxU
  obtain ⟨V, hVo, rfl⟩ := hemb.isInducing.isOpen_iff.1 hUo
  obtain ⟨z, hzV, hzC⟩ := mem_closure_iff.1 hxC V hVo hxU
  obtain ⟨y, _, rfl⟩ := hCA hzC
  exact ⟨y, hzV, hzC⟩

/-- `RayExtensionRudinArc` fails the countable chain condition. -/
theorem not_ccc :
    ¬(∀ S : Set (Set RayExtensionRudinArc), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  -- `RudinDowker.Space` is uncountable; take open edges `(a₀, b)` for `b ≠ a₀`.
  obtain ⟨a₀⟩ := (inferInstance : Nonempty RudinDowker.Space)
  let ι := {b : RudinDowker.Space // b ≠ a₀}
  let f : ι → Set RayExtensionRudinArc := fun b ↦
    range (inl ∘ CompleteArcSpace.edgePt ⟨(a₀, b.val), b.property.symm⟩)
  have hfinj : Function.Injective f := fun b₁ b₂ h ↦ by
    have hpt : CompleteArcSpace.OpenI := ⟨1 / 2, by norm_num, by norm_num⟩
    have hmem : inl (CompleteArcSpace.edgePt ⟨(a₀, b₁.val), b₁.property.symm⟩ hpt) ∈ f b₂ :=
      h ▸ ⟨hpt, rfl⟩
    obtain ⟨t, ht⟩ := hmem
    have h1 := CompleteArcSpace.edgePt_eq_iff.1 (inl_injective ht)
    exact Subtype.ext
      (congrArg (fun e : CompleteArcSpace.Edge RudinDowker.Space ↦ e.val.2) h1.1).symm
  have hcount : (range f).Countable := by
    apply hccc
    · rintro _ ⟨b, rfl⟩
      exact ⟨(isOpenEmbedding_inl.comp (CompleteArcSpace.isOpenEmbedding_edgePt _)).isOpen_range,
        ⟨_, ⟨⟨1 / 2, by norm_num, by norm_num⟩, rfl⟩⟩⟩
    · rintro _ ⟨b₁, rfl⟩ _ ⟨b₂, rfl⟩ hne
      have hbne : b₁ ≠ b₂ := fun h ↦ hne (congrArg f h)
      refine disjoint_left.2 fun z hz1 hz2 ↦ ?_
      obtain ⟨t₁, rfl⟩ := hz1
      obtain ⟨t₂, ht₂⟩ := hz2
      have h1 := CompleteArcSpace.edgePt_eq_iff.1 (inl_injective ht₂)
      exact hbne (Subtype.ext
        (congrArg (fun e : CompleteArcSpace.Edge RudinDowker.Space ↦ e.val.2) h1.1).symm)
  have hιc : (Set.univ : Set ι).Countable := by
    simpa only [preimage_range] using hcount.preimage hfinj
  have hRc : Countable RudinDowker.Space := by
    classical
    have h1 : Countable ι := Set.countable_univ_iff.1 hιc
    have h2 : Function.Surjective (Option.elim' a₀ Subtype.val : Option ι → RudinDowker.Space) :=
      fun x ↦ if hx : x = a₀ then ⟨none, hx.symm⟩ else ⟨some ⟨x, hx⟩, rfl⟩
    exact h2.countable
  exact RudinDowker.not_cardinality_less_than_continuum
    ((Cardinal.mk_le_aleph0_iff.2 hRc).trans_lt Cardinal.aleph0_lt_continuum)

/-- `RayExtensionRudinArc` is not hyperconnected. -/
theorem not_preirreducibleSpace : ¬PreirreducibleSpace RayExtensionRudinArc := by
  intro hp
  have h1 : (∀ S : Set (Set RayExtensionRudinArc), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := fun S hSo hSdj ↦ by
    have hss : S.Subsingleton := fun s hs t ht ↦ by
      by_contra hne
      obtain ⟨z, _, hzs, hzt⟩ :=
        hp.isPreirreducible_univ s t (hSo s hs).1 (hSo t ht).1
          (by rw [univ_inter]; exact (hSo s hs).2) (by rw [univ_inter]; exact (hSo t ht).2)
      exact disjoint_left.1 (hSdj hs ht hne) hzs hzt
    exact hss.countable
  exact not_ccc h1

/-- `RayExtensionRudinArc` is not extremally disconnected. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected RayExtensionRudinArc := by
  intro hed
  -- Two disjoint nonempty open sets in `RudinArcSpace` give a contradiction via `inr 0`.
  obtain ⟨a, b, hab⟩ := (inferInstance : Nontrivial RudinDowker.Space).exists_pair_ne
  let u : Set RudinArcSpace := range (CompleteArcSpace.edgePt ⟨(a, b), hab⟩)
  let v : Set RudinArcSpace := range (CompleteArcSpace.edgePt ⟨(b, a), hab.symm⟩)
  have hu : IsOpen u := (CompleteArcSpace.isOpenEmbedding_edgePt _).isOpen_range
  have hv : IsOpen v := (CompleteArcSpace.isOpenEmbedding_edgePt _).isOpen_range
  have hpt : CompleteArcSpace.OpenI := ⟨1 / 2, by norm_num, by norm_num⟩
  have hau : CompleteArcSpace.edgePt ⟨(a, b), hab⟩ hpt ∈ u := ⟨hpt, rfl⟩
  have hbv : CompleteArcSpace.edgePt ⟨(b, a), hab.symm⟩ hpt ∈ v := ⟨hpt, rfl⟩
  have hopen : IsOpen (closure (inl '' u : Set RayExtensionRudinArc)) :=
    hed.open_closure _ (isOpenEmbedding_inl.isOpenMap u hu)
  have h0 : inr (0 : ℝ) ∈ closure (inl '' u : Set RayExtensionRudinArc) :=
    closure_mono (singleton_subset_iff.2 (show inl _ ∈ inl '' u from ⟨_, hau, rfl⟩))
      (specializes_inl_inr _ 0).mem_closure
  have hbcl : inl (CompleteArcSpace.edgePt ⟨(b, a), hab.symm⟩ hpt) ∈
      closure (inl '' u : Set RayExtensionRudinArc) :=
    (isOpen_iff.1 hopen).2.2 ⟨0, h0⟩ _
  obtain ⟨z, hz1, hz2⟩ :=
    mem_closure_iff.1 hbcl (inl '' v) (isOpenEmbedding_inl.isOpenMap v hv) ⟨_, hbv, rfl⟩
  obtain ⟨x, ⟨t₁, rfl⟩, rfl⟩ := hz1
  obtain ⟨y, ⟨t₂, rfl⟩, hxy⟩ := hz2
  have h1 := CompleteArcSpace.edgePt_eq_iff.1 (inl_injective hxy)
  have h2 : a = b := congrArg (fun e : CompleteArcSpace.Edge RudinDowker.Space ↦ e.val.1) h1.1
  exact hab h2

/-- `RayExtensionRudinArc` has no σ-locally finite base. -/
theorem not_sigmaLocallyFiniteBase : ¬SigmaLocallyFiniteBase RayExtensionRudinArc := fun _ ↦
  not_countablyTightSpace (by
    have _ : FirstCountableTopology RayExtensionRudinArc := inferInstance
    exact ⟨fun A x hx ↦ by
      obtain ⟨u, huA, hux⟩ := mem_closure_iff_seq_limit.1 hx
      exact ⟨range u, range_subset_iff.2 huA, countable_range u,
        mem_closure_of_tendsto hux (Eventually.of_forall fun n ↦ mem_range_self n)⟩⟩)

end RayExtensionRudinArcClosures

/-! ## 9. `UltrafilterRudinDowker` -/

namespace UltrafilterRudinDowkerClosures

open TopologyByExample.UltrafilterClosedExtension

/-- `UltrafilterRudinDowker` does not have cardinality `< 𝔠`. -/
theorem not_cardinality_lt_continuum : ¬(#UltrafilterRudinDowker < 𝔠) := fun hlt ↦
  RudinDowker.not_cardinality_less_than_continuum
    ((Cardinal.mk_le_of_injective inl_injective).trans_lt hlt)

/-- `UltrafilterRudinDowker` is separable. -/
theorem separableSpace : SeparableSpace UltrafilterRudinDowker := by
  refine ⟨⟨range inr, countable_range _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨n, hn⟩ := Ultrafilter.nonempty_of_mem (preimage_inr_mem_of_isOpen hUo hUne)
  exact ⟨inr n, hn, n, rfl⟩

/-- `UltrafilterRudinDowker` does not have countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace UltrafilterRudinDowker := fun hct ↦ by
  apply RayExtensionRudinArcClosures.not_countablyTightSpace_rudinDowker
  have hemb := (isClosedEmbedding_inl (R := RudinDowker.Space)
    (F := Filter.hyperfilter ℕ)).isEmbedding
  refine ⟨fun A x hx ↦ ?_⟩
  have hx' : inl x ∈ closure (inl '' A : Set UltrafilterRudinDowker) :=
    hemb.continuous.closure_preimage_subset (inl '' A)
      (by rwa [preimage_image_eq A hemb.injective])
  obtain ⟨C, hCA, hCc, hxC⟩ := hct.out (inl '' A) (inl x) hx'
  refine ⟨inl ⁻¹' C, fun y hy ↦ hemb.injective.mem_set_image.1 (hCA hy),
    hCc.preimage hemb.injective, ?_⟩
  rw [mem_closure_iff]
  intro U hUo hxU
  obtain ⟨V, hVo, rfl⟩ := hemb.isInducing.isOpen_iff.1 hUo
  obtain ⟨z, hzV, hzC⟩ := mem_closure_iff.1 hxC V hVo hxU
  obtain ⟨y, _, rfl⟩ := hCA hzC
  exact ⟨y, hzV, hzC⟩

/-- `UltrafilterRudinDowker` is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace UltrafilterRudinDowker := fun _ ↦ by
  have hL : IsLindelof (Set.univ : Set RudinDowker.Space) := by
    have h1 : IsLindelof (range (inl (R := RudinDowker.Space) (F := Filter.hyperfilter ℕ))) :=
      isLindelof_univ.of_isClosed_subset isClosedEmbedding_inl.isClosed_range (subset_univ _)
    rw [← image_univ] at h1
    exact (isClosedEmbedding_inl (R := RudinDowker.Space)
      (F := Filter.hyperfilter ℕ)).isEmbedding.isInducing.isLindelof_iff.2 h1
  have _ : LindelofSpace RudinDowker.Space := ⟨hL⟩
  have _ : ParacompactSpace RudinDowker.Space :=
    ParacompactSpace.of_regularSpace_of_lindelofSpace
  exact RudinDowker.not_countablyParacompactSpace inferInstance

/-- `UltrafilterRudinDowker` has a countable dispersion set (`range inr`). -/
theorem hasCountableDispersionSet : HasCountableDispersionSet UltrafilterRudinDowker := by
  refine ⟨range inr, countable_range _, ?_⟩
  have heq : (range (inr (R := RudinDowker.Space) (F := Filter.hyperfilter ℕ)))ᶜ =
      range inl := by
    rw [← UltrafilterClosedExtension.compl_range_inl, compl_compl]
  rw [heq, ← image_univ]
  have _ : TotallyDisconnectedSpace RudinDowker.Space := by
    refine ⟨fun s _ hs x hx y hy ↦ ?_⟩
    by_contra hxy
    have hne : ∃ n : ℕ, x.coord n ≠ y.coord n := by
      by_contra hall; push Not at hall
      exact hxy (RudinDowker.Space.ext (funext hall))
    obtain ⟨n, hn⟩ := hne
    rcases lt_or_gt_of_ne hn with hlt | hgt
    · have hcl := RudinDowker.isClopen_coordinate_le n (x.coord n)
      obtain ⟨z, _, hz1, hz2⟩ := hs _ _ hcl.isOpen hcl.isClosed.isOpen_compl
        (fun z _ ↦ em _) ⟨x, hx, show x.coord n ≤ x.coord n from le_rfl⟩
        ⟨y, hy, not_le.2 hlt⟩
      exact hz2 hz1
    · have hcl := RudinDowker.isClopen_coordinate_le n (y.coord n)
      obtain ⟨z, _, hz1, hz2⟩ := hs _ _ hcl.isClosed.isOpen_compl hcl.isOpen
        (fun z _ ↦ (em _).symm) ⟨x, hx, not_le.2 hgt⟩
        ⟨y, hy, show y.coord n ≤ y.coord n from le_rfl⟩
      exact hz1 hz2
  exact (isClosedEmbedding_inl (R := RudinDowker.Space)
    (F := Filter.hyperfilter ℕ)).isEmbedding.isTotallyDisconnected_image.2
    (TotallyDisconnectedSpace.isTotallyDisconnected_univ)

/-- `UltrafilterRudinDowker` is anticompact. -/
theorem anticompactSpace : AnticompactSpace UltrafilterRudinDowker := by
  refine ⟨fun K hKc ↦ ?_⟩
  have hfin_inr : (inr (R := RudinDowker.Space) (F := Filter.hyperfilter ℕ) ⁻¹' K).Finite := by
    by_contra hinf
    have hinf' : (inr (R := RudinDowker.Space) (F := Filter.hyperfilter ℕ) ⁻¹' K).Infinite := hinf
    let e := hinf'.natEmbedding
    let A₁ : Set ℕ := range (fun k : ℕ ↦ (e (2 * k)).val)
    let A₂ : Set ℕ := range (fun k : ℕ ↦ (e (2 * k + 1)).val)
    have hAdisj : Disjoint A₁ A₂ := disjoint_left.2 fun n ⟨k₁, hk₁⟩ ⟨k₂, hk₂⟩ ↦ by
      have h1 : e (2 * k₁) = e (2 * k₂ + 1) := Subtype.ext (hk₁.trans hk₂.symm)
      have h2 := e.injective h1
      omega
    have hnot_both : A₁ ∉ Filter.hyperfilter ℕ ∨ A₂ ∉ Filter.hyperfilter ℕ := by
      by_contra hall; push Not at hall
      obtain ⟨n, hn1, hn2⟩ := Ultrafilter.nonempty_of_mem (inter_mem hall.1 hall.2)
      exact disjoint_left.1 hAdisj hn1 hn2
    have hex : ∃ A : Set ℕ, A.Infinite ∧ A ⊆ inr ⁻¹' K ∧ Aᶜ ∈ Filter.hyperfilter ℕ := by
      rcases hnot_both with h1 | h2
      · refine ⟨A₁, Set.infinite_range_of_injective fun k₁ k₂ h ↦ by
          have := e.injective (Subtype.ext h); omega,
          by rintro _ ⟨k, rfl⟩; exact (e (2 * k)).property,
          Ultrafilter.compl_mem_iff_notMem.2 h1⟩
      · refine ⟨A₂, Set.infinite_range_of_injective fun k₁ k₂ h ↦ by
          have := e.injective (Subtype.ext h); omega,
          by rintro _ ⟨k, rfl⟩; exact (e (2 * k + 1)).property,
          Ultrafilter.compl_mem_iff_notMem.2 h2⟩
    obtain ⟨A, hAinf, hAK, hAcF⟩ := hex
    let U₀ : Set UltrafilterRudinDowker := range inl ∪ inr '' Aᶜ
    have hU₀o : IsOpen U₀ := Or.inr ⟨by
      have : inl ⁻¹' U₀ = Set.univ := eq_univ_of_forall fun r ↦ Or.inl ⟨r, rfl⟩
      rw [this]; exact isOpen_univ,
      by
        have : inr ⁻¹' U₀ = Aᶜ := by
          ext n; simp only [preimage_union, mem_union, mem_preimage, mem_range, reduceCtorEq,
              exists_const, mem_image, mem_compl_iff, inr.injEq, exists_eq_right, false_or, U₀]
        rw [this]; exact hAcF⟩
    let cov : Option A → Set UltrafilterRudinDowker := fun
      | none => U₀
      | some a => inr '' insert a.val Aᶜ
    have hcovo : ∀ i, IsOpen (cov i) := by
      rintro (_ | a)
      · exact hU₀o
      · exact isOpen_image_inr (mem_of_superset hAcF (subset_insert a.val Aᶜ))
    have hcov : K ⊆ ⋃ i, cov i := fun z _ ↦ by
      cases z with
      | inl r => exact mem_iUnion.2 ⟨none, Or.inl ⟨r, rfl⟩⟩
      | inr n =>
        by_cases hn : n ∈ A
        · exact mem_iUnion.2 ⟨some ⟨n, hn⟩, ⟨n, mem_insert _ _, rfl⟩⟩
        · exact mem_iUnion.2 ⟨none, Or.inr ⟨n, hn, rfl⟩⟩
    obtain ⟨t, ht⟩ := hKc.elim_finite_subcover cov hcovo hcov
    have hAsub : A ⊆ Subtype.val '' {a : A | some a ∈ t} := fun a ha ↦ by
      obtain ⟨i, hit, hi⟩ := mem_iUnion₂.1 (ht (hAK ha))
      cases i with
      | none =>
        rcases hi with ⟨r, hr⟩ | ⟨n, hn, hna⟩
        · cases hr
        · exact (hn (inr_injective hna ▸ ha)).elim
      | some a' =>
        obtain ⟨n, hn, hna⟩ := hi
        have heq := inr_injective hna
        subst heq
        rcases mem_insert_iff.1 hn with rfl | hnc
        · exact ⟨a', hit, rfl⟩
        · exact (hnc ha).elim
    have hfin' : ({a : A | some a ∈ t}).Finite :=
      t.finite_toSet.preimage (Option.some_injective A).injOn
    exact hAinf ((hfin'.image Subtype.val).subset hAsub)
  have hfin_inl : (inl (R := RudinDowker.Space) (F := Filter.hyperfilter ℕ) ⁻¹' K).Finite := by
    have hKcl : IsCompact (K ∩ range inl) :=
      hKc.inter_right (isClosedEmbedding_inl.isClosed_range)
    have hpre : IsCompact (inl (R := RudinDowker.Space) (F := Filter.hyperfilter ℕ) ⁻¹' K) := by
      rw [(isClosedEmbedding_inl (R := RudinDowker.Space)
        (F := Filter.hyperfilter ℕ)).isEmbedding.isInducing.isCompact_iff]
      have himg : inl '' (inl ⁻¹' K) = K ∩ range inl := image_preimage_eq_inter_range
      rw [himg]
      exact hKcl
    exact RayExtensionRudinArcClosures.anticompactSpace_rudinDowker.finite_of_isCompact _ hpre
  have hsub : K ⊆ inl '' (inl ⁻¹' K) ∪ inr '' (inr ⁻¹' K) := fun z hz ↦ by
    cases z with
    | inl r => exact Or.inl ⟨r, hz, rfl⟩
    | inr n => exact Or.inr ⟨n, hz, rfl⟩
  exact ((hfin_inl.image inl).union (hfin_inr.image inr)).subset hsub

/-- `UltrafilterRudinDowker` is sequentially discrete. -/
theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace UltrafilterRudinDowker := by
  refine ⟨fun u x hux ↦ ?_⟩
  have hfin : (insert x (range u)).Finite :=
    anticompactSpace.finite_of_isCompact _ hux.isCompact_insert_range
  let _ : T1Space UltrafilterRudinDowker := UltrafilterRudinDowker.t1Space
  have hcl : IsClosed (range u \ {x}) :=
    (hfin.subset (sdiff_subset.trans (subset_insert _ _))).isClosed
  have hopen : IsOpen ((range u \ {x})ᶜ) := hcl.isOpen_compl
  have hxmem : x ∈ (range u \ {x})ᶜ := fun h ↦ h.2 rfl
  filter_upwards [hux (hopen.mem_nhds hxmem)] with n hn
  by_contra hne
  exact hn ⟨⟨n, rfl⟩, hne⟩

/-- `UltrafilterRudinDowker` is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace UltrafilterRudinDowker := by
  intro h
  obtain ⟨K, hKc, hKnhd⟩ := h.exists_compact_mem_nhds (inr 0)
  have hKfin : K.Finite := anticompactSpace.finite_of_isCompact K hKc
  obtain ⟨U, hUK, hUo, h0U⟩ := mem_nhds_iff.1 hKnhd
  have hUF : inr ⁻¹' U ∈ Filter.hyperfilter ℕ :=
    preimage_inr_mem_of_isOpen hUo ⟨inr 0, h0U⟩
  have hUfin : (inr ⁻¹' U).Finite := (hKfin.subset hUK).preimage inr_injective.injOn
  have hcompl : (inr ⁻¹' U)ᶜ ∈ Filter.hyperfilter ℕ :=
    hyperfilter_le_cofinite hUfin.compl_mem_cofinite
  obtain ⟨n, hn1, hn2⟩ := Ultrafilter.nonempty_of_mem (inter_mem hUF hcompl)
  exact hn2 hn1

/-- `UltrafilterRudinDowker` is meagre (not of second category). -/
theorem isMeagre_univ : IsMeagre (Set.univ : Set UltrafilterRudinDowker) := by
  rw [isMeagre_iff_countable_union_isNowhereDense]
  let S : Set (Set UltrafilterRudinDowker) :=
    insert (range inl) (range fun n : ℕ ↦ ({inr n} : Set UltrafilterRudinDowker))
  refine ⟨S, ?_, (countable_range _).insert _, fun z _ ↦ ?_⟩
  · rintro s (rfl | ⟨n, rfl⟩)
    · change interior (closure (range inl)) = ∅
      rw [isClosedEmbedding_inl.isClosed_range.closure_eq]
      refine eq_empty_of_forall_notMem fun z hz ↦ ?_
      have hne : (interior (range (inl (R := RudinDowker.Space)
          (F := Filter.hyperfilter ℕ)))).Nonempty := ⟨z, hz⟩
      obtain ⟨n, hn⟩ := Ultrafilter.nonempty_of_mem
        (preimage_inr_mem_of_isOpen isOpen_interior hne)
      obtain ⟨r, hr⟩ := interior_subset hn
      cases hr
    · change interior (closure ({inr n} : Set UltrafilterRudinDowker)) = ∅
      let _ : T1Space UltrafilterRudinDowker := UltrafilterRudinDowker.t1Space
      rw [isClosed_singleton.closure_eq]
      refine eq_empty_of_forall_notMem fun z hz ↦ ?_
      have hne : (interior ({inr n} : Set UltrafilterRudinDowker)).Nonempty := ⟨z, hz⟩
      have hF := preimage_inr_mem_of_isOpen isOpen_interior hne
      have hsub : inr ⁻¹' interior ({inr n} : Set UltrafilterRudinDowker) ⊆ {n} := fun m hm ↦
        inr_injective (interior_subset hm)
      have hfin : (inr ⁻¹' interior ({inr n} : Set UltrafilterRudinDowker)).Finite :=
        (finite_singleton n).subset hsub
      obtain ⟨m, hm1, hm2⟩ :=
        Ultrafilter.nonempty_of_mem (inter_mem hF (hyperfilter_le_cofinite hfin.compl_mem_cofinite))
      exact hm2 hm1
  · cases z with
    | inl r => exact mem_sUnion.2 ⟨range inl, mem_insert _ _, r, rfl⟩
    | inr n => exact mem_sUnion.2 ⟨{inr n}, Or.inr ⟨n, rfl⟩, rfl⟩

end UltrafilterRudinDowkerClosures

/-! ## 8. `KnasterNonUrysohnBouquet` -/

namespace KnasterNonUrysohnBouquetClosures

open KnasterDowkerBouquet

/-- `KnasterNonUrysohnBouquet` is second countable. -/
theorem secondCountableTopology : SecondCountableTopology KnasterNonUrysohnBouquet := by
  obtain ⟨B_D, hB_Dc, -, hB_Db⟩ := exists_countable_basis NonUrysohn
  obtain ⟨B_K, hB_Kc, -, hB_Kb⟩ := exists_countable_basis KInner
  let S₁ : Set (Set KnasterNonUrysohnBouquet) :=
    range fun n : ℕ ↦ apexBall (1 / ((n : ℝ) + 1))
  let S₂ : Set (Set KnasterNonUrysohnBouquet) :=
    range fun p : B_D × ℕ ↦ baseNbhd p.1.val (1 / ((p.2 : ℝ) + 1))
  let S₃ : Set (Set KnasterNonUrysohnBouquet) :=
    range fun p : NonUrysohn × B_K ↦ petal p.1 '' p.2.val
  have _ : Countable B_D := hB_Dc.to_subtype
  have _ : Countable B_K := hB_Kc.to_subtype
  refine ⟨⟨S₁ ∪ S₂ ∪ S₃, ((countable_range _).union (countable_range _)).union (countable_range _),
    ?_⟩⟩
  have h_open : ∀ u ∈ S₁ ∪ S₂ ∪ S₃, IsOpen u := by
    rintro _ ((⟨n, rfl⟩ | ⟨⟨⟨V, hV⟩, m⟩, rfl⟩) | ⟨⟨d, ⟨W, hW⟩⟩, rfl⟩)
    · exact isOpen_apexBall (by positivity)
    · exact isOpen_baseNbhd (hB_Db.isOpen hV) (by positivity)
    · exact (isOpenEmbedding_petal d).isOpenMap _ (hB_Kb.isOpen hW)
  refine (isTopologicalBasis_of_isOpen_of_nhds h_open fun x U hxU hU ↦ ?_).eq_generateFrom
  · rcases x with _ | d | ⟨d, z⟩
    · obtain ⟨r, hr, hsub⟩ := hU.1 hxU
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
      refine ⟨apexBall (1 / ((n : ℝ) + 1)), Or.inl (Or.inl ⟨n, rfl⟩),
        mem_apexBall_apex _, fun y hy ↦ ?_⟩
      rcases y with _ | d' | ⟨d', z'⟩
      · exact hxU
      · exact False.elim hy
      · exact hsub d' z' (lt_trans hy hn)
    · obtain ⟨V, hVo, hdV, ε, hε, hbase, hpet⟩ := hU.2.1 d hxU
      obtain ⟨W, hW, hdW, hWV⟩ := hB_Db.mem_nhds_iff.1 (hVo.mem_nhds hdV)
      obtain ⟨m, hm⟩ := exists_nat_one_div_lt hε
      refine ⟨baseNbhd W (1 / ((m : ℝ) + 1)), Or.inl (Or.inr ⟨⟨⟨W, hW⟩, m⟩, rfl⟩),
        hdW, fun y hy ↦ ?_⟩
      rcases y with _ | d' | ⟨d', z'⟩
      · exact False.elim hy
      · exact hbase d' (hWV hy)
      · exact hpet d' (hWV hy.1) z' (lt_trans hy.2 hm)
    · have hopen_z : IsOpen (petal d ⁻¹' U) := hU.2.2 d
      obtain ⟨W, hW, hzW, hWU⟩ := hB_Kb.mem_nhds_iff.1 (hopen_z.mem_nhds hxU)
      refine ⟨petal d '' W, Or.inr ⟨⟨d, ⟨W, hW⟩⟩, rfl⟩, ⟨z, hzW, rfl⟩, ?_⟩
      rintro _ ⟨z', hz', rfl⟩
      exact hWU hz'

/-- `KnasterNonUrysohnBouquet` has cardinality `𝔠`. -/
theorem cardinal_eq : #KnasterNonUrysohnBouquet = continuum := by
  apply le_antisymm
  · let f : KnasterNonUrysohnBouquet → Unit ⊕ NonUrysohn ⊕ (NonUrysohn × KInner)
      | apex => Sum.inl ()
      | base d => Sum.inr (Sum.inl d)
      | petal d z => Sum.inr (Sum.inr (d, z))
    have hfinj : Function.Injective f := by
      rintro (_ | d₁ | ⟨d₁, z₁⟩) (_ | d₂ | ⟨d₂, z₂⟩) h
      · rfl
      · cases h
      · cases h
      · cases h
      · cases h; rfl
      · cases h
      · cases h
      · cases h
      · cases h; rfl
    have hle1 : #KnasterNonUrysohnBouquet ≤
        #(Unit ⊕ NonUrysohn ⊕ (NonUrysohn × KInner)) := Cardinal.mk_le_of_injective hfinj
    have hK : #KInner ≤ continuum := by
      have h1 : #KInner ≤ #K := Cardinal.mk_le_of_injective Subtype.val_injective
      have h2 : #K ≤ #(ℝ × ℝ) := Cardinal.mk_le_of_injective Subtype.val_injective
      have h3 : #(ℝ × ℝ) = continuum := by
        rw [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.lift_id,
          Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]
      exact h1.trans (h2.trans h3.le)
    have hD : #NonUrysohn ≤ ℵ₀ := Cardinal.mk_le_aleph0
    calc #KnasterNonUrysohnBouquet
        ≤ #Unit + (#NonUrysohn + #NonUrysohn * #KInner) := by
          simpa only [mk_fintype, Fintype.card_unique, Nat.cast_one, mk_sum, lift_eq_id, id_eq,
              mk_prod] using hle1
      _ ≤ 1 + (ℵ₀ + ℵ₀ * continuum) := by
          have h1 : (#Unit : Cardinal.{0}) = 1 := Cardinal.mk_fintype Unit
          rw [h1]
          gcongr
      _ ≤ continuum := by
          rw [Cardinal.mul_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
            Cardinal.aleph0_ne_zero]
          rw [Cardinal.add_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum]
          rw [Cardinal.add_eq_right Cardinal.aleph0_le_continuum
            (one_le_aleph0.trans Cardinal.aleph0_le_continuum)]
  · have hpre : IsPreconnected (univ : Set KnasterNonUrysohnBouquet) := isPreconnected_univ
    have hcont : Continuous (apexBump (D := NonUrysohn) (d0 / 2)) :=
      continuous_apexBump (half_pos d0_pos) (half_lt_self d0_pos)
    have h0 : apexBump (D := NonUrysohn) (d0 / 2) apex = 0 := by simp only [apexBump]
    have h1 : apexBump (D := NonUrysohn) (d0 / 2) (base (NonUrysohn.pole false)) = 1 := by
      simp only [apexBump]
    have hsub : Icc (0 : ℝ) 1 ⊆ apexBump (D := NonUrysohn) (d0 / 2) '' univ := by
      have := hpre.intermediate_value (mem_univ apex) (mem_univ (base (NonUrysohn.pole false)))
        hcont.continuousOn
      simpa only [image_univ, ge_iff_le, h0, h1] using this
    calc continuum = #(Icc (0 : ℝ) 1) := (Cardinal.mk_Icc_real zero_lt_one).symm
      _ ≤ #(apexBump (D := NonUrysohn) (d0 / 2) '' (univ : Set KnasterNonUrysohnBouquet)) :=
          Cardinal.mk_le_mk_of_subset hsub
      _ ≤ #(univ : Set KnasterNonUrysohnBouquet) := Cardinal.mk_image_le
      _ = #KnasterNonUrysohnBouquet := Cardinal.mk_univ

/-- `KnasterNonUrysohnBouquet` is semiregular. -/
theorem semiregularSpace : SemiregularSpace KnasterNonUrysohnBouquet := by
  rw [semiregularSpace_iff]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs ▸ isOpen_interior) fun x U hxU hU ↦ ?_
  rcases x with _ | d | ⟨d, z⟩
  · obtain ⟨r, hr, hsub⟩ := hU.1 hxU
    let r' := min (r / 2) (d0 / 2)
    have hr'0 : 0 < r' := lt_min (half_pos hr) (half_pos d0_pos)
    have hr'd0 : r' < d0 := lt_of_le_of_lt (min_le_right _ _) (half_lt_self d0_pos)
    have hr'r : r' < r := lt_of_le_of_lt (min_le_left _ _) (half_lt_self hr)
    refine ⟨interior (closure (apexBall r')), isRegularOpen_interior_closure _,
      (isOpen_apexBall hr'0).subset_interior_closure (mem_apexBall_apex _), ?_⟩
    intro y hy
    have hcl : y ∈ closedApexBall r' := closure_apexBall_subset hr'd0 (interior_subset hy)
    rcases y with _ | d' | ⟨d', z'⟩
    · exact hxU
    · exact False.elim hcl
    · exact hsub d' z' (lt_of_le_of_lt hcl hr'r)
  · obtain ⟨V, hVo, hdV, ε, hε, hbase, hpet⟩ := hU.2.1 d hxU
    have hbasisD := (semiregularSpace_iff NonUrysohn).1 NonUrysohn.instSemiregularSpace
    obtain ⟨W, hWreg, hdW, hWV⟩ := hbasisD.mem_nhds_iff.1 (hVo.mem_nhds hdV)
    have hWopen : IsOpen W := hWreg ▸ isOpen_interior
    let ε' := min (ε / 2) (d0 / 2)
    have hε'0 : 0 < ε' := lt_min (half_pos hε) (half_pos d0_pos)
    have hε'd0 : ε' < d0 := lt_of_le_of_lt (min_le_right _ _) (half_lt_self d0_pos)
    have hε'ε : ε' < ε := lt_of_le_of_lt (min_le_left _ _) (half_lt_self hε)
    refine ⟨interior (closure (baseNbhd W ε')), isRegularOpen_interior_closure _,
      (isOpen_baseNbhd hWopen hε'0).subset_interior_closure hdW, ?_⟩
    intro y hy
    have hcl : y ∈ closedBaseNbhd (closure W) ε' :=
      closure_baseNbhd_subset hε'd0 (interior_subset hy)
    rcases y with _ | d' | ⟨d', z'⟩
    · exact False.elim hcl
    · obtain ⟨V', hV'o, hd'V', δ, -, hbase', -⟩ := (isOpen_iff.1 isOpen_interior).2.1 d' hy
      have hV'sub : V' ⊆ closure W := fun u hu ↦
        (closure_baseNbhd_subset hε'd0 (interior_subset (hbase' u hu)))
      have hd'W : d' ∈ W := by
        rw [← hWreg]
        exact mem_interior.2 ⟨V', hV'sub, hV'o, hd'V'⟩
      exact hbase d' (hWV hd'W)
    · have hd'W : d' ∈ W := by
        by_contra hnot
        have hopen_pet : IsOpen (range (petal d')) := (isOpenEmbedding_petal d').isOpen_range
        have hdisj : Disjoint (range (petal d')) (baseNbhd W ε') := by
          rw [Set.disjoint_left]
          rintro _ ⟨w, rfl⟩ hw
          exact hnot hw.1
        have hmem_cl : petal d' z' ∈ closure (baseNbhd W ε') := interior_subset hy
        obtain ⟨u, hu1, hu2⟩ := mem_closure_iff.1 hmem_cl _ hopen_pet ⟨z', rfl⟩
        exact disjoint_left.1 hdisj hu1 hu2
      exact hpet d' (hWV hd'W) z' (lt_of_le_of_lt hcl.2 hε'ε)
  · have hopen_z : IsOpen (petal d ⁻¹' U) := hU.2.2 d
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hopen_z z hxU
    let δ' := min (δ / 2) (min (dist z.val kApex / 2) (dist z.val kBase / 2))
    have hδ'0 : 0 < δ' := lt_min (half_pos hδ)
      (lt_min (half_pos (dist_kApex_pos z)) (half_pos (dist_kBase_pos z)))
    have hδ'δ : δ' < δ := lt_of_le_of_lt (min_le_left _ _) (half_lt_self hδ)
    have hδ'a : δ' < dist z.val kApex :=
      lt_of_le_of_lt ((min_le_right _ _).trans (min_le_left _ _))
        (half_lt_self (dist_kApex_pos z))
    have hδ'b : δ' < dist z.val kBase :=
      lt_of_le_of_lt ((min_le_right _ _).trans (min_le_right _ _))
        (half_lt_self (dist_kBase_pos z))
    let O : Set KnasterNonUrysohnBouquet := petal d '' Metric.ball z δ'
    have hOo : IsOpen O := (isOpenEmbedding_petal d).isOpenMap _ Metric.isOpen_ball
    have hcl_sub : closure O ⊆ petal d '' Metric.closedBall z δ' := by
      have hcl_ball : IsClosed (petal d '' Metric.closedBall z δ') :=
        isClosed_petal_closedBall d z hδ'a hδ'b
      exact closure_minimal (image_mono Metric.ball_subset_closedBall) hcl_ball
    refine ⟨interior (closure O), isRegularOpen_interior_closure _,
      hOo.subset_interior_closure ⟨z, Metric.mem_ball_self hδ'0, rfl⟩, ?_⟩
    intro y hy
    obtain ⟨w, hw, rfl⟩ := hcl_sub (interior_subset hy)
    exact hball (lt_of_le_of_lt hw hδ'δ)

/-- `KnasterNonUrysohnBouquet` is not pseudocompact. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace KnasterNonUrysohnBouquet := by
  intro hpc
  -- Pick a point `q ∈ ℝ × ℝ` on the segment over `someEndpoint` at irrational height `√2 / 4`:
  -- `q ∉ K`, so `1 / dist z q` is continuous and unbounded on `petal d₀`, vanishing near `kApex`
  -- and `kBase`.
  let t₀ : ℝ := Real.sqrt 2 / 4
  have ht0_pos : 0 < t₀ := by dsimp only [t₀]; positivity
  have ht0_lt : t₀ < 1 / 2 := by
    have hsq : Real.sqrt 2 < 2 := by
      rw [Real.sqrt_lt' (by norm_num)]; norm_num
    dsimp [t₀]; linarith
  have ht0_irr : Irrational t₀ := by
    have h4 : (4 : ℚ) ≠ 0 := by norm_num
    simpa [t₀, div_eq_mul_inv] using irrational_sqrt_two.div_ratCast (q := 4) h4
  let q : ℝ × ℝ := KnasterKuratowski.legPoint (KnasterKuratowski.someEndpoint, t₀)
  have hq_not_K : ∀ z : K, z.val ≠ q := fun z hz ↦ by
    by_cases hza : z = kApex
    · subst hza
      have h2 := congrArg Prod.snd hz
      change (1 / 2 : ℝ) = t₀ at h2
      linarith
    · have hz_range : z ∈ range KnasterKuratowski.toFan := by
        rw [KnasterKuratowski.range_toFan]
        exact hza
      obtain ⟨p, rfl⟩ := hz_range
      have h2 := congrArg Prod.snd hz
      have h1 := congrArg Prod.fst hz
      change p.val.2 = t₀ at h2
      change p.val.1 * (1 - 2 * p.val.2) + p.val.2 =
        KnasterKuratowski.someEndpoint * (1 - 2 * t₀) + t₀ at h1
      rw [h2] at h1
      have hpos : 0 < 1 - 2 * t₀ := by linarith
      have hp1 : p.val.1 = KnasterKuratowski.someEndpoint :=
        mul_right_cancel₀ hpos.ne' (by linarith)
      have hrat : ∃ r : ℚ, (r : ℝ) = p.val.2 :=
        p.property.2.2.1 (hp1 ▸ KnasterKuratowski.someEndpoint_mem)
      obtain ⟨r, hr⟩ := hrat
      exact ht0_irr ⟨r, hr.trans h2⟩
  have hqa_pos : 0 < dist kApex.val q := dist_pos.2 (hq_not_K kApex)
  have hqb_pos : 0 < dist kBase.val q := dist_pos.2 (hq_not_K kBase)
  let δ := min (dist kApex.val q / 2) (dist kBase.val q / 2)
  have hδ_pos : 0 < δ := lt_min (half_pos hqa_pos) (half_pos hqb_pos)
  let M : ℝ := 1 / δ
  let d₀ : NonUrysohn := NonUrysohn.pole false
  let f : KnasterNonUrysohnBouquet → ℝ := fun x ↦
    match x with
    | petal d z => if d = d₀ then max 0 (1 / dist z.val.val q - M) else 0
    | _ => 0
  have hf_cont : Continuous f := by
    rw [continuous_def]
    intro U hU
    refine ⟨fun h0 ↦ ?_, fun d h0 ↦ ?_, fun d ↦ ?_⟩
    · refine ⟨δ, hδ_pos, fun d' z hz ↦ ?_⟩
      change f (petal d' z) ∈ U
      by_cases hd : d' = d₀
      · have hdist : δ ≤ dist z.val.val q := by
          have htri := dist_triangle kApex.val z.val.val q
          have h1 : dist z.val.val kApex.val < δ := hz
          rw [dist_comm] at h1
          have h2 : 2 * δ ≤ dist kApex.val q := by
            have := min_le_left (dist kApex.val q / 2) (dist kBase.val q / 2)
            linarith
          linarith
        have hle : 1 / dist z.val.val q - M ≤ 0 := by
          dsimp only [ne_eq, M]
          have : 1 / dist z.val.val q ≤ 1 / δ := one_div_le_one_div_of_le hδ_pos hdist
          linarith
        have hfval : f (petal d' z) = 0 := by
          dsimp only [ne_eq, f]; rw [ite_eq_left_iff.2 fun h ↦ (h hd).elim, max_eq_left hle]
        rw [hfval]; exact h0
      · dsimp only [ne_eq, f]; rw [ite_eq_right_iff.2 fun h ↦ (hd h).elim]; exact h0
    · refine ⟨univ, isOpen_univ, trivial, δ, hδ_pos, fun _ _ ↦ h0, fun d' _ z hz ↦ ?_⟩
      change f (petal d' z) ∈ U
      by_cases hd : d' = d₀
      · have hdist : δ ≤ dist z.val.val q := by
          have htri := dist_triangle kBase.val z.val.val q
          have h1 : dist z.val.val kBase.val < δ := hz
          rw [dist_comm] at h1
          have h2 : 2 * δ ≤ dist kBase.val q := by
            have := min_le_right (dist kApex.val q / 2) (dist kBase.val q / 2)
            linarith
          linarith
        have hle : 1 / dist z.val.val q - M ≤ 0 := by
          dsimp only [ne_eq, M]
          have : 1 / dist z.val.val q ≤ 1 / δ := one_div_le_one_div_of_le hδ_pos hdist
          linarith
        have hfval : f (petal d' z) = 0 := by
          dsimp only [ne_eq, f]; rw [ite_eq_left_iff.2 fun h ↦ (h hd).elim, max_eq_left hle]
        rw [hfval]; exact h0
      · dsimp only [ne_eq, f]; rw [ite_eq_right_iff.2 fun h ↦ (hd h).elim]; exact h0
    · by_cases hd : d = d₀
      · have hcont_pet : Continuous (fun z : KInner ↦ max 0 (1 / dist z.val.val q - M)) := by
          refine continuous_const.max ((continuous_const.div ?_ ?_).sub continuous_const)
          · exact continuous_dist.comp ((continuous_subtypeVal.comp continuous_subtypeVal).prodMk
              continuous_const)
          · intro z
            exact (dist_pos.2 (hq_not_K z.val)).ne'
        have hpre : petal d ⁻¹' (f ⁻¹' U) =
            (fun z : KInner ↦ max 0 (1 / dist z.val.val q - M)) ⁻¹' U := by
          ext z; simp only [hd, ne_eq, one_div, mem_preimage, ↓reduceIte, f]
        rw [hpre]
        exact hU.preimage hcont_pet
      · have hpre : petal d ⁻¹' (f ⁻¹' U) = (fun _ : KInner ↦ (0 : ℝ)) ⁻¹' U := by
          ext z; simp only [ne_eq, one_div, mem_preimage, hd, ↓reduceIte, f]
        rw [hpre]
        exact hU.preimage continuous_const
  obtain ⟨B, hB⟩ := hpc.bddAbove_range ⟨f, hf_cont⟩
  let N := max B 0 + M + 1
  have hN_pos : 0 < N := by
    have : 0 ≤ max B 0 := le_max_right _ _
    have hM_pos : 0 < M := by dsimp only [M]; positivity
    linarith
  let ε := min (1 / (8 * N)) (min (t₀ / 2) ((1 / 2 - t₀) / 2))
  have hε_pos : 0 < ε :=
    lt_min (by positivity) (lt_min (half_pos ht0_pos) (half_pos (by linarith)))
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show t₀ < t₀ + ε by linarith)
  have hr_mem : (r : ℝ) ∈ Ico (0 : ℝ) (1 / 2) := by
    have h1 : ε ≤ (1 / 2 - t₀) / 2 := (min_le_right _ _).trans (min_le_right _ _)
    exact ⟨by linarith, by linarith⟩
  let p : KnasterKuratowski.params :=
    ⟨(KnasterKuratowski.someEndpoint, (r : ℝ)), KnasterKuratowski.someEndpoint_mem.1,
      hr_mem, iff_of_true KnasterKuratowski.someEndpoint_mem ⟨r, rfl⟩⟩
  have hp_ne_base : p ≠ KnasterKuratowski.baseParam := by
    intro h
    have h2 := congrArg (fun x : KnasterKuratowski.params ↦ x.val.2) h
    change (r : ℝ) = 0 at h2
    linarith
  let z : KInner := ⟨KnasterKuratowski.toFan p, by
    refine ⟨?_, fun h ↦ hp_ne_base (KnasterKuratowski.isEmbedding_toFan.injective h)⟩
    have h : KnasterKuratowski.toFan p ∈ range KnasterKuratowski.toFan := ⟨p, rfl⟩
    rw [KnasterKuratowski.range_toFan] at h
    exact h⟩
  have hdist_lt : dist z.val.val q < 1 / N := by
    have hfst : |z.val.val.1 - q.1| ≤ 4 * ε := by
      have hc_le : |1 - 2 * KnasterKuratowski.someEndpoint| ≤ 1 := by
        have h0 : 0 ≤ KnasterKuratowski.someEndpoint :=
          (cantorSet_subset_unitInterval KnasterKuratowski.someEndpoint_mem.1).1
        have h1 : KnasterKuratowski.someEndpoint ≤ 1 :=
          (cantorSet_subset_unitInterval KnasterKuratowski.someEndpoint_mem.1).2
        rw [abs_le]; constructor <;> linarith
      have heq : z.val.val.1 - q.1 =
          ((r : ℝ) - t₀) * (1 - 2 * KnasterKuratowski.someEndpoint) := by
        change (KnasterKuratowski.someEndpoint * (1 - 2 * (r : ℝ)) + (r : ℝ)) -
          (KnasterKuratowski.someEndpoint * (1 - 2 * t₀) + t₀) = _
        ring
      rw [heq, abs_mul]
      have hrt : |(r : ℝ) - t₀| ≤ ε := by
        rw [abs_of_pos (by linarith)]; linarith
      calc |(r : ℝ) - t₀| * |1 - 2 * KnasterKuratowski.someEndpoint|
          ≤ ε * 1 := mul_le_mul hrt hc_le (abs_nonneg _) hε_pos.le
        _ ≤ 4 * ε := by linarith
    have hsnd : |z.val.val.2 - q.2| ≤ 4 * ε := by
      have heq : z.val.val.2 - q.2 = (r : ℝ) - t₀ := rfl
      rw [heq, abs_of_pos (by linarith : (0 : ℝ) < (r : ℝ) - t₀)]
      linarith
    have hprod : dist z.val.val q ≤ max |z.val.val.1 - q.1| |z.val.val.2 - q.2| := by
      rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
    have hεN : 4 * ε < 1 / N := by
      have h1 : ε ≤ 1 / (8 * N) := min_le_left _ _
      have h2 : 4 * (1 / (8 * N)) < 1 / N := by
        rw [show 4 * (1 / (8 * N)) = 1 / (2 * N) by field_simp; ring]
        exact one_div_lt_one_div_of_lt (by positivity) (by linarith)
      linarith
    exact lt_of_le_of_lt (hprod.trans (max_le hfst hsnd)) hεN
  have hdist_pos : 0 < dist z.val.val q := dist_pos.2 (hq_not_K z.val)
  have hgt : B < f (petal d₀ z) := by
    have h1 : N < 1 / dist z.val.val q := by
      rw [lt_one_div hN_pos hdist_pos]
      exact hdist_lt
    have h2 : B < 1 / dist z.val.val q - M := by
      have : B ≤ max B 0 := le_max_left _ _
      linarith
    have h3 : f (petal d₀ z) = max 0 (1 / dist z.val.val q - M) := by simp only [ne_eq, one_div,
        ↓reduceIte, f]
    rw [h3]
    exact lt_of_lt_of_le h2 (le_max_right _ _)
  exact not_lt_of_ge (hB ⟨petal d₀ z, rfl⟩) hgt

/-- `KnasterNonUrysohnBouquet` is not sequentially discrete. -/
theorem not_sequentiallyDiscrete : ¬SequentiallyDiscreteSpace KnasterNonUrysohnBouquet := by
  intro hsd
  have htend : Tendsto (fun m : ℕ ↦ base (NonUrysohn.iso false 0 m)) atTop
      (𝓝 (base (NonUrysohn.mid 0))) := by
    have ht : Tendsto (NonUrysohn.iso false 0) atTop (𝓝 (NonUrysohn.mid 0)) :=
      (NonUrysohn.hasBasis_nhds_mid 0).tendsto_right_iff.2 fun M _ ↦
        (eventually_ge_atTop M).mono fun m hm ↦ NonUrysohn.iso_mem_midNhd.2 ⟨rfl, hm⟩
    exact (continuous_base.tendsto _).comp ht
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hsd.eventually_eq_of_tendsto _ _ htend)
  have h1 := base_injective (hN N le_rfl)
  cases h1

/-- `KnasterNonUrysohnBouquet` is not anticompact. -/
theorem not_anticompactSpace : ¬AnticompactSpace KnasterNonUrysohnBouquet := by
  intro hac
  have htend : Tendsto (fun m : ℕ ↦ base (NonUrysohn.iso false 0 m)) atTop
      (𝓝 (base (NonUrysohn.mid 0))) := by
    have ht : Tendsto (NonUrysohn.iso false 0) atTop (𝓝 (NonUrysohn.mid 0)) :=
      (NonUrysohn.hasBasis_nhds_mid 0).tendsto_right_iff.2 fun M _ ↦
        (eventually_ge_atTop M).mono fun m hm ↦ NonUrysohn.iso_mem_midNhd.2 ⟨rfl, hm⟩
    exact (continuous_base.tendsto _).comp ht
  have hcomp : IsCompact (insert (base (NonUrysohn.mid 0))
      (range fun m : ℕ ↦ base (NonUrysohn.iso false 0 m))) := htend.isCompact_insert_range
  have hfin := (hac.finite_of_isCompact _ hcomp).subset (subset_insert _ _)
  have hinj : Function.Injective (fun m : ℕ ↦ base (NonUrysohn.iso false 0 m)) :=
    fun m₁ m₂ h ↦ by
      have := base_injective h
      cases this; rfl
  exact Set.infinite_range_of_injective hinj hfin

/-- `KnasterNonUrysohnBouquet` is not σ-compact. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace KnasterNonUrysohnBouquet := by
  intro hsc
  let d₀ : NonUrysohn := NonUrysohn.pole false
  have hinj : Function.Injective (iota d₀) := by
    intro z₁ z₂ h
    by_cases h1 : z₁ = kApex
    · subst h1
      by_cases h2 : z₂ = kApex
      · exact h2.symm
      · rw [iota_kApex] at h
        by_cases h2b : z₂ = kBase
        · subst h2b; rw [iota_kBase] at h; cases h
        · rw [iota_of_inner d₀ ⟨z₂, h2, h2b⟩] at h; cases h
    · by_cases h1b : z₁ = kBase
      · subst h1b
        rw [iota_kBase] at h
        by_cases h2 : z₂ = kApex
        · subst h2; rw [iota_kApex] at h; cases h
        · by_cases h2b : z₂ = kBase
          · exact h2b.symm
          · rw [iota_of_inner d₀ ⟨z₂, h2, h2b⟩] at h; cases h
      · rw [iota_of_inner d₀ ⟨z₁, h1, h1b⟩] at h
        by_cases h2 : z₂ = kApex
        · subst h2; rw [iota_kApex] at h; cases h
        · by_cases h2b : z₂ = kBase
          · subst h2b; rw [iota_kBase] at h; cases h
          · rw [iota_of_inner d₀ ⟨z₂, h2, h2b⟩] at h
            exact congrArg Subtype.val (petal_injective d₀ h)
  have hcl : IsClosed (range (iota d₀)) := by
    rw [← isOpen_compl_iff]
    refine ⟨fun h ↦ (h ⟨kApex, iota_kApex d₀⟩).elim, fun d hd ↦ ?_, fun d ↦ ?_⟩
    · have hne : d ≠ d₀ := fun h ↦ hd ⟨kBase, h ▸ iota_kBase d₀⟩
      refine ⟨{d₀}ᶜ, isClosed_singleton.isOpen_compl, hne, d0 / 2, half_pos d0_pos, ?_, ?_⟩
      · rintro d' hd' ⟨z, hz⟩
        by_cases hza : z = kApex
        · subst hza; rw [iota_kApex] at hz; cases hz
        · by_cases hzb : z = kBase
          · subst hzb; rw [iota_kBase] at hz; exact hd' (base_injective hz.symm)
          · rw [iota_of_inner d₀ ⟨z, hza, hzb⟩] at hz; cases hz
      · rintro d' hd' z _ ⟨w, hw⟩
        by_cases hwa : w = kApex
        · subst hwa; rw [iota_kApex] at hw; cases hw
        · by_cases hwb : w = kBase
          · subst hwb; rw [iota_kBase] at hw; cases hw
          · rw [iota_of_inner d₀ ⟨w, hwa, hwb⟩] at hw
            exact hd' (by cases hw; rfl)
    · by_cases hd : d = d₀
      · subst hd
        have heq : petal d₀ ⁻¹' (range (iota d₀))ᶜ = ∅ := eq_empty_of_forall_notMem fun z hz ↦
          hz ⟨z.val, iota_of_inner d₀ z⟩
        rw [heq]; exact isOpen_empty
      · have heq : petal d ⁻¹' (range (iota d₀))ᶜ = (univ : Set KInner) :=
          eq_univ_of_forall fun z ⟨w, hw⟩ ↦ by
            by_cases hwa : w = kApex
            · subst hwa; rw [iota_kApex] at hw; cases hw
            · by_cases hwb : w = kBase
              · subst hwb; rw [iota_kBase] at hw; cases hw
              · rw [iota_of_inner d₀ ⟨w, hwa, hwb⟩] at hw; exact hd (by cases hw; rfl)
        rw [heq]; exact isOpen_univ
  have hK_sc : SigmaCompactSpace K := by
    have hcomp_emb : IsInducing (iota d₀) := by
      refine isInducing_iff_nhds.2 fun z ↦ le_antisymm
        ((continuous_iota d₀).continuousAt.tendsto.le_comap) ?_
      intro s hs
      obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hs
      by_cases hza : z = kApex
      · subst hza
        refine Filter.mem_comap.2 ⟨apexBall ε,
          (isOpen_apexBall hε).mem_nhds (by rw [iota_kApex]; exact mem_apexBall_apex _),
          fun w hw ↦ hball ?_⟩
        change iota d₀ w ∈ apexBall ε at hw
        by_cases hwa : w = kApex
        · subst hwa; exact Metric.mem_ball_self hε
        · by_cases hwb : w = kBase
          · subst hwb; rw [iota_kBase] at hw; exact False.elim hw
          · rw [iota_of_inner d₀ ⟨w, hwa, hwb⟩] at hw; exact hw
      · by_cases hzb : z = kBase
        · subst hzb
          refine Filter.mem_comap.2 ⟨baseNbhd univ ε,
            (isOpen_baseNbhd isOpen_univ hε).mem_nhds (by rw [iota_kBase]; trivial),
            fun w hw ↦ hball ?_⟩
          change iota d₀ w ∈ baseNbhd univ ε at hw
          by_cases hwa : w = kApex
          · subst hwa; rw [iota_kApex] at hw; exact False.elim hw
          · by_cases hwb : w = kBase
            · subst hwb; exact Metric.mem_ball_self hε
            · rw [iota_of_inner d₀ ⟨w, hwa, hwb⟩] at hw; exact hw.2
        · let z' : KInner := ⟨z, hza, hzb⟩
          let O := petal d₀ '' (Subtype.val ⁻¹' Metric.ball z ε : Set KInner)
          have hOo : IsOpen O := (isOpenEmbedding_petal d₀).isOpenMap _
            (Metric.isOpen_ball.preimage continuous_subtypeVal)
          refine Filter.mem_comap.2 ⟨O, hOo.mem_nhds ⟨z', Metric.mem_ball_self hε,
            (iota_of_inner d₀ z').symm⟩, fun w hw ↦ ?_⟩
          obtain ⟨u, hu, heq⟩ := hw
          have hwu : w = u.val := hinj (by rw [← heq, iota_of_inner])
          exact hball (hwu ▸ hu)
    have hce : IsClosedEmbedding (iota d₀) := ⟨⟨hcomp_emb, hinj⟩, hcl⟩
    exact hce.sigmaCompactSpace
  exact KnasterKuratowskiFan.not_sigmaCompactSpace hK_sc

/-- `KnasterNonUrysohnBouquet` is of second category. -/
theorem not_isMeagre_univ : ¬IsMeagre (Set.univ : Set KnasterNonUrysohnBouquet) := by
  have _ : BaireSpace K := KnasterKuratowskiFan.baireSpace
  have hopen_K : IsOpen ({z : K | z ≠ kApex ∧ z ≠ kBase}) :=
    isClosed_singleton.isOpen_compl.inter isClosed_singleton.isOpen_compl
  have _ : BaireSpace KInner := hopen_K.isOpenEmbedding_subtypeVal.baireSpace
  have _ : Nonempty KInner := ⟨witnessInner⟩
  have hnot : ¬IsMeagre (univ : Set KInner) := not_isMeagre_univ_of_baireSpace
  intro hmeagre
  have h1 : IsMeagre (range (petal (NonUrysohn.pole false))) := hmeagre.mono (subset_univ _)
  obtain ⟨S, hSnd, hSc, hcov⟩ := isMeagre_iff_countable_union_isNowhereDense.1 h1
  apply hnot
  rw [isMeagre_iff_countable_union_isNowhereDense]
  refine ⟨(fun s ↦ petal (NonUrysohn.pole false) ⁻¹' s) '' S, ?_, hSc.image _, fun z _ ↦ ?_⟩
  · rintro _ ⟨s, hs, rfl⟩
    have hnd := hSnd s hs
    change interior (closure (petal (NonUrysohn.pole false) ⁻¹' s)) = ∅
    refine eq_empty_of_forall_notMem fun z hz ↦ ?_
    have hopen : IsOpen (petal (NonUrysohn.pole false) ''
        interior (closure (petal (NonUrysohn.pole false) ⁻¹' s))) :=
      (isOpenEmbedding_petal _).isOpenMap _ isOpen_interior
    have hsub : petal (NonUrysohn.pole false) ''
        interior (closure (petal (NonUrysohn.pole false) ⁻¹' s)) ⊆ closure s := by
      rintro _ ⟨w, hw, rfl⟩
      exact (continuous_petal _).closure_preimage_subset s (interior_subset hw)
    have hmem : petal (NonUrysohn.pole false) z ∈ interior (closure s) :=
      mem_interior.2 ⟨_, hsub, hopen, ⟨z, hz, rfl⟩⟩
    rw [hnd] at hmem
    exact hmem
  · obtain ⟨s, hs, hmem⟩ := mem_sUnion.1 (hcov ⟨z, rfl⟩)
    exact mem_sUnion.2 ⟨_, ⟨s, hs, rfl⟩, hmem⟩

end KnasterNonUrysohnBouquetClosures

/-! ## 9. `ScottArensBernsteinSpace` -/

namespace ScottArensBernsteinSpaceClosures

open CompleteBernsteinSpace

private instance nonempty_scott : Nonempty ScottArensSquare :=
  ⟨⟨ArensPlane.mk 0 0, ScottArensSquare.isArensSet.left_mem⟩⟩

private instance nontrivial_scott : Nontrivial ScottArensSquare :=
  ⟨⟨⟨ArensPlane.mk 0 0, ScottArensSquare.isArensSet.left_mem⟩,
    ⟨ArensPlane.mk 1 0, ScottArensSquare.isArensSet.right_mem⟩,
    fun h ↦ by
      have hx : (ArensPlane.mk 0 0).x = (ArensPlane.mk 1 0).x :=
        congrArg (fun p : ScottArensSquare ↦ p.val.x) h
      norm_num at hx⟩⟩

/-- `ScottArensBernsteinSpace` has cardinality `𝔠`. -/
theorem cardinal_eq : #ScottArensBernsteinSpace = continuum := by
  have _ : Countable (Edge ScottArensSquare) := inferInstance
  apply le_antisymm
  · have hB : #OpenB ≤ continuum := by
      calc #OpenB ≤ #Bernstein := Cardinal.mk_le_of_injective Subtype.val_injective
        _ = continuum := BernsteinPlane.cardinal_carrier
    have hX : #ScottArensSquare ≤ ℵ₀ := Cardinal.mk_le_aleph0
    have hE : #(Edge ScottArensSquare) ≤ ℵ₀ := Cardinal.mk_le_aleph0
    change #(ScottArensSquare ⊕ (Edge ScottArensSquare × OpenB)) ≤ continuum
    have hsum_eq : #(ScottArensSquare ⊕ (Edge ScottArensSquare × OpenB)) =
        #ScottArensSquare + #(Edge ScottArensSquare) * #OpenB := by
      simp only [mk_sum, lift_eq_id, id_eq, mk_prod]
    rw [hsum_eq]
    calc #ScottArensSquare + #(Edge ScottArensSquare) * #OpenB
        ≤ ℵ₀ + ℵ₀ * continuum := by gcongr
      _ = continuum := by
          rw [Cardinal.mul_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
            Cardinal.aleph0_ne_zero]
          exact Cardinal.add_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
  · have hB_ge : continuum ≤ #OpenB := by
      have hsum : #Bernstein ≤ #OpenB + 2 := by
        let g : Bernstein → OpenB ⊕ Bool := fun z ↦
          if h1 : z = p₀ then Sum.inr false
          else if h2 : z = p₁ then Sum.inr true
          else Sum.inl ⟨z, h1, h2⟩
        have hginj : Function.Injective g := by
          intro x y h; dsimp [g] at h; split_ifs at h with hx1 hx2 hy1 hy2 <;> simp_all
        simpa only [ge_iff_le, mk_sum, lift_eq_id, id_eq, mk_fintype, Fintype.card_bool,
            Nat.cast_ofNat] using Cardinal.mk_le_of_injective hginj
      rw [BernsteinPlane.cardinal_carrier] at hsum
      by_contra hlt
      push Not at hlt
      have h2 : (2 : Cardinal.{0}) < continuum :=
        lt_of_lt_of_le (Cardinal.natCast_lt_aleph0 (n := 2)) Cardinal.aleph0_le_continuum
      exact (not_le_of_gt (Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum hlt h2)) hsum
    obtain ⟨x, y, hxy⟩ := nontrivial_scott.exists_pair_ne
    exact hB_ge.trans (Cardinal.mk_le_of_injective (edgePt_injective ⟨(x, y), hxy⟩))

/-- `ScottArensBernsteinSpace` is separable. -/
theorem separableSpace : SeparableSpace ScottArensBernsteinSpace := by
  have _ : Countable (Edge ScottArensSquare) := inferInstance
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense OpenB
  let S : Set ScottArensBernsteinSpace :=
    range vertex ∪ ⋃ e : Edge ScottArensSquare, edgePt e '' D
  refine ⟨⟨S, (countable_range _).union (countable_iUnion fun _ ↦ hDc.image _), fun z ↦ ?_⟩⟩
  cases z with
  | inl x => exact subset_closure (Or.inl ⟨x, rfl⟩)
  | inr p =>
    rcases p with ⟨e, s⟩
    have hmem : s ∈ closure D := hDd s
    have h1 : edgePt e s ∈ closure (edgePt e '' D) :=
      image_closure_subset_closure_image (continuous_edgePt e) ⟨s, hmem, rfl⟩
    exact closure_mono (subset_union_of_subset_right (subset_iUnion _ e) _) h1

/-- `ScottArensBernsteinSpace` is Lindelöf. -/
theorem lindelofSpace : LindelofSpace ScottArensBernsteinSpace := by
  have _ : Countable (Edge ScottArensSquare) := inferInstance
  rw [← isLindelof_univ_iff]
  have hcov : (univ : Set ScottArensBernsteinSpace) =
      range vertex ∪ ⋃ e : Edge ScottArensSquare, range (edgePt e) := by
    ext z
    cases z with
    | inl x => exact iff_of_true trivial (Or.inl ⟨x, rfl⟩)
    | inr p => rcases p with ⟨e, s⟩; exact iff_of_true trivial (Or.inr (mem_iUnion.2 ⟨e, s, rfl⟩))
  rw [hcov]
  refine (countable_range _).isLindelof.union (isLindelof_iUnion fun e ↦ ?_)
  rw [← image_univ]
  exact isLindelof_univ.image (continuous_edgePt e)

/-- `ScottArensBernsteinSpace` is semiregular. -/
theorem semiregularSpace : SemiregularSpace ScottArensBernsteinSpace := by
  classical
  rw [semiregularSpace_iff]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs ▸ isOpen_interior) fun z W hzW hW ↦ ?_
  cases z with
  | inl x =>
    obtain ⟨U, hUo, hxU, hUW, hUedge⟩ := hW.2.2.2 x hzW
    have hbasisX := (semiregularSpace_iff ScottArensSquare).1 ScottArensSquare.instSemiregularSpace
    obtain ⟨V, hVreg, hxV, hVU⟩ := hbasisX.mem_nhds_iff.1 (hUo.mem_nhds hxU)
    have hVopen : IsOpen V := hVreg ▸ isOpen_interior
    have hex_out : ∀ y : ScottArensSquare, ∀ hxy : x ≠ y,
        ∃ ε > 0, ∀ s : OpenB, dist s.val p₀ < ε → edgePt ⟨(x, y), hxy⟩ s ∈ W :=
      fun y hxy ↦ (hW.2.2.1 x hzW y hxy).1
    have hex_in : ∀ y : ScottArensSquare, ∀ hxy : x ≠ y,
        ∃ ε > 0, ∀ s : OpenB, dist s.val p₁ < ε → edgePt ⟨(y, x), hxy.symm⟩ s ∈ W :=
      fun y hxy ↦ (hW.2.2.1 x hzW y hxy).2
    have hex_all : ∀ u ∈ V, ∀ v : ScottArensSquare, ∀ huv : u ≠ v,
        ∃ ε > 0, (∀ s : OpenB, dist s.val p₀ < ε → edgePt ⟨(u, v), huv⟩ s ∈ W) ∧
          (∀ s : OpenB, dist s.val p₁ < ε → edgePt ⟨(v, u), huv.symm⟩ s ∈ W) := by
      intro u hu v huv
      have huW : vertex u ∈ W := hUW (hVU hu)
      obtain ⟨⟨ε₁, hε₁, h1⟩, ⟨ε₂, hε₂, h2⟩⟩ := hW.2.2.1 u huW v huv
      exact ⟨min (min ε₁ ε₂) (d₀ / 4), lt_min (lt_min hε₁ hε₂) (by positivity [d₀_pos]),
        fun s hs ↦ h1 s (lt_of_lt_of_le hs ((min_le_left _ _).trans (min_le_left _ _))),
        fun s hs ↦ h2 s (lt_of_lt_of_le hs ((min_le_left _ _).trans (min_le_right _ _)))⟩
    let ε : ScottArensSquare → ScottArensSquare → ℝ := fun u v ↦
      if h : u ∈ V ∧ u ≠ v then min ((hex_all u h.1 v h.2).choose / 2) (d₀ / 4) else d₀ / 4
    have hε_pos : ∀ u ∈ V, ∀ v, u ≠ v → 0 < ε u v := fun u hu v huv ↦ by
      have h : u ∈ V ∧ u ≠ v := ⟨hu, huv⟩
      dsimp only [ε]
      rw [dite_eq_left_of_eq_true (eq_true h)]
      exact lt_min (half_pos (hex_all u hu v huv).choose_spec.1) (by linarith [d₀_pos])
    have hε_le : ∀ u v, ε u v ≤ d₀ / 4 := fun u v ↦ by
      by_cases h : u ∈ V ∧ u ≠ v
      · dsimp only [ε]
        rw [dite_eq_left_of_eq_true (eq_true h)]
        exact min_le_right _ _
      · dsimp only [ε]
        rw [dite_eq_right_of_eq_false (eq_false h)]
    let W₀ : Set ScottArensBernsteinSpace := halfEdgeNbhd V (fun _ ↦ V) ε
    have hW₀o : IsOpen W₀ := isOpen_halfEdgeNbhd hVopen (fun _ _ ↦ hVopen)
      (fun _ hu ↦ hu) (fun _ _ ↦ subset_rfl) hε_pos
    refine ⟨interior (closure W₀), isRegularOpen_interior_closure _,
      hW₀o.subset_interior_closure hxV, ?_⟩
    intro w hw
    cases w with
    | inl y =>
      have hyV : y ∈ V := by
        rw [← hVreg]
        obtain ⟨U', hU'o, hyU', hU'sub, -⟩ := (isOpen_iff.1 isOpen_interior).2.2.2 y hw
        refine mem_interior.2 ⟨U', fun u hu ↦ ?_, hU'o, hyU'⟩
        by_contra hnot
        have hopen_c : IsOpen (openLiftWith (closure V)ᶜ (d₀ / 4)) :=
          isOpen_openLiftWith isClosed_closure.isOpen_compl (by positivity [d₀_pos])
        have hdisj : Disjoint (openLiftWith (closure V)ᶜ (d₀ / 4)) W₀ := by
          rw [Set.disjoint_left]
          intro q hq1 hq2
          cases q with
          | inl a => exact hq1 (subset_closure hq2)
          | inr p =>
            rcases p with ⟨e, s⟩
            rcases hq2 with ⟨a, haV, he1, he2⟩ | ⟨he1, hs1⟩ | ⟨he2, hs2⟩
            · rcases hq1 with ⟨a', ha', he1', _⟩ | ⟨he1', _⟩ | ⟨he2', _⟩
              · exact he1' (subset_closure he1)
              · exact he1' (subset_closure he1)
              · exact he2' (subset_closure he2)
            · rcases hq1 with ⟨_, _, he1', _⟩ | ⟨he1', _⟩ | ⟨he2', hs'⟩
              · exact he1' (subset_closure he1)
              · exact he1' (subset_closure he1)
              · have := dist_triangle p₀ s.val p₁
                have h1 := hε_le e.val.1 e.val.2
                rw [dist_comm p₀ s.val] at this
                change d₀ ≤ _ at this
                linarith [d₀_pos]
            · rcases hq1 with ⟨_, _, _, he2'⟩ | ⟨he1', hs'⟩ | ⟨he2', _⟩
              · exact he2' (subset_closure he2)
              · have := dist_triangle p₀ s.val p₁
                have h1 := hε_le e.val.2 e.val.1
                rw [dist_comm p₀ s.val] at this
                change d₀ ≤ _ at this
                linarith [d₀_pos]
              · exact he2' (subset_closure he2)
        have hmem_cl : vertex u ∈ closure W₀ := interior_subset (hU'sub hu)
        obtain ⟨q, hq1, hq2⟩ := mem_closure_iff.1 hmem_cl _ hopen_c hnot
        exact disjoint_left.1 hdisj hq1 hq2
      exact hUW (hVU hyV)
    | inr p =>
      rcases p with ⟨e, s⟩
      have hs_cl : s ∈ closure (edgePt e ⁻¹' W₀) := by
        rw [mem_closure_iff]
        intro O hOo hsO
        have hmem_cl : edgePt e s ∈ closure W₀ := interior_subset hw
        obtain ⟨q, ⟨t, htO, rfl⟩, hqW₀⟩ :=
          mem_closure_iff.1 hmem_cl _ ((isOpenEmbedding_edgePt e).isOpenMap _ hOo) ⟨s, hsO, rfl⟩
        exact ⟨t, htO, hqW₀⟩
      by_cases he1 : e.val.1 ∈ V
      · by_cases he2 : e.val.2 ∈ V
        · exact hUedge e.val.1 (hVU he1) e.val.2 (hVU he2) e.property s
        · have hsub : edgePt e ⁻¹' W₀ ⊆ {t : OpenB | dist t.val p₀ ≤ ε e.val.1 e.val.2} := by
            rintro t (⟨_, _, _, h2⟩ | ⟨_, h1⟩ | ⟨h2, _⟩)
            · exact (he2 h2).elim
            · exact h1.le
            · exact (he2 h2).elim
          have hcl_le : dist s.val p₀ ≤ ε e.val.1 e.val.2 :=
            (isClosed_le (continuous_dist.comp (continuous_subtypeVal.prodMk continuous_const))
              continuous_const).closure_subset_iff.2 hsub hs_cl
          have hlt : dist s.val p₀ < (hex_all e.val.1 he1 e.val.2 e.property).choose := by
            have hpos := (hex_all e.val.1 he1 e.val.2 e.property).choose_spec.1
            have hεeq : ε e.val.1 e.val.2 ≤
                (hex_all e.val.1 he1 e.val.2 e.property).choose / 2 := by
              have h : e.val.1 ∈ V ∧ e.val.1 ≠ e.val.2 := ⟨he1, e.property⟩
              dsimp only [ε]
              rw [dite_eq_left_of_eq_true (eq_true h)]
              exact min_le_left _ _
            linarith
          exact (hex_all e.val.1 he1 e.val.2 e.property).choose_spec.2.1 s hlt
      · by_cases he2 : e.val.2 ∈ V
        · have hsub : edgePt e ⁻¹' W₀ ⊆ {t : OpenB | dist t.val p₁ ≤ ε e.val.2 e.val.1} := by
            rintro t (⟨_, _, h1, _⟩ | ⟨h1, _⟩ | ⟨_, h2⟩)
            · exact (he1 h1).elim
            · exact (he1 h1).elim
            · exact h2.le
          have hcl_le : dist s.val p₁ ≤ ε e.val.2 e.val.1 :=
            (isClosed_le (continuous_dist.comp (continuous_subtypeVal.prodMk continuous_const))
              continuous_const).closure_subset_iff.2 hsub hs_cl
          have hlt : dist s.val p₁ < (hex_all e.val.2 he2 e.val.1 e.property.symm).choose := by
            have hpos := (hex_all e.val.2 he2 e.val.1 e.property.symm).choose_spec.1
            have hεeq : ε e.val.2 e.val.1 ≤
                (hex_all e.val.2 he2 e.val.1 e.property.symm).choose / 2 := by
              have h : e.val.2 ∈ V ∧ e.val.2 ≠ e.val.1 := ⟨he2, e.property.symm⟩
              dsimp only [ε]
              rw [dite_eq_left_of_eq_true (eq_true h)]
              exact min_le_left _ _
            linarith
          exact (hex_all e.val.2 he2 e.val.1 e.property.symm).choose_spec.2.2 s hlt
        · have hemp : edgePt e ⁻¹' W₀ = ∅ := eq_empty_of_forall_notMem fun t ht ↦ by
            rcases ht with ⟨_, _, h1, _⟩ | ⟨h1, _⟩ | ⟨h2, _⟩
            · exact he1 h1
            · exact he1 h1
            · exact he2 h2
          rw [hemp, closure_empty] at hs_cl
          exact False.elim hs_cl
  | inr p =>
    rcases p with ⟨e, s⟩
    have hopen_s : IsOpen (edgePt e ⁻¹' W) := hW.2.1 e
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hopen_s s hzW
    let δ' := min (δ / 2) (min (dist s.val p₀ / 2) (dist s.val p₁ / 2))
    have hδ'0 : 0 < δ' := lt_min (half_pos hδ)
      (lt_min (half_pos (dist_pos.2 s.property.1)) (half_pos (dist_pos.2 s.property.2)))
    have hδ'δ : δ' < δ := lt_of_le_of_lt (min_le_left _ _) (half_lt_self hδ)
    let O : Set ScottArensBernsteinSpace := edgePt e '' Metric.ball s δ'
    have hOo : IsOpen O := (isOpenEmbedding_edgePt e).isOpenMap _ Metric.isOpen_ball
    have hcl_sub : closure O ⊆ edgePt e '' Metric.closedBall s δ' := by
      let r_away := min (dist s.val p₀ / 2) (dist s.val p₁ / 2)
      have hr_away : 0 < r_away :=
        lt_min (half_pos (dist_pos.2 s.property.1)) (half_pos (dist_pos.2 s.property.2))
      refine closure_minimal (image_mono Metric.ball_subset_closedBall)
        (isClosed_edgePt_image_of_away e Metric.isClosed_closedBall hr_away fun t ht ↦ ⟨?_, ?_⟩)
      · have h1 := dist_triangle s.val t.val p₀
        have h2 : dist t.val s.val ≤ dist s.val p₀ / 2 :=
          ht.trans ((min_le_right _ _).trans (min_le_left _ _))
        have h3 : r_away ≤ dist s.val p₀ / 2 := min_le_left _ _
        rw [dist_comm] at h2
        linarith
      · have h1 := dist_triangle s.val t.val p₁
        have h2 : dist t.val s.val ≤ dist s.val p₁ / 2 :=
          ht.trans ((min_le_right _ _).trans (min_le_right _ _))
        have h3 : r_away ≤ dist s.val p₁ / 2 := min_le_right _ _
        rw [dist_comm] at h2
        linarith
    refine ⟨interior (closure O), isRegularOpen_interior_closure _,
      hOo.subset_interior_closure ⟨s, Metric.mem_ball_self hδ'0, rfl⟩, ?_⟩
    intro w hw
    obtain ⟨t, ht, rfl⟩ := hcl_sub (interior_subset hw)
    exact hball (lt_of_le_of_lt ht hδ'δ)

/-- `ScottArensBernsteinSpace` is sequential. -/
theorem sequentialSpace : SequentialSpace ScottArensBernsteinSpace := by
  refine ⟨fun S hS ↦ ?_⟩
  rw [← isOpen_compl_iff]
  refine ⟨?_, fun e ↦ ?_, fun x hx y hxy ↦ ?_, fun x hx ↦ ?_⟩
  · rw [preimage_compl, isOpen_compl_iff]
    exact IsSeqClosed.isClosed fun u a hu hua ↦ hS hu ((continuous_vertex.tendsto a).comp hua)
  · rw [preimage_compl, isOpen_compl_iff]
    exact IsSeqClosed.isClosed fun u s hu hus ↦ hS hu (((continuous_edgePt e).tendsto s).comp hus)
  · constructor
    · by_contra hno; push Not at hno
      have hex : ∀ k : ℕ, ∃ s : OpenB,
          dist s.val p₀ < 1 / ((k : ℝ) + 1) ∧ edgePt ⟨(x, y), hxy⟩ s ∈ S := fun k ↦ by
        obtain ⟨s, hs1, hs2⟩ := hno (1 / ((k : ℝ) + 1)) (by positivity)
        exact ⟨s, hs1, not_not.1 hs2⟩
      choose s hs1 hs2 using hex
      have htend : Tendsto (fun k ↦ edgePt ⟨(x, y), hxy⟩ (s k)) atTop (𝓝 (vertex x)) := by
        rw [tendsto_nhds]
        intro W hWo hxW
        obtain ⟨ε, hε, hball⟩ := (hWo.2.2.1 x hxW y hxy).1
        obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
        exact eventually_atTop.2 ⟨N, fun k hk ↦
          hball (s k) ((hs1 k).trans (lt_of_le_of_lt
            (one_div_le_one_div_of_le (by positivity)
              (by exact_mod_cast Nat.add_le_add_right hk 1)) hN))⟩
      exact hx (hS hs2 htend)
    · by_contra hno; push Not at hno
      have hex : ∀ k : ℕ, ∃ s : OpenB,
          dist s.val p₁ < 1 / ((k : ℝ) + 1) ∧ edgePt ⟨(y, x), hxy.symm⟩ s ∈ S := fun k ↦ by
        obtain ⟨s, hs1, hs2⟩ := hno (1 / ((k : ℝ) + 1)) (by positivity)
        exact ⟨s, hs1, not_not.1 hs2⟩
      choose s hs1 hs2 using hex
      have htend : Tendsto (fun k ↦ edgePt ⟨(y, x), hxy.symm⟩ (s k)) atTop (𝓝 (vertex x)) := by
        rw [tendsto_nhds]
        intro W hWo hxW
        obtain ⟨ε, hε, hball⟩ := (hWo.2.2.1 x hxW y hxy).2
        obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
        exact eventually_atTop.2 ⟨N, fun k hk ↦
          hball (s k) ((hs1 k).trans (lt_of_le_of_lt
            (one_div_le_one_div_of_le (by positivity)
              (by exact_mod_cast Nat.add_le_add_right hk 1)) hN))⟩
      exact hx (hS hs2 htend)
  · have hVo : IsOpen (vertex ⁻¹' Sᶜ) := by
      rw [preimage_compl, isOpen_compl_iff]
      exact IsSeqClosed.isClosed fun u a hu hua ↦ hS hu ((continuous_vertex.tendsto a).comp hua)
    obtain ⟨U, hU_basis, hU_anti⟩ := (nhds x).exists_antitone_basis
    by_contra hno; push Not at hno
    have hex : ∀ k : ℕ, ∃ u ∈ interior (U k) ∩ (vertex ⁻¹' Sᶜ),
        ∃ v ∈ interior (U k) ∩ (vertex ⁻¹' Sᶜ),
        ∃ huv : u ≠ v, ∃ s : OpenB, edgePt ⟨(u, v), huv⟩ s ∈ S := fun k ↦ by
      have hUk : interior (U k) ∩ (vertex ⁻¹' Sᶜ) ∈ 𝓝 x :=
        inter_mem (interior_mem_nhds.2 (hU_basis.mem_of_mem trivial)) (hVo.mem_nhds hx)
      obtain ⟨u, hu, v, hv, huv, s, hs⟩ := hno (interior (U k) ∩ (vertex ⁻¹' Sᶜ))
        (isOpen_interior.inter hVo) (mem_of_mem_nhds hUk) inter_subset_right
      exact ⟨u, hu, v, hv, huv, s, not_not.1 hs⟩
    choose u hu v hv huv s hs using hex
    have htend : Tendsto (fun k ↦ edgePt ⟨(u k, v k), huv k⟩ (s k)) atTop (𝓝 (vertex x)) := by
      rw [tendsto_nhds]
      intro W hWo hxW
      obtain ⟨G, hGo, hxG, -, hGedge⟩ := hWo.2.2.2 x hxW
      obtain ⟨N, -, hNG⟩ := hU_basis.mem_iff.1 (hGo.mem_nhds hxG)
      refine eventually_atTop.2 ⟨N, fun k hk ↦ hGedge (u k) ?_ (v k) ?_ (huv k) (s k)⟩
      · exact hNG (hU_anti hk (interior_subset (hu k).1))
      · exact hNG (hU_anti hk (interior_subset (hv k).1))
    exact hx (hS hs htend)

/-- `ScottArensBernsteinSpace` is not Fréchet–Urysohn. -/
theorem not_frechetUrysohnSpace : ¬FrechetUrysohnSpace ScottArensBernsteinSpace := by
  classical
  intro hfu
  let x₀ : ScottArensSquare := ⟨ArensPlane.mk 0 0, ScottArensSquare.isArensSet.left_mem⟩
  let w : ScottArensSquare := ⟨ArensPlane.mk 1 0, ScottArensSquare.isArensSet.right_mem⟩
  have hx₀w : x₀ ≠ w := fun h ↦ by
    have := congrArg (fun p : ScottArensSquare ↦ p.val.x) h
    simp only [ArensPlane.x_mk, zero_ne_one, w, x₀] at this
  have hnot_iso : ¬IsOpen ({x₀} : Set ScottArensSquare) := fun hopen ↦
    ScottArensSquare.not_hasIsolatedPoint ⟨x₀, hopen⟩
  have hex_seq : ∃ z : ℕ → ScottArensSquare, Function.Injective z ∧
      (∀ n, z n ≠ x₀) ∧ (∀ n, z n ≠ w) ∧ Tendsto z atTop (𝓝 x₀) := by
    obtain ⟨U, hU_basis, hU_anti⟩ := (nhds x₀).exists_antitone_basis
    have hinf_nhd : ∀ G ∈ 𝓝 x₀, (G \ {x₀, w}).Infinite := by
      intro G hG hfin
      have hopen : IsOpen ({x₀} : Set ScottArensSquare) := by
        let F : Set ScottArensSquare := (G \ {x₀, w}) ∪ {w}
        have hFcl : IsClosed F := (hfin.union (finite_singleton w)).isClosed
        have h1 : {x₀} = interior G \ F := by
          ext a
          constructor
          · rintro rfl
            refine ⟨mem_interior_iff_mem_nhds.2 hG, ?_⟩
            rintro (⟨_, hnot⟩ | hEq)
            · exact hnot (Or.inl rfl)
            · exact hx₀w hEq
          · rintro ⟨haG, haF⟩
            by_contra hne
            apply haF
            by_cases haw : a = w
            · exact Or.inr haw
            · refine Or.inl ⟨interior_subset haG, ?_⟩
              rintro (rfl | rfl)
              · exact hne rfl
              · exact haw rfl
        rw [h1]
        exact isOpen_interior.sdiff hFcl
      exact hnot_iso hopen
    have hstep : ∀ (n : ℕ) (S : Finset ScottArensSquare),
        ∃ a ∈ U n, a ≠ x₀ ∧ a ≠ w ∧ a ∉ S := fun n S ↦ by
      have hinf := hinf_nhd (U n) (hU_basis.mem_of_mem trivial)
      obtain ⟨a, ha1, ha2⟩ := (hinf.sdiff S.finite_toSet).nonempty
      exact ⟨a, ha1.1, fun h ↦ ha1.2 (Or.inl h), fun h ↦ ha1.2 (Or.inr h), ha2⟩
    let lists : ℕ → List ScottArensSquare := Nat.rec [] fun n L ↦
      (hstep n L.toFinset).choose :: L
    let z : ℕ → ScottArensSquare := fun n ↦ (hstep n (lists n).toFinset).choose
    have hmem_lists : ∀ m k : ℕ, z m ∈ lists (m + 1 + k) := by
      intro m k
      induction k with
      | zero => exact List.mem_cons_self
      | succ k ih => exact List.mem_cons_of_mem _ ih
    refine ⟨z, ?_, fun n ↦ (hstep n (lists n).toFinset).choose_spec.2.1,
      fun n ↦ (hstep n (lists n).toFinset).choose_spec.2.2.1, ?_⟩
    · intro m n hmn
      by_contra hne
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hlt
        have hnot := (hstep (m + 1 + k) (lists (m + 1 + k)).toFinset).choose_spec.2.2.2
        have hmem : z m ∈ (lists (m + 1 + k)).toFinset := List.mem_toFinset.2 (hmem_lists m k)
        change z (m + 1 + k) ∉ (lists (m + 1 + k)).toFinset at hnot
        have hmn' : z m = z (m + 1 + k) := by
          rw [show m + 1 + k = m + k + 1 by omega]; exact hmn
        exact hnot (hmn' ▸ hmem)
      · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hgt
        have hnot := (hstep (n + 1 + k) (lists (n + 1 + k)).toFinset).choose_spec.2.2.2
        have hmem : z n ∈ (lists (n + 1 + k)).toFinset := List.mem_toFinset.2 (hmem_lists n k)
        change z (n + 1 + k) ∉ (lists (n + 1 + k)).toFinset at hnot
        have hmn' : z n = z (n + 1 + k) := by
          rw [show n + 1 + k = n + k + 1 by omega]; exact hmn.symm
        exact hnot (hmn' ▸ hmem)
    · rw [hU_basis.tendsto_right_iff]
      intro N _
      exact eventually_atTop.2 ⟨N, fun n hn ↦
        hU_anti hn (hstep n (lists n).toFinset).choose_spec.1⟩
  obtain ⟨z, hzinj, hzx₀, hzw, hztend⟩ := hex_seq
  let A : Set ScottArensBernsteinSpace :=
    {p | ∃ (n : ℕ) (s : OpenB), p = edgePt ⟨(z n, w), hzw n⟩ s}
  have hx₀_cl : vertex x₀ ∈ closure A := by
    rw [mem_closure_iff]
    intro W hWo hx₀W
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hztend (hWo.1.mem_nhds hx₀W))
    have hznW : vertex (z N) ∈ W := hN N le_rfl
    obtain ⟨ε, hε, hball⟩ := (hWo.2.2.1 (z N) hznW w (hzw N)).1
    have hball_ne : (Metric.ball p₀ ε ∩ {p₀, p₁}ᶜ : Set Bernstein).Nonempty := by
      have h1 : (Metric.ball p₀ (min ε (d₀ / 2)) \ {p₀} : Set Bernstein).Nonempty := by
        have hconn : IsPreconnected (Metric.ball p₀ (min ε (d₀ / 2))) :=
          isPreconnected_ball p₀ _
        by_contra hemp
        rw [Set.not_nonempty_iff_eq_empty] at hemp
        have hsub : Metric.ball p₀ (min ε (d₀ / 2)) ⊆ {p₀} := sdiff_eq_empty.1 hemp
        have hopen : IsOpen ({p₀} : Set Bernstein) := by
          have heq : ({p₀} : Set Bernstein) = Metric.ball p₀ (min ε (d₀ / 2)) :=
            subset_antisymm (singleton_subset_iff.2 (Metric.mem_ball_self
              (lt_min hε (half_pos d₀_pos)))) hsub
          rw [heq]; exact Metric.isOpen_ball
        have hnt : Nontrivial Bernstein := ⟨⟨p₀, p₁, p₀_ne_p₁⟩⟩
        have _ : PreconnectedSpace Bernstein := preconnectedSpace_bernstein
        have := isClopen_iff.1 ⟨isClosed_singleton, hopen⟩
        rcases this with h | h
        · exact (Set.singleton_nonempty p₀).ne_empty h
        · exact p₀_ne_p₁ (show p₀ = p₁ from (Set.eq_univ_iff_forall.1 h p₁).symm)
      obtain ⟨b, hb1, hb2⟩ := h1
      refine ⟨b, Metric.ball_subset_ball (min_le_left _ _) hb1, fun h ↦ ?_⟩
      rcases h with rfl | rfl
      · exact hb2 rfl
      · have : dist p₁ p₀ < d₀ / 2 := lt_of_lt_of_le hb1 (min_le_right _ _)
        rw [dist_comm] at this
        change d₀ < d₀ / 2 at this
        linarith [d₀_pos]
    obtain ⟨b, hb1, hb2⟩ := hball_ne
    let s : OpenB := ⟨b, fun h ↦ hb2 (Or.inl h), fun h ↦ hb2 (Or.inr h)⟩
    exact ⟨edgePt ⟨(z N, w), hzw N⟩ s, hball s hb1, N, s, rfl⟩
  obtain ⟨u, huA, hutend⟩ := hfu.closure_subset_seqClosure A hx₀_cl
  choose n_seq s_seq hu_eq using huA
  -- For each `n : ℕ`, `{k | n_seq k = n}` is finite.
  have hfin : ∀ n : ℕ, {k : ℕ | n_seq k = n}.Finite := fun n ↦ by
    let U : Set ScottArensSquare := ({z n, w} : Set ScottArensSquare)ᶜ
    have hUo : IsOpen U := (isClosed_singleton.union isClosed_singleton).isOpen_compl
    have hx₀U : x₀ ∈ U := by
      rintro (h | h)
      · exact hzx₀ n h.symm
      · exact hx₀w h
    let W := openLiftWith U (d₀ / 4)
    have hWo : IsOpen W := isOpen_openLiftWith hUo (by positivity [d₀_pos])
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hutend (hWo.mem_nhds hx₀U))
    refine (finite_lt_nat N).subset fun k hk ↦ ?_
    by_contra hge
    have hmem : u k ∈ W := hN k (not_lt.1 hge)
    rw [hu_eq k] at hmem
    rcases hmem with ⟨_, _, h1, _⟩ | ⟨h1, _⟩ | ⟨h2, _⟩
    · exact h1 (Or.inl (hk ▸ rfl))
    · exact h1 (Or.inl (hk ▸ rfl))
    · exact h2 (Or.inr rfl)
  -- Build an open neighbourhood `W` of `vertex x₀` disjoint from `range u`.
  let U : Set ScottArensSquare := ({w} : Set ScottArensSquare)ᶜ
  have hUo : IsOpen U := isClosed_singleton.isOpen_compl
  let ε : ScottArensSquare → ScottArensSquare → ℝ := fun a b ↦
    if ha : ∃ n, z n = a then
      if hb : b = w then
        let F : Finset ℕ := (hfin ha.choose).toFinset
        if hF : F.Nonempty then
          (F.inf' hF fun k ↦ dist (s_seq k).val p₀) / 2
        else d₀ / 4
      else d₀ / 4
    else d₀ / 4
  have hε_pos : ∀ a ∈ U, ∀ b, a ≠ b → 0 < ε a b := fun a _ b _ ↦ by
    dsimp only [ne_eq, Finite.toFinset_nonempty, dite_eq_ite, ε]
    split_ifs with ha hb hF
    · apply half_pos
      rw [Finset.lt_inf'_iff]
      intro k _
      exact dist_pos.2 (s_seq k).property.1
    · positivity [d₀_pos]
    · positivity [d₀_pos]
    · positivity [d₀_pos]
  let W := halfEdgeNbhd U (fun _ ↦ U) ε
  have hWo : IsOpen W :=
    isOpen_halfEdgeNbhd hUo (fun _ _ ↦ hUo) (fun _ h ↦ h) (fun _ _ ↦ subset_rfl) hε_pos
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hutend (hWo.mem_nhds hx₀w))
  have hmem : u N ∈ W := hN N le_rfl
  rw [hu_eq N] at hmem
  rcases hmem with ⟨_, _, _, h2⟩ | ⟨_, h1⟩ | ⟨h2, _⟩
  · exact h2 rfl
  · have ha : ∃ n, z n = z (n_seq N) := ⟨n_seq N, rfl⟩
    have hch : ha.choose = n_seq N := hzinj ha.choose_spec
    have hNmem : N ∈ (hfin ha.choose).toFinset := by
      rw [Set.Finite.mem_toFinset]; exact hch.symm
    have hFne : (hfin ha.choose).toFinset.Nonempty := ⟨N, hNmem⟩
    have hle : (hfin ha.choose).toFinset.inf' hFne (fun k ↦ dist (s_seq k).val p₀) ≤
        dist (s_seq N).val p₀ := Finset.inf'_le _ hNmem
    have hpos : 0 < dist (s_seq N).val p₀ := dist_pos.2 (s_seq N).property.1
    have hε_eq : ε (z (n_seq N)) w =
        ((hfin ha.choose).toFinset.inf' hFne fun k ↦ dist (s_seq k).val p₀) / 2 := by
      simp only [ε, ha, ↓reduceDIte, hFne]
    rw [hε_eq] at h1
    linarith
  · exact h2 rfl

/-- `ScottArensBernsteinSpace` is not pseudocompact. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace ScottArensBernsteinSpace := by
  intro hpc
  apply ScottArensSquare.not_pseudocompactSpace
  refine ⟨fun g ↦ ?_⟩
  let G : C(ScottArensBernsteinSpace, ℝ) := ⟨liftReal g, continuous_liftReal g.continuous⟩
  refine ⟨(hpc.bddAbove_range G).mono ?_, (hpc.bddBelow_range G).mono ?_⟩ <;>
    · rintro _ ⟨x, rfl⟩
      exact ⟨vertex x, liftReal_vertex g x⟩

/-- `ScottArensBernsteinSpace` is not sequentially discrete. -/
theorem not_sequentiallyDiscrete : ¬SequentiallyDiscreteSpace ScottArensBernsteinSpace := by
  intro hsd
  obtain ⟨x, y, hxy⟩ := nontrivial_scott.exists_pair_ne
  let e : Edge ScottArensSquare := ⟨(x, y), hxy⟩
  have hnot_iso : ∀ s : OpenB, ¬IsOpen ({s} : Set OpenB) := fun s hopen ↦ by
    have hopen_B : IsOpen ({s.val} : Set Bernstein) := by
      have h1 : IsOpen ({w : Bernstein | w ≠ p₀ ∧ w ≠ p₁}) :=
        isClosed_singleton.isOpen_compl.inter isClosed_singleton.isOpen_compl
      have heq : ((↑) : OpenB → Bernstein) '' ({s} : Set OpenB) = {s.val} := by simp only [ne_eq,
          image_singleton]
      rw [← heq]
      exact h1.isOpenEmbedding_subtypeVal.isOpenMap _ hopen
    have _ : PreconnectedSpace Bernstein := preconnectedSpace_bernstein
    rcases isClopen_iff.1 ⟨isClosed_singleton, hopen_B⟩ with h | h
    · exact (Set.singleton_nonempty _).ne_empty h
    · exact p₀_ne_p₁ (by
        have h1 := Set.eq_univ_iff_forall.1 h p₀
        have h2 := Set.eq_univ_iff_forall.1 h p₁
        exact h1.trans h2.symm)
  obtain ⟨b, hb1, hb2⟩ : ∃ b : Bernstein, b ≠ p₀ ∧ b ≠ p₁ := by
    obtain ⟨pt, hpt1, hpt2⟩ := BernsteinPlane.meets (BernsteinPlane.vertical 2)
    refine ⟨⟨pt, hpt2⟩, fun h ↦ ?_, fun h ↦ ?_⟩
    · have := congrArg (fun z : Bernstein ↦ z.val.1) h
      rw [p₀_fst] at this; change pt.1 = 0 at this; linarith [show pt.1 = 2 from hpt1]
    · have := congrArg (fun z : Bernstein ↦ z.val.1) h
      rw [p₁_fst] at this; change pt.1 = 1 at this; linarith [show pt.1 = 2 from hpt1]
  let s₀ : OpenB := ⟨b, hb1, hb2⟩
  have hex : ∀ k : ℕ, ∃ s : OpenB, s ≠ s₀ ∧ dist s s₀ < 1 / ((k : ℝ) + 1) := fun k ↦ by
    by_contra hno; push Not at hno
    have hsub : Metric.ball s₀ (1 / ((k : ℝ) + 1)) ⊆ {s₀} := fun t ht ↦ by
      by_contra hne; exact not_lt_of_ge (hno t hne) ht
    have heq : ({s₀} : Set OpenB) = Metric.ball s₀ (1 / ((k : ℝ) + 1)) :=
      subset_antisymm (singleton_subset_iff.2 (Metric.mem_ball_self (by positivity))) hsub
    exact hnot_iso s₀ (heq ▸ Metric.isOpen_ball)
  choose s hsne hsdist using hex
  have htend : Tendsto (fun k ↦ edgePt e (s k)) atTop (𝓝 (edgePt e s₀)) := by
    have ht : Tendsto s atTop (𝓝 s₀) := Metric.tendsto_atTop.2 fun ε hε ↦ by
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
      exact ⟨N, fun k hk ↦ (hsdist k).trans (lt_of_le_of_lt
        (one_div_le_one_div_of_le (by positivity)
          (by exact_mod_cast Nat.add_le_add_right hk 1)) hN)⟩
    exact ((continuous_edgePt e).tendsto s₀).comp ht
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hsd.eventually_eq_of_tendsto _ _ htend)
  exact hsne N (edgePt_injective e (hN N le_rfl))

/-- `ScottArensBernsteinSpace` is not anticompact. -/
theorem not_anticompactSpace : ¬AnticompactSpace ScottArensBernsteinSpace := by
  intro hac
  obtain ⟨x, y, hxy⟩ := nontrivial_scott.exists_pair_ne
  let e : Edge ScottArensSquare := ⟨(x, y), hxy⟩
  have hnot_iso : ∀ s : OpenB, ¬IsOpen ({s} : Set OpenB) := fun s hopen ↦ by
    have hopen_B : IsOpen ({s.val} : Set Bernstein) := by
      have h1 : IsOpen ({w : Bernstein | w ≠ p₀ ∧ w ≠ p₁}) :=
        isClosed_singleton.isOpen_compl.inter isClosed_singleton.isOpen_compl
      have heq : ((↑) : OpenB → Bernstein) '' ({s} : Set OpenB) = {s.val} := by simp only [ne_eq,
          image_singleton]
      rw [← heq]
      exact h1.isOpenEmbedding_subtypeVal.isOpenMap _ hopen
    have _ : PreconnectedSpace Bernstein := preconnectedSpace_bernstein
    rcases isClopen_iff.1 ⟨isClosed_singleton, hopen_B⟩ with h | h
    · exact (Set.singleton_nonempty _).ne_empty h
    · exact p₀_ne_p₁ (by
        have h1 := Set.eq_univ_iff_forall.1 h p₀
        have h2 := Set.eq_univ_iff_forall.1 h p₁
        exact h1.trans h2.symm)
  obtain ⟨b, hb1, hb2⟩ : ∃ b : Bernstein, b ≠ p₀ ∧ b ≠ p₁ := by
    obtain ⟨pt, hpt1, hpt2⟩ := BernsteinPlane.meets (BernsteinPlane.vertical 2)
    refine ⟨⟨pt, hpt2⟩, fun h ↦ ?_, fun h ↦ ?_⟩
    · have := congrArg (fun z : Bernstein ↦ z.val.1) h
      rw [p₀_fst] at this; change pt.1 = 0 at this; linarith [show pt.1 = 2 from hpt1]
    · have := congrArg (fun z : Bernstein ↦ z.val.1) h
      rw [p₁_fst] at this; change pt.1 = 1 at this; linarith [show pt.1 = 2 from hpt1]
  let s₀ : OpenB := ⟨b, hb1, hb2⟩
  have hpick : ∀ r : ℝ, 0 < r → ∃ s : OpenB, s ≠ s₀ ∧ dist s s₀ < r := fun r hr ↦ by
    by_contra hno; push Not at hno
    have hsub : Metric.ball s₀ r ⊆ {s₀} := fun t ht ↦ by
      by_contra hne; exact not_lt_of_ge (hno t hne) ht
    have heq : ({s₀} : Set OpenB) = Metric.ball s₀ r :=
      subset_antisymm (singleton_subset_iff.2 (Metric.mem_ball_self hr)) hsub
    exact hnot_iso s₀ (heq ▸ Metric.isOpen_ball)
  let build : ℕ → {s : OpenB // s ≠ s₀} := Nat.rec
    ⟨(hpick 1 one_pos).choose, (hpick 1 one_pos).choose_spec.1⟩
    fun n prev ↦
      ⟨(hpick (min (1 / ((n : ℝ) + 2)) (dist prev.val s₀))
          (lt_min (by positivity) (dist_pos.2 prev.property))).choose,
        (hpick (min (1 / ((n : ℝ) + 2)) (dist prev.val s₀))
          (lt_min (by positivity) (dist_pos.2 prev.property))).choose_spec.1⟩
  have hlt_step : ∀ n : ℕ, dist (build (n + 1)).val s₀ < dist (build n).val s₀ := fun n ↦
    lt_of_lt_of_le (hpick (min (1 / ((n : ℝ) + 2)) (dist (build n).val s₀))
      (lt_min (by positivity) (dist_pos.2 (build n).property))).choose_spec.2 (min_le_right _ _)
  have hanti : StrictAnti (fun n ↦ dist (build n).val s₀) :=
    strictAnti_nat_of_succ_lt hlt_step
  have hinj : Function.Injective (fun n ↦ (build n).val) := fun m n hmn ↦
    hanti.injective (congrArg (fun s : OpenB ↦ dist s s₀) hmn)
  have htend : Tendsto (fun k ↦ edgePt e (build k).val) atTop (𝓝 (edgePt e s₀)) := by
    have ht : Tendsto (fun k ↦ (build k).val) atTop (𝓝 s₀) := Metric.tendsto_atTop.2 fun ε hε ↦ by
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
      refine ⟨N + 1, fun k hk ↦ ?_⟩
      obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' (by omega : 1 ≤ k)
      have h1 : dist (build (m + 1)).val s₀ < 1 / ((m : ℝ) + 2) :=
        lt_of_lt_of_le (hpick (min (1 / ((m : ℝ) + 2)) (dist (build m).val s₀))
          (lt_min (by positivity) (dist_pos.2 (build m).property))).choose_spec.2 (min_le_left _ _)
      have hle' : (N : ℝ) + 1 ≤ (m : ℝ) + 2 := by exact_mod_cast (by omega : N + 1 ≤ m + 2)
      exact h1.trans (lt_of_le_of_lt (one_div_le_one_div_of_le (by positivity) hle') hN)
    exact ((continuous_edgePt e).tendsto s₀).comp ht
  have hcomp : IsCompact (insert (edgePt e s₀) (range fun k ↦ edgePt e (build k).val)) :=
    htend.isCompact_insert_range
  have hfin := (hac.finite_of_isCompact _ hcomp).subset (subset_insert _ _)
  exact Set.infinite_range_of_injective ((edgePt_injective e).comp hinj) hfin

/-- `ScottArensBernsteinSpace` is not σ-compact. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace ScottArensBernsteinSpace := by
  intro hsc
  obtain ⟨x, y, hxy⟩ := nontrivial_scott.exists_pair_ne
  let e : Edge ScottArensSquare := ⟨(x, y), hxy⟩
  have hinj : Function.Injective (edgeMap e) := by
    intro w₁ w₂ h
    by_cases h10 : w₁ = p₀
    · subst h10; rw [edgeMap_p₀] at h
      by_cases h20 : w₂ = p₀
      · exact h20.symm
      · by_cases h21 : w₂ = p₁
        · subst h21; rw [edgeMap_p₁] at h; exact (hxy (vertex_injective h)).elim
        · rw [edgeMap_of_mem_openB e ⟨w₂, h20, h21⟩] at h; cases h
    · by_cases h11 : w₁ = p₁
      · subst h11; rw [edgeMap_p₁] at h
        by_cases h20 : w₂ = p₀
        · subst h20; rw [edgeMap_p₀] at h; exact (hxy (vertex_injective h.symm)).elim
        · by_cases h21 : w₂ = p₁
          · exact h21.symm
          · rw [edgeMap_of_mem_openB e ⟨w₂, h20, h21⟩] at h; cases h
      · rw [edgeMap_of_mem_openB e ⟨w₁, h10, h11⟩] at h
        by_cases h20 : w₂ = p₀
        · subst h20; rw [edgeMap_p₀] at h; cases h
        · by_cases h21 : w₂ = p₁
          · subst h21; rw [edgeMap_p₁] at h; cases h
          · rw [edgeMap_of_mem_openB e ⟨w₂, h20, h21⟩] at h
            exact congrArg Subtype.val (edgePt_injective e h)
  have hcl : IsClosed (range (edgeMap e)) := by
    rw [← isOpen_compl_iff]
    let U : Set ScottArensSquare := ({x, y} : Set ScottArensSquare)ᶜ
    have hUo : IsOpen U := (isClosed_singleton.union isClosed_singleton).isOpen_compl
    have heq : (range (edgeMap e))ᶜ =
        openLiftWith U (d₀ / 4) ∪ ⋃ e' : {e' : Edge ScottArensSquare // e' ≠ e},
          range (edgePt e'.val) := by
      ext z
      cases z with
      | inl a =>
        constructor
        · intro ha
          left
          rintro (rfl | rfl)
          · exact ha ⟨p₀, edgeMap_p₀ e⟩
          · exact ha ⟨p₁, edgeMap_p₁ e⟩
        · rintro (ha | ⟨_, ⟨e', rfl⟩, s, hs⟩)
          · rintro ⟨w, hw⟩
            by_cases h0 : w = p₀
            · subst h0; rw [edgeMap_p₀] at hw; exact ha (Or.inl (vertex_injective hw.symm))
            · by_cases h1 : w = p₁
              · subst h1; rw [edgeMap_p₁] at hw; exact ha (Or.inr (vertex_injective hw.symm))
              · rw [edgeMap_of_mem_openB e ⟨w, h0, h1⟩] at hw; cases hw
          · cases hs
      | inr p =>
        rcases p with ⟨e', s⟩
        constructor
        · intro hnot
          have hne : e' ≠ e := fun h ↦ by subst h; exact hnot ⟨s.val, edgeMap_of_mem_openB e s⟩
          exact Or.inr (mem_iUnion.2 ⟨⟨e', hne⟩, s, rfl⟩)
        · rintro (h | h2) ⟨w, hw⟩
          · by_cases h0 : w = p₀
            · subst h0; rw [edgeMap_p₀] at hw; cases hw
            · by_cases h1 : w = p₁
              · subst h1; rw [edgeMap_p₁] at hw; cases hw
              · rw [edgeMap_of_mem_openB e ⟨w, h0, h1⟩] at hw
                obtain ⟨rfl, -⟩ := edgePt_eq_iff.1 hw
                rcases h with ⟨_, _, h1, _⟩ | ⟨h1, _⟩ | ⟨h2, _⟩
                · exact h1 (Or.inl rfl)
                · exact h1 (Or.inl rfl)
                · exact h2 (Or.inr rfl)
          · obtain ⟨⟨e'', hne⟩, t, ht⟩ := mem_iUnion.1 h2
            by_cases h0 : w = p₀
            · subst h0; rw [edgeMap_p₀] at hw; cases hw
            · by_cases h1 : w = p₁
              · subst h1; rw [edgeMap_p₁] at hw; cases hw
              · rw [edgeMap_of_mem_openB e ⟨w, h0, h1⟩] at hw
                exact hne ((edgePt_eq_iff.1 ht).1.trans (edgePt_eq_iff.1 hw).1.symm)
    rw [heq]
    exact (isOpen_openLiftWith hUo (by positivity [d₀_pos])).union
      (isOpen_iUnion fun e' ↦ (isOpenEmbedding_edgePt e'.val).isOpen_range)
  have hind : IsInducing (edgeMap e) := by
    refine isInducing_iff_nhds.2 fun w ↦ le_antisymm
      ((continuous_edgeMap e).continuousAt.tendsto.le_comap) ?_
    intro s hs
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hs
    let r := min ε (d₀ / 4)
    have hr : 0 < r := lt_min hε (by positivity [d₀_pos])
    by_cases h0 : w = p₀
    · subst h0
      let U : Set ScottArensSquare := ({y} : Set ScottArensSquare)ᶜ
      have hUo : IsOpen U := isClosed_singleton.isOpen_compl
      refine Filter.mem_comap.2 ⟨openLiftWith U r,
        (isOpen_openLiftWith hUo hr).mem_nhds (by rw [edgeMap_p₀]; exact hxy),
        fun v hv ↦ hball ?_⟩
      change edgeMap e v ∈ openLiftWith U r at hv
      by_cases hv0 : v = p₀
      · subst hv0; exact Metric.mem_ball_self hε
      · by_cases hv1 : v = p₁
        · subst hv1; rw [edgeMap_p₁] at hv; exact (hv rfl).elim
        · rw [edgeMap_of_mem_openB e ⟨v, hv0, hv1⟩] at hv
          rcases hv with ⟨_, _, _, h2⟩ | ⟨_, h1⟩ | ⟨h2, _⟩
          · exact (h2 rfl).elim
          · exact lt_of_lt_of_le h1 (min_le_left _ _)
          · exact (h2 rfl).elim
    · by_cases h1 : w = p₁
      · subst h1
        let U : Set ScottArensSquare := ({x} : Set ScottArensSquare)ᶜ
        have hUo : IsOpen U := isClosed_singleton.isOpen_compl
        refine Filter.mem_comap.2 ⟨openLiftWith U r,
          (isOpen_openLiftWith hUo hr).mem_nhds (by rw [edgeMap_p₁]; exact hxy.symm),
          fun v hv ↦ hball ?_⟩
        change edgeMap e v ∈ openLiftWith U r at hv
        by_cases hv0 : v = p₀
        · subst hv0; rw [edgeMap_p₀] at hv; exact (hv rfl).elim
        · by_cases hv1 : v = p₁
          · subst hv1; exact Metric.mem_ball_self hε
          · rw [edgeMap_of_mem_openB e ⟨v, hv0, hv1⟩] at hv
            rcases hv with ⟨_, _, h2, _⟩ | ⟨h2, _⟩ | ⟨_, h1'⟩
            · exact (h2 rfl).elim
            · exact (h2 rfl).elim
            · exact lt_of_lt_of_le h1' (min_le_left _ _)
      · let w' : OpenB := ⟨w, h0, h1⟩
        let O := edgePt e '' (Subtype.val ⁻¹' Metric.ball w ε : Set OpenB)
        have hOo : IsOpen O := (isOpenEmbedding_edgePt e).isOpenMap _
          (Metric.isOpen_ball.preimage continuous_subtypeVal)
        refine Filter.mem_comap.2 ⟨O, hOo.mem_nhds ⟨w', Metric.mem_ball_self hε,
          (edgeMap_of_mem_openB e w').symm⟩, fun v hv ↦ ?_⟩
        obtain ⟨u, hu, heq⟩ := hv
        have hvu : v = u.val := hinj (by rw [← heq, edgeMap_of_mem_openB])
        exact hball (hvu ▸ hu)
  have hce : IsClosedEmbedding (edgeMap e) := ⟨⟨hind, hinj⟩, hcl⟩
  exact BernsteinPlane.not_sigmaCompactSpace hce.sigmaCompactSpace

/-- `ScottArensBernsteinSpace` is meagre (not of second category). -/
theorem isMeagre_univ : IsMeagre (Set.univ : Set ScottArensBernsteinSpace) := by
  have _ : Countable (Edge ScottArensSquare) := inferInstance
  have hB_meagre : IsMeagre (univ : Set Bernstein) := BernsteinPlane.isMeagre_univ
  obtain ⟨S, hSnd, hSc, hScov⟩ := isMeagre_iff_countable_union_isNowhereDense.1 hB_meagre
  -- Each `edgePt e '' (Subtype.val ⁻¹' s)` is nowhere dense in `ScottArensBernsteinSpace`.
  let T : Set (Set ScottArensBernsteinSpace) :=
    (range fun x : ScottArensSquare ↦ ({vertex x} : Set ScottArensBernsteinSpace)) ∪
    ⋃ e : Edge ScottArensSquare,
      (fun s : Set Bernstein ↦ edgePt e '' (Subtype.val ⁻¹' s : Set OpenB)) '' S
  rw [isMeagre_iff_countable_union_isNowhereDense]
  refine ⟨T, ?_, (countable_range _).union (countable_iUnion fun _ ↦ hSc.image _), fun z _ ↦ ?_⟩
  · rintro t (⟨x, rfl⟩ | ht)
    · change interior (closure ({vertex x} : Set ScottArensBernsteinSpace)) = ∅
      rw [isClosed_singleton.closure_eq]
      refine eq_empty_of_forall_notMem fun w hw ↦ ?_
      have hwx : w = vertex x := interior_subset hw
      subst hwx
      obtain ⟨y, hxy⟩ := exists_ne x
      obtain ⟨ε, hε, hball⟩ := ((isOpen_iff.1 isOpen_interior).2.2.1 x hw y hxy.symm).1
      obtain ⟨b, hb1, hb2⟩ : ∃ b : Bernstein, dist b p₀ < ε ∧ b ≠ p₀ ∧ b ≠ p₁ := by
        have hconn := isPreconnected_ball p₀ (min ε (d₀ / 2))
        have hne : (Metric.ball p₀ (min ε (d₀ / 2)) \ {p₀} : Set Bernstein).Nonempty := by
          by_contra hemp
          rw [Set.not_nonempty_iff_eq_empty] at hemp
          have hopen : IsOpen ({p₀} : Set Bernstein) := by
            have heq : ({p₀} : Set Bernstein) = Metric.ball p₀ (min ε (d₀ / 2)) :=
              subset_antisymm (singleton_subset_iff.2 (Metric.mem_ball_self
                (lt_min hε (half_pos d₀_pos)))) (sdiff_eq_empty.1 hemp)
            rw [heq]; exact Metric.isOpen_ball
          have _ : PreconnectedSpace Bernstein := preconnectedSpace_bernstein
          rcases isClopen_iff.1 ⟨isClosed_singleton, hopen⟩ with h | h
          · exact (Set.singleton_nonempty _).ne_empty h
          · exact p₀_ne_p₁ (Set.eq_univ_iff_forall.1 h p₁).symm
        obtain ⟨b, hb1, hb2⟩ := hne
        refine ⟨b, lt_of_lt_of_le hb1 (min_le_left _ _), hb2, fun h ↦ ?_⟩
        subst h
        have : dist p₁ p₀ < d₀ / 2 := lt_of_lt_of_le hb1 (min_le_right _ _)
        rw [dist_comm] at this; change d₀ < d₀ / 2 at this; linarith [d₀_pos]
      have hmem := interior_subset (hball ⟨b, hb2⟩ hb1)
      cases hmem
    · obtain ⟨_, ⟨e, rfl⟩, s, hs, rfl⟩ := ht
      have hnd := hSnd s hs
      change interior (closure (edgePt e '' (Subtype.val ⁻¹' s : Set OpenB))) = ∅
      refine eq_empty_of_forall_notMem fun w hw ↦ ?_
      -- Since `interior (closure _)` is nonempty and open, it meets `edgePt e '' univ`!
      obtain ⟨q, hq1, ⟨u, hu, rfl⟩⟩ := mem_closure_iff.1 (interior_subset hw) _ isOpen_interior hw
      have hopen_B : IsOpen (((↑) : OpenB → Bernstein) ''
          (edgePt e ⁻¹' interior (closure (edgePt e '' (Subtype.val ⁻¹' s : Set OpenB))))) := by
        have h1 : IsOpen ({v : Bernstein | v ≠ p₀ ∧ v ≠ p₁}) :=
          isClosed_singleton.isOpen_compl.inter isClosed_singleton.isOpen_compl
        exact h1.isOpenEmbedding_subtypeVal.isOpenMap _
          (isOpen_interior.preimage (continuous_edgePt e))
      have hsub_B : ((↑) : OpenB → Bernstein) ''
          (edgePt e ⁻¹' interior (closure (edgePt e '' (Subtype.val ⁻¹' s : Set OpenB)))) ⊆
          closure s := by
        rintro _ ⟨v, hv, rfl⟩
        rw [mem_closure_iff]
        intro O hOo hvO
        have hOo' : IsOpen (edgePt e '' (Subtype.val ⁻¹' O : Set OpenB)) :=
          (isOpenEmbedding_edgePt e).isOpenMap _ (hOo.preimage continuous_subtypeVal)
        obtain ⟨_, ⟨v', hv'O, rfl⟩, ⟨v'', hv''s, heq⟩⟩ :=
          mem_closure_iff.1 (interior_subset hv) _ hOo' ⟨v, hvO, rfl⟩
        have hvv := edgePt_injective e heq
        subst hvv
        exact ⟨v''.val, hv'O, hv''s⟩
      have hmem : u.val ∈ interior (closure s) :=
        mem_interior.2 ⟨_, hsub_B, hopen_B, ⟨u, hq1, rfl⟩⟩
      rw [hnd] at hmem
      exact hmem
  · cases z with
    | inl x => exact mem_sUnion.2 ⟨{vertex x}, Or.inl ⟨x, rfl⟩, rfl⟩
    | inr p =>
      rcases p with ⟨e, s⟩
      obtain ⟨u, hu, hsu⟩ := mem_sUnion.1 (hScov (mem_univ s.val))
      exact mem_sUnion.2 ⟨_, Or.inr (mem_iUnion.2 ⟨e, ⟨u, hu, rfl⟩⟩), ⟨s, hsu, rfl⟩⟩

/-- `ScottArensBernsteinSpace` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet ScottArensBernsteinSpace := by
  intro ⟨D, hDc, hDt⟩
  obtain ⟨x, y, hxy⟩ := nontrivial_scott.exists_pair_ne
  let e : Edge ScottArensSquare := ⟨(x, y), hxy⟩
  let D' : Set Bernstein := edgeMap e ⁻¹' D
  have hinj : Function.Injective (edgeMap e) := by
    intro w₁ w₂ h
    by_cases h10 : w₁ = p₀
    · subst h10; rw [edgeMap_p₀] at h
      by_cases h20 : w₂ = p₀
      · exact h20.symm
      · by_cases h21 : w₂ = p₁
        · subst h21; rw [edgeMap_p₁] at h; exact (hxy (vertex_injective h)).elim
        · rw [edgeMap_of_mem_openB e ⟨w₂, h20, h21⟩] at h; cases h
    · by_cases h11 : w₁ = p₁
      · subst h11; rw [edgeMap_p₁] at h
        by_cases h20 : w₂ = p₀
        · subst h20; rw [edgeMap_p₀] at h; exact (hxy (vertex_injective h.symm)).elim
        · by_cases h21 : w₂ = p₁
          · exact h21.symm
          · rw [edgeMap_of_mem_openB e ⟨w₂, h20, h21⟩] at h; cases h
      · rw [edgeMap_of_mem_openB e ⟨w₁, h10, h11⟩] at h
        by_cases h20 : w₂ = p₀
        · subst h20; rw [edgeMap_p₀] at h; cases h
        · by_cases h21 : w₂ = p₁
          · subst h21; rw [edgeMap_p₁] at h; cases h
          · rw [edgeMap_of_mem_openB e ⟨w₂, h20, h21⟩] at h
            exact congrArg Subtype.val (edgePt_injective e h)
  exact
    Theorems.DispersionSetOnlyMainClosures.bernsteinConnectedSet_not_hasCountableDispersionSet
      ⟨D', hDc.preimage hinj, fun A hA hAc x hx y hy ↦ by
        have hsub : edgeMap e '' A ⊆ Dᶜ := by
          rintro _ ⟨w, hw, rfl⟩ hd
          exact hA hw hd
        exact hinj (hDt (edgeMap e '' A) hsub (hAc.image _ (continuous_edgeMap e).continuousOn)
          ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩)⟩

end ScottArensBernsteinSpaceClosures

/-! ## 10. `KModifiedMiller` -/

namespace KModifiedMillerClosures

open S2MillerRefinements KModifiedMiller

/-- `KModifiedMiller.Space hCH` is second countable. -/
theorem secondCountableTopology (hCH : continuum.{0} = aleph 1) :
    SecondCountableTopology (Space hCH) := by
  obtain ⟨B, hBc, -, hBb⟩ := exists_countable_basis MillerBiconnectedSet
  let S₁ : Set (Set (Space hCH)) := (fun V ↦ Space.mk '' V) '' B
  let S₂ : Set (Set (Space hCH)) := (fun W ↦ Space.mk '' (W \ seqSet hCH)) '' B
  refine ⟨⟨S₁ ∪ S₂, (hBc.image _).union (hBc.image _), ?_⟩⟩
  have h_open : ∀ u ∈ S₁ ∪ S₂, IsOpen u := by
    rintro _ (⟨V, hV, rfl⟩ | ⟨W, hW, rfl⟩)
    · refine ⟨V, ∅, hBb.isOpen hV, isOpen_empty, ?_⟩
      ext x; simp only [mem_preimage, mem_image, Space.ext_iff, exists_eq_right, empty_sdiff,
          empty_subset, sup_of_le_left]
    · refine ⟨∅, W, isOpen_empty, hBb.isOpen hW, ?_⟩
      ext x; simp only [mem_preimage, mem_image, Set.mem_sdiff, Space.ext_iff, exists_eq_right,
          empty_subset, sup_of_le_right]
  refine (isTopologicalBasis_of_isOpen_of_nhds h_open fun x U hxU hU ↦ ?_).eq_generateFrom
  · rcases x with ⟨x⟩
    obtain ⟨V, W, hV, hW, hUeq⟩ := isOpen_iff.1 hU
    have hmem : x ∈ V ∪ (W \ seqSet hCH) := hUeq ▸ hxU
    rcases hmem with hxV | ⟨hxW, hxnotK⟩
    · obtain ⟨G, hGB, hxG, hGV⟩ := hBb.mem_nhds_iff.1 (hV.mem_nhds hxV)
      refine ⟨Space.mk '' G, Or.inl ⟨G, hGB, rfl⟩, ⟨x, hxG, rfl⟩, ?_⟩
      rintro _ ⟨y, hyG, rfl⟩
      change y ∈ Space.mk ⁻¹' U
      rw [hUeq]; exact Or.inl (hGV hyG)
    · obtain ⟨G, hGB, hxG, hGW⟩ := hBb.mem_nhds_iff.1 (hW.mem_nhds hxW)
      refine ⟨Space.mk '' (G \ seqSet hCH), Or.inr ⟨G, hGB, rfl⟩, ⟨x, ⟨hxG, hxnotK⟩, rfl⟩, ?_⟩
      rintro _ ⟨y, ⟨hyG, hynotK⟩, rfl⟩
      change y ∈ Space.mk ⁻¹' U
      rw [hUeq]; exact Or.inr ⟨hGW hyG, hynotK⟩

/-- `KModifiedMiller.Space hCH` is not semiregular. -/
theorem not_semiregularSpace (hCH : continuum.{0} = aleph 1) :
    ¬SemiregularSpace (Space hCH) := by
  intro hsr
  let p₀ : Space hCH := ⟨millerOffSeedPoint hCH⟩
  let U₀ : Set (Space hCH) := Space.mk '' (univ \ seqSet hCH)
  have hU₀o : IsOpen U₀ := ⟨∅, univ, isOpen_empty, isOpen_univ, by ext x; simp [U₀, Space.ext_iff]⟩
  have hp₀U₀ : p₀ ∈ U₀ := by
    refine ⟨millerOffSeedPoint hCH, ⟨trivial, ?_⟩, rfl⟩
    rintro ⟨n, hn⟩
    exact (annuli hCH).center_ne_base n (by simpa only [annuli_base] using hn)
  have hbasis := (semiregularSpace_iff (Space hCH)).1 hsr
  obtain ⟨U, hUreg, hp₀U, hUU₀⟩ := hbasis.mem_nhds_iff.1 (hU₀o.mem_nhds hp₀U₀)
  have hUopen : IsOpen U := hUreg ▸ isOpen_interior
  obtain ⟨V, W, hV, hW, hUeq⟩ := isOpen_iff.1 hUopen
  have hp₀VW : millerOffSeedPoint hCH ∈ V ∪ W := by
    have hmem : millerOffSeedPoint hCH ∈ V ∪ (W \ seqSet hCH) := hUeq ▸ hp₀U
    exact hmem.elim Or.inl fun h ↦ Or.inr h.1
  have hsub_cl : Space.mk '' (V ∪ W) ⊆ closure U := by
    rintro _ ⟨y, hyVW, rfl⟩
    rw [mem_closure_iff]
    intro O hOo hyO
    obtain ⟨V', W', hV', hW', hOeq⟩ := isOpen_iff.1 hOo
    have hmemO : y ∈ V' ∪ (W' \ seqSet hCH) := hOeq ▸ hyO
    have hyO' : y ∈ V' ∪ W' := hmemO.elim Or.inl fun h ↦ Or.inr h.1
    obtain ⟨z, ⟨hz1, hz2⟩, hznotK⟩ := (dense_compl_seqSet hCH).inter_open_nonempty
      ((V ∪ W) ∩ (V' ∪ W')) ((hV.union hW).inter (hV'.union hW')) ⟨y, hyVW, hyO'⟩
    refine ⟨⟨z⟩, ?_, ?_⟩
    · change z ∈ Space.mk ⁻¹' O; rw [hOeq]; exact hz2.elim Or.inl fun h ↦ Or.inr ⟨h, hznotK⟩
    · change z ∈ Space.mk ⁻¹' U; rw [hUeq]; exact hz1.elim Or.inl fun h ↦ Or.inr ⟨h, hznotK⟩
  have hopen_VW : IsOpen (Space.mk (hCH := hCH) '' (V ∪ W)) := by
    refine ⟨V ∪ W, ∅, hV.union hW, isOpen_empty, ?_⟩
    ext x
    constructor
    · rintro ⟨y, hy, heq⟩
      have hxy : y = x := congrArg Space.toMiller heq
      exact Or.inl (hxy ▸ hy)
    · rintro (hx | hx)
      · exact ⟨x, hx, rfl⟩
      · exact False.elim hx.1
  have hsub_int : Space.mk '' (V ∪ W) ⊆ U := by
    rw [← hUreg]
    exact interior_maximal hsub_cl hopen_VW
  obtain ⟨N, hN⟩ := eventually_atTop.1
    ((annuli hCH).tendsto_center.eventually ((hV.union hW).mem_nhds
      (by simpa only [annuli_base, mem_union] using hp₀VW)))
  have hmemU₀ : (⟨(annuli hCH).center N⟩ : Space hCH) ∈ U₀ :=
    hUU₀ (hsub_int ⟨(annuli hCH).center N, hN N le_rfl, rfl⟩)
  obtain ⟨z, ⟨-, hznotK⟩, hzeq⟩ := hmemU₀
  have hcz : z = (annuli hCH).center N := congrArg Space.toMiller hzeq
  exact hznotK (hcz ▸ ⟨N, rfl⟩)

/-- `KModifiedMiller.Space hCH` is not pseudocompact. -/
theorem not_pseudocompactSpace (hCH : continuum.{0} = aleph 1) :
    ¬PseudocompactSpace (Space hCH) := by
  intro hpc
  have _ : PseudocompactSpace MillerBiconnectedSet :=
    PseudocompactSpace.of_surjective (continuous_toMiller hCH) (toMiller_surjective hCH)
  have _ : CountablyCompactSpace MillerBiconnectedSet :=
    countablyCompactSpace_of_limitPointCompact
      limitPointCompact_of_normalSpace_of_pseudocompactSpace
  have hcomp_M : CompactSpace MillerBiconnectedSet :=
    ⟨isCompact_iff_isSeqCompact.2 CountablyCompactSpace.isCountablyCompact_univ.isSeqCompact⟩
  have _ : BiconnectedSpace MillerBiconnectedSet := MillerBiconnectedSet.biconnectedSpace hCH
  have _ : Nontrivial MillerBiconnectedSet := MillerBiconnectedSet.nontrivial hCH
  have hss : Subsingleton MillerBiconnectedSet :=
    subsingleton_of_compactSpace_of_t2Space_of_biconnectedSpace
  exact not_subsingleton_iff_nontrivial.2 inferInstance hss

/-- `KModifiedMiller.Space hCH` is not sequentially discrete. -/
theorem not_sequentiallyDiscrete (hCH : continuum.{0} = aleph 1) :
    ¬SequentiallyDiscreteSpace (Space hCH) := by
  intro hsd
  let p₀ : MillerBiconnectedSet := millerOffSeedPoint hCH
  have _ : ConnectedSpace MillerBiconnectedSet := MillerBiconnectedSet.connectedSpace hCH
  have _ : Nontrivial MillerBiconnectedSet := MillerBiconnectedSet.nontrivial hCH
  obtain ⟨y₀, hy₀⟩ := exists_ne p₀
  have hnot_iso : ¬IsOpen ({y₀} : Set MillerBiconnectedSet) := fun hopen ↦ by
    rcases isClopen_iff.1 ⟨isClosed_singleton, hopen⟩ with h | h
    · exact (Set.singleton_nonempty _).ne_empty h
    · exact hy₀ (Set.eq_univ_iff_forall.1 h p₀).symm
  have hex : ∀ k : ℕ, ∃ y : MillerBiconnectedSet,
      y ≠ y₀ ∧ y ≠ p₀ ∧ dist y y₀ < 1 / ((k : ℝ) + 1) := fun k ↦ by
    by_contra hno; push Not at hno
    let r := min (1 / ((k : ℝ) + 1)) (dist y₀ p₀)
    have hr : 0 < r := lt_min (by positivity) (dist_pos.2 hy₀)
    have hsub : Metric.ball y₀ r ⊆ {y₀} := fun y hy ↦ by
      by_contra hne
      have hne0 : y ≠ p₀ := fun h ↦ by
        subst h
        have : dist p₀ y₀ < dist y₀ p₀ := lt_of_lt_of_le hy (min_le_right _ _)
        rw [dist_comm] at this; exact lt_irrefl _ this
      exact not_lt_of_ge (hno y hne hne0) (lt_of_lt_of_le hy (min_le_left _ _))
    have heq : ({y₀} : Set MillerBiconnectedSet) = Metric.ball y₀ r :=
      subset_antisymm (singleton_subset_iff.2 (Metric.mem_ball_self hr)) hsub
    exact hnot_iso (heq ▸ Metric.isOpen_ball)
  choose y hy1 hy2 hydist using hex
  let e := (complBaseHomeomorph hCH).symm
  have htend_sub : Tendsto (fun k ↦ (⟨y k, hy2 k⟩ : {z : MillerBiconnectedSet // z ≠ p₀}))
      atTop (𝓝 ⟨y₀, hy₀⟩) := by
    rw [tendsto_subtype_rng]
    exact Metric.tendsto_atTop.2 fun ε hε ↦ by
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
      exact ⟨N, fun k hk ↦ (hydist k).trans (lt_of_le_of_lt
        (one_div_le_one_div_of_le (by positivity)
          (by exact_mod_cast Nat.add_le_add_right hk 1)) hN)⟩
  have htend : Tendsto (fun k ↦ (e ⟨y k, hy2 k⟩).val) atTop (𝓝 (e ⟨y₀, hy₀⟩).val) :=
    ((continuous_subtypeVal.comp e.continuous).tendsto _).comp htend_sub
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hsd.eventually_eq_of_tendsto _ _ htend)
  exact hy1 N (congrArg Space.toMiller (hN N le_rfl))

/-- `KModifiedMiller.Space hCH` is not anticompact. -/
theorem not_anticompactSpace (hCH : continuum.{0} = aleph 1) :
    ¬AnticompactSpace (Space hCH) := by
  intro hac
  let p₀ : MillerBiconnectedSet := millerOffSeedPoint hCH
  have _ : ConnectedSpace MillerBiconnectedSet := MillerBiconnectedSet.connectedSpace hCH
  have _ : Nontrivial MillerBiconnectedSet := MillerBiconnectedSet.nontrivial hCH
  obtain ⟨y₀, hy₀⟩ := exists_ne p₀
  have hnot_iso : ¬IsOpen ({y₀} : Set MillerBiconnectedSet) := fun hopen ↦ by
    rcases isClopen_iff.1 ⟨isClosed_singleton, hopen⟩ with h | h
    · exact (Set.singleton_nonempty _).ne_empty h
    · exact hy₀ (Set.eq_univ_iff_forall.1 h p₀).symm
  have hpick : ∀ r : ℝ, 0 < r →
      ∃ y : MillerBiconnectedSet, y ≠ y₀ ∧ y ≠ p₀ ∧ dist y y₀ < r := fun r hr ↦ by
    by_contra hno; push Not at hno
    let r' := min r (dist y₀ p₀)
    have hr' : 0 < r' := lt_min hr (dist_pos.2 hy₀)
    have hsub : Metric.ball y₀ r' ⊆ {y₀} := fun y hy ↦ by
      by_contra hne
      have hne0 : y ≠ p₀ := fun h ↦ by
        subst h
        have : dist p₀ y₀ < dist y₀ p₀ := lt_of_lt_of_le hy (min_le_right _ _)
        rw [dist_comm] at this; exact lt_irrefl _ this
      exact not_lt_of_ge (hno y hne hne0) (lt_of_lt_of_le hy (min_le_left _ _))
    have heq : ({y₀} : Set MillerBiconnectedSet) = Metric.ball y₀ r' :=
      subset_antisymm (singleton_subset_iff.2 (Metric.mem_ball_self hr')) hsub
    exact hnot_iso (heq ▸ Metric.isOpen_ball)
  let build : ℕ → {y : MillerBiconnectedSet // y ≠ y₀ ∧ y ≠ p₀} := Nat.rec
    ⟨(hpick 1 one_pos).choose, (hpick 1 one_pos).choose_spec.1,
      (hpick 1 one_pos).choose_spec.2.1⟩
    fun n prev ↦
      ⟨(hpick (min (1 / ((n : ℝ) + 2)) (dist prev.val y₀))
          (lt_min (by positivity) (dist_pos.2 prev.property.1))).choose,
        (hpick (min (1 / ((n : ℝ) + 2)) (dist prev.val y₀))
          (lt_min (by positivity) (dist_pos.2 prev.property.1))).choose_spec.1,
        (hpick (min (1 / ((n : ℝ) + 2)) (dist prev.val y₀))
          (lt_min (by positivity) (dist_pos.2 prev.property.1))).choose_spec.2.1⟩
  have hlt_step : ∀ n : ℕ, dist (build (n + 1)).val y₀ < dist (build n).val y₀ := fun n ↦
    lt_of_lt_of_le (hpick (min (1 / ((n : ℝ) + 2)) (dist (build n).val y₀))
      (lt_min (by positivity) (dist_pos.2 (build n).property.1))).choose_spec.2.2 (min_le_right _ _)
  have hanti : StrictAnti (fun n ↦ dist (build n).val y₀) :=
    strictAnti_nat_of_succ_lt hlt_step
  have hinj : Function.Injective (fun n ↦ (build n).val) := fun m n hmn ↦
    hanti.injective (congrArg (fun y : MillerBiconnectedSet ↦ dist y y₀) hmn)
  let e := (complBaseHomeomorph hCH).symm
  have htend_sub : Tendsto (fun k ↦ (⟨(build k).val, (build k).property.2⟩ :
      {z : MillerBiconnectedSet // z ≠ p₀})) atTop (𝓝 ⟨y₀, hy₀⟩) := by
    rw [tendsto_subtype_rng]
    exact Metric.tendsto_atTop.2 fun ε hε ↦ by
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
      refine ⟨N + 1, fun k hk ↦ ?_⟩
      obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' (by omega : 1 ≤ k)
      have h1 : dist (build (m + 1)).val y₀ < 1 / ((m : ℝ) + 2) :=
        lt_of_lt_of_le (hpick (min (1 / ((m : ℝ) + 2)) (dist (build m).val y₀))
          (lt_min (by positivity) (dist_pos.2 (build m).property.1))).choose_spec.2.2
          (min_le_left _ _)
      have hle' : (N : ℝ) + 1 ≤ (m : ℝ) + 2 := by exact_mod_cast (by omega : N + 1 ≤ m + 2)
      exact h1.trans (lt_of_le_of_lt (one_div_le_one_div_of_le (by positivity) hle') hN)
  have htend : Tendsto (fun k ↦ (e ⟨(build k).val, (build k).property.2⟩).val)
      atTop (𝓝 (e ⟨y₀, hy₀⟩).val) :=
    ((continuous_subtypeVal.comp e.continuous).tendsto _).comp htend_sub
  have hcomp : IsCompact (insert (e ⟨y₀, hy₀⟩).val
      (range fun k ↦ (e ⟨(build k).val, (build k).property.2⟩).val)) :=
    htend.isCompact_insert_range
  have hfin := (hac.finite_of_isCompact _ hcomp).subset (subset_insert _ _)
  have hinj' : Function.Injective (fun k ↦ (e ⟨(build k).val, (build k).property.2⟩).val) :=
    fun m n h ↦ hinj (congrArg Space.toMiller h)
  exact Set.infinite_range_of_injective hinj' hfin

/-- `KModifiedMiller.Space hCH` is not σ-compact. -/
theorem not_sigmaCompactSpace (hCH : continuum.{0} = aleph 1) :
    ¬SigmaCompactSpace (Space hCH) := by
  intro hsc
  have hsc_M : SigmaCompactSpace MillerBiconnectedSet := by
    rw [← isSigmaCompact_univ_iff]
    rw [← (toMiller_surjective hCH).range_eq, ← image_univ]
    exact isSigmaCompact_univ.image (continuous_toMiller hCH)
  have _ : BiconnectedSpace MillerBiconnectedSet := MillerBiconnectedSet.biconnectedSpace hCH
  have _ : Nontrivial MillerBiconnectedSet := MillerBiconnectedSet.nontrivial hCH
  have hss : Subsingleton MillerBiconnectedSet :=
    subsingleton_of_sigmaCompactSpace_of_t2Space_of_normalSpace_of_biconnectedSpace
  exact not_subsingleton_iff_nontrivial.2 inferInstance hss

/-- `KModifiedMiller.Space hCH` has a countable dispersion set (namely the lift of
`MillerCH.seed`). -/
theorem hasCountableDispersionSet (hCH : continuum.{0} = aleph 1) :
    HasCountableDispersionSet (Space hCH) := by
  let D : Set (Space hCH) := {x | x.toMiller.val ∈ MillerCH.seed}
  refine ⟨D, ?_, ?_⟩
  · have hinj : Function.Injective (fun x : Space hCH ↦ x.toMiller.val) :=
      Subtype.val_injective.comp (toMiller_injective hCH)
    exact MillerCH.seed_countable.preimage hinj
  · intro A hA hAc
    by_contra hns
    have hns' : ¬(Space.toMiller '' A).Subsingleton := fun hs ↦ hns fun x hx y hy ↦
      toMiller_injective hCH (hs ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩)
    obtain ⟨m, ⟨⟨a, haA, rfl⟩, -⟩, hmS⟩ := exists_inter_seed_of_preconnected hCH
      (hAc.image _ (continuous_toMiller hCH).continuousOn) hns'
      (hAc.image _ (continuous_toMiller hCH).continuousOn) hns'
    exact hA haA hmS

end KModifiedMillerClosures

end TopologyByExample.MediumCluster4MainClosures
