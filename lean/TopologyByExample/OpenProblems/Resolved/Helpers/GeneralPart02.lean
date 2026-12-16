/-
Copyright (c) 2026 Deklan Webster, Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman, Evgenii Pavlov
-/
module

public import Mathlib.Algebra.Group.MinimalAxioms
public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Order
import Mathlib.Tactic
public import Mathlib.Topology.Algebra.FilterBasis
public import Mathlib.Topology.Algebra.Group.Pointwise
public import Mathlib.Topology.Algebra.Group.Quotient
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.NhdsKer
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.MetricSpace.Closeds
public import Mathlib.Topology.Sequences
public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.OpenProblems.Resolved.Helpers.General
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.CompactAbelian.Bundle01
public import TopologyByExample.Theorems.Consolidated.General
public import TopologyByExample.Theorems.Consolidated.GeneralPart02
public import TopologyByExample.Theorems.Consolidated.GeneralPart03
public import TopologyByExample.Theorems.Connectedness.Bundle05
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.Polish.Bundle04
public import TopologyByExample.Theorems.General.Bundle12

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.GeneralPart02`

Consolidated from 24 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0311/Selection.lean
section _Consolidated_001

/-!
# Selection over a zero-dimensional Lindelöf space

For a family of nonempty closed subsets of a complete metric space, assume the set
of parameters whose fiber meets an open set is open. A locally constant approximate
selection is obtained by taking the first member of a countable clopen cover.
Making the approximations successively closer gives an exact continuous selection.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0311

variable {P M : Type} [TopologicalSpace P] [ZeroDimensionalSpace P] [LindelofSpace P]
  [MetricSpace M]

private theorem select_open (S : P → M → Prop) (hn : ∀ x, ∃ y, S x y)
    (ho : ∀ y, IsOpen {x | S x y}) : ∃ f, Continuous f ∧ ∀ x, S x (f x) := by
  classical
  choose g hg using hn
  cases isEmpty_or_nonempty P with
  | inl h => exact ⟨g, continuous_of_const (fun a => isEmptyElim a), hg⟩
  | inr h =>
    choose U hU hx hsub using fun x =>
      isTopologicalBasis_isClopen.mem_nhds_iff.mp ((ho (g x)).mem_nhds (hg x))
    obtain ⟨i, hi⟩ := isLindelof_univ.indexed_countable_subcover U
      (fun x => IsClopen.isOpen (hU x)) (fun x _ => mem_iUnion.mpr ⟨x, hx x⟩)
    have ex (x : P) : ∃ n, x ∈ U (i n) := mem_iUnion.mp (hi (mem_univ x))
    let k (x : P) := Nat.find (ex x)
    refine ⟨fun x => g (i (k x)), continuous_iff_continuousAt.mpr ?_, fun x =>
      hsub _ (Nat.find_spec (ex x))⟩
    intro x
    have hbefore : ∀ᶠ y in 𝓝 x, ∀ n ∈ Iio (k x), y ∉ U (i n) := by
      refine (eventually_all_finite (finite_Iio _)).mpr fun n hn' => ?_
      exact (IsClopen.isClosed (hU (i n))).isOpen_compl.mem_nhds (Nat.find_min (ex x) hn')
    have hnow : ∀ᶠ y in 𝓝 x, y ∈ U (i (k x)) :=
      (IsClopen.isOpen (hU _)).mem_nhds (Nat.find_spec (ex x))
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [hbefore, hnow] with y hy hy'
    have : k y = k x := (Nat.find_eq_iff (ex y)).mpr ⟨hy', hy⟩
    exact congrArg (fun j => g (i j)) this.symm

theorem selection [CompleteSpace M] (R : P → M → Prop) (hn : ∀ x, ∃ y, R x y)
    (hc : ∀ x, IsClosed {y | R x y})
    (ho : ∀ U : Set M, IsOpen U → IsOpen {x | ∃ y ∈ U, R x y}) :
    ∃ f, Continuous f ∧ ∀ x, R x (f x) := by
  let r (n : ℕ) := (1 / 2 : ℝ) ^ n
  have rp (n) : 0 < r n := by unfold r; positivity
  let A (n : ℕ) (x : P) (y : M) := ∃ z ∈ Metric.ball y (r n), R x z
  have ha (n) (y) : IsOpen {x | A n x y} := ho _ Metric.isOpen_ball
  let F (n) := {g : P → M // Continuous g ∧ ∀ x, A n x (g x)}
  obtain ⟨g, hg⟩ := select_open (A 0) (fun x => by
    obtain ⟨y, hy⟩ := hn x
    exact ⟨y, y, Metric.mem_ball_self (rp 0), hy⟩) (ha 0)
  have step (n) (f : F n) : ∃ g : F (n + 1), ∀ x, dist (f.val x) (g.val x) < r n := by
    obtain ⟨g', hg', h⟩ := select_open (fun x y => dist (y : M) (f.val x) < r n ∧ A (n+1) x y)
      (fun x => by
        obtain ⟨y, hy, hRy⟩ := f.property.2 x
        exact ⟨y, hy, y, Metric.mem_ball_self (rp _), hRy⟩)
      (fun y => (isOpen_lt (continuous_const.dist f.property.1) continuous_const).inter
        (ha _ y))
    exact ⟨⟨g', hg', fun x => (h x).2⟩, fun x => by rw [dist_comm]; exact (h x).1⟩
  choose next hnext using step
  let a : ∀ n, F n := Nat.rec (motive := F) ⟨g, hg⟩ next
  let u (n) := (a n).val
  have bound (x : P) (n : ℕ) : dist (u n x) (u (n+1) x) ≤ 1 * (1/2 : ℝ)^n := by
    rw [one_mul]
    exact (hnext n (a n) x).le
  have half : (1 / 2 : ℝ) < 1 := by norm_num
  choose f hf using fun x =>
    cauchySeq_tendsto_of_complete (cauchySeq_of_le_geometric _ _ half (bound x))
  have hr : Tendsto r atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) half
  have hu : TendstoUniformly u f atTop := by
    refine Metric.tendstoUniformly_iff.mpr fun ε hε => ?_
    filter_upwards [hr.eventually (gt_mem_nhds (half_pos hε))] with n hn' x
    rw [dist_comm]
    apply lt_of_le_of_lt (dist_le_of_le_geometric_of_tendsto _ _ half (bound x) (hf x) n)
    change r n < ε / 2 at hn'
    unfold r at hn'
    rw [one_mul, div_lt_iff₀ (by norm_num : (0 : ℝ) < 1 - 1 / 2)]
    linarith
  refine ⟨f, hu.continuous (Eventually.frequently (Eventually.of_forall fun n =>
    (a n).property.1)), fun x => ?_⟩
  change f x ∈ {y | R x y}
  rw [← (hc x).closure_eq, Metric.mem_closure_iff]
  intro ε hε
  obtain ⟨n, hn₁, hn₂⟩ := ((hr.eventually (gt_mem_nhds (half_pos hε))).and
    (Metric.tendstoUniformly_iff.mp hu _ (half_pos hε))).exists
  obtain ⟨z, hz, hR⟩ := (a n).property.2 x
  refine ⟨z, hR, lt_of_le_of_lt (dist_triangle _ (u n x) _) ?_⟩
  rw [dist_comm (u n x) z]
  exact (add_lt_add (hn₂ x) (lt_trans (Metric.mem_ball.mp hz) hn₁)).trans_eq (add_halves ε)

end TopologyByExample.OpenProblems.Solutions.TbeOp0311

end
end _Consolidated_001

-- Source: TbeOp0434/Tightness.lean
section _Consolidated_002

/-!
# Tightness via `κ`-closed sets

For an infinite cardinal `κ`, a set `A` in a topological space is `κ`-closed if it contains the
closure of each of its subsets of cardinality at most `κ`. The tightness of a space is at most
`κ` exactly when every `κ`-closed set is closed. We prove this characterization and two
permanence results: tightness does not increase under closed continuous maps whose fibres
behave well (in particular from a compact space onto its image with finite fibres), and finite
powers of a compact space have the same tightness bound.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0434

universe u v

variable {Z : Type u} [TopologicalSpace Z] {W : Type v} [TopologicalSpace W]

/-- A set is `κ`-closed if it contains the closure of each of its subsets of cardinality at
most `κ`. -/
def IsKClosed (κ : Cardinal.{u}) (A : Set Z) : Prop :=
  ∀ B ⊆ A, #B ≤ κ → closure B ⊆ A

/-- Every `κ`-closed subset of `Z` is closed. -/
def KClosedClosed (κ : Cardinal.{u}) (Z : Type u) [TopologicalSpace Z] : Prop :=
  ∀ A : Set Z, IsKClosed κ A → IsClosed A

/-- `topTightness Z ≤ κ` unfolds to the defining closure property at `κ`. -/
theorem topTightness_le_iff {κ : Cardinal.{u}} :
    topTightness Z ≤ κ ↔ ∀ (A : Set Z) (x : Z), x ∈ closure A →
      ∃ B ⊆ A, #B ≤ κ ∧ x ∈ closure B := by
  set S := {κ : Cardinal.{u} | ∀ (A : Set Z) (x : Z), x ∈ closure A →
    ∃ B ⊆ A, #B ≤ κ ∧ x ∈ closure B}
  have hS : S.Nonempty := ⟨#Z, fun A x hx => ⟨A, subset_rfl, mk_set_le A, hx⟩⟩
  constructor
  · intro hle A x hx
    obtain ⟨B, hBA, hB, hxB⟩ := csInf_mem hS A x hx
    exact ⟨B, hBA, hB.trans hle, hxB⟩
  · intro h
    exact csInf_le' h

/-- If the tightness is at most `κ`, then every `κ`-closed set is closed. -/
theorem kClosedClosed_of_topTightness_le {κ : Cardinal.{u}} (h : topTightness Z ≤ κ) :
    KClosedClosed κ Z := by
  intro A hA
  refine closure_subset_iff_isClosed.1 fun x hx => ?_
  obtain ⟨B, hBA, hB, hxB⟩ := topTightness_le_iff.1 h A x hx
  exact hA B hBA hB hxB

/-- For infinite `κ`, if every `κ`-closed set is closed then the tightness is at most `κ`. -/
theorem topTightness_le_of_kClosedClosed {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ)
    (h : KClosedClosed κ Z) : topTightness Z ≤ κ := by
  refine topTightness_le_iff.2 fun A x hx => ?_
  -- the union of the closures of the small subsets of `A`
  set A' : Set Z := ⋃ B ∈ {B : Set Z | B ⊆ A ∧ #B ≤ κ}, closure B with hA'
  have hAA' : A ⊆ A' := fun a ha =>
    mem_biUnion (x := {a}) ⟨singleton_subset_iff.2 ha, by simpa using one_le_aleph0.trans hκ⟩
      (subset_closure rfl)
  have hK : IsKClosed κ A' := by
    intro C hCA' hC
    have hc : ∀ c : C, ∃ B : Set Z, (B ⊆ A ∧ #B ≤ κ) ∧ (c : Z) ∈ closure B := fun c => by
      simpa [hA'] using hCA' c.property
    choose B hB hcB using hc
    have hU : #(⋃ c, B c) ≤ κ := by
      refine (mk_iUnion_le B).trans ?_
      calc #C * ⨆ c, #(B c) ≤ κ * κ := by
            gcongr
            exact ciSup_le' fun c => (hB c).2
        _ = κ := mul_eq_self hκ
    have hCU : C ⊆ closure (⋃ c, B c) := fun c hc =>
      closure_mono (subset_iUnion B ⟨c, hc⟩) (hcB ⟨c, hc⟩)
    have hUA : (⋃ c, B c) ⊆ A := iUnion_subset fun c => (hB c).1
    intro z hz
    have hz' : z ∈ closure (⋃ c, B c) := by
      simpa [closure_closure] using closure_mono hCU hz
    exact mem_biUnion (x := ⋃ c, B c) ⟨hUA, hU⟩ hz'
  have hx' : x ∈ A' := (h A' hK).closure_subset (closure_mono hAA' hx)
  obtain ⟨B, ⟨hBA, hB⟩, hxB⟩ := by simpa [hA'] using hx'
  exact ⟨B, hBA, hB, hxB⟩

/-- `κ`-closedness is preserved by preimages under continuous maps. -/
theorem IsKClosed.preimage {κ : Cardinal.{u}} {Z' : Type u} [TopologicalSpace Z'] {f : Z' → Z}
    (hf : Continuous f) {A : Set Z} (hA : IsKClosed κ A) : IsKClosed κ (f ⁻¹' A) := by
  intro B hB hBκ
  refine (closure_subset_preimage_closure_image hf).trans (preimage_mono ?_)
  exact hA _ (image_subset_iff.2 hB) (mk_image_le.trans hBκ)

/-- The intersection of a `κ`-closed set with a closed set is `κ`-closed. -/
theorem IsKClosed.inter_isClosed {κ : Cardinal.{u}} {A D : Set Z} (hA : IsKClosed κ A)
    (hD : IsClosed D) : IsKClosed κ (A ∩ D) := fun B hB hBκ =>
  subset_inter (hA B (hB.trans inter_subset_left) hBκ)
    (closure_minimal (hB.trans inter_subset_right) hD)

/-- **Closed maps do not raise tightness**, in the form needed here: if `p : Z → W` is a
continuous closed map from a regular space, every `κ`-closed subset of `W` is closed, and every
`κ`-closed subset of `Z` meets each fibre of `p` in a closed set, then every `κ`-closed subset of
`Z` is closed. -/
theorem kClosedClosed_of_isClosedMap {κ : Cardinal.{u}} {W : Type u} [TopologicalSpace W]
    [RegularSpace Z] {p : Z → W} (hp : Continuous p) (hpc : IsClosedMap p)
    (hW : KClosedClosed κ W) (hfib : ∀ A : Set Z, IsKClosed κ A → ∀ w, IsClosed (A ∩ p ⁻¹' {w})) :
    KClosedClosed κ Z := by
  intro A hA
  refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun z hz => ?_)
  have hFz : (A ∩ p ⁻¹' {p z})ᶜ ∈ 𝓝 z :=
    (hfib A hA (p z)).isOpen_compl.mem_nhds fun h => hz h.1
  obtain ⟨D, hDz, hDc, hDsub⟩ := exists_mem_nhds_isClosed_subset hFz
  have hE : IsClosed (p '' (A ∩ D)) := by
    refine hW _ fun B hB hBκ => ?_
    have hlift : ∀ b : B, ∃ a ∈ A ∩ D, p a = b := fun b => hB b.property
    choose a ha hpa using hlift
    have hrange : #(range a) ≤ κ := mk_range_le.trans (by simpa using hBκ)
    have hcl : closure (range a) ⊆ A ∩ D :=
      (hA.inter_isClosed hDc) _ (range_subset_iff.2 ha) hrange
    have hBsub : B ⊆ p '' closure (range a) := fun b hb =>
      ⟨a ⟨b, hb⟩, subset_closure (mem_range_self _), hpa ⟨b, hb⟩⟩
    exact (closure_minimal hBsub (hpc _ isClosed_closure)).trans (image_mono hcl)
  have hpz : p z ∉ p '' (A ∩ D) := by
    rintro ⟨a, ⟨haA, haD⟩, hpa⟩
    exact hDsub haD ⟨haA, hpa⟩
  have hnhds : D ∩ p ⁻¹' (p '' (A ∩ D))ᶜ ∈ 𝓝 z :=
    inter_mem hDz (hp.continuousAt.preimage_mem_nhds (hE.isOpen_compl.mem_nhds hpz))
  refine mem_of_superset hnhds fun a ha haA => ha.2 ⟨a, ⟨haA, ha.1⟩, rfl⟩

/-- The image of a compact space under a continuous map into a Hausdorff space meets each
`κ`-closed set in a closed set, provided the compact space has the `κ`-closed property. -/
theorem isClosed_image_preimage_of_kClosedClosed {κ : Cardinal.{u}} {X : Type u}
    [TopologicalSpace X] [CompactSpace X] [T2Space Z] {ι : X → Z} (hι : Continuous ι)
    (hX : KClosedClosed κ X) {A : Set Z} (hA : IsKClosed κ A) : IsClosed (ι '' (ι ⁻¹' A)) :=
  ((hX _ (hA.preimage hι)).isCompact.image hι).isClosed

/-- Finite powers of a compact Hausdorff space with the `κ`-closed property have it too. -/
theorem kClosedClosed_pi_fin {κ : Cardinal.{u}} {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hX : KClosedClosed κ X) :
    ∀ n : ℕ, KClosedClosed κ (Fin n → X)
  | 0 => fun A _ => (Set.subsingleton_of_subsingleton).isClosed
  | n + 1 => by
    refine kClosedClosed_of_isClosedMap (p := Fin.tail) (continuous_pi fun i => continuous_apply _)
      ((continuous_pi fun i => continuous_apply _).isClosedMap) (kClosedClosed_pi_fin hX n)
      fun A hA w => ?_
    have hc : Continuous fun x : X => (Fin.cons x w : Fin (n + 1) → X) :=
      continuous_pi fun i => by
        refine Fin.cases ?_ (fun j => ?_) i
        · simp only [Fin.cons_zero]
          exact continuous_id
        · simpa using continuous_const
    convert isClosed_image_preimage_of_kClosedClosed hc hX hA using 1
    ext v
    constructor
    · rintro ⟨hvA, hvw⟩
      refine ⟨v 0, ?_, ?_⟩
      · simp only [mem_preimage]
        convert hvA
        rw [← hvw]
        exact Fin.cons_self_tail v
      · rw [← show Fin.tail v = w from hvw]
        exact Fin.cons_self_tail v
    · rintro ⟨x, hx, rfl⟩
      exact ⟨hx, by simp⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0434

end
end _Consolidated_002

-- Source: TbeOp0508/Faces.lean
section _Consolidated_003

/-!
# Filling faces of a finite cube

A point on the upper surface has at least one coordinate equal to one. On the
face supported on a finite set of coordinates, the least of those coordinates
gives the cone parameter. The cone on the boundary is thus the face itself.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0508

variable {ι Y : Type} {s : Finset ι}

/-- The upper surface of the coordinate cube supported on `s`. -/
def face (s : Finset ι) : Set (ι → I) :=
  {x | (∀ i, i ∉ s → x i = 0) ∧ ∃ i ∈ s, x i = 1}

/-- The boundary of the upper surface inside its coordinate cube. -/
def rim (s : Finset ι) : Set (ι → I) :=
  {x | x ∈ face s ∧ ∃ i ∈ s, x i = 0}

private theorem isClosed_some_coord (s : Finset ι) (c : I) :
    IsClosed {x : ι → I | ∃ i ∈ s, x i = c} := by
  have he : {x : ι → I | ∃ i ∈ s, x i = c} = ⋃ i ∈ s, {x : ι → I | x i = c} := by
    ext x
    simp
  rw [he]
  exact isClosed_biUnion_finset fun i _ ↦ isClosed_eq (continuous_apply i) continuous_const

/-- The faces are closed. -/
theorem isClosed_face (s : Finset ι) : IsClosed (face s) := by
  rw [face, ofPred_and]
  refine IsClosed.inter ?_ (isClosed_some_coord s 1)
  change IsClosed {x : ι → I | ∀ i, i ∉ s → x i = 0}
  simp only [ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_apply i) continuous_const

/-- The boundaries are closed. -/
theorem isClosed_rim (s : Finset ι) : IsClosed (rim s) :=
  (isClosed_face s).inter (isClosed_some_coord s 0)

/-- An upper face of positive dimension has a nonempty boundary. -/
theorem rim_nonempty (hs : 2 ≤ s.card) : (rim s).Nonempty := by
  classical
  obtain ⟨i, hi, j, hj, hij⟩ := Finset.one_lt_card.mp hs
  refine ⟨fun k ↦ if i = k then 1 else 0, ⟨?_, i, hi, ite_eq_left rfl⟩, j, hj, ite_eq_right hij⟩
  exact fun k hk ↦ ite_eq_right (fun he : i = k ↦ hk (he ▸ hi))

private noncomputable def blend (t a : I) : I :=
  ⟨t.val + (1 - t.val) * a.val,
    add_nonneg t.property.1 (mul_nonneg (sub_nonneg.mpr t.property.2) a.property.1),
    by linarith [mul_le_mul_of_nonneg_left a.property.2 (sub_nonneg.mpr t.property.2)]⟩

private theorem blend_zero_left (a : I) : blend 0 a = a := by
  apply Subtype.ext
  change (0 : ℝ) + (1 - 0) * a.val = a.val
  ring

private theorem blend_one_right (t : I) : blend t 1 = 1 := by
  apply Subtype.ext
  change t.val + (1 - t.val) * 1 = 1
  ring

private theorem blend_zero_right (t : I) : blend t 0 = t := by
  apply Subtype.ext
  change t.val + (1 - t.val) * 0 = t.val
  ring

private theorem blend_ge (t a : I) : t ≤ blend t a :=
  le_add_of_nonneg_right (mul_nonneg (sub_nonneg.mpr t.property.2) a.property.1)

private theorem blend_inj {t a b : I} (ht : t ≠ 1) (h : blend t a = blend t b) : a = b := by
  have h' : t.val + (1 - t.val) * a.val = t.val + (1 - t.val) * b.val :=
    congrArg Subtype.val h
  have hn : 1 - t.val ≠ 0 := sub_ne_zero.mpr (fun he ↦ ht (Subtype.ext he.symm))
  exact Subtype.ext (mul_left_cancel₀ hn (add_left_cancel h'))

private theorem blend_preimage {t a : I} (h : t ≤ a) :
    ∃ b : I, blend t b = a := by
  by_cases ht : t = 1
  · have he : a = 1 := le_antisymm a.property.2 (ht ▸ h)
    exact ⟨1, (blend_one_right t).trans he.symm⟩
  have hn : 0 < 1 - t.val := sub_pos.mpr
    (lt_of_le_of_ne t.property.2 (fun he ↦ ht (Subtype.ext he)))
  refine ⟨⟨(a.val - t.val) / (1 - t.val), div_nonneg (sub_nonneg.mpr h) hn.le,
    (div_le_one hn).mpr (by linarith [a.property.2])⟩, ?_⟩
  apply Subtype.ext
  change t.val + (1 - t.val) * ((a.val - t.val) / (1 - t.val)) = a.val
  rw [mul_div_cancel₀ _ hn.ne', add_sub_cancel]

section Cone

variable [DecidableEq ι]

private noncomputable def cone (s : Finset ι) (u : I × ↥(rim s)) : ↥(face s) :=
  ⟨fun i ↦ if i ∈ s then blend u.1 (u.2.val i) else 0, by
    obtain ⟨i, hi, hx⟩ := u.2.property.1.2
    refine ⟨fun j hj ↦ ite_eq_right hj, i, hi, ?_⟩
    simp only [ite_eq_left hi, hx, blend_one_right]⟩

private theorem continuous_cone (s : Finset ι) : Continuous (cone s) := by
  apply Continuous.subtype_mk
  refine continuous_pi fun i ↦ ?_
  by_cases hi : i ∈ s
  · simp only [ite_eq_left hi, blend]
    have ht : Continuous fun u : I × ↥(rim s) ↦ u.1.val := continuous_fst.subtypeVal
    have ha : Continuous fun u : I × ↥(rim s) ↦ (u.2.val i).val :=
      ((continuous_apply i).comp continuous_snd.subtypeVal).subtypeVal
    exact (ht.add ((continuous_const.sub ht).mul ha)).subtype_mk _
  · simp only [ite_eq_right hi]
    exact continuous_const

private theorem cone_zero (x : ↥(rim s)) : (cone s (0, x)).val = x.val := by
  ext1 i
  by_cases hi : i ∈ s
  · exact (ite_eq_left hi).trans (blend_zero_left _)
  · exact (ite_eq_right hi).trans (x.property.1.1 i hi).symm

private theorem time_le {u v : I × ↥(rim s)} (h : cone s u = cone s v) : u.1 ≤ v.1 := by
  obtain ⟨i, hi, he⟩ := v.2.property.2
  have e := congrFun (congrArg Subtype.val h) i
  simp only [cone, ite_eq_left hi, he, blend_zero_right] at e
  exact (blend_ge _ _).trans_eq e

private theorem cone_fiber {t : I} {x y : ↥(rim s)} (h : cone s (t, x) = cone s (t, y))
    (ht : t ≠ 1) : x = y := by
  refine Subtype.ext (funext fun i ↦ ?_)
  by_cases hi : i ∈ s
  · have e := congrFun (congrArg Subtype.val h) i
    simp only [cone, ite_eq_left hi] at e
    exact blend_inj ht e
  · exact (x.property.1.1 i hi).trans (y.property.1.1 i hi).symm

private theorem cone_surj (hs : 2 ≤ s.card) : Function.Surjective (cone s) := by
  intro x
  obtain ⟨i, hi, hx⟩ := x.property.2
  obtain ⟨j, hj, hmin⟩ := s.exists_min_image x.val ⟨i, hi⟩
  let t := x.val j
  by_cases ht : t = 1
  · obtain ⟨y, hy⟩ := rim_nonempty hs
    refine ⟨(t, ⟨y, hy⟩), Subtype.ext (funext fun k ↦ ?_)⟩
    by_cases hk : k ∈ s
    · simp only [cone, ite_eq_left hk]
      have he : x.val k = 1 := le_antisymm (x.val k).property.2 (ht ▸ hmin k hk)
      rw [he]
      exact le_antisymm (blend t (y k)).property.2 (ht ▸ blend_ge t (y k))
    · exact (ite_eq_right hk).trans (x.property.1 k hk).symm
  have existsY (k : ι) : ∃ b : I, (k ∈ s → blend t b = x.val k) ∧ (k ∉ s → b = 0) := by
    by_cases hk : k ∈ s
    · obtain ⟨b, hb⟩ := blend_preimage (hmin k hk)
      exact ⟨b, fun _ ↦ hb, fun hn ↦ (hn hk).elim⟩
    · exact ⟨0, fun h ↦ (hk h).elim, fun _ ↦ rfl⟩
  choose y hy hy' using existsY
  have hr : y ∈ rim s :=
    ⟨⟨hy', i, hi, blend_inj ht ((hy i hi).trans (hx.trans (blend_one_right t).symm))⟩,
     j, hj, blend_inj ht ((hy j hj).trans (blend_zero_right t).symm)⟩
  refine ⟨(t, ⟨y, hr⟩), Subtype.ext (funext fun k ↦ ?_)⟩
  by_cases hk : k ∈ s
  · exact (ite_eq_left hk).trans (hy k hk)
  · exact (ite_eq_right hk).trans (x.property.1 k hk).symm

end Cone

/-- A contraction of the boundary map fills the whole face with the same control
on its values. -/
theorem extend_face [TopologicalSpace Y] (hs : 2 ≤ s.card) {f : (ι → I) → Y}
    {P : Y → Prop} (H : I × ↥(rim s) → Y) (hc : Continuous H)
    (h0 : ∀ x, H (0, x) = f x.val) (h1 : ∀ x y, H (1, x) = H (1, y))
    (hp : ∀ t x, P (H (t, x))) :
    ∃ g : (ι → I) → Y, ContinuousOn g (face s) ∧ EqOn g f (rim s) ∧
      ∀ x ∈ face s, P (g x) := by
  classical
  let : CompactSpace ↥(rim s) := isCompact_iff_compactSpace.mp (isClosed_rim s).isCompact
  have hq : IsQuotientMap (cone s) :=
    (continuous_cone s).isClosedMap.isQuotientMap (continuous_cone s) (cone_surj hs)
  let k := H ∘ Function.surjInv hq.surjective
  have hcomp : k ∘ cone s = H := by
    funext u
    suffices ∀ v, cone s v = cone s u → H v = H u from
      this _ (Function.surjInv_eq hq.surjective (cone s u))
    rintro ⟨t, x⟩ he
    obtain ⟨r, y⟩ := u
    have htr : t = r := le_antisymm (time_le he) (time_le he.symm)
    subst r
    by_cases ht : t = 1
    · subst t
      exact h1 x y
    · rw [cone_fiber he ht]
  have hk : Continuous k := hq.continuous_iff.mpr (hcomp.symm ▸ hc)
  let g := Function.extend Subtype.val k f
  have hg (x : ↥(face s)) : g x.val = k x := Subtype.val_injective.extend_apply k f x
  have he : (face s).domRestrict g = k := funext hg
  refine ⟨g, continuousOn_iff_continuous_domRestrict.mpr (he.symm ▸ hk), ?_, ?_⟩
  · intro x hx
    let y : ↥(rim s) := ⟨x, hx⟩
    exact (congrArg g (cone_zero y)).symm.trans
      ((hg _).trans ((congrFun hcomp (0, y)).trans (h0 y)))
  · intro x hx
    rw [hg ⟨x, hx⟩]
    exact hp _ _

end TopologyByExample.OpenProblems.Solutions.TbeOp0508

end
end _Consolidated_003

-- Source: TbeOp0508/Vietoris.lean
section _Consolidated_004

/-!
# Vietoris hyperspaces of compact Hausdorff spaces

Identifying closed and compact subsets identifies the catalogue's hyperspace with
the space of nonempty compact sets, carrying the Hausdorff metric in the metric case.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0508

/-- The Vietoris hyperspace of a compact Hausdorff space as nonempty compact sets. -/
noncomputable def vietoris (X : Type) [TopologicalSpace X] [T2Space X] [CompactSpace X] :
    VietorisHyperspace X ≃ₜ NonemptyCompacts X where
  toFun A := ⟨⟨A.val, A.property.1.isCompact⟩, A.property.2⟩
  invFun A := ⟨A, A.isCompact.isClosed, A.nonempty⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := by
    apply continuous_induced_rng.mpr
    apply continuous_generateFrom_iff.mpr
    rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
    · exact GenerateOpen.basic _ (.inl ⟨U, hU, rfl⟩)
    · exact GenerateOpen.basic _ (.inr ⟨U, hU, rfl⟩)
  continuous_invFun := by
    apply continuous_generateFrom_iff.mpr
    rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
    · exact NonemptyCompacts.isOpen_subsets_of_isOpen hU
    · exact NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hU

/-- Transfer the fixed-point property back along a homeomorphism. -/
theorem fixedPoint_of_homeomorph {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (h : HasFixedPointProperty Y) : HasFixedPointProperty X := by
  intro f hf
  obtain ⟨y, hy⟩ := h (e ∘ f ∘ e.symm) (e.continuous.comp (hf.comp e.symm.continuous))
  exact ⟨e.symm y, e.injective (hy.trans (e.apply_symm_apply y).symm)⟩

/-- Approximate fixed points suffice on a compact metric space. -/
theorem fixedPoint_of_approx {X : Type} [MetricSpace X] [CompactSpace X]
    {f : X → X} (hf : Continuous f) (h : ∀ ε : ℝ, 0 < ε → ∃ x, dist x (f x) ≤ ε) :
    ∃ x, f x = x := by
  obtain ⟨x, _⟩ := h 1 one_pos
  obtain ⟨y, _, hm⟩ := isCompact_univ.exists_isMinOn ⟨x, mem_univ _⟩
    (continuous_id.dist hf).continuousOn
  refine ⟨y, (dist_eq_zero.mp ?_).symm⟩
  by_contra hne
  have hp := lt_of_le_of_ne dist_nonneg (Ne.symm hne)
  obtain ⟨z, hz⟩ := h _ (half_pos hp)
  exact (not_le.mpr (half_lt_self hp)) ((hm (mem_univ z)).trans hz)

end TopologyByExample.OpenProblems.Solutions.TbeOp0508

end
end _Consolidated_004

-- Source: TbeOp0652/Ravsky.lean
section _Consolidated_005

/-!
# A regular paratopological group with no coarser Hausdorff group topology

We construct, after Ravsky's example, a regular Hausdorff paratopological group `RavskyGroup`
that admits no continuous injective homomorphism into a `T₁` topological group.

**The local group.** `Lamplighter` is the group of pairs `(f, k)` with `f : ℤ → ZMod 2` and
`k : ℤ`, multiplied by `(f, k) (g, l) = (f + g (· - k), k + l)`. Its *positive* elements are those
with `k ≥ 0` and `f` supported in `[0, k)`: they form a submonoid, and they are exactly the
products of the two generators `a = (0, 1)` and `b = (δ₀, 1)`. On positive elements, counting the
lamps that are on modulo three (`Lamplighter.bCount`, the number of letters `b` in the word) is
additive, while `(a b⁻¹)² = 1` and the counts of `a` and `b` are `0` and `1`.

**The group.** `RavskyGroup` is the product of `ZMod 3` (written multiplicatively) with the
eventually trivial sequences `ℕ → Lamplighter`. For `n : ℕ` the set `tail n` consists of the
elements whose coordinates are trivial below `n` and positive from `n` on, and whose `ZMod 3`
component is the sum of the counts of the coordinates. These sets form a decreasing sequence of
submonoids, and the translates `x * tail n` are a base of a topology.

**Properties.** Every element commutes with `tail k` for large `k`, so multiplication is jointly
continuous. If `g ∉ tail n`, then `g * tail k` misses `tail n` for large `k`, so each translate
of `tail n` is clopen and the space is regular; since the sets `tail n` meet in `{1}`, it is
Hausdorff. Finally, the central element `c = (1, 1)` is `(x y⁻¹)²` for some `x, y ∈ tail n`, for
every `n` (take `a` and `b` in coordinate `n`). A continuous homomorphism `f` into a topological
group therefore maps `c` into every neighbourhood of `1`; in a `T₁` group, `f c = 1`, so `f` is not
injective.

Ravsky's Example 4.1 (Mat. Stud. 16 (2001), p. 47) and its proof, and Guran's Problem 5 (Mat.
Stud. 10 (1998), p. 224), were read directly. The book of Arhangel'skii and Tkachenko was not read
directly: the wording of its Open Problem 2.4.2 was checked only through Tkachenko's 2019 report on
the book's problems and an earlier literature search made with OpenAI's Codex.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0652

/-! ### Tail topologies on groups -/

section Tail

variable {G : Type*} [Group G] [TopologicalSpace G] {W : ℕ → Set G}

/-- The neighbourhoods of each point `x` have the translates `x * W n` as a base. -/
def HasTailBasis (W : ℕ → Set G) : Prop :=
  ∀ x : G, (𝓝 x).HasBasis (fun _ => True) fun n => (x * ·) '' W n

/-- Multiplication is jointly continuous for a tail topology given by a decreasing sequence of
submonoids each of whose elements commutes with every element of the late submonoids. -/
theorem HasTailBasis.continuous_mul (hb : HasTailBasis W) (hanti : Antitone W)
    (hmul : ∀ n x y, x ∈ W n → y ∈ W n → x * y ∈ W n)
    (hcomm : ∀ g : G, ∃ N, ∀ k, N ≤ k → ∀ w ∈ W k, w * g = g * w) :
    Continuous fun p : G × G => p.1 * p.2 := by
  refine continuous_iff_continuousAt.2 fun ⟨g, h⟩ => ?_
  have hp : (𝓝 (g, h)).HasBasis (fun _ => True)
      fun n => ((g * ·) '' W n) ×ˢ ((h * ·) '' W n) := by
    rw [nhds_prod_eq]
    exact (hb g).prod_same_index_anti (hb h)
      (fun _ _ _ _ hij => image_mono (hanti hij)) (fun _ _ _ _ hij => image_mono (hanti hij))
  refine (hp.tendsto_iff (hb (g * h))).2 fun n _ => ?_
  obtain ⟨N, hN⟩ := hcomm h
  refine ⟨max n N, trivial, ?_⟩
  rintro ⟨_, _⟩ ⟨⟨u, hu, rfl⟩, ⟨v, hv, rfl⟩⟩
  refine ⟨u * v, hmul n u v (hanti (le_max_left _ _) hu) (hanti (le_max_left _ _) hv), ?_⟩
  simp only
  rw [show g * u * (h * v) = g * (u * h) * v by group, hN _ (le_max_right _ _) u hu]
  group

/-- The basic sets of a tail topology are closed if every `g ∉ W n` has a translate `g * W k`
disjoint from `W n`. -/
theorem HasTailBasis.isClosed (hb : HasTailBasis W)
    (hclosed : ∀ (g : G) n, g ∉ W n → ∃ k, ∀ u ∈ W k, g * u ∉ W n) (a : G) (n : ℕ) :
    IsClosed ((a * ·) '' W n) := by
  refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun y hy => ?_)
  have hy' : a⁻¹ * y ∉ W n := fun h => hy ⟨_, h, by simp⟩
  obtain ⟨k, hk⟩ := hclosed _ n hy'
  refine (hb y).mem_iff.2 ⟨k, trivial, ?_⟩
  rintro _ ⟨u, hu, rfl⟩ ⟨w, hw, hwu⟩
  refine hk u hu ?_
  simp only at hwu
  rw [mul_assoc, ← hwu]
  simpa using hw

/-- A tail topology whose basic sets are closed is regular. -/
theorem HasTailBasis.regularSpace (hb : HasTailBasis W)
    (hclosed : ∀ (g : G) n, g ∉ W n → ∃ k, ∀ u ∈ W k, g * u ∉ W n) : RegularSpace G :=
  .of_hasBasis hb fun a n _ => hb.isClosed hclosed a n

/-- A tail topology with closed basic sets is Hausdorff if the sets `W n` meet in `{1}`. -/
theorem HasTailBasis.t2Space (hb : HasTailBasis W) (hanti : Antitone W)
    (hclosed : ∀ (g : G) n, g ∉ W n → ∃ k, ∀ u ∈ W k, g * u ∉ W n)
    (htriv : ∀ g : G, (∀ n, g ∈ W n) → g = 1) : T2Space G := by
  refine t2Space_iff_disjoint_nhds.2 fun x y hxy => ?_
  have hg : y⁻¹ * x ≠ 1 := fun h => hxy (inv_mul_eq_one.1 h).symm
  obtain ⟨n, hn⟩ : ∃ n, y⁻¹ * x ∉ W n := by
    by_contra! h
    exact hg (htriv _ h)
  obtain ⟨k, hk⟩ := hclosed _ n hn
  refine ((hb x).disjoint_iff (hb y)).2 ⟨max n k, trivial, max n k, trivial, ?_⟩
  refine Set.disjoint_left.2 ?_
  rintro _ ⟨u, hu, rfl⟩ ⟨v, hv, hvu⟩
  refine hk u (hanti (le_max_right _ _) hu) ?_
  simp only at hvu
  have : y⁻¹ * x * u = v := by rw [mul_assoc, ← hvu]; group
  rw [this]
  exact hanti (le_max_left _ _) hv

/-- If `c = (x y⁻¹)²` for some `x, y ∈ W n`, for every `n`, then every continuous homomorphism
from a tail topology into a `T₁` topological group maps `c` to `1`. -/
theorem HasTailBasis.map_eq_one (hb : HasTailBasis W) {c : G}
    (hc : ∀ n, ∃ x ∈ W n, ∃ y ∈ W n, (x * y⁻¹) ^ 2 = c)
    {H : Type*} [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [T1Space H]
    (f : G →* H) (hf : Continuous f) : f c = 1 := by
  by_contra hne
  let φ : G × G → H := fun p => (f p.1 * (f p.2)⁻¹) ^ 2
  have hφ : Continuous φ := by fun_prop
  have h1 : φ (1, 1) ∈ ({f c}ᶜ : Set H) := by
    simp only [φ, map_one, inv_one, mul_one, one_pow, mem_compl_iff, mem_singleton_iff]
    exact Ne.symm hne
  have hO : φ ⁻¹' {f c}ᶜ ∈ 𝓝 ((1 : G), (1 : G)) :=
    hφ.continuousAt.preimage_mem_nhds (isOpen_compl_singleton.mem_nhds h1)
  have hb1 : (𝓝 (1 : G)).HasBasis (fun _ => True) W := by simpa using hb 1
  rw [nhds_prod_eq] at hO
  obtain ⟨n, -, hn⟩ := hb1.prod_self.mem_iff.1 hO
  obtain ⟨x, hx, y, hy, hxy⟩ := hc n
  have := hn (Set.mk_mem_prod hx hy)
  simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, φ] at this
  exact this (by rw [← hxy, map_pow, map_mul, map_inv])

end Tail

/-! ### The local group -/

/-- The group of pairs `(f, k)`, `f : ℤ → ZMod 2`, `k : ℤ`, with
`(f, k) (g, l) = (f + g (· - k), k + l)`. -/
@[ext] structure Lamplighter where
  /-- The lamp configuration. -/
  lamps : ℤ → ZMod 2
  /-- The shift. -/
  shift : ℤ

namespace Lamplighter

instance : Mul Lamplighter :=
  ⟨fun x y => ⟨fun i => x.lamps i + y.lamps (i - x.shift), x.shift + y.shift⟩⟩
instance : One Lamplighter := ⟨⟨0, 0⟩⟩
instance : Inv Lamplighter := ⟨fun x => ⟨fun i => -x.lamps (i + x.shift), -x.shift⟩⟩

@[simp] theorem mul_lamps (x y : Lamplighter) (i : ℤ) :
    (x * y).lamps i = x.lamps i + y.lamps (i - x.shift) := rfl
@[simp] theorem mul_shift (x y : Lamplighter) : (x * y).shift = x.shift + y.shift := rfl
@[simp] theorem one_lamps (i : ℤ) : (1 : Lamplighter).lamps i = 0 := rfl
@[simp] theorem one_shift : (1 : Lamplighter).shift = 0 := rfl
@[simp] theorem inv_lamps (x : Lamplighter) (i : ℤ) : x⁻¹.lamps i = -x.lamps (i + x.shift) := rfl
@[simp] theorem inv_shift (x : Lamplighter) : x⁻¹.shift = -x.shift := rfl

instance : Group Lamplighter := Group.ofLeftAxioms
  (fun x y z => by
    ext i
    · simp only [mul_lamps, mul_shift, sub_add_eq_sub_sub]; ring
    · simp only [mul_shift]; ring)
  (fun x => by ext i <;> simp)
  (fun x => by
    ext i
    · simp only [mul_lamps, inv_lamps, inv_shift, one_lamps, sub_neg_eq_add, neg_add_cancel]
    · simp)

/-- The positive elements: shift `k ≥ 0` and lamps supported in `[0, k)`. -/
def IsPositive (x : Lamplighter) : Prop :=
  0 ≤ x.shift ∧ ∀ i, (i < 0 ∨ x.shift ≤ i) → x.lamps i = 0

/-- The number of lamps on in `[0, k)`, modulo three. -/
def bCount (x : Lamplighter) : ZMod 3 :=
  ∑ i ∈ Finset.range x.shift.toNat, ((x.lamps i).val : ZMod 3)

theorem isPositive_one : IsPositive 1 := ⟨le_rfl, fun _ _ => rfl⟩

theorem bCount_one : bCount 1 = 0 := by simp [bCount]

theorem IsPositive.mul {x y : Lamplighter} (hx : IsPositive x) (hy : IsPositive y) :
    IsPositive (x * y) := by
  refine ⟨by simp only [mul_shift]; linarith [hx.1, hy.1], fun i hi => ?_⟩
  simp only [mul_lamps]
  rcases hi with hi | hi
  · rw [hx.2 i (.inl hi), hy.2 _ (.inl (by linarith [hx.1]))]; rfl
  · simp only [mul_shift] at hi
    rw [hx.2 i (.inr (by linarith [hy.1])), hy.2 _ (.inr (by linarith))]; rfl

theorem IsPositive.bCount_mul {x y : Lamplighter} (hx : IsPositive x) (hy : IsPositive y) :
    bCount (x * y) = bCount x + bCount y := by
  obtain ⟨k, hk⟩ := Int.eq_ofNat_of_zero_le hx.1
  obtain ⟨l, hl⟩ := Int.eq_ofNat_of_zero_le hy.1
  have hkl : (x * y).shift.toNat = k + l := by simp [hk, hl]; omega
  rw [bCount, hkl, Finset.sum_range_add, bCount, bCount, hk, hl]
  simp only [Int.toNat_natCast]
  congr 1
  · refine Finset.sum_congr rfl fun i hi => ?_
    rw [mul_lamps, hy.2 _ (.inl (by rw [hk]; simp at hi; omega)), add_zero]
  · refine Finset.sum_congr rfl fun j _ => ?_
    rw [mul_lamps, hx.2 _ (.inr (by rw [hk]; push_cast; omega)), zero_add, hk]
    congr 3
    push_cast; ring

theorem bCount_mul_of {x y : Lamplighter} (h : (IsPositive x ∧ IsPositive y) ∨ x = 1 ∨ y = 1) :
    bCount (x * y) = bCount x + bCount y := by
  rcases h with ⟨hx, hy⟩ | rfl | rfl
  · exact hx.bCount_mul hy
  · simp [bCount_one]
  · simp [bCount_one]

/-- The generator `a = (0, 1)`. -/
def genA : Lamplighter := ⟨0, 1⟩

/-- The generator `b = (δ₀, 1)`. -/
def genB : Lamplighter := ⟨fun i => if i = 0 then 1 else 0, 1⟩

theorem isPositive_genA : IsPositive genA := ⟨zero_le_one, fun _ _ => rfl⟩

theorem isPositive_genB : IsPositive genB := ⟨zero_le_one, fun i hi => by
  have hi' : i < 0 ∨ 1 ≤ i := hi
  have : i ≠ 0 := by omega
  simp [genB, this]⟩

theorem bCount_genA : bCount genA = 0 := by simp [bCount, genA]

theorem bCount_genB : bCount genB = 1 := by simp [bCount, genB]; rfl

theorem sq_genA_mul_inv_genB : (genA * genB⁻¹) ^ 2 = 1 := by
  ext i
  · simp only [pow_two, mul_lamps, inv_lamps, mul_shift, inv_shift, one_lamps, genA, genB,
      Pi.zero_apply, zero_add]
    split_ifs <;> first | decide | omega
  · simp [pow_two, genA, genB]

end Lamplighter

open Lamplighter

/-! ### The group and its topology -/

/-- The eventually trivial sequences in `Lamplighter`. -/
def eventuallyOne : Subgroup (ℕ → Lamplighter) where
  carrier := {f | ∃ N, ∀ i, N ≤ i → f i = 1}
  one_mem' := ⟨0, fun _ _ => rfl⟩
  mul_mem' := by
    rintro f g ⟨M, hM⟩ ⟨N, hN⟩
    exact ⟨max M N, fun i hi => by
      simp [hM i (le_of_max_le_left hi), hN i (le_of_max_le_right hi)]⟩
  inv_mem' := by
    rintro f ⟨N, hN⟩
    exact ⟨N, fun i hi => by simp [hN i hi]⟩

/-- Ravsky's group: `ZMod 3` (written multiplicatively) times the eventually trivial sequences in
`Lamplighter`. -/
abbrev RavskyGroup : Type := Multiplicative (ZMod 3) × eventuallyOne

/-- The `i`-th `Lamplighter` coordinate of an element of `RavskyGroup`. -/
def coord (x : RavskyGroup) (i : ℕ) : Lamplighter := (x.2 : ℕ → Lamplighter) i

@[simp] theorem coord_mul (x y : RavskyGroup) (i : ℕ) : coord (x * y) i = coord x i * coord y i :=
  rfl

@[simp] theorem coord_one (i : ℕ) : coord 1 i = 1 := rfl

theorem exists_coord_eq_one (x : RavskyGroup) : ∃ N, ∀ i, N ≤ i → coord x i = 1 := x.2.property

theorem finite_support_bCount (x : RavskyGroup) :
    (support fun i => bCount (coord x i)).Finite := by
  obtain ⟨N, hN⟩ := exists_coord_eq_one x
  refine (Set.finite_Iio N).subset fun i hi => ?_
  by_contra h
  exact hi (show bCount (coord x i) = 0 by rw [hN i (not_lt.1 h), bCount_one])

/-- The sum of the counts of the coordinates. -/
noncomputable def label (x : RavskyGroup) : ZMod 3 := ∑ᶠ i, bCount (coord x i)

theorem label_mul {x y : RavskyGroup}
    (h : ∀ i, (IsPositive (coord x i) ∧ IsPositive (coord y i)) ∨ coord x i = 1 ∨ coord y i = 1) :
    label (x * y) = label x + label y := by
  rw [label, label, label,
    ← finsum_add_distrib (finite_support_bCount x) (finite_support_bCount y)]
  exact finsum_congr fun i => by rw [coord_mul, bCount_mul_of (h i)]

/-- The tail submonoid: coordinates trivial below `n`, positive from `n` on, and `ZMod 3`
component equal to the label. -/
def tail (n : ℕ) : Set RavskyGroup :=
  {x | (∀ i < n, coord x i = 1) ∧ (∀ i, n ≤ i → IsPositive (coord x i)) ∧
    Multiplicative.toAdd x.1 = label x}

theorem one_mem_tail (n : ℕ) : (1 : RavskyGroup) ∈ tail n :=
  ⟨fun _ _ => rfl, fun _ _ => isPositive_one, by simp [label, bCount_one]⟩

theorem mul_mem_tail (n : ℕ) (x y : RavskyGroup) (hx : x ∈ tail n) (hy : y ∈ tail n) :
    x * y ∈ tail n := by
  refine ⟨fun i hi => by simp [hx.1 i hi, hy.1 i hi], fun i hi => ?_, ?_⟩
  · rw [coord_mul]; exact (hx.2.1 i hi).mul (hy.2.1 i hi)
  · rw [label_mul, Prod.fst_mul, toAdd_mul, hx.2.2, hy.2.2]
    intro i
    rcases lt_or_ge i n with hi | hi
    · exact .inr (.inl (hx.1 i hi))
    · exact .inl ⟨hx.2.1 i hi, hy.2.1 i hi⟩

theorem antitone_tail : Antitone tail := by
  intro m n hmn x hx
  refine ⟨fun i hi => hx.1 i (lt_of_lt_of_le hi hmn), fun i hi => ?_, hx.2.2⟩
  rcases lt_or_ge i n with h | h
  · rw [hx.1 i h]; exact isPositive_one
  · exact hx.2.1 i h

theorem commute_tail (g : RavskyGroup) :
    ∃ N, ∀ k, N ≤ k → ∀ w ∈ tail k, w * g = g * w := by
  obtain ⟨N, hN⟩ := exists_coord_eq_one g
  refine ⟨N, fun k hk w hw => Prod.ext (mul_comm _ _) (Subtype.ext (funext fun i => ?_))⟩
  change coord w i * coord g i = coord g i * coord w i
  rcases lt_or_ge i k with h | h
  · rw [hw.1 i h, one_mul, mul_one]
  · rw [hN i (hk.trans h), one_mul, mul_one]

theorem exists_disjoint_tail (g : RavskyGroup) (n : ℕ) (hg : g ∉ tail n) :
    ∃ k, ∀ u ∈ tail k, g * u ∉ tail n := by
  obtain ⟨N, hN⟩ := exists_coord_eq_one g
  refine ⟨max n N, fun u hu hgu => hg ⟨fun i hi => ?_, fun i hi => ?_, ?_⟩⟩
  · have := hgu.1 i hi
    rwa [coord_mul, hu.1 i (lt_of_lt_of_le hi (le_max_left _ _)), mul_one] at this
  · rcases lt_or_ge i (max n N) with h | h
    · have := hgu.2.1 i hi
      rwa [coord_mul, hu.1 i h, mul_one] at this
    · rw [hN i (le_of_max_le_right h)]; exact isPositive_one
  · have h1 := hgu.2.2
    rw [label_mul, Prod.fst_mul, toAdd_mul, hu.2.2] at h1
    · exact add_right_cancel h1
    · intro i
      rcases lt_or_ge i (max n N) with h | h
      · exact .inr (.inr (hu.1 i h))
      · exact .inr (.inl (hN i (le_of_max_le_right h)))

theorem eq_one_of_forall_mem_tail (g : RavskyGroup) (hg : ∀ n, g ∈ tail n) : g = 1 := by
  have hco : ∀ i, coord g i = 1 := fun i => (hg (i + 1)).1 i (Nat.lt_succ_self i)
  have hL : label g = 0 := by simp [label, hco, bCount_one]
  refine Prod.ext ?_ (Subtype.ext (funext hco))
  have := (hg 0).2.2
  rw [hL] at this
  exact this

/-- The central element `(1, 1)`. -/
def central : RavskyGroup := (Multiplicative.ofAdd 1, 1)

theorem central_ne_one : central ≠ 1 := by
  intro h
  have := congrArg (fun x : RavskyGroup => Multiplicative.toAdd x.1) h
  simp [central] at this

/-- The sequence equal to `x` at `n` and trivial elsewhere. -/
def singleSeq (n : ℕ) (x : Lamplighter) : ℕ → Lamplighter := Pi.mulSingle n x

/-- The element with coordinate `x` at `n`, trivial elsewhere, and `ZMod 3` component the count
of `x`. -/
def single (n : ℕ) (x : Lamplighter) : RavskyGroup :=
  (Multiplicative.ofAdd (bCount x), ⟨singleSeq n x, n + 1, fun i hi => by
    rw [singleSeq, Pi.mulSingle_eq_of_ne (show i ≠ n by omega)]⟩)

theorem coord_single (n : ℕ) (x : Lamplighter) (i : ℕ) :
    coord (single n x) i = singleSeq n x i := rfl

theorem single_mem_tail (n : ℕ) {x : Lamplighter} (hx : IsPositive x) : single n x ∈ tail n := by
  refine ⟨fun i hi => ?_, fun i hi => ?_, ?_⟩
  · rw [coord_single, singleSeq, Pi.mulSingle_eq_of_ne (by omega)]
  · rw [coord_single, singleSeq]
    rcases eq_or_ne i n with rfl | h
    · rwa [Pi.mulSingle_eq_same]
    · rw [Pi.mulSingle_eq_of_ne h]; exact isPositive_one
  · rw [label, finsum_eq_single _ n fun i hi => by
      rw [coord_single, singleSeq, Pi.mulSingle_eq_of_ne hi, bCount_one]]
    rw [coord_single, singleSeq, Pi.mulSingle_eq_same]
    rfl

theorem sq_single_mul_inv (n : ℕ) : (single n genA * (single n genB)⁻¹) ^ 2 = central := by
  rw [pow_two]
  refine Prod.ext ?_ (Subtype.ext ?_)
  · change Multiplicative.ofAdd (bCount genA) * (Multiplicative.ofAdd (bCount genB))⁻¹ *
      (Multiplicative.ofAdd (bCount genA) * (Multiplicative.ofAdd (bCount genB))⁻¹) =
      Multiplicative.ofAdd 1
    rw [bCount_genA, bCount_genB]
    decide
  · change singleSeq n genA * (singleSeq n genB)⁻¹ * (singleSeq n genA * (singleSeq n genB)⁻¹) = 1
    rw [singleSeq, singleSeq, ← pow_two, ← Pi.mulSingle_inv, ← Pi.mulSingle_mul,
      ← Pi.mulSingle_pow, sq_genA_mul_inv_genB, Pi.mulSingle_one]

/-- The neighbourhood filter of `x`, generated by the translates `x * tail n`. -/
def tailFilter (x : RavskyGroup) : Filter RavskyGroup := (⨅ n, 𝓟 (tail n)).map (x * ·)

theorem hasBasis_tailFilter (x : RavskyGroup) :
    (tailFilter x).HasBasis (fun _ => True) fun n => (x * ·) '' tail n :=
  (hasBasis_iInf_principal antitone_tail.directed_ge).map _

/-- The topology on `RavskyGroup` with base the translates of the tail submonoids. It is a scoped
instance, since `RavskyGroup` is reducible to a product type. -/
scoped instance : TopologicalSpace RavskyGroup := .mkOfNhds tailFilter

theorem hasTailBasis : HasTailBasis tail := fun x => by
  rw [show 𝓝 x = tailFilter x from TopologicalSpace.nhds_mkOfNhds_of_hasBasis
    hasBasis_tailFilter (fun a n _ => ⟨1, one_mem_tail n, mul_one a⟩) (fun a n _ => ?_) x]
  · exact hasBasis_tailFilter x
  refine (hasBasis_tailFilter a).eventually_iff.2 ⟨n, trivial, ?_⟩
  rintro _ ⟨w, hw, rfl⟩
  refine (hasBasis_tailFilter _).mem_iff.2 ⟨n, trivial, ?_⟩
  rintro _ ⟨u, hu, rfl⟩
  exact ⟨w * u, mul_mem_tail n w u hw hu, (mul_assoc _ _ _).symm⟩

/-- `RavskyGroup` is a paratopological group. -/
theorem isParatopologicalGroup : IsParatopologicalGroup RavskyGroup :=
  hasTailBasis.continuous_mul antitone_tail mul_mem_tail commute_tail

scoped instance : RegularSpace RavskyGroup := hasTailBasis.regularSpace exists_disjoint_tail

scoped instance : T2Space RavskyGroup :=
  hasTailBasis.t2Space antitone_tail exists_disjoint_tail eq_one_of_forall_mem_tail

/-- No continuous homomorphism from `RavskyGroup` into a `T₁` topological group is injective. -/
theorem not_injective {H : Type*} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
    [T1Space H] (f : RavskyGroup →* H) (hf : Continuous f) : ¬ Injective f := fun hinj =>
  central_ne_one (hinj (by
    rw [hasTailBasis.map_eq_one (fun n => ⟨_, single_mem_tail n isPositive_genA, _,
      single_mem_tail n isPositive_genB, sq_single_mul_inv n⟩) f hf, map_one]))

end TopologyByExample.OpenProblems.Solutions.TbeOp0652

end
end _Consolidated_005

-- Source: TbeOp0692/Cube.lean
section _Consolidated_006

/-!
# A dimension obstruction from a continuous image of a cube

We give a covering-dimension argument for the cube obstruction used by Banakh and
Zdomskyy in *Closed locally path-connected subspaces of finite-dimensional groups are
locally compact*, Dimension Lemma 2.1. If the images of opposite faces are disjoint,
a particular open cover of the target has no refinement of multiplicity smaller than
the number of its members. We construct the separating partitions one at a time and
apply Alexandroff’s essentiality theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0692

open Set

private abbrev Cube (d : ℕ) := Fin d → unitInterval

/-- Given the face restrictions, we can choose the first k partitions so that their
intersection lies in all the first k open sets and in at least one remaining open set. -/
private theorem partitions {d : ℕ} (A : Fin (d + 1) → Set (Cube d))
    (ho : ∀ i, IsOpen (A i)) (hv : ∀ x, ∃ i, x ∈ A i)
    (h₀ : ∀ (i : Fin d) (x : Cube d), x i = 0 → x ∉ A i.castSucc)
    (h₁ : ∀ (i : Fin d) (x : Cube d), x i = 1 → ∀ j, i.val < j.val → x ∉ A j)
    (k : ℕ) (hk : k ≤ d) :
    ∃ L : Fin d → Set (Cube d),
      (∀ i, i.val < k → IsPartitionBetween (L i) {x | x i = 0} {x | x i = 1}) ∧
      ∀ x, (∀ i, i.val < k → x ∈ L i) →
        (∀ j, j.val < k → x ∈ A j) ∧ ∃ j, k ≤ j.val ∧ x ∈ A j := by
  induction k with
  | zero =>
    refine ⟨fun _ ↦ ∅, fun _ h ↦ False.elim (Nat.not_lt_zero _ h), fun x _ ↦ ?_⟩
    obtain ⟨j, hj⟩ := hv x
    exact ⟨fun _ h ↦ False.elim (Nat.not_lt_zero _ h), j, Nat.zero_le _, hj⟩
  | succ k ih =>
    obtain ⟨L, hL, hs⟩ := ih (by omega)
    let i : Fin d := ⟨k, hk⟩
    let E := ⋂ j : {j : Fin d // j.val < k}, L j.val
    have he : IsClosed E := isClosed_iInter fun j ↦ (hL j.val j.property).1
    let B := ⋃ j : {j : Fin (d + 1) // k < j.val}, A j.val
    have hb : IsOpen B := isOpen_iUnion fun j ↦ ho j.val
    let D := {x : Cube d | x i = 0}
    let T := {x : Cube d | x i = 1}
    have hd : IsClosed D := isClosed_eq (continuous_apply _) continuous_const
    have ht : IsClosed T := isClosed_eq (continuous_apply _) continuous_const
    have hmem (x) (hx : x ∈ E) : x ∈ A i.castSucc ∨ x ∈ B := by
      obtain ⟨j, hj, hxj⟩ := (hs x fun j hj ↦ mem_iInter.mp hx ⟨j, hj⟩).2
      rcases hj.eq_or_lt with h | h
      · left
        have heq : j = i.castSucc := Fin.ext h.symm
        exact heq ▸ hxj
      · exact .inr (mem_iUnion.mpr ⟨⟨j, h⟩, hxj⟩)
    have hdis : Disjoint (D ∪ (E ∩ (A i.castSucc)ᶜ)) (T ∪ (E ∩ Bᶜ)) := by
      refine disjoint_left.mpr fun x hx hy ↦ ?_
      rcases hx with (hx | ⟨hxe, hxa⟩) <;> rcases hy with (hy | ⟨hye, hyb⟩)
      · exact zero_ne_one ((show x i = 0 from hx).symm.trans hy)
      · exact hyb ((hmem x hye).resolve_left (h₀ i x hx))
      · obtain ⟨j, hj⟩ := mem_iUnion.mp ((hmem x hxe).resolve_left hxa)
        exact h₁ i x hy j.val j.property hj
      · exact hyb ((hmem x hxe).resolve_left hxa)
    obtain ⟨U, V, hU, hV, hDU, hTV, hUV⟩ :=
      normal_separation (hd.union (he.inter (ho _).isClosed_compl))
        (ht.union (he.inter hb.isClosed_compl)) hdis
    let L' (j : Fin d) := if j.val = k then (U ∪ V)ᶜ else L j
    refine ⟨L', ?_, ?_⟩
    · intro j hj
      by_cases hjk : j.val = k
      · have hji : j = i := Fin.ext hjk
        subst j
        rw [show L' i = (U ∪ V)ᶜ by simp [L', i]]
        exact ⟨(hU.union hV).isClosed_compl, U, V, hU, hV, hUV, fun _ hx ↦ hDU (.inl hx),
          fun _ hx ↦ hTV (.inl hx), (compl_compl (U ∪ V)).symm⟩
      · simpa only [L', ite_eq_right hjk] using hL j (by omega)
    · intro x hx
      have hold (j : Fin d) (hj : j.val < k) : x ∈ L j := by
        simpa only [L', ite_eq_right hj.ne] using hx j (by omega)
      have hxe : x ∈ E := mem_iInter.mpr fun j ↦ hold j.val j.property
      have hm : x ∉ U ∪ V := by simpa [L', i] using hx i (Nat.lt_succ_self k)
      constructor
      · intro j hj
        by_cases hjk : j.val = k
        · have heq : j = i.castSucc := Fin.ext hjk
          rw [heq]
          by_contra hn
          exact hm (.inl (hDU (.inr ⟨hxe, hn⟩)))
        · exact (hs x hold).1 j (by omega)
      · have hxb : x ∈ B := by
          by_contra hn
          exact hm (.inr (hTV (.inr ⟨hxe, hn⟩)))
        obtain ⟨j, hj⟩ := mem_iUnion.mp hxb
        exact ⟨j.val, j.property, hj⟩

/-- A cover with these restrictions on the faces must have a common point. -/
private theorem meet {d : ℕ} (A : Fin (d + 1) → Set (Cube d))
    (ho : ∀ i, IsOpen (A i)) (hv : ∀ x, ∃ i, x ∈ A i)
    (h₀ : ∀ (i : Fin d) (x : Cube d), x i = 0 → x ∉ A i.castSucc)
    (h₁ : ∀ (i : Fin d) (x : Cube d), x i = 1 → ∀ j, i.val < j.val → x ∉ A j) :
    ∃ x, ∀ i, x ∈ A i := by
  obtain ⟨L, hL, hs⟩ := partitions A ho hv h₀ h₁ d le_rfl
  obtain ⟨x, hx⟩ :=
    PolishSpaces.cube_partition_nonempty_iInter d L (fun i ↦ hL i i.isLt)
  obtain ⟨hall, j, hj, hxj⟩ := hs x fun i _ ↦ mem_iInter.mp hx i
  refine ⟨x, fun i ↦ ?_⟩
  by_cases h : i.val < d
  · exact hall i h
  · rwa [show i = j by omega]

private theorem small_cover {G : Type} [TopologicalSpace G] {n : ℕ} (hG : CoveringDimLe n G)
    (U : Fin (n + 2) → Set G) (ho : ∀ i, IsOpen (U i)) (hcov : ⋃ i, U i = univ) :
    ∃ V : Fin (n + 2) → Set G, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧
      (∀ x, ∃ i, x ∈ V i) ∧ ∀ x, ¬∀ i, x ∈ V i := by
  classical
  obtain ⟨m, W, hw, hc, hord⟩ := hG (n + 2) U ho hcov
  choose k hk using fun j ↦ (hw j).2
  let V i := ⋃ j, ⋃ (_ : k j = i), W j
  refine ⟨V, fun _ ↦ isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ (hw j).1, ?_, ?_, ?_⟩
  · intro i x hx
    obtain ⟨j, h⟩ := mem_iUnion.mp hx
    obtain ⟨rfl, hj⟩ := mem_iUnion.mp h
    exact hk j hj
  · intro x
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ j, W j)
    exact ⟨k j, mem_iUnion.mpr ⟨j, mem_iUnion.mpr ⟨rfl, hj⟩⟩⟩
  · intro x h
    have he : (univ : Set (Fin (n + 2))) ⊆ k '' {j | x ∈ W j} := by
      intro i _
      obtain ⟨j, hj⟩ := mem_iUnion.mp (h i)
      obtain ⟨hi, hy⟩ := mem_iUnion.mp hj
      exact ⟨j, hy, hi⟩
    have hle := (ncard_le_ncard he).trans ((ncard_image_le).trans (hord x))
    simp at hle

/-- The image of a cube in a space of strictly lower covering dimension identifies
two points on opposite faces. -/
theorem no_cube {n : ℕ} {G : Type} [TopologicalSpace G] [T2Space G]
    (hG : CoveringDimLe n G) (F : (Fin (n + 1) → unitInterval) → G) (hf : Continuous F)
    (hsep : ∀ (i : Fin (n + 1)) (x y : Fin (n + 1) → unitInterval),
      x i = 0 → y i = 1 → F x ≠ F y) : False := by
  classical
  let d := n + 1
  let face (i : Fin d) (t : unitInterval) := F '' {x | x i = t}
  have hface (i t) : IsClosed (face i t) :=
    ((isClosed_eq (continuous_apply i) continuous_const).isCompact.image hf).isClosed
  have hdis (i) : Disjoint (face i 0) (face i 1) := by
    refine disjoint_left.mpr ?_
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    exact hsep i x y hx hy he.symm
  let U (j : Fin (d + 1)) :=
    (⋂ i : {i : Fin d // i.val = j.val}, (face i.val 0)ᶜ) ∩
    (⋂ i : {i : Fin d // i.val < j.val}, (face i.val 1)ᶜ)
  have ho (j : Fin (d + 1)) : IsOpen (U j) :=
    (isOpen_iInter_of_finite fun i : {i : Fin d // i.val = j.val} ↦
      (hface i.val 0).isOpen_compl).inter
      (isOpen_iInter_of_finite fun i : {i : Fin d // i.val < j.val} ↦
        (hface i.val 1).isOpen_compl)
  have hcov : (⋃ j, U j) = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    let S := Finset.univ.filter fun i : Fin d ↦ x ∈ face i 1
    by_cases hs : S.Nonempty
    · let j := S.min' hs
      have hx : x ∈ face j 1 := (Finset.mem_filter.mp (S.min'_mem hs)).2
      refine ⟨j.castSucc, mem_iInter.mpr fun i ↦ ?_, mem_iInter.mpr fun i ↦ ?_⟩
      · rw [show i.val = j from Fin.ext i.property]
        exact fun h ↦ disjoint_left.mp (hdis j) h hx
      · intro hi
        exact (not_le.mpr (show i.val < j from i.property))
          (S.min'_le i.val (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hi⟩))
    · refine ⟨Fin.last d, mem_iInter.mpr fun i ↦ ?_, mem_iInter.mpr fun i ↦ ?_⟩
      · exact False.elim (i.val.isLt.ne i.property)
      · exact fun h ↦ hs ⟨i.val, Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩⟩
  obtain ⟨V, hVo, hVU, hVc, hV⟩ := small_cover hG U ho hcov
  have h₀ (i : Fin d) (x : Cube d) (hx : x i = 0) (h : F x ∈ V i.castSucc) : False :=
    mem_iInter.mp (hVU _ h).1 ⟨i, rfl⟩ ⟨x, hx, rfl⟩
  have h₁ (i : Fin d) (x : Cube d) (hx : x i = 1) (j : Fin (d + 1)) (hj : i.val < j.val)
      (h : F x ∈ V j) : False :=
    mem_iInter.mp (hVU _ h).2 ⟨i, hj⟩ ⟨x, hx, rfl⟩
  obtain ⟨x, hx⟩ := meet (fun j ↦ F ⁻¹' V j) (fun j ↦ (hVo j).preimage hf)
    (fun x ↦ hVc (F x)) h₀ h₁
  exact hV (F x) hx

end TopologyByExample.OpenProblems.Solutions.TbeOp0692

end
end _Consolidated_006

-- Source: TbeOp0692/Hedgehog.lean
section _Consolidated_007

/-!
# A completely metrizable hedgehog of covering dimension at most one

Use positive coordinate segments in ℓ¹, as in the countable hedgehog of
`Spaces.CountableMetricHedgehog`, with an arbitrary nonempty index type. Away from
zero each point of the ambient space has a neighbourhood meeting at most one spine,
so the union of the compact spines is closed. To refine a finite cover we shrink
it separately on each spine, forcing a common choice of label on a uniform ball
about the vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Metric Filter
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0692

noncomputable section

/-- Ambient space for a hedgehog with spines indexed by `ι`. -/
abbrev Ambient (ι : Type) := lp (fun _ : ι ↦ ℝ) 1

variable {ι : Type} [DecidableEq ι]

/-- Parametrization of the unit coordinate segment at index `i`. -/
def segment (i : ι) (t : I) : Ambient ι := lp.single 1 i (t : ℝ)

/-- The union of the positive unit coordinate segments, in the norm metric. -/
abbrev Hedgehog (ι : Type) [DecidableEq ι] := ↥(⋃ i : ι, range (segment i))

private theorem continuous_segment (i : ι) : Continuous (segment i) :=
  (lp.isometry_single (E := fun _ : ι ↦ ℝ) (p := 1) i).continuous.comp continuous_subtypeVal

omit [DecidableEq ι] in
private theorem continuous_coord (i : ι) : Continuous fun x : Ambient ι ↦ x i :=
  (lp.evalCLM ℝ (fun _ : ι ↦ ℝ) 1 i).continuous

private theorem segment_coord (i : ι) (t : I) : segment i t i = t :=
  lp.single_apply_self (E := fun _ : ι ↦ ℝ) 1 i _

private theorem index_eq {i j : ι} {t : I} (h : segment i t j ≠ 0) : j = i :=
  by_contra fun hji ↦ h (lp.single_apply_ne (E := fun _ : ι ↦ ℝ) 1 i _ hji)

/-- The metric hedgehog is closed in its ambient Banach space. -/
theorem closed_hedgehog [Zero ι] : IsClosed (⋃ i : ι, range (segment i)) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  have hx' : ∃ i, x i ≠ 0 := by
    by_contra! h
    apply hx
    refine mem_iUnion.mpr ⟨0, 0, ?_⟩
    change lp.single (E := fun _ : ι ↦ ℝ) 1 0 0 = x
    rw [lp.single_zero]
    ext i
    exact (h i).symm
  obtain ⟨i, hi⟩ := hx'
  have hxi : x ∈ (range (segment i))ᶜ := fun h ↦ hx (mem_iUnion.mpr ⟨i, h⟩)
  have ho : IsOpen {y : Ambient ι | y i ≠ 0} := isOpen_ne_fun (continuous_coord i) continuous_const
  have hc : IsClosed (range (segment i)) := (isCompact_range (continuous_segment i)).isClosed
  refine mem_of_superset (inter_mem (ho.mem_nhds hi) (hc.isOpen_compl.mem_nhds hxi)) ?_
  rintro y ⟨hy, hy'⟩ hyu
  obtain ⟨j, t, rfl⟩ := mem_iUnion.mp hyu
  obtain rfl := index_eq hy
  exact hy' (mem_range_self t)

/-- Completeness of the metric induced from ℓ¹. -/
theorem complete_hedgehog [Zero ι] : CompleteSpace (Hedgehog ι) :=
  closed_hedgehog.isComplete.completeSpace_coe

/-- A spine including the vertex. -/
def spine (i : ι) (t : I) : Hedgehog ι :=
  ⟨segment i t, mem_iUnion.mpr ⟨i, mem_range_self t⟩⟩

/-- The common endpoint. -/
def vertex [Zero ι] : Hedgehog ι := spine 0 0

/-- All spines start at zero. -/
theorem spine_zero [Zero ι] (i : ι) : spine i 0 = vertex := by
  apply Subtype.ext
  change lp.single (E := fun _ : ι ↦ ℝ) 1 i 0 = lp.single 1 0 0
  rw [lp.single_zero, lp.single_zero]

/-- Each spine is continuously parametrized by the unit interval. -/
theorem continuous_spine (i : ι) : Continuous (spine i) :=
  (continuous_segment i).subtype_mk _

/-- Height on a spine is distance from the common endpoint. -/
theorem height [Zero ι] (i : ι) (t : I) : dist (spine i t) vertex = t := by
  rw [← spine_zero i]
  change dist (segment i t) (segment i 0) = _
  unfold segment
  rw [(lp.isometry_single (E := fun _ : ι ↦ ℝ) (p := 1) i).dist_eq]
  simp [abs_of_nonneg t.property.1]

private theorem on_spine (x : Hedgehog ι) : ∃ i t, x = spine i t := by
  obtain ⟨i, t, ht⟩ := mem_iUnion.mp x.property
  exact ⟨i, t, Subtype.ext ht.symm⟩

private theorem spine_injective (i : ι) : Function.Injective (spine i) := by
  intro s t h
  have he : (spine i s).val i = (spine i t).val i := congrArg (fun x ↦ x.val i) h
  exact Subtype.ext ((segment_coord i s).symm.trans (he.trans (segment_coord i t)))

private theorem open_on_spine {i : ι} {s : Set I} (hs : IsOpen s) {t : I}
    (ht : t ∈ s) (ht' : t ≠ 0) : spine i '' s ∈ 𝓝 (spine i t) := by
  have he := ((continuous_spine i).isClosedEmbedding (spine_injective i)).isEmbedding
  obtain ⟨U, hU, hsU⟩ := he.isInducing.isOpen_iff.mp hs
  have ho : IsOpen {x : Hedgehog ι | x.val i ≠ 0} :=
    isOpen_ne_fun ((continuous_coord i).comp continuous_subtypeVal) continuous_const
  have hti : (spine i t).val i ≠ 0 := by
    change segment i t i ≠ 0
    rw [segment_coord, unitInterval.coe_ne_zero]
    exact ht'
  have htU : spine i t ∈ U := by simpa only [← mem_preimage, hsU] using ht
  refine mem_of_superset (inter_mem (ho.mem_nhds hti) (hU.mem_nhds htU)) ?_
  rintro x ⟨hx, hxU⟩
  obtain ⟨j, u, rfl⟩ := on_spine x
  obtain rfl := index_eq hx
  exact ⟨u, hsU ▸ (show u ∈ spine i ⁻¹' U from hxU), rfl⟩

private theorem same_index {i j : ι} {t u : I} (ht : t ≠ 0)
    (h : spine i t = spine j u) : i = j := by
  apply index_eq (t := u)
  change (spine j u).val i ≠ 0
  rw [← h]
  exact (segment_coord i t).trans_ne (unitInterval.coe_ne_zero.mpr ht)

private theorem shrink_spine [Zero ι] {k : ℕ} (U : Fin k → Set (Hedgehog ι))
    (ho : ∀ a, IsOpen (U a)) (hc : (⋃ a, U a) = univ)
    (b : Fin k) (r : ℝ) (hr : 0 < r) (hball : ball vertex (2 * r) ⊆ U b) (i : ι) :
    ∃ V : Fin k → Set I, (∀ a, IsOpen (V a)) ∧ (∀ a, V a ⊆ spine i ⁻¹' U a) ∧
      (∀ t, ∃ a, t ∈ V a) ∧ (∀ t : I, (t : ℝ) < r → ∀ a, t ∈ V a ↔ a = b) ∧
      ∀ t, {a | t ∈ V a}.ncard ≤ 1 + 1 := by
  let W (a : Fin k) := (spine i ⁻¹' U a) ∩ {t : I | a = b ∨ r < (t : ℝ)}
  have hWo (a) : IsOpen (W a) := by
    apply ((ho a).preimage (continuous_spine i)).inter
    by_cases hab : a = b
    · simp [hab]
    · simp only [hab, false_or]
      exact isOpen_lt continuous_const continuous_subtypeVal
  have hWc : (⋃ a, W a) = univ := by
    refine eq_univ_of_forall fun t ↦ mem_iUnion.mpr ?_
    rcases lt_or_ge r (t : ℝ) with ht | ht
    · obtain ⟨a, ha⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ (spine i t) : spine i t ∈ ⋃ a, U a)
      exact ⟨a, ha, Or.inr ht⟩
    · refine ⟨b, hball ?_, Or.inl rfl⟩
      rw [mem_ball, height]
      linarith
  obtain ⟨V, hVo, hVW, hVc, hord⟩ := PolishSpaces.unitInterval_dimAtMostOne.out k W hWo hWc
  have hcover (t) : ∃ a, t ∈ V a := mem_iUnion.mp (hVc.symm ▸ mem_univ t : t ∈ ⋃ a, V a)
  refine ⟨V, hVo, fun a _ ht ↦ (hVW a ht).1, hcover, ?_, hord⟩
  intro t ht a
  have key (j) (hj : t ∈ V j) : j = b := (hVW j hj).2.resolve_right ht.not_gt
  refine ⟨key a, fun ha ↦ ?_⟩
  obtain ⟨j, hj⟩ := hcover t
  rwa [ha, ← key j hj]

/-- Each finite open cover admits a finite open refinement of multiplicity at most two. -/
theorem dim_hedgehog [Zero ι] : CoveringDimLe 1 (Hedgehog ι) := by
  intro k U ho hc
  obtain ⟨b, hb⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ vertex : vertex ∈ ⋃ a, U a)
  obtain ⟨ε, hε, hball⟩ := isOpen_iff.mp (ho b) _ hb
  let r := ε / 2
  have hr : 0 < r := half_pos hε
  have hsub : ball vertex (2 * r) ⊆ U b := by
    rwa [show 2 * r = ε from mul_div_cancel₀ _ two_ne_zero]
  choose V hVo hVU hVc hnear horder using shrink_spine U ho hc b r hr hsub
  let A (a : Fin k) := ⋃ i, spine i '' V i a
  have ha (i a t) (ht : t ∈ V i a) : spine i t ∈ A a := mem_iUnion.mpr ⟨i, t, ht, rfl⟩
  have hAo (a) : IsOpen (A a) := by
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨i, t, ht, rfl⟩ := mem_iUnion.mp hx
    by_cases ht0 : t = 0
    · subst t
      rw [spine_zero]
      have hab := (hnear i 0 hr a).mp ht
      refine mem_of_superset (ball_mem_nhds vertex hr) ?_
      intro y hy
      obtain ⟨j, u, rfl⟩ := on_spine y
      rw [mem_ball, height] at hy
      exact ha j a u ((hnear j u hy a).mpr hab)
    · exact mem_of_superset (open_on_spine (hVo i a) ht ht0)
        (subset_iUnion (fun j ↦ spine j '' V j a) i)
  refine ⟨k, A, fun a ↦ ⟨hAo a, a, ?_⟩, ?_, ?_⟩
  · intro x hx
    obtain ⟨i, t, ht, rfl⟩ := mem_iUnion.mp hx
    exact hVU i a ht
  · refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    obtain ⟨i, t, rfl⟩ := on_spine x
    obtain ⟨a, ha'⟩ := hVc i t
    exact ⟨a, ha i a t ha'⟩
  · intro x
    obtain ⟨i, t, rfl⟩ := on_spine x
    refine le_trans (ncard_le_ncard ?_) (horder i t)
    intro a hx
    obtain ⟨j, u, hu, h⟩ := mem_iUnion.mp hx
    have hut : u = t := Subtype.ext ((height j u).symm.trans (by rw [h, height]))
    subst u
    by_cases ht0 : t = 0
    · subst t
      exact (hnear i 0 hr a).mpr ((hnear j 0 hr a).mp hu)
    · obtain rfl := same_index ht0 h
      exact hu

/-- A continuous map from a separable space to the hedgehog must miss
one entire spine except possibly at its initial point. -/
theorem misses_spine [Uncountable ι] {X : Type} [TopologicalSpace X] [SeparableSpace X]
    (g : X → Hedgehog ι) (hg : Continuous g) :
    ∃ i, ∀ t : I, t ≠ 0 → spine i t ∉ range g := by
  by_contra! h
  let U (i : ι) := {x : X | (g x).val i ≠ 0}
  have ho (i) : IsOpen (U i) :=
    isOpen_ne_fun ((continuous_coord i).comp (continuous_subtypeVal.comp hg)) continuous_const
  have hn (i) : (U i).Nonempty := by
    obtain ⟨t, ht, x, hx⟩ := h i
    refine ⟨x, ?_⟩
    change (g x).val i ≠ 0
    rw [hx]
    exact (segment_coord i t).trans_ne (unitInterval.coe_ne_zero.mpr ht)
  have hd : Pairwise (Function.onFun Disjoint U) := by
    intro i j hij
    refine disjoint_left.mpr fun x hx hy ↦ ?_
    change (g x).val i ≠ 0 at hx
    change (g x).val j ≠ 0 at hy
    obtain ⟨k, t, he⟩ := on_spine (g x)
    rw [he] at hx hy
    exact hij ((index_eq hx).trans (index_eq hy).symm)
  exact not_countable (hd.countable_of_isOpen_disjoint ho hn)

/-- A countable family of spines gives a separable hedgehog. -/
theorem separable_hedgehog [Countable ι] : SeparableSpace (Hedgehog ι) := by
  apply isSeparable_univ_iff.mp
  have hc : (⋃ i : ι, range (spine i)) = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    obtain ⟨i, t, rfl⟩ := on_spine x
    exact ⟨i, mem_range_self t⟩
  rw [← hc]
  exact IsSeparable.iUnion fun i ↦ isSeparable_range (continuous_spine i)

/-- With infinitely many spines no compact subset can contain a full positive level. -/
theorem misses_level [Zero ι] [Infinite ι] {K : Set (Hedgehog ι)} (hK : IsCompact K)
    (u : I) (hu : u ≠ 0) : ∃ i, spine i u ∉ K := by
  let U (i : ι) := ball vertex (u : ℝ) ∪ {x : Hedgehog ι | x.val i ≠ 0}
  have ho (i) : IsOpen (U i) := isOpen_ball.union
    (isOpen_ne_fun ((continuous_coord i).comp continuous_subtypeVal) continuous_const)
  have hc : K ⊆ ⋃ i, U i := by
    intro x _
    obtain ⟨i, t, rfl⟩ := on_spine x
    refine mem_iUnion.mpr ⟨i, ?_⟩
    by_cases ht : t = 0
    · left
      rw [mem_ball, height, ht]
      exact unitInterval.coe_pos.mpr (bot_lt_iff_ne_bot.mpr hu)
    · exact .inr ((segment_coord i t).trans_ne (unitInterval.coe_ne_zero.mpr ht))
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover U ho hc
  obtain ⟨i, hi⟩ := s.finite_toSet.exists_notMem
  refine ⟨i, fun hx ↦ ?_⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hs hx)
  obtain ⟨hjs, hjU⟩ := mem_iUnion.mp hj
  rcases hjU with h | h
  · rw [mem_ball, height] at h
    exact (lt_irrefl _ h)
  · exact hi (index_eq h ▸ hjs)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0692

end
end _Consolidated_007

-- Source: TbeOp0906/Selection.lean
section _Consolidated_008

/-!
# Weak selections and weak orderability of Ψ-spaces

Two general facts about the space `PsiSpace 𝒜` of an almost disjoint family `𝒜` on `ℕ`.

* `PsiSpace.hasWeakSelection_of_aligned`: a tournament on `ℕ` (a relation choosing one element
  of each pair) extends to a continuous weak selection on `PsiSpace 𝒜` when any two members of
  `𝒜` are almost aligned and every natural number is almost aligned with every member.
* `PsiSpace.not_isWeaklyOrderable`: if for every strict linear order `r` on `ℕ` two distinct
  members `S₀`, `S₁` of `𝒜` can be found such that every element of `S₀ ∪ S₁` has only finitely
  many `r`-predecessors (or only finitely many `r`-successors) in `S₀ ∪ S₁`, then
  `PsiSpace 𝒜` is not weakly orderable.

Both follow Hrušák and Martínez-Ruiz (*Selections and weak orderability*, Fund. Math. 203,
2009): Lemma 2.1 and the proof of Theorem 2.7.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0906

open TopologyByExample.OpenProblems

/-- A relation `R` decides every pair of distinct points one way: `R p q` says that `q` is the
point chosen from `{p, q}`. -/
def IsTournament {X : Type*} (R : X → X → Prop) : Prop :=
  ∀ p q, p ≠ q → (R p q ↔ ¬ R q p)

/-- A tournament whose choices are locally constant off the diagonal gives a continuous weak
selection. -/
theorem hasWeakSelection_of_tournament {X : Type} [TopologicalSpace X] (R : X → X → Prop)
    (hR : IsTournament R)
    (hloc : ∀ p q, p ≠ q → R p q → ∀ᶠ z in 𝓝 (p, q), R z.1 z.2 ∧ z.1 ≠ z.2) :
    HasWeakSelection X := by
  classical
  let f : X × X → X := fun z => if R z.1 z.2 then z.2 else z.1
  refine ⟨f, ?_, ?_, ?_⟩
  · refine continuous_iff_continuousAt.mpr fun ⟨p, q⟩ => ?_
    change Tendsto f (𝓝 (p, q)) (𝓝 (f (p, q)))
    by_cases hpq : p = q
    · subst hpq
      have hfp : f (p, p) = p := by simp only [f]; split_ifs <;> rfl
      rw [hfp]
      intro U hU
      have h1 : ∀ᶠ z in 𝓝 (p, p), z.1 ∈ U := (continuous_fst.tendsto (p, p)) hU
      have h2 : ∀ᶠ z in 𝓝 (p, p), z.2 ∈ U := (continuous_snd.tendsto (p, p)) hU
      rw [mem_map]
      filter_upwards [h1, h2] with z hz1 hz2
      simp only [Set.mem_preimage, f]
      split_ifs <;> assumption
    · by_cases h : R p q
      · have hev := hloc p q hpq h
        have : f =ᶠ[𝓝 (p, q)] Prod.snd := by
          filter_upwards [hev] with z hz
          simp [f, hz.1]
        have hfp : f (p, q) = q := by simp [f, h]
        rw [hfp]
        exact (continuous_snd.tendsto (p, q)).congr' this.symm
      · have hqp : R q p := by
          by_contra h'
          exact h ((hR p q hpq).mpr h')
        have hev := hloc q p (Ne.symm hpq) hqp
        have hsw : Tendsto Prod.swap (𝓝 (p, q)) (𝓝 (q, p)) := continuous_swap.tendsto (p, q)
        have hev' := hsw.eventually hev
        have : f =ᶠ[𝓝 (p, q)] Prod.fst := by
          filter_upwards [hev'] with z hz
          have hne : z.1 ≠ z.2 := fun h => hz.2 h.symm
          have : ¬ R z.1 z.2 := fun h' => ((hR z.1 z.2 hne).mp h') hz.1
          simp [f, this]
        have hfp : f (p, q) = p := by simp [f, h]
        rw [hfp]
        exact (continuous_fst.tendsto (p, q)).congr' this.symm
  · intro x y
    by_cases hxy : x = y
    · subst hxy; rfl
    · by_cases h : R x y
      · have : ¬ R y x := (hR x y hxy).mp h
        simp [f, h, this]
      · have : R y x := by
          by_contra h'
          exact h ((hR x y hxy).mpr h')
        simp [f, h, this]
  · intro x y
    by_cases h : R x y <;> simp [f, h]

/-- `S'` almost dominates `S` for the tournament `T`: off a finite set, every element of `S`
chooses every element of `S'`. -/
def Dom (T : ℕ → ℕ → Prop) (S S' : Set ℕ) : Prop :=
  ∃ F : Set ℕ, F.Finite ∧ ∀ x ∈ S, ∀ y ∈ S', x ∉ F → y ∉ F → T x y

namespace PsiSpace

open TopologyByExample.PsiSpace

variable {𝒜 : Set (Set ℕ)} (T : ℕ → ℕ → Prop)

/-- The extension of a tournament `T` on `ℕ` to the points of `PsiSpace 𝒜`. -/
def ext : TopologyByExample.PsiSpace 𝒜 → TopologyByExample.PsiSpace 𝒜 → Prop
  | nat m, nat n => T m n
  | nat m, point S => {x ∈ S.val | ¬ T m x}.Finite
  | point S, nat m => ¬ {x ∈ S.val | ¬ T m x}.Finite
  | point S, point S' => Dom T S S'

variable {T}

theorem mem_basic_iff {A : 𝒜} {F : Finset ℕ} {z : TopologyByExample.PsiSpace 𝒜} :
    z ∈ basic A F ↔ z = point A ∨ ∃ x ∈ A.val, x ∉ F ∧ z = nat x := by
  constructor
  · rintro (h | ⟨x, ⟨hx, hxF⟩, rfl⟩)
    · exact Or.inl h
    · exact Or.inr ⟨x, hx, hxF, rfl⟩
  · rintro (rfl | ⟨x, hx, hxF, rfl⟩)
    · exact mem_basic A F
    · exact inl_mem_basic_iff.mpr ⟨hx, hxF⟩

theorem nat_mem_nhds (n : ℕ) : ({nat n} : Set (TopologyByExample.PsiSpace 𝒜)) ∈ 𝓝 (nat n) :=
  (isOpen_singleton_nat n).mem_nhds rfl

theorem basic_mem_nhds (A : 𝒜) (F : Finset ℕ) : basic A F ∈ 𝓝 (point A) :=
  (isOpen_basic A F).mem_nhds (mem_basic A F)

/-- **Extension lemma.** If members of `𝒜` are infinite and almost disjoint, any two of them are
almost aligned, and every natural number is almost aligned with every member, then the
tournament `T` extends to a continuous weak selection on `PsiSpace 𝒜`. -/
theorem hasWeakSelection_of_aligned (hT : IsTournament T) (hinf : ∀ S ∈ 𝒜, S.Infinite)
    (had : 𝒜.Pairwise fun S S' => (S ∩ S').Finite)
    (h1 : ∀ S ∈ 𝒜, ∀ S' ∈ 𝒜, S ≠ S' → Dom T S S' ∨ Dom T S' S)
    (h2 : ∀ m, ∀ S ∈ 𝒜, {x ∈ S | ¬ T m x}.Finite ∨ {x ∈ S | ¬ T x m}.Finite) :
    HasWeakSelection (TopologyByExample.PsiSpace 𝒜) := by
  classical
  -- both dominations cannot hold between distinct members
  have hdom2 : ∀ S ∈ 𝒜, ∀ S' ∈ 𝒜, S ≠ S' → Dom T S S' → ¬ Dom T S' S := by
    rintro S hS S' hS' hne ⟨F, hF, hFd⟩ ⟨G, hG, hGd⟩
    obtain ⟨x, hxS, hx⟩ := (hinf S hS).exists_notMem_finite (hF.union hG)
    obtain ⟨y, hyS', hy⟩ := (hinf S' hS').exists_notMem_finite ((hF.union hG).insert x)
    simp only [mem_union, mem_insert_iff, not_or] at hx hy
    have h1 := hFd x hxS y hyS' hx.1 hy.2.1
    have h2 := hGd y hyS' x hxS hy.2.2 hx.2
    exact ((hT x y (Ne.symm hy.1)).mp h1) h2
  apply hasWeakSelection_of_tournament (ext T)
  · rintro (m | ⟨S, hS⟩) (n | ⟨S', hS'⟩) hne
    · exact hT m n (fun h => hne (by rw [h]))
    · simp [ext]
    · simp [ext]
    · have hne' : S ≠ S' := fun h => hne (by subst h; rfl)
      simp only [ext]
      constructor
      · exact hdom2 S hS S' hS' hne'
      · intro h
        exact (h1 S hS S' hS' hne').resolve_right h
  · rintro (m | ⟨S, hS⟩) (n | ⟨S', hS'⟩) hne hR
    · filter_upwards [prod_mem_nhds (nat_mem_nhds m) (nat_mem_nhds n)] with z hz
      obtain ⟨h1, h2⟩ := hz
      rw [mem_singleton_iff.mp h1, mem_singleton_iff.mp h2]
      exact ⟨hR, hne⟩
    · -- nat m, point S
      simp only [ext] at hR
      let F : Finset ℕ := insert m hR.toFinset
      filter_upwards [prod_mem_nhds (nat_mem_nhds m) (basic_mem_nhds ⟨S', hS'⟩ F)] with z hz
      obtain ⟨h1, h2⟩ := hz
      rw [mem_singleton_iff.mp h1]
      rcases mem_basic_iff.mp h2 with h | ⟨x, hx, hxF, h⟩
      · rw [h]; exact ⟨hR, by simp⟩
      · rw [h]
        simp only [F, Finset.mem_insert, Set.Finite.mem_toFinset, mem_ofPred_eq, not_or,
          not_and, not_not] at hxF
        refine ⟨hxF.2 hx, ?_⟩
        intro he
        exact hxF.1 (TopologyByExample.PsiSpace.nat.inj he).symm
    · -- point S, nat m
      simp only [ext] at hR
      have hfin : {x ∈ S | ¬ T x n}.Finite := (h2 n S hS).resolve_left hR
      let F : Finset ℕ := insert n hfin.toFinset
      filter_upwards [prod_mem_nhds (basic_mem_nhds ⟨S, hS⟩ F) (nat_mem_nhds n)] with z hz
      obtain ⟨h1, h2⟩ := hz
      rw [mem_singleton_iff.mp h2]
      rcases mem_basic_iff.mp h1 with h | ⟨x, hx, hxF, h⟩
      · rw [h]; exact ⟨hR, by simp⟩
      · rw [h]
        simp only [F, Finset.mem_insert, Set.Finite.mem_toFinset, mem_ofPred_eq, not_or,
          not_and, not_not] at hxF
        refine ⟨hxF.2 hx, ?_⟩
        intro he
        exact hxF.1 (TopologyByExample.PsiSpace.nat.inj he)
    · -- point S, point S'
      have hne' : S ≠ S' := fun h => hne (by subst h; rfl)
      simp only [ext] at hR
      obtain ⟨F₀, hF₀, hd⟩ := hR
      have hI : (S ∩ S').Finite := had hS hS' hne'
      let F : Finset ℕ := (hF₀.union hI).toFinset
      filter_upwards [prod_mem_nhds (basic_mem_nhds ⟨S, hS⟩ F)
        (basic_mem_nhds ⟨S', hS'⟩ F)] with z hz
      obtain ⟨h1, h2⟩ := hz
      have hFm : ∀ x, x ∉ F → x ∉ F₀ ∧ x ∉ S ∩ S' := fun x hx => by
        simpa [F, not_or] using hx
      rcases mem_basic_iff.mp h1 with ha | ⟨x, hx, hxF, ha⟩ <;>
        rcases mem_basic_iff.mp h2 with hb | ⟨y, hy, hyF, hb⟩ <;> rw [ha, hb]
      · exact ⟨⟨F₀, hF₀, hd⟩, fun h => hne' (by simpa using h)⟩
      · -- point S, nat y
        refine ⟨?_, by simp⟩
        simp only [ext]
        intro hfin
        apply (hinf S hS).sdiff (hF₀.insert y) |>.not_finite
        apply hfin.subset
        rintro x ⟨hxS, hxn⟩
        simp only [mem_insert_iff, not_or] at hxn
        refine ⟨hxS, fun hyx => ?_⟩
        exact ((hT x y hxn.1).mp (hd x hxS y hy hxn.2 (hFm y hyF).1)) hyx
      · -- nat x, point S'
        refine ⟨?_, by simp⟩
        simp only [ext]
        apply (hF₀.insert x).subset
        rintro y ⟨hyS', hyn⟩
        by_contra hyF
        simp only [mem_insert_iff, not_or] at hyF
        exact hyn (hd x hx y hyS' (hFm x hxF).1 hyF.2)
      · refine ⟨hd x hx y hy (hFm x hxF).1 (hFm y hyF).1, ?_⟩
        intro he
        have hxy := TopologyByExample.PsiSpace.nat.inj he
        subst hxy
        exact (hFm x hxF).2 ⟨hx, hy⟩

/-- `W` is *upward-finite* for `r`: each of its elements has finitely many `r`-predecessors
in `W`. -/
def FinPred (r : ℕ → ℕ → Prop) (W : Set ℕ) : Prop :=
  ∀ y ∈ W, {x ∈ W | r x y}.Finite

/-- The core of the non-orderability argument, for a strict linear order `lt` on the space whose
rays are open, and two members with `point S₀ < point S₁`. -/
theorem false_of_lt {lt : TopologyByExample.PsiSpace 𝒜 → TopologyByExample.PsiSpace 𝒜 → Prop}
    (hirr : ∀ a, ¬ lt a a) (htr : ∀ a b c, lt a b → lt b c → lt a c)
    (htot : ∀ a b, a ≠ b → lt a b ∨ lt b a)
    (hopen : ∀ a, IsOpen {y | lt y a} ∧ IsOpen {y | lt a y})
    {S₀ S₁ : Set ℕ} (h₀ : S₀ ∈ 𝒜) (h₁ : S₁ ∈ 𝒜) (hinf₀ : S₀.Infinite) (hinf₁ : S₁.Infinite)
    (hfp : FinPred (fun m n => lt (nat m) (nat n)) (S₀ ∪ S₁))
    (hlt : lt (point ⟨S₀, h₀⟩) (point ⟨S₁, h₁⟩)) : False := by
  by_cases hy : ∃ y ∈ S₀ ∪ S₁, lt (point ⟨S₀, h₀⟩) (nat y)
  · obtain ⟨y, hyW, hly⟩ := hy
    have hU := (hopen (nat y)).1 ⟨S₀, h₀⟩ hly
    apply hinf₀ (((hU.union (hfp y hyW))).subset _)
    intro x hx
    by_cases hxy : lt (nat x) (nat y)
    · exact Or.inr ⟨Or.inl hx, hxy⟩
    · exact Or.inl ⟨hx, hxy⟩
  · push Not at hy
    have hV := (hopen (point ⟨S₀, h₀⟩)).2 ⟨S₁, h₁⟩ hlt
    apply hinf₁ (hV.subset _)
    intro x hx
    refine ⟨hx, fun hgt => ?_⟩
    have h' : lt (nat x) (point ⟨S₀, h₀⟩) :=
      (htot _ _ (by simp)).resolve_right (hy x (Or.inr hx))
    exact hirr _ (htr _ _ _ h' hgt)

/-- A strict linear order on `ℕ`, as a relation. -/
structure IsStrictLinear (r : ℕ → ℕ → Prop) : Prop where
  irrefl : ∀ a, ¬ r a a
  trans : ∀ a b c, r a b → r b c → r a c
  total : ∀ a b, a ≠ b → r a b ∨ r b a

/-- **Non-orderability criterion** (Hrušák–Martínez-Ruiz, proof of Theorem 2.7). -/
theorem not_isWeaklyOrderable (hinf : ∀ S ∈ 𝒜, S.Infinite)
    (h : ∀ r : ℕ → ℕ → Prop, IsStrictLinear r → ∃ S₀ ∈ 𝒜, ∃ S₁ ∈ 𝒜, S₀ ≠ S₁ ∧
      (FinPred r (S₀ ∪ S₁) ∨ FinPred (fun a b => r b a) (S₀ ∪ S₁))) :
    ¬ IsWeaklyOrderable (TopologyByExample.PsiSpace 𝒜) := by
  rintro ⟨o, ho⟩
  let := o
  -- the argument for a strict order `lt` on the space with open rays
  have key : ∀ lt : TopologyByExample.PsiSpace 𝒜 → TopologyByExample.PsiSpace 𝒜 → Prop,
      (∀ a, ¬ lt a a) → (∀ a b c, lt a b → lt b c → lt a c) →
      (∀ a b, a ≠ b → lt a b ∨ lt b a) →
      (∀ a, IsOpen {y | lt y a} ∧ IsOpen {y | lt a y}) →
      ∀ S₀ ∈ 𝒜, ∀ S₁ ∈ 𝒜, S₀ ≠ S₁ →
      FinPred (fun m n => lt (nat m) (nat n)) (S₀ ∪ S₁) → False := by
    intro lt hirr htr htot hopen S₀ h₀ S₁ h₁ hne hfp
    have hne' : point (𝒜 := 𝒜) ⟨S₀, h₀⟩ ≠ point ⟨S₁, h₁⟩ := by
      intro he
      exact hne (congrArg Subtype.val (TopologyByExample.PsiSpace.point.inj he))
    rcases htot _ _ hne' with hlt | hlt
    · exact false_of_lt hirr htr htot hopen h₀ h₁ (hinf _ h₀) (hinf _ h₁) hfp hlt
    · exact false_of_lt hirr htr htot hopen h₁ h₀ (hinf _ h₁) (hinf _ h₀)
        (by rwa [union_comm]) hlt
  have hr : IsStrictLinear fun m n => (nat m : TopologyByExample.PsiSpace 𝒜) < nat n :=
    ⟨fun a => lt_irrefl _, fun a b c => lt_trans,
      fun a b hab => lt_or_gt_of_ne (fun he => hab (TopologyByExample.PsiSpace.nat.inj he))⟩
  obtain ⟨S₀, h₀, S₁, h₁, hne, hfp | hfp⟩ := h _ hr
  · exact key (· < ·) (fun a => lt_irrefl a) (fun a b c => lt_trans)
      (fun a b hab => lt_or_gt_of_ne hab) (fun a => ⟨(ho a).1, (ho a).2⟩) S₀ h₀ S₁ h₁ hne hfp
  · exact key (fun a b => b < a) (fun a => lt_irrefl a) (fun a b c h1 h2 => lt_trans h2 h1)
      (fun a b hab => (lt_or_gt_of_ne hab).symm) (fun a => ⟨(ho a).2, (ho a).1⟩)
      S₀ h₀ S₁ h₁ hne hfp

end PsiSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp0906

end
end _Consolidated_008

-- Source: TbeOp1153/Criterion.lean
section _Consolidated_009

/-!
# Minimality of groups inside compact groups

Two halves of a criterion going back to R. M. Stephenson (*Minimal topological groups*,
Math. Ann. 192 (1971), 193–195; not read) for subgroups of a compact Hausdorff group, in the
generality needed for TBE-OP-1153. The special case for dense subgroups of compact abelian groups
is quoted, without proof, by D. L. Grant and W. W. Comfort, *Products and cardinal invariants of
minimal topological groups*, Canad. Math. Bull. 29 (1986), 44–49, §4, p. 47 (read). The proofs
here follow an argument proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on
this problem, and checked by the agents and by Lean.

* `isMinimalGroup_of_forall_closedSubgroup`: if `f : D →* K` is an injective inducing hom into a
  compact Hausdorff group and every nontrivial closed subgroup of `K` contains `f d` for some
  `d ≠ 1`, then `D` is minimal. (If `σ` is a coarser Hausdorff group topology on `D`, the cluster
  points of `f` along the `σ`-neighbourhoods of `1` form a closed subgroup meeting the image of `f`
  only in `1`; so `1` is the only one, and compactness gives convergence.)
* `not_isMinimalGroup_of_closedSubgroup`: if `f : D →* K` is continuous with dense range and a
  nontrivial closed normal subgroup `N` of `K` meets the image of `f` only in `1`, then `D` is not
  minimal: the topology induced by `D → K ⧸ N` is a strictly coarser Hausdorff group topology.

Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1153

open Topology Filter Set Function TopologyByExample.OpenProblems

variable {D K : Type*} [Group D] [Group K] [TopologicalSpace K] [IsTopologicalGroup K]

/-- If `f : D →* K` maps into a compact group, every open set of the group topology of `D` is a
preimage of an open set of `K`, and every nontrivial closed subgroup of `K` contains a nontrivial
value of `f`, then `f` tends to `1` along the neighbourhoods of `1`. -/
theorem tendsto_one_of_forall_closedSubgroup [TopologicalSpace D] [IsTopologicalGroup D]
    [T2Space D] [CompactSpace K] (f : D →* K)
    (hopen : ∀ V : Set D, IsOpen V → ∃ O : Set K, IsOpen O ∧ f ⁻¹' O = V)
    (h : ∀ H : Subgroup K, IsClosed (H : Set K) → H ≠ ⊥ → ∃ d, d ≠ 1 ∧ f d ∈ H) :
    Tendsto f (𝓝 1) (𝓝 1) := by
  have key : ∀ a : K, MapClusterPt a (𝓝 1) f ↔ ∀ U ∈ 𝓝 (1 : D), a ∈ closure (f '' U) := by
    intro a
    simp only [MapClusterPt, mem_closure_iff_clusterPt]
    refine ⟨fun ha U hU => ha.mono (by simpa using image_mem_map hU), fun ha => ?_⟩
    rw [clusterPt_iff_forall_mem_closure]
    intro s hs
    obtain ⟨U, hU, hUs⟩ := mem_map_iff_exists_image.mp hs
    exact closure_mono hUs (mem_closure_iff_clusterPt.mpr (ha U hU))
  let M : Subgroup K :=
    { carrier := {a | ∀ U ∈ 𝓝 (1 : D), a ∈ closure (f '' U)}
      one_mem' := fun U hU => subset_closure ⟨1, mem_of_mem_nhds hU, map_one f⟩
      mul_mem' := by
        intro a b ha hb U hU
        obtain ⟨V, hV, hVV⟩ := exists_nhds_one_split hU
        refine map_mem_closure₂ continuous_mul (ha V hV) (hb V hV) ?_
        rintro _ ⟨u, hu, rfl⟩ _ ⟨v, hv, rfl⟩
        exact ⟨u * v, hVV u hu v hv, map_mul f u v⟩
      inv_mem' := by
        intro a ha U hU
        refine map_mem_closure continuous_inv (ha _ (inv_mem_nhds_one D hU)) ?_
        rintro _ ⟨u, hu, rfl⟩
        exact ⟨u⁻¹, hu, map_inv f u⟩ }
  have hMc : IsClosed (M : Set K) := by
    have : (M : Set K) = {a | MapClusterPt a (𝓝 1) f} := by
      ext a; exact (key a).symm
    rw [this]; exact isClosed_setOfPred_clusterPt
  have hMf : ∀ d, f d ∈ M → d = 1 := by
    intro d hd
    by_contra hd1
    obtain ⟨U, V, hU, hV, h1U, hdV, hUV⟩ := t2_separation (Ne.symm hd1)
    obtain ⟨O, hO, rfl⟩ := hopen V hV
    obtain ⟨_, hxO, ⟨u, hu, rfl⟩⟩ :=
      mem_closure_iff.mp (hd U (hU.mem_nhds h1U)) O hO hdV
    exact hUV.ne_of_mem hu hxO rfl
  have hM : M = ⊥ := by
    by_contra hne
    obtain ⟨d, hd1, hdM⟩ := h M hMc hne
    exact hd1 (hMf d hdM)
  refine tendsto_nhds_of_unique_mapClusterPt fun a ha => ?_
  have : a ∈ M := (key a).mp ha
  rw [hM] at this
  exact this

/-- A Hausdorff group topology `s` that is coarser than a group topology `t` for which
`f : D →* K` is inducing equals `t`, under the hypothesis of
`tendsto_one_of_forall_closedSubgroup`. -/
theorem eq_of_forall_closedSubgroup [CompactSpace K] (f : D →* K)
    (s t : TopologicalSpace D) (hsg : @IsTopologicalGroup D s _) (hs2 : @T2Space D s)
    (htg : @IsTopologicalGroup D t _) (hf : @IsInducing D K t _ f) (hle : t ≤ s)
    (h : ∀ H : Subgroup K, IsClosed (H : Set K) → H ≠ ⊥ → ∃ d, d ≠ 1 ∧ f d ∈ H) :
    s = t := by
  have hopen : ∀ V : Set D, IsOpen[s] V → ∃ O : Set K, IsOpen O ∧ f ⁻¹' O = V := fun V hV =>
    (@IsInducing.isOpen_iff D K f _ t hf V).mp (hle V hV)
  have htend := @tendsto_one_of_forall_closedSubgroup D K _ _ _ _ s hsg hs2 _ f hopen h
  refine @IsTopologicalGroup.ext D _ s t hsg htg (le_antisymm ?_ (@nhds_mono D t s 1 hle))
  rw [@IsInducing.nhds_eq_comap D K f _ t hf 1, map_one]
  exact htend.le_comap

/-- **Minimality criterion.** Let `f : D →* K` be an injective inducing homomorphism into a
compact Hausdorff group. If every nontrivial closed subgroup of `K` contains `f d` for some
`d ≠ 1`, then `D` is a minimal group. -/
theorem isMinimalGroup_of_forall_closedSubgroup [t : TopologicalSpace D] [CompactSpace K]
    [T2Space K] (f : D →* K) (hf : IsInducing f) (hinj : Injective f)
    (h : ∀ H : Subgroup K, IsClosed (H : Set K) → H ≠ ⊥ → ∃ d, d ≠ 1 ∧ f d ∈ H) :
    IsMinimalGroup D := by
  have htg : IsTopologicalGroup D := hf.isTopologicalGroup f
  have ht2 : T2Space D := (IsEmbedding.mk hf hinj).t2Space
  exact ⟨htg, ht2, fun σ hle hσg hσ2 =>
    eq_of_forall_closedSubgroup f σ t hσg hσ2 htg hf hle h⟩

/-- **Non-minimality criterion.** Let `f : D →* K` be a continuous homomorphism with dense range
into a Hausdorff topological group. If a nontrivial closed normal subgroup `N` of `K` meets the
image of `f` only in `1`, then `D` is not a minimal group. -/
theorem not_isMinimalGroup_of_closedSubgroup [t : TopologicalSpace D] [T2Space K] (f : D →* K)
    (hc : Continuous f) (hd : DenseRange f) (N : Subgroup K) [N.Normal]
    (hN : IsClosed (N : Set K)) (hne : N ≠ ⊥) (hmeet : ∀ d, f d ∈ N → d = 1) :
    ¬ IsMinimalGroup D := by
  rintro ⟨-, -, hmin⟩
  have : IsClosed (N : Set K) := hN
  let g : D →* K ⧸ N := (QuotientGroup.mk' N).comp f
  have ginj : Injective g := by
    rw [injective_iff_map_eq_one]
    intro a ha
    exact hmeet a ((QuotientGroup.eq_one_iff _).mp ha)
  have htg' : @IsTopologicalGroup D (TopologicalSpace.induced g inferInstance) _ :=
    isTopologicalGroup_induced g
  have ht2' : @T2Space D (TopologicalSpace.induced g inferInstance) := by
    let : TopologicalSpace D := TopologicalSpace.induced g inferInstance
    exact (IsEmbedding.mk (IsInducing.induced g) ginj).t2Space
  have hle : t ≤ TopologicalSpace.induced g inferInstance :=
    (continuous_iff_le_induced (t₁ := t)).mp (QuotientGroup.continuous_mk.comp hc)
  have heq := hmin _ hle htg' ht2'
  have hnhds : @nhds D t 1 = comap g (𝓝 (g 1)) := by
    rw [← heq]; exact nhds_induced g 1
  obtain ⟨⟨a, haN⟩, ha1⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hne
  have ha1' : (1 : K) ≠ a := fun h => ha1 (Subtype.ext h.symm)
  obtain ⟨U, V, hU, hV, h1U, haV, hUV⟩ := t2_separation ha1'
  have hfU : f ⁻¹' U ∈ @nhds D t 1 :=
    hc.continuousAt.preimage_mem_nhds (by rw [map_one]; exact hU.mem_nhds h1U)
  rw [hnhds] at hfU
  obtain ⟨W, hW, hWU⟩ := mem_comap.mp hfU
  have hmk : Tendsto (QuotientGroup.mk : K → K ⧸ N) (𝓝 a) (𝓝 1) := by
    have := (QuotientGroup.continuous_mk (N := N)).tendsto a
    rwa [(QuotientGroup.eq_one_iff a).mpr haN] at this
  have hW' : (QuotientGroup.mk : K → K ⧸ N) ⁻¹' W ∈ 𝓝 a := hmk (by simpa [g] using hW)
  obtain ⟨_, ⟨hxW, hxV⟩, ⟨d, rfl⟩⟩ :=
    mem_closure_iff_nhds.mp (hd a) _ (inter_mem hW' (hV.mem_nhds haV))
  have hdU : f d ∈ U := hWU (show g d ∈ W from hxW)
  exact hUV.ne_of_mem hdU hxV rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp1153

end
end _Consolidated_009

-- Source: TbeOp1852/Rudin.lean
section _Consolidated_010

/-!
# Rudin sets and well-filtered spaces

For a family `𝒦` of compact sets in a topological space, a closed set `A` is *minimal meeting*
`𝒦` if it meets every member of `𝒦` and no smaller closed set does. When `𝒦` is a nonempty
filtered family of nonempty compact saturated sets these are the closed *Rudin sets* of
Xu, Shen, Xi and Zhao (Topology Appl. 282 (2020)), in the form used by Zhengmao He (preprint,
*A study for well-filtered spaces*, arXiv:2611.01518, Definition 3.1).

* `exists_isMinimalMeeting`: every closed set meeting each member of a family of compact sets
  contains a minimal one (Zorn's lemma; the family need not be filtered).
* `IsMinimalMeeting.closure_inter_eq`: for a filtered family, `closure (A ∩ K) = A` for every
  member `K` (He's Lemma 3.2).
* `isWellFilteredSpace_of_forall_isMinimalMeeting`: if every closed Rudin set is the closure of
  a point, the space is well-filtered.
* `exists_closure_singleton_eq_of_isWellFilteredSpace`: conversely, in a well-filtered space
  every closed set minimal meeting a nonempty filtered family of compact sets is the closure
  of a point.

The two last results are the two directions of the criterion of Xu, Shen, Xi and Zhao (He's
Theorem 3.3, quoted there without proof). They are proved here by the standard arguments,
reconstructed for this file (the paper of Xu, Shen, Xi and Zhao was not consulted). Neither
direction needs the `T₀` axiom; the well-filtered notion is the catalogue's
`IsWellFilteredSpace` (filtered families of compact sets equal to the intersection of their
open neighbourhoods).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1852

open TopologyByExample.OpenProblems

/-- A family of sets is *filtered* if any two members contain a third. -/
def FilteredFamily {α : Type*} (𝒦 : Set (Set α)) : Prop :=
  ∀ K₁ ∈ 𝒦, ∀ K₂ ∈ 𝒦, ∃ K₃ ∈ 𝒦, K₃ ⊆ K₁ ∩ K₂

/-- A finite subset of a nonempty directed set has an upper bound in the set. -/
theorem exists_ub_of_finset_of_directedOn {α : Type*} {r : α → α → Prop}
    (htrans : ∀ a b c, r a b → r b c → r a c) {s : Set α} (hs : DirectedOn r s)
    (hne : s.Nonempty) (u : Finset s) : ∃ b ∈ s, ∀ i ∈ u, r i b := by
  classical
  induction u using Finset.induction_on with
  | empty => exact ⟨hne.some, hne.some_mem, by simp⟩
  | insert a u _ ih =>
    obtain ⟨b, hb, hub⟩ := ih
    obtain ⟨c, hc, hac, hbc⟩ := hs a a.property b hb
    refine ⟨c, hc, fun i hi ↦ ?_⟩
    rcases Finset.mem_insert.1 hi with rfl | hi
    · exact hac
    · exact htrans _ _ _ (hub i hi) hbc

variable {X : Type*} [TopologicalSpace X]

/-- `A` is a closed set meeting every member of `𝒦`, and no closed proper subset of `A` meets
every member of `𝒦`. -/
def IsMinimalMeeting (𝒦 : Set (Set X)) (A : Set X) : Prop :=
  IsClosed A ∧ (∀ K ∈ 𝒦, (A ∩ K).Nonempty) ∧
    ∀ C : Set X, IsClosed C → C ⊆ A → (∀ K ∈ 𝒦, (C ∩ K).Nonempty) → C = A

/-- A closed set meeting every member of a family of compact sets contains a closed set minimal
with this property. -/
theorem exists_isMinimalMeeting {𝒦 : Set (Set X)} (h𝒦 : ∀ K ∈ 𝒦, IsCompact K) {F : Set X}
    (hF : IsClosed F) (hFK : ∀ K ∈ 𝒦, (F ∩ K).Nonempty) : ∃ A ⊆ F, IsMinimalMeeting 𝒦 A := by
  let S : Set (Set X) := {C | IsClosed C ∧ ∀ K ∈ 𝒦, (C ∩ K).Nonempty}
  have hchain : ∀ c ⊆ S, IsChain (· ⊆ ·) c → c.Nonempty → ∃ lb ∈ S, ∀ s ∈ c, lb ⊆ s := by
    intro c hcS hc hne
    have hdir : DirectedOn (fun a b : Set X ↦ b ⊆ a) c := by
      intro a ha b hb
      by_cases hab : a = b
      · exact ⟨a, ha, subset_rfl, hab ▸ subset_rfl⟩
      rcases hc ha hb hab with h | h
      · exact ⟨a, ha, subset_rfl, h⟩
      · exact ⟨b, hb, h, subset_rfl⟩
    refine ⟨⋂₀ c, ⟨isClosed_sInter fun C hC ↦ (hcS hC).1, fun K hK ↦ ?_⟩,
      fun C hC ↦ sInter_subset_of_mem hC⟩
    have : (K ∩ ⋂ C : c, (C : Set X)).Nonempty := by
      refine (h𝒦 K hK).inter_iInter_nonempty _ (fun C ↦ (hcS C.property).1) fun u ↦ ?_
      obtain ⟨C₀, hC₀, hC₀u⟩ :=
        exists_ub_of_finset_of_directedOn (fun _ _ _ h₁ h₂ ↦ h₂.trans h₁) hdir hne u
      obtain ⟨x, hxC, hxK⟩ := (hcS hC₀).2 K hK
      exact ⟨x, hxK, mem_iInter₂.2 fun i hi ↦ hC₀u i hi hxC⟩
    obtain ⟨x, hxK, hx⟩ := this
    exact ⟨x, mem_sInter.2 fun C hC ↦ mem_iInter.1 hx ⟨C, hC⟩, hxK⟩
  obtain ⟨A, hAF, hmin⟩ := zorn_superset_nonempty S hchain F ⟨hF, hFK⟩
  exact ⟨A, hAF, hmin.prop.1, hmin.prop.2, fun C hC hCA hCK ↦
    subset_antisymm hCA (hmin.2 ⟨hC, hCK⟩ hCA)⟩

/-- He's Lemma 3.2: a closed set minimal meeting a filtered family is the closure of its
intersection with any member of the family. -/
theorem IsMinimalMeeting.closure_inter_eq {𝒦 : Set (Set X)} {A K₀ : Set X}
    (hA : IsMinimalMeeting 𝒦 A) (h𝒦 : FilteredFamily 𝒦) (hK₀ : K₀ ∈ 𝒦) :
    closure (A ∩ K₀) = A := by
  refine hA.2.2 _ isClosed_closure (closure_minimal inter_subset_left hA.1) fun K hK ↦ ?_
  obtain ⟨K₁, hK₁, hsub⟩ := h𝒦 K₀ hK₀ K hK
  obtain ⟨a, haA, haK₁⟩ := hA.2.1 K₁ hK₁
  exact ⟨a, subset_closure ⟨haA, (hsub haK₁).1⟩, (hsub haK₁).2⟩

/-- A saturated set (in the catalogue's sense) contains every point whose closure meets it. -/
theorem IsSaturatedSet.mem_of_mem_closure_singleton {K : Set X} (hK : IsSaturatedSet K)
    {x y : X} (hyK : y ∈ K) (hy : y ∈ closure ({x} : Set X)) : x ∈ K := by
  rw [IsSaturatedSet, ← nhdsKer_def] at hK
  rw [hK]
  exact mem_nhdsKer_iff_specializes.2 ⟨y, hyK, specializes_iff_mem_closure.2 hy⟩

/-- The intersection of the open neighbourhoods of a set is saturated. -/
theorem isSaturatedSet_nhdsKer (s : Set X) : IsSaturatedSet (nhdsKer s) := by
  rw [IsSaturatedSet, ← nhdsKer_def, nhdsKer_nhdsKer]

/-- If every closed Rudin set (a nonempty closed set minimal meeting a nonempty filtered family
of nonempty compact saturated sets) is the closure of a point, the space is well-filtered: the
direction of the Xu–Shen–Xi–Zhao criterion (He's Theorem 3.3) used for products. -/
theorem isWellFilteredSpace_of_forall_isMinimalMeeting
    (h : ∀ (𝒦 : Set (Set X)) (A : Set X), 𝒦.Nonempty →
      (∀ K ∈ 𝒦, K.Nonempty ∧ IsCompact K ∧ IsSaturatedSet K) → FilteredFamily 𝒦 →
      IsMinimalMeeting 𝒦 A → ∃ a, closure ({a} : Set X) = A) :
    IsWellFilteredSpace X := by
  intro ℱ U hne hU hℱ hfilt hsub
  by_contra hno
  push Not at hno
  have hmeet : ∀ K ∈ ℱ, (Uᶜ ∩ K).Nonempty := fun K hK ↦ by
    obtain ⟨x, hxK, hxU⟩ := not_subset.1 (hno K hK)
    exact ⟨x, hxU, hxK⟩
  obtain ⟨A, hAU, hA⟩ :=
    exists_isMinimalMeeting (fun K hK ↦ (hℱ K hK).1) hU.isClosed_compl hmeet
  obtain ⟨a, ha⟩ := h ℱ A hne
    (fun K hK ↦ ⟨(hmeet K hK).mono inter_subset_right, hℱ K hK⟩) hfilt hA
  have haA : a ∈ A := ha ▸ subset_closure rfl
  refine hAU haA (hsub (mem_sInter.2 fun K hK ↦ ?_))
  obtain ⟨y, hyA, hyK⟩ := hA.2.1 K hK
  rw [← ha] at hyA
  exact IsSaturatedSet.mem_of_mem_closure_singleton (hℱ K hK).2 hyK hyA

/-- In a well-filtered space, a closed set minimal meeting a nonempty filtered family of compact
sets is the closure of a point: the other direction of the Xu–Shen–Xi–Zhao criterion. -/
theorem exists_closure_singleton_eq_of_isWellFilteredSpace (hX : IsWellFilteredSpace X)
    {𝒦 : Set (Set X)} {A : Set X} (hne : 𝒦.Nonempty) (h𝒦 : ∀ K ∈ 𝒦, IsCompact K)
    (hfilt : FilteredFamily 𝒦) (hA : IsMinimalMeeting 𝒦 A) :
    ∃ a, closure ({a} : Set X) = A := by
  let ℱ : Set (Set X) := (fun K ↦ nhdsKer (A ∩ K)) '' 𝒦
  have key : (A ∩ ⋂₀ ℱ).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    obtain ⟨M, ⟨K, hK, rfl⟩, hMsub⟩ := hX ℱ Aᶜ (hne.image _) hA.1.isOpen_compl
      (by
        rintro _ ⟨K, hK, rfl⟩
        exact ⟨((h𝒦 K hK).inter_left hA.1).nhdsKer, isSaturatedSet_nhdsKer _⟩)
      (by
        rintro _ ⟨K₁, hK₁, rfl⟩ _ ⟨K₂, hK₂, rfl⟩
        obtain ⟨K₃, hK₃, hs⟩ := hfilt K₁ hK₁ K₂ hK₂
        exact ⟨_, ⟨K₃, hK₃, rfl⟩,
          subset_inter (nhdsKer_mono (inter_subset_inter_right _ (hs.trans inter_subset_left)))
            (nhdsKer_mono (inter_subset_inter_right _ (hs.trans inter_subset_right)))⟩)
      (fun x hx hxA ↦ (hemp.subset ⟨hxA, hx⟩ : x ∈ (∅ : Set X)))
    obtain ⟨y, hy⟩ := hA.2.1 K hK
    exact hMsub (subset_nhdsKer hy) hy.1
  obtain ⟨a, haA, haF⟩ := key
  refine ⟨a, hA.2.2 _ isClosed_closure
    (closure_minimal (singleton_subset_iff.2 haA) hA.1) fun K hK ↦ ?_⟩
  obtain ⟨y, ⟨-, hyK⟩, hay⟩ := mem_nhdsKer_iff_specializes.1 (haF _ ⟨K, hK, rfl⟩)
  exact ⟨y, specializes_iff_mem_closure.1 hay, hyK⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1852

end
end _Consolidated_010

-- Source: TbeOp1944/SigmaProduct.lean
section _Consolidated_011

/-!
# Topologies induced by maps into σ-products and into compact groups

Two facts about initial (induced) topologies used for TBE-OP-1944.

* `frechetUrysohnSpace_induced`: if `e : X → ∀ i, K i` takes values in the σ-product (every
  `e x` has finite support) and every factor `K i` is first countable, then `X` with the
  topology induced by `e` is a Fréchet–Urysohn space. This is the familiar fact that σ-products
  of first-countable spaces are Fréchet–Urysohn; we write the argument out: given `x` in the
  closure of `s`, choose `a n ∈ s` whose image lies in the `n`-th basic neighbourhood of `e x` on
  the finite set of coordinates where `e x` or one of the earlier `e (a k)` is nonzero. On every
  other coordinate all the points involved vanish, so `a n → x`.
* `isPrecompactGroup_induced`: a group with the topology induced by a homomorphism into a compact
  abelian topological group is precompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1944.SigmaProduct

open Filter Topology Set TopologyByExample.OpenProblems

variable {X I : Type*} {K : I → Type*} [∀ i, TopologicalSpace (K i)] [∀ i, Zero (K i)]

/-- A topology induced by a map into a σ-product of first-countable spaces is
Fréchet–Urysohn. -/
theorem frechetUrysohnSpace_induced [∀ i, FirstCountableTopology (K i)]
    (e : X → ∀ i, K i) (he : ∀ x, {i | e x i ≠ 0}.Finite) :
    @FrechetUrysohnSpace X (TopologicalSpace.induced e inferInstance) := by
  classical
  let _ : TopologicalSpace X := TopologicalSpace.induced e inferInstance
  refine ⟨fun s x hx => ?_⟩
  have hcont : Continuous e := continuous_induced_dom
  have hx' : e x ∈ closure (e '' s) := image_closure_subset_closure_image hcont ⟨x, hx, rfl⟩
  choose B hB using fun i => (𝓝 (e x i)).exists_antitone_basis
  have hpick : ∀ (F : Finset I) (n : ℕ), ∃ a ∈ s, ∀ i ∈ F, e a i ∈ B i n := by
    intro F n
    have hmem : (Set.pi (F : Set I) fun i => B i n) ∈ 𝓝 (e x) :=
      set_pi_mem_nhds F.finite_toSet fun i _ => (hB i).mem n
    obtain ⟨_, hy, a, ha, rfl⟩ := mem_closure_iff_nhds.1 hx' _ hmem
    exact ⟨a, ha, hy⟩
  choose a has hai using hpick
  let F : ℕ → Finset I := fun n =>
    Nat.rec (motive := fun _ => Finset I) (he x).toFinset
      (fun k Fk => Fk ∪ (he (a Fk k)).toFinset) n
  have hF0 : F 0 = (he x).toFinset := rfl
  have hFs : ∀ n, F (n + 1) = F n ∪ (he (a (F n) n)).toFinset := fun _ => rfl
  have hFmono : ∀ m n, m ≤ n → F m ⊆ F n := by
    intro m n hmn
    induction n, hmn using Nat.le_induction with
    | base => exact subset_rfl
    | succ n _ ih => exact ih.trans (hFs n ▸ Finset.subset_union_left)
  let u : ℕ → X := fun n => a (F n) n
  refine ⟨u, fun n => has _ _, ?_⟩
  rw [nhds_induced, tendsto_comap_iff, tendsto_pi_nhds]
  intro i
  by_cases hi : ∃ m, i ∈ F m
  · obtain ⟨m, hm⟩ := hi
    refine (hB i).toHasBasis.tendsto_right_iff.2 fun k _ => ?_
    rw [eventually_atTop]
    refine ⟨max m k, fun n hn => ?_⟩
    exact (hB i).antitone (le_of_max_le_right hn)
      (hai _ _ i (hFmono m n (le_of_max_le_left hn) hm))
  · push Not at hi
    have hx0 : e x i = 0 := by
      by_contra h
      exact hi 0 (hF0 ▸ (he x).mem_toFinset.2 h)
    have hu0 : ∀ n, e (u n) i = 0 := by
      intro n
      by_contra h
      exact hi (n + 1) (hFs n ▸ Finset.mem_union_right _ ((he _).mem_toFinset.2 h))
    have : (fun n => e (u n) i) = fun _ => e x i := by
      funext n
      rw [hu0, hx0]
    simp only [Function.comp_def]
    rw [this]
    exact tendsto_const_nhds

/-- A commutative group with the topology induced by a homomorphism into a compact abelian
topological group is a precompact group. -/
theorem isPrecompactGroup_induced {G L : Type*} [CommGroup G] [AddCommGroup L] [TopologicalSpace L]
    [IsTopologicalAddGroup L] [CompactSpace L] (e : Additive G →+ L) :
    @IsPrecompactGroup G _
      (TopologicalSpace.induced (fun g => e (Additive.ofMul g)) inferInstance) := by
  classical
  set f : G → L := fun g => e (Additive.ofMul g) with hf_def
  let _ : TopologicalSpace G := TopologicalSpace.induced f inferInstance
  have hf_mul : ∀ a b : G, f (a * b) = f a + f b := fun a b =>
    e.map_add (Additive.ofMul a) (Additive.ofMul b)
  have hf_inv : ∀ a : G, f a⁻¹ = -f a := fun a => e.map_neg (Additive.ofMul a)
  have hf_one : f 1 = 0 := e.map_zero
  have hfc : Continuous f := continuous_induced_dom
  refine ⟨{ continuous_mul := ?_, continuous_inv := ?_ }, ?_⟩
  · refine continuous_induced_rng.2 ?_
    have : f ∘ (fun p : G × G => p.1 * p.2) = fun p => f p.1 + f p.2 := by
      funext p
      exact hf_mul p.1 p.2
    rw [this]
    exact (hfc.comp continuous_fst).add (hfc.comp continuous_snd)
  · refine continuous_induced_rng.2 ?_
    have : f ∘ (fun a : G => a⁻¹) = fun a => -f a := by
      funext a
      exact hf_inv a
    rw [this]
    exact hfc.neg
  · intro U hU h1
    obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
    have h0 : (0 : L) ∈ V := hf_one ▸ h1
    obtain ⟨W, hW, -, hWneg, hWW⟩ := exists_closed_nhds_zero_neg_eq_add_subset (hV.mem_nhds h0)
    obtain ⟨t, ht⟩ := compact_covered_by_add_left_translates (isCompact_univ (X := L))
      ⟨0, mem_interior_iff_mem_nhds.2 hW⟩
    let pick : L → G := fun k => if h : ∃ x : G, k + f x ∈ W then h.choose else 1
    refine ⟨t.image pick, eq_univ_of_forall fun z => ?_⟩
    obtain ⟨k, hkt, hkz⟩ := mem_iUnion₂.1 (ht (mem_univ (f z)))
    have hex : ∃ x : G, k + f x ∈ W := ⟨z, hkz⟩
    have hp : k + f (pick k) ∈ W := by
      simp only [pick, hex, ↓reduceDIte]
      exact hex.choose_spec
    refine mem_iUnion₂.2 ⟨pick k, Finset.mem_image_of_mem _ hkt, (pick k)⁻¹ * z, ?_,
      mul_inv_cancel_left _ _⟩
    have hneg : -(k + f (pick k)) ∈ W := hWneg ▸ Set.neg_mem_neg.2 hp
    have heq : f ((pick k)⁻¹ * z) = (k + f z) + -(k + f (pick k)) := by
      rw [hf_mul, hf_inv]
      abel
    change f ((pick k)⁻¹ * z) ∈ V
    rw [heq]
    exact hWW (Set.add_mem_add hkz hneg)

end TopologyByExample.OpenProblems.Solutions.TbeOp1944.SigmaProduct

end
end _Consolidated_011

-- Source: TbeOp2653/Points.lean
section _Consolidated_012

/-!
# Two kinds of points in the Stone–Čech remainder

Kunen's weak P-point theorem gives a point avoiding the closure of every countable
set of other points. A copy of βℕ in the remainder gives points of the opposite kind.
The identification of the two representations of ℕ* follows the one in TBE-OP-1434.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2653

open StoneCechRemainder

/-- The cofinite filter characterizes the nonprincipal ultrafilters on ℕ. -/
def remainderHomeomorph : BetaNatRemainder ≃ₜ StoneCechRemainder := by
  suffices h : {u : Ultrafilter ℕ | SetTheory.IsFreeUltrafilter u} =
      (range (pure : ℕ → Ultrafilter ℕ))ᶜ from Homeomorph.setCongr h
  ext u
  change ((u : Filter ℕ) ≤ cofinite) ↔ u ∉ range pure
  constructor
  · rintro h ⟨n, rfl⟩
    have hn := h (finite_singleton n).compl_mem_cofinite
    simp at hn
  · exact fun h ↦ u.le_cofinite_or_eq_pure.resolve_right fun ⟨n, hn⟩ ↦ h ⟨n, hn.symm⟩

/-- An open embedding takes weak P-points to weak P-points. -/
theorem weak_of_openEmbedding {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsOpenEmbedding f) {x : X} (hx : IsWeakPPoint x) :
    IsWeakPPoint (f x) := by
  intro C hC hxC hcl
  exact hx (f ⁻¹' C) (hC.preimage hf.injective) hxC
    (hf.isOpenMap.preimage_closure_subset_closure_preimage hcl)

/-- The weak P-point constructed from an OK ultrafilter. -/
theorem exists_weak : ∃ p : StoneCechRemainder, IsWeakPPoint p :=
  ⟨SpecialPoints.weakNonPPoint, SpecialPoints.weakNonPPoint_isWeakPPoint⟩

/-- A free ultrafilter in the embedded βℕ lies in the closure of its principal points. -/
theorem exists_not_weak : ∃ q : StoneCechRemainder, ¬ IsWeakPPoint q := by
  obtain ⟨p, -⟩ := exists_weak
  refine ⟨betaEmbedding p.val, fun h ↦ ?_⟩
  let D := range (pure : ℕ → Ultrafilter ℕ)
  apply h (betaEmbedding '' D) ((countable_range _).image _) ?_
  · exact image_closure_subset_closure_image continuous_betaEmbedding
      (mem_image_of_mem _ (denseRange_pure p.val))
  · rintro ⟨u, hu, heq⟩
    exact p.property (isClosedEmbedding_betaEmbedding.injective heq ▸ hu : p.val ∈ D)

end TopologyByExample.OpenProblems.Solutions.TbeOp2653

end
end _Consolidated_012

-- Source: TbeOp2831/ProductWeight.lean
section _Consolidated_013

/-!
# The product of `ℵ₁` circles has weight `ℵ₁`

The torus `𝕋^{ω₁}`, the product of `ℵ₁` copies of the circle group indexed by `OmegaOne`, is a
compact Hausdorff abelian topological group. This file computes its weight in the catalogue's
sense (`topWeight`, the least cardinality of a basis):

* it is at most `ℵ₁`, because the finite intersections of the cylinders `eval i ⁻¹' V`, with
  `i ∈ ω₁` and `V` in a countable basis of the circle, form a basis indexed by finite subsets of a
  set of size `ℵ₁` (`topWeight_le_aleph_one`);
* it is not second countable (indeed not first countable at the identity), because a countable
  family of neighbourhoods of the identity constrains only countably many coordinates
  (`not_secondCountableTopology`); hence its weight is at least `ℵ₁`.

These are standard facts, written out here by the agents; no source was read in writing this
file. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal TopologicalSpace Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2831

/-- The product of `ℵ₁` circles, indexed by `OmegaOne`. -/
abbrev Torus : Type := OmegaOne → Circle

/-- `OmegaOne` has cardinality `ℵ₁`. -/
private theorem mk_omegaOne : #OmegaOne = aleph 1 := by
  unfold OmegaOne
  rw [Cardinal.mk_toType, Ordinal.card_omega]

/-- The basic open sets: finite intersections of cylinders over a countable basis of the
circle. -/
def cylinderInter (s : Finset (OmegaOne × Set Circle)) : Set Torus :=
  ⋂ p ∈ s, (fun x : Torus => x p.1) ⁻¹' p.2

/-- The finite sets of (coordinate, basic open set) pairs that index the basis. -/
def basisIndex : Set (Finset (OmegaOne × Set Circle)) :=
  {s | ∀ p ∈ s, p.2 ∈ countableBasis Circle}

/-- The finite intersections of basic cylinders form a basis of the torus. -/
theorem isTopologicalBasis_cylinderInter :
    IsTopologicalBasis (cylinderInter '' basisIndex) := by
  classical
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨s, hs, rfl⟩
    refine isOpen_biInter_finset fun p hp => ?_
    exact (isOpen_of_mem_countableBasis (hs p hp)).preimage (continuous_apply p.1)
  · intro x U hxU hU
    obtain ⟨_, ⟨V, F, hV, rfl⟩, hxS, hSU⟩ :=
      (isTopologicalBasis_pi fun _ : OmegaOne =>
        isBasis_countableBasis Circle).exists_subset_of_mem_open hxU hU
    refine ⟨cylinderInter (F.image fun i => (i, V i)), ⟨_, ?_, rfl⟩, ?_, ?_⟩
    · intro p hp
      obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hp
      exact hV i hi
    · simp only [cylinderInter, mem_iInter₂, mem_preimage, Finset.mem_image]
      rintro p ⟨i, hi, rfl⟩
      exact hxS i hi
    · intro y hy
      apply hSU
      intro i hi
      simp only [cylinderInter, mem_iInter₂, mem_preimage, Finset.mem_image] at hy
      exact hy (i, V i) ⟨i, hi, rfl⟩

/-- There are at most `ℵ₁` indices of basic open sets. -/
theorem mk_basisIndex_le : #basisIndex ≤ aleph 1 := by
  classical
  have hcb : (countableBasis Circle).Countable := countable_countableBasis Circle
  let g : Finset (OmegaOne × countableBasis Circle) → Finset (OmegaOne × Set Circle) :=
    fun t => t.map (Function.Embedding.prodMap (Function.Embedding.refl _)
      (Function.Embedding.subtype _))
  have hsurj : basisIndex ⊆ range g := by
    intro s hs
    refine ⟨s.attach.image fun p => (p.val.1, ⟨p.val.2, hs p.val p.property⟩), ?_⟩
    ext q
    simp only [g, Finset.mem_map, Finset.mem_image, Finset.mem_attach, true_and,
      Function.Embedding.prodMap, Function.Embedding.coeFn_mk, Prod.exists]
    constructor
    · rintro ⟨i, v, ⟨p, hp⟩, rfl⟩
      simp only [Prod.mk.injEq] at hp
      obtain ⟨rfl, rfl⟩ := hp
      exact p.property
    · intro hq
      exact ⟨q.1, ⟨q.2, hs q hq⟩, ⟨⟨q, hq⟩, rfl⟩, rfl⟩
  have : Nonempty (countableBasis Circle) := by
    obtain ⟨t, ht, -⟩ := mem_sUnion.1
      ((isBasis_countableBasis Circle).sUnion_eq.symm ▸ mem_univ (1 : Circle))
    exact ⟨⟨t, ht⟩⟩
  calc #basisIndex ≤ #(range g) := Cardinal.mk_le_mk_of_subset hsurj
    _ ≤ #(Finset (OmegaOne × countableBasis Circle)) := Cardinal.mk_range_le
    _ = #(OmegaOne × countableBasis Circle) := Cardinal.mk_finset_of_infinite _
    _ ≤ aleph 1 := by
      rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_omegaOne]
      calc aleph 1 * #(countableBasis Circle) ≤ max (aleph 1) #(countableBasis Circle) :=
            Cardinal.mul_le_max_of_aleph0_le_left Cardinal.aleph0_lt_aleph_one.le
        _ ≤ aleph 1 := max_le le_rfl
            ((Cardinal.mk_le_aleph0_iff.2 hcb.to_subtype).trans Cardinal.aleph0_lt_aleph_one.le)

/-- The weight of the torus `𝕋^{ω₁}` is at most `ℵ₁`. -/
theorem topWeight_le_aleph_one : topWeight Torus ≤ aleph 1 := by
  unfold topWeight
  refine (csInf_le'
    (s := {κ : Cardinal.{0} | ∃ B : Set (Set Torus), IsTopologicalBasis B ∧ #B = κ})
    (a := #(cylinderInter '' basisIndex)) ?_).trans ?_
  · exact ⟨_, isTopologicalBasis_cylinderInter, rfl⟩
  · exact Cardinal.mk_image_le.trans mk_basisIndex_le

/-- The torus `𝕋^{ω₁}` is not first countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology Torus := by
  classical
  intro h
  obtain ⟨c, hc⟩ : ∃ c : Circle, c ≠ 1 := by
    refine ⟨Circle.exp Real.pi, fun h' => ?_⟩
    obtain ⟨n, hn⟩ := Circle.exp_eq_one.1 h'
    have h2 : (1 : ℝ) = 2 * n := by
      have hpi : Real.pi ≠ 0 := Real.pi_pos.ne'
      have : Real.pi * (1 - 2 * n) = 0 := by linarith
      rcases mul_eq_zero.1 this with h | h
      · exact absurd h hpi
      · linarith
    have : (1 : ℤ) = 2 * n := by exact_mod_cast h2
    omega
  obtain ⟨s, hs⟩ := (𝓝 (1 : Torus)).exists_antitone_basis
  have hbox : ∀ n, ∃ F : Finset OmegaOne, ∀ y : Torus, (∀ i ∈ F, y i = 1) → y ∈ s n := by
    intro n
    obtain ⟨_, ⟨V, F, hV, rfl⟩, hxS, hSU⟩ :=
      (isTopologicalBasis_pi fun _ : OmegaOne =>
        isTopologicalBasis_opens (α := Circle)).mem_nhds_iff.1 (hs.mem n)
    refine ⟨F, fun y hy => hSU fun i hi => ?_⟩
    rw [hy i hi]
    exact hxS i hi
  choose F hF using hbox
  obtain ⟨i, hi⟩ : ∃ i : OmegaOne, i ∉ ⋃ n, (F n : Set OmegaOne) := by
    by_contra h'
    push Not at h'
    exact not_countable_univ
      (eq_univ_of_forall h' ▸ countable_iUnion fun n => (F n).countable_toSet)
  have hnhd : (fun x : Torus => x i) ⁻¹' {c}ᶜ ∈ 𝓝 (1 : Torus) :=
    (isOpen_compl_singleton.preimage (continuous_apply i)).mem_nhds (by simpa using hc.symm)
  obtain ⟨n, -, hn⟩ := hs.toHasBasis.mem_iff.1 hnhd
  have hy : Function.update (1 : Torus) i c ∈ s n := hF n _ fun j hj => by
    have hji : j ≠ i := fun h => hi (mem_iUnion.2 ⟨n, h ▸ hj⟩)
    simp [Function.update_of_ne hji]
  simpa using hn hy

/-- The torus `𝕋^{ω₁}` is not second countable. -/
theorem not_secondCountableTopology : ¬ SecondCountableTopology Torus := fun _ =>
  not_firstCountableTopology inferInstance

/-- The weight of the torus `𝕋^{ω₁}` is exactly `ℵ₁`. -/
theorem topWeight_eq_aleph_one : topWeight Torus = aleph 1 :=
  le_antisymm topWeight_le_aleph_one
    (not_lt.1 fun h => not_secondCountableTopology (CompactAbelian.topWeight_lt_aleph_one_iff.1 h))

end TopologyByExample.OpenProblems.Solutions.TbeOp2831

end
end _Consolidated_013

-- Source: TbeOp3190/Network.lean
section _Consolidated_014

/-!
# Rational boxes and a countable network in `C_p(X)`, `X ⊆ ℝ`

For `X ⊆ ℝ`, a *rational box* of `C_p(X)` is the set of functions satisfying finitely many
constraints `p < f x < q` with `x ∈ X` and `p, q` rational; these form a base of `C_p(X)`
(`exists_cbox`). The sets `net s`, given by finitely many constraints `c < f y < e` for all `y`
in rational intervals `(a, b)`, form a countable network: every point of a rational box lies in
some `net s` contained in the box (`exists_net`). Consequently every open subset of `C_p(X)` is
a countable union of rational boxes (`exists_countable_cbox_cover`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3190

variable {X : Set ℝ}

/-- The rational box of `C_p(X)` cut out by finitely many constraints `p < f x < q`. -/
def cbox (b : Finset (X × ℚ × ℚ)) : Set (CpSpace X) :=
  {f | ∀ t ∈ b, ((t.2.1 : ℚ) : ℝ) < f.val t.1 ∧ f.val t.1 < ((t.2.2 : ℚ) : ℝ)}

/-- The network element given by finitely many constraints `c < f y < e` for `a < y < b`. -/
def net (X : Set ℝ) (s : Finset (ℚ × ℚ × ℚ × ℚ)) : Set (CpSpace X) :=
  {f | ∀ r ∈ s, ∀ y : X, ((r.1 : ℚ) : ℝ) < y ∧ (y : ℝ) < ((r.2.1 : ℚ) : ℝ) →
    ((r.2.2.1 : ℚ) : ℝ) < f.val y ∧ f.val y < ((r.2.2.2 : ℚ) : ℝ)}

/-- Evaluation at a point is continuous on `C_p(X)`. -/
theorem continuous_eval (x : X) : Continuous fun f : CpSpace X ↦ f.val x :=
  (continuous_apply x).comp continuous_subtypeVal

/-- Rational boxes are open. -/
theorem isOpen_cbox (b : Finset (X × ℚ × ℚ)) : IsOpen (cbox b) := by
  have : cbox b = ⋂ t ∈ b, (fun f : CpSpace X ↦ f.val t.1) ⁻¹'
      Ioo ((t.2.1 : ℚ) : ℝ) ((t.2.2 : ℚ) : ℝ) := by
    ext f; simp [cbox]
  rw [this]
  exact isOpen_biInter_finset fun t _ ↦ isOpen_Ioo.preimage (continuous_eval t.1)

/-- Rational boxes form a base of `C_p(X)`. -/
theorem exists_cbox {U : Set (CpSpace X)} (hU : IsOpen U) {f : CpSpace X} (hf : f ∈ U) :
    ∃ b, f ∈ cbox b ∧ cbox b ⊆ U := by
  classical
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨I, u, hu, hIV⟩ := isOpen_pi_iff.mp hV f.val hf
  have key : ∀ a : X, ∃ pq : ℚ × ℚ, a ∈ I →
      ((pq.1 : ℝ) < f.val a ∧ f.val a < pq.2) ∧ Ioo (pq.1 : ℝ) pq.2 ⊆ u a := by
    intro a
    by_cases ha : a ∈ I
    · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (hu a ha).1 _ (hu a ha).2
      obtain ⟨p, hp1, hp2⟩ := exists_rat_btwn (sub_lt_self (f.val a) hε)
      obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (lt_add_of_pos_right (f.val a) hε)
      refine ⟨(p, q), fun _ ↦ ⟨⟨hp2, hq1⟩, fun y hy ↦ hball ?_⟩⟩
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      constructor <;> linarith [hy.1, hy.2]
    · exact ⟨(0, 0), fun h ↦ (ha h).elim⟩
  choose pq hpq using key
  refine ⟨I.image fun a ↦ (a, pq a), ?_, ?_⟩
  · intro t ht
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp ht
    exact (hpq a ha).1
  · intro g hg
    refine hIV fun a ha ↦ (hpq a ha).2 ?_
    exact hg (a, pq a) (Finset.mem_image.mpr ⟨a, ha, rfl⟩)

/-- The network elements refine the rational boxes. -/
theorem exists_net {b : Finset (X × ℚ × ℚ)} {f : CpSpace X} (hf : f ∈ cbox b) :
    ∃ s, f ∈ net X s ∧ net X s ⊆ cbox b := by
  classical
  have key : ∀ t : X × ℚ × ℚ, ∃ r : ℚ × ℚ × ℚ × ℚ, t ∈ b →
      ((r.1 : ℝ) < t.1 ∧ (t.1 : ℝ) < r.2.1) ∧ r.2.2 = t.2 ∧
      ∀ y : X, (r.1 : ℝ) < y ∧ (y : ℝ) < r.2.1 →
        ((t.2.1 : ℚ) : ℝ) < f.val y ∧ f.val y < ((t.2.2 : ℚ) : ℝ) := by
    intro t
    by_cases ht : t ∈ b
    · have hc : ∀ᶠ y in 𝓝 t.1, f.val y ∈ Ioo ((t.2.1 : ℚ) : ℝ) ((t.2.2 : ℚ) : ℝ) :=
        f.property.continuousAt.eventually (isOpen_Ioo.mem_nhds (hf t ht))
      obtain ⟨δ, hδ, H⟩ := Metric.eventually_nhds_iff.mp hc
      obtain ⟨a, ha1, ha2⟩ := exists_rat_btwn (sub_lt_self (t.1 : ℝ) hδ)
      obtain ⟨e, he1, he2⟩ := exists_rat_btwn (lt_add_of_pos_right (t.1 : ℝ) hδ)
      refine ⟨(a, e, t.2), fun _ ↦ ⟨⟨ha2, he1⟩, rfl, fun y hy ↦ H ?_⟩⟩
      rw [Subtype.dist_eq, Real.dist_eq, abs_lt]
      constructor <;> linarith [hy.1, hy.2]
    · exact ⟨(0, 0, t.2), fun h ↦ (ht h).elim⟩
  choose r hr using key
  refine ⟨b.image r, ?_, ?_⟩
  · intro r' hr' y hy
    obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hr'
    rw [(hr t ht).2.1]
    exact (hr t ht).2.2 y hy
  · intro g hg t ht
    have h := hg (r t) (Finset.mem_image.mpr ⟨t, ht, rfl⟩) t.1 (hr t ht).1
    rwa [(hr t ht).2.1] at h

/-- Every open subset of `C_p(X)` is a countable union of rational boxes. -/
theorem exists_countable_cbox_cover {U : Set (CpSpace X)} (hU : IsOpen U) :
    ∃ F : Set (Finset (X × ℚ × ℚ)), F.Countable ∧ U = ⋃ b ∈ F, cbox b := by
  let P : Finset (ℚ × ℚ × ℚ × ℚ) → Prop := fun s ↦ ∃ b, net X s ⊆ cbox b ∧ cbox b ⊆ U
  let g : {s // P s} → Finset (X × ℚ × ℚ) := fun s ↦ s.property.choose
  refine ⟨range g, countable_range g, subset_antisymm ?_ ?_⟩
  · intro f hf
    obtain ⟨b, hfb, hbU⟩ := exists_cbox hU hf
    obtain ⟨s, hfs, hsb⟩ := exists_net hfb
    let s' : {s // P s} := ⟨s, b, hsb, hbU⟩
    exact mem_biUnion (x := g s') ⟨s', rfl⟩ (s'.property.choose_spec.1 hfs)
  · simp only [iUnion_subset_iff, mem_range]
    rintro _ ⟨s, rfl⟩
    exact s.property.choose_spec.2

/-- The images of the network elements under a continuous surjection form a network. -/
theorem exists_net_image {Y : Type*} [TopologicalSpace Y] {f : CpSpace X → Y}
    (hf : Continuous f) (hs : Function.Surjective f) {V : Set Y} (hV : IsOpen V) {y : Y}
    (hy : y ∈ V) : ∃ s, y ∈ f '' net X s ∧ f '' net X s ⊆ V := by
  obtain ⟨h, rfl⟩ := hs y
  obtain ⟨b, hhb, hbV⟩ := exists_cbox (hV.preimage hf) hy
  obtain ⟨s, hhs, hsb⟩ := exists_net hhb
  exact ⟨s, mem_image_of_mem f hhs, image_subset_iff.mpr (hsb.trans hbV)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3190

end
end _Consolidated_014

-- Source: TbeOp3296/Centralizers.lean
section _Consolidated_015

/-!
# A group topology defined by finite centralizers

Thicken the identity neighborhoods of a group by elements of a uniformly equicontinuous
subgroup commuting with prescribed finite sets. For a centerless group this coarsening is
Hausdorff.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3296

variable {G : Type*} [Group G]

private def part (K : Subgroup G) (F : Finset G) := K ⊓ Subgroup.centralizer (F : Set G)

private lemma part_anti (K : Subgroup G) {F H : Finset G} (h : F ⊆ H) :
    part K H ≤ part K F := inf_le_inf_left K (Subgroup.centralizer_le h)

variable [t : TopologicalSpace G] [IsTopologicalGroup G]

private abbrev EquicontinuousConjugates (K : Subgroup G) :=
  ∀ U ∈ 𝓝 (1 : G), ∃ V ∈ 𝓝 (1 : G), ∀ k ∈ K, ∀ v ∈ V, k * v * k⁻¹ ∈ U

@[instance_reducible] private def centralBasis (K : Subgroup G) (hK : EquicontinuousConjugates K) :
    GroupFilterBasis G := by
  classical
  let B (U : Set G) (F : Finset G) := U * (part K F : Set G)
  exact {
    sets := {W | ∃ U ∈ 𝓝 (1 : G), ∃ F, W = B U F}
    nonempty := ⟨B univ ∅, univ, univ_mem, ∅, rfl⟩
    inter_sets := by
      rintro _ _ ⟨U, hU, F, rfl⟩ ⟨V, hV, H, rfl⟩
      refine ⟨B (U ∩ V) (F ∪ H), ⟨_, inter_mem hU hV, _, rfl⟩, ?_⟩
      rintro _ ⟨v, hv, k, hk, rfl⟩
      exact ⟨mul_mem_mul hv.1 (part_anti K Finset.subset_union_left hk),
        mul_mem_mul hv.2 (part_anti K Finset.subset_union_right hk)⟩
    one' := by
      rintro _ ⟨U, hU, F, rfl⟩
      simpa using mul_mem_mul (mem_of_mem_nhds hU) (part K F).one_mem
    mul' := by
      rintro _ ⟨U, hU, F, rfl⟩
      obtain ⟨V, hV, hmul⟩ := exists_nhds_one_split hU
      obtain ⟨D, hD, hd⟩ := hK V hV
      refine ⟨B (V ∩ D) F, ⟨_, inter_mem hV hD, _, rfl⟩, ?_⟩
      rintro _ ⟨_, ⟨v, hv, k, hk, rfl⟩, _, ⟨w, hw, l, hl, rfl⟩, rfl⟩
      refine ⟨_, hmul v hv.1 _ (hd k hk.1 w hw.2), k * l, (part K F).mul_mem hk hl, ?_⟩
      group
    inv' := by
      rintro _ ⟨U, hU, F, rfl⟩
      obtain ⟨V, hV, hd⟩ := hK U hU
      have hinv : (fun x : G => x⁻¹) ⁻¹' V ∈ 𝓝 1 :=
        continuous_inv.continuousAt (by simpa using hV)
      refine ⟨B _ F, ⟨_, hinv, _, rfl⟩, ?_⟩
      rintro _ ⟨v, hv, k, hk, rfl⟩
      refine ⟨_, hd k⁻¹ (K.inv_mem hk.1) v⁻¹ hv, k⁻¹, (part K F).inv_mem hk, ?_⟩
      group
    conj' := by
      rintro g _ ⟨U, hU, F, rfl⟩
      have hc : (fun x : G => g * x * g⁻¹) ⁻¹' U ∈ 𝓝 1 :=
        ((continuous_const.mul continuous_id).mul continuous_const).continuousAt (by simpa using hU)
      refine ⟨B _ (insert g F), ⟨_, hc, _, rfl⟩, ?_⟩
      rintro _ ⟨v, hv, k, hk, rfl⟩
      have hcomm := Subgroup.mem_centralizer_iff.mp hk.2 g (Finset.mem_insert_self ..)
      refine ⟨_, hv, k, part_anti K (Finset.subset_insert ..) hk, ?_⟩
      change g * v * g⁻¹ * k = g * (v * k) * g⁻¹
      have hgi : g⁻¹ * k = k * g⁻¹ := (show Commute g k from hcomm).inv_left.eq
      simp only [mul_assoc, hgi] }

private lemma mem_centralBasis {K : Subgroup G} {hK : EquicontinuousConjugates K} {W : Set G} :
    W ∈ centralBasis K hK ↔ ∃ U ∈ 𝓝 (1 : G), ∃ F : Finset G,
      W = U * (part K F : Set G) := Iff.rfl

/-- If the uniformly equicontinuous conjugations by a subgroup of a centerless Hausdorff group
contain elements outside one identity neighborhood centralizing every prescribed finite family,
the group admits a strictly coarser Hausdorff group topology. -/
theorem not_minimal_of_large_centralizers [T2Space G] (K : Subgroup G)
    (hequi : ∀ U ∈ 𝓝 (1 : G), ∃ V ∈ 𝓝 (1 : G), ∀ k ∈ K, ∀ v ∈ V, k * v * k⁻¹ ∈ U)
    (hcenter : ∀ x : G, (∀ g : G, g * x = x * g) → x = 1)
    (hlarge : ∃ W ∈ 𝓝 (1 : G), ∀ F : Finset G, ∃ k ∈ K,
      (∀ g ∈ F, g * k = k * g) ∧ k ∉ W) : ¬ IsMinimalGroup G := by
  classical
  let B := centralBasis K hequi
  have hle : 𝓝 (1 : G) ≤ @nhds G B.topology 1 := by
    apply B.nhds_one_hasBasis.ge_iff.mpr
    rintro _ ⟨U, hU, F, rfl⟩
    exact mem_of_superset hU fun u hu => by
      simpa using mul_mem_mul hu (part K F).one_mem
  have htop : t ≤ B.topology := by
    apply (le_iff_nhds _ _).mpr
    intro x
    rw [← @nhds_translation_mul_inv G t _ _ x,
      ← @nhds_translation_mul_inv G B.topology _ B.isTopologicalGroup x]
    exact comap_mono hle
  have hsep : @T2Space G B.topology := by
    apply (@GroupFilterBasis.t2Space_iff_sInter_subset G _ B.topology B rfl).mpr
    intro x hx
    apply hcenter
    intro g
    have hcl : x ∈ closure (part K {g} : Set G) := by
      rw [← (𝓝 (1 : G)).basis_sets.iInter_mul_left_eq_closure]
      exact mem_iInter₂.mpr fun U hU => hx _ ⟨U, hU, {g}, rfl⟩
    have hsub : (part K {g} : Set G) ⊆ Set.centralizer ({g} : Set G) :=
      fun _ hk h hh => by
        exact Subgroup.mem_centralizer_iff.mp hk.2 h (by simpa only [Finset.coe_singleton] using hh)
    exact (closure_minimal hsub (Set.isClosed_centralizer _) hcl) g (by simp)
  intro hm
  obtain ⟨W, hW, hlargeW⟩ := hlarge
  have heq := hm.2.2 B.topology htop B.isTopologicalGroup hsep
  obtain ⟨V, hV, hVW⟩ := B.nhds_one_hasBasis.mem_iff.mp (heq.symm ▸ hW)
  obtain ⟨U, hU, F, rfl⟩ := mem_centralBasis.mp hV
  obtain ⟨k, hk, hcomm, hn⟩ := hlargeW F
  apply hn
  apply hVW
  simpa using mul_mem_mul (mem_of_mem_nhds hU)
    (show k ∈ (part K F : Set G) from ⟨hk, Subgroup.mem_centralizer_iff.mpr hcomm⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp3296

end
end _Consolidated_015

-- Source: TbeOp4200/ListSpace.lean
section _Consolidated_016

/-!
# A Moore space of finite lists

Given a type `P` with neighbourhood data (`NbhdData`: a system `B n s` of basic
neighbourhoods of the points of `P`, and two sequences `Up n`, `Um n` of punctured
neighbourhoods of two missing ends), we put a topology on `List P`. The basic neighbourhoods of
a list `s :: w` are the lists `β ++ v :: w` with `v ∈ B n s` and all entries of `β` in `Up n`;
those of the empty list are the lists `β`, and the lists `β ++ t :: x` with `t ∈ Um n`, where
again all entries of `β` lie in `Up n`.

For each list `w`, the map sending the lower end to `[]`, a point `s` to `s :: w` and the upper
end to `w` is continuous (the facts `tendsto_nil`, `tendsto_cons`, `tendsto_self` below). So
`List P` joins every list to the empty list by a copy of the space `P` with its two ends. The
main result is that `List P` is a Moore space (`isMooreSpace`).

This construction replaces the iteration `M_{k+1} = S(M_k)` of §3 of H. Brandenburg and A. Mysior,
*For every Hausdorff space Y there exists a non-trivial Moore space on which all continuous
functions into Y are constant*, Pacific J. Math. 111 (1984) 1–8; it is the agents' own and is not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.OpenProblems

namespace TopologyByExample.BrandenburgMysior

/-- Neighbourhood data on a type `P`: basic neighbourhoods `B n s` of the points, and sets `Up n`,
`Um n` playing the role of punctured neighbourhoods of two added end points. -/
structure NbhdData (P : Type) where
  /-- The basic neighbourhoods of the points. -/
  B : ℕ → P → Set P
  /-- Punctured neighbourhoods of the upper end. -/
  Up : ℕ → Set P
  /-- Punctured neighbourhoods of the lower end. -/
  Um : ℕ → Set P
  /-- Each point lies in its basic neighbourhoods. -/
  mem_B : ∀ n s, s ∈ B n s
  /-- Basic neighbourhoods decrease. -/
  B_anti : ∀ s, Antitone fun n => B n s
  /-- Basic neighbourhoods are open. -/
  B_open : ∀ n s t, t ∈ B n s → ∃ m, B m t ⊆ B n s
  /-- Regularity. -/
  B_reg : ∀ s n, ∃ m, ∀ t, t ∉ B n s → ∃ k, Disjoint (B k t) (B m s)
  /-- `T₁` separation. -/
  B_t1 : ∀ s t, t ≠ s → ∃ n, t ∉ B n s
  /-- Heath's development condition. -/
  B_dev : ∀ s n, ∃ m, ∀ t, s ∈ B m t → B m t ⊆ B n s
  /-- `Up` decreases. -/
  Up_anti : Antitone Up
  /-- `Um` decreases. -/
  Um_anti : Antitone Um
  /-- Each `Up n` is open. -/
  Up_open : ∀ n t, t ∈ Up n → ∃ m, B m t ⊆ Up n
  /-- Each `Um n` is open. -/
  Um_open : ∀ n t, t ∈ Um n → ∃ m, B m t ⊆ Um n
  /-- The two ends have disjoint punctured neighbourhoods. -/
  disj : ∀ n, Disjoint (Up n) (Um n)
  /-- Points outside `Up n` are away from `Up (n + 1)`. -/
  Up_sep : ∀ n t, t ∉ Up n → ∃ k, Disjoint (B k t) (Up (n + 1))
  /-- Points outside `Um n` are away from `Um (n + 1)`. -/
  Um_sep : ∀ n t, t ∉ Um n → ∃ k, Disjoint (B k t) (Um (n + 1))
  /-- Every point is eventually away from both ends. -/
  eventually : ∀ s, ∃ n, s ∉ Up n ∧ s ∉ Um n

/-- The lists `β ++ c` with `c ∈ A` and every entry of `β` in `U`. -/
def Tl {P : Type} (U : Set P) (A : Set (List P)) : Set (List P) :=
  {L | ∃ β c, (∀ u ∈ β, u ∈ U) ∧ c ∈ A ∧ L = β ++ c}

section Tl

variable {P : Type} {U U' : Set P} {A A' : Set (List P)}

/-- `A` lies in its tail closure. -/
theorem subset_Tl : A ⊆ Tl U A := fun L h => ⟨[], L, by simp, h, rfl⟩

/-- The tail closure is monotone. -/
theorem Tl_mono (hU : U ⊆ U') (hA : A ⊆ A') : Tl U A ⊆ Tl U' A' := by
  rintro L ⟨β, c, hβ, hc, rfl⟩
  exact ⟨β, c, fun u hu => hU (hβ u hu), hA hc, rfl⟩

/-- The tail closure is idempotent. -/
theorem Tl_Tl : Tl U (Tl U A) ⊆ Tl U A := by
  rintro L ⟨β, c, hβ, ⟨β', c', hβ', hc', rfl⟩, rfl⟩
  refine ⟨β ++ β', c', fun u hu => ?_, hc', by simp⟩
  rcases List.mem_append.1 hu with h | h
  exacts [hβ u h, hβ' u h]

/-- Prepending an entry of `U` stays in the tail closure. -/
theorem cons_mem_Tl {u : P} {L : List P} (hu : u ∈ U) (hL : L ∈ Tl U A) : u :: L ∈ Tl U A := by
  obtain ⟨β, c, hβ, hc, rfl⟩ := hL
  refine ⟨u :: β, c, fun x hx => ?_, hc, rfl⟩
  rcases List.mem_cons.1 hx with rfl | h
  exacts [hu, hβ x h]

/-- A member of `Tl U A` whose head is outside `U` belongs to `A`. -/
theorem mem_of_cons_mem_Tl {u : P} {L : List P} (hu : u ∉ U) (h : u :: L ∈ Tl U A) :
    u :: L ∈ A := by
  obtain ⟨β, c, hβ, hc, he⟩ := h
  cases β with
  | nil => simpa using he ▸ hc
  | cons b β =>
    simp only [List.cons_append, List.cons.injEq] at he
    exact absurd (he.1 ▸ hβ b (by simp)) hu

/-- A list is in `Tl U A` if it is not of the special shape. -/
theorem not_mem_Tl_nil {L γ ρ : List P} {e : P} {k : Set P} (hL : L = γ ++ e :: ρ)
    (hγ : ∀ u ∈ γ, u ∉ k) (he : e ∉ U) (he' : e ∉ k) :
    L ∉ Tl U ({L | L = []} ∪ {L | ∃ t x, t ∈ k ∧ L = t :: x}) := by
  rintro ⟨β, c, hβ, hc, he2⟩
  rcases hc with rfl | ⟨t, x, ht, rfl⟩
  · simp only [List.append_nil] at he2
    exact he (hβ e (by rw [← he2, hL]; simp))
  · rw [hL] at he2
    rcases List.append_eq_append_iff.1 he2 with ⟨as, h1, h2⟩ | ⟨bs, h1, h2⟩
    · cases as with
      | nil =>
        simp only [List.nil_append, List.cons.injEq] at h2
        exact he' (by rw [h2.1]; exact ht)
      | cons a as =>
        simp only [List.cons_append, List.cons.injEq] at h2
        exact he (hβ e (by rw [h1, h2.1]; simp))
    · cases bs with
      | nil =>
        simp only [List.nil_append, List.cons.injEq] at h2
        exact he' (by rw [← h2.1]; exact ht)
      | cons b bs =>
        simp only [List.cons_append, List.cons.injEq] at h2
        exact hγ b (by rw [h1]; simp) (by rw [← h2.1]; exact ht)

end Tl

/-- If some entry of `L` lies outside `U`, then `L` splits at the first such entry. -/
theorem exists_first {P : Type} (U : Set P) :
    ∀ L : List P, (∃ u ∈ L, u ∉ U) →
      ∃ α e ρ, L = α ++ e :: ρ ∧ (∀ u ∈ α, u ∈ U) ∧ e ∉ U
  | [], ⟨_, h, _⟩ => absurd h (by simp)
  | a :: L, h => by
    by_cases ha : a ∈ U
    · obtain ⟨α, e, ρ, rfl, hα, he⟩ := exists_first U L (by
        obtain ⟨u, hu, hu'⟩ := h
        rcases List.mem_cons.1 hu with rfl | h
        exacts [absurd ha hu', ⟨u, h, hu'⟩])
      refine ⟨a :: α, e, ρ, rfl, fun u hu => ?_, he⟩
      rcases List.mem_cons.1 hu with rfl | h
      exacts [ha, hα u h]
    · exact ⟨[], a, L, rfl, by simp, ha⟩

/-- Choosing an index only when a hypothesis holds. -/
theorem exists_imp_of_imp {p : Prop} {q : ℕ → Prop} (h : p → ∃ k, q k) : ∃ k, p → q k := by
  by_cases hp : p
  · obtain ⟨k, hk⟩ := h hp
    exact ⟨k, fun _ => hk⟩
  · exact ⟨0, fun h' => absurd h' hp⟩

namespace NbhdData

variable {P : Type} (D : NbhdData P)

/-- The core of the `n`-th basic neighbourhood of a list. -/
def core (n : ℕ) : List P → Set (List P)
  | [] => {L | L = []} ∪ {L | ∃ t x, t ∈ D.Um n ∧ L = t :: x}
  | s :: w => {L | ∃ v ∈ D.B n s, L = v :: w}

/-- The `n`-th basic neighbourhood of a list. -/
def N (n : ℕ) (ℓ : List P) : Set (List P) := Tl (D.Up n) (D.core n ℓ)

variable {D}

/-- Basic neighbourhoods decrease. -/
theorem B_le {m n : ℕ} (h : n ≤ m) (s : P) : D.B m s ⊆ D.B n s := D.B_anti s h

/-- The sets `Up n` decrease. -/
theorem Up_le {m n : ℕ} (h : n ≤ m) : D.Up m ⊆ D.Up n := D.Up_anti h

/-- The sets `Um n` decrease. -/
theorem Um_le {m n : ℕ} (h : n ≤ m) : D.Um m ⊆ D.Um n := D.Um_anti h

/-- A list lies in each of its cores. -/
theorem mem_core_self (n : ℕ) : ∀ ℓ : List P, ℓ ∈ D.core n ℓ
  | [] => Or.inl rfl
  | s :: _ => ⟨s, D.mem_B n s, rfl⟩

/-- A list lies in each of its basic neighbourhoods. -/
theorem mem_N_self (n : ℕ) (ℓ : List P) : ℓ ∈ D.N n ℓ := subset_Tl (mem_core_self n ℓ)

/-- The cores decrease with `n`. -/
theorem core_anti {m n : ℕ} (h : n ≤ m) : ∀ ℓ : List P, D.core m ℓ ⊆ D.core n ℓ
  | [] => by
    rintro L (hL | ⟨t, x, ht, rfl⟩)
    exacts [Or.inl hL, Or.inr ⟨t, x, Um_le h ht, rfl⟩]
  | s :: _ => by
    rintro L ⟨v, hv, rfl⟩
    exact ⟨v, B_le h s hv, rfl⟩

/-- The basic neighbourhoods decrease with `n`. -/
theorem N_anti {m n : ℕ} (h : n ≤ m) (ℓ : List P) : D.N m ℓ ⊆ D.N n ℓ :=
  Tl_mono (Up_le h) (core_anti h ℓ)

/-- Changing the head within `B n s` stays in the basic neighbourhood. -/
theorem cons_mem_N {s : P} {w : List P} {n : ℕ} {v : P} (hv : v ∈ D.B n s) :
    v :: w ∈ D.N n (s :: w) := subset_Tl ⟨v, hv, rfl⟩

/-- The neighbourhood `N m (t :: x)` lies in `Tl (Up n) {v :: x | v ∈ C}` once `B m t ⊆ C`. -/
theorem N_cons_subset {t : P} {x : List P} {m n : ℕ} {C : Set P} (hmn : n ≤ m)
    (hC : D.B m t ⊆ C) : D.N m (t :: x) ⊆ Tl (D.Up n) {L | ∃ v ∈ C, L = v :: x} := by
  refine Tl_mono (Up_le hmn) ?_
  rintro L ⟨v, hv, rfl⟩
  exact ⟨v, hC hv, rfl⟩

/-- Every point of a basic neighbourhood has a basic neighbourhood inside it. -/
theorem N_open_step {n : ℕ} {ℓ L : List P} (hL : L ∈ D.N n ℓ) : ∃ m, D.N m L ⊆ D.N n ℓ := by
  obtain ⟨β, c, hβ, hc, rfl⟩ := hL
  cases β with
  | cons u β =>
    have hu : u ∈ D.Up n := hβ u (by simp)
    obtain ⟨m0, hm0⟩ := D.Up_open n u hu
    refine ⟨max m0 n, ?_⟩
    have hrest : β ++ c ∈ D.N n ℓ := ⟨β, c, fun x hx => hβ x (by simp [hx]), hc, rfl⟩
    refine (N_cons_subset (le_max_right _ _) ((B_le (le_max_left _ _) u).trans hm0)).trans ?_
    refine (Tl_mono subset_rfl ?_).trans Tl_Tl
    rintro L ⟨v, hv, rfl⟩
    exact cons_mem_Tl hv hrest
  | nil =>
    simp only [List.nil_append]
    cases ℓ with
    | nil =>
      rcases hc with rfl | ⟨t, x, ht, rfl⟩
      · exact ⟨n, subset_rfl⟩
      · obtain ⟨m0, hm0⟩ := D.Um_open n t ht
        refine ⟨max m0 n, (N_cons_subset (le_max_right _ _)
          ((B_le (le_max_left _ _) t).trans hm0)).trans (Tl_mono subset_rfl ?_)⟩
        rintro L ⟨v, hv, rfl⟩
        exact Or.inr ⟨v, x, hv, rfl⟩
    | cons s w =>
      obtain ⟨v, hv, rfl⟩ := hc
      obtain ⟨m0, hm0⟩ := D.B_open n s v hv
      exact ⟨max m0 n, N_cons_subset (le_max_right _ _) ((B_le (le_max_left _ _) v).trans hm0)⟩

/-- `List P` with the topology given by `D`. -/
@[nolint unusedArguments]
def Sp (_ : NbhdData P) : Type := List P

/-- The topology on `List P`: a set is open when it contains a basic neighbourhood of each of its
points. -/
instance : TopologicalSpace D.Sp where
  IsOpen O := ∀ ℓ ∈ O, ∃ n, D.N n ℓ ⊆ O
  isOpen_univ := fun _ _ => ⟨0, subset_univ _⟩
  isOpen_inter := fun O O' hO hO' ℓ hℓ => by
    obtain ⟨n, hn⟩ := hO ℓ hℓ.1
    obtain ⟨n', hn'⟩ := hO' ℓ hℓ.2
    exact ⟨max n n', subset_inter ((N_anti (le_max_left _ _) ℓ).trans hn)
      ((N_anti (le_max_right _ _) ℓ).trans hn')⟩
  isOpen_sUnion := fun 𝒪 h ℓ hℓ => by
    obtain ⟨O, hO, hℓO⟩ := hℓ
    obtain ⟨n, hn⟩ := h O hO ℓ hℓO
    exact ⟨n, hn.trans (subset_sUnion_of_mem hO)⟩

/-- Basic neighbourhoods are open. -/
theorem isOpen_N (n : ℕ) (ℓ : List P) : IsOpen (X := D.Sp) (D.N n ℓ) :=
  fun _ hL => N_open_step hL

/-- The basic neighbourhoods form a neighbourhood basis. -/
theorem hasBasis_nhds (ℓ : D.Sp) : (𝓝 ℓ).HasBasis (fun _ : ℕ => True) (D.N · ℓ) := by
  refine ⟨fun O => ⟨fun h => ?_, fun ⟨n, _, hn⟩ => mem_of_superset
    ((isOpen_N n ℓ).mem_nhds (mem_N_self n ℓ)) hn⟩⟩
  obtain ⟨t, htO, ht, hℓ⟩ := mem_nhds_iff.1 h
  obtain ⟨n, hn⟩ := ht ℓ hℓ
  exact ⟨n, trivial, hn.trans htO⟩

/-- Every neighbourhood contains a basic neighbourhood. -/
theorem exists_N_subset {ℓ : D.Sp} {O : Set D.Sp} (h : O ∈ 𝓝 ℓ) : ∃ n, D.N n ℓ ⊆ O := by
  obtain ⟨n, -, hn⟩ := (hasBasis_nhds ℓ).mem_iff.1 h
  exact ⟨n, hn⟩

/-! ### `T₁` -/

/-- Distinct lists are separated by basic neighbourhoods. -/
theorem exists_not_mem_N {ℓ ℓ' : List P} (h : ℓ ≠ ℓ') : ∃ n, ℓ' ∉ D.N n ℓ := by
  cases ℓ' with
  | nil =>
    cases ℓ with
    | nil => exact absurd rfl h
    | cons s w =>
      refine ⟨0, ?_⟩
      rintro ⟨β, c, -, ⟨v, -, rfl⟩, he⟩
      simp at he
  | cons s' w' =>
    obtain ⟨n1, hn1, hn1'⟩ := D.eventually s'
    cases ℓ with
    | nil =>
      refine ⟨n1, fun hm => ?_⟩
      rcases mem_of_cons_mem_Tl hn1 hm with he | ⟨t, x, ht, he⟩
      · simp at he
      · simp only [List.cons.injEq] at he
        exact hn1' (he.1 ▸ ht)
    | cons s w =>
      obtain ⟨n2, hn2⟩ := exists_imp_of_imp (D.B_t1 s s')
      refine ⟨max n1 n2, fun hm => ?_⟩
      obtain ⟨v, hv, he⟩ := mem_of_cons_mem_Tl
        (fun h' => hn1 (Up_le (le_max_left _ _) h')) hm
      simp only [List.cons.injEq] at he
      have hv' : s' ∈ D.B (max n1 n2) s := he.1 ▸ hv
      by_cases hs : s' = s
      · exact h (by rw [hs, he.2])
      · exact hn2 hs (B_le (le_max_right _ _) s hv')

/-- The list space is `T₁`. -/
instance : T1Space D.Sp := by
  rw [t1Space_iff_exists_open]
  intro x y hxy
  obtain ⟨n, hn⟩ := exists_not_mem_N (D := D) hxy
  exact ⟨D.N n x, isOpen_N n x, mem_N_self n x, hn⟩

/-! ### Regularity -/

/-- The basic neighbourhoods of the empty list. -/
theorem N_nil_eq (n : ℕ) :
    D.N n [] = Tl (D.Up n) ({L | L = []} ∪ {L | ∃ t x, t ∈ D.Um n ∧ L = t :: x}) := rfl

/-- No point lies in both `Up n` and `Um m` for `n ≤ m`. -/
theorem not_Up_Um {n m : ℕ} (h : n ≤ m) {u : P} (hu : u ∈ D.Up n) : u ∉ D.Um m :=
  fun h' => disjoint_left.1 (D.disj n) hu (Um_le h h')

/-- Regularity at the empty list. -/
theorem reg_nil (n : ℕ) (L : List P) (hL : L ∉ D.N n []) :
    ∃ k, Disjoint (D.N k L) (D.N (n + 1) []) := by
  cases L with
  | nil => exact absurd (mem_N_self n []) hL
  | cons s r =>
    have hex : ∃ u ∈ s :: r, u ∉ D.Up n := by
      by_contra hc
      push Not at hc
      exact hL ⟨s :: r, [], hc, Or.inl rfl, by simp⟩
    obtain ⟨α, e, ρ, hsplit, hα, he⟩ := exists_first (D.Up n) (s :: r) hex
    have he' : e ∉ D.Um n := fun h' => hL ⟨α, e :: ρ, hα, Or.inr ⟨e, ρ, h', rfl⟩, hsplit⟩
    cases α with
    | nil =>
      simp only [List.nil_append, List.cons.injEq] at hsplit
      obtain ⟨rfl, rfl⟩ := hsplit
      obtain ⟨a, ha⟩ := D.Up_sep n s he
      obtain ⟨b, hb⟩ := D.Um_sep n s he'
      refine ⟨max (max a b) n, disjoint_left.2 fun L' h1 h2 => ?_⟩
      obtain ⟨β, c, hβ, ⟨v, hv, rfl⟩, rfl⟩ := h1
      have hva : v ∈ D.B a s := B_le (by omega) s hv
      have hvb : v ∈ D.B b s := B_le (by omega) s hv
      exact not_mem_Tl_nil rfl (fun u hu => not_Up_Um (by omega)
        (Up_le (by omega : n ≤ max (max a b) n) (hβ u hu)))
        (disjoint_left.1 ha hva) (disjoint_left.1 hb hvb) h2
    | cons a α =>
      simp only [List.cons_append, List.cons.injEq] at hsplit
      obtain ⟨rfl, rfl⟩ := hsplit
      have hs : s ∈ D.Up n := hα s (by simp)
      obtain ⟨k0, hk0⟩ := D.Up_open n s hs
      refine ⟨max k0 n, disjoint_left.2 fun L' h1 h2 => ?_⟩
      obtain ⟨β, c, hβ, ⟨v, hv, rfl⟩, rfl⟩ := h1
      have hvU : v ∈ D.Up n := hk0 (B_le (le_max_left _ _) s hv)
      refine not_mem_Tl_nil (γ := β ++ v :: α) (e := e) (ρ := ρ) (by simp)
        (fun u hu => ?_) (fun h' => he (Up_le (by omega) h'))
        (fun h' => he' (Um_le (by omega) h')) h2
      refine not_Up_Um (by omega) (n := n) ?_
      rcases List.mem_append.1 hu with h | h
      · exact Up_le (le_max_right _ _) (hβ u h)
      · rcases List.mem_cons.1 h with rfl | h
        exacts [hvU, hα u (by simp [h])]

/-- Regularity at a nonempty list. -/
theorem reg_cons (s : P) (w : List P) (n : ℕ) :
    ∃ m, ∀ L, L ∉ D.N n (s :: w) → ∃ k, Disjoint (D.N k L) (D.N m (s :: w)) := by
  obtain ⟨k0, hk0, hk0'⟩ := D.eventually s
  obtain ⟨a, ha⟩ := D.Up_sep k0 s hk0
  obtain ⟨b, hb⟩ := D.Um_sep k0 s hk0'
  obtain ⟨m1, hm1⟩ := D.B_reg s n
  refine ⟨max (max (n + 1) m1) (max a b), fun L hL => ?_⟩
  set m := max (max (n + 1) m1) (max a b)
  have hBa : ∀ v ∈ D.B m s, v ∉ D.Up (k0 + 1) := fun v hv =>
    disjoint_left.1 ha (B_le (by omega) s hv)
  have hBb : ∀ v ∈ D.B m s, v ∉ D.Um (k0 + 1) := fun v hv =>
    disjoint_left.1 hb (B_le (by omega) s hv)
  cases L with
  | nil =>
    refine ⟨max m (k0 + 1), disjoint_left.2 fun L' h1 h2 => ?_⟩
    obtain ⟨γ, c, hγ, ⟨v, hv, rfl⟩, rfl⟩ := h2
    exact not_mem_Tl_nil rfl (fun u hu => not_Up_Um (le_max_left _ _) (hγ u hu))
      (fun h' => hBa v hv (Up_le (le_max_right _ _) h'))
      (fun h' => hBb v hv (Um_le (le_max_right _ _) h')) h1
  | cons s'' w'' =>
    obtain ⟨k1, hk1⟩ := exists_imp_of_imp (hm1 s'')
    obtain ⟨k2, hk2⟩ := exists_imp_of_imp (D.Up_sep n s'')
    refine ⟨max (max k1 k2) (k0 + 1), disjoint_left.2 fun L' h1 h2 => ?_⟩
    set k := max (max k1 k2) (k0 + 1)
    obtain ⟨β, c, hβ, ⟨v'', hv'', rfl⟩, he⟩ := h1
    obtain ⟨γ, c', hγ, ⟨v, hv, rfl⟩, he'⟩ := h2
    rw [he'] at he
    -- the case where both decompositions match
    have hsame : v = v'' → w'' = w → False := by
      rintro rfl rfl
      have hs'' : s'' ∉ D.B n s := fun h' => hL (cons_mem_N h')
      exact disjoint_left.1 (hk1 hs'') (B_le (by omega) s'' hv'') (B_le (by omega) s hv)
    rcases List.append_eq_append_iff.1 he with ⟨as, h3, h4⟩ | ⟨bs, h3, h4⟩
    · cases as with
      | nil =>
        simp only [List.nil_append, List.cons.injEq] at h4
        exact hsame h4.1 h4.2.symm
      | cons a' as =>
        simp only [List.cons_append, List.cons.injEq] at h4
        exact hBa v hv (Up_le (by omega) (hβ v (by rw [h3, ← h4.1]; simp)))
    · cases bs with
      | nil =>
        simp only [List.nil_append, List.cons.injEq] at h4
        exact hsame h4.1.symm h4.2
      | cons b' bs =>
        simp only [List.cons_append, List.cons.injEq] at h4
        have hbsU : ∀ u ∈ b' :: bs, u ∈ D.Up m := fun u hu => hγ u (by rw [h3]; simp [hu])
        have hs'' : s'' ∉ D.Up n := by
          intro h'
          refine hL ⟨s'' :: bs, v :: w, fun u hu => ?_, ⟨v, B_le (by omega) s hv, rfl⟩,
            by rw [h4.2]; simp⟩
          rcases List.mem_cons.1 hu with rfl | h
          exacts [h', Up_le (by omega) (hbsU u (by simp [h]))]
        exact disjoint_left.1 (hk2 hs'') (B_le (by omega) s'' hv'')
          (Up_le (by omega) (hbsU v'' (by rw [h4.1]; simp)))

/-- Regularity at every list. -/
theorem reg (ℓ : List P) (n : ℕ) :
    ∃ m, ∀ L, L ∉ D.N n ℓ → ∃ k, Disjoint (D.N k L) (D.N m ℓ) := by
  cases ℓ with
  | nil => exact ⟨n + 1, reg_nil n⟩
  | cons s w => exact reg_cons s w n

/-- The closure of a smaller basic neighbourhood lies in a given one. -/
theorem closure_N_subset (ℓ : D.Sp) (n : ℕ) : ∃ m, closure (X := D.Sp) (D.N m ℓ) ⊆ D.N n ℓ := by
  obtain ⟨m, hm⟩ := reg ℓ n
  refine ⟨m, fun L hL => ?_⟩
  by_contra hn
  obtain ⟨k, hk⟩ := hm L hn
  obtain ⟨x, hx1, hx2⟩ := (mem_closure_iff_nhds_basis (hasBasis_nhds (D := D) L)).1 hL k trivial
  exact disjoint_left.1 hk hx2 hx1

/-- The list space is regular. -/
instance : RegularSpace D.Sp := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun ℓ O hO => ?_
  obtain ⟨n, hn⟩ := exists_N_subset hO
  obtain ⟨m, hm⟩ := closure_N_subset ℓ n
  have h1 : D.N m ℓ ∈ nhds (X := D.Sp) ℓ := (isOpen_N m ℓ).mem_nhds (mem_N_self m ℓ)
  exact ⟨closure (X := D.Sp) (D.N m ℓ), mem_of_superset h1 (subset_closure (X := D.Sp)),
    isClosed_closure (X := D.Sp), hm.trans hn⟩

/-! ### Development -/

/-- The basic neighbourhoods give a development (Heath's criterion). -/
theorem dev (ℓ : List P) (n : ℕ) : ∃ m, ∀ ℓ', ℓ ∈ D.N m ℓ' → D.N m ℓ' ⊆ D.N n ℓ := by
  cases ℓ with
  | nil =>
    refine ⟨n, fun ℓ' h => ?_⟩
    obtain ⟨β, c, -, hc, he⟩ := h
    obtain ⟨rfl, rfl⟩ := List.append_eq_nil_iff.1 he.symm
    cases ℓ' with
    | nil => exact subset_rfl
    | cons s w =>
      obtain ⟨v, -, he⟩ := hc
      simp at he
  | cons s w =>
    obtain ⟨k0, hk0, hk0'⟩ := D.eventually s
    obtain ⟨md, hmd⟩ := D.B_dev s n
    refine ⟨max (max k0 md) n, fun ℓ' h => ?_⟩
    have h' := mem_of_cons_mem_Tl (fun h' => hk0 (Up_le (by omega) h')) h
    cases ℓ' with
    | nil =>
      rcases h' with he | ⟨t, x, ht, he⟩
      · simp at he
      · simp only [List.cons.injEq] at he
        exact absurd (Um_le (by omega) (he.1 ▸ ht)) hk0'
    | cons s' w' =>
      obtain ⟨v, hv, he⟩ := h'
      simp only [List.cons.injEq] at he
      obtain ⟨rfl, rfl⟩ := he
      have hsub := hmd s' (B_le (by omega) s' hv)
      refine N_cons_subset (le_max_right _ _) ?_
      exact (B_le (by omega) s').trans hsub

/-- The list space is a Moore space. -/
theorem isMooreSpace : IsMooreSpace D.Sp := by
  refine ⟨inferInstance, inferInstance, fun m => range (D.N m), fun m => ⟨?_, ?_⟩, ?_⟩
  · rintro U ⟨ℓ, rfl⟩
    exact isOpen_N m ℓ
  · exact eq_univ_of_forall fun ℓ => ⟨D.N m ℓ, ⟨ℓ, rfl⟩, mem_N_self m ℓ⟩
  · intro x U hU hx
    obtain ⟨n, hn⟩ := exists_N_subset (hU.mem_nhds hx)
    obtain ⟨m, hm⟩ := dev x n
    refine ⟨m, ?_⟩
    rintro y ⟨S, ⟨⟨ℓ', rfl⟩, hxS⟩, hyS⟩
    exact hn (hm ℓ' hxS hyS)

/-- The list space has two distinct points. -/
theorem nontrivial [Nonempty P] : Nontrivial D.Sp :=
  ⟨⟨([] : List P), [Classical.arbitrary P], (List.cons_ne_nil _ _).symm⟩⟩

/-! ### The copies of `P` -/

variable {Y : Type} [TopologicalSpace Y] {F : D.Sp → Y}

/-- Near the empty list (the lower end of every copy). -/
theorem tendsto_nil (hF : Continuous F) (w : List P) {V : Set Y} (hV : V ∈ 𝓝 (F [])) :
    ∃ n, ∀ s ∈ D.Um n, F (s :: w) ∈ V := by
  obtain ⟨n, hn⟩ := exists_N_subset (hF.continuousAt.preimage_mem_nhds hV)
  exact ⟨n, fun s hs => hn (subset_Tl (Or.inr ⟨s, w, hs, rfl⟩))⟩

/-- Near a point `s :: w` of the copy attached at `w`. -/
theorem tendsto_cons (hF : Continuous F) (s : P) (w : List P) {V : Set Y}
    (hV : V ∈ 𝓝 (F (s :: w))) : ∃ n, ∀ t ∈ D.B n s, F (t :: w) ∈ V := by
  obtain ⟨n, hn⟩ := exists_N_subset (hF.continuousAt.preimage_mem_nhds hV)
  exact ⟨n, fun t ht => hn (cons_mem_N ht)⟩

/-- Near `w` itself (the upper end of the copy attached at `w`). -/
theorem tendsto_self (hF : Continuous F) (w : List P) {V : Set Y} (hV : V ∈ 𝓝 (F w)) :
    ∃ n, ∀ s ∈ D.Up n, F (s :: w) ∈ V := by
  obtain ⟨n, hn⟩ := exists_N_subset (hF.continuousAt.preimage_mem_nhds hV)
  exact ⟨n, fun s hs => hn (cons_mem_Tl hs (mem_N_self n w))⟩

end NbhdData

end TopologyByExample.BrandenburgMysior

end
end _Consolidated_016

-- Source: TbeOp4484/Knaster.lean
section _Consolidated_017

/-!
# The three-branch Knaster continuum and its involution

Reflection of the interval commutes with its three-branch sawtooth map. The induced
involution of the inverse limit interchanges the constant endpoint sequences.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

@[expose] public noncomputable section

open Set Topology unitInterval
open TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4484

/-- The piecewise linear fold with slopes three, minus three and three. -/
def fold (t : ℝ) := max (3 * t - 2) (min (3 * t) (2 - 3 * t))

/-- The fold preserves the unit interval. -/
theorem fold_mem (t : I) : fold t ∈ Icc (0 : ℝ) 1 := by
  have ht₀ := t.property.1
  have ht₁ := t.property.2
  simp only [mem_Icc, fold, max_def, min_def]
  split_ifs <;> constructor <;> linarith

/-- The three-branch sawtooth bonding map. -/
def bond : C(I, I) where
  toFun x := ⟨fold x, fold_mem x⟩
  continuous_toFun := by unfold fold; fun_prop

/-- The bonding map commutes with reflection. -/
theorem bond_symm (x : I) : bond (σ x) = σ (bond x) := by
  apply Subtype.ext
  change fold (1 - (x : ℝ)) = 1 - fold x
  simp only [fold, max_def, min_def]
  split_ifs <;> linarith

private def a : I := ⟨1 / 3, by constructor <;> norm_num⟩
private def b : I := ⟨2 / 3, by constructor <;> norm_num⟩

private theorem bond_zero : bond 0 = 0 := Subtype.ext (by norm_num [bond, fold])
private theorem bond_one : bond 1 = 1 := Subtype.ext (by norm_num [bond, fold])
private theorem bond_a : bond a = 1 := Subtype.ext (by norm_num [bond, fold, a])
private theorem bond_b : bond b = 0 := Subtype.ext (by norm_num [bond, fold, b])

private theorem full {K : Set I} (hK : IsPreconnected K) {x y : I}
    (hx : x ∈ K) (hy : y ∈ K) (hx' : bond x = 0) (hy' : bond y = 1) :
    bond '' K = univ := by
  have h := hK.image bond bond.continuous.continuousOn
  exact eq_univ_of_forall fun z ↦ h.Icc_subset ⟨x, hx, hx'⟩ ⟨y, hy, hy'⟩ ⟨bot_le, le_top⟩

private theorem surjective_bond : Function.Surjective bond := by
  simpa only [image_univ, range_eq_univ] using
    full isPreconnected_univ (mem_univ 0) (mem_univ 1) bond_zero bond_one

private theorem fold_cover {K L : Set I} (hK : IsPreconnected K) (hL : IsPreconnected L)
    (hcov : K ∪ L = univ) : bond '' K = univ ∨ bond '' L = univ := by
  have h₀ : (0 : I) ∈ K ∪ L := hcov ▸ mem_univ 0
  have ha : a ∈ K ∪ L := hcov ▸ mem_univ a
  have hb : b ∈ K ∪ L := hcov ▸ mem_univ b
  have hab : a ∈ Icc (0 : I) b := ⟨bot_le, by change (1 : ℝ) / 3 ≤ 2 / 3; norm_num⟩
  rcases ha with ha | ha
  · by_cases h : (0 : I) ∈ K
    · exact Or.inl (full hK h ha bond_zero bond_a)
    · by_cases h' : b ∈ K
      · exact Or.inl (full hK h' ha bond_b bond_a)
      · have hm := hL.Icc_subset (h₀.resolve_left h) (hb.resolve_left h') hab
        exact Or.inr (full hL (h₀.resolve_left h) hm bond_zero bond_a)
  · by_cases h : (0 : I) ∈ L
    · exact Or.inr (full hL h ha bond_zero bond_a)
    · by_cases h' : b ∈ L
      · exact Or.inr (full hL h' ha bond_b bond_a)
      · have hm := hK.Icc_subset (h₀.resolve_right h) (hb.resolve_right h') hab
        exact Or.inl (full hK (h₀.resolve_right h) hm bond_zero bond_a)

/-- The inverse limit of the interval under the three-branch sawtooth map. -/
abbrev Knaster := Limit (X := fun _ ↦ I) (fun _ ↦ bond)

/-- A compatible metric for the inverse-limit topology. -/
@[instance_reducible] def knasterMetric : MetricSpace Knaster :=
  TopologicalSpace.metrizableSpaceMetric Knaster

attribute [local instance] knasterMetric

private def endpoint (i : I) (h : bond i = i) : Knaster := ⟨fun _ ↦ i, fun _ ↦ h⟩

private theorem endpoints_ne : endpoint 0 bond_zero ≠ endpoint 1 bond_one :=
  fun h ↦ zero_ne_one (congrArg (fun x : Knaster ↦ x.val 0) h)

/-- The constant endpoint threads give distinct points. -/
instance : Nontrivial Knaster := ⟨⟨_, _, endpoints_ne⟩⟩

/-- The three-branch Knaster continuum is chainable. -/
theorem knaster_chainable : IsChainableContinuum Knaster := by
  refine ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩, ?_⟩
  have h := ArcLike.hasIntervalMaps_of_inverse_limit_homeomorph (fun _ ↦ bond)
    (fun _ ↦ surjective_bond) (Homeomorph.refl Knaster)
  intro ε hε
  obtain ⟨f, hf, hsmall⟩ := h ε hε
  exact ⟨f, f.continuous, hf, fun _ x y hx hy ↦ hsmall x y (hx.trans hy.symm)⟩

/-- The three-branch Knaster continuum is indecomposable. -/
theorem knaster_indecomposable : IndecomposableSpace Knaster :=
  indecomposableSpace (X := fun _ ↦ I) (fun _ ↦ bond) (fun _ ↦ surjective_bond)
    (fun _ _ _ _ hK _ hL hcov ↦ fold_cover hK hL hcov)

/-- Coordinatewise reflection through the midpoint of the interval. -/
def reflection : C(Knaster, Knaster) :=
  lift (X := fun _ ↦ I) (fun _ ↦ bond)
    (fun n ↦ unitInterval.symmHomeomorph.toContinuousMap.comp (projection _ n))
    (fun n x ↦ (bond_symm _).trans (congrArg _ (x.property n)))

/-- Applying the coordinate reflection twice fixes each point. -/
theorem reflection_involutive : Function.Involutive reflection := fun x ↦
  Subtype.ext (funext fun n ↦ unitInterval.symm_symm (x.val n))

/-- Reflection interchanges the two distinct constant endpoint sequences. -/
theorem exists_reflection_ne : ∃ x : Knaster, reflection x ≠ x := by
  refine ⟨endpoint 0 bond_zero, ?_⟩
  have h : reflection (endpoint 0 bond_zero) = endpoint 1 bond_one :=
    Subtype.ext (funext fun _ ↦ unitInterval.symm_zero)
  exact fun he ↦ endpoints_ne (he.symm.trans h)

end TopologyByExample.OpenProblems.Solutions.TbeOp4484

end
end _Consolidated_017

-- Source: TbeOp4644/Migrant.lean
section _Consolidated_018

/-!
# Countable closed migrant covers for free actions of finite groups

Let a finite group `G` act freely by homeomorphisms on a Hausdorff subparacompact space `X`. A set
`A` is *migrant* if `g • A` misses `A` for every `g ≠ 1`. We show that `X` is covered by countably
many closed migrant sets.

Every point has a migrant open neighbourhood, since the finitely many points of its orbit can be
separated by open sets. A *good family* is a discrete family of closed sets, each contained in a
migrant open set. Using subparacompactness, every good family `𝒦` extends to good families
`𝒦'ₘ` (`m ∈ ℕ`), each covering the union of `𝒦`, whose unions together cover `X`. Iterating along
finite sequences of natural numbers gives countably many good families such that every finite set,
in particular every orbit, lies in the union of one of them. Given a good family `𝒦`, fix a linear
order on its members; the points `x` whose whole orbit lies in the union of `𝒦` and whose own
member is the least among the members met by the orbit form a closed migrant set `E`, and every
orbit lying in the union of `𝒦` meets `E`. The translates of these sets form the cover.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4644

variable {X : Type*} [TopologicalSpace X]

/-- A family of sets is *discrete* if every point has an open neighbourhood meeting at most one
member of the family. -/
def Disc (𝒜 : Set (Set X)) : Prop :=
  ∀ x, ∃ U, IsOpen U ∧ x ∈ U ∧
    ∀ A ∈ 𝒜, ∀ B ∈ 𝒜, (U ∩ A).Nonempty → (U ∩ B).Nonempty → A = B

namespace Disc

/-- A subfamily of a discrete family is discrete. -/
theorem mono {𝒜 ℬ : Set (Set X)} (h : Disc 𝒜) (hs : ℬ ⊆ 𝒜) : Disc ℬ := fun x => by
  obtain ⟨U, hU, hx, hd⟩ := h x
  exact ⟨U, hU, hx, fun A hA B hB => hd A (hs hA) B (hs hB)⟩

/-- Two members of a discrete family with a common point are equal. -/
theorem eq_of_mem {𝒜 : Set (Set X)} (h : Disc 𝒜) {A B : Set X} (hA : A ∈ 𝒜) (hB : B ∈ 𝒜)
    {x : X} (hxA : x ∈ A) (hxB : x ∈ B) : A = B := by
  obtain ⟨U, -, hx, hd⟩ := h x
  exact hd A hA B hB ⟨x, hx, hxA⟩ ⟨x, hx, hxB⟩

/-- A discrete family is locally finite. -/
theorem locallyFinite {𝒜 : Set (Set X)} (h : Disc 𝒜) :
    LocallyFinite ((↑) : 𝒜 → Set X) := fun x => by
  obtain ⟨U, hU, hx, hd⟩ := h x
  refine ⟨U, hU.mem_nhds hx, Set.Subsingleton.finite ?_⟩
  intro A hA B hB
  obtain ⟨y, hy1, hy2⟩ := hA
  obtain ⟨z, hz1, hz2⟩ := hB
  exact Subtype.ext (hd A A.property B B.property ⟨y, hy2, hy1⟩ ⟨z, hz2, hz1⟩)

/-- The union of a discrete family of closed sets is closed. -/
theorem isClosed_sUnion {𝒜 : Set (Set X)} (h : Disc 𝒜) (hc : ∀ A ∈ 𝒜, IsClosed A) :
    IsClosed (⋃₀ 𝒜) := by
  rw [sUnion_eq_iUnion]
  exact h.locallyFinite.isClosed_iUnion fun A => hc A A.property

end Disc

/-- A locally finite family of pairwise disjoint closed sets is discrete. -/
theorem disc_of_locallyFinite {𝒜 : Set (Set X)} (hc : ∀ A ∈ 𝒜, IsClosed A)
    (hp : ∀ A ∈ 𝒜, ∀ B ∈ 𝒜, (A ∩ B).Nonempty → A = B)
    (hlf : ∀ x, ∃ U, IsOpen U ∧ x ∈ U ∧ {A | A ∈ 𝒜 ∧ (U ∩ A).Nonempty}.Finite) : Disc 𝒜 := by
  intro x
  obtain ⟨U, hU, hx, hfin⟩ := hlf x
  set S := {A | (A ∈ 𝒜 ∧ (U ∩ A).Nonempty) ∧ x ∉ A}
  have hS : S.Finite := hfin.subset fun A hA => hA.1
  refine ⟨U ∩ ⋂ A ∈ S, Aᶜ, hU.inter (hS.isOpen_biInter fun A hA => (hc A hA.1.1).isOpen_compl),
    ⟨hx, mem_iInter₂.2 fun A hA => hA.2⟩, ?_⟩
  have key : ∀ A ∈ 𝒜, ((U ∩ ⋂ A ∈ S, Aᶜ) ∩ A).Nonempty → x ∈ A := by
    rintro A hA ⟨y, ⟨hyU, hyI⟩, hyA⟩
    by_contra hxA
    exact (mem_iInter₂.1 hyI A ⟨⟨hA, y, hyU, hyA⟩, hxA⟩) hyA
  intro A hA B hB h1 h2
  exact hp A hA B hB ⟨x, key A hA h1, key B hB h2⟩

/-- Two members of a discrete indexed family with a common point have the same index. -/
theorem eq_of_isDiscreteFamily {ι : Type*} {F : ι → Set X} (h : IsDiscreteFamily F) {i j : ι}
    (hij : (F i ∩ F j).Nonempty) : i = j := by
  obtain ⟨y, hi, hj⟩ := hij
  obtain ⟨U, -, hy, hd⟩ := h y
  exact hd i j ⟨y, hy, hi⟩ ⟨y, hy, hj⟩

/-- A discrete indexed family is locally finite. -/
theorem locallyFinite_of_isDiscreteFamily {ι : Type*} {F : ι → Set X} (h : IsDiscreteFamily F) :
    LocallyFinite F := fun x => by
  obtain ⟨U, hU, hx, hd⟩ := h x
  refine ⟨U, hU.mem_nhds hx, Set.Subsingleton.finite ?_⟩
  intro i hi j hj
  obtain ⟨y, hy1, hy2⟩ := hi
  obtain ⟨z, hz1, hz2⟩ := hj
  exact hd i j ⟨y, hy2, hy1⟩ ⟨z, hz2, hz1⟩

variable {G : Type*} [Group G]

/-- A set `A` is *migrant* for an action `act` of `G` if `act g` maps no point of `A` into `A`
for `g ≠ 1`. -/
def Mig (act : G → X ≃ₜ X) (A : Set X) : Prop := ∀ g : G, g ≠ 1 → ∀ x ∈ A, act g x ∉ A

/-- A *good family*: a discrete family of closed sets, each contained in a migrant open set. -/
structure Good (act : G → X ≃ₜ X) (𝒦 : Set (Set X)) : Prop where
  /-- The family is discrete. -/
  disc : Disc 𝒦
  /-- Its members are closed. -/
  closed : ∀ P ∈ 𝒦, IsClosed P
  /-- Each member lies in a migrant open set. -/
  mig : ∀ P ∈ 𝒦, ∃ U, IsOpen U ∧ Mig act U ∧ P ⊆ U

/-- The empty family is good. -/
theorem good_empty (act : G → X ≃ₜ X) : Good act ∅ :=
  ⟨fun _ => ⟨univ, isOpen_univ, trivial, by simp⟩, by simp, by simp⟩

/-- For a free action of a finite group on a Hausdorff space, every point has a migrant open
neighbourhood. -/
theorem exists_mig_nhds [T2Space X] [Finite G] (act : G → X ≃ₜ X) (h1 : ∀ x, act 1 x = x)
    (hfree : ∀ g : G, g ≠ 1 → ∀ x, act g x ≠ x) (x : X) :
    ∃ U, IsOpen U ∧ Mig act U ∧ x ∈ U := by
  obtain ⟨V, hV, hdisj⟩ := (finite_range fun g : G => act g x).t2_separation
  refine ⟨⋂ g : G, act g ⁻¹' V (act g x),
    isOpen_iInter_of_finite fun g => (hV _).2.preimage (act g).continuous, ?_,
    mem_iInter.2 fun g => (hV _).1⟩
  intro h hh w hw hhw
  have a1 : act h w ∈ V (act h x) := mem_iInter.1 hw h
  have a2 : act 1 (act h w) ∈ V (act 1 x) := mem_iInter.1 hhw 1
  rw [h1, h1] at a2
  have hne : x ≠ act h x := (hfree h hh x).symm
  have hd : Disjoint (V x) (V (act h x)) :=
    hdisj ⟨1, h1 x⟩ (mem_range_self h) hne
  exact disjoint_left.1 hd a2 a1

/-- The extension step: a good family `𝒦` extends to good families `𝒦' m`, each covering the
union of `𝒦`, whose unions together cover the space. -/
theorem extend (act : G → X ≃ₜ X) (hsp : IsSubparacompact X)
    (hloc : ∀ x, ∃ U, IsOpen U ∧ Mig act U ∧ x ∈ U) {𝒦 : Set (Set X)} (h𝒦 : Good act 𝒦) :
    ∃ 𝒦' : ℕ → Set (Set X), (∀ m, Good act (𝒦' m) ∧ ⋃₀ 𝒦 ⊆ ⋃₀ 𝒦' m) ∧
      ∀ x, ∃ m, x ∈ ⋃₀ 𝒦' m := by
  classical
  have hDc : IsClosed (⋃₀ 𝒦) := h𝒦.disc.isClosed_sUnion h𝒦.closed
  choose! U hUo hUm hPU using h𝒦.mig
  set O : Set X → Set X := fun P => U P \ ⋃₀ (𝒦 \ {P}) with hO
  have hOo : ∀ P ∈ 𝒦, IsOpen (O P) := fun P hP =>
    (hUo P hP).sdiff ((h𝒦.disc.mono sdiff_subset).isClosed_sUnion fun A hA => h𝒦.closed A hA.1)
  have hPO : ∀ P ∈ 𝒦, P ⊆ O P := by
    intro P hP y hy
    refine ⟨hPU P hP hy, ?_⟩
    rintro ⟨Q, ⟨hQ, hQP⟩, hyQ⟩
    exact hQP (h𝒦.disc.eq_of_mem hQ hP hyQ hy)
  have hOQ : ∀ P ∈ 𝒦, ∀ Q ∈ 𝒦, ∀ y ∈ O P, y ∈ Q → Q = P := by
    intro P hP Q hQ y hy hyQ
    by_contra hne
    exact hy.2 ⟨Q, ⟨hQ, hne⟩, hyQ⟩
  let 𝒪 : Set (Set X) :=
    {V | (∃ P ∈ 𝒦, V = O P) ∨ ∃ W, IsOpen W ∧ Mig act W ∧ V = W \ ⋃₀ 𝒦}
  have h𝒪o : ∀ V ∈ 𝒪, IsOpen V := by
    rintro V (⟨P, hP, rfl⟩ | ⟨W, hW, -, rfl⟩)
    · exact hOo P hP
    · exact hW.sdiff hDc
  have h𝒪c : ⋃₀ 𝒪 = univ := by
    refine eq_univ_of_forall fun x => ?_
    by_cases hx : x ∈ ⋃₀ 𝒦
    · obtain ⟨P, hP, hxP⟩ := hx
      exact ⟨O P, Or.inl ⟨P, hP, rfl⟩, hPO P hP hxP⟩
    · obtain ⟨W, hW, hWm, hxW⟩ := hloc x
      exact ⟨W \ ⋃₀ 𝒦, Or.inr ⟨W, hW, hWm, rfl⟩, hxW, hx⟩
  obtain ⟨ι, F, hF, hcov⟩ := hsp 𝒪 h𝒪o h𝒪c
  have hlab : ∀ n i, ∃ o : Option (Set X), (∀ P, o = some P → P ∈ 𝒦 ∧ F n i ⊆ O P) ∧
      (o = none → ∃ W, IsOpen W ∧ Mig act W ∧ F n i ⊆ W \ ⋃₀ 𝒦) := by
    intro n i
    obtain ⟨V, hV, hFV⟩ := ((hF n).2 i).2
    rcases hV with ⟨P, hP, rfl⟩ | ⟨W, hW, hWm, rfl⟩
    · refine ⟨some P, ⟨fun Q hQ => ?_, fun h => by cases h⟩⟩
      obtain rfl := Option.some.inj hQ
      exact ⟨hP, hFV⟩
    · exact ⟨none, ⟨fun Q hQ => (by cases hQ), fun _ => ⟨W, hW, hWm, hFV⟩⟩⟩
  choose lab hlabs hlabn using hlab
  let A : ℕ → Set X → Set X := fun n P => P ∪ ⋃ i, ⋃ (_ : lab n i = some P), F n i
  let 𝒦' : ℕ → Set (Set X) := fun n => A n '' 𝒦 ∪ F n '' {i | lab n i = none}
  have hmemA : ∀ n P y, y ∈ A n P ↔ y ∈ P ∨ ∃ i, lab n i = some P ∧ y ∈ F n i := by
    intro n P y
    simp only [A, mem_union, mem_iUnion, exists_prop]
  have hFF : ∀ n i j, (F n i ∩ F n j).Nonempty → i = j := fun n i j h =>
    eq_of_isDiscreteFamily (hF n).1 h
  have hAc : ∀ n, ∀ P ∈ 𝒦, IsClosed (A n P) := by
    intro n P hP
    refine (h𝒦.closed P hP).union ?_
    refine LocallyFinite.isClosed_iUnion (f := fun i => ⋃ (_ : lab n i = some P), F n i)
      ((locallyFinite_of_isDiscreteFamily (hF n).1).subset
        fun i => iUnion_subset fun _ => subset_rfl) fun i => ?_
    by_cases h : lab n i = some P
    · simpa [h] using ((hF n).2 i).1
    · simp [h]
  have hmix : ∀ n, ∀ P ∈ 𝒦, ∀ j, lab n j = none → ∀ y, y ∈ A n P → y ∈ F n j → False := by
    intro n P hP j hj y hyA hyj
    obtain ⟨W, -, -, hsub⟩ := hlabn n j hj
    rcases (hmemA n P y).1 hyA with hyP | ⟨i, hi, hyi⟩
    · exact (hsub hyj).2 ⟨P, hP, hyP⟩
    · rw [hFF n i j ⟨y, hyi, hyj⟩, hj] at hi
      cases hi
  have hgood : ∀ n, Good act (𝒦' n) := by
    intro n
    have hc : ∀ B ∈ 𝒦' n, IsClosed B := by
      rintro B (⟨P, hP, rfl⟩ | ⟨i, -, rfl⟩)
      · exact hAc n P hP
      · exact ((hF n).2 i).1
    refine ⟨disc_of_locallyFinite hc ?_ ?_, hc, ?_⟩
    · rintro B (⟨P, hP, rfl⟩ | ⟨i, hi, rfl⟩) B' (⟨Q, hQ, rfl⟩ | ⟨j, hj, rfl⟩) ⟨y, hy, hy'⟩
      · suffices P = Q by rw [this]
        rcases (hmemA n P y).1 hy with hyP | ⟨i, hi, hyi⟩ <;>
          rcases (hmemA n Q y).1 hy' with hyQ | ⟨j, hj, hyj⟩
        · exact h𝒦.disc.eq_of_mem hP hQ hyP hyQ
        · exact hOQ Q hQ P hP y ((hlabs n j Q hj).2 hyj) hyP
        · exact (hOQ P hP Q hQ y ((hlabs n i P hi).2 hyi) hyQ).symm
        · rw [hFF n i j ⟨y, hyi, hyj⟩] at hi
          exact Option.some.inj (hi.symm.trans hj)
      · exact (hmix n P hP j hj y hy hy').elim
      · exact (hmix n Q hQ i hi y hy' hy).elim
      · rw [hFF n i j ⟨y, hy, hy'⟩]
    · intro x
      obtain ⟨U₁, hU₁, hx₁, hd₁⟩ := h𝒦.disc x
      obtain ⟨U₂, hU₂, hx₂, hd₂⟩ := (hF n).1 x
      refine ⟨U₁ ∩ U₂, hU₁.inter hU₂, ⟨hx₁, hx₂⟩, ?_⟩
      have s1 : {P | P ∈ 𝒦 ∧ (U₁ ∩ P).Nonempty}.Subsingleton := fun P hP Q hQ =>
        hd₁ P hP.1 Q hQ.1 hP.2 hQ.2
      have s2 : {P | ∃ i, lab n i = some P ∧ (U₂ ∩ F n i).Nonempty}.Subsingleton := by
        rintro P ⟨i, hi, hi'⟩ Q ⟨j, hj, hj'⟩
        rw [hd₂ i j hi' hj'] at hi
        exact Option.some.inj (hi.symm.trans hj)
      have s3 : {i | (U₂ ∩ F n i).Nonempty}.Subsingleton := fun i hi j hj => hd₂ i j hi hj
      refine (((s1.finite.image (A n)).union (s2.finite.image (A n))).union
        (s3.finite.image (F n))).subset ?_
      rintro B ⟨(⟨P, hP, rfl⟩ | ⟨i, -, rfl⟩), z, ⟨hz₁, hz₂⟩, hzB⟩
      · rcases (hmemA n P z).1 hzB with hzP | ⟨i, hi, hzi⟩
        · exact Or.inl (Or.inl ⟨P, ⟨hP, z, hz₁, hzP⟩, rfl⟩)
        · exact Or.inl (Or.inr ⟨P, ⟨i, hi, z, hz₂, hzi⟩, rfl⟩)
      · exact Or.inr ⟨i, ⟨z, hz₂, hzB⟩, rfl⟩
    · rintro B (⟨P, hP, rfl⟩ | ⟨i, hi, rfl⟩)
      · exact ⟨U P, hUo P hP, hUm P hP, union_subset (hPU P hP)
          (iUnion₂_subset fun i hi => (hlabs n i P hi).2.trans sdiff_subset)⟩
      · obtain ⟨W, hW, hWm, hsub⟩ := hlabn n i hi
        exact ⟨W, hW, hWm, hsub.trans sdiff_subset⟩
  refine ⟨𝒦', fun m => ⟨hgood m, ?_⟩, fun x => ?_⟩
  · rintro y ⟨P, hP, hyP⟩
    exact ⟨A m P, Or.inl ⟨P, hP, rfl⟩, Or.inl hyP⟩
  · have hx : x ∈ ⋃ n, ⋃ i, F n i := by rw [hcov]; trivial
    obtain ⟨n, i, hx⟩ : ∃ n i, x ∈ F n i := by simpa using hx
    refine ⟨n, ?_⟩
    cases h : lab n i with
    | none => exact ⟨F n i, Or.inr ⟨i, h, rfl⟩, hx⟩
    | some P =>
      exact ⟨A n P, Or.inl ⟨P, (hlabs n i P h).1, rfl⟩, (hmemA n P x).2 (Or.inr ⟨i, h, hx⟩)⟩

/-- One point of each orbit: for a good family `𝒦` there is a closed migrant set `E` meeting
every orbit that lies in the union of `𝒦`. -/
theorem exists_section [Finite G] (act : G → X ≃ₜ X) (h1 : ∀ x, act 1 x = x)
    (hmul : ∀ g h x, act (g * h) x = act g (act h x)) {𝒦 : Set (Set X)} (h𝒦 : Good act 𝒦) :
    ∃ E : Set X, IsClosed E ∧ Mig act E ∧
      ∀ x, (∀ g, act g x ∈ ⋃₀ 𝒦) → ∃ h, x ∈ act h '' E := by
  classical
  have hC : IsClosed (⋃₀ 𝒦) := h𝒦.disc.isClosed_sUnion h𝒦.closed
  have hmem : ∀ y ∈ ⋃₀ 𝒦, ∃ P ∈ 𝒦, y ∈ P := fun y hy => hy
  choose! mem hmem𝒦 hmemy using hmem
  have hmem_eq : ∀ y, ∀ P ∈ 𝒦, y ∈ P → mem y = P := fun y P hP hy =>
    h𝒦.disc.eq_of_mem (hmem𝒦 y ⟨P, hP, hy⟩) hP (hmemy y ⟨P, hP, hy⟩) hy
  let ι : Set X ↪ Cardinal := embeddingToCardinal
  let Z : Set X := {x | ∀ g, act g x ∈ ⋃₀ 𝒦}
  have hZ : IsClosed Z := by
    have : Z = ⋂ g, act g ⁻¹' ⋃₀ 𝒦 := by ext; simp [Z]
    rw [this]
    exact isClosed_iInter fun g => hC.preimage (act g).continuous
  have hZC : ∀ x ∈ Z, x ∈ ⋃₀ 𝒦 := fun x hx => by
    have := hx 1
    rwa [h1] at this
  let E : Set X := {x | x ∈ Z ∧ ∀ g, ι (mem x) ≤ ι (mem (act g x))}
  refine ⟨E, ?_, ?_, ?_⟩
  · let T : 𝒦 → Set X := fun P =>
      P.val ∩ Z ∩ ⋂ g, act g ⁻¹' ⋃₀ {Q | Q ∈ 𝒦 ∧ ι P.val ≤ ι Q}
    have hET : E = ⋃ P, T P := by
      ext x
      constructor
      · rintro ⟨hxZ, hle⟩
        have hxC := hZC x hxZ
        refine mem_iUnion.2 ⟨⟨mem x, hmem𝒦 x hxC⟩, ⟨hmemy x hxC, hxZ⟩, mem_iInter.2 fun g => ?_⟩
        exact ⟨mem (act g x), ⟨hmem𝒦 _ (hxZ g), hle g⟩, hmemy _ (hxZ g)⟩
      · intro hx
        obtain ⟨⟨P, hP⟩, ⟨hxP, hxZ⟩, hg⟩ := mem_iUnion.1 hx
        refine ⟨hxZ, fun g => ?_⟩
        obtain ⟨Q, ⟨hQ, hPQ⟩, hgQ⟩ := mem_iInter.1 hg g
        rw [hmem_eq x P hP hxP, hmem_eq _ Q hQ hgQ]
        exact hPQ
    rw [hET]
    refine LocallyFinite.isClosed_iUnion (f := T)
      (h𝒦.disc.locallyFinite.subset fun P => inter_subset_left.trans inter_subset_left)
      fun P => ?_
    exact ((h𝒦.closed P P.property).inter hZ).inter (isClosed_iInter fun g =>
      ((h𝒦.disc.mono (ℬ := {Q | Q ∈ 𝒦 ∧ ι P.val ≤ ι Q}) fun Q hQ => hQ.1).isClosed_sUnion
        fun Q hQ => h𝒦.closed Q hQ.1).preimage (act g).continuous)
  · rintro h hh x ⟨hxZ, hle⟩ ⟨hhxZ, hle'⟩
    have hxC := hZC x hxZ
    have hhxC := hZC _ hhxZ
    have e1 := hle h
    have e2 := hle' h⁻¹
    rw [← hmul, inv_mul_cancel, h1] at e2
    have heq : mem x = mem (act h x) := ι.injective (le_antisymm e1 e2)
    obtain ⟨W, -, hWm, hPW⟩ := h𝒦.mig _ (hmem𝒦 x hxC)
    have hx' : act h x ∈ mem x := by
      rw [heq]
      exact hmemy _ hhxC
    exact hWm h hh x (hPW (hmemy x hxC)) (hPW hx')
  · intro x hx
    obtain ⟨g₀, hg₀⟩ := Finite.exists_min fun g => ι (mem (act g x))
    refine ⟨g₀⁻¹, act g₀ x, ⟨fun g => ?_, fun g => ?_⟩, ?_⟩
    · rw [← hmul]
      exact hx _
    · rw [← hmul]
      exact hg₀ _
    · rw [← hmul, inv_mul_cancel, h1]

/-- A free action of a finite group on a Hausdorff subparacompact space admits a countable cover
by closed migrant sets. -/
theorem exists_countable_closed_migrant_cover [Finite G] [T2Space X] (act : G → X ≃ₜ X)
    (hsp : IsSubparacompact X) (h1 : ∀ x, act 1 x = x)
    (hmul : ∀ g h x, act (g * h) x = act g (act h x))
    (hfree : ∀ g : G, g ≠ 1 → ∀ x : X, act g x ≠ x) :
    ∃ F : ℕ → Set X, (∀ n, IsClosed (F n) ∧ ∀ g : G, g ≠ 1 → Disjoint (act g '' F n) (F n)) ∧
      ⋃ n, F n = univ := by
  classical
  have hloc := exists_mig_nhds act h1 hfree
  have hext : ∀ 𝒦 : {𝒦 : Set (Set X) // Good act 𝒦},
      ∃ 𝒦' : ℕ → {𝒦 : Set (Set X) // Good act 𝒦},
        (∀ m, ⋃₀ 𝒦.val ⊆ ⋃₀ (𝒦' m).val) ∧ ∀ x, ∃ m, x ∈ ⋃₀ (𝒦' m).val := by
    rintro ⟨𝒦, h𝒦⟩
    obtain ⟨𝒦', h', hc⟩ := extend act hsp hloc h𝒦
    exact ⟨fun m => ⟨𝒦' m, (h' m).1⟩, fun m => (h' m).2, hc⟩
  choose ext hext₁ hext₂ using hext
  let K : List ℕ → {𝒦 : Set (Set X) // Good act 𝒦} := fun s =>
    s.foldl ext ⟨∅, good_empty act⟩
  have hK : ∀ s m, K (s ++ [m]) = ext (K s) m := fun s m => by
    simp [K, List.foldl_append]
  have htree : ∀ S : Finset X, ∃ s, (S : Set X) ⊆ ⋃₀ (K s).val := by
    intro S
    induction S using Finset.induction_on with
    | empty => exact ⟨[], by simp⟩
    | insert y S _ ih =>
      obtain ⟨s, hs⟩ := ih
      obtain ⟨m, hm⟩ := hext₂ (K s) y
      refine ⟨s ++ [m], ?_⟩
      rw [hK, Finset.coe_insert]
      exact insert_subset hm (hs.trans (hext₁ _ m))
  choose E hEc hEm hEcov using fun s => exists_section act h1 hmul (K s).property
  have : Fintype G := Fintype.ofFinite G
  obtain ⟨f, hf⟩ := exists_surjective_nat (List ℕ × G)
  refine ⟨fun n => act (f n).2 '' E (f n).1, fun n => ⟨?_, fun g hg => ?_⟩, ?_⟩
  · exact (act (f n).2).isClosedMap _ (hEc _)
  · set k := (f n).2
    rw [disjoint_left]
    rintro _ ⟨_, ⟨a, ha, rfl⟩, rfl⟩ ⟨b, hb, hab⟩
    have hne : k⁻¹ * g * k ≠ 1 := by
      intro h
      apply hg
      calc g = k * (k⁻¹ * g * k) * k⁻¹ := by group
        _ = 1 := by rw [h, mul_one, mul_inv_cancel]
    refine hEm _ (k⁻¹ * g * k) hne a ha ?_
    rw [hmul, hmul, ← hab, ← hmul, inv_mul_cancel, h1]
    exact hb
  · refine eq_univ_of_forall fun x => ?_
    obtain ⟨s, hs⟩ := htree (Finset.univ.image fun g => act g x)
    obtain ⟨h, hh⟩ := hEcov s x fun g => hs (by simp)
    obtain ⟨n, hn⟩ := hf (s, h)
    exact mem_iUnion.2 ⟨n, by rw [hn]; exact hh⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4644

end
end _Consolidated_018

-- Source: WeakSelections/Basic.lean
section _Consolidated_019

/-!
# Tournaments from continuous weak selections

A weak selection `f` on `X` decides every pair of points: `f (x, y) = x` says that `x` is chosen
from `{x, y}`. We work with the relation `R x y :↔ f (x, y) = x` abstractly. It is a
*tournament* (`IsTourn`): total and antisymmetric, but in general not transitive. When `f` is
continuous on `X × X` and `X` is Hausdorff, it has the *separation property* `Sep`: if `R s t`
and `s ≠ t`, then `s` and `t` have neighbourhoods `G` and `H` with `R g h` and `g ≠ h` for all
`g ∈ G` and `h ∈ H`. Everything later is proved for an abstract tournament with the separation
property, so that the order-reversed relation `flip R` can be used for the dual statements.

Consequences recorded here: the graph of `R` is closed; the closed rays `{y | R y x}` and
`{y | R x y}` are closed; the open rays are open (this is Gutev and Nogura's observation that the
selection topology is coarser than the topology of `X`, *Selections and order-like relations*,
Appl. Gen. Topol. 2 (2001), Thm 3.5, as quoted by Motooka, *Weak selections and countable
compactness*, Topology Proc. 53 (2019), Thm 2.2; Gutev and Nogura's paper was not consulted);
and, for `R c a` with `c ≠ a`, the point `a` has a neighbourhood whose closure lies in the open
ray above `c`. The proofs are short and were written directly for this file.

The separation property is the condition under which `TbeOp0906/Selection.lean`
(`hasWeakSelection_of_tournament`) builds a continuous weak selection from a relation on pairs;
`sep_of_selection` below is the converse direction on Hausdorff spaces. The two files use
opposite conventions for which point a relation marks as chosen.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.WeakSelections

open TopologyByExample.OpenProblems

variable {X : Type*} [TopologicalSpace X]

/-- A *tournament* on `X`: a total antisymmetric relation (`R x y` reads "`x` is chosen from
`{x, y}`"). -/
structure IsTourn (R : X → X → Prop) : Prop where
  /-- Any two points are comparable. -/
  total : ∀ x y, R x y ∨ R y x
  /-- Antisymmetry. -/
  antisymm : ∀ x y, R x y → R y x → x = y

/-- The *separation property* of a relation: whenever `R s t` with `s ≠ t`, there are
neighbourhoods `G` of `s` and `H` of `t` with `R g h` and `g ≠ h` for all `g ∈ G`, `h ∈ H`. -/
def Sep (R : X → X → Prop) : Prop :=
  ∀ s t, R s t → s ≠ t → ∃ G ∈ 𝓝 s, ∃ H ∈ 𝓝 t, ∀ g ∈ G, ∀ h ∈ H, R g h ∧ g ≠ h

omit [TopologicalSpace X] in
/-- The reversed relation of a tournament is a tournament. -/
theorem IsTourn.flip {R : X → X → Prop} (hR : IsTourn R) : IsTourn (flip R) :=
  ⟨fun x y => hR.total y x, fun x y h1 h2 => hR.antisymm x y h2 h1⟩

omit [TopologicalSpace X] in
/-- In a tournament, `R x y` fails exactly when `y` is strictly below `x`. -/
theorem IsTourn.not_iff {R : X → X → Prop} (hR : IsTourn R) {x y : X} :
    ¬ R x y ↔ R y x ∧ y ≠ x := by
  constructor
  · intro h
    refine ⟨(hR.total x y).resolve_left h, ?_⟩
    rintro rfl
    rcases hR.total y y with h' | h' <;> exact h h'
  · rintro ⟨h1, h2⟩ h3
    exact h2 (hR.antisymm _ _ h1 h3)

omit [TopologicalSpace X] in
/-- In a tournament, every point is related to itself. -/
theorem IsTourn.refl {R : X → X → Prop} (hR : IsTourn R) (x : X) : R x x :=
  (hR.total x x).elim id id

/-- The separation property passes to the reversed relation. -/
theorem Sep.flip {R : X → X → Prop} (hS : Sep R) : Sep (flip R) := by
  intro s t hst hne
  obtain ⟨G, hG, H, hH, h⟩ := hS t s hst (Ne.symm hne)
  exact ⟨H, hH, G, hG, fun g hg k hk => ⟨(h k hk g hg).1, (h k hk g hg).2.symm⟩⟩

/-- The graph of a tournament with the separation property is closed. -/
theorem Sep.isClosed_graph {R : X → X → Prop} (hR : IsTourn R) (hS : Sep R) :
    IsClosed {q : X × X | R q.1 q.2} := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  rintro ⟨s, t⟩ hq
  obtain ⟨h1, h2⟩ := hR.not_iff.1 hq
  obtain ⟨H, hH, G, hG, h⟩ := hS t s h1 h2
  filter_upwards [prod_mem_nhds hG hH] with q hq hR'
  exact (h q.2 hq.2 q.1 hq.1).2 (hR.antisymm _ _ (h q.2 hq.2 q.1 hq.1).1 hR')

/-- The closed lower ray `{y | R y x}` is closed. -/
theorem Sep.isClosed_le {R : X → X → Prop} (hR : IsTourn R) (hS : Sep R) (x : X) :
    IsClosed {y | R y x} :=
  (hS.isClosed_graph hR).preimage (continuous_id.prodMk continuous_const)

/-- The closed upper ray `{y | R x y}` is closed. -/
theorem Sep.isClosed_ge {R : X → X → Prop} (hR : IsTourn R) (hS : Sep R) (x : X) :
    IsClosed {y | R x y} :=
  (hS.isClosed_graph hR).preimage (continuous_const.prodMk continuous_id)

/-- The open lower ray below `p` is a neighbourhood of each of its points. -/
theorem Sep.lt_mem_nhds {R : X → X → Prop} (hS : Sep R) {a p : X} (h : R a p) (hne : a ≠ p) :
    {w | R w p ∧ w ≠ p} ∈ 𝓝 a := by
  obtain ⟨G, hG, H, hH, hGH⟩ := hS a p h hne
  exact mem_of_superset hG fun g hg => hGH g hg p (mem_of_mem_nhds hH)

/-- If `R c a` and `c ≠ a`, then `a` has a neighbourhood whose closure lies in the open upper
ray above `c`. -/
theorem Sep.exists_nhds_closure {R : X → X → Prop} (hR : IsTourn R) (hS : Sep R) {c a : X}
    (h : R c a) (hne : c ≠ a) : ∃ Q ∈ 𝓝 a, ∀ v ∈ closure Q, R c v ∧ c ≠ v := by
  obtain ⟨G, hG, H, hH, hGH⟩ := hS c a h hne
  refine ⟨H, hH, fun v hv => ⟨?_, ?_⟩⟩
  · exact closure_minimal (fun k hk => (hGH c (mem_of_mem_nhds hG) k hk).1)
      (hS.isClosed_ge hR c) hv
  · rintro rfl
    obtain ⟨k, hkG, hkH⟩ := mem_closure_iff_nhds.1 hv G hG
    exact (hGH k hkG k hkH).2 rfl

omit [TopologicalSpace X] in
/-- The tournament of a weak selection. -/
theorem isTourn_of_selection {f : X × X → X} (hsym : ∀ x y, f (x, y) = f (y, x))
    (hsel : ∀ x y, f (x, y) = x ∨ f (x, y) = y) : IsTourn fun x y => f (x, y) = x := by
  refine ⟨fun x y => ?_, fun x y h1 h2 => ?_⟩
  · rcases hsel x y with h | h
    · exact Or.inl h
    · exact Or.inr (by rw [hsym]; exact h)
  · rw [← h1, hsym, h2]

/-- The tournament of a continuous weak selection on a Hausdorff space has the separation
property. -/
theorem sep_of_selection [T2Space X] {f : X × X → X} (hf : Continuous f)
    (hsel : ∀ x y, f (x, y) = x ∨ f (x, y) = y) : Sep fun x y => f (x, y) = x := by
  intro s t hst hne
  obtain ⟨P, W, hP, hW, hsP, htW, hPW⟩ := t2_separation hne
  have hfs : f (s, t) ∈ P := by rw [hst]; exact hsP
  have hpre : f ⁻¹' P ∈ 𝓝 (s, t) := hf.continuousAt.preimage_mem_nhds (hP.mem_nhds hfs)
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 hpre
  refine ⟨u ∩ P, inter_mem hu (hP.mem_nhds hsP), v ∩ W, inter_mem hv (hW.mem_nhds htW),
    fun g hg k hk => ⟨?_, ?_⟩⟩
  · have hfP : f (g, k) ∈ P := huv ⟨hg.1, hk.1⟩
    rcases hsel g k with h | h
    · exact h
    · rw [h] at hfP
      exact absurd hk.2 (Set.disjoint_left.1 hPW hfP)
  · rintro rfl
    exact Set.disjoint_left.1 hPW hg.2 hk.2

/-- A Hausdorff space with a continuous weak selection carries a tournament with the separation
property. -/
theorem exists_tourn_sep [T2Space X] (h : HasWeakSelection X) :
    ∃ R : X → X → Prop, IsTourn R ∧ Sep R := by
  obtain ⟨f, hf, hsym, hsel⟩ := h
  exact ⟨_, isTourn_of_selection hsym hsel, sep_of_selection hf hsel⟩

end TopologyByExample.OpenProblems.Solutions.WeakSelections

end
end _Consolidated_019

-- Source: AffineMinimality/Gauge.lean
section _Consolidated_020

/-!
# A continuous length on a real affine group

The length controls both the translation and the operator norm of an affine transformation
and its inverse. Its conjugates separate points.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology
namespace TopologyByExample.OpenProblems.Solutions.AffineMinimality
namespace Motion
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace ℝ H]
/-- The operator norm of the linear part, with a lower bound of one. -/
noncomputable def bound (g : Motion H) : ℝ := max 1 ‖g.operator.val‖
/-- The sum of the norm bound for the linear part and the translation norm. -/
noncomputable def size (g : Motion H) : ℝ := bound g + ‖g.shift‖
/-- The larger size of an affine transformation and its inverse. -/
noncomputable def symSize (g : Motion H) : ℝ := max (size g) (size g⁻¹)
/-- The logarithm of the symmetric size. -/
noncomputable def len (g : Motion H) : ℝ := Real.log (symSize g)
lemma one_le_bound (g : Motion H) : 1 ≤ bound g := le_max_left ..
lemma norm_le_bound (g : Motion H) : ‖g.operator.val‖ ≤ bound g := le_max_right ..
lemma one_le_size (g : Motion H) : 1 ≤ size g :=
  (one_le_bound g).trans (le_add_of_nonneg_right (norm_nonneg _))
lemma one_le_symSize (g : Motion H) : 1 ≤ symSize g :=
  (one_le_size g).trans (le_max_left ..)
lemma size_mul (g h : Motion H) : size (g*h) ≤ size g * size h := by
  have hb : bound (g*h) ≤ bound g * bound h := by
    apply max_le
    · simpa using mul_le_mul (one_le_bound g) (one_le_bound h) zero_le_one
        (by linarith [one_le_bound g])
    · exact (norm_mul_le g.operator.val h.operator.val).trans
        (mul_le_mul (norm_le_bound g) (norm_le_bound h) (norm_nonneg _)
          (by linarith [one_le_bound g]))
  have ha := (g.operator.val.le_opNorm h.shift).trans
    (mul_le_mul_of_nonneg_right (norm_le_bound g) (norm_nonneg _))
  have hv := norm_add_le g.shift (g.act h.shift)
  change bound (g*h) + ‖g.shift + g.act h.shift‖ ≤ (bound g + ‖g.shift‖) * (bound h + ‖h.shift‖)
  change ‖g.act h.shift‖ ≤ _ at ha
  nlinarith [mul_le_mul_of_nonneg_left (one_le_bound h) (norm_nonneg g.shift),
    mul_nonneg (norm_nonneg g.shift) (norm_nonneg h.shift)]
lemma len_mul (g h : Motion H) : len (g*h) ≤ len g + len h := by
  have hp (x : Motion H) : 0 < symSize x := zero_lt_one.trans_le (one_le_symSize x)
  rw [len,len,len,← Real.log_mul (hp g).ne' (hp h).ne']
  apply Real.log_le_log (hp _)
  apply max_le
  · exact (size_mul g h).trans (mul_le_mul (le_max_left ..) (le_max_left ..)
      (zero_le_one.trans (one_le_size h)) (hp g).le)
  · rw [mul_inv_rev]
    refine (size_mul h⁻¹ g⁻¹).trans ?_
    rw [mul_comm]
    exact mul_le_mul (le_max_right ..) (le_max_right ..)
      (zero_le_one.trans (one_le_size _)) (hp g).le
lemma len_inv (g : Motion H) : len g⁻¹ = len g := by
  simp [len,symSize,max_comm]
lemma continuous_len : Continuous (len (H := H)) := by
  have h : Continuous (size (H := H)) :=
    (continuous_const.max continuous_linear.norm).add continuous_shift.norm
  exact (h.max (h.comp continuous_inv)).log fun g => (zero_lt_one.trans_le (one_le_symSize g)).ne'
lemma len_one [Nontrivial H] : len (1 : Motion H) = 0 := by
  simp [len,symSize,size,bound,show (1 : Motion H).shift = 0 from rfl,
    show (1 : Motion H).operator = 1 from rfl]
lemma pos_len (g : Motion H) (hg : g.shift ≠ 0) : 0 < len g := by
  apply Real.log_pos
  exact ((one_le_bound g).trans_lt (lt_add_of_pos_right _
    (norm_pos_iff.mpr hg))).trans_le (le_max_left ..)
lemma separated (g : Motion H) (hg : g ≠ 1) : ∃ x, 0 < len (x⁻¹*g*x) := by
  by_contra! hn
  have hv (v : H) : -v + g.shift + g.act v = 0 := by
    let x : Motion H := (v,1)
    by_contra h
    exact (hn x).not_gt (pos_len _ (by exact h))
  have hz : g.shift = 0 := by simpa [act] using hv 0
  apply hg
  apply motion_ext hz
  apply Units.ext
  ext v
  have := hv v
  change g.act v = v
  rw [hz, add_zero] at this
  simpa [← add_assoc] using congrArg (v + ·) this
end Motion
end TopologyByExample.OpenProblems.Solutions.AffineMinimality

end
end _Consolidated_020

-- Source: CpIntervalSquare/Matching.lean
section _Consolidated_021

/-!
# Matching coordinates across a continuous right inverse

Suppose a continuous map between two pointwise function spaces has a continuous right inverse.
Apply the finite control lemma in each direction. At least one reverse control set must contain
the original output coordinate. Otherwise a function supported away from all of the reverse
controls contradicts the right inverse identity. Labelling the two matched coordinates gives
a countable cover by closed relations, each single-valued in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.CpIntervalSquare

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private def zeroFn (X : Type) [TopologicalSpace X] : CpSpace X :=
  ⟨fun _ ↦ 0, continuous_const⟩

private def rescale (G : CpSpace Y → CpSpace X) (k : ℕ) (f : CpSpace Y) : CpSpace X :=
  ⟨fun x ↦ ((k : ℝ) + 2) * ((G f).val x - (G (zeroFn Y)).val x),
    continuous_const.mul ((G f).prop.sub (G (zeroFn Y)).prop)⟩

private theorem continuous_rescale (G : CpSpace Y → CpSpace X) (hG : Continuous G) (k : ℕ) :
    Continuous (rescale G k) :=
  (continuous_pi (fun x ↦ continuous_const.mul
    ((((continuous_apply x).comp continuous_subtypeVal).comp hG).sub continuous_const))).subtype_mk
      _

/-- If `H` admits a continuous right inverse, countably many closed partial matchings between
the bases cover its output base. Each matching has injective projections in both directions. -/
theorem closed_matching_cover [T35Space X] [T35Space Y]
    [SeparableSpace C(X, ℝ)] [SeparableSpace C(Y, ℝ)]
    (H : CpSpace X → CpSpace Y) (hH : Continuous H)
    (G : CpSpace Y → CpSpace X) (hG : Continuous G) (hs : RightInverse G H) :
    ∃ R : (Code × ℕ × Code) → Set (Y × X), (∀ j, IsClosed (R j)) ∧
      (∀ j y x x', (y, x) ∈ R j → (y, x') ∈ R j → x = x') ∧
      (∀ j x y y', (y, x) ∈ R j → (y', x) ∈ R j → y = y') ∧
      (∀ y, ∃ j x, (y, x) ∈ R j) := by
  classical
  let R (j : Code × ℕ × Code) : Set (Y × X) :=
    {p | pivot H j.1 p} ∩ Prod.swap ⁻¹' {p | pivot (rescale G j.2.1) j.2.2 p}
  refine ⟨R, fun j ↦ (closed_pivot H j.1).inter ((closed_pivot _ _).preimage
    (continuous_snd.prodMk continuous_fst)), ?_, ?_, ?_⟩
  · exact fun j y x x' h h' ↦ unique H j.1 h.1 h'.1
  · exact fun j x y y' h h' ↦ unique (rescale G j.2.1) j.2.2 h.2 h'.2
  intro y
  obtain ⟨k, S, ctrl, lab⟩ := forward H hH (G (zeroFn Y))
    (fun z ↦ congrArg (fun f : CpSpace Y ↦ f.val z) (hs (zeroFn Y))) y
  have hz (x : X) : (rescale G k (zeroFn Y)).val x = 0 := by simp [rescale]
  choose n T rev labels using fun x : S ↦
    forward (rescale G k) (continuous_rescale G hG k) (zeroFn Y) hz x.val
  let A : Set Y := ⋃ x : S, ↑(T x)
  have hit : y ∈ A := by
    by_contra miss
    have fin : A.Finite := finite_iUnion fun x ↦ (T x).finite_toSet
    obtain ⟨v, hv, hy, hA⟩ := CompletelyRegularSpace.completely_regular_isOpen y Aᶜ
      fin.isClosed.isOpen_compl miss
    let g : CpSpace Y := ⟨fun t ↦ 2 * (1 - (v t).val),
      continuous_const.mul (continuous_const.sub (continuous_subtypeVal.comp hv))⟩
    have hg (z : Y) (zh : z ∈ A) : g.val z = 0 := by
      have h : v z = 1 := hA (by simpa only [compl_compl] using zh)
      simp [g, h]
    have bound := ctrl (G g) (fun x hx ↦ by
      let i : S := ⟨x, hx⟩
      have hb := rev i g (fun z hz ↦ by
        rw [hg z (mem_iUnion.mpr ⟨i, hz⟩)]
        change dist (0 : ℝ) 0 < 1 / ((n i : ℝ) + 1)
        rw [dist_self]
        positivity)
      change |((k : ℝ) + 2) * ((G g).val x - (G (zeroFn Y)).val x)| ≤ 1 at hb
      rw [abs_mul, abs_of_pos (by positivity : 0 < (k : ℝ) + 2)] at hb
      rw [Real.dist_eq, lt_div_iff₀ (by positivity)]
      by_cases he : |(G g).val x - (G (zeroFn Y)).val x| = 0
      · simp [he]
      · have hp := lt_of_le_of_ne (abs_nonneg _) (Ne.symm he)
        nlinarith)
    rw [hs g] at bound
    norm_num [g, hy] at bound
  obtain ⟨x, hx⟩ := mem_iUnion.mp hit
  obtain ⟨c, hc⟩ := lab x.val x.prop
  obtain ⟨d, hd⟩ := labels x y hx
  exact ⟨(c, k, d), x.val, hc, hd⟩

end TopologyByExample.OpenProblems.Solutions.CpIntervalSquare

end
end _Consolidated_021

-- Source: SakaiRetract.lean
section _Consolidated_022

/-!
# Retractions of Sakai's ordinal space

Cutting the ordinal coordinate at a countable height gives a continuous idempotent map.
Its range embeds in the product of the real line with a countable ordinal interval, so the
range is second countable and has a countable network.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SakaiOrdinal

/-- Retain the real coordinate and truncate the ordinal coordinate at height `a`. -/
noncomputable def retract (φ : ℝ → OmegaOne) (a : OmegaOne) (x : X φ) : X φ :=
  ⟨(x.val.1, min x.val.2 a), (min_le_left _ _).trans x.property⟩

/-- Truncation is continuous in the order topology. -/
theorem continuous_retract (φ : ℝ → OmegaOne) (a : OmegaOne) : Continuous (retract φ a) :=
  ((continuous_fst.comp continuous_subtypeVal).prodMk
    ((continuous_snd.comp continuous_subtypeVal).min continuous_const)).subtype_mk _

/-- Points at or below the chosen height are fixed. -/
theorem retract_eq_of_le {φ : ℝ → OmegaOne} {a : OmegaOne} {x : X φ} (hx : x.val.2 ≤ a) :
    retract φ a x = x := Subtype.ext (Prod.ext rfl (min_eq_left hx))

/-- Cutting an already truncated point leaves it unchanged. -/
theorem retract_idem (φ : ℝ → OmegaOne) (a : OmegaOne) (x : X φ) :
    retract φ a (retract φ a x) = retract φ a x := retract_eq_of_le (min_le_right _ _)

/-- The range of a truncation is second countable. -/
theorem secondCountable_range_retract (φ : ℝ → OmegaOne) (a : OmegaOne) :
    SecondCountableTopology (range (retract φ a)) := by
  let R := range (retract φ a)
  have h (y : R) : y.val.val.2 ≤ a := by
    obtain ⟨x, hx⟩ := y.property
    rw [← hx]
    exact min_le_right _ _
  let e (y : R) : ℝ × Iic a := (y.val.val.1, ⟨y.val.val.2, h y⟩)
  let p (y : ℝ × Iic a) : ℝ × OmegaOne := (y.1, y.2.val)
  have hc : Continuous (fun y : R => y.val.val) := continuous_subtypeVal.comp continuous_subtypeVal
  have he : IsEmbedding e := IsEmbedding.of_comp
    ((continuous_fst.comp hc).prodMk ((continuous_snd.comp hc).subtype_mk _))
    (g := p) (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))
    (IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal)
  have : Countable (Iic a) := (OmegaOne.countable_Iic a).to_subtype
  exact he.secondCountableTopology

/-- Each truncation has countable network in its range. -/
theorem countableNetwork_range_retract (φ : ℝ → OmegaOne) (a : OmegaOne) :
    HasCountableNetwork (range (retract φ a)) := by
  have := secondCountable_range_retract φ a
  let R := range (retract φ a)
  refine ⟨countableBasis R, countable_countableBasis R, ?_⟩
  intro U hU x hx
  exact (isBasis_countableBasis R).exists_subset_of_mem_open hx hU

end TopologyByExample.OpenProblems.Solutions.SakaiOrdinal

end
end _Consolidated_022

-- Source: SelectionAdditivity/ClosedHeredity.lean
section _Consolidated_023

/-!
# `S_fin(Γ, Ω)` and `S₁(Γ, Ω)` pass to closed subspaces

If `Z` has the selection property `S_fin(Γ, Ω)` (or `S₁(Γ, Ω)`) and `f : C → Z` is a closed
embedding, then `C` has the same property. Given open `γ`-covers of `C`, extend each member
`V` to the open set `f '' V ∪ (range f)ᶜ` of `Z`; this gives open `γ`-covers of `Z`. Apply the
property in `Z` and take preimages of the selected sets. In particular both properties are
hereditary for closed subsets and invariant under homeomorphisms.

## Main results

* `TopologyByExample.SelectionPrinciples.selectionSfin_gamma_omega_of_isClosedEmbedding`
* `TopologyByExample.SelectionPrinciples.selectionS1_gamma_omega_of_isClosedEmbedding`
* `TopologyByExample.SelectionPrinciples.selectionSfin_gamma_omega_of_isClosed` and
  `TopologyByExample.SelectionPrinciples.selectionS1_gamma_omega_of_isClosed`: closed subspaces.
* `TopologyByExample.SelectionPrinciples.selectionSfin_gamma_omega_congr` and
  `TopologyByExample.SelectionPrinciples.selectionS1_gamma_omega_congr`: homeomorphism invariance.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function Topology TopologyByExample.OpenProblems

namespace TopologyByExample.SelectionPrinciples

variable {C Z : Type*} [TopologicalSpace C] [TopologicalSpace Z]

/-- `S_fin(Γ, Ω)` passes from a space to any space that closed-embeds in it. -/
theorem selectionSfin_gamma_omega_of_isClosedEmbedding {f : C → Z} (hf : IsClosedEmbedding f)
    (hZ : SelectionSfin (gammaCovers Z) (omegaCovers Z)) :
    SelectionSfin (gammaCovers C) (omegaCovers C) := by
  intro 𝒰 h𝒰
  obtain ⟨𝒢, h𝒢, hω⟩ := hZ (fun n => closedExtend f '' 𝒰 n)
    (fun n => image_closedExtend_mem_gammaCovers hf (h𝒰 n))
  refine ⟨fun n => (f ⁻¹' ·) '' 𝒢 n, fun n => ⟨(h𝒢 n).1.image _, ?_⟩, ?_⟩
  · rintro _ ⟨W, hW, rfl⟩
    obtain ⟨V, hV, rfl⟩ := (h𝒢 n).2 hW
    simpa only [preimage_closedExtend hf.injective] using hV
  · rw [← image_iUnion]
    refine image_preimage_mem_omegaCovers hf.continuous hω fun W hW => ?_
    obtain ⟨n, hn⟩ := mem_iUnion.1 hW
    obtain ⟨V, hV, rfl⟩ := (h𝒢 n).2 hn
    rw [preimage_closedExtend hf.injective]
    rintro rfl
    exact (h𝒰 n).1.not_univ hV

/-- `S₁(Γ, Ω)` passes from a space to any space that closed-embeds in it. -/
theorem selectionS1_gamma_omega_of_isClosedEmbedding {f : C → Z} (hf : IsClosedEmbedding f)
    (hZ : SelectionS1 (gammaCovers Z) (omegaCovers Z)) :
    SelectionS1 (gammaCovers C) (omegaCovers C) := by
  intro 𝒰 h𝒰
  obtain ⟨U, hU, hω⟩ := hZ (fun n => closedExtend f '' 𝒰 n)
    (fun n => image_closedExtend_mem_gammaCovers hf (h𝒰 n))
  choose V hV hVU using hU
  have hVeq : ∀ n, f ⁻¹' U n = V n := fun n => by
    rw [← hVU n, preimage_closedExtend hf.injective]
  refine ⟨V, hV, ?_⟩
  have : range V = (f ⁻¹' ·) '' range U := by
    rw [← range_comp]
    exact congrArg range (funext fun n => (hVeq n).symm)
  rw [this]
  refine image_preimage_mem_omegaCovers hf.continuous hω ?_
  rintro _ ⟨n, rfl⟩
  rw [hVeq n]
  rintro h
  exact (h𝒰 n).1.not_univ (h ▸ hV n)

/-- `S_fin(Γ, Ω)` is hereditary for closed subsets. -/
theorem selectionSfin_gamma_omega_of_isClosed {A : Set Z} (hA : IsClosed A)
    (hZ : SelectionSfin (gammaCovers Z) (omegaCovers Z)) :
    SelectionSfin (gammaCovers A) (omegaCovers A) :=
  selectionSfin_gamma_omega_of_isClosedEmbedding hA.isClosedEmbedding_subtypeVal hZ

/-- `S₁(Γ, Ω)` is hereditary for closed subsets. -/
theorem selectionS1_gamma_omega_of_isClosed {A : Set Z} (hA : IsClosed A)
    (hZ : SelectionS1 (gammaCovers Z) (omegaCovers Z)) :
    SelectionS1 (gammaCovers A) (omegaCovers A) :=
  selectionS1_gamma_omega_of_isClosedEmbedding hA.isClosedEmbedding_subtypeVal hZ

/-- `S_fin(Γ, Ω)` is invariant under homeomorphisms. -/
theorem selectionSfin_gamma_omega_congr (e : C ≃ₜ Z) :
    SelectionSfin (gammaCovers C) (omegaCovers C) ↔
      SelectionSfin (gammaCovers Z) (omegaCovers Z) :=
  ⟨selectionSfin_gamma_omega_of_isClosedEmbedding e.symm.isClosedEmbedding,
    selectionSfin_gamma_omega_of_isClosedEmbedding e.isClosedEmbedding⟩

/-- `S₁(Γ, Ω)` is invariant under homeomorphisms. -/
theorem selectionS1_gamma_omega_congr (e : C ≃ₜ Z) :
    SelectionS1 (gammaCovers C) (omegaCovers C) ↔
      SelectionS1 (gammaCovers Z) (omegaCovers Z) :=
  ⟨selectionS1_gamma_omega_of_isClosedEmbedding e.symm.isClosedEmbedding,
    selectionS1_gamma_omega_of_isClosedEmbedding e.isClosedEmbedding⟩

end TopologyByExample.SelectionPrinciples

end
end _Consolidated_023

-- Source: TbeOp0898/Essential.lean
section _Consolidated_024

/-!
# A minimal dense subgroup is essential

`essential_of_minimal`: a minimal dense subgroup `G` of a Hausdorff topological group `K` meets
every nontrivial closed normal subgroup `N` of `K`. This is the special case, for the inclusion
of `G`, of `TbeOp1153.not_isMinimalGroup_of_closedSubgroup` (if `N` met `G` only in `1`, the
quotient map would induce a strictly coarser Hausdorff group topology on `G`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0898

/-- A minimal dense subgroup of a Hausdorff topological group meets every nontrivial
closed normal subgroup. -/
theorem essential_of_minimal {K : Type} [Group K] [TopologicalSpace K] [IsTopologicalGroup K]
    [T2Space K] (G : Subgroup K) (hd : Dense (G : Set K)) (minimal : IsMinimalGroup G) :
    Essential G := by
  intro N normal closed nontriv
  by_contra! fail
  exact TbeOp1153.not_isMinimalGroup_of_closedSubgroup G.subtype continuous_subtypeVal
    (by simpa [DenseRange] using hd) N closed nontriv
    (fun d hd => Subtype.ext (fail _ hd d.property)) minimal

end TopologyByExample.OpenProblems.Solutions.TbeOp0898

end
end _Consolidated_024
