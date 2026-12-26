/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GraphLines
public import Mathlib.Order.Sum.Order
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal

/-!
# Symmetrizable spaces with few homeomorphisms

Take two copies of the least ordinal of cardinality `𝔠`, and join a point `x` of the first copy to
a point `y` of the second copy if `x ≤ y`. This graph has no automorphisms but the identity: points
of the first copy have `𝔠` neighbours and points of the second copy have fewer, the inclusions
between neighbourhoods recover the order, and well-orders are rigid.

The space of this graph is symmetrizable, its points are not `G_δ` sets, its homeomorphisms are
involutions, and they commute.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.GraphLines

/-- The least well-order of cardinality `𝔠`. -/
abbrev W : Type := Cardinal.continuum.ord.ToType

/-- The two copies are ordered one after the other. -/
abbrev Vertex : Type := W ⊕ₗ W

/-- The comparability graph between the two copies. -/
@[expose] def Adj (v w : Vertex) : Prop :=
  match ofLex v, ofLex w with
  | Sum.inl x, Sum.inr y => x ≤ y
  | Sum.inr y, Sum.inl x => x ≤ y
  | _, _ => False

theorem mk_W : Cardinal.mk W = Cardinal.continuum := Cardinal.mk_ord_toType _

theorem mk_vertex : Cardinal.mk Vertex = Cardinal.continuum := by
  change Cardinal.mk (W ⊕ W) = _
  rw [Cardinal.mk_sum, Cardinal.lift_id, mk_W, Cardinal.continuum_add_self]

theorem adj_symm (v w : Vertex) (h : Adj v w) : Adj w v := by
  rcases v with v | v <;> rcases w with w | w <;> exact h

theorem adj_irrefl (v : Vertex) : ¬ Adj v v := by
  rcases v with v | v <;> exact id

theorem mk_Iio_lt (y : W) : Cardinal.mk (Iio y) < Cardinal.continuum :=
  (Cardinal.mk_Iio_lt y (by simp)).trans_eq mk_W

theorem mk_Iic_lt (y : W) : Cardinal.mk (Iic y) < Cardinal.continuum := by
  have h1 : Cardinal.mk (Iio y) < Cardinal.continuum := mk_Iio_lt y
  have h2 : Iic y ⊆ Iio y ∪ {y} := fun x hx ↦
    (lt_or_eq_of_le (show x ≤ y from hx)).imp id id
  refine (Cardinal.mk_le_mk_of_subset h2).trans_lt ((Cardinal.mk_union_le _ _).trans_lt ?_)
  refine Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum h1 ?_
  rw [Cardinal.mk_singleton]
  exact Cardinal.one_lt_aleph0.trans Cardinal.aleph0_lt_continuum

theorem mk_Ici_eq (x : W) : Cardinal.mk (Ici x) = Cardinal.continuum := by
  have h1 : Cardinal.mk (Iio x) < Cardinal.continuum := mk_Iio_lt x
  have hi : Infinite W := Cardinal.infinite_iff.mpr (mk_W ▸ Cardinal.aleph0_le_continuum)
  rw [← compl_Iio, Cardinal.mk_compl_of_infinite _ (by rwa [mk_W]), mk_W]

theorem nbhd_inl (x : W) : Cardinal.mk {w | Adj (Sum.inlₗ x) w} = Cardinal.continuum := by
  refine le_antisymm ((Cardinal.mk_set_le _).trans mk_vertex.le) ?_
  rw [← mk_Ici_eq x]
  exact Cardinal.mk_le_of_injective (f := fun y : Ici x ↦
    (⟨Sum.inrₗ y.val, y.property⟩ : {w | Adj (Sum.inlₗ x) w})) fun y y' h ↦
      Subtype.ext (Sum.inr_injective (congrArg Subtype.val h))

theorem nbhd_inr (y : W) : Cardinal.mk {w | Adj (Sum.inrₗ y) w} < Cardinal.continuum := by
  refine lt_of_le_of_lt ?_ (mk_Iic_lt y)
  refine Cardinal.mk_le_of_surjective (f := fun x : Iic y ↦
    (⟨Sum.inlₗ x.val, x.property⟩ : {w | Adj (Sum.inrₗ y) w})) ?_
  rintro ⟨w | w, hw⟩
  · exact ⟨⟨w, hw⟩, rfl⟩
  · exact absurd hw id

theorem rigid : Rigid Adj := by
  intro σ hσ
  have hcard (v : Vertex) : Cardinal.mk {w | Adj (σ v) w} = Cardinal.mk {w | Adj v w} := by
    refine (Cardinal.mk_congr (σ.subtypeEquiv fun w ↦ ?_)).symm
    exact hσ v w
  have hl (x : W) : ∃ x', σ (Sum.inlₗ x) = Sum.inlₗ x' := by
    have h := (hcard (Sum.inlₗ x)).trans (nbhd_inl x)
    rcases h' : σ (Sum.inlₗ x) with x' | y
    · exact ⟨x', rfl⟩
    · rw [h'] at h
      exact absurd h (nbhd_inr y).ne
  have hr (y : W) : ∃ y', σ (Sum.inrₗ y) = Sum.inrₗ y' := by
    have h := (hcard (Sum.inrₗ y)).trans_lt (nbhd_inr y)
    rcases h' : σ (Sum.inrₗ y) with x | y'
    · rw [h'] at h
      exact absurd (nbhd_inl x) h.ne
    · exact ⟨y', rfl⟩
  choose f hf using hl
  choose g hg using hr
  have hfg (x y : W) : x ≤ y ↔ f x ≤ g y := by
    have := hσ (Sum.inlₗ x) (Sum.inrₗ y)
    rwa [hf, hg] at this
  have hgs (y' : W) : ∃ y, g y = y' := by
    obtain ⟨v, hv⟩ := σ.surjective (Sum.inrₗ y')
    rcases v with x | y
    · have h := (hf x).symm.trans hv
      exact absurd h Sum.inl_ne_inr
    · exact ⟨y, Sum.inr_injective ((hg y).symm.trans hv)⟩
  have hfs (x' : W) : ∃ x, f x = x' := by
    obtain ⟨v, hv⟩ := σ.surjective (Sum.inlₗ x')
    rcases v with x | y
    · exact ⟨x, Sum.inl_injective ((hf x).symm.trans hv)⟩
    · have h := (hg y).symm.trans hv
      exact absurd h Sum.inr_ne_inl
  have hle (x x' : W) : f x ≤ f x' ↔ x ≤ x' := by
    constructor
    · intro h
      exact (hfg x x').mpr (h.trans ((hfg x' x').mp le_rfl))
    · intro h
      obtain ⟨y, hy⟩ := hgs (f x')
      rw [← hy]
      exact (hfg x y).mp (h.trans ((hfg x' y).mpr hy.ge))
  have hfi : Function.Injective f := fun x x' h ↦
    le_antisymm ((hle _ _).mp h.le) ((hle _ _).mp h.ge)
  let F : W ≃o W := ⟨Equiv.ofBijective f ⟨hfi, hfs⟩, hle _ _⟩
  have hF (x : W) : f x = x := DFunLike.congr_fun (Subsingleton.elim F (OrderIso.refl W)) x
  have hG (y : W) : g y = y := by
    refine le_antisymm ?_ ?_
    · have := (hfg (g y) y).mpr (hF _).le
      exact this
    · have := (hfg y y).mp le_rfl
      rwa [hF] at this
  intro v
  rcases v with x | y
  · exact (hf x).trans (congrArg Sum.inlₗ (hF x))
  · exact (hg y).trans (congrArg Sum.inrₗ (hG y))

instance : Nonempty (Pt Adj) := by
  have : Nonempty W := Cardinal.mk_ne_zero_iff.mp (mk_W ▸ Cardinal.continuum_ne_zero)
  obtain ⟨x⟩ := this
  exact ⟨⟨(Sum.inlₗ x, Sum.inrₗ x), Sum.inl_ne_inr, Or.inl le_rfl⟩⟩

end TopologyByExample.OpenProblems.Resolved.GraphLines
