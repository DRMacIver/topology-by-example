/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Nat.Factorial.Basic
public import Mathlib.Topology.InductiveDimension.Classes
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Spaces.SparseTwin018
public import TopologyByExample.Spaces.SparseTwin034
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SparseTwin042
public import TopologyByExample.Theorems.TinyBundle007
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle014

/-!
# `TopologyByExample.Theorems.TinyBundle021`

Antichain bundle of 5 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CombBroomArcs
section _Consolidated_001

/-!
# Arcs in the comb and the closed broom

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- Any comb of vertical teeth over a horizontal interval is arc connected. -/
theorem CombSpace.injectivelyPathConnectedSpace_combOf {T : Set ℝ} (hT : T ⊆ Icc 0 1) :
    InjectivelyPathConnectedSpace (CombSpace.combOf T) := by
  let s := CombSpace.combOf T
  let B := Icc (0 : ℝ) 1 ×ˢ ({0} : Set ℝ)
  have hB : Convex ℝ B := (convex_Icc 0 1).prod (convex_singleton 0)
  have hb : B ⊆ s := subset_union_left
  have h0 : ((0 : ℝ), (0 : ℝ)) ∈ B := ⟨⟨le_rfl, zero_le_one⟩, rfl⟩
  let o : s := ⟨(0, 0), hb h0⟩
  have hub (x : s) : ArcJoined x o := by
    rcases x.property with hx | ⟨hx, hy⟩
    · exact arcJoined_of_segment_subset ((hB.segment_subset hx h0).trans hb)
    let foot : s := ⟨(x.val.1, 0), hb ⟨hT hx, rfl⟩⟩
    have hf : foot.val ∈ B := ⟨hT hx, rfl⟩
    have ht : Convex ℝ ({x.val.1} ×ˢ Icc (0 : ℝ) 1) :=
      (convex_singleton _).prod (convex_Icc 0 1)
    have hsub : {x.val.1} ×ˢ Icc (0 : ℝ) 1 ⊆ s := by
      rintro z ⟨hz, hz'⟩
      exact Or.inr ⟨(mem_singleton_iff.mp hz) ▸ hx, hz'⟩
    have hxf : ArcJoined x foot := arcJoined_of_segment_subset ((ht.segment_subset
      (show x.val ∈ _ from ⟨rfl, hy⟩)
      (show foot.val ∈ _ from ⟨rfl, le_rfl, zero_le_one⟩)).trans hsub)
    exact hxf.trans (arcJoined_of_segment_subset ((hB.segment_subset hf h0).trans hb))
  exact ⟨fun x y ↦ (hub x).trans (hub y).symm⟩

/-- The comb space is arc connected. -/
theorem CombSpace.injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace CombSpace :=
  injectivelyPathConnectedSpace_combOf teeth_subset_Icc

/-- The union of the segments of any set of slopes is star-convex at the origin. -/
theorem Broom.starConvex_spread_image (S : Set ℝ) :
    StarConvex ℝ (0 : ℝ × ℝ) (Broom.spread '' (Icc 0 1 ×ˢ S)) := by
  rintro _ ⟨⟨t, s⟩, ⟨ht, hs⟩, rfl⟩ a b ha hb hab
  have hbt : b * t ∈ Icc (0 : ℝ) 1 :=
    ⟨mul_nonneg hb ht.1, (mul_le_mul_of_nonneg_left ht.2 hb).trans (by nlinarith)⟩
  refine ⟨(b * t, s), ⟨hbt, hs⟩, ?_⟩
  ext <;> simp [spread, mul_assoc]

/-- The closed broom is arc connected. -/
theorem ClosedInfiniteBroom.injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace
    ClosedInfiniteBroom := by
  change InjectivelyPathConnectedSpace Broom.closedInfiniteBroom
  rw [Broom.closedInfiniteBroom_eq]
  exact injectivelyPathConnectedSpace_of_starConvex (Broom.starConvex_spread_image _)

end TopologyByExample
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.ContinuousSelections
section _Consolidated_002

/-!
# Continuous-image characterizations of selection

An open cover of a zero-dimensional Lindelöf space has a countable clopen
refinement. The first member containing a point is a continuous natural-valued
selector. Applying this to a sequence of covers proves the converses to the
Baire-image bounds for Hurewicz and Menger spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics

variable {X : Type} [TopologicalSpace X] [LindelofSpace X] [ZeroDimensionalSpace X]

/-- An open cover admits an enumerated clopen refinement, with source members recorded. -/
theorem IsOpenCover.exists_clopen_enumeration {𝒰 : Set (Set X)} (h𝒰 : IsOpenCover 𝒰) :
    ∃ U V : ℕ → Set X, (∀ n, U n ∈ 𝒰) ∧ (∀ n, IsClopen (V n) ∧ V n ⊆ U n) ∧
      ∀ x, ∃ n, x ∈ V n := by
  classical
  let I := {V : Set X // IsClopen V ∧ ∃ U ∈ 𝒰, V ⊆ U}
  have hx (x : X) : ∃ V : I, x ∈ V.val := by
    obtain ⟨U, hU, hxU⟩ := h𝒰.covers x
    obtain ⟨V, hV, hxV, hVU⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open
      hxU (h𝒰.isOpen _ hU)
    exact ⟨⟨V, hV, U, hU, hVU⟩, hxV⟩
  let : Nonempty X := h𝒰.toIsCover.nonempty_type
  let : Nonempty I := ⟨(hx (Classical.choice ‹Nonempty X›)).choose⟩
  obtain ⟨e, he⟩ := isLindelof_univ.indexed_countable_subcover (fun V : I ↦ V.val)
    (fun V ↦ V.property.1.isOpen) (by
      intro x _
      obtain ⟨V, hV⟩ := hx x
      exact mem_iUnion.mpr ⟨V, hV⟩)
  choose U hU hVU using fun n ↦ (e n).property.2
  exact ⟨U, fun n ↦ (e n).val, hU, fun n ↦ ⟨(e n).property.1, hVU n⟩,
    fun x ↦ mem_iUnion.mp (he (mem_univ x))⟩

/-- The first index at which a point belongs to an enumerated cover. -/
def firstCoverIndex (V : ℕ → Set X) (hc : ∀ x, ∃ n, x ∈ V n) (x : X) : ℕ := by
  classical
  exact Nat.find (hc x)

omit [LindelofSpace X] [ZeroDimensionalSpace X] in
/-- The first clopen set containing a point depends continuously on the point. -/
theorem continuous_first_clopen_index {V : ℕ → Set X} (hV : ∀ n, IsClopen (V n))
    (hc : ∀ x, ∃ n, x ∈ V n) : Continuous (firstCoverIndex V hc) := by
  classical
  apply continuous_discrete_rng.mpr
  intro n
  have he : firstCoverIndex V hc ⁻¹' {n} = V n ∩ ⋂ k ∈ Finset.range n, (V k)ᶜ := by
    ext x
    simp only [firstCoverIndex, mem_preimage, mem_singleton_iff, Nat.find_eq_iff, mem_inter_iff,
      mem_iInter, Finset.mem_range, mem_compl_iff]
  rw [he]
  exact (hV n).isOpen.inter
    (isOpen_biInter_finset fun k _ ↦ (hV k).isClosed.isOpen_compl)

/-- A continuous index chooses a source-cover member containing each point. -/
theorem IsOpenCover.exists_continuous_selector {𝒰 : Set (Set X)} (h𝒰 : IsOpenCover 𝒰) :
    ∃ (U : ℕ → Set X) (f : X → ℕ), (∀ n, U n ∈ 𝒰) ∧ Continuous f ∧ ∀ x, x ∈ U (f x) := by
  classical
  obtain ⟨U, V, hU, hV, hc⟩ := h𝒰.exists_clopen_enumeration
  exact ⟨U, firstCoverIndex V hc, hU,
    continuous_first_clopen_index (fun n ↦ (hV n).1) hc,
    fun x ↦ (hV _).2 (Nat.find_spec (hc x))⟩

/-- Boundedness of every continuous Baire-space image implies Hurewicz selection. -/
theorem hurewicz_of_continuous_images_bounded
    (h : ∀ f : X → ℕ → ℕ, Continuous f → IsEventuallyBounded (range f)) : Hurewicz X := by
  classical
  intro 𝒰 h𝒰 hn
  choose U f hU hf hc using fun n ↦ (h𝒰 n).exists_continuous_selector
  have hcont : Continuous (fun x n ↦ f n x) := continuous_pi hf
  obtain ⟨g, hg⟩ := h (fun x n ↦ f n x) hcont
  let F (n : ℕ) := initialSelection (U n) (g n)
  have hF (n : ℕ) : (↑(F n) : Set (Set X)) ⊆ 𝒰 n := initialSelection_subset (hU n) _
  refine ⟨F, hF, gammaCovers_of_eventual_finite_selections h𝒰 hn F hF ?_⟩
  intro x
  filter_upwards [hg (fun n ↦ f n x) (mem_range_self x)] with n hn
  exact mem_sUnion_initialSelection hn (hc n x)

/-- The continuous-image boundedness characterization of Hurewicz selection. -/
theorem hurewicz_iff_continuous_images_bounded : Hurewicz X ↔
    ∀ f : X → ℕ → ℕ, Continuous f → IsEventuallyBounded (range f) :=
  ⟨fun h _ hf ↦ h.isEventuallyBounded_range hf, hurewicz_of_continuous_images_bounded⟩

/-- Nondomination of every continuous Baire-space image implies Menger selection. -/
theorem menger_of_continuous_images_not_dominating
    (h : ∀ f : X → ℕ → ℕ, Continuous f → ¬IsDominating (range f)) : Menger X := by
  classical
  intro 𝒰 h𝒰
  choose U f hU hf hc using fun n ↦ (h𝒰 n).exists_continuous_selector
  have hcont : Continuous (fun x n ↦ f n x) := continuous_pi hf
  have hex : ∃ g : ℕ → ℕ, ∀ x, ¬g ≤ᶠ[atTop] (fun n ↦ f n x) := by
    have hn := h (fun x n ↦ f n x) hcont
    simpa only [IsDominating, mem_range, forall_exists_index, forall_apply_eq_imp_iff,
      not_forall, not_exists, not_and] using hn
  obtain ⟨g, hg⟩ := hex
  let F (n : ℕ) := initialSelection (U n) (g n)
  have hF (n : ℕ) : (↑(F n) : Set (Set X)) ⊆ 𝒰 n := initialSelection_subset (hU n) _
  let : Nonempty X := (h𝒰 0).toIsCover.nonempty_type
  refine ⟨F, hF, isOpenCover_iUnion_selections h𝒰 F hF ?_⟩
  intro x
  have hex : ∃ n, f n x ≤ g n := by
    by_contra! h
    exact hg x (Eventually.of_forall fun n ↦ (h n).le)
  obtain ⟨n, hn⟩ := hex
  obtain ⟨V, hV, hxV⟩ := mem_sUnion_initialSelection hn (hc n x)
  exact ⟨n, V, hV, hxV⟩

/-- The continuous-image nondomination characterization of Menger selection. -/
theorem menger_iff_continuous_images_not_dominating : Menger X ↔
    ∀ f : X → ℕ → ℕ, Continuous f → ¬IsDominating (range f) :=
  ⟨fun h _ hf ↦ h.not_isDominating_range hf, menger_of_continuous_images_not_dominating⟩

end TopologyByExample.SelectionPrinciples
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.EndomorphismSeries
section _Consolidated_003

/-!
# Falling factorial series on arithmetic progression spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.MoreEndomorphisms

theorem binary_uncountable : Uncountable (ℕ → Bool) := by
  constructor
  intro h
  obtain ⟨g, hg⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨n, hn⟩ := hg (fun k ↦ !(g k k))
  exact (Bool.not_eq_self _).mp (congrFun hn n).symm

private theorem step (n k : ℕ) : n.descFactorial (k+1) + k * n.descFactorial k =
    n * n.descFactorial k := by
  rw [Nat.descFactorial_succ, ← Nat.add_mul]
  by_cases h : k ≤ n
  · rw [Nat.sub_add_cancel h]
  simp [Nat.descFactorial_of_lt (Nat.lt_of_not_ge h)]

private theorem congr_desc {m n a : ℕ} (h : m ≡ n [MOD a]) (k : ℕ) :
    m.descFactorial k ≡ n.descFactorial k [MOD a] := by
  induction k with
  | zero => exact Nat.ModEq.refl _
  | succ k ih =>
    apply Nat.ModEq.add_right_cancel (ih.mul_left k)
    rw [step, step]
    exact h.mul ih

private def partialSum (b : ℕ → Bool) (n : ℕ) : ℕ → ℕ
  | 0 => 1
  | k+1 => partialSum b n k + (if b k then n.descFactorial (k+1) else 0)

private theorem stable (b : ℕ → Bool) (n k : ℕ) (h : n ≤ k) :
    partialSum b n k = partialSum b n n := by
  induction k, h using Nat.le_induction with
  | base => rfl
  | succ k h ih => rw [partialSum, ih, Nat.descFactorial_of_lt (Nat.lt_succ_of_le h)]; simp

private theorem congr_sum (b : ℕ → Bool) {m n a : ℕ} (h : m ≡ n [MOD a]) :
    partialSum b m m ≡ partialSum b n n [MOD a] := by
  rw [← stable b m (max m n) (le_max_left ..), ← stable b n (max m n) (le_max_right ..)]
  generalize max m n = k
  induction k with
  | zero => exact Nat.ModEq.refl _
  | succ k ih =>
    rw [partialSum, partialSum]
    apply ih.add
    split
    · exact congr_desc h _
    exact Nat.ModEq.refl _

open ArithProgSpace

private def series (M : ModulusSet) (b : ℕ → Bool) : C(ArithProgSpace M, ArithProgSpace M) where
  toFun x := mk (x.val * partialSum b x.val x.val) (by
    apply Nat.mul_pos x.val_pos
    generalize x.val = n
    suffices ∀ k, 0 < partialSum b n k from this _
    intro k
    induction k with
    | zero => exact Nat.one_pos
    | succ k ih => exact Nat.add_pos_left ih _)
  continuous_toFun := by
    apply continuous_def.mpr
    intro U hU
    apply ArithProgSpace.isOpen_iff.mpr
    intro x hx
    obtain ⟨a, ha, hc, hs⟩ := ArithProgSpace.isOpen_iff.mp hU _ hx
    refine ⟨a, ha, hc.of_dvd_right (dvd_mul_right _ _), fun y hy ↦ hs ?_⟩
    change y.val ≡ x.val [MOD a] at hy
    exact hy.mul (congr_sum b hy)

theorem uncountably_many (M : ModulusSet) : ¬CountableEndomorphisms (ArithProgSpace M) := by
  intro h
  have := h.out
  have := binary_uncountable
  suffices Function.Injective (series M) from not_countable this.countable
  intro b c he
  have aux (n : ℕ) (hn : 0 < n) : partialSum b n n = partialSum c n n :=
    Nat.eq_of_mul_eq_mul_left hn (congrArg val (DFunLike.congr_fun he (mk n hn)))
  funext k
  induction k using Nat.strong_induction_on with
  | ind k ih =>
    have prev : ∀ j ≤ k, partialSum b (k+1) j = partialSum c (k+1) j := by
      intro j hj
      induction j with
      | zero => rfl
      | succ j hj' => rw [partialSum, partialSum, hj' (by omega), ih j (by omega)]
    have hh := aux (k+1) (by omega)
    rw [partialSum, partialSum, prev k le_rfl, Nat.add_left_cancel_iff] at hh
    have hp := Nat.descFactorial_pos.mpr (le_refl (k+1))
    cases hb : b k <;> cases hc : c k <;> simp_all only [Bool.false_eq_true, ↓reduceIte] <;> omega


theorem golomb : ¬CountableEndomorphisms GolombSpace := uncountably_many golombModuli

theorem kirch : ¬CountableEndomorphisms KirchSpace := uncountably_many kirchModuli

end TopologyByExample.MoreEndomorphisms
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.SparseTwin037
section _Consolidated_004

/-!
# `TopologyByExample.Theorems.SparseTwin037`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ClopenComposition
section _Consolidated_001

/-!
# Discontinuity of composition in homogeneous zero-dimensional spaces

Given a compact-open neighbourhood of the identity, one homeomorphism in it can move a
point off all the compact sets tested by the neighbourhood. A second one fixes all those
compact sets while moving the new point out of a prescribed neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- A compact-open neighbourhood of the identity permits changes supported near a given
point and ignores changes outside a suitable compact set. -/
theorem compactOpenControl (x : X) {S : Set C(X, X)} (hs : IsOpen S)
    (he : (Homeomorph.refl X).toContinuousMap ∈ S) :
    ∃ K V : Set X, IsCompact K ∧ IsOpen V ∧ x ∈ V ∧
      ∀ h : X ≃ₜ X, (∀ y ∈ K, h y = y ∨ y ∈ V ∧ h y ∈ V) → h.toContinuousMap ∈ S := by
  rw [ContinuousMap.compactOpen_eq] at hs
  change GenerateOpen _ S at hs
  induction hs with
  | basic s hs =>
    obtain ⟨K, hK, U, hU, rfl⟩ := hs
    change IsCompact K at hK
    change IsOpen U at hU
    have sub : K ⊆ U := fun _ hy ↦ he hy
    by_cases hx : x ∈ K
    · refine ⟨K, U, hK, hU, sub hx, fun h H y hy ↦ ?_⟩
      change h y ∈ U
      rcases H y hy with eq | hmem
      · exact eq.symm ▸ sub hy
      · exact hmem.2
    · refine ⟨K, Kᶜ, hK, hK.isClosed.isOpen_compl, hx, fun h H y hy ↦ ?_⟩
      have eq := (H y hy).resolve_right fun hh ↦ hh.1 hy
      change h y ∈ U
      exact eq.symm ▸ sub hy
  | univ => exact ⟨∅, univ, isCompact_empty, isOpen_univ, trivial, fun _ _ ↦ trivial⟩
  | inter s t _ _ ih it =>
    obtain ⟨K, U, hK, hU, hx, h⟩ := ih he.1
    obtain ⟨L, V, hL, hV, hy, g⟩ := it he.2
    refine ⟨K ∪ L, U ∩ V, hK.union hL, hU.inter hV, ⟨hx, hy⟩, fun f hf ↦ ⟨?_, ?_⟩⟩
    · exact h f fun y hz ↦ (hf y (.inl hz)).imp_right fun hh ↦ ⟨hh.1.1, hh.2.1⟩
    · exact g f fun y hz ↦ (hf y (.inr hz)).imp_right fun hh ↦ ⟨hh.1.2, hh.2.2⟩
  | sUnion T _ ih =>
    obtain ⟨s, hs, he⟩ := mem_sUnion.mp he
    obtain ⟨K, V, hK, hV, hx, h⟩ := ih s hs he
    exact ⟨K, V, hK, hV, hx, fun f hf ↦ mem_sUnion.mpr ⟨s, hs, h f hf⟩⟩

variable [ZeroDimensionalSpace X]

open TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

private theorem move {W : Set X} (hW : IsOpen W) {a b : X} (ha : a ∈ W) (hb : b ∈ W)
    (h : ∃ τ : X ≃ₜ X, τ a = b) :
    ∃ h : X ≃ₜ X, h a = b ∧ ∀ x ∉ W, h x = x := by
  by_cases hab : a = b
  · exact ⟨Homeomorph.refl X, hab, fun _ _ ↦ rfl⟩
  obtain ⟨τ, hτ⟩ := h
  obtain ⟨U, V, hU, hV, hu, hv, hd⟩ := t2_separation hab
  obtain ⟨A, hA, haA, sub⟩ := exists_isClopen_mem_of_isOpen
    ((hU.inter hW).inter ((hV.inter hW).preimage τ.continuous))
    (show a ∈ U ∩ W ∩ τ ⁻¹' (V ∩ W) from ⟨⟨hu, ha⟩, by simpa [hτ] using And.intro hv hb⟩)
  have dis : ∀ z ∈ A, τ z ∉ A := fun z hz ht ↦
    hd.ne_of_mem (sub ht).1.1 (sub hz).2.1 rfl
  refine ⟨clopenSwap τ A hA dis, (clopenSwap_apply_of_mem _ _ _ _ haA).trans hτ, ?_⟩
  intro x hx
  apply clopenSwap_apply_of_not_mem
  · exact fun h ↦ hx (sub h).1.2
  · exact fun h ↦ hx (by simpa using (show τ (τ.symm x) ∈ W from (sub h).2.2))


omit [T2Space X] [ZeroDimensionalSpace X] in
private theorem escape [NowhereLocallyCompactSpace X] {K V : Set X} (hK : IsCompact K)
    (hV : IsOpen V) {x : X} (hx : x ∈ V) : ∃ y ∈ V, y ∉ K := by
  by_contra! hs
  have h : x ∈ interior K := interior_maximal hs hV hx
  rw [NowhereLocallyCompactSpace.out K hK] at h
  exact h

/-- Composition fails if every neighbourhood of each point of a nonempty orbit
meets that orbit outside every compact set. -/
theorem not_compactOpenHomeoGroup_of_escaping_orbit (x : X)
    (esc : ∀ z : X, (∃ e : X ≃ₜ X, e x = z) → ∀ K V : Set X, IsCompact K → IsOpen V →
      z ∈ V → ∃ y ∈ V, y ∉ K ∧ ∃ e : X ≃ₜ X, e x = y) :
    ¬ CompactOpenHomeoGroup X := by
  intro h
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hx' : ∃ e : X ≃ₜ X, e x = x := ⟨Homeomorph.refl X, rfl⟩
  obtain ⟨z, _, hz, hz'⟩ := esc x hx' {x} univ isCompact_singleton isOpen_univ (mem_univ x)
  obtain ⟨U, W, hU, hW, hx, hzw, hd⟩ := t2_separation (Ne.symm (show z ≠ x from hz))
  let B := Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f {x} U}
  have ho : IsOpen B :=
    (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hU).preimage continuous_induced_dom
  have hc := ho.preimage h.continuous_comp
  rw [isOpen_prod_iff] at hc
  obtain ⟨A, D, hA, hD, ha, hd', sub⟩ :=
    hc (Homeomorph.refl X) (Homeomorph.refl X) (by simp [B, MapsTo, hx])
  obtain ⟨S, hs, he⟩ := isOpen_induced_iff.mp (hA.inter hD)
  have hi : Homeomorph.refl X ∈ A ∩ D := ⟨ha, hd'⟩
  rw [← he] at hi
  obtain ⟨K, V, hK, hV, hxV, test⟩ := compactOpenControl x hs hi
  obtain ⟨y, hy, hyK, τ, hτ⟩ := esc x hx' K V hK hV hxV
  obtain ⟨w, hw, hwK, σ, hσ⟩ := esc z hz' K W hK hW hzw
  obtain ⟨f, hf, fixf⟩ := move hV hxV hy ⟨τ, hτ⟩
  obtain ⟨g, hg, fixg⟩ := move hK.isClosed.isOpen_compl hyK hwK
    ⟨τ.symm.trans σ, by simp [← hτ, hσ]⟩
  have hfA : f ∈ A ∩ D := by
    rw [← he]
    apply test
    intro a _
    by_cases hmem : a ∈ V
    · exact .inr ⟨hmem, by
        by_contra hn
        exact hn ((f.injective (fixf _ hn)).symm ▸ hmem)⟩
    · exact .inl (fixf _ hmem)
  have hgD : g ∈ A ∩ D := by
    rw [← he]
    exact test g fun a ha ↦ .inl (fixg a (fun hn ↦ hn ha))
  have hfg : (f.trans g).toContinuousMap ∈ {u : C(X, X) | MapsTo u {x} U} :=
    sub (show (f, g) ∈ A ×ˢ D from ⟨hfA.1, hgD.2⟩)
  have hmem : g (f x) ∈ U := hfg (mem_singleton x)
  rw [hf, hg] at hmem
  exact disjoint_left.mp hd hmem hw

/-- Composition fails to be continuous for the compact-open topology on a nonempty
homogeneous zero-dimensional Hausdorff space in which compact sets have empty interior. -/
theorem not_compactOpenHomeoGroup_of_homogeneous_zeroDimensional
    [HomogeneousSpace X] [Nonempty X]
    [NowhereLocallyCompactSpace X] : ¬ CompactOpenHomeoGroup X := by
  apply not_compactOpenHomeoGroup_of_escaping_orbit (Classical.arbitrary X)
  intro z _ K V hK hV hz
  obtain ⟨y, hy, hyK⟩ := escape hK hV hz
  exact ⟨y, hy, hyK, HomogeneousSpace.out _ _⟩

end TopologyByExample.HomeoGroups

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.SharpOrbits
section _Consolidated_002

/-!
# Sharp transitivity and clopen sets

On a uniquely homogeneous space no nonidentity homeomorphism fixes a point.
This restricts how a clopen piece can meet its translates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set OpenProblems.Solutions.ClopenTranslationSwap

variable {X : Type*} [TopologicalSpace X] [UniquelyHomogeneousSpace X]

private theorem eq_id_at (h : X ≃ₜ X) {x : X} (hx : h x = x) (y : X) : h y = y := by
  have e : h = Homeomorph.refl X := (UniquelyHomogeneousSpace.out x x).unique hx rfl
  rw [e]
  rfl

/-- Sharp transitivity and pair interchange force the homeomorphism group to be abelian. -/
theorem uniquelyHomogeneous_bihomogeneous_abelian [BihomogeneousSpace X] :
    AbelianHomeomorphismGroup X := by
  have inv (h : X ≃ₜ X) (x : X) : h (h x) = x := by
    obtain ⟨g, hg, hg'⟩ := BihomogeneousSpace.out x (h x)
    have e : h = g := (UniquelyHomogeneousSpace.out x (h x)).unique rfl hg
    rw [e, hg]
    exact hg'
  refine ⟨fun f g ↦ ?_⟩
  apply Homeomorph.ext
  intro x
  change g (f x) = f (g x)
  have h : g (f (g (f x))) = x := inv (f.trans g) x
  apply f.injective
  apply g.injective
  rw [h, inv f, inv g]

private theorem stays_inside {U : Set X} (hu : IsClopen U) (f : X ≃ₜ X)
    {x : X} (hx : x ∈ U) (hfx : f x ∈ U) {y : X} (hy : y ∈ U) : f y ∈ U := by
  by_contra hfy
  let A := U ∩ (f ⁻¹' Uᶜ)
  have ha : IsClopen A := hu.inter (hu.compl.preimage f.continuous)
  have hd : ∀ z ∈ A, f z ∉ A := fun _ hz h ↦ hz.2 h.1
  have h1 : x ∉ A := fun h ↦ h.2 hfx
  have h2 : f.symm x ∉ A := fun h ↦ h.2 (by simpa using hx)
  have e := eq_id_at _ (clopenSwap_apply_of_not_mem f A ha hd h1 h2) y
  rw [clopenSwap_apply_of_mem f A ha hd ⟨hy, hfy⟩] at e
  exact hfy (e.symm ▸ hy)

private theorem singleton_side {U : Set X} (hu : IsClopen U) {z : X} (hz : z ∉ U) :
    U.Subsingleton := by
  classical
  intro x hx y hy
  obtain ⟨f, hf, _⟩ := UniquelyHomogeneousSpace.out x y
  have fwd := fun w hw ↦ stays_inside hu f hx (hf.symm ▸ hy) (y := w) hw
  have bwd := fun w hw ↦ stays_inside hu f.symm hy (f.symm_apply_eq.mpr hf.symm ▸ hx) (y := w) hw
  let h : X ≃ₜ X :=
    { toFun := fun w ↦ if w ∈ U then f w else w
      invFun := fun w ↦ if w ∈ U then f.symm w else w
      left_inv := by intro w; by_cases hw : w ∈ U <;> simp [hw, fwd w]
      right_inv := by intro w; by_cases hw : w ∈ U <;> simp [hw, bwd w]
      continuous_toFun := Continuous.if (by simp [hu.frontier_eq]) f.continuous continuous_id
      continuous_invFun :=
        Continuous.if (by simp [hu.frontier_eq]) f.symm.continuous continuous_id }
  have e := eq_id_at h (x := z) (by simp [h, hz]) x
  simpa [h, hx, hf] using e.symm

/-- A disconnected uniquely homogeneous space is discrete. -/
theorem uniquelyHomogeneous_disconnected_discrete (hd : ¬PreconnectedSpace X) :
    DiscreteTopology X := by
  rw [preconnectedSpace_iff_clopen] at hd
  push Not at hd
  obtain ⟨U, hu, hne, hn⟩ := hd
  obtain ⟨x, hx⟩ := hne
  obtain ⟨y, hy⟩ := nonempty_compl.mpr hn
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro a
  by_cases ha : a ∈ U
  · rw [← (singleton_side hu hy).eq_singleton_of_mem ha]
    exact hu.isOpen
  · rw [← (singleton_side hu.compl (z := x) (by simpa)).eq_singleton_of_mem ha]
    exact hu.compl.isOpen

end TopologyByExample.HomeoGroups

end
end _Consolidated_002

end _Consolidated_004

-- Source: TopologyByExample.Theorems.FixedPointProperty
section _Consolidated_005

/-!
# Fixed points on the open and closed extensions of a T₁ space

A continuous self-map either fixes the added point or is constant, by preservation
of specialisation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T1Space X]

namespace OpenExtension

/-- The open extension of a T₁ space has the fixed-point property. -/
theorem fixedPointProperty : FixedPointProperty (OpenExtension X) := by
  constructor
  intro f hf
  cases h : f point with
  | point => exact ⟨point, h⟩
  | coe x =>
    refine ⟨x, ?_⟩
    have hs := (specializes_point (x : OpenExtension X)).map hf
    rw [h] at hs
    cases hy : f x with
    | point => exact (point_specializes_iff.mp (hy ▸ hs)).symm
    | coe y =>
      rw [hy] at hs
      exact congrArg some (some_specializes_some_iff.mp hs).eq

end OpenExtension

namespace ClosedExtension

/-- The closed extension of a T₁ space has the fixed-point property. -/
theorem fixedPointProperty : FixedPointProperty (ClosedExtension X) := by
  constructor
  intro f hf
  cases h : f point with
  | point => exact ⟨point, h⟩
  | coe x =>
    refine ⟨x, ?_⟩
    have hs := (point_specializes (x : ClosedExtension X)).map hf
    rw [h] at hs
    cases hy : f x with
    | point => exact absurd (hy ▸ hs) (not_some_specializes_point x)
    | coe y =>
      rw [hy] at hs
      exact congrArg some (isEmbedding_some.isInducing.specializes_iff.mp hs).eq.symm

end ClosedExtension

end TopologyByExample
end

end _Consolidated_005
