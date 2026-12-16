/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Knight.Part01
public import VaughtConjecture.Knight.Part02
public import VaughtConjecture.Knight.Part03
public import VaughtConjecture.Knight.Part06
public import VaughtConjecture.Knight.Part07
public import VaughtConjecture.Knight.Part08
public import VaughtConjecture.Knight.Part12
public import VaughtConjecture.Knight.Part17
public import VaughtConjecture.Knight.Part18
public import VaughtConjecture.Knight.Part20
public import VaughtConjecture.Knight.Part21
public import VaughtConjecture.Knight.Part25
public import VaughtConjecture.Knight.Part26
public import VaughtConjecture.Knight.Part27
public import VaughtConjecture.Knight.Part29
public import VaughtConjecture.Knight.Part30
public import VaughtConjecture.ModelTheory.ProjectedExtension

/-!
# `VaughtConjecture.Knight.Part31`

Consolidated from 33 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.WholeDonorAttachment
section _Consolidated_001

/-! # Literal attachment of a whole donor to a private context

The plan is attached along the literal common root; occurrences and rows use
the ordered union in `WholeDonorBoundary`, not `requestInventory`. No labels,
catalogue, model, or receiving predicate are needed for this input adapter.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.WholeDonorAttachment
open AmalgamationPlan Transform Value ExtOrd
noncomputable section
variable {n N : ℕ} (e : Fin n ↪ Fin N)

abbrev privateScope : Finset (Fin (N + 1)) := Finset.univ.image Fin.castSuccEmb
abbrev donorScope : Finset (Fin (N + 1)) := Finset.univ.image (onePointProj e)
abbrev rootScope : Finset (Fin (N + 1)) := Finset.univ.image (e.trans Fin.castSuccEmb)

theorem private_card : (privateScope (N := N)).card = N := by
  rw [privateScope, Finset.card_image_of_injective _ Fin.castSuccEmb.injective]
  exact Finset.card_fin N

theorem donor_card : (donorScope e).card = n + 1 := by
  rw [donorScope, Finset.card_image_of_injective _ (onePointProj e).injective]
  exact Finset.card_fin (n + 1)

theorem fresh_private : Fin.last N ∉ privateScope (N := N) := by
  rw [privateScope, image_castSuccEmb_univ]
  exact Finset.notMem_erase _ _

theorem fresh_donor : Fin.last N ∈ donorScope e :=
  Finset.mem_image.mpr ⟨Fin.last n, Finset.mem_univ _, onePointProj_last e⟩

theorem root_private : rootScope e ⊆ privateScope (N := N) := by
  intro x hx
  obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hx
  exact Finset.mem_image_of_mem _ (Finset.mem_univ (e i))

theorem root_left_image : (Finset.univ.image e).image Fin.castSuccEmb = rootScope e := by
  rw [Finset.image_image]
  rfl

theorem root_right_image :
    (Finset.univ.image (Fin.castSuccEmb : Fin n ↪ Fin (n + 1))).image (onePointProj e) =
      rootScope e := by
  rw [Finset.image_image]
  congr 1
  funext i
  exact onePointProj_castSucc e i

theorem commute : e.trans Fin.castSuccEmb = Fin.castSuccEmb.trans (onePointProj e) := by
  apply Function.Embedding.ext
  intro i
  exact (onePointProj_castSucc e i).symm

theorem intersection : privateScope (N := N) ∩ donorScope e = rootScope e := by
  rw [donorScope, univ_image_onePointProj]
  ext x
  simp only [Finset.mem_inter, Finset.mem_union, Finset.mem_singleton]
  constructor
  · rintro ⟨hp, hr | rfl⟩
    · exact hr
    · exact (fresh_private hp).elim
  · intro hr
    exact ⟨root_private e hr, Or.inl hr⟩

theorem union : (Finset.univ : Finset (Fin (N + 1))) = privateScope ∪ donorScope e := by
  rw [donorScope, univ_image_onePointProj, ← Finset.union_assoc,
    Finset.union_eq_left.mpr (root_private e)]
  exact image_castSuccEmb_union_last.symm

theorem private_proper : privateScope (N := N) ≠ Finset.univ := by
  intro he
  exact fresh_private (he.symm ▸ Finset.mem_univ (Fin.last N))

theorem donor_proper (h : n + 1 < N) : donorScope e ≠ Finset.univ := by
  intro he
  have hc := donor_card e
  rw [he, Finset.card_fin] at hc
  omega

section Plans
variable {a b c : ℕ} (D : SemScheme b) (Q : SemScheme a)
variable (f : Fin a ↪ Fin b) (g : Fin b ↪ Fin c)
variable (hf : Finset.univ.image f ∈ D.scheme.plan) (he : D.restrictFace f hf = Q)

include he in
/-- Plan equality is derived from literal semantic restriction. -/
theorem pushed_root_plan :
    Plan.restrictPlan (D.scheme.plan.image (Finset.image g)) (Finset.univ.image (f.trans g)) =
      Q.scheme.plan.image (Finset.image (f.trans g)) := by
  have hc : (Finset.univ.image f).image g = Finset.univ.image (f.trans g) := by
    rw [Finset.image_image]; rfl
  rw [← hc, restrictPlan_image, ← image_restrictFace_plan D.scheme f hf]
  have hp := congrArg (fun S : SemScheme a => S.scheme.plan) he
  change ((D.restrictFace f hf).scheme.plan.image (Finset.image f)).image (Finset.image g) = _
  rw [hp, Finset.image_image]
  congr 1
  funext V
  simp only [Function.comp_apply, Finset.image_image]
  rfl
end Plans

variable (P : SemScheme N) (D : SemScheme (n + 1)) (Q : SemScheme n)
variable (hp : Finset.univ.image e ∈ P.scheme.plan)
variable (hd : Finset.univ.image Fin.castSuccEmb ∈ D.scheme.plan)
variable (hpr : P.restrictFace e hp = Q) (hdr : D.restrictFace Fin.castSuccEmb hd = Q)

include hpr hdr in
theorem exists_plan : ∃ R : Finset (Finset (Fin (N + 1))),
    Plan.IsPlan Finset.univ R ∧ privateScope ∈ R ∧
    Plan.restrictPlan R privateScope = P.scheme.plan.image (Finset.image Fin.castSuccEmb) ∧
    donorScope e ∈ R ∧
    Plan.restrictPlan R (donorScope e) = D.scheme.plan.image (Finset.image (onePointProj e)) := by
  have hP := Plan.isPlan_image Fin.castSuccEmb P.scheme.isPlan
  have hroot : rootScope e ∈ P.scheme.plan.image (Finset.image Fin.castSuccEmb) :=
    Finset.mem_image.mpr ⟨_, hp, root_left_image e⟩
  have hD : Plan.IsPlan (rootScope e ∪ {Fin.last N})
      (D.scheme.plan.image (Finset.image (onePointProj e))) := by
    rw [← univ_image_onePointProj]
    exact Plan.isPlan_image _ D.scheme.isPlan
  have hrootD : rootScope e ∈ D.scheme.plan.image (Finset.image (onePointProj e)) :=
    Finset.mem_image.mpr ⟨_, hd, root_right_image e⟩
  have heq : Plan.restrictPlan (D.scheme.plan.image (Finset.image (onePointProj e)))
      (rootScope e) =
      Plan.restrictPlan (P.scheme.plan.image (Finset.image Fin.castSuccEmb)) (rootScope e) := by
    rw [pushed_root_plan P Q e Fin.castSuccEmb hp hpr, commute e]
    simpa only [← commute e] using
      pushed_root_plan D Q Fin.castSuccEmb (onePointProj e) hd hdr
  obtain ⟨R, hr, hleft, hl, hright, hr'⟩ :=
    hP.attach_one_over_face hroot fresh_private hD hrootD heq
  rw [image_castSuccEmb_union_last] at hr
  rw [← univ_image_onePointProj] at hright hr'
  exact ⟨R, hr, hleft, hl, hright, hr'⟩

def plan : Finset (Finset (Fin (N + 1))) := Classical.choose (exists_plan e P D Q hp hd hpr hdr)

theorem plan_spec : Plan.IsPlan Finset.univ (plan e P D Q hp hd hpr hdr) ∧
    privateScope ∈ plan e P D Q hp hd hpr hdr ∧
    Plan.restrictPlan (plan e P D Q hp hd hpr hdr) privateScope =
      P.scheme.plan.image (Finset.image Fin.castSuccEmb) ∧
    donorScope e ∈ plan e P D Q hp hd hpr hdr ∧
    Plan.restrictPlan (plan e P D Q hp hd hpr hdr) (donorScope e) =
      D.scheme.plan.image (Finset.image (onePointProj e)) :=
  Classical.choose_spec (exists_plan e P D Q hp hd hpr hdr)

/-- The ordered whole-input boundary with the requested literal placements. -/
def input : WholeDonorBoundary.Input Finset.univ privateScope (donorScope e)
    (plan e P D Q hp hd hpr hdr) n N (n + 1) where
  isPlan := (plan_spec e P D Q hp hd hpr hdr).1
  left := P
  right := D
  common := Q
  placeLeft := Fin.castSuccEmb
  placeRight := onePointProj e
  imageLeft := rfl
  imageRight := rfl
  commonLeft := e
  commonRight := Fin.castSuccEmb
  visibleLeft := hp
  visibleRight := hd
  faceLeft := hpr
  faceRight := hdr
  commute := commute e
  intersection := (root_left_image e).trans (intersection e).symm
  planLeft := (plan_spec e P D Q hp hd hpr hdr).2.2.1
  planRight := (plan_spec e P D Q hp hd hpr hdr).2.2.2.2

local notation "I" => input e P D Q hp hd hpr hdr

def privateOccurrence : Cell P.scheme ↪o Cell (I).boundary :=
  OrderEmbedding.ofStrictMono (I).leftFace.map (I).left_order

def donorOccurrence : Cell D.scheme ↪o Cell (I).boundary :=
  OrderEmbedding.ofStrictMono (I).rightFace.map (I).right_order

theorem private_index (c : Cell P.scheme) :
    (I).boundary.cell (privateOccurrence e P D Q hp hd hpr hdr c) =
      ((P.scheme.scope c).image Fin.castSuccEmb, P.scheme.grade c) := (I).leftFace.index c

theorem donor_index (c : Cell D.scheme) :
    (I).boundary.cell (donorOccurrence e P D Q hp hd hpr hdr c) =
      ((D.scheme.scope c).image (onePointProj e), D.scheme.grade c) := (I).rightFace.index c

def privateBelow (c : Cell P.scheme) (d : P.scheme.below (P.scheme.cell c)) :
    (I).boundary.below ((I).boundary.cell (privateOccurrence e P D Q hp hd hpr hdr c)) :=
  (I).leftFace.belowMap c (PointImageSemantics.belowEquiv P.scheme Fin.castSuccEmb rfl c d)

def donorBelow (c : Cell D.scheme) (d : D.scheme.below (D.scheme.cell c)) :
    (I).boundary.below ((I).boundary.cell (donorOccurrence e P D Q hp hd hpr hdr c)) :=
  (I).rightFace.belowMap c (PointImageSemantics.belowEquiv D.scheme (onePointProj e) rfl c d)

theorem private_row (c : Cell P.scheme) (d : P.scheme.below (P.scheme.cell c)) :
    (I).rows.E (privateOccurrence e P D Q hp hd hpr hdr c)
      (privateBelow e P D Q hp hd hpr hdr c d) = P.rows.E c d :=
  ((I).leftFace.row c (PointImageSemantics.belowEquiv P.scheme Fin.castSuccEmb rfl c d)).trans
    (PointImageSemantics.row P.scheme Fin.castSuccEmb rfl P.rows c d)

theorem donor_row (c : Cell D.scheme) (d : D.scheme.below (D.scheme.cell c)) :
    (I).rows.E (donorOccurrence e P D Q hp hd hpr hdr c)
      (donorBelow e P D Q hp hd hpr hdr c d) = D.rows.E c d :=
  ((I).rightFace.row c (PointImageSemantics.belowEquiv D.scheme (onePointProj e) rfl c d)).trans
    (PointImageSemantics.row D.scheme (onePointProj e) rfl D.rows c d)

/-- The actual occurrence maps identify precisely the literal root maps. -/
theorem shared_occurrence (c : Cell Q.scheme) :
    privateOccurrence e P D Q hp hd hpr hdr (SemSchemeBoundaryInput.faceMap P Q e hp hpr c) =
      donorOccurrence e P D Q hp hd hpr hdr
        (SemSchemeBoundaryInput.faceMap D Q Fin.castSuccEmb hd hdr c) := (I).shared_cell c

theorem private_exhaustive (c : Cell (I).boundary) (hc : (I).boundary.scope c ⊆ privateScope) :
    ∃ d, privateOccurrence e P D Q hp hd hpr hdr d = c := (I).leftFace.exhaustive c hc

theorem donor_exhaustive (c : Cell (I).boundary) (hc : (I).boundary.scope c ⊆ donorScope e) :
    ∃ d, donorOccurrence e P D Q hp hd hpr hdr d = c := (I).rightFace.exhaustive c hc

end
end VaughtConjecture.Knight.WholeDonorAttachment

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.GrowthAttachedCarrier
section _Consolidated_002

/-! # The legal growth carrier attached to an actual private context

Reuse the ordered one-new-point attachment with the donor on the left and
the private context on the right, as required by the growth catalogue. The
existing literal root attachment is used directly. Proper-face geometry and
height are derived from strict donor arity and the actual private cap grade.

This constructs the legal scheme and literal face receipts. It does not
assert a stage-bounded selected display or a model receiving theorem.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthAttachedCarrier
open AmalgamationPlan Transform Value ExtOrd Growth
open CellScheme.restrictFace
noncomputable section
variable {n J : ℕ}
  (C : SemScheme J) (P : SemScheme (n + 1)) (Q : SemScheme n)
  (e : Fin n ↪ Fin J)
  (hvC : Finset.univ.image e ∈ C.scheme.plan)
  (hvP : Finset.univ.image Fin.castSuccEmb ∈ P.scheme.plan)
  (hC : C.restrictFace e hvC = Q)
  (hP : P.restrictFace Fin.castSuccEmb hvP = Q)

/-- The same constructed attachment plan, in the growth family's orientation. -/
def boundary : WholeDonorBoundary.Input Finset.univ
    (WholeDonorAttachment.donorScope e) WholeDonorAttachment.privateScope
    (WholeDonorAttachment.plan e C P Q hvC hvP hC hP) n (n + 1) J where
  isPlan := (WholeDonorAttachment.plan_spec e C P Q hvC hvP hC hP).1
  left := P
  right := C
  common := Q
  placeLeft := onePointProj e
  placeRight := Fin.castSuccEmb
  imageLeft := rfl
  imageRight := rfl
  commonLeft := Fin.castSuccEmb
  commonRight := e
  visibleLeft := hvP
  visibleRight := hvC
  faceLeft := hP
  faceRight := hC
  commute := (WholeDonorAttachment.commute e).symm
  intersection := (WholeDonorAttachment.root_right_image e).trans
    ((WholeDonorAttachment.intersection e).symm.trans (Finset.inter_comm _ _))
  planLeft := (WholeDonorAttachment.plan_spec e C P Q hvC hvP hC hP).2.2.2.2
  planRight := (WholeDonorAttachment.plan_spec e C P Q hvC hvP hC hP).2.2.1

variable (X : RelativeData C.scheme C.rows P.scheme P.rows)
  (T : RootAttachment Q Fin.castSuccEmb hvP hP e hvC hC X)
  (hsmall : n + 1 < X.req.N)

theorem threshold_le_arity : X.req.N ≤ J := by
  have hg := C.scheme.grade_le_card_scope X.req.C
  have hc := Finset.card_le_card (Finset.subset_univ (C.scheme.scope X.req.C))
  rw [X.grade_C] at hg
  simpa only [Finset.card_univ, Fintype.card_fin] using hg.trans hc

include hsmall in
theorem donor_arity_lt : n + 1 < J :=
  hsmall.trans_le (threshold_le_arity C P X)

include hsmall in
theorem height : 2 ≤ (Finset.univ : Finset (Fin (J + 1))).card := by
  have := donor_arity_lt C P X hsmall
  simp only [Finset.card_univ, Fintype.card_fin]
  omega

include hsmall in
theorem donor_proper : WholeDonorAttachment.donorScope e ⊂ Finset.univ :=
  Finset.ssubset_iff_subset_ne.mpr ⟨Finset.subset_univ _,
    WholeDonorAttachment.donor_proper e (donor_arity_lt C P X hsmall)⟩

theorem private_proper : WholeDonorAttachment.privateScope (N := J) ⊂ Finset.univ :=
  Finset.ssubset_iff_subset_ne.mpr ⟨Finset.subset_univ _, WholeDonorAttachment.private_proper⟩

local notation "I" => boundary C P Q e hvC hvP hC hP
local notation "hA" => height C P X hsmall
local notation "hB" => donor_proper C P e X hsmall
local notation "hD" => private_proper (J := J)

/-- No supplied plan, occurrence alignment, coverage or carrier lift is needed. -/
abbrev semScheme : SemScheme (J + 1) :=
  GrowthReplicatedLegal.semScheme I X T hA hB hD hsmall

abbrev donorFace := GrowthReplicatedLegal.donor I X T hA hB hD hsmall
abbrev privateFace := GrowthReplicatedLegal.privateFace I X T hA hB hD hsmall

local notation "E" => semScheme C P Q e hvC hvP hC hP X T hsmall

theorem donor_visible : Finset.univ.image (onePointProj e) ∈ (E).scheme.plan :=
  GrowthReplicatedLegal.donor_visible I X T hA hB hD hsmall

theorem private_visible : Finset.univ.image Fin.castSuccEmb ∈ (E).scheme.plan :=
  GrowthReplicatedLegal.private_visible I X T hA hB hD hsmall

theorem restrict_donor :
    (E).restrictFace (onePointProj e) (donor_visible C P Q e hvC hvP hC hP X T hsmall) = P :=
  GrowthReplicatedLegal.restrict_donor I X T hA hB hD hsmall

theorem restrict_private :
    (E).restrictFace Fin.castSuccEmb (private_visible C P Q e hvC hvP hC hP X T hsmall) = C :=
  GrowthReplicatedLegal.restrict_private I X T hA hB hD hsmall

theorem donor_occurrence (d : Cell P.scheme) :
    toCell (E).scheme (onePointProj e) (donor_visible C P Q e hvC hvP hC hP X T hsmall)
      (SemScheme.castCell (restrict_donor C P Q e hvC hvP hC hP X T hsmall).symm d) =
      (donorFace C P Q e hvC hvP hC hP X T hsmall).map d :=
  GrowthReplicatedLegal.donor_occurrence I X T hA hB hD hsmall d

theorem private_occurrence (d : Cell C.scheme) :
    toCell (E).scheme Fin.castSuccEmb (private_visible C P Q e hvC hvP hC hP X T hsmall)
      (SemScheme.castCell (restrict_private C P Q e hvC hvP hC hP X T hsmall).symm d) =
      (privateFace C P Q e hvC hvP hC hP X T hsmall).map d :=
  GrowthReplicatedLegal.private_occurrence I X T hA hB hD hsmall d

end
end VaughtConjecture.Knight.GrowthAttachedCarrier

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.GrowthCarrierEvaluation
section _Consolidated_003

/-! # Realize the growth carrier once, then evaluate its actual occurrences

Generalized saturation is used only in the original model. Any lawful,
restriction-compatible evaluator of its actual occurrences reads the request
relation on the installed donor. All receipts belong to the same fresh point.
The evaluator need not be a model, and its values need not lie below the stage.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthCarrierEvaluation
open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan CappedDonor
open Growth CellScheme.restrictFace
noncomputable section
universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}
  {n J : ℕ} (C : S α.1 J) (P : SemScheme (n + 1)) (Q : SemScheme n)
  (e : Fin n ↪ Fin J)
  (hvC : Finset.univ.image e ∈ C.scheme.scheme.plan)
  (hvP : Finset.univ.image Fin.castSuccEmb ∈ P.scheme.plan)
  (hC : C.scheme.restrictFace e hvC = Q)
  (hP : P.restrictFace Fin.castSuccEmb hvP = Q)
  (X : RelativeData C.scheme.scheme C.scheme.rows P.scheme P.rows)
  (T : RootAttachment Q Fin.castSuccEmb hvP hP e hvC hC X)
  (hsmall : n + 1 < X.req.N)

local notation "E" => GrowthAttachedCarrier.semScheme C.scheme P Q e hvC hvP hC hP X T hsmall
local notation "F" => GrowthAttachedCarrier.privateFace C.scheme P Q e hvC hvP hC hP X T hsmall
local notation "G" => GrowthAttachedCarrier.donorFace C.scheme P Q e hvC hvP hC hP X T hsmall

theorem extendsDomain : ExtendsDomain C E :=
  ⟨GrowthAttachedCarrier.private_visible C.scheme P Q e hvC hvP hC hP X T hsmall,
    GrowthAttachedCarrier.restrict_private C.scheme P Q e hvC hvP hC hP X T hsmall⟩

theorem private_cellOf (d : Cell C.scheme.scheme) :
    (extendsDomain C P Q e hvC hvP hC hP X T hsmall).cellOf d = (F).map d :=
  GrowthAttachedCarrier.private_occurrence C.scheme P Q e hvC hvP hC hP X T hsmall d

variable (L : W.ActualLabelling) {u : Fin J ↪ M}

/-- Restriction compatibility retains the evaluated private face literally. -/
theorem private_label {y : M} {hy : y ∉ Set.range u} {r : S α.1 (J + 1)}
    (hr : r.scheme = E) (hco : IsCoface C r) (heval : W.eval (snoc u y hy) = some r)
    (d : Cell C.scheme.scheme) :
    L.label (snoc u y hy) r (SemScheme.castCell hr.symm ((F).map d)) = L.label u C d := by
  obtain ⟨Er, v, hb, hv⟩ := r
  dsimp only at hr
  subst Er
  rw [← private_cellOf C P Q e hvC hvP hC hP X T hsmall d]
  exact L.mapCell heval (castSuccEmb_trans_snoc u y hy) hco d

/-- Physical readback applies to any lawful evaluator in the required bottom class. -/
theorem correct_of_coface (hclass : InClass X.ZA (L.label u C))
    {y : M} {hy : y ∉ Set.range u} {r : S α.1 (J + 1)}
    (hr : r.scheme = E) (hco : IsCoface C r) (heval : W.eval (snoc u y hy) = some r) :
    X.req.Correct (X.req.sec (L.label u C))
      (fun d => L.label (snoc u y hy) r (SemScheme.castCell hr.symm ((G).map d))) := by
  exact GrowthCappedReadback.full_correct
    (GrowthAttachedCarrier.boundary C.scheme P Q e hvC hvP hC hP) X T
    (GrowthAttachedCarrier.height C.scheme P X hsmall)
    (GrowthAttachedCarrier.donor_proper C.scheme P e X hsmall)
    GrowthAttachedCarrier.private_proper _ _ hsmall (by omega)
    (respects_castCell hr (L.lawful heval)) (L.label u C) hclass (X.cap_ne_bot hclass)
    (private_label C P Q e hvC hvP hC hP X T hsmall L hr hco heval)

/-- Realization is a clause of the original model, not a law of the evaluator. -/
theorem exists_correct_coface (hM : W.IsModel) (hu : W.eval u = some C)
    (hclass : InClass X.ZA (L.label u C)) :
    ∃ (y : M) (hy : y ∉ Set.range u) (r : S α.1 (J + 1)) (hr : r.scheme = E),
      IsCoface C r ∧ W.eval (snoc u y hy) = some r ∧
      X.req.Correct (X.req.sec (L.label u C))
        (fun d => L.label (snoc u y hy) r (SemScheme.castCell hr.symm ((G).map d))) := by
  obtain ⟨y, hy, r, hr, hco, hev⟩ := hM.genSat u C hu E
    (extendsDomain C P Q e hvC hvP hC hP X T hsmall)
  exact ⟨y, hy, r, hr, hco, hev,
    correct_of_coface C P Q e hvC hvP hC hP X T hsmall L hclass hr hco hev⟩

theorem donor_restriction {r : S α.1 (J + 1)} (hr : r.scheme = E) :
    ∃ s : S α.1 (n + 1), ∃ hs : typeMap (onePointProj e) r = some s,
      ∃ he : s.scheme = P, ∀ d,
        mapCell hs (SemScheme.castCell he.symm d) = SemScheme.castCell hr.symm ((G).map d) :=
  exists_restriction_with_map (onePointProj e)
    (GrowthAttachedCarrier.donor_visible C.scheme P Q e hvC hvP hC hP X T hsmall)
    (GrowthAttachedCarrier.restrict_donor C.scheme P Q e hvC hvP hC hP X T hsmall)
    (G).map (GrowthAttachedCarrier.donor_occurrence C.scheme P Q e hvC hvP hC hP X T hsmall) hr

include Q hvC hvP hC hP T hsmall in
/-- The same fresh point realizes the donor; its evaluated labels satisfy the
request relation. This is not realization of a preselected labelling. -/
theorem exists_correct_donor (hM : W.IsModel) (hu : W.eval u = some C)
    (hclass : InClass X.ZA (L.label u C)) :
    ∃ (y : M) (_hy : y ∉ Set.range u) (hyRoot : y ∉ Set.range (e.trans u))
      (s : S α.1 (n + 1)), W.eval (snoc (e.trans u) y hyRoot) = some s ∧
      ∃ hs : s.scheme = P,
        X.req.Correct (X.req.sec (L.label u C))
          (fun d => L.label (snoc (e.trans u) y hyRoot) s (SemScheme.castCell hs.symm d)) := by
  obtain ⟨y, hy, r, hr, _, hev, hc⟩ :=
    exists_correct_coface C P Q e hvC hvP hC hP X T hsmall L hM hu hclass
  obtain ⟨s, hs, he, hmap⟩ := donor_restriction C P Q e hvC hvP hC hP X T hsmall hr
  obtain ⟨hyRoot, htup, heval⟩ := restrict_actual_extension hM.consistent e rfl hy hev hs
  have hval (d : Cell P.scheme) :
      L.label (snoc (e.trans u) y hyRoot) s (SemScheme.castCell he.symm d) =
        L.label (snoc u y hy) r (SemScheme.castCell hr.symm ((G).map d)) := by
    rw [← hmap d]
    exact (L.mapCell hev htup hs _).symm
  refine ⟨y, hy, hyRoot, s, heval, he, ?_⟩
  simpa only [hval] using hc

end
end VaughtConjecture.Knight.GrowthCarrierEvaluation

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.GrowthStableCarrierReceiving
section _Consolidated_004

/-! # Actual growth receiving evaluated by lawful stable labels

Generalized saturation realizes the legal scheme over the actual private
context. The stable labels of that actual coface are independently lawful,
agree with the private context's stable labels, and retain its bottom class.
Positive-cap physical correctness therefore applies even when the stable cap
is proper. No stable modelhood or realization of a selected display is used.

The calibrated `RelativeData` and literal root attachment remain inputs.
In particular this does not construct the shorter encoding or donor template.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthStableCarrierReceiving
open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan CappedDonor
open Growth CellScheme.restrictFace
noncomputable section
universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}
  {n J : ℕ} (C : S α.1 J) (P : SemScheme (n + 1)) (Q : SemScheme n)
  (e : Fin n ↪ Fin J)
  (hvC : Finset.univ.image e ∈ C.scheme.scheme.plan)
  (hvP : Finset.univ.image Fin.castSuccEmb ∈ P.scheme.plan)
  (hC : C.scheme.restrictFace e hvC = Q)
  (hP : P.restrictFace Fin.castSuccEmb hvP = Q)
  (X : RelativeData C.scheme.scheme C.scheme.rows P.scheme P.rows)
  (T : RootAttachment Q Fin.castSuccEmb hvP hP e hvC hC X)
  (hsmall : n + 1 < X.req.N)

local notation "E" => GrowthAttachedCarrier.semScheme C.scheme P Q e hvC hvP hC hP X T hsmall
local notation "F" => GrowthAttachedCarrier.privateFace C.scheme P Q e hvC hvP hC hP X T hsmall
local notation "G" => GrowthAttachedCarrier.donorFace C.scheme P Q e hvC hvP hC hP X T hsmall

theorem extendsDomain : ExtendsDomain C E :=
  GrowthCarrierEvaluation.extendsDomain C P Q e hvC hvP hC hP X T hsmall

theorem private_cellOf (d : Cell C.scheme.scheme) :
    (extendsDomain C P Q e hvC hvP hC hP X T hsmall).cellOf d = (F).map d :=
  GrowthCarrierEvaluation.private_cellOf C P Q e hvC hvP hC hP X T hsmall d

variable (hM : W.IsModel) {u : Fin J ↪ M} (hu : W.eval u = some C)

include hM in
/-- Stable private values are retained along the actual coface, even when
they differ from its actual private labels. -/
theorem stable_private {y : M} {hy : y ∉ Set.range u} {r : S α.1 (J + 1)}
    (hr : r.scheme = E) (hco : IsCoface C r) (heval : W.eval (snoc u y hy) = some r)
    (d : Cell C.scheme.scheme) :
    W.stableValue (snoc u y hy) r (SemScheme.castCell hr.symm ((F).map d)) =
      W.stableValue u C d :=
  GrowthCarrierEvaluation.private_label C P Q e hvC hvP hC hP X T hsmall
    (stableActualLabelling hM.consistent hM.covering) hr hco heval d

include hM hu in
/-- The stable labelling of every actual coface satisfies the request relation
on the actual donor occurrences. Admission is derived physically. -/
theorem correct_of_coface (hclass : InClass X.ZA C.label)
    {y : M} {hy : y ∉ Set.range u} {r : S α.1 (J + 1)}
    (hr : r.scheme = E) (hco : IsCoface C r) (heval : W.eval (snoc u y hy) = some r) :
    X.req.Correct (X.req.sec (W.stableValue u C))
      (fun d => W.stableValue (snoc u y hy) r (SemScheme.castCell hr.symm ((G).map d))) := by
  have hin : InClass X.ZA (W.stableValue u C) := fun d =>
    (GrowthStableSelectedInput.private_bottom hM hu d.1).trans (hclass d)
  exact GrowthCarrierEvaluation.correct_of_coface C P Q e hvC hvP hC hP X T hsmall
    (stableActualLabelling hM.consistent hM.covering) hin hr hco heval

include hM hu in
/-- Actual realization over the private context; no selected labelling is
presented to generalized saturation. -/
theorem exists_correct_coface (hclass : InClass X.ZA C.label) :
    ∃ (y : M) (hy : y ∉ Set.range u) (r : S α.1 (J + 1)) (hr : r.scheme = E),
      IsCoface C r ∧ W.eval (snoc u y hy) = some r ∧
      X.req.Correct (X.req.sec (W.stableValue u C))
        (fun d => W.stableValue (snoc u y hy) r (SemScheme.castCell hr.symm ((G).map d))) := by
  exact GrowthCarrierEvaluation.exists_correct_coface C P Q e hvC hvP hC hP X T hsmall
    (stableActualLabelling hM.consistent hM.covering) hM hu
    (fun d => (GrowthStableSelectedInput.private_bottom hM hu d.1).trans (hclass d))

/-- The literal donor restriction and its actual occurrence map. -/
theorem donor_restriction {r : S α.1 (J + 1)} (hr : r.scheme = E) :
    ∃ s : S α.1 (n + 1), ∃ hs : typeMap (onePointProj e) r = some s,
      ∃ he : s.scheme = P, ∀ d,
        mapCell hs (SemScheme.castCell he.symm d) = SemScheme.castCell hr.symm ((G).map d) := by
  exact GrowthCarrierEvaluation.donor_restriction C P Q e hvC hvP hC hP X T hsmall hr

include Q hvC hvP hC hP T hsmall hM hu in
/-- A fresh actual donor occurrence whose stable labels satisfy the calibrated
request relation. The donor scheme is literal, with no displayed-stage premise. -/
theorem exists_correct_donor (hclass : InClass X.ZA C.label) :
    ∃ (y : M) (_hy : y ∉ Set.range u) (hyRoot : y ∉ Set.range (e.trans u))
      (s : S α.1 (n + 1)), W.eval (snoc (e.trans u) y hyRoot) = some s ∧
      ∃ hs : s.scheme = P,
        X.req.Correct (X.req.sec (W.stableValue u C))
          (fun d => W.stableValue (snoc (e.trans u) y hyRoot) s
            (SemScheme.castCell hs.symm d)) := by
  exact GrowthCarrierEvaluation.exists_correct_donor C P Q e hvC hvP hC hP X T hsmall
    (stableActualLabelling hM.consistent hM.covering) hM hu
    (fun d => (GrowthStableSelectedInput.private_bottom hM hu d.1).trans (hclass d))

include Q hvC hvP hC hP T hsmall hM hu in
/-- The two distinct selected-receiving receipts from concrete calibration:
exact cells use zero or proper reference requests; high cells use either a
high marker or an exact cell already above the requested bound. Constructing
the calibrated datum remains separate from this actual-occurrence theorem. -/
theorem exists_calibrated_donor (hclass : InClass X.ZA C.label)
    (target : Cell P.scheme → ExtOrd) (exactCells highCells : Set (Cell P.scheme))
    (γ : ExtOrd)
    (hexact : ∀ d ∈ exactCells,
      (d ∈ X.req.Z ∧ target d = ⊥) ∨
        (d ∈ X.req.F ∧ X.req.tOf (X.req.sec (W.stableValue u C)) d = target d ∧
          target d < W.stableValue u C X.req.C))
    (hhigh : ∀ d ∈ highCells,
      (d ∈ X.req.T ∧ γ < X.req.dOf (X.req.sec (W.stableValue u C))) ∨
        (d ∈ exactCells ∧ γ < target d)) :
    ∃ (y : M) (_hy : y ∉ Set.range u) (hyRoot : y ∉ Set.range (e.trans u))
      (s : S α.1 (n + 1)), W.eval (snoc (e.trans u) y hyRoot) = some s ∧
      ∃ hs : s.scheme = P,
        (∀ d ∈ exactCells, W.stableValue (snoc (e.trans u) y hyRoot) s
          (SemScheme.castCell hs.symm d) = target d) ∧
        (∀ d ∈ highCells, γ < W.stableValue (snoc (e.trans u) y hyRoot) s
          (SemScheme.castCell hs.symm d)) := by
  obtain ⟨y, hy, hyRoot, s, hev, hs, hc⟩ :=
    exists_correct_donor C P Q e hvC hvP hC hP X T hsmall hM hu hclass
  have hin : InClass X.ZA (W.stableValue u C) := fun d =>
    (GrowthStableSelectedInput.private_bottom hM hu d.1).trans (hclass d)
  have he (d) (hd : d ∈ exactCells) :=
    Requests.Correct.read_exact X.req hc (X.cap_ne_bot hin) (hexact d hd)
  refine ⟨y, hy, hyRoot, s, hev, hs, he, ?_⟩
  intro d hd
  rcases hhigh d hd with ⟨ht, hm⟩ | ⟨hd', hl⟩
  · exact Requests.Correct.read_high X.req hc ht hm
  · rwa [he d hd']

end
end VaughtConjecture.Knight.GrowthStableCarrierReceiving

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.HollowGrowthCarrier
section _Consolidated_005

/-! # The constructed legal carrier of an acquired hollow-growth input

The model-acquired scalar input now supplies the actual legal scheme on the
private context plus one fresh point, not an interface asserting its existence.
Both original schemes are literal ordered restrictions, and the model-domain
extension uses exactly the installed private occurrence map.

Selected-display stage bounds, physical readback and the model's receiving
application remain separate consumers of this concrete carrier.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.HollowGrowthTemplate.Input
open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan CappedDonor
noncomputable section
universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}
  {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n} {q : S α.1 (n + 1)} {Nmin : ℕ}
  {D : HollowGrowthReference.Data (W := W) t p (donorRequests q) (n + 1) Nmin}
  (I : Input q D)

/-- All attachment, geometry and carrier-legality premises are constructed. -/
abbrev legalCarrier : SemScheme (D.context.arity + 1) :=
  GrowthAttachedCarrier.semScheme D.context.type.scheme q.scheme p.scheme D.face
    I.hvC I.hvP I.hC I.hP I.relative I.attachment I.donor_arity_lt

abbrev privateFace :=
  GrowthAttachedCarrier.privateFace D.context.type.scheme q.scheme p.scheme D.face
    I.hvC I.hvP I.hC I.hP I.relative I.attachment I.donor_arity_lt

abbrev donorFace :=
  GrowthAttachedCarrier.donorFace D.context.type.scheme q.scheme p.scheme D.face
    I.hvC I.hvP I.hC I.hP I.relative I.attachment I.donor_arity_lt

theorem private_visible : Finset.univ.image Fin.castSuccEmb ∈ I.legalCarrier.scheme.plan :=
  GrowthAttachedCarrier.private_visible D.context.type.scheme q.scheme p.scheme D.face
    I.hvC I.hvP I.hC I.hP I.relative I.attachment I.donor_arity_lt

theorem donor_visible : Finset.univ.image (onePointProj D.face) ∈ I.legalCarrier.scheme.plan :=
  GrowthAttachedCarrier.donor_visible D.context.type.scheme q.scheme p.scheme D.face
    I.hvC I.hvP I.hC I.hP I.relative I.attachment I.donor_arity_lt

theorem restrict_private :
    I.legalCarrier.restrictFace Fin.castSuccEmb I.private_visible = D.context.type.scheme :=
  GrowthAttachedCarrier.restrict_private D.context.type.scheme q.scheme p.scheme D.face
    I.hvC I.hvP I.hC I.hP I.relative I.attachment I.donor_arity_lt

theorem restrict_donor :
    I.legalCarrier.restrictFace (onePointProj D.face) I.donor_visible = q.scheme :=
  GrowthAttachedCarrier.restrict_donor D.context.type.scheme q.scheme p.scheme D.face
    I.hvC I.hvP I.hC I.hP I.relative I.attachment I.donor_arity_lt

theorem extendsDomain : ExtendsDomain D.context.type I.legalCarrier :=
  ⟨I.private_visible, I.restrict_private⟩

theorem extendsDomain_cellOf (d : Cell D.context.type.scheme.scheme) :
    I.extendsDomain.cellOf d = I.privateFace.map d :=
  GrowthAttachedCarrier.private_occurrence D.context.type.scheme q.scheme p.scheme D.face
    I.hvC I.hvP I.hC I.hP I.relative I.attachment I.donor_arity_lt d

theorem donor_occurrence (d : Cell q.scheme.scheme) :
    CellScheme.restrictFace.toCell I.legalCarrier.scheme (onePointProj D.face) I.donor_visible
      (SemScheme.castCell I.restrict_donor.symm d) = I.donorFace.map d :=
  GrowthAttachedCarrier.donor_occurrence D.context.type.scheme q.scheme p.scheme D.face
    I.hvC I.hvP I.hC I.hP I.relative I.attachment I.donor_arity_lt d

theorem cap_grade : I.legalCarrier.scheme.grade (I.privateFace.map D.cap) =
    D.context.type.topGrade :=
  (congrArg Prod.snd (I.privateFace.index D.cap)).trans D.cap_grade

/-- Coface consistency retains the actual cap and every reference literally;
the pattern clause is not needed for this fact. -/
theorem coface_private {r : S α.1 (D.context.arity + 1)}
    (hr : r.scheme = I.legalCarrier) (hco : IsCoface D.context.type r)
    (d : Cell D.context.type.scheme.scheme) :
    r.label (SemScheme.castCell hr.symm (I.privateFace.map d)) = D.context.type.label d := by
  obtain ⟨s, v, hb, hv⟩ := r
  dsimp only at hr
  subst s
  rw [← I.extendsDomain_cellOf d]
  exact hco.label_cellOf d

end
end VaughtConjecture.Knight.HollowGrowthTemplate.Input

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.HollowGrowthRealization
section _Consolidated_006

/-! # Generalized saturation on the constructed hollow-growth carrier

The legal domain extends the actual private type, so clause (4)(a)(i)
realizes it directly. No selected display, stage bound or bottom-pattern
request is required for this realization. Coface consistency retains the
whole private face, in particular its top cap. Donor restriction recovers
an actual fresh tuple on the donor's exact scheme.

This file deliberately does not assert that its donor labels are the
requested labels: that is the separate arbitrary-section readback theorem.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.HollowGrowthTemplate.Input
open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan CappedDonor
noncomputable section
universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}
  {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n} {q : S α.1 (n + 1)} {Nmin : ℕ}
  {D : HollowGrowthReference.Data (W := W) t p (donorRequests q) (n + 1) Nmin}
  (I : Input q D)

/-- Actual realization, without a selected-display or pattern hypothesis. -/
theorem realizes_carrier (hM : W.IsModel) :
    W.RealizesSome D.context.tuple D.context.type (GenSatFamily I.legalCarrier) :=
  hM.genSat D.context.tuple D.context.type D.context.eval_eq I.legalCarrier I.extendsDomain

theorem coface_cap_top {r : S α.1 (D.context.arity + 1)}
    (hr : r.scheme = I.legalCarrier) (hco : IsCoface D.context.type r) :
    r.label (SemScheme.castCell hr.symm (I.privateFace.map D.cap)) = ⊤ :=
  (I.coface_private hr hco D.cap).trans D.cap_top

/-- The donor restriction has its literal scheme and installed occurrence
readouts, before any correctness or equality of donor labels is asserted. -/
theorem donor_restriction {r : S α.1 (D.context.arity + 1)}
    (hr : r.scheme = I.legalCarrier) :
    ∃ s : S α.1 (n + 1), typeMap (onePointProj D.face) r = some s ∧
      ∃ he : s.scheme = q.scheme, ∀ d : Cell q.scheme.scheme,
        s.label (SemScheme.castCell he.symm d) =
          r.label (SemScheme.castCell hr.symm (I.donorFace.map d)) := by
  obtain ⟨s, hs, he, hmap⟩ := exists_restriction_with_map (onePointProj D.face)
    I.donor_visible I.restrict_donor I.donorFace.map I.donor_occurrence hr
  refine ⟨s, hs, he, ?_⟩
  intro d
  rw [← hmap d, label_mapCell]

/-- Generalized saturation and exact parent consistency supply an actual
donor tuple, fresh over the public root and on the requested exact scheme.
No equality with the requested labelling is concluded here. -/
theorem exists_donor_occurrence (hM : W.IsModel) :
    ∃ (y : M) (hy : y ∉ Set.range D.context.tuple)
      (r : S α.1 (D.context.arity + 1)) (hr : r.scheme = I.legalCarrier),
      IsCoface D.context.type r ∧
      W.eval (snoc D.context.tuple y hy) = some r ∧
      ∃ (hyRoot : y ∉ Set.range t) (s : S α.1 (n + 1)),
        typeMap (onePointProj D.face) r = some s ∧
        W.eval (snoc t y hyRoot) = some s ∧
        ∃ he : s.scheme = q.scheme, ∀ d : Cell q.scheme.scheme,
          s.label (SemScheme.castCell he.symm d) =
            r.label (SemScheme.castCell hr.symm (I.donorFace.map d)) := by
  obtain ⟨y, hy, r, hr, hco, heval⟩ := I.realizes_carrier hM
  obtain ⟨s, hproj, he, hread⟩ := I.donor_restriction hr
  obtain ⟨hyRoot, _, hev⟩ :=
    restrict_actual_extension hM.consistent D.face D.face_tuple hy heval hproj
  exact ⟨y, hy, r, hr, hco, heval, hyRoot, s, hproj, hev, he, hread⟩

end
end VaughtConjecture.Knight.HollowGrowthTemplate.Input

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.HollowGrowthReadback
section _Consolidated_007

/-! # Exact hollow donor readback on the constructed legal carrier

On the legal carrier of an acquired hollow-growth input, any lawful section retaining the
actual private labels on the installed private occurrences reads the requested donor labels
on every installed donor occurrence, tops included (`donor_readback_of_section`).  This is
the positive-cap theorem `GrowthCappedReadback.full_correct` on the attached boundary:
admission of the recognized state at the activation grade is derived from the section,
its private bottom class is the actual one, and `exact_of_correct` reads the donor.

Every coface of the actual private context on this carrier retains the private labels
(`coface_private`), so its donor face is literally the requested donor
(`coface_donor_readback`). The exact-receiving module composes this with actual donor
occurrence and root descent. No
supplied admission, synchronization, chart or readback hypothesis; no carrier change.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.HollowGrowthTemplate.Input

open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan CappedDonor

noncomputable section

universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}
  {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n} {q : S α.1 (n + 1)} {Nmin : ℕ}
  {D : HollowGrowthReference.Data (W := W) t p (donorRequests q) (n + 1) Nmin}
  (I : Input q D)

/-- **Exact hollow donor readback.**  A lawful section of the legal carrier's rows that
retains the actual private labels reads the requested donor labels on every installed donor
occurrence, tops included. -/
theorem donor_readback_of_section {v : Cell I.legalCarrier.scheme → ExtOrd}
    (hv : RespectsSemantics I.legalCarrier.rows v)
    (hpriv : ∀ d, v (I.privateFace.map d) = D.context.type.label d) (d : Cell q.scheme.scheme) :
    v (I.donorFace.map d) = q.label d := by
  have hc := GrowthCappedReadback.full_correct
    (GrowthAttachedCarrier.boundary D.context.type.scheme q.scheme p.scheme D.face
      I.hvC I.hvP I.hC I.hP)
    I.relative I.attachment
    (GrowthAttachedCarrier.height D.context.type.scheme q.scheme I.relative I.donor_arity_lt)
    (GrowthAttachedCarrier.donor_proper D.context.type.scheme q.scheme D.face I.relative
      I.donor_arity_lt)
    (GrowthAttachedCarrier.private_proper (J := D.context.arity)) _ _ I.donor_arity_lt
    (by omega) hv _ I.actual_inClass (I.relative.cap_ne_bot I.actual_inClass) hpriv
  exact congrFun (I.exact_of_correct hc) d

/-- Every coface of the actual private context on the legal carrier reads the requested
donor literally on its installed donor face. -/
theorem coface_donor_readback {r : S α.1 (D.context.arity + 1)}
    (hr : r.scheme = I.legalCarrier) (hco : IsCoface D.context.type r)
    (d : Cell q.scheme.scheme) :
    r.label (SemScheme.castCell hr.symm (I.donorFace.map d)) = q.label d := by
  have hpriv := I.coface_private hr hco
  obtain ⟨E, v, hb, hv⟩ := r
  dsimp only at hr
  subst E
  exact I.donor_readback_of_section hv hpriv d

end

end VaughtConjecture.Knight.HollowGrowthTemplate.Input

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.HollowGrowthExactReceiving
section _Consolidated_008

/-! # Exact receiving in hollow growth models

An acquired input's legal carrier is realized by generalized saturation.
Coface consistency retains the actual private face, and physical readback
therefore retains every donor label literally, including top. Padding and
restriction give exact one-point receiving over arbitrary realized roots,
the empty root included. No display or stage-bound premise is added.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.HollowGrowthTemplate
open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan CappedDonor
noncomputable section
universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}

namespace Input
variable {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n} {q : S α.1 (n + 1)} {Nmin : ℕ}
  {D : HollowGrowthReference.Data (W := W) t p (donorRequests q) (n + 1) Nmin}
  (I : Input q D)

include I in
/-- The donor scheme and its labelling are both exact. The new point is
fresh even over the acquired private context. -/
theorem receives_exactly (hM : W.IsModel) :
    ∃ (y : M) (_hy : y ∉ Set.range D.context.tuple) (hyRoot : y ∉ Set.range t),
      W.eval (snoc t y hyRoot) = some q := by
  obtain ⟨y, hy, hyRoot, s, heval, he, hc⟩ :=
    GrowthCarrierEvaluation.exists_correct_donor D.context.type q.scheme p.scheme D.face
      I.hvC I.hvP I.hC I.hP I.relative I.attachment I.donor_arity_lt
      W.actualLabelling hM D.context.eval_eq I.actual_inClass
  have hlabel : ∀ d, s.label (SemScheme.castCell he.symm d) = q.label d :=
    congrFun (I.exact_of_correct hc)
  have hsq : s = q := StageType.eq_of_label he hlabel
  have hr : ∃ hyRoot : y ∉ Set.range (D.face.trans D.context.tuple),
      W.eval (snoc (D.face.trans D.context.tuple) y hyRoot) = some q :=
    ⟨hyRoot, hsq ▸ heval⟩
  exact ⟨y, hy, by simpa only [D.face_tuple] using hr⟩

end Input

/-- Positive roots use the acquired input directly, without enlarging the donor. -/
theorem receives_exactly_of_pos (hM : W.IsModel) (hg : W.HasTopGradeGrowth)
    (hh : W.IsHollow) {n : ℕ} (hn : 0 < n) (t : Fin n ↪ M) (p : S α.1 n)
    (hp : W.eval t = some p) (q : S α.1 (n + 1)) (hq : IsCoface p q) :
    ∃ (y : M) (hy : y ∉ Set.range t), W.eval (snoc t y hy) = some q := by
  obtain ⟨D, ⟨I⟩⟩ := acquire q hM hg hh hn hp hq 0
  obtain ⟨y, _, hy, heval⟩ := I.receives_exactly hM
  exact ⟨y, hy, heval⟩

/-- Exact one-point receiving over every actual root, with no root-arity
restriction and no loss at donor tops. -/
theorem receives_exactly (hM : W.IsModel) (hg : W.HasTopGradeGrowth) (hh : W.IsHollow)
    {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n) (hp : W.eval t = some p)
    (q : S α.1 (n + 1)) (hq : IsCoface p q) :
    ∃ (y : M) (hy : y ∉ Set.range t), W.eval (snoc t y hy) = some q := by
  by_cases hn : 0 < n
  · exact receives_exactly_of_pos hM hg hh hn t p hp q hq
  obtain ⟨z, hz, pR, _, _, Q, _, hkeep, D, ⟨I⟩⟩ :=
    acquire_padded hM hg hh t p hp q hq 0
  obtain ⟨y, _, hy, heval⟩ := I.receives_exactly hM
  have he := exactParent_typeMap hM.consistent
    (snoc (snoc t z hz) y hy) Q (FixedHeight.extendFace Fin.castSuccEmb) heval
  rw [donor_tuple] at he
  exact ⟨y, _, he.trans hkeep⟩

end
end VaughtConjecture.Knight.HollowGrowthTemplate

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.HollowGrowthComparison
section _Consolidated_009

/-! # Exact rooted extension and comparison for hollow growth

The constructed exact receiver supplies finite rooted extension and hence
isomorphism of countable hollow growth models at the same stage. This producer
does not depend on seed counting or on a non-hollow prolongation theorem.
The seed-counting applications remain in `HollowGrowthCountability`.

The receiver works over every actual root and imposes no admissibility
restriction, so comparison selects all common actual charts: a requested point
is covered on its side and the finite donor is received exactly over the other
side's chart (`commonChartStepSupply`), and the direct selected-chart consumer
keeps the initial chart as its seed. No core invariant is carried.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.HollowGrowth
open TypeTower KnightRealization Cardinal
noncomputable section
universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}

/-- Arbitrary cores, without any restriction on the candidate top pattern. -/
theorem onePointRootedExtension (hM : W.IsModel) (hg : W.HasTopGradeGrowth)
    (hh : W.IsHollow) {c : ℕ} (core : Fin c ↪ M) :
    OnePointRootedExtensionOver W core (AdmTop α) := by
  intro n t p _ hp q hq _
  obtain ⟨y, hy, he⟩ := HollowGrowthTemplate.receives_exactly hM hg hh t p hp q hq
  exact ⟨snoc t y hy, castSuccEmb_trans_snoc t y hy, he⟩

theorem rootedExtension (hM : W.IsModel) (hg : W.HasTopGradeGrowth)
    (hh : W.IsHollow) {c : ℕ} (core : Fin c ↪ M) :
    RootedExtensionOver W core (AdmTop α) :=
  rootedExtensionOver_of_onePoint hM.consistent (onePointRootedExtension hM hg hh core)

/-- **Finite exact receiving over an actual root.** Every rooted extension of the label of an
actual tuple is realized over that tuple. This is the one-point receiver iterated along visible
one-point enlargements (`rootedExtensionOver_of_onePoint`), with the tuple itself as the root and
the trivial admissibility; no core is carried. -/
theorem receives_finite_exactly (hM : W.IsModel) (hg : W.HasTopGradeGrowth) (hh : W.IsHollow)
    {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n) (hp : W.eval t = some p)
    {N : ℕ} (f : Fin n ↪ Fin N) (P : S α.1 N) (hP : typeMap f P = some p) :
    ∃ u : Fin N ↪ M, f.trans u = t ∧ W.eval u = some P :=
  rootedExtension hM hg hh t t p ⟨Function.Embedding.refl _, Function.Embedding.refl_trans _⟩
    hp f P hP trivial

/-- One side of the hollow chart step: cover a common chart's first tuple together with a
requested point by an actual chart of `V`, then receive that finite donor exactly over the
second tuple in `W`. -/
theorem exists_common_cover {M₁ M₂ : Type w}
    {V : KnightRealization α M₁} {W : KnightRealization α M₂}
    (hcV : V.IsExactParentConsistent) (hvV : V.IsInitialSegmentCovering) (hW : W.IsModel)
    (hgW : W.HasTopGradeGrowth) (hhW : W.IsHollow) {n : ℕ} {t₁ : Fin n ↪ M₁}
    {t₂ : Fin n ↪ M₂} {p : S α.1 n} (h₁ : V.eval t₁ = some p) (h₂ : W.eval t₂ = some p)
    (x : M₁) :
    ∃ (N : ℕ) (f : Fin n ↪ Fin N) (s : Fin N ↪ M₁) (u : Fin N ↪ M₂) (P : S α.1 N),
      f.trans s = t₁ ∧ f.trans u = t₂ ∧ V.eval s = some P ∧ W.eval u = some P ∧
        ∃ i, s i = x := by
  classical
  by_cases hx : x ∈ Set.range t₁
  · obtain ⟨i, hi⟩ := hx
    exact ⟨n, Function.Embedding.refl _, t₁, t₂, p, Function.Embedding.refl_trans _,
      Function.Embedding.refl_trans _, h₁, h₂, i, hi⟩
  · obtain ⟨k, s, hst, hsome⟩ := hvV (snoc t₁ x hx)
    obtain ⟨P, hP⟩ := Option.isSome_iff_exists.mp hsome
    have hft : (Fin.castSuccEmb.trans (Fin.castAddEmb k)).trans s = t₁ := trans_snoc_cover hst
    have htm : typeMap (Fin.castSuccEmb.trans (Fin.castAddEmb k)) P = some p := by
      rw [← exactParent_typeMap hcV s P _ hP, hft]
      exact h₁
    obtain ⟨u, hut, huP⟩ := receives_finite_exactly hW hgW hhW t₂ p h₂ _ P htm
    exact ⟨_, _, s, u, P, hft, hut, hP, huP, cover_mem_range hst⟩

/-- **Every common actual chart absorbs every requested point.** Cover the chart together with
the point on the source side, then receive that finite donor exactly on the other side over the
chart's actual root. -/
theorem commonChartStepSupply {M₁ M₂ : Type w}
    {V : KnightRealization α M₁} {W : KnightRealization α M₂}
    (hV : V.IsModel) (hW : W.IsModel)
    (hgV : V.HasTopGradeGrowth) (hgW : W.HasTopGradeGrowth)
    (hhV : V.IsHollow) (hhW : W.IsHollow) :
    CommonChartStepSupply (A₁ := V) (A₂ := W) := by
  rintro nd (x | y)
  · obtain ⟨N, f, s, u, P, hs, hu, hsP, huP, i, hi⟩ :=
      exists_common_cover hV.consistent hV.covering hW hgW hhW nd.eval₁ nd.eval₂ x
    exact ⟨⟨⟨N, s, u, P, hsP, huP⟩, f, hs, hu, fun x' hx' => ⟨i, hi.trans (Sum.inl.inj hx')⟩,
      fun _ hy => absurd hy Sum.inl_ne_inr⟩⟩
  · obtain ⟨N, f, s, u, P, hs, hu, hsP, huP, i, hi⟩ :=
      exists_common_cover hW.consistent hW.covering hV hgV hhV nd.eval₂ nd.eval₁ y
    exact ⟨⟨⟨N, u, s, P, huP, hsP⟩, f, hu, hs, fun _ hx => absurd hx.symm Sum.inl_ne_inr,
      fun y' hy' => ⟨i, hi.trans (Sum.inr.inj hy')⟩⟩⟩

/-- Every common chart of two countable hollow growth models at the same stage extends to
an isomorphism carrying the one tuple onto the other coordinatewise.

All common actual charts are selected (`commonChartStepSupply`); the direct consumer keeps the
initial chart as its seed, so no core invariant is carried. -/
theorem exists_iso_of_commonChart {M₁ M₂ : Type w} [Countable M₁] [Countable M₂]
    {V : KnightRealization α M₁} {W : KnightRealization α M₂}
    (hV : V.IsModel) (hW : W.IsModel)
    (hgV : V.HasTopGradeGrowth) (hgW : W.HasTopGradeGrowth)
    (hhV : V.IsHollow) (hhW : W.IsHollow) {c : ℕ} (core₁ : Fin c ↪ M₁) (core₂ : Fin c ↪ M₂)
    {s : S α.1 c} (hs₁ : V.eval core₁ = some s) (hs₂ : W.eval core₂ = some s) :
    ∃ e : V.Iso W, ∀ i, e.1 (core₁ i) = core₂ i :=
  exists_iso_of_selectedCommonCharts hV.consistent hW.consistent (fun _ => True)
    ⟨c, core₁, core₂, s, hs₁, hs₂⟩ trivial
    (restrictedCommonChartStepSupply_true (commonChartStepSupply hV hW hgV hgW hhV hhW))

/-- Hollow growth models at the same stage are isomorphic when countable. -/
theorem nonempty_iso {M₁ M₂ : Type w} [Countable M₁] [Countable M₂]
    {V : KnightRealization α M₁} {W : KnightRealization α M₂}
    (hV : V.IsModel) (hW : W.IsModel)
    (hgV : V.HasTopGradeGrowth) (hgW : W.HasTopGradeGrowth)
    (hhV : V.IsHollow) (hhW : W.IsHollow) : Nonempty (V.Iso W) := by
  obtain ⟨sV, hsV⟩ := exists_eval_empty_at hV
  obtain ⟨sW, hsW⟩ := exists_eval_empty_at hW
  have hs : sW = sV := Subsingleton.elim _ _
  subst sW
  obtain ⟨e, -⟩ := exists_iso_of_commonChart hV hW hgV hgW hhV hhW
    Function.Embedding.ofIsEmpty Function.Embedding.ofIsEmpty hsV hsW
  exact ⟨e⟩

end
end VaughtConjecture.Knight.HollowGrowth

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.NonHollowGrowthReceivingCore
section _Consolidated_010

/-! # Positive-root stable receiving before its modelhood applications

Non-hollowness supplies an attained proper stable marker. The constructed
calibration and native template feed the positive-cap physical receiver over
the actual private context. Its independently lawful stable labels satisfy
correctness; modelhood of the stable candidate is not assumed.

The two conclusions remain distinct: non-top donor values are exact, while
donor tops read above the requested threshold. Cap receiving and selected
occurrence supplies are downstream applications, not imports of this producer.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.NonHollowGrowthReceiving
open TypeTower StageType KnightRealization Value ExtOrd
noncomputable section
universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}

/-- Stable receiving over a positive root, with no supplied calibration,
template, admission or physical-correctness hypothesis. -/
theorem receives_positive (hM : W.IsModel) (hh : ¬ W.IsHollow)
    (hg : W.HasTopGradeGrowth) {n : ℕ} (hn : 0 < n)
    (t : Fin n ↪ M) (p : S α.1 n) (hp : W.eval t = some p)
    (q : S α.nextBlock.1 (n + 1)) (hq : IsCoface (stableLiftType hM t p hp) q)
    (γ : Ordinal.{0}) (hγ : γ < α.nextBlock.1) :
    ∃ (y : M) (hy : y ∉ Set.range t) (s : S α.1 (n + 1)),
      W.eval (snoc t y hy) = some s ∧ ∃ he : q.scheme = s.scheme,
        (∀ d, q.label d ≠ ⊤ →
          W.stableValue (snoc t y hy) s (SemScheme.castCell he d) = q.label d) ∧
        (∀ d, q.label d = ⊤ →
          ofOrd γ < W.stableValue (snoc t y hy) s (SemScheme.castCell he d)) := by
  have ha : W.HasInfinityAnchor := Classical.not_not.mp hh
  obtain ⟨k, a, p₀, ha₀, d₀, i, hd₀, hstable⟩ :=
    (hasInfinityAnchor_iff_exists_finite_stable hM).mp ha
  obtain ⟨J, u, C, hC, f, hfu, _, hvP, hP, hvC, hF, X, _, hsmall,
    _, _, ⟨T⟩, hclass, _, hread⟩ :=
    GrowthStableTemplate.exists_input hM hg ha₀ d₀ hd₀ hstable hn hp q hq γ hγ
  have hin : InClass X.ZA C.label := by
    intro d
    rw [hclass]
    rfl
  obtain ⟨y, _, hyRoot, s, hev, he, hc⟩ :=
    GrowthStableCarrierReceiving.exists_correct_donor C q.scheme p.scheme f
      hvC hvP hF hP X T hsmall hM hC hin
  have hy : y ∉ Set.range t := by rwa [hfu] at hyRoot
  have htup : snoc (f.trans u) y hyRoot = snoc t y hy := by
    cases hfu
    rfl
  rw [htup] at hev hc
  exact ⟨y, hy, s, hev, he.symm, hread _ hc⟩

end
end VaughtConjecture.Knight.NonHollowGrowthReceiving

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.CapStableModel
section _Consolidated_011

/-! # Stable modelhood through cap receiving

The source is a model; the stable candidate is only known consistent and covering.
All-donor positive-root receiving supplies its cap requests. Empty roots are
completed by finite singleton attachment, then the four old model clauses follow.
This is the modelhood producer used by `NonHollowGrowthProlongation`; the
selected-family occurrence-package route remains a separate application.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.CapStableModel
open TypeTower StageType KnightRealization Value ExtOrd
universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}

theorem finiteCutReceiving (hM : W.IsModel) (hh : ¬ W.IsHollow)
    (hg : W.HasTopGradeGrowth) : FiniteCutReceiving (stableLift hM) := by
  apply FiniteCutReceiving.of_positive hM.nonempty
    (stableLiftOf_consistent hM.consistent hM.covering)
    (stableLiftOf_covering hM.consistent hM.covering)
  intro n hn t p hp q hqp δ hδ hδα
  obtain ⟨p₀, hp₀, rfl⟩ := stableLift_eval_eq_some hM hp
  obtain ⟨ν, rfl, hν⟩ : ∃ ν : Ordinal.{0}, δ = ofOrd ν ∧ ν < α.nextBlock.1 := by
    rcases ExtOrd.cases δ with rfl | rfl | ⟨ν, rfl⟩
    · exact False.elim (lt_irrefl _ hδ)
    · exact False.elim ((not_lt_of_ge le_top) hδα)
    · exact ⟨ν, rfl, ofOrd_lt_ofOrd.mp hδα⟩
  obtain ⟨y, hy, s, hs, he, hproper, htop⟩ :=
    NonHollowGrowthReceiving.receives_positive hM hh hg hn t p₀ hp₀ q hqp ν hν
  refine ⟨y, hy, stableLiftType hM _ s hs, stableLift_eval_some hM hs, he.symm, ?_⟩
  intro d
  change min (W.stableValue (snoc t y hy) s d) (ofOrd ν) =
    min (q.label (SemScheme.castCell he.symm d)) (ofOrd ν)
  by_cases hd : q.label (SemScheme.castCell he.symm d) = ⊤
  · have hh := htop (SemScheme.castCell he.symm d) hd
    rw [hd, min_eq_right le_top]
    exact min_eq_right hh.le
  · have hh := hproper (SemScheme.castCell he.symm d) hd
    exact congrArg (fun x => min x (ofOrd ν)) hh

/-- Alternative constructed stable modelhood, without assuming the stable candidate
is a model or using its occurrence package as an input. -/
theorem isModel (hM : W.IsModel) (hh : ¬ W.IsHollow) (hg : W.HasTopGradeGrowth) :
    (stableLift hM).IsModel :=
  FiniteCutReceiving.isModel (finiteCutReceiving hM hh hg) hM.nonempty
    (stableLiftOf_consistent hM.consistent hM.covering)
    (stableLiftOf_covering hM.consistent hM.covering)

end VaughtConjecture.Knight.CapStableModel

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.NonHollowGrowthProlongation
section _Consolidated_012

/-! # Non-hollow growth prolongs through cap-native stable modelhood

The stable candidate is consistent and covering before it is known to be a
model. Positive-root stable receiving supplies cap requests; finite attachment
handles the empty root. The general cap-to-model theorem then supplies modelhood.
The literal stable reduct equation gives an actual next-block expansion on the
same carrier, without passing through the selected occurrence package.

The historical theorem names are retained and reexported by
`NonHollowGrowthReceiving`, which keeps the optional selected-donor application.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.NonHollowGrowthReceiving
open TypeTower KnightRealization
universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}

/-- Modelhood of the canonical stable lift from constructed cap receiving,
without assuming stable modelhood or an occurrence supply. -/
theorem stableLift_isModel (hM : W.IsModel) (hh : ¬ W.IsHollow)
    (hg : W.HasTopGradeGrowth) : (KnightRealization.stableLift hM).IsModel :=
  CapStableModel.isModel hM hh hg

/-- An actual next-block model on the same carrier, reducing literally to
the original non-hollow growth model. -/
theorem exists_nextBlock_model (hM : W.IsModel) (hh : ¬ W.IsHollow)
    (hg : W.HasTopGradeGrowth) :
    ∃ V : KnightRealization α.nextBlock M, V.IsModel ∧ V.reduct α.le_nextBlock = W :=
  ⟨KnightRealization.stableLift hM, stableLift_isModel hM hh hg, stableLift_reduct hM⟩

/-- The same expansion at any target equal to the next block; the stage
inequality proof does not affect the literal reduct equation. -/
theorem prolongsToOnIn_of_eq_nextBlock (hM : W.IsModel) (hh : ¬ W.IsHollow)
    (hg : W.HasTopGradeGrowth) {β : LimitStage} (hβ : β = α.nextBlock)
    (hle : α ≤ β) : W.ProlongsToOnIn IsModelClass hle := by
  subst β
  exact exists_nextBlock_model hM hh hg

end VaughtConjecture.Knight.NonHollowGrowthReceiving

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.WholeDonorOrdinarySections
section _Consolidated_013

/-! # Ordinary selected sections over two literal input faces

This is the first scope step for new31, independent of LOW/HIGH catalogues.
The original schemes supply consistency and lawful input sections. The ordinary
grade recursion constructs the output rows and all selected-section receipts.
One fixed external grid and ceiling are used, and support is stated over the two
original occurrence vectors, not over unidentified intermediate coordinates.

This module does not fill missing proper mixed scopes. Inherited-target lifting
is transported, but full mixed-target lifting still needs the scope induction.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.WholeDonorOrdinarySections
open AmalgamationPlan Transform Value ExtOrd SourcePrefixRows OrbitPrefixSupport
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι} {R : Finset (Finset ι)}
variable {m nL nR : ℕ} (I : WholeDonorBoundary.Input A B C R m nL nR)

theorem covered (d : Cell I.boundary) :
    (∃ c, I.leftFace.map c = d) ∨ ∃ c, I.rightFace.map c = d :=
  OrderedFaceBoundaryRows.covered I.leftScheme I.rightScheme I.shared
    R I.isPlan I.leftPlan_le I.rightPlan_le d

/-- The scalar union preserves properness without imposing any visibility
condition on inherited labels. -/
theorem paste_proper {p : Cell I.left.scheme → ExtOrd} {q : Cell I.right.scheme → ExtOrd}
    (htp : ∀ d, p d ≠ ⊤) (htq : ∀ d, q d ≠ ⊤)
    (hroot : ∀ i, p (I.shared.f i) = q (I.shared.g i)) :
    ∀ d, I.paste p q d ≠ ⊤ := by
  intro d
  rcases covered I d with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · exact (I.paste_left p q c) ▸ htp c
  · exact (I.paste_right p q hroot c) ▸ htq c

theorem paste_bound {p : Cell I.left.scheme → ExtOrd} {q : Cell I.right.scheme → ExtOrd}
    {θ : ExtOrd} (hp : ∀ d, p d ≤ θ) (hq : ∀ d, q d ≤ θ)
    (hroot : ∀ i, p (I.shared.f i) = q (I.shared.g i)) :
    ∀ d, I.paste p q d ≤ θ := by
  intro d
  rcases covered I d with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · exact (I.paste_left p q c) ▸ hp c
  · exact (I.paste_right p q hroot c) ▸ hq c

theorem paste_agreement {p p' : Cell I.left.scheme → ExtOrd}
    {q q' : Cell I.right.scheme → ExtOrd} {h : ExtOrd}
    (hr : ∀ i, p (I.shared.f i) = q (I.shared.g i))
    (hr' : ∀ i, p' (I.shared.f i) = q' (I.shared.g i))
    (hp : Agree p p' h) (hq : Agree q q' h) : Agree (I.paste p q) (I.paste p' q') h := by
  intro d
  rcases covered I d with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · exact (congrArg (fun v => min v h) (I.paste_left p q c)).trans
      ((hp c).trans (congrArg (fun v => min v h) (I.paste_left p' q' c)).symm)
  · exact (congrArg (fun v => min v h) (I.paste_right p q hr c)).trans
      ((hq c).trans (congrArg (fun v => min v h) (I.paste_right p' q' hr' c)).symm)

/-- Substitute support by any earlier original-field inventory. This is the
cross-scope version, not just the first two input schemes. -/
theorem paste_supported {X : Type*} {v : X → ExtOrd} {K : ℕ} {G : Set ExtOrd}
    {p : Cell I.left.scheme → ExtOrd} {q : Cell I.right.scheme → ExtOrd}
    (hp : ∀ d, Supported K G v (p d)) (hq : ∀ d, Supported K G v (q d))
    (hroot : ∀ i, p (I.shared.f i) = q (I.shared.g i)) :
    ∀ d, Supported K G v (I.paste p q d) := by
  intro d
  rcases covered I d with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · exact (I.paste_left p q c) ▸ hp c
  · exact (I.paste_right p q hroot c) ▸ hq c

variable (hBA : B ≠ A) (hCA : C ≠ A)

include hBA hCA in
theorem proper_boundary (d : Cell I.boundary) : I.boundary.scope d ≠ A := by
  rcases covered I d with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · intro he
    have hc := I.leftScheme.isPlan.subset_of_mem (I.leftScheme.scope_mem_plan c)
    change (I.leftScheme.cell c).1 ⊆ B at hc
    rw [← I.leftFace.index c] at hc
    change I.boundary.scope (I.leftFace.map c) ⊆ B at hc
    rw [he] at hc
    exact hBA (Finset.Subset.antisymm
      (I.isPlan.subset_of_mem (I.leftPlan_le I.leftScheme.isPlan.domain_mem)) hc)
  · intro he
    have hc := I.rightScheme.isPlan.subset_of_mem (I.rightScheme.scope_mem_plan c)
    change (I.rightScheme.cell c).1 ⊆ C at hc
    rw [← I.rightFace.index c] at hc
    change I.boundary.scope (I.rightFace.map c) ⊆ C at hc
    rw [he] at hc
    exact hCA (Finset.Subset.antisymm
      (I.isPlan.subset_of_mem (I.rightPlan_le I.rightScheme.isPlan.domain_mem)) hc)

variable (n : ℕ) (hA : n + 3 ≤ A.card)

abbrev carrier := CanonicalRecursiveContract.carrier I.rows n hA
abbrev original := CanonicalRecursiveContract.boundary I.rows n hA
abbrev rows := CanonicalRecursiveSemantics.rows I.rows (proper_boundary I hBA hCA) n hA

theorem consistent : (rows I hBA hCA n hA).IsConsistent :=
  CanonicalRecursiveSemantics.consistent I.rows (proper_boundary I hBA hCA) I.consistent n hA

/-- Every new full-scope row is short at its own grade; no such assertion
is made about the inherited rows. -/
theorem new_short (c : Cell (carrier I n hA)) (hc : (carrier I n hA).scope c = A)
    (d : (carrier I n hA).below ((carrier I n hA).cell c)) :
    SharpWitnessComposition.Short ((carrier I n hA).grade c) ((rows I hBA hCA n hA).E c d) :=
  (CanonicalRecursiveSemantics.state I.rows (proper_boundary I hBA hCA) n hA).full_short c hc d

theorem original_row (c : Cell I.boundary) (d : I.boundary.below (I.boundary.cell c)) :
    (rows I hBA hCA n hA).E (original I n hA c)
      ⟨original I n hA d.1, by
        rw [CanonicalRecursiveInventory.boundary_cell, CanonicalRecursiveInventory.boundary_cell]
        exact d.2⟩ = I.rows.E c d :=
  CanonicalRecursiveLiteralRows.row I.rows (proper_boundary I hBA hCA) n hA c d

variable {p : Cell I.left.scheme → ExtOrd} {q : Cell I.right.scheme → ExtOrd}
variable (hp : RespectsSemantics I.left.rows p) (hq : RespectsSemantics I.right.rows q)
variable (hr : ∀ i, p (I.shared.f i) = q (I.shared.g i))
variable (htp : ∀ d, p d ≠ ⊤) (htq : ∀ d, q d ≠ ⊤)

/-- A specified operator, not a choice of an existential amalgamation witness. -/
def sectionOf (G : Finset ExtOrd) (θ : ExtOrd) : Cell (carrier I n hA) → ExtOrd :=
  (CanonicalRecursiveSemantics.state I.rows (proper_boundary I hBA hCA) n hA).sectionOf hA
    ((I.paste_respects hp hq hr).toBelow (A, A.card))
    (paste_proper I htp htq hr) G θ

variable {G : Finset ExtOrd} {θ : ExtOrd}
variable (hG : ∀ z ∈ G, SelfVis (n + 3) z) (hθ : SelfVis (n + 3) θ)

include hG hθ in
theorem section_boundary (d : Cell I.boundary) :
    sectionOf I hBA hCA n hA hp hq hr htp htq G θ (original I n hA d) = I.paste p q d :=
  (CanonicalRecursiveSemantics.state I.rows (proper_boundary I hBA hCA) n hA).section_boundary
    hA _ _ hG hθ d

include hG hθ in
theorem section_left (d : Cell I.left.scheme) :
    sectionOf I hBA hCA n hA hp hq hr htp htq G θ
      (original I n hA (I.leftFace.map d)) = p d :=
  (section_boundary I hBA hCA n hA hp hq hr htp htq hG hθ _).trans (I.paste_left p q d)

include hG hθ in
theorem section_right (d : Cell I.right.scheme) :
    sectionOf I hBA hCA n hA hp hq hr htp htq G θ
      (original I n hA (I.rightFace.map d)) = q d :=
  (section_boundary I hBA hCA n hA hp hq hr htp htq hG hθ _).trans
    (I.paste_right p q hr d)

include hG hθ in
theorem section_lawful : RespectsSemantics (rows I hBA hCA n hA)
    (sectionOf I hBA hCA n hA hp hq hr htp htq G θ) := by
  have hl :=
    (CanonicalRecursiveSemantics.state I.rows (proper_boundary I hBA hCA) n hA).section_lawful
      hA ((I.paste_respects hp hq hr).toBelow (A, A.card))
      (paste_proper I htp htq hr) hG hθ
  exact hl.toRespects (fun d =>
    ⟨(carrier I n hA).isPlan.subset_of_mem ((carrier I n hA).scope_mem_plan d),
      ((carrier I n hA).grade_le_card_scope d).trans (Finset.card_le_card
        ((carrier I n hA).isPlan.subset_of_mem ((carrier I n hA).scope_mem_plan d)))⟩)

include hθ in
theorem section_bound (hbp : ∀ d, p d ≤ θ) (hbq : ∀ d, q d ≤ θ)
    (d : Cell (carrier I n hA)) :
    sectionOf I hBA hCA n hA hp hq hr htp htq G θ d ≤ θ :=
  (CanonicalRecursiveSemantics.state I.rows (proper_boundary I hBA hCA) n hA).section_bound
    hA _ _ hθ (paste_bound I hbp hbq hr) d

include hθ in
theorem section_proper (hbp : ∀ d, p d ≤ θ) (hbq : ∀ d, q d ≤ θ) (hθtop : θ ≠ ⊤)
    (d : Cell (carrier I n hA)) :
    sectionOf I hBA hCA n hA hp hq hr htp htq G θ d ≠ ⊤ :=
  ne_top_of_le_ne_top hθtop (section_bound I hBA hCA n hA hp hq hr htp htq hθ hbp hbq d)

/-- Complete output support can be flattened to the inventory before either
input face was constructed. The grid is fixed, not enlarged with auxiliaries. -/
theorem section_supported_original {X : Type*} {v : X → ExtOrd} {K : ℕ}
    (hK : n + 3 ≤ K) (hGK : ∀ z ∈ G, SelfVis K z) (hθG : θ ∈ G)
    (hsp : ∀ d, Supported K (G : Set ExtOrd) v (p d))
    (hsq : ∀ d, Supported K (G : Set ExtOrd) v (q d))
    (d : Cell (carrier I n hA)) :
    Supported K (G : Set ExtOrd) v (sectionOf I hBA hCA n hA hp hq hr htp htq G θ d) :=
  ((CanonicalRecursiveSemantics.state I.rows (proper_boundary I hBA hCA) n hA).section_supported
    hA _ _ hK hθG d).substitute hGK (paste_supported I hsp hsq hr)

/-- In the first scope the support inventory is exactly the two original vectors. -/
theorem section_supported {K : ℕ} (hK : n + 3 ≤ K)
    (hGK : ∀ z ∈ G, SelfVis K z) (hθG : θ ∈ G) (d : Cell (carrier I n hA)) :
    Supported K (G : Set ExtOrd) (Sum.elim p q)
      (sectionOf I hBA hCA n hA hp hq hr htp htq G θ d) :=
  section_supported_original I hBA hCA n hA hp hq hr htp htq hK hGK hθG
    (fun c => supported_field K (G : Set ExtOrd) (Sum.elim p q) (.inl c))
    (fun c => supported_field K (G : Set ExtOrd) (Sum.elim p q) (.inr c)) d

include hG hθ in
/-- Agreement is on every actual output coordinate, at fixed outer parameters. -/
theorem section_agreement {p' : Cell I.left.scheme → ExtOrd}
    {q' : Cell I.right.scheme → ExtOrd}
    (hp' : RespectsSemantics I.left.rows p') (hq' : RespectsSemantics I.right.rows q')
    (hr' : ∀ i, p' (I.shared.f i) = q' (I.shared.g i))
    (htp' : ∀ d, p' d ≠ ⊤) (htq' : ∀ d, q' d ≠ ⊤)
    {h : ExtOrd} (hh : h ∈ G) (hhθ : h ≤ θ) (hap : Agree p p' h) (haq : Agree q q' h) :
    Agree (sectionOf I hBA hCA n hA hp hq hr htp htq G θ)
      (sectionOf I hBA hCA n hA hp' hq' hr' htp' htq' G θ) h :=
  CanonicalRecursiveSemantics.selected_agreement I.rows (proper_boundary I hBA hCA) n hA
    hA _ _ _ _ hG hθ hh hhθ (paste_agreement I hr hr' hap haq)

end
end VaughtConjecture.Knight.WholeDonorOrdinarySections

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.OrdinaryReceivingSources
section _Consolidated_014

/-! # Ordinary catalogue sources on the literal two-face boundary

All fields are present at the final cutoff. Admission therefore supplies two
lawful whole input sections, agreeing on the literal common face. Pasting them
uses the actual ordered boundary; no auxiliary agreement or lawful extension
is assumed. The face identification below is purely an occurrence equation.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryReceivingSources
open Transform Value ExtOrd AmalgamationPlan CappedDonor CappedDonor.Ref
open OrdinaryFinalCatalogue SourcePrefixRows OrbitPrefixSupport
noncomputable section

variable {I : Type*} [Fintype I] {nP N : ℕ}
variable {P : SemScheme (nP + 1)} {C : SemScheme N} (R : Ref I nP N N P C)

theorem private_lawful (a : OrdinaryFinalCatalogue.Member R) :
    RespectsSemantics C.rows (fun d => a.val (.priv d)) := by
  obtain ⟨st, hs, -, -, he⟩ := a.property.2
  have h := hs.v_respects.toRespects (fun d => (present_priv_iff N d).mpr (gradeC_le d))
  convert h using 1
  funext d
  rw [← he, profile_present]
  rfl

theorem request_lawful (a : OrdinaryFinalCatalogue.Member R) :
    RespectsSemantics P.rows (fun d => a.val (.req d)) := by
  obtain ⟨st, hs, -, -, he⟩ := a.property.2
  have h := hs.u_respects.toRespects (fun d => (present_req_iff N d).mpr (req_grade_le R d))
  convert h using 1
  funext d
  rw [← he, profile_present]
  rfl

theorem face_agreement (a : OrdinaryFinalCatalogue.Member R) (d : P.scheme.below (R.A, R.KA)) :
    a.val (.priv (R.face d).1) = a.val (.req d.1) := by
  obtain ⟨st, hs, -, -, he⟩ := a.property.2
  rw [← he, profile_present, profile_present]
  exact (hs.face d (req_grade_le R d.1)).symm

variable {ι : Type*} [DecidableEq ι] {A B T : Finset ι} {plan : Finset (Finset ι)}
variable (W : WholeDonorBoundary.Input A B T plan nP N (nP + 1))
variable (R : Ref I nP N N W.right W.left)
variable (hface : ∀ i : Cell W.common.scheme,
  ∃ d : W.right.scheme.below (R.A, R.KA),
    d.1 = W.shared.g i ∧ (R.face d).1 = W.shared.f i)

include hface in
theorem shared (a : OrdinaryFinalCatalogue.Member R) (i : Cell W.common.scheme) :
    a.val (.priv (W.shared.f i)) = a.val (.req (W.shared.g i)) := by
  obtain ⟨d, hd, he⟩ := hface i
  rw [← hd, ← he]
  exact face_agreement R a d

def boundary (a : OrdinaryFinalCatalogue.Member R) : Cell W.boundary → ExtOrd :=
  W.paste (fun d => a.val (.priv d)) (fun d => a.val (.req d))

theorem boundary_private (a : OrdinaryFinalCatalogue.Member R) (d : Cell W.left.scheme) :
    boundary W R a (W.leftFace.map d) = a.val (.priv d) :=
  W.paste_left _ _ d

include hface in
theorem boundary_request (a : OrdinaryFinalCatalogue.Member R) (d : Cell W.right.scheme) :
    boundary W R a (W.rightFace.map d) = a.val (.req d) :=
  W.paste_right _ _ (shared W R hface a) d

include hface in
theorem boundary_lawful (a : OrdinaryFinalCatalogue.Member R) :
    RespectsSemantics W.rows (boundary W R a) :=
  W.paste_respects (private_lawful R a) (request_lawful R a) (shared W R hface a)

include hface in
theorem boundary_bound (a : OrdinaryFinalCatalogue.Member R) (d : Cell W.boundary) :
    boundary W R a d ≤ CanonicalFieldLayer.ceiling N (Field W.right W.left) :=
  WholeDonorOrdinarySections.paste_bound W (fun _ => member_bound R a _)
    (fun _ => member_bound R a _) (shared W R hface a) d

include hface in
theorem boundary_agreement {a b : OrdinaryFinalCatalogue.Member R} {h : ExtOrd}
    (hab : Agree a.val b.val h) :
    Agree (boundary W R a) (boundary W R b) h :=
  WholeDonorOrdinarySections.paste_agreement W (shared W R hface a) (shared W R hface b)
    (fun _ => hab _) (fun _ => hab _)

include hface in
theorem boundary_field (a : OrdinaryFinalCatalogue.Member R) (d : Cell W.boundary) :
    ∃ f : Field W.right W.left, boundary W R a d = a.val f := by
  rcases WholeDonorOrdinarySections.covered W d with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · exact ⟨.priv c, boundary_private W R a c⟩
  · exact ⟨.req c, boundary_request W R hface a c⟩

include hface in
theorem boundary_support (a : OrdinaryFinalCatalogue.Member R) (G : Set ExtOrd)
    (d : Cell W.boundary) :
    Supported N G a.val (boundary W R a d) := by
  obtain ⟨f, hf⟩ := boundary_field W R hface a d
  rw [hf]
  exact supported_field N G a.val f

end
end VaughtConjecture.Knight.OrdinaryReceivingSources

end

end _Consolidated_014

-- Source: VaughtConjecture.Knight.WholeDonorOrdinaryLift
section _Consolidated_015

/-! # Ordinary scope lifting from the actual legal input faces

Derive the semantic inputs to the grade recurrence from two compatible legal
schemes, on the same rows used by `WholeDonorOrdinarySections`. In the two-facet
case this gives unrestricted lifting through the constructed height, not an
existential replacement carrier. It does not yet iterate over missing scopes.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.WholeDonorOrdinaryLift
open AmalgamationPlan Transform Value ExtOrd CoatomBoundaryExtension
open WholeDonorOrdinarySections
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι} {R : Finset (Finset ι)}
variable {m nL nR : ℕ} (I : WholeDonorBoundary.Input A B C R m nL nR)
variable (hBA : B ≠ A) (hCA : C ≠ A)

theorem left_mem : B ∈ I.boundary.plan :=
  I.leftPlan_le I.leftScheme.isPlan.domain_mem

theorem right_mem : C ∈ I.boundary.plan :=
  I.rightPlan_le I.rightScheme.isPlan.domain_mem

theorem overlap_mem : B ∩ C ∈ I.boundary.plan := by
  apply I.leftPlan_le
  exact Finset.mem_image.mpr ⟨_, I.visibleLeft, I.intersection⟩

variable (n : ℕ) (hA : n + 3 ≤ A.card)

def leftFace : ExactSemanticFace I.leftRows (rows I hBA hCA n hA) :=
  CanonicalRecursiveFace.face I.leftFace
    (fun h => hBA (Finset.Subset.antisymm (I.isPlan.subset_of_mem (left_mem I)) h))
    (proper_boundary I hBA hCA) n hA

def rightFace : ExactSemanticFace I.rightRows (rows I hBA hCA n hA) :=
  CanonicalRecursiveFace.face I.rightFace
    (fun h => hCA (Finset.Subset.antisymm (I.isPlan.subset_of_mem (right_mem I)) h))
    (proper_boundary I hBA hCA) n hA

theorem left_order : StrictMono (leftFace I hBA hCA n hA).map :=
  CanonicalRecursiveFace.map_order I.leftFace _ _ n hA I.left_order

theorem right_order : StrictMono (rightFace I hBA hCA n hA).map :=
  CanonicalRecursiveFace.map_order I.rightFace _ _ n hA I.right_order

theorem coded : (rows I hBA hCA n hA).IsCoded :=
  CanonicalRecursiveCoding.coded I.rows (proper_boundary I hBA hCA) I.coded n hA

/-- The final-grade geometry on the actual inventory: when the private scope
has size N and the donor is smaller, all grade-N owners are literal private
full-scope owners. No row of an absent private owner is used in this argument. -/
theorem final_grade_private {N : ℕ} (hN : n + 3 < N) (hB : B.card = N) (hC : C.card < N)
    (d : Cell (carrier I n hA)) (hd : (carrier I n hA).grade d = N) :
    (carrier I n hA).cell d = (B, N) := by
  rcases RecursiveSourceCarrier.classify I.boundary (CanonicalRecursiveInventory.Profile I.rows)
    (n + 3) hA d with ⟨d, rfl⟩ | ⟨j, _, hj, he⟩
  · have hg : I.boundary.grade d = N := by
      change ((carrier I n hA).cell (original I n hA d)).2 = N at hd
      rw [CanonicalRecursiveInventory.boundary_cell] at hd
      exact hd
    rw [CanonicalRecursiveInventory.boundary_cell]
    rcases covered I d with ⟨c, rfl⟩ | ⟨c, rfl⟩
    · have hs : I.leftScheme.scope c ⊆ B :=
        I.leftScheme.isPlan.subset_of_mem (I.leftScheme.scope_mem_plan c)
      have hc : N ≤ (I.leftScheme.scope c).card := by
        have he : I.leftScheme.grade c = N :=
          (congrArg Prod.snd (I.leftFace.index c)).symm.trans hg
        exact he ▸ I.leftScheme.grade_le_card_scope c
      have he := Finset.eq_of_subset_of_card_le hs (hB.trans_le hc)
      exact (I.leftFace.index c).trans (Prod.ext he
        ((congrArg Prod.snd (I.leftFace.index c)).symm.trans hg))
    · have he : I.rightScheme.grade c = N :=
        (congrArg Prod.snd (I.rightFace.index c)).symm.trans hg
      have hc := (I.rightScheme.grade_le_card_scope c).trans (Finset.card_le_card
        (I.rightScheme.isPlan.subset_of_mem (I.rightScheme.scope_mem_plan c)))
      exact (Nat.not_le_of_gt hC (he ▸ hc)).elim
  · have he' : j = N := (congrArg Prod.snd he).symm.trans hd
    exact (Nat.not_le_of_gt hN (he' ▸ hj)).elim

variable {CI BJ : Finset ι × ℕ}

/-- Every target contained in either input retains that input's original-cap
lifting, including equality of indices and arbitrary lawful local ambients. -/
theorem inherited_lift (hCI : CI ∈ Plan.gradedPlan R) (hBJ : BJ ∈ Plan.gradedPlan R)
    (h : GradedLe CI BJ) (hscope : BJ.1 ⊆ B ∨ BJ.1 ⊆ C) :
    CappedLift (rows I hBA hCA n hA) h := by
  have hn : ¬ A ⊆ BJ.1 := by
    intro ha
    rcases hscope with hb | hc
    · exact hBA (Finset.Subset.antisymm (I.isPlan.subset_of_mem (left_mem I)) (ha.trans hb))
    · exact hCA (Finset.Subset.antisymm (I.isPlan.subset_of_mem (right_mem I)) (ha.trans hc))
  apply CanonicalRecursiveBoundaryTransport.proper_lift I.rows
    (proper_boundary I hBA hCA) n hA h hn
  by_cases he : CI = BJ
  · subst BJ; exact lift_refl
  · exact I.inherited_lift hCI hBJ h he hscope

variable (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C)

include hcover in
theorem old_lifts : CanonicalCoatomBountiful.OldLifts I.rows := by
  intro CI BJ hCI hBJ hBJne h
  by_cases he : CI = BJ
  · subst BJ; exact lift_refl
  · exact I.inherited_lift hCI hBJ h he (hcover BJ.1 (Plan.mem_gradedPlan.mp hBJ).1 hBJne)

include hcover in
/-- Proper owner existence is supplied by input completeness, not a new
completeness assumption about the prospective ordinary output. -/
theorem proper_complete {S : Finset ι} (hS : S ∈ I.boundary.plan) (hSA : S ≠ A)
    {j : ℕ} (hj : 0 < j) (hjS : j ≤ S.card) : ∃ d, I.boundary.cell d = (S, j) := by
  change S ∈ R at hS
  exact (I.occupied_iff (J := (S, j)) (Plan.mem_gradedPlan.mpr ⟨hS, hj, hjS⟩)).mpr
    (hcover S hS hSA)

include hcover in
theorem complete_through (J : Finset ι × ℕ)
    (hJ : J ∈ Plan.gradedPlan (carrier I n hA).plan) (hj : J.2 ≤ n + 3) :
    ∃ d, (carrier I n hA).cell d = J :=
  CanonicalRecursiveCoverage.complete_through I.rows (n + 3) hA
    (fun _ hJ hJA => proper_complete I hcover (Plan.mem_gradedPlan.mp hJ).1 hJA
      (Plan.mem_gradedPlan.mp hJ).2.1 (Plan.mem_gradedPlan.mp hJ).2.2) J hJ hj

include hcover in
/-- Constructed initialization and recurrence on these exact rows. Both input
facets must reach the constructed height; no same-grade owner is fabricated. -/
theorem ready (hBcard : n + 3 ≤ B.card) (hCcard : n + 3 ≤ C.card) :
    CanonicalRecursiveRecurrence.Ready I.rows (proper_boundary I hBA hCA) n hA :=
  CanonicalRecursiveInitialized.ready I.rows (proper_boundary I hBA hCA) I.consistent
    (old_lifts I hcover) (left_mem I) (right_mem I) hBA hCA (overlap_mem I) hcover n hA
    hBcard hCcard (fun _ hS hSA _ hj hjS _ => proper_complete I hcover hS hSA hj hjS)

include hcover in
/-- No serving controller, prescribed-owner alignment, selected-ambient
assumption or output-lawfulness hypothesis remains in this actual scope lift. -/
theorem lift (hBcard : n + 3 ≤ B.card) (hCcard : n + 3 ≤ C.card)
    (hCI : CI ∈ Plan.gradedPlan R) (hBJ : BJ ∈ Plan.gradedPlan R)
    (h : GradedLe CI BJ) (hgrade : BJ.2 ≤ n + 3) :
    CappedLift (rows I hBA hCA n hA) h :=
  CanonicalRecursiveInitialized.lift I.rows (proper_boundary I hBA hCA) I.consistent
    (old_lifts I hcover) (left_mem I) (right_mem I) hBA hCA (overlap_mem I) hcover n hA
    hBcard hCcard (fun _ hS hSA _ hj hjS _ => proper_complete I hcover hS hSA hj hjS)
    hCI hBJ h hgrade

end
end VaughtConjecture.Knight.WholeDonorOrdinaryLift

end

end _Consolidated_015

-- Source: VaughtConjecture.Knight.WholeDonorSmallScopes
section _Consolidated_016

/-! # The actual height-one and height-two ordinary scope steps

Generalize the small seeds to placed legal input faces. Each lifting premise is
derived from those inputs. The selected operators use the existing rows and a
fixed external grid and ceiling; neither auxiliary values nor a chosen ambient
are substituted for arbitrary lawful lifting inputs.

These are local scope operations. Relocation into a larger ambient inventory and
iteration over an attached plan remain separate from these theorems.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.WholeDonorSmallScopes
open AmalgamationPlan Transform Value ExtOrd SourcePrefixRows OrbitPrefixSupport
open WholeDonorOrdinarySections WholeDonorOrdinaryLift
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι} {R : Finset (Finset ι)}
variable {m nL nR : ℕ} (I : WholeDonorBoundary.Input A B C R m nL nR)
variable (hBA : B ≠ A) (hCA : C ≠ A)

include hBA hCA in
/-- Proper boundary geometry supplies the predecessor height in completed scopes. -/
theorem boundary_grade {k : ℕ} (hA : A.card ≤ k + 1) (d : Cell I.boundary) :
    I.boundary.grade d ≤ k := by
  have hs := I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan d)
  have hc := Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr
    ⟨hs, proper_boundary I hBA hCA d⟩)
  have hg := I.boundary.grade_le_card_scope d
  omega

-- The same bottom catalogue member used by SmallCoatomSeeds, with arbitrary
-- placed point and field inventories rather than fixed Fin 2 geometry.
private def bottomProfile {X : Type*} [Fintype X] (j : ℕ) (occ : Cell I.boundary → X) :
    CanonicalFieldLayer.Profile I.rows j X occ := by
  refine ⟨fun _ => ⊥, ⟨?_, ?_, ?_⟩, rfl, fun _ => bot_ne_top⟩
  · intro d
    exact (extVisibilityReplace_bot _ _).symm
  · intro c
    simpa only [Function.comp_apply, min_self] using TransformsTo.to_bot (I.rows.E c)
  · intro _ b _ _
    exact ⟨b, rfl, le_rfl⟩

section One
variable (hA : 1 ≤ A.card) (hg : ∀ d : Cell I.boundary, I.boundary.grade d ≤ 1)

abbrev oneCarrier := CanonicalOneCoatom.scheme I.rows hA
abbrev oneRows := CanonicalOneCoatom.rows I.rows hA (proper_boundary I hBA hCA) hg
abbrev oneOld := CanonicalOneCoatom.old I.rows hA

theorem one_consistent : (oneRows I hBA hCA hA hg).IsConsistent :=
  CanonicalFieldLayer.consistent I.rows 1 (Cell I.boundary) id (by decide) hA
    (proper_boundary I hBA hCA) hg I.consistent

theorem one_coded : (oneRows I hBA hCA hA hg).IsCoded :=
  CanonicalSeedCoding.fieldLayer I.rows 1 (Cell I.boundary) id (by decide) hA
    (proper_boundary I hBA hCA) hg I.coded

include hBA hCA hg in
theorem one_grade (d : Cell (oneCarrier I hA)) : (oneCarrier I hA).grade d ≤ 1 :=
  (CanonicalFieldLayer.data I.rows 1 (Cell I.boundary) id (by decide) hA
    (proper_boundary I hBA hCA) hg).max_grade d

theorem one_row (c : Cell I.boundary) (d : I.boundary.below (I.boundary.cell c)) :
    (oneRows I hBA hCA hA hg).E (oneOld I hA c)
      (CanonicalFieldLayer.ownerEquiv I.rows 1 (Cell I.boundary) id (by decide) hA
        (proper_boundary I hBA hCA) c d) = I.rows.E c d :=
  CanonicalFieldLayer.inherited_row I.rows 1 (Cell I.boundary) id (by decide) hA
    (proper_boundary I hBA hCA) hg c d

theorem one_short (c : Cell (oneCarrier I hA)) (hc : (oneCarrier I hA).scope c = A)
    (d : (oneCarrier I hA).below ((oneCarrier I hA).cell c)) :
    SharpWitnessComposition.Short ((oneCarrier I hA).grade c)
      ((oneRows I hBA hCA hA hg).E c d) :=
  CanonicalFieldLayer.full_source_short I.rows 1 (Cell I.boundary) id (by decide) hA
    (proper_boundary I hBA hCA) hg c hc d

theorem one_bountiful (hB : 1 ≤ B.card) (hC : 1 ≤ C.card)
    (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C) :
    (oneRows I hBA hCA hA hg).IsBountiful :=
  CanonicalOneCoatom.bountiful I.rows hA (proper_boundary I hBA hCA) hg
    (old_lifts I hcover) (left_mem I) (right_mem I) hBA hCA hB hC (overlap_mem I)
    hcover (fun _ hS hSA hSc => proper_complete I hcover hS hSA (by decide) hSc)

theorem one_complete_through
    (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C) (J : Finset ι × ℕ)
    (hJ : J ∈ Plan.gradedPlan (oneCarrier I hA).plan) (hj : J.2 ≤ 1) :
    ∃ d, (oneCarrier I hA).cell d = J := by
  have hj1 : J.2 = 1 := by have := (Plan.mem_gradedPlan.mp hJ).2.1; omega
  by_cases hs : J.1 = A
  · let q := bottomProfile I 1 id
    exact ⟨(CanonicalFieldLayer.controller I.rows 1 (Cell I.boundary) id
      (by decide) hA q).1,
      (CanonicalFieldLayer.controller I.rows 1 (Cell I.boundary) id
        (by decide) hA q).2.trans (Prod.ext hs.symm hj1.symm)⟩
  · have hm := Plan.mem_gradedPlan.mp hJ
    obtain ⟨d, hd⟩ := proper_complete I hcover hm.1 hs hm.2.1 hm.2.2
    exact ⟨oneOld I hA d, (SourceLayerCarrier.cell_toCell _ _ _ _ _ (.inl d)).trans hd⟩

/-- Independent section supply includes literal top, unlike the proper-profile
selected renderer below. -/
theorem one_exists_whole {p : Cell I.boundary → ExtOrd} (hp : RespectsSemantics I.rows p) :
    ∃ r, RespectsSemantics (oneRows I hBA hCA hA hg) r ∧ ∀ d, r (oneOld I hA d) = p d :=
  CanonicalOneCoatom.exists_whole I.rows hA (proper_boundary I hBA hCA) hg hp

variable {p : Cell I.boundary → ExtOrd} (hp : RespectsSemantics I.rows p) (ht : ∀ d, p d ≠ ⊤)

def oneSection (G : Finset ExtOrd) (θ : ExtOrd) : Cell (oneCarrier I hA) → ExtOrd :=
  CanonicalFieldLayer.sectionOf I.rows 1 (Cell I.boundary) id (by decide) hA
    (proper_boundary I hBA hCA) hg hp ht G θ

variable {G : Finset ExtOrd} {θ : ExtOrd}

theorem one_readback (hG : ∀ z ∈ G, SelfVis 1 z) (hθ : SelfVis 1 θ) (d : Cell I.boundary) :
    oneSection I hBA hCA hA hg hp ht G θ (oneOld I hA d) = p d :=
  CanonicalFieldLayer.section_old I.rows 1 (Cell I.boundary) id (by decide) hA
    (proper_boundary I hBA hCA) hg hp ht hG hθ d

theorem one_lawful (hG : ∀ z ∈ G, SelfVis 1 z) (hθ : SelfVis 1 θ) :
    RespectsSemantics (oneRows I hBA hCA hA hg) (oneSection I hBA hCA hA hg hp ht G θ) :=
  CanonicalFieldLayer.section_lawful I.rows 1 (Cell I.boundary) id (by decide) hA
    (proper_boundary I hBA hCA) hg hp ht hG hθ

theorem one_bound (hθ : SelfVis 1 θ) (hb : ∀ d, p d ≤ θ) (d : Cell (oneCarrier I hA)) :
    oneSection I hBA hCA hA hg hp ht G θ d ≤ θ :=
  CanonicalFieldLayer.section_bound I.rows 1 (Cell I.boundary) id (by decide) hA
    (proper_boundary I hBA hCA) hg hp ht hθ hb d

theorem one_supported {X : Type*} {v : X → ExtOrd} {K : ℕ}
    (hK : 1 ≤ K) (hG : ∀ z ∈ G, SelfVis K z) (hθ : θ ∈ G)
    (hs : ∀ d, Supported K (G : Set ExtOrd) v (p d)) (d : Cell (oneCarrier I hA)) :
    Supported K (G : Set ExtOrd) v (oneSection I hBA hCA hA hg hp ht G θ d) :=
  (CanonicalFieldLayer.section_supported I.rows 1 (Cell I.boundary) id (by decide) hA
    (proper_boundary I hBA hCA) hg hp ht hK hθ d).substitute hG hs

theorem one_agreement {q : Cell I.boundary → ExtOrd} (hq : RespectsSemantics I.rows q)
    (htq : ∀ d, q d ≠ ⊤) {γ : ExtOrd} (hG : ∀ z ∈ G, SelfVis 1 z) (hθ : SelfVis 1 θ)
    (hγ : γ ∈ G) (hγθ : γ ≤ θ) (hag : Agree p q γ) :
    Agree (oneSection I hBA hCA hA hg hp ht G θ) (oneSection I hBA hCA hA hg hq htq G θ) γ :=
  CanonicalFieldLayer.section_agreement I.rows 1 (Cell I.boundary) id (by decide) hA
    (proper_boundary I hBA hCA) hg hp ht hq htq hG hθ hγ hγθ hag

end One

section Two
variable (hA : 2 ≤ A.card) (hg : ∀ d : Cell I.boundary, I.boundary.grade d ≤ 2)

abbrev twoCarrier := CanonicalPairLocalSections.carrier I.rows hA
abbrev twoRows := CanonicalPairLocalSections.semantics I.rows hA (proper_boundary I hBA hCA)
abbrev twoOld := CanonicalPairLocalSections.original I.rows hA

theorem two_consistent : (twoRows I hBA hCA hA).IsConsistent :=
  CanonicalPairBoundary.consistent I.rows 1 2 (by decide) (by omega) (by decide) hA
    (proper_boundary I hBA hCA) (by decide) I.consistent

theorem two_coded : (twoRows I hBA hCA hA).IsCoded :=
  CanonicalSeedCoding.pair I.rows hA (proper_boundary I hBA hCA) I.coded

include hg in
theorem two_grade (d : Cell (twoCarrier I hA)) : (twoCarrier I hA).grade d ≤ 2 :=
  CanonicalRecursiveCoverage.grade_bound I.rows 2 hA hg d

theorem two_row (c : Cell I.boundary) (d : I.boundary.below (I.boundary.cell c)) :
    (twoRows I hBA hCA hA).E (twoOld I hA c)
      ⟨twoOld I hA d.1, by
        simpa only [twoOld, CanonicalPairLocalSections.original, CanonicalPairBoundary.old,
          GradeCutPairCarrier.old, GradeCutPairCarrier.cell_idx,
          GradeCutPairCarrier.idx] using d.2⟩ =
      I.rows.E c d :=
  GradeCutPairRows.old_row I.boundary _ _ 1 2 (by decide)
    (CanonicalPairLocalSections.one_le hA) (by decide) hA (proper_boundary I hBA hCA)
    (by decide) I.rows
    (CanonicalPairLocalSections.smallRows I.rows hA (proper_boundary I hBA hCA)) c d

/-- No inherited row is required to be short. The three-point completion is
the height-two case of the same checked seed-row calculation. -/
theorem two_short (h3A : 3 ≤ A.card) (c : Cell (twoCarrier I hA))
    (hc : (twoCarrier I hA).scope c = A)
    (d : (twoCarrier I hA).below ((twoCarrier I hA).cell c)) :
    SharpWitnessComposition.Short ((twoCarrier I hA).grade c)
      ((twoRows I hBA hCA hA).E c d) :=
  CanonicalProperOwnerSections.lower_full_short I.rows 3 (by decide) h3A
    (proper_boundary I hBA hCA) c hc d

include hg in
theorem two_bountiful (hB : 2 ≤ B.card) (hC : 2 ≤ C.card)
    (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C) :
    (twoRows I hBA hCA hA).IsBountiful := by
  apply EffectiveGradeLifting.bountiful_of_bounded_same_grade
    (two_grade I hA hg) (by decide : 0 < 2)
  intro S T j hS hT hj hST
  exact CanonicalPairLowerLifting.lower_lift I.rows (proper_boundary I hBA hCA) hA
    (old_lifts I hcover) (left_mem I) (right_mem I) hBA hCA hB hC (overlap_mem I) hcover
    (fun _ hS hSA _ hi hiS _ => proper_complete I hcover hS hSA hi hiS)
    hS hT ⟨hST, le_rfl⟩ hj

theorem two_complete_through
    (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C) (J : Finset ι × ℕ)
    (hJ : J ∈ Plan.gradedPlan (twoCarrier I hA).plan) (hj : J.2 ≤ 2) :
    ∃ d, (twoCarrier I hA).cell d = J :=
  CanonicalRecursiveCoverage.complete_through I.rows 2 hA
    (fun _ hJ hJA => proper_complete I hcover (Plan.mem_gradedPlan.mp hJ).1 hJA
      (Plan.mem_gradedPlan.mp hJ).2.1 (Plan.mem_gradedPlan.mp hJ).2.2) J hJ hj

theorem two_exists_whole {p : Cell I.boundary → ExtOrd} (hp : RespectsSemantics I.rows p) :
    ∃ r, RespectsSemantics (twoRows I hBA hCA hA) r ∧ ∀ d, r (twoOld I hA d) = p d :=
  CanonicalPairBoundary.exists_whole I.rows 1 2 (by decide)
    (CanonicalPairLocalSections.one_le hA) (by decide) hA (proper_boundary I hBA hCA)
    (by decide) hp

variable {p : Cell I.boundary → ExtOrd} (hp : RespectsSemantics I.rows p) (ht : ∀ d, p d ≠ ⊤)

def twoSection (G : Finset ExtOrd) (θ : ExtOrd) : Cell (twoCarrier I hA) → ExtOrd :=
  CanonicalPairLocalSections.sectionOf I.rows hA (proper_boundary I hBA hCA) hA
    (hp.toBelow (A, A.card)) ht G θ

variable {G : Finset ExtOrd} {θ : ExtOrd}

theorem two_readback (d : Cell I.boundary) :
    twoSection I hBA hCA hA hp ht G θ (twoOld I hA d) = p d :=
  CanonicalPairLocalSections.section_old I.rows hA (proper_boundary I hBA hCA) hA _ ht d

theorem two_lawful (hG : ∀ z ∈ G, SelfVis 2 z) (hθ : SelfVis 2 θ) :
    RespectsSemantics (twoRows I hBA hCA hA) (twoSection I hBA hCA hA hp ht G θ) := by
  apply (CanonicalPairLocalSections.section_lawful I.rows hA (proper_boundary I hBA hCA)
    hA (hp.toBelow (A, A.card)) ht hG hθ).toRespects
  intro d
  exact ⟨(twoCarrier I hA).isPlan.subset_of_mem ((twoCarrier I hA).scope_mem_plan d),
    ((twoCarrier I hA).grade_le_card_scope d).trans
      (Finset.card_le_card
        ((twoCarrier I hA).isPlan.subset_of_mem ((twoCarrier I hA).scope_mem_plan d)))⟩

theorem two_bound (hθ : SelfVis 2 θ) (hb : ∀ d, p d ≤ θ) (d : Cell (twoCarrier I hA)) :
    twoSection I hBA hCA hA hp ht G θ d ≤ θ :=
  CanonicalPairLocalSections.section_bound I.rows hA (proper_boundary I hBA hCA) hA
    (hp.toBelow (A, A.card)) ht hθ hb d

theorem two_supported {X : Type*} {v : X → ExtOrd} {K : ℕ}
    (hK : 2 ≤ K) (hG : ∀ z ∈ G, SelfVis K z) (hθ : θ ∈ G)
    (hs : ∀ d, Supported K (G : Set ExtOrd) v (p d)) (d : Cell (twoCarrier I hA)) :
    Supported K (G : Set ExtOrd) v (twoSection I hBA hCA hA hp ht G θ d) :=
  (CanonicalPairLocalSections.section_supported I.rows hA (proper_boundary I hBA hCA) hA
    (hp.toBelow (A, A.card)) ht hK hθ d).substitute hG hs

theorem two_agreement {q : Cell I.boundary → ExtOrd} (hq : RespectsSemantics I.rows q)
    (htq : ∀ d, q d ≠ ⊤) {γ : ExtOrd} (hG : ∀ z ∈ G, SelfVis 2 z) (hθ : SelfVis 2 θ)
    (hγ : γ ∈ G) (hγθ : γ ≤ θ) (hag : Agree p q γ) :
    Agree (twoSection I hBA hCA hA hp ht G θ) (twoSection I hBA hCA hA hq htq G θ) γ :=
  CanonicalPairLocalSections.section_agreement I.rows hA (proper_boundary I hBA hCA) hA
    (hp.toBelow (A, A.card)) ht (hq.toBelow (A, A.card)) htq hG hθ hγ hγθ hag

end Two
end
end VaughtConjecture.Knight.WholeDonorSmallScopes

end

end _Consolidated_016

-- Source: VaughtConjecture.Knight.OrdinaryScopeOperator
section _Consolidated_017

/-! # A constructed ordinary scope operator at every positive height

The output record below is populated by `build`, from the actual two legal
input facets. It is not a new induction hypothesis asserting future completion.
The grade-one, grade-two and recursive cases use their checked, unchanged rows.
The mute completion is separate, so no active maximal apex is introduced.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryScopeOperator
open AmalgamationPlan Transform Value ExtOrd SourcePrefixRows OrbitPrefixSupport
open WholeDonorOrdinarySections WholeDonorOrdinaryLift WholeDonorSmallScopes
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

/-- Receipts for the actual rows and specified renderer returned by `build`. -/
structure Core (sem : Semantics D) (k : ℕ) where
  carrier : CellScheme A
  rows : Semantics carrier
  plan : carrier.plan = D.plan
  original : Cell D ↪o Cell carrier
  index : ∀ d, carrier.cell (original d) = D.cell d
  coverage : ∀ d, (∃ c, original c = d) ∨ carrier.scope d = A
  row : ∀ (c : Cell D) (d : D.below (D.cell c)),
    rows.E (original c) ⟨original d.1, by rw [index, index]; exact d.2⟩ = sem.E c d
  consistent : rows.IsConsistent
  coded : rows.IsCoded
  bountiful : rows.IsBountiful
  grade : ∀ d, carrier.grade d ≤ k
  complete : ∀ J ∈ Plan.gradedPlan carrier.plan, J.2 ≤ k → ∃ d, carrier.cell d = J
  short : ∀ c, carrier.scope c = A → ∀ d,
    SharpWitnessComposition.Short (carrier.grade c) (rows.E c d)
  render : ∀ {p : Cell D → ExtOrd}, RespectsSemantics sem p → (∀ d, p d ≠ ⊤) →
    Finset ExtOrd → ExtOrd → Cell carrier → ExtOrd
  readback : ∀ {p} (hp : RespectsSemantics sem p) (ht : ∀ d, p d ≠ ⊤)
    {G θ}, (∀ z ∈ G, SelfVis k z) → SelfVis k θ → ∀ d, render hp ht G θ (original d) = p d
  lawful : ∀ {p} (hp : RespectsSemantics sem p) (ht : ∀ d, p d ≠ ⊤)
    {G θ}, (∀ z ∈ G, SelfVis k z) → SelfVis k θ → RespectsSemantics rows (render hp ht G θ)
  bound : ∀ {p} (hp : RespectsSemantics sem p) (ht : ∀ d, p d ≠ ⊤)
    {G θ}, SelfVis k θ → (∀ d, p d ≤ θ) → ∀ d, render hp ht G θ d ≤ θ
  support : ∀ {p} (hp : RespectsSemantics sem p) (ht : ∀ d, p d ≠ ⊤)
    {G : Finset ExtOrd} {θ : ExtOrd} {K : ℕ}, k ≤ K → θ ∈ G → ∀ d,
    OrbitPrefixSupport.Supported K (G : Set ExtOrd) p (render hp ht G θ d)
  agreement : ∀ {p q} (hp : RespectsSemantics sem p) (htp : ∀ d, p d ≠ ⊤)
    (hq : RespectsSemantics sem q) (htq : ∀ d, q d ≠ ⊤) {G θ γ},
    (∀ z ∈ G, SelfVis k z) → SelfVis k θ → γ ∈ G → γ ≤ θ → Agree p q γ →
    Agree (render hp htp G θ) (render hq htq G θ) γ

variable {B C : Finset ι} {R : Finset (Finset ι)} {m nL nR : ℕ}
variable (I : WholeDonorBoundary.Input A B C R m nL nR) (hBA : B ≠ A) (hCA : C ≠ A)
variable (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C)

def one (hA : 1 ≤ A.card) (hg : ∀ d : Cell I.boundary, I.boundary.grade d ≤ 1)
    (hB : 1 ≤ B.card) (hC : 1 ≤ C.card) : Core I.rows 1 where
  carrier := oneCarrier I hA
  rows := oneRows I hBA hCA hA hg
  plan := rfl
  original := OrderEmbedding.ofStrictMono (oneOld I hA) (SourceLayerCarrier.old_order _ _ _ _ _)
  index d := SourceLayerCarrier.cell_toCell _ _ _ _ _ (.inl d)
  coverage d := by
    obtain ⟨x, rfl⟩ := (SourceLayerCarrier.enumeration I.boundary
      (CanonicalFieldLayer.Profile I.rows 1 (Cell I.boundary) id) 1 (by decide) hA).surjective d
    cases x with
    | inl c => exact Or.inl ⟨c, rfl⟩
    | inr q => exact Or.inr (congrArg Prod.fst (SourceLayerCarrier.cell_toCell _ _ _ _ _ _))
  row := one_row I hBA hCA hA hg
  consistent := one_consistent I hBA hCA hA hg
  coded := one_coded I hBA hCA hA hg
  bountiful := one_bountiful I hBA hCA hA hg hB hC hcover
  grade := one_grade I hBA hCA hA hg
  complete := one_complete_through I hA hcover
  short := one_short I hBA hCA hA hg
  render := oneSection I hBA hCA hA hg
  readback := one_readback I hBA hCA hA hg
  lawful := one_lawful I hBA hCA hA hg
  bound := one_bound I hBA hCA hA hg
  support := fun hp ht => CanonicalFieldLayer.section_supported I.rows 1 (Cell I.boundary) id
    (by decide) hA (proper_boundary I hBA hCA) hg hp ht
  agreement := fun hp ht hq htq => one_agreement I hBA hCA hA hg hp ht hq htq

def two (hA : 3 ≤ A.card) (hg : ∀ d : Cell I.boundary, I.boundary.grade d ≤ 2)
    (hB : 2 ≤ B.card) (hC : 2 ≤ C.card) : Core I.rows 2 where
  carrier := twoCarrier I (by omega)
  rows := twoRows I hBA hCA (by omega)
  plan := rfl
  original := CanonicalRecursiveInventory.boundary I.rows 2 (by omega)
  index := CanonicalRecursiveInventory.boundary_cell I.rows 2 (by omega)
  coverage d := by
    rcases RecursiveSourceCarrier.classify I.boundary (CanonicalRecursiveInventory.Profile I.rows)
      2 (by omega) d with ⟨c, rfl⟩ | ⟨j, _, _, he⟩
    · exact Or.inl ⟨c, rfl⟩
    · exact Or.inr (congrArg Prod.fst he)
  row := two_row I hBA hCA (by omega)
  consistent := two_consistent I hBA hCA (by omega)
  coded := two_coded I hBA hCA (by omega)
  bountiful := two_bountiful I hBA hCA (by omega) hg hB hC hcover
  grade := two_grade I (by omega) hg
  complete := two_complete_through I (by omega) hcover
  short := two_short I hBA hCA (by omega) hA
  render := twoSection I hBA hCA (by omega)
  readback := fun {p} hp ht {G θ} _ _ =>
    two_readback I hBA hCA (by omega) (p := p) hp ht (G := G) (θ := θ)
  lawful := two_lawful I hBA hCA (by omega)
  bound := two_bound I hBA hCA (by omega)
  support := fun hp ht => CanonicalPairLocalSections.section_supported I.rows (by omega)
    (proper_boundary I hBA hCA) (by omega : 2 ≤ A.card) (hp.toBelow (A, A.card)) ht
  agreement := fun hp ht hq htq => two_agreement I hBA hCA (by omega) hp ht hq htq

def higher (n : ℕ) (hA : n + 3 ≤ A.card)
    (hg : ∀ d : Cell I.boundary, I.boundary.grade d ≤ n + 3)
    (hB : n + 3 ≤ B.card) (hC : n + 3 ≤ C.card) : Core I.rows (n + 3) where
  carrier := WholeDonorOrdinarySections.carrier I n hA
  rows := WholeDonorOrdinarySections.rows I hBA hCA n hA
  plan := CanonicalRecursiveBoundaryTransport.plan_eq I.rows (n + 3) hA
  original := WholeDonorOrdinarySections.original I n hA
  index := CanonicalRecursiveInventory.boundary_cell I.rows (n + 3) hA
  coverage d := by
    rcases RecursiveSourceCarrier.classify I.boundary (CanonicalRecursiveInventory.Profile I.rows)
      (n + 3) hA d with ⟨c, rfl⟩ | ⟨j, _, _, he⟩
    · exact Or.inl ⟨c, rfl⟩
    · exact Or.inr (congrArg Prod.fst he)
  row := original_row I hBA hCA n hA
  consistent := WholeDonorOrdinarySections.consistent I hBA hCA n hA
  coded := WholeDonorOrdinaryLift.coded I hBA hCA n hA
  bountiful := by
    apply EffectiveGradeLifting.bountiful_of_bounded_same_grade
      (CanonicalRecursiveCoverage.grade_bound I.rows (n + 3) hA hg) (by omega : 0 < n + 3)
    intro S T j hS hT hj hST
    rw [CanonicalRecursiveBoundaryTransport.plan_eq] at hS hT
    exact WholeDonorOrdinaryLift.lift I hBA hCA n hA hcover hB hC
      (CI := (S, j)) (BJ := (T, j)) hS hT ⟨hST, le_rfl⟩ hj
  grade := CanonicalRecursiveCoverage.grade_bound I.rows (n + 3) hA hg
  complete := complete_through I n hA hcover
  short := new_short I hBA hCA n hA
  render := fun hp ht => (CanonicalRecursiveSemantics.state I.rows
    (proper_boundary I hBA hCA) n hA).sectionOf hA (hp.toBelow (A, A.card)) ht
  readback := fun hp ht => (CanonicalRecursiveSemantics.state I.rows
    (proper_boundary I hBA hCA) n hA).section_boundary hA (hp.toBelow (A, A.card)) ht
  lawful := by
    intro p hp ht G θ hG hθ
    have hs := (CanonicalRecursiveSemantics.state I.rows
      (proper_boundary I hBA hCA) n hA).section_lawful
        hA (hp.toBelow (A, A.card)) ht hG hθ
    apply hs.toRespects
    intro d
    exact ⟨(WholeDonorOrdinarySections.carrier I n hA).isPlan.subset_of_mem
      ((WholeDonorOrdinarySections.carrier I n hA).scope_mem_plan d),
      (CanonicalRecursiveCoverage.grade_bound I.rows (n + 3) hA hg d).trans hA⟩
  bound := fun hp ht => (CanonicalRecursiveSemantics.state I.rows
    (proper_boundary I hBA hCA) n hA).section_bound hA (hp.toBelow (A, A.card)) ht
  support := fun hp ht => (CanonicalRecursiveSemantics.state I.rows
    (proper_boundary I hBA hCA) n hA).section_supported hA (hp.toBelow (A, A.card)) ht
  agreement := fun hp ht hq htq => (CanonicalRecursiveSemantics.state I.rows
    (proper_boundary I hBA hCA) n hA).section_agreement hA (hp.toBelow (A, A.card)) ht
      (hq.toBelow (A, A.card)) htq

/-- One local operation through the penultimate grade, including heights one
and two. All semantic and selected-section fields above are constructed. -/
def build (k : ℕ) (hk : 0 < k) (hcard : A.card = k + 1)
    (hB : k ≤ B.card) (hC : k ≤ C.card) : Core I.rows k := by
  have hg := boundary_grade I hBA hCA hcard.le
  rcases k with _ | _ | _ | n
  · omega
  · exact one I (hBA := hBA) (hCA := hCA) (hcover := hcover) (by omega) hg hB hC
  · exact two I (hBA := hBA) (hCA := hCA) (hcover := hcover) (by omega) hg hB hC
  · exact higher I (hBA := hBA) (hCA := hCA) (hcover := hcover) n (by omega) hg hB hC

namespace Core
variable {sem : Semantics D} {k : ℕ} (S : Core sem k)
variable (hk : 0 < k) (hcard : A.card = k + 1)

/-- Close this scope with its actual zero highest row. The selected renderer
is extended by bottom; no original or earlier auxiliary value is recoded. -/
def finish (S : Core sem k) (hk : 0 < k) (hcard : A.card = k + 1) : Core sem (k + 1) where
  carrier := OrdinaryScopeMute.carrier S.carrier k (k + 1) (by omega) hcard.ge
  rows := OrdinaryScopeMute.rows S.carrier S.rows k (k + 1) S.grade (by omega) hcard.ge
  plan := S.plan
  original := S.original.trans (OrderEmbedding.ofStrictMono
    (OrdinaryScopeMute.old S.carrier k (k + 1) (by omega) hcard.ge)
    (SourceLayerCarrier.old_order _ _ _ _ _))
  index d := (MaximalFullLayer.old_index S.carrier k (k + 1) (by omega) hcard.ge
    (S.original d)).trans (S.index d)
  coverage d := by
    rcases OrdinaryScopeMute.covered S.carrier k (k + 1) (by omega) hcard.ge d with
      ⟨c, rfl⟩ | rfl
    · rcases S.coverage c with ⟨a, rfl⟩ | ha
      · exact Or.inl ⟨a, rfl⟩
      · exact Or.inr ((congrArg Prod.fst
          (MaximalFullLayer.old_index S.carrier k (k + 1) (by omega) hcard.ge c)).trans ha)
    · exact Or.inr (congrArg Prod.fst
        (MaximalFullLayer.apex_index S.carrier k (k + 1) (by omega) hcard.ge))
  row c d := (OrdinaryScopeMute.inherited_row S.carrier S.rows k (k + 1) S.grade
    (by omega) hcard.ge (S.original c)
      ⟨S.original d.1, by rw [S.index, S.index]; exact d.2⟩).trans (S.row c d)
  consistent := OrdinaryScopeMute.consistent _ _ _ _ _ _ _ S.consistent
  coded := OrdinaryScopeMute.coded _ _ _ _ _ _ _ S.coded
  bountiful := OrdinaryScopeMute.bountiful _ _ _ _ _ _ _ hk S.bountiful
  grade d := by
    rcases OrdinaryScopeMute.covered S.carrier k (k + 1) (by omega) hcard.ge d with
      ⟨c, rfl⟩ | rfl
    · exact (congrArg Prod.snd
        (MaximalFullLayer.old_index S.carrier k (k + 1) (by omega) hcard.ge c)).le.trans
          ((S.grade c).trans (Nat.le_succ k))
    · exact (congrArg Prod.snd
        (MaximalFullLayer.apex_index S.carrier k (k + 1) (by omega) hcard.ge)).le
  complete J hJ _ := OrdinaryScopeMute.complete_last S.carrier k (k + 1) (by omega)
    hcard.ge hcard rfl S.complete J hJ
  short c hc d := by
    rcases OrdinaryScopeMute.covered S.carrier k (k + 1) (by omega) hcard.ge c with
      ⟨c, rfl⟩ | rfl
    · apply OrdinaryScopeMute.inherited_short S.carrier S.rows k (k + 1) S.grade
        (by omega) hcard.ge c
      apply S.short c
      exact (congrArg Prod.fst
        (MaximalFullLayer.old_index S.carrier k (k + 1) (by omega) hcard.ge c)).symm.trans hc
    · have h := OrdinaryScopeMute.apex_short S.carrier S.rows k (k + 1) S.grade
        (by omega) hcard.ge d
      exact (congrArg (fun j => SharpWitnessComposition.Short j _)
        (congrArg Prod.snd (MaximalFullLayer.apex_index S.carrier k (k + 1)
          (by omega) hcard.ge))).mpr h
  render := fun hp ht G θ => OrdinaryScopeMute.render S.carrier k (k + 1)
    (by omega) hcard.ge (S.render hp ht G θ)
  readback := by
    intro p hp ht G θ hG hθ d
    exact (OrdinaryScopeMute.render_old S.carrier k (k + 1) (by omega) hcard.ge _ _).trans
      (S.readback hp ht (fun z hz => selfVis_mono (hG z hz) (Nat.le_succ k))
        (selfVis_mono hθ (Nat.le_succ k)) d)
  lawful := by
    intro p hp ht G θ hG hθ
    exact OrdinaryScopeMute.render_lawful S.carrier S.rows k (k + 1) S.grade (by omega) hcard.ge
      (S.lawful hp ht (fun z hz => selfVis_mono (hG z hz) (Nat.le_succ k))
        (selfVis_mono hθ (Nat.le_succ k)))
  bound := by
    intro p hp ht G θ hθ hb
    exact OrdinaryScopeMute.render_bound S.carrier k (k + 1)
      (by omega) hcard.ge (S.bound hp ht (selfVis_mono hθ (Nat.le_succ k)) hb)
  support := by
    intro p hp ht G θ K hK hθ
    exact OrdinaryScopeMute.render_supported S.carrier k (k + 1)
      (by omega) hcard.ge (S.support hp ht ((Nat.le_succ k).trans hK) hθ)
  agreement := by
    intro p q hp ht hq htq G θ γ hG hθ hγ hγθ hag
    exact OrdinaryScopeMute.render_agreement S.carrier k (k + 1) (by omega) hcard.ge
      (S.agreement hp ht hq htq (fun z hz => selfVis_mono (hG z hz) (Nat.le_succ k))
        (selfVis_mono hθ (Nat.le_succ k)) hγ hγθ hag)

theorem finish_complete : (S.finish hk hcard).carrier.IsComplete :=
  OrdinaryScopeMute.complete_last S.carrier k (k + 1) (by omega) hcard.ge hcard rfl S.complete

theorem finish_apex_inactive {p : Cell (S.finish hk hcard).carrier → ExtOrd}
    (hp : RespectsSemantics (S.finish hk hcard).rows p) :
    p (OrdinaryScopeMute.apex S.carrier k (k + 1) (by omega) hcard.ge) = ⊥ :=
  OrdinaryScopeMute.apex_inactive S.carrier S.rows k (k + 1) S.grade (by omega) hcard.ge hp

/-- The only newly possible highest-grade occurrence is the mute apex.
This is the local inactivity receipt for completed proper scopes. -/
theorem finish_highest_inactive {p : Cell (S.finish hk hcard).carrier → ExtOrd}
    (hp : RespectsSemantics (S.finish hk hcard).rows p)
    (d : Cell (S.finish hk hcard).carrier) (hd : (S.finish hk hcard).carrier.grade d = k + 1) :
    p d = ⊥ := by
  rcases OrdinaryScopeMute.covered S.carrier k (k + 1) (Nat.lt_succ_self k) hcard.ge d with
    ⟨c, rfl⟩ | rfl
  · have he := congrArg Prod.snd
      (MaximalFullLayer.old_index S.carrier k (k + 1) (Nat.lt_succ_self k) hcard.ge c)
    have hg : S.carrier.grade c = k + 1 := he.symm.trans hd
    have hc := S.grade c
    omega
  · exact S.finish_apex_inactive hk hcard hp

/-- Every literal proper face keeps its entire actual lower domains and rows,
not only the labels selected by the renderer. -/
def face {E : CellScheme B} {old : Semantics E} (F : ExactSemanticFace old sem)
    (hB : ¬ A ⊆ B) : ExactSemanticFace old S.rows where
  map := F.map.trans S.original.toEmbedding
  index c := (S.index (F.map c)).trans (F.index c)
  exhaustive z hz := by
    rcases S.coverage z with ⟨d, rfl⟩ | he
    · have hd : D.scope d ⊆ B := by
        change (D.cell d).1 ⊆ B
        change (S.carrier.cell (S.original d)).1 ⊆ B at hz
        simpa only [S.index] using hz
      obtain ⟨c, rfl⟩ := F.exhaustive d hd
      exact ⟨c, rfl⟩
    · exact (hB (he ▸ hz)).elim
  row c d := (S.row (F.map c) (F.belowMap c d)).trans (F.row c d)

theorem face_order {E : CellScheme B} {old : Semantics E} (F : ExactSemanticFace old sem)
    (hB : ¬ A ⊆ B) (hF : StrictMono F.map) : StrictMono (S.face F hB).map :=
  S.original.strictMono.comp hF

/-- Flatten support to the fields before either of this scope's facets was
constructed. Earlier controllers never become new original fields. -/
theorem supported_original {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) {G : Finset ExtOrd} {θ : ExtOrd} {K : ℕ} {X : Type*}
    {v : X → ExtOrd} (hK : k ≤ K) (hG : ∀ z ∈ G, SelfVis K z) (hθ : θ ∈ G)
    (hsp : ∀ d, OrbitPrefixSupport.Supported K (G : Set ExtOrd) v (p d))
    (d : Cell S.carrier) :
    OrbitPrefixSupport.Supported K (G : Set ExtOrd) v (S.render hp ht G θ d) :=
  (S.support hp ht hK hθ d).substitute hG hsp

theorem render_proper {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) {G : Finset ExtOrd} {θ : ExtOrd}
    (hθ : SelfVis k θ) (hb : ∀ d, p d ≤ θ) (htop : θ ≠ ⊤) (d : Cell S.carrier) :
    S.render hp ht G θ d ≠ ⊤ :=
  ne_top_of_le_ne_top htop (S.bound hp ht hθ hb d)

end Core

/-- A complete local scope with literal old rows, full bountifulness and a
fixed-grid selected operator. This does not relocate it into a larger scheme. -/
def completed (k : ℕ) (hk : 0 < k) (hcard : A.card = k + 1)
    (hB : k ≤ B.card) (hC : k ≤ C.card) : Core I.rows (k + 1) :=
  (build I (hBA := hBA) (hCA := hCA) (hcover := hcover) k hk hcard hB hC).finish hk hcard

theorem completed_complete (k : ℕ) (hk : 0 < k) (hcard : A.card = k + 1)
    (hB : k ≤ B.card) (hC : k ≤ C.card) :
    (completed I (hBA := hBA) (hCA := hCA) (hcover := hcover)
      k hk hcard hB hC).carrier.IsComplete :=
  (build I (hBA := hBA) (hCA := hCA) (hcover := hcover)
    k hk hcard hB hC).finish_complete hk hcard

end
end VaughtConjecture.Knight.OrdinaryScopeOperator

end

end _Consolidated_017

-- Source: VaughtConjecture.Knight.OrderedScopeRelocation
section _Consolidated_018

/-! # Ordered relocation of a completed scope into its ambient inventory

The overlap is the actual restriction of the ambient inventory. The ordered
union identifies precisely those occurrences, not cells with equal indices.
Scope separation proves that no new cell enters any earlier owner's lower
domain. This operation does not impose a grade bound on the ambient scheme.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrderedScopeRelocation
open AmalgamationPlan Transform Value ExtOrd
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B : Finset ι}
variable {D : CellScheme A} (sem : Semantics D) (hB : B ∈ D.plan) {k : ℕ}
variable (S : OrdinaryScopeOperator.Core (ScopeBoundary.rows D B hB sem) k)

abbrev shared := ScopeBoundary.scheme D B hB
abbrev leftMap := (ScopeBoundary.toCell D B hB).toEmbedding
abbrev rightMap := S.original.toEmbedding
abbrev Occ := ProfileFaceUnion.Carrier (X := Cell D) (rightMap sem hB S)

def enumeration : Occ sem hB S ≃ Fin (Fintype.card (Occ sem hB S)) :=
  ProfileBoundaryOrder.enumeration (leftMap hB) (rightMap sem hB S)
    (ScopeBoundary.toCell D B hB).strictMono S.original.strictMono

def index : Occ sem hB S → Finset ι × ℕ :=
  ProfileFaceUnion.paste (rightMap sem hB S) D.cell S.carrier.cell

theorem index_left (d : Cell D) :
    index sem hB S (ProfileFaceUnion.left (rightMap sem hB S) d) = D.cell d := rfl

theorem index_right (d : Cell S.carrier) :
    index sem hB S (ProfileFaceUnion.right (leftMap hB) (rightMap sem hB S) d) =
      S.carrier.cell d :=
  ProfileFaceUnion.paste_right _ _ (fun c => (S.index c).symm) d

theorem index_mem (z : Occ sem hB S) : index sem hB S z ∈ Plan.gradedPlan D.plan := by
  rcases ProfileFaceUnion.covered (leftMap hB) (rightMap sem hB S) z with
    ⟨d, rfl⟩ | ⟨d, rfl⟩
  · exact D.cell_mem d
  · rw [index_right]
    obtain ⟨hp, hg, hc⟩ := Plan.mem_gradedPlan.mp (S.carrier.cell_mem d)
    rw [S.plan] at hp
    exact Plan.mem_gradedPlan.mpr ⟨(Finset.mem_inter.mp hp).1, hg, hc⟩

def carrier : CellScheme A where
  plan := D.plan
  isPlan := D.isPlan
  card := Fintype.card (Occ sem hB S)
  cell c := index sem hB S ((enumeration sem hB S).symm c)
  cell_mem _ := index_mem sem hB S _

def old (d : Cell D) : Cell (carrier sem hB S) :=
  enumeration sem hB S (ProfileFaceUnion.left (rightMap sem hB S) d)

def localCell (d : Cell S.carrier) : Cell (carrier sem hB S) :=
  enumeration sem hB S (ProfileFaceUnion.right (leftMap hB) (rightMap sem hB S) d)

theorem old_index (d : Cell D) : (carrier sem hB S).cell (old sem hB S d) = D.cell d := by
  change index sem hB S ((enumeration sem hB S).symm (enumeration sem hB S _)) = _
  rw [Equiv.symm_apply_apply]
  rfl

theorem local_index (d : Cell S.carrier) :
    (carrier sem hB S).cell (localCell sem hB S d) = S.carrier.cell d := by
  change index sem hB S ((enumeration sem hB S).symm (enumeration sem hB S _)) = _
  rw [Equiv.symm_apply_apply, index_right]

theorem old_order : StrictMono (old sem hB S) :=
  ProfileBoundaryOrder.enumeration_left _ _ _ _

theorem local_order : StrictMono (localCell sem hB S) :=
  ProfileBoundaryOrder.enumeration_right _ _ _ _

theorem shared_cell (c : Cell (shared hB)) :
    localCell sem hB S (S.original c) = old sem hB S (ScopeBoundary.toCell D B hB c) :=
  congrArg (enumeration sem hB S) (ProfileFaceUnion.right_shared _ _ c)

theorem covered (z : Cell (carrier sem hB S)) :
    (∃ d, old sem hB S d = z) ∨ ∃ e, localCell sem hB S e = z := by
  rcases ProfileFaceUnion.covered (leftMap hB) (rightMap sem hB S)
    ((enumeration sem hB S).symm z) with ⟨d, hd⟩ | ⟨e, he⟩
  · exact Or.inl ⟨d, (congrArg (enumeration sem hB S) hd).trans
      ((enumeration sem hB S).apply_symm_apply z)⟩
  · exact Or.inr ⟨e, (congrArg (enumeration sem hB S) he).trans
      ((enumeration sem hB S).apply_symm_apply z)⟩

theorem classify (z : Cell (carrier sem hB S)) :
    (∃ d, old sem hB S d = z) ∨ (carrier sem hB S).scope z = B := by
  rcases covered sem hB S z with ⟨d, rfl⟩ | ⟨e, rfl⟩
  · exact Or.inl ⟨d, rfl⟩
  · rcases S.coverage e with ⟨c, rfl⟩ | hc
    · exact Or.inl ⟨ScopeBoundary.toCell D B hB c, (shared_cell sem hB S c).symm⟩
    · exact Or.inr ((congrArg Prod.fst (local_index sem hB S e)).trans hc)

theorem local_exhaustive (z : Cell (carrier sem hB S))
    (hz : (carrier sem hB S).scope z ⊆ B) : ∃ e, localCell sem hB S e = z := by
  rcases covered sem hB S z with ⟨d, rfl⟩ | ⟨e, rfl⟩
  · change ((carrier sem hB S).cell (old sem hB S d)).1 ⊆ B at hz
    rw [old_index] at hz
    obtain ⟨c, rfl⟩ := ScopeBoundary.exhaustive D B hB hz
    exact ⟨S.original c, shared_cell sem hB S c⟩
  · exact ⟨e, rfl⟩

/-- Separation concerns scope containment, not a global bound on old grades. -/
def Separated : Prop := ∀ d : Cell D, ¬ B ⊆ D.scope d

variable (hsep : Separated (D := D) (B := B))

include hsep in
theorem old_exhaustive (c : Cell D) (z : Cell (carrier sem hB S))
    (hz : (carrier sem hB S).scope z ⊆ D.scope c) : ∃ d, old sem hB S d = z := by
  rcases classify sem hB S z with h | h
  · exact h
  · exact False.elim (hsep c (h ▸ hz))

def oldBelow (c : Cell D) :
    D.below (D.cell c) ≃ (carrier sem hB S).below ((carrier sem hB S).cell (old sem hB S c)) :=
  Equiv.ofBijective (fun d => ⟨old sem hB S d.1, by
    rw [old_index, old_index]; exact d.2⟩) ⟨by
      intro d e h
      exact Subtype.ext ((old_order sem hB S).injective (congrArg Subtype.val h)), by
      intro z
      have hz := z.2.1
      simp only [old_index] at hz
      obtain ⟨d, hd⟩ := old_exhaustive sem hB S hsep c z.1 hz
      refine ⟨⟨d, ?_⟩, Subtype.ext hd⟩
      have h := z.2
      simpa only [← hd, old_index] using h⟩

def localBelow (c : Cell S.carrier) :
    S.carrier.below (S.carrier.cell c) ≃
      (carrier sem hB S).below ((carrier sem hB S).cell (localCell sem hB S c)) :=
  Equiv.ofBijective (fun d => ⟨localCell sem hB S d.1, by
    rw [local_index, local_index]; exact d.2⟩) ⟨by
      intro d e h
      exact Subtype.ext ((local_order sem hB S).injective (congrArg Subtype.val h)), by
      intro z
      have hz := z.2.1
      simp only [local_index] at hz
      obtain ⟨d, hd⟩ := local_exhaustive sem hB S z.1
        (hz.trans (S.carrier.isPlan.subset_of_mem (S.carrier.scope_mem_plan c)))
      refine ⟨⟨d, ?_⟩, Subtype.ext hd⟩
      have h := z.2
      simpa only [← hd, local_index] using h⟩

open AmalgamatedBoundaryRows (total total_below pushRow pushRow_at pushRow_outside)

local notation "K" => carrier sem hB S
local notation "l" => old sem hB S
local notation "r" => localCell sem hB S

theorem total_shared (c d : Cell (shared hB)) :
    total sem (ScopeBoundary.toCell D B hB c) (ScopeBoundary.toCell D B hB d) =
      total S.rows (S.original c) (S.original d) := by
  classical
  by_cases hd : GradedLe ((shared hB).cell d) ((shared hB).cell c)
  · exact (total_below sem (ScopeBoundary.toCell D B hB c)
      ⟨ScopeBoundary.toCell D B hB d, hd⟩).trans
      ((S.row c ⟨d, hd⟩).symm.trans (total_below S.rows (S.original c)
        ⟨S.original d, by rw [S.index, S.index]; exact hd⟩).symm)
  · exact (AmalgamatedBoundaryRows.total_outside sem
      (ScopeBoundary.toCell D B hB c) (ScopeBoundary.toCell D B hB d) hd).trans
      (AmalgamatedBoundaryRows.total_outside S.rows (S.original c) (S.original d)
        (by simpa only [S.index] using hd)).symm

include hsep in
theorem pushRow_shared (c : Cell (shared hB)) :
    pushRow l sem (ScopeBoundary.toCell D B hB c) = pushRow r S.rows (S.original c) := by
  funext z
  by_cases hz : GradedLe ((K).cell z) (D.cell (ScopeBoundary.toCell D B hB c))
  · have hzl : GradedLe ((K).cell z) ((K).cell (l (ScopeBoundary.toCell D B hB c))) := by
      rw [old_index]; exact hz
    obtain ⟨d, hd⟩ := (oldBelow sem hB S hsep (ScopeBoundary.toCell D B hB c)).surjective
      ⟨z, hzl⟩
    have he : l d.1 = z := congrArg Subtype.val hd
    obtain ⟨e, he'⟩ := ScopeBoundary.exhaustive D B hB
      (d.2.1.trans (ScopeBoundary.scope_bound D B hB c))
    rw [← he, ← he', pushRow_at l (old_order sem hB S).injective,
      ← shared_cell, pushRow_at r (local_order sem hB S).injective]
    exact total_shared sem hB S c e
  · rw [pushRow_outside l (old_order sem hB S).injective (old_index sem hB S) sem _ _ hz,
      pushRow_outside r (local_order sem hB S).injective (local_index sem hB S) S.rows]
    simpa only [S.index, ScopeBoundary.cell_eq] using hz

def table (c : Cell K) : Cell K → ExtOrd :=
  ProfileFaceUnion.paste (rightMap sem hB S) (pushRow l sem) (pushRow r S.rows)
    ((enumeration sem hB S).symm c)

theorem table_old (c d : Cell D) : table sem hB S (l c) (l d) = total sem c d := by
  change ProfileFaceUnion.paste _ (pushRow l sem) (pushRow r S.rows) ((enumeration sem hB S).symm
    (enumeration sem hB S (ProfileFaceUnion.left _ c))) (l d) = _
  rw [Equiv.symm_apply_apply]
  exact pushRow_at l (old_order sem hB S).injective sem c d

include hsep in
theorem table_local (c d : Cell S.carrier) :
    table sem hB S (r c) (r d) = total S.rows c d := by
  change ProfileFaceUnion.paste _ (pushRow l sem) (pushRow r S.rows) ((enumeration sem hB S).symm
    (enumeration sem hB S (ProfileFaceUnion.right (leftMap hB) _ c))) (r d) = _
  rw [Equiv.symm_apply_apply, ProfileFaceUnion.paste_right _ _
    (pushRow_shared sem hB S hsep)]
  exact pushRow_at r (local_order sem hB S).injective S.rows c d

include hsep in
theorem table_orderly (c : Cell K) (d : (K).below ((K).cell c)) :
    table sem hB S c d.1 = extVisibilityReplace (table sem hB S c d.1)
      ((K).grade d.1) ((K).grade d.1) := by
  rcases covered sem hB S c with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · obtain ⟨e, rfl⟩ := (oldBelow sem hB S hsep c).surjective d
    change table sem hB S (l c) (l e.1) =
      extVisibilityReplace (table sem hB S (l c) (l e.1)) ((K).cell (l e.1)).2 ((K).cell (l e.1)).2
    rw [table_old, total_below, old_index]
    exact sem.orderly c e
  · obtain ⟨e, rfl⟩ := (localBelow sem hB S c).surjective d
    change table sem hB S (r c) (r e.1) =
      extVisibilityReplace (table sem hB S (r c) (r e.1)) ((K).cell (r e.1)).2 ((K).cell (r e.1)).2
    rw [table_local sem hB S hsep, total_below, local_index]
    exact S.rows.orderly c e

def rows : Semantics K where
  E c d := table sem hB S c d.1
  orderly := table_orderly sem hB S hsep

theorem row_old (c : Cell D) (d : D.below (D.cell c)) :
    (rows sem hB S hsep).E (l c) (oldBelow sem hB S hsep c d) = sem.E c d :=
  (table_old sem hB S c d.1).trans (total_below sem c d)

theorem row_local (c : Cell S.carrier) (d : S.carrier.below (S.carrier.cell c)) :
    (rows sem hB S hsep).E (r c) (localBelow sem hB S c d) = S.rows.E c d :=
  (table_local sem hB S hsep c d.1).trans (total_below S.rows c d)

/-- The completed scope is an exact semantic face of the installed carrier. -/
def localFace : ExactSemanticFace S.rows (rows sem hB S hsep) where
  map := ⟨r, (local_order sem hB S).injective⟩
  index := local_index sem hB S
  exhaustive := local_exhaustive sem hB S
  row := row_local sem hB S hsep

theorem consistent (hc : sem.IsConsistent) : (rows sem hB S hsep).IsConsistent := by
  intro z
  rcases covered sem hB S z with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · have h := respects_iff_of_equiv (sem' := sem) (sem := rows sem hB S hsep)
      (oldBelow sem hB S hsep c) (fun d => (congrArg Prod.snd (old_index sem hB S d.1)).symm)
      (fun d e => ?_) (fun c d hd => ?_) (sem.E c)
    · have he : sem.E c ∘ (oldBelow sem hB S hsep c).symm =
          (rows sem hB S hsep).E (l c) := by
        funext d
        obtain ⟨e, rfl⟩ := (oldBelow sem hB S hsep c).surjective d
        simp only [Function.comp_apply, Equiv.symm_apply_apply]
        exact (row_old sem hB S hsep c e).symm
      rw [he] at h
      exact h.mp (hc c)
    · change D.scope d.1 ⊆ D.scope e.1 ↔ ((K).cell (l d.1)).1 ⊆ ((K).cell (l e.1)).1
      rw [old_index, old_index]; rfl
    · exact (row_old sem hB S hsep c.1 d).symm
  · exact (localFace sem hB S hsep).consistent_at S.consistent c

theorem coded (hc : sem.IsCoded) : (rows sem hB S hsep).IsCoded := by
  intro z d
  rcases covered sem hB S z with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · obtain ⟨e, rfl⟩ := (oldBelow sem hB S hsep c).surjective d
    change IsCodedLabel ((K).cell (l c)).2 ((rows sem hB S hsep).E (l c) _)
    rw [row_old, old_index]
    exact hc c e
  · exact (localFace sem hB S hsep).coded_at S.coded c d

end
end VaughtConjecture.Knight.OrderedScopeRelocation

end

end _Consolidated_018

-- Source: VaughtConjecture.Knight.OrderedScopeSections
section _Consolidated_019

/-! # Selected sections through ordered ambient relocation

The local renderer is applied to the actual restriction of the preceding
section. The grid and ceiling are unchanged. Support is flattened to the
original field vector rather than treating earlier auxiliaries as new fields.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrderedScopeRelocation
open AmalgamationPlan Transform Value ExtOrd SourcePrefixRows OrbitPrefixSupport
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B : Finset ι}
variable {D : CellScheme A} (sem : Semantics D) (hB : B ∈ D.plan) {k : ℕ}
variable (S : OrdinaryScopeOperator.Core (ScopeBoundary.rows D B hB sem) k)
variable (hsep : Separated (D := D) (B := B))

local notation "K" => carrier sem hB S
local notation "l" => old sem hB S
local notation "r" => localCell sem hB S

def boundaryFace : ExactSemanticFace (ScopeBoundary.rows D B hB sem) sem where
  map := (ScopeBoundary.toCell D B hB).toEmbedding
  index _ := rfl
  exhaustive _ := ScopeBoundary.exhaustive D B hB
  row _ _ := rfl

/-- Compatible whole sections glue on the actual occurrences. -/
theorem lawful_of_restrictions {v : Cell K → ExtOrd}
    (hp : RespectsSemantics sem (v ∘ l))
    (hq : RespectsSemantics S.rows (v ∘ r)) :
    RespectsSemantics (rows sem hB S hsep) v where
  orderly z := by
    rcases covered sem hB S z with ⟨c, rfl⟩ | ⟨c, rfl⟩
    · simpa only [Function.comp_apply, CellScheme.grade, old_index] using hp.orderly c
    · simpa only [Function.comp_apply, CellScheme.grade, local_index] using hq.orderly c
  locality z := by
    rcases covered sem hB S z with ⟨c, rfl⟩ | ⟨c, rfl⟩
    · exact TransformsTo.of_equiv (oldBelow sem hB S hsep c)
        (fun d => congrArg Prod.snd (old_index sem hB S d.1))
        (row_old sem hB S hsep c) (fun _ => rfl) (hp.locality c)
    · exact (localFace sem hB S hsep).locality_of_restrict hq c
  availability z c hs hg := by
    rcases covered sem hB S c with ⟨c, rfl⟩ | ⟨c, rfl⟩
    · have hz : (K).scope z ⊆ D.scope c := by
        simpa only [CellScheme.scope, old_index] using hs
      obtain ⟨d, rfl⟩ := old_exhaustive sem hB S hsep c z hz
      have hdc : D.scope d ⊆ D.scope c := by
        simpa only [CellScheme.scope, old_index] using hs
      have hdg : D.grade d = D.grade c := by
        simpa only [CellScheme.grade, old_index] using hg
      obtain ⟨e, he, hv⟩ := hp.availability d c hdc hdg
      exact ⟨l e, (old_index sem hB S e).trans
        (he.trans (old_index sem hB S c).symm), hv⟩
    · exact (localFace sem hB S hsep).availability_at hq z c hs hg

def paste (p : Cell D → ExtOrd) (q : Cell S.carrier → ExtOrd) : Cell K → ExtOrd :=
  fun z => ProfileFaceUnion.paste (rightMap sem hB S) p q ((enumeration sem hB S).symm z)

theorem paste_old (p : Cell D → ExtOrd) (q : Cell S.carrier → ExtOrd) (d : Cell D) :
    paste sem hB S p q (l d) = p d := by
  unfold paste old
  rw [Equiv.symm_apply_apply]
  rfl

theorem paste_local {p : Cell D → ExtOrd} {q : Cell S.carrier → ExtOrd}
    (he : ∀ c, p (ScopeBoundary.toCell D B hB c) = q (S.original c)) (d : Cell S.carrier) :
    paste sem hB S p q (r d) = q d := by
  unfold paste localCell
  rw [Equiv.symm_apply_apply]
  exact ProfileFaceUnion.paste_right _ _ he d

theorem paste_lawful {p : Cell D → ExtOrd} {q : Cell S.carrier → ExtOrd}
    (hp : RespectsSemantics sem p) (hq : RespectsSemantics S.rows q)
    (he : ∀ c, p (ScopeBoundary.toCell D B hB c) = q (S.original c)) :
    RespectsSemantics (rows sem hB S hsep) (paste sem hB S p q) := by
  apply lawful_of_restrictions sem hB S hsep
  · simpa only [Function.comp_def, paste_old] using hp
  · simpa only [Function.comp_def, paste_local sem hB S he] using hq

def render {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) (ht : ∀ d, p d ≠ ⊤)
    (G : Finset ExtOrd) (θ : ExtOrd) : Cell K → ExtOrd :=
  paste sem hB S p (S.render ((boundaryFace sem hB).restrict hp)
    (fun c => ht (ScopeBoundary.toCell D B hB c)) G θ)

variable {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) (ht : ∀ d, p d ≠ ⊤)
variable {G : Finset ExtOrd} {θ : ExtOrd}

theorem render_old (d : Cell D) : render sem hB S hp ht G θ (l d) = p d :=
  paste_old sem hB S _ _ d

theorem render_local (hG : ∀ z ∈ G, SelfVis k z) (hθ : SelfVis k θ) (d : Cell S.carrier) :
    render sem hB S hp ht G θ (r d) =
      S.render ((boundaryFace sem hB).restrict hp)
        (fun c => ht (ScopeBoundary.toCell D B hB c)) G θ d :=
  paste_local sem hB S (fun c => (S.readback ((boundaryFace sem hB).restrict hp)
    (fun c => ht (ScopeBoundary.toCell D B hB c)) hG hθ c).symm) d

theorem render_lawful (hG : ∀ z ∈ G, SelfVis k z) (hθ : SelfVis k θ) :
    RespectsSemantics (rows sem hB S hsep) (render sem hB S hp ht G θ) :=
  paste_lawful sem hB S hsep hp (S.lawful _ _ hG hθ)
    (fun c => (S.readback ((boundaryFace sem hB).restrict hp)
      (fun c => ht (ScopeBoundary.toCell D B hB c)) hG hθ c).symm)

theorem render_bound (hG : ∀ z ∈ G, SelfVis k z) (hθ : SelfVis k θ)
    (hb : ∀ d, p d ≤ θ) (d : Cell K) : render sem hB S hp ht G θ d ≤ θ := by
  rcases covered sem hB S d with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · rw [render_old]; exact hb c
  · rw [render_local sem hB S hp ht hG hθ]
    exact S.bound _ _ hθ (fun c => hb _) c

theorem render_proper (hG : ∀ z ∈ G, SelfVis k z) (hθ : SelfVis k θ)
    (hb : ∀ d, p d ≤ θ) (htθ : θ ≠ ⊤) (d : Cell K) :
    render sem hB S hp ht G θ d ≠ ⊤ :=
  ne_top_of_le_ne_top htθ (render_bound sem hB S hp ht hG hθ hb d)

theorem render_supported {X : Type*} {v : X → ExtOrd} {L : ℕ} (hk : k ≤ L)
    (hG : ∀ z ∈ G, SelfVis L z) (hθ : SelfVis k θ) (hθG : θ ∈ G)
    (hv : ∀ d, Supported L (G : Set ExtOrd) v (p d)) (d : Cell K) :
    Supported L (G : Set ExtOrd) v (render sem hB S hp ht G θ d) := by
  rcases covered sem hB S d with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · rw [render_old]; exact hv c
  · rw [render_local sem hB S hp ht (fun z hz => selfVis_mono (hG z hz) hk) hθ]
    exact (S.support _ _ hk hθG c).substitute hG (fun c => hv _)

theorem render_agreement {q : Cell D → ExtOrd} (hq : RespectsSemantics sem q)
    (htq : ∀ d, q d ≠ ⊤) (hG : ∀ z ∈ G, SelfVis k z) (hθ : SelfVis k θ)
    {γ : ExtOrd} (hγ : γ ∈ G) (hγθ : γ ≤ θ) (he : Agree p q γ) :
    Agree (render sem hB S hp ht G θ) (render sem hB S hq htq G θ) γ := by
  intro d
  rcases covered sem hB S d with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · rw [render_old, render_old]; exact he c
  · rw [render_local sem hB S hp ht hG hθ, render_local sem hB S hq htq hG hθ]
    exact S.agreement _ _ _ _ hG hθ hγ hγθ (fun c => he _) c

end
end VaughtConjecture.Knight.OrderedScopeRelocation

end

end _Consolidated_019

-- Source: VaughtConjecture.Knight.OrderedScopeObligations
section _Consolidated_020

/-! # Lifting and owner classification after scope installation

Previously completed targets keep their complete lower domains. The new scope
uses the local operator's proved bountifulness. No bountifulness of the ambient
partial carrier is assumed. These are the per-step receipts for scope iteration,
not a claim that every scope has already been completed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrderedScopeRelocation
open AmalgamationPlan Transform Value ExtOrd CoatomBoundaryExtension
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B : Finset ι}
variable {D : CellScheme A} (sem : Semantics D) (hB : B ∈ D.plan) {k : ℕ}
variable (S : OrdinaryScopeOperator.Core (ScopeBoundary.rows D B hB sem) k)
variable (hsep : Separated (D := D) (B := B))
local notation "K" => carrier sem hB S
local notation "l" => old sem hB S
local notation "r" => localCell sem hB S

def retainedFace {C : Finset ι} {E : CellScheme C} {semE : Semantics E}
    (F : ExactSemanticFace semE sem) (hC : ¬ B ⊆ C) :
    ExactSemanticFace semE (rows sem hB S hsep) where
  map := F.map.trans ⟨l, (old_order sem hB S).injective⟩
  index d := (old_index sem hB S _).trans (F.index d)
  exhaustive z hz := by
    rcases classify sem hB S z with ⟨d, rfl⟩ | he
    · have hd : D.scope d ⊆ C := by
        simpa only [CellScheme.scope, old_index] using hz
      obtain ⟨e, rfl⟩ := F.exhaustive d hd
      exact ⟨e, rfl⟩
    · exact False.elim (hC (he ▸ hz))
  row c d := (row_old sem hB S hsep (F.map c) (F.belowMap c d)).trans (F.row c d)

theorem retainedFace_order {C : Finset ι} {E : CellScheme C} {semE : Semantics E}
    (F : ExactSemanticFace semE sem) (hC : ¬ B ⊆ C) (hF : StrictMono F.map) :
    StrictMono (retainedFace sem hB S hsep F hC).map := (old_order sem hB S).comp hF

/-- All earlier targets not containing this new scope are literally unchanged. -/
def oldLower (J : Finset ι × ℕ) (hJ : ¬ B ⊆ J.1) : D.below J ≃ (K).below J :=
  Equiv.ofBijective (fun d => ⟨l d.1, by rw [old_index]; exact d.2⟩) ⟨by
    intro d e h
    exact Subtype.ext ((old_order sem hB S).injective (congrArg Subtype.val h)), by
    intro z
    rcases classify sem hB S z.1 with ⟨d, hd⟩ | hd
    · refine ⟨⟨d, ?_⟩, Subtype.ext hd⟩
      simpa only [← hd, old_index] using z.2
    · exact False.elim (hJ (hd ▸ z.2.1))⟩

theorem oldLower_respects (J : Finset ι × ℕ) (hJ : ¬ B ⊆ J.1)
    (p : D.below J → ExtOrd) :
    RespectsSemanticsBelow sem J p ↔
      RespectsSemanticsBelow (rows sem hB S hsep) J (p ∘ (oldLower sem hB S J hJ).symm) :=
  respects_iff_of_equiv (oldLower sem hB S J hJ)
    (fun d => (congrArg Prod.snd (old_index sem hB S d.1)).symm)
    (fun d e => by
      change D.scope d.1 ⊆ D.scope e.1 ↔ ((K).cell (l d.1)).1 ⊆ ((K).cell (l e.1)).1
      rw [old_index, old_index]; rfl)
    (fun c d _ => (row_old sem hB S hsep c.1 d).symm) p

theorem oldLower_pullback (J : Finset ι × ℕ) (hJ : ¬ B ⊆ J.1)
    (q : (K).below J → ExtOrd) :
    RespectsSemanticsBelow (rows sem hB S hsep) J q ↔
      RespectsSemanticsBelow sem J (q ∘ oldLower sem hB S J hJ) := by
  have h := oldLower_respects sem hB S hsep J hJ (q ∘ oldLower sem hB S J hJ)
  simpa only [Function.comp_def, Equiv.apply_symm_apply] using h.symm

theorem old_lift {I J : Finset ι × ℕ} (h : GradedLe I J) (hJ : ¬ B ⊆ J.1)
    (hb : CappedLift sem h) : CappedLift (rows sem hB S hsep) h := by
  have hI : ¬ B ⊆ I.1 := fun hi => hJ (hi.trans h.1)
  let eJ := oldLower sem hB S J hJ
  let eI := oldLower sem hB S I hI
  intro p q γ hp hq hγ hc
  apply bountiful_of_equiv (sem' := rows sem hB S hsep) (sem := sem)
    h h eJ.symm eI.symm ?_ ?_ ?_ hb rfl p q γ hp hq hγ hc
  · intro d
    apply eJ.injective
    rw [Equiv.apply_symm_apply]
    apply Subtype.ext
    exact (congrArg Subtype.val (eI.apply_symm_apply d)).symm
  · exact oldLower_pullback sem hB S hsep J hJ
  · exact oldLower_pullback sem hB S hsep I hI

theorem local_lift {I J : Finset ι × ℕ} (h : GradedLe I J)
    (hI : I ∈ Plan.gradedPlan D.plan) (hJ : J ∈ Plan.gradedPlan D.plan) (hJB : J.1 ⊆ B) :
    CappedLift (rows sem hB S hsep) h := by
  by_cases he : I = J
  · subst J; exact lift_refl
  · have memLocal : ∀ T ∈ Plan.gradedPlan D.plan, T.1 ⊆ B →
        T ∈ Plan.gradedPlan S.carrier.plan := by
      intro T hT hTB
      obtain ⟨hp, hg, hc⟩ := Plan.mem_gradedPlan.mp hT
      rw [S.plan]
      exact Plan.mem_gradedPlan.mpr
        ⟨Finset.mem_inter.mpr ⟨hp, Finset.mem_powerset.mpr hTB⟩, hg, hc⟩
    exact (localFace sem hB S hsep).lift hJB (memLocal I hI (h.1.trans hJB))
      (memLocal J hJ hJB) h he S.bountiful

/-- Installation preserves old completeness and adds the newly completed indices. -/
theorem complete_at (J : Finset ι × ℕ)
    (h : (∃ d : Cell D, D.cell d = J) ∨ ∃ d : Cell S.carrier, S.carrier.cell d = J) :
    ∃ d : Cell K, (K).cell d = J := by
  rcases h with ⟨d, hd⟩ | ⟨d, hd⟩
  · exact ⟨l d, (old_index sem hB S d).trans hd⟩
  · exact ⟨r d, (local_index sem hB S d).trans hd⟩

/-- The selected-display decoder needs this alternative, not global shortness. -/
def OwnerClassification {X : Type*} (original : X → Cell D) : Prop :=
  ∀ c : Cell D, (∀ d, SharpWitnessComposition.Short (D.grade c) (sem.E c d)) ∨
    ∀ d : D.below (D.cell c), ∃ x, original x = d.1

theorem ownerClassification {X : Type*} (original : X → Cell D)
    (hc : OwnerClassification sem original) :
    OwnerClassification (rows sem hB S hsep) (l ∘ original) := by
  intro z
  rcases classify sem hB S z with ⟨c, rfl⟩ | hz
  · rcases hc c with hshort | horiginal
    · left
      intro d
      obtain ⟨e, rfl⟩ := (oldBelow sem hB S hsep c).surjective d
      change SharpWitnessComposition.Short ((K).cell (l c)).2
        ((rows sem hB S hsep).E (l c) _)
      rw [row_old, old_index]
      exact hshort e
    · right
      intro d
      obtain ⟨e, rfl⟩ := (oldBelow sem hB S hsep c).surjective d
      obtain ⟨x, hx⟩ := horiginal e
      exact ⟨x, congrArg l hx⟩
  · obtain ⟨c, rfl⟩ := local_exhaustive sem hB S z (subset_of_eq hz)
    have hc : S.carrier.scope c = B := by
      simpa only [CellScheme.scope, local_index] using hz
    left
    intro d
    obtain ⟨e, rfl⟩ := (localBelow sem hB S c).surjective d
    change SharpWitnessComposition.Short ((K).cell (r c)).2
      ((rows sem hB S hsep).E (r c) _)
    rw [row_local, local_index]
    exact S.short c hc e

/-- The initial inventory is itself the original-field inventory, regardless
of the lengths of any of its rows. -/
theorem ownerClassification_initial : OwnerClassification sem (id : Cell D → Cell D) :=
  fun _ => Or.inr (fun d => ⟨d.1, rfl⟩)

/-- A later incomparable or larger scope remains separated from all installed
owners. This is the separation invariant used by increasing-scope iteration. -/
theorem separated_next {C : Finset ι} (hc : Separated (D := D) (B := C))
    (hCB : ¬ C ⊆ B) : Separated (D := K) (B := C) := by
  intro z hz
  rcases classify sem hB S z with ⟨d, rfl⟩ | hd
  · apply hc d
    simpa only [CellScheme.scope, old_index] using hz
  · exact hCB (hd ▸ hz)

theorem separated_next_of_card {C : Finset ι} (hc : Separated (D := D) (B := C))
    (hcard : B.card ≤ C.card) (hne : C ≠ B) : Separated (D := K) (B := C) :=
  separated_next sem hB S hc (fun h => hne (Finset.eq_of_subset_of_card_le h hcard))

/-- Relocation transports the *universal* mute receipt, not merely the bottom
label of the selected display. Higher ambient owners are not bounded here. -/
theorem completed_highest_inactive (hk : 0 < k) (hcard : B.card = k + 1)
    {p : Cell (carrier sem hB (S.finish hk hcard)) → ExtOrd}
    (hp : RespectsSemantics (rows sem hB (S.finish hk hcard) hsep) p)
    (d : Cell (carrier sem hB (S.finish hk hcard)))
    (hdB : (carrier sem hB (S.finish hk hcard)).scope d ⊆ B)
    (hd : (carrier sem hB (S.finish hk hcard)).grade d = k + 1) : p d = ⊥ := by
  obtain ⟨c, rfl⟩ := local_exhaustive sem hB (S.finish hk hcard) d hdB
  have hg : (S.finish hk hcard).carrier.grade c = k + 1 := by
    simpa only [CellScheme.grade, local_index] using hd
  exact S.finish_highest_inactive hk hcard
    ((localFace sem hB (S.finish hk hcard) hsep).restrict hp) c hg

end

section InitialBoundary
variable {ι : Type*} [DecidableEq ι] {A L R B : Finset ι}
variable {P : Finset (Finset ι)} {m nL nR : ℕ}

/-- On the actual ordered input boundary, being mixed supplies precisely the
separation used by relocation, even when a private owner has a higher grade. -/
theorem boundary_separated (I : WholeDonorBoundary.Input A L R P m nL nR)
    (hL : ¬ B ⊆ L) (hR : ¬ B ⊆ R) : Separated (D := I.boundary) (B := B) := by
  intro d hd
  rcases (I.occupied_iff (I.boundary.cell_mem d)).mp ⟨d, rfl⟩ with hl | hr
  · exact hL (hd.trans hl)
  · exact hR (hd.trans hr)

end InitialBoundary
end VaughtConjecture.Knight.OrderedScopeRelocation

end

end _Consolidated_020

-- Source: VaughtConjecture.Knight.OrdinaryPlanScopeStep
section _Consolidated_021

/-! # The ordinary operation on an actual binary plan step

The two facets are the plan's actual erased facets, not the original small donor
substituted for an as-yet-unconstructed facet. Coverage and both height bounds
are derived here. The two legal facet schemes and their literal common face
are inputs to this local operation; global scope relocation and iteration still
have to construct those inputs coherently.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryPlanScopeStep
open AmalgamationPlan Transform Value ExtOrd AmalgamatedBoundaryPlan OrdinaryScopeOperator
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} (s : Step A)

theorem left_proper : A.erase s.a ≠ A :=
  fun he => Finset.notMem_erase s.a A (he.symm ▸ s.ha)

theorem right_proper : A.erase s.b ≠ A :=
  fun he => Finset.notMem_erase s.b A (he.symm ▸ s.hb)

/-- Includes the empty scope; no positive-grade witness is needed for coverage. -/
theorem coverage (T : Finset ι) (hT : T ∈ s.plan) (hTA : T ≠ A) :
    T ⊆ A.erase s.a ∨ T ⊆ A.erase s.b := by
  rcases Finset.mem_union.mp hT with hT | hT
  · rcases Finset.mem_union.mp hT with hT | hT
    · exact Or.inl (s.left_plan.subset_of_mem hT)
    · exact Or.inr (s.right_plan.subset_of_mem hT)
  · exact (hTA (Finset.mem_singleton.mp hT)).elim

theorem left_height {k : ℕ} (hcard : A.card = k + 1) : (A.erase s.a).card = k := by
  rw [Finset.card_erase_of_mem s.ha, hcard]
  omega

theorem right_height {k : ℕ} (hcard : A.card = k + 1) : (A.erase s.b).card = k := by
  rw [Finset.card_erase_of_mem s.hb, hcard]
  omega

variable {m nL nR : ℕ}
variable (I : WholeDonorBoundary.Input A (A.erase s.a) (A.erase s.b) s.plan m nL nR)
variable (k : ℕ) (hk : 0 < k) (hcard : A.card = k + 1)

/-- The constructed lower operation on this precise plan step. -/
def lower : OrdinaryScopeOperator.Core I.rows k :=
  OrdinaryScopeOperator.build I (hBA := left_proper s) (hCA := right_proper s)
    (hcover := coverage s) k hk hcard (left_height s hcard).ge (right_height s hcard).ge

/-- The same operation, closed with a zero highest row. -/
def completed : OrdinaryScopeOperator.Core I.rows (k + 1) := (lower s I k hk hcard).finish hk hcard

theorem complete : (completed s I k hk hcard).carrier.IsComplete :=
  (lower s I k hk hcard).finish_complete hk hcard

def leftFace : ExactSemanticFace I.leftRows (completed s I k hk hcard).rows :=
  (completed s I k hk hcard).face I.leftFace
    (fun h => Finset.notMem_erase s.a A (h s.ha))

def rightFace : ExactSemanticFace I.rightRows (completed s I k hk hcard).rows :=
  (completed s I k hk hcard).face I.rightFace
    (fun h => Finset.notMem_erase s.b A (h s.hb))

theorem left_order : StrictMono (leftFace s I k hk hcard).map :=
  (completed s I k hk hcard).face_order I.leftFace _ I.left_order

theorem right_order : StrictMono (rightFace s I k hk hcard).map :=
  (completed s I k hk hcard).face_order I.rightFace _ I.right_order

/-- Every highest-grade label is forced bottom, including in arbitrary lawful
sections used by a later scope's lifting request. -/
theorem highest_inactive {p : Cell (completed s I k hk hcard).carrier → ExtOrd}
    (hp : RespectsSemantics (completed s I k hk hcard).rows p)
    (d : Cell (completed s I k hk hcard).carrier)
    (hd : (completed s I k hk hcard).carrier.grade d = k + 1) : p d = ⊥ :=
  (lower s I k hk hcard).finish_highest_inactive hk hcard hp d hd

/-- A literal ordered input face also retains its selected values. -/
theorem render_left {p : Cell I.boundary → ExtOrd} (hp : RespectsSemantics I.rows p)
    (ht : ∀ d, p d ≠ ⊤) {G : Finset ExtOrd} {θ : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis (k + 1) z) (hθ : SelfVis (k + 1) θ)
    (d : Cell I.leftScheme) :
    (completed s I k hk hcard).render hp ht G θ ((leftFace s I k hk hcard).map d) =
      p (I.leftFace.map d) :=
  (completed s I k hk hcard).readback hp ht hG hθ (I.leftFace.map d)

theorem render_right {p : Cell I.boundary → ExtOrd} (hp : RespectsSemantics I.rows p)
    (ht : ∀ d, p d ≠ ⊤) {G : Finset ExtOrd} {θ : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis (k + 1) z) (hθ : SelfVis (k + 1) θ)
    (d : Cell I.rightScheme) :
    (completed s I k hk hcard).render hp ht G θ ((rightFace s I k hk hcard).map d) =
      p (I.rightFace.map d) :=
  (completed s I k hk hcard).readback hp ht hG hθ (I.rightFace.map d)

end
end VaughtConjecture.Knight.OrdinaryPlanScopeStep

end

end _Consolidated_021

-- Source: VaughtConjecture.Knight.OrdinaryRawScope
section _Consolidated_022

/-! # The ordinary producer on its actual raw boundary

Factor the existing canonical constructors over their old-boundary premises.
No second enumeration, independently chosen facet, or output lifting theorem
is supplied. The binary facets and their common plan come from this plan.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryRawScope
open AmalgamationPlan Transform Value ExtOrd CoatomBoundaryExtension
open OrdinaryScopeOperator AmalgamatedBoundaryPlan
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D)

/-- Properties of the existing proper boundary, not of a prospective output. -/
structure Ready : Prop where
  proper : ∀ d : Cell D, D.scope d ≠ A
  consistent : sem.IsConsistent
  coded : sem.IsCoded
  lifts : CanonicalCoatomBountiful.OldLifts sem
  complete : ∀ J ∈ Plan.gradedPlan D.plan, J.1 ≠ A → ∃ d, D.cell d = J

variable (H : Ready sem) (s : Step A) (hplan : D.plan = s.plan)

include hplan in
theorem left_mem : A.erase s.a ∈ D.plan := by
  rw [hplan]
  exact Finset.mem_union_left _ (Finset.mem_union_left _ s.left_plan.domain_mem)

include hplan in
theorem right_mem : A.erase s.b ∈ D.plan := by
  rw [hplan]
  exact Finset.mem_union_left _ (Finset.mem_union_right _ s.right_plan.domain_mem)

include hplan in
theorem overlap_mem : A.erase s.a ∩ A.erase s.b ∈ D.plan := by
  rw [hplan, erased_inter]
  exact Finset.mem_union_left _ (Finset.mem_union_left _ s.common_left)

include hplan in
theorem coverage (C : Finset ι) (hC : C ∈ D.plan) (hCA : C ≠ A) :
    C ⊆ A.erase s.a ∨ C ⊆ A.erase s.b :=
  OrdinaryPlanScopeStep.coverage s C (hplan ▸ hC) hCA

include H in
theorem boundary_grade {k : ℕ} (hA : A.card ≤ k + 1) (d : Cell D) : D.grade d ≤ k := by
  have hc := Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr
    ⟨D.isPlan.subset_of_mem (D.scope_mem_plan d), H.proper d⟩)
  have hg := D.grade_le_card_scope d
  omega

private def bottomProfile (j : ℕ) : CanonicalFieldLayer.Profile sem j (Cell D) id := by
  refine ⟨fun _ => ⊥, ⟨?_, ?_, ?_⟩, rfl, fun _ => bot_ne_top⟩
  · intro d; exact (extVisibilityReplace_bot _ _).symm
  · intro c
    simpa only [Function.comp_apply, min_self] using TransformsTo.to_bot (sem.E c)
  · intro _ b _ _; exact ⟨b, rfl, le_rfl⟩

def one (hA : 1 ≤ A.card) (hg : ∀ d : Cell D, D.grade d ≤ 1)
    (hL : 1 ≤ (A.erase s.a).card) (hR : 1 ≤ (A.erase s.b).card) :
    OrdinaryScopeOperator.Core sem 1 where
  carrier := CanonicalOneCoatom.scheme sem hA
  rows := CanonicalOneCoatom.rows sem hA H.proper hg
  plan := rfl
  original := OrderEmbedding.ofStrictMono (CanonicalOneCoatom.old sem hA)
    (SourceLayerCarrier.old_order _ _ _ _ _)
  index d := SourceLayerCarrier.cell_toCell _ _ _ _ _ (.inl d)
  coverage d := by
    obtain ⟨x, rfl⟩ := (SourceLayerCarrier.enumeration D
      (CanonicalFieldLayer.Profile sem 1 (Cell D) id) 1 (by decide) hA).surjective d
    cases x with
    | inl c => exact Or.inl ⟨c, rfl⟩
    | inr q => exact Or.inr (congrArg Prod.fst (SourceLayerCarrier.cell_toCell _ _ _ _ _ _))
  row := CanonicalFieldLayer.inherited_row sem 1 (Cell D) id (by decide) hA H.proper hg
  consistent := CanonicalFieldLayer.consistent sem 1 (Cell D) id (by decide) hA
    H.proper hg H.consistent
  coded := CanonicalSeedCoding.fieldLayer sem 1 (Cell D) id (by decide) hA H.proper hg H.coded
  bountiful := CanonicalOneCoatom.bountiful sem hA H.proper hg H.lifts
    (left_mem s hplan) (right_mem s hplan)
    (OrdinaryPlanScopeStep.left_proper s) (OrdinaryPlanScopeStep.right_proper s)
    hL hR (overlap_mem s hplan) (coverage s hplan)
    (fun C hC hCA hc => H.complete (C, 1) (Plan.mem_gradedPlan.mpr ⟨hC, Nat.zero_lt_one, hc⟩) hCA)
  grade := (CanonicalFieldLayer.data sem 1 (Cell D) id (by decide) hA H.proper hg).max_grade
  complete J hJ hj := by
    have hj1 : J.2 = 1 := by have := (Plan.mem_gradedPlan.mp hJ).2.1; omega
    by_cases hJA : J.1 = A
    · exact ⟨(CanonicalFieldLayer.controller sem 1 (Cell D) id (by decide) hA
        (bottomProfile sem 1)).1,
        (CanonicalFieldLayer.controller sem 1 (Cell D) id (by decide) hA
          (bottomProfile sem 1)).2.trans (Prod.ext hJA.symm hj1.symm)⟩
    · obtain ⟨d, hd⟩ := H.complete J hJ hJA
      exact ⟨CanonicalOneCoatom.old sem hA d,
        (SourceLayerCarrier.cell_toCell _ _ _ _ _ (.inl d)).trans hd⟩
  short := CanonicalFieldLayer.full_source_short sem 1 (Cell D) id (by decide) hA H.proper hg
  render := CanonicalFieldLayer.sectionOf sem 1 (Cell D) id (by decide) hA H.proper hg
  readback := CanonicalFieldLayer.section_old sem 1 (Cell D) id (by decide) hA H.proper hg
  lawful := CanonicalFieldLayer.section_lawful sem 1 (Cell D) id (by decide) hA H.proper hg
  bound := CanonicalFieldLayer.section_bound sem 1 (Cell D) id (by decide) hA H.proper hg
  support := CanonicalFieldLayer.section_supported sem 1 (Cell D) id (by decide) hA H.proper hg
  agreement := fun hp ht hq htq => CanonicalFieldLayer.section_agreement sem 1 (Cell D) id
    (by decide) hA H.proper hg hp ht hq htq

def two (hA : 3 ≤ A.card) (hg : ∀ d : Cell D, D.grade d ≤ 2)
    (hL : 2 ≤ (A.erase s.a).card) (hR : 2 ≤ (A.erase s.b).card) :
    OrdinaryScopeOperator.Core sem 2 where
  carrier := CanonicalPairLocalSections.carrier sem (by omega)
  rows := CanonicalPairLocalSections.semantics sem (by omega) H.proper
  plan := rfl
  original := CanonicalRecursiveInventory.boundary sem 2 (by omega)
  index := CanonicalRecursiveInventory.boundary_cell sem 2 (by omega)
  coverage d := by
    rcases RecursiveSourceCarrier.classify D (CanonicalRecursiveInventory.Profile sem)
      2 (by omega) d with ⟨c, rfl⟩ | ⟨j, _, _, he⟩
    · exact Or.inl ⟨c, rfl⟩
    · exact Or.inr (congrArg Prod.fst he)
  row := GradeCutPairRows.old_row D _ _ 1 2 (by decide)
    (CanonicalPairLocalSections.one_le (by omega)) (by decide) (by omega) H.proper
    (by decide) sem (CanonicalPairLocalSections.smallRows sem (by omega) H.proper)
  consistent := CanonicalPairBoundary.consistent sem 1 2 (by decide) (by omega) (by decide)
    (by omega) H.proper (by decide) H.consistent
  coded := CanonicalSeedCoding.pair sem (by omega) H.proper H.coded
  bountiful := by
    apply EffectiveGradeLifting.bountiful_of_bounded_same_grade
      (CanonicalRecursiveCoverage.grade_bound sem 2 (by omega) hg) (by decide : 0 < 2)
    intro C T j hC hT hj hCT
    exact CanonicalPairLowerLifting.lower_lift sem H.proper (by omega) H.lifts
      (left_mem s hplan) (right_mem s hplan)
      (OrdinaryPlanScopeStep.left_proper s) (OrdinaryPlanScopeStep.right_proper s)
      hL hR (overlap_mem s hplan) (coverage s hplan)
      (fun C hC hCA j hj hjC _ => H.complete (C, j) (Plan.mem_gradedPlan.mpr ⟨hC, hj, hjC⟩) hCA)
      hC hT ⟨hCT, le_rfl⟩ hj
  grade := CanonicalRecursiveCoverage.grade_bound sem 2 (by omega) hg
  complete := CanonicalRecursiveCoverage.complete_through sem 2 (by omega) H.complete
  short := CanonicalProperOwnerSections.lower_full_short sem 3 (by decide) hA H.proper
  render := fun hp ht => CanonicalPairLocalSections.sectionOf sem (by omega) H.proper
    (by omega : 2 ≤ A.card) (hp.toBelow (A, A.card)) ht
  readback := by
    intro p hp ht G θ _ _ d
    exact CanonicalPairLocalSections.section_old sem (by omega) H.proper
      (by omega : 2 ≤ A.card) (hp.toBelow (A, A.card)) ht d
  lawful := by
    intro p hp ht G θ hG hθ
    apply (CanonicalPairLocalSections.section_lawful sem (by omega) H.proper
      (by omega : 2 ≤ A.card) (hp.toBelow (A, A.card)) ht hG hθ).toRespects
    intro d
    exact ⟨(CanonicalPairLocalSections.carrier sem (by omega)).isPlan.subset_of_mem
      ((CanonicalPairLocalSections.carrier sem (by omega)).scope_mem_plan d),
      (CanonicalRecursiveCoverage.grade_bound sem 2 (by omega) hg d).trans (by omega)⟩
  bound := fun hp ht => CanonicalPairLocalSections.section_bound sem (by omega) H.proper
    (by omega : 2 ≤ A.card) (hp.toBelow (A, A.card)) ht
  support := fun hp ht => CanonicalPairLocalSections.section_supported sem (by omega) H.proper
    (by omega : 2 ≤ A.card) (hp.toBelow (A, A.card)) ht
  agreement := fun hp ht hq htq => CanonicalPairLocalSections.section_agreement sem
    (by omega) H.proper
    (by omega : 2 ≤ A.card) (hp.toBelow (A, A.card)) ht (hq.toBelow (A, A.card)) htq

def higher (n : ℕ) (hA : n + 3 ≤ A.card) (hg : ∀ d : Cell D, D.grade d ≤ n + 3)
    (hL : n + 3 ≤ (A.erase s.a).card) (hR : n + 3 ≤ (A.erase s.b).card) :
    OrdinaryScopeOperator.Core sem (n + 3) where
  carrier := CanonicalRecursiveContract.carrier sem n hA
  rows := CanonicalRecursiveSemantics.rows sem H.proper n hA
  plan := CanonicalRecursiveBoundaryTransport.plan_eq sem (n + 3) hA
  original := CanonicalRecursiveInventory.boundary sem (n + 3) hA
  index := CanonicalRecursiveInventory.boundary_cell sem (n + 3) hA
  coverage d := by
    rcases RecursiveSourceCarrier.classify D (CanonicalRecursiveInventory.Profile sem)
      (n + 3) hA d with ⟨c, rfl⟩ | ⟨j, _, _, he⟩
    · exact Or.inl ⟨c, rfl⟩
    · exact Or.inr (congrArg Prod.fst he)
  row := CanonicalRecursiveLiteralRows.row sem H.proper n hA
  consistent := CanonicalRecursiveSemantics.consistent sem H.proper H.consistent n hA
  coded := CanonicalRecursiveCoding.coded sem H.proper H.coded n hA
  bountiful := by
    apply EffectiveGradeLifting.bountiful_of_bounded_same_grade
      (CanonicalRecursiveCoverage.grade_bound sem (n + 3) hA hg) (by omega : 0 < n + 3)
    intro C T j hC hT hj hCT
    rw [CanonicalRecursiveBoundaryTransport.plan_eq] at hC hT
    exact CanonicalRecursiveInitialized.lift sem H.proper H.consistent H.lifts
      (left_mem s hplan) (right_mem s hplan)
      (OrdinaryPlanScopeStep.left_proper s) (OrdinaryPlanScopeStep.right_proper s)
      (overlap_mem s hplan) (coverage s hplan) n hA hL hR
      (fun C hC hCA j hj hjC _ => H.complete (C, j) (Plan.mem_gradedPlan.mpr ⟨hC, hj, hjC⟩) hCA)
      hC hT ⟨hCT, le_rfl⟩ hj
  grade := CanonicalRecursiveCoverage.grade_bound sem (n + 3) hA hg
  complete := CanonicalRecursiveCoverage.complete_through sem (n + 3) hA H.complete
  short := (CanonicalRecursiveSemantics.state sem H.proper n hA).full_short
  render := fun hp ht => (CanonicalRecursiveSemantics.state sem H.proper n hA).sectionOf
    hA (hp.toBelow (A, A.card)) ht
  readback := fun hp ht => (CanonicalRecursiveSemantics.state sem H.proper n hA).section_boundary
    hA (hp.toBelow (A, A.card)) ht
  lawful := by
    intro p hp ht G θ hG hθ
    apply ((CanonicalRecursiveSemantics.state sem H.proper n hA).section_lawful
      hA (hp.toBelow (A, A.card)) ht hG hθ).toRespects
    intro d
    exact ⟨(CanonicalRecursiveContract.carrier sem n hA).isPlan.subset_of_mem
      ((CanonicalRecursiveContract.carrier sem n hA).scope_mem_plan d),
      (CanonicalRecursiveCoverage.grade_bound sem (n + 3) hA hg d).trans hA⟩
  bound := fun hp ht => (CanonicalRecursiveSemantics.state sem H.proper n hA).section_bound
    hA (hp.toBelow (A, A.card)) ht
  support := fun hp ht => (CanonicalRecursiveSemantics.state sem H.proper n hA).section_supported
    hA (hp.toBelow (A, A.card)) ht
  agreement := fun hp ht hq htq =>
    (CanonicalRecursiveSemantics.state sem H.proper n hA).section_agreement
    hA (hp.toBelow (A, A.card)) ht (hq.toBelow (A, A.card)) htq

/-- Construct the operation on this raw boundary; derive the binary facets
from its actual plan, rather than requesting legal copies of those facets. -/
def build (k : ℕ) (hk : 0 < k) (hcard : A.card = k + 1) :
    OrdinaryScopeOperator.Core sem k := by
  let s := Classical.choose (exists_step D.isPlan (by omega : 2 ≤ A.card))
  have hplan := Classical.choose_spec (exists_step D.isPlan (by omega : 2 ≤ A.card))
  have hL := (OrdinaryPlanScopeStep.left_height s hcard).ge
  have hR := (OrdinaryPlanScopeStep.right_height s hcard).ge
  have hg := boundary_grade sem H hcard.le
  rcases k with _ | _ | _ | n
  · omega
  · exact one sem H s hplan.symm (by omega) hg hL hR
  · exact two sem H s hplan.symm (by omega) hg hL hR
  · exact higher sem H s hplan.symm n (by omega) hg hL hR

end

section Mute
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable {sem : Semantics D} {k : ℕ} (S : OrdinaryScopeOperator.Core sem k)

theorem completed_highest_row (hk : 0 < k) (hcard : A.card = k + 1)
    (c : Cell (S.finish hk hcard).carrier)
    (hc : (S.finish hk hcard).carrier.grade c = k + 1)
    (d : (S.finish hk hcard).carrier.below ((S.finish hk hcard).carrier.cell c)) :
    (S.finish hk hcard).rows.E c d = ⊥ := by
  rcases OrdinaryScopeMute.covered S.carrier k (k + 1) (Nat.lt_succ_self k) hcard.ge c with
    ⟨c, rfl⟩ | rfl
  · have he := congrArg Prod.snd
      (MaximalFullLayer.old_index S.carrier k (k + 1) (Nat.lt_succ_self k) hcard.ge c)
    have hg : S.carrier.grade c = k + 1 := he.symm.trans hc
    have := S.grade c
    omega
  · exact OrdinaryScopeMute.apex_row S.carrier S.rows k (k + 1) S.grade
      (Nat.lt_succ_self k) hcard.ge d

end Mute
end VaughtConjecture.Knight.OrdinaryRawScope

end

end _Consolidated_022

-- Source: VaughtConjecture.Knight.OrdinaryScopeIteration
section _Consolidated_023

/-! # Coherent iteration of ordinary proper scopes

The state records already completed targets. The successor derives the raw
local producer's premises from those targets, constructs its rows, and installs
them in the same ambient inventory. No local operator is an input to the step.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryScopeIteration
open AmalgamationPlan Transform Value ExtOrd CoatomBoundaryExtension
open SourcePrefixRows OrbitPrefixSupport
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D₀ : CellScheme A}
variable (sem₀ : Semantics D₀) (F₀ : Finset (Finset ι)) (N : ℕ)
variable (G : Finset ExtOrd) (θ : ExtOrd)

/-- An actual partial carrier, its completed-target ledger, and its renderer.
`initial`, `step`, and finite iteration below construct these records. -/
structure State (F : Finset (Finset ι)) where
  carrier : CellScheme A
  rows : Semantics carrier
  plan : carrier.plan = D₀.plan
  consistent : rows.IsConsistent
  coded : rows.IsCoded
  original : Cell D₀ ↪o Cell carrier
  index : ∀ d, carrier.cell (original d) = D₀.cell d
  row : ∀ (c : Cell D₀) (d : D₀.below (D₀.cell c)),
    rows.E (original c) ⟨original d.1, by rw [index, index]; exact d.2⟩ = sem₀.E c d
  exhaustive : ∀ d, carrier.scope d ∈ F₀ → ∃ c, original c = d
  occupied : ∀ d, carrier.scope d ∈ F
  initial_le : F₀ ⊆ F
  scopes : F ⊆ D₀.plan
  proper : A ∉ F
  closed : ∀ B ∈ F, ∀ C ∈ D₀.plan, C ⊆ B → C ∈ F
  complete : ∀ J ∈ Plan.gradedPlan D₀.plan, J.1 ∈ F → ∃ d, carrier.cell d = J
  lifts : ∀ I J, I ∈ Plan.gradedPlan D₀.plan → J ∈ Plan.gradedPlan D₀.plan → J.1 ∈ F →
    (h : GradedLe I J) → CappedLift rows h
  classification : OrderedScopeRelocation.OwnerClassification rows original
  mute : ∀ c, carrier.grade c = (carrier.scope c).card → carrier.scope c ∉ F₀ →
    rows.E c ⟨c, GradedLe.refl _⟩ = ⊥
  render : ∀ {p : Cell D₀ → ExtOrd}, RespectsSemantics sem₀ p → (∀ d, p d ≤ θ) →
    Cell carrier → ExtOrd
  readback : ∀ {p} (hp : RespectsSemantics sem₀ p) (hb : ∀ d, p d ≤ θ) d,
    render hp hb (original d) = p d
  lawful : ∀ {p} (hp : RespectsSemantics sem₀ p) (hb : ∀ d, p d ≤ θ),
    RespectsSemantics rows (render hp hb)
  bound : ∀ {p} (hp : RespectsSemantics sem₀ p) (hb : ∀ d, p d ≤ θ) d, render hp hb d ≤ θ
  support : ∀ {p} (hp : RespectsSemantics sem₀ p) (hb : ∀ d, p d ≤ θ) d,
    Supported N (G : Set ExtOrd) p (render hp hb d)
  agreement : ∀ {p q} (hp : RespectsSemantics sem₀ p) (hb : ∀ d, p d ≤ θ)
    (hq : RespectsSemantics sem₀ q) (hqb : ∀ d, q d ≤ θ) {γ}, γ ∈ G → γ ≤ θ →
    Agree p q γ → Agree (render hp hb) (render hq hqb) γ

variable {sem₀ F₀ N G θ} {F : Finset (Finset ι)}
variable (X : State sem₀ F₀ N G θ F) {B : Finset ι}
variable (hB : B ∈ D₀.plan) (hnew : B ∉ F)
variable (hready : ∀ C ∈ D₀.plan, C ⊂ B → C ∈ F)

include hB hnew in
theorem separated : OrderedScopeRelocation.Separated (D := X.carrier) (B := B) := by
  intro d hd
  exact hnew (X.closed _ (X.occupied d) B hB hd)

def restricted := ScopeBoundary.scheme X.carrier B (X.plan.symm ▸ hB)
def restrictedRows := ScopeBoundary.rows X.carrier B (X.plan.symm ▸ hB) X.rows

include hnew hready in
theorem ready : OrdinaryRawScope.Ready (restrictedRows X hB) where
  proper d := by
    intro he
    exact separated X hB hnew (ScopeBoundary.toCell X.carrier B (X.plan.symm ▸ hB) d)
      (subset_of_eq he.symm)
  consistent := ScopeBoundary.consistent _ _ _ _ X.consistent
  coded := ScopeBoundary.coded _ _ _ _ X.coded
  complete J hJ hJB := by
    have hm := Plan.mem_gradedPlan.mp hJ
    have hmem : J.1 ∈ D₀.plan := X.plan ▸ (Finset.mem_inter.mp hm.1).1
    have hsub := Finset.mem_powerset.mp (Finset.mem_inter.mp hm.1).2
    have hd := hready J.1 hmem (Finset.ssubset_iff_subset_ne.mpr ⟨hsub, hJB⟩)
    obtain ⟨d, hd⟩ := X.complete J (Plan.mem_gradedPlan.mpr ⟨hmem, hm.2⟩) hd
    have hs : X.carrier.scope d ⊆ B := by change (X.carrier.cell d).1 ⊆ B; rwa [hd]
    obtain ⟨e, he⟩ := ScopeBoundary.exhaustive X.carrier B (X.plan.symm ▸ hB) hs
    exact ⟨e, (congrArg X.carrier.cell he).trans hd⟩
  lifts I J hI hJ hJB h := by
    have hm := Plan.mem_gradedPlan.mp hJ
    have hmem : J.1 ∈ D₀.plan := X.plan ▸ (Finset.mem_inter.mp hm.1).1
    have hsub := Finset.mem_powerset.mp (Finset.mem_inter.mp hm.1).2
    have hdone := hready J.1 hmem (Finset.ssubset_iff_subset_ne.mpr ⟨hsub, hJB⟩)
    have hi := Plan.mem_gradedPlan.mp hI
    have himem : I.1 ∈ D₀.plan := X.plan ▸ (Finset.mem_inter.mp hi.1).1
    have hb := X.lifts I J (Plan.mem_gradedPlan.mpr ⟨himem, hi.2⟩)
      (Plan.mem_gradedPlan.mpr ⟨hmem, hm.2⟩) hdone h
    let eJ := ScopeBoundary.belowEquiv X.carrier B (X.plan.symm ▸ hB) J hsub
    let eI := ScopeBoundary.belowEquiv X.carrier B (X.plan.symm ▸ hB) I (h.1.trans hsub)
    intro p q γ hp hq hγ hc
    exact bountiful_of_equiv h h eJ eI (fun _ => rfl)
      (ScopeBoundary.respects_iff _ _ _ _ _ _) (ScopeBoundary.respects_iff _ _ _ _ _ _)
      hb rfl p q γ hp hq hγ hc

variable (k : ℕ) (hk : 0 < k) (hcard : B.card = k + 1)

/-- The next operator is produced on the current carrier's literal restriction. -/
def localOperator : OrdinaryScopeOperator.Core (restrictedRows X hB) (k + 1) :=
  (OrdinaryRawScope.build _ (ready X hB hnew hready) k hk hcard).finish hk hcard

theorem local_complete : (localOperator X hB hnew hready k hk hcard).carrier.IsComplete :=
  (OrdinaryRawScope.build _ (ready X hB hnew hready) k hk hcard).finish_complete hk hcard

theorem local_highest_inactive
    {p : Cell (localOperator X hB hnew hready k hk hcard).carrier → ExtOrd}
    (hp : RespectsSemantics (localOperator X hB hnew hready k hk hcard).rows p)
    (d : Cell (localOperator X hB hnew hready k hk hcard).carrier)
    (hd : (localOperator X hB hnew hready k hk hcard).carrier.grade d = k + 1) : p d = ⊥ :=
  (OrdinaryRawScope.build _ (ready X hB hnew hready) k hk hcard).finish_highest_inactive
    hk hcard hp d hd

/-- Execute one new scope on the actual ambient carrier. All local lifting and
selected-section premises are derived above from the completed-target ledger. -/
def step (hBA : B ≠ A) (hN : k + 1 ≤ N)
    (hG : ∀ z ∈ G, SelfVis N z) (hθ : SelfVis N θ) (htθ : θ ≠ ⊤) (hθG : θ ∈ G) :
    State sem₀ F₀ N G θ (insert B F) := by
  classical
  let hBX : B ∈ X.carrier.plan := X.plan.symm ▸ hB
  let L := localOperator X hB hnew hready k hk hcard
  let sep := separated X hB hnew
  let K := OrderedScopeRelocation.carrier X.rows hBX L
  let ss := OrderedScopeRelocation.rows X.rows hBX L sep
  let l := OrderedScopeRelocation.old X.rows hBX L
  let r := OrderedScopeRelocation.localCell X.rows hBX L
  have hg : ∀ z ∈ G, SelfVis (k + 1) z := fun z hz => selfVis_mono (hG z hz) hN
  have hθ' : SelfVis (k + 1) θ := selfVis_mono hθ hN
  let render' {p : Cell D₀ → ExtOrd} (hp : RespectsSemantics sem₀ p) (hb : ∀ d, p d ≤ θ) :=
    OrderedScopeRelocation.render X.rows hBX L (X.lawful hp hb)
      (fun d => ne_top_of_le_ne_top htθ (X.bound hp hb d)) G θ
  refine {
    carrier := K
    rows := ss
    plan := X.plan
    consistent := OrderedScopeRelocation.consistent X.rows hBX L sep X.consistent
    coded := OrderedScopeRelocation.coded X.rows hBX L sep X.coded
    original := X.original.trans (OrderEmbedding.ofStrictMono l
      (OrderedScopeRelocation.old_order X.rows hBX L))
    index := fun d => (OrderedScopeRelocation.old_index X.rows hBX L _).trans (X.index d)
    row := fun c d => (OrderedScopeRelocation.row_old X.rows hBX L sep (X.original c)
      ⟨X.original d.1, by rw [X.index, X.index]; exact d.2⟩).trans (X.row c d)
    exhaustive := ?_
    occupied := ?_
    initial_le := fun _ h => Finset.mem_insert_of_mem (X.initial_le h)
    scopes := by
      intro C hC
      rcases Finset.mem_insert.mp hC with rfl | hC
      · exact hB
      · exact X.scopes hC
    proper := by simpa only [Finset.mem_insert, not_or] using And.intro hBA.symm X.proper
    closed := ?_
    complete := ?_
    lifts := ?_
    classification := OrderedScopeRelocation.ownerClassification X.rows hBX L sep
      X.original X.classification
    mute := ?_
    render := render'
    readback := ?_
    lawful := fun hp hb => OrderedScopeRelocation.render_lawful X.rows hBX L sep
      (X.lawful hp hb) _ hg hθ'
    bound := fun hp hb => OrderedScopeRelocation.render_bound X.rows hBX L
      (X.lawful hp hb) _ hg hθ' (X.bound hp hb)
    support := fun hp hb => OrderedScopeRelocation.render_supported X.rows hBX L
      (X.lawful hp hb) _ hN hG hθ' hθG (X.support hp hb)
    agreement := by
      intro p q hp hb hq hqb γ hγ hγθ he
      exact OrderedScopeRelocation.render_agreement X.rows hBX L
        (X.lawful hp hb) _ (X.lawful hq hqb) _ hg hθ' hγ hγθ
        (X.agreement hp hb hq hqb hγ hγθ he)
  }
  · intro z hz
    rcases OrderedScopeRelocation.classify X.rows hBX L z with ⟨d, rfl⟩ | hd
    · have hd : X.carrier.scope d ∈ F₀ := by
        simpa only [K, CellScheme.scope, OrderedScopeRelocation.old_index X.rows hBX L] using hz
      obtain ⟨e, rfl⟩ := X.exhaustive d hd
      exact ⟨e, rfl⟩
    · exact False.elim (hnew (X.initial_le (hd ▸ hz)))
  · intro z
    rcases OrderedScopeRelocation.classify X.rows hBX L z with ⟨d, rfl⟩ | hd
    · change (OrderedScopeRelocation.carrier X.rows hBX L).scope _ ∈ insert B F
      simpa only [CellScheme.scope, OrderedScopeRelocation.old_index X.rows hBX L] using
        (Finset.mem_insert_of_mem (X.occupied d) : X.carrier.scope d ∈ insert B F)
    · exact hd ▸ Finset.mem_insert_self B F
  · intro C hC T hT hTC
    rcases Finset.mem_insert.mp hC with hCB | hC
    · rw [hCB] at hTC
      by_cases he : T = B
      · exact he ▸ Finset.mem_insert_self B F
      · exact Finset.mem_insert_of_mem (hready T hT (Finset.ssubset_iff_subset_ne.mpr ⟨hTC, he⟩))
    · exact Finset.mem_insert_of_mem (X.closed C hC T hT hTC)
  · intro J hJ hJF
    rcases Finset.mem_insert.mp hJF with hJB | hJF
    · have hm := Plan.mem_gradedPlan.mp hJ
      have hJL : J ∈ Plan.gradedPlan L.carrier.plan := by
        rw [L.plan]
        exact Plan.mem_gradedPlan.mpr ⟨Finset.mem_inter.mpr
          ⟨X.plan.symm ▸ hm.1, Finset.mem_powerset.mpr (subset_of_eq hJB)⟩, hm.2⟩
      obtain ⟨d, hd⟩ := local_complete X hB hnew hready k hk hcard J hJL
      exact ⟨r d, (OrderedScopeRelocation.local_index X.rows hBX L d).trans hd⟩
    · obtain ⟨d, hd⟩ := X.complete J hJ hJF
      exact ⟨l d, (OrderedScopeRelocation.old_index X.rows hBX L d).trans hd⟩
  · intro I J hI hJ hJF h
    rcases Finset.mem_insert.mp hJF with hJB | hJF
    · exact OrderedScopeRelocation.local_lift X.rows hBX L sep h
        (X.plan.symm ▸ hI) (X.plan.symm ▸ hJ) (subset_of_eq hJB)
    · exact OrderedScopeRelocation.old_lift X.rows hBX L sep h
        (fun hBJ => hnew (X.closed _ hJF B hB hBJ)) (X.lifts I J hI hJ hJF h)
  · intro z hz hn
    rcases OrderedScopeRelocation.classify X.rows hBX L z with ⟨c, rfl⟩ | hc
    · have hg : X.carrier.grade c = (X.carrier.scope c).card := by
        simpa only [K, CellScheme.scope, CellScheme.grade,
          OrderedScopeRelocation.old_index X.rows hBX L] using hz
      have hn' : X.carrier.scope c ∉ F₀ := by
        simpa only [K, CellScheme.scope, OrderedScopeRelocation.old_index X.rows hBX L] using hn
      exact (OrderedScopeRelocation.row_old X.rows hBX L sep c ⟨c, GradedLe.refl _⟩).trans
        (X.mute c hg hn')
    · obtain ⟨c, rfl⟩ := OrderedScopeRelocation.local_exhaustive X.rows hBX L z (subset_of_eq hc)
      have hg : L.carrier.grade c = k + 1 := by
        have hh := hz.trans (congrArg Finset.card hc)
        simpa only [K, CellScheme.grade, OrderedScopeRelocation.local_index X.rows hBX L,
          hcard] using hh
      exact (OrderedScopeRelocation.row_local X.rows hBX L sep c ⟨c, GradedLe.refl _⟩).trans
        (OrdinaryRawScope.completed_highest_row
          (OrdinaryRawScope.build _ (ready X hB hnew hready) k hk hcard) hk hcard c hg _)
  · intro p hp hb d
    exact (OrderedScopeRelocation.render_old X.rows hBX L (X.lawful hp hb) _ _).trans
      (X.readback hp hb d)

end

noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (F₀ : Finset (Finset ι)) (N : ℕ) (G : Finset ExtOrd) (θ : ExtOrd)

def initial (hs : sem.IsConsistent) (hc : sem.IsCoded)
    (hocc : ∀ d, D.scope d ∈ F₀) (hscopes : F₀ ⊆ D.plan) (hproper : A ∉ F₀)
    (hclosed : ∀ B ∈ F₀, ∀ C ∈ D.plan, C ⊆ B → C ∈ F₀)
    (hcomplete : ∀ J ∈ Plan.gradedPlan D.plan, J.1 ∈ F₀ → ∃ d, D.cell d = J)
    (hlift : ∀ I J, I ∈ Plan.gradedPlan D.plan → J ∈ Plan.gradedPlan D.plan → J.1 ∈ F₀ →
      (h : GradedLe I J) → CappedLift sem h) : State sem F₀ N G θ F₀ where
  carrier := D
  rows := sem
  plan := rfl
  consistent := hs
  coded := hc
  original := (OrderIso.refl (Cell D)).toOrderEmbedding
  index _ := rfl
  row _ _ := rfl
  exhaustive d _ := ⟨d, rfl⟩
  occupied := hocc
  initial_le := Finset.Subset.refl _
  scopes := hscopes
  proper := hproper
  closed := hclosed
  complete := hcomplete
  lifts := hlift
  classification := OrderedScopeRelocation.ownerClassification_initial sem
  mute c _ hn := (hn (hocc c)).elim
  render {p} _ _ := p
  readback _ _ _ := rfl
  lawful hp _ := hp
  bound _ hb := hb
  support _ _ := supported_field N (G : Set ExtOrd) _
  agreement := by
    intro p q hp hb hq hqb γ hγ hγθ he
    exact he

variable {sem F₀ N G θ}

/-- Execute the finite iteration. A least-cardinality missing scope has all
proper lower scopes completed, so the successor above supplies its own input.
No list of local operators or separately chosen legal facets is assumed. -/
theorem exists_completed
    (hN : ∀ B ∈ D.plan, B ≠ A → B.card ≤ N)
    (hsmall : ∀ B ∈ D.plan, B.card ≤ 1 → B ∈ F₀)
    (hG : ∀ z ∈ G, SelfVis N z) (hθ : SelfVis N θ) (htθ : θ ≠ ⊤) (hθG : θ ∈ G)
    {F : Finset (Finset ι)} (X : State sem F₀ N G θ F) :
    ∃ F', Nonempty (State sem F₀ N G θ F') ∧ ∀ B ∈ D.plan, B ≠ A → B ∈ F' := by
  classical
  suffices ∀ n, ∀ (F : Finset (Finset ι)), (D.plan \ insert A F).card = n →
      State sem F₀ N G θ F →
      ∃ F', Nonempty (State sem F₀ N G θ F') ∧ ∀ B ∈ D.plan, B ≠ A → B ∈ F' by
    exact this _ F rfl X
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro F hn X
    by_cases hempty : (D.plan \ insert A F).Nonempty
    · obtain ⟨B, hB, hmin⟩ := Finset.exists_min_image (D.plan \ insert A F) Finset.card hempty
      have hBp := (Finset.mem_sdiff.mp hB).1
      have hBA : B ≠ A := fun he => (Finset.mem_sdiff.mp hB).2 (he ▸ Finset.mem_insert_self A F)
      have hnew : B ∉ F := fun hf => (Finset.mem_sdiff.mp hB).2 (Finset.mem_insert_of_mem hf)
      have hready : ∀ C ∈ D.plan, C ⊂ B → C ∈ F := by
        intro C hC hCB
        by_contra hc
        have hCA : C ≠ A := by
          intro he
          have hsub := D.isPlan.subset_of_mem hBp
          have hlt := Finset.card_lt_card hCB
          have hle := Finset.card_le_card hsub
          subst C
          omega
        have hcm : C ∈ D.plan \ insert A F :=
          Finset.mem_sdiff.mpr ⟨hC, by simp only [Finset.mem_insert, not_or]; exact ⟨hCA, hc⟩⟩
        exact (not_le_of_gt (Finset.card_lt_card hCB)) (hmin C hcm)
      have htwo : 2 ≤ B.card := by
        by_contra hh
        exact hnew (X.initial_le (hsmall B hBp (by omega)))
      let k := B.card - 1
      have hk : 0 < k := by dsimp [k]; omega
      have hcard : B.card = k + 1 := by dsimp [k]; omega
      let Y := step X hBp hnew hready k hk hcard hBA (hcard ▸ hN B hBp hBA)
        hG hθ htθ hθG
      have hlt : (D.plan \ insert A (insert B F)).card < n := by
        rw [← hn]
        apply Finset.card_lt_card
        apply Finset.ssubset_iff_subset_ne.mpr
        refine ⟨?_, ?_⟩
        · intro C hC
          simp only [Finset.mem_sdiff, Finset.mem_insert, not_or] at hC ⊢
          exact ⟨hC.1, hC.2.1, hC.2.2.2⟩
        · intro he
          have hm := he.symm ▸ hB
          simp only [Finset.mem_sdiff, Finset.mem_insert, true_or, or_true, not_true_eq_false,
            and_false] at hm
      exact ih _ hlt _ rfl Y
    · refine ⟨F, ⟨X⟩, ?_⟩
      intro B hB hBA
      by_contra hf
      exact hempty ⟨B, Finset.mem_sdiff.mpr
        ⟨hB, by simp only [Finset.mem_insert, not_or]; exact ⟨hBA, hf⟩⟩⟩

end
end VaughtConjecture.Knight.OrdinaryScopeIteration

end

end _Consolidated_023

-- Source: VaughtConjecture.Knight.OrdinaryProperPredecessor
section _Consolidated_024

/-! # Constructing all proper scopes from the actual legal inputs

The initial ledger is the union of the two literal input faces. The finite
iteration constructs every other proper scope on that same ordered inventory.
The full ambient scope is deliberately not completed here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryProperPredecessor
open AmalgamationPlan Transform Value ExtOrd CoatomBoundaryExtension
open OrdinaryScopeIteration
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι} {R : Finset (Finset ι)}
variable {m nL nR : ℕ} (I : WholeDonorBoundary.Input A B C R m nL nR)

def initialScopes : Finset (Finset ι) := I.boundary.plan.filter (fun S => S ⊆ B ∨ S ⊆ C)

theorem mem_initial {S : Finset ι} : S ∈ initialScopes I ↔ S ∈ R ∧ (S ⊆ B ∨ S ⊆ C) :=
  Finset.mem_filter

theorem initial_occupied (d : Cell I.boundary) : I.boundary.scope d ∈ initialScopes I :=
  mem_initial I |>.mpr ⟨I.boundary.scope_mem_plan d,
    (I.occupied_iff (I.boundary.cell_mem d)).mp ⟨d, rfl⟩⟩

variable (hBA : B ≠ A) (hCA : C ≠ A)

include hBA hCA in
theorem initial_proper : A ∉ initialScopes I := by
  intro h
  rcases (mem_initial I |>.mp h).2 with hb | hc
  · exact hBA (Finset.Subset.antisymm
      (I.isPlan.subset_of_mem (WholeDonorOrdinaryLift.left_mem I)) hb)
  · exact hCA (Finset.Subset.antisymm
      (I.isPlan.subset_of_mem (WholeDonorOrdinaryLift.right_mem I)) hc)

variable (N : ℕ) (G : Finset ExtOrd) (θ : ExtOrd)

/-- Every premise of the initial iteration state follows from input legality. -/
def seed : State I.rows (initialScopes I) N G θ (initialScopes I) :=
  initial I.rows (initialScopes I) N G θ I.consistent I.coded (initial_occupied I)
    (fun _ h => (mem_initial I |>.mp h).1) (initial_proper I hBA hCA)
    (by
      intro S hS T hT ht
      refine (mem_initial I).mpr ⟨hT, ?_⟩
      exact (mem_initial I |>.mp hS).2.imp ht.trans ht.trans)
    (fun J hJ h => (I.occupied_iff hJ).mpr (mem_initial I |>.mp h).2)
    (by
      intro CI BJ hCI hBJ hscope h
      by_cases he : CI = BJ
      · subst BJ; exact lift_refl
      · exact I.inherited_lift hCI hBJ h he (mem_initial I |>.mp hscope).2)

theorem small_scopes (hunion : A = B ∪ C) {S : Finset ι}
    (hS : S ∈ R) (hcard : S.card ≤ 1) : S ∈ initialScopes I := by
  refine (mem_initial I).mpr ⟨hS, ?_⟩
  by_cases hs : S.Nonempty
  · obtain ⟨x, hx⟩ := hs
    have hxa := I.isPlan.subset_of_mem hS hx
    rw [hunion, Finset.mem_union] at hxa
    have he : ∀ y ∈ S, y = x := fun y hy => Finset.card_le_one.mp hcard y hy x hx
    exact hxa.imp (fun h y hy => he y hy ▸ h) (fun h y hy => he y hy ▸ h)
  · exact Or.inl (Finset.not_nonempty_iff_eq_empty.mp hs ▸ Finset.empty_subset B)

/-- This record is inhabited by `construct`, not an assumed local-operator
interface. All proper targets have been constructed and have unrestricted lifts. -/
structure Completed where
  scopes : Finset (Finset ι)
  state : State I.rows (initialScopes I) N G θ scopes
  done : ∀ S ∈ R, S ≠ A → S ∈ scopes

def construct (hunion : A = B ∪ C) (hcard : A.card = N + 1)
    (hG : ∀ z ∈ G, SelfVis N z) (hθ : SelfVis N θ) (htθ : θ ≠ ⊤) (hθG : θ ∈ G) :
    Completed I N G θ := by
  let hx := exists_completed
    (D := I.boundary) (sem := I.rows) (F₀ := initialScopes I) (N := N) (G := G) (θ := θ)
    (by
      intro S hS hSA
      have hs := Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr
        ⟨I.isPlan.subset_of_mem hS, hSA⟩)
      omega)
    (fun _ hS hc => small_scopes I hunion hS hc)
    hG hθ htθ hθG (seed I hBA hCA N G θ)
  exact ⟨Classical.choose hx, Classical.choice (Classical.choose_spec hx).1,
    (Classical.choose_spec hx).2⟩

variable {N G θ} (X : Completed I N G θ)

theorem proper (d : Cell X.state.carrier) : X.state.carrier.scope d ≠ A := by
  intro he
  have hm := X.state.occupied d
  rw [he] at hm
  exact X.state.proper hm

theorem complete {J : Finset ι × ℕ} (hJ : J ∈ Plan.gradedPlan R) (hJA : J.1 ≠ A) :
    ∃ d, X.state.carrier.cell d = J :=
  X.state.complete J hJ (X.done J.1 (Plan.mem_gradedPlan.mp hJ).1 hJA)

theorem lifts : CanonicalCoatomBountiful.OldLifts X.state.rows := by
  intro CI BJ hCI hBJ hJA h
  rw [X.state.plan] at hCI hBJ
  exact X.state.lifts CI BJ hCI hBJ (X.done BJ.1 (Plan.mem_gradedPlan.mp hBJ).1 hJA) h

theorem ready : OrdinaryRawScope.Ready X.state.rows where
  proper := proper I X
  consistent := X.state.consistent
  coded := X.state.coded
  lifts := lifts I X
  complete _ hJ hJA := complete I X (by rwa [X.state.plan] at hJ) hJA

/-- Every literal initial face survives all later scope completions. -/
def face {T : Finset ι} {D : CellScheme T} {sem : Semantics D}
    (E : ExactSemanticFace sem I.rows) (hT : T ⊆ B ∨ T ⊆ C) :
    ExactSemanticFace sem X.state.rows where
  map := E.map.trans X.state.original.toEmbedding
  index d := (X.state.index (E.map d)).trans (E.index d)
  exhaustive d hd := by
    have hm : X.state.carrier.scope d ∈ initialScopes I := by
      refine (mem_initial I).mpr ⟨?_, hT.imp hd.trans hd.trans⟩
      have hp := X.state.carrier.scope_mem_plan d
      rwa [X.state.plan] at hp
    obtain ⟨e, rfl⟩ := X.state.exhaustive d hm
    have hs : I.boundary.scope e ⊆ T := by
      simpa only [CellScheme.scope, X.state.index] using hd
    obtain ⟨c, rfl⟩ := E.exhaustive e hs
    exact ⟨c, rfl⟩
  row c d := (X.state.row (E.map c) (E.belowMap c d)).trans (E.row c d)

def leftFace : ExactSemanticFace I.leftRows X.state.rows :=
  face I X I.leftFace (Or.inl (Finset.Subset.refl B))

def rightFace : ExactSemanticFace I.rightRows X.state.rows :=
  face I X I.rightFace (Or.inr (Finset.Subset.refl C))

theorem left_order : StrictMono (leftFace I X).map :=
  X.state.original.strictMono.comp I.left_order

theorem right_order : StrictMono (rightFace I X).map :=
  X.state.original.strictMono.comp I.right_order

/-- Newly completed grade-N proper owners are mute; the private face is
excluded explicitly, while its actual grade-N owners remain in the inventory. -/
theorem nonprivate_mute (hcard : A.card = N + 1) (hB : B.card = N) (hC : C.card < N)
    (d : Cell X.state.carrier) (hg : X.state.carrier.grade d = N)
    (hd : X.state.carrier.scope d ≠ B) : X.state.rows.E d ⟨d, GradedLe.refl _⟩ = ⊥ := by
  have hs := X.state.carrier.isPlan.subset_of_mem (X.state.carrier.scope_mem_plan d)
  have hlt := Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨hs, proper I X d⟩)
  have hge := X.state.carrier.grade_le_card_scope d
  have hsize : (X.state.carrier.scope d).card = N := by omega
  apply X.state.mute d (hg.trans hsize.symm)
  intro hi
  rcases (mem_initial I |>.mp hi).2 with hl | hr
  · exact hd (Finset.eq_of_subset_of_card_le hl (hB.trans_le hsize.ge))
  · have := Finset.card_le_card hr
    omega

end
end VaughtConjecture.Knight.OrdinaryProperPredecessor

end

end _Consolidated_024

-- Source: VaughtConjecture.Knight.OrdinaryGlobalPredecessor
section _Consolidated_025

/-! # The ordinary global predecessor, stopping below the final gate

Complete every proper scope first, then add full-scope grades through N-1.
Retained private grade-N owners are never subjected to a grade-(N-1) bound.
This module treats N = n+4, using the initialized recursive seed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryGlobalPredecessor
open AmalgamationPlan Transform Value ExtOrd CoatomBoundaryExtension
open SourcePrefixRows OrbitPrefixSupport OrdinaryProperPredecessor
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι} {R : Finset (Finset ι)}
variable {m nL nR : ℕ} (I : WholeDonorBoundary.Input A B C R m nL nR)
variable (n : ℕ) {G : Finset ExtOrd} {θ : ExtOrd}
variable (X : Completed I (n + 4) G θ) (hcard : A.card = n + 5)

include hcard in
omit [DecidableEq ι] in
theorem height : n + 3 ≤ A.card := by omega
abbrev carrier := CanonicalRecursiveContract.carrier X.state.rows n (height n hcard)
abbrev rows := CanonicalRecursiveSemantics.rows X.state.rows (proper I X) n (height n hcard)
abbrev old := CanonicalRecursiveInventory.boundary X.state.rows (n + 3) (height n hcard)
def original : Cell I.boundary ↪o Cell (carrier I n X hcard) :=
  X.state.original.trans (old I n X hcard)

theorem original_index (d : Cell I.boundary) :
    (carrier I n X hcard).cell (original I n X hcard d) = I.boundary.cell d :=
  (CanonicalRecursiveInventory.boundary_cell _ _ _ _).trans (X.state.index d)

theorem original_row (c : Cell I.boundary) (d : I.boundary.below (I.boundary.cell c)) :
    (rows I n X hcard).E (original I n X hcard c) ⟨original I n X hcard d.1, by
      rw [original_index, original_index]; exact d.2⟩ = I.rows.E c d :=
  (CanonicalRecursiveLiteralRows.row X.state.rows (proper I X) n (height n hcard)
    (X.state.original c)
      ⟨X.state.original d.1, by rw [X.state.index, X.state.index]; exact d.2⟩).trans
    (X.state.row c d)

theorem plan : (carrier I n X hcard).plan = R :=
  (CanonicalRecursiveBoundaryTransport.plan_eq _ _ _).trans X.state.plan

theorem consistent : (rows I n X hcard).IsConsistent :=
  CanonicalRecursiveSemantics.consistent _ (proper I X) X.state.consistent n (height n hcard)

theorem coded : (rows I n X hcard).IsCoded :=
  CanonicalRecursiveCoding.coded _ (proper I X) X.state.coded n (height n hcard)

/-- The full scope is stopped below N. Proper grade-N cells are retained. -/
theorem coverage (d : Cell (carrier I n X hcard)) :
    (∃ c, old I n X hcard c = d) ∨
      (carrier I n X hcard).scope d = A ∧ (carrier I n X hcard).grade d ≤ n + 3 := by
  rcases RecursiveSourceCarrier.classify X.state.carrier
    (CanonicalRecursiveInventory.Profile X.state.rows) (n + 3) (height n hcard) d with
    ⟨c, rfl⟩ | ⟨j, _, hj, he⟩
  · exact Or.inl ⟨c, rfl⟩
  · refine Or.inr ⟨congrArg Prod.fst he, ?_⟩
    change ((carrier I n X hcard).cell d).2 ≤ _
    rw [he]
    exact hj

theorem grade_bound (d : Cell (carrier I n X hcard)) : (carrier I n X hcard).grade d ≤ n + 4 := by
  rcases coverage I n X hcard d with ⟨c, rfl⟩ | ⟨_, hg⟩
  · change ((carrier I n X hcard).cell (old I n X hcard c)).2 ≤ _
    rw [CanonicalRecursiveInventory.boundary_cell]
    have hs := Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr
      ⟨X.state.carrier.isPlan.subset_of_mem (X.state.carrier.scope_mem_plan c), proper I X c⟩)
    have hg := X.state.carrier.grade_le_card_scope c
    change X.state.carrier.grade c ≤ _
    omega
  · omega

theorem complete {J : Finset ι × ℕ} (hJ : J ∈ Plan.gradedPlan R)
    (hscope : J.1 ≠ A ∨ J.2 ≤ n + 3) : ∃ d, (carrier I n X hcard).cell d = J := by
  rcases hscope with hJA | hj
  · obtain ⟨d, hd⟩ := OrdinaryProperPredecessor.complete I X hJ hJA
    exact ⟨old I n X hcard d, (CanonicalRecursiveInventory.boundary_cell _ _ _ _).trans hd⟩
  · exact CanonicalRecursiveCoverage.complete_through X.state.rows (n + 3)
      (height n hcard) (ready I X).complete J
      (by rwa [CanonicalRecursiveBoundaryTransport.plan_eq, X.state.plan]) hj

theorem proper_lift {CI BJ : Finset ι × ℕ} (hCI : CI ∈ Plan.gradedPlan R)
    (hBJ : BJ ∈ Plan.gradedPlan R) (hJA : BJ.1 ≠ A) (h : GradedLe CI BJ) :
    CappedLift (rows I n X hcard) h := by
  apply CanonicalRecursiveBoundaryTransport.proper_lift _ (proper I X) n (height n hcard) h
    (fun hs => hJA (Finset.Subset.antisymm
      (I.isPlan.subset_of_mem (Plan.mem_gradedPlan.mp hBJ).1) hs))
  exact lifts I X CI BJ (by rwa [X.state.plan]) (by rwa [X.state.plan]) hJA h

/-- The binary facets are derived from this completed raw plan. The small
donor is not incorrectly used as the second tall facet. -/
theorem lower_lift {CI BJ : Finset ι × ℕ} (hCI : CI ∈ Plan.gradedPlan R)
    (hBJ : BJ ∈ Plan.gradedPlan R) (h : GradedLe CI BJ) (hj : BJ.2 ≤ n + 3) :
    CappedLift (rows I n X hcard) h := by
  obtain ⟨s, hs⟩ := AmalgamatedBoundaryPlan.exists_step X.state.carrier.isPlan
    (by omega : 2 ≤ A.card)
  have hL := OrdinaryPlanScopeStep.left_height s (k := n + 4) hcard
  have hR := OrdinaryPlanScopeStep.right_height s (k := n + 4) hcard
  exact CanonicalRecursiveInitialized.lift X.state.rows (proper I X) X.state.consistent
    (lifts I X) (OrdinaryRawScope.left_mem s hs.symm) (OrdinaryRawScope.right_mem s hs.symm)
    (OrdinaryPlanScopeStep.left_proper s) (OrdinaryPlanScopeStep.right_proper s)
    (OrdinaryRawScope.overlap_mem s hs.symm) (OrdinaryRawScope.coverage s hs.symm)
    n (height n hcard) (by omega) (by omega)
    (fun S hS hSA j hj hjS _ => (ready I X).complete (S, j)
      (Plan.mem_gradedPlan.mpr ⟨hS, hj, hjS⟩) hSA)
    (by rwa [X.state.plan]) (by rwa [X.state.plan]) h hj

def leftFace (hBA : B ≠ A) : ExactSemanticFace I.leftRows (rows I n X hcard) :=
  CanonicalRecursiveFace.face (OrdinaryProperPredecessor.leftFace I X)
    (fun h => hBA (Finset.Subset.antisymm
      (I.isPlan.subset_of_mem (WholeDonorOrdinaryLift.left_mem I)) h))
    (proper I X) n (height n hcard)

def rightFace (hCA : C ≠ A) : ExactSemanticFace I.rightRows (rows I n X hcard) :=
  CanonicalRecursiveFace.face (OrdinaryProperPredecessor.rightFace I X)
    (fun h => hCA (Finset.Subset.antisymm
      (I.isPlan.subset_of_mem (WholeDonorOrdinaryLift.right_mem I)) h))
    (proper I X) n (height n hcard)

theorem left_order (hBA : B ≠ A) : StrictMono (leftFace I n X hcard hBA).map :=
  (old I n X hcard).strictMono.comp (OrdinaryProperPredecessor.left_order I X)

theorem right_order (hCA : C ≠ A) : StrictMono (rightFace I n X hcard hCA).map :=
  (old I n X hcard).strictMono.comp (OrdinaryProperPredecessor.right_order I X)

theorem below_old (c : Cell X.state.carrier)
    (d : (carrier I n X hcard).below ((carrier I n X hcard).cell (old I n X hcard c))) :
    ∃ e : X.state.carrier.below (X.state.carrier.cell c), old I n X hcard e.1 = d.1 := by
  rcases coverage I n X hcard d.1 with ⟨e, he⟩ | ⟨hs, _⟩
  · refine ⟨⟨e, ?_⟩, he⟩
    have hd := d.2
    rw [← he, CanonicalRecursiveInventory.boundary_cell,
      CanonicalRecursiveInventory.boundary_cell] at hd
    exact hd
  · have hd := d.2.1
    change (carrier I n X hcard).scope d.1 ⊆
      ((carrier I n X hcard).cell (old I n X hcard c)).1 at hd
    rw [hs, CanonicalRecursiveInventory.boundary_cell] at hd
    exact (proper I X c (Finset.Subset.antisymm
      (X.state.carrier.isPlan.subset_of_mem (X.state.carrier.scope_mem_plan c)) hd)).elim

/-- The decoder classification survives the final recursion as well as every
proper-scope installation. No shortness is imposed on inherited original rows. -/
theorem classification : OrderedScopeRelocation.OwnerClassification
    (rows I n X hcard) (original I n X hcard) := by
  intro z
  rcases coverage I n X hcard z with ⟨c, rfl⟩ | ⟨hs, _⟩
  · rcases X.state.classification c with hshort | horig
    · left
      intro d
      obtain ⟨e, he⟩ := below_old I n X hcard c d
      have hd : d = ⟨old I n X hcard e.1, by
          rw [CanonicalRecursiveInventory.boundary_cell,
            CanonicalRecursiveInventory.boundary_cell]; exact e.2⟩ := Subtype.ext he.symm
      rw [hd, CanonicalRecursiveLiteralRows.row]
      change SharpWitnessComposition.Short
        ((carrier I n X hcard).cell (old I n X hcard c)).2 _
      rw [CanonicalRecursiveInventory.boundary_cell]
      exact hshort e
    · right
      intro d
      obtain ⟨e, he⟩ := below_old I n X hcard c d
      obtain ⟨x, hx⟩ := horig e
      exact ⟨x, (congrArg (old I n X hcard) hx).trans he⟩
  · exact Or.inl ((CanonicalRecursiveSemantics.state X.state.rows
      (proper I X) n (height n hcard)).full_short z hs)

theorem nonprivate_mute (hB : B.card = n + 4) (hC : C.card < n + 4)
    (d : Cell (carrier I n X hcard)) (hg : (carrier I n X hcard).grade d = n + 4)
    (hd : (carrier I n X hcard).scope d ≠ B) :
    (rows I n X hcard).E d ⟨d, GradedLe.refl _⟩ = ⊥ := by
  rcases coverage I n X hcard d with ⟨c, rfl⟩ | ⟨_, hb⟩
  · have hc : X.state.carrier.grade c = n + 4 := by
      simpa only [CellScheme.grade, CanonicalRecursiveInventory.boundary_cell] using hg
    have hscope : X.state.carrier.scope c ≠ B := by
      simpa only [CellScheme.scope, CanonicalRecursiveInventory.boundary_cell] using hd
    exact (CanonicalRecursiveLiteralRows.row X.state.rows (proper I X) n (height n hcard)
      c ⟨c, GradedLe.refl _⟩).trans
      (OrdinaryProperPredecessor.nonprivate_mute I X hcard hB hC c hc hscope)
  · omega

variable (hG : ∀ z ∈ G, SelfVis (n + 4) z) (hθ : SelfVis (n + 4) θ)
variable (htθ : θ ≠ ⊤) (hθG : θ ∈ G)
variable {p : Cell I.boundary → ExtOrd} (hp : RespectsSemantics I.rows p) (hb : ∀ d, p d ≤ θ)

def render : Cell (carrier I n X hcard) → ExtOrd :=
  (CanonicalRecursiveSemantics.state X.state.rows (proper I X) n (height n hcard)).sectionOf
    (height n hcard) ((X.state.lawful hp hb).toBelow (A, A.card))
    (fun d => ne_top_of_le_ne_top htθ (X.state.bound hp hb d)) G θ

include hG hθ in
theorem readback (d : Cell I.boundary) :
    render I n X hcard htθ hp hb (original I n X hcard d) = p d :=
  ((CanonicalRecursiveSemantics.state X.state.rows (proper I X) n (height n hcard)).section_boundary
    (height n hcard) _ _ (fun z hz => selfVis_mono (hG z hz) (by omega))
    (selfVis_mono hθ (by omega)) (X.state.original d)).trans (X.state.readback hp hb d)

include hG hθ in
theorem lawful : RespectsSemantics (rows I n X hcard) (render I n X hcard htθ hp hb) := by
  apply ((CanonicalRecursiveSemantics.state X.state.rows
    (proper I X) n (height n hcard)).section_lawful
    (height n hcard) _ _ (fun z hz => selfVis_mono (hG z hz) (by omega))
    (selfVis_mono hθ (by omega))).toRespects
  intro d
  exact ⟨(carrier I n X hcard).isPlan.subset_of_mem ((carrier I n X hcard).scope_mem_plan d),
    (grade_bound I n X hcard d).trans (by omega)⟩

include hθ in
theorem bound (d : Cell (carrier I n X hcard)) : render I n X hcard htθ hp hb d ≤ θ :=
  (CanonicalRecursiveSemantics.state X.state.rows (proper I X) n (height n hcard)).section_bound
    (height n hcard) _ _ (selfVis_mono hθ (by omega)) (X.state.bound hp hb) d

include hG hθG in
theorem supported (d : Cell (carrier I n X hcard)) :
    Supported (n + 4) (G : Set ExtOrd) p (render I n X hcard htθ hp hb d) :=
  ((CanonicalRecursiveSemantics.state X.state.rows
    (proper I X) n (height n hcard)).section_supported
    (height n hcard) _ _ (by omega) hθG d).substitute hG (X.state.support hp hb)

include hG hθ in
theorem agreement {q : Cell I.boundary → ExtOrd} (hq : RespectsSemantics I.rows q)
    (hqb : ∀ d, q d ≤ θ) {γ : ExtOrd} (hγ : γ ∈ G) (hγθ : γ ≤ θ) (he : Agree p q γ) :
    Agree (render I n X hcard htθ hp hb) (render I n X hcard htθ hq hqb) γ :=
  (CanonicalRecursiveSemantics.state X.state.rows (proper I X) n (height n hcard)).section_agreement
    (height n hcard) _ _ _ _ (fun z hz => selfVis_mono (hG z hz) (by omega))
    (selfVis_mono hθ (by omega)) hγ hγθ (X.state.agreement hp hb hq hqb hγ hγθ he)

end
end VaughtConjecture.Knight.OrdinaryGlobalPredecessor

end

end _Consolidated_025

-- Source: VaughtConjecture.Knight.OrdinaryPredecessorSupply
section _Consolidated_026

/-! # Constructed ordinary predecessor for the final receiving installer

`build` starts with compatible legal input schemes and executes the finite
scope construction. No local operator, predecessor lifting, or selected-section
receipt is an input. N is at least four in this initialized-recursion endpoint.
The missing full grade N and apex belong to the final installer, not this output.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryPredecessorSupply
open AmalgamationPlan Transform Value ExtOrd CoatomBoundaryExtension
open SourcePrefixRows OrbitPrefixSupport
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι} {R : Finset (Finset ι)}
variable {m nL nR : ℕ} (I : WholeDonorBoundary.Input A B C R m nL nR)
variable (N : ℕ) (G : Finset ExtOrd) (θ : ExtOrd)

/-- Acceptance receipts of the constructed, deliberately incomplete full scope. -/
structure Output where
  carrier : CellScheme A
  rows : Semantics carrier
  plan : carrier.plan = R
  consistent : rows.IsConsistent
  coded : rows.IsCoded
  original : Cell I.boundary ↪o Cell carrier
  index : ∀ d, carrier.cell (original d) = I.boundary.cell d
  row : ∀ (c : Cell I.boundary) (d : I.boundary.below (I.boundary.cell c)),
    rows.E (original c) ⟨original d.1, by rw [index, index]; exact d.2⟩ = I.rows.E c d
  leftFace : ExactSemanticFace I.leftRows rows
  rightFace : ExactSemanticFace I.rightRows rows
  left_map : ∀ d, leftFace.map d = original (I.leftFace.map d)
  right_map : ∀ d, rightFace.map d = original (I.rightFace.map d)
  left_order : StrictMono leftFace.map
  right_order : StrictMono rightFace.map
  grade_bound : ∀ d, carrier.grade d ≤ N
  full_below : ∀ d, carrier.scope d = A → carrier.grade d < N
  complete : ∀ J ∈ Plan.gradedPlan R, J.1 ≠ A ∨ J.2 < N → ∃ d, carrier.cell d = J
  proper_lift : ∀ CI BJ, CI ∈ Plan.gradedPlan R → BJ ∈ Plan.gradedPlan R →
    BJ.1 ≠ A → (h : GradedLe CI BJ) → CappedLift rows h
  lower_lift : ∀ CI BJ, CI ∈ Plan.gradedPlan R → BJ ∈ Plan.gradedPlan R →
    (h : GradedLe CI BJ) → BJ.2 < N → CappedLift rows h
  mute : ∀ d, carrier.grade d = N → carrier.scope d ≠ B →
    rows.E d ⟨d, GradedLe.refl _⟩ = ⊥
  classification : OrderedScopeRelocation.OwnerClassification rows original
  render : ∀ {p : Cell I.boundary → ExtOrd}, RespectsSemantics I.rows p → (∀ d, p d ≤ θ) →
    Cell carrier → ExtOrd
  readback : ∀ {p} (hp : RespectsSemantics I.rows p) (hb : ∀ d, p d ≤ θ) d,
    render hp hb (original d) = p d
  lawful : ∀ {p} (hp : RespectsSemantics I.rows p) (hb : ∀ d, p d ≤ θ),
    RespectsSemantics rows (render hp hb)
  bound : ∀ {p} (hp : RespectsSemantics I.rows p) (hb : ∀ d, p d ≤ θ) d, render hp hb d ≤ θ
  support : ∀ {p} (hp : RespectsSemantics I.rows p) (hb : ∀ d, p d ≤ θ) d,
    Supported N (G : Set ExtOrd) p (render hp hb d)
  agreement : ∀ {p q} (hp : RespectsSemantics I.rows p) (hb : ∀ d, p d ≤ θ)
    (hq : RespectsSemantics I.rows q) (hqb : ∀ d, q d ≤ θ) {γ}, γ ∈ G → γ ≤ θ →
    Agree p q γ → Agree (render hp hb) (render hq hqb) γ

variable {N G θ}

/-- Construct every proper scope on the actual boundary, then the full scope
through N-1. The two tall facets used by lifting are obtained from the completed
plan; neither is assumed to be the smaller original donor. -/
def build (n : ℕ) (hBA : B ≠ A) (hCA : C ≠ A) (hunion : A = B ∪ C)
    (hcard : A.card = n + 5) (hB : B.card = n + 4) (hC : C.card < n + 4)
    (hG : ∀ z ∈ G, SelfVis (n + 4) z) (hθ : SelfVis (n + 4) θ)
    (htθ : θ ≠ ⊤) (hθG : θ ∈ G) : Output I (n + 4) G θ := by
  let X := OrdinaryProperPredecessor.construct I hBA hCA (n + 4) G θ
    hunion hcard hG hθ htθ hθG
  refine {
    carrier := OrdinaryGlobalPredecessor.carrier I n X hcard
    rows := OrdinaryGlobalPredecessor.rows I n X hcard
    plan := OrdinaryGlobalPredecessor.plan I n X hcard
    consistent := OrdinaryGlobalPredecessor.consistent I n X hcard
    coded := OrdinaryGlobalPredecessor.coded I n X hcard
    original := OrdinaryGlobalPredecessor.original I n X hcard
    index := OrdinaryGlobalPredecessor.original_index I n X hcard
    row := OrdinaryGlobalPredecessor.original_row I n X hcard
    leftFace := OrdinaryGlobalPredecessor.leftFace I n X hcard hBA
    rightFace := OrdinaryGlobalPredecessor.rightFace I n X hcard hCA
    left_map := fun _ => rfl
    right_map := fun _ => rfl
    left_order := OrdinaryGlobalPredecessor.left_order I n X hcard hBA
    right_order := OrdinaryGlobalPredecessor.right_order I n X hcard hCA
    grade_bound := OrdinaryGlobalPredecessor.grade_bound I n X hcard
    full_below := ?_
    complete := fun J hJ hs => OrdinaryGlobalPredecessor.complete I n X hcard hJ
      (hs.imp id (by omega))
    proper_lift := fun _ _ => OrdinaryGlobalPredecessor.proper_lift I n X hcard
    lower_lift := fun _ _ hi hj h hg => OrdinaryGlobalPredecessor.lower_lift I n X hcard
      hi hj h (by omega)
    mute := OrdinaryGlobalPredecessor.nonprivate_mute I n X hcard hB hC
    classification := OrdinaryGlobalPredecessor.classification I n X hcard
    render := OrdinaryGlobalPredecessor.render I n X hcard htθ
    readback := OrdinaryGlobalPredecessor.readback I n X hcard hG hθ htθ
    lawful := OrdinaryGlobalPredecessor.lawful I n X hcard hG hθ htθ
    bound := OrdinaryGlobalPredecessor.bound I n X hcard hθ htθ
    support := OrdinaryGlobalPredecessor.supported I n X hcard hG htθ hθG
    agreement := ?_ }
  · intro d hd
    rcases OrdinaryGlobalPredecessor.coverage I n X hcard d with ⟨c, rfl⟩ | ⟨_, hg⟩
    · have hs : X.state.carrier.scope c = A := by
        simpa only [CellScheme.scope, CanonicalRecursiveInventory.boundary_cell] using hd
      exact (OrdinaryProperPredecessor.proper I X c hs).elim
    · omega
  · intro p q hp hb hq hqb γ hγ hγθ he
    exact OrdinaryGlobalPredecessor.agreement I n X hcard hG hθ htθ hp hb hq hqb hγ hγθ he

namespace Output
variable (O : Output I N G θ)

theorem shared (d : Cell I.common.scheme) :
    O.leftFace.map (I.shared.f d) = O.rightFace.map (I.shared.g d) := by
  rw [O.left_map, O.right_map, I.shared_cell]

theorem render_proper (htθ : θ ≠ ⊤) {p : Cell I.boundary → ExtOrd}
    (hp : RespectsSemantics I.rows p) (hb : ∀ d, p d ≤ θ) (d : Cell O.carrier) :
    O.render hp hb d ≠ ⊤ := ne_top_of_le_ne_top htθ (O.bound hp hb d)

theorem proper_scope_complete (T : Finset ι) (hT : T ∈ O.carrier.plan) (hTA : T ≠ A) :
    (ScopeBoundary.scheme O.carrier T hT).IsComplete := by
  intro J hJ
  have hm := Plan.mem_gradedPlan.mp hJ
  have hsub := Finset.mem_powerset.mp (Finset.mem_inter.mp hm.1).2
  have hmem : J ∈ Plan.gradedPlan R := by
    rw [← O.plan]
    exact Plan.mem_gradedPlan.mpr ⟨(Finset.mem_inter.mp hm.1).1, hm.2⟩
  have hJA : J.1 ≠ A := by
    intro he
    exact hTA (Finset.Subset.antisymm (O.carrier.isPlan.subset_of_mem hT) (he ▸ hsub))
  obtain ⟨d, hd⟩ := O.complete J hmem (Or.inl hJA)
  have hs : O.carrier.scope d ⊆ T := by change (O.carrier.cell d).1 ⊆ T; rwa [hd]
  obtain ⟨e, he⟩ := ScopeBoundary.exhaustive O.carrier T hT hs
  exact ⟨e, (congrArg O.carrier.cell he).trans hd⟩

/-- Proper restrictions are bountiful at every grade, not just below N. Their
consistency and coding are the direct `ScopeBoundary` transports of the output. -/
theorem proper_scope_bountiful (T : Finset ι) (hT : T ∈ O.carrier.plan) (hTA : T ≠ A) :
    (ScopeBoundary.rows O.carrier T hT O.rows).IsBountiful := by
  intro CI BJ hCI hBJ h _ p q γ hp hq hγ hc
  have hi := Plan.mem_gradedPlan.mp hCI
  have hj := Plan.mem_gradedPlan.mp hBJ
  have hsub := Finset.mem_powerset.mp (Finset.mem_inter.mp hj.1).2
  have hJA : BJ.1 ≠ A := by
    intro he
    exact hTA (Finset.Subset.antisymm (O.carrier.isPlan.subset_of_mem hT) (he ▸ hsub))
  have hl := O.proper_lift CI BJ
    (by rw [← O.plan]; exact Plan.mem_gradedPlan.mpr ⟨(Finset.mem_inter.mp hi.1).1, hi.2⟩)
    (by rw [← O.plan]; exact Plan.mem_gradedPlan.mpr ⟨(Finset.mem_inter.mp hj.1).1, hj.2⟩) hJA h
  exact bountiful_of_equiv h h
    (ScopeBoundary.belowEquiv O.carrier T hT BJ hsub)
    (ScopeBoundary.belowEquiv O.carrier T hT CI (h.1.trans hsub)) (fun _ => rfl)
    (ScopeBoundary.respects_iff _ _ _ _ _ _) (ScopeBoundary.respects_iff _ _ _ _ _ _)
    hl rfl p q γ hp hq hγ hc

end Output
end
end VaughtConjecture.Knight.OrdinaryPredecessorSupply

end

end _Consolidated_026

-- Source: VaughtConjecture.Knight.OrdinaryReceivingAssembly
section _Consolidated_027

/-! # Constructed legal ordinary receiving carrier

Compose KVC's actual scope predecessor (`8ab4f5e`) with V-C's final pair
theorem (`4eb4e3e`) and the stage-correct weighted/apex installer. Neither
predecessor existence nor output bountifulness is an input. The input consists
of the two literal legal schemes, their attached plan, and reference data
whose face is that same literal overlap. The final threshold is at least four.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryReceivingAssembly
open Transform Value ExtOrd AmalgamationPlan CappedDonor CappedDonor.Ref
open SourcePrefixRows OrbitPrefixSupport SharpWitnessComposition
noncomputable section

variable {I : Type*} [Fintype I] {nP n : ℕ}
variable {B T : Finset (Fin (n + 5))} {plan : Finset (Finset (Fin (n + 5)))}
variable (W : WholeDonorBoundary.Input Finset.univ B T plan nP (n + 4) (nP + 1))
variable (R : Ref I nP (n + 4) (n + 4) W.right W.left)
variable (hunion : (Finset.univ : Finset (Fin (n + 5))) = B ∪ T)
variable (hface : ∀ i : Cell W.common.scheme,
  ∃ d : W.right.scheme.below (R.A, R.KA),
    d.1 = W.shared.g i ∧ (R.face d).1 = W.shared.f i)

include W in
theorem private_card : B.card = n + 4 :=
  OrdinaryFinalBountiful.card_S W.placeLeft W.imageLeft

include W in
theorem request_card : T.card = nP + 1 :=
  OrdinaryFinalBountiful.card_S W.placeRight W.imageRight

include W in
theorem private_ne : B ≠ Finset.univ := by
  intro he
  have h := private_card W
  rw [he, Finset.card_univ, Fintype.card_fin] at h
  omega

include R in
theorem request_ne : T ≠ Finset.univ := by
  intro he
  have h := request_card W
  rw [he, Finset.card_univ, Fintype.card_fin] at h
  have := R.arity_lt
  omega

abbrev grid : Finset ExtOrd :=
  PairedSlotComparison.sourceGrid (n + 4) (Fintype.card (Field W.right W.left))

abbrev ceiling : ExtOrd := CanonicalFieldLayer.ceiling (n + 4) (Field W.right W.left)

/-- The global predecessor is built on the given literal boundary. -/
def predecessor : OrdinaryPredecessorSupply.Output W (n + 4) (grid W) (ceiling W) :=
  OrdinaryPredecessorSupply.build W n (private_ne W) (request_ne W R) hunion
    (Finset.card_fin _) (private_card W) ((request_card W) ▸ R.arity_lt)
    (fun _ hz => PairedSlotComparison.sourceGrid_visible hz)
    (PairedSlotComparison.sourceGrid_visible
      (PairedSlotComparison.sourceGrid_endpoint le_rfl))
    (ofOrd_ne_top _) (PairedSlotComparison.sourceGrid_endpoint le_rfl)

abbrev lower (a : OrdinaryFinalCatalogue.Member R) : Cell (predecessor W R hunion).carrier →
    ExtOrd :=
  (predecessor W R hunion).render
    (OrdinaryReceivingSources.boundary_lawful W R hface a)
    (OrdinaryReceivingSources.boundary_bound W R hface a)

theorem lower_private (a : OrdinaryFinalCatalogue.Member R) (d : Cell W.left.scheme) :
    lower W R hunion hface a ((predecessor W R hunion).leftFace.map d) = a.val (.priv d) := by
  exact (congrArg (lower W R hunion hface a)
    ((predecessor W R hunion).left_map d)).trans
      (((predecessor W R hunion).readback _ _ _).trans
        (OrdinaryReceivingSources.boundary_private W R a d))

theorem lower_request (a : OrdinaryFinalCatalogue.Member R) (d : Cell W.right.scheme) :
    lower W R hunion hface a ((predecessor W R hunion).rightFace.map d) = a.val (.req d) := by
  exact (congrArg (lower W R hunion hface a)
    ((predecessor W R hunion).right_map d)).trans
      (((predecessor W R hunion).readback _ _ _).trans
        (OrdinaryReceivingSources.boundary_request W R hface a d))

/-- All final sources use the same fixed grid and ceiling on the same predecessor. -/
def input : FinalGateLayer.Input (predecessor W R hunion).carrier (n + 4)
    (Field W.right W.left) (OrdinaryFinalCatalogue.Member R) := by
  let O := predecessor W R hunion
  refine OrdinaryFinalCatalogue.install R O.rows (by simp) ?_
    (lower W R hunion hface) (fun a => (O.lawful _ _).toBelow _) (fun a d _ => O.bound _ _ d) ?_
  · intro d hd
    have hs : O.carrier.scope d = Finset.univ :=
      Finset.Subset.antisymm (Finset.subset_univ _) hd.1
    exact (not_le_of_gt (O.full_below d hs)) hd.2
  · intro a b h hh hab d _
    exact O.agreement _ _ _ _ hh (CanonicalFieldLayer.grid_bound _ _ hh)
      (OrdinaryReceivingSources.boundary_agreement W R hface hab) d

theorem lower_support (a : OrdinaryFinalCatalogue.Member R)
    (d : Cell (predecessor W R hunion).carrier) :
    Supported (n + 4) ((grid W) : Set ExtOrd) a.val (lower W R hunion hface a d) :=
  ((predecessor W R hunion).support _ _ d).substitute
    (fun _ hz => PairedSlotComparison.sourceGrid_visible hz)
    (OrdinaryReceivingSources.boundary_support W R hface a _)

/-- New owners have own-grade short rows; every argument of any other owner
is an original field. This derives the decoder's long-row alternative. -/
theorem owners (a : OrdinaryFinalCatalogue.Member R)
    (c : (predecessor W R hunion).carrier.below (Finset.univ, n + 4)) :
    (∀ d, Short ((predecessor W R hunion).carrier.grade c.1)
      ((predecessor W R hunion).rows.E c.1 d)) ∨
    (∀ d : (predecessor W R hunion).carrier.below
        ((predecessor W R hunion).carrier.cell c.1),
      ∃ f : Field W.right W.left, lower W R hunion hface a d.1 = a.val f) := by
  rcases (predecessor W R hunion).classification c.1 with hs | ho
  · exact Or.inl hs
  · right
    intro d
    obtain ⟨x, hx⟩ := ho d
    obtain ⟨f, hf⟩ := OrdinaryReceivingSources.boundary_field W R hface a x
    refine ⟨f, ?_⟩
    rw [← hx]
    exact ((predecessor W R hunion).readback _ _ x).trans hf

theorem predecessor_lift (CI BJ : Finset (Fin (n + 5)) × ℕ)
    (hi : CI ∈ Plan.gradedPlan (predecessor W R hunion).carrier.plan)
    (hj : BJ ∈ Plan.gradedPlan (predecessor W R hunion).carrier.plan)
    (h : GradedLe CI BJ) (hne : ¬ GradedLe (Finset.univ, n + 4) BJ) :
    CoatomBoundaryExtension.CappedLift (predecessor W R hunion).rows h := by
  rw [(predecessor W R hunion).plan] at hi hj
  by_cases hs : BJ.1 = Finset.univ
  · exact (predecessor W R hunion).lower_lift CI BJ hi hj h (by
      by_contra hn
      exact hne ⟨hs ▸ Finset.Subset.refl _, by omega⟩)
  · exact (predecessor W R hunion).proper_lift CI BJ hi hj hs h

/-- Exhaustive final-layer lifting, with the predecessor clauses discharged. -/
theorem bountiful : (input W R hunion hface).rows.IsBountiful :=
  OrdinaryFinalBountiful.bountiful R (input W R hunion hface) W.placeLeft W.imageLeft
    (predecessor W R hunion).leftFace (fun _ _ => rfl) rfl rfl
    (fun a d _ => lower_support W R hunion hface a d) (owners W R hunion hface)
    (lower_private W R hunion hface) (Finset.card_fin _)
    (predecessor W R hunion).mute (predecessor_lift W R hunion)

theorem complete_before_final (J : Finset (Fin (n + 5)) × ℕ)
    (hJ : J ∈ Plan.gradedPlan (predecessor W R hunion).carrier.plan)
    (hg : J.2 ≤ n + 4) (hne : J ≠ (Finset.univ, n + 4)) :
    ∃ d, (predecessor W R hunion).carrier.cell d = J := by
  apply (predecessor W R hunion).complete J
  · rwa [(predecessor W R hunion).plan] at hJ
  · by_cases hs : J.1 = Finset.univ
    · right
      by_contra hn
      exact hne (Prod.ext hs (by omega))
    · exact Or.inl hs

/-- The complete coded legal scheme, including its mute full-grade apex. -/
def semScheme : SemScheme (n + 5) :=
  OrdinaryFinalInstallation.semScheme R (input W R hunion hface)
    (predecessor W R hunion).grade_bound (predecessor W R hunion).consistent
    (predecessor W R hunion).coded (bountiful W R hunion hface)
    (complete_before_final W R hunion) (fun _ _ => rfl) rfl
    (fun a d _ => lower_support W R hunion hface a d)

end
end VaughtConjecture.Knight.OrdinaryReceivingAssembly

end

end _Consolidated_027

-- Source: VaughtConjecture.Knight.OrdinaryReceivingProbe
section _Consolidated_028

/-! # The installed ordinary receiving probe and its selected display

Both input semantic schemes are literal ordered restrictions of the constructed
legal carrier. Its selected display retains both inputs, keeps a named grade-N
gate top, and satisfies the stage bound at every auxiliary. Every lawful whole
section retaining the private labels and that gate's positivity reads the
donor back below the actual cut. Model realization is deliberately separate.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryReceivingProbe
open Transform Value ExtOrd AmalgamationPlan CappedDonor CappedDonor.Ref
open OrdinaryReceivingAssembly
noncomputable section

variable {I : Type*} [Fintype I] {nP n : ℕ}
variable {B T : Finset (Fin (n + 5))} {plan : Finset (Finset (Fin (n + 5)))}
variable (W : WholeDonorBoundary.Input Finset.univ B T plan nP (n + 4) (nP + 1))
variable (R : Ref I nP (n + 4) (n + 4) W.right W.left)
variable (hunion : (Finset.univ : Finset (Fin (n + 5))) = B ∪ T)
variable (hface : ∀ i : Cell W.common.scheme,
  ∃ d : W.right.scheme.below (R.A, R.KA),
    d.1 = W.shared.g i ∧ (R.face d).1 = W.shared.f i)

abbrev privateFace : ExactSemanticFace W.leftRows (semScheme W R hunion hface).rows :=
  OrdinaryFinalInstallation.originalFace R (input W R hunion hface)
    (predecessor W R hunion).grade_bound W.left W.placeLeft W.imageLeft (private_ne W)
    (predecessor W R hunion).leftFace

abbrev requestFace : ExactSemanticFace W.rightRows (semScheme W R hunion hface).rows :=
  OrdinaryFinalInstallation.originalFace R (input W R hunion hface)
    (predecessor W R hunion).grade_bound W.right W.placeRight W.imageRight (request_ne W R)
    (predecessor W R hunion).rightFace

theorem private_order : StrictMono (privateFace W R hunion hface).map :=
  OrdinaryFinalInstallation.originalFace_order R (input W R hunion hface)
    (predecessor W R hunion).grade_bound W.left W.placeLeft W.imageLeft (private_ne W)
    (predecessor W R hunion).leftFace (predecessor W R hunion).left_order

theorem request_order : StrictMono (requestFace W R hunion hface).map :=
  OrdinaryFinalInstallation.originalFace_order R (input W R hunion hface)
    (predecessor W R hunion).grade_bound W.right W.placeRight W.imageRight (request_ne W R)
    (predecessor W R hunion).rightFace (predecessor W R hunion).right_order

theorem private_plan : Plan.restrictPlan (semScheme W R hunion hface).scheme.plan B =
    W.left.scheme.plan.image (Finset.image W.placeLeft) := by
  change Plan.restrictPlan (predecessor W R hunion).carrier.plan B = _
  rw [(predecessor W R hunion).plan]
  exact W.planLeft

theorem request_plan : Plan.restrictPlan (semScheme W R hunion hface).scheme.plan T =
    W.right.scheme.plan.image (Finset.image W.placeRight) := by
  change Plan.restrictPlan (predecessor W R hunion).carrier.plan T = _
  rw [(predecessor W R hunion).plan]
  exact W.planRight

theorem private_visible : Finset.univ.image W.placeLeft ∈
    (semScheme W R hunion hface).scheme.plan :=
  OrderedFaceRestriction.visible W.left _ W.placeLeft W.imageLeft
    (private_plan W R hunion hface)

theorem request_visible : Finset.univ.image W.placeRight ∈
    (semScheme W R hunion hface).scheme.plan :=
  OrderedFaceRestriction.visible W.right _ W.placeRight W.imageRight
    (request_plan W R hunion hface)

/-- Ordered exact semantic faces identify the restriction as a semantic scheme,
including every row, not just its cell inventory. -/
theorem restrict_of_ordered_face {m k : ℕ} (P : SemScheme m) (S : SemScheme k)
    (f : Fin m ↪ Fin k) {U : Finset (Fin k)} (hf : Finset.univ.image f = U)
    (E : ExactSemanticFace (PointImageSemantics.rows P.scheme f hf P.rows) S.rows)
    (ho : StrictMono E.map)
    (hp : Plan.restrictPlan S.scheme.plan U = P.scheme.plan.image (Finset.image f)) :
    S.restrictFace f (OrderedFaceRestriction.visible P S.scheme f hf hp) = P := by
  have he := OrderedFaceRestriction.scheme_eq P S.scheme S.rows f hf E ho hp
  refine SemScheme.ext_of_components (congrArg CellScheme.plan he)
    (OrderedFaceRestriction.card_face P S.scheme S.rows f hf E ho hp)
    (fun c => CellScheme.cell_cast_of_eq he c) (fun c d => ?_)
  exact OrderedFaceRestriction.row_eq P S.scheme S.rows f hf E ho hp c d

theorem private_restrict : (semScheme W R hunion hface).restrictFace W.placeLeft
    (private_visible W R hunion hface) = W.left :=
  restrict_of_ordered_face W.left _ W.placeLeft W.imageLeft (privateFace W R hunion hface)
    (private_order W R hunion hface) (private_plan W R hunion hface)

theorem request_restrict : (semScheme W R hunion hface).restrictFace W.placeRight
    (request_visible W R hunion hface) = W.right :=
  restrict_of_ordered_face W.right _ W.placeRight W.imageRight (requestFace W R hunion hface)
    (request_order W R hunion hface) (request_plan W R hunion hface)

/-- The cell map of the literal private restriction is the installed private map. -/
theorem private_toCell (d : Cell W.left.scheme) :
    CellScheme.restrictFace.toCell (semScheme W R hunion hface).scheme W.placeLeft
      (private_visible W R hunion hface)
      (SemScheme.castCell (private_restrict W R hunion hface).symm d) =
        (privateFace W R hunion hface).map d :=
  OrderedFaceRestriction.toCell_eq W.left _ _ W.placeLeft W.imageLeft
    (privateFace W R hunion hface) (private_order W R hunion hface)
    (private_plan W R hunion hface) d

/-- The donor restriction uses the actual installed map, also for noninitial faces. -/
theorem request_toCell (d : Cell W.right.scheme) :
    CellScheme.restrictFace.toCell (semScheme W R hunion hface).scheme W.placeRight
      (request_visible W R hunion hface)
      (SemScheme.castCell (request_restrict W R hunion hface).symm d) =
        (requestFace W R hunion hface).map d :=
  OrderedFaceRestriction.toCell_eq W.right _ _ W.placeRight W.imageRight
    (requestFace W R hunion hface) (request_order W R hunion hface)
    (request_plan W R hunion hface) d

abbrev gate (a : OrdinaryFinalCatalogue.Member R) :
    Cell (semScheme W R hunion hface).scheme :=
  OrdinaryFinalInstallation.marked R (input W R hunion hface) a

abbrev apex : Cell (semScheme W R hunion hface).scheme :=
  FinalGateApex.apex (input W R hunion hface) (Finset.card_fin _)

theorem gate_grade (a : OrdinaryFinalCatalogue.Member R) :
    (semScheme W R hunion hface).scheme.grade (gate W R hunion hface a) = n + 4 := by
  exact congrArg Prod.snd
    ((FinalGateApex.old_index (input W R hunion hface) (Finset.card_fin _)
      ((input W R hunion hface).added a true)).trans
        ((input W R hunion hface).added_index a true))

/-- The model's bottom-pattern test needs a lawful raw display, not a stage type. -/
theorem exists_raw_display :
    ∃ (a : OrdinaryFinalCatalogue.Member R) (r : Cell (semScheme W R hunion hface).scheme → ExtOrd),
      RespectsSemantics (semScheme W R hunion hface).rows r ∧
      (∀ d, r ((requestFace W R hunion hface).map d) = R.p d) ∧
      (∀ d, r ((privateFace W R hunion hface).map d) = R.vact d) ∧
      r (gate W R hunion hface a) = ⊤ ∧ r (apex W R hunion hface) = ⊥ :=
  OrdinaryFinalInstallation.exists_installed_raw_display R (input W R hunion hface)
    (predecessor W R hunion).grade_bound (fun _ _ => rfl) rfl
    (fun _ hz => CanonicalFieldLayer.grid_short _ _ hz)
    (fun a d _ => lower_support W R hunion hface a d) (owners W R hunion hface)
    (predecessor W R hunion).rightFace.map (predecessor W R hunion).leftFace.map
    (lower_request W R hunion hface) (lower_private W R hunion hface)

/-- A lawful selected display with literal original labels, a top marked gate,
a bottom apex and stage bounds at every physical auxiliary. -/
theorem exists_display (α : LimitStage)
    (hP : ∀ d, R.p d ≠ ⊤ → R.p d < ofOrd α.1)
    (hC : ∀ d, R.vact d ≠ ⊤ → R.vact d < ofOrd α.1) :
    ∃ (a : OrdinaryFinalCatalogue.Member R) (r : Cell (semScheme W R hunion hface).scheme → ExtOrd),
      RespectsSemantics (semScheme W R hunion hface).rows r ∧
      (∀ d, r d < ofOrd α.1 ∨ r d = ⊤) ∧
      (∀ d, r ((requestFace W R hunion hface).map d) = R.p d) ∧
      (∀ d, r ((privateFace W R hunion hface).map d) = R.vact d) ∧
      r (gate W R hunion hface a) = ⊤ ∧ r (apex W R hunion hface) = ⊥ :=
  OrdinaryFinalInstallation.exists_installed_display R (input W R hunion hface)
    (predecessor W R hunion).grade_bound α hP hC (fun _ _ => rfl) rfl
    (fun _ hz => CanonicalFieldLayer.grid_short _ _ hz)
    (fun a d _ => lower_support W R hunion hface a d) (owners W R hunion hface)
    (predecessor W R hunion).rightFace.map (predecessor W R hunion).leftFace.map
    (lower_request W R hunion hface) (lower_private W R hunion hface)

/-- Arbitrary lawful physical sections: no chart, admission, synchronization
or selected-family coverage is supplied by the caller. -/
theorem capped_readback {q : Cell (semScheme W R hunion hface).scheme → ExtOrd}
    (hq : RespectsSemantics (semScheme W R hunion hface).rows q)
    (hretain : ∀ d, q ((privateFace W R hunion hface).map d) = R.vact d)
    (a : OrdinaryFinalCatalogue.Member R) (hgate : q (gate W R hunion hface a) ≠ ⊥)
    (d : Cell W.right.scheme) :
    min (q ((requestFace W R hunion hface).map d)) (R.cut R.vactL) =
      min (R.p d) (R.cut R.vactL) :=
  OrdinaryFinalInstallation.capped_readback R (input W R hunion hface)
    (predecessor W R hunion).grade_bound (fun _ _ => rfl) rfl
    (predecessor W R hunion).rightFace.map (predecessor W R hunion).leftFace.map
    (fun d => congrArg Prod.snd ((predecessor W R hunion).rightFace.index d))
    (fun d => congrArg Prod.snd ((predecessor W R hunion).leftFace.index d))
    (lower_request W R hunion hface) (lower_private W R hunion hface) hq hretain a hgate d

theorem readback_below {q : Cell (semScheme W R hunion hface).scheme → ExtOrd}
    (hq : RespectsSemantics (semScheme W R hunion hface).rows q)
    (hretain : ∀ d, q ((privateFace W R hunion hface).map d) = R.vact d)
    (a : OrdinaryFinalCatalogue.Member R) (hgate : q (gate W R hunion hface a) ≠ ⊥)
    {δ : ExtOrd} (hδ : δ ≤ R.cut R.vactL) (d : Cell W.right.scheme) :
    min (q ((requestFace W R hunion hface).map d)) δ = min (R.p d) δ :=
  GradeTailRestoration.cap_below (capped_readback W R hunion hface hq hretain a hgate d) hδ

/-- The selected type has both literal ordered input types as restrictions.
The preceding display theorem also records the named gate and mute apex. -/
theorem exists_selected_type (α : LimitStage)
    (hP : ∀ d, R.p d < ofOrd α.1 ∨ R.p d = ⊤)
    (hC : ∀ d, R.vact d < ofOrd α.1 ∨ R.vact d = ⊤) :
    ∃ t : S α.1 (n + 5), t.scheme = semScheme W R hunion hface ∧
      typeMap W.placeRight t = some (⟨W.right, R.p, hP, R.p_respects⟩ : S α.1 (nP + 1)) ∧
      typeMap W.placeLeft t = some (⟨W.left, R.vact, hC, R.vact_respects⟩ : S α.1 (n + 4)) ∧
      ∃ g : Cell t.scheme.scheme, t.scheme.scheme.grade g = n + 4 ∧ t.label g = ⊤ := by
  obtain ⟨a, r, hr, hb, hp, hc, hg, -⟩ := exists_display W R hunion hface α
    (fun d hd => (hP d).resolve_right hd) (fun d hd => (hC d).resolve_right hd)
  let t : S α.1 (n + 5) := ⟨semScheme W R hunion hface, r, hb, hr⟩
  refine ⟨t, rfl, ?_, ?_, gate W R hunion hface a, gate_grade W R hunion hface a, hg⟩
  · exact typeMap_of_pointImage_face t ⟨W.right, R.p, hP, R.p_respects⟩
      W.placeRight W.imageRight (requestFace W R hunion hface)
      (request_order W R hunion hface) (request_plan W R hunion hface) hp
  · exact typeMap_of_pointImage_face t ⟨W.left, R.vact, hC, R.vact_respects⟩
      W.placeLeft W.imageLeft (privateFace W R hunion hface)
      (private_order W R hunion hface) (private_plan W R hunion hface) hc

end
end VaughtConjecture.Knight.OrdinaryReceivingProbe

end

end _Consolidated_028

-- Source: VaughtConjecture.Knight.WholeDonorAttachedPredecessor
section _Consolidated_029

/-! # Feeding literal input attachment into the checked predecessor

This is only the input adapter. It leaves the predecessor constructor and
the final receiving catalogue/installation unchanged.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.WholeDonorAttachment
open AmalgamationPlan Transform Value ExtOrd
noncomputable section
variable {n k : ℕ} (e : Fin n ↪ Fin (k + 4))
variable (P : SemScheme (k + 4)) (D : SemScheme (n + 1)) (Q : SemScheme n)
variable (hp : Finset.univ.image e ∈ P.scheme.plan)
variable (hd : Finset.univ.image Fin.castSuccEmb ∈ D.scheme.plan)
variable (hpr : P.restrictFace e hp = Q) (hdr : D.restrictFace Fin.castSuccEmb hd = Q)
variable (hsmall : n + 1 < k + 4)
variable {G : Finset ExtOrd} {θ : ExtOrd}
variable (hG : ∀ z ∈ G, SelfVis (k + 4) z) (hθ : SelfVis (k + 4) θ)
variable (htθ : θ ≠ ⊤) (hθG : θ ∈ G)

/-- No attached plan, geometry, occurrence inventory, or local lifting is
supplied: the literal schemes and common root construct all of those inputs. -/
def predecessor : OrdinaryPredecessorSupply.Output (input e P D Q hp hd hpr hdr) (k + 4) G θ :=
  OrdinaryPredecessorSupply.build (input e P D Q hp hd hpr hdr) k private_proper
    (donor_proper e hsmall) (union e) (Finset.card_fin _) private_card
    ((donor_card e).trans_lt hsmall) hG hθ htθ hθG

end
end VaughtConjecture.Knight.WholeDonorAttachment

end

end _Consolidated_029

-- Source: VaughtConjecture.Knight.OrdinaryAttachedReceiving
section _Consolidated_030

/-! # The legal ordinary receiver from literal common-face reference data

KVC's attachment (`daefcbe`) supplies the input plan, occurrences and union.
V-C's literal `commonFace` receipt supplies the catalogue face identification.
Thus the probe requires no attached-plan or shared-source premise from the
model consumer. Its remaining inputs are the actual two schemes, their literal
root restrictions and the acquired reference data. Model realization is separate.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryAttachedReceiving
open Transform Value ExtOrd AmalgamationPlan CappedDonor CappedDonor.Ref
open CellScheme.restrictFace SemSchemeBoundaryInput
noncomputable section

private theorem faceMap_cast {m k : ℕ} (D : SemScheme k) (Q : SemScheme m)
    (f : Fin m ↪ Fin k) (hv : Finset.univ.image f ∈ D.scheme.plan)
    (he : D.restrictFace f hv = Q) (d : Cell Q.scheme) :
    faceMap D Q f hv he d = toCell D.scheme f hv (SemScheme.castCell he.symm d) := by
  subst Q
  rfl

private theorem common_alignment {m N : ℕ} (C : SemScheme N) (P : SemScheme (m + 1))
    (Q : SemScheme m) (e : Fin m ↪ Fin N)
    (hvC : Finset.univ.image e ∈ C.scheme.plan)
    (hvP : Finset.univ.image Fin.castSuccEmb ∈ P.scheme.plan)
    (hC : C.restrictFace e hvC = Q) (hP : P.restrictFace Fin.castSuccEmb hvP = Q)
    {AP : Finset (Fin (m + 1))} {AC : Finset (Fin N)} {k : ℕ}
    (φ : P.scheme.below (AP, k) ≃ C.scheme.below (AC, k))
    (hAP : AP = Finset.univ.image Fin.castSuccEmb) (hAC : AC = Finset.univ.image e)
    (hk : k = m) (hφ : HEq φ (commonFace Fin.castSuccEmb hvP hP e hvC hC m))
    (i : Cell Q.scheme) :
    ∃ d : P.scheme.below (AP, k),
      d.1 = faceMap P Q Fin.castSuccEmb hvP hP i ∧
      (φ d).1 = faceMap C Q e hvC hC i := by
  subst AP AC k
  have he : φ = commonFace Fin.castSuccEmb hvP hP e hvC hC m := eq_of_heq hφ
  subst φ
  let q : Q.scheme.below (Finset.univ, m) := ⟨i, Finset.subset_univ _, gradeC_le i⟩
  let d := bP Fin.castSuccEmb hvP m (castBelow hP.symm (Finset.univ, m) q)
  refine ⟨d, ?_, ?_⟩
  · change toCell P.scheme Fin.castSuccEmb hvP
      (castBelow hP.symm (Finset.univ, m) q).1 = _
    rw [castBelow_val]
    exact (faceMap_cast P Q Fin.castSuccEmb hvP hP i).symm
  · rw [commonFace_apply, Equiv.symm_apply_apply, castBelow_castBelow_symm]
    change toCell C.scheme e hvC (castBelow hC.symm (Finset.univ, m) q).1 = _
    rw [castBelow_val]
    exact (faceMap_cast C Q e hvC hC i).symm

variable {I : Type*} [Fintype I] {nP n : ℕ}
variable (C : SemScheme (n + 4)) (P : SemScheme (nP + 1)) (Q : SemScheme nP)
variable (e : Fin nP ↪ Fin (n + 4))
variable (hvC : Finset.univ.image e ∈ C.scheme.plan)
variable (hvP : Finset.univ.image Fin.castSuccEmb ∈ P.scheme.plan)
variable (hC : C.restrictFace e hvC = Q) (hP : P.restrictFace Fin.castSuccEmb hvP = Q)
variable (R : Ref I nP (n + 4) (n + 4) P C)
variable (hA : R.A = Finset.univ.image Fin.castSuccEmb) (hA' : R.A' = Finset.univ.image e)
variable (hK : R.KA = nP)
variable (hface : HEq R.face (commonFace Fin.castSuccEmb hvP hP e hvC hC nP))

abbrev boundary := WholeDonorAttachment.input e C P Q hvC hvP hC hP

include hA hA' hK hface in
/-- The source-face equation is derived from the literal reference identification. -/
theorem alignment (i : Cell Q.scheme) :
    ∃ d : P.scheme.below (R.A, R.KA),
      d.1 = (boundary C P Q e hvC hvP hC hP).shared.g i ∧
      (R.face d).1 = (boundary C P Q e hvC hvP hC hP).shared.f i :=
  common_alignment C P Q e hvC hvP hC hP R.face hA hA' hK hface i

local notation "W" => boundary C P Q e hvC hvP hC hP
local notation "hf" => alignment C P Q e hvC hvP hC hP R hA hA' hK hface

/-- The complete legal scheme is constructed from the literal reference context. -/
abbrev semScheme : SemScheme (n + 5) :=
  OrdinaryReceivingAssembly.semScheme W R (WholeDonorAttachment.union e) hf

abbrev privateFace := OrdinaryReceivingProbe.privateFace W R (WholeDonorAttachment.union e) hf
abbrev requestFace := OrdinaryReceivingProbe.requestFace W R (WholeDonorAttachment.union e) hf
abbrev gate := OrdinaryReceivingProbe.gate W R (WholeDonorAttachment.union e) hf

theorem private_visible : Finset.univ.image Fin.castSuccEmb ∈
    (semScheme C P Q e hvC hvP hC hP R hA hA' hK hface).scheme.plan :=
  OrdinaryReceivingProbe.private_visible W R (WholeDonorAttachment.union e) hf

theorem request_visible : Finset.univ.image (onePointProj e) ∈
    (semScheme C P Q e hvC hvP hC hP R hA hA' hK hface).scheme.plan :=
  OrdinaryReceivingProbe.request_visible W R (WholeDonorAttachment.union e) hf

theorem private_restrict :
    (semScheme C P Q e hvC hvP hC hP R hA hA' hK hface).restrictFace Fin.castSuccEmb
      (private_visible C P Q e hvC hvP hC hP R hA hA' hK hface) = C :=
  OrdinaryReceivingProbe.private_restrict W R (WholeDonorAttachment.union e) hf

theorem request_restrict :
    (semScheme C P Q e hvC hvP hC hP R hA hA' hK hface).restrictFace (onePointProj e)
      (request_visible C P Q e hvC hvP hC hP R hA hA' hK hface) = P :=
  OrdinaryReceivingProbe.request_restrict W R (WholeDonorAttachment.union e) hf

/-- Literal restriction transports use exactly the installed private occurrences. -/
theorem private_toCell (d : Cell C.scheme) :
    toCell (semScheme C P Q e hvC hvP hC hP R hA hA' hK hface).scheme Fin.castSuccEmb
      (private_visible C P Q e hvC hvP hC hP R hA hA' hK hface)
      (SemScheme.castCell (private_restrict C P Q e hvC hvP hC hP R hA hA' hK hface).symm d) =
        (privateFace C P Q e hvC hvP hC hP R hA hA' hK hface).map d :=
  OrdinaryReceivingProbe.private_toCell W R (WholeDonorAttachment.union e) hf d

/-- The donor map also agrees literally, without an initial-segment assumption. -/
theorem request_toCell (d : Cell P.scheme) :
    toCell (semScheme C P Q e hvC hvP hC hP R hA hA' hK hface).scheme (onePointProj e)
      (request_visible C P Q e hvC hvP hC hP R hA hA' hK hface)
      (SemScheme.castCell (request_restrict C P Q e hvC hvP hC hP R hA hA' hK hface).symm d) =
        (requestFace C P Q e hvC hvP hC hP R hA hA' hK hface).map d :=
  OrdinaryReceivingProbe.request_toCell W R (WholeDonorAttachment.union e) hf d

theorem gate_grade (a : OrdinaryFinalCatalogue.Member R) :
    (semScheme C P Q e hvC hvP hC hP R hA hA' hK hface).scheme.grade
      (gate C P Q e hvC hvP hC hP R hA hA' hK hface a) = n + 4 :=
  OrdinaryReceivingProbe.gate_grade W R (WholeDonorAttachment.union e) hf a

/-- A raw lawful bottom-pattern witness with literal inputs and a named top gate. -/
theorem exists_raw_display :
    ∃ (a : OrdinaryFinalCatalogue.Member R)
      (r : Cell (semScheme C P Q e hvC hvP hC hP R hA hA' hK hface).scheme → ExtOrd),
      RespectsSemantics (semScheme C P Q e hvC hvP hC hP R hA hA' hK hface).rows r ∧
      (∀ d, r ((requestFace C P Q e hvC hvP hC hP R hA hA' hK hface).map d) = R.p d) ∧
      (∀ d, r ((privateFace C P Q e hvC hvP hC hP R hA hA' hK hface).map d) = R.vact d) ∧
      r (gate C P Q e hvC hvP hC hP R hA hA' hK hface a) = ⊤ := by
  obtain ⟨a, r, hr, hp, hc, hg, -⟩ := OrdinaryReceivingProbe.exists_raw_display W R
    (WholeDonorAttachment.union e) hf
  exact ⟨a, r, hr, hp, hc, hg⟩

/-- Selected labels remain literal, and the positive pattern has a named grade-N gate. -/
theorem exists_display (α : LimitStage)
    (hpb : ∀ d, R.p d ≠ ⊤ → R.p d < ofOrd α.1)
    (hcb : ∀ d, R.vact d ≠ ⊤ → R.vact d < ofOrd α.1) :
    ∃ (a : OrdinaryFinalCatalogue.Member R)
      (r : Cell (semScheme C P Q e hvC hvP hC hP R hA hA' hK hface).scheme → ExtOrd),
      RespectsSemantics (semScheme C P Q e hvC hvP hC hP R hA hA' hK hface).rows r ∧
      (∀ d, r d < ofOrd α.1 ∨ r d = ⊤) ∧
      (∀ d, r ((requestFace C P Q e hvC hvP hC hP R hA hA' hK hface).map d) = R.p d) ∧
      (∀ d, r ((privateFace C P Q e hvC hvP hC hP R hA hA' hK hface).map d) = R.vact d) ∧
      r (gate C P Q e hvC hvP hC hP R hA hA' hK hface a) = ⊤ := by
  obtain ⟨a, r, hr, hb, hp, hc, hg, -⟩ := OrdinaryReceivingProbe.exists_display W R
    (WholeDonorAttachment.union e) hf α hpb hcb
  exact ⟨a, r, hr, hb, hp, hc, hg⟩

/-- The model consumer only needs actual private retention and one positive gate. -/
theorem readback_below
    {q : Cell (semScheme C P Q e hvC hvP hC hP R hA hA' hK hface).scheme → ExtOrd}
    (hq : RespectsSemantics (semScheme C P Q e hvC hvP hC hP R hA hA' hK hface).rows q)
    (hretain : ∀ d,
      q ((privateFace C P Q e hvC hvP hC hP R hA hA' hK hface).map d) = R.vact d)
    (a : OrdinaryFinalCatalogue.Member R)
    (hg : q (gate C P Q e hvC hvP hC hP R hA hA' hK hface a) ≠ ⊥)
    {δ : ExtOrd} (hδ : δ ≤ R.cut R.vactL) (d : Cell P.scheme) :
    min (q ((requestFace C P Q e hvC hvP hC hP R hA hA' hK hface).map d)) δ =
      min (R.p d) δ :=
  OrdinaryReceivingProbe.readback_below W R (WholeDonorAttachment.union e) hf
    hq hretain a hg hδ d

end
end VaughtConjecture.Knight.OrdinaryAttachedReceiving

end

end _Consolidated_030

-- Source: VaughtConjecture.Knight.OrdinaryFiniteCutReceiving
section _Consolidated_031

/-! # Finite-cut receiving in a model

The model application of the constructed ordinary receiving probe (the reviewer's integration
checkpoint `6c9493d`, `OrdinaryAttachedReceiving`): **every model satisfies finite-cut receiving**
(`finiteCutReceiving`). One-block readback and the descriptive-set-theoretic consequences remain
in the compatibility/application module `OrdinaryModelReceiving`.

The namespace is unchanged so existing receiving clients retain their theorem names.

The steps, over a realized root `t ↦ p`, a legal one-point candidate `q` over `p` and a requested
proper cutoff `δ = ofOrd ν`:

1. **Reference acquisition above the cutoff and above the threshold floor `3`**
   (`exists_ref_above_cut_min`): an actual private context `u ↦ p₀` of arity `N ≥ 4` containing
   the root literally (`C.proj_ctx`), with the ordinary reference data `Rf`, its literal receipts
   (`J = N`, the block map, the faces, `KA = n`, the literal common face) and `δ < β`, `β` the
   actual cut.
2. **The legal probe** `D := OrdinaryAttachedReceiving.semScheme …`, whose private restriction
   along `Fin.castSuccEmb` is literally `p₀`'s scheme (`private_restrict`), so `D` extends the
   domain of `p₀`; its selected display `r` retains both input labellings and has a named
   grade-`N` gate at `⊤` (`exists_raw_display`); no auxiliary stage bound is needed.
3. **The model's prescribed-bottom-pattern clause** over the private tuple `u` realizes an actual
   coface `q₁` of `p₀` on the scheme `D` with the bottom pattern of `r` on the cells of grade
   `≤ N`.  The gate has grade `N`, so it lies inside the clause's test, and its value in `q₁` is
   nonbottom; `q₁` retains the private labels literally (it is a coface of `p₀`).
4. **Arbitrary-section capped readback** (`readback_below`): `q₁` agrees with the candidate on
   every donor cell below the actual cut, hence below `δ`.
5. **Restriction to the donor face** along `onePointProj e`: the donor tuple of `u ⌢ y` is the
   root tuple with the fresh point (`onePointProj_trans_snoc`), the model's exact parent
   consistency labels it with the restricted type, whose scheme is literally the candidate's
   (`request_restrict`) and whose labels are the installed donor occurrences (`request_toCell`).

No probe-existence interface is introduced: the probe is the constructed scheme, and the model
supplies the coface.  The conclusion is capped agreement, not literal donor tops.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.OrdinaryModelReceiving

open TypeTower StageType KnightRealization Value ExtOrd CappedDonor AmalgamationPlan

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M}

/-- Two stage types with equal domains and labels agreeing through `castCell` are equal
(the statement of `ReadbackReceiver`'s `StageType.ext_of_label`, restated here to keep that
module's imports out of this one). -/
theorem ext_of_label {n : ℕ} {t₁ t₂ : S α.1 n} (hs : t₁.scheme = t₂.scheme)
    (hl : ∀ i, t₁.label i = t₂.label (SemScheme.castCell hs i)) : t₁ = t₂ := by
  obtain ⟨s₂, l₂, hb₂, hr₂⟩ := t₂
  dsimp only at hs
  subst hs
  exact StageType.ext rfl (heq_of_eq (funext fun i => hl i))

/-- Lawfulness transports along an equality of schemes. -/
theorem respects_of_scheme_eq {n : ℕ} {X : SemScheme n} (t : S α.1 n) (h : t.scheme = X) :
    RespectsSemantics X.rows (fun c => t.label (SemScheme.castCell h.symm c)) := by
  obtain ⟨s, l, hb, hr⟩ := t
  dsimp only at h
  subst h
  exact hr

/-- Equal caps at a proper cutoff give equal strict truncations at that cutoff. -/
theorem truncExt_eq_of_min_eq {β : Ordinal.{0}} {x y : ExtOrd}
    (h : min x (ofOrd β) = min y (ofOrd β)) : truncExt β x = truncExt β y :=
  min_eq_min_iff_truncExt_eq.mp h

/-- **Finite-cut receiving from acquired reference data.**  Over a realized root `t ↦ p`, a
candidate `q` on `n + 1` points (its coface relation to `p` is carried by the face receipts and
is not assumed separately), and an actual private context `u ↦ p₀` of arity `J = N ≥ 4` containing
the root along `e`, with ordinary reference data `Rf` for `q`'s scheme over `p₀`'s scheme and
its literal receipts, every cutoff `δ` at most the actual cut is received: some actual coface of
`p` on `q`'s scheme agrees with `q` below `δ`. -/
theorem fc_of_reference (hM : R.IsModel) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hp : R.eval t = some p) (q : S α.1 (n + 1))
    {I : Type*} [Fintype I] {N J : ℕ} (hJ : J = N) (hN : 4 ≤ N)
    {u : Fin J ↪ M} {p₀ : S α.1 J} (hu : R.eval u = some p₀)
    (e : Fin n ↪ Fin J) (hut : e.trans u = t)
    (Rf : Ref I n N J q.scheme p₀.scheme) (hRp : Rf.p = q.label) (hRv : Rf.vact = p₀.label)
    (hK : Rf.KA = n) (hA' : Rf.A' = Finset.univ.image e)
    (hA : Rf.A = Finset.univ.image Fin.castSuccEmb)
    (hface : ∃ (hvP : Finset.univ.image Fin.castSuccEmb ∈ q.scheme.scheme.plan)
      (hP : q.scheme.restrictFace Fin.castSuccEmb hvP = p.scheme)
      (hvC : Finset.univ.image e ∈ p₀.scheme.scheme.plan)
      (hC : p₀.scheme.restrictFace e hvC = p.scheme),
      HEq Rf.face (commonFace Fin.castSuccEmb hvP hP e hvC hC n))
    {δ : ExtOrd} (hδ : δ ≤ Rf.cut Rf.vactL) :
    ∃ (y : M) (hy : y ∉ Set.range t) (q' : S α.1 (n + 1)), R.eval (snoc t y hy) = some q' ∧
      ∃ h : q'.scheme = q.scheme,
        ∀ d, min (q'.label d) δ = min (q.label (SemScheme.castCell h d)) δ := by
  obtain ⟨k, rfl⟩ : ∃ k, N = k + 4 := ⟨N - 4, by omega⟩
  subst hJ
  subst hut
  obtain ⟨hvP, hP, hvC, hC, hface⟩ := hface
  -- the legal probe and its exact faces
  let D : SemScheme (k + 5) :=
    OrdinaryAttachedReceiving.semScheme p₀.scheme q.scheme p.scheme e hvC hvP hC hP Rf hA hA' hK
      hface
  have hvis := OrdinaryAttachedReceiving.private_visible p₀.scheme q.scheme p.scheme e hvC hvP hC
    hP Rf hA hA' hK hface
  have hres := OrdinaryAttachedReceiving.private_restrict p₀.scheme q.scheme p.scheme e hvC hvP hC
    hP Rf hA hA' hK hface
  have hD : ExtendsDomain p₀ D := ⟨hvis, hres⟩
  -- A raw lawful display suffices for the prescribed-bottom-pattern clause.
  obtain ⟨a, r, hr, -, hrv, hg⟩ := OrdinaryAttachedReceiving.exists_raw_display p₀.scheme q.scheme
    p.scheme e hvC hvP hC hP Rf hA hA' hK hface
  -- the model's prescribed-bottom-pattern clause over the private tuple
  obtain ⟨y, hy, q₁, ⟨h₁, hpat⟩, hcof, hev⟩ := hM.bottomPattern u p₀ hu D hD r hr (fun d => by
    rw [ExtendsDomain.cellOf]
    rw [OrdinaryAttachedReceiving.private_toCell p₀.scheme q.scheme p.scheme e hvC hvP hC hP Rf
      hA hA' hK hface d, hrv d, hRv])
  -- the realized section on the probe
  let qq : Cell D.scheme → ExtOrd := fun c => q₁.label (SemScheme.castCell h₁.symm c)
  have hqq : RespectsSemantics D.rows qq := respects_of_scheme_eq q₁ h₁
  let t' : S α.1 (k + 5) := ⟨D, qq, fun c => q₁.label_bound _, hqq⟩
  have ht' : q₁ = t' := ext_of_label h₁ (fun i => rfl)
  rw [ht'] at hcof hev
  -- literal private retention
  have hretain : ∀ d, qq ((OrdinaryAttachedReceiving.privateFace p₀.scheme q.scheme p.scheme e
      hvC hvP hC hP Rf hA hA' hK hface).map d) = Rf.vact d := by
    intro d
    have key := (typeMap_eq_some_iff_labels Fin.castSuccEmb t' p₀ hvis hres).mp hcof
      (SemScheme.castCell hres.symm d)
    rw [OrdinaryAttachedReceiving.private_toCell p₀.scheme q.scheme p.scheme e hvC hvP hC hP Rf
      hA hA' hK hface d] at key
    rw [hRv]
    exact key
  -- the gate is inside the bottom-pattern test and stays positive
  have hgate : qq (OrdinaryAttachedReceiving.gate p₀.scheme q.scheme p.scheme e hvC hvP hC hP Rf
      hA hA' hK hface a) ≠ ⊥ := by
    intro hb
    have := (hpat ⟨_, Finset.subset_univ _, (OrdinaryAttachedReceiving.gate_grade p₀.scheme
      q.scheme p.scheme e hvC hvP hC hP Rf hA hA' hK hface a).le⟩).mp hb
    rw [hg] at this
    exact top_ne_bot this
  -- capped readback on the donor occurrences
  have hread := fun d => OrdinaryAttachedReceiving.readback_below p₀.scheme q.scheme p.scheme e
    hvC hvP hC hP Rf hA hA' hK hface hqq hretain a hgate hδ d
  -- restriction to the donor face over the root tuple
  have hvreq := OrdinaryAttachedReceiving.request_visible p₀.scheme q.scheme p.scheme e hvC hvP hC
    hP Rf hA hA' hK hface
  have hrreq := OrdinaryAttachedReceiving.request_restrict p₀.scheme q.scheme p.scheme e hvC hvP
    hC hP Rf hA hA' hK hface
  have hy' : y ∉ Set.range (e.trans u) := fun ⟨j, hj⟩ => hy ⟨e j, hj⟩
  refine ⟨y, hy', t'.restrictFace (onePointProj e) hvreq, ?_, hrreq, ?_⟩
  · have h := hM.consistent (snoc u y hy) t' (onePointProj e) hev
    rw [onePointProj_trans_snoc e u y hy hy'] at h
    rw [h]
    exact typeMap_eq_some (onePointProj e) t' hvreq
  · intro d
    have key := hread (SemScheme.castCell hrreq d)
    rw [← OrdinaryAttachedReceiving.request_toCell p₀.scheme q.scheme p.scheme e hvC hvP hC hP Rf
      hA hA' hK hface (SemScheme.castCell hrreq d), hRp] at key
    exact key

/-- **Every model satisfies finite-cut receiving**: reference acquisition above the requested
cutoff and above the threshold floor `3`, then `fc_of_reference`. -/
theorem finiteCutReceiving (hM : R.IsModel) : FiniteCutReceiving R := by
  intro n t p hp P hP δ hδbot hδα
  obtain ⟨ν, rfl, hν⟩ : ∃ ν : Ordinal.{0}, δ = ofOrd ν ∧ ν < α.1 := by
    rcases ExtOrd.cases δ with rfl | rfl | ⟨ν, rfl⟩
    · exact absurd hδbot (lt_irrefl _)
    · exact absurd hδα (not_lt.mpr le_top)
    · exact ⟨ν, rfl, ofOrd_lt_ofOrd.mp hδα⟩
  obtain ⟨C, -, Rf, hRp, hRv, -, hK, hA', hA, -, -, -, -, hface, hm, hNmin, -, hlt, -⟩ :=
    exists_ref_above_cut_min hM p hp P hP ν hν 3
  exact fc_of_reference hM hp P hm (by omega) C.eval_ctx C.proj C.proj_ctx Rf hRp hRv hK hA' hA
    hface hlt.le

end VaughtConjecture.Knight.OrdinaryModelReceiving

end

end _Consolidated_031

-- Source: VaughtConjecture.Knight.FiniteCoverReceiving
section _Consolidated_032

/-! # Finite-cover receiving for models

Compatibility entry point. The construction in `FiniteCoverReceivingCore` uses
only exact consistency and finite-cut receiving. These old modelhood endpoints
specialize it using the constructed ordinary receiver.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FiniteCoverReceiving
open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan CellScheme.restrictFace
universe w
variable {M : Type w} {α : LimitStage} {R : KnightRealization α M}

theorem receive_cover_at_cap (hM : R.IsModel) {γ : ExtOrd} (hγbot : ⊥ < γ)
    (hγα : γ < ofOrd α.1) (r : ℕ) :
    ∀ {n m : ℕ} (Q : S α.1 m), SelfVis m γ → ∀ (f : Fin n ↪ Fin m), n + r = m →
      ∀ (t : Fin n ↪ M) (p : S α.1 n), typeMap f Q = some p → R.eval t = some p →
        ∃ (u : Fin m ↪ M) (Q' : S α.1 m), f.trans u = t ∧ R.eval u = some Q' ∧
          ∃ h : Q'.scheme = Q.scheme,
            ∀ d, min (Q'.label d) γ = min (Q.label (SemScheme.castCell h d)) γ :=
  receive_cover_at_cap_of_receiving hM.consistent
    (OrdinaryModelReceiving.finiteCutReceiving hM) hγbot hγα r

theorem finiteCoverReceiving (hM : R.IsModel) {n m : ℕ} (Q : S α.1 m) (f : Fin n ↪ Fin m)
    (t : Fin n ↪ M) (p : S α.1 n) (hp : typeMap f Q = some p) (ht : R.eval t = some p)
    (δ : ExtOrd) (hδbot : ⊥ < δ) (hδα : δ < ofOrd α.1) :
    ∃ (u : Fin m ↪ M) (Q' : S α.1 m), f.trans u = t ∧ R.eval u = some Q' ∧
      ∃ h : Q'.scheme = Q.scheme,
        ∀ d, min (Q'.label d) δ = min (Q.label (SemScheme.castCell h d)) δ :=
  finiteCoverReceiving_of_receiving hM.consistent
    (OrdinaryModelReceiving.finiteCutReceiving hM) Q f t p hp ht δ hδbot hδα

end VaughtConjecture.Knight.FiniteCoverReceiving

end

end _Consolidated_032

-- Source: VaughtConjecture.Knight.ProjectedChartComparison
section _Consolidated_033

/-! # A receiving-produced client of generic projected extension comparison

Receipts are actual block expansions of fixed base structures with common finite charts.
The extension producer returns a lower chart, not a BF hypothesis. The generic theorem
provides the only ordinal induction. Existing comparison declarations are unchanged.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower FirstOrder Language Structure KnightRealization StageType
open VaughtConjecture.ModelTheory

universe w

/-- The base chart language, before the sentence/spectrum entry points. `blockStage_zero`
identifies this stage with `ω`. -/
noncomputable abbrev projectedBaseLang := stageLang (blockStage 0)

theorem lowerChart {α β : LimitStage} (h : β ≤ α) {M N : Type w}
    {W : KnightRealization α M} {W' : KnightRealization α N} {n : ℕ}
    {a : Fin n → M} {b : Fin n → N} (hc : HasCommonChart W W' a b) :
    HasCommonChart (W.reduct h) (W'.reduct h) a b := by
  obtain ⟨k, ta, tb, σ, p, hta, htb, ha, hb⟩ := hc
  refine ⟨k, ta, tb, σ, reduceType β.2 h p, ?_, ?_, ha, hb⟩
  · rw [Realization.reduct_eval, hta]; rfl
  · rw [Realization.reduct_eval, htb]; rfl

theorem reverseChart {α : LimitStage} {M N : Type w}
    {W : KnightRealization α M} {W' : KnightRealization α N} {n : ℕ}
    {a : Fin n → M} {b : Fin n → N} (hc : HasCommonChart W W' a b) :
    HasCommonChart W' W b a := by
  obtain ⟨k, ta, tb, σ, p, hta, htb, ha, hb⟩ := hc
  exact ⟨k, tb, ta, σ, p, htb, hta, hb, ha⟩

/-- One requested element is covered and received, retaining the root literally and matching
only the lower chart. This extracts the finite-cover step from `forth_uniform` without its
BF induction hypothesis or conclusion. Repeated points reuse the existing selector. -/
theorem extend_commonChart_projected (α : Ordinal.{0}) {M N : Type w}
    (W : KnightRealization (blockStage (α + 1)) M)
    (W' : KnightRealization (blockStage (α + 1)) N) (hW : W.IsModel) (hW' : W'.IsModel)
    {n : ℕ} {a : Fin n → M} {b : Fin n → N} (hc : HasCommonChart W W' a b) (x : M) :
    ∃ y : N, HasCommonChart (W.reduct (blockStage_le_succ α))
      (W'.reduct (blockStage_le_succ α)) (Fin.snoc a x) (Fin.snoc b y) :=
  StructuralChartComparison.extend_commonChart α W W' hW.consistent hW.isCovering
    hW'.consistent (OrdinaryModelReceiving.finiteCutReceiving hW') hc x

/-- Model expansions at the requested block, reducing to specified fixed base structures.
Existence of this data, including the chart, is required for an initial match. -/
structure ProjectedChartReceipt (M N : Type w)
    (baseM : projectedBaseLang.Structure M) (baseN : projectedBaseLang.Structure N)
    (α : Ordinal.{0}) (n : ℕ) (a : Fin n → M) (b : Fin n → N) where
  source : KnightRealization (blockStage α) M
  target : KnightRealization (blockStage α) N
  source_model : source.IsModel
  target_model : target.IsModel
  source_base : stageStructureOf (source.reduct (blockStage_zero_le α)) = baseM
  target_base : stageStructureOf (target.reduct (blockStage_zero_le α)) = baseN
  chart : HasCommonChart source target a b

namespace ProjectedChartReceipt

variable {M N : Type w}
variable {baseM : projectedBaseLang.Structure M} {baseN : projectedBaseLang.Structure N}

/-- Lower the expansion and chart without changing either base structure or tuple. -/
noncomputable def lower {α β : Ordinal.{0}} (h : β ≤ α)
    {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (r : ProjectedChartReceipt M N baseM baseN α n a b) :
    ProjectedChartReceipt M N baseM baseN β n a b where
  source := r.source.reduct (blockStage_mono h)
  target := r.target.reduct (blockStage_mono h)
  source_model := r.source_model.reduct _
  target_model := r.target_model.reduct _
  source_base := by rw [Realization.reduct_reduct]; exact r.source_base
  target_base := by rw [Realization.reduct_reduct]; exact r.target_base
  chart := lowerChart _ r.chart

/-- Every receipt reads back the full atomic base-language diagram. -/
theorem atomic {α : Ordinal.{0}} {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (r : ProjectedChartReceipt M N baseM baseN α n a b) :
    @SameAtomicType projectedBaseLang M baseM n N baseN a b := by
  have h := sameAtomicType_of_commonChart
    (r.source_model.consistent_reduct (blockStage_zero_le α))
    (r.target_model.consistent_reduct (blockStage_zero_le α))
    (lowerChart (blockStage_zero_le α) r.chart)
  rw [r.source_base, r.target_base] at h
  exact h

/-- Receive a requested source element and package the lower expansions as a new receipt. -/
theorem forth {α : Ordinal.{0}} {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (r : ProjectedChartReceipt M N baseM baseN (α + 1) n a b) (x : M) :
    ∃ y : N, Nonempty (ProjectedChartReceipt M N baseM baseN α (n + 1)
      (Fin.snoc a x) (Fin.snoc b y)) := by
  obtain ⟨y, hc⟩ := extend_commonChart_projected α r.source r.target
    r.source_model r.target_model r.chart x
  refine ⟨y, ⟨{
    source := r.source.reduct (blockStage_le_succ α)
    target := r.target.reduct (blockStage_le_succ α)
    source_model := r.source_model.reduct _
    target_model := r.target_model.reduct _
    source_base := ?_
    target_base := ?_
    chart := hc }⟩⟩
  · rw [Realization.reduct_reduct]; exact r.source_base
  · rw [Realization.reduct_reduct]; exact r.target_base

/-- Reverse the two expansions, retaining their exact realization data. -/
def symm {α : Ordinal.{0}} {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (r : ProjectedChartReceipt M N baseM baseN α n a b) :
    ProjectedChartReceipt N M baseN baseM α n b a where
  source := r.target
  target := r.source
  source_model := r.target_model
  target_model := r.source_model
  source_base := r.target_base
  target_base := r.source_base
  chart := reverseChart r.chart

end ProjectedChartReceipt

/-- The generic ranked family on fixed base structures, supplied by actual receiving.
The receipt type allows different block expansions at different indices. -/
noncomputable def projectedChartFamily {M N : Type w} [baseM : projectedBaseLang.Structure M]
    [baseN : projectedBaseLang.Structure N] (height : Ordinal.{0}) :
    RankedMatchingFamily projectedBaseLang M N height where
  Receipt := ProjectedChartReceipt M N baseM baseN
  atomic := ProjectedChartReceipt.atomic
  lower := fun h _ r => ⟨r.lower h⟩
  forth := fun _ r x => r.forth x
  back := by
    intro α n a b _ r y
    obtain ⟨x, ⟨r'⟩⟩ := r.symm.forth y
    exact ⟨x, ⟨r'.symm⟩⟩

/-- An explicitly supplied expansion/chart receipt gives BF equivalence of fixed bases. -/
theorem bfEquiv_of_projectedChartReceipt {M N : Type w}
    [baseM : projectedBaseLang.Structure M] [baseN : projectedBaseLang.Structure N]
    {α : Ordinal.{0}} {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (r : ProjectedChartReceipt M N baseM baseN α n a b) :
    BFEquiv (L := projectedBaseLang) α n a b :=
  (projectedChartFamily α).bfEquiv le_rfl r

/-- Additive alternative to uniform comparison: finite-cover receiving supplies receipts
to the generic projected-extension kernel. No old BF comparison theorem is invoked. -/
theorem bfEquiv_of_commonChart_projected (α : Ordinal.{0}) {M N : Type w}
    (W : KnightRealization (blockStage α) M) (W' : KnightRealization (blockStage α) N)
    (hW : W.IsModel) (hW' : W'.IsModel) {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (hc : HasCommonChart W W' a b) :
    @BFEquiv projectedBaseLang M (stageStructureOf (W.reduct (blockStage_zero_le α)))
      N (stageStructureOf (W'.reduct (blockStage_zero_le α))) α n a b := by
  let : projectedBaseLang.Structure M := stageStructureOf (W.reduct (blockStage_zero_le α))
  let : projectedBaseLang.Structure N := stageStructureOf (W'.reduct (blockStage_zero_le α))
  exact bfEquiv_of_projectedChartReceipt {
    source := W
    target := W'
    source_model := hW
    target_model := hW'
    source_base := rfl
    target_base := rfl
    chart := hc }

end VaughtConjecture.Knight

end

end _Consolidated_033
