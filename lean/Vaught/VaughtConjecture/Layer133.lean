/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer023
public import VaughtConjecture.Layer039
public import VaughtConjecture.Layer107
public import VaughtConjecture.Layer115
public import VaughtConjecture.Layer128
public import VaughtConjecture.Layer131

/-!
# `VaughtConjecture.Layer133`

DAG-level consolidated bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.GrowthPaddedCharts
section _Consolidated_001

/-! # Actual charts and the literal lower domain of the padded successor

No shortness is imposed on inherited rows. The selected native source values
are short at grade two, including their readings at the retained long tips.
Adapted from `LowOnlyPaddedCharts` on the unchanged growth rows.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedCharts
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

theorem source_short (a : Catalogue X 2) (d : Cell (carrier I X T hA hB hC)) :
    SharpWitnessComposition.Short 2 (source I X T hA hB hC a d) := by
  rcases source_supported I X T hA hB hC a d with hz | hg | ⟨f, i, hi, he⟩
  · exact Or.inl hz
  · rcases Finset.mem_insert.mp hg with hz | hg
    · exact Or.inl hz
    · obtain ⟨b, _, he⟩ := Finset.mem_image.mp hg
      rw [← he]
      exact Or.inr (Or.inr ⟨_, rfl, by rw [finitePart_mul_add]⟩)
  · rw [he]
    exact PrivateRowFactorization.short_replace
      (CanonicalPairedProfiles.inventory_short _ _ a.property.1 f) le_rfl hi

/-- An arbitrary lawful ambient supplies an actual installed serving leaf.
The chart reads the complete physical vector, not just the original fields. -/
theorem exists_chart
    {q : (carrier I X T hA hB hC).below (A, 2) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) q) :
    ∃ a : Catalogue X 2, ∃ σ : ExtOrd → ExtOrd, ∃ M : ExtOrd,
      Witness (gTop 2) σ ∧
      (∀ d, (carrier I X T hA hB hC).grade d.1 = 2 → q d ≤ M) ∧
      ∀ d, σ (source I X T hA hB hC a d.1) = min (q d) M := by
  let a₀ := Growth.zeroMember X 2 (by decide)
  obtain ⟨H⟩ := AmbientGradeCharts.exists_chart hq
    ⟨⟨leaf I X T hA hB hC a₀, by rw [leaf_index]; exact GradedLe.refl _⟩,
      leaf_index I X T hA hB hC a₀⟩
  obtain ⟨x, hx⟩ | ⟨a, ha⟩ := GrowthPaddedSuccessor.cell_cases I X T hA hB hC H.owner.1
  · have he := H.index
    rw [hx, SourceLayerCarrier.cell_toCell] at he
    exact False.elim ((input I X T hA hB hC).separation x
      (he.symm ▸ GradedLe.refl _))
  · refine ⟨a, H.shift, q H.owner, H.witness, H.dominates, ?_⟩
    intro d
    have hr := H.read_capped d d.2.2
    have he : (rows I X T hA hB hC).E H.owner.1
        (H.occurrence d d.2.2) = source I X T hA hB hC a d.1 := by
      have hr' : ∀ e : (carrier I X T hA hB hC).below
          ((carrier I X T hA hB hC).cell H.owner.1),
          (rows I X T hA hB hC).E H.owner.1 e =
            source I X T hA hB hC a e.1 := by
        rw [ha]
        exact leaf_row I X T hA hB hC a
      exact hr' _
    rwa [he] at hr

/-- Grade one contains precisely the unchanged padded predecessor. -/
def lowerEquiv : (input I X T hA hB hC).lower.below (A, 1) ≃
    (carrier I X T hA hB hC).below (A, 1) :=
  HighLayerBountiful.equiv (input I X T hA hB hC).lower
    (LadderWeightedSuccessor.Input.Node (U := Catalogue X 2) (V := Empty))
    2 (by decide) hA (A, 1) (fun h => by have := h.2; omega)

theorem lower_respects_iff (p : (input I X T hA hB hC).lower.below (A, 1) → ExtOrd) :
    RespectsSemanticsBelow (input I X T hA hB hC).lowerRows (A, 1) p ↔
      RespectsSemanticsBelow (rows I X T hA hB hC) (A, 1)
        (p ∘ (lowerEquiv I X T hA hB hC).symm) := by
  apply respects_iff_of_equiv (lowerEquiv I X T hA hB hC)
    (fun d => (congrArg Prod.snd (HighLayerBountiful.equiv_cell _ _ _ _ _ _ _ d)).symm)
    (fun d e => ?_) (fun b d _ => ?_) p
  · simp only [CellScheme.scope, lowerEquiv, HighLayerBountiful.equiv_cell]
  · exact (inherited_row I X T hA hB hC b.1 d).symm

end
end VaughtConjecture.Knight.GrowthPaddedCharts

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.GrowthPaddedDonorRepair
section _Consolidated_002

/-! # Constructed owner-capped donor repair on the installed growth successor

The three cuts remain distinct: the original external cap, the constructed
native grid cut, and the prescribed owner value. No alignment or replacement
source is supplied by the caller. The argument reuses
`LowOnlyPaddedDonorRepair` with the pre-activation growth donor repair producer.
No symmetry of the admission predicate is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedDonorRepair
open Transform Value ExtOrd CappedDonor Growth CanonicalPairedInverse
open GrowthPaddedSuccessor GrowthPaddedDecode GrowthPaddedCharts
open SharpWitnessComposition
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

theorem donor_grade (d : I.left.scheme.below (Finset.univ, 2)) :
    (carrier I X T hA hB hC).grade (donorAt I X T hA hB hC d).1 =
      I.left.scheme.grade d.1 := by
  exact (congrArg Prod.snd (original_index I X T hA hB hC
    (I.leftFace.map d.1))).trans (congrArg Prod.snd (I.leftFace.index d.1))

/-- A supplied original owner identifies the actual donor lower domain.
The final lifting theorem chooses a maximal such owner from the prescription. -/
theorem owner_capped (hN : 2 < X.req.N)
    (c : I.left.scheme.below (Finset.univ, 2))
    (hc : I.left.scheme.cell c.1 = (Finset.univ, 2)) (hg : I.left.scheme.grade c.1 = 2)
    {p : I.left.scheme.below (Finset.univ, 2) → ExtOrd}
    {q : (carrier I X T hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, 2) p)
    (hq : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ) (hpos : ⊥ < γ) (hactive : γ < p c)
    (hag : ∀ d, min (q (donorAt I X T hA hB hC d)) γ = min (p d) γ) :
    ∃ u, RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) u ∧
      (∀ d, u (donorAt I X T hA hB hC d) = min (p d) (p c)) ∧
      (∀ d, min (u d) γ = min (q d) γ) ∧ (∀ d, u d ≤ p c) := by
  classical
  obtain ⟨a, σ, H, hσ, hmax, hread⟩ := GrowthPaddedCharts.exists_chart I X T hA hB hC hq
  have hreach : γ ≤ H := by
    have he := hag c
    rw [min_eq_right hactive.le] at he
    exact (he.ge.trans (min_le_left _ _)).trans
      (hmax _ ((donor_grade I X T hA hB hC c).trans hg))
  have hchart (d) : min (σ (source I X T hA hB hC a d.1)) γ = min (q d) γ := by
    rw [hread, min_assoc, min_eq_right hreach]
  obtain ⟨S, hS, he⟩ := a.property.2
  have hcanon : S.profile ∈
      CanonicalPairedProfiles.inventory (Field I.right.scheme I.left.scheme) 2 :=
    he.symm ▸ a.property.1
  have ha : (⟨S.profile, hcanon, S, hS, rfl⟩ : Catalogue X 2) = a := Subtype.ext he
  have hdonor (d : I.left.scheme.below (Finset.univ, 2)) :
      source I X T hA hB hC a (donorAt I X T hA hB hC d).1 = S.donorValues d.1 := by
    change source I X T hA hB hC a
      (original I X T hA hB hC (I.leftFace.map d.1)) = _
    rw [original_readback]
    change a.val (GrowthOrderedBase.field I (I.leftFace.map d.1)) = S.donorValues d.1
    rw [← he]
    exact GrowthOrderedBase.field_donor I S d.1
  let toEff := CellScheme.below.mono (D := I.left.scheme)
    (show GradedLe (I.left.scheme.cell c.1) (Finset.univ, 2) from by
      rw [hc]; exact GradedLe.refl _)
  let fromEff := CellScheme.below.mono (D := I.left.scheme)
    (show GradedLe (Finset.univ, 2) (I.left.scheme.cell c.1) from by
      rw [hc]; exact GradedLe.refl _)
  let s := (fun d : I.left.scheme.below (Finset.univ, 2) => S.donorValues d.1) ∘ toEff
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
  change grid 2 b = δ at hbδ
  subst δ
  have hb' : b ≤ 2 * Fintype.card (Field I.right.scheme I.left.scheme) + 1 := by
    have := Finset.mem_range.mp hb
    omega
  let v := fac.source ∘ fromEff
  have hv : RespectsSemanticsBelow I.left.rows (Finset.univ, 2) v := fac.lawful.mono _
  obtain ⟨w, hw, hwread, hwcap⟩ := donor_source_repair I X T hA hB hC hN hS hcanon hb' hv
    (fun d => fac.prefix_eq (fromEff d))
  have hcap (d) : min (fac.outgoing (w d)) γ = min (q d) γ := by
    have hpre := hwcap d
    rw [ha] at hpre
    have hs : Short (I.left.scheme.grade c.1) (source I X T hA hB hC a d.1) := by
      simpa only [hg] using source_short I X T hA hB hC a d.1
    exact (AmbientGradeCharts.map_cap_agreement fac.witness.mono hpre fac.reaches).trans
      ((fac.caps _ hs).trans (hchart d))
  have hν : Witness (gTop 2) fac.outgoing := by simpa only [hg] using fac.witness
  refine ⟨fun d => fac.outgoing (w d),
    map_respects_of_positive_cap_agreement hw hq (fun d => d.2.2)
      (boundedMap_of_witness hν) (ne_of_gt hpos) hcap, ?_, hcap, fun _ => fac.bounded _⟩
  intro d
  exact (congrArg fac.outgoing (hwread d)).trans (fac.readback (fromEff d))

end
end VaughtConjecture.Knight.GrowthPaddedDonorRepair

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.GrowthPaddedDonorLift
section _Consolidated_003

/-! # Active positive-cap donor lifting on the unchanged padded successor

Literal restoration uses the already-proved grade-one scope-raising lift.
The successor's bountifulness is neither assumed nor claimed here.
Adapted from `LowOnlyPaddedPrivateLift`; the predecessor lift and source fibre
are growth theorems, not LOW-family substitutions.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedDonorLift
open Transform Value ExtOrd CappedDonor Growth
open GrowthPaddedSuccessor GrowthPaddedDecode GrowthPaddedCharts GrowthPaddedDonorRepair
open GradeTailRestoration AmalgamationPlan
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

/-- Restore the entire donor lower vector using the unchanged padded base.
Every lower auxiliary retains its owner cap; every upper locality target stays
unchanged. This is a proved restoration, not an input to the final endpoint. -/
theorem restore (hN : 1 < X.req.N)
    {p : I.left.scheme.below (Finset.univ, 2) → ExtOrd}
    {u : (carrier I X T hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, 2) p)
    (hu : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) u)
    {M : ExtOrd} (hM : SelfVis 2 M)
    (hread : ∀ d, u (donorAt I X T hA hB hC d) = min (p d) M)
    (hbound : ∀ d, u d ≤ M)
    (hmax : ∀ d, I.left.scheme.grade d.1 = 2 → p d ≤ M) :
    ∃ r, RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) r ∧
      (∀ d, r (donorAt I X T hA hB hC d) = p d) ∧
      ∀ d, min (r d) M = min (u d) M := by
  let e := lowerEquiv I X T hA hB hC
  let inc := CellScheme.below.mono (D := I.left.scheme)
    (show GradedLe (Finset.univ, 1) (Finset.univ, 2) from
      ⟨Finset.Subset.refl _, by omega⟩)
  let u₁ := fun d => u (lowerIncl (by decide : 1 ≤ 2) (e d))
  have hu₁ : RespectsSemanticsBelow (input I X T hA hB hC).lowerRows (A, 1) u₁ := by
    apply (lower_respects_iff I X T hA hB hC u₁).mpr
    have h := hu.mono (show GradedLe (A, 1) (A, 2) from
      ⟨Finset.Subset.refl _, by omega⟩)
    simpa only [u₁, e, Function.comp_def, Equiv.apply_symm_apply,
      lowerIncl, CellScheme.below.mono] using h
  have hid (d : I.left.scheme.below (Finset.univ, 1)) :
      lowerIncl (by decide : 1 ≤ 2)
        (e (GrowthOrderedBase.donorAt I X (by omega) d)) =
      donorAt I X T hA hB hC (inc d) := rfl
  obtain ⟨v, hv, hvread, hvcap⟩ := GrowthOrderedBase.donor_lift I X T
    (by omega) hB hC hN (hp.mono (show GradedLe (Finset.univ, 1) (Finset.univ, 2) from
      ⟨Finset.Subset.refl _, by omega⟩)) hu₁
    (hM.mono (by decide : 1 ≤ 2)) (fun d => by
      change min (u (lowerIncl _ (e _))) M = min (p (inc d)) M
      rw [hid, hread, min_assoc, min_self])
  let v₁ := v ∘ e.symm
  have hv₁ : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 1) v₁ :=
    (lower_respects_iff I X T hA hB hC v).mp hv
  have hag (d) : min (v₁ d) M = min (u (lowerIncl (by decide : 1 ≤ 2) d)) M := by
    simpa only [u₁, v₁, Function.comp_apply, Equiv.apply_symm_apply] using hvcap (e.symm d)
  refine ⟨splice u v₁, splice_respects (by decide : 1 ≤ 2) hu hv₁
    (fun d _ => hbound d) hag, ?_, splice_cap (by decide : 1 ≤ 2) hag⟩
  intro d
  by_cases hd : I.left.scheme.grade d.1 ≤ 1
  · have hd' : (carrier I X T hA hB hC).grade
        (donorAt I X T hA hB hC d).1 ≤ 1 :=
      (donor_grade I X T hA hB hC d).le.trans hd
    rw [splice_low u v₁ _ hd']
    let d₁ : I.left.scheme.below (Finset.univ, 1) :=
      ⟨d.1, Finset.subset_univ _, hd⟩
    have he : (⟨(donorAt I X T hA hB hC d).1,
        (donorAt I X T hA hB hC d).2.1, hd'⟩ :
        (carrier I X T hA hB hC).below (A, 1)) =
        e (GrowthOrderedBase.donorAt I X (by omega) d₁) := rfl
    change v (e.symm _) = p d
    rw [he, Equiv.symm_apply_apply]
    exact hvread d₁
  · rw [splice_high u v₁ _ (by simpa only [donor_grade] using hd), hread]
    apply min_eq_left
    apply hmax d
    have : I.left.scheme.grade d.1 ≤ 2 := d.2.2
    omega

/-- Arbitrary lawful donor prescription and target-local ambient, with an
active prescribed grade-two value. The maximal owner, chart, source-cut
prescription, admitted repair, and lower restoration are all constructed.
Every physical auxiliary has its own original-cap receipt, including unused
rungs and the long tips. Literal top is not excluded. -/
theorem active_donor_lift (hN : 2 < X.req.N)
    {p : I.left.scheme.below (Finset.univ, 2) → ExtOrd}
    {q : (carrier I X T hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, 2) p)
    (hq : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ) (hpos : ⊥ < γ)
    (hactive : ∃ d, I.left.scheme.grade d.1 = 2 ∧ γ < p d)
    (hag : ∀ d, min (q (donorAt I X T hA hB hC d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) r ∧
      (∀ d, r (donorAt I X T hA hB hC d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨d, hd, hpd⟩ := hactive
  have hn : 2 ≤ n + 1 := by simpa only [hd] using gradeC_le d.1
  obtain ⟨c₀, hc₀⟩ := I.left.complete (Finset.univ, 2)
    (Plan.mem_gradedPlan.mpr ⟨I.left.scheme.isPlan.domain_mem, by omega,
      by simpa only [Finset.card_univ, Fintype.card_fin] using hn⟩)
  obtain ⟨c, hc, hmax⟩ := AmbientGradeCharts.exists_maximizer hp
    ⟨⟨c₀, by rw [hc₀]; exact GradedLe.refl _⟩,
      hc₀⟩
  have hg : I.left.scheme.grade c.1 = 2 := congrArg Prod.snd hc
  have hci : I.left.scheme.cell c.1 = (Finset.univ, 2) := hc
  have hpc : γ < p c := hpd.trans_le (hmax d hd)
  obtain ⟨u, hu, hread, hcap, hbound⟩ :=
    owner_capped I X T hA hB hC hN c hci hg hp hq hγ hpos hpc hag
  have hM : SelfVis 2 (p c) := by simpa only [hg] using (hp.orderly c).symm
  obtain ⟨r, hr, hrr, hrc⟩ := restore I X T hA hB hC (by omega) hp hu hM hread hbound hmax
  exact ⟨r, hr, hrr, fun e => (cap_below (hrc e) hpc.le).trans (hcap e)⟩

end
end VaughtConjecture.Knight.GrowthPaddedDonorLift

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.GrowthPaddedPrivateRepair
section _Consolidated_004

/-! # Constructed owner-capped private repair on the installed growth successor

The three cuts remain distinct: the original external cap, the constructed
native grid cut, and the prescribed owner value. No alignment or replacement
source is supplied by the caller. The argument reuses
`LowOnlyPaddedPrivateRepair` with the actual growth private repair producer.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedPrivateRepair
open Transform Value ExtOrd CappedDonor Growth CanonicalPairedInverse
open GrowthPaddedSuccessor GrowthPaddedDecode GrowthPaddedCharts
open SharpWitnessComposition
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

theorem private_grade (d : I.right.scheme.below (Finset.univ, 2)) :
    (carrier I X T hA hB hC).grade (privateAt I X T hA hB hC d).1 =
      I.right.scheme.grade d.1 := by
  exact (congrArg Prod.snd (original_index I X T hA hB hC
    (I.rightFace.map d.1))).trans (congrArg Prod.snd (I.rightFace.index d.1))

/-- A supplied original owner identifies the actual private lower domain.
The final lifting theorem chooses a maximal such owner from the prescription. -/
theorem owner_capped
    (c : I.right.scheme.below (Finset.univ, 2))
    (hc : I.right.scheme.cell c.1 = (Finset.univ, 2)) (hg : I.right.scheme.grade c.1 = 2)
    {p : I.right.scheme.below (Finset.univ, 2) → ExtOrd}
    {q : (carrier I X T hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, 2) p)
    (hq : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ) (hpos : ⊥ < γ) (hactive : γ < p c)
    (hag : ∀ d, min (q (privateAt I X T hA hB hC d)) γ = min (p d) γ) :
    ∃ u, RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) u ∧
      (∀ d, u (privateAt I X T hA hB hC d) = min (p d) (p c)) ∧
      (∀ d, min (u d) γ = min (q d) γ) ∧ (∀ d, u d ≤ p c) := by
  classical
  obtain ⟨a, σ, H, hσ, hmax, hread⟩ := GrowthPaddedCharts.exists_chart I X T hA hB hC hq
  have hreach : γ ≤ H := by
    have he := hag c
    rw [min_eq_right hactive.le] at he
    exact (he.ge.trans (min_le_left _ _)).trans
      (hmax _ ((private_grade I X T hA hB hC c).trans hg))
  have hchart (d) : min (σ (source I X T hA hB hC a d.1)) γ = min (q d) γ := by
    rw [hread, min_assoc, min_eq_right hreach]
  obtain ⟨S, hS, he⟩ := a.property.2
  have hcanon : S.profile ∈
      CanonicalPairedProfiles.inventory (Field I.right.scheme I.left.scheme) 2 :=
    he.symm ▸ a.property.1
  have ha : (⟨S.profile, hcanon, S, hS, rfl⟩ : Catalogue X 2) = a := Subtype.ext he
  have hprivate (d : I.right.scheme.below (Finset.univ, 2)) :
      source I X T hA hB hC a (privateAt I X T hA hB hC d).1 = S.privateValues d.1 := by
    change source I X T hA hB hC a
      (original I X T hA hB hC (I.rightFace.map d.1)) = _
    rw [original_readback]
    change a.val (GrowthOrderedBase.field I (I.rightFace.map d.1)) = S.privateValues d.1
    rw [← he]
    exact GrowthOrderedBase.field_private I X T hS d.1
  let toEff := CellScheme.below.mono (D := I.right.scheme)
    (show GradedLe (I.right.scheme.cell c.1) (Finset.univ, 2) from by
      rw [hc]; exact GradedLe.refl _)
  let fromEff := CellScheme.below.mono (D := I.right.scheme)
    (show GradedLe (Finset.univ, 2) (I.right.scheme.cell c.1) from by
      rw [hc]; exact GradedLe.refl _)
  let s := (fun d : I.right.scheme.below (Finset.univ, 2) => S.privateValues d.1) ∘ toEff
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
  change grid 2 b = δ at hbδ
  subst δ
  have hb' : b ≤ 2 * Fintype.card (Field I.right.scheme I.left.scheme) + 1 := by
    have := Finset.mem_range.mp hb
    omega
  let v := fac.source ∘ fromEff
  have hv : RespectsSemanticsBelow I.right.rows (Finset.univ, 2) v := fac.lawful.mono _
  obtain ⟨w, hw, hwread, hwcap⟩ := private_source_repair I X T hA hB hC hS hcanon hb' hv
    (fun d => fac.prefix_eq (fromEff d))
  have hcap (d) : min (fac.outgoing (w d)) γ = min (q d) γ := by
    have hpre := hwcap d
    rw [ha] at hpre
    have hs : Short (I.right.scheme.grade c.1) (source I X T hA hB hC a d.1) := by
      simpa only [hg] using source_short I X T hA hB hC a d.1
    exact (AmbientGradeCharts.map_cap_agreement fac.witness.mono hpre fac.reaches).trans
      ((fac.caps _ hs).trans (hchart d))
  have hν : Witness (gTop 2) fac.outgoing := by simpa only [hg] using fac.witness
  refine ⟨fun d => fac.outgoing (w d),
    map_respects_of_positive_cap_agreement hw hq (fun d => d.2.2)
      (boundedMap_of_witness hν) (ne_of_gt hpos) hcap, ?_, hcap, fun _ => fac.bounded _⟩
  intro d
  exact (congrArg fac.outgoing (hwread d)).trans (fac.readback (fromEff d))

end
end VaughtConjecture.Knight.GrowthPaddedPrivateRepair

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.GrowthPaddedPrivateLift
section _Consolidated_005

/-! # Active positive-cap private lifting on the unchanged padded successor

Literal restoration uses the already-proved grade-one scope-raising lift.
The successor's bountifulness is neither assumed nor claimed here.
Adapted from `LowOnlyPaddedPrivateLift`; the predecessor lift and source fibre
are growth theorems, not LOW-family substitutions.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedPrivateLift
open Transform Value ExtOrd CappedDonor Growth
open GrowthPaddedSuccessor GrowthPaddedDecode GrowthPaddedCharts GrowthPaddedPrivateRepair
open GradeTailRestoration AmalgamationPlan
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

/-- Restore the entire private lower vector using the unchanged padded base.
Every lower auxiliary retains its owner cap; every upper locality target stays
unchanged. This is a proved restoration, not an input to the final endpoint. -/
theorem restore
    {p : I.right.scheme.below (Finset.univ, 2) → ExtOrd}
    {u : (carrier I X T hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, 2) p)
    (hu : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) u)
    {M : ExtOrd} (hM : SelfVis 2 M)
    (hread : ∀ d, u (privateAt I X T hA hB hC d) = min (p d) M)
    (hbound : ∀ d, u d ≤ M)
    (hmax : ∀ d, I.right.scheme.grade d.1 = 2 → p d ≤ M) :
    ∃ r, RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) r ∧
      (∀ d, r (privateAt I X T hA hB hC d) = p d) ∧
      ∀ d, min (r d) M = min (u d) M := by
  let e := lowerEquiv I X T hA hB hC
  let inc := CellScheme.below.mono (D := I.right.scheme)
    (show GradedLe (Finset.univ, 1) (Finset.univ, 2) from
      ⟨Finset.Subset.refl _, by omega⟩)
  let u₁ := fun d => u (lowerIncl (by decide : 1 ≤ 2) (e d))
  have hu₁ : RespectsSemanticsBelow (input I X T hA hB hC).lowerRows (A, 1) u₁ := by
    apply (lower_respects_iff I X T hA hB hC u₁).mpr
    have h := hu.mono (show GradedLe (A, 1) (A, 2) from
      ⟨Finset.Subset.refl _, by omega⟩)
    simpa only [u₁, e, Function.comp_def, Equiv.apply_symm_apply,
      lowerIncl, CellScheme.below.mono] using h
  have hid (d : I.right.scheme.below (Finset.univ, 1)) :
      lowerIncl (by decide : 1 ≤ 2)
        (e (GrowthOrderedBase.privateAt I X (by omega) d)) =
      privateAt I X T hA hB hC (inc d) := rfl
  obtain ⟨v, hv, hvread, hvcap⟩ := GrowthOrderedBase.private_lift I X T
    (by omega) hB hC (hp.mono (show GradedLe (Finset.univ, 1) (Finset.univ, 2) from
      ⟨Finset.Subset.refl _, by omega⟩)) hu₁
    (hM.mono (by decide : 1 ≤ 2)) (fun d => by
      change min (u (lowerIncl _ (e _))) M = min (p (inc d)) M
      rw [hid, hread, min_assoc, min_self])
  let v₁ := v ∘ e.symm
  have hv₁ : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 1) v₁ :=
    (lower_respects_iff I X T hA hB hC v).mp hv
  have hag (d) : min (v₁ d) M = min (u (lowerIncl (by decide : 1 ≤ 2) d)) M := by
    simpa only [u₁, v₁, Function.comp_apply, Equiv.apply_symm_apply] using hvcap (e.symm d)
  refine ⟨splice u v₁, splice_respects (by decide : 1 ≤ 2) hu hv₁
    (fun d _ => hbound d) hag, ?_, splice_cap (by decide : 1 ≤ 2) hag⟩
  intro d
  by_cases hd : I.right.scheme.grade d.1 ≤ 1
  · have hd' : (carrier I X T hA hB hC).grade
        (privateAt I X T hA hB hC d).1 ≤ 1 :=
      (private_grade I X T hA hB hC d).le.trans hd
    rw [splice_low u v₁ _ hd']
    let d₁ : I.right.scheme.below (Finset.univ, 1) :=
      ⟨d.1, Finset.subset_univ _, hd⟩
    have he : (⟨(privateAt I X T hA hB hC d).1,
        (privateAt I X T hA hB hC d).2.1, hd'⟩ :
        (carrier I X T hA hB hC).below (A, 1)) =
        e (GrowthOrderedBase.privateAt I X (by omega) d₁) := rfl
    change v (e.symm _) = p d
    rw [he, Equiv.symm_apply_apply]
    exact hvread d₁
  · rw [splice_high u v₁ _ (by simpa only [private_grade] using hd), hread]
    apply min_eq_left
    apply hmax d
    have : I.right.scheme.grade d.1 ≤ 2 := d.2.2
    omega

/-- Arbitrary lawful private prescription and target-local ambient, with an
active prescribed grade-two value. The maximal owner, chart, source-cut
prescription, admitted repair, and lower restoration are all constructed.
Every physical auxiliary has its own original-cap receipt, including unused
rungs and the long tips. Literal top is not excluded. -/
theorem active_private_lift
    {p : I.right.scheme.below (Finset.univ, 2) → ExtOrd}
    {q : (carrier I X T hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, 2) p)
    (hq : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ) (hpos : ⊥ < γ)
    (hactive : ∃ d, I.right.scheme.grade d.1 = 2 ∧ γ < p d)
    (hag : ∀ d, min (q (privateAt I X T hA hB hC d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) r ∧
      (∀ d, r (privateAt I X T hA hB hC d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨d, hd, hpd⟩ := hactive
  have hn : 2 ≤ J := by simpa only [hd] using gradeC_le d.1
  obtain ⟨c₀, hc₀⟩ := I.right.complete (Finset.univ, 2)
    (Plan.mem_gradedPlan.mpr ⟨I.right.scheme.isPlan.domain_mem, by omega,
      by simpa only [Finset.card_univ, Fintype.card_fin] using hn⟩)
  obtain ⟨c, hc, hmax⟩ := AmbientGradeCharts.exists_maximizer hp
    ⟨⟨c₀, by rw [hc₀]; exact GradedLe.refl _⟩,
      hc₀⟩
  have hg : I.right.scheme.grade c.1 = 2 := congrArg Prod.snd hc
  have hci : I.right.scheme.cell c.1 = (Finset.univ, 2) := hc
  have hpc : γ < p c := hpd.trans_le (hmax d hd)
  obtain ⟨u, hu, hread, hcap, hbound⟩ :=
    owner_capped I X T hA hB hC c hci hg hp hq hγ hpos hpc hag
  have hM : SelfVis 2 (p c) := by simpa only [hg] using (hp.orderly c).symm
  obtain ⟨r, hr, hrr, hrc⟩ := restore I X T hA hB hC hp hu hM hread hbound hmax
  exact ⟨r, hr, hrr, fun e => (cap_below (hrc e) hpc.le).trans (hcap e)⟩

end
end VaughtConjecture.Knight.GrowthPaddedPrivateLift

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.GrowthPaddedSupply
section _Consolidated_006

/-! # Independent physical section supply on the padded grade-two carrier

Long inherited ladder rows are handled by their actual rank tables. Only the
new grade-two leaves use short-row composition. No positive-cap transport is
used to obtain bottom supply. The owner-by-owner argument is adapted from
LowOnlyPaddedSupply and uses the growth terminal decoder and boundary theorem.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedSupply
open Transform Value ExtOrd CappedDonor Growth
open GrowthPaddedSuccessor GrowthPaddedDecode GrowthPaddedCharts
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

theorem decoded_lower (a : Catalogue X 2) {δ : ExtOrd → ExtOrd}
    (hδ : Witness (gTop 2) δ)
    (hreflect : ∀ f, δ (a.val f) = ⊥ → a.val f = ⊥)
    (horiginal : RespectsSemanticsBelow I.rows (A, 2)
      (fun d => δ (a.val (GrowthOrderedBase.field I d.1)))) :
    RespectsSemanticsBelow (input I X T hA hB hC).lowerRows (A, 2)
      (fun d => δ ((input I X T hA hB hC).predecessor a d.1)) := by
  let J := input I X T hA hB hC
  by_cases hz : δ J.ceiling = ⊥
  · have he (d) : δ (J.predecessor a d) = ⊥ :=
      le_bot_iff.mp ((hδ.mono (J.predecessor_bound a d)).trans_eq hz)
    change RespectsSemanticsBelow J.lowerRows (A, 2) (fun d => δ (J.predecessor a d.1))
    simp only [he]
    exact ⟨fun _ => (selfVis_bot _).symm, fun c => by
      simpa only [min_self] using TransformsTo.to_bot (J.lowerRows.E c.1),
      fun _ c _ _ => ⟨c, rfl, le_rfl⟩⟩
  · let f := fun i => δ (LadderScalarRendering.level
      (LadderScalarRendering.values (GrowthHigherSources.fields X 2 a)) J.ceiling i)
    apply RelativeLadderLayer.image_respects I.boundary I.rows J.one
      (GrowthOrderedBase.field I) (GrowthHigherSources.fields X 1)
      (GrowthOrderedBase.proper I hB hC)
      (baseAnchor X a) f
      (hδ.mono.comp (LadderScalarRendering.level_mono
        (LadderScalarRendering.values_bound (J.bounded a))))
      (by simp only [f, LadderScalarRendering.level_zero, hδ.bot])
    · intro i
      have hv := LadderScalarRendering.level_visible (J.visible a)
        ((J.grid_visible _ J.ceiling_mem).mono (by decide : 1 ≤ 2)) i
      have he := hδ.clause5
        (LadderScalarRendering.level (LadderScalarRendering.values (J.upper a)) J.ceiling i)
        1 (by rw [gTop_of_le (by decide : 1 ≤ 2)]; exact le_top) 1 le_rfl
      change SelfVis 1 (δ _)
      rw [hv] at he
      exact he.symm
    · intro i hi _
      have hp := LadderScalarRendering.level_pos
        (LadderScalarRendering.bot_not_values (GrowthHigherSources.fields X 2 a))
        (LadderScalarRendering.values_bound (J.bounded a))
        (fun h => hz (h ▸ hδ.bot)) hi
      rcases LadderScalarRendering.level_supported
          (LadderScalarRendering.values (GrowthHigherSources.fields X 2 a))
          J.ceiling i with he | he | he
      · exact (hp he).elim
      · obtain ⟨_, x, hx⟩ := LadderScalarRendering.mem_values.mp he
        intro h
        have hb := hreflect x ((congrArg δ hx).trans h)
        exact hp (hx.symm.trans hb)
      · exact fun h => hz (he ▸ h)
    · simpa only [f, baseAnchor_ranks, LadderScalarRendering.field_readback,
        GrowthHigherSources.fields] using horiginal

/-- Retained proper owners can have grade two or higher. Separation, rather
than a false global predecessor grade bound, identifies their domains. -/
theorem old_respects_iff (c : Cell (input I X T hA hB hC).lower)
    (p : (carrier I X T hA hB hC).below
      ((carrier I X T hA hB hC).cell (old I X T hA hB hC c)) → ExtOrd) :
    RespectsSemanticsBelow (rows I X T hA hB hC)
      ((carrier I X T hA hB hC).cell (old I X T hA hB hC c)) p ↔
    RespectsSemanticsBelow (input I X T hA hB hC).lowerRows
      ((input I X T hA hB hC).lower.cell c)
      (p ∘ SeparatedSourceLayerCarrier.ownerEquiv (input I X T hA hB hC).lower
        (LadderWeightedSuccessor.Input.Node (U := Catalogue X 2) (V := Empty))
        2 (by decide) hA (input I X T hA hB hC).separation c) := by
  let J := input I X T hA hB hC
  let e := SeparatedSourceLayerCarrier.ownerEquiv J.lower
    (LadderWeightedSuccessor.Input.Node (U := Catalogue X 2) (V := Empty))
    2 (by decide) hA J.separation c
  have hh := respects_iff_of_equiv e
    (fun d => (congrArg Prod.snd (SourceLayerCarrier.cell_toCell
      J.lower _ 2 (by decide) hA (.inl d.1))).symm)
    (fun d y => by simp only [e, CellScheme.scope,
      SeparatedSourceLayerCarrier.ownerEquiv_val, SourceLayerCarrier.cell_toCell,
      SourceLayerCarrier.index])
    (fun b d _ => (inherited_row I X T hA hB hC b.1 d).symm) (p ∘ e)
  simpa only [Function.comp_def, Equiv.apply_symm_apply] using hh.symm

theorem decoded_lawful (a : Catalogue X 2) {δ : ExtOrd → ExtOrd}
    (hδ : Witness (gTop 2) δ)
    (hreflect : ∀ f, δ (a.val f) = ⊥ → a.val f = ⊥)
    (horiginal : RespectsSemanticsBelow I.rows (A, 2)
      (fun d => δ (a.val (GrowthOrderedBase.field I d.1)))) :
    RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2)
      (fun d => δ (source I X T hA hB hC a d.1)) := by
  let J := input I X T hA hB hC
  have hs := source_lawful I X T hA hB hC a
  have hl := decoded_lower I X T hA hB hC a hδ hreflect horiginal
  apply SharpWitnessComposition.map_respects_of_short_or_local hs (fun d => d.2.2) hδ
  intro c
  obtain ⟨x, hx⟩ | ⟨b, hb⟩ := GrowthPaddedSuccessor.cell_cases I X T hA hB hC c.1
  · right
    have hxc : GradedLe (J.lower.cell x) (A, 2) := by
      simpa only [hx, SourceLayerCarrier.cell_toCell, SourceLayerCarrier.index] using c.2
    have hp : RespectsSemanticsBelow (rows I X T hA hB hC)
        ((carrier I X T hA hB hC).cell (old I X T hA hB hC x))
        (fun d => δ (source I X T hA hB hC a d.1)) := by
      apply (old_respects_iff I X T hA hB hC x _).mpr
      simpa only [Function.comp_def, SeparatedSourceLayerCarrier.ownerEquiv_val,
        LadderWeightedSuccessor.Input.source_old, CellScheme.below.mono] using hl.mono hxc
    rcases c with ⟨c, hc⟩
    dsimp only at hx
    subst c
    exact hp.locality ⟨_, GradedLe.refl _⟩
  · left
    have hgrade : (carrier I X T hA hB hC).grade c.1 = 2 := by
      rw [hb]; exact congrArg Prod.snd (leaf_index I X T hA hB hC b)
    rw [hgrade, hb]
    intro d
    rw [leaf_row]
    exact source_short I X T hA hB hC b d.1

/-- Terminal insertion reflects bottom on every represented field. The long
rungs use the resulting rank table, not short-row composition. -/
theorem exists_section {S : State I.right.scheme I.left.scheme}
    (hS : Admitted X 2 S) :
    ∃ w, RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) w ∧
      ∀ d : I.boundary.below (A, 2),
        w ⟨original I X T hA hB hC d.1, by rw [original_index]; exact d.2⟩ =
          S.profile (GrowthOrderedBase.field I d.1) := by
  obtain ⟨Q, hQ, hcanon, δ, hδ, hread, hreflect, _⟩ :=
    Growth.exists_supported_decoder X (by decide : 1 ≤ 2) hS
  let a : Catalogue X 2 := ⟨Q.profile, hcanon, Q, hQ, rfl⟩
  have horiginal : RespectsSemanticsBelow I.rows (A, 2)
      (fun d => δ (a.val (GrowthOrderedBase.field I d.1))) := by
    simpa only [a, hread] using GrowthHigherSources.boundary_lawful_at I X T hS
  refine ⟨_, decoded_lawful I X T hA hB hC a hδ hreflect horiginal, ?_⟩
  intro d
  change δ (source I X T hA hB hC a (original I X T hA hB hC d.1)) = _
  rw [original_readback]
  exact hread _

/-- Independent bottom-cap private supply, allowing literal top. -/
theorem private_bottom_supply
    {p : I.right.scheme.below (Finset.univ, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, 2) p) :
    ∃ w, RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) w ∧
      ∀ d, w (privateAt I X T hA hB hC d) = p d := by
  obtain ⟨S, hS, hr⟩ := T.private_bottom_state hp
  obtain ⟨w, hw, hread⟩ := exists_section I X T hA hB hC hS
  refine ⟨w, hw, fun d => ?_⟩
  have hd : GradedLe (I.boundary.cell (I.rightFace.map d.1)) (A, 2) := by
    refine ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _), ?_⟩
    exact (congrArg Prod.snd (I.rightFace.index d.1)).le.trans d.2.2
  exact (hread ⟨_, hd⟩).trans
    ((GrowthOrderedBase.field_private I X T hS d.1).trans (hr d))

/-- Donor supply uses the pre-activation donor fibre, independently of any
positive-cap transport or symmetry assertion about growth admission. -/
theorem donor_bottom_supply (hN : 2 < X.req.N)
    {p : I.left.scheme.below (Finset.univ, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, 2) p) :
    ∃ w, RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) w ∧
      ∀ d, w (donorAt I X T hA hB hC d) = p d := by
  obtain ⟨S, hS, hr⟩ := T.donor_bottom_state hN hp
  obtain ⟨w, hw, hread⟩ := exists_section I X T hA hB hC hS
  refine ⟨w, hw, fun d => ?_⟩
  have hd : GradedLe (I.boundary.cell (I.leftFace.map d.1)) (A, 2) := by
    refine ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _), ?_⟩
    exact (congrArg Prod.snd (I.leftFace.index d.1)).le.trans d.2.2
  exact (hread ⟨_, hd⟩).trans ((GrowthOrderedBase.field_donor I S d.1).trans (hr d))

end
end VaughtConjecture.Knight.GrowthPaddedSupply

end

end _Consolidated_006
