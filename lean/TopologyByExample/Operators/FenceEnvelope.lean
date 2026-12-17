/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CrookedPlaneRefinement
public import TopologyByExample.Theorems.EllentuckCountableMetacompactness
public import TopologyByExample.Theorems.LeafBundle005
public import TopologyByExample.Theorems.LeafBundle006
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin053
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.SparseTwin061
public import TopologyByExample.Theorems.TinyBundle001
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.TinyBundle004
public import TopologyByExample.Theorems.TinyBundle018
public import TopologyByExample.Theorems.TinyBundle027
public import TopologyByExample.Theorems.TinyBundle031

/-!
# A strongly connected envelope built from an infinite fence

Take a sequence of copies of the one-point compactification of a space, with the
original space as the limit column. Along each label, consecutive columns are
comparable in the specialisation order, with directions alternating. Make column
zero indiscrete. Continuous real functions are now constant on the finite columns
and hence everywhere. Finite initial segments are compact, and sufficiently far
along the fence the topology still provides closed compact neighbourhoods of
the limit points whenever the original space does.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped OnePoint

namespace TopologyByExample

/-- The fence envelope has a copy of the one-point compactification in each finite column
and a copy of the original space in the limit column. -/
inductive FenceEnvelope (X : Type*)
  | col (n : ℕ) (z : OnePoint X)
  | base (x : X)

namespace FenceEnvelope

variable {X : Type*}

/-- The part consisting of the original labels across all columns. -/
def strip (p : OnePoint ℕ × X) : FenceEnvelope X :=
  p.1.elim (base p.2) (fun n ↦ col n p.2)

variable [TopologicalSpace X]

instance : TopologicalSpace (FenceEnvelope X) where
  IsOpen U :=
    (∀ n, IsOpen (col n ⁻¹' U)) ∧ IsOpen (strip ⁻¹' U) ∧
    (∀ n m z, n % 2 = 0 → n ≤ m + 1 → m ≤ n + 1 → col n z ∈ U → col m z ∈ U) ∧
    (∀ z w, col 0 z ∈ U → col 0 w ∈ U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, isOpen_univ,
    fun _ _ _ _ _ _ _ ↦ trivial, fun _ _ _ ↦ trivial⟩
  isOpen_inter S T hS hT :=
    ⟨fun n ↦ (hS.1 n).inter (hT.1 n), hS.2.1.inter hT.2.1,
      fun n m z he hn hm h ↦ ⟨hS.2.2.1 n m z he hn hm h.1, hT.2.2.1 n m z he hn hm h.2⟩,
      fun z w h ↦ ⟨hS.2.2.2 z w h.1, hT.2.2.2 z w h.2⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun n ↦ ?_, ?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U h ↦ (hS U h).1 n
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U h ↦ (hS U h).2.1
    · rintro n m z he hn hm ⟨U, hU, hz⟩
      exact ⟨U, hU, (hS U hU).2.2.1 n m z he hn hm hz⟩
    · rintro z w ⟨U, hU, hz⟩
      exact ⟨U, hU, (hS U hU).2.2.2 z w hz⟩

/-- The maps from the compact columns are continuous. -/
theorem continuous_col (n : ℕ) : Continuous (col (X := X) n) :=
  continuous_def.mpr fun _ h ↦ h.1 n

/-- The map from the product of a convergent sequence with the original space is continuous. -/
theorem continuous_strip : Continuous (strip (X := X)) :=
  continuous_def.mpr fun _ h ↦ h.2.1

/-- The limit column is a closed copy of the original space. -/
theorem isClosedEmbedding_base : IsClosedEmbedding (base (X := X)) := by
  apply IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
  refine ⟨?_, fun _ _ h ↦ base.inj h, ?_⟩
  · exact (continuous_strip (X := X)).comp
      ((continuous_const (y := (∞ : OnePoint ℕ))).prodMk continuous_id)
  intro S hS
  apply isOpen_compl_iff.mp
  refine ⟨fun n ↦ ?_, ?_, fun n m z _ _ _ _ ↦ ?_, fun z w _ ↦ ?_⟩
  · have he : col n ⁻¹' (base '' S)ᶜ = univ := by ext; simp
    rw [he]
    exact isOpen_univ
  · rw [preimage_compl, isOpen_compl_iff]
    have h : strip ⁻¹' (base '' S) = {∞} ×ˢ S := by
      ext ⟨t, x⟩
      induction t using OnePoint.rec <;> simp [strip]
    rw [h]
    exact OnePoint.isClosed_infty.prod hS
  · simp
  · simp

private theorem eq_of_forces (f : C(FenceEnvelope X, ℝ)) {p q : FenceEnvelope X}
    (h : ∀ U : Set (FenceEnvelope X), IsOpen U → p ∈ U → q ∈ U) : f p = f q :=
  (specializes_iff_eq.mp ((specializes_iff_forall_open.mpr h).map f.continuous)).symm

private theorem eq_zero (f : C(FenceEnvelope X, ℝ)) (n : ℕ) (z : OnePoint X) :
    f (col n z) = f (col 0 ∞) := by
  induction n with
  | zero => exact eq_of_forces f fun _ h ↦ h.2.2.2 z ∞
  | succ n ih =>
    refine Eq.trans ?_ ih
    by_cases he : n % 2 = 0
    · exact (eq_of_forces f fun _ h ↦ h.2.2.1 n (n + 1) z he (by omega) le_rfl).symm
    · exact eq_of_forces f fun _ h ↦ h.2.2.1 (n + 1) n z (by omega) le_rfl (by omega)

/-- The first column equates the labels, and the fence propagates equality to the limit. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace (FenceEnvelope X) := by
  refine ⟨fun f p q ↦ ?_⟩
  have h (r : FenceEnvelope X) : f r = f (col 0 ∞) := by
    cases r with
    | col n z => exact eq_zero f n z
    | base x =>
      let g (t : OnePoint ℕ) := f (strip (t, x))
      have hg : Continuous g :=
        f.continuous.comp (continuous_strip.comp (continuous_id.prodMk continuous_const))
      apply tendsto_nhds_unique ((OnePoint.continuous_iff_from_nat g).mp hg)
      exact tendsto_const_nhds.congr fun n ↦ (eq_zero f n x).symm
  exact (h p).trans (h q).symm

/-! ### Initial segments -/

private def front (b : ℕ) : Set (FenceEnvelope X) :=
  {p | match p with
  | col n _ => n ≤ b
  | base _ => False}

omit [TopologicalSpace X] in
private theorem preimage_front (b n : ℕ) :
    col (X := X) n ⁻¹' front b = if n ≤ b then univ else ∅ := by
  split <;> ext <;> simp [front, *]

omit [TopologicalSpace X] in
private theorem strip_front (b : ℕ) :
    strip (X := X) ⁻¹' front b = (OnePoint.some '' Iic b) ×ˢ univ := by
  ext ⟨t, x⟩
  induction t using OnePoint.rec <;> simp [strip, front]

private theorem compact_front (b : ℕ) : IsCompact (front (X := X) b) := by
  have h : front (X := X) b = ⋃ n ∈ Iic b, range (col n) := by
    ext p
    cases p <;> simp [front]
  rw [h]
  exact (finite_Iic b).isCompact_biUnion fun n _ ↦ isCompact_range (continuous_col n)

private theorem open_front (b : ℕ) (hb : b % 2 = 1) : IsOpen (front (X := X) b) := by
  refine ⟨fun n ↦ ?_, ?_, ?_, fun _ _ h ↦ h⟩
  · rw [preimage_front]
    split <;> simp
  · rw [strip_front]
    exact (OnePoint.isOpen_image_coe.mpr (isOpen_discrete _)).prod isOpen_univ
  · intro n m z he hn hm h
    change n ≤ b at h
    change m ≤ b
    omega

private theorem closed_front (b : ℕ) (hb : b % 2 = 0) : IsClosed (front (X := X) b) := by
  apply isOpen_compl_iff.mp
  refine ⟨fun n ↦ ?_, ?_, ?_, fun _ _ h ↦ h⟩
  · rw [preimage_compl, preimage_front]
    split <;> simp
  · rw [preimage_compl, isOpen_compl_iff, strip_front]
    exact ((finite_Iic b).image _).isClosed.prod isClosed_univ
  · intro n m z he hn hm h
    change ¬n ≤ b at h
    change ¬m ≤ b
    omega

/-! ### Tails restricted to the original space -/

private def tail (b : ℕ) (S : Set X) : Set (FenceEnvelope X) :=
  {p | match p with
  | col n z => b ≤ n ∧ z ∈ OnePoint.some '' S
  | base x => x ∈ S}

omit [TopologicalSpace X] in
private theorem preimage_tail (b n : ℕ) (S : Set X) :
    col n ⁻¹' tail b S = if b ≤ n then OnePoint.some '' S else ∅ := by
  split <;> ext <;> simp [tail, *]

omit [TopologicalSpace X] in
private theorem strip_tail (b : ℕ) (S : Set X) :
    strip ⁻¹' tail b S = (OnePoint.some '' Iio b)ᶜ ×ˢ S := by
  ext ⟨t, x⟩
  induction t using OnePoint.rec <;> simp [strip, tail]

private theorem open_tail (S : Set X) (hS : IsOpen S) : IsOpen (tail 3 S) := by
  refine ⟨fun n ↦ ?_, ?_, ?_, ?_⟩
  · rw [preimage_tail]
    split <;> simp [hS]
  · rw [strip_tail]
    exact ((finite_Iio 3).image _).isClosed.isOpen_compl.prod hS
  · rintro n m z he hn hm ⟨h, hz⟩
    exact ⟨by omega, hz⟩
  · rintro z w ⟨h, -⟩
    omega

private theorem closed_tail (S : Set X) (hS : IsClosed S) (hk : IsCompact S) :
    IsClosed (tail 2 S) := by
  apply isOpen_compl_iff.mp
  refine ⟨fun n ↦ ?_, ?_, ?_, ?_⟩
  · rw [preimage_compl, isOpen_compl_iff, preimage_tail]
    split
    · exact OnePoint.isClosed_image_coe.mpr ⟨hS, hk⟩
    · exact isClosed_empty
  · rw [preimage_compl, isOpen_compl_iff, strip_tail]
    exact (OnePoint.isOpen_image_coe.mpr (isOpen_discrete _)).isClosed_compl.prod hS
  · rintro n m z he hn hm h ⟨h', hz⟩
    exact h ⟨by omega, hz⟩
  · rintro z w _ ⟨h, -⟩
    omega

private theorem compact_tail (S : Set X) (hk : IsCompact S) : IsCompact (tail 2 S) := by
  have h : tail 2 S = strip '' ((OnePoint.some '' Iio 2)ᶜ ×ˢ S) := by
    rw [← strip_tail]
    apply Subset.antisymm _ (image_preimage_subset _ _)
    rintro (⟨n, z⟩ | x) hp
    · obtain ⟨hn, y, hy, rfl⟩ := hp
      exact ⟨(n, y), show col n (OnePoint.some y) ∈ tail 2 S from
        ⟨hn, mem_image_of_mem _ hy⟩, rfl⟩
    · exact ⟨(∞, x), hp, rfl⟩
  rw [h]
  have hc : IsClosed (OnePoint.some '' Iio (2 : ℕ))ᶜ :=
    (OnePoint.isOpen_image_coe.mpr (isOpen_discrete _)).isClosed_compl
  exact (hc.isCompact.prod hk).image continuous_strip

/-- The fence envelope preserves and reflects local relative compactness. -/
theorem locallyRelativelyCompactSpace_iff :
    LocallyRelativelyCompactSpace (FenceEnvelope X) ↔ LocallyRelativelyCompactSpace X := by
  refine ⟨fun _ ↦ isClosedEmbedding_base.locallyRelativelyCompactSpace, fun h ↦ ?_⟩
  apply locallyRelativelyCompactSpace_iff_closed.mpr
  rintro (⟨n, z⟩ | x)
  · refine ⟨front (2 * n + 2), ?_, closed_front _ (by omega), compact_front _⟩
    apply mem_of_superset ((open_front (2 * n + 1) (by omega)).mem_nhds ?_)
    · rintro (⟨m, w⟩ | y) hm
      · change m ≤ 2 * n + 1 at hm
        exact Nat.le_succ_of_le hm
      · exact hm.elim
    · change n ≤ 2 * n + 1
      omega
  · obtain ⟨S, hx, hc, hk⟩ := locallyRelativelyCompactSpace_iff_closed.mp h x
    obtain ⟨U, hU, ho, hxU⟩ := mem_nhds_iff.mp hx
    refine ⟨tail 2 S, ?_, closed_tail S hc hk, compact_tail S hk⟩
    apply mem_of_superset ((open_tail U ho).mem_nhds hxU)
    rintro (⟨n, z⟩ | y) hy
    · exact ⟨le_trans (by decide : 2 ≤ 3) hy.1, image_mono hU hy.2⟩
    · exact hU hy

/-- Countably many compact closed initial segments and the closed limit column cover the
envelope, giving preservation as well as reflection of countable metacompactness. -/
theorem countablyMetacompactSpace_iff :
    CountablyMetacompactSpace (FenceEnvelope X) ↔ CountablyMetacompactSpace X := by
  refine ⟨fun _ ↦ isClosedEmbedding_base.countablyMetacompactSpace, fun h ↦ ?_⟩
  let C : ℕ → Set (FenceEnvelope X)
    | 0 => range base
    | n + 1 => front (2 * n)
  apply countablyMetacompactSpace_of_countable_closed_cover C
  · rintro (_ | n)
    · exact isClosedEmbedding_base.isClosed_range
    · exact closed_front (2 * n) (by omega)
  · apply eq_univ_of_forall
    rintro (⟨n, z⟩ | x)
    · exact mem_iUnion.mpr ⟨n + 1, show n ≤ 2 * n by omega⟩
    · exact mem_iUnion.mpr ⟨0, x, rfl⟩
  · rintro (_ | n)
    · exact (Homeomorph.countablyMetacompactSpace_iff
        (isClosedEmbedding_base (X := X)).isEmbedding.toHomeomorph).mp h
    · have : CompactSpace (C (n + 1)) := isCompact_iff_compactSpace.mp (compact_front (2 * n))
      infer_instance

end FenceEnvelope
end TopologyByExample
