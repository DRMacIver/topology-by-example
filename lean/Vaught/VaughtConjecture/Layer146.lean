/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer143

/-!
# `VaughtConjecture.Layer146`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.GrowthHigherMixedRestriction
section _Consolidated_001

/-! # Restriction injectivity at every fixed-carrier mixed cutoff

Equality of actual auxiliary copies determines all shadow maxima. Each grade
maximum is attained at an auxiliary owner, so equality of those maxima does
not presuppose equality of the still-hidden originals. Exact grade-dependent
readback then determines every original. This is uniqueness, not extension.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthHigherMixed
open AmalgamationPlan Transform Value ExtOrd Growth GrowthHigherSources
open GrowthPaddedContract GrowthPaddedIteration
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (t : ℕ) (ht : t + 2 ≤ A.card)
local notation "P" => tower I X T hA hB hC t ht
local notation "D" => carrier I X T hA hB hC t ht
local notation "Rows" => rows I X T hA hB hC t ht

theorem original_or_full (c : Cell (P).carrier) :
    (∃ d : Cell I.boundary, c = original I X T hA hB hC t ht d) ∨ (P).carrier.scope c = A := by
  rcases (P).cases c with ⟨b, rfl⟩ | ⟨hs, _, _⟩
  · rcases RelativeLadderLayer.cell_cases I.boundary (by omega : 0 < A.card) b with
      ⟨d, rfl⟩ | ⟨v, rfl⟩
    · exact Or.inl ⟨d, rfl⟩
    · exact Or.inr (congrArg Prod.fst (ladder_index I X T hA hB hC t ht v))
  · exact Or.inr hs

section Maxima
variable (V : Finset ι) (hV : V ∈ R)
  (hmV : V = A ∨ ScopeReplicationCarrier.Mixed B C V)
  (j : ℕ) (hjV : j ≤ V.card)
  {p q : CellScheme.below (carrier I X T hA hB hC t ht) (V, j) → ExtOrd}

include hV hmV hjV in
theorem gradeMax_eq_of_auxiliary (hp : RespectsSemanticsBelow Rows (V, j) p)
    (hq : RespectsSemanticsBelow Rows (V, j) q)
    (haux : ∀ z : (D).below (V, j), (P).carrier.scope (erase I X T hA hB hC t ht z.1) = A →
      p z = q z) (k : ℕ) (hk : 1 ≤ k) (hkj : k ≤ j) (hkt : k ≤ t + 2) :
    gradeMax I X T hA hB hC t ht V j p k = gradeMax I X T hA hB hC t ht V j q k := by
  have hle {r s : (D).below (V, j) → ExtOrd} (hr : RespectsSemanticsBelow Rows (V, j) r)
      (heq : ∀ z : (D).below (V, j),
        (P).carrier.scope (erase I X T hA hB hC t ht z.1) = A → r z = s z) :
      gradeMax I X T hA hB hC t ht V j r k ≤ gradeMax I X T hA hB hC t ht V j s k := by
    obtain ⟨c, hc, hg, hmax⟩ := exists_maximal_owner I X T hA hB hC t ht V hV hmV j hjV
      hr k hk hkj hkt
    rw [← hmax, heq _ (by rw [erase_place]; exact hc)]
    exact le_gradeMax I X T hA hB hC t ht V j s k _
      ((congrArg Prod.snd (place_index I X T hA hB hC t ht V hV hmV j hjV _ _ _)).trans hg)
  exact le_antisymm (hle hp haux) (hle hq (fun z hz => (haux z hz).symm))

end Maxima

variable (U V : Finset ι) (hU : U ∈ R) (hV : V ∈ R)
  (hmU : U = A ∨ ScopeReplicationCarrier.Mixed B C U)
  (hmV : V = A ∨ ScopeReplicationCarrier.Mixed B C V)
  (j : ℕ) (hjU : j ≤ U.card) (hjV : j ≤ V.card) (hj0 : 1 ≤ j) (hjt : j ≤ t + 2)
  (hUV : U ⊆ V)
  {p q : CellScheme.below (carrier I X T hA hB hC t ht) (V, j) → ExtOrd}

include hU hV hmU hmV hjU hjV hj0 hjt in
/-- Every occurrence is determined, including unused auxiliary copies and
originals whose scopes are incomparable with the prescribed scope. -/
theorem eq_of_restriction (hp : RespectsSemanticsBelow Rows (V, j) p)
    (hq : RespectsSemanticsBelow Rows (V, j) q)
    (hag : ∀ d : (D).below (U, j),
      p (CellScheme.below.mono (show GradedLe (U, j) (V, j) from ⟨hUV, le_rfl⟩) d) =
      q (CellScheme.below.mono (show GradedLe (U, j) (V, j) from ⟨hUV, le_rfl⟩) d)) : p = q := by
  have haux (z : (D).below (V, j))
      (hz : (P).carrier.scope (erase I X T hA hB hC t ht z.1) = A) : p z = q z :=
    ScopeReplicationRestriction.auxiliary_eq (P).carrier B C
      (GrowthReplicatedRows.proper_covered P) (P).rows
      (by rw [GrowthPaddedIteration.build_plan]; exact hU) hmU hjU
      (by rw [GrowthPaddedIteration.build_plan]; exact hV) hmV hjV hUV hp hq hag z hz
  have hshadow (f : Field I.right.scheme I.left.scheme) :
      shadowSup I X T hA hB hC t ht V hV hmV j hjV hj0 p f =
        shadowSup I X T hA hB hC t ht V hV hmV j hjV hj0 q f := by
    apply Finset.sup_congr rfl
    intro a _
    apply haux
    rw [erase_ladderAt]
    exact congrArg Prod.fst (ladder_index I X T hA hB hC t ht _)
  have hheight (k : ℕ) : height I X T hA hB hC t ht V j p k =
      height I X T hA hB hC t ht V j q k := by
    unfold height
    split_ifs with hk hkj
    · rfl
    · exact gradeMax_eq_of_auxiliary I X T hA hB hC t ht V hV hmV j hjV hp hq haux
        k (by omega) hkj (hkj.trans hjt)
    · rfl
  funext z
  rcases original_or_full I X T hA hB hC t ht (erase I X T hA hB hC t ht z.1) with
      ⟨d, hd⟩ | hz
  · rw [projection_readback I X T hA hB hC t ht V hV hmV j hjV hj0 hp hjt z d hd,
      projection_readback I X T hA hB hC t ht V hV hmV j hjV hj0 hq hjt z d hd,
      hshadow, hheight]
  · exact haux z hz

include hU hV hmU hmV hjU hjV hj0 hjt in
/-- The same actual-domain uniqueness retains every permitted cap. This
does not assert existence of an extension or a capped lift. -/
theorem cap_eq_of_restriction (hp : RespectsSemanticsBelow Rows (V, j) p)
    (hq : RespectsSemanticsBelow Rows (V, j) q) {γ : ExtOrd} (hγ : SelfVis j γ)
    (hag : ∀ d : (D).below (U, j),
      min (p (CellScheme.below.mono (show GradedLe (U, j) (V, j) from ⟨hUV, le_rfl⟩) d)) γ =
      min (q (CellScheme.below.mono (show GradedLe (U, j) (V, j) from ⟨hUV, le_rfl⟩) d)) γ) :
    ∀ z, min (p z) γ = min (q z) γ :=
  congrFun (eq_of_restriction I X T hA hB hC t ht U V hU hV hmU hmV j hjU hjV hj0 hjt hUV
    (hp.cap hγ) (hq.cap hγ) hag)

end
end VaughtConjecture.Knight.GrowthHigherMixed

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.GrowthHigherMixedExtensionValue
section _Consolidated_002

/-! # Concrete mixed extension values on a fixed final growth carrier

Originals use the lawful grade-dependent boundary projection. Every relevant
auxiliary uses its own actual prescribed copy; no auxiliary is reconstructed
from complete-field readouts. Values above the observed cutoff are irrelevant.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthHigherMixed
open AmalgamationPlan Transform Value ExtOrd Growth GrowthHigherSources
open GrowthPaddedContract GrowthPaddedIteration
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (t : ℕ) (ht : t + 2 ≤ A.card)
local notation "P" => tower I X T hA hB hC t ht
local notation "D" => carrier I X T hA hB hC t ht
local notation "Rows" => rows I X T hA hB hC t ht
local notation "Pt" => RelativeLadderLayer.Point
  (X := Field I.right.scheme I.left.scheme) (Q := Catalogue X 1)

theorem original_injective : Function.Injective (original I X T hA hB hC t ht) :=
  ((P).base_mono.comp
    (SourceLayerCarrier.old_order I.boundary Pt 1 Nat.one_pos (by omega))).injective

variable (U : Finset ι) (hU : U ∈ R)
  (hm : U = A ∨ ScopeReplicationCarrier.Mixed B C U)
  (j : ℕ) (hj : j ≤ U.card) (hj0 : 1 ≤ j)
  (p : CellScheme.below (carrier I X T hA hB hC t ht) (U, j) → ExtOrd)

def boundaryValue (d : Cell I.boundary) : ExtOrd :=
  min (shadowSup I X T hA hB hC t ht U hU hm j hj hj0 p (GrowthOrderedBase.field I d))
    (height I X T hA hB hC t ht U j p (I.boundary.grade d))

def nativeValue (c : Cell (P).carrier) : ExtOrd := by
  classical
  exact if ho : ∃ d, c = original I X T hA hB hC t ht d then
    boundaryValue I X T hA hB hC t ht U hU hm j hj hj0 p ho.choose
  else if ha : (P).carrier.scope c = A ∧ (P).carrier.grade c ≤ j then
    p (place I X T hA hB hC t ht U hU hm j hj c ha.1 ha.2)
  else ⊥

theorem native_original (d : Cell I.boundary) :
    nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p (original I X T hA hB hC t ht d) =
      boundaryValue I X T hA hB hC t ht U hU hm j hj hj0 p d := by
  classical
  unfold nativeValue
  split_ifs with ho
  · exact congrArg (boundaryValue I X T hA hB hC t ht U hU hm j hj hj0 p)
      (original_injective I X T hA hB hC t ht ho.choose_spec.symm)
  all_goals exact (ho ⟨d, rfl⟩).elim

theorem native_full (c : Cell (P).carrier) (hc : (P).carrier.scope c = A)
    (hg : (P).carrier.grade c ≤ j) :
    nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p c =
      p (place I X T hA hB hC t ht U hU hm j hj c hc hg) := by
  classical
  unfold nativeValue
  split_ifs with ho ha
  · obtain ⟨d, rfl⟩ := ho
    exact (GrowthOrderedBase.proper I hB hC d
      ((congrArg Prod.fst (original_index I X T hA hB hC t ht d)).symm.trans hc)).elim
  · rfl
  · exact (ha ⟨hc, hg⟩).elim

def value {V : Finset ι} (z : (D).below (V, j)) : ExtOrd :=
  nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p (erase I X T hA hB hC t ht z.1)

theorem literal (hp : RespectsSemanticsBelow Rows (U, j) p) (hjt : j ≤ t + 2)
    {V : Finset ι} (hUV : U ⊆ V) (z : (D).below (U, j)) :
    value I X T hA hB hC t ht U hU hm j hj hj0 p
      (CellScheme.below.mono (show GradedLe (U, j) (V, j) from ⟨hUV, le_rfl⟩) z) = p z := by
  change nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p
    (erase I X T hA hB hC t ht z.1) = p z
  rcases original_or_full I X T hA hB hC t ht (erase I X T hA hB hC t ht z.1) with
      ⟨d, hd⟩ | hz
  · rw [hd, native_original]
    exact (projection_readback I X T hA hB hC t ht U hU hm j hj hj0 hp hjt z d hd).symm
  · rw [native_full I X T hA hB hC t ht U hU hm j hj hj0 p _ hz
      ((ScopeReplicationCarrier.erase_grade (P).carrier B C z.1).le.trans z.2.2)]
    exact (GrowthReplicatedRows.copy_eq P hp z _
      (z.2.1.trans (congrArg Prod.fst
        (place_index I X T hA hB hC t ht U hU hm j hj _ _ _)).symm.le)
      (erase_place I X T hA hB hC t ht U hU hm j hj _ _ _).symm).symm

end
end VaughtConjecture.Knight.GrowthHigherMixed

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.GrowthHigherMixedLocality
section _Consolidated_003

/-! # Every owner of the higher mixed extension is lawful

Grade-one owners reuse the constructed uncapped base section. Original owners
use the literal inherited restriction of the lawful boundary projection.
Every higher auxiliary uses its own prescribed locality witness, with the
constructed lower-ceiling bounds protecting the grade-dependent targets.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthHigherMixed
open AmalgamationPlan Transform Value ExtOrd Growth GrowthHigherSources
open GrowthPaddedContract GrowthPaddedIteration SupportLadderRows
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (t : ℕ) (ht : t + 2 ≤ A.card)
local notation "P" => tower I X T hA hB hC t ht
local notation "D" => carrier I X T hA hB hC t ht
local notation "Rows" => rows I X T hA hB hC t ht

variable (U : Finset ι) (hU : U ∈ R)
  (hm : U = A ∨ ScopeReplicationCarrier.Mixed B C U)
  (j : ℕ) (hj : j ≤ U.card) (hj0 : 1 ≤ j)
  {p : CellScheme.below (carrier I X T hA hB hC t ht) (U, j) → ExtOrd}

theorem native_one_lawful (hp : RespectsSemanticsBelow Rows (U, j) p) :
    RespectsSemanticsBelow (P).rows (A, 1)
      (fun d => nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p d.1) := by
  have hplan : U ∈ (P).carrier.plan := by rw [GrowthPaddedIteration.build_plan]; exact hU
  let q : (D).below (U, 1) → ExtOrd := fun d => p (CellScheme.below.mono
    (show GradedLe (U, 1) (U, j) from ⟨le_rfl, hj0⟩) d)
  have hq : RespectsSemanticsBelow Rows (U, 1) q :=
    hp.mono (show GradedLe (U, 1) (U, j) from ⟨le_rfl, hj0⟩)
  obtain ⟨a, τ, hτ, hmax, hb, hread, -⟩ :=
    GrowthMixedGradeOne.exists_spare_chart I X T hA hB hC P U hplan hm hq
  have hl := GrowthMixedGradeOne.layerSection_lawful I X T hA hB hC P U hplan hm
    hτ hq hmax hb hread
  have he : (fun d : (P).carrier.below (A, 1) =>
      nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p d.1) =
      fun d => GrowthMixedGradeOne.layerSection I X T hA hB hC P a τ d.1 := by
    funext d
    obtain ⟨b, hb⟩ := GrowthMixedGradeOne.eq_baseMap_of_grade_le_one I X T hA hB hC P d.1 d.2.2
    rcases RelativeLadderLayer.cell_cases I.boundary (by omega : 0 < A.card) b with
        ⟨e, rfl⟩ | ⟨v, rfl⟩
    · have hge : I.boundary.grade e ≤ 1 :=
        (congrArg Prod.snd (original_index I X T hA hB hC t ht e)).symm.le.trans
          ((congrArg (P).carrier.grade hb).symm.le.trans d.2.2)
      rw [hb]
      change nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p
        (original I X T hA hB hC t ht e) = _
      rw [native_original, boundaryValue, height, ite_eq_left hge, min_top_right,
        GrowthMixedGradeOne.layerSection_baseMap,
        GrowthSpareRecognition.ladderRow_spare_old I X hA a e]
      exact GrowthMixedGradeOne.shadowSup_eq_spare I X T hA hB hC P U hplan hm hτ hread _
    · have hvs : (P).carrier.scope ((P).baseMap (RelativeLadderLayer.added
          I.boundary (by omega : 0 < A.card) v)) = A :=
        congrArg Prod.fst (ladder_index I X T hA hB hC t ht v)
      have hvg : (P).carrier.grade ((P).baseMap (RelativeLadderLayer.added
          I.boundary (by omega : 0 < A.card) v)) ≤ j :=
        (congrArg Prod.snd (ladder_index I X T hA hB hC t ht v)).le.trans hj0
      rw [hb, native_full I X T hA hB hC t ht U hU hm j hj hj0 p _ hvs hvg,
        GrowthMixedGradeOne.layerSection_baseMap,
        GrowthSpareRecognition.ladderRow_spare_added I X hA a v]
      exact (hread v).symm
  exact he.symm ▸ hl

theorem original_respects (hp : RespectsSemanticsBelow Rows (U, j) p) (hjt : j ≤ t + 2)
    (c : Cell I.boundary) (hc : I.boundary.grade c ≤ j) :
    RespectsSemanticsBelow (P).rows ((P).carrier.cell (original I X T hA hB hC t ht c))
      (fun d => nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p d.1) := by
  apply ((P).base_respects (RelativeLadderLayer.old I.boundary (by omega : 0 < A.card) c)
    (nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p)).mpr
  apply (RelativeLadderLayer.old_respects_iff I.boundary I.rows (by omega : 0 < A.card)
    (GrowthOrderedBase.field I) (fields X 1) (GrowthOrderedBase.proper I hB hC) c _).mpr
  have hl := (boundary_projection I X T hA hB hC t ht U hU hm j hj hj0 hp hjt).mono
    (show GradedLe (I.boundary.cell c) (A, j) from
      ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan c), hc⟩)
  have he : (fun d : I.boundary.below (I.boundary.cell c) =>
      nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p
        (original I X T hA hB hC t ht d.1)) =
      fun d => boundaryValue I X T hA hB hC t ht U hU hm j hj hj0 p d.1 :=
    funext fun d => native_original I X T hA hB hC t ht U hU hm j hj hj0 p d.1
  change RespectsSemanticsBelow I.rows (I.boundary.cell c) (fun d =>
    nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p (original I X T hA hB hC t ht d.1))
  rw [he]
  exact hl

theorem owner_le_height (hp : RespectsSemanticsBelow Rows (U, j) p) (hjt : j ≤ t + 2)
    (c : Cell (P).carrier) (hc : (P).carrier.scope c = A)
    (hg : (P).carrier.grade c ≤ j) (hg2 : 2 ≤ (P).carrier.grade c)
    (i : ℕ) (hi : i ≤ (P).carrier.grade c) :
    p (place I X T hA hB hC t ht U hU hm j hj c hc hg) ≤
      height I X T hA hB hC t ht U j p i := by
  unfold height
  by_cases hi1 : i ≤ 1
  · rw [ite_eq_left hi1]; exact le_top
  rw [ite_eq_right hi1, ite_eq_left (hi.trans hg)]
  exact (le_gradeMax I X T hA hB hC t ht U j p _ _
    (congrArg Prod.snd (place_index I X T hA hB hC t ht U hU hm j hj c hc hg))).trans
      (gradeMax_antitone I X T hA hB hC t ht U hU hm j hj hp i ((P).carrier.grade c)
        (by omega) hg2 hi hg (hg.trans hjt))

theorem higher_locality (hp : RespectsSemanticsBelow Rows (U, j) p) (hjt : j ≤ t + 2)
    (c : Cell (P).carrier) (hc : (P).carrier.scope c = A)
    (hg : (P).carrier.grade c ≤ j) (hg2 : 2 ≤ (P).carrier.grade c) :
    TransformsTo (fun d : (P).carrier.below ((P).carrier.cell c) => (P).carrier.grade d.1)
      ((P).rows.E c) (fun d => min
        (nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p d.1)
        (nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p c)) := by
  let O := GrowthPaddedOwnerProvenance.origin I X T hA hB hC t ht c hc hg2
  obtain ⟨τ, hτ, hr⟩ := exists_owner_chart I X T hA hB hC t ht U hU hm j hj hp c hc hg
  apply hτ.transformsTo
  intro d
  rw [gTop_of_le (show (P).carrier.grade d.1 ≤ (P).carrier.grade c from d.2.2), min_top_right,
    native_full I X T hA hB hC t ht U hU hm j hj hj0 p c hc hg]
  rcases original_or_full I X T hA hB hC t ht d.1 with ⟨e, he⟩ | hdf
  · have hed : GradedLe (I.boundary.cell e) ((P).carrier.cell c) :=
      (original_index I X T hA hB hC t ht e) ▸ (he ▸ d.2)
    have hs : (P).rows.E c d = fields X (O.birth + 2) O.member (GrowthOrderedBase.field I e) :=
      ((P).rows.E_congr rfl he).trans (O.row_original e (O.owner_index ▸ hed))
    rw [hs, owner_recognition I X T hA hB hC t ht U hU hm j hj hj0 c hc hg O hτ hr,
      he, native_original, boundaryValue, min_assoc,
      min_eq_right (owner_le_height I X T hA hB hC t ht U hU hm j hj hp hjt
        c hc hg hg2 (I.boundary.grade e) hed.2)]
  · have hgd := d.2.2.trans hg
    have hz : (D).grade (place I X T hA hB hC t ht U hU hm j hj d.1 hdf hgd).1 ≤
        (P).carrier.grade c :=
      (congrArg Prod.snd (place_index I X T hA hB hC t ht U hU hm j hj d.1 hdf hgd)).le.trans d.2.2
    have he : (P).rows.E c (nativeArgument I X T hA hB hC t ht U j c hc
        (place I X T hA hB hC t ht U hU hm j hj d.1 hdf hgd) hz) = (P).rows.E c d :=
      (P).rows.E_congr rfl (erase_place I X T hA hB hC t ht U hU hm j hj d.1 hdf hgd)
    rw [native_full I X T hA hB hC t ht U hU hm j hj hj0 p d.1 hdf hgd]
    exact (hr _ hz).symm.trans (congrArg τ he)

end
end VaughtConjecture.Knight.GrowthHigherMixed

end

end _Consolidated_003
