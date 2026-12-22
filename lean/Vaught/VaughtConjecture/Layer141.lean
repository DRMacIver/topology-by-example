/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer023
public import VaughtConjecture.Layer039
public import VaughtConjecture.Layer107
public import VaughtConjecture.Layer133
public import VaughtConjecture.Layer134

/-!
# `VaughtConjecture.Layer141`

DAG-level consolidated bundle of 11 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.GrowthPaddedOriginalLifts
section _Consolidated_001

/-! # Both all-cap original-face grade-two lifts on unchanged growth rows

Bottom supply is independent. Inactive prescriptions use the capped ambient
and the checked lower lift; active ones use their own asymmetric scalar fibre.
No pair ledger or higher successor is constructed here. The proof structure
follows LowOnlyPaddedOriginalLifts, consuming growth repairs on growth rows.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedOriginalLifts
open Transform Value ExtOrd CappedDonor Growth
open GrowthPaddedSuccessor GrowthPaddedDecode
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

theorem private_inactive
    {p : I.right.scheme.below (Finset.univ, 2) → ExtOrd}
    {q : (carrier I X T hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, 2) p)
    (hq : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ)
    (hinactive : ∀ d, I.right.scheme.grade d.1 = 2 → p d ≤ γ)
    (hag : ∀ d, min (q (privateAt I X T hA hB hC d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) r ∧
      (∀ d, r (privateAt I X T hA hB hC d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨r, hr, hread, hcap⟩ := GrowthPaddedPrivateLift.restore I X T hA hB hC hp
    (hq.cap hγ) hγ hag (fun _ => min_le_right _ _) hinactive
  exact ⟨r, hr, hread, fun d => (hcap d).trans (by rw [min_assoc, min_self])⟩

/-- All permitted original caps, including bottom and top. The prescription
and ambient are arbitrary lawful inputs; every physical cap is retained. -/
theorem private_lift
    {p : I.right.scheme.below (Finset.univ, 2) → ExtOrd}
    {q : (carrier I X T hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, 2) p)
    (hq : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ)
    (hag : ∀ d, min (q (privateAt I X T hA hB hC d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) r ∧
      (∀ d, r (privateAt I X T hA hB hC d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  by_cases hz : γ = ⊥
  · obtain ⟨r, hr, hread⟩ := GrowthPaddedSupply.private_bottom_supply I X T hA hB hC hp
    exact ⟨r, hr, hread, fun _ => by simp only [hz, min_bot_right]⟩
  by_cases ha : ∃ d, I.right.scheme.grade d.1 = 2 ∧ γ < p d
  · exact GrowthPaddedPrivateLift.active_private_lift I X T hA hB hC hp hq hγ
      (bot_lt_iff_ne_bot.mpr hz) ha hag
  · exact private_inactive I X T hA hB hC hp hq hγ
      (fun d hd => le_of_not_gt (fun h => ha ⟨d, hd, h⟩)) hag

theorem donor_inactive (hN : 1 < X.req.N)
    {p : I.left.scheme.below (Finset.univ, 2) → ExtOrd}
    {q : (carrier I X T hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, 2) p)
    (hq : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ)
    (hinactive : ∀ d, I.left.scheme.grade d.1 = 2 → p d ≤ γ)
    (hag : ∀ d, min (q (donorAt I X T hA hB hC d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) r ∧
      (∀ d, r (donorAt I X T hA hB hC d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨r, hr, hread, hcap⟩ := GrowthPaddedDonorLift.restore I X T hA hB hC hN hp
    (hq.cap hγ) hγ hag (fun _ => min_le_right _ _) hinactive
  exact ⟨r, hr, hread, fun d => (hcap d).trans (by rw [min_assoc, min_self])⟩

/-- All permitted original caps, including bottom and top. The prescription
and ambient are arbitrary lawful inputs; every physical cap is retained. -/
theorem donor_lift (hN : 2 < X.req.N)
    {p : I.left.scheme.below (Finset.univ, 2) → ExtOrd}
    {q : (carrier I X T hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, 2) p)
    (hq : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ)
    (hag : ∀ d, min (q (donorAt I X T hA hB hC d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) r ∧
      (∀ d, r (donorAt I X T hA hB hC d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  by_cases hz : γ = ⊥
  · obtain ⟨r, hr, hread⟩ := GrowthPaddedSupply.donor_bottom_supply I X T hA hB hC hN hp
    exact ⟨r, hr, hread, fun _ => by simp only [hz, min_bot_right]⟩
  by_cases ha : ∃ d, I.left.scheme.grade d.1 = 2 ∧ γ < p d
  · exact GrowthPaddedDonorLift.active_donor_lift I X T hA hB hC hN hp hq hγ
      (bot_lt_iff_ne_bot.mpr hz) ha hag
  · exact donor_inactive I X T hA hB hC (by omega) hp hq hγ
      (fun d hd => le_of_not_gt (fun h => ha ⟨d, hd, h⟩)) hag

end
end VaughtConjecture.Knight.GrowthPaddedOriginalLifts

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.GrowthPaddedStepCharts
section _Consolidated_002

/-! # Actual serving charts on higher padded rows

Locality and availability select an installed native leaf from an arbitrary
lawful target-local ambient. Its chart reads every physical coordinate.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

/- Adapted from the corresponding LOW physical endgame; scalar admission
and source sections here are exclusively the growth producers. -/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedStepCharts
open Transform Value ExtOrd CappedDonor Growth CanonicalPairedInverse
open GrowthPaddedContract GrowthPaddedStepRows GrowthOrderedBase
open GrowthPaddedDecode (grid_fixed_below)
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  {I : WholeDonorBoundary.Input A B C R m (n + 1) J}
  {X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows}
  {T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I X T hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

/-- Locality and availability choose an actual installed native leaf. -/
theorem exists_chart
    {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q) :
    ∃ a : Catalogue X (k + 1), ∃ σ : ExtOrd → ExtOrd, ∃ M : ExtOrd,
      Witness (gTop (k + 1)) σ ∧
      (∀ d, (carrier P hnext).grade d.1 = k + 1 → q d ≤ M) ∧
      ∀ d, σ (source P hk hnext a d.1) = min (q d) M := by
  let a₀ := Growth.zeroMember X (k + 1) (by omega)
  obtain ⟨H⟩ := AmbientGradeCharts.exists_chart hq
    ⟨⟨(controller P hnext a₀).1, (controller P hnext a₀).2.symm ▸ GradedLe.refl _⟩,
      (controller P hnext a₀).2⟩
  let c : SourcePrefixLayer.Controller (carrier P hnext) (k + 1) := ⟨H.owner.1, H.index⟩
  let a := member P hk hnext c
  have ha : controller P hnext a = c :=
    (SeparatedSourceLayerCarrier.controllerEquiv P.carrier (Catalogue X (k + 1))
      (k + 1) (Nat.succ_pos k) hnext
      (P.separated I X T hA hB hC (by omega))).apply_symm_apply c
  refine ⟨a, H.shift, q H.owner, H.witness, H.dominates, ?_⟩
  intro d
  have hr := H.read_capped d d.2.2
  have he : (rows P hk hnext).E H.owner.1 (H.occurrence d d.2.2) =
      source P hk hnext a d.1 := by
    change (data P hk hnext).rows.E c.1 _ = (data P hk hnext).profile _ _
    rw [ScopedSourcePrefixLayer.Data.row_new _ c]
    rw [ha]
    rfl
  rwa [he] at hr

end
end VaughtConjecture.Knight.GrowthPaddedStepCharts

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.GrowthPaddedStepDonorRepair
section _Consolidated_003

/-! # Constructed higher donor owner-capped repair

The actual chart supplies lawful source-cut factorization. The pre-activation donor fibre
and supported decoder construct the replacement and every external-cap receipt.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

/- Adapted from LowOnlyPaddedStepPrivateRepair using growth admission. -/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedStepDonorRepair
open Transform Value ExtOrd CappedDonor Growth CanonicalPairedInverse
open GrowthPaddedContract GrowthPaddedStepRows GrowthOrderedBase
open GrowthPaddedStepDecode GrowthPaddedStepCharts SharpWitnessComposition
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  {I : WholeDonorBoundary.Input A B C R m (n + 1) J}
  {X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows}
  {T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I X T hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

theorem donor_grade (d : I.left.scheme.below (Finset.univ, k + 1)) :
    (carrier P hnext).grade (donorAt P hnext d).1 =
      I.left.scheme.grade d.1 := by
  exact (congrArg Prod.snd (original_index P hnext
    (I.leftFace.map d.1))).trans (congrArg Prod.snd (I.leftFace.index d.1))

/-- A supplied original owner identifies the actual donor lower domain.
The final lifting theorem chooses a maximal such owner from the prescription. -/
theorem owner_capped (hN : k + 1 < X.req.N)
    (c : I.left.scheme.below (Finset.univ, k + 1))
    (hc : I.left.scheme.cell c.1 = (Finset.univ, k + 1)) (hg : I.left.scheme.grade c.1 = (k + 1))
    {p : I.left.scheme.below (Finset.univ, k + 1) → ExtOrd}
    {q : (carrier P hnext).below (A, (k + 1)) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, k + 1) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, (k + 1)) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ) (hpos : ⊥ < γ) (hactive : γ < p c)
    (hag : ∀ d, min (q (donorAt P hnext d)) γ = min (p d) γ) :
    ∃ u, RespectsSemanticsBelow (rows P hk hnext) (A, (k + 1)) u ∧
      (∀ d, u (donorAt P hnext d) = min (p d) (p c)) ∧
      (∀ d, min (u d) γ = min (q d) γ) ∧ (∀ d, u d ≤ p c) := by
  classical
  obtain ⟨a, σ, H, hσ, hmax, hread⟩ := GrowthPaddedStepCharts.exists_chart P hk hnext hq
  have hreach : γ ≤ H := by
    have he := hag c
    rw [min_eq_right hactive.le] at he
    exact (he.ge.trans (min_le_left _ _)).trans
      (hmax _ ((donor_grade P hnext c).trans hg))
  have hchart (d) : min (σ (source P hk hnext a d.1)) γ = min (q d) γ := by
    rw [hread, min_assoc, min_eq_right hreach]
  obtain ⟨S, hS, he⟩ := a.property.2
  have hcanon : S.profile ∈
      CanonicalPairedProfiles.inventory (Field I.right.scheme I.left.scheme) (k + 1) :=
    he.symm ▸ a.property.1
  have ha : (⟨S.profile, hcanon, S, hS, rfl⟩ : Catalogue X (k + 1)) = a := Subtype.ext he
  have hdonor (d : I.left.scheme.below (Finset.univ, k + 1)) :
      source P hk hnext a (donorAt P hnext d).1 = S.donorValues d.1 := by
    change source P hk hnext a
      (original P hnext (I.leftFace.map d.1)) = _
    rw [source_original]
    change a.val (GrowthOrderedBase.field I (I.leftFace.map d.1)) = S.donorValues d.1
    rw [← he]
    exact GrowthOrderedBase.field_donor I S d.1
  let toEff := CellScheme.below.mono (D := I.left.scheme)
    (show GradedLe (I.left.scheme.cell c.1) (Finset.univ, k + 1) from by
      rw [hc]; exact GradedLe.refl _)
  let fromEff := CellScheme.below.mono (D := I.left.scheme)
    (show GradedLe (Finset.univ, k + 1) (I.left.scheme.cell c.1) from by
      rw [hc]; exact GradedLe.refl _)
  let s := (fun d : I.left.scheme.below (Finset.univ, k + 1) =>
    S.donorValues d.1) ∘ toEff
  let p' := p ∘ toEff
  have hs' : RespectsSemanticsBelow I.left.rows (I.left.scheme.cell c.1) s :=
    hS.donor_lawful.mono _
  have hp' : RespectsSemanticsBelow I.left.rows (I.left.scheme.cell c.1) p' := hp.mono _
  obtain ⟨δ, hδ, hδpos, _, _, ⟨fac⟩⟩ := PrivateRowFactorization.exists_factorization c.1
    (Fintype.card (Field I.right.scheme I.left.scheme)) hs' hp'
    (fun d => by
      rw [hg]
      exact CanonicalPairedProfiles.inventory_coded _ _ hcanon (.inr d.1))
    (fun d => by
      rw [hg]
      exact CanonicalPairedProfiles.inventory_short _ _ hcanon (.inr d.1))
    (by simpa only [hg] using hσ) (by simpa only [hg] using hγ) hpos hactive (fun d => by
      change min (σ (S.donorValues (toEff d).1)) γ = min (p (toEff d)) γ
      rw [← hdonor (toEff d)]
      exact (hchart _).trans (hag _))
  rw [hg] at hδ
  rcases Finset.mem_insert.mp hδ with hz | hd
  · exact False.elim (not_lt_of_ge (le_of_eq hz) hδpos)
  obtain ⟨b, hb, hbδ⟩ := Finset.mem_image.mp hd
  change CanonicalPairedInverse.grid (k + 1) b = δ at hbδ
  subst δ
  have hb' : b ≤ 2 * Fintype.card (Field I.right.scheme I.left.scheme) + 1 := by
    have := Finset.mem_range.mp hb
    omega
  let v := fac.source ∘ fromEff
  have hv : RespectsSemanticsBelow I.left.rows (Finset.univ, k + 1) v := fac.lawful.mono _
  obtain ⟨w, hw, hwread, hwcap⟩ := donor_source_repair P hk hnext hN hS hcanon hb' hv
    (fun d => fac.prefix_eq (fromEff d))
  have hcap (d) : min (fac.outgoing (w d)) γ = min (q d) γ := by
    have hpre := hwcap d
    rw [ha] at hpre
    have hs : Short (I.left.scheme.grade c.1) (source P hk hnext a d.1) := by
      simpa only [hg] using source_short P hk hnext a d.1
    exact (AmbientGradeCharts.map_cap_agreement fac.witness.mono hpre fac.reaches).trans
      ((fac.caps _ hs).trans (hchart d))
  have hν : Witness (gTop (k + 1)) fac.outgoing := by simpa only [hg] using fac.witness
  refine ⟨fun d => fac.outgoing (w d),
    map_respects_of_positive_cap_agreement hw hq (fun d => d.2.2)
      (boundedMap_of_witness hν) (ne_of_gt hpos) hcap, ?_, hcap, fun _ => fac.bounded _⟩
  intro d
  exact (congrArg fac.outgoing (hwread d)).trans (fac.readback (fromEff d))

end
end VaughtConjecture.Knight.GrowthPaddedStepDonorRepair

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.GrowthPaddedStepDonorLift
section _Consolidated_004

/-! # Active positive-cap donor lifting on the unchanged padded successor

Literal restoration uses the previously proved original-face lift.
The concrete grade-three endpoint discharges the lower input using the
checked all-cap grade-two theorem. No output bountifulness is assumed.
Adapted from `LowOnlyPaddedPrivateLift`; the predecessor lift and source fibre
are growth theorems, not LOW-family substitutions.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedStepDonorLift
open Transform Value ExtOrd CappedDonor Growth
open GrowthPaddedContract GrowthPaddedStepRows GrowthPaddedStepDecode
open GrowthPaddedStepDonorRepair
open GradeTailRestoration AmalgamationPlan
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  {I : WholeDonorBoundary.Input A B C R m (n + 1) J}
  {X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows}
  {T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I X T hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

/-- The previous donor face, on the actual predecessor. -/
def previousDonorAt (d : I.left.scheme.below (Finset.univ, k)) :
    P.carrier.below (A, k) :=
  ⟨P.baseMap (RelativeLadderLayer.old I.boundary (by omega) (I.leftFace.map d.1)), by
    rw [P.base_index, RelativeLadderLayer.old_index]
    exact ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _),
      (congrArg Prod.snd (I.leftFace.index d.1)).le.trans d.2.2⟩⟩

/-- Only the predecessor's original-donor lift is needed for restoration. -/
def DonorLowerLift : Prop :=
  ∀ (p : I.left.scheme.below (Finset.univ, k) → ExtOrd)
    (q : P.carrier.below (A, k) → ExtOrd) (γ : ExtOrd),
    RespectsSemanticsBelow I.left.rows (Finset.univ, k) p →
    RespectsSemanticsBelow P.rows (A, k) q → SelfVis k γ →
    (∀ d, min (q (previousDonorAt P d)) γ = min (p d) γ) →
    ∃ r, RespectsSemanticsBelow P.rows (A, k) r ∧
      (∀ d, r (previousDonorAt P d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ

def lowerEquiv : P.carrier.below (A, k) ≃ (carrier P hnext).below (A, k) :=
  HighLayerBountiful.equiv P.carrier (Catalogue X (k + 1))
    (k + 1) (Nat.succ_pos k) hnext (A, k) (fun h => by have := h.2; omega)

theorem lower_respects_iff (p : P.carrier.below (A, k) → ExtOrd) :
    RespectsSemanticsBelow P.rows (A, k) p ↔
      RespectsSemanticsBelow (rows P hk hnext) (A, k)
        (p ∘ (lowerEquiv P hnext).symm) := by
  apply respects_iff_of_equiv (lowerEquiv P hnext)
    (fun d => (congrArg Prod.snd (HighLayerBountiful.equiv_cell _ _ _ _ _ _ _ d)).symm)
    (fun d e => ?_) (fun b d _ => ?_) p
  · simp only [CellScheme.scope, lowerEquiv, HighLayerBountiful.equiv_cell]
  · exact (inherited_row P hk hnext b.1 d).symm

/-- Restore the entire donor lower vector using the actual predecessor.
Every lower auxiliary retains its owner cap; every upper locality target stays
unchanged. This is a proved restoration, not an input to the final endpoint. -/
theorem restore (hprev : DonorLowerLift P)
    {p : I.left.scheme.below (Finset.univ, k + 1) → ExtOrd}
    {u : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, k + 1) p)
    (hu : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) u)
    {M : ExtOrd} (hM : SelfVis (k + 1) M)
    (hread : ∀ d, u (donorAt P hnext d) = min (p d) M)
    (hbound : ∀ d, u d ≤ M)
    (hmax : ∀ d, I.left.scheme.grade d.1 = k + 1 → p d ≤ M) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) r ∧
      (∀ d, r (donorAt P hnext d) = p d) ∧
      ∀ d, min (r d) M = min (u d) M := by
  let e := lowerEquiv P hnext
  let inc := CellScheme.below.mono (D := I.left.scheme)
    (show GradedLe (Finset.univ, k) (Finset.univ, k + 1) from
      ⟨Finset.Subset.refl _, by omega⟩)
  let u₁ := fun d => u (lowerIncl (by omega : k ≤ k + 1) (e d))
  have hu₁ : RespectsSemanticsBelow P.rows (A, k) u₁ := by
    apply (lower_respects_iff P hk hnext u₁).mpr
    have h := hu.mono (show GradedLe (A, k) (A, k + 1) from
      ⟨Finset.Subset.refl _, by omega⟩)
    simpa only [u₁, e, Function.comp_def, Equiv.apply_symm_apply,
      lowerIncl, CellScheme.below.mono] using h
  have hid (d : I.left.scheme.below (Finset.univ, k)) :
      lowerIncl (by omega : k ≤ k + 1)
        (e (previousDonorAt P d)) =
      donorAt P hnext (inc d) := rfl
  obtain ⟨v, hv, hvread, hvcap⟩ := hprev _ _ M
    (hp.mono (show GradedLe (Finset.univ, k) (Finset.univ, k + 1) from
      ⟨Finset.Subset.refl _, by omega⟩)) hu₁
    (hM.mono (by omega : k ≤ k + 1)) (fun d => by
      change min (u (lowerIncl _ (e _))) M = min (p (inc d)) M
      rw [hid, hread, min_assoc, min_self])
  let v₁ := v ∘ e.symm
  have hv₁ : RespectsSemanticsBelow (rows P hk hnext) (A, k) v₁ :=
    (lower_respects_iff P hk hnext v).mp hv
  have hag (d) : min (v₁ d) M = min (u (lowerIncl (by omega : k ≤ k + 1) d)) M := by
    simpa only [u₁, v₁, Function.comp_apply, Equiv.apply_symm_apply] using hvcap (e.symm d)
  refine ⟨splice u v₁, splice_respects (by omega : k ≤ k + 1) hu hv₁
    (fun d _ => hbound d) hag, ?_, splice_cap (by omega : k ≤ k + 1) hag⟩
  intro d
  by_cases hd : I.left.scheme.grade d.1 ≤ k
  · have hd' : (carrier P hnext).grade
        (donorAt P hnext d).1 ≤ k :=
      (donor_grade P hnext d).le.trans hd
    rw [splice_low u v₁ _ hd']
    let d₁ : I.left.scheme.below (Finset.univ, k) :=
      ⟨d.1, Finset.subset_univ _, hd⟩
    have he : (⟨(donorAt P hnext d).1,
        (donorAt P hnext d).2.1, hd'⟩ :
        (carrier P hnext).below (A, k)) =
        e (previousDonorAt P d₁) := rfl
    change v (e.symm _) = p d
    rw [he, Equiv.symm_apply_apply]
    exact hvread d₁
  · rw [splice_high u v₁ _ (by simpa only [donor_grade] using hd), hread]
    apply min_eq_left
    apply hmax d
    have : I.left.scheme.grade d.1 ≤ k + 1 := d.2.2
    omega

/-- Arbitrary lawful donor prescription and target-local ambient, with an
active prescribed current-grade value. The maximal owner, chart, source-cut
prescription, admitted repair, and lower restoration are all constructed.
Every physical auxiliary has its own original-cap receipt, including unused
rungs and the long tips. Literal top is not excluded. -/
theorem active_donor_lift (hN : k + 1 < X.req.N) (hprev : DonorLowerLift P)
    {p : I.left.scheme.below (Finset.univ, k + 1) → ExtOrd}
    {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, k + 1) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ) (hpos : ⊥ < γ)
    (hactive : ∃ d, I.left.scheme.grade d.1 = k + 1 ∧ γ < p d)
    (hag : ∀ d, min (q (donorAt P hnext d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) r ∧
      (∀ d, r (donorAt P hnext d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨d, hd, hpd⟩ := hactive
  have hn : k + 1 ≤ n + 1 := by simpa only [hd] using gradeC_le d.1
  obtain ⟨c₀, hc₀⟩ := I.left.complete (Finset.univ, k + 1)
    (Plan.mem_gradedPlan.mpr ⟨I.left.scheme.isPlan.domain_mem, by omega,
      by simpa only [Finset.card_univ, Fintype.card_fin] using hn⟩)
  obtain ⟨c, hc, hmax⟩ := AmbientGradeCharts.exists_maximizer hp
    ⟨⟨c₀, by rw [hc₀]; exact GradedLe.refl _⟩,
      hc₀⟩
  have hg : I.left.scheme.grade c.1 = k + 1 := congrArg Prod.snd hc
  have hci : I.left.scheme.cell c.1 = (Finset.univ, k + 1) := hc
  have hpc : γ < p c := hpd.trans_le (hmax d hd)
  obtain ⟨u, hu, hread, hcap, hbound⟩ :=
    owner_capped P hk hnext hN c hci hg hp hq hγ hpos hpc hag
  have hM : SelfVis (k + 1) (p c) := by simpa only [hg] using (hp.orderly c).symm
  obtain ⟨r, hr, hrr, hrc⟩ := restore P hk hnext hprev hp hu hM hread hbound hmax
  exact ⟨r, hr, hrr, fun e => (cap_below (hrc e) hpc.le).trans (hcap e)⟩

variable (I X T hA hB hC)

/-- The actual grade-two lift initializes higher literal restoration. -/
theorem initial_donor (hN : 2 < X.req.N) : DonorLowerLift (initial I X T hA hB hC) := by
  intro p q γ hp hq hγ hag
  exact GrowthPaddedOriginalLifts.donor_lift I X T hA hB hC hN hp hq hγ hag

/-- First higher active lift, on integration's actual grade-three output.
There is no supplied predecessor lift, source-cut prescription, alignment,
admitted replacement, decoder, or decoded-lawfulness premise. -/
theorem grade_three (hN : 3 < X.req.N) (ht : 3 ≤ A.card)
    {p : I.left.scheme.below (Finset.univ, 3) → ExtOrd}
    {q : (GrowthPaddedIteration.gradeThree I X T hA hB hC ht).carrier.below (A, 3) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, 3) p)
    (hq : RespectsSemanticsBelow
      (GrowthPaddedIteration.gradeThree I X T hA hB hC ht).rows (A, 3) q)
    {γ : ExtOrd} (hγ : SelfVis 3 γ) (hpos : ⊥ < γ)
    (hactive : ∃ d, I.left.scheme.grade d.1 = 3 ∧ γ < p d)
    (hag : ∀ d, min (q (donorAt (initial I X T hA hB hC) ht d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow
        (GrowthPaddedIteration.gradeThree I X T hA hB hC ht).rows (A, 3) r ∧
      (∀ d, r (donorAt (initial I X T hA hB hC) ht d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ :=
  active_donor_lift (initial I X T hA hB hC) (by decide) ht hN
    (initial_donor I X T hA hB hC (by omega)) hp hq hγ hpos hactive hag

end
end VaughtConjecture.Knight.GrowthPaddedStepDonorLift

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.GrowthPaddedStepPrivateRepair
section _Consolidated_005

/-! # Constructed higher private owner-capped repair

The actual chart supplies lawful source-cut factorization. The private fibre
and supported decoder construct the replacement and every external-cap receipt.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

/- Adapted from LowOnlyPaddedStepPrivateRepair using growth admission. -/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedStepPrivateRepair
open Transform Value ExtOrd CappedDonor Growth CanonicalPairedInverse
open GrowthPaddedContract GrowthPaddedStepRows GrowthOrderedBase
open GrowthPaddedStepDecode GrowthPaddedStepCharts SharpWitnessComposition
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  {I : WholeDonorBoundary.Input A B C R m (n + 1) J}
  {X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows}
  {T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I X T hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

theorem private_grade (d : I.right.scheme.below (Finset.univ, k + 1)) :
    (carrier P hnext).grade (privateAt P hnext d).1 =
      I.right.scheme.grade d.1 := by
  exact (congrArg Prod.snd (original_index P hnext
    (I.rightFace.map d.1))).trans (congrArg Prod.snd (I.rightFace.index d.1))

/-- A supplied original owner identifies the actual private lower domain.
The final lifting theorem chooses a maximal such owner from the prescription. -/
theorem owner_capped
    (c : I.right.scheme.below (Finset.univ, k + 1))
    (hc : I.right.scheme.cell c.1 = (Finset.univ, k + 1)) (hg : I.right.scheme.grade c.1 = (k + 1))
    {p : I.right.scheme.below (Finset.univ, k + 1) → ExtOrd}
    {q : (carrier P hnext).below (A, (k + 1)) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, k + 1) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, (k + 1)) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ) (hpos : ⊥ < γ) (hactive : γ < p c)
    (hag : ∀ d, min (q (privateAt P hnext d)) γ = min (p d) γ) :
    ∃ u, RespectsSemanticsBelow (rows P hk hnext) (A, (k + 1)) u ∧
      (∀ d, u (privateAt P hnext d) = min (p d) (p c)) ∧
      (∀ d, min (u d) γ = min (q d) γ) ∧ (∀ d, u d ≤ p c) := by
  classical
  obtain ⟨a, σ, H, hσ, hmax, hread⟩ := GrowthPaddedStepCharts.exists_chart P hk hnext hq
  have hreach : γ ≤ H := by
    have he := hag c
    rw [min_eq_right hactive.le] at he
    exact (he.ge.trans (min_le_left _ _)).trans
      (hmax _ ((private_grade P hnext c).trans hg))
  have hchart (d) : min (σ (source P hk hnext a d.1)) γ = min (q d) γ := by
    rw [hread, min_assoc, min_eq_right hreach]
  obtain ⟨S, hS, he⟩ := a.property.2
  have hcanon : S.profile ∈
      CanonicalPairedProfiles.inventory (Field I.right.scheme I.left.scheme) (k + 1) :=
    he.symm ▸ a.property.1
  have ha : (⟨S.profile, hcanon, S, hS, rfl⟩ : Catalogue X (k + 1)) = a := Subtype.ext he
  have hprivate (d : I.right.scheme.below (Finset.univ, k + 1)) :
      source P hk hnext a (privateAt P hnext d).1 = S.privateValues d.1 := by
    change source P hk hnext a
      (original P hnext (I.rightFace.map d.1)) = _
    rw [source_original]
    change a.val (GrowthOrderedBase.field I (I.rightFace.map d.1)) = S.privateValues d.1
    rw [← he]
    exact GrowthOrderedBase.field_private I X T hS d.1
  let toEff := CellScheme.below.mono (D := I.right.scheme)
    (show GradedLe (I.right.scheme.cell c.1) (Finset.univ, k + 1) from by
      rw [hc]; exact GradedLe.refl _)
  let fromEff := CellScheme.below.mono (D := I.right.scheme)
    (show GradedLe (Finset.univ, k + 1) (I.right.scheme.cell c.1) from by
      rw [hc]; exact GradedLe.refl _)
  let s := (fun d : I.right.scheme.below (Finset.univ, k + 1) =>
    S.privateValues d.1) ∘ toEff
  let p' := p ∘ toEff
  have hs' : RespectsSemanticsBelow I.right.rows (I.right.scheme.cell c.1) s :=
    hS.private_lawful.mono _
  have hp' : RespectsSemanticsBelow I.right.rows (I.right.scheme.cell c.1) p' := hp.mono _
  obtain ⟨δ, hδ, hδpos, _, _, ⟨fac⟩⟩ := PrivateRowFactorization.exists_factorization c.1
    (Fintype.card (Field I.right.scheme I.left.scheme)) hs' hp'
    (fun d => by
      rw [hg]
      exact CanonicalPairedProfiles.inventory_coded _ _ hcanon (.inl d.1))
    (fun d => by
      rw [hg]
      exact CanonicalPairedProfiles.inventory_short _ _ hcanon (.inl d.1))
    (by simpa only [hg] using hσ) (by simpa only [hg] using hγ) hpos hactive (fun d => by
      change min (σ (S.privateValues (toEff d).1)) γ = min (p (toEff d)) γ
      rw [← hprivate (toEff d)]
      exact (hchart _).trans (hag _))
  rw [hg] at hδ
  rcases Finset.mem_insert.mp hδ with hz | hd
  · exact False.elim (not_lt_of_ge (le_of_eq hz) hδpos)
  obtain ⟨b, hb, hbδ⟩ := Finset.mem_image.mp hd
  change CanonicalPairedInverse.grid (k + 1) b = δ at hbδ
  subst δ
  have hb' : b ≤ 2 * Fintype.card (Field I.right.scheme I.left.scheme) + 1 := by
    have := Finset.mem_range.mp hb
    omega
  let v := fac.source ∘ fromEff
  have hv : RespectsSemanticsBelow I.right.rows (Finset.univ, k + 1) v := fac.lawful.mono _
  obtain ⟨w, hw, hwread, hwcap⟩ := private_source_repair P hk hnext hS hcanon hb' hv
    (fun d => fac.prefix_eq (fromEff d))
  have hcap (d) : min (fac.outgoing (w d)) γ = min (q d) γ := by
    have hpre := hwcap d
    rw [ha] at hpre
    have hs : Short (I.right.scheme.grade c.1) (source P hk hnext a d.1) := by
      simpa only [hg] using source_short P hk hnext a d.1
    exact (AmbientGradeCharts.map_cap_agreement fac.witness.mono hpre fac.reaches).trans
      ((fac.caps _ hs).trans (hchart d))
  have hν : Witness (gTop (k + 1)) fac.outgoing := by simpa only [hg] using fac.witness
  refine ⟨fun d => fac.outgoing (w d),
    map_respects_of_positive_cap_agreement hw hq (fun d => d.2.2)
      (boundedMap_of_witness hν) (ne_of_gt hpos) hcap, ?_, hcap, fun _ => fac.bounded _⟩
  intro d
  exact (congrArg fac.outgoing (hwread d)).trans (fac.readback (fromEff d))

end
end VaughtConjecture.Knight.GrowthPaddedStepPrivateRepair

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.GrowthPaddedStepPrivateLift
section _Consolidated_006

/-! # Active positive-cap private lifting on the unchanged padded successor

Literal restoration uses the previously proved original-face lift.
The concrete grade-three endpoint discharges the lower input using the
checked all-cap grade-two theorem. No output bountifulness is assumed.
Adapted from `LowOnlyPaddedPrivateLift`; the predecessor lift and source fibre
are growth theorems, not LOW-family substitutions.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedStepPrivateLift
open Transform Value ExtOrd CappedDonor Growth
open GrowthPaddedContract GrowthPaddedStepRows GrowthPaddedStepDecode
open GrowthPaddedStepPrivateRepair
open GradeTailRestoration AmalgamationPlan
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  {I : WholeDonorBoundary.Input A B C R m (n + 1) J}
  {X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows}
  {T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I X T hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

/-- The previous private face, on the actual predecessor. -/
def previousPrivateAt (d : I.right.scheme.below (Finset.univ, k)) :
    P.carrier.below (A, k) :=
  ⟨P.baseMap (RelativeLadderLayer.old I.boundary (by omega) (I.rightFace.map d.1)), by
    rw [P.base_index, RelativeLadderLayer.old_index]
    exact ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _),
      (congrArg Prod.snd (I.rightFace.index d.1)).le.trans d.2.2⟩⟩

/-- Only the predecessor's original-private lift is needed for restoration. -/
def PrivateLowerLift : Prop :=
  ∀ (p : I.right.scheme.below (Finset.univ, k) → ExtOrd)
    (q : P.carrier.below (A, k) → ExtOrd) (γ : ExtOrd),
    RespectsSemanticsBelow I.right.rows (Finset.univ, k) p →
    RespectsSemanticsBelow P.rows (A, k) q → SelfVis k γ →
    (∀ d, min (q (previousPrivateAt P d)) γ = min (p d) γ) →
    ∃ r, RespectsSemanticsBelow P.rows (A, k) r ∧
      (∀ d, r (previousPrivateAt P d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ

def lowerEquiv : P.carrier.below (A, k) ≃ (carrier P hnext).below (A, k) :=
  HighLayerBountiful.equiv P.carrier (Catalogue X (k + 1))
    (k + 1) (Nat.succ_pos k) hnext (A, k) (fun h => by have := h.2; omega)

theorem lower_respects_iff (p : P.carrier.below (A, k) → ExtOrd) :
    RespectsSemanticsBelow P.rows (A, k) p ↔
      RespectsSemanticsBelow (rows P hk hnext) (A, k)
        (p ∘ (lowerEquiv P hnext).symm) := by
  apply respects_iff_of_equiv (lowerEquiv P hnext)
    (fun d => (congrArg Prod.snd (HighLayerBountiful.equiv_cell _ _ _ _ _ _ _ d)).symm)
    (fun d e => ?_) (fun b d _ => ?_) p
  · simp only [CellScheme.scope, lowerEquiv, HighLayerBountiful.equiv_cell]
  · exact (inherited_row P hk hnext b.1 d).symm

/-- Restore the entire private lower vector using the actual predecessor.
Every lower auxiliary retains its owner cap; every upper locality target stays
unchanged. This is a proved restoration, not an input to the final endpoint. -/
theorem restore (hprev : PrivateLowerLift P)
    {p : I.right.scheme.below (Finset.univ, k + 1) → ExtOrd}
    {u : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, k + 1) p)
    (hu : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) u)
    {M : ExtOrd} (hM : SelfVis (k + 1) M)
    (hread : ∀ d, u (privateAt P hnext d) = min (p d) M)
    (hbound : ∀ d, u d ≤ M)
    (hmax : ∀ d, I.right.scheme.grade d.1 = k + 1 → p d ≤ M) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) r ∧
      (∀ d, r (privateAt P hnext d) = p d) ∧
      ∀ d, min (r d) M = min (u d) M := by
  let e := lowerEquiv P hnext
  let inc := CellScheme.below.mono (D := I.right.scheme)
    (show GradedLe (Finset.univ, k) (Finset.univ, k + 1) from
      ⟨Finset.Subset.refl _, by omega⟩)
  let u₁ := fun d => u (lowerIncl (by omega : k ≤ k + 1) (e d))
  have hu₁ : RespectsSemanticsBelow P.rows (A, k) u₁ := by
    apply (lower_respects_iff P hk hnext u₁).mpr
    have h := hu.mono (show GradedLe (A, k) (A, k + 1) from
      ⟨Finset.Subset.refl _, by omega⟩)
    simpa only [u₁, e, Function.comp_def, Equiv.apply_symm_apply,
      lowerIncl, CellScheme.below.mono] using h
  have hid (d : I.right.scheme.below (Finset.univ, k)) :
      lowerIncl (by omega : k ≤ k + 1)
        (e (previousPrivateAt P d)) =
      privateAt P hnext (inc d) := rfl
  obtain ⟨v, hv, hvread, hvcap⟩ := hprev _ _ M
    (hp.mono (show GradedLe (Finset.univ, k) (Finset.univ, k + 1) from
      ⟨Finset.Subset.refl _, by omega⟩)) hu₁
    (hM.mono (by omega : k ≤ k + 1)) (fun d => by
      change min (u (lowerIncl _ (e _))) M = min (p (inc d)) M
      rw [hid, hread, min_assoc, min_self])
  let v₁ := v ∘ e.symm
  have hv₁ : RespectsSemanticsBelow (rows P hk hnext) (A, k) v₁ :=
    (lower_respects_iff P hk hnext v).mp hv
  have hag (d) : min (v₁ d) M = min (u (lowerIncl (by omega : k ≤ k + 1) d)) M := by
    simpa only [u₁, v₁, Function.comp_apply, Equiv.apply_symm_apply] using hvcap (e.symm d)
  refine ⟨splice u v₁, splice_respects (by omega : k ≤ k + 1) hu hv₁
    (fun d _ => hbound d) hag, ?_, splice_cap (by omega : k ≤ k + 1) hag⟩
  intro d
  by_cases hd : I.right.scheme.grade d.1 ≤ k
  · have hd' : (carrier P hnext).grade
        (privateAt P hnext d).1 ≤ k :=
      (private_grade P hnext d).le.trans hd
    rw [splice_low u v₁ _ hd']
    let d₁ : I.right.scheme.below (Finset.univ, k) :=
      ⟨d.1, Finset.subset_univ _, hd⟩
    have he : (⟨(privateAt P hnext d).1,
        (privateAt P hnext d).2.1, hd'⟩ :
        (carrier P hnext).below (A, k)) =
        e (previousPrivateAt P d₁) := rfl
    change v (e.symm _) = p d
    rw [he, Equiv.symm_apply_apply]
    exact hvread d₁
  · rw [splice_high u v₁ _ (by simpa only [private_grade] using hd), hread]
    apply min_eq_left
    apply hmax d
    have : I.right.scheme.grade d.1 ≤ k + 1 := d.2.2
    omega

/-- Arbitrary lawful private prescription and target-local ambient, with an
active prescribed current-grade value. The maximal owner, chart, source-cut
prescription, admitted repair, and lower restoration are all constructed.
Every physical auxiliary has its own original-cap receipt, including unused
rungs and the long tips. Literal top is not excluded. -/
theorem active_private_lift (hprev : PrivateLowerLift P)
    {p : I.right.scheme.below (Finset.univ, k + 1) → ExtOrd}
    {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, k + 1) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ) (hpos : ⊥ < γ)
    (hactive : ∃ d, I.right.scheme.grade d.1 = k + 1 ∧ γ < p d)
    (hag : ∀ d, min (q (privateAt P hnext d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) r ∧
      (∀ d, r (privateAt P hnext d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨d, hd, hpd⟩ := hactive
  have hn : k + 1 ≤ J := by simpa only [hd] using gradeC_le d.1
  obtain ⟨c₀, hc₀⟩ := I.right.complete (Finset.univ, k + 1)
    (Plan.mem_gradedPlan.mpr ⟨I.right.scheme.isPlan.domain_mem, by omega,
      by simpa only [Finset.card_univ, Fintype.card_fin] using hn⟩)
  obtain ⟨c, hc, hmax⟩ := AmbientGradeCharts.exists_maximizer hp
    ⟨⟨c₀, by rw [hc₀]; exact GradedLe.refl _⟩,
      hc₀⟩
  have hg : I.right.scheme.grade c.1 = k + 1 := congrArg Prod.snd hc
  have hci : I.right.scheme.cell c.1 = (Finset.univ, k + 1) := hc
  have hpc : γ < p c := hpd.trans_le (hmax d hd)
  obtain ⟨u, hu, hread, hcap, hbound⟩ :=
    owner_capped P hk hnext c hci hg hp hq hγ hpos hpc hag
  have hM : SelfVis (k + 1) (p c) := by simpa only [hg] using (hp.orderly c).symm
  obtain ⟨r, hr, hrr, hrc⟩ := restore P hk hnext hprev hp hu hM hread hbound hmax
  exact ⟨r, hr, hrr, fun e => (cap_below (hrc e) hpc.le).trans (hcap e)⟩

variable (I X T hA hB hC)

/-- The actual grade-two lift initializes higher literal restoration. -/
theorem initial_private : PrivateLowerLift (initial I X T hA hB hC) := by
  intro p q γ hp hq hγ hag
  exact GrowthPaddedOriginalLifts.private_lift I X T hA hB hC hp hq hγ hag

/-- First higher active lift, on integration's actual grade-three output.
There is no supplied predecessor lift, source-cut prescription, alignment,
admitted replacement, decoder, or decoded-lawfulness premise. -/
theorem grade_three (ht : 3 ≤ A.card)
    {p : I.right.scheme.below (Finset.univ, 3) → ExtOrd}
    {q : (GrowthPaddedIteration.gradeThree I X T hA hB hC ht).carrier.below (A, 3) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, 3) p)
    (hq : RespectsSemanticsBelow
      (GrowthPaddedIteration.gradeThree I X T hA hB hC ht).rows (A, 3) q)
    {γ : ExtOrd} (hγ : SelfVis 3 γ) (hpos : ⊥ < γ)
    (hactive : ∃ d, I.right.scheme.grade d.1 = 3 ∧ γ < p d)
    (hag : ∀ d, min (q (privateAt (initial I X T hA hB hC) ht d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow
        (GrowthPaddedIteration.gradeThree I X T hA hB hC ht).rows (A, 3) r ∧
      (∀ d, r (privateAt (initial I X T hA hB hC) ht d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ :=
  active_private_lift (initial I X T hA hB hC) (by decide) ht
    (initial_private I X T hA hB hC) hp hq hγ hpos hactive hag

end
end VaughtConjecture.Knight.GrowthPaddedStepPrivateLift

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.GrowthPaddedStepSupply
section _Consolidated_007

/-! # Literal-top section supply on the recursive padded growth rows

Terminal insertion supplies finite bottom reflection on the complete field
vector. The exact padded-base table then transports long-row lawfulness;
higher full-scope rows use short-row composition. No positive external cap,
predecessor lift or bountifulness of the new output is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

/- The owner-by-owner argument adapts LowOnlyPaddedStepSupply; all scalar
admission, terminal insertion, and boundary lawfulness are growth results. -/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedStepSupply
open Transform Value ExtOrd CappedDonor Growth GrowthOrderedBase
open GrowthPaddedContract GrowthPaddedStepRows GrowthPaddedStepDecode
open GrowthPaddedStepRendering SharpWitnessComposition GrowthHigherSources
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  {I : WholeDonorBoundary.Input A B C R m (n + 1) J}
  {X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows}
  {T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I X T hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

def birth (a : Catalogue X (k + 1)) : Catalogue X 1 :=
  P.birth (Nat.le_succ k) (state X a) (state_admitted X a) (state_proper X a)

theorem birth_ranks (a : Catalogue X (k + 1)) (d : Field I.right.scheme I.left.scheme) :
    RelativeLadderLayer.ranks (fields X 1) (birth P a) d =
      LadderScalarRendering.fieldRank (fields X (k + 1) a) d := by
  rw [birth, P.birth_ranks, state_profile]

theorem source_base (a : Catalogue X (k + 1)) (d : Cell (base I X T hA hB hC)) :
    source P hk hnext a (baseMap P hnext d) =
      RelativeLadderLayer.renderWith I.boundary (by omega : 0 < A.card)
        (field I) (fields X 1) (birth P a) (fields X (k + 1) a) (ceiling P) d := by
  rw [baseMap, source_old]
  have he := P.render_base (Nat.le_succ k) (state X a) (state_admitted X a)
    (state_proper X a) (G := grid P) (H := ceiling P)
    (fun _ hz => (PairedSlotComparison.sourceGrid_visible hz).mono (Nat.le_succ k))
    ((PairedSlotComparison.sourceGrid_visible
      (PairedSlotComparison.sourceGrid_endpoint le_rfl)).mono (Nat.le_succ k))
    (fun f => by rw [state_profile]; exact anchor_bound X a f) d
  simpa only [selected, birth, state_profile] using he

theorem decoded_base (a : Catalogue X (k + 1)) {δ : ExtOrd → ExtOrd}
    (hδ : Witness (gTop (k + 1)) δ)
    (hreflect : ∀ f, δ (a.val f) = ⊥ → a.val f = ⊥)
    (horiginal : RespectsSemanticsBelow I.rows (A, k + 1)
      (fun d => δ (a.val (field I d.1)))) :
    RespectsSemanticsBelow (baseRows I X T hA hB hC) (A, k + 1)
      (fun d => δ (source P hk hnext a (baseMap P hnext d.1))) := by
  simp only [source_base]
  by_cases hz : δ (ceiling P) = ⊥
  · have he (d : Cell (base I X T hA hB hC)) :
        δ (RelativeLadderLayer.renderWith I.boundary (by omega) (field I) (fields X 1)
          (birth P a) (fields X (k + 1) a) (ceiling P) d) = ⊥ := by
      rw [← source_base P hk hnext a d]
      exact le_bot_iff.mp ((hδ.mono (source_bound P hk hnext a _)).trans_eq hz)
    simp only [he]
    exact ⟨fun _ => (selfVis_bot _).symm, fun c => by
      simpa only [min_self] using TransformsTo.to_bot ((baseRows I X T hA hB hC).E c.1),
      fun _ c _ _ => ⟨c, rfl, le_rfl⟩⟩
  · let f := fun i => δ (LadderScalarRendering.level
      (LadderScalarRendering.values (fields X (k + 1) a)) (ceiling P) i)
    apply RelativeLadderLayer.image_respects I.boundary I.rows (by omega : 0 < A.card)
      (field I) (fields X 1) (proper I hB hC) (birth P a) f
      (hδ.mono.comp (LadderScalarRendering.level_mono
        (LadderScalarRendering.values_bound (anchor_bound X a))))
      (by simp only [f, LadderScalarRendering.level_zero, hδ.bot])
    · intro i
      have hv := LadderScalarRendering.level_visible (C := ceiling P)
        (anchor_visible_one X a)
        ((PairedSlotComparison.sourceGrid_visible
          (PairedSlotComparison.sourceGrid_endpoint le_rfl)).mono (Nat.succ_pos k)) i
      have he := hδ.clause5
        (LadderScalarRendering.level (LadderScalarRendering.values (fields X (k + 1) a))
          (ceiling P) i) 1
        (by rw [gTop_of_le (Nat.succ_pos k)]; exact le_top) 1 le_rfl
      change SelfVis 1 (δ _)
      rw [hv] at he
      exact he.symm
    · intro i hi _
      have hp := LadderScalarRendering.level_pos
        (LadderScalarRendering.bot_not_values (fields X (k + 1) a))
        (LadderScalarRendering.values_bound (anchor_bound X a))
        (fun h => hz (h ▸ hδ.bot)) hi
      rcases LadderScalarRendering.level_supported
          (LadderScalarRendering.values (fields X (k + 1) a)) (ceiling P) i with he | he | he
      · exact (hp he).elim
      · obtain ⟨_, x, hx⟩ := LadderScalarRendering.mem_values.mp he
        intro h
        have hb := hreflect x ((congrArg δ hx).trans h)
        exact hp (hx.symm.trans hb)
      · exact fun h => hz (he ▸ h)
    · simpa only [f, birth_ranks, LadderScalarRendering.field_readback,
        GrowthHigherSources.fields] using horiginal

theorem decoded_lawful (a : Catalogue X (k + 1)) {δ : ExtOrd → ExtOrd}
    (hδ : Witness (gTop (k + 1)) δ)
    (hreflect : ∀ f, δ (a.val f) = ⊥ → a.val f = ⊥)
    (horiginal : RespectsSemanticsBelow I.rows (A, k + 1)
      (fun d => δ (a.val (field I d.1)))) :
    RespectsSemanticsBelow (rows P hk hnext) (A, k + 1)
      (fun d => δ (source P hk hnext a d.1)) := by
  have hs := source_lawful P hk hnext a
  have hl := decoded_base P hk hnext a hδ hreflect horiginal
  apply map_respects_of_short_or_local hs (fun d => d.2.2) hδ
  intro c
  rcases GrowthPaddedStepRendering.cell_cases P hk hnext c.1 with
    ⟨b, he⟩ | ⟨hscope, hgrade, _⟩
  · right
    have hb : GradedLe ((base I X T hA hB hC).cell b) (A, k + 1) := by
      simpa only [he, base_index] using c.2
    have hr : RespectsSemanticsBelow (rows P hk hnext)
        ((carrier P hnext).cell (baseMap P hnext b))
        (fun d => δ (source P hk hnext a d.1)) :=
      (base_respects P hk hnext b (fun d => δ (source P hk hnext a d))).mpr (hl.mono hb)
    rcases c with ⟨c, hc⟩
    dsimp only at he
    subst c
    exact hr.locality ⟨_, GradedLe.refl _⟩
  · exact Or.inl (higher_short P hk hnext c.1 hscope hgrade)

/-- Independent native physical supply, including literal top. -/
theorem exists_section {S : State I.right.scheme I.left.scheme}
    (hS : Admitted X (k + 1) S) :
    ∃ w, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) w ∧
      ∀ d : I.boundary.below (A, k + 1),
        w ⟨original P hnext d.1, by rw [original_index]; exact d.2⟩ =
          S.profile (GrowthOrderedBase.field I d.1) := by
  obtain ⟨Q, hQ, hcanon, δ, hδ, hread, hreflect, _⟩ :=
    Growth.exists_supported_decoder X (Nat.succ_pos k) hS
  let a : Catalogue X (k + 1) := ⟨Q.profile, hcanon, Q, hQ, rfl⟩
  have horiginal : RespectsSemanticsBelow I.rows (A, k + 1)
      (fun d => δ (a.val (GrowthOrderedBase.field I d.1))) := by
    simpa only [a, hread] using boundary_lawful_at I X T hS
  refine ⟨_, decoded_lawful P hk hnext a hδ hreflect horiginal, ?_⟩
  intro d
  change δ (source P hk hnext a (original P hnext d.1)) = _
  rw [source_original]
  exact hread _

/-- Independent bottom-cap private supply, allowing literal top. -/
theorem private_bottom_supply
    {p : I.right.scheme.below (Finset.univ, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, k + 1) p) :
    ∃ w, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) w ∧
      ∀ d, w (privateAt P hnext d) = p d := by
  obtain ⟨S, hS, hr⟩ := T.private_bottom_state hp
  obtain ⟨w, hw, hread⟩ := exists_section P hk hnext hS
  refine ⟨w, hw, fun d => ?_⟩
  have hd : GradedLe (I.boundary.cell (I.rightFace.map d.1)) (A, k + 1) := by
    refine ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _), ?_⟩
    exact (congrArg Prod.snd (I.rightFace.index d.1)).le.trans d.2.2
  exact (hread ⟨_, hd⟩).trans
    ((GrowthOrderedBase.field_private I X T hS d.1).trans (hr d))

/-- Donor supply uses the pre-activation donor fibre, independently of any
positive-cap transport or symmetry assertion about growth admission. -/
theorem donor_bottom_supply (hN : k + 1 < X.req.N)
    {p : I.left.scheme.below (Finset.univ, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, k + 1) p) :
    ∃ w, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) w ∧
      ∀ d, w (donorAt P hnext d) = p d := by
  obtain ⟨S, hS, hr⟩ := T.donor_bottom_state hN hp
  obtain ⟨w, hw, hread⟩ := exists_section P hk hnext hS
  refine ⟨w, hw, fun d => ?_⟩
  have hd : GradedLe (I.boundary.cell (I.leftFace.map d.1)) (A, k + 1) := by
    refine ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _), ?_⟩
    exact (congrArg Prod.snd (I.leftFace.index d.1)).le.trans d.2.2
  exact (hread ⟨_, hd⟩).trans ((GrowthOrderedBase.field_donor I S d.1).trans (hr d))

end
end VaughtConjecture.Knight.GrowthPaddedStepSupply

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.GrowthPaddedStepOriginalLifts
section _Consolidated_008

/-! # All-cap original-face successor lifting on unchanged growth rows

Bottom supply is independent. Inactive prescriptions use the capped ambient
and the predecessor's original-face lift; active ones use their own scalar fibre.
Donor inactivity is tested before bottom supply: strict arity makes the
activated branch inactive without any activated donor repair assumption.
No pair ledger or higher successor is constructed here. The proof structure
follows GrowthPaddedOriginalLifts, consuming the actual higher growth rows.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedStepOriginalLifts
open Transform Value ExtOrd CappedDonor Growth
open GrowthPaddedContract GrowthPaddedStepRows GrowthPaddedStepDecode
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  {I : WholeDonorBoundary.Input A B C R m (n + 1) J}
  {X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows}
  {T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I X T hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

theorem private_inactive (hprev : GrowthPaddedStepPrivateLift.PrivateLowerLift P)
    {p : I.right.scheme.below (Finset.univ, k + 1) → ExtOrd}
    {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, k + 1) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ)
    (hinactive : ∀ d, I.right.scheme.grade d.1 = k + 1 → p d ≤ γ)
    (hag : ∀ d, min (q (privateAt P hnext d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) r ∧
      (∀ d, r (privateAt P hnext d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨r, hr, hread, hcap⟩ := GrowthPaddedStepPrivateLift.restore P hk hnext hprev hp
    (hq.cap hγ) hγ hag (fun _ => min_le_right _ _) hinactive
  exact ⟨r, hr, hread, fun d => (hcap d).trans (by rw [min_assoc, min_self])⟩

/-- All permitted original caps, including bottom and top. The prescription
and ambient are arbitrary lawful inputs; every physical cap is retained. -/
theorem private_lift (hprev : GrowthPaddedStepPrivateLift.PrivateLowerLift P)
    {p : I.right.scheme.below (Finset.univ, k + 1) → ExtOrd}
    {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, k + 1) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ)
    (hag : ∀ d, min (q (privateAt P hnext d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) r ∧
      (∀ d, r (privateAt P hnext d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  by_cases hz : γ = ⊥
  · obtain ⟨r, hr, hread⟩ := GrowthPaddedStepSupply.private_bottom_supply P hk hnext hp
    exact ⟨r, hr, hread, fun _ => by simp only [hz, min_bot_right]⟩
  by_cases ha : ∃ d, I.right.scheme.grade d.1 = k + 1 ∧ γ < p d
  · exact GrowthPaddedStepPrivateLift.active_private_lift P hk hnext hprev hp hq hγ
      (bot_lt_iff_ne_bot.mpr hz) ha hag
  · exact private_inactive P hk hnext hprev hp hq hγ
      (fun d hd => le_of_not_gt (fun h => ha ⟨d, hd, h⟩)) hag

theorem donor_inactive (hprev : GrowthPaddedStepDonorLift.DonorLowerLift P)
    {p : I.left.scheme.below (Finset.univ, k + 1) → ExtOrd}
    {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, k + 1) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ)
    (hinactive : ∀ d, I.left.scheme.grade d.1 = k + 1 → p d ≤ γ)
    (hag : ∀ d, min (q (donorAt P hnext d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) r ∧
      (∀ d, r (donorAt P hnext d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨r, hr, hread, hcap⟩ := GrowthPaddedStepDonorLift.restore P hk hnext hprev hp
    (hq.cap hγ) hγ hag (fun _ => min_le_right _ _) hinactive
  exact ⟨r, hr, hread, fun d => (hcap d).trans (by rw [min_assoc, min_self])⟩

/-- All permitted original caps, including bottom and top. The prescription
and ambient are arbitrary lawful inputs; every physical cap is retained. -/
theorem donor_lift (hsmall : n + 1 < X.req.N)
    (hprev : GrowthPaddedStepDonorLift.DonorLowerLift P)
    {p : I.left.scheme.below (Finset.univ, k + 1) → ExtOrd}
    {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, k + 1) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ)
    (hag : ∀ d, min (q (donorAt P hnext d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) r ∧
      (∀ d, r (donorAt P hnext d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  by_cases hi : ∀ d, I.left.scheme.grade d.1 = k + 1 → p d ≤ γ
  · exact donor_inactive P hk hnext hprev hp hq hγ hi hag
  obtain ⟨d, hd⟩ := not_forall.mp hi
  obtain ⟨hg, hv⟩ := not_imp.mp hd
  have hN : k + 1 < X.req.N :=
    hg ▸ Growth.donor_grade_lt I.left hsmall d.1
  by_cases hz : γ = ⊥
  · obtain ⟨r, hr, hread⟩ := GrowthPaddedStepSupply.donor_bottom_supply P hk hnext hN hp
    exact ⟨r, hr, hread, fun _ => by simp only [hz, min_bot_right]⟩
  exact GrowthPaddedStepDonorLift.active_donor_lift P hk hnext hN hprev hp hq hγ
    (bot_lt_iff_ne_bot.mpr hz) ⟨d, hg, not_le.mp hv⟩ hag

/-- At and above activation strict donor arity forces the inactive branch,
for every prescription and every cap. This includes bottom-cap supply. -/
theorem donor_after_activation (hsmall : n + 1 < X.req.N) (hN : X.req.N ≤ k + 1)
    (hprev : GrowthPaddedStepDonorLift.DonorLowerLift P)
    {p : I.left.scheme.below (Finset.univ, k + 1) → ExtOrd}
    {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, k + 1) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ)
    (hag : ∀ d, min (q (donorAt P hnext d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) r ∧
      (∀ d, r (donorAt P hnext d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ :=
  donor_inactive P hk hnext hprev hp hq hγ
    (fun d hd => False.elim ((Growth.donor_grade_lt I.left hsmall d.1).not_ge
      (by rwa [hd]))) hag

end
end VaughtConjecture.Knight.GrowthPaddedStepOriginalLifts

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.GrowthPaddedOriginalInduction
section _Consolidated_009

/-! # Closed single-scope growth original-face lifting induction

The unchanged grade-two lifts initialize the actual installed recursion.
Strict donor arity excludes active donor owners at or above activation;
no activated donor fibre, mixed-scope lifting, or output bountifulness is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedOriginalInduction
open Transform Value ExtOrd Growth
open GrowthPaddedContract GrowthPaddedIteration
open GrowthPaddedStepPrivateLift (PrivateLowerLift previousPrivateAt)
open GrowthPaddedStepDonorLift (DonorLowerLift previousDonorAt)
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

/-- Strict donor arity, not `2 < N`, suffices for the actual initial carrier.
If a grade-two donor owner exists, its own grade bound supplies `2 < N`.
Otherwise the inactive branch handles every cap, including bottom. -/
theorem initial_donor (hsmall : n + 1 < X.req.N) :
    DonorLowerLift (initial I X T hA hB hC) := by
  intro p q γ hp hq hγ hag
  by_cases hi : ∀ d, I.left.scheme.grade d.1 = 2 → p d ≤ γ
  · exact GrowthPaddedOriginalLifts.donor_inactive I X T hA hB hC
      (by omega) hp hq hγ hi hag
  obtain ⟨d, hd⟩ := not_forall.mp hi
  obtain ⟨hg, _⟩ := not_imp.mp hd
  have hN : 2 < X.req.N := hg ▸ Growth.donor_grade_lt I.left hsmall d.1
  exact GrowthPaddedOriginalLifts.donor_lift I X T hA hB hC hN hp hq hγ hag

section Successor
variable {I X T hA hB hC} {k : ℕ}
  (P : Layer I X T hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

/-- The next output satisfies the same original-private lifting contract. -/
theorem successor_private (hprev : PrivateLowerLift P) :
    PrivateLowerLift (successor P hk hnext) := by
  intro p q γ hp hq hγ hag
  exact GrowthPaddedStepOriginalLifts.private_lift P hk hnext hprev hp hq hγ hag

/-- The donor recurrence keeps the strict arity bound, not an upward admission
or an activated donor repair assumption. -/
theorem successor_donor (hsmall : n + 1 < X.req.N) (hprev : DonorLowerLift P) :
    DonorLowerLift (successor P hk hnext) := by
  intro p q γ hp hq hγ hag
  exact GrowthPaddedStepOriginalLifts.donor_lift P hk hnext hsmall hprev hp hq hγ hag

end Successor

/-- All-cap private lifting at every constructed height, with no supplied
predecessor lifting or physical rendering premise. -/
theorem build_private (t : ℕ) (ht : t + 2 ≤ A.card) :
    PrivateLowerLift (build I X T hA hB hC t ht) := by
  induction t with
  | zero => exact GrowthPaddedStepPrivateLift.initial_private I X T hA hB hC
  | succ t ih =>
    exact successor_private (build I X T hA hB hC t (by omega))
      (by omega) (by omega) (ih (by omega))

/-- All-cap donor lifting at every constructed height, even at and above
activation. Only the actual donor arity is restricted. -/
theorem build_donor (hsmall : n + 1 < X.req.N) (t : ℕ) (ht : t + 2 ≤ A.card) :
    DonorLowerLift (build I X T hA hB hC t ht) := by
  induction t with
  | zero => exact initial_donor I X T hA hB hC hsmall
  | succ t ih =>
    exact successor_donor (build I X T hA hB hC t (by omega))
      (by omega) (by omega) hsmall (ih (by omega))

/-- Literal private readback and every physical external-cap receipt. -/
theorem private_lift (t : ℕ) (ht : t + 2 ≤ A.card)
    {p : I.right.scheme.below (Finset.univ, t + 2) → ExtOrd}
    {q : (build I X T hA hB hC t ht).carrier.below (A, t + 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, t + 2) p)
    (hq : RespectsSemanticsBelow (build I X T hA hB hC t ht).rows (A, t + 2) q)
    {γ : ExtOrd} (hγ : SelfVis (t + 2) γ)
    (hag : ∀ d, min (q (previousPrivateAt (build I X T hA hB hC t ht) d)) γ =
      min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (build I X T hA hB hC t ht).rows (A, t + 2) r ∧
      (∀ d, r (previousPrivateAt (build I X T hA hB hC t ht) d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ :=
  build_private I X T hA hB hC t ht p q γ hp hq hγ hag

/-- Literal donor readback, with all auxiliaries retained individually.
The endpoint includes bottom and top caps and literal-top prescriptions. -/
theorem donor_lift (hsmall : n + 1 < X.req.N) (t : ℕ) (ht : t + 2 ≤ A.card)
    {p : I.left.scheme.below (Finset.univ, t + 2) → ExtOrd}
    {q : (build I X T hA hB hC t ht).carrier.below (A, t + 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, t + 2) p)
    (hq : RespectsSemanticsBelow (build I X T hA hB hC t ht).rows (A, t + 2) q)
    {γ : ExtOrd} (hγ : SelfVis (t + 2) γ)
    (hag : ∀ d, min (q (previousDonorAt (build I X T hA hB hC t ht) d)) γ =
      min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (build I X T hA hB hC t ht).rows (A, t + 2) r ∧
      (∀ d, r (previousDonorAt (build I X T hA hB hC t ht) d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ :=
  build_donor I X T hA hB hC hsmall t ht p q γ hp hq hγ hag

/-- Grade three uses the closed all-cap recurrence, not just its active case. -/
theorem grade_three (hsmall : n + 1 < X.req.N) (ht : 3 ≤ A.card) :
    PrivateLowerLift (gradeThree I X T hA hB hC ht) ∧
      DonorLowerLift (gradeThree I X T hA hB hC ht) :=
  ⟨build_private I X T hA hB hC 1 ht, build_donor I X T hA hB hC hsmall 1 ht⟩

/-- Physical private supply at every installed height, with no ambient,
positive-cap, proper-prescription, or predecessor-lifting premise. -/
theorem private_bottom_supply (t : ℕ) (ht : t + 2 ≤ A.card)
    {p : I.right.scheme.below (Finset.univ, t + 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, t + 2) p) :
    ∃ r, RespectsSemanticsBelow (build I X T hA hB hC t ht).rows (A, t + 2) r ∧
      ∀ d, r (previousPrivateAt (build I X T hA hB hC t ht) d) = p d := by
  obtain ⟨r, hr, hread, _⟩ := private_lift I X T hA hB hC t ht hp
    (respectsBelow_bot _ _) (selfVis_bot _) (fun _ => by simp only [min_bot_right])
  exact ⟨r, hr, hread⟩

/-- Physical donor supply also covers heights at and above activation.
There the induction uses zero upper values and literal lower restoration,
not a nonexistent activated donor fibre. Literal top is allowed. -/
theorem donor_bottom_supply (hsmall : n + 1 < X.req.N) (t : ℕ) (ht : t + 2 ≤ A.card)
    {p : I.left.scheme.below (Finset.univ, t + 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, t + 2) p) :
    ∃ r, RespectsSemanticsBelow (build I X T hA hB hC t ht).rows (A, t + 2) r ∧
      ∀ d, r (previousDonorAt (build I X T hA hB hC t ht) d) = p d := by
  obtain ⟨r, hr, hread, _⟩ := donor_lift I X T hA hB hC hsmall t ht hp
    (respectsBelow_bot _ _) (selfVis_bot _) (fun _ => by simp only [min_bot_right])
  exact ⟨r, hr, hread⟩

/-- A genuine following successor is supplied by the same induction. -/
theorem grade_four (hsmall : n + 1 < X.req.N) (ht : 4 ≤ A.card) :
    PrivateLowerLift (gradeFour I X T hA hB hC ht) ∧
      DonorLowerLift (gradeFour I X T hA hB hC ht) :=
  ⟨build_private I X T hA hB hC 2 ht, build_donor I X T hA hB hC hsmall 2 ht⟩

/-- Both original-face contracts at full height; no mixed-scope ledger or
whole-carrier bountifulness assertion is made here. -/
theorem full_height (hsmall : n + 1 < X.req.N) :
    PrivateLowerLift (build I X T hA hB hC (A.card - 2) (by omega)) ∧
      DonorLowerLift (build I X T hA hB hC (A.card - 2) (by omega)) :=
  ⟨build_private I X T hA hB hC _ _, build_donor I X T hA hB hC hsmall _ _⟩

end
end VaughtConjecture.Knight.GrowthPaddedOriginalInduction

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.GrowthPaddedCutTransport
section _Consolidated_010

/-! # Actual lower domains on a fixed installed growth carrier

Only occurrences and literal rows are transported. Independently selected
renderings at different grades are not identified.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedCutTransport
open Transform Value ExtOrd Growth
open GrowthPaddedContract GrowthPaddedIteration GrowthPaddedStepRows
open CoatomBoundaryExtension
noncomputable section
section Local
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  {I : WholeDonorBoundary.Input A B C R m (n + 1) J}
  {X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows}
  {T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I X T hA hB hC k)

variable (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

/-- No added owner lies below a strictly lower cutoff. -/
def stepEquiv (U : Finset ι × ℕ) (hu : U.2 ≤ k) :
    P.carrier.below U ≃ (successor P hk hnext).carrier.below U :=
  HighLayerBountiful.equiv P.carrier (Catalogue X (k + 1)) (k + 1)
    (Nat.succ_pos k) hnext U (fun h => by have := h.2; omega)

theorem step_index (U : Finset ι × ℕ) (hu : U.2 ≤ k) (d : P.carrier.below U) :
    (successor P hk hnext).carrier.cell (stepEquiv P hk hnext U hu d).1 =
      P.carrier.cell d.1 :=
  HighLayerBountiful.equiv_cell _ _ _ _ _ _ _ d

theorem step_respects_iff (U : Finset ι × ℕ) (hu : U.2 ≤ k)
    (p : P.carrier.below U → ExtOrd) :
    RespectsSemanticsBelow P.rows U p ↔
      RespectsSemanticsBelow (successor P hk hnext).rows U
        (p ∘ (stepEquiv P hk hnext U hu).symm) :=
  SeparatedLayerFace.respects_iff P.carrier (Catalogue X (k + 1)) (k + 1)
    (Nat.succ_pos k) hnext (P.separated I X T hA hB hC (by omega))
    P.rows (rows P hk hnext) (inherited_row P hk hnext) U
    (fun h => by have := h.2; omega) p

theorem step_lift {U V : Finset ι × ℕ} (h : GradedLe U V) (hv : V.2 ≤ k)
    (hl : CappedLift P.rows h) : CappedLift (successor P hk hnext).rows h :=
  SeparatedLayerFace.lift P.carrier (Catalogue X (k + 1)) (k + 1)
    (Nat.succ_pos k) hnext (P.separated I X T hA hB hC (by omega))
    P.rows (rows P hk hnext) (inherited_row P hk hnext) h
    (fun h => by have := h.2; omega) hl

/-- Grade one is exactly the retained padded base, on every installed layer. -/
def baseEquiv : (base I X T hA hB hC).below (A, 1) ≃ P.carrier.below (A, 1) :=
  Equiv.ofBijective
    (fun d => ⟨P.baseMap d.1, by simpa only [P.base_index] using d.2⟩) ⟨by
      intro d e h
      exact Subtype.ext (P.base_mono.injective (congrArg Subtype.val h)), by
      intro d
      rcases P.cases d.1 with ⟨b, hb⟩ | ⟨_, hg, _⟩
      · have hbm : GradedLe ((base I X T hA hB hC).cell b) (A, 1) := by
          simpa only [hb, P.base_index] using d.2
        exact ⟨⟨b, hbm⟩, Subtype.ext hb.symm⟩
      · have := d.2.2
        change 2 ≤ (P.carrier.cell d.1).2 at hg
        omega⟩

theorem base_index (d : (base I X T hA hB hC).below (A, 1)) :
    P.carrier.cell (baseEquiv P d).1 = (base I X T hA hB hC).cell d.1 :=
  P.base_index d.1

theorem baseEquiv_val (d : (base I X T hA hB hC).below (A, 1)) :
    (baseEquiv P d).1 = P.baseMap d.1 := rfl

theorem base_respects_iff (p : (base I X T hA hB hC).below (A, 1) → ExtOrd) :
    RespectsSemanticsBelow (baseRows I X T hA hB hC) (A, 1) p ↔
      RespectsSemanticsBelow P.rows (A, 1) (p ∘ (baseEquiv P).symm) := by
  apply respects_iff_of_equiv (baseEquiv P)
    (fun d => (congrArg Prod.snd (base_index P d)).symm)
    (fun d e => ?_) (fun c d _ => (P.base_row c.1 d).symm) p
  simp only [CellScheme.scope, base_index]

end Local

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

/-- The literal occurrence embedding through a finite suffix of installations. -/
def advanceMap (s : ℕ) (hs : s + 2 ≤ A.card) :
    (u : ℕ) → (hu : s + u + 2 ≤ A.card) →
      Cell (build I X T hA hB hC s hs).carrier →
      Cell (build I X T hA hB hC (s + u) hu).carrier
  | 0, _, d => d
  | u + 1, hu, d => old (build I X T hA hB hC (s + u) (by omega)) (by omega)
      (advanceMap s hs u (by omega) d)

theorem advance_index (s : ℕ) (hs : s + 2 ≤ A.card)
    (u : ℕ) (hu : s + u + 2 ≤ A.card) (d : Cell (build I X T hA hB hC s hs).carrier) :
    (build I X T hA hB hC (s + u) hu).carrier.cell
      (advanceMap I X T hA hB hC s hs u hu d) =
        (build I X T hA hB hC s hs).carrier.cell d := by
  induction u with
  | zero => rfl
  | succ u ih =>
    exact (SourceLayerCarrier.cell_toCell _ _ _ _ _ _).trans (ih (by omega))

theorem advance_order (s : ℕ) (hs : s + 2 ≤ A.card)
    (u : ℕ) (hu : s + u + 2 ≤ A.card) :
    StrictMono (advanceMap I X T hA hB hC s hs u hu) := by
  induction u with
  | zero => exact strictMono_id
  | succ u ih => exact (SourceLayerCarrier.old_order _ _ _ _ _).comp (ih (by omega))

/-- The occurrence of every retained rung, shadow and original is the one
already named by the final carrier's base map. -/
theorem advance_baseMap (s : ℕ) (hs : s + 2 ≤ A.card)
    (u : ℕ) (hu : s + u + 2 ≤ A.card) (d : Cell (base I X T hA hB hC)) :
    advanceMap I X T hA hB hC s hs u hu
      ((build I X T hA hB hC s hs).baseMap d) =
        (build I X T hA hB hC (s + u) hu).baseMap d := by
  induction u with
  | zero => rfl
  | succ u ih => exact congrArg (old _ _) (ih (by omega))

/-- Entire inherited rows, including inherited high proper owners, remain literal. -/
theorem advance_row (s : ℕ) (hs : s + 2 ≤ A.card)
    (u : ℕ) (hu : s + u + 2 ≤ A.card)
    (c : Cell (build I X T hA hB hC s hs).carrier)
    (d : (build I X T hA hB hC s hs).carrier.below
      ((build I X T hA hB hC s hs).carrier.cell c)) :
    (build I X T hA hB hC (s + u) hu).rows.E
      (advanceMap I X T hA hB hC s hs u hu c)
      ⟨advanceMap I X T hA hB hC s hs u hu d.1, by
        rw [advance_index, advance_index]; exact d.2⟩ =
      (build I X T hA hB hC s hs).rows.E c d := by
  induction u with
  | zero => rfl
  | succ u ih =>
    exact (inherited_row (build I X T hA hB hC (s + u) (by omega))
      (by omega) (by omega) (advanceMap I X T hA hB hC s hs u (by omega) c)
      ⟨advanceMap I X T hA hB hC s hs u (by omega) d.1, by
        rw [advance_index, advance_index]; exact d.2⟩).trans (ih (by omega))

/-- Exact lower domain of an earlier layer inside one fixed later carrier. -/
def advanceEquiv (s : ℕ) (hs : s + 2 ≤ A.card)
    (U : Finset ι × ℕ) (hU : U.2 ≤ s + 2) :
    (u : ℕ) → (hu : s + u + 2 ≤ A.card) →
      (build I X T hA hB hC s hs).carrier.below U ≃
      (build I X T hA hB hC (s + u) hu).carrier.below U
  | 0, _ => Equiv.refl _
  | u + 1, hu => (advanceEquiv s hs U hU u (by omega)).trans
      (stepEquiv (build I X T hA hB hC (s + u) (by omega)) (by omega)
        (by omega) U (by omega))

theorem advanceEquiv_val (s : ℕ) (hs : s + 2 ≤ A.card)
    (U : Finset ι × ℕ) (hU : U.2 ≤ s + 2) (u : ℕ) (hu : s + u + 2 ≤ A.card)
    (d : (build I X T hA hB hC s hs).carrier.below U) :
    (advanceEquiv I X T hA hB hC s hs U hU u hu d).1 =
      advanceMap I X T hA hB hC s hs u hu d.1 := by
  induction u with
  | zero => rfl
  | succ u ih => exact congrArg (old _ _) (ih (by omega))

theorem advance_respects_iff (s : ℕ) (hs : s + 2 ≤ A.card)
    (U : Finset ι × ℕ) (hU : U.2 ≤ s + 2) (u : ℕ) (hu : s + u + 2 ≤ A.card)
    (p : (build I X T hA hB hC s hs).carrier.below U → ExtOrd) :
    RespectsSemanticsBelow (build I X T hA hB hC s hs).rows U p ↔
      RespectsSemanticsBelow (build I X T hA hB hC (s + u) hu).rows U
        (p ∘ (advanceEquiv I X T hA hB hC s hs U hU u hu).symm) := by
  induction u with
  | zero => rfl
  | succ u ih =>
    exact (ih (by omega)).trans
      (step_respects_iff (build I X T hA hB hC (s + u) (by omega))
        (by omega) (by omega) U (by omega) _)

/-- Literal rows on the exact lower-domain equivalence, not just equivalent
lawfulness or equality of selected numerical readings. -/
theorem advanceEquiv_row (s : ℕ) (hs : s + 2 ≤ A.card)
    (U : Finset ι × ℕ) (hU : U.2 ≤ s + 2) (u : ℕ) (hu : s + u + 2 ≤ A.card)
    (c : (build I X T hA hB hC s hs).carrier.below U)
    (d : (build I X T hA hB hC s hs).carrier.below
      ((build I X T hA hB hC s hs).carrier.cell c.1))
    (hd : GradedLe
      ((build I X T hA hB hC (s + u) hu).carrier.cell
        (advanceEquiv I X T hA hB hC s hs U hU u hu ⟨d.1, d.2.trans c.2⟩).1)
      ((build I X T hA hB hC (s + u) hu).carrier.cell
        (advanceEquiv I X T hA hB hC s hs U hU u hu c).1)) :
    (build I X T hA hB hC (s + u) hu).rows.E
      (advanceEquiv I X T hA hB hC s hs U hU u hu c).1
      ⟨(advanceEquiv I X T hA hB hC s hs U hU u hu ⟨d.1, d.2.trans c.2⟩).1, hd⟩ =
      (build I X T hA hB hC s hs).rows.E c.1 d :=
  ((build I X T hA hB hC (s + u) hu).rows.E_congr'
    (advanceEquiv_val I X T hA hB hC s hs U hU u hu c)
    (advanceEquiv_val I X T hA hB hC s hs U hU u hu ⟨d.1, d.2.trans c.2⟩)).trans
    (advance_row I X T hA hB hC s hs u hu c.1 d)

/-- Direct earlier-to-final producer. At cutoff j ≥ 2, choose s = j-2.
Grade one is supplied separately by baseEquiv on the same final layer. -/
theorem exists_earlier_transport (s t : ℕ) (ht : t + 2 ≤ A.card) (hst : s ≤ t)
    (U : Finset ι × ℕ) (hU : U.2 ≤ s + 2) :
    ∃ e : (build I X T hA hB hC s (by omega)).carrier.below U ≃
        (build I X T hA hB hC t ht).carrier.below U,
      (∀ d, (build I X T hA hB hC t ht).carrier.cell (e d).1 =
        (build I X T hA hB hC s (by omega)).carrier.cell d.1) ∧
      (∀ p, RespectsSemanticsBelow (build I X T hA hB hC s (by omega)).rows U p ↔
        RespectsSemanticsBelow (build I X T hA hB hC t ht).rows U (p ∘ e.symm)) := by
  obtain ⟨u, rfl⟩ := Nat.exists_eq_add_of_le hst
  refine ⟨advanceEquiv I X T hA hB hC s (by omega) U hU u ht, ?_, ?_⟩
  · intro d
    rw [advanceEquiv_val, advance_index]
  · exact advance_respects_iff I X T hA hB hC s (by omega) U hU u ht

end
end VaughtConjecture.Knight.GrowthPaddedCutTransport

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.GrowthPaddedLayerFaces
section _Consolidated_011

/-! # Literal original faces of every installed growth layer

The geometric argument follows LowOnlyPaddedStepFaces, with actual growth
occurrences and rows. No selected-rendering equality or LOW fibre is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedLayerFaces
open Transform Value ExtOrd Growth GrowthOrderedBase
open GrowthPaddedContract AmalgamationPlan CoatomBoundaryExtension
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  {I : WholeDonorBoundary.Input A B C R m (n + 1) J}
  {X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows}
  {T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I X T hA hB hC k)

/-- Literal faces survive the entire installed tower, not just its field readings. -/
def layerFace {S : Finset ι} {E : CellScheme S} {oldRows : Semantics E}
    (G : ExactSemanticFace oldRows I.rows) (hT : ¬ A ⊆ S) :
    ExactSemanticFace oldRows P.rows := by
  let L := SeparatedLayerFace.face I.boundary
    (RelativeLadderLayer.Point (X := Field I.right.scheme I.left.scheme) (Q := Catalogue X 1))
    1 Nat.one_pos (by omega) (RelativeLadderLayer.separated I.boundary
      (GrowthOrderedBase.proper I hB hC)) I.rows (baseRows I X T hA hB hC)
    (RelativeLadderLayer.inherited_row I.boundary I.rows (by omega)
      (field I) (GrowthHigherSources.fields X 1) (GrowthOrderedBase.proper I hB hC)) G hT
  exact {
    map := L.map.trans ⟨P.baseMap, P.base_mono.injective⟩
    index := fun d => (P.base_index _).trans (L.index d)
    exhaustive := fun z hz => by
      rcases P.cases z with ⟨d, rfl⟩ | ⟨hs, _, _⟩
      · obtain ⟨c, rfl⟩ := L.exhaustive d (by
          change (P.carrier.cell (P.baseMap d)).1 ⊆ S at hz
          rwa [P.base_index] at hz)
        exact ⟨c, rfl⟩
      · exact False.elim (hT (hs ▸ hz))
    row := fun c d => (P.base_row (L.map c)
      ⟨L.map d.1, by rw [L.index, L.index]; exact d.2⟩).trans (L.row c d) }

def privateFace : ExactSemanticFace I.rightRows P.rows :=
  layerFace P I.rightFace hC.not_ge

def donorFace : ExactSemanticFace I.leftRows P.rows :=
  layerFace P I.leftFace hB.not_ge

theorem private_map (d : Cell I.right.scheme) :
    (privateFace P).map d =
      P.baseMap (RelativeLadderLayer.old I.boundary (by omega) (I.rightFace.map d)) := rfl

theorem donor_map (d : Cell I.left.scheme) :
    (donorFace P).map d =
      P.baseMap (RelativeLadderLayer.old I.boundary (by omega) (I.leftFace.map d)) := rfl

theorem inherited_lift {U V : Finset ι × ℕ}
    (hU : U ∈ Plan.gradedPlan R) (hV : V ∈ Plan.gradedPlan R)
    (h : GradedLe U V) (hv : V.1 ⊆ B ∨ V.1 ⊆ C) :
    CappedLift P.rows h := by
  by_cases he : U = V
  · subst V; exact lift_refl
  rcases hv with hb | hc
  · exact (donorFace P).lift hb
      (I.left_mem hU (h.1.trans hb)) (I.left_mem hV hb) h he
      (PointImageSemantics.bountiful _ _ _ _ I.left.complete I.left.bountiful)
  · exact (privateFace P).lift hc
      (I.right_mem hU (h.1.trans hc)) (I.right_mem hV hc) h he
      (PointImageSemantics.bountiful _ _ _ _ I.right.complete I.right.bountiful)

section FullFace
variable {κ : Type*} [DecidableEq κ] {U V : Finset κ} {a : ℕ}
  (S : SemScheme a) (e : Fin a ↪ κ) (he : Finset.univ.image e = V)
  {D : CellScheme U} {sem : Semantics D}
  (G : ExactSemanticFace (PointImageSemantics.rows S.scheme e he S.rows) sem)

/-- Literal full original face at a nominal cutoff, even above its arity. -/
def fullEquiv (j : ℕ) : S.scheme.below (Finset.univ, j) ≃ D.below (V, j) :=
  (show S.scheme.below (Finset.univ, j) ≃
      (AmalgamatedBoundary.pointImage S.scheme e he).below (V, j) from {
    toFun := fun d => ⟨d.1,
      (Finset.image_subset_image (Finset.subset_univ _)).trans he.subset, d.2.2⟩
    invFun := fun d => ⟨d.1, Finset.subset_univ _, d.2.2⟩
    left_inv := fun _ => rfl
    right_inv := fun _ => rfl }).trans (G.belowEquiv (V, j) (Finset.Subset.refl _))

theorem full_respects_iff (j : ℕ) (q : D.below (V, j) → ExtOrd) :
    RespectsSemanticsBelow sem (V, j) q ↔
      RespectsSemanticsBelow S.rows (Finset.univ, j) (q ∘ fullEquiv S e he G j) := by
  have h := respects_iff_of_equiv (sem' := S.rows) (sem := sem)
    (fullEquiv S e he G j) (fun d => (congrArg Prod.snd (G.index d.1)).symm)
    (fun d f => ?_) (fun c d _ => ?_) (q ∘ fullEquiv S e he G j)
  · simpa only [Function.comp_def, Equiv.apply_symm_apply] using h.symm
  · change S.scheme.scope d.1 ⊆ S.scheme.scope f.1 ↔
      D.scope (G.map d.1) ⊆ D.scope (G.map f.1)
    change (S.scheme.cell d.1).1 ⊆ (S.scheme.cell f.1).1 ↔
      (D.cell (G.map d.1)).1 ⊆ (D.cell (G.map f.1)).1
    rw [G.index d.1, G.index f.1]
    exact (Finset.image_subset_image_iff e.injective).symm
  · exact (G.row c.1 (PointImageSemantics.belowEquiv S.scheme e he c.1 d)).symm
end FullFace

end
end VaughtConjecture.Knight.GrowthPaddedLayerFaces

end

end _Consolidated_011
