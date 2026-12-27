/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Data.Nat.Pairing
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Topology.UrysohnsLemma

/-!
# Selecting compatible indices by Haver's property C

For each natural number `i` suppose that an increasing open cover `E i`
specifies which larger indices are allowed after `i` at a given point.
Under property C, one can assign continuous functions with values in
the unit interval to these indices. Each point sees value one infinitely
often, and any two indices with positive values there are compatible.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample

/-- Haver's property C in the open-cover formulation of Addis and Gresham. -/
@[expose] def HasPropertyC (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ U : ℕ → Set (Set X), (∀ n, (∀ u ∈ U n, IsOpen u) ∧ ⋃₀ U n = univ) →
    ∃ V : ℕ → Set (Set X),
      (∀ n, (∀ v ∈ V n, IsOpen v ∧ ∃ u ∈ U n, v ⊆ u) ∧ (V n).PairwiseDisjoint id) ∧
      ⋃ n, ⋃₀ V n = univ

namespace HasPropertyC

variable {X : Type*} [TopologicalSpace X]

private theorem disjoint_refinement (h : HasPropertyC X) (U : ℕ → ℕ → Set X)
    (ho : ∀ n i, IsOpen (U n i)) (hc : ∀ n, ⋃ i, U n i = univ) :
    ∃ V : ℕ → ℕ → Set X, (∀ n i, IsOpen (V n i)) ∧ (∀ n i, V n i ⊆ U n i) ∧
      (∀ n, Pairwise fun i j ↦ Disjoint (V n i) (V n j)) ∧ ∀ x, ∃ n i, x ∈ V n i := by
  have hu (n) : (∀ u ∈ range (U n), IsOpen u) ∧ ⋃₀ range (U n) = univ := by
    refine ⟨?_, (sUnion_range (f := U n)).trans (hc n)⟩
    rintro _ ⟨i, rfl⟩
    exact ho n i
  obtain ⟨W, hw, hcov⟩ := h _ hu
  have hr (n) (v : W n) : ∃ i, v.val ⊆ U n i := by
    obtain ⟨_, ⟨i, rfl⟩, hs⟩ := ((hw n).1 v.val v.property).2
    exact ⟨i, hs⟩
  choose k hk using hr
  let V (n i : ℕ) := ⋃ (v : W n) (_ : k n v = i), v.val
  refine ⟨V, fun n i ↦ isOpen_iUnion fun v ↦ isOpen_iUnion fun _ ↦
    ((hw n).1 _ v.property).1, ?_, ?_, ?_⟩
  · intro n i
    exact iUnion₂_subset fun v he ↦ he ▸ hk n v
  · intro n i j hij
    refine Set.disjoint_left.mpr ?_
    intro x hx hy
    obtain ⟨v, hv, hxv⟩ := mem_iUnion₂.mp hx
    obtain ⟨w, hw', hxw⟩ := mem_iUnion₂.mp hy
    have hne : v.val ≠ w.val := fun he ↦
      hij (hv.symm.trans ((congrArg (k n) (Subtype.ext he)).trans hw'))
    exact Set.disjoint_left.mp ((hw n).2 v.property w.property hne) hxv hxw
  · intro x
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov.symm.subset (mem_univ x))
    obtain ⟨v, hv, hx⟩ := mem_sUnion.mp hn
    exact ⟨n, _, mem_iUnion₂.mpr ⟨⟨v, hv⟩, rfl, hx⟩⟩

/-- Disjoint open refinements can cover each point arbitrarily late.
Here each refinement is indexed by the same indices as its cover. -/
theorem disjoint_refinement_often (h : HasPropertyC X) (U : ℕ → ℕ → Set X)
    (ho : ∀ n i, IsOpen (U n i)) (hc : ∀ n, ⋃ i, U n i = univ) :
    ∃ V : ℕ → ℕ → Set X, (∀ n i, IsOpen (V n i)) ∧ (∀ n i, V n i ⊆ U n i) ∧
      (∀ n, Pairwise fun i j ↦ Disjoint (V n i) (V n j)) ∧
        ∀ x m, ∃ n ≥ m, ∃ i, x ∈ V n i := by
  choose W hw hs hd hcov using fun m ↦ h.disjoint_refinement
    (fun n ↦ U (Nat.pair m n)) (fun _ ↦ ho _) (fun _ ↦ hc _)
  refine ⟨fun n ↦ W n.unpair.1 n.unpair.2, fun _ _ ↦ hw _ _ _, fun n i ↦ ?_,
    fun _ ↦ hd _ _, fun x m ↦ ?_⟩
  · simpa only [Nat.pair_unpair] using hs n.unpair.1 n.unpair.2 i
  obtain ⟨n, i, hx⟩ := hcov m x
  exact ⟨_, Nat.left_le_pair m n, i, by simpa only [Nat.unpair_pair] using hx⟩

/-- A locally finite open cover indexed by the natural numbers. -/
structure Row (X : Type*) [TopologicalSpace X] where
  /-- The sets in the cover. -/
  U : ℕ → Set X
  /-- Each member is open. -/
  opened : ∀ i, IsOpen (U i)
  /-- Their union is the whole space. -/
  cover : ⋃ i, U i = univ
  /-- Each point has a neighbourhood meeting only finitely many members. -/
  finite : LocallyFinite U

variable [ParacompactSpace X]

private theorem next_row {E : ℕ → ℕ → Set X}
    (ho : ∀ i j, IsOpen (E i j)) (hc : ∀ i x, ∃ j, x ∈ E i j)
    (hm : ∀ i, Monotone (E i)) (A : Row X) :
    ∃ B : Row X, ∀ x i j, x ∈ A.U i → x ∈ B.U j → i < j ∧ ∀ k ≤ i, x ∈ E k j := by
  let V (j : ℕ) := {x | ∀ i, x ∈ closure (A.U i) → i < j ∧ ∀ k ≤ i, x ∈ E k j}
  have hv (j) : IsOpen (V j) := by
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    have hnear : ∀ᶠ y in 𝓝 x, ∀ i ∈ {i | x ∈ closure (A.U i)}, ∀ k ∈ Iic i, y ∈ E k j := by
      refine (eventually_all_finite (A.finite.closure.point_finite x)).mpr fun i hi ↦ ?_
      exact (eventually_all_finite (finite_Iic i)).mpr fun k hk ↦
        (ho k j).mem_nhds ((hx i hi).2 k hk)
    filter_upwards [hnear, A.finite.closure.eventually_subset (fun _ ↦ isClosed_closure) x]
      with y hy hs i hi
    exact ⟨(hx i (hs hi)).1, fun k hk ↦ hy i (hs hi) k hk⟩
  have hv' : ⋃ j, V j = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨m, h₁⟩ := (A.finite.closure.point_finite x).bddAbove
    choose j hj using fun i ↦ hc i x
    obtain ⟨n, h₂⟩ := ((finite_Iic m).image j).bddAbove
    refine mem_iUnion.mpr ⟨max (m + 1) n, fun i hi ↦ ⟨?_, fun k hk ↦ ?_⟩⟩
    · exact (Nat.lt_succ_of_le (h₁ hi)).trans_le (le_max_left _ _)
    exact hm k ((h₂ (mem_image_of_mem _ (mem_Iic.mpr (hk.trans (h₁ hi))))).trans
      (le_max_right _ _)) (hj k)
  obtain ⟨W, hw, hw', hf, hs⟩ := precise_refinement V hv hv'
  exact ⟨⟨W, hw, hw', hf⟩, fun _ i j hi hj ↦ hs j hj i (subset_closure hi)⟩

/-- Arrange a sequence of locally finite covers such that overlapping
members in different rows have strictly increasing, compatible indices. -/
theorem rows {E : ℕ → ℕ → Set X}
    (ho : ∀ i j, IsOpen (E i j)) (hc : ∀ i x, ∃ j, x ∈ E i j)
    (hm : ∀ i, Monotone (E i)) :
    ∃ A : ℕ → Row X, (∀ n i x, x ∈ (A n).U i → n ≤ i) ∧
      ∀ n m, n < m → ∀ i j x, x ∈ (A n).U i → x ∈ (A m).U j → i < j ∧ x ∈ E i j := by
  obtain ⟨U, hu, hu', hf, -⟩ := precise_refinement (fun _ : ℕ ↦ (univ : Set X))
    (fun _ ↦ isOpen_univ) (eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨0, mem_univ x⟩)
  choose next hn using next_row ho hc hm
  let A : ℕ → Row X := Nat.rec ⟨U, hu, hu', hf⟩ (fun _ ↦ next)
  have step (n x i j) (hi : x ∈ (A n).U i) (hj : x ∈ (A (n + 1)).U j) :
      i < j ∧ ∀ k ≤ i, x ∈ E k j := hn _ x i j hi hj
  have mem (n x) : ∃ i, x ∈ (A n).U i :=
    mem_iUnion.mp ((A n).cover.symm.subset (mem_univ x))
  refine ⟨A, ?_, ?_⟩
  · intro n
    induction n with
    | zero => exact fun _ _ _ ↦ Nat.zero_le _
    | succ n ih =>
      intro j x hj
      obtain ⟨i, hi⟩ := mem n x
      exact (ih i x hi).trans_lt (step n x i j hi hj).1
  intro n m hnm
  induction m, hnm using Nat.le_induction with
  | base =>
    intro i j x hi hj
    exact ⟨(step n x i j hi hj).1, (step n x i j hi hj).2 i le_rfl⟩
  | succ m _ ih =>
    intro i j x hi hj
    obtain ⟨l, hl⟩ := mem m x
    have hlt := (ih i l x hi hl).1
    exact ⟨hlt.trans (step m x l j hl hj).1, (step m x l j hl hj).2 i hlt.le⟩

/-- Each increasing open cover `E i` specifies the larger indices
compatible with `i`. Select open sets with compatible intersections
such that each point belongs to infinitely many of them. -/
theorem compatible_opens (h : HasPropertyC X) {E : ℕ → ℕ → Set X}
    (ho : ∀ i j, IsOpen (E i j)) (hc : ∀ i x, ∃ j, x ∈ E i j)
    (hm : ∀ i, Monotone (E i)) :
    ∃ V : ℕ → Set X, (∀ i, IsOpen (V i)) ∧ (∀ x m, ∃ i ≥ m, x ∈ V i) ∧
      ∀ i j, i < j → V i ∩ V j ⊆ E i j := by
  obtain ⟨A, hle, ha⟩ := rows ho hc hm
  obtain ⟨W, hw, hs, hd, hcov⟩ := h.disjoint_refinement_often (fun n ↦ (A n).U)
    (fun n ↦ (A n).opened) (fun n ↦ (A n).cover)
  refine ⟨fun i ↦ ⋃ n, W n i, fun i ↦ isOpen_iUnion fun n ↦ hw n i, ?_, ?_⟩
  · intro x m
    obtain ⟨n, hn, i, hi⟩ := hcov x m
    exact ⟨i, hn.trans (hle n i x (hs _ _ hi)), mem_iUnion.mpr ⟨n, hi⟩⟩
  rintro i j hij x ⟨hi, hj⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hi
  obtain ⟨m, hm⟩ := mem_iUnion.mp hj
  rcases lt_trichotomy n m with hlt | rfl | hgt
  · exact (ha n m hlt i j x (hs _ _ hn) (hs _ _ hm)).2
  · exact (Set.disjoint_left.mp (hd n hij.ne) hn hm).elim
  exact (hij.asymm (ha m n hgt j i x (hs _ _ hm) (hs _ _ hn)).1).elim

variable [NormalSpace X]

/-- Shrink an open cover to a closed cover while retaining infinitely
many occurrences of every point. -/
theorem shrink_often {V : ℕ → Set X} (ho : ∀ i, IsOpen (V i))
    (hc : ∀ x m, ∃ i ≥ m, x ∈ V i) :
    ∃ K : ℕ → Set X, (∀ i, IsClosed (K i)) ∧ (∀ i, K i ⊆ V i) ∧
      ∀ x m, ∃ i ≥ m, x ∈ K i := by
  have aux (m : ℕ) : ∃ W : ℕ → Set X, (∀ i, IsClosed (W i)) ∧
      (∀ i, W i ⊆ V (m + i)) ∧ ⋃ i, W i = univ := by
    have hu : ⋃ i, V (m + i) = univ := by
      refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨i, hi, hx⟩ := hc x m
      exact mem_iUnion.mpr ⟨i - m, by rwa [Nat.add_sub_of_le hi]⟩
    obtain ⟨U, hv, he, hf, hs⟩ := precise_refinement (fun i ↦ V (m + i)) (fun i ↦ ho _) hu
    obtain ⟨W, hw, hwc, hws⟩ := exists_iUnion_eq_closed_subset hv hf.point_finite he
    exact ⟨W, hwc, fun i ↦ (hws i).trans (hs i), hw⟩
  choose W hw hs he using aux
  refine ⟨fun i ↦ ⋃ m ∈ Iic i, W m (i - m),
    fun i ↦ (finite_Iic i).isClosed_biUnion fun m _ ↦ hw _ _, ?_, ?_⟩
  · intro i
    refine iUnion₂_subset fun m hm ↦ ?_
    simpa only [Nat.add_sub_of_le (mem_Iic.mp hm)] using hs m (i - m)
  intro x m
  obtain ⟨n, hn⟩ := mem_iUnion.mp ((he m).symm.subset (mem_univ x))
  exact ⟨m + n, Nat.le_add_right _ _, mem_iUnion₂.mpr
    ⟨m, Nat.le_add_right _ _, by rwa [Nat.add_sub_cancel_left]⟩⟩

/-- Choose continuous functions whose positive values have compatible
indices and whose level sets at one cover each point arbitrarily late. -/
theorem compatible_functions (h : HasPropertyC X) {E : ℕ → ℕ → Set X}
    (ho : ∀ i j, IsOpen (E i j)) (hc : ∀ i x, ∃ j, x ∈ E i j)
    (hm : ∀ i, Monotone (E i)) :
    ∃ u : ℕ → X → I, (∀ i, Continuous (u i)) ∧ (∀ x m, ∃ i ≥ m, u i x = 1) ∧
      ∀ x i j, i < j → u i x ≠ 0 → u j x ≠ 0 → x ∈ E i j := by
  obtain ⟨V, hv, he, hV⟩ := h.compatible_opens ho hc hm
  obtain ⟨K, hk, hs, hcov⟩ := shrink_often hv he
  choose f hz hone hb using fun i ↦ exists_continuous_zero_one_of_isClosed
    (hv i).isClosed_compl (hk i) (Set.disjoint_left.mpr fun _ hx hy ↦ hx (hs i hy))
  refine ⟨fun i x ↦ ⟨f i x, hb i x⟩, fun i ↦ (f i).continuous.subtype_mk _, ?_, ?_⟩
  · intro x m
    obtain ⟨i, hi, hx⟩ := hcov x m
    exact ⟨i, hi, Subtype.ext (hone i hx)⟩
  intro x i j hij hi hj
  exact hV i j hij ⟨by_contra fun hx ↦ hi (Subtype.ext (hz i hx)),
    by_contra fun hx ↦ hj (Subtype.ext (hz j hx))⟩

/-- For a proper map to a space with property C, a compatible choice
can be made simultaneously on each fibre. -/
theorem compatible_functions_of_proper (h : HasPropertyC X) {Y : Type*} [TopologicalSpace Y]
    {p : Y → X} (hp : IsProperMap p) {E : ℕ → ℕ → Set Y}
    (ho : ∀ i j, IsOpen (E i j)) (hc : ∀ i y, ∃ j, y ∈ E i j)
    (hm : ∀ i, Monotone (E i)) :
    ∃ u : ℕ → X → I, (∀ i, Continuous (u i)) ∧ (∀ x m, ∃ i ≥ m, u i x = 1) ∧
      ∀ y i j, i < j → u i (p y) ≠ 0 → u j (p y) ≠ 0 → y ∈ E i j := by
  let D (i j : ℕ) := (p '' (E i j)ᶜ)ᶜ
  have hd (i j) : IsOpen (D i j) :=
    (hp.isClosedMap _ (ho i j).isClosed_compl).isOpen_compl
  have hcov (i x) : ∃ j, x ∈ D i j := by
    have hk : IsCompact (p ⁻¹' {x}) := hp.isCompact_preimage isCompact_singleton
    obtain ⟨j, hj⟩ := hk.elim_directed_cover (E i) (ho i)
      (fun y _ ↦ mem_iUnion.mpr (hc i y)) (hm i).directed_le
    refine ⟨j, ?_⟩
    rintro ⟨y, hy, he⟩
    exact hy (hj he)
  have hmono (i) : Monotone (D i) :=
    fun _ _ hle ↦ compl_subset_compl.mpr (image_mono (compl_subset_compl.mpr (hm i hle)))
  obtain ⟨u, hu, he, hs⟩ := h.compatible_functions hd hcov hmono
  refine ⟨u, hu, he, fun y i j hij hi hj ↦ ?_⟩
  exact by_contra fun hy ↦ hs (p y) i j hij hi hj (mem_image_of_mem p hy)

end HasPropertyC

end TopologyByExample
