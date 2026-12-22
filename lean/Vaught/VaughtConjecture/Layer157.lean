/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer024
public import VaughtConjecture.Layer029
public import VaughtConjecture.Layer035
public import VaughtConjecture.Layer043
public import VaughtConjecture.Layer054
public import VaughtConjecture.Layer062
public import VaughtConjecture.Layer084
public import VaughtConjecture.Layer097
public import VaughtConjecture.Layer101
public import VaughtConjecture.Layer104
public import VaughtConjecture.Layer108
public import VaughtConjecture.Layer121
public import VaughtConjecture.Layer150
public import VaughtConjecture.Layer151
public import VaughtConjecture.Layer152
public import VaughtConjecture.Layer154

/-!
# `VaughtConjecture.Layer157`

DAG-level consolidated bundle of 11 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.GrowthAttachedCarrier
section _Consolidated_001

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

end _Consolidated_001

-- Source: VaughtConjecture.Knight.GrowthCarrierEvaluation
section _Consolidated_002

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

end _Consolidated_002

-- Source: VaughtConjecture.Knight.GrowthStableCarrierReceiving
section _Consolidated_003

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

end _Consolidated_003

-- Source: VaughtConjecture.Knight.HollowGrowthCarrier
section _Consolidated_004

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

end _Consolidated_004

-- Source: VaughtConjecture.Knight.HollowGrowthRealization
section _Consolidated_005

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

end _Consolidated_005

-- Source: VaughtConjecture.Knight.HollowGrowthReadback
section _Consolidated_006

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

end _Consolidated_006

-- Source: VaughtConjecture.Knight.HollowGrowthExactReceiving
section _Consolidated_007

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

end _Consolidated_007

-- Source: VaughtConjecture.Knight.HollowGrowthComparison
section _Consolidated_008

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

end _Consolidated_008

-- Source: VaughtConjecture.Knight.NonHollowGrowthReceivingCore
section _Consolidated_009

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

end _Consolidated_009

-- Source: VaughtConjecture.Knight.CapStableModel
section _Consolidated_010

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

end _Consolidated_010

-- Source: VaughtConjecture.Knight.NonHollowGrowthProlongation
section _Consolidated_011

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

end _Consolidated_011
