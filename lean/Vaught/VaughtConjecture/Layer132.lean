/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer108
public import VaughtConjecture.Layer123
public import VaughtConjecture.Layer128
public import VaughtConjecture.Layer130

/-!
# `VaughtConjecture.Layer132`

DAG-level consolidated bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.LowOnlyDonorGradeOneLift
section _Consolidated_001

/-! # Positive-cap donor lifting on the unchanged padded LOW ladder

Attribution: the physical rank-table endgame is the donor-occurrence
specialization of `LowOnlyGradeOneLift`. It reuses the actual capped leaf chart,
rank-table interpolation, rank decoder and raw-row lawfulness. Admission is
constructed by the donor release fibre, not a symmetry of LOW.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnly.Family
open Transform Value ExtOrd CappedDonor CanonicalPairedInverse
open LadderScalarRendering SharpWitnessComposition RelativeLadderLayer
noncomputable section
variable {n K : ℕ} {P C : SemScheme n} (F : Family P C K)
variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
  (D : CellScheme A) (sem : Semantics D) (hA : 0 < A.card)
  (field : Cell D → Field P C) (hproper : ∀ d, D.scope d ≠ A)
  (hboundary : ∀ S : State P C, F.Admissible 1 S →
    RespectsSemanticsBelow sem (A, 1) (fun d => S.profile (field d.1)))
  (incl : P.scheme.below (effC n 1) → D.below (A, 1))
  (hfield : ∀ (S : State P C), F.Admissible 1 S → ∀ d,
    S.profile (field (incl d).1) = S.u d.1)

local notation "L" => carrier D hA (X := Field P C) (Q := F.Anchor 1)
local notation "E" => rows D sem hA field (F.fields 1) hproper
local notation "H" => rungs (X := Field P C)
local instance donorLiftFintype : Fintype (P.scheme.below (effC n 1)) := Fintype.ofFinite _

def donorAt (d : P.scheme.below (effC n 1)) : (L).below (A, 1) :=
  ⟨old D hA (incl d).1, by rw [old_index]; exact (incl d).2⟩

include hfield in
theorem anchor_donor (a : F.Anchor 1) (d : P.scheme.below (effC n 1)) :
    F.fields 1 a (field (incl d).1) = a.val (.inl d.1) := by
  obtain ⟨S, hs, he⟩ := a.property.2
  change a.val (field (incl d).1) = a.val (.inl d.1)
  rw [← he]
  exact hfield S hs d

include hfield in
theorem leafSource_donor (a : F.Anchor 1) (d : P.scheme.below (effC n 1)) :
    leafSource F D hA field a (donorAt F D hA incl d).1 =
      SupportLadderRows.source H (fieldRank a.val (.inl d.1)) := by
  simp only [leafSource, donorAt, image, rankIndex_old, ranks, fieldRank,
    anchor_donor F D field incl hfield a d]
  rfl

include hboundary hfield in
/-- Arbitrary-input active lifting. All replacement/source data are constructed;
the hypotheses describe only the original boundary and the actual input query. -/
theorem donor_active_lift
    {p : P.scheme.below (effC n 1) → ExtOrd} {q : (L).below (A, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow P.rows (effC n 1) p)
    (hq : RespectsSemanticsBelow E (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hpos : ⊥ < γ)
    (hag : ∀ d, min (q (donorAt F D hA incl d)) γ = min (p d) γ)
    (c : P.scheme.below (effC n 1)) (hactive : γ < p c) :
    ∃ w : (L).below (A, 1) → ExtOrd, RespectsSemanticsBelow E (A, 1) w ∧
      (∀ d, w (donorAt F D hA incl d) = p d) ∧ ∀ d, min (w d) γ = min (q d) γ := by
  classical
  let Z := (zero : State P C).normalize 1
  have hz := F.normalize_admissible (by decide : 1 ≤ 1) (F.zero_admissible 1)
  have hzc : Z.profile ∈ CanonicalPairedProfiles.inventory (Field P C) 1 :=
    normalize_inventory 1 (fun d => by cases d with
      | inl d => exact bot_ne_top
      | inr d => cases d <;> exact bot_ne_top)
  let seed : F.Anchor 1 := ⟨Z.profile, hzc, Z, hz, rfl⟩
  obtain ⟨a, σ, hσ, _, hread⟩ :=
    exists_capped_leaf_chart D sem hA field (F.fields 1) hproper seed hq hγ
  have hread' (d) : σ (leafSource F D hA field a d.1) = min (q d) γ := by
    rw [leafSource_eq]; exact hread d
  have hpr (d) : min (σ (SupportLadderRows.source H (fieldRank a.val (.inl d.1)))) γ =
      min (p d) γ := by
    rw [← leafSource_donor F D hA field incl hfield a d,
      hread', min_assoc, min_self]
    exact hag d
  obtain ⟨b, ν, B, hν, hcut, hνread, hpref⟩ :=
    F.exists_donor_rank_repair a hσ hp hγ hpos hpr c hactive
  let δ := grid 1 B
  let k := next (values a.val) δ
  let f : ℕ → ExtOrd := fun i => σ (SupportLadderRows.source H i)
  have hf : Monotone f := hσ.mono.comp (SupportLadderRows.source_mono H)
  have hf0 : f 0 = ⊥ := by simp only [f, SupportLadderRows.source_zero, hσ.bot]
  have hfv (i) : SelfVis 1 (f i) :=
    CappedDonor.Ref.selfVis_map hσ le_rfl (SupportLadderRows.source_visible _ _)
  have hfieldc : δ ≤ a.val (.inl c.1) := by
    apply not_lt.mp
    intro hh
    have hl := (hcut (.inl c.1)).mp hh
    have he := hpr c
    rw [min_eq_left hl.le, min_eq_right hactive.le] at he
    exact hl.ne he
  have hcmem : a.val (.inl c.1) ∈ values a.val :=
    mem_values.mpr ⟨ne_of_gt ((bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)).trans_le hfieldc), _, rfl⟩
  have hkc : k ≤ (values a.val).card := by
    apply le_trans _ (rank_le_card _ (a.val (.inl c.1)))
    apply not_lt.mp
    intro h
    exact ((rank_lt_next hcmem).mp h).not_ge hfieldc
  have hkpos : 0 < k := Nat.succ_pos _
  have hkbound : k ≤ H := hkc.trans ((values_card_le a.val).trans (Nat.le_succ _))
  have hab : FiniteProfileControllers.Agree (fieldRank a.val) (fieldRank b.val) k :=
    fieldRank_agreement (bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)) hpref
  have hlow (i) (hi : i < k) : f i < γ := by
    by_cases hz : i = 0
    · rw [hz, hf0]; exact hpos
    obtain ⟨d, hd⟩ := ReceivingRankLift.exists_field_rank a.val
      (Nat.pos_of_ne_zero hz) (hi.le.trans hkc)
    have hdb : a.val d ≠ ⊥ := by
      intro he
      have hr : fieldRank a.val d = 0 := by simp only [fieldRank, he, rank_bot (bot_not_values _)]
      exact hz (hd.symm.trans hr)
    have hr : fieldRank a.val d < next (values a.val) δ := hd ▸ hi
    have hl := (rank_lt_next (mem_values.mpr ⟨hdb, d, rfl⟩)).mp hr
    simpa only [hd] using (hcut d).mp hl
  have hreach : γ ≤ f k := by
    obtain ⟨d, hd⟩ := ReceivingRankLift.exists_field_rank a.val hkpos hkc
    apply not_lt.mp
    intro hl
    have hlt : a.val d < δ := (hcut d).mpr (by simpa only [hd] using hl)
    have hdb : a.val d ≠ ⊥ := by
      intro he
      have hr : fieldRank a.val d = 0 := by simp only [fieldRank, he, rank_bot (bot_not_values _)]
      have := hd.symm.trans hr
      omega
    have hr := (rank_lt_next (mem_values.mpr ⟨hdb, d, rfl⟩)).mpr hlt
    change fieldRank a.val d < k at hr
    rw [show fieldRank a.val d = k from hd] at hr
    exact (lt_irrefl k) hr
  have hpvis (d : P.scheme.below (effC n 1)) : SelfVis 1 (p d) := by
    have hg : P.scheme.grade d.1 = 1 :=
      le_antisymm (d.2.2.trans (min_le_left _ _)) (P.scheme.grade_pos d.1)
    exact hg ▸ (hp.orderly d).symm
  have horder (d e : P.scheme.below (effC n 1))
      (h : fieldRank b.val (.inl d.1) ≤ fieldRank b.val (.inl e.1)) : p d ≤ p e := by
    rw [← hνread d, ← hνread e]
    apply hν.mono
    by_contra hn
    have hh := not_le.mp hn
    have hm : b.val (.inl d.1) ∈ values b.val :=
      mem_values.mpr ⟨ne_of_gt (bot_le.trans_lt hh), _, rfl⟩
    exact (rank_strict hm hh).not_ge h
  obtain ⟨g, hg, hg0, hgv, hglow, hgreach, hgread⟩ := ReceivingRankLift.exists_table
    (fun d : P.scheme.below (effC n 1) => fieldRank a.val (.inl d.1))
    (fun d : P.scheme.below (effC n 1) => fieldRank b.val (.inl d.1)) p f
    hkpos hf hf0 hfv hpvis hγ hlow hreach (fun d => hab (.inl d.1)) hpr horder
  obtain ⟨τ, hτ, hτread⟩ := ReceivingRankLift.exists_rank_decoder H g hg hg0 hgv
  have hcaps (d : (L).below (A, 1)) :
      min (τ (leafSource F D hA field b d.1)) γ = min (q d) γ := by
    change min (τ (SupportLadderRows.source H (rankIndex D hA field (F.fields 1) b d.1))) γ = _
    rw [hτread _ (rankIndex_bound D hA field (F.fields 1) b d.1), ← hread' d]
    change min (g _) γ = f _
    have hc := FiniteProfileControllers.le_cut hkbound hab
    have hh := rankIndex_agreement D hA field (F.fields 1) a b d.1
    change min (rankIndex D hA field (F.fields 1) a d.1)
      (FiniteProfileControllers.cut H (fieldRank a.val) (fieldRank b.val)) =
      min (rankIndex D hA field (F.fields 1) b d.1)
      (FiniteProfileControllers.cut H (fieldRank a.val) (fieldRank b.val)) at hh
    by_cases hia : rankIndex D hA field (F.fields 1) a d.1 < k
    · have he : rankIndex D hA field (F.fields 1) b d.1 =
          rankIndex D hA field (F.fields 1) a d.1 := by omega
      rw [he, hglow _ hia, min_eq_left (hlow _ hia).le]
    · have hib : k ≤ rankIndex D hA field (F.fields 1) b d.1 := by omega
      rw [min_eq_right (hgreach.trans (hg hib))]
      have hle : γ ≤ f (rankIndex D hA field (F.fields 1) a d.1) :=
        hreach.trans (hf (not_lt.mp hia))
      have hbound : f (rankIndex D hA field (F.fields 1) a d.1) ≤ γ := by
        change σ (leafSource F D hA field a d.1) ≤ γ
        rw [hread']; exact min_le_right _ _
      exact le_antisymm hle hbound
  refine ⟨fun d => τ (leafSource F D hA field b d.1),
    map_respects_of_positive_cap_agreement
      (leafSource_lawful F D sem hA field hproper hboundary b) hq
      (fun d => d.2.2) hτ (ne_of_gt hpos) hcaps, ?_, hcaps⟩
  intro d
  exact (congrArg τ (leafSource_donor F D hA field incl hfield b d)).trans
    ((hτread _ (Nat.le_succ_of_le (fieldRank_le _ _))).trans (hgread d))

include hboundary hfield in
/-- Every positive visible cap, including top; the inactive case is just the
lawful capped ambient, with the literal prescription pinned by its cap. -/
theorem donor_positive_lift
    {p : P.scheme.below (effC n 1) → ExtOrd} {q : (L).below (A, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow P.rows (effC n 1) p)
    (hq : RespectsSemanticsBelow E (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hpos : ⊥ < γ)
    (hag : ∀ d, min (q (donorAt F D hA incl d)) γ = min (p d) γ) :
    ∃ w : (L).below (A, 1) → ExtOrd, RespectsSemanticsBelow E (A, 1) w ∧
      (∀ d, w (donorAt F D hA incl d) = p d) ∧ ∀ d, min (w d) γ = min (q d) γ := by
  classical
  by_cases hsmall : ∀ d, p d ≤ γ
  · exact ⟨fun d => min (q d) γ, hq.cap hγ,
      fun d => (hag d).trans (min_eq_left (hsmall d)),
      fun _ => by rw [min_assoc, min_self]⟩
  · obtain ⟨c, hc⟩ := not_forall.mp hsmall
    exact donor_active_lift F D sem hA field hproper hboundary incl hfield
      hp hq hγ hpos hag c (not_le.mp hc)

end
end VaughtConjecture.Knight.LowOnly.Family

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.LowOnlyOrderedLadder
section _Consolidated_002

/-! # Original-boundary premises for the LOW ladder are derived

The input is an actual ordered union of two legal cofaces, together with the
literal common-root occurrence correspondence used by the LOW family. Zero
padding is used only to prove inherited-boundary lawfulness; it does not change
the installed ladder rows or discard future fields from its catalogue.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyOrderedLadder
open Transform Value ExtOrd AmalgamationPlan CappedDonor
open LowOnly RelativeLadderLayer
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)

def field (d : Cell I.boundary) : Field I.left I.right :=
  match (OrderedFaceBoundary.enumeration I.leftScheme I.rightScheme I.shared).symm d with
  | .inl c => .inl c
  | .inr c => .inr (.inl c.1)

theorem field_read (S : State I.left I.right) (d : Cell I.boundary) :
    S.profile (field I d) = I.paste S.u S.v d := by
  unfold field WholeDonorBoundary.Input.paste OrderedFaceBoundarySemantics.paste
  change S.profile (match (OrderedFaceBoundary.enumeration
      I.leftScheme I.rightScheme I.shared).symm d with
    | .inl c => .inl c
    | .inr c => .inr (.inl c.1)) = ProfileFaceUnion.paste I.shared.g S.u S.v
      ((OrderedFaceBoundary.enumeration I.leftScheme I.rightScheme I.shared).symm d)
  cases (OrderedFaceBoundary.enumeration I.leftScheme I.rightScheme I.shared).symm d <;> rfl

include hroot in
theorem shared {S : State I.left I.right} (hs : F.root.Shared S.u S.v)
    (i : Cell I.common.scheme) : S.u (I.shared.f i) = S.v (I.shared.g i) := by
  obtain ⟨a, ha, hb⟩ := hroot i
  exact ha ▸ hb ▸ hs a

include hroot in
theorem field_private {S : State I.left I.right} (hs : F.Admissible 1 S)
    (d : Cell I.right.scheme) : S.profile (field I (I.rightFace.map d)) = S.v d := by
  rw [field_read]
  exact I.paste_right S.u S.v (shared I F hroot hs.shared) d

/-- The boundary has no ambient-full owner; no global bound on retained grades
is imposed. -/
theorem proper (hB : B ⊂ A) (hC : C ⊂ A) (d : Cell I.boundary) : I.boundary.scope d ≠ A := by
  rcases OrderedFaceBoundaryRows.covered I.leftScheme I.rightScheme I.shared R I.isPlan
      I.leftPlan_le I.rightPlan_le d with ⟨d, rfl⟩ | ⟨d, rfl⟩
  · have hs := I.leftScheme.isPlan.subset_of_mem (I.leftScheme.scope_mem_plan d)
    change I.boundary.scope (I.leftFace.map d) ≠ A
    rw [show I.boundary.scope (I.leftFace.map d) = I.leftScheme.scope d from
      congrArg Prod.fst (I.leftFace.index d)]
    exact fun he => hB.not_ge (he ▸ hs)
  · have hs := I.rightScheme.isPlan.subset_of_mem (I.rightScheme.scope_mem_plan d)
    change I.boundary.scope (I.rightFace.map d) ≠ A
    rw [show I.boundary.scope (I.rightFace.map d) = I.rightScheme.scope d from
      congrArg Prod.fst (I.rightFace.index d)]
    exact fun he => hC.not_ge (he ▸ hs)

include hroot in
/-- Every admitted grade-one vector is lawful on the actual inherited boundary.
The proof uses its two original lawful restrictions and literal root equations. -/
theorem boundary_lawful (S : State I.left I.right) (hs : F.Admissible 1 S) :
    RespectsSemanticsBelow I.rows (A, 1) (fun d => S.profile (field I d.1)) := by
  have hn : 1 ≤ n := (Nat.succ_le_of_lt F.gap.K_pos).trans F.gap.K_le
  let u := CellScheme.zeroAbove (S.lowerP 1)
  let v := CellScheme.zeroAbove (S.lowerC 1)
  have hshared (i : Cell I.common.scheme) : u (I.shared.f i) = v (I.shared.g i) := by
    have hg : I.left.scheme.grade (I.shared.f i) = I.right.scheme.grade (I.shared.g i) :=
      congrArg (fun x : Finset ι × ℕ => x.2) (I.shared.shared i)
    by_cases hd : I.left.scheme.grade (I.shared.f i) ≤ min 1 n
    · have he : I.right.scheme.grade (I.shared.g i) ≤ min 1 n := hg ▸ hd
      rw [show u (I.shared.f i) = S.u (I.shared.f i) from
        CellScheme.zeroAbove_low (S.lowerP 1) ⟨_, Finset.subset_univ _, hd⟩,
        show v (I.shared.g i) = S.v (I.shared.g i) from
        CellScheme.zeroAbove_low (S.lowerC 1) ⟨_, Finset.subset_univ _, he⟩]
      exact shared I F hroot hs.shared i
    · have he : ¬ I.right.scheme.grade (I.shared.g i) ≤ min 1 n := hg ▸ hd
      exact (CellScheme.zeroAbove_high (S.lowerP 1) hd).trans
        (CellScheme.zeroAbove_high (S.lowerC 1) he).symm
  have hl := (I.paste_respects hs.lawfulP.zeroAbove hs.lawfulC.zeroAbove hshared).toBelow (A, 1)
  have he : (fun d : I.boundary.below (A, 1) => S.profile (field I d.1)) =
      (fun d => I.paste u v d.1) := by
    funext d
    rw [field_read]
    rcases OrderedFaceBoundaryRows.covered I.leftScheme I.rightScheme I.shared R I.isPlan
        I.leftPlan_le I.rightPlan_le d.1 with ⟨c, hc⟩ | ⟨c, hc⟩
    · have hg : I.left.scheme.grade c ≤ min 1 n := by
        have hi := d.2.2
        change I.boundary.grade d.1 ≤ 1 at hi
        rw [← hc] at hi
        change I.boundary.grade (I.leftFace.map c) ≤ 1 at hi
        have hgrade := congrArg Prod.snd (I.leftFace.index c)
        change I.boundary.grade (I.leftFace.map c) = I.left.scheme.grade c at hgrade
        rw [hgrade] at hi
        simpa only [min_eq_left hn] using hi
      rw [← hc]
      change I.paste S.u S.v (I.leftFace.map c) = I.paste u v (I.leftFace.map c)
      exact (I.paste_left S.u S.v c).trans
        ((CellScheme.zeroAbove_low (S.lowerP 1) ⟨c, Finset.subset_univ _, hg⟩).symm.trans
          (I.paste_left u v c).symm)
    · have hg : I.right.scheme.grade c ≤ min 1 n := by
        have hi := d.2.2
        change I.boundary.grade d.1 ≤ 1 at hi
        rw [← hc] at hi
        change I.boundary.grade (I.rightFace.map c) ≤ 1 at hi
        have hgrade := congrArg Prod.snd (I.rightFace.index c)
        change I.boundary.grade (I.rightFace.map c) = I.right.scheme.grade c at hgrade
        rw [hgrade] at hi
        simpa only [min_eq_left hn] using hi
      rw [← hc]
      change I.paste S.u S.v (I.rightFace.map c) = I.paste u v (I.rightFace.map c)
      exact (I.paste_right S.u S.v (shared I F hroot hs.shared) c).trans
        ((CellScheme.zeroAbove_low (S.lowerC 1) ⟨c, Finset.subset_univ _, hg⟩).symm.trans
          (I.paste_right u v hshared c).symm)
  exact he ▸ hl

def privateIncl (d : I.right.scheme.below (effC n 1)) : I.boundary.below (A, 1) :=
  ⟨I.rightFace.map d.1,
    I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _), by
      have hg := congrArg Prod.snd (I.rightFace.index d.1)
      change I.boundary.grade (I.rightFace.map d.1) = I.right.scheme.grade d.1 at hg
      exact hg.le.trans (d.2.2.trans (min_le_left _ _))⟩

include hroot in
/-- Consistency is constructed on these same rows, independently of lifting. -/
theorem consistent (hA : 0 < A.card) (hB : B ⊂ A) (hC : C ⊂ A) :
    (rows I.boundary I.rows hA (field I) (F.fields 1) (proper I hB hC)).IsConsistent := by
  apply RelativeLadderLayer.consistent _ _ _ _ _ _ I.consistent
  intro a
  obtain ⟨S, hs, he⟩ := a.property.2
  have hvalues : (fun d : I.boundary.below (A, 1) => F.fields 1 a (field I d.1)) =
      (fun d => S.profile (field I d.1)) := funext (fun d => (congrFun he _).symm)
  exact hvalues ▸ boundary_lawful I F hroot S hs

theorem coded (hA : 0 < A.card) (hB : B ⊂ A) (hC : C ⊂ A) :
    (rows I.boundary I.rows hA (field I) (F.fields 1) (proper I hB hC)).IsCoded :=
  RelativeLadderLayer.coded _ _ _ _ _ _ I.coded

include hroot in
/-- A complete positive-cap physical lift on the actual ordered two-face ladder.
All semantic producer premises of `private_positive_lift` are discharged here.
The remaining inputs are the legal cofaces, their literal root correspondence,
proper placement, and the arbitrary lawful query. -/
theorem private_positive_lift (hA : 0 < A.card) (hB : B ⊂ A) (hC : C ⊂ A)
    {p : I.right.scheme.below (effC n 1) → ExtOrd}
    {q : (RelativeLadderLayer.carrier I.boundary hA
      (X := Field I.left I.right) (Q := F.Anchor 1)).below (A, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (effC n 1) p)
    (hq : RespectsSemanticsBelow
      (rows I.boundary I.rows hA (field I) (F.fields 1) (proper I hB hC)) (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hpos : ⊥ < γ)
    (hag : ∀ d, min (q (Family.privateAt F I.boundary hA (privateIncl I) d)) γ = min (p d) γ) :
    ∃ w, RespectsSemanticsBelow
      (rows I.boundary I.rows hA (field I) (F.fields 1) (proper I hB hC)) (A, 1) w ∧
      (∀ d, w (Family.privateAt F I.boundary hA (privateIncl I) d) = p d) ∧
      ∀ d, min (w d) γ = min (q d) γ :=
  Family.private_positive_lift F I.boundary I.rows hA (field I) (proper I hB hC)
    (boundary_lawful I F hroot) (privateIncl I)
    (fun _ hs d => field_private I F hroot hs d.1) hp hq hγ hpos hag

end
end VaughtConjecture.Knight.LowOnlyOrderedLadder

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.LowOnlyGradeOneSupply
section _Consolidated_003

/-! # Independent physical bottom supply on the unchanged LOW ladder

Terminal properization and normalization select an installed anchor with the
same complete field ranks. Render the original numerical vector, not its proper
encoding. `renderWith_respects` handles the actual long rows directly; this is
not positive-cap transport at bottom. The scalar fibres and LOW predicate are
unchanged.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnly.Family
open Transform Value ExtOrd CappedDonor CappedDonor.Ref
open LadderScalarRendering RelativeLadderLayer ReceivingCatalogueRanks
noncomputable section
variable {n K : ℕ} {P C : SemScheme n} (F : Family P C K)

/-- Terminal insertion preserves every field rank, including literal tops.
Only membership at the source's own birth grade is asserted. -/
theorem exists_rank_anchor {j : ℕ} (hj : 1 ≤ j) {S : State P C}
    (hs : F.Admissible j S) :
    ∃ a : F.Anchor j, ∀ d, fieldRank a.val d = fieldRank S.profile d := by
  let l := S.freshFloor 0
  have hl : limitPart l = l := S.freshFloor_limit 0
  let β : ExtOrd := ofOrd (l + j)
  have hv : SelfVis j β := by
    rw [selfVis_ofOrd_iff]
    have h := finitePart_limitPart_add_nat l j
    rw [hl] at h
    exact h.ge
  have hb : β ≠ ⊥ := ofOrd_ne_bot _
  let S₀ := S.map (fun x => min x β)
  have hs₀ : F.Admissible j S₀ :=
    hs.map F (capWitness hv hb) hj (capWitness_reflects_bottom hb)
  have hp : ∀ d, S₀.profile d ≠ ⊤ := by
    intro d
    rw [State.profile_map]
    exact fun h => ofOrd_ne_top _ (min_eq_top.mp h).2
  have hi (d) : collapseBlock l (min (S.profile d) β) = S.profile d :=
    collapseBlock_min (ofOrd_le_ofOrd.mpr le_self_add) (S.profile_lt_freshFloor 0 d)
  have hc := collapseBlock_witness j hl
  have hr (d) : fieldRank S₀.profile d = fieldRank S.profile d := by
    have he : S₀.profile = fun d => min (S.profile d) β :=
      funext (State.profile_map _ S)
    rw [he]
    exact fieldRank_of_leftInverse S.profile (fun _ _ h => min_le_min_right _ h)
      hc.mono (min_bot_left _) hc.bot hi d
  let Q := S₀.normalize j
  refine ⟨⟨Q.profile, normalize_inventory j hp, Q, F.normalize_admissible hj hs₀, rfl⟩, ?_⟩
  intro d
  have he : Q.profile = PairedSlotEncoding.normalize j S₀.profile :=
    funext (State.profile_normalize j S₀)
  exact (congrArg (fun p => fieldRank p d) he).trans
    ((fieldRank_normalize j S₀.profile hp d).trans (hr d))

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
  (D : CellScheme A) (sem : Semantics D) (hA : 0 < A.card)
  (field : Cell D → Field P C) (hproper : ∀ d, D.scope d ≠ A)
  (hboundary : ∀ S : State P C, F.Admissible 1 S →
    RespectsSemanticsBelow sem (A, 1) (fun d => S.profile (field d.1)))

include hboundary in
/-- Any admitted numerical vector has a lawful physical rendering with exact
old-field readback. The top ceiling fills every unused rung. -/
theorem exists_physical_section {S : State P C} (hs : F.Admissible 1 S) :
    ∃ w : (carrier D hA (X := Field P C) (Q := F.Anchor 1)).below (A, 1) → ExtOrd,
      RespectsSemanticsBelow (rows D sem hA field (F.fields 1) hproper) (A, 1) w ∧
      ∀ d : D.below (A, 1), w ⟨old D hA d.1, by rw [old_index]; exact d.2⟩ =
        S.profile (field d.1) := by
  obtain ⟨a, ha⟩ := F.exists_rank_anchor (by decide : 1 ≤ 1) hs
  have hr (d) : ranks (F.fields 1) a d = fieldRank S.profile d := ha d
  refine ⟨fun d => renderWith D hA field (F.fields 1) a S.profile ⊤ d.1,
    renderWith_respects D sem hA field (F.fields 1) hproper a S.profile hr
      (fun _ => le_top) (hs.profile_visible_one F) (extVisibilityReplace_top 1 1)
      (hboundary S hs), ?_⟩
  intro d
  exact renderWith_old D hA field (F.fields 1) a S.profile ⊤ hr d.1

end
end VaughtConjecture.Knight.LowOnly.Family

namespace VaughtConjecture.Knight.LowOnlyOrderedLadder
open Transform Value ExtOrd CappedDonor LowOnly RelativeLadderLayer
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)

include hroot in
/-- Independent physical private supply, including literal top. No ambient,
positive-cap transport, or unfinished-output bountifulness is used. -/
theorem private_bottom_supply (hA : 0 < A.card) (hB : B ⊂ A) (hC : C ⊂ A)
    {p : I.right.scheme.below (effC n 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (effC n 1) p) :
    ∃ w, RespectsSemanticsBelow
      (rows I.boundary I.rows hA (field I) (F.fields 1) (proper I hB hC)) (A, 1) w ∧
      ∀ d, w (Family.privateAt F I.boundary hA (privateIncl I) d) = p d := by
  obtain ⟨S, hs, he, _, _⟩ := F.private_bottom_supply hp
  obtain ⟨w, hw, hr⟩ := F.exists_physical_section I.boundary I.rows hA (field I)
    (proper I hB hC) (boundary_lawful I F hroot) hs
  refine ⟨w, hw, fun d => ?_⟩
  exact (hr (privateIncl I d)).trans
    ((field_private I F hroot hs d.1).trans (congrFun he d))

def donorIncl (d : I.left.scheme.below (effC n 1)) : I.boundary.below (A, 1) :=
  ⟨I.leftFace.map d.1,
    I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _), by
      have hg := congrArg Prod.snd (I.leftFace.index d.1)
      change I.boundary.grade (I.leftFace.map d.1) = I.left.scheme.grade d.1 at hg
      exact hg.le.trans (d.2.2.trans (min_le_left _ _))⟩

include hroot in
/-- Donor bottom supply consumes the donor scalar fibre, without exchanging the
two faces in the asymmetric LOW predicate. -/
theorem donor_bottom_supply (hA : 0 < A.card) (hB : B ⊂ A) (hC : C ⊂ A)
    {p : I.left.scheme.below (effC n 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (effC n 1) p) :
    ∃ w, RespectsSemanticsBelow
      (rows I.boundary I.rows hA (field I) (F.fields 1) (proper I hB hC)) (A, 1) w ∧
      ∀ d, w ⟨old I.boundary hA (donorIncl I d).1,
        by rw [old_index]; exact (donorIncl I d).2⟩ = p d := by
  obtain ⟨S, hs, he, _, _⟩ := F.donor_bottom_supply hp
  obtain ⟨w, hw, hr⟩ := F.exists_physical_section I.boundary I.rows hA (field I)
    (proper I hB hC) (boundary_lawful I F hroot) hs
  refine ⟨w, hw, fun d => ?_⟩
  exact (hr (donorIncl I d)).trans ((field_read I S (I.leftFace.map d.1)).trans
    ((I.paste_left S.u S.v d.1).trans (congrFun he d)))

include hroot in
/-- All permitted original caps on this grade-one private lifting pair. Every
actual auxiliary receipt is retained; bottom supply is independent. -/
theorem private_lift (hA : 0 < A.card) (hB : B ⊂ A) (hC : C ⊂ A)
    {p : I.right.scheme.below (effC n 1) → ExtOrd}
    {q : (carrier I.boundary hA
      (X := Field I.left I.right) (Q := F.Anchor 1)).below (A, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (effC n 1) p)
    (hq : RespectsSemanticsBelow
      (rows I.boundary I.rows hA (field I) (F.fields 1) (proper I hB hC)) (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ)
    (hag : ∀ d, min (q (Family.privateAt F I.boundary hA (privateIncl I) d)) γ = min (p d) γ) :
    ∃ w, RespectsSemanticsBelow
      (rows I.boundary I.rows hA (field I) (F.fields 1) (proper I hB hC)) (A, 1) w ∧
      (∀ d, w (Family.privateAt F I.boundary hA (privateIncl I) d) = p d) ∧
      ∀ d, min (w d) γ = min (q d) γ := by
  by_cases hz : γ = ⊥
  · obtain ⟨w, hw, hr⟩ := private_bottom_supply I F hroot hA hB hC hp
    exact ⟨w, hw, hr, fun _ => by simp only [hz, min_bot_right]⟩
  · exact private_positive_lift I F hroot hA hB hC hp hq hγ
      (bot_lt_iff_ne_bot.mpr hz) hag

end
end VaughtConjecture.Knight.LowOnlyOrderedLadder

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.LowOnlyDonorOrderedLift
section _Consolidated_004

/-! # All-cap donor lifting on the actual ordered LOW ladder

The literal left-face occurrence map supplies donor readback. The original
ordered-boundary lawfulness theorem discharges the physical source premise.
Positive-cap lifting consumes the donor fibre; bottom supply is independent.
No LOW symmetry, replacement admission, or output lawfulness is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyOrderedLadder
open Transform Value ExtOrd CappedDonor LowOnly RelativeLadderLayer
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)

theorem field_donor (S : State I.left I.right) (d : Cell I.left.scheme) :
    S.profile (field I (I.leftFace.map d)) = S.u d :=
  (field_read I S (I.leftFace.map d)).trans (I.paste_left S.u S.v d)

include hroot in
/-- Positive-cap donor lifting from arbitrary lawful inputs on these installed
rows. All semantic producer premises are derived from the original inputs. -/
theorem donor_positive_lift (hA : 0 < A.card) (hB : B ⊂ A) (hC : C ⊂ A)
    {p : I.left.scheme.below (effC n 1) → ExtOrd}
    {q : (carrier I.boundary hA
      (X := Field I.left I.right) (Q := F.Anchor 1)).below (A, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (effC n 1) p)
    (hq : RespectsSemanticsBelow
      (rows I.boundary I.rows hA (field I) (F.fields 1) (proper I hB hC)) (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hpos : ⊥ < γ)
    (hag : ∀ d, min (q (Family.donorAt F I.boundary hA (donorIncl I) d)) γ = min (p d) γ) :
    ∃ w, RespectsSemanticsBelow
      (rows I.boundary I.rows hA (field I) (F.fields 1) (proper I hB hC)) (A, 1) w ∧
      (∀ d, w (Family.donorAt F I.boundary hA (donorIncl I) d) = p d) ∧
      ∀ d, min (w d) γ = min (q d) γ :=
  Family.donor_positive_lift F I.boundary I.rows hA (field I) (proper I hB hC)
    (boundary_lawful I F hroot) (donorIncl I)
    (fun S _ d => field_donor I S d.1) hp hq hγ hpos hag

include hroot in
/-- All permitted grade-one original caps, with literal donor retention and an
individual cap equation at every actual target occurrence. -/
theorem donor_lift (hA : 0 < A.card) (hB : B ⊂ A) (hC : C ⊂ A)
    {p : I.left.scheme.below (effC n 1) → ExtOrd}
    {q : (carrier I.boundary hA
      (X := Field I.left I.right) (Q := F.Anchor 1)).below (A, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (effC n 1) p)
    (hq : RespectsSemanticsBelow
      (rows I.boundary I.rows hA (field I) (F.fields 1) (proper I hB hC)) (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ)
    (hag : ∀ d, min (q (Family.donorAt F I.boundary hA (donorIncl I) d)) γ = min (p d) γ) :
    ∃ w, RespectsSemanticsBelow
      (rows I.boundary I.rows hA (field I) (F.fields 1) (proper I hB hC)) (A, 1) w ∧
      (∀ d, w (Family.donorAt F I.boundary hA (donorIncl I) d) = p d) ∧
      ∀ d, min (w d) γ = min (q d) γ := by
  by_cases hz : γ = ⊥
  · obtain ⟨w, hw, hr⟩ := donor_bottom_supply I F hroot hA hB hC hp
    exact ⟨w, hw, hr, fun _ => by simp only [hz, min_bot_right]⟩
  · exact donor_positive_lift I F hroot hA hB hC hp hq hγ
      (bot_lt_iff_ne_bot.mpr hz) hag

end
end VaughtConjecture.Knight.LowOnlyOrderedLadder

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.LowOnlyOrderedSources
section _Consolidated_005

/-! # LOW source lawfulness on the ordered boundary at every cutoff

The literal two-face paste is lawful on the currently present lower set.
Zero padding is only an auxiliary proof of this fact; future source fields
are unchanged. In particular this does not promote a lower admitted state
to a higher cutoff.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyOrderedSources
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)

include hroot in
theorem boundary_lawful_at (j : ℕ) (S : State I.left I.right) (hs : F.Admissible j S) :
    RespectsSemanticsBelow I.rows (A, j) (fun d => S.profile (field I d.1)) := by
  let u := CellScheme.zeroAbove (S.lowerP j)
  let v := CellScheme.zeroAbove (S.lowerC j)
  have hshared (i : Cell I.common.scheme) : u (I.shared.f i) = v (I.shared.g i) := by
    have hg : I.left.scheme.grade (I.shared.f i) = I.right.scheme.grade (I.shared.g i) :=
      congrArg (fun x : Finset ι × ℕ => x.2) (I.shared.shared i)
    by_cases hd : I.left.scheme.grade (I.shared.f i) ≤ min j n
    · have he : I.right.scheme.grade (I.shared.g i) ≤ min j n := hg ▸ hd
      rw [show u (I.shared.f i) = S.u (I.shared.f i) from
        CellScheme.zeroAbove_low (S.lowerP j) ⟨_, Finset.subset_univ _, hd⟩,
        show v (I.shared.g i) = S.v (I.shared.g i) from
        CellScheme.zeroAbove_low (S.lowerC j) ⟨_, Finset.subset_univ _, he⟩]
      exact shared I F hroot hs.shared i
    · have he : ¬ I.right.scheme.grade (I.shared.g i) ≤ min j n := hg ▸ hd
      exact (CellScheme.zeroAbove_high (S.lowerP j) hd).trans
        (CellScheme.zeroAbove_high (S.lowerC j) he).symm
  have hl := (I.paste_respects hs.lawfulP.zeroAbove hs.lawfulC.zeroAbove hshared).toBelow (A, j)
  have he : (fun d : I.boundary.below (A, j) => S.profile (field I d.1)) =
      (fun d => I.paste u v d.1) := by
    funext d
    rw [field_read]
    rcases OrderedFaceBoundaryRows.covered I.leftScheme I.rightScheme I.shared R I.isPlan
        I.leftPlan_le I.rightPlan_le d.1 with ⟨c, hc⟩ | ⟨c, hc⟩
    · have hi := d.2.2
      change I.boundary.grade d.1 ≤ j at hi
      rw [← hc] at hi
      have hgrade := congrArg Prod.snd (I.leftFace.index c)
      change I.boundary.grade (I.leftFace.map c) = I.left.scheme.grade c at hgrade
      have hg : I.left.scheme.grade c ≤ min j n :=
        le_min (hgrade.symm ▸ hi) (gradeC_le c)
      rw [← hc]
      change I.paste S.u S.v (I.leftFace.map c) = I.paste u v (I.leftFace.map c)
      exact (I.paste_left S.u S.v c).trans
        ((CellScheme.zeroAbove_low (S.lowerP j) ⟨c, Finset.subset_univ _, hg⟩).symm.trans
          (I.paste_left u v c).symm)
    · have hi := d.2.2
      change I.boundary.grade d.1 ≤ j at hi
      rw [← hc] at hi
      have hgrade := congrArg Prod.snd (I.rightFace.index c)
      change I.boundary.grade (I.rightFace.map c) = I.right.scheme.grade c at hgrade
      have hg : I.right.scheme.grade c ≤ min j n :=
        le_min (hgrade.symm ▸ hi) (gradeC_le c)
      rw [← hc]
      change I.paste S.u S.v (I.rightFace.map c) = I.paste u v (I.rightFace.map c)
      exact (I.paste_right S.u S.v (shared I F hroot hs.shared) c).trans
        ((CellScheme.zeroAbove_low (S.lowerC j) ⟨c, Finset.subset_univ _, hg⟩).symm.trans
          (I.paste_right u v hshared c).symm)
  exact he ▸ hl

include hroot in
theorem anchor_lawful (j : ℕ) (a : F.Anchor j) :
    RespectsSemanticsBelow I.rows (A, j) (fun d => F.fields j a (field I d.1)) := by
  obtain ⟨S, hS, he⟩ := a.property.2
  have hv : (fun d : I.boundary.below (A, j) => F.fields j a (field I d.1)) =
      (fun d => S.profile (field I d.1)) := funext (fun d => (congrFun he _).symm)
  exact hv ▸ boundary_lawful_at I F hroot j S hS

end
end VaughtConjecture.Knight.LowOnlyOrderedSources

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.LowOnlyPaddedSuccessor
section _Consolidated_006

/-! # The first LOW successor on the unchanged padded base

The birth catalogue is the existing grade-one LOW catalogue. The new layer
has exactly one ceiling leaf per grade-two admitted canonical profile: the
weighted installer is specialized to an empty weighted-node type. The actual
predecessor sections, lawfulness, and agreement are constructed from the
ordered original boundary and downward normalization, not assumed.

This is one installed higher layer with consistent rows. Neither iteration
nor unrestricted bountifulness of the output is claimed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedSuccessor
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open SourcePrefixRows PairedSlotComparison
noncomputable section

section Anchors
variable {n K : ℕ} {P C : SemScheme n} (F : LowOnly.Family P C K)

/-- Downward normalization chooses an existing birth anchor; numerical source
values are not identified with that anchor's normalized values. -/
def baseAnchor (a : F.Anchor 2) : F.Anchor 1 := by
  refine ⟨PairedSlotEncoding.normalize 1 a.val, ?_⟩
  obtain ⟨S, hS, he⟩ := a.property.2
  have hp : ∀ d, S.profile d ≠ ⊤ := by rw [he]; exact a.property.1.2
  have h := (LowOnlyRecursiveCoverage.normalizedAnchor F (by decide : 1 ≤ 1)
    (by decide : 1 ≤ 2) hS hp).property
  change F.fields 1 (LowOnlyRecursiveCoverage.normalizedAnchor F
    (by decide : 1 ≤ 1) (by decide : 1 ≤ 2) hS hp) ∈ F.catalogue 1 at h
  rw [LowOnlyRecursiveCoverage.normalizedAnchor_fields] at h
  simpa only [he] using h

theorem baseAnchor_ranks (a : F.Anchor 2) (d : Field P C) :
    RelativeLadderLayer.ranks (F.fields 1) (baseAnchor F a) d =
      LadderScalarRendering.fieldRank (F.fields 2 a) d :=
  ReceivingCatalogueRanks.fieldRank_normalize 1 a.val a.property.1.2 d

end Anchors

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

def input : LadderWeightedSuccessor.Input
    (X := Field I.left I.right) (Q := F.Anchor 1) (U := F.Anchor 2) (V := Empty)
    I.boundary where
  sem := I.rows
  proper := proper I hB hC
  height := hA
  field := field I
  fields := F.fields 1
  birth := LowOnlyOrderedSources.anchor_lawful I F hroot 1
  anchor := baseAnchor F
  upper := F.fields 2
  rank_match := baseAnchor_ranks F
  incoming := LowOnlyOrderedSources.anchor_lawful I F hroot 2
  visible := LowOnlyRecursiveCharts.anchor_visible_one F (by decide)
  grid := RecursiveRungRendering.grid (Field I.left I.right) 2
  bot_mem := sourceGrid_bot _ _
  ceiling := RecursiveRungRendering.ceiling (Field I.left I.right) 2
  ceiling_mem := sourceGrid_endpoint le_rfl
  grid_bound _ hz := CanonicalFieldLayer.grid_bound _ _ hz
  grid_visible _ hz := sourceGrid_visible hz
  bounded := LowOnlyRecursiveCharts.anchor_bound F
  nodeField v := Empty.elim v
  node_visible _ v := Empty.elim v

abbrev carrier := (input I F hroot hA hB hC).carrier
abbrev rows := (input I F hroot hA hB hC).rows
abbrev source := (input I F hroot hA hB hC).source
abbrev old := (input I F hroot hA hB hC).old
abbrev leaf (a : F.Anchor 2) := (input I F hroot hA hB hC).added (a, none)
abbrev original (d : Cell I.boundary) := old I F hroot hA hB hC
  (RelativeLadderLayer.old I.boundary (by omega : 0 < A.card) d)

/-- The entire checked padded semantics is the literal predecessor. -/
theorem lower_rows_literal : (input I F hroot hA hB hC).lowerRows =
    RelativeLadderLayer.rows I.boundary I.rows (by omega : 0 < A.card)
      (field I) (F.fields 1) (proper I hB hC) := rfl

/-- Every new occurrence is a ceiling leaf, not a weighted node. -/
theorem cell_cases (d : Cell (carrier I F hroot hA hB hC)) :
    (∃ x, d = old I F hroot hA hB hC x) ∨
      ∃ a, d = leaf I F hroot hA hB hC a := by
  let J := input I F hroot hA hB hC
  obtain ⟨x, hx⟩ := (SourceLayerCarrier.enumeration J.lower
    (LadderWeightedSuccessor.Input.Node (U := F.Anchor 2) (V := Empty))
    2 (by decide) hA).surjective d
  change SourceLayerCarrier.toCell _ _ _ _ _ x = d at hx
  rcases x with x | ⟨a, v⟩
  · exact Or.inl ⟨x, hx.symm⟩
  · cases v with
    | none => exact Or.inr ⟨a, hx.symm⟩
    | some v => exact Empty.elim v

theorem leaf_index (a : F.Anchor 2) :
    (carrier I F hroot hA hB hC).cell (leaf I F hroot hA hB hC a) = (A, 2) :=
  SourceLayerCarrier.cell_toCell _ _ _ _ _ _

theorem original_index (d : Cell I.boundary) :
    (carrier I F hroot hA hB hC).cell (original I F hroot hA hB hC d) =
      I.boundary.cell d := by
  rw [SourceLayerCarrier.cell_toCell]
  exact RelativeLadderLayer.old_index _ _ d

theorem consistent : (rows I F hroot hA hB hC).IsConsistent :=
  (input I F hroot hA hB hC).consistent I.consistent

theorem source_lawful (a : F.Anchor 2) :
    RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2)
      (fun d => source I F hroot hA hB hC a d.1) :=
  (input I F hroot hA hB hC).source_lawful a

/-- Every retained rung, shadow, and proper original owner keeps its own row. -/
theorem inherited_row (c : Cell (input I F hroot hA hB hC).lower)
    (d : (input I F hroot hA hB hC).lower.below
      ((input I F hroot hA hB hC).lower.cell c)) :
    (rows I F hroot hA hB hC).E (old I F hroot hA hB hC c)
      (SeparatedSourceLayerCarrier.ownerEquiv (input I F hroot hA hB hC).lower
        (LadderWeightedSuccessor.Input.Node (U := F.Anchor 2) (V := Empty))
        2 (by decide) hA (input I F hroot hA hB hC).separation c d) =
      (input I F hroot hA hB hC).lowerRows.E c d :=
  (input I F hroot hA hB hC).inherited_row c d

theorem original_readback (a : F.Anchor 2) (d : Cell I.boundary) :
    source I F hroot hA hB hC a (original I F hroot hA hB hC d) =
      F.fields 2 a (field I d) :=
  (input I F hroot hA hB hC).source_original a d

theorem source_ceiling (a : F.Anchor 2) :
    source I F hroot hA hB hC a (leaf I F hroot hA hB hC a) =
      RecursiveRungRendering.ceiling (Field I.left I.right) 2 :=
  (input I F hroot hA hB hC).source_parent a

theorem source_prefix (a b : F.Anchor 2) {h : ExtOrd}
    (hh : h ∈ RecursiveRungRendering.grid (Field I.left I.right) 2)
    (hab : Agree (F.fields 2 a) (F.fields 2 b) h)
    (d : Cell (carrier I F hroot hA hB hC)) :
    min (source I F hroot hA hB hC a d) h = min (source I F hroot hA hB hC b d) h :=
  (input I F hroot hA hB hC).source_prefix_all a b hh hab d

theorem source_supported (a : F.Anchor 2) (d : Cell (carrier I F hroot hA hB hC)) :
    OrbitPrefixSupport.Supported 2
      (RecursiveRungRendering.grid (Field I.left I.right) 2 : Set ExtOrd)
      (F.fields 2 a) (source I F hroot hA hB hC a d) :=
  (input I F hroot hA hB hC).source_supported_all a d

theorem source_bound (a : F.Anchor 2) (d : Cell (carrier I F hroot hA hB hC)) :
    source I F hroot hA hB hC a d ≤
      RecursiveRungRendering.ceiling (Field I.left I.right) 2 :=
  (input I F hroot hA hB hC).source_bound_all a d

/-- Each new row is the full selected source, with no residual weight cap. -/
theorem leaf_row (a : F.Anchor 2)
    (d : (carrier I F hroot hA hB hC).below
      ((carrier I F hroot hA hB hC).cell (leaf I F hroot hA hB hC a))) :
    (rows I F hroot hA hB hC).E (leaf I F hroot hA hB hC a) d =
      source I F hroot hA hB hC a d.1 := by
  let J := input I F hroot hA hB hC
  have he := WeightedSourcePrefixLayer.row_new J.data J.weight J.weight_visible
    (J.controller (a, none)) d
  have hw : J.weight (J.controller (a, none)) = J.ceiling := by
    simp only [LadderWeightedSuccessor.Input.weight,
      LadderWeightedSuccessor.Input.member_controller,
      LadderWeightedSuccessor.Input.nodeWeight]
  exact he.trans ((congrArg (min (J.source a d.1)) hw).trans
    (min_eq_left (J.source_bound_all a d.1)))

theorem source_leaf (a b : F.Anchor 2) :
    source I F hroot hA hB hC a (leaf I F hroot hA hB hC b) =
      cut (RecursiveRungRendering.grid (Field I.left I.right) 2)
        (F.fields 2 a) (F.fields 2 b) := by
  let J := input I F hroot hA hB hC
  change WeightedSourcePrefixLayer.master J.data J.weight
    (J.controller (a, none)) (J.controller (b, none)).1 = _
  rw [WeightedSourcePrefixLayer.master_new]
  simp only [LadderWeightedSuccessor.Input.data,
    LadderWeightedSuccessor.Input.member_controller,
    LadderWeightedSuccessor.Input.weight, LadderWeightedSuccessor.Input.nodeWeight]
  exact min_eq_left (cut_le J.grid_bound _ _)

end
end VaughtConjecture.Knight.LowOnlyPaddedSuccessor

end

end _Consolidated_006
