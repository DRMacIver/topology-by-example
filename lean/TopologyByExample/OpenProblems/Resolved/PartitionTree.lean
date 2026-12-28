/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.LeafBundle022
import TopologyByExample.Spaces.OmegaOne

/-!
# Ordered spaces of countable cellularity are hereditarily monotonically Lindelöf

Let `X` be a generalized ordered space with the countable chain condition. Then `X` is
hereditarily Lindelöf and has no uncountable well-ordered or reversely well-ordered subset. Cut
`X` repeatedly into two convex pieces, taking intersections at limit steps. This gives a tree of
convex sets in which every point `x` has a decreasing sequence of nodes reaching `{x}` after
countably many steps. The interiors of the nodes, their intersections with open rays, and countable
neighbourhood bases at the cut points form a base of `X`.

For an open cover of a subspace `Y`, only countably many nodes are not contained in a member of
the cover, and only countably many are maximal among those which are. For each of the former select
countably many of the associated basic sets, using countable cofinality, and take the interiors of
the latter. This choice depends on the cover monotonically, so `Y` is monotonically Lindelöf.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.PartitionTree

/-! ### The tree -/

section Tree

variable {X : Type} [LinearOrder X]

/-- The set contains a point that is not its least element. -/
private def Splits (u : Set X) : Prop := ∃ p ∈ u, ∃ y ∈ u, y < p

open Classical in
/-- A point of the set that is not its least element, if there is one. -/
private noncomputable def cut [Nonempty X] (u : Set X) : X :=
  if h : Splits u then h.choose else Classical.arbitrary X

variable [Nonempty X]

private theorem cut_mem {u : Set X} (h : Splits u) : cut u ∈ u := by
  rw [cut, dite_eq_left h]
  exact h.choose_spec.1

private theorem exists_lt_cut {u : Set X} (h : Splits u) : ∃ y ∈ u, y < cut u := by
  rw [cut, dite_eq_left h]
  exact h.choose_spec.2

/-- One of the two pieces of a set, described by a truth value. -/
private def part (u : Set X) (P : Prop) : Set X := {y ∈ u | Splits u → (cut u ≤ y ↔ P)}

/-- The piece of the set `u` that contains the point `x`. -/
private def half (x : X) (u : Set X) : Set X := part u (cut u ≤ x)

private theorem half_subset (x : X) (u : Set X) : half x u ⊆ u := fun _ h => h.1

private theorem self_mem_half {x : X} {u : Set X} (h : x ∈ u) : x ∈ half x u :=
  ⟨h, fun _ => Iff.rfl⟩

private theorem half_congr {x y : X} {u : Set X} (h : y ∈ half x u) : half y u = half x u := by
  ext z
  refine and_congr_right fun _ => ⟨fun hz hs => (hz hs).trans (h.2 hs),
    fun hz hs => (hz hs).trans (h.2 hs).symm⟩

private theorem ordConnected_half (x : X) {u : Set X} (h : OrdConnected u) :
    OrdConnected (half x u) := by
  refine ⟨fun a ha b hb c hc => ⟨h.out ha.1 hb.1 hc, fun hs => ?_⟩⟩
  exact ⟨fun h' => (hb.2 hs).mp (h'.trans hc.2), fun h' => ((ha.2 hs).mpr h').trans hc.1⟩

/-- The nodes containing the point `x`, indexed by their level. -/
private noncomputable def node (x : X) : OmegaOne → Set X :=
  (wellFounded_lt (α := OmegaOne)).fix fun ξ ih => ⋂ η : Iio ξ, half x (ih η.val η.property)

private theorem node_eq (x : X) (ξ : OmegaOne) :
    node x ξ = ⋂ η : Iio ξ, half x (node x η.val) :=
  WellFounded.fix_eq _ _ _

private theorem mem_node_iff {x y : X} {ξ : OmegaOne} :
    y ∈ node x ξ ↔ ∀ η < ξ, y ∈ half x (node x η) := by
  rw [node_eq]
  simp

private theorem node_subset_half (x : X) {η ξ : OmegaOne} (h : η < ξ) :
    node x ξ ⊆ half x (node x η) := fun _ hy => mem_node_iff.mp hy η h

private theorem node_anti (x : X) : Antitone (node x) := by
  intro η ξ h
  rcases h.lt_or_eq with h | rfl
  · exact (node_subset_half x h).trans (half_subset x _)
  · exact Subset.rfl

private theorem self_mem_node (x : X) (ξ : OmegaOne) : x ∈ node x ξ := by
  induction ξ using WellFoundedLT.induction with
  | _ ξ ih => exact mem_node_iff.mpr fun η hη => self_mem_half (ih η hη)

private theorem ordConnected_node (x : X) (ξ : OmegaOne) : OrdConnected (node x ξ) := by
  induction ξ using WellFoundedLT.induction with
  | _ ξ ih =>
    rw [node_eq]
    exact ordConnected_iInter fun η => ordConnected_half x (ih η.val η.property)

private theorem node_congr {x y : X} {ξ : OmegaOne} (h : y ∈ node x ξ) : node y ξ = node x ξ := by
  induction ξ using WellFoundedLT.induction with
  | _ ξ ih =>
    rw [node_eq y, node_eq x]
    refine iInter_congr fun η => ?_
    have h1 := node_subset_half x η.property h
    rw [ih η.val η.property (half_subset _ _ h1), half_congr h1]

private theorem node_succ (x : X) {ν ξ : OmegaOne} (hν : ν < ξ) (h : ∀ η < ξ, η ≤ ν) :
    node x ξ = half x (node x ν) := by
  refine Subset.antisymm (node_subset_half x hν) fun y hy => mem_node_iff.mpr fun η hη => ?_
  rcases (h η hη).lt_or_eq with h' | rfl
  · exact node_subset_half x h' (half_subset _ _ hy)
  · exact hy

private theorem mem_node_limit {x y : X} {ξ : OmegaOne} (h : ¬ ∃ ν < ξ, ∀ η < ξ, η ≤ ν)
    (hy : ∀ η < ξ, y ∈ node x η) : y ∈ node x ξ := by
  refine mem_node_iff.mpr fun η hη => ?_
  push Not at h
  obtain ⟨η', h1, h2⟩ := h η hη
  exact node_subset_half x h2 (hy η' h1)

/-- Every subset has countable cofinal and coinitial subsets. -/
private structure CountableEnds (X : Type) [LinearOrder X] : Prop where
  cof : ∀ A : Set X, ∃ S ⊆ A, S.Countable ∧ ∀ x ∈ A, ∃ s ∈ S, x ≤ s
  coin : ∀ A : Set X, ∃ S ⊆ A, S.Countable ∧ ∀ x ∈ A, ∃ s ∈ S, s ≤ x

private theorem countable_of_strictMono {Z : Type} [LinearOrder Z]
    (hc : ∀ A : Set Z, ∃ S ⊆ A, S.Countable ∧ ∀ x ∈ A, ∃ s ∈ S, x ≤ s) (p : OmegaOne → Z)
    (E : Set OmegaOne) (hE : ∀ η ∈ E, ∀ ξ ∈ E, η < ξ → p η < p ξ) : E.Countable := by
  obtain ⟨S, hS, hSc, hSe⟩ := hc (p '' E)
  have h (s : S) : ∃ ξ ∈ E, p ξ = s.val := hS s.property
  choose e he hpe using h
  have := hSc.to_subtype
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range e)
  refine (OmegaOne.countable_Iic b).mono fun ξ hξ => ?_
  by_contra hbξ
  obtain ⟨s, hs, hle⟩ := hSe (p ξ) (mem_image_of_mem p hξ)
  have h1 : e ⟨s, hs⟩ < ξ := (hb (mem_range_self _)).trans_lt (not_le.mp hbξ)
  have h2 := hE _ (he ⟨s, hs⟩) ξ hξ h1
  rw [hpe] at h2
  exact h2.not_ge hle

private theorem splits_of_ne {x : X} {ξ : OmegaOne} (h : node x ξ ≠ {x}) :
    Splits (node x ξ) := by
  obtain ⟨y, hy, hne⟩ : ∃ y ∈ node x ξ, y ≠ x := by
    by_contra! h'
    exact h (Subset.antisymm h' (singleton_subset_iff.mpr (self_mem_node x ξ)))
  rcases lt_or_gt_of_ne hne with h' | h'
  · exact ⟨x, self_mem_node x ξ, y, hy, h'⟩
  · exact ⟨y, hy, x, self_mem_node x ξ, h'⟩

private theorem exists_singleton (hX : CountableEnds X) (x : X) : ∃ ξ, node x ξ = {x} := by
  by_contra! hn
  have hs (ξ : OmegaOne) : Splits (node x ξ) := splits_of_ne (hn ξ)
  let p : OmegaOne → X := fun ξ => cut (node x ξ)
  let E : Set OmegaOne := {ξ | p ξ ≤ x}
  have h1 : E.Countable := by
    refine countable_of_strictMono hX.cof p E fun η hη ξ _ h => ?_
    obtain ⟨y, hy, hyp⟩ := exists_lt_cut (hs ξ)
    exact (((node_subset_half x h hy).2 (hs η)).mpr hη).trans_lt hyp
  have h2 : Eᶜ.Countable := by
    refine countable_of_strictMono (Z := Xᵒᵈ) hX.coin p Eᶜ fun η hη ξ _ h => ?_
    have h3 := (node_subset_half x h (cut_mem (hs ξ))).2 (hs η)
    exact (not_le.mp (mt h3.mp hη) : p ξ < p η)
  exact not_countable_univ (α := OmegaOne) (union_compl_self E ▸ h1.union h2)

private theorem countable_nodes (hX : CountableEnds X) (x : X) : (range (node x)).Countable := by
  obtain ⟨ξ, hξ⟩ := exists_singleton hX x
  refine ((OmegaOne.countable_Iic ξ).image (node x)).mono ?_
  rintro _ ⟨η, rfl⟩
  rcases le_total η ξ with h | h
  · exact ⟨η, h, rfl⟩
  · refine ⟨ξ, mem_Iic.mpr le_rfl, Subset.antisymm ?_ (node_anti x h)⟩
    rw [hξ]
    exact singleton_subset_iff.mpr (self_mem_node x η)

end Tree

/-! ### The base -/

section Base

variable {X : Type} [TopologicalSpace X] [LinearOrder X]

/-- The convex neighbourhoods form a base and the open rays are open. -/
private structure Convex (X : Type) [TopologicalSpace X] [LinearOrder X] : Prop where
  basis : ∀ x : X, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, OrdConnected V ∧ V ⊆ U
  lower : ∀ a : X, IsOpen (Iio a)
  upper : ∀ a : X, IsOpen (Ioi a)

/-- The basic sets attached to a set `v`, given a sequence `K` of further subsets. -/
private def Piece (v : Set X) (K : ℕ → Set X) (J : Set X) : Prop :=
  J = interior v ∨ (∃ r, J = interior v ∩ Iio r) ∨ (∃ r, J = interior v ∩ Ioi r) ∨
    (∃ r, IsOpen (Iic r) ∧ J = interior v ∩ Iic r) ∨
    (∃ r, IsOpen (Ici r) ∧ J = interior v ∩ Ici r) ∨ ∃ n, J = K n

private theorem Piece.isOpen (h : Convex X) {v : Set X} {K : ℕ → Set X}
    (hK : ∀ n, IsOpen (K n) ∧ K n ⊆ interior v) {J : Set X} (hJ : Piece v K J) :
    IsOpen J ∧ J ⊆ interior v := by
  rcases hJ with rfl | ⟨r, rfl⟩ | ⟨r, rfl⟩ | ⟨r, hr, rfl⟩ | ⟨r, hr, rfl⟩ | ⟨n, rfl⟩
  · exact ⟨isOpen_interior, Subset.rfl⟩
  · exact ⟨isOpen_interior.inter (h.lower r), inter_subset_left⟩
  · exact ⟨isOpen_interior.inter (h.upper r), inter_subset_left⟩
  · exact ⟨isOpen_interior.inter hr, inter_subset_left⟩
  · exact ⟨isOpen_interior.inter hr, inter_subset_left⟩
  · exact hK n

/-- Every family of basic sets of a node has a countable subfamily that dominates it. -/
private theorem exists_dominating (hX : CountableEnds X) (v : Set X) (K : ℕ → Set X)
    (F : Set (Set X)) (hF : ∀ J ∈ F, Piece v K J) :
    ∃ G ⊆ F, G.Countable ∧ ∀ J ∈ F, ∃ J' ∈ G, J ⊆ J' := by
  obtain ⟨A, hA, hAc, hAe⟩ := hX.cof {r | interior v ∩ Iio r ∈ F}
  obtain ⟨B, hB, hBc, hBe⟩ := hX.coin {r | interior v ∩ Ioi r ∈ F}
  obtain ⟨C, hC, hCc, hCe⟩ := hX.cof {r | interior v ∩ Iic r ∈ F}
  obtain ⟨D, hD, hDc, hDe⟩ := hX.coin {r | interior v ∩ Ici r ∈ F}
  refine ⟨(F ∩ insert (interior v) (range K)) ∪ ((fun r => interior v ∩ Iio r) '' A ∪
    ((fun r => interior v ∩ Ioi r) '' B ∪ ((fun r => interior v ∩ Iic r) '' C ∪
      (fun r => interior v ∩ Ici r) '' D))), ?_, ?_, fun J hJ => ?_⟩
  · refine union_subset inter_subset_left (union_subset ?_ (union_subset ?_ (union_subset ?_ ?_)))
    · exact image_subset_iff.mpr hA
    · exact image_subset_iff.mpr hB
    · exact image_subset_iff.mpr hC
    · exact image_subset_iff.mpr hD
  · exact (((countable_range K).insert _).mono inter_subset_right).union ((hAc.image _).union
      ((hBc.image _).union ((hCc.image _).union (hDc.image _))))
  · rcases hF J hJ with rfl | ⟨r, rfl⟩ | ⟨r, rfl⟩ | ⟨r, hr, rfl⟩ | ⟨r, hr, rfl⟩ | ⟨n, rfl⟩
    · exact ⟨_, Or.inl ⟨hJ, Or.inl rfl⟩, Subset.rfl⟩
    · obtain ⟨s, hs, hrs⟩ := hAe r hJ
      exact ⟨_, Or.inr (Or.inl ⟨s, hs, rfl⟩), inter_subset_inter_right _ (Iio_subset_Iio hrs)⟩
    · obtain ⟨s, hs, hrs⟩ := hBe r hJ
      exact ⟨_, Or.inr (Or.inr (Or.inl ⟨s, hs, rfl⟩)),
        inter_subset_inter_right _ (Ioi_subset_Ioi hrs)⟩
    · obtain ⟨s, hs, hrs⟩ := hCe r hJ
      exact ⟨_, Or.inr (Or.inr (Or.inr (Or.inl ⟨s, hs, rfl⟩))),
        inter_subset_inter_right _ (Iic_subset_Iic.mpr hrs)⟩
    · obtain ⟨s, hs, hrs⟩ := hDe r hJ
      exact ⟨_, Or.inr (Or.inr (Or.inr (Or.inr ⟨s, hs, rfl⟩))),
        inter_subset_inter_right _ (Ici_subset_Ici.mpr hrs)⟩
    · exact ⟨_, Or.inl ⟨hJ, Or.inr ⟨n, rfl⟩⟩, Subset.rfl⟩

private theorem isOpen_Iic_of_nhds (h : Convex X) {x : X} {V : Set X} (hV : V ∈ 𝓝 x)
    (hx : ∀ y ∈ V, y ≤ x) : IsOpen (Iic x) := by
  refine isOpen_iff_mem_nhds.mpr fun y hy => ?_
  rcases (mem_Iic.mp hy).lt_or_eq with h' | rfl
  · exact mem_of_superset ((h.lower x).mem_nhds h') Iio_subset_Iic_self
  · exact mem_of_superset hV hx

private theorem Convex.dual (h : Convex X) : Convex Xᵒᵈ where
  basis x U hU := by
    obtain ⟨V, hV, hc, hVU⟩ := h.basis (OrderDual.ofDual x) U hU
    exact ⟨V, hV, hc.dual, hVU⟩
  lower a := h.upper (OrderDual.ofDual a)
  upper a := h.lower (OrderDual.ofDual a)

/-- The conclusion of the limit step. -/
private def Limit (u : OmegaOne → Set X) (μ : OmegaOne) (x : X) (V : Set X) : Prop :=
  ∃ η < μ, ∃ J ⊆ V, x ∈ J ∧ (J = interior (u η) ∨ (∃ r, J = interior (u η) ∩ Iio r) ∨
    (∃ r, J = interior (u η) ∩ Ioi r) ∨ (∃ r, IsOpen (Iic r) ∧ J = interior (u η) ∩ Iic r) ∨
    ∃ r, IsOpen (Ici r) ∧ J = interior (u η) ∩ Ici r)

private theorem limit_of_min (h : Convex X) {u : OmegaOne → Set X} {μ : OmegaOne} {w : Set X}
    (hu : ∀ η, OrdConnected (u η)) (hw : ∀ y, (∀ η < μ, y ∈ u η) → y ∈ w) (hwc : OrdConnected w)
    {x : X} (hxw : x ∈ w) (hx : ∀ η < μ, x ∈ interior (u η)) (hxi : x ∉ interior w)
    (hmin : ∀ z ∈ w, x ≤ z) {V : Set X} (hV : V ∈ 𝓝 x) (hVc : OrdConnected V) :
    Limit u μ x V := by
  have hxV := mem_of_mem_nhds hV
  by_cases hl : ∃ l ∈ V, l < x
  · obtain ⟨l, hlV, hlx⟩ := hl
    obtain ⟨η, hη, hlη⟩ : ∃ η < μ, l ∉ u η := by
      by_contra! h'
      exact (hmin l (hw l h')).not_gt hlx
    have hleft (y : X) (hy : y ∈ interior (u η)) : l < y := by
      by_contra h'
      exact hlη ((hu η).out (interior_subset hy) (interior_subset (hx η hη))
        ⟨not_lt.mp h', hlx.le⟩)
    by_cases hr : ∃ r ∈ V, x < r
    · obtain ⟨r, hrV, hxr⟩ := hr
      exact ⟨η, hη, interior (u η) ∩ Iio r, fun y hy => hVc.out hlV hrV
        ⟨(hleft y hy.1).le, (mem_Iio.mp hy.2).le⟩, ⟨hx η hη, hxr⟩, Or.inr (Or.inl ⟨r, rfl⟩)⟩
    · push Not at hr
      exact ⟨η, hη, interior (u η) ∩ Iic x, fun y hy => hVc.out hlV hxV
        ⟨(hleft y hy.1).le, hy.2⟩, ⟨hx η hη, le_rfl⟩,
        Or.inr (Or.inr (Or.inr (Or.inl ⟨x, isOpen_Iic_of_nhds h hV hr, rfl⟩)))⟩
  · push Not at hl
    have ho : IsOpen (Ici x) := isOpen_Iic_of_nhds (X := Xᵒᵈ) h.dual hV hl
    by_cases hr : ∃ r ∈ V, x < r
    · obtain ⟨r, hrV, hxr⟩ := hr
      have hrw : r ∉ w := by
        intro hrw
        refine hxi (mem_interior_iff_mem_nhds.mpr ?_)
        refine mem_of_superset (inter_mem hV ((h.lower r).mem_nhds hxr)) fun y hy => ?_
        exact hwc.out hxw hrw ⟨hl y hy.1, (mem_Iio.mp hy.2).le⟩
      obtain ⟨η, hη, hrη⟩ : ∃ η < μ, r ∉ u η := by
        by_contra! h'
        exact hrw (hw r h')
      refine ⟨η, hη, interior (u η) ∩ Ici x, fun y hy => hVc.out hxV hrV ⟨hy.2, ?_⟩,
        ⟨hx η hη, le_rfl⟩, Or.inr (Or.inr (Or.inr (Or.inr ⟨x, ho, rfl⟩)))⟩
      by_contra h'
      exact hrη ((hu η).out (interior_subset (hx η hη)) (interior_subset hy.1)
        ⟨hxr.le, (not_le.mp h').le⟩)
    · push Not at hr
      refine (hxi (mem_interior_iff_mem_nhds.mpr (mem_of_superset hV fun y hy => ?_))).elim
      rw [le_antisymm (hr y hy) (hl y hy)]
      exact hxw

private theorem limit_step (h : Convex X) {u : OmegaOne → Set X} {μ : OmegaOne} {w : Set X}
    (hu : ∀ η, OrdConnected (u η)) (hw : ∀ y, (∀ η < μ, y ∈ u η) → y ∈ w) (hwc : OrdConnected w)
    {x : X} (hxw : x ∈ w) (hx : ∀ η < μ, x ∈ interior (u η)) (hxi : x ∉ interior w)
    {V : Set X} (hV : V ∈ 𝓝 x) (hVc : OrdConnected V) : Limit u μ x V := by
  by_cases hmin : ∀ z ∈ w, x ≤ z
  · exact limit_of_min h hu hw hwc hxw hx hxi hmin hV hVc
  by_cases hmax : ∀ z ∈ w, z ≤ x
  · obtain ⟨η, hη, J, hJV, hxJ, hJ⟩ := limit_of_min (X := Xᵒᵈ) h.dual (fun η => (hu η).dual) hw
      hwc.dual hxw hx hxi hmax hV hVc.dual
    refine ⟨η, hη, J, hJV, hxJ, ?_⟩
    rcases hJ with hJ | hJ | hJ | hJ | hJ
    · exact Or.inl hJ
    · exact Or.inr (Or.inr (Or.inl hJ))
    · exact Or.inr (Or.inl hJ)
    · exact Or.inr (Or.inr (Or.inr (Or.inr hJ)))
    · exact Or.inr (Or.inr (Or.inr (Or.inl hJ)))
  · push Not at hmin hmax
    obtain ⟨a, ha, hax⟩ := hmin
    obtain ⟨b, hb, hbx⟩ := hmax
    refine (hxi (mem_interior_iff_mem_nhds.mpr (mem_of_superset
      (inter_mem ((h.upper a).mem_nhds hax) ((h.lower b).mem_nhds hbx)) fun y hy => ?_))).elim
    exact hwc.out ha hb ⟨(mem_Ioi.mp hy.1).le, (mem_Iio.mp hy.2).le⟩

variable [Nonempty X]

/-- The basic sets of the nodes form a base. -/
private theorem exists_piece (h : Convex X) (hX : CountableEnds X) (K : Set X → ℕ → Set X)
    (hK : ∀ v, cut v ∈ interior v → ∀ O ∈ 𝓝 (cut v), ∃ n, cut v ∈ K v n ∧ K v n ⊆ O)
    (x : X) (O : Set X) (hO : O ∈ 𝓝 x) :
    ∃ ξ, ∃ J ⊆ O, x ∈ J ∧ Piece (node x ξ) (K (node x ξ)) J := by
  obtain ⟨V, hV, hVc, hVO⟩ := h.basis x O hO
  suffices H : ∃ ξ, ∃ J ⊆ V, x ∈ J ∧ Piece (node x ξ) (K (node x ξ)) J by
    obtain ⟨ξ, J, hJ, h'⟩ := H
    exact ⟨ξ, J, hJ.trans hVO, h'⟩
  by_cases hall : ∀ ξ, x ∈ interior (node x ξ)
  · obtain ⟨ξ, hξ⟩ := exists_singleton hX x
    refine ⟨ξ, interior (node x ξ), interior_subset.trans ?_, hall ξ, Or.inl rfl⟩
    rw [hξ]
    exact singleton_subset_iff.mpr (mem_of_mem_nhds hV)
  · push Not at hall
    let μ := (wellFounded_lt (α := OmegaOne)).min {ξ | x ∉ interior (node x ξ)} hall
    have hμ : x ∉ interior (node x μ) :=
      (wellFounded_lt (α := OmegaOne)).min_mem {ξ | x ∉ interior (node x ξ)} hall
    have hlt (η : OmegaOne) (hη : η < μ) : x ∈ interior (node x η) := by
      by_contra h'
      exact (wellFounded_lt (α := OmegaOne)).not_lt_min {ξ | x ∉ interior (node x ξ)} h' hη
    by_cases hs : ∃ ν < μ, ∀ η < μ, η ≤ ν
    · obtain ⟨ν, hν, hmax⟩ := hs
      rw [node_succ x hν hmax] at hμ
      have hxν := hlt ν hν
      have hcut : cut (node x ν) = x := by
        by_contra hne
        rcases lt_or_gt_of_ne hne with h' | h'
        · refine hμ (mem_interior.mpr ⟨_, ?_, isOpen_interior.inter (h.upper (cut (node x ν))),
            ⟨hxν, h'⟩⟩)
          exact fun y hy => ⟨interior_subset hy.1, fun _ =>
            ⟨fun _ => h'.le, fun _ => (mem_Ioi.mp hy.2).le⟩⟩
        · refine hμ (mem_interior.mpr ⟨_, ?_, isOpen_interior.inter (h.lower (cut (node x ν))),
            ⟨hxν, h'⟩⟩)
          exact fun y hy => ⟨interior_subset hy.1, fun _ =>
            ⟨fun h'' => absurd (mem_Iio.mp hy.2) (not_lt.mpr h''), fun h'' =>
              absurd h' (not_lt.mpr h'')⟩⟩
      obtain ⟨n, hn, hnV⟩ := hK (node x ν) (hcut.symm ▸ hxν) V (hcut.symm ▸ hV)
      rw [hcut] at hn
      exact ⟨ν, K (node x ν) n, hnV, hn,
        Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨n, rfl⟩))))⟩
    · obtain ⟨η, -, J, hJV, hxJ, hJ⟩ := limit_step h (ordConnected_node x)
        (fun y hy => mem_node_limit hs hy) (ordConnected_node x μ) (self_mem_node x μ) hlt hμ hV hVc
      refine ⟨η, J, hJV, hxJ, ?_⟩
      rcases hJ with hJ | hJ | hJ | hJ | hJ
      · exact Or.inl hJ
      · exact Or.inr (Or.inl hJ)
      · exact Or.inr (Or.inr (Or.inl hJ))
      · exact Or.inr (Or.inr (Or.inr (Or.inl hJ)))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hJ))))

private theorem exists_local_bases [FirstCountableTopology X] :
    ∃ K : Set X → ℕ → Set X, (∀ v n, IsOpen (K v n) ∧ K v n ⊆ interior v) ∧
      ∀ v, cut v ∈ interior v → ∀ O ∈ 𝓝 (cut v), ∃ n, cut v ∈ K v n ∧ K v n ⊆ O := by
  have h (v : Set X) : ∃ b : ℕ → Set X, (𝓝 (cut v)).HasAntitoneBasis b :=
    (𝓝 (cut v)).exists_antitone_basis
  choose b hb using h
  refine ⟨fun v n => interior (b v n) ∩ interior v,
    fun v n => ⟨isOpen_interior.inter isOpen_interior, inter_subset_right⟩, fun v hv O hO => ?_⟩
  obtain ⟨n, hn⟩ := (hb v).mem_iff.mp hO
  exact ⟨n, ⟨mem_interior_iff_mem_nhds.mpr ((hb v).mem n), hv⟩,
    (inter_subset_left.trans interior_subset).trans hn⟩

end Base

/-! ### Small sets for an open cover -/

section Small

variable {X : Type} [LinearOrder X] {Y : Set X}

/-- The trace of `S` on `Y` is empty or contained in a member of the family. -/
private def Small (𝒰 : Set (Set Y)) (S : Set X) : Prop :=
  ∀ z : Y, z.val ∈ S → ∃ U ∈ 𝒰, ∀ y : Y, y.val ∈ S → y ∈ U

omit [LinearOrder X] in
private theorem Small.mono {𝒰 : Set (Set Y)} {S T : Set X} (h : Small 𝒰 T) (hST : S ⊆ T) :
    Small 𝒰 S := fun z hz => (h z (hST hz)).imp fun _ hU => ⟨hU.1, fun y hy => hU.2 y (hST hy)⟩

variable [Nonempty X]

/-- The nodes that are not small. -/
private def Large (𝒰 : Set (Set Y)) : Set (Set X) := {u | (∃ x ξ, u = node x ξ) ∧ ¬ Small 𝒰 u}

/-- The maximal small nodes that meet `Y`. -/
private def Maximal (𝒰 : Set (Set Y)) : Set (Set X) :=
  {s | ∃ y ∈ Y, ∃ ξ, s = node y ξ ∧ Small 𝒰 s ∧ ∀ η < ξ, ¬ Small 𝒰 (node y η)}

private theorem exists_maximal {𝒰 : Set (Set Y)} {x z : X} {ξ : OmegaOne}
    (h : Small 𝒰 (node x ξ)) (hz : z ∈ node x ξ) (hzY : z ∈ Y) :
    ∃ s ∈ Maximal 𝒰, node x ξ ⊆ s := by
  rw [← node_congr hz] at h ⊢
  let μ := (wellFounded_lt (α := OmegaOne)).min {η | Small 𝒰 (node z η)} ⟨ξ, h⟩
  have hμ : Small 𝒰 (node z μ) :=
    (wellFounded_lt (α := OmegaOne)).min_mem {η | Small 𝒰 (node z η)} ⟨ξ, h⟩
  have hlt (η : OmegaOne) (hη : η < μ) : ¬ Small 𝒰 (node z η) := fun h' =>
    (wellFounded_lt (α := OmegaOne)).not_lt_min {η | Small 𝒰 (node z η)} h' hη
  refine ⟨node z μ, ⟨z, hzY, μ, rfl, hμ, hlt⟩, node_anti z ?_⟩
  exact not_lt.mp fun h' => hlt ξ h' h

omit [Nonempty X] in
/-- The endpoints of a convex set met by a node that leaves the convex set. -/
private theorem exists_end {V u A B : Set X} (hV : OrdConnected V) (hu : OrdConnected u)
    (hA : A ⊆ V) (hAe : ∀ x ∈ V, ∃ s ∈ A, x ≤ s) (hB : B ⊆ V) (hBe : ∀ x ∈ V, ∃ s ∈ B, s ≤ x)
    {z q : X} (hz : z ∈ u) (hzV : z ∈ V) (hq : q ∈ u) (hqV : q ∉ V) : ∃ e ∈ A ∪ B, e ∈ u := by
  rcases le_total z q with h | h
  · obtain ⟨e, he, hze⟩ := hAe z hzV
    refine ⟨e, Or.inl he, hu.out hz hq ⟨hze, ?_⟩⟩
    by_contra h'
    exact hqV (hV.out hzV (hA he) ⟨h, (not_le.mp h').le⟩)
  · obtain ⟨e, he, hez⟩ := hBe z hzV
    refine ⟨e, Or.inr he, hu.out hq hz ⟨?_, hez⟩⟩
    by_contra h'
    exact hqV (hV.out (hB he) hzV ⟨(not_le.mp h').le, h⟩)

private theorem countable_large_maximal (hX : CountableEnds X) (𝒰 : Set (Set Y)) (D : Set X)
    (hD : D.Countable) (V : X → Set X) (hV : ∀ d ∈ D, OrdConnected (V d) ∧ Small 𝒰 (V d))
    (hcov : ∀ y ∈ Y, ∃ d ∈ D, y ∈ V d) :
    (Large 𝒰).Countable ∧ (Maximal 𝒰).Countable := by
  choose A hA hAc hAe using fun d => hX.cof (V d)
  choose B hB hBc hBe using fun d => hX.coin (V d)
  let G : Set (Set X) := ⋃ d ∈ D, ⋃ e ∈ A d ∪ B d, range (node e)
  have hG : G.Countable := hD.biUnion fun d _ => ((hAc d).union (hBc d)).biUnion
    fun e _ => countable_nodes hX e
  have hmem {d e x : X} {ξ : OmegaOne} (hd : d ∈ D) (he : e ∈ A d ∪ B d) (hex : e ∈ node x ξ) :
      node x ξ ∈ G :=
    mem_iUnion₂.mpr ⟨d, hd, mem_iUnion₂.mpr ⟨e, he, ξ, node_congr hex⟩⟩
  have hN : (Large 𝒰).Countable := by
    refine hG.mono ?_
    rintro _ ⟨⟨x, ξ, rfl⟩, hns⟩
    unfold Small at hns
    push Not at hns
    obtain ⟨z, hz, hzU⟩ := hns
    obtain ⟨d, hd, hzd⟩ := hcov z.val z.property
    obtain ⟨U, hU, hUV⟩ := (hV d hd).2 z hzd
    obtain ⟨q, hq, hqU⟩ := hzU U hU
    obtain ⟨e, he, hex⟩ := exists_end (hV d hd).1 (ordConnected_node x ξ) (hA d) (hAe d) (hB d)
      (hBe d) hz hzd hq fun h => hqU (hUV q h)
    exact hmem hd he hex
  refine ⟨hN, ?_⟩
  have hP : ((fun p : Set X × Prop => part p.1 p.2) '' (Large 𝒰 ×ˢ univ)).Countable :=
    (hN.prod countable_univ).image _
  refine ((hG.union hP).union (countable_singleton univ)).mono ?_
  rintro _ ⟨y, hy, ξ, rfl, hs, hlarge⟩
  have hL (η : OmegaOne) (hη : η < ξ) : node y η ∈ Large 𝒰 := ⟨⟨y, η, rfl⟩, hlarge η hη⟩
  by_cases hsucc : ∃ ν < ξ, ∀ η < ξ, η ≤ ν
  · obtain ⟨ν, hν, hmax⟩ := hsucc
    rw [node_succ y hν hmax]
    exact Or.inl (Or.inr ⟨(node y ν, cut (node y ν) ≤ y), ⟨hL ν hν, mem_univ _⟩, rfl⟩)
  by_cases hbot : ∃ η, η < ξ
  · refine Or.inl (Or.inl ?_)
    obtain ⟨d, hd, hyd⟩ := hcov y hy
    have hq (η : OmegaOne) (hη : η < ξ) : ∃ q ∈ node y η, q ∉ V d := by
      by_contra! h'
      exact hlarge η hη ((hV d hd).2.mono h')
    by_cases hup : ∀ η < ξ, ∃ q ∈ node y η, q ∉ V d ∧ y ≤ q
    · obtain ⟨e, he, hye⟩ := hAe d y hyd
      refine hmem hd (Or.inl he) (mem_node_limit hsucc fun η hη => ?_)
      obtain ⟨q, hq, hqV, hyq⟩ := hup η hη
      refine (ordConnected_node y η).out (self_mem_node y η) hq ⟨hye, ?_⟩
      by_contra h'
      exact hqV ((hV d hd).1.out hyd (hA d he) ⟨hyq, (not_le.mp h').le⟩)
    · push Not at hup
      obtain ⟨η₀, hη₀, hup⟩ := hup
      obtain ⟨e, he, hye⟩ := hBe d y hyd
      refine hmem hd (Or.inr he) (mem_node_limit hsucc fun η hη => ?_)
      obtain ⟨q, hq', hqV⟩ := hq (max η η₀) (max_lt hη hη₀)
      have hqy : q < y := hup q (node_anti y (le_max_right _ _) hq') hqV
      refine (ordConnected_node y η).out (node_anti y (le_max_left _ _) hq') (self_mem_node y η)
        ⟨?_, hye⟩
      by_contra h'
      exact hqV ((hV d hd).1.out (hB d he) hyd ⟨(not_le.mp h').le, hqy.le⟩)
  · refine Or.inr (eq_univ_of_forall fun z => mem_node_iff.mpr fun η hη => ?_)
    exact (hbot ⟨η, hη⟩).elim

end Small

/-! ### The operator -/

section Operator

variable {X : Type} [TopologicalSpace X] [LinearOrder X]

private theorem countableEnds [HereditarilyLindelofSpace X] (h : Convex X) : CountableEnds X := by
  have key (Z : Type) [TopologicalSpace Z] [LinearOrder Z] [HereditarilyLindelofSpace Z]
      (hl : ∀ a : Z, IsOpen (Iio a)) (A : Set Z) :
      ∃ S ⊆ A, S.Countable ∧ ∀ x ∈ A, ∃ s ∈ S, x ≤ s := by
    by_cases hm : ∃ m ∈ A, ∀ x ∈ A, x ≤ m
    · obtain ⟨m, hm, h'⟩ := hm
      exact ⟨{m}, singleton_subset_iff.mpr hm, countable_singleton m, fun x hx => ⟨m, rfl, h' x hx⟩⟩
    · push Not at hm
      have hL : IsLindelof A := HereditarilyLindelofSpace.isLindelof A
      obtain ⟨S, hS, hSA⟩ := hL.elim_countable_subcover (fun a : A => Iio a.val) (fun a => hl a.val)
        fun x hx => by
          obtain ⟨y, hy, hxy⟩ := hm x hx
          exact mem_iUnion.mpr ⟨⟨y, hy⟩, hxy⟩
      refine ⟨Subtype.val '' S, ?_, hS.image _, fun x hx => ?_⟩
      · rintro _ ⟨a, -, rfl⟩
        exact a.property
      · obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.mp (hSA hx)
        exact ⟨a.val, mem_image_of_mem _ ha, (mem_Iio.mp hxa).le⟩
  have : HereditarilyLindelofSpace Xᵒᵈ := inferInstanceAs (HereditarilyLindelofSpace X)
  exact ⟨key X h.lower, key Xᵒᵈ h.upper⟩

private theorem monotonicallyLindelof_aux [Nonempty X] [HereditarilyLindelofSpace X]
    [FirstCountableTopology X] (h : Convex X) (Y : Set X) : IsMonotonicallyLindelof Y := by
  classical
  have hX := countableEnds h
  obtain ⟨K, hK, hKb⟩ := exists_local_bases (X := X)
  -- the small basic sets of a node that meet `Y`, and a countable dominating subfamily
  let F : Set (Set Y) → Set X → Set (Set X) := fun 𝒰 u =>
    {J | Piece u (K u) J ∧ Small 𝒰 J ∧ (J ∩ Y).Nonempty}
  choose G hGF hGc hGd using fun (𝒰 : Set (Set Y)) (u : Set X) =>
    exists_dominating hX u (K u) (F 𝒰 u) fun J hJ => hJ.1
  let R : Set (Set Y) → Set (Set X) := fun 𝒰 =>
    {J | ∃ s ∈ Maximal 𝒰, J = interior s ∧ (J ∩ Y).Nonempty} ∪ ⋃ u ∈ Large 𝒰, G 𝒰 u
  have hR (𝒰 : Set (Set Y)) (J : Set X) (hJ : J ∈ R 𝒰) : ∃ x ξ, J ∈ F 𝒰 (node x ξ) := by
    rcases hJ with ⟨s, ⟨y, -, ξ, rfl, hs, -⟩, rfl, hne⟩ | hJ
    · exact ⟨y, ξ, Or.inl rfl, hs.mono interior_subset, hne⟩
    · obtain ⟨u, ⟨⟨x, ξ, rfl⟩, -⟩, hu⟩ := mem_iUnion₂.mp hJ
      exact ⟨x, ξ, hGF _ _ hu⟩
  have hdom (𝒰 : Set (Set Y)) (x : X) (ξ : OmegaOne) (J : Set X) (hJ : J ∈ F 𝒰 (node x ξ)) :
      ∃ J' ∈ R 𝒰, J ⊆ J' := by
    by_cases hs : Small 𝒰 (node x ξ)
    · have hJi := ((hJ.1).isOpen h (hK _))
      obtain ⟨z, hz, hzY⟩ := hJ.2.2
      obtain ⟨s, hsM, hsub⟩ := exists_maximal hs (interior_subset (hJi.2 hz)) hzY
      have hJs : J ⊆ interior s := hJi.2.trans (interior_mono hsub)
      exact ⟨interior s, Or.inl ⟨s, hsM, rfl, z, hJs hz, hzY⟩, hJs⟩
    · obtain ⟨J', hJ', hsub⟩ := hGd 𝒰 _ J hJ
      exact ⟨J', Or.inr (mem_iUnion₂.mpr ⟨_, ⟨⟨x, ξ, rfl⟩, hs⟩, hJ'⟩), hsub⟩
  refine ⟨fun 𝒰 => (fun J => Subtype.val ⁻¹' J) '' R 𝒰, fun 𝒰 ho hc => ⟨?_, ?_, ?_⟩, ?_⟩
  · -- countability
    have hloc (y : X) : ∃ V : Set X, y ∈ Y → V ∈ 𝓝 y ∧ OrdConnected V ∧ Small 𝒰 V := by
      by_cases hy : y ∈ Y
      · obtain ⟨U, hU, hyU⟩ := (hc.symm ▸ mem_univ (⟨y, hy⟩ : Y) : (⟨y, hy⟩ : Y) ∈ ⋃₀ 𝒰)
        obtain ⟨O, hO, hOU⟩ := isOpen_induced_iff.mp (ho U hU)
        have hyO : y ∈ O := (Set.ext_iff.mp hOU ⟨y, hy⟩).mpr hyU
        obtain ⟨V, hV, hVc, hVO⟩ := h.basis y O (hO.mem_nhds hyO)
        exact ⟨V, fun _ => ⟨hV, hVc, fun z _ => ⟨U, hU, fun w hw =>
          (Set.ext_iff.mp hOU w).mp (hVO hw)⟩⟩⟩
      · exact ⟨∅, fun h' => (hy h').elim⟩
    choose V hV using hloc
    have hL : IsLindelof Y := HereditarilyLindelofSpace.isLindelof Y
    obtain ⟨D, hDc, hDcov⟩ := hL.elim_nhds_subcover' (fun y _ => V y) fun y hy => (hV y hy).1
    obtain ⟨hN, hM⟩ := countable_large_maximal hX 𝒰 (Subtype.val '' D) (hDc.image _) V
      (by rintro _ ⟨d, -, rfl⟩; exact (hV d d.property).2)
      fun y hy => by
        obtain ⟨d, hd, hyd⟩ := mem_iUnion₂.mp (hDcov hy)
        exact ⟨d.val, mem_image_of_mem _ hd, hyd⟩
    refine Countable.image (Countable.union ?_ (hN.biUnion fun u _ => hGc 𝒰 u)) _
    refine (hM.image interior).mono ?_
    rintro _ ⟨s, hs, rfl, -⟩
    exact mem_image_of_mem _ hs
  · -- refinement
    rintro _ ⟨J, hJ, rfl⟩
    obtain ⟨x, ξ, hP, hs, z, hz, hzY⟩ := hR 𝒰 J hJ
    refine ⟨(hP.isOpen h (hK _)).1.preimage continuous_subtypeVal, ?_⟩
    obtain ⟨U, hU, hJU⟩ := hs ⟨z, hzY⟩ hz
    exact ⟨U, hU, hJU⟩
  · -- covering
    refine eq_univ_of_forall fun y => ?_
    obtain ⟨U, hU, hyU⟩ := (hc.symm ▸ mem_univ y : y ∈ ⋃₀ 𝒰)
    obtain ⟨O, hO, hOU⟩ := isOpen_induced_iff.mp (ho U hU)
    have hyO : y.val ∈ O := (Set.ext_iff.mp hOU y).mpr hyU
    obtain ⟨ξ, J, hJO, hyJ, hP⟩ := exists_piece h hX K hKb y.val O (hO.mem_nhds hyO)
    obtain ⟨J', hJ', hsub⟩ := hdom 𝒰 y.val ξ J ⟨hP, fun z _ => ⟨U, hU, fun w hw =>
      (Set.ext_iff.mp hOU w).mp (hJO hw)⟩, y.val, hyJ, y.property⟩
    exact ⟨_, ⟨J', hJ', rfl⟩, hsub hyJ⟩
  · -- monotonicity
    rintro 𝒰 𝒱 - - - - href _ ⟨J, hJ, rfl⟩
    obtain ⟨x, ξ, hP, hs, hne⟩ := hR 𝒰 J hJ
    have hs' : Small 𝒱 J := by
      intro z hz
      obtain ⟨U, hU, hJU⟩ := hs z hz
      obtain ⟨W, hW, hUW⟩ := href U hU
      exact ⟨W, hW, fun y hy => hUW (hJU y hy)⟩
    obtain ⟨J', hJ', hsub⟩ := hdom 𝒱 x ξ J ⟨hP, hs', hne⟩
    exact ⟨_, ⟨J', hJ', rfl⟩, preimage_mono hsub⟩

end Operator

/-- Every subspace of a generalized ordered space with the countable chain condition is
monotonically Lindelöf. -/
theorem monotonicallyLindelof {X : Type} [TopologicalSpace X] [hX : GeneralizedOrderedSpace X]
    (ccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) (Y : Set X) : IsMonotonicallyLindelof Y := by
  have : HereditarilyLindelofSpace X := GeneralizedOrderedSpace.hereditarilyLindelof ccc
  have : FirstCountableTopology X := GeneralizedOrderedSpace.first_of_ccc ccc
  obtain ⟨o, ho⟩ := hX.out
  rcases isEmpty_or_nonempty X with hE | hN
  · have : IsEmpty Y := ⟨fun y => hE.elim y.val⟩
    refine ⟨fun _ => ∅, fun 𝒰 _ _ => ⟨countable_empty, by simp, ?_⟩, fun _ _ _ _ _ _ _ V hV => ?_⟩
    · exact Subsingleton.elim _ _
    · exact hV.elim
  · exact monotonicallyLindelof_aux ⟨ho, SatV1.isOpen_Iio_of_convex_nhds ho,
      SatV1.isOpen_Ioi_of_convex_nhds ho⟩ Y

end TopologyByExample.OpenProblems.Resolved.PartitionTree
