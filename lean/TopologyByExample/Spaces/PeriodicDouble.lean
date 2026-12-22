/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PeriodicBlock
public import TopologyByExample.Spaces.KhalimskyLine

/-!
# The attaching map of a periodic double of Higman's group

Let `T` be the infinite cyclic cover of a Baumslag–Solitar block and `Q` the opposite
four-block order, whose fundamental group is Higman's group. Labels on the block raise the
level by zero or one. Points from which some label raises it form a lower set, and none of
them lies above a point by a raising edge. Send them to even points of the Khalimsky line and
the others to odd points. Together with the embedding of the block this gives a continuous map from
`T` to the product of `Q` with the line, injective on fundamental groups and commuting with
the action of the integers.

`PeriodicDoubleProfile` studies the double of the product along `T`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Set

namespace TopologyByExample.PeriodicDouble

open FinitePoset FinitePoset.EdgePath FinitePoset.HigmanAspherical GroupTheory AsphericalUnion
open BaumslagSolitar12 PeriodicBlock

/-- The label of a comparable pair raises the level by zero or one. -/
theorem raise (x y : Block) : (eps (mapLabel height blockOpLabel) x y).toAdd = 0 ∨
    (eps (mapLabel height blockOpLabel) x y).toAdd = 1 := by
  unfold eps
  split_ifs with h
  · have hm : blockOpLabel ⟨(x, y), h⟩ ∈ bsVals := by
      change packedLabel bsVals blockOpTabs 3 x.val y.val ∈ bsVals
      unfold packedLabel
      rw [List.getD_eq_getElem?_getD]
      rcases he : bsVals[(blockOpTabs.getD x.val 0 >>> (3 * y.val)) % 2 ^ 3]? with _ | g
      · simp [bsVals]
      · exact List.mem_of_getElem? he
    change (height (blockOpLabel ⟨(x, y), h⟩)).toAdd = 0 ∨
      (height (blockOpLabel ⟨(x, y), h⟩)).toAdd = 1
    simp only [bsVals, List.mem_cons, List.not_mem_nil, or_false] at hm
    rcases hm with h | h | h | h | h <;> rw [h] <;> simp [height_b, height_s]
  · exact Or.inl rfl

/-- Points from which some comparison raises the level. -/
def Low (x : Block) : Prop :=
  ∃ y, x ≤ y ∧ (eps (mapLabel height blockOpLabel) x y).toAdd = 1

private theorem add {x y z : Block} (h : x ≤ y) (k : y ≤ z) :
    (eps (mapLabel height blockOpLabel) x y).toAdd +
      (eps (mapLabel height blockOpLabel) y z).toAdd =
        (eps (mapLabel height blockOpLabel) x z).toAdd :=
  congrArg Multiplicative.toAdd (eps_mul cocycle h k)

theorem low_of_le {x y : Block} (h : x ≤ y) (hy : Low y) :
    Low x ∧ (eps (mapLabel height blockOpLabel) x y).toAdd = 0 := by
  obtain ⟨z, hz, h1⟩ := hy
  have ha := add h hz
  rcases raise x y with h0 | h0 <;> rcases raise x z with h2 | h2
  · omega
  · exact ⟨⟨z, h.trans hz, h2⟩, h0⟩
  · omega
  · omega

open Classical in
/-- The position of a point on the Khalimsky line. -/
def position (p : PeriodicBlock.Space) : KhalimskyLine :=
  ⟨2 * p.coord.toAdd + if Low p.proj then 0 else -1⟩

theorem position_mono : Monotone position := by
  intro p q h
  have hc : q.coord.toAdd = p.coord.toAdd +
      (eps (mapLabel height blockOpLabel) p.proj q.proj).toAdd :=
    congrArg Multiplicative.toAdd h.2.symm
  rw [KhalimskyLine.le_def]
  unfold position
  rcases raise p.proj q.proj with h0 | h1
  · by_cases hq : Low q.proj
    · simp only [(low_of_le h.1 hq).1, hq, ite_true]
      omega
    · by_cases hp : Low p.proj <;> simp only [hp, hq, ite_true, ite_false] <;> omega
  · have hp : Low p.proj := ⟨_, h.1, h1⟩
    have hq : ¬ Low q.proj := fun hq ↦ by
      have := (low_of_le h.1 hq).2
      omega
    simp only [hp, hq, ite_true, ite_false]
    omega

/-- The block inside the opposite four-block order. -/
def inside : Block ↪o hopCode.Space := (blockXA false).trans (xaHop false)

/-- The product of the acyclic order with the line. -/
abbrev Base : Type := hopCode.Space × KhalimskyLine

/-- The attaching map. -/
def attach : C(PeriodicBlock.Space, Base) :=
  ((embMap inside).comp (LabelledCover.projMap cocycle)).prodMk
    ⟨position, Topology.IsUpperSet.monotone_iff_continuous.mp position_mono⟩

theorem inside_injective (x : Block) : Injective (FundamentalGroup.map (embMap inside) x) := by
  have hl : pullLabel inside hopLabel =
      mapLabel ((Monoid.PushoutI.of (φ := higmanφ) false).comp
        (Monoid.PushoutI.of (φ := tripleφ) false)) blockOpLabel := by
    change pullLabel (blockXA false) (pullLabel (xaHop false) hopLabel) = _
    rw [pullLabel_xaHop]
    change mapLabel _ (pullLabel (blockXA false) xaLabel) = _
    rw [pullLabel_blockXA]
    rfl
  have hi := (Monoid.PushoutI.of_injective (φ := higmanφ) HigmanGroup.higmanφ_injective false).comp
    (Monoid.PushoutI.of_injective (φ := tripleφ) Triple.tripleφ_injective false)
  have he := loopHom_holonomy_pullLabel inside isCocycle_hopLabel x
  rw [loopHom_holonomy_congr hl _ (isCocycle_mapLabel _ isCocycle_blockOpLabel),
    loopHom_holonomy_mapLabel _ isCocycle_blockOpLabel] at he
  intro a b hab
  apply (hi.comp (bijective_blockOp x).injective)
  have ha := DFunLike.congr_fun he a
  have hb := DFunLike.congr_fun he b
  exact ha.trans ((congrArg (loopHom (holonomy isCocycle_hopLabel) (inside x)) hab).trans hb.symm)

theorem attach_injective (p : PeriodicBlock.Space) :
    Injective (FundamentalGroup.map attach p) := by
  intro a b hab
  apply (inside_injective p.proj).comp (LabelledCover.projMap_injective cocycle p)
  have h (c : FundamentalGroup PeriodicBlock.Space p) :
      FundamentalGroup.map (⟨Prod.fst, continuous_fst⟩ : C(Base, hopCode.Space)) (attach p)
        (FundamentalGroup.map attach p c) =
      FundamentalGroup.map (embMap inside) p.proj
        (FundamentalGroup.map (LabelledCover.projMap cocycle) p c) := by
    obtain ⟨γ, hγ⟩ := Path.Homotopic.Quotient.mk_surjective c.toPath
    obtain rfl : c = FundamentalGroup.fromPath (.mk γ) := congrArg FundamentalGroup.fromPath hγ.symm
    rfl
  exact (h a).symm.trans ((congrArg _ hab).trans (h b))

end TopologyByExample.PeriodicDouble
