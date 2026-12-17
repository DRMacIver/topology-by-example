/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer023
public import VaughtConjecture.Layer085

/-!
# `VaughtConjecture.Layer087`

DAG-level consolidated bundle of 5 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.ReceivingLadderLowerRows
section _Consolidated_001

/-! # Physical lower rows and extraction on the mixed receiving carrier

The inherited rows are retained on their entire actual domains. Each new
grade-one rung or shadow reads every present original field, the request,
and both eligible ladder copies using the explicit long-rung formula.
These are coded orderly rows, not a supplied lawfulness interface.

On any semantics installing these rows, an arbitrary lawful section of an
actual lower set restricts to the full ladder table. Thus the faithful scalar
chart and the long-rung zero implications apply to physical occurrences.
Upper rows, consistency of the complete scheme, and lifting are separate.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.ReceivingLadderCarrier

open Transform Value ExtOrd

variable {L : ℕ} {X Q U : Type*} [Fintype X] [Fintype Q] [Fintype U]
  (C : CellScheme (ι := Fin 2) Finset.univ) (hC : C.plan = privatePlan)

local notation "D" => scheme (L := L) (X := X) (Q := Q) (U := U) C hC
local notation "T" => SupportLadderRows.Point L X Q

/-- Literal old rows with no enlarged domain. -/
noncomputable def inheritedRow (sem : Semantics C) (c : Cell C)
    (d : (D).below ((D).cell (old C hC c))) : ExtOrd :=
  sem.E c (oldArg C hC c d)

theorem inheritedRow_old (sem : Semantics C) (c : Cell C) (d : C.below (C.cell c)) :
    inheritedRow (L := L) (X := X) (Q := Q) (U := U) C hC sem c
      (oldBelow C hC c d) = sem.E c d := by simp only [inheritedRow, oldArg_oldBelow]

theorem inheritedRow_orderly (sem : Semantics C) (c : Cell C) :
    IsOrderly (fun d : (D).below ((D).cell (old C hC c)) => (D).grade d.1)
      (inheritedRow C hC sem c) := by
  intro d
  dsimp only
  rw [← oldArg_grade C hC c d]
  exact sem.orderly c (oldArg C hC c d)

theorem inheritedRow_coded (sem : Semantics C) (hc : sem.IsCoded) (c : Cell C)
    (d : (D).below ((D).cell (old C hC c))) :
    IsCodedLabel ((D).grade (old C hC c)) (inheritedRow C hC sem c d) := by
  rw [show (D).grade (old C hC c) = C.grade c from
    congrArg Prod.snd (old_index C hC c)]
  exact hc c _

variable (field : Cell C → X) (request : X) (profile : Q → X → ℕ)

/-- A totalized index for row formulas. Upper occurrences never lie below
a grade-one owner, so their default zero is not a semantic constraint. -/
noncomputable def lowerIndex (a : Q) (d : Cell D) : ℕ :=
  match view C hC d with
  | .inl c => profile a (field c)
  | .inr .request => profile a request
  | .inr (.ladder _ v) => SupportLadderRows.index profile a v
  | .inr (.upper _ _ _) => 0
  | .inr .apex => 0

noncomputable def ladderRow (c : T) (d : Cell D) : ExtOrd :=
  SupportLadderRows.source (SupportLadderRows.ceiling profile c)
    (lowerIndex C hC field request profile (SupportLadderRows.parent c) d)

@[simp] theorem ladderRow_old (c : T) (d : Cell C) :
    ladderRow (U := U) C hC field request profile c (old C hC d) =
      SupportLadderRows.source (SupportLadderRows.ceiling profile c)
        (profile (SupportLadderRows.parent c) (field d)) := by
  simp only [ladderRow, lowerIndex, view_old]

@[simp] theorem ladderRow_request (c : T) :
    ladderRow (U := U) C hC field request profile c (added C hC .request) =
      SupportLadderRows.source (SupportLadderRows.ceiling profile c)
        (profile (SupportLadderRows.parent c) request) := by
  simp only [ladderRow, lowerIndex, view_added]

@[simp] theorem ladderRow_ladder (c v : T) (b : Bool) :
    ladderRow (U := U) C hC field request profile c (added C hC (.ladder b v)) =
      SupportLadderRows.row profile c v := by
  simp only [ladderRow, lowerIndex, view_added, SupportLadderRows.row]

theorem ladderRow_coded (c : T) (d : Cell D) :
    IsCodedLabel 1 (ladderRow C hC field request profile c d) :=
  SupportLadderRows.source_coded _ _

theorem ladderRow_orderly (b : Bool) (c : T) :
    IsOrderly (fun d : (D).below ((D).cell (added C hC (.ladder b c))) => (D).grade d.1)
      (fun d => ladderRow C hC field request profile c d.1) := by
  intro d
  dsimp only
  rw [below_ladder_grade C hC b c d]
  exact (SupportLadderRows.source_visible _ _).symm

/-- Every inherited field has an actual parent shadow with the same source,
for every serving owner, not just for a selected display. -/
theorem ladderRow_old_shadow (hb : ∀ a x, profile a x ≤ L) (c : T)
    (d : Cell C) (b : Bool) :
    ladderRow (U := U) C hC field request profile c (old C hC d) =
      ladderRow (U := U) C hC field request profile c
        (added C hC (.ladder b (SupportLadderRows.shadow (SupportLadderRows.parent c)
          (field d)))) := by
  rw [ladderRow_old, ladderRow_ladder]
  simp only [SupportLadderRows.row, SupportLadderRows.index, SupportLadderRows.shadow,
    SupportLadderRows.parent, SupportLadderRows.ceiling, FiniteProfileControllers.cut_refl]
  rw [min_eq_right (hb _ _)]

theorem ladderRow_request_shadow (hb : ∀ a x, profile a x ≤ L) (c : T) (b : Bool) :
    ladderRow (U := U) C hC field request profile c (added C hC .request) =
      ladderRow (U := U) C hC field request profile c
        (added C hC (.ladder b (SupportLadderRows.shadow (SupportLadderRows.parent c)
          request))) := by
  rw [ladderRow_request, ladderRow_ladder]
  simp only [SupportLadderRows.row, SupportLadderRows.index, SupportLadderRows.shadow,
    SupportLadderRows.parent, SupportLadderRows.ceiling, FiniteProfileControllers.cut_refl]
  rw [min_eq_right (hb _ _)]

/-- Prefix agreement reaches original fields and the request as well as
every separate rung/shadow occurrence at both scopes. -/
theorem lowerIndex_agreement (a a' : Q) (d : Cell D) :
    min (lowerIndex C hC field request profile a d)
        (FiniteProfileControllers.cut L (profile a) (profile a')) =
      min (lowerIndex C hC field request profile a' d)
        (FiniteProfileControllers.cut L (profile a) (profile a')) := by
  cases hv : view C hC d with
  | inl c =>
      simpa only [lowerIndex, hv] using
        FiniteProfileControllers.agree_cut L (profile a) (profile a') (field c)
  | inr x =>
      cases x with
      | request =>
          simpa only [lowerIndex, hv] using
            FiniteProfileControllers.agree_cut L (profile a) (profile a') request
      | ladder b v =>
          simpa only [lowerIndex, hv] using
            SupportLadderRows.index_agreement (profile := profile) a a' v
      | upper _ _ _ => simp only [lowerIndex, hv]
      | apex => simp only [lowerIndex, hv]

noncomputable def lowerImage (a : Q) (f : ℕ → ExtOrd) (d : Cell D) : ExtOrd :=
  f (lowerIndex C hC field request profile a d)

/-- Original-cap receipts for the complete lower vector, including unused
rungs, all shadows, both mixed copies, and original fields. Only capped
agreement is required below the rank cut. The zero defaults above grade one
are not claims about upper numerical labels. -/
theorem lowerImage_cap_agreement (a a' : Q) {k : ℕ}
    (hk : k ≤ FiniteProfileControllers.cut L (profile a) (profile a'))
    (f g : ℕ → ExtOrd) (hf : Monotone f) (hg : Monotone g) {γ : ExtOrd}
    (hγf : γ ≤ f k) (hγg : γ ≤ g k)
    (hfg : ∀ i, i < k → min (f i) γ = min (g i) γ) (d : Cell D) :
    min (lowerImage C hC field request profile a f d) γ =
      min (lowerImage C hC field request profile a' g d) γ := by
  have he := congrArg (fun z => min z k)
    (lowerIndex_agreement C hC field request profile a a' d)
  simp only [min_assoc, min_eq_right hk] at he
  change min (f (lowerIndex C hC field request profile a d)) γ =
    min (g (lowerIndex C hC field request profile a' d)) γ
  by_cases ha : lowerIndex C hC field request profile a d < k
  · have heq : lowerIndex C hC field request profile a' d =
        lowerIndex C hC field request profile a d := by omega
    rw [heq]
    exact hfg _ ha
  · have ha' : k ≤ lowerIndex C hC field request profile a d := by omega
    have hb' : k ≤ lowerIndex C hC field request profile a' d := by omega
    rw [min_eq_right (hγf.trans (hf ha')), min_eq_right (hγg.trans (hg hb'))]

/-- The exact installed-row equation; it imposes no assumption about lawful
sections, availability, lifting, or any upper source catalogue. -/
def HasLadderRows (sem : Semantics D) : Prop :=
  ∀ (b : Bool) (c : T) (d : (D).below ((D).cell (added C hC (.ladder b c)))),
    sem.E (added C hC (.ladder b c)) d = ladderRow C hC field request profile c d.1

variable {BJ : Finset (Fin 3) × ℕ} (b : Bool) (hb : GradedLe (scope b, 1) BJ)

/-- Include every rung and shadow at a present mixed index. -/
noncomputable def tableAt (v : T) : (D).below BJ :=
  ⟨added C hC (.ladder b v), by rw [added_index]; exact hb⟩

/-- Arbitrary target-local lawful inputs recover the faithful table law.
No whole ambient extension or normalization assumption is used. -/
theorem lawful_tableBelow (sem : Semantics D) (hrows : HasLadderRows C hC field request profile sem)
    (p : (D).below BJ → ExtOrd) (hp : RespectsSemanticsBelow sem BJ p) :
    SupportLadderRows.Lawful profile (fun v => p (tableAt C hC b hb v)) := by
  constructor
  · intro v
    have hv := hp.orderly (tableAt C hC b hb v)
    dsimp only at hv
    rw [show (D).grade (tableAt C hC b hb v).1 = 1 from ladder_grade C hC b v] at hv
    exact hv.symm
  · intro c
    have ht := (hp.locality (tableAt C hC b hb c)).reindex (ladderBelow C hC b c)
    dsimp only [HasLadderRows] at hrows
    have hr : sem.E (tableAt C hC b hb c).1 ∘ ladderBelow C hC b c =
        SupportLadderRows.row profile c := by
      funext v
      exact (hrows b c (ladderBelow C hC b c v)).trans
        (ladderRow_ladder C hC field request profile c v b)
    rw [hr] at ht
    simpa only [Function.comp_def, ladderBelow, tableAt, CellScheme.below.incl,
      ladder_grade] using ht

/-- Recover a maximal serving leaf and its scalar chart from all actual
rung and shadow values, at either mixed scope. -/
theorem exists_shapeBelow [Nonempty Q] (hL : 0 < L) (hbound : ∀ a x, profile a x ≤ L)
    (sem : Semantics D) (hrows : HasLadderRows C hC field request profile sem)
    (p : (D).below BJ → ExtOrd) (hp : RespectsSemanticsBelow sem BJ p) :
    ∃ a f, Monotone f ∧ f 0 = ⊥ ∧ (∀ i, SelfVis 1 (f i)) ∧
      ∀ v, p (tableAt C hC b hb v) = SupportLadderRows.image profile a f v :=
  (lawful_tableBelow C hC field request profile b hb sem hrows p hp).exists_shape hbound hL

/-- Physical long rungs prohibit partial erasure even at unused ranks. -/
theorem predecessor_botBelow (sem : Semantics D)
    (hrows : HasLadderRows C hC field request profile sem)
    (p : (D).below BJ → ExtOrd) (hp : RespectsSemanticsBelow sem BJ p)
    (a : Q) {i : ℕ} (hi : 0 < i) (hiL : i < L)
    (hz : p (tableAt C hC b hb (SupportLadderRows.rung a ⟨i - 1, by omega⟩)) = ⊥) :
    p (tableAt C hC b hb (SupportLadderRows.rung a ⟨i, hiL⟩)) = ⊥ :=
  (lawful_tableBelow C hC field request profile b hb sem hrows p hp).predecessor_bot a hi hiL hz

/-- A present inherited field and its actual parent shadow have the same
reading below this owner's cap in every lawful local section. This is derived
from that owner's faithful witness, not from a decoded maximum. -/
theorem old_shadow_receiptBelow (hbound : ∀ a x, profile a x ≤ L)
    (sem : Semantics D) (hrows : HasLadderRows C hC field request profile sem)
    (p : (D).below BJ → ExtOrd) (hp : RespectsSemanticsBelow sem BJ p)
    (c : T) (d : Cell C)
    (hd : GradedLe ((D).cell (old C hC d)) ((D).cell (added C hC (.ladder b c)))) :
    min (p ⟨old C hC d, hd.trans (tableAt C hC b hb c).2⟩)
        (p (tableAt C hC b hb c)) =
      min (p (tableAt C hC b hb
        (SupportLadderRows.shadow (SupportLadderRows.parent c) (field d))))
        (p (tableAt C hC b hb c)) := by
  let x : (D).below ((D).cell (added C hC (.ladder b c))) := ⟨old C hC d, hd⟩
  let y := ladderBelow (U := U) C hC b c
    (SupportLadderRows.shadow (SupportLadderRows.parent c) (field d))
  have he : sem.E (added C hC (.ladder b c)) x =
      sem.E (added C hC (.ladder b c)) y :=
    (hrows b c x).trans ((ladderRow_old_shadow C hC field request profile hbound c d b).trans
      (hrows b c y).symm)
  obtain ⟨g, σ, _, _, _, _, _, hr⟩ := hp.locality (tableAt C hC b hb c)
  have hx := hr x
  have hy := hr y
  change min (p _) (p _) = min (σ (sem.E _ x)) (g ((D).grade x.1)) at hx
  change min (p _) (p _) = min (σ (sem.E _ y)) (g ((D).grade y.1)) at hy
  rw [below_ladder_grade C hC b c x, he] at hx
  rw [below_ladder_grade C hC b c y] at hy
  exact hx.trans hy.symm

end VaughtConjecture.Knight.ReceivingLadderCarrier

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.LadderScalarRendering
section _Consolidated_002

/-! # Ceiling-filled scalar rendering for the support ladder

The distinct positive field values determine their ranks and all occupied
rung values. Every unused positive rung reads the supplied ceiling. The
common rank cut is constructed from the values strictly below the external
cap; it is not an extra receipt assumed of the physical source.

This is the grade-one base of new16's renderer. It does not construct the
higher semantic rows or claim bountifulness of a receiving scheme.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.LadderScalarRendering

open Transform Value ExtOrd
noncomputable section

open Classical in
/-- One-based rank on a finite set of positive values. -/
def rank (S : Finset ExtOrd) (x : ExtOrd) : ℕ := (S.filter (· ≤ x)).card

open Classical in
/-- The occupied initial segment followed by the constant ceiling tail. -/
def level (S : Finset ExtOrd) (C : ExtOrd) (i : ℕ) : ExtOrd :=
  if S.card < i then C else (S.filter (fun x => rank S x ≤ i)).sup id

theorem rank_le_card (S : Finset ExtOrd) (x : ExtOrd) : rank S x ≤ S.card := by
  classical
  exact Finset.card_le_card (Finset.filter_subset _ _)

theorem rank_mono (S : Finset ExtOrd) : Monotone (rank S) := by
  classical
  intro x y hxy
  apply Finset.card_le_card
  intro z hz
  exact Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hz).1,
    (Finset.mem_filter.mp hz).2.trans hxy⟩

theorem rank_strict {S : Finset ExtOrd} {x y : ExtOrd} (hy : y ∈ S) (hxy : x < y) :
    rank S x < rank S y := by
  classical
  apply Finset.card_lt_card
  apply Finset.ssubset_iff_subset_ne.mpr
  refine ⟨?_, ?_⟩
  · intro z hz
    exact Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hz).1,
      (Finset.mem_filter.mp hz).2.trans hxy.le⟩
  · intro he
    have hm : y ∈ S.filter (· ≤ y) := Finset.mem_filter.mpr ⟨hy, le_rfl⟩
    rw [← he] at hm
    exact (not_le_of_gt hxy) (Finset.mem_filter.mp hm).2

theorem rank_pos {S : Finset ExtOrd} {x : ExtOrd} (hx : x ∈ S) : 0 < rank S x := by
  classical
  exact Finset.card_pos.mpr ⟨x, Finset.mem_filter.mpr ⟨hx, le_rfl⟩⟩

theorem rank_bot {S : Finset ExtOrd} (hS : ⊥ ∉ S) : rank S ⊥ = 0 := by
  classical
  apply Finset.card_eq_zero.mpr
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨hxS, hx⟩ := Finset.mem_filter.mp hx
  exact hS ((le_bot_iff.mp hx) ▸ hxS)

theorem level_zero (S : Finset ExtOrd) (C : ExtOrd) : level S C 0 = ⊥ := by
  classical
  rw [level, ite_eq_right (by omega)]
  have he : S.filter (fun x => rank S x ≤ 0) = ∅ := by
    apply Finset.eq_empty_iff_forall_notMem.mpr
    intro x hx
    have hp := rank_pos (Finset.mem_filter.mp hx).1
    have := (Finset.mem_filter.mp hx).2
    omega
  rw [he, Finset.sup_empty]

theorem level_rank {S : Finset ExtOrd} {x : ExtOrd} (hx : x ∈ S) (C : ExtOrd) :
    level S C (rank S x) = x := by
  classical
  rw [level, ite_eq_right (not_lt.mpr (rank_le_card S x))]
  apply le_antisymm
  · apply Finset.sup_le
    intro y hy
    by_contra hn
    have hs := rank_strict (Finset.mem_filter.mp hy).1 (not_le.mp hn)
    exact not_le_of_gt hs (Finset.mem_filter.mp hy).2
  · exact Finset.le_sup (f := id) (Finset.mem_filter.mpr ⟨hx, le_rfl⟩)

theorem level_le {S : Finset ExtOrd} {C : ExtOrd} (hC : ∀ x ∈ S, x ≤ C) (i : ℕ) :
    level S C i ≤ C := by
  classical
  unfold level
  split_ifs
  · exact le_rfl
  · exact Finset.sup_le (fun x hx => hC x (Finset.mem_filter.mp hx).1)

theorem level_mono {S : Finset ExtOrd} {C : ExtOrd} (hC : ∀ x ∈ S, x ≤ C) :
    Monotone (level S C) := by
  classical
  intro i k hik
  by_cases hk : S.card < k
  · rw [show level S C k = C from ite_eq_left hk]
    exact level_le hC i
  · have hi : ¬S.card < i := by omega
    rw [level, ite_eq_right hi, level, ite_eq_right hk]
    apply Finset.sup_le
    intro x hx
    exact Finset.le_sup (f := id) (Finset.mem_filter.mpr
      ⟨(Finset.mem_filter.mp hx).1, (Finset.mem_filter.mp hx).2.trans hik⟩)

theorem level_supported (S : Finset ExtOrd) (C : ExtOrd) (i : ℕ) :
    level S C i = ⊥ ∨ level S C i ∈ S ∨ level S C i = C := by
  classical
  unfold level
  split_ifs
  · exact Or.inr (Or.inr rfl)
  · by_cases hn : (S.filter (fun x => rank S x ≤ i)).Nonempty
    · obtain ⟨x, hx, he⟩ := Finset.sup_mem_of_nonempty (f := id) hn
      exact Or.inr (Or.inl (he ▸ (Finset.mem_filter.mp hx).1))
    · rw [Finset.not_nonempty_iff_eq_empty.mp hn, Finset.sup_empty]
      exact Or.inl rfl

theorem rank_min' {S : Finset ExtOrd} (hS : S.Nonempty) : rank S (S.min' hS) = 1 := by
  classical
  have he : S.filter (· ≤ S.min' hS) = {S.min' hS} := by
    ext x
    constructor
    · intro hx
      exact Finset.mem_singleton.mpr (le_antisymm (Finset.mem_filter.mp hx).2
        (Finset.min'_le S x (Finset.mem_filter.mp hx).1))
    · intro hx
      rw [Finset.mem_singleton.mp hx]
      exact Finset.mem_filter.mpr ⟨Finset.min'_mem S hS, le_rfl⟩
  rw [rank, he, Finset.card_singleton]

theorem level_pos {S : Finset ExtOrd} {C : ExtOrd} (hS : ⊥ ∉ S)
    (hC : ∀ x ∈ S, x ≤ C) (hpos : C ≠ ⊥) {i : ℕ} (hi : 0 < i) :
    level S C i ≠ ⊥ := by
  classical
  by_cases hn : S.Nonempty
  · have hm := Finset.min'_mem S hn
    have hle : S.min' hn ≤ level S C i := by
      rw [← level_rank hm C, rank_min' hn]
      exact level_mono hC hi
    intro hz
    exact hS ((le_bot_iff.mp (hle.trans_eq hz)) ▸ hm)
  · rw [Finset.not_nonempty_iff_eq_empty.mp hn, level, Finset.card_empty, ite_eq_left hi]
    exact hpos

open Classical in
/-- One more than the number of occupied values strictly below a cap. -/
def next (S : Finset ExtOrd) (h : ExtOrd) : ℕ := (S.filter (· < h)).card + 1

theorem next_le (S : Finset ExtOrd) (h : ExtOrd) : next S h ≤ S.card + 1 := by
  classical
  exact Nat.add_le_add_right (Finset.card_le_card (Finset.filter_subset _ _)) 1

theorem rank_lt_next {S : Finset ExtOrd} {x h : ExtOrd} (hx : x ∈ S) :
    rank S x < next S h ↔ x < h := by
  classical
  constructor
  · intro hr
    by_contra hn
    have hsub : S.filter (· < h) ⊂ S.filter (· ≤ x) := by
      apply Finset.ssubset_iff_subset_ne.mpr
      refine ⟨?_, ?_⟩
      · intro y hy
        exact Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hy).1,
          (Finset.mem_filter.mp hy).2.le.trans (not_lt.mp hn)⟩
      · intro he
        have hm : x ∈ S.filter (· ≤ x) := Finset.mem_filter.mpr ⟨hx, le_rfl⟩
        rw [← he] at hm
        exact hn (Finset.mem_filter.mp hm).2
    have hc := Finset.card_lt_card hsub
    dsimp only [rank, next] at hr
    omega
  · intro hxh
    have hc : (S.filter (· ≤ x)).card ≤ (S.filter (· < h)).card := by
      apply Finset.card_le_card
      intro y hy
      exact Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hy).1,
        (Finset.mem_filter.mp hy).2.trans_lt hxh⟩
    exact Nat.lt_succ_of_le hc

theorem rank_congr_below {S T : Finset ExtOrd} {h x : ExtOrd}
    (hst : ∀ y, y < h → (y ∈ S ↔ y ∈ T)) (hx : x < h) : rank S x = rank T x := by
  classical
  unfold rank
  congr 1
  ext y
  simp only [Finset.mem_filter]
  exact and_congr_left (fun hy => hst y (hy.trans_lt hx))

open Classical in
theorem below_eq {S T : Finset ExtOrd} {h : ExtOrd}
    (hst : ∀ y, y < h → (y ∈ S ↔ y ∈ T)) : S.filter (· < h) = T.filter (· < h) := by
  ext y
  simp only [Finset.mem_filter]
  exact and_congr_left (hst y)

theorem level_agree_below {S T : Finset ExtOrd} {C h : ExtOrd}
    (hst : ∀ y, y < h → (y ∈ S ↔ y ∈ T)) {i : ℕ} (hi : i < next S h) :
    level S C i = level T C i := by
  classical
  have he := below_eq hst
  have hn : next S h = next T h := congrArg (fun s : Finset ExtOrd => s.card + 1) he
  have hiS : ¬S.card < i := by have := next_le S h; omega
  have hiT : ¬T.card < i := by have := next_le T h; omega
  rw [level, ite_eq_right hiS, level, ite_eq_right hiT]
  congr 1
  ext x
  constructor
  · intro hx
    obtain ⟨hxS, hr⟩ := Finset.mem_filter.mp hx
    have hxh := (rank_lt_next hxS).mp (hr.trans_lt hi)
    exact Finset.mem_filter.mpr ⟨(hst x hxh).mp hxS,
      (rank_congr_below hst hxh) ▸ hr⟩
  · intro hx
    obtain ⟨hxT, hr⟩ := Finset.mem_filter.mp hx
    have hxh := (rank_lt_next hxT).mp (hr.trans_lt (hn ▸ hi))
    exact Finset.mem_filter.mpr ⟨(hst x hxh).mpr hxT,
      (rank_congr_below hst hxh).symm ▸ hr⟩

theorem level_reaches (S : Finset ExtOrd) {C h : ExtOrd} (hh : h ≤ C) :
    h ≤ level S C (next S h) := by
  classical
  by_cases hc : S.card < next S h
  · rw [level, ite_eq_left hc]
    exact hh
  · have hn : (S.filter (h ≤ ·)).Nonempty := by
      by_contra hn
      have he : S.filter (· < h) = S := by
        apply Finset.filter_eq_self.mpr
        intro x hx
        by_contra hnx
        exact hn ⟨x, Finset.mem_filter.mpr ⟨hx, not_lt.mp hnx⟩⟩
      apply hc
      simp only [next, he]
      omega
    let x := (S.filter (h ≤ ·)).min' hn
    have hxm := Finset.min'_mem (S.filter (h ≤ ·)) hn
    have hxS : x ∈ S := (Finset.mem_filter.mp hxm).1
    have hxh : h ≤ x := (Finset.mem_filter.mp hxm).2
    have he : S.filter (· ≤ x) = insert x (S.filter (· < h)) := by
      ext y
      constructor
      · intro hy
        obtain ⟨hyS, hyx⟩ := Finset.mem_filter.mp hy
        by_cases hyh : y < h
        · exact Finset.mem_insert_of_mem (Finset.mem_filter.mpr ⟨hyS, hyh⟩)
        · exact Finset.mem_insert.mpr (Or.inl (le_antisymm hyx
            (Finset.min'_le _ y (Finset.mem_filter.mpr ⟨hyS, not_lt.mp hyh⟩))))
      · intro hy
        rcases Finset.mem_insert.mp hy with rfl | hy
        · exact Finset.mem_filter.mpr ⟨hxS, le_rfl⟩
        · exact Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hy).1,
            (Finset.mem_filter.mp hy).2.le.trans hxh⟩
    have hr : rank S x = next S h := by
      rw [rank, he, Finset.card_insert_of_notMem]
      · rfl
      · intro hx
        exact (not_lt_of_ge hxh) (Finset.mem_filter.mp hx).2
    rw [← hr, level_rank hxS]
    exact hxh

variable {X : Type*} [Fintype X]

open Classical in
def values (p : X → ExtOrd) : Finset ExtOrd := (Finset.univ.image p).erase ⊥

theorem mem_values {p : X → ExtOrd} {x : ExtOrd} :
    x ∈ values p ↔ x ≠ ⊥ ∧ ∃ d, p d = x := by
  classical
  simp only [values, Finset.mem_erase, Finset.mem_image, Finset.mem_univ, true_and]

theorem bot_not_values (p : X → ExtOrd) : ⊥ ∉ values p := by
  rw [mem_values]
  simp only [ne_eq, not_true_eq_false, false_and, not_false_eq_true]

theorem values_card_le (p : X → ExtOrd) : (values p).card ≤ Fintype.card X := by
  classical
  exact (Finset.card_le_card (Finset.erase_subset _ _)).trans
    ((Finset.card_image_le).trans_eq (Finset.card_univ))

def fieldRank (p : X → ExtOrd) (d : X) : ℕ := rank (values p) (p d)

theorem fieldRank_le (p : X → ExtOrd) (d : X) : fieldRank p d ≤ Fintype.card X :=
  (rank_le_card _ _).trans (values_card_le p)

theorem field_readback (p : X → ExtOrd) (C : ExtOrd) (d : X) :
    level (values p) C (fieldRank p d) = p d := by
  by_cases hz : p d = ⊥
  · simp only [fieldRank, hz, rank_bot (bot_not_values p), level_zero]
  · exact level_rank (mem_values.mpr ⟨hz, d, rfl⟩) C

theorem values_bound {p : X → ExtOrd} {C : ExtOrd} (hC : ∀ d, p d ≤ C) :
    ∀ x ∈ values p, x ≤ C := by
  intro x hx
  obtain ⟨_, d, rfl⟩ := mem_values.mp hx
  exact hC d

theorem level_visible {p : X → ExtOrd} {C : ExtOrd} (hp : ∀ d, SelfVis 1 (p d))
    (hC : SelfVis 1 C) (i : ℕ) : SelfVis 1 (level (values p) C i) := by
  rcases level_supported (values p) C i with hz | hv | hc
  · rw [hz]; exact selfVis_bot 1
  · obtain ⟨_, d, hd⟩ := mem_values.mp hv
    rw [← hd]; exact hp d
  · rw [hc]; exact hC

private theorem eq_of_capped_lt {x y h : ExtOrd} (he : min x h = min y h) (hx : x < h) :
    x = y := by
  rw [min_eq_left hx.le] at he
  by_cases hy : y ≤ h
  · simpa only [min_eq_left hy] using he
  · rw [min_eq_right (not_le.mp hy).le] at he
    exact (ne_of_lt hx he).elim

theorem values_agree_below {p q : X → ExtOrd} {h : ExtOrd}
    (hag : ∀ d, min (p d) h = min (q d) h) :
    ∀ x, x < h → (x ∈ values p ↔ x ∈ values q) := by
  intro x hx
  rw [mem_values, mem_values]
  constructor
  · rintro ⟨hz, d, hd⟩
    refine ⟨hz, d, ?_⟩
    exact (eq_of_capped_lt (hag d) (hd ▸ hx)).symm.trans hd
  · rintro ⟨hz, d, hd⟩
    refine ⟨hz, d, ?_⟩
    exact (eq_of_capped_lt (hag d).symm (hd ▸ hx)).symm.trans hd

/-- Capped scalar agreement constructs the common rank prefix. -/
theorem fieldRank_agreement {p q : X → ExtOrd} {h : ExtOrd} (hh : ⊥ < h)
    (hag : ∀ d, min (p d) h = min (q d) h) :
    FiniteProfileControllers.Agree (fieldRank p) (fieldRank q) (next (values p) h) := by
  have hs := values_agree_below hag
  have hn : next (values p) h = next (values q) h :=
    congrArg (fun s : Finset ExtOrd => s.card + 1) (below_eq hs)
  intro d
  by_cases hd : p d < h
  · have he := eq_of_capped_lt (hag d) hd
    exact congrArg (fun n => min n (next (values p) h))
      ((rank_congr_below hs hd).trans (congrArg (rank (values q)) he))
  · have hph : h ≤ p d := not_lt.mp hd
    have hqh : h ≤ q d := by
      have he := hag d
      rw [min_eq_right hph] at he
      exact he.le.trans (min_le_left _ _)
    have hpv : p d ∈ values p := mem_values.mpr ⟨ne_of_gt (hh.trans_le hph), d, rfl⟩
    have hqv : q d ∈ values q := mem_values.mpr ⟨ne_of_gt (hh.trans_le hqh), d, rfl⟩
    have hpr : next (values p) h ≤ fieldRank p d :=
      not_lt.mp (fun hr => hd ((rank_lt_next hpv).mp hr))
    have hqr : next (values p) h ≤ fieldRank q d := by
      rw [hn]
      exact not_lt.mp (fun hr => (not_lt_of_ge hqh) ((rank_lt_next hqv).mp hr))
    rw [min_eq_right hpr, min_eq_right hqr]

/-- Both ladders reach the cap at a constructed common rank and agree
literally at all preceding rungs. No rank-cut hypothesis is supplied. -/
theorem common_rank_cut {p q : X → ExtOrd} {C h : ExtOrd}
    (hh : ⊥ < h) (hC : h ≤ C) (hag : ∀ d, min (p d) h = min (q d) h) :
    ∃ k, 0 < k ∧ k ≤ Fintype.card X + 1 ∧
      FiniteProfileControllers.Agree (fieldRank p) (fieldRank q) k ∧
      h ≤ level (values p) C k ∧ h ≤ level (values q) C k ∧
      ∀ i, i < k → level (values p) C i = level (values q) C i := by
  have hs := values_agree_below hag
  have hn : next (values p) h = next (values q) h :=
    congrArg (fun s : Finset ExtOrd => s.card + 1) (below_eq hs)
  refine ⟨next (values p) h, by unfold next; omega,
    (next_le _ _).trans (Nat.add_le_add_right (values_card_le p) 1),
    fieldRank_agreement hh hag, level_reaches _ hC, ?_, ?_⟩
  · rw [hn]
    exact level_reaches _ hC
  · exact fun _ hi => level_agree_below hs hi

variable {L : ℕ} {Q : Type*} [Finite Q] (profile : Q → X → ℕ)

/-- A selected table section. The anchor's ranks will be identified with
the ranks of the scalar input in the readback and prefix theorems. -/
def render (a : Q) (p : X → ExtOrd) (C : ExtOrd) :
    SupportLadderRows.Point L X Q → ExtOrd :=
  SupportLadderRows.image profile a (level (values p) C)

theorem render_lawful (a : Q) {p : X → ExtOrd} {C : ExtOrd}
    (hp : ∀ d, SelfVis 1 (p d)) (hvis : SelfVis 1 C) (hC : ∀ d, p d ≤ C) :
    SupportLadderRows.Lawful profile (render (L := L) profile a p C) := by
  have hb := values_bound hC
  by_cases hz : C = ⊥
  · have he : render (L := L) profile a p C = fun _ => ⊥ := by
      funext v
      exact le_bot_iff.mp ((level_le hb _).trans_eq hz)
    rw [he]
    exact ⟨fun _ => selfVis_bot _, fun _ => by
      simp only [min_self]
      exact TransformsTo.to_bot _⟩
  · exact SupportLadderRows.image_lawful a _ (level_mono hb) (level_zero _ _)
      (level_visible hp hvis) (fun _ hi _ => level_pos (bot_not_values p) hb hz hi)

omit [Finite Q] in
/-- Scalar prefixes determine every physical rung and shadow cap, even
when the profiles reorder or split ties above the cap. -/
theorem render_cap_agreement {a b : Q} {p q : X → ExtOrd} {C h : ExtOrd}
    (hL : Fintype.card X + 1 ≤ L)
    (ha : ∀ d, profile a d = fieldRank p d) (hb : ∀ d, profile b d = fieldRank q d)
    (hp : ∀ d, p d ≤ C) (hq : ∀ d, q d ≤ C) (hC : h ≤ C)
    (hag : ∀ d, min (p d) h = min (q d) h) (v : SupportLadderRows.Point L X Q) :
    min (render profile a p C v) h = min (render profile b q C v) h := by
  by_cases hz : h = ⊥
  · simp only [hz, min_eq_right bot_le]
  · obtain ⟨k, _, hk, hr, hkp, hkq, he⟩ := common_rank_cut (bot_lt_iff_ne_bot.mpr hz) hC hag
    have hcut : k ≤ FiniteProfileControllers.cut L (profile a) (profile b) := by
      apply FiniteProfileControllers.le_cut (hk.trans hL)
      intro d
      rw [ha d, hb d]
      exact hr d
    exact SupportLadderRows.cap_agreement a b hcut (level (values p) C) (level (values q) C)
      (level_mono (values_bound hp)) (level_mono (values_bound hq)) hkp hkq
      (fun i hi => congrArg (fun x => min x h) (he i hi)) v

end
end VaughtConjecture.Knight.LadderScalarRendering

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.ReceivingLadderExtraction
section _Consolidated_003

/-! # Whole lower-coordinate extraction from actual receiving sections

Availability at a mixed grade-one index chooses an actual rung or shadow.
Its parent dominates it, and a maximal parent leaf therefore dominates every
present original field, the request and both eligible ladder copies. The
faithful witness of that leaf recovers all those coordinates simultaneously.

This is an arbitrary target-local input theorem conditional only on the
literal lower-row formula. No selected-display coverage, normalized ambient,
or extension of the ambient to the whole scheme is assumed. Upper rows and
the lawfulness of a newly constructed output remain separate obligations.

Ported unchanged from the reviewer's branch `rounded-meet-extension` at `78e0bf8` (the mixed
receiving candidate, its recognition, readouts, caps, constructed localities and availability;
V-C discharges the private-projection premise of `mixed_lift_of_private`).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.ReceivingLadderCarrier

open Transform Value ExtOrd

variable {L : ℕ} {X Q U : Type*} [Fintype X] [Fintype Q] [Fintype U]
  (C : CellScheme (ι := Fin 2) Finset.univ) (hC : C.plan = privatePlan)
  (field : Cell C → X) (request : X) (profile : Q → X → ℕ)

local notation "D" => scheme (L := L) (X := X) (Q := Q) (U := U) C hC
local notation "T" => SupportLadderRows.Point L X Q

/-- A single actual serving leaf reads the complete physical lower vector,
not merely the named fields or the maximum of the shadows. -/
theorem exists_lowerShapeBelow [Nonempty Q] (hL : 0 < L)
    (hbound : ∀ a x, profile a x ≤ L)
    {BJ : Finset (Fin 3) × ℕ} (b : Bool) (hb : GradedLe (scope b, 1) BJ)
    (sem : Semantics D) (hrows : HasLadderRows C hC field request profile sem)
    (p : (D).below BJ → ExtOrd) (hp : RespectsSemanticsBelow sem BJ p) :
    ∃ a f, Monotone f ∧ f 0 = ⊥ ∧ (∀ i, SelfVis 1 (f i)) ∧
      ∀ d : (D).below (scope b, 1),
        p ⟨d.1, d.2.trans hb⟩ = lowerImage C hC field request profile a f d.1 := by
  let q : T → ExtOrd := fun v => p (tableAt C hC b hb v)
  have hq : SupportLadderRows.Lawful profile q :=
    lawful_tableBelow C hC field request profile b hb sem hrows p hp
  obtain ⟨a, ha⟩ := Finite.exists_max (fun a : Q => q (SupportLadderRows.leaf hL a))
  let owner := tableAt (X := X) (U := U) C hC b hb (SupportLadderRows.leaf hL a)
  have htable (v : T) : q v ≤ p owner :=
    (hq.le_parent hbound hL v).trans (ha (SupportLadderRows.parent v))
  have hdom (d : (D).below ((D).cell owner.1)) :
      p (CellScheme.below.incl owner d) ≤ p owner := by
    have hg : (D).grade d.1 = (D).grade owner.1 := by
      exact (below_ladder_grade C hC b (SupportLadderRows.leaf hL a) d).trans
        (ladder_grade C hC b (SupportLadderRows.leaf hL a)).symm
    obtain ⟨e, he, hde⟩ := hp.availability (CellScheme.below.incl owner d) owner d.2.1 hg
    have hei : (D).cell e.1 = (scope b, 1) := he.trans (added_index C hC _)
    obtain ⟨v, hv⟩ := at_ladder_index C hC b e.1 hei
    have hev : e = tableAt C hC b hb v := Subtype.ext hv
    rw [hev] at hde
    exact hde.trans (htable v)
  obtain ⟨g, σ, _, hg, h0, hm, h5, hr⟩ := hp.locality owner
  let f : ℕ → ExtOrd := fun i => min (σ (SupportLadderRows.source L i)) (g 1)
  refine ⟨a, f, fun _ _ h => min_le_min_right _ (hm (SupportLadderRows.source_mono L h)),
    ?_, ?_, ?_⟩
  · simp only [f, SupportLadderRows.source_zero, h0, min_bot_left]
  · intro i
    change SelfVis 1 (min (σ (SupportLadderRows.source L i)) (g 1))
    by_cases hi : σ (SupportLadderRows.source L i) ≤ g 1
    · rw [min_eq_left hi]
      have he := h5 (SupportLadderRows.source L i) 1 hi 1 le_rfl
      rw [SupportLadderRows.source_visible L i] at he
      exact he.symm
    · rw [min_eq_right (not_le.mp hi).le]
      exact (hg 1).symm
  · intro d
    let x : (D).below ((D).cell owner.1) :=
      ⟨d.1, by change GradedLe ((D).cell d.1) ((D).cell (added C hC _))
               rw [added_index]; exact d.2⟩
    have hx := hr x
    dsimp only at hx
    rw [min_eq_left (hdom x)] at hx
    change p (CellScheme.below.incl owner x) =
      min (σ (sem.E owner.1 x)) (g ((D).grade x.1)) at hx
    have hrw : sem.E owner.1 x =
        ladderRow C hC field request profile (SupportLadderRows.leaf hL a) x.1 :=
      hrows b (SupportLadderRows.leaf hL a) x
    rw [below_ladder_grade C hC b (SupportLadderRows.leaf hL a) x, hrw] at hx
    rw [ladderRow, SupportLadderRows.ceiling_leaf] at hx
    exact hx

end VaughtConjecture.Knight.ReceivingLadderCarrier

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.ReceivingLadderBaseCut
section _Consolidated_004

/-! # The active grade-one cut on the installed long ladder

An arbitrary lawful lower ambient supplies a faithful whole-coordinate chart.
An active original coordinate puts the first reaching rank strictly below the
spare tip. Thus every reading below the cut is short, although the complete
leaf row is not. No canonical-ambient or selected-display hypothesis is used.

This is the low/high receipt part of the grade-one base, not its replacement
anchor construction or a scope-raising lifting theorem.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingLadderBaseCut
open Transform Value ExtOrd ReceivingLadderCarrier SharpWitnessComposition
noncomputable section

variable {L : ℕ} {X Q U : Type*} [Fintype X] [Fintype Q] [Fintype U]
  (C : CellScheme (ι := Fin 2) Finset.univ) (hC : C.plan = privatePlan)
  (field : Cell C → X) (request : X) (profile : Q → X → ℕ)

local notation "D" => scheme (L := L) (X := X) (Q := Q) (U := U) C hC
local notation "idx" => lowerIndex (L := L) (U := U) C hC field request profile
local notation "src" => fun a d => SupportLadderRows.source L (idx a d)

theorem index_bound (hbound : ∀ a x, profile a x ≤ L) (a : Q) (d : Cell D) :
    idx a d ≤ L := by
  cases hv : view C hC d with
  | inl c => simpa only [lowerIndex, hv] using hbound a (field c)
  | inr z =>
    cases z with
    | request => simpa only [lowerIndex, hv] using hbound a request
    | ladder b v =>
      simpa only [lowerIndex, hv] using SupportLadderRows.index_le (profile := profile) a v
    | upper b a node => simp only [lowerIndex, hv, Nat.zero_le]
    | apex => simp only [lowerIndex, hv, Nat.zero_le]

/-- Availability and actual leaf locality give an exact, bounded faithful
chart on the whole lower domain, including unused rungs and both copies. -/
theorem exists_chart [Nonempty Q] (hL : 0 < L) (hbound : ∀ a x, profile a x ≤ L)
    (b : Bool) (sem : Semantics D)
    (hrows : HasLadderRows C hC field request profile sem)
    {q : (D).below (scope b, 1) → ExtOrd}
    (hq : RespectsSemanticsBelow sem (scope b, 1) q) :
    ∃ a σ, Witness (gTop 1) σ ∧
      (∀ x, σ x ≤ q (tableAt C hC b (GradedLe.refl _) (SupportLadderRows.leaf hL a))) ∧
      ∀ d, σ (src a d.1) = q d := by
  obtain ⟨a, f, hf, _, _, hread⟩ := exists_lowerShapeBelow C hC field request profile
    hL hbound b (GradedLe.refl _) sem hrows q hq
  let c := tableAt (X := X) (U := U) C hC b (GradedLe.refl _) (SupportLadderRows.leaf hL a)
  have hleaf : q c = f L := by
    have hh := hread c
    simpa only [c, tableAt, lowerImage, lowerIndex, view_added,
      SupportLadderRows.index_leaf, FiniteProfileControllers.cut_refl] using hh
  have hdom (d : (D).below (scope b, 1)) : q d ≤ q c := by
    exact (hread d).trans_le
      ((hf (index_bound C hC field request profile hbound a d.1)).trans_eq hleaf.symm)
  let self : (D).below ((D).cell c.1) := ⟨c.1, GradedLe.refl _⟩
  let qloc : (D).below ((D).cell c.1) → ExtOrd := fun d => q (CellScheme.below.incl c d)
  have hm : ∀ d : (D).below ((D).cell c.1), (D).grade d.1 ≤ (D).grade self.1 := fun d => d.2.2
  have hv : SelfVis ((D).grade self.1) (qloc self) := (hq.orderly c).symm
  obtain ⟨σ, hσ, hboundσ, hr⟩ := exists_bounded_exact_capped_witness hm hv (hq.locality c)
  have hcgrade : (D).grade c.1 = 1 := ladder_grade C hC b _
  refine ⟨a, σ, hcgrade ▸ hσ, hboundσ, ?_⟩
  intro d
  let e : (D).below ((D).cell c.1) :=
    ⟨d.1, by change GradedLe ((D).cell d.1) ((D).cell (added C hC _))
             rw [added_index]; exact d.2⟩
  have he := hr e
  have hrow : sem.E c.1 e = src a d.1 := by
    calc
      sem.E c.1 e = ladderRow C hC field request profile (SupportLadderRows.leaf hL a) e.1 :=
        hrows b (SupportLadderRows.leaf hL a) e
      _ = src a d.1 := by rw [ladderRow, SupportLadderRows.ceiling_leaf]; rfl
  rw [hrow] at he
  exact he.trans (min_eq_left (hdom d))

theorem source_short_of_rank_lt {i : ℕ} (hi : i < L) :
    Short 1 (SupportLadderRows.source L i) := by
  rw [SupportLadderRows.source_short hi.le (Or.inl hi)]
  unfold SlotControllerFamily.value
  split_ifs
  · exact Or.inl rfl
  · exact Or.inr (Or.inr ⟨_, rfl, by rw [finitePart_mul_add]⟩)

/-- The first reaching rank is constructed, not supplied. Its strict bound
comes from an active original field, not from shortness of the long leaf. -/
theorem exists_first_cut {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop 1) σ)
    {γ : ExtOrd} (hpos : ⊥ < γ) {t : ℕ} (ht : t < L)
    (hactive : γ ≤ σ (SupportLadderRows.source L t)) :
    ∃ k, 0 < k ∧ k ≤ t ∧
      γ ≤ σ (SupportLadderRows.source L k) ∧
      (∀ i, i < k → σ (SupportLadderRows.source L i) < γ) ∧
      (∀ i, SupportLadderRows.source L i < SupportLadderRows.source L k →
        Short 1 (SupportLadderRows.source L i)) ∧
      ∀ i, σ (SupportLadderRows.source L i) < γ →
        SupportLadderRows.source L i < SupportLadderRows.source L k := by
  classical
  have hex : ∃ k, γ ≤ σ (SupportLadderRows.source L k) := ⟨t, hactive⟩
  let k := Nat.find hex
  have hk : γ ≤ σ (SupportLadderRows.source L k) := Nat.find_spec hex
  have hkt : k ≤ t := Nat.find_min' hex hactive
  have hkpos : 0 < k := by
    by_contra hn
    have he : k = 0 := by omega
    rw [he, SupportLadderRows.source_zero, hσ.bot] at hk
    exact (not_le_of_gt hpos) hk
  refine ⟨k, hkpos, hkt, hk, fun i hi => not_le.mp (Nat.find_min hex hi), ?_, ?_⟩
  · intro i hi
    have hik : i < k := by
      by_contra hn
      exact (not_le_of_gt hi) (SupportLadderRows.source_mono L (not_lt.mp hn))
    exact source_short_of_rank_lt ((hik.trans_le hkt).trans ht)
  · intro i hi
    by_contra hn
    exact (not_le_of_gt hi) (hk.trans (hσ.mono (not_lt.mp hn)))

/-- The cap calculation only needs receipts on short readings below the
active cut. Long tips and every spare coordinate use cut reach instead. -/
theorem caps_of_short_prefix {Y : Type*} {u v : Y → ExtOrd} {δ γ : ExtOrd}
    {σ μ : ExtOrd → ExtOrd} (hσ : Monotone σ) (hμ : Monotone μ)
    (hσδ : γ ≤ σ δ) (hμδ : γ ≤ μ δ)
    (hprefix : ∀ d, min (v d) δ = min (u d) δ)
    (hlow : ∀ d, u d < δ → Short 1 (u d))
    (hread : ∀ x, Short 1 x → x < δ → min (μ x) γ = min (σ x) γ) :
    ∀ d, min (μ (v d)) γ = min (σ (u d)) γ := by
  intro d
  by_cases hd : u d < δ
  · have he : v d = u d := by
      have hh := hprefix d
      rw [min_eq_left hd.le] at hh
      exact (min_eq_iff.mp hh).elim (fun h => h.1) (fun h => False.elim (ne_of_lt hd h.1.symm))
    rw [he]
    exact hread _ (hlow d hd) hd
  · have hu : δ ≤ u d := not_lt.mp hd
    have hv : δ ≤ v d := by
      apply min_eq_right_iff.mp
      exact (hprefix d).trans (min_eq_right hu)
    rw [min_eq_right (hμδ.trans (hμ hv)), min_eq_right (hσδ.trans (hσ hu))]

end
end VaughtConjecture.Knight.ReceivingLadderBaseCut

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.ReceivingLadderSources
section _Consolidated_005

/-! # Constructed complete sources on the mixed receiving carrier

The first upper layer of new16 is evaluated on actual occurrences. Original
fields are literal, all ladder rungs and shadows use the constructed
ceiling-filled renderer, and upper leaves and numerical nodes use weighted
common-grid cuts. Both mixed copies remain distinct.

Scalar prefix agreement now implies agreement of the entire source, including
every unused rung and every weighted column. Its supported range also makes
prefix-fixing decoding preserve every coordinate. Neither theorem assumes a
completed lower vector. These are source-construction theorems, not a claim
that the complete semantics has been installed or is bountiful.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.ReceivingLadderSources

open Transform Value ExtOrd ReceivingLadderCarrier
open LadderScalarRendering
noncomputable section

variable {L : ℕ} {X Q U : Type*} [Fintype X] [Fintype Q] [Fintype U]
  (C : CellScheme (ι := Fin 2) Finset.univ) (hC : C.plan = privatePlan)
  (field : Cell C → X) (request high : X) (profile : Q → X → ℕ)
  (fields : U → X → ExtOrd) (anchor : U → Q) (G : Finset ExtOrd) (H : ExtOrd)

local notation "D" => scheme (L := L) (X := X) (Q := Q) (U := U) C hC

/-- Every auxiliary reading is computed from the scalar profile and fixed
catalogues. The reserved grade-three apex has a separate bottom default. -/
def source (a : U) (d : Cell D) : ExtOrd :=
  match view C hC d with
  | .inl c => fields a (field c)
  | .inr .request => fields a request
  | .inr (.ladder _ v) => render profile (anchor a) (fields a) H v
  | .inr (.upper _ b node) =>
      min (SourcePrefixRows.cut G (fields a) (fields b)) (if node then fields b high else H)
  | .inr .apex => ⊥

local notation "src" => source (L := L) C hC field request high profile fields anchor G H

@[simp] theorem source_old (a : U) (d : Cell C) : src a (old C hC d) = fields a (field d) := by
  simp only [source, view_old]

@[simp] theorem source_request (a : U) : src a (added C hC .request) = fields a request := by
  simp only [source, view_added]

@[simp] theorem source_ladder (a : U) (b : Bool) (v : SupportLadderRows.Point L X Q) :
    src a (added C hC (.ladder b v)) = render profile (anchor a) (fields a) H v := by
  simp only [source, view_added]

@[simp] theorem source_upper (a b : U) (full node : Bool) :
    src a (added C hC (.upper full b node)) =
      min (SourcePrefixRows.cut G (fields a) (fields b)) (if node then fields b high else H) := by
  simp only [source, view_added]

/-- The new node's source can be written using the serving profile's own
field, rather than the other node's field. This is a source identity. -/
theorem source_node (hbot : ⊥ ∈ G) (a b : U) (full : Bool) :
    src a (added C hC (.upper full b true)) =
      min (SourcePrefixRows.cut G (fields a) (fields b)) (fields a high) := by
  rw [source_upper]
  simpa only [ite_true, min_comm] using
    (SourcePrefixRows.agree_cut hbot (fields a) (fields b) high).symm

/-- Whole-source agreement on the actual carrier: no physical-prefix or
auxiliary-repair conclusion occurs among the hypotheses. -/
theorem source_prefix (hbot : ⊥ ∈ G) (hL : Fintype.card X + 1 ≤ L)
    (hrank : ∀ a x, profile (anchor a) x = fieldRank (fields a) x)
    (hbound : ∀ a x, fields a x ≤ H) (hgrid : ∀ h ∈ G, h ≤ H)
    {a b : U} {h : ExtOrd} (hh : h ∈ G)
    (hag : ∀ x, min (fields a x) h = min (fields b x) h) (d : Cell D) :
    min (src a d) h = min (src b d) h := by
  have hcut := SourcePrefixRows.le_cut hh hag
  cases hv : view C hC d with
  | inl c => simpa only [source, hv] using hag (field c)
  | inr z =>
    cases z with
    | request => simpa only [source, hv] using hag request
    | ladder full v =>
        simpa only [source, hv] using render_cap_agreement profile hL (hrank a) (hrank b)
          (hbound a) (hbound b) (hgrid h hh) hag v
    | upper full c node =>
        have he := congrArg (fun x => min x h)
          (SourcePrefixRows.cross_agreement hbot (fields a) (fields b) (fields c))
        simp only [min_assoc, min_eq_right hcut] at he
        simpa only [source, hv, min_right_comm] using
          congrArg (fun x => min x (if node then fields c high else H)) he
    | apex => simp only [source, hv]

theorem source_bound (hbound : ∀ a x, fields a x ≤ H) (a : U) (d : Cell D) :
    src a d ≤ H := by
  cases hv : view C hC d with
  | inl c => simpa only [source, hv] using hbound a (field c)
  | inr z =>
    cases z with
    | request => simpa only [source, hv] using hbound a request
    | ladder full v =>
        simp only [source, hv]
        exact level_le (values_bound (hbound a)) _
    | upper full b node =>
        simp only [source, hv]
        apply (min_le_right _ _).trans
        cases node <;> simp only [Bool.false_eq_true, ite_false, ite_true]
        · exact le_rfl
        · exact hbound b high
    | apex => simpa only [source, hv] using (bot_le : (⊥ : ExtOrd) ≤ H)

/-- All current and lower source values are scalar values, grid points or
bottom. In particular spare rungs consume only the reserved ceiling. -/
theorem source_supported (hbot : ⊥ ∈ G) (hH : H ∈ G)
    (j : ℕ) (a : U) (d : Cell D) :
    SourcePrefixRows.Supported G j (fields a) (src a d) := by
  cases hv : view C hC d with
  | inl c =>
      simp only [source, hv]
      exact Or.inr (Or.inr (Or.inl ⟨field c, rfl⟩))
  | inr z =>
    cases z with
    | request =>
        simp only [source, hv]
        exact Or.inr (Or.inr (Or.inl ⟨request, rfl⟩))
    | ladder full v =>
        simp only [source, hv]
        change SourcePrefixRows.Supported G j (fields a)
          (LadderScalarRendering.level (values (fields a)) H (SupportLadderRows.index profile (anchor a) v))
        rcases level_supported (values (fields a)) H
          (SupportLadderRows.index profile (anchor a) v) with hz | hp | hc
        · exact Or.inl hz
        · obtain ⟨_, x, hx⟩ := mem_values.mp hp
          exact Or.inr (Or.inr (Or.inl ⟨x, hx.symm⟩))
        · exact Or.inr (Or.inl (hc.symm ▸ hH))
    | upper full b node =>
        have he : src a d = min (SourcePrefixRows.cut G (fields a) (fields b))
            (if node then fields a high else H) := by
          cases node
          · simp only [source, hv, Bool.false_eq_true, ite_false]
          · simpa only [source, hv, ite_true, min_comm] using
              (SourcePrefixRows.agree_cut hbot (fields a) (fields b) high).symm
        rw [he]
        rcases le_total (SourcePrefixRows.cut G (fields a) (fields b))
            (if node then fields a high else H) with hl | hr
        · rw [min_eq_left hl]
          exact Or.inr (Or.inl (SourcePrefixRows.cut_mem hbot _ _))
        · rw [min_eq_right hr]
          cases node
          · exact Or.inr (Or.inl hH)
          · exact Or.inr (Or.inr (Or.inl ⟨high, rfl⟩))
    | apex =>
        simp only [source, hv]
        exact Or.inl rfl

/-- The restriction to every actual ladder copy is a lawful table section,
including its long rows. Original-owner incidences are not asserted here. -/
theorem source_ladder_lawful (hvis : ∀ a x, SelfVis 1 (fields a x))
    (hH : SelfVis 1 H) (hbound : ∀ a x, fields a x ≤ H) (a : U) (b : Bool) :
    SupportLadderRows.Lawful profile
      (fun v => src a (added C hC (.ladder b v))) := by
  have he : (fun v => src a (added C hC (.ladder b v))) =
      render (L := L) profile (anchor a) (fields a) H :=
        funext (source_ladder _ _ _ _ _ _ _ _ _ _ a b)
  rw [he]
  exact render_lawful profile (anchor a) (hvis a) hH (hbound a)

/-- Prefix-fixing decoding retains all old physical caps of the constructed
replacement source. The grid and field receipts are the only scalar inputs. -/
theorem decoded_source_prefix (hbot : ⊥ ∈ G) (hH : H ∈ G)
    (hL : Fintype.card X + 1 ≤ L)
    (hrank : ∀ a x, profile (anchor a) x = fieldRank (fields a) x)
    (hbound : ∀ a x, fields a x ≤ H) (hgrid : ∀ h ∈ G, h ≤ H)
    {a b : U} {h : ExtOrd} (hhG : h ∈ G) {j : ℕ} (hh : SelfVis j h)
    (hag : ∀ x, min (fields a x) h = min (fields b x) h)
    {ν : ExtOrd → ExtOrd} (hν : Witness (gTop j) ν)
    (hfixG : ∀ t ∈ G, t < h → ν t = t)
    (hfix : ∀ x, fields b x < h → ν (fields b x) = fields b x)
    (hreach : h ≤ ν h) (d : Cell D) : min (ν (src b d)) h = min (src a d) h := by
  have he := SourcePrefixRows.decode_supported_prefix hν hh hfixG hfix hreach
    (source_supported (L := L) C hC field request high profile fields anchor G H hbot hH j b)
  exact (he d).trans (source_prefix C hC field request high profile fields anchor G H
    hbot hL hrank hbound hgrid hhG hag d).symm

end
end VaughtConjecture.Knight.ReceivingLadderSources

end

end _Consolidated_005
