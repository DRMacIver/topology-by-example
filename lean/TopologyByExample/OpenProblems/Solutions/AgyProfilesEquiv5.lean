/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# Cross-file equivalences (Batch 5)

Proves four exact ZFC equivalences between open problems across the catalogue:
- `TBE-OP-0174` ↔ `TBE-OP-0045` (Borel two-point set in the plane)
- `TBE-OP-0835` ↔ `TBE-OP-0210` (MacGibbon's problem on perfectly normal compact convex sets)
- `TBE-OP-1660` ↔ `TBE-OP-0925` (Rogers's problem on hereditarily equivalent continua)
- `TBE-OP-3492` ↔ `TBE-OP-1721` (Kodama–Gruenhage Σ-product of Lašnev spaces problem)

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv5

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
open TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
open TopologyByExample.OpenProblems.Opit2Ch01To17
open TopologyByExample.OpenProblems.PearlTopologyProceedings2
open TopologyByExample.OpenProblems.RecentProgress2
open TopologyByExample.OpenProblems.RecentProgress3Part1
open TopologyByExample.OpenProblems.RecentProgress3Part2

/-! ### 1. `TBE-OP-0174` ↔ `TBE-OP-0045` -/

private theorem card_eq_two_iff_exists_pair {α : Type} (A : Set α) :
    (#A = (2 : Cardinal.{0})) ↔ ∃ p q : α, p ≠ q ∧ A = {p, q} := by
  constructor
  · intro hcard
    have h2 : #A = #(Fin 2) := by simpa using hcard
    obtain ⟨e⟩ := Cardinal.eq.mp h2
    refine ⟨(e.symm 0).val, (e.symm 1).val, ?_, ?_⟩
    · intro heq
      have : (0 : Fin 2) = 1 := e.symm.injective (Subtype.ext heq)
      exact absurd this (by decide)
    · ext x
      simp only [mem_insert_iff, mem_singleton_iff]
      constructor
      · intro hx
        have hcases : e ⟨x, hx⟩ = 0 ∨ e ⟨x, hx⟩ = 1 := by
          rcases e ⟨x, hx⟩ with ⟨k, hk⟩
          interval_cases k
          · left; rfl
          · right; rfl
        rcases hcases with h | h
        · left
          exact (congrArg Subtype.val (e.symm_apply_eq.mpr h.symm)).symm
        · right
          exact (congrArg Subtype.val (e.symm_apply_eq.mpr h.symm)).symm
      · rintro (rfl | rfl)
        · exact (e.symm 0).property
        · exact (e.symm 1).property
  · rintro ⟨p, q, hpq, rfl⟩
    classical
    let e : ({p, q} : Set α) ≃ Fin 2 :=
      { toFun := fun x ↦ if x.val = p then 0 else 1
        invFun := fun i ↦ if i = 0 then ⟨p, Or.inl rfl⟩ else ⟨q, Or.inr rfl⟩
        left_inv := fun ⟨x, hx⟩ ↦ by
          rcases hx with rfl | rfl
          · simp
          · simp [hpq.symm]
        right_inv := fun i ↦ by
          rcases i with ⟨k, hk⟩
          interval_cases k
          · simp
          · simp [hpq.symm] }
    rw [Cardinal.mk_congr e]
    simp

/-- `TBE-OP-0174` is equivalent to `TBE-OP-0045`. -/
theorem op0174_iff_op0045 :
    ExistsBorelTwoPointSetInPlane ↔ MauldinBorelTwoPointSetInPlane := by
  constructor
  · rintro ⟨S, hBorel, htwo⟩
    refine ⟨S, hBorel, fun L hL ↦ ?_⟩
    obtain ⟨a, b, c, hab, rfl⟩ := hL
    exact (card_eq_two_iff_exists_pair _).mp (htwo a b c hab)
  · rintro ⟨M, hBorel, htwo⟩
    refine ⟨M, hBorel, fun a b c hab ↦ ?_⟩
    exact (card_eq_two_iff_exists_pair _).mpr (htwo _ ⟨a, b, c, hab, rfl⟩)

/-! ### 2. `TBE-OP-0835` ↔ `TBE-OP-0210` -/

/-- `TBE-OP-0835` is equivalent to `TBE-OP-0210`. -/
theorem op0835_iff_op0210 :
    ConvexCompactPerfectlyNormalMetrizable ↔
      MacGibbonPerfectlyNormalCompactConvexMetrizable := by
  constructor
  · intro h E _ add zero neg smul hT2 hassoc hcomm hadd_zero hadd_neg
      hadd_smul hsmul_add hmul_smul hone_smul hcont_add hcont_smul hloc K hKc hKconv hKpn
    have hzero_add : ∀ x : E, add zero x = x := fun x ↦ by
      rw [hcomm, hadd_zero]
    have hneg_add : ∀ x : E, add (neg x) x = zero := fun x ↦ by
      rw [hcomm, hadd_neg]
    let _ : Add E := ⟨add⟩
    let _ : Zero E := ⟨zero⟩
    let _ : Neg E := ⟨neg⟩
    let instACG : AddCommGroup E :=
      { add := add
        add_assoc := hassoc
        zero := zero
        zero_add := hzero_add
        add_zero := hadd_zero
        nsmul := nsmulRec
        nsmul_zero := fun _ ↦ rfl
        nsmul_succ := fun _ _ ↦ rfl
        neg := neg
        zsmul := zsmulRec
        zsmul_zero' := fun _ ↦ rfl
        zsmul_succ' := fun _ _ ↦ rfl
        zsmul_neg' := fun _ _ ↦ rfl
        neg_add_cancel := hneg_add
        add_comm := hcomm }
    have hsmul_zero : ∀ a : ℝ, smul a zero = zero := fun a ↦ by
      have h1 : add (smul a zero) (smul a zero) = smul a zero := by
        rw [← hsmul_add, hadd_zero]
      have h2 := congrArg (fun u ↦ add u (neg (smul a zero))) h1
      rw [hassoc, hadd_neg, hadd_zero] at h2
      exact h2
    have hzero_smul : ∀ x : E, smul 0 x = zero := fun x ↦ by
      have h1 : add (smul 0 x) (smul 0 x) = smul 0 x := by
        rw [← hadd_smul, zero_add]
      have h2 := congrArg (fun u ↦ add u (neg (smul 0 x))) h1
      rw [hassoc, hadd_neg, hadd_zero] at h2
      exact h2
    let instMod : @Module ℝ E _ instACG.toAddCommMonoid :=
      { smul := smul
        one_smul := hone_smul
        mul_smul := hmul_smul
        smul_zero := hsmul_zero
        smul_add := hsmul_add
        add_smul := hadd_smul
        zero_smul := hzero_smul }
    exact @h E instACG instMod _ K ⟨hT2, hcont_add, hcont_smul, hloc⟩ hKc hKconv hKpn
  · intro h E _ _ _ K ⟨hT2, hcont_add, hcont_smul, hloc⟩ hKc hKconv hKpn
    exact h E (· + ·) 0 (- ·) (· • ·) hT2 add_assoc add_comm add_zero add_neg_cancel
      add_smul smul_add mul_smul (fun x ↦ one_smul ℝ x) hcont_add hcont_smul hloc
      K hKc hKconv hKpn

/-! ### 3. `TBE-OP-1660` ↔ `TBE-OP-0925` -/

/-- `TBE-OP-1660` is equivalent to `TBE-OP-0925`. -/
theorem op1660_iff_op0925 :
    RogersHereditarilyEquivalentHasSpanZero ↔ RogersHereditarilyEquivalentSpanZero := by
  constructor
  · intro h X _ hcont hhe ⟨ε, hε, Z, hZc, hZconn, hZne, hproj, hdist⟩
    exact h X hcont hhe ⟨ε, Z, hε, hZc, hZconn, hZne, hproj, hdist⟩
  · intro h X _ hcont hhe ⟨ε, Z, hε, hZc, hZconn, hZne, hproj, hdist⟩
    exact h X hcont hhe ⟨ε, hε, Z, hZc, hZconn, hZne, hproj, hdist⟩

/-! ### 4. `TBE-OP-3492` ↔ `TBE-OP-1721` -/

private theorem t2Space_of_closed_surj_from_metrizable {X M : Type}
    [TopologicalSpace X] [TopologicalSpace M] [T1Space X] [TopologicalSpace.MetrizableSpace M]
    (f : M → X) (hcont : Continuous f) (hclosed : IsClosedMap f) (hsurj : Function.Surjective f) :
    T2Space X := by
  let _ : MetricSpace M := TopologicalSpace.metrizableSpaceMetric M
  refine ⟨fun x y hxy ↦ ?_⟩
  have hxcl : IsClosed (f ⁻¹' {x}) := isClosed_singleton.preimage hcont
  have hycl : IsClosed (f ⁻¹' {y}) := isClosed_singleton.preimage hcont
  have hdisj : Disjoint (f ⁻¹' {x}) (f ⁻¹' {y}) := by
    rw [Set.disjoint_left]
    intro m hmx hmy
    exact hxy (hmx.symm.trans hmy)
  obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ := normal_separation hxcl hycl hdisj
  refine ⟨(f '' Uᶜ)ᶜ, (f '' Vᶜ)ᶜ, (hclosed Uᶜ hUo.isClosed_compl).isOpen_compl,
    (hclosed Vᶜ hVo.isClosed_compl).isOpen_compl, ?_, ?_, ?_⟩
  · rintro ⟨m, hmU, rfl⟩
    exact hmU (hxU rfl)
  · rintro ⟨m, hmV, rfl⟩
    exact hmV (hyV rfl)
  · rw [Set.disjoint_left]
    intro z hzU hzV
    obtain ⟨m, rfl⟩ := hsurj z
    have hmU : m ∈ U := by
      by_contra hnot
      exact hzU ⟨m, hnot, rfl⟩
    have hmV : m ∈ V := by
      by_contra hnot
      exact hzV ⟨m, hnot, rfl⟩
    exact Set.disjoint_left.mp hUV hmU hmV

private theorem lasnev_iff {X : Type} [TopologicalSpace X] :
    RecentProgress3Part2.IsLasnevSpace X ↔ RecentProgress2.IsLasnevSpace X := by
  constructor
  · rintro ⟨hT2, M, tM, f, hmet, hcont, hclosed, hsurj⟩
    exact ⟨inferInstance, M, tM, f, hmet, hcont, hclosed, hsurj⟩
  · rintro ⟨hT1, M, tM, f, hmet, hcont, hclosed, hsurj⟩
    exact ⟨t2Space_of_closed_surj_from_metrizable f hcont hclosed hsurj,
      M, tM, f, hmet, hcont, hclosed, hsurj⟩

/-- `TBE-OP-3492` is equivalent to `TBE-OP-1721`. -/
theorem op3492_iff_op1721 :
    KodamaZfcNonNormalSigmaProductLasnevSpaces ↔
      GruenhageKodamaZfcNonNormalSigmaProductLasnevSpaces := by
  constructor
  · rintro ⟨I, X, tX, s, hlas, hnn⟩
    exact ⟨I, X, tX, s, fun i ↦ lasnev_iff.mp (hlas i), hnn⟩
  · rintro ⟨I, X, tX, s, hlas, hnn⟩
    exact ⟨I, X, tX, s, fun i ↦ lasnev_iff.mpr (hlas i), hnn⟩

end TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv5
