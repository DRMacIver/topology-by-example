/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.ShrinkingLemma
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CompactHausdorffBatch11LocallyCompactParacompact
import all TopologyByExample.Theorems.CompactHausdorffBatch11LocallyCompactParacompact
public import TopologyByExample.Theorems.CompleteProperties
import all TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.NormalParacompactScattered
import all TopologyByExample.Theorems.NormalParacompactScattered
public import TopologyByExample.Theorems.OmegaOneShrinking
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PiCharts
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SemimetrizableProperties
public import TopologyByExample.Theorems.SparseTwin002
public import TopologyByExample.Theorems.SparseTwin053
public import TopologyByExample.Theorems.SparseTwin059
public import TopologyByExample.Theorems.SparseTwin088
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Theorems.LeafBundle023`

Sparse DAG bundle of 20 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.PiChoquet
section _Consolidated_001

/-!
# Strong Choquet strategies by compactness and scattered ranks

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.StronglyChoquetSpace

variable {X : Type*} [TopologicalSpace X]

/-- In a scattered space, each change of marked point can be made to decrease the rank. -/
theorem scattered [ScatteredSpace X] : StronglyChoquetSpace X := by
  obtain ⟨α, hα⟩ := iteratedDerivedSet_mem_fixedPoints (univ : Set X)
  have hp : Preperfect (iteratedDerivedSet (univ : Set X) α) :=
    preperfect_iff_eq_relDerivedSet.mpr (Function.mem_fixedPoints_iff.mp hα).symm
  have he := ScatteredSpace.eq_empty_of_preperfect _ hp
  choose r _ hmem W hw hx hi using exists_stage_open_isolating he
  refine tactic (fun _ x _ V ↦ V ⊆ W x) (fun n x U hu ↦ ?_) fun x U hu ha hr ↦ ?_
  · exact ⟨U ∩ W x, inter_mem hu ((hw x).mem_nhds (hx x)), inter_subset_left, inter_subset_right⟩
  · obtain ⟨y, ⟨m, rfl⟩, hm⟩ := Ordinal.lt_wf.has_min (range (r ∘ x)) (range_nonempty _)
    obtain ⟨V, -, -, hv, hs⟩ := hr m
    refine ⟨x m, fun n ↦ ?_⟩
    rcases le_or_gt n m with hn | hn
    · exact ha hn (mem_of_mem_nhds (hu m))
    have hnw := hv (hs (ha hn (mem_of_mem_nhds (hu n))))
    have hle : r (x m) ≤ r (x n) := not_lt.mp (hm _ (mem_range_self n))
    have eq : x n = x m := (hi (x m)).subset
      ⟨hnw, iteratedDerivedSet_antitone _ hle (hmem _)⟩
    exact eq ▸ mem_of_mem_nhds (hu n)

/-- Nested compact neighbourhoods have a common point inside the first Hausdorff one. -/
theorem local_hausdorff [LocallyCompactSpace X] [LocallyHausdorffSpace X] :
    StronglyChoquetSpace X := by
  refine tactic (fun _ _ _ V ↦ IsCompact V ∧ T2Space V) (fun n x U hu ↦ ?_)
    fun x U hu _ hr ↦ ?_
  · obtain ⟨s, hs, ht⟩ := LocallyHausdorffSpace.out x
    obtain ⟨K, hk, hks, hc⟩ := local_compact_nhds (inter_mem hu hs)
    exact ⟨K, hk, hks.trans inter_subset_left, hc,
      (IsEmbedding.inclusion (hks.trans inter_subset_right)).t2Space⟩
  · choose V hv hs hc hn using hr
    have ha : Antitone V := antitone_nat_of_succ_le fun n ↦ (hs _).trans (hn n)
    have : T2Space (V 0) := (hc 0).2
    let K (n : ℕ) := (Subtype.val : V 0 → X) ⁻¹' V n
    have hk (n : ℕ) : IsCompact (K n) := by
      apply IsInducing.subtypeVal.isCompact_iff.mpr
      rw [show K n = _ from rfl, image_preimage_eq_of_subset]
      · exact (hc n).1
      · simpa using ha (Nat.zero_le n)
    have he (n : ℕ) : (K n).Nonempty := by
      have hm := mem_of_mem_nhds (hv n)
      exact ⟨⟨_, ha (Nat.zero_le n) hm⟩, hm⟩
    obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed K
      (fun n ↦ preimage_mono (ha (Nat.le_succ n))) he (hk 0) (fun n ↦ (hk n).isClosed)
    exact ⟨z, fun n ↦ hs n (mem_iInter.mp hz n)⟩

end TopologyByExample.StronglyChoquetSpace

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.PiChoquetMetric
section _Consolidated_002

/-!
# Strong Choquet games and complete metrizability

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Metric Set Filter

namespace TopologyByExample.StronglyChoquetSpace

variable {X : Type*} [MetricSpace X]

private def finiteNear {A : Type*} (f : X → A) :=
  ∀ x : X, ∃ U ∈ 𝓝 x, (f '' U).Finite

private theorem combine {A B : Type*} {p : X → A} (hp : finiteNear p)
    {g : A → X → B} (hg : ∀ a, finiteNear (g a)) :
    finiteNear (fun x ↦ g (p x) x) := by
  intro x
  obtain ⟨U, hu, hf⟩ := hp x
  choose V hv hV using fun a ↦ hg a x
  refine ⟨U ∩ ⋂ a ∈ p '' U, V a, inter_mem hu ((biInter_mem hf).mpr fun a _ ↦ hv a), ?_⟩
  apply (hf.biUnion fun a _ ↦ hV a).subset
  rintro _ ⟨y, hy, rfl⟩
  have h := mem_image_of_mem p hy.1
  exact mem_iUnion₂.mpr ⟨_, h, mem_image_of_mem _ (mem_iInter₂.mp hy.2 _ h)⟩

private abbrev Mark (X : Type*) := X × Set X
private abbrev Strategy (X : Type*) := (n : ℕ) → (Fin n → Mark X) → Mark X → Set X

private def answer (V : Strategy X) : (n : ℕ) → (Fin n → Mark X) → Set X
  | 0, _ => univ
  | n+1, t => V n (fun i ↦ t i.castSucc) (t (Fin.last n))

private theorem choice_on_closed (V : Strategy X)
    (hv : ∀ n t p, p.2 ∈ 𝓝 p.1 → V n t p ∈ 𝓝 p.1 ∧ V n t p ⊆ p.2)
    (n : ℕ) (a : Fin n → Mark X) (D : Set X) (hd : IsClosed D)
    (hs : D ⊆ interior (answer V n a)) :
    ∃ q : X → Mark X, finiteNear q ∧
      (∀ x ∈ D, (q x).2 ∈ 𝓝 (q x).1 ∧ (q x).2 ⊆ answer V n a ∧
        (q x).2 ⊆ ball (q x).1 (1 / (n + 1 : ℝ)) ∧ x ∈ (q x).2) ∧
      ∀ b, closure {x ∈ D | q x = b} ⊆ interior (V n a b) := by
  classical
  let m (x : X) : Mark X := (x, ball x (1 / (n+1 : ℝ)) ∩ interior (answer V n a))
  have hm (x : X) (hx : x ∈ D) : (m x).2 ∈ 𝓝 (m x).1 :=
    inter_mem (ball_mem_nhds _ (by positivity)) (isOpen_interior.mem_nhds (hs hx))
  let U (x : X) := if x ∈ D then interior (V n a (m x)) else Dᶜ
  have ho (x : X) : IsOpen (U x) := by
    unfold U
    split
    · exact isOpen_interior
    · exact hd.isOpen_compl
  have hu : ⋃ x, U x = univ := by
    apply eq_univ_of_forall
    intro x
    refine mem_iUnion.mpr ⟨x, ?_⟩
    unfold U
    split
    next hx => exact mem_interior_iff_mem_nhds.mpr (hv _ _ _ (hm x hx)).1
    next hx => exact hx
  have : ParacompactSpace X := paracompactSpace_of_pseudoMetrizableSpace
  obtain ⟨ι, W, hw, hc, hl, hsub⟩ := ParacompactSpace.locallyFinite_refinement X U ho hu
  obtain ⟨K, hk, hcl, hkw⟩ := exists_iUnion_eq_closed_subset hw hl.point_finite hc
  choose y hy using hsub
  choose i hi using fun z ↦ mem_iUnion.mp (hk.symm ▸ mem_univ z : z ∈ ⋃ i, K i)
  let q (x : X) := m (y (i x))
  have aux (j : ι) (h : (K j ∩ D).Nonempty) :
      y j ∈ D ∧ K j ⊆ interior (V n a (m (y j))) := by
    have ht := (hkw j).trans (hy j)
    unfold U at ht
    split at ht
    next hx => exact ⟨hx, ht⟩
    next =>
      obtain ⟨z, hz, hz'⟩ := h
      exact (ht hz hz').elim
  refine ⟨q, ?_, ?_, ?_⟩
  · intro x
    obtain ⟨T, ht, hf⟩ := hl x
    refine ⟨T, ht, (hf.image (fun j ↦ m (y j))).subset ?_⟩
    rintro _ ⟨z, hz, rfl⟩
    exact ⟨i z, ⟨z, hkw _ (hi z), hz⟩, rfl⟩
  · intro x hx
    obtain ⟨h, h'⟩ := aux (i x) ⟨x, hi x, hx⟩
    exact ⟨hm _ h, inter_subset_right.trans interior_subset, inter_subset_left,
      (hv _ _ _ (hm _ h)).2 (interior_subset (h' (hi x)))⟩
  · intro b
    let J := {j : ι | (K j ∩ D).Nonempty ∧ m (y j) = b}
    have hf : LocallyFinite (fun j : J ↦ K j.val) :=
      (hl.subset hkw).comp_injective Subtype.val_injective
    refine (closure_minimal (t := ⋃ j : J, K j.val) ?_
      (hf.isClosed_iUnion fun j ↦ hcl _)).trans ?_
    · intro x hx
      exact mem_iUnion.mpr ⟨⟨i x, ⟨x, hi x, hx.1⟩, hx.2⟩, hi x⟩
    · apply iUnion_subset
      intro j
      rw [← j.property.2]
      exact (aux _ j.property.1).2

private theorem covers_of_strategy [Nonempty X] [h : StronglyChoquetSpace X] :
    CompleteCovers X := by
  classical
  obtain ⟨V, hv, hw⟩ := h.out
  let D (n : ℕ) (t : X → Fin n → Mark X) (a : Fin n → Mark X) := closure {x | t x = a}
  choose! q hq ha hc using fun n (t : X → Fin n → Mark X) a
      (hs : D n t a ⊆ interior (answer V n a)) ↦
    choice_on_closed V hv n a _ isClosed_closure hs
  let step (n : ℕ) (r : ∀ i < n, X → Mark X) (x : X) :=
    let t (y : X) (i : Fin n) := r i i.isLt y
    q n t (t x) x
  let p := Nat.lt_wfRel.wf.fix step
  let t (n : ℕ) (x : X) (i : Fin n) := p i x
  have he (n : ℕ) (x : X) : p n x = q n (t n) (t n x) x := by
    unfold p
    rw [WellFounded.fix_eq]
  have hs (n : ℕ) (a : Fin n → Mark X) : D n (t n) a ⊆ interior (answer V n a) := by
    induction n with
    | zero => simp [answer]
    | succ n ih =>
      let b (i : Fin n) := a i.castSucc
      apply (closure_mono _).trans
        (hc n (t n) b (ih b) (a (Fin.last n)))
      intro x hx
      have hb : t n x = b := funext fun i ↦ congrFun (show t (n+1) x = a from hx) i.castSucc
      refine ⟨subset_closure hb, ?_⟩
      rw [← hb, ← he]
      exact congrFun (show t (n+1) x = a from hx) (Fin.last n)
  have hf (n : ℕ) : finiteNear (p n) := by
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      have ht : finiteNear (t n) := by
        intro x
        choose W hw hfin using fun i : Fin n ↦ ih i i.isLt x
        refine ⟨⋂ i, W i, iInter_mem.mpr hw, (Set.Finite.pi hfin).subset ?_⟩
        rintro _ ⟨y, hy, rfl⟩ i _
        exact mem_image_of_mem _ (mem_iInter.mp hy i)
      rw [show p n = _ from funext (he n)]
      exact combine ht (fun a ↦ hq _ _ a (hs _ a))
  have legal (n : ℕ) (x : X) : (p n x).2 ∈ 𝓝 (p n x).1 ∧
      (p n x).2 ⊆ answer V n (t n x) ∧
      (p n x).2 ⊆ ball (p n x).1 (1 / (n + 1 : ℝ)) ∧ x ∈ (p n x).2 := by
    rw [he]
    exact ha _ _ _ (hs n (t n x)) x (subset_closure rfl)
  choose U hu hU using hf
  refine ⟨U, hu, fun F hF ↦ ?_⟩
  have marked (n : ℕ) : ∃ a, ∀ᶠ x in (F : Filter X), p n x = a := by
    obtain ⟨x, hx⟩ := hF n
    have hem : ∀ᶠ y in (F : Filter X), ∃ a ∈ p n '' U n x, p n y = a :=
      (show ∀ᶠ y in (F : Filter X), y ∈ U n x from hx).mono fun y hy ↦
        ⟨_, mem_image_of_mem _ hy, rfl⟩
    obtain ⟨a, -, hh⟩ := (hU n x).frequently_exists.mp hem.frequently
    exact ⟨a, Ultrafilter.frequently_iff_eventually.mp hh⟩
  choose a ha using marked
  have hp (n : ℕ) : (a n).2 ∈ 𝓝 (a n).1 ∧
      (a n).2 ⊆ answer V n (past a n) ∧
      (a n).2 ⊆ ball (a n).1 (1 / (n + 1 : ℝ)) ∧ (a n).2 ∈ F := by
    have hist : ∀ᶠ x in (F : Filter X), t n x = past a n := by
      have H : ∀ᶠ x in (F : Filter X), ∀ i : Fin n, p i x = a i :=
        eventually_all.mpr fun i ↦ ha i
      exact H.mono fun _ hx ↦ funext hx
    obtain ⟨x, hx, htx⟩ := ((ha n).and hist).exists
    have hl := legal n x
    rw [hx, htx] at hl
    refine ⟨hl.1, hl.2.1, hl.2.2.1, ?_⟩
    exact (ha n).mono fun y hy ↦ hy ▸ (legal n y).2.2.2
  obtain ⟨x, hx⟩ := hw a (fun n ↦ (hp n).1) (fun n ↦ (hp (n+1)).2.1)
  refine ⟨x, Metric.nhds_basis_ball.ge_iff.mpr fun ε hε ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  obtain ⟨-, -, hs, hm⟩ := hp n
  refine mem_of_superset hm fun y hy ↦ mem_ball.mpr ?_
  exact lt_of_le_of_lt (dist_triangle_right y x (a n).1)
    ((add_lt_add ((mem_ball.mp (hs hy)).trans hn)
      ((mem_ball.mp (hs (hx n))).trans hn)).trans_eq (add_halves ε))

/-- A winning strategy for the strong Choquet game on a metrizable space
yields a compatible complete metric. -/
theorem completeMetric {Y : Type*} [TopologicalSpace Y] [MetrizableSpace Y]
    [StronglyChoquetSpace Y] : IsCompletelyMetrizableSpace Y := by
  let := metrizableSpaceMetric Y
  rcases isEmpty_or_nonempty Y with he | hne
  · infer_instance
  have : CechCompleteSpace Y := ⟨inferInstance, covers_of_strategy⟩
  have he := UniformSpace.Completion.isDenseEmbedding_coe (α := Y)
  have := (CechCompleteSpace.isGδ_range he).isCompletelyMetrizableSpace
  exact (Homeomorph.isCompletelyMetrizableSpace_iff he.isEmbedding.toHomeomorph).mpr this

end TopologyByExample.StronglyChoquetSpace

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.PiClopens
section _Consolidated_003

/-!
# Separating fibres by clopen sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem split_fibres [StronglyZeroDimensionalSpace X] (f : C(X, ℝ)) {x y : X}
    (h : f x ≠ f y) : ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ y ∈ Uᶜ := by
  have hz (a : X) : ZeroSets.IsZeroSet {z | f z = f a} :=
    ⟨fun z ↦ f z - f a, f.continuous.sub continuous_const, by ext; simp [sub_eq_zero]⟩
  obtain ⟨U, hu, hx, hy⟩ := StronglyZeroDimensionalSpace.out _ _ (hz x) (hz y)
    (disjoint_left.mpr fun _ ha hb ↦ h (Eq.trans (Eq.symm ha) hb))
  exact ⟨U, hu, hx rfl, hy rfl⟩

/-- Clopen separation of fibres gives total separation. -/
theorem totallySeparated_of_functional_strong [FunctionallyHausdorffSpace X]
    [StronglyZeroDimensionalSpace X] : TotallySeparatedSpace X := by
  apply totallySeparatedSpace_iff_exists_isClopen.mpr
  intro x y h
  obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp inferInstance x y h
  exact split_fibres f hf

/-- All real functions are constant if clopens are trivial and separate disjoint zero sets. -/
theorem stronglyConnected_of_strong_zero [PreconnectedSpace X]
    [StronglyZeroDimensionalSpace X] : StronglyConnectedSpace X := by
  refine ⟨fun f x y ↦ ?_⟩
  by_contra h
  obtain ⟨U, hu, hx, hy⟩ := split_fibres f h
  exact hy ((hu.eq_univ ⟨x, hx⟩).symm ▸ mem_univ y)

/-- Disjoint point closures in an ultranormal space give a nontrivial clopen. -/
theorem ultraconnected_of_ultranormal [PreconnectedSpace X] [UltranormalSpace X] :
    UltraconnectedSpace X := by
  refine ⟨fun x y ↦ ?_⟩
  by_contra h
  obtain ⟨U, hu, hx, hy⟩ := UltranormalSpace.out _ _ isClosed_closure isClosed_closure
    (Set.disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp h))
  have he := hu.eq_univ ⟨x, hx (subset_closure rfl)⟩
  exact hy (subset_closure (mem_singleton y)) (he.symm ▸ mem_univ y)

/-- A missing ratio gives a clopen separator of disjoint zero sets. -/
theorem strong_zero_of_small (h : #X < 𝔠) : StronglyZeroDimensionalSpace X := by
  refine ⟨fun A B ⟨f, hf, hA⟩ ⟨g, hg, hB⟩ hd ↦ ?_⟩
  subst A B
  obtain ⟨t, ht, hm⟩ : ∃ t ∈ Ioo (0 : ℝ) 1, t ∉ range (fun x ↦ |f x| / |g x|) := by
    by_contra! hn
    choose u hu using fun t : Ioo (0 : ℝ) 1 ↦ hn t t.property
    have hi : Function.Injective u := fun a b e ↦ Subtype.ext
      ((hu a).symm.trans ((congrArg (fun x ↦ |f x| / |g x|) e).trans (hu b)))
    have hl := lift_mk_le_lift_mk_of_injective hi
    rw [mk_Ioo_real zero_lt_one, lift_continuum, lift_uzero] at hl
    exact h.not_ge hl
  have ne (x : X) : |f x| ≠ t * |g x| := by
    intro he
    by_cases hz : g x = 0
    · exact disjoint_left.mp hd (show x ∈ f ⁻¹' {0} from by simpa [hz] using he) hz
    exact hm ⟨x, (div_eq_iff (abs_ne_zero.mpr hz)).mpr he⟩
  refine ⟨{x | |f x| < t * |g x|}, ⟨?_, isOpen_lt hf.abs (continuous_const.mul hg.abs)⟩, ?_, ?_⟩
  · have he : {x | |f x| < t * |g x|} = {x | |f x| ≤ t * |g x|} := by
      ext x
      simp only [mem_ofPred_eq]
      exact ⟨le_of_lt, fun hle ↦ lt_of_le_of_ne hle (ne x)⟩
    rw [he]
    exact isClosed_le hf.abs (continuous_const.mul hg.abs)
  · intro x hx
    exact lt_of_le_of_ne (by rw [show f x = 0 from hx, abs_zero]
                             exact mul_nonneg ht.1.le (abs_nonneg _)) (ne x)
  · intro x hx
    change ¬ |f x| < t * |g x|
    rw [show g x = 0 from hx, abs_zero, mul_zero]
    exact not_lt.mpr (abs_nonneg _)

end TopologyByExample

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.PiDiagonal
section _Consolidated_004

/-!
# Submetrization from diagonal neighbourhoods

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.DiagonalMetric

variable {X : Type*} [τ : TopologicalSpace X]

omit τ in
private theorem metric (u : UniformSpace X) (hc : (uniformity X).IsCountablyGenerated)
    (ht : ∀ x y : X, (∀ r ∈ uniformity X, (x, y) ∈ r) → x = y) :
    @MetrizableSpace X u.toTopologicalSpace := by
  have : @T0Space X u.toTopologicalSpace := t0Space_iff_uniformity.mpr ht
  exact UniformSpace.metrizableSpace

/-- Square roots of diagonal neighbourhoods produce a countably based separating uniformity. -/
theorem submetrizable [StronglyCollectionwiseNormalSpace X] (hg : IsGδ (diagonal X)) :
    SubmetrizableSpace X := by
  classical
  obtain ⟨G, ho, he⟩ := hg.eq_iInter_nat
  let D := {R : Set (X × X) // DiagonalNeighbourhood fun x y ↦ (x, y) ∈ R}
  have step (n : ℕ) (R : D) : ∃ S : D, S.val ⊆ R.val ∧ S.val ⊆ G n ∧
      (∀ x y, (x, y) ∈ S.val → (y, x) ∈ S.val) ∧
      ∀ x y z, (x, y) ∈ S.val → (y, z) ∈ S.val → (x, z) ∈ R.val := by
    obtain ⟨T, ht, hs⟩ := StronglyCollectionwiseNormalSpace.root _ R.property
    let P (x y : X) := (x, y) ∈ R.val ∧ (x, y) ∈ G n ∧ T x y
    refine ⟨⟨{p | P p.1 p.2 ∧ P p.2 p.1}, ?_⟩, fun _ h ↦ h.1.1, fun _ h ↦ h.1.2.1,
      fun _ _ h ↦ ⟨h.2, h.1⟩, fun x y z h k ↦ hs x y z h.1.2.2 k.1.2.2⟩
    intro x
    obtain ⟨U, hu, hx, hr⟩ := R.property x
    obtain ⟨V, hv, hV, hT⟩ := ht x
    have hxg : (x, x) ∈ G n := mem_iInter.mp (he ▸ (show (x, x) ∈ diagonal X from rfl)) n
    obtain ⟨a, ha, b, hb, hab⟩ := mem_nhds_prod_iff.mp ((ho n).mem_nhds hxg)
    obtain ⟨W, hw, hwo, hxw⟩ := mem_nhds_iff.mp (inter_mem ha hb)
    refine ⟨U ∩ V ∩ W, (hu.inter hv).inter hwo, ⟨⟨hx, hV⟩, hxw⟩, ?_⟩
    have hp : ∀ y ∈ U ∩ V ∩ W, ∀ z ∈ U ∩ V ∩ W, P y z :=
      fun y hy z hz ↦ ⟨hr y hy.1.1 z hz.1.1, hab ⟨(hw hy.2).1, (hw hz.2).2⟩,
        hT y hy.1.2 z hz.1.2⟩
    exact fun y hy z hz ↦ ⟨hp y hy z hz, hp z hz y hy⟩
  choose f hf hG hsym hcomp using step
  let R : ℕ → D := Nat.rec ⟨univ, fun _ ↦
    ⟨univ, isOpen_univ, trivial, fun _ _ _ _ ↦ trivial⟩⟩ f
  let B (n : ℕ) := (R n).val
  have hm : Antitone B := antitone_nat_of_succ_le fun n ↦ hf n (R n)
  let L := ⨅ n, 𝓟 (B n)
  have hb : L.HasBasis (fun _ ↦ True) B := hasBasis_iInf_principal hm.directed_ge
  let u : UniformSpace X := UniformSpace.ofCore
    { uniformity := L
      refl := by
        refine principal_le_iff.mpr fun s h ↦ ?_
        obtain ⟨n, _, hn⟩ := hb.mem_iff.mp h
        rintro ⟨x, y⟩ (rfl : x = y)
        obtain ⟨_, _, hx, hr⟩ := (R n).property x
        exact hn (hr x hx x hx)
      symm := by
        intro s h
        obtain ⟨n, _, hn⟩ := hb.mem_iff.mp h
        exact hb.mem_iff.mpr ⟨n + 1, trivial, fun p hp ↦
          hn (hf n (R n) (hsym n (R n) p.1 p.2 hp))⟩
      comp := by
        intro s h
        obtain ⟨n, _, hn⟩ := hb.mem_iff.mp h
        rw [mem_lift'_sets (fun _ _ h ↦ SetRel.comp_subset_comp h h)]
        refine ⟨B (n + 1), hb.mem_iff.mpr ⟨n + 1, trivial, subset_rfl⟩, ?_⟩
        rintro ⟨x, z⟩ ⟨y, hxy, hyz⟩
        exact hn (hcomp n (R n) x y z hxy hyz) }
  refine ⟨u.toTopologicalSpace, (le_iff_nhds _ _).mpr ?_, metric u hb.isCountablyGenerated ?_⟩
  · intro x
    have hn : @nhds X u.toTopologicalSpace x = comap (Prod.mk x) L := by
      let := u
      rw [nhds_eq_comap_uniformity]
      rfl
    rw [hn]
    intro s hs
    obtain ⟨t, ht, hts⟩ := mem_comap.mp hs
    obtain ⟨n, _, hnt⟩ := hb.mem_iff.mp ht
    obtain ⟨V, hv, hx, hV⟩ := (R n).property x
    exact mem_of_superset (hv.mem_nhds hx) fun y hy ↦ hts (hnt (hV x hx y hy))
  · intro x y h
    change (x, y) ∈ diagonal X
    rw [he]
    exact mem_iInter.mpr fun n ↦ hG n (R n)
      (h (B (n + 1)) (hb.mem_iff.mpr ⟨n + 1, trivial, subset_rfl⟩))

end TopologyByExample.DiagonalMetric

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.PiMonotone
section _Consolidated_005

/-!
# Countable paracompactness from monotone normality

The argument uses the well-ordering idea in David Gao's answer to
https://math.stackexchange.com/questions/5012078. Here we index sequences by
lower bounds for the ranks, so that no subsequence extraction is necessary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.MonotoneCover

variable {X : Type*} [TopologicalSpace X]

private theorem selector (r : X → ℕ) (V : X → ℕ → Set X)
    (hm : ∀ x, Antitone (V x))
    (hc : ∀ x y, y ∈ closure (V x 0) → r y ≤ r x) :
    ∃ W : X → Set X, (∀ y, IsOpen (W y) ∧ y ∈ W y) ∧
      ∀ (a : ℕ → X), (∀ n, n ≤ r (a n)) →
        (∀ i j, r (a i) < r (a j) → a i ∈ W (a j)) →
        (∀ i j, r (a i) < r (a j) → a i ∈ V (a j) (r (a j))) →
        (∀ x y z n, r x < r y → r y < n → n ≤ r z →
          x ∈ V y (r y) → x ∈ V z (n - r x) → y ∈ V z (n - r y)) → False := by
  classical
  let A := {a : ℕ → X // ∀ n, n ≤ r (a n)}
  let R (x : X) : Set A := {b | ∀ n, r x < n → x ∈ V (b.val n) (n - r x)}
  have wf : WellFounded (WellOrderingRel : A → A → Prop) := WellOrderingRel.isWellOrder.wf
  have pick (x : X) : ∃ W : Set X, (IsOpen W ∧ x ∈ W) ∧
      ∀ b ∈ R x, (∀ c ∈ R x, ¬WellOrderingRel c b) →
        ∀ m, m < r x → r (b.val m) < r x → Disjoint W (closure (V (b.val m) 0)) := by
    by_cases h : (R x).Nonempty
    · let b := wf.min (R x) h
      let I := {m | m < r x ∧ r (b.val m) < r x}
      have hi : I.Finite := (finite_Iio (r x)).subset fun _ hm ↦ hm.1
      refine ⟨⋂ m ∈ I, (closure (V (b.val m) 0))ᶜ,
        ⟨hi.isOpen_biInter fun _ _ ↦ isClosed_closure.isOpen_compl,
        mem_iInter₂.mpr fun m hm hx ↦ hm.2.not_ge (hc _ _ hx)⟩, ?_⟩
      intro c hcr hl m hm hr
      have he : c = b := Std.Trichotomous.trichotomous (r := WellOrderingRel) c b
        (wf.not_lt_min _ hcr) (hl b (wf.min_mem _ h))
      subst c
      exact disjoint_left.mpr fun y hy hz ↦ mem_iInter₂.mp hy m ⟨hm, hr⟩ hz
    exact ⟨univ, ⟨isOpen_univ, trivial⟩, fun b hb ↦ (h ⟨b, hb⟩).elim⟩
  choose W hw hex using pick
  refine ⟨W, hw, ?_⟩
  intro a ha hw' hv hs
  let T := ⋃ i, R (a i)
  have ht : T.Nonempty := ⟨⟨a, ha⟩, mem_iUnion.mpr ⟨0, fun n hn ↦
    hm (a n) ((Nat.sub_le _ _).trans (ha n)) (hv 0 n (hn.trans_le (ha n)))⟩⟩
  let b := wf.min T ht
  obtain ⟨i, hi⟩ := mem_iUnion.mp (show b ∈ T from wf.min_mem T ht)
  let m := r (a i) + 1
  let j := r (b.val m) + 1
  have hmi : r (a i) < m := Nat.lt_succ_self _
  have hmj : r (b.val m) < r (a j) := (Nat.lt_succ_self _).trans_le (ha j)
  have hij := hmi.trans_le ((b.property m).trans hmj.le)
  have hj : b ∈ R (a j) := fun n hn ↦
    hs _ _ _ n hij hn (b.property n) (hv i j hij) (hi n (hij.trans hn))
  exact disjoint_left.mp (hex _ b hj (fun c h ↦ wf.not_lt_min T (mem_iUnion.mpr ⟨j, h⟩))
    m ((b.property m).trans_lt hmj) hmj) (hw' i j hij)
    (subset_closure (hm _ (Nat.zero_le _) (hi m hmi)))

/-- A monotonically normal space is countably paracompact. -/
theorem countablyParacompact [MonotonicallyNormalSpace X] : CountablyParacompactSpace X := by
  classical
  have : CollectionwiseNormalSpace X := collectionwise_of_monotoneNormal
  refine countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty fun F hf hm he ↦ ?_
  have out (x : X) : ∃ n, x ∉ F n := by
    by_contra! h
    exact (show x ∉ ⋂ n, F n by rw [he]; simp) (mem_iInter.mpr h)
  let r (x : X) := Nat.find (out x)
  have init (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ closure U ⊆ (F (r x))ᶜ := by
    obtain ⟨U, hu, hx, h⟩ := normal_exists_closure_subset isClosed_singleton
      (hf (r x)).isOpen_compl (singleton_subset_iff.mpr (Nat.find_spec (out x)))
    exact ⟨U, hu, hx (mem_singleton _), h⟩
  choose U hu hxu hcu using init
  obtain ⟨m, ho, hcross⟩ := MonotonicallyNormalSpace.operator (X := X)
  let V (x : X) : ℕ → Set X := Nat.rec (U x) fun _ s ↦ m x s ∩ s
  have hv (x : X) (n : ℕ) : IsOpen (V x n) ∧ x ∈ V x n := by
    induction n with
    | zero => exact ⟨hu x, hxu x⟩
    | succ n ih =>
      obtain ⟨ha, hb⟩ := ho x _ ih.1 ih.2
      exact ⟨ha.inter ih.1, hb, ih.2⟩
  have hd (x : X) : Antitone (V x) :=
    antitone_nat_of_succ_le fun n ↦ inter_subset_right
  have hr (x y : X) (h : y ∈ closure (V x 0)) : r y ≤ r x :=
    Nat.find_min' (out y) (hcu x h)
  have bound {x y : X} {n : ℕ} (h : y ∈ V x n) : r y ≤ r x :=
    hr x y (subset_closure (hd x (Nat.zero_le _) h))
  obtain ⟨W, hw, hbad⟩ := selector r V hd hr
  let P (x : X) := W x ∩ V x (r x)
  have hp (x : X) : IsOpen (P x) ∧ x ∈ P x :=
    ⟨(hw x).1.inter (hv x _).1, (hw x).2, (hv x _).2⟩
  let G (n : ℕ) := ⋃ x ∈ F n, m x (P x)
  have hg (n : ℕ) : IsOpen (G n) :=
    isOpen_biUnion fun x _ ↦ (ho x _ (hp x).1 (hp x).2).1
  have hfg (n : ℕ) : F n ⊆ G n := fun x hx ↦
    mem_iUnion₂.mpr ⟨x, hx, (ho x _ (hp x).1 (hp x).2).2⟩
  choose H hH hFH hHG using fun n ↦ normal_exists_closure_subset (hf n) (hg n) (hfg n)
  refine ⟨H, hH, hFH, eq_empty_of_forall_notMem fun p h ↦ ?_⟩
  choose a ha hap using fun n ↦ mem_iUnion₂.mp (hHG n (mem_iInter.mp h n))
  have hle (n : ℕ) : n ≤ r (a n) := le_of_not_gt fun hl ↦
    Nat.find_spec (out (a n)) (hm hl.le (ha n))
  have ha' (i j : ℕ) (hij : r (a i) < r (a j)) : a i ∈ P (a j) :=
    (hcross _ _ (hp _).1 (hp _).2 _ _ (hp _).1 (hp _).2
      ⟨p, hap i, hap j⟩).resolve_right fun h ↦ hij.not_ge (bound h.2)
  refine hbad a hle (fun i j h ↦ (ha' i j h).1) (fun i j h ↦ (ha' i j h).2) ?_
  intro x y z n hxy hyn hn hxy' hxz
  have h1 : x ∈ V y (0 + 1) := hd y (show 0 + 1 ≤ r y by omega) hxy'
  have h2 : x ∈ V z (n - r y + 1) := hd z (show n - r y + 1 ≤ n - r x by omega) hxz
  exact (hcross y _ (hv y 0).1 (hv y 0).2 z _ (hv z (n - r y)).1 (hv z _).2
    ⟨x, h1.1, h2.1⟩).resolve_right fun h ↦ (hyn.trans_le hn).not_ge (bound (n := 0) h)

end TopologyByExample.MonotoneCover

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.PiInterleaving
section _Consolidated_006

/-!
# Interleaving ranks of inverse stars

Repeated inverse stars assign increasing initial segments of a well-order to
each point. Under a crossing condition the unions agree at nearby points
when the first segment of inverse stars has no greatest member.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.MonotoneCover

variable {X ι : Type*} [LinearOrder ι]

/-- Rank cuts obtained by iterating shrinking inverse stars. -/
def D (r : X → ι) (W : X → ℕ → Set X) : ℕ → X → Set ι
  | 0, x => Iic (r x)
  | j + 1, x => ⋂ n, ⋃ y, ⋃ (_ : x ∈ W y n), D r W j y

variable {r : X → ι} {W : X → ℕ → Set X} {x y : X} {i : ι} {j : ℕ}

/-- Membership in the next rank cut can be witnessed at each depth. -/
theorem D_succ_iff : i ∈ D r W (j + 1) x ↔ ∀ n, ∃ z, x ∈ W z n ∧ i ∈ D r W j z := by
  simp only [D, mem_iInter, mem_iUnion, exists_prop]

/-- The successive cuts increase if each neighbourhood contains its centre. -/
theorem D_mono (hc : ∀ x n, x ∈ W x n) (r : X → ι) (x : X) :
    Monotone (fun j ↦ D r W j x) :=
  monotone_nat_of_le_succ fun _ _ hi ↦ D_succ_iff.mpr fun n ↦ ⟨x, hc x n, hi⟩

/-- Each rank cut is downward closed. -/
theorem D_lower (r : X → ι) (W : X → ℕ → Set X) (j : ℕ) (x : X) :
    IsLowerSet (D r W j x) := by
  induction j generalizing x with
  | zero => exact IsLowerSet.Iic _
  | succ j ih =>
    intro a b hab ha
    refine D_succ_iff.mpr fun n ↦ ?_
    obtain ⟨z, hz, ha'⟩ := D_succ_iff.mp ha n
    exact ⟨z, hz, ih z hab ha'⟩

/-- A decreasing sequence of initial segments stabilizes. -/
theorem D_stable [WellFoundedLT ι] (ha : ∀ x, Antitone (W x)) (r : X → ι) (j : ℕ) (x : X) :
    ∃ n, ∀ m ≥ n, ∀ y, x ∈ W y m → D r W j y ⊆ D r W (j + 1) x := by
  classical
  rcases (D r W (j + 1) x)ᶜ.eq_empty_or_nonempty with he | hs
  · exact ⟨0, fun _ _ _ _ i _ ↦ by_contra fun h ↦
      (show i ∈ (∅ : Set ι) by exact he ▸ (show i ∈ (D r W (j + 1) x)ᶜ from h)).elim⟩
  have wf : WellFounded ((· < ·) : ι → ι → Prop) := (inferInstance : WellFoundedLT ι)
  let b := wf.min _ hs
  have hb : b ∉ D r W (j + 1) x := wf.min_mem _ hs
  rw [D_succ_iff] at hb
  push Not at hb
  obtain ⟨n, hn⟩ := hb
  exact ⟨n, fun _ hm y hy i hi ↦ by_contra fun h ↦ hn y (ha y hm hy)
    (D_lower r W j y (le_of_not_gt (wf.not_lt_min _ (show i ∈ (D r W (j + 1) x)ᶜ from h))) hi)⟩

variable (hc : ∀ x n, x ∈ W x n)
    (hr : ∀ x y, x ∈ W y 0 → r x ≤ r y)
    (hcross : ∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n)

include hc hr hcross in
/-- A neighbourhood of depth j suffices to bound the j-th cut of its points. -/
theorem D_subset (j : ℕ) {x y : X} (h : x ∈ W y j) : D r W j x ⊆ D r W j y := by
  induction j generalizing x y with
  | zero => exact Iic_subset_Iic.mpr (hr _ _ h)
  | succ j ih =>
    intro i hi
    refine D_succ_iff.mpr fun n ↦ ?_
    obtain ⟨z, hz, hi'⟩ := D_succ_iff.mp hi (n + 1)
    rcases hcross _ _ _ _ _ h hz with he | he
    · exact ⟨z, he, hi'⟩
    · exact ⟨y, hc _ _, ih he hi'⟩

/-- The initial cut consists of ranks at most the rank of the point. -/
theorem D_zero (r : X → ι) (W : X → ℕ → Set X) (x : X) : D r W 0 x = Iic (r x) :=
  by rw [D]

variable (ha : ∀ x, Antitone (W x))

include hr hcross in
private theorem advance (h : x ∈ W y 1) {z : X} (hz : x ∈ W z 1)
    (hy : r y ∈ D r W 1 x) (hz' : r z ∈ D r W 1 x)
    (hl : ∀ i ∈ D r W 1 x, ∃ k ∈ D r W 1 x, i < k) (n : ℕ) :
    ∃ w, x ∈ W w (n + 1) ∧ y ∈ W w n ∧ z ∈ W w n := by
  have hm : max (r y) (r z) ∈ D r W 1 x := by
    rcases le_total (r y) (r z) with e | e
    · rwa [max_eq_right e]
    · rwa [max_eq_left e]
  obtain ⟨i, hi, hlt⟩ := hl _ hm
  obtain ⟨w, hw, hiw⟩ := D_succ_iff.mp hi (n + 1)
  have hg : max (r y) (r z) < r w := hlt.trans_le (show i ≤ r w from hiw)
  exact ⟨w, hw, (hcross x y w 0 n h hw).resolve_right (fun e ↦
    (max_lt_iff.mp hg).1.not_ge (hr _ _ e)),
    (hcross x z w 0 n hz hw).resolve_right (fun e ↦
    (max_lt_iff.mp hg).2.not_ge (hr _ _ e))⟩

include hc hr hcross ha in
/-- An inverse-star cut with no last rank gives interleaving of all subsequent cuts. -/
theorem D_interleave [WellFoundedLT ι] (h : x ∈ W y 1) (hy : r y ∈ D r W 1 x)
    (hl : ∀ i ∈ D r W 1 x, ∃ k ∈ D r W 1 x, i < k) (j : ℕ) :
    D r W (j + 1) x ⊆ D r W (j + 1) y ∧ D r W j y ⊆ D r W (j + 1) x := by
  constructor
  · intro i hi
    apply D_succ_iff.mpr
    intro n
    obtain ⟨m, hm⟩ := D_stable ha r 0 x
    obtain ⟨z, hz, hiz⟩ := D_succ_iff.mp hi (m + 1)
    have hzr : r z ∈ D r W 1 x := hm (m + 1) (by omega) z hz (show r z ≤ r z from le_rfl)
    obtain ⟨w, -, hw, hw'⟩ := advance hr hcross h
      (ha z (by omega : 1 ≤ m + 1) hz) hy hzr hl (max n j)
    exact ⟨w, ha w (le_max_left _ _) hw,
      D_subset hc hr hcross j (ha w (le_max_right _ _) hw') hiz⟩
  · intro i hi
    apply D_succ_iff.mpr
    intro n
    obtain ⟨w, hw, hw', -⟩ := advance hr hcross h h hy hy hl (max n j)
    exact ⟨w, ha w (by omega : n ≤ max n j + 1) hw,
      D_subset hc hr hcross j (ha w (le_max_right _ _) hw') hi⟩

include hc hr hcross ha in
/-- The union of the iterated cuts is locally constant on each stabilized limit stratum. -/
theorem interleave [WellFoundedLT ι] (h : x ∈ W y 2) (hy : r y ∈ D r W 1 x)
    (hl : ∀ i ∈ D r W 1 x, ∃ k ∈ D r W 1 x, i < k) :
    (⋃ j, D r W j x) = ⋃ j, D r W j y := by
  have hi := D_interleave hc hr hcross ha (ha y (by decide : 1 ≤ 2) h) hy hl
  exact Subset.antisymm
    (iUnion_subset fun j ↦ ((D_mono hc r x (Nat.le_succ j)).trans (hi j).1).trans
      (subset_iUnion (fun n ↦ D r W n y) (j + 1)))
    (iUnion_subset fun j ↦ (hi j).2.trans (subset_iUnion (fun n ↦ D r W n x) (j + 1)))

end TopologyByExample.MonotoneCover

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.PiSupports
section _Consolidated_007

/-!
# Supports of unbounded inverse stars

A set of centers supports a point when neighborhoods reaching it have
arbitrarily large ranks at every depth. Selecting the first support
available at some nearby center splits the supported locus into
relatively clopen pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.MonotoneCover

variable {X ι : Type*} [TopologicalSpace X] [LinearOrder ι]

/-- Points reached at every depth by centers in the given set of arbitrarily high rank. -/
def Support (W : X → ℕ → Set X) (f : X → ι) (S : Set X) : Set X :=
  {x | ∀ n i, ∃ y ∈ S, i < f y ∧ x ∈ W y n}

variable (W : X → ℕ → Set X) (f : X → ι)
    (ho : ∀ x n, IsOpen (W x n) ∧ x ∈ W x n)
    (ha : ∀ x, Antitone (W x))
    (hr : ∀ x y, y ∈ W x 0 → f y ≤ f x)
    (hcross : ∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n)

omit [TopologicalSpace X] in
include hr hcross in
private theorem support_up {S : Set X} {x y : X} (hx : x ∈ Support W f S)
    (hy : x ∈ W y 1) : y ∈ Support W f S := by
  intro n i
  obtain ⟨z, hz, he, hz'⟩ := hx (n + 1) (max i (f y))
  exact ⟨z, hz, (max_lt_iff.mp he).1,
    (hcross _ _ _ 0 n hy hz').resolve_right fun h ↦ (max_lt_iff.mp he).2.not_ge (hr _ _ h)⟩

include ho hr hcross in
/-- The support of any family of centers is closed. -/
theorem isClosed_support (S : Set X) : IsClosed (Support W f S) := by
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hx _ (ho x 1).1 (ho x 1).2
  exact support_up W f hr hcross hy' hy

omit [TopologicalSpace X] in
include ha hr hcross in
private theorem move_witness {S : Set X} {x y z : X} (hx : x ∈ Support W f univ)
    (hy : x ∈ W y 1) (hz : y ∈ W z 1) (hs : z ∈ Support W f S) :
    ∃ t ∈ Support W f S, x ∈ W t 1 := by
  obtain ⟨t, -, he, ht⟩ := hx 3 (max (f y) (f z))
  have hyt := (hcross _ _ _ 0 2 hy ht).resolve_right fun h ↦
    (max_lt_iff.mp he).1.not_ge (hr _ _ h)
  have hzt := (hcross _ _ _ 0 1 hz hyt).resolve_right fun h ↦
    (max_lt_iff.mp he).2.not_ge (hr _ _ h)
  exact ⟨t, support_up W f hr hcross hs hzt, ha t (by decide : 1 ≤ 3) ht⟩

/-- Combine closed shrinkings of individual supports so that after their
removal the remaining centers have bounded rank at some depth at every point. -/
theorem close_supports (U : ι → Set X)
    (ho : ∀ x n, IsOpen (W x n) ∧ x ∈ W x n)
    (ha : ∀ x, Antitone (W x))
    (hr : ∀ x y, y ∈ W x 0 → f y ≤ f x)
    (hcross : ∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n)
    (hs : ∀ x ∈ Support W f univ, ∃ S, x ∈ Support W f S ∧ ∃ F : ι → Set X,
      (∀ i, IsClosed (F i) ∧ F i ⊆ U i) ∧ ∀ z ∈ Support W f S, ∃ i, z ∈ F i) :
    ∃ F : ι → Set X, (∀ i, IsClosed (F i) ∧ F i ⊆ U i) ∧
      ∀ x, ∃ n i, ∀ y, (∀ k, y ∉ F k) → x ∈ W y n → f y ≤ i := by
  classical
  let A := Support W f univ
  choose S hS F hF hcov using fun a : A ↦ hs a a.property
  let B (a : A) := Support W f (S a)
  let O (a : A) := ⋃ z ∈ B a, W z 1
  have hop (a : A) : IsOpen (O a) :=
    isOpen_iUnion fun z ↦ isOpen_iUnion fun _ ↦ (ho z 1).1
  have hbo (a : A) : B a ⊆ O a := fun z hz ↦ mem_iUnion₂.mpr ⟨z, hz, (ho z 1).2⟩
  have wf : WellFounded (WellOrderingRel : A → A → Prop) := WellOrderingRel.isWellOrder.wf
  let L (x : X) := {a : A | x ∈ O a}
  let G (i : ι) := {x | ∃ a : A, x ∈ B a ∧ x ∈ F a i ∧ ∀ b ∈ L x, ¬ WellOrderingRel b a}
  refine ⟨G, fun i ↦ ⟨?_, ?_⟩, ?_⟩
  · refine isClosed_of_closure_subset fun x hx ↦ ?_
    obtain ⟨y, hy, a, hya, -, -⟩ := mem_closure_iff.mp hx _ (ho x 1).1 (ho x 1).2
    have hl : (L x).Nonempty := ⟨a, hbo a (support_up W f hr hcross hya hy)⟩
    let b := wf.min _ hl
    have hb : x ∈ O b := wf.min_mem _ hl
    have hm : ∀ c ∈ L x, ¬ WellOrderingRel c b := fun c hc ↦ wf.not_lt_min _ hc
    have he : x ∈ B b ∩ F b i := by
      apply ((isClosed_support W f ho hr hcross (S b)).inter (hF b i).1).closure_subset
      refine mem_closure_iff.mpr fun V hv hxv ↦ ?_
      obtain ⟨w, ⟨⟨hwv, hwo⟩, hww⟩, c, hwc, hwf, hmin⟩ := mem_closure_iff.mp hx _
        ((hv.inter (hop b)).inter (ho x 1).1) ⟨⟨hxv, hb⟩, (ho x 1).2⟩
      have hxc := hbo c (support_up W f hr hcross hwc hww)
      have eq : c = b := by
        rcases trichotomous_of WellOrderingRel c b with h|h|h
        · exact (hm c hxc h).elim
        · exact h
        · exact (hmin b hwo h).elim
      subst c
      exact ⟨w, hwv, hwc, hwf⟩
    exact ⟨b, he.1, he.2, hm⟩
  · rintro x ⟨a, -, hx, -⟩
    exact (hF a i).2 hx
  · intro x
    by_cases hx : x ∈ A
    · have hl : (L x).Nonempty := ⟨⟨x, hx⟩, hbo _ (hS ⟨x, hx⟩)⟩
      let a := wf.min _ hl
      obtain ⟨z, hz, hzx⟩ := mem_iUnion₂.mp (show x ∈ O a from wf.min_mem _ hl)
      refine ⟨2, f z, fun y hy hxy ↦ le_of_not_gt fun h ↦ ?_⟩
      have hzy := (hcross _ _ _ 0 1 hzx hxy).resolve_right fun he ↦ h.not_ge (hr _ _ he)
      have hya := support_up W f hr hcross hz hzy
      obtain ⟨i, hi⟩ := hcov a y hya
      refine hy i ⟨a, hya, hi, fun b hb ↦ wf.not_lt_min _ ?_⟩
      obtain ⟨t, ht, ht'⟩ := mem_iUnion₂.mp (show y ∈ O b from hb)
      obtain ⟨s, hsb, hsx⟩ := move_witness W f ha hr hcross hx (ha y (by decide : 1 ≤ 2) hxy)
        ht' ht
      exact mem_iUnion₂.mpr ⟨s, hsb, hsx⟩
    · unfold A Support at hx
      simp only [mem_ofPred_eq, mem_univ, true_and] at hx
      push Not at hx
      obtain ⟨n, i, hi⟩ := hx
      exact ⟨n, i, fun y _ hy ↦ le_of_not_gt fun h ↦ hi y h hy⟩

end TopologyByExample.MonotoneCover

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.PiPartialShrink
section _Consolidated_008

/-!
# Combining partial closed shrinkings

Expand each closed piece within its cover member, and discard from every
later layer the open sets already used. Near each point only finitely many
layers can contribute to the closed shrinking.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.MonotoneCover

variable {X ι : Type*} [TopologicalSpace X]

/-- Countably many partial closed shrinkings covering a normal space
give one open shrinking of the original indexed cover. -/
theorem shrink_countable [NormalSpace X] (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (F : ℕ → ι → Set X) (hf : ∀ n i, IsClosed (F n i)) (hs : ∀ n i, F n i ⊆ U i)
    (hc : ∀ x, ∃ n i, x ∈ F n i) :
    ∃ W : ι → Set X, (∀ i, IsOpen (W i) ∧ closure (W i) ⊆ U i) ∧
      ∀ x, ∃ i, x ∈ W i := by
  classical
  choose V hv hvf hvu using fun n i ↦ normal_exists_closure_subset (hf n i) (ho i) (hs n i)
  let O (n : ℕ) := ⋃ i, V n i
  have ho' (n) : IsOpen (O n) := isOpen_iUnion (hv n)
  have hc' (x : X) : ∃ n, x ∈ O n := by
    obtain ⟨n, i, hx⟩ := hc x
    exact ⟨n, mem_iUnion.mpr ⟨i, hvf n i hx⟩⟩
  let G (i : ι) (n : ℕ) := closure (V n i) \ ⋃ k < n, O k
  have hg (i : ι) : IsClosed (⋃ n, G i n) := by
    have hlf : LocallyFinite (G i) := by
      intro x
      obtain ⟨n, hx⟩ := hc' x
      refine ⟨O n, (ho' n).mem_nhds hx, (finite_Iic n).subset ?_⟩
      rintro k ⟨y, hy, hy'⟩
      exact le_of_not_gt fun h ↦ hy.2 (mem_iUnion₂.mpr ⟨n, h, hy'⟩)
    exact hlf.isClosed_iUnion fun n ↦ isClosed_closure.sdiff
      (isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ ho' k)
  choose W hw hgw hwu using fun i ↦ normal_exists_closure_subset (hg i) (ho i)
    (iUnion_subset fun n ↦ sdiff_subset.trans (hvu n i))
  refine ⟨W, fun i ↦ ⟨hw i, hwu i⟩, fun x ↦ ?_⟩
  let n := Nat.find (hc' x)
  obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ O n from Nat.find_spec (hc' x))
  refine ⟨i, hgw i (mem_iUnion.mpr ⟨n, subset_closure hi, ?_⟩)⟩
  intro he
  obtain ⟨k, hk, hx⟩ := mem_iUnion₂.mp he
  exact Nat.find_min (hc' x) hk hx

end TopologyByExample.MonotoneCover

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.PiMonotoneStars
section _Consolidated_009

/-!
# Inverse stars in complete monotonically normal spaces

The centers of the neighborhoods containing a given point can be covered by
finitely many members of a prescribed cover. We well-order the filters that
escape the cover and use their failure to be Cauchy to choose neighborhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter Uniformity

namespace TopologyByExample.MonotoneCover

variable {X ι : Type*}

private def Small (U : ι → Set X) (S : Set X) : Prop :=
  ∃ s : Set ι, s.Finite ∧ ∀ y ∈ S, ∃ i ∈ s, y ∈ U i

private def Escaping (U : ι → Set X) :=
  {p : Filter X // p.NeBot ∧ ∀ i, (U i)ᶜ ∈ p}

private theorem escape {U : ι → Set X} (S : ℕ → Set X) (hs : Antitone S)
    (hb : ∀ n, ¬Small U (S n)) : ∃ p : Escaping U, ∀ n, S n ∈ p.val := by
  let p : Filter X := {
    sets := {T | ∃ n, ∃ s : Set ι, s.Finite ∧ ∀ y ∈ S n, (∀ i ∈ s, y ∉ U i) → y ∈ T}
    univ_sets := ⟨0, ∅, finite_empty, fun _ _ _ ↦ trivial⟩
    sets_of_superset := by
      rintro a b ⟨n,s,hf,h⟩ hab
      exact ⟨n,s,hf, fun y hy ht ↦ hab (h y hy ht)⟩
    inter_sets := by
      rintro a b ⟨n,s,hf,h⟩ ⟨m,t,hg,g⟩
      exact ⟨max n m, s ∪ t, hf.union hg, fun y hy ht ↦
        ⟨h y (hs (le_max_left _ _) hy) (fun i hi ↦ ht i (.inl hi)),
          g y (hs (le_max_right _ _) hy) (fun i hi ↦ ht i (.inr hi))⟩⟩ }
  have hp : p.NeBot := by
    apply neBot_iff.mpr
    intro heq
    have : ∅ ∈ p := heq.symm ▸ (show (∅ : Set X) ∈ (⊥ : Filter X) from trivial)
    revert this
    rintro ⟨n,s,hf,h⟩
    refine hb n ⟨s,hf, fun y hy ↦ ?_⟩
    by_contra! he
    exact h y hy he
  exact ⟨⟨p, hp, fun i ↦ ⟨0,{i},finite_singleton _, fun _ _ h ↦ h i rfl⟩⟩,
    fun n ↦ ⟨n,∅,finite_empty, fun _ h _ ↦ h⟩⟩

private theorem separate [UniformSpace X] [CompleteSpace X]
    {U : ι → Set X} (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i)
    (p : Escaping U) : ∃ E : X → Set X, (∀ x, IsOpen (E x) ∧ x ∈ E x) ∧
      ∀ T ∈ p.val, ∃ a ∈ T, ∃ b ∈ T, ∀ z, a ∈ E z → b ∉ E z := by
  have hp := p.property.1
  have h : ¬Cauchy p.val := by
    intro h
    obtain ⟨x, hx⟩ := cauchy_iff_exists_le_nhds.mp h
    obtain ⟨i, hi⟩ := hc x
    obtain ⟨y, hy, hny⟩ := Filter.nonempty_of_mem (inter_mem (hx ((ho i).mem_nhds hi))
      (p.property.2 i))
    exact hny hy
  rw [cauchy_iff] at h
  obtain ⟨s, hs, ht⟩ := not_forall.mp (show ¬∀ s ∈ 𝓤 X, ∃ t ∈ p.val, t ×ˢ t ⊆ s from
    fun h' ↦ h ⟨hp, h'⟩) |>.imp fun _ h' ↦ not_imp.mp h'
  obtain ⟨w, hw, hsym, hsub⟩ := comp_symm_mem_uniformity_sets hs
  refine ⟨fun z ↦ interior (SetRel.ball w z), fun z ↦
    ⟨isOpen_interior, mem_interior_iff_mem_nhds.mpr (SetRel.ball_mem_nhds z hw)⟩, ?_⟩
  intro T hT
  by_contra! h
  refine ht ⟨T, hT, ?_⟩
  rintro ⟨a,b⟩ ⟨ha,hb⟩
  obtain ⟨z, hz, hz'⟩ := h a ha b hb
  exact hsub (SetRel.prodMk_mem_comp (show a ∈ SetRel.ball w z from interior_subset hz)
    (SetRel.symm w (show b ∈ SetRel.ball w z from interior_subset hz')))

/-- Each point belongs to neighborhoods whose centers can all be covered by
finitely many members of the original open cover. -/
theorem finiteStars [t : TopologicalSpace X] [MonotonicallyNormalSpace X]
    [DieudonneCompleteSpace X] (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ W : X → Set X, (∀ x, IsOpen (W x) ∧ x ∈ W x) ∧
      ∀ x, ∃ s : Set ι, s.Finite ∧ ∀ y, x ∈ W y → ∃ i ∈ s, y ∈ U i := by
  classical
  obtain ⟨u, he, hu⟩ := DieudonneCompleteSpace.out (X := X)
  subst t
  choose i hi using hc
  obtain ⟨m, hm, cross⟩ := MonotonicallyNormalSpace.operator (X := X)
  let V (x : X) : ℕ → Set X := Nat.rec (U (i x)) fun _ s ↦ m x s ∩ s
  have hv (x : X) (n : ℕ) : IsOpen (V x n) ∧ x ∈ V x n := by
    induction n with
    | zero => exact ⟨ho _, hi x⟩
    | succ n ih =>
      obtain ⟨ha, hb⟩ := hm x _ ih.1 ih.2
      exact ⟨ha.inter ih.1, hb, ih.2⟩
  have hd (x : X) : Antitone (V x) :=
    antitone_nat_of_succ_le fun n ↦ inter_subset_right
  let S (x : X) (n : ℕ) := {y | x ∈ V y n}
  have hs (x : X) : Antitone (S x) := fun _ _ h y hy ↦ hd y h hy
  let R (x : X) : Set (Escaping U) := {p | ∀ n, S x n ∈ p.val}
  have propagate (x y : X) (h : x ∈ V y 1) (p : Escaping U) (hp : p ∈ R x) : p ∈ R y := by
    intro n
    refine mem_of_superset (inter_mem (hp (n+1)) (p.property.2 (i y))) ?_
    rintro z ⟨hz, hn⟩
    exact (cross y _ (ho _) (hi y) z _ (hv z n).1 (hv z n).2
      ⟨x, h.1, (show x ∈ V z (n+1) from hz).1⟩).resolve_right hn
  have small (y : X) (h : ¬(R y).Nonempty) : ∃ n, Small U (S y n) := by
    by_contra! hf
    exact h (escape _ (hs y) hf)
  let G (n : ℕ) := {x | Small U (S x n)}
  have good (y : X) (h : ¬(R y).Nonempty) : ∃ n, y ∈ interior (G n) := by
    obtain ⟨n, s, hf, hc'⟩ := small y h
    refine ⟨n+1, mem_interior.mpr ⟨V y 1, ?_, (hv y 1).1, (hv y 1).2⟩⟩
    intro x hx
    refine ⟨insert (i y) s, hf.insert _, ?_⟩
    intro z hz
    rcases cross y _ (ho _) (hi y) z _ (hv z n).1 (hv z n).2
      ⟨x, hx.1, (show x ∈ V z (n+1) from hz).1⟩ with h'|h'
    · obtain ⟨j, hj, hz'⟩ := hc' z h'
      exact ⟨j, .inr hj, hz'⟩
    exact ⟨i y, .inl rfl, h'⟩
  choose E hopen hsep using separate ho (fun x ↦ ⟨i x, hi x⟩)
  have wf : WellFounded (WellOrderingRel : Escaping U → Escaping U → Prop) :=
    WellOrderingRel.isWellOrder.wf
  let P (y : X) := if h : (R y).Nonempty then E (wf.min _ h) y ∩ V y 1
    else interior (G (good y h).choose) ∩ V y (good y h).choose
  have hp (y : X) : IsOpen (P y) ∧ y ∈ P y := by
    unfold P
    split
    · exact ⟨(hopen _ y).1.inter (hv y 1).1, (hopen _ y).2, (hv y 1).2⟩
    · rename_i h
      exact ⟨isOpen_interior.inter (hv y _).1, (good y h).choose_spec, (hv y _).2⟩
  have hsub (y : X) : P y ⊆ U (i y) := by
    unfold P
    split
    · exact fun _ h ↦ hd y (Nat.zero_le 1) h.2
    · rename_i h
      exact fun _ h' ↦ hd y (Nat.zero_le (good y h).choose) h'.2
  let Q (y : X) := m y (P y) ∩ P y
  have hq (y : X) : IsOpen (Q y) ∧ y ∈ Q y :=
    ⟨(hm y _ (hp y).1 (hp y).2).1.inter (hp y).1,
      (hm y _ (hp y).1 (hp y).2).2, (hp y).2⟩
  let W (y : X) := m y (Q y) ∩ Q y
  refine ⟨W, fun y ↦ ⟨(hm y _ (hq y).1 (hq y).2).1.inter (hq y).1,
    (hm y _ (hq y).1 (hq y).2).2, (hq y).2⟩, ?_⟩
  intro x
  have goodBound : Small U {y | x ∈ W y ∧ ¬(R y).Nonempty} := by
    by_cases h : ∃ n, x ∈ G n
    · obtain ⟨s, hf, hb⟩ := (show Small U (S x (Nat.find h)) from Nat.find_spec h)
      refine ⟨s, hf, ?_⟩
      rintro y ⟨hy, hn⟩
      have hy' := hy.2.2
      rw [show P y = _ from dite_eq_right hn] at hy'
      exact hb y (hd y (Nat.find_min' h (interior_subset hy'.1)) hy'.2)
    refine ⟨∅, finite_empty, ?_⟩
    rintro y ⟨hy, hn⟩
    have hy' := hy.2.2
    simp only [P, dite_eq_right hn] at hy'
    exact (h ⟨_, interior_subset hy'.1⟩).elim
  obtain ⟨s, hf, hb⟩ := goodBound
  let T := ⋃ y, ⋃ (_ : x ∈ W y), R y
  by_cases ht : T.Nonempty
  · let p := wf.min T ht
    obtain ⟨y, hy, hr⟩ := mem_iUnion₂.mp (show p ∈ T from wf.min_mem T ht)
    obtain ⟨a, ha, b, hb', hsep'⟩ := hsep p _ (hr 1)
    refine ⟨insert (i y) (insert (i a) (insert (i b) s)),
      ((hf.insert _).insert _).insert _, ?_⟩
    intro z hz
    by_cases hn : (R z).Nonempty
    case neg =>
      obtain ⟨j, hj, hz'⟩ := hb z ⟨hz, hn⟩
      exact ⟨j, .inr (.inr (.inr hj)), hz'⟩
    by_cases h : z ∈ U (i y)
    · exact ⟨i y, .inl rfl, h⟩
    have hyz : y ∈ Q z :=
      (cross y _ (hq y).1 (hq y).2 z _ (hq z).1 (hq z).2
        ⟨x, hy.1, hz.1⟩).resolve_right fun h' ↦ h (hsub y h'.2)
    have hyz' := hyz.2
    simp only [P, dite_eq_left hn] at hyz'
    have hpz := propagate y z hyz'.2 p hr
    have heq : wf.min (R z) hn = p :=
      Std.Trichotomous.trichotomous (r := WellOrderingRel) _ _
        (wf.not_lt_min T (mem_iUnion₂.mpr ⟨z, hz, wf.min_mem _ hn⟩))
        (wf.not_lt_min _ hpz)
    have aux (t : X) (ht' : t ∈ S y 1) : z ∈ U (i t) ∨ t ∈ E p z := by
      apply Or.imp_right _ (cross z _ (hp z).1 (hp z).2 t _ (ho _) (hi t)
        ⟨y, hyz.1, (show y ∈ V t 1 from ht').1⟩)
      simp only [P, dite_eq_left hn, heq]
      exact fun h' ↦ h'.1
    rcases aux a ha with h'|h'
    · exact ⟨i a, .inr (.inl rfl), h'⟩
    exact ⟨i b, .inr (.inr (.inl rfl)), (aux b hb').resolve_right (hsep' z h')⟩
  exact ⟨s, hf, fun y hy ↦ hb y ⟨hy, fun ⟨p, hp⟩ ↦ ht ⟨p, mem_iUnion₂.mpr ⟨y, hy, hp⟩⟩⟩⟩

end TopologyByExample.MonotoneCover

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.PiMonotoneReduction
section _Consolidated_010

/-!
# Reduction to increasing well-ordered open covers

The reduction uses the cardinal induction in John Mack, Directed covers and
paracompact spaces, Theorem 5, with the shrinking lemma in normal spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.MonotoneCover

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem combine {ι : Type*} {J : ι → Type*} {V : ι → Set X}
    (hv : LocallyFinite V) {U : ∀ i, J i → Set X} (hu : ∀ i, LocallyFinite (U i)) :
    LocallyFinite (fun p : Sigma J ↦ V p.1 ∩ U p.1 p.2) := by
  intro x
  obtain ⟨N, hn, hf⟩ := hv x
  let s := {i | (V i ∩ N).Nonempty}
  choose W hw hg using fun i ↦ hu i x
  refine ⟨N ∩ ⋂ i ∈ s, W i, inter_mem hn ((biInter_mem hf).mpr (fun i _ ↦ hw i)), ?_⟩
  refine (hf.biUnion fun i _ ↦ (hg i).image (Sigma.mk i)).subset ?_
  rintro ⟨i,j⟩ ⟨y, ⟨hy, hy'⟩, hN, hW⟩
  have hi : i ∈ s := ⟨y, hy, hN⟩
  exact mem_biUnion hi ⟨j, ⟨y, hy', mem_iInter₂.mp hW i hi⟩, rfl⟩

/-- In a normal space it suffices to refine increasing well-ordered open covers. -/
theorem paracompact_of_increasing [NormalSpace X]
    (h : ∀ (ι : Type u) [LinearOrder ι] [WellFoundedLT ι], ∀ U : ι → Set X,
      Monotone U → (∀ i, IsOpen (U i)) → (∀ x, ∃ i, x ∈ U i) →
      ∃ V : ι → Set X, (∀ i, IsOpen (V i)) ∧ (∀ x, ∃ i, x ∈ V i) ∧
        LocallyFinite V ∧ ∀ i, V i ⊆ U i) : ParacompactSpace X := by
  classical
  suffices aux : ∀ κ : Cardinal.{u}, ∀ (ι : Type u), #ι = κ → ∀ U : ι → Set X,
      (∀ i, IsOpen (U i)) → ∀ F : Set X, IsClosed F → (∀ x ∈ F, ∃ i, x ∈ U i) →
      ∃ (J : Type u) (V : J → Set X), (∀ j, IsOpen (V j)) ∧ (∀ x ∈ F, ∃ j, x ∈ V j) ∧
        LocallyFinite V ∧ ∀ j, ∃ i, V j ⊆ U i by
    constructor
    intro ι U ho hc
    obtain ⟨J, V, hv, hv', hf, hr⟩ := aux _ ι rfl U ho univ isClosed_univ
      (fun x _ ↦ iUnion_eq_univ_iff.mp hc x)
    exact ⟨J, V, hv, iUnion_eq_univ_iff.mpr fun x ↦ hv' x trivial, hf, hr⟩
  intro κ
  induction κ using (wellFounded_lt (α := Cardinal.{u})).induction with
  | h κ ih =>
    intro ι he U ho F hF hc
    subst κ
    cases finite_or_infinite ι with
    | inl hfin => exact ⟨ι, U, ho, hc, locallyFinite_of_finite U, fun i ↦ ⟨i, Subset.rfl⟩⟩
    | inr hinf =>
    obtain ⟨ord, wf, he⟩ := exists_ord_eq_type_lt ι
    let A (i : ι) := Fᶜ ∪ ⋃ j ≤ i, U j
    have ha : Monotone A := fun _ _ hij ↦ union_subset_union_right _ <|
      iUnion₂_subset fun k hk ↦ subset_iUnion₂ (s := fun i (_ : i ≤ _) ↦ U i) k (hk.trans hij)
    have hao (i) : IsOpen (A i) :=
      hF.isOpen_compl.union (isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ ho j)
    have hac (x) : ∃ i, x ∈ A i := by
      by_cases hx : x ∈ F
      · obtain ⟨i, hi⟩ := hc x hx
        exact ⟨i, .inr (mem_iUnion₂.mpr ⟨i, le_rfl, hi⟩)⟩
      exact ⟨Classical.arbitrary ι, .inl hx⟩
    obtain ⟨V, hv, hvc, hvf, hva⟩ := h ι A ha hao hac
    obtain ⟨W, hwc, hw, hwv⟩ := exists_iUnion_eq_closure_subset hv hvf.point_finite
      (iUnion_eq_univ_iff.mpr hvc)
    let B (i : ι) := F ∩ closure (W i)
    have hb (i : ι) (x) (hx : x ∈ B i) : ∃ j : Iic i, x ∈ U j := by
      obtain ⟨j,hj,hx'⟩ := mem_iUnion₂.mp
        ((hva i (hwv i hx.2)).resolve_left fun h' ↦ h' hx.1)
      exact ⟨⟨j,hj⟩, hx'⟩
    choose J T ht htc htf htr using fun i ↦
      ih _ (mk_Iic_lt i he (aleph0_le_mk ι)) _ rfl (fun j : Iic i ↦ U j)
        (fun _ ↦ ho _) (B i) (hF.inter isClosed_closure) (hb i)
    refine ⟨Sigma J, fun p ↦ W p.1 ∩ T p.1 p.2,
      fun p ↦ (hw _).inter (ht _ _), ?_,
      combine (hvf.subset fun i ↦ subset_closure.trans (hwv i)) htf, ?_⟩
    · intro x hx
      obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hwc x
      obtain ⟨j, hj⟩ := htc i x ⟨hx, subset_closure hi⟩
      exact ⟨⟨i,j⟩, hi, hj⟩
    · rintro ⟨i,j⟩
      obtain ⟨k,hk⟩ := htr i j
      exact ⟨k, inter_subset_right.trans hk⟩

open scoped Function

/-- Countably many disjoint open layers suffice to obtain a precise locally
finite open refinement in a monotonically normal space. -/
theorem refine_disjoint [MonotonicallyNormalSpace X] {ι : Type*} {U : ι → Set X}
    (V : ℕ → ι → Set X) (ho : ∀ n i, IsOpen (V n i))
    (hc : ∀ x, ∃ n i, x ∈ V n i) (hd : ∀ n, Pairwise (Disjoint on V n))
    (hr : ∀ n i, V n i ⊆ U i) :
    ∃ W : ι → Set X, (∀ i, IsOpen (W i)) ∧ (∀ x, ∃ i, x ∈ W i) ∧
      LocallyFinite W ∧ ∀ i, W i ⊆ U i := by
  classical
  have : CollectionwiseNormalSpace X := collectionwise_of_monotoneNormal
  have : CountablyParacompactSpace X := countablyParacompact
  let L (n : ℕ) := ⋃ i, V n i
  have hl : ⋃ n, L n = Set.univ := by
    simpa only [L, iUnion_eq_univ_iff, mem_iUnion] using hc
  obtain ⟨T, hto, htc, htf, ht⟩ := CountablyParacompactSpace.locallyFinite_refinement
    (range L) (countable_range _) (forall_mem_range.mpr fun n ↦ isOpen_iUnion (ho n))
    (by rwa [sUnion_range])
  have sub (t : T) : ∃ n, t.val ⊆ L n := by
    obtain ⟨_, ⟨n,rfl⟩, hs⟩ := ht _ t.property
    exact ⟨n,hs⟩
  choose n hn using sub
  obtain ⟨B, hbc, hbo, hb⟩ := exists_iUnion_eq_closure_subset
    (fun t : T ↦ hto _ t.property) htf.point_finite
    (by rwa [iUnion_subtype, sUnion_eq_biUnion.symm])
  let A (t : T) (i : ι) := B t ∩ V (n t) i
  have ha (t : T) : LocallyFinite (A t) := by
    intro x
    by_cases h : x ∈ closure (B t)
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hn t (hb t h))
      refine ⟨V (n t) i, (ho _ _).mem_nhds hi, (finite_singleton i).subset ?_⟩
      rintro j ⟨y, hy, hy'⟩
      exact show j = i from by_contra fun hji ↦
        disjoint_left.mp (hd _ hji) hy.2 hy'
    refine ⟨(closure (B t))ᶜ, isClosed_closure.isOpen_compl.mem_nhds h,
      (finite_empty (α := ι)).subset ?_⟩
    rintro j ⟨y, hy, hy'⟩
    exact (hy' (subset_closure hy.1)).elim
  refine ⟨fun i ↦ ⋃ t, A t i, fun i ↦ isOpen_iUnion fun t ↦ (hbo t).inter (ho _ _),
    ?_, ?_, fun i ↦ iUnion_subset fun t ↦ inter_subset_right.trans (hr _ i)⟩
  · intro x
    obtain ⟨t, hx⟩ := iUnion_eq_univ_iff.mp hbc x
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hn t (hb t (subset_closure hx)))
    exact ⟨i, mem_iUnion.mpr ⟨t, hx, hi⟩⟩
  · have hf : LocallyFinite B := htf.subset fun t ↦ subset_closure.trans (hb t)
    intro x
    obtain ⟨N, hN, hfin⟩ := combine hf ha x
    refine ⟨N, hN, (hfin.image (fun p ↦ p.2)).subset ?_⟩
    rintro i ⟨y, hy, hy'⟩
    obtain ⟨t, ht'⟩ := mem_iUnion.mp hy
    exact ⟨⟨t,i⟩, ⟨y, ⟨ht'.1, ht'⟩, hy'⟩, rfl⟩

end TopologyByExample.MonotoneCover

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.PiMonotoneBounds
section _Consolidated_011

/-!
# Finite bounds on iterated inverse stars

At each depth choose neighborhoods with inverse stars covered by finitely
many neighborhoods at the previous depth. Crossing then gives bounds on
each rank cut locally, using two levels per iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.MonotoneCover

variable {X ι : Type*} [LinearOrder ι]

private theorem local_bound (r : X → ι) (W : X → ℕ → Set X)
    (hd : ∀ x, Antitone (W x))
    (cross : ∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n)
    (hr : ∀ x y, y ∈ W x 0 → r y ≤ r x)
    (hf : ∀ n x, ∃ s : Set X, s.Finite ∧ ∀ y, x ∈ W y (n + 1) → ∃ z ∈ s, y ∈ W z n)
    (j : ℕ) (x : X) : ∃ i, ∀ y ∈ W x (2 * j), ∀ a ∈ D r W j y, a ≤ i := by
  induction j generalizing x with
  | zero =>
    refine ⟨r x, fun y hy a ha ↦ ?_⟩
    rw [D_zero, mem_Iic] at ha
    exact ha.trans (hr x y hy)
  | succ j ih =>
    choose b hb using ih
    obtain ⟨s, hs, hsub⟩ := hf (2 * j) x
    have : Nonempty ι := ⟨r x⟩
    obtain ⟨i, hi⟩ := ((hs.insert x).image b).bddAbove
    rw [Nat.mul_succ]
    refine ⟨i, fun y hy a ha ↦ ?_⟩
    obtain ⟨z, hz, ha'⟩ := D_succ_iff.mp ha (2 * j+2)
    rcases cross y x z (2 * j + 1) (2 * j + 1) hy hz with h|h
    · obtain ⟨t, ht, hzt⟩ := hsub z h
      exact (hb t z hzt a ha').trans (hi (mem_image_of_mem _ (.inr ht)))
    exact (hb x z (hd x (Nat.le_succ _) h) a ha').trans
      (hi (mem_image_of_mem _ (.inl rfl)))

variable [TopologicalSpace X] [MonotonicallyNormalSpace X] [DieudonneCompleteSpace X]

/-- A well-ordered open cover admits shrinking neighborhoods with bounded
iterated inverse star ranks. -/
theorem bounds [WellFoundedLT ι] (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ (W : X → ℕ → Set X) (r : X → ι), (∀ x, Antitone (W x)) ∧
      (∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n) ∧
      (∀ x y, y ∈ W x 0 → r y ≤ r x) ∧
      (∀ x n, IsOpen (W x n) ∧ x ∈ W x n) ∧ (∀ x, x ∈ U (r x)) ∧
      ∀ j x, BddAbove (D r W j x) := by
  classical
  let A (x : X) := {i | x ∈ U i}
  let r (x : X) := wellFounded_lt.min (A x) (hc x)
  have hxr (x : X) : x ∈ U (r x) := wellFounded_lt.min_mem (A x) (hc x)
  obtain ⟨m, hm, cross⟩ := MonotonicallyNormalSpace.operator (X := X)
  let N := {V : X → Set X // ∀ x, IsOpen (V x) ∧ x ∈ V x}
  have step (V : N) : ∃ B : N, (∀ y, B.val y ⊆ m y (V.val y) ∩ V.val y) ∧
      ∀ x, ∃ s : Set X, s.Finite ∧ ∀ y, x ∈ B.val y → ∃ z ∈ s, y ∈ V.val z := by
    obtain ⟨T, ht, hft⟩ := finiteStars V.val (fun y ↦ (V.property y).1)
      (fun y ↦ ⟨y, (V.property y).2⟩)
    have hm' (y) := hm y _ (V.property y).1 (V.property y).2
    refine ⟨⟨fun y ↦ (m y (V.val y) ∩ V.val y) ∩ T y,
      fun y ↦ ⟨((hm' y).1.inter (V.property y).1).inter (ht y).1,
        ⟨(hm' y).2, (V.property y).2⟩, (ht y).2⟩⟩, fun _ ↦ inter_subset_left, ?_⟩
    intro x
    obtain ⟨s, hs, h⟩ := hft x
    exact ⟨s, hs, fun y hy ↦ h y hy.2⟩
  choose next hn hf using step
  let V : ℕ → N := Nat.rec ⟨fun x ↦ U (r x), fun x ↦ ⟨ho _, hxr x⟩⟩ fun _ v ↦ next v
  let W (x : X) (n : ℕ) := (V n).val x
  have hw (x : X) (n : ℕ) : IsOpen (W x n) ∧ x ∈ W x n := (V n).property x
  have hd (x : X) : Antitone (W x) :=
    antitone_nat_of_succ_le fun n ↦ (hn (V n) x).trans inter_subset_right
  have hm' (x y z : X) (n k : ℕ) (hy : x ∈ W y (n + 1)) (hz : x ∈ W z (k+1)) :
      y ∈ W z k ∨ z ∈ W y n :=
    cross y _ (hw y n).1 (hw y n).2 z _ (hw z k).1 (hw z k).2
      ⟨x, (hn (V n) y hy).1, (hn (V k) z hz).1⟩
  have hr (x y : X) (h : y ∈ W x 0) : r y ≤ r x :=
    le_of_not_gt (wellFounded_lt.not_lt_min (A y) (show r x ∈ A y from h))
  refine ⟨W, r, hd, hm', hr, hw, hxr, fun j x ↦ ?_⟩
  obtain ⟨i, hi⟩ := local_bound r W hd hm' hr (fun n ↦ hf (V n)) j x
  exact ⟨i, fun _ ha ↦ hi x (hw x _).2 _ ha⟩

end TopologyByExample.MonotoneCover

end
end _Consolidated_011

-- Source: TopologyByExample.Theorems.PiMonotoneComplete
section _Consolidated_012

/-!
# Paracompactness of Dieudonné complete monotonically normal spaces

Group the points by the largest rank in their first inverse star cut, or
when that cut has no largest rank, by the union of all iterated cuts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.MonotoneCover

universe u

variable {X ι : Type u} [TopologicalSpace X] [MonotonicallyNormalSpace X]

private theorem layers {K : Type} [Countable K] [Nonempty K]
    (U : ι → Set X) (P : K → ι → X → Prop) (hc : ∀ x, ∃ k i, P k i x)
    (hp : ∀ k i x, P k i x → ∃ O, IsOpen O ∧ x ∈ O ∧ O ⊆ U i ∧
      ∀ y ∈ O, ∀ j, P k j y → j = i) :
    ∃ W : ι → Set X, (∀ i, IsOpen (W i)) ∧ (∀ x, ∃ i, x ∈ W i) ∧
      LocallyFinite W ∧ ∀ i, W i ⊆ U i := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat K
  obtain ⟨m, hm, cross⟩ := MonotonicallyNormalSpace.operator (X := X)
  choose O ho hx hs hj using hp
  let V (n : ℕ) (i : ι) := ⋃ (x : X) (h : P (e n) i x),
    m x (O (e n) i x h) ∩ O (e n) i x h
  refine refine_disjoint V (fun n i ↦ isOpen_iUnion fun x ↦ isOpen_iUnion fun h ↦
    (hm _ _ (ho _ _ _ h) (hx _ _ _ h)).1.inter (ho _ _ _ h)) ?_ ?_
    (fun n i ↦ iUnion_subset fun x ↦ iUnion_subset fun h ↦ inter_subset_right.trans (hs _ _ _ h))
  · intro x
    obtain ⟨k, i, hi⟩ := hc x
    obtain ⟨n, rfl⟩ := he k
    exact ⟨n, i, mem_iUnion₂.mpr ⟨x, hi, (hm _ _ (ho _ _ _ hi) (hx _ _ _ hi)).2, hx _ _ _ hi⟩⟩
  intro n i j hij
  apply disjoint_left.mpr
  intro z hi hj'
  obtain ⟨x, h, hzx, _⟩ := mem_iUnion₂.mp hi
  obtain ⟨y, g, hzy, _⟩ := mem_iUnion₂.mp hj'
  apply hij
  rcases cross _ _ (ho _ _ _ h) (hx _ _ _ h) _ _ (ho _ _ _ g) (hx _ _ _ g)
      ⟨z, hzx, hzy⟩ with hxy | hyx
  · exact hj _ _ _ g x hxy i h
  exact (hj _ _ _ h y hyx j g).symm

variable [LinearOrder ι]

private theorem assemble (U : ι → Set X) (hu : Monotone U) (ho : ∀ i, IsOpen (U i))
    (W : X → ℕ → Set X) (r : X → ι) (ha : ∀ x, Antitone (W x))
    (hw : ∀ x n, IsOpen (W x n) ∧ x ∈ W x n) (hr : ∀ x, x ∈ U (r x))
    (hb : ∀ j x, BddAbove (D r W j x))
    (stable : ∀ x, ∃ n : ℕ, ∀ y, x ∈ W y (n + 2) → r y ∈ D r W 1 x)
    (inc : ∀ x y, x ∈ W y 2 → D r W 1 x ⊆ D r W 1 y)
    (eq : ∀ x y, x ∈ W y 2 → r y ∈ D r W 1 x →
      (∀ i ∈ D r W 1 x, ∃ j ∈ D r W 1 x, i < j) →
      (⋃ j, D r W j x) = ⋃ j, D r W j y) :
    ∃ T : ι → Set X, (∀ i, IsOpen (T i)) ∧ (∀ x, ∃ i, x ∈ T i) ∧
      LocallyFinite T ∧ ∀ i, T i ⊆ U i := by
  classical
  let L (x : X) := ⋃ j, D r W j x
  let B (x : X) := D r W 1 x
  let A (x : X) (n : ℕ) := ∀ y, x ∈ W y (n + 2) → r y ∈ B x
  have pick (s : range L) : ∃ b : ℕ → ι, ∀ i ∈ s.val, ∃ j, i ≤ b j := by
    rcases s with ⟨_, x, rfl⟩
    choose b h using fun j ↦ hb j x
    exact ⟨b, fun i hi ↦ (mem_iUnion.mp hi).imp fun j hj ↦ h j hj⟩
  choose b h using pick
  let l (x : X) : range L := ⟨L x, mem_range_self x⟩
  let P : ℕ ⊕ (ℕ × ℕ) → ι → X → Prop
    | .inl n, i, x => A x n ∧ IsGreatest (B x) i
    | .inr (n, j), i, x => A x n ∧ (∀ a ∈ B x, ∃ c ∈ B x, a < c) ∧
      r x ≤ i ∧ i = b (l x) j
  apply layers U P
  · intro x
    obtain ⟨n, hn⟩ := stable x
    by_cases he : ∃ i, IsGreatest (B x) i
    · obtain ⟨i, hi⟩ := he
      exact ⟨.inl n, i, hn, hi⟩
    obtain ⟨j, hj⟩ := h (l x) (r x) (mem_iUnion.mpr ⟨0, by rw [D_zero]; exact le_rfl⟩)
    refine ⟨.inr (n, j), _, hn, fun a ha' ↦ ?_, hj, rfl⟩
    by_contra! hle
    exact he ⟨a, ha', fun _ hc ↦ hle _ hc⟩
  rintro (n | ⟨n, k⟩) i x hx
  · obtain ⟨hn, hi⟩ := (show A x n ∧ IsGreatest (B x) i from hx)
    obtain ⟨z, hz, hiz⟩ := D_succ_iff.mp hi.1 (n + 2)
    rw [D_zero, mem_Iic] at hiz
    have hxi := hu (hi.2 (hn x (hw x _).2)) (hr x)
    refine ⟨W x 2 ∩ W z (n + 2) ∩ U i, ((hw x _).1.inter (hw z _).1).inter (ho _),
      ⟨⟨(hw x _).2, hz⟩, hxi⟩, inter_subset_right, ?_⟩
    rintro y ⟨⟨hy, hyz⟩, _⟩ j hyj
    obtain ⟨hm, hj⟩ := (show A y n ∧ IsGreatest (B y) j from hyj)
    exact le_antisymm (hi.2 (inc y x hy hj.1)) (hiz.trans (hj.2 (hm z hyz)))
  obtain ⟨_, _, hri, hbi⟩ := (show A x n ∧ _ ∧ _ ∧ _ from hx)
  refine ⟨W x (n + 2) ∩ U i, (hw x _).1.inter (ho _), ⟨(hw x _).2, hu hri (hr x)⟩,
    inter_subset_right, ?_⟩
  rintro y ⟨hy, _⟩ j hyj
  obtain ⟨hn, hl, _, hbj⟩ := (show A y n ∧ _ ∧ _ ∧ _ from hyj)
  have he : l y = l x := Subtype.ext (eq y x (ha x (by omega : 2 ≤ n + 2) hy) (hn x hy) hl)
  exact hbj.trans ((congrArg (fun s ↦ b s k) he).trans hbi.symm)

/-- Bounded iterated cuts suffice to refine an increasing cover locally finitely. -/
theorem refine_cuts [WellFoundedLT ι] (U : ι → Set X) (hu : Monotone U) (ho : ∀ i, IsOpen (U i))
    (W : X → ℕ → Set X) (r : X → ι) (ha : ∀ x, Antitone (W x))
    (cross : ∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n)
    (hr : ∀ x y, y ∈ W x 0 → r y ≤ r x)
    (hw : ∀ x n, IsOpen (W x n) ∧ x ∈ W x n) (hm : ∀ x, x ∈ U (r x))
    (hb : ∀ j x, BddAbove (D r W j x)) :
    ∃ T : ι → Set X, (∀ i, IsOpen (T i)) ∧ (∀ x, ∃ i, x ∈ T i) ∧
      LocallyFinite T ∧ ∀ i, T i ⊆ U i := by
  have he (x : X) (n : ℕ) := (hw x n).2
  have hle (x y : X) := hr y x
  refine assemble U hu ho W r ha hw hm hb (fun x ↦ ?_) (fun x y h ↦
    D_subset he hle cross 1 (ha y (by decide : 1 ≤ 2) h))
    (fun _ _ h hy hl ↦ interleave he hle cross ha h hy hl)
  obtain ⟨n, hn⟩ := D_stable ha r 0 x
  exact ⟨n, fun y hy ↦ hn (n + 2) (by omega) y hy (by rw [D_zero]; exact le_rfl)⟩

/-- A Dieudonné complete monotonically normal space is paracompact. -/
theorem paracompact [DieudonneCompleteSpace X] : ParacompactSpace X := by
  have : CollectionwiseNormalSpace X := collectionwise_of_monotoneNormal
  apply paracompact_of_increasing
  intro I _ _ U hu ho hc
  obtain ⟨W, r, ha, cross, hr, hw, hm, hb⟩ := bounds U ho hc
  exact refine_cuts U hu ho W r ha cross hr hw hm hb

end TopologyByExample.MonotoneCover

end
end _Consolidated_012

-- Source: TopologyByExample.Theorems.PiShrinkRanks
section _Consolidated_013

/-!
# Removing partial shrinkings to bound the iterated cuts

At each stage a closed partial shrinking bounds the ranks of centers left
in the inverse stars. Expanding these pieces leaves a closed subspace on
which all iterated cuts are bounded.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.MonotoneCover

universe u

variable {X ι : Type u} [TopologicalSpace X] [LinearOrder ι] [WellFoundedLT ι]

/-- Closed pieces of the indicated open cover, with no coverage requirement. -/
abbrev Pieces (U : ι → Set X) := {F : ι → Set X // ∀ i, IsClosed (F i) ∧ F i ⊆ U i}

/-- A rank which bounds nearby ranks at the specified depth. -/
abbrev RankAt (W : X → ℕ → Set X) (j : ℕ) :=
  {f : X → ι // ∀ x y, y ∈ W x j → f y ≤ f x}

private theorem step {U : ι → Set X} {W : X → ℕ → Set X}
    (ha : ∀ x, Antitone (W x))
    (cross : ∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n)
    (j : ℕ) (f : RankAt (ι := ι) W j) (F : Pieces U)
    (hb : ∀ x, ∃ n i, ∀ y, (∀ k, y ∉ F.val k) → x ∈ W y n → f.val y ≤ i) :
    ∃ g : RankAt (ι := ι) W (j + 1), ∀ x, ∃ n, ∀ y, (∀ k, y ∉ F.val k) →
      x ∈ W y n → f.val y ≤ g.val x := by
  classical
  let S (x : X) := {i | f.val x ≤ i ∧ ∃ n, ∀ y, (∀ k, y ∉ F.val k) →
    x ∈ W y n → f.val y ≤ i}
  have hs (x : X) : (S x).Nonempty := by
    obtain ⟨n, i, hi⟩ := hb x
    exact ⟨max (f.val x) i, le_max_left _ _, n,
      fun y hy h ↦ (hi y hy h).trans (le_max_right _ _)⟩
  have wf : WellFounded ((· < ·) : ι → ι → Prop) := (inferInstance : WellFoundedLT ι)
  let g (x : X) := wf.min (S x) (hs x)
  have hg (x : X) : g x ∈ S x := wf.min_mem _ _
  refine ⟨⟨g, ?_⟩, fun x ↦ (hg x).2⟩
  intro x y hy
  have hy' := f.property x y (ha x (Nat.le_succ j) hy)
  obtain ⟨hx, n, hn⟩ := hg x
  apply le_of_not_gt
  apply wf.not_lt_min (S y)
  refine ⟨hy'.trans hx, n + 1, fun z hz hyz ↦ ?_⟩
  rcases cross y x z j n hy hyz with h | h
  · exact hn z hz h
  exact (f.property x z h).trans hx

/-- Iterating the rank step leaves a closed remainder with bounded cuts. -/
theorem residual [NormalSpace X] (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (W : X → ℕ → Set X) (r : X → ι) (ha : ∀ x, Antitone (W x))
    (cross : ∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n)
    (hr : ∀ x y, y ∈ W x 0 → r y ≤ r x)
    (h : ∀ j (f : RankAt (ι := ι) W j), ∃ F : Pieces U, ∀ x, ∃ n i, ∀ y,
      (∀ k, y ∉ F.val k) → x ∈ W y n → f.val y ≤ i) :
    ∃ (F : ℕ → Pieces U) (R : Set X), IsClosed R ∧
      (∀ x, x ∉ R → ∃ n i, x ∈ (F n).val i) ∧
      ∀ j (x : R), BddAbove (D (fun y : R ↦ r y) (fun y n ↦ Subtype.val ⁻¹' W y.val n) j x) := by
  classical
  choose A hA using h
  choose advance hn using fun j f ↦ step ha cross j f (A j f) (hA j f)
  let b : ∀ j, RankAt (ι := ι) W j := Nat.rec ⟨r, hr⟩ advance
  let G (n : ℕ) := A n (b n)
  choose V hv hgv hvu using fun n i ↦ normal_exists_closure_subset
    ((G n).property i).1 (ho i) ((G n).property i).2
  let R := (⋃ n, ⋃ i, V n i)ᶜ
  refine ⟨fun n ↦ ⟨fun i ↦ closure (V n i), fun i ↦ ⟨isClosed_closure, hvu n i⟩⟩, R,
    (isOpen_iUnion fun n ↦ isOpen_iUnion (hv n)).isClosed_compl, ?_, ?_⟩
  · intro x hx
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp (not_not.mp hx)
    exact ⟨n, i, subset_closure hi⟩
  let Y (y : R) (n : ℕ) := (Subtype.val : R → X) ⁻¹' W y.val n
  suffices aux : ∀ j (x : R), D (fun y : R ↦ r y) Y j x ⊆ Iic ((b j).val x) from
    fun j x ↦ ⟨_, aux j x⟩
  intro j
  induction j with
  | zero => intro x; rw [D_zero]; exact subset_rfl
  | succ j ih =>
    intro x i hi
    obtain ⟨n, hbound⟩ := hn j (b j) x
    obtain ⟨y, hy, hiy⟩ := D_succ_iff.mp hi n
    exact (show i ≤ (b j).val y from ih y hiy).trans (hbound y
      (fun k hk ↦ y.property (mem_iUnion₂.mpr ⟨j, k, hgv j k hk⟩)) hy)

end TopologyByExample.MonotoneCover

end
end _Consolidated_013

-- Source: TopologyByExample.Theorems.PiShrinkRemainder
section _Consolidated_014

/-!
# Shrinking the closed remainder

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.MonotoneCover

universe u

variable {X ι : Type u} [TopologicalSpace X] [MonotonicallyNormalSpace X]
  [LinearOrder ι] [WellFoundedLT ι] [Infinite ι]

/-- The closed part on which all rank cuts are bounded admits a shrinking
if the same holds for closed sets covered by fewer original members. -/
theorem shrink_remainder (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (he : Cardinal.ord #ι = Ordinal.type ((· < ·) : ι → ι → Prop))
    (ih : ∀ J : Set ι, #J < #ι → ∀ C : Set X, IsClosed C →
      (∀ x ∈ C, ∃ j ∈ J, x ∈ U j) → ∃ F : ι → Set X,
        (∀ k, IsClosed (F k) ∧ F k ⊆ U k) ∧ ∀ x ∈ C, ∃ k, x ∈ F k)
    (W : X → ℕ → Set X) (r : X → ι) (ha : ∀ x, Antitone (W x))
    (cross : ∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n)
    (hr : ∀ x y, y ∈ W x 0 → r y ≤ r x)
    (hw : ∀ x n, IsOpen (W x n) ∧ x ∈ W x n) (hm : ∀ x, x ∈ U (r x))
    (R : Set X) (hR : IsClosed R)
    (hb : ∀ j (x : R), BddAbove (D (fun y : R ↦ r y) (fun y n ↦ Subtype.val ⁻¹' W y.val n) j x)) :
    ∃ G : Pieces U, ∀ x ∈ R, ∃ i, x ∈ G.val i := by
  classical
  have : MonotonicallyNormalSpace R := monotoneNormal_of_embedding IsEmbedding.subtypeVal
  have : CollectionwiseNormalSpace R := collectionwise_of_monotoneNormal
  let A (i : ι) := ⋃ j ≤ i, (Subtype.val : R → X) ⁻¹' U j
  have hA : Monotone A := fun _ _ hij ↦ iUnion₂_subset fun j hj ↦
    subset_iUnion₂ (s := fun j (_ : j ≤ _) ↦ (Subtype.val : R → X) ⁻¹' U j) j (hj.trans hij)
  have hAo (i) : IsOpen (A i) := isOpen_iUnion fun j ↦
    isOpen_iUnion fun _ ↦ (ho j).preimage continuous_subtypeVal
  let Y (x : R) (n : ℕ) := (Subtype.val : R → X) ⁻¹' W x.val n
  obtain ⟨V, hv, hvc, hvf, hva⟩ := refine_cuts A hA hAo Y (fun y ↦ r y.val)
    (fun x _ _ h _ h' ↦ ha x h h') (fun _ _ _ _ _ h g ↦ cross _ _ _ _ _ h g)
    (fun x y h ↦ hr x y h) (fun x n ↦ ⟨(hw x n).1.preimage continuous_subtypeVal, (hw x n).2⟩)
    (fun x ↦ mem_iUnion₂.mpr ⟨r x, le_rfl, hm x⟩) hb
  obtain ⟨T, ht, _, htv⟩ := exists_iUnion_eq_closure_subset hv hvf.point_finite
    (iUnion_eq_univ_iff.mpr hvc)
  let C (i : ι) := (Subtype.val : R → X) '' closure (T i)
  have hc (i) : IsClosed (C i) := hR.isClosedEmbedding_subtypeVal.isClosedMap _ isClosed_closure
  have hcU (i) (x) (hx : x ∈ C i) : ∃ j ∈ Iic i, x ∈ U j := by
    obtain ⟨y, hy, rfl⟩ := hx
    obtain ⟨j, hj, hx⟩ := mem_iUnion₂.mp (hva i (htv i hy))
    exact ⟨j, hj, hx⟩
  choose F hf hcov using fun i ↦ ih (Iic i) (mk_Iic_lt i he (aleph0_le_mk ι)) (C i) (hc i) (hcU i)
  let G (k : ι) := ⋃ i, V i ∩ (Subtype.val : R → X) ⁻¹' (C i ∩ F i k)
  have hg (k : ι) : IsClosed (G k) := by
    have heq : G k = ⋃ i, (Subtype.val : R → X) ⁻¹' (C i ∩ F i k) := by
      apply iUnion_congr
      intro i
      apply inter_eq_self_of_subset_right
      rintro y ⟨⟨z, hz, heq⟩, _⟩
      exact (Subtype.ext heq : z = y) ▸ htv i hz
    rw [heq]
    refine (hvf.subset ?_).isClosed_iUnion (fun i ↦ ((hc i).inter (hf i k).1).preimage
      continuous_subtypeVal)
    rintro i y ⟨⟨z, hz, heq⟩, _⟩
    exact (Subtype.ext heq : z = y) ▸ htv i hz
  refine ⟨⟨fun k ↦ Subtype.val '' G k, fun k ↦
    ⟨hR.isClosedEmbedding_subtypeVal.isClosedMap _ (hg k), ?_⟩⟩, ?_⟩
  · rintro x ⟨y, hy, rfl⟩
    obtain ⟨i, _, _, h⟩ := mem_iUnion.mp hy
    exact (hf i k).2 h
  intro x hx
  let y : R := ⟨x, hx⟩
  obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp ht y
  have hy : x ∈ C i := ⟨y, subset_closure hi, rfl⟩
  obtain ⟨k, hk⟩ := hcov i x hy
  exact ⟨k, y, mem_iUnion.mpr ⟨i, htv i (subset_closure hi), hy, hk⟩, rfl⟩

end TopologyByExample.MonotoneCover

end
end _Consolidated_014

-- Source: TopologyByExample.Theorems.PiSelectSupport
section _Consolidated_015

/-!
# Selecting supports with a closed shrinking

Smaller families of labels are handled by induction on cardinality.
Otherwise a recursion through all pairs of depth and rank bounds
finds a support using each label at most once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal

namespace TopologyByExample.MonotoneCover

variable {X ι : Type*} [LinearOrder ι] [WellFoundedLT ι] [Infinite ι]

private theorem distinct_support (W : X → ℕ → Set X) (f r : X → ι)
    (he : Cardinal.ord #ι = Ordinal.type ((· < ·) : ι → ι → Prop)) (hd : ∀ x, Antitone (W x))
    (x : X) (hx : x ∈ Support W f Set.univ)
    (h : ∀ J : Set ι, #J < #ι → x ∉ Support W f (r ⁻¹' J)) :
    ∃ S : Set X, x ∈ Support W f S ∧ InjOn r S := by
  classical
  obtain ⟨e⟩ : Nonempty (ι ≃ ι × ℕ) := Cardinal.eq.mp (by
    rw [mk_prod, lift_uzero, mk_nat, lift_aleph0, mk_mul_aleph0_eq])
  have step (a : ι) (old : ∀ b, b < a → X) :
      ∃ y, (e a).1 < f y ∧ x ∈ W y (e a).2 ∧ ∀ b (hb : b < a), r y ≠ r (old b hb) := by
    let J := range (fun b : Iio a ↦ r (old b.val b.property))
    have hj : #J < #ι := mk_range_le.trans_lt (mk_Iio_lt a he)
    have hn : ¬∀ n i, ∃ y ∈ r ⁻¹' J, i < f y ∧ x ∈ W y n := h J hj
    push Not at hn
    obtain ⟨n, i, hn⟩ := hn
    obtain ⟨y, _, hy, hw⟩ := hx (max n (e a).2) (max i (e a).1)
    refine ⟨y, (max_lt_iff.mp hy).2, hd y (le_max_right _ _) hw, fun b hb heq ↦ ?_⟩
    exact hn y ⟨⟨b,hb⟩, heq.symm⟩ (max_lt_iff.mp hy).1 (hd y (le_max_left _ _) hw)
  let q : ι → X := wellFounded_lt.fix fun a old ↦ (step a old).choose
  have hq (a : ι) : (e a).1 < f (q a) ∧ x ∈ W (q a) (e a).2 ∧ ∀ b < a, r (q a) ≠ r (q b) := by
    have hfix : q a = (step a (fun b _ ↦ q b)).choose := by
      dsimp only [q]
      rw [WellFounded.fix_eq]
    rw [hfix]
    exact (step a (fun b _ ↦ q b)).choose_spec
  refine ⟨range q, ?_, ?_⟩
  · intro n i
    obtain ⟨a, ha⟩ := e.surjective (i,n)
    have hs := hq a
    rw [ha] at hs
    exact ⟨q a, mem_range_self _, hs.1, hs.2.1⟩
  · rintro _ ⟨a,rfl⟩ _ ⟨b,rfl⟩ hab
    exact congrArg q (le_antisymm (le_of_not_gt fun h ↦ (hq a).2.2 b h hab)
      (le_of_not_gt fun h ↦ (hq b).2.2 a h hab.symm))

/-- Every supported point has a support admitting a closed shrinking,
provided covers with fewer labels shrink on closed subsets. -/
theorem select_support [TopologicalSpace X] (W : X → ℕ → Set X) (f r : X → ι)
    (U : ι → Set X) (he : Cardinal.ord #ι = Ordinal.type ((· < ·) : ι → ι → Prop))
    (ho : ∀ x n, IsOpen (W x n) ∧ x ∈ W x n) (hd : ∀ x, Antitone (W x))
    (hr : ∀ x y, y ∈ W x 0 → f y ≤ f x)
    (hcross : ∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n)
    (hsub : ∀ x, W x 0 ⊆ U (r x)) (hcl : ∀ x, closure (W x 1) ⊆ U (r x))
    (ih : ∀ J : Set ι, #J < #ι → ∀ C : Set X, IsClosed C → (∀ x ∈ C, ∃ i ∈ J, x ∈ U i) →
      ∃ F : ι → Set X, (∀ i, IsClosed (F i) ∧ F i ⊆ U i) ∧ ∀ x ∈ C, ∃ i, x ∈ F i) :
    ∀ x ∈ Support W f Set.univ, ∃ S, x ∈ Support W f S ∧
      ∃ F : ι → Set X, (∀ i, IsClosed (F i) ∧ F i ⊆ U i) ∧
        ∀ z ∈ Support W f S, ∃ i, z ∈ F i := by
  classical
  intro x hx
  by_cases h : ∃ J : Set ι, #J < #ι ∧ x ∈ Support W f (r ⁻¹' J)
  · obtain ⟨J, hj, hJ⟩ := h
    refine ⟨r ⁻¹' J, hJ, ih J hj _ (isClosed_support W f ho hr hcross _) ?_⟩
    intro z hz
    obtain ⟨y, hy, _, hyz⟩ := hz 0 (f x)
    exact ⟨r y, hy, hsub y hyz⟩
  push Not at h
  obtain ⟨S, hs, hinj⟩ := distinct_support W f r he hd x hx h
  let F (i : ι) := ⋃ y ∈ S, ⋃ (_ : r y = i), closure (W y 1)
  refine ⟨S, hs, F, ?_, ?_⟩
  · intro i
    by_cases hi : ∃ y ∈ S, r y = i
    · obtain ⟨y, hy, rfl⟩ := hi
      have heq : F (r y) = closure (W y 1) := by
        ext z
        constructor
        · intro hz
          obtain ⟨t, ht, hz'⟩ := mem_iUnion₂.mp hz
          obtain ⟨hty, hz''⟩ := mem_iUnion.mp hz'
          exact hinj ht hy hty ▸ hz''
        exact fun hz ↦ mem_iUnion₂.mpr ⟨y,hy,mem_iUnion.mpr ⟨rfl,hz⟩⟩
      rw [heq]
      exact ⟨isClosed_closure, hcl y⟩
    have heq : F i = ∅ := by
      refine eq_empty_of_forall_notMem fun z hz ↦ ?_
      obtain ⟨y, hy, hz'⟩ := mem_iUnion₂.mp hz
      obtain ⟨hyi, _⟩ := mem_iUnion.mp hz'
      exact hi ⟨y,hy,hyi⟩
    rw [heq]
    exact ⟨isClosed_empty, empty_subset _⟩
  · intro z hz
    obtain ⟨y, hy, _, hyz⟩ := hz 1 (f x)
    exact ⟨r y, mem_iUnion₂.mpr ⟨y,hy,mem_iUnion.mpr ⟨rfl,subset_closure hyz⟩⟩⟩

end TopologyByExample.MonotoneCover

end
end _Consolidated_015

-- Source: TopologyByExample.Theorems.PiMonotoneShrink
section _Consolidated_016

/-!
# Shrinking open covers of monotonically normal spaces

We induct on the cardinality of the cover. Closed supports of unbounded
ranks are handled first. The remaining points are covered using the
bounded-cut refinement theorem on a closed subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.MonotoneCover

universe u

variable {X ι : Type u} [TopologicalSpace X] [MonotonicallyNormalSpace X]

private theorem infinite_cover [LinearOrder ι] [WellFoundedLT ι] [Infinite ι]
    (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i)
    (he : Cardinal.ord #ι = Ordinal.type ((· < ·) : ι → ι → Prop))
    (ih : ∀ J : Set ι, #J < #ι → ∀ C : Set X, IsClosed C → (∀ x ∈ C, ∃ i ∈ J, x ∈ U i) →
      ∃ F : ι → Set X, (∀ i, IsClosed (F i) ∧ F i ⊆ U i) ∧ ∀ x ∈ C, ∃ i, x ∈ F i) :
    ∃ V : ι → Set X, (∀ i, IsOpen (V i) ∧ closure (V i) ⊆ U i) ∧ ∀ x, ∃ i, x ∈ V i := by
  classical
  have : CollectionwiseNormalSpace X := collectionwise_of_monotoneNormal
  have wf : WellFounded ((· < ·) : ι → ι → Prop) := (inferInstance : WellFoundedLT ι)
  let r (x : X) := wf.min {i | x ∈ U i} (hc x)
  have hm (x : X) : x ∈ U (r x) := wf.min_mem {i | x ∈ U i} (hc x)
  obtain ⟨m, hmo, cross⟩ := MonotonicallyNormalSpace.operator (X := X)
  let W (x : X) : ℕ → Set X := Nat.rec (U (r x)) fun _ G ↦ m x G ∩ G
  have hw (x : X) (n : ℕ) : IsOpen (W x n) ∧ x ∈ W x n := by
    induction n with
    | zero => exact ⟨ho _, hm _⟩
    | succ n h =>
      have e := hmo _ _ h.1 h.2
      exact ⟨e.1.inter h.1, e.2, h.2⟩
  have ha (x : X) : Antitone (W x) := antitone_nat_of_succ_le fun _ ↦ inter_subset_right
  have hr (x y : X) (h : y ∈ W x 0) : r y ≤ r x :=
    le_of_not_gt (wf.not_lt_min _ (show r x ∈ {i | y ∈ U i} from h))
  have hcross (x y z : X) (n k : ℕ) (hy : x ∈ W y (n + 1)) (hz : x ∈ W z (k + 1)) :
      y ∈ W z k ∨ z ∈ W y n :=
    cross _ _ (hw y n).1 (hw y n).2 _ _ (hw z k).1 (hw z k).2 ⟨x, hy.1, hz.1⟩
  have hcl (x : X) : closure (W x 1) ⊆ U (r x) := by
    intro y hy
    by_cases h : y = x
    · exact h.symm ▸ hm x
    have e := hmo y _ (isClosed_singleton (X := X) (x := x)).isOpen_compl h
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hy _ e.1 e.2
    exact (cross _ _ (ho _) (hm x) _ _ isClosed_singleton.isOpen_compl h
      ⟨z, hz'.1, hz⟩).resolve_left (fun hn ↦ hn rfl)
  have step (j : ℕ) (f : RankAt (ι := ι) W j) : ∃ F : Pieces U, ∀ x, ∃ n i, ∀ y,
      (∀ k, y ∉ F.val k) → x ∈ W y n → f.val y ≤ i := by
    let Y (x : X) (n : ℕ) := W x (j + n)
    have yo (x : X) (n : ℕ) : IsOpen (Y x n) ∧ x ∈ Y x n := hw x _
    have ya (x : X) : Antitone (Y x) := fun _ _ h ↦ ha x (Nat.add_le_add_left h _)
    have yc (x y z : X) (n k : ℕ) (hy : x ∈ Y y (n + 1)) (hz : x ∈ Y z (k + 1)) :
        y ∈ Y z k ∨ z ∈ Y y n := hcross x y z (j + n) (j + k) hy hz
    have hs := select_support Y f.val r U he yo ya f.property yc
      (fun x ↦ ha x (Nat.zero_le _)) (fun x ↦ (closure_mono
        (ha x (by omega : 1 ≤ j + 1))).trans (hcl x)) ih
    obtain ⟨F, hF, hb⟩ := close_supports Y f.val U yo ya f.property yc hs
    refine ⟨⟨F, hF⟩, fun x ↦ ?_⟩
    obtain ⟨n, i, hi⟩ := hb x
    exact ⟨j + n, i, hi⟩
  obtain ⟨F, R, hR, hcov, hb⟩ := residual U ho W r ha hcross hr step
  obtain ⟨G, hg⟩ := shrink_remainder U ho he ih W r ha hcross hr hw hm R hR hb
  let T : ℕ → Pieces U := fun n ↦ Nat.casesOn n G F
  apply shrink_countable U ho (fun n ↦ (T n).val) (fun n i ↦ ((T n).property i).1)
    (fun n i ↦ ((T n).property i).2)
  intro x
  by_cases h : x ∈ R
  · exact ⟨0, hg x h⟩
  obtain ⟨n, i, hi⟩ := hcov x h
  exact ⟨n + 1, i, hi⟩

private theorem indexed (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ V : ι → Set X, (∀ i, IsOpen (V i) ∧ closure (V i) ⊆ U i) ∧ ∀ x, ∃ i, x ∈ V i := by
  classical
  have : CollectionwiseNormalSpace X := collectionwise_of_monotoneNormal
  suffices aux : ∀ κ : Cardinal.{u}, ∀ I : Type u, #I = κ → ∀ A : I → Set X,
      (∀ i, IsOpen (A i)) → (∀ x, ∃ i, x ∈ A i) →
      ∃ V : I → Set X, (∀ i, IsOpen (V i) ∧ closure (V i) ⊆ A i) ∧ ∀ x, ∃ i, x ∈ V i from
    aux _ _ rfl U ho hc
  intro κ
  induction κ using (wellFounded_lt (α := Cardinal.{u})).induction with
  | h κ ih =>
    intro I he A ha hcov
    subst κ
    cases finite_or_infinite I with
    | inl hfin =>
      obtain ⟨V, hv, hvo, hvs⟩ := exists_iUnion_eq_closure_subset ha
        (locallyFinite_of_finite A).point_finite (iUnion_eq_univ_iff.mpr hcov)
      exact ⟨V, fun i ↦ ⟨hvo i, hvs i⟩, iUnion_eq_univ_iff.mp hv⟩
    | inr hinf =>
      obtain ⟨ord, wf, he⟩ := exists_ord_eq_type_lt I
      apply infinite_cover A ha hcov he
      intro J hJ C hC h
      rcases C.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
      · exact ⟨fun _ ↦ ∅, fun _ ↦ ⟨isClosed_empty, empty_subset _⟩, fun _ h ↦ h.elim⟩
      obtain ⟨j, hj, _⟩ := h x hx
      have h' (y : X) : ∃ i : J, y ∈ A i ∪ Cᶜ := by
        by_cases hy : y ∈ C
        · obtain ⟨i, hi, hi'⟩ := h y hy
          exact ⟨⟨i, hi⟩, .inl hi'⟩
        exact ⟨⟨j, hj⟩, .inr hy⟩
      obtain ⟨V, hv, hvc⟩ := ih _ hJ J rfl (fun i ↦ A i ∪ Cᶜ)
        (fun i ↦ (ha _).union hC.isOpen_compl) h'
      refine ⟨fun i ↦ if hi : i ∈ J then C ∩ closure (V ⟨i, hi⟩) else ∅, fun i ↦ ?_, ?_⟩
      · dsimp only
        split
        · exact ⟨hC.inter isClosed_closure, fun y hy ↦
            ((hv _).2 hy.2).resolve_right (fun hn ↦ hn hy.1)⟩
        exact ⟨isClosed_empty, empty_subset _⟩
      intro y hy
      obtain ⟨i, hi⟩ := hvc y
      exact ⟨i, by simp only [dite_eq_left i.property]; exact ⟨hy, subset_closure hi⟩⟩

/-- Every monotonically normal space has the shrinking property. -/
theorem shrinking : ShrinkingSpace X := by
  classical
  constructor
  intro U ho hc
  obtain ⟨V, hv, hcov⟩ := indexed (fun i : U ↦ i.val) (fun i ↦ ho _ i.property)
    (fun x ↦ by
      obtain ⟨u, hu, h⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃₀ U)
      exact ⟨⟨u, hu⟩, h⟩)
  refine ⟨fun u ↦ if h : u ∈ U then V ⟨u, h⟩ else ∅, fun u hu ↦ ?_, fun x ↦ ?_⟩
  · simp only [dite_eq_left hu]
    exact hv _
  obtain ⟨i, hi⟩ := hcov x
  exact ⟨i, i.property, by simp only [dite_eq_left i.property]; exact hi⟩

end TopologyByExample.MonotoneCover

end
end _Consolidated_016

-- Source: TopologyByExample.Theorems.PiNagami
section _Consolidated_017

/-!
# The Michael–Nagami theorem

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.Nagami

variable {X : Type*} [TopologicalSpace X]

private theorem partial_cover [CollectionwiseNormalSpace X] (V : Set (Set X))
    (ho : ∀ v ∈ V, IsOpen v) (hc : ⋃₀ V = univ)
    (hf : ∀ x, {v : V | x ∈ (v : Set X)}.Finite) (n : ℕ) :
    ∃ W : Set (Set X), (∀ w ∈ W, IsOpen w) ∧ LocallyFinite (fun w : W ↦ (w : Set X)) ∧
      (∀ w ∈ W, ∃ v ∈ V, w ⊆ v) ∧
      ∀ x, {v : V | x ∈ (v : Set X)}.ncard ≤ n → x ∈ ⋃₀ W := by
  classical
  let M (x : X) := {v : V | x ∈ (v : Set X)}
  have hm (x : X) : (M x).Nonempty := by
    obtain ⟨v, hv, hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ x)
    exact ⟨⟨v, hv⟩, hx⟩
  induction n with
  | zero =>
    exact ⟨∅, by simp, locallyFinite_of_finite _, by simp,
      fun x h ↦ ((ncard_pos (hf x)).mpr (hm x) |>.not_ge h).elim⟩
  | succ n ih =>
    obtain ⟨W, hw, hl, hr, hwc⟩ := ih
    let I := {s : Set V // s.Finite ∧ s.ncard = n + 1}
    let F (s : I) := {x | x ∉ ⋃₀ W ∧ M x ⊆ s.val}
    have key (x : X) (hx : x ∉ ⋃₀ W) (s : I) (h : M x ⊆ s.val) : M x = s.val :=
      eq_of_subset_of_ncard_le h (s.property.2.le.trans
        (Nat.succ_le_of_lt (lt_of_not_ge fun h ↦ hx (hwc x h)))) s.property.1
    have hclosed (s : I) : IsClosed (F s) := by
      have he : F s = (⋃₀ W)ᶜ ∩ ⋂ v ∈ s.valᶜ, (v : Set X)ᶜ := by
        ext x
        simp only [F, mem_ofPred_eq, mem_inter_iff, mem_compl_iff, mem_iInter]
        exact and_congr_right fun _ ↦ ⟨fun h v hv hvx ↦ hv (h hvx),
          fun h v hv ↦ of_not_not fun hn ↦ h v hn hv⟩
      rw [he]
      exact (isOpen_sUnion hw).isClosed_compl.inter
        (isClosed_biInter fun v _ ↦ (ho _ v.property).isClosed_compl)
    have hd : IsDiscreteFamily F := by
      intro x
      by_cases hx : x ∈ ⋃₀ W
      · exact ⟨_, isOpen_sUnion hw, hx, fun _ _ ⟨_, hy, hf'⟩ _ ↦ (hf'.1 hy).elim⟩
      refine ⟨⋂ v ∈ M x, (v : Set X), (hf x).isOpen_biInter (fun v _ ↦ ho _ v.property),
        mem_iInter₂.mpr fun _ h ↦ h, ?_⟩
      have aux (s : I) (h : ((⋂ v ∈ M x, (v : Set X)) ∩ F s).Nonempty) : M x = s.val := by
        obtain ⟨y, hy, hys⟩ := h
        exact key x hx s fun v hv ↦ hys.2 (mem_iInter₂.mp hy v hv)
      exact fun a b ha hb ↦ Subtype.ext ((aux a ha).symm.trans (aux b hb))
    have hn (s : I) : s.val.Nonempty :=
      (ncard_pos s.property.1).mp (s.property.2.symm ▸ Nat.succ_pos n)
    choose a ha using hn
    obtain ⟨G, hg, hgv, hfg, hlf⟩ := SatD.exists_locallyFinite_expansion
      (fun s ↦ (a s : Set X)) F (fun s ↦ ho _ (a s).property) hclosed
      (fun s x h ↦ show a s ∈ M x from (key x h.1 s h.2).symm ▸ ha s) hd
    let D := Sum.elim (fun w : W ↦ (w : Set X)) G
    refine ⟨range D, forall_mem_range.mpr (Sum.forall.mpr ⟨fun w ↦ hw _ w.property, hg⟩),
      (hl.sumElim hlf).on_range, forall_mem_range.mpr (Sum.forall.mpr
        ⟨fun w ↦ hr _ w.property, fun i ↦ ⟨_, (a i).property, hgv i⟩⟩), ?_⟩
    intro x h
    by_cases hx : x ∈ ⋃₀ W
    · obtain ⟨w, hw', hxw⟩ := mem_sUnion.mp hx
      exact mem_sUnion.mpr ⟨_, mem_range_self (Sum.inl (⟨w, hw'⟩ : W)), hxw⟩
    let s : I := ⟨M x, hf x, le_antisymm h (Nat.succ_le_of_lt
      (lt_of_not_ge fun h' ↦ hx (hwc x h')))⟩
    exact mem_sUnion.mpr ⟨_, mem_range_self (Sum.inr s), hfg s ⟨hx, subset_rfl⟩⟩

/-- The Michael–Nagami paracompactness criterion. -/
theorem paracompact [MetacompactSpace X] [CollectionwiseNormalSpace X] [RegularSpace X] :
    ParacompactSpace X := by
  refine paracompactSpace_of_sigma_locallyFinite fun U ho hc ↦ ?_
  obtain ⟨V, hv, he, hf, hr⟩ := MetacompactSpace.pointFinite_refinement U ho hc
  choose W hw hl hwr hwc using partial_cover V hv he hf
  refine ⟨W, hw, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨_, hwc _ x le_rfl⟩, hl, ?_⟩
  intro n w h
  obtain ⟨v, hv', hwv⟩ := hwr n w h
  obtain ⟨u, hu, hvu⟩ := hr v hv'
  exact ⟨u, hu, hwv.trans hvu⟩

end TopologyByExample.Nagami

end
end _Consolidated_017

-- Source: TopologyByExample.Theorems.PiShrinking
section _Consolidated_018

/-!
# Shrinking covers by successive finite multiplicities

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.PiShrink

variable {X : Type*} [TopologicalSpace X] {U : Set (Set X)}

private def through (V : Set (Set X)) (x : X) := {v ∈ V | x ∈ v}

private theorem layer {V : Set (Set X)} (hv : OpenRefinement U V)
    {O : Set X} (ho : IsOpen O) (k : ℕ)
    (hp : ∀ x, (through V x).Finite → (through V x).ncard ≤ k → x ∈ O) :
    ∃ C : U → Set X, (∀ u, IsClosed (C u) ∧ C u ⊆ u.val) ∧ IsClosed (⋃ u, C u) ∧
      ∀ x, (through V x).Finite → (through V x).ncard ≤ k + 1 → x ∈ O ∪ ⋃ u, C u := by
  classical
  let I := {s : Set (Set X) // s ⊆ V ∧ s.Finite ∧ s.ncard = k + 1}
  let F (s : I) := {x | x ∉ O ∧ through V x ⊆ s.val}
  have key (s : I) (x : X) (h : x ∈ F s) : through V x = s.val :=
    eq_of_subset_of_ncard_le h.2 (s.property.2.2.le.trans (Nat.succ_le_of_lt
      (lt_of_not_ge fun he ↦ h.1 (hp x (s.property.2.1.subset h.2) he)))) s.property.2.1
  have hc (s : I) : IsClosed (F s) := by
    have he : F s = Oᶜ ∩ ⋂ v ∈ V \ s.val, vᶜ := by
      ext x
      simp only [F, mem_ofPred_eq, mem_inter_iff, mem_compl_iff, mem_iInter]
      exact and_congr_right fun _ ↦ ⟨fun h v hv' hvx ↦ hv'.2 (h ⟨hv'.1, hvx⟩),
        fun h v hv' ↦ of_not_not fun hn ↦ h v ⟨hv'.1, hn⟩ hv'.2⟩
    rw [he]
    exact ho.isClosed_compl.inter (isClosed_biInter fun v h ↦ (hv.isOpen v h.1).isClosed_compl)
  have hd : IsDiscreteFamily F := by
    intro x
    by_cases hx : x ∈ O
    · exact ⟨_, ho, hx, fun _ _ ⟨_, hy, hf⟩ _ ↦ (hf.1 hy).elim⟩
    have h : ∃ t ⊆ through V x, t.Finite ∧ k + 1 ≤ t.ncard := by
      rcases (through V x).finite_or_infinite with hf | hi
      · exact ⟨_, subset_rfl, hf, Nat.succ_le_of_lt (lt_of_not_ge fun h ↦ hx (hp x hf h))⟩
      obtain ⟨t, ht, hf, he⟩ := hi.exists_subset_ncard_eq (k + 1)
      exact ⟨t, ht, hf, he.ge⟩
    obtain ⟨t, ht, hf, he⟩ := h
    refine ⟨⋂₀ t, (hf.isOpen_sInter fun v h ↦ hv.isOpen v (ht h).1),
      mem_sInter.mpr fun _ h ↦ (ht h).2, ?_⟩
    have aux (s : I) (h : ((⋂₀ t) ∩ F s).Nonempty) :
        t = s.val := by
      obtain ⟨y, hy, hys⟩ := h
      exact eq_of_subset_of_ncard_le
        (fun v h ↦ hys.2 ⟨(ht h).1, mem_sInter.mp hy v h⟩)
        (s.property.2.2.le.trans he) s.property.2.1
    exact fun a b ha hb ↦ Subtype.ext ((aux a ha).symm.trans (aux b hb))
  have pick (s : I) : ∃ u : U, F s ⊆ u.val := by
    obtain ⟨v, hv'⟩ := (ncard_pos s.property.2.1).mp
      (s.property.2.2.symm ▸ Nat.succ_pos k)
    obtain ⟨u, hu, hvu⟩ := hv.refines v (s.property.1 hv')
    exact ⟨⟨u, hu⟩, fun x hx ↦ hvu (show v ∈ through V x from (key s x hx).symm ▸ hv').2⟩
  choose a ha using pick
  let C (u : U) := ⋃ s : {s // a s = u}, F s
  have he : ⋃ u, C u = ⋃ s, F s := by
    apply Subset.antisymm
    · exact iUnion_subset fun _ ↦ iUnion_subset fun s ↦ subset_iUnion F s.val
    exact iUnion_subset fun s ↦ (subset_iUnion (fun t : {t // a t = a s} ↦ F t) ⟨s, rfl⟩).trans
      (subset_iUnion C (a s))
  refine ⟨C, fun u ↦ ⟨(hd.locallyFinite.comp_injective
    (Subtype.val_injective (p := fun s ↦ a s = u))).isClosed_iUnion (fun s ↦ hc s),
    iUnion_subset fun s ↦ (ha s.val).trans (congrArg Subtype.val s.property).le⟩,
    he.symm ▸ hd.locallyFinite.isClosed_iUnion hc, ?_⟩
  intro x hf hn
  by_cases hx : x ∈ O
  · exact Or.inl hx
  rw [he]
  let s : I := ⟨through V x, fun _ h ↦ h.1, hf, le_antisymm hn
    (Nat.succ_le_of_lt (lt_of_not_ge fun h ↦ hx (hp x hf h)))⟩
  exact Or.inr (mem_iUnion.mpr ⟨s, hx, subset_rfl⟩)

private def Done (V : ℕ → Set (Set X)) (k : ℕ) (O : Set X) :=
  IsOpen O ∧ ∀ n x, (through (V n) x).Finite → (through (V n) x).ncard + n ≤ k → x ∈ O

private theorem advance [NormalSpace X] (hu : ∀ u ∈ U, IsOpen u)
    {V : ℕ → Set (Set X)} (hv : ∀ n, OpenRefinement U (V n)) (k : ℕ)
    (O : {O // Done V k O}) :
    ∃ W : U → Set X, (∀ u, IsOpen (W u) ∧ closure (W u) ⊆ u.val) ∧
      Done V (k + 1) (O.val ∪ ⋃ u, W u) := by
  classical
  have hl (i : Fin (k + 1)) := layer (hv i) O.property.1 (k - i.val)
    (fun x hf h ↦ O.property.2 i x hf (by omega))
  choose C hc _ hcov using hl
  have expand (u : U) : ∃ W, IsOpen W ∧ (⋃ i, C i u) ⊆ W ∧ closure W ⊆ u.val :=
    normal_exists_closure_subset (isClosed_iUnion_of_finite fun i ↦ (hc i u).1)
      (hu _ u.property) (iUnion_subset fun i ↦ (hc i u).2)
  choose W hw hcw hwu using expand
  refine ⟨W, fun u ↦ ⟨hw u, hwu u⟩, O.property.1.union (isOpen_iUnion hw), ?_⟩
  intro n x hf h
  have hp : 0 < (through (V n) x).ncard := by
    obtain ⟨v, h1, h2⟩ := mem_sUnion.mp ((hv n).cover.symm ▸ mem_univ x)
    exact (ncard_pos hf).mpr ⟨v, h1, h2⟩
  let i : Fin (k + 1) := ⟨n, by omega⟩
  rcases hcov i x hf (by change (through (V n) x).ncard ≤ k - n + 1; omega) with hx | hx
  · exact Or.inl hx
  obtain ⟨u, hux⟩ := mem_iUnion.mp hx
  exact Or.inr (mem_iUnion.mpr ⟨u, hcw u (mem_iUnion.mpr ⟨i, hux⟩)⟩)

private theorem assemble (O : ℕ → Set X) (W : ℕ → U → Set X)
    (he : O 0 = ∅) (hs : ∀ n, O (n + 1) = O n ∪ ⋃ u, W n u)
    (ho : ∀ n, IsOpen (O n)) (hc : ∀ x, ∃ n, x ∈ O n)
    (hw : ∀ n u, closure (W n u) ⊆ u.val) :
    ∃ F : Set X → Set X, (∀ u ∈ U, IsClosed (F u) ∧ F u ⊆ u) ∧ ∀ x, ∃ u ∈ U, x ∈ F u := by
  classical
  let A (u : U) (n : ℕ) := closure (W n u) \ O n
  have hm : Monotone O := monotone_nat_of_le_succ fun n ↦ by
    rw [hs]; exact subset_union_left
  have hl (u : U) : LocallyFinite (A u) := by
    intro x
    obtain ⟨n, hx⟩ := hc x
    refine ⟨_, (ho n).mem_nhds hx, (finite_Iio n).subset ?_⟩
    rintro m ⟨y, hy, hyn⟩
    exact lt_of_not_ge fun h ↦ hy.2 (hm h hyn)
  let F (u : Set X) := if h : u ∈ U then ⋃ n, A ⟨u, h⟩ n else ∅
  refine ⟨F, fun u hu ↦ ?_, fun x ↦ ?_⟩
  · simp only [F, dite_eq_left hu]
    exact ⟨(hl _).isClosed_iUnion fun n ↦ isClosed_closure.sdiff (ho n),
      iUnion_subset fun n ↦ sdiff_subset.trans (hw n _)⟩
  obtain ⟨n, hx⟩ := hc x
  induction n with
  | zero => simp [he] at hx
  | succ n ih =>
    by_cases hn : x ∈ O n
    · exact ih hn
    rw [hs] at hx
    obtain ⟨u, hux⟩ := mem_iUnion.mp (hx.resolve_left hn)
    refine ⟨_, u.property, ?_⟩
    simp only [F, dite_eq_left u.property]
    exact mem_iUnion.mpr ⟨n, subset_closure hux, hn⟩

/-- Normal submetacompact spaces admit shrinkings of arbitrary open covers. -/
theorem shrinking [SubmetacompactSpace X] [NormalSpace X] : ShrinkingSpace X := by
  classical
  refine SatV2.shrinkingSpace_of_closed fun U hu he ↦ ?_
  obtain ⟨V, hv, hf⟩ := CoverRefinable.refineCover (P := fun V ↦
    ∀ x, ∃ n, {v ∈ V n | x ∈ v}.Finite) U hu he
  have base : Done V 0 ∅ := by
    refine ⟨isOpen_empty, fun n x h hn ↦ ?_⟩
    obtain ⟨v, h1, h2⟩ := mem_sUnion.mp ((hv n).cover.symm ▸ mem_univ x)
    have := (ncard_pos h).mpr ⟨v, h1, h2⟩
    omega
  choose W hw hd using advance hu hv
  let O : (n : ℕ) → {s // Done V n s} := Nat.rec ⟨∅, base⟩ fun n s ↦
    ⟨s.val ∪ ⋃ u, W n s u, hd n s⟩
  refine assemble (fun n ↦ (O n).val) (fun n ↦ W n (O n)) rfl (fun _ ↦ rfl)
    (fun n ↦ (O n).property.1) ?_ (fun n u ↦ (hw n (O n) u).2)
  intro x
  obtain ⟨n, hn⟩ := hf x
  exact ⟨_, (O _).property.2 n x hn le_rfl⟩

end TopologyByExample.PiShrink

end
end _Consolidated_018

-- Source: TopologyByExample.Theorems.PiStar
section _Consolidated_019

/-!
# Star-countable refinements from compact neighbourhoods

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Shrinking the complements gives open expansions with no common closure point. -/
theorem countably_paracompact_of_shrinking [h : ShrinkingSpace X] :
    CountablyParacompactSpace X := by
  apply countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty
  intro F hc _ he
  have cov : ⋃₀ range (fun n ↦ (F n)ᶜ) = univ := by
    rw [sUnion_range, ← compl_iInter, he, compl_empty]
  obtain ⟨W, hw, hx⟩ := h.shrink _ (forall_mem_range.mpr fun n ↦ (hc n).isOpen_compl) cov
  refine ⟨fun n ↦ (closure (W (F n)ᶜ))ᶜ, fun n ↦ isClosed_closure.isOpen_compl,
    fun n x hxn hn ↦ (hw _ (mem_range_self n)).2 hn hxn, ?_⟩
  apply eq_empty_of_forall_notMem
  intro x hm
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hx x
  exact (closure_minimal (compl_subset_compl.mpr subset_closure)
    (hw _ (mem_range_self n)).1.isClosed_compl (mem_iInter.mp hm n)) hn

namespace CompactHausdorff

variable [WeaklyLocallyCompactSpace X] [ParaLindelofSpace X]

private theorem star_cover :
    ∃ V : Set (Set X), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
      (∀ v ∈ V, ∃ K, IsCompact K ∧ v ⊆ K) ∧
      ∀ i : V, {j : V | (i.val ∩ j.val).Nonempty}.Countable := by
  choose K hk hx using (exists_compact_mem_nhds (X := X))
  have cov : ⋃₀ range (fun x ↦ interior (K x)) = univ :=
    eq_univ_of_forall fun x ↦ mem_sUnion.mpr
      ⟨_, mem_range_self x, mem_interior_iff_mem_nhds.mpr (hx x)⟩
  obtain ⟨V, hv, hp⟩ := CoverRefinable.refineCover (self := ‹ParaLindelofSpace X›) _
    (forall_mem_range.mpr fun _ ↦ isOpen_interior) cov
  choose W hw hm using hp
  have step (v : Set X) (h : v ∈ V 0) : ∃ L, IsCompact L ∧ v ⊆ L := by
    obtain ⟨_, ⟨x, rfl⟩, hs⟩ := (hv 0).refines v h
    exact ⟨K x, hk x, hs.trans interior_subset⟩
  refine ⟨V 0, (hv 0).isOpen, (hv 0).cover, step, fun i ↦ ?_⟩
  obtain ⟨L, hl, hs⟩ := step i i.property
  obtain ⟨t, -, ht⟩ := hl.elim_nhds_subcover W fun x _ ↦ hw x
  have hc := t.countable_toSet.biUnion fun x _ ↦ hm x
  refine (Set.Countable.preimage hc (Subtype.val_injective (p := fun s ↦ s ∈ V 0))).mono ?_
  rintro j ⟨y, hy, hyj⟩
  obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.mp (ht (hs hy))
  exact mem_iUnion₂.mpr ⟨z, hz, j.property, y, hyj, hyz⟩

/-- The chain component of a cover member is clopen and covered by countably many compacts. -/
theorem lindelof_of_para_connected [PreconnectedSpace X] : LindelofSpace X := by
  cases isEmpty_or_nonempty X with
  | inl h => infer_instance
  | inr h =>
    obtain ⟨V, ho, hc, hk, hn⟩ := star_cover (X := X)
    let U (v : V) := v.val
    have mem (x : X) : ∃ i, x ∈ U i := by
      obtain ⟨v, hv, hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ x)
      exact ⟨⟨v, hv⟩, hx⟩
    obtain ⟨x⟩ := h
    obtain ⟨i, hi⟩ := mem x
    let S := ⋃ n, {j | StarChain U n i j}
    have hs : S.Countable := countable_iUnion fun n ↦ countable_starChain hn n i
    let C := ⋃ j ∈ S, U j
    have hco : IsOpen C := isOpen_biUnion fun j _ ↦ ho _ j.property
    have hcl : IsClosed C := by
      rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
      intro y hy
      obtain ⟨j, hj⟩ := mem y
      refine mem_of_superset ((ho _ j.property).mem_nhds hj) ?_
      intro z hz hzc
      obtain ⟨k, hks, hkz⟩ := mem_iUnion₂.mp hzc
      obtain ⟨n, hn⟩ := mem_iUnion.mp hks
      exact hy (mem_iUnion₂.mpr ⟨j, mem_iUnion.mpr ⟨n+1, k, hn, z, hkz, hz⟩, hj⟩)
    have he := (show IsClopen C from ⟨hcl, hco⟩).eq_univ
      ⟨x, mem_iUnion₂.mpr ⟨i, mem_iUnion.mpr ⟨0, rfl⟩, hi⟩⟩
    choose K hK hsub using fun j : V ↦ hk _ j.property
    have := hs.to_subtype
    have eq : ⋃ j : S, K j.val = univ := eq_univ_of_forall fun y ↦ by
      obtain ⟨j, hj, hy⟩ := mem_iUnion₂.mp (he.symm ▸ mem_univ y : y ∈ C)
      exact mem_iUnion.mpr ⟨⟨j, hj⟩, hsub j hy⟩
    exact ⟨eq ▸ isLindelof_iUnion_isCompact (fun j : S ↦ hK j.val)⟩

/-- In a regular space each cover member above has compact closure. -/
theorem strong_of_para_regular [RegularSpace X] : StronglyParacompactSpace X := by
  obtain ⟨V, ho, hc, hk, hn⟩ := star_cover (X := X)
  have : ParacompactSpace X := paracompactSpace_of_starCountable_compactClosure
    (U := fun v : V ↦ v.val) (fun v ↦ ho _ v.property) (fun v ↦ by
      obtain ⟨_, hK, hs⟩ := hk _ v.property
      exact hK.closure_of_subset hs) (by simpa only [sUnion_eq_iUnion] using hc) hn
  exact strong_of_paracompact

end CompactHausdorff

end TopologyByExample

end
end _Consolidated_019

-- Source: TopologyByExample.Theorems.PiUltra
section _Consolidated_020

/-!
# Local π-bases and disjoint open refinements

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter SeparationQuotient

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Apply the countable tightness bound on π-character to the Kolmogorov quotient. -/
theorem pi_of_compact_r1 [R1Space X] [CompactSpace X] [CountablyTightSpace X] :
    CountablePiCharacter X := by
  have : CompactSpace (SeparationQuotient X) :=
    Function.Surjective.compactSpace continuous_mk surjective_mk
  have : CountablyTightSpace (SeparationQuotient X) := by
    constructor
    intro A q hq
    obtain ⟨x, rfl⟩ := surjective_mk q
    obtain ⟨S, hs, hc, hx⟩ := CountablyTightSpace.out (mk ⁻¹' A) x
      (by rw [← preimage_mk_closure]; exact hq)
    exact ⟨mk '' S, image_subset_iff.mpr hs, hc.image _,
      image_closure_subset_closure_image continuous_mk (mem_image_of_mem _ hx)⟩
  constructor
  intro x
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ :=
    Sapirovskii.exists_countable_isLocalPiBase_of_countablyTightSpace (mk x)
  refine ⟨Set.preimage mk '' B, ⟨?_, ?_⟩, hc.image _⟩
  · rintro _ ⟨V, hv, rfl⟩
    exact ⟨(ho V hv).1.preimage continuous_mk, (ho V hv).2.preimage surjective_mk⟩
  · intro U hu hx
    obtain ⟨V, hv, hs⟩ := hr _ (isOpenMap_mk _ hu) (mem_image_of_mem _ hx)
    exact ⟨_, mem_image_of_mem _ hv, (preimage_mono hs).trans (preimage_image_mk_open hu).subset⟩

/-- In paracompact scattered Hausdorff spaces disjoint closed sets have a clopen separator. -/
theorem ultra_of_scattered [T2Space X] [ParacompactSpace X] [ScatteredSpace X] :
    UltranormalSpace X := by
  refine ⟨fun A B ha hb hd ↦ ?_⟩
  obtain ⟨U, hu, hs, he⟩ :=
    exists_isClopen_separator_of_normalSpace_of_paracompactSpace_of_scatteredSpace ha hb hd
  exact ⟨U, hu, hs, disjoint_left.mp he.symm⟩

/-- A locally finite clopen cover partitions the space into open sets of equal membership. -/
theorem ultraparacompact_of_ultranormal [ParacompactSpace X] [UltranormalSpace X] :
    UltraparacompactSpace X := by
  have : NormalSpace X := normal_of_ultranormal
  constructor
  intro U ho hc
  obtain ⟨ι, V, hv, hcov, hl, hs⟩ := ParacompactSpace.locallyFinite_refinement U
    (fun u ↦ u.val) (fun u ↦ ho _ u.property) (by simpa only [sUnion_eq_iUnion] using hc)
  obtain ⟨C, he, hclosed, hsub⟩ := exists_iUnion_eq_closed_subset hv hl.point_finite hcov
  choose W hw ha hb using fun i ↦ UltranormalSpace.out _ _ (hclosed i)
    (hv i).isClosed_compl (disjoint_compl_right.mono_left (hsub i))
  have hwv (i : ι) : W i ⊆ V i := by simpa using compl_subset_compl.mp (hb i)
  have hlf := hl.subset hwv
  let A (x : X) := {i | x ∈ W i}
  let D (x : X) := {y | A y = A x}
  refine ⟨fun _ ↦ range D, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨x, rfl⟩
    let J := {i | x ∉ W i}
    have hcl : IsClosed (⋃ i : J, W i) :=
      (hlf.comp_injective (Subtype.val_injective (p := fun i ↦ x ∉ W i))).isClosed_iUnion
        fun i ↦ (hw i).1
    have eq : D x = (⋂ i ∈ A x, W i) \ ⋃ i : J, W i := by
      ext z
      constructor
      · intro h
        change A z = A x at h
        refine ⟨mem_iInter₂.mpr fun i hi ↦ (show i ∈ A z by rwa [h]), ?_⟩
        intro hz
        obtain ⟨i, hi⟩ := mem_iUnion.mp hz
        exact i.property (show i.val ∈ A x by rw [← h]; exact hi)
      · rintro ⟨hp, hn⟩
        apply Set.ext
        intro i
        exact ⟨fun hi ↦ by_contra fun h ↦ hn (mem_iUnion.mpr ⟨⟨i, h⟩, hi⟩),
          fun h ↦ mem_iInter₂.mp hp i h⟩
    rw [eq]
    exact ((hlf.point_finite x).isOpen_biInter fun i _ ↦ (hw i).2).sdiff hcl
  · exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨D x, mem_range_self x, rfl⟩
  · rintro _ ⟨x, rfl⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (he.symm ▸ mem_univ x : x ∈ ⋃ i, C i)
    obtain ⟨u, hu⟩ := hs i
    exact ⟨u, u.property, fun y (hy : A y = A x) ↦ hu (hwv i (show i ∈ A y by
      rw [hy]; exact ha i hi))⟩
  · rintro x _ ⟨⟨y, rfl⟩, hxy⟩ _ ⟨⟨z, rfl⟩, hxz⟩
    exact Set.ext fun w ↦ (show A w = A y ↔ A w = A z by
      rw [← show A x = A y from hxy, ← show A x = A z from hxz])

private theorem ultra_metric {Y : Type*} [MetricSpace Y] [h : UltraparacompactSpace Y] :
    UltrametrizableSpace Y := by
  let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  have step (n : ℕ) : ∃ B : Y → Set Y, (∀ x, IsOpen (B x)) ∧ (∀ x, x ∈ B x) ∧
      (∀ x y, y ∈ B x → B y = B x) ∧ ∀ x y, y ∈ B x → dist y x < r n := by
    let U := range fun x : Y ↦ Metric.ball x (r n / 2)
    have hr : 0 < r n / 2 := by unfold r; positivity
    have ho : ∀ s ∈ U, IsOpen s := by rintro _ ⟨x, rfl⟩; exact Metric.isOpen_ball
    have hc : ⋃₀ U = univ := eq_univ_of_forall fun x ↦
      mem_sUnion.mpr ⟨_, mem_range_self x, Metric.mem_ball_self hr⟩
    obtain ⟨V, hv, hd⟩ := h.refineCover U ho hc
    choose B hb hx using fun x : Y ↦ mem_sUnion.mp
      (show x ∈ ⋃₀ V 0 by rw [(hv 0).cover]; trivial)
    refine ⟨B, fun x ↦ (hv 0).isOpen _ (hb x), hx,
      fun x y hy ↦ hd y ⟨hb y, hx y⟩ ⟨hb x, hy⟩, ?_⟩
    intro x y hy
    obtain ⟨_, ⟨z, rfl⟩, hs⟩ := (hv 0).refines _ (hb x)
    have ht := dist_triangle_right y x z
    linarith [Metric.mem_ball.mp (hs hy), Metric.mem_ball.mp (hs (hx x))]
  choose B ho hx he hs using step
  let f (x : Y) (n : ℕ) := (WithTopology.equiv (Set Y) ⊥).symm (B n x)
  have hf : Continuous f := by
    apply continuous_pi
    intro n
    apply continuous_iff_continuousAt.mpr
    intro x
    apply tendsto_const_nhds.congr'
    filter_upwards [(ho n x).mem_nhds (hx n x)] with y hy
    exact congrArg _ (he n x y hy).symm
  have hi : IsInducing f := by
    apply isInducing_iff_nhds.mpr
    intro x
    refine le_antisymm (tendsto_iff_comap.mp hf.continuousAt) ?_
    intro U hu
    obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp hu
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    have hop := (isOpen_discrete ({f x n} : Set _)).preimage
      (continuous_apply (A := fun _ : ℕ ↦ WithTopology (Set Y) ⊥) n)
    refine mem_comap.mpr ⟨_, hop.mem_nhds (show f x n = f x n from rfl), ?_⟩
    intro y hy
    have eq := (WithTopology.equiv (Set Y) ⊥).symm.injective (show f y n = f x n from hy)
    exact hsub (Metric.mem_ball.mpr ((hs n x y (eq ▸ hx n y)).trans hn))
  have : UltrametrizableSpace (ℕ → WithTopology (Set Y) ⊥) := ultrametrizable_nat_power
  exact UltrametrizableSpace.of_embedding hi.isEmbedding

/-- Disjoint refinements of small balls encode points by sequences of partition cells. -/
theorem ultrametrizable_of_ultraparacompact [MetrizableSpace X] [UltraparacompactSpace X] :
    UltrametrizableSpace X := by
  let := TopologicalSpace.metrizableSpaceMetric X
  exact ultra_metric

end TopologyByExample

end
end _Consolidated_020
