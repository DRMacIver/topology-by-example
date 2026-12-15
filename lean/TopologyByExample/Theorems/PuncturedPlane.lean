/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomologyPairs
import all TopologyByExample.Theorems.HomologyPairs
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesDimDecomp
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.StrongTwoHomogeneity
public import TopologyByExample.Theorems.CutPoints
public import Mathlib.Analysis.Normed.Module.Connected

/-!
# The plane punctured at the integers

The fundamental group of this open subset of the plane maps onto every
countable group by recording crossings of the gaps between the punctures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace
noncomputable section

namespace TopologyByExample.IntegerPuncturedPlane

/-- The plane with the points (n, 0) for integral n removed. -/
def region : Set (ℝ × ℝ) := {z | z.2 ≠ 0 ∨ ∃ n : ℤ, z.1 ∈ Ioo (n : ℝ) (n + 1)}

/-- The integer-punctured plane with its subspace topology. -/
abbrev Space := ↥region

/-- The punctures form a closed set. -/
theorem isOpen_region : IsOpen region := by
  have h : region = {z : ℝ × ℝ | z.2 ≠ 0} ∪
      ⋃ n : ℤ, Prod.fst ⁻¹' Ioo (n : ℝ) (n + 1) := by
    ext z
    simp [region]
  rw [h]
  exact (isOpen_ne_fun continuous_snd continuous_const).union
    (isOpen_iUnion fun _ ↦ isOpen_Ioo.preimage continuous_fst)

/-- The points are locally modelled on the Euclidean plane. -/
theorem manifold : LocalModels.Manifold false Space := by
  refine LocalModels.manifold ⟨2, fun x ↦ ?_⟩
  exact LocalModels.At.pull isOpen_region.isOpenEmbedding_subtypeVal
    ((LocalModels.self x.val).change _root_.Homeomorph.finTwoArrow.symm)

/-- The inclusion embeds into Euclidean space. -/
theorem embeds : EuclideanEmbeddable Space := EuclideanEmbeddable.planar

open PolishSpaces in
/-- Countable dimension follows by restriction from the plane. -/
theorem countableDimensional : CountableDimensionalSpace Space := by
  have : EmbeddableInRealLine ℝ := ⟨id, IsEmbedding.id⟩
  have : CountableDimensionalSpace ℝ := embeddableInRealLine_countableDimensional
  have : CountableDimensionalSpace (ℝ × ℝ) := prod_countableDimensional
  exact countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal

private def mid (n : ℤ) : ℝ := n + 1 / 2

private theorem mid_mem (n : ℤ) : mid n ∈ Ioo (n : ℝ) (n + 1) := by
  unfold mid
  constructor <;> linarith

private def across (c : ℝ) (hc : c ≠ 0) (x : ℝ) : Space := ⟨(x, c), Or.inl hc⟩

private def vertical (x : ℝ) (hx : ∃ n : ℤ, x ∈ Ioo (n : ℝ) (n + 1)) (y : ℝ) :
    Space := ⟨(x, y), Or.inr hx⟩

private abbrev through (n : ℤ) := vertical (mid n) ⟨n, mid_mem n⟩

private theorem continuous_across (c : ℝ) (hc : c ≠ 0) : Continuous (across c hc) :=
  (continuous_id.prodMk continuous_const).subtype_mk _

private theorem continuous_vertical (x : ℝ) (hx : ∃ n : ℤ, x ∈ Ioo (n : ℝ) (n + 1)) :
    Continuous (vertical x hx) := (continuous_const.prodMk continuous_id).subtype_mk _

instance : Nontrivial Space :=
  ⟨through 0 0, through 0 1, fun h ↦ zero_ne_one (congrArg (fun z : Space ↦ z.val.2) h)⟩

/-- Horizontal paths and vertical paths through gaps join every pair of points. -/
theorem pathConnected : PathPreconnectedSpace Space := by
  have h (z : Space) : Joined z (through 0 1) := by
    rcases z.property with hz | hz
    · exact ((PathConnectedSpace.joined z.val.1 (mid 0)).map (continuous_across _ hz)).trans
        ((PathConnectedSpace.joined z.val.2 1).map (continuous_vertical _ ⟨0, mid_mem 0⟩))
    exact ((PathConnectedSpace.joined z.val.2 1).map (continuous_vertical _ hz)).trans
      ((PathConnectedSpace.joined z.val.1 (mid 0)).map (continuous_across 1 one_ne_zero))
  exact ⟨fun x y ↦ (h x).trans (h y).symm⟩

open TwoTops Function
open LineWithOrigins (signMap liftLine)

variable {G : Type*}

private def collapse (k : ℤ → G) : C(Space, TwoTops G) where
  toFun z := signMap a b (lower (k ⌊z.val.1⌋)) z.val.2
  continuous_toFun := by
    apply continuous_iff_continuousAt.mpr
    intro z
    have h (n : ℤ) : Continuous (fun w : Space ↦
        signMap a b (lower (k n)) w.val.2) :=
      (LineWithOrigins.collapse k).continuous.comp
        ((WithOrigins.continuous_chart n).comp (continuous_snd.comp continuous_subtypeVal))
    rcases z.property with hz | ⟨n, hn⟩
    · apply (h 0).continuousAt.congr_of_eventuallyEq
      have hu : IsOpen {w : Space | w.val.2 ≠ 0} :=
        isOpen_ne_fun (continuous_snd.comp continuous_subtypeVal) continuous_const
      filter_upwards [hu.mem_nhds hz] with w hw
      simp [signMap, show w.val.2 ≠ 0 from hw]
    apply (h n).continuousAt.congr_of_eventuallyEq
    have hu : IsOpen {w : Space | w.val.1 ∈ Ioo (n : ℝ) (n + 1)} :=
      isOpen_Ioo.preimage (continuous_fst.comp continuous_subtypeVal)
    filter_upwards [hu.mem_nhds hn] with w hw
    rw [show ⌊w.val.1⌋ = n from Int.floor_eq_iff.mpr ⟨hw.1.le, hw.2⟩]

private abbrev matching (k : ℤ → G) :=
  {z : Space × Cover G // collapse k z.1 = z.2.proj}

variable [Group G]

private def crossing (k : ℤ → G) (j : ℤ) (g : G) (t : ℝ) : matching k :=
  ⟨(through j t, liftLine (k j) g t), by
    change signMap a b (lower (k ⌊mid j⌋)) t = (liftLine (k j) g t).proj
    rw [show ⌊mid j⌋ = j from Int.floor_eq_iff.mpr ⟨(mid_mem j).1.le, (mid_mem j).2⟩]
    simp only [signMap, liftLine, ContinuousMap.coe_mk]
    split_ifs <;> rfl⟩

private def below (k : ℤ → G) (t : ℝ) : matching k :=
  ⟨(across (-1) (by simp) t, ⟨a, 1⟩), by
    change signMap a b (lower (k ⌊t⌋)) (-1) = a
    norm_num [signMap]⟩

private def above (k : ℤ → G) (g : G) (t : ℝ) : matching k :=
  ⟨(across 1 one_ne_zero t, ⟨b, g⟩), by
    change signMap a b (lower (k ⌊t⌋)) 1 = b
    norm_num [signMap]⟩

private theorem joined_sheets (k : ℤ → G) (hk : Surjective k) (j : ℤ) (hj : k j = 1)
    (g : G) :
    ∃ p q : matching k, Joined p q ∧
      p.val = (through j (-1), ⟨a, 1⟩) ∧ q.val = (through j (-1), ⟨a, g⟩) := by
  obtain ⟨i, hi⟩ := hk g
  have hc (u : ℤ) (v : G) : Continuous (crossing k u v) :=
    ((continuous_vertical _ ⟨u, mid_mem u⟩).prodMk
      (liftLine (k u) v).continuous).subtype_mk _
  have hv (u : ℤ) (v : G) : Joined (crossing k u v (-1)) (crossing k u v 1) :=
    (PathConnectedSpace.joined (-1 : ℝ) 1).map (hc u v)
  have ha : Continuous (above k g) :=
    ((continuous_across 1 one_ne_zero).prodMk continuous_const).subtype_mk _
  have hb : Continuous (below k) :=
    ((continuous_across (-1) (by simp)).prodMk continuous_const).subtype_mk _
  have q : Joined (below k (mid j)) (below k (mid i)) :=
    (PathConnectedSpace.joined _ _).map hb
  have r : Joined (above k g (mid i)) (above k g (mid j)) :=
    (PathConnectedSpace.joined _ _).map ha
  have m₁ : below k (mid i) = crossing k i 1 (-1) :=
    Subtype.ext (Prod.ext rfl (by norm_num [below, crossing, liftLine, signMap]))
  have m₂ : above k g (mid i) = crossing k i 1 1 :=
    Subtype.ext (Prod.ext rfl (by norm_num [above, crossing, liftLine, signMap, hi]))
  have m₃ : above k g (mid j) = crossing k j g 1 :=
    Subtype.ext (Prod.ext rfl (by norm_num [above, crossing, liftLine, signMap, hj]))
  rw [m₁] at q
  rw [m₂, m₃] at r
  exact ⟨_, _, ((q.trans (hv i 1)).trans r).trans (hv j g).symm, rfl,
    Prod.ext rfl (by norm_num [crossing, liftLine, signMap])⟩

/-- Every group admitting a surjection from the integers is a quotient
of the fundamental group. -/
theorem quotient_group (k : ℤ → G) (hk : Surjective k) :
    ∃ x : Space, ∃ f : FundamentalGroup Space x →* G,
      Surjective f := by
  obtain ⟨j, hj⟩ := hk 1
  let x : Space := through j (-1)
  let e : Cover.proj ⁻¹' {collapse k x} :=
    ⟨(⟨a, 1⟩ : Cover G), by
      change a = signMap a b (lower (k ⌊mid j⌋)) (-1)
      simp [signMap]⟩
  let ψ := Cover.covering.fundamentalGroupToMulOpposite e
  let f := ψ.comp (FundamentalGroup.map (collapse k) x)
  refine ⟨x, (mulOppositeInvEquiv G).toMonoidHom.comp f,
    (mulOppositeInvEquiv G).surjective.comp (show Surjective f from ?_)⟩
  intro y
  obtain ⟨g, rfl⟩ := MulOpposite.op_surjective y
  obtain ⟨p, q, ⟨δ⟩, hp, hq⟩ := joined_sheets k hk j hj g
  let γ : Path x x :=
    ⟨⟨fun t ↦ (δ t).val.1, continuous_fst.comp (continuous_subtypeVal.comp δ.continuous)⟩,
      by change (δ 0).val.1 = x; rw [δ.source, hp],
      by change (δ 1).val.1 = x; rw [δ.target, hq]⟩
  let Γ : C(unitInterval, Cover G) := ⟨fun t ↦ (δ t).val.2,
    continuous_snd.comp (continuous_subtypeVal.comp δ.continuous)⟩
  refine ⟨FundamentalGroup.fromPath ⟦γ⟧, ?_⟩
  exact Cover.covering.fundamentalGroupToMulOpposite_apply_mk_eq (e := e)
    (γ := γ.map (collapse k).continuous) (Γ := Γ) (g := g)
    (funext fun t ↦ (δ t).property.symm)
    (by change (δ 0).val.2 = _; rw [δ.source, hp])
    (by change (δ 1).val.2 = _; rw [δ.target, hq]; change _ = (⟨a, g * 1⟩ : Cover G); simp)

/-- The fundamental group maps onto the free group of countably infinite rank. -/
theorem free_quotient :
    ∃ x : Space, ∃ f : FundamentalGroup Space x →* FreeGroup ℕ,
      Surjective f := by
  classical
  have : Countable (FreeGroup ℕ) := Function.Injective.countable FreeGroup.toWord_injective
  obtain ⟨f, hf⟩ := exists_surjective_nat (FreeGroup ℕ)
  exact quotient_group _ (hf.comp (invFun_surjective (Infinite.natEmbedding ℤ).injective))

/-- The fundamental group is nonabelian. -/
theorem not_abelian : ¬ AbelianFundamentalGroupSpace Space := by
  intro h
  obtain ⟨p, f, hf⟩ := free_quotient
  obtain ⟨x, y, hxy⟩ := freeGroup_not_abelian (ι := ℕ)
  obtain ⟨u, rfl⟩ := hf x
  obtain ⟨v, rfl⟩ := hf y
  exact hxy (by rw [← map_mul, h.out, map_mul])

/-- The fundamental group is infinitely generated. -/
theorem not_fg : ¬ FinitelyGeneratedFundamentalGroupSpace Space := by
  intro h
  obtain ⟨p, f, hf⟩ := free_quotient
  have := h.out p
  exact freeGroup_not_fg_of_infinite (Group.fg_of_surjective (f := f) hf)

/-- The first integral homology group is infinitely generated. -/
theorem not_fgHomology : ¬ FinitelyGeneratedHomologySpace Space := by
  have : PathPreconnectedSpace Space := pathConnected
  have : PathConnectedSpace Space := PathPreconnectedSpace.pathConnectedSpace
  obtain ⟨_, _, hf⟩ := free_quotient
  exact not_fgHomology_of_freeQuotient hf

end TopologyByExample.IntegerPuncturedPlane

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X] [StronglyLocallyHomogeneousSpace X]

/-- Strong local homogeneity passes to open subspaces. -/
theorem slh_open {s : Set X} (hs : IsOpen s) : StronglyLocallyHomogeneousSpace s := by
  refine ⟨fun x W hw hx ↦ ?_⟩
  obtain ⟨U, hu, hxu, sub, move⟩ := StronglyLocallyHomogeneousSpace.out x.val
    (Subtype.val '' W) (hs.isOpenEmbedding_subtypeVal.isOpenMap W hw) ⟨x, hx, rfl⟩
  refine ⟨Subtype.val ⁻¹' U, hu.preimage continuous_subtypeVal, hxu, ?_, ?_⟩
  · intro z hz
    obtain ⟨y, hy, he⟩ := sub hz
    exact (Subtype.ext he : y = z) ▸ hy
  intro a ha b hb
  obtain ⟨e, he, fix⟩ := move _ ha _ hb
  have outside (z : X) (hz : z ∉ s) : e z = z := by
    refine fix z fun h ↦ ?_
    obtain ⟨y, _, rfl⟩ := sub h
    exact hz y.property
  have hir (z : X) : z ∈ s ↔ e z ∈ s := by
    constructor
    · intro hz
      by_contra h
      exact h (by rw [e.injective (outside (e z) h)]; exact hz)
    intro h
    by_contra hz
    exact hz ((outside z hz) ▸ h)
  exact ⟨e.subtype hir, Subtype.ext he, fun z hz ↦ Subtype.ext (fix z hz)⟩

open TopologyByExample.OpenProblems.Solutions.Sweep29HTwoHomogeneous in
/-- Strong local homogeneity suffices for strong two-homogeneity
on a connected T₁ space unless every point is a cut point. -/
theorem stronglyTwoHomogeneous_of_not_cutPointSpace [PreconnectedSpace X] [T1Space X]
    (h : ¬CutPointSpace X) : StronglyTwoHomogeneousSpace X := by
  cases isEmpty_or_nonempty X with
  | inl he => exact ⟨fun x ↦ isEmptyElim x⟩
  | inr hn =>
    have hc : ∃ p : X, IsPreconnected ({p}ᶜ : Set X) := by
      by_contra! hall
      have : ConnectedSpace X := { toNonempty := hn }
      exact h ⟨hall⟩
    obtain ⟨_, hp⟩ := hc
    exact stronglyTwoHomogeneous_of_stronglyLocallyHomogeneous hp

end TopologyByExample.HomeoGroups

namespace TopologyByExample.IntegerPuncturedPlane

/-- The plane's moving homeomorphisms restrict to this open subset. -/
theorem stronglyLocal : StronglyLocallyHomogeneousSpace Space := by
  have := HomeoGroups.plane_slh
  exact HomeoGroups.slh_open isOpen_region

/-- Removing one more point still leaves the complement of a countable set. -/
theorem no_cut : ¬HasCutPoint Space := by
  have hr : 1 < Module.rank ℝ (ℝ × ℝ) := by
    rw [rank_prod', CommSemiring.rank_self]
    norm_num
  have hcount : regionᶜ.Countable := by
    refine (countable_range (fun n : ℤ ↦ ((n : ℝ), (0 : ℝ)))).mono ?_
    rintro ⟨x, y⟩ h
    have hy : y = 0 := Classical.byContradiction fun hy ↦ h (Or.inl hy)
    have hx : (⌊x⌋ : ℝ) = x := by
      by_contra hx
      exact h (Or.inr ⟨⌊x⌋, (Int.floor_le x).lt_of_ne hx, Int.lt_floor_add_one x⟩)
    exact ⟨⌊x⌋, Prod.ext hx hy.symm⟩
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  apply hp
  rw [← IsInducing.subtypeVal.isPreconnected_image]
  have he : Subtype.val '' ({p}ᶜ : Set Space) = (insert p.val regionᶜ)ᶜ := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact fun h ↦ (h.elim (fun he ↦ hy (Subtype.ext he)) fun hn ↦ hn y.property)
    intro hx
    have hmem : x ∈ region := Classical.byContradiction fun hn ↦ hx (Or.inr hn)
    exact ⟨⟨x, hmem⟩, fun he ↦ hx (Or.inl (congrArg Subtype.val he)), rfl⟩
  rw [he]
  exact ((hcount.insert _).isPathConnected_compl_of_one_lt_rank hr).isConnected.isPreconnected

end TopologyByExample.IntegerPuncturedPlane
