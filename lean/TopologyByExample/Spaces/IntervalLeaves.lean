/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderTreeCopies
public import TopologyByExample.Theorems.CountableErrors

/-!
# An interval with uncountably many isolated points attached to each point

Every neighbourhood of a point of the interval contains almost all points attached to it, and
all but countably many points of a Euclidean neighbourhood together with everything attached to
them. Countable sets are closed. The attached points make the space semiregular.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- The points of an interval, and uncountably many further points for each of them. -/
inductive IntervalLeaves : Type
  /-- A point of the interval. -/
  | base (y : Icc (0 : ℝ) 5) : IntervalLeaves
  /-- The point with index `a` attached to `y`. -/
  | leaf (y : Icc (0 : ℝ) 5) (a : ℝ) : IntervalLeaves

namespace IntervalLeaves

/-- The projection to the interval. -/
def proj : IntervalLeaves → Icc (0 : ℝ) 5
  | base y => y
  | leaf y _ => y

/-- A set is open if with each point `y` of the interval it contains almost all points attached
to `y`, and all points over a neighbourhood of `y` up to countably many exceptions. -/
instance : TopologicalSpace IntervalLeaves where
  IsOpen W := ∀ y, base y ∈ W → (leaf y ⁻¹' W)ᶜ.Countable ∧
    ∃ V, IsOpen V ∧ y ∈ V ∧ ∃ C : Set (Icc (0 : ℝ) 5), C.Countable ∧
      ∀ x, proj x ∈ V → proj x ∉ C → x ∈ W
  isOpen_univ _ _ := ⟨by simp, univ, isOpen_univ, trivial, ∅, countable_empty,
    fun _ _ _ ↦ trivial⟩
  isOpen_inter U W hU hW y hy := by
    obtain ⟨hA, V, hV, hyV, C, hC, h⟩ := hU y hy.1
    obtain ⟨hA', V', hV', hyV', C', hC', h'⟩ := hW y hy.2
    refine ⟨?_, V ∩ V', hV.inter hV', ⟨hyV, hyV'⟩, C ∪ C',
      hC.union hC', fun x hx hxC ↦ ⟨h x hx.1 fun h ↦ hxC (Or.inl h),
        h' x hx.2 fun h ↦ hxC (Or.inr h)⟩⟩
    rw [preimage_inter, compl_inter]
    exact hA.union hA'
  isOpen_sUnion S hS y := by
    rintro ⟨W, hW, hy⟩
    obtain ⟨hA, V, hV, hyV, C, hC, h⟩ := hS W hW y hy
    exact ⟨hA.mono (compl_subset_compl.mpr (preimage_mono (subset_sUnion_of_mem hW))), V, hV,
      hyV, C, hC, fun x hx hxC ↦ ⟨W, hW, h x hx hxC⟩⟩

theorem isOpen_iff {W : Set IntervalLeaves} : IsOpen W ↔ ∀ y, base y ∈ W →
    (leaf y ⁻¹' W)ᶜ.Countable ∧ ∃ V, IsOpen V ∧ y ∈ V ∧ ∃ C : Set (Icc (0 : ℝ) 5),
      C.Countable ∧ ∀ x, proj x ∈ V → proj x ∉ C → x ∈ W := Iff.rfl

theorem isOpen_leaf (y : Icc (0 : ℝ) 5) (a : ℝ) : IsOpen ({leaf y a} : Set IntervalLeaves) :=
  fun _ h ↦ nomatch h

theorem continuous_proj : Continuous proj :=
  continuous_def.mpr fun V hV _ hy ↦ ⟨countable_empty.mono fun _ ha ↦ ha hy, V, hV, hy, ∅,
    countable_empty,
    fun _ h _ ↦ h⟩

theorem leaf_injective (y : Icc (0 : ℝ) 5) : Function.Injective (leaf y) :=
  fun _ _ h ↦ (leaf.inj h).2

theorem isClosed_of_countable {D : Set IntervalLeaves} (hD : D.Countable) : IsClosed D :=
  ⟨fun y _ ↦ ⟨by
    rw [preimage_compl, compl_compl]
    exact hD.preimage (leaf_injective y), univ, isOpen_univ,
    trivial, proj '' D, hD.image _, fun _ _ h hx ↦ h (mem_image_of_mem _ hx)⟩⟩

theorem uncountable_leaves {A : Set ℝ} (hA : Aᶜ.Countable) : A.Nonempty := by
  by_contra h
  rw [not_nonempty_iff_eq_empty.mp h, compl_empty, countable_univ_iff] at hA
  exact Cardinal.not_countable_real (countable_univ_iff.mpr hA)

instance : T2Space IntervalLeaves := by
  refine ⟨fun x x' h ↦ ?_⟩
  by_cases hp : proj x = proj x'
  · have key (y a) (z : IntervalLeaves) (hz : z ≠ leaf y a) :
        ∃ u v : Set IntervalLeaves, IsOpen u ∧ IsOpen v ∧ leaf y a ∈ u ∧ z ∈ v ∧ Disjoint u v :=
      ⟨{leaf y a}, {leaf y a}ᶜ, isOpen_leaf y a,
        (isClosed_of_countable (countable_singleton _)).isOpen_compl, rfl, hz,
        disjoint_compl_right⟩
    cases x with
    | leaf y a => exact key y a x' h.symm
    | base y =>
      cases x' with
      | base y' => exact (h (congrArg base hp)).elim
      | leaf y' a =>
        obtain ⟨u, v, hu, hv, hx, hx', hd⟩ := key y' a (base y) h
        exact ⟨v, u, hv, hu, hx', hx, hd.symm⟩
  · obtain ⟨u, v, hu, hv, hx, hx', hd⟩ := t2_separation hp
    exact ⟨_, _, hu.preimage continuous_proj, hv.preimage continuous_proj, hx, hx',
      hd.preimage _⟩

theorem countableErrors : CountableErrors proj base := by
  refine ⟨fun _ ↦ rfl, fun y W hW hy ↦ ?_⟩
  obtain ⟨hA, V, hV, hyV, C, hC, h⟩ := hW y hy
  refine ⟨V, hV, hyV, base '' (C \ {y}) ∪ leaf y '' (leaf y ⁻¹' W)ᶜ,
    ((hC.mono sdiff_subset).image _).union (hA.image _), ?_, fun x hx hxC hbC ↦ ?_⟩
  · rintro (⟨z, hz, h⟩ | ⟨a, -, h⟩)
    · exact hz.2 (base.inj h)
    · cases h
  by_cases hxy : proj x = y
  · cases x with
    | base z => exact (show z = y from hxy) ▸ hy
    | leaf z a =>
      obtain rfl : z = y := hxy
      by_contra ha
      exact hxC (Or.inr (mem_image_of_mem _ ha))
  · exact h x hx fun hc ↦ hbC (Or.inl (mem_image_of_mem _ ⟨hc, hxy⟩))

instance anticompact : AnticompactSpace IntervalLeaves :=
  have : CountableSetsClosed IntervalLeaves := ⟨fun _ ↦ isClosed_of_countable⟩
  ⟨fun _ hK ↦ CountableSetsClosed.finite hK.isCountablyCompact⟩

theorem strategicKMenger : CoverGames.Wins .compact .fin .history IntervalLeaves :=
  have : Nonempty IntervalLeaves := ⟨base ⟨0, by norm_num⟩⟩
  countableErrors.strategicKMenger fun A hA ↦ AnticompactSpace.finite_of_isCompact A hA

theorem not_rothberger : ¬CoverGames.Wins .point .one .sequence IntervalLeaves :=
  CoverGames.not_rothberger_of_interval (continuous_subtypeVal.comp continuous_proj)
    fun t ht ↦ ⟨base ⟨t, ht⟩, rfl⟩

instance : StronglyChoquetSpace IntervalLeaves := by
  have : Nonempty (Icc (0 : ℝ) 5) := ⟨⟨0, by norm_num⟩⟩
  refine .of_countable_errors base (fun _ _ ↦ base.inj)
    (fun | base _ => 1 | leaf _ _ => 0) (fun | base _ => univ | leaf y a => {leaf y a})
    (fun x ↦ ?_) (fun x z hz ↦ ?_) (fun y W hW ↦ ?_)
    fun y V hV ↦ ⟨proj ⁻¹' V, continuous_proj.continuousAt hV, fun _ h ↦ h⟩
  · cases x with
    | base y => exact Filter.univ_mem
    | leaf y a => exact (isOpen_leaf y a).mem_nhds rfl
  · cases x with
    | base y =>
      cases z with
      | base z => exact Or.inr (Or.inr ⟨⟨y, rfl⟩, ⟨z, rfl⟩, le_rfl⟩)
      | leaf z a => exact Or.inr (Or.inl one_pos)
    | leaf y a => exact Or.inl hz
  · obtain ⟨W', hW', hWo, hy⟩ := mem_nhds_iff.mp hW
    obtain ⟨-, V, hV, hyV, C, hC, h⟩ := hWo y hy
    exact ⟨V, hV.mem_nhds hyV, C, hC, fun z hz hzC ↦ hW' (h (base z) hz hzC)⟩

instance : SemiregularSpace IntervalLeaves := by
  refine semiregularSpace_of_isolated (range fun p : Icc (0 : ℝ) 5 × ℝ ↦ leaf p.1 p.2) ?_
    fun x U hU hx ↦ ?_
  · rintro _ ⟨p, rfl⟩
    exact isOpen_leaf _ _
  cases x with
  | leaf y a =>
    refine ⟨{leaf y a}, isOpen_leaf y a, rfl, singleton_subset_iff.mpr hx, fun c hc ↦ ?_⟩
    cases c with
    | leaf z b => exact subset_closure ⟨⟨(z, b), rfl⟩, fun h ↦ hc (mem_singleton_iff.mp h ▸ hx)⟩
    | base z =>
      refine mem_closure_iff.mpr fun W hW hz ↦ ?_
      obtain ⟨b, hb, hba⟩ := uncountable_leaves (A := {b | leaf z b ∈ W} \ {a}) (by
        rw [sdiff_eq, compl_inter, compl_compl]
        exact (hW z hz).1.union (countable_singleton a))
      exact ⟨leaf z b, hb, ⟨(z, b), rfl⟩, fun h ↦ hba (leaf.inj h).2⟩
  | base y =>
    obtain ⟨hA, V, hV, hyV, C, hC, h⟩ := hU y hx
    refine ⟨{x | x ∈ U ∧ (proj x = y ∨ proj x ∈ V ∧ proj x ∉ C)}, fun z hz ↦ ?_,
      ⟨hx, Or.inl rfl⟩, fun _ h ↦ h.1, fun c hc ↦ ?_⟩
    · have hzV : z ∈ V := hz.2.elim (fun h ↦ (show z = y from h) ▸ hyV) fun h ↦ h.1
      refine ⟨(hU z hz.1).1.mono (compl_subset_compl.mpr
        (show leaf z ⁻¹' U ⊆ _ from fun a h ↦ ⟨h, hz.2⟩)), V, hV, hzV, C, hC,
        fun x hx hxC ↦ ⟨h x hx hxC, Or.inr ⟨hx, hxC⟩⟩⟩
    · cases c with
      | leaf z b => exact subset_closure ⟨⟨(z, b), rfl⟩, fun h ↦ hc h.1⟩
      | base z =>
        refine mem_closure_iff.mpr fun W hW hz ↦ ?_
        obtain ⟨b, hb⟩ := uncountable_leaves (A := {b | leaf z b ∈ W}) (hW z hz).1
        refine ⟨leaf z b, hb, ⟨(z, b), rfl⟩, ?_⟩
        rintro ⟨-, h' | h'⟩
        · exact hc ((show z = y from h') ▸ hx)
        · exact hc (h (base z) h'.1 h'.2)

theorem not_nowhereLocallyCompactSpace : ¬NowhereLocallyCompactSpace IntervalLeaves := fun h ↦ by
  have h0 := h.out _ (isCompact_singleton (x := leaf ⟨0, by norm_num⟩ 0))
  rw [(isOpen_leaf _ _).interior_eq] at h0
  exact (singleton_nonempty _).ne_empty h0

end IntervalLeaves

end TopologyByExample
