/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMarkers
import all TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMarkers
import TopologyByExample.Operators.CoreProductTransfers
import Mathlib.Tactic.TypeStar

/-!
# Controlling semiregularity with a fixed symmetry group

A finite connected order can acquire a short leaf above a minimum, become
semiregular, and retain the same homeomorphism group and stabilizer signs.
A preliminary product with a rigid rooted order prevents any old maximal
point being confused with a leaf. The dimension bound is preserved throughout.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended

open Set FastCap Decoration

namespace Leaves

variable {X : Type} [PartialOrder X]

private def lift {f : Equiv.Perm X} (hf : PreservesOrder f) :
    Equiv.Perm (Semiregularization X) :=
  extend f (fun x ↦ not_congr (isMax_apply_iff_of_preservesOrder hf x))

private theorem lift_ok {f : Equiv.Perm X} (hf : PreservesOrder f) :
    PreservesOrder (lift hf) := preservesOrder_extend _ hf

private theorem fix_iff {f : Equiv.Perm X} (hf : PreservesOrder f)
    (x : Semiregularization X) :
    lift hf x = x ↔ f ((collapse {z | ¬ IsMax z}).r x) = (collapse {z | ¬ IsMax z}).r x := by
  cases x with
  | of x => exact of_injective.eq_iff
  | top x => exact ⟨fun h ↦ congrArg Subtype.val (top.inj h),
      fun h ↦ congrArg top (Subtype.ext h)⟩

variable (hb : ∀ x : X, IsMax x → ¬ IsDownBeatPoint x)
include hb

private theorem restrict {g : Equiv.Perm (Semiregularization X)} (hg : PreservesOrder g) :
    ∃ (f : Equiv.Perm X) (hf : PreservesOrder f), g = lift hf := by
  obtain ⟨f, hf, hh, _⟩ := Rigidify.restrict (Rigidify.semi_old hb) hg
  refine ⟨f, hf, Equiv.ext ?_⟩
  rintro (x | t)
  · exact hh x
  obtain ⟨u, hu, hu'⟩ := Rigidify.leaves hg hf hh t
  exact hu.trans (congrArg top (Subtype.ext hu'.symm))

/-- A maximal point with a greatest strict predecessor must be a new leaf. -/
theorem rigid : OrderRigid (Semiregularization X) ↔ OrderRigid X := by
  constructor
  · exact fun h f hf x ↦ of_injective (h _ (lift_ok hf) (of x))
  intro h g hg x
  obtain ⟨f, hf, rfl⟩ := restrict hb hg
  exact (fix_iff hf x).mpr (h f hf _)

/-- The automorphism group is abelian precisely when the old group is. -/
theorem abelian :
    OrderAutomorphismsCommute (Semiregularization X) ↔ OrderAutomorphismsCommute X :=
  ⟨fun h ↦ of_not_not fun hn ↦ not_orderAutomorphismsCommute (fun _ ↦ Iff.rfl) hn h,
    Rigidify.commute_decoration hb⟩

/-- A symmetry fixes a leaf precisely when it fixes the support. -/
theorem hfpp : OrderAutomorphismFixedPointProperty (Semiregularization X) ↔
    OrderAutomorphismFixedPointProperty X := by
  constructor
  · intro h f hf
    obtain ⟨x, hx⟩ := h _ (lift_ok hf)
    exact ⟨_, (fix_iff hf x).mp hx⟩
  intro h g hg
  obtain ⟨f, hf, rfl⟩ := restrict hb hg
  obtain ⟨x, hx⟩ := h f hf
  exact ⟨of x, congrArg of hx⟩

variable [TopologicalSpace X] [Topology.IsUpperSet X]

/-- Adding leaves preserves the existence of a point with trivial stabilizer. -/
theorem stabilizers : Stabilizers (Semiregularization X) ↔ Stabilizers X := by
  constructor
  · intro h x
    obtain ⟨u, hu, hne⟩ := h (of x)
    obtain ⟨f, hf, he⟩ := restrict hb (preservesOrder_toEquiv u)
    refine ⟨toHomeomorph f hf, of_injective ((DFunLike.congr_fun he (of x)).symm.trans hu), ?_⟩
    intro h'
    apply hne
    exact Homeomorph.ext fun z ↦ (DFunLike.congr_fun he z).trans
      ((fix_iff hf z).mpr (DFunLike.congr_fun h' _))
  intro h z
  obtain ⟨u, hu, hne⟩ := h ((collapse {z | ¬ IsMax z}).r z)
  have hf := preservesOrder_toEquiv u
  refine ⟨toHomeomorph _ (lift_ok hf), (fix_iff hf z).mpr hu, ?_⟩
  intro he
  exact hne (Homeomorph.ext fun x ↦ of_injective (DFunLike.congr_fun he (of x)))

/-- Attach leaves to every nonmaximum. The resulting semiregular order has
a cut point and a short leaf. -/
theorem supported [Finite X] {r : Slices.Row 32} {s : Bool}
    (h : ∀ i, (coordinate i).holds X ↔ r i = true) (hs : Stabilizers X ↔ s = true)
    (hn : r 8 = false) (he : r 11 = false) (hc : r 13 = true) :
    Supported (decoratedRow r (r 6) (r 7) true (r 20)) s := by
  have : T0Space X := t0Space_of_isUpperSet
  have nn : ¬ NormalSpace X := fun hh ↦ Bool.false_ne_true (hn.symm.trans ((h 8).mp hh))
  have : Nontrivial X := by
    by_contra! hh
    exact nn inferInstance
  have : PreconnectedSpace X := (h 13).mpr hc
  obtain ⟨x, -, hx⟩ := Finite.exists_le_maximal (α := Xᵒᵈ) (p := fun _ ↦ True)
    (a := OrderDual.toDual (Classical.arbitrary X)) trivial
  have hm : IsMin (OrderDual.ofDual x) := fun _ h ↦ hx.2 trivial h
  have hu : OrderDual.ofDual x ∈ {z | ¬ IsMax z} :=
    fun ha ↦ Rigidify.noIsolated nn _ ha hm
  have h' := decorated (S := {z | ¬ IsMax z}) (semi := true) h hn he
    ((rigid hb).trans (rigidSpace_iff.symm.trans (h 6)))
    ((abelian hb).trans (abelianHomeomorphismGroup_iff.symm.trans (h 7)))
    (iff_of_true Semiregularization.semiregularSpace rfl)
    ((hfpp hb).trans (homeomorphismFixedPointProperty_iff.symm.trans (h 20)))
  exact ⟨Semiregularization X, inferInstance, inferInstance, inferInstance,
    inferInstance, h', (cut_of_minimum hm hu).trans (h' 13),
    (stabilizers hb).trans hs, leaf_of_minimum hm hu⟩

end Leaves

namespace RootedProduct

variable {X Y : Type} [PartialOrder X] [PartialOrder Y] [OrderBot Y] [Nontrivial Y]

/-- Decreasing each coordinate in turn rules out a greatest strict predecessor. -/
theorem noBeat (hx : ∀ x : X, IsMax x → ¬ IsMin x) (p : X × Y) (hp : IsMax p) :
    ¬ IsDownBeatPoint p := by
  obtain ⟨x, y⟩ := p
  obtain ⟨mx, my⟩ := Prod.isMax_iff.mp hp
  obtain ⟨z, hz⟩ := not_isMin_iff.mp (hx x mx)
  have hy : ⊥ < y := bot_lt_iff_ne_bot.mpr (fun h ↦ not_isMax_bot (h ▸ my))
  rintro ⟨q, hq, hg⟩
  exact hq.not_ge ⟨(hg (x, ⊥) (lt_of_le_not_ge ⟨le_rfl, hy.le⟩
    (fun h ↦ hy.not_ge h.2))).1,
    (hg (z, y) (lt_of_le_not_ge ⟨hz.le, le_rfl⟩ (fun h ↦ hz.not_ge h.1))).2⟩

end RootedProduct

open RootedProduct

variable {r : Slices.Row 32} {s cut : Bool}

/-- Use a rigid product before adding leaves. This keeps every symmetry
coordinate and supplies a semiregular model independently of the dimension. -/
theorem Supported.semi {Y : Type} [PartialOrder Y] [OrderBot Y] [TopologicalSpace Y]
    [Topology.IsUpperSet Y] [Finite Y] [Nontrivial Y]
    (hr : Supported r s) (hn : r 8 = false) (he : r 11 = false) (hc : r 13 = true)
    (hy : FilterDivisibility Y) (hg : RigidSpace Y) :
    Supported (decoratedRow r (r 6) (r 7) true (r 20)) s := by
  classical
  obtain ⟨X, _, _, _, _, h, _, hs, hx⟩ := hr
  let : Topology.IsUpperSet (X × Y) := Topology.IsUpperSet.prod
  have : PreconnectedSpace X := (h 13).mpr hc
  have nn : ¬ NormalSpace X := fun hh ↦ Bool.false_ne_true (hn.symm.trans ((h 8).mp hh))
  have na : AbelianHomeomorphismGroup Y := by
    constructor
    intro f g
    rw [hg.out f, hg.out g]
  have ns : ¬ Stabilizers Y := by
    intro hk
    obtain ⟨_, _, hne⟩ := hk ⊥
    exact hne (hg.out _)
  have hr' : OrderRigid (X × Y) ↔ r 6 = true := by
    rw [← rigidSpace_iff, Columns.rigid hx hy, and_iff_left hg]
    exact h 6
  have ha' : OrderAutomorphismsCommute (X × Y) ↔ r 7 = true := by
    rw [← abelianHomeomorphismGroup_iff, Columns.abelian hx hy, and_iff_left na]
    exact h 7
  have hs' : Stabilizers (X × Y) ↔ s = true := by
    rw [Columns.stabilizers hx hy, or_iff_left ns, hs]
  have h' := projection.row h (fun hh ↦ nn (normal hh))
    (fun hh ↦ Bool.false_ne_true (he.symm.trans ((h 11).mp (extremal hh))))
    (dimension.trans (h 12)) hr' ha' decide_eq_true_iff.symm
    (homeomorphismFixedPointProperty_iff.symm.trans ((Columns.hfpp hx hy).trans (h 20)))
  have hh := Leaves.supported (noBeat (Rigidify.noIsolated nn)) h' hs' rfl rfl hc
  rw [decorate_twice] at hh
  exact hh

namespace Markers

/-- The full set, labelled zero, is least in the reverse inclusion order. -/
local instance : OrderBot fixed.Space where
  bot := ⟨0, by decide⟩
  bot_le := by decide +kernel

local instance : Nontrivial fixed.Space :=
  ⟨⟨⟨0, by decide⟩, ⟨1, by decide⟩, by decide⟩⟩

/-- The rigid nine-point marker followed by the leaf construction makes
any supported connected model semiregular. -/
theorem fixed_semi (hr : Supported r s) (hn : r 8 = false) (he : r 11 = false)
    (hc : r 13 = true) :
    Supported (decoratedRow r (r 6) (r 7) true (r 20)) s :=
  hr.semi hn he hc (criterion (c := fixed) (by decide +kernel)) rigid_fixed

end Markers

/-- Preserve all the symmetry bits while prescribing semiregularity. -/
theorem Realises.supported (hr : Realises r cut s) (hn : r 8 = false) (he : r 11 = false)
    (hc : r 13 = true) (semi : Bool) :
    Supported (decoratedRow r (r 6) (r 7) semi (r 20)) s := by
  have h := supportedSingle hr hn he
  cases semi with
  | false => exact h
  | true =>
    have h' := Markers.fixed_semi h rfl rfl hc
    unfold capRow at h'
    rw [decorate_twice] at h'
    exact h'

/-- In the connected case set the cut-point and semiregularity signs
independently. The other coordinates are unchanged. -/
theorem Realises.choose (hr : Realises r cut s) (hn : r 8 = false) (he : r 11 = false)
    (hc : r 13 = true) (semi c : Bool) :
    Realises (decoratedRow r (r 6) (r 7) semi (r 20)) c s := by
  have h := hr.supported hn he hc semi
  cases c with
  | true =>
    have h' := h.realises
    change Realises _ (r 13) s at h'
    rwa [hc] at h'
  | false => exact fixed_product_decorated h hc

end TopologyByExample.FinitePoset.Extended
