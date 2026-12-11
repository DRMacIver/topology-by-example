/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals

/-!
# Thinning a countable set by a pseudo-intersection

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing

variable {M : Set ZFSet.{0}} [TransitiveModel M]

private theorem finite_zfNat (k : ℕ) : (zfNat.{0} k).toSet.Finite := by
  induction k with
  | zero =>
    exact (Set.finite_empty : (∅ : Set ZFSet.{0}).Finite).subset
      (fun x hx => (ZFSet.notMem_empty x hx).elim)
  | succ k ih =>
    exact (ih.insert (zfNat k)).subset fun x hx =>
      Set.mem_insert_iff.mpr (ZFSet.mem_insert_iff.mp hx)

omit [TransitiveModel M] in
private theorem finite_of_internal {X : ZFSet.{0}} (hX : IsFiniteIn M X) : X.toSet.Finite := by
  obtain ⟨k, f, _, _, hf⟩ := hX
  refine ((finite_zfNat k).image (apply f)).subset fun x hx => ?_
  obtain ⟨n, hn, hnx⟩ := hf.2 x hx
  exact ⟨n, hn, apply_eq_of_mem (isFunction_of_isFunc hf.1) hnx⟩

private theorem exists_internal_finite_choice {X : Set ZFSet.{0}} (hX : X.Finite)
    {A : ZFSet.{0}} (hA : A ∈ M) {R : ZFSet.{0} → ZFSet.{0} → Prop}
    (hR : ∀ x ∈ X, ∃ U ∈ A, R x U) :
    ∃ B ∈ M, B ⊆ A ∧ IsFiniteIn M B ∧ ∀ x ∈ X, ∃ U ∈ B, R x U := by
  refine Set.Finite.induction_on
    (motive := fun X _ => (∀ x ∈ X, ∃ U ∈ A, R x U) →
      ∃ B ∈ M, B ⊆ A ∧ IsFiniteIn M B ∧ ∀ x ∈ X, ∃ U ∈ B, R x U)
    X hX (fun _ => ⟨∅, TransitiveModel.empty_mem M, ZFSet.empty_subset _,
      isFiniteIn_empty, fun x hx => (Set.notMem_empty x hx).elim⟩) ?_ hR
  intro x X _ _ ih h
  obtain ⟨U, hU, hxU⟩ := h x (Set.mem_insert _ _)
  obtain ⟨B, hBM, hBA, hBfin, hB⟩ :=
    ih fun y hy => h y (Set.mem_insert_of_mem _ hy)
  have hUM := TransitiveModel.trans hA hU
  refine ⟨insert U B, TransitiveModel.insert_mem hUM hBM, ?_,
    isFiniteIn_insert hUM hBM hBfin, ?_⟩
  · intro V hV
    rcases ZFSet.mem_insert_iff.mp hV with rfl | hV
    · exact hU
    · exact hBA hV
  · intro y hy
    rcases Set.mem_insert_iff.mp hy with rfl | hy
    · exact ⟨U, ZFSet.mem_insert _ _, hxU⟩
    · obtain ⟨V, hV, hyV⟩ := hB y hy
      exact ⟨V, ZFSet.mem_insert_iff.mpr (Or.inr hV), hyV⟩

private theorem finite_of_nat_bound {D f N : ZFSet.{0}}
    (hf : IsInjection D ZFSet.omega f) (hN : N ∈ ZFSet.omega) :
    {x | x ∈ D ∧ N ∉ apply f x}.Finite := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hN
  refine Set.Finite.of_injOn (f := apply f) (t := (zfNat (k + 1)).toSet)
    (fun x hx => ?_) (fun x hx y hy heq => hf.apply_inj hx.1 hy.1 heq)
    (finite_zfNat (k + 1))
  obtain ⟨m, hm⟩ := mem_omega_iff.mp (apply_mem_codomain hf.1 hx.1)
  have hle : m ≤ k := by
    exact Nat.le_of_not_gt (fun h => hx.2 (hm ▸ zfNat_mem_iff.mpr h))
  change apply f x ∈ zfNat (k + 1)
  exact hm.symm ▸ zfNat_mem_iff.mpr (Nat.lt_succ_of_le hle)

private theorem finite_subset_omega_bound {S : Set ZFSet.{0}} (hS : S.Finite)
    (hω : S ⊆ ZFSet.omega.toSet) :
    ∃ N ∈ ZFSet.omega, ∀ n ∈ S, N ∉ n := by
  refine Set.Finite.induction_on
    (motive := fun S _ => S ⊆ ZFSet.omega.toSet →
      ∃ N ∈ ZFSet.omega, ∀ n ∈ S, N ∉ n) S hS
    (fun _ => ⟨zfNat 0, zfNat_mem_omega 0, fun n hn => (Set.notMem_empty n hn).elim⟩) ?_ hω
  intro a S _ _ ih h
  obtain ⟨N, hN, hSN⟩ := ih fun n hn => h (Set.mem_insert_of_mem _ hn)
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hN
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp (h (Set.mem_insert _ _))
  refine ⟨zfNat (max k j), zfNat_mem_omega _, fun n hn hlt => ?_⟩
  rcases Set.mem_insert_iff.mp hn with rfl | hn
  · exact (not_lt_of_ge (le_max_right k j)) (zfNat_mem_iff.mp hlt)
  · obtain ⟨i, rfl⟩ := mem_omega_iff.mp (h (Set.mem_insert_of_mem _ hn))
    exact hSN _ hn (zfNat_mem_iff.mpr ((le_max_left k j).trans_lt (zfNat_mem_iff.mp hlt)))

private def codedComplement (D f U : ZFSet.{0}) : ZFSet.{0} :=
  ZFSet.sep (fun n => ∃ x ∈ D, x ∉ U ∧ ZFSet.pair x n ∈ f) ZFSet.omega

private theorem codedComplement_mem {D f U : ZFSet.{0}}
    (hD : D ∈ M) (hf : f ∈ M) (hU : U ∈ M) :
    codedComplement D f U ∈ TransitiveModel.powersetIn M ZFSet.omega := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  apply (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr
  have hdef : Definable1 M (fun n => ∃ x ∈ D, x ∉ U ∧ ZFSet.pair x n ∈ f) :=
    (Delta0Pred.bex_const hTrans hD ((Delta0Pred.mem_const hU 0).not.and
      (Delta0Pred.pair_mem_const hTrans hNe hf 0 1))).toDefinable
  exact ⟨TransitiveModel.sep_mem_of_definable hdef TransitiveModel.omega_mem, ZFSet.sep_subset⟩

private theorem exists_complement_family {D f A : ZFSet.{0}}
    (hD : D ∈ M) (hf : f ∈ M) (hA : A ∈ M) :
    ∃ F ∈ M, HasSurjectionIn M A F ∧ ∀ X, X ∈ F ↔ ∃ U ∈ A, X = codedComplement D f U := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hω : ZFSet.omega.{0} ∈ M := TransitiveModel.omega_mem
  let W := TransitiveModel.powersetIn M ZFSet.omega
  have hW : W ∈ M := TransitiveModel.powersetIn_mem hω
  let g := ZFSet.sep (fun p => ∃ U ∈ A, ∃ X ∈ W, p = ZFSet.pair U X ∧
    ∀ n ∈ ZFSet.omega, n ∈ X ↔ ∃ x ∈ D, x ∉ U ∧ ZFSet.pair x n ∈ f) (ZFSet.prod A W)
  have hgM : g ∈ M := by
    have hd : Definable1 M (fun p => ∃ U ∈ A, ∃ X ∈ W, p = ZFSet.pair U X ∧
        ∀ n ∈ ZFSet.omega, n ∈ X ↔ ∃ x ∈ D, x ∉ U ∧ ZFSet.pair x n ∈ f) :=
      (Delta0Pred.bex_const hTrans hA (Delta0Pred.bex_const hTrans hW
        ((Delta0Pred.isPair hTrans hNe 1 0 2).and
          (Delta0Pred.ball_const hTrans hω ((Delta0Pred.mem hNe 0 1).iff
            (Delta0Pred.bex_const hTrans hD ((Delta0Pred.mem hNe 0 3).not.and
              (Delta0Pred.pair_mem_const hTrans hNe hf 0 1)))))))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hd (TransitiveModel.prod_mem hA hW)
  have hpair (U X : ZFSet.{0}) : ZFSet.pair U X ∈ g ↔ U ∈ A ∧ X = codedComplement D f U := by
    constructor
    · intro h
      obtain ⟨_, V, hV, Y, hY, heq, hmem⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      refine ⟨hV, ?_⟩
      have hsub := ((TransitiveModel.mem_powersetIn hω).mp hY).2
      ext n
      rw [codedComplement, ZFSet.mem_sep]
      exact ⟨fun hn => ⟨hsub hn, (hmem n (hsub hn)).mp hn⟩, fun hn => (hmem n hn.1).mpr hn.2⟩
    · rintro ⟨hU, rfl⟩
      have hX : codedComplement D f U ∈ W := codedComplement_mem hD hf (hTrans hA hU)
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hU, hX⟩, U, hU,
        codedComplement D f U, hX, rfl, fun n hn => by simp [codedComplement, hn]⟩
  have hmem (X : ZFSet.{0}) : X ∈ ran g ↔ ∃ U ∈ A, X = codedComplement D f U := by
    simp only [mem_ran, hpair]
  refine ⟨ran g, ran_mem hgM, ⟨g, hgM, ⟨?_, ?_⟩, ?_⟩, hmem⟩
  · intro p hp
    obtain ⟨U, hU, X, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hU, mem_ran.mpr ⟨U, hp⟩⟩
  · intro U hU
    exact ⟨codedComplement D f U, (hpair U _).mpr ⟨hU, rfl⟩,
      fun X hX => ((hpair U X).mp hX).2⟩
  · intro X hX
    obtain ⟨U, hU, hUX⟩ := (hmem X).mp hX
    exact ⟨U, hU, (hpair U X).mpr ⟨hU, hUX⟩⟩

/-- A countable set covered by at most ℵ₁ sets, with no finite subcover, has an infinite
subset meeting every member of the cover only finitely under `ℵ₁ < 𝔭 = 𝔠`. -/
theorem thin_set {D A : ZFSet.{0}}
    (hP : PseudoIntersectionNumberEqContinuumIn M)
    (hbig : ¬ HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) (aleph1In M))
    (hd : D ∈ M) (hc : IsCountableIn M D) (ha : A ∈ M)
    (ha1 : HasInjectionIn M A (aleph1In M)) (hcov : ∀ x ∈ D, ∃ U ∈ A, x ∈ U)
    (hno : ∀ B ∈ M, B ⊆ A → IsFiniteIn M B → ¬ (∀ x ∈ D, ∃ U ∈ B, x ∈ U)) :
    ∃ P ∈ M, P ⊆ D ∧ ¬ IsFiniteIn M P ∧ ∀ U ∈ A, IsFiniteIn M (P ∩ U) := by
  classical
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hω : ZFSet.omega.{0} ∈ M := TransitiveModel.omega_mem
  obtain ⟨f, hfM, hf⟩ := hc
  have hfp (x : ZFSet.{0}) (hx : x ∈ D) : ZFSet.pair x (apply f x) ∈ f :=
    pair_apply_mem (isFunction_of_isFunc hf.1) ((dom_eq_of_isFunc hf.1).symm ▸ hx)
  have hfω (x : ZFSet.{0}) (hx : x ∈ D) : apply f x ∈ ZFSet.omega :=
    apply_mem_codomain hf.1 hx
  have hAf : A.toSet.Nonempty := by
    obtain ⟨x, hx⟩ := not_forall.mp
      (hno ∅ (TransitiveModel.empty_mem M) (ZFSet.empty_subset _) isFiniteIn_empty)
    have hxD : x ∈ D := by by_contra h; exact hx (fun hh => (h hh).elim)
    obtain ⟨U, hU, _⟩ := hcov x hxD
    exact ⟨U, hU⟩
  obtain ⟨F, hFM, hsurj, hmem⟩ := exists_complement_family hd hfM ha
  have hfinj : HasInjectionIn M F (aleph1In M) := hasInjectionIn_trans hFM ha aleph1In_mem
    (hasInjectionIn_of_hasSurjectionIn hFM ha hsurj) ha1
  have hsfip : HasSFIPIn M F := by
    refine ⟨?_, ?_, ?_⟩
    · intro X hX
      obtain ⟨U, hU, rfl⟩ := (hmem X).mp hX
      exact codedComplement_mem hd hfM (hTrans ha hU)
    · obtain ⟨U, hU⟩ := hAf
      intro heq
      have hX := (hmem _).mpr ⟨U, hU, rfl⟩
      exact ZFSet.notMem_empty _ (heq ▸ hX)
    · intro G _ hGF _ hGfin N hN
      obtain ⟨B, hBM, hBA, hBfin, hB⟩ :=
        exists_internal_finite_choice (finite_of_internal hGfin) ha
          (fun X hX => (hmem X).mp (hGF hX))
      obtain ⟨C, hCM, hCA, hCfin, hC⟩ :=
        exists_internal_finite_choice (finite_of_nat_bound hf hN) ha
          (R := fun x U => x ∈ U) (fun x hx => hcov x hx.1)
      have hBC : B ∪ C ⊆ A := fun U hU => (ZFSet.mem_union.mp hU).elim
        (fun h => hBA h) (fun h => hCA h)
      have hmiss := hno (B ∪ C) (TransitiveModel.union_mem hBM hCM) hBC
        (isFiniteIn_union hBM hCM hBfin hCfin)
      push Not at hmiss
      obtain ⟨x, hx, hxmiss⟩ := hmiss
      have hlt : N ∈ apply f x := by
        by_contra h
        obtain ⟨U, hU, hxU⟩ := hC x ⟨hx, h⟩
        exact hxmiss U (ZFSet.mem_union.mpr (Or.inr hU)) hxU
      refine ⟨apply f x, hfω x hx, hlt, fun X hX => ?_⟩
      obtain ⟨U, hU, rfl⟩ := hB X hX
      exact ZFSet.mem_sep.mpr ⟨hfω x hx, x, hx,
        hxmiss U (ZFSet.mem_union.mpr (Or.inl hU)), hfp x hx⟩
  obtain ⟨Q, hQP, hQinf, hQ⟩ :=
    hP (aleph1In M) aleph1In_mem isOrdinal_aleph1In hbig F hFM hfinj hsfip
  have hQM := ((TransitiveModel.mem_powersetIn hω).mp hQP).1
  let P := ZFSet.sep (fun x => ∃ n ∈ Q, ZFSet.pair x n ∈ f) D
  have hPdef : Definable1 M (fun x => ∃ n ∈ Q, ZFSet.pair x n ∈ f) :=
    (Delta0Pred.bex_const hTrans hQM (Delta0Pred.pair_mem_const hTrans hNe hfM 1 0)).toDefinable
  have hPM : P ∈ M := TransitiveModel.sep_mem_of_definable hPdef hd
  have hPmem (x : ZFSet.{0}) : x ∈ P ↔ x ∈ D ∧ apply f x ∈ Q := by
    constructor
    · intro hx
      obtain ⟨hxD, n, hn, hxn⟩ := ZFSet.mem_sep.mp hx
      exact ⟨hxD, (apply_eq_of_mem (isFunction_of_isFunc hf.1) hxn).symm ▸ hn⟩
    · rintro ⟨hx, hQx⟩
      exact ZFSet.mem_sep.mpr ⟨hx, apply f x, hQx, hfp x hx⟩
  refine ⟨P, hPM, ZFSet.sep_subset, ?_, ?_⟩
  · intro hfinite
    obtain ⟨U, hU⟩ := hAf
    obtain ⟨N, hN, hTail⟩ := hQ _ ((hmem _).mpr ⟨U, hU, rfl⟩)
    have hTailSub : {n | n ∈ Q ∧ N ∈ n} ⊆ apply f '' P.toSet := by
      intro n hn
      obtain ⟨_, x, hx, _, hxn⟩ := ZFSet.mem_sep.mp (hTail n hn.1 hn.2)
      have hEq := apply_eq_of_mem (isFunction_of_isFunc hf.1) hxn
      exact ⟨x, (hPmem x).mpr ⟨hx, hEq.symm ▸ hn.1⟩, hEq⟩
    have hTailFin := ((finite_of_internal hfinite).image (apply f)).subset hTailSub
    obtain ⟨K, hK, hbound⟩ := finite_subset_omega_bound hTailFin (fun _ hn => hQinf.1 hn.1)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hK
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hN
    obtain ⟨n, hn, hnl⟩ := hQinf.2 _ (zfNat_mem_omega (max j k))
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (hQinf.1 hn)
    have hlt := zfNat_mem_iff.mp hnl
    exact hbound _ ⟨hn, zfNat_mem_iff.mpr ((le_max_left j k).trans_lt hlt)⟩
      (zfNat_mem_iff.mpr ((le_max_right j k).trans_lt hlt))
  · intro U hU
    obtain ⟨N, hN, hTail⟩ := hQ _ ((hmem _).mpr ⟨U, hU, rfl⟩)
    have hsub : (P ∩ U).toSet ⊆ {x | x ∈ D ∧ N ∉ apply f x} := by
      intro x hx
      obtain ⟨hxP, hxU⟩ := ZFSet.mem_inter.mp hx
      obtain ⟨hxD, hQx⟩ := (hPmem x).mp hxP
      refine ⟨hxD, fun hNx => ?_⟩
      obtain ⟨_, y, hyD, hyU, hxy⟩ := ZFSet.mem_sep.mp (hTail _ hQx hNx)
      have hyx := hf.apply_inj hyD hxD (apply_eq_of_mem (isFunction_of_isFunc hf.1) hxy)
      exact hyU (hyx ▸ hxU)
    have hFin := (finite_of_nat_bound hf hN).subset hsub
    have hPU : P ∩ U ∈ M := TransitiveModel.inter_mem hPM (hTrans ha hU)
    obtain ⟨B, hBM, _, hBfin, hB⟩ :=
      exists_internal_finite_choice hFin hPU (R := fun x y => x = y) (fun x hx => ⟨x, hx, rfl⟩)
    exact isFiniteIn_of_subset hPU hBM
      (fun x hx => let ⟨y, hy, hxy⟩ := hB x hx; hxy.symm ▸ hy) hBfin

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
