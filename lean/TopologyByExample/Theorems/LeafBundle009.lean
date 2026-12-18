/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Normalize
public import TopologyByExample.Spaces.ConvergingSequenceNonHausdorff
public import TopologyByExample.Spaces.DoubleOriginPlane
public import TopologyByExample.Spaces.Gustin
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.OpenProblemLiteratureSpaces
public import TopologyByExample.Spaces.RadialMetric
import all TopologyByExample.Theorems.BiconnectedFiniteRemoval
public import TopologyByExample.Theorems.CutPointExamples
import all TopologyByExample.Theorems.CutPointExamples
public import TopologyByExample.Theorems.DomainTheorySeedValues
public import TopologyByExample.Theorems.EmbeddedArcs
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.TinyBundle059

/-!
# `TopologyByExample.Theorems.LeafBundle009`

Sparse DAG bundle of 15 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ClopenExamples
section _Consolidated_001

/-!
# Clopen bases on ordered spaces and a countable dense homogeneous space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- In a T₁ space with a single nonisolated point, its neighbourhoods are clopen. -/
theorem zeroDimensional_of_almostDiscrete {X : Type*} [TopologicalSpace X] [T1Space X]
    [AlmostDiscreteSpace X] : ZeroDimensionalSpace X := by
  obtain ⟨p, _, hi⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  apply ZeroDimensionalSpace.of_isTopologicalBasis (u := {s : Set X | IsClopen s}) (fun _ h ↦ h)
  apply isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ IsClopen.isOpen hs)
  intro x U hx ho
  by_cases h : x = p
  · subst x
    refine ⟨U, ⟨isOpen_compl_iff.mp ?_, ho⟩, hx, Subset.rfl⟩
    apply isOpen_iff_mem_nhds.mpr
    intro y hy
    have hne : y ≠ p := fun e ↦ hy (e.symm ▸ hx)
    exact Filter.mem_of_superset ((hi y hne).mem_nhds rfl) (singleton_subset_iff.mpr hy)
  · exact ⟨{x}, ⟨isClosed_singleton, hi x h⟩, rfl, singleton_subset_iff.mpr hx⟩

/-- A linear order with successors has a clopen basis of left-open intervals
with a right endpoint, together with the singleton minimum when it exists. -/
theorem zeroDimensional_of_succOrder (X : Type*) [LinearOrder X] [SuccOrder X]
    [TopologicalSpace X] [OrderTopology X] : ZeroDimensionalSpace X := by
  apply ZeroDimensionalSpace.of_isTopologicalBasis (u := {s : Set X | IsClopen s}) (fun _ h ↦ h)
  apply isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ IsClopen.isOpen hs)
  intro x U hx ho
  by_cases h : IsMin x
  · exact ⟨{x}, ⟨isClosed_singleton, SuccOrder.isOpen_singleton_of_isMin h⟩,
      rfl, singleton_subset_iff.mpr hx⟩
  obtain ⟨y, hy, hu⟩ := exists_Ioc_subset_of_mem_nhds (ho.mem_nhds hx) (not_isMin_iff.mp h)
  refine ⟨Ioc y x, ?_, ⟨hy, le_rfl⟩, hu⟩
  rw [← Ioi_inter_Iic]
  exact (show IsClopen (Ioi y) from
    ⟨isOpen_compl_iff.mp (by simpa using (SuccOrder.isOpen_Iic (a := y))), isOpen_Ioi⟩).inter
    ⟨isClosed_Iic, SuccOrder.isOpen_Iic⟩

open OpenProblems.Solutions

/-- Countable-cofinality ordinals form a subspace of a well order. -/
theorem countableCofinality_zeroDimensional :
    ZeroDimensionalSpace OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := by
  have : ZeroDimensionalSpace Ordinal.{0} := zeroDimensional_of_succOrder _
  have : ZeroDimensionalSpace CountableCofinalityOrdinals.Big :=
    zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal
  exact zeroDimensionalSpace_of_isInducing CountableCofinalityOrdinals.homeomorph.isInducing

/-- The scale construction gives a subspace of Baire space. -/
theorem cdhMetric_zeroDimensional :
    ZeroDimensionalSpace OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric :=
  zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal

/-- Only the top point of the lexicographic order is nonisolated. -/
theorem lexTop_almostDiscrete :
    AlmostDiscreteSpace OpenProblemFrontierSpaces.LexOmegaOneIntTop := by
  refine ⟨⊤, ?_, fun _ hx ↦ TbeOp4855.isOpen_singleton_of_ne_top hx⟩
  intro ht
  have : DiscreteTopology TbeOp4855.Space := by
    refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
    by_cases hx : x = ⊤
    · exact hx.symm ▸ ht
    exact TbeOp4855.isOpen_singleton_of_ne_top hx
  exact TbeOp4855.not_firstCountableTopology inferInstance

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CompactComplementLocalArcs
section _Consolidated_002

/-!
# Local arcs in the compact-complement real line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.CompactComplement

/-- An injective ray escaping every compact set extends to an arc starting at any
point outside the ray. -/
private theorem arcJoined_escape {U : Set CompactComplement} {x y : U} (f : ℝ → ℝ)
    (hf : Continuous f) (hi : Function.Injective f) (hlim : Tendsto f atTop (cocompact ℝ))
    (hy : ofReal (f 1) = y.val) (hU : ∀ r ≥ 1, ofReal (f r) ∈ U)
    (hx : ∀ r ≥ 1, ofReal (f r) ≠ x.val) : ArcJoined x y := by
  let g (s : ℝ) := if s ≤ 0 then x.val else ofReal (f s⁻¹)
  have hg : Continuous g := by
    apply continuous_iff_continuousAt.mpr
    intro s
    rcases lt_trichotomy s 0 with hs | rfl | hs
    · apply (continuousAt_const (y := x.val)).congr
      filter_upwards [Iio_mem_nhds hs] with t ht
      simp only [(mem_Iio.mp ht).le, ↓reduceIte, g]
    · change Tendsto g (𝓝 0) (𝓝 (g 0))
      rw [← nhdsLE_sup_nhdsGT, tendsto_sup, show g 0 = x.val by simp [g]]
      constructor
      · apply tendsto_const_nhds.congr'
        filter_upwards [self_mem_nhdsWithin] with t ht
        simp only [mem_Iic.mp ht, ↓reduceIte, g]
      · apply tendsto_nhds_of_tendsto_cocompact
        apply (hlim.comp tendsto_inv_nhdsGT_zero).congr'
        filter_upwards [self_mem_nhdsWithin] with t ht
        simp only [Function.comp_apply, (mem_Ioi.mp ht).not_ge, ↓reduceIte, toReal_ofReal, g]
    · apply (continuous_ofReal.continuousAt.comp (hf.continuousAt.comp
        (continuousAt_inv₀ hs.ne'))).congr
      filter_upwards [Ioi_mem_nhds hs] with t ht
      simp only [Function.comp_apply, (mem_Ioi.mp ht).not_ge, ↓reduceIte, g]
  have hgU (s : unitInterval) : g s ∈ U := by
    by_cases hs : (s : ℝ) ≤ 0
    · simp [g, hs]
    · simpa [g, hs] using hU _ ((one_le_inv₀ (lt_of_not_ge hs)).mpr s.property.2)
  let p : Path x y :=
    { toFun := fun t ↦ ⟨g t, hgU t⟩
      continuous_toFun := (hg.comp continuous_subtypeVal).subtype_mk _
      source' := Subtype.ext (by simp only [Icc.coe_zero, Std.le_refl, ↓reduceIte, g])
      target' := Subtype.ext (by simpa [g, not_le_of_gt (zero_lt_one : (0 : ℝ) < 1)] using hy) }
  refine fun _ ↦ ⟨p, fun a b hab ↦ Subtype.ext ?_⟩
  have he : g a = g b := congrArg Subtype.val hab
  by_cases ha : (a : ℝ) ≤ 0 <;> by_cases hb : (b : ℝ) ≤ 0
  · exact (le_antisymm ha a.property.1).trans (le_antisymm hb b.property.1).symm
  · simp only [g, ha, hb, ↓reduceIte] at he
    exact (hx _ ((one_le_inv₀ (lt_of_not_ge hb)).mpr b.property.2) he.symm).elim
  · simp only [g, ha, hb, ↓reduceIte] at he
    exact (hx _ ((one_le_inv₀ (lt_of_not_ge ha)).mpr a.property.2) he).elim
  · simp only [g, ha, hb, ↓reduceIte] at he
    exact inv_injective (hi (toReal.symm.injective he))

private theorem arcJoined_of_le {p q : ℚ} {n : ℕ} (x y : basicSet p q n)
    (hxy : toReal x ≤ toReal y) : ArcJoined x y := by
  intro hne
  have hlt : toReal x < toReal y := lt_of_le_of_ne hxy (fun he ↦ hne (Subtype.ext
    (toReal.injective he)))
  have hx := x.property
  have hy := y.property
  simp only [basicSet, mem_ofPred_eq, mem_union, mem_Icc, not_or] at hx hy
  by_cases hxL : toReal x < -n
  · let f (r : ℝ) := toReal x + 1 - r
    have hf : Tendsto f atTop (cocompact ℝ) :=
      (tendsto_atBot_add_const_left _ (toReal x + 1) tendsto_neg_atTop_atBot).mono_right
        atBot_le_cocompact
    apply (ArcJoined.symm (arcJoined_escape (x := y) (y := x) f (by fun_prop)
      (fun a b h ↦ by dsimp [f] at h; linarith) hf (by simp [f]) ?_ ?_)) hne
    · intro r hr
      simp only [basicSet, mem_ofPred_eq, mem_union, mem_Icc, not_or, toReal_ofReal, f]
      have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg _
      constructor <;> rintro ⟨h1, h2⟩
      · linarith
      · exact hx.2 ⟨by linarith, by linarith⟩
    · intro r hr he
      have he' := congrArg toReal he
      simp only [f, toReal_ofReal] at he'
      linarith
  by_cases hyR : (n : ℝ) < toReal y
  · let f (r : ℝ) := toReal y - 1 + r
    have hf : Tendsto f atTop (cocompact ℝ) :=
      (tendsto_atTop_add_const_left _ (toReal y - 1) tendsto_id).mono_right atTop_le_cocompact
    apply arcJoined_escape (x := x) (y := y) f (by fun_prop)
      (fun a b h ↦ by dsimp [f] at h; linarith) hf (by simp [f]) ?_ ?_ hne
    · intro r hr
      simp only [basicSet, mem_ofPred_eq, mem_union, mem_Icc, not_or, toReal_ofReal, f]
      have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg _
      constructor <;> rintro ⟨h1, h2⟩
      · exact hy.1 ⟨by linarith, by linarith⟩
      · linarith
    · intro r hr he
      have he' := congrArg toReal he
      simp only [f, toReal_ofReal] at he'
      linarith
  let S := Icc (toReal x) (toReal y)
  have hmem (z : S) : ofReal z.val ∈ basicSet p q n := by
    simp only [basicSet, mem_ofPred_eq, mem_union, mem_Icc, not_or, toReal_ofReal]
    constructor <;> rintro ⟨h1, h2⟩
    · exact hx.1 ⟨not_lt.mp hxL, z.property.1.trans h2⟩
    · exact hy.2 ⟨h1.trans z.property.2, not_lt.mp hyR⟩
  let F (z : S) : basicSet p q n := ⟨ofReal z.val, hmem z⟩
  let a : S := ⟨_, le_rfl, hxy⟩
  let b : S := ⟨_, hxy, le_rfl⟩
  have h : ArcJoined a b := (injectivelyPathConnectedSpace_of_convex
      (convex_Icc _ _)).exists_injective_path a b
  have hi : Function.Injective F := fun a b he ↦ Subtype.ext
    (congrArg (fun z : basicSet p q n ↦ toReal z.val) he)
  exact (h.map ((continuous_ofReal.comp continuous_subtypeVal).subtype_mk _) hi) hne

/-- The compact complement topology on the real line is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    CompactComplement := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨V, ⟨⟨p, q, n⟩, rfl⟩, hxV, hVU⟩ :=
    isTopologicalBasis_basicSet.exists_subset_of_mem_open hx hU
  refine ⟨_, isOpen_basicSet _ _ _, hxV, hVU, ⟨fun a b ↦ ?_⟩⟩
  rcases le_total (toReal a) (toReal b) with h | h
  · exact arcJoined_of_le a b h
  · exact (arcJoined_of_le b a h).symm

end TopologyByExample.CompactComplement

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CutPointMaps
section _Consolidated_003

/-!
# Continuous self-maps of cut-point spaces

A countable T₁ cut-point space admits a locally finite family of
disjoint closed sides of cuts. These can be collapsed independently,
which yields uncountably many continuous self-maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

section

open Set Topology

namespace TopologyByExample.CutPointSpace

variable {X : Type*} [TopologicalSpace X]

section Sides

variable [CutPointSpace X] [T1Space X] {b : X} (s : ∀ x : X, Side b x)

private def body (x : X) : Set X := insert x (s x).far

omit [CutPointSpace X] in
private theorem body_closed (x : X) : IsClosed (body s x) := by
  apply isClosed_of_closure_subset
  rw [body, insert_eq, closure_union, isClosed_singleton.closure_eq, ← insert_eq]
  exact insert_subset (mem_insert _ _) (s x).cl

omit [CutPointSpace X] in
private theorem far_open (x : X) : IsOpen (s x).far := by
  have he : (s x).far = ({x}ᶜ : Set X) ∩ (closure (s x).near)ᶜ := by
    ext y
    constructor
    · intro hy
      exact ⟨fun e ↦ (s x).self ((show y = x from e) ▸ hy),
        disjoint_left.mp (s x).separated.1 hy⟩
    rintro ⟨hy, hz⟩
    have h : y ∈ (s x).far ∪ (s x).near := by rw [(s x).cover]; exact hy
    exact h.resolve_right fun h' ↦ hz (subset_closure h')
  rw [he]
  exact isClosed_singleton.isOpen_compl.inter isClosed_closure.isOpen_compl

omit [T1Space X] in
private theorem comparable (x y : X) (hne : x ≠ y)
    (hm : ¬ Disjoint (body s x) (body s y)) : y ∈ (s x).far ∨ x ∈ (s y).far := by
  by_contra! h
  have hc : IsPreconnected (body s x) := isPreconnected_insert_of_separatedPair
    ((union_comm ..).trans (s x).cover) (s x).separated.symm
  have hs : body s x ⊆ (s y).far ∪ (s y).near := by
    rw [(s y).cover]
    rintro z hz (rfl : z = y)
    exact hz.elim (fun e ↦ hne e.symm) h.1
  have ht := (subset_left_or_right_of_separatedPair hc hs (s y).separated).resolve_left
    fun h' ↦ h.2 (h' (mem_insert _ _))
  apply hm
  refine disjoint_left.mpr fun z hz hz' ↦ ?_
  have hn := ht hz
  rcases hz' with rfl | ha
  · have hh : z ∈ (s z).far ∪ (s z).near := .inr hn
    rw [(s z).cover] at hh
    exact hh rfl
  exact disjoint_left.mp (s y).disjoint ha hn

private theorem middle {p : X}
    (h : ∀ x ∈ (s p).far, ∀ y ∈ (s p).far, ¬ Disjoint (body s x) (body s y))
    {x y : X} (hx : x ∈ (s p).far) (hy : y ∈ (s x).far) :
    ∃ z ∈ (s x).far, y ∈ (s z).far := by
  have ht : ¬ (s x).far ⊆ body s y := by
    intro he
    have hc : IsClopen (s x).far :=
      ⟨by rw [Subset.antisymm he ((s x).step (s y) hy)]; exact body_closed s y, far_open s x⟩
    exact (s x).self (hc.eq_univ (s x).far_nonempty ▸ mem_univ _)
  obtain ⟨z, hz, hn⟩ := not_subset.mp ht
  have he : z ≠ y := fun e ↦ hn (.inl e)
  have hm := h z ((s p).step (s x) hx (.inr hz)) y ((s p).step (s x) hx (.inr hy))
  exact ⟨z, hz, (comparable s z y he hm).resolve_right fun h' ↦ hn (.inr h')⟩

private theorem split_far [Countable X] (p : X) :
    ∃ x ∈ (s p).far, ∃ y ∈ (s p).far, Disjoint (body s x) (body s y) := by
  by_contra! h
  let I := {t : X × X // t.1 ∈ (s p).far ∧ t.2 ∈ (s t.1).far}
  let L (i : I) := (body s i.val.1)ᶜ
  let R (i : I) := (s i.val.2).far
  have hd (i : I) : Disjoint (L i) (R i) :=
    disjoint_left.mpr fun _ hl hr ↦ hl (.inr ((s _).step (s _) i.property.2 (.inr hr)))
  have grow (i : I) (z : X) : ∃ j : I, L i ⊆ L j ∧ R i ⊆ R j ∧ z ∈ L j ∪ R j := by
    obtain ⟨⟨x, y⟩, hx, hy⟩ := i
    obtain ⟨c, hc, hyc⟩ := middle s h hx hy
    have hcp := (s p).step (s x) hx (.inr hc)
    by_cases hz : z ∈ (s c).far
    · exact ⟨⟨(x, c), hx, hc⟩, Subset.rfl, fun _ hw ↦
        (s c).step (s y) hyc (.inr hw), .inr hz⟩
    obtain ⟨d, hd', hyd⟩ := middle s h hcp hyc
    have sub := (s c).step (s d) hd'
    exact ⟨⟨(d, y), (s p).step (s c) hcp (.inr hd'), hyd⟩,
      fun _ hw hh ↦ hw (.inr ((s x).step (s c) hc (.inr (sub hh)))),
      Subset.rfl, .inl (fun hh ↦ hz (sub hh))⟩
  choose grow' hs using grow
  obtain ⟨e, he⟩ := exists_surjective_nat X
  obtain ⟨x, hx⟩ := (s p).far_nonempty
  obtain ⟨y, hy⟩ := (s x).far_nonempty
  let i : ℕ → I := Nat.rec ⟨(x, y), hx, hy⟩ fun n j ↦ grow' j (e n)
  have hl : Monotone (L ∘ i) := monotone_nat_of_le_succ fun n ↦ (hs _ _).1
  have hr : Monotone (R ∘ i) := monotone_nat_of_le_succ fun n ↦ (hs _ _).2.1
  have hc : univ ⊆ (⋃ n, L (i n)) ∪ (⋃ n, R (i n)) := by
    intro z _
    obtain ⟨n, rfl⟩ := he z
    exact ((hs (i n) (e n)).2.2).imp
      (fun h' ↦ mem_iUnion.mpr ⟨n+1, h'⟩) fun h' ↦ mem_iUnion.mpr ⟨n+1, h'⟩
  obtain ⟨z, -, hz, hz'⟩ := isPreconnected_univ _ _ (isOpen_iUnion fun n ↦
    (body_closed s _).isOpen_compl) (isOpen_iUnion fun n ↦ far_open s _) hc
    ⟨p, mem_univ _, mem_iUnion.mpr ⟨0, fun h' ↦ (s p).self ((s p).step (s x) hx h')⟩⟩
    ((s y).far_nonempty.imp fun _ hy' ↦ ⟨mem_univ _, mem_iUnion.mpr ⟨0, hy'⟩⟩)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hz
  obtain ⟨m, hm⟩ := mem_iUnion.mp hz'
  exact disjoint_left.mp (hd (i (max n m))) (hl (le_max_left _ _) hn)
    (hr (le_max_right _ _) hm)

end Sides

/-- A countable T₁ cut-point space has infinitely many disjoint closed
sides of cuts, forming a locally finite family. -/
public theorem locally_finite_sides [CutPointSpace X] [T1Space X] [Countable X] :
    ∃ (U : ℕ → Set X) (q : ℕ → X),
      (∀ n, (U n).Nonempty ∧ IsOpen (U n) ∧ q n ∉ U n ∧ IsClosed (insert (q n) (U n))) ∧
      Pairwise (fun i j ↦ Disjoint (insert (q i) (U i)) (insert (q j) (U j))) ∧
      LocallyFinite (fun i ↦ insert (q i) (U i)) := by
  let b := Classical.arbitrary X
  let s (x : X) := Classical.choice (side_nonempty b x)
  have choose_pair (p z : X) : ∃ x y, body s x ⊆ body s p ∧ body s y ⊆ body s p ∧
      Disjoint (body s y) (body s x) ∧ z ∉ body s x := by
    obtain ⟨x, hx, y, hy, hd⟩ := split_far s p
    have hx' : body s x ⊆ body s p :=
      ((s p).step (s x) hx).trans (subset_insert _ _)
    have hy' : body s y ⊆ body s p :=
      ((s p).step (s y) hy).trans (subset_insert _ _)
    by_cases hz : z ∈ body s x
    · exact ⟨y, x, hy', hx', hd, disjoint_left.mp hd hz⟩
    exact ⟨x, y, hx', hy', hd.symm, hz⟩
  choose f g hs using choose_pair
  obtain ⟨e, he⟩ := exists_surjective_nat X
  let p : ℕ → X := Nat.rec b fun n x ↦ f x (e n)
  let q (n : ℕ) := g (p n) (e n)
  have step (n : ℕ) : body s (p (n+1)) ⊆ body s (p n) ∧ body s (q n) ⊆ body s (p n) ∧
      Disjoint (body s (q n)) (body s (p (n+1))) ∧ e n ∉ body s (p (n+1)) := hs _ _
  have hanti : Antitone (body s ∘ p) := antitone_nat_of_succ_le fun n ↦ (step n).1
  have tail {i j : ℕ} (h : i < j) : body s (q j) ⊆ body s (p (i+1)) :=
    (step j).2.1.trans (hanti h)
  refine ⟨fun i ↦ (s (q i)).far, q, fun n ↦
    ⟨(s _).far_nonempty, far_open s _, (s _).self, body_closed s _⟩, ?_, ?_⟩
  · intro i j h
    rcases h.lt_or_gt with h | h
    · exact (step i).2.2.1.mono_right (tail h)
    exact ((step j).2.2.1.mono_right (tail h)).symm
  intro x
  obtain ⟨n, rfl⟩ := he x
  refine ⟨(body s (p (n+1)))ᶜ, (body_closed s _).isOpen_compl.mem_nhds (step n).2.2.2,
    (finite_Iic n).subset ?_⟩
  rintro i ⟨z, hz, hn⟩
  exact le_of_not_gt fun h ↦ hn (tail h hz)

/-- Collapsing subfamilies to their attaching points yields distinct continuous maps.
Only disjointness and local finiteness of the closed pieces are needed. -/
public theorem collapse_subfamilies (U : ℕ → Set X) (q : ℕ → X)
    (hp : ∀ n, (U n).Nonempty ∧ IsOpen (U n) ∧ q n ∉ U n ∧ IsClosed (insert (q n) (U n)))
    (hd : Pairwise fun i j ↦ Disjoint (insert (q i) (U i)) (insert (q j) (U j)))
    (hl : LocallyFinite fun i ↦ insert (q i) (U i)) :
    ∃ f : Set ℕ → C(X, X), Function.Injective f := by
  classical
  let f (S : Set ℕ) (x : X) := if h : ∃ n ∈ S, x ∈ U n then q h.choose else x
  have hit {S : Set ℕ} {i : ℕ} {x : X} (hi : i ∈ S) (hx : x ∈ U i) :
      f S x = q i := by
    have h : ∃ n ∈ S, x ∈ U n := ⟨i, hi, hx⟩
    have he : h.choose = i := by
      by_contra hn
      exact disjoint_left.mp (hd hn) (.inr h.choose_spec.2) (.inr hx)
    dsimp only [f]
    rw [dite_eq_left h, he]
  have miss {S : Set ℕ} {x : X} (h : ¬ ∃ n ∈ S, x ∈ U n) : f S x = x := dite_eq_right h
  have hc (S : Set ℕ) : Continuous (f S) := by
    apply continuous_iff_isClosed.mpr
    intro C hC
    let T := {n : ℕ // n ∈ S ∧ q n ∈ C}
    have he : f S ⁻¹' C =
        (C \ ⋃ n ∈ S, U n) ∪ ⋃ n : T, insert (q n.val) (U n.val) := by
      ext x
      constructor
      · intro hx
        change f S x ∈ C at hx
        by_cases h : ∃ n ∈ S, x ∈ U n
        · obtain ⟨n, hn, hu⟩ := h
          rw [hit hn hu] at hx
          exact .inr (mem_iUnion.mpr ⟨⟨n, hn, hx⟩, .inr hu⟩)
        rw [miss h] at hx
        exact .inl ⟨hx, fun h' ↦ by
          obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp h'
          exact h ⟨i, hi, hu⟩⟩
      intro hx
      change f S x ∈ C
      rcases hx with ⟨hx, hn⟩ | hx
      · rw [miss (S := S) (x := x) (by
          rintro ⟨i, hi, hu⟩
          exact hn (mem_iUnion₂.mpr ⟨i, hi, hu⟩))]
        exact hx
      obtain ⟨⟨n, hn, hq⟩, he | hu⟩ := mem_iUnion.mp hx
      · subst x
        rw [miss]
        · exact hq
        rintro ⟨j, _, hj⟩
        by_cases h : n = j
        · subst j
          exact (hp n).2.2.1 hj
        exact disjoint_left.mp (hd h) (mem_insert _ _) (.inr hj)
      rw [hit hn hu]
      exact hq
    rw [he]
    exact (hC.sdiff (isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ (hp n).2.1)).union
      ((hl.comp_injective (Subtype.val_injective (p := fun n ↦ n ∈ S ∧ q n ∈ C))).isClosed_iUnion
        fun i ↦ (hp _).2.2.2)
  have test (S : Set ℕ) (n : ℕ) (x : X) (hx : x ∈ U n) : f S x = q n ↔ n ∈ S := by
    refine ⟨fun he ↦ ?_, fun hn ↦ hit hn hx⟩
    by_contra hn
    rw [miss] at he
    · exact (hp n).2.2.1 (he ▸ hx)
    rintro ⟨j, hj, hj'⟩
    exact disjoint_left.mp (hd (show n ≠ j from fun h ↦ hn (h.symm ▸ hj))) (.inr hx) (.inr hj')
  refine ⟨fun S ↦ ⟨f S, hc S⟩, ?_⟩
  intro S T he
  ext n
  obtain ⟨x, hx⟩ := (hp n).1
  have h : f S x = f T x := DFunLike.congr_fun he x
  rw [← test S n x hx, ← test T n x hx, h]

/-- Every cut-point space has uncountably many continuous self-maps. -/
public theorem not_countable_endomorphisms [CutPointSpace X] :
    ¬ CountableEndomorphisms X := by
  intro h
  have : Countable X := countable_of_countableEndomorphisms
  have : T1Space X := by
    by_contra ht
    have := CountableEndomorphisms.noetherian ht
    exact not_compact (X := X) inferInstance
  obtain ⟨U, q, hp, hd, hl⟩ := locally_finite_sides (X := X)
  obtain ⟨f, hf⟩ := collapse_subfamilies U q hp hd hl
  have := h.out
  obtain ⟨e, he⟩ := Countable.exists_injective_nat C(X, X)
  exact Function.cantor_injective (e ∘ f) (he.comp hf)

end TopologyByExample.CutPointSpace

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.FixedFan
section _Consolidated_004

/-!
# The fixed-point property of the Knaster–Kuratowski fan

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

open KnasterKuratowski

namespace KnasterKuratowskiFan

private def foot (x : params) : cantorSet := ⟨x.val.1, x.property.1⟩

private theorem continuous_foot : Continuous foot :=
  continuous_subtypeVal.fst.subtype_mk _

private theorem open_foot : IsOpenMap foot := by
  intro U hu
  apply Metric.isOpen_iff.mpr
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.mp hu x hx
  refine ⟨ε, hε, fun c hc ↦ ?_⟩
  obtain ⟨y, hy, hy₁, hy₂, hy₃⟩ :=
    exists_height_gt (c.val ∈ endpoints) (snd_lt_of_mem_params x.property) hε
  refine ⟨⟨(c.val, y), c.property, ⟨x.property.2.1.1.trans hy₁.le, hy₂⟩, hy.symm⟩, hsub ?_, rfl⟩
  rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq]
  exact max_lt hc (by rw [Real.dist_eq, abs_of_pos (sub_pos.mpr hy₁)]; exact hy₃)

private theorem scale_rat (a : ℚ) (ha : (a : ℝ) < 1 / 2) (y : ℝ) :
    (a : ℝ) + (1 - 2 * a) * y ∈ range ((↑) : ℚ → ℝ) ↔ y ∈ range ((↑) : ℚ → ℝ) := by
  constructor
  · rintro ⟨q, he⟩
    refine ⟨(q - a) / (1 - 2 * a), ?_⟩
    push_cast
    rw [div_eq_iff (by linarith)]
    linarith
  · rintro ⟨q, rfl⟩
    exact ⟨a + (1 - 2 * a) * q, by push_cast; rfl⟩

private def shrink {a : ℚ} (ha : (a : ℝ) ∈ Ico (0 : ℝ) (1 / 2))
    (x : params) : params :=
  ⟨(x.val.1, (a : ℝ) + (1 - 2 * a) * x.val.2), x.property.1, by
    have h := x.property.2.1
    have hp : 0 < 1 - 2 * (a : ℝ) := by linarith [ha.2]
    constructor
    · exact add_nonneg ha.1 (mul_nonneg hp.le h.1)
    · nlinarith [mul_lt_mul_of_pos_left h.2 hp],
    x.property.2.2.trans (scale_rat a ha.2 _).symm⟩

private theorem shrink_le {a : ℚ} (ha : (a : ℝ) ∈ Ico (0 : ℝ) (1 / 2))
    (x : params) : x.val.2 ≤ (shrink ha x).val.2 := by
  change _ ≤ (a : ℝ) + (1 - 2 * a) * x.val.2
  nlinarith [ha.1, x.property.2.1.2]

private theorem shrink_surj {a : ℚ} (ha : (a : ℝ) ∈ Ico (0 : ℝ) (1 / 2))
    {x : params} (hx : (a : ℝ) ≤ x.val.2) : ∃ y, shrink ha y = x := by
  let z := (x.val.2 - a) / (1 - 2 * (a : ℝ))
  have hp : 0 < 1 - 2 * (a : ℝ) := by linarith [ha.2]
  have he : (a : ℝ) + (1 - 2 * a) * z = x.val.2 := by
    unfold z
    rw [mul_div_cancel₀ _ hp.ne']
    ring
  have h : (x.val.1, z) ∈ params := by
    refine ⟨x.property.1, ⟨div_nonneg (sub_nonneg.mpr hx) hp.le,
      (div_lt_iff₀ hp).mpr (by linarith [x.property.2.1.2])⟩, ?_⟩
    exact x.property.2.2.trans (by rw [← scale_rat a ha.2 z, he])
  exact ⟨⟨_, h⟩, Subtype.ext (Prod.ext rfl he)⟩

private theorem sector_connected (g : params → KnasterKuratowskiFan) (hg : Continuous g)
    (hn : ∀ x : params, ∀ ε > 0, ∃ y : params, y.val.1 = x.val.1 ∧ dist (g y) apexPt < ε) :
    IsPreconnected (insert apexPt (range g)) := by
  let S := insert apexPt (range g)
  let e : params → S := fun x ↦ ⟨g x, mem_insert_of_mem _ (mem_range_self x)⟩
  let p : S := ⟨apexPt, mem_insert _ _⟩
  have hall (U : Set S) (hu : IsClopen U) (hp : p ∈ U) : U = univ := by
    apply eq_univ_of_forall
    rintro ⟨z, hz⟩
    rcases hz with rfl | ⟨x, rfl⟩
    · exact hp
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hu.isOpen _ hp
    obtain ⟨y, hy, hd⟩ := hn x ε hε
    exact mem_of_isClopen (hu.preimage (show Continuous e from hg.subtype_mk _))
      (a := y) (b := x) hy (hball (show e y ∈ Metric.ball p ε from hd))
  apply isPreconnected_iff_preconnectedSpace.mpr
  apply preconnectedSpace_iff_clopen.mpr
  intro U hu
  by_cases hp : p ∈ U
  · exact .inr (hall _ hu hp)
  exact .inl (compl_univ_iff.mp (hall _ hu.compl hp))

private theorem sector_constant {f : KnasterKuratowskiFan → KnasterKuratowskiFan}
    (hf : Continuous f) (hfp : f apexPt ≠ apexPt)
    {V : Set cantorSet} (hv : IsClopen V)
    {a : ℚ} (ha : (a : ℝ) ∈ Ico (0 : ℝ) (1 / 2))
    (avoid : ∀ x : params, foot x ∈ V → (a : ℝ) ≤ x.val.2 → f (toFan x) ≠ apexPt)
    (x : params) (hx : foot x ∈ V) (hy : (a : ℝ) ≤ x.val.2) :
    f (toFan x) = f apexPt := by
  classical
  let g (z : params) := if foot z ∈ V then toFan (shrink ha z) else apexPt
  have hg : Continuous g := by
    refine Continuous.if ?_ (continuous_toFan.comp ?_) continuous_const
    · rw [show {x | foot x ∈ V} = foot ⁻¹' V from rfl,
        (hv.preimage continuous_foot).frontier_eq]
      simp only [mem_empty_iff_false, IsEmpty.forall_iff, implies_true]
    · unfold shrink
      fun_prop
  have hn (z : params) (ε : ℝ) (he : 0 < ε) :
      ∃ y : params, y.val.1 = z.val.1 ∧ dist (g y) apexPt < ε := by
    obtain ⟨y, h, hd⟩ := exists_toFan_near_apex z he
    refine ⟨y, h, ?_⟩
    unfold g
    split
    · have hl : 1 / 2 - y.val.2 < ε := by
        rw [Subtype.dist_eq, Prod.dist_eq] at hd
        have h' := (max_lt_iff.mp hd).2
        change dist y.val.2 (1 / 2 : ℝ) < ε at h'
        rw [Real.dist_eq, abs_lt] at h'
        linarith
      exact (dist_legPoint_apex_le (cantorSet_subset_unitInterval (shrink ha y).property.1)
        (shrink ha y).property.2.1.2.le).trans_lt (by linarith [shrink_le ha y])
    simpa only [dist_self] using he
  have hsub : f '' insert apexPt (range g) ⊆ {apexPt}ᶜ := by
    rintro _ ⟨z, hz, rfl⟩
    rcases hz with rfl | ⟨w, rfl⟩
    · exact hfp
    unfold g
    split
    · rename_i hw
      apply avoid (shrink ha w) hw
      change (a : ℝ) ≤ a + (1 - 2 * (a : ℝ)) * w.val.2
      exact le_add_of_nonneg_right (mul_nonneg (by linarith [ha.2]) w.property.2.1.1)
    exact hfp
  have hs := isTotallyDisconnected_compl_apexPt _ hsub
    ((sector_connected g hg hn).image _ hf.continuousOn)
  obtain ⟨y, rfl⟩ := shrink_surj ha hy
  apply hs _ (mem_image_of_mem _ (mem_insert _ _))
  exact mem_image_of_mem _ (mem_insert_of_mem _ ⟨y, ite_eq_left (show foot y ∈ V from hx)⟩)

private def bad (f : KnasterKuratowskiFan → KnasterKuratowskiFan) (r : ℝ) : Set cantorSet :=
  foot '' {x : params | r < x.val.2 ∧ f (toFan x) ≠ f apexPt}

private theorem open_bad {f : KnasterKuratowskiFan → KnasterKuratowskiFan}
    (hf : Continuous f) (r : ℝ) : IsOpen (bad f r) :=
  open_foot _ ((isOpen_lt continuous_const continuous_subtypeVal.snd).inter
    (isOpen_ne_fun (hf.comp continuous_toFan) continuous_const))

private theorem bad_anti (f : KnasterKuratowskiFan → KnasterKuratowskiFan) :
    Antitone (bad f) := by
  intro r s hrs
  exact image_mono fun _ hx ↦ ⟨hrs.trans_lt hx.1, hx.2⟩

private theorem upper_bound {f : KnasterKuratowskiFan → KnasterKuratowskiFan}
    (hf : Continuous f) (hfp : f apexPt ≠ apexPt) :
    ∃ b < (1 / 2 : ℝ), bad f b = ∅ := by
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp
    (isOpen_ne_fun hf (continuous_const (y := apexPt))) apexPt hfp
  obtain ⟨a, ha, ha'⟩ := exists_rat_btwn
    (show max (0 : ℝ) (1 / 2 - ε) < 1 / 2 from max_lt (by norm_num) (by linarith))
  have hmem : (a : ℝ) ∈ Ico (0 : ℝ) (1 / 2) := ⟨(max_lt_iff.mp ha).1.le, ha'⟩
  have h (x : params) (_ : foot x ∈ (univ : Set cantorSet)) (hx : (a : ℝ) ≤ x.val.2) :
      f (toFan x) ≠ apexPt := by
    apply hball
    exact (dist_legPoint_apex_le (cantorSet_subset_unitInterval x.property.1)
      x.property.2.1.2.le).trans_lt (by linarith [(max_lt_iff.mp ha).2])
  refine ⟨a, ha', eq_empty_iff_forall_notMem.mpr ?_⟩
  rintro _ ⟨x, ⟨hx, hn⟩, rfl⟩
  exact hn (sector_constant hf hfp isClopen_univ hmem h x trivial hx.le)

private def peak (f : KnasterKuratowskiFan → KnasterKuratowskiFan) (c : cantorSet)
    (t : ℝ) : Prop :=
  (∀ r < t, c ∈ closure (bad f r)) ∧ ∀ r > t, c ∉ closure (bad f r)

private theorem peak_missing {f : KnasterKuratowskiFan → KnasterKuratowskiFan}
    (hf : Continuous f) (hfp : f apexPt ≠ apexPt) {c : cantorSet}
    {t : ℝ} (ht : 0 < t) (ht' : t < 1 / 2) (hp : peak f c t) : (c.val, t) ∉ params := by
  intro hm
  let x : params := ⟨_, hm⟩
  have he : f (toFan x) = f apexPt := by
    by_contra hn
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp
      (isOpen_ne_fun (hf.comp continuous_toFan) (continuous_const (y := f apexPt))) x hn
    obtain ⟨y, hy, hy₁, hy₂⟩ := exists_mem_params_gt hm hε
    obtain ⟨r, hr, hr'⟩ := exists_between hy₁
    apply hp.2 r hr
    refine subset_closure ⟨⟨_, hy⟩, ⟨hr', hball ?_⟩, rfl⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq]
    exact max_lt (by simpa only [dist_self, x]) (by
      change dist y t < ε
      rw [Real.dist_eq, abs_of_pos (sub_pos.mpr hy₁)]
      exact hy₂)
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp
    (isOpen_ne_fun (hf.comp continuous_toFan) (continuous_const (y := apexPt)))
    x (show f (toFan x) ≠ apexPt by rw [he]; exact hfp)
  obtain ⟨a, ha, ha'⟩ := exists_rat_btwn
    (show max 0 (t - ε) < t from max_lt ht (by linarith))
  have hmem : (a : ℝ) ∈ Ico (0 : ℝ) (1 / 2) :=
    ⟨(max_lt_iff.mp ha).1.le, ha'.trans ht'⟩
  obtain ⟨V, hv, hc, hs⟩ := exists_isClopen_mem_of_isOpen
    ((Metric.isOpen_ball (x := c) (ε := ε)).inter
      (isClosed_closure (s := bad f (t + ε / 2))).isOpen_compl)
    ⟨Metric.mem_ball_self hε, hp.2 _ (by linarith)⟩
  have avoid (z : params) (hz : foot z ∈ V) (hz' : (a : ℝ) ≤ z.val.2) :
      f (toFan z) ≠ apexPt := by
    by_cases hy : t + ε / 2 < z.val.2
    · have hh : f (toFan z) = f apexPt := by
        by_contra hn
        exact (hs hz).2 (subset_closure ⟨z, ⟨hy, hn⟩, rfl⟩)
      exact hh ▸ hfp
    apply hball
    rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq]
    exact max_lt (hs hz).1 (by
      change dist z.val.2 t < ε
      rw [Real.dist_eq, abs_lt]
      constructor <;> linarith [(max_lt_iff.mp ha).2])
  obtain ⟨_, hz, z, ⟨hy, hn⟩, rfl⟩ := mem_closure_iff.mp (hp.1 _ ha') V hv.isOpen hc
  exact hn (sector_constant hf hfp hv hmem avoid z hz hy.le)

private theorem exists_peak {f : KnasterKuratowskiFan → KnasterKuratowskiFan}
    (hf : Continuous f) (hfp : f apexPt ≠ apexPt) {c : cantorSet} (hc : c ∈ bad f 0) :
    ∃ t, 0 < t ∧ t < 1 / 2 ∧ peak f c t := by
  let S : Set ℝ := {r | c ∈ closure (bad f r)}
  have hn : S.Nonempty := ⟨0, subset_closure hc⟩
  obtain ⟨b, hb, he⟩ := upper_bound hf hfp
  have hub : b ∈ upperBounds S := by
    intro r hr
    by_contra! h
    have hh := closure_mono (bad_anti f h.le) (show c ∈ closure (bad f r) from hr)
    simp only [he, finite_empty, Finite.isClosed, IsClosed.closure_eq, mem_empty_iff_false] at hh
  refine ⟨sSup S, ?_, (csSup_le hn hub).trans_lt hb, ?_, ?_⟩
  · obtain ⟨x, ⟨hx, hne⟩, hfoot⟩ := hc
    obtain ⟨r, hr, hr'⟩ := exists_between hx
    exact lt_csSup_of_lt ⟨b, hub⟩
      (show r ∈ S from subset_closure ⟨x, ⟨hr', hne⟩, hfoot⟩) hr
  · intro r hr
    obtain ⟨s, hs, h⟩ := exists_lt_of_lt_csSup hn hr
    exact closure_mono (bad_anti f h.le) hs
  · exact fun r hr hm ↦ hr.not_ge (le_csSup ⟨b, hub⟩ (show r ∈ S from hm))

private theorem no_bad {f : KnasterKuratowskiFan → KnasterKuratowskiFan}
    (hf : Continuous f) (hfp : f apexPt ≠ apexPt) : ¬ (bad f 0).Nonempty := by
  intro hw
  let C (r : ℚ) : Set cantorSet :=
    (⋂ s : ℝ, ⋂ (_ : s < r), closure (bad f s)) ∩ (bad f r)ᶜ
  have hc (r) : IsClosed (C r) :=
    (isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ isClosed_closure).inter
      (open_bad hf r).isClosed_compl
  have hcov : ∀ c ∈ bad f 0, c.val ∉ endpoints → ∃ r, c ∈ C r := by
    intro c h he
    obtain ⟨t, ht, ht', hp⟩ := exists_peak hf hfp h
    have hr : t ∈ range ((↑) : ℚ → ℝ) := by
      by_contra hn
      exact peak_missing hf hfp ht ht' hp ⟨c.property, ⟨ht.le, ht'⟩, iff_of_false he hn⟩
    obtain ⟨r, rfl⟩ := hr
    refine ⟨r, mem_iInter.mpr fun s ↦ mem_iInter.mpr (hp.1 s), ?_⟩
    rintro ⟨x, ⟨hx, hn⟩, hfoot⟩
    obtain ⟨s, hs, hs'⟩ := exists_between hx
    exact hp.2 s hs (subset_closure ⟨x, ⟨hs', hn⟩, hfoot⟩)
  obtain ⟨r, hr⟩ := exists_inter_interior_nonempty hc (open_bad hf 0) hw hcov
  obtain ⟨c, ⟨h, hci⟩, he⟩ := exists_mem_endpoints_of_isOpen
    ((open_bad hf 0).inter isOpen_interior) hr
  obtain ⟨t, ht, ht', hp⟩ := exists_peak hf hfp h
  have heq : (r : ℝ) = t := by
    apply le_antisymm
    · by_contra! hlt
      obtain ⟨s, hs, hs'⟩ := exists_between hlt
      exact hp.2 _ hs (mem_iInter.mp (mem_iInter.mp
        (show c ∈ ⋂ s : ℝ, ⋂ (_ : s < r), closure (bad f s) from
          (interior_subset hci).1) s) hs')
    by_contra! hlt
    obtain ⟨d, hd, hd'⟩ := mem_closure_iff.mp (hp.1 _ hlt) _ isOpen_interior hci
    exact (show d ∈ C r from interior_subset hd).2 hd'
  exact peak_missing hf hfp ht ht' hp
    ⟨c.property, ⟨ht.le, ht'⟩, iff_of_true he ⟨r, heq⟩⟩

/-- Moving the apex forces its image to be fixed. -/
theorem fixedPointProperty : FixedPointProperty KnasterKuratowskiFan := by
  refine ⟨fun f hf ↦ ?_⟩
  by_cases h : f apexPt = apexPt
  · exact ⟨apexPt, h⟩
  refine ⟨f apexPt, ?_⟩
  by_contra hn
  obtain ⟨x, hx⟩ : f apexPt ∈ range toFan := by rw [range_toFan]; exact h
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp
    (isOpen_ne_fun (hf.comp continuous_toFan) (continuous_const (y := f apexPt)))
    x (show f (toFan x) ≠ f apexPt by rw [hx]; exact hn)
  obtain ⟨y, hy, hy₁, hy₂⟩ := exists_mem_params_gt x.property hε
  let z : params := ⟨_, hy⟩
  refine no_bad hf h ⟨foot z, z, ⟨x.property.2.1.1.trans_lt hy₁, hball ?_⟩, rfl⟩
  rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq]
  exact max_lt (by simpa only [dist_self, z]) (by
    change dist y x.val.2 < ε
    rw [Real.dist_eq, abs_of_pos (sub_pos.mpr hy₁)]
    exact hy₂)

end KnasterKuratowskiFan

end TopologyByExample

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.LocalMoreBoundary
section _Consolidated_005

/-!
# Euclidean charts cannot cross a boundary

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LocalMore

open LocalModels Metric

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]

private theorem retract_contra {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [ContractibleSpace Y] (i : X → Y) (r : Y → X) (hi : Continuous i) (hr : Continuous r)
    (hri : Function.LeftInverse r i) : ContractibleSpace X := by
  rw [contractible_iff_id_nullhomotopic]
  let f : C(X, Y) := ⟨i, hi⟩
  let g : C(Y, X) := ⟨r, hr⟩
  have he : g.comp ((ContinuousMap.id Y).comp f) = ContinuousMap.id X :=
    ContinuousMap.ext fun x ↦ hri x
  rw [← he]
  exact ((id_nullhomotopic Y).comp_left f).comp_right g

private def half (f : E →L[ℝ] ℝ) := {x : E | 0 ≤ f x}

private def origin (f : E →L[ℝ] ℝ) : half f := ⟨0, by simp [half]⟩

private theorem inside (f : E →L[ℝ] ℝ) {w : E} (hw : 0 < f w) {r : ℝ} (hr : 0 < r) :
    ∃ z ∈ ball (0 : E) r, 0 < f z := by
  have h : Continuous (fun t : ℝ ↦ t • w) := by fun_prop
  have ht := h.continuousAt (x := 0)
  obtain ⟨t, ht', ht''⟩ := Filter.nonempty_of_mem (inter_mem self_mem_nhdsWithin
    (mem_nhdsWithin_of_mem_nhds (ht (isOpen_ball.mem_nhds
      (show (0 : ℝ) • w ∈ ball (0 : E) r by simpa using hr)))) :
    Ioi (0 : ℝ) ∩ _ ∈ 𝓝[>] (0 : ℝ))
  exact ⟨t • w, ht'', by simpa only [map_smul, smul_eq_mul] using mul_pos (show 0 < t from ht') hw⟩

private theorem chart_interior (f : E →L[ℝ] ℝ) {x : half f} (hx : 0 < f x.val) : At x E := by
  let U := {z : E | 0 < f z}
  let g : U → half f := fun z ↦ ⟨z.val, (show 0 < f z.val from z.property).le⟩
  have ho : IsOpen U := isOpen_lt continuous_const f.continuous
  have hg : IsOpenEmbedding g := by
    refine ⟨IsEmbedding.of_comp (continuous_subtypeVal.subtype_mk _) continuous_subtypeVal
      IsEmbedding.subtypeVal, ?_⟩
    rw [show range g = Subtype.val ⁻¹' U by
      ext z
      exact ⟨by rintro ⟨w, rfl⟩; exact w.property, fun h ↦ ⟨⟨z, h⟩, rfl⟩⟩]
    exact ho.preimage continuous_subtypeVal
  exact (At.pull (x := (⟨x, hx⟩ : U)) ho.isOpenEmbedding_subtypeVal
    (LocalModels.self _)).push hg

private theorem ball_source (f : E →L[ℝ] ℝ) {U : Set (half f)} (hU : U ∈ 𝓝 (origin f)) :
    ∃ r > 0, ∀ x : half f, x.val ∈ ball (0 : E) r → x ∈ U := by
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp hU
  exact ⟨r, hr, fun _ hx ↦ hs hx⟩

private theorem move_chart (f : E →L[ℝ] ℝ) {w : E} (hw : 0 < f w)
    (h : Variable false (half f)) : At (origin f) E := by
  obtain ⟨n, hn⟩ := h.out (origin f)
  simp only [ModelAt, Bool.false_eq_true, ↓reduceIte] at hn
  obtain ⟨e, he⟩ := hn
  obtain ⟨r, hr, hs⟩ := ball_source f (e.open_source.mem_nhds he)
  obtain ⟨z, hz, hz'⟩ := inside f hw hr
  let y : half f := ⟨z, hz'.le⟩
  have hy := hs y hz
  obtain ⟨d, hd⟩ := chart_interior f (x := y) hz'
  let T := Homeomorph.addRight (e y - e (origin f))
  have hT : T (e (origin f)) = e y := add_sub_cancel _ _
  refine ⟨(e.transHomeomorph T).trans (e.symm.trans d), ?_⟩
  rw [OpenPartialHomeomorph.trans_source]
  refine ⟨he, ?_⟩
  change T (e (origin f)) ∈ (e.symm.trans d).source
  rw [hT, OpenPartialHomeomorph.trans_source]
  exact ⟨e.map_source hy, by simpa only [mem_preimage, e.left_inv hy] using hd⟩


open NormedSpace

private theorem obstruction (f : E →L[ℝ] ℝ) {w : E} (hw : 0 < f w)
    (hn : ¬ContractibleSpace (sphere (0 : E) 1)) : ¬Variable false (half f) := by
  intro h
  obtain ⟨e, he⟩ := move_chart f hw h
  obtain ⟨r, hr, hs⟩ := ball_source f (e.open_source.mem_nhds he)
  let P := {z : E | z ∈ ball (0 : E) r ∧ 0 ≤ f z ∧ z ≠ 0}
  obtain ⟨u, hu, hu'⟩ := inside f hw hr
  have hP : StarConvex ℝ u P := by
    intro y hy a b ha hb hab
    refine ⟨convex_ball (0 : E) r hu hy.1 ha hb hab, ?_, ?_⟩
    · simp only [map_add, map_smul, smul_eq_mul]
      exact add_nonneg (mul_nonneg ha hu'.le) (mul_nonneg hb hy.2.1)
    · rcases ha.eq_or_lt with h | h
      · simp only [← h, zero_smul, show b = 1 by linarith, one_smul, zero_add, ne_eq, hy.2.2,
          not_false_eq_true]
      · intro heq
        have hpos : 0 < f (a • u + b • y) := by
          simp only [map_add, map_smul, smul_eq_mul]
          exact add_pos_of_pos_of_nonneg (mul_pos h hu') (mul_nonneg hb hy.2.1)
        simp only [heq, map_zero, lt_self_iff_false] at hpos
  have : ContractibleSpace P := hP.contractibleSpace
    ⟨u, hu, hu'.le, fun hz ↦ by simp only [hz, map_zero, lt_self_iff_false] at hu'⟩
  let g : P → half f := fun z ↦ ⟨z.val, z.property.2.1⟩
  have hg : Continuous g := continuous_subtypeVal.subtype_mk _
  have hgs (z : P) : g z ∈ e.source := hs _ z.property.1
  let c := e (origin f)
  have hne (z : P) : e (g z) - c ≠ 0 :=
    sub_ne_zero.mpr fun heq ↦ z.property.2.2
      (congrArg Subtype.val (e.injOn (hgs z) he heq))
  let R : P → sphere (0 : E) 1 := fun z ↦ ⟨normalize (e (g z) - c), by
    rw [mem_sphere, dist_zero_right, norm_normalize (hne z)]⟩
  have hR : Continuous R := by
    have hh : Continuous (fun z ↦ e (g z) - c) :=
      (e.continuousOn.comp_continuous hg hgs).sub continuous_const
    exact ((hh.norm.inv₀ (fun z ↦ norm_ne_zero_iff.mpr (hne z))).smul hh).subtype_mk _
  have hct : c ∈ e.target := e.map_source he
  have hnear : {z | z ∈ e.target ∧ (e.symm z).val ∈ ball (0 : E) r} ∈ 𝓝 c := by
    change e.target ∩ (Subtype.val ∘ e.symm) ⁻¹' ball (0 : E) r ∈ 𝓝 c
    refine inter_mem (e.open_target.mem_nhds hct) ?_
    have ha := (continuous_subtypeVal.continuousAt.comp (e.symm.continuousAt hct))
    apply ha
    change ball (0 : E) r ∈ 𝓝 (e.symm (e (origin f))).val
    rw [e.left_inv he]
    exact ball_mem_nhds _ hr
  obtain ⟨δ, hδ, hd⟩ := Metric.mem_nhds_iff.mp hnear
  obtain ⟨t, ht, ht'⟩ := exists_between hδ
  let j (z : sphere (0 : E) 1) := c + t • z.val
  have hj (z) : dist (j z) c = t := by
    simp only [dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs, abs_of_pos ht,
        mem_sphere_zero_iff_norm.mp z.property, mul_one, j]
  have htgt (z) : j z ∈ e.target := (hd ((mem_ball).mpr ((hj z).trans_lt ht'))).1
  let i : sphere (0 : E) 1 → P := fun z ↦ ⟨(e.symm (j z)).val,
    (hd ((mem_ball).mpr ((hj z).trans_lt ht'))).2, (e.symm (j z)).property, by
      intro hz
      have heq : e.symm (j z) = origin f := Subtype.ext hz
      have hjc : j z = c := (e.right_inv (htgt z)).symm.trans (congrArg e heq)
      exact ht.ne (by simpa only [hjc, dist_self] using hj z)⟩
  have hi : Continuous i := by
    have h' : Continuous j := continuous_const.add (continuous_const.smul continuous_subtypeVal)
    exact (continuous_subtypeVal.comp (e.continuousOn_symm.comp_continuous h' htgt)).subtype_mk _
  apply hn
  refine retract_contra i R hi hR fun z ↦ Subtype.ext ?_
  change normalize (e (e.symm (j z)) - c) = z.val
  rw [e.right_inv (htgt z)]
  simp only [j, add_sub_cancel_left, normalize_smul_of_pos ht]
  exact normalize_eq_self_of_norm_eq_one (mem_sphere_zero_iff_norm.mp z.property)


/-- The unit circle obstructs a chart at the edge of the closed half-plane. -/
theorem closedPlane : ¬Variable false (ℝ × Ico (0 : ℝ) 1) := by
  let e : half Complex.imCLM ≃ₜ {p : ℝ × ℝ | 0 ≤ p.2} :=
    Complex.equivRealProdCLM.toHomeomorph.subtype fun _ ↦ Iff.rfl
  have hn : ¬ContractibleSpace (sphere (0 : ℂ) 1) := CWManifolds.circle_not_contractible
  intro h
  exact obstruction Complex.imCLM (w := Complex.I) (by simp) hn
    ((variable_iff e).mpr ((variable_iff ClosedHalfPlane.homeomorphUpper).mp h))

private theorem real_sphere : ¬ContractibleSpace (sphere (0 : ℝ) 1) := by
  intro h
  have hc : IsPreconnected (sphere (0 : ℝ) 1) := isPreconnected_iff_preconnectedSpace.mpr
    inferInstance
  have hm : (-1 : ℝ) ∈ sphere (0 : ℝ) 1 := by simp only [mem_sphere_iff_norm, sub_zero, norm_neg,
      norm_one]
  have hp : (1 : ℝ) ∈ sphere (0 : ℝ) 1 := by simp only [mem_sphere_iff_norm, sub_zero, norm_one]
  have hz := hc.Icc_subset hm hp (show (0 : ℝ) ∈ Icc (-1) 1 by norm_num)
  simp only [mem_sphere_iff_norm, sub_self, norm_zero, zero_ne_one] at hz

/-- A chart at the undoubled endpoint would give an open real interval
there, impossible since the punctured interval has two components. -/
theorem telophase : ¬Variable false Telophase := by
  intro h
  let g : Ico (0 : ℝ) 1 → unitInterval := fun z ↦ ⟨z.val, z.property.1, z.property.2.le⟩
  have hg : IsOpenEmbedding g := by
    refine ⟨IsEmbedding.of_comp (continuous_subtypeVal.subtype_mk _) continuous_subtypeVal
      IsEmbedding.subtypeVal, ?_⟩
    rw [show range g = Iio (1 : unitInterval) by
      ext z
      exact ⟨by rintro ⟨w, rfl⟩; exact w.property.2, fun h ↦ ⟨⟨z, z.property.1, h⟩, rfl⟩⟩]
    exact isOpen_Iio
  have he : IsOpenEmbedding (fun z : Ici (0 : ℝ) ↦
      (WithOrigins.chart false (g (HalfOpenInterval.homeomorphIci.symm z)) : Telophase)) :=
    (WithOrigins.isOpenEmbedding_chart false).comp
      (hg.comp HalfOpenInterval.homeomorphIci.symm.isOpenEmbedding)
  apply obstruction (ContinuousLinearMap.id ℝ ℝ) (w := 1) (by simp) real_sphere
  constructor
  intro x
  obtain ⟨n, hn⟩ := h.out (WithOrigins.chart false (g (HalfOpenInterval.homeomorphIci.symm x)))
  refine ⟨n, ?_⟩
  simp only [ModelAt, Bool.false_eq_true, ↓reduceIte] at hn ⊢
  exact At.pull he hn

end TopologyByExample.LocalMore

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.LocalMoreCompact
section _Consolidated_006

/-!
# Local compactness from neighbourhood bases

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LocalMore


private theorem lift_compact {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [LocallyCompactSpace X] {f : X → Y} (hf : IsOpenEmbedding f) (x : X)
    (s : Set Y) (h : s ∈ 𝓝 (f x)) : ∃ K ∈ 𝓝 (f x), K ⊆ s ∧ IsCompact K := by
  obtain ⟨K, hK, hs, hc⟩ := local_compact_nhds (hf.continuous.tendsto x h)
  exact ⟨_, hf.image_mem_nhds.mpr hK, image_subset_iff.mpr hs, hc.image hf.continuous⟩

/-- Each point lies on a compact Hausdorff sheet. -/
theorem modifiedFort {X : Type*} : LocallyCompactSpace (ModifiedFort X) := by
  let _ : TopologicalSpace X := ⊥
  have : DiscreteTopology X := ⟨rfl⟩
  constructor
  intro x
  induction x using ModifiedFort.rec with
  | coe y => exact lift_compact (ModifiedFort.isOpenEmbedding_ofOnePoint false) (y : OnePoint X)
  | infty b => exact lift_compact (ModifiedFort.isOpenEmbedding_ofOnePoint b) OnePoint.infty

/-- Use the compact ordinal interval on either sheet. -/
theorem doubled : LocallyCompactSpace OmegaOnePlusOneDoubledEndpoint := by
  constructor
  intro x
  obtain ⟨a, i, rfl⟩ := WithOrigins.exists_mk x
  exact lift_compact (WithOrigins.isOpenEmbedding_chart i) a

/-- Compact principal upper sets refine the open rays. -/
theorem upper {X : Type*} [LinearOrder X] : LocallyCompactSpace (WithUpper X) where
  local_compact_nhds x s hs := by
    rcases IsUpper.exists_Ioi_subset_of_mem_nhds hs with ⟨a, ha, h⟩ | rfl
    · by_cases h' : ∃ y, a < y ∧ y < x
      · obtain ⟨y, hy, hyx⟩ := h'
        exact ⟨Ici y, mem_of_superset (isOpen_Ioi.mem_nhds hyx) Ioi_subset_Ici_self,
          fun _ hz ↦ h (hy.trans_le hz), IsUpper.isCompact_Ici y⟩
      · have hh : Ioi a ⊆ Ici x := fun y hy ↦ le_of_not_gt fun hlt ↦ h' ⟨y, hy, hlt⟩
        exact ⟨Ici x, mem_of_superset (isOpen_Ioi.mem_nhds ha) hh,
          fun _ hz ↦ h (ha.trans_le hz), IsUpper.isCompact_Ici x⟩
    · have : WeaklyLocallyCompactSpace (WithUpper X) := IsUpper.weaklyLocallyCompactSpace
      obtain ⟨K, hc, hk⟩ := exists_compact_mem_nhds x
      exact ⟨K, hk, subset_univ _, hc⟩

/-- Product with the discrete real line. -/
theorem upper_product : LocallyCompactSpace (WithUpper ℝ × WithDiscreteTopology ℝ) := by
  have := upper (X := ℝ)
  infer_instance

section

open CompactComplement

private theorem compact_closed {K : Set CompactComplement}
    (hc : IsClosed (ofReal ⁻¹' K)) : IsCompact K := by
  classical
  rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  refine isCompact_of_finite_subcover fun U hU hcover ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover hx)
  have hk : IsCompact ((U i)ᶜ ∩ K) := by
    have hh := ((isCompact_compl_of_isOpen (hU i) ⟨_, hi⟩).inter_right hc).image continuous_ofReal
    rwa [← preimage_inter, image_preimage_eq _ ofReal_surjective] at hh
  obtain ⟨t, ht⟩ := hk.elim_finite_subcover U hU (inter_subset_right.trans hcover)
  refine ⟨insert i t, fun y hy ↦ ?_⟩
  by_cases h : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
  obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (ht ⟨h, hy⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hyj⟩

/-- Enlarge the excluded compact set slightly in the ordinary topology. -/
theorem compact_complement : LocallyCompactSpace CompactComplement where
  local_compact_nhds x s hs := by
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hs
    have hc := isCompact_compl_of_isOpen ho ⟨x, hx⟩
    obtain ⟨L, hl, hsub, hL⟩ := exists_compact_between hc
      (isOpen_compl_singleton (x := toReal x)) (fun _ hy he ↦ hy (he.symm ▸ hx))
    have hm : IsOpen (toReal ⁻¹' Lᶜ) := by
      apply CompactComplement.isOpen_iff.mpr
      right
      rwa [← preimage_compl, compl_compl]
    refine ⟨toReal ⁻¹' (interior L)ᶜ, mem_of_superset
      (hm.mem_nhds (show toReal x ∉ L from fun h ↦ hL h rfl))
      (preimage_mono (compl_subset_compl.mpr interior_subset)), ?_, ?_⟩
    · exact fun y hy ↦ hu (by_contra fun h ↦ hy (hsub (show toReal y ∈ ofReal ⁻¹' Uᶜ from h)))
    · exact compact_closed (show IsClosed (interior L)ᶜ from isOpen_interior.isClosed_compl)

end

section

open OverlappingInterval

private theorem shrink {s : Set OverlappingInterval} (hs : IsOpen s) {x} (hx : x ∈ s) :
    ∃ t ∈ 𝓝 x, t ⊆ s ∧ IsClosed (toIcc.symm ⁻¹' t) := by
  have h : GenerateOpen subbasis s := hs
  clear hs
  induction h with
  | basic s hs =>
    rcases hs with ⟨b, hb, rfl⟩ | ⟨a, ha, rfl⟩
    · obtain ⟨c, h₁, h₂⟩ := exists_between (max_lt hb (show toReal x < b from hx))
      obtain ⟨hc, hx'⟩ := max_lt_iff.mp h₁
      exact ⟨{y | toReal y ≤ c}, mem_of_superset ((isOpen_lt hc).mem_nhds hx')
        (fun y h ↦ (show toReal y < c from h).le), fun y h ↦ (show toReal y ≤ c from h).trans_lt h₂,
        isClosed_le continuous_subtypeVal continuous_const⟩
    · obtain ⟨c, h₁, h₂⟩ := exists_between (lt_min ha (show a < toReal x from hx))
      obtain ⟨hc, hx'⟩ := lt_min_iff.mp h₂
      exact ⟨{y | c ≤ toReal y}, mem_of_superset ((isOpen_gt hc).mem_nhds hx')
        (fun y h ↦ (show c < toReal y from h).le), fun y h ↦ h₁.trans_le (show c ≤ toReal y from h),
        isClosed_le continuous_const continuous_subtypeVal⟩
  | univ => exact ⟨univ, univ_mem, subset_rfl, isClosed_univ⟩
  | inter _ _ _ _ h₁ h₂ =>
    obtain ⟨V, hv, hsv, hcv⟩ := h₁ hx.1
    obtain ⟨W, hw, hsw, hcw⟩ := h₂ hx.2
    exact ⟨_, inter_mem hv hw, inter_subset_inter hsv hsw, hcv.inter hcw⟩
  | sUnion S _ ih =>
    obtain ⟨s, hs, hxs⟩ := hx
    obtain ⟨V, hv, hsv, hcv⟩ := ih s hs hxs
    exact ⟨V, hv, hsv.trans (subset_sUnion_of_mem hs), hcv⟩

/-- Subbasic rays can be shrunk to ordinary closed rays. -/
theorem overlapping : LocallyCompactSpace OverlappingInterval where
  local_compact_nhds x s hs := by
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hs
    obtain ⟨V, hv, hsub, hc⟩ := shrink ho hx
    have : CompactSpace (Icc (-1 : ℝ) 1) := isCompact_iff_compactSpace.mp isCompact_Icc
    have hh := hc.isCompact.image continuous_ofIcc
    rw [image_preimage_eq _ toIcc.symm.surjective] at hh
    exact ⟨V, hv, hsub.trans hu, hh⟩

end

open TwoLimitLattice

/-- A compact neighbourhood avoiding the other limit cannot contain a full column. -/
theorem lattice : ¬LocallyCompactSpace TwoLimitLattice := by
  intro h
  obtain ⟨K, hk, hs, hc⟩ := local_compact_nhds ((isOpen_limNhd false 0).mem_nhds
    (show lim false ∈ limNhd false 0 from rfl))
  obtain ⟨n, -, hn⟩ := (hasBasis_nhds_lim false).mem_iff.mp hk
  have hd : IsDiscrete (K ∩ (limNhd false (n + 1))ᶜ) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro (⟨a, b⟩ | i) hx
    · exact ⟨_, isOpen_singleton_pt a b, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
    · exact (hx.2 (lim_mem_limNhd.mpr (lim_mem_limNhd.mp (hs hx.1)))).elim
  have hf := (hc.inter_right (isOpen_limNhd false (n + 1)).isClosed_compl).finite hd
  exact (infinite_range_of_injective (f := pt n) (fun _ _ he ↦ (pt.inj he).2)).not_finite
    (hf.subset (by rintro _ ⟨m, rfl⟩; exact ⟨hn (by simp), by simp⟩))

end TopologyByExample.LocalMore

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.LocalMoreMetric
section _Consolidated_007

/-!
# Metrizable neighbourhoods in nonmetrizable spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LocalMore


variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem projected [MetrizableSpace Y] {s : Set X}
    {f : X → Y} (hf : Continuous f) (hi : InjOn f s)
    (h : ∀ x ∈ s, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 (f x), ∀ z ∈ s, f z ∈ V → z ∈ U) :
    MetrizableSpace s := by
  suffices IsEmbedding (fun x : s ↦ f x) from this.metrizableSpace
  refine ⟨isInducing_iff_nhds.mpr fun x ↦ le_antisymm
    (((hf.comp continuous_subtypeVal).tendsto x).le_comap) ?_, fun a b he ↦
      Subtype.ext (hi a.property b.property he)⟩
  rw [nhds_subtype_eq_comap]
  intro t ht
  obtain ⟨U, hu, hs⟩ := mem_comap.mp ht
  obtain ⟨V, hv, hv'⟩ := h _ x.property U hu
  exact mem_comap.mpr ⟨V, hv, fun y hy ↦ hs (hv' _ y.property hy)⟩

open PointedExtension in
/-- Keep the distinguished set and just one extra point. -/
theorem pointed {D : Set ℝ} : LocallyMetrizableSpace (PointedExtension D) := by
  constructor
  intro x
  let s := insert x (toReal ⁻¹' D)
  have hs : s ∈ 𝓝 x := mem_nhds_iff'.mpr ⟨.inl rfl, univ, univ_mem, fun _ h ↦ .inr h.1⟩
  refine ⟨s, hs, projected continuous_toReal (toReal.injective.injOn) ?_⟩
  intro y _ U hU
  obtain ⟨hy, V, hv, hV⟩ := mem_nhds_iff'.mp hU
  by_cases he : y = x
  · subst y
    refine ⟨V, hv, ?_⟩
    rintro z (rfl | hz) h
    · exact hy
    · exact hV ⟨hz, h⟩
  refine ⟨V ∩ {toReal x}ᶜ, inter_mem hv
    (isClosed_singleton.compl_mem_nhds (fun e ↦ he (toReal.injective e))), ?_⟩
  rintro z (rfl | hz) h
  · exact (h.2 rfl).elim
  · exact hV ⟨hz, h.1⟩

open HalfDisc in
/-- The upper half-plane with any single axis point has its ordinary metric topology. -/
theorem half_disc : LocallyMetrizableSpace HalfDisc := by
  constructor
  intro x
  let s := insert x axisᶜ
  have hs : s ∈ 𝓝 x := by
    by_cases h : x ∈ axis
    · have he := eq_axisPt h
      refine mem_of_superset ((isOpen_insert_disc x.toPlane.1 zero_lt_one).mem_nhds
        (.inl he)) ?_
      rw [← he]
      exact insert_subset_insert fun _ hy ↦ (pos_of_mem_disc hy).ne'
    · exact mem_of_superset (isOpen_compl_axis.mem_nhds h) (subset_insert _ _)
  refine ⟨s, hs, projected continuous_toPlane toPlane_injective.injOn ?_⟩
  intro y hy U hU
  by_cases h : y ∈ axis
  · have he : y = x := hy.resolve_right (fun hn ↦ hn h)
    subst x
    obtain ⟨a, rfl⟩ : ∃ a, y = axisPt a := ⟨_, eq_axisPt h⟩
    obtain ⟨r, hr, hsub⟩ := (hasBasis_nhds_axisPt a).mem_iff.mp hU
    let V := {z : ℝ × ℝ | (z.1 - a)^2 + z.2^2 < r^2}
    have ho : IsOpen V := isOpen_lt (by fun_prop) continuous_const
    refine ⟨V, ho.mem_nhds (by simp only [V, mem_ofPred_eq, toPlane_axisPt, sub_self, ne_eq,
      OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, add_zero]; positivity), ?_⟩
    rintro z (rfl | hz) hv
    · exact hsub (.inl rfl)
    · exact hsub (.inr ⟨hv, lt_of_le_of_ne z.snd_nonneg (Ne.symm hz)⟩)
  · rw [nhds_of_ne_zero h] at hU
    obtain ⟨V, hv, hsub⟩ := mem_comap.mp hU
    exact ⟨V, hv, fun _ _ h ↦ hsub h⟩

private theorem regular_part (s : Set X)
    (h : ∀ y ∈ s, ∀ U ∈ 𝓝 y, ∃ V ∈ 𝓝 y, ∀ z ∈ s, z ∈ closure V → z ∈ U) :
    RegularSpace s := by
  apply ((regularSpace_tfae s).out 1 4).mpr
  intro y t ht
  rw [nhds_subtype_eq_comap] at ht
  obtain ⟨U, hu, hsub⟩ := mem_comap.mp ht
  obtain ⟨V, hv, hh⟩ := h _ y.property U hu
  exact ⟨_, continuous_subtypeVal.continuousAt (mem_of_superset hv subset_closure),
    isClosed_closure.preimage continuous_subtypeVal, fun z hz ↦ hsub (hh _ z.property hz)⟩

private theorem metric_countable [T2Space X] [FirstCountableTopology X] {s : Set X}
    (hc : s.Countable) (x : X)
    (h : ∀ y ∈ s, ∀ U ∈ 𝓝 y, ∃ V ∈ 𝓝 y, ∀ z ∈ s, z ≠ x → z ∈ closure V → z ∈ U) :
    MetrizableSpace s := by
  have : Countable s := hc.to_subtype
  have : RegularSpace s := by
    apply regular_part
    intro y hy U hU
    obtain ⟨V, hv, hh⟩ := h y hy U hU
    by_cases hx : x ∈ U
    · exact ⟨V, hv, fun z hz hc ↦ by
        by_cases he : z = x
        · rwa [he]
        exact hh z hz he hc⟩
    obtain ⟨A, B, ha, hb, hy', hx', hd⟩ := t2_separation
      (show y ≠ x from fun he ↦ hx (he ▸ mem_of_mem_nhds hU))
    refine ⟨V ∩ A, inter_mem hv (ha.mem_nhds hy'), fun z hz hc ↦
      hh z hz ?_ (closure_mono inter_subset_left hc)⟩
    rintro rfl
    obtain ⟨t, ht, -, ht'⟩ := mem_closure_iff.mp hc B hb hx'
    exact disjoint_left.mp hd ht' ht
  infer_instance


private theorem isolated_rest [T2Space X] [FirstCountableTopology X] {s : Set X}
    (hc : s.Countable) (x : X) (h : ∀ y ∈ s, y ≠ x → IsOpen ({y} : Set X)) :
    MetrizableSpace s := by
  apply metric_countable hc x
  intro _ _ U hu
  refine ⟨U, hu, fun z hz he hc ↦ ?_⟩
  obtain ⟨_, rfl, hd⟩ := mem_closure_iff.mp hc _ (h _ hz he) (mem_singleton _)
  exact hd

open TwoLimitLattice in
/-- Delete one of the limits to obtain a countable metrizable neighbourhood. -/
theorem lattice_metric : LocallyMetrizableSpace TwoLimitLattice := by
  constructor
  rintro (⟨m, n⟩ | i)
  · exact ⟨_, (isOpen_singleton_pt m n).mem_nhds (mem_singleton _), by infer_instance⟩
  refine ⟨_, (isOpen_limNhd i 0).mem_nhds (lim_mem_limNhd.mpr rfl), ?_⟩
  let s := limNhd i 0
  have : RegularSpace s := by
    apply regular_part
    intro y hy U hu
    have hi (z) (hz : z ∈ s) (he : z ≠ lim i) : IsOpen ({z} : Set TwoLimitLattice) := by
      cases z with
      | pt m n => exact isOpen_singleton_pt _ _
      | lim j => exact (he (congrArg lim (lim_mem_limNhd.mp hz))).elim
    by_cases he : y = lim i
    · subst y
      refine ⟨U, hu, fun z hz h ↦ ?_⟩
      by_cases hz' : z = lim i
      · exact hz'.symm ▸ mem_of_mem_nhds hu
      obtain ⟨_, rfl, hd⟩ := mem_closure_iff.mp h _ (hi z hz hz') (mem_singleton _)
      exact hd
    · exact ⟨{y}, (hi y hy he).mem_nhds (mem_singleton _), fun _ _ h ↦
        singleton_subset_iff.mpr (mem_of_mem_nhds hu) (isClosed_singleton.closure_subset_iff.mpr
          subset_rfl h)⟩
  infer_instance

open RationalExtensionPlane in
/-- The rational points together with any one point are metrizable. -/
theorem rational_plane : LocallyMetrizableSpace RationalExtensionPlane := by
  constructor
  intro x
  have ho := isOpen_preimage_insert isOpen_univ (mem_univ (toPlane x))
  refine ⟨_, ho.mem_nhds (mem_insert _ _), isolated_rest
    (((countable_rationalPoints.mono inter_subset_left).insert _).preimage toPlane.injective) x ?_⟩
  intro y hy he
  exact isOpen_singleton ((hy.resolve_left (fun h ↦ he (toPlane.injective h))).1)

open IrrationalSlope in
/-- Only one point off the axis is needed in a neighbourhood. -/
theorem irrational : LocallyMetrizableSpace IrrationalSlope := by
  constructor
  intro p
  refine ⟨nhd p 1, (isOpen_nhd _ zero_lt_one).mem_nhds (mem_nhd_self _ _),
    metric_countable (to_countable _) p ?_⟩
  intro y _ U hu
  obtain ⟨r, hr, hs⟩ := (hasBasis_nhds y).mem_iff.mp hu
  have hh := half_pos hr
  refine ⟨_, (isOpen_nhd y hh).mem_nhds (mem_nhd_self _ _), ?_⟩
  intro z hz he hc
  have h₀ := (hz.resolve_left he).1
  obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hc _ (isOpen_nhd z hh) (mem_nhd_self _ _)
  rw [nhd_of_y_eq_zero h₀ _ hh] at hw
  apply hs
  obtain ⟨i, hi⟩ : ∃ i, |(w.x : ℝ) - y.proj i| < r / 2 := by
    rcases hw' with rfl | ⟨-, i, hi⟩
    · exact ⟨false, by simpa [proj_of_y_eq_zero hw.1] using hh⟩
    · exact ⟨i, hi⟩
  refine .inr ⟨h₀, i, ?_⟩
  rw [abs_lt] at hi ⊢
  have hd := abs_lt.mp hw.2
  constructor <;> linarith


open Gustin in
private theorem word_closed (x : Gustin) (k : ℕ) (s : Word)
    (hc : word s ∈ closure (basic x k)) : word s ∈ basic x k := by
  let M := (trunks x).sup fun t ↦ t.toFinset.sup (fun a ↦ a.val)
  have hm {t : List ℕ+} (ht : t ∈ trunks x) {a : ℕ+} (ha : a ∈ t) : a.val ≤ M :=
    (Finset.le_sup (f := fun b : ℕ+ ↦ b.val) (List.mem_toFinset.mpr ha)).trans
      (Finset.le_sup (f := fun t : List ℕ+ ↦ t.toFinset.sup (fun b ↦ b.val)) ht)
  have h : word s ∈ basic (word s) (M + 1) :=
    ⟨s.val, by simp [trunks], [], by simp⟩
  obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hc _ (isOpen_basic _ _) h
  cases w with
  | inr i => cases (show satellite i = word s from hw)
  | inl w =>
    obtain ⟨t, ht, r, hr, h₁⟩ := hw'
    obtain ⟨u, hu, v, hv, h₂⟩ := hw
    have he : u = s.val := by simpa only [trunks, Finset.mem_singleton] using hu
    subst u
    refine ⟨t, ht, ?_⟩
    rcases List.append_eq_append_iff.mp (hr.symm.trans hv) with ⟨a, ha, h'⟩ | ⟨a, ha, h'⟩
    · exact ⟨a, ha, fun b hb ↦ h₁ b (by rw [h']; simp only [List.mem_append, hb, true_or])⟩
    · cases a with
      | nil => exact ⟨[], by simp [ha]⟩
      | cons b bs =>
        exact (Nat.not_succ_le_self _ ((h₂ b (by rw [h']; simp)).trans
          (hm ht (by rw [ha]; simp only [List.mem_append, List.mem_cons, true_or, or_true])))).elim

open Gustin in
/-- The word points plus one satellite have a countable regular neighbourhood base. -/
theorem gustin : LocallyMetrizableSpace Gustin := by
  constructor
  intro x
  have hx := (nhds_basis x).mem_of_mem (i := 0) trivial
  refine ⟨_, hx, metric_countable (to_countable _) x ?_⟩
  intro y _ U hu
  obtain ⟨k, -, hk⟩ := (nhds_basis y).mem_iff.mp hu
  refine ⟨_, (nhds_basis y).mem_of_mem (i := k) trivial, ?_⟩
  rintro (s | i) hz he hc
  · exact hk (word_closed y k s hc)
  · exact (he hz).elim

private theorem sheet_metric [MetrizableSpace Y] {U : Set X} {V : Set Y}
    {f : X → Y} {g : Y → X} (hf : Continuous f) (hg : ContinuousOn g V)
    (h : ∀ x ∈ U, f x ∈ V ∧ g (f x) = x) : MetrizableSpace U := by
  apply projected hf
  · exact fun x hx y hy he ↦ (h x hx).2.symm.trans ((congrArg g he).trans (h y hy).2)
  intro x hx A ha
  have hh := hg _ (h x hx).1
  rw [ContinuousWithinAt, (h x hx).2] at hh
  exact ⟨_, mem_inf_principal.mp (hh ha), fun z hz hn ↦
    (h z hz).2 ▸ hn (h z hz).1⟩

open DoubleOriginPlane in
/-- At each origin keep only the corresponding half-plane. -/
theorem double_origin : LocallyMetrizableSpace DoubleOriginPlane := by
  constructor
  intro x
  rcases eq_origin'_or_eq_pt x with rfl | ⟨z, rfl⟩
  · refine ⟨_, isOpen_lower.mem_nhds origin'_mem_lower,
      sheet_metric continuous_proj continuousOn_ptLower_lowerPlane ?_⟩
    rintro _ (rfl | ⟨z, rfl, hz⟩)
    · exact ⟨.inl rfl, by simp only [ptLower, proj_origin', ↓reduceIte]⟩
    · have hn : z ≠ 0 := fun he ↦ hz.ne (he ▸ rfl)
      exact ⟨.inr hz, by simp only [ptLower, proj_pt, hn, ↓reduceIte]⟩
  by_cases h : z = 0
  · subst z
    refine ⟨_, isOpen_upper.mem_nhds (pt_mem_upper.mpr (.inl rfl)),
      sheet_metric continuous_proj continuousOn_pt_upperPlane ?_⟩
    rintro _ ⟨z, rfl, hz⟩
    exact ⟨hz, rfl⟩
  · refine ⟨_, isOpenEmbedding_away.isOpen_range.mem_nhds
      (show pt z ∈ range away from ⟨⟨z, h⟩, rfl⟩),
      sheet_metric continuous_proj continuousOn_pt_punctured ?_⟩
    rintro _ ⟨w, rfl⟩
    exact ⟨w.property, rfl⟩


private theorem second_insert [FirstCountableTopology X] [SecondCountableTopology Y]
    {f : Y → X} (hf : IsOpenEmbedding f) (x : X) :
    SecondCountableTopology (insert x (range f) : Set X) := by
  let s := insert x (range f)
  obtain ⟨U, hu, hb⟩ := (nhds_basis_opens x).exists_antitone_subbasis
  let B := range U ∪ (fun V ↦ f '' V) '' countableBasis Y
  have hc : B.Countable := (countable_range _).union ((countable_countableBasis _).image _)
  refine IsTopologicalBasis.secondCountableTopology ?_
    (hc.image (fun A ↦ (Subtype.val : s → X) ⁻¹' A))
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ ⟨A, (⟨n, rfl⟩ | ⟨V, hv, rfl⟩), rfl⟩
    · exact (hu n).2.preimage continuous_subtypeVal
    · exact (hf.isOpenMap _ ((isBasis_countableBasis Y).isOpen hv)).preimage continuous_subtypeVal
  intro y t hy ht
  have hm := ht.mem_nhds hy
  rw [nhds_subtype_eq_comap] at hm
  obtain ⟨W, hw, hW⟩ := mem_comap.mp hm
  rcases y with ⟨y, rfl | ⟨z, rfl⟩⟩
  · obtain ⟨n, hn⟩ := hb.mem_iff.mp hw
    exact ⟨_, ⟨U n, .inl ⟨n, rfl⟩, rfl⟩, (hu n).1, (preimage_mono hn).trans hW⟩
  · obtain ⟨V, hv, hz, hV⟩ :=
      (isBasis_countableBasis Y).mem_nhds_iff.mp (hf.continuous.tendsto z hw)
    exact ⟨_, ⟨f '' V, .inr ⟨V, hv, rfl⟩, rfl⟩, ⟨z, hz, rfl⟩,
      (preimage_mono (image_subset_iff.mpr hV)).trans hW⟩

open Niemytzki in
/-- A countable base on the open half-plane and a countable base at a single
boundary point suffice for a metrizable neighbourhood. -/
theorem niemytzki : LocallyMetrizableSpace Niemytzki := by
  constructor
  intro x
  have h := second_insert isOpenEmbedding_ofUpper x
  rw [range_ofUpper] at h
  refine ⟨insert x axisᶜ, ?_, by infer_instance⟩
  by_cases hx : x ∈ axis
  · have he := eq_axisPt hx
    refine mem_of_superset ((isOpen_insert_disc x.toPlane.1 zero_lt_one).mem_nhds (.inl he)) ?_
    rw [← he]
    exact insert_subset_insert fun _ hy ↦ (pos_of_mem_disc hy).ne'
  · exact mem_of_superset (isOpen_compl_axis.mem_nhds hx) (subset_insert _ _)

end TopologyByExample.LocalMore

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.LocalSeparation
section _Consolidated_008

/-!
# Local separation near exceptional points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Filter OnePoint

namespace TopologyByExample.LocallyHausdorffSpace

variable {X : Type*} [TopologicalSpace X]

/-- Deleting one of the two exceptional points gives a Hausdorff neighbourhood. -/
theorem two [T1Space X] (p q : X) (h : ∀ x : X, x ≠ p → x ≠ q → IsOpen ({x} : Set X)) :
    LocallyHausdorffSpace X := by
  have aux (U : Set X) (a : X) (ha : a ∈ U)
      (hu : ∀ x ∈ U, x ≠ a → IsOpen ({x} : Set X)) : T2Space U := by
    have : CompletelyNormalSpace U := by
      apply completelyNormalSpace_of_forall_ne_isOpen_singleton ⟨a, ha⟩
      intro x hx
      have ho := (hu x x.property (fun e ↦ hx (Subtype.ext e))).preimage
        (continuous_subtypeVal (p := (· ∈ U)))
      rwa [show (Subtype.val ⁻¹' {x.val} : Set U) = {x} from
        Set.ext fun _ ↦ Subtype.val_injective.eq_iff] at ho
    infer_instance
  by_cases he : p = q
  · subst q
    have : CompletelyNormalSpace X :=
      completelyNormalSpace_of_forall_ne_isOpen_singleton p fun x hx ↦ h x hx hx
    exact of_t2
  constructor
  intro x
  by_cases hx : x = q
  · subst x
    exact ⟨{p}ᶜ, isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm he),
      aux _ q (Ne.symm he) fun y hy hn ↦ h y hy hn⟩
  exact ⟨{q}ᶜ, isClosed_singleton.isOpen_compl.mem_nhds hx,
    aux _ p he fun y hy hn ↦ h y hn hy⟩

/-- Only the original exceptional point and infinity can fail to be isolated. -/
theorem opc (_ : T1Space X) (_ : AlmostDiscreteSpace X) : LocallyHausdorffSpace (OnePoint X) := by
  obtain ⟨p, _, hp⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  apply two (p : OnePoint X) ∞
  intro x hx hi
  induction x using OnePoint.rec with
  | infty => exact (hi rfl).elim
  | coe x =>
    simpa only [image_singleton] using isOpen_image_coe.mpr (hp x (fun he ↦ hx (by rw [he])))

omit [TopologicalSpace X] in
/-- The exceptional pair consists of the two points at infinity. -/
theorem modified : LocallyHausdorffSpace (ModifiedFort X) := by
  apply two (ModifiedFort.infty false) (ModifiedFort.infty true)
  intro x hx hy
  cases x with
  | coe y => exact ModifiedFort.isOpen_singleton_some y
  | infty b => cases b <;> contradiction

private theorem open_chart [h : LocallyHausdorffSpace X] (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ T2Space U := by
  obtain ⟨s, hs, ht⟩ := h.out x
  exact ⟨interior s, isOpen_interior, mem_interior_iff_mem_nhds.mpr hs,
    (IsEmbedding.inclusion interior_subset).t2Space⟩

private theorem separate {U : Set X} (ho : IsOpen U) [T2Space U] {x y : X}
    (hx : x ∈ U) (hy : y ∈ U) (hn : x ≠ y) : Disjoint (𝓝 x) (𝓝 y) := by
  have h := disjoint_nhds_nhds.mpr (show (⟨x, hx⟩ : U) ≠ ⟨y, hy⟩ from
    fun he ↦ hn (congrArg Subtype.val he))
  rw [← ho.isOpenEmbedding_subtypeVal.map_nhds_eq ⟨x, hx⟩,
    ← ho.isOpenEmbedding_subtypeVal.map_nhds_eq ⟨y, hy⟩]
  exact (disjoint_map Subtype.val_injective).mpr h

/-- A point with only dense neighbourhoods prevents local Hausdorffness. -/
theorem dense [Nontrivial X] {x : X} (hd : ∀ U ∈ 𝓝 x, Dense U) :
    ¬LocallyHausdorffSpace X := by
  intro h
  have := t1 (X := X)
  obtain ⟨U, ho, hx, ht⟩ := open_chart x
  obtain ⟨y, hy, hn⟩ := (hd U (ho.mem_nhds hx)).inter_open_nonempty _
    (isClosed_singleton (x := x)).isOpen_compl (nonempty_compl.mpr (singleton_ne_univ x))
  obtain ⟨V, hv, W, hw, hdis⟩ := Filter.disjoint_iff.mp (separate ho hx hn (Ne.symm hy))
  obtain ⟨z, hz, hz'⟩ := (hd V hv).inter_open_nonempty _ isOpen_interior
    ⟨y, mem_interior_iff_mem_nhds.mpr hw⟩
  exact disjoint_left.mp hdis hz' (interior_subset hz)

/-- All neighbourhoods at infinity are dense. -/
theorem rationals : ¬LocallyHausdorffSpace (OnePoint ℚ) :=
  dense fun _ ↦ OpcRationals.dense_of_mem_nhds_infty

/-- Removing a countable set leaves a dense set of reals. -/
theorem reals : ¬LocallyHausdorffSpace RealsCocountablePoint := by
  have : Nontrivial RealsCocountablePoint := ⟨⟨_, _, RealsCocountablePoint.ofReal_ne_infty 0⟩⟩
  exact dense fun _ ↦ RealsCocountablePoint.dense_of_mem_nhds_infty

open ConvergingSequenceNonHausdorff in
/-- Every neighbourhood of the last point contains a whole non-Hausdorff copy. -/
theorem sequence : ¬LocallyHausdorffSpace (OnePoint (OnePoint SequentialFan × ℕ)) := by
  intro h
  obtain ⟨U, hU, hT⟩ := h.out ∞
  obtain ⟨n, _, hn⟩ := ConvergingSequenceNonHausdorff.hasBasis_nhds_infty.mem_iff.mp hU
  let f : OnePoint SequentialFan → U := fun x ↦ ⟨incl n x, hn (coe_mem_tail.mpr le_rfl)⟩
  have hc : Continuous f := (continuous_incl n).subtype_mk _
  have hi : Function.Injective f := fun _ _ e ↦ incl_injective n (congrArg Subtype.val e)
  have : T2Space (OnePoint SequentialFan) := T2Space.of_injective_continuous hi hc
  exact DomainTheorySeedValues.opcSequentialFan_not_locallyCompactSpace inferInstance

open CofiniteLeftRayOmegaOne in
/-- A countable increasing sequence of infinite ordinals has an upper bound. -/
theorem left : ¬LocallyHausdorffSpace CofiniteLeftRayOmegaOne := by
  intro h
  obtain ⟨a, ha⟩ := exists_forall_nat_lt
  let f (n : ℕ) := Order.succ^[n] a
  have hf : StrictMono f := strictMono_nat_of_lt_succ fun n ↦ by
    simp only [f, Function.iterate_succ_apply']
    exact Order.lt_succ _
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range f)
  obtain ⟨U, ho, hu, ht⟩ := open_chart (show CofiniteLeftRayOmegaOne from b)
  obtain ⟨F, hF, _, hFU⟩ := CofiniteLeftRayOmegaOne.mem_nhds_iff.mp (ho.mem_nhds hu)
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := ((infinite_range_of_injective hf.injective).sdiff hF).nonempty
  have hl : f n < b := (hf n.lt_succ_self).trans_le (hb (mem_range_self _))
  have hn' (m : ℕ) : nat m < f n := (ha m).trans_le (hf.monotone n.zero_le)
  exact not_disjoint_nhds hn' (fun m ↦ (hn' m).trans hl)
    (separate ho (hFU ⟨hl.le, hn⟩) hu hl.ne)

end TopologyByExample.LocallyHausdorffSpace

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.MichaelLocal
section _Consolidated_009

/-!
# Neighbourhoods of rational points on the Michael line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.MichaelLine

/-- The point corresponding to zero has no countable neighbourhood. -/
theorem not_locallyCountable : ¬ LocallyCountableSpace MichaelLine := by
  intro h
  obtain ⟨s, hs, hc⟩ := h.out (toReal.symm 0)
  obtain ⟨t, ht, hts⟩ := (mem_nhds_of_not_irrational (by simp)).mp hs
  obtain ⟨a, b, h0, hab⟩ := mem_nhds_iff_exists_Ioo_subset.mp ht
  have hi : (Set.Ioo a b).Countable := by
    apply (hc.image toReal).mono
    intro x hx
    exact ⟨toReal.symm x, hts (by simpa using hab hx), toReal.apply_symm_apply x⟩
  exact (not_le.mpr (h0.1.trans h0.2)) (Cardinal.Real.Ioo_countable_iff.mp hi)

end TopologyByExample.MichaelLine

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.OverlappingIntervalArcs
section _Consolidated_010

/-!
# Arcs in the overlapping interval topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OverlappingInterval

/-- The Euclidean segment between any two points is an injective path in the coarser topology. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace OverlappingInterval := by
  let : InjectivelyPathConnectedSpace (Icc (-1 : ℝ) 1) := injectivelyPathConnectedSpace_of_convex
      (convex_Icc _ _)
  exact injectivelyPathConnectedSpace_of_continuous_bijective continuous_ofIcc
    toIcc.symm.injective toIcc.symm.surjective

/-- Every nonempty open set is a convex interval in its usual real coordinates. -/
theorem convex_image_of_isOpen {U : Set OverlappingInterval} (hU : IsOpen U) (hn : U.Nonempty) :
    Convex ℝ (toReal '' U) := by
  have hzero : 0 ∈ toReal '' U := ⟨zero, zero_mem_of_isOpen hU hn, rfl⟩
  have hstar : StarConvex ℝ 0 (toReal '' U) := by
    rintro _ ⟨x, hx, rfl⟩ a b ha hb hab
    let t : unitInterval := ⟨b, hb, by linarith⟩
    exact ⟨scale t x, scale_mem hU hx t, by simp [t, smul_eq_mul]⟩
  exact (hstar.ordConnected hzero).convex

/-- Every point in the overlapping interval has a basis of arc-connected open neighborhoods. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    OverlappingInterval := by
  refine ⟨fun x U hU hx ↦ ⟨U, hU, hx, subset_rfl, ?_⟩⟩
  let e := Equiv.Set.image toReal U toReal_injective
  let : InjectivelyPathConnectedSpace (toReal '' U) :=
    injectivelyPathConnectedSpace_of_convex (convex_image_of_isOpen hU ⟨x, hx⟩)
  apply injectivelyPathConnectedSpace_of_continuous_bijective (f
      := e.symm) _ e.symm.injective e.symm.surjective
  have hcoord (z : toReal '' U) : toReal (e.symm z).val = z.val := congrArg Subtype.val
    (e.apply_symm_apply z)
  have hcont : Continuous fun z : toReal '' U ↦ toReal (e.symm z).val := by
    simpa only [hcoord] using (continuous_subtypeVal : Continuous ((↑) : toReal '' U → ℝ))
  exact (continuous_ofIcc.comp (hcont.subtype_mk (fun _ ↦ toReal_mem _))).subtype_mk _

end TopologyByExample.OverlappingInterval

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.RadialMetricArcs
section _Consolidated_011

/-!
# Arc-connected balls for the radial metric

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Complex Metric

namespace TopologyByExample.RadialMetric

/-- A ball with all its points collinear with its centre in the radial metric is arc connected. -/
private theorem injectivelyPathConnectedSpace_ball {c : ℂ} {r : ℝ} (hr : 0 < r)
    (hc : ∀ y, toRad y ∈ ball (toRad c) r → Coll c y) :
    InjectivelyPathConnectedSpace (ball (toRad c) r) := by
  let o : ball (toRad c) r := ⟨toRad c, mem_ball_self hr⟩
  suffices h : ∀ y : ball (toRad c) r, ArcJoined o y from
    ⟨fun x y ↦ (h x).symm.trans (h y)⟩
  rintro ⟨v, hv⟩
  obtain ⟨y, rfl⟩ := toRad.surjective v
  intro h
  have hne : y ≠ c := by rintro rfl; exact h rfl
  have hcol := hc _ hv
  let p := segPath hcol
  have hp (t : unitInterval) : p t ∈ ball (toRad c) r := by
    rw [segPath_apply, Metric.mem_ball, dist_comm, show toRad c = toRad (seg c y 0) by simp [seg],
      dist_seg hcol, zero_sub, abs_neg, abs_of_nonneg t.property.1]
    rw [Metric.mem_ball, dist_comm, dist_eq, rdist_of_coll hcol, norm_sub_rev] at hv
    exact (mul_le_of_le_one_left (norm_nonneg _) t.property.2).trans_lt hv
  let q : Path o ⟨_, hv⟩ :=
    { toFun := fun t ↦ ⟨p t, hp t⟩
      continuous_toFun := p.continuous.subtype_mk _
      source' := Subtype.ext p.source
      target' := Subtype.ext p.target }
  refine ⟨q, fun s t hst ↦ Subtype.ext ?_⟩
  have he : p s = p t := congrArg Subtype.val hst
  have hd : dist (p s) (p t) = 0 := dist_eq_zero.mpr he
  rw [segPath_apply, segPath_apply, dist_seg hcol, mul_eq_zero] at hd
  have hy : ‖y - c‖ ≠ 0 := norm_ne_zero_iff.mpr (sub_ne_zero.mpr hne)
  exact sub_eq_zero.mp (abs_eq_zero.mp (hd.resolve_right hy))

/-- Small balls give an arc-connected neighbourhood basis for the radial metric. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace RadialMetric
    := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨c, rfl⟩ := toRad.surjective x
  obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp (hU.mem_nhds hx)
  by_cases hc : c = 0
  · subst c
    exact ⟨_, isOpen_ball, mem_ball_self hε, hsub,
      injectivelyPathConnectedSpace_ball hε (fun y _ ↦ coll_zero_left y)⟩
  · let r := min ε ‖c‖
    have hr : 0 < r := lt_min hε (norm_pos_iff.mpr hc)
    refine ⟨_, isOpen_ball, mem_ball_self hr, (ball_subset_ball (min_le_left _ _)).trans hsub,
      injectivelyPathConnectedSpace_ball hr ?_⟩
    intro y hy
    by_contra hn
    rw [mem_ball, dist_comm, dist_eq, rdist_of_not_coll hn] at hy
    exact (not_lt_of_ge ((min_le_right ε ‖c‖).trans (le_add_of_nonneg_right (norm_nonneg y)))) hy

end TopologyByExample.RadialMetric

end
end _Consolidated_011

-- Source: TopologyByExample.Theorems.SpecializingArcEndpoints
section _Consolidated_012

/-!
# Changing the endpoints of arcs by specialization

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

private theorem continuous_update_of_specializes {A B : Type*} [TopologicalSpace A] [T1Space A]
    [DecidableEq A] [TopologicalSpace B] {f : A → B} (hf : Continuous f) {a : A} {b : B}
    (hab : f a ⤳ b) : Continuous (Function.update f a b) := by
  apply continuous_iff_continuousAt.mpr
  intro t
  by_cases he : t = a
  · subst t
    exact continuousAt_update_same.mpr ((hf.tendsto a).mono_left nhdsWithin_le_nhds
      |>.mono_right hab)
  · exact (continuousAt_update_of_ne he).mpr hf.continuousAt

/-- An injective interval map remains an arc when each endpoint is changed to a
specialization outside the image and the two new endpoints are distinct. -/
theorem arcJoined_of_specializing_endpoints {X : Type*} [TopologicalSpace X]
    {x y : X} {f : unitInterval → X} (hf : Continuous f) (hi : Function.Injective f)
    (hx : f 0 ⤳ x) (hy : f 1 ⤳ y) (hfx : ∀ t, f t ≠ x) (hfy : ∀ t, f t ≠ y) : ArcJoined x y := by
  intro hxy
  let g := Function.update f 0 x
  have hg := continuous_update_of_specializes hf hx
  have hgy : g 1 ⤳ y := by simpa [g] using hy
  let p : Path x y :=
    { toFun := Function.update g 1 y
      continuous_toFun := continuous_update_of_specializes hg hgy
      source' := by simp only [ne_eq, zero_ne_one, not_false_eq_true, Function.update_of_ne,
          Function.update_self, g]
      target' := by simp only [Function.update_self] }
  have hform (t : unitInterval) : p t = if t = 1 then y else if t = 0 then x else f t := by
    simp only [p, g, Path.coe_mk_mk, Function.update_apply]
  refine ⟨p, fun a b hab ↦ ?_⟩
  rw [hform, hform] at hab
  split_ifs at hab <;> grind

namespace InterlockingInterval

/-- Every open subspace of the interlocking interval is arc connected. -/
theorem injectivelyPathConnectedSpace_open {U : Set InterlockingInterval} (hU : IsOpen U) :
    InjectivelyPathConnectedSpace U := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨m, hm, hx⟩ := exists_Ioo_subset (U := nhdsKer {x.val}) isOpen_nhdsKer
    (subset_nhdsKer (mem_singleton _))
  obtain ⟨n, hn, hy⟩ := exists_Ioo_subset (U := nhdsKer {y.val}) isOpen_nhdsKer
    (subset_nhdsKer (mem_singleton _))
  let d := min (min (1 : ℝ) (min (toReal x) (toReal y))) (min (m : ℝ)⁻¹ (n : ℝ)⁻¹)
  have hd : 0 < d := lt_min (lt_min one_pos (lt_min (toReal_pos _) (toReal_pos _)))
    (lt_min (inv_pos.mpr (by exact_mod_cast hm)) (inv_pos.mpr (by exact_mod_cast hn)))
  let r (t : unitInterval) := d * (1 + t.val) / 4
  have hr (t) : 0 < r t ∧ r t < d := by
    have ht := t.property
    dsimp only [r]
    constructor <;> nlinarith [mul_nonneg hd.le ht.1, mul_le_mul_of_nonneg_left ht.2 hd.le]
  have hd1 : d ≤ 1 := (min_le_left _ _).trans (min_le_left _ _)
  let f (t : unitInterval) := mk (r t) 0 (by simpa only [CharP.cast_eq_zero] using (hr t).1)
    (by simpa only [CharP.cast_eq_zero, zero_add] using (hr t).2.trans_le hd1)
  have hfx (t) : f t ⤳ x.val := mem_nhdsKer_singleton.mp
    (hx _ ((hr t).2.trans_le ((min_le_right _ _).trans (min_le_left _ _))))
  have hfy (t) : f t ⤳ y.val := mem_nhdsKer_singleton.mp
    (hy _ ((hr t).2.trans_le ((min_le_right _ _).trans (min_le_right _ _))))
  let g (t : unitInterval) : U := ⟨f t, (hfx t).mem_open hU x.property⟩
  have hc : Continuous f := by
    apply continuous_generateFrom_iff.mpr
    rintro _ ⟨k, hk, rfl⟩
    have he : f ⁻¹' S k = {t | r t < (k : ℝ)⁻¹} := by
      ext t
      change (r t < (k : ℝ)⁻¹ ∨ (k : ℝ) < r t ∧ r t < (k : ℝ) + 1) ↔ _
      have hk1 : (1 : ℝ) ≤ k := by exact_mod_cast hk
      have hrt := (hr t).2.trans_le hd1
      simp only [not_lt_of_ge (hrt.le.trans hk1), false_and, or_false, mem_ofPred_eq]
    rw [he]
    apply isOpen_lt _ continuous_const
    dsimp only [r]
    fun_prop
  have hi : Function.Injective g := by
    intro s t h
    have he : r s = r t := congrArg (fun a : U ↦ toReal a.val) h
    apply Subtype.ext
    dsimp only [r] at he
    nlinarith [mul_left_cancel₀ hd.ne' (show d * (1 + s.val) = d * (1 + t.val) by linarith)]
  apply arcJoined_of_specializing_endpoints (f := g) (hc.subtype_mk _) hi
    (IsInducing.subtypeVal.specializes_iff.mp (hfx 0))
    (IsInducing.subtypeVal.specializes_iff.mp (hfy 1))
  · intro t he
    have he' : r t = toReal x := congrArg (fun a : U ↦ toReal a.val) he
    have hdx : d ≤ toReal x := (min_le_left _ _).trans ((min_le_right _ _).trans (min_le_left _ _))
    exact ((hr t).2.trans_le hdx).ne he'
  · intro t he
    have he' : r t = toReal y := congrArg (fun a : U ↦ toReal a.val) he
    have hdy : d ≤ toReal y := (min_le_left _ _).trans ((min_le_right _ _).trans (min_le_right _ _))
    exact ((hr t).2.trans_le hdy).ne he'

/-- The interlocking interval is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    InterlockingInterval :=
  ⟨fun _ U hU hx ↦ ⟨U, hU, hx, Subset.rfl, injectivelyPathConnectedSpace_open hU⟩⟩

/-- The interlocking interval is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace InterlockingInterval :=
  (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.univ _)).mp
      (injectivelyPathConnectedSpace_open isOpen_univ)

end InterlockingInterval

namespace NestedIntervalContinuum

/-- Every open subspace of the continuum-sized nested interval topology is arc connected. -/
theorem injectivelyPathConnectedSpace_open {U : Set Space}
    (hU : IsOpen U) : InjectivelyPathConnectedSpace U := by
  refine ⟨fun x y ↦ ?_⟩
  let e := WithTopology.equiv ℝ ⊤
  let c := max (e x.val.2) (e y.val.2) + 1
  let f (t : unitInterval) : Space := (WithUpper.toUpper (OrderDual.toDual 0), e.symm (c + t.val))
  have hs (t : unitInterval) (z : Space) : f t ⤳ z := by
    have hz : z.1 ≤ WithUpper.toUpper (OrderDual.toDual 0) := Nat.zero_le _
    apply Specializes.prod (Topology.IsUpper.specializes_iff.mpr hz)
    apply specializes_iff_forall_open.mpr
    intro A hA hz
    rcases (IndiscreteTopology.isOpen_iff A).mp hA with rfl | rfl
    · exact hz.elim
    · trivial
  let g (t : unitInterval) : U := ⟨f t, (hs t x).mem_open hU x.property⟩
  have hf : Continuous f := continuous_const.prodMk continuous_of_indiscreteTopology
  have hcoord (t : unitInterval) : e (g t).val.2 = c + t.val := e.apply_symm_apply _
  have hi : Function.Injective g := by
    intro s t h
    exact Subtype.ext (add_left_cancel ((hcoord s).symm.trans
      ((congrArg (fun a : U ↦ e a.val.2) h).trans (hcoord t))))
  apply arcJoined_of_specializing_endpoints (f := g) (hf.subtype_mk _) hi
    (IsInducing.subtypeVal.specializes_iff.mp (hs 0 x))
    (IsInducing.subtypeVal.specializes_iff.mp (hs 1 y))
  · intro t he
    have h := congrArg (fun a : U ↦ e a.val.2) he
    change e (g t).val.2 = e x.val.2 at h
    rw [hcoord] at h
    dsimp only [c] at h
    linarith [le_max_left (e x.val.2) (e y.val.2), t.property.1]
  · intro t he
    have h := congrArg (fun a : U ↦ e a.val.2) he
    change e (g t).val.2 = e y.val.2 at h
    rw [hcoord] at h
    dsimp only [c] at h
    linarith [le_max_right (e x.val.2) (e y.val.2), t.property.1]

/-- The continuum-sized nested interval topology is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace Space :=
  ⟨fun _ U hU hx ↦ ⟨U, hU, hx, Subset.rfl, injectivelyPathConnectedSpace_open hU⟩⟩

/-- The continuum-sized nested interval topology is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace Space :=
  (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.univ _)).mp
      (injectivelyPathConnectedSpace_open isOpen_univ)

end NestedIntervalContinuum

end TopologyByExample

end
end _Consolidated_012

-- Source: TopologyByExample.Theorems.SquareConeArcs
section _Consolidated_013

/-!
# Arcs in the Alexandroff square and the cone over the lexicographic square

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology OnePoint

namespace TopologyByExample

private theorem arcJoined_unit (s t : unitInterval) : ArcJoined s t :=
  injectivelyPathConnectedSpace_unitInterval.exists_injective_path s t

/-- Vertical arcs and the diagonal join the points of the Alexandroff square. -/
theorem AlexandroffSquare.injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace
    AlexandroffSquare := by
  have hv (p : AlexandroffSquare) : ArcJoined p (mk (fst p) (fst p)) :=
    (arcJoined_unit (snd p) (fst p)).map (continuous_vertical _)
      (isClosedEmbedding_vertical _).injective
  refine ⟨fun p q ↦ ((hv p).trans ?_).trans (hv q).symm⟩
  exact (arcJoined_unit (fst p) (fst q)).map continuous_diagonal
    isClosedEmbedding_diagonal.injective

namespace ConeLexicographicSquare

/-- Each ordinary point is joined to the apex by an arc parameterised by height. -/
private theorem arcJoined_infty (p : ConeLexicographicSquare) :
    ArcJoined p (∞ : ConeLexicographicSquare) := by
  induction p using OnePoint.rec with
  | infty => exact fun h ↦ (h rfl).elim
  | coe p =>
    let f (s : unitInterval) := ray p.1 (homeomorphUnitInterval.symm s)
    have hf : Continuous f := (continuous_ray _).comp homeomorphUnitInterval.symm.continuous
    have hi : Function.Injective f := fun s t he ↦ by
      simpa only [height_ray, Homeomorph.apply_symm_apply, f] using congrArg height he
    have h := (arcJoined_unit p.2.val 1).map hf hi
    simp only [f, homeomorphUnitInterval_symm_coe, homeomorphUnitInterval_symm_one] at h
    exact h

/-- Joining the rays at their common apex makes the cone arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace ConeLexicographicSquare :=
  ⟨fun p q ↦ (arcJoined_infty p).trans (arcJoined_infty q).symm⟩

end ConeLexicographicSquare

end TopologyByExample

end
end _Consolidated_013

-- Source: TopologyByExample.Theorems.UltraconnectedArcProduct
section _Consolidated_014

/-!
# Arcs in products with an ultraconnected factor

An ultraconnected coordinate can label the two halves of an excursion along an arc.
The two endpoint labels have a common specialization, which supplies continuity
at the turnaround point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private noncomputable def specializationStep {x z : X} (h : x ⤳ z) : Path x z where
  toFun := Set.piecewise {1} (fun _ ↦ z) (fun _ ↦ x)
  continuous_toFun := isClosed_singleton.continuous_piecewise_of_specializes
    continuous_const continuous_const fun _ ↦ h
  source' := by simp only [mem_singleton_iff, zero_ne_one, not_false_eq_true,
      piecewise_eq_of_notMem]
  target' := by simp only [mem_singleton_iff, piecewise_eq_of_mem]

/-- An ultraconnected space times a nontrivial arc-connected space is arc connected. -/
theorem injectivelyPathConnectedSpace_ultraconnected_prod [UltraconnectedSpace X]
    [InjectivelyPathConnectedSpace Y] [Nontrivial Y] : InjectivelyPathConnectedSpace (X × Y) := by
  refine ⟨fun ⟨x, i⟩ ⟨y, j⟩ hxy ↦ ?_⟩
  by_cases hij : i = j
  · subst j
    have hne : x ≠ y := fun h ↦ hxy (Prod.ext h rfl)
    obtain ⟨z, hx, hy⟩ := UltraconnectedSpace.exists_specializes x y
    obtain ⟨w, hw⟩ := exists_ne i
    obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path i w hw.symm
    let a := (specializationStep hx).prod p
    let b := (specializationStep hy).symm.prod p.symm
    have ha : Function.Injective a := fun _ _ h ↦ hp (congrArg Prod.snd h)
    have hb : Function.Injective b := fun _ _ h ↦
      (hp.comp unitInterval.symm_bijective.injective) (congrArg Prod.snd h)
    refine ⟨a.trans b, injective_path_trans a b ha hb ?_⟩
    intro s t h
    by_cases hs : s = 1
    · subst s
      exact ⟨rfl, hb (h.symm.trans (a.target.trans b.source.symm))⟩
    by_cases ht : t = 0
    · subst t
      exact ⟨ha (h.trans (b.source.trans a.target.symm)), rfl⟩
    have he := congrArg Prod.fst h
    exact (hne (by simpa [a, b, specializationStep, unitInterval.symm_eq_one, hs, ht]
      using he)).elim
  · obtain ⟨p⟩ := PathPreconnectedSpace.joined x y
    obtain ⟨q, hq⟩ := InjectivelyPathConnectedSpace.exists_injective_path i j hij
    exact ⟨p.prod q, fun _ _ h ↦ hq (congrArg Prod.snd h)⟩

/-- A nontrivial arc-connected space times an ultraconnected space is arc connected. -/
theorem injectivelyPathConnectedSpace_prod_ultraconnected [UltraconnectedSpace X]
    [InjectivelyPathConnectedSpace Y] [Nontrivial Y] : InjectivelyPathConnectedSpace (Y × X) :=
  (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.prodComm Y X)).mpr
    injectivelyPathConnectedSpace_ultraconnected_prod

/-- An ultraconnected space times an arc-connected space that is not totally path
disconnected is arc connected. -/
theorem injectivelyPathConnectedSpace_ultraconnected_prod_of_not_totallyPathDisconnected
    [UltraconnectedSpace X] [InjectivelyPathConnectedSpace Y]
    (hY : ¬TotallyPathDisconnectedSpace Y) : InjectivelyPathConnectedSpace (X × Y) := by
  rcases subsingleton_or_nontrivial Y with h | h
  · let := h
    exact (hY inferInstance).elim
  · let := h
    exact injectivelyPathConnectedSpace_ultraconnected_prod

/-- An arc-connected space that is not totally path disconnected times an ultraconnected
space is arc connected. -/
theorem injectivelyPathConnectedSpace_prod_ultraconnected_of_not_totallyPathDisconnected
    [UltraconnectedSpace X] [InjectivelyPathConnectedSpace Y]
    (hY : ¬TotallyPathDisconnectedSpace Y) : InjectivelyPathConnectedSpace (Y × X) :=
  (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.prodComm Y X)).mpr
    (injectivelyPathConnectedSpace_ultraconnected_prod_of_not_totallyPathDisconnected hY)

end TopologyByExample

end
end _Consolidated_014

-- Source: TopologyByExample.Theorems.UniformConeHereditarilyLindelofAndArcs
section _Consolidated_015

/-!
# Embedded-arc connectedness and hereditary Lindelöfness of uniform-height cones

The uniform-height cone `UniformCone X` is connected by embedded arcs if and only if `X` is `T₁`,
and is hereditarily Lindelöf if and only if `X` is hereditarily Lindelöf.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SatW1

section HereditarilyLindelof

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The product of a hereditarily Lindelöf space with a second countable space is hereditarily
Lindelöf. -/
theorem hereditarilyLindelofSpace_prod_of_secondCountable
    [HereditarilyLindelofSpace X] [SecondCountableTopology Y] :
    HereditarilyLindelofSpace (X × Y) := by
  refine ⟨fun s _ ↦ isLindelof_of_countable_subcover fun {ι} U hUo hU ↦ ?_⟩
  obtain ⟨ℬ, hℬc, -, hℬb⟩ := exists_countable_basis Y
  let A : Set Y → ι → Set X := fun B i ↦ ⋃ (V : Set X) (_ : IsOpen V) (_ : V ×ˢ B ⊆ U i), V
  have hAo : ∀ B i, IsOpen (A B i) := fun B i ↦
    isOpen_iUnion fun V ↦ isOpen_iUnion fun hV ↦ isOpen_iUnion fun _ ↦ hV
  have hcov : ∀ B ∈ ℬ, ∃ t : Set ι, t.Countable ∧ ⋃ i, A B i ⊆ ⋃ i ∈ t, A B i := fun B _ ↦
    (HereditarilyLindelofSpace.isHereditarilyLindelof_univ (⋃ i, A B i)
      (subset_univ _)).elim_countable_subcover (A B) (hAo B) subset_rfl
  choose t htc ht using hcov
  refine ⟨⋃ (B : Set Y) (hB : B ∈ ℬ), t B hB,
    hℬc.biUnion fun B hB ↦ htc B hB, fun ⟨x, y⟩ hxy ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hU hxy)
  obtain ⟨V, W, hVo, hWo, hxV, hyW, hVW⟩ := isOpen_prod_iff.mp (hUo i) x y hi
  obtain ⟨B, hBℬ, hyB, hBW⟩ := hℬb.mem_nhds_iff.mp (hWo.mem_nhds hyW)
  have hxA : x ∈ ⋃ j, A B j := mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨V, mem_iUnion.mpr ⟨hVo,
    mem_iUnion.mpr ⟨(prod_mono Subset.rfl hBW).trans hVW, hxV⟩⟩⟩⟩
  obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (ht B hBℬ hxA)
  obtain ⟨V', hV'⟩ := mem_iUnion.mp hxj
  obtain ⟨-, hV'⟩ := mem_iUnion.mp hV'
  obtain ⟨hV'sub, hxV'⟩ := mem_iUnion.mp hV'
  exact mem_iUnion₂.mpr ⟨j, mem_iUnion₂.mpr ⟨B, hBℬ, hj⟩, hV'sub ⟨hxV', hyB⟩⟩

/-- The uniform-height cone is hereditarily Lindelöf if and only if its base is. -/
theorem uniformCone_hereditarilyLindelofSpace_iff :
    HereditarilyLindelofSpace (UniformCone X) ↔ HereditarilyLindelofSpace X := by
  constructor
  · intro _
    refine ⟨fun s _ ↦ ?_⟩
    rw [UniformCone.isEmbedding_base.isInducing.isLindelof_iff]
    exact HereditarilyLindelofSpace.isHereditarilyLindelof_univ (UniformCone.base '' s)
      (subset_univ _)
  · intro _
    have hprod : HereditarilyLindelofSpace (X × ConeHeight) :=
      hereditarilyLindelofSpace_prod_of_secondCountable
    refine ⟨fun s _ ↦ ?_⟩
    have hof : IsLindelof (UniformCone.of '' (UniformCone.of ⁻¹' s)) :=
      (hprod.isHereditarilyLindelof_univ (UniformCone.of ⁻¹' s) (subset_univ _)).image
        UniformCone.continuous_of
    by_cases ha : UniformCone.apex ∈ s
    · have hseq : s = insert UniformCone.apex (UniformCone.of '' (UniformCone.of ⁻¹' s)) := by
        ext z
        cases z with
        | none =>
          change UniformCone.apex ∈ s ↔
            UniformCone.apex ∈ insert UniformCone.apex (UniformCone.of '' (UniformCone.of ⁻¹' s))
          simp only [ha, mem_insert_iff, mem_image, mem_preimage, Prod.exists, Subtype.exists,
              mem_Ioc, true_or]
        | some p =>
          change UniformCone.of p ∈ s ↔
            UniformCone.of p ∈ insert UniformCone.apex (UniformCone.of '' (UniformCone.of ⁻¹' s))
          simp only [mem_insert_iff, UniformCone.of_ne_apex, mem_image, mem_preimage,
              UniformCone.of_injective.eq_iff, exists_eq_right, false_or]
      rw [hseq]
      exact hof.insert UniformCone.apex
    · have hseq : s = UniformCone.of '' (UniformCone.of ⁻¹' s) := by
        ext z
        cases z with
        | none =>
          change UniformCone.apex ∈ s ↔
            UniformCone.apex ∈ UniformCone.of '' (UniformCone.of ⁻¹' s)
          simp only [ha, mem_image, mem_preimage, UniformCone.of_ne_apex, and_false, exists_false]
        | some p =>
          change UniformCone.of p ∈ s ↔
            UniformCone.of p ∈ UniformCone.of '' (UniformCone.of ⁻¹' s)
          simp only [mem_image, mem_preimage, UniformCone.of_injective.eq_iff, exists_eq_right]
      rw [hseq]
      exact hof

end HereditarilyLindelof

section EmbeddedArcs

open UniformCone

variable {X : Type*} [TopologicalSpace X]

private theorem isEmbedding_of_continuous_leftInv {Y : Type*} [TopologicalSpace Y]
    {f : unitInterval → Y} (hf : Continuous f) (g : Y → ℝ) (hg : Continuous g)
    (hfg : ∀ t : unitInterval, g (f t) = t.val) : IsEmbedding f := by
  refine ⟨⟨le_antisymm hf.le_induced ?_⟩,
    fun a b hab ↦ Subtype.ext (by rw [← hfg a, ← hfg b, hab])⟩
  have hcomp : g ∘ f = Subtype.val := funext hfg
  calc TopologicalSpace.induced f (inferInstance : TopologicalSpace Y)
      ≤ TopologicalSpace.induced f
          (TopologicalSpace.induced g (inferInstance : TopologicalSpace ℝ)) :=
        induced_mono hg.le_induced
    _ = TopologicalSpace.induced (g ∘ f) (inferInstance : TopologicalSpace ℝ) := induced_compose ..
    _ = TopologicalSpace.induced Subtype.val (inferInstance : TopologicalSpace ℝ) := by rw [hcomp]
    _ = (inferInstance : TopologicalSpace unitInterval) := rfl

/-- An embedded arc from the apex to any positive-height point. -/
private theorem exists_embedded_arc_apex_of (p : X × ConeHeight) :
    ∃ γ : Path (apex : UniformCone X) (of p), IsEmbedding γ := by
  let h : unitInterval → unitInterval := fun s ↦
    ⟨s.val * p.2.val, mul_nonneg s.property.1 p.2.property.1.le,
      by nlinarith [s.property.1, s.property.2, p.2.property.1, p.2.property.2]⟩
  have hh : Continuous h := (continuous_subtypeVal.mul continuous_const).subtype_mk _
  let γ : Path (apex : UniformCone X) (of p) :=
    { toFun := fun s ↦ radial p.1 (h s)
      continuous_toFun := (continuous_radial p.1).comp hh
      source' := by simp only [radial, Icc.coe_zero, zero_mul, lt_self_iff_false, ↓reduceDIte, h]
      target' := by simp [h, radial, p.2.property.1] }
  refine ⟨γ, isEmbedding_of_continuous_leftInv γ.continuous (fun z ↦ height z / p.2.val)
    (continuous_height.div_const _) fun s ↦ ?_⟩
  change height (radial p.1 (h s)) / p.2.val = s.val
  rw [height_radial]
  exact mul_div_cancel_right₀ s.val p.2.property.1.ne'

/-- An embedded arc between two distinct points on the same spine. -/
private theorem exists_embedded_arc_same_spine (x : X) (t₁ t₂ : ConeHeight) (hne : t₁ ≠ t₂) :
    ∃ γ : Path (of (x, t₁)) (of (x, t₂)), IsEmbedding γ := by
  have hne' : t₁.val ≠ t₂.val := fun h ↦ hne (Subtype.ext h)
  let h : unitInterval → unitInterval := fun s ↦
    ⟨(1 - s.val) * t₁.val + s.val * t₂.val,
      add_nonneg (mul_nonneg (sub_nonneg.mpr s.property.2) t₁.property.1.le)
        (mul_nonneg s.property.1 t₂.property.1.le),
      by
        calc (1 - s.val) * t₁.val + s.val * t₂.val
            ≤ (1 - s.val) * 1 + s.val * 1 :=
              add_le_add (mul_le_mul_of_nonneg_left t₁.property.2 (sub_nonneg.mpr s.property.2))
                (mul_le_mul_of_nonneg_left t₂.property.2 s.property.1)
          _ = 1 := by ring⟩
  have hh : Continuous h :=
    (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
      (continuous_subtypeVal.mul continuous_const)).subtype_mk _
  let γ : Path (of (x, t₁)) (of (x, t₂)) :=
    { toFun := fun s ↦ radial x (h s)
      continuous_toFun := (continuous_radial x).comp hh
      source' := by simp only [radial, Icc.coe_zero, sub_zero, one_mul, zero_mul, add_zero,
          t₁.property.1, ↓reduceDIte, Subtype.coe_eta, h]
      target' := by simp [h, radial, t₂.property.1] }
  refine ⟨γ, isEmbedding_of_continuous_leftInv γ.continuous
    (fun z ↦ (height z - t₁.val) / (t₂.val - t₁.val))
    ((continuous_height.sub continuous_const).div_const _) fun s ↦ ?_⟩
  change (height (radial x (h s)) - t₁.val) / (t₂.val - t₁.val) = s.val
  rw [height_radial]
  have hsub : t₂.val - t₁.val ≠ 0 := sub_ne_zero.mpr hne'.symm
  dsimp only [h]
  field_simp
  ring

/-- An embedded arc through the apex joining two points on distinct spines in a `T₁` base. -/
private theorem exists_embedded_arc_diff_spine [T1Space X]
    (x₁ x₂ : X) (hx : x₁ ≠ x₂) (t₁ t₂ : ConeHeight) :
    ∃ γ : Path (of (x₁, t₁)) (of (x₂, t₂)), IsEmbedding γ := by
  let h₁ : unitInterval → unitInterval := fun s ↦
    ⟨max 0 ((1 - 2 * s.val) * t₁.val), le_max_left _ _,
      max_le zero_le_one (by
        have hs := s.property.1
        have ht := t₁.property.1.le
        have ht1 := t₁.property.2
        nlinarith)⟩
  let h₂ : unitInterval → unitInterval := fun s ↦
    ⟨max 0 ((2 * s.val - 1) * t₂.val), le_max_left _ _,
      max_le zero_le_one (by
        have hs := s.property.2
        have ht := t₂.property.1.le
        have ht1 := t₂.property.2
        nlinarith)⟩
  have hh₁ : Continuous h₁ :=
    (continuous_const.max
      ((continuous_const.sub (continuous_const.mul continuous_subtypeVal)).mul
        continuous_const)).subtype_mk _
  have hh₂ : Continuous h₂ :=
    (continuous_const.max
      (((continuous_const.mul continuous_subtypeVal).sub continuous_const).mul
        continuous_const)).subtype_mk _
  let f : unitInterval → UniformCone X := fun s ↦
    if s.val ≤ 1 / 2 then radial x₁ (h₁ s) else radial x₂ (h₂ s)
  have hf_cont : Continuous f := by
    refine Continuous.if_le ((continuous_radial x₁).comp hh₁) ((continuous_radial x₂).comp hh₂)
      continuous_subtypeVal continuous_const fun s hs ↦ ?_
    have h1 : h₁ s = 0 := Subtype.ext (by simp [h₁, hs])
    have h2 : h₂ s = 0 := Subtype.ext (by simp [h₂, hs])
    rw [h1, h2, radial_zero, radial_zero]
  have hf_lt : ∀ {s : unitInterval} (hs : s.val < 1 / 2),
      f s = of (x₁, ⟨(1 - 2 * s.val) * t₁.val, mul_pos (by linarith) t₁.property.1, by
        have := s.property.1; have := t₁.property.1; have := t₁.property.2; nlinarith⟩) := by
    intro s hs
    have hpos : 0 < (1 - 2 * s.val) * t₁.val := mul_pos (by linarith) t₁.property.1
    simp only [f, hs.le, ↓reduceIte, radial, h₁, max_eq_right hpos.le, hpos, ↓reduceDIte]
  have hf_eq : ∀ {s : unitInterval}, s.val = 1 / 2 → f s = apex := by
    intro s hs
    have h1 : h₁ s = 0 := Subtype.ext (by simp [h₁, hs])
    simp only [f, hs.le, ↓reduceIte, h1, radial_zero]
  have hf_gt : ∀ {s : unitInterval} (hs : 1 / 2 < s.val),
      f s = of (x₂, ⟨(2 * s.val - 1) * t₂.val, mul_pos (by linarith) t₂.property.1, by
        have := s.property.2; have := t₂.property.1; have := t₂.property.2; nlinarith⟩) := by
    intro s hs
    have hpos : 0 < (2 * s.val - 1) * t₂.val := mul_pos (by linarith) t₂.property.1
    simp only [f, not_le.mpr hs, ↓reduceIte, radial, h₂, max_eq_right hpos.le, hpos, ↓reduceDIte]
  have hf_inj : Function.Injective f := by
    intro a b hab
    rcases lt_trichotomy a.val (1 / 2) with ha | ha | ha <;>
    rcases lt_trichotomy b.val (1 / 2) with hb | hb | hb
    · rw [hf_lt ha, hf_lt hb] at hab
      have hval := congrArg (fun p : X × ConeHeight ↦ p.2.val) (of_injective hab)
      dsimp only at hval
      exact Subtype.ext (by
        have h1 : 1 - 2 * a.val = 1 - 2 * b.val := mul_right_cancel₀ t₁.property.1.ne' hval
        linarith)
    · rw [hf_lt ha, hf_eq hb] at hab
      exact False.elim (of_ne_apex _ hab)
    · rw [hf_lt ha, hf_gt hb] at hab
      exact False.elim (hx (congrArg Prod.fst (of_injective hab)))
    · rw [hf_eq ha, hf_lt hb] at hab
      exact False.elim (of_ne_apex _ hab.symm)
    · exact Subtype.ext (ha.trans hb.symm)
    · rw [hf_eq ha, hf_gt hb] at hab
      exact False.elim (of_ne_apex _ hab.symm)
    · rw [hf_gt ha, hf_lt hb] at hab
      exact False.elim (hx (congrArg Prod.fst (of_injective hab)).symm)
    · rw [hf_gt ha, hf_eq hb] at hab
      exact False.elim (of_ne_apex _ hab)
    · rw [hf_gt ha, hf_gt hb] at hab
      have hval := congrArg (fun p : X × ConeHeight ↦ p.2.val) (of_injective hab)
      dsimp only at hval
      exact Subtype.ext (by
        have h1 : 2 * a.val - 1 = 2 * b.val - 1 := mul_right_cancel₀ t₂.property.1.ne' hval
        linarith)
  have hf_ind : IsInducing f := by
    rw [isInducing_iff_nhds]
    intro s
    refine le_antisymm hf_cont.continuousAt.tendsto.le_comap ?_
    intro U hU
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hU
    rw [Filter.mem_comap]
    rcases lt_trichotomy s.val (1 / 2) with hs | hs | hs
    · let c := (1 - 2 * s.val) * t₁.val
      let W : Set (X × ConeHeight) :=
        {x₂}ᶜ ×ˢ {h : ConeHeight | |h.val - c| < 2 * ε * t₁.val}
      have hWo : IsOpen W := isClosed_singleton.isOpen_compl.prod
        (isOpen_lt ((continuous_subtypeVal.sub continuous_const).abs) continuous_const)
      refine ⟨of '' W, (isOpen_image_of hWo).mem_nhds ?_, fun r hr ↦ hball ?_⟩
      · rw [hf_lt hs]
        exact mem_image_of_mem of ⟨hx, by
          change |c - c| < 2 * ε * t₁.val
          rw [sub_self, abs_zero]
          have := t₁.property.1
          positivity⟩
      · obtain ⟨p, ⟨hpx, hph⟩, hpf⟩ := hr
        rcases lt_trichotomy r.val (1 / 2) with hr' | hr' | hr'
        · rw [hf_lt hr'] at hpf
          have hpeq := of_injective hpf
          subst hpeq
          change |(1 - 2 * r.val) * t₁.val - (1 - 2 * s.val) * t₁.val| < 2 * ε * t₁.val at hph
          rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
          have hrew : (1 - 2 * r.val) * t₁.val - (1 - 2 * s.val) * t₁.val =
              -(2 * t₁.val) * (r.val - s.val) := by ring
          rw [hrew, abs_mul, abs_neg, abs_of_pos (by linarith [t₁.property.1])] at hph
          nlinarith [t₁.property.1]
        · rw [hf_eq hr'] at hpf
          exact False.elim (of_ne_apex p hpf)
        · rw [hf_gt hr'] at hpf
          exact False.elim (hpx (congrArg Prod.fst (of_injective hpf)))
    · let δ := min (2 * ε * t₁.val) (2 * ε * t₂.val)
      have hδ : 0 < δ := lt_min (by have := t₁.property.1; positivity)
        (by have := t₂.property.1; positivity)
      refine ⟨{z : UniformCone X | height z < δ}, ?_, fun r hr ↦ hball ?_⟩
      · rw [hf_eq hs]
        exact strip_mem_nhds hδ
      · rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hs]
        change height (f r) < δ at hr
        rcases lt_trichotomy r.val (1 / 2) with hr' | hr' | hr'
        · rw [hf_lt hr', height_of] at hr
          have hlt : (1 - 2 * r.val) * t₁.val < 2 * ε * t₁.val := hr.trans_le (min_le_left _ _)
          have h1 : 1 - 2 * r.val < 2 * ε := by nlinarith [t₁.property.1]
          rw [abs_of_neg (by linarith)]
          linarith
        · rw [hr', sub_self, abs_zero]
          exact hε
        · rw [hf_gt hr', height_of] at hr
          have hlt : (2 * r.val - 1) * t₂.val < 2 * ε * t₂.val := hr.trans_le (min_le_right _ _)
          have h1 : 2 * r.val - 1 < 2 * ε := by nlinarith [t₂.property.1]
          rw [abs_of_pos (by linarith)]
          linarith
    · let c := (2 * s.val - 1) * t₂.val
      let W : Set (X × ConeHeight) :=
        {x₁}ᶜ ×ˢ {h : ConeHeight | |h.val - c| < 2 * ε * t₂.val}
      have hWo : IsOpen W := isClosed_singleton.isOpen_compl.prod
        (isOpen_lt ((continuous_subtypeVal.sub continuous_const).abs) continuous_const)
      refine ⟨of '' W, (isOpen_image_of hWo).mem_nhds ?_, fun r hr ↦ hball ?_⟩
      · rw [hf_gt hs]
        exact mem_image_of_mem of ⟨hx.symm, by
          change |c - c| < 2 * ε * t₂.val
          rw [sub_self, abs_zero]
          have := t₂.property.1
          positivity⟩
      · obtain ⟨p, ⟨hpx, hph⟩, hpf⟩ := hr
        rcases lt_trichotomy r.val (1 / 2) with hr' | hr' | hr'
        · rw [hf_lt hr'] at hpf
          exact False.elim (hpx (congrArg Prod.fst (of_injective hpf)))
        · rw [hf_eq hr'] at hpf
          exact False.elim (of_ne_apex p hpf)
        · rw [hf_gt hr'] at hpf
          have hpeq := of_injective hpf
          subst hpeq
          change |(2 * r.val - 1) * t₂.val - (2 * s.val - 1) * t₂.val| < 2 * ε * t₂.val at hph
          rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
          have hrew : (2 * r.val - 1) * t₂.val - (2 * s.val - 1) * t₂.val =
              (2 * t₂.val) * (r.val - s.val) := by ring
          rw [hrew, abs_mul, abs_of_pos (by linarith [t₂.property.1])] at hph
          nlinarith [t₂.property.1]
  refine ⟨⟨⟨f, hf_cont⟩, ?_, ?_⟩, ⟨hf_ind, hf_inj⟩⟩
  · change f 0 = of (x₁, t₁)
    rw [hf_lt (show (0 : unitInterval).val < 1 / 2 by norm_num)]
    congr 1
    ext <;> simp
  · change f 1 = of (x₂, t₂)
    rw [hf_gt (show (1 / 2 : ℝ) < (1 : unitInterval).val by norm_num)]
    congr 1
    ext
    · rfl
    · simp only [Icc.coe_one, mul_one]; norm_num

private theorem isEmbedding_symm {Y : Type*} [TopologicalSpace Y] {a b : Y}
    {γ : Path a b} (hγ : IsEmbedding γ) : IsEmbedding γ.symm := by
  have hcont : Continuous (unitInterval.symm : unitInterval → unitInterval) :=
    (continuous_const.sub continuous_subtypeVal).subtype_mk _
  let hsymm : Homeomorph unitInterval unitInterval :=
    { toFun := unitInterval.symm
      invFun := unitInterval.symm
      left_inv := unitInterval.symm_symm
      right_inv := unitInterval.symm_symm
      continuous_toFun := hcont
      continuous_invFun := hcont }
  have heq : (γ.symm : unitInterval → Y) = γ ∘ hsymm := funext fun t ↦ Path.symm_apply γ t
  rw [heq]
  exact hγ.comp hsymm.isEmbedding

/-- The uniform-height cone is connected by embedded arcs if and only if its base is `T₁`. -/
theorem uniformCone_embeddedArcs_connected_iff :
    ArcConnectedSpace (UniformCone X) ↔ T1Space X := by
  constructor
  · intro h
    have : T1Space (UniformCone X) := EmbeddedArcs.t1
    exact isEmbedding_base.t1Space
  · intro _
    refine ⟨fun u w huw ↦ ?_⟩
    cases u with
    | none =>
      cases w with
      | none => exact False.elim (huw rfl)
      | some q => exact exists_embedded_arc_apex_of q
    | some p =>
      cases w with
      | none =>
        obtain ⟨γ, hγ⟩ := exists_embedded_arc_apex_of p
        exact ⟨γ.symm, isEmbedding_symm hγ⟩
      | some q =>
        by_cases hx : p.1 = q.1
        · rcases p with ⟨x₁, t₁⟩
          rcases q with ⟨x₂, t₂⟩
          dsimp only at hx
          subst hx
          have ht : t₁ ≠ t₂ := fun h ↦ huw (by rw [h])
          exact exists_embedded_arc_same_spine x₁ t₁ t₂ ht
        · exact exists_embedded_arc_diff_spine p.1 q.1 hx p.2 q.2

end EmbeddedArcs

end TopologyByExample.SatW1

end
end _Consolidated_015
