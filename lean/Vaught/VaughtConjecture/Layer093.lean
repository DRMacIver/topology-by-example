/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer009
public import VaughtConjecture.Layer029
public import VaughtConjecture.Layer076
public import VaughtConjecture.Layer084
public import VaughtConjecture.Layer089

/-!
# `VaughtConjecture.Layer093`

DAG-level consolidated bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.DonorSections
section _Consolidated_001

/-! # Sections of one mixed incidence: bottom caps and positive caps

The reviewer's task (2026-09-15, item 2): at a unique old controller, test a source refinement
that preserves the controller's own source order and retains the distinctions the selected
display erases, while adding the fresh reading; construct the incoming and outgoing faithful
witnesses explicitly, including clause 5; then prove bottom-cap sections for arbitrary lawful
prescribed old faces, not merely the selected display; if successful, test positive caps
against arbitrary lawful target-local ambients.

**The refinement is the controller's own row.**  At a mixed donor `D` the mixed row
(`MixedDonor.mixedSource`) is the donor's row itself on its old lower domain — so it preserves
the donor's source order and retains every distinction, in particular those the display's
capping erases — extended by the fresh reading, the visibility replacement of the donor's
reading of the representative at the requested offset.  Its incoming witnesses are the
receiver's own localities (`old_to_donor_locality`) and the self-visible constant at the fresh
cell (`fresh_to_donor_locality`); its outgoing witness for the selected display is the donor's
exact witness with clause 5 at the donor's grade (`mixed_transformsTo`).  At a unique old
controller the donor is the only candidate at its index, and the diagonal test of
`AdmissibleDonors` reduces to its admissibility (`unique_diagonal_iff`).

**Bottom-cap sections for arbitrary lawful old faces.**  For *every* respecting labelling `p`
of the donor's old lower domain — not only the display — the mixed row transforms to `p`
extended by the forced fresh reading `sectionFresh p` (the replacement at the donor's grade of
`p`'s capped value at the representative), capped at `p`'s value at the donor
(`section_transformsTo`, witness: the exact capped witness of `p`, clause 5 at the donor's
grade).  The forced reading is self-visible at every grade at most the requested offset
(`sectionFresh_selfVis`).  Hence every lawful section of any proper old sub-index extends,
through the receiver's own bottom-cap bountifulness, to a lawful old face and then to the mixed
carrier (`bottomCap_section`).

**Positive caps against arbitrary lawful ambients.**  Any labelling `q` of the mixed carrier
to which the mixed row transforms, capped at `q`'s value at the donor, reads the fresh cell,
capped at the donor, as the replacement of its own capped value at the representative
(`capped_fresh`, the analogue of `ReferenceOrbitRow.capped_orbit`).  Given such a `q` and a
lawful old face `p` agreeing with `q` under a cap `γ` self-visible at the donor's grade, the
repaired labelling — `p` on old cells, at the fresh cell the forced reading when it is strictly
below `p`'s donor value and otherwise the larger of that value and `q`'s fresh reading — agrees
with `q` under `γ` everywhere (`repairedFresh_agree`), is self-visible at the fresh grade
(`repairedFresh_selfVis`), and is a faithful capped target of the mixed row
(`repaired_transformsTo`).  This is the positive-cap completion at one mixed incidence: the
donor's locality, orderliness and the fresh cell's own locality.  It is not whole-domain
bountifulness: the carrier has one fresh cell and no intermediate mixed cells, and availability
toward mixed indices is the coverage obligation of `AdmissibleDonors`.

Two inequalities for capped replacement carry the case analysis: a value at least a
`K`-self-visible `γ` stays at least `γ` after replacement at threshold `K`
(`le_extVisibilityReplace_of_le`), and replacement respects agreement under such a `γ`
(`min_extVisibilityReplace_eq`).

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

/-! ## Capped visibility replacement -/

/-- **Replacement stays above a self-visible cap**: if `γ ≤ y` and `γ` is `K`-self-visible,
then `γ ≤ extVisibilityReplace y K m`. -/
theorem le_extVisibilityReplace_of_le {K m : ℕ} {y γ : ExtOrd} (hγ : SelfVis K γ) (hy : γ ≤ y) :
    γ ≤ extVisibilityReplace y K m := by
  rcases ExtOrd.cases y with rfl | rfl | ⟨β, rfl⟩
  · rw [extVisibilityReplace_bot]; exact hy
  · rw [extVisibilityReplace_top]; exact le_top
  · rcases ExtOrd.cases γ with rfl | rfl | ⟨c, rfl⟩
    · exact bot_le
    · exact absurd hy (not_top_le_ofOrd β)
    · have hc : K ≤ finitePart c := selfVis_ofOrd_iff.mp hγ
      have hcβ : c ≤ β := ofOrd_le_ofOrd.mp hy
      rw [extVisibilityReplace_ofOrd, ofOrd_le_ofOrd]
      unfold visibilityReplace
      split_ifs with hβ
      · unfold ordinalReplace
        rcases (limitPart_mono hcβ).lt_or_eq with hlt | heq
        · have h := limitPart_add_omega0_le hlt
          calc c = limitPart c + (finitePart c : Ordinal) := (decomposition c).symm
            _ ≤ limitPart c + Ordinal.omega0 :=
                add_le_add_right (Ordinal.natCast_lt_omega0 _).le _
            _ ≤ limitPart β := h
            _ ≤ limitPart β + (m : Ordinal) := le_self_add
        · exfalso
          have h1 : limitPart c + (finitePart c : Ordinal) ≤
              limitPart c + (finitePart β : Ordinal) := by
            rw [decomposition c, heq, decomposition β]
            exact hcβ
          have h2 : finitePart c ≤ finitePart β := by
            exact_mod_cast (add_le_add_iff_left _).mp h1
          omega
      · exact hcβ

/-- **Replacement respects agreement under a self-visible cap.** -/
theorem min_extVisibilityReplace_eq {K m : ℕ} {y y' γ : ExtOrd} (hγ : SelfVis K γ)
    (h : min y γ = min y' γ) :
    min (extVisibilityReplace y K m) γ = min (extVisibilityReplace y' K m) γ := by
  rcases le_or_gt γ y with hy | hy
  · rcases le_or_gt γ y' with hy' | hy'
    · rw [min_eq_right (le_extVisibilityReplace_of_le hγ hy),
        min_eq_right (le_extVisibilityReplace_of_le hγ hy')]
    · rw [min_eq_right hy, min_eq_left hy'.le] at h
      exact absurd hy' (not_lt.mpr h.le)
  · rw [min_eq_left hy.le] at h
    rcases le_or_gt γ y' with hy' | hy'
    · rw [min_eq_right hy'] at h
      exact absurd hy (not_lt.mpr h.ge)
    · rw [min_eq_left hy'.le] at h
      rw [h]

private theorem min_min_right_distrib (a b γ : ExtOrd) :
    min (min a b) γ = min (min a γ) (min b γ) := by
  rcases le_total a b with h | h
  · rw [min_eq_left h, min_eq_left (min_le_min_right γ h)]
  · rw [min_eq_right h, min_eq_right (min_le_min_right γ h)]

namespace ReferenceContext

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
  {reqs : List BlockRequest} {C : ReferenceContext R t reqs} {i : Fin reqs.length}

/-! ## A unique old controller -/

/-- **At a unique old controller the diagonal test is admissibility**: the only coindexed cell
is the controller itself. -/
theorem unique_diagonal_iff (g₀ : ℕ) {BJ : Finset (Fin C.m) × ℕ}
    (c : C.p₀.scheme.scheme.below BJ)
    (huniq : ∀ w : C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell c.1),
      C.p₀.scheme.scheme.cell w.1 = C.p₀.scheme.scheme.cell c.1 → w.1 = c.1) :
    (∃ w : C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell c.1),
      C.p₀.scheme.scheme.cell w.1 = C.p₀.scheme.scheme.cell c.1 ∧
        C.pool i g₀ BJ (CellScheme.below.incl c w) ∧
        C.p₀.scheme.rows.E c.1 ⟨c.1, GradedLe.refl _⟩ ≤ C.p₀.scheme.rows.E c.1 w) ↔
      C.Admissible i g₀ c.1 := by
  constructor
  · rintro ⟨w, hw, ha, -⟩
    have h : w.1 = c.1 := huniq w hw
    change C.Admissible i g₀ w.1 at ha
    rw [h] at ha
    exact ha
  · intro h
    exact ⟨⟨c.1, GradedLe.refl _⟩, rfl, h, le_rfl⟩

namespace MixedDonor

variable (D : C.MixedDonor i)

/-! ## The forced fresh reading under an arbitrary lawful old face -/

/-- **The forced fresh reading** under a labelling `p` of the donor's lower domain: the
replacement, at the donor's grade with the requested offset, of `p`'s capped value at the
representative. -/
noncomputable def sectionFresh (p : D.Old → ExtOrd) : ExtOrd :=
  extVisibilityReplace (min (p D.rep) (p D.owner)) (C.p₀.scheme.scheme.grade D.cell)
    reqs[i.val].offset

/-- The forced reading is at most `p`'s value at the donor. -/
theorem sectionFresh_le (p : D.Old → ExtOrd) (hvis : SelfVis (C.p₀.scheme.scheme.grade D.cell)
    (p D.owner)) : D.sectionFresh p ≤ p D.owner :=
  extVisibilityReplace_le_of_le_selfVis D.offset_le hvis (min_le_right _ _)

/-- The forced reading is self-visible at every grade at most the requested offset. -/
theorem sectionFresh_selfVis (p : D.Old → ExtOrd) {g₀ : ℕ} (hg₀ : g₀ ≤ reqs[i.val].offset) :
    SelfVis g₀ (D.sectionFresh p) := by
  unfold sectionFresh
  rcases ExtOrd.cases (min (p D.rep) (p D.owner)) with h | h | ⟨β, h⟩ <;> rw [h]
  · exact extVisibilityReplace_bot _ _
  · exact extVisibilityReplace_top _ _
  · rw [extVisibilityReplace_ofOrd, selfVis_ofOrd_iff]
    unfold visibilityReplace
    split_ifs with hβ
    · unfold ordinalReplace
      rw [finitePart_limitPart_add_nat]
      exact hg₀
    · exact hg₀.trans (D.offset_le.trans (not_lt.mp hβ))

/-- **The outgoing witness for an arbitrary lawful old face**: the mixed row transforms to `p`
extended by the forced fresh reading, capped at `p`'s value at the donor.  The witness is the
exact capped witness of `p`; clause 5 is applied at the donor's grade, where the suppressor is
`⊤`. -/
theorem section_transformsTo (p : D.Old → ExtOrd)
    (hp : RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p)
    (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell) :
    TransformsTo (Sum.elim (fun d : D.Old => C.p₀.scheme.scheme.grade d.1) (fun _ => g₀))
      D.mixedSource (fun x => min (Sum.elim p (fun _ => D.sectionFresh p) x) (p D.owner)) := by
  have hloc : TransformsTo (fun d : D.Old => C.p₀.scheme.scheme.grade d.1)
      (C.p₀.scheme.rows.E D.cell) (fun d => min (p d) (p D.owner)) := hp.locality D.owner
  obtain ⟨τ, hτ, -, hread⟩ : ∃ τ : ExtOrd → ExtOrd,
      Witness (gTop (C.p₀.scheme.scheme.grade D.cell)) τ ∧ (∀ x, τ x ≤ p D.owner) ∧
      ∀ d : D.Old, τ (C.p₀.scheme.rows.E D.cell d) = min (p d) (p D.owner) :=
    exists_bounded_exact_capped_witness (c := D.owner) (p := p) (fun d => d.2.2)
      (hp.orderly D.owner).symm hloc
  apply hτ.transformsTo
  intro x
  rcases x with d | u
  · change min (p d) (p D.owner) = min (τ (D.mixedSource (Sum.inl d)))
      (gTop (C.p₀.scheme.scheme.grade D.cell) (C.p₀.scheme.scheme.grade d.1))
    rw [mixedSource_old, gTop_of_le (show C.p₀.scheme.scheme.grade d.1 ≤
      C.p₀.scheme.scheme.grade D.cell from d.2.2), min_top_right, hread]
  · change min (D.sectionFresh p) (p D.owner) = min (τ (D.mixedSource (Sum.inr ())))
      (gTop (C.p₀.scheme.scheme.grade D.cell) g₀)
    rw [gTop_of_le hg₀, min_top_right, mixedSource_fresh, hτ.clause5 _ _
      (by rw [gTop_of_le le_rfl]; exact le_top) _ D.offset_le, hread D.rep]
    exact min_eq_left (D.sectionFresh_le p (hp.orderly D.owner).symm)

/-- **Bottom-cap sections for arbitrary lawful prescribed old faces**: every respecting
labelling of a proper old sub-index of the donor extends, through the receiver's own
bottom-cap bountifulness, to a respecting labelling of the donor's lower domain, which the
mixed row carries to the mixed carrier with the forced fresh reading. -/
theorem bottomCap_section (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell)
    {CI : Finset (Fin C.m) × ℕ} (hCI : CI ∈ Plan.gradedPlan C.p₀.scheme.scheme.plan)
    (hle : GradedLe CI (C.p₀.scheme.scheme.cell D.cell)) (hne : CI ≠ C.p₀.scheme.scheme.cell D.cell)
    (p : C.p₀.scheme.scheme.below CI → ExtOrd)
    (hp : RespectsSemanticsBelow C.p₀.scheme.rows CI p) :
    ∃ p' : D.Old → ExtOrd,
      RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p' ∧
      (∀ d : C.p₀.scheme.scheme.below CI, p' (CellScheme.below.mono hle d) = p d) ∧
      TransformsTo (Sum.elim (fun d : D.Old => C.p₀.scheme.scheme.grade d.1) (fun _ => g₀))
        D.mixedSource
        (fun x => min (Sum.elim p' (fun _ => D.sectionFresh p') x) (p' D.owner)) := by
  obtain ⟨p', hp', -, hres⟩ := C.p₀.scheme.bountiful CI _ hCI
    (C.p₀.scheme.scheme.cell_mem D.cell) hle hne p (fun _ => ⊥) ⊥ hp (respectsBelow_bot _ _)
    (extVisibilityReplace_bot _ _) (fun _ => by rw [min_eq_right bot_le, min_eq_right bot_le])
  exact ⟨p', hp', hres, D.section_transformsTo p' hp' g₀ hg₀⟩

/-! ## Positive caps against arbitrary lawful ambients -/

/-- **Every faithful capped target of the mixed row reads the fresh cell by the replacement
equation** (the analogue of `ReferenceOrbitRow.capped_orbit`): capped at the donor, the fresh
reading is the replacement of the target's capped value at the representative. -/
theorem capped_fresh (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell)
    (q : D.Old ⊕ Unit → ExtOrd)
    (hvis : SelfVis (C.p₀.scheme.scheme.grade D.cell) (q (Sum.inl D.owner)))
    (hloc : TransformsTo (Sum.elim (fun d : D.Old => C.p₀.scheme.scheme.grade d.1) (fun _ => g₀))
      D.mixedSource (fun x => min (q x) (q (Sum.inl D.owner)))) :
    min (q (Sum.inr ())) (q (Sum.inl D.owner)) =
      extVisibilityReplace (min (q (Sum.inl D.rep)) (q (Sum.inl D.owner)))
        (C.p₀.scheme.scheme.grade D.cell) reqs[i.val].offset := by
  have hmax : ∀ x : D.Old ⊕ Unit,
      Sum.elim (fun d : D.Old => C.p₀.scheme.scheme.grade d.1) (fun _ : Unit => g₀) x ≤
        C.p₀.scheme.scheme.grade D.cell := by
    intro x
    rcases x with d | u
    · exact d.2.2
    · exact hg₀
  obtain ⟨τ, hτ, -, hread⟩ : ∃ τ : ExtOrd → ExtOrd,
      Witness (gTop (C.p₀.scheme.scheme.grade D.cell)) τ ∧
      (∀ x, τ x ≤ q (Sum.inl D.owner)) ∧
      ∀ d, τ (D.mixedSource d) = min (q d) (q (Sum.inl D.owner)) :=
    exists_bounded_exact_capped_witness hmax hvis hloc
  have hnew := hread (Sum.inr ())
  have href := hread (Sum.inl D.rep)
  rw [mixedSource_fresh, hτ.clause5 _ (C.p₀.scheme.scheme.grade D.cell)
    (by rw [gTop_of_le le_rfl]; exact le_top) _ D.offset_le] at hnew
  rw [mixedSource_old] at href
  rw [href] at hnew
  exact hnew.symm

/-- **The repaired fresh reading** for a positive cap: the forced reading when it is strictly
below `p`'s donor value, otherwise the larger of that value and the ambient's fresh reading. -/
noncomputable def repairedFresh (p : D.Old → ExtOrd) (F : ExtOrd) : ExtOrd :=
  if D.sectionFresh p < p D.owner then D.sectionFresh p else max (p D.owner) F

/-- The repaired labelling is a faithful capped target of the mixed row (for any ambient fresh
reading). -/
theorem repaired_transformsTo (p : D.Old → ExtOrd)
    (hp : RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p)
    (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell) (F : ExtOrd) :
    TransformsTo (Sum.elim (fun d : D.Old => C.p₀.scheme.scheme.grade d.1) (fun _ => g₀))
      D.mixedSource
      (fun x => min (Sum.elim p (fun _ => D.repairedFresh p F) x) (p D.owner)) := by
  have h := D.section_transformsTo p hp g₀ hg₀
  convert h using 1
  funext x
  rcases x with d | u
  · rfl
  · change min (D.repairedFresh p F) (p D.owner) = min (D.sectionFresh p) (p D.owner)
    unfold repairedFresh
    split_ifs with hlt
    · rfl
    · have heq : D.sectionFresh p = p D.owner :=
        le_antisymm (D.sectionFresh_le p (hp.orderly D.owner).symm) (not_lt.mp hlt)
      rw [heq, min_eq_right (le_max_left _ _), min_self]

/-- The repaired fresh reading is self-visible at the fresh grade. -/
theorem repairedFresh_selfVis (p : D.Old → ExtOrd)
    (hp : RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p)
    {g₀ : ℕ} (hg₀ : g₀ ≤ reqs[i.val].offset) {F : ExtOrd} (hF : SelfVis g₀ F) :
    SelfVis g₀ (D.repairedFresh p F) := by
  unfold repairedFresh
  split_ifs
  · exact D.sectionFresh_selfVis p hg₀
  · rcases le_total (p D.owner) F with h | h
    · rw [max_eq_right h]; exact hF
    · rw [max_eq_left h]
      have hK : SelfVis (C.p₀.scheme.scheme.grade D.cell) (p D.owner) := (hp.orderly D.owner).symm
      exact hK.mono (hg₀.trans D.offset_le)

/-- **Positive-cap agreement**: for a lawful ambient `q` of the mixed carrier and a lawful old
face `p` agreeing with `q` under a cap `γ` self-visible at the donor's grade, the repaired
fresh reading agrees with `q`'s fresh reading under `γ`. -/
theorem repairedFresh_agree (g₀ : ℕ) (hg₀ : g₀ ≤ reqs[i.val].offset) {γ : ExtOrd}
    (hγ : SelfVis (C.p₀.scheme.scheme.grade D.cell) γ) (p : D.Old → ExtOrd)
    (hp : RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p)
    (q : D.Old ⊕ Unit → ExtOrd)
    (hqvis : SelfVis (C.p₀.scheme.scheme.grade D.cell) (q (Sum.inl D.owner)))
    (hloc : TransformsTo (Sum.elim (fun d : D.Old => C.p₀.scheme.scheme.grade d.1) (fun _ => g₀))
      D.mixedSource (fun x => min (q x) (q (Sum.inl D.owner))))
    (hagree : ∀ d : D.Old, min (q (Sum.inl d)) γ = min (p d) γ) :
    min (D.repairedFresh p (q (Sum.inr ()))) γ = min (q (Sum.inr ())) γ := by
  have hE := D.capped_fresh g₀ (hg₀.trans D.offset_le) q hqvis hloc
  have hφ : D.sectionFresh p = extVisibilityReplace (min (p D.rep) (p D.owner))
      (C.p₀.scheme.scheme.grade D.cell) reqs[i.val].offset := rfl
  have hy : min (min (p D.rep) (p D.owner)) γ =
      min (min (q (Sum.inl D.rep)) (q (Sum.inl D.owner))) γ := by
    rw [min_min_right_distrib, ← hagree D.rep, ← hagree D.owner, ← min_min_right_distrib]
  have hRγ : min (D.sectionFresh p) γ = min (extVisibilityReplace
      (min (q (Sum.inl D.rep)) (q (Sum.inl D.owner))) (C.p₀.scheme.scheme.grade D.cell)
      reqs[i.val].offset) γ := by
    rw [hφ]
    exact min_extVisibilityReplace_eq hγ hy
  have ho : min (p D.owner) γ = min (q (Sum.inl D.owner)) γ := (hagree D.owner).symm
  have hφle : D.sectionFresh p ≤ p D.owner := D.sectionFresh_le p (hp.orderly D.owner).symm
  -- below the cap the donor values agree and so do the capped representative values
  have hlow : q (Sum.inl D.owner) < γ → p D.owner = q (Sum.inl D.owner) ∧
      min (p D.rep) (p D.owner) = min (q (Sum.inl D.rep)) (q (Sum.inl D.owner)) := by
    intro hlt
    have ho' : p D.owner = q (Sum.inl D.owner) := by
      rw [min_eq_left hlt.le] at ho
      rcases le_or_gt (p D.owner) γ with h | h
      · rw [min_eq_left h] at ho; exact ho
      · rw [min_eq_right h.le] at ho
        exact absurd hlt (not_lt.mpr ho.le)
    refine ⟨ho', ?_⟩
    have hr := hagree D.rep
    have hoγ : p D.owner ≤ γ := ho' ▸ hlt.le
    calc min (p D.rep) (p D.owner) = min (min (p D.rep) γ) (p D.owner) := by
          rw [min_assoc, min_eq_right hoγ]
      _ = min (min (q (Sum.inl D.rep)) γ) (p D.owner) := by rw [hr]
      _ = min (q (Sum.inl D.rep)) (p D.owner) := by rw [min_assoc, min_eq_right hoγ]
      _ = min (q (Sum.inl D.rep)) (q (Sum.inl D.owner)) := by rw [ho']
  unfold repairedFresh
  split_ifs with hlt
  · rcases le_or_gt γ (q (Sum.inl D.owner)) with h | h
    · calc min (D.sectionFresh p) γ = _ := hRγ
        _ = min (min (q (Sum.inr ())) (q (Sum.inl D.owner))) γ := by rw [hE]
        _ = min (q (Sum.inr ())) γ := by rw [min_assoc, min_eq_right h]
    · obtain ⟨ho', hyy⟩ := hlow h
      have hF : q (Sum.inr ()) = D.sectionFresh p := by
        have h1 : min (q (Sum.inr ())) (q (Sum.inl D.owner)) = D.sectionFresh p := by
          rw [hE, ← hyy, ← hφ]
        rcases le_or_gt (q (Sum.inr ())) (q (Sum.inl D.owner)) with hFo | hFo
        · rw [min_eq_left hFo] at h1; exact h1
        · rw [min_eq_right hFo.le] at h1
          have : D.sectionFresh p < q (Sum.inl D.owner) := ho' ▸ hlt
          exact absurd this (not_lt.mpr h1.le)
      rw [hF]
  · have hφo : D.sectionFresh p = p D.owner := le_antisymm hφle (not_lt.mp hlt)
    rcases le_or_gt γ (q (Sum.inl D.owner)) with h | h
    · have hγo : γ ≤ p D.owner := by
        have h' := ho
        rw [min_eq_right h] at h'
        exact min_eq_right_iff.mp h'
      have hFγ : γ ≤ q (Sum.inr ()) := by
        have h1 : min (extVisibilityReplace (min (q (Sum.inl D.rep)) (q (Sum.inl D.owner)))
            (C.p₀.scheme.scheme.grade D.cell) reqs[i.val].offset) γ = γ := by
          rw [← hRγ, hφo, min_eq_right hγo]
        have h2 := min_eq_right_iff.mp h1
        have h3 : extVisibilityReplace (min (q (Sum.inl D.rep)) (q (Sum.inl D.owner)))
            (C.p₀.scheme.scheme.grade D.cell) reqs[i.val].offset ≤ q (Sum.inr ()) := by
          rw [← hE]; exact min_le_left _ _
        exact h2.trans h3
      rw [min_eq_right (hγo.trans (le_max_left _ _)), min_eq_right hFγ]
    · obtain ⟨ho', hyy⟩ := hlow h
      have hFo : p D.owner ≤ q (Sum.inr ()) := by
        have h1 : min (q (Sum.inr ())) (q (Sum.inl D.owner)) = q (Sum.inl D.owner) := by
          rw [hE, ← hyy, ← hφ, hφo, ho']
        rw [ho']
        exact min_eq_right_iff.mp h1
      rw [max_eq_right hFo]

end MixedDonor

end ReferenceContext

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.PrescribedFreshFace
section _Consolidated_002

/-! # Prescribed fresh faces: the exact simultaneous-section criterion at one incidence

The reviewer's task (2026-09-15): prove the exact simultaneous-section criterion at the single
incidence — prescribed old-face labels **and a fixed fresh label** — first at bottom cap, then
against an arbitrary lawful ambient at the original cap; derive the required fresh readback
equation at the actual donor cap; construct the constrained old completion when possible;
distinguish necessary from sufficient compatibility; keep the rows frozen.  The qualification
driving it: when the prescribed face already contains the fresh cell, its value may not be
repaired, and agreement below the ambient cap alone does not suffice.

**The criterion** (`simultaneous_iff`).  For a lawful labelling `p` of the donor's lower domain
and a fixed fresh label `φ`, the mixed row transforms to `(p, φ)` capped at `p`'s donor value
**iff** `min φ (p owner) = sectionFresh p`: the fresh label, capped at the donor, must equal the
forced reading.  Necessity is `capped_fresh`; sufficiency is `section_transformsTo`.  So the
literal fresh label is admitted exactly when it is the forced reading, or exceeds the donor
value while the forced reading equals it.

**At the actual donor cap** (`sectionFresh_label`, `readback_at_donor_cap`,
`prescribed_eq_value_of_lt`): with the receiver's labels the forced reading is the requested
value, so the equation is `min φ (label donor) = value`; when the requested value is strictly
below the donor's label, the only admissible fresh label is the requested value itself.

**Agreement is not enough** (`agreement_insufficient`).  A fresh label whose capped value is
not the requested value agrees with the selected display under every cap at most both, yet
admits no simultaneous section with the actual labels.  Repairing it is what `DonorSections`
did; with the fresh cell prescribed, that repair is unavailable.

**Bottom cap on a proper old sub-index** (`bottomCap_prescribed_iff`): a lawful section of a
proper old sub-index together with a fixed fresh label extends to the incidence iff some
lawful old completion satisfies the criterion — necessary and sufficient, but not checkable on
the prescribed data alone, because the donor value and the representative's value are
completed, not prescribed.

**The constrained old completion** (`constrained_completion`, sufficient).  If a lawful old
ambient `q` on the donor's lower domain satisfies the criterion with `φ`, and the prescribed
sub-index face agrees with `q` under a cap `γ`, self-visible at the donor's grade and
**strictly above `q`'s donor value**, then the receiver's own positive-cap bountifulness
supplies a lawful completion agreeing with `q` under `γ`; the strict inequality pins the donor
value and the capped representative value, so the criterion transfers.  This uses the frozen
old rows only.

**Against an arbitrary lawful ambient at the original cap** (`positiveCap_prescribed_iff`,
`positiveCap_constrained_completion`).  For an ambient `(qo, F)` of the carrier that is a
faithful capped target, a cap `γ`, and prescribed data agreeing with it under `γ`, a lawful
completion agreeing with the ambient under `γ` and carrying the literal `φ` exists iff some
lawful old completion agreeing with `qo` under `γ` satisfies the criterion (necessary and
sufficient); and it exists whenever `γ` is strictly above the ambient's donor value
(sufficient).  When the cap is at most the ambient's donor value, agreement leaves the donor
value free above the cap, and the criterion is a genuine additional condition — this is where
agreement below the cap does not suffice.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

namespace ReferenceContext

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
  {reqs : List BlockRequest} {C : ReferenceContext R t reqs} {i : Fin reqs.length}

namespace MixedDonor

variable (D : C.MixedDonor i)

/-- **A simultaneous section**: prescribed old-face labels `p` and a fixed fresh label `φ`, as a
faithful capped target of the mixed row at fresh grade `g₀`. -/
def SimultaneousSection (p : D.Old → ExtOrd) (φ : ExtOrd) (g₀ : ℕ) : Prop :=
  TransformsTo (Sum.elim (fun d : D.Old => C.p₀.scheme.scheme.grade d.1) (fun _ => g₀))
    D.mixedSource (fun x => min (Sum.elim p (fun _ => φ) x) (p D.owner))

/-- **The exact criterion**: a lawful old face and a fixed fresh label form a simultaneous
section iff the fresh label capped at the donor is the forced reading. -/
theorem simultaneous_iff (p : D.Old → ExtOrd)
    (hp : RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p)
    (φ : ExtOrd) (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell) :
    D.SimultaneousSection p φ g₀ ↔ min φ (p D.owner) = D.sectionFresh p := by
  constructor
  · intro h
    exact D.capped_fresh g₀ hg₀ (Sum.elim p (fun _ => φ)) (hp.orderly D.owner).symm h
  · intro h
    have hs := D.section_transformsTo p hp g₀ hg₀
    unfold SimultaneousSection
    convert hs using 1
    funext x
    rcases x with d | u
    · rfl
    · change min φ (p D.owner) = min (D.sectionFresh p) (p D.owner)
      rw [h, min_eq_left (D.sectionFresh_le p (hp.orderly D.owner).symm)]

/-! ## At the actual donor cap -/

include D in
/-- Under the receiver's labels the forced reading is the requested value. -/
theorem sectionFresh_label (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block) :
    D.sectionFresh (fun d => C.p₀.label d.1) = ofOrd reqs[i.val].value := by
  have hr := List.getElem_mem i.isLt
  unfold sectionFresh
  change extVisibilityReplace (min (C.p₀.label (C.repBase reqs[i.val].block)) (C.p₀.label D.cell))
    (C.p₀.scheme.scheme.grade D.cell) reqs[i.val].offset = _
  rw [min_eq_left D.rep_le_label, C.rep_label _ hr]
  exact extVisibilityReplace_rep (hblocks _ hr) D.rep_off_lt

/-- **The required fresh readback equation at the actual donor cap**: with the receiver's
labels, a fixed fresh label forms a simultaneous section iff its value capped at the donor's
label is the requested value. -/
theorem readback_at_donor_cap (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block) (φ : ExtOrd)
    (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell) :
    D.SimultaneousSection (fun d => C.p₀.label d.1) φ g₀ ↔
      min φ (C.p₀.label D.cell) = ofOrd reqs[i.val].value := by
  rw [D.simultaneous_iff _ (C.p₀.respects.toBelow _) φ g₀ hg₀, D.sectionFresh_label hblocks]
  exact Iff.rfl

/-- When the requested value is strictly below the donor's label, the requested value is the
only admissible fixed fresh label. -/
theorem prescribed_eq_value_of_lt (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block)
    (hlt : ofOrd reqs[i.val].value < C.p₀.label D.cell) (φ : ExtOrd)
    (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell) :
    D.SimultaneousSection (fun d => C.p₀.label d.1) φ g₀ ↔ φ = ofOrd reqs[i.val].value := by
  rw [D.readback_at_donor_cap hblocks φ g₀ hg₀]
  constructor
  · intro h
    rcases le_or_gt φ (C.p₀.label D.cell) with hle | hgt
    · rwa [min_eq_left hle] at h
    · rw [min_eq_right hgt.le] at h
      exact absurd hlt (not_lt.mpr h.le)
  · intro h
    rw [h, min_eq_left hlt.le]

/-- **Agreement below a cap does not suffice**: a fixed fresh label whose capped value is not
the requested value agrees with the selected display under every cap at most both, yet admits
no simultaneous section with the actual labels. -/
theorem agreement_insufficient (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block) (φ : ExtOrd)
    (hφ : min φ (C.p₀.label D.cell) ≠ ofOrd reqs[i.val].value)
    (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell) :
    ¬ D.SimultaneousSection (fun d => C.p₀.label d.1) φ g₀ ∧
      ∀ γ : ExtOrd, γ ≤ φ → γ ≤ ofOrd reqs[i.val].value →
        min φ γ = min (ofOrd reqs[i.val].value) γ := by
  refine ⟨fun h => hφ ((D.readback_at_donor_cap hblocks φ g₀ hg₀).mp h), ?_⟩
  intro γ h1 h2
  rw [min_eq_right h1, min_eq_right h2]

/-! ## Bottom cap on a proper old sub-index -/

/-- **The bottom-cap criterion for prescribed data on a proper old sub-index**: a lawful
section `p` of a proper old sub-index and a fixed fresh label extend to a simultaneous section
iff some lawful old completion of `p` satisfies the criterion. -/
theorem bottomCap_prescribed_iff (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell)
    {CI : Finset (Fin C.m) × ℕ} (hle : GradedLe CI (C.p₀.scheme.scheme.cell D.cell))
    (p : C.p₀.scheme.scheme.below CI → ExtOrd) (φ : ExtOrd) :
    (∃ p' : D.Old → ExtOrd,
      RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p' ∧
      (∀ d : C.p₀.scheme.scheme.below CI, p' (CellScheme.below.mono hle d) = p d) ∧
      D.SimultaneousSection p' φ g₀) ↔
    ∃ p' : D.Old → ExtOrd,
      RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p' ∧
      (∀ d : C.p₀.scheme.scheme.below CI, p' (CellScheme.below.mono hle d) = p d) ∧
      min φ (p' D.owner) = D.sectionFresh p' := by
  constructor
  · rintro ⟨p', hp', hres, hs⟩
    exact ⟨p', hp', hres, (D.simultaneous_iff p' hp' φ g₀ hg₀).mp hs⟩
  · rintro ⟨p', hp', hres, hs⟩
    exact ⟨p', hp', hres, (D.simultaneous_iff p' hp' φ g₀ hg₀).mpr hs⟩

/-! ## The constrained old completion -/

/-- Under a cap strictly above `q`'s donor value, agreement with `q` under the cap pins the
donor value and the capped representative value, hence the forced reading. -/
theorem sectionFresh_eq_of_agree {p q : D.Old → ExtOrd} {γ : ExtOrd}
    (hlt : q D.owner < γ) (hagree : ∀ d, min (p d) γ = min (q d) γ) :
    p D.owner = q D.owner ∧ D.sectionFresh p = D.sectionFresh q := by
  have ho : p D.owner = q D.owner := by
    have h := hagree D.owner
    rw [min_eq_left hlt.le] at h
    rcases le_or_gt (p D.owner) γ with hp | hp
    · rw [min_eq_left hp] at h; exact h
    · rw [min_eq_right hp.le] at h
      exact absurd hlt (not_lt.mpr h.le)
  refine ⟨ho, ?_⟩
  have hoγ : p D.owner ≤ γ := ho ▸ hlt.le
  unfold sectionFresh
  congr 1
  calc min (p D.rep) (p D.owner) = min (min (p D.rep) γ) (p D.owner) := by
        rw [min_assoc, min_eq_right hoγ]
    _ = min (min (q D.rep) γ) (p D.owner) := by rw [hagree D.rep]
    _ = min (q D.rep) (p D.owner) := by rw [min_assoc, min_eq_right hoγ]
    _ = min (q D.rep) (q D.owner) := by rw [ho]

/-- **The constrained old completion (sufficient)**: if a lawful old ambient `q` satisfies the
criterion with the fixed fresh label, and a lawful section of a proper old sub-index agrees
with `q` under a cap self-visible at the donor's grade and strictly above `q`'s donor value,
then the receiver's own positive-cap bountifulness completes it, agreeing with `q` under the
cap, and the completion carries the literal fresh label.  The rows are frozen. -/
theorem constrained_completion (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell)
    {CI : Finset (Fin C.m) × ℕ} (hCI : CI ∈ Plan.gradedPlan C.p₀.scheme.scheme.plan)
    (hle : GradedLe CI (C.p₀.scheme.scheme.cell D.cell)) (hne : CI ≠ C.p₀.scheme.scheme.cell D.cell)
    (p : C.p₀.scheme.scheme.below CI → ExtOrd)
    (hp : RespectsSemanticsBelow C.p₀.scheme.rows CI p)
    (q : D.Old → ExtOrd)
    (hq : RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) q)
    (φ : ExtOrd) (hqφ : min φ (q D.owner) = D.sectionFresh q)
    {γ : ExtOrd} (hγ : SelfVis (C.p₀.scheme.scheme.grade D.cell) γ) (hlt : q D.owner < γ)
    (hagree : ∀ d : C.p₀.scheme.scheme.below CI,
      min (q (CellScheme.below.mono hle d)) γ = min (p d) γ) :
    ∃ p' : D.Old → ExtOrd,
      RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p' ∧
      (∀ d : D.Old, min (p' d) γ = min (q d) γ) ∧
      (∀ d : C.p₀.scheme.scheme.below CI, p' (CellScheme.below.mono hle d) = p d) ∧
      D.SimultaneousSection p' φ g₀ := by
  obtain ⟨p', hp', hagree', hres⟩ := C.p₀.scheme.bountiful CI _ hCI
    (C.p₀.scheme.scheme.cell_mem D.cell) hle hne p q γ hp hq hγ hagree
  obtain ⟨ho, hsf⟩ := D.sectionFresh_eq_of_agree hlt hagree'
  refine ⟨p', hp', hagree', hres, (D.simultaneous_iff p' hp' φ g₀ hg₀).mpr ?_⟩
  rw [ho, hsf]
  exact hqφ

/-! ## Against an arbitrary lawful ambient at the original cap -/

/-- **The positive-cap criterion for prescribed data**: given an ambient `(qo, F)` of the
carrier, a cap `γ`, and prescribed data on a proper old sub-index with a fixed fresh label
agreeing with the ambient under `γ`, a lawful completion agreeing with the ambient under `γ`
and carrying the literal fresh label exists iff some lawful old completion agreeing with `qo`
under `γ` satisfies the criterion. -/
theorem positiveCap_prescribed_iff (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell)
    {CI : Finset (Fin C.m) × ℕ} (hle : GradedLe CI (C.p₀.scheme.scheme.cell D.cell))
    (p : C.p₀.scheme.scheme.below CI → ExtOrd) (φ : ExtOrd) (qo : D.Old → ExtOrd)
    (γ : ExtOrd) :
    (∃ p' : D.Old → ExtOrd,
      RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p' ∧
      (∀ d : D.Old, min (p' d) γ = min (qo d) γ) ∧
      (∀ d : C.p₀.scheme.scheme.below CI, p' (CellScheme.below.mono hle d) = p d) ∧
      D.SimultaneousSection p' φ g₀) ↔
    ∃ p' : D.Old → ExtOrd,
      RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p' ∧
      (∀ d : D.Old, min (p' d) γ = min (qo d) γ) ∧
      (∀ d : C.p₀.scheme.scheme.below CI, p' (CellScheme.below.mono hle d) = p d) ∧
      min φ (p' D.owner) = D.sectionFresh p' := by
  constructor
  · rintro ⟨p', hp', ha, hres, hs⟩
    exact ⟨p', hp', ha, hres, (D.simultaneous_iff p' hp' φ g₀ hg₀).mp hs⟩
  · rintro ⟨p', hp', ha, hres, hs⟩
    exact ⟨p', hp', ha, hres, (D.simultaneous_iff p' hp' φ g₀ hg₀).mpr hs⟩

/-- **Positive-cap completion with a literal fresh label (sufficient)**: for an ambient
`(qo, F)` that is a faithful capped target with lawful old part, a cap self-visible at the
donor's grade and strictly above the ambient's donor value, and prescribed data agreeing with
the ambient under the cap on the old sub-index and at the fresh cell, a lawful completion
agreeing with the ambient under the cap and carrying the literal fresh label exists. -/
theorem positiveCap_constrained_completion (g₀ : ℕ)
    (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell)
    {CI : Finset (Fin C.m) × ℕ} (hCI : CI ∈ Plan.gradedPlan C.p₀.scheme.scheme.plan)
    (hle : GradedLe CI (C.p₀.scheme.scheme.cell D.cell)) (hne : CI ≠ C.p₀.scheme.scheme.cell D.cell)
    (p : C.p₀.scheme.scheme.below CI → ExtOrd)
    (hp : RespectsSemanticsBelow C.p₀.scheme.rows CI p)
    (qo : D.Old → ExtOrd)
    (hqo : RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) qo)
    (F : ExtOrd) (hamb : D.SimultaneousSection qo F g₀)
    {γ : ExtOrd} (hγ : SelfVis (C.p₀.scheme.scheme.grade D.cell) γ) (hlt : qo D.owner < γ)
    (hagree : ∀ d : C.p₀.scheme.scheme.below CI,
      min (qo (CellScheme.below.mono hle d)) γ = min (p d) γ)
    (φ : ExtOrd) (hφ : min F γ = min φ γ) :
    ∃ p' : D.Old → ExtOrd,
      RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p' ∧
      (∀ d : D.Old, min (p' d) γ = min (qo d) γ) ∧
      (∀ d : C.p₀.scheme.scheme.below CI, p' (CellScheme.below.mono hle d) = p d) ∧
      D.SimultaneousSection p' φ g₀ := by
  have hF := (D.simultaneous_iff qo hqo F g₀ hg₀).mp hamb
  have hqφ : min φ (qo D.owner) = D.sectionFresh qo := by
    rw [← hF]
    calc min φ (qo D.owner) = min (min φ γ) (qo D.owner) := by
          rw [min_assoc, min_eq_right hlt.le]
      _ = min (min F γ) (qo D.owner) := by rw [hφ]
      _ = min F (qo D.owner) := by rw [min_assoc, min_eq_right hlt.le]
  exact D.constrained_completion g₀ hg₀ hCI hle hne p hp qo hqo φ hqφ hγ hlt hagree

end MixedDonor

end ReferenceContext

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.LowCapCompletion
section _Consolidated_003

/-! # The low-cap case: completing under a cap at most the ambient's donor value

The reviewer's task (2026-09-15): in the unresolved low-cap case, construct an old completion
satisfying the exact equation
`min (fresh label) (completed donor value) = sectionFresh (completed old labels)` while
retaining the prescribed fresh label and the ambient caps — or exhibit lawful inputs for which
none exists.  A failure concerns this donor construction, not every possible extension.

**Below the cap: resolved positively** (`lowCap_completion_of_lt`).  If the prescribed fresh
label is strictly below the cap, then *every* completion supplied by the receiver's own
positive-cap bountifulness satisfies the equation.  Agreement with the ambient under the cap
pins the fresh label to the ambient's, which is the ambient's forced reading, and the forced
reading of the completion agrees with the ambient's under the cap; since both sit strictly
below the cap they are equal, and the completion's donor value is at least the cap.  The rows
are frozen and no whole-ambient completion is assumed.

**Above the cap: an ambient-independent obstruction** (`owner_ge_of_unique`,
`lowCap_obstruction`).  With the donor unique at its index and the representative inside the
prescribed sub-index, every lawful completion reads the donor at least as high as every
prescribed same-grade cell (availability).  If some prescribed same-grade cell is read
strictly above both the prescribed representative value and its replacement at the requested
offset, and the prescribed fresh label is at least that cell, then **no lawful completion
satisfies the equation**, whatever the ambient and cap: the capped representative value is
the prescribed one, so the forced reading is its replacement, while the fresh label capped at
the completed donor value is at least the dominating cell.  These inputs are lawful whenever
such a section of the sub-index exists; cap-agreement with any ambient is untouched by the
three inequalities, since they concern values above any cap at most the representative's
replacement.  Whether a given receiver carries such a section is not decided here.

So under a low cap the exact equation is decidable on the prescribed data only through the
completed donor value, which agreement with the ambient does not control; the fresh label
below the cap is the case it does control.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

private theorem min_min_right_distrib' (a b γ : ExtOrd) :
    min (min a b) γ = min (min a γ) (min b γ) := by
  rcases le_total a b with h | h
  · rw [min_eq_left h, min_eq_left (min_le_min_right γ h)]
  · rw [min_eq_right h, min_eq_right (min_le_min_right γ h)]

namespace ReferenceContext

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
  {reqs : List BlockRequest} {C : ReferenceContext R t reqs} {i : Fin reqs.length}

namespace MixedDonor

variable (D : C.MixedDonor i)

/-- **Below the cap, every bountiful completion satisfies the equation**: for an ambient
`(qo, F)` that is a faithful capped target with lawful old part, a cap self-visible at the
donor's grade and at most the ambient's donor value, prescribed data on a proper old sub-index
agreeing with the ambient under the cap, and a prescribed fresh label strictly below the cap,
the receiver's own positive-cap bountifulness yields a lawful completion agreeing with the
ambient under the cap and carrying the literal fresh label. -/
theorem lowCap_completion_of_lt (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell)
    {CI : Finset (Fin C.m) × ℕ} (hCI : CI ∈ Plan.gradedPlan C.p₀.scheme.scheme.plan)
    (hle : GradedLe CI (C.p₀.scheme.scheme.cell D.cell)) (hne : CI ≠ C.p₀.scheme.scheme.cell D.cell)
    (p : C.p₀.scheme.scheme.below CI → ExtOrd)
    (hp : RespectsSemanticsBelow C.p₀.scheme.rows CI p)
    (qo : D.Old → ExtOrd)
    (hqo : RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) qo)
    (F : ExtOrd) (hamb : D.SimultaneousSection qo F g₀)
    {γ : ExtOrd} (hγ : SelfVis (C.p₀.scheme.scheme.grade D.cell) γ) (hlow : γ ≤ qo D.owner)
    (hagree : ∀ d : C.p₀.scheme.scheme.below CI,
      min (qo (CellScheme.below.mono hle d)) γ = min (p d) γ)
    (φ : ExtOrd) (hφ : min F γ = min φ γ) (hφlt : φ < γ) :
    ∃ p' : D.Old → ExtOrd,
      RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p' ∧
      (∀ d : D.Old, min (p' d) γ = min (qo d) γ) ∧
      (∀ d : C.p₀.scheme.scheme.below CI, p' (CellScheme.below.mono hle d) = p d) ∧
      D.SimultaneousSection p' φ g₀ := by
  obtain ⟨p', hp', hagree', hres⟩ := C.p₀.scheme.bountiful CI _ hCI
    (C.p₀.scheme.scheme.cell_mem D.cell) hle hne p qo γ hp hqo hγ hagree
  refine ⟨p', hp', hagree', hres, (D.simultaneous_iff p' hp' φ g₀ hg₀).mpr ?_⟩
  -- the ambient's fresh reading is the prescribed label
  have hF : F = φ := by
    rw [min_eq_left hφlt.le] at hφ
    rcases le_or_gt F γ with h | h
    · rwa [min_eq_left h] at hφ
    · rw [min_eq_right h.le] at hφ
      exact absurd hφlt (not_lt.mpr hφ.le)
  -- hence the ambient's forced reading is the prescribed label
  have hsq : D.sectionFresh qo = φ := by
    have h := (D.simultaneous_iff qo hqo F g₀ hg₀).mp hamb
    rw [hF, min_eq_left (hφlt.le.trans hlow)] at h
    exact h.symm
  -- the completion's forced reading agrees with the ambient's under the cap
  have hy : min (min (p' D.rep) (p' D.owner)) γ =
      min (min (qo D.rep) (qo D.owner)) γ := by
    rw [min_min_right_distrib', hagree' D.rep, hagree' D.owner, ← min_min_right_distrib']
  have hR : min (D.sectionFresh p') γ = min (D.sectionFresh qo) γ :=
    min_extVisibilityReplace_eq hγ hy
  rw [hsq, min_eq_left hφlt.le] at hR
  have hsp : D.sectionFresh p' = φ := by
    rcases le_or_gt (D.sectionFresh p') γ with h | h
    · rwa [min_eq_left h] at hR
    · rw [min_eq_right h.le] at hR
      exact absurd hφlt (not_lt.mpr hR.le)
  -- the completion's donor value is at least the cap
  have ho : γ ≤ p' D.owner := by
    have h := hagree' D.owner
    rw [min_eq_right hlow] at h
    exact min_eq_right_iff.mp h
  rw [hsp, min_eq_left (hφlt.le.trans ho)]

/-- **A unique donor is read at least as high as every same-grade cell of a prescribed
sub-index** by every lawful completion (availability). -/
theorem owner_ge_of_unique {CI : Finset (Fin C.m) × ℕ}
    (hle : GradedLe CI (C.p₀.scheme.scheme.cell D.cell))
    (huniq : ∀ w : D.Old, C.p₀.scheme.scheme.cell w.1 = C.p₀.scheme.scheme.cell D.cell →
      w.1 = D.cell)
    (d : C.p₀.scheme.scheme.below CI)
    (hd : C.p₀.scheme.scheme.grade d.1 = C.p₀.scheme.scheme.grade D.cell)
    (p' : D.Old → ExtOrd)
    (hp' : RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p') :
    p' (CellScheme.below.mono hle d) ≤ p' D.owner := by
  obtain ⟨Xi, hXi, hle'⟩ := hp'.availability (CellScheme.below.mono hle d) D.owner
    (d.2.trans hle).1 hd
  have hXi' : Xi = D.owner := Subtype.ext (huniq Xi hXi)
  rwa [hXi'] at hle'

/-- **Above the cap: inputs for which no completion exists.**  With the donor unique at its
index and the representative inside the prescribed sub-index, if a prescribed same-grade cell
is read strictly above both the prescribed representative value and its replacement at the
requested offset, and the prescribed fresh label is at least that cell, then no lawful
completion of the prescribed face forms a simultaneous section with that fresh label —
whatever the ambient and the cap. -/
theorem lowCap_obstruction (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell)
    {CI : Finset (Fin C.m) × ℕ} (hle : GradedLe CI (C.p₀.scheme.scheme.cell D.cell))
    (huniq : ∀ w : D.Old, C.p₀.scheme.scheme.cell w.1 = C.p₀.scheme.scheme.cell D.cell →
      w.1 = D.cell)
    (hrep : GradedLe (C.p₀.scheme.scheme.cell (C.repBase reqs[i.val].block)) CI)
    (d : C.p₀.scheme.scheme.below CI)
    (hd : C.p₀.scheme.scheme.grade d.1 = C.p₀.scheme.scheme.grade D.cell)
    (p : C.p₀.scheme.scheme.below CI → ExtOrd) (φ : ExtOrd)
    (h1 : p ⟨C.repBase reqs[i.val].block, hrep⟩ < p d)
    (h2 : extVisibilityReplace (p ⟨C.repBase reqs[i.val].block, hrep⟩)
      (C.p₀.scheme.scheme.grade D.cell) reqs[i.val].offset < p d)
    (h3 : p d ≤ φ) :
    ¬ ∃ p' : D.Old → ExtOrd,
      RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p' ∧
      (∀ e : C.p₀.scheme.scheme.below CI, p' (CellScheme.below.mono hle e) = p e) ∧
      D.SimultaneousSection p' φ g₀ := by
  rintro ⟨p', hp', hres, hs⟩
  have hcrit := (D.simultaneous_iff p' hp' φ g₀ hg₀).mp hs
  -- the completed representative value is the prescribed one
  have hrep' : p' D.rep = p ⟨C.repBase reqs[i.val].block, hrep⟩ := by
    have h := hres ⟨C.repBase reqs[i.val].block, hrep⟩
    rwa [show CellScheme.below.mono hle ⟨C.repBase reqs[i.val].block, hrep⟩ = D.rep from
      Subtype.ext rfl] at h
  -- the completed donor value dominates the prescribed cell
  have hod : p d ≤ p' D.owner := by
    have h := D.owner_ge_of_unique hle huniq d hd p' hp'
    rwa [hres d] at h
  have hlt : p' D.rep < p' D.owner := by rw [hrep']; exact h1.trans_le hod
  unfold sectionFresh at hcrit
  rw [min_eq_left hlt.le, hrep'] at hcrit
  have hge : p d ≤ min φ (p' D.owner) := le_min h3 hod
  rw [hcrit] at hge
  exact absurd h2 (not_lt.mpr hge)

end MixedDonor

end ReferenceContext

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.ObstructionInstance
section _Consolidated_004

/-! # The high-fresh obstruction on an actual legal finite type

The reviewer's task (2026-09-16): test the remaining obstruction concretely — an actual legal
finite type satisfying the three inequalities of `lowCap_obstruction`, keeping realization
inside an intended receiver as a separate obligation; conclude neither that every high fresh
prescription fails nor that the general extension problem is refuted.

**The scheme-level donor construction.**  `lowCap_obstruction` is stated for a mixed donor of a
reference context, which carries a realization.  The construction it concerns needs only a
scheme with semantics, a donor cell `o`, a representative `r` below it and an offset:
`donorSource` (the donor's row plus the replacement of its reading of `r`) and `DonorSection`
(a faithful capped target with prescribed old labels and a fixed fresh label).  For a mixed
donor these are definitionally its `mixedSource` and `SimultaneousSection`
(`MixedDonor.mixedSource_eq_donorSource`).  The readback equation (`donorSection_capped`) and
the obstruction (`donorSection_obstruction`) are proved at this level with the same proofs.

**The instance.**  The repaired coupled domain `semSchemeR` (four points, unconditional) with
the mixed display `display κ κ'` (a respecting labelling for every `γ₀ ≤ κ ≤ κ'` self-visible at
grade three; extended by bottom it is the stage type `MixedReferenceCofaces.extension`) has:

* the donor `U_S` at `(univ, 2)`, the unique cell there (`eq_U_S_of_cell`);
* the prescribed sub-index `({0,1,2}, 2)`, the index of `s₀old`, a proper sub-index of the
  donor's, whose display value is `κ`;
* a representative `r` at `({1}, 1)` inside it (completeness), a proper cell, whose display
  value is `v₀ = ω + 1`: block `ω`, offset `1 < 2`, so it is a lawful representative at the
  donor's grade for every requested offset at most `2`;
* the inequalities `v₀ < κ` and `extVisibilityReplace v₀ 2 off < κ` for every offset
  `off ≤ 2`, since both sides are below `γ₀ = ω + 4 ≤ κ`.

Hence for every fresh label `φ ≥ κ` — in particular the display's own high value `κ'` or `⊤` —
**no lawful completion of the display's restriction to `({0,1,2}, 2)` forms a donor section
with the literal fresh label `φ`** (`concrete_obstruction`).  The prescribed section is the
restriction of a respecting labelling, hence lawful; the donor and representative satisfy the
mixed-donor data (`v₀ ≤ κ'` for the cap requirement).

**What this does and does not show.**  It exhibits actual lawful inputs — a legal finite type,
a lawful section of an actual sub-index, a lawful representative, a fixed fresh label above the
cap — for which the one-donor construction at `U_S` admits no completion.  It concerns this
donor row: the display's own value at the fresh cell, and any other extension of the domain,
are not addressed.  Realization of `semSchemeR` inside an intended receiver, and the reference
context that would make `U_S` a `MixedDonor` there, remain separate obligations.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

/-! ## The donor construction at scheme level -/

section Generic

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} (sem : Semantics D)

/-- **The donor row with a fresh reading**: the donor's row on its lower domain, and at the
fresh cell the replacement at the donor's grade of its reading of the representative. -/
noncomputable def donorSource (o : Cell D) (r : D.below (D.cell o)) (off : ℕ) :
    D.below (D.cell o) ⊕ Unit → ExtOrd :=
  Sum.elim (sem.E o) (fun _ => extVisibilityReplace (sem.E o r) (D.grade o) off)

/-- **A donor section**: prescribed old labels `p` and a fixed fresh label `φ` as a faithful
capped target of the donor row, the fresh cell at grade `g₀`. -/
def DonorSection (o : Cell D) (r : D.below (D.cell o)) (off g₀ : ℕ)
    (p : D.below (D.cell o) → ExtOrd) (φ : ExtOrd) : Prop :=
  TransformsTo (Sum.elim (fun d : D.below (D.cell o) => D.grade d.1) (fun _ => g₀))
    (donorSource sem o r off)
    (fun x => min (Sum.elim p (fun _ => φ) x) (p ⟨o, GradedLe.refl _⟩))

variable {sem}

/-- **The readback equation**: a donor section reads the fresh cell, capped at the donor, as
the replacement of its capped value at the representative. -/
theorem donorSection_capped {o : Cell D} {r : D.below (D.cell o)} {off g₀ : ℕ}
    (hoff : off ≤ D.grade o) (hg₀ : g₀ ≤ D.grade o) {p : D.below (D.cell o) → ExtOrd}
    {φ : ExtOrd} (hvis : SelfVis (D.grade o) (p ⟨o, GradedLe.refl _⟩))
    (h : DonorSection sem o r off g₀ p φ) :
    min φ (p ⟨o, GradedLe.refl _⟩) =
      extVisibilityReplace (min (p r) (p ⟨o, GradedLe.refl _⟩)) (D.grade o) off := by
  have hmax : ∀ x : D.below (D.cell o) ⊕ Unit,
      Sum.elim (fun d : D.below (D.cell o) => D.grade d.1) (fun _ : Unit => g₀) x ≤
        D.grade o := by
    intro x
    rcases x with d | u
    · exact d.2.2
    · exact hg₀
  obtain ⟨τ, hτ, -, hread⟩ : ∃ τ : ExtOrd → ExtOrd, Witness (gTop (D.grade o)) τ ∧
      (∀ x, τ x ≤ p ⟨o, GradedLe.refl _⟩) ∧
      ∀ d, τ (donorSource sem o r off d) =
        min (Sum.elim p (fun _ => φ) d) (p ⟨o, GradedLe.refl _⟩) :=
    exists_bounded_exact_capped_witness (p := Sum.elim p (fun _ => φ))
      (c := Sum.inl ⟨o, GradedLe.refl _⟩) hmax hvis (by unfold DonorSection at h; exact h)
  have hnew := hread (Sum.inr ())
  have href := hread (Sum.inl r)
  change τ (extVisibilityReplace (sem.E o r) (D.grade o) off) = min φ _ at hnew
  change τ (sem.E o r) = min (p r) _ at href
  rw [hτ.clause5 _ (D.grade o) (by rw [gTop_of_le le_rfl]; exact le_top) _ hoff, href] at hnew
  exact hnew.symm

/-- **The obstruction at scheme level**: with the donor unique at its index and the
representative inside a prescribed sub-index, a prescribed same-grade cell read strictly above
the prescribed representative value and its replacement, with the fresh label at least that
cell, admits no lawful completion forming a donor section. -/
theorem donorSection_obstruction {o : Cell D} {r : D.below (D.cell o)} {off g₀ : ℕ}
    (hoff : off ≤ D.grade o) (hg₀ : g₀ ≤ D.grade o)
    {CI : Finset ι × ℕ} (hle : GradedLe CI (D.cell o))
    (huniq : ∀ w : D.below (D.cell o), D.cell w.1 = D.cell o → w.1 = o)
    (hr : GradedLe (D.cell r.1) CI) (d : D.below CI) (hd : D.grade d.1 = D.grade o)
    (p : D.below CI → ExtOrd) (φ : ExtOrd)
    (h1 : p ⟨r.1, hr⟩ < p d)
    (h2 : extVisibilityReplace (p ⟨r.1, hr⟩) (D.grade o) off < p d) (h3 : p d ≤ φ) :
    ¬ ∃ p' : D.below (D.cell o) → ExtOrd, RespectsSemanticsBelow sem (D.cell o) p' ∧
      (∀ e : D.below CI, p' (CellScheme.below.mono hle e) = p e) ∧
      DonorSection sem o r off g₀ p' φ := by
  rintro ⟨p', hp', hres, hs⟩
  have hcrit := donorSection_capped hoff hg₀ (hp'.orderly ⟨o, GradedLe.refl _⟩).symm hs
  have hrep' : p' r = p ⟨r.1, hr⟩ := by
    have h := hres ⟨r.1, hr⟩
    rwa [show CellScheme.below.mono hle ⟨r.1, hr⟩ = r from Subtype.ext rfl] at h
  have hod : p d ≤ p' ⟨o, GradedLe.refl _⟩ := by
    obtain ⟨Xi, hXi, hle'⟩ := hp'.availability (CellScheme.below.mono hle d)
      ⟨o, GradedLe.refl _⟩ (d.2.trans hle).1 hd
    have hXi' : Xi = ⟨o, GradedLe.refl _⟩ := Subtype.ext (huniq Xi hXi)
    rw [hXi', hres d] at hle'
    exact hle'
  have hlt : p' r < p' ⟨o, GradedLe.refl _⟩ := by rw [hrep']; exact h1.trans_le hod
  rw [min_eq_left hlt.le, hrep'] at hcrit
  have hge : p d ≤ min φ (p' ⟨o, GradedLe.refl _⟩) := le_min h3 hod
  rw [hcrit] at hge
  exact absurd h2 (not_lt.mpr hge)

end Generic

/-- A mixed donor's row is the scheme-level donor row. -/
theorem ReferenceContext.MixedDonor.mixedSource_eq_donorSource {M : Type*} {α : LimitStage}
    {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M} {reqs : List BlockRequest}
    {C : ReferenceContext R t reqs} {i : Fin reqs.length} (D : C.MixedDonor i) :
    D.mixedSource = donorSource C.p₀.scheme.rows D.cell D.rep reqs[i.val].offset :=
  rfl

/-! ## The instance on the repaired coupled domain -/

namespace ObstructionInstance

open MixedReferenceEntailment

/-- The prescribed sub-index: the index of `s₀old`, a proper sub-index of the donor's. -/
theorem s₀old_ne_U_S : D₂.cell s₀old ≠ D₂.cell U_S := by
  intro h
  have hs : D₂.scope s₀old = Finset.univ := (congrArg Prod.fst (h.trans cell_U_S))
  rw [scope_s₀old] at hs
  exact absurd (hs ▸ Finset.mem_univ (3 : Fin 4)) (by decide)

/-- The donor is unique at its index. -/
theorem U_S_unique (w : D₂.below (D₂.cell U_S)) (hw : D₂.cell w.1 = D₂.cell U_S) : w.1 = U_S :=
  eq_U_S_of_cell (hw.trans cell_U_S)

/-- A representative at `({1}, 1)` exists (completeness). -/
theorem exists_rep : ∃ x : Cell D₂, D₂.cell x = ({1}, 1) := by
  apply D₂_complete
  refine Plan.mem_gradedPlan.mpr ⟨?_, Nat.one_pos, by simp⟩
  rw [D₂_plan]
  decide

/-- The representative lies inside the prescribed sub-index. -/
theorem rep_below_s₀old {x : Cell D₂} (hx : D₂.cell x = ({1}, 1)) :
    GradedLe (D₂.cell x) (D₂.cell s₀old) := by
  rw [hx]
  refine ⟨?_, ?_⟩
  · change ({1} : Finset (Fin 4)) ⊆ D₂.scope s₀old
    rw [scope_s₀old]; decide
  · change 1 ≤ D₂.grade s₀old
    rw [grade_s₀old]; decide

/-- The display reads the prescribed grade-two cell as `κ`. -/
theorem display_s₀old (κ κ' : ExtOrd) (hle : κ ≤ κ') :
    display κ κ' ⟨s₀old, mems₀old₃⟩ = κ := by
  rw [(shape κ κ' hle).at_s₀old, min_eq_left hle]

/-- The display reads the representative as `v₀`. -/
theorem display_rep (κ κ' : ExtOrd) (hle : κ ≤ κ') {x : Cell D₂} (hx : D₂.cell x = ({1}, 1))
    (hmem : GradedLe (D₂.cell x) (Finset.univ, 3)) : display κ κ' ⟨x, hmem⟩ = v₀ := by
  rw [(shape κ κ' hle).at_proper ⟨x, hmem⟩ (isProper_of_cell_singleton x 1 hx)]
  have hg : D₂.grade x = 1 := congrArg Prod.snd hx
  rw [hg]
  exact ite_eq_right (by decide)

/-- `v₀ < κ` for every `κ ≥ γ₀`. -/
theorem v₀_lt_of_cap {κ : ExtOrd} (hκ : γ₀ ≤ κ) : v₀ < κ := by
  refine lt_of_lt_of_le ?_ hκ
  unfold v₀ γ₀
  rw [ofOrd_lt_ofOrd]
  exact add_lt_add_right (Nat.cast_lt.mpr (by decide : 1 < 4)) _

/-- The replacement of `v₀` at grade two with any offset at most two is below every `κ ≥ γ₀`. -/
theorem replace_v₀_lt_of_cap {κ : ExtOrd} (hκ : γ₀ ≤ κ) {off : ℕ} (hoff : off ≤ 2) :
    extVisibilityReplace v₀ 2 off < κ := by
  refine lt_of_lt_of_le ?_ hκ
  unfold v₀ γ₀
  rw [extVisibilityReplace_rep (limitPart_omega0_mul _) (by decide : 1 < 2), ofOrd_lt_ofOrd]
  exact add_lt_add_right (Nat.cast_lt.mpr (by omega : off < 4)) _

/-- The display's cap requirement at the donor: `v₀ ≤ κ'`. -/
theorem v₀_le_donor {κ κ' : ExtOrd} (hκ : γ₀ ≤ κ) (hle : κ ≤ κ') : v₀ ≤ κ' :=
  ((v₀_lt_of_cap hκ).le).trans hle

/-- **The obstruction on an actual legal finite type.**  On the repaired coupled domain with the
mixed display, for the donor `U_S`, a representative at `({1}, 1)`, any requested offset at most
two, any fresh grade at most two, and any fresh label at least `κ`: the display's restriction
to `({0,1,2}, 2)` is a lawful section, and no lawful completion of it forms a donor section
with that fresh label. -/
theorem concrete_obstruction {κ κ' : ExtOrd} (hκ : γ₀ ≤ κ) (hle : κ ≤ κ')
    (hvκ : SelfVis 3 κ) (hvκ' : SelfVis 3 κ') {off : ℕ} (hoff : off ≤ 2) {g₀ : ℕ} (hg₀ : g₀ ≤ 2)
    {φ : ExtOrd} (hφ : κ ≤ φ) :
    ∃ r : D₂.below (D₂.cell U_S), D₂.cell r.1 = ({1}, 1) ∧
      RespectsSemanticsBelow rowsR (D₂.cell s₀old)
        (fun e => display κ κ' (CellScheme.below.mono mems₀old₃ e)) ∧
      ¬ ∃ p' : D₂.below (D₂.cell U_S) → ExtOrd,
        RespectsSemanticsBelow rowsR (D₂.cell U_S) p' ∧
        (∀ e : D₂.below (D₂.cell s₀old), p' (CellScheme.below.mono s₀old_below_U_S e) =
          display κ κ' (CellScheme.below.mono mems₀old₃ e)) ∧
        DonorSection rowsR U_S r off g₀ p' φ := by
  obtain ⟨x, hx⟩ := exists_rep
  have hxU : GradedLe (D₂.cell x) (D₂.cell U_S) := (rep_below_s₀old hx).trans s₀old_below_U_S
  refine ⟨⟨x, hxU⟩, hx, (display_respects hκ hle hvκ hvκ').mono mems₀old₃, ?_⟩
  have hK : D₂.grade U_S = 2 := congrArg Prod.snd cell_U_S
  have hoff' : off ≤ D₂.grade U_S := by rw [hK]; exact hoff
  have hg₀' : g₀ ≤ D₂.grade U_S := by rw [hK]; exact hg₀
  refine donorSection_obstruction hoff' hg₀' s₀old_below_U_S U_S_unique (rep_below_s₀old hx)
    ⟨s₀old, GradedLe.refl _⟩ (by rw [grade_s₀old, hK]) _ φ ?_ ?_ ?_
  · change display κ κ' ⟨x, _⟩ < display κ κ' ⟨s₀old, _⟩
    rw [display_rep κ κ' hle hx, display_s₀old κ κ' hle]
    exact v₀_lt_of_cap hκ
  · change extVisibilityReplace (display κ κ' ⟨x, _⟩) (D₂.grade U_S) off <
      display κ κ' ⟨s₀old, _⟩
    rw [display_rep κ κ' hle hx, display_s₀old κ κ' hle, hK]
    exact replace_v₀_lt_of_cap hκ hoff
  · change display κ κ' ⟨s₀old, _⟩ ≤ φ
    rw [display_s₀old κ κ' hle]
    exact hφ

end ObstructionInstance

end VaughtConjecture.Knight

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.RefinedRowFamily
section _Consolidated_005

/-! # A family of refined rows with independent fresh sources

The reviewer's task (2026-09-16): freeze the obstruction instance as a regression test; on the
same old domain attempt a jointly consistent family of refined rows with independent fresh
sources, preserving every old row literally; construct sections for both the intended request
and the newly refuted prescription; test positive-cap lifting against arbitrary lawful
ambients; track reference readback separately, so that recovering section supply does not
silently discard the forcing needed for certificates.

**The spliced witness** (`spliceAt`, `witness_spliceAt`).  A witness below a block floor and a
self-visible constant from the floor on is again a witness: replacement never crosses a block
floor in either direction (`extVisibilityReplace_lt_floor`, `floor_le_extVisibilityReplace`),
and a self-visible constant is fixed by every replacement at a threshold at most its own.

**The refined row** (`topSource`).  The donor's row on its old lower domain — literally — and
at the fresh cell a block floor above every old source (`exists_block_above`: the sources are
finitely many codes).  The fresh source is independent of the representative.  Its faithful
capped targets read the fresh cell at least the donor (`topSource_fresh_ge`), and it serves
**every** fresh label at least its cap: for any lawful old face, any self-visible cap at most
the face's donor value, and any fresh label at least the cap (`topSource_transformsTo`; the
witness is the exact capped witness of the face spliced with the cap).

**The family** (`FamilySection`): two controllers at the mixed index over the same old lower
domain — the donor row with the representative-forced fresh source and the refined row with the
independent one — each transforming to the joint labelling capped at its own self-visible
label, with the old controller dominated at the index.  Both prescriptions have sections on the
same old domain, old rows literal: the intended request through the donor controller with the
refined controller mute (`family_intended`), and every fresh label at least the face's donor
value — the refuted prescriptions included — through the refined controller with the donor
controller mute (`family_top`).

**Positive caps** (`topSource_positiveCap`).  Against an arbitrary lawful ambient served by the
refined row, with a cap self-visible at the donor's grade and prescribed data agreeing with the
ambient under it, the old face completes by the receiver's own bountifulness and the refined
controller, labelled the smaller of the prescribed fresh label and the completed donor value,
agrees with the ambient under the cap and serves the literal fresh label.  No low/high split
is needed: the refined row imposes no equation.

**Readback, tracked separately.**  The refined row forces nothing: every fresh label at least
the cap is admitted (`topSource_transformsTo` itself).  The donor row forces the readback
equation at every self-visible cap at most the donor value (`donorSource_capped_at`): the fresh
label capped at the controller is the replacement of the capped representative value — the
forcing certificates need.  So the family recovers section supply exactly by letting sections
activate the refined controller, and forcing survives only in sections whose active controller
is the donor one.  The family itself does not select the controller; whether the intended
receiver's availability and bottom pattern can force that selection is the open question, not
answered here.

**Regression** (`ObstructionInstance.regression_family_intended`, `regression_family_top`).  On
the repaired coupled domain with the mixed display: the intended request `ω + off` is served
by the donor controller, and every fresh label at least the display's donor value `κ'` by the
refined controller.  The refuted prescriptions strictly between `κ` and `κ'` are not served by
either controller labelled at least `κ'` (the donor row by `concrete_obstruction`, the refined
row because the fresh source lies above sources read `κ'`); serving them needs a completion
whose donor value is at most the fresh label, which is again a constrained completion.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

/-! ## Block floors and replacement -/

/-- Replacement never crosses a block floor downward. -/
theorem extVisibilityReplace_lt_floor {μ : Ordinal.{0}} (hμ : limitPart μ = μ) {x : ExtOrd}
    (hx : x < ofOrd μ) (k i : ℕ) : extVisibilityReplace x k i < ofOrd μ := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · rw [extVisibilityReplace_bot]; exact bot_lt_ofOrd _
  · exact absurd hx (not_lt.mpr le_top)
  · rw [extVisibilityReplace_ofOrd, ofOrd_lt_ofOrd]
    have hβ : β < μ := ofOrd_lt_ofOrd.mp hx
    unfold visibilityReplace
    split_ifs
    · unfold ordinalReplace
      have h1 : limitPart β < limitPart μ := by
        rw [hμ]; exact (limitPart_le β).trans_lt hβ
      have h2 := limitPart_add_omega0_le h1
      rw [hμ] at h2
      exact (add_lt_add_right (Ordinal.natCast_lt_omega0 i) _).trans_le h2
    · exact hβ

/-- Replacement never crosses a block floor upward. -/
theorem floor_le_extVisibilityReplace {μ : Ordinal.{0}} (hμ : limitPart μ = μ) {x : ExtOrd}
    (hx : ofOrd μ ≤ x) (k i : ℕ) : ofOrd μ ≤ extVisibilityReplace x k i := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · exact absurd hx (not_ofOrd_le_bot _)
  · rw [extVisibilityReplace_top]; exact le_top
  · rw [extVisibilityReplace_ofOrd, ofOrd_le_ofOrd]
    have hβ : μ ≤ β := ofOrd_le_ofOrd.mp hx
    unfold visibilityReplace
    split_ifs
    · unfold ordinalReplace
      calc μ = limitPart μ := hμ.symm
        _ ≤ limitPart β := limitPart_mono hβ
        _ ≤ limitPart β + (i : Ordinal) := le_self_add
    · exact hβ

/-- A self-visible value is fixed by every replacement at a threshold at most its own. -/
theorem extVisibilityReplace_eq_of_selfVis {K k i : ℕ} {w : ExtOrd} (hw : SelfVis K w)
    (hk : k ≤ K) : extVisibilityReplace w k i = w := by
  rcases ExtOrd.cases w with rfl | rfl | ⟨c, rfl⟩
  · exact extVisibilityReplace_bot _ _
  · exact extVisibilityReplace_top _ _
  · exact extVisibilityReplace_of_le_finitePart (hk.trans (selfVis_ofOrd_iff.mp hw)) i

/-! ## The spliced witness -/

/-- A witness below a block floor, a constant from the floor on. -/
noncomputable def spliceAt (μ : Ordinal.{0}) (τ : ExtOrd → ExtOrd) (w x : ExtOrd) : ExtOrd :=
  if x < ofOrd μ then τ x else w

theorem spliceAt_of_lt {μ : Ordinal.{0}} {τ : ExtOrd → ExtOrd} {w x : ExtOrd}
    (hx : x < ofOrd μ) : spliceAt μ τ w x = τ x := by
  unfold spliceAt; exact ite_eq_left hx

theorem spliceAt_of_le {μ : Ordinal.{0}} {τ : ExtOrd → ExtOrd} {w x : ExtOrd}
    (hx : ofOrd μ ≤ x) : spliceAt μ τ w x = w := by
  unfold spliceAt; exact ite_eq_right (not_lt.mpr hx)

/-- **Splicing preserves witnesses**: a witness below a block floor and a self-visible constant
dominating it from the floor on is a witness, clause 5 included. -/
theorem witness_spliceAt {K : ℕ} {μ : Ordinal.{0}} (hμ : limitPart μ = μ)
    {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop K) τ) {w : ExtOrd} (hw : SelfVis K w)
    (hle : ∀ x, x < ofOrd μ → τ x ≤ w) : Witness (gTop K) (spliceAt μ τ w) where
  anti := hτ.anti
  vis := hτ.vis
  bot := by rw [spliceAt_of_lt (bot_lt_ofOrd μ)]; exact hτ.bot
  mono := by
    intro x y hxy
    by_cases hx : x < ofOrd μ
    · rw [spliceAt_of_lt hx]
      by_cases hy : y < ofOrd μ
      · rw [spliceAt_of_lt hy]; exact hτ.mono hxy
      · rw [spliceAt_of_le (not_lt.mp hy)]; exact hle x hx
    · have hx' := not_lt.mp hx
      rw [spliceAt_of_le hx', spliceAt_of_le (hx'.trans hxy)]
  clause5 := by
    intro α k hα i hi
    by_cases hx : α < ofOrd μ
    · rw [spliceAt_of_lt hx] at hα
      rw [spliceAt_of_lt hx, spliceAt_of_lt (extVisibilityReplace_lt_floor hμ hx k i)]
      exact hτ.clause5 α k hα i hi
    · have hx' := not_lt.mp hx
      rw [spliceAt_of_le hx'] at hα
      rw [spliceAt_of_le hx', spliceAt_of_le (floor_le_extVisibilityReplace hμ hx' k i)]
      by_cases hk : k ≤ K
      · exact (extVisibilityReplace_eq_of_selfVis hw hk).symm
      · rw [gTop_of_gt (not_le.mp hk)] at hα
        rw [le_bot_iff.mp hα, extVisibilityReplace_bot]

private theorem min_min_right_distrib'' (a b γ : ExtOrd) :
    min (min a b) γ = min (min a γ) (min b γ) := by
  rcases le_total a b with h | h
  · rw [min_eq_left h, min_eq_left (min_le_min_right γ h)]
  · rw [min_eq_right h, min_eq_right (min_le_min_right γ h)]

/-! ## The refined row -/

section Generic

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} (sem : Semantics D)

/-- **The refined row**: the donor's row on its old lower domain, literally, and at the fresh
cell of grade `g₀` the code `ω·b + g₀` in block `b`, independent of the representative.  (The
offset `g₀` is the source-legality repair: a block floor has finite part zero and is not orderly
at a positive fresh grade.) -/
noncomputable def topSource (o : Cell D) (b g₀ : ℕ) : D.below (D.cell o) ⊕ Unit → ExtOrd :=
  Sum.elim (sem.E o) (fun _ => ofOrd (Ordinal.omega0 * b + g₀))

/-- The refined row's fresh source is orderly at the fresh grade. -/
theorem topSource_fresh_selfVis (o : Cell D) (b g₀ : ℕ) :
    SelfVis g₀ (topSource sem o b g₀ (Sum.inr ())) := by
  change SelfVis g₀ (ofOrd (Ordinal.omega0 * b + g₀))
  rw [selfVis_ofOrd_iff, finitePart_mul_add]

/-- The refined row is coded at the donor's grade when its old part is and the fresh grade is at
most the donor's. -/
theorem topSource_coded (o : Cell D) (b : ℕ) {g₀ : ℕ} (hg₀ : g₀ ≤ D.grade o)
    (hc : ∀ d : D.below (D.cell o), IsCodedLabel (D.grade o) (sem.E o d)) :
    ∀ x, IsCodedLabel (D.grade o) (topSource sem o b g₀ x) := by
  intro x
  rcases x with d | u
  · exact hc d
  · exact Or.inr ⟨b, g₀, by omega, rfl⟩

/-- The fresh source lies above every old source once the block does. -/
theorem old_lt_topSource {o : Cell D} {b : ℕ}
    (hb : ∀ d : D.below (D.cell o), sem.E o d < ofOrd (Ordinal.omega0 * b)) (g₀ : ℕ)
    (d : D.below (D.cell o)) : sem.E o d < ofOrd (Ordinal.omega0 * b + g₀) :=
  (hb d).trans_le (ofOrd_le_ofOrd.mpr le_self_add)

/-- A block above every old source exists: the sources are finitely many codes. -/
theorem exists_block_above (o : Cell D)
    (hc : ∀ d : D.below (D.cell o), IsCodedLabel (D.grade o) (sem.E o d)) :
    ∃ b : ℕ, ∀ d : D.below (D.cell o), sem.E o d < ofOrd (Ordinal.omega0 * b) := by
  classical
  let _ := Fintype.ofFinite (D.below (D.cell o))
  have hblk : ∀ d : D.below (D.cell o), ∃ b : ℕ, sem.E o d < ofOrd (Ordinal.omega0 * b) := by
    intro d
    rcases hc d with h | ⟨i, j, -, h⟩
    · exact ⟨1, by rw [h]; exact bot_lt_ofOrd _⟩
    · refine ⟨i + 1, ?_⟩
      rw [h, ofOrd_lt_ofOrd, Nat.cast_succ, mul_add, mul_one]
      exact add_lt_add_right (Ordinal.natCast_lt_omega0 j) _
  choose f hf using hblk
  refine ⟨Finset.univ.sup f, fun d => (hf d).trans_le ?_⟩
  rw [ofOrd_le_ofOrd]
  exact (Ordinal.isNormal_mul_right Ordinal.omega0_pos).strictMono.monotone
    (Nat.cast_le.mpr (Finset.le_sup (f := f) (Finset.mem_univ d)))

variable {sem}

/-- Any faithful capped target of the refined row reads the fresh cell at least the donor,
capped. -/
theorem topSource_fresh_ge {o : Cell D} {b : ℕ}
    (hb : ∀ d : D.below (D.cell o), sem.E o d < ofOrd (Ordinal.omega0 * b))
    {g₀ : ℕ} (hg₀ : g₀ ≤ D.grade o) {Q : D.below (D.cell o) ⊕ Unit → ExtOrd} {w : ExtOrd}
    (h : TransformsTo (Sum.elim (fun d : D.below (D.cell o) => D.grade d.1) (fun _ => g₀))
      (topSource sem o b g₀) (fun x => min (Q x) w)) :
    min (Q (Sum.inl ⟨o, GradedLe.refl _⟩)) w ≤ min (Q (Sum.inr ())) w := by
  obtain ⟨g, σ, hanti, -, -, hmono, -, heq⟩ := h
  have h1 := heq (Sum.inl ⟨o, GradedLe.refl _⟩)
  have h2 := heq (Sum.inr ())
  change min (Q _) w = min (σ (sem.E o ⟨o, GradedLe.refl _⟩)) (g (D.grade o)) at h1
  change min (Q _) w = min (σ (ofOrd (Ordinal.omega0 * b + g₀))) (g g₀) at h2
  rw [h1, h2]
  have hg : g (D.grade o) ≤ g g₀ := by
    rcases eq_or_lt_of_le hg₀ with h | h
    · rw [h]
    · exact hanti _ _ h
  exact min_le_min (hmono (old_lt_topSource sem hb g₀ _).le) hg

/-- **The refined row serves every fresh label at least its cap**: for a lawful old face `p`, a
self-visible cap `w` at most `p`'s donor value, and a fresh label at least `w`, the refined row
transforms to `(p, φ)` capped at `w`.  Witness: the exact capped witness of `p` spliced with
`w` above the old sources. -/
theorem topSource_transformsTo {o : Cell D} {b : ℕ}
    (hb : ∀ d : D.below (D.cell o), sem.E o d < ofOrd (Ordinal.omega0 * b))
    (p : D.below (D.cell o) → ExtOrd) (hp : RespectsSemanticsBelow sem (D.cell o) p)
    {w : ExtOrd} (hw : SelfVis (D.grade o) w) (hwo : w ≤ p ⟨o, GradedLe.refl _⟩)
    {φ : ExtOrd} (hφ : w ≤ φ) (g₀ : ℕ) (hg₀ : g₀ ≤ D.grade o) :
    TransformsTo (Sum.elim (fun d : D.below (D.cell o) => D.grade d.1) (fun _ => g₀))
      (topSource sem o b g₀) (fun x => min (Sum.elim p (fun _ => φ) x) w) := by
  have hKvis : SelfVis (D.grade o) (p ⟨o, GradedLe.refl _⟩) :=
    (hp.orderly ⟨o, GradedLe.refl _⟩).symm
  have hPo : min (p ⟨o, GradedLe.refl _⟩) w = w := min_eq_right hwo
  have hkey : ∀ y : ExtOrd, min (min y w) (min (p ⟨o, GradedLe.refl _⟩) w) = min y w := by
    intro y; rw [hPo, min_assoc, min_self]
  have hloc : TransformsTo (fun d : D.below (D.cell o) => D.grade d.1) (sem.E o)
      (fun d => min (min (p d) w) (min (p ⟨o, GradedLe.refl _⟩) w)) := by
    have h := (hp.locality ⟨o, GradedLe.refl _⟩).cap (K := D.grade o) (γ := w)
      (fun d => d.2.2) hw
    convert h using 1
    funext d
    rw [show CellScheme.below.incl (⟨o, GradedLe.refl _⟩ : D.below (D.cell o)) d = d from
      Subtype.ext rfl, hkey, min_assoc, hPo]
  obtain ⟨τ, hτ, hbound, hread⟩ : ∃ τ : ExtOrd → ExtOrd, Witness (gTop (D.grade o)) τ ∧
      (∀ x, τ x ≤ min (p ⟨o, GradedLe.refl _⟩) w) ∧
      ∀ d, τ (sem.E o d) = min (min (p d) w) (min (p ⟨o, GradedLe.refl _⟩) w) :=
    exists_bounded_exact_capped_witness (p := fun d => min (p d) w) (c := ⟨o, GradedLe.refl _⟩)
      (fun d => d.2.2) (selfVis_min hKvis hw) hloc
  have hμ : limitPart (Ordinal.omega0 * b) = Ordinal.omega0 * b := limitPart_omega0_mul _
  have hle : ∀ x, x < ofOrd (Ordinal.omega0 * b) → τ x ≤ w :=
    fun x _ => (hbound x).trans (min_le_right _ _)
  apply (witness_spliceAt hμ hτ hw hle).transformsTo
  intro x
  rcases x with d | u
  · change min (p d) w = min (spliceAt _ τ w (sem.E o d)) (gTop (D.grade o) (D.grade d.1))
    rw [gTop_of_le (show D.grade d.1 ≤ D.grade o from d.2.2), min_top_right,
      spliceAt_of_lt (hb d), hread d, hkey]
  · change min φ w = min (spliceAt _ τ w (ofOrd (Ordinal.omega0 * b + g₀))) (gTop (D.grade o) g₀)
    rw [gTop_of_le hg₀, min_top_right, spliceAt_of_le (ofOrd_le_ofOrd.mpr le_self_add),
      min_eq_right hφ]

/-! ## The forced readback of the donor row at a general cap -/

/-- **The donor row forces the readback equation at every self-visible cap at most the donor
value**: the fresh label capped at the controller is the replacement of the capped
representative value. -/
theorem donorSource_capped_at {o : Cell D} {r : D.below (D.cell o)} {off g₀ : ℕ}
    (hoff : off ≤ D.grade o) (hg₀ : g₀ ≤ D.grade o) (p : D.below (D.cell o) → ExtOrd)
    (hp : RespectsSemanticsBelow sem (D.cell o) p) {w : ExtOrd} (hw : SelfVis (D.grade o) w)
    (hwo : w ≤ p ⟨o, GradedLe.refl _⟩) {φ : ExtOrd}
    (h : TransformsTo (Sum.elim (fun d : D.below (D.cell o) => D.grade d.1) (fun _ => g₀))
      (donorSource sem o r off) (fun x => min (Sum.elim p (fun _ => φ) x) w)) :
    min φ w = extVisibilityReplace (min (p r) w) (D.grade o) off := by
  have hKvis : SelfVis (D.grade o) (p ⟨o, GradedLe.refl _⟩) :=
    (hp.orderly ⟨o, GradedLe.refl _⟩).symm
  have hmax : ∀ x : D.below (D.cell o) ⊕ Unit,
      Sum.elim (fun d : D.below (D.cell o) => D.grade d.1) (fun _ : Unit => g₀) x ≤
        D.grade o := by
    intro x
    rcases x with d | u
    · exact d.2.2
    · exact hg₀
  have hPo : min (p ⟨o, GradedLe.refl _⟩) w = w := min_eq_right hwo
  have hkey : ∀ y : ExtOrd, min (min y w) (min (p ⟨o, GradedLe.refl _⟩) w) = min y w := by
    intro y; rw [hPo, min_assoc, min_self]
  obtain ⟨τ, hτ, -, hread⟩ : ∃ τ : ExtOrd → ExtOrd, Witness (gTop (D.grade o)) τ ∧
      (∀ x, τ x ≤ min (p ⟨o, GradedLe.refl _⟩) w) ∧
      ∀ d, τ (donorSource sem o r off d) =
        min (min (Sum.elim p (fun _ => φ) d) w) (min (p ⟨o, GradedLe.refl _⟩) w) :=
    exists_bounded_exact_capped_witness
      (p := fun x => min (Sum.elim p (fun _ => φ) x) w) (c := Sum.inl ⟨o, GradedLe.refl _⟩)
      hmax (selfVis_min hKvis hw) (by
        convert h using 1
        funext x
        change min (min (Sum.elim p (fun _ => φ) x) w) (min (p ⟨o, GradedLe.refl _⟩) w) =
          min (Sum.elim p (fun _ => φ) x) w
        exact hkey _)
  have hnew := hread (Sum.inr ())
  have href := hread (Sum.inl r)
  change τ (extVisibilityReplace (sem.E o r) (D.grade o) off) =
    min (min φ w) (min (p ⟨o, GradedLe.refl _⟩) w) at hnew
  change τ (sem.E o r) = min (min (p r) w) (min (p ⟨o, GradedLe.refl _⟩) w) at href
  rw [hkey] at hnew href
  rw [hτ.clause5 _ (D.grade o) (by rw [gTop_of_le le_rfl]; exact le_top) _ hoff, href] at hnew
  exact hnew.symm

/-- The donor row with the forced fresh label is a faithful capped target (the sufficiency
half of the readback equation, at the donor value). -/
theorem donorSource_forced {o : Cell D} {r : D.below (D.cell o)} {off g₀ : ℕ}
    (hoff : off ≤ D.grade o) (hg₀ : g₀ ≤ D.grade o) (p : D.below (D.cell o) → ExtOrd)
    (hp : RespectsSemanticsBelow sem (D.cell o) p) :
    TransformsTo (Sum.elim (fun d : D.below (D.cell o) => D.grade d.1) (fun _ => g₀))
      (donorSource sem o r off)
      (fun x => min (Sum.elim p (fun _ => extVisibilityReplace
        (min (p r) (p ⟨o, GradedLe.refl _⟩)) (D.grade o) off) x) (p ⟨o, GradedLe.refl _⟩)) := by
  have hKvis : SelfVis (D.grade o) (p ⟨o, GradedLe.refl _⟩) :=
    (hp.orderly ⟨o, GradedLe.refl _⟩).symm
  have hloc : TransformsTo (fun d : D.below (D.cell o) => D.grade d.1) (sem.E o)
      (fun d => min (p d) (p ⟨o, GradedLe.refl _⟩)) := hp.locality ⟨o, GradedLe.refl _⟩
  obtain ⟨τ, hτ, -, hread⟩ : ∃ τ : ExtOrd → ExtOrd, Witness (gTop (D.grade o)) τ ∧
      (∀ x, τ x ≤ p ⟨o, GradedLe.refl _⟩) ∧
      ∀ d, τ (sem.E o d) = min (p d) (p ⟨o, GradedLe.refl _⟩) :=
    exists_bounded_exact_capped_witness (c := ⟨o, GradedLe.refl _⟩) (p := p)
      (fun d => d.2.2) hKvis hloc
  apply hτ.transformsTo
  intro x
  rcases x with d | u
  · change min (p d) (p ⟨o, GradedLe.refl _⟩) =
      min (τ (sem.E o d)) (gTop (D.grade o) (D.grade d.1))
    rw [gTop_of_le (show D.grade d.1 ≤ D.grade o from d.2.2), min_top_right, hread]
  · change min (extVisibilityReplace (min (p r) (p ⟨o, GradedLe.refl _⟩)) (D.grade o) off)
      (p ⟨o, GradedLe.refl _⟩) =
      min (τ (extVisibilityReplace (sem.E o r) (D.grade o) off)) (gTop (D.grade o) g₀)
    rw [gTop_of_le hg₀, min_top_right, hτ.clause5 _ _
      (by rw [gTop_of_le le_rfl]; exact le_top) _ hoff, hread]
    exact min_eq_left (extVisibilityReplace_le_of_le_selfVis hoff hKvis (min_le_right _ _))

/-! ## The family -/

variable (sem) in
/-- **A family section**: two controllers at the mixed index over the same old lower domain —
the donor row (representative-forced fresh source) labelled `wd` and the refined row
(independent fresh source in block `b`) labelled `wt` — each a faithful capped target of the
joint labelling `(p, φ)` at its own self-visible label, with the old controller dominated at
the index. -/
structure FamilySection (o : Cell D) (r : D.below (D.cell o)) (off b g₀ : ℕ)
    (p : D.below (D.cell o) → ExtOrd) (φ wd wt : ExtOrd) : Prop where
  /-- The donor controller's row. -/
  donor : TransformsTo (Sum.elim (fun d : D.below (D.cell o) => D.grade d.1) (fun _ => g₀))
    (donorSource sem o r off) (fun x => min (Sum.elim p (fun _ => φ) x) wd)
  /-- The refined controller's row. -/
  top : TransformsTo (Sum.elim (fun d : D.below (D.cell o) => D.grade d.1) (fun _ => g₀))
    (topSource sem o b g₀) (fun x => min (Sum.elim p (fun _ => φ) x) wt)
  /-- The donor controller's label is self-visible. -/
  donor_vis : SelfVis (D.grade o) wd
  /-- The refined controller's label is self-visible. -/
  top_vis : SelfVis (D.grade o) wt
  /-- The old controller is dominated at the mixed index. -/
  avail : p ⟨o, GradedLe.refl _⟩ ≤ max wd wt

/-- A mute controller: any row transforms to the bottom-capped labelling. -/
theorem transformsTo_min_bot {E : Type*} (grade : E → ℕ) (src q : E → ExtOrd) :
    TransformsTo grade src (fun x => min (q x) ⊥) := by
  have h := TransformsTo.to_bot (grade := grade) src
  convert h using 1
  funext x
  exact min_bot_right _

/-- **The intended request has a family section**: the donor controller at the face's donor
value serves the forced fresh label; the refined controller is mute. -/
theorem family_intended {o : Cell D} {r : D.below (D.cell o)} {off b g₀ : ℕ}
    (hoff : off ≤ D.grade o) (hg₀ : g₀ ≤ D.grade o) (p : D.below (D.cell o) → ExtOrd)
    (hp : RespectsSemanticsBelow sem (D.cell o) p) :
    FamilySection sem o r off b g₀ p
      (extVisibilityReplace (min (p r) (p ⟨o, GradedLe.refl _⟩)) (D.grade o) off)
      (p ⟨o, GradedLe.refl _⟩) ⊥ where
  donor := donorSource_forced hoff hg₀ p hp
  top := transformsTo_min_bot _ _ _
  donor_vis := (hp.orderly ⟨o, GradedLe.refl _⟩).symm
  top_vis := extVisibilityReplace_bot _ _
  avail := le_max_left _ _

/-- **Every fresh label at least the face's donor value has a family section** — the refuted
prescriptions included: the refined controller at the donor value serves it; the donor
controller is mute. -/
theorem family_top {o : Cell D} {r : D.below (D.cell o)} {off b g₀ : ℕ}
    (hb : ∀ d : D.below (D.cell o), sem.E o d < ofOrd (Ordinal.omega0 * b))
    (hg₀ : g₀ ≤ D.grade o) (p : D.below (D.cell o) → ExtOrd)
    (hp : RespectsSemanticsBelow sem (D.cell o) p) {φ : ExtOrd}
    (hφ : p ⟨o, GradedLe.refl _⟩ ≤ φ) :
    FamilySection sem o r off b g₀ p φ ⊥ (p ⟨o, GradedLe.refl _⟩) where
  donor := transformsTo_min_bot _ _ _
  top := topSource_transformsTo hb p hp (hp.orderly ⟨o, GradedLe.refl _⟩).symm le_rfl hφ g₀ hg₀
  donor_vis := extVisibilityReplace_bot _ _
  top_vis := (hp.orderly ⟨o, GradedLe.refl _⟩).symm
  avail := le_max_right _ _

/-! ## Positive caps for the refined row -/

/-- **Positive-cap lifting for the refined row against an arbitrary lawful ambient**: for an
ambient `(qo, F)` served by the refined row at the cap `qo`'s donor value, a cap self-visible at
the donor's grade, and prescribed data on a proper old sub-index with a self-visible fresh
label agreeing with the ambient under the cap, bountifulness completes the old face and the
refined controller — labelled the smaller of the fresh label and the completed donor value —
agrees with the ambient under the cap and serves the literal fresh label. -/
theorem topSource_positiveCap {o : Cell D} {b : ℕ}
    (hb : ∀ d : D.below (D.cell o), sem.E o d < ofOrd (Ordinal.omega0 * b))
    (hbount : sem.IsBountiful) {g₀ : ℕ} (hg₀ : g₀ ≤ D.grade o)
    {CI : Finset ι × ℕ} (hCI : CI ∈ Plan.gradedPlan D.plan) (hle : GradedLe CI (D.cell o))
    (hne : CI ≠ D.cell o) (p : D.below CI → ExtOrd) (hp : RespectsSemanticsBelow sem CI p)
    (qo : D.below (D.cell o) → ExtOrd) (hqo : RespectsSemanticsBelow sem (D.cell o) qo)
    {F : ExtOrd}
    (hamb : TransformsTo (Sum.elim (fun d : D.below (D.cell o) => D.grade d.1) (fun _ => g₀))
      (topSource sem o b g₀) (fun x => min (Sum.elim qo (fun _ => F) x) (qo ⟨o, GradedLe.refl _⟩)))
    {γ : ExtOrd} (hγ : SelfVis (D.grade o) γ)
    (hagree : ∀ d : D.below CI, min (qo (CellScheme.below.mono hle d)) γ = min (p d) γ)
    {φ : ExtOrd} (hφvis : SelfVis (D.grade o) φ) (hφ : min F γ = min φ γ) :
    ∃ (p' : D.below (D.cell o) → ExtOrd) (wt : ExtOrd),
      RespectsSemanticsBelow sem (D.cell o) p' ∧
      (∀ d : D.below (D.cell o), min (p' d) γ = min (qo d) γ) ∧
      (∀ d : D.below CI, p' (CellScheme.below.mono hle d) = p d) ∧
      SelfVis (D.grade o) wt ∧ min wt γ = min (qo ⟨o, GradedLe.refl _⟩) γ ∧
      TransformsTo (Sum.elim (fun d : D.below (D.cell o) => D.grade d.1) (fun _ => g₀))
        (topSource sem o b g₀) (fun x => min (Sum.elim p' (fun _ => φ) x) wt) := by
  -- the ambient's fresh reading is at least its donor value
  have hF : qo ⟨o, GradedLe.refl _⟩ ≤ F := by
    have h := topSource_fresh_ge hb hg₀ hamb
    change min (qo _) (qo _) ≤ min F (qo _) at h
    rw [min_self] at h
    exact (le_min_iff.mp h).1
  obtain ⟨p', hp', hagree', hres⟩ := hbount CI _ hCI (D.cell_mem o) hle hne p qo γ hp hqo hγ hagree
  have hKvis : SelfVis (D.grade o) (p' ⟨o, GradedLe.refl _⟩) :=
    (hp'.orderly ⟨o, GradedLe.refl _⟩).symm
  refine ⟨p', min φ (p' ⟨o, GradedLe.refl _⟩), hp', hagree', hres, selfVis_min hφvis hKvis, ?_,
    topSource_transformsTo hb p' hp' (selfVis_min hφvis hKvis) (min_le_right _ _)
      (min_le_left _ _) g₀ hg₀⟩
  calc min (min φ (p' ⟨o, GradedLe.refl _⟩)) γ
      = min (min φ γ) (min (p' ⟨o, GradedLe.refl _⟩) γ) := min_min_right_distrib'' _ _ _
    _ = min (min F γ) (min (qo ⟨o, GradedLe.refl _⟩) γ) := by
        rw [← hφ, hagree' ⟨o, GradedLe.refl _⟩]
    _ = min (min F (qo ⟨o, GradedLe.refl _⟩)) γ := (min_min_right_distrib'' _ _ _).symm
    _ = min (qo ⟨o, GradedLe.refl _⟩) γ := by rw [min_eq_right hF]

end Generic

/-! ## The regression instance -/

namespace ObstructionInstance

open MixedReferenceEntailment

/-- A block above every source of the donor's row on the repaired coupled domain. -/
theorem exists_block_above_U_S :
    ∃ b : ℕ, ∀ d : D₂.below (D₂.cell U_S), rowsR.E U_S d < ofOrd (Ordinal.omega0 * b) :=
  exists_block_above rowsR U_S (fun d => rowsR_coded U_S d)

/-- The display's value at the donor is `κ'`. -/
theorem display_U_S (κ κ' : ExtOrd) (hle : κ ≤ κ') :
    display κ κ' (CellScheme.below.mono memU_S₃ ⟨U_S, GradedLe.refl _⟩) = κ' :=
  (shape κ κ' hle).at_U_S

/-- **Regression, the intended request**: on the repaired coupled domain with the mixed
display, the donor controller at `κ'` serves the request `ω + off` at the representative
`({1}, 1)`; the refined controller is mute. -/
theorem regression_family_intended {κ κ' : ExtOrd} (hκ : γ₀ ≤ κ) (hle : κ ≤ κ')
    (hvκ : SelfVis 3 κ) (hvκ' : SelfVis 3 κ') {off : ℕ} (hoff : off ≤ 2) {g₀ : ℕ}
    (hg₀ : g₀ ≤ 2) (b : ℕ) :
    ∃ r : D₂.below (D₂.cell U_S), D₂.cell r.1 = ({1}, 1) ∧
      FamilySection rowsR U_S r off b g₀
        (fun d => display κ κ' (CellScheme.below.mono memU_S₃ d))
        (ofOrd (Ordinal.omega0 * (1 : ℕ) + off)) κ' ⊥ := by
  obtain ⟨x, hx⟩ := exists_rep
  have hxU : GradedLe (D₂.cell x) (D₂.cell U_S) := (rep_below_s₀old hx).trans s₀old_below_U_S
  have hK : D₂.grade U_S = 2 := congrArg Prod.snd cell_U_S
  have hoff' : off ≤ D₂.grade U_S := by rw [hK]; exact hoff
  have hg₀' : g₀ ≤ D₂.grade U_S := by rw [hK]; exact hg₀
  have h := family_intended (r := ⟨x, hxU⟩) (b := b) hoff' hg₀'
    (fun d => display κ κ' (CellScheme.below.mono memU_S₃ d))
    ((display_respects hκ hle hvκ hvκ').mono memU_S₃)
  refine ⟨⟨x, hxU⟩, hx, ?_⟩
  have hrep : display κ κ' (CellScheme.below.mono memU_S₃ ⟨x, hxU⟩) = v₀ :=
    display_rep κ κ' hle hx _
  have hforced : extVisibilityReplace (min v₀ κ') (D₂.grade U_S) off =
      ofOrd (Ordinal.omega0 * (1 : ℕ) + off) := by
    rw [min_eq_left (v₀_le_donor hκ hle), hK]
    unfold v₀
    exact extVisibilityReplace_rep (limitPart_omega0_mul _) (by decide : 1 < 2)
  simp only [hrep, display_U_S κ κ' hle] at h
  rw [hforced] at h
  exact h

/-- **Regression, the refuted prescriptions at or above `κ'`**: every fresh label at least the
display's donor value has a family section — the refined controller at `κ'` serves it, the
donor controller mute. -/
theorem regression_family_top {κ κ' : ExtOrd} (hκ : γ₀ ≤ κ) (hle : κ ≤ κ')
    (hvκ : SelfVis 3 κ) (hvκ' : SelfVis 3 κ') (off : ℕ) {g₀ : ℕ} (hg₀ : g₀ ≤ 2)
    {φ : ExtOrd} (hφ : κ' ≤ φ) :
    ∃ (r : D₂.below (D₂.cell U_S)) (b : ℕ), D₂.cell r.1 = ({1}, 1) ∧
      FamilySection rowsR U_S r off b g₀
        (fun d => display κ κ' (CellScheme.below.mono memU_S₃ d)) φ ⊥ κ' := by
  obtain ⟨x, hx⟩ := exists_rep
  obtain ⟨b, hb⟩ := exists_block_above_U_S
  have hxU : GradedLe (D₂.cell x) (D₂.cell U_S) := (rep_below_s₀old hx).trans s₀old_below_U_S
  have hK : D₂.grade U_S = 2 := congrArg Prod.snd cell_U_S
  have hg₀' : g₀ ≤ D₂.grade U_S := by rw [hK]; exact hg₀
  have hφ' : display κ κ' (CellScheme.below.mono memU_S₃ ⟨U_S, GradedLe.refl _⟩) ≤ φ := by
    rw [display_U_S κ κ' hle]; exact hφ
  have h := family_top (r := ⟨x, hxU⟩) (off := off) hb hg₀'
    (fun d => display κ κ' (CellScheme.below.mono memU_S₃ d))
    ((display_respects hκ hle hvκ hvκ').mono memU_S₃) (φ := φ) hφ'
  simp only [display_U_S κ κ' hle] at h
  exact ⟨⟨x, hxU⟩, b, hx, h⟩

end ObstructionInstance

end VaughtConjecture.Knight

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.RelabelWitness
section _Consolidated_006

/-! # Relabelling witnesses at a non-limit cut, and relabelled decoding

The reviewer's qualification (2026-09-17): the relabelling that serves the intermediate cells
carrying a copy of `H₀old` must fix the request as well as the proper old readings; for offsets
at most two, cutting at `ω + 3` fits, and the request's position relative to the cut must be
stated explicitly.  This file provides the two generic tools.

**A witness at a non-limit cut** (`witness_cutRelabel`).  `spliceAt (ω·t + c) id w` — the
identity below `ω·t + c`, the constant `w` from there on — is a `gTop K`-witness whenever
`K < c`, `w` is self-visible at `K`, and `ω·t + c ≤ w`.  Clause 5 holds because visibility
replacement at thresholds `k ≤ K < c` with offsets `i ≤ k` never crosses the cut
(`extVisibilityReplace_lt_cut`, `cut_le_extVisibilityReplace`).  This differs from
`witness_spliceAt`, whose cut is a block floor.

**Relabelled decoding** (`recode_transformsTo_relabel`).  The decoding shifter is itself a
`gTop l`-witness (`shift_witness_top`); composed with any bottom-reflecting `gTop K`-witness
`φ` (`K ≥ l`) it yields a faithful transformation from the recoding at `l` of a keyed labelling
`p` to `φ ∘ p`.  With `φ` the identity this is `recode_transformsTo` at cap `⊤`.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-! ## Replacement does not cross a cut `ω·t + c` at thresholds below `c` -/

/-- Below the cut stays below: `x < ω·t + c` and `i < c` give `R_k^i x < ω·t + c`. -/
theorem extVisibilityReplace_lt_cut {t c : ℕ} {x : ExtOrd}
    (hx : x < ofOrd (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal))) {k i : ℕ} (hi : i < c) :
    extVisibilityReplace x k i < ofOrd (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal)) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · rw [extVisibilityReplace_bot]; exact bot_lt_ofOrd _
  · exact absurd hx not_top_lt
  · rw [extVisibilityReplace_ofOrd, ofOrd_lt_ofOrd]
    rw [ofOrd_lt_ofOrd] at hx
    obtain ⟨c', rfl⟩ : ∃ c', c = c' + 1 := ⟨c - 1, by omega⟩
    have hβ : β ≤ Ordinal.omega0 * (t : Ordinal) + (c' : Ordinal) := by
      rw [Nat.cast_succ, ← add_assoc] at hx
      exact Order.lt_add_one_iff.mp hx
    have h := visibilityReplace_le_add_of_le_of_limitPart_eq (limitPart_mul_nat t) hβ k
      (show i ≤ c' by omega)
    rw [Nat.cast_succ, ← add_assoc]
    exact Order.lt_add_one_iff.mpr h

/-- At or above the cut stays there: `ω·t + c ≤ x` and `i ≤ k ≤ c` give
`ω·t + c ≤ R_k^i x`. -/
theorem cut_le_extVisibilityReplace {t c : ℕ} {x : ExtOrd}
    (hx : ofOrd (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal)) ≤ x) {k i : ℕ} (hk : k ≤ c)
    (hi : i ≤ k) :
    ofOrd (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal)) ≤ extVisibilityReplace x k i := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · exact absurd hx (not_ofOrd_le_bot _)
  · rw [extVisibilityReplace_top]; exact le_top
  · rw [extVisibilityReplace_ofOrd, ofOrd_le_ofOrd]
    rw [ofOrd_le_ofOrd] at hx
    rcases hx.lt_or_eq with hlt | heq
    · exact le_visibilityReplace_of_lt_of_limitPart_eq (limitPart_mul_nat t) hlt hk hi
    · rw [← heq, visibilityReplace_of_not_lt]
      rw [finitePart_mul_add]
      exact not_lt.mpr hk

/-! ## The cut relabelling -/

/-- **A witness at a non-limit cut**: the identity below `ω·t + c`, the constant `w` from there
on, is a `gTop K`-witness when `K < c`, `w` is self-visible at `K`, and `ω·t + c ≤ w`. -/
theorem witness_cutRelabel {K t c : ℕ} (hKc : K < c) {w : ExtOrd} (hw : SelfVis K w)
    (hcw : ofOrd (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal)) ≤ w) :
    Witness (gTop K) (spliceAt (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal)) id w) where
  anti := (witness_id K).anti
  vis := (witness_id K).vis
  bot := by rw [spliceAt_of_lt (bot_lt_ofOrd _)]; rfl
  mono := by
    intro x y hxy
    by_cases hx : x < ofOrd (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal))
    · rw [spliceAt_of_lt hx]
      by_cases hy : y < ofOrd (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal))
      · rw [spliceAt_of_lt hy]; exact hxy
      · rw [spliceAt_of_le (not_lt.mp hy)]; exact hx.le.trans hcw
    · have hx' := not_lt.mp hx
      rw [spliceAt_of_le hx', spliceAt_of_le (hx'.trans hxy)]
  clause5 := by
    intro α k hα i hi
    by_cases hk : k ≤ K
    · by_cases hx : α < ofOrd (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal))
      · rw [spliceAt_of_lt hx, spliceAt_of_lt (extVisibilityReplace_lt_cut hx (by omega))]
        rfl
      · have hx' := not_lt.mp hx
        rw [spliceAt_of_le hx',
          spliceAt_of_le (cut_le_extVisibilityReplace hx' (by omega) hi)]
        exact (extVisibilityReplace_eq_of_selfVis hw hk).symm
    · rw [gTop_of_gt (not_le.mp hk)] at hα
      have h0 := le_bot_iff.mp hα
      have hαb : α = ⊥ := by
        by_cases hx : α < ofOrd (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal))
        · rw [spliceAt_of_lt hx] at h0; exact h0
        · rw [spliceAt_of_le (not_lt.mp hx)] at h0
          exact absurd (h0 ▸ hcw) (not_ofOrd_le_bot _)
      subst hαb
      rw [extVisibilityReplace_bot, h0, extVisibilityReplace_bot]

/-- The cut relabelling reflects bottom when its constant is above the cut. -/
theorem cutRelabel_bot_reflecting {t c : ℕ} {w : ExtOrd}
    (hcw : ofOrd (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal)) ≤ w) (x : ExtOrd)
    (h : spliceAt (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal)) id w x = ⊥) : x = ⊥ := by
  by_cases hx : x < ofOrd (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal))
  · rw [spliceAt_of_lt hx] at h; exact h
  · rw [spliceAt_of_le (not_lt.mp hx)] at h
    exact absurd (h ▸ hcw) (not_ofOrd_le_bot _)

/-- The cut relabelling is bounded by its constant when the constant is above the cut. -/
theorem cutRelabel_le {t c : ℕ} {w : ExtOrd}
    (hcw : ofOrd (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal)) ≤ w) (x : ExtOrd) :
    spliceAt (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal)) id w x ≤ w := by
  by_cases hx : x < ofOrd (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal))
  · rw [spliceAt_of_lt hx]; exact hx.le.trans hcw
  · rw [spliceAt_of_le (not_lt.mp hx)]

/-- The cut relabelling preserves self-visibility at thresholds where its constant is
self-visible. -/
theorem cutRelabel_selfVis {t c K : ℕ} {w : ExtOrd} (hw : SelfVis K w) {x : ExtOrd}
    (hx : SelfVis K x) :
    SelfVis K (spliceAt (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal)) id w x) := by
  by_cases h : x < ofOrd (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal))
  · rw [spliceAt_of_lt h]; exact hx
  · rw [spliceAt_of_le (not_lt.mp h)]; exact hw

/-! ## Relabelled decoding -/

/-- The decoding shifter at cap `⊤` is a `gTop l`-witness. -/
theorem shift_witness_top (l : ℕ) (S : Finset Ordinal.{0}) : Witness (gTop l) (shift l S ⊤) where
  anti := (witness_id l).anti
  vis := (witness_id l).vis
  bot := shift_bot l S ⊤
  mono := shift_mono l S ⊤ (extVisibilityReplace_top _ _) (fun _ _ => le_top)
  clause5 := by
    intro α k hle i hi
    by_cases hk : k ≤ l
    · exact shift_evr_of_le l S ⊤ (extVisibilityReplace_top _ _) hk α hi
    · rw [gTop_of_gt (not_le.mp hk)] at hle
      have h0 : shift l S ⊤ α = ⊥ := le_bot_iff.mp hle
      rw [shift_evr_of_bot l S ⊤ α k i h0, h0]
      simp

/-- Decoding inverts the recoding on keyed values. -/
theorem shift_recode_of_inVals {l : ℕ} {S : Finset Ordinal.{0}} {x : ExtOrd}
    (h : InVals S x) : shift l S ⊤ (recode l S x) = x := by
  rcases h with h | h | ⟨v, hv, h⟩ <;> rw [h]
  · rw [recode_bot, shift_bot]
  · rw [recode_top, shift_capCode]
  · rw [recode_ofOrd, shift_code l S ⊤ hv]

/-- **Relabelled decoding**: the recoding at `l` of a keyed labelling `p` transforms faithfully
to `φ ∘ p` for every bottom-reflecting `gTop K`-witness `φ` with `l ≤ K`. -/
theorem recode_transformsTo_relabel {D : Type*} {l : ℕ} {S : Finset Ordinal.{0}}
    (grade : D → ℕ) (hgr : ∀ d, grade d ≤ l) (p : D → ExtOrd) (hp : ∀ d, InVals S (p d))
    {K : ℕ} (hlK : l ≤ K) {φ : ExtOrd → ExtOrd} (hφ : Witness (gTop K) φ)
    (hbot : ∀ x, φ x = ⊥ → x = ⊥) :
    TransformsTo grade (fun d => recode l S (p d)) (fun d => φ (p d)) :=
  (Witness.comp_of_bottom_reflecting (shift_witness_top l S) hφ hlK hbot).transformsTo
    (fun d => by
      change φ (p d) = min (φ (shift l S ⊤ (recode l S (p d)))) (gTop l (grade d))
      rw [shift_recode_of_inVals (hp d), gTop_of_le (hgr d), min_eq_left le_top])

/-! ## Cuts at an arbitrary limit part, and replacement-closed cuts -/

/-- Below the cut `μ + c` stays below, for `μ` a limit part. -/
theorem extVisibilityReplace_lt_cut' {μ : Ordinal.{0}} (hμ : limitPart μ = μ) {c : ℕ}
    {x : ExtOrd} (hx : x < ofOrd (μ + (c : Ordinal))) {k i : ℕ} (hi : i < c) :
    extVisibilityReplace x k i < ofOrd (μ + (c : Ordinal)) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · rw [extVisibilityReplace_bot]; exact bot_lt_ofOrd _
  · exact absurd hx not_top_lt
  · rw [extVisibilityReplace_ofOrd, ofOrd_lt_ofOrd]
    rw [ofOrd_lt_ofOrd] at hx
    obtain ⟨c', rfl⟩ : ∃ c', c = c' + 1 := ⟨c - 1, by omega⟩
    have hβ : β ≤ μ + (c' : Ordinal) := by
      rw [Nat.cast_succ, ← add_assoc] at hx
      exact Order.lt_add_one_iff.mp hx
    have h := visibilityReplace_le_add_of_le_of_limitPart_eq hμ hβ k (show i ≤ c' by omega)
    rw [Nat.cast_succ, ← add_assoc]
    exact Order.lt_add_one_iff.mpr h

/-- At or above the cut `μ + c` stays there, for `μ` a limit part. -/
theorem cut_le_extVisibilityReplace' {μ : Ordinal.{0}} (hμ : limitPart μ = μ) {c : ℕ}
    {x : ExtOrd} (hx : ofOrd (μ + (c : Ordinal)) ≤ x) {k i : ℕ} (hk : k ≤ c) (hi : i ≤ k) :
    ofOrd (μ + (c : Ordinal)) ≤ extVisibilityReplace x k i := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · exact absurd hx (not_ofOrd_le_bot _)
  · rw [extVisibilityReplace_top]; exact le_top
  · rw [extVisibilityReplace_ofOrd, ofOrd_le_ofOrd]
    rw [ofOrd_le_ofOrd] at hx
    rcases hx.lt_or_eq with hlt | heq
    · exact le_visibilityReplace_of_lt_of_limitPart_eq hμ hlt hk hi
    · rw [← heq, visibilityReplace_of_not_lt]
      rw [finitePart_limitPart_add_nat' hμ]
      exact not_lt.mpr hk

/-- A cut `θ` is **replacement-closed at `K`**: at thresholds `k ≤ K` with offsets `i ≤ k`,
replacement preserves being below `θ`. -/
def CutClosed (K : ℕ) (θ : ExtOrd) : Prop :=
  ∀ (x : ExtOrd) (k i : ℕ), k ≤ K → i ≤ k → (extVisibilityReplace x k i < θ ↔ x < θ)

theorem cutClosed_ofOrd {K : ℕ} {μ : Ordinal.{0}} (hμ : limitPart μ = μ) {c : ℕ} (hKc : K < c) :
    CutClosed K (ofOrd (μ + (c : Ordinal))) := by
  intro x k i hk hi
  constructor
  · intro h
    by_contra hx
    exact absurd h (not_lt.mpr (cut_le_extVisibilityReplace' hμ (not_lt.mp hx) (by omega) hi))
  · intro h
    exact extVisibilityReplace_lt_cut' hμ h (by omega)

theorem cutClosed_top (K : ℕ) : CutClosed K ⊤ := by
  intro x k i _ _
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · rw [extVisibilityReplace_bot]
  · rw [extVisibilityReplace_top]
  · rw [extVisibilityReplace_ofOrd]
    exact ⟨fun _ => ofOrd_lt_top _, fun _ => ofOrd_lt_top _⟩

/-- A nonbottom value self-visible at grade three is a replacement-closed cut at `2`. -/
theorem cutClosed_of_selfVis {θ : ExtOrd} (hv : SelfVis 3 θ) (hne : θ ≠ ⊥) : CutClosed 2 θ := by
  rcases ExtOrd.cases θ with rfl | rfl | ⟨ν, rfl⟩
  · exact absurd rfl hne
  · exact cutClosed_top 2
  · have hfp : 3 ≤ finitePart ν := selfVis_ofOrd_iff.mp hv
    have hμ : limitPart (limitPart ν) = limitPart ν := by
      have := limitPart_limitPart_add_nat ν 0
      rwa [Nat.cast_zero, add_zero] at this
    have hdec : ν = limitPart ν + (finitePart ν : Ordinal) := (limitPart_add_finitePart ν).symm
    rw [hdec]
    exact cutClosed_ofOrd hμ (by omega)

/-- **The cut splice**: `τ` below `θ`, the constant `w` from `θ` on. -/
noncomputable def cutIf (θ : ExtOrd) (τ : ExtOrd → ExtOrd) (w x : ExtOrd) : ExtOrd :=
  if x < θ then τ x else w

theorem cutIf_of_lt {θ : ExtOrd} {τ : ExtOrd → ExtOrd} {w x : ExtOrd} (h : x < θ) :
    cutIf θ τ w x = τ x := by
  unfold cutIf; exact ite_eq_left h

theorem cutIf_of_le {θ : ExtOrd} {τ : ExtOrd → ExtOrd} {w x : ExtOrd} (h : θ ≤ x) :
    cutIf θ τ w x = w := by
  unfold cutIf; exact ite_eq_right (not_lt.mpr h)

/-- **A witness at a replacement-closed cut**: `τ` below `θ`, the constant `w` from `θ` on, is a
`gTop K`-witness when `θ` is replacement-closed at `K` and positive, `τ` is a bottom-reflecting
`gTop K`-witness, `w` is self-visible at `K` and nonbottom, and `τ` is bounded by `w` below the
cut. -/
theorem witness_cutIf {K : ℕ} {θ : ExtOrd} (hθ : CutClosed K θ) (hθ0 : (⊥ : ExtOrd) < θ)
    {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop K) τ) (hτbot : ∀ x, τ x = ⊥ → x = ⊥)
    {w : ExtOrd} (hw : SelfVis K w) (hwne : w ≠ ⊥) (hle : ∀ x, x < θ → τ x ≤ w) :
    Witness (gTop K) (cutIf θ τ w) where
  anti := (witness_id K).anti
  vis := (witness_id K).vis
  bot := by rw [cutIf_of_lt hθ0]; exact hτ.bot
  mono := by
    intro x y hxy
    by_cases hx : x < θ
    · rw [cutIf_of_lt hx]
      by_cases hy : y < θ
      · rw [cutIf_of_lt hy]; exact hτ.mono hxy
      · rw [cutIf_of_le (not_lt.mp hy)]; exact hle x hx
    · have hx' := not_lt.mp hx
      rw [cutIf_of_le hx', cutIf_of_le (hx'.trans hxy)]
  clause5 := by
    intro α k hα i hi
    by_cases hk : k ≤ K
    · by_cases hx : α < θ
      · rw [cutIf_of_lt hx] at hα
        rw [cutIf_of_lt hx, cutIf_of_lt ((hθ α k i hk hi).mpr hx)]
        exact hτ.clause5 α k hα i hi
      · have hx' := not_lt.mp hx
        rw [cutIf_of_le hx', cutIf_of_le (not_lt.mp (fun h => hx ((hθ α k i hk hi).mp h)))]
        exact (extVisibilityReplace_eq_of_selfVis hw hk).symm
    · rw [gTop_of_gt (not_le.mp hk)] at hα
      have h0 := le_bot_iff.mp hα
      have hαb : α = ⊥ := by
        by_cases hx : α < θ
        · rw [cutIf_of_lt hx] at h0; exact hτbot α h0
        · rw [cutIf_of_le (not_lt.mp hx)] at h0; exact absurd h0 hwne
      subst hαb
      rw [extVisibilityReplace_bot, h0, extVisibilityReplace_bot]

theorem cutIf_bot_reflecting {θ : ExtOrd} {τ : ExtOrd → ExtOrd} (hτbot : ∀ x, τ x = ⊥ → x = ⊥)
    {w : ExtOrd} (hwne : w ≠ ⊥) (x : ExtOrd) (h : cutIf θ τ w x = ⊥) : x = ⊥ := by
  by_cases hx : x < θ
  · rw [cutIf_of_lt hx] at h; exact hτbot x h
  · rw [cutIf_of_le (not_lt.mp hx)] at h; exact absurd h hwne

theorem cutIf_le {θ : ExtOrd} {τ : ExtOrd → ExtOrd} {w : ExtOrd} (hle : ∀ x, x < θ → τ x ≤ w)
    (x : ExtOrd) : cutIf θ τ w x ≤ w := by
  by_cases hx : x < θ
  · rw [cutIf_of_lt hx]; exact hle x hx
  · rw [cutIf_of_le (not_lt.mp hx)]

theorem cutIf_selfVis {K : ℕ} {θ : ExtOrd} {τ : ExtOrd → ExtOrd} {w : ExtOrd} (hw : SelfVis K w)
    {x : ExtOrd} (hx : SelfVis K (τ x)) : SelfVis K (cutIf θ τ w x) := by
  by_cases h : x < θ
  · rw [cutIf_of_lt h]; exact hx
  · rw [cutIf_of_le (not_lt.mp h)]; exact hw

end VaughtConjecture.Knight

end

end _Consolidated_006
