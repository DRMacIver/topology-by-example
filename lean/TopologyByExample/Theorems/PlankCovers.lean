/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Refinements

/-!
# Covers of the Thomas plank

The rows and columns give two open subspaces, each a disjoint sum
of Fort spaces. Shrink on these two subspaces independently. The
countable set of rows also lets us remove one row at a time from
the column shrinking.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section

open Set Topology

namespace TopologyByExample.ThomasPlank

open _root_.OnePoint

private abbrev R := WithDiscreteTopology ℝ

private def col (x : R) (k : OnePoint ℕ) : ThomasPlank := ⟨(↑x, k), by simp⟩

/-- An open shrinking on one Fort space. Give each point to one index,
with priority given to the index chosen at infinity. -/
private theorem shrink_fort {A I : Type*} [TopologicalSpace A] [DiscreteTopology A]
    (U : I → Set (OnePoint A)) (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ V : I → Set (OnePoint A), (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧
      (∀ x, ∃ i, x ∈ V i) ∧ ∀ x, {i | x ∈ V i}.Subsingleton := by
  classical
  choose f hf using hc
  let g := fun x ↦ if x ∈ U (f ∞) then f ∞ else f x
  have hg (x) : x ∈ U (g x) := by
    unfold g
    split
    · assumption
    exact hf x
  refine ⟨fun i ↦ {x | g x = i}, ?_, fun i x hx ↦ (show g x = i from hx) ▸ hg x,
    fun x ↦ ⟨g x, rfl⟩, fun x i hi j hj ↦ (show g x = i from hi).symm.trans hj⟩
  intro i
  by_cases h : i = f ∞
  · subst i
    have he : {x | g x = f ∞} = U (f ∞) := by
      ext x
      exact ⟨fun hx ↦ (show g x = f ∞ from hx) ▸ hg x, fun hx ↦ ite_eq_left hx⟩
    change IsOpen {x | g x = f ∞}
    rw [he]
    exact ho _
  apply (OnePoint.isOpen_iff_of_notMem ?_).mpr (isOpen_discrete _)
  exact fun hx ↦ h ((show g ∞ = i from hx).symm.trans (ite_eq_left (hf ∞)))

/-- Shrink independently on the open, disjoint copies of a Fort space. -/
private theorem shrink_slices {A J I : Type*} [TopologicalSpace A] [DiscreteTopology A]
    (e : J → OnePoint A → ThomasPlank) (he : ∀ j, IsOpenEmbedding (e j))
    (hj : ∀ j k a b, e j a = e k b → j = k)
    (U : I → Set ThomasPlank) (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ V : I → Set ThomasPlank, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧
      (∀ x, (∃ i, x ∈ V i) ↔ ∃ j a, x = e j a) ∧ ∀ x, {i | x ∈ V i}.Subsingleton := by
  choose W hw hl hcov hs using fun j ↦ shrink_fort (fun i ↦ e j ⁻¹' U i)
    (fun i ↦ (ho i).preimage (he j).continuous) (fun a ↦ hc (e j a))
  refine ⟨fun i ↦ ⋃ j, e j '' W j i, fun i ↦ isOpen_iUnion fun j ↦
    (he j).isOpenMap _ (hw j i), ?_, ?_, ?_⟩
  · exact fun i ↦ iUnion_subset fun j ↦ image_subset_iff.mpr (hl j i)
  · intro x
    constructor
    · rintro ⟨i, hi⟩
      obtain ⟨j, a, _, rfl⟩ := mem_iUnion.mp hi
      exact ⟨j, a, rfl⟩
    rintro ⟨j, a, rfl⟩
    obtain ⟨i, hi⟩ := hcov j a
    exact ⟨i, mem_iUnion.mpr ⟨j, a, hi, rfl⟩⟩
  intro x i hi l hl'
  obtain ⟨j, a, ha, rfl⟩ := mem_iUnion.mp hi
  obtain ⟨k, b, hb, hb'⟩ := mem_iUnion.mp hl'
  obtain rfl := hj _ _ _ _ hb'
  obtain rfl := (he _).injective hb'
  exact hs _ _ ha hb

/-- The two disjoint shrinkings cover exactly the row and column layers. -/
private theorem layers {I : Type*} (U : I → Set ThomasPlank) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ V W : I → Set ThomasPlank, (∀ i, IsOpen (V i) ∧ IsOpen (W i)) ∧
      (∀ i, V i ⊆ U i ∧ W i ⊆ U i) ∧
      (∀ x, (∃ i, x ∈ V i) ↔ x.val.2 ≠ ∞) ∧ (∀ x, (∃ i, x ∈ W i) ↔ x.val.1 ≠ ∞) ∧
      ∀ x, {i | x ∈ V i}.Subsingleton ∧ {i | x ∈ W i}.Subsingleton := by
  obtain ⟨V, hv, hl, hcV, hv'⟩ := shrink_slices (fun n z ↦ mkNat z n) isOpenEmbedding_mkNat
    (fun _ _ _ _ h ↦ OnePoint.coe_injective (congrArg (fun x : ThomasPlank ↦ x.val.2) h))
    U ho hc
  obtain ⟨W, hw, hm, hcW, hw'⟩ := shrink_slices col isOpenEmbedding_mkCoe
    (fun _ _ _ _ h ↦ OnePoint.coe_injective (congrArg (fun x : ThomasPlank ↦ x.val.1) h))
    U ho hc
  refine ⟨V, W, fun i ↦ ⟨hv i, hw i⟩, fun i ↦ ⟨hl i, hm i⟩, ?_, ?_, fun x ↦ ⟨hv' x, hw' x⟩⟩
  · rintro ⟨⟨a,b⟩, h⟩
    rw [hcV]
    induction b using OnePoint.rec <;> simp [mkNat, Subtype.ext_iff]
  rintro ⟨⟨a,b⟩, h⟩
  rw [hcW]
  induction a using OnePoint.rec <;> simp [col, Subtype.ext_iff]

/-- One set per layer through each point suffices. -/
theorem dimAtMostOne : DimAtMostOneSpace ThomasPlank := by
  constructor
  intro m U ho hc
  obtain ⟨V, W, hop, hs, hv, hw, ht⟩ := layers U ho
    (fun x ↦ mem_iUnion.mp (hc.symm ▸ mem_univ x))
  refine ⟨fun i ↦ V i ∪ W i, fun i ↦ (hop i).1.union (hop i).2,
    fun i ↦ union_subset (hs i).1 (hs i).2, eq_univ_of_forall ?_, ?_⟩
  · intro x
    apply mem_iUnion.mpr
    by_cases h : x.val.2 = ∞
    · have hh : x.val.1 ≠ ∞ := fun h' ↦ x.property (Prod.ext h' h)
      exact ((hw x).mpr hh).imp fun _ hx ↦ Or.inr hx
    exact ((hv x).mpr h).imp fun _ hx ↦ Or.inl hx
  intro x
  exact (ncard_union_le {i | x ∈ V i} {i | x ∈ W i}).trans
    (Nat.add_le_add (ncard_le_one_iff_subsingleton.mpr (ht x).1)
      (ncard_le_one_iff_subsingleton.mpr (ht x).2))

/-- At stage n omit row n from the column shrinking. On this row only the row
shrinking is visible, and on the top edge only the column shrinking is visible. -/
theorem subparacompact : SubparacompactSpace ThomasPlank := by
  constructor
  intro U ho hc
  let A : U → Set ThomasPlank := Subtype.val
  obtain ⟨V, W, hop, hs, hv, hw, ht⟩ := layers A (fun i ↦ ho _ i.property) (by
    intro x
    obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ x)
    exact ⟨⟨u, hu⟩, hx⟩)
  let L (n : ℕ) := {x : ThomasPlank | x.val.2 = (n : OnePoint ℕ)}
  have hl (n) : IsClosed (L n) :=
    isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)
  let B (n : ℕ) (i : U) := V i ∪ (W i \ L n)
  refine ⟨fun n ↦ range (B n), fun n ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact (hop i).1.union ((hop i).2.sdiff (hl n))
  · apply eq_univ_of_forall
    intro x
    apply mem_sUnion.mpr
    by_cases h : x.val.2 = ∞
    · have hh : x.val.1 ≠ ∞ := fun h' ↦ x.property (Prod.ext h' h)
      obtain ⟨i, hi⟩ := (hw x).mpr hh
      exact ⟨_, mem_range_self i, Or.inr ⟨hi, fun hx ↦ OnePoint.coe_ne_infty n
        ((show x.val.2 = (n : OnePoint ℕ) from hx).symm.trans h)⟩⟩
    obtain ⟨i, hi⟩ := (hv x).mpr h
    exact ⟨_, mem_range_self i, Or.inl hi⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨_, i.property, union_subset (hs i).1 (sdiff_subset.trans (hs i).2)⟩
  intro x
  by_cases h : x.val.2 = ∞
  · have hn (i) : x ∉ V i := fun hi ↦ (hv x).mp ⟨i, hi⟩ h
    refine ⟨0, ?_⟩
    rintro _ ⟨⟨i, rfl⟩, hi⟩ _ ⟨⟨j, rfl⟩, hj⟩
    exact congrArg _ ((ht x).2 (hi.resolve_left (hn i)).1 (hj.resolve_left (hn j)).1)
  obtain ⟨n, hn⟩ := OnePoint.ne_infty_iff_exists.mp h
  have hx : x ∈ L n := hn.symm
  refine ⟨n, ?_⟩
  rintro _ ⟨⟨i, rfl⟩, hi⟩ _ ⟨⟨j, rfl⟩, hj⟩
  exact congrArg _ ((ht x).1 (hi.resolve_right fun h ↦ h.2 hx)
    (hj.resolve_right fun h ↦ h.2 hx))

private theorem isolated (x : ThomasPlank) (ha : x.val.1 ≠ ∞) (hb : x.val.2 ≠ ∞) :
    IsOpen ({x} : Set ThomasPlank) := by
  obtain ⟨a, ha⟩ := OnePoint.ne_infty_iff_exists.mp ha
  obtain ⟨b, hb⟩ := OnePoint.ne_infty_iff_exists.mp hb
  have he : {x} = (Subtype.val : ThomasPlank → _) ⁻¹'
      (({↑a} : Set (OnePoint R)) ×ˢ ({↑b} : Set (OnePoint ℕ))) := by
    ext y
    simp only [mem_singleton_iff, mem_preimage, mem_prod, ha, hb, Subtype.ext_iff, Prod.ext_iff]
  rw [he]
  exact ((FortSpaces.isOpen_singleton_coe a).prod
    (FortSpaces.isOpen_singleton_coe b)).preimage continuous_subtypeVal

/-- Only the two edges survive the first derivative. Each of their points is
then isolated in its row or in its column. -/
theorem finiteRank : FiniteCantorBendixsonRankSpace ThomasPlank := by
  have edge (x : ThomasPlank) (hx : x ∈ cbDerivedSet univ) : x.val.1 = ∞ ∨ x.val.2 = ∞ := by
    by_contra! h
    obtain ⟨y, rfl, _, hn⟩ := mem_closure_iff.mp hx.2 _ (isolated x h.1 h.2) rfl
    exact hn rfl
  refine ⟨2, eq_empty_of_forall_notMem ?_⟩
  intro x hx
  change x ∈ cbDerivedSet (cbDerivedSet univ) at hx
  rcases edge x hx.1 with ha | hb
  · have hb : x.val.2 ≠ ∞ := fun h ↦ x.property (Prod.ext ha h)
    obtain ⟨n, hn⟩ := OnePoint.ne_infty_iff_exists.mp hb
    have ho : IsOpen {z : ThomasPlank | z.val.2 = (n : OnePoint ℕ)} :=
      (FortSpaces.isOpen_singleton_coe n).preimage (continuous_snd.comp continuous_subtypeVal)
    obtain ⟨y, hy, hd, hne⟩ := mem_closure_iff.mp hx.2 _ ho hn.symm
    have he := (show y.val.2 = (n : OnePoint ℕ) from hy).trans hn
    exact hne (Subtype.ext (Prod.ext (((edge y hd).resolve_right (he ▸ hb)).trans ha.symm) he))
  have ha : x.val.1 ≠ ∞ := fun h ↦ x.property (Prod.ext h hb)
  obtain ⟨a, he⟩ := OnePoint.ne_infty_iff_exists.mp ha
  have ho : IsOpen {z : ThomasPlank | z.val.1 = (a : OnePoint R)} :=
    (FortSpaces.isOpen_singleton_coe a).preimage (continuous_fst.comp continuous_subtypeVal)
  obtain ⟨y, hy, hd, hne⟩ := mem_closure_iff.mp hx.2 _ ho he.symm
  have hyx := (show y.val.1 = (a : OnePoint R) from hy).trans he
  exact hne (Subtype.ext (Prod.ext hyx (((edge y hd).resolve_left (hyx ▸ ha)).trans hb.symm)))

private theorem exceptional {g : OnePoint R → ℝ} (hg : Continuous g) :
    {x : R | g x ≠ g ∞}.Countable := by
  let U (k : ℕ) := g ⁻¹' Metric.ball (g ∞) (1 / ((k : ℝ) + 1))
  have hc (k : ℕ) : (((↑) : R → OnePoint R) ⁻¹' U k)ᶜ.Countable := by
    have hi : ∞ ∈ U k := Metric.mem_ball_self (by positivity)
    have ho : IsOpen (U k) := Metric.isOpen_ball.preimage hg
    exact ((OnePoint.isOpen_iff_of_mem hi).mp ho).2.finite_of_discrete.countable
  refine (countable_iUnion hc).mono ?_
  intro x hx
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt (dist_pos.mpr (show g x ≠ g ∞ from hx))
  exact mem_iUnion.mpr ⟨k, fun h ↦ hk.not_ge (Metric.mem_ball.mp h).le⟩

/-- Outside a countable set of columns, every real-valued continuous function
agrees on all the columns, including their endpoints. -/
theorem stronglyZeroDimensional : StronglyZeroDimensionalSpace ThomasPlank := by
  apply strong_of_countable_nonisolated_image
  intro f hf
  let E := ⋃ n : ℕ, {x : R | f (mkNat x n) ≠ f (mkNat ∞ n)}
  have hc : E.Countable := countable_iUnion fun n ↦ exceptional (hf.comp (continuous_mkNat n))
  obtain ⟨a, ha⟩ : ∃ a, a ∉ E := by
    by_contra! h
    exact not_countable_univ (hc.mono fun x _ ↦ h x)
  have agree (x : R) (hx : x ∉ E) : f (col x ∞) = f (col a ∞) := by
    have h (b : R) (hb : b ∉ E) (n : ℕ) : f (mkNat b n) = f (mkNat ∞ n) :=
      by_contra fun hn ↦ hb (mem_iUnion.mpr ⟨n, hn⟩)
    have he : f ∘ col x = f ∘ col a := OnePoint.denseRange_coe.equalizer
      (hf.comp (continuous_mkCoe x)) (hf.comp (continuous_mkCoe a))
      (funext fun n ↦ (h x hx n).trans (h a ha n).symm)
    exact congrFun he ∞
  refine ((countable_range (fun n ↦ f (mkNat ∞ n))).union
    ((hc.image (fun x ↦ f (col x ∞))).insert (f (col a ∞)))).mono ?_
  rintro _ ⟨x, hx, rfl⟩
  by_cases h : x.val.2 = ∞
  · have hn : x.val.1 ≠ ∞ := fun ha ↦ x.property (Prod.ext ha h)
    obtain ⟨b, hb⟩ := OnePoint.ne_infty_iff_exists.mp hn
    rw [show x = col b ∞ from Subtype.ext (Prod.ext hb.symm h)]
    by_cases he : b ∈ E
    · exact Or.inr (Or.inr ⟨b, he, rfl⟩)
    exact Or.inr (Or.inl (agree b he))
  obtain ⟨n, hn⟩ := OnePoint.ne_infty_iff_exists.mp h
  have he : x.val.1 = ∞ := by_contra fun ha ↦ hx (isolated x ha h)
  exact Or.inl ⟨n, congrArg f (Subtype.ext (Prod.ext he.symm hn))⟩

end TopologyByExample.ThomasPlank
