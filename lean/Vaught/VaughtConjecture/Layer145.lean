/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer139
public import VaughtConjecture.Layer142

/-!
# `VaughtConjecture.Layer145`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.LowOnlyPaddedSelectedPair
section _Consolidated_001

/-! # Simultaneous paired separators in whole LOW displays

The displayed negative leaf is the rounded non-top donor maximum and the
positive leaf is top. Both readings use the same composed numerical native
chart. This is a whole lawful, supported display, not a model occurrence.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedSelectedPair
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedContract LowOnlyPaddedIteration LowOnlyPaddedEndpoints
open LowOnlyPaddedRestriction LowOnlyPaddedRenderChart LowOnlyPaddedSelectedChart
open SourcePrefixRows SharpWitnessComposition PairedSlotComparison
noncomputable section

section Scalar
variable {X : Type*} [Fintype X] (N : X → Prop) [DecidablePred N]

theorem map_donorMax {k : ℕ} {σ : ExtOrd → ExtOrd} (hσ : BoundedMap k σ)
    {a s : X → ExtOrd} (hf : ∀ f, σ (a f) = s f) :
    σ (LowSeparator.donorMax N a) = LowSeparator.donorMax N s := by
  apply le_antisymm
  · rcases LowSeparator.donorMax_cases N a with hz | ⟨d, hd, he⟩
    · rw [hz, hσ.bot]
      exact bot_le
    · rw [← he, hf]
      exact LowSeparator.le_donorMax N s hd
  · apply LowSeparator.donorMax_le
    intro d hd
    rw [← hf]
    exact hσ.mono (LowSeparator.le_donorMax N a hd)

theorem map_cutoffCut {k : ℕ} {σ : ExtOrd → ExtOrd} (hσ : BoundedMap k σ)
    {a s : X → ExtOrd} (hf : ∀ f, σ (a f) = s f) :
    σ (LowSeparator.cutoffCut k N a) = LowSeparator.cutoffCut k N s := by
  unfold LowSeparator.cutoffCut
  rw [hσ.comm _ k k le_rfl le_rfl, map_donorMax N hσ hf]
end Scalar

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

def leafAt : (t : ℕ) → (ht : t + 2 ≤ A.card) → F.Anchor (t + 2) →
    (build I F hroot hA hB hC t ht).carrier.below (A, t + 2)
  | 0, _, a => ⟨LowOnlyPaddedSuccessor.leaf I F hroot hA hB hC a,
      (LowOnlyPaddedSuccessor.leaf_index I F hroot hA hB hC a).symm ▸ GradedLe.refl _⟩
  | t + 1, ht, a => LowOnlyPaddedStepChart.leafAt
      (build I F hroot hA hB hC t (by omega)) ht a

theorem source_leaf (t : ℕ) (ht : t + 2 ≤ A.card) (a b : F.Anchor (t + 2)) :
    nativeSource I F hroot hA hB hC t ht a (leafAt I F hroot hA hB hC t ht b).1 =
      cut (LowSeparator.grid (X := Field I.left I.right) (t + 2)) a.val b.val := by
  cases t with
  | zero => exact LowOnlyPaddedSuccessor.source_leaf I F hroot hA hB hC a b
  | succ t => exact LowOnlyPaddedStepRows.source_new _ _ _ a b

theorem source_self (t : ℕ) (ht : t + 2 ≤ A.card) (a : F.Anchor (t + 2)) :
    nativeSource I F hroot hA hB hC t ht a (leafAt I F hroot hA hB hC t ht a).1 =
      CanonicalFieldLayer.ceiling (t + 2) (Field I.left I.right) := by
  rw [source_leaf]
  exact cut_refl (sourceGrid_endpoint le_rfl)
    (fun z hz => CanonicalFieldLayer.grid_bound (t + 2) (Field I.left I.right) hz) a.val

variable {I F}

def partner (t : ℕ) (ht : K = t + 2) (a : F.Anchor K)
    (hlt : LowSeparator.cutoffCut K (LowSeparator.donorField F) (state F a).profile <
      (state F a).b) : F.Anchor K :=
  ⟨(LowSeparator.partnerState F (state F a)).profile,
    LowSeparator.partnerState_mem F (by rw [state_profile]; exact a.property.1),
    LowSeparator.partnerState F (state F a),
    LowSeparator.partnerState_admissible F (state_admissible F a) hlt (by omega), rfl⟩

variable {hroot hA hB hC}

/-- Native grades at least two have a simultaneous selected pair on the
whole carrier, with all original fields and stage support retained. -/
theorem exists_whole_pair (t : ℕ) (F : LowOnly.Family I.left I.right (t + 2))
    (hroot : ∀ i : Cell I.common.scheme,
      ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
        a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
    (ht : t + 2 ≤ A.card) (r : ℕ) (hr : t + r + 2 ≤ A.card)
    (hfull : t + r + 2 = A.card)
    {S : State I.left I.right} (hS : F.Admissible (t + r + 2) S)
    (htop : ∃ f, S.profile f = ⊤)
    (hactive : LowSeparator.cutoffCut (t + 2) (LowSeparator.donorField F) S.profile < S.b) :
    ∃ w : Cell (build I F hroot hA hB hC (t + r) hr).carrier → ExtOrd,
      RespectsSemantics (build I F hroot hA hB hC (t + r) hr).rows w ∧
      (∀ d, w (original I F hroot hA hB hC (t + r) hr d) = S.profile (field I d)) ∧
      (∀ d, OrbitPrefixSupport.Supported (t + r + 2) ({⊤} : Set ExtOrd) S.profile (w d)) ∧
      ∃ a : F.Anchor (t + 2), ∃ hlt :
          LowSeparator.cutoffCut (t + 2) (LowSeparator.donorField F) (state F a).profile <
            (state F a).b,
        w (belowEquiv I F hroot hA hB hC t ht (A, t + 2) le_rfl r hr
          (leafAt I F hroot hA hB hC t ht a)).1 = ⊤ ∧
        w (belowEquiv I F hroot hA hB hC t ht (A, t + 2) le_rfl r hr
          (leafAt I F hroot hA hB hC t ht (partner t rfl a hlt))).1 =
            LowSeparator.cutoffCut (t + 2) (LowSeparator.donorField F) S.profile := by
  obtain ⟨w, hw, ho, hsupp, a, σ, hσ, hf, hc, hd⟩ :=
    exists_whole_chart I F hroot hA hB hC t ht r hr hfull hS htop
  have hf' (f) : σ ((state F a).profile f) = S.profile f := by
    rw [state_profile]
    exact hf f
  have hcut := map_cutoffCut (LowSeparator.donorField F) hσ hf'
  have hb := hf' LowSeparator.cutoffField
  have hlt : LowSeparator.cutoffCut (t + 2) (LowSeparator.donorField F)
      (state F a).profile < (state F a).b := by
    apply lt_of_not_ge
    intro h
    exact (not_le_of_gt hactive) ((hb.symm.trans_le (hσ.mono h)).trans_eq hcut)
  refine ⟨w, hw, ho, hsupp, a, hlt, ?_, ?_⟩
  · exact (hd (leafAt I F hroot hA hB hC t ht a)).trans
      ((congrArg σ (source_self I F hroot hA hB hC t ht a)).trans hc)
  · refine (hd (leafAt I F hroot hA hB hC t ht (partner t rfl a hlt))).trans ?_
    rw [source_leaf]
    change σ (cut (LowSeparator.grid (t + 2)) a.val
      (LowSeparator.partnerState F (state F a)).profile) = _
    rw [← show (state F a).profile = a.val from state_profile F a,
      LowSeparator.partnerState_profile,
      LowSeparator.cut_partner (t + 2) (LowSeparator.donorField F) LowSeparator.cutoffField
        (by rw [state_profile]; exact a.property.1) hlt]
    exact hcut

/-- The separate grade-one mechanism survives terminal collapse and every
later layer as well: use rank partners, not paired-slot source cuts. -/
theorem exists_whole_rank_pair (F : LowOnly.Family I.left I.right 1)
    (hroot : ∀ i : Cell I.common.scheme,
      ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
        a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
    (t : ℕ) (ht : t + 2 ≤ A.card) (hfull : t + 2 = A.card)
    {S : State I.left I.right} (hS : F.Admissible (t + 2) S)
    (htop : ∃ f, S.profile f = ⊤)
    (hactive : LowSeparator.donorMax (LowSeparator.donorField F) S.profile < S.b) :
    ∃ w : Cell (build I F hroot hA hB hC t ht).carrier → ExtOrd,
      RespectsSemantics (build I F hroot hA hB hC t ht).rows w ∧
      (∀ d, w (original I F hroot hA hB hC t ht d) = S.profile (field I d)) ∧
      (∀ d, OrbitPrefixSupport.Supported (t + 2) ({⊤} : Set ExtOrd) S.profile (w d)) ∧
      ∃ T : State I.left I.right, F.Admissible 1 T ∧
        LowSeparator.donorMax (LowSeparator.donorField F) T.profile < T.b ∧
        ∃ qs qt : F.Anchor 1,
          RelativeLadderLayer.ranks (F.fields 1) qs = LadderScalarRendering.fieldRank T.profile ∧
          RelativeLadderLayer.ranks (F.fields 1) qt = LadderScalarRendering.fieldRank
            (LowSeparatorRank.rankPartner (LowSeparator.donorField F)
              LowSeparator.cutoffField T.profile) ∧
          w ((build I F hroot hA hB hC t ht).baseMap
            (RelativeLadderLayer.leafOccurrence I.boundary (by omega) qs).1) = ⊤ ∧
          w ((build I F hroot hA hB hC t ht).baseMap
            (RelativeLadderLayer.leafOccurrence I.boundary (by omega) qt).1) =
              LowSeparator.donorMax (LowSeparator.donorField F) S.profile := by
  obtain ⟨w, hw, ho, hsupp, a, σ, hσ, hf, hc, hd⟩ :=
    exists_whole_chart I F hroot hA hB hC t ht 0 ht hfull hS htop
  let T := state F a
  have hT : F.Admissible 1 T :=
    LowOnlyRecursiveCoverage.admissible_down F (by omega) (by omega) (state_admissible F a)
  have hf' (f) : σ (T.profile f) = S.profile f := by
    change σ ((state F a).profile f) = _
    rw [state_profile]
    exact hf f
  have hm := map_donorMax (LowSeparator.donorField F) hσ hf'
  have hlt : LowSeparator.donorMax (LowSeparator.donorField F) T.profile < T.b := by
    apply lt_of_not_ge
    intro h
    exact (not_le_of_gt hactive)
      (((hf' LowSeparator.cutoffField).symm.trans_le (hσ.mono h)).trans_eq hm)
  obtain ⟨qs, hqs, hbase⟩ := native_source_base I F hroot hA hB hC t ht a
  have hqs' : RelativeLadderLayer.ranks (F.fields 1) qs =
      LadderScalarRendering.fieldRank T.profile := by
    exact hqs.trans (congrArg LadderScalarRendering.fieldRank (state_profile F a).symm)
  obtain ⟨_, qt, _, hqt⟩ := LowOnlyPaddedRankReadback.exists_anchors F hT
  have hread (b : F.Anchor 1) :
      w ((build I F hroot hA hB hC t ht).baseMap
        (RelativeLadderLayer.leafOccurrence I.boundary (by omega) b).1) =
      σ (LadderScalarRendering.render (RelativeLadderLayer.ranks (F.fields 1)) qs T.profile
        (CanonicalFieldLayer.ceiling (t + 2) (Field I.left I.right))
        (SupportLadderRows.leaf (Nat.succ_pos (Fintype.card (Field I.left I.right))) b)) := by
    let d : Cell (base I F hroot hA hB hC) :=
      (RelativeLadderLayer.leafOccurrence I.boundary (by omega) b).1
    have hdb : (base I F hroot hA hB hC).cell d = (A, 1) :=
      RelativeLadderLayer.added_index I.boundary (by omega) _
    have hd' : GradedLe ((build I F hroot hA hB hC t ht).carrier.cell
        ((build I F hroot hA hB hC t ht).baseMap d)) (A, t + 2) := by
      rw [(build I F hroot hA hB hC t ht).base_index, hdb]
      exact ⟨Finset.Subset.refl _, by omega⟩
    refine (hd ⟨_, hd'⟩).trans ((congrArg σ (hbase d)).trans ?_)
    apply congrArg σ
    change LadderScalarRendering.level (LadderScalarRendering.values a.val)
      (CanonicalFieldLayer.ceiling (t + 2) (Field I.left I.right))
      (RelativeLadderLayer.rankIndex I.boundary (by omega) (field I) (F.fields 1) qs
        (RelativeLadderLayer.added I.boundary (by omega)
          (SupportLadderRows.leaf (Nat.succ_pos _) b))) = _
    rw [RelativeLadderLayer.rankIndex_added]
    exact congrArg (fun s => LadderScalarRendering.render
      (RelativeLadderLayer.ranks (F.fields 1)) qs s
      (CanonicalFieldLayer.ceiling (t + 2) (Field I.left I.right))
      (SupportLadderRows.leaf (Nat.succ_pos _) b)) (state_profile F a).symm
  refine ⟨w, hw, ho, hsupp, T, hT, hlt, qs, qt, hqs', hqt, ?_, ?_⟩
  · exact (hread qs).trans ((congrArg σ (LowSeparatorRank.render_tip_self
      (RelativeLadderLayer.ranks (F.fields 1)) (Nat.succ_pos _) T.profile
      (Nat.lt_succ_self _) qs _)).trans hc)
  · exact (hread qt).trans ((congrArg σ (LowSeparatorRank.render_tip_partner
      (LowSeparator.donorField F) LowSeparator.cutoffField
      (RelativeLadderLayer.ranks (F.fields 1)) (Nat.succ_pos _) hlt
      (Nat.le_succ _) hqs' hqt _)).trans hm)

end
end VaughtConjecture.Knight.LowOnlyPaddedSelectedPair

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.LowOnlyPaddedPairReadback
section _Consolidated_002

/-! # Arbitrary-section readback for the constructed whole paired display

All native grades at least two use the same actual occurrence interface.
Serving charts and admission follow from lawfulness; the two private top
receipts and strict leaf comparison remain the only readback inputs.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedPairReadback
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedContract LowOnlyPaddedIteration LowOnlyPaddedEndpoints
open LowOnlyPaddedRestriction LowOnlyPaddedRenderChart LowOnlyPaddedSelectedChart
open LowOnlyPaddedSelectedPair
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

def originalAt (t : ℕ) (ht : t + 2 ≤ A.card) (d : I.boundary.below (A, t + 2)) :
    (build I F hroot hA hB hC t ht).carrier.below (A, t + 2) :=
  ⟨original I F hroot hA hB hC t ht d.1, by rw [original_index]; exact d.2⟩

def privateIncl {j : ℕ} (d : I.right.scheme.below (effC n j)) : I.boundary.below (A, j) :=
  ⟨I.rightFace.map d.1, I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _),
    (congrArg Prod.snd (I.rightFace.index d.1)).le.trans (d.2.2.trans (min_le_left _ _))⟩

def donorIncl {j : ℕ} (d : I.left.scheme.below (effC n j)) : I.boundary.below (A, j) :=
  ⟨I.leftFace.map d.1, I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _),
    (congrArg Prod.snd (I.leftFace.index d.1)).le.trans (d.2.2.trans (min_le_left _ _))⟩

variable {F}

theorem native_top_chart (t : ℕ) (F : LowOnly.Family I.left I.right (t + 2))
    (hroot : ∀ i : Cell I.common.scheme,
      ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
        a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
    (ht : t + 2 ≤ A.card)
    {q : (build I F hroot hA hB hC t ht).carrier.below (A, t + 2) → ExtOrd}
    (hq : RespectsSemanticsBelow (build I F hroot hA hB hC t ht).rows (A, t + 2) q)
    (htop : ∃ d, (build I F hroot hA hB hC t ht).carrier.grade d.1 = t + 2 ∧ q d = ⊤) :
    ∃ a : F.Anchor (t + 2), ∃ σ : ExtOrd → ExtOrd,
      Witness (gTop (t + 2)) σ ∧
      ∀ d, σ (nativeSource I F hroot hA hB hC t ht a d.1) = q d := by
  cases t with
  | zero => exact LowOnlyPaddedTwoReadback.exists_top_chart I F hroot hA hB hC hq htop
  | succ t => exact LowOnlyPaddedStepChart.exists_top_chart _ _ _ hq htop

theorem native_readback (t : ℕ) (F : LowOnly.Family I.left I.right (t + 2))
    (hroot : ∀ i : Cell I.common.scheme,
      ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
        a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
    (ht : t + 2 ≤ A.card) (a : F.Anchor (t + 2))
    (hlt : LowSeparator.cutoffCut (t + 2) (LowSeparator.donorField F) (state F a).profile <
      (state F a).b)
    {q : (build I F hroot hA hB hC t ht).carrier.below (A, t + 2) → ExtOrd}
    (hq : RespectsSemanticsBelow (build I F hroot hA hB hC t ht).rows (A, t + 2) q)
    (hc : q (originalAt I F hroot hA hB hC t ht (privateIncl I (F.gap.cC le_rfl))) = ⊤)
    (hr : q (originalAt I F hroot hA hB hC t ht (privateIncl I (F.gap.rC le_rfl))) = ⊤)
    (hsep : q (leafAt I F hroot hA hB hC t ht (partner t rfl a hlt)) <
      q (leafAt I F hroot hA hB hC t ht a))
    (d : I.left.scheme.below (effC n (t + 2))) (hd : F.p d.1 = ⊤) :
    q (originalAt I F hroot hA hB hC t ht (donorIncl I d)) = ⊤ := by
  have hg : (build I F hroot hA hB hC t ht).carrier.grade
      (originalAt I F hroot hA hB hC t ht (privateIncl I (F.gap.cC le_rfl))).1 = t + 2 :=
    (congrArg Prod.snd ((original_index I F hroot hA hB hC t ht _).trans
      (I.rightFace.index _))).trans F.gap.c_grade
  obtain ⟨b, σ, hσ, hread⟩ := native_top_chart I hA hB hC t F hroot ht hq ⟨_, hg, hc⟩
  have hv (e : I.right.scheme.below (effC n (t + 2))) :
      σ ((state F b).v e.1) = q (originalAt I F hroot hA hB hC t ht (privateIncl I e)) := by
    have he := hread (originalAt I F hroot hA hB hC t ht (privateIncl I e))
    have hs := (native_source_original I F hroot hA hB hC t ht b (I.rightFace.map e.1)).trans
      ((congrFun (state_profile F b).symm _).trans
        (field_private I F hroot
          (LowOnlyRecursiveCoverage.admissible_down F (by omega) (by omega)
            (state_admissible F b)) e.1))
    exact (congrArg σ hs).symm.trans he
  have hs := hread (leafAt I F hroot hA hB hC t ht a)
  have hp := hread (leafAt I F hroot hA hB hC t ht (partner t rfl a hlt))
  rw [source_leaf] at hs hp
  have hcmp : σ (SourcePrefixRows.cut (LowSeparator.grid (X := Field I.left I.right) (t + 2))
      (state F b).profile (LowSeparator.partnerState F (state F a)).profile) <
      σ (SourcePrefixRows.cut (LowSeparator.grid (X := Field I.left I.right) (t + 2))
        (state F b).profile (state F a).profile) := by
    simpa only [state_profile, Family.fields, partner] using hp.trans_lt (hsep.trans_eq hs.symm)
  have htop := LowSeparator.serving_readback F (state_admissible F b)
    (by rw [state_profile]; exact a.property.1) hlt hσ hcmp
    ((hv (F.gap.cC le_rfl)).trans hc) ((hv (F.gap.rC le_rfl)).trans hr) d.1 hd
  have he := hread (originalAt I F hroot hA hB hC t ht (donorIncl I d))
  have hs := (native_source_original I F hroot hA hB hC t ht b (I.leftFace.map d.1)).trans
    ((congrFun (state_profile F b).symm _).trans (field_donor I (state F b) d.1))
  exact he.symm.trans ((congrArg σ hs).trans htop)

theorem whole_readback (t : ℕ) (F : LowOnly.Family I.left I.right (t + 2))
    (hroot : ∀ i : Cell I.common.scheme,
      ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
        a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
    (ht : t + 2 ≤ A.card) (r : ℕ) (hheight : t + r + 2 ≤ A.card)
    (a : F.Anchor (t + 2))
    (hlt : LowSeparator.cutoffCut (t + 2) (LowSeparator.donorField F) (state F a).profile <
      (state F a).b)
    {q : Cell (build I F hroot hA hB hC (t + r) hheight).carrier → ExtOrd}
    (hq : RespectsSemantics (build I F hroot hA hB hC (t + r) hheight).rows q)
    (hc : q (original I F hroot hA hB hC (t + r) hheight (I.rightFace.map F.gap.c)) = ⊤)
    (hr : q (original I F hroot hA hB hC (t + r) hheight (I.rightFace.map F.gap.r.1)) = ⊤)
    (hsep : q (belowEquiv I F hroot hA hB hC t ht (A, t + 2) le_rfl r hheight
        (leafAt I F hroot hA hB hC t ht (partner t rfl a hlt))).1 <
      q (belowEquiv I F hroot hA hB hC t ht (A, t + 2) le_rfl r hheight
        (leafAt I F hroot hA hB hC t ht a)).1)
    (d : Cell I.left.scheme) (hd : F.p d = ⊤) :
    q (original I F hroot hA hB hC (t + r) hheight (I.leftFace.map d)) = ⊤ := by
  have hm (e : I.boundary.below (A, t + 2)) :
      q (belowEquiv I F hroot hA hB hC t ht (A, t + 2) le_rfl r hheight
        (originalAt I F hroot hA hB hC t ht e)).1 =
      q (original I F hroot hA hB hC (t + r) hheight e.1) :=
    congrArg q (belowEquiv_original I F hroot hA hB hC t ht (A, t + 2) le_rfl r hheight e)
  let d' : I.left.scheme.below (effC n (t + 2)) :=
    ⟨d, Finset.subset_univ _, le_min (F.top_grade d hd) (gradeC_le d)⟩
  exact (hm (donorIncl I d')).symm.trans
    (native_readback I hA hB hC t F hroot ht a hlt
      (whole_pullback I F hroot hA hB hC t ht (A, t + 2) le_rfl r hheight hq)
      ((hm (privateIncl I (F.gap.cC le_rfl))).trans hc)
      ((hm (privateIncl I (F.gap.rC le_rfl))).trans hr) hsep d' hd)

end
end VaughtConjecture.Knight.LowOnlyPaddedPairReadback

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.LowOnlyPaddedFiniteCertificate
section _Consolidated_003

/-! # Finite exact-readback certificates on the unchanged LOW carrier

A constructed whole display supplies the strict separator. Agreement at any
cap above its negative reading retains that separator, and the actual private
top receipts force all donor tops. Non-top donor values are pinned by the same
cap. This finite theorem does not assert a model occurrence of the display.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedFiniteCertificate
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedContract LowOnlyPaddedIteration LowOnlyPaddedEndpoints
open LowOnlyPaddedRestriction LowOnlyPaddedSelectedPair
noncomputable section

/-- A proper negative reading and a top positive reading remain strictly
ordered after receiving below a larger cutoff. -/
theorem separator_of_cap {D : Type*} {w q : D → ExtOrd} {lo hi : D} {a δ : ExtOrd}
    (hwlo : w lo = a) (hwhi : w hi = ⊤) (hδ : a < δ)
    (hcap : ∀ d, min (q d) δ = min (w d) δ) : q lo < q hi := by
  have hlo : q lo = a := (AmbientGradeCharts.eq_of_cap_below (hcap lo)
    (hwlo.trans_lt hδ)).trans hwlo
  have hhi : δ ≤ q hi := by
    have he := hcap hi
    rw [hwhi, min_top_left] at he
    exact min_eq_right_iff.mp he
  exact hlo.trans_lt (hδ.trans_le hhi)

/-- Proper donor values are recovered by ordinary cap cancellation. -/
theorem exact_of_cap_and_top {D X : Type*} {w q : D → ExtOrd} {p : X → ExtOrd}
    (f : X → D) {δ : ExtOrd} (hw : ∀ d, w (f d) = p d)
    (hcap : ∀ d, min (q d) δ = min (w d) δ)
    (hproper : ∀ d, p d ≠ ⊤ → p d < δ)
    (htop : ∀ d, p d = ⊤ → q (f d) = ⊤) : ∀ d, q (f d) = p d := by
  intro d
  by_cases hd : p d = ⊤
  · exact (htop d hd).trans hd.symm
  · exact (AmbientGradeCharts.eq_of_cap_below (hcap (f d))
      ((hw d).trans_lt (hproper d hd))).trans (hw d)

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

/-- The paired mechanism gives a supported whole display and an arbitrary-
section exact readback certificate, at every native grade at least two. -/
theorem paired_certificate (t : ℕ) (F : LowOnly.Family I.left I.right (t + 2))
    (hroot : ∀ i : Cell I.common.scheme,
      ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
        a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
    (ht : t + 2 ≤ A.card) (r : ℕ) (hr : t + r + 2 ≤ A.card)
    (hfull : t + r + 2 = A.card)
    {S : State I.left I.right} (hS : F.Admissible (t + r + 2) S)
    (hdonor : S.u = F.p) (htop : S.v F.gap.c = ⊤)
    (hactive : LowSeparator.cutoffCut (t + 2) (LowSeparator.donorField F) S.profile < S.b) :
    ∃ w : Cell (build I F hroot hA hB hC (t + r) hr).carrier → ExtOrd,
      RespectsSemantics (build I F hroot hA hB hC (t + r) hr).rows w ∧
      (∀ d, w (original I F hroot hA hB hC (t + r) hr d) = S.profile (field I d)) ∧
      (∀ d, OrbitPrefixSupport.Supported (t + r + 2) ({⊤} : Set ExtOrd) S.profile (w d)) ∧
      ∀ q : Cell (build I F hroot hA hB hC (t + r) hr).carrier → ExtOrd,
        RespectsSemantics (build I F hroot hA hB hC (t + r) hr).rows q →
        q (original I F hroot hA hB hC (t + r) hr (I.rightFace.map F.gap.c)) = ⊤ →
        q (original I F hroot hA hB hC (t + r) hr (I.rightFace.map F.gap.r.1)) = ⊤ →
        ∀ δ, LowSeparator.cutoffCut (t + 2) (LowSeparator.donorField F) S.profile < δ →
          (∀ d, min (q d) δ = min (w d) δ) →
          ∀ d, q (original I F hroot hA hB hC (t + r) hr (I.leftFace.map d)) = F.p d := by
  obtain ⟨w, hw, ho, hsupp, a, hlt, hpos, hneg⟩ :=
    exists_whole_pair (I := I) (hA := hA) (hB := hB) (hC := hC) t F hroot ht r hr hfull
      hS ⟨Sum.inr (Sum.inl F.gap.c), htop⟩ hactive
  refine ⟨w, hw, ho, hsupp, ?_⟩
  intro q hq hc hr' δ hδ hcap
  have hsep := separator_of_cap hneg hpos hδ hcap
  refine exact_of_cap_and_top (fun d => original I F hroot hA hB hC (t + r) hr
    (I.leftFace.map d)) (p := F.p) (δ := δ) ?_ hcap ?_ ?_
  · intro d
    exact (ho (I.leftFace.map d)).trans ((field_donor I S d).trans (congrFun hdonor d))
  · intro d hd
    have hm := LowSeparator.le_donorMax (LowSeparator.donorField F) S.profile
      (d := Sum.inl d) hd
    change S.u d ≤ _ at hm
    rw [hdonor] at hm
    exact (hm.trans (LowSeparator.donorMax_le_cutoffCut (t + 2)
      (LowSeparator.donorField F) S.profile)).trans_lt hδ
  · exact LowOnlyPaddedPairReadback.whole_readback I hA hB hC t F hroot ht r hr
      a hlt hq hc hr' hsep

/-- Grade one has the same finite certificate, with the distinct rank-tip
separator and the unrounded donor maximum. -/
theorem rank_certificate (F : LowOnly.Family I.left I.right 1)
    (hroot : ∀ i : Cell I.common.scheme,
      ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
        a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
    (t : ℕ) (ht : t + 2 ≤ A.card) (hfull : t + 2 = A.card)
    {S : State I.left I.right} (hS : F.Admissible (t + 2) S)
    (hdonor : S.u = F.p) (htop : S.v F.gap.c = ⊤)
    (hactive : LowSeparator.donorMax (LowSeparator.donorField F) S.profile < S.b) :
    ∃ w : Cell (build I F hroot hA hB hC t ht).carrier → ExtOrd,
      RespectsSemantics (build I F hroot hA hB hC t ht).rows w ∧
      (∀ d, w (original I F hroot hA hB hC t ht d) = S.profile (field I d)) ∧
      (∀ d, OrbitPrefixSupport.Supported (t + 2) ({⊤} : Set ExtOrd) S.profile (w d)) ∧
      ∀ q : Cell (build I F hroot hA hB hC t ht).carrier → ExtOrd,
        RespectsSemantics (build I F hroot hA hB hC t ht).rows q →
        q (original I F hroot hA hB hC t ht (I.rightFace.map F.gap.c)) = ⊤ →
        q (original I F hroot hA hB hC t ht (I.rightFace.map F.gap.r.1)) = ⊤ →
        ∀ δ, LowSeparator.donorMax (LowSeparator.donorField F) S.profile < δ →
          (∀ d, min (q d) δ = min (w d) δ) →
          ∀ d, q (original I F hroot hA hB hC t ht (I.leftFace.map d)) = F.p d := by
  obtain ⟨w, hw, ho, hsupp, T, _, hlt, qs, qt, hqs, hqt, hpos, hneg⟩ :=
    exists_whole_rank_pair (I := I) (hA := hA) (hB := hB) (hC := hC) F hroot t ht hfull
      hS ⟨Sum.inr (Sum.inl F.gap.c), htop⟩ hactive
  refine ⟨w, hw, ho, hsupp, ?_⟩
  intro q hq hc hr δ hδ hcap
  have hsep := separator_of_cap hneg hpos hδ hcap
  refine exact_of_cap_and_top (fun d => original I F hroot hA hB hC t ht
    (I.leftFace.map d)) (p := F.p) (δ := δ) ?_ hcap ?_ ?_
  · intro d
    exact (ho (I.leftFace.map d)).trans ((field_donor I S d).trans (congrFun hdonor d))
  · intro d hd
    have hm := LowSeparator.le_donorMax (LowSeparator.donorField F) S.profile
      (d := Sum.inl d) hd
    change S.u d ≤ _ at hm
    rw [hdonor] at hm
    exact hm.trans_lt hδ
  · intro d hd
    let d' : I.left.scheme.below (effC n 1) :=
      ⟨d, Finset.subset_univ _, le_min (F.top_grade d hd) (gradeC_le d)⟩
    exact LowOnlyPaddedReadbackTransport.rank_readback I F hroot hA hB hC
      (build I F hroot hA hB hC t ht) hlt hqs hqt hq hsep hc hr d' hd

include hC in
/-- The private original face supplies the native grade bound; it is not an
additional height assumption about the constructed carrier. -/
theorem family_height {K : ℕ} (F : LowOnly.Family I.left I.right K) : K ≤ A.card := by
  have hcard : C.card = n := by
    rw [← I.imageRight, Finset.card_image_of_injective _ I.placeRight.injective,
      Finset.card_univ, Fintype.card_fin]
  exact F.gap.K_le.trans (hcard ▸ Finset.card_le_card hC.subset)

/-- Uniform finite certificate for every positive native grade, including
the separate grade-one base. Both branches use the unchanged full carrier. -/
theorem certificate {K : ℕ} (F : LowOnly.Family I.left I.right K)
    (hroot : ∀ i : Cell I.common.scheme,
      ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
        a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
    {S : State I.left I.right} (hS : F.Admissible A.card S)
    (hdonor : S.u = F.p) (htop : S.v F.gap.c = ⊤)
    (hactive : LowSeparator.cutoffCut K (LowSeparator.donorField F) S.profile < S.b) :
    ∃ w : Cell (build I F hroot hA hB hC (A.card - 2) (by omega)).carrier → ExtOrd,
      RespectsSemantics (build I F hroot hA hB hC (A.card - 2) (by omega)).rows w ∧
      (∀ d, w (original I F hroot hA hB hC (A.card - 2) (by omega) d) =
        S.profile (field I d)) ∧
      (∀ d, OrbitPrefixSupport.Supported A.card ({⊤} : Set ExtOrd) S.profile (w d)) ∧
      ∀ q : Cell (build I F hroot hA hB hC (A.card - 2) (by omega)).carrier → ExtOrd,
        RespectsSemantics (build I F hroot hA hB hC (A.card - 2) (by omega)).rows q →
        q (original I F hroot hA hB hC (A.card - 2) (by omega) (I.rightFace.map F.gap.c)) = ⊤ →
        q (original I F hroot hA hB hC (A.card - 2) (by omega) (I.rightFace.map F.gap.r.1)) = ⊤ →
        ∀ δ, LowSeparator.cutoffCut K (LowSeparator.donorField F) S.profile < δ →
          (∀ d, min (q d) δ = min (w d) δ) →
          ∀ d, q (original I F hroot hA hB hC (A.card - 2) (by omega)
            (I.leftFace.map d)) = F.p d := by
  have he : A.card - 2 + 2 = A.card := by omega
  by_cases hK : K = 1
  · subst K
    obtain ⟨w, hw, ho, hsupp, hr⟩ := rank_certificate I hA hB hC F hroot
      (A.card - 2) (by omega) he (he.symm ▸ hS) hdonor htop
      ((LowSeparator.donorMax_le_cutoffCut 1
        (LowSeparator.donorField F) S.profile).trans_lt hactive)
    refine ⟨w, hw, ho, ?_, ?_⟩
    · simpa only [he] using hsupp
    · intro q hq hc hrc δ hδ hcap
      exact hr q hq hc hrc δ
        ((LowSeparator.donorMax_le_cutoffCut 1
          (LowSeparator.donorField F) S.profile).trans_lt hδ) hcap
  · have hpos := F.gap.K_pos
    obtain ⟨t, rfl⟩ : ∃ t, K = t + 2 := ⟨K - 2, by omega⟩
    have hheight := family_height I hC F
    have hr : t + (A.card - (t + 2)) = A.card - 2 := by omega
    have hh : t + (A.card - (t + 2)) + 2 = A.card := by omega
    have hres := paired_certificate I hA hB hC t F hroot hheight
      (A.card - (t + 2)) (by omega) hh (hh.symm ▸ hS) hdonor htop hactive
    generalize_proofs hheight' at hres
    generalize hu : t + (A.card - (t + 2)) = u at hheight' hres
    have hueq : u = A.card - 2 := hu.symm.trans hr
    clear hu
    subst u
    simpa only [he] using hres

end
end VaughtConjecture.Knight.LowOnlyPaddedFiniteCertificate

end

end _Consolidated_003
