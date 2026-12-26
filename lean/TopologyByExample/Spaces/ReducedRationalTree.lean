/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Instances.RatLemmas
import TopologyByExample.Theorems.SpecializationContractions
import Mathlib.Order.Int.ConditionallyCompleteOrder
import Mathlib.Data.Finsupp.Encodable

/-!
# An unrooted tree of rational choices

At each vertex the children form a copy of the rationals. Neighbourhoods
contain all descendants of nearby siblings. Two specialisation homotopies
contract the tree, but no connected neighbourhood can fit inside the sector
of siblings. Level shifts and translations of labels act transitively.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample

/-- A vertex is a finitely supported rational history ending at an integer level. -/
@[ext]
structure ReducedRationalTree where
  /-- The level of this vertex. -/
  level : ℤ
  /-- The successive rational labels, padded by zeros. -/
  label : ℤ → ℚ
  /-- The history is eventually zero towards negative infinity. -/
  bottom : ∃ k, ∀ i ≤ k, label i = 0
  /-- Coordinates beyond the last choice are zero. -/
  top : ∀ i > level, label i = 0

namespace ReducedRationalTree

/-- The vertex of the zero branch at level `k`. -/
def origin (k : ℤ) : ReducedRationalTree :=
  ⟨k, 0, ⟨0, fun _ _ ↦ rfl⟩, fun _ _ ↦ rfl⟩

/-- The branches sharing an initial segment and satisfying one rational condition. -/
def sector (k : ℤ) (a : ℤ → ℚ) (U : Set ℚ) : Set ReducedRationalTree :=
  {y | k ≤ y.level ∧ (∀ i < k, y.label i = a i) ∧ y.label k ∈ U}

instance : TopologicalSpace ReducedRationalTree where
  IsOpen s := ∀ x ∈ s, ∃ U : Set ℚ, IsOpen U ∧ x.label x.level ∈ U ∧
    sector x.level x.label U ⊆ s
  isOpen_univ x _ := ⟨univ, isOpen_univ, mem_univ _, subset_univ _⟩
  isOpen_inter _ _ hs ht x hx := by
    obtain ⟨U, ho, hu, hs⟩ := hs x hx.1
    obtain ⟨V, hp, hv, ht⟩ := ht x hx.2
    exact ⟨_, ho.inter hp, ⟨hu, hv⟩, fun _ h ↦
      ⟨hs ⟨h.1, h.2.1, h.2.2.1⟩, ht ⟨h.1, h.2.1, h.2.2.2⟩⟩⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨s, hs, hxs⟩ := mem_sUnion.mp hx
    obtain ⟨U, ho, hu, hU⟩ := h s hs x hxs
    exact ⟨U, ho, hu, hU.trans (subset_sUnion_of_mem hs)⟩

theorem isOpen_iff {s : Set ReducedRationalTree} : IsOpen s ↔
    ∀ x ∈ s, ∃ U : Set ℚ, IsOpen U ∧ x.label x.level ∈ U ∧ sector x.level x.label U ⊆ s :=
  Iff.rfl

theorem isOpen_sector (k : ℤ) (a : ℤ → ℚ) {U : Set ℚ} (hU : IsOpen U) :
    IsOpen (sector k a U) := by
  refine isOpen_iff.mpr fun x hx ↦ ?_
  rcases hx.1.eq_or_lt with rfl | h
  · exact ⟨U, hU, hx.2.2, fun _ hy ↦
      ⟨hy.1, fun i hi ↦ (hy.2.1 i hi).trans (hx.2.1 i hi), hy.2.2⟩⟩
  · refine ⟨univ, isOpen_univ, mem_univ _, fun y hy ↦
      ⟨h.le.trans hy.1, fun i hi ↦ (hy.2.1 i (hi.trans h)).trans (hx.2.1 i hi), ?_⟩⟩
    exact (hy.2.1 k h).symm ▸ hx.2.2

/-- The specialisations of a vertex are precisely its ancestors. -/
theorem specializes_iff {y x : ReducedRationalTree} : y ⤳ x ↔
    x.level ≤ y.level ∧ ∀ i ≤ x.level, y.label i = x.label i := by
  rw [specializes_iff_forall_open]
  constructor
  · intro h
    have hy := h _ (isOpen_sector x.level x.label isOpen_univ)
      ⟨le_rfl, fun _ _ ↦ rfl, mem_univ _⟩
    refine ⟨hy.1, fun i hi ↦ ?_⟩
    rcases hi.eq_or_lt with rfl | hl
    · by_contra hne
      have hU := h _ (isOpen_sector x.level x.label (isClosed_singleton
        (x := y.label x.level)).isOpen_compl) ⟨le_rfl, fun _ _ ↦ rfl, Ne.symm hne⟩
      exact hU.2.2 rfl
    · exact hy.2.1 i hl
  · rintro ⟨hl, he⟩ s hs hx
    obtain ⟨U, _, hu, hU⟩ := isOpen_iff.mp hs x hx
    exact hU ⟨hl, fun i hi ↦ he i hi.le, (he _ le_rfl).symm ▸ hu⟩

instance : T0Space ReducedRationalTree := by
  rw [t0Space_iff_inseparable]
  intro x y h
  rw [inseparable_iff_specializes_and, specializes_iff, specializes_iff] at h
  have hl := le_antisymm h.2.1 h.1.1
  refine ReducedRationalTree.ext hl (funext fun i ↦ ?_)
  rcases le_or_gt i x.level with hi | hi
  · exact (h.2.2 i hi).symm
  · exact (x.top i hi).trans (y.top i (hl ▸ hi)).symm

private def levels (x : ReducedRationalTree) : Set ℤ :=
  {k | k < x.level ∧ k ≤ 0 ∧ ∀ i ≤ k, x.label i = 0}

private theorem levels_nonempty (x : ReducedRationalTree) : (levels x).Nonempty := by
  obtain ⟨k, hk⟩ := x.bottom
  refine ⟨min k (min (x.level - 1) 0), by omega, by omega, fun i hi ↦ hk _ ?_⟩
  omega

private theorem levels_bdd (x : ReducedRationalTree) : BddAbove (levels x) :=
  ⟨0, fun _ hk ↦ hk.2.1⟩

/-- The last common vertex with the zero branch through level zero,
strictly below the given level. -/
private def ancestor (x : ReducedRationalTree) : ReducedRationalTree := origin (sSup (levels x))

private theorem level_ancestor (x : ReducedRationalTree) : (ancestor x).level ∈ levels x :=
  Int.csSup_mem (levels_nonempty x) (levels_bdd x)

private theorem continuous_ancestor : Continuous ancestor := by
  refine continuous_def.mpr fun U hU ↦ isOpen_iff.mpr fun x hx ↦
    ⟨univ, isOpen_univ, mem_univ _, fun y hy ↦ ?_⟩
  have h : ancestor y ⤳ ancestor x := by
    refine specializes_iff.mpr ⟨le_csSup (levels_bdd y) ?_, fun _ _ ↦ rfl⟩
    obtain ⟨hl, h0, he⟩ := level_ancestor x
    exact ⟨hl.trans_le hy.1, h0, fun i hi ↦ (hy.2.1 i (hi.trans_lt hl)).trans (he i hi)⟩
  exact specializes_iff_forall_open.mp h U hU hx

open SpecializationContractions in
/-- The common ancestor gives specialisation homotopies from the identity and a constant. -/
instance : ContractibleSpace ReducedRationalTree := by
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨origin 0, ?_⟩
  let f : C(ReducedRationalTree, ReducedRationalTree) := ⟨ancestor, continuous_ancestor⟩
  refine (homotopic_of_specializes (g := f) fun x ↦ ?_).trans
    (homotopic_of_specializes (g := f) fun x ↦ ?_).symm
  · exact specializes_iff.mpr ⟨(level_ancestor x).1.le, (level_ancestor x).2.2⟩
  · exact specializes_iff.mpr ⟨(level_ancestor x).2.1, fun _ _ ↦ rfl⟩

theorem continuousOn_label (k : ℤ) (a : ℤ → ℚ) :
    ContinuousOn (fun x ↦ x.label k) (sector k a univ) := by
  refine (continuousOn_open_iff (isOpen_sector k a isOpen_univ)).mpr fun U hU ↦ ?_
  convert isOpen_sector k a hU using 1
  ext
  simp [sector, and_left_comm, and_comm]

private def sibling (r : ℚ) : ReducedRationalTree where
  level := 0
  label i := if i = 0 then r else 0
  bottom := ⟨-1, fun i hi ↦ ite_eq_right (show i ≠ 0 by omega)⟩
  top i hi := ite_eq_right hi.ne'

/-- A connected subset of a sector has constant label at its defining level,
but neighbourhoods at that level contain other siblings. -/
theorem not_locallyConnected : ¬ LocallyConnectedSpace ReducedRationalTree := by
  intro h
  obtain ⟨V, hv, ho, hx, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h
    (origin 0) _ ((isOpen_sector 0 0 isOpen_univ).mem_nhds
      ⟨le_rfl, fun _ _ ↦ rfl, mem_univ _⟩)
  obtain ⟨U, hu, h0, hU⟩ := isOpen_iff.mp ho _ hx
  obtain ⟨r, hn, hr⟩ := Filter.nonempty_of_mem (inter_mem_nhdsWithin _ (hu.mem_nhds
    (show (0 : ℚ) ∈ U from h0)) : {0}ᶜ ∩ U ∈ 𝓝[≠] (0 : ℚ))
  have hs : sibling r ∈ V := hU ⟨le_rfl,
    fun i hi ↦ ite_eq_right (show i ≠ 0 from hi.ne), by simpa [sibling, origin] using hr⟩
  have he := (hc.isPreconnected.image _ ((continuousOn_label 0 0).mono hv)).subsingleton
    (mem_image_of_mem _ hs) (mem_image_of_mem _ hx)
  exact hn (show r = 0 by simpa [sibling, origin] using he)

private theorem finite_labels (x : ReducedRationalTree) : (Function.support x.label).Finite := by
  obtain ⟨k, hk⟩ := x.bottom
  refine (finite_Ioc k x.level).subset fun i hi ↦ ?_
  exact ⟨lt_of_not_ge fun h ↦ hi (hk _ h), le_of_not_gt fun h ↦ hi (x.top _ h)⟩

instance : Countable ReducedRationalTree := by
  let f (x : ReducedRationalTree) := (x.level, Finsupp.ofSupportFinite x.label (finite_labels x))
  exact Function.Injective.countable (f := f) fun x y he ↦
    ReducedRationalTree.ext (congrArg Prod.fst he)
      (congrArg (fun p : ℤ × (ℤ →₀ ℚ) ↦ ⇑p.2) he)

private def move (d : ℤ) (x : ReducedRationalTree) : ReducedRationalTree where
  level := x.level + d
  label i := x.label (i - d)
  bottom := by
    obtain ⟨k, hk⟩ := x.bottom
    exact ⟨k + d, fun i hi ↦ hk _ (by omega)⟩
  top i hi := x.top _ (by omega)

private theorem continuous_move (d : ℤ) : Continuous (move d) := by
  refine continuous_def.mpr fun s hs ↦ isOpen_iff.mpr fun x hx ↦ ?_
  obtain ⟨U, hU, hu, h⟩ := isOpen_iff.mp hs _ hx
  refine ⟨U, hU, by simpa [move] using hu, fun y hy ↦ h ?_⟩
  refine ⟨add_le_add_left hy.1 _, fun i hi ↦ hy.2.1 _ ?_, by simpa [move] using hy.2.2⟩
  change i < x.level + d at hi
  omega

private theorem move_move (d : ℤ) (x : ReducedRationalTree) : move (-d) (move d x) = x := by
  apply ReducedRationalTree.ext
  · simp [move]
  · funext i
    simp [move]

/-- Translation in the level coordinate. -/
private def levelShift (d : ℤ) : ReducedRationalTree ≃ₜ ReducedRationalTree where
  toFun := move d
  invFun := move (-d)
  left_inv := move_move d
  right_inv x := by simpa using move_move (-d) x
  continuous_toFun := continuous_move d
  continuous_invFun := continuous_move (-d)

theorem not_homeomorphismFixedPoint : ¬ HomeomorphismFixedPointProperty ReducedRationalTree := by
  intro h
  obtain ⟨x, hx⟩ := h.out (levelShift 1)
  have hl : x.level + 1 = x.level := congrArg level hx
  omega

private def translate (b : ℤ → ℚ) (hb : ∃ k, ∀ i ≤ k, b i = 0) (x : ReducedRationalTree) :
    ReducedRationalTree where
  level := x.level
  label i := if i ≤ x.level then x.label i + b i else 0
  bottom := by
    obtain ⟨k, hk⟩ := x.bottom
    obtain ⟨j, hj⟩ := hb
    exact ⟨min k j, fun i hi ↦ by simp [hk _ (le_min_iff.mp hi).1, hj _ (le_min_iff.mp hi).2]⟩
  top i hi := ite_eq_right (not_le.mpr hi)

private theorem continuous_translate (b : ℤ → ℚ) (hb : ∃ k, ∀ i ≤ k, b i = 0) :
    Continuous (translate b hb) := by
  refine continuous_def.mpr fun s hs ↦ isOpen_iff.mpr fun x hx ↦ ?_
  obtain ⟨U, hU, hu, h⟩ := isOpen_iff.mp hs _ hx
  refine ⟨_, hU.preimage (continuous_id.add (continuous_const (y := b x.level))),
    by simpa [translate] using hu, fun y hy ↦ h ⟨hy.1, fun i hi ↦ ?_, ?_⟩⟩
  · change i < x.level at hi
    simp [translate, hi.le, hi.le.trans hy.1, hy.2.1 i hi]
  · simpa [translate, hy.1] using hy.2.2

private theorem translate_inv (b : ℤ → ℚ) (hb : ∃ k, ∀ i ≤ k, b i = 0)
    (hnb : ∃ k, ∀ i ≤ k, (-b) i = 0) (x : ReducedRationalTree) :
    translate (-b) hnb (translate b hb x) = x := by
  refine ReducedRationalTree.ext rfl (funext fun i ↦ ?_)
  by_cases hi : i ≤ x.level
  · simp [translate, hi]
  · simp [translate, hi, x.top i (lt_of_not_ge hi)]

private def fromZero (x : ReducedRationalTree) : ReducedRationalTree ≃ₜ ReducedRationalTree :=
  let hnb : ∃ k, ∀ i ≤ k, (-x.label) i = 0 := by
    obtain ⟨k, hk⟩ := x.bottom
    exact ⟨k, fun i hi ↦ by simp [hk i hi]⟩
  { toFun := translate x.label x.bottom
    invFun := translate (-x.label) hnb
    left_inv := translate_inv x.label x.bottom hnb
    right_inv := by
      intro y
      simpa using translate_inv (-x.label) hnb (by simpa using x.bottom) y
    continuous_toFun := continuous_translate x.label x.bottom
    continuous_invFun := continuous_translate (-x.label) hnb }

private theorem fromZero_apply (x : ReducedRationalTree) : fromZero x (origin x.level) = x := by
  refine ReducedRationalTree.ext rfl (funext fun i ↦ ?_)
  by_cases hi : i ≤ x.level
  · simp [fromZero, translate, origin, hi]
  · simp [fromZero, translate, origin, hi, x.top i (lt_of_not_ge hi)]

instance : HomogeneousSpace ReducedRationalTree where
  out x y := by
    refine ⟨((fromZero x).symm.trans (levelShift (y.level - x.level))).trans (fromZero y), ?_⟩
    have he : levelShift (y.level - x.level) (origin x.level) = origin y.level := by
      exact ReducedRationalTree.ext (show x.level + (y.level - x.level) = y.level by omega) rfl
    simp only [Homeomorph.trans_apply, (fromZero x).symm_apply_eq.mpr (fromZero_apply x).symm,
      he, fromZero_apply]

end ReducedRationalTree

end TopologyByExample
