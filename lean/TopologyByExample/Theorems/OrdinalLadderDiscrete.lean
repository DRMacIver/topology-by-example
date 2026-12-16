/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiamondLadders
public import TopologyByExample.Theorems.SparseTwin002

/-!
# `TopologyByExample.Theorems.OrdinalLadderDiscrete`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.DiamondEnumerations
section _Consolidated_001

/-!
# Delayed enumeration of countable subsets of an ordinal strip

Diamond enumerates every countable subset of `ω₁ × ℕ` at a limit stage strictly
above a bound for its first coordinates. This is the bookkeeping used to preserve
separations in the Nyikos construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order
open scoped Cardinal Ordinal

namespace TopologyByExample.OrdinalCombinatorics

/-- The first uncountable ordinal has a least element. -/
local instance : OrderBot OmegaOne := WellFoundedLT.toOrderBot OmegaOne

/-- The countable-height strip over the first uncountable ordinal. -/
abbrev OrdinalStrip := OmegaOne × ℕ

/-- The strip has cardinality `ℵ₁`. -/
theorem cardinal_ordinalStrip : Cardinal.mk OrdinalStrip = ℵ₁ := by
  simp only [OrdinalStrip, Cardinal.mk_prod, Cardinal.mk_nat,
    RudinDowker.cardinal_index, Nat.cast_zero, zero_add, Cardinal.lift_id,
    Cardinal.aleph_mul_aleph0]

/-- A fixed coding of the strip by the first uncountable ordinal. -/
def stripEquiv : OrdinalStrip ≃ OmegaOne :=
  Classical.choice (Cardinal.eq.1 (by
    rw [cardinal_ordinalStrip, RudinDowker.cardinal_index]
    simp))

/-- A delayed list of all countable subsets of the strip. -/
structure StripEnumeration where
  /-- The countable set considered at a limit stage. -/
  listed : LimitStage → Set OrdinalStrip
  /-- Every listed set lies strictly below an earlier stage. -/
  bounded : ∀ a, ∃ b < a.val, listed a ⊆ {x | x.1 < b}
  /-- Every countable subset appears. -/
  enumerates : ∀ A : Set OrdinalStrip, A.Countable → ∃ a, listed a = A

/-- Diamond provides the delayed countable-set enumeration on the ordinal strip. -/
theorem Diamond.stripEnumeration (h : Diamond) : Nonempty StripEnumeration := by
  classical
  obtain ⟨d⟩ := h
  let candidate (a : LimitStage) := stripEquiv ⁻¹' d.guess a
  let acceptable (a : LimitStage) := ∃ b < a.val, candidate a ⊆ {x | x.1 < b}
  let listed (a : LimitStage) := if acceptable a then candidate a else ∅
  refine ⟨⟨listed, ?_, ?_⟩⟩
  · intro a
    dsimp only [listed]
    split_ifs with ha
    · exact ha
    · exact ⟨⊥, a.property.bot_lt, empty_subset _⟩
  · intro A hA
    obtain ⟨b, hb⟩ := exists_bound_of_countable (hA.image Prod.fst)
    obtain ⟨c, hc⟩ := exists_bound_of_countable (hA.image stripEquiv)
    obtain ⟨a, hca, ha⟩ := d.guess_bounded_limit
      (A := stripEquiv '' A) (b := max b c)
      (fun x hx ↦ show x < max b c from
        (show x < c from hc hx).trans_le (le_max_right _ _))
    have hcandidate : candidate a = A := by
      dsimp only [candidate]
      rw [ha, preimage_image_eq _ stripEquiv.injective]
    have hacceptable : acceptable a := by
      refine ⟨b, (le_max_left _ _).trans_lt hca, ?_⟩
      rw [hcandidate]
      exact fun x hx ↦ hb ⟨x, hx, rfl⟩
    refine ⟨a, ?_⟩
    dsimp only [listed]
    split_ifs
    exact hcandidate

end TopologyByExample.OrdinalCombinatorics

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.OrdinalBlocks
section _Consolidated_002

/-!
# Countable blocks in the first uncountable ordinal

Every countable ordinal has a unique expression `ω * α + p` with `p` finite.
This identifies the block coordinates of the Nyikos recursion with its original
ordinal-strip carrier, rather than replacing that carrier by an unrelated model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order
open scoped Cardinal Ordinal

namespace TopologyByExample.OrdinalCombinatorics

/-- The ordinal at finite position `p` in block `a`. -/
def blockCoordinate (a : OmegaOne) (p : ℕ) : OmegaOne :=
  Ordinal.ToType.mk ⟨Ordinal.omega0 * a.toOrd.val + p, by
    have ha : a.toOrd.val < Ordinal.omega 1 := by
      simpa only [Nat.cast_zero, zero_add, mem_Iio] using a.toOrd.property
    simpa only [Nat.cast_zero, zero_add, mem_Iio] using
      Ordinal.isPrincipal_add_omega 1
        (Ordinal.isPrincipal_mul_omega 1 Ordinal.omega0_lt_omega_one ha)
        ((Ordinal.natCast_lt_omega0 p).trans Ordinal.omega0_lt_omega_one)⟩

/-- The ordinal represented by the block coordinate. -/
@[simp]
theorem toOrd_blockCoordinate (a : OmegaOne) (p : ℕ) :
    (blockCoordinate a p).toOrd.val = Ordinal.omega0 * a.toOrd.val + p := by
  simp [blockCoordinate, Ordinal.ToType.toOrd]

/-- Block coordinates have unique indices and finite positions. -/
theorem injective_blockCoordinate :
    Function.Injective (fun x : OmegaOne × ℕ ↦ blockCoordinate x.1 x.2) := by
  rintro ⟨a, p⟩ ⟨b, q⟩ h
  have he := congrArg (fun x : OmegaOne ↦ x.toOrd.val) h
  simp only [toOrd_blockCoordinate] at he
  have hp : p = q := by
    have hm := congrArg (fun o : Ordinal ↦ o % Ordinal.omega0) he
    simpa only [Ordinal.mul_add_mod_self, Ordinal.natCast_mod_omega0, Nat.cast_inj] using hm
  subst q
  have hab : a.toOrd.val = b.toOrd.val := by
    have hd := congrArg (fun o : Ordinal ↦ o / Ordinal.omega0) he
    simpa only [Ordinal.mul_add_div _ Ordinal.omega0_ne_zero,
      Ordinal.div_eq_zero_of_lt (Ordinal.natCast_lt_omega0 p), add_zero] using hd
  have hab' : a = b := Ordinal.ToType.mk.symm.injective (Subtype.ext hab)
  subst b
  rfl

/-- Every countable ordinal lies in a unique countable block. -/
theorem surjective_blockCoordinate :
    Function.Surjective (fun x : OmegaOne × ℕ ↦ blockCoordinate x.1 x.2) := by
  intro x
  let a : Ordinal := x.toOrd.val / Ordinal.omega0
  have ha : a ∈ Iio (Ordinal.omega ((0 : ℕ) + 1)) :=
    ((Ordinal.le_mul_right a Ordinal.omega0_pos).trans
      (Ordinal.mul_div_le _ _)).trans_lt x.toOrd.property
  obtain ⟨p, hp⟩ := Ordinal.lt_omega0.1 (Ordinal.mod_lt x.toOrd.val Ordinal.omega0_ne_zero)
  refine ⟨(Ordinal.ToType.mk ⟨a, ha⟩, p), ?_⟩
  apply Ordinal.ToType.mk.symm.injective
  apply Subtype.ext
  rw [toOrd_blockCoordinate]
  simp only [Ordinal.ToType.toOrd, OrderIso.symm_apply_apply]
  rw [← hp]
  exact Ordinal.div_add_mod _ _

/-- The ordinal representatives have exactly the same strict order. -/
theorem toOrd_lt_iff (a b : OmegaOne) : a.toOrd.val < b.toOrd.val ↔ a < b :=
  Ordinal.ToType.mk.symm.lt_iff_lt

/-- A block point lies before the beginning of another block exactly when its index does. -/
theorem blockCoordinate_lt_start_iff (a b : OmegaOne) (p : ℕ) :
    blockCoordinate a p < blockCoordinate b 0 ↔ a < b := by
  rw [← toOrd_lt_iff, toOrd_blockCoordinate, toOrd_blockCoordinate]
  simp only [Nat.cast_zero, add_zero]
  rw [Ordinal.lt_mul_iff_div_lt Ordinal.omega0_ne_zero,
    Ordinal.mul_add_div _ Ordinal.omega0_ne_zero,
    Ordinal.div_eq_zero_of_lt (Ordinal.natCast_lt_omega0 p), add_zero, toOrd_lt_iff]

/-- The beginning of a block precedes all its positions. -/
theorem start_le_blockCoordinate (a : OmegaOne) (p : ℕ) :
    blockCoordinate a 0 ≤ blockCoordinate a p := by
  apply Ordinal.ToType.mk.symm.le_iff_le.1
  change (blockCoordinate a 0).toOrd.val ≤ (blockCoordinate a p).toOrd.val
  simp only [toOrd_blockCoordinate, Nat.cast_zero, add_zero]
  exact le_self_add

/-- A nonzero countable ordinal that is an ordinal limit is a limit in the small index type. -/
theorem isSuccLimit_of_toOrd {a : OmegaOne} (ha : IsSuccLimit a.toOrd.val) :
    IsSuccLimit a := by
  have hs : IsSuccLimit a.toOrd := by
    constructor
    · rw [not_isMin_iff]
      exact ⟨⟨0, (ha.pos.trans a.toOrd.property)⟩, ha.pos⟩
    · rw [isSuccPrelimit_iff_forall_lt_nonempty_Ioo]
      intro b hb
      obtain ⟨c, hbc, hca⟩ := ha.lt_iff_nonempty_Ioo.1 hb
      exact ⟨⟨c, hca.trans a.toOrd.property⟩, hbc, hca⟩
  simpa only [Ordinal.ToType.toOrd, OrderIso.apply_symm_apply] using
    Ordinal.ToType.mk.isNormal.map_isSuccLimit hs

/-- Every block after the initial one starts at a nonzero limit ordinal. -/
theorem isSuccLimit_blockStart (a : OmegaOne) (ha : 0 < a.toOrd.val) :
    IsSuccLimit (blockCoordinate a 0) := by
  apply isSuccLimit_of_toOrd
  rw [toOrd_blockCoordinate]
  simpa only [Nat.cast_zero, add_zero] using
    Ordinal.isSuccLimit_mul_left Ordinal.isSuccLimit_omega0 ha

/-- The exact bijection between block positions and original countable ordinals. -/
def blockEquiv : OmegaOne × ℕ ≃ OmegaOne :=
  Equiv.ofBijective (fun x ↦ blockCoordinate x.1 x.2)
    ⟨injective_blockCoordinate, surjective_blockCoordinate⟩

/-- The block representation of the original countable-height strip. -/
def blockStripEquiv : (OmegaOne × ℕ) × ℕ ≃ OrdinalStrip :=
  blockEquiv.prodCongr (Equiv.refl ℕ)

/-- The physical first coordinate of a block point is exactly `ω * α + p`. -/
@[simp]
theorem blockStripEquiv_apply (a : OmegaOne) (p q : ℕ) :
    blockStripEquiv ((a, p), q) = (blockCoordinate a p, q) := rfl

/-- A limit in the small ordinal index is an ordinal limit in its original representation. -/
theorem isSuccLimit_toOrd {a : OmegaOne} (ha : IsSuccLimit a) :
    IsSuccLimit a.toOrd.val := by
  have h := Ordinal.ToType.mk.symm.isNormal.map_isSuccLimit ha
  exact h.subtypeVal (IsLowerSet.Iio _)

/-- Every nonzero countable limit ordinal is the beginning of exactly one block. -/
theorem exists_blockStart (a : LimitStage) :
    ∃ b : OmegaOne, ∃ hb : 0 < b.toOrd.val,
      (⟨blockCoordinate b 0, isSuccLimit_blockStart b hb⟩ : LimitStage) = a := by
  obtain ⟨⟨b, p⟩, hp⟩ := surjective_blockCoordinate a.val
  have hlimit := isSuccLimit_toOrd a.property
  rw [← hp, toOrd_blockCoordinate, Ordinal.isSuccLimit_add_iff] at hlimit
  rcases hlimit with hnat | ⟨hzero, hblock⟩
  · exact ((lt_irrefl (p : Ordinal)) (Ordinal.natCast_lt_of_isSuccLimit hnat p)).elim
  · have hpzero : p = 0 := by exact_mod_cast hzero
    subst p
    have hb : 0 < b.toOrd.val := by
      by_contra hn
      have hz : b.toOrd.val = 0 := le_antisymm (le_of_not_gt hn) zero_le
      have hpos := hblock.pos
      rw [hz, mul_zero] at hpos
      exact (lt_irrefl 0) hpos
    exact ⟨b, hb, Subtype.ext hp⟩

end TopologyByExample.OrdinalCombinatorics

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.OrdinalLadderDiscrete
section _Consolidated_003

/-!
# Closed discrete ladder strips at a countable stage

If initial rectangles are open in an ordinal strip, a ladder approaching the
stage boundary, crossed with the natural numbers, is closed discrete. This is
the discrete family expanded into compact clopen pieces at the next Nyikos block.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OrdinalCombinatorics

/-- The actual ordinal strip strictly before a given first-coordinate bound. -/
abbrev InitialStrip (a : OmegaOne) := {x : OrdinalStrip // x.1 < a}

/-- Every proper initial strip is countable. -/
instance (a : OmegaOne) : Countable (InitialStrip a) := by
  let f : InitialStrip a → Iio a × ℕ := fun x ↦ (⟨x.val.1, x.property⟩, x.val.2)
  apply Function.Injective.countable (f := f)
  intro x y h
  apply Subtype.ext
  exact Prod.ext (congrArg (fun z : Iio a × ℕ ↦ z.1.val) h)
    (congrArg (fun z : Iio a × ℕ ↦ z.2) h)

namespace Ladder

/-- A point of the ladder strip, viewed in the actual earlier carrier. -/
def ladderPoint {a : OmegaOne} (L : Ladder a) (i : ℕ × ℕ) : InitialStrip a :=
  ⟨(L.point i.1, i.2), L.below i.1⟩

/-- Distinct ladder positions and heights give distinct points. -/
theorem injective_ladderPoint {a : OmegaOne} (L : Ladder a) : Function.Injective L.ladderPoint := by
  intro x y h
  exact Prod.ext (L.strictMono.injective (congrArg (fun z : InitialStrip a ↦ z.val.1) h))
    (congrArg (fun z : InitialStrip a ↦ z.val.2) h)

/-- The ladder-point family is locally finite whenever all initial rectangles are open. -/
theorem locallyFinite_ladderPoints {a : OmegaOne} (L : Ladder a)
    [TopologicalSpace (InitialStrip a)]
    (hrect : ∀ b k, IsOpen {x : InitialStrip a | x.val.1 < b ∧ x.val.2 < k}) :
    LocallyFinite (fun i ↦ ({L.ladderPoint i} : Set (InitialStrip a))) := by
  intro x
  obtain ⟨N, hN⟩ := L.cofinal x.val.1 x.property
  let U : Set (InitialStrip a) := {y | y.val.1 < L.point N ∧ y.val.2 < x.val.2 + 1}
  refine ⟨U, (hrect (L.point N) (x.val.2 + 1)).mem_nhds ⟨hN, Nat.lt_succ_self _⟩,
    ((finite_Iio N).prod (finite_Iio (x.val.2 + 1))).subset ?_⟩
  rintro ⟨n, i⟩ ⟨y, hy, hyU⟩
  have he : y = L.ladderPoint (n, i) := hy
  subst y
  exact ⟨L.strictMono.lt_iff_lt.1 hyU.1, hyU.2⟩

/-- The ladder strip is a discrete family of singleton sets. -/
theorem discrete_ladderPoints {a : OmegaOne} (L : Ladder a)
    [TopologicalSpace (InitialStrip a)] [T1Space (InitialStrip a)]
    (hrect : ∀ b k, IsOpen {x : InitialStrip a | x.val.1 < b ∧ x.val.2 < k}) :
    IsDiscreteFamily (fun i ↦ ({L.ladderPoint i} : Set (InitialStrip a))) := by
  apply isDiscreteFamily_of_pairwiseDisjoint_of_isClosed_biUnion
  · intro i j hij
    exact disjoint_singleton.2 (fun h ↦ hij (L.injective_ladderPoint h))
  · intro J
    have hlf := (L.locallyFinite_ladderPoints hrect).comp_injective
      (g := fun i : J ↦ i.val) Subtype.val_injective
    simpa only [iUnion_subtype, Function.comp_def] using
      hlf.isClosed_iUnion (fun _ ↦ isClosed_singleton)

/-- The union of the ladder points is closed in the earlier stage. -/
theorem isClosed_ladderStrip {a : OmegaOne} (L : Ladder a)
    [TopologicalSpace (InitialStrip a)] [T1Space (InitialStrip a)]
    (hrect : ∀ b k, IsOpen {x : InitialStrip a | x.val.1 < b ∧ x.val.2 < k}) :
    IsClosed (range L.ladderPoint) := by
  convert (L.locallyFinite_ladderPoints hrect).isClosed_iUnion
    (fun _ ↦ isClosed_singleton) using 1
  ext x
  simp

end Ladder

end TopologyByExample.OrdinalCombinatorics

end
end _Consolidated_003
