/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldFibreControl
public import TopologyByExample.Theorems.PrueferAttachmentFamilies
public import TopologyByExample.Spaces.NestedRectangles

/-!
# Disjoint supports for ladder fibre envelopes

Choose one long-ray cut between each pair of consecutive ladder points. The
open bands between consecutive chosen cuts are disjoint, contain the successive
ladder fibres, and converge to the missing top point of the new fibre. Intersect
with height intervals whose lower endpoints increase to one. A continuous
blowdown makes these supports locally finite in the old stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Filter Topology TopologicalSpace Prod.Lex

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

variable (G : ClubGuessingStarSequence) (a : LimitStage)

/-- A point precedes an ordinal cut exactly when its ordinal coordinate does. -/
theorem lt_cut_iff (p : LongRay) (b : Index) :
    p < cut b ↔ (ofLex p).1 < indexEquiv b := by
  obtain ⟨⟨c, t⟩, rfl⟩ := toLex.surjective p
  change toLex (c, t) < toLex (indexEquiv b, icoZero) ↔ c < indexEquiv b
  constructor
  · intro h
    rcases toLex_lt_toLex.1 h with h | ⟨_, h⟩
    · exact h
    · exact (not_lt_of_ge (icoZero_le t) h).elim
  · exact fun h ↦ toLex_lt_toLex.2 (Or.inl h)

/-- Ladder cuts approach their limit cut in the long ray. -/
theorem tendsto_ladder_cut :
    Tendsto (fun n ↦ cut ((G.ladder a).point n)) atTop (𝓝 (cut a.val)) := by
  rw [tendsto_order]
  constructor
  · intro p hp
    have hp' : indexEquiv.symm (ofLex p).1 < a.val := by
      rw [← indexEquiv.lt_iff_lt, OrderIso.apply_symm_apply]
      exact (lt_cut_iff p a.val).1 hp
    obtain ⟨n, hn⟩ := (G.ladder a).cofinal _ hp'
    refine eventually_atTop.2 ⟨n, fun m hm ↦ ?_⟩
    rw [lt_cut_iff, ← indexEquiv.apply_symm_apply (ofLex p).1, indexEquiv.lt_iff_lt]
    exact hn.trans_le ((G.ladder a).strictMono.monotone hm)
  · intro p hp
    exact Eventually.of_forall fun n ↦ (strictMono_cut ((G.ladder a).below n)).trans hp

/-- One chosen cut strictly between consecutive ladder cuts. -/
def bandMid (n : ℕ) : LongRay :=
  Classical.choose (exists_between (strictMono_cut ((G.ladder a).strictMono (Nat.lt_succ_self n))))

/-- The chosen cut lies above its preceding ladder point. -/
theorem ladder_cut_lt_bandMid (n : ℕ) : cut ((G.ladder a).point n) < bandMid G a n :=
  (Classical.choose_spec (exists_between
    (strictMono_cut ((G.ladder a).strictMono (Nat.lt_succ_self n))))).1

/-- The chosen cut lies below its following ladder point. -/
theorem bandMid_lt_ladder_cut (n : ℕ) : bandMid G a n < cut ((G.ladder a).point (n + 1)) :=
  (Classical.choose_spec (exists_between
    (strictMono_cut ((G.ladder a).strictMono (Nat.lt_succ_self n))))).2

/-- The intermediate cuts are strictly increasing. -/
theorem strictMono_bandMid : StrictMono (bandMid G a) :=
  strictMono_nat_of_lt_succ fun n ↦ (bandMid_lt_ladder_cut G a n).trans
    (ladder_cut_lt_bandMid G a (n + 1))

/-- The intermediate cuts approach the new limit cut. -/
theorem tendsto_bandMid : Tendsto (bandMid G a) atTop (𝓝 (cut a.val)) :=
  tendsto_of_tendsto_of_tendsto_of_le_of_le (tendsto_ladder_cut G a)
    ((tendsto_ladder_cut G a).comp (tendsto_add_atTop_nat 1))
    (fun n ↦ (ladder_cut_lt_bandMid G a n).le) (fun n ↦ (bandMid_lt_ladder_cut G a n).le)

/-- Positive height thresholds, strictly below one and tending to one. -/
def bandHeight (n : ℕ) : Ioc (0 : ℝ) 1 :=
  ⟨NestedRectangles.halfWidth n, NestedRectangles.halfWidth_pos n,
    (NestedRectangles.halfWidth_lt_one n).le⟩

/-- The thresholds approach the height of the collapsed fibres. -/
theorem tendsto_bandHeight :
    Tendsto bandHeight atTop (𝓝 (⟨1, zero_lt_one, le_rfl⟩ : Ioc (0 : ℝ) 1)) :=
  tendsto_subtype_rng.2 NestedRectangles.tendsto_halfWidth

/-- A disjoint open band about the next ladder fibre, high in the strip. -/
def targetBand (n : ℕ) : Set (LongRay × Ioc (0 : ℝ) 1) :=
  Ioo (bandMid G a n) (bandMid G a (n + 1)) ×ˢ Ioi (bandHeight n)

/-- The target bands are open. -/
theorem isOpen_targetBand (n : ℕ) : IsOpen (targetBand G a n) := isOpen_Ioo.prod isOpen_Ioi

/-- The target bands are pairwise disjoint. -/
theorem pairwise_disjoint_targetBand :
    Pairwise (fun m n ↦ Disjoint (targetBand G a m) (targetBand G a n)) := by
  have hlt : ∀ m n : ℕ, m < n → Disjoint (targetBand G a m) (targetBand G a n) := by
    intro m n hmn
    apply disjoint_left.2
    intro p hp hp'
    exact (not_lt_of_ge ((strictMono_bandMid G a).monotone (Nat.succ_le_of_lt hmn)))
      (hp'.1.1.trans hp.1.2)
  intro m n hmn
  rcases lt_or_gt_of_ne hmn with h | h
  · exact hlt m n h
  · exact (hlt n m h).symm

/-- Every neighbourhood of the missing limit point contains all sufficiently late bands. -/
theorem targetBand_shrink (V : Set (LongRay × Ioc (0 : ℝ) 1))
    (hV : V ∈ 𝓝 (cut a.val, (⟨1, zero_lt_one, le_rfl⟩ : Ioc (0 : ℝ) 1))) :
    ∀ᶠ n : ℕ in atTop, targetBand G a n ⊆ V := by
  obtain ⟨U, hU, W, hW, hUW⟩ := mem_nhds_prod_iff.1 hV
  have hu := tendsto_smallSets_iff.1
    ((tendsto_bandMid G a).Ioo ((tendsto_bandMid G a).comp (tendsto_add_atTop_nat 1))) U hU
  have hw := tendsto_smallSets_iff.1
    (tendsto_bandHeight.Ioc tendsto_const_nhds) W hW
  filter_upwards [hu, hw] with n hn hnW
  intro p hp
  exact hUW ⟨hn hp.1, hnW ⟨hp.2, p.2.property.2⟩⟩

/-- The collapsed point at the limit ordinal is absent from its old stage. -/
theorem missing_old_limit :
    (cut a.val, (⟨1, zero_lt_one, le_rfl⟩ : Ioc (0 : ℝ) 1)) ∉
      range (fun p : old a.val ↦ blowdown p.val) := by
  rintro ⟨⟨p, hp⟩, he⟩
  cases p with
  | inl p =>
    have ht : (p.2 : ℝ) = 1 := congrArg (fun z : LongRay × Ioc (0 : ℝ) 1 ↦ z.2.val) he
    exact (ne_of_lt p.2.property.2) ht
  | inr p =>
    have hc : cut p.1.val = cut a.val := congrArg Prod.fst he
    have ha : p.1.val = a.val := strictMono_cut.injective hc
    exact (ne_of_lt hp) ha

/-- The old-stage supports are inverse images of the disjoint high bands. -/
def oldBand (n : ℕ) : Set (old a.val) :=
  (fun p : old a.val ↦ blowdown p.val) ⁻¹' targetBand G a n

/-- Continuous blowdown gives open supports in the actual old-stage topology. -/
theorem isOpen_oldBand [TopologicalSpace (old a.val)]
    (hc : Continuous (fun p : old a.val ↦ blowdown p.val)) (n : ℕ) : IsOpen (oldBand G a n) :=
  (isOpen_targetBand G a n).preimage hc

/-- The supports in the old stage are pairwise disjoint. -/
theorem pairwise_disjoint_oldBand :
    Pairwise (fun m n ↦ Disjoint (oldBand G a m) (oldBand G a n)) :=
  fun _ _ h ↦ (pairwise_disjoint_targetBand G a h).preimage _

/-- Every part of the selected old fibre lies in its prescribed support. -/
theorem fibre_mem_oldBand (n : ℕ) (t : Fibre) :
    (⟨fibrePoint (positiveLadder G a n) t, (G.ladder a).below (n + 1)⟩ : old a.val) ∈
      oldBand G a n := by
  exact ⟨⟨bandMid_lt_ladder_cut G a n, ladder_cut_lt_bandMid G a (n + 1)⟩,
    NestedRectangles.halfWidth_lt_one n⟩

/-- The supports are locally finite in any old-stage topology with continuous blowdown. -/
theorem locallyFinite_oldBand [TopologicalSpace (old a.val)]
    (hc : Continuous (fun p : old a.val ↦ blowdown p.val)) : LocallyFinite (oldBand G a) := by
  apply PrueferAttachment.locallyFinite_of_missing_limit hc (missing_old_limit a)
  intro V hV
  filter_upwards [targetBand_shrink G a V hV] with n hn
  exact preimage_mono hn

end TopologyByExample.GoodManifold
