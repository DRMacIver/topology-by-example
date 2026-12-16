/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LargeCardinals.Supercompact
public import TopologyByExample.Forcing.Iteration.CountableSupport
public import TopologyByExample.Forcing.Examples.OCAModel
public import TopologyByExample.Forcing.ConsolidatedPart06
public import TopologyByExample.Forcing.Examples.ModelProfiles

/-!
# Model 12: Baumgartner's Consistency of Full `PFA` from a Supercompact Cardinal

This file combines the large-cardinal / Laver-diamond infrastructure of
`Forcing/LargeCardinals/Supercompact.lean` with the countable-support proper forcing iteration of
`Forcing/Iteration/CountableSupport.lean` to construct **Model 12**: Baumgartner's (1984)
length-`κ` countable-support proper iteration guided by a Laver diamond `f : κ → V_κ^M`,
and to establish the internal and syntactic consequences of `PFA`:

1. **Club-Witness Characterization of Properness, `PFAIn`, and `pfaSentence`**:
   - `IsClubProperWitness` and `isProperIn_iff_exists_clubProperWitness`: properness of a forcing
     poset `Q` is equivalent to the existence of a countable-valued function
     `g : finSeqs μ → [μ]^{≤ℵ₀}` (for `μ = Q.P ∪ 𝒫^M(Q.P)`) whose closed countable subsets all
     admit generic conditions.
   - `PFAIn M`, `pfaIn_implies_martinAxiomAleph1In`, `isProperPosetF`, `ZFFormula.forcesF`,
     `pfaSentence`, `isSentence_pfaSentence`, and `satisfies_pfaSentence`.
2. **`PFA` Implies `OCA(ℵ₁)` and `¬ ExistsNSVTowerIn`**:
   - `sigmaClosed_preserves_not_ocaSigmaK1HomIn`: `σ`-closed forcing preserves
     non-`σ`-`K₁`-homogeneity (since closures of `K₁`-homogeneous sets remain `K₁`-homogeneous and
     are coded by subsets of `ω^{<ω}`).
   - `oca_exists_ccc_poset_of_ch`: under `CH`, Todorčević's ccc forcing poset adding an uncountable
     `K₀`-homogeneous subset via an `∈`-chain of countable elementary submodels of `H(θ)`.
   - `pfaIn_implies_ocaAleph1In` (via `twoStep_isProper` on `collapsePoset * Q_OCA`) and
     `pfaIn_implies_not_existsNSVTowerIn`.
3. **Laver-Guided Countable-Support Iteration `pfaIterSpec`**:
   - `pfaIterSpec M κ f`, `pfaIterPoset`, `pfaIterPoset_isProper`, `pfaIterPoset_preserves_aleph1`,
     `pfaIter_stage_mem_vStageIn`, `pfaIterPoset_hasKappaCC`, `pfaIterPoset_subset_vStageIn`,
     `hasInjectionIn_pfaIterPoset_kappa`.
4. **Ultrapower Transfer, Generic Lifting, and `PFAIn M[G_κ]`**:
   - `pfaIter_ultrapower_eq`, `hasKappaCC_preserves_cardinals_ge`, `isProperIn_ultrapower_transfer`,
     `mixProperPosetNames`, `csIter_extend_succ_generic`, `csIter_extend_tail_generic`,
     `pfa_reflection_lemma`, and `pfaIter_satisfies_PFAIn`.
5. **Cardinal Arithmetic in Model 12**:
   - `collOmega1Poset`, `collOmega1Poset_isSigmaClosed`, `pfaIter_collapses_lt_kappa`,
     `pfaIter_aleph2_eq_kappa`, `pfaIter_powerset_aleph1_le_kappa`,
     `pfaIter_continuum_and_powerAleph1`, `pfaIter_not_powerContinuumGeAlephOmega`.
6. **Main Model 12 Consistency Theorems & Relative Consistency**:
   - `exists_ctm_model12_pfa_of_supercompact`,
     `exists_ctm_model12_pfa_of_supercompact_gchAtKappa`,
     `pfaProfileSentence`, `isSentence_pfaProfileSentence`,
     `not_provable_zfc_not_pfa_of_supercompact`,
     `not_provable_zfc_not_pfa_profile_of_supercompact`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-! ## Section 1: Club-Witness Characterization of Properness, `PFAIn`, and `pfaSentence` -/

section ClubProperAndPFA

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Helper: `skolemStep` monotonicity and stage monotonicity. -/
private theorem skolemRecStep_wfRec_mono {A R X₁ X₂ : ZFSet.{u}}
    (hX₁A : X₁ ⊆ A) (hX₂A : X₂ ⊆ A) (hSub : X₁ ⊆ X₂) (n : ℕ) :
    wfRec (skolemRecStep A R (finSeqs A) (satRel A) X₁) (zfNat.{u} n) ⊆
      wfRec (skolemRecStep A R (finSeqs A) (satRel A) X₂) (zfNat.{u} n) := by
  induction n with
  | zero =>
    rw [skolemRecStep_wfRec_zero hX₁A, skolemRecStep_wfRec_zero hX₂A]
    exact hSub
  | succ n ih =>
    rw [skolemRecStep_wfRec_succ, skolemRecStep_wfRec_succ]
    intro x hx
    rcases ZFSet.mem_union.mp hx with hxY | hxS
    · exact ZFSet.mem_union.mpr (Or.inl (ih hxY))
    · obtain ⟨hxA, c, hcC, s, hsF, hRng, hWit, hMin⟩ := ZFSet.mem_sep.mp hxS
      refine ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr ⟨hxA, c, hcC, s, hsF, ?_, hWit, hMin⟩))
      intro p hp
      obtain ⟨k, v, hpEq, hvY₁⟩ := hRng p hp
      exact ⟨k, v, hpEq, ih hvY₁⟩

/-- Helper: concatenate two finite sequences `s₁ : m₁ → X` and `s₂ : m₂ → X` into a finite
sequence `s : (m₁ + m₂) → X` with `ran s = ran s₁ ∪ ran s₂`. -/
private theorem exists_finSeq_union_ran {X s₁ s₂ : ZFSet.{u}}
    (hs₁ : s₁ ∈ finSeqs X) (hs₂ : s₂ ∈ finSeqs X) :
    ∃ s ∈ finSeqs X, ran s₁ ⊆ ran s ∧ ran s₂ ⊆ ran s := by
  obtain ⟨m₁, hm₁W, hs₁F⟩ := mem_finSeqs.mp hs₁
  obtain ⟨m₂, hm₂W, hs₂F⟩ := mem_finSeqs.mp hs₂
  obtain ⟨k₁, rfl⟩ := mem_omega_iff.mp hm₁W
  obtain ⟨k₂, rfl⟩ := mem_omega_iff.mp hm₂W
  let f : Fin (k₁ + k₂) → ZFSet.{u} := fun i =>
    if h : i.val < k₁ then apply s₁ (zfNat i.val) else apply s₂ (zfNat (i.val - k₁))
  let s : ZFSet.{u} := ZFSet.range (fun i : Fin (k₁ + k₂) => ZFSet.pair (zfNat i.val) (f i))
  have hsF : ZFSet.IsFunc (zfNat.{u} (k₁ + k₂)) X s := by
    refine ⟨fun p hp => ?_, fun j hj => ?_⟩
    · obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hp
      refine ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr i.isLt, ?_⟩
      dsimp only [f]
      split_ifs with h
      · exact apply_mem_codomain hs₁F (zfNat_mem_iff.mpr h)
      · exact apply_mem_codomain hs₂F (zfNat_mem_iff.mpr (by omega))
    · obtain ⟨t, ht, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega (k₁ + k₂)))
      have htk : t < k₁ + k₂ := zfNat_mem_iff.mp hj
      refine ⟨f ⟨t, htk⟩, ZFSet.mem_range.mpr ⟨⟨t, htk⟩, rfl⟩, fun y hy => ?_⟩
      obtain ⟨i, hi⟩ := ZFSet.mem_range.mp hy
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hi
      have hit : i = ⟨t, htk⟩ := Fin.ext (zfNat_injective h1)
      rw [← h2, hit]
  refine ⟨s, mem_finSeqs.mpr ⟨zfNat (k₁ + k₂), zfNat_mem_omega (k₁ + k₂), hsF⟩,
    fun y hy => ?_, fun y hy => ?_⟩
  · obtain ⟨j, hjy⟩ := mem_ran.mp hy
    have hj : j ∈ zfNat.{u} k₁ := (ZFSet.pair_mem_prod.mp (hs₁F.1 hjy)).1
    obtain ⟨t, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega k₁))
    have htk₁ : t < k₁ := zfNat_mem_iff.mp hj
    have hyEq : y = apply s₁ (zfNat t) := (apply_eq_of_mem (isFunction_of_isFunc hs₁F) hjy).symm
    refine mem_ran.mpr ⟨zfNat t, ZFSet.mem_range.mpr ⟨⟨t, Nat.lt_add_right k₂ htk₁⟩, ?_⟩⟩
    dsimp only [f]; rw [dite_eq_left htk₁, hyEq]
  · obtain ⟨j, hjy⟩ := mem_ran.mp hy
    have hj : j ∈ zfNat.{u} k₂ := (ZFSet.pair_mem_prod.mp (hs₂F.1 hjy)).1
    obtain ⟨t, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega k₂))
    have htk₂ : t < k₂ := zfNat_mem_iff.mp hj
    have hyEq : y = apply s₂ (zfNat t) := (apply_eq_of_mem (isFunction_of_isFunc hs₂F) hjy).symm
    refine mem_ran.mpr
      ⟨zfNat (k₁ + t), ZFSet.mem_range.mpr ⟨⟨k₁ + t, Nat.add_lt_add_left htk₂ k₁⟩, ?_⟩⟩
    dsimp only [f]
    have hnot : ¬ (k₁ + t < k₁) := by omega
    rw [dite_eq_right hnot, Nat.add_sub_cancel_left, hyEq]

/-- **Finite character of `skolemHull`**: every element of `skolemHull A R (X ∪ B)` belongs to
`skolemHull A R (ran s ∪ B)` for some finite sequence `s ∈ finSeqs X`. -/
theorem skolemHull_finite_char {A R X B : ZFSet.{u}} (hXA : X ⊆ A) (hBA : B ⊆ A) :
    ∀ x ∈ skolemHull A R (X ∪ B),
      ∃ s ∈ finSeqs X, x ∈ skolemHull A R (ran s ∪ B) := by
  have hStage : ∀ n : ℕ,
      ∀ x ∈ wfRec (skolemRecStep A R (finSeqs A) (satRel A) (X ∪ B)) (zfNat.{u} n),
      ∃ s ∈ finSeqs X,
        x ∈ wfRec (skolemRecStep A R (finSeqs A) (satRel A) (ran s ∪ B)) (zfNat.{u} n) := by
    intro n; induction n with
    | zero =>
      intro x hx
      have hXBA : X ∪ B ⊆ A := fun z hz =>
        (ZFSet.mem_union.mp hz).elim (fun h => hXA h) (fun h => hBA h)
      rw [skolemRecStep_wfRec_zero hXBA] at hx
      rcases ZFSet.mem_union.mp hx with hxX | hxB
      · let s : ZFSet.{u} := {ZFSet.pair ∅ x}
        have hsF : ZFSet.IsFunc (zfNat.{u} 1) X s := by
          refine ⟨fun p hp => ?_, fun j hj => ?_⟩
          · rw [ZFSet.mem_singleton] at hp; subst hp
            exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr Nat.zero_lt_one, hxX⟩
          · obtain ⟨t, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega 1))
            have ht0 : t = 0 := Nat.lt_one_iff.mp (zfNat_mem_iff.mp hj)
            subst ht0
            refine ⟨x, ZFSet.mem_singleton.mpr rfl, fun y hy =>
              (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2⟩
        have hsIn : s ∈ finSeqs X := mem_finSeqs.mpr ⟨zfNat 1, zfNat_mem_omega 1, hsF⟩
        have hSubA : ran s ∪ B ⊆ A := fun z hz => by
          rcases ZFSet.mem_union.mp hz with hz1 | hz2
          · obtain ⟨j, hjz⟩ := mem_ran.mp hz1
            exact hXA (ZFSet.pair_mem_prod.mp (hsF.1 hjz)).2
          · exact hBA hz2
        refine ⟨s, hsIn, ?_⟩
        rw [skolemRecStep_wfRec_zero hSubA]
        exact ZFSet.mem_union.mpr (Or.inl (mem_ran.mpr ⟨∅, ZFSet.mem_singleton.mpr rfl⟩))
      · have hs0 : (∅ : ZFSet.{u}) ∈ finSeqs X :=
          mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
            ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩⟩
        have hSubA : ran (∅ : ZFSet.{u}) ∪ B ⊆ A := fun z hz => by
          rcases ZFSet.mem_union.mp hz with hz1 | hz2
          · obtain ⟨j, hjz⟩ := mem_ran.mp hz1; exact (ZFSet.notMem_empty _ hjz).elim
          · exact hBA hz2
        refine ⟨∅, hs0, ?_⟩
        rw [skolemRecStep_wfRec_zero hSubA]
        exact ZFSet.mem_union.mpr (Or.inr hxB)
    | succ n ih =>
      intro x hx
      rw [skolemRecStep_wfRec_succ] at hx
      rcases ZFSet.mem_union.mp hx with hxPrev | hxNew
      · obtain ⟨s, hsIn, hxs⟩ := ih x hxPrev
        refine ⟨s, hsIn, ?_⟩
        rw [skolemRecStep_wfRec_succ]
        exact ZFSet.mem_union.mpr (Or.inl hxs)
      · obtain ⟨hxA, c, hcC, t, htF, htRng, hWit, hMin⟩ := ZFSet.mem_sep.mp hxNew
        obtain ⟨m, hmW, htFunc⟩ := mem_finSeqs.mp htF
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hmW
        -- Collect finite sequences `s_j ∈ finSeqs X` for all `j < k` into one `s ∈ finSeqs X`.
        have hMerge : ∀ r ≤ k, ∃ s ∈ finSeqs X, ∀ j < r,
            apply t (zfNat.{u} j) ∈
              wfRec (skolemRecStep A R (finSeqs A) (satRel A) (ran s ∪ B)) (zfNat.{u} n) := by
          intro r; induction r with
          | zero =>
            intro _
            refine ⟨∅, mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
              ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩⟩,
              fun _ h => (Nat.not_lt_zero _ h).elim⟩
          | succ r ihR =>
            intro hrk
            obtain ⟨s₁, hs₁In, hs₁All⟩ := ihR (Nat.le_of_lt hrk)
            have hrMem : ZFSet.pair (zfNat.{u} r) (apply t (zfNat.{u} r)) ∈ t :=
              pair_apply_mem (isFunction_of_isFunc htFunc)
                ((dom_eq_of_isFunc htFunc).symm ▸ zfNat_mem_iff.mpr hrk)
            obtain ⟨_, _, hpEq, hrIn⟩ := htRng _ hrMem
            have hrEq : apply t (zfNat.{u} r) ∈
                wfRec (skolemRecStep A R (finSeqs A) (satRel A) (X ∪ B)) (zfNat.{u} n) :=
              (ZFSet.pair_inj.mp hpEq).2 ▸ hrIn
            obtain ⟨s₂, hs₂In, hs₂Mem⟩ := ih _ hrEq
            obtain ⟨s, hsIn, hSub1, hSub2⟩ := exists_finSeq_union_ran hs₁In hs₂In
            have hRanSubA : ∀ u ∈ finSeqs X, ran u ∪ B ⊆ A := fun u hu z hz => by
              rcases ZFSet.mem_union.mp hz with hz1 | hz2
              · obtain ⟨_, _, huF⟩ := mem_finSeqs.mp hu
                obtain ⟨_, hju⟩ := mem_ran.mp hz1
                exact hXA (ZFSet.pair_mem_prod.mp (huF.1 hju)).2
              · exact hBA hz2
            refine ⟨s, hsIn, fun j hj => ?_⟩
            rcases Nat.eq_or_lt_of_le (Nat.lt_succ_iff.mp hj) with rfl | hjr
            · exact skolemRecStep_wfRec_mono (hRanSubA s₂ hs₂In) (hRanSubA s hsIn)
                (fun z hz => (ZFSet.mem_union.mp hz).elim
                  (fun h => ZFSet.mem_union.mpr (Or.inl (hSub2 h)))
                  (fun h => ZFSet.mem_union.mpr (Or.inr h))) n hs₂Mem
            · exact skolemRecStep_wfRec_mono (hRanSubA s₁ hs₁In) (hRanSubA s hsIn)
                (fun z hz => (ZFSet.mem_union.mp hz).elim
                  (fun h => ZFSet.mem_union.mpr (Or.inl (hSub1 h)))
                  (fun h => ZFSet.mem_union.mpr (Or.inr h))) n (hs₁All j hjr)
        obtain ⟨s, hsIn, hsAll⟩ := hMerge k le_rfl
        refine ⟨s, hsIn, ?_⟩
        rw [skolemRecStep_wfRec_succ]
        refine ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
          ⟨hxA, c, hcC, t, htF, fun p hp => ?_, hWit, hMin⟩))
        obtain ⟨j, hj, v, _, rfl⟩ := ZFSet.mem_prod.mp (htFunc.1 hp)
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega k))
        have hrk : r < k := zfNat_mem_iff.mp hj
        have hvEq : v = apply t (zfNat r) := (apply_eq_of_mem (isFunction_of_isFunc htFunc) hp).symm
        exact ⟨zfNat r, v, rfl, hvEq ▸ hsAll r hrk⟩
  intro x hx
  obtain ⟨n, hxn⟩ := skolemHull_mem_iff.mp hx
  obtain ⟨s, hsIn, hxs⟩ := hStage n x hxn
  exact ⟨s, hsIn, skolemHull_mem_iff.mpr ⟨n, hxs⟩⟩

/-- **Club-witness predicate for properness**: for `μ = poset.P ∪ 𝒫^M(poset.P)`, `g` is a function
on `finSeqs μ` assigning countable subsets of `μ` such that every countable `X ⊆ μ` closed under
`g` admits an `(X, poset)`-generic condition `q ≤ p` for every `p ∈ poset.P ∩ X`. -/
def IsClubProperWitness (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M)
    (g : ZFSet.{u}) : Prop :=
  let μ := poset.P ∪ TransitiveModel.powersetIn M poset.P
  IsFunction g ∧ dom g = finSeqs μ ∧
  (∀ s ∈ finSeqs μ, apply g s ⊆ μ ∧ IsCountableIn M (apply g s)) ∧
  ∀ X ∈ M, X ⊆ μ → IsCountableIn M X →
    (∀ s ∈ finSeqs X, apply g s ⊆ X) →
    ∀ p ∈ poset.P, p ∈ X →
      ∃ q ∈ poset.P, poset.Le q p ∧ IsNGenericIn M poset X q

/-- Helper: uniqueness of the Skolem recursion graph determines `skolemHull A R X`. -/
private theorem skolemHull_eq_of_graph {A R X Gr : ZFSet.{u}}
    (hFn : IsFunction Gr) (hDom : dom Gr = ZFSet.omega.{u})
    (hStep : ∀ k ∈ ZFSet.omega.{u}, ∀ Z ∈ ran Gr, ZFSet.pair k Z ∈ Gr →
      Z ⊆ A ∧
      ((k = ∅ ∧ ∀ x ∈ A, x ∈ Z ↔ x ∈ X) ∨
       (∃ m ∈ k, k = insert m m ∧ ∃ Z' ∈ ran Gr, ZFSet.pair m Z' ∈ Gr ∧
         ∀ x ∈ A, x ∈ Z ↔ (x ∈ Z' ∨
           ∃ c ∈ codedFormulas.{u}, ∃ s ∈ finSeqs A,
             (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ Z') ∧
             (∃ s' ∈ finSeqs A,
               IsConsFinSeq ZFSet.omega.{u} A x s s' ∧ ZFSet.pair c s' ∈ satRel A) ∧
             (∀ x' ∈ A, ZFSet.pair x' x ∈ R →
               ∀ s' ∈ finSeqs A,
                 IsConsFinSeq ZFSet.omega.{u} A x' s s' → ZFSet.pair c s' ∉ satRel A)))))
    {H : ZFSet.{u}} (hSU1 : ∀ z ∈ H, ∃ Z ∈ ran Gr, z ∈ Z) (hSU2 : ∀ Z ∈ ran Gr, Z ⊆ H) :
    H = skolemHull A R X := by
  have hGrEq : ∀ n : ℕ, apply Gr (zfNat.{u} n) =
      wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} n) := by
    intro n; induction n with
    | zero =>
      have hpr := pair_apply_mem hFn (hDom.symm ▸ zfNat_mem_omega 0)
      obtain ⟨hSub, hOr⟩ := hStep _ (zfNat_mem_omega 0) _ (mem_ran.mpr ⟨_, hpr⟩) hpr
      rcases hOr with ⟨_, hIff⟩ | ⟨m, hm, _⟩
      · rw [wfRec_eq]; ext x
        simp only [skolemRecStep, ZFSet.mem_sep, zfNat]
        exact ⟨fun hx => ⟨hSub hx, Or.inl ⟨trivial, (hIff x (hSub hx)).mp hx⟩⟩,
          fun ⟨hxA, h⟩ => by
            rcases h with ⟨_, hxX⟩ | ⟨m, hm, _⟩
            · exact (hIff x hxA).mpr hxX
            · exact (ZFSet.notMem_empty _ hm).elim⟩
      · exact (ZFSet.notMem_empty _ hm).elim
    | succ n ih =>
      have hpr := pair_apply_mem hFn (hDom.symm ▸ zfNat_mem_omega (n + 1))
      obtain ⟨hSub, hOr⟩ := hStep _ (zfNat_mem_omega (n + 1)) _ (mem_ran.mpr ⟨_, hpr⟩) hpr
      rcases hOr with ⟨h0, _⟩ | ⟨m, hm, hmEq, Z', _, hmZ', hIff⟩
      · exact (ZFSet.notMem_empty (zfNat n) (h0 ▸ ZFSet.mem_insert _ _)).elim
      · obtain ⟨j, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hm (zfNat_mem_omega (n + 1)))
        have hjn : j = n := Nat.succ.inj (zfNat_injective hmEq.symm)
        subst j
        have hZ'Eq : Z' = wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} n) :=
          (apply_eq_of_mem hFn hmZ').symm.trans ih
        subst hZ'Eq
        rw [skolemRecStep_wfRec_succ]; ext x
        simp only [skolemStep, ZFSet.mem_union, ZFSet.mem_sep]
        constructor
        · intro hx
          rcases (hIff x (hSub hx)).mp hx with hx1 | hx2
          · exact Or.inl hx1
          · exact Or.inr ⟨hSub hx, hx2⟩
        · rintro (hx1 | ⟨hxA, hx2⟩)
          · have hSubPrev :
                wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} n) ⊆ A := by
              rw [wfRec_eq]; exact fun _ h => (ZFSet.mem_sep.mp h).1
            exact (hIff x (hSubPrev hx1)).mpr (Or.inl hx1)
          · exact (hIff x hxA).mpr (Or.inr hx2)
  ext x
  rw [skolemHull_mem_iff]
  constructor
  · intro hxH
    obtain ⟨Z, hZR, hxZ⟩ := hSU1 x hxH
    obtain ⟨k, hkZ⟩ := mem_ran.mp hZR
    have hkW : k ∈ ZFSet.omega.{u} := hDom ▸ mem_dom.mpr ⟨Z, hkZ⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hkW
    have hZEq : Z = wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} n) :=
      (apply_eq_of_mem hFn hkZ).symm.trans (hGrEq n)
    exact ⟨n, hZEq ▸ hxZ⟩
  · rintro ⟨n, hxn⟩
    have hpr := pair_apply_mem hFn (hDom.symm ▸ zfNat_mem_omega n)
    exact hSU2 _ (mem_ran.mpr ⟨zfNat n, hpr⟩) ((hGrEq n).symm ▸ hxn)

/-- Helper: `skolemHull A R Y` is definable in `Y` (with parameters `A, R ∈ M`). -/
private theorem definable2_skolemHull {A R : ZFSet.{u}} (hAM : A ∈ M) (hRM : R ∈ M) :
    Definable2 M (fun Y H => H = skolemHull A R Y) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hC : codedFormulas.{u} ∈ M := codedFormulas_mem
  have hFM : finSeqs A ∈ M := finSeqs_mem_of_mem hAM
  have hSM : satRel A ∈ M := satRel_mem hAM
  -- Express `Gr = wfRecGraph (skolemRecStep A R F S Y) ω` by a `PureDelta0` predicate in `(Gr, Y)`!
  have hWit : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=x, 1=A, 2=R, 3=F, 4=S, 5=Y, 6=C, 7=w`
      ∃ c ∈ ρ 6, ∃ s ∈ ρ 3, (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ ρ 5) ∧
        (∃ s' ∈ ρ 3, IsConsFinSeq (ρ 7) (ρ 1) (ρ 0) s s' ∧ ZFSet.pair c s' ∈ ρ 4) ∧
        (∀ x' ∈ ρ 1, ZFSet.pair x' (ρ 0) ∈ ρ 2 →
          ∀ s' ∈ ρ 3, IsConsFinSeq (ρ 7) (ρ 1) x' s s' → ZFSet.pair c s' ∉ ρ 4)) :=
    PureDelta0.bex 6 (PureDelta0.bex 4
      ((PureDelta0.ball 0 (PureDelta0.bex_pair 0 (PureDelta0.mem 0 10))).and
        ((PureDelta0.bex 5
            ((pureDelta0_isConsFinSeq 10 4 3 1 0).and (PureDelta0.pair_mem 2 0 7))).and
         (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 3 5).imp
          (PureDelta0.ball 6 ((pureDelta0_isConsFinSeq 11 5 1 2 0).imp
            (PureDelta0.pair_mem 3 0 8).not)))))))
  -- `IsSkolemGraph(Gr, X, A, R, F, S, C, w)`:
  -- `IsFunction Gr ∧ dom Gr = w ∧
  --  (∀ k ∈ w, ∀ Z ∈ ran Gr, (k, Z) ∈ Gr → Z ⊆ A ∧
  --   ((k = ∅ ∧ ∀ x ∈ A, x ∈ Z ↔ x ∈ X) ∨
  --    (∃ m ∈ k, k = insert m m ∧ ∃ Y ∈ ran Gr, (m, Y) ∈ Gr ∧
  --      ∀ x ∈ A, x ∈ Z ↔ (x ∈ Y ∨ Wit(x, A, R, F, S, Y, C, w)))))`
  -- Indices: `0=Gr, 1=X, 2=A, 3=R, 4=F, 5=S, 6=C, 7=w`
  have hDomEq : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ k ∈ dom (ρ 0), k ∈ ρ 7) ∧ ∀ k ∈ ρ 7, k ∈ dom (ρ 0)) :=
    (PureDelta0.ball_dom 0 (PureDelta0.mem 0 8)).and (PureDelta0.ball 7 (PureDelta0.mem_dom 0 1))
  -- Inside `ball 7 (k)` (+1), `ball_ran 1 (Z)` (+2):
  -- `0=Z, 1=k, 2=Gr, 3=X, 4=A, 5=R, 6=F, 7=S, 8=C, 9=w`
  -- Inside `bex 1 (m)` (+3), `bex_ran 3 (Y)` (+4):
  -- `0=Y, 1=m, 2=Z, 3=k, 4=Gr, 5=X, 6=A, 7=R, 8=F, 9=S, 10=C, 11=w`
  -- Inside `ball 6 (x)` (+5):
  -- `0=x, 1=Y, 2=m, 3=Z, 4=k, 5=Gr, 6=X, 7=A, 8=R, 9=F, 10=S, 11=C, 12=w`
  let shW : ℕ → ℕ := fun | 0 => 0 | 1 => 7 | 2 => 8 | 3 => 9 | 4 => 10 | 5 => 1 | 6 => 11 | _ => 12
  have hStepChar : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ k ∈ ρ 7, ∀ Z ∈ ran (ρ 0), ZFSet.pair k Z ∈ ρ 0 →
        Z ⊆ ρ 2 ∧
        ((k = ∅ ∧ ∀ x ∈ ρ 2, x ∈ Z ↔ x ∈ ρ 1) ∨
         (∃ m ∈ k, k = insert m m ∧ ∃ Y ∈ ran (ρ 0), ZFSet.pair m Y ∈ ρ 0 ∧
           ∀ x ∈ ρ 2, x ∈ Z ↔ (x ∈ Y ∨
             ∃ c ∈ ρ 6, ∃ s ∈ ρ 4, (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ Y) ∧
               (∃ s' ∈ ρ 4, IsConsFinSeq (ρ 7) (ρ 2) x s s' ∧ ZFSet.pair c s' ∈ ρ 5) ∧
               (∀ x' ∈ ρ 2, ZFSet.pair x' x ∈ ρ 3 →
                 ∀ s' ∈ ρ 4, IsConsFinSeq (ρ 7) (ρ 2) x' s s' → ZFSet.pair c s' ∉ ρ 5))))) :=
    PureDelta0.ball 7 (PureDelta0.ball_ran 1 ((PureDelta0.pair_mem 1 0 2).imp
      ((PureDelta0.subset 0 4).and
        (((PureDelta0.isEmpty 1).and
            (PureDelta0.ball 4 ((PureDelta0.mem 0 1).iff (PureDelta0.mem 0 4)))).or
          (PureDelta0.bex 1 ((PureDelta0.isSucc 0 2).and
            (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
              (PureDelta0.ball 6 ((PureDelta0.mem 0 3).iff
                ((PureDelta0.mem 0 1).or (hWit.reindex shW))))))))))))
  have hIsGr : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      IsFunction (ρ 0) ∧ ((∀ k ∈ dom (ρ 0), k ∈ ρ 7) ∧ ∀ k ∈ ρ 7, k ∈ dom (ρ 0)) ∧
      (∀ k ∈ ρ 7, ∀ Z ∈ ran (ρ 0), ZFSet.pair k Z ∈ ρ 0 →
        Z ⊆ ρ 2 ∧
        ((k = ∅ ∧ ∀ x ∈ ρ 2, x ∈ Z ↔ x ∈ ρ 1) ∨
         (∃ m ∈ k, k = insert m m ∧ ∃ Y ∈ ran (ρ 0), ZFSet.pair m Y ∈ ρ 0 ∧
           ∀ x ∈ ρ 2, x ∈ Z ↔ (x ∈ Y ∨
             ∃ c ∈ ρ 6, ∃ s ∈ ρ 4, (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ Y) ∧
               (∃ s' ∈ ρ 4, IsConsFinSeq (ρ 7) (ρ 2) x s s' ∧ ZFSet.pair c s' ∈ ρ 5) ∧
               (∀ x' ∈ ρ 2, ZFSet.pair x' x ∈ ρ 3 →
                 ∀ s' ∈ ρ 4, IsConsFinSeq (ρ 7) (ρ 2) x' s s' → ZFSet.pair c s' ∉ ρ 5)))))) :=
    (pureDelta0_isFunction 0).and (hDomEq.and hStepChar)
  have hIsSUnionRan : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=Gr, 1=H`
      (∀ z ∈ ρ 1, ∃ Y ∈ ran (ρ 0), z ∈ Y) ∧ ∀ Y ∈ ran (ρ 0), Y ⊆ ρ 1) :=
    (PureDelta0.ball 1 (PureDelta0.bex_ran 1 (PureDelta0.mem 1 0))).and
      (PureDelta0.ball_ran 0 (PureDelta0.subset 0 2))
  -- Combine into `Definable2 M`: `∃ Gr ∈ M, IsSkolemGraph(Gr, Y, ...) ∧ H = ⋃₀ ran Gr`!
  -- `0=Gr, 1=Y, 2=H`
  have hGrPred : DefinablePred M (fun ρ =>
      IsFunction (ρ 0) ∧ dom (ρ 0) = ZFSet.omega.{u} ∧
      ∀ k ∈ ZFSet.omega.{u}, ∀ Z ∈ ran (ρ 0), ZFSet.pair k Z ∈ ρ 0 →
        Z ⊆ A ∧
        ((k = ∅ ∧ ∀ x ∈ A, x ∈ Z ↔ x ∈ ρ 1) ∨
         (∃ m ∈ k, k = insert m m ∧ ∃ Y ∈ ran (ρ 0), ZFSet.pair m Y ∈ ρ 0 ∧
           ∀ x ∈ A, x ∈ Z ↔ (x ∈ Y ∨
             ∃ c ∈ codedFormulas.{u}, ∃ s ∈ finSeqs A,
               (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ Y) ∧
               (∃ s' ∈ finSeqs A,
                 IsConsFinSeq ZFSet.omega.{u} A x s s' ∧ ZFSet.pair c s' ∈ satRel A) ∧
               (∀ x' ∈ A, ZFSet.pair x' x ∈ R →
                 ∀ s' ∈ finSeqs A,
                   IsConsFinSeq ZFSet.omega.{u} A x' s s' → ZFSet.pair c s' ∉ satRel A))))) := by
    have hD := (((((((hIsGr.toDefinablePred (M := M)).reindex
      (fun | 0 => 6 | 1 => 7 | 2 => 5 | 3 => 4 | 4 => 3 | 5 => 2 | 6 => 1 | _ => 0)).spec hW).spec
      hC).spec hSM).spec hFM).spec hRM).spec hAM
    refine hD.of_iff fun ρ _ => ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine and_congr_right fun _ => and_congr ?_ Iff.rfl
    exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun k => ⟨h1 k, h2 k⟩,
      fun h => h ▸ ⟨fun _ hk => hk, fun _ hk => hk⟩⟩
  have hEx : Definable2 M (fun Y H => ∃ Gr ∈ M,
      (IsFunction Gr ∧ dom Gr = ZFSet.omega.{u} ∧
        ∀ k ∈ ZFSet.omega.{u}, ∀ Z ∈ ran Gr, ZFSet.pair k Z ∈ Gr →
          Z ⊆ A ∧
          ((k = ∅ ∧ ∀ x ∈ A, x ∈ Z ↔ x ∈ Y) ∨
           (∃ m ∈ k, k = insert m m ∧ ∃ Z' ∈ ran Gr, ZFSet.pair m Z' ∈ Gr ∧
             ∀ x ∈ A, x ∈ Z ↔ (x ∈ Z' ∨
               ∃ c ∈ codedFormulas.{u}, ∃ s ∈ finSeqs A,
                 (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ Z') ∧
                 (∃ s' ∈ finSeqs A,
                   IsConsFinSeq ZFSet.omega.{u} A x s s' ∧ ZFSet.pair c s' ∈ satRel A) ∧
                 (∀ x' ∈ A, ZFSet.pair x' x ∈ R →
                   ∀ s' ∈ finSeqs A,
                     IsConsFinSeq ZFSet.omega.{u} A x' s s' → ZFSet.pair c s' ∉ satRel A))))) ∧
      ((∀ z ∈ H, ∃ Z ∈ ran Gr, z ∈ Z) ∧ ∀ Z ∈ ran Gr, Z ⊆ H)) :=
    DefinablePred.ex ((hGrPred.reindex (fun | 0 => 0 | _ => 1)).and
      ((hIsSUnionRan.toDefinablePred (M := M)).reindex (fun | 0 => 0 | _ => 2)))
  refine hEx.of_iff fun ρ hρ => ?_
  set X := ρ 0
  set H := ρ 1
  have hXM : X ∈ M := hρ 0
  constructor
  · rintro ⟨Gr, _, ⟨hFn, hDom, hStep⟩, hSU1, hSU2⟩
    exact skolemHull_eq_of_graph hFn hDom hStep hSU1 hSU2
  · intro hHEq
    have hStepRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (ρ 1 = ∅ ∧ ρ 0 ∈ ρ 7) ∨
        (∃ m ∈ ρ 1, ρ 1 = insert m m ∧ ∃ Y ∈ ran (ρ 2), ZFSet.pair m Y ∈ ρ 2 ∧
          (ρ 0 ∈ Y ∨
           (∃ c ∈ ρ 8, ∃ s ∈ ρ 5, (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ Y) ∧
             (∃ s' ∈ ρ 5, IsConsFinSeq (ρ 9) (ρ 3) (ρ 0) s s' ∧ ZFSet.pair c s' ∈ ρ 6) ∧
             (∀ x' ∈ ρ 3, ZFSet.pair x' (ρ 0) ∈ ρ 4 →
               ∀ s' ∈ ρ 5, IsConsFinSeq (ρ 9) (ρ 3) x' s s' → ZFSet.pair c s' ∉ ρ 6))))) := by
      let sh : ℕ → ℕ
        | 0 => 2 | 1 => 5 | 2 => 6 | 3 => 7 | 4 => 8 | 5 => 0 | 6 => 10 | _ => 11
      exact ((PureDelta0.isEmpty 1).and (PureDelta0.mem 0 7)).or
        (PureDelta0.bex 1 ((PureDelta0.isSucc 0 2).and
          (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
            ((PureDelta0.mem 2 0).or (hWit.reindex sh))))))
    let l := [A, R, finSeqs A, satRel A, X, codedFormulas.{u}, ZFSet.omega.{u}]
    have hl : ∀ z ∈ l, z ∈ M := fun z hz => by
      simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
    obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def hStepRaw hAM l hl
    let Gr := wfRecGraph (skolemRecStep A R (finSeqs A) (satRel A) X) ZFSet.omega.{u}
    have hGrM : Gr ∈ M := wfRecGraph_mem hGM hGDef hW
    have hGrFn : IsFunction Gr :=
      ⟨fun p hp => let ⟨k, _, hE⟩ := mem_wfRecGraph.mp hp; ⟨k, _, hE⟩,
       fun k v₁ v₂ h1 h2 => by
         obtain ⟨_, _, hp1⟩ := mem_wfRecGraph.mp h1
         obtain ⟨_, _, hp2⟩ := mem_wfRecGraph.mp h2
         obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
         obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2; rfl⟩
    have hGrDom : dom Gr = ZFSet.omega.{u} := by
      ext k; rw [mem_dom]
      exact ⟨fun ⟨v, hkv⟩ =>
        let ⟨k', hk', hp⟩ := mem_wfRecGraph.mp hkv; (ZFSet.pair_inj.mp hp).1 ▸ hk',
        fun hk => ⟨_, mem_wfRecGraph.mpr ⟨k, hk, rfl⟩⟩⟩
    refine ⟨Gr, hGrM, ⟨hGrFn, hGrDom, fun k hkW Z _ hkZ => ?_⟩,
      fun z hz => ZFSet.mem_sUnion.mp (by rw [hHEq] at hz; exact hz),
      fun Z hZR z hz => by rw [hHEq]; exact ZFSet.mem_sUnion.mpr ⟨Z, hZR, hz⟩⟩
    obtain ⟨k', _, hp⟩ := mem_wfRecGraph.mp hkZ
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hkW
    refine ⟨fun x hx => by rw [wfRec_eq] at hx; exact (ZFSet.mem_sep.mp hx).1, ?_⟩
    cases n with
    | zero =>
      refine Or.inl ⟨rfl, fun x hxA => ?_⟩
      rw [wfRec_eq]; simp only [skolemRecStep, ZFSet.mem_sep, zfNat, hxA, true_and]
      exact ⟨fun h => h.elim id (fun ⟨m, hm, _⟩ => (ZFSet.notMem_empty _ hm).elim), Or.inl⟩
    | succ n =>
      refine Or.inr ⟨zfNat n, ZFSet.mem_insert _ _, rfl,
        wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat n),
        mem_ran.mpr ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩⟩,
        mem_wfRecGraph.mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩, fun x hxA => ?_⟩
      rw [skolemRecStep_wfRec_succ, skolemStep, ZFSet.mem_union, ZFSet.mem_sep, and_iff_right hxA]

private theorem isProperIn_to_clubProperWitness (poset : ForcingPoset M)
    (hProp : IsProperIn M poset) : ∃ g ∈ M, IsClubProperWitness M poset g := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowM : TransitiveModel.powersetIn M poset.P ∈ M :=
    TransitiveModel.powersetIn_mem poset.P_mem
  let μ := poset.P ∪ TransitiveModel.powersetIn M poset.P
  have hμM : μ ∈ M := TransitiveModel.union_mem poset.P_mem hPowM
  have hFSμM : finSeqs μ ∈ M := finSeqs_mem_of_mem hμM
  have hPackM : insert poset.P (insert poset.le
      (insert (TransitiveModel.powersetIn M poset.P) (insert (aleph1In M) ∅))) ∈ M :=
    TransitiveModel.insert_mem poset.P_mem (TransitiveModel.insert_mem poset.le_mem
      (TransitiveModel.insert_mem hPowM (TransitiveModel.insert_mem aleph1In_mem
        (TransitiveModel.empty_mem M))))
  obtain ⟨θ, hθM, hθReg, _, hPackH⟩ := exists_regular_uncountable_cardinal_with hPackM
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hPH : poset.P ∈ heredCardLtIn M θ := hHTrans _ hPackH (ZFSet.mem_insert _ _)
  have hLeH : poset.le ∈ heredCardLtIn M θ :=
    hHTrans _ hPackH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  have hPowH : TransitiveModel.powersetIn M poset.P ∈ heredCardLtIn M θ :=
    hHTrans _ hPackH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))
  have h1H : aleph1In M ∈ heredCardLtIn M θ :=
    hHTrans _ hPackH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))))
  have h1θ : aleph1In M ∈ θ := by
    have h1Ord := isOrdinal_aleph1In (M := M)
    obtain ⟨_, κ, hκθ, htcInj⟩ := (mem_heredCardLtIn hθM hθReg.1).mp h1H
    have h1Inj : HasInjectionIn M (aleph1In M) κ :=
      hasInjectionIn_trans aleph1In_mem (tc_mem aleph1In_mem) (hTrans hθM hκθ)
        (hasInjectionIn_of_subset aleph1In_mem (subset_tc _)) htcInj
    rcases ZFSet.IsOrdinal.mem_trichotomous h1Ord (hθReg.1.1.mem hκθ) with hlt | rfl | hgt
    · exact hθReg.1.1.isTransitive _ hκθ hlt
    · exact hκθ
    · exact (isCardinalIn_aleph1In.2 κ hgt h1Inj).elim
  let H := heredCardLtIn M θ
  have hHM : H ∈ M := heredCardLtIn_mem hθM
  obtain ⟨R, hRM, hWO⟩ := exists_strictWellOrder_mem hHM
  let B : ZFSet.{u} := {poset.P, poset.le}
  have hBM : B ∈ M := TransitiveModel.upair_mem poset.P_mem poset.le_mem
  have hBH : B ⊆ H := fun z hz => by
    rcases ZFSet.mem_pair.mp hz with rfl | rfl <;> assumption
  have hμH : μ ⊆ H := fun z hz => by
    rcases ZFSet.mem_union.mp hz with hz1 | hz2
    · exact hHTrans _ hPH hz1
    · exact hHTrans _ hPowH hz2
  have hSkDef := definable2_skolemHull hHM hRM
  have hAppDef : Definable2 M (fun s Y => Y = skolemHull H R (ran s ∪ B) ∩ μ) := by
    have hUDef : Definable2 M (fun s U => U = ran s ∪ B) := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ z ∈ ρ 1, z ∈ ran (ρ 0) ∨ z ∈ ρ 2) ∧
          (∀ z ∈ ran (ρ 0), z ∈ ρ 1) ∧ ρ 2 ⊆ ρ 1) :=
        (PureDelta0.ball 1 ((PureDelta0.mem_ran 0 1).or (PureDelta0.mem 0 3))).and
          ((PureDelta0.ball_ran 0 (PureDelta0.mem 0 2)).and (PureDelta0.subset 2 1))
      refine (((hRaw.toDefinablePred (M := M)).reindex
        (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hBM).of_iff fun ρ _ => ?_
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      constructor
      · rintro ⟨h1, h2, h3⟩; ext z; rw [ZFSet.mem_union]
        exact ⟨h1 z, fun h => h.elim (h2 z) (fun h => h3 h)⟩
      · intro hEq; rw [hEq]
        exact ⟨fun z hz => ZFSet.mem_union.mp hz,
          fun _ hz => ZFSet.mem_union.mpr (Or.inl hz),
          fun _ hz => ZFSet.mem_union.mpr (Or.inr hz)⟩
    have hIDef : Definable2 M (fun K Y => Y = K ∩ μ) := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ z ∈ ρ 1, z ∈ ρ 0 ∧ z ∈ ρ 2) ∧ ∀ z ∈ ρ 0, z ∈ ρ 2 → z ∈ ρ 1) :=
        (PureDelta0.ball 1 ((PureDelta0.mem 0 1).and (PureDelta0.mem 0 3))).and
          (PureDelta0.ball 0 ((PureDelta0.mem 0 3).imp (PureDelta0.mem 0 2)))
      refine (((hRaw.toDefinablePred (M := M)).reindex
        (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hμM).of_iff fun ρ _ => ?_
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      constructor
      · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_inter]; exact ⟨h1 z, fun ⟨a, b⟩ => h2 z a b⟩
      · intro hEq; rw [hEq]
        exact ⟨fun z hz => ZFSet.mem_inter.mp hz, fun z a b => ZFSet.mem_inter.mpr ⟨a, b⟩⟩
    have h1 : DefinablePred M (fun ρ =>
        ∃ U ∈ M, U = ran (ρ 0) ∪ B ∧ ∃ K ∈ M, K = skolemHull H R U ∧ ρ 1 = K ∩ μ) :=
      DefinablePred.ex ((hUDef.reindex (fun | 0 => 1 | _ => 0)).and
        (DefinablePred.ex ((hSkDef.reindex (fun | 0 => 1 | _ => 0)).and
          (hIDef.reindex (fun | 0 => 0 | _ => 3)))))
    refine h1.of_iff fun ρ hρ => ?_
    constructor
    · rintro ⟨U, _, rfl, K, _, rfl, hEq⟩; exact hEq
    · intro hEq
      have hUM : ran (ρ 0) ∪ B ∈ M := TransitiveModel.union_mem (ran_mem (hρ 0)) hBM
      exact ⟨ran (ρ 0) ∪ B, hUM, rfl, skolemHull H R (ran (ρ 0) ∪ B),
        skolemHull_mem_general hHM hRM hUM, rfl, hEq⟩
  obtain ⟨g, hgM, hgFn, hgDom, hgApp⟩ := mkFuncIn_mem hFSμM
    (fun s hs => TransitiveModel.inter_mem
      (skolemHull_mem_general hHM hRM (TransitiveModel.union_mem (ran_mem (hTrans hFSμM hs)) hBM))
      hμM) hAppDef
  refine ⟨g, hgM, hgFn, hgDom, fun s hs => ?_, fun X hXM hXSub hXCnt hXCl p hpP hpX => ?_⟩
  · rw [hgApp s hs]
    have hsM := hTrans hFSμM hs
    have hRanSubμ : ran s ⊆ μ := fun z hz => by
      obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp hs
      obtain ⟨_, hjz⟩ := mem_ran.mp hz
      exact (ZFSet.pair_mem_prod.mp (hsF.1 hjz)).2
    have hRanCnt : IsCountableIn M (ran s) := by
      obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hs
      have hmM := hTrans hW hmW
      have hSurj : HasSurjectionIn M m (ran s) :=
        ⟨s, hsM, ⟨fun pr hpr => by
            obtain ⟨j, hj, y, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
            exact ZFSet.pair_mem_prod.mpr ⟨hj, mem_ran.mpr ⟨j, hpr⟩⟩, hsF.2⟩,
          fun y hy =>
            let ⟨j, hjy⟩ := mem_ran.mp hy
            ⟨j, (ZFSet.pair_mem_prod.mp (hsF.1 hjy)).1, hjy⟩⟩
      exact isCountableIn_of_hasSurjectionIn (ran_mem hsM) hmM hSurj
        (hasInjectionIn_of_subset hmM (isOrdinal_omega.isTransitive _ hmW))
    have hBCnt : IsCountableIn M B := isCountableIn_upair poset.P_mem poset.le_mem
    have hUcnt : IsCountableIn M (ran s ∪ B) :=
      isCountableIn_union (ran_mem hsM) hBM hRanCnt hBCnt
    have hUM : ran s ∪ B ∈ M := TransitiveModel.union_mem (ran_mem hsM) hBM
    have hUH : ran s ∪ B ⊆ H := fun z hz => (ZFSet.mem_union.mp hz).elim
      (fun h => hμH (hRanSubμ h)) (fun h => hBH h)
    have hSkCnt := isCountableIn_skolemHull hHM hRM hUM hUH hWO hUcnt
    exact ⟨fun _ hz => (ZFSet.mem_inter.mp hz).2,
      isCountableIn_of_subset (TransitiveModel.inter_mem (skolemHull_mem_general hHM hRM hUM) hμM)
        (skolemHull_mem_general hHM hRM hUM) (fun _ hz => (ZFSet.mem_inter.mp hz).1) hSkCnt⟩
  · let N := skolemHull H R (X ∪ B)
    have hXBM : X ∪ B ∈ M := TransitiveModel.union_mem hXM hBM
    have hXBH : X ∪ B ⊆ H := fun z hz => (ZFSet.mem_union.mp hz).elim
      (fun h => hμH (hXSub h)) (fun h => hBH h)
    have hNM : N ∈ M := skolemHull_mem_general hHM hRM hXBM
    have hNEl : IsCountableElemSubmodel M N H :=
      ⟨hNM, isCountableIn_skolemHull hHM hRM hXBM hXBH hWO
        (isCountableIn_union hXM hBM hXCnt (isCountableIn_upair poset.P_mem poset.le_mem)),
       skolemHull_subset_ambient, fun φ ρ hρ => skolemHull_realize_iff hWO φ ρ hρ⟩
    have hPN : poset.P ∈ N := skolemHull_subset_base hXBH
      (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_pair.mpr (Or.inl rfl))))
    have hLeN : poset.le ∈ N := skolemHull_subset_base hXBH
      (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_pair.mpr (Or.inr rfl))))
    have hpN : p ∈ N := skolemHull_subset_base hXBH (ZFSet.mem_union.mpr (Or.inl hpX))
    obtain ⟨q, hqP, hqp, hqGen⟩ := hProp θ hθM hθReg h1θ hPowH N hNEl hPN hLeN p hpP hpN
    have hNInterμ : N ∩ μ = X := ZFSet.ext fun z => by
      rw [ZFSet.mem_inter]
      constructor
      · rintro ⟨hzN, hzμ⟩
        obtain ⟨s, hsX, hzs⟩ := skolemHull_finite_char (fun _ h => hμH (hXSub h)) hBH z hzN
        have hsμ : s ∈ finSeqs μ := by
          obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hsX
          exact mem_finSeqs.mpr ⟨m, hmW, ⟨fun pr hpr =>
            let ⟨j, hj, y, hy, hE⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
            hE ▸ ZFSet.pair_mem_prod.mpr ⟨hj, hXSub hy⟩, hsF.2⟩⟩
        exact hXCl s hsX (hgApp s hsμ ▸ ZFSet.mem_inter.mpr ⟨hzs, hzμ⟩)
      · intro hzX
        exact ⟨skolemHull_subset_base hXBH (ZFSet.mem_union.mpr (Or.inl hzX)), hXSub hzX⟩
    refine ⟨q, hqP, hqp, hqP, fun D hDX hDSub hDDense r hrq => ?_⟩
    have hDN : D ∈ N := (ZFSet.mem_inter.mp (hNInterμ.symm ▸ hDX)).1
    obtain ⟨a, haDN, hCompat⟩ := hqGen.2 D hDN hDSub hDDense r hrq
    obtain ⟨haD, haN⟩ := ZFSet.mem_inter.mp haDN
    have haX : a ∈ X :=
      hNInterμ ▸ ZFSet.mem_inter.mpr ⟨haN, ZFSet.mem_union.mpr (Or.inl (hDSub haD))⟩
    exact ⟨a, ZFSet.mem_inter.mpr ⟨haD, haX⟩, hCompat⟩

private theorem clubProperWitness_mem_heredCardLtIn (poset : ForcingPoset M)
    {θ g : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hPH : poset.P ∈ heredCardLtIn M θ)
    (hPowH : TransitiveModel.powersetIn M poset.P ∈ heredCardLtIn M θ)
    (hgM : g ∈ M) (hgWit : IsClubProperWitness M poset g) :
    g ∈ heredCardLtIn M θ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  let μ := poset.P ∪ TransitiveModel.powersetIn M poset.P
  have hμM : μ ∈ M := TransitiveModel.union_mem poset.P_mem
    (TransitiveModel.powersetIn_mem poset.P_mem)
  have hFSμM : finSeqs μ ∈ M := finSeqs_mem_of_mem hμM
  have hμH : μ ∈ heredCardLtIn M θ := union_mem_heredCardLtIn hθM hθReg hWθ hPH hPowH
  have hFSμH : finSeqs μ ∈ heredCardLtIn M θ := finSeqs_mem_heredCardLtIn hθM hθReg hWθ hμH
  obtain ⟨hgFn, hgDom, hgVals, _⟩ := hgWit
  have hgSubH : g ⊆ heredCardLtIn M θ := fun pr hpr => by
    obtain ⟨s, y, rfl⟩ := hgFn.1 pr hpr
    have hsFS : s ∈ finSeqs μ := hgDom ▸ mem_dom.mpr ⟨y, hpr⟩
    have hyEq : y = apply g s := (apply_eq_of_mem hgFn hpr).symm
    have hsH : s ∈ heredCardLtIn M θ := hHTrans _ hFSμH hsFS
    have hyM : y ∈ M := hTrans (ran_mem hgM) (mem_ran.mpr ⟨s, hpr⟩)
    have hyH : y ∈ heredCardLtIn M θ :=
      mem_heredCardLtIn_of_subset hθM hθReg hWθ hyM
        (fun z hz => hHTrans _ hμH ((hgVals s hsFS).1 (hyEq ▸ hz)))
        ⟨ZFSet.omega, hWθ, hyEq ▸ (hgVals s hsFS).2⟩
    exact pair_mem_heredCardLtIn hθM hθReg hWθ hsH hyH
  obtain ⟨κ, hκθ, hFSInj⟩ := exists_mem_hasInjectionIn_of_mem_heredCardLtIn hθM hθReg.1 hFSμH
  have hgInjFS : HasInjectionIn M g (finSeqs μ) := by
    let proj := ZFSet.sep (fun pr => ∃ s ∈ finSeqs μ, ∃ u ∈ g,
        u = ZFSet.pair s (apply g s) ∧ pr = ZFSet.pair u s) (ZFSet.prod g (finSeqs μ))
    have hProjM : proj ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ s ∈ ρ 1, ∃ u ∈ ρ 2,
            (∃ y ∈ ran (ρ 2), ZFSet.pair s y ∈ ρ 2 ∧ u = ZFSet.pair s y) ∧
            ρ 0 = ZFSet.pair u s) :=
        PureDelta0.bex 1 (PureDelta0.bex 3
          ((PureDelta0.bex_ran 4
              ((PureDelta0.pair_mem 2 0 5).and (PureDelta0.isPair 2 0 1))).and
            (PureDelta0.isPair 0 1 2)))
      exact TransitiveModel.sep_mem_of_definable
        ((hRaw.toDefinable1 [finSeqs μ, g] fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption).of_iff fun ρ _ => by
            simp only [envCons_zero, envCons_succ, envOfList,
              List.getD_cons_zero, List.getD_cons_succ]
            refine exists_congr fun s => and_congr_right fun hs =>
              exists_congr fun u => and_congr_right fun _ => and_congr_left fun _ => ?_
            have hpa := pair_apply_mem hgFn (hgDom.symm ▸ hs)
            exact ⟨fun ⟨y, _, hsy, hu⟩ => hu.trans (by rw [apply_eq_of_mem hgFn hsy]),
              fun hu => ⟨apply g s, mem_ran.mpr ⟨s, hpa⟩, hpa, hu⟩⟩)
        (TransitiveModel.prod_mem hgM hFSμM)
    refine ⟨proj, hProjM, ⟨ZFSet.sep_subset, fun u hu => ?_⟩, fun u₁ _ u₂ _ s _ h1 h2 => ?_⟩
    · obtain ⟨s, y, rfl⟩ := hgFn.1 u hu
      have hsFS : s ∈ finSeqs μ := hgDom ▸ mem_dom.mpr ⟨y, hu⟩
      have hyEq : y = apply g s := (apply_eq_of_mem hgFn hu).symm
      refine ⟨s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hsFS⟩, s, hsFS, _, hu,
        hyEq ▸ rfl, rfl⟩, fun s' hs' => ?_⟩
      obtain ⟨_, s₁, _, u₁, _, hu1, hp1⟩ := ZFSet.mem_sep.mp hs'
      obtain ⟨huEq, hsEq⟩ := ZFSet.pair_inj.mp hp1
      subst huEq; subst hsEq
      exact (ZFSet.pair_inj.mp hu1).1.symm
    · obtain ⟨_, s₁, _, u₁', _, hu1, hp1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, s₂, _, u₂', _, hu2, hp2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      rw [hu1, hu2]
  exact mem_heredCardLtIn_of_subset hθM hθReg hWθ hgM hgSubH
    ⟨κ, hκθ, hasInjectionIn_trans hgM hFSμM (hTrans hθM hκθ) hgInjFS hFSInj⟩

private theorem elemSubmodel_finSeq_mem {θ N s : ZFSet.{u}}
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N) (hNe : ∃ a, a ∈ N)
    (hs : s ∈ finSeqs N) : s ∈ N := by
  obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hs
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hmW
  induction k generalizing s with
  | zero =>
    have hs0 : s = ∅ := ZFSet.ext fun z => by
      simp only [ZFSet.notMem_empty, iff_false]
      intro hz
      obtain ⟨j, hj, _, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
      exact ZFSet.notMem_empty _ hj
    rw [hs0]
    exact elemSubmodel_empty_mem hθM hθReg hWθ hEl hNe
  | succ r ih =>
    let t' := restrict s (zfNat.{u} r)
    have ht'F : ZFSet.IsFunc (zfNat.{u} r) N t' :=
      ⟨fun pr hpr => by
         obtain ⟨hpt, j, hj, v, rfl⟩ := mem_restrict.mp hpr
         exact ZFSet.pair_mem_prod.mpr ⟨hj, (ZFSet.pair_mem_prod.mp (hsF.1 hpt)).2⟩,
       fun j hj => by
         obtain ⟨v, hjv, hu⟩ := hsF.2 j (ZFSet.mem_insert_of_mem _ hj)
         exact ⟨v, pair_mem_restrict.mpr ⟨hjv, hj⟩,
           fun v' hv' => hu v' (pair_mem_restrict.mp hv').1⟩⟩
    have ht'N : t' ∈ N :=
      ih (mem_finSeqs.mpr ⟨_, zfNat_mem_omega r, ht'F⟩) (zfNat_mem_omega r) ht'F
    have hrN : zfNat.{u} r ∈ N :=
      elemSubmodel_omega_subset hθM hθReg hWθ hEl hNe (zfNat_mem_omega r)
    have hvrN : apply s (zfNat.{u} r) ∈ N :=
      apply_mem_codomain hsF (zfNat_mem_iff.mpr (Nat.lt_succ_self r))
    have hprN : ZFSet.pair (zfNat.{u} r) (apply s (zfNat.{u} r)) ∈ N :=
      elemSubmodel_pair_mem hθM hθReg hWθ hEl hrN hvrN
    have htEq : s = insert (ZFSet.pair (zfNat.{u} r) (apply s (zfNat.{u} r))) t' := by
      ext z; rw [ZFSet.mem_insert_iff, mem_restrict]
      constructor
      · intro hz
        obtain ⟨j, hj, v, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
        obtain ⟨j', rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega (r + 1)))
        rcases Nat.eq_or_lt_of_le (Nat.lt_succ_iff.mp (zfNat_mem_iff.mp hj)) with rfl | hlt
        · exact Or.inl (by rw [apply_eq_of_mem (isFunction_of_isFunc hsF) hz])
        · exact Or.inr ⟨hz, zfNat j', zfNat_mem_iff.mpr hlt, v, rfl⟩
      · rintro (rfl | ⟨hz, _⟩)
        · exact pair_apply_mem (isFunction_of_isFunc hsF)
            ((dom_eq_of_isFunc hsF).symm ▸ zfNat_mem_iff.mpr (Nat.lt_succ_self r))
        · exact hz
    rw [htEq]
    exact elemSubmodel_insert_mem hθM hθReg hWθ hEl hprN ht'N

private theorem elemSubmodel_powersetIn_mem {θ N A : ZFSet.{u}}
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (hAM : A ∈ M) (hAN : A ∈ N) (hPowH : TransitiveModel.powersetIn M A ∈ heredCardLtIn M θ) :
    TransitiveModel.powersetIn M A ∈ N := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hAH : A ∈ heredCardLtIn M θ := hEl.1 hAN
  have hPF : PureFormula (fun T ρ =>
      (∀ y ∈ ρ 0, y ⊆ ρ 1) ∧ ∀ y ∈ T, y ⊆ ρ 1 → y ∈ ρ 0) :=
    (PureDelta0.ball 0 (PureDelta0.subset 0 2)).toPureFormula.and
      (PureFormula.all ((PureDelta0.subset 0 2).toPureFormula.imp
        (PureDelta0.mem 0 1).toPureFormula))
  obtain ⟨φ, hφ⟩ := hPF
  refine elemSubmodel_mem_of_unique_def hEl (φ := φ) (ρ := fun _ => A)
    (fun _ => hAN) hPowH fun B hBH => ?_
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) (envCons B _)
    (fun i => by cases i <;> [exact hBH; exact hAH])]
  simp only [envCons_zero, envCons_succ, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨h1, h2⟩; ext y; rw [TransitiveModel.mem_powersetIn hAM]
    exact ⟨fun hy => ⟨((mem_heredCardLtIn hθM hθReg.1).mp (hHTrans _ hBH hy)).1, h1 y hy⟩,
      fun ⟨hyM, hySub⟩ =>
        h2 y (subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hyM hAH hySub) hySub⟩
  · rintro rfl
    exact ⟨fun y hy => ((TransitiveModel.mem_powersetIn hAM).mp hy).2,
      fun y hyH hySub => (TransitiveModel.mem_powersetIn hAM).mpr
        ⟨((mem_heredCardLtIn hθM hθReg.1).mp hyH).1, hySub⟩⟩

private theorem elemSubmodel_finSeqs_mem {θ N μ : ZFSet.{u}}
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N) (hμN : μ ∈ N) (hWN : ZFSet.omega.{u} ∈ N) :
    finSeqs μ ∈ N := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hμH : μ ∈ heredCardLtIn M θ := hEl.1 hμN
  have hWH : ZFSet.omega.{u} ∈ heredCardLtIn M θ := omega_mem_heredCardLtIn hθM hθReg.1 hWθ
  have hFSμH : finSeqs μ ∈ heredCardLtIn M θ := finSeqs_mem_heredCardLtIn hθM hθReg hWθ hμH
  have hPF : PureFormula (fun T ρ =>
      (∀ s ∈ ρ 0, ∃ m ∈ ρ 2, ZFSet.IsFunc m (ρ 1) s) ∧
      ∀ s ∈ T, (∃ m ∈ ρ 2, ZFSet.IsFunc m (ρ 1) s) → s ∈ ρ 0) :=
    (PureDelta0.ball 0 (PureDelta0.bex 3 (PureDelta0.isFunc 0 3 1))).toPureFormula.and
      (PureFormula.all ((PureDelta0.bex 3 (PureDelta0.isFunc 0 3 1)).toPureFormula.imp
        (PureDelta0.mem 0 1).toPureFormula))
  obtain ⟨φ, hφ⟩ := hPF
  refine elemSubmodel_mem_of_unique_def hEl (φ := φ)
    (ρ := fun | 0 => μ | _ => ZFSet.omega.{u})
    (fun i => by cases i <;> [exact hμN; exact hWN]) hFSμH fun A hAH => ?_
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) (envCons A _)
    (fun i => by rcases i with _ | _ | _ <;> [exact hAH; exact hμH; exact hWH])]
  simp only [envCons_zero, envCons_succ, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨h1, h2⟩; ext s; rw [mem_finSeqs]
    exact ⟨h1 s, fun ⟨m, hmW, hsF⟩ =>
      h2 s (hHTrans _ hFSμH (mem_finSeqs.mpr ⟨m, hmW, hsF⟩)) ⟨m, hmW, hsF⟩⟩
  · rintro rfl
    exact ⟨fun s hs => mem_finSeqs.mp hs, fun s _ h => mem_finSeqs.mpr h⟩

private theorem clubProperWitness_to_isProperIn (poset : ForcingPoset M)
    {g : ZFSet.{u}} (hgM : g ∈ M) (hgWit : IsClubProperWitness M poset g) :
    IsProperIn M poset := by
  have hPowM : TransitiveModel.powersetIn M poset.P ∈ M :=
    TransitiveModel.powersetIn_mem poset.P_mem
  let μ := poset.P ∪ TransitiveModel.powersetIn M poset.P
  have hμM : μ ∈ M := TransitiveModel.union_mem poset.P_mem hPowM
  intro θ hθM hθReg h1θ hPowH N hNEl hPN hLeN p hpP hpN
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hPH : poset.P ∈ heredCardLtIn M θ := hNEl.2.2.1 hPN
  have hWH : ZFSet.omega.{u} ∈ heredCardLtIn M θ := omega_mem_heredCardLtIn hθM hθReg.1 hWθ
  have hWN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hWθ hNEl.2.2 ⟨poset.P, hPN⟩
  have hPowN : TransitiveModel.powersetIn M poset.P ∈ N :=
    elemSubmodel_powersetIn_mem hθM hθReg hNEl.2.2 poset.P_mem hPN hPowH
  have hμN : μ ∈ N := elemSubmodel_union_mem hθM hθReg hWθ hNEl.2.2 hPN hPowN
  have hμH : μ ∈ heredCardLtIn M θ := hNEl.2.2.1 hμN
  have hFSμN : finSeqs μ ∈ N := elemSubmodel_finSeqs_mem hθM hθReg hWθ hNEl.2.2 hμN hWN
  have hgH : g ∈ heredCardLtIn M θ :=
    clubProperWitness_mem_heredCardLtIn poset hθM hθReg hWθ hPH hPowH hgM hgWit
  have hInjW (aIdx wIdx fIdx : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      IsInjection (ρ aIdx) (ρ wIdx) (ρ fIdx)) :=
    ((PureDelta0.isFunc aIdx wIdx fIdx).and
      (PureDelta0.ball aIdx (PureDelta0.ball (aIdx + 1) (PureDelta0.ball (wIdx + 2)
        ((PureDelta0.pair_mem 2 0 (fIdx + 3)).imp
          ((PureDelta0.pair_mem 1 0 (fIdx + 3)).imp (PureDelta0.eq 2 1))))))).of_iff
      fun _ => Iff.rfl
  have hDomG : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      IsFunction (ρ 0) ∧ (∀ s ∈ dom (ρ 0), s ∈ ρ 4) ∧ (∀ s ∈ ρ 4, s ∈ dom (ρ 0))) :=
    (pureDelta0_isFunction 0).and
      ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 5)).and
        (PureDelta0.ball 4 (PureDelta0.mem_dom 0 1)))
  have hValsPF : PureFormula (fun T ρ =>
      ∀ s ∈ ρ 4, ∀ y ∈ T, ZFSet.pair s y ∈ ρ 0 →
        y ⊆ ρ 3 ∧ ∃ f ∈ T, IsInjection y (ρ 5) f) :=
    PureFormula.ball 4 (PureFormula.all
      ((PureDelta0.pair_mem 1 0 2).toPureFormula.imp
        ((PureDelta0.subset 0 5).toPureFormula.and
          (PureFormula.ex (hInjW 1 8 0).toPureFormula))))
  have hClX : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ s ∈ ρ 5, (∀ pr ∈ s, ∃ j v, pr = ZFSet.pair j v ∧ v ∈ ρ 0) →
        ∀ y ∈ ran (ρ 1), ZFSet.pair s y ∈ ρ 1 → y ⊆ ρ 0) :=
    PureDelta0.ball 5
      ((PureDelta0.ball 0 (PureDelta0.bex_pair 0 (PureDelta0.mem 0 4))).imp
        (PureDelta0.ball_ran 2 ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.subset 0 2))))
  have hGenX : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ p ∈ ρ 2, p ∈ ρ 0 → ∃ q ∈ ρ 2, ZFSet.pair q p ∈ ρ 3 ∧
        (q ∈ ρ 2 ∧ ∀ D ∈ ρ 0, (D ⊆ ρ 2 ∧ ∀ u ∈ ρ 2, ∃ d ∈ D, ZFSet.pair d u ∈ ρ 3) →
          ∀ v ∈ ρ 2, ZFSet.pair v q ∈ ρ 3 →
            ∃ a ∈ D, a ∈ ρ 0 ∧ ∃ w ∈ ρ 2, ZFSet.pair w v ∈ ρ 3 ∧ ZFSet.pair w a ∈ ρ 3)) :=
    PureDelta0.ball 2 ((PureDelta0.mem 0 1).imp
      (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 1 5).and
        (pureDelta0_isNGeneric.reindex (fun | 0 => 4 | 1 => 5 | 2 => 2 | _ => 0)))))
  have hAllXPF : PureFormula (fun T ρ =>
      ∀ X ∈ T, X ⊆ ρ 3 → (∃ f ∈ T, IsInjection X (ρ 5) f) →
        (∀ s ∈ ρ 4, (∀ pr ∈ s, ∃ j v, pr = ZFSet.pair j v ∧ v ∈ X) →
          ∀ y ∈ ran (ρ 0), ZFSet.pair s y ∈ ρ 0 → y ⊆ X) →
        ∀ p ∈ ρ 1, p ∈ X → ∃ q ∈ ρ 1, ZFSet.pair q p ∈ ρ 2 ∧
          (q ∈ ρ 1 ∧ ∀ D ∈ X, (D ⊆ ρ 1 ∧ ∀ u ∈ ρ 1, ∃ d ∈ D, ZFSet.pair d u ∈ ρ 2) →
            ∀ v ∈ ρ 1, ZFSet.pair v q ∈ ρ 2 →
              ∃ a ∈ D, a ∈ X ∧ ∃ w ∈ ρ 1, ZFSet.pair w v ∈ ρ 2 ∧ ZFSet.pair w a ∈ ρ 2)) :=
    PureFormula.all ((PureDelta0.subset 0 4).toPureFormula.imp
      ((PureFormula.ex (hInjW 1 7 0).toPureFormula).imp
        (hClX.toPureFormula.imp hGenX.toPureFormula)))
  obtain ⟨φWit, hφWit⟩ := hDomG.toPureFormula.and (hValsPF.and hAllXPF)
  let ρParams : ℕ → ZFSet.{u} := fun
    | 0 => poset.P | 1 => poset.le | 2 => μ | 3 => finSeqs μ | _ => ZFSet.omega.{u}
  have hρN : ∀ i, ρParams i ∈ N := fun i => by
    rcases i with _ | _ | _ | _ | _ <;> assumption
  have hRealWitIff : ∀ g' ∈ heredCardLtIn M θ,
      Realize { z | z ∈ heredCardLtIn M θ } φWit (envCons g' ρParams) ↔
        IsClubProperWitness M poset g' := fun g' hg'H => by
    rw [hφWit { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv)
      (envCons g' ρParams) (fun i => by cases i <;> [exact hg'H; exact hNEl.2.2.1 (hρN _)])]
    simp only [envCons_zero, envCons_succ, ρParams, Set.mem_ofPred_eq]
    have hCntH : ∀ Y ∈ heredCardLtIn M θ,
        (∃ f ∈ heredCardLtIn M θ, IsInjection Y ZFSet.omega.{u} f) ↔ IsCountableIn M Y :=
      fun Y hYH =>
        ⟨fun ⟨f, hfH, hf⟩ => ⟨f, ((mem_heredCardLtIn hθM hθReg.1).mp hfH).1, hf⟩,
         fun ⟨f, hfM, hf⟩ => ⟨f, subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hfM
           (prod_mem_heredCardLtIn hθM hθReg hWθ hYH hWH) hf.1.1, hf⟩⟩
    unfold IsClubProperWitness
    constructor
    · rintro ⟨⟨hFn', hDom1, hDom2⟩, hVals', hAllX'⟩
      have hDom' : dom g' = finSeqs μ := ZFSet.ext fun s => ⟨hDom1 s, hDom2 s⟩
      refine ⟨hFn', hDom', fun s hs => ?_, fun X hXM hXSub hXCnt hXCl p' hp'P hp'X => ?_⟩
      · have hpa := pair_apply_mem hFn' (hDom'.symm ▸ hs)
        have hyH : apply g' s ∈ heredCardLtIn M θ :=
          hHTrans _ (hHTrans _ (hHTrans _ hg'H hpa) (ZFSet.mem_pair.mpr (Or.inr rfl)))
            (ZFSet.mem_pair.mpr (Or.inr rfl))
        obtain ⟨hySub, hf⟩ := hVals' s hs (apply g' s) hyH hpa
        exact ⟨hySub, (hCntH _ hyH).mp hf⟩
      · have hXH : X ∈ heredCardLtIn M θ :=
          mem_heredCardLtIn_of_subset hθM hθReg hWθ hXM (fun z hz => hHTrans _ hμH (hXSub hz))
            ⟨ZFSet.omega, hWθ, hXCnt⟩
        obtain ⟨q, hqP, hqp', hqG⟩ := hAllX' X hXH hXSub ((hCntH X hXH).mpr hXCnt)
          (fun s hsFS hRng y _ hsy => by
            have hsX : s ∈ finSeqs X := by
              obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hsFS
              refine mem_finSeqs.mpr ⟨m, hmW, ⟨fun pr hpr => ?_, hsF.2⟩⟩
              obtain ⟨j, hj, v, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
              obtain ⟨_, _, hpEq, hvX⟩ := hRng _ hpr
              exact ZFSet.pair_mem_prod.mpr ⟨hj, (ZFSet.pair_inj.mp hpEq).2 ▸ hvX⟩
            rw [← apply_eq_of_mem hFn' hsy]; exact hXCl s hsX) p' hp'P hp'X
        refine ⟨q, hqP, hqp', hqP, fun D hDX hDSub hDDense r hrq => ?_⟩
        obtain ⟨a, haD, haX, w, hwP, hwr, hwa⟩ :=
          hqG.2 D hDX ⟨hDSub, hDDense⟩ r hrq.mem_left hrq
        exact ⟨a, ZFSet.mem_inter.mpr ⟨haD, haX⟩, w, hwP, hwr, hwa⟩
    · rintro ⟨hFn', hDom', hVals', hAllX'⟩
      refine ⟨⟨hFn', fun s hs => hDom' ▸ hs, fun s hs => hDom'.symm ▸ hs⟩,
        fun s hs y hyH hsy => ?_, fun X hXH hXSub hXCntH hXCl' p' hp'P hp'X => ?_⟩
      · have hyEq : y = apply g' s := (apply_eq_of_mem hFn' hsy).symm
        exact ⟨hyEq ▸ (hVals' s hs).1, (hCntH y hyH).mpr (hyEq ▸ (hVals' s hs).2)⟩
      · have hXM := ((mem_heredCardLtIn hθM hθReg.1).mp hXH).1
        have hXCnt := (hCntH X hXH).mp hXCntH
        obtain ⟨q, hqP, hqp', hqG⟩ := hAllX' X hXM hXSub hXCnt (fun s hsX => by
          have hsFS : s ∈ finSeqs μ := by
            obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hsX
            exact mem_finSeqs.mpr ⟨m, hmW, ⟨fun pr hpr =>
              let ⟨j, hj, y, hy, hE⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
              hE ▸ ZFSet.pair_mem_prod.mpr ⟨hj, hXSub hy⟩, hsF.2⟩⟩
          have hRng : ∀ pr ∈ s, ∃ j v, pr = ZFSet.pair j v ∧ v ∈ X := fun pr hpr => by
            obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp hsX
            obtain ⟨j, _, v, hvX, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
            exact ⟨j, v, rfl, hvX⟩
          have hpa := pair_apply_mem hFn' (hDom'.symm ▸ hsFS)
          exact hXCl' s hsFS hRng (apply g' s) (mem_ran.mpr ⟨s, hpa⟩) hpa) p' hp'P hp'X
        refine ⟨q, hqP, hqp', hqP, fun D hDX ⟨hDSub, hDDense⟩ r _ hrq => ?_⟩
        obtain ⟨a, haDX, w, hwP, hwr, hwa⟩ := hqG.2 D hDX hDSub hDDense r hrq
        obtain ⟨haD, haX⟩ := ZFSet.mem_inter.mp haDX
        exact ⟨a, haD, haX, w, hwP, hwr, hwa⟩
  obtain ⟨g', hg'N, hg'Real⟩ := elemSubmodel_witness hNEl.2.2 hρN
    ⟨g, hgH, (hRealWitIff g hgH).mpr hgWit⟩
  obtain ⟨hg'Fn, hg'Dom, hg'Vals, hg'Gen⟩ := (hRealWitIff g' (hNEl.2.2.1 hg'N)).mp hg'Real
  let X := N ∩ μ
  have hXM : X ∈ M := TransitiveModel.inter_mem hNEl.1 hμM
  have hXSub : X ⊆ μ := fun _ hz => (ZFSet.mem_inter.mp hz).2
  have hXCnt : IsCountableIn M X :=
    isCountableIn_of_subset hXM hNEl.1 (fun _ hz => (ZFSet.mem_inter.mp hz).1) hNEl.2.1
  have hXCl : ∀ s ∈ finSeqs X, apply g' s ⊆ X := by
    intro s hsX
    obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hsX
    have hsN : s ∈ N := elemSubmodel_finSeq_mem hθM hθReg hWθ hNEl.2.2 ⟨poset.P, hPN⟩
      (mem_finSeqs.mpr ⟨m, hmW, ⟨fun pr hpr =>
        let ⟨j, hj, y, hy, hE⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
        hE ▸ ZFSet.pair_mem_prod.mpr ⟨hj, (ZFSet.mem_inter.mp hy).1⟩, hsF.2⟩⟩)
    have hsFSμ : s ∈ finSeqs μ := mem_finSeqs.mpr ⟨m, hmW,
      ⟨fun pr hpr => let ⟨j, hj, y, hy, hE⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
         hE ▸ ZFSet.pair_mem_prod.mpr ⟨hj, hXSub hy⟩, hsF.2⟩⟩
    have hyN : apply g' s ∈ N := by
      obtain ⟨φP, _, hφP⟩ := PureDelta0.pair_mem 1 0 2
      have hpa := pair_apply_mem hg'Fn (hg'Dom.symm ▸ hsFSμ)
      have hyH : apply g' s ∈ heredCardLtIn M θ :=
        hHTrans _ (hHTrans _ (hHTrans _ (hNEl.2.2.1 hg'N) hpa) (ZFSet.mem_pair.mpr (Or.inr rfl)))
          (ZFSet.mem_pair.mpr (Or.inr rfl))
      refine elemSubmodel_mem_of_unique_def hNEl.2.2 (φ := φP) (ρ := fun | 0 => s | _ => g')
        (fun i => by cases i <;> [exact hsN; exact hg'N]) hyH fun y hyH' => ?_
      rw [hφP { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv)
        (envCons y (fun | 0 => s | _ => g'))
        (fun i => by rcases i with _ | _ | _ <;>
          [exact hyH'; exact hNEl.2.2.1 hsN; exact hNEl.2.2.1 hg'N])]
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun hsy => (apply_eq_of_mem hg'Fn hsy).symm, fun h => h ▸ hpa⟩
    have hySubN : apply g' s ⊆ N :=
      elemSubmodel_countable_subset hθM hθReg hWθ hNEl.2.2 hyN (hg'Vals s hsFSμ).2
    exact fun z hz => ZFSet.mem_inter.mpr ⟨hySubN hz, (hg'Vals s hsFSμ).1 hz⟩
  have hpX : p ∈ X := ZFSet.mem_inter.mpr ⟨hpN, ZFSet.mem_union.mpr (Or.inl hpP)⟩
  obtain ⟨q, hqP, hqp, hqGen⟩ := hg'Gen X hXM hXSub hXCnt hXCl p hpP hpX
  refine ⟨q, hqP, hqp, hqP, fun D hDN hDSub hDDense r hrq => ?_⟩
  have hDM : D ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hNEl.2.2.1 hDN)).1
  have hDX : D ∈ X := ZFSet.mem_inter.mpr
    ⟨hDN, ZFSet.mem_union.mpr
      (Or.inr ((TransitiveModel.mem_powersetIn poset.P_mem).mpr ⟨hDM, hDSub⟩))⟩
  obtain ⟨a, haDX, hCompat⟩ := hqGen.2 D hDX hDSub hDDense r hrq
  obtain ⟨haD, haX⟩ := ZFSet.mem_inter.mp haDX
  exact ⟨a, ZFSet.mem_inter.mpr ⟨haD, (ZFSet.mem_inter.mp haX).1⟩, hCompat⟩

/-- **Club-Witness Characterization of Properness**: a forcing poset `poset` in `M` is proper iff
there exists `g ∈ M` satisfying `IsClubProperWitness M poset g`. -/
theorem isProperIn_iff_exists_clubProperWitness (poset : ForcingPoset M) :
    IsProperIn M poset ↔ ∃ g ∈ M, IsClubProperWitness M poset g :=
  ⟨isProperIn_to_clubProperWitness poset,
   fun ⟨_, hgM, hgWit⟩ => clubProperWitness_to_isProperIn poset hgM hgWit⟩

/-! ### Internal `PFAIn M`, `pfaIn_implies_martinAxiomAleph1In`, and `pfaSentence` -/

/-- **The Proper Forcing Axiom (`PFA`) inside `M`**: for every proper forcing poset `poset` in `M`
and every family `𝒟 ∈ M` of `≤ ℵ₁^M`-many dense subsets of `poset`, there exists a filter `H ∈ M`
on `poset` meeting every `D ∈ 𝒟`. -/
def PFAIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ (poset : ForcingPoset M), IsProperIn M poset →
    ∀ 𝒟 ∈ M, HasInjectionIn M 𝒟 (aleph1In M) → (∀ D ∈ 𝒟, poset.IsDense D) →
      ∃ H ∈ M, H ⊆ poset.P ∧ poset.one ∈ H ∧
        (∀ p ∈ H, ∀ q ∈ poset.P, poset.Le p q → q ∈ H) ∧
        (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, poset.Le r p ∧ poset.Le r q) ∧
        (∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D)

/-- **`PFA` implies `MA(ℵ₁)`** inside any transitive model `M` (via `isProperIn_of_hasCCC`). -/
theorem pfaIn_implies_martinAxiomAleph1In (hPFA : PFAIn M) : MartinAxiomAleph1In M :=
  fun poset hCCC _ 𝒟 h𝒟M h𝒟Inj h𝒟Dense =>
    hPFA poset (isProperIn_of_hasCCC poset hCCC) 𝒟 h𝒟M h𝒟Inj h𝒟Dense

/-- Raw `Δ₀` predicate expressing that `(P, le, one)` is a forcing poset. -/
def IsRawForcingPoset (P le one : ZFSet.{u}) : Prop :=
  one ∈ P ∧ le ⊆ ZFSet.prod P P ∧
  (∀ p ∈ P, ZFSet.pair p p ∈ le) ∧
  (∀ p ∈ P, ∀ q ∈ P, ∀ r ∈ P, ZFSet.pair p q ∈ le → ZFSet.pair q r ∈ le → ZFSet.pair p r ∈ le) ∧
  (∀ p ∈ P, ZFSet.pair p one ∈ le)

theorem pureDelta0_isRawForcingPoset (pIdx leIdx oneIdx : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsRawForcingPoset (ρ pIdx) (ρ leIdx) (ρ oneIdx)) := by
  have hSubProd : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ leIdx ⊆ ZFSet.prod (ρ pIdx) (ρ pIdx)) :=
    (PureDelta0.ball leIdx (PureDelta0.bex_pair 0
      ((PureDelta0.mem 1 (pIdx + 3)).and (PureDelta0.mem 0 (pIdx + 3))))).of_iff fun ρ => by
      constructor
      · intro h pr hpr
        obtain ⟨a, b, rfl, ha, hb⟩ := h pr hpr; exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
      · intro h pr hpr
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (h hpr); exact ⟨a, b, rfl, ha, hb⟩
  have hRefl := PureDelta0.ball pIdx (PureDelta0.pair_mem 0 0 (leIdx + 1))
  have hTrans := PureDelta0.ball pIdx (PureDelta0.ball (pIdx + 1) (PureDelta0.ball (pIdx + 2)
    ((PureDelta0.pair_mem 2 1 (leIdx + 3)).imp
      ((PureDelta0.pair_mem 1 0 (leIdx + 3)).imp (PureDelta0.pair_mem 2 0 (leIdx + 3))))))
  have hOne := PureDelta0.ball pIdx (PureDelta0.pair_mem 0 (oneIdx + 1) (leIdx + 1))
  exact ((PureDelta0.mem oneIdx pIdx).and (hSubProd.and (hRefl.and (hTrans.and hOne)))).of_iff
    fun _ => Iff.rfl

/-- Convert raw forcing poset data `(P, le, one)` in `M` to a `ForcingPoset M`. -/
def mkForcingPosetOfRaw {P le one : ZFSet.{u}} (hPM : P ∈ M) (hLeM : le ∈ M) (hOneM : one ∈ M)
    (hRaw : IsRawForcingPoset P le one) : ForcingPoset M where
  P := P
  le := le
  one := one
  P_mem := hPM
  le_mem := hLeM
  one_mem := hOneM
  one_mem_P := hRaw.1
  le_subset := hRaw.2.1
  le_refl := hRaw.2.2.1
  le_trans := fun p q r hpq hqr =>
    let ⟨hp, hq⟩ := ZFSet.pair_mem_prod.mp (hRaw.2.1 hpq)
    let ⟨_, hr⟩ := ZFSet.pair_mem_prod.mp (hRaw.2.1 hqr)
    hRaw.2.2.2.1 p hp q hq r hr hpq hqr
  le_one := hRaw.2.2.2.2

/-- Universe-independent first-order formula expressing `IsRawForcingPoset v_P v_le v_one`. -/
def ZFFormula.isRawForcingPosetF (iP ile ione : ℕ) : ZFFormula :=
  .and (.mem ione iP)
    (.and (ball ile (bex (iP + 1) (bex (iP + 2) (isPair 1 0 2))))
      (.and (ball iP (pairMemF 0 0 (ile + 1)))
        (.and (ball iP (ball (iP + 1) (ball (iP + 2)
            ((pairMemF 2 1 (ile + 3)).imp
              ((pairMemF 1 0 (ile + 3)).imp (pairMemF 2 0 (ile + 3)))))))
          (ball iP (pairMemF 0 (ione + 1) (ile + 1))))))

theorem realize_isRawForcingPosetF {iP ile ione : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ iP ∈ M) (hLeM : ρ ile ∈ M) (_hOneM : ρ ione ∈ M) :
    Realize M (isRawForcingPosetF iP ile ione) ρ ↔
      IsRawForcingPoset (ρ iP) (ρ ile) (ρ ione) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isRawForcingPosetF, realize_and, realize_and, realize_and, realize_and, realize_mem,
    realize_ball_of_transitive hT hLeM, realize_ball_of_transitive hT hPM,
    realize_ball_of_transitive hT hPM, realize_ball_of_transitive hT hPM]
  unfold IsRawForcingPoset
  refine and_congr Iff.rfl (and_congr ?_ (and_congr ?_ (and_congr ?_ ?_)))
  · refine forall_congr' fun pr => imp_congr_right fun hpr => ?_
    rw [realize_bex_of_transitive hT (by simpa using hPM)]
    constructor
    · rintro ⟨a, ha, h2⟩
      rw [realize_bex_of_transitive hT (by simpa using hPM)] at h2
      obtain ⟨b, hb, hp⟩ := h2
      rw [realize_isPair hT (by simpa using hT hLeM hpr)] at hp
      simp only [envCons_zero, envCons_succ] at hp
      exact hp ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    · intro hprod
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hprod
      refine ⟨a, ha, ?_⟩
      rw [realize_bex_of_transitive hT (by simpa using hPM)]
      refine ⟨b, hb, ?_⟩
      rw [realize_isPair hT (by simpa using hT hLeM hpr)]
      rfl
  · refine forall_congr' fun p => imp_congr_right fun _ => ?_
    rw [realize_pairMemF (by simpa using hLeM)]; rfl
  · refine forall_congr' fun p => imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa using hPM)]
    refine forall_congr' fun q => imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa using hPM)]
    refine forall_congr' fun r => imp_congr_right fun _ => ?_
    rw [realize_imp, realize_imp, realize_pairMemF (by simpa using hLeM),
      realize_pairMemF (by simpa using hLeM), realize_pairMemF (by simpa using hLeM)]
    rfl
  · refine forall_congr' fun p => imp_congr_right fun _ => ?_
    rw [realize_pairMemF (by simpa using hLeM)]; rfl

/-- Universe-independent first-order formula expressing `v_FS = finSeqs v_A`
(assuming `ρ iw = ZFSet.omega`). -/
def ZFFormula.isFinSeqsF (iw iA iFS : ℕ) : ZFFormula :=
  all ((ZFFormula.mem 0 (iFS + 1)).iff (bex (iw + 1) (isFunc 0 (iA + 2) 1)))

theorem realize_isFinSeqsF {iw iA iFS : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ iw = ZFSet.omega.{u}) (hAM : ρ iA ∈ M) (hFSM : ρ iFS ∈ M) :
    Realize M (isFinSeqsF iw iA iFS) ρ ↔ ρ iFS = finSeqs (ρ iA) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ iw ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [isFinSeqsF, realize_all]
  constructor
  · intro h
    ext s; rw [mem_finSeqs]
    constructor
    · intro hs
      have h1 := h s (hT hFSM hs)
      rw [realize_iff, realize_mem] at h1
      have h2 := h1.mp hs
      rw [realize_bex_of_transitive hT (by simpa using hwM)] at h2
      obtain ⟨m, hm, hmF⟩ := h2
      rw [realize_isFunc hT (by simpa using hT hwM hm) (by simpa using hAM)
        (by simpa using hT hFSM hs)] at hmF
      exact ⟨m, hw ▸ hm, hmF⟩
    · rintro ⟨m, hmW, hsF⟩
      have hsM : s ∈ M := hT (finSeqs_mem_of_mem hAM) (mem_finSeqs.mpr ⟨m, hmW, hsF⟩)
      have h1 := h s hsM
      rw [realize_iff, realize_mem] at h1
      refine h1.mpr ?_
      rw [realize_bex_of_transitive hT (by simpa using hwM)]
      refine ⟨m, by simpa [hw] using hmW, ?_⟩
      rw [realize_isFunc hT (by simpa using hT hwM (by simpa [hw] using hmW)) (by simpa using hAM)
        (by simpa using hsM)]
      exact hsF
  · intro hEq s hsM
    rw [realize_iff, realize_mem, realize_bex_of_transitive hT (by simpa using hwM)]
    simp only [envCons_zero, envCons_succ, hEq, mem_finSeqs, hw]
    refine exists_congr fun m => and_congr_right fun hm => ?_
    rw [realize_isFunc hT (by simpa using hT TransitiveModel.omega_mem hm) (by simpa using hAM)
      (by simpa using hsM)]
    rfl

/-- Universe-independent first-order formula expressing `v_u = v_a ∪ v_b`. -/
def ZFFormula.isUnionF (ia ib iu : ℕ) : ZFFormula :=
  .and (ball iu (.or (.mem 0 (ia + 1)) (.mem 0 (ib + 1))))
    (.and (subset ia iu) (subset ib iu))

theorem realize_isUnionF {ia ib iu : ℕ} {ρ : ℕ → ZFSet.{u}}
    (haM : ρ ia ∈ M) (hbM : ρ ib ∈ M) (huM : ρ iu ∈ M) :
    Realize M (isUnionF ia ib iu) ρ ↔ ρ iu = ρ ia ∪ ρ ib := by
  have hT := TransitiveModel.trans (M := M)
  rw [isUnionF, realize_and, realize_and, realize_ball_of_transitive hT huM,
    realize_subset hT haM, realize_subset hT hbM]
  constructor
  · rintro ⟨h1, h2, h3⟩; ext z; rw [ZFSet.mem_union]
    exact ⟨fun hz => by have := h1 z hz; rwa [realize_or, realize_mem, realize_mem] at this,
      fun h => h.elim (fun h => h2 h) (fun h => h3 h)⟩
  · intro hEq; rw [hEq]
    exact ⟨fun z hz => by
        rw [realize_or, realize_mem, realize_mem]; exact ZFSet.mem_union.mp hz,
      fun _ h => ZFSet.mem_union.mpr (Or.inl h), fun _ h => ZFSet.mem_union.mpr (Or.inr h)⟩

/-- Universe-independent first-order formula expressing `IsNGenericIn M (P, le) N q`. -/
def ZFFormula.isNGenericF (iP ile iN iq : ℕ) : ZFFormula :=
  .and (.mem iq iP)
    (ball iN
      ((ZFFormula.and (subset 0 (iP + 1))
          (ball (iP + 1) (bex 1 (pairMemF 0 1 (ile + 3))))).imp
        (ball (iP + 1)
          ((pairMemF 0 (iq + 2) (ile + 2)).imp
            (bex 1 (ZFFormula.and (.mem 0 (iN + 3))
              (bex (iP + 3) (ZFFormula.and (pairMemF 0 2 (ile + 4))
                (pairMemF 0 1 (ile + 4))))))))))

theorem realize_isNGenericF_iff (poset : ForcingPoset M) {iP ile iN iq : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hP : ρ iP = poset.P) (hLe : ρ ile = poset.le) (hNM : ρ iN ∈ M) :
    Realize M (isNGenericF iP ile iN iq) ρ ↔ IsNGenericIn M poset (ρ iN) (ρ iq) := by
  have hT := TransitiveModel.trans (M := M)
  have hPM : ρ iP ∈ M := hP ▸ poset.P_mem
  have hLeM : ρ ile ∈ M := hLe ▸ poset.le_mem
  rw [isNGenericF, realize_and, realize_mem, realize_ball_of_transitive hT hNM]
  unfold IsNGenericIn IsPredenseBelow
  rw [hP]
  refine and_congr Iff.rfl (forall_congr' fun D => imp_congr_right fun hDN => ?_)
  have hDM := hT hNM hDN
  rw [realize_imp, realize_and, realize_subset hT hDM,
    realize_ball_of_transitive hT (by simpa using hPM),
    realize_ball_of_transitive hT (by simpa using hPM)]
  simp only [envCons_zero, envCons_succ, hP]
  have hDenseIff : (∀ u ∈ poset.P, Realize M (bex 1 (pairMemF 0 1 (ile + 3)))
      (envCons u (envCons D ρ))) ↔ poset.IsDense D := by
    refine forall_congr' fun u => imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT (by simpa using hDM)]
    refine exists_congr fun d => and_congr_right fun _ => ?_
    rw [realize_pairMemF (by simpa using hLeM)]
    simp only [envCons_zero, envCons_succ, hLe]; rfl
  rw [hDenseIff]
  refine ⟨fun h hDSub hDDense r hrq => ?_, fun h ⟨hDSub, hDDense⟩ r _ => ?_⟩
  · have h1 := h ⟨hDSub, hDDense⟩ r hrq.mem_left
    rw [realize_imp, realize_pairMemF (by simpa using hLeM)] at h1
    simp only [envCons_zero, envCons_succ, hLe] at h1
    have h2 := h1 hrq
    rw [realize_bex_of_transitive hT (by simpa using hDM)] at h2
    obtain ⟨a, haD, haN, hw⟩ := h2
    rw [realize_bex_of_transitive hT (by simpa using hPM)] at hw
    obtain ⟨w, hwP, hw1, hw2⟩ := hw
    rw [realize_pairMemF (by simpa using hLeM)] at hw1 hw2
    simp only [envCons_zero, envCons_succ, hP, hLe] at hwP hw1 hw2
    exact ⟨a, ZFSet.mem_inter.mpr ⟨haD, haN⟩, w, hwP, hw1, hw2⟩
  · rw [realize_imp, realize_pairMemF (by simpa using hLeM)]
    simp only [envCons_zero, envCons_succ, hLe]
    intro hrq'
    obtain ⟨a, haDN, w, hwP, hwr, hwa⟩ := h hDSub hDDense r hrq'
    obtain ⟨haD, haN⟩ := ZFSet.mem_inter.mp haDN
    rw [realize_bex_of_transitive hT (by simpa using hDM)]
    refine ⟨a, haD, haN, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa using hPM)]
    refine ⟨w, by simpa [hP] using hwP, ?_, ?_⟩
    · rw [realize_pairMemF (by simpa using hLeM)]; simpa [hLe, ForcingPoset.Le] using hwr
    · rw [realize_pairMemF (by simpa using hLeM)]; simpa [hLe, ForcingPoset.Le] using hwa

/-- Universe-independent first-order formula expressing `IsClubProperWitness` in
`(w, P, le, μ, FSμ, g)`. -/
def ZFFormula.isClubProperWitnessF (iw iP ile iμ iFS ig : ℕ) : ZFFormula :=
  .and (isFunctionF ig)
    (.and (isDomF ig iFS)
      (.and (ball iFS (all ((pairMemF 1 0 (ig + 2)).imp
          (ZFFormula.and (subset 0 (iμ + 2)) (hasInjectionF 0 (iw + 2))))))
        (all ((ZFFormula.and (subset 0 (iμ + 1)) (hasInjectionF 0 (iw + 1))).imp
          ((ball (iFS + 1)
              ((bex (iw + 2) (isFunc 0 2 1)).imp
                (all ((pairMemF 1 0 (ig + 3)).imp (subset 0 2))))).imp
            (ball (iP + 1) ((ZFFormula.mem 0 1).imp
              (bex (iP + 2) (ZFFormula.and (pairMemF 0 1 (ile + 3))
                (isNGenericF (iP + 3) (ile + 3) 2 0))))))))))

theorem realize_isClubProperWitnessF (poset : ForcingPoset M)
    {iw iP ile iμ iFS ig : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ iw = ZFSet.omega.{u}) (hP : ρ iP = poset.P) (hLe : ρ ile = poset.le)
    (hμ : ρ iμ = poset.P ∪ TransitiveModel.powersetIn M poset.P)
    (hFS : ρ iFS = finSeqs (poset.P ∪ TransitiveModel.powersetIn M poset.P))
    (hgM : ρ ig ∈ M) :
    Realize M (isClubProperWitnessF iw iP ile iμ iFS ig) ρ ↔
      IsClubProperWitness M poset (ρ ig) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ iw ∈ M := hw ▸ TransitiveModel.omega_mem
  have hPM : ρ iP ∈ M := hP ▸ poset.P_mem
  have hLeM : ρ ile ∈ M := hLe ▸ poset.le_mem
  have hμM : ρ iμ ∈ M :=
    hμ ▸ TransitiveModel.union_mem poset.P_mem (TransitiveModel.powersetIn_mem poset.P_mem)
  have hFSM : ρ iFS ∈ M := hFS ▸ finSeqs_mem_of_mem (hμ ▸ hμM)
  rw [isClubProperWitnessF, realize_and, realize_and, realize_and,
    realize_isFunctionF hgM, realize_isDomF hgM hFSM,
    realize_ball_of_transitive hT hFSM, realize_all]
  unfold IsClubProperWitness
  rw [hFS]
  refine and_congr_right fun hgFn => ?_
  rw [eq_comm]
  refine and_congr_right fun hgDom => ?_
  refine and_congr ?_ ?_
  · refine forall_congr' fun s => imp_congr_right fun hs => ?_
    have hsM := hT hFSM (hFS.symm ▸ hs)
    rw [realize_all]
    constructor
    · intro h
      have hpa := pair_apply_mem hgFn (hgDom.symm ▸ hs)
      have hyM : apply (ρ ig) s ∈ M := apply_mem hgM hsM
      have h1 := h (apply (ρ ig) s) hyM
      rw [realize_imp, realize_pairMemF (by simpa using hgM), realize_and,
        realize_subset hT hyM, realize_hasInjectionF hT hyM (by simpa using hwM)] at h1
      simp only [envCons_zero, envCons_succ, hμ, hw] at h1
      exact h1 hpa
    · intro ⟨hSub, hCnt⟩ y hyM
      rw [realize_imp, realize_pairMemF (by simpa using hgM), realize_and,
        realize_subset hT hyM, realize_hasInjectionF hT hyM (by simpa using hwM)]
      simp only [envCons_zero, envCons_succ, hμ, hw]
      intro hsy
      have hyEq : y = apply (ρ ig) s := (apply_eq_of_mem hgFn hsy).symm
      exact hyEq ▸ ⟨hSub, hCnt⟩
  · refine forall_congr' fun X => imp_congr_right fun hXM => ?_
    rw [realize_imp, realize_and, realize_subset hT hXM,
      realize_hasInjectionF hT hXM (by simpa using hwM),
      realize_imp, realize_ball_of_transitive hT (by simpa using hFSM),
      realize_ball_of_transitive hT (by simpa using hPM), and_imp]
    simp only [envCons_zero, envCons_succ, hμ, hw, hFS, hP]
    refine imp_congr_right fun hXSub => imp_congr_right fun _ => ?_
    have hClIff : (∀ s ∈ finSeqs (poset.P ∪ TransitiveModel.powersetIn M poset.P),
        Realize M
          ((bex (iw + 2) (isFunc 0 2 1)).imp
            (all ((pairMemF 1 0 (ig + 3)).imp (subset 0 2))))
          (envCons s (envCons X ρ))) ↔
        ∀ s ∈ finSeqs X, apply (ρ ig) s ⊆ X := by
      constructor
      · intro h s hsX
        have hsFS : s ∈ finSeqs (poset.P ∪ TransitiveModel.powersetIn M poset.P) := by
          obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hsX
          exact mem_finSeqs.mpr ⟨m, hmW, ⟨fun pr hpr =>
            let ⟨j, hj, y, hy, hE⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
            hE ▸ ZFSet.pair_mem_prod.mpr ⟨hj, hXSub hy⟩, hsF.2⟩⟩
        have hsM := hT hFSM (hFS.symm ▸ hsFS)
        have h1 := h s hsFS
        rw [realize_imp, realize_bex_of_transitive hT (by simpa using hwM), realize_all] at h1
        have hPrem :
            ∃ m ∈ ρ iw, Realize M (isFunc 0 2 1) (envCons m (envCons s (envCons X ρ))) := by
          obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hsX
          refine ⟨m, hw.symm ▸ hmW, ?_⟩
          rw [realize_isFunc hT (hT hwM (hw.symm ▸ hmW)) hXM hsM]
          exact hsF
        have h2 := h1 hPrem (apply (ρ ig) s) (apply_mem hgM hsM)
        rw [realize_imp, realize_pairMemF (by simpa using hgM),
          realize_subset hT (apply_mem hgM hsM)] at h2
        exact h2 (pair_apply_mem hgFn (hgDom.symm ▸ hsFS))
      · intro h s hsFS
        have hsM := hT hFSM (hFS.symm ▸ hsFS)
        rw [realize_imp, realize_bex_of_transitive hT (by simpa using hwM), realize_all]
        rintro ⟨m, hm, hmF⟩ y hyM
        rw [realize_isFunc hT (hT hwM hm) hXM hsM] at hmF
        have hsX : s ∈ finSeqs X := mem_finSeqs.mpr ⟨m, hw ▸ hm, hmF⟩
        rw [realize_imp, realize_pairMemF (by simpa using hgM), realize_subset hT hyM]
        intro hsy
        have hyEq : y = apply (ρ ig) s := (apply_eq_of_mem hgFn hsy).symm
        exact hyEq ▸ h s hsX
    rw [hClIff]
    refine imp_congr_right fun _ => forall_congr' fun p => imp_congr_right fun hpP => ?_
    rw [realize_imp, realize_mem, realize_bex_of_transitive hT (by simpa using hPM)]
    simp only [envCons_zero, envCons_succ, hP]
    refine imp_congr_right fun _ => exists_congr fun q => and_congr_right fun _ => ?_
    rw [realize_and, realize_pairMemF (by simpa using hLeM),
      realize_isNGenericF_iff poset (by simpa using hP) (by simpa using hLe) (by simpa using hXM)]
    simp only [envCons_zero, envCons_succ, hLe]; rfl

/-- Universe-independent first-order formula expressing: "`(v_iP, v_ile, v_ione)` is a proper
forcing poset" (for arbitrary universe `u`!). -/
def ZFFormula.isProperPosetF (iP ile ione : ℕ) : ZFFormula :=
  .and (isRawForcingPosetF iP ile ione)
    (.ex (.and (isOmega 0)
      (.ex (.and (isPowersetF (iP + 2) 0)
        (.ex (.and (isUnionF (iP + 3) 1 0)
          (.ex (.and (isFinSeqsF 3 1 0)
            (.ex (isClubProperWitnessF 4 (iP + 5) (ile + 5) 2 1 0))))))))))

theorem realize_isProperPosetF {iP ile ione : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ iP ∈ M) (hLeM : ρ ile ∈ M) (hOneM : ρ ione ∈ M) :
    Realize M (isProperPosetF iP ile ione) ρ ↔
      ∃ hRaw : IsRawForcingPoset (ρ iP) (ρ ile) (ρ ione),
        IsProperIn M (mkForcingPosetOfRaw hPM hLeM hOneM hRaw) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isProperPosetF, realize_and, realize_isRawForcingPosetF hPM hLeM hOneM]
  constructor
  · rintro ⟨hRaw, hEx⟩
    refine ⟨hRaw,
      (isProperIn_iff_exists_clubProperWitness (mkForcingPosetOfRaw hPM hLeM hOneM hRaw)).mpr ?_⟩
    rw [realize_ex] at hEx
    obtain ⟨w, hwM, hwOm, hEx⟩ := hEx
    have hwEq : w = ZFSet.omega.{u} := (realize_isOmega_iff hT hwM).mp hwOm
    subst hwEq
    rw [realize_ex] at hEx
    obtain ⟨powP, hpowM, hpowEq, hEx⟩ := hEx
    rw [realize_isPowersetF (by simpa using hPM) hpowM] at hpowEq
    simp only [envCons_zero, envCons_succ] at hpowEq; subst hpowEq
    rw [realize_ex] at hEx
    obtain ⟨μ, hμM, hμEq, hEx⟩ := hEx
    rw [realize_isUnionF (by simpa using hPM) (by simpa using hpowM) hμM] at hμEq
    simp only [envCons_zero, envCons_succ] at hμEq; subst hμEq
    rw [realize_ex] at hEx
    obtain ⟨FSμ, hFSM, hFSEq, hEx⟩ := hEx
    rw [realize_isFinSeqsF (by simp) (by simpa using hμM) hFSM] at hFSEq
    simp only [envCons_zero, envCons_succ] at hFSEq; subst hFSEq
    rw [realize_ex] at hEx
    obtain ⟨g, hgM, hgWit⟩ := hEx
    rw [realize_isClubProperWitnessF (mkForcingPosetOfRaw hPM hLeM hOneM hRaw)
      (by simp) (by simp [mkForcingPosetOfRaw]) (by simp [mkForcingPosetOfRaw])
      (by simp [mkForcingPosetOfRaw]) (by simp [mkForcingPosetOfRaw]) hgM] at hgWit
    exact ⟨g, hgM, hgWit⟩
  · rintro ⟨hRaw, hProp⟩
    obtain ⟨g, hgM, hgWit⟩ :=
      (isProperIn_iff_exists_clubProperWitness (mkForcingPosetOfRaw hPM hLeM hOneM hRaw)).mp hProp
    have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    have hPowM := TransitiveModel.powersetIn_mem (M := M) hPM
    have hμM := TransitiveModel.union_mem hPM hPowM
    have hFSM := finSeqs_mem_of_mem hμM
    refine ⟨hRaw, ?_⟩
    rw [realize_ex]; refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl, ?_⟩
    rw [realize_ex]; refine ⟨TransitiveModel.powersetIn M (ρ iP), hPowM,
      (realize_isPowersetF (by simpa using hPM) hPowM).mpr rfl, ?_⟩
    rw [realize_ex]; refine ⟨ρ iP ∪ TransitiveModel.powersetIn M (ρ iP), hμM,
      (realize_isUnionF (by simpa using hPM) (by simpa using hPowM) hμM).mpr rfl, ?_⟩
    rw [realize_ex]; refine ⟨finSeqs (ρ iP ∪ TransitiveModel.powersetIn M (ρ iP)), hFSM,
      (realize_isFinSeqsF (by simp) (by simpa using hμM) hFSM).mpr rfl, ?_⟩
    rw [realize_ex]; refine ⟨g, hgM, ?_⟩
    exact (realize_isClubProperWitnessF (mkForcingPosetOfRaw hPM hLeM hOneM hRaw)
      (by simp) (by simp [mkForcingPosetOfRaw]) (by simp [mkForcingPosetOfRaw])
      (by simp [mkForcingPosetOfRaw]) (by simp [mkForcingPosetOfRaw]) hgM).mpr hgWit

/-- Closed first-order sentence expressing `PFAIn M`. -/
def pfaSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (all (all (all ((isProperPosetF 2 1 0).imp
        (all ((ZFFormula.and (hasInjectionF 0 4)
            (ball 0 (ball 4 (bex 1 (pairMemF 0 1 5))))).imp
          (.ex (ZFFormula.and (subset 0 4)
            (ZFFormula.and (.mem 2 0)
              (ZFFormula.and (ball 0 (ball 5 ((pairMemF 1 0 5).imp (.mem 0 2))))
                (ZFFormula.and
                  (ball 0 (ball 1 (bex 2 (ZFFormula.and (pairMemF 0 2 6) (pairMemF 0 1 6)))))
                  (ball 1 (bex 1 (.mem 0 1)))))))))))))))))

theorem isSentence_pfaSentence : pfaSentence.IsSentence := rfl

theorem satisfies_pfaSentence : Satisfies M pfaSentence ↔ PFAIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  unfold Satisfies pfaSentence
  rw [realize_ex]
  constructor
  · rintro ⟨w, hwM, hwOm, w1, hw1M, hw1Eq, hAll⟩
    have hwEq : w = ZFSet.omega.{u} := (realize_isOmega_iff hT hwM).mp hwOm
    subst hwEq
    rw [realize_isCardSuccF (by simpa using hW) hw1M] at hw1Eq
    simp only [envCons_zero, envCons_succ] at hw1Eq
    have hw1 : w1 = aleph1In M := hw1Eq
    subst hw1
    rw [realize_all] at hAll
    intro poset hProp 𝒟 h𝒟M h𝒟Inj h𝒟Dense
    have h1 := hAll poset.P poset.P_mem
    rw [realize_all] at h1
    have h1' := h1 poset.le poset.le_mem
    rw [realize_all] at h1'
    have h1'' := h1' poset.one poset.one_mem
    rw [realize_imp, realize_isProperPosetF (by simpa using poset.P_mem)
      (by simpa using poset.le_mem) (by simpa using poset.one_mem)] at h1''
    have hRaw : IsRawForcingPoset poset.P poset.le poset.one :=
      ⟨poset.one_mem_P, poset.le_subset, poset.le_refl,
       fun _ _ _ _ _ _ h1 h2 => poset.le_trans h1 h2, poset.le_one⟩
    have h2 := h1'' ⟨hRaw, hProp⟩
    rw [realize_all] at h2
    have h2' := h2 𝒟 h𝒟M
    rw [realize_imp, realize_and, realize_hasInjectionF hT h𝒟M (by simpa using h1M),
      realize_ball_of_transitive hT h𝒟M] at h2'
    have hDReal : ∀ D ∈ 𝒟,
        Realize M (ball 4 (bex 1 (pairMemF 0 1 5)))
          (envCons D (envCons 𝒟 (envCons poset.one (envCons poset.le (envCons poset.P
            (envCons (aleph1In M) (envCons ZFSet.omega fun _ => ∅))))))) := fun D hD => by
      rw [realize_ball_of_transitive hT (by simpa using poset.P_mem)]
      intro u huP
      rw [realize_bex_of_transitive hT (by simpa using hT h𝒟M hD)]
      obtain ⟨d, hdD, hdu⟩ := h𝒟Dense D hD u huP
      refine ⟨d, hdD, ?_⟩
      rw [realize_pairMemF (by simpa using poset.le_mem)]
      exact hdu
    obtain ⟨H, hHM, hHSub, hOneH, hUp, hDir, hMeet⟩ := h2' ⟨h𝒟Inj, hDReal⟩
    rw [realize_subset hT hHM] at hHSub
    rw [realize_ball_of_transitive hT hHM] at hUp hDir
    rw [realize_ball_of_transitive hT (by simpa using h𝒟M)] at hMeet
    refine ⟨H, hHM, hHSub, hOneH, fun p hpH q hqP hpq => ?_, fun p hpH q hqH => ?_, fun D hD𝒟 => ?_⟩
    · have hUp' := hUp p hpH
      rw [realize_ball_of_transitive hT (by simpa using poset.P_mem)] at hUp'
      have hUp'' := hUp' q hqP
      rw [realize_imp, realize_pairMemF (by simpa using poset.le_mem)] at hUp''
      exact hUp'' hpq
    · have hDir' := hDir p hpH
      rw [realize_ball_of_transitive hT (by simpa using hHM)] at hDir'
      have hDir'' := hDir' q hqH
      rw [realize_bex_of_transitive hT (by simpa using hHM)] at hDir''
      obtain ⟨r, hrH, hr1, hr2⟩ := hDir''
      rw [realize_pairMemF (by simpa using poset.le_mem)] at hr1 hr2
      exact ⟨r, hrH, hr1, hr2⟩
    · have hMeet' := hMeet D hD𝒟
      rw [realize_bex_of_transitive hT (by simpa using hHM)] at hMeet'
      exact hMeet'
  · intro hPFA
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      aleph1In M, h1M, (realize_isCardSuccF (by simpa using hW) h1M).mpr rfl, ?_⟩
    rw [realize_all]; intro P hPM
    rw [realize_all]; intro le hLeM
    rw [realize_all]; intro one hOneM
    rw [realize_imp, realize_isProperPosetF (by simpa using hPM)
      (by simpa using hLeM) (by simpa using hOneM)]
    rintro ⟨hRaw, hProp⟩
    rw [realize_all]; intro 𝒟 h𝒟M
    rw [realize_imp, realize_and, realize_hasInjectionF hT h𝒟M (by simpa using h1M),
      realize_ball_of_transitive hT h𝒟M]
    rintro ⟨h𝒟Inj, hDReal⟩
    let poset := mkForcingPosetOfRaw hPM hLeM hOneM hRaw
    have h𝒟Dense : ∀ D ∈ 𝒟, poset.IsDense D := fun D hD u huP => by
      have h1 := hDReal D hD
      rw [realize_ball_of_transitive hT (by simpa using hPM)] at h1
      have h2 := h1 u huP
      rw [realize_bex_of_transitive hT (by simpa using hT h𝒟M hD)] at h2
      obtain ⟨d, hdD, hdu⟩ := h2
      rw [realize_pairMemF (by simpa using hLeM)] at hdu
      exact ⟨d, hdD, hdu⟩
    obtain ⟨H, hHM, hHSub, hOneH, hUp, hDir, hMeet⟩ := hPFA poset hProp 𝒟 h𝒟M h𝒟Inj h𝒟Dense
    refine ⟨H, hHM, (realize_subset hT hHM).mpr hHSub, hOneH, ?_, ?_, ?_⟩
    · rw [realize_ball_of_transitive hT hHM]
      intro p hpH
      rw [realize_ball_of_transitive hT (by simpa using hPM)]
      intro q hqP
      rw [realize_imp, realize_pairMemF (by simpa using hLeM)]
      exact fun hpq => hUp p hpH q hqP hpq
    · rw [realize_ball_of_transitive hT hHM]
      intro p hpH
      rw [realize_ball_of_transitive hT (by simpa using hHM)]
      intro q hqH
      rw [realize_bex_of_transitive hT (by simpa using hHM)]
      obtain ⟨r, hrH, hr1, hr2⟩ := hDir p hpH q hqH
      refine ⟨r, hrH, ?_, ?_⟩
      · rw [realize_pairMemF (by simpa using hLeM)]; exact hr1
      · rw [realize_pairMemF (by simpa using hLeM)]; exact hr2
    · rw [realize_ball_of_transitive hT (by simpa using h𝒟M)]
      intro D hD𝒟
      rw [realize_bex_of_transitive hT (by simpa using hHM)]
      exact hMeet D hD𝒟

/-! ### Universe-Independent First-Order Forcing Relation `ZFFormula.forcesF` -/

/-- First-order formula expressing `IsName (ρ iP) (ρ iτ)`. -/
def ZFFormula.isNameF (iP iτ : ℕ) : ZFFormula :=
  ex (ZFFormula.and (ZFFormula.mem (iτ + 1) 0)
    (ball 0 (ball 0 (bex 2 (bex (iP + 4) (isPair 1 0 2))))))

theorem realize_isNameF {M : Set ZFSet.{u}} [TransitiveModel M]
    {iP iτ : ℕ} {ρ : ℕ → ZFSet.{u}} (hPM : ρ iP ∈ M) (hτM : ρ iτ ∈ M) :
    Realize M (ZFFormula.isNameF iP iτ) ρ ↔ IsName (ρ iP) (ρ iτ) := by
  have hT := TransitiveModel.trans (M := M)
  unfold ZFFormula.isNameF
  rw [realize_ex]
  constructor
  · rintro ⟨T, hTM, hτT, hCl⟩
    have hAll : ∀ x ∈ T, IsName (ρ iP) x := by
      intro x hxT
      induction hr : x.rank using WellFoundedLT.induction generalizing x with
      | ind α ih =>
        rw [isName_iff]
        intro z hzx
        have hxM := hT hTM hxT
        have hzM := hT hxM hzx
        rw [realize_ball_of_transitive hT hTM] at hCl
        have h1 := hCl x hxT
        rw [realize_ball_of_transitive hT hxM] at h1
        have h2 := h1 z hzx
        rw [realize_bex_of_transitive hT (by simpa using hTM)] at h2
        obtain ⟨σ, hσT, h3⟩ := h2
        rw [realize_bex_of_transitive hT (by simpa using hPM)] at h3
        obtain ⟨p, hpP, hEq⟩ := h3
        rw [realize_isPair hT (by simpa using hzM)] at hEq
        simp only [envCons_zero, envCons_succ] at hEq
        refine ⟨σ, p, hEq, hpP, ih σ.rank ?_ σ hσT rfl⟩
        rw [← hr]
        exact (ZFSet.rank_lt_of_mem (ZFSet.mem_singleton.mpr rfl)).trans
          ((ZFSet.rank_lt_of_mem (ZFSet.mem_pair.mpr (Or.inl rfl))).trans
            (ZFSet.rank_lt_of_mem (hEq ▸ hzx)))
    exact hAll (ρ iτ) hτT
  · intro hName
    have hTcM : tc {ρ iτ} ∈ M := tc_mem (TransitiveModel.singleton_mem hτM)
    let T := ZFSet.sep (fun x => IsName (ρ iP) x) (tc {ρ iτ})
    have hTM : T ∈ M := TransitiveModel.sep_mem_of_definable (definable1_isName hPM) hTcM
    refine ⟨T, hTM, ZFSet.mem_sep.mpr ⟨subset_tc _ (ZFSet.mem_singleton.mpr rfl), hName⟩, ?_⟩
    rw [realize_ball_of_transitive hT hTM]
    intro x hxT
    have hxM := hT hTM hxT
    obtain ⟨hxTc, hxName⟩ := ZFSet.mem_sep.mp hxT
    rw [realize_ball_of_transitive hT hxM]
    intro z hzx
    have hzM := hT hxM hzx
    obtain ⟨σ, p, rfl, hpP, hσName⟩ := (isName_iff.mp hxName) z hzx
    have hσTc : σ ∈ tc {ρ iτ} :=
      (isTransitive_tc {ρ iτ}).mem_trans (ZFSet.mem_singleton.mpr rfl)
        ((isTransitive_tc {ρ iτ}).mem_trans (ZFSet.mem_pair.mpr (Or.inl rfl))
          ((isTransitive_tc {ρ iτ}).mem_trans hzx hxTc))
    have hσT : σ ∈ T := ZFSet.mem_sep.mpr ⟨hσTc, hσName⟩
    rw [realize_bex_of_transitive hT (by simpa using hTM)]
    refine ⟨σ, hσT, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa using hPM)]
    refine ⟨p, hpP, ?_⟩
    rw [realize_isPair hT (by simpa using hzM)]
    rfl

/-- One symmetric half of `ForcesEqStep` as a universe-independent `ZFFormula`. -/
def ZFFormula.forcesEqHalfF (iP iLe iF iA iB iDa iDb ip : ℕ) (swap : Bool) : ZFFormula :=
  ball iDa (ball (iP + 1)
    ((pairMemF 1 0 (iA + 2)).imp
      (ball (iP + 2)
        ((pairMemF 0 (ip + 3) (iLe + 3)).imp
          ((pairMemF 0 1 (iLe + 3)).imp
            (bex (iP + 3)
              (ZFFormula.and (pairMemF 0 1 (iLe + 4))
                (bex (iDb + 4) (bex (iP + 5)
                  (ZFFormula.and (pairMemF 1 0 (iB + 6))
                    (ZFFormula.and (pairMemF 2 0 (iLe + 6))
                      (ex (ZFFormula.and (if swap then isPair 2 6 0 else isPair 6 2 0)
                        (ex (ZFFormula.and (pairMemF 1 0 (iF + 8))
                          (ZFFormula.mem 4 0))))))))))))))))

private theorem realize_forcesEqHalfF {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {iP iLe iF iA iB iDa iDb ip : ℕ} {swap : Bool}
    {ρ : ℕ → ZFSet.{u}}
    (hP : ρ iP = poset.P) (hLe : ρ iLe = poset.le) (hFM : ρ iF ∈ M)
    (hAM : ρ iA ∈ M) (hBM : ρ iB ∈ M)
    (hDa : ρ iDa = dom (ρ iA)) (hDb : ρ iDb = dom (ρ iB))
    (hFnF : IsFunction (ρ iF)) (hDomF : ∀ π ∈ dom (ρ iA), ∀ η ∈ dom (ρ iB),
      (if swap then ZFSet.pair η π else ZFSet.pair π η) ∈ dom (ρ iF)) :
    Realize M (ZFFormula.forcesEqHalfF iP iLe iF iA iB iDa iDb ip swap) ρ ↔
      ∀ π ∈ dom (ρ iA), ∀ s ∈ poset.P, ZFSet.pair π s ∈ ρ iA →
        ∀ q ∈ poset.P, poset.Le q (ρ ip) → poset.Le q s →
          ∃ r ∈ poset.P, poset.Le r q ∧ ∃ η ∈ dom (ρ iB), ∃ t ∈ poset.P,
            ZFSet.pair η t ∈ ρ iB ∧ poset.Le r t ∧
            r ∈ apply (ρ iF) (if swap then ZFSet.pair η π else ZFSet.pair π η) := by
  have hT := TransitiveModel.trans (M := M)
  have hDaM : ρ iDa ∈ M := hDa ▸ dom_mem hAM
  have hDbM : ρ iDb ∈ M := hDb ▸ dom_mem hBM
  have hPM : ρ iP ∈ M := hP ▸ poset.P_mem
  have hLeM : ρ iLe ∈ M := hLe ▸ poset.le_mem
  unfold ZFFormula.forcesEqHalfF
  rw [realize_ball_of_transitive hT hDaM]
  refine forall_congr' fun π => by
    rw [hDa]; refine imp_congr_right fun hπ => ?_
    rw [realize_ball_of_transitive hT (by simpa using hPM)]
    refine forall_congr' fun s => by
      simp only [envCons_succ, hP]; refine imp_congr_right fun _ => ?_
      rw [realize_imp, realize_pairMemF (by simpa using hAM)]
      refine imp_congr_right fun _ => ?_
      rw [realize_ball_of_transitive hT (by simpa using hPM)]
      refine forall_congr' fun q => by
        simp only [envCons_succ, hP]; refine imp_congr_right fun _ => ?_
        rw [realize_imp, realize_pairMemF (by simpa using hLeM),
          realize_imp, realize_pairMemF (by simpa using hLeM)]
        simp only [envCons_zero, envCons_succ, hLe]
        refine imp_congr_right fun _ => imp_congr_right fun _ => ?_
        rw [realize_bex_of_transitive hT (by simpa using hPM)]
        refine exists_congr fun r => by
          simp only [envCons_succ, hP]; refine and_congr_right fun _ => ?_
          rw [realize_and, realize_pairMemF (by simpa using hLeM)]
          simp only [envCons_zero, envCons_succ, hLe]
          refine and_congr_right fun _ => ?_
          rw [realize_bex_of_transitive hT (by simpa using hDbM)]
          refine exists_congr fun η => by
            simp only [envCons_succ, hDb]; refine and_congr_right fun hη => ?_
            rw [realize_bex_of_transitive hT (by simpa using hPM)]
            refine exists_congr fun t => by
              simp only [envCons_succ, hP]; refine and_congr_right fun _ => ?_
              rw [realize_and, realize_pairMemF (by simpa using hBM),
                realize_and, realize_pairMemF (by simpa using hLeM), realize_ex]
              simp only [envCons_zero, envCons_succ, hLe]
              refine and_congr_right fun _ => and_congr_right fun _ => ?_
              have hπM : π ∈ M := hT hDaM (hDa.symm ▸ hπ)
              have hηM : η ∈ M := hT hDbM (hDb.symm ▸ hη)
              have hcEqM : (if swap then ZFSet.pair η π else ZFSet.pair π η) ∈ M := by
                cases swap <;> exact TransitiveModel.pair_mem ‹_› ‹_›
              constructor
              · rintro ⟨c, hcM, hcP, w, hwM, hcw, hrw⟩
                have hcEq : c = (if swap then ZFSet.pair η π else ZFSet.pair π η) := by
                  cases swap
                  · exact (realize_isPair hT (by simpa using hcM)).mp hcP
                  · exact (realize_isPair hT (by simpa using hcM)).mp hcP
                rw [realize_pairMemF (by simpa using hFM)] at hcw
                simp only [envCons_zero, envCons_succ, hcEq] at hcw hrw
                rw [← apply_eq_of_mem hFnF hcw] at hrw
                exact hrw
              · intro hrApp
                let c := if swap then ZFSet.pair η π else ZFSet.pair π η
                refine ⟨c, hcEqM, ?_, apply (ρ iF) c, apply_mem hFM hcEqM, ?_, hrApp⟩
                · cases swap
                  · exact (realize_isPair hT (by simpa [c] using hcEqM)).mpr rfl
                  · exact (realize_isPair hT (by simpa [c] using hcEqM)).mpr rfl
                · rw [realize_pairMemF (by simpa using hFM)]
                  exact pair_apply_mem hFnF (hDomF π hπ η hη)

/-- First-order formula expressing `ForcesEqStep`. -/
def ZFFormula.forcesEqStepF (iP iLe iF iA iB iDa iDb ip : ℕ) : ZFFormula :=
  ZFFormula.and (ZFFormula.mem ip iP)
    (ZFFormula.and (forcesEqHalfF iP iLe iF iA iB iDa iDb ip false)
      (forcesEqHalfF iP iLe iF iB iA iDb iDa ip true))

/-- First-order formula expressing `IsForcesEqApprox`. -/
def ZFFormula.isForcesEqApproxF (iP iLe iF : ℕ) : ZFFormula :=
  ZFFormula.and (isFunctionF iF)
    (ex (ZFFormula.and (isDomF (iF + 1) 0)
      (ZFFormula.and (ball 0 (ex (ex (isPair 1 0 2))))
        (all (all ((pairMemF 1 0 2).imp
          (ex (ZFFormula.and (isDomF 2 0)
            (ex (ZFFormula.and (isDomF 2 0)
              (ex (ZFFormula.and (isPair 4 3 0)
                (ex (ZFFormula.and (pairMemF 1 0 (iF + 7))
                  (ZFFormula.and (ball 3 (ball 3 (pairMemF 1 0 8)))
                    (all ((ZFFormula.mem 0 1).iff
                      (forcesEqStepF (iP + 8) (iLe + 8) (iF + 8) 6 5 4 3 0))))))))))))))))))

theorem realize_isForcesEqApproxF {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {iP iLe iF : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hP : ρ iP = poset.P) (hLe : ρ iLe = poset.le) (hFM : ρ iF ∈ M) :
    Realize M (ZFFormula.isForcesEqApproxF iP iLe iF) ρ ↔ IsForcesEqApprox poset (ρ iF) := by
  have hT := TransitiveModel.trans (M := M)
  unfold ZFFormula.isForcesEqApproxF IsForcesEqApprox
  rw [realize_and, realize_isFunctionF hFM, realize_ex]
  refine and_congr_right fun hFnF => ?_
  constructor
  · rintro ⟨dF, hdFM, hdF, hPairs, hAll⟩
    rw [realize_isDomF (by simpa using hFM) hdFM, eq_comm] at hdF
    simp only [envCons_zero, envCons_succ] at hdF
    subst hdF
    refine ⟨fun z hz => ?_, fun a b hab => ?_⟩
    · rw [realize_ball_of_transitive hT hdFM] at hPairs
      obtain ⟨a, _, b, _, hEq⟩ := hPairs z hz
      exact ⟨a, b, (realize_isPair hT (by simpa using hT hdFM hz)).mp hEq⟩
    · have haM : a ∈ M := hT (hT (hT hdFM hab) (ZFSet.mem_pair.mpr (Or.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl)
      have hbM : b ∈ M := hT (hT (hT hdFM hab) (ZFSet.mem_pair.mpr (Or.inr rfl)))
        (ZFSet.mem_pair.mpr (Or.inr rfl))
      rw [realize_all] at hAll
      have h1 := hAll a haM
      rw [realize_all] at h1
      have h2 := h1 b hbM
      rw [realize_imp, realize_pairMemF (by simpa using hdFM)] at h2
      obtain ⟨da, hdaM, hda, db, hdbM, hdb, c, hcM, hc, w, hwM, hcw, hCl, hStep⟩ := h2 hab
      rw [realize_isDomF (by simpa using haM) hdaM, eq_comm] at hda
      rw [realize_isDomF (by simpa using hbM) hdbM, eq_comm] at hdb
      simp only [envCons_zero, envCons_succ] at hda hdb
      rw [realize_isPair hT (by simpa using hcM)] at hc
      rw [realize_pairMemF (by simpa using hFM)] at hcw
      have hwEq : w = apply (ρ iF) (ZFSet.pair a b) := by
        simp only [envCons_zero, envCons_succ] at hc hcw
        subst hc; exact (apply_eq_of_mem hFnF hcw).symm
      have hClosed : ∀ π ∈ dom a, ∀ η ∈ dom b, ZFSet.pair π η ∈ dom (ρ iF) := by
        rw [realize_ball_of_transitive hT (by simpa using hdaM)] at hCl
        intro π hπ η hη
        have hCl1 := hCl π (hda.symm ▸ hπ)
        rw [realize_ball_of_transitive hT (by simpa using hdbM)] at hCl1
        exact (realize_pairMemF (by simpa using hdFM)).mp (hCl1 η (hdb.symm ▸ hη))
      refine ⟨hClosed, fun p => ?_⟩
      by_cases hpM : p ∈ M
      · rw [realize_all] at hStep
        have hpS := hStep p hpM
        rw [realize_iff] at hpS
        have hpS' : p ∈ w ↔ Realize M
            (ZFFormula.forcesEqStepF (iP + 8) (iLe + 8) (iF + 8) 6 5 4 3 0)
            (envCons p (envCons w (envCons c (envCons db (envCons da
              (envCons b (envCons a (envCons (dom (ρ iF)) ρ)))))))) := hpS
        rw [← hwEq, hpS']
        unfold ZFFormula.forcesEqStepF ForcesEqStep
        set ρ' := envCons p (envCons w (envCons c (envCons db (envCons da
          (envCons b (envCons a (envCons (dom (ρ iF)) ρ)))))))
        rw [realize_and, realize_and,
          realize_forcesEqHalfF poset (iP := iP + 8) (iLe := iLe + 8) (iF := iF + 8)
            (iA := 6) (iB := 5) (iDa := 4) (iDb := 3) (ip := 0) (swap := false) (ρ := ρ')
            (by simpa [ρ'] using hP) (by simpa [ρ'] using hLe) (by simpa [ρ'] using hFM)
            (by simpa [ρ'] using haM) (by simpa [ρ'] using hbM) (by simpa [ρ'] using hda.symm)
            (by simpa [ρ'] using hdb.symm) hFnF (fun π hπ η hη => hClosed π hπ η hη),
          realize_forcesEqHalfF poset (iP := iP + 8) (iLe := iLe + 8) (iF := iF + 8)
            (iA := 5) (iB := 6) (iDa := 3) (iDb := 4) (ip := 0) (swap := true) (ρ := ρ')
            (by simpa [ρ'] using hP) (by simpa [ρ'] using hLe) (by simpa [ρ'] using hFM)
            (by simpa [ρ'] using hbM) (by simpa [ρ'] using haM) (by simpa [ρ'] using hdb.symm)
            (by simpa [ρ'] using hda.symm) hFnF (fun η hη π hπ => hClosed π hπ η hη)]
        simp [ρ', hP]
      · exact ⟨fun h => (hpM (hT hwM (hwEq ▸ h))).elim,
          fun h => (hpM (hT poset.P_mem h.1)).elim⟩
  · rintro ⟨hPairs, hDom⟩
    have hdFM : dom (ρ iF) ∈ M := dom_mem hFM
    refine ⟨dom (ρ iF), hdFM, (realize_isDomF (by simpa using hFM) hdFM).mpr rfl, ?_, ?_⟩
    · rw [realize_ball_of_transitive hT hdFM]
      intro z hz
      obtain ⟨a, b, rfl⟩ := hPairs z hz
      have haM : a ∈ M := hT (hT (hT hdFM hz) (ZFSet.mem_pair.mpr (Or.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl)
      have hbM : b ∈ M := hT (hT (hT hdFM hz) (ZFSet.mem_pair.mpr (Or.inr rfl)))
        (ZFSet.mem_pair.mpr (Or.inr rfl))
      exact ⟨a, haM, b, hbM, (realize_isPair hT (by simpa using hT hdFM hz)).mpr rfl⟩
    · rw [realize_all]; intro a haM
      rw [realize_all]; intro b hbM
      rw [realize_imp, realize_pairMemF (by simpa using hdFM)]
      intro hab
      obtain ⟨hCl, hStep⟩ := hDom a b hab
      have hdaM : dom a ∈ M := dom_mem haM
      have hdbM : dom b ∈ M := dom_mem hbM
      have hcM : ZFSet.pair a b ∈ M := TransitiveModel.pair_mem haM hbM
      have hwM : apply (ρ iF) (ZFSet.pair a b) ∈ M := apply_mem hFM hcM
      refine ⟨dom a, hdaM, (realize_isDomF (by simpa using haM) hdaM).mpr rfl,
        dom b, hdbM, (realize_isDomF (by simpa using hbM) hdbM).mpr rfl,
        ZFSet.pair a b, hcM, (realize_isPair hT (by simpa using hcM)).mpr rfl,
        apply (ρ iF) (ZFSet.pair a b), hwM,
        (realize_pairMemF (by simpa using hFM)).mpr (pair_apply_mem hFnF hab), ?_, ?_⟩
      · rw [realize_ball_of_transitive hT (by simpa using hdaM)]
        intro π hπ
        rw [realize_ball_of_transitive hT (by simpa using hdbM)]
        intro η hη
        exact (realize_pairMemF (by simpa using hdFM)).mpr (hCl π hπ η hη)
      · rw [realize_all]; intro p _
        rw [realize_iff]
        unfold ZFFormula.forcesEqStepF
        set ρ' := envCons p (envCons (apply (ρ iF) (ZFSet.pair a b)) (envCons (ZFSet.pair a b)
          (envCons (dom b) (envCons (dom a) (envCons b (envCons a (envCons (dom (ρ iF)) ρ)))))))
        rw [realize_and, realize_and,
          realize_forcesEqHalfF poset (iP := iP + 8) (iLe := iLe + 8) (iF := iF + 8)
            (iA := 6) (iB := 5) (iDa := 4) (iDb := 3) (ip := 0) (swap := false) (ρ := ρ')
            (by simpa [ρ'] using hP) (by simpa [ρ'] using hLe) (by simpa [ρ'] using hFM)
            (by simpa [ρ'] using haM) (by simpa [ρ'] using hbM) (by simp [ρ']) (by simp [ρ']) hFnF
            (fun π hπ η hη => hCl π hπ η hη),
          realize_forcesEqHalfF poset (iP := iP + 8) (iLe := iLe + 8) (iF := iF + 8)
            (iA := 5) (iB := 6) (iDa := 3) (iDb := 4) (ip := 0) (swap := true) (ρ := ρ')
            (by simpa [ρ'] using hP) (by simpa [ρ'] using hLe) (by simpa [ρ'] using hFM)
            (by simpa [ρ'] using hbM) (by simpa [ρ'] using haM) (by simp [ρ']) (by simp [ρ']) hFnF
            (fun η hη π hπ => hCl π hπ η hη)]
        simpa [ρ', hP, ForcesEqStep] using hStep p

/-- First-order formula expressing `ForcesEq`. -/
def ZFFormula.forcesEqF (iP iLe ip iσ iτ : ℕ) : ZFFormula :=
  ex (ZFFormula.and (isForcesEqApproxF (iP + 1) (iLe + 1) 0)
    (ex (ZFFormula.and (isPair (iσ + 2) (iτ + 2) 0)
      (ex (ZFFormula.and (pairMemF 1 0 2) (ZFFormula.mem (ip + 3) 0))))))

theorem realize_forcesEqF {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {iP iLe ip iσ iτ : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hP : ρ iP = poset.P) (hLe : ρ iLe = poset.le)
    (hσM : ρ iσ ∈ M) (hτM : ρ iτ ∈ M) :
    Realize M (ZFFormula.forcesEqF iP iLe ip iσ iτ) ρ ↔
      ForcesEq poset (ρ ip) (ρ iσ) (ρ iτ) := by
  have hT := TransitiveModel.trans (M := M)
  unfold ZFFormula.forcesEqF
  rw [realize_ex]
  constructor
  · rintro ⟨F, hFM, hAp, c, hcM, hc, w, _, hcw, hpw⟩
    have hAp' := (realize_isForcesEqApproxF poset (by simpa using hP)
      (by simpa using hLe) hFM).mp hAp
    have hcEq : c = ZFSet.pair (ρ iσ) (ρ iτ) := (realize_isPair hT (by simpa using hcM)).mp hc
    rw [realize_pairMemF (by simpa using hFM)] at hcw
    simp only [Realize, envCons_zero, envCons_succ, hcEq] at hcw hpw
    have hdom : ZFSet.pair (ρ iσ) (ρ iτ) ∈ dom F := mem_dom.mpr ⟨w, hcw⟩
    rw [← apply_eq_of_mem hAp'.1 hcw] at hpw
    exact (hAp'.mem_apply_iff hdom).mp hpw
  · intro hfeq
    obtain ⟨F, hFM, hF, hdom⟩ := exists_forcesEqApprox_mem poset hσM hτM
    have hcM := TransitiveModel.pair_mem hσM hτM
    refine ⟨F, hFM,
      (realize_isForcesEqApproxF poset (by simpa using hP) (by simpa using hLe) hFM).mpr hF,
      ZFSet.pair (ρ iσ) (ρ iτ), hcM, (realize_isPair hT (by simpa using hcM)).mpr rfl,
      apply F (ZFSet.pair (ρ iσ) (ρ iτ)), apply_mem hFM hcM,
      (realize_pairMemF (by simpa using hFM)).mpr (pair_apply_mem hF.1 hdom),
      (hF.mem_apply_iff hdom).mpr hfeq⟩

/-- First-order formula expressing `ForcesMem`. -/
def ZFFormula.forcesMemF (iP iLe ip iσ iτ : ℕ) : ZFFormula :=
  ZFFormula.and (ZFFormula.mem ip iP)
    (ex (ZFFormula.and (isDomF (iτ + 1) 0)
      (ball (iP + 1) ((pairMemF 0 (ip + 2) (iLe + 2)).imp
        (bex (iP + 2) (ZFFormula.and (pairMemF 0 1 (iLe + 3))
          (bex 2 (bex (iP + 4) (ZFFormula.and (pairMemF 1 0 (iτ + 5))
            (ZFFormula.and (pairMemF 2 0 (iLe + 5))
              (forcesEqF (iP + 5) (iLe + 5) 2 (iσ + 5) 1)))))))))))

theorem realize_forcesMemF {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {iP iLe ip iσ iτ : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hP : ρ iP = poset.P) (hLe : ρ iLe = poset.le)
    (hσM : ρ iσ ∈ M) (hτM : ρ iτ ∈ M) :
    Realize M (ZFFormula.forcesMemF iP iLe ip iσ iτ) ρ ↔
      ForcesMem poset (ρ ip) (ρ iσ) (ρ iτ) := by
  have hT := TransitiveModel.trans (M := M)
  have hPM : ρ iP ∈ M := hP ▸ poset.P_mem
  have hLeM : ρ iLe ∈ M := hLe ▸ poset.le_mem
  unfold ZFFormula.forcesMemF ForcesMem
  rw [realize_and, realize_ex]
  simp only [Realize, hP]
  refine and_congr_right fun _ => ?_
  constructor
  · rintro ⟨dτ, hdτM, hdτ, hall⟩
    rw [realize_isDomF (by simpa using hτM) hdτM, eq_comm] at hdτ
    simp only [envCons_zero, envCons_succ] at hdτ
    subst hdτ
    rw [realize_ball_of_transitive hT (by simpa using hPM)] at hall
    intro q hq hqp
    have h1 := hall q (by simpa [hP] using hq)
    rw [realize_imp, realize_pairMemF (by simpa using hLeM)] at h1
    have h2 := h1 (by simpa [ForcingPoset.Le, hLe] using hqp)
    rw [realize_bex_of_transitive hT (by simpa using hPM)] at h2
    obtain ⟨r, hr, hrq, h3⟩ := h2
    rw [realize_pairMemF (by simpa using hLeM)] at hrq
    rw [realize_bex_of_transitive hT (by simpa using hdτM)] at h3
    obtain ⟨η, hη, h4⟩ := h3
    rw [realize_bex_of_transitive hT (by simpa using hPM)] at h4
    obtain ⟨t, ht, hηt, hrt, hEq⟩ := h4
    rw [realize_pairMemF (by simpa using hτM)] at hηt
    rw [realize_pairMemF (by simpa using hLeM)] at hrt
    rw [realize_forcesEqF poset (by simpa using hP) (by simpa using hLe)
      (by simpa using hσM) (hT hdτM hη)] at hEq
    exact ⟨r, by simpa [hP] using hr, by simpa [ForcingPoset.Le, hLe] using hrq, η, t, hηt,
      by simpa [hP] using ht, by simpa [ForcingPoset.Le, hLe] using hrt, hEq⟩
  · intro hall
    have hdτM : dom (ρ iτ) ∈ M := dom_mem hτM
    refine ⟨dom (ρ iτ), hdτM, (realize_isDomF (by simpa using hτM) hdτM).mpr rfl, ?_⟩
    rw [realize_ball_of_transitive hT (by simpa using hPM)]
    intro q hq
    rw [realize_imp, realize_pairMemF (by simpa using hLeM)]
    intro hqp
    obtain ⟨r, hr, hrq, η, t, hηt, ht, hrt, hEq⟩ :=
      hall q (by simpa [hP] using hq) (by simpa [ForcingPoset.Le, hLe] using hqp)
    have hη : η ∈ dom (ρ iτ) := mem_dom.mpr ⟨t, hηt⟩
    rw [realize_bex_of_transitive hT (by simpa using hPM)]
    refine ⟨r, by simpa [hP] using hr,
      (realize_pairMemF (by simpa using hLeM)).mpr (by simpa [ForcingPoset.Le, hLe] using hrq), ?_⟩
    rw [realize_bex_of_transitive hT (by simpa using hdτM)]
    refine ⟨η, hη, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa using hPM)]
    refine ⟨t, by simpa [hP] using ht, (realize_pairMemF (by simpa using hτM)).mpr hηt,
      (realize_pairMemF (by simpa using hLeM)).mpr (by simpa [ForcingPoset.Le, hLe] using hrt), ?_⟩
    exact (realize_forcesEqF poset (by simpa using hP) (by simpa using hLe)
      (by simpa using hσM) (hT hdτM hη)).mpr hEq

/-- Universe-independent first-order forcing formula `forcesF φ`:
with `ρ 0 = P`, `ρ 1 = le`, `ρ 2 = p`, `ρ (n + 3) = σ_n`, expresses `Forces poset φ p σ`. -/
def ZFFormula.forcesF : ZFFormula → ZFFormula
  | .mem i j => forcesMemF 0 1 2 (i + 3) (j + 3)
  | .eq i j => forcesEqF 0 1 2 (i + 3) (j + 3)
  | .not φ => ZFFormula.and (ZFFormula.mem 2 0)
      (ball 0 ((pairMemF 0 3 2).imp
        ((forcesF φ).reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n + 3 => n + 4)).not))
  | .and φ ψ => ZFFormula.and (forcesF φ) (forcesF ψ)
  | .ex φ => ZFFormula.and (ZFFormula.mem 2 0)
      (ball 0 ((pairMemF 0 3 2).imp
        (bex 1 (ZFFormula.and (pairMemF 0 1 3)
          (ex (ZFFormula.and (isNameF 3 0)
            ((forcesF φ).reindex
              (fun | 0 => 3 | 1 => 4 | 2 => 1 | 3 => 0 | n + 4 => n + 6))))))))

theorem realize_forcesF {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) (φ : ZFFormula) {p : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}}
    (hρ : ∀ i, ρ i ∈ M) :
    Realize M (ZFFormula.forcesF φ) (envCons poset.P (envCons poset.le (envCons p ρ))) ↔
      Forces poset φ p ρ := by
  have hT := TransitiveModel.trans (M := M)
  induction φ generalizing p ρ with
  | mem i j =>
    exact realize_forcesMemF poset rfl rfl (hρ i) (hρ j)
  | eq i j =>
    exact realize_forcesEqF poset rfl rfl (hρ i) (hρ j)
  | not φ ih =>
    unfold ZFFormula.forcesF Forces
    rw [realize_and, realize_ball_of_transitive hT poset.P_mem]
    refine and_congr_right fun _ => forall_congr' fun q => imp_congr_right fun _ => ?_
    rw [realize_imp, realize_pairMemF (by simpa using poset.le_mem), realize_not, realize_reindex]
    refine imp_congr_right fun _ => not_congr ?_
    have hEnv : envCons q (envCons poset.P (envCons poset.le (envCons p ρ))) ∘
        (fun | 0 => 1 | 1 => 2 | 2 => 0 | n + 3 => n + 4) =
        envCons poset.P (envCons poset.le (envCons q ρ)) := by
      funext n; rcases n with _ | _ | _ | n <;> rfl
    rw [hEnv]
    exact ih hρ
  | and φ ψ ih₁ ih₂ =>
    unfold ZFFormula.forcesF Forces
    rw [realize_and]
    exact and_congr (ih₁ hρ) (ih₂ hρ)
  | ex φ ih =>
    unfold ZFFormula.forcesF Forces
    rw [realize_and, realize_ball_of_transitive hT poset.P_mem]
    refine and_congr_right fun _ => forall_congr' fun q => imp_congr_right fun _ => ?_
    rw [realize_imp, realize_pairMemF (by simpa using poset.le_mem)]
    refine imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT (by simpa using poset.P_mem)]
    refine exists_congr fun r => and_congr_right fun _ => ?_
    rw [realize_and, realize_pairMemF (by simpa using poset.le_mem), realize_ex]
    refine and_congr_right fun _ => exists_congr fun τ => and_congr_right fun hτM => ?_
    rw [realize_and, realize_isNameF (by simpa using poset.P_mem) hτM, realize_reindex]
    refine and_congr_right fun _ => ?_
    have hEnv :
        envCons τ (envCons r (envCons q (envCons poset.P (envCons poset.le (envCons p ρ))))) ∘
        (fun | 0 => 3 | 1 => 4 | 2 => 1 | 3 => 0 | n + 4 => n + 6) =
        envCons poset.P (envCons poset.le (envCons r (envCons τ ρ))) := by
      funext n; rcases n with _ | _ | _ | _ | n <;> rfl
    rw [hEnv]
    exact ih (fun i => by cases i <;> [exact hτM; exact hρ _])

end ClubProperAndPFA

/-! ## Section 2: `niceNamePool`, Preservation of `¬ OCASigmaK1HomIn`, and `PFA → OCA(ℵ₁)` -/

section NiceNamePoolAndOCA

/-! ### Part 2A: Canonical Full Pool of Nice Names (`niceNamePool`) -/

/-- Canonical pool of `P`-names bounded inside `tc {A} × P`: every `P`-name forced to belong to
`A` is forced equal to a name in `niceNamePool M P A`. -/
def niceNamePool (M : Set ZFSet.{u}) [TransitiveModel M] (P A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (IsName P) (TransitiveModel.powersetIn M (ZFSet.prod (tc {A}) P))

theorem mem_niceNamePool {M : Set ZFSet.{u}} [TransitiveModel M] {P A τ : ZFSet.{u}}
    (hPM : P ∈ M) (hAM : A ∈ M) :
    τ ∈ niceNamePool M P A ↔ τ ∈ M ∧ τ ⊆ ZFSet.prod (tc {A}) P ∧ IsName P τ := by
  have hTcM : tc {A} ∈ M := tc_mem (TransitiveModel.singleton_mem hAM)
  unfold niceNamePool
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hTcM hPM)]
  tauto

theorem niceNamePool_mem {M : Set ZFSet.{u}} [TransitiveModel M] {P A : ZFSet.{u}}
    (hPM : P ∈ M) (hAM : A ∈ M) : niceNamePool M P A ∈ M := by
  have hTcM : tc {A} ∈ M := tc_mem (TransitiveModel.singleton_mem hAM)
  exact TransitiveModel.sep_mem_of_definable (definable1_isName hPM)
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hTcM hPM))

/-- Every `P`-name `σ` forced by `r` to belong to `A` is forced by `r` to equal a name in
`niceNamePool M.carrier P.P A`. -/
theorem niceNamePool_full (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {A : ZFSet.{u}} (hAM : A ∈ M.carrier) (hAName : IsName P.P A) :
    ∀ r ∈ P.P, ∀ σ ∈ M.carrier, IsName P.P σ → ForcesMem P r σ A →
      ∃ τ ∈ niceNamePool M.carrier P.P A, ForcesEq P r τ σ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hTcM : tc {A} ∈ M.carrier := tc_mem (TransitiveModel.singleton_mem hAM)
  have hdAM : dom A ∈ M.carrier := dom_mem hAM
  intro r hrP σ hσM hσName hrMem
  have hrM : r ∈ M.carrier := hTrans P.P_mem hrP
  let τ := ZFSet.sep (fun pr => ∃ π ∈ tc {A}, ∃ w ∈ P.P, pr = ZFSet.pair π w ∧
      P.Le w r ∧ ∃ η ∈ dom A, π ∈ dom η ∧ ForcesEq P w σ η ∧ ForcesMem P w π η)
    (ZFSet.prod (tc {A}) P.P)
  have hτM : τ ∈ M.carrier := by
    have hEq := definable3_forcesEq P
    have hMem := definable3_forcesMem P
    -- Inner at `η`: `0=η, 1=w, 2=π, 3=pr`
    have hEq' : DefinablePred M.carrier (fun ρ => ForcesEq P (ρ 1) σ (ρ 0)) :=
      ((hEq.reindex (fun | 0 => 2 | 1 => 0 | _ => 1)).spec hσM).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hMem' : DefinablePred M.carrier (fun ρ => ForcesMem P (ρ 1) (ρ 2) (ρ 0)) :=
      (hMem.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).of_iff fun _ _ => by
        simp only [Function.comp_apply]
    have hLeR : DefinablePred M.carrier (fun ρ => P.Le (ρ 0) r) :=
      (((P.delta0_le 1 0).spec hrM).toDefinable).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hD1 : Definable1 M.carrier (fun pr => ∃ π ∈ tc {A}, ∃ w ∈ P.P, pr = ZFSet.pair π w ∧
        P.Le w r ∧ ∃ η ∈ dom A, π ∈ dom η ∧ ForcesEq P w σ η ∧ ForcesMem P w π η) :=
      (DefinablePred.bex_const hTrans hTcM (DefinablePred.bex_const hTrans P.P_mem
        ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
          (hLeR.and (DefinablePred.bex_const hTrans hdAM
            ((PureDelta0.mem_dom 2 0).toDefinablePred.and (hEq'.and hMem'))))))).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem hTcM P.P_mem)
  have hτName : IsName P.P τ := isName_iff.mpr fun z hz => by
    obtain ⟨_, π, _, w, hwP, rfl, _, η, hη, hπ, _, _⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨t, hηt⟩ := mem_dom.mp hη
    obtain ⟨s, hπs⟩ := mem_dom.mp hπ
    exact ⟨π, w, rfl, hwP, ((hAName.of_pair_mem hηt).1.of_pair_mem hπs).1⟩
  have hτPool : τ ∈ niceNamePool M.carrier P.P A :=
    (mem_niceNamePool P.P_mem hAM).mpr ⟨hτM, ZFSet.sep_subset, hτName⟩
  refine ⟨τ, hτPool, ?_⟩
  rw [forcesEq_iff_forall_generic M P hrP hτM hσM hτName hσName]
  intro G hG hrG
  ext x
  constructor
  · intro hx
    obtain ⟨π, w, hπw, hwG, rfl⟩ := mem_val.mp hx
    obtain ⟨_, _, _, _, _, hpq, _, η, hη, hπ, hEq, hMem⟩ := ZFSet.mem_sep.mp hπw
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    obtain ⟨t, hηt⟩ := mem_dom.mp hη
    obtain ⟨s, hπs⟩ := mem_dom.mp hπ
    have hηName := (hAName.of_pair_mem hηt).1
    have hπName := (hηName.of_pair_mem hπs).1
    have hηM := hTrans hdAM hη
    have hπM := hTrans (dom_mem hηM) hπ
    have h1 := (truth_eq hG hσM hηM hσName hηName).mpr ⟨w, hwG, hEq⟩
    have h2 := (truth_mem hG hπM hηM hπName hηName).mpr ⟨w, hwG, hMem⟩
    exact h1.symm ▸ h2
  · intro hx
    have hσValMem : val G σ ∈ val G A :=
      (truth_mem hG hσM hAM hσName hAName).mpr ⟨r, hrG, hrMem⟩
    obtain ⟨η, t, hηt, htG, hEqVal⟩ := mem_val.mp hσValMem
    have hη : η ∈ dom A := mem_dom.mpr ⟨t, hηt⟩
    have hηName := (hAName.of_pair_mem hηt).1
    have hηM := hTrans hdAM hη
    obtain ⟨π, s, hπs, hsG, rfl⟩ := mem_val.mp (hEqVal ▸ hx)
    have hπ : π ∈ dom η := mem_dom.mpr ⟨s, hπs⟩
    have hπName := (hηName.of_pair_mem hπs).1
    have hπM := hTrans (dom_mem hηM) hπ
    have hπTc : π ∈ tc {A} := by
      have hA_tc : A ∈ tc {A} := subset_tc {A} (ZFSet.mem_singleton.mpr rfl)
      have hη_tc : η ∈ tc {A} :=
        (isTransitive_tc {A}).mem_trans (ZFSet.mem_singleton.mpr rfl)
          ((isTransitive_tc {A}).mem_trans (ZFSet.mem_pair.mpr (Or.inl rfl))
            ((isTransitive_tc {A}).mem_trans hηt hA_tc))
      exact (isTransitive_tc {A}).mem_trans (ZFSet.mem_singleton.mpr rfl)
        ((isTransitive_tc {A}).mem_trans (ZFSet.mem_pair.mpr (Or.inl rfl))
          ((isTransitive_tc {A}).mem_trans hπs hη_tc))
    obtain ⟨w₁, hw₁G, hw₁Eq⟩ := (truth_eq hG hσM hηM hσName hηName).mp hEqVal.symm
    obtain ⟨w₂, hw₂G, hw₂Mem⟩ := (truth_mem hG hπM hηM hπName hηName).mp
      (mem_val.mpr ⟨π, s, hπs, hsG, rfl⟩)
    obtain ⟨w₃, hw₃G, hw₃r, hw₃1⟩ := hG.directed hrG hw₁G
    obtain ⟨w, hwG, hw3, hw2⟩ := hG.directed hw₃G hw₂G
    have hwP := hG.subset hwG
    have hπw : ZFSet.pair π w ∈ τ := ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hπTc, hwP⟩, π, hπTc, w, hwP, rfl,
        hw3.trans hw₃r, η, hη, hπ, hw₁Eq.mono (hw3.trans hw₃1), hw₂Mem.mono hw2⟩
    exact mem_val.mpr ⟨π, w, hπw, hwG, rfl⟩

/-! ### Part 2B: `collapsePoset` Preserves `¬ OCASigmaK1HomIn` -/

/-- `finSeqs ω` is countable inside any transitive model `M`. -/
private theorem isCountableIn_finSeqs_omega_in {M : Set ZFSet.{u}} [TransitiveModel M] :
    IsCountableIn M (finSeqs ZFSet.omega.{u}) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1Reg : IsRegularCardinalIn M (aleph1In M) := isRegularCardinalIn_aleph1In
  have hW1 : ZFSet.omega.{u} ∈ aleph1In M := omega_mem_aleph1In
  have hFS_H : finSeqs ZFSet.omega.{u} ∈ heredCardLtIn M (aleph1In M) :=
    finSeqs_mem_heredCardLtIn aleph1In_mem h1Reg hW1
      (omega_mem_heredCardLtIn aleph1In_mem h1Reg.1 hW1)
  obtain ⟨κ, hκ1, hInj⟩ :=
    exists_mem_hasInjectionIn_of_mem_heredCardLtIn aleph1In_mem h1Reg.1 hFS_H
  exact isCountableIn_of_hasInjectionIn (finSeqs_mem_of_mem hW)
    (TransitiveModel.trans aleph1In_mem hκ1) hInj (isCountableIn_of_mem_aleph1In hκ1)

/-- For any `s ∈ finSeqs ω`, `s ⊆ x` implies `s ⊆ restrict x k` whenever `dom s ⊆ k`. -/
private theorem finSeq_subset_restrict_of_subset {x s m : ZFSet.{u}}
    (hsFunc : ZFSet.IsFunc m ZFSet.omega.{u} s)
    (hsx : s ⊆ x) {k : ZFSet.{u}} (hkm : m ⊆ k) :
    s ⊆ restrict x k := by
  intro z hz
  obtain ⟨j, hjm, v, _, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hz)
  exact pair_mem_restrict.mpr ⟨hsx hz, hkm hjm⟩

/-- `σ`-closed forcing adds no new subsets of a countable set `A ∈ M`. -/
private theorem sigmaClosed_powersetIn_countable_eq (M : CTM.{u})
    (poset : ForcingPoset M.carrier) (hclosed : IsSigmaClosed M.carrier poset)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {A : ZFSet.{u}} (hAM : A ∈ M.carrier) (hACnt : IsCountableIn M.carrier A) :
    TransitiveModel.powersetIn (M.extend poset hG).carrier A =
      TransitiveModel.powersetIn M.carrier A := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hAM_MG : A ∈ MG := subset_genericExtension poset hG.one_mem hAM
  have h2M : zfNat.{u} 2 ∈ M.carrier :=
    TransitiveModel.trans hW (zfNat_mem_omega 2)
  have h0_2 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := by
    change zfNat.{u} 0 ∈ zfNat.{u} 2; exact zfNat_mem_iff.mpr (by omega)
  have h1_2 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  obtain ⟨e, heM, heInj⟩ := hACnt
  ext S
  rw [TransitiveModel.mem_powersetIn hAM_MG, TransitiveModel.mem_powersetIn hAM]
  refine ⟨fun ⟨hSMG, hSSub⟩ => ⟨?_, hSSub⟩,
    fun ⟨hSM, hSSub⟩ => ⟨subset_genericExtension poset hG.one_mem hSM, hSSub⟩⟩
  have heMG : e ∈ MG := subset_genericExtension poset hG.one_mem heM
  let f := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u},
      ((∃ a ∈ S, ZFSet.pair a n ∈ e) ∧ pr = ZFSet.pair n (zfNat.{u} 1)) ∨
      ((∀ a ∈ S, ZFSet.pair a n ∉ e) ∧ pr = ZFSet.pair n ∅))
    (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2))
  have hfMG : f ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1,
          ((∃ a ∈ ρ 2, ZFSet.pair a n ∈ ρ 3) ∧ ρ 0 = ZFSet.pair n (ρ 4)) ∨
          ((∀ a ∈ ρ 2, ZFSet.pair a n ∉ ρ 3) ∧ ρ 0 = ZFSet.pair n (ρ 5))) :=
      PureDelta0.bex 1
        ((((PureDelta0.bex 3 (PureDelta0.pair_mem 0 1 5)).and (PureDelta0.isPair 0 5 1)).or
          ((PureDelta0.ball 3 (PureDelta0.pair_mem 0 1 5).not).and (PureDelta0.isPair 0 6 1))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [ZFSet.omega.{u}, S, e, zfNat.{u} 1, ∅] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact TransitiveModel.omega_mem
        · exact hSMG
        · exact heMG
        · exact TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
        · exact TransitiveModel.empty_mem MG)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem TransitiveModel.omega_mem
        (subset_genericExtension poset hG.one_mem h2M))
  have hfFunc : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) f := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    by_cases hEx : ∃ a ∈ S, ZFSet.pair a n ∈ e
    · refine ⟨zfNat.{u} 1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, h1_2⟩,
        n, hn, Or.inl ⟨hEx, rfl⟩⟩, fun v hv => ?_⟩
      obtain ⟨_, n', _, hOr⟩ := ZFSet.mem_sep.mp hv
      rcases hOr with ⟨_, hpq⟩ | ⟨hNo, hpq⟩
      · exact (ZFSet.pair_inj.mp hpq).2
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq
        obtain ⟨a, haS, han⟩ := hEx; exact (hNo a haS han).elim
    · push Not at hEx
      refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, h0_2⟩,
        n, hn, Or.inr ⟨hEx, rfl⟩⟩, fun v hv => ?_⟩
      obtain ⟨_, n', _, hOr⟩ := ZFSet.mem_sep.mp hv
      rcases hOr with ⟨⟨a, haS, han⟩, hpq⟩ | ⟨_, hpq⟩
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq
        exact (hEx a haS han).elim
      · exact (ZFSet.pair_inj.mp hpq).2
  have hfM : f ∈ M.carrier := sigmaClosed_no_new_omega_seq M poset hclosed hG h2M hfMG hfFunc
  have hSEq : S = ZFSet.sep (fun a => ∃ n ∈ ZFSet.omega.{u},
      ZFSet.pair a n ∈ e ∧ ZFSet.pair n (zfNat.{u} 1) ∈ f) A := by
    ext a
    rw [ZFSet.mem_sep]
    constructor
    · intro haS
      have haA : a ∈ A := hSSub haS
      obtain ⟨n, han, _⟩ := heInj.1.2 a haA
      have hnW := (ZFSet.pair_mem_prod.mp (heInj.1.1 han)).2
      exact ⟨haA, n, hnW, han, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, h1_2⟩,
        n, hnW, Or.inl ⟨⟨a, haS, han⟩, rfl⟩⟩⟩
    · rintro ⟨haA, n, hnW, han, hnf⟩
      obtain ⟨_, n', _, hOr⟩ := ZFSet.mem_sep.mp hnf
      rcases hOr with ⟨⟨a', ha'S, ha'n⟩, hpq⟩ | ⟨_, hpq⟩
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq
        have haEq : a = a' := heInj.2 a haA a' (hSSub ha'S) n hnW han ha'n
        exact haEq ▸ ha'S
      · have h01 : zfNat.{u} 1 = ∅ := (ZFSet.pair_inj.mp hpq).2
        have h01' : (∅ : ZFSet.{u}) ∈ zfNat.{u} 1 := ZFSet.mem_insert ∅ ∅
        exact (ZFSet.notMem_empty (∅ : ZFSet.{u}) (h01 ▸ h01')).elim
  rw [hSEq]
  have hRawS : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ n ∈ ρ 1, ZFSet.pair (ρ 0) n ∈ ρ 2 ∧ ZFSet.pair n (ρ 4) ∈ ρ 3) :=
    PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.pair_mem 0 5 4))
  have hDS := hRawS.toDefinable1 (M := M.carrier) [ZFSet.omega.{u}, e, f, zfNat.{u} 1]
    (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hW
      · exact heM
      · exact hfM
      · exact TransitiveModel.trans hW (zfNat_mem_omega 1))
  exact TransitiveModel.sep_mem_of_definable (hDS.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ]) hAM

/-- Helper: extract the `ω`-sequence of prefix trees `T ∈ M` coding a cover `C ∈ M[G]`. -/
private theorem sigmaClosed_prefixTrees_mem (M : CTM.{u})
    (poset : ForcingPoset M.carrier) (hclosed : IsSigmaClosed M.carrier poset)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {X C : ZFSet.{u}} (hXM : X ∈ M.carrier)
    (hCMG : C ∈ (M.extend poset hG).carrier)
    (hCFunc : ZFSet.IsFunc ZFSet.omega.{u}
      (TransitiveModel.powersetIn (M.extend poset hG).carrier X) C) :
    ∃ T ∈ M.carrier,
      ZFSet.IsFunc ZFSet.omega.{u}
        (TransitiveModel.powersetIn M.carrier (finSeqs ZFSet.omega.{u})) T ∧
      ∀ n ∈ ZFSet.omega.{u}, ∀ s ∈ finSeqs ZFSet.omega.{u},
        s ∈ apply T n ↔ ∃ x ∈ apply C n, s ⊆ x := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hFSW_M : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem hW
  have hPowFSEq : TransitiveModel.powersetIn MG (finSeqs ZFSet.omega.{u}) =
      TransitiveModel.powersetIn M.carrier (finSeqs ZFSet.omega.{u}) :=
    sigmaClosed_powersetIn_countable_eq M poset hclosed hG hFSW_M isCountableIn_finSeqs_omega_in
  have hPowFSM : TransitiveModel.powersetIn M.carrier (finSeqs ZFSet.omega.{u}) ∈ M.carrier :=
    TransitiveModel.powersetIn_mem hFSW_M
  have hFSW_MG : finSeqs ZFSet.omega.{u} ∈ MG := subset_genericExtension poset hG.one_mem hFSW_M
  have hPowFSMG : TransitiveModel.powersetIn MG (finSeqs ZFSet.omega.{u}) ∈ MG :=
    TransitiveModel.powersetIn_mem hFSW_MG
  let T := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u},
      ∃ t ∈ TransitiveModel.powersetIn MG (finSeqs ZFSet.omega.{u}),
      pr = ZFSet.pair n t ∧
      (∀ s ∈ t, s ∈ finSeqs ZFSet.omega.{u} ∧
        ∃ A ∈ ran C, ZFSet.pair n A ∈ C ∧ ∃ x ∈ A, s ⊆ x) ∧
      (∀ s ∈ finSeqs ZFSet.omega.{u},
        (∃ A ∈ ran C, ZFSet.pair n A ∈ C ∧ ∃ x ∈ A, s ⊆ x) → s ∈ t))
    (ZFSet.prod ZFSet.omega.{u} (TransitiveModel.powersetIn MG (finSeqs ZFSet.omega.{u})))
  have hTMG : T ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ t ∈ ρ 2, ρ 0 = ZFSet.pair n t ∧
          (∀ s ∈ t, s ∈ ρ 3 ∧ ∃ A ∈ ran (ρ 4), ZFSet.pair n A ∈ ρ 4 ∧ ∃ x ∈ A, s ⊆ x) ∧
          (∀ s ∈ ρ 3, (∃ A ∈ ran (ρ 4), ZFSet.pair n A ∈ ρ 4 ∧ ∃ x ∈ A, s ⊆ x) → s ∈ t)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and
          (PureDelta0.bex_ran 7 ((PureDelta0.pair_mem 3 0 8).and
            (PureDelta0.bex 0 (PureDelta0.subset 2 0)))))).and
         (PureDelta0.ball 5 ((PureDelta0.bex_ran 7 ((PureDelta0.pair_mem 3 0 8).and
           (PureDelta0.bex 0 (PureDelta0.subset 2 0)))).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [ZFSet.omega.{u}, TransitiveModel.powersetIn MG (finSeqs ZFSet.omega.{u}),
        finSeqs ZFSet.omega.{u}, C] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl
          · exact TransitiveModel.omega_mem
          · exact hPowFSMG
          · exact hFSW_MG
          · exact hCMG)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem TransitiveModel.omega_mem hPowFSMG)
  have hTFuncMG : ZFSet.IsFunc ZFSet.omega.{u}
      (TransitiveModel.powersetIn MG (finSeqs ZFSet.omega.{u})) T := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    obtain ⟨A, hnA, _⟩ := hCFunc.2 n hn
    have hAMG : A ∈ MG := TransitiveModel.trans (TransitiveModel.powersetIn_mem
      (subset_genericExtension poset hG.one_mem hXM)) (ZFSet.pair_mem_prod.mp (hCFunc.1 hnA)).2
    let tn := ZFSet.sep (fun s => ∃ x ∈ A, s ⊆ x) (finSeqs ZFSet.omega.{u})
    have htnMG : tn ∈ MG := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ x ∈ ρ 1, ρ 0 ⊆ x) :=
        PureDelta0.bex 1 (PureDelta0.subset 1 0)
      have hD := hRaw.toDefinable1 (M := MG) [A] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hAMG)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hFSW_MG
    have htnPow : tn ∈ TransitiveModel.powersetIn MG (finSeqs ZFSet.omega.{u}) :=
      (TransitiveModel.mem_powersetIn hFSW_MG).mpr ⟨htnMG, ZFSet.sep_subset⟩
    have hWitIff : ∀ s, (∃ A' ∈ ran C, ZFSet.pair n A' ∈ C ∧ ∃ x ∈ A', s ⊆ x) ↔
        ∃ x ∈ A, s ⊆ x := fun s =>
      ⟨fun ⟨A', _, hnA', h⟩ => ((isFunction_of_isFunc hCFunc).2 n A' A hnA' hnA) ▸ h,
       fun h => ⟨A, mem_ran.mpr ⟨n, hnA⟩, hnA, h⟩⟩
    refine ⟨tn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, htnPow⟩, n, hn, tn, htnPow, rfl,
      fun s hs => let ⟨hsFS, hEx⟩ := ZFSet.mem_sep.mp hs; ⟨hsFS, (hWitIff s).mpr hEx⟩,
      fun s hsFS hEx => ZFSet.mem_sep.mpr ⟨hsFS, (hWitIff s).mp hEx⟩⟩, fun t' ht' => ?_⟩
    obtain ⟨_, n', _, _, _, hpq, h1, h2⟩ := ZFSet.mem_sep.mp ht'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    ext s; rw [ZFSet.mem_sep]
    exact ⟨fun hs => let ⟨hsFS, hEx⟩ := h1 s hs; ⟨hsFS, (hWitIff s).mp hEx⟩,
      fun ⟨hsFS, hEx⟩ => h2 s hsFS ((hWitIff s).mpr hEx)⟩
  have hTFuncM : ZFSet.IsFunc ZFSet.omega.{u}
      (TransitiveModel.powersetIn M.carrier (finSeqs ZFSet.omega.{u})) T :=
    hPowFSEq ▸ hTFuncMG
  have hTM : T ∈ M.carrier := sigmaClosed_no_new_omega_seq M poset hclosed hG hPowFSM hTMG hTFuncM
  refine ⟨T, hTM, hTFuncM, fun n hn s hsFS => ?_⟩
  have hpr := pair_apply_mem (isFunction_of_isFunc hTFuncMG) ((dom_eq_of_isFunc hTFuncMG).symm ▸ hn)
  obtain ⟨_, n', _, _, _, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hpr
  obtain ⟨rfl, htEq⟩ := ZFSet.pair_inj.mp hpq
  constructor
  · intro hs
    obtain ⟨A, _, hnA, x, hxA, hsx⟩ := (h1 s (htEq ▸ hs)).2
    exact ⟨x, (apply_eq_of_mem (isFunction_of_isFunc hCFunc) hnA).symm ▸ hxA, hsx⟩
  · rintro ⟨x, hxC, hsx⟩
    have hCpr := pair_apply_mem (isFunction_of_isFunc hCFunc) ((dom_eq_of_isFunc hCFunc).symm ▸ hn)
    exact htEq.symm ▸ h2 s hsFS ⟨apply C n, mem_ran.mpr ⟨n, hCpr⟩, hCpr, x, hxC, hsx⟩

/-- `σ`-closed forcing preserves `¬ OCASigmaK1HomIn` (because the closure of a `K₁`-homogeneous
set is `K₁`-homogeneous and coded by a tree in `𝒫(ω^{<ω})`). -/
theorem sigmaClosed_preserves_not_ocaSigmaK1HomIn (M : CTM.{u})
    (poset : ForcingPoset M.carrier) (hclosed : IsSigmaClosed M.carrier poset)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {X B : ZFSet.{u}} (hXM : X ∈ M.carrier)
    (hXSub : X ⊆ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} ZFSet.omega.{u})
    (hNot : ¬ OCASigmaK1HomIn M.carrier X B) :
    ¬ OCASigmaK1HomIn (M.extend poset hG).carrier X B := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hFSW_M : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem hW
  intro ⟨C, hCMG, hCFunc, hCov, hHom⟩
  obtain ⟨T, hTM, hTFuncM, hTApp⟩ := sigmaClosed_prefixTrees_mem M poset hclosed hG hXM hCMG hCFunc
  -- Build `C' : ω → 𝒫^M(X)` in `M` by `C'(n) = { x ∈ X | ∀ s ∈ finSeqs ω, s ⊆ x → s ∈ apply T n }`.
  have hPowXM : TransitiveModel.powersetIn M.carrier X ∈ M.carrier :=
    TransitiveModel.powersetIn_mem hXM
  let C' := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u},
      ∃ D ∈ TransitiveModel.powersetIn M.carrier X, pr = ZFSet.pair n D ∧
      (∀ x ∈ D, x ∈ X ∧ ∀ s ∈ finSeqs ZFSet.omega.{u}, s ⊆ x →
        ∃ t ∈ ran T, ZFSet.pair n t ∈ T ∧ s ∈ t) ∧
      (∀ x ∈ X, (∀ s ∈ finSeqs ZFSet.omega.{u}, s ⊆ x →
        ∃ t ∈ ran T, ZFSet.pair n t ∈ T ∧ s ∈ t) → x ∈ D))
    (ZFSet.prod ZFSet.omega.{u} (TransitiveModel.powersetIn M.carrier X))
  have hC'M : C' ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair n D ∧
          (∀ x ∈ D, x ∈ ρ 3 ∧ ∀ s ∈ ρ 4, s ⊆ x →
            ∃ t ∈ ran (ρ 5), ZFSet.pair n t ∈ ρ 5 ∧ s ∈ t) ∧
          (∀ x ∈ ρ 3, (∀ s ∈ ρ 4, s ⊆ x →
            ∃ t ∈ ran (ρ 5), ZFSet.pair n t ∈ ρ 5 ∧ s ∈ t) → x ∈ D)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and
          (PureDelta0.ball 7 ((PureDelta0.subset 0 1).imp
            (PureDelta0.bex_ran 9 ((PureDelta0.pair_mem 4 0 10).and (PureDelta0.mem 1 0))))))).and
         (PureDelta0.ball 5 ((PureDelta0.ball 7 ((PureDelta0.subset 0 1).imp
            (PureDelta0.bex_ran 9 ((PureDelta0.pair_mem 4 0 10).and (PureDelta0.mem 1 0))))).imp
          (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [ZFSet.omega.{u}, TransitiveModel.powersetIn M.carrier X, X,
        finSeqs ZFSet.omega.{u}, T] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hW hPowXM)
  have hC'Func : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M.carrier X) C' := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    have htnM : apply T n ∈ M.carrier := apply_mem hTM (TransitiveModel.trans hW hn)
    have hTpr := pair_apply_mem (isFunction_of_isFunc hTFuncM)
      ((dom_eq_of_isFunc hTFuncM).symm ▸ hn)
    let Dn := ZFSet.sep (fun x => ∀ s ∈ finSeqs ZFSet.omega.{u}, s ⊆ x → s ∈ apply T n) X
    have hDnM : Dn ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∀ s ∈ ρ 1, s ⊆ ρ 0 → s ∈ ρ 2) :=
        PureDelta0.ball 1 ((PureDelta0.subset 0 1).imp (PureDelta0.mem 0 3))
      have hD := hRaw.toDefinable1 (M := M.carrier) [finSeqs ZFSet.omega.{u}, apply T n]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) hXM
    have hDnPow : Dn ∈ TransitiveModel.powersetIn M.carrier X :=
      (TransitiveModel.mem_powersetIn hXM).mpr ⟨hDnM, ZFSet.sep_subset⟩
    have hIffT : ∀ s, (∃ t ∈ ran T, ZFSet.pair n t ∈ T ∧ s ∈ t) ↔ s ∈ apply T n := fun s =>
      ⟨fun ⟨t, _, hnt, hst⟩ => (apply_eq_of_mem (isFunction_of_isFunc hTFuncM) hnt) ▸ hst,
       fun hs => ⟨apply T n, mem_ran.mpr ⟨n, hTpr⟩, hTpr, hs⟩⟩
    refine ⟨Dn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hDnPow⟩, n, hn, Dn, hDnPow, rfl,
      fun x hx => let ⟨hxX, hCl⟩ := ZFSet.mem_sep.mp hx
        ⟨hxX, fun s hs hsx => (hIffT s).mpr (hCl s hs hsx)⟩,
      fun x hxX hCl => ZFSet.mem_sep.mpr ⟨hxX, fun s hs hsx => (hIffT s).mp (hCl s hs hsx)⟩⟩,
      fun D' hD' => ?_⟩
    obtain ⟨_, n', _, _, _, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hD'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    ext x; rw [ZFSet.mem_sep]
    exact ⟨fun hx => let ⟨hxX, hCl⟩ := h1 x hx; ⟨hxX, fun s hs hsx => (hIffT s).mp (hCl s hs hsx)⟩,
      fun ⟨hxX, hCl⟩ => h2 x hxX fun s hs hsx => (hIffT s).mpr (hCl s hs hsx)⟩
  have hC'App : ∀ n ∈ ZFSet.omega.{u}, ∀ x,
      x ∈ apply C' n ↔ x ∈ X ∧ ∀ s ∈ finSeqs ZFSet.omega.{u}, s ⊆ x → s ∈ apply T n := by
    intro n hn x
    have hpr := pair_apply_mem (isFunction_of_isFunc hC'Func) ((dom_eq_of_isFunc hC'Func).symm ▸ hn)
    obtain ⟨_, n', _, _, _, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hpr
    obtain ⟨rfl, hDEq⟩ := ZFSet.pair_inj.mp hpq
    have hTpr := pair_apply_mem (isFunction_of_isFunc hTFuncM)
      ((dom_eq_of_isFunc hTFuncM).symm ▸ hn)
    constructor
    · intro hx
      obtain ⟨hxX, hCl⟩ := h1 x (hDEq ▸ hx)
      refine ⟨hxX, fun s hs hsx => ?_⟩
      obtain ⟨t, _, hnt, hst⟩ := hCl s hs hsx
      exact (apply_eq_of_mem (isFunction_of_isFunc hTFuncM) hnt) ▸ hst
    · rintro ⟨hxX, hCl⟩
      exact hDEq.symm ▸ h2 x hxX fun s hs hsx =>
        ⟨apply T n, mem_ran.mpr ⟨n, hTpr⟩, hTpr, hCl s hs hsx⟩
  -- Apply `hNot` to `C'`!
  refine hNot ⟨C', hC'M, hC'Func, fun x hxX => ?_, fun n hn x hx y hy hxy hOpen => ?_⟩
  · obtain ⟨n, hn, hxC⟩ := hCov x hxX
    exact ⟨n, hn, (hC'App n hn x).mpr
      ⟨hxX, fun s hsFS hsx => (hTApp n hn s hsFS).mpr ⟨x, hxC, hsx⟩⟩⟩
  · obtain ⟨hxX, hxCl⟩ := (hC'App n hn x).mp hx
    obtain ⟨hyX, hyCl⟩ := (hC'App n hn y).mp hy
    have hxFunc := ((TransitiveModel.mem_funsIn hW hW).mp (hXSub hxX)).2
    have hyFunc := ((TransitiveModel.mem_funsIn hW hW).mp (hXSub hyX)).2
    obtain ⟨s, hsFS, t, htFS, hstB, hsx, hty⟩ := hOpen
    obtain ⟨ms, hmsW, hsFunc⟩ := mem_finSeqs.mp hsFS
    obtain ⟨mt, hmtW, htFunc⟩ := mem_finSeqs.mp htFS
    -- Find `k ∈ ω` with `apply x k ≠ apply y k`.
    have hDiff : ∃ k ∈ ZFSet.omega.{u}, apply x k ≠ apply y k := by
      by_contra hAll; push Not at hAll
      apply hxy; ext z; constructor
      · intro hz
        obtain ⟨k, hkW, v, _, rfl⟩ := ZFSet.mem_prod.mp (hxFunc.1 hz)
        have hv : v = apply x k := (apply_eq_of_mem (isFunction_of_isFunc hxFunc) hz).symm
        rw [hv, hAll k hkW]
        exact pair_apply_mem (isFunction_of_isFunc hyFunc) ((dom_eq_of_isFunc hyFunc).symm ▸ hkW)
      · intro hz
        obtain ⟨k, hkW, v, _, rfl⟩ := ZFSet.mem_prod.mp (hyFunc.1 hz)
        have hv : v = apply y k := (apply_eq_of_mem (isFunction_of_isFunc hyFunc) hz).symm
        rw [hv, ← hAll k hkW]
        exact pair_apply_mem (isFunction_of_isFunc hxFunc) ((dom_eq_of_isFunc hxFunc).symm ▸ hkW)
    obtain ⟨k, hkW, hkNe⟩ := hDiff
    obtain ⟨ns, rfl⟩ := mem_omega_iff.mp hmsW
    obtain ⟨nt, rfl⟩ := mem_omega_iff.mp hmtW
    obtain ⟨nk, rfl⟩ := mem_omega_iff.mp hkW
    let N := max (max ns nt) (nk + 1)
    have hNW : zfNat.{u} N ∈ ZFSet.omega.{u} := zfNat_mem_omega N
    have hnsN : zfNat.{u} ns ⊆ zfNat.{u} N := fun z hz => by
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hz (zfNat_mem_omega ns))
      exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega)
    have hntN : zfNat.{u} nt ⊆ zfNat.{u} N := fun z hz => by
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hz (zfNat_mem_omega nt))
      exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega)
    have hnkN : zfNat.{u} nk ∈ zfNat.{u} N := zfNat_mem_iff.mpr (by omega)
    let s' := restrict x (zfNat.{u} N)
    let t' := restrict y (zfNat.{u} N)
    have hs'FS : s' ∈ finSeqs ZFSet.omega.{u} := mem_finSeqs.mpr ⟨zfNat N, hNW,
      ⟨fun z hz => by
         obtain ⟨hzx, j, hjN, v, rfl⟩ := mem_restrict.mp hz
         exact ZFSet.pair_mem_prod.mpr ⟨hjN, (ZFSet.pair_mem_prod.mp (hxFunc.1 hzx)).2⟩,
       fun j hjN => by
         obtain ⟨v, hjv, hu⟩ := hxFunc.2 j (isOrdinal_omega.isTransitive.mem_trans hjN hNW)
         exact ⟨v, pair_mem_restrict.mpr ⟨hjv, hjN⟩,
           fun v' hv' => hu v' (pair_mem_restrict.mp hv').1⟩⟩⟩
    have ht'FS : t' ∈ finSeqs ZFSet.omega.{u} := mem_finSeqs.mpr ⟨zfNat N, hNW,
      ⟨fun z hz => by
         obtain ⟨hzy, j, hjN, v, rfl⟩ := mem_restrict.mp hz
         exact ZFSet.pair_mem_prod.mpr ⟨hjN, (ZFSet.pair_mem_prod.mp (hyFunc.1 hzy)).2⟩,
       fun j hjN => by
         obtain ⟨v, hjv, hu⟩ := hyFunc.2 j (isOrdinal_omega.isTransitive.mem_trans hjN hNW)
         exact ⟨v, pair_mem_restrict.mpr ⟨hjv, hjN⟩,
           fun v' hv' => hu v' (pair_mem_restrict.mp hv').1⟩⟩⟩
    have hs'Sub : s' ⊆ x := fun z hz => (mem_restrict.mp hz).1
    have ht'Sub : t' ⊆ y := fun z hz => (mem_restrict.mp hz).1
    obtain ⟨x', hx'C, hs'x'⟩ := (hTApp n hn s' hs'FS).mp (hxCl s' hs'FS hs'Sub)
    obtain ⟨y', hy'C, ht'y'⟩ := (hTApp n hn t' ht'FS).mp (hyCl t' ht'FS ht'Sub)
    have hx'Ne : x' ≠ y' := by
      intro hEq; subst hEq
      have h1 : ZFSet.pair (zfNat.{u} nk) (apply x (zfNat.{u} nk)) ∈ x' :=
        hs'x' (pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hxFunc)
          ((dom_eq_of_isFunc hxFunc).symm ▸ zfNat_mem_omega nk), hnkN⟩)
      have h2 : ZFSet.pair (zfNat.{u} nk) (apply y (zfNat.{u} nk)) ∈ x' :=
        ht'y' (pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hyFunc)
          ((dom_eq_of_isFunc hyFunc).symm ▸ zfNat_mem_omega nk), hnkN⟩)
      have hx'X : x' ∈ X :=
        ((TransitiveModel.mem_powersetIn (M := (M.extend poset hG).carrier)
          (subset_genericExtension poset hG.one_mem hXM)).mp
          (apply_mem_codomain hCFunc hn)).2 hx'C
      have hx'Fn := isFunction_of_isFunc ((TransitiveModel.mem_funsIn hW hW).mp (hXSub hx'X)).2
      exact hkNe (hx'Fn.2 _ _ _ h1 h2)
    have hss' : s ⊆ s' := finSeq_subset_restrict_of_subset hsFunc hsx hnsN
    have htt' : t ⊆ t' := finSeq_subset_restrict_of_subset htFunc hty hntN
    exact hHom n hn x' hx'C y' hy'C hx'Ne
      ⟨s, hsFS, t, htFS, hstB, fun _ hz => hs'x' (hss' hz), fun _ hz => ht'y' (htt' hz)⟩

/-! ### Part 2C: Pure-`CH` CCC Forcing Poset for `OCA(ℵ₁)` via `H(θ)` Elementary Submodels -/

/-- Under `CH`, if `|X| ≤ ℵ₁` then `|cntSubsetsIn M (finSeqs X)| ≤ ℵ₁`. -/
private theorem oca_ch_finSeqs_cntSubsets_inj {M : Set ZFSet.{u}} [TransitiveModel M]
    (hCH : CHIn M) {X : ZFSet.{u}} (hXM : X ∈ M) (hXInj : HasInjectionIn M X (aleph1In M)) :
    HasInjectionIn M (cntSubsetsIn M (finSeqs X)) (aleph1In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hFSM : finSeqs X ∈ M := finSeqs_mem_of_mem hXM
  have hWInj1 : HasInjectionIn M ZFSet.omega.{u} (aleph1In M) :=
    hasInjectionIn_of_subset hW (fun _ hz => isOrdinal_aleph1In.isTransitive.mem_trans hz
      omega_mem_aleph1In)
  have hWXInj : HasInjectionIn M (ZFSet.prod ZFSet.omega.{u} X) (aleph1In M) :=
    hasInjectionIn_trans (TransitiveModel.prod_mem hW hXM)
      (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map hW hXM h1M h1M hWInj1 hXInj)
      (hasInjectionIn_card_prod_self h1M isRegularCardinalIn_aleph1In.1
        (fun _ hz => isOrdinal_aleph1In.isTransitive.mem_trans hz omega_mem_aleph1In))
  have hFSSub : finSeqs X ⊆ cntSubsetsIn M (ZFSet.prod ZFSet.omega.{u} X) := by
    intro s hs
    have hsM : s ∈ M := TransitiveModel.trans hFSM hs
    obtain ⟨m, hmW, hsFunc⟩ := mem_finSeqs.mp hs
    have hsSub : s ⊆ ZFSet.prod ZFSet.omega.{u} X := fun z hz => by
      obtain ⟨j, hjm, v, hvX, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive.mem_trans hjm hmW, hvX⟩
    have hsCnt : IsCountableIn M s := by
      let proj := ZFSet.sep (fun pr => ∃ j ∈ m, ∃ v ∈ X,
          ZFSet.pair j v ∈ s ∧ pr = ZFSet.pair (ZFSet.pair j v) j) (ZFSet.prod s ZFSet.omega.{u})
      have hmM := TransitiveModel.trans hW hmW
      have hprojM : proj ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ j ∈ ρ 1, ∃ v ∈ ρ 2, ZFSet.pair j v ∈ ρ 3 ∧
              ∃ u ∈ ρ 3, u = ZFSet.pair j v ∧ ρ 0 = ZFSet.pair u j) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and
            (PureDelta0.bex 5 ((PureDelta0.isPair 2 1 0).and (PureDelta0.isPair 0 2 3)))))
        have hD := hRaw.toDefinable1 (M := M) [m, X, s] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun ρ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]
          exact exists_congr fun j => and_congr_right fun _ =>
            exists_congr fun v => and_congr_right fun _ => and_congr_right fun hjv =>
              ⟨fun ⟨u, _, hu, hp⟩ => hu ▸ hp, fun hp => ⟨ZFSet.pair j v, hjv, rfl, hp⟩⟩)
          (TransitiveModel.prod_mem hsM hW)
      refine ⟨proj, hprojM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun z₁ _ z₂ _ j _ h1 h2 => ?_⟩
      · obtain ⟨j, hjm, v, hvX, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hz)
        refine ⟨j, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨hz, isOrdinal_omega.isTransitive.mem_trans hjm hmW⟩, j, hjm, v, hvX, hz, rfl⟩,
          fun j' hj' => ?_⟩
        obtain ⟨_, j₁, _, v₁, _, _, hpq⟩ := ZFSet.mem_sep.mp hj'
        obtain ⟨hEq1, hEq2⟩ := ZFSet.pair_inj.mp hpq
        exact hEq2.trans (ZFSet.pair_inj.mp hEq1).1.symm
      · obtain ⟨_, j₁, _, v₁, _, hz1, hpq1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, j₂, _, v₂, _, hz2, hpq2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1
        obtain ⟨rfl, hjj⟩ := ZFSet.pair_inj.mp hpq2
        subst hjj
        have hvEq : v₁ = v₂ := (isFunction_of_isFunc hsFunc).2 j v₁ v₂ hz1 hz2
        rw [hvEq]
    exact (mem_cntSubsetsIn (TransitiveModel.prod_mem hW hXM)).mpr ⟨hsM, hsSub, hsCnt⟩
  have hFSInj : HasInjectionIn M (finSeqs X) (aleph1In M) :=
    hasInjectionIn_trans hFSM (cntSubsetsIn_mem (TransitiveModel.prod_mem hW hXM)) h1M
      (hasInjectionIn_of_subset hFSM hFSSub)
      (oca_ch_cntSubsets_inj hCH (TransitiveModel.prod_mem hW hXM) hWXInj)
  exact oca_ch_cntSubsets_inj hCH hFSM hFSInj

/-- Helper: under `¬ OCASigmaK1HomIn M X B`, any countable family `N` of `K₁`-hom subsets of `X`
together with a countable subset `S ⊆ X` fails to cover `X`. -/
private theorem oca_exists_outside_model_and_countable {M : Set ZFSet.{u}} [TransitiveModel M]
    {X B N S : ZFSet.{u}} (hXM : X ∈ M) (hBM : B ∈ M) (hNM : N ∈ M) (hNCnt : IsCountableIn M N)
    (hSM : S ∈ M) (hSCnt : IsCountableIn M S)
    (hNot : ¬ OCASigmaK1HomIn M X B) :
    ∃ x ∈ X, x ∉ S ∧
      ∀ A ∈ N, A ⊆ X → (∀ u ∈ A, ∀ v ∈ A, u ≠ v → ¬ OCAOpenPair B u v) → x ∉ A := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFSW : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have hPowXM : TransitiveModel.powersetIn M X ∈ M := TransitiveModel.powersetIn_mem hXM
  by_contra hAll; push Not at hAll
  let F₁ := ZFSet.sep (fun A => A ⊆ X ∧ ∀ u ∈ A, ∀ v ∈ A, u ≠ v → ¬ OCAOpenPair B u v) N
  have hF₁M : F₁ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 0 ⊆ ρ 1 ∧ ∀ u ∈ ρ 0, ∀ v ∈ ρ 0, u ≠ v →
          ¬ (∃ s ∈ ρ 2, ∃ t ∈ ρ 2, ZFSet.pair s t ∈ ρ 3 ∧ s ⊆ u ∧ t ⊆ v)) :=
      (PureDelta0.subset 0 1).and (PureDelta0.ball 0 (PureDelta0.ball 1
        ((PureDelta0.eq 1 0).not.imp
          (PureDelta0.bex 4 (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 7).and
            ((PureDelta0.subset 1 3).and (PureDelta0.subset 0 2))))).not)))
    have hD := hRaw.toDefinable1 (M := M) [X, finSeqs ZFSet.omega.{u}, B] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, OCAOpenPair]) hNM
  let F₂ := ZFSet.sep (fun A => ∃ s ∈ S, A = {s}) (TransitiveModel.powersetIn M X)
  have hF₂M : F₂ ∈ M := by
    have hRaw2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1, s ∈ ρ 0 ∧ ∀ z ∈ ρ 0, z = s) :=
      PureDelta0.bex 1 ((PureDelta0.mem 0 1).and (PureDelta0.ball 1 (PureDelta0.eq 0 1)))
    have hD := hRaw2.toDefinable1 (M := M) [S] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hSM)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      exact exists_congr fun s => and_congr_right fun _ =>
        ⟨fun ⟨hs, hall⟩ => ZFSet.ext fun z => by
           rw [ZFSet.mem_singleton]; exact ⟨hall z, fun h => h ▸ hs⟩,
         fun h => h ▸ ⟨ZFSet.mem_singleton.mpr rfl, fun z hz => ZFSet.mem_singleton.mp hz⟩⟩)
      hPowXM
  have hF₁Cnt : IsCountableIn M F₁ := isCountableIn_of_subset hF₁M hNM ZFSet.sep_subset hNCnt
  have hF₂Cnt : IsCountableIn M F₂ := by
    let g := ZFSet.sep (fun pr => ∃ A ∈ F₂, ∃ s ∈ S, s ∈ A ∧ pr = ZFSet.pair A s)
      (ZFSet.prod F₂ S)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ A ∈ ρ 1, ∃ s ∈ ρ 2, s ∈ A ∧ ρ 0 = ZFSet.pair A s) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.mem 0 1).and (PureDelta0.isPair 1 0 2)))
      have hD := hRaw.toDefinable1 (M := M) [F₂, S] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hF₂M hSM)
    refine isCountableIn_of_hasInjectionIn hF₂M hSM ⟨g, hgM, ⟨ZFSet.sep_subset, fun A hA => ?_⟩,
      fun A₁ hA₁ A₂ hA₂ s _ h1 h2 => ?_⟩ hSCnt
    · obtain ⟨_, s, hsS, rfl⟩ := ZFSet.mem_sep.mp hA
      refine ⟨s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hA, hsS⟩, {s}, hA, s, hsS,
        ZFSet.mem_singleton.mpr rfl, rfl⟩, fun s' hs' => ?_⟩
      obtain ⟨_, _, _, s₁, _, hs₁, hpq⟩ := ZFSet.mem_sep.mp hs'
      obtain ⟨hEq1, hEq2⟩ := ZFSet.pair_inj.mp hpq
      exact hEq2.trans (ZFSet.mem_singleton.mp (hEq1 ▸ hs₁))
    · obtain ⟨_, _, _, s₁, _, hs₁, hpq1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, s₂, _, hs₂, hpq2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1
      obtain ⟨rfl, hss⟩ := ZFSet.pair_inj.mp hpq2
      subst hss
      obtain ⟨_, a₁, _, hA1⟩ := ZFSet.mem_sep.mp hA₁
      obtain ⟨_, a₂, _, hA2⟩ := ZFSet.mem_sep.mp hA₂
      have h1' : s = a₁ := ZFSet.mem_singleton.mp (hA1 ▸ hs₁)
      have h2' : s = a₂ := ZFSet.mem_singleton.mp (hA2 ▸ hs₂)
      rw [hA1, hA2, ← h1', ← h2']
  let F := insert ∅ (F₁ ∪ F₂)
  have hFM : F ∈ M := TransitiveModel.insert_mem (TransitiveModel.empty_mem M)
    (TransitiveModel.union_mem hF₁M hF₂M)
  have hFCnt : IsCountableIn M F :=
    isCountableIn_insert (TransitiveModel.empty_mem M) (TransitiveModel.union_mem hF₁M hF₂M)
      (isCountableIn_union hF₁M hF₂M hF₁Cnt hF₂Cnt)
  obtain ⟨C, hCM, hCFunc, hCSurj⟩ :=
    hasSurjectionIn_of_hasInjectionIn hFM hW (ZFSet.mem_insert (∅ : ZFSet.{u}) _) hFCnt
  have hFSubPow : F ⊆ TransitiveModel.powersetIn M X := by
    intro A hAF
    rcases ZFSet.mem_insert_iff.mp hAF with rfl | hU
    · exact (TransitiveModel.mem_powersetIn hXM).mpr
        ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
    · rcases ZFSet.mem_union.mp hU with h1 | h2
      · exact (TransitiveModel.mem_powersetIn hXM).mpr
          ⟨TransitiveModel.trans hF₁M h1, (ZFSet.mem_sep.mp h1).2.1⟩
      · exact (ZFSet.mem_sep.mp h2).1
  have hCFunc' : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M X) C :=
    ⟨fun z hz => let ⟨n, hn, A, hAF, hE⟩ := ZFSet.mem_prod.mp (hCFunc.1 hz)
       hE ▸ ZFSet.pair_mem_prod.mpr ⟨hn, hFSubPow hAF⟩, hCFunc.2⟩
  refine hNot ⟨C, hCM, hCFunc', fun x hxX => ?_, fun n hn x hx y hy hxy => ?_⟩
  · by_cases hxS : x ∈ S
    · have hSngF : ({x} : ZFSet.{u}) ∈ F :=
        ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
          ⟨(TransitiveModel.mem_powersetIn hXM).mpr
             ⟨TransitiveModel.singleton_mem (TransitiveModel.trans hXM hxX),
              fun _ hz => (ZFSet.mem_singleton.mp hz) ▸ hxX⟩, x, hxS, rfl⟩)))
      obtain ⟨n, hn, hnSng⟩ := hCSurj {x} hSngF
      exact ⟨n, hn, (apply_eq_of_mem (isFunction_of_isFunc hCFunc) hnSng).symm ▸
        ZFSet.mem_singleton.mpr rfl⟩
    · obtain ⟨A, hAN, hASub, hAHom, hxA⟩ := hAll x hxX hxS
      have hAF : A ∈ F := ZFSet.mem_insert_of_mem _
        (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sep.mpr ⟨hAN, hASub, hAHom⟩)))
      obtain ⟨n, hn, hnA⟩ := hCSurj A hAF
      exact ⟨n, hn, (apply_eq_of_mem (isFunction_of_isFunc hCFunc) hnA).symm ▸ hxA⟩
  · have hCnF : apply C n ∈ F := apply_mem_codomain hCFunc hn
    rcases ZFSet.mem_insert_iff.mp hCnF with h0 | hU
    · exact (ZFSet.notMem_empty _ (h0 ▸ hx)).elim
    · rcases ZFSet.mem_union.mp hU with h1 | h2
      · exact (ZFSet.mem_sep.mp h1).2.2 x hx y hy hxy
      · obtain ⟨_, s, _, hSng⟩ := ZFSet.mem_sep.mp h2
        exact (hxy ((ZFSet.mem_singleton.mp (hSng ▸ hx)).trans
          (ZFSet.mem_singleton.mp (hSng ▸ hy)).symm)).elim

/-- Helper: preimage of `α ∈ ω₁` under an injection `eX : X ↪ ω₁` is in `M` and countable. -/
private theorem oca_eXpre_mem_and_countable {M : Set ZFSet.{u}} [TransitiveModel M]
    {X eX α : ZFSet.{u}} (hXM : X ∈ M) (heXM : eX ∈ M)
    (heXInj : IsInjection X (aleph1In M) eX) (hα1 : α ∈ aleph1In M) :
    let eXpre := ZFSet.sep (fun x => ∃ β ∈ α, ZFSet.pair x β ∈ eX) X
    eXpre ∈ M ∧ IsCountableIn M eXpre := by
  intro eXpre
  have hαM : α ∈ M := TransitiveModel.trans aleph1In_mem hα1
  have hαCnt : IsCountableIn M α := isCountableIn_of_mem_aleph1In hα1
  have heXpreM : eXpre ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ β ∈ ρ 1, ZFSet.pair (ρ 0) β ∈ ρ 2) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
    have hD := hRaw.toDefinable1 (M := M) [α, eX] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hXM
  refine ⟨heXpreM, ?_⟩
  let g := ZFSet.sep (fun pr => ∃ x ∈ eXpre, ∃ β ∈ α, ZFSet.pair x β ∈ eX ∧
      pr = ZFSet.pair x β) (ZFSet.prod eXpre α)
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ β ∈ ρ 2, ZFSet.pair x β ∈ ρ 3 ∧ ρ 0 = ZFSet.pair x β) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and
        (PureDelta0.isPair 1 0 2)))
    have hD := hRaw.toDefinable1 (M := M) [eXpre, α, eX] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem heXpreM hαM)
  refine isCountableIn_of_hasInjectionIn heXpreM hαM
    ⟨g, hgM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x₁ hx₁ x₂ hx₂ β hβ h1 h2 => ?_⟩ hαCnt
  · obtain ⟨_, β, hβα, hxβ⟩ := ZFSet.mem_sep.mp hx
    refine ⟨β, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hβα⟩, x, hx, β, hβα, hxβ,
      rfl⟩, fun β' hβ' => ?_⟩
    obtain ⟨_, _, _, _, _, hxβ', hpq⟩ := ZFSet.mem_sep.mp hβ'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    exact (isFunction_of_isFunc heXInj.1).2 x β' β hxβ' hxβ
  · obtain ⟨_, _, _, _, _, hx1, hpq1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, _, _, _, _, hx2, hpq2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1
    obtain ⟨rfl, hβEq⟩ := ZFSet.pair_inj.mp hpq2
    subst hβEq
    exact heXInj.2 x₁ (ZFSet.mem_sep.mp hx₁).1 x₂ (ZFSet.mem_sep.mp hx₂).1 β
      (isOrdinal_aleph1In.isTransitive.mem_trans hβ hα1) hx1 hx2

/-- Helper: definability of the avoidance predicate in `oca_ch_exists_avoiding_seq`. -/
private theorem oca_ch_good_definable {M : Set ZFSet.{u}} [TransitiveModel M]
    {X eX B base5 enum H R : ZFSet.{u}} (hXM : X ∈ M) (heXM : eX ∈ M) (hBM : B ∈ M)
    (hBase5M : base5 ∈ M) (henumM : enum ∈ M) (hHM : H ∈ M) (hRM : R ∈ M) :
    Definable3 M (fun α r x =>
      x ∈ X ∧ x ∉ ran r ∧ (∀ β ∈ α, ZFSet.pair x β ∉ eX) ∧
      ∀ A ∈ skolemHull H R (base5 ∪ (ran (restrict enum α) ∪ ran r)),
        A ⊆ X → (∀ u ∈ A, ∀ v ∈ A, u ≠ v → ¬ OCAOpenPair B u v) → x ∉ A) := by
  have hFSW : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem TransitiveModel.omega_mem
  have hSkDef : Definable2 M (fun Y S => S = skolemHull H R Y) := definable2_skolemHull hHM hRM
  have hSd : Definable3 M (fun α r sd => sd = base5 ∪ (ran (restrict enum α) ∪ ran r)) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ z ∈ ρ 2, z ∈ ρ 3 ∨ (∃ β ∈ ρ 0, ZFSet.pair β z ∈ ρ 4) ∨ z ∈ ran (ρ 1)) ∧
        (∀ z ∈ ρ 3, z ∈ ρ 2) ∧
        (∀ β ∈ ρ 0, ∀ z ∈ ran (ρ 4), ZFSet.pair β z ∈ ρ 4 → z ∈ ρ 2) ∧
        (∀ z ∈ ran (ρ 1), z ∈ ρ 2)) :=
      ((PureDelta0.ball 2 ((PureDelta0.mem 0 4).or
        ((PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 6)).or (PureDelta0.mem_ran 0 2)))).and
       ((PureDelta0.ball 3 (PureDelta0.mem 0 3)).and
        ((PureDelta0.ball 0 (PureDelta0.ball_ran 5
          ((PureDelta0.pair_mem 1 0 6).imp (PureDelta0.mem 0 4)))).and
         (PureDelta0.ball_ran 1 (PureDelta0.mem 0 3)))))
    have hD := hRaw.toDefinable3 (M := M) [base5, enum] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    refine hD.of_iff fun ρ _ => ?_
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ]
    constructor
    · rintro ⟨h1, h2, h3, h4⟩; ext z
      simp only [ZFSet.mem_union, mem_ran, pair_mem_restrict]
      refine ⟨fun hz => ?_, fun h => ?_⟩
      · rcases h1 z hz with hb | ⟨β, hβα, hβz⟩ | hR
        · exact Or.inl hb
        · exact Or.inr (Or.inl ⟨β, hβz, hβα⟩)
        · exact Or.inr (Or.inr (mem_ran.mp hR))
      · rcases h with hb | ⟨β, hβz, hβα⟩ | ⟨k, hkz⟩
        · exact h2 z hb
        · exact h3 β hβα z (mem_ran.mpr ⟨β, hβz⟩) hβz
        · exact h4 z (mem_ran.mpr ⟨k, hkz⟩)
    · intro hEq; rw [hEq]
      refine ⟨fun z hz => ?_, fun z hz => ZFSet.mem_union.mpr (Or.inl hz),
        fun β hβα z _ hβz => ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr
          (Or.inl (mem_ran.mpr ⟨β, pair_mem_restrict.mpr ⟨hβz, hβα⟩⟩)))),
        fun z hz => ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr (Or.inr hz)))⟩
      rcases ZFSet.mem_union.mp hz with hb | hU
      · exact Or.inl hb
      · rcases ZFSet.mem_union.mp hU with hE | hR
        · obtain ⟨β, hβz⟩ := mem_ran.mp hE
          exact Or.inr (Or.inl ⟨β, (pair_mem_restrict.mp hβz).2, (pair_mem_restrict.mp hβz).1⟩)
        · exact Or.inr (Or.inr hR)
  have hBody : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 4 ∈ ρ 5 ∧ ρ 4 ∉ ran (ρ 3) ∧ (∀ β ∈ ρ 2, ZFSet.pair (ρ 4) β ∉ ρ 6) ∧
      ∀ A ∈ ρ 0, (A ⊆ ρ 5 ∧ ∀ u ∈ A, ∀ v ∈ A, u ≠ v →
        ¬ (∃ s ∈ ρ 7, ∃ t ∈ ρ 7, ZFSet.pair s t ∈ ρ 8 ∧ s ⊆ u ∧ t ⊆ v)) → ρ 4 ∉ A) :=
    (PureDelta0.mem 4 5).and ((PureDelta0.mem_ran 4 3).not.and
      ((PureDelta0.ball 2 (PureDelta0.pair_mem 5 0 7).not).and
       (PureDelta0.ball 0 (((PureDelta0.subset 0 6).and
         (PureDelta0.ball 0 (PureDelta0.ball 1 ((PureDelta0.eq 1 0).not.imp
           (PureDelta0.bex 10 (PureDelta0.bex 11 ((PureDelta0.pair_mem 1 0 13).and
             ((PureDelta0.subset 1 3).and (PureDelta0.subset 0 2))))).not)))).imp
         (PureDelta0.mem 5 0).not))))
  have hBodyD : DefinablePred M (fun ρ =>
      ρ 4 ∈ X ∧ ρ 4 ∉ ran (ρ 3) ∧ (∀ β ∈ ρ 2, ZFSet.pair (ρ 4) β ∉ eX) ∧
      ∀ A ∈ ρ 0, A ⊆ X → (∀ u ∈ A, ∀ v ∈ A, u ≠ v → ¬ OCAOpenPair B u v) → ρ 4 ∉ A) := by
    have hD := ((((hBody.toDefinablePred (M := M)).reindex
      (fun | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 7 | 4 => 8 | 5 => 3 | 6 => 2 | 7 => 1 | _ => 0)).spec
      hBM).spec hFSW).spec heXM |>.spec hXM
    refine hD.of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, OCAOpenPair, and_imp]
  have hEx : Definable3 M (fun α r x => ∃ sd ∈ M, sd = base5 ∪ (ran (restrict enum α) ∪ ran r) ∧
      ∃ N ∈ M, N = skolemHull H R sd ∧
        x ∈ X ∧ x ∉ ran r ∧ (∀ β ∈ α, ZFSet.pair x β ∉ eX) ∧
        ∀ A ∈ N, A ⊆ X → (∀ u ∈ A, ∀ v ∈ A, u ≠ v → ¬ OCAOpenPair B u v) → x ∉ A) :=
    DefinablePred.ex ((hSd.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).and
      (DefinablePred.ex ((hSkDef.reindex (fun | 0 => 1 | _ => 0)).and hBodyD)))
  refine hEx.of_iff fun ρ hρ => ?_
  constructor
  · rintro ⟨_, _, rfl, _, _, rfl, h⟩; exact h
  · intro h
    have hsdM : base5 ∪ (ran (restrict enum (ρ 0)) ∪ ran (ρ 1)) ∈ M :=
      TransitiveModel.union_mem hBase5M
        (TransitiveModel.union_mem (ran_mem (restrict_mem henumM (hρ 0))) (ran_mem (hρ 1)))
    exact ⟨_, hsdM, rfl, _, skolemHull_mem_general hHM hRM hsdM, rfl, h⟩

/-- Helper: definability of the `R`-least choice step in `oca_ch_exists_avoiding_seq`. -/
private theorem oca_ch_seqStep_def {M : Set ZFSet.{u}} [TransitiveModel M]
    {X H R : ZFSet.{u}} (hXM : X ∈ M) (hRM : R ∈ M)
    (hXSubH : X ⊆ H) (hRWO : IsStrictWellOrder H R)
    {Good : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hGoodDef : Definable3 M Good) :
    let GoodSet (α r : ZFSet.{u}) : Set { z // z ∈ H } := { z | z.val ∈ X ∧ Good α r z.val }
    let seqStep (α r : ZFSet.{u}) : ZFSet.{u} :=
      open Classical in
      if h : ∃ x ∈ X, Good α r x then
        (WellFounded.min hRWO.2.2.2.2 (GoodSet α r)
          (let ⟨x, hxX, hxG⟩ := h; ⟨⟨x, hXSubH hxX⟩, hxX, hxG⟩)).val
      else ∅
    Definable3 M (fun α r y => y = seqStep α r) := by
  intro GoodSet seqStep
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hD : Definable3 M (fun α r y =>
      ((∃ x ∈ X, Good α r x) ∧ y ∈ X ∧ Good α r y ∧
        ∀ z ∈ X, Good α r z → ZFSet.pair z y ∉ R) ∨
      ((∀ x ∈ X, ¬ Good α r x) ∧ y = ∅)) :=
    (((DefinablePred.bex_const hTrans hXM
        (hGoodDef.reindex (fun | 0 => 1 | 1 => 2 | _ => 0))).and
      ((Delta0Pred.mem_const hXM 2).toDefinable.and
       ((hGoodDef.reindex (fun | 0 => 0 | 1 => 1 | _ => 2)).and
        (DefinablePred.ball_const hTrans hXM
          ((hGoodDef.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).imp
            (Delta0Pred.pair_mem_const hTrans hNe hRM 0 3).not.toDefinable))))).or
     ((DefinablePred.ball_const hTrans hXM
        (hGoodDef.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).not).and
      (Delta0Pred.isEmpty hTrans hNe 2).toDefinable)).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hD.of_iff fun ρ _ => ?_
  dsimp only [seqStep]; split_ifs with h
  · have hNeS : (GoodSet (ρ 0) (ρ 1)).Nonempty :=
      let ⟨x, hxX, hxG⟩ := h; ⟨⟨x, hXSubH hxX⟩, hxX, hxG⟩
    set m0 := WellFounded.min hRWO.2.2.2.2 (GoodSet (ρ 0) (ρ 1)) hNeS
    obtain ⟨hy₀X, hy₀G⟩ := WellFounded.min_mem hRWO.2.2.2.2 (GoodSet (ρ 0) (ρ 1)) hNeS
    constructor
    · rintro (⟨_, hyX, hyG, hyMin⟩ | ⟨hNo, _⟩)
      · by_contra hne
        rcases hRWO.2.2.2.1 (ρ 2) (hXSubH hyX) m0.val m0.property with hlt | hEq | hgt
        · exact WellFounded.not_lt_min hRWO.2.2.2.2 (GoodSet (ρ 0) (ρ 1))
            (x := ⟨ρ 2, hXSubH hyX⟩) ⟨hyX, hyG⟩ hlt
        · exact hne hEq
        · exact hyMin m0.val hy₀X hy₀G hgt
      · obtain ⟨x, hxX, hxG⟩ := h; exact (hNo x hxX hxG).elim
    · intro hEq; rw [hEq]
      exact Or.inl ⟨h, hy₀X, hy₀G, fun z hzX hzG =>
        WellFounded.not_lt_min hRWO.2.2.2.2 (GoodSet (ρ 0) (ρ 1))
          (x := ⟨z, hXSubH hzX⟩) ⟨hzX, hzG⟩⟩
  · constructor
    · rintro (⟨hEx, _⟩ | ⟨_, hy0⟩)
      · exact (h hEx).elim
      · exact hy0
    · intro hEq; rw [hEq]; exact Or.inr ⟨fun x hxX hxG => h ⟨x, hxX, hxG⟩, rfl⟩

/-- Under `CH`, construct an `ω₁`-sequence `seq : ω₁ → X` and increasing countable elementary
submodels `N_α ≺ H(θ)` with `enum(β), seq(β) ∈ N_α` (`β < α`), avoiding all `K₁`-hom subsets of
`X` in `N_α` and avoiding `eX⁻¹[α]`. -/
private theorem oca_ch_exists_avoiding_seq {M : Set ZFSet.{u}} [TransitiveModel M]
    (hCH : CHIn M) {X eX B : ZFSet.{u}} (hXM : X ∈ M)
    (heXM : eX ∈ M) (heXInj : IsInjection X (aleph1In M) eX)
    (hBM : B ∈ M) (hNot : ¬ OCASigmaK1HomIn M X B) :
    ∃ θ ∈ M, IsRegularCardinalIn M θ ∧ aleph1In M ∈ θ ∧
      ∃ R ∈ M, IsStrictWellOrder (heredCardLtIn M θ) R ∧
      ∃ enum ∈ M, ZFSet.IsFunc (aleph1In M) (cntSubsetsIn M (finSeqs X)) enum ∧
        (∀ W₀ ∈ cntSubsetsIn M (finSeqs X), ∃ δ ∈ aleph1In M, ZFSet.pair δ W₀ ∈ enum) ∧
      ∃ seq ∈ M, ZFSet.IsFunc (aleph1In M) X seq ∧
        (∀ α ∈ aleph1In M, ∀ β ∈ α,
          apply seq α ≠ apply seq β ∧ ZFSet.pair (apply seq α) β ∉ eX) ∧
        ∀ α ∈ aleph1In M,
          let seed := ({X, B, finSeqs ZFSet.omega.{u}, ZFSet.omega.{u}, eX} : ZFSet.{u}) ∪
            (ran (restrict enum α) ∪ ran (restrict seq α))
          let Nα := skolemHull (heredCardLtIn M θ) R seed
          IsCountableElemSubmodel M Nα (heredCardLtIn M θ) ∧
          seed ⊆ Nα ∧
          ∀ A ∈ Nα, A ⊆ X → (∀ u ∈ A, ∀ v ∈ A, u ≠ v → ¬ OCAOpenPair B u v) →
            apply seq α ∉ A := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hFSW : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have hFSX : finSeqs X ∈ M := finSeqs_mem_of_mem hXM
  have hCntFSX : cntSubsetsIn M (finSeqs X) ∈ M := cntSubsetsIn_mem hFSX
  have h0Cnt : (∅ : ZFSet.{u}) ∈ cntSubsetsIn M (finSeqs X) :=
    (mem_cntSubsetsIn hFSX).mpr ⟨TransitiveModel.empty_mem M,
      fun _ h => (ZFSet.notMem_empty _ h).elim, isCountableIn_empty⟩
  obtain ⟨enum, henumM, henumFunc, henumSurj⟩ :=
    hasSurjectionIn_of_hasInjectionIn hCntFSX h1M h0Cnt
      (oca_ch_finSeqs_cntSubsets_inj hCH hXM ⟨eX, heXM, heXInj⟩)
  let base5 : ZFSet.{u} := {X, B, finSeqs ZFSet.omega.{u}, ZFSet.omega.{u}, eX}
  have hBase5M : base5 ∈ M := TransitiveModel.insert_mem hXM (TransitiveModel.insert_mem hBM
    (TransitiveModel.insert_mem hFSW (TransitiveModel.upair_mem hW heXM)))
  let bigParam : ZFSet.{u} :=
    {base5, TransitiveModel.powersetIn M X, finSeqs X, cntSubsetsIn M (finSeqs X), enum, aleph1In M}
  have hBigM : bigParam ∈ M := TransitiveModel.insert_mem hBase5M
    (TransitiveModel.insert_mem (TransitiveModel.powersetIn_mem hXM)
      (TransitiveModel.insert_mem hFSX (TransitiveModel.insert_mem hCntFSX
        (TransitiveModel.upair_mem henumM h1M))))
  obtain ⟨θ, hθM, hθReg, h1θ, hBigH⟩ := exists_regular_uncountable_cardinal_with hBigM
  have hHM : heredCardLtIn M θ ∈ M := heredCardLtIn_mem hθM
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hBase5H : base5 ∈ heredCardLtIn M θ := hHTrans _ hBigH (ZFSet.mem_insert _ _)
  have hBase5SubH : base5 ⊆ heredCardLtIn M θ := fun z hz => hHTrans _ hBase5H hz
  have hXH : X ∈ heredCardLtIn M θ := hBase5SubH (ZFSet.mem_insert _ _)
  have hXSubH : X ⊆ heredCardLtIn M θ := fun z hz => hHTrans _ hXH hz
  have hCntH : cntSubsetsIn M (finSeqs X) ∈ heredCardLtIn M θ := hHTrans _ hBigH (by
    simp only [bigParam, ZFSet.mem_insert_iff, or_true, true_or])
  have hCntSubH : cntSubsetsIn M (finSeqs X) ⊆ heredCardLtIn M θ := fun z hz => hHTrans _ hCntH hz
  obtain ⟨R, hRM, hRWO⟩ := exists_strictWellOrder_mem hHM
  let mkSeed (α r : ZFSet.{u}) : ZFSet.{u} := base5 ∪ (ran (restrict enum α) ∪ ran r)
  let Good (α r x : ZFSet.{u}) : Prop :=
    x ∈ X ∧ x ∉ ran r ∧ (∀ β ∈ α, ZFSet.pair x β ∉ eX) ∧
    ∀ A ∈ skolemHull (heredCardLtIn M θ) R (mkSeed α r),
      A ⊆ X → (∀ u ∈ A, ∀ v ∈ A, u ≠ v → ¬ OCAOpenPair B u v) → x ∉ A
  let GoodSet (α r : ZFSet.{u}) : Set { z // z ∈ heredCardLtIn M θ } :=
    { z | z.val ∈ X ∧ Good α r z.val }
  let seqStep (α r : ZFSet.{u}) : ZFSet.{u} :=
    open Classical in
    if h : ∃ x ∈ X, Good α r x then
      (WellFounded.min hRWO.2.2.2.2 (GoodSet α r)
        (let ⟨x, hxX, hxG⟩ := h; ⟨⟨x, hXSubH hxX⟩, hxX, hxG⟩)).val
    else ∅
  have hGoodDef : Definable3 M Good :=
    oca_ch_good_definable hXM heXM hBM hBase5M henumM hHM hRM
  have hStepDef : Definable3 M (fun α r y => y = seqStep α r) :=
    oca_ch_seqStep_def hXM hRM hXSubH hRWO hGoodDef
  have hStepMem : ∀ α ∈ M, ∀ r ∈ M, seqStep α r ∈ M := fun _ _ _ _ => by
    dsimp only [seqStep]; split_ifs with h
    · exact hTrans hXM (WellFounded.min_mem hRWO.2.2.2.2 (GoodSet _ _)
        (let ⟨x, hxX, hxG⟩ := h; ⟨⟨x, hXSubH hxX⟩, hxX, hxG⟩)).1
    · exact TransitiveModel.empty_mem M
  let seq := wfRecGraph seqStep (aleph1In M)
  have hseqM : seq ∈ M := wfRecGraph_mem hStepMem hStepDef h1M
  have hseqFn : IsFunction seq :=
    ⟨fun p hp => let ⟨α, _, hE⟩ := mem_wfRecGraph.mp hp; ⟨α, _, hE⟩,
     fun α v₁ v₂ h1 h2 => by
       obtain ⟨_, _, hp1⟩ := mem_wfRecGraph.mp h1
       obtain ⟨_, _, hp2⟩ := mem_wfRecGraph.mp h2
       obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
       obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2; rfl⟩
  have hseqDom : dom seq = aleph1In M := by
    ext α; rw [mem_dom]
    exact ⟨fun ⟨v, hv⟩ => let ⟨α', hα', hp⟩ := mem_wfRecGraph.mp hv; (ZFSet.pair_inj.mp hp).1 ▸ hα',
      fun hα => ⟨_, mem_wfRecGraph.mpr ⟨α, hα, rfl⟩⟩⟩
  have hBase5Cnt : IsCountableIn M base5 :=
    isCountableIn_insert hXM (TransitiveModel.insert_mem hBM
      (TransitiveModel.insert_mem hFSW (TransitiveModel.upair_mem hW heXM)))
      (isCountableIn_insert hBM
        (TransitiveModel.insert_mem hFSW (TransitiveModel.upair_mem hW heXM))
        (isCountableIn_insert hFSW (TransitiveModel.upair_mem hW heXM)
          (isCountableIn_upair hW heXM)))
  have hInd : ∀ α ∈ aleph1In M,
      let rα := restrict seq α
      apply seq α ∈ X ∧ Good α rα (apply seq α) ∧
      IsCountableElemSubmodel M (skolemHull (heredCardLtIn M θ) R (mkSeed α rα))
        (heredCardLtIn M θ) ∧
      mkSeed α rα ⊆ skolemHull (heredCardLtIn M θ) R (mkSeed α rα) := by
    intro α hα1
    induction hr : α.rank using WellFoundedLT.induction generalizing α with
    | ind _ ih =>
      have hαM := hTrans h1M hα1
      have hαCnt : IsCountableIn M α := isCountableIn_of_mem_aleph1In hα1
      have hrEq : wfRecGraph seqStep α = restrict seq α := by
        ext z; rw [mem_wfRecGraph, mem_restrict]
        constructor
        · rintro ⟨β, hβα, rfl⟩
          exact ⟨mem_wfRecGraph.mpr ⟨β, isOrdinal_aleph1In.isTransitive.mem_trans hβα hα1, rfl⟩,
            β, hβα, _, rfl⟩
        · rintro ⟨hz, β, hβα, _, rfl⟩
          obtain ⟨β', _, hp⟩ := mem_wfRecGraph.mp hz
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨β, hβα, rfl⟩
      have hAppEq : apply seq α = seqStep α (restrict seq α) := by
        rw [apply_eq_of_mem hseqFn (mem_wfRecGraph.mpr ⟨α, hα1, rfl⟩), wfRec_eq, hrEq]
      have hRanSeqSub : ran (restrict seq α) ⊆ X := fun x hx => by
        obtain ⟨β, hβx⟩ := mem_ran.mp hx
        obtain ⟨hβs, hβα⟩ := pair_mem_restrict.mp hβx
        have hxEq : x = apply seq β := (apply_eq_of_mem hseqFn hβs).symm
        exact hxEq ▸ (ih β.rank (hr ▸ ZFSet.rank_lt_of_mem hβα) β
          (isOrdinal_aleph1In.isTransitive.mem_trans hβα hα1) rfl).1
      have hSdSubH : mkSeed α (restrict seq α) ⊆ heredCardLtIn M θ := fun z hz => by
        rcases ZFSet.mem_union.mp hz with hb | hU
        · exact hBase5SubH hb
        · rcases ZFSet.mem_union.mp hU with hE | hR
          · obtain ⟨β, hβz⟩ := mem_ran.mp hE
            exact hCntSubH (ZFSet.pair_mem_prod.mp (henumFunc.1 (pair_mem_restrict.mp hβz).1)).2
          · exact hXSubH (hRanSeqSub hR)
      have hSdM : mkSeed α (restrict seq α) ∈ M := TransitiveModel.union_mem hBase5M
        (TransitiveModel.union_mem (ran_mem (restrict_mem henumM hαM))
          (ran_mem (restrict_mem hseqM hαM)))
      have hRanCnt : ∀ f ∈ M, IsFunction f → dom f ⊆ α → IsCountableIn M (ran f) :=
        fun f hfM hfFn hfDom => by
          have hfFunc : ZFSet.IsFunc (dom f) (ran f) f :=
            ⟨fun z hz => let ⟨a, b, hE⟩ := hfFn.1 z hz
               hE ▸ ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨b, hE ▸ hz⟩, mem_ran.mpr ⟨a, hE ▸ hz⟩⟩,
             fun a ha => let ⟨b, hab⟩ := mem_dom.mp ha
               ⟨b, hab, fun b' hb' => hfFn.2 a b' b hb' hab⟩⟩
          have hfSurj : HasSurjectionIn M (dom f) (ran f) :=
            ⟨f, hfM, hfFunc, fun b hb => let ⟨a, hab⟩ := mem_ran.mp hb
              ⟨a, mem_dom.mpr ⟨b, hab⟩, hab⟩⟩
          exact isCountableIn_of_hasInjectionIn (ran_mem hfM) (dom_mem hfM)
            (hasInjectionIn_of_hasSurjectionIn (ran_mem hfM) (dom_mem hfM) hfSurj)
            (isCountableIn_of_subset (dom_mem hfM) hαM hfDom hαCnt)
      have hRanEnumCnt : IsCountableIn M (ran (restrict enum α)) :=
        hRanCnt _ (restrict_mem henumM hαM)
          (isFunction_restrict (isFunction_of_isFunc henumFunc))
          (fun _ hz => let ⟨_, hy⟩ := mem_dom.mp hz; (pair_mem_restrict.mp hy).2)
      have hRanSeqCnt : IsCountableIn M (ran (restrict seq α)) :=
        hRanCnt _ (restrict_mem hseqM hαM) (isFunction_restrict hseqFn)
          (fun _ hz => let ⟨_, hy⟩ := mem_dom.mp hz; (pair_mem_restrict.mp hy).2)
      have hSdCnt : IsCountableIn M (mkSeed α (restrict seq α)) :=
        isCountableIn_union hBase5M
          (TransitiveModel.union_mem (ran_mem (restrict_mem henumM hαM))
            (ran_mem (restrict_mem hseqM hαM))) hBase5Cnt
          (isCountableIn_union (ran_mem (restrict_mem henumM hαM))
            (ran_mem (restrict_mem hseqM hαM)) hRanEnumCnt hRanSeqCnt)
      have hEl : IsCountableElemSubmodel M
          (skolemHull (heredCardLtIn M θ) R (mkSeed α (restrict seq α))) (heredCardLtIn M θ) :=
        ⟨skolemHull_mem_general hHM hRM hSdM,
         isCountableIn_skolemHull hHM hRM hSdM hSdSubH hRWO hSdCnt,
         skolemHull_subset_ambient, fun φ ρ hρ => skolemHull_realize_iff hRWO φ ρ hρ⟩
      obtain ⟨heXpreM, heXpreCnt⟩ := oca_eXpre_mem_and_countable hXM heXM heXInj hα1
      let S := ran (restrict seq α) ∪ ZFSet.sep (fun x => ∃ β ∈ α, ZFSet.pair x β ∈ eX) X
      have hSM : S ∈ M := TransitiveModel.union_mem (ran_mem (restrict_mem hseqM hαM)) heXpreM
      have hSCnt : IsCountableIn M S :=
        isCountableIn_union (ran_mem (restrict_mem hseqM hαM)) heXpreM hRanSeqCnt heXpreCnt
      obtain ⟨x₀, hx₀X, hx₀S, hx₀N⟩ := oca_exists_outside_model_and_countable hXM hBM
        hEl.1 hEl.2.1 hSM hSCnt hNot
      have hExGood : ∃ x ∈ X, Good α (restrict seq α) x :=
        ⟨x₀, hx₀X, hx₀X, fun h => hx₀S (ZFSet.mem_union.mpr (Or.inl h)),
         fun β hβα hxβ => hx₀S (ZFSet.mem_union.mpr
           (Or.inr (ZFSet.mem_sep.mpr ⟨hx₀X, β, hβα, hxβ⟩))), hx₀N⟩
      have hNeG : (GoodSet α (restrict seq α)).Nonempty :=
        let ⟨x, hxX, hxG⟩ := hExGood; ⟨⟨x, hXSubH hxX⟩, hxX, hxG⟩
      have hVal : apply seq α =
          (WellFounded.min hRWO.2.2.2.2 (GoodSet α (restrict seq α)) hNeG).val := by
        rw [hAppEq]; dsimp only [seqStep]; simp [hExGood]
      rw [hVal]
      obtain ⟨hyX, hyG⟩ := WellFounded.min_mem hRWO.2.2.2.2 (GoodSet α (restrict seq α)) hNeG
      exact ⟨hyX, hyG, hEl, skolemHull_subset_base hSdSubH⟩
  have hseqFunc : ZFSet.IsFunc (aleph1In M) X seq :=
    ⟨fun z hz => by
       obtain ⟨α, hα1, rfl⟩ := mem_wfRecGraph.mp hz
       have hEq : wfRec seqStep α = apply seq α :=
         (apply_eq_of_mem hseqFn (mem_wfRecGraph.mpr ⟨α, hα1, rfl⟩)).symm
       exact ZFSet.pair_mem_prod.mpr ⟨hα1, hEq ▸ (hInd α hα1).1⟩,
     fun α hα1 => ⟨apply seq α, pair_apply_mem hseqFn (hseqDom.symm ▸ hα1),
       fun v hv => (apply_eq_of_mem hseqFn hv).symm⟩⟩
  refine ⟨θ, hθM, hθReg, h1θ, R, hRM, hRWO, enum, henumM, henumFunc, henumSurj,
    seq, hseqM, hseqFunc, fun α hα1 β hβα => ?_, fun α hα1 => ?_⟩
  · obtain ⟨_, ⟨_, hNotRan, hNotEX, _⟩, _, _⟩ := hInd α hα1
    refine ⟨fun hEq => hNotRan (mem_ran.mpr ⟨β, pair_mem_restrict.mpr
      ⟨hEq ▸ pair_apply_mem hseqFn
        (hseqDom.symm ▸ isOrdinal_aleph1In.isTransitive.mem_trans hβα hα1), hβα⟩⟩), hNotEX β hβα⟩
  · obtain ⟨_, ⟨_, _, _, hNotN⟩, hEl, hSdSub⟩ := hInd α hα1
    exact ⟨hEl, hSdSub, hNotN⟩

/-- Helper: `{ t ∈ U | v ⊆ apply t j }` lies in `N ≺ H(θ)`. -/
private theorem oca_elemSubmodel_sep_prefix_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N U v j : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (hUN : U ∈ N) (hvN : v ∈ N) (hjN : j ∈ N)
    (hUFn : ∀ t ∈ U, IsFunction t ∧ j ∈ dom t) :
    ZFSet.sep (fun t => v ⊆ apply t j) U ∈ N := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hUH := hEl.1 hUN
  have hUM := ((mem_heredCardLtIn hθM hθReg.1).mp hUH).1
  have hvM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hvN)).1
  have hjM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hjN)).1
  have hIff : ∀ t ∈ U, (v ⊆ apply t j) ↔ ∃ u ∈ ran t, ZFSet.pair j u ∈ t ∧ v ⊆ u := by
    intro t htU
    obtain ⟨htFn, hjDom⟩ := hUFn t htU
    constructor
    · intro h
      have hpr := pair_apply_mem htFn hjDom
      exact ⟨apply t j, mem_ran.mpr ⟨j, hpr⟩, hpr, h⟩
    · rintro ⟨u, _, hju, hvu⟩
      rwa [apply_eq_of_mem htFn hju]
  let W := ZFSet.sep (fun t => v ⊆ apply t j) U
  have hWEq : W = ZFSet.sep (fun t => ∃ u ∈ ran t, ZFSet.pair j u ∈ t ∧ v ⊆ u) U := by
    ext t; simp only [W, ZFSet.mem_sep]
    exact and_congr_right fun htU => hIff t htU
  have hWM : W ∈ M := by
    rw [hWEq]
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ u ∈ ran (ρ 0), ZFSet.pair (ρ 2) u ∈ ρ 0 ∧ ρ 1 ⊆ u) :=
      PureDelta0.bex_ran 0 ((PureDelta0.pair_mem 3 0 1).and (PureDelta0.subset 2 0))
    have hD := hRaw.toDefinable1 (M := M) [v, j] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hUM
  have hWH : W ∈ heredCardLtIn M θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hWM hUH ZFSet.sep_subset
  have hPD : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=A, 1=U, 2=v, 3=j`
      (∀ t ∈ ρ 0, t ∈ ρ 1 ∧ ∃ u ∈ ran t, ZFSet.pair (ρ 3) u ∈ t ∧ ρ 2 ⊆ u) ∧
      ∀ t ∈ ρ 1, (∃ u ∈ ran t, ZFSet.pair (ρ 3) u ∈ t ∧ ρ 2 ⊆ u) → t ∈ ρ 0) :=
    (PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
      (PureDelta0.bex_ran 0 ((PureDelta0.pair_mem 5 0 1).and (PureDelta0.subset 4 0))))).and
    (PureDelta0.ball 1 ((PureDelta0.bex_ran 0
      ((PureDelta0.pair_mem 5 0 1).and (PureDelta0.subset 4 0))).imp (PureDelta0.mem 0 1)))
  obtain ⟨φ, _, hφ⟩ := hPD
  let ρP : ℕ → ZFSet.{u} := fun | 0 => U | 1 => v | _ => j
  refine elemSubmodel_mem_of_unique_def hEl (φ := φ) (ρ := ρP)
    (fun i => by rcases i with _ | _ | _ <;> assumption) hWH fun A hAH => ?_
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) (envCons A ρP)
    (fun i => by
      rcases i with _ | _ | _ | _ <;>
        [exact hAH; exact hUH; exact hEl.1 hvN; exact hEl.1 hjN])]
  simp only [envCons_zero, envCons_succ, ρP]
  constructor
  · rintro ⟨h1, h2⟩; ext t; rw [ZFSet.mem_sep]
    exact ⟨fun htA => let ⟨htU, hEx⟩ := h1 t htA; ⟨htU, (hIff t htU).mpr hEx⟩,
      fun ⟨htU, hSub⟩ => h2 t htU ((hIff t htU).mp hSub)⟩
  · rintro rfl
    exact ⟨fun t ht => let ⟨htU, hSub⟩ := ZFSet.mem_sep.mp ht; ⟨htU, (hIff t htU).mp hSub⟩,
      fun t htU hEx => ZFSet.mem_sep.mpr ⟨htU, (hIff t htU).mpr hEx⟩⟩

/-- Helper: `{ t ∈ U | OCAOpenPair B (apply t j) x }` lies in `N ≺ H(θ)`. -/
private theorem oca_elemSubmodel_sep_openPair_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N U B j x : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (hUN : U ∈ N) (hBN : B ∈ N) (hFSWN : finSeqs ZFSet.omega.{u} ∈ N)
    (hjN : j ∈ N) (hxN : x ∈ N)
    (hUFn : ∀ t ∈ U, IsFunction t ∧ j ∈ dom t) :
    ZFSet.sep (fun t => OCAOpenPair B (apply t j) x) U ∈ N := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hUH := hEl.1 hUN
  have hUM := ((mem_heredCardLtIn hθM hθReg.1).mp hUH).1
  have hBM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hBN)).1
  have hFSWM : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem TransitiveModel.omega_mem
  have hjM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hjN)).1
  have hxM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hxN)).1
  have hIff : ∀ t ∈ U, OCAOpenPair B (apply t j) x ↔
      ∃ u ∈ ran t, ZFSet.pair j u ∈ t ∧ OCAOpenPair B u x := by
    intro t htU
    obtain ⟨htFn, hjDom⟩ := hUFn t htU
    constructor
    · intro h; have hpr := pair_apply_mem htFn hjDom
      exact ⟨apply t j, mem_ran.mpr ⟨j, hpr⟩, hpr, h⟩
    · rintro ⟨u, _, hju, h⟩; rwa [apply_eq_of_mem htFn hju]
  let W := ZFSet.sep (fun t => OCAOpenPair B (apply t j) x) U
  have hWEq : W = ZFSet.sep (fun t => ∃ u ∈ ran t, ZFSet.pair j u ∈ t ∧ OCAOpenPair B u x) U := by
    ext t; simp only [W, ZFSet.mem_sep]; exact and_congr_right fun htU => hIff t htU
  have hCond : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=t, 1=B, 2=fsW, 3=j, 4=x`
      ∃ u ∈ ran (ρ 0), ZFSet.pair (ρ 3) u ∈ ρ 0 ∧
        ∃ a ∈ ρ 2, ∃ b ∈ ρ 2, ZFSet.pair a b ∈ ρ 1 ∧ a ⊆ u ∧ b ⊆ ρ 4) :=
    PureDelta0.bex_ran 0 ((PureDelta0.pair_mem 4 0 1).and
      (PureDelta0.bex 3 (PureDelta0.bex 4 ((PureDelta0.pair_mem 1 0 4).and
        ((PureDelta0.subset 1 2).and (PureDelta0.subset 0 7))))))
  have hWM : W ∈ M := by
    rw [hWEq]
    have hD := hCond.toDefinable1 (M := M) [B, finSeqs ZFSet.omega.{u}, j, x] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, OCAOpenPair]) hUM
  have hWH : W ∈ heredCardLtIn M θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hWM hUH ZFSet.sep_subset
  let sh : ℕ → ℕ := fun | 0 => 0 | 1 => 3 | 2 => 4 | 3 => 5 | _ => 6
  have hPD : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=A, 1=U, 2=B, 3=fsW, 4=j, 5=x`
      (∀ t ∈ ρ 0, t ∈ ρ 1 ∧ ∃ u ∈ ran t, ZFSet.pair (ρ 4) u ∈ t ∧
        ∃ a ∈ ρ 3, ∃ b ∈ ρ 3, ZFSet.pair a b ∈ ρ 2 ∧ a ⊆ u ∧ b ⊆ ρ 5) ∧
      ∀ t ∈ ρ 1, (∃ u ∈ ran t, ZFSet.pair (ρ 4) u ∈ t ∧
        ∃ a ∈ ρ 3, ∃ b ∈ ρ 3, ZFSet.pair a b ∈ ρ 2 ∧ a ⊆ u ∧ b ⊆ ρ 5) → t ∈ ρ 0) :=
    ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and (hCond.reindex sh))).and
     (PureDelta0.ball 1 ((hCond.reindex sh).imp (PureDelta0.mem 0 1)))).of_iff fun _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, sh]
  obtain ⟨φ, _, hφ⟩ := hPD
  let ρP : ℕ → ZFSet.{u} := fun | 0 => U | 1 => B | 2 => finSeqs ZFSet.omega.{u} | 3 => j | _ => x
  refine elemSubmodel_mem_of_unique_def hEl (φ := φ) (ρ := ρP)
    (fun i => by rcases i with _ | _ | _ | _ | _ <;> assumption) hWH fun A hAH => ?_
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) (envCons A ρP)
    (fun i => by
      rcases i with _ | _ | _ | _ | _ | _ <;>
        [exact hAH; exact hUH; exact hEl.1 hBN; exact hEl.1 hFSWN;
         exact hEl.1 hjN; exact hEl.1 hxN])]
  simp only [envCons_zero, envCons_succ, ρP]
  constructor
  · rintro ⟨h1, h2⟩; ext t; rw [ZFSet.mem_sep]
    exact ⟨fun htA => let ⟨htU, hEx⟩ := h1 t htA; ⟨htU, (hIff t htU).mpr hEx⟩,
      fun ⟨htU, hOp⟩ => h2 t htU ((hIff t htU).mp hOp)⟩
  · rintro rfl
    exact ⟨fun t ht => let ⟨htU, hOp⟩ := ZFSet.mem_sep.mp ht; ⟨htU, (hIff t htU).mp hOp⟩,
      fun t htU hEx => ZFSet.mem_sep.mpr ⟨htU, (hIff t htU).mpr hEx⟩⟩

/-- Helper: the `K₁`-homogeneous set `Z` in the OCA ccc induction lies in `N ≺ H(θ)`. -/
private theorem oca_elemSubmodel_Z_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N X B W' j : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (hXN : X ∈ N) (hBN : B ∈ N) (hFSWN : finSeqs ZFSet.omega.{u} ∈ N)
    (hW'N : W' ∈ N) (hjN : j ∈ N)
    (hW'Fn : ∀ t ∈ W', IsFunction t ∧ j ∈ dom t) :
    ZFSet.sep (fun x =>
      (∀ v ∈ finSeqs ZFSet.omega.{u}, v ⊆ x → ∃ t ∈ W', v ⊆ apply t j) ∧
      ∀ t ∈ W', ¬ OCAOpenPair B (apply t j) x) X ∈ N := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hXH := hEl.1 hXN
  have hXM := ((mem_heredCardLtIn hθM hθReg.1).mp hXH).1
  have hBM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hBN)).1
  have hFSWM : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem TransitiveModel.omega_mem
  have hW'M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hW'N)).1
  have hjM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hjN)).1
  have hIff1 : ∀ x, (∀ v ∈ finSeqs ZFSet.omega.{u}, v ⊆ x → ∃ t ∈ W', v ⊆ apply t j) ↔
      ∀ v ∈ finSeqs ZFSet.omega.{u}, v ⊆ x →
        ∃ t ∈ W', ∃ u ∈ ran t, ZFSet.pair j u ∈ t ∧ v ⊆ u := fun x =>
    forall_congr' fun v => imp_congr_right fun _ => imp_congr_right fun _ =>
      exists_congr fun t => and_congr_right fun ht =>
        ⟨fun h => let hpr := pair_apply_mem (hW'Fn t ht).1 (hW'Fn t ht).2
           ⟨apply t j, mem_ran.mpr ⟨j, hpr⟩, hpr, h⟩,
         fun ⟨u, _, hju, h⟩ => by rwa [apply_eq_of_mem (hW'Fn t ht).1 hju]⟩
  have hIff2 : ∀ x, (∀ t ∈ W', ¬ OCAOpenPair B (apply t j) x) ↔
      ∀ t ∈ W', ∀ u ∈ ran t, ZFSet.pair j u ∈ t → ¬ OCAOpenPair B u x := fun x =>
    forall_congr' fun t => imp_congr_right fun ht =>
      ⟨fun h u _ hju => by rw [← apply_eq_of_mem (hW'Fn t ht).1 hju]; exact h,
       fun h => let hpr := pair_apply_mem (hW'Fn t ht).1 (hW'Fn t ht).2
         h (apply t j) (mem_ran.mpr ⟨j, hpr⟩) hpr⟩
  let Z := ZFSet.sep (fun x =>
    (∀ v ∈ finSeqs ZFSet.omega.{u}, v ⊆ x → ∃ t ∈ W', v ⊆ apply t j) ∧
    ∀ t ∈ W', ¬ OCAOpenPair B (apply t j) x) X
  have hCond : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=x, 1=B, 2=fsW, 3=W', 4=j`
      (∀ v ∈ ρ 2, v ⊆ ρ 0 → ∃ t ∈ ρ 3, ∃ u ∈ ran t, ZFSet.pair (ρ 4) u ∈ t ∧ v ⊆ u) ∧
      ∀ t ∈ ρ 3, ∀ u ∈ ran t, ZFSet.pair (ρ 4) u ∈ t →
        ¬ (∃ a ∈ ρ 2, ∃ b ∈ ρ 2, ZFSet.pair a b ∈ ρ 1 ∧ a ⊆ u ∧ b ⊆ ρ 0)) :=
    (PureDelta0.ball 2 ((PureDelta0.subset 0 1).imp
      (PureDelta0.bex 4 (PureDelta0.bex_ran 0
        ((PureDelta0.pair_mem 7 0 1).and (PureDelta0.subset 2 0)))))).and
    (PureDelta0.ball 3 (PureDelta0.ball_ran 0 ((PureDelta0.pair_mem 6 0 1).imp
      (PureDelta0.bex 4 (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 5).and
        ((PureDelta0.subset 1 2).and (PureDelta0.subset 0 4))))).not)))
  have hZM : Z ∈ M := by
    have hD := hCond.toDefinable1 (M := M) [B, finSeqs ZFSet.omega.{u}, W', j] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, OCAOpenPair]
      exact and_congr (hIff1 (ρ 0)).symm (hIff2 (ρ 0)).symm) hXM
  have hZH : Z ∈ heredCardLtIn M θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hZM hXH ZFSet.sep_subset
  let sh : ℕ → ℕ := fun | 0 => 0 | 1 => 3 | 2 => 4 | 3 => 5 | _ => 6
  have hPD : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=A, 1=X, 2=B, 3=fsW, 4=W', 5=j`
      (∀ x ∈ ρ 0, x ∈ ρ 1 ∧
        (∀ v ∈ ρ 3, v ⊆ x → ∃ t ∈ ρ 4, ∃ u ∈ ran t, ZFSet.pair (ρ 5) u ∈ t ∧ v ⊆ u) ∧
        ∀ t ∈ ρ 4, ∀ u ∈ ran t, ZFSet.pair (ρ 5) u ∈ t →
          ¬ (∃ a ∈ ρ 3, ∃ b ∈ ρ 3, ZFSet.pair a b ∈ ρ 2 ∧ a ⊆ u ∧ b ⊆ x)) ∧
      ∀ x ∈ ρ 1,
        ((∀ v ∈ ρ 3, v ⊆ x → ∃ t ∈ ρ 4, ∃ u ∈ ran t, ZFSet.pair (ρ 5) u ∈ t ∧ v ⊆ u) ∧
         ∀ t ∈ ρ 4, ∀ u ∈ ran t, ZFSet.pair (ρ 5) u ∈ t →
           ¬ (∃ a ∈ ρ 3, ∃ b ∈ ρ 3, ZFSet.pair a b ∈ ρ 2 ∧ a ⊆ u ∧ b ⊆ x)) → x ∈ ρ 0) :=
    ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and (hCond.reindex sh))).and
     (PureDelta0.ball 1 ((hCond.reindex sh).imp (PureDelta0.mem 0 1)))).of_iff fun _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, sh]
  obtain ⟨φ, _, hφ⟩ := hPD
  let ρP : ℕ → ZFSet.{u} := fun | 0 => X | 1 => B | 2 => finSeqs ZFSet.omega.{u} | 3 => W' | _ => j
  refine elemSubmodel_mem_of_unique_def hEl (φ := φ) (ρ := ρP)
    (fun i => by rcases i with _ | _ | _ | _ | _ <;> assumption) hZH fun A hAH => ?_
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) (envCons A ρP)
    (fun i => by
      rcases i with _ | _ | _ | _ | _ | _ <;>
        [exact hAH; exact hXH; exact hEl.1 hBN; exact hEl.1 hFSWN;
         exact hEl.1 hW'N; exact hEl.1 hjN])]
  simp only [envCons_zero, envCons_succ, ρP]
  constructor
  · rintro ⟨h1, h2⟩; ext x; rw [ZFSet.mem_sep]
    exact ⟨fun hxA => let ⟨hxX, hc1, hc2⟩ := h1 x hxA
        ⟨hxX, (hIff1 x).mpr hc1, (hIff2 x).mpr hc2⟩,
      fun ⟨hxX, hc1, hc2⟩ => h2 x hxX ⟨(hIff1 x).mp hc1, (hIff2 x).mp hc2⟩⟩
  · rintro rfl
    exact ⟨fun x hx => let ⟨hxX, hc1, hc2⟩ := ZFSet.mem_sep.mp hx
        ⟨hxX, (hIff1 x).mp hc1, (hIff2 x).mp hc2⟩,
      fun x hxX ⟨hc1, hc2⟩ => ZFSet.mem_sep.mpr ⟨hxX, (hIff1 x).mpr hc1, (hIff2 x).mpr hc2⟩⟩

/-- Two finite prefixes `v, w ∈ finSeqs ω` of the same function `x : ω → ω` are comparable. -/
private theorem finSeq_subset_linear_of_subset {x v w : ZFSet.{u}}
    (hvFS : v ∈ finSeqs ZFSet.omega.{u}) (hwFS : w ∈ finSeqs ZFSet.omega.{u})
    (hvx : v ⊆ x) (hwx : w ⊆ x) (hxFn : IsFunction x) : v ⊆ w ∨ w ⊆ v := by
  obtain ⟨mv, hmvW, hvF⟩ := mem_finSeqs.mp hvFS
  obtain ⟨mw, hmwW, hwF⟩ := mem_finSeqs.mp hwFS
  obtain ⟨nv, rfl⟩ := mem_omega_iff.mp hmvW
  obtain ⟨nw, rfl⟩ := mem_omega_iff.mp hmwW
  rcases le_total nv nw with hle | hle
  · left; intro z hz
    obtain ⟨j, hjv, a, _, rfl⟩ := ZFSet.mem_prod.mp (hvF.1 hz)
    have hjw : j ∈ zfNat.{u} nw := by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hjv (zfNat_mem_omega nv))
      exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hjv; omega)
    obtain ⟨b, hjb, _⟩ := hwF.2 j hjw
    have hab : a = b := hxFn.2 j a b (hvx hz) (hwx hjb)
    exact hab ▸ hjb
  · right; intro z hz
    obtain ⟨j, hjw, a, _, rfl⟩ := ZFSet.mem_prod.mp (hwF.1 hz)
    have hjv : j ∈ zfNat.{u} nv := by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hjw (zfNat_mem_omega nw))
      exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hjw; omega)
    obtain ⟨b, hjb, _⟩ := hvF.2 j hjv
    have hab : a = b := hxFn.2 j a b (hwx hz) (hvx hjb)
    exact hab ▸ hjb

/-- Helper: pick a uniform prefix length `L : ℕ` separating all off-diagonal pairs of a
`K₀`-clique `s : m → X`. -/
private theorem oca_pick_offdiag_prefix {M : Set ZFSet.{u}} [TransitiveModel M]
    {X B s : ZFSet.{u}} {m : ℕ}
    (hXSub : X ⊆ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u})
    (hsFunc : ZFSet.IsFunc (zfNat.{u} m) X s)
    (hsClique : ∀ i < m, ∀ j < m, i ≠ j →
      OCAOpenPair B (apply s (zfNat.{u} i)) (apply s (zfNat.{u} j))) :
    ∃ L : ℕ,
      (∀ i < m, restrict (apply s (zfNat.{u} i)) (zfNat.{u} L) ∈ finSeqs ZFSet.omega.{u} ∧
        restrict (apply s (zfNat.{u} i)) (zfNat.{u} L) ⊆ apply s (zfNat.{u} i)) ∧
      ∀ i < m, ∀ j < m, i ≠ j →
        ∀ x y, restrict (apply s (zfNat.{u} i)) (zfNat.{u} L) ⊆ x →
          restrict (apply s (zfNat.{u} j)) (zfNat.{u} L) ⊆ y → OCAOpenPair B x y := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hOffL : ∀ i < m, ∀ j < m, i ≠ j →
      ∃ L : ℕ, ∀ x y, restrict (apply s (zfNat.{u} i)) (zfNat.{u} L) ⊆ x →
        restrict (apply s (zfNat.{u} j)) (zfNat.{u} L) ⊆ y → OCAOpenPair B x y := by
    intro i hi j hj hij
    obtain ⟨a, haFS, b, hbFS, habB, has, hbs⟩ := hsClique i hi j hj hij
    obtain ⟨ma, hmaW, haF⟩ := mem_finSeqs.mp haFS
    obtain ⟨mb, hmbW, hbF⟩ := mem_finSeqs.mp hbFS
    obtain ⟨na, rfl⟩ := mem_omega_iff.mp hmaW
    obtain ⟨nb, rfl⟩ := mem_omega_iff.mp hmbW
    refine ⟨max na nb, fun x y hx hy => ⟨a, haFS, b, hbFS, habB,
      fun _ hz => hx (finSeq_subset_restrict_of_subset haF has (fun _ h => by
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans h (zfNat_mem_omega na))
        exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp h; omega)) hz),
      fun _ hz => hy (finSeq_subset_restrict_of_subset hbF hbs (fun _ h => by
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans h (zfNat_mem_omega nb))
        exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp h; omega)) hz)⟩⟩
  let getL (i j : ℕ) : ℕ := open Classical in
    if h : i < m ∧ j < m ∧ i ≠ j then Classical.choose (hOffL i h.1 j h.2.1 h.2.2) else 0
  let L := (Finset.range m).sup fun i => (Finset.range m).sup fun j => getL i j
  refine ⟨L, fun i hi => ?_, fun i hi j hj hij x y hx hy => ?_⟩
  · have hsiX : apply s (zfNat.{u} i) ∈ X := apply_mem_codomain hsFunc (zfNat_mem_iff.mpr hi)
    have hsiF := ((TransitiveModel.mem_funsIn hW hW).mp (hXSub hsiX)).2
    refine ⟨mem_finSeqs.mpr ⟨zfNat L, zfNat_mem_omega L,
      ⟨fun z hz => by
         obtain ⟨hzs, j, hjL, v, rfl⟩ := mem_restrict.mp hz
         exact ZFSet.pair_mem_prod.mpr ⟨hjL, (ZFSet.pair_mem_prod.mp (hsiF.1 hzs)).2⟩,
       fun j hjL => by
         obtain ⟨v, hjv, hu⟩ := hsiF.2 j
           (isOrdinal_omega.isTransitive.mem_trans hjL (zfNat_mem_omega L))
         exact ⟨v, pair_mem_restrict.mpr ⟨hjv, hjL⟩,
           fun v' hv' => hu v' (pair_mem_restrict.mp hv').1⟩⟩⟩,
      fun _ hz => (mem_restrict.mp hz).1⟩
  · have hle : getL i j ≤ L := le_trans
      (Finset.le_sup (f := fun j' => getL i j') (Finset.mem_range.mpr hj))
      (Finset.le_sup (f := fun i' => (Finset.range m).sup (fun j' => getL i' j'))
        (Finset.mem_range.mpr hi))
    have hgetEq : getL i j = Classical.choose (hOffL i hi j hj hij) := by
      dsimp only [getL]; split_ifs with h
      · rfl
      · exact (h ⟨hi, hj, hij⟩).elim
    have hLsub : zfNat.{u} (Classical.choose (hOffL i hi j hj hij)) ⊆ zfNat.{u} L := fun z hz => by
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hz
        (zfNat_mem_omega (Classical.choose (hOffL i hi j hj hij))))
      exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega)
    exact Classical.choose_spec (hOffL i hi j hj hij) x y
      (fun z hz => by
        obtain ⟨hzs, a, ha, b, rfl⟩ := mem_restrict.mp hz
        exact hx (pair_mem_restrict.mpr ⟨hzs, hLsub ha⟩))
      (fun z hz => by
        obtain ⟨hzs, a, ha, b, rfl⟩ := mem_restrict.mp hz
        exact hy (pair_mem_restrict.mpr ⟨hzs, hLsub ha⟩))

/-- Helper: shrink `W₀ ∈ N` by a prefix tuple `u0 : Fin m → finSeqs ω`, preserving membership in
`N` and closure of `s`. -/
private theorem oca_shrink_W0_by_prefix {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N X s W₀ : ZFSet.{u}} {m : ℕ} {u0 : ℕ → ZFSet.{u}}
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (hXSub : X ⊆ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u})
    (hXN : X ∈ N) (hFSWN : finSeqs ZFSet.omega.{u} ∈ N) (hW₀N : W₀ ∈ N)
    (hsFunc : ZFSet.IsFunc (zfNat.{u} m) X s)
    (hW₀Func : ∀ t ∈ W₀, ZFSet.IsFunc (zfNat.{u} m) X t)
    (hu0Props : ∀ i < m, u0 i ∈ finSeqs ZFSet.omega.{u} ∧ u0 i ⊆ apply s (zfNat.{u} i))
    (hCl₀ : ∀ u : ℕ → ZFSet.{u},
      (∀ i < m, u i ∈ finSeqs ZFSet.omega.{u} ∧ u i ⊆ apply s (zfNat.{u} i)) →
      ∃ t ∈ W₀, ∀ i < m, u i ⊆ apply t (zfNat.{u} i)) :
    ∃ Wm ∈ N, Wm ⊆ W₀ ∧
      (∀ t ∈ Wm, ∀ i < m, u0 i ⊆ apply t (zfNat.{u} i)) ∧
      ∀ u : ℕ → ZFSet.{u},
        (∀ i < m, u i ∈ finSeqs ZFSet.omega.{u} ∧ u i ⊆ apply s (zfNat.{u} i)) →
        ∃ t ∈ Wm, ∀ i < m, u i ⊆ apply t (zfNat.{u} i) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFSWSub : finSeqs ZFSet.omega.{u} ⊆ N :=
    elemSubmodel_countable_subset hθM hθReg hWθ hEl hFSWN isCountableIn_finSeqs_omega_in
  have hNatInN : ∀ k : ℕ, zfNat.{u} k ∈ N := fun k =>
    elemSubmodel_omega_subset hθM hθReg hWθ hEl ⟨X, hXN⟩ (zfNat_mem_omega k)
  suffices hR : ∀ r ≤ m, ∃ Wr ∈ N, Wr ⊆ W₀ ∧
      ∀ t, t ∈ Wr ↔ t ∈ W₀ ∧ ∀ i < r, u0 i ⊆ apply t (zfNat.{u} i) by
    obtain ⟨Wm, hWmN, hWmSub, hWmIff⟩ := hR m le_rfl
    refine ⟨Wm, hWmN, hWmSub, fun t ht => ((hWmIff t).mp ht).2, fun u hu => ?_⟩
    let u' (i : ℕ) : ZFSet.{u} := open Classical in
      if h : i < m then if u i ⊆ u0 i then u0 i else u i else ∅
    have hu' : ∀ i < m, u' i ∈ finSeqs ZFSet.omega.{u} ∧ u' i ⊆ apply s (zfNat.{u} i) := by
      intro i hi; dsimp only [u']; simp only [hi, ↓reduceDIte]; split_ifs
      · exact hu0Props i hi
      · exact hu i hi
    obtain ⟨t, htW₀, htu'⟩ := hCl₀ u' hu'
    have hBoth : ∀ i < m, u i ⊆ apply t (zfNat.{u} i) ∧ u0 i ⊆ apply t (zfNat.{u} i) := by
      intro i hi
      have hsiFn := isFunction_of_isFunc ((TransitiveModel.mem_funsIn hW hW).mp
        (hXSub (apply_mem_codomain hsFunc (zfNat_mem_iff.mpr hi)))).2
      have h1 := htu' i hi; dsimp only [u'] at h1; simp only [hi, ↓reduceDIte] at h1
      by_cases hsub : u i ⊆ u0 i
      · simp only [hsub, ↓reduceIte] at h1; exact ⟨fun _ hz => h1 (hsub hz), h1⟩
      · simp only [hsub, ↓reduceIte] at h1
        rcases finSeq_subset_linear_of_subset (hu i hi).1 (hu0Props i hi).1 (hu i hi).2
          (hu0Props i hi).2 hsiFn with hle | hge
        · exact (hsub hle).elim
        · exact ⟨h1, fun _ hz => h1 (hge hz)⟩
    exact ⟨t, (hWmIff t).mpr ⟨htW₀, fun i hi => (hBoth i hi).2⟩, fun i hi => (hBoth i hi).1⟩
  intro r hr; induction r with
  | zero => exact ⟨W₀, hW₀N, fun _ h => h, fun t => ⟨fun h => ⟨h, fun _ hi => by omega⟩, And.left⟩⟩
  | succ r ih =>
    obtain ⟨Wr, hWrN, hWrSub, hWrIff⟩ := ih (Nat.le_of_succ_le hr)
    have hFn : ∀ t ∈ Wr, IsFunction t ∧ zfNat.{u} r ∈ dom t := fun t ht =>
      ⟨isFunction_of_isFunc (hW₀Func t (hWrSub ht)),
       (dom_eq_of_isFunc (hW₀Func t (hWrSub ht))).symm ▸ zfNat_mem_iff.mpr hr⟩
    refine ⟨ZFSet.sep (fun t => u0 r ⊆ apply t (zfNat.{u} r)) Wr,
      oca_elemSubmodel_sep_prefix_mem hθM hθReg hEl hWrN (hFSWSub (hu0Props r hr).1)
        (hNatInN r) hFn, fun _ h => hWrSub (ZFSet.sep_subset h), fun t => ?_⟩
    rw [ZFSet.mem_sep, hWrIff t]
    exact ⟨fun ⟨⟨h0, hlt⟩, hr'⟩ => ⟨h0, fun i hi => by
        rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h1 | rfl <;> [exact hlt i h1; exact hr']⟩,
      fun ⟨h0, hall⟩ => ⟨⟨h0, fun i hi => hall i (Nat.lt_succ_of_lt hi)⟩,
        hall r (Nat.lt_succ_self r)⟩⟩

/-- Core descending induction for CCC of Todorčević's OCA poset: given `s` a `K₀`-clique in the
closure of `W₀ ∈ N_{e(0)}`, there exists `t ∈ W₀` with `OCAOpenPair B (t(i)) (s(j))` for all
`i, j < m`. -/
private theorem oca_find_compat_in_W0 {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ R X B enum seq eX : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (h1θ : aleph1In M ∈ θ)
    (hXSub : X ⊆ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u})
    (hNProps : ∀ α ∈ aleph1In M,
      let seed := ({X, B, finSeqs ZFSet.omega.{u}, ZFSet.omega.{u}, eX} : ZFSet.{u}) ∪
        (ran (restrict enum α) ∪ ran (restrict seq α))
      let Nα := skolemHull (heredCardLtIn M θ) R seed
      IsCountableElemSubmodel M Nα (heredCardLtIn M θ) ∧
      seed ⊆ Nα ∧
      ∀ A ∈ Nα, A ⊆ X → (∀ u ∈ A, ∀ v ∈ A, u ≠ v → ¬ OCAOpenPair B u v) → apply seq α ∉ A)
    (hseqFunc : ZFSet.IsFunc (aleph1In M) X seq)
    {m : ℕ} (hmPos : 0 < m) {e : ℕ → ZFSet.{u}}
    (he1 : ∀ i < m, e i ∈ aleph1In M)
    (heInc : ∀ i j, i < j → j < m → e i ∈ e j)
    {s W₀ : ZFSet.{u}} (hsFunc : ZFSet.IsFunc (zfNat.{u} m) X s)
    (hsEq : ∀ i < m, apply s (zfNat.{u} i) = apply seq (e i))
    (hsClique : ∀ i < m, ∀ j < m, i ≠ j →
      OCAOpenPair B (apply s (zfNat.{u} i)) (apply s (zfNat.{u} j)))
    (hW₀N : W₀ ∈ skolemHull (heredCardLtIn M θ) R
      (({X, B, finSeqs ZFSet.omega.{u}, ZFSet.omega.{u}, eX} : ZFSet.{u}) ∪
        (ran (restrict enum (e 0)) ∪ ran (restrict seq (e 0)))))
    (hW₀Func : ∀ t ∈ W₀, ZFSet.IsFunc (zfNat.{u} m) X t)
    (hCl₀ : ∀ u : ℕ → ZFSet.{u},
      (∀ i < m, u i ∈ finSeqs ZFSet.omega.{u} ∧ u i ⊆ apply s (zfNat.{u} i)) →
      ∃ t ∈ W₀, ∀ i < m, u i ⊆ apply t (zfNat.{u} i)) :
    ∃ t ∈ W₀, ∀ i < m, ∀ j < m, OCAOpenPair B (apply t (zfNat.{u} i)) (apply s (zfNat.{u} j)) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWθ : ZFSet.omega.{u} ∈ θ := hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  let seed (α : ZFSet.{u}) : ZFSet.{u} :=
    ({X, B, finSeqs ZFSet.omega.{u}, ZFSet.omega.{u}, eX} : ZFSet.{u}) ∪
      (ran (restrict enum α) ∪ ran (restrict seq α))
  let N (α : ZFSet.{u}) : ZFSet.{u} := skolemHull (heredCardLtIn M θ) R (seed α)
  have hBaseIn : ∀ α ∈ aleph1In M,
      X ∈ N α ∧ B ∈ N α ∧ finSeqs ZFSet.omega.{u} ∈ N α ∧ ZFSet.omega.{u} ∈ N α := fun α hα => by
    have hS := (hNProps α hα).2.1
    refine ⟨hS (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_insert _ _))),
      hS (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))),
      hS (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_insert _ _))))),
      hS (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_pair.mpr (Or.inl rfl)))))))⟩
  have hN0El := (hNProps (e 0) (he1 0 hmPos)).1.2.2
  have hFSWSubN0 : finSeqs ZFSet.omega.{u} ⊆ N (e 0) :=
    elemSubmodel_countable_subset hθM hθReg hWθ hN0El (hBaseIn (e 0) (he1 0 hmPos)).2.2.1
      isCountableIn_finSeqs_omega_in
  have hNatInN : ∀ α ∈ aleph1In M, ∀ k : ℕ, zfNat.{u} k ∈ N α := fun α hα k =>
    elemSubmodel_omega_subset hθM hθReg hWθ (hNProps α hα).1.2.2 ⟨X, (hBaseIn α hα).1⟩
      (zfNat_mem_omega k)
  obtain ⟨L, hu0Props, hL⟩ := oca_pick_offdiag_prefix hXSub hsFunc hsClique
  let u0 (i : ℕ) : ZFSet.{u} := restrict (apply s (zfNat.{u} i)) (zfNat.{u} L)
  obtain ⟨Wm, hWmN, hWmSub, hWmU0, hWmCl⟩ := oca_shrink_W0_by_prefix hθM hθReg hWθ hN0El hXSub
    (hBaseIn (e 0) (he1 0 hmPos)).1 (hBaseIn (e 0) (he1 0 hmPos)).2.2.1 hW₀N hsFunc hW₀Func
    hu0Props hCl₀
  suffices hDiag :
      ∃ t ∈ Wm, ∀ i < m, OCAOpenPair B (apply t (zfNat.{u} i)) (apply s (zfNat.{u} i)) by
    obtain ⟨t, htWm, htDiag⟩ := hDiag
    refine ⟨t, hWmSub htWm, fun i hi j hj => ?_⟩
    by_cases hij : i = j
    · subst hij; exact htDiag i hi
    · exact hL i hi j hj hij _ _ (hWmU0 t htWm i hi) (hu0Props j hj).2
  by_contra hNoDiag; push Not at hNoDiag
  have hDesc : ∀ d ≤ m, ∃ W ∈ N (e 0), W ⊆ Wm ∧
      (∀ u : ℕ → ZFSet.{u},
        (∀ i < m, u i ∈ finSeqs ZFSet.omega.{u} ∧ u i ⊆ apply s (zfNat.{u} i)) →
        ∃ t ∈ W, ∀ i < m, u i ⊆ apply t (zfNat.{u} i)) ∧
      ∀ t ∈ W, ∃ i < m - d, ¬ OCAOpenPair B (apply t (zfNat.{u} i)) (apply s (zfNat.{u} i)) := by
    intro d hd; induction d with
    | zero => exact ⟨Wm, hWmN, fun _ h => h, hWmCl, fun t ht => hNoDiag t ht⟩
    | succ d ih =>
      obtain ⟨W, hWN0, hWSub, hWCl, hWBad⟩ := ih (Nat.le_of_succ_le hd)
      set k := m - (d + 1)
      have hkm : k < m := by omega
      have hmd : m - d = k + 1 := by omega
      have hEk1 : e k ∈ aleph1In M := he1 k hkm
      have hNEkEl := (hNProps (e k) hEk1).1.2.2
      have hN0SubNk : N (e 0) ⊆ N (e k) := by
        rcases Nat.eq_zero_or_pos k with hk0 | hkPos
        · rw [hk0]
        · have he0k : e 0 ∈ e k := heInc 0 k hkPos hkm
          have hOrdEk := isOrdinal_aleph1In.mem hEk1
          have hSdSub : seed (e 0) ⊆ seed (e k) := fun z hz => by
            rcases ZFSet.mem_union.mp hz with hb | hU
            · exact ZFSet.mem_union.mpr (Or.inl hb)
            · rcases ZFSet.mem_union.mp hU with hE | hR
              · obtain ⟨β, hβ⟩ := mem_ran.mp hE
                obtain ⟨h1, h2⟩ := pair_mem_restrict.mp hβ
                exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr (Or.inl (mem_ran.mpr
                  ⟨β, pair_mem_restrict.mpr
                    ⟨h1, hOrdEk.isTransitive.mem_trans h2 he0k⟩⟩))))
              · obtain ⟨β, hβ⟩ := mem_ran.mp hR
                obtain ⟨h1, h2⟩ := pair_mem_restrict.mp hβ
                exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr (Or.inr (mem_ran.mpr
                  ⟨β, pair_mem_restrict.mpr
                    ⟨h1, hOrdEk.isTransitive.mem_trans h2 he0k⟩⟩))))
          have hHSub : ∀ α ∈ aleph1In M, seed α ⊆ heredCardLtIn M θ := fun α hα z hz =>
            (hNProps α hα).1.2.2.1 ((hNProps α hα).2.1 hz)
          exact skolemHull_mono (hHSub (e 0) (he1 0 hmPos)) (hHSub (e k) hEk1) hSdSub
      have hWNk : W ∈ N (e k) := hN0SubNk hWN0
      have hW'Ex : ∃ W' ∈ N (e k), W' ⊆ W ∧
          ∀ t, t ∈ W' ↔ t ∈ W ∧ ∀ i < k,
            OCAOpenPair B (apply t (zfNat.{u} i)) (apply s (zfNat.{u} i)) := by
        suffices hR : ∀ r ≤ k, ∃ Wr ∈ N (e k), Wr ⊆ W ∧
            ∀ t, t ∈ Wr ↔ t ∈ W ∧ ∀ i < r,
              OCAOpenPair B (apply t (zfNat.{u} i)) (apply s (zfNat.{u} i)) from hR k le_rfl
        intro r hr; induction r with
        | zero =>
          exact ⟨W, hWNk, fun _ h => h, fun t => ⟨fun h => ⟨h, fun _ hi => by omega⟩, And.left⟩⟩
        | succ r ihr =>
          obtain ⟨Wr, hWrN, hWrSub, hWrIff⟩ := ihr (Nat.le_of_succ_le hr)
          have hrm : r < m := lt_trans hr hkm
          have hsrN : apply s (zfNat.{u} r) ∈ N (e k) := by
            rw [hsEq r hrm]
            exact (hNProps (e k) hEk1).2.1 (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr
              (Or.inr (mem_ran.mpr ⟨e r, pair_mem_restrict.mpr
                ⟨pair_apply_mem (isFunction_of_isFunc hseqFunc)
                  ((dom_eq_of_isFunc hseqFunc).symm ▸ he1 r hrm), heInc r k hr hkm⟩⟩)))))
          have hFn : ∀ t ∈ Wr, IsFunction t ∧ zfNat.{u} r ∈ dom t := fun t ht =>
            ⟨isFunction_of_isFunc (hW₀Func t (hWmSub (hWSub (hWrSub ht)))),
             (dom_eq_of_isFunc (hW₀Func t (hWmSub (hWSub (hWrSub ht))))).symm ▸
               zfNat_mem_iff.mpr hrm⟩
          refine ⟨ZFSet.sep
              (fun t => OCAOpenPair B (apply t (zfNat.{u} r)) (apply s (zfNat.{u} r))) Wr,
            oca_elemSubmodel_sep_openPair_mem hθM hθReg hNEkEl hWrN (hBaseIn (e k) hEk1).2.1
              (hBaseIn (e k) hEk1).2.2.1 (hNatInN (e k) hEk1 r) hsrN hFn,
            fun _ h => hWrSub (ZFSet.sep_subset h), fun t => ?_⟩
          rw [ZFSet.mem_sep, hWrIff t]
          exact ⟨fun ⟨⟨h0, hlt⟩, hr'⟩ => ⟨h0, fun i hi => by
              rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h1 | rfl <;> [exact hlt i h1; exact hr']⟩,
            fun ⟨h0, hall⟩ => ⟨⟨h0, fun i hi => hall i (Nat.lt_succ_of_lt hi)⟩,
              hall r (Nat.lt_succ_self r)⟩⟩
      obtain ⟨W', hW'Nk, hW'Sub, hW'Iff⟩ := hW'Ex
      have hW'Fn : ∀ t ∈ W', IsFunction t ∧ zfNat.{u} k ∈ dom t := fun t ht =>
        ⟨isFunction_of_isFunc (hW₀Func t (hWmSub (hWSub (hW'Sub ht)))),
         (dom_eq_of_isFunc (hW₀Func t (hWmSub (hWSub (hW'Sub ht))))).symm ▸ zfNat_mem_iff.mpr hkm⟩
      let Z := ZFSet.sep (fun x =>
        (∀ v ∈ finSeqs ZFSet.omega.{u}, v ⊆ x → ∃ t ∈ W', v ⊆ apply t (zfNat.{u} k)) ∧
        ∀ t ∈ W', ¬ OCAOpenPair B (apply t (zfNat.{u} k)) x) X
      have hZNk : Z ∈ N (e k) := oca_elemSubmodel_Z_mem hθM hθReg hNEkEl (hBaseIn (e k) hEk1).1
        (hBaseIn (e k) hEk1).2.1 (hBaseIn (e k) hEk1).2.2.1 hW'Nk (hNatInN (e k) hEk1 k) hW'Fn
      have hZHom : ∀ x ∈ Z, ∀ y ∈ Z, x ≠ y → ¬ OCAOpenPair B x y := by
        intro x hxZ y hyZ _ ⟨a, haFS, b, hbFS, habB, hax, hby⟩
        obtain ⟨t, htW', hat⟩ := (ZFSet.mem_sep.mp hxZ).2.1 a haFS hax
        exact (ZFSet.mem_sep.mp hyZ).2.2 t htW' ⟨a, haFS, b, hbFS, habB, hat, hby⟩
      have hskNotZ : apply s (zfNat.{u} k) ∉ Z := by
        rw [hsEq k hkm]; exact (hNProps (e k) hEk1).2.2 Z hZNk ZFSet.sep_subset hZHom
      have hskBad : ∀ t ∈ W', ¬ OCAOpenPair B (apply t (zfNat.{u} k)) (apply s (zfNat.{u} k)) := by
        intro t htW' hOp; obtain ⟨htW, htLt⟩ := (hW'Iff t).mp htW'
        obtain ⟨i, hi, hiNot⟩ := hWBad t htW; rw [hmd] at hi
        rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h1 | rfl
        · exact hiNot (htLt i h1)
        · exact hiNot hOp
      have hskX : apply s (zfNat.{u} k) ∈ X := apply_mem_codomain hsFunc (zfNat_mem_iff.mpr hkm)
      have hExV : ∃ v ∈ finSeqs ZFSet.omega.{u}, v ⊆ apply s (zfNat.{u} k) ∧
          ∀ t ∈ W', ¬ (v ⊆ apply t (zfNat.{u} k)) := by
        by_contra hNoV; push Not at hNoV
        exact hskNotZ (ZFSet.mem_sep.mpr ⟨hskX, hNoV, hskBad⟩)
      obtain ⟨v, hvFS, hvs, hvNotW'⟩ := hExV
      have hWFn : ∀ t ∈ W, IsFunction t ∧ zfNat.{u} k ∈ dom t := fun t ht =>
        ⟨isFunction_of_isFunc (hW₀Func t (hWmSub (hWSub ht))),
         (dom_eq_of_isFunc (hW₀Func t (hWmSub (hWSub ht)))).symm ▸ zfNat_mem_iff.mpr hkm⟩
      refine ⟨ZFSet.sep (fun t => v ⊆ apply t (zfNat.{u} k)) W,
        oca_elemSubmodel_sep_prefix_mem hθM hθReg hN0El hWN0 (hFSWSubN0 hvFS)
          (hNatInN (e 0) (he1 0 hmPos) k) hWFn,
        fun _ h => hWSub (ZFSet.sep_subset h), fun u hu => ?_, fun t ht => ?_⟩
      · let u' (i : ℕ) : ZFSet.{u} := open Classical in
          if i = k then if u k ⊆ v then v else u k else u i
        have hu' : ∀ i < m, u' i ∈ finSeqs ZFSet.omega.{u} ∧ u' i ⊆ apply s (zfNat.{u} i) := by
          intro i hi; dsimp only [u']; split_ifs with h1 h2
          · subst h1; exact ⟨hvFS, hvs⟩
          · subst h1; exact hu k hi
          · exact hu i hi
        obtain ⟨t, htW, htu'⟩ := hWCl u' hu'
        have hskFn := isFunction_of_isFunc ((TransitiveModel.mem_funsIn hW hW).mp (hXSub hskX)).2
        have htk : u k ⊆ apply t (zfNat.{u} k) ∧ v ⊆ apply t (zfNat.{u} k) := by
          have h1 := htu' k hkm; dsimp only [u'] at h1; simp only [↓reduceIte] at h1
          by_cases hsub : u k ⊆ v
          · simp only [hsub, ↓reduceIte] at h1; exact ⟨fun _ hz => h1 (hsub hz), h1⟩
          · simp only [hsub, ↓reduceIte] at h1
            rcases finSeq_subset_linear_of_subset (hu k hkm).1 hvFS (hu k hkm).2 hvs hskFn with
              hle | hge
            · exact (hsub hle).elim
            · exact ⟨h1, fun _ hz => h1 (hge hz)⟩
        refine ⟨t, ZFSet.mem_sep.mpr ⟨htW, htk.2⟩, fun i hi => ?_⟩
        by_cases hik : i = k
        · subst hik; exact htk.1
        · have h1 := htu' i hi; dsimp only [u'] at h1; simpa [hik] using h1
      · obtain ⟨htW, hvt⟩ := ZFSet.mem_sep.mp ht
        by_contra hAll; push Not at hAll
        exact hvNotW' t ((hW'Iff t).mpr ⟨htW, hAll⟩) hvt
  obtain ⟨W, _, _, hWCl, hWBad⟩ := hDesc m le_rfl
  have h0FS : (∅ : ZFSet.{u}) ∈ finSeqs ZFSet.omega.{u} := mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
    ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩⟩
  obtain ⟨t, htW, _⟩ :=
    hWCl (fun _ => ∅) (fun _ _ => ⟨h0FS, fun _ h => (ZFSet.notMem_empty _ h).elim⟩)
  obtain ⟨i, hi, _⟩ := hWBad t htW
  omega

/-- Helper: every nonempty finite subset `F ⊆ aleph1In M` has a maximum element. -/
private theorem oca_exists_max_ordinal {M : Set ZFSet.{u}} [TransitiveModel M]
    {m : ℕ} {F f : ZFSet.{u}}
    (hFSub : F ⊆ aleph1In M) (hfBij : IsBijection (zfNat.{u} (m + 1)) F f) :
    ∃ αMax ∈ F, ∀ α ∈ F, α ≠ αMax → α ∈ αMax := by
  suffices hK : ∀ k ≤ m, ∃ α ∈ F, ∀ j ≤ k,
      apply f (zfNat.{u} j) = α ∨ apply f (zfNat.{u} j) ∈ α by
    obtain ⟨αMax, hαMaxF, hAll⟩ := hK m le_rfl
    refine ⟨αMax, hαMaxF, fun α hαF hne => ?_⟩
    obtain ⟨j, hj, hjα⟩ := hfBij.2.2 α hαF
    obtain ⟨jn, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega (m + 1)))
    have hjn : jn ≤ m := Nat.lt_succ_iff.mp (zfNat_mem_iff.mp hj)
    have hEq : α = apply f (zfNat.{u} jn) :=
      (apply_eq_of_mem (isFunction_of_isFunc hfBij.1.1) hjα).symm
    rcases hAll jn hjn with h1 | h2
    · exact (hne (hEq.trans h1)).elim
    · exact hEq ▸ h2
  intro k hk; induction k with
  | zero =>
    refine ⟨apply f (zfNat.{u} 0), apply_mem_codomain hfBij.1.1
      (zfNat_mem_iff.mpr (Nat.zero_lt_succ m)),
      fun j hj => Or.inl (by rw [Nat.eq_zero_of_le_zero hj])⟩
  | succ k ihk =>
    obtain ⟨α, hαF, hLe⟩ := ihk (Nat.le_of_succ_le hk)
    let β := apply f (zfNat.{u} (k + 1))
    have hβF : β ∈ F := apply_mem_codomain hfBij.1.1 (zfNat_mem_iff.mpr (Nat.lt_succ_of_le hk))
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem (hFSub hαF))
        (isOrdinal_aleph1In.mem (hFSub hβF)) with hlt | hEq | hgt
    · refine ⟨β, hβF, fun j hj => ?_⟩
      rcases Nat.eq_or_lt_of_le hj with rfl | hjl
      · exact Or.inl rfl
      · rcases hLe j (Nat.lt_succ_iff.mp hjl) with h1 | h2
        · exact Or.inr (h1 ▸ hlt)
        · exact Or.inr ((isOrdinal_aleph1In.mem (hFSub hβF)).isTransitive.mem_trans h2 hlt)
    · refine ⟨α, hαF, fun j hj => ?_⟩
      rcases Nat.eq_or_lt_of_le hj with rfl | hjl
      · exact Or.inl hEq.symm
      · exact hLe j (Nat.lt_succ_iff.mp hjl)
    · refine ⟨α, hαF, fun j hj => ?_⟩
      rcases Nat.eq_or_lt_of_le hj with rfl | hjl
      · exact Or.inr hgt
      · exact hLe j (Nat.lt_succ_iff.mp hjl)

/-- Helper: every `m`-element subset `F ⊆ aleph1In M` admits a strictly increasing enumeration
`e : zfNat m → F` in `M`. -/
private theorem oca_sort_finite_ordinals {M : Set ZFSet.{u}} [TransitiveModel M] :
    ∀ (m : ℕ) {F : ZFSet.{u}}, F ∈ M → F ⊆ aleph1In M →
      (∃ f ∈ M, IsBijection (zfNat.{u} m) F f) →
      ∃ e ∈ M, ZFSet.IsFunc (zfNat.{u} m) F e ∧ ran e = F ∧
        ∀ i < m, ∀ j < m, i < j → apply e (zfNat.{u} i) ∈ apply e (zfNat.{u} j) := by
  intro m; induction m with
  | zero =>
    intro F _ _ ⟨f, _, hfBij⟩
    have hF0 : F = ∅ := ZFSet.ext fun z => by
      simp only [ZFSet.notMem_empty, iff_false]; intro hz
      obtain ⟨j, hj, _⟩ := hfBij.2.2 z hz
      exact ZFSet.notMem_empty _ hj
    subst hF0
    exact ⟨∅, TransitiveModel.empty_mem M,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩,
      ZFSet.ext fun _ => by simp [mem_ran], fun _ hi => by omega⟩
  | succ m ih =>
    intro F hFM hFSub ⟨f, hfM, hfBij⟩
    obtain ⟨αMax, hαMaxF, hαMax⟩ := oca_exists_max_ordinal hFSub hfBij
    let F' := F \ {αMax}
    have hαMaxM : αMax ∈ M := TransitiveModel.trans hFM hαMaxF
    have hF'M : F' ∈ M := TransitiveModel.sdiff_mem hFM (TransitiveModel.singleton_mem hαMaxM)
    -- Swap `αMax` to the top index `m` in `f` to get a bijection `zfNat m ↔ F'`.
    obtain ⟨j₀, hj₀, hj₀Max⟩ := hfBij.2.2 αMax hαMaxF
    let top := apply f (zfNat.{u} m)
    have htopF : top ∈ F := apply_mem_codomain hfBij.1.1 (zfNat_mem_iff.mpr (Nat.lt_succ_self m))
    have htopM : top ∈ M := TransitiveModel.trans hFM htopF
    have hj₀M : j₀ ∈ M := TransitiveModel.trans TransitiveModel.omega_mem
      (isOrdinal_omega.isTransitive.mem_trans hj₀ (zfNat_mem_omega (m + 1)))
    let f' := ZFSet.sep (fun pr => ∃ j ∈ zfNat.{u} m,
        (j = j₀ ∧ pr = ZFSet.pair j top) ∨ (j ≠ j₀ ∧ pr ∈ f ∧ ∃ y, pr = ZFSet.pair j y))
      (ZFSet.prod (zfNat.{u} m) F')
    have hmM : zfNat.{u} m ∈ M :=
      TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega m)
    have hf'M : f' ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ j ∈ ρ 1, (j = ρ 2 ∧ ρ 0 = ZFSet.pair j (ρ 3)) ∨
            (j ≠ ρ 2 ∧ ρ 0 ∈ ρ 4 ∧ ∃ y ∈ ρ 5, ρ 0 = ZFSet.pair j y)) :=
        PureDelta0.bex 1 (((PureDelta0.eq 0 3).and (PureDelta0.isPair 0 4 1)).or
          ((PureDelta0.eq 0 3).not.and ((PureDelta0.mem 1 5).and
            (PureDelta0.bex 6 (PureDelta0.isPair 1 0 2)))))
      have hD := hRaw.toDefinable1 (M := M) [zfNat.{u} m, j₀, top, f, F'] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun j => and_congr_right fun _ => or_congr Iff.rfl
          (and_congr_right fun _ => and_congr_right fun hpr =>
            ⟨fun ⟨y, _, hp⟩ => ⟨y, hp⟩, fun ⟨y, hp⟩ => ?_⟩)
        exact ⟨y, by
          have hyF := (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 (hp ▸ hpr))).2
          exact ZFSet.mem_sdiff.mpr ⟨hyF, fun hyS => by
            have hyEq := ZFSet.mem_singleton.mp hyS
            have hjeq := hfBij.1.2 j (ZFSet.mem_insert_of_mem _ (by assumption))
              j₀ hj₀ αMax hαMaxF (hyEq ▸ (hp ▸ hpr)) hj₀Max
            exact ‹j ≠ j₀› hjeq⟩, hp⟩) (TransitiveModel.prod_mem hmM hF'M)
    have hf'Func : ZFSet.IsFunc (zfNat.{u} m) F' f' := by
      refine ⟨ZFSet.sep_subset, fun j hj => ?_⟩
      · have hjS : j ∈ zfNat.{u} (m + 1) := ZFSet.mem_insert_of_mem _ hj
        by_cases hjj₀ : j = j₀
        · have htopNe : top ≠ αMax := fun hEq => by
            have h1 := hfBij.1.2 (zfNat m) (zfNat_mem_iff.mpr (Nat.lt_succ_self m)) j₀ hj₀ αMax
              hαMaxF (hEq ▸ pair_apply_mem (isFunction_of_isFunc hfBij.1.1)
                ((dom_eq_of_isFunc hfBij.1.1).symm ▸ zfNat_mem_iff.mpr (Nat.lt_succ_self m))) hj₀Max
            have hjm : zfNat.{u} m ∈ zfNat.{u} m := (hjj₀.trans h1.symm) ▸ hj
            have := zfNat_mem_iff.mp hjm; omega
          have htopF' : top ∈ F' :=
            ZFSet.mem_sdiff.mpr ⟨htopF, fun h => htopNe (ZFSet.mem_singleton.mp h)⟩
          refine ⟨top, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, htopF'⟩, j, hj,
            Or.inl ⟨hjj₀, rfl⟩⟩, fun v hv => ?_⟩
          obtain ⟨_, j', _, hOr⟩ := ZFSet.mem_sep.mp hv
          rcases hOr with ⟨_, hpq⟩ | ⟨hNe, _, _, hpq⟩
          · exact (ZFSet.pair_inj.mp hpq).2
          · exact (hNe ((ZFSet.pair_inj.mp hpq).1.symm.trans hjj₀)).elim
        · let v := apply f j
          have hvF : v ∈ F := apply_mem_codomain hfBij.1.1 hjS
          have hjv : ZFSet.pair j v ∈ f := pair_apply_mem (isFunction_of_isFunc hfBij.1.1)
            ((dom_eq_of_isFunc hfBij.1.1).symm ▸ hjS)
          have hvNe : v ≠ αMax := fun hEq => hjj₀
            (hfBij.1.2 j hjS j₀ hj₀ αMax hαMaxF (hEq ▸ hjv) hj₀Max)
          have hvF' : v ∈ F' :=
            ZFSet.mem_sdiff.mpr ⟨hvF, fun h => hvNe (ZFSet.mem_singleton.mp h)⟩
          refine ⟨v, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hvF'⟩, j, hj,
            Or.inr ⟨hjj₀, hjv, v, rfl⟩⟩, fun v' hv' => ?_⟩
          obtain ⟨_, j', _, hOr⟩ := ZFSet.mem_sep.mp hv'
          rcases hOr with ⟨hEq, hpq⟩ | ⟨_, hpr, _, hpq⟩
          · exact (hjj₀ ((ZFSet.pair_inj.mp hpq).1.trans hEq)).elim
          · exact (isFunction_of_isFunc hfBij.1.1).2 j v' v hpr hjv
    have hf'Bij : IsBijection (zfNat.{u} m) F' f' := by
      refine ⟨⟨hf'Func, fun j₁ hj₁ j₂ hj₂ y hy h1 h2 => ?_⟩, ⟨hf'Func, fun y hy => ?_⟩⟩
      · obtain ⟨_, j₁', _, hOr1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, j₂', _, hOr2⟩ := ZFSet.mem_sep.mp h2
        rcases hOr1 with ⟨h1Eq, hp1⟩ | ⟨h1Ne, h1f, _, hp1⟩ <;>
        rcases hOr2 with ⟨h2Eq, hp2⟩ | ⟨h2Ne, h2f, _, hp2⟩
        · exact ((ZFSet.pair_inj.mp hp1).1.trans h1Eq).trans
            ((ZFSet.pair_inj.mp hp2).1.trans h2Eq).symm
        · have hyTop : y = top := (ZFSet.pair_inj.mp hp1).2
          have hjm := hfBij.1.2 j₂ (ZFSet.mem_insert_of_mem _ hj₂) (zfNat m)
            (zfNat_mem_iff.mpr (Nat.lt_succ_self m)) top htopF (hyTop ▸ h2f)
            (pair_apply_mem (isFunction_of_isFunc hfBij.1.1)
              ((dom_eq_of_isFunc hfBij.1.1).symm ▸ zfNat_mem_iff.mpr (Nat.lt_succ_self m)))
          have := zfNat_mem_iff.mp (hjm ▸ hj₂); omega
        · have hyTop : y = top := (ZFSet.pair_inj.mp hp2).2
          have hjm := hfBij.1.2 j₁ (ZFSet.mem_insert_of_mem _ hj₁) (zfNat m)
            (zfNat_mem_iff.mpr (Nat.lt_succ_self m)) top htopF (hyTop ▸ h1f)
            (pair_apply_mem (isFunction_of_isFunc hfBij.1.1)
              ((dom_eq_of_isFunc hfBij.1.1).symm ▸ zfNat_mem_iff.mpr (Nat.lt_succ_self m)))
          have := zfNat_mem_iff.mp (hjm ▸ hj₁); omega
        · exact hfBij.1.2 j₁ (ZFSet.mem_insert_of_mem _ hj₁) j₂ (ZFSet.mem_insert_of_mem _ hj₂)
            y (ZFSet.mem_sdiff.mp hy).1 h1f h2f
      · obtain ⟨hyF, hyNe⟩ := ZFSet.mem_sdiff.mp hy
        obtain ⟨j, hj, hjy⟩ := hfBij.2.2 y hyF
        have hjj₀ : j ≠ j₀ := fun hEq => hyNe (ZFSet.mem_singleton.mpr
          ((isFunction_of_isFunc hfBij.1.1).2 j y αMax hjy (hEq ▸ hj₀Max)))
        by_cases hjm : j = zfNat.{u} m
        · have hyTop : y = top := (isFunction_of_isFunc hfBij.1.1).2 (zfNat m) y top (hjm ▸ hjy)
            (pair_apply_mem (isFunction_of_isFunc hfBij.1.1)
              ((dom_eq_of_isFunc hfBij.1.1).symm ▸ zfNat_mem_iff.mpr (Nat.lt_succ_self m)))
          have hj₀Lt : j₀ ∈ zfNat.{u} m := by
            obtain ⟨r, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive.mem_trans hj₀ (zfNat_mem_omega (m + 1)))
            have hr : r < m + 1 := zfNat_mem_iff.mp hj₀
            have hrNe : r ≠ m := fun h => hjj₀ (hjm.trans (congrArg zfNat h.symm))
            exact zfNat_mem_iff.mpr (by omega)
          exact ⟨j₀, hj₀Lt, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj₀Lt, hy⟩,
            j₀, hj₀Lt, Or.inl ⟨rfl, hyTop ▸ rfl⟩⟩⟩
        · have hjLt : j ∈ zfNat.{u} m := by
            obtain ⟨r, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega (m + 1)))
            have hr : r < m + 1 := zfNat_mem_iff.mp hj
            have hrNe : r ≠ m := fun h => hjm (congrArg zfNat h)
            exact zfNat_mem_iff.mpr (by omega)
          exact ⟨j, hjLt, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hjLt, hy⟩,
            j, hjLt, Or.inr ⟨hjj₀, hjy, y, rfl⟩⟩⟩
    obtain ⟨e', he'M, he'Func, he'Ran, he'Inc⟩ :=
      ih hF'M (fun _ h => hFSub (ZFSet.mem_sdiff.mp h).1) ⟨f', hf'M, hf'Bij⟩
    let e := insert (ZFSet.pair (zfNat.{u} m) αMax) e'
    have heM : e ∈ M := TransitiveModel.insert_mem (TransitiveModel.pair_mem hmM hαMaxM) he'M
    have heFunc : ZFSet.IsFunc (zfNat.{u} (m + 1)) F e := by
      refine ⟨fun z hz => ?_, fun j hj => ?_⟩
      · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
        · exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (Nat.lt_succ_self m), hαMaxF⟩
        · obtain ⟨j, hj, v, hv, rfl⟩ := ZFSet.mem_prod.mp (he'Func.1 hz')
          exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hj, (ZFSet.mem_sdiff.mp hv).1⟩
      · obtain ⟨r, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega (m + 1)))
        rcases Nat.eq_or_lt_of_le (Nat.lt_succ_iff.mp (zfNat_mem_iff.mp hj)) with rfl | hlt
        · refine ⟨αMax, ZFSet.mem_insert _ _, fun v hv => ?_⟩
          rcases ZFSet.mem_insert_iff.mp hv with hp | hv'
          · exact (ZFSet.pair_inj.mp hp).2
          · have := zfNat_mem_iff.mp (ZFSet.pair_mem_prod.mp (he'Func.1 hv')).1; omega
        · obtain ⟨v, hjv, hu⟩ := he'Func.2 (zfNat r) (zfNat_mem_iff.mpr hlt)
          refine ⟨v, ZFSet.mem_insert_of_mem _ hjv, fun v' hv' => ?_⟩
          rcases ZFSet.mem_insert_iff.mp hv' with hp | hv''
          · have := zfNat_injective (ZFSet.pair_inj.mp hp).1; omega
          · exact hu v' hv''
    have heRan : ran e = F := by
      ext y; rw [mem_ran]
      constructor
      · rintro ⟨j, hjy⟩; exact (ZFSet.pair_mem_prod.mp (heFunc.1 hjy)).2
      · intro hyF
        by_cases hyMax : y = αMax
        · exact ⟨zfNat m, hyMax ▸ ZFSet.mem_insert _ _⟩
        · have hyF' : y ∈ F' := ZFSet.mem_sdiff.mpr ⟨hyF, fun h => hyMax (ZFSet.mem_singleton.mp h)⟩
          obtain ⟨j, hjy⟩ := mem_ran.mp (he'Ran.symm ▸ hyF')
          exact ⟨j, ZFSet.mem_insert_of_mem _ hjy⟩
    refine ⟨e, heM, heFunc, heRan, fun i hi j hj hij => ?_⟩
    have hAppLt : ∀ r < m, apply e (zfNat.{u} r) = apply e' (zfNat.{u} r) := fun r hr =>
      apply_eq_of_mem (isFunction_of_isFunc heFunc) (ZFSet.mem_insert_of_mem _
        (pair_apply_mem (isFunction_of_isFunc he'Func)
          ((dom_eq_of_isFunc he'Func).symm ▸ zfNat_mem_iff.mpr hr)))
    have hAppM : apply e (zfNat.{u} m) = αMax :=
      apply_eq_of_mem (isFunction_of_isFunc heFunc) (ZFSet.mem_insert _ _)
    rcases Nat.eq_or_lt_of_le (Nat.lt_succ_iff.mp hj) with rfl | hjlt
    · rw [hAppM, hAppLt i hij]
      have h1 : apply e' (zfNat.{u} i) ∈ F' := apply_mem_codomain he'Func (zfNat_mem_iff.mpr hij)
      exact hαMax _ (ZFSet.mem_sdiff.mp h1).1 (fun h => (ZFSet.mem_sdiff.mp h1).2
        (ZFSet.mem_singleton.mpr h))
    · rw [hAppLt i (lt_trans hij hjlt), hAppLt j hjlt]
      exact he'Inc i (lt_trans hij hjlt) j hjlt hij

/-- Helper: every family `W ⊆ finSeqs X` of `m`-tuples from `X ⊆ ω^ω` has a countable dense subset
`W₀ ∈ cntSubsetsIn M (finSeqs X)`. -/
private theorem oca_exists_dense_cnt_subset {M : Set ZFSet.{u}} [TransitiveModel M]
    {X W : ZFSet.{u}} {m : ℕ} (hXM : X ∈ M) (hWM : W ∈ M)
    (hWSub : W ⊆ finSeqs X) (hWFunc : ∀ t ∈ W, ZFSet.IsFunc (zfNat.{u} m) X t) :
    ∃ W₀ ∈ cntSubsetsIn M (finSeqs X), W₀ ⊆ W ∧
      ∀ s ∈ W, ∀ u : ℕ → ZFSet.{u},
        (∀ i < m, u i ∈ finSeqs ZFSet.omega.{u} ∧ u i ⊆ apply s (zfNat.{u} i)) →
        ∃ t ∈ W₀, ∀ i < m, u i ⊆ apply t (zfNat.{u} i) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFSW : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have hFSX : finSeqs X ∈ M := finSeqs_mem_of_mem hXM
  have hmM : zfNat.{u} m ∈ M := hTrans hW (zfNat_mem_omega m)
  let U := TransitiveModel.funsIn M (zfNat.{u} m) (finSeqs ZFSet.omega.{u})
  have hUM : U ∈ M := TransitiveModel.funsIn_mem hmM hFSW
  have hUCnt : IsCountableIn M U := by
    have hUSub : U ⊆ finSeqs (finSeqs ZFSet.omega.{u}) := fun f hf =>
      mem_finSeqs.mpr ⟨zfNat m, zfNat_mem_omega m, ((TransitiveModel.mem_funsIn hmM hFSW).mp hf).2⟩
    have h1Reg := isRegularCardinalIn_aleph1In (M := M)
    have hW1 : ZFSet.omega.{u} ∈ aleph1In M := omega_mem_aleph1In
    have hFSW_H : finSeqs ZFSet.omega.{u} ∈ heredCardLtIn M (aleph1In M) :=
      finSeqs_mem_heredCardLtIn aleph1In_mem h1Reg hW1
        (omega_mem_heredCardLtIn aleph1In_mem h1Reg.1 hW1)
    have hFS2_H : finSeqs (finSeqs ZFSet.omega.{u}) ∈ heredCardLtIn M (aleph1In M) :=
      finSeqs_mem_heredCardLtIn aleph1In_mem h1Reg hW1 hFSW_H
    obtain ⟨κ, hκ1, hInj⟩ :=
      exists_mem_hasInjectionIn_of_mem_heredCardLtIn aleph1In_mem h1Reg.1 hFS2_H
    exact isCountableIn_of_subset hUM (finSeqs_mem_of_mem hFSW) hUSub
      (isCountableIn_of_hasInjectionIn (finSeqs_mem_of_mem hFSW) (hTrans aleph1In_mem hκ1)
        hInj (isCountableIn_of_mem_aleph1In hκ1))
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hWM
  -- Match relation: `Match u t` iff `∀ i ∈ zfNat m, apply u i ⊆ apply t i`.
  let Match (u t : ZFSet.{u}) : Prop :=
    ∀ i ∈ zfNat.{u} m, ∀ a ∈ ran u, ZFSet.pair i a ∈ u → ∀ b ∈ ran t, ZFSet.pair i b ∈ t → a ⊆ b
  -- Map each `u ∈ U` to the `e`-least `t ∈ W` matching `u`!
  let pick := ZFSet.sep (fun pr => ∃ u ∈ U, ∃ t ∈ W, pr = ZFSet.pair u t ∧ Match u t ∧
      ∃ ξ ∈ γ, ZFSet.pair ξ t ∈ e ∧ ∀ η ∈ ξ, ∀ t' ∈ W, ZFSet.pair η t' ∈ e → ¬ Match u t')
    (ZFSet.prod U W)
  have hMatchPD : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=u, 1=t, 2=zm`
      ∀ i ∈ ρ 2, ∀ a ∈ ran (ρ 0), ZFSet.pair i a ∈ ρ 0 →
        ∀ b ∈ ran (ρ 1), ZFSet.pair i b ∈ ρ 1 → a ⊆ b) :=
    PureDelta0.ball 2 (PureDelta0.ball_ran 1 ((PureDelta0.pair_mem 1 0 2).imp
      (PureDelta0.ball_ran 3 ((PureDelta0.pair_mem 2 0 4).imp (PureDelta0.subset 1 0)))))
  have hpickM : pick ∈ M := by
    let sh1 : ℕ → ℕ := fun | 0 => 1 | 1 => 0 | _ => 7
    let sh2 : ℕ → ℕ := fun | 0 => 4 | 1 => 0 | _ => 10
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=U, 2=W, 3=γ, 4=e, 5=zm`
        ∃ u ∈ ρ 1, ∃ t ∈ ρ 2, ρ 0 = ZFSet.pair u t ∧
          (∀ i ∈ ρ 5, ∀ a ∈ ran u, ZFSet.pair i a ∈ u → ∀ b ∈ ran t, ZFSet.pair i b ∈ t → a ⊆ b) ∧
          ∃ ξ ∈ ρ 3, ZFSet.pair ξ t ∈ ρ 4 ∧
            ∀ η ∈ ξ, ∀ t' ∈ ρ 2, ZFSet.pair η t' ∈ ρ 4 →
              ¬ ∀ i ∈ ρ 5, ∀ a ∈ ran u, ZFSet.pair i a ∈ u →
                ∀ b ∈ ran t', ZFSet.pair i b ∈ t' → a ⊆ b) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((hMatchPD.reindex sh1).and (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 1 7).and
          (PureDelta0.ball 0 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 9).imp
            (hMatchPD.reindex sh2).not))))))))
    have hD := hRaw.toDefinable1 (M := M) [U, W, γ, e, zfNat.{u} m] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, Match]) (TransitiveModel.prod_mem hUM hWM)
  let W₀ := ran pick
  have hW₀M : W₀ ∈ M := ran_mem hpickM
  have hW₀Sub : W₀ ⊆ W := fun t ht => by
    obtain ⟨u, hut⟩ := mem_ran.mp ht; exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hut)).2
  have hpickFn : IsFunction pick := by
    refine ⟨fun z hz => let ⟨u, _, t, _, hE⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz); ⟨u, t, hE⟩,
      fun u t₁ t₂ h1 h2 => ?_⟩
    obtain ⟨_, _, _, _, _, hp1, hM1, ξ₁, hξ₁γ, hξ₁t₁, hMin1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, _, _, _, _, hp2, hM2, ξ₂, hξ₂γ, hξ₂t₂, hMin2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    have hξEq : ξ₁ = ξ₂ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ₁γ) (hγOrd.mem hξ₂γ) with hlt | hEq | hgt
      · exact (hMin2 ξ₁ hlt t₁ (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).2 hξ₁t₁ hM1).elim
      · exact hEq
      · exact (hMin1 ξ₂ hgt t₂ (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h2)).2 hξ₂t₂ hM2).elim
    exact (isFunction_of_isFunc heFunc).2 ξ₁ t₁ t₂ hξ₁t₁ (hξEq ▸ hξ₂t₂)
  have hW₀Cnt : IsCountableIn M W₀ := by
    have hpFunc : ZFSet.IsFunc (dom pick) W₀ pick :=
      ⟨fun z hz => let ⟨a, b, hE⟩ := hpickFn.1 z hz
         hE ▸ ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨b, hE ▸ hz⟩, mem_ran.mpr ⟨a, hE ▸ hz⟩⟩,
       fun a ha => let ⟨b, hab⟩ := mem_dom.mp ha; ⟨b, hab, fun b' hb' => hpickFn.2 a b' b hb' hab⟩⟩
    have hpSurj : HasSurjectionIn M (dom pick) W₀ :=
      ⟨pick, hpickM, hpFunc,
        fun b hb => let ⟨a, hab⟩ := mem_ran.mp hb; ⟨a, mem_dom.mpr ⟨b, hab⟩, hab⟩⟩
    exact isCountableIn_of_hasInjectionIn hW₀M (dom_mem hpickM)
      (hasInjectionIn_of_hasSurjectionIn hW₀M (dom_mem hpickM) hpSurj)
      (isCountableIn_of_subset (dom_mem hpickM) hUM
        (fun a ha => let ⟨b, hab⟩ := mem_dom.mp ha
          (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hab)).1) hUCnt)
  refine ⟨W₀, (mem_cntSubsetsIn hFSX).mpr ⟨hW₀M, fun _ h => hWSub (hW₀Sub h), hW₀Cnt⟩, hW₀Sub, ?_⟩
  intro s hsW u hu
  -- Package `u` as a set `uf ∈ U` (by induction on `r ≤ m`, inserting pairs `(zfNat i, u i)`).
  have hufEx : ∃ uf ∈ U, ∀ i < m, apply uf (zfNat.{u} i) = u i := by
    suffices hR : ∀ r ≤ m, ∃ f ∈ M, ZFSet.IsFunc (zfNat.{u} r) (finSeqs ZFSet.omega.{u}) f ∧
        ∀ i < r, apply f (zfNat.{u} i) = u i by
      obtain ⟨uf, hufM, hufF, hufApp⟩ := hR m le_rfl
      exact ⟨uf, (TransitiveModel.mem_funsIn hmM hFSW).mpr ⟨hufM, hufF⟩, hufApp⟩
    intro r hr; induction r with
    | zero =>
      exact ⟨∅, TransitiveModel.empty_mem M,
        ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩,
        fun _ hi => by omega⟩
    | succ r ihr =>
      obtain ⟨f, hfM, hfF, hfApp⟩ := ihr (Nat.le_of_succ_le hr)
      have hurFS : u r ∈ finSeqs ZFSet.omega.{u} := (hu r hr).1
      have hf'M : insert (ZFSet.pair (zfNat.{u} r) (u r)) f ∈ M := TransitiveModel.insert_mem
        (TransitiveModel.pair_mem (hTrans hW (zfNat_mem_omega r)) (hTrans hFSW hurFS)) hfM
      have hf'F : ZFSet.IsFunc (zfNat.{u} (r + 1)) (finSeqs ZFSet.omega.{u})
          (insert (ZFSet.pair (zfNat.{u} r) (u r)) f) := by
        refine ⟨fun z hz => ?_, fun j hj => ?_⟩
        · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
          · exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (Nat.lt_succ_self r), hurFS⟩
          · obtain ⟨j, hj, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hz')
            exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hj, hv⟩
        · obtain ⟨k, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega (r + 1)))
          rcases Nat.eq_or_lt_of_le (Nat.lt_succ_iff.mp (zfNat_mem_iff.mp hj)) with rfl | hlt
          · refine ⟨u k, ZFSet.mem_insert _ _, fun v hv => ?_⟩
            rcases ZFSet.mem_insert_iff.mp hv with hp | hv'
            · exact (ZFSet.pair_inj.mp hp).2
            · have := zfNat_mem_iff.mp (ZFSet.pair_mem_prod.mp (hfF.1 hv')).1; omega
          · obtain ⟨v, hjv, huniq⟩ := hfF.2 (zfNat k) (zfNat_mem_iff.mpr hlt)
            refine ⟨v, ZFSet.mem_insert_of_mem _ hjv, fun v' hv' => ?_⟩
            rcases ZFSet.mem_insert_iff.mp hv' with hp | hv''
            · have := zfNat_injective (ZFSet.pair_inj.mp hp).1; omega
            · exact huniq v' hv''
      refine ⟨_, hf'M, hf'F, fun i hi => ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | rfl
      · exact (apply_eq_of_mem (isFunction_of_isFunc hf'F) (ZFSet.mem_insert_of_mem _
          (pair_apply_mem (isFunction_of_isFunc hfF)
            ((dom_eq_of_isFunc hfF).symm ▸ zfNat_mem_iff.mpr hlt)))).trans (hfApp i hlt)
      · exact apply_eq_of_mem (isFunction_of_isFunc hf'F) (ZFSet.mem_insert _ _)
  obtain ⟨uf, hufU, hufApp⟩ := hufEx
  have hufFn := isFunction_of_isFunc ((TransitiveModel.mem_funsIn hmM hFSW).mp hufU).2
  have hsMatch : Match uf s := fun j hj a _ hja b _ hjb => by
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega m))
    have hi : i < m := zfNat_mem_iff.mp hj
    have ha : a = u i := (apply_eq_of_mem hufFn hja).symm.trans (hufApp i hi)
    have hb : b = apply s (zfNat.{u} i) :=
      (apply_eq_of_mem (isFunction_of_isFunc (hWFunc s hsW)) hjb).symm
    rw [ha, hb]; exact (hu i hi).2
  obtain ⟨ξ₁, hξ₁γ, hξ₁s⟩ := heSurj s hsW
  let S : Set Ordinal.{u} :=
    { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ t ∈ W, ZFSet.pair ξ t ∈ e ∧ Match uf t }
  obtain ⟨ξ₀, hξ₀γ, hξ₀rk, t₀, ht₀W, hξ₀t₀, hMatch₀⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
      ⟨ξ₁.rank, ξ₁, hξ₁γ, rfl, s, hsW, hξ₁s, hsMatch⟩
  have hMin₀ : ∀ η ∈ ξ₀, ∀ t' ∈ W, ZFSet.pair η t' ∈ e → ¬ Match uf t' :=
    fun η hη t' ht' hηt' hMt' =>
    WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
      ⟨η, hγOrd.isTransitive.mem_trans hη hξ₀γ, rfl, t', ht', hηt', hMt'⟩
      (hξ₀rk ▸ ZFSet.rank_lt_of_mem hη)
  have ht₀W₀ : t₀ ∈ W₀ := mem_ran.mpr ⟨uf, ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hufU, ht₀W⟩, uf, hufU, t₀, ht₀W, rfl, hMatch₀,
     ξ₀, hξ₀γ, hξ₀t₀, hMin₀⟩⟩
  refine ⟨t₀, ht₀W₀, fun i hi => ?_⟩
  have hpr1 := pair_apply_mem hufFn
    ((dom_eq_of_isFunc ((TransitiveModel.mem_funsIn hmM hFSW).mp hufU).2).symm ▸
      zfNat_mem_iff.mpr hi)
  have hpr2 := pair_apply_mem (isFunction_of_isFunc (hWFunc t₀ ht₀W))
    ((dom_eq_of_isFunc (hWFunc t₀ ht₀W)).symm ▸ zfNat_mem_iff.mpr hi)
  rw [← hufApp i hi]
  exact hMatch₀ (zfNat i) (zfNat_mem_iff.mpr hi) _ (mem_ran.mpr ⟨_, hpr1⟩) hpr1
    _ (mem_ran.mpr ⟨_, hpr2⟩) hpr2

/-- Finite subsets of `A` inside `M`. -/
def ocaFinSubsetsIn (M : Set ZFSet.{u}) [TransitiveModel M] (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (IsFiniteIn M) (TransitiveModel.powersetIn M A)

theorem mem_ocaFinSubsetsIn {M : Set ZFSet.{u}} [TransitiveModel M] {A s : ZFSet.{u}}
    (hAM : A ∈ M) : s ∈ ocaFinSubsetsIn M A ↔ s ∈ M ∧ s ⊆ A ∧ IsFiniteIn M s := by
  unfold ocaFinSubsetsIn; rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn hAM]; tauto

theorem ocaFinSubsetsIn_mem {M : Set ZFSet.{u}} [TransitiveModel M] {A : ZFSet.{u}}
    (hAM : A ∈ M) : ocaFinSubsetsIn M A ∈ M :=
  TransitiveModel.sep_mem_of_definable definable1_isFiniteIn (TransitiveModel.powersetIn_mem hAM)

/-- Helper: pigeonhole on finite cardinality `|p \ r|` for an uncountable `Δ`-system `A₁`. -/
private theorem oca_pigeonhole_sdiff_size {M : Set ZFSet.{u}} [TransitiveModel M]
    {A₁ r : ZFSet.{u}} (hA₁M : A₁ ∈ M) (hA₁Unc : ¬ IsCountableIn M A₁) (hrM : r ∈ M)
    (hA₁Fin : ∀ p ∈ A₁, IsFiniteIn M p)
    (hDelta : ∀ p₁ ∈ A₁, ∀ p₂ ∈ A₁, p₁ ≠ p₂ → p₁ ∩ p₂ = r) :
    ∃ m : ℕ, 0 < m ∧
      let A₂ := ZFSet.sep (fun p => ∃ f ∈ M, IsBijection (zfNat.{u} m) (p \ r) f) A₁
      A₂ ∈ M ∧ ¬ IsCountableIn M A₂ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hSdiffPD : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=d, 1=p, 2=r`
      (∀ z ∈ ρ 0, z ∈ ρ 1 ∧ z ∉ ρ 2) ∧ ∀ z ∈ ρ 1, z ∉ ρ 2 → z ∈ ρ 0) :=
    (PureDelta0.ball 0 ((PureDelta0.mem 0 2).and (PureDelta0.mem 0 3).not)).and
      (PureDelta0.ball 1 ((PureDelta0.mem 0 3).not.imp (PureDelta0.mem 0 1)))
  have hSdiffDef : Definable2 M (fun d p => d = p \ r) := by
    have hD := hSdiffPD.toDefinable2 (M := M) [r] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hrM)
    refine hD.of_iff fun ρ _ => ?_
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z => by
        rw [ZFSet.mem_sdiff]; exact ⟨h1 z, fun ⟨a, b⟩ => h2 z a b⟩,
      fun h => h ▸ ⟨fun z hz => ZFSet.mem_sdiff.mp hz,
        fun z a b => ZFSet.mem_sdiff.mpr ⟨a, b⟩⟩⟩
  have hBijDef : Definable2 M (fun p n => ∃ f ∈ M, IsBijection n (p \ r) f) := by
    have hEx : Definable2 M (fun p n => ∃ d ∈ M, d = p \ r ∧ ∃ f ∈ M, IsBijection n d f) :=
      DefinablePred.ex ((hSdiffDef.reindex (fun | 0 => 0 | _ => 1)).and
        (DefinablePred.ex (Delta0Pred.isBijection hTrans hNe 3 1 0).toDefinable))
    refine hEx.of_iff fun ρ hρ =>
      ⟨fun ⟨_, _, hd, hf⟩ => by simpa [hd] using hf,
       fun hf => ⟨ρ 0 \ r, TransitiveModel.sdiff_mem (hρ 0) hrM, rfl, hf⟩⟩
  have hMemN : ∀ n ∈ M, ZFSet.sep (fun p => ∃ f ∈ M, IsBijection n (p \ r) f) A₁ ∈ M := fun n hnM =>
    TransitiveModel.sep_mem_of_definable
      (((hBijDef.reindex (fun | 0 => 1 | _ => 0)).spec hnM).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]) hA₁M
  have hSdiffFin : ∀ p ∈ A₁, IsFiniteIn M (p \ r) := fun p hp =>
    isFiniteIn_of_subset (TransitiveModel.sdiff_mem (hTrans hA₁M hp) hrM) (hTrans hA₁M hp)
      (fun _ h => (ZFSet.mem_sdiff.mp h).1) (hA₁Fin p hp)
  have hPigeon : ∃ m : ℕ, ¬ IsCountableIn M
      (ZFSet.sep (fun p => ∃ f ∈ M, IsBijection (zfNat.{u} m) (p \ r) f) A₁) := by
    by_contra hAllCnt; push Not at hAllCnt
    have hD2 : Definable2 M (fun n B =>
        B = ZFSet.sep (fun p => ∃ f ∈ M, IsBijection n (p \ r) f) A₁) := by
      have hEq : Definable2 M (fun n B =>
          (∀ p ∈ B, p ∈ A₁ ∧ ∃ f ∈ M, IsBijection n (p \ r) f) ∧
          ∀ p ∈ A₁, (∃ f ∈ M, IsBijection n (p \ r) f) → p ∈ B) :=
        (DefinablePred.ball hTrans 1 ((Delta0Pred.mem_const hA₁M 0).toDefinable.and
          (hBijDef.reindex (fun | 0 => 0 | _ => 1)))).and
        (DefinablePred.ball_const hTrans hA₁M
          ((hBijDef.reindex (fun | 0 => 0 | _ => 1)).imp (Delta0Pred.mem hNe 0 2).toDefinable))
      refine hEq.of_iff fun ρ _ => ?_
      exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun p => by
          rw [ZFSet.mem_sep]; exact ⟨h1 p, fun ⟨a, b⟩ => h2 p a b⟩,
        fun hB => hB ▸ ⟨fun p hp => ZFSet.mem_sep.mp hp,
          fun p a b => ZFSet.mem_sep.mpr ⟨a, b⟩⟩⟩
    obtain ⟨F, hFM, hFFn, hFDom, hFApp⟩ :=
      mkFuncIn_mem hW (fun n hn => hMemN n (hTrans hW hn)) hD2
    have hCov : A₁ ⊆ ZFSet.sUnion (ran F) := fun p hp => by
      obtain ⟨m, hf⟩ := hSdiffFin p hp
      refine ZFSet.mem_sUnion.mpr ⟨apply F (zfNat m),
        mem_ran.mpr ⟨zfNat m, pair_apply_mem hFFn (hFDom.symm ▸ zfNat_mem_omega m)⟩, ?_⟩
      rw [hFApp (zfNat m) (zfNat_mem_omega m)]; exact ZFSet.mem_sep.mpr ⟨hp, hf⟩
    have hUCnt : IsCountableIn M (ZFSet.sUnion (ran F)) :=
      hasInjectionIn_sUnion_of_indexed_countable hW hasInjectionIn_omega_prod_omega hFM hFFn hFDom
        fun n hn => by
          obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn; rw [hFApp (zfNat m) hn]; exact hAllCnt m
    exact hA₁Unc (isCountableIn_of_subset hA₁M
      (TransitiveModel.sUnion_mem (ran_mem hFM)) hCov hUCnt)
  obtain ⟨m, hmUnc⟩ := hPigeon
  let A₂ := ZFSet.sep (fun p => ∃ f ∈ M, IsBijection (zfNat.{u} m) (p \ r) f) A₁
  have hA₂M : A₂ ∈ M := hMemN (zfNat m) (hTrans hW (zfNat_mem_omega m))
  have hmPos : 0 < m := by
    by_contra hm0; have hmEq : m = 0 := by omega
    subst hmEq; apply hmUnc
    have hSub : A₂ ⊆ {r} := fun p hp => by
      obtain ⟨hpA₁, f, _, hfBij⟩ := ZFSet.mem_sep.mp hp
      have hpr0 : p \ r = ∅ := ZFSet.ext fun z => by
        simp only [ZFSet.notMem_empty, iff_false]; intro hz
        obtain ⟨j, hj, _⟩ := hfBij.2.2 z hz; exact ZFSet.notMem_empty _ hj
      by_cases hEx : ∃ q ∈ A₂, q ≠ p
      · obtain ⟨q, hq, hqp⟩ := hEx
        have hEq : p ∩ q = r := hDelta p hpA₁ q (ZFSet.mem_sep.mp hq).1 hqp.symm
        exact ZFSet.mem_singleton.mpr (ZFSet.ext fun z =>
          ⟨fun hz => by
             by_contra hzr
             exact ZFSet.notMem_empty z (hpr0 ▸ ZFSet.mem_sdiff.mpr ⟨hz, hzr⟩),
           fun hzr => (ZFSet.mem_inter.mp (hEq.symm ▸ hzr)).1⟩)
      · push Not at hEx
        exact (hmUnc (isCountableIn_of_subset hA₂M (TransitiveModel.singleton_mem (hTrans hA₂M hp))
          (fun q hq => ZFSet.mem_singleton.mpr (hEx q hq))
          (isCountableIn_singleton (hTrans hA₂M hp)))).elim
    exact isCountableIn_of_subset hA₂M (TransitiveModel.singleton_mem hrM) hSub
      (isCountableIn_singleton hrM)
  exact ⟨m, hmPos, hA₂M, hmUnc⟩

/-- Helper: given an uncountable `Δ`-system `A₁` with root `r` of finite subsets of `ran seq`,
extract an uncountable subfamily `A₂ ⊆ A₁` where every `p \ r` has fixed positive cardinality `m`,
and form the set `W ∈ M` of strictly-index-sorted `m`-tuples representing `p \ r`. -/
private theorem oca_delta_to_sorted_tuples {M : Set ZFSet.{u}} [TransitiveModel M]
    {X seq A₁ r : ZFSet.{u}} (hXM : X ∈ M) (hseqM : seq ∈ M)
    (hseqFunc : ZFSet.IsFunc (aleph1In M) X seq)
    (hseqInj : ∀ α ∈ aleph1In M, ∀ β ∈ α, apply seq α ≠ apply seq β)
    (hA₁M : A₁ ∈ M) (hA₁Unc : ¬ IsCountableIn M A₁) (hrM : r ∈ M)
    (hA₁Sub : ∀ p ∈ A₁, p ⊆ ran seq ∧ IsFiniteIn M p)
    (hDelta : ∀ p₁ ∈ A₁, ∀ p₂ ∈ A₁, p₁ ≠ p₂ → p₁ ∩ p₂ = r) :
    ∃ (m : ℕ), 0 < m ∧ ∃ A₂ ∈ M, A₂ ⊆ A₁ ∧ ¬ IsCountableIn M A₂ ∧
      ∃ W ∈ M, W ⊆ finSeqs X ∧
        (∀ t ∈ W, ZFSet.IsFunc (zfNat.{u} m) X t) ∧
        (∀ p ∈ A₂, ∃ e : ℕ → ZFSet.{u}, (∀ i < m, e i ∈ aleph1In M) ∧
          (∀ i j, i < j → j < m → e i ∈ e j) ∧
          ∃ s ∈ W, (∀ i < m, apply s (zfNat.{u} i) = apply seq (e i)) ∧ ran s = p \ r) ∧
        (∀ t ∈ W, ∃ p ∈ A₂, ran t = p \ r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hFSX : finSeqs X ∈ M := finSeqs_mem_of_mem hXM
  obtain ⟨m, hmPos, hA₂M, hmUnc⟩ :=
    oca_pigeonhole_sdiff_size hA₁M hA₁Unc hrM (fun p hp => (hA₁Sub p hp).2) hDelta
  let A₂ := ZFSet.sep (fun p => ∃ f ∈ M, IsBijection (zfNat.{u} m) (p \ r) f) A₁
  have hmM : zfNat.{u} m ∈ M := hTrans hW (zfNat_mem_omega m)
  -- Build `W = { s ∈ finSeqs X | ZFSet.IsFunc (zfNat m) X s ∧ ∃ p ∈ A₂, ran s = p \ r ∧
  --   ∀ i j ∈ zfNat m, i ∈ j → ∀ α β ∈ ω₁, (α, s i) ∈ seq → (β, s j) ∈ seq → α ∈ β }`!
  let W := ZFSet.sep (fun s => ZFSet.IsFunc (zfNat.{u} m) X s ∧
      (∃ p ∈ A₂, (∀ z ∈ ran s, z ∈ p ∧ z ∉ r) ∧ ∀ z ∈ p, z ∉ r → z ∈ ran s) ∧
      ∀ i ∈ zfNat.{u} m, ∀ j ∈ zfNat.{u} m, i ∈ j →
        ∀ u ∈ ran s, ZFSet.pair i u ∈ s → ∀ v ∈ ran s, ZFSet.pair j v ∈ s →
          ∀ α ∈ aleph1In M, ZFSet.pair α u ∈ seq → ∀ β ∈ aleph1In M, ZFSet.pair β v ∈ seq → α ∈ β)
    (finSeqs X)
  have hWM : W ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=s, 1=zm, 2=X, 3=A₂, 4=r, 5=w1, 6=seq`
        ZFSet.IsFunc (ρ 1) (ρ 2) (ρ 0) ∧
        (∃ p ∈ ρ 3, (∀ z ∈ ran (ρ 0), z ∈ p ∧ z ∉ ρ 4) ∧ ∀ z ∈ p, z ∉ ρ 4 → z ∈ ran (ρ 0)) ∧
        ∀ i ∈ ρ 1, ∀ j ∈ ρ 1, i ∈ j →
          ∀ u ∈ ran (ρ 0), ZFSet.pair i u ∈ ρ 0 → ∀ v ∈ ran (ρ 0), ZFSet.pair j v ∈ ρ 0 →
            ∀ α ∈ ρ 5, ZFSet.pair α u ∈ ρ 6 → ∀ β ∈ ρ 5, ZFSet.pair β v ∈ ρ 6 → α ∈ β) :=
      (PureDelta0.isFunc 1 2 0).and
        ((PureDelta0.bex 3 ((PureDelta0.ball_ran 1
            ((PureDelta0.mem 0 1).and (PureDelta0.mem 0 6).not)).and
          (PureDelta0.ball 0 ((PureDelta0.mem 0 6).not.imp (PureDelta0.mem_ran 0 2))))).and
         (PureDelta0.ball 1 (PureDelta0.ball 2 ((PureDelta0.mem 1 0).imp
           (PureDelta0.ball_ran 2 ((PureDelta0.pair_mem 2 0 3).imp
             (PureDelta0.ball_ran 3 ((PureDelta0.pair_mem 2 0 4).imp
               (PureDelta0.ball 9 ((PureDelta0.pair_mem 0 2 11).imp
                 (PureDelta0.ball 10 ((PureDelta0.pair_mem 0 2 12).imp
                   (PureDelta0.mem 1 0)))))))))))))
    have hD := hRaw.toDefinable1 (M := M) [zfNat.{u} m, X, A₂, r, aleph1In M, seq] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hFSX
  refine ⟨m, hmPos, A₂, hA₂M, ZFSet.sep_subset, hmUnc, W, hWM, ZFSet.sep_subset,
    fun t ht => (ZFSet.mem_sep.mp ht).2.1, fun p hpA₂ => ?_, fun t ht => ?_⟩
  · obtain ⟨hpA₁, f, hfM, hfBij⟩ := ZFSet.mem_sep.mp hpA₂
    -- Pull `p \ r ⊆ ran seq` back to `F_p = { α ∈ ω₁ | apply seq α ∈ p \ r }`!
    have hseqInjFull : ∀ α₁ ∈ aleph1In M, ∀ α₂ ∈ aleph1In M,
        apply seq α₁ = apply seq α₂ → α₁ = α₂ := fun α₁ h1 α₂ h2 hEq => by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem h1)
          (isOrdinal_aleph1In.mem h2) with hlt | heq | hgt
      · exact (hseqInj α₂ h2 α₁ hlt hEq.symm).elim
      · exact heq
      · exact (hseqInj α₁ h1 α₂ hgt hEq).elim
    let Fp := ZFSet.sep (fun α => ∃ y ∈ p \ r, ZFSet.pair α y ∈ seq) (aleph1In M)
    have hprM : p \ r ∈ M := TransitiveModel.sdiff_mem (hTrans hA₂M hpA₂) hrM
    have hFpM : Fp ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ y ∈ ρ 1, ZFSet.pair (ρ 0) y ∈ ρ 2) :=
        PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
      have hD := hRaw.toDefinable1 (M := M) [p \ r, seq] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) h1M
    -- Bijection `zfNat m ↔ Fp` via `j ↦ unique α with (α, f j) ∈ seq`!
    let g := ZFSet.sep (fun pr => ∃ j ∈ zfNat.{u} m, ∃ α ∈ Fp, pr = ZFSet.pair j α ∧
        ∃ y ∈ p \ r, ZFSet.pair j y ∈ f ∧ ZFSet.pair α y ∈ seq) (ZFSet.prod (zfNat.{u} m) Fp)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ j ∈ ρ 1, ∃ α ∈ ρ 2, ρ 0 = ZFSet.pair j α ∧
            ∃ y ∈ ρ 3, ZFSet.pair j y ∈ ρ 4 ∧ ZFSet.pair α y ∈ ρ 5) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 1 0 8)))))
      have hD := hRaw.toDefinable1 (M := M) [zfNat.{u} m, Fp, p \ r, f, seq] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hmM hFpM)
    have hgFunc : ZFSet.IsFunc (zfNat.{u} m) Fp g := by
      refine ⟨ZFSet.sep_subset, fun j hj => ?_⟩
      obtain ⟨y, hjy, _⟩ := hfBij.1.1.2 j hj
      have hypr : y ∈ p \ r := (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hjy)).2
      obtain ⟨α, hαy⟩ := mem_ran.mp ((hA₁Sub p hpA₁).1 (ZFSet.mem_sdiff.mp hypr).1)
      have hα1 := (ZFSet.pair_mem_prod.mp (hseqFunc.1 hαy)).1
      have hαFp : α ∈ Fp := ZFSet.mem_sep.mpr ⟨hα1, y, hypr, hαy⟩
      refine ⟨α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hαFp⟩, j, hj, α, hαFp, rfl,
        y, hypr, hjy, hαy⟩, fun α' hα' => ?_⟩
      obtain ⟨_, _, _, _, hα'Fp, hpq, y', _, hjy', hα'y'⟩ := ZFSet.mem_sep.mp hα'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hyEq : y' = y := (isFunction_of_isFunc hfBij.1.1).2 j y' y hjy' hjy
      exact hseqInjFull α' (ZFSet.mem_sep.mp hα'Fp).1 α hα1
        ((apply_eq_of_mem (isFunction_of_isFunc hseqFunc) hα'y').trans
          (hyEq.trans (apply_eq_of_mem (isFunction_of_isFunc hseqFunc) hαy).symm))
    have hgBij : IsBijection (zfNat.{u} m) Fp g := by
      refine ⟨⟨hgFunc, fun j₁ hj₁ j₂ hj₂ α hα h1 h2 => ?_⟩, ⟨hgFunc, fun α hα => ?_⟩⟩
      · obtain ⟨_, _, _, _, _, hp1, y₁, hy₁, hj1, hα1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, _, _, _, _, hp2, y₂, hy₂, hj2, hα2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨rfl, hαEq⟩ := ZFSet.pair_inj.mp hp2; subst hαEq
        have hyEq : y₁ = y₂ := (isFunction_of_isFunc hseqFunc).2 α y₁ y₂ hα1 hα2
        exact hfBij.1.2 j₁ hj₁ j₂ hj₂ y₁ hy₁ hj1 (hyEq ▸ hj2)
      · obtain ⟨hα1, y, hypr, hαy⟩ := ZFSet.mem_sep.mp hα
        obtain ⟨j, hj, hjy⟩ := hfBij.2.2 y hypr
        exact ⟨j, hj, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hα⟩, j, hj, α, hα, rfl,
          y, hypr, hjy, hαy⟩⟩
    obtain ⟨ef, hefM, hefFunc, hefRan, hefInc⟩ :=
      oca_sort_finite_ordinals m hFpM ZFSet.sep_subset ⟨g, hgM, hgBij⟩
    -- Compose `s = seq ∘ ef : zfNat m → X`!
    let s := ZFSet.sep (fun pr => ∃ j ∈ zfNat.{u} m, ∃ y ∈ X, pr = ZFSet.pair j y ∧
        ∃ α ∈ Fp, ZFSet.pair j α ∈ ef ∧ ZFSet.pair α y ∈ seq) (ZFSet.prod (zfNat.{u} m) X)
    have hsM : s ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ j ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair j y ∧
            ∃ α ∈ ρ 3, ZFSet.pair j α ∈ ρ 4 ∧ ZFSet.pair α y ∈ ρ 5) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 0 1 8)))))
      have hD := hRaw.toDefinable1 (M := M) [zfNat.{u} m, X, Fp, ef, seq] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hmM hXM)
    have hsFunc : ZFSet.IsFunc (zfNat.{u} m) X s := by
      refine ⟨ZFSet.sep_subset, fun j hj => ?_⟩
      obtain ⟨α, hjα, _⟩ := hefFunc.2 j hj
      have hαFp : α ∈ Fp := (ZFSet.pair_mem_prod.mp (hefFunc.1 hjα)).2
      have hα1 : α ∈ aleph1In M := (ZFSet.mem_sep.mp hαFp).1
      obtain ⟨y, hαy, _⟩ := hseqFunc.2 α hα1
      have hyX : y ∈ X := (ZFSet.pair_mem_prod.mp (hseqFunc.1 hαy)).2
      refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hyX⟩, j, hj, y, hyX, rfl,
        α, hαFp, hjα, hαy⟩, fun y' hy' => ?_⟩
      obtain ⟨_, _, _, _, _, hpq, α', _, hjα', hα'y'⟩ := ZFSet.mem_sep.mp hy'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hαEq : α' = α := (isFunction_of_isFunc hefFunc).2 j α' α hjα' hjα
      exact (isFunction_of_isFunc hseqFunc).2 α y' y (hαEq ▸ hα'y') hαy
    have hsApp : ∀ i < m, apply s (zfNat.{u} i) = apply seq (apply ef (zfNat.{u} i)) :=
      fun i hi => by
      have h1 := pair_apply_mem (isFunction_of_isFunc hefFunc)
        ((dom_eq_of_isFunc hefFunc).symm ▸ zfNat_mem_iff.mpr hi)
      have hαFp := apply_mem_codomain hefFunc (zfNat_mem_iff.mpr hi)
      have h2 := pair_apply_mem (isFunction_of_isFunc hseqFunc)
        ((dom_eq_of_isFunc hseqFunc).symm ▸ (ZFSet.mem_sep.mp hαFp).1)
      have hyX := apply_mem_codomain hseqFunc (ZFSet.mem_sep.mp hαFp).1
      exact apply_eq_of_mem (isFunction_of_isFunc hsFunc) (ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr hi, hyX⟩, zfNat i, zfNat_mem_iff.mpr hi,
         apply seq (apply ef (zfNat i)), hyX, rfl, apply ef (zfNat i), hαFp, h1, h2⟩)
    have hsRan : ran s = p \ r := by
      ext y; rw [mem_ran, ZFSet.mem_sdiff]
      constructor
      · rintro ⟨j, hjy⟩
        obtain ⟨_, _, _, _, _, hpq, α, hαFp, _, hαy⟩ := ZFSet.mem_sep.mp hjy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
        obtain ⟨_, y', hy'pr, hαy'⟩ := ZFSet.mem_sep.mp hαFp
        have hEq : y = y' := (isFunction_of_isFunc hseqFunc).2 α y y' hαy hαy'
        exact ZFSet.mem_sdiff.mp (hEq ▸ hy'pr)
      · rintro ⟨hyp, hyr⟩
        obtain ⟨α, hαy⟩ := mem_ran.mp ((hA₁Sub p hpA₁).1 hyp)
        have hα1 := (ZFSet.pair_mem_prod.mp (hseqFunc.1 hαy)).1
        have hαFp : α ∈ Fp := ZFSet.mem_sep.mpr ⟨hα1, y, ZFSet.mem_sdiff.mpr ⟨hyp, hyr⟩, hαy⟩
        obtain ⟨j, hjα⟩ := mem_ran.mp (hefRan.symm ▸ hαFp)
        have hj := (ZFSet.pair_mem_prod.mp (hefFunc.1 hjα)).1
        have hyX := (ZFSet.pair_mem_prod.mp (hseqFunc.1 hαy)).2
        exact ⟨j, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hyX⟩, j, hj, y, hyX, rfl,
          α, hαFp, hjα, hαy⟩⟩
    have hsW : s ∈ W := by
      refine ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨zfNat m, zfNat_mem_omega m, hsFunc⟩, hsFunc,
        ⟨p, hpA₂, fun z hz => ZFSet.mem_sdiff.mp (hsRan ▸ hz),
         fun z hzp hzr => hsRan.symm ▸ ZFSet.mem_sdiff.mpr ⟨hzp, hzr⟩⟩, ?_⟩
      intro i hi j hj hij u _ hiu v _ hjv α hα1 hαu β hβ1 hβv
      obtain ⟨in_, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hi (zfNat_mem_omega m))
      obtain ⟨jn, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega m))
      have hin : in_ < m := zfNat_mem_iff.mp hi
      have hjn : jn < m := zfNat_mem_iff.mp hj
      have hlt : in_ < jn := zfNat_mem_iff.mp hij
      have hαEq : α = apply ef (zfNat.{u} in_) := hseqInjFull α hα1 _
        (ZFSet.mem_sep.mp (apply_mem_codomain hefFunc hi)).1
        ((apply_eq_of_mem (isFunction_of_isFunc hseqFunc) hαu).trans
          ((apply_eq_of_mem (isFunction_of_isFunc hsFunc) hiu).symm.trans (hsApp in_ hin)))
      have hβEq : β = apply ef (zfNat.{u} jn) := hseqInjFull β hβ1 _
        (ZFSet.mem_sep.mp (apply_mem_codomain hefFunc hj)).1
        ((apply_eq_of_mem (isFunction_of_isFunc hseqFunc) hβv).trans
          ((apply_eq_of_mem (isFunction_of_isFunc hsFunc) hjv).symm.trans (hsApp jn hjn)))
      rw [hαEq, hβEq]; exact hefInc in_ hin jn hjn hlt
    refine ⟨fun i => apply ef (zfNat.{u} i),
      fun i hi => (ZFSet.mem_sep.mp (apply_mem_codomain hefFunc (zfNat_mem_iff.mpr hi))).1,
      fun i j hij hjm => hefInc i (lt_trans hij hjm) j hjm hij, s, hsW, hsApp, hsRan⟩
  · obtain ⟨_, _, ⟨p, hpA₂, h1, h2⟩, _⟩ := ZFSet.mem_sep.mp ht
    exact ⟨p, hpA₂, ZFSet.ext fun z => by
      rw [ZFSet.mem_sdiff]; exact ⟨h1 z, fun ⟨h3, h4⟩ => h2 z h3 h4⟩⟩

/-- Helper: every countable subset of `aleph1In M` is bounded below `aleph1In M`. -/
private theorem oca_countable_subset_aleph1_bounded {M : Set ZFSet.{u}} [TransitiveModel M]
    {S : ZFSet.{u}} (hSM : S ∈ M) (hSSub : S ⊆ aleph1In M) (hSCnt : IsCountableIn M S) :
    ∃ γ ∈ aleph1In M, ∀ α ∈ S, α ∈ γ := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let u := ZFSet.sUnion S
  have huM : u ∈ M := TransitiveModel.sUnion_mem hSM
  have huOrd : ZFSet.IsOrdinal u :=
    isOrdinal_sUnion fun α hα => isOrdinal_aleph1In.mem (hSSub hα)
  have huCnt : IsCountableIn M u :=
    isCountableIn_sUnion_of_isCountableIn hSM hSCnt
      fun α hα => isCountableIn_of_mem_aleph1In (hSSub hα)
  have hu1 : u ∈ aleph1In M := by
    rcases ZFSet.IsOrdinal.mem_trichotomous huOrd (isOrdinal_aleph1In (M := M)) with
        hlt | hEq | hgt
    · exact hlt
    · exact (not_isCountableIn_aleph1In (hEq ▸ huCnt)).elim
    · exact (not_isCountableIn_aleph1In (isCountableIn_of_subset h1M huM
        (fun _ hz => huOrd.isTransitive.mem_trans hz hgt) huCnt)).elim
  have hSucc1 : insert u u ∈ aleph1In M := (isLimitOrdinal_aleph1In (M := M)).2.2 u hu1
  have hSucc2 : insert (insert u u) (insert u u) ∈ aleph1In M :=
    (isLimitOrdinal_aleph1In (M := M)).2.2 _ hSucc1
  refine ⟨insert (insert u u) (insert u u), hSucc2, fun α hαS => ?_⟩
  have hαLe : α ⊆ u := fun z hz => ZFSet.mem_sUnion.mpr ⟨α, hαS, hz⟩
  rcases ZFSet.IsOrdinal.mem_trichotomous
      ((isOrdinal_aleph1In (M := M)).mem (hSSub hαS)) huOrd with hlt | rfl | hgt
  · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hlt)
  · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)
  · exact (ZFSet.mem_irrefl u (hαLe hgt)).elim

/-- Helper: given countable `W₀` of `m`-tuples, ordinal `δ ∈ ω₁`, and uncountable `Δ`-system `A₂`
with root `r`, find `δ' ∈ ω₁` bounding `δ` and all `seq`-indices of `⋃_{t ∈ W₀} ran t`, together
with `p ∈ A₂` whose `p \ r` avoids `{ apply seq α | α ∈ δ' }`. -/
private theorem oca_bound_W0_and_pick_p {M : Set ZFSet.{u}} [TransitiveModel M]
    {X seq A₂ r W₀ δ : ZFSet.{u}} {m : ℕ} (hXM : X ∈ M) (hseqM : seq ∈ M)
    (hseqFunc : ZFSet.IsFunc (aleph1In M) X seq)
    (hseqInj : ∀ α ∈ aleph1In M, ∀ β ∈ α, apply seq α ≠ apply seq β)
    (hA₂M : A₂ ∈ M) (hA₂Unc : ¬ IsCountableIn M A₂) (hrM : r ∈ M)
    (hDelta : ∀ p₁ ∈ A₂, ∀ p₂ ∈ A₂, p₁ ≠ p₂ → p₁ ∩ p₂ = r)
    (hW₀M : W₀ ∈ M) (hW₀IsCnt : IsCountableIn M W₀)
    (hW₀Func : ∀ t ∈ W₀, ZFSet.IsFunc (zfNat.{u} m) X t) (hδ1 : δ ∈ aleph1In M) :
    ∃ δ' ∈ aleph1In M, δ ∈ δ' ∧
      (∀ t ∈ W₀, ∀ y ∈ ran t, ∀ α ∈ aleph1In M, ZFSet.pair α y ∈ seq → α ∈ δ') ∧
      ∃ p ∈ A₂, ∀ α ∈ δ', ∀ y ∈ p, y ∉ r → ZFSet.pair α y ∉ seq := by
  have hTrans := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hmM : zfNat.{u} m ∈ M := hTrans TransitiveModel.omega_mem (zfNat_mem_omega m)
  let IdxW₀ := ZFSet.sep (fun α => α = δ ∨ ∃ t ∈ W₀, ∃ y ∈ ran t, ZFSet.pair α y ∈ seq) (aleph1In M)
  have hIdxM : IdxW₀ ∈ M := by
    have hRawI : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 0 = ρ 1 ∨ ∃ t ∈ ρ 2, ∃ y ∈ ran t, ZFSet.pair (ρ 0) y ∈ ρ 3) :=
      (PureDelta0.eq 0 1).or (PureDelta0.bex 2 (PureDelta0.bex_ran 0 (PureDelta0.pair_mem 2 0 5)))
    have hD := hRawI.toDefinable1 (M := M) [δ, W₀, seq] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hTrans h1M hδ1
      · exact hW₀M
      · exact hseqM)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) h1M
  have hIdxCnt : IsCountableIn M IdxW₀ := by
    have hW₀ProdCnt : IsCountableIn M (ZFSet.prod W₀ (zfNat.{u} m)) :=
      isCountableIn_prod hW₀M hmM hW₀IsCnt
        (isCountableIn_of_mem_aleph1In (isOrdinal_aleph1In.isTransitive.mem_trans
          (zfNat_mem_omega m) omega_mem_aleph1In))
    let fMap := ZFSet.sep (fun pr => ∃ t ∈ W₀, ∃ j ∈ zfNat.{u} m, ∃ α ∈ IdxW₀,
        pr = ZFSet.pair (ZFSet.pair t j) α ∧ ∃ y ∈ X, ZFSet.pair j y ∈ t ∧ ZFSet.pair α y ∈ seq)
      (ZFSet.prod (ZFSet.prod W₀ (zfNat.{u} m)) IdxW₀)
    have hfMapM : fMap ∈ M := by
      have hRawF : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ t ∈ ρ 1, ∃ j ∈ ρ 2, ∃ α ∈ ρ 3,
            (∃ u ∈ ρ 6, u = ZFSet.pair t j ∧ ρ 0 = ZFSet.pair u α) ∧
            ∃ y ∈ ρ 4, ZFSet.pair j y ∈ t ∧ ZFSet.pair α y ∈ ρ 5) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
          ((PureDelta0.bex 9 ((PureDelta0.isPair 3 2 0).and (PureDelta0.isPair 0 1 4))).and
           (PureDelta0.bex 7 ((PureDelta0.pair_mem 2 0 3).and (PureDelta0.pair_mem 1 0 9))))))
      have hD := hRawF.toDefinable1 (M := M)
        [W₀, zfNat.{u} m, IdxW₀, X, seq, ZFSet.prod W₀ (zfNat.{u} m)] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
          · exact hW₀M
          · exact hmM
          · exact hIdxM
          · exact hXM
          · exact hseqM
          · exact TransitiveModel.prod_mem hW₀M hmM)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun t => and_congr_right fun ht => exists_congr fun j =>
          and_congr_right fun hj => exists_congr fun α => and_congr_right fun _ =>
            and_congr ?_ Iff.rfl
        exact ⟨fun ⟨u, _, hu, hp⟩ => hu ▸ hp,
          fun hp => ⟨ZFSet.pair t j, ZFSet.pair_mem_prod.mpr ⟨ht, hj⟩, rfl, hp⟩⟩)
        (TransitiveModel.prod_mem (TransitiveModel.prod_mem hW₀M hmM) hIdxM)
    have hfMapFn : IsFunction fMap := by
      refine ⟨fun z hz => let ⟨u, _, α, _, hE⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
          ⟨u, α, hE⟩, fun u α₁ α₂ h1 h2 => ?_⟩
      obtain ⟨_, t₁, ht₁, j₁, _, _, hα₁, hp1, y₁, _, hjy1, hαy1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, t₂, _, j₂, _, _, hα₂, hp2, y₂, _, hjy2, hαy2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨hu1, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨hu2, rfl⟩ := ZFSet.pair_inj.mp hp2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hu1.symm.trans hu2)
      have hyEq : y₁ = y₂ := (isFunction_of_isFunc (hW₀Func t₁ ht₁)).2 j₁ y₁ y₂ hjy1 hjy2
      have hα1 := (ZFSet.mem_sep.mp hα₁).1
      have hα2 := (ZFSet.mem_sep.mp hα₂).1
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα1)
          (isOrdinal_aleph1In.mem hα2) with hlt | hEq | hgt
      · exact (hseqInj α₂ hα2 α₁ hlt ((apply_eq_of_mem (isFunction_of_isFunc hseqFunc) hαy2).trans
          (hyEq.symm.trans (apply_eq_of_mem (isFunction_of_isFunc hseqFunc) hαy1).symm))).elim
      · exact hEq
      · exact (hseqInj α₁ hα1 α₂ hgt ((apply_eq_of_mem (isFunction_of_isFunc hseqFunc) hαy1).trans
          (hyEq.trans (apply_eq_of_mem (isFunction_of_isFunc hseqFunc) hαy2).symm))).elim
    have hSubU : IdxW₀ ⊆ insert δ (ran fMap) := fun α hα => by
      obtain ⟨_, hOr⟩ := ZFSet.mem_sep.mp hα
      rcases hOr with rfl | ⟨t, htW₀, y, hyRan, hαy⟩
      · exact ZFSet.mem_insert _ _
      · obtain ⟨j, hjy⟩ := mem_ran.mp hyRan
        have hj := (ZFSet.pair_mem_prod.mp ((hW₀Func t htW₀).1 hjy)).1
        have hyX := (ZFSet.pair_mem_prod.mp ((hW₀Func t htW₀).1 hjy)).2
        exact ZFSet.mem_insert_of_mem _ (mem_ran.mpr ⟨ZFSet.pair t j, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨htW₀, hj⟩, hα⟩,
           t, htW₀, j, hj, α, hα, rfl, y, hyX, hjy, hαy⟩⟩)
    have hRanCnt : IsCountableIn M (ran fMap) := by
      have hfFunc : ZFSet.IsFunc (dom fMap) (ran fMap) fMap :=
        ⟨fun z hz => let ⟨a, b, hE⟩ := hfMapFn.1 z hz
           hE ▸ ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨b, hE ▸ hz⟩, mem_ran.mpr ⟨a, hE ▸ hz⟩⟩,
         fun a ha => let ⟨b, hab⟩ := mem_dom.mp ha
           ⟨b, hab, fun b' hb' => hfMapFn.2 a b' b hb' hab⟩⟩
      exact isCountableIn_of_hasInjectionIn (ran_mem hfMapM) (dom_mem hfMapM)
        (hasInjectionIn_of_hasSurjectionIn (ran_mem hfMapM) (dom_mem hfMapM)
          ⟨fMap, hfMapM, hfFunc, fun b hb => let ⟨a, hab⟩ := mem_ran.mp hb
            ⟨a, mem_dom.mpr ⟨b, hab⟩, hab⟩⟩)
        (isCountableIn_of_subset (dom_mem hfMapM) (TransitiveModel.prod_mem hW₀M hmM)
          (fun a ha => let ⟨b, hab⟩ := mem_dom.mp ha
            (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hab)).1) hW₀ProdCnt)
    exact isCountableIn_of_subset hIdxM
      (TransitiveModel.insert_mem (hTrans h1M hδ1) (ran_mem hfMapM)) hSubU
      (isCountableIn_insert (hTrans h1M hδ1) (ran_mem hfMapM) hRanCnt)
  obtain ⟨δ', hδ'1, hδ'Gt⟩ := oca_countable_subset_aleph1_bounded hIdxM ZFSet.sep_subset hIdxCnt
  have hδ'M : δ' ∈ M := hTrans h1M hδ'1
  let Hit := ZFSet.sep (fun p => ∃ α ∈ δ', ∃ y ∈ p, y ∉ r ∧ ZFSet.pair α y ∈ seq) A₂
  have hHitM : Hit ∈ M := by
    have hRawH : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ y ∈ ρ 0, y ∉ ρ 2 ∧ ZFSet.pair α y ∈ ρ 3) :=
      PureDelta0.bex 1 (PureDelta0.bex 1 ((PureDelta0.mem 0 4).not.and (PureDelta0.pair_mem 1 0 5)))
    have hD := hRawH.toDefinable1 (M := M) [δ', r, seq] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hA₂M
  have hHitCnt : IsCountableIn M Hit := by
    let inj := ZFSet.sep (fun pr => ∃ p ∈ Hit, ∃ α ∈ δ', pr = ZFSet.pair p α ∧
        (∃ y ∈ p, y ∉ r ∧ ZFSet.pair α y ∈ seq) ∧
        ∀ β ∈ α, ∀ y ∈ p, y ∉ r → ZFSet.pair β y ∉ seq) (ZFSet.prod Hit δ')
    have hinjM : inj ∈ M := by
      have hRawJ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ p ∈ ρ 1, ∃ α ∈ ρ 2, ρ 0 = ZFSet.pair p α ∧
            (∃ y ∈ p, y ∉ ρ 3 ∧ ZFSet.pair α y ∈ ρ 4) ∧
            ∀ β ∈ α, ∀ y ∈ p, y ∉ ρ 3 → ZFSet.pair β y ∉ ρ 4) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.bex 1 ((PureDelta0.mem 0 6).not.and (PureDelta0.pair_mem 1 0 7))).and
           (PureDelta0.ball 0 (PureDelta0.ball 2
             ((PureDelta0.mem 0 7).not.imp (PureDelta0.pair_mem 1 0 8).not))))))
      have hD := hRawJ.toDefinable1 (M := M) [Hit, δ', r, seq] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hHitM hδ'M)
    refine isCountableIn_of_hasInjectionIn hHitM hδ'M
      ⟨inj, hinjM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun p₁ hp₁ p₂ hp₂ α _ h1 h2 => ?_⟩
      (isCountableIn_of_mem_aleph1In hδ'1)
    · obtain ⟨_, α₁, hα₁, y₁, hy₁p, hy₁r, hα₁y₁⟩ := ZFSet.mem_sep.mp hp
      let S : Set Ordinal.{u} :=
        { rk | ∃ α ∈ δ', rk = α.rank ∧ ∃ y ∈ p, y ∉ r ∧ ZFSet.pair α y ∈ seq }
      obtain ⟨α₀, hα₀, hα₀rk, y₀, hy₀p, hy₀r, hα₀y₀⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
          ⟨α₁.rank, α₁, hα₁, rfl, y₁, hy₁p, hy₁r, hα₁y₁⟩
      have hMin : ∀ β ∈ α₀, ∀ y ∈ p, y ∉ r → ZFSet.pair β y ∉ seq := fun β hβ y hyp hyr hβy =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨β, (isOrdinal_aleph1In.mem hδ'1).isTransitive.mem_trans hβ hα₀, rfl, y, hyp, hyr, hβy⟩
          (hα₀rk ▸ ZFSet.rank_lt_of_mem hβ)
      refine ⟨α₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hα₀⟩, p, hp, α₀, hα₀, rfl,
        ⟨y₀, hy₀p, hy₀r, hα₀y₀⟩, hMin⟩, fun α' hα' => ?_⟩
      obtain ⟨_, _, _, _, hα'δ, hpq, ⟨y', hy'p, hy'r, hα'y'⟩, hMin'⟩ := ZFSet.mem_sep.mp hα'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      rcases ZFSet.IsOrdinal.mem_trichotomous
          ((isOrdinal_aleph1In.mem hδ'1).mem hα'δ) ((isOrdinal_aleph1In.mem hδ'1).mem hα₀) with
        hlt | hEq | hgt
      · exact (hMin α' hlt y' hy'p hy'r hα'y').elim
      · exact hEq
      · exact (hMin' α₀ hgt y₀ hy₀p hy₀r hα₀y₀).elim
    · obtain ⟨_, _, _, _, _, hp1, ⟨y₁, hy₁p, hy₁r, hαy₁⟩, _⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, _, _, hp2, ⟨y₂, hy₂p, hy₂r, hαy₂⟩, _⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, hαEq⟩ := ZFSet.pair_inj.mp hp2; subst hαEq
      have hyEq : y₁ = y₂ := (isFunction_of_isFunc hseqFunc).2 α y₁ y₂ hαy₁ hαy₂
      by_contra hne
      have hInR : y₁ ∈ r := hDelta p₁ (ZFSet.mem_sep.mp hp₁).1 p₂
        (ZFSet.mem_sep.mp hp₂).1 hne ▸ ZFSet.mem_inter.mpr ⟨hy₁p, hyEq ▸ hy₂p⟩
      exact hy₁r hInR
  have hExP : ∃ p ∈ A₂, p ∉ Hit := by
    by_contra hAll; push Not at hAll
    exact hA₂Unc (isCountableIn_of_subset hA₂M hHitM hAll hHitCnt)
  obtain ⟨p, hpA₂, hpNotHit⟩ := hExP
  refine ⟨δ', hδ'1, hδ'Gt δ (ZFSet.mem_sep.mpr ⟨hδ1, Or.inl rfl⟩),
    fun t htW₀ y hyRan α hα1 hαy =>
      hδ'Gt α (ZFSet.mem_sep.mpr ⟨hα1, Or.inr ⟨t, htW₀, y, hyRan, hαy⟩⟩),
    p, hpA₂, fun α hαδ' y hyp hyr hαy =>
      hpNotHit (ZFSet.mem_sep.mpr ⟨hpA₂, α, hαδ', y, hyp, hyr, hαy⟩)⟩

/-- Helper: build the finite `K₀`-clique poset `Q₀` on `Y = ran seq` and prove `HasCCC M Q₀`. -/
private theorem oca_Q0_hasCCC {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ R X B enum seq eX : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (h1θ : aleph1In M ∈ θ)
    (hXM : X ∈ M) (hXSub : X ⊆ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u})
    (hBM : B ∈ M) (hBSymm : OCABasisSymm B)
    (henumSurj : ∀ W₀ ∈ cntSubsetsIn M (finSeqs X), ∃ δ ∈ aleph1In M, ZFSet.pair δ W₀ ∈ enum)
    (hseqM : seq ∈ M) (hseqFunc : ZFSet.IsFunc (aleph1In M) X seq)
    (hseqInj : ∀ α ∈ aleph1In M, ∀ β ∈ α, apply seq α ≠ apply seq β)
    (hNProps : ∀ α ∈ aleph1In M,
      let seed := ({X, B, finSeqs ZFSet.omega.{u}, ZFSet.omega.{u}, eX} : ZFSet.{u}) ∪
        (ran (restrict enum α) ∪ ran (restrict seq α))
      let Nα := skolemHull (heredCardLtIn M θ) R seed
      IsCountableElemSubmodel M Nα (heredCardLtIn M θ) ∧
      seed ⊆ Nα ∧
      ∀ A ∈ Nα, A ⊆ X → (∀ u ∈ A, ∀ v ∈ A, u ≠ v → ¬ OCAOpenPair B u v) → apply seq α ∉ A) :
    ∃ Q₀ : ForcingPoset M,
      Q₀.P = ZFSet.sep (fun F => ∀ x ∈ F, ∀ y ∈ F, x ≠ y → OCAOpenPair B x y)
        (ocaFinSubsetsIn M (ran seq)) ∧
      Q₀.le = ZFSet.sep (fun pr => ∃ q₁ ∈ Q₀.P, ∃ q₂ ∈ Q₀.P, pr = ZFSet.pair q₁ q₂ ∧ q₂ ⊆ q₁)
        (ZFSet.prod Q₀.P Q₀.P) ∧
      Q₀.one = ∅ ∧ HasCCC M Q₀ := by
  have hTrans := TransitiveModel.trans (M := M)
  let Y := ran seq
  have hYM : Y ∈ M := ran_mem hseqM
  let Q₀P := ZFSet.sep (fun F => ∀ x ∈ F, ∀ y ∈ F, x ≠ y → OCAOpenPair B x y) (ocaFinSubsetsIn M Y)
  have hQ₀PM : Q₀P ∈ M := by
    have hFSW : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem TransitiveModel.omega_mem
    have hRawK0 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ x ∈ ρ 0, ∀ y ∈ ρ 0, x ≠ y →
          ∃ s ∈ ρ 1, ∃ t ∈ ρ 1, ZFSet.pair s t ∈ ρ 2 ∧ s ⊆ x ∧ t ⊆ y) :=
      PureDelta0.ball 0 (PureDelta0.ball 1 ((PureDelta0.eq 1 0).not.imp
        (PureDelta0.bex 3 (PureDelta0.bex 4 ((PureDelta0.pair_mem 1 0 6).and
          ((PureDelta0.subset 1 3).and (PureDelta0.subset 0 2)))))))
    have hD := hRawK0.toDefinable1 (M := M) [finSeqs ZFSet.omega.{u}, B] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, OCAOpenPair]) (ocaFinSubsetsIn_mem hYM)
  let Q₀le := ZFSet.sep (fun pr => ∃ q₁ ∈ Q₀P, ∃ q₂ ∈ Q₀P, pr = ZFSet.pair q₁ q₂ ∧ q₂ ⊆ q₁)
    (ZFSet.prod Q₀P Q₀P)
  have hQ₀leM : Q₀le ∈ M := by
    have hRawLe : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ q₁ ∈ ρ 1, ∃ q₂ ∈ ρ 1, ρ 0 = ZFSet.pair q₁ q₂ ∧ q₂ ⊆ q₁) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and (PureDelta0.subset 0 1)))
    have hDL := hRawLe.toDefinable1 (M := M) [Q₀P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hQ₀PM)
    exact TransitiveModel.sep_mem_of_definable (hDL.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.prod_mem hQ₀PM hQ₀PM)
  have h0P : (∅ : ZFSet.{u}) ∈ Q₀P := ZFSet.mem_sep.mpr
    ⟨(mem_ocaFinSubsetsIn hYM).mpr ⟨TransitiveModel.empty_mem M,
       fun _ h => (ZFSet.notMem_empty _ h).elim, isFiniteIn_empty⟩,
     fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  have hRaw : IsRawForcingPoset Q₀P Q₀le ∅ :=
    ⟨h0P, ZFSet.sep_subset,
     fun p hp => ZFSet.mem_sep.mpr
       ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, p, hp, p, hp, rfl, fun _ h => h⟩,
     fun p hp q _ r hr h1 h2 => by
       obtain ⟨_, _, _, _, _, hp1, hqp⟩ := ZFSet.mem_sep.mp h1
       obtain ⟨_, _, _, _, _, hp2, hrq⟩ := ZFSet.mem_sep.mp h2
       obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
       obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
       exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hr⟩, p, hp, r, hr, rfl,
         fun _ hz => hqp (hrq hz)⟩,
     fun p hp => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, h0P⟩, p, hp, ∅, h0P, rfl,
       fun _ h => (ZFSet.notMem_empty _ h).elim⟩⟩
  let Q₀ := mkForcingPosetOfRaw hQ₀PM hQ₀leM (TransitiveModel.empty_mem M) hRaw
  refine ⟨Q₀, rfl, rfl, rfl, fun A hAM ⟨hASub, hAAnti⟩ => ?_⟩
  by_contra hAUnc
  have hASub' : A ⊆ Q₀P := hASub
  have hAFin : ∀ p ∈ A, IsFiniteIn M p := fun p hp =>
    ((mem_ocaFinSubsetsIn hYM).mp (ZFSet.mem_sep.mp (hASub' hp)).1).2.2
  obtain ⟨A₁, hA₁M, hA₁SubA, hA₁Unc, r, hrM, hDelta⟩ := delta_system_lemma hAM hAUnc hAFin
  have hA₁Props : ∀ p ∈ A₁, p ⊆ Y ∧ IsFiniteIn M p := fun p hp =>
    let h := (mem_ocaFinSubsetsIn hYM).mp (ZFSet.mem_sep.mp (hASub' (hA₁SubA hp))).1
    ⟨h.2.1, h.2.2⟩
  obtain ⟨m, hmPos, A₂, hA₂M, hA₂SubA₁, hA₂Unc, W, hWM, hWSub, hWFunc, hA₂ToW, hWToA₂⟩ :=
    oca_delta_to_sorted_tuples hXM hseqM hseqFunc hseqInj hA₁M hA₁Unc hrM hA₁Props hDelta
  obtain ⟨W₀, hW₀Cnt, hW₀SubW, hW₀Dense⟩ := oca_exists_dense_cnt_subset hXM hWM hWSub hWFunc
  obtain ⟨δ, hδ1, hδW₀⟩ := henumSurj W₀ hW₀Cnt
  have hW₀M : W₀ ∈ M := ((mem_cntSubsetsIn (finSeqs_mem_of_mem hXM)).mp hW₀Cnt).1
  have hW₀IsCnt : IsCountableIn M W₀ := ((mem_cntSubsetsIn (finSeqs_mem_of_mem hXM)).mp hW₀Cnt).2.2
  obtain ⟨δ', hδ'1, hδLt, hδ'Bound, p, hpA₂, hpNotHit⟩ := oca_bound_W0_and_pick_p hXM hseqM hseqFunc
    hseqInj hA₂M hA₂Unc hrM (fun p₁ h1 p₂ h2 => hDelta p₁ (hA₂SubA₁ h1) p₂ (hA₂SubA₁ h2))
    hW₀M hW₀IsCnt (fun t ht => hWFunc t (hW₀SubW ht)) hδ1
  obtain ⟨e, he1, heInc, s, hsW, hsEq, hsRan⟩ := hA₂ToW p hpA₂
  have he0Gt : δ' ⊆ e 0 := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hδ'1)
        (isOrdinal_aleph1In.mem (he1 0 hmPos)) with hlt | rfl | hgt
    · exact fun z hz => (isOrdinal_aleph1In.mem (he1 0 hmPos)).isTransitive.mem_trans hz hlt
    · exact fun _ h => h
    · exfalso
      have hyIn : apply seq (e 0) ∈ p \ r := by
        rw [← hsRan, ← hsEq 0 hmPos]
        exact mem_ran.mpr ⟨zfNat 0, pair_apply_mem (isFunction_of_isFunc (hWFunc s hsW))
          ((dom_eq_of_isFunc (hWFunc s hsW)).symm ▸ zfNat_mem_iff.mpr hmPos)⟩
      exact hpNotHit (e 0) hgt (apply seq (e 0)) (ZFSet.mem_sdiff.mp hyIn).1
        (ZFSet.mem_sdiff.mp hyIn).2 (pair_apply_mem (isFunction_of_isFunc hseqFunc)
          ((dom_eq_of_isFunc hseqFunc).symm ▸ he1 0 hmPos))
  have hW₀InN : W₀ ∈ skolemHull (heredCardLtIn M θ) R
      (({X, B, finSeqs ZFSet.omega.{u}, ZFSet.omega.{u}, eX} : ZFSet.{u}) ∪
        (ran (restrict enum (e 0)) ∪ ran (restrict seq (e 0)))) :=
    (hNProps (e 0) (he1 0 hmPos)).2.1 (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr
      (Or.inl (mem_ran.mpr ⟨δ, pair_mem_restrict.mpr ⟨hδW₀, he0Gt hδLt⟩⟩)))))
  have hsClique : ∀ i < m, ∀ j < m, i ≠ j →
      OCAOpenPair B (apply s (zfNat.{u} i)) (apply s (zfNat.{u} j)) := by
    intro i hi j hj hij
    have hpQ := hASub' (hA₁SubA (hA₂SubA₁ hpA₂))
    have hsiP : apply s (zfNat.{u} i) ∈ p :=
      (ZFSet.mem_sdiff.mp (hsRan ▸ mem_ran.mpr ⟨zfNat i, pair_apply_mem
        (isFunction_of_isFunc (hWFunc s hsW))
        ((dom_eq_of_isFunc (hWFunc s hsW)).symm ▸ zfNat_mem_iff.mpr hi)⟩)).1
    have hsjP : apply s (zfNat.{u} j) ∈ p :=
      (ZFSet.mem_sdiff.mp (hsRan ▸ mem_ran.mpr ⟨zfNat j, pair_apply_mem
        (isFunction_of_isFunc (hWFunc s hsW))
        ((dom_eq_of_isFunc (hWFunc s hsW)).symm ▸ zfNat_mem_iff.mpr hj)⟩)).1
    have hNe : apply s (zfNat.{u} i) ≠ apply s (zfNat.{u} j) := by
      rw [hsEq i hi, hsEq j hj]
      rcases lt_or_gt_of_ne hij with hlt | hgt
      · exact (hseqInj (e j) (he1 j hj) (e i) (heInc i j hlt hj)).symm
      · exact hseqInj (e i) (he1 i hi) (e j) (heInc j i hgt hi)
    exact (ZFSet.mem_sep.mp hpQ).2 _ hsiP _ hsjP hNe
  obtain ⟨t, htW₀, htCompat⟩ := oca_find_compat_in_W0 hθM hθReg h1θ hXSub hNProps hseqFunc hmPos
    he1 heInc (hWFunc s hsW) hsEq hsClique hW₀InN (fun t ht => hWFunc t (hW₀SubW ht))
    (fun u hu => hW₀Dense s hsW u hu)
  obtain ⟨q, hqA₂, htRan⟩ := hWToA₂ t (hW₀SubW htW₀)
  have hqpNe : q ≠ p := by
    intro hEq
    have ht0 : apply t (zfNat.{u} 0) ∈ p \ r := hEq ▸ htRan ▸ mem_ran.mpr ⟨zfNat 0, pair_apply_mem
      (isFunction_of_isFunc (hWFunc t (hW₀SubW htW₀)))
      ((dom_eq_of_isFunc (hWFunc t (hW₀SubW htW₀))).symm ▸ zfNat_mem_iff.mpr hmPos)⟩
    obtain ⟨α, hαt0⟩ := mem_ran.mp ((hA₁Props p (hA₂SubA₁ hpA₂)).1 (ZFSet.mem_sdiff.mp ht0).1)
    have hα1 := (ZFSet.pair_mem_prod.mp (hseqFunc.1 hαt0)).1
    exact hpNotHit α (hδ'Bound t htW₀ _ (htRan.symm ▸ hEq.symm ▸ ht0) α hα1 hαt0) _
      (ZFSet.mem_sdiff.mp ht0).1 (ZFSet.mem_sdiff.mp ht0).2 hαt0
  have hpQ : p ∈ Q₀P := hASub' (hA₁SubA (hA₂SubA₁ hpA₂))
  have hqQ : q ∈ Q₀P := hASub' (hA₁SubA (hA₂SubA₁ hqA₂))
  have hpqQ : p ∪ q ∈ Q₀P := by
    refine ZFSet.mem_sep.mpr ⟨(mem_ocaFinSubsetsIn hYM).mpr
      ⟨TransitiveModel.union_mem (hTrans hA₂M hpA₂) (hTrans hA₂M hqA₂),
       fun z hz => (ZFSet.mem_union.mp hz).elim (fun h => (hA₁Props p (hA₂SubA₁ hpA₂)).1 h)
         (fun h => (hA₁Props q (hA₂SubA₁ hqA₂)).1 h),
       isFiniteIn_union (hTrans hA₂M hpA₂) (hTrans hA₂M hqA₂) (hA₁Props p (hA₂SubA₁ hpA₂)).2
         (hA₁Props q (hA₂SubA₁ hqA₂)).2⟩, fun x hx y hy hxy => ?_⟩
    have hCross : ∀ u ∈ q \ r, ∀ v ∈ p \ r, OCAOpenPair B u v := fun u hu v hv => by
      obtain ⟨i, hiu⟩ := mem_ran.mp (htRan.symm ▸ hu)
      obtain ⟨j, hjv⟩ := mem_ran.mp (hsRan.symm ▸ hv)
      have hi := (ZFSet.pair_mem_prod.mp ((hWFunc t (hW₀SubW htW₀)).1 hiu)).1
      have hj := (ZFSet.pair_mem_prod.mp ((hWFunc s hsW).1 hjv)).1
      obtain ⟨in_, rfl⟩ :=
        mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hi (zfNat_mem_omega m))
      obtain ⟨jn, rfl⟩ :=
        mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega m))
      rw [← apply_eq_of_mem (isFunction_of_isFunc (hWFunc t (hW₀SubW htW₀))) hiu,
        ← apply_eq_of_mem (isFunction_of_isFunc (hWFunc s hsW)) hjv]
      exact htCompat in_ (zfNat_mem_iff.mp hi) jn (zfNat_mem_iff.mp hj)
    rcases ZFSet.mem_union.mp hx with hxp | hxq <;> rcases ZFSet.mem_union.mp hy with hyp | hyq
    · exact (ZFSet.mem_sep.mp hpQ).2 x hxp y hyp hxy
    · by_cases hxr : x ∈ r
      · exact (ZFSet.mem_sep.mp hqQ).2 x (ZFSet.mem_inter.mp
          ((hDelta q (hA₂SubA₁ hqA₂) p (hA₂SubA₁ hpA₂) hqpNe).symm ▸ hxr)).1 y hyq hxy
      · by_cases hyr : y ∈ r
        · exact (ZFSet.mem_sep.mp hpQ).2 x hxp y (ZFSet.mem_inter.mp
            ((hDelta q (hA₂SubA₁ hqA₂) p (hA₂SubA₁ hpA₂) hqpNe).symm ▸ hyr)).2 hxy
        · exact oca_openPair_symm hBSymm
            (hCross y (ZFSet.mem_sdiff.mpr ⟨hyq, hyr⟩) x (ZFSet.mem_sdiff.mpr ⟨hxp, hxr⟩))
    · by_cases hyr : y ∈ r
      · exact (ZFSet.mem_sep.mp hqQ).2 x hxq y (ZFSet.mem_inter.mp
          ((hDelta q (hA₂SubA₁ hqA₂) p (hA₂SubA₁ hpA₂) hqpNe).symm ▸ hyr)).1 hxy
      · by_cases hxr : x ∈ r
        · exact (ZFSet.mem_sep.mp hpQ).2 x (ZFSet.mem_inter.mp
            ((hDelta q (hA₂SubA₁ hqA₂) p (hA₂SubA₁ hpA₂) hqpNe).symm ▸ hxr)).2 y hyp hxy
        · exact hCross x (ZFSet.mem_sdiff.mpr ⟨hxq, hxr⟩) y (ZFSet.mem_sdiff.mpr ⟨hyp, hyr⟩)
    · exact (ZFSet.mem_sep.mp hqQ).2 x hxq y hyq hxy
  exact hAAnti q (hA₁SubA (hA₂SubA₁ hqA₂)) p (hA₁SubA (hA₂SubA₁ hpA₂)) hqpNe
    ⟨p ∪ q, hpqQ,
     show ZFSet.pair (p ∪ q) q ∈ Q₀le from ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpqQ, hqQ⟩,
       p ∪ q, hpqQ, q, hqQ, rfl, fun _ h => ZFSet.mem_union.mpr (Or.inr h)⟩,
     show ZFSet.pair (p ∪ q) p ∈ Q₀le from ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpqQ, hpQ⟩,
       p ∪ q, hpqQ, p, hpQ, rfl, fun _ h => ZFSet.mem_union.mpr (Or.inl h)⟩⟩

/-- **Pure-`CH` CCC Forcing Poset for `OCA(ℵ₁)`**: under `CH`, if `X ⊆ ω^ω` has size `≤ ℵ₁`
(via `eX : X ↪ ω₁`) and symmetric `B` is not `σ`-`K₁`-homogeneous on `X`, then there exists a ccc
forcing poset `Q` in `M` whose conditions are finite `K₀`-homogeneous subsets of `X` ordered by `⊇`,
in which `{ q ∈ Q.P | ∃ x ∈ q, ∀ β ∈ γ, (x, β) ∉ eX }` is dense for every `γ ∈ ω₁`. -/
theorem oca_exists_ccc_poset_of_ch {M : Set ZFSet.{u}} [TransitiveModel M]
    (hCH : CHIn M) {X eX B : ZFSet.{u}} (hXM : X ∈ M)
    (hXSub : X ⊆ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u})
    (heXM : eX ∈ M) (heXInj : IsInjection X (aleph1In M) eX)
    (hBM : B ∈ M) (hBSymm : OCABasisSymm B) (hNot : ¬ OCASigmaK1HomIn M X B) :
    ∃ Q : ForcingPoset M, HasCCC M Q ∧
      Q.P ⊆ ocaFinSubsetsIn M X ∧
      (∀ q ∈ Q.P, ∀ x ∈ q, ∀ y ∈ q, x ≠ y → OCAOpenPair B x y) ∧
      (∀ q₁ ∈ Q.P, ∀ q₂ ∈ Q.P, Q.Le q₁ q₂ ↔ q₂ ⊆ q₁) ∧
      ∀ γ ∈ aleph1In M, ∀ p ∈ Q.P, ∃ q ∈ Q.P, Q.Le q p ∧
        ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ eX := by
  have hTrans := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨θ, hθM, hθReg, h1θ, R, _, _, enum, _, _, henumSurj, seq, hseqM, hseqFunc,
    hseqProps, hNProps⟩ := oca_ch_exists_avoiding_seq hCH hXM heXM heXInj hBM hNot
  obtain ⟨Q₀, hQ₀P, hQ₀le, _, hQ₀CCC⟩ := oca_Q0_hasCCC hθM hθReg h1θ hXM hXSub hBM hBSymm
    henumSurj hseqM hseqFunc (fun α hα β hβα => (hseqProps α hα β hβα).1) hNProps
  have hYSubX : ran seq ⊆ X := fun y hy => by
    obtain ⟨α, hαy⟩ := mem_ran.mp hy; exact (ZFSet.pair_mem_prod.mp (hseqFunc.1 hαy)).2
  -- Find master condition `p₀ = {apply seq α*} ∈ Q₀.P` avoiding `Bad`!
  let Bad := ZFSet.sep (fun p => ∃ γ ∈ aleph1In M,
      ∀ q ∈ Q₀.P, p ⊆ q → ∀ x ∈ q, ∃ β ∈ γ, ZFSet.pair x β ∈ eX) Q₀.P
  have hBadM : Bad ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∀ q ∈ ρ 2, ρ 0 ⊆ q → ∀ x ∈ q, ∃ β ∈ γ, ZFSet.pair x β ∈ ρ 3) :=
      PureDelta0.bex 1 (PureDelta0.ball 3 ((PureDelta0.subset 2 0).imp
        (PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.pair_mem 1 0 7)))))
    have hD := hRaw.toDefinable1 (M := M) [aleph1In M, Q₀.P, eX] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact h1M
      · exact Q₀.P_mem
      · exact heXM)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) Q₀.P_mem
  obtain ⟨Abad, hAbadIn, hAbadSub, hAbadMax⟩ :=
    exists_max_antichain_in_subset Q₀ hBadM ZFSet.sep_subset
  obtain ⟨hAbadM, hAbadAnti⟩ := (mem_antichainsIn Q₀).mp hAbadIn
  have hAbadCnt : IsCountableIn M Abad := hQ₀CCC Abad hAbadM hAbadAnti
  -- For each `b ∈ Abad`, pick least `γ_b ∈ ω₁` witnessing `b ∈ Bad`; bound all `γ_b` below `α*`.
  let GSet := ZFSet.sep (fun pr => ∃ b ∈ Abad, ∃ γ ∈ aleph1In M, pr = ZFSet.pair b γ ∧
      (∀ q ∈ Q₀.P, b ⊆ q → ∀ x ∈ q, ∃ β ∈ γ, ZFSet.pair x β ∈ eX) ∧
      ∀ γ' ∈ γ, ∃ q ∈ Q₀.P, b ⊆ q ∧ ∃ x ∈ q, ∀ β ∈ γ', ZFSet.pair x β ∉ eX)
    (ZFSet.prod Abad (aleph1In M))
  have hGSetM : GSet ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ b ∈ ρ 1, ∃ γ ∈ ρ 2, ρ 0 = ZFSet.pair b γ ∧
          (∀ q ∈ ρ 3, b ⊆ q → ∀ x ∈ q, ∃ β ∈ γ, ZFSet.pair x β ∈ ρ 4) ∧
          ∀ γ' ∈ γ, ∃ q ∈ ρ 3, b ⊆ q ∧ ∃ x ∈ q, ∀ β ∈ γ', ZFSet.pair x β ∉ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 5 ((PureDelta0.subset 2 0).imp
            (PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.pair_mem 1 0 9))))).and
         (PureDelta0.ball 0 (PureDelta0.bex 6 ((PureDelta0.subset 3 0).and
            (PureDelta0.bex 0 (PureDelta0.ball 2 (PureDelta0.pair_mem 1 0 10).not))))))))
    have hD := hRaw.toDefinable1 (M := M) [Abad, aleph1In M, Q₀.P, eX] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hAbadM
      · exact h1M
      · exact Q₀.P_mem
      · exact heXM)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hAbadM h1M)
  have hGSetFunc : ZFSet.IsFunc Abad (aleph1In M) GSet := by
    refine ⟨ZFSet.sep_subset, fun b hb => ?_⟩
    obtain ⟨_, γ₁, hγ₁, hWit₁⟩ := ZFSet.mem_sep.mp (hAbadSub hb)
    let S : Set Ordinal.{u} :=
      { rk | ∃ γ ∈ aleph1In M, rk = γ.rank ∧
          ∀ q ∈ Q₀.P, b ⊆ q → ∀ x ∈ q, ∃ β ∈ γ, ZFSet.pair x β ∈ eX }
    obtain ⟨γ₀, hγ₀, hγ₀rk, hWit₀⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S ⟨γ₁.rank, γ₁, hγ₁, rfl, hWit₁⟩
    have hMin₀ : ∀ γ' ∈ γ₀, ∃ q ∈ Q₀.P, b ⊆ q ∧ ∃ x ∈ q, ∀ β ∈ γ', ZFSet.pair x β ∉ eX := by
      intro γ' hγ'; by_contra hNo; push Not at hNo
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨γ', isOrdinal_aleph1In.isTransitive.mem_trans hγ' hγ₀, rfl, hNo⟩
        (hγ₀rk ▸ ZFSet.rank_lt_of_mem hγ')
    refine ⟨γ₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hb, hγ₀⟩, b, hb, γ₀, hγ₀, rfl,
      hWit₀, hMin₀⟩, fun γ' hγ' => ?_⟩
    obtain ⟨_, _, _, _, hγ'1, hpq, hWit', hMin'⟩ := ZFSet.mem_sep.mp hγ'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hγ'1)
        (isOrdinal_aleph1In.mem hγ₀) with hlt | hEq | hgt
    · obtain ⟨q, hqP, hbq, x, hxq, hxNo⟩ := hMin₀ γ' hlt
      obtain ⟨β, hβ, hxβ⟩ := hWit' q hqP hbq x hxq; exact (hxNo β hβ hxβ).elim
    · exact hEq
    · obtain ⟨q, hqP, hbq, x, hxq, hxNo⟩ := hMin' γ₀ hgt
      obtain ⟨β, hβ, hxβ⟩ := hWit₀ q hqP hbq x hxq; exact (hxNo β hβ hxβ).elim
  have hRanCnt : IsCountableIn M (ran GSet) := by
    have hGSub : ran GSet ⊆ aleph1In M := fun γ hγ => by
      obtain ⟨b, hbγ⟩ := mem_ran.mp hγ; exact (ZFSet.pair_mem_prod.mp (hGSetFunc.1 hbγ)).2
    have hSurj : HasSurjectionIn M Abad (ran GSet) :=
      ⟨GSet, hGSetM, ⟨fun z hz => let ⟨b, hb, γ, _, hE⟩ := ZFSet.mem_prod.mp (hGSetFunc.1 hz)
         hE ▸ ZFSet.pair_mem_prod.mpr ⟨hb, mem_ran.mpr ⟨b, hE ▸ hz⟩⟩, hGSetFunc.2⟩,
       fun γ hγ => let ⟨b, hbγ⟩ := mem_ran.mp hγ
         ⟨b, (ZFSet.pair_mem_prod.mp (hGSetFunc.1 hbγ)).1, hbγ⟩⟩
    exact isCountableIn_of_hasInjectionIn (ran_mem hGSetM) hAbadM
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hGSetM) hAbadM hSurj) hAbadCnt
  obtain ⟨αStar, hαStar1, hαStarGt⟩ := oca_countable_subset_aleph1_bounded (ran_mem hGSetM)
    (fun γ hγ => let ⟨b, hbγ⟩ := mem_ran.mp hγ
      (ZFSet.pair_mem_prod.mp (hGSetFunc.1 hbγ)).2) hRanCnt
  let yStar := apply seq αStar
  have hyStarY : yStar ∈ ran seq := mem_ran.mpr ⟨αStar, pair_apply_mem
    (isFunction_of_isFunc hseqFunc) ((dom_eq_of_isFunc hseqFunc).symm ▸ hαStar1)⟩
  let p₀ : ZFSet.{u} := {yStar}
  have hp₀M : p₀ ∈ M := TransitiveModel.singleton_mem (hTrans (ran_mem hseqM) hyStarY)
  have hp₀Q₀ : p₀ ∈ Q₀.P := by
    rw [hQ₀P]; refine ZFSet.mem_sep.mpr ⟨(mem_ocaFinSubsetsIn (ran_mem hseqM)).mpr ⟨hp₀M,
      fun _ hz => (ZFSet.mem_singleton.mp hz) ▸ hyStarY,
      by have : p₀ = insert yStar ∅ := by ext z; simp [p₀]
         rw [this]; exact isFiniteIn_insert (hTrans (ran_mem hseqM) hyStarY)
           (TransitiveModel.empty_mem M) isFiniteIn_empty⟩,
      fun x hx y hy hxy =>
        (hxy ((ZFSet.mem_singleton.mp hx).trans (ZFSet.mem_singleton.mp hy).symm)).elim⟩
  let QP := ZFSet.sep (fun q => p₀ ⊆ q) Q₀.P
  have hQPM : QP ∈ M := TransitiveModel.sep_mem_of_definable
    (((PureDelta0.subset 1 0).toDefinable1 [p₀] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hp₀M)).of_iff
      fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) Q₀.P_mem
  let Qle := ZFSet.sep (fun pr => ∃ q₁ ∈ QP, ∃ q₂ ∈ QP, pr = ZFSet.pair q₁ q₂ ∧ q₂ ⊆ q₁)
    (ZFSet.prod QP QP)
  have hQleM : Qle ∈ M := by
    have hRawLe : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ q₁ ∈ ρ 1, ∃ q₂ ∈ ρ 1, ρ 0 = ZFSet.pair q₁ q₂ ∧ q₂ ⊆ q₁) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and (PureDelta0.subset 0 1)))
    have hDL := hRawLe.toDefinable1 (M := M) [QP] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hQPM)
    exact TransitiveModel.sep_mem_of_definable (hDL.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.prod_mem hQPM hQPM)
  have hp₀QP : p₀ ∈ QP := ZFSet.mem_sep.mpr ⟨hp₀Q₀, fun _ h => h⟩
  have hRawQ : IsRawForcingPoset QP Qle p₀ :=
    ⟨hp₀QP, ZFSet.sep_subset,
     fun p hp => ZFSet.mem_sep.mpr
       ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, p, hp, p, hp, rfl, fun _ h => h⟩,
     fun p hp q _ r hr h1 h2 => by
       obtain ⟨_, _, _, _, _, hp1, hqp⟩ := ZFSet.mem_sep.mp h1
       obtain ⟨_, _, _, _, _, hp2, hrq⟩ := ZFSet.mem_sep.mp h2
       obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
       obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
       exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hr⟩, p, hp, r, hr, rfl,
         fun _ hz => hqp (hrq hz)⟩,
     fun p hp => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp₀QP⟩, p, hp, p₀, hp₀QP, rfl,
       (ZFSet.mem_sep.mp hp).2⟩⟩
  let Q := mkForcingPosetOfRaw hQPM hQleM hp₀M hRawQ
  have hQLeIff : ∀ q₁ ∈ QP, ∀ q₂ ∈ QP, Q.Le q₁ q₂ ↔ q₂ ⊆ q₁ := fun q₁ h1 q₂ h2 => by
    change ZFSet.pair q₁ q₂ ∈ Qle ↔ q₂ ⊆ q₁; rw [ZFSet.mem_sep]
    exact ⟨fun ⟨_, _, _, _, _, hp, hSub⟩ => let ⟨hA, hB⟩ := ZFSet.pair_inj.mp hp; hA ▸ hB ▸ hSub,
      fun hSub => ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, q₁, h1, q₂, h2, rfl, hSub⟩⟩
  have hQ₀LeIff : ∀ q₁ ∈ Q₀.P, ∀ q₂ ∈ Q₀.P, Q₀.Le q₁ q₂ ↔ q₂ ⊆ q₁ := fun q₁ h1 q₂ h2 => by
    change ZFSet.pair q₁ q₂ ∈ Q₀.le ↔ q₂ ⊆ q₁; rw [hQ₀le, ZFSet.mem_sep]
    exact ⟨fun ⟨_, _, _, _, _, hp, hSub⟩ => let ⟨hA, hB⟩ := ZFSet.pair_inj.mp hp; hA ▸ hB ▸ hSub,
      fun hSub => ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, q₁, h1, q₂, h2, rfl, hSub⟩⟩
  refine ⟨Q, fun A hAM ⟨hASub, hAAnti⟩ => ?_, fun q hq => ?_, fun q hq => ?_, hQLeIff,
    fun γ hγ p hp => ?_⟩
  · refine hQ₀CCC A hAM ⟨fun q hq => (ZFSet.mem_sep.mp (hASub hq)).1,
      fun q₁ h1 q₂ h2 hne ⟨w, hwQ₀, hw1, hw2⟩ => ?_⟩
    have hq₁QP := hASub h1
    have hq₂QP := hASub h2
    have hwQP : w ∈ QP := ZFSet.mem_sep.mpr ⟨hwQ₀, fun z hz =>
      (hQ₀LeIff w hwQ₀ q₁ (ZFSet.mem_sep.mp hq₁QP).1).mp hw1 ((ZFSet.mem_sep.mp hq₁QP).2 hz)⟩
    exact hAAnti q₁ h1 q₂ h2 hne ⟨w, hwQP,
      (hQLeIff w hwQP q₁ hq₁QP).mpr ((hQ₀LeIff w hwQ₀ q₁ (ZFSet.mem_sep.mp hq₁QP).1).mp hw1),
      (hQLeIff w hwQP q₂ hq₂QP).mpr ((hQ₀LeIff w hwQ₀ q₂ (ZFSet.mem_sep.mp hq₂QP).1).mp hw2)⟩
  · have hqQ₀ : q ∈ Q₀.P := (ZFSet.mem_sep.mp hq).1
    rw [hQ₀P] at hqQ₀
    obtain ⟨hqM, hqSubY, hqFin⟩ :=
      (mem_ocaFinSubsetsIn (ran_mem hseqM)).mp (ZFSet.mem_sep.mp hqQ₀).1
    exact (mem_ocaFinSubsetsIn hXM).mpr ⟨hqM, fun _ hz => hYSubX (hqSubY hz), hqFin⟩
  · have hqQ₀ : q ∈ Q₀.P := (ZFSet.mem_sep.mp hq).1
    rw [hQ₀P] at hqQ₀; exact (ZFSet.mem_sep.mp hqQ₀).2
  · obtain ⟨hpQ₀, hp₀p⟩ := ZFSet.mem_sep.mp hp
    have hpNotBad : p ∉ Bad := by
      intro hpBad
      obtain ⟨b, hbAbad, w, hwQ₀, hwp, hwb⟩ := hAbadMax p hpBad
      obtain ⟨γb, hbγb, _⟩ := hGSetFunc.2 b hbAbad
      have hγbLt : γb ∈ αStar := hαStarGt γb (mem_ran.mpr ⟨b, hbγb⟩)
      obtain ⟨_, _, _, _, _, hpq, hWitb, _⟩ := ZFSet.mem_sep.mp hbγb
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hbw : b ⊆ w := (hQ₀LeIff w hwQ₀ b (ZFSet.mem_sep.mp (hAbadSub hbAbad)).1).mp hwb
      have hpw : p ⊆ w := (hQ₀LeIff w hwQ₀ p hpQ₀).mp hwp
      have hyStarW : yStar ∈ w := hpw (hp₀p (ZFSet.mem_singleton.mpr rfl))
      obtain ⟨β, hβγb, hyβ⟩ := hWitb w hwQ₀ hbw yStar hyStarW
      exact (hseqProps αStar hαStar1 β
        ((isOrdinal_aleph1In.mem hαStar1).isTransitive.mem_trans hβγb hγbLt)).2 hyβ
    have hEx : ∃ q ∈ Q₀.P, p ⊆ q ∧ ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ eX := by
      by_contra hNo; push Not at hNo
      exact hpNotBad (ZFSet.mem_sep.mpr ⟨hpQ₀, γ, hγ, hNo⟩)
    obtain ⟨q, hqQ₀, hpq, x, hxq, hxNo⟩ := hEx
    have hqQP : q ∈ QP := ZFSet.mem_sep.mpr ⟨hqQ₀, fun _ hz => hpq (hp₀p hz)⟩
    exact ⟨q, hqQP, (hQLeIff q hqQP p hp).mpr hpq, x, hxq, hxNo⟩

/-! ### Part 2D: Mixing Along an Antichain, `PFA → OCA(ℵ₁)`, and `PFA → ¬ ExistsNSVTowerIn` -/

/-- Mix a family `f : A → Name` of `P`-names along an antichain `A ⊆ P.P` into a single `P`-name
that evaluates to `val G (apply f a)` whenever `a ∈ A ∩ G`. -/
def mixOverAntichain {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) (A f : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ a ∈ A, ∃ τ ∈ ran f, ZFSet.pair a τ ∈ f ∧
      ∃ r ∈ poset.P, poset.Le r a ∧ ∃ σ ∈ dom (ZFSet.sUnion (ran f)), ∃ s ∈ poset.P,
        ZFSet.pair σ s ∈ τ ∧ poset.Le r s ∧ pr = ZFSet.pair σ r)
    (ZFSet.prod (dom (ZFSet.sUnion (ran f))) poset.P)

theorem mixOverAntichain_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {A f : ZFSet.{u}} (hAM : A ∈ M) (hfM : f ∈ M) :
    mixOverAntichain poset A f ∈ M := by
  have hRanM : ran f ∈ M := ran_mem hfM
  have hDomUM : dom (ZFSet.sUnion (ran f)) ∈ M := dom_mem (TransitiveModel.sUnion_mem hRanM)
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ a ∈ ρ 1, ∃ τ ∈ ρ 2, ZFSet.pair a τ ∈ ρ 3 ∧
        ∃ r ∈ ρ 4, ZFSet.pair r a ∈ ρ 5 ∧ ∃ σ ∈ ρ 6, ∃ s ∈ ρ 4,
          ZFSet.pair σ s ∈ τ ∧ ZFSet.pair r s ∈ ρ 5 ∧ ρ 0 = ZFSet.pair σ r) :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and
      (PureDelta0.bex 6 ((PureDelta0.pair_mem 0 2 8).and
        (PureDelta0.bex 9 (PureDelta0.bex 8 ((PureDelta0.pair_mem 1 0 3).and
          ((PureDelta0.pair_mem 2 0 10).and (PureDelta0.isPair 1 2 5)))))))))
  have hD := hRaw.toDefinable1 (M := M)
    [A, ran f, f, poset.P, poset.le, dom (ZFSet.sUnion (ran f))] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact hAM
      · exact hRanM
      · exact hfM
      · exact poset.P_mem
      · exact poset.le_mem
      · exact hDomUM)
  exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      ForcingPoset.Le]) (TransitiveModel.prod_mem hDomUM poset.P_mem)

theorem isName_mixOverAntichain {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {A f : ZFSet.{u}}
    (hNames : ∀ τ ∈ ran f, IsName poset.P τ) :
    IsName poset.P (mixOverAntichain poset A f) := by
  rw [isName_iff]
  intro pr hpr
  obtain ⟨_, _, _, τ, hτRan, _, r, hrP, _, σ, _, s, _, hσs, _, rfl⟩ := ZFSet.mem_sep.mp hpr
  have hσN : IsName poset.P σ := by
    obtain ⟨σ', s', hEq, _, hN⟩ := (isName_iff.mp (hNames τ hτRan)) _ hσs
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact hN
  exact ⟨σ, r, rfl, hrP, hσN⟩

theorem val_mixOverAntichain {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {A f a : ZFSet.{u}} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) (hAAnti : poset.IsAntichain A)
    (hFn : IsFunction f) (haA : a ∈ A) (haDom : a ∈ dom f) (haG : a ∈ G) :
    val G (mixOverAntichain poset A f) = val G (apply f a) := by
  have haApp : ZFSet.pair a (apply f a) ∈ f := pair_apply_mem hFn haDom
  have haRan : apply f a ∈ ran f := mem_ran.mpr ⟨a, haApp⟩
  ext x; rw [mem_val, mem_val]
  constructor
  · rintro ⟨σ, r, hσr, hrG, rfl⟩
    obtain ⟨_, a', ha'A, τ, _, ha'τ, _, _, hra', σ', _, s, hsP, hσ's, hrs, hEq⟩ :=
      ZFSet.mem_sep.mp hσr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have ha'G : a' ∈ G := hG.upward hrG (hAAnti.1 ha'A) hra'
    have haEq : a' = a := by
      by_contra hne
      obtain ⟨w, hwG, hwa', hwa⟩ := hG.directed ha'G haG
      exact hAAnti.2 a' ha'A a haA hne ⟨w, hG.subset hwG, hwa', hwa⟩
    have hτEq : τ = apply f a := hFn.2 a τ (apply f a) (haEq ▸ ha'τ) haApp
    exact ⟨σ, s, hτEq ▸ hσ's, hG.upward hrG hsP hrs, rfl⟩
  · rintro ⟨σ, s, hσs, hsG, rfl⟩
    obtain ⟨r, hrG, hra, hrs⟩ := hG.directed haG hsG
    have hσDom : σ ∈ dom (ZFSet.sUnion (ran f)) :=
      mem_dom.mpr ⟨s, ZFSet.mem_sUnion.mpr ⟨apply f a, haRan, hσs⟩⟩
    exact ⟨σ, r, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hσDom, hG.subset hrG⟩,
      a, haA, apply f a, haRan, haApp, r, hG.subset hrG, hra, σ, hσDom, s, hG.subset hsG,
      hσs, hrs, rfl⟩, hrG, rfl⟩

/-- Finite subsets of a ground-model set `X` are absolute between `M` and `M[G]`. -/
theorem ocaFinSubsetsIn_eq_of_extension (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) {X : ZFSet.{u}} (hXM : X ∈ M.carrier) :
    ocaFinSubsetsIn (M.extend poset hG).carrier X = ocaFinSubsetsIn M.carrier X := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hXMG : X ∈ MG := hSub hXM
  have hTransM := TransitiveModel.trans (M := M.carrier)
  have hAux : ∀ n : ℕ, ∀ q ∈ MG, q ⊆ X → HasBijectionIn MG (zfNat.{u} n) q →
      q ∈ M.carrier ∧ IsFiniteIn M.carrier q := by
    intro n
    induction n with
    | zero =>
      intro q _ _ ⟨f, _, ⟨hfF, _⟩, _, hfSurj⟩
      have hq0 : q = ∅ := by
        ext z; simp only [ZFSet.notMem_empty, iff_false]
        intro hz; obtain ⟨k, hk, _⟩ := hfSurj z hz; exact ZFSet.notMem_empty k hk
      subst hq0; exact ⟨TransitiveModel.empty_mem M.carrier, isFiniteIn_empty⟩
    | succ n ih =>
      intro q hqMG hqX ⟨f, hfMG, hfInj, _, hfSurj⟩
      have hnMem : zfNat.{u} n ∈ zfNat.{u} (n + 1) := zfNat_mem_iff.mpr (Nat.lt_succ_self n)
      have hFn : IsFunction f := isFunction_of_isFunc hfInj.1
      have hDom : dom f = zfNat.{u} (n + 1) := dom_eq_of_isFunc hfInj.1
      let y := apply f (zfNat.{u} n)
      have hyq : y ∈ q := apply_mem_codomain hfInj.1 hnMem
      have hyM : y ∈ M.carrier := hTransM hXM (hqX hyq)
      let q' := q \ {y}
      have hq'MG : q' ∈ MG :=
        TransitiveModel.sdiff_mem hqMG (TransitiveModel.singleton_mem (hSub hyM))
      let f' := ZFSet.sep (fun pr => ∃ k ∈ zfNat.{u} n, ∃ z ∈ q', pr = ZFSet.pair k z) f
      have hf'MG : f' ∈ MG := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ k ∈ ρ 1, ∃ z ∈ ρ 2, ρ 0 = ZFSet.pair k z) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.isPair 1 0 2))
        have hD := hRaw.toDefinable1 (M := MG) [zfNat.{u} n, q'] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl
          · exact TransitiveModel.trans (M := MG) TransitiveModel.omega_mem (zfNat_mem_omega n)
          · exact hq'MG)
        exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) hfMG
      have hf'Bij : HasBijectionIn MG (zfNat.{u} n) q' := by
        refine ⟨f', hf'MG, ⟨⟨fun pr hpr => ?_, fun k hk => ?_⟩, ?_⟩, ?_⟩
        · obtain ⟨_, k, hk, z, hz, rfl⟩ := ZFSet.mem_sep.mp hpr
          exact ZFSet.pair_mem_prod.mpr ⟨hk, hz⟩
        · have hk1 : k ∈ zfNat.{u} (n + 1) := by
            obtain ⟨m, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive.mem_trans hk (zfNat_mem_omega n))
            exact zfNat_mem_iff.mpr (Nat.lt_succ_of_lt (zfNat_mem_iff.mp hk))
          obtain ⟨z, hkz, hzUniq⟩ := hfInj.1.2 k hk1
          have hzq : z ∈ q := (ZFSet.pair_mem_prod.mp (hfInj.1.1 hkz)).2
          have hzy : z ≠ y := by
            intro hEq
            have hkEq := hfInj.2 k hk1 (zfNat n) hnMem y hyq (hEq ▸ hkz)
              (pair_apply_mem hFn (hDom.symm ▸ hnMem))
            rw [hkEq] at hk; exact Nat.lt_irrefl n (zfNat_mem_iff.mp hk)
          have hzq' : z ∈ q' := ZFSet.mem_sdiff.mpr ⟨hzq, fun h => hzy (ZFSet.mem_singleton.mp h)⟩
          exact ⟨z, ZFSet.mem_sep.mpr ⟨hkz, k, hk, z, hzq', rfl⟩,
            fun z' hz' => hzUniq z' (ZFSet.mem_sep.mp hz').1⟩
        · intro k₁ hk₁ k₂ hk₂ z hz h1 h2
          have hStep : ∀ k ∈ zfNat.{u} n, k ∈ zfNat.{u} (n + 1) := fun k hk => by
            obtain ⟨m, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive.mem_trans hk (zfNat_mem_omega n))
            exact zfNat_mem_iff.mpr (Nat.lt_succ_of_lt (zfNat_mem_iff.mp hk))
          exact hfInj.2 k₁ (hStep k₁ hk₁) k₂ (hStep k₂ hk₂) z (ZFSet.mem_sdiff.mp hz).1
            (ZFSet.mem_sep.mp h1).1 (ZFSet.mem_sep.mp h2).1
        · refine ⟨⟨fun pr hpr => ?_, fun k hk => ?_⟩, fun z hz => ?_⟩
          · obtain ⟨_, k, hk, z, hz, rfl⟩ := ZFSet.mem_sep.mp hpr
            exact ZFSet.pair_mem_prod.mpr ⟨hk, hz⟩
          · have hk1 : k ∈ zfNat.{u} (n + 1) := by
              obtain ⟨m, rfl⟩ := mem_omega_iff.mp
                (isOrdinal_omega.isTransitive.mem_trans hk (zfNat_mem_omega n))
              exact zfNat_mem_iff.mpr (Nat.lt_succ_of_lt (zfNat_mem_iff.mp hk))
            obtain ⟨z, hkz, hzUniq⟩ := hfInj.1.2 k hk1
            have hzq : z ∈ q := (ZFSet.pair_mem_prod.mp (hfInj.1.1 hkz)).2
            have hzy : z ≠ y := by
              intro hEq
              have hkEq := hfInj.2 k hk1 (zfNat n) hnMem y hyq (hEq ▸ hkz)
                (pair_apply_mem hFn (hDom.symm ▸ hnMem))
              rw [hkEq] at hk; exact Nat.lt_irrefl n (zfNat_mem_iff.mp hk)
            have hzq' : z ∈ q' :=
              ZFSet.mem_sdiff.mpr ⟨hzq, fun h => hzy (ZFSet.mem_singleton.mp h)⟩
            exact ⟨z, ZFSet.mem_sep.mpr ⟨hkz, k, hk, z, hzq', rfl⟩,
              fun z' hz' => hzUniq z' (ZFSet.mem_sep.mp hz').1⟩
          · obtain ⟨hzq, hzy⟩ := ZFSet.mem_sdiff.mp hz
            obtain ⟨k, hk1, hkz⟩ := hfSurj z hzq
            obtain ⟨m, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive.mem_trans hk1 (zfNat_mem_omega (n + 1)))
            have hmn : m < n := by
              have hle : m ≤ n := Nat.lt_succ_iff.mp (zfNat_mem_iff.mp hk1)
              rcases lt_or_eq_of_le hle with hlt | hEq
              · exact hlt
              · exfalso; apply hzy; rw [ZFSet.mem_singleton]
                exact hFn.2 (zfNat n) z y (hEq ▸ hkz) (pair_apply_mem hFn (hDom.symm ▸ hnMem))
            exact ⟨zfNat m, zfNat_mem_iff.mpr hmn,
              ZFSet.mem_sep.mpr ⟨hkz, zfNat m, zfNat_mem_iff.mpr hmn, z, hz, rfl⟩⟩
      obtain ⟨hq'M, hq'Fin⟩ := ih q' hq'MG (fun z hz => hqX (ZFSet.mem_sdiff.mp hz).1) hf'Bij
      have hqEq : q = insert y q' := by
        ext z; simp only [ZFSet.mem_insert_iff, q', ZFSet.mem_sdiff, ZFSet.mem_singleton]
        exact ⟨fun hz => by by_cases h : z = y <;> [exact Or.inl h; exact Or.inr ⟨hz, h⟩],
          fun h => h.elim (fun h => h ▸ hyq) And.left⟩
      rw [hqEq]
      exact ⟨TransitiveModel.insert_mem hyM hq'M, isFiniteIn_insert hyM hq'M hq'Fin⟩
  ext q; rw [mem_ocaFinSubsetsIn hXMG, mem_ocaFinSubsetsIn hXM]
  constructor
  · rintro ⟨hqMG, hqX, n, hBij⟩
    obtain ⟨hqM, hqFin⟩ := hAux n q hqMG hqX hBij
    exact ⟨hqM, hqX, hqFin⟩
  · rintro ⟨hqM, hqX, n, f, hfM, hfBij⟩
    exact ⟨hSub hqM, hqX, n, f, hSub hfM, hfBij⟩

/-- Canonical pool of nice `P`-names for subsets of a ground-model set `A ∈ M`. -/
def subCheckPool {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) (A : ZFSet.{u}) : ZFSet.{u} :=
  TransitiveModel.powersetIn M (ZFSet.prod (dom (check poset.one A)) poset.P)

theorem subCheckPool_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {A : ZFSet.{u}} (hAM : A ∈ M) :
    subCheckPool poset A ∈ M :=
  TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem
    (dom_mem (check_mem poset.one_mem hAM)) poset.P_mem)

theorem mem_dom_check_iff {one A π : ZFSet.{u}} :
    π ∈ dom (check one A) ↔ ∃ a ∈ A, π = check one a := by
  rw [mem_dom]
  constructor
  · rintro ⟨p, hp⟩
    obtain ⟨a, ha, hEq⟩ := mem_check.mp hp
    exact ⟨a, ha, (ZFSet.pair_inj.mp hEq).1⟩
  · rintro ⟨a, ha, rfl⟩
    exact ⟨one, mem_check.mpr ⟨a, ha, rfl⟩⟩

theorem isName_of_mem_subCheckPool {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {A τ : ZFSet.{u}} (hAM : A ∈ M) (hτ : τ ∈ subCheckPool poset A) :
    IsName poset.P τ := by
  have hSub : τ ⊆ ZFSet.prod (dom (check poset.one A)) poset.P :=
    ((TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem
      (dom_mem (check_mem poset.one_mem hAM)) poset.P_mem)).mp hτ).2
  rw [isName_iff]
  intro pr hpr
  obtain ⟨π, hπD, p, hpP, rfl⟩ := ZFSet.mem_prod.mp (hSub hpr)
  obtain ⟨a, _, rfl⟩ := mem_dom_check_iff.mp hπD
  exact ⟨check poset.one a, p, rfl, hpP, isName_check poset.one_mem_P a⟩

/-- Every `P`-name `σ` forced by `r` to be a subset of `check P.one A` is forced by `r` to equal
some nice name `τ ∈ subCheckPool P A`. -/
theorem exists_subCheckPool_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {A r σ : ZFSet.{u}} (hAM : A ∈ M.carrier) (hrP : r ∈ poset.P)
    (hσM : σ ∈ M.carrier) (hσName : IsName poset.P σ)
    (hSub : ∀ (G : Set ZFSet.{u}), IsGeneric poset G → r ∈ G → val G σ ⊆ A) :
    ∃ τ ∈ subCheckPool poset A, ForcesEq poset r τ σ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hDomM : dom (check poset.one A) ∈ M.carrier := dom_mem (check_mem poset.one_mem hAM)
  let τ := ZFSet.sep (fun pr => ∃ π ∈ dom (check poset.one A), ∃ p ∈ poset.P,
      pr = ZFSet.pair π p ∧ ForcesMem poset p π σ)
    (ZFSet.prod (dom (check poset.one A)) poset.P)
  have hτM : τ ∈ M.carrier := by
    have hFM : Definable2 M.carrier (fun p π => ForcesMem poset p π σ) := by
      let params : ℕ → ZFSet.{u} := fun | 0 => poset.P | 1 => poset.le | _ => σ
      refine ⟨(ZFFormula.forcesMemF 1 3 0 2 5), params, fun i => by
          rcases i with _ | _ | i <;> [exact poset.P_mem; exact poset.le_mem; exact hσM],
        fun ρ hρ => ?_⟩
      exact (realize_forcesMemF (ρ := interleave ρ params) (iP := 1) (iLe := 3) (ip := 0)
        (iσ := 2) (iτ := 5) poset
        (by change interleave ρ params (2 * 0 + 1) = _; rw [interleave_odd]; rfl)
        (by change interleave ρ params (2 * 1 + 1) = _; rw [interleave_odd]; rfl)
        (by change interleave ρ params (2 * 1) ∈ _; rw [interleave_even]; exact hρ 1)
        (by change interleave ρ params (2 * 2 + 1) ∈ _; rw [interleave_odd]; exact hσM)).symm
    have hD : Definable1 M.carrier (fun pr => ∃ π ∈ dom (check poset.one A), ∃ p ∈ poset.P,
        pr = ZFSet.pair π p ∧ ForcesMem poset p π σ) :=
      (DefinablePred.bex_const hTrans hDomM (DefinablePred.bex_const hTrans poset.P_mem
        ((Delta0Pred.isPair hTrans (TransitiveModel.nonempty (M := M.carrier)) 1 0 2).toDefinable
          |>.and (hFM.reindex (fun | 0 => 0 | 1 => 1 | n => n))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hDomM poset.P_mem)
  have hτPool : τ ∈ subCheckPool poset A :=
    (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hDomM poset.P_mem)).mpr
      ⟨hτM, ZFSet.sep_subset⟩
  have hτName : IsName poset.P τ := isName_of_mem_subCheckPool poset hAM hτPool
  refine ⟨τ, hτPool, (forcesEq_iff_forall_generic M poset hrP hτM hσM hτName hσName).mpr
    fun G hG hrG => ?_⟩
  ext x; rw [mem_val]
  constructor
  · rintro ⟨π, p, hπp, hpG, rfl⟩
    obtain ⟨_, π', hπ'D, p', _, hEq, hFMem⟩ := ZFSet.mem_sep.mp hπp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨a, haA, rfl⟩ := mem_dom_check_iff.mp hπ'D
    exact (truth_mem hG (check_mem poset.one_mem (hTrans hAM haA)) hσM
      (isName_check poset.one_mem_P a) hσName).mpr ⟨p, hpG, hFMem⟩
  · intro hx
    have hxA : x ∈ A := hSub G hG hrG hx
    have hxChk : val G (check poset.one x) ∈ val G σ := by
      rwa [val_check hG.one_mem x]
    obtain ⟨p, hpG, hpF⟩ := (truth_mem hG (check_mem poset.one_mem (hTrans hAM hxA)) hσM
      (isName_check poset.one_mem_P x) hσName).mp hxChk
    have hChkDom : check poset.one x ∈ dom (check poset.one A) :=
      mem_dom_check_iff.mpr ⟨x, hxA, rfl⟩
    exact ⟨check poset.one x, p, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hChkDom, hG.subset hpG⟩,
       check poset.one x, hChkDom, p, hG.subset hpG, rfl, hpF⟩, hpG,
      val_check hG.one_mem x⟩

/-- First-order formula expressing that `(ρ 0, ρ 1, ρ 2)` is a proper forcing poset of finite
`K₀`-homogeneous subsets of `X` (`⊆ ρ 3 = S`) ordered by `⊇`, with `K₀`-open basis `ρ 4 = B`,
injection `ρ 5 = eX`, `ρ 6 = ω₁`, `ρ 7 = finSeqs ω`, and dense sets avoiding initial segments of
`eX`. -/
def ZFFormula.ocaGoodPosetF : ZFFormula :=
  .and (isProperPosetF 0 1 2)
    (.and (ZFFormula.subset 0 3)
      (.and (ball 0 (ball 0 (ball 1 ((ZFFormula.not (.eq 1 0)).imp
          (bex 10 (bex 11 (.and (pairMemF 1 0 9) (.and (subset 1 3) (subset 0 2)))))))))
        (.and (ball 0 (ball 1 ((pairMemF 1 0 3).iff (subset 0 1))))
          (ball 6 (ball 1 (bex 2 (.and (pairMemF 0 1 4)
            (bex 0 (ball 3 (ZFFormula.not (pairMemF 1 0 10)))))))))))

theorem realize_ocaGoodPosetF {M : Set ZFSet.{u}} [TransitiveModel M]
    {Q_P Q_le Q_one S B eX w1 : ZFSet.{u}}
    (hQPM : Q_P ∈ M) (hQleM : Q_le ∈ M) (hQoneM : Q_one ∈ M)
    (hBM : B ∈ M) (heXM : eX ∈ M) (hw1M : w1 ∈ M) :
    Realize M ZFFormula.ocaGoodPosetF
        (envCons Q_P (envCons Q_le (envCons Q_one (envCons S (envCons B (envCons eX
          (envCons w1 (envCons (finSeqs ZFSet.omega.{u}) (fun _ => ∅))))))))) ↔
      (∃ hRaw : IsRawForcingPoset Q_P Q_le Q_one,
          IsProperIn M (mkForcingPosetOfRaw hQPM hQleM hQoneM hRaw)) ∧
        Q_P ⊆ S ∧
        (∀ q ∈ Q_P, ∀ x ∈ q, ∀ y ∈ q, x ≠ y → OCAOpenPair B x y) ∧
        (∀ q₁ ∈ Q_P, ∀ q₂ ∈ Q_P, ZFSet.pair q₁ q₂ ∈ Q_le ↔ q₂ ⊆ q₁) ∧
        (∀ γ ∈ w1, ∀ p ∈ Q_P, ∃ q ∈ Q_P, ZFSet.pair q p ∈ Q_le ∧
          ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ eX) := by
  have hT := TransitiveModel.trans (M := M)
  have hFM : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem TransitiveModel.omega_mem
  unfold ZFFormula.ocaGoodPosetF
  simp only [realize_and]
  refine and_congr (realize_isProperPosetF hQPM hQleM hQoneM)
    (and_congr (realize_subset hT hQPM)
      (and_congr ?_ (and_congr ?_ ?_)))
  · rw [realize_ball_of_transitive hT hQPM]
    refine forall_congr' fun q => imp_congr_right fun hq => ?_
    have hqM := hT hQPM hq
    rw [realize_ball_of_transitive hT hqM]
    refine forall_congr' fun x => imp_congr_right fun hx => ?_
    have hxM := hT hqM hx
    rw [realize_ball_of_transitive hT hqM]
    refine forall_congr' fun y => imp_congr_right fun hy => ?_
    have hyM := hT hqM hy
    rw [realize_imp, realize_not, realize_eq, realize_bex_of_transitive hT hFM]
    refine imp_congr_right fun _ => exists_congr fun s => and_congr_right fun hs => ?_
    have hsM := hT hFM hs
    rw [realize_bex_of_transitive hT hFM]
    refine exists_congr fun t => and_congr_right fun ht => ?_
    have htM := hT hFM ht
    rw [realize_and, realize_and, realize_pairMemF (by simpa using hBM),
      realize_subset hT hsM, realize_subset hT htM]
    rfl
  · rw [realize_ball_of_transitive hT hQPM]
    refine forall_congr' fun q₁ => imp_congr_right fun hq₁ => ?_
    rw [realize_ball_of_transitive hT hQPM]
    refine forall_congr' fun q₂ => imp_congr_right fun hq₂ => ?_
    rw [realize_iff, realize_pairMemF (by simpa using hQleM),
      realize_subset hT (hT hQPM hq₂)]
    rfl
  · rw [realize_ball_of_transitive hT hw1M]
    refine forall_congr' fun γ => imp_congr_right fun hγ => ?_
    have hγM := hT hw1M hγ
    rw [realize_ball_of_transitive hT hQPM]
    refine forall_congr' fun p => imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT hQPM]
    refine exists_congr fun q => and_congr_right fun hq => ?_
    have hqM := hT hQPM hq
    rw [realize_and, realize_pairMemF (by simpa using hQleM), realize_bex_of_transitive hT hqM]
    refine and_congr_right fun _ => exists_congr fun x => and_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT hγM]
    refine forall_congr' fun β => imp_congr_right fun _ => ?_
    rw [realize_not, realize_pairMemF (by simpa using heXM)]
    rfl

/-- Helper: for any `r ∈ collapsePoset M.carrier`, there is `r' ≤ r` and a triple of nice names
`(τP, τLe, τOne) ∈ Pool` forced by `r'` to satisfy `ocaGoodPosetF`. -/
private theorem collapsePoset_oca_good_dense (M : CTM.{u})
    {X eX B r : ZFSet.{u}} (hXM : X ∈ M.carrier)
    (hXSub : X ⊆ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} ZFSet.omega.{u})
    (heXM : eX ∈ M.carrier) (heXInj : IsInjection X (aleph1In M.carrier) eX)
    (hBM : B ∈ M.carrier) (hBSymm : OCABasisSymm B)
    (hNot : ¬ OCASigmaK1HomIn M.carrier X B)
    (hrP : r ∈ (collapsePoset M.carrier).P) :
    let P := collapsePoset M.carrier
    let S := ocaFinSubsetsIn M.carrier X
    ∃ r' ∈ P.P, P.Le r' r ∧
      ∃ τP ∈ subCheckPool P S, ∃ τLe ∈ subCheckPool P (ZFSet.prod S S),
      ∃ τOne ∈ dom (check P.one S),
        Forces P ZFFormula.ocaGoodPosetF r'
          (envCons τP (envCons τLe (envCons τOne (envCons (check P.one S)
            (envCons (check P.one B) (envCons (check P.one eX)
              (envCons (check P.one (aleph1In M.carrier))
                (envCons (check P.one (finSeqs ZFSet.omega.{u})) (fun _ => ∅))))))))) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  let P := collapsePoset M.carrier
  let S := ocaFinSubsetsIn M.carrier X
  have hSM : S ∈ M.carrier := ocaFinSubsetsIn_mem hXM
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hFM : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem TransitiveModel.omega_mem
  obtain ⟨G, hG, hrG⟩ := exists_generic M P hrP
  let MG := (M.extend P hG).carrier
  have : TransitiveModel MG := (M.extend P hG).model
  have hSubM : M.carrier ⊆ MG := subset_genericExtension P hG.one_mem
  have hCH : CHIn MG := collapsePoset_CH M hG
  have h1Eq : aleph1In MG = aleph1In M.carrier :=
    sigmaClosed_aleph1In_eq M P collapsePoset_isSigmaClosed hG
  have hNotMG : ¬ OCASigmaK1HomIn MG X B :=
    sigmaClosed_preserves_not_ocaSigmaK1HomIn M P collapsePoset_isSigmaClosed hG hXM hXSub hNot
  have hSEq : ocaFinSubsetsIn MG X = S := ocaFinSubsetsIn_eq_of_extension M P hG hXM
  have hXSubMG : X ⊆ TransitiveModel.funsIn MG ZFSet.omega.{u} ZFSet.omega.{u} := fun x hx =>
    (TransitiveModel.mem_funsIn TransitiveModel.omega_mem TransitiveModel.omega_mem).mpr
      ⟨hSubM (hTrans hXM hx),
       ((TransitiveModel.mem_funsIn TransitiveModel.omega_mem TransitiveModel.omega_mem).mp
         (hXSub hx)).2⟩
  obtain ⟨Q, hQCCC, hQPSubS, hQOpen, hQLe, hQDense⟩ :=
    oca_exists_ccc_poset_of_ch hCH (hSubM hXM) hXSubMG (hSubM heXM) (h1Eq.symm ▸ heXInj)
      (hSubM hBM) hBSymm hNotMG
  have hQProp : IsProperIn MG Q := isProperIn_of_hasCCC Q hQCCC
  have hQRaw : IsRawForcingPoset Q.P Q.le Q.one :=
    ⟨Q.one_mem_P, Q.le_subset, Q.le_refl, fun _ _ _ _ _ _ h1 h2 => Q.le_trans h1 h2,
      Q.le_one⟩
  have hQPSub : Q.P ⊆ S := hSEq ▸ hQPSubS
  have hQLeSub : Q.le ⊆ ZFSet.prod S S := fun pr hpr => by
    obtain ⟨q₁, hq₁, q₂, hq₂, rfl⟩ := ZFSet.mem_prod.mp (Q.le_subset hpr)
    exact ZFSet.pair_mem_prod.mpr ⟨hQPSub hq₁, hQPSub hq₂⟩
  have hQOneS : Q.one ∈ S := hQPSub Q.one_mem_P
  obtain ⟨σP, hσPM, hσPN, hσPV⟩ := Q.P_mem
  obtain ⟨σLe, hσLeM, hσLeN, hσLeV⟩ := Q.le_mem
  let τOne := check P.one Q.one
  have hτOneM : τOne ∈ M.carrier := check_mem P.one_mem (hTrans hSM hQOneS)
  have hτOneN : IsName P.P τOne := isName_check P.one_mem_P Q.one
  have hτOneDom : τOne ∈ dom (check P.one S) := mem_dom_check_iff.mpr ⟨Q.one, hQOneS, rfl⟩
  -- Pick `r₁ ∈ G` forcing `σP ⊆ Š`, `r₂ ∈ G` forcing `σLe ⊆ (S×S)̌`, `r₃ ∈ G` forcing good poset.
  let ρSubP := envCons σP (envCons (check P.one S) (fun _ => ∅))
  have hρSubPM : ∀ i, ρSubP i ∈ M.carrier := fun
    | 0 => hσPM | 1 => check_mem P.one_mem hSM | _ + 2 => TransitiveModel.empty_mem M.carrier
  have hρSubPN : ∀ i, IsName P.P (ρSubP i) := fun
    | 0 => hσPN | 1 => isName_check P.one_mem_P S | _ + 2 => isName_empty P.P
  have hRealSubP : Realize MG (ZFFormula.subset 0 1) (val G ∘ ρSubP) := by
    rw [realize_subset (TransitiveModel.trans (M := MG))
      (by simpa [ρSubP, hσPV] using Q.P_mem)]
    simpa [ρSubP, hσPV, val_check hG.one_mem] using hQPSub
  obtain ⟨r₁, hr₁G, hr₁F⟩ := (truth_lemma hG (ZFFormula.subset 0 1) hρSubPM hρSubPN).mp hRealSubP
  let ρSubLe := envCons σLe (envCons (check P.one (ZFSet.prod S S)) (fun _ => ∅))
  have hρSubLeM : ∀ i, ρSubLe i ∈ M.carrier := fun
    | 0 => hσLeM | 1 => check_mem P.one_mem (TransitiveModel.prod_mem hSM hSM)
    | _ + 2 => TransitiveModel.empty_mem M.carrier
  have hρSubLeN : ∀ i, IsName P.P (ρSubLe i) := fun
    | 0 => hσLeN | 1 => isName_check P.one_mem_P (ZFSet.prod S S) | _ + 2 => isName_empty P.P
  have hRealSubLe : Realize MG (ZFFormula.subset 0 1) (val G ∘ ρSubLe) := by
    rw [realize_subset (TransitiveModel.trans (M := MG))
      (by simpa [ρSubLe, hσLeV] using Q.le_mem)]
    simpa [ρSubLe, hσLeV, val_check hG.one_mem] using hQLeSub
  obtain ⟨r₂, hr₂G, hr₂F⟩ :=
    (truth_lemma hG (ZFFormula.subset 0 1) hρSubLeM hρSubLeN).mp hRealSubLe
  let ρGood := envCons σP (envCons σLe (envCons τOne (envCons (check P.one S)
    (envCons (check P.one B) (envCons (check P.one eX)
      (envCons (check P.one (aleph1In M.carrier))
        (envCons (check P.one (finSeqs ZFSet.omega.{u})) (fun _ => ∅))))))))
  have hρGoodM : ∀ i, ρGood i ∈ M.carrier := fun
    | 0 => hσPM | 1 => hσLeM | 2 => hτOneM | 3 => check_mem P.one_mem hSM
    | 4 => check_mem P.one_mem hBM | 5 => check_mem P.one_mem heXM
    | 6 => check_mem P.one_mem h1M | 7 => check_mem P.one_mem hFM
    | _ + 8 => TransitiveModel.empty_mem M.carrier
  have hρGoodN : ∀ i, IsName P.P (ρGood i) := fun
    | 0 => hσPN | 1 => hσLeN | 2 => hτOneN | 3 => isName_check P.one_mem_P S
    | 4 => isName_check P.one_mem_P B | 5 => isName_check P.one_mem_P eX
    | 6 => isName_check P.one_mem_P (aleph1In M.carrier)
    | 7 => isName_check P.one_mem_P (finSeqs ZFSet.omega.{u}) | _ + 8 => isName_empty P.P
  have hRealGood : Realize MG ZFFormula.ocaGoodPosetF (fun i => val G (ρGood i)) := by
    have hEnvEq : (fun i => val G (ρGood i)) =
        envCons Q.P (envCons Q.le (envCons Q.one (envCons S (envCons B (envCons eX
          (envCons (aleph1In M.carrier) (envCons (finSeqs ZFSet.omega.{u}) (fun _ => ∅)))))))) := by
      funext i; rcases i with _ | _ | _ | _ | _ | _ | _ | _ | i
      · exact hσPV
      · exact hσLeV
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact val_empty G
    rw [hEnvEq, realize_ocaGoodPosetF Q.P_mem Q.le_mem Q.one_mem (hSubM hBM)
      (hSubM heXM) (hSubM h1M)]
    refine ⟨⟨hQRaw, ?_⟩, hQPSub, hQOpen, hQLe, fun γ hγ => hQDense γ (h1Eq.symm ▸ hγ)⟩
    have hQEq : mkForcingPosetOfRaw Q.P_mem Q.le_mem Q.one_mem hQRaw = Q := by
      cases Q; rfl
    rwa [hQEq]
  obtain ⟨r₃, hr₃G, hr₃F⟩ :=
    (truth_lemma hG ZFFormula.ocaGoodPosetF hρGoodM hρGoodN).mp hRealGood
  -- Combine `r, r₁, r₂, r₃ ∈ G` into a single `r' ∈ G`.
  obtain ⟨r12, hr12G, hr12_1, hr12_2⟩ := hG.directed hr₁G hr₂G
  obtain ⟨r3r, hr3rG, hr3r_3, hr3r_r⟩ := hG.directed hr₃G hrG
  obtain ⟨r', hr'G, hr'12, hr'3r⟩ := hG.directed hr12G hr3rG
  have hr'P : r' ∈ P.P := hG.subset hr'G
  have hr'r : P.Le r' r := hr'3r.trans hr3r_r
  have hr'1 : P.Le r' r₁ := hr'12.trans hr12_1
  have hr'2 : P.Le r' r₂ := hr'12.trans hr12_2
  have hr'3 : P.Le r' r₃ := hr'3r.trans hr3r_3
  obtain ⟨τP, hτPPool, hτPEq⟩ :=
      exists_subCheckPool_eq M P hSM hr'P hσPM hσPN fun G' hG' hr'G' => by
    have hR : Realize (M.extend P hG').carrier (ZFFormula.subset 0 1) (val G' ∘ ρSubP) :=
      (truth_lemma hG' (ZFFormula.subset 0 1) hρSubPM hρSubPN).mpr ⟨r', hr'G', hr₁F.mono hr'1⟩
    have : TransitiveModel (M.extend P hG').carrier := (M.extend P hG').model
    rw [realize_subset (TransitiveModel.trans (M := (M.extend P hG').carrier))
      (show (val G' ∘ ρSubP) 0 ∈ (M.extend P hG').carrier from ⟨σP, hσPM, hσPN, rfl⟩)] at hR
    simpa [ρSubP, val_check hG'.one_mem] using hR
  obtain ⟨τLe, hτLePool, hτLeEq⟩ := exists_subCheckPool_eq M P (TransitiveModel.prod_mem hSM hSM)
      hr'P hσLeM hσLeN fun G' hG' hr'G' => by
    have hR : Realize (M.extend P hG').carrier (ZFFormula.subset 0 1) (val G' ∘ ρSubLe) :=
      (truth_lemma hG' (ZFFormula.subset 0 1) hρSubLeM hρSubLeN).mpr ⟨r', hr'G', hr₂F.mono hr'2⟩
    have : TransitiveModel (M.extend P hG').carrier := (M.extend P hG').model
    rw [realize_subset (TransitiveModel.trans (M := (M.extend P hG').carrier))
      (show (val G' ∘ ρSubLe) 0 ∈ (M.extend P hG').carrier from ⟨σLe, hσLeM, hσLeN, rfl⟩)] at hR
    simpa [ρSubLe, val_check hG'.one_mem] using hR
  have hτPM : τP ∈ M.carrier := hTrans (subCheckPool_mem P hSM) hτPPool
  have hτPN : IsName P.P τP := isName_of_mem_subCheckPool P hSM hτPPool
  have hτLeM : τLe ∈ M.carrier :=
    hTrans (subCheckPool_mem P (TransitiveModel.prod_mem hSM hSM)) hτLePool
  have hτLeN : IsName P.P τLe :=
    isName_of_mem_subCheckPool P (TransitiveModel.prod_mem hSM hSM) hτLePool
  let ρNice := envCons τP (envCons τLe (envCons τOne (envCons (check P.one S)
    (envCons (check P.one B) (envCons (check P.one eX)
      (envCons (check P.one (aleph1In M.carrier))
        (envCons (check P.one (finSeqs ZFSet.omega.{u})) (fun _ => ∅))))))))
  have hρNiceM : ∀ i, ρNice i ∈ M.carrier := fun
    | 0 => hτPM | 1 => hτLeM | 2 => hτOneM | 3 => check_mem P.one_mem hSM
    | 4 => check_mem P.one_mem hBM | 5 => check_mem P.one_mem heXM
    | 6 => check_mem P.one_mem h1M | 7 => check_mem P.one_mem hFM
    | _ + 8 => TransitiveModel.empty_mem M.carrier
  have hρNiceN : ∀ i, IsName P.P (ρNice i) := fun
    | 0 => hτPN | 1 => hτLeN | 2 => hτOneN | 3 => isName_check P.one_mem_P S
    | 4 => isName_check P.one_mem_P B | 5 => isName_check P.one_mem_P eX
    | 6 => isName_check P.one_mem_P (aleph1In M.carrier)
    | 7 => isName_check P.one_mem_P (finSeqs ZFSet.omega.{u}) | _ + 8 => isName_empty P.P
  refine ⟨r', hr'P, hr'r, τP, hτPPool, τLe, hτLePool, τOne, hτOneDom, ?_⟩
  rw [forces_iff_forall_generic M P ZFFormula.ocaGoodPosetF hr'P hρNiceM hρNiceN]
  intro G' hG' hr'G'
  have hEqP : val G' τP = val G' σP :=
    (truth_eq hG' hτPM hσPM hτPN hσPN).mpr ⟨r', hr'G', hτPEq⟩
  have hEqLe : val G' τLe = val G' σLe :=
    (truth_eq hG' hτLeM hσLeM hτLeN hσLeN).mpr ⟨r', hr'G', hτLeEq⟩
  have hEnv' : (val G' ∘ ρNice) = (val G' ∘ ρGood) := by
    funext i; rcases i with _ | _ | i <;> [exact hEqP; exact hEqLe; rfl]
  rw [hEnv']
  exact (truth_lemma hG' ZFFormula.ocaGoodPosetF hρGoodM hρGoodN).mpr
    ⟨r', hr'G', hr₃F.mono hr'3⟩

/-- Helper 1: find a maximal antichain `A` in `collapsePoset M.carrier` and a choice map
`fT : A → Pool` assigning to each `a ∈ A` a triple `((τP, τLe), τOne)` forced by `a` to satisfy
`ocaGoodPosetF`. -/
private theorem collapsePoset_oca_antichain_choice (M : CTM.{u})
    {X eX B : ZFSet.{u}} (hXM : X ∈ M.carrier)
    (hXSub : X ⊆ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} ZFSet.omega.{u})
    (heXM : eX ∈ M.carrier) (heXInj : IsInjection X (aleph1In M.carrier) eX)
    (hBM : B ∈ M.carrier) (hBSymm : OCABasisSymm B)
    (hNot : ¬ OCASigmaK1HomIn M.carrier X B) :
    ∃ A fT : ZFSet.{u},
      A ∈ M.carrier ∧ (collapsePoset M.carrier).IsAntichain A ∧
      (∀ r ∈ (collapsePoset M.carrier).P, ∃ a ∈ A, ∃ w ∈ (collapsePoset M.carrier).P,
        (collapsePoset M.carrier).Le w r ∧ (collapsePoset M.carrier).Le w a) ∧
      fT ∈ M.carrier ∧
      ZFSet.IsFunc A
        (ZFSet.prod (ZFSet.prod
          (subCheckPool (collapsePoset M.carrier) (ocaFinSubsetsIn M.carrier X))
          (subCheckPool (collapsePoset M.carrier)
            (ZFSet.prod (ocaFinSubsetsIn M.carrier X) (ocaFinSubsetsIn M.carrier X))))
          (dom (check (collapsePoset M.carrier).one (ocaFinSubsetsIn M.carrier X)))) fT ∧
      ∀ a ∈ A, ∃ τP ∈ subCheckPool (collapsePoset M.carrier) (ocaFinSubsetsIn M.carrier X),
        ∃ τLe ∈ subCheckPool (collapsePoset M.carrier)
          (ZFSet.prod (ocaFinSubsetsIn M.carrier X) (ocaFinSubsetsIn M.carrier X)),
        ∃ τOne ∈ dom (check (collapsePoset M.carrier).one (ocaFinSubsetsIn M.carrier X)),
          ZFSet.pair a (ZFSet.pair (ZFSet.pair τP τLe) τOne) ∈ fT ∧
          Forces (collapsePoset M.carrier) ZFFormula.ocaGoodPosetF a
            (envCons τP (envCons τLe (envCons τOne
              (envCons (check (collapsePoset M.carrier).one (ocaFinSubsetsIn M.carrier X))
                (envCons (check (collapsePoset M.carrier).one B)
                  (envCons (check (collapsePoset M.carrier).one eX)
                    (envCons (check (collapsePoset M.carrier).one (aleph1In M.carrier))
                      (envCons (check (collapsePoset M.carrier).one (finSeqs ZFSet.omega.{u}))
                        (fun _ => ∅))))))))) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  let P := collapsePoset M.carrier
  let S := ocaFinSubsetsIn M.carrier X
  have hSM : S ∈ M.carrier := ocaFinSubsetsIn_mem hXM
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hFM : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem TransitiveModel.omega_mem
  let PoolP := subCheckPool P S
  let PoolLe := subCheckPool P (ZFSet.prod S S)
  let PoolOne := dom (check P.one S)
  have hPoolPM : PoolP ∈ M.carrier := subCheckPool_mem P hSM
  have hPoolLeM : PoolLe ∈ M.carrier := subCheckPool_mem P (TransitiveModel.prod_mem hSM hSM)
  have hPoolOneM : PoolOne ∈ M.carrier := dom_mem (check_mem P.one_mem hSM)
  let Pool := ZFSet.prod (ZFSet.prod PoolP PoolLe) PoolOne
  have hPoolM : Pool ∈ M.carrier :=
    TransitiveModel.prod_mem (TransitiveModel.prod_mem hPoolPM hPoolLeM) hPoolOneM
  let cS := check P.one S
  let cB := check P.one B
  let ceX := check P.one eX
  let c1 := check P.one (aleph1In M.carrier)
  let cF := check P.one (finSeqs ZFSet.omega.{u})
  have hcSM : cS ∈ M.carrier := check_mem P.one_mem hSM
  have hcBM : cB ∈ M.carrier := check_mem P.one_mem hBM
  have hceXM : ceX ∈ M.carrier := check_mem P.one_mem heXM
  have hc1M : c1 ∈ M.carrier := check_mem P.one_mem h1M
  have hcFM : cF ∈ M.carrier := check_mem P.one_mem hFM
  let Good (p t : ZFSet.{u}) : Prop :=
    ∃ τP ∈ PoolP, ∃ τLe ∈ PoolLe, ∃ τOne ∈ PoolOne,
      t = ZFSet.pair (ZFSet.pair τP τLe) τOne ∧
      Forces P ZFFormula.ocaGoodPosetF p
        (envCons τP (envCons τLe (envCons τOne (envCons cS (envCons cB (envCons ceX
          (envCons c1 (envCons cF (fun _ => ∅)))))))))
  have hGoodDef : Definable2 M.carrier Good := by
    let params : ℕ → ZFSet.{u} := fun
      | 0 => P.P | 1 => P.le | 2 => cS | 3 => cB | 4 => ceX | 5 => c1 | 6 => cF | _ => ∅
    have hFDef : DefinablePred M.carrier (fun ρ =>
        Forces P ZFFormula.ocaGoodPosetF (ρ 0)
          (envCons (ρ 1) (envCons (ρ 2) (envCons (ρ 3) (envCons cS (envCons cB (envCons ceX
            (envCons c1 (envCons cF (fun _ => ∅)))))))))) := by
      refine ⟨(ZFFormula.forcesF ZFFormula.ocaGoodPosetF).reindex
          (fun | 0 => 1 | 1 => 3 | 2 => 0 | 3 => 2 | 4 => 4 | 5 => 6
               | 6 => 5 | 7 => 7 | 8 => 9 | 9 => 11 | 10 => 13 | _ => 15),
        params, fun i => by
          rcases i with _ | _ | _ | _ | _ | _ | _ | i
          · exact P.P_mem
          · exact P.le_mem
          · exact hcSM
          · exact hcBM
          · exact hceXM
          · exact hc1M
          · exact hcFM
          · exact TransitiveModel.empty_mem M.carrier,
        fun ρ hρ => ?_⟩
      rw [realize_reindex]
      have hEnv : (interleave ρ params ∘
          fun | 0 => 1 | 1 => 3 | 2 => 0 | 3 => 2 | 4 => 4 | 5 => 6
              | 6 => 5 | 7 => 7 | 8 => 9 | 9 => 11 | 10 => 13 | _ => 15) =
          envCons P.P (envCons P.le (envCons (ρ 0)
            (envCons (ρ 1) (envCons (ρ 2) (envCons (ρ 3) (envCons cS (envCons cB
              (envCons ceX (envCons c1 (envCons cF (fun _ => ∅))))))))))) := by
        funext n; rcases n with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | n <;>
          simp [interleave, params, envCons]
      rw [hEnv]
      exact (realize_forcesF P ZFFormula.ocaGoodPosetF (fun i => by
        rcases i with _ | _ | _ | _ | _ | _ | _ | _ | i
        · exact hρ 1
        · exact hρ 2
        · exact hρ 3
        · exact hcSM
        · exact hcBM
        · exact hceXM
        · exact hc1M
        · exact hcFM
        · exact TransitiveModel.empty_mem M.carrier)).symm
    have hGood' : Definable2 M.carrier (fun p t =>
        ∃ τP ∈ PoolP, ∃ τLe ∈ PoolLe, ∃ τOne ∈ PoolOne,
          (∃ w ∈ ZFSet.prod PoolP PoolLe, w = ZFSet.pair τP τLe ∧ t = ZFSet.pair w τOne) ∧
          Forces P ZFFormula.ocaGoodPosetF p
            (envCons τP (envCons τLe (envCons τOne (envCons cS (envCons cB (envCons ceX
              (envCons c1 (envCons cF (fun _ => ∅)))))))))) :=
      (DefinablePred.bex_const hTrans hPoolPM
        (DefinablePred.bex_const hTrans hPoolLeM
          (DefinablePred.bex_const hTrans hPoolOneM
            ((Delta0Pred.bex_const hTrans (TransitiveModel.prod_mem hPoolPM hPoolLeM)
                ((Delta0Pred.isPair hTrans hNe 3 2 0).and
                  (Delta0Pred.isPair hTrans hNe 0 1 5))).toDefinable.and
              (hFDef.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine hGood'.of_iff fun ρ _ => ?_
    refine exists_congr fun τP => and_congr_right fun h1 =>
      exists_congr fun τLe => and_congr_right fun h2 =>
      exists_congr fun τOne => and_congr_right fun _ => and_congr_left fun _ => ?_
    exact ⟨fun ⟨_, _, hW, hT⟩ => hW ▸ hT,
      fun hT => ⟨ZFSet.pair τP τLe, ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, rfl, hT⟩⟩
  -- Pick a maximal antichain `A` of conditions `p ∈ P.P` admitting `t ∈ Pool` with `Good p t`.
  let W := ZFSet.sep (fun p => ∃ t ∈ Pool, Good p t) P.P
  have hWM : W ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hPoolM
      (hGoodDef.reindex (fun | 0 => 1 | _ => 0))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]) P.P_mem
  obtain ⟨A, hAIn, hASubW, hAMaxW⟩ := exists_max_antichain_in_subset P hWM ZFSet.sep_subset
  obtain ⟨hAM, hAAnti⟩ := (mem_antichainsIn P).mp hAIn
  have hADense : ∀ r ∈ P.P, ∃ a ∈ A, ∃ w ∈ P.P, P.Le w r ∧ P.Le w a := fun r hrP => by
    obtain ⟨r', hr'P, hr'r, τP, h1, τLe, h2, τOne, h3, hr'F⟩ :=
      collapsePoset_oca_good_dense M hXM hXSub heXM heXInj hBM hBSymm hNot hrP
    have hr'W : r' ∈ W := ZFSet.mem_sep.mpr ⟨hr'P, ZFSet.pair (ZFSet.pair τP τLe) τOne,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, h3⟩,
      τP, h1, τLe, h2, τOne, h3, rfl, hr'F⟩
    obtain ⟨a, haA, w, hwP, hwr', hwa⟩ := hAMaxW r' hr'W
    exact ⟨a, haA, w, hwP, hwr'.trans hr'r, hwa⟩
  -- Well-order `Pool` to pick a canonical `(τP, τLe, τOne)` for each `a ∈ A`.
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hPoolM
  let Pick (a t : ZFSet.{u}) : Prop :=
    ∃ ξ ∈ γ, ZFSet.pair ξ t ∈ e ∧ Good a t ∧
      ∀ η ∈ ξ, ∀ t' ∈ Pool, ZFSet.pair η t' ∈ e → ¬ Good a t'
  have hPickDef : Definable2 M.carrier Pick :=
    (DefinablePred.bex_const hTrans hγM
      ((Delta0Pred.pair_mem_const hTrans hNe heM 0 2).toDefinable.and
        ((hGoodDef.reindex (fun | 0 => 1 | 1 => 2 | n => n)).and
          (DefinablePred.ball hTrans 0 (DefinablePred.ball_const hTrans hPoolM
            ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).toDefinable.imp
              (hGoodDef.reindex (fun | 0 => 3 | 1 => 0 | n => n)).not)))))).of_iff fun _ _ => by
      simp only [Pick, Function.comp_apply, envCons_zero, envCons_succ]
  -- Form `fT : A → Pool` picking the canonical triple for each `a ∈ A`, then project to 3 maps!
  let fT := ZFSet.sep (fun pr => ∃ a ∈ A, ∃ t ∈ Pool, pr = ZFSet.pair a t ∧ Pick a t)
    (ZFSet.prod A Pool)
  have hfTM : fT ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hAM (DefinablePred.bex_const hTrans hPoolM
      ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
        (hPickDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem hAM hPoolM)
  have hPickTriple : ∀ a ∈ A, ∃! t, t ∈ Pool ∧ Pick a t := fun a haA => by
    obtain ⟨_, t₁, ht₁P, hG₁⟩ := ZFSet.mem_sep.mp (hASubW haA)
    obtain ⟨ξ₁, hξ₁γ, hξ₁t₁⟩ := heSurj t₁ ht₁P
    let T : Set Ordinal.{u} :=
      { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ t ∈ Pool, ZFSet.pair ξ t ∈ e ∧ Good a t }
    obtain ⟨ξ₀, hξ₀γ, hξ₀rk, t₀, ht₀P, hξ₀t₀, hG₀⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) T
        ⟨ξ₁.rank, ξ₁, hξ₁γ, rfl, t₁, ht₁P, hξ₁t₁, hG₁⟩
    have hMin₀ : ∀ η ∈ ξ₀, ∀ t' ∈ Pool, ZFSet.pair η t' ∈ e → ¬ Good a t' :=
      fun η hη t' ht' hηt' hGt' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) T
          ⟨η, hγOrd.isTransitive _ hξ₀γ hη, rfl, t', ht', hηt', hGt'⟩
          (hξ₀rk ▸ ZFSet.rank_lt_of_mem hη)
    refine ⟨t₀, ⟨ht₀P, ξ₀, hξ₀γ, hξ₀t₀, hG₀, hMin₀⟩,
      fun t' ⟨ht'P, ξ', hξ'γ, hξ't', hGt', hMin'⟩ => ?_⟩
    have hξEq : ξ' = ξ₀ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξ₀γ) with
        hlt | heq | hgt
      · exact (hMin₀ ξ' hlt t' ht'P hξ't' hGt').elim
      · exact heq
      · exact (hMin' ξ₀ hgt t₀ ht₀P hξ₀t₀ hG₀).elim
    exact (isFunction_of_isFunc heFunc).2 ξ₀ t' t₀ (hξEq ▸ hξ't') hξ₀t₀
  have hfTFunc : ZFSet.IsFunc A Pool fT := by
    refine ⟨ZFSet.sep_subset, fun a haA => ?_⟩
    obtain ⟨t₀, ⟨ht₀P, hP₀⟩, hUniq⟩ := hPickTriple a haA
    refine ⟨t₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, ht₀P⟩, a, haA, t₀, ht₀P, rfl,
      hP₀⟩, fun t' ht' => ?_⟩
    obtain ⟨_, _, _, _, ht'P, hEq, hP'⟩ := ZFSet.mem_sep.mp ht'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact hUniq t' ⟨ht'P, hP'⟩
  refine ⟨A, fT, hAM, hAAnti, hADense, hfTM, hfTFunc, fun a haA => ?_⟩
  obtain ⟨t, hat, _⟩ := hfTFunc.2 a haA
  obtain ⟨_, _, _, _, _, hEq, _, _, _, ⟨τP, h1, τLe, h2, τOne, h3, rfl, hF⟩, _⟩ :=
    ZFSet.mem_sep.mp hat
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  exact ⟨τP, h1, τLe, h2, τOne, h3, hat, hF⟩

/-- Helper 2: project a function `fT : A → (D₁ × D₂) × D₃` into its 3 coordinate maps in `M`. -/
private theorem project_triple_func {M : Set ZFSet.{u}} [TransitiveModel M]
    {A D₁ D₂ D₃ fT : ZFSet.{u}} (hAM : A ∈ M) (h1M : D₁ ∈ M) (h2M : D₂ ∈ M) (h3M : D₃ ∈ M)
    (hfTM : fT ∈ M) (hfTFunc : ZFSet.IsFunc A (ZFSet.prod (ZFSet.prod D₁ D₂) D₃) fT) :
    ∃ f₁ f₂ f₃ : ZFSet.{u}, f₁ ∈ M ∧ f₂ ∈ M ∧ f₃ ∈ M ∧
      ZFSet.IsFunc A D₁ f₁ ∧ ZFSet.IsFunc A D₂ f₂ ∧ ZFSet.IsFunc A D₃ f₃ ∧
      ∀ a ∈ A, ZFSet.pair a
        (ZFSet.pair (ZFSet.pair (apply f₁ a) (apply f₂ a)) (apply f₃ a)) ∈ fT := by
  let Pool := ZFSet.prod (ZFSet.prod D₁ D₂) D₃
  have hPoolM : Pool ∈ M := TransitiveModel.prod_mem (TransitiveModel.prod_mem h1M h2M) h3M
  let fP := ZFSet.sep (fun pr => ∃ a ∈ A, ∃ τP ∈ D₁, pr = ZFSet.pair a τP ∧
      ∃ τLe ∈ D₂, ∃ τOne ∈ D₃, ∃ w ∈ ZFSet.prod D₁ D₂, ∃ t ∈ Pool,
        w = ZFSet.pair τP τLe ∧ t = ZFSet.pair w τOne ∧ ZFSet.pair a t ∈ fT) (ZFSet.prod A D₁)
  let fLe := ZFSet.sep (fun pr => ∃ a ∈ A, ∃ τLe ∈ D₂, pr = ZFSet.pair a τLe ∧
      ∃ τP ∈ D₁, ∃ τOne ∈ D₃, ∃ w ∈ ZFSet.prod D₁ D₂, ∃ t ∈ Pool,
        w = ZFSet.pair τP τLe ∧ t = ZFSet.pair w τOne ∧ ZFSet.pair a t ∈ fT) (ZFSet.prod A D₂)
  let fOne := ZFSet.sep (fun pr => ∃ a ∈ A, ∃ τOne ∈ D₃, pr = ZFSet.pair a τOne ∧
      ∃ τP ∈ D₁, ∃ τLe ∈ D₂, ∃ w ∈ ZFSet.prod D₁ D₂, ∃ t ∈ Pool,
        w = ZFSet.pair τP τLe ∧ t = ZFSet.pair w τOne ∧ ZFSet.pair a t ∈ fT) (ZFSet.prod A D₃)
  have hProjMem : ∀ {E₁ E₂ E₃ : ZFSet.{u}} (h1 : E₁ ∈ M) (h2 : E₂ ∈ M) (h3 : E₃ ∈ M)
      (iP iLe iOne : ℕ),
      ZFSet.sep (fun pr => ∃ a ∈ A, ∃ x ∈ E₁, pr = ZFSet.pair a x ∧
        ∃ y ∈ E₂, ∃ z ∈ E₃, ∃ w ∈ ZFSet.prod D₁ D₂, ∃ t ∈ Pool,
          w = ZFSet.pair (match iP with | 0 => x | 1 => y | _ => z)
            (match iLe with | 0 => x | 1 => y | _ => z) ∧
          t = ZFSet.pair w (match iOne with | 0 => x | 1 => y | _ => z) ∧
          ZFSet.pair a t ∈ fT) (ZFSet.prod A E₁) ∈ M := by
    intro E₁ E₂ E₃ h1 h2 h3 iP iLe iOne
    let idx : ℕ → ℕ := fun | 0 => 4 | 1 => 3 | _ => 2
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a ∈ ρ 1, ∃ x ∈ ρ 2, ρ 0 = ZFSet.pair a x ∧
          ∃ y ∈ ρ 3, ∃ z ∈ ρ 4, ∃ w ∈ ρ 5, ∃ t ∈ ρ 6,
            w = ZFSet.pair (match iP with | 0 => x | 1 => y | _ => z)
              (match iLe with | 0 => x | 1 => y | _ => z) ∧
            t = ZFSet.pair w (match iOne with | 0 => x | 1 => y | _ => z) ∧
            ZFSet.pair a t ∈ ρ 7) := by
      refine (PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 (PureDelta0.bex 9 (PureDelta0.bex 11
          ((PureDelta0.isPair (idx iP) (idx iLe) 1).and
            ((PureDelta0.isPair 1 (idx iOne) 0).and (PureDelta0.pair_mem 5 0 13)))))))))).of_iff
        fun ρ => ?_
      simp only [envCons_zero, envCons_succ, idx]
      refine exists_congr fun a => and_congr_right fun _ =>
        exists_congr fun x => and_congr_right fun _ => and_congr_right fun _ =>
        exists_congr fun y => and_congr_right fun _ =>
        exists_congr fun z => and_congr_right fun _ =>
        exists_congr fun w => and_congr_right fun _ =>
        exists_congr fun t => and_congr_right fun _ => ?_
      rcases iP with _ | _ | _ <;> rcases iLe with _ | _ | _ <;> rcases iOne with _ | _ | _ <;> rfl
    have hD := hRaw.toDefinable1 (M := M)
      [A, E₁, E₂, E₃, ZFSet.prod D₁ D₂, Pool, fT] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hAM
        · exact h1
        · exact h2
        · exact h3
        · exact TransitiveModel.prod_mem h1M h2M
        · exact hPoolM
        · exact hfTM)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hAM h1)
  have hfPM : fP ∈ M := hProjMem h1M h2M h3M 0 1 2
  have hfLeM : fLe ∈ M := hProjMem h2M h1M h3M 1 0 2
  have hfOneM : fOne ∈ M := hProjMem h3M h1M h2M 1 2 0
  have hAt : ∀ a ∈ A, ∃ τP ∈ D₁, ∃ τLe ∈ D₂, ∃ τOne ∈ D₃,
      ZFSet.pair a (ZFSet.pair (ZFSet.pair τP τLe) τOne) ∈ fT := fun a haA => by
    obtain ⟨t, hat, _⟩ := hfTFunc.2 a haA
    obtain ⟨w, hw, τOne, h3, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hfTFunc.1 hat)).2
    obtain ⟨τP, h1, τLe, h2, rfl⟩ := ZFSet.mem_prod.mp hw
    exact ⟨τP, h1, τLe, h2, τOne, h3, hat⟩
  have hfPF : ZFSet.IsFunc A D₁ fP := ⟨ZFSet.sep_subset, fun a haA => by
    obtain ⟨τP, h1, τLe, h2, τOne, h3, hat⟩ := hAt a haA
    refine ⟨τP, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, h1⟩, a, haA, τP, h1, rfl,
      τLe, h2, τOne, h3, ZFSet.pair τP τLe, ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩,
      ZFSet.pair (ZFSet.pair τP τLe) τOne,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, h3⟩, rfl, rfl, hat⟩,
      fun τP' h' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, _, _, _, _, _, _, _, _, rfl, rfl, hat'⟩ := ZFSet.mem_sep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hTEq := (isFunction_of_isFunc hfTFunc).2 a _ _ hat' hat
    exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hTEq).1).1⟩
  have hfLeF : ZFSet.IsFunc A D₂ fLe := ⟨ZFSet.sep_subset, fun a haA => by
    obtain ⟨τP, h1, τLe, h2, τOne, h3, hat⟩ := hAt a haA
    refine ⟨τLe, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, h2⟩, a, haA, τLe, h2, rfl,
      τP, h1, τOne, h3, ZFSet.pair τP τLe, ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩,
      ZFSet.pair (ZFSet.pair τP τLe) τOne,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, h3⟩, rfl, rfl, hat⟩,
      fun τLe' h' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, _, _, _, _, _, _, _, _, rfl, rfl, hat'⟩ := ZFSet.mem_sep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hTEq := (isFunction_of_isFunc hfTFunc).2 a _ _ hat' hat
    exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hTEq).1).2⟩
  have hfOneF : ZFSet.IsFunc A D₃ fOne := ⟨ZFSet.sep_subset, fun a haA => by
    obtain ⟨τP, h1, τLe, h2, τOne, h3, hat⟩ := hAt a haA
    refine ⟨τOne, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, h3⟩, a, haA, τOne, h3, rfl,
      τP, h1, τLe, h2, ZFSet.pair τP τLe, ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩,
      ZFSet.pair (ZFSet.pair τP τLe) τOne,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, h3⟩, rfl, rfl, hat⟩,
      fun τOne' h' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, _, _, _, _, _, _, _, _, rfl, rfl, hat'⟩ := ZFSet.mem_sep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hTEq := (isFunction_of_isFunc hfTFunc).2 a _ _ hat' hat
    exact (ZFSet.pair_inj.mp hTEq).2⟩
  refine ⟨fP, fLe, fOne, hfPM, hfLeM, hfOneM, hfPF, hfLeF, hfOneF, fun a haA => ?_⟩
  obtain ⟨τP, h1, τLe, h2, τOne, h3, hat⟩ := hAt a haA
  have hP1 : apply fP a = τP := apply_eq_of_mem (isFunction_of_isFunc hfPF)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, h1⟩, a, haA, τP, h1, rfl,
      τLe, h2, τOne, h3, ZFSet.pair τP τLe, ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩,
      ZFSet.pair (ZFSet.pair τP τLe) τOne,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, h3⟩, rfl, rfl, hat⟩)
  have hP2 : apply fLe a = τLe := apply_eq_of_mem (isFunction_of_isFunc hfLeF)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, h2⟩, a, haA, τLe, h2, rfl,
      τP, h1, τOne, h3, ZFSet.pair τP τLe, ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩,
      ZFSet.pair (ZFSet.pair τP τLe) τOne,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, h3⟩, rfl, rfl, hat⟩)
  have hP3 : apply fOne a = τOne := apply_eq_of_mem (isFunction_of_isFunc hfOneF)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, h3⟩, a, haA, τOne, h3, rfl,
      τP, h1, τLe, h2, ZFSet.pair τP τLe, ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩,
      ZFSet.pair (ZFSet.pair τP τLe) τOne,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, h3⟩, rfl, rfl, hat⟩)
  rwa [hP1, hP2, hP3]

/-- Construct the `ForcedPosetData` over `collapsePoset M.carrier` for Todorčević's ccc OCA poset,
guaranteed to evaluate in every generic extension `M[G]` to a proper poset of finite
`K₀`-homogeneous subsets of `X` ordered by `⊇` with dense sets avoiding initial segments of `eX`. -/
private theorem collapsePoset_oca_forcedPosetData (M : CTM.{u})
    {X eX B : ZFSet.{u}} (hXM : X ∈ M.carrier)
    (hXSub : X ⊆ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} ZFSet.omega.{u})
    (heXM : eX ∈ M.carrier) (heXInj : IsInjection X (aleph1In M.carrier) eX)
    (hBM : B ∈ M.carrier) (hBSymm : OCABasisSymm B)
    (hNot : ¬ OCASigmaK1HomIn M.carrier X B) :
    ∃ Q : ForcedPosetData M (collapsePoset M.carrier),
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (collapsePoset M.carrier) G),
        IsProperIn (M.extend (collapsePoset M.carrier) hG).carrier (Q.eval hG) ∧
        (Q.eval hG).P ⊆ ocaFinSubsetsIn M.carrier X ∧
        (∀ q ∈ (Q.eval hG).P, ∀ x ∈ q, ∀ y ∈ q, x ≠ y → OCAOpenPair B x y) ∧
        (∀ q₁ ∈ (Q.eval hG).P, ∀ q₂ ∈ (Q.eval hG).P, (Q.eval hG).Le q₁ q₂ ↔ q₂ ⊆ q₁) ∧
        (∀ γ ∈ aleph1In M.carrier, ∀ p ∈ (Q.eval hG).P,
          ∃ q ∈ (Q.eval hG).P, (Q.eval hG).Le q p ∧
            ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ eX) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  let P := collapsePoset M.carrier
  let S := ocaFinSubsetsIn M.carrier X
  have hSM : S ∈ M.carrier := ocaFinSubsetsIn_mem hXM
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hFM : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem TransitiveModel.omega_mem
  let PoolP := subCheckPool P S
  let PoolLe := subCheckPool P (ZFSet.prod S S)
  let PoolOne := dom (check P.one S)
  have hPoolPM : PoolP ∈ M.carrier := subCheckPool_mem P hSM
  have hPoolLeM : PoolLe ∈ M.carrier := subCheckPool_mem P (TransitiveModel.prod_mem hSM hSM)
  have hPoolOneM : PoolOne ∈ M.carrier := dom_mem (check_mem P.one_mem hSM)
  let cS := check P.one S
  let cB := check P.one B
  let ceX := check P.one eX
  let c1 := check P.one (aleph1In M.carrier)
  let cF := check P.one (finSeqs ZFSet.omega.{u})
  have hcSM : cS ∈ M.carrier := check_mem P.one_mem hSM
  have hcBM : cB ∈ M.carrier := check_mem P.one_mem hBM
  have hceXM : ceX ∈ M.carrier := check_mem P.one_mem heXM
  have hc1M : c1 ∈ M.carrier := check_mem P.one_mem h1M
  have hcFM : cF ∈ M.carrier := check_mem P.one_mem hFM
  obtain ⟨A, fT, hAM, hAAnti, hADense, hfTM, hfTFunc, hFTAt⟩ :=
    collapsePoset_oca_antichain_choice M hXM hXSub heXM heXInj hBM hBSymm hNot
  obtain ⟨fP, fLe, fOne, hfPM, hfLeM, hfOneM, hfPF, hfLeF, hfOneF, hProj⟩ :=
    project_triple_func hAM hPoolPM hPoolLeM hPoolOneM hfTM hfTFunc
  have hForceA : ∀ a ∈ A, Forces P ZFFormula.ocaGoodPosetF a
      (envCons (apply fP a) (envCons (apply fLe a) (envCons (apply fOne a)
        (envCons cS (envCons cB (envCons ceX (envCons c1 (envCons cF (fun _ => ∅))))))))) := by
    intro a haA
    obtain ⟨τP, _, τLe, _, τOne, _, hat, hF⟩ := hFTAt a haA
    have hEq := (isFunction_of_isFunc hfTFunc).2 a _ _ (hProj a haA) hat
    obtain ⟨h12, h3⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h12
    rwa [h1, h2, h3]
  have hRanPNames : ∀ τ ∈ ran fP, IsName P.P τ := fun τ hτ => by
    obtain ⟨a, haτ⟩ := mem_ran.mp hτ
    exact isName_of_mem_subCheckPool P hSM (ZFSet.pair_mem_prod.mp (hfPF.1 haτ)).2
  have hRanLeNames : ∀ τ ∈ ran fLe, IsName P.P τ := fun τ hτ => by
    obtain ⟨a, haτ⟩ := mem_ran.mp hτ
    exact isName_of_mem_subCheckPool P (TransitiveModel.prod_mem hSM hSM)
      (ZFSet.pair_mem_prod.mp (hfLeF.1 haτ)).2
  have hRanOneNames : ∀ τ ∈ ran fOne, IsName P.P τ := fun τ hτ => by
    obtain ⟨a, haτ⟩ := mem_ran.mp hτ
    obtain ⟨q, _, rfl⟩ := mem_dom_check_iff.mp (ZFSet.pair_mem_prod.mp (hfOneF.1 haτ)).2
    exact isName_check P.one_mem_P q
  let QP := mixOverAntichain P A fP
  let QLe := mixOverAntichain P A fLe
  let QOne := mixOverAntichain P A fOne
  have hQPM : QP ∈ M.carrier := mixOverAntichain_mem P hAM hfPM
  have hQLeM : QLe ∈ M.carrier := mixOverAntichain_mem P hAM hfLeM
  have hQOneM : QOne ∈ M.carrier := mixOverAntichain_mem P hAM hfOneM
  have hQPN : IsName P.P QP := isName_mixOverAntichain P hRanPNames
  have hQLeN : IsName P.P QLe := isName_mixOverAntichain P hRanLeNames
  have hQOneN : IsName P.P QOne := isName_mixOverAntichain P hRanOneNames
  -- In every generic extension `M[G]`, `G` meets `A` and `(val G QP, val G QLe, val G QOne)`
  -- satisfies `ocaGoodPosetF`!
  have hEvalGood : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      let MG := (M.extend P hG).carrier
      haveI : TransitiveModel MG := (M.extend P hG).model
      (∃ hRaw : IsRawForcingPoset (val G QP) (val G QLe) (val G QOne),
        IsProperIn MG (mkForcingPosetOfRaw ⟨QP, hQPM, hQPN, rfl⟩ ⟨QLe, hQLeM, hQLeN, rfl⟩
          ⟨QOne, hQOneM, hQOneN, rfl⟩ hRaw)) ∧
      val G QP ⊆ S ∧
      (∀ q ∈ val G QP, ∀ x ∈ q, ∀ y ∈ q, x ≠ y → OCAOpenPair B x y) ∧
      (∀ q₁ ∈ val G QP, ∀ q₂ ∈ val G QP, ZFSet.pair q₁ q₂ ∈ val G QLe ↔ q₂ ⊆ q₁) ∧
      (∀ γ ∈ aleph1In M.carrier, ∀ p ∈ val G QP,
        ∃ q ∈ val G QP, ZFSet.pair q p ∈ val G QLe ∧
          ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ eX) := by
    intro G hG
    let MG := (M.extend P hG).carrier
    have : TransitiveModel MG := (M.extend P hG).model
    have hSubM := subset_genericExtension P hG.one_mem
    -- Dense set of conditions below some `a ∈ A`!
    let DA := ZFSet.sep (fun p => ∃ a ∈ A, P.Le p a) P.P
    have hDAM : DA ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((Delta0Pred.bex_const hTrans hAM (P.delta0_le 1 0)).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) P.P_mem
    have hDADense : P.IsDense DA := fun p hp => by
      obtain ⟨a, haA, w, hwP, hwp, hwa⟩ := hADense p hp
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, a, haA, hwa⟩, hwp⟩
    obtain ⟨p, hpG, hpDA⟩ := hG.meets_dense DA hDAM hDADense
    obtain ⟨_, a, haA, hpa⟩ := ZFSet.mem_sep.mp hpDA
    have haG : a ∈ G := hG.upward hpG (hAAnti.1 haA) hpa
    have hVP : val G QP = val G (apply fP a) := val_mixOverAntichain P hG hAAnti
      (isFunction_of_isFunc hfPF) haA ((dom_eq_of_isFunc hfPF).symm ▸ haA) haG
    have hVLe : val G QLe = val G (apply fLe a) := val_mixOverAntichain P hG hAAnti
      (isFunction_of_isFunc hfLeF) haA ((dom_eq_of_isFunc hfLeF).symm ▸ haA) haG
    have hVOne : val G QOne = val G (apply fOne a) := val_mixOverAntichain P hG hAAnti
      (isFunction_of_isFunc hfOneF) haA ((dom_eq_of_isFunc hfOneF).symm ▸ haA) haG
    let ρA := envCons (apply fP a) (envCons (apply fLe a) (envCons (apply fOne a)
      (envCons cS (envCons cB (envCons ceX (envCons c1 (envCons cF (fun _ => ∅))))))))
    have hρAM : ∀ i, ρA i ∈ M.carrier := fun
      | 0 => hTrans hPoolPM (apply_mem_codomain hfPF haA)
      | 1 => hTrans hPoolLeM (apply_mem_codomain hfLeF haA)
      | 2 => hTrans hPoolOneM (apply_mem_codomain hfOneF haA)
      | 3 => hcSM | 4 => hcBM | 5 => hceXM | 6 => hc1M | 7 => hcFM
      | _ + 8 => TransitiveModel.empty_mem M.carrier
    have hρAN : ∀ i, IsName P.P (ρA i) := fun
      | 0 => isName_of_mem_subCheckPool P hSM (apply_mem_codomain hfPF haA)
      | 1 => isName_of_mem_subCheckPool P (TransitiveModel.prod_mem hSM hSM)
          (apply_mem_codomain hfLeF haA)
      | 2 => by
          dsimp only [ρA, envCons]
          obtain ⟨q, _, hEq⟩ := mem_dom_check_iff.mp (apply_mem_codomain hfOneF haA)
          exact hEq ▸ isName_check P.one_mem_P q
      | 3 => isName_check P.one_mem_P S | 4 => isName_check P.one_mem_P B
      | 5 => isName_check P.one_mem_P eX | 6 => isName_check P.one_mem_P (aleph1In M.carrier)
      | 7 => isName_check P.one_mem_P (finSeqs ZFSet.omega.{u}) | _ + 8 => isName_empty P.P
    have hReal : Realize MG ZFFormula.ocaGoodPosetF (val G ∘ ρA) :=
      (truth_lemma hG ZFFormula.ocaGoodPosetF hρAM hρAN).mpr ⟨a, haG, hForceA a haA⟩
    have hEnvEq : (val G ∘ ρA) =
        envCons (val G QP) (envCons (val G QLe) (envCons (val G QOne)
          (envCons S (envCons B (envCons eX (envCons (aleph1In M.carrier)
            (envCons (finSeqs ZFSet.omega.{u}) (fun _ => ∅)))))))) := by
      funext i; rcases i with _ | _ | _ | _ | _ | _ | _ | _ | i
      · exact hVP.symm
      · exact hVLe.symm
      · exact hVOne.symm
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact val_empty G
    have hVPM : val G QP ∈ MG := ⟨QP, hQPM, hQPN, rfl⟩
    have hVLeM : val G QLe ∈ MG := ⟨QLe, hQLeM, hQLeN, rfl⟩
    have hVOneM : val G QOne ∈ MG := ⟨QOne, hQOneM, hQOneN, rfl⟩
    rw [hEnvEq, realize_ocaGoodPosetF hVPM hVLeM hVOneM (hSubM hBM)
      (hSubM heXM) (hSubM h1M)] at hReal
    exact hReal
  let QData : ForcedPosetData M P := {
    B := insert QOne (niceNamePool M.carrier P.P QP)
    qP := QP
    qLe := QLe
    qOne := QOne
    B_mem := TransitiveModel.insert_mem hQOneM (niceNamePool_mem P.P_mem hQPM)
    Q_P_mem := hQPM
    Q_le_mem := hQLeM
    Q_one_mem := hQOneM
    B_names := fun τ hτ => (ZFSet.mem_insert_iff.mp hτ).elim (fun h => h ▸ hQOneN)
      (fun h => ((mem_niceNamePool P.P_mem hQPM).mp h).2.2)
    Q_P_name := hQPN
    Q_le_name := hQLeN
    Q_one_name := hQOneN
    Q_one_mem_B := ZFSet.mem_insert_iff.mpr (Or.inl rfl)
    evalPoset := fun {G} hG => by
      let MG := (M.extend P hG).carrier
      have : TransitiveModel MG := (M.extend P hG).model
      have hVPM : val G QP ∈ MG := ⟨QP, hQPM, hQPN, rfl⟩
      have hVLeM : val G QLe ∈ MG := ⟨QLe, hQLeM, hQLeN, rfl⟩
      have hVOneM : val G QOne ∈ MG := ⟨QOne, hQOneM, hQOneN, rfl⟩
      obtain ⟨⟨hRaw, _⟩, _⟩ := hEvalGood G hG
      exact ⟨mkForcingPosetOfRaw hVPM hVLeM hVOneM hRaw, rfl, rfl, rfl⟩
    B_full := fun r hrP σ hσM hσN hrMem => by
      obtain ⟨τ, hτPool, hEq⟩ := niceNamePool_full M P hQPM hQPN r hrP σ hσM hσN hrMem
      exact ⟨τ, ZFSet.mem_insert_iff.mpr (Or.inr hτPool), hEq⟩
  }
  refine ⟨QData, fun G hG => ?_⟩
  let MG := (M.extend P hG).carrier
  have : TransitiveModel MG := (M.extend P hG).model
  have hVPM : val G QP ∈ MG := ⟨QP, hQPM, hQPN, rfl⟩
  have hVLeM : val G QLe ∈ MG := ⟨QLe, hQLeM, hQLeN, rfl⟩
  have hVOneM : val G QOne ∈ MG := ⟨QOne, hQOneM, hQOneN, rfl⟩
  obtain ⟨⟨hRaw, hProp⟩, hSubS, hOpen, hLe, hDense⟩ := hEvalGood G hG
  have hQEq : QData.eval hG = mkForcingPosetOfRaw hVPM hVLeM hVOneM hRaw := by
    have h1 := QData.eval_P hG
    have h2 := QData.eval_le hG
    have h3 := QData.eval_one hG
    cases hQ : QData.eval hG
    simp only [hQ] at h1 h2 h3
    congr
  rw [hQEq]
  exact ⟨hProp, hSubS, hOpen, hLe, hDense⟩

/-- Helper: build the `ℵ₁`-sized family `𝒟 = { E γ | γ ∈ ω₁ }` of dense subsets of
`twoStepPoset M P Q` for `pfaIn_implies_ocaAleph1In`. -/
private theorem oca_twoStep_dense_family (M : CTM.{u})
    {X eX : ZFSet.{u}} (hXM : X ∈ M.carrier) (heXM : eX ∈ M.carrier)
    (Q : ForcedPosetData M (collapsePoset M.carrier))
    (hQDense : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (collapsePoset M.carrier) G),
      (Q.eval hG).P ⊆ ocaFinSubsetsIn M.carrier X ∧
      ∀ γ ∈ aleph1In M.carrier, ∀ p ∈ (Q.eval hG).P,
        ∃ q ∈ (Q.eval hG).P, (Q.eval hG).Le q p ∧ ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ eX) :
    ∃ 𝒟 ∈ M.carrier, HasInjectionIn M.carrier 𝒟 (aleph1In M.carrier) ∧
      (∀ γ ∈ aleph1In M.carrier,
        ZFSet.sep (fun pr => ∃ p ∈ (collapsePoset M.carrier).P, ∃ τ ∈ Q.B, pr = ZFSet.pair p τ ∧
          ∃ x ∈ X, ForcesMem (collapsePoset M.carrier) p
            (check (collapsePoset M.carrier).one x) τ ∧
          ∀ β ∈ γ, ZFSet.pair x β ∉ eX) (twoStepPoset M (collapsePoset M.carrier) Q).P ∈ 𝒟) ∧
      (∀ D ∈ 𝒟, (twoStepPoset M (collapsePoset M.carrier) Q).IsDense D) ∧
      Definable3 M.carrier (fun p τ x =>
        x ∈ X ∧ ForcesMem (collapsePoset M.carrier) p
          (check (collapsePoset M.carrier).one x) τ) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  let P := collapsePoset M.carrier
  let S := ocaFinSubsetsIn M.carrier X
  have hSM : S ∈ M.carrier := ocaFinSubsetsIn_mem hXM
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  let R := twoStepPoset M P Q
  have hFMemCheckDef : Definable3 M.carrier
      (fun p τ x => x ∈ X ∧ ForcesMem P p (check P.one x) τ) := by
    have hFM3 : Definable3 M.carrier (fun p c τ => ForcesMem P p c τ) := by
      let params : ℕ → ZFSet.{u} := fun | 0 => P.P | _ => P.le
      refine ⟨ZFFormula.forcesMemF 1 3 0 2 4, params, fun i => by
          cases i <;> [exact P.P_mem; exact P.le_mem], fun ρ hρ => ?_⟩
      exact (realize_forcesMemF (ρ := interleave ρ params) (iP := 1) (iLe := 3) (ip := 0)
        (iσ := 2) (iτ := 4) P
        (by change interleave ρ params (2 * 0 + 1) = _; rw [interleave_odd]; rfl)
        (by change interleave ρ params (2 * 1 + 1) = _; rw [interleave_odd]; rfl)
        (by change interleave ρ params (2 * 1) ∈ _; rw [interleave_even]; exact hρ 1)
        (by change interleave ρ params (2 * 2) ∈ _; rw [interleave_even]; exact hρ 2)).symm
    refine ((Delta0Pred.mem_const hXM 2).toDefinable.and
      (DefinablePred.bex_const hTrans (dom_mem (check_mem P.one_mem hXM))
        (((definable2_check P.one_mem).reindex (fun | 0 => 3 | 1 => 0 | n => n)).and
          (hFM3.reindex (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n))))).of_iff fun ρ _ => ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine and_congr_right fun hxX => ?_
    exact ⟨fun ⟨_, _, hEq, hF⟩ => hEq ▸ hF,
      fun hF => ⟨check P.one (ρ 2), mem_dom_check_iff.mpr ⟨ρ 2, hxX, rfl⟩, rfl, hF⟩⟩
  let E (γ : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun pr => ∃ p ∈ P.P, ∃ τ ∈ Q.B, pr = ZFSet.pair p τ ∧
        ∃ x ∈ X, ForcesMem P p (check P.one x) τ ∧ ∀ β ∈ γ, ZFSet.pair x β ∉ eX) R.P
  have hEDef : Definable2 M.carrier (fun γ pr =>
      ∃ p ∈ P.P, ∃ τ ∈ Q.B, pr = ZFSet.pair p τ ∧
        ∃ x ∈ X, (x ∈ X ∧ ForcesMem P p (check P.one x) τ) ∧
          ∀ β ∈ γ, ZFSet.pair x β ∉ eX) :=
    (DefinablePred.bex_const hTrans P.P_mem (DefinablePred.bex_const hTrans Q.B_mem
      ((Delta0Pred.isPair hTrans hNe 1 0 3).toDefinable.and
        (DefinablePred.bex_const hTrans hXM
          ((hFMemCheckDef.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)).and
            (Delta0Pred.ball hTrans 3
              (Delta0Pred.pair_mem_const hTrans hNe heXM 1 0).not).toDefinable))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hEMem : ∀ γ ∈ aleph1In M.carrier, E γ ∈ M.carrier := fun γ hγ => by
    have hD : Definable1 M.carrier (fun pr => ∃ p ∈ P.P, ∃ τ ∈ Q.B, pr = ZFSet.pair p τ ∧
        ∃ x ∈ X, ForcesMem P p (check P.one x) τ ∧ ∀ β ∈ γ, ZFSet.pair x β ∉ eX) :=
      (hEDef.spec (hTrans h1M hγ)).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
        refine exists_congr fun p => and_congr_right fun _ =>
          exists_congr fun τ => and_congr_right fun _ => and_congr_right fun _ =>
          exists_congr fun x => and_congr_right fun hx => ?_
        exact ⟨fun ⟨⟨_, hF⟩, hB⟩ => ⟨hF, hB⟩, fun ⟨hF, hB⟩ => ⟨⟨hx, hF⟩, hB⟩⟩
    exact TransitiveModel.sep_mem_of_definable hD R.P_mem
  have hEqDef : Definable2 M.carrier (fun γ D => D = E γ) := by
    have h1 : Definable2 M.carrier (fun γ D =>
        ∀ pr ∈ D, pr ∈ R.P ∧ ∃ p ∈ P.P, ∃ τ ∈ Q.B, pr = ZFSet.pair p τ ∧
          ∃ x ∈ X, (x ∈ X ∧ ForcesMem P p (check P.one x) τ) ∧
            ∀ β ∈ γ, ZFSet.pair x β ∉ eX) :=
      (DefinablePred.ball hTrans 1 ((Delta0Pred.mem_const R.P_mem 0).toDefinable.and
        (hEDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have h2 : Definable2 M.carrier (fun γ D =>
        ∀ pr ∈ R.P, (∃ p ∈ P.P, ∃ τ ∈ Q.B, pr = ZFSet.pair p τ ∧
          ∃ x ∈ X, (x ∈ X ∧ ForcesMem P p (check P.one x) τ) ∧
            ∀ β ∈ γ, ZFSet.pair x β ∉ eX) → pr ∈ D) :=
      (DefinablePred.ball_const hTrans R.P_mem
        ((hEDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).imp
          (Delta0Pred.mem hNe 0 2).toDefinable)).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine (h1.and h2).of_iff fun ρ _ => ?_
    constructor
    · rintro ⟨hf, hb⟩; ext pr; rw [ZFSet.mem_sep]
      exact ⟨fun h => let ⟨hR, p, hp, τ, hτ, heq, x, hx, ⟨_, hF⟩, hB⟩ := hf pr h
        ⟨hR, p, hp, τ, hτ, heq, x, hx, hF, hB⟩,
        fun ⟨hR, p, hp, τ, hτ, heq, x, hx, hF, hB⟩ =>
          hb pr hR ⟨p, hp, τ, hτ, heq, x, hx, ⟨hx, hF⟩, hB⟩⟩
    · intro hEq; dsimp only at hEq; rw [hEq]
      refine ⟨fun pr h => let ⟨hR, p, hp, τ, hτ, heq, x, hx, hF, hB⟩ := ZFSet.mem_sep.mp h
        ⟨hR, p, hp, τ, hτ, heq, x, hx, ⟨hx, hF⟩, hB⟩,
        fun pr hR ⟨p, hp, τ, hτ, heq, x, hx, ⟨_, hF⟩, hB⟩ =>
          ZFSet.mem_sep.mpr ⟨hR, p, hp, τ, hτ, heq, x, hx, hF, hB⟩⟩
  let 𝒟 := ZFSet.sep (fun D => ∃ γ ∈ aleph1In M.carrier, D = E γ)
    (TransitiveModel.powersetIn M.carrier R.P)
  have h𝒟M : 𝒟 ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans h1M hEqDef).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]) (TransitiveModel.powersetIn_mem R.P_mem)
  have h𝒟Inj : HasInjectionIn M.carrier 𝒟 (aleph1In M.carrier) := by
    let g := ZFSet.sep (fun pr => ∃ γ ∈ aleph1In M.carrier, ∃ D ∈ 𝒟,
        pr = ZFSet.pair γ D ∧ D = E γ) (ZFSet.prod (aleph1In M.carrier) 𝒟)
    have hgM : g ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((DefinablePred.bex_const hTrans h1M (DefinablePred.bex_const hTrans h𝒟M
        ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
          (hEqDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ])
      (TransitiveModel.prod_mem h1M h𝒟M)
    refine hasInjectionIn_of_hasSurjectionIn h𝒟M h1M ⟨g, hgM, ⟨ZFSet.sep_subset, fun γ hγ => ?_⟩,
      fun D hD => ?_⟩
    · have hEIn : E γ ∈ 𝒟 := ZFSet.mem_sep.mpr
        ⟨(TransitiveModel.mem_powersetIn R.P_mem).mpr ⟨hEMem γ hγ, ZFSet.sep_subset⟩,
         γ, hγ, rfl⟩
      refine ⟨E γ, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hEIn⟩, γ, hγ, E γ, hEIn, rfl, rfl⟩, fun D' hD' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, hEq⟩ := ZFSet.mem_sep.mp hD'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hEq
    · obtain ⟨_, γ, hγ, rfl⟩ := ZFSet.mem_sep.mp hD
      exact ⟨γ, hγ, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hD⟩, γ, hγ, E γ, hD, rfl, rfl⟩⟩
  refine ⟨𝒟, h𝒟M, h𝒟Inj, fun γ hγ => ZFSet.mem_sep.mpr
    ⟨(TransitiveModel.mem_powersetIn R.P_mem).mpr ⟨hEMem γ hγ, ZFSet.sep_subset⟩, γ, hγ, rfl⟩,
    fun D hD => ?_, hFMemCheckDef⟩
  obtain ⟨_, γ, hγ, rfl⟩ := ZFSet.mem_sep.mp hD
  intro pr hpr
  obtain ⟨_, p, hpP, τ, hτB, rfl, hMem⟩ := ZFSet.mem_sep.mp (show pr ∈ twoStepP M P Q from hpr)
  obtain ⟨G, hG, hpG⟩ := exists_generic M P hpP
  have hτVal : val G τ ∈ (Q.eval hG).P := by
    rw [Q.eval_P hG]
    exact (truth_mem hG (hTrans Q.B_mem hτB) Q.Q_P_mem (Q.B_names τ hτB) Q.Q_P_name).mpr
      ⟨p, hpG, hMem⟩
  obtain ⟨hSubS, hDenseQ⟩ := hQDense G hG
  obtain ⟨q, hqP, hqLe, x, hxq, hxNo⟩ := hDenseQ γ hγ (val G τ) hτVal
  have hqS : q ∈ S := hSubS hqP
  have hqM : q ∈ M.carrier := hTrans hSM hqS
  have hxX : x ∈ X := ((mem_ocaFinSubsetsIn hXM).mp hqS).2.1 hxq
  have hxM : x ∈ M.carrier := hTrans hXM hxX
  have hqChkP : val G (check P.one q) ∈ val G Q.qP := by
    rwa [val_check hG.one_mem, ← Q.eval_P hG]
  have hqChkLe : val G (opairName P.one (check P.one q) τ) ∈ val G Q.qLe := by
    rw [val_opairName hG.one_mem, val_check hG.one_mem, ← Q.eval_le hG]; exact hqLe
  obtain ⟨p₁, hp₁G, hp₁F⟩ := (truth_mem hG (check_mem P.one_mem hqM) Q.Q_P_mem
    (isName_check P.one_mem_P q) Q.Q_P_name).mp hqChkP
  obtain ⟨p₂, hp₂G, hp₂F⟩ := (truth_mem hG
    (opairName_mem P.one_mem (check_mem P.one_mem hqM) (hTrans Q.B_mem hτB)) Q.Q_le_mem
    (isName_opairName P.one_mem_P (isName_check P.one_mem_P q) (Q.B_names τ hτB))
    Q.Q_le_name).mp hqChkLe
  obtain ⟨p12, hp12G, hp12_1, hp12_2⟩ := hG.directed hp₁G hp₂G
  obtain ⟨p', hp'G, hp'p, hp'12⟩ := hG.directed hpG hp12G
  have hp'P : p' ∈ P.P := hG.subset hp'G
  have hp'1 : ForcesMem P p' (check P.one q) Q.qP := hp₁F.mono (hp'12.trans hp12_1)
  have hp'2 : ForcesMem P p' (opairName P.one (check P.one q) τ) Q.qLe :=
    hp₂F.mono (hp'12.trans hp12_2)
  obtain ⟨τ', hτ'B, hτ'Eq⟩ := Q.B_full p' hp'P (check P.one q) (check_mem P.one_mem hqM)
    (isName_check P.one_mem_P q) hp'1
  have hτ'Mem : ForcesMem P p' τ' Q.qP :=
    (forcesMem_iff_forall_generic M P hp'P (hTrans Q.B_mem hτ'B) Q.Q_P_mem
      (Q.B_names τ' hτ'B) Q.Q_P_name).mpr fun G' hG' hp'G' => by
        rw [(truth_eq hG' (hTrans Q.B_mem hτ'B) (check_mem P.one_mem hqM)
          (Q.B_names τ' hτ'B) (isName_check P.one_mem_P q)).mpr ⟨p', hp'G', hτ'Eq⟩]
        exact (truth_mem hG' (check_mem P.one_mem hqM) Q.Q_P_mem
          (isName_check P.one_mem_P q) Q.Q_P_name).mpr ⟨p', hp'G', hp'1⟩
  have hτ'Le : ForcesMem P p' (opairName P.one τ' τ) Q.qLe :=
    (forcesMem_iff_forall_generic M P hp'P
      (opairName_mem P.one_mem (hTrans Q.B_mem hτ'B) (hTrans Q.B_mem hτB)) Q.Q_le_mem
      (isName_opairName P.one_mem_P (Q.B_names τ' hτ'B) (Q.B_names τ hτB))
      Q.Q_le_name).mpr fun G' hG' hp'G' => by
        rw [val_opairName hG'.one_mem,
          (truth_eq hG' (hTrans Q.B_mem hτ'B) (check_mem P.one_mem hqM)
            (Q.B_names τ' hτ'B) (isName_check P.one_mem_P q)).mpr ⟨p', hp'G', hτ'Eq⟩,
          ← val_opairName hG'.one_mem]
        exact (truth_mem hG'
          (opairName_mem P.one_mem (check_mem P.one_mem hqM) (hTrans Q.B_mem hτB))
          Q.Q_le_mem (isName_opairName P.one_mem_P (isName_check P.one_mem_P q)
            (Q.B_names τ hτB)) Q.Q_le_name).mpr ⟨p', hp'G', hp'2⟩
  have hxInτ' : ForcesMem P p' (check P.one x) τ' :=
    (forcesMem_iff_forall_generic M P hp'P (check_mem P.one_mem hxM) (hTrans Q.B_mem hτ'B)
      (isName_check P.one_mem_P x) (Q.B_names τ' hτ'B)).mpr fun G' hG' hp'G' => by
        rw [(truth_eq hG' (hTrans Q.B_mem hτ'B) (check_mem P.one_mem hqM)
          (Q.B_names τ' hτ'B) (isName_check P.one_mem_P q)).mpr ⟨p', hp'G', hτ'Eq⟩,
          val_check hG'.one_mem, val_check hG'.one_mem]
        exact hxq
  have hp'τ'R : ZFSet.pair p' τ' ∈ R.P := mem_twoStepP.mpr ⟨hp'P, hτ'B, hτ'Mem⟩
  exact ⟨ZFSet.pair p' τ', ZFSet.mem_sep.mpr ⟨hp'τ'R, p', hp'P, τ', hτ'B, rfl,
    x, hxX, hxInτ', hxNo⟩, twoStepPoset_le_iff.mpr ⟨hp'τ'R, hpr, hp'p, hτ'Le⟩⟩

/-- **`PFA` implies `OCA(ℵ₁)`** inside any countable transitive model `M` of ZFC!
Given `X ⊆ ω^ω` of size `≤ ℵ₁` and symmetric open basis `B` not `σ`-`K₁`-homogeneous on `X`,
the two-step proper iteration `collapsePoset M * Q_OCA` forces an uncountable `K₀`-homogeneous
subset of `X`, so applying `PFAIn M` to the `ℵ₁`-sized family of dense sets `E_γ` yields an
uncountable `K₀`-homogeneous subset `H_X ⊆ X` right inside `M`. -/
theorem pfaIn_implies_ocaAleph1In (M : CTM.{u}) (hPFA : PFAIn M.carrier) :
    OCAAleph1In M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  intro X hXM hXSub ⟨eX, heXM, heXInj⟩ B hBM _ hBSymm
  by_cases hSig : OCASigmaK1HomIn M.carrier X B
  · exact Or.inr hSig
  · left
    let P := collapsePoset M.carrier
    have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
    obtain ⟨Q, hQProps⟩ :=
      collapsePoset_oca_forcedPosetData M hXM hXSub heXM heXInj hBM hBSymm hSig
    let R := twoStepPoset M P Q
    have hRProp : IsProperIn M.carrier R :=
      twoStep_isProper M P Q (isProperIn_of_isSigmaClosed P collapsePoset_isSigmaClosed)
        fun G hG => (hQProps G hG).1
    obtain ⟨𝒟, h𝒟M, h𝒟Inj, hEIn𝒟, h𝒟Dense, hFMemCheckDef⟩ :=
      oca_twoStep_dense_family M hXM heXM Q fun G hG =>
        ⟨(hQProps G hG).2.1, (hQProps G hG).2.2.2.2⟩
    -- Apply `hPFA` to `R` and `𝒟`, then extract `H_X ⊆ X`!
    obtain ⟨H, hHM, hHSub, _, _, hHDir, hHMeets⟩ := hPFA R hRProp 𝒟 h𝒟M h𝒟Inj h𝒟Dense
    let HX := ZFSet.sep (fun x => ∃ pr ∈ H, ∃ p ∈ P.P, ∃ τ ∈ Q.B,
        pr = ZFSet.pair p τ ∧ x ∈ X ∧ ForcesMem P p (check P.one x) τ) X
    have hHXM : HX ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((DefinablePred.bex_const hTrans hHM (DefinablePred.bex_const hTrans P.P_mem
        (DefinablePred.bex_const hTrans Q.B_mem
          ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
            (hFMemCheckDef.reindex (fun | 0 => 1 | 1 => 0 | 2 => 3 | n => n)))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]; rfl) hXM
    refine ⟨HX, hHXM, ZFSet.sep_subset, ?_, ?_⟩
    · intro hHXCnt
      let img := ZFSet.sep (fun β => ∃ x ∈ HX, ZFSet.pair x β ∈ eX) (aleph1In M.carrier)
      have himgM : img ∈ M.carrier := TransitiveModel.sep_mem_of_definable
        ((Delta0Pred.bex_const hTrans hHXM
          (Delta0Pred.pair_mem_const hTrans hNe heXM 0 1)).toDefinable.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ]) h1M
      have himgCnt : IsCountableIn M.carrier img := by
        let gE := ZFSet.sep (fun pr => ∃ x ∈ HX, ∃ β ∈ img, pr = ZFSet.pair x β ∧ pr ∈ eX)
          (ZFSet.prod HX img)
        have hgEM : gE ∈ M.carrier := TransitiveModel.sep_mem_of_definable
          ((Delta0Pred.bex_const hTrans hHXM (Delta0Pred.bex_const hTrans himgM
            ((Delta0Pred.isPair hTrans hNe 1 0 2).and
              (Delta0Pred.mem_const heXM 2)))).toDefinable.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ]) (TransitiveModel.prod_mem hHXM himgM)
        have hSurj : HasSurjectionIn M.carrier HX img := by
          refine ⟨gE, hgEM, ⟨ZFSet.sep_subset, fun x hxHX => ?_⟩, fun β hβ => ?_⟩
          · obtain ⟨β, hxβ, hUniq⟩ := heXInj.1.2 x (ZFSet.sep_subset hxHX)
            have hβ1 := (ZFSet.pair_mem_prod.mp (heXInj.1.1 hxβ)).2
            have hβI : β ∈ img := ZFSet.mem_sep.mpr ⟨hβ1, x, hxHX, hxβ⟩
            exact ⟨β, ZFSet.mem_sep.mpr
              ⟨ZFSet.pair_mem_prod.mpr ⟨hxHX, hβI⟩, x, hxHX, β, hβI, rfl, hxβ⟩,
              fun β' hβ' => by
                obtain ⟨_, _, _, _, _, _, hIn⟩ := ZFSet.mem_sep.mp hβ'
                exact hUniq β' hIn⟩
          · obtain ⟨_, x, hxHX, hxβ⟩ := ZFSet.mem_sep.mp hβ
            exact ⟨x, hxHX, ZFSet.mem_sep.mpr
              ⟨ZFSet.pair_mem_prod.mpr ⟨hxHX, hβ⟩, x, hxHX, β, hβ, rfl, hxβ⟩⟩
        exact isCountableIn_of_hasInjectionIn himgM hHXM
          (hasInjectionIn_of_hasSurjectionIn himgM hHXM hSurj) hHXCnt
      obtain ⟨γ, hγ1, hγGt⟩ := oca_countable_subset_aleph1_bounded himgM ZFSet.sep_subset himgCnt
      obtain ⟨pr, hprH, hprE⟩ := hHMeets _ (hEIn𝒟 γ hγ1)
      obtain ⟨_, p, hpP, τ, hτB, hEq, x, hxX, hxF, hxNo⟩ := ZFSet.mem_sep.mp hprE
      have hxHX : x ∈ HX := ZFSet.mem_sep.mpr ⟨hxX, pr, hprH, p, hpP, τ, hτB, hEq, hxX, hxF⟩
      obtain ⟨β, hxβ, _⟩ := heXInj.1.2 x hxX
      have hβ1 := (ZFSet.pair_mem_prod.mp (heXInj.1.1 hxβ)).2
      exact hxNo β (hγGt β (ZFSet.mem_sep.mpr ⟨hβ1, x, hxHX, hxβ⟩)) hxβ
    · intro x hxHX y hyHX hxy
      obtain ⟨hxX, pr₁, hpr₁H, p₁, hp₁P, τ₁, hτ₁B, rfl, _, hxF⟩ := ZFSet.mem_sep.mp hxHX
      obtain ⟨hyX, pr₂, hpr₂H, p₂, hp₂P, τ₂, hτ₂B, rfl, _, hyF⟩ := ZFSet.mem_sep.mp hyHX
      obtain ⟨pr₃, hpr₃H, h31, h32⟩ := hHDir _ hpr₁H _ hpr₂H
      obtain ⟨_, r, hrP, σ, hσB, rfl, hσMem⟩ :=
        ZFSet.mem_sep.mp (show pr₃ ∈ twoStepP M P Q from hHSub hpr₃H)
      obtain ⟨_, _, hrp₁, hσLe₁⟩ := twoStepPoset_le_iff.mp h31
      obtain ⟨_, _, hrp₂, hσLe₂⟩ := twoStepPoset_le_iff.mp h32
      obtain ⟨G, hG, hrG⟩ := exists_generic M P hrP
      have hp₁G : p₁ ∈ G := hG.upward hrG hp₁P hrp₁
      have hp₂G : p₂ ∈ G := hG.upward hrG hp₂P hrp₂
      obtain ⟨_, _, hOpen, hLeIff, _⟩ := hQProps G hG
      have hσValP : val G σ ∈ (Q.eval hG).P := by
        rw [Q.eval_P hG]
        exact (truth_mem hG (hTrans Q.B_mem hσB) Q.Q_P_mem (Q.B_names σ hσB) Q.Q_P_name).mpr
          ⟨r, hrG, hσMem⟩
      have hτ₁ValP : val G τ₁ ∈ (Q.eval hG).P := by
        rw [Q.eval_P hG]
        exact (truth_mem hG (hTrans Q.B_mem hτ₁B) Q.Q_P_mem (Q.B_names τ₁ hτ₁B) Q.Q_P_name).mpr
          ⟨p₁, hp₁G, (mem_twoStepP.mp (hHSub hpr₁H)).2.2⟩
      have hτ₂ValP : val G τ₂ ∈ (Q.eval hG).P := by
        rw [Q.eval_P hG]
        exact (truth_mem hG (hTrans Q.B_mem hτ₂B) Q.Q_P_mem (Q.B_names τ₂ hτ₂B) Q.Q_P_name).mpr
          ⟨p₂, hp₂G, (mem_twoStepP.mp (hHSub hpr₂H)).2.2⟩
      have hSub₁ : val G τ₁ ⊆ val G σ := (hLeIff _ hσValP _ hτ₁ValP).mp (by
        change ZFSet.pair (val G σ) (val G τ₁) ∈ (Q.eval hG).le
        rw [Q.eval_le hG, ← val_opairName hG.one_mem]
        exact (truth_mem hG (opairName_mem P.one_mem (hTrans Q.B_mem hσB) (hTrans Q.B_mem hτ₁B))
          Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names σ hσB) (Q.B_names τ₁ hτ₁B))
          Q.Q_le_name).mpr ⟨r, hrG, hσLe₁⟩)
      have hSub₂ : val G τ₂ ⊆ val G σ := (hLeIff _ hσValP _ hτ₂ValP).mp (by
        change ZFSet.pair (val G σ) (val G τ₂) ∈ (Q.eval hG).le
        rw [Q.eval_le hG, ← val_opairName hG.one_mem]
        exact (truth_mem hG (opairName_mem P.one_mem (hTrans Q.B_mem hσB) (hTrans Q.B_mem hτ₂B))
          Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names σ hσB) (Q.B_names τ₂ hτ₂B))
          Q.Q_le_name).mpr ⟨r, hrG, hσLe₂⟩)
      have hxτ₁ : x ∈ val G τ₁ := by
        have := (truth_mem hG (check_mem P.one_mem (hTrans hXM hxX)) (hTrans Q.B_mem hτ₁B)
          (isName_check P.one_mem_P x) (Q.B_names τ₁ hτ₁B)).mpr ⟨p₁, hp₁G, hxF⟩
        rwa [val_check hG.one_mem] at this
      have hyτ₂ : y ∈ val G τ₂ := by
        have := (truth_mem hG (check_mem P.one_mem (hTrans hXM hyX)) (hTrans Q.B_mem hτ₂B)
          (isName_check P.one_mem_P y) (Q.B_names τ₂ hτ₂B)).mpr ⟨p₂, hp₂G, hyF⟩
        rwa [val_check hG.one_mem] at this
      exact hOpen (val G σ) hσValP x (hSub₁ hxτ₁) y (hSub₂ hyτ₂) hxy

/-- **`PFA` implies `¬ ExistsNSVTowerIn`** inside any countable transitive model `M` of ZFC! -/
theorem pfaIn_implies_not_existsNSVTowerIn (M : CTM.{u}) (hPFA : PFAIn M.carrier) :
    ¬ ExistsNSVTowerIn M.carrier :=
  haveI : TransitiveModel M.carrier := M.model
  ocaAleph1In_and_maAleph1In_implies_not_existsNSVTowerIn
    (pfaIn_implies_ocaAleph1In M hPFA) (pfaIn_implies_martinAxiomAleph1In hPFA)

end NiceNamePoolAndOCA

/-! ## Section 3: Laver-Guided Countable-Support Iteration `pfaIterSpec` -/

section LaverCSIteration

/-! ### Part 3A: Closure Properties of `V_κ^M` for a Supercompact Cardinal `κ` -/

section VStageClosure

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem isOrdinal_succ {α : ZFSet.{u}} (hα : ZFSet.IsOrdinal α) :
    ZFSet.IsOrdinal (insert α α) := by
  rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
  refine ⟨fun u hu v hv => ZFSet.mem_insert_iff.mpr (Or.inr
    ((ZFSet.mem_insert_iff.mp hu).elim (fun h => h ▸ hv)
      (fun h => hα.isTransitive.mem_trans hv h))),
    fun u hu => (ZFSet.mem_insert_iff.mp hu).elim (fun h => h ▸ hα) (fun h => hα.mem h)⟩

/-- For an infinite cardinal `κ` in `M`, `κ.rank` is closed under `+ 1`. -/
private theorem rank_add_one_lt_of_isCardinalIn {κ : ZFSet.{u}} (hκM : κ ∈ M)
    (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ) {r : Ordinal.{u}}
    (hr : r < κ.rank) : r + 1 < κ.rank := by
  have hLim : IsLimitOrdinal κ := by
    refine ⟨hκCard.1, fun h => ZFSet.notMem_empty _ (h ▸ hWκ), fun α hα => ?_⟩
    have hαM := TransitiveModel.trans hκM hα
    have hαOrd := hκCard.1.mem hα
    have hSuccOrd : ZFSet.IsOrdinal (insert α α) := isOrdinal_succ hαOrd
    rcases ZFSet.IsOrdinal.mem_trichotomous hSuccOrd hκCard.1 with hlt | hEq | hgt
    · exact hlt
    · exfalso
      have hαInf : ¬ IsFiniteIn M α := by
        intro ⟨n, hBij⟩
        have hSuccFin : IsFiniteIn M (insert α α) :=
          isFiniteIn_insert hαM hαM ⟨n, hBij⟩
        obtain ⟨m, f, hfM, hfBij⟩ := hSuccFin
        have hmκ : zfNat.{u} m ∈ κ :=
          hκCard.1.isTransitive.mem_trans (zfNat_mem_omega m) hWκ
        obtain ⟨g, hgM, hgInj, _⟩ := hasBijectionIn_symm (TransitiveModel.trans hκM hmκ)
          (TransitiveModel.insert_mem hαM hαM) ⟨f, hfM, hfBij⟩
        have hInj : HasInjectionIn M κ (zfNat.{u} m) := by rw [← hEq]; exact ⟨g, hgM, hgInj⟩
        exact hκCard.2 (zfNat m) hmκ hInj
      -- Since `α` is an infinite ordinal, `insert α α` injects into `α`!
      have hWα : ZFSet.omega.{u} ⊆ α := by
        rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hαOrd with hlt | hEqW | hgt
        · exact fun z hz => hαOrd.isTransitive.mem_trans hz hlt
        · exact hEqW ▸ fun _ h => h
        · exfalso
          obtain ⟨n, rfl⟩ := mem_omega_iff.mp hgt
          exact hαInf ⟨n, hasBijectionIn_refl hαM⟩
      let g := ZFSet.sep (fun pr =>
          pr = ZFSet.pair α ∅ ∨
          (∃ n ∈ ZFSet.omega.{u}, pr = ZFSet.pair n (insert n n)) ∨
          (∃ β ∈ α, β ∉ ZFSet.omega.{u} ∧ pr = ZFSet.pair β β))
        (ZFSet.prod (insert α α) α)
      have hgM : g ∈ M := by
        have hSuccM := TransitiveModel.insert_mem hαM hαM
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ρ 0 = ZFSet.pair (ρ 1) (ρ 2) ∨
            (∃ n ∈ ρ 3, ∃ s ∈ ρ 3, (∀ z ∈ s, z = n ∨ z ∈ n) ∧ n ∈ s ∧ n ⊆ s ∧
              ρ 0 = ZFSet.pair n s) ∨
            (∃ β ∈ ρ 1, β ∉ ρ 3 ∧ ρ 0 = ZFSet.pair β β)) :=
          (PureDelta0.isPair 1 2 0).or ((PureDelta0.bex 3 (PureDelta0.bex 4
            ((PureDelta0.ball 0 ((PureDelta0.eq 0 2).or (PureDelta0.mem 0 2))).and
              ((PureDelta0.mem 1 0).and ((PureDelta0.subset 1 0).and
                (PureDelta0.isPair 1 0 2)))))).or
            (PureDelta0.bex 1 ((PureDelta0.mem 0 4).not.and (PureDelta0.isPair 0 0 1))))
        have hD := hRaw.toDefinable1 (M := M) [α, ∅, ZFSet.omega.{u}] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact hαM
          · exact TransitiveModel.empty_mem M
          · exact TransitiveModel.omega_mem)
        refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun pr _ => ?_)
          (TransitiveModel.prod_mem hSuccM hαM)
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine or_congr_right (or_congr_left (exists_congr fun n => and_congr_right fun hn => ?_))
        constructor
        · rintro ⟨s, _, h1, h2, h3, hEq⟩
          have hs : s = insert n n := by
            ext z; rw [ZFSet.mem_insert_iff]
            exact ⟨h1 z, fun hz => hz.elim (fun h => h ▸ h2) (fun h => h3 h)⟩
          exact hs ▸ hEq
        · intro hEq
          obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
          have hsW : insert (zfNat.{u} m) (zfNat.{u} m) ∈ ZFSet.omega.{u} :=
            zfNat_mem_omega (m + 1)
          exact ⟨insert (zfNat m) (zfNat m), hsW, fun z hz => ZFSet.mem_insert_iff.mp hz,
            ZFSet.mem_insert_iff.mpr (Or.inl rfl), fun z hz => ZFSet.mem_insert_iff.mpr (Or.inr hz),
            hEq⟩
      have hInj : HasInjectionIn M (insert α α) α := by
        refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x₁ _ x₂ _ y _ h1 h2 => ?_⟩
        · rcases ZFSet.mem_insert_iff.mp hx with hxa | hxα
          · refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
              ⟨hx, hWα ZFSet.omega_zero⟩, Or.inl (hxa ▸ rfl)⟩, fun y hy => ?_⟩
            rcases (ZFSet.mem_sep.mp hy).2 with hp | ⟨n, hn, hp⟩ | ⟨β, hβα, _, hp⟩
            · exact (ZFSet.pair_inj.mp hp).2
            · have hE := (ZFSet.pair_inj.mp hp).1
              exact (ZFSet.mem_irrefl α ((hxa.symm.trans hE) ▸ hWα hn)).elim
            · have hE := (ZFSet.pair_inj.mp hp).1
              exact (ZFSet.mem_irrefl α ((hxa.symm.trans hE) ▸ hβα)).elim
          · by_cases hxW : x ∈ ZFSet.omega.{u}
            · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hxW
              have hsW : insert (zfNat.{u} m) (zfNat.{u} m) ∈ ZFSet.omega.{u} :=
                zfNat_mem_omega (m + 1)
              refine ⟨insert (zfNat m) (zfNat m), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
                ⟨hx, hWα hsW⟩, Or.inr (Or.inl ⟨zfNat m, hxW, rfl⟩)⟩, fun y hy => ?_⟩
              rcases (ZFSet.mem_sep.mp hy).2 with hp | ⟨n, _, hp⟩ | ⟨β, _, hβW, hp⟩
              · exact (ZFSet.mem_irrefl α ((ZFSet.pair_inj.mp hp).1 ▸ hxα)).elim
              · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
              · exact (hβW ((ZFSet.pair_inj.mp hp).1 ▸ hxW)).elim
            · refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hxα⟩,
                Or.inr (Or.inr ⟨x, hxα, hxW, rfl⟩)⟩, fun y hy => ?_⟩
              rcases (ZFSet.mem_sep.mp hy).2 with hp | ⟨n, hn, hp⟩ | ⟨β, _, _, hp⟩
              · exact (ZFSet.mem_irrefl α ((ZFSet.pair_inj.mp hp).1 ▸ hxα)).elim
              · exact (hxW ((ZFSet.pair_inj.mp hp).1 ▸ hn)).elim
              · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
        · rcases (ZFSet.mem_sep.mp h1).2 with hp1 | ⟨n₁, hn₁, hp1⟩ | ⟨β₁, _, hβ₁W, hp1⟩ <;>
          rcases (ZFSet.mem_sep.mp h2).2 with hp2 | ⟨n₂, hn₂, hp2⟩ | ⟨β₂, _, hβ₂W, hp2⟩
          · exact (ZFSet.pair_inj.mp hp1).1.trans (ZFSet.pair_inj.mp hp2).1.symm
          · have h0 := (ZFSet.pair_inj.mp hp1).2.symm.trans (ZFSet.pair_inj.mp hp2).2
            exact (ZFSet.notMem_empty n₂ (h0 ▸ ZFSet.mem_insert_iff.mpr (Or.inl rfl))).elim
          · have h0 := (ZFSet.pair_inj.mp hp1).2.symm.trans (ZFSet.pair_inj.mp hp2).2
            exact (hβ₂W (h0 ▸ ZFSet.omega_zero)).elim
          · have h0 := (ZFSet.pair_inj.mp hp2).2.symm.trans (ZFSet.pair_inj.mp hp1).2
            exact (ZFSet.notMem_empty n₁ (h0 ▸ ZFSet.mem_insert_iff.mpr (Or.inl rfl))).elim
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
            obtain ⟨rfl, hSuccEq⟩ := ZFSet.pair_inj.mp hp2
            obtain ⟨m₁, rfl⟩ := mem_omega_iff.mp hn₁
            obtain ⟨m₂, rfl⟩ := mem_omega_iff.mp hn₂
            change zfNat (m₁ + 1) = zfNat (m₂ + 1) at hSuccEq
            exact congrArg zfNat (Nat.succ.inj (zfNat_injective hSuccEq))
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
            obtain ⟨rfl, hEq⟩ := ZFSet.pair_inj.mp hp2
            obtain ⟨m₁, rfl⟩ := mem_omega_iff.mp hn₁
            exact (hβ₂W (hEq ▸ zfNat_mem_omega (m₁ + 1))).elim
          · have h0 := (ZFSet.pair_inj.mp hp2).2.symm.trans (ZFSet.pair_inj.mp hp1).2
            exact (hβ₁W (h0 ▸ ZFSet.omega_zero)).elim
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
            obtain ⟨rfl, hEq⟩ := ZFSet.pair_inj.mp hp2
            obtain ⟨m₂, rfl⟩ := mem_omega_iff.mp hn₂
            exact (hβ₁W (hEq.symm ▸ zfNat_mem_omega (m₂ + 1))).elim
          · exact (ZFSet.pair_inj.mp hp1).1.trans (((ZFSet.pair_inj.mp hp1).2.symm.trans
              (ZFSet.pair_inj.mp hp2).2).trans (ZFSet.pair_inj.mp hp2).1.symm)
      rw [hEq] at hInj
      exact hκCard.2 α hα hInj
    · rcases ZFSet.mem_insert_iff.mp hgt with hκEq | hκLt
      · exact (ZFSet.mem_irrefl κ (hκEq ▸ hα)).elim
      · exact (ZFSet.mem_irrefl κ (hκCard.1.isTransitive.mem_trans hκLt hα)).elim
  have hrκ : r.toZFSet ∈ κ := by
    rw [← hκCard.1.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
    exact ⟨r, hr, rfl⟩
  have hSuccMem : insert r.toZFSet r.toZFSet ∈ κ := hLim.2.2 _ hrκ
  have hSuccRk : r + 1 ≤ (insert r.toZFSet r.toZFSet).rank := by
    rw [Order.add_one_le_iff]
    calc r = r.toZFSet.rank := (Ordinal.rank_toZFSet r).symm
      _ < (insert r.toZFSet r.toZFSet).rank :=
        ZFSet.rank_lt_of_mem (ZFSet.mem_insert_iff.mpr (Or.inl rfl))
  exact lt_of_le_of_lt hSuccRk (ZFSet.rank_lt_of_mem hSuccMem)

private theorem vStageIn_trans {κ x y : ZFSet.{u}} (hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ)
    (hx : x ∈ vStageIn M κ) (hyx : y ∈ x) : y ∈ vStageIn M κ := by
  obtain ⟨hxM, hxRk⟩ := (mem_vStageIn_iff hκM hκOrd).mp hx
  exact (mem_vStageIn_iff hκM hκOrd).mpr
    ⟨TransitiveModel.trans hxM hyx, (ZFSet.rank_lt_of_mem hyx).trans hxRk⟩

private theorem empty_mem_vStageIn {κ : ZFSet.{u}} (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ)
    (hκOrd : ZFSet.IsOrdinal κ) : (∅ : ZFSet.{u}) ∈ vStageIn M κ :=
  (mem_vStageIn_iff hκM hκOrd).mpr ⟨TransitiveModel.empty_mem M,
    ZFSet.rank_lt_of_mem (hκOrd.isTransitive.mem_trans ZFSet.omega_zero hWκ)⟩

private theorem insert_mem_vStageIn {κ a b : ZFSet.{u}} (hκM : κ ∈ M)
    (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (ha : a ∈ vStageIn M κ) (hb : b ∈ vStageIn M κ) :
    insert a b ∈ vStageIn M κ := by
  obtain ⟨haM, haRk⟩ := (mem_vStageIn_iff hκM hκCard.1).mp ha
  obtain ⟨hbM, hbRk⟩ := (mem_vStageIn_iff hκM hκCard.1).mp hb
  refine (mem_vStageIn_iff hκM hκCard.1).mpr ⟨TransitiveModel.insert_mem haM hbM, ?_⟩
  have hLe : (insert a b).rank ≤ max (a.rank + 1) b.rank := by
    rw [ZFSet.rank_le_iff]; intro z hz
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hzb
    · exact lt_of_lt_of_le (Order.lt_succ _) (le_max_left _ _)
    · exact lt_of_lt_of_le (ZFSet.rank_lt_of_mem hzb) (le_max_right _ _)
  exact lt_of_le_of_lt hLe (max_lt (rank_add_one_lt_of_isCardinalIn hκM hWκ hκCard haRk) hbRk)

private theorem singleton_mem_vStageIn {κ a : ZFSet.{u}} (hκM : κ ∈ M)
    (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ) (ha : a ∈ vStageIn M κ) :
    ({a} : ZFSet.{u}) ∈ vStageIn M κ :=
  insert_mem_vStageIn hκM hWκ hκCard ha (empty_mem_vStageIn hκM hWκ hκCard.1)

private theorem pair_mem_vStageIn {κ a b : ZFSet.{u}} (hκM : κ ∈ M)
    (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (ha : a ∈ vStageIn M κ) (hb : b ∈ vStageIn M κ) :
    ZFSet.pair a b ∈ vStageIn M κ := by
  have h1 := singleton_mem_vStageIn hκM hWκ hκCard ha
  have h2 := insert_mem_vStageIn hκM hWκ hκCard ha (singleton_mem_vStageIn hκM hWκ hκCard hb)
  have hEq : ZFSet.pair a b = insert {a} { {a, b} } := by ext z; simp [ZFSet.pair]
  rw [hEq]
  exact insert_mem_vStageIn hκM hWκ hκCard h1 (singleton_mem_vStageIn hκM hWκ hκCard h2)

private theorem powersetIn_mem_vStageIn {κ a : ZFSet.{u}} (hκM : κ ∈ M)
    (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ) (ha : a ∈ vStageIn M κ) :
    TransitiveModel.powersetIn M a ∈ vStageIn M κ := by
  obtain ⟨haM, haRk⟩ := (mem_vStageIn_iff hκM hκCard.1).mp ha
  refine (mem_vStageIn_iff hκM hκCard.1).mpr ⟨TransitiveModel.powersetIn_mem haM, ?_⟩
  have hLe : (TransitiveModel.powersetIn M a).rank ≤ a.rank + 1 := by
    rw [ZFSet.rank_le_iff]; intro z hz
    have hzSub := ((TransitiveModel.mem_powersetIn haM).mp hz).2
    have hzLe : z.rank ≤ a.rank := ZFSet.rank_le_iff.mpr fun w hw => ZFSet.rank_lt_of_mem (hzSub hw)
    exact lt_of_le_of_lt hzLe (Order.lt_succ _)
  exact lt_of_le_of_lt hLe (rank_add_one_lt_of_isCardinalIn hκM hWκ hκCard haRk)

private theorem prod_mem_vStageIn {κ a b : ZFSet.{u}} (hκM : κ ∈ M)
    (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (ha : a ∈ vStageIn M κ) (hb : b ∈ vStageIn M κ) :
    ZFSet.prod a b ∈ vStageIn M κ := by
  obtain ⟨haM, haRk⟩ := (mem_vStageIn_iff hκM hκCard.1).mp ha
  obtain ⟨hbM, hbRk⟩ := (mem_vStageIn_iff hκM hκCard.1).mp hb
  refine (mem_vStageIn_iff hκM hκCard.1).mpr ⟨TransitiveModel.prod_mem haM hbM, ?_⟩
  let r := max a.rank b.rank
  have hr : r < κ.rank := max_lt haRk hbRk
  have hr3 : r + 1 + 1 + 1 < κ.rank :=
    rank_add_one_lt_of_isCardinalIn hκM hWκ hκCard
      (rank_add_one_lt_of_isCardinalIn hκM hWκ hκCard
        (rank_add_one_lt_of_isCardinalIn hκM hWκ hκCard hr))
  have hLe : (ZFSet.prod a b).rank ≤ r + 1 + 1 + 1 := by
    rw [ZFSet.rank_le_iff]; intro pr hpr
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hpr
    have hxR : x.rank < r := lt_of_lt_of_le (ZFSet.rank_lt_of_mem hx) (le_max_left _ _)
    have hyR : y.rank < r := lt_of_lt_of_le (ZFSet.rank_lt_of_mem hy) (le_max_right _ _)
    have hPairLe : (ZFSet.pair x y).rank ≤ r + 1 + 1 := by
      rw [ZFSet.rank_le_iff]; intro u hu
      rcases ZFSet.mem_pair.mp hu with rfl | rfl
      · have : ({x} : ZFSet.{u}).rank ≤ r := ZFSet.rank_le_iff.mpr fun w hw =>
          (ZFSet.mem_singleton.mp hw) ▸ hxR
        exact lt_of_le_of_lt this ((Order.lt_succ r).trans (Order.lt_succ _))
      · have : ({x, y} : ZFSet.{u}).rank ≤ r := ZFSet.rank_le_iff.mpr fun w hw =>
          (ZFSet.mem_pair.mp hw).elim (fun h => h ▸ hxR) (fun h => h ▸ hyR)
        exact lt_of_le_of_lt this ((Order.lt_succ r).trans (Order.lt_succ _))
    exact lt_of_le_of_lt hPairLe (Order.lt_succ _)
  exact lt_of_le_of_lt hLe hr3

private theorem tc_mem_vStageIn {κ a : ZFSet.{u}} (hκM : κ ∈ M)
    (hκOrd : ZFSet.IsOrdinal κ) (ha : a ∈ vStageIn M κ) :
    tc a ∈ vStageIn M κ := by
  obtain ⟨haM, haRk⟩ := (mem_vStageIn_iff hκM hκOrd).mp ha
  refine (mem_vStageIn_iff hκM hκOrd).mpr ⟨tc_mem haM, ?_⟩
  have hLe : (tc a).rank ≤ a.rank := ZFSet.rank_le_iff.mpr fun z hz => rank_lt_of_mem_tc hz
  exact lt_of_le_of_lt hLe haRk

private theorem subset_mem_vStageIn {κ a b : ZFSet.{u}} (hκM : κ ∈ M)
    (hκCard : IsCardinalIn M κ)
    (haM : a ∈ M) (hab : a ⊆ b) (hb : b ∈ vStageIn M κ) :
    a ∈ vStageIn M κ := by
  obtain ⟨_, hbRk⟩ := (mem_vStageIn_iff hκM hκCard.1).mp hb
  refine (mem_vStageIn_iff hκM hκCard.1).mpr ⟨haM, ?_⟩
  have hLe : a.rank ≤ b.rank := ZFSet.rank_le_iff.mpr fun z hz => ZFSet.rank_lt_of_mem (hab hz)
  exact lt_of_le_of_lt hLe hbRk

private theorem niceNamePool_mem_vStageIn {κ P A : ZFSet.{u}} (hκM : κ ∈ M)
    (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hPV : P ∈ vStageIn M κ) (hAV : A ∈ vStageIn M κ) :
    niceNamePool M P A ∈ vStageIn M κ := by
  have hPM := ((mem_vStageIn_iff hκM hκCard.1).mp hPV).1
  have hAM := ((mem_vStageIn_iff hκM hκCard.1).mp hAV).1
  have hTcV : tc {A} ∈ vStageIn M κ :=
    tc_mem_vStageIn hκM hκCard.1 (singleton_mem_vStageIn hκM hWκ hκCard hAV)
  have hPowV := powersetIn_mem_vStageIn hκM hWκ hκCard (prod_mem_vStageIn hκM hWκ hκCard hTcV hPV)
  exact subset_mem_vStageIn hκM hκCard (niceNamePool_mem hPM hAM) ZFSet.sep_subset hPowV

/-- If `κ` is regular uncountable in `M`, then any small subset `y ∈ M` of `V_κ^M` (`|y|^M < κ`)
is an element of `V_κ^M`. -/
private theorem mem_vStageIn_of_subset_and_small {κ y : ZFSet.{u}} (hκM : κ ∈ M)
    (hWκ : ZFSet.omega.{u} ∈ κ) (hκReg : IsRegularCardinalIn M κ)
    (hyM : y ∈ M) (hySub : y ⊆ vStageIn M κ)
    (hySmall : ∃ μ ∈ κ, HasInjectionIn M y μ) :
    y ∈ vStageIn M κ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  -- Map each `z ∈ y` to the least `α ∈ κ` with `z ∈ vStageIn M (insert α α)`.
  let G := ZFSet.sep (fun pr => ∃ z ∈ y, ∃ α ∈ κ, pr = ZFSet.pair z α ∧
      z ∈ vStageIn M (insert α α) ∧ ∀ β ∈ α, z ∉ vStageIn M (insert β β)) (ZFSet.prod y κ)
  have hVGrM : wfRecGraph (vStageStep M) κ ∈ M :=
    wfRecGraph_mem (fun _ _ _ hr => vStageStep_mem hr) definable3_vStageStep hκM
  have hGM : G ∈ M := by
    -- By `mem_vStageIn_iff`, `z ∈ vStageIn M (insert α α) ↔ z ⊆ vStageIn M α`.
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ z ∈ ρ 1, ∃ α ∈ ρ 2, ρ 0 = ZFSet.pair z α ∧
          (∃ v ∈ ρ 3, ZFSet.pair α v ∈ ρ 4 ∧ z ⊆ v) ∧
          ∀ β ∈ α, ¬ ∃ v ∈ ρ 3, ZFSet.pair β v ∈ ρ 4 ∧ z ⊆ v) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 7).and (PureDelta0.subset 2 0))).and
          (PureDelta0.ball 0 (PureDelta0.bex 6
            ((PureDelta0.pair_mem 1 0 8).and (PureDelta0.subset 3 0))).not))))
    have hD := hRaw.toDefinable1 (M := M) [y, κ, ran (wfRecGraph (vStageStep M) κ),
        wfRecGraph (vStageStep M) κ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hyM
      · exact hκM
      · exact ran_mem hVGrM
      · exact hVGrM)
    refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun pr _ => ?_)
      (TransitiveModel.prod_mem hyM hκM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun z => and_congr_right fun hzy =>
      exists_congr fun α => and_congr_right fun hακ => and_congr_right fun _ => ?_
    have hSubIff : ∀ γ ∈ κ,
        (∃ v ∈ ran (wfRecGraph (vStageStep M) κ),
          ZFSet.pair γ v ∈ wfRecGraph (vStageStep M) κ ∧ z ⊆ v) ↔
        z ∈ vStageIn M (insert γ γ) := fun γ hγκ => by
      have hγM := hTrans hκM hγκ
      have hγOrd := hκReg.1.1.mem hγκ
      have hSuccOrd : ZFSet.IsOrdinal (insert γ γ) := isOrdinal_succ hγOrd
      have hSuccM := TransitiveModel.insert_mem hγM hγM
      have hSuccRk : (insert γ γ).rank = γ.rank + 1 := by
        apply le_antisymm
        · rw [ZFSet.rank_le_iff]; intro u hu
          rcases ZFSet.mem_insert_iff.mp hu with rfl | huγ
          · exact Order.lt_succ _
          · exact (ZFSet.rank_lt_of_mem huγ).trans (Order.lt_succ _)
        · rw [Order.add_one_le_iff]
          exact ZFSet.rank_lt_of_mem (ZFSet.mem_insert_iff.mpr (Or.inl rfl))
      rw [mem_vStageIn_iff hSuccM hSuccOrd, hSuccRk]
      constructor
      · rintro ⟨v, _, hγv, hzv⟩
        obtain ⟨_, _, hEq⟩ := mem_wfRecGraph.mp hγv
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        refine ⟨hTrans hyM hzy, Order.lt_succ_iff.mpr (ZFSet.rank_le_iff.mpr fun w hw => ?_)⟩
        exact ((mem_vStageIn_iff hγM hγOrd).mp (hzv hw)).2
      · rintro ⟨hzM, hzLt⟩
        have hGr : ZFSet.pair γ (vStageIn M γ) ∈ wfRecGraph (vStageStep M) κ :=
          mem_wfRecGraph.mpr ⟨γ, hγκ, rfl⟩
        refine ⟨vStageIn M γ, mem_ran.mpr ⟨γ, hGr⟩, hGr, fun w hw => ?_⟩
        exact (mem_vStageIn_iff hγM hγOrd).mpr ⟨hTrans hzM hw,
          lt_of_lt_of_le (ZFSet.rank_lt_of_mem hw) (Order.lt_succ_iff.mp hzLt)⟩
    exact and_congr (hSubIff α hακ) (forall_congr' fun β => imp_congr_right fun hβα =>
      not_congr (hSubIff β (hκReg.1.1.isTransitive.mem_trans hβα hακ)))
  have hGFunc : ZFSet.IsFunc y κ G := by
    refine ⟨ZFSet.sep_subset, fun z hzy => ?_⟩
    obtain ⟨hzM, hzRk⟩ := (mem_vStageIn_iff hκM hκReg.1.1).mp (hySub hzy)
    let α := z.rank.toZFSet
    have hακ : α ∈ κ := by
      rw [← hκReg.1.1.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨z.rank, hzRk, rfl⟩
    have hαOrd : ZFSet.IsOrdinal α := hκReg.1.1.mem hακ
    have hαM : α ∈ M := hTrans hκM hακ
    have hzIn : z ∈ vStageIn M (insert α α) := by
      refine (mem_vStageIn_iff (TransitiveModel.insert_mem hαM hαM) (isOrdinal_succ hαOrd)).mpr
        ⟨hzM, ?_⟩
      calc z.rank = α.rank := (Ordinal.rank_toZFSet z.rank).symm
        _ < (insert α α).rank := ZFSet.rank_lt_of_mem (ZFSet.mem_insert_iff.mpr (Or.inl rfl))
    have hMin : ∀ β ∈ α, z ∉ vStageIn M (insert β β) := by
      intro β hβα hzB
      have hβM := hTrans hαM hβα
      have hβOrd := hαOrd.mem hβα
      have hLt := ((mem_vStageIn_iff (TransitiveModel.insert_mem hβM hβM)
        (isOrdinal_succ hβOrd)).mp hzB).2
      have hSuccLe : (insert β β).rank ≤ α.rank := ZFSet.rank_le_iff.mpr fun u hu => by
        rcases ZFSet.mem_insert_iff.mp hu with rfl | huβ
        · exact ZFSet.rank_lt_of_mem hβα
        · exact ZFSet.rank_lt_of_mem (hαOrd.isTransitive.mem_trans huβ hβα)
      have := lt_of_lt_of_le hLt hSuccLe
      rw [Ordinal.rank_toZFSet] at this
      exact lt_irrefl _ this
    refine ⟨α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hzy, hακ⟩, z, hzy, α, hακ, rfl,
      hzIn, hMin⟩, fun α' hα' => ?_⟩
    obtain ⟨_, _, _, _, hα'κ, hEq, hIn', hMin'⟩ := ZFSet.mem_sep.mp hα'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    rcases ZFSet.IsOrdinal.mem_trichotomous (hκReg.1.1.mem hα'κ) hαOrd with hlt | hEq | hgt
    · exact (hMin α' hlt hIn').elim
    · exact hEq
    · exact (hMin' α hgt hzIn).elim
  have hRanSub : ran G ⊆ κ := fun α hα => by
    obtain ⟨z, hzα⟩ := mem_ran.mp hα; exact (ZFSet.pair_mem_prod.mp (hGFunc.1 hzα)).2
  have hRanSmall : ∃ μ ∈ κ, HasInjectionIn M (ran G) μ := by
    obtain ⟨μ, hμκ, hyμ⟩ := hySmall
    have hSurj : HasSurjectionIn M y (ran G) :=
      ⟨G, hGM, ⟨fun pr hpr => let ⟨z, hz, α, _, hEq⟩ := ZFSet.mem_prod.mp (hGFunc.1 hpr)
          hEq ▸ ZFSet.pair_mem_prod.mpr ⟨hz, mem_ran.mpr ⟨z, hEq ▸ hpr⟩⟩, hGFunc.2⟩,
        fun α hα => let ⟨z, hzα⟩ := mem_ran.mp hα
          ⟨z, (ZFSet.pair_mem_prod.mp (hGFunc.1 hzα)).1, hzα⟩⟩
    exact ⟨μ, hμκ, hasInjectionIn_trans (ran_mem hGM) hyM (hTrans hκM hμκ)
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hGM) hyM hSurj) hyμ⟩
  obtain ⟨γ, hγκ, hγBd⟩ :=
    exists_bound_lt_of_regular hκM hκReg hWκ (ran_mem hGM) hRanSub hRanSmall
  have hγRk : γ.rank < κ.rank := ZFSet.rank_lt_of_mem hγκ
  refine (mem_vStageIn_iff hκM hκReg.1.1).mpr ⟨hyM, lt_of_le_of_lt
    (ZFSet.rank_le_iff.mpr fun z hzy => ?_)
    (rank_add_one_lt_of_isCardinalIn hκM hWκ hκReg.1 hγRk)⟩
  obtain ⟨α, hzα, _⟩ := hGFunc.2 z hzy
  have hαγ : α ∈ γ := hγBd α (mem_ran.mpr ⟨z, hzα⟩)
  obtain ⟨_, _, _, _, hακ, hEq, hzIn, _⟩ := ZFSet.mem_sep.mp hzα
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  have hαM := hTrans hκM hακ
  have hαOrd := hκReg.1.1.mem hακ
  have hzLt := ((mem_vStageIn_iff (TransitiveModel.insert_mem hαM hαM)
    (isOrdinal_succ hαOrd)).mp hzIn).2
  have hSuccLe : (insert α α).rank ≤ γ.rank := ZFSet.rank_le_iff.mpr fun u hu => by
    rcases ZFSet.mem_insert_iff.mp hu with rfl | huα
    · exact ZFSet.rank_lt_of_mem hαγ
    · exact ZFSet.rank_lt_of_mem ((hκReg.1.1.mem hγκ).isTransitive.mem_trans huα hαγ)
  exact lt_of_lt_of_le hzLt (hSuccLe.trans (le_of_lt (Order.lt_succ _)))

end VStageClosure

/-! ### Part 3B: Trivial Stage, Good Stage Formula, and `pfaIterSpec` -/

/-- Trivial 1-element forcing poset carrier name `{∅}` over any poset with `P.one = ∅`. -/
def trivQP : ZFSet.{u} := check (∅ : ZFSet.{u}) {∅}
/-- Trivial 1-element forcing poset order name `{(∅, ∅)}` over any poset with `P.one = ∅`. -/
def trivQle : ZFSet.{u} := check (∅ : ZFSet.{u}) {ZFSet.pair ∅ ∅}
/-- Trivial 1-element forcing poset top-element name `∅`. -/
def trivQone : ZFSet.{u} := ∅
/-- Ambient name pool `{∅}` for the trivial 1-element forcing poset. -/
def trivB : ZFSet.{u} := {∅}

theorem trivQP_mem {M : Set ZFSet.{u}} [TransitiveModel M] : trivQP ∈ M :=
  check_mem (TransitiveModel.empty_mem M)
    (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M))

theorem trivQle_mem {M : Set ZFSet.{u}} [TransitiveModel M] : trivQle ∈ M :=
  check_mem (TransitiveModel.empty_mem M)
    (TransitiveModel.singleton_mem
      (TransitiveModel.pair_mem (TransitiveModel.empty_mem M) (TransitiveModel.empty_mem M)))

theorem trivB_mem {M : Set ZFSet.{u}} [TransitiveModel M] : trivB ∈ M :=
  TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)

theorem trivForcedPosetData (M : CTM.{u}) (P : ForcingPoset M.carrier) (hOne : P.one = ∅) :
    ∃ Q : ForcedPosetData M P,
      Q.B = trivB ∧ Q.qP = trivQP ∧ Q.qLe = trivQle ∧ Q.qOne = trivQone ∧
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G),
        IsProperIn (M.extend P hG).carrier (Q.eval hG) := by
  have : TransitiveModel M.carrier := M.model
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := hOne ▸ P.one_mem_P
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  let Q : ForcedPosetData M P := {
    B := trivB
    qP := trivQP
    qLe := trivQle
    qOne := trivQone
    B_mem := trivB_mem
    Q_P_mem := trivQP_mem
    Q_le_mem := trivQle_mem
    Q_one_mem := h0M
    B_names := fun τ hτ => (ZFSet.mem_singleton.mp hτ) ▸ isName_empty P.P
    Q_P_name := isName_check h0P {∅}
    Q_le_name := isName_check h0P {ZFSet.pair ∅ ∅}
    Q_one_name := isName_empty P.P
    Q_one_mem_B := ZFSet.mem_singleton.mpr rfl
    evalPoset := fun {G} hG => by
      let MG := (M.extend P hG).carrier
      have : TransitiveModel MG := (M.extend P hG).model
      have h0G : (∅ : ZFSet.{u}) ∈ G := hOne ▸ hG.one_mem
      have hVP : val G trivQP = {∅} := val_check h0G {∅}
      have hVLe : val G trivQle = {ZFSet.pair ∅ ∅} := val_check h0G {ZFSet.pair ∅ ∅}
      have hVOne : val G trivQone = ∅ := val_empty G
      have hRaw : IsRawForcingPoset ({∅} : ZFSet.{u}) {ZFSet.pair ∅ ∅} ∅ :=
        ⟨ZFSet.mem_singleton.mpr rfl,
         fun pr hpr => (ZFSet.mem_singleton.mp hpr) ▸
           ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.mem_singleton.mpr rfl⟩,
         fun p hp => (ZFSet.mem_singleton.mp hp) ▸ ZFSet.mem_singleton.mpr rfl,
         fun p hp _ _ r hr _ _ => by
           have h1 := ZFSet.mem_singleton.mp hp
           have h2 := ZFSet.mem_singleton.mp hr
           rw [h1, h2]; exact ZFSet.mem_singleton.mpr rfl,
         fun p hp => by
           have hp0 := ZFSet.mem_singleton.mp hp; subst hp0; exact ZFSet.mem_singleton.mpr rfl⟩
      refine ⟨mkForcingPosetOfRaw
        (TransitiveModel.singleton_mem (TransitiveModel.empty_mem MG))
        (TransitiveModel.singleton_mem
          (TransitiveModel.pair_mem (TransitiveModel.empty_mem MG) (TransitiveModel.empty_mem MG)))
        (TransitiveModel.empty_mem MG) hRaw, hVP.symm, hVLe.symm, hVOne.symm⟩
    B_full := fun r hrP σ hσM hσN hrMem => by
      refine ⟨∅, ZFSet.mem_singleton.mpr rfl,
        (forcesEq_iff_forall_generic M P hrP h0M hσM (isName_empty P.P) hσN).mpr
          fun G hG hrG => ?_⟩
      have h0G : (∅ : ZFSet.{u}) ∈ G := hOne ▸ hG.one_mem
      have hIn := (truth_mem hG hσM trivQP_mem hσN (isName_check h0P {∅})).mpr ⟨r, hrG, hrMem⟩
      unfold trivQP at hIn
      rw [val_check h0G {∅}, ZFSet.mem_singleton] at hIn
      rw [val_empty, hIn]
  }
  refine ⟨Q, rfl, rfl, rfl, rfl, fun G hG => ?_⟩
  let MG := (M.extend P hG).carrier
  have : TransitiveModel MG := (M.extend P hG).model
  have h0G : (∅ : ZFSet.{u}) ∈ G := hOne ▸ hG.one_mem
  refine isProperIn_of_hasCCC (Q.eval hG) fun A hAM hAAnti => ?_
  have hASub : A ⊆ {∅} := by
    have h1 := hAAnti.1
    rw [Q.eval_P hG] at h1
    change A ⊆ val G trivQP at h1
    unfold trivQP at h1
    rwa [val_check h0G {∅}] at h1
  exact isCountableIn_of_subset hAM
    (TransitiveModel.singleton_mem (TransitiveModel.empty_mem MG)) hASub
    (isCountableIn_of_isFiniteIn (TransitiveModel.singleton_mem (TransitiveModel.empty_mem MG))
      (by have hEq : ({∅} : ZFSet.{u}) = insert ∅ ∅ := by ext z; simp
          rw [hEq]; exact isFiniteIn_insert (TransitiveModel.empty_mem MG)
            (TransitiveModel.empty_mem MG) isFiniteIn_empty))

/-- First-order formula expressing `IsGoodStageTriple`:
`(ρ iP, ρ iLe, ∅)` is a raw forcing poset, `ρ iQP, ρ iQle, ρ iQone` are `(ρ iP)`-names, and
`∅` forces `isProperPosetF (ρ iQP) (ρ iQle) (ρ iQone)` over `(ρ iP, ρ iLe)`. -/
def ZFFormula.isGoodStageTripleF (iP iLe iQP iQle iQone : ℕ) : ZFFormula :=
  .ex (.and (ZFFormula.isEmpty 0)
    (.and (isRawForcingPosetF (iP + 1) (iLe + 1) 0)
      (.and (isNameF (iP + 1) (iQP + 1))
        (.and (isNameF (iP + 1) (iQle + 1))
          (.and (isNameF (iP + 1) (iQone + 1))
            ((forcesF (isProperPosetF 0 1 2)).reindex
              (fun | 0 => iP + 1 | 1 => iLe + 1 | 2 => 0
                   | 3 => iQP + 1 | 4 => iQle + 1 | 5 => iQone + 1 | _ => 0)))))))

/-- Semantic predicate for a valid proper stage-poset triple `(QP, Qle, Qone)` over `(P, le)`. -/
def IsGoodStageTriple (M : Set ZFSet.{u}) [TransitiveModel M]
    (P le QP Qle Qone : ZFSet.{u}) : Prop :=
  ∃ hPM : P ∈ M, ∃ hLeM : le ∈ M, ∃ hRaw : IsRawForcingPoset P le ∅,
    IsName P QP ∧ IsName P Qle ∧ IsName P Qone ∧
    Forces (mkForcingPosetOfRaw hPM hLeM (TransitiveModel.empty_mem M) hRaw)
      (ZFFormula.isProperPosetF 0 1 2) ∅
      (envCons QP (envCons Qle (envCons Qone (fun _ => ∅))))

theorem realize_isGoodStageTripleF {M : Set ZFSet.{u}} [TransitiveModel M]
    {iP iLe iQP iQle iQone : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ iP ∈ M) (hLeM : ρ iLe ∈ M)
    (hQPM : ρ iQP ∈ M) (hQleM : ρ iQle ∈ M) (hQoneM : ρ iQone ∈ M) :
    Realize M (ZFFormula.isGoodStageTripleF iP iLe iQP iQle iQone) ρ ↔
      IsGoodStageTriple M (ρ iP) (ρ iLe) (ρ iQP) (ρ iQle) (ρ iQone) := by
  have hT := TransitiveModel.trans (M := M)
  unfold ZFFormula.isGoodStageTripleF IsGoodStageTriple
  rw [realize_ex]
  constructor
  · rintro ⟨z, hzM, hR⟩
    simp only [realize_and] at hR
    obtain ⟨hz0, hRawR, hN1, hN2, hN3, hFR⟩ := hR
    have hzEq : z = ∅ := (realize_isEmpty hT (i := 0) (ρ := envCons z ρ) hzM).mp hz0
    subst hzEq
    have hRaw : IsRawForcingPoset (ρ iP) (ρ iLe) ∅ :=
      (realize_isRawForcingPosetF (by simpa using hPM) (by simpa using hLeM) hzM).mp hRawR
    have h1 : IsName (ρ iP) (ρ iQP) :=
      (realize_isNameF (by simpa using hPM) (by simpa using hQPM)).mp hN1
    have h2 : IsName (ρ iP) (ρ iQle) :=
      (realize_isNameF (by simpa using hPM) (by simpa using hQleM)).mp hN2
    have h3 : IsName (ρ iP) (ρ iQone) :=
      (realize_isNameF (by simpa using hPM) (by simpa using hQoneM)).mp hN3
    rw [realize_reindex] at hFR
    have hEnv : (envCons ∅ ρ ∘
        fun | 0 => iP + 1 | 1 => iLe + 1 | 2 => 0
            | 3 => iQP + 1 | 4 => iQle + 1 | 5 => iQone + 1 | _ => 0) =
        envCons (ρ iP) (envCons (ρ iLe) (envCons ∅
          (envCons (ρ iQP) (envCons (ρ iQle) (envCons (ρ iQone) (fun _ => ∅)))))) := by
      funext n; rcases n with _ | _ | _ | _ | _ | _ | n <;> rfl
    rw [hEnv] at hFR
    let poset := mkForcingPosetOfRaw hPM hLeM (TransitiveModel.empty_mem M) hRaw
    have hF : Forces poset (ZFFormula.isProperPosetF 0 1 2) ∅
        (envCons (ρ iQP) (envCons (ρ iQle) (envCons (ρ iQone) (fun _ => ∅)))) :=
      (realize_forcesF poset (ZFFormula.isProperPosetF 0 1 2) (fun i => by
        rcases i with _ | _ | _ | i <;>
          [exact hQPM; exact hQleM; exact hQoneM; exact TransitiveModel.empty_mem M])).mp hFR
    exact ⟨hPM, hLeM, hRaw, h1, h2, h3, hF⟩
  · rintro ⟨_, _, hRaw, h1, h2, h3, hF⟩
    refine ⟨∅, TransitiveModel.empty_mem M, ?_⟩
    simp only [realize_and]
    refine ⟨(realize_isEmpty hT (i := 0) (ρ := envCons ∅ ρ) (TransitiveModel.empty_mem M)).mpr rfl,
      (realize_isRawForcingPosetF (by simpa using hPM) (by simpa using hLeM)
        (TransitiveModel.empty_mem M)).mpr hRaw,
      (realize_isNameF (by simpa using hPM) (by simpa using hQPM)).mpr h1,
      (realize_isNameF (by simpa using hPM) (by simpa using hQleM)).mpr h2,
      (realize_isNameF (by simpa using hPM) (by simpa using hQoneM)).mpr h3, ?_⟩
    rw [realize_reindex]
    have hEnv : (envCons ∅ ρ ∘
        fun | 0 => iP + 1 | 1 => iLe + 1 | 2 => 0
            | 3 => iQP + 1 | 4 => iQle + 1 | 5 => iQone + 1 | _ => 0) =
        envCons (ρ iP) (envCons (ρ iLe) (envCons ∅
          (envCons (ρ iQP) (envCons (ρ iQle) (envCons (ρ iQone) (fun _ => ∅)))))) := by
      funext n; rcases n with _ | _ | _ | _ | _ | _ | n <;> rfl
    rw [hEnv]
    let poset := mkForcingPosetOfRaw hPM hLeM (TransitiveModel.empty_mem M) hRaw
    exact (realize_forcesF poset (ZFFormula.isProperPosetF 0 1 2) (fun i => by
      rcases i with _ | _ | _ | i <;>
        [exact hQPM; exact hQleM; exact hQoneM; exact TransitiveModel.empty_mem M])).mpr hF

/-- First-order formula expressing `ρ iB = insert (ρ iOne) (niceNamePool M (ρ iP) (ρ iA))`. -/
def ZFFormula.isNicePoolInsertF (iP iA iOne iB : ℕ) : ZFFormula :=
  .ex (.and (isTcSingletonF (iA + 1) 0)
    (.all ((ZFFormula.mem 0 (iB + 2)).iff
      (.or (.eq 0 (iOne + 2))
        (.and (isNameF (iP + 2) 0)
          (ball 0 (bex 2 (bex (iP + 4) (isPair 1 0 2)))))))))

theorem realize_isNicePoolInsertF {M : Set ZFSet.{u}} [TransitiveModel M]
    {iP iA iOne iB : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ iP ∈ M) (hAM : ρ iA ∈ M) (hOneM : ρ iOne ∈ M) (hBM : ρ iB ∈ M) :
    Realize M (ZFFormula.isNicePoolInsertF iP iA iOne iB) ρ ↔
      ρ iB = insert (ρ iOne) (niceNamePool M (ρ iP) (ρ iA)) := by
  have hT := TransitiveModel.trans (M := M)
  unfold ZFFormula.isNicePoolInsertF
  rw [realize_ex]
  constructor
  · rintro ⟨T, hTM, hR⟩
    rw [realize_and, realize_isTcSingletonF (by simpa using hAM) hTM, realize_all] at hR
    obtain ⟨hTEq, hAll⟩ := hR
    simp only [envCons_zero, envCons_succ] at hTEq
    subst hTEq
    ext τ
    rw [ZFSet.mem_insert_iff, mem_niceNamePool hPM hAM]
    constructor
    · intro hτB
      have hτM := hT hBM hτB
      have hTτ := hAll τ hτM; rw [realize_iff] at hTτ
      have hI := hTτ.mp hτB
      rw [realize_or, realize_eq, realize_and] at hI
      rcases hI with hEq | ⟨hN, hSub⟩
      · exact Or.inl hEq
      · refine Or.inr ⟨hτM, fun pr hpr => ?_,
          (realize_isNameF (by simpa using hPM) hτM).mp hN⟩
        rw [realize_ball_of_transitive hT hτM] at hSub
        have hP := hSub pr hpr
        rw [realize_bex_of_transitive hT hTM] at hP
        obtain ⟨σ, hσT, hP2⟩ := hP
        rw [realize_bex_of_transitive hT (by simpa using hPM)] at hP2
        obtain ⟨p, hpP, hEq⟩ := hP2
        have hEq' : pr = ZFSet.pair σ p := (realize_isPair hT (by simpa using hT hτM hpr)).mp hEq
        exact hEq' ▸ ZFSet.pair_mem_prod.mpr ⟨hσT, hpP⟩
    · rintro (rfl | ⟨hτM, hτSub, hτN⟩)
      · have hT1 := hAll (ρ iOne) hOneM; rw [realize_iff] at hT1
        refine hT1.mpr ?_
        rw [realize_or, realize_eq]; exact Or.inl rfl
      · have hTτ := hAll τ hτM; rw [realize_iff] at hTτ
        refine hTτ.mpr ?_
        rw [realize_or, realize_and]
        refine Or.inr ⟨(realize_isNameF (by simpa using hPM) hτM).mpr hτN, ?_⟩
        rw [realize_ball_of_transitive hT hτM]
        intro pr hpr
        obtain ⟨σ, hσT, p, hpP, rfl⟩ := ZFSet.mem_prod.mp (hτSub hpr)
        rw [realize_bex_of_transitive hT hTM]
        refine ⟨σ, hσT, ?_⟩
        rw [realize_bex_of_transitive hT (by simpa using hPM)]
        exact ⟨p, hpP, (realize_isPair hT (by simpa using hT hτM hpr)).mpr rfl⟩
  · intro hEq
    have hTM : tc ({ρ iA} : ZFSet.{u}) ∈ M := tc_mem (TransitiveModel.singleton_mem hAM)
    refine ⟨tc ({ρ iA} : ZFSet.{u}), hTM, ?_⟩
    rw [realize_and, realize_isTcSingletonF (by simpa using hAM) hTM, realize_all]
    refine ⟨rfl, fun τ hτM => ?_⟩
    rw [realize_iff, realize_mem, realize_or, realize_eq, realize_and,
      realize_isNameF (by simpa using hPM) hτM, realize_ball_of_transitive hT hτM]
    simp only [envCons_zero, envCons_succ, hEq, ZFSet.mem_insert_iff, mem_niceNamePool hPM hAM]
    refine or_congr_right ⟨fun ⟨_, hSub, hN⟩ => ⟨hN, fun pr hpr => ?_⟩, fun ⟨hN, hSub⟩ =>
      ⟨hτM, fun pr hpr => ?_, hN⟩⟩
    · obtain ⟨σ, hσT, p, hpP, rfl⟩ := ZFSet.mem_prod.mp (hSub hpr)
      rw [realize_bex_of_transitive hT hTM]
      refine ⟨σ, hσT, ?_⟩
      rw [realize_bex_of_transitive hT (by simpa using hPM)]
      exact ⟨p, hpP, (realize_isPair hT (by simpa using hT hτM hpr)).mpr rfl⟩
    · have hP := hSub pr hpr
      rw [realize_bex_of_transitive hT hTM] at hP
      obtain ⟨σ, hσT, hP2⟩ := hP
      rw [realize_bex_of_transitive hT (by simpa using hPM)] at hP2
      obtain ⟨p, hpP, hPair⟩ := hP2
      have hPairEq : pr = ZFSet.pair σ p :=
        (realize_isPair hT (by simpa using hT hτM hpr)).mp hPair
      exact hPairEq ▸ ZFSet.pair_mem_prod.mpr ⟨hσT, hpP⟩

/-- Stage-`β` goodness predicate for the Laver-guided iteration with function `f`:
`f` is a function and `f(β)` is a triple `((QP, Qle), Qone)` of `P`-names forced by `∅` to be a
proper forcing poset over `(P, le)`. -/
def PFAStageGood (M : Set ZFSet.{u}) [TransitiveModel M] (f β P le : ZFSet.{u}) : Prop :=
  IsFunction f ∧ ∃ QP Qle Qone : ZFSet.{u},
    ZFSet.pair β (ZFSet.pair (ZFSet.pair QP Qle) Qone) ∈ f ∧
    IsGoodStageTriple M P le QP Qle Qone

/-- First-order formula expressing `PFAStageGood M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe)` AND extracting
the unique `(QP, Qle, Qone)` when it holds. -/
def ZFFormula.isPfaStageTripleF (if_ iβ iP iLe iQP iQle iQone : ℕ) : ZFFormula :=
  .and (isFunctionF if_)
    (.and (isGoodStageTripleF iP iLe iQP iQle iQone)
      (.ex (.and (isPair (iQP + 1) (iQle + 1) 0)
        (.ex (.and (isPair 1 (iQone + 2) 0) (pairMemF (iβ + 2) 0 (if_ + 2)))))))

theorem realize_isPfaStageTripleF {M : Set ZFSet.{u}} [TransitiveModel M]
    {if_ iβ iP iLe iQP iQle iQone : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hfM : ρ if_ ∈ M) (hPM : ρ iP ∈ M) (hLeM : ρ iLe ∈ M)
    (hQPM : ρ iQP ∈ M) (hQleM : ρ iQle ∈ M) (hQoneM : ρ iQone ∈ M) :
    Realize M (ZFFormula.isPfaStageTripleF if_ iβ iP iLe iQP iQle iQone) ρ ↔
      IsFunction (ρ if_) ∧
      ZFSet.pair (ρ iβ) (ZFSet.pair (ZFSet.pair (ρ iQP) (ρ iQle)) (ρ iQone)) ∈ ρ if_ ∧
      IsGoodStageTriple M (ρ iP) (ρ iLe) (ρ iQP) (ρ iQle) (ρ iQone) := by
  have hT := TransitiveModel.trans (M := M)
  unfold ZFFormula.isPfaStageTripleF
  rw [realize_and, realize_isFunctionF hfM, realize_and,
    realize_isGoodStageTripleF hPM hLeM hQPM hQleM hQoneM, realize_ex]
  refine and_congr_right fun _ => ?_
  constructor
  · rintro ⟨hG, w, hwM, hW, t, htM, hT', hIn⟩
    have hwEq : w = ZFSet.pair (ρ iQP) (ρ iQle) := (realize_isPair hT hwM).mp hW
    have htEq : t = ZFSet.pair w (ρ iQone) := (realize_isPair hT htM).mp hT'
    rw [realize_pairMemF (by simpa using hfM)] at hIn
    simp only [envCons_zero, envCons_succ, htEq, hwEq] at hIn
    exact ⟨hIn, hG⟩
  · rintro ⟨hIn, hG⟩
    have hwM : ZFSet.pair (ρ iQP) (ρ iQle) ∈ M := TransitiveModel.pair_mem hQPM hQleM
    have htM : ZFSet.pair (ZFSet.pair (ρ iQP) (ρ iQle)) (ρ iQone) ∈ M :=
      TransitiveModel.pair_mem hwM hQoneM
    refine ⟨hG, _, hwM, (realize_isPair hT hwM).mpr rfl, _, htM, (realize_isPair hT htM).mpr rfl,
      (realize_pairMemF (by simpa using hfM)).mpr hIn⟩

/-- Forced poset carrier name at stage `β` of the Laver-guided CS iteration `pfaIterSpec M κ f`. -/
def pfaStageQP (M : Set ZFSet.{u}) [TransitiveModel M] (f β P le : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in if h : PFAStageGood M f β P le then h.2.choose else trivQP

/-- Forced poset order name at stage `β` of the Laver-guided CS iteration `pfaIterSpec M κ f`. -/
def pfaStageQle (M : Set ZFSet.{u}) [TransitiveModel M] (f β P le : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in if h : PFAStageGood M f β P le then h.2.choose_spec.choose else trivQle

/-- Forced poset top-element name at stage `β` of `pfaIterSpec M κ f`. -/
def pfaStageQone (M : Set ZFSet.{u}) [TransitiveModel M] (f β P le : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if h : PFAStageGood M f β P le then h.2.choose_spec.choose_spec.choose else trivQone

/-- Ambient name pool at stage `β` of the Laver-guided CS iteration `pfaIterSpec M κ f`. -/
def pfaStageB (M : Set ZFSet.{u}) [TransitiveModel M] (f β P le : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if _ : PFAStageGood M f β P le then
    insert (pfaStageQone M f β P le) (niceNamePool M P (pfaStageQP M f β P le))
  else trivB

theorem pfaStageGood_eq {M : Set ZFSet.{u}} [TransitiveModel M]
    {f β P le QP Qle Qone : ZFSet.{u}}
    (hfFn : IsFunction f)
    (hMem : ZFSet.pair β (ZFSet.pair (ZFSet.pair QP Qle) Qone) ∈ f)
    (hGood : IsGoodStageTriple M P le QP Qle Qone) :
    pfaStageQP M f β P le = QP ∧ pfaStageQle M f β P le = Qle ∧
    pfaStageQone M f β P le = Qone ∧
    pfaStageB M f β P le = insert Qone (niceNamePool M P QP) := by
  have hG : PFAStageGood M f β P le := ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩
  have hSpec := hG.2.choose_spec.choose_spec.choose_spec
  have hTEq := hfFn.2 β _ _ hSpec.1 hMem
  obtain ⟨h12, h3⟩ := ZFSet.pair_inj.mp hTEq
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h12
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold pfaStageQP; simp only [hG, ↓reduceDIte]; exact h1
  · unfold pfaStageQle; simp only [hG, ↓reduceDIte]; exact h2
  · unfold pfaStageQone; simp only [hG, ↓reduceDIte]; exact h3
  · unfold pfaStageB pfaStageQP pfaStageQone; simp only [hG, ↓reduceDIte]
    exact congrArg₂ insert h3 (congrArg (niceNamePool M P) h1)

theorem pfaStageNotGood_eq {M : Set ZFSet.{u}} [TransitiveModel M] {f β P le : ZFSet.{u}}
    (hNot : ¬ PFAStageGood M f β P le) :
    pfaStageQP M f β P le = trivQP ∧ pfaStageQle M f β P le = trivQle ∧
    pfaStageQone M f β P le = trivQone ∧ pfaStageB M f β P le = trivB := by
  unfold pfaStageQP pfaStageQle pfaStageQone pfaStageB
  simp only [hNot, ↓reduceDIte, and_self]

private theorem triple_components_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {f β QP Qle Qone : ZFSet.{u}} (hfM : f ∈ M)
    (hMem : ZFSet.pair β (ZFSet.pair (ZFSet.pair QP Qle) Qone) ∈ f) :
    QP ∈ M ∧ Qle ∈ M ∧ Qone ∈ M := by
  have htM := oca_snd_mem_of_pair_mem (TransitiveModel.trans hfM hMem)
  have hwM := oca_fst_mem_of_pair_mem htM
  exact ⟨oca_fst_mem_of_pair_mem hwM, oca_snd_mem_of_pair_mem hwM, oca_snd_mem_of_pair_mem htM⟩

theorem pfaStageB_def {M : Set ZFSet.{u}} [TransitiveModel M]
    {f : ZFSet.{u}} (hfM : f ∈ M) :
    DefinablePred M (fun ρ => ρ 3 = pfaStageB M f (ρ 0) (ρ 1) (ρ 2)) := by
  let params : ℕ → ZFSet.{u} := fun | 0 => f | _ => trivB
  let φ : ZFFormula :=
    .or (.ex (.ex (.ex (.and (ZFFormula.isPfaStageTripleF 4 3 5 7 2 1 0)
          (ZFFormula.isNicePoolInsertF 5 2 0 9)))))
      (.and (.not (.ex (.ex (.ex (ZFFormula.isPfaStageTripleF 4 3 5 7 2 1 0)))))
        (.eq 6 3))
  refine ⟨φ, params, fun i => by cases i <;> [exact hfM; exact trivB_mem], fun ρ hρ => ?_⟩
  have hfI : interleave ρ params 1 = f := by
    change interleave ρ params (2 * 0 + 1) = _; rw [interleave_odd]; rfl
  have hTI : interleave ρ params 3 = trivB := by
    change interleave ρ params (2 * 1 + 1) = _; rw [interleave_odd]; rfl
  have h0I : interleave ρ params 0 = ρ 0 := interleave_even ρ params 0
  have h2I : interleave ρ params 2 = ρ 1 := interleave_even ρ params 1
  have h4I : interleave ρ params 4 = ρ 2 := interleave_even ρ params 2
  have h6I : interleave ρ params 6 = ρ 3 := interleave_even ρ params 3
  have hGoodIff :
      Realize M (.ex (.ex (.ex (ZFFormula.isPfaStageTripleF 4 3 5 7 2 1 0))))
        (interleave ρ params) ↔ PFAStageGood M f (ρ 0) (ρ 1) (ρ 2) := by
    simp only [realize_ex]
    constructor
    · rintro ⟨QP, hQPM, Qle, hQleM, Qone, hQoneM, hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa [hfI] using hfM)
        (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2)
        hQPM hQleM hQoneM).mp hR
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I] at hR'
      exact ⟨hR'.1, QP, Qle, Qone, hR'.2.1, hR'.2.2⟩
    · rintro ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩
      obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
      refine ⟨QP, h1, Qle, h2, Qone, h3,
        (realize_isPfaStageTripleF (by simpa [hfI] using hfM)
          (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2) h1 h2 h3).mpr ?_⟩
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I]
      exact ⟨hfFn, hMem, hGood⟩
  rw [realize_or, realize_and, realize_not, hGoodIff, realize_eq, h6I, hTI]
  simp only [realize_ex]
  by_cases hG : PFAStageGood M f (ρ 0) (ρ 1) (ρ 2)
  · simp only [hG, not_true_eq_false, false_and, or_false]
    obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
    obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
    rw [(pfaStageGood_eq hfFn hMem hGood).2.2.2]
    constructor
    · intro hEq
      refine ⟨QP, h1, Qle, h2, Qone, h3, ?_⟩
      rw [realize_and, realize_isPfaStageTripleF (by simpa [hfI] using hfM)
        (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2) h1 h2 h3,
        realize_isNicePoolInsertF (by simpa [h2I] using hρ 1) h1 h3 (by simpa [h6I] using hρ 3)]
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I, h6I]
      exact ⟨⟨hfFn, hMem, hGood⟩, hEq⟩
    · rintro ⟨QP', h1', Qle', h2', Qone', h3', hR⟩
      rw [realize_and, realize_isPfaStageTripleF (by simpa [hfI] using hfM)
        (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2) h1' h2' h3',
        realize_isNicePoolInsertF (by simpa [h2I] using hρ 1) h1' h3'
          (by simpa [h6I] using hρ 3)] at hR
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I, h6I] at hR
      have hTEq := hfFn.2 (ρ 0) _ _ hR.1.2.1 hMem
      obtain ⟨h12, hEq3⟩ := ZFSet.pair_inj.mp hTEq
      obtain ⟨hEq1, _⟩ := ZFSet.pair_inj.mp h12
      rw [hR.2, hEq1, hEq3]
  · rw [(pfaStageNotGood_eq hG).2.2.2]
    simp only [hG, not_false_eq_true, true_and]
    constructor
    · intro hEq; exact Or.inr hEq
    · rintro (⟨QP', h1', Qle', h2', Qone', h3', hR⟩ | hEq)
      · exfalso; apply hG
        rw [realize_and, realize_isPfaStageTripleF (by simpa [hfI] using hfM)
          (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2) h1' h2' h3'] at hR
        simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I] at hR
        exact ⟨hR.1.1, QP', Qle', Qone', hR.1.2.1, hR.1.2.2⟩
      · exact hEq

theorem pfaStageQP_def {M : Set ZFSet.{u}} [TransitiveModel M]
    {f : ZFSet.{u}} (hfM : f ∈ M) :
    DefinablePred M (fun ρ => ρ 3 = pfaStageQP M f (ρ 0) (ρ 1) (ρ 2)) := by
  let params : ℕ → ZFSet.{u} := fun | 0 => f | _ => trivQP
  let φ : ZFFormula :=
    .or (.ex (.ex (ZFFormula.isPfaStageTripleF 3 2 4 6 8 1 0)))
      (.and (.not (.ex (.ex (.ex (ZFFormula.isPfaStageTripleF 4 3 5 7 2 1 0)))))
        (.eq 6 3))
  refine ⟨φ, params, fun i => by cases i <;> [exact hfM; exact trivQP_mem], fun ρ hρ => ?_⟩
  have hfI : interleave ρ params 1 = f := by
    change interleave ρ params (2 * 0 + 1) = _; rw [interleave_odd]; rfl
  have hTI : interleave ρ params 3 = trivQP := by
    change interleave ρ params (2 * 1 + 1) = _; rw [interleave_odd]; rfl
  have h0I : interleave ρ params 0 = ρ 0 := interleave_even ρ params 0
  have h2I : interleave ρ params 2 = ρ 1 := interleave_even ρ params 1
  have h4I : interleave ρ params 4 = ρ 2 := interleave_even ρ params 2
  have h6I : interleave ρ params 6 = ρ 3 := interleave_even ρ params 3
  have hGoodIff :
      Realize M (.ex (.ex (.ex (ZFFormula.isPfaStageTripleF 4 3 5 7 2 1 0))))
        (interleave ρ params) ↔ PFAStageGood M f (ρ 0) (ρ 1) (ρ 2) := by
    simp only [realize_ex]
    constructor
    · rintro ⟨QP, hQPM, Qle, hQleM, Qone, hQoneM, hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa [hfI] using hfM)
        (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2)
        hQPM hQleM hQoneM).mp hR
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I] at hR'
      exact ⟨hR'.1, QP, Qle, Qone, hR'.2.1, hR'.2.2⟩
    · rintro ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩
      obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
      refine ⟨QP, h1, Qle, h2, Qone, h3,
        (realize_isPfaStageTripleF (by simpa [hfI] using hfM)
          (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2) h1 h2 h3).mpr ?_⟩
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I]
      exact ⟨hfFn, hMem, hGood⟩
  rw [realize_or, realize_and, realize_not, hGoodIff, realize_eq, h6I, hTI]
  simp only [realize_ex]
  by_cases hG : PFAStageGood M f (ρ 0) (ρ 1) (ρ 2)
  · simp only [hG, not_true_eq_false, false_and, or_false]
    obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
    obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
    rw [(pfaStageGood_eq hfFn hMem hGood).1]
    constructor
    · intro hEq
      refine ⟨Qle, h2, Qone, h3,
        (realize_isPfaStageTripleF (by simpa [hfI] using hfM)
          (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2)
          (by simpa [h6I] using hρ 3) h2 h3).mpr ?_⟩
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I, h6I, hEq]
      exact ⟨hfFn, hMem, hGood⟩
    · rintro ⟨Qle', h2', Qone', h3', hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa [hfI] using hfM)
        (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2)
        (by simpa [h6I] using hρ 3) h2' h3').mp hR
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I, h6I] at hR'
      have hTEq := hfFn.2 (ρ 0) _ _ hR'.2.1 hMem
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hTEq).1).1
  · rw [(pfaStageNotGood_eq hG).1]
    simp only [hG, not_false_eq_true, true_and]
    constructor
    · intro hEq; exact Or.inr hEq
    · rintro (⟨Qle', h2', Qone', h3', hR⟩ | hEq)
      · exfalso; apply hG
        have hR' := (realize_isPfaStageTripleF (by simpa [hfI] using hfM)
          (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2)
          (by simpa [h6I] using hρ 3) h2' h3').mp hR
        simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I, h6I] at hR'
        exact ⟨hR'.1, ρ 3, Qle', Qone', hR'.2.1, hR'.2.2⟩
      · exact hEq

theorem pfaStageQle_def {M : Set ZFSet.{u}} [TransitiveModel M]
    {f : ZFSet.{u}} (hfM : f ∈ M) :
    DefinablePred M (fun ρ => ρ 3 = pfaStageQle M f (ρ 0) (ρ 1) (ρ 2)) := by
  let params : ℕ → ZFSet.{u} := fun | 0 => f | _ => trivQle
  let φ : ZFFormula :=
    .or (.ex (.ex (ZFFormula.isPfaStageTripleF 3 2 4 6 1 8 0)))
      (.and (.not (.ex (.ex (.ex (ZFFormula.isPfaStageTripleF 4 3 5 7 2 1 0)))))
        (.eq 6 3))
  refine ⟨φ, params, fun i => by cases i <;> [exact hfM; exact trivQle_mem], fun ρ hρ => ?_⟩
  have hfI : interleave ρ params 1 = f := by
    change interleave ρ params (2 * 0 + 1) = _; rw [interleave_odd]; rfl
  have hTI : interleave ρ params 3 = trivQle := by
    change interleave ρ params (2 * 1 + 1) = _; rw [interleave_odd]; rfl
  have h0I : interleave ρ params 0 = ρ 0 := interleave_even ρ params 0
  have h2I : interleave ρ params 2 = ρ 1 := interleave_even ρ params 1
  have h4I : interleave ρ params 4 = ρ 2 := interleave_even ρ params 2
  have h6I : interleave ρ params 6 = ρ 3 := interleave_even ρ params 3
  have hGoodIff :
      Realize M (.ex (.ex (.ex (ZFFormula.isPfaStageTripleF 4 3 5 7 2 1 0))))
        (interleave ρ params) ↔ PFAStageGood M f (ρ 0) (ρ 1) (ρ 2) := by
    simp only [realize_ex]
    constructor
    · rintro ⟨QP, hQPM, Qle, hQleM, Qone, hQoneM, hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa [hfI] using hfM)
        (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2)
        hQPM hQleM hQoneM).mp hR
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I] at hR'
      exact ⟨hR'.1, QP, Qle, Qone, hR'.2.1, hR'.2.2⟩
    · rintro ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩
      obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
      refine ⟨QP, h1, Qle, h2, Qone, h3,
        (realize_isPfaStageTripleF (by simpa [hfI] using hfM)
          (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2) h1 h2 h3).mpr ?_⟩
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I]
      exact ⟨hfFn, hMem, hGood⟩
  rw [realize_or, realize_and, realize_not, hGoodIff, realize_eq, h6I, hTI]
  simp only [realize_ex]
  by_cases hG : PFAStageGood M f (ρ 0) (ρ 1) (ρ 2)
  · simp only [hG, not_true_eq_false, false_and, or_false]
    obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
    obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
    rw [(pfaStageGood_eq hfFn hMem hGood).2.1]
    constructor
    · intro hEq
      refine ⟨QP, h1, Qone, h3,
        (realize_isPfaStageTripleF (by simpa [hfI] using hfM)
          (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2)
          h1 (by simpa [h6I] using hρ 3) h3).mpr ?_⟩
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I, h6I, hEq]
      exact ⟨hfFn, hMem, hGood⟩
    · rintro ⟨QP', h1', Qone', h3', hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa [hfI] using hfM)
        (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2)
        h1' (by simpa [h6I] using hρ 3) h3').mp hR
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I, h6I] at hR'
      have hTEq := hfFn.2 (ρ 0) _ _ hR'.2.1 hMem
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hTEq).1).2
  · rw [(pfaStageNotGood_eq hG).2.1]
    simp only [hG, not_false_eq_true, true_and]
    constructor
    · intro hEq; exact Or.inr hEq
    · rintro (⟨QP', h1', Qone', h3', hR⟩ | hEq)
      · exfalso; apply hG
        have hR' := (realize_isPfaStageTripleF (by simpa [hfI] using hfM)
          (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2)
          h1' (by simpa [h6I] using hρ 3) h3').mp hR
        simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I, h6I] at hR'
        exact ⟨hR'.1, QP', ρ 3, Qone', hR'.2.1, hR'.2.2⟩
      · exact hEq

theorem forcingPoset_ext {M : Set ZFSet.{u}} [TransitiveModel M]
    {P Q : ForcingPoset M} (hP : P.P = Q.P) (hLe : P.le = Q.le) (hOne : P.one = Q.one) :
    P = Q := by
  cases P; cases Q; simp only at hP hLe hOne; subst hP; subst hLe; subst hOne; rfl

/-- The Laver-guided countable-support iteration specification `pfaIterSpec M κ f : CSIterSpec M κ`,
defined uniformly for ANY `CTM` `M`, ordinal `κ ∈ M`, and parameter `f ∈ M`. -/
def pfaIterSpec (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier) :
    CSIterSpec M κ where
  κ_mem := hκM
  κ_ord := hκOrd
  stageB := pfaStageB M.carrier f
  stageQP := pfaStageQP M.carrier f
  stageQle := pfaStageQle M.carrier f
  stageQone := pfaStageQone M.carrier f
  stageB_mem := fun β P le _ hPM _ => by
    have : TransitiveModel M.carrier := M.model
    by_cases hG : PFAStageGood M.carrier f β P le
    · obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
      obtain ⟨h1, _, h3⟩ := triple_components_mem hfM hMem
      rw [(pfaStageGood_eq hfFn hMem hGood).2.2.2]
      exact TransitiveModel.insert_mem h3 (niceNamePool_mem hPM h1)
    · rw [(pfaStageNotGood_eq hG).2.2.2]; exact trivB_mem
  stageQP_mem := fun β P le _ _ _ => by
    have : TransitiveModel M.carrier := M.model
    by_cases hG : PFAStageGood M.carrier f β P le
    · obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
      rw [(pfaStageGood_eq hfFn hMem hGood).1]
      exact (triple_components_mem hfM hMem).1
    · rw [(pfaStageNotGood_eq hG).1]; exact trivQP_mem
  stageQle_mem := fun β P le _ _ _ => by
    have : TransitiveModel M.carrier := M.model
    by_cases hG : PFAStageGood M.carrier f β P le
    · obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
      rw [(pfaStageGood_eq hfFn hMem hGood).2.1]
      exact (triple_components_mem hfM hMem).2.1
    · rw [(pfaStageNotGood_eq hG).2.1]; exact trivQle_mem
  stageQone_mem := fun β P le _ _ _ => by
    have : TransitiveModel M.carrier := M.model
    by_cases hG : PFAStageGood M.carrier f β P le
    · obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
      rw [(pfaStageGood_eq hfFn hMem hGood).2.2.1]
      exact (triple_components_mem hfM hMem).2.2
    · rw [(pfaStageNotGood_eq hG).2.2.1]; exact TransitiveModel.empty_mem M.carrier
  stageB_def := haveI : TransitiveModel M.carrier := M.model; pfaStageB_def hfM
  stageQP_def := haveI : TransitiveModel M.carrier := M.model; pfaStageQP_def hfM
  stageQle_def := haveI : TransitiveModel M.carrier := M.model; pfaStageQle_def hfM
  stage_forced := fun β _ P hOne => by
    have : TransitiveModel M.carrier := M.model
    by_cases hG : PFAStageGood M.carrier f β P.P P.le
    · obtain ⟨hfFn, QP, Qle, Qone, hMem, _, _, hRaw, hN1, hN2, hN3, hF⟩ := hG
      obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
      have hEqs := pfaStageGood_eq hfFn hMem ⟨P.P_mem, P.le_mem, hRaw, hN1, hN2, hN3, hF⟩
      have hPEq : mkForcingPosetOfRaw P.P_mem P.le_mem (TransitiveModel.empty_mem M.carrier) hRaw =
          P := forcingPoset_ext rfl rfl hOne.symm
      have hF' : Forces P (ZFFormula.isProperPosetF 0 1 2) ∅
          (envCons QP (envCons Qle (envCons Qone (fun _ => ∅)))) := hPEq ▸ hF
      let Q : ForcedPosetData M P := {
        B := insert Qone (niceNamePool M.carrier P.P QP)
        qP := QP
        qLe := Qle
        qOne := Qone
        B_mem := TransitiveModel.insert_mem h3 (niceNamePool_mem P.P_mem h1)
        Q_P_mem := h1
        Q_le_mem := h2
        Q_one_mem := h3
        B_names := fun τ hτ => (ZFSet.mem_insert_iff.mp hτ).elim (fun h => h ▸ hN3)
          (fun h => ((mem_niceNamePool P.P_mem h1).mp h).2.2)
        Q_P_name := hN1
        Q_le_name := hN2
        Q_one_name := hN3
        Q_one_mem_B := ZFSet.mem_insert_iff.mpr (Or.inl rfl)
        evalPoset := fun {G} hG' => by
          let MG := (M.extend P hG').carrier
          have : TransitiveModel MG := (M.extend P hG').model
          have h0G : (∅ : ZFSet.{u}) ∈ G := hOne ▸ hG'.one_mem
          let ρN := envCons QP (envCons Qle (envCons Qone (fun _ => ∅)))
          have hReal : Realize MG (ZFFormula.isProperPosetF 0 1 2) (val G ∘ ρN) :=
            (truth_lemma hG' (ZFFormula.isProperPosetF 0 1 2)
              (fun i => by rcases i with _ | _ | _ | i <;>
                [exact h1; exact h2; exact h3; exact TransitiveModel.empty_mem M.carrier])
              (fun i => by rcases i with _ | _ | _ | i <;>
                [exact hN1; exact hN2; exact hN3; exact isName_empty P.P])).mpr ⟨∅, h0G, hF'⟩
          have hV1 : val G QP ∈ MG := ⟨QP, h1, hN1, rfl⟩
          have hV2 : val G Qle ∈ MG := ⟨Qle, h2, hN2, rfl⟩
          have hV3 : val G Qone ∈ MG := ⟨Qone, h3, hN3, rfl⟩
          obtain ⟨hRawQ, _⟩ := (realize_isProperPosetF (iP := 0) (ile := 1) (ione := 2)
            (ρ := val G ∘ ρN) hV1 hV2 hV3).mp hReal
          exact ⟨mkForcingPosetOfRaw hV1 hV2 hV3 hRawQ, rfl, rfl, rfl⟩
        B_full := fun r hrP σ hσM hσN hrMem => by
          obtain ⟨τ, hτP, hEq⟩ := niceNamePool_full M P h1 hN1 r hrP σ hσM hσN hrMem
          exact ⟨τ, ZFSet.mem_insert_iff.mpr (Or.inr hτP), hEq⟩
      }
      exact ⟨Q, hEqs.2.2.2.symm, hEqs.1.symm, hEqs.2.1.symm, hEqs.2.2.1.symm⟩
    · obtain ⟨Q, hB, hQP, hQle, hQone, _⟩ := trivForcedPosetData M P hOne
      have hEqs := pfaStageNotGood_eq hG
      exact ⟨Q, hB.trans hEqs.2.2.2.symm, hQP.trans hEqs.1.symm, hQle.trans hEqs.2.1.symm,
        hQone.trans hEqs.2.2.1.symm⟩

/-- The length-`κ` Laver-guided countable-support proper forcing poset `P_κ`. -/
def pfaIterPoset (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier) :
    ForcingPoset M.carrier :=
  csIterPoset M (pfaIterSpec M hκM hκOrd hfM) (ZFSet.mem_insert κ κ)

/-- Every stage iterand of `pfaIterSpec M κ f` is forced to be proper! -/
theorem pfaIterSpec_allProper (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier) :
    CSIterAllProper M (pfaIterSpec M hκM hκOrd hfM) := by
  have : TransitiveModel M.carrier := M.model
  let spec := pfaIterSpec M hκM hκOrd hfM
  intro β hβ G hG
  let Pβ := csIterPoset M spec (ZFSet.mem_insert_of_mem κ hβ)
  let Q := csIterStageQ M spec hβ
  let MG := (M.extend Pβ hG).carrier
  have : TransitiveModel MG := (M.extend Pβ hG).model
  have h0G : (∅ : ZFSet.{u}) ∈ G := hG.one_mem
  by_cases hGood : PFAStageGood M.carrier f β Pβ.P Pβ.le
  · obtain ⟨hfFn, QP, Qle, Qone, hMem, _, _, hRaw, hN1, hN2, hN3, hF⟩ := hGood
    obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
    have hEqs := pfaStageGood_eq hfFn hMem ⟨Pβ.P_mem, Pβ.le_mem, hRaw, hN1, hN2, hN3, hF⟩
    have hPEq : mkForcingPosetOfRaw Pβ.P_mem Pβ.le_mem (TransitiveModel.empty_mem M.carrier) hRaw =
        Pβ := forcingPoset_ext rfl rfl rfl
    have hF' : Forces Pβ (ZFFormula.isProperPosetF 0 1 2) ∅
        (envCons QP (envCons Qle (envCons Qone (fun _ => ∅)))) := hPEq ▸ hF
    let ρN := envCons QP (envCons Qle (envCons Qone (fun _ => ∅)))
    have hReal : Realize MG (ZFFormula.isProperPosetF 0 1 2) (val G ∘ ρN) :=
      (truth_lemma hG (ZFFormula.isProperPosetF 0 1 2)
        (fun i => by rcases i with _ | _ | _ | i <;>
          [exact h1; exact h2; exact h3; exact TransitiveModel.empty_mem M.carrier])
        (fun i => by rcases i with _ | _ | _ | i <;>
          [exact hN1; exact hN2; exact hN3; exact isName_empty Pβ.P])).mpr ⟨∅, h0G, hF'⟩
    have hV1 : val G QP ∈ MG := ⟨QP, h1, hN1, rfl⟩
    have hV2 : val G Qle ∈ MG := ⟨Qle, h2, hN2, rfl⟩
    have hV3 : val G Qone ∈ MG := ⟨Qone, h3, hN3, rfl⟩
    obtain ⟨hRawQ, hPropQ⟩ := (realize_isProperPosetF (iP := 0) (ile := 1) (ione := 2)
      (ρ := val G ∘ ρN) hV1 hV2 hV3).mp hReal
    have hQEq : Q.eval hG = mkForcingPosetOfRaw hV1 hV2 hV3 hRawQ := by
      have hP : (Q.eval hG).P = val G QP := by
        rw [Q.eval_P hG, csIterStageQ_QP]; exact congrArg (val G) hEqs.1
      have hL : (Q.eval hG).le = val G Qle := by
        rw [Q.eval_le hG, csIterStageQ_Qle]; exact congrArg (val G) hEqs.2.1
      have hO : (Q.eval hG).one = val G Qone := by
        rw [Q.eval_one hG, csIterStageQ_Qone]; exact congrArg (val G) hEqs.2.2.1
      exact forcingPoset_ext hP hL hO
    rwa [hQEq]
  · have hEqs := pfaStageNotGood_eq hGood
    refine isProperIn_of_hasCCC (Q.eval hG) fun A hAM hAAnti => ?_
    have hASub : A ⊆ {∅} := by
      have h1 := hAAnti.1
      rw [Q.eval_P hG, csIterStageQ_QP] at h1
      have h2 : A ⊆ val G trivQP := (congrArg (val G) hEqs.1) ▸ h1
      unfold trivQP at h2
      rwa [val_check h0G {∅}] at h2
    exact isCountableIn_of_subset hAM
      (TransitiveModel.singleton_mem (TransitiveModel.empty_mem MG)) hASub
      (isCountableIn_of_isFiniteIn (TransitiveModel.singleton_mem (TransitiveModel.empty_mem MG))
        (by have hEq : ({∅} : ZFSet.{u}) = insert ∅ ∅ := by ext z; simp
            rw [hEq]; exact isFiniteIn_insert (TransitiveModel.empty_mem MG)
              (TransitiveModel.empty_mem MG) isFiniteIn_empty))

/-- The length-`κ` Laver-guided CS iteration `pfaIterPoset` is proper in `M`! -/
theorem pfaIterPoset_isProper (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier) :
    IsProperIn M.carrier (pfaIterPoset M hκM hκOrd hfM) :=
  csIter_isProper (pfaIterSpec M hκM hκOrd hfM) (pfaIterSpec_allProper M hκM hκOrd hfM)

/-- Every generic extension by `pfaIterPoset` preserves `ω₁^M`! -/
theorem pfaIterPoset_preserves_aleph1 (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (pfaIterPoset M hκM hκOrd hfM) G) :
    aleph1In (M.extend (pfaIterPoset M hκM hκOrd hfM) hG).carrier = aleph1In M.carrier :=
  csIter_preserves_aleph1 (pfaIterSpec M hκM hκOrd hfM)
    (pfaIterSpec_allProper M hκM hκOrd hfM) hG

/-! ### Part 3C: `V_κ^M` Bounds and `κ`-cc for Supercompact `κ` -/

/-- When `κ` is supercompact in `M` and `f : κ → V_κ^M`, every proper initial stage
`(P_α, le_α)` (`α ∈ κ`) belongs to `V_κ^M`! -/
theorem pfaIter_stage_mem_vStageIn (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfM : f ∈ M.carrier)
    (hfFunc : ZFSet.IsFunc κ (vStageIn M.carrier κ) f) :
    ∀ α ∈ κ, csIterP M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) α ∈ vStageIn M.carrier κ ∧
      csIterLe M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) α ∈ vStageIn M.carrier κ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hκM : κ ∈ M.carrier := hSC.1
  have hWκ : ZFSet.omega.{u} ∈ κ := hSC.2.1
  have hκReg : IsRegularCardinalIn M.carrier κ := hSC.2.2.1
  have hκCard : IsCardinalIn M.carrier κ := hκReg.1
  have hκOrd : ZFSet.IsOrdinal κ := hκCard.1
  let spec := pfaIterSpec M hκM hκOrd hfM
  intro α
  induction α using ZFSet.inductionOn with
  | h α ih =>
    intro hακ
    have hαM : α ∈ M.carrier := hTrans hκM hακ
    have hαV : α ∈ vStageIn M.carrier κ :=
      (mem_vStageIn_iff hκM hκOrd).mpr ⟨hαM, ZFSet.rank_lt_of_mem hακ⟩
    -- First show `U_α := ⋃ { stageB β P_β le_β | β ∈ α } ∈ vStageIn M κ`.
    let gr := wfRecGraph (csIterStep M spec) α
    have hgrM : gr ∈ M.carrier :=
      wfRecGraph_mem (fun _ ha _ hr => csIterStep_mem spec ha hr) (definable3_csIterStep spec) hαM
    have hgrFn : IsFunction gr :=
      ⟨fun pr hpr => let ⟨β, _, hEq⟩ := mem_wfRecGraph.mp hpr; ⟨β, _, hEq⟩,
       fun x y₁ y₂ h1 h2 => by
         obtain ⟨_, _, hE1⟩ := mem_wfRecGraph.mp h1
         obtain ⟨_, _, hE2⟩ := mem_wfRecGraph.mp h2
         obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
         obtain ⟨hEqX, hEqY⟩ := ZFSet.pair_inj.mp hE2
         rw [hEqY, hEqX]⟩
    obtain ⟨U, hUM, hUSpec⟩ := exists_csIterStepU spec hαM hgrM
    -- Build `Fam := { stageB β P_β le_β | β ∈ α } ⊆ V_κ^M`, show `|Fam| ≤ |α| < κ`, hence
    -- `Fam ∈ V_κ^M`, hence `U = ⋃ Fam ∈ V_κ^M`!
    have hNe := TransitiveModel.nonempty (M := M.carrier)
    have hStageBAtDef : Definable2 M.carrier (fun β B =>
        ∃ Pβ ∈ M.carrier, ∃ leβ ∈ M.carrier,
          ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ gr ∧ B = spec.stageB β Pβ leβ) :=
      (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex
        (((Delta0Pred.isPair hTrans hNe 2 1 0).toDefinable.and
          (Delta0Pred.pair_mem_const hTrans hNe hgrM 3 0).toDefinable).and
          (spec.stageB_def.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | _ => 4)))))).of_iff
        fun ρ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
          refine exists_congr fun Pβ => and_congr_right fun h1 =>
            exists_congr fun leβ => and_congr_right fun h2 => ?_
          exact ⟨fun ⟨pr, _, ⟨hEqPr, hIn⟩, hEq⟩ => ⟨hEqPr ▸ hIn, hEq⟩,
            fun ⟨hIn, hEq⟩ => ⟨ZFSet.pair Pβ leβ, TransitiveModel.pair_mem h1 h2, ⟨rfl, hIn⟩, hEq⟩⟩
    let Fam := ZFSet.sep (fun B => ∃ β ∈ α, ∃ Pβ ∈ M.carrier, ∃ leβ ∈ M.carrier,
        ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ gr ∧ B = spec.stageB β Pβ leβ)
      (TransitiveModel.powersetIn M.carrier U)
    have hFamM : Fam ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((DefinablePred.bex_const hTrans hαM hStageBAtDef).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) (TransitiveModel.powersetIn_mem hUM)
    have hBAtV : ∀ β ∈ α,
        spec.stageB β (csIterP M spec β) (csIterLe M spec β) ∈ vStageIn M.carrier κ := by
      intro β hβα
      have hβκ : β ∈ κ := hκOrd.isTransitive.mem_trans hβα hακ
      have hPV : csIterP M spec β ∈ vStageIn M.carrier κ := (ih β hβα hβκ).1
      by_cases hG : PFAStageGood M.carrier f β (csIterP M spec β) (csIterLe M spec β)
      · obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
        rw [show spec.stageB β _ _ = insert Qone (niceNamePool M.carrier (csIterP M spec β) QP)
          from (pfaStageGood_eq hfFn hMem hGood).2.2.2]
        have htV : ZFSet.pair (ZFSet.pair QP Qle) Qone ∈ vStageIn M.carrier κ :=
          (ZFSet.pair_mem_prod.mp (hfFunc.1 hMem)).2
        have hwV : ZFSet.pair QP Qle ∈ vStageIn M.carrier κ :=
          vStageIn_trans hκM hκOrd (vStageIn_trans hκM hκOrd htV (ZFSet.mem_pair.mpr (Or.inl rfl)))
            (ZFSet.mem_singleton.mpr rfl)
        have hQPV : QP ∈ vStageIn M.carrier κ :=
          vStageIn_trans hκM hκOrd (vStageIn_trans hκM hκOrd hwV (ZFSet.mem_pair.mpr (Or.inl rfl)))
            (ZFSet.mem_singleton.mpr rfl)
        have hQoneV : Qone ∈ vStageIn M.carrier κ :=
          vStageIn_trans hκM hκOrd (vStageIn_trans hκM hκOrd htV (ZFSet.mem_pair.mpr (Or.inr rfl)))
            (ZFSet.mem_pair.mpr (Or.inr rfl))
        exact insert_mem_vStageIn hκM hWκ hκCard hQoneV
          (niceNamePool_mem_vStageIn hκM hWκ hκCard hPV hQPV)
      · rw [show spec.stageB β _ _ = trivB from (pfaStageNotGood_eq hG).2.2.2]
        exact singleton_mem_vStageIn hκM hWκ hκCard (empty_mem_vStageIn hκM hWκ hκOrd)
    have hGrEq : ∀ β ∈ α, ∀ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ gr →
        Pβ = csIterP M spec β ∧ leβ = csIterLe M spec β := by
      intro β _ Pβ leβ hIn
      obtain ⟨_, _, hEq⟩ := mem_wfRecGraph.mp hIn
      obtain ⟨rfl, hPrEq⟩ := ZFSet.pair_inj.mp hEq
      exact ZFSet.pair_inj.mp (hPrEq.trans (wfRec_csIterStep M spec β))
    have hFamSubV : Fam ⊆ vStageIn M.carrier κ := fun B hB => by
      obtain ⟨_, β, hβα, Pβ, _, leβ, _, hIn, rfl⟩ := ZFSet.mem_sep.mp hB
      obtain ⟨rfl, rfl⟩ := hGrEq β hβα Pβ leβ hIn
      exact hBAtV β hβα
    have hFamSmall : ∃ μ ∈ κ, HasInjectionIn M.carrier Fam μ := by
      let g := ZFSet.sep (fun pr => ∃ β ∈ α, ∃ B ∈ Fam, pr = ZFSet.pair β B ∧
          ∃ Pβ ∈ M.carrier, ∃ leβ ∈ M.carrier,
            ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ gr ∧ B = spec.stageB β Pβ leβ)
        (ZFSet.prod α Fam)
      have hgM : g ∈ M.carrier := TransitiveModel.sep_mem_of_definable
        ((DefinablePred.bex_const hTrans hαM (DefinablePred.bex_const hTrans hFamM
          ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
            (hStageBAtDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ])
        (TransitiveModel.prod_mem hαM hFamM)
      have hSurj : HasSurjectionIn M.carrier α Fam := by
        refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun β hβα => ?_⟩, fun B hB => ?_⟩
        · have hβM := hTrans hαM hβα
          have hPβM := csIterP_mem spec hβM
          have hLeβM := csIterLe_mem spec hβM
          have hGrIn : ZFSet.pair β (ZFSet.pair (csIterP M spec β) (csIterLe M spec β)) ∈ gr :=
            (pair_mem_wfRecGraph_csIter spec).mpr ⟨hβα, rfl, rfl⟩
          let Bβ := spec.stageB β (csIterP M spec β) (csIterLe M spec β)
          have hBβM : Bβ ∈ M.carrier := spec.stageB_mem β _ _ hβM hPβM hLeβM
          have hBβSubU : Bβ ⊆ U := fun x hx =>
            (hUSpec x).mpr ⟨hgrFn, β, hβα, _, _, hGrIn, hx⟩
          have hBβFam : Bβ ∈ Fam := ZFSet.mem_sep.mpr
            ⟨(TransitiveModel.mem_powersetIn hUM).mpr ⟨hBβM, hBβSubU⟩,
             β, hβα, _, hPβM, _, hLeβM, hGrIn, rfl⟩
          refine ⟨Bβ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβα, hBβFam⟩,
            β, hβα, Bβ, hBβFam, rfl, _, hPβM, _, hLeβM, hGrIn, rfl⟩, fun B' hB' => ?_⟩
          obtain ⟨_, _, _, _, _, hp, Pβ', _, leβ', _, hIn', hEq'⟩ := ZFSet.mem_sep.mp hB'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          obtain ⟨rfl, rfl⟩ := hGrEq β hβα Pβ' leβ' hIn'
          exact hEq'
        · obtain ⟨_, β, hβα, Pβ, h1, leβ, h2, hIn, hEq⟩ := ZFSet.mem_sep.mp hB
          exact ⟨β, hβα, ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hβα, hB⟩, β, hβα, B, hB, rfl, Pβ, h1, leβ, h2, hIn, hEq⟩⟩
      exact ⟨α, hακ, hasInjectionIn_of_hasSurjectionIn hFamM hαM hSurj⟩
    have hFamV : Fam ∈ vStageIn M.carrier κ :=
      mem_vStageIn_of_subset_and_small hκM hWκ hκReg hFamM hFamSubV hFamSmall
    have hUSubUnion : U ⊆ ZFSet.sUnion Fam := fun x hxU => by
      obtain ⟨_, β, hβα, Pβ, leβ, hIn, hxB⟩ := (hUSpec x).mp hxU
      obtain ⟨rfl, rfl⟩ := hGrEq β hβα Pβ leβ hIn
      have hβM := hTrans hαM hβα
      have hPβM := csIterP_mem spec hβM
      have hLeβM := csIterLe_mem spec hβM
      have hBSubU : spec.stageB β (csIterP M spec β) (csIterLe M spec β) ⊆ U := fun z hz =>
        (hUSpec z).mpr ⟨hgrFn, β, hβα, _, _, hIn, hz⟩
      exact ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sep.mpr
        ⟨(TransitiveModel.mem_powersetIn hUM).mpr
          ⟨spec.stageB_mem β _ _ hβM hPβM hLeβM, hBSubU⟩,
         β, hβα, _, hPβM, _, hLeβM, hIn, rfl⟩, hxB⟩
    have hUV : U ∈ vStageIn M.carrier κ := by
      obtain ⟨_, hFamRk⟩ := (mem_vStageIn_iff hκM hκOrd).mp hFamV
      refine (mem_vStageIn_iff hκM hκOrd).mpr ⟨hUM, lt_of_le_of_lt
        (ZFSet.rank_le_iff.mpr fun x hxU => ?_) hFamRk⟩
      obtain ⟨B, hBFam, hxB⟩ := ZFSet.mem_sUnion.mp (hUSubUnion hxU)
      exact (ZFSet.rank_lt_of_mem hxB).trans (ZFSet.rank_lt_of_mem hBFam)
    have hPSub : csIterP M spec α ⊆ TransitiveModel.powersetIn M.carrier (ZFSet.prod α U) := by
      intro p hp
      obtain ⟨hpM, hpFn, hDomSub, _, hCoords⟩ := (mem_csIterP_raw spec hαM).mp hp
      refine (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hαM hUM)).mpr
        ⟨hpM, fun pr hpr => ?_⟩
      obtain ⟨β, τ, rfl⟩ := hpFn.1 pr hpr
      have hβd : β ∈ dom p := mem_dom.mpr ⟨τ, hpr⟩
      have hβα : β ∈ α := hDomSub hβd
      have hτEq : τ = apply p β := (apply_eq_of_mem hpFn hpr).symm
      have hτB := (hCoords β hβd).1
      have hGrIn : ZFSet.pair β (ZFSet.pair (csIterP M spec β) (csIterLe M spec β)) ∈ gr :=
        (pair_mem_wfRecGraph_csIter spec).mpr ⟨hβα, rfl, rfl⟩
      exact ZFSet.pair_mem_prod.mpr ⟨hβα, (hUSpec τ).mpr
        ⟨hgrFn, β, hβα, _, _, hGrIn, hτEq ▸ hτB⟩⟩
    have hPV : csIterP M spec α ∈ vStageIn M.carrier κ :=
      subset_mem_vStageIn hκM hκCard (csIterP_mem spec hαM) hPSub
        (powersetIn_mem_vStageIn hκM hWκ hκCard (prod_mem_vStageIn hκM hWκ hκCard hαV hUV))
    have hLeSub : csIterLe M spec α ⊆ ZFSet.prod (csIterP M spec α) (csIterP M spec α) := by
      unfold csIterLe csIterStepLe; exact ZFSet.sep_subset
    have hLeV : csIterLe M spec α ∈ vStageIn M.carrier κ :=
      subset_mem_vStageIn hκM hκCard (csIterLe_mem spec hαM) hLeSub
        (prod_mem_vStageIn hκM hWκ hκCard hPV hPV)
    exact ⟨hPV, hLeV⟩

/-- Every supercompact cardinal `κ` in `M` satisfies `ω₁^M ∈ κ`. -/
theorem aleph1In_mem_of_isSupercompactIn {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hSC : IsSupercompactIn M κ) : aleph1In M ∈ κ := by
  obtain ⟨γ, hγκ, hPowInj⟩ :=
    (isStronglyInaccessibleIn_of_isSupercompactIn hSC).2.1 ZFSet.omega.{u} hSC.2.1
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In (M := M)) hSC.2.2.1.1.1 with
    hlt | hEq | hgt
  · exact hlt
  · exfalso
    have hγCnt : IsCountableIn M γ := isCountableIn_of_mem_aleph1In (hEq ▸ hγκ)
    exact not_isCountableIn_powersetIn_omega (isCountableIn_of_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      (TransitiveModel.trans hSC.1 hγκ) hPowInj hγCnt)
  · exfalso
    have hγCnt : IsCountableIn M γ :=
      isCountableIn_of_mem_aleph1In (isOrdinal_aleph1In.isTransitive.mem_trans hγκ hgt)
    exact not_isCountableIn_powersetIn_omega (isCountableIn_of_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      (TransitiveModel.trans hSC.1 hγκ) hPowInj hγCnt)

/-- The length-`κ` Laver-guided CS iteration `pfaIterPoset` has the **`κ`-chain condition**! -/
theorem pfaIterPoset_hasKappaCC (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfM : f ∈ M.carrier)
    (hfFunc : ZFSet.IsFunc κ (vStageIn M.carrier κ) f) :
    HasKappaCC M.carrier (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM) κ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hκM : κ ∈ M.carrier := hSC.1
  have hκReg : IsRegularCardinalIn M.carrier κ := hSC.2.2.1
  have hκOrd : ZFSet.IsOrdinal κ := hκReg.1.1
  have h1κ : aleph1In M.carrier ∈ κ := aleph1In_mem_of_isSupercompactIn hSC
  refine csIter_hasKappaCC_of_inaccessible (pfaIterSpec M hκM hκOrd hfM) hκReg h1κ fun α hακ => ?_
  have hPV := (pfaIter_stage_mem_vStageIn M hSC hfM hfFunc α hακ).1
  obtain ⟨hPM, hPRk⟩ := (mem_vStageIn_iff hκM hκOrd).mp hPV
  let β := (csIterP M (pfaIterSpec M hκM hκOrd hfM) α).rank.toZFSet
  have hβκ : β ∈ κ := by
    rw [← hκOrd.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨_, hPRk, rfl⟩
  have hβM : β ∈ M.carrier := hTrans hκM hβκ
  have hβOrd : ZFSet.IsOrdinal β := hκOrd.mem hβκ
  have hSubV : csIterP M (pfaIterSpec M hκM hκOrd hfM) α ⊆ vStageIn M.carrier β := fun x hx =>
    (mem_vStageIn_iff hβM hβOrd).mpr
      ⟨hTrans hPM hx, by rw [Ordinal.rank_toZFSet]; exact ZFSet.rank_lt_of_mem hx⟩
  obtain ⟨μ, hμκ, hVInj⟩ := exists_lt_hasInjectionIn_vStageIn_of_isSupercompactIn hSC hβκ
  exact ⟨μ, hμκ, hasInjectionIn_trans hPM (vStageIn_mem hβM) (hTrans hκM hμκ)
    (hasInjectionIn_of_subset hPM hSubV) hVInj⟩

/-- Every condition `p ∈ (pfaIterPoset M κ f).P` lies in `V_κ^M` (hence is fixed by every
ultrapower embedding `j_U`)! -/
theorem pfaIterPoset_subset_vStageIn (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfM : f ∈ M.carrier)
    (hfFunc : ZFSet.IsFunc κ (vStageIn M.carrier κ) f) :
    (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM).P ⊆ vStageIn M.carrier κ := by
  have : TransitiveModel M.carrier := M.model
  have hκM : κ ∈ M.carrier := hSC.1
  have hWκ : ZFSet.omega.{u} ∈ κ := hSC.2.1
  have hκReg : IsRegularCardinalIn M.carrier κ := hSC.2.2.1
  have hκOrd : ZFSet.IsOrdinal κ := hκReg.1.1
  let spec := pfaIterSpec M hκM hκOrd hfM
  intro p hp
  obtain ⟨hpM, hpFn, hDomSub, hDomCnt, hCoords⟩ :=
    (mem_csIterP spec (ZFSet.mem_insert κ κ)).mp hp
  obtain ⟨α, hακ, hαBd⟩ := exists_bound_lt_of_regular hκM hκReg hWκ (dom_mem hpM) hDomSub
    ⟨ZFSet.omega.{u}, hWκ, hDomCnt⟩
  have hpα : p ∈ csIterP M spec α :=
    (mem_csIterP spec (ZFSet.mem_insert_of_mem κ hακ)).mpr
      ⟨hpM, hpFn, fun β hβd => hαBd β hβd, hDomCnt,
       fun β hβα hβd => hCoords β (hκOrd.isTransitive.mem_trans hβα hακ) hβd⟩
  exact vStageIn_trans hκM hκOrd (pfaIter_stage_mem_vStageIn M hSC hfM hfFunc α hακ).1 hpα

/-- The forcing poset `(pfaIterPoset M κ f).P` has size `≤ κ` inside `M`! -/
theorem hasInjectionIn_pfaIterPoset_kappa (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfM : f ∈ M.carrier)
    (hfFunc : ZFSet.IsFunc κ (vStageIn M.carrier κ) f) :
    HasInjectionIn M.carrier (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM).P κ :=
  haveI : TransitiveModel M.carrier := M.model
  hasInjectionIn_trans (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM).P_mem (vStageIn_mem hSC.1) hSC.1
    (hasInjectionIn_of_subset (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM).P_mem
      (pfaIterPoset_subset_vStageIn M hSC hfM hfFunc))
    (hasInjectionIn_vStageIn_kappa_of_isSupercompactIn hSC)

end LaverCSIteration

/-! ## Section 4: Ultrapower Transfer, Generic Lifting, and `PFAIn M[G_κ]` -/

section UltrapowerAndPFAReflection

/-! ### Part 4A: First-Order Characterization of the PFA Iteration Graph -/

/-- First-order formula expressing `ρ iw = upairName (ρ i0) (ρ ia) (ρ ib)`. -/
def ZFFormula.isUpairNameF (i0 ia ib iw : ℕ) : ZFFormula :=
  .ex (.and (isPair (ia + 1) (i0 + 1) 0)
    (.ex (.and (isPair (ib + 2) (i0 + 2) 0) (isUPair 1 0 (iw + 2)))))

theorem realize_isUpairNameF {M : Set ZFSet.{u}} [TransitiveModel M]
    {i0 ia ib iw : ℕ} {ρ : ℕ → ZFSet.{u}}
    (h0M : ρ i0 ∈ M) (haM : ρ ia ∈ M) (hbM : ρ ib ∈ M) (hwM : ρ iw ∈ M) :
    Realize M (ZFFormula.isUpairNameF i0 ia ib iw) ρ ↔
      ρ iw = upairName (ρ i0) (ρ ia) (ρ ib) := by
  have hT := TransitiveModel.trans (M := M)
  unfold ZFFormula.isUpairNameF upairName
  rw [realize_ex]
  constructor
  · rintro ⟨p1, hp1M, hR⟩
    rw [realize_and, realize_isPair hT hp1M, realize_ex] at hR
    obtain ⟨h1, p2, hp2M, h2, hU⟩ := hR
    have h2' : p2 = ZFSet.pair (ρ ib) (ρ i0) := (realize_isPair hT hp2M).mp h2
    have hU' := (realize_isUPair hT (by simpa using hwM)).mp hU
    simp only [envCons_zero, envCons_succ, h1, h2'] at hU'
    exact hU'
  · intro hEq
    have hp1M := TransitiveModel.pair_mem haM h0M
    have hp2M := TransitiveModel.pair_mem hbM h0M
    refine ⟨ZFSet.pair (ρ ia) (ρ i0), hp1M, ?_⟩
    rw [realize_and, realize_isPair hT hp1M, realize_ex]
    refine ⟨rfl, ZFSet.pair (ρ ib) (ρ i0), hp2M, (realize_isPair hT hp2M).mpr rfl, ?_⟩
    exact (realize_isUPair hT (by simpa using hwM)).mpr hEq

/-- First-order formula expressing `ρ iw = opairName ∅ (ρ ia) (ρ ib)`. -/
def ZFFormula.isOpairName0F (ia ib iw : ℕ) : ZFFormula :=
  .ex (.and (ZFFormula.isEmpty 0)
    (.ex (.and (isUpairNameF 1 (ia + 2) (ia + 2) 0)
      (.ex (.and (isUpairNameF 2 (ia + 3) (ib + 3) 0)
        (isUpairNameF 2 1 0 (iw + 3)))))))

theorem realize_isOpairName0F {M : Set ZFSet.{u}} [TransitiveModel M]
    {ia ib iw : ℕ} {ρ : ℕ → ZFSet.{u}}
    (haM : ρ ia ∈ M) (hbM : ρ ib ∈ M) (hwM : ρ iw ∈ M) :
    Realize M (ZFFormula.isOpairName0F ia ib iw) ρ ↔
      ρ iw = opairName ∅ (ρ ia) (ρ ib) := by
  have hT := TransitiveModel.trans (M := M)
  unfold ZFFormula.isOpairName0F opairName
  rw [realize_ex]
  constructor
  · rintro ⟨z, hzM, hR⟩
    rw [realize_and, realize_isEmpty hT (i := 0) (ρ := envCons z ρ) hzM, realize_ex] at hR
    obtain ⟨rfl, u1, hu1M, h1, hR2⟩ := hR
    have h1' : u1 = upairName ∅ (ρ ia) (ρ ia) :=
      (realize_isUpairNameF (by simpa using hzM) (by simpa using haM)
        (by simpa using haM) hu1M).mp h1
    rw [realize_ex] at hR2
    obtain ⟨u2, hu2M, h2, h3⟩ := hR2
    have h2' : u2 = upairName ∅ (ρ ia) (ρ ib) :=
      (realize_isUpairNameF (by simpa using hzM) (by simpa using haM)
        (by simpa using hbM) hu2M).mp h2
    have h3' := (realize_isUpairNameF (by simpa using hzM) (by simpa using hu1M)
      (by simpa using hu2M) (by simpa using hwM)).mp h3
    simp only [envCons_zero, envCons_succ, h1', h2'] at h3'
    exact h3'
  · intro hEq
    have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
    have hu1M : upairName ∅ (ρ ia) (ρ ia) ∈ M :=
      TransitiveModel.upair_mem (TransitiveModel.pair_mem haM h0M)
        (TransitiveModel.pair_mem haM h0M)
    have hu2M : upairName ∅ (ρ ia) (ρ ib) ∈ M :=
      TransitiveModel.upair_mem (TransitiveModel.pair_mem haM h0M)
        (TransitiveModel.pair_mem hbM h0M)
    refine ⟨∅, h0M, ?_⟩
    rw [realize_and, realize_isEmpty hT (i := 0) (ρ := envCons ∅ ρ) h0M, realize_ex]
    refine ⟨rfl, upairName ∅ (ρ ia) (ρ ia), hu1M,
      (realize_isUpairNameF (by simpa using h0M) (by simpa using haM)
        (by simpa using haM) hu1M).mpr rfl, ?_⟩
    rw [realize_ex]
    refine ⟨upairName ∅ (ρ ia) (ρ ib), hu2M,
      (realize_isUpairNameF (by simpa using h0M) (by simpa using haM)
        (by simpa using hbM) hu2M).mpr rfl,
      (realize_isUpairNameF (by simpa using h0M) (by simpa using hu1M)
        (by simpa using hu2M) (by simpa using hwM)).mpr hEq⟩

/-- Formula defining `pfaStageB M f β P le` with parameter indices for
`f, β, P, le, out, trivConst`. -/
def ZFFormula.isPfaStageBF (if_ iβ iP iLe iB iTrivB : ℕ) : ZFFormula :=
  .or (.ex (.ex (.ex (.and (isPfaStageTripleF (if_ + 3) (iβ + 3) (iP + 3) (iLe + 3) 2 1 0)
        (isNicePoolInsertF (iP + 3) 2 0 (iB + 3))))))
    (.and (.not (.ex (.ex (.ex (isPfaStageTripleF (if_ + 3) (iβ + 3) (iP + 3) (iLe + 3) 2 1 0)))))
      (.eq iB iTrivB))

/-- Formula defining `pfaStageQP M f β P le` with parameter indices for
`f, β, P, le, out, trivConst`. -/
def ZFFormula.isPfaStageQPF (if_ iβ iP iLe iQP iTrivQP : ℕ) : ZFFormula :=
  .or (.ex (.ex (isPfaStageTripleF (if_ + 2) (iβ + 2) (iP + 2) (iLe + 2) (iQP + 2) 1 0)))
    (.and (.not (.ex (.ex (.ex (isPfaStageTripleF (if_ + 3) (iβ + 3) (iP + 3) (iLe + 3) 2 1 0)))))
      (.eq iQP iTrivQP))

/-- Formula defining `pfaStageQle M f β P le` with parameter indices for
`f, β, P, le, out, trivConst`. -/
def ZFFormula.isPfaStageQleF (if_ iβ iP iLe iQle iTrivQle : ℕ) : ZFFormula :=
  .or (.ex (.ex (isPfaStageTripleF (if_ + 2) (iβ + 2) (iP + 2) (iLe + 2) 1 (iQle + 2) 0)))
    (.and (.not (.ex (.ex (.ex (isPfaStageTripleF (if_ + 3) (iβ + 3) (iP + 3) (iLe + 3) 2 1 0)))))
      (.eq iQle iTrivQle))

theorem realize_isPfaStageBF {M : Set ZFSet.{u}} [TransitiveModel M]
    {if_ iβ iP iLe iB iTrivB : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hfM : ρ if_ ∈ M) (hPM : ρ iP ∈ M) (hLeM : ρ iLe ∈ M) (hBM : ρ iB ∈ M)
    (hTriv : ρ iTrivB = trivB) :
    Realize M (ZFFormula.isPfaStageBF if_ iβ iP iLe iB iTrivB) ρ ↔
      ρ iB = pfaStageB M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe) := by
  have hGoodIff :
      Realize M (.ex (.ex (.ex (ZFFormula.isPfaStageTripleF
        (if_ + 3) (iβ + 3) (iP + 3) (iLe + 3) 2 1 0)))) ρ ↔
        PFAStageGood M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe) := by
    simp only [realize_ex]
    constructor
    · rintro ⟨QP, h1, Qle, h2, Qone, h3, hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa using hLeM) h1 h2 h3).mp hR
      exact ⟨hR'.1, QP, Qle, Qone, hR'.2.1, hR'.2.2⟩
    · rintro ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩
      obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
      exact ⟨QP, h1, Qle, h2, Qone, h3,
        (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
          (by simpa using hLeM) h1 h2 h3).mpr ⟨hfFn, hMem, hGood⟩⟩
  unfold ZFFormula.isPfaStageBF
  rw [realize_or, realize_and, realize_not, hGoodIff, realize_eq, hTriv]
  simp only [realize_ex]
  by_cases hG : PFAStageGood M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe)
  · simp only [hG, not_true_eq_false, false_and, or_false]
    obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
    obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
    rw [(pfaStageGood_eq hfFn hMem hGood).2.2.2]
    constructor
    · rintro ⟨QP', h1', Qle', h2', Qone', h3', hR⟩
      rw [realize_and, realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa using hLeM) h1' h2' h3',
        realize_isNicePoolInsertF (by simpa using hPM) h1' h3' (by simpa using hBM)] at hR
      have hTEq := hfFn.2 (ρ iβ) _ _ hR.1.2.1 hMem
      obtain ⟨h12, hEq3⟩ := ZFSet.pair_inj.mp hTEq
      obtain ⟨hEq1, _⟩ := ZFSet.pair_inj.mp h12
      have hB : ρ iB = insert Qone' (niceNamePool M (ρ iP) QP') := hR.2
      simp only [envCons_zero, envCons_succ] at hEq1 hEq3
      rw [hB, hEq1, hEq3]
    · intro hEq
      refine ⟨QP, h1, Qle, h2, Qone, h3, ?_⟩
      rw [realize_and, realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa using hLeM) h1 h2 h3,
        realize_isNicePoolInsertF (by simpa using hPM) h1 h3 (by simpa using hBM)]
      exact ⟨⟨hfFn, hMem, hGood⟩, hEq⟩
  · rw [(pfaStageNotGood_eq hG).2.2.2]
    simp only [hG, not_false_eq_true, true_and]
    exact ⟨fun h => h.elim (fun ⟨QP', h1', Qle', h2', Qone', h3', hR⟩ => by
      exfalso; apply hG
      rw [realize_and, realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa using hLeM) h1' h2' h3'] at hR
      exact ⟨hR.1.1, QP', Qle', Qone', hR.1.2.1, hR.1.2.2⟩) id, Or.inr⟩

theorem realize_isPfaStageQPF {M : Set ZFSet.{u}} [TransitiveModel M]
    {if_ iβ iP iLe iQP iTrivQP : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hfM : ρ if_ ∈ M) (hPM : ρ iP ∈ M) (hLeM : ρ iLe ∈ M) (hQPM : ρ iQP ∈ M)
    (hTriv : ρ iTrivQP = trivQP) :
    Realize M (ZFFormula.isPfaStageQPF if_ iβ iP iLe iQP iTrivQP) ρ ↔
      ρ iQP = pfaStageQP M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe) := by
  have hGoodIff :
      Realize M (.ex (.ex (.ex (ZFFormula.isPfaStageTripleF
        (if_ + 3) (iβ + 3) (iP + 3) (iLe + 3) 2 1 0)))) ρ ↔
        PFAStageGood M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe) := by
    simp only [realize_ex]
    constructor
    · rintro ⟨QP, h1, Qle, h2, Qone, h3, hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa using hLeM) h1 h2 h3).mp hR
      exact ⟨hR'.1, QP, Qle, Qone, hR'.2.1, hR'.2.2⟩
    · rintro ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩
      obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
      exact ⟨QP, h1, Qle, h2, Qone, h3,
        (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
          (by simpa using hLeM) h1 h2 h3).mpr ⟨hfFn, hMem, hGood⟩⟩
  unfold ZFFormula.isPfaStageQPF
  rw [realize_or, realize_and, realize_not, hGoodIff, realize_eq, hTriv]
  simp only [realize_ex]
  by_cases hG : PFAStageGood M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe)
  · simp only [hG, not_true_eq_false, false_and, or_false]
    obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
    obtain ⟨_, h2, h3⟩ := triple_components_mem hfM hMem
    rw [(pfaStageGood_eq hfFn hMem hGood).1]
    constructor
    · rintro ⟨Qle', h2', Qone', h3', hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa using hLeM) (by simpa using hQPM) h2' h3').mp hR
      have hTEq := hfFn.2 (ρ iβ) _ _ hR'.2.1 hMem
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hTEq).1).1
    · intro hEq
      exact ⟨Qle, h2, Qone, h3, (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa using hLeM) (by simpa using hQPM) h2 h3).mpr
        (by simpa [hEq] using ⟨hfFn, hMem, hGood⟩)⟩
  · rw [(pfaStageNotGood_eq hG).1]
    simp only [hG, not_false_eq_true, true_and]
    exact ⟨fun h => h.elim (fun ⟨Qle', h2', Qone', h3', hR⟩ => by
      exfalso; apply hG
      have hR' := (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa using hLeM) (by simpa using hQPM) h2' h3').mp hR
      exact ⟨hR'.1, ρ iQP, Qle', Qone', hR'.2.1, hR'.2.2⟩) id, Or.inr⟩

theorem realize_isPfaStageQleF {M : Set ZFSet.{u}} [TransitiveModel M]
    {if_ iβ iP iLe iQle iTrivQle : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hfM : ρ if_ ∈ M) (hPM : ρ iP ∈ M) (hLeM : ρ iLe ∈ M) (hQleM : ρ iQle ∈ M)
    (hTriv : ρ iTrivQle = trivQle) :
    Realize M (ZFFormula.isPfaStageQleF if_ iβ iP iLe iQle iTrivQle) ρ ↔
      ρ iQle = pfaStageQle M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe) := by
  have hGoodIff :
      Realize M (.ex (.ex (.ex (ZFFormula.isPfaStageTripleF
        (if_ + 3) (iβ + 3) (iP + 3) (iLe + 3) 2 1 0)))) ρ ↔
        PFAStageGood M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe) := by
    simp only [realize_ex]
    constructor
    · rintro ⟨QP, h1, Qle, h2, Qone, h3, hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa using hLeM) h1 h2 h3).mp hR
      exact ⟨hR'.1, QP, Qle, Qone, hR'.2.1, hR'.2.2⟩
    · rintro ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩
      obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
      exact ⟨QP, h1, Qle, h2, Qone, h3,
        (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
          (by simpa using hLeM) h1 h2 h3).mpr ⟨hfFn, hMem, hGood⟩⟩
  unfold ZFFormula.isPfaStageQleF
  rw [realize_or, realize_and, realize_not, hGoodIff, realize_eq, hTriv]
  simp only [realize_ex]
  by_cases hG : PFAStageGood M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe)
  · simp only [hG, not_true_eq_false, false_and, or_false]
    obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
    obtain ⟨h1, _, h3⟩ := triple_components_mem hfM hMem
    rw [(pfaStageGood_eq hfFn hMem hGood).2.1]
    constructor
    · rintro ⟨QP', h1', Qone', h3', hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa using hLeM) h1' (by simpa using hQleM) h3').mp hR
      have hTEq := hfFn.2 (ρ iβ) _ _ hR'.2.1 hMem
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hTEq).1).2
    · intro hEq
      exact ⟨QP, h1, Qone, h3, (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa using hLeM) h1 (by simpa using hQleM) h3).mpr
        (by simpa [hEq] using ⟨hfFn, hMem, hGood⟩)⟩
  · rw [(pfaStageNotGood_eq hG).2.1]
    simp only [hG, not_false_eq_true, true_and]
    exact ⟨fun h => h.elim (fun ⟨QP', h1', Qone', h3', hR⟩ => by
      exfalso; apply hG
      have hR' := (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa using hLeM) h1' (by simpa using hQleM) h3').mp hR
      exact ⟨hR'.1, QP', ρ iQle, Qone', hR'.2.1, hR'.2.2⟩) id, Or.inr⟩

/-- Clause P of `isPfaIterGraphF`: at env `0=leα, 1=Pα, 2=α, 3=κ, 4=f, 5=g, 6=trivB, 7=trivQP,
8=trivQle, 9=ω`, expresses `Pα = csIterP M spec α` given `g` on `< α`. -/
def ZFFormula.isPfaIterPClauseF : ZFFormula :=
  .all ((ZFFormula.mem 0 2).iff
    (.and (isFunctionF 0)
      (.ex (.and (isDomF 1 0)
        (.and (subset 0 4)
          (.and (hasInjectionF 0 11)
            (ball 0 (.ex (.ex (.ex (.ex (.ex (.ex
              (.and (.ex (.and (isPair 6 5 0) (pairMemF 7 0 15)))
                (.and (pairMemF 6 3 8)
                  (.and (isRestrictF 8 6 2)
                    (.and (isPfaStageBF 13 6 5 4 1 15)
                      (.and (isPfaStageQPF 13 6 5 4 0 16)
                        (.and (ZFFormula.mem 3 1)
                          (forcesMemF 5 4 2 3 0))))))))))))))))))))

/-- Clause Le of `isPfaIterGraphF`: at env `0=leα, 1=Pα, 2=α, 3=κ, 4=f, 5=g, 6=trivB, 7=trivQP,
8=trivQle, 9=ω`, expresses `leα = csIterLe M spec α` given `Pα = csIterP M spec α` and `g` on
`< α`. -/
def ZFFormula.isPfaIterLeClauseF : ZFFormula :=
  .all ((ZFFormula.mem 0 1).iff
    (bex 2 (bex 3 (.and (isPair 1 0 2)
      (.ex (.and (isDomF 2 0)
        (.ex (.and (isDomF 2 0)
          (.and (subset 0 1)
            (ball 0 (.ex (.ex (.ex (.ex (.ex (.ex (.ex
              (.and (.ex (.and (isPair 7 6 0) (pairMemF 8 0 19)))
                (.and (pairMemF 7 4 11)
                  (.and (pairMemF 7 3 10)
                    (.and (isRestrictF 11 7 2)
                      (.and (isOpairName0F 4 3 1)
                        (.and (isPfaStageQleF 17 7 6 5 0 21)
                          (forcesMemF 6 5 2 1 0))))))))))))))))))))))))

/-- First-order formula characterizing the PFA iteration graph `g` on `insert κ κ`:
variables are `0=κ, 1=f, 2=g, 3=trivB, 4=trivQP, 5=trivQle, 6=ω`. -/
def ZFFormula.isPfaIterGraphF : ZFFormula :=
  .and (isFunctionF 2)
    (.and (.ex (.and (isDomF 3 0)
        (.all ((ZFFormula.mem 0 1).iff (.or (.eq 0 2) (.mem 0 2))))))
      (.all (ZFFormula.imp (.or (.eq 0 1) (.mem 0 1))
        (.ex (.ex (.and (.ex (.and (isPair 2 1 0) (pairMemF 3 0 6)))
          (.and isPfaIterPClauseF isPfaIterLeClauseF)))))))

/-- The graph `g_M = { (α, (csIterP M spec α, csIterLe M spec α)) | α ∈ insert κ κ } ∈ M`. -/
def pfaIterFullGraph (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier) : ZFSet.{u} :=
  let spec := pfaIterSpec M hκM hκOrd hfM
  insert (ZFSet.pair κ (ZFSet.pair (csIterP M spec κ) (csIterLe M spec κ)))
    (wfRecGraph (csIterStep M spec) κ)

theorem pfaIterFullGraph_mem (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier) :
    pfaIterFullGraph M hκM hκOrd hfM ∈ M.carrier := by
  have : TransitiveModel M.carrier := M.model
  let spec := pfaIterSpec M hκM hκOrd hfM
  exact TransitiveModel.insert_mem
    (TransitiveModel.pair_mem hκM
      (TransitiveModel.pair_mem (csIterP_mem spec hκM) (csIterLe_mem spec hκM)))
    (wfRecGraph_mem (fun _ ha _ hr => csIterStep_mem spec ha hr) (definable3_csIterStep spec) hκM)

theorem mem_pfaIterFullGraph {M : CTM.{u}} {κ f : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier) {pr : ZFSet.{u}} :
    pr ∈ pfaIterFullGraph M hκM hκOrd hfM ↔
      ∃ α ∈ insert κ κ, pr = ZFSet.pair α
        (ZFSet.pair (csIterP M (pfaIterSpec M hκM hκOrd hfM) α)
          (csIterLe M (pfaIterSpec M hκM hκOrd hfM) α)) := by
  unfold pfaIterFullGraph
  rw [ZFSet.mem_insert_iff, mem_wfRecGraph]
  constructor
  · rintro (rfl | ⟨α, hακ, rfl⟩)
    · exact ⟨κ, ZFSet.mem_insert κ κ, rfl⟩
    · exact ⟨α, ZFSet.mem_insert_of_mem κ hακ, congrArg (ZFSet.pair α) (wfRec_csIterStep M _ α)⟩
  · rintro ⟨α, hα, rfl⟩
    rcases ZFSet.mem_insert_iff.mp hα with rfl | hακ
    · exact Or.inl rfl
    · exact Or.inr ⟨α, hακ, (congrArg (ZFSet.pair α) (wfRec_csIterStep M _ α)).symm⟩

private theorem realize_isPfaIterPClauseF (M : CTM.{u}) {κ f g α Pα leα : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier)
    (hgM : g ∈ M.carrier) (hgFn : IsFunction g)
    (hα : α ∈ insert κ κ) (hPαM : Pα ∈ M.carrier)
    (hgLt : ∀ β ∈ α, ZFSet.pair β (ZFSet.pair (csIterP M (pfaIterSpec M hκM hκOrd hfM) β)
      (csIterLe M (pfaIterSpec M hκM hκOrd hfM) β)) ∈ g) :
    Realize M.carrier ZFFormula.isPfaIterPClauseF
      (envCons leα (envCons Pα (envCons α (envCons κ (envCons f (envCons g
        (envCons trivB (envCons trivQP (envCons trivQle
          (envCons ZFSet.omega.{u} (fun _ => ∅))))))))))) ↔
      Pα = csIterP M (pfaIterSpec M hκM hκOrd hfM) α := by
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  let spec := pfaIterSpec M hκM hκOrd hfM
  have hαM : α ∈ M.carrier := csIter_mem_M spec hα
  unfold ZFFormula.isPfaIterPClauseF
  rw [realize_all]
  have hOne : ∀ p ∈ M.carrier,
      Realize M.carrier (.and (ZFFormula.isFunctionF 0)
        (.ex (.and (ZFFormula.isDomF 1 0) (.and (ZFFormula.subset 0 4)
          (.and (ZFFormula.hasInjectionF 0 11) (ZFFormula.ball 0
            (.ex (.ex (.ex (.ex (.ex (.ex
              (.and (.ex (.and (ZFFormula.isPair 6 5 0) (ZFFormula.pairMemF 7 0 15)))
                (.and (ZFFormula.pairMemF 6 3 8) (.and (ZFFormula.isRestrictF 8 6 2)
                  (.and (ZFFormula.isPfaStageBF 13 6 5 4 1 15)
                    (.and (ZFFormula.isPfaStageQPF 13 6 5 4 0 16)
                      (.and (ZFFormula.mem 3 1) (ZFFormula.forcesMemF 5 4 2 3 0)))))))))))))))))))
        (envCons p (envCons leα (envCons Pα (envCons α (envCons κ (envCons f (envCons g
          (envCons trivB (envCons trivQP (envCons trivQle
            (envCons ZFSet.omega.{u} (fun _ => ∅)))))))))))) ↔
        p ∈ csIterP M spec α := by
    intro p hpM
    rw [realize_and, realize_isFunctionF hpM, realize_ex,
      show (p ∈ csIterP M spec α) ↔ p ∈ (csIterPoset M spec hα).P from Iff.rfl, mem_csIterP spec hα]
    constructor
    · rintro ⟨hpFn, d, hdM, hR⟩
      rw [realize_and, realize_isDomF hpM hdM, realize_and, realize_subset hT hdM, realize_and,
        realize_hasInjectionF hT hdM TransitiveModel.omega_mem,
        realize_ball_of_transitive hT hdM] at hR
      obtain ⟨hdEq, hDomSub, hDomCnt, hAllβ⟩ := hR
      simp only [envCons_zero, envCons_succ] at hdEq hDomSub hDomCnt; subst hdEq
      refine ⟨hpM, hpFn, hDomSub, hDomCnt, fun β hβα hβd => ?_⟩
      have hβκ : β ∈ κ := csIter_subset_kappa spec hα hβα
      have hβIn : β ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hβκ
      have hβM : β ∈ M.carrier := hT hαM hβα
      have hC := hAllβ β hβd; simp only [realize_ex, realize_and] at hC
      obtain ⟨Pβ, hPβM, leβ, hLeβM, τ, hτM, r, hrM, Bβ, hBM, QPβ, hQPM,
        ⟨w, hwM, hwP, hwG⟩, hβτ, hrEq, hBEq, hQPEq, hτB, hFM⟩ := hC
      have hwP' : w = ZFSet.pair Pβ leβ := (realize_isPair hT hwM).mp hwP
      have hEqG := hgFn.2 β w _ ((realize_pairMemF hgM).mp hwG) (hgLt β hβα)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hwP'.symm.trans hEqG)
      have hβτ' : ZFSet.pair β τ ∈ p := by
        rw [realize_pairMemF (by simpa using hpM)] at hβτ; exact hβτ
      have hτApp : τ = apply p β := (apply_eq_of_mem hpFn hβτ').symm
      have hrEq' : r = restrict p β :=
        (realize_isRestrictF (by simpa using hpM) (by simpa using hβM) (by simpa using hrM)).mp hrEq
      have hBEq' : Bβ = spec.stageB β (csIterP M spec β) (csIterLe M spec β) :=
        (realize_isPfaStageBF (by simpa using hfM) (by simpa using hPβM) (by simpa using hLeβM)
          (by simpa using hBM) rfl).mp hBEq
      have hQPEq' : QPβ = spec.stageQP β (csIterP M spec β) (csIterLe M spec β) :=
        (realize_isPfaStageQPF (by simpa using hfM) (by simpa using hPβM) (by simpa using hLeβM)
          (by simpa using hQPM) rfl).mp hQPEq
      have hFM' := (realize_forcesMemF (csIterPoset M spec hβIn) rfl rfl
        (by simpa using hτM) (by simpa using hQPM)).mp hFM
      dsimp only
      rw [csIterStageQ_B, csIterStageQ_QP, ← hτApp, ← hrEq', ← hBEq', ← hQPEq']
      exact ⟨hτB, hFM'⟩
    · rintro ⟨_, hpFn, hDomSub, hDomCnt, hCoords⟩
      refine ⟨hpFn, dom p, dom_mem hpM, ?_⟩
      rw [realize_and, realize_isDomF hpM (dom_mem hpM), realize_and,
        realize_subset hT (dom_mem hpM), realize_and,
        realize_hasInjectionF hT (dom_mem hpM) TransitiveModel.omega_mem,
        realize_ball_of_transitive hT (dom_mem hpM)]
      refine ⟨rfl, hDomSub, hDomCnt, fun β hβd => ?_⟩
      have hβα : β ∈ α := hDomSub hβd
      have hβκ : β ∈ κ := csIter_subset_kappa spec hα hβα
      have hβIn : β ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hβκ
      have hβM : β ∈ M.carrier := hT hαM hβα
      have hPβM := csIterP_mem spec hβM; have hLeβM := csIterLe_mem spec hβM
      have hτM := apply_mem hpM hβM; have hrM := restrict_mem hpM hβM
      have hBM := spec.stageB_mem β _ _ hβM hPβM hLeβM
      have hQPM := spec.stageQP_mem β _ _ hβM hPβM hLeβM
      obtain ⟨hτB, hFM⟩ := hCoords β hβα hβd
      rw [csIterStageQ_B] at hτB; rw [csIterStageQ_QP] at hFM
      simp only [realize_ex]
      refine ⟨csIterP M spec β, hPβM, csIterLe M spec β, hLeβM, apply p β, hτM,
        restrict p β, hrM, spec.stageB β (csIterP M spec β) (csIterLe M spec β), hBM,
        spec.stageQP β (csIterP M spec β) (csIterLe M spec β), hQPM, ?_⟩
      simp only [realize_and]
      refine ⟨?_, (realize_pairMemF hpM).mpr (pair_apply_mem hpFn hβd),
        (realize_isRestrictF hpM hβM hrM).mpr rfl,
        (realize_isPfaStageBF hfM hPβM hLeβM hBM rfl).mpr rfl,
        (realize_isPfaStageQPF hfM hPβM hLeβM hQPM rfl).mpr rfl,
        hτB, (realize_forcesMemF (csIterPoset M spec hβIn) rfl rfl hτM hQPM).mpr hFM⟩
      rw [realize_ex]
      exact ⟨ZFSet.pair (csIterP M spec β) (csIterLe M spec β),
        TransitiveModel.pair_mem hPβM hLeβM,
        (realize_isPair hT (TransitiveModel.pair_mem hPβM hLeβM)).mpr rfl,
        (realize_pairMemF hgM).mpr (hgLt β hβα)⟩
  constructor
  · intro hall; ext p
    constructor
    · intro hp
      have h := hall p (hT hPαM hp); rw [realize_iff, realize_mem] at h
      exact (hOne p (hT hPαM hp)).mp (h.mp hp)
    · intro hp
      have h := hall p (hT (csIterP_mem spec hαM) hp); rw [realize_iff, realize_mem] at h
      exact h.mpr ((hOne p (hT (csIterP_mem spec hαM) hp)).mpr hp)
  · rintro rfl p hpM
    rw [realize_iff, realize_mem]; exact (hOne p hpM).symm

private theorem realize_isPfaIterLeClauseF (M : CTM.{u}) {κ f g α leα : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier)
    (hgM : g ∈ M.carrier) (hgFn : IsFunction g)
    (hα : α ∈ insert κ κ) (hLeαM : leα ∈ M.carrier)
    (hgLt : ∀ β ∈ α, ZFSet.pair β (ZFSet.pair (csIterP M (pfaIterSpec M hκM hκOrd hfM) β)
      (csIterLe M (pfaIterSpec M hκM hκOrd hfM) β)) ∈ g) :
    Realize M.carrier ZFFormula.isPfaIterLeClauseF
      (envCons leα (envCons (csIterP M (pfaIterSpec M hκM hκOrd hfM) α) (envCons α
        (envCons κ (envCons f (envCons g (envCons trivB (envCons trivQP (envCons trivQle
          (envCons ZFSet.omega.{u} (fun _ => ∅))))))))))) ↔
      leα = csIterLe M (pfaIterSpec M hκM hκOrd hfM) α := by
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  let spec := pfaIterSpec M hκM hκOrd hfM
  have hαM : α ∈ M.carrier := csIter_mem_M spec hα
  have hPαM : csIterP M spec α ∈ M.carrier := csIterP_mem spec hαM
  unfold ZFFormula.isPfaIterLeClauseF
  rw [realize_all]
  have hOne : ∀ pr ∈ M.carrier,
      Realize M.carrier (ZFFormula.bex 2 (ZFFormula.bex 3 (.and (ZFFormula.isPair 1 0 2)
        (.ex (.and (ZFFormula.isDomF 2 0) (.ex (.and (ZFFormula.isDomF 2 0)
          (.and (ZFFormula.subset 0 1) (ZFFormula.ball 0
            (.ex (.ex (.ex (.ex (.ex (.ex (.ex
              (.and (.ex (.and (ZFFormula.isPair 7 6 0) (ZFFormula.pairMemF 8 0 19)))
                (.and (ZFFormula.pairMemF 7 4 11) (.and (ZFFormula.pairMemF 7 3 10)
                  (.and (ZFFormula.isRestrictF 11 7 2) (.and (ZFFormula.isOpairName0F 4 3 1)
                    (.and (ZFFormula.isPfaStageQleF 17 7 6 5 0 21)
                      (ZFFormula.forcesMemF 6 5 2 1 0)))))))))))))))))))))))
        (envCons pr (envCons leα (envCons (csIterP M spec α) (envCons α (envCons κ (envCons f
          (envCons g (envCons trivB (envCons trivQP (envCons trivQle
            (envCons ZFSet.omega.{u} (fun _ => ∅)))))))))))) ↔
        pr ∈ csIterLe M spec α := by
    intro pr hprM
    rw [realize_bex_of_transitive hT hPαM]
    constructor
    · rintro ⟨p', hp', hR1⟩
      have hp'M := hT hPαM hp'
      rw [realize_bex_of_transitive hT hPαM] at hR1
      obtain ⟨p, hp, hR2⟩ := hR1
      have hpM := hT hPαM hp
      rw [realize_and, realize_isPair hT hprM, realize_ex] at hR2
      obtain ⟨hPrEq, dp', hdp'M, hR3⟩ := hR2
      simp only [envCons_zero, envCons_succ] at hPrEq; subst hPrEq
      rw [realize_and, realize_isDomF hp'M hdp'M, realize_ex] at hR3
      obtain ⟨hdp'Eq, dp, hdpM, hR4⟩ := hR3
      simp only [envCons_zero, envCons_succ] at hdp'Eq; subst hdp'Eq
      rw [realize_and, realize_isDomF hpM hdpM, realize_and, realize_subset hT hdpM,
        realize_ball_of_transitive hT hdpM] at hR4
      obtain ⟨hdpEq, hDomSub, hAllβ⟩ := hR4
      simp only [envCons_zero, envCons_succ] at hdpEq hDomSub; subst hdpEq
      refine (csIterPoset_le_iff spec hα).mpr ⟨hp', hp, hDomSub, fun β hβα hβd => ?_⟩
      have hβκ : β ∈ κ := csIter_subset_kappa spec hα hβα
      have hβIn : β ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hβκ
      have hβM : β ∈ M.carrier := hT hαM hβα
      have hC := hAllβ β hβd; simp only [realize_ex, realize_and] at hC
      obtain ⟨Pβ, hPβM, leβ, hLeβM, τ', hτ'M, τ, hτM, r', hr'M, op, hopM, Qleβ, hQleM,
        ⟨w, hwM, hwP, hwG⟩, hβτ', hβτ, hr'Eq, hopEq, hQleEq, hFM⟩ := hC
      have hwP' : w = ZFSet.pair Pβ leβ := (realize_isPair hT hwM).mp hwP
      have hEqG := hgFn.2 β w _ ((realize_pairMemF hgM).mp hwG) (hgLt β hβα)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hwP'.symm.trans hEqG)
      have hτ'App : τ' = apply p' β := (apply_eq_of_mem ((mem_csIterP spec hα).mp hp').2.1
        ((realize_pairMemF (by simpa using hp'M)).mp hβτ')).symm
      have hτApp : τ = apply p β := (apply_eq_of_mem ((mem_csIterP spec hα).mp hp).2.1
        ((realize_pairMemF (by simpa using hpM)).mp hβτ)).symm
      have hr'Eq' : r' = restrict p' β :=
        (realize_isRestrictF (by simpa using hp'M) (by simpa using hβM) (by simpa using hr'M)).mp
          hr'Eq
      have hopEq' : op = opairName ∅ τ' τ :=
        (realize_isOpairName0F (by simpa using hτ'M) (by simpa using hτM) (by simpa using hopM)).mp
          hopEq
      have hQleEq' : Qleβ = spec.stageQle β (csIterP M spec β) (csIterLe M spec β) :=
        (realize_isPfaStageQleF (by simpa using hfM) (by simpa using hPβM) (by simpa using hLeβM)
          (by simpa using hQleM) rfl).mp hQleEq
      have hFM' := (realize_forcesMemF (csIterPoset M spec hβIn) rfl rfl
        (by simpa using hopM) (by simpa using hQleM)).mp hFM
      dsimp only
      rw [csIterStageQ_Qle, ← hτ'App, ← hτApp, ← hr'Eq', ← hopEq', ← hQleEq']
      exact hFM'
    · intro hprLe
      obtain ⟨p', hp', p, hp, rfl⟩ := ZFSet.mem_prod.mp ((csIterPoset M spec hα).le_subset hprLe)
      have hp'M := hT hPαM hp'; have hpM := hT hPαM hp
      obtain ⟨_, _, hDomSub, hAllβ⟩ := (csIterPoset_le_iff spec hα).mp hprLe
      refine ⟨p', hp', ?_⟩
      rw [realize_bex_of_transitive hT hPαM]; refine ⟨p, hp, ?_⟩
      rw [realize_and, realize_isPair hT hprM, realize_ex]
      refine ⟨rfl, dom p', dom_mem hp'M, ?_⟩
      rw [realize_and, realize_isDomF hp'M (dom_mem hp'M), realize_ex]
      refine ⟨rfl, dom p, dom_mem hpM, ?_⟩
      rw [realize_and, realize_isDomF hpM (dom_mem hpM), realize_and,
        realize_subset hT (dom_mem hpM), realize_ball_of_transitive hT (dom_mem hpM)]
      refine ⟨rfl, hDomSub, fun β hβd => ?_⟩
      have hβα : β ∈ α := ((mem_csIterP spec hα).mp hp).2.2.1 hβd
      have hβκ : β ∈ κ := csIter_subset_kappa spec hα hβα
      have hβIn : β ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hβκ
      have hβM : β ∈ M.carrier := hT hαM hβα
      have hPβM := csIterP_mem spec hβM; have hLeβM := csIterLe_mem spec hβM
      have hτ'M := apply_mem hp'M hβM; have hτM := apply_mem hpM hβM
      have hr'M := restrict_mem hp'M hβM
      have hopM := opairName_mem (TransitiveModel.empty_mem M.carrier) hτ'M hτM
      have hQleM := spec.stageQle_mem β _ _ hβM hPβM hLeβM
      have hFM : ForcesMem (csIterPoset M spec hβIn) (restrict p' β)
          (opairName ∅ (apply p' β) (apply p β))
          (spec.stageQle β (csIterP M spec β) (csIterLe M spec β)) := by
        have h := hAllβ β hβα hβd; dsimp only at h; rwa [csIterStageQ_Qle] at h
      simp only [realize_ex]
      refine ⟨csIterP M spec β, hPβM, csIterLe M spec β, hLeβM, apply p' β, hτ'M,
        apply p β, hτM, restrict p' β, hr'M, opairName ∅ (apply p' β) (apply p β), hopM,
        spec.stageQle β (csIterP M spec β) (csIterLe M spec β), hQleM, ?_⟩
      simp only [realize_and]
      refine ⟨?_,
        (realize_pairMemF hp'M).mpr
          (pair_apply_mem ((mem_csIterP spec hα).mp hp').2.1 (hDomSub hβd)),
        (realize_pairMemF hpM).mpr (pair_apply_mem ((mem_csIterP spec hα).mp hp).2.1 hβd),
        (realize_isRestrictF hp'M hβM hr'M).mpr rfl,
        (realize_isOpairName0F hτ'M hτM hopM).mpr rfl,
        (realize_isPfaStageQleF hfM hPβM hLeβM hQleM rfl).mpr rfl,
        (realize_forcesMemF (csIterPoset M spec hβIn) rfl rfl hopM hQleM).mpr hFM⟩
      rw [realize_ex]
      exact ⟨ZFSet.pair (csIterP M spec β) (csIterLe M spec β),
        TransitiveModel.pair_mem hPβM hLeβM,
        (realize_isPair hT (TransitiveModel.pair_mem hPβM hLeβM)).mpr rfl,
        (realize_pairMemF hgM).mpr (hgLt β hβα)⟩
  constructor
  · intro hall; ext pr
    constructor
    · intro hpr
      have h := hall pr (hT hLeαM hpr); rw [realize_iff, realize_mem] at h
      exact (hOne pr (hT hLeαM hpr)).mp (h.mp hpr)
    · intro hpr
      have h := hall pr (hT (csIterLe_mem spec hαM) hpr); rw [realize_iff, realize_mem] at h
      exact h.mpr ((hOne pr (hT (csIterLe_mem spec hαM) hpr)).mpr hpr)
  · rintro rfl pr hprM
    rw [realize_iff, realize_mem]; exact (hOne pr hprM).symm

theorem realize_isPfaIterGraphF_self (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier) :
    Realize M.carrier ZFFormula.isPfaIterGraphF
      (envCons κ (envCons f (envCons (pfaIterFullGraph M hκM hκOrd hfM)
        (envCons trivB (envCons trivQP (envCons trivQle
          (envCons ZFSet.omega.{u} (fun _ => ∅)))))))) := by
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  let spec := pfaIterSpec M hκM hκOrd hfM
  let g := pfaIterFullGraph M hκM hκOrd hfM
  have hgM : g ∈ M.carrier := pfaIterFullGraph_mem M hκM hκOrd hfM
  have hgFn : IsFunction g :=
    ⟨fun pr hpr => let ⟨α, _, hEq⟩ := (mem_pfaIterFullGraph hκM hκOrd hfM).mp hpr; ⟨α, _, hEq⟩,
     fun α y₁ y₂ h1 h2 => by
       obtain ⟨α₁, _, hE1⟩ := (mem_pfaIterFullGraph hκM hκOrd hfM).mp h1
       obtain ⟨α₂, _, hE2⟩ := (mem_pfaIterFullGraph hκM hκOrd hfM).mp h2
       obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
       obtain ⟨hA, hY⟩ := ZFSet.pair_inj.mp hE2; rw [hY, hA]⟩
  have hDomG : dom g = insert κ κ := by
    ext α; rw [mem_dom, ZFSet.mem_insert_iff]
    exact ⟨fun ⟨_, hy⟩ => let ⟨_, hα', hEq⟩ := (mem_pfaIterFullGraph hκM hκOrd hfM).mp hy
        (ZFSet.pair_inj.mp hEq).1 ▸ ZFSet.mem_insert_iff.mp hα',
      fun hα => ⟨_, (mem_pfaIterFullGraph hκM hκOrd hfM).mpr ⟨α, ZFSet.mem_insert_iff.mpr hα, rfl⟩⟩⟩
  have hInG : ∀ α ∈ insert κ κ,
      ZFSet.pair α (ZFSet.pair (csIterP M spec α) (csIterLe M spec α)) ∈ g := fun α hα =>
    (mem_pfaIterFullGraph hκM hκOrd hfM).mpr ⟨α, hα, rfl⟩
  unfold ZFFormula.isPfaIterGraphF
  rw [realize_and, realize_isFunctionF hgM, realize_and, realize_ex, realize_all]
  refine ⟨hgFn, ⟨insert κ κ, TransitiveModel.insert_mem hκM hκM, ?_⟩, fun α hαM => ?_⟩
  · rw [realize_and, realize_isDomF (by simpa using hgM) (TransitiveModel.insert_mem hκM hκM),
      realize_all]
    refine ⟨hDomG.symm, fun x _ => ?_⟩
    rw [realize_iff, realize_mem, realize_or, realize_eq, realize_mem]
    exact ZFSet.mem_insert_iff
  · rw [realize_imp, realize_or, realize_eq, realize_mem]
    intro hαIn
    have hα : α ∈ insert κ κ := ZFSet.mem_insert_iff.mpr hαIn
    have hPαM := csIterP_mem spec hαM; have hLeαM := csIterLe_mem spec hαM
    rw [realize_ex]; refine ⟨csIterP M spec α, hPαM, ?_⟩
    rw [realize_ex]; refine ⟨csIterLe M spec α, hLeαM, ?_⟩
    rw [realize_and, realize_ex, realize_and]
    refine ⟨⟨ZFSet.pair (csIterP M spec α) (csIterLe M spec α),
        TransitiveModel.pair_mem hPαM hLeαM,
        (realize_isPair hT (TransitiveModel.pair_mem hPαM hLeαM)).mpr rfl,
        (realize_pairMemF (by simpa using hgM)).mpr (hInG α hα)⟩,
      (realize_isPfaIterPClauseF M hκM hκOrd hfM hgM hgFn hα hPαM (fun β hβα =>
        hInG β (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα hβα)))).mpr rfl,
      (realize_isPfaIterLeClauseF M hκM hκOrd hfM hgM hgFn hα hLeαM (fun β hβα =>
        hInG β (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα hβα)))).mpr rfl⟩

/-- Uniqueness of `isPfaIterGraphF`: any `g ∈ M` satisfying `isPfaIterGraphF` equals
`pfaIterFullGraph M hκM hκOrd hfM`! -/
theorem eq_pfaIterFullGraph_of_realize (M : CTM.{u}) {κ f g : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier) (hgM : g ∈ M.carrier)
    (hReal : Realize M.carrier ZFFormula.isPfaIterGraphF
      (envCons κ (envCons f (envCons g (envCons trivB (envCons trivQP (envCons trivQle
        (envCons ZFSet.omega.{u} (fun _ => ∅))))))))) :
    g = pfaIterFullGraph M hκM hκOrd hfM := by
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  let spec := pfaIterSpec M hκM hκOrd hfM
  unfold ZFFormula.isPfaIterGraphF at hReal
  rw [realize_and, realize_isFunctionF hgM, realize_and, realize_ex, realize_all] at hReal
  obtain ⟨hgFn, ⟨d, hdM, hdR⟩, hAllα⟩ := hReal
  rw [realize_and, realize_isDomF hgM hdM, realize_all] at hdR
  obtain ⟨hdEq, hdAll⟩ := hdR
  simp only [envCons_zero, envCons_succ] at hdEq; subst hdEq
  have hDomG : dom g = insert κ κ := by
    ext x; rw [ZFSet.mem_insert_iff]
    constructor
    · intro hx
      have h := hdAll x (hT (dom_mem hgM) hx)
      rw [realize_iff, realize_mem, realize_or, realize_eq, realize_mem] at h; exact h.mp hx
    · rintro (hEq | hxκ)
      · subst hEq; have h := hdAll x hκM
        rw [realize_iff, realize_mem, realize_or, realize_eq, realize_mem] at h
        exact h.mpr (Or.inl rfl)
      · have h := hdAll x (hT hκM hxκ)
        rw [realize_iff, realize_mem, realize_or, realize_eq, realize_mem] at h
        exact h.mpr (Or.inr hxκ)
  have hAt : ∀ α, α ∈ insert κ κ →
      ZFSet.pair α (ZFSet.pair (csIterP M spec α) (csIterLe M spec α)) ∈ g := by
    intro α; induction α using ZFSet.inductionOn with
    | h α ih =>
      intro hα
      have hαM : α ∈ M.carrier := csIter_mem_M spec hα
      have hαR := hAllα α hαM
      rw [realize_imp, realize_or, realize_eq, realize_mem] at hαR
      have hEx := hαR (ZFSet.mem_insert_iff.mp hα)
      rw [realize_ex] at hEx; obtain ⟨Pα, hPαM, hEx2⟩ := hEx
      rw [realize_ex] at hEx2; obtain ⟨leα, hLeαM, hBody⟩ := hEx2
      rw [realize_and, realize_ex, realize_and] at hBody
      obtain ⟨⟨w, hwM, hwR⟩, hPR, hLeR⟩ := hBody
      rw [realize_and, realize_isPair hT hwM, realize_pairMemF hgM] at hwR
      obtain ⟨hwEq, hwG⟩ := hwR
      simp only [envCons_zero, envCons_succ] at hwEq; subst hwEq
      have hgLt := fun β hβα =>
        ih β hβα (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα hβα))
      have hPαEq : Pα = csIterP M spec α :=
        (realize_isPfaIterPClauseF M hκM hκOrd hfM hgM hgFn hα hPαM hgLt).mp hPR
      subst hPαEq
      have hLeαEq : leα = csIterLe M spec α :=
        (realize_isPfaIterLeClauseF M hκM hκOrd hfM hgM hgFn hα hLeαM hgLt).mp hLeR
      exact hLeαEq ▸ hwG
  ext pr; rw [mem_pfaIterFullGraph hκM hκOrd hfM]
  exact ⟨fun hpr => let ⟨α, y, hEq⟩ := hgFn.1 pr hpr
      have hα : α ∈ insert κ κ := hDomG ▸ mem_dom.mpr ⟨y, hEq ▸ hpr⟩
      ⟨α, hα, hEq.trans (congrArg (ZFSet.pair α) (hgFn.2 α y _ (hEq ▸ hpr) (hAt α hα)))⟩,
    fun ⟨α, hα, hEq⟩ => hEq ▸ hAt α hα⟩

private theorem pfaIter_stage_kappa_eq_of_lt (M : CTM.{u}) {κ f lam U : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfM : f ∈ M.carrier)
    (hlamM : lam ∈ M.carrier)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    (hκLt : κ ∈ ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU κ)
    (hStageLt : ∀ α ∈ κ,
      csIterP (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
          (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) α =
        csIterP M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) α ∧
      csIterLe (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
          (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) α =
        csIterLe M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) α) :
    csIterP (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
      (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) κ =
      csIterP M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) κ ∧
    csIterLe (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
      (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) κ =
      csIterLe M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) κ := by
  have : TransitiveModel M.carrier := M.model
  have hκM := hSC.1; have hWκ := hSC.2.1; have hκReg := hSC.2.2.1; have hκOrd := hκReg.1.1
  let N_U := ultrapowerCTM M hκM hWκ hlamM hU
  have : TransitiveModel N_U.carrier := N_U.model
  let j_U := ultrapowerEmb M.carrier hκM hWκ hlamM hU
  have hκ'N := ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hκM
  have hκ'Ord := ultrapowerEmb_isOrdinal hκM hWκ hlamM hU hκM hκOrd
  have hf'N := ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hfM
  let specM := pfaIterSpec M hκM hκOrd hfM
  let specN := pfaIterSpec N_U hκ'N hκ'Ord hf'N
  have hκIn' : κ ∈ insert (j_U κ) (j_U κ) := ZFSet.mem_insert_of_mem (j_U κ) hκLt
  have hκN : κ ∈ N_U.carrier := ord_mem_ultrapowerCarrier hκM hWκ hlamM hU hκM hκOrd
  have hStageκP : csIterP N_U specN κ = csIterP M specM κ := by
    ext p
    constructor
    · intro hp
      obtain ⟨hpN, hpFn, hDomSub, hDomCntN, hCoords⟩ := (mem_csIterP specN hκIn').mp hp
      have hpM : p ∈ M.carrier := ultrapowerCarrier_subset hκM hWκ hlamM hU hpN
      have hDomCntM : IsCountableIn M.carrier (dom p) :=
        let ⟨e, heN, heInj⟩ := hDomCntN
        ⟨e, ultrapowerCarrier_subset hκM hWκ hlamM hU heN, heInj⟩
      obtain ⟨α, hακ, hαBd⟩ := exists_bound_lt_of_regular hκM hκReg hWκ (dom_mem hpM) hDomSub
        ⟨ZFSet.omega.{u}, hWκ, hDomCntM⟩
      have hαIn' : α ∈ insert (j_U κ) (j_U κ) :=
        ZFSet.mem_insert_of_mem (j_U κ) (hκ'Ord.isTransitive.mem_trans hακ hκLt)
      have hpNα : p ∈ csIterP N_U specN α :=
        (mem_csIterP specN hαIn').mpr ⟨hpN, hpFn, fun β hβd => hαBd β hβd, hDomCntN,
          fun β hβα hβd => hCoords β (hκOrd.isTransitive.mem_trans hβα hακ) hβd⟩
      exact csIterP_mono specM (TransitiveModel.trans hκM hακ) hκM
        (fun z hz => hκOrd.isTransitive.mem_trans hz hακ) ((hStageLt α hακ).1 ▸ hpNα)
    · intro hp
      obtain ⟨hpM, hpFn, hDomSub, hDomCnt, hCoords⟩ :=
        (mem_csIterP specM (ZFSet.mem_insert κ κ)).mp hp
      obtain ⟨α, hακ, hαBd⟩ := exists_bound_lt_of_regular hκM hκReg hWκ (dom_mem hpM) hDomSub
        ⟨ZFSet.omega.{u}, hWκ, hDomCnt⟩
      have hpMα : p ∈ csIterP M specM α :=
        (mem_csIterP specM (ZFSet.mem_insert_of_mem κ hακ)).mpr
          ⟨hpM, hpFn, fun β hβd => hαBd β hβd, hDomCnt,
           fun β hβα hβd => hCoords β (hκOrd.isTransitive.mem_trans hβα hακ) hβd⟩
      have hpNα : p ∈ csIterP N_U specN α := (hStageLt α hακ).1.symm ▸ hpMα
      exact csIterP_mono specN (TransitiveModel.trans (M := N_U.carrier) hκN hακ) hκN
        (fun z hz => hκOrd.isTransitive.mem_trans hz hακ) hpNα
  have hOrdMax : ∀ α' ∈ κ, ∀ α ∈ κ, α' ∪ α ∈ κ := fun α' hα'κ α hακ => by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hκOrd.mem hα'κ) (hκOrd.mem hακ) with hlt | hEq | hgt
    · have hE : α' ∪ α = α := by
        ext z; rw [ZFSet.mem_union]
        exact ⟨fun h => h.elim (fun hz => (hκOrd.mem hακ).isTransitive.mem_trans hz hlt) id, Or.inr⟩
      rw [hE]; exact hακ
    · have hE : α' ∪ α = α' := by subst hEq; ext z; simp
      rw [hE]; exact hα'κ
    · have hE : α' ∪ α = α' := by
        ext z; rw [ZFSet.mem_union]
        exact ⟨fun h => h.elim id (fun hz => (hκOrd.mem hα'κ).isTransitive.mem_trans hz hgt),
          Or.inl⟩
      rw [hE]; exact hα'κ
  have hStageκLe : csIterLe N_U specN κ = csIterLe M specM κ := by
    ext pr
    constructor
    · intro hpr
      obtain ⟨p', hp', p, hp, rfl⟩ :=
        ZFSet.mem_prod.mp ((csIterPoset N_U specN hκIn').le_subset hpr)
      obtain ⟨_, _, hDomSub, hAllβ⟩ := (csIterPoset_le_iff specN hκIn').mp hpr
      have hp'M : p' ∈ csIterP M specM κ := hStageκP ▸ hp'
      have hpM : p ∈ csIterP M specM κ := hStageκP ▸ hp
      obtain ⟨hp'MM, _, hDom'Sub, hDom'Cnt, _⟩ := (mem_csIterP specM (ZFSet.mem_insert κ κ)).mp hp'M
      obtain ⟨hpMM, _, hDomPSub, hDomPCnt, _⟩ := (mem_csIterP specM (ZFSet.mem_insert κ κ)).mp hpM
      obtain ⟨α', hα'κ, hα'Bd⟩ := exists_bound_lt_of_regular hκM hκReg hWκ (dom_mem hp'MM)
        hDom'Sub ⟨ZFSet.omega.{u}, hWκ, hDom'Cnt⟩
      obtain ⟨α, hακ, hαBd⟩ := exists_bound_lt_of_regular hκM hκReg hWκ (dom_mem hpMM)
        hDomPSub ⟨ZFSet.omega.{u}, hWκ, hDomPCnt⟩
      have hγκ := hOrdMax α' hα'κ α hακ
      have hγIn' : α' ∪ α ∈ insert (j_U κ) (j_U κ) :=
        ZFSet.mem_insert_of_mem (j_U κ) (hκ'Ord.isTransitive.mem_trans hγκ hκLt)
      have hp'Nγ : p' ∈ csIterP N_U specN (α' ∪ α) := by
        have hS := (mem_csIterP specN hκIn').mp hp'
        exact (mem_csIterP specN hγIn').mpr ⟨hS.1, hS.2.1,
          fun β hβd => ZFSet.mem_union.mpr (Or.inl (hα'Bd β hβd)), hS.2.2.2.1,
          fun β hβγ hβd => hS.2.2.2.2 β (hκOrd.isTransitive.mem_trans hβγ hγκ) hβd⟩
      have hpNγ : p ∈ csIterP N_U specN (α' ∪ α) := by
        have hS := (mem_csIterP specN hκIn').mp hp
        exact (mem_csIterP specN hγIn').mpr ⟨hS.1, hS.2.1,
          fun β hβd => ZFSet.mem_union.mpr (Or.inr (hαBd β hβd)), hS.2.2.2.1,
          fun β hβγ hβd => hS.2.2.2.2 β (hκOrd.isTransitive.mem_trans hβγ hγκ) hβd⟩
      have hLeMγ : ZFSet.pair p' p ∈ csIterLe M specM (α' ∪ α) :=
        (hStageLt (α' ∪ α) hγκ).2 ▸ (csIterPoset_le_iff specN hγIn').mpr ⟨hp'Nγ, hpNγ, hDomSub,
          fun β hβγ hβd => hAllβ β (hκOrd.isTransitive.mem_trans hβγ hγκ) hβd⟩
      have hLeMγ' := (csIterPoset_le_iff specM (ZFSet.mem_insert_of_mem κ hγκ)).mp hLeMγ
      exact (csIterPoset_le_iff specM (ZFSet.mem_insert κ κ)).mpr ⟨hp'M, hpM, hDomSub,
        fun β _ hβd => hLeMγ'.2.2.2 β (ZFSet.mem_union.mpr (Or.inr (hαBd β hβd))) hβd⟩
    · intro hpr
      obtain ⟨p', hp', p, hp, rfl⟩ :=
        ZFSet.mem_prod.mp ((csIterPoset M specM (ZFSet.mem_insert κ κ)).le_subset hpr)
      obtain ⟨_, _, hDomSub, hAllβ⟩ := (csIterPoset_le_iff specM (ZFSet.mem_insert κ κ)).mp hpr
      obtain ⟨hp'MM, _, hDom'Sub, hDom'Cnt, _⟩ := (mem_csIterP specM (ZFSet.mem_insert κ κ)).mp hp'
      obtain ⟨hpMM, _, hDomPSub, hDomPCnt, _⟩ := (mem_csIterP specM (ZFSet.mem_insert κ κ)).mp hp
      obtain ⟨α', hα'κ, hα'Bd⟩ := exists_bound_lt_of_regular hκM hκReg hWκ (dom_mem hp'MM)
        hDom'Sub ⟨ZFSet.omega.{u}, hWκ, hDom'Cnt⟩
      obtain ⟨α, hακ, hαBd⟩ := exists_bound_lt_of_regular hκM hκReg hWκ (dom_mem hpMM)
        hDomPSub ⟨ZFSet.omega.{u}, hWκ, hDomPCnt⟩
      have hγκ := hOrdMax α' hα'κ α hακ
      have hp'Mγ : p' ∈ csIterP M specM (α' ∪ α) := by
        have hS := (mem_csIterP specM (ZFSet.mem_insert κ κ)).mp hp'
        exact (mem_csIterP specM (ZFSet.mem_insert_of_mem κ hγκ)).mpr ⟨hS.1, hS.2.1,
          fun β hβd => ZFSet.mem_union.mpr (Or.inl (hα'Bd β hβd)), hS.2.2.2.1,
          fun β hβγ hβd => hS.2.2.2.2 β (hκOrd.isTransitive.mem_trans hβγ hγκ) hβd⟩
      have hpMγ : p ∈ csIterP M specM (α' ∪ α) := by
        have hS := (mem_csIterP specM (ZFSet.mem_insert κ κ)).mp hp
        exact (mem_csIterP specM (ZFSet.mem_insert_of_mem κ hγκ)).mpr ⟨hS.1, hS.2.1,
          fun β hβd => ZFSet.mem_union.mpr (Or.inr (hαBd β hβd)), hS.2.2.2.1,
          fun β hβγ hβd => hS.2.2.2.2 β (hκOrd.isTransitive.mem_trans hβγ hγκ) hβd⟩
      have hγIn' : α' ∪ α ∈ insert (j_U κ) (j_U κ) :=
        ZFSet.mem_insert_of_mem (j_U κ) (hκ'Ord.isTransitive.mem_trans hγκ hκLt)
      have hLeNγ : ZFSet.pair p' p ∈ csIterLe N_U specN (α' ∪ α) :=
        (hStageLt (α' ∪ α) hγκ).2.symm ▸
          (csIterPoset_le_iff specM (ZFSet.mem_insert_of_mem κ hγκ)).mpr
            ⟨hp'Mγ, hpMγ, hDomSub,
              fun β hβγ hβd => hAllβ β (hκOrd.isTransitive.mem_trans hβγ hγκ) hβd⟩
      have hLeNγ' := (csIterPoset_le_iff specN hγIn').mp hLeNγ
      exact (csIterPoset_le_iff specN hκIn').mpr
        ⟨show p' ∈ csIterP N_U specN κ from hStageκP.symm ▸ hp',
         show p ∈ csIterP N_U specN κ from hStageκP.symm ▸ hp, hDomSub,
         fun β _ hβd => hLeNγ'.2.2.2 β (ZFSet.mem_union.mpr (Or.inr (hαBd β hβd))) hβd⟩
  exact ⟨hStageκP, hStageκLe⟩

/-- **Ultrapower Agreement Theorem (`pfaIter_ultrapower_eq`)**:
for any normal fine `κ`-complete ultrafilter `U` on `P_κ(λ)` (`κ ⊆ λ`), the ultrapower embedding
`j_U : M ≺ N_U` maps `pfaIterPoset M κ f` to `pfaIterPoset N_U (j_U κ) (j_U f)`, fixes every
condition `p ∈ P_κ`, and the length-`κ` initial segment of `pfaIterSpec N_U (j_U κ) (j_U f)`
IS literally `pfaIterPoset M κ f`! -/
theorem pfaIter_ultrapower_eq (M : CTM.{u}) {κ f lam U : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfM : f ∈ M.carrier)
    (hfFunc : ZFSet.IsFunc κ (vStageIn M.carrier κ) f)
    (hlamM : lam ∈ M.carrier) (hlamOrd : ZFSet.IsOrdinal lam) (hκLam : κ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U) :
    κ ∈ ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU κ ∧
    ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU
        (csIterP M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) κ) =
      csIterP (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
          (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM))
        (ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU κ) ∧
    ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU
        (csIterLe M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) κ) =
      csIterLe (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
          (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM))
        (ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU κ) ∧
    csIterP (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
          (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) κ =
      csIterP M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) κ ∧
    csIterLe (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
          (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) κ =
      csIterLe M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) κ ∧
    (∀ p ∈ csIterP M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) κ,
      ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU p = p) := by
  have : TransitiveModel M.carrier := M.model
  have hκM : κ ∈ M.carrier := hSC.1
  have hWκ : ZFSet.omega.{u} ∈ κ := hSC.2.1
  have hκReg : IsRegularCardinalIn M.carrier κ := hSC.2.2.1
  have hκCard : IsCardinalIn M.carrier κ := hκReg.1
  have hκOrd : ZFSet.IsOrdinal κ := hκCard.1
  let N_U := ultrapowerCTM M hκM hWκ hlamM hU
  have : TransitiveModel N_U.carrier := N_U.model
  let j_U := ultrapowerEmb M.carrier hκM hWκ hlamM hU
  have hκ'N : j_U κ ∈ N_U.carrier := ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hκM
  have hκ'Ord : ZFSet.IsOrdinal (j_U κ) := ultrapowerEmb_isOrdinal hκM hWκ hlamM hU hκM hκOrd
  have hf'N : j_U f ∈ N_U.carrier := ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hfM
  have hSmallV : ∀ α ∈ κ, ∃ γ ∈ κ, HasInjectionIn M.carrier (vStageIn M.carrier α) γ :=
    fun α hα => exists_lt_hasInjectionIn_vStageIn_of_isSupercompactIn hSC hα
  have hjFix : ∀ x ∈ vStageIn M.carrier κ, j_U x = x := fun x hx =>
    j_U_eq_self_of_mem_vStageIn hκM hWκ hκOrd hSmallV hlamM hU hx
  have hLamLt : lam ∈ j_U κ := j_U_kappa_gt_lambda hκM hWκ hκCard hlamM hlamOrd hU
  have hκLt : κ ∈ j_U κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hκOrd hlamOrd with hlt | rfl | hgt
    · exact hκ'Ord.isTransitive.mem_trans hlt hLamLt
    · exact hLamLt
    · exact (ZFSet.mem_irrefl lam (hκLam hgt)).elim
  let specM := pfaIterSpec M hκM hκOrd hfM
  let specN := pfaIterSpec N_U hκ'N hκ'Ord hf'N
  have h0V : (∅ : ZFSet.{u}) ∈ vStageIn M.carrier κ := empty_mem_vStageIn hκM hWκ hκOrd
  have hTrivBV : trivB ∈ vStageIn M.carrier κ := singleton_mem_vStageIn hκM hWκ hκCard h0V
  have hTrivQPV : trivQP ∈ vStageIn M.carrier κ := by
    have hEq : trivQP = {ZFSet.pair ∅ ∅} := by
      ext z; change z ∈ check (∅ : ZFSet.{u}) {∅} ↔ _; rw [mem_check, ZFSet.mem_singleton]
      have h0 : check (∅ : ZFSet.{u}) ∅ = ∅ := by ext w; simp [mem_check]
      refine ⟨fun ⟨y, hy, hE⟩ => ?_, fun hE => ⟨∅, ZFSet.mem_singleton.mpr rfl, ?_⟩⟩
      · rw [ZFSet.mem_singleton.mp hy, h0] at hE; exact hE
      · rw [h0]; exact hE
    rw [hEq]; exact singleton_mem_vStageIn hκM hWκ hκCard (pair_mem_vStageIn hκM hWκ hκCard h0V h0V)
  have hTrivQleV : trivQle ∈ vStageIn M.carrier κ := by
    have hChk0 : check (∅ : ZFSet.{u}) ∅ = ∅ := by ext w; simp [mem_check]
    have hChkSing : ∀ a, check (∅ : ZFSet.{u}) {a} = {ZFSet.pair (check ∅ a) ∅} := fun a => by
      ext z; rw [mem_check, ZFSet.mem_singleton]
      exact ⟨fun ⟨y, hy, hE⟩ => (ZFSet.mem_singleton.mp hy) ▸ hE,
        fun hE => ⟨a, ZFSet.mem_singleton.mpr rfl, hE⟩⟩
    have hPair0 : ZFSet.pair (∅ : ZFSet.{u}) ∅ = { {∅} } := by ext z; simp [ZFSet.pair]
    unfold trivQle; rw [hChkSing, hPair0, hChkSing, hChkSing, hChk0]
    have h1 := pair_mem_vStageIn hκM hWκ hκCard h0V h0V
    have h2 := pair_mem_vStageIn hκM hWκ hκCard (singleton_mem_vStageIn hκM hWκ hκCard h1) h0V
    have h3 := pair_mem_vStageIn hκM hWκ hκCard (singleton_mem_vStageIn hκM hWκ hκCard h2) h0V
    exact singleton_mem_vStageIn hκM hWκ hκCard h3
  have hWV : ZFSet.omega.{u} ∈ vStageIn M.carrier κ :=
    (mem_vStageIn_iff hκM hκOrd).mpr ⟨TransitiveModel.omega_mem, ZFSet.rank_lt_of_mem hWκ⟩
  let gM := pfaIterFullGraph M hκM hκOrd hfM
  have hgMM : gM ∈ M.carrier := pfaIterFullGraph_mem M hκM hκOrd hfM
  have hRealM := realize_isPfaIterGraphF_self M hκM hκOrd hfM
  have hRealN := (ultrapowerEmb_elementary hκM hWκ hlamM hU ZFFormula.isPfaIterGraphF
    (envCons κ (envCons f (envCons gM (envCons trivB (envCons trivQP (envCons trivQle
      (envCons ZFSet.omega.{u} (fun _ => ∅))))))))
    (fun i => by
      rcases i with _ | _ | _ | _ | _ | _ | _ | i
      · exact hκM
      · exact hfM
      · exact hgMM
      · exact trivB_mem
      · exact trivQP_mem
      · exact trivQle_mem
      · exact TransitiveModel.omega_mem
      · exact TransitiveModel.empty_mem M.carrier)).mp hRealM
  have hEnvN : (j_U ∘ envCons κ (envCons f (envCons gM (envCons trivB (envCons trivQP
      (envCons trivQle (envCons ZFSet.omega.{u} (fun _ => ∅)))))))) =
      envCons (j_U κ) (envCons (j_U f) (envCons (j_U gM) (envCons trivB (envCons trivQP
        (envCons trivQle (envCons ZFSet.omega.{u} (fun _ => ∅))))))) := by
    funext i; rcases i with _ | _ | _ | _ | _ | _ | _ | i
    · rfl
    · rfl
    · rfl
    · exact hjFix trivB hTrivBV
    · exact hjFix trivQP hTrivQPV
    · exact hjFix trivQle hTrivQleV
    · exact hjFix ZFSet.omega.{u} hWV
    · exact hjFix ∅ h0V
  rw [hEnvN] at hRealN
  have hjgEq : j_U gM = pfaIterFullGraph N_U hκ'N hκ'Ord hf'N :=
    eq_pfaIterFullGraph_of_realize N_U hκ'N hκ'Ord hf'N
      (ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hgMM) hRealN
  have hjPair : ∀ a b, a ∈ M.carrier → b ∈ M.carrier →
      j_U (ZFSet.pair a b) = ZFSet.pair (j_U a) (j_U b) := fun a b haM hbM => by
    have hR := (ultrapowerEmb_elementary hκM hWκ hlamM hU (ZFFormula.isPair 0 1 2)
      (envCons a (envCons b (envCons (ZFSet.pair a b) (fun _ => ∅))))
      (fun i => by rcases i with _ | _ | _ | i <;>
        [exact haM; exact hbM; exact TransitiveModel.pair_mem haM hbM;
         exact TransitiveModel.empty_mem M.carrier])).mp
      ((realize_isPair (TransitiveModel.trans (M := M.carrier))
        (TransitiveModel.pair_mem haM hbM)).mpr rfl)
    exact (realize_isPair (TransitiveModel.trans (M := N_U.carrier))
      (ultrapowerEmb_mem_carrier hκM hWκ hlamM hU (TransitiveModel.pair_mem haM hbM))).mp hR
  have hκInG : ZFSet.pair κ (ZFSet.pair (csIterP M specM κ) (csIterLe M specM κ)) ∈ gM :=
    (mem_pfaIterFullGraph hκM hκOrd hfM).mpr ⟨κ, ZFSet.mem_insert κ κ, rfl⟩
  have hjκInG : ZFSet.pair (j_U κ) (ZFSet.pair (j_U (csIterP M specM κ))
      (j_U (csIterLe M specM κ))) ∈ pfaIterFullGraph N_U hκ'N hκ'Ord hf'N := by
    rw [← hjgEq, ← hjPair _ _ (csIterP_mem specM hκM) (csIterLe_mem specM hκM),
      ← hjPair _ _ hκM (TransitiveModel.pair_mem (csIterP_mem specM hκM) (csIterLe_mem specM hκM))]
    exact (ultrapowerEmb_mem_iff hκM hWκ hlamM hU
      (TransitiveModel.pair_mem hκM
        (TransitiveModel.pair_mem (csIterP_mem specM hκM) (csIterLe_mem specM hκM))) hgMM).mpr hκInG
  obtain ⟨α', _, hEqκ'⟩ := (mem_pfaIterFullGraph hκ'N hκ'Ord hf'N).mp hjκInG
  obtain ⟨hα'Eq, hPLeEq⟩ := ZFSet.pair_inj.mp hEqκ'
  rw [← hα'Eq] at hPLeEq
  obtain ⟨hjP, hjLe⟩ := ZFSet.pair_inj.mp hPLeEq
  have hStageLt : ∀ α ∈ κ, csIterP N_U specN α = csIterP M specM α ∧
      csIterLe N_U specN α = csIterLe M specM α := by
    intro α hακ
    have hαM := TransitiveModel.trans hκM hακ
    have hαV : α ∈ vStageIn M.carrier κ :=
      (mem_vStageIn_iff hκM hκOrd).mpr ⟨hαM, ZFSet.rank_lt_of_mem hακ⟩
    obtain ⟨hPαV, hLeαV⟩ := pfaIter_stage_mem_vStageIn M hSC hfM hfFunc α hακ
    have hIn : ZFSet.pair α (ZFSet.pair (csIterP M specM α) (csIterLe M specM α)) ∈ gM :=
      (mem_pfaIterFullGraph hκM hκOrd hfM).mpr ⟨α, ZFSet.mem_insert_of_mem κ hακ, rfl⟩
    have hjIn : ZFSet.pair α (ZFSet.pair (csIterP M specM α) (csIterLe M specM α)) ∈
        pfaIterFullGraph N_U hκ'N hκ'Ord hf'N := by
      have hPrV := pair_mem_vStageIn hκM hWκ hκCard hαV
        (pair_mem_vStageIn hκM hWκ hκCard hPαV hLeαV)
      rw [← hjgEq, ← hjFix _ hPrV]
      exact (ultrapowerEmb_mem_iff hκM hWκ hlamM hU
        ((mem_vStageIn_iff hκM hκOrd).mp hPrV).1 hgMM).mpr hIn
    obtain ⟨α'', _, hEq⟩ := (mem_pfaIterFullGraph hκ'N hκ'Ord hf'N).mp hjIn
    obtain ⟨hA, hPL⟩ := ZFSet.pair_inj.mp hEq
    rw [← hA] at hPL
    exact (ZFSet.pair_inj.mp hPL).imp Eq.symm Eq.symm
  obtain ⟨hStageκP, hStageκLe⟩ :=
    pfaIter_stage_kappa_eq_of_lt M hSC hfM hlamM hU hκLt hStageLt
  exact ⟨hκLt, hjP, hjLe, hStageκP, hStageκLe, fun p hp =>
    hjFix p (pfaIterPoset_subset_vStageIn M hSC hfM hfFunc hp)⟩

/-! ### Part 4B: `κ`-cc Cardinal Preservation, Two-Way Name Mixing, and Ultrapower Properness -/

private theorem definable3_forcesPairMem_pfa {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {τ : ZFSet.{u}} (hτM : τ ∈ M) :
    Definable3 M (fun q x y =>
      ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) := by
  have hCk := definable2_check (M := M) poset.one_mem
  have hOp := definable3_opairName (M := M) poset.one_mem
  have hFM := definable3_forcesMem poset
  have hFMτ : Definable2 M (fun q op => ForcesMem poset q op τ) :=
    ((hFM.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hτM).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hEx : DefinablePred M (fun ρ =>
      ∃ cx ∈ M, cx = check poset.one (ρ 1) ∧
      ∃ cy ∈ M, cy = check poset.one (ρ 2) ∧
      ∃ op ∈ M, op = opairName poset.one cx cy ∧
      ForcesMem poset (ρ 0) op τ) :=
    (DefinablePred.ex
      ((hCk.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
        (DefinablePred.ex
          ((hCk.reindex (fun | 0 => 4 | 1 => 0 | n => n)).and
            (DefinablePred.ex
              ((hOp.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)).and
                (hFMτ.reindex (fun | 0 => 3 | 1 => 0 | n => n)))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hEx.of_iff fun ρ hρ =>
    ⟨fun ⟨_, _, rfl, _, _, rfl, _, _, rfl, hF⟩ => hF, fun hF =>
      ⟨_, check_mem poset.one_mem (hρ 1), rfl, _, check_mem poset.one_mem (hρ 2), rfl, _,
       opairName_mem poset.one_mem (check_mem poset.one_mem (hρ 1))
         (check_mem poset.one_mem (hρ 2)), rfl, hF⟩⟩

private theorem hasKappaCC_approx_small (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {κ a b τ p₀ x : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hKcc : HasKappaCC M.carrier poset κ)
    (ha : a ∈ M.carrier) (hb : b ∈ M.carrier) (hτM : τ ∈ M.carrier) (hτName : IsName poset.P τ)
    (hp₀P : p₀ ∈ poset.P) (hx : x ∈ a)
    (hp₀F : Forces poset (ZFFormula.isFunc 0 1 2) p₀
      (envCons (check poset.one a) (envCons (check poset.one b) (envCons τ (fun _ => ∅))))) :
    ∃ δ ∈ κ, HasInjectionIn M.carrier
      (ZFSet.sep (fun y => ∃ q ∈ poset.P, poset.Le q p₀ ∧
        ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) b)
      δ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hxM := hTrans ha hx
  have hp₀M := hTrans poset.P_mem hp₀P
  have hFPM := definable3_forcesPairMem_pfa poset hτM
  have hFMx : Definable2 M.carrier (fun q y =>
      ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) :=
    ((hFPM.reindex (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n)).spec hxM).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  let Ax := ZFSet.sep (fun y => ∃ q ∈ poset.P, poset.Le q p₀ ∧
    ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) b
  have hAxM : Ax ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans poset.P_mem
      (((poset.delta0_le 1 0).spec hp₀M).toDefinable.and hFMx)).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) hb
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice poset.P_mem
  let g := ZFSet.sep (fun p => ∃ y ∈ Ax, ∃ q ∈ poset.P, p = ZFSet.pair y q ∧
      ∃ ξ ∈ γ, ZFSet.pair ξ q ∈ e ∧ poset.Le q p₀ ∧
        ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ ∧
        ∀ η ∈ ξ, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e → poset.Le q' p₀ →
          ¬ ForcesMem poset q' (opairName poset.one (check poset.one x) (check poset.one y)) τ)
    (ZFSet.prod Ax poset.P)
  have hgM : g ∈ M.carrier := by
    have hMin : DefinablePred M.carrier (fun ρ =>
        ∀ η ∈ ρ 0, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e → poset.Le q' p₀ →
          ¬ ForcesMem poset q'
              (opairName poset.one (check poset.one x) (check poset.one (ρ 2))) τ) :=
      (DefinablePred.ball hTrans 0
        (DefinablePred.ball_const hTrans poset.P_mem
          ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).toDefinable.imp
            (((poset.delta0_le 1 0).spec hp₀M).toDefinable.imp
              (hFMx.reindex (fun | 0 => 0 | 1 => 4 | n => n)).not)))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hP : Definable1 M.carrier (fun p => ∃ y ∈ Ax, ∃ q ∈ poset.P, p = ZFSet.pair y q ∧
        ∃ ξ ∈ γ, ZFSet.pair ξ q ∈ e ∧ poset.Le q p₀ ∧
          ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ ∧
          ∀ η ∈ ξ, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e → poset.Le q' p₀ →
            ¬ ForcesMem poset q'
                (opairName poset.one (check poset.one x) (check poset.one y)) τ) :=
      (DefinablePred.bex_const hTrans hAxM
        (DefinablePred.bex_const hTrans poset.P_mem
          ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
            (DefinablePred.bex_const hTrans hγM
              ((Delta0Pred.pair_mem_const hTrans hNe heM 0 1).toDefinable.and
                (((poset.delta0_le 2 0).spec hp₀M).toDefinable.and
                  ((hFMx.reindex (fun | 0 => 1 | 1 => 2 | n => n)).and hMin))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hAxM poset.P_mem)
  have hgmem : ∀ y q, ZFSet.pair y q ∈ g ↔ y ∈ Ax ∧ q ∈ poset.P ∧
      ∃ ξ ∈ γ, ZFSet.pair ξ q ∈ e ∧ poset.Le q p₀ ∧
        ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ ∧
        ∀ η ∈ ξ, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e → poset.Le q' p₀ →
          ¬ ForcesMem poset q' (opairName poset.one (check poset.one x) (check poset.one y)) τ := by
    intro y q; simp only [g, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    exact ⟨fun ⟨⟨hy, hq⟩, _, _, _, _, hp, hr⟩ => by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨hy, hq, hr⟩,
      fun ⟨hy, hq, hr⟩ => ⟨⟨hy, hq⟩, y, hy, q, hq, rfl, hr⟩⟩
  let ρFunc : ℕ → ZFSet.{u} :=
    envCons (check poset.one a) (envCons (check poset.one b) (envCons τ (fun _ => ∅)))
  have hρM : ∀ i, ρFunc i ∈ M.carrier := fun
    | 0 => check_mem poset.one_mem ha | 1 => check_mem poset.one_mem hb
    | 2 => hτM | _ + 3 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρFunc i) := fun
    | 0 => isName_check poset.one_mem_P a | 1 => isName_check poset.one_mem_P b
    | 2 => hτName | _ + 3 => isName_empty poset.P
  have hCompatEq : ∀ y₁ ∈ b, ∀ y₂ ∈ b, ∀ q₁ q₂,
      poset.Le q₁ p₀ → poset.Le q₂ p₀ →
      ForcesMem poset q₁ (opairName poset.one (check poset.one x) (check poset.one y₁)) τ →
      ForcesMem poset q₂ (opairName poset.one (check poset.one x) (check poset.one y₂)) τ →
      poset.Compat q₁ q₂ → y₁ = y₂ := by
    intro y₁ hy₁ y₂ hy₂ q₁ q₂ hq₁p hq₂p hF₁ hF₂ ⟨r, hrP, hrq₁, hrq₂⟩
    obtain ⟨H, hH, hrH⟩ := exists_generic M poset hrP
    have hp₀H := hH.upward hrH hp₀P (hrq₁.trans hq₁p)
    have hq₁H := hH.upward hrH hq₁p.mem_left hrq₁
    have hq₂H := hH.upward hrH hq₂p.mem_left hrq₂
    have hRealH := (truth_lemma hH (ZFFormula.isFunc 0 1 2) hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩
    rw [ZFFormula.realize_isFunc (isTransitiveClass_genericExtension hTrans poset.P H)
      ⟨_, hρM 0, hρN 0, rfl⟩ ⟨_, hρM 1, hρN 1, rfl⟩ ⟨_, hρM 2, hρN 2, rfl⟩] at hRealH
    simp only [Function.comp_apply, ρFunc, envCons_zero, envCons_succ,
      val_check hH.one_mem] at hRealH
    have hm₁ : ZFSet.pair x y₁ ∈ val H τ := by
      have h := (truth_mem hH (opairName_mem poset.one_mem (check_mem poset.one_mem hxM)
          (check_mem poset.one_mem (hTrans hb hy₁))) hτM
        (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P x)
          (isName_check poset.one_mem_P y₁)) hτName).mpr ⟨q₁, hq₁H, hF₁⟩
      rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem] at h
    have hm₂ : ZFSet.pair x y₂ ∈ val H τ := by
      have h := (truth_mem hH (opairName_mem poset.one_mem (check_mem poset.one_mem hxM)
          (check_mem poset.one_mem (hTrans hb hy₂))) hτM
        (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P x)
          (isName_check poset.one_mem_P y₂)) hτName).mpr ⟨q₂, hq₂H, hF₂⟩
      rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem] at h
    exact (isFunction_of_isFunc hRealH).2 x y₁ y₂ hm₁ hm₂
  have hgFunc : ZFSet.IsFunc Ax (ran g) g := by
    refine ⟨fun p hp => ?_, fun y hy => ?_⟩
    · obtain ⟨y, hy, q, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hy, mem_ran.mpr ⟨y, hp⟩⟩
    · obtain ⟨_, q', hq'P, hq'p, hq'F⟩ := ZFSet.mem_sep.mp hy
      let S : Set Ordinal.{u} :=
        { α | ∃ ξ ∈ γ, α = ξ.rank ∧ ∃ q ∈ poset.P, ZFSet.pair ξ q ∈ e ∧ poset.Le q p₀ ∧
          ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ }
      obtain ⟨ξ', hξ'γ, hξ'q⟩ := heSurj q' hq'P
      obtain ⟨ξ₀, hξ₀γ, hξ₀r, q₀, hq₀P, hξ₀q₀, hq₀p, hq₀F⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
          ⟨ξ'.rank, ξ', hξ'γ, rfl, q', hq'P, hξ'q, hq'p, hq'F⟩
      have hmin : ∀ η ∈ ξ₀, ∀ q₁ ∈ poset.P, ZFSet.pair η q₁ ∈ e → poset.Le q₁ p₀ →
          ¬ ForcesMem poset q₁ (opairName poset.one (check poset.one x) (check poset.one y)) τ :=
        fun η hη q₁ hq₁P hηq₁ hq₁p hq₁F =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
            ⟨η, hγOrd.isTransitive.mem_trans hη hξ₀γ, rfl, q₁, hq₁P, hηq₁, hq₁p, hq₁F⟩
            (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)
      refine ⟨q₀, (hgmem y q₀).mpr ⟨hy, hq₀P, ξ₀, hξ₀γ, hξ₀q₀, hq₀p, hq₀F, hmin⟩, fun q₁ hq₁ => ?_⟩
      obtain ⟨_, hq₁P, ξ₁, hξ₁γ, hξ₁q₁, hq₁p, hq₁F, hmin₁⟩ := (hgmem y q₁).mp hq₁
      have hξeq : ξ₁ = ξ₀ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ₁γ) (hγOrd.mem hξ₀γ) with
          hlt | heq | hgt
        · exact (hmin ξ₁ hlt q₁ hq₁P hξ₁q₁ hq₁p hq₁F).elim
        · exact heq
        · exact (hmin₁ ξ₀ hgt q₀ hq₀P hξ₀q₀ hq₀p hq₀F).elim
      exact (isFunction_of_isFunc heFunc).2 ξ₀ q₁ q₀ (hξeq ▸ hξ₁q₁) hξ₀q₀
  have hgInj : IsInjection Ax (ran g) g := ⟨hgFunc, fun y₁ hy₁ y₂ hy₂ q _ h₁ h₂ => by
    obtain ⟨_, hqP, _, _, _, hqp₁, hF₁, _⟩ := (hgmem y₁ q).mp h₁
    obtain ⟨_, _, _, _, _, hqp₂, hF₂, _⟩ := (hgmem y₂ q).mp h₂
    exact hCompatEq y₁ (ZFSet.mem_sep.mp hy₁).1 y₂ (ZFSet.mem_sep.mp hy₂).1 q q
      hqp₁ hqp₂ hF₁ hF₂ (ForcingPoset.Compat.refl hqP)⟩
  have hAnti : poset.IsAntichain (ran g) :=
    ⟨fun q hq => let ⟨y, hyq⟩ := mem_ran.mp hq; ((hgmem y q).mp hyq).2.1,
     fun q₁ hq₁ q₂ hq₂ hne hcomp => by
       obtain ⟨y₁, hy₁q⟩ := mem_ran.mp hq₁; obtain ⟨y₂, hy₂q⟩ := mem_ran.mp hq₂
       obtain ⟨hy₁A, _, _, _, _, hqp₁, hF₁, _⟩ := (hgmem y₁ q₁).mp hy₁q
       obtain ⟨hy₂A, _, _, _, _, hqp₂, hF₂, _⟩ := (hgmem y₂ q₂).mp hy₂q
       have hyeq := hCompatEq y₁ (ZFSet.mem_sep.mp hy₁A).1 y₂ (ZFSet.mem_sep.mp hy₂A).1
         q₁ q₂ hqp₁ hqp₂ hF₁ hF₂ hcomp
       subst hyeq; exact hne ((isFunction_of_isFunc hgFunc).2 y₁ q₁ q₂ hy₁q hy₂q)⟩
  obtain ⟨δ, hδκ, hRanδ⟩ := hKcc (ran g) (ran_mem hgM) hAnti
  exact ⟨δ, hδκ, hasInjectionIn_trans hAxM (ran_mem hgM) (hTrans hκM hδκ) ⟨g, hgM, hgInj⟩ hRanδ⟩

/-- **`κ`-cc Approximation Lemma**: every function `f : a → b` in `M[G]` (for `a, b ∈ M`) is
covered by a function `F ∈ M` assigning to each `x ∈ a` a subset `apply F x ⊆ b` of size `< κ` in
`M` containing `apply f x`. -/
theorem hasKappaCC_approx (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hKcc : HasKappaCC M.carrier poset κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {a b f : ZFSet.{u}} (ha : a ∈ M.carrier) (hb : b ∈ M.carrier)
    (hfMG : f ∈ genericExtension M.carrier poset.P G) (hfFunc : ZFSet.IsFunc a b f) :
    ∃ F ∈ M.carrier, IsFunction F ∧ dom F = a ∧
      (∀ x ∈ a, apply F x ⊆ b ∧ ∃ δ ∈ κ, HasInjectionIn M.carrier (apply F x) δ) ∧
      (∀ x ∈ a, apply f x ∈ apply F x) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  obtain ⟨τ, hτM, hτName, rfl⟩ := hfMG
  let ρFunc : ℕ → ZFSet.{u} :=
    envCons (check poset.one a) (envCons (check poset.one b) (envCons τ (fun _ => ∅)))
  have hρM : ∀ i, ρFunc i ∈ M.carrier := fun
    | 0 => check_mem poset.one_mem ha | 1 => check_mem poset.one_mem hb
    | 2 => hτM | _ + 3 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρFunc i) := fun
    | 0 => isName_check poset.one_mem_P a | 1 => isName_check poset.one_mem_P b
    | 2 => hτName | _ + 3 => isName_empty poset.P
  have hRealG : Realize (genericExtension M.carrier poset.P G)
      (ZFFormula.isFunc 0 1 2) (val G ∘ ρFunc) := by
    rw [ZFFormula.realize_isFunc (isTransitiveClass_genericExtension hTrans poset.P G)
      ⟨_, hρM 0, hρN 0, rfl⟩ ⟨_, hρM 1, hρN 1, rfl⟩ ⟨_, hρM 2, hρN 2, rfl⟩]
    simp only [Function.comp_apply, ρFunc, envCons_zero, envCons_succ, val_check hG.one_mem]
    exact hfFunc
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG (ZFFormula.isFunc 0 1 2) hρM hρN).mp hRealG
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hp₀M : p₀ ∈ M.carrier := hTrans poset.P_mem hp₀P
  let R : ZFSet.{u} → ZFSet.{u} → Prop := fun x y =>
    ∃ q ∈ poset.P, poset.Le q p₀ ∧
      ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ
  have hRDef : Definable2 M.carrier R :=
    (DefinablePred.bex_const hTrans poset.P_mem
      (((poset.delta0_le 1 0).spec hp₀M).toDefinable.and
        (definable3_forcesPairMem_pfa poset hτM))).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]; exact Iff.rfl
  let Approx : ZFSet.{u} → ZFSet.{u} := fun x => ZFSet.sep (R x) b
  have hApproxMem : ∀ x ∈ a, Approx x ∈ M.carrier := fun x hx =>
    TransitiveModel.sep_mem_of_definable
      ((hRDef.spec (hTrans ha hx)).of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]) hb
  have hApproxDef : Definable2 M.carrier (fun x S => S = Approx x) := by
    have h1 : DefinablePred M.carrier (fun ρ =>
        (∀ y ∈ ρ 1, y ∈ b ∧ R (ρ 0) y) ∧ (∀ y ∈ b, R (ρ 0) y → y ∈ ρ 1)) :=
      (DefinablePred.ball hTrans 1
        ((Delta0Pred.mem_const hb 0).toDefinable.and
          (hRDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)))).and
        (DefinablePred.ball_const hTrans hb
          ((hRDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).imp
            (Delta0Pred.mem hNe 0 2).toDefinable))
    refine h1.of_iff fun ρ _ =>
      ⟨fun ⟨hf, hb'⟩ => by ext y; rw [ZFSet.mem_sep]; exact ⟨hf y, fun ⟨hyb, hR⟩ => hb' y hyb hR⟩,
       fun heq => by rw [heq]; exact ⟨fun y hy => ZFSet.mem_sep.mp hy,
         fun y hyb hR => ZFSet.mem_sep.mpr ⟨hyb, hR⟩⟩⟩
  obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ := mkFuncIn_mem ha hApproxMem hApproxDef
  refine ⟨F, hFM, hFFn, hFdom, fun x hx => ?_, fun x hx => ?_⟩
  · rw [hFapp x hx]
    exact ⟨ZFSet.sep_subset,
      hasKappaCC_approx_small M poset hκM hKcc ha hb hτM hτName hp₀P hx hp₀F⟩
  · rw [hFapp x hx]
    have hyb : apply (val G τ) x ∈ b := apply_mem_codomain hfFunc hx
    have hpair : ZFSet.pair x (apply (val G τ) x) ∈ val G τ :=
      pair_apply_mem (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hx)
    have hval : val G (opairName poset.one (check poset.one x)
        (check poset.one (apply (val G τ) x))) ∈ val G τ := by
      rwa [val_opairName hG.one_mem, val_check hG.one_mem, val_check hG.one_mem]
    obtain ⟨q₁, hq₁G, hq₁F⟩ := (truth_mem hG
      (opairName_mem poset.one_mem (check_mem poset.one_mem (hTrans ha hx))
        (check_mem poset.one_mem (hTrans hb hyb))) hτM
      (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P x)
        (isName_check poset.one_mem_P (apply (val G τ) x))) hτName).mp hval
    obtain ⟨q, hqG, hqp₀, hqq₁⟩ := hG.directed hp₀G hq₁G
    exact ZFSet.mem_sep.mpr ⟨hyb, q, hG.subset hqG, hqp₀, ForcesMem.mono hq₁F hqq₁⟩

/-- **`κ`-cc Preserves All Cardinals `≥ κ`**: if `κ` is regular uncountable in `M` and `poset` has
the `κ`-cc in `M`, then every cardinal `θ ≥ κ` of `M` remains a cardinal in `M[G]`. -/
theorem hasKappaCC_preserves_cardinals_ge (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {κ θ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκReg : IsRegularCardinalIn M.carrier κ)
    (hWκ : ZFSet.omega.{u} ∈ κ) (hKcc : HasKappaCC M.carrier poset κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    (hθM : θ ∈ M.carrier) (hθCard : IsCardinalIn M.carrier θ) (hκθ : κ ⊆ θ) :
    IsCardinalIn (M.extend poset hG).carrier θ := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub := subset_genericExtension poset hG.one_mem
  refine ⟨hθCard.1, fun α hα hinj => ?_⟩
  have hαM : α ∈ M.carrier := TransitiveModel.trans hθM hα
  have hαOrd : α.IsOrdinal := hθCard.1.mem hα
  have hαMG : α ∈ MG := hSub hαM
  have hθMG : θ ∈ MG := hSub hθM
  have hθNe : θ.Nonempty := ⟨∅, hκθ (hκReg.1.1.isTransitive.mem_trans (zfNat_mem_omega 0) hWκ)⟩
  rcases ZFSet.eq_empty_or_nonempty α with rfl | hαNe
  · obtain ⟨f, _, hfInj⟩ := hinj
    obtain ⟨x, hxθ⟩ := hθNe
    exact ZFSet.notMem_empty _ (apply_mem_codomain hfInj.1 hxθ)
  · obtain ⟨g, hgMG, hgFunc, hgSurj⟩ := hasSurjectionIn_of_hasInjectionIn hθMG hαMG hα hinj
    obtain ⟨F, hFM, hFFn, hFdom, hFsmall, hFcov⟩ :=
      hasKappaCC_approx M poset hκM hKcc hG hαM hθM hgMG hgFunc
    have hθSub : θ ⊆ ZFSet.sUnion (ran F) := fun β hβ => by
      obtain ⟨ξ, hξα, hξβ⟩ := hgSurj β hβ
      have hβeq : β = apply g ξ := (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hξβ).symm
      exact ZFSet.mem_sUnion.mpr ⟨apply F ξ,
        mem_ran.mpr ⟨ξ, pair_apply_mem hFFn (hFdom ▸ hξα)⟩, hβeq ▸ hFcov ξ hξα⟩
    have hRanM := ran_mem hFM
    have hUM := TransitiveModel.sUnion_mem hRanM
    have hRanInj : HasInjectionIn M.carrier (ran F) α := by
      have hSurj : HasSurjectionIn M.carrier α (ran F) :=
        ⟨F, hFM, ⟨fun pr hpr => let ⟨x, y, hEq⟩ := hFFn.1 pr hpr
            ZFSet.pair_mem_prod.mpr ⟨hFdom ▸ mem_dom.mpr ⟨y, hEq ▸ hpr⟩,
              mem_ran.mpr ⟨x, hEq ▸ hpr⟩⟩ |> (hEq.symm ▸ ·),
          fun x hx => ⟨apply F x, pair_apply_mem hFFn (hFdom ▸ hx),
            fun y hy => (apply_eq_of_mem hFFn hy).symm⟩⟩,
         fun s hs => let ⟨x, hxs⟩ := mem_ran.mp hs; ⟨x, hFdom ▸ mem_dom.mpr ⟨s, hxs⟩, hxs⟩⟩
      exact hasInjectionIn_of_hasSurjectionIn hRanM hαM hSurj
    rcases ZFSet.IsOrdinal.mem_trichotomous hκReg.1.1 hθCard.1 with hκlt | hκeq | hθlt
    · -- Case `κ ∈ θ`: take `μ := cardIn M (α ∪ κ) ∈ θ` (infinite cardinal `< θ`)!
      have hWSub : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκ
      let β₀ := α ∪ κ
      have hβ₀M : β₀ ∈ M.carrier := TransitiveModel.union_mem hαM hκM
      have hβ₀lt : β₀ ∈ θ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous hαOrd hκReg.1.1 with hlt | hEq | hgt
        · have hE : β₀ = κ := by
            ext z; rw [ZFSet.mem_union]
            exact ⟨fun h => h.elim (fun hz => hκReg.1.1.isTransitive.mem_trans hz hlt) id, Or.inr⟩
          rw [hE]; exact hκlt
        · have hE : β₀ = α := by subst hEq; ext z; simp [β₀]
          rw [hE]; exact hα
        · have hE : β₀ = α := by
            ext z; rw [ZFSet.mem_union]
            exact ⟨fun h => h.elim id (fun hz => hαOrd.isTransitive.mem_trans hz hgt), Or.inl⟩
          rw [hE]; exact hα
      let μ := cardIn M.carrier β₀
      have hμM : μ ∈ M.carrier := cardIn_mem hβ₀M
      have hμCard : IsCardinalIn M.carrier μ := isCardinalIn_cardIn hβ₀M
      have hβ₀Ord : β₀.IsOrdinal := hθCard.1.mem hβ₀lt
      have hμLe : μ ⊆ β₀ := cardIn_le_of_hasInjectionIn hβ₀M hβ₀M hβ₀Ord (hasInjectionIn_refl hβ₀M)
      have hμθ : μ ∈ θ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous hμCard.1 hβ₀Ord with hlt | hEq | hgt
        · exact hθCard.1.isTransitive.mem_trans hlt hβ₀lt
        · exact hEq.symm ▸ hβ₀lt
        · exact (ZFSet.mem_irrefl β₀ (hμLe hgt)).elim
      have hβ₀Injμ : HasInjectionIn M.carrier β₀ μ := hasInjectionIn_cardIn hβ₀M
      have hκInjμ : HasInjectionIn M.carrier κ μ :=
        hasInjectionIn_trans hκM hβ₀M hμM
          (hasInjectionIn_of_subset hκM (fun z hz => ZFSet.mem_union.mpr (Or.inr hz))) hβ₀Injμ
      have hWμ : ZFSet.omega.{u} ⊆ μ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hμCard.1 with hlt | hEq | hgt
        · exact hμCard.1.isTransitive _ hlt
        · exact hEq ▸ fun _ h => h
        · exact (hκReg.1.2 μ (hκReg.1.1.isTransitive.mem_trans hgt hWκ) hκInjμ).elim
      have hαInjμ : HasInjectionIn M.carrier α μ :=
        hasInjectionIn_trans hαM hβ₀M hμM
          (hasInjectionIn_of_subset hαM (fun z hz => ZFSet.mem_union.mpr (Or.inl hz))) hβ₀Injμ
      have hUInjμ : HasInjectionIn M.carrier (ZFSet.sUnion (ran F)) μ :=
        hasInjectionIn_sUnion_of_indexed_card hμM hμCard hWμ hαM hαInjμ hFM hFFn hFdom
          (fun x hx => let ⟨δ, hδκ, hFxδ⟩ := (hFsmall x hx).2
            hasInjectionIn_trans (apply_mem hFM (TransitiveModel.trans hαM hx))
              (TransitiveModel.trans hκM hδκ) hμM hFxδ
              (hasInjectionIn_trans (TransitiveModel.trans hκM hδκ) hκM hμM
                (hasInjectionIn_of_subset (TransitiveModel.trans hκM hδκ)
                  (hκReg.1.1.isTransitive _ hδκ)) hκInjμ))
      exact hθCard.2 μ hμθ (hasInjectionIn_trans hθM hUM hμM
        (hasInjectionIn_of_subset hθM hθSub) hUInjμ)
    · -- Case `κ = θ`: `ran F` has size `≤ α < κ` and every member has size `< κ`, so by
      -- regularity of `κ`, `⋃₀ (ran F)` has size `< κ`, contradicting `κ ⊆ ⋃₀ (ran F)`!
      subst hκeq
      obtain ⟨δ, hδκ, hUδ⟩ := hasInjectionIn_sUnion_lt_of_regular hκM hκReg hWκ hRanM
        ⟨α, hα, hRanInj⟩ (fun s hs => by
          obtain ⟨x, hxs⟩ := mem_ran.mp hs
          have hxα : x ∈ α := hFdom ▸ mem_dom.mpr ⟨s, hxs⟩
          have hsEq : s = apply F x := (apply_eq_of_mem hFFn hxs).symm
          exact hsEq ▸ (hFsmall x hxα).2)
      exact hθCard.2 δ hδκ (hasInjectionIn_trans hκM hUM (TransitiveModel.trans hκM hδκ)
        (hasInjectionIn_of_subset hκM hθSub) hUδ)
    · exact (ZFSet.mem_irrefl θ (hκθ hθlt)).elim

/-- Two-way name mixing: given `p₀ ∈ P` and two `P`-names `σ, τ`, `mixTwo poset p₀ σ τ` is a
`P`-name that evaluates to `val G σ` when `p₀ ∈ G` and to `val G τ` when `p₀ ∉ G`! -/
def mixTwo {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) (p₀ σ τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ x ∈ dom σ, ∃ r ∈ poset.P, poset.Le r p₀ ∧
      ∃ s ∈ poset.P, ZFSet.pair x s ∈ σ ∧ poset.Le r s ∧ pr = ZFSet.pair x r)
    (ZFSet.prod (dom σ) poset.P) ∪
  ZFSet.sep (fun pr => ∃ x ∈ dom τ, ∃ r ∈ poset.P,
      (¬ ∃ w ∈ poset.P, poset.Le w r ∧ poset.Le w p₀) ∧
      ∃ s ∈ poset.P, ZFSet.pair x s ∈ τ ∧ poset.Le r s ∧ pr = ZFSet.pair x r)
    (ZFSet.prod (dom τ) poset.P)

theorem mixTwo_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {p₀ σ τ : ZFSet.{u}}
    (hp₀M : p₀ ∈ M) (hσM : σ ∈ M) (hτM : τ ∈ M) :
    mixTwo poset p₀ σ τ ∈ M := by
  have hRaw1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ x ∈ ρ 1, ∃ r ∈ ρ 2, ZFSet.pair r (ρ 3) ∈ ρ 4 ∧
        ∃ s ∈ ρ 2, ZFSet.pair x s ∈ ρ 5 ∧ ZFSet.pair r s ∈ ρ 4 ∧ ρ 0 = ZFSet.pair x r) :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 5 6).and
      (PureDelta0.bex 4 ((PureDelta0.pair_mem 2 0 8).and
        ((PureDelta0.pair_mem 1 0 7).and (PureDelta0.isPair 2 1 3))))))
  have hD1 := hRaw1.toDefinable1 (M := M) [dom σ, poset.P, p₀, poset.le, σ] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl
    · exact dom_mem hσM
    · exact poset.P_mem
    · exact hp₀M
    · exact poset.le_mem
    · exact hσM)
  have hRaw2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ x ∈ ρ 1, ∃ r ∈ ρ 2, (¬ ∃ w ∈ ρ 2, ZFSet.pair w r ∈ ρ 4 ∧ ZFSet.pair w (ρ 3) ∈ ρ 4) ∧
        ∃ s ∈ ρ 2, ZFSet.pair x s ∈ ρ 5 ∧ ZFSet.pair r s ∈ ρ 4 ∧ ρ 0 = ZFSet.pair x r) :=
    PureDelta0.bex 1 (PureDelta0.bex 3
      (((PureDelta0.bex 4 ((PureDelta0.pair_mem 0 1 7).and (PureDelta0.pair_mem 0 6 7))).not).and
        (PureDelta0.bex 4 ((PureDelta0.pair_mem 2 0 8).and
          ((PureDelta0.pair_mem 1 0 7).and (PureDelta0.isPair 2 1 3))))))
  have hD2 := hRaw2.toDefinable1 (M := M) [dom τ, poset.P, p₀, poset.le, τ] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl
    · exact dom_mem hτM
    · exact poset.P_mem
    · exact hp₀M
    · exact poset.le_mem
    · exact hτM)
  exact TransitiveModel.union_mem
    (TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Le]) (TransitiveModel.prod_mem (dom_mem hσM) poset.P_mem))
    (TransitiveModel.sep_mem_of_definable (hD2.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Le]) (TransitiveModel.prod_mem (dom_mem hτM) poset.P_mem))

theorem isName_mixTwo {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {p₀ σ τ : ZFSet.{u}}
    (hσN : IsName poset.P σ) (hτN : IsName poset.P τ) :
    IsName poset.P (mixTwo poset p₀ σ τ) := by
  rw [isName_iff]
  intro pr hpr
  rcases ZFSet.mem_union.mp hpr with h1 | h2
  · obtain ⟨_, x, _, r, hrP, _, s, _, hxs, _, rfl⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨x', s', hEq, _, hxN⟩ := (isName_iff.mp hσN) _ hxs
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact ⟨x, r, rfl, hrP, hxN⟩
  · obtain ⟨_, x, _, r, hrP, _, s, _, hxs, _, rfl⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨x', s', hEq, _, hxN⟩ := (isName_iff.mp hτN) _ hxs
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact ⟨x, r, rfl, hrP, hxN⟩

theorem val_mixTwo_of_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {p₀ σ τ : ZFSet.{u}} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) (hp₀G : p₀ ∈ G) :
    val G (mixTwo poset p₀ σ τ) = val G σ := by
  ext y; rw [mem_val, mem_val]
  constructor
  · rintro ⟨x, r, hxr, hrG, rfl⟩
    rcases ZFSet.mem_union.mp hxr with h1 | h2
    · obtain ⟨_, x', _, r', _, _, s, hsP, hxs, hrs, hEq⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact ⟨x, s, hxs, hG.upward hrG hsP hrs, rfl⟩
    · obtain ⟨_, _, _, r', _, hIncomp, _, _, _, _, hEq⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨w, hwG, hwr, hwp₀⟩ := hG.directed hrG hp₀G
      exact (hIncomp ⟨w, hG.subset hwG, hwr, hwp₀⟩).elim
  · rintro ⟨x, s, hxs, hsG, rfl⟩
    obtain ⟨r, hrG, hrp₀, hrs⟩ := hG.directed hp₀G hsG
    have hxDom : x ∈ dom σ := mem_dom.mpr ⟨s, hxs⟩
    exact ⟨x, r, ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hxDom, hG.subset hrG⟩, x, hxDom, r, hG.subset hrG, hrp₀,
       s, hG.subset hsG, hxs, hrs, rfl⟩)), hrG, rfl⟩

theorem val_mixTwo_of_notMem {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {p₀ σ τ : ZFSet.{u}} {G : Set ZFSet.{u}}
    (hp₀P : p₀ ∈ poset.P) (hG : IsGeneric poset G) (hp₀Not : p₀ ∉ G) :
    val G (mixTwo poset p₀ σ τ) = val G τ := by
  have hp₀M : p₀ ∈ M := TransitiveModel.trans poset.P_mem hp₀P
  -- Show there exists `r₀ ∈ G` incompatible with `p₀`.
  let D := ZFSet.sep (fun q => poset.Le q p₀ ∨ ¬ ∃ w ∈ poset.P, poset.Le w q ∧ poset.Le w p₀)
    poset.P
  have hDM : D ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2 ∨
        ¬ ∃ w ∈ ρ 3, ZFSet.pair w (ρ 0) ∈ ρ 2 ∧ ZFSet.pair w (ρ 1) ∈ ρ 2) :=
      (PureDelta0.pair_mem 0 1 2).or
        ((PureDelta0.bex 3 ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 2 3))).not)
    have hD := hRaw.toDefinable1 (M := M) [p₀, poset.le, poset.P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> [exact hp₀M; exact poset.le_mem; exact poset.P_mem])
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Le]) poset.P_mem
  have hDDense : poset.IsDense D := fun q hqP => by
    by_cases hC : ∃ w ∈ poset.P, poset.Le w q ∧ poset.Le w p₀
    · obtain ⟨w, hwP, hwq, hwp₀⟩ := hC
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, Or.inl hwp₀⟩, hwq⟩
    · exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inr hC⟩, poset.le_refl q hqP⟩
  obtain ⟨r₀, hr₀G, hr₀D⟩ := hG.meets_dense D hDM hDDense
  have hr₀Incomp : ¬ ∃ w ∈ poset.P, poset.Le w r₀ ∧ poset.Le w p₀ := by
    rcases (ZFSet.mem_sep.mp hr₀D).2 with hle | hInc
    · exact (hp₀Not (hG.upward hr₀G hp₀P hle)).elim
    · exact hInc
  ext y; rw [mem_val, mem_val]
  constructor
  · rintro ⟨x, r, hxr, hrG, rfl⟩
    rcases ZFSet.mem_union.mp hxr with h1 | h2
    · obtain ⟨_, _, _, r', _, hrp₀, _, _, _, _, hEq⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact (hp₀Not (hG.upward hrG hp₀P hrp₀)).elim
    · obtain ⟨_, x', _, r', _, _, s, hsP, hxs, hrs, hEq⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact ⟨x, s, hxs, hG.upward hrG hsP hrs, rfl⟩
  · rintro ⟨x, s, hxs, hsG, rfl⟩
    obtain ⟨r, hrG, hrr₀, hrs⟩ := hG.directed hr₀G hsG
    have hrIncomp : ¬ ∃ w ∈ poset.P, poset.Le w r ∧ poset.Le w p₀ := fun ⟨w, hwP, hwr, hwp₀⟩ =>
      hr₀Incomp ⟨w, hwP, hwr.trans hrr₀, hwp₀⟩
    have hxDom : x ∈ dom τ := mem_dom.mpr ⟨s, hxs⟩
    exact ⟨x, r, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hxDom, hG.subset hrG⟩, x, hxDom, r, hG.subset hrG, hrIncomp,
       s, hG.subset hsG, hxs, hrs, rfl⟩)), hrG, rfl⟩

/-- **Mixing Proper Poset Names**: given any proper forcing poset `Q` in `M[G]` (for `P` with
`P.one = ∅`), there exist `P`-names `QP', Qle', Qone' ∈ M` forced by `∅` to be a proper forcing
poset (`IsGoodStageTriple M P.P P.le QP' Qle' Qone'`) whose `G`-evaluations equal `Q.P, Q.le,
Q.one`! -/
theorem mixProperPosetNames (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hOne : poset.one = ∅) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    (Q : ForcingPoset (M.extend poset hG).carrier)
    (hProper : IsProperIn (M.extend poset hG).carrier Q) :
    ∃ QP' Qle' Qone', QP' ∈ M.carrier ∧ Qle' ∈ M.carrier ∧ Qone' ∈ M.carrier ∧
      IsGoodStageTriple M.carrier poset.P poset.le QP' Qle' Qone' ∧
      val G QP' = Q.P ∧ val G Qle' = Q.le ∧ val G Qone' = Q.one := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  obtain ⟨σP, hσPM, hσPN, hValP⟩ := Q.P_mem
  obtain ⟨σLe, hσLeM, hσLeN, hValLe⟩ := Q.le_mem
  obtain ⟨σOne, hσOneM, hσOneN, hValOne⟩ := Q.one_mem
  let ρ : ℕ → ZFSet.{u} := envCons σP (envCons σLe (envCons σOne (fun _ => ∅)))
  have hρM : ∀ i, ρ i ∈ M.carrier := fun
    | 0 => hσPM | 1 => hσLeM | 2 => hσOneM | _ + 3 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρ i) := fun
    | 0 => hσPN | 1 => hσLeN | 2 => hσOneN | _ + 3 => isName_empty poset.P
  have hRealG : Realize (M.extend poset hG).carrier
      (ZFFormula.isProperPosetF 0 1 2) (val G ∘ ρ) := by
    rw [realize_isProperPosetF (by simpa [ρ, hValP] using Q.P_mem)
      (by simpa [ρ, hValLe] using Q.le_mem) (by simpa [ρ, hValOne] using Q.one_mem)]
    have hRawQ : IsRawForcingPoset ((val G ∘ ρ) 0) ((val G ∘ ρ) 1) ((val G ∘ ρ) 2) := by
      simp only [Function.comp_apply, ρ, envCons_zero, envCons_succ, hValP, hValLe, hValOne]
      exact ⟨Q.one_mem_P, Q.le_subset, Q.le_refl,
        fun _ _ _ _ _ _ h1 h2 => Q.le_trans h1 h2, Q.le_one⟩
    refine ⟨hRawQ, ?_⟩
    have hQEq : mkForcingPosetOfRaw (by simpa [ρ, hValP] using Q.P_mem)
        (by simpa [ρ, hValLe] using Q.le_mem) (by simpa [ρ, hValOne] using Q.one_mem) hRawQ = Q :=
      forcingPoset_ext hValP hValLe hValOne
    rw [hQEq]; exact hProper
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG (ZFFormula.isProperPosetF 0 1 2) hρM hρN).mp hRealG
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hp₀M : p₀ ∈ M.carrier := TransitiveModel.trans poset.P_mem hp₀P
  have h0P : (∅ : ZFSet.{u}) ∈ poset.P := hOne ▸ poset.one_mem_P
  let QP' := mixTwo poset p₀ σP trivQP
  let Qle' := mixTwo poset p₀ σLe trivQle
  let Qone' := mixTwo poset p₀ σOne trivQone
  have hQP'M : QP' ∈ M.carrier := mixTwo_mem poset hp₀M hσPM trivQP_mem
  have hQle'M : Qle' ∈ M.carrier := mixTwo_mem poset hp₀M hσLeM trivQle_mem
  have hQone'M : Qone' ∈ M.carrier := mixTwo_mem poset hp₀M hσOneM (TransitiveModel.empty_mem _)
  have hQP'N : IsName poset.P QP' := isName_mixTwo poset hσPN (isName_check h0P _)
  have hQle'N : IsName poset.P Qle' := isName_mixTwo poset hσLeN (isName_check h0P _)
  have hQone'N : IsName poset.P Qone' := isName_mixTwo poset hσOneN (isName_empty poset.P)
  have hRawP : IsRawForcingPoset poset.P poset.le ∅ :=
    ⟨h0P, poset.le_subset, poset.le_refl, fun _ _ _ _ _ _ h1 h2 => poset.le_trans h1 h2,
     hOne ▸ poset.le_one⟩
  have hPEq : mkForcingPosetOfRaw poset.P_mem poset.le_mem (TransitiveModel.empty_mem M.carrier)
      hRawP = poset := forcingPoset_ext rfl rfl hOne.symm
  refine ⟨QP', Qle', Qone', hQP'M, hQle'M, hQone'M,
    ⟨poset.P_mem, poset.le_mem, hRawP, hQP'N, hQle'N, hQone'N, ?_⟩,
    (val_mixTwo_of_mem poset hG hp₀G).trans hValP,
    (val_mixTwo_of_mem poset hG hp₀G).trans hValLe,
    (val_mixTwo_of_mem poset hG hp₀G).trans hValOne⟩
  rw [hPEq]
  let ρ' : ℕ → ZFSet.{u} := envCons QP' (envCons Qle' (envCons Qone' (fun _ => ∅)))
  have hρ'M : ∀ i, ρ' i ∈ M.carrier := fun
    | 0 => hQP'M | 1 => hQle'M | 2 => hQone'M | _ + 3 => TransitiveModel.empty_mem M.carrier
  have hρ'N : ∀ i, IsName poset.P (ρ' i) := fun
    | 0 => hQP'N | 1 => hQle'N | 2 => hQone'N | _ + 3 => isName_empty poset.P
  refine (forces_iff_forall_generic M poset (ZFFormula.isProperPosetF 0 1 2) h0P hρ'M hρ'N).mpr ?_
  intro H hH _
  have : TransitiveModel (genericExtension M.carrier poset.P H) := (M.extend poset hH).model
  by_cases hp₀H : p₀ ∈ H
  · have hEnv : (val H ∘ ρ') = (val H ∘ ρ) := by
      funext i; rcases i with _ | _ | _ | i
      · exact val_mixTwo_of_mem poset hH hp₀H
      · exact val_mixTwo_of_mem poset hH hp₀H
      · exact val_mixTwo_of_mem poset hH hp₀H
      · rfl
    rw [hEnv]
    exact (truth_lemma hH (ZFFormula.isProperPosetF 0 1 2) hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩
  · have hEnv : (val H ∘ ρ') = envCons ({∅} : ZFSet.{u})
        (envCons ({ZFSet.pair ∅ ∅} : ZFSet.{u}) (envCons (∅ : ZFSet.{u}) (fun _ => ∅))) := by
      funext i; rcases i with _ | _ | _ | i
      · exact (val_mixTwo_of_notMem poset hp₀P hH hp₀H).trans
          (val_check (hOne ▸ hH.one_mem) _)
      · exact (val_mixTwo_of_notMem poset hp₀P hH hp₀H).trans
          (val_check (hOne ▸ hH.one_mem) _)
      · exact (val_mixTwo_of_notMem poset hp₀P hH hp₀H).trans (val_empty H)
      · exact val_empty H
    rw [hEnv]
    have h0MH : (∅ : ZFSet.{u}) ∈ (M.extend poset hH).carrier := TransitiveModel.empty_mem _
    have hPMH : ({∅} : ZFSet.{u}) ∈ (M.extend poset hH).carrier :=
      TransitiveModel.singleton_mem h0MH
    have hLeMH : ({ZFSet.pair ∅ ∅} : ZFSet.{u}) ∈ (M.extend poset hH).carrier :=
      TransitiveModel.singleton_mem (TransitiveModel.pair_mem h0MH h0MH)
    rw [realize_isProperPosetF hPMH hLeMH h0MH]
    have hRawT : IsRawForcingPoset ({∅} : ZFSet.{u}) ({ZFSet.pair ∅ ∅} : ZFSet.{u}) ∅ :=
      ⟨ZFSet.mem_singleton.mpr rfl,
       fun z hz => by
          rw [ZFSet.mem_singleton.mp hz]
          exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.mem_singleton.mpr rfl⟩,
       fun p hp => by rw [ZFSet.mem_singleton.mp hp]; exact ZFSet.mem_singleton.mpr rfl,
       fun p hp q _ r hr _ _ => by
         rw [ZFSet.mem_singleton.mp hp, ZFSet.mem_singleton.mp hr]
         exact ZFSet.mem_singleton.mpr rfl,
       fun p hp => by rw [ZFSet.mem_singleton.mp hp]; exact ZFSet.mem_singleton.mpr rfl⟩
    refine ⟨hRawT, isProperIn_of_hasCCC (M := genericExtension M.carrier poset.P H)
      (mkForcingPosetOfRaw hPMH hLeMH h0MH hRawT) (fun A hAM hAnti =>
        hasInjectionIn_trans hAM hPMH TransitiveModel.omega_mem
          (hasInjectionIn_of_subset hAM hAnti.1)
          (hasInjectionIn_of_subset hPMH fun z hz => by
            rw [ZFSet.mem_singleton.mp hz]; exact zfNat_mem_omega 0))⟩

/-! #### Part 4B.3: Ultrapower Extension Closure (`H(λ^+)^{M[G']} ⊆ N_U[G']`) -/

private theorem check_inj_pfa {one x y : ZFSet.{u}} (h : check one x = check one y) : x = y := by
  have h1 := val_check (G := ({one} : Set ZFSet.{u})) (Set.mem_singleton one) x
  have h2 := val_check (G := ({one} : Set ZFSet.{u})) (Set.mem_singleton one) y
  rw [← h1, h, h2]

theorem subCheckPool_subset_heredCardLtIn {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {θ A : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hPH : poset.P ∈ heredCardLtIn M θ) (hAH : A ∈ heredCardLtIn M θ) :
    ∀ τ ∈ subCheckPool poset A, τ ∈ heredCardLtIn M θ := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hAM : A ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp hAH).1
  have hOneH : poset.one ∈ heredCardLtIn M θ := hHTrans _ hPH poset.one_mem_P
  have hCkH : check poset.one A ∈ heredCardLtIn M θ :=
    check_mem_heredCardLtIn hθM hθReg hWθ hOneH hAH
  have hDomH : dom (check poset.one A) ∈ heredCardLtIn M θ := by
    have hDomM := dom_mem (check_mem poset.one_mem hAM)
    have hDomSub : dom (check poset.one A) ⊆ heredCardLtIn M θ := fun π hπ => by
      obtain ⟨p, hπp⟩ := mem_dom.mp hπ
      have hPrH := hHTrans _ hCkH hπp
      have hSingH : {π} ∈ heredCardLtIn M θ :=
        hHTrans _ hPrH (ZFSet.mem_insert {π} { {π, p} })
      exact hHTrans _ hSingH (ZFSet.mem_singleton.mpr rfl)
    obtain ⟨μ, hμθ, hAμ⟩ := exists_mem_hasInjectionIn_of_mem_heredCardLtIn hθM hθReg.1 hAH
    have hDomInj : HasInjectionIn M (dom (check poset.one A)) A := by
      have hCkDef := definable2_check (M := M) poset.one_mem
      let proj := ZFSet.sep (fun pr => ∃ a ∈ A, ∃ π ∈ dom (check poset.one A),
          π = check poset.one a ∧ pr = ZFSet.pair π a) (ZFSet.prod (dom (check poset.one A)) A)
      have hProjM : proj ∈ M := by
        have hP : Definable1 M (fun pr => ∃ a ∈ A, ∃ π ∈ dom (check poset.one A),
            π = check poset.one a ∧ pr = ZFSet.pair π a) :=
          (DefinablePred.bex_const (TransitiveModel.trans (M := M)) hAM
            (DefinablePred.bex_const (TransitiveModel.trans (M := M)) hDomM
              ((hCkDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                (Delta0Pred.isPair (TransitiveModel.trans (M := M))
                  (TransitiveModel.nonempty (M := M)) 0 1 2).toDefinable))).of_iff fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hDomM hAM)
      refine ⟨proj, hProjM, ⟨ZFSet.sep_subset, fun π hπ => ?_⟩, fun π₁ _ π₂ _ a _ h1 h2 => ?_⟩
      · obtain ⟨a, haA, rfl⟩ := mem_dom_check_iff.mp hπ
        refine ⟨a, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hπ, haA⟩, a, haA, _, hπ, rfl, rfl⟩,
          fun a' ha' => ?_⟩
        obtain ⟨_, a'', _, π', _, hEq, hPr⟩ := ZFSet.mem_sep.mp ha'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hPr
        exact check_inj_pfa hEq.symm
      · obtain ⟨_, a₁, _, _, _, hE1, hP1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, a₂, _, _, _, hE2, hP2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP2
        exact hE1.trans hE2.symm
    exact mem_heredCardLtIn_of_subset hθM hθReg hWθ hDomM hDomSub
      ⟨μ, hμθ, hasInjectionIn_trans hDomM hAM (TransitiveModel.trans hθM hμθ) hDomInj hAμ⟩
  have hProdH := prod_mem_heredCardLtIn hθM hθReg hWθ hDomH hPH
  intro τ hτ
  obtain ⟨hτM, hτSub⟩ := (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem
    (dom_mem (check_mem poset.one_mem hAM)) poset.P_mem)).mp hτ
  exact subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hτM hProdH hτSub

/-- If `poset.P, poset.le ∈ H(λ^+)^M`, then every `N_U`-generic filter `G'` for `poset` is also
`M`-generic for `poset`. -/
theorem isGeneric_of_ultrapower_generic (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {κ lam U : ZFSet.{u}} (hSC : IsSupercompactIn M.carrier κ)
    (hlamM : lam ∈ M.carrier) (hlamOrd : ZFSet.IsOrdinal lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    (hPH : poset.P ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hLeH : poset.le ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    {G' : Set ZFSet.{u}}
    (hG' : IsGeneric
      (⟨poset.P, poset.le, poset.one,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamOrd hU _ hPH,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamOrd hU _ hLeH,
        TransitiveModel.trans (M := (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier)
          (heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamOrd hU _ hPH)
          poset.one_mem_P,
        poset.one_mem_P, poset.le_subset, poset.le_refl, poset.le_trans, poset.le_one⟩ :
        ForcingPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier) G') :
    IsGeneric poset G' := by
  have : TransitiveModel M.carrier := M.model
  have hθM := cardSuccIn_mem (M := M.carrier) hlamM
  have hθCard := isCardinalIn_cardSuccIn (M := M.carrier) hlamM
  refine ⟨⟨hG'.subset, hG'.one_mem, hG'.upward, hG'.directed⟩, fun D hDM hDense => ?_⟩
  have hDH : D ∩ poset.P ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    subset_mem_heredCardLtIn_of_mem hθM hθCard
      (TransitiveModel.sep_mem_of_definable
        ((Delta0Pred.mem_const poset.P_mem 0).toDefinable.of_iff fun _ _ => Iff.rfl) hDM)
      hPH (fun z hz => (ZFSet.mem_sep.mp hz).2)
  have hDN : D ∩ poset.P ∈ (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier :=
    heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamOrd hU _ hDH
  have hDense' :
      (⟨poset.P, poset.le, poset.one,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamOrd hU _ hPH,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamOrd hU _ hLeH,
        TransitiveModel.trans (M := (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier)
          (heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamOrd hU _ hPH)
          poset.one_mem_P,
        poset.one_mem_P, poset.le_subset, poset.le_refl, poset.le_trans, poset.le_one⟩ :
        ForcingPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier).IsDense (D ∩ poset.P) := by
    intro p hp
    obtain ⟨q, hqD, hqp⟩ := hDense p hp
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hqD, hqp.mem_left⟩, hqp⟩
  obtain ⟨q, hqG, hqDP⟩ := hG'.meets_dense (D ∩ poset.P) hDN hDense'
  exact ⟨q, hqG, (ZFSet.mem_sep.mp hqDP).1⟩

/-- If `A, poset.P ∈ H(λ^+)^M` (`λ` infinite cardinal in `M`), then every subset `Y ⊆ A` in `M[G']`
already belongs to `N_U[G']`! -/
theorem subset_mem_ultrapower_extension (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {κ lam U A Y : ZFSet.{u}} (hSC : IsSupercompactIn M.carrier κ)
    (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam)
    (hWlam : ZFSet.omega.{u} ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    (hPH : poset.P ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hLeH : poset.le ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hAH : A ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    {G' : Set ZFSet.{u}} (hG'_N : IsGeneric
      (⟨poset.P, poset.le, poset.one,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hPH,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hLeH,
        TransitiveModel.trans (M := (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier)
          (heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hPH)
          poset.one_mem_P,
        poset.one_mem_P, poset.le_subset, poset.le_refl, poset.le_trans, poset.le_one⟩ :
        ForcingPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier) G')
    (hYMG : Y ∈ genericExtension M.carrier poset.P G') (hYSub : Y ⊆ A) :
    Y ∈ genericExtension (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier poset.P G' := by
  have : TransitiveModel M.carrier := M.model
  have hG'_M : IsGeneric poset G' :=
    isGeneric_of_ultrapower_generic M poset hSC hlamM hlamCard.1 hU hPH hLeH hG'_N
  have hθM := cardSuccIn_mem (M := M.carrier) hlamM
  obtain ⟨hθReg, hWθ⟩ := isRegularCardinalIn_cardSuccIn hlamM hlamCard hWlam
  have hAM : A ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hAH).1
  obtain ⟨σ, hσM, hσN, rfl⟩ := hYMG
  let ρ : ℕ → ZFSet.{u} := envCons σ (envCons (check poset.one A) (fun _ => ∅))
  have hρM : ∀ i, ρ i ∈ M.carrier := fun
    | 0 => hσM | 1 => check_mem poset.one_mem hAM | _ + 2 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρ i) := fun
    | 0 => hσN | 1 => isName_check poset.one_mem_P A | _ + 2 => isName_empty poset.P
  have hRealG : Realize (genericExtension M.carrier poset.P G') (ZFFormula.subset 0 1)
      (val G' ∘ ρ) := by
    rw [realize_subset (isTransitiveClass_genericExtension (TransitiveModel.trans (M := M.carrier))
      poset.P G') ⟨σ, hσM, hσN, rfl⟩]
    simpa [ρ, val_check hG'_M.one_mem] using hYSub
  obtain ⟨r, hrG', hrF⟩ := (truth_lemma hG'_M (ZFFormula.subset 0 1) hρM hρN).mp hRealG
  have hrSub : ∀ (H : Set ZFSet.{u}), IsGeneric poset H → r ∈ H → val H σ ⊆ A := fun H hH hrH => by
    have hR := (truth_lemma hH (ZFFormula.subset 0 1) hρM hρN).mpr ⟨r, hrH, hrF⟩
    rw [realize_subset (isTransitiveClass_genericExtension (TransitiveModel.trans (M := M.carrier))
      poset.P H) ⟨σ, hσM, hσN, rfl⟩] at hR
    simpa [ρ, val_check hH.one_mem] using hR
  obtain ⟨τ, hτPool, hτEq⟩ := exists_subCheckPool_eq M poset hAM (hG'_M.subset hrG') hσM hσN hrSub
  have hτH : τ ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    subCheckPool_subset_heredCardLtIn poset hθM hθReg hWθ hPH hAH τ hτPool
  have hτN : τ ∈ (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier :=
    heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU τ hτH
  have hτName : IsName poset.P τ := isName_of_mem_subCheckPool poset hAM hτPool
  have hValEq : val G' τ = val G' σ :=
    (truth_eq hG'_M ((mem_heredCardLtIn hθM hθReg.1).mp hτH).1 hσM hτName hσN).mpr ⟨r, hrG', hτEq⟩
  exact ⟨τ, hτN, hτName, hValEq⟩

/-- Well-founded rank collapse step for a relation `(S, E)` inside a transitive model `N`. -/
private def relCollapseStep (N : Set ZFSet.{u}) [TransitiveModel N] (S E : ZFSet.{u})
    (_α r : ZFSet.{u}) : ZFSet.{u} :=
  let U := ZFSet.sUnion (ran r)
  ZFSet.sep (fun pr => ∃ a ∈ S, ∃ z ∈ TransitiveModel.powersetIn N (ran U),
      pr = ZFSet.pair a z ∧
      (∀ b ∈ S, ZFSet.pair b a ∈ E → ∃ w ∈ ran U, ZFSet.pair b w ∈ U) ∧
      (∀ w ∈ z, ∃ b ∈ S, ZFSet.pair b a ∈ E ∧ ZFSet.pair b w ∈ U) ∧
      (∀ b ∈ S, ZFSet.pair b a ∈ E → ∀ w ∈ ran U, ZFSet.pair b w ∈ U → w ∈ z))
    (ZFSet.prod S (TransitiveModel.powersetIn N (ran U)))

private theorem relCollapseStep_mem {N : Set ZFSet.{u}} [TransitiveModel N]
    {S E α r : ZFSet.{u}} (hSN : S ∈ N) (hEN : E ∈ N) (hrN : r ∈ N) :
    relCollapseStep N S E α r ∈ N := by
  unfold relCollapseStep
  let U := ZFSet.sUnion (ran r)
  have hUN : U ∈ N := TransitiveModel.sUnion_mem (ran_mem hrN)
  have hRanUN : ran U ∈ N := ran_mem hUN
  have hPowN : TransitiveModel.powersetIn N (ran U) ∈ N := TransitiveModel.powersetIn_mem hRanUN
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ a ∈ ρ 1, ∃ z ∈ ρ 2, ρ 0 = ZFSet.pair a z ∧
        (∀ b ∈ ρ 1, ZFSet.pair b a ∈ ρ 3 → ∃ w ∈ ρ 4, ZFSet.pair b w ∈ ρ 5) ∧
        (∀ w ∈ z, ∃ b ∈ ρ 1, ZFSet.pair b a ∈ ρ 3 ∧ ZFSet.pair b w ∈ ρ 5) ∧
        (∀ b ∈ ρ 1, ZFSet.pair b a ∈ ρ 3 → ∀ w ∈ ρ 4, ZFSet.pair b w ∈ ρ 5 → w ∈ z)) :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      ((PureDelta0.ball 3 ((PureDelta0.pair_mem 0 2 6).imp
          (PureDelta0.bex 7 (PureDelta0.pair_mem 1 0 9)))).and
        ((PureDelta0.ball 0 (PureDelta0.bex 4
            ((PureDelta0.pair_mem 0 3 7).and (PureDelta0.pair_mem 0 1 9)))).and
          (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 2 6).imp
            (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 9).imp (PureDelta0.mem 0 2)))))))))
  have hD := hRaw.toDefinable1 (M := N) [S, TransitiveModel.powersetIn N (ran U), E, ran U, U]
    (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
  exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    exact Iff.rfl) (TransitiveModel.prod_mem hSN hPowN)

private theorem definable3_relCollapseStep {N : Set ZFSet.{u}} [TransitiveModel N]
    {S E : ZFSet.{u}} (hSN : S ∈ N) (hEN : E ∈ N) :
    Definable3 N (fun α r y => y = relCollapseStep N S E α r) := by
  have hT := TransitiveModel.trans (M := N)
  have hNe := TransitiveModel.nonempty (M := N)
  have hUDef : Definable2 N (fun r U => U = ZFSet.sUnion (ran r)) := by
    have hMemU : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ pr ∈ ρ 1, ∃ a b, pr = ZFSet.pair a b ∧ ρ 0 ∈ b) :=
      PureDelta0.bex 1 (PureDelta0.bex_pair 0 (PureDelta0.mem 3 0))
    have hAll : Definable2 N (fun r U =>
        ∀ u ∈ N, u ∈ U ↔ ∃ pr ∈ r, ∃ a b, pr = ZFSet.pair a b ∧ u ∈ b) :=
      (DefinablePred.all
        ((Delta0Pred.mem hNe 0 2).toDefinable.iff
          (hMemU.toDefinablePred (M := N)))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    refine hAll.of_iff fun ρ hρ => ?_
    constructor
    · intro h; ext u; rw [ZFSet.mem_sUnion]
      constructor
      · intro hu
        obtain ⟨pr, hpr, a, b, hEq, hub⟩ := (h u (hT (hρ 1) hu)).mp hu
        exact ⟨b, mem_ran.mpr ⟨a, hEq ▸ hpr⟩, hub⟩
      · rintro ⟨b, hb, hub⟩
        have huN := hT (hT (ran_mem (hρ 0)) hb) hub
        obtain ⟨a, hab⟩ := mem_ran.mp hb
        exact (h u huN).mpr ⟨ZFSet.pair a b, hab, a, b, rfl, hub⟩
    · intro hEq u _; dsimp only at hEq; rw [hEq, ZFSet.mem_sUnion]
      exact ⟨fun ⟨b, hb, hub⟩ => let ⟨a, hab⟩ := mem_ran.mp hb; ⟨_, hab, a, b, rfl, hub⟩,
        fun ⟨pr, hpr, a, b, hEq, hub⟩ => ⟨b, mem_ran.mpr ⟨a, hEq ▸ hpr⟩, hub⟩⟩
  have hRDef : Definable2 N (fun U R => R = ran U) := by
    have hMemR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ pr ∈ ρ 1, ∃ a b, pr = ZFSet.pair a b ∧ ρ 0 = b) :=
      PureDelta0.bex 1 (PureDelta0.bex_pair 0 (PureDelta0.eq 3 0))
    have hAll : Definable2 N (fun U R =>
        ∀ w ∈ N, w ∈ R ↔ ∃ pr ∈ U, ∃ a b, pr = ZFSet.pair a b ∧ w = b) :=
      (DefinablePred.all
        ((Delta0Pred.mem hNe 0 2).toDefinable.iff
          (hMemR.toDefinablePred (M := N)))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    refine hAll.of_iff fun ρ hρ => ?_
    constructor
    · intro h; ext w; rw [mem_ran]
      exact ⟨fun hw => let ⟨pr, hpr, a, b, hEq, hwEq⟩ := (h w (hT (hρ 1) hw)).mp hw
          ⟨a, hwEq.symm ▸ hEq ▸ hpr⟩,
        fun ⟨a, haw⟩ => (h w (hT (ran_mem (hρ 0)) (mem_ran.mpr ⟨a, haw⟩))).mpr
          ⟨_, haw, a, w, rfl, rfl⟩⟩
    · intro hEq w _; dsimp only at hEq; rw [hEq, mem_ran]
      exact ⟨fun ⟨a, haw⟩ => ⟨_, haw, a, w, rfl, rfl⟩,
        fun ⟨pr, hpr, a, b, hEq, hwEq⟩ => ⟨a, hwEq.symm ▸ hEq ▸ hpr⟩⟩
  have hPowDef : Definable2 N (fun R P => P = TransitiveModel.powersetIn N R) := by
    refine ⟨ZFFormula.isPowersetF 0 2, fun _ => ∅, fun _ => TransitiveModel.empty_mem N,
      fun ρ hρ => ?_⟩
    have h0 : interleave ρ (fun _ => ∅) 0 = ρ 0 := interleave_even ρ _ 0
    have h2 : interleave ρ (fun _ => ∅) 2 = ρ 1 := interleave_even ρ _ 1
    rw [realize_isPowersetF (h0.symm ▸ hρ 0) (h2.symm ▸ hρ 1), h0, h2]
  have hClause : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ a ∈ ρ 1, ∃ z ∈ ρ 2, ρ 0 = ZFSet.pair a z ∧
        (∀ b ∈ ρ 1, ZFSet.pair b a ∈ ρ 3 → ∃ w ∈ ρ 4, ZFSet.pair b w ∈ ρ 5) ∧
        (∀ w ∈ z, ∃ b ∈ ρ 1, ZFSet.pair b a ∈ ρ 3 ∧ ZFSet.pair b w ∈ ρ 5) ∧
        (∀ b ∈ ρ 1, ZFSet.pair b a ∈ ρ 3 → ∀ w ∈ ρ 4, ZFSet.pair b w ∈ ρ 5 → w ∈ z)) :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      ((PureDelta0.ball 3 ((PureDelta0.pair_mem 0 2 6).imp
          (PureDelta0.bex 7 (PureDelta0.pair_mem 1 0 9)))).and
        ((PureDelta0.ball 0 (PureDelta0.bex 4
            ((PureDelta0.pair_mem 0 3 7).and (PureDelta0.pair_mem 0 1 9)))).and
          (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 2 6).imp
            (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 9).imp (PureDelta0.mem 0 2)))))))))
  have hClauseSE : DefinablePred N (fun ρ : ℕ → ZFSet.{u} =>
      ∃ a ∈ S, ∃ z ∈ ρ 1, ρ 0 = ZFSet.pair a z ∧
        (∀ b ∈ S, ZFSet.pair b a ∈ E → ∃ w ∈ ρ 2, ZFSet.pair b w ∈ ρ 3) ∧
        (∀ w ∈ z, ∃ b ∈ S, ZFSet.pair b a ∈ E ∧ ZFSet.pair b w ∈ ρ 3) ∧
        (∀ b ∈ S, ZFSet.pair b a ∈ E → ∀ w ∈ ρ 2, ZFSet.pair b w ∈ ρ 3 → w ∈ z)) :=
    (((hClause.toDefinablePred (M := N)).reindex
      (fun | 0 => 2 | 1 => 0 | 2 => 3 | 3 => 1 | 4 => 4 | 5 => 5 | n => n)).spec hSN |>.spec
      hEN).of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hBody : DefinablePred N (fun ρ : ℕ → ZFSet.{u} =>
      ∃ U ∈ N, U = ZFSet.sUnion (ran (ρ 1)) ∧
      ∃ R ∈ N, R = ran U ∧
      ∃ P ∈ N, P = TransitiveModel.powersetIn N R ∧
      ∀ pr ∈ N, pr ∈ ρ 2 ↔
        (∃ a ∈ S, ∃ z ∈ P, pr = ZFSet.pair a z ∧
          (∀ b ∈ S, ZFSet.pair b a ∈ E → ∃ w ∈ R, ZFSet.pair b w ∈ U) ∧
          (∀ w ∈ z, ∃ b ∈ S, ZFSet.pair b a ∈ E ∧ ZFSet.pair b w ∈ U) ∧
          (∀ b ∈ S, ZFSet.pair b a ∈ E → ∀ w ∈ R, ZFSet.pair b w ∈ U → w ∈ z))) :=
    (DefinablePred.ex
      ((hUDef.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
        (DefinablePred.ex
          ((hRDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
            (DefinablePred.ex
              ((hPowDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                (DefinablePred.all
                  ((Delta0Pred.mem hNe 0 6).toDefinable.iff
                    (hClauseSE.reindex
                      (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | n => n)))))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hBody.of_iff fun ρ hρ => ?_
  constructor
  · rintro ⟨U, _, rfl, R, _, rfl, P, _, rfl, hAll⟩
    ext pr
    constructor
    · intro hpr
      obtain ⟨a, haS, z, hzP, rfl, h1, h2, h3⟩ := (hAll pr (hT (hρ 2) hpr)).mp hpr
      unfold relCollapseStep
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haS, hzP⟩, a, haS, z, hzP, rfl, h1, h2, h3⟩
    · intro hpr
      have hStepN := relCollapseStep_mem (α := ρ 0) hSN hEN (hρ 1)
      unfold relCollapseStep at hpr
      obtain ⟨_, a, haS, z, hzP, rfl, h1, h2, h3⟩ := ZFSet.mem_sep.mp hpr
      exact (hAll _ (hT hStepN hpr)).mpr ⟨a, haS, z, hzP, rfl, h1, h2, h3⟩
  · intro hEq; dsimp only at hEq ⊢
    have hUN := TransitiveModel.sUnion_mem (ran_mem (hρ 1))
    have hRN := ran_mem hUN
    have hPN := TransitiveModel.powersetIn_mem hRN
    refine ⟨ZFSet.sUnion (ran (ρ 1)), hUN, rfl, ran (ZFSet.sUnion (ran (ρ 1))), hRN, rfl,
      TransitiveModel.powersetIn N (ran (ZFSet.sUnion (ran (ρ 1)))), hPN, rfl, fun pr _ => ?_⟩
    rw [hEq]; unfold relCollapseStep; rw [ZFSet.mem_sep]
    exact ⟨fun ⟨_, rest⟩ => rest,
      fun ⟨a, haS, z, hzP, hE, h1, h2, h3⟩ =>
        ⟨hE ▸ ZFSet.pair_mem_prod.mpr ⟨haS, hzP⟩, a, haS, z, hzP, hE, h1, h2, h3⟩⟩

theorem val_rank_le (G : Set ZFSet.{u}) : ∀ τ : ZFSet.{u}, (val G τ).rank ≤ τ.rank := by
  intro τ
  induction τ using (InvImage.wf ZFSet.rank wellFounded_lt).induction with
  | h τ ih =>
    rw [ZFSet.rank_le_iff]
    intro y hy
    obtain ⟨σ, p, hσp, _, rfl⟩ := mem_val.mp hy
    have hστ : σ.rank < τ.rank :=
      (ZFSet.rank_lt_of_mem (ZFSet.mem_singleton.mpr rfl : σ ∈ ({σ} : ZFSet.{u}))).trans
        ((ZFSet.rank_lt_of_mem (ZFSet.mem_insert {σ} { {σ, p} } : {σ} ∈ ZFSet.pair σ p)).trans
          (ZFSet.rank_lt_of_mem hσp))
    exact lt_of_le_of_lt (ih σ hστ) hστ

private theorem relCollapse_mem_of_iso {N : Set ZFSet.{u}} [TransitiveModel N]
    {T S₀ E ι lam : ZFSet.{u}} (hTTrans : T.IsTransitive)
    (hS₀N : S₀ ∈ N) (hEN : E ∈ N) (hιInj : IsInjection T lam ι) (hS₀Eq : S₀ = ran ι)
    (hMemE : ∀ y ∈ T, ∀ z ∈ T, ZFSet.pair (apply ι y) (apply ι z) ∈ E ↔ y ∈ z)
    (hRkN : ∀ y ∈ T, y.rank.toZFSet ∈ N) :
    ∀ y ∈ T, y ∈ N := by
  have hιFn : IsFunction ι := isFunction_of_isFunc hιInj.1
  have hιDom : dom ι = T := dom_eq_of_isFunc hιInj.1
  let F := wfRec (relCollapseStep N S₀ E)
  have hFUniq : ∀ α, ∀ y ∈ T, ∀ z, ZFSet.pair (apply ι y) z ∈ F α → z = y := by
    intro α; induction α using ZFSet.inductionOn with
    | h α ih =>
      intro y hyT z hyz
      rw [show F α = relCollapseStep N S₀ E α (wfRecGraph (relCollapseStep N S₀ E) α) from
        wfRec_eq _ α] at hyz
      unfold relCollapseStep at hyz
      obtain ⟨_, a, _, z', _, hPrEq, _, hFwd, hBwd⟩ := ZFSet.mem_sep.mp hyz
      obtain ⟨haEq, rfl⟩ := ZFSet.pair_inj.mp hPrEq
      ext w
      constructor
      · intro hwz
        obtain ⟨b, hbS, hba, hbwU⟩ := hFwd w hwz
        obtain ⟨u, hub⟩ := mem_ran.mp (hS₀Eq ▸ hbS)
        have huT : u ∈ T := hιDom ▸ mem_dom.mpr ⟨b, hub⟩
        have hbEq : b = apply ι u := (apply_eq_of_mem hιFn hub).symm
        obtain ⟨S, hSRan, hbwS⟩ := ZFSet.mem_sUnion.mp hbwU
        obtain ⟨β, hβS⟩ := mem_ran.mp hSRan
        obtain ⟨β', hβα, hEq⟩ := mem_wfRecGraph.mp hβS
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rw [ih β hβα u huT w (hbEq ▸ hbwS)]
        exact (hMemE u huT y hyT).mp (hbEq ▸ haEq ▸ hba)
      · intro hwy
        have hwT : w ∈ T := hTTrans y hyT hwy
        have hba : ZFSet.pair (apply ι w) (apply ι y) ∈ E := (hMemE w hwT y hyT).mpr hwy
        have hwaS : apply ι w ∈ S₀ :=
          hS₀Eq.symm ▸ mem_ran.mpr ⟨w, pair_apply_mem hιFn (hιDom.symm ▸ hwT)⟩
        obtain ⟨_, a', _, _, _, hPrEq', hPred, _, _⟩ := ZFSet.mem_sep.mp hyz
        obtain ⟨ha'Eq, _⟩ := ZFSet.pair_inj.mp hPrEq'
        obtain ⟨w', hw'Ran, hww'U⟩ := hPred (apply ι w) hwaS (ha'Eq ▸ hba)
        obtain ⟨S, hSRan, hww'S⟩ := ZFSet.mem_sUnion.mp hww'U
        obtain ⟨β, hβS⟩ := mem_ran.mp hSRan
        obtain ⟨β', hβα, hEq⟩ := mem_wfRecGraph.mp hβS
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact (ih β hβα w hwT w' hww'S) ▸ hBwd (apply ι w) hwaS (haEq ▸ hba) w' hw'Ran hww'U
  have hFHit : ∀ y ∈ T, y ∈ N ∧ ZFSet.pair (apply ι y) y ∈ F y.rank.toZFSet := by
    intro y; induction y using ZFSet.inductionOn with
    | h y ih =>
      intro hyT
      have hGrN := wfRecGraph_mem (fun _ _ _ hr => relCollapseStep_mem hS₀N hEN hr)
        (definable3_relCollapseStep hS₀N hEN) (hRkN y hyT)
      let U := ZFSet.sUnion (ran (wfRecGraph (relCollapseStep N S₀ E) y.rank.toZFSet))
      have hUN : U ∈ N := TransitiveModel.sUnion_mem (ran_mem hGrN)
      have hySubRanU : y ⊆ ran U := fun w hwy => by
        have hwT : w ∈ T := hTTrans y hyT hwy
        have hwRkMem : w.rank.toZFSet ∈ y.rank.toZFSet :=
          Ordinal.mem_toZFSet_iff.mpr ⟨w.rank, ZFSet.rank_lt_of_mem hwy, rfl⟩
        exact mem_ran.mpr ⟨apply ι w, ZFSet.mem_sUnion.mpr ⟨F w.rank.toZFSet,
          mem_ran.mpr ⟨w.rank.toZFSet, mem_wfRecGraph.mpr ⟨w.rank.toZFSet, hwRkMem, rfl⟩⟩,
          (ih w hwy hwT).2⟩⟩
      have hyaS : apply ι y ∈ S₀ :=
        hS₀Eq.symm ▸ mem_ran.mpr ⟨y, pair_apply_mem hιFn (hιDom.symm ▸ hyT)⟩
      have hyN : y ∈ N := by
        have hyEqSep : y = ZFSet.sep (fun w => ∃ b ∈ S₀,
            ZFSet.pair b (apply ι y) ∈ E ∧ ZFSet.pair b w ∈ U) (ran U) := by
          ext w; rw [ZFSet.mem_sep]
          constructor
          · intro hwy
            have hwT : w ∈ T := hTTrans y hyT hwy
            have hwRkMem : w.rank.toZFSet ∈ y.rank.toZFSet :=
              Ordinal.mem_toZFSet_iff.mpr ⟨w.rank, ZFSet.rank_lt_of_mem hwy, rfl⟩
            exact ⟨hySubRanU hwy, apply ι w,
              hS₀Eq.symm ▸ mem_ran.mpr ⟨w, pair_apply_mem hιFn (hιDom.symm ▸ hwT)⟩,
              (hMemE w hwT y hyT).mpr hwy, ZFSet.mem_sUnion.mpr ⟨F w.rank.toZFSet,
                mem_ran.mpr ⟨w.rank.toZFSet, mem_wfRecGraph.mpr ⟨w.rank.toZFSet, hwRkMem, rfl⟩⟩,
                (ih w hwy hwT).2⟩⟩
          · rintro ⟨_, b, hbS, hba, hbwU⟩
            obtain ⟨u, hub⟩ := mem_ran.mp (hS₀Eq ▸ hbS)
            have huT : u ∈ T := hιDom ▸ mem_dom.mpr ⟨b, hub⟩
            have hbEq : b = apply ι u := (apply_eq_of_mem hιFn hub).symm
            obtain ⟨S, hSRan, hbwS⟩ := ZFSet.mem_sUnion.mp hbwU
            obtain ⟨β, hβS⟩ := mem_ran.mp hSRan
            obtain ⟨β', _, hEq⟩ := mem_wfRecGraph.mp hβS
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
            exact (hFUniq β u huT w (hbEq ▸ hbwS)) ▸ (hMemE u huT y hyT).mp (hbEq ▸ hba)
        rw [hyEqSep]
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ b ∈ ρ 1, ZFSet.pair b (ρ 2) ∈ ρ 3 ∧ ZFSet.pair b (ρ 0) ∈ ρ 4) :=
          PureDelta0.bex 1 ((PureDelta0.pair_mem 0 3 4).and (PureDelta0.pair_mem 0 1 5))
        have hD := hRaw.toDefinable1 (M := N) [S₀, apply ι y, E, U] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl
          · exact hS₀N
          · exact TransitiveModel.trans hS₀N hyaS
          · exact hEN
          · exact hUN)
        exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) (ran_mem hUN)
      refine ⟨hyN, ?_⟩
      rw [show F y.rank.toZFSet = relCollapseStep N S₀ E y.rank.toZFSet
        (wfRecGraph (relCollapseStep N S₀ E) y.rank.toZFSet) from wfRec_eq _ _]
      unfold relCollapseStep
      have hyPow : y ∈ TransitiveModel.powersetIn N (ran U) :=
        (TransitiveModel.mem_powersetIn (ran_mem hUN)).mpr ⟨hyN, hySubRanU⟩
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hyaS, hyPow⟩, apply ι y, hyaS, y, hyPow,
        rfl, fun b hbS hba => ?_, fun w hwy => ?_, fun b hbS hba w _ hbwU => ?_⟩
      · obtain ⟨u, hub⟩ := mem_ran.mp (hS₀Eq ▸ hbS)
        have huT : u ∈ T := hιDom ▸ mem_dom.mpr ⟨b, hub⟩
        have hbEq : b = apply ι u := (apply_eq_of_mem hιFn hub).symm
        have huy : u ∈ y := (hMemE u huT y hyT).mp (hbEq ▸ hba)
        have huRkMem : u.rank.toZFSet ∈ y.rank.toZFSet :=
          Ordinal.mem_toZFSet_iff.mpr ⟨u.rank, ZFSet.rank_lt_of_mem huy, rfl⟩
        have hbuU : ZFSet.pair b u ∈ U := hbEq.symm ▸ ZFSet.mem_sUnion.mpr ⟨F u.rank.toZFSet,
          mem_ran.mpr ⟨u.rank.toZFSet, mem_wfRecGraph.mpr ⟨u.rank.toZFSet, huRkMem, rfl⟩⟩,
          (ih u huy huT).2⟩
        exact ⟨u, mem_ran.mpr ⟨b, hbuU⟩, hbuU⟩
      · have hwT : w ∈ T := hTTrans y hyT hwy
        have hwRkMem : w.rank.toZFSet ∈ y.rank.toZFSet :=
          Ordinal.mem_toZFSet_iff.mpr ⟨w.rank, ZFSet.rank_lt_of_mem hwy, rfl⟩
        exact ⟨apply ι w,
          hS₀Eq.symm ▸ mem_ran.mpr ⟨w, pair_apply_mem hιFn (hιDom.symm ▸ hwT)⟩,
          (hMemE w hwT y hyT).mpr hwy, ZFSet.mem_sUnion.mpr ⟨F w.rank.toZFSet,
            mem_ran.mpr ⟨w.rank.toZFSet, mem_wfRecGraph.mpr ⟨w.rank.toZFSet, hwRkMem, rfl⟩⟩,
            (ih w hwy hwT).2⟩⟩
      · obtain ⟨u, hub⟩ := mem_ran.mp (hS₀Eq ▸ hbS)
        have huT : u ∈ T := hιDom ▸ mem_dom.mpr ⟨b, hub⟩
        have hbEq : b = apply ι u := (apply_eq_of_mem hιFn hub).symm
        obtain ⟨S, hSRan, hbwS⟩ := ZFSet.mem_sUnion.mp hbwU
        obtain ⟨β, hβS⟩ := mem_ran.mp hSRan
        obtain ⟨β', _, hEq⟩ := mem_wfRecGraph.mp hβS
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact (hFUniq β u huT w (hbEq ▸ hbwS)) ▸ (hMemE u huT y hyT).mp (hbEq ▸ hba)
  exact fun y hyT => (hFHit y hyT).1

/-- Every set `x ∈ M[G']` whose transitive closure `tc {x}` injects into `λ` inside `M[G']`
already belongs to the ultrapower generic extension `N_U[G']`! -/
theorem mem_ultrapower_extension_of_hasInjectionIn_tc (M : CTM.{u})
    (poset : ForcingPoset M.carrier) {κ lam U x : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ)
    (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam)
    (hWlam : ZFSet.omega.{u} ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    (hPH : poset.P ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hLeH : poset.le ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    {G' : Set ZFSet.{u}}
    (hG'_N : IsGeneric
      (⟨poset.P, poset.le, poset.one,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hPH,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hLeH,
        TransitiveModel.trans (M := (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier)
          (heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hPH)
          poset.one_mem_P,
        poset.one_mem_P, poset.le_subset, poset.le_refl, poset.le_trans, poset.le_one⟩ :
        ForcingPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier) G')
    (hxMG : x ∈ genericExtension M.carrier poset.P G')
    (hTcInj : HasInjectionIn (genericExtension M.carrier poset.P G') (tc {x}) lam) :
    x ∈ genericExtension (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier poset.P G' := by
  have : TransitiveModel M.carrier := M.model
  have hG'_M : IsGeneric poset G' :=
    isGeneric_of_ultrapower_generic M poset hSC hlamM hlamCard.1 hU hPH hLeH hG'_N
  let MG := (M.extend poset hG'_M).carrier
  have : TransitiveModel MG := (M.extend poset hG'_M).model
  let N_U := ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU
  let posetN : ForcingPoset N_U.carrier :=
    ⟨poset.P, poset.le, poset.one,
      heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hPH,
      heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hLeH,
      TransitiveModel.trans (M := N_U.carrier)
        (heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hPH)
        poset.one_mem_P,
      poset.one_mem_P, poset.le_subset, poset.le_refl, poset.le_trans, poset.le_one⟩
  let NG := (N_U.extend posetN hG'_N).carrier
  have : TransitiveModel NG := (N_U.extend posetN hG'_N).model
  have hθM := cardSuccIn_mem (M := M.carrier) hlamM
  obtain ⟨hθReg, hWθ⟩ := isRegularCardinalIn_cardSuccIn hlamM hlamCard hWlam
  have hlamθ : lam ∈ cardSuccIn M.carrier lam := mem_cardSuccIn_of_isOrdinal hlamM hlamCard.1
  have hlamH : lam ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    ordinal_mem_heredCardLtIn hθM hθReg.1 hlamθ
  have hLamProdH := prod_mem_heredCardLtIn hθM hθReg hWθ hlamH hlamH
  let T := tc ({x} : ZFSet.{u})
  have hTMG : T ∈ MG := tc_mem (TransitiveModel.singleton_mem hxMG)
  have hxT : x ∈ T := subset_tc _ (ZFSet.mem_singleton.mpr rfl)
  obtain ⟨ι, hιMG, hιInj⟩ := hTcInj
  have hιFn : IsFunction ι := isFunction_of_isFunc hιInj.1
  have hιDom : dom ι = T := dom_eq_of_isFunc hιInj.1
  let S₀ := ran ι
  have hS₀MG : S₀ ∈ MG := ran_mem hιMG
  have hS₀Sub : S₀ ⊆ lam := fun a ha =>
    let ⟨y, hya⟩ := mem_ran.mp ha; (ZFSet.pair_mem_prod.mp (hιInj.1.1 hya)).2
  have hS₀NG : S₀ ∈ NG :=
    subset_mem_ultrapower_extension M poset hSC hlamM hlamCard hWlam hU hPH hLeH hlamH hG'_N
      hS₀MG hS₀Sub
  let E := ZFSet.sep (fun pr => ∃ y ∈ T, ∃ z ∈ T, y ∈ z ∧
      pr = ZFSet.pair (apply ι y) (apply ι z)) (ZFSet.prod S₀ S₀)
  have hEMG : E ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ y ∈ ρ 1, ∃ z ∈ ρ 1, y ∈ z ∧
          ∃ a ∈ ρ 2, ZFSet.pair y a ∈ ρ 3 ∧ ∃ b ∈ ρ 2, ZFSet.pair z b ∈ ρ 3 ∧
            ρ 0 = ZFSet.pair a b) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.mem 1 0).and
        (PureDelta0.bex 4 ((PureDelta0.pair_mem 2 0 6).and
          (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.isPair 1 0 4)))))))
    have hD := hRaw.toDefinable1 (M := MG) [T, S₀, ι] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun pr _ => ?_)
      (TransitiveModel.prod_mem hS₀MG hS₀MG)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun y => and_congr_right fun hyT =>
      exists_congr fun z => and_congr_right fun hzT => and_congr_right fun _ => ?_
    have hyApp := pair_apply_mem hιFn (hιDom.symm ▸ hyT)
    have hzApp := pair_apply_mem hιFn (hιDom.symm ▸ hzT)
    exact ⟨fun ⟨a, _, hya, b, _, hzb, hEq⟩ => by
        rw [← apply_eq_of_mem hιFn hya, ← apply_eq_of_mem hιFn hzb] at hEq; exact hEq,
      fun hEq => ⟨apply ι y, mem_ran.mpr ⟨y, hyApp⟩, hyApp, apply ι z, mem_ran.mpr ⟨z, hzApp⟩,
        hzApp, hEq⟩⟩
  have hESub : E ⊆ ZFSet.prod lam lam := fun pr hpr => by
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr)
    exact ZFSet.pair_mem_prod.mpr ⟨hS₀Sub ha, hS₀Sub hb⟩
  have hENG : E ∈ NG :=
    subset_mem_ultrapower_extension M poset hSC hlamM hlamCard hWlam hU hPH hLeH hLamProdH hG'_N
      hEMG hESub
  have hMemE : ∀ y ∈ T, ∀ z ∈ T,
      ZFSet.pair (apply ι y) (apply ι z) ∈ E ↔ y ∈ z := fun y hyT z hzT => by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    have hya : apply ι y ∈ S₀ := mem_ran.mpr ⟨y, pair_apply_mem hιFn (hιDom.symm ▸ hyT)⟩
    have hza : apply ι z ∈ S₀ := mem_ran.mpr ⟨z, pair_apply_mem hιFn (hιDom.symm ▸ hzT)⟩
    refine ⟨fun ⟨_, y', hy'T, z', hz'T, hy'z', hEq⟩ => ?_,
      fun hyz => ⟨⟨hya, hza⟩, y, hyT, z, hzT, hyz, rfl⟩⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq
    exact (hιInj.apply_inj hyT hy'T h1) ▸ (hιInj.apply_inj hzT hz'T h2) ▸ hy'z'
  have hRkNG : ∀ y ∈ T, y.rank.toZFSet ∈ NG := fun y hyT => by
    obtain ⟨τy, hτyM, _, hValy⟩ := TransitiveModel.trans (M := MG) hTMG hyT
    have hyRkM : y.rank.toZFSet ∈ M.carrier := by
      rcases lt_or_eq_of_le (hValy ▸ val_rank_le G' τy) with hlt | hEq
      · exact TransitiveModel.trans (rank_toZFSet_mem hτyM)
          (Ordinal.mem_toZFSet_iff.mpr ⟨y.rank, hlt, rfl⟩)
      · rw [hEq]; exact rank_toZFSet_mem hτyM
    exact subset_genericExtension posetN hG'_N.one_mem
      (ord_mem_ultrapowerCarrier hSC.1 hSC.2.1 hlamM hU hyRkM (ZFSet.isOrdinal_toZFSet _))
  exact relCollapse_mem_of_iso (isTransitive_tc _) hS₀NG hENG hιInj rfl hMemE hRkNG x hxT

/-! #### Part 4B.4: Ultrapower Transfer of Properness (`isProperIn_ultrapower_transfer`) -/

/-- If `S ∈ M` consists of `P`-names and `Y ∈ M[G]` satisfies `Y ⊆ { val G σ | σ ∈ S }`, then
`HasInjectionIn M[G] Y S`. -/
theorem hasInjectionIn_of_subset_val_image (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) {S Y : ZFSet.{u}}
    (hSM : S ∈ M.carrier) (hSNames : ∀ σ ∈ S, IsName poset.P σ)
    (hYMG : Y ∈ (M.extend poset hG).carrier) (hYSub : ∀ y ∈ Y, ∃ σ ∈ S, val G σ = y) :
    HasInjectionIn (M.extend poset hG).carrier Y S := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub := subset_genericExtension poset hG.one_mem
  have hSMG : S ∈ MG := hSub hSM
  rcases ZFSet.eq_empty_or_nonempty Y with rfl | ⟨y₀, hy₀⟩
  · exact ⟨∅, TransitiveModel.empty_mem MG,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun x hx => (ZFSet.notMem_empty _ hx).elim⟩,
      fun x hx => (ZFSet.notMem_empty _ hx).elim⟩
  · -- Construct the `P`-name `E_S = { (opairName one (check one σ) σ, one) | σ ∈ S } ∈ M`.
    have hCkDef := definable2_check (M := M.carrier) poset.one_mem
    have hOpDef := definable3_opairName (M := M.carrier) poset.one_mem
    have hDef : Definable2 M.carrier (fun σ pr =>
        pr = ZFSet.pair (opairName poset.one (check poset.one σ) σ) poset.one) := by
      have hT := TransitiveModel.trans (M := M.carrier)
      have hNe := TransitiveModel.nonempty (M := M.carrier)
      have hEx : DefinablePred M.carrier (fun ρ =>
          ∃ c ∈ M.carrier, c = check poset.one (ρ 0) ∧
          ∃ op ∈ M.carrier, op = opairName poset.one c (ρ 0) ∧
          ρ 1 = ZFSet.pair op poset.one) :=
        (DefinablePred.ex
          ((hCkDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
            (DefinablePred.ex
              ((hOpDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).and
                (((Delta0Pred.isPair hT hNe 0 1 2).reindex
                  (fun | 0 => 1 | 1 => 0 | 2 => 4 | n => n)).spec
                    poset.one_mem).toDefinable)))).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact hEx.of_iff fun ρ hρ =>
        ⟨fun ⟨_, _, rfl, _, _, rfl, hE⟩ => hE, fun hE =>
          ⟨_, check_mem poset.one_mem (hρ 0), rfl, _,
           opairName_mem poset.one_mem (check_mem poset.one_mem (hρ 0)) (hρ 0), rfl, hE⟩⟩
    obtain ⟨ES, hESM, hESMem⟩ := TransitiveModel.replacement_of_definable hDef hSM
      (fun σ hσ => let hσM := TransitiveModel.trans hSM hσ
        ⟨_, ⟨TransitiveModel.pair_mem
          (opairName_mem poset.one_mem (check_mem poset.one_mem hσM) hσM) poset.one_mem, rfl⟩,
         fun _ ⟨_, hEq⟩ => hEq⟩)
    have hESName : IsName poset.P ES := by
      rw [isName_iff]; intro pr hpr
      obtain ⟨_, σ, hσS, rfl⟩ := (hESMem pr).mp hpr
      exact ⟨_, poset.one, rfl, poset.one_mem_P,
        isName_opairName poset.one_mem_P (isName_check poset.one_mem_P σ) (hSNames σ hσS)⟩
    let ev := val G ES
    have hevMG : ev ∈ MG := ⟨ES, hESM, hESName, rfl⟩
    have hevMem : ∀ pr, pr ∈ ev ↔ ∃ σ ∈ S, pr = ZFSet.pair σ (val G σ) := fun pr => by
      change pr ∈ val G ES ↔ _; rw [mem_val]
      constructor
      · rintro ⟨τ, p, hτp, _, rfl⟩
        obtain ⟨_, σ, hσS, hEq⟩ := (hESMem _).mp hτp
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq
        exact ⟨σ, hσS, (val_opairName hG.one_mem).trans (by rw [val_check hG.one_mem])⟩
      · rintro ⟨σ, hσS, rfl⟩
        exact ⟨opairName poset.one (check poset.one σ) σ, poset.one,
          (hESMem _).mpr ⟨TransitiveModel.pair_mem
            (opairName_mem poset.one_mem (check_mem poset.one_mem (TransitiveModel.trans hSM hσS))
              (TransitiveModel.trans hSM hσS)) poset.one_mem, σ, hσS, rfl⟩,
          hG.one_mem, (val_opairName hG.one_mem).trans (by rw [val_check hG.one_mem])⟩
    let g := ZFSet.sep (fun pr => ∃ σ ∈ S, ∃ y ∈ Y, pr = ZFSet.pair σ y ∧
        (ZFSet.pair σ y ∈ ev ∨ (y = y₀ ∧ ∀ z ∈ Y, ZFSet.pair σ z ∉ ev))) (ZFSet.prod S Y)
    have hgMG : g ∈ MG := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ σ ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair σ y ∧
            (ZFSet.pair σ y ∈ ρ 3 ∨ (y = ρ 4 ∧ ∀ z ∈ ρ 2, ZFSet.pair σ z ∉ ρ 3))) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.pair_mem 1 0 5).or
            ((PureDelta0.eq 0 6).and (PureDelta0.ball 4 (PureDelta0.pair_mem 2 0 6).not)))))
      have hD := hRaw.toDefinable1 (M := MG) [S, Y, ev, y₀] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hSMG
        · exact hYMG
        · exact hevMG
        · exact TransitiveModel.trans hYMG hy₀)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.prod_mem hSMG hYMG)
    have hSurj : HasSurjectionIn MG S Y := by
      refine ⟨g, hgMG, ⟨ZFSet.sep_subset, fun σ hσS => ?_⟩, fun y hyY => ?_⟩
      · by_cases hIn : val G σ ∈ Y
        · refine ⟨val G σ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hσS, hIn⟩,
              σ, hσS, val G σ, hIn, rfl, Or.inl ((hevMem _).mpr ⟨σ, hσS, rfl⟩)⟩, fun y' hy' => ?_⟩
          obtain ⟨_, _, _, _, _, hEq, hOr⟩ := ZFSet.mem_sep.mp hy'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          rcases hOr with hEv | ⟨_, hNone⟩
          · obtain ⟨σ', _, hE⟩ := (hevMem _).mp hEv
            obtain ⟨rfl, hY⟩ := ZFSet.pair_inj.mp hE; exact hY
          · exact (hNone (val G σ) hIn ((hevMem _).mpr ⟨σ, hσS, rfl⟩)).elim
        · have hNone : ∀ z ∈ Y, ZFSet.pair σ z ∉ ev := fun z hzY hEv => by
            obtain ⟨σ', _, hE⟩ := (hevMem _).mp hEv
            obtain ⟨rfl, hY⟩ := ZFSet.pair_inj.mp hE
            exact hIn (hY ▸ hzY)
          refine ⟨y₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hσS, hy₀⟩,
              σ, hσS, y₀, hy₀, rfl, Or.inr ⟨rfl, hNone⟩⟩, fun y' hy' => ?_⟩
          obtain ⟨_, _, _, y'', hy''Y, hEq, hOr⟩ := ZFSet.mem_sep.mp hy'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          rcases hOr with hEv | ⟨rfl, _⟩
          · exact (hNone y' hy''Y hEv).elim
          · rfl
      · obtain ⟨σ, hσS, rfl⟩ := hYSub y hyY
        exact ⟨σ, hσS, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hσS, hyY⟩,
          σ, hσS, val G σ, hyY, rfl, Or.inl ((hevMem _).mpr ⟨σ, hσS, rfl⟩)⟩⟩
    exact hasInjectionIn_of_hasSurjectionIn hYMG hSMG hSurj

private theorem tc_val_subset_image {P : ZFSet.{u}} (G : Set ZFSet.{u}) :
    ∀ τ : ZFSet.{u}, IsName P τ →
      ∀ y ∈ tc (val G τ), ∃ σ ∈ tc τ, IsName P σ ∧ val G σ = y := by
  intro τ
  induction τ using (InvImage.wf ZFSet.rank wellFounded_lt).induction with
  | h τ ih =>
    intro hτN y hy
    have hSub : ∀ w ∈ tc (val G τ), ∃ σ ∈ tc τ, IsName P σ ∧ val G σ = w := by
      let A := ZFSet.sep (fun w => ∃ σ ∈ tc τ, IsName P σ ∧ val G σ = w) (tc (val G τ))
      have hSubA : val G τ ⊆ A := fun w hw => by
        obtain ⟨σ, p, hσp, _, rfl⟩ := mem_val.mp hw
        obtain ⟨σ', p', hEq, _, hσN⟩ := (isName_iff.mp hτN) _ hσp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        have hσTc : σ ∈ tc τ :=
          isTransitive_tc τ _ (isTransitive_tc τ _ (subset_tc τ hσp)
            (ZFSet.mem_insert {σ} { {σ, p} })) (ZFSet.mem_singleton.mpr rfl)
        exact ZFSet.mem_sep.mpr ⟨subset_tc _ hw, σ, hσTc, hσN, rfl⟩
      have hATrans : A.IsTransitive := fun w hw u huw => by
        obtain ⟨hwTc, σ, hσTc, hσN, rfl⟩ := ZFSet.mem_sep.mp hw
        have huTc : u ∈ tc (val G σ) := subset_tc _ huw
        obtain ⟨ρ, hρTc, hρN, rfl⟩ := ih σ (rank_lt_of_mem_tc hσTc) hσN u huTc
        have hρTau : ρ ∈ tc τ := tc_subset_of_isTransitive (isTransitive_tc τ σ hσTc)
          (isTransitive_tc τ) hρTc
        exact ZFSet.mem_sep.mpr ⟨isTransitive_tc _ _ hwTc huw, ρ, hρTau, hρN, rfl⟩
      exact fun w hw => (ZFSet.mem_sep.mp (tc_subset_of_isTransitive hSubA hATrans hw)).2
    exact hSub y hy

/-- **Full `H(λ^+)` Closure of the Ultrapower Extension**: if `poset` has `κ`-cc, `λ ≥ κ` is a
cardinal in `M`, and `poset.P, poset.le ∈ H(λ^+)^M`, then
`heredCardLtIn M[G'] (cardSuccIn M[G'] lam) ⊆ N_U[G']`! -/
theorem heredCardLtIn_extension_subset_ultrapower (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {κ lam U : ZFSet.{u}} (hSC : IsSupercompactIn M.carrier κ)
    (hKcc : HasKappaCC M.carrier poset κ)
    (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam) (hκLam : κ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    (hPH : poset.P ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hLeH : poset.le ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    {G' : Set ZFSet.{u}}
    (hG'_N : IsGeneric
      (⟨poset.P, poset.le, poset.one,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hPH,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hLeH,
        TransitiveModel.trans (M := (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier)
          (heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hPH)
          poset.one_mem_P,
        poset.one_mem_P, poset.le_subset, poset.le_refl, poset.le_trans, poset.le_one⟩ :
        ForcingPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier) G') :
    let hG'_M := isGeneric_of_ultrapower_generic M poset hSC hlamM hlamCard.1 hU hPH hLeH hG'_N
    ∀ x ∈ @heredCardLtIn (M.extend poset hG'_M).carrier (M.extend poset hG'_M).model
        (@cardSuccIn (M.extend poset hG'_M).carrier (M.extend poset hG'_M).model lam),
      x ∈ genericExtension (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier poset.P G' := by
  intro hG'_M x hxH
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend poset hG'_M).carrier
  have : TransitiveModel MG := (M.extend poset hG'_M).model
  have hSub := subset_genericExtension poset hG'_M.one_mem
  have hWlam : ZFSet.omega.{u} ⊆ lam := fun z hz =>
    hκLam (hSC.2.2.1.1.1.isTransitive.mem_trans hz hSC.2.1)
  have hlamMG : lam ∈ MG := hSub hlamM
  have hlamCardMG : IsCardinalIn MG lam :=
    hasKappaCC_preserves_cardinals_ge M poset hSC.1 hSC.2.2.1 hSC.2.1 hKcc hG'_M hlamM hlamCard
      hκLam
  have hθMG := cardSuccIn_mem (M := MG) hlamMG
  obtain ⟨hθRegMG, hWθMG⟩ := isRegularCardinalIn_cardSuccIn hlamMG hlamCardMG hWlam
  have hxSingH : ({x} : ZFSet.{u}) ∈ heredCardLtIn MG (cardSuccIn MG lam) :=
    singleton_mem_heredCardLtIn hθMG hθRegMG hWθMG hxH
  obtain ⟨hxMG, _⟩ := (mem_heredCardLtIn hθMG hθRegMG.1).mp hxH
  obtain ⟨_, α, hαθ, hTcInjα⟩ := (mem_heredCardLtIn hθMG hθRegMG.1).mp hxSingH
  have hTcInjLam : HasInjectionIn MG (tc {x}) lam :=
    hasInjectionIn_trans (tc_mem (TransitiveModel.singleton_mem hxMG))
      (TransitiveModel.trans hθMG hαθ) hlamMG hTcInjα
      (hasInjectionIn_of_mem_cardSuccIn hlamMG hαθ)
  exact mem_ultrapower_extension_of_hasInjectionIn_tc M poset hSC hlamM hlamCard hWlam hU hPH hLeH
    hG'_N hxMG hTcInjLam

/-- If `QP' ∈ H(λ^+)^M` is a `P`-name and `𝒫^M(dom QP' × P.P)` injects into `λ`, then both
`val G' QP'` and `𝒫^{M[G']}(val G' QP')` lie in `H(λ^+)^{M[G']}`! -/
theorem val_and_powerset_mem_heredCardLtIn (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {κ lam QP' : ZFSet.{u}} (hSC : IsSupercompactIn M.carrier κ)
    (hKcc : HasKappaCC M.carrier poset κ)
    (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam) (hκLam : κ ⊆ lam)
    (hQP'N : IsName poset.P QP')
    (hQP'H : QP' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hPowDom : HasInjectionIn M.carrier
      (TransitiveModel.powersetIn M.carrier (ZFSet.prod (dom QP') poset.P)) lam)
    {G' : Set ZFSet.{u}} (hG' : IsGeneric poset G') :
    val G' QP' ∈ @heredCardLtIn (M.extend poset hG').carrier (M.extend poset hG').model
        (@cardSuccIn (M.extend poset hG').carrier (M.extend poset hG').model lam) ∧
    @TransitiveModel.powersetIn (M.extend poset hG').carrier (M.extend poset hG').model
        (val G' QP') ∈
      @heredCardLtIn (M.extend poset hG').carrier (M.extend poset hG').model
        (@cardSuccIn (M.extend poset hG').carrier (M.extend poset hG').model lam) := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend poset hG').carrier
  have : TransitiveModel MG := (M.extend poset hG').model
  have hSub := subset_genericExtension poset hG'.one_mem
  have hWlam : ZFSet.omega.{u} ⊆ lam := fun z hz =>
    hκLam (hSC.2.2.1.1.1.isTransitive.mem_trans hz hSC.2.1)
  have hθM := cardSuccIn_mem (M := M.carrier) hlamM
  have hθCardM := isCardinalIn_cardSuccIn (M := M.carrier) hlamM
  obtain ⟨hQP'M, μ₀, hμ₀θ, hTcQP'Inj⟩ := (mem_heredCardLtIn hθM hθCardM).mp hQP'H
  have hTcQP'Lam : HasInjectionIn M.carrier (tc QP') lam :=
    hasInjectionIn_trans (tc_mem hQP'M) (TransitiveModel.trans hθM hμ₀θ) hlamM hTcQP'Inj
      (hasInjectionIn_of_mem_cardSuccIn hlamM hμ₀θ)
  have hlamMG : lam ∈ MG := hSub hlamM
  have hlamCardMG : IsCardinalIn MG lam :=
    hasKappaCC_preserves_cardinals_ge M poset hSC.1 hSC.2.2.1 hSC.2.1 hKcc hG' hlamM hlamCard
      hκLam
  have hθMG := cardSuccIn_mem (M := MG) hlamMG
  obtain ⟨hθRegMG, hWθMG⟩ := isRegularCardinalIn_cardSuccIn hlamMG hlamCardMG hWlam
  have hlamθMG : lam ∈ cardSuccIn MG lam := mem_cardSuccIn_of_isOrdinal hlamMG hlamCardMG.1
  -- 1. `val G' QP' ∈ H(λ^+)^{M[G']}` via `tc_val_subset_image` on `Stc`.
  let Stc := ZFSet.sep (IsName poset.P) (tc QP')
  have hStcM : Stc ∈ M.carrier := by
    have hD : Definable1 M.carrier (IsName poset.P) :=
      ⟨ZFFormula.isNameF 1 0, fun _ => poset.P, fun _ => poset.P_mem, fun ρ hρ => by
        have h1 : interleave ρ (fun _ => poset.P) 1 = poset.P := interleave_odd ρ _ 0
        have h0 : interleave ρ (fun _ => poset.P) 0 = ρ 0 := interleave_even ρ _ 0
        rw [realize_isNameF (h1.symm ▸ poset.P_mem) (h0.symm ▸ hρ 0), h1, h0]⟩
    exact TransitiveModel.sep_mem_of_definable hD (tc_mem hQP'M)
  have hValMG : val G' QP' ∈ MG := ⟨QP', hQP'M, hQP'N, rfl⟩
  have hTcValInj : HasInjectionIn MG (tc (val G' QP')) lam := by
    have h1 : HasInjectionIn MG (tc (val G' QP')) Stc :=
      hasInjectionIn_of_subset_val_image M poset hG' hStcM (fun σ hσ => (ZFSet.mem_sep.mp hσ).2)
        (tc_mem hValMG) (fun y hy =>
          let ⟨σ, hσTc, hσN, hEq⟩ := tc_val_subset_image G' QP' hQP'N y hy
          ⟨σ, ZFSet.mem_sep.mpr ⟨hσTc, hσN⟩, hEq⟩)
    obtain ⟨f, hfM, hfI⟩ := hasInjectionIn_trans hStcM (tc_mem hQP'M) hlamM
      (hasInjectionIn_of_subset hStcM ZFSet.sep_subset) hTcQP'Lam
    exact hasInjectionIn_trans (tc_mem hValMG) (hSub hStcM) hlamMG h1 ⟨f, hSub hfM, hfI⟩
  have hValH : val G' QP' ∈ heredCardLtIn MG (cardSuccIn MG lam) :=
    (mem_heredCardLtIn hθMG hθRegMG.1).mpr ⟨hValMG, lam, hlamθMG, hTcValInj⟩
  -- 2. `𝒫^{M[G']}(val G' QP') ∈ H(λ^+)^{M[G']}` via `niceNamePool`!
  let Pool := TransitiveModel.powersetIn M.carrier (ZFSet.prod (dom QP') poset.P)
  have hPoolM : Pool ∈ M.carrier :=
    TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem (dom_mem hQP'M) poset.P_mem)
  have hPoolNames : ∀ τ ∈ Pool, IsName poset.P τ := fun τ hτ => by
    have hτSub := ((TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem (dom_mem hQP'M)
      poset.P_mem)).mp hτ).2
    rw [isName_iff]; intro pr hpr
    obtain ⟨σ, hσDom, p, hpP, rfl⟩ := ZFSet.mem_prod.mp (hτSub hpr)
    obtain ⟨q, hσq⟩ := mem_dom.mp hσDom
    obtain ⟨σ', q', hEq, _, hσN⟩ := (isName_iff.mp hQP'N) _ hσq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact ⟨σ, p, rfl, hpP, hσN⟩
  have hPowSubVal : ∀ D ∈ TransitiveModel.powersetIn MG (val G' QP'),
      ∃ τ ∈ Pool, val G' τ = D := fun D hD => by
    obtain ⟨hDMG, hDSub⟩ := (TransitiveModel.mem_powersetIn hValMG).mp hD
    obtain ⟨σD, hσDM, hσDN, rfl⟩ := hDMG
    let τ := ZFSet.sep (fun pr => ∃ σ ∈ dom QP', ∃ p ∈ poset.P,
        pr = ZFSet.pair σ p ∧ ForcesMem poset p σ σD) (ZFSet.prod (dom QP') poset.P)
    have hτM : τ ∈ M.carrier := by
      have hFM : Definable2 M.carrier (fun p σ => ForcesMem poset p σ σD) := by
        let params : ℕ → ZFSet.{u} := fun | 0 => poset.P | 1 => poset.le | _ => σD
        refine ⟨ZFFormula.forcesMemF 1 3 0 2 5, params, fun i => by
            rcases i with _ | _ | i <;> [exact poset.P_mem; exact poset.le_mem; exact hσDM],
          fun ρ hρ => ?_⟩
        exact (realize_forcesMemF (ρ := interleave ρ params) (iP := 1) (iLe := 3) (ip := 0)
          (iσ := 2) (iτ := 5) poset
          (by change interleave ρ params (2 * 0 + 1) = _; rw [interleave_odd]; rfl)
          (by change interleave ρ params (2 * 1 + 1) = _; rw [interleave_odd]; rfl)
          (by change interleave ρ params (2 * 1) ∈ _; rw [interleave_even]; exact hρ 1)
          (by change interleave ρ params (2 * 2 + 1) ∈ _; rw [interleave_odd]; exact hσDM)).symm
      have hP : Definable1 M.carrier (fun pr => ∃ σ ∈ dom QP', ∃ p ∈ poset.P,
          pr = ZFSet.pair σ p ∧ ForcesMem poset p σ σD) :=
        (DefinablePred.bex_const (TransitiveModel.trans (M := M.carrier)) (dom_mem hQP'M)
          (DefinablePred.bex_const (TransitiveModel.trans (M := M.carrier)) poset.P_mem
            ((Delta0Pred.isPair (TransitiveModel.trans (M := M.carrier))
              (TransitiveModel.nonempty (M := M.carrier)) 1 0 2).toDefinable.and
              (hFM.reindex (fun | 0 => 0 | 1 => 1 | n => n))))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hP
        (TransitiveModel.prod_mem (dom_mem hQP'M) poset.P_mem)
    have hτPool : τ ∈ Pool := (TransitiveModel.mem_powersetIn
      (TransitiveModel.prod_mem (dom_mem hQP'M) poset.P_mem)).mpr ⟨hτM, ZFSet.sep_subset⟩
    refine ⟨τ, hτPool, ?_⟩
    ext x; rw [mem_val]
    constructor
    · rintro ⟨σ, p, hσp, hpG', rfl⟩
      obtain ⟨_, σ', hσ'D, p', _, hEq, hFM⟩ := ZFSet.mem_sep.mp hσp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hσM := TransitiveModel.trans (dom_mem hQP'M) hσ'D
      obtain ⟨q, hσq⟩ := mem_dom.mp hσ'D
      obtain ⟨σ'', q'', hE, _, hσN⟩ := (isName_iff.mp hQP'N) _ hσq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
      exact (truth_mem hG' hσM hσDM hσN hσDN).mpr ⟨p, hpG', hFM⟩
    · intro hxD
      obtain ⟨σ, q, hσq, _, rfl⟩ := mem_val.mp (hDSub hxD)
      have hσD : σ ∈ dom QP' := mem_dom.mpr ⟨q, hσq⟩
      have hσM := TransitiveModel.trans (dom_mem hQP'M) hσD
      obtain ⟨σ', q', hE, _, hσN⟩ := (isName_iff.mp hQP'N) _ hσq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
      obtain ⟨p, hpG', hFM⟩ := (truth_mem hG' hσM hσDM hσN hσDN).mp hxD
      exact ⟨σ, p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hσD, hG'.subset hpG'⟩,
        σ, hσD, p, hG'.subset hpG', rfl, hFM⟩, hpG', rfl⟩
  have hPowInjLam : HasInjectionIn MG (TransitiveModel.powersetIn MG (val G' QP')) lam := by
    have h1 := hasInjectionIn_of_subset_val_image M poset hG' hPoolM hPoolNames
      (TransitiveModel.powersetIn_mem hValMG) hPowSubVal
    obtain ⟨f, hfM, hfI⟩ := hPowDom
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem hValMG) (hSub hPoolM) hlamMG h1
      ⟨f, hSub hfM, hfI⟩
  have hPowH : TransitiveModel.powersetIn MG (val G' QP') ∈ heredCardLtIn MG (cardSuccIn MG lam) :=
    mem_heredCardLtIn_of_subset hθMG hθRegMG hWθMG (TransitiveModel.powersetIn_mem hValMG)
      (fun D hD => let ⟨hDMG, hDSub⟩ := (TransitiveModel.mem_powersetIn hValMG).mp hD
        subset_mem_heredCardLtIn_of_mem hθMG hθRegMG.1 hDMG hValH hDSub)
      ⟨lam, hlamθMG, hPowInjLam⟩
  exact ⟨hValH, hPowH⟩

/-- **Ultrapower Properness Transfer (`isProperIn_ultrapower_transfer`)**:
if `(QP', Qle', Qone')` is forced by `∅` over `(poset, M)` to be a proper forcing poset, `poset` has
`κ`-cc, and `λ ≥ κ` is a cardinal in `M` large enough to capture `poset`, `QP', Qle', Qone'`, and
`𝒫^M(dom QP' × poset.P)`, then `(QP', Qle', Qone')` is ALSO forced by `∅` over `(poset, N_U)` to be
a proper forcing poset! -/
theorem isProperIn_ultrapower_transfer (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {κ lam U QP' Qle' Qone' : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hOne : poset.one = ∅)
    (hKcc : HasKappaCC M.carrier poset κ)
    (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam) (hκLam : κ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    (hPH : poset.P ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hLeH : poset.le ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hQP'H : QP' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hQle'H : Qle' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hQone'H : Qone' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hPowDom : HasInjectionIn M.carrier
      (TransitiveModel.powersetIn M.carrier (ZFSet.prod (dom QP') poset.P)) lam)
    (hGood : IsGoodStageTriple M.carrier poset.P poset.le QP' Qle' Qone') :
    IsGoodStageTriple (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier
      poset.P poset.le QP' Qle' Qone' := by
  have : TransitiveModel M.carrier := M.model
  let N_U := ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU
  have : TransitiveModel N_U.carrier := N_U.model
  have hθM := cardSuccIn_mem (M := M.carrier) hlamM
  have hθCardM := isCardinalIn_cardSuccIn (M := M.carrier) hlamM
  have hPN : poset.P ∈ N_U.carrier :=
    heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hPH
  have hLeN : poset.le ∈ N_U.carrier :=
    heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hLeH
  have hQP'N_mem : QP' ∈ N_U.carrier :=
    heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hQP'H
  have hQle'N_mem : Qle' ∈ N_U.carrier :=
    heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hQle'H
  have hQone'N_mem : Qone' ∈ N_U.carrier :=
    heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hQone'H
  obtain ⟨hPM, hLeM, hRawP, hQP'N, hQle'N, hQone'N, hForcM⟩ := hGood
  refine ⟨hPN, hLeN, hRawP, hQP'N, hQle'N, hQone'N, ?_⟩
  let posetN := mkForcingPosetOfRaw hPN hLeN (TransitiveModel.empty_mem N_U.carrier) hRawP
  let ρ : ℕ → ZFSet.{u} := envCons QP' (envCons Qle' (envCons Qone' (fun _ => ∅)))
  have hρN_mem : ∀ i, ρ i ∈ N_U.carrier := fun
    | 0 => hQP'N_mem | 1 => hQle'N_mem | 2 => hQone'N_mem
    | _ + 3 => TransitiveModel.empty_mem N_U.carrier
  have hρM : ∀ i, ρ i ∈ M.carrier := fun i =>
    ultrapowerCarrier_subset hSC.1 hSC.2.1 hlamM hU (hρN_mem i)
  have hρName : ∀ i, IsName poset.P (ρ i) := fun
    | 0 => hQP'N | 1 => hQle'N | 2 => hQone'N | _ + 3 => isName_empty poset.P
  refine (forces_iff_forall_generic N_U posetN (ZFFormula.isProperPosetF 0 1 2)
    hRawP.1 hρN_mem hρName).mpr ?_
  intro G' hG'_N h0G'
  have hPosetN_eq : posetN = ⟨poset.P, poset.le, poset.one, hPN, hLeN,
      TransitiveModel.trans hPN poset.one_mem_P, poset.one_mem_P, poset.le_subset,
      poset.le_refl, poset.le_trans, poset.le_one⟩ := forcingPoset_ext rfl rfl hOne.symm
  have hG'_N' : IsGeneric
      (⟨poset.P, poset.le, poset.one, hPN, hLeN, TransitiveModel.trans hPN poset.one_mem_P,
        poset.one_mem_P, poset.le_subset, poset.le_refl, poset.le_trans, poset.le_one⟩ :
        ForcingPoset N_U.carrier) G' := hPosetN_eq ▸ hG'_N
  have hG'_M : IsGeneric poset G' :=
    isGeneric_of_ultrapower_generic M poset hSC hlamM hlamCard.1 hU hPH hLeH hG'_N'
  let MG := (M.extend poset hG'_M).carrier
  let NG := (N_U.extend posetN hG'_N).carrier
  have : TransitiveModel MG := (M.extend poset hG'_M).model
  have : TransitiveModel NG := (N_U.extend posetN hG'_N).model
  have hNGSubMG : NG ⊆ MG := fun z hz => by
    obtain ⟨τ, hτN, hτName, hEq⟩ := hz
    exact ⟨τ, ultrapowerCarrier_subset hSC.1 hSC.2.1 hlamM hU hτN, hτName, hEq⟩
  -- Pull properness in `MG` from `hForcM`:
  have hPosetM_eq : mkForcingPosetOfRaw hPM hLeM (TransitiveModel.empty_mem M.carrier) hRawP =
      poset := forcingPoset_ext rfl rfl hOne.symm
  have hRealMG : Realize MG (ZFFormula.isProperPosetF 0 1 2) (val G' ∘ ρ) :=
    (truth_lemma hG'_M (ZFFormula.isProperPosetF 0 1 2) hρM hρName).mpr
      ⟨∅, h0G', hPosetM_eq ▸ hForcM⟩
  have hQPMG : val G' QP' ∈ MG := ⟨QP', hρM 0, hQP'N, rfl⟩
  have hQleMG : val G' Qle' ∈ MG := ⟨Qle', hρM 1, hQle'N, rfl⟩
  have hQoneMG : val G' Qone' ∈ MG := ⟨Qone', hρM 2, hQone'N, rfl⟩
  have hQPNG : val G' QP' ∈ NG := ⟨QP', hQP'N_mem, hQP'N, rfl⟩
  have hQleNG : val G' Qle' ∈ NG := ⟨Qle', hQle'N_mem, hQle'N, rfl⟩
  have hQoneNG : val G' Qone' ∈ NG := ⟨Qone', hQone'N_mem, hQone'N, rfl⟩
  rw [realize_isProperPosetF hQPMG hQleMG hQoneMG] at hRealMG
  obtain ⟨hRawQ, hPropMG⟩ := hRealMG
  change Realize NG (ZFFormula.isProperPosetF 0 1 2) (val G' ∘ ρ)
  rw [realize_isProperPosetF hQPNG hQleNG hQoneNG]
  refine ⟨hRawQ, ?_⟩
  let Q_MG := mkForcingPosetOfRaw hQPMG hQleMG hQoneMG hRawQ
  let Q_NG := mkForcingPosetOfRaw hQPNG hQleNG hQoneNG hRawQ
  -- Get club-proper witness `g ∈ MG` and show `g ∈ NG` and `IsClubProperWitness NG Q_NG g`!
  obtain ⟨g, hgMG, hgWitMG⟩ := (isProperIn_iff_exists_clubProperWitness Q_MG).mp hPropMG
  have hWlam : ZFSet.omega.{u} ⊆ lam := fun z hz =>
    hκLam (hSC.2.2.1.1.1.isTransitive.mem_trans hz hSC.2.1)
  have hlamMG : lam ∈ MG := subset_genericExtension poset hG'_M.one_mem hlamM
  have hlamCardMG := hasKappaCC_preserves_cardinals_ge M poset hSC.1 hSC.2.2.1 hSC.2.1 hKcc hG'_M
    hlamM hlamCard hκLam
  have hθMG := cardSuccIn_mem (M := MG) hlamMG
  obtain ⟨hθRegMG, hWθMG⟩ := isRegularCardinalIn_cardSuccIn hlamMG hlamCardMG hWlam
  have hHSubNG : ∀ z ∈ heredCardLtIn MG (cardSuccIn MG lam), z ∈ NG := fun z hz =>
    heredCardLtIn_extension_subset_ultrapower M poset hSC hKcc hlamM hlamCard hκLam hU hPH hLeH
      hG'_N' z hz
  obtain ⟨hValH, hPowH⟩ := val_and_powerset_mem_heredCardLtIn M poset hSC hKcc hlamM hlamCard hκLam
    hQP'N hQP'H hPowDom hG'_M
  have hgH : g ∈ heredCardLtIn MG (cardSuccIn MG lam) :=
    clubProperWitness_mem_heredCardLtIn Q_MG hθMG hθRegMG hWθMG hValH hPowH hgMG hgWitMG
  have hgNG : g ∈ NG := hHSubNG g hgH
  have hPowEq : TransitiveModel.powersetIn NG (val G' QP') =
      TransitiveModel.powersetIn MG (val G' QP') := by
    ext D
    rw [TransitiveModel.mem_powersetIn hQPNG, TransitiveModel.mem_powersetIn hQPMG]
    exact ⟨fun ⟨hDNG, hDSub⟩ => ⟨hNGSubMG hDNG, hDSub⟩,
      fun ⟨hDMG, hDSub⟩ => ⟨hHSubNG D (subset_mem_heredCardLtIn_of_mem hθMG hθRegMG.1 hDMG
        hValH hDSub), hDSub⟩⟩
  refine (isProperIn_iff_exists_clubProperWitness Q_NG).mpr ⟨g, hgNG, ?_⟩
  obtain ⟨hgFn, hgDom, hgVals, hgClose⟩ := hgWitMG
  have hHTransMG := heredCardLtIn_isTransitive hθMG hθRegMG.1
  have hμH := union_mem_heredCardLtIn hθMG hθRegMG hWθMG hValH hPowH
  have hFSμH := finSeqs_mem_heredCardLtIn hθMG hθRegMG hWθMG hμH
  have hWH : ZFSet.omega.{u} ∈ heredCardLtIn MG (cardSuccIn MG lam) :=
    omega_mem_heredCardLtIn hθMG hθRegMG.1 hWθMG
  refine ⟨hgFn, by simpa [Q_NG, Q_MG, mkForcingPosetOfRaw, hPowEq] using hgDom, fun s hs => ?_,
    fun X hXNG hXSub hXCnt hXCl p hpP hpX => ?_⟩
  · have hs' : s ∈ finSeqs (Q_MG.P ∪ TransitiveModel.powersetIn MG Q_MG.P) := by
      simpa [Q_NG, Q_MG, mkForcingPosetOfRaw, hPowEq] using hs
    obtain ⟨hSubμ, e, heMG, heInj⟩ := hgVals s hs'
    have hAppH : apply g s ∈ heredCardLtIn MG (cardSuccIn MG lam) := by
      have hPrH : ZFSet.pair s (apply g s) ∈ heredCardLtIn MG (cardSuccIn MG lam) :=
        hHTransMG g hgH (pair_apply_mem hgFn (hgDom.symm ▸ hs'))
      have hUPH : {s, apply g s} ∈ heredCardLtIn MG (cardSuccIn MG lam) :=
        hHTransMG _ hPrH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
      exact hHTransMG _ hUPH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
    have heH : e ∈ heredCardLtIn MG (cardSuccIn MG lam) :=
      subset_mem_heredCardLtIn_of_mem hθMG hθRegMG.1 heMG
        (prod_mem_heredCardLtIn hθMG hθRegMG hWθMG hAppH hWH) heInj.1.1
    exact ⟨by simpa [Q_NG, Q_MG, mkForcingPosetOfRaw, hPowEq] using hSubμ, e, hHSubNG e heH, heInj⟩
  · have hXSub' : X ⊆ Q_MG.P ∪ TransitiveModel.powersetIn MG Q_MG.P := by
      simpa [Q_NG, Q_MG, mkForcingPosetOfRaw, hPowEq] using hXSub
    have hXCnt' : IsCountableIn MG X := let ⟨e, heNG, heInj⟩ := hXCnt; ⟨e, hNGSubMG heNG, heInj⟩
    exact hgClose X (hNGSubMG hXNG) hXSub' hXCnt' hXCl p hpP hpX

/-! ### Part 4C: Extending Generic Filters in a Countable-Support Iteration -/

/-- Helper: inserting a single coordinate `(κ, τ)` into `w ∈ P_κ` produces a valid condition in
`P_{κ+1}` extending `w` with restriction `w`. -/
private theorem csIterInsertCoord_props {N : CTM.{u}} {κ' κ w τ : ZFSet.{u}}
    (spec : CSIterSpec N κ') (hκ : κ ∈ κ')
    (hw : w ∈ (csIterPoset N spec (ZFSet.mem_insert_of_mem κ' hκ)).P)
    (hτB : τ ∈ (csIterStageQ N spec hκ).B)
    (hFM : ForcesMem (csIterPoset N spec (ZFSet.mem_insert_of_mem κ' hκ)) w τ
      (csIterStageQ N spec hκ).qP) :
    let hκSucc : insert κ κ ∈ insert κ' κ' := by
      have hκ'Ord := spec.κ_ord
      rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (hκ'Ord.mem hκ)) hκ'Ord with
        hlt | hEq | hgt
      · exact ZFSet.mem_insert_of_mem κ' hlt
      · exact ZFSet.mem_insert_iff.mpr (Or.inl hEq)
      · exact (ZFSet.mem_irrefl κ' (by
          rcases ZFSet.mem_insert_iff.mp hgt with rfl | hκ'κ
          · exact hκ
          · exact hκ'Ord.isTransitive.mem_trans hκ'κ hκ)).elim
    let w' := insert (ZFSet.pair κ τ) w
    w' ∈ (csIterPoset N spec hκSucc).P ∧
    restrict w' κ = w ∧
    κ ∈ dom w' ∧
    apply w' κ = τ ∧
    (csIterPoset N spec hκSucc).Le w' w := by
  have : TransitiveModel N.carrier := N.model
  have hκIn : κ ∈ insert κ' κ' := ZFSet.mem_insert_of_mem κ' hκ
  have hκSucc : insert κ κ ∈ insert κ' κ' := by
    have hκ'Ord := spec.κ_ord
    rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (hκ'Ord.mem hκ)) hκ'Ord with
      hlt | hEq | hgt
    · exact ZFSet.mem_insert_of_mem κ' hlt
    · exact ZFSet.mem_insert_iff.mpr (Or.inl hEq)
    · exact (ZFSet.mem_irrefl κ' (by
        rcases ZFSet.mem_insert_iff.mp hgt with rfl | hκ'κ
        · exact hκ
        · exact hκ'Ord.isTransitive.mem_trans hκ'κ hκ)).elim
  obtain ⟨hwN, hwFn, hwSub, hwCnt, hwCoords⟩ := (mem_csIterP spec hκIn).mp hw
  have hκN : κ ∈ N.carrier := csIter_mem_M spec hκIn
  have hτN : τ ∈ N.carrier := TransitiveModel.trans (csIterStageQ N spec hκ).B_mem hτB
  let w' := insert (ZFSet.pair κ τ) w
  have hw'N : w' ∈ N.carrier := TransitiveModel.insert_mem (TransitiveModel.pair_mem hκN hτN) hwN
  have hκNotDom : κ ∉ dom w := fun h => ZFSet.mem_irrefl κ (hwSub h)
  have hw'Fn : IsFunction w' := by
    refine ⟨fun pr hpr => ?_, fun a y₁ y₂ h1 h2 => ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hpr with rfl | hprW
      · exact ⟨κ, τ, rfl⟩
      · exact hwFn.1 pr hprW
    · rcases ZFSet.mem_insert_iff.mp h1 with h1E | h1W <;>
        rcases ZFSet.mem_insert_iff.mp h2 with h2E | h2W
      · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp h1E
        obtain ⟨_, hEq⟩ := ZFSet.pair_inj.mp h2E; exact hEq.symm
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1E
        exact (hκNotDom (mem_dom.mpr ⟨y₂, h2W⟩)).elim
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2E
        exact (hκNotDom (mem_dom.mpr ⟨y₁, h1W⟩)).elim
      · exact hwFn.2 a y₁ y₂ h1W h2W
  have hDomW' : dom w' = insert κ (dom w) := by
    ext a; rw [mem_dom, ZFSet.mem_insert_iff, mem_dom]
    constructor
    · rintro ⟨y, hy⟩
      rcases ZFSet.mem_insert_iff.mp hy with hE | hyW
      · exact Or.inl (ZFSet.pair_inj.mp hE).1
      · exact Or.inr ⟨y, hyW⟩
    · rintro (rfl | ⟨y, hyW⟩)
      · exact ⟨τ, ZFSet.mem_insert _ _⟩
      · exact ⟨y, ZFSet.mem_insert_of_mem _ hyW⟩
  have hRestr : restrict w' κ = w := by
    ext pr; rw [mem_restrict]
    constructor
    · rintro ⟨hpr, a, haκ, y, rfl⟩
      rcases ZFSet.mem_insert_iff.mp hpr with hE | hW
      · obtain ⟨haEq, _⟩ := ZFSet.pair_inj.mp hE; exact (ZFSet.mem_irrefl κ (haEq ▸ haκ)).elim
      · exact hW
    · intro hpr
      obtain ⟨a, y, rfl⟩ := hwFn.1 pr hpr
      exact ⟨ZFSet.mem_insert_of_mem _ hpr, a, hwSub (mem_dom.mpr ⟨y, hpr⟩), y, rfl⟩
  have hAppκ : apply w' κ = τ := apply_eq_of_mem hw'Fn (ZFSet.mem_insert _ _)
  have hDomCnt : IsCountableIn N.carrier (dom w') := by
    rw [hDomW']; exact isCountableIn_insert hκN (dom_mem hwN) hwCnt
  have hw'P : w' ∈ (csIterPoset N spec hκSucc).P := by
    refine (mem_csIterP spec hκSucc).mpr ⟨hw'N, hw'Fn, fun β hβ => ?_, hDomCnt, fun β hβS hβd => ?_⟩
    · rw [hDomW', ZFSet.mem_insert_iff] at hβ
      rcases hβ with hEq | hβw
      · exact hEq.symm ▸ ZFSet.mem_insert κ κ
      · exact ZFSet.mem_insert_of_mem κ (hwSub hβw)
    · rw [hDomW', ZFSet.mem_insert_iff] at hβd
      rcases hβd with hEq | hβw
      · subst hEq; rw [hAppκ, hRestr]; exact ⟨hτB, hFM⟩
      · have hβκ : β ∈ κ := hwSub hβw
        have hAppβ : apply w' β = apply w β :=
          apply_eq_of_mem hw'Fn (ZFSet.mem_insert_of_mem _ (pair_apply_mem hwFn hβw))
        have hRestrβ : restrict w' β = restrict w β := by
          rw [← restrict_restrict_of_subset ((spec.κ_ord.mem hκ).isTransitive β hβκ), hRestr]
        rw [hAppβ, hRestrβ]; exact hwCoords β hβκ hβw
  have hWInSucc : w ∈ (csIterPoset N spec hκSucc).P :=
    csIterP_mono spec hκN (TransitiveModel.insert_mem hκN hκN)
      (fun z hz => ZFSet.mem_insert_of_mem κ hz) hw
  have hLe : (csIterPoset N spec hκSucc).Le w' w := by
    have hRefl := (csIterPoset N spec hκIn).le_refl w hw
    have hRefl' := (csIterPoset_le_iff spec hκIn).mp hRefl
    refine (csIterPoset_le_iff spec hκSucc).mpr ⟨hw'P, hWInSucc,
      fun β hβw => hDomW'.symm ▸ ZFSet.mem_insert_of_mem κ hβw, fun β _ hβw => ?_⟩
    have hβκ : β ∈ κ := hwSub hβw
    have hAppβ : apply w' β = apply w β :=
      apply_eq_of_mem hw'Fn (ZFSet.mem_insert_of_mem _ (pair_apply_mem hwFn hβw))
    have hRestrβ : restrict w' β = restrict w β := by
      rw [← restrict_restrict_of_subset ((spec.κ_ord.mem hκ).isTransitive β hβκ), hRestr]
    rw [hAppβ, hRestrβ]; exact hRefl'.2.2.2 β hβκ hβw
  exact ⟨hw'P, hRestr, hDomW'.symm ▸ ZFSet.mem_insert κ (dom w), hAppκ, hLe⟩

theorem csIter_succ_mem_insert {N : CTM.{u}} {κ' κ : ZFSet.{u}}
    (spec : CSIterSpec N κ') (hκ : κ ∈ κ') : insert κ κ ∈ insert κ' κ' := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (spec.κ_ord.mem hκ))
    spec.κ_ord with hlt | hEq | hgt
  · exact ZFSet.mem_insert_of_mem κ' hlt
  · exact ZFSet.mem_insert_iff.mpr (Or.inl hEq)
  · exact (ZFSet.mem_irrefl κ' (by
      rcases ZFSet.mem_insert_iff.mp hgt with rfl | hκ'κ
      · exact hκ
      · exact spec.κ_ord.isTransitive.mem_trans hκ'κ hκ)).elim

/-- Combined filter `G_{κ+1}` on `P_{κ+1}` induced by `G_κ` on `P_κ` and `H` on `Q_κ`. -/
def csIterSuccFilter {N : CTM.{u}} {κ' κ : ZFSet.{u}}
    (spec : CSIterSpec N κ') (hκ : κ ∈ κ') (G_κ H : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { p | p ∈ (csIterPoset N spec (csIter_succ_mem_insert spec hκ)).P ∧
    restrict p κ ∈ G_κ ∧ (κ ∈ dom p → val G_κ (apply p κ) ∈ H) }

private theorem csIter_extend_succ_tauDH_mem {N : CTM.{u}} {κ' κ D : ZFSet.{u}}
    (spec : CSIterSpec N κ') (hκ : κ ∈ κ') (hDN : D ∈ N.carrier) :
    let Pκ := csIterPoset N spec (ZFSet.mem_insert_of_mem κ' hκ)
    let P₁ := csIterPoset N spec (csIter_succ_mem_insert spec hκ)
    let Qdata := csIterStageQ N spec hκ
    ZFSet.sep (fun pr => ∃ τ ∈ Qdata.B, ∃ r ∈ Pκ.P, pr = ZFSet.pair τ r ∧
        ForcesMem Pκ r τ Qdata.qP ∧
        ∃ p ∈ D, p ∈ P₁.P ∧ Pκ.Le r (restrict p κ) ∧
          (κ ∈ dom p → ForcesMem Pκ r (opairName ∅ τ (apply p κ)) Qdata.qLe))
      (ZFSet.prod Qdata.B Pκ.P) ∈ N.carrier := by
  have : TransitiveModel N.carrier := N.model
  have hT := TransitiveModel.trans (M := N.carrier)
  have hNe := TransitiveModel.nonempty (M := N.carrier)
  have hκIn : κ ∈ insert κ' κ' := ZFSet.mem_insert_of_mem κ' hκ
  have hκN : κ ∈ N.carrier := csIter_mem_M spec hκIn
  have hκSucc := csIter_succ_mem_insert spec hκ
  have h0N : (∅ : ZFSet.{u}) ∈ N.carrier := TransitiveModel.empty_mem N.carrier
  let Pκ := csIterPoset N spec hκIn
  let P₁ := csIterPoset N spec hκSucc
  let Qdata := csIterStageQ N spec hκ
  have hFMP := definable3_forcesMem Pκ
  have hFMQ : Definable2 N.carrier (fun r τ => ForcesMem Pκ r τ Qdata.qP) :=
    ((hFMP.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec Qdata.Q_P_mem).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hFMLe : Definable2 N.carrier (fun r op => ForcesMem Pκ r op Qdata.qLe) :=
    ((hFMP.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec Qdata.Q_le_mem).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hOp0 := definable3_opairName (M := N.carrier) h0N
  have hRestrDef : Definable2 N.carrier (fun p s => s = restrict p κ) :=
    ⟨ZFFormula.isRestrictF 0 1 2, fun _ => κ, fun _ => hκN, fun ρ hρ => by
      have h0 : interleave ρ (fun _ => κ) 0 = ρ 0 := interleave_even ρ _ 0
      have h1 : interleave ρ (fun _ => κ) 1 = κ := interleave_odd ρ _ 0
      have h2 : interleave ρ (fun _ => κ) 2 = ρ 1 := interleave_even ρ _ 1
      rw [realize_isRestrictF (h0.symm ▸ hρ 0) (h1.symm ▸ hκN) (h2.symm ▸ hρ 1), h0, h1, h2]⟩
  have hCond : DefinablePred N.carrier (fun ρ =>
      ∃ p ∈ D, p ∈ P₁.P ∧
        (∃ s ∈ N.carrier, s = restrict p κ ∧ Pκ.Le (ρ 0) s) ∧
        ∀ v ∈ N.carrier, ZFSet.pair κ v ∈ p →
          ∃ op ∈ N.carrier, op = opairName ∅ (ρ 1) v ∧ ForcesMem Pκ (ρ 0) op Qdata.qLe) :=
    (DefinablePred.bex_const hT hDN
      ((Delta0Pred.mem_const P₁.P_mem 0).toDefinable.and
        ((DefinablePred.ex
          ((hRestrDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
            (Pκ.delta0_le 2 0).toDefinable)).and
          (DefinablePred.all
            ((((Delta0Pred.pair_mem hT hNe 1 0 2).reindex
                (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n)).spec hκN).toDefinable.imp
              (DefinablePred.ex
                ((hOp0.reindex (fun | 0 => 4 | 1 => 1 | 2 => 0 | n => n)).and
                  (hFMLe.reindex (fun | 0 => 3 | 1 => 0 | n => n))))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hP : Definable1 N.carrier (fun pr => ∃ τ ∈ Qdata.B, ∃ r ∈ Pκ.P, pr = ZFSet.pair τ r ∧
      ForcesMem Pκ r τ Qdata.qP ∧
      ∃ p ∈ D, p ∈ P₁.P ∧ Pκ.Le r (restrict p κ) ∧
        (κ ∈ dom p → ForcesMem Pκ r (opairName ∅ τ (apply p κ)) Qdata.qLe)) := by
    have hFull := DefinablePred.bex_const hT Qdata.B_mem
      (DefinablePred.bex_const hT Pκ.P_mem
        ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
          ((hFMQ.reindex (fun | 0 => 0 | 1 => 1 | n => n)).and hCond)))
    refine hFull.of_iff fun ρ _ => ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine exists_congr fun τ => and_congr_right fun hτB =>
      exists_congr fun r => and_congr_right fun _ => and_congr_right fun _ =>
      and_congr_right fun _ => exists_congr fun p => and_congr_right fun hpD =>
      and_congr_right fun hpP => ?_
    have hpN := hT hDN hpD
    have hpFn := ((mem_csIterP spec hκSucc).mp hpP).2.1
    refine and_congr
      ⟨fun ⟨_, _, hEq, hLe⟩ => hEq ▸ hLe,
       fun hLe => ⟨restrict p κ, restrict_mem hpN hκN, rfl, hLe⟩⟩ ?_
    constructor
    · intro hAll hκd
      obtain ⟨op, _, rfl, hFM⟩ := hAll (apply p κ) (apply_mem hpN hκN) (pair_apply_mem hpFn hκd)
      exact hFM
    · intro hImp v hvN hκv
      have hvEq : v = apply p κ := (apply_eq_of_mem hpFn hκv).symm
      exact ⟨opairName ∅ τ v, opairName_mem h0N (hT Qdata.B_mem hτB) hvN, rfl,
        hvEq.symm ▸ hImp (mem_dom.mpr ⟨v, hκv⟩)⟩
  exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem Qdata.B_mem Pκ.P_mem)

private theorem csIter_extend_succ_meets_dense {N : CTM.{u}} {κ' κ D : ZFSet.{u}}
    (spec : CSIterSpec N κ') (hκ : κ ∈ κ')
    {G_κ H : Set ZFSet.{u}}
    (hG_κ : IsGeneric (csIterPoset N spec (ZFSet.mem_insert_of_mem κ' hκ)) G_κ)
    (hH : IsGeneric ((csIterStageQ N spec hκ).eval hG_κ) H)
    (hDN : D ∈ N.carrier)
    (hDDense : (csIterPoset N spec (csIter_succ_mem_insert spec hκ)).IsDense D) :
    ∃ p ∈ csIterSuccFilter spec hκ G_κ H, p ∈ D := by
  have : TransitiveModel N.carrier := N.model
  have hκIn : κ ∈ insert κ' κ' := ZFSet.mem_insert_of_mem κ' hκ
  have hκN : κ ∈ N.carrier := csIter_mem_M spec hκIn
  have hκSucc := csIter_succ_mem_insert spec hκ
  let Pκ := csIterPoset N spec hκIn
  let P₁ := csIterPoset N spec hκSucc
  let Qdata := csIterStageQ N spec hκ
  let Q := Qdata.eval hG_κ
  let NGκ := (N.extend Pκ hG_κ).carrier
  have : TransitiveModel NGκ := (N.extend Pκ hG_κ).model
  have h0N : (∅ : ZFSet.{u}) ∈ N.carrier := TransitiveModel.empty_mem N.carrier
  have h0Gκ : (∅ : ZFSet.{u}) ∈ G_κ := hG_κ.one_mem
  have h0Pκ : (∅ : ZFSet.{u}) ∈ Pκ.P := Pκ.one_mem_P
  let τ_DH := ZFSet.sep (fun pr => ∃ τ ∈ Qdata.B, ∃ r ∈ Pκ.P, pr = ZFSet.pair τ r ∧
      ForcesMem Pκ r τ Qdata.qP ∧
      ∃ p ∈ D, p ∈ P₁.P ∧ Pκ.Le r (restrict p κ) ∧
        (κ ∈ dom p → ForcesMem Pκ r (opairName ∅ τ (apply p κ)) Qdata.qLe))
    (ZFSet.prod Qdata.B Pκ.P)
  have hτ_DH_N : τ_DH ∈ N.carrier := csIter_extend_succ_tauDH_mem spec hκ hDN
  have hτ_DH_Name : IsName Pκ.P τ_DH := by
    rw [isName_iff]; intro pr hpr
    obtain ⟨_, τ, hτB, r, hrP, rfl, _⟩ := ZFSet.mem_sep.mp hpr
    exact ⟨τ, r, rfl, hrP, Qdata.B_names τ hτB⟩
  have hDH_NGκ : val G_κ τ_DH ∈ NGκ := ⟨τ_DH, hτ_DH_N, hτ_DH_Name, rfl⟩
  have hDH_Dense : Q.IsDense (val G_κ τ_DH) := by
    intro q hqQ
    obtain ⟨σ, hσN, hσName, rfl⟩ := TransitiveModel.trans Q.P_mem hqQ
    obtain ⟨r₀, hr₀G, hr₀FM⟩ := (truth_mem hG_κ hσN Qdata.Q_P_mem hσName Qdata.Q_P_name).mp
      (Qdata.eval_P hG_κ ▸ hqQ)
    obtain ⟨τ, hτB, hτEq⟩ := Qdata.B_full r₀ (hG_κ.subset hr₀G) σ hσN hσName hr₀FM
    have hτN := TransitiveModel.trans Qdata.B_mem hτB
    have hValτ : val G_κ τ = val G_κ σ :=
      (truth_eq hG_κ hτN hσN (Qdata.B_names τ hτB) hσName).mpr ⟨r₀, hr₀G, hτEq⟩
    have hFMτ : ForcesMem Pκ r₀ τ Qdata.qP :=
      (forcesMem_iff_forall_generic N Pκ (hG_κ.subset hr₀G) hτN Qdata.Q_P_mem
        (Qdata.B_names τ hτB) Qdata.Q_P_name).mpr fun G' hG' hr₀G' => by
        rw [(truth_eq hG' hτN hσN (Qdata.B_names τ hτB) hσName).mpr ⟨r₀, hr₀G', hτEq⟩]
        exact (truth_mem hG' hσN Qdata.Q_P_mem hσName Qdata.Q_P_name).mpr ⟨r₀, hr₀G', hr₀FM⟩
    let E := ZFSet.sep (fun r =>
        (Pκ.Le r r₀ ∧ ∃ p ∈ D, p ∈ P₁.P ∧ Pκ.Le r (restrict p κ) ∧
          (κ ∈ dom p → ForcesMem Pκ r (opairName ∅ (apply p κ) τ) Qdata.qLe)) ∨
        ¬ Pκ.Compat r r₀) Pκ.P
    have hEN : E ∈ N.carrier := by
      have hT := TransitiveModel.trans (M := N.carrier)
      have hNe := TransitiveModel.nonempty (M := N.carrier)
      have hr₀N := hT Pκ.P_mem (hG_κ.subset hr₀G)
      have hFMLe : Definable2 N.carrier (fun r op => ForcesMem Pκ r op Qdata.qLe) :=
        (((definable3_forcesMem Pκ).reindex
          (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec Qdata.Q_le_mem).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
      have hOp0 := definable3_opairName (M := N.carrier) h0N
      have hRestrDef : Definable2 N.carrier (fun p s => s = restrict p κ) :=
        ⟨ZFFormula.isRestrictF 0 1 2, fun _ => κ, fun _ => hκN, fun ρ hρ => by
          have h0 : interleave ρ (fun _ => κ) 0 = ρ 0 := interleave_even ρ _ 0
          have h1 : interleave ρ (fun _ => κ) 1 = κ := interleave_odd ρ _ 0
          have h2 : interleave ρ (fun _ => κ) 2 = ρ 1 := interleave_even ρ _ 1
          rw [realize_isRestrictF (h0.symm ▸ hρ 0) (h1.symm ▸ hκN) (h2.symm ▸ hρ 1), h0, h1, h2]⟩
      have hIncomp : Definable1 N.carrier (fun r => ¬ Pκ.Compat r r₀) :=
        ((DefinablePred.bex_const hT Pκ.P_mem
          ((Pκ.delta0_le 0 1).toDefinable.and
            ((Pκ.delta0_le 1 0).spec hr₀N).toDefinable)).not).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, ForcingPoset.Compat]
      have hBranch : Definable1 N.carrier (fun r =>
          Pκ.Le r r₀ ∧ ∃ p ∈ D, p ∈ P₁.P ∧
            (∃ s ∈ N.carrier, s = restrict p κ ∧ Pκ.Le r s) ∧
            ∀ v ∈ N.carrier, ZFSet.pair κ v ∈ p →
              ∃ op ∈ N.carrier, op = opairName ∅ v τ ∧ ForcesMem Pκ r op Qdata.qLe) :=
        (((Pκ.delta0_le 1 0).spec hr₀N).toDefinable.and
          (DefinablePred.bex_const hT hDN
            ((Delta0Pred.mem_const P₁.P_mem 0).toDefinable.and
              ((DefinablePred.ex
                ((hRestrDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                  (Pκ.delta0_le 2 0).toDefinable)).and
                (DefinablePred.all
                  ((((Delta0Pred.pair_mem hT hNe 1 0 2).reindex
                      (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n)).spec hκN).toDefinable.imp
                    (DefinablePred.ex
                      ((((hOp0.reindex (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n)).spec
                          hτN).reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                        (hFMLe.reindex (fun | 0 => 3 | 1 => 0 | n => n)))))))))).of_iff
          fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
      refine TransitiveModel.sep_mem_of_definable
        ((hBranch.or hIncomp).of_iff fun ρ _ => ?_) Pκ.P_mem
      refine or_congr (and_congr_right fun _ =>
        exists_congr fun p => and_congr_right fun hpD => and_congr_right fun hpP => ?_) Iff.rfl
      have hpN := hT hDN hpD
      have hpFn := ((mem_csIterP spec hκSucc).mp hpP).2.1
      refine and_congr
        ⟨fun ⟨_, _, hEq, hLe⟩ => hEq ▸ hLe,
         fun hLe => ⟨restrict p κ, restrict_mem hpN hκN, rfl, hLe⟩⟩ ?_
      constructor
      · intro hAll hκd
        obtain ⟨op, _, rfl, hFM⟩ := hAll (apply p κ) (apply_mem hpN hκN) (pair_apply_mem hpFn hκd)
        exact hFM
      · intro hImp v hvN hκv
        have hvEq : v = apply p κ := (apply_eq_of_mem hpFn hκv).symm
        exact ⟨opairName ∅ v τ, opairName_mem h0N hvN hτN, rfl,
          hvEq.symm ▸ hImp (mem_dom.mpr ⟨v, hκv⟩)⟩
    have hEDense : Pκ.IsDense E := fun r hrP => by
      by_cases hC : Pκ.Compat r r₀
      · obtain ⟨w, hwP, hwr, hwr₀⟩ := hC
        obtain ⟨hw'P, hRestr, hκDom, hAppκ, _⟩ :=
          csIterInsertCoord_props spec hκ hwP hτB (ForcesMem.mono hFMτ hwr₀)
        obtain ⟨p, hpD, hpw'⟩ := hDDense _ hw'P
        have hpP : p ∈ P₁.P := hpw'.mem_left
        have hrpLe : Pκ.Le (restrict p κ) w := hRestr ▸ csIter_le_restrict spec hκIn hκSucc hpw'
        have hκp : κ ∈ dom p := ((csIterPoset_le_iff spec hκSucc).mp hpw').2.2.1 hκDom
        have hRestr : restrict p κ ∈ Pκ.P := hrpLe.mem_left
        have hFMp : ForcesMem Pκ (restrict p κ) (opairName ∅ (apply p κ) τ) Qdata.qLe := by
          have h := ((csIterPoset_le_iff spec hκSucc).mp hpw').2.2.2 κ (ZFSet.mem_insert κ κ) hκDom
          rwa [hAppκ] at h
        exact ⟨restrict p κ, ZFSet.mem_sep.mpr ⟨hRestr,
          Or.inl ⟨hrpLe.trans hwr₀, p, hpD, hpP, Pκ.le_refl _ hRestr, fun _ => hFMp⟩⟩,
          hrpLe.trans hwr⟩
      · exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inr hC⟩, Pκ.le_refl r hrP⟩
    obtain ⟨r, hrG, hrE⟩ := hG_κ.meets_dense E hEN hEDense
    rcases (ZFSet.mem_sep.mp hrE).2 with ⟨hrr₀, p, hpD, hpP, hrpLe, hFMS⟩ | hInc
    · by_cases hκp : κ ∈ dom p
      · have hτpB := ((mem_csIterP spec hκSucc).mp hpP).2.2.2.2 κ (ZFSet.mem_insert κ κ) hκp |>.1
        have hτpFM := ((mem_csIterP spec hκSucc).mp hpP).2.2.2.2 κ (ZFSet.mem_insert κ κ) hκp |>.2
        have hτpN := TransitiveModel.trans Qdata.B_mem hτpB
        have hReflFM : ForcesMem Pκ r (opairName ∅ (apply p κ) (apply p κ)) Qdata.qLe :=
          (forcesMem_iff_forall_generic N Pκ (hG_κ.subset hrG) (opairName_mem h0N hτpN hτpN)
            Qdata.Q_le_mem (isName_opairName h0Pκ (Qdata.B_names _ hτpB) (Qdata.B_names _ hτpB))
            Qdata.Q_le_name).mpr fun G' hG' hrG' => by
            have h0G' : (∅ : ZFSet.{u}) ∈ G' := hG'.one_mem
            rw [val_opairName h0G', ← Qdata.eval_le hG']
            refine (Qdata.eval hG').le_refl _ ?_
            rw [Qdata.eval_P hG']
            exact (truth_mem hG' hτpN Qdata.Q_P_mem (Qdata.B_names _ hτpB) Qdata.Q_P_name).mpr
              ⟨r, hrG', ForcesMem.mono hτpFM hrpLe⟩
        have hInDH : val G_κ (apply p κ) ∈ val G_κ τ_DH := mem_val.mpr
          ⟨apply p κ, r, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hτpB, hG_κ.subset hrG⟩,
            apply p κ, hτpB, r, hG_κ.subset hrG, rfl, ForcesMem.mono hτpFM hrpLe,
            p, hpD, hpP, hrpLe, fun _ => hReflFM⟩, hrG, rfl⟩
        have hLeQ : Q.Le (val G_κ (apply p κ)) (val G_κ σ) := by
          rw [← hValτ, ForcingPoset.Le, Qdata.eval_le hG_κ, ← val_opairName h0Gκ]
          exact (truth_mem hG_κ (opairName_mem h0N hτpN hτN) Qdata.Q_le_mem
            (isName_opairName h0Pκ (Qdata.B_names _ hτpB) (Qdata.B_names τ hτB))
            Qdata.Q_le_name).mpr ⟨r, hrG, hFMS hκp⟩
        exact ⟨val G_κ (apply p κ), hInDH, hLeQ⟩
      · have hInDH : val G_κ τ ∈ val G_κ τ_DH := mem_val.mpr
          ⟨τ, r, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hτB, hG_κ.subset hrG⟩,
            τ, hτB, r, hG_κ.subset hrG, rfl, ForcesMem.mono hFMτ hrr₀,
            p, hpD, hpP, hrpLe, fun h => (hκp h).elim⟩, hrG, rfl⟩
        exact ⟨val G_κ σ, hValτ ▸ hInDH, Q.le_refl _ hqQ⟩
    · obtain ⟨w, hwG, hwr, hwr₀⟩ := hG_κ.directed hrG hr₀G
      exact (hInc ⟨w, hG_κ.subset hwG, hwr, hwr₀⟩).elim
  obtain ⟨q', hq'H, hq'DH⟩ := hH.meets_dense (val G_κ τ_DH) hDH_NGκ hDH_Dense
  obtain ⟨τ', r, hτ'r, hrG, rfl⟩ := mem_val.mp hq'DH
  obtain ⟨_, τ'', hτ'B, r', _, hEq, _, p, hpD, hpP, hrpLe, hFMS⟩ := ZFSet.mem_sep.mp hτ'r
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  refine ⟨p, ⟨hpP, hG_κ.upward hrG (csIterP_restrict_mem spec (spec.κ_ord.mem hκ) hκN
      (TransitiveModel.insert_mem hκN hκN) hpP) hrpLe, fun hκp => ?_⟩, hpD⟩
  have hτpB := ((mem_csIterP spec hκSucc).mp hpP).2.2.2.2 κ (ZFSet.mem_insert κ κ) hκp |>.1
  have hτpFM := ((mem_csIterP spec hκSucc).mp hpP).2.2.2.2 κ (ZFSet.mem_insert κ κ) hκp |>.2
  have hValP : val G_κ (apply p κ) ∈ Q.P := by
    rw [Qdata.eval_P hG_κ]
    exact (truth_mem hG_κ (TransitiveModel.trans Qdata.B_mem hτpB) Qdata.Q_P_mem
      (Qdata.B_names _ hτpB) Qdata.Q_P_name).mpr ⟨r, hrG, ForcesMem.mono hτpFM hrpLe⟩
  have hLeQ : Q.Le (val G_κ τ') (val G_κ (apply p κ)) := by
    rw [ForcingPoset.Le, Qdata.eval_le hG_κ, ← val_opairName h0Gκ]
    exact (truth_mem hG_κ (opairName_mem h0N (TransitiveModel.trans Qdata.B_mem hτ'B)
        (TransitiveModel.trans Qdata.B_mem hτpB)) Qdata.Q_le_mem
      (isName_opairName h0Pκ (Qdata.B_names τ' hτ'B) (Qdata.B_names _ hτpB))
      Qdata.Q_le_name).mpr ⟨r, hrG, hFMS hκp⟩
  exact hH.upward hq'H hValP hLeQ

/-- **One-Step Generic Extension in a CS Iteration (`csIter_extend_succ_generic`)**:
given `G_κ` generic for `P_κ` over `N` and `H` generic for `(csIterStageQ N spec hκ).eval hG_κ`
over `N[G_κ]`, the combined filter `G_{κ+1}` is `N`-generic for `P_{κ+1}`, extends `G_κ`, and
realizes every `q ∈ H`! -/
theorem csIter_extend_succ_generic {N : CTM.{u}} {κ' κ : ZFSet.{u}}
    (spec : CSIterSpec N κ') (hκ : κ ∈ κ')
    {G_κ H : Set ZFSet.{u}}
    (hG_κ : IsGeneric (csIterPoset N spec (ZFSet.mem_insert_of_mem κ' hκ)) G_κ)
    (hH : IsGeneric ((csIterStageQ N spec hκ).eval hG_κ) H) :
    IsGeneric (csIterPoset N spec (csIter_succ_mem_insert spec hκ))
      (csIterSuccFilter spec hκ G_κ H) ∧
    (∀ p ∈ G_κ, p ∈ csIterSuccFilter spec hκ G_κ H) ∧
    (∀ q ∈ H, ∃ p ∈ csIterSuccFilter spec hκ G_κ H,
      κ ∈ dom p ∧ val G_κ (apply p κ) = q) := by
  have : TransitiveModel N.carrier := N.model
  have hκIn : κ ∈ insert κ' κ' := ZFSet.mem_insert_of_mem κ' hκ
  have hκN : κ ∈ N.carrier := csIter_mem_M spec hκIn
  have hκSucc := csIter_succ_mem_insert spec hκ
  let Pκ := csIterPoset N spec hκIn
  let P₁ := csIterPoset N spec hκSucc
  let Qdata := csIterStageQ N spec hκ
  let Q := Qdata.eval hG_κ
  let NGκ := (N.extend Pκ hG_κ).carrier
  have : TransitiveModel NGκ := (N.extend Pκ hG_κ).model
  let G₁ : Set ZFSet.{u} := csIterSuccFilter spec hκ G_κ H
  have h0N : (∅ : ZFSet.{u}) ∈ N.carrier := TransitiveModel.empty_mem N.carrier
  have h0Gκ : (∅ : ZFSet.{u}) ∈ G_κ := hG_κ.one_mem
  have h0Pκ : (∅ : ZFSet.{u}) ∈ Pκ.P := Pκ.one_mem_P
  have hGκSubG₁ : ∀ p ∈ G_κ, p ∈ G₁ := fun p hpG => by
    have hpP := hG_κ.subset hpG
    have hpS := (mem_csIterP spec hκIn).mp hpP
    have hRestrEq : restrict p κ = p := by
      ext pr; rw [mem_restrict]
      exact ⟨fun ⟨h, _⟩ => h, fun h => let ⟨a, y, hE⟩ := hpS.2.1.1 pr h
        ⟨h, a, hpS.2.2.1 (mem_dom.mpr ⟨y, hE ▸ h⟩), y, hE⟩⟩
    have hκNot : κ ∉ dom p := fun h => ZFSet.mem_irrefl κ (hpS.2.2.1 h)
    exact ⟨csIterP_mono spec hκN (TransitiveModel.insert_mem hκN hκN)
        (fun z hz => ZFSet.mem_insert_of_mem κ hz) hpP, hRestrEq.symm ▸ hpG,
      fun h => (hκNot h).elim⟩
  have hRealizeH : ∀ q ∈ H, ∃ p ∈ G₁, κ ∈ dom p ∧ val G_κ (apply p κ) = q := fun q hqH => by
    have hqQ : q ∈ val G_κ Qdata.qP := Qdata.eval_P hG_κ ▸ hH.subset hqH
    obtain ⟨σ, hσN, hσName, rfl⟩ := TransitiveModel.trans Q.P_mem (hH.subset hqH)
    obtain ⟨r, hrG, hrFM⟩ := (truth_mem hG_κ hσN Qdata.Q_P_mem hσName Qdata.Q_P_name).mp hqQ
    obtain ⟨τ, hτB, hrEq⟩ := Qdata.B_full r (hG_κ.subset hrG) σ hσN hσName hrFM
    have hτN : τ ∈ N.carrier := TransitiveModel.trans Qdata.B_mem hτB
    have hValEq : val G_κ τ = val G_κ σ :=
      (truth_eq hG_κ hτN hσN (Qdata.B_names τ hτB) hσName).mpr ⟨r, hrG, hrEq⟩
    have hFMτ : ForcesMem Pκ r τ Qdata.qP :=
      (forcesMem_iff_forall_generic N Pκ (hG_κ.subset hrG) hτN Qdata.Q_P_mem
        (Qdata.B_names τ hτB) Qdata.Q_P_name).mpr fun G' hG' hrG' => by
        rw [(truth_eq hG' hτN hσN (Qdata.B_names τ hτB) hσName).mpr ⟨r, hrG', hrEq⟩]
        exact (truth_mem hG' hσN Qdata.Q_P_mem hσName Qdata.Q_P_name).mpr ⟨r, hrG', hrFM⟩
    obtain ⟨hw'P, hRestr, hκDom, hAppκ, _⟩ :=
      csIterInsertCoord_props spec hκ (hG_κ.subset hrG) hτB hFMτ
    exact ⟨insert (ZFSet.pair κ τ) r,
      ⟨hw'P, hRestr.symm ▸ hrG, fun _ => hAppκ.symm ▸ hValEq.symm ▸ hqH⟩, hκDom,
      (congrArg (val G_κ) hAppκ).trans hValEq⟩
  refine ⟨⟨⟨fun _ hp => hp.1, hGκSubG₁ ∅ hG_κ.one_mem, ?_, ?_⟩,
    fun D hDN hDDense => csIter_extend_succ_meets_dense spec hκ hG_κ hH hDN hDDense⟩,
    hGκSubG₁, hRealizeH⟩
  · intro p' p hp'G hpP hLe
    refine ⟨hpP, hG_κ.upward hp'G.2.1 (csIterP_restrict_mem spec (spec.κ_ord.mem hκ) hκN
        (TransitiveModel.insert_mem hκN hκN) hpP) (csIter_le_restrict spec hκIn hκSucc hLe),
      fun hκDom => ?_⟩
    obtain ⟨_, _, hDomSub, hAllβ⟩ := (csIterPoset_le_iff spec hκSucc).mp hLe
    have hκDom' : κ ∈ dom p' := hDomSub hκDom
    have hFM := hAllβ κ (ZFSet.mem_insert κ κ) hκDom
    have hp'S := (mem_csIterP spec hκSucc).mp hp'G.1
    have hpS := (mem_csIterP spec hκSucc).mp hpP
    have hτ'B := (hp'S.2.2.2.2 κ (ZFSet.mem_insert κ κ) hκDom').1
    have hτB := (hpS.2.2.2.2 κ (ZFSet.mem_insert κ κ) hκDom).1
    have hOpMem : val G_κ (opairName ∅ (apply p' κ) (apply p κ)) ∈ val G_κ Qdata.qLe :=
      (truth_mem hG_κ (opairName_mem h0N (TransitiveModel.trans Qdata.B_mem hτ'B)
          (TransitiveModel.trans Qdata.B_mem hτB)) Qdata.Q_le_mem
        (isName_opairName h0Pκ (Qdata.B_names _ hτ'B) (Qdata.B_names _ hτB))
        Qdata.Q_le_name).mpr ⟨restrict p' κ, hp'G.2.1, hFM⟩
    rw [val_opairName h0Gκ, ← Qdata.eval_le hG_κ] at hOpMem
    have hValP : val G_κ (apply p κ) ∈ Q.P := by
      rw [Qdata.eval_P hG_κ]
      exact (truth_mem hG_κ (TransitiveModel.trans Qdata.B_mem hτB) Qdata.Q_P_mem
        (Qdata.B_names _ hτB) Qdata.Q_P_name).mpr ⟨restrict p κ,
          hG_κ.upward hp'G.2.1 (csIterP_restrict_mem spec (spec.κ_ord.mem hκ) hκN
            (TransitiveModel.insert_mem hκN hκN) hpP) (csIter_le_restrict spec hκIn hκSucc hLe),
          (hpS.2.2.2.2 κ (ZFSet.mem_insert κ κ) hκDom).2⟩
    exact hH.upward (hp'G.2.2 hκDom') hValP hOpMem
  · intro p₁ p₂ hp₁ hp₂
    obtain ⟨r₀, hr₀G, hr₀1, hr₀2⟩ := hG_κ.directed hp₁.2.1 hp₂.2.1
    have hq₁ : ∃ q₁ ∈ H, κ ∈ dom p₁ → Q.Le q₁ (val G_κ (apply p₁ κ)) := by
      by_cases h1 : κ ∈ dom p₁
      · exact ⟨val G_κ (apply p₁ κ), hp₁.2.2 h1, fun _ => Q.le_refl _ (hH.subset (hp₁.2.2 h1))⟩
      · exact ⟨Q.one, hH.one_mem, fun h => (h1 h).elim⟩
    have hq₂ : ∃ q₂ ∈ H, κ ∈ dom p₂ → Q.Le q₂ (val G_κ (apply p₂ κ)) := by
      by_cases h2 : κ ∈ dom p₂
      · exact ⟨val G_κ (apply p₂ κ), hp₂.2.2 h2, fun _ => Q.le_refl _ (hH.subset (hp₂.2.2 h2))⟩
      · exact ⟨Q.one, hH.one_mem, fun h => (h2 h).elim⟩
    obtain ⟨q₁, hq₁H, hq₁Le⟩ := hq₁
    obtain ⟨q₂, hq₂H, hq₂Le⟩ := hq₂
    obtain ⟨q, hqH, hqq₁, hqq₂⟩ := hH.directed hq₁H hq₂H
    obtain ⟨σ, hσN, hσName, rfl⟩ := TransitiveModel.trans Q.P_mem (hH.subset hqH)
    obtain ⟨r₁, hr₁G, hr₁FM⟩ := (truth_mem hG_κ hσN Qdata.Q_P_mem hσName Qdata.Q_P_name).mp
      (Qdata.eval_P hG_κ ▸ hH.subset hqH)
    obtain ⟨r₂, hr₂G, hr₂0, hr₂1⟩ := hG_κ.directed hr₀G hr₁G
    have hr₃ : ∃ r₃ ∈ G_κ, Pκ.Le r₃ r₂ ∧
        (κ ∈ dom p₁ → ForcesMem Pκ r₃ (opairName ∅ σ (apply p₁ κ)) Qdata.qLe) := by
      by_cases h1 : κ ∈ dom p₁
      · have hτ₁B :=
          (((mem_csIterP spec hκSucc).mp hp₁.1).2.2.2.2 κ (ZFSet.mem_insert κ κ) h1).1
        have hLe1 : val G_κ (opairName ∅ σ (apply p₁ κ)) ∈ val G_κ Qdata.qLe := by
          rw [val_opairName h0Gκ, ← Qdata.eval_le hG_κ]
          exact Q.le_trans hqq₁ (hq₁Le h1)
        obtain ⟨ra, hraG, hraFM⟩ := (truth_mem hG_κ
          (opairName_mem h0N hσN (TransitiveModel.trans Qdata.B_mem hτ₁B)) Qdata.Q_le_mem
          (isName_opairName h0Pκ hσName (Qdata.B_names _ hτ₁B)) Qdata.Q_le_name).mp hLe1
        obtain ⟨r₃, hr₃G, hr₃2, hr₃a⟩ := hG_κ.directed hr₂G hraG
        exact ⟨r₃, hr₃G, hr₃2, fun _ => ForcesMem.mono hraFM hr₃a⟩
      · exact ⟨r₂, hr₂G, Pκ.le_refl r₂ (hG_κ.subset hr₂G), fun h => (h1 h).elim⟩
    obtain ⟨r₃, hr₃G, hr₃2, hr₃Le1⟩ := hr₃
    have hr₄ : ∃ r₄ ∈ G_κ, Pκ.Le r₄ r₃ ∧
        (κ ∈ dom p₂ → ForcesMem Pκ r₄ (opairName ∅ σ (apply p₂ κ)) Qdata.qLe) := by
      by_cases h2 : κ ∈ dom p₂
      · have hτ₂B := ((mem_csIterP spec hκSucc).mp hp₂.1).2.2.2.2 κ (ZFSet.mem_insert κ κ) h2 |>.1
        have hLe2 : val G_κ (opairName ∅ σ (apply p₂ κ)) ∈ val G_κ Qdata.qLe := by
          rw [val_opairName h0Gκ, ← Qdata.eval_le hG_κ]
          exact Q.le_trans hqq₂ (hq₂Le h2)
        obtain ⟨rb, hrbG, hrbFM⟩ := (truth_mem hG_κ
          (opairName_mem h0N hσN (TransitiveModel.trans Qdata.B_mem hτ₂B)) Qdata.Q_le_mem
          (isName_opairName h0Pκ hσName (Qdata.B_names _ hτ₂B)) Qdata.Q_le_name).mp hLe2
        obtain ⟨r₄, hr₄G, hr₄3, hr₄b⟩ := hG_κ.directed hr₃G hrbG
        exact ⟨r₄, hr₄G, hr₄3, fun _ => ForcesMem.mono hrbFM hr₄b⟩
      · exact ⟨r₃, hr₃G, Pκ.le_refl r₃ (hG_κ.subset hr₃G), fun h => (h2 h).elim⟩
    obtain ⟨r₄, hr₄G, hr₄3, hr₄Le2⟩ := hr₄
    have hr₄1 : Pκ.Le r₄ r₁ := (hr₄3.trans hr₃2).trans hr₂1
    have hr₄0 : Pκ.Le r₄ r₀ := (hr₄3.trans hr₃2).trans hr₂0
    obtain ⟨τ, hτB, hτEq⟩ := Qdata.B_full r₄ (hG_κ.subset hr₄G) σ hσN hσName
      (ForcesMem.mono hr₁FM hr₄1)
    have hτN := TransitiveModel.trans Qdata.B_mem hτB
    have hValτ : val G_κ τ = val G_κ σ :=
      (truth_eq hG_κ hτN hσN (Qdata.B_names τ hτB) hσName).mpr ⟨r₄, hr₄G, hτEq⟩
    have hFMτ : ForcesMem Pκ r₄ τ Qdata.qP :=
      (forcesMem_iff_forall_generic N Pκ (hG_κ.subset hr₄G) hτN Qdata.Q_P_mem
        (Qdata.B_names τ hτB) Qdata.Q_P_name).mpr fun G' hG' hr₄G' => by
        rw [(truth_eq hG' hτN hσN (Qdata.B_names τ hτB) hσName).mpr ⟨r₄, hr₄G', hτEq⟩]
        exact (truth_mem hG' hσN Qdata.Q_P_mem hσName Qdata.Q_P_name).mpr
          ⟨r₄, hr₄G', ForcesMem.mono hr₁FM hr₄1⟩
    obtain ⟨hw'P, hRestr, hκDom, hAppκ, _⟩ :=
      csIterInsertCoord_props spec hκ (hG_κ.subset hr₄G) hτB hFMτ
    let w' := insert (ZFSet.pair κ τ) r₄
    have hw'G₁ : w' ∈ G₁ := ⟨hw'P, hRestr.symm ▸ hr₄G, fun _ => hAppκ.symm ▸ hValτ.symm ▸ hqH⟩
    have hW'LeP : ∀ p, p ∈ P₁.P → Pκ.Le r₄ (restrict p κ) →
        (κ ∈ dom p → ForcesMem Pκ r₄ (opairName ∅ σ (apply p κ)) Qdata.qLe) → P₁.Le w' p := by
      intro p hpP hr₄p hFMS
      have hRestrLe := (csIterPoset_le_iff spec hκIn).mp hr₄p
      have hpS := (mem_csIterP spec hκSucc).mp hpP
      have hDomSub : dom p ⊆ dom w' := fun β hβ => by
        rcases ZFSet.mem_insert_iff.mp (hpS.2.2.1 hβ) with hEq | hβκ
        · exact hEq.symm ▸ hκDom
        · have hβr : β ∈ dom r₄ := hRestrLe.2.2.1 (mem_dom.mpr ⟨apply p β,
            mem_restrict.mpr ⟨pair_apply_mem hpS.2.1 hβ, β, hβκ, apply p β, rfl⟩⟩)
          obtain ⟨v, hβv⟩ := mem_dom.mp hβr
          exact mem_dom.mpr ⟨v, ZFSet.mem_insert_of_mem _ hβv⟩
      refine (csIterPoset_le_iff spec hκSucc).mpr ⟨hw'P, hpP, hDomSub, fun β hβS hβp => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hβS with hEq | hβκ
      · subst β; rw [hAppκ, hRestr]
        have hτpB := (hpS.2.2.2.2 κ (ZFSet.mem_insert κ κ) hβp).1
        have hτpN := TransitiveModel.trans Qdata.B_mem hτpB
        refine (forcesMem_iff_forall_generic N Pκ (hG_κ.subset hr₄G)
          (opairName_mem h0N hτN hτpN) Qdata.Q_le_mem
          (isName_opairName h0Pκ (Qdata.B_names τ hτB) (Qdata.B_names _ hτpB))
          Qdata.Q_le_name).mpr fun G' hG' hr₄G' => ?_
        have h0G' : (∅ : ZFSet.{u}) ∈ G' := hG'.one_mem
        rw [val_opairName h0G',
          (truth_eq hG' hτN hσN (Qdata.B_names τ hτB) hσName).mpr ⟨r₄, hr₄G', hτEq⟩,
          ← val_opairName h0G']
        exact (truth_mem hG' (opairName_mem h0N hσN hτpN) Qdata.Q_le_mem
          (isName_opairName h0Pκ hσName (Qdata.B_names _ hτpB))
          Qdata.Q_le_name).mpr ⟨r₄, hr₄G', hFMS hβp⟩
      · have hβr : β ∈ dom (restrict p κ) := mem_dom.mpr ⟨apply p β,
          mem_restrict.mpr ⟨pair_apply_mem hpS.2.1 hβp, β, hβκ, apply p β, rfl⟩⟩
        have hAppR : apply (restrict p κ) β = apply p β := apply_eq_of_mem
          ((mem_csIterP spec hκIn).mp hRestrLe.2.1).2.1
          (mem_restrict.mpr ⟨pair_apply_mem hpS.2.1 hβp, β, hβκ, apply p β, rfl⟩)
        have hAppW' : apply w' β = apply r₄ β :=
          apply_eq_of_mem ((mem_csIterP spec hκSucc).mp hw'P).2.1
            (ZFSet.mem_insert_of_mem _ (pair_apply_mem ((mem_csIterP spec hκIn).mp
              (hG_κ.subset hr₄G)).2.1 (hRestrLe.2.2.1 hβr)))
        have hRestrW' : restrict w' β = restrict r₄ β := by
          rw [← restrict_restrict_of_subset ((spec.κ_ord.mem hκ).isTransitive β hβκ), hRestr]
        rw [hAppW', hRestrW', ← hAppR]
        exact hRestrLe.2.2.2 β hβκ hβr
    exact ⟨w', hw'G₁,
      hW'LeP p₁ hp₁.1 (hr₄0.trans hr₀1) (fun h1 => ForcesMem.mono (hr₃Le1 h1) hr₄3),
      hW'LeP p₂ hp₂.1 (hr₄0.trans hr₀2) hr₄Le2⟩

/-- **Tail Generic Extension in a CS Iteration (`csIter_extend_tail_generic`)**:
any `N`-generic filter `G_β` for `P_β` (`β ∈ insert κ' κ'`) extends to an `N`-generic filter `G*`
for the full iteration `P_{κ'}` with `G_β ⊆ G*`! -/
theorem csIter_extend_tail_generic {N : CTM.{u}} {κ' β : ZFSet.{u}}
    (spec : CSIterSpec N κ') (hβ : β ∈ insert κ' κ')
    {G_β : Set ZFSet.{u}} (hG_β : IsGeneric (csIterPoset N spec hβ) G_β) :
    ∃ G_full : Set ZFSet.{u},
      IsGeneric (csIterPoset N spec (ZFSet.mem_insert κ' κ')) G_full ∧
      (∀ p ∈ G_β, p ∈ G_full) ∧
      (∀ p ∈ (csIterPoset N spec hβ).P, p ∈ G_full → p ∈ G_β) := by
  have : TransitiveModel N.carrier := N.model
  have hT := TransitiveModel.trans (M := N.carrier)
  have hNe := TransitiveModel.nonempty (M := N.carrier)
  let Pβ := csIterPoset N spec hβ
  let Pfull := csIterPoset N spec (ZFSet.mem_insert κ' κ')
  have hβM : β ∈ N.carrier := csIter_mem_M spec hβ
  have hβSub : β ⊆ κ' := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | hβκ'
    · exact fun _ h => h
    · exact spec.κ_ord.isTransitive β hβκ'
  -- Key step: given `r ∈ Pfull.P` with `restrict r β ∈ G_β` and dense `D ∈ N.carrier`,
  -- find `s ∈ D` with `s ≤ r` and `restrict s β ∈ G_β`!
  have hStep : ∀ r, r ∈ Pfull.P → restrict r β ∈ G_β → ∀ D ∈ N.carrier, Pfull.IsDense D →
      ∃ s ∈ D, s ∈ Pfull.P ∧ Pfull.Le s r ∧ restrict s β ∈ G_β := by
    intro r hrP hrG D hDN hDDense
    have hrN := hT Pfull.P_mem hrP
    have hrβN := restrict_mem hrN hβM
    let E := ZFSet.sep (fun q =>
        (∃ s ∈ D, s ∈ Pfull.P ∧ Pfull.Le s r ∧ q = restrict s β) ∨
        ¬ Pβ.Compat q (restrict r β)) Pβ.P
    have hEN : E ∈ N.carrier := by
      have hRestrDef : Definable2 N.carrier (fun s q => q = restrict s β) :=
        ⟨ZFFormula.isRestrictF 0 1 2, fun _ => β, fun _ => hβM, fun ρ hρ => by
          have h0 : interleave ρ (fun _ => β) 0 = ρ 0 := interleave_even ρ _ 0
          have h1 : interleave ρ (fun _ => β) 1 = β := interleave_odd ρ _ 0
          have h2 : interleave ρ (fun _ => β) 2 = ρ 1 := interleave_even ρ _ 1
          rw [realize_isRestrictF (h0.symm ▸ hρ 0) (h1.symm ▸ hβM) (h2.symm ▸ hρ 1), h0, h1, h2]⟩
      have hB1 : Definable1 N.carrier (fun q =>
          ∃ s ∈ D, s ∈ Pfull.P ∧ Pfull.Le s r ∧ q = restrict s β) :=
        (DefinablePred.bex_const hT hDN
          ((Delta0Pred.mem_const Pfull.P_mem 0).toDefinable.and
            (((Pfull.delta0_le 1 0).spec hrN).toDefinable.and
              (hRestrDef.reindex (fun | 0 => 0 | 1 => 1 | n => n))))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
      have hB2 : Definable1 N.carrier (fun q => ¬ Pβ.Compat q (restrict r β)) :=
        ((DefinablePred.bex_const hT Pβ.P_mem
          ((Pβ.delta0_le 0 1).toDefinable.and
            ((Pβ.delta0_le 1 0).spec hrβN).toDefinable)).not).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, ForcingPoset.Compat]
      exact TransitiveModel.sep_mem_of_definable ((hB1.or hB2).of_iff fun _ _ => Iff.rfl) Pβ.P_mem
    have hEDense : Pβ.IsDense E := fun q hqP => by
      by_cases hC : Pβ.Compat q (restrict r β)
      · obtain ⟨w, hwP, hwq, hwr⟩ := hC
        obtain ⟨hcP, hcRestr, hcr, _⟩ :=
          csIterConcat_props spec hβ (ZFSet.mem_insert κ' κ') hβSub hwP hrP hwr
        obtain ⟨s, hsD, hsc⟩ := hDDense _ hcP
        have hsP : s ∈ Pfull.P := hsc.mem_left
        have hsβLe : Pβ.Le (restrict s β) w :=
          hcRestr ▸ csIter_le_restrict spec hβ (ZFSet.mem_insert κ' κ') hsc
        exact ⟨restrict s β, ZFSet.mem_sep.mpr ⟨hsβLe.mem_left,
          Or.inl ⟨s, hsD, hsP, hsc.trans hcr, rfl⟩⟩, hsβLe.trans hwq⟩
      · exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inr hC⟩, Pβ.le_refl q hqP⟩
    obtain ⟨q, hqG, hqE⟩ := hG_β.meets_dense E hEN hEDense
    rcases (ZFSet.mem_sep.mp hqE).2 with ⟨s, hsD, hsP, hsr, rfl⟩ | hInc
    · exact ⟨s, hsD, hsP, hsr, hqG⟩
    · obtain ⟨w, hwG, hwq, hwr⟩ := hG_β.directed hqG hrG
      exact (hInc ⟨w, hG_β.subset hwG, hwq, hwr⟩).elim
  -- Enumerate all sets in `N.carrier` using `N.countable` and build a descending chain!
  have : Nonempty N.carrier := ⟨⟨∅, TransitiveModel.empty_mem N.carrier⟩⟩
  have : Countable N.carrier := N.countable.to_subtype
  obtain ⟨enum, henum⟩ := exists_surjective_nat N.carrier
  let step : ℕ → ZFSet.{u} → ZFSet.{u} := fun n r =>
    open Classical in
    if h : r ∈ Pfull.P ∧ restrict r β ∈ G_β ∧ Pfull.IsDense (enum n).val then
      Classical.choose (hStep r h.1 h.2.1 (enum n).val (enum n).property h.2.2)
    else r
  let seq : ℕ → ZFSet.{u} := Nat.rec ∅ step
  have hRestr0 : restrict (∅ : ZFSet.{u}) β = ∅ := by
    ext pr; rw [mem_restrict]; simp
  have hSeqInv : ∀ n, seq n ∈ Pfull.P ∧ restrict (seq n) β ∈ G_β := by
    intro n; induction n with
    | zero => exact ⟨Pfull.one_mem_P, hRestr0.symm ▸ hG_β.one_mem⟩
    | succ n ih =>
      change step n (seq n) ∈ Pfull.P ∧ restrict (step n (seq n)) β ∈ G_β
      dsimp only [step]
      split_ifs with h
      · have hs := Classical.choose_spec
          (hStep (seq n) h.1 h.2.1 (enum n).val (enum n).property h.2.2)
        exact ⟨hs.2.1, hs.2.2.2⟩
      · exact ih
  have hSeqLe : ∀ n, Pfull.Le (seq (n + 1)) (seq n) := fun n => by
    change Pfull.Le (step n (seq n)) (seq n)
    dsimp only [step]
    split_ifs with h
    · exact (Classical.choose_spec
        (hStep (seq n) h.1 h.2.1 (enum n).val (enum n).property h.2.2)).2.2.1
    · exact Pfull.le_refl _ (hSeqInv n).1
  have hSeqMono : ∀ m n, m ≤ n → Pfull.Le (seq n) (seq m) := by
    intro m n hmn; induction hmn with
    | refl => exact Pfull.le_refl _ (hSeqInv m).1
    | @step k _ ih => exact (hSeqLe k).trans ih
  let G_full : Set ZFSet.{u} := { p | p ∈ Pfull.P ∧ ∃ n, Pfull.Le (seq n) p }
  have hGFull : IsGeneric Pfull G_full := by
    refine ⟨⟨fun _ h => h.1, ⟨Pfull.one_mem_P, 0, Pfull.le_refl _ Pfull.one_mem_P⟩,
      fun p' p ⟨_, n, hn⟩ hpP hle => ⟨hpP, n, hn.trans hle⟩,
      fun p₁ p₂ ⟨_, n₁, h1⟩ ⟨_, n₂, h2⟩ => ⟨seq (max n₁ n₂),
        ⟨(hSeqInv _).1, max n₁ n₂, Pfull.le_refl _ (hSeqInv _).1⟩,
        (hSeqMono n₁ _ (le_max_left _ _)).trans h1,
        (hSeqMono n₂ _ (le_max_right _ _)).trans h2⟩⟩, fun D hDN hDDense => ?_⟩
    obtain ⟨n, hn⟩ := henum ⟨D, hDN⟩
    have hD_eq : (enum n).val = D := congrArg Subtype.val hn
    have hHit : seq (n + 1) ∈ D := by
      change step n (seq n) ∈ D
      dsimp only [step]
      have hC : seq n ∈ Pfull.P ∧ restrict (seq n) β ∈ G_β ∧ Pfull.IsDense (enum n).val :=
        ⟨(hSeqInv n).1, (hSeqInv n).2, hD_eq.symm ▸ hDDense⟩
      simp only [hC]
      exact hD_eq ▸ (Classical.choose_spec
        (hStep (seq n) hC.1 hC.2.1 (enum n).val (enum n).property hC.2.2)).1
    exact ⟨seq (n + 1), ⟨(hSeqInv (n + 1)).1, n + 1, Pfull.le_refl _ (hSeqInv (n + 1)).1⟩, hHit⟩
  refine ⟨G_full, hGFull, fun p hpG => ?_, fun p hpPβ ⟨_, n, hnp⟩ => ?_⟩
  · have hpPβ : p ∈ Pβ.P := hG_β.subset hpG
    have hpFull : p ∈ Pfull.P := csIterP_mono spec hβM spec.κ_mem hβSub hpPβ
    have hpN := hT Pβ.P_mem hpPβ
    let Dp := ZFSet.sep (fun s => Pfull.Le s p ∨ ¬ Pfull.Compat s p) Pfull.P
    have hDpN : Dp ∈ N.carrier := by
      have h1 : Definable1 N.carrier (fun s => Pfull.Le s p) :=
        ((Pfull.delta0_le 1 0).spec hpN).toDefinable.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ]
      have h2 : Definable1 N.carrier (fun s => ¬ Pfull.Compat s p) :=
        ((DefinablePred.bex_const hT Pfull.P_mem
          ((Pfull.delta0_le 0 1).toDefinable.and
            ((Pfull.delta0_le 1 0).spec hpN).toDefinable)).not).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, ForcingPoset.Compat]
      exact TransitiveModel.sep_mem_of_definable ((h1.or h2).of_iff fun _ _ => Iff.rfl) Pfull.P_mem
    have hDpDense : Pfull.IsDense Dp := fun s hsP => by
      by_cases hC : Pfull.Compat s p
      · obtain ⟨w, hwP, hws, hwp⟩ := hC
        exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, Or.inl hwp⟩, hws⟩
      · exact ⟨s, ZFSet.mem_sep.mpr ⟨hsP, Or.inr hC⟩, Pfull.le_refl s hsP⟩
    obtain ⟨s, ⟨_, n, hns⟩, hsDp⟩ := hGFull.meets_dense Dp hDpN hDpDense
    rcases (ZFSet.mem_sep.mp hsDp).2 with hsp | hInc
    · exact ⟨hpFull, n, hns.trans hsp⟩
    · exfalso; apply hInc
      obtain ⟨w, hwG, hwr, hwp⟩ := hG_β.directed (hSeqInv n).2 hpG
      obtain ⟨hcP, _, hcn, hcw⟩ := csIterConcat_props spec hβ (ZFSet.mem_insert κ' κ') hβSub
        (hG_β.subset hwG) (hSeqInv n).1 hwr
      have hwpFull : Pfull.Le w p := by
        obtain ⟨hwPβ, _, hDomSub, hAllγ⟩ := (csIterPoset_le_iff spec hβ).mp hwp
        exact (csIterPoset_le_iff spec (ZFSet.mem_insert κ' κ')).mpr
          ⟨csIterP_mono spec hβM spec.κ_mem hβSub hwPβ, hpFull, hDomSub,
           fun γ _ hγd => hAllγ γ (((mem_csIterP spec hβ).mp hpPβ).2.2.1 hγd) hγd⟩
      exact ⟨csIterConcat w β (seq n), hcP, hcn.trans hns, hcw.trans hwpFull⟩
  · have hRestrLe : Pβ.Le (restrict (seq n) β) (restrict p β) :=
      csIter_le_restrict spec hβ (ZFSet.mem_insert κ' κ') hnp
    have hpS := (mem_csIterP spec hβ).mp hpPβ
    have hRestrP : restrict p β = p := by
      ext pr; rw [mem_restrict]
      exact ⟨fun ⟨h, _⟩ => h, fun h => let ⟨a, y, hE⟩ := hpS.2.1.1 pr h
        ⟨h, a, hpS.2.2.1 (mem_dom.mpr ⟨y, hE ▸ h⟩), y, hE⟩⟩
    exact hG_β.upward (hSeqInv n).2 hpPβ (hRestrP ▸ hRestrLe)

/-! ### Part 4D: Generic Lifting and Baumgartner's Reflection Lemma -/

/-- Inside the ultrapower `N_U`, the function `jLam : λ → j_U '' λ` sending `α ↦ j_U α` belongs
to `N_U.carrier`! (Constructed in 20 lines via `ordCollapse_graph_mem` on `ultCollapse ⟦id⟧`.) -/
theorem exists_jLamFun_mem_ultrapower (M : CTM.{u}) {κ lam U : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ)
    (hlamM : lam ∈ M.carrier) (hlamOrd : ZFSet.IsOrdinal lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U) :
    ∃ jLam ∈ (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier,
      IsFunction jLam ∧ dom jLam = lam ∧
      ∀ α ∈ lam, apply jLam α = ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU α := by
  have : TransitiveModel M.carrier := M.model
  let N_U := ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU
  have : TransitiveModel N_U.carrier := N_U.model
  let j_U := ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU
  let S := ultCollapse hSC.1 hSC.2.1 hlamM hU
    (Quotient.mk (ultSetoid M.carrier hSC.1 hlamM hU) (idUltFun hSC.1 hlamM))
  have hSN : S ∈ N_U.carrier := ⟨Quotient.mk _ (idUltFun hSC.1 hlamM), rfl⟩
  have hSOrd : ∀ w ∈ S, ZFSet.IsOrdinal w := fun w hw => by
    obtain ⟨α, hα, rfl⟩ := (mem_ultCollapse_idUltFun hSC.1 hSC.2.1 hlamM hU).mp hw
    exact ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU (TransitiveModel.trans hlamM hα)
      (hlamOrd.mem hα)
  have hColEq : ∀ α ∈ lam, ordCollapse S (j_U α) = α := by
    intro α; induction α using ZFSet.inductionOn with
    | h α ih =>
      intro hα
      ext z; rw [mem_ordCollapse]
      constructor
      · rintro ⟨w, hwLt, hwS, rfl⟩
        obtain ⟨β, hβ, rfl⟩ := (mem_ultCollapse_idUltFun hSC.1 hSC.2.1 hlamM hU).mp hwS
        have hβα : β ∈ α := (ultrapowerEmb_mem_iff hSC.1 hSC.2.1 hlamM hU
          (TransitiveModel.trans hlamM hβ) (TransitiveModel.trans hlamM hα)).mp hwLt
        rw [ih β hβα hβ]; exact hβα
      · intro hzα
        have hzLam : z ∈ lam := hlamOrd.isTransitive.mem_trans hzα hα
        exact ⟨j_U z, (ultrapowerEmb_mem_iff hSC.1 hSC.2.1 hlamM hU
            (TransitiveModel.trans hlamM hzLam) (TransitiveModel.trans hlamM hα)).mpr hzα,
          (mem_ultCollapse_idUltFun hSC.1 hSC.2.1 hlamM hU).mpr ⟨z, hzLam, rfl⟩, ih z hzα hzLam⟩
  have hOTEq : ordType S = lam := by
    ext α; rw [mem_ordType]
    constructor
    · rintro ⟨w, hwS, rfl⟩
      obtain ⟨β, hβ, rfl⟩ := (mem_ultCollapse_idUltFun hSC.1 hSC.2.1 hlamM hU).mp hwS
      rwa [hColEq β hβ]
    · intro hα
      exact ⟨j_U α, (mem_ultCollapse_idUltFun hSC.1 hSC.2.1 hlamM hU).mpr ⟨α, hα, rfl⟩,
        hColEq α hα⟩
  obtain ⟨_, f, hfN, hfBij, hfApp⟩ := ordCollapse_graph_mem (M := N_U.carrier) hSN hSOrd
  rw [hOTEq] at hfBij
  have hlamN : lam ∈ N_U.carrier := ord_mem_ultrapowerCarrier hSC.1 hSC.2.1 hlamM hU hlamM hlamOrd
  let jLam := ZFSet.sep (fun pr => ∃ α ∈ lam, ∃ w ∈ S, pr = ZFSet.pair α w ∧ ZFSet.pair w α ∈ f)
    (ZFSet.prod lam S)
  have hjLamN : jLam ∈ N_U.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ w ∈ ρ 2, ρ 0 = ZFSet.pair α w ∧ ZFSet.pair w α ∈ ρ 3) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 1 0 2).and (PureDelta0.pair_mem 0 1 5)))
    have hD := hRaw.toDefinable1 (M := N_U.carrier) [lam, S, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hlamN hSN)
  have hjLamMem : ∀ α w, ZFSet.pair α w ∈ jLam ↔ α ∈ lam ∧ w = j_U α := fun α w => by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨hα, hwS⟩, α', _, w', _, hEq, hw'α'⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨β, hβ, rfl⟩ := (mem_ultCollapse_idUltFun hSC.1 hSC.2.1 hlamM hU).mp hwS
      have hαEq : α = β := ((apply_eq_of_mem (isFunction_of_isFunc hfBij.1.1) hw'α').symm.trans
        (hfApp _ hwS)).trans (hColEq β hβ)
      exact ⟨hα, hαEq.symm ▸ rfl⟩
    · rintro ⟨hα, rfl⟩
      have hwS : j_U α ∈ S := (mem_ultCollapse_idUltFun hSC.1 hSC.2.1 hlamM hU).mpr ⟨α, hα, rfl⟩
      have hMemF : ZFSet.pair (j_U α) α ∈ f := by
        have h1 := pair_apply_mem (isFunction_of_isFunc hfBij.1.1)
          ((dom_eq_of_isFunc hfBij.1.1).symm ▸ hwS)
        rwa [hfApp _ hwS, hColEq α hα] at h1
      exact ⟨⟨hα, hwS⟩, α, hα, j_U α, hwS, rfl, hMemF⟩
  have hjFn : IsFunction jLam :=
    ⟨fun pr hpr => let ⟨α, _, w, _, hE⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr); ⟨α, w, hE⟩,
     fun α w₁ w₂ h1 h2 => ((hjLamMem α w₁).mp h1).2.trans ((hjLamMem α w₂).mp h2).2.symm⟩
  have hjDom : dom jLam = lam := by
    ext α; rw [mem_dom]
    exact ⟨fun ⟨w, hw⟩ => ((hjLamMem α w).mp hw).1,
      fun hα => ⟨j_U α, (hjLamMem α (j_U α)).mpr ⟨hα, rfl⟩⟩⟩
  exact ⟨jLam, hjLamN, hjFn, hjDom,
    fun α hα => apply_eq_of_mem hjFn ((hjLamMem α (j_U α)).mpr ⟨hα, rfl⟩)⟩

/-- Helper: check names of elements of `V_κ^M` stay in `V_κ^M` (for supercompact `κ`). -/
private theorem check_mem_vStageIn_of_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hSC : IsSupercompactIn M κ) :
    ∀ x ∈ vStageIn M κ, check (∅ : ZFSet.{u}) x ∈ vStageIn M κ := by
  have hκM := hSC.1; have hWκ := hSC.2.1; have hκReg := hSC.2.2.1; have hκCard := hκReg.1
  have hκOrd := hκCard.1
  have h0V : (∅ : ZFSet.{u}) ∈ vStageIn M κ := empty_mem_vStageIn hκM hWκ hκOrd
  have hSmallV : ∀ α ∈ κ, ∃ γ ∈ κ, HasInjectionIn M (vStageIn M α) γ :=
    fun α hα => exists_lt_hasInjectionIn_vStageIn_of_isSupercompactIn hSC hα
  intro x; induction x using ZFSet.inductionOn with
  | h x ih =>
    intro hxV
    obtain ⟨hxM, hxRk⟩ := (mem_vStageIn_iff hκM hκOrd).mp hxV
    have hCkM : check (∅ : ZFSet.{u}) x ∈ M := check_mem (TransitiveModel.empty_mem M) hxM
    have hSubV : check (∅ : ZFSet.{u}) x ⊆ vStageIn M κ := fun pr hpr => by
      obtain ⟨y, hyx, rfl⟩ := mem_check.mp hpr
      have hyV : y ∈ vStageIn M κ := vStageIn_trans hκM hκOrd hxV hyx
      exact pair_mem_vStageIn hκM hWκ hκCard (ih y hyx hyV) h0V
    have hxRkMem : x.rank.toZFSet ∈ κ := by
      rw [← hκOrd.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨x.rank, hxRk, rfl⟩
    obtain ⟨γ, hγκ, hVInj⟩ := hSmallV x.rank.toZFSet hxRkMem
    have hxSubV : x ⊆ vStageIn M x.rank.toZFSet := fun y hyx =>
      (mem_vStageIn_iff (TransitiveModel.trans hκM hxRkMem) (hκOrd.mem hxRkMem)).mpr
        ⟨TransitiveModel.trans hxM hyx,
          by rw [Ordinal.rank_toZFSet]; exact ZFSet.rank_lt_of_mem hyx⟩
    have hxInjγ : HasInjectionIn M x γ :=
      hasInjectionIn_trans hxM (vStageIn_mem (TransitiveModel.trans hκM hxRkMem))
        (TransitiveModel.trans hκM hγκ) (hasInjectionIn_of_subset hxM hxSubV) hVInj
    have hCkInjX : HasInjectionIn M (check (∅ : ZFSet.{u}) x) x := by
      have hCkDef := definable2_check (M := M) (TransitiveModel.empty_mem M)
      let proj := ZFSet.sep (fun pr => ∃ y ∈ x, ∃ z ∈ check (∅ : ZFSet.{u}) x,
          z = ZFSet.pair (check ∅ y) ∅ ∧ pr = ZFSet.pair z y) (ZFSet.prod (check ∅ x) x)
      have hProjM : proj ∈ M := by
        have hP : Definable1 M (fun pr => ∃ y ∈ x, ∃ z ∈ check (∅ : ZFSet.{u}) x,
            (∃ c ∈ M, c = check ∅ y ∧ z = ZFSet.pair c ∅) ∧ pr = ZFSet.pair z y) :=
          (DefinablePred.bex_const (TransitiveModel.trans (M := M)) hxM
            (DefinablePred.bex_const (TransitiveModel.trans (M := M)) hCkM
              ((DefinablePred.ex
                ((hCkDef.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
                  ((Delta0Pred.isPair (TransitiveModel.trans (M := M))
                    (TransitiveModel.nonempty (M := M)) 1 0 2).spec
                    (TransitiveModel.empty_mem M)).toDefinable)).and
                (Delta0Pred.isPair (TransitiveModel.trans (M := M))
                  (TransitiveModel.nonempty (M := M)) 0 1 2).toDefinable))).of_iff fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
        refine TransitiveModel.sep_mem_of_definable (hP.of_iff fun pr _ => ?_)
          (TransitiveModel.prod_mem hCkM hxM)
        exact exists_congr fun y => and_congr_right fun hy =>
          exists_congr fun z => and_congr_right fun _ => and_congr_left fun _ =>
            ⟨fun ⟨_, _, rfl, hE⟩ => hE, fun hE =>
              ⟨check ∅ y, check_mem (TransitiveModel.empty_mem M) (TransitiveModel.trans hxM hy),
               rfl, hE⟩⟩
      refine ⟨proj, hProjM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun z₁ _ z₂ _ y _ h1 h2 => ?_⟩
      · obtain ⟨y, hyx, hEq⟩ := mem_check.mp hz
        refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hyx⟩, y, hyx, z, hz, hEq, rfl⟩,
          fun y' hy' => ?_⟩
        obtain ⟨_, y'', _, z', _, hEq', hPr⟩ := ZFSet.mem_sep.mp hy'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hPr
        exact check_inj_pfa (ZFSet.pair_inj.mp (hEq'.symm.trans hEq)).1
      · obtain ⟨_, _, _, _, _, hE1, hP1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, _, _, _, _, hE2, hP2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP2
        exact hE1.trans hE2.symm
    exact mem_vStageIn_of_subset_and_small hκM hWκ hκReg hCkM hSubV
      ⟨γ, hγκ, hasInjectionIn_trans hCkM hxM (TransitiveModel.trans hκM hγκ) hCkInjX hxInjγ⟩

/-- **Generic Lifting Lemma (`ultrapower_generic_lift`)**:
given `j_U : M ≺ N_U` with `j_U (P_κ) = P_{κ'}^{N_U}`, `∀ p ∈ P_κ, j_U p = p`, and `G*` generic
for `P_{κ'}^{N_U}` over `N_U` extending `G_κ`, the embedding `j_U` lifts to an elementary embedding
`j_U⁺ : M[G_κ] ≺ N_U[G*]` satisfying `j_U⁺ (val G_κ τ) = val G* (j_U τ)` and fixing `V_κ^M`! -/
theorem ultrapower_generic_lift (M : CTM.{u}) {κ f lam U : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfM : f ∈ M.carrier)
    (hfFunc : ZFSet.IsFunc κ (vStageIn M.carrier κ) f)
    (hlamM : lam ∈ M.carrier) (hlamOrd : ZFSet.IsOrdinal lam) (hκLam : κ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    {G_κ G_full : Set ZFSet.{u}}
    (hG_κ : IsGeneric (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM) G_κ)
    (hG_full : IsGeneric
      (pfaIterPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) G_full)
    (hExt : ∀ p ∈ G_κ, p ∈ G_full) :
    ∃ liftEmb : ZFSet.{u} → ZFSet.{u},
      (∀ τ ∈ M.carrier, IsName (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM).P τ →
        liftEmb (val G_κ τ) =
          val G_full (ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU τ)) ∧
      (∀ x ∈ (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM) hG_κ).carrier,
        liftEmb x ∈ ((ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).extend
          (pfaIterPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
            (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
            (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
            (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) hG_full).carrier) ∧
      (∀ φ ρ, (∀ i, ρ i ∈ (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM) hG_κ).carrier) →
        (Realize (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM) hG_κ).carrier φ ρ ↔
          Realize ((ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).extend
            (pfaIterPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
              (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
              (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
              (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) hG_full).carrier
            φ (liftEmb ∘ ρ))) ∧
      (∀ x ∈ vStageIn M.carrier κ, liftEmb x = x) := by
  have : TransitiveModel M.carrier := M.model
  let N_U := ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU
  have : TransitiveModel N_U.carrier := N_U.model
  have : TransitiveModel (ultrapowerCarrier M.carrier hSC.1 hSC.2.1 hlamM hU) := N_U.model
  let j_U := ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU
  let Pκ := pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM
  let Pκ' := pfaIterPoset N_U (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
    (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
    (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)
  obtain ⟨_, hjP, hjLe, _, _, hjFixP⟩ :=
    pfaIter_ultrapower_eq M hSC hfM hfFunc hlamM hlamOrd hκLam hU
  have hjName : ∀ τ ∈ M.carrier, IsName Pκ.P τ → IsName Pκ'.P (j_U τ) := fun τ hτM hτN => by
    have hR := (ultrapowerEmb_elementary hSC.1 hSC.2.1 hlamM hU (ZFFormula.isNameF 0 1)
      (envCons Pκ.P (envCons τ (fun _ => ∅))) (fun i => by
        rcases i with _ | _ | i
        · exact Pκ.P_mem
        · exact hτM
        · exact TransitiveModel.empty_mem M.carrier)).mp
      ((realize_isNameF Pκ.P_mem hτM).mpr hτN)
    have hP' : (j_U ∘ envCons Pκ.P (envCons τ (fun _ => ∅))) 0 = Pκ'.P := hjP
    have hτ' : (j_U ∘ envCons Pκ.P (envCons τ (fun _ => ∅))) 1 = j_U τ := rfl
    have hR' := (realize_isNameF (hP'.symm ▸ Pκ'.P_mem)
      (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hτM)).mp hR
    rwa [hP', hτ'] at hR'
  have hElemNames : ∀ φ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u},
      (∀ i, ρ i ∈ M.carrier) → (∀ i, IsName Pκ.P (ρ i)) →
      (Realize (M.extend Pκ hG_κ).carrier φ (val G_κ ∘ ρ) →
        Realize (N_U.extend Pκ' hG_full).carrier φ (val G_full ∘ (j_U ∘ ρ))) := by
    intro φ ρ hρM hρN hReal
    obtain ⟨p, hpG, hpF⟩ := (truth_lemma hG_κ φ hρM hρN).mp hReal
    have hpP : p ∈ Pκ.P := hG_κ.subset hpG
    have hpM : p ∈ M.carrier := TransitiveModel.trans Pκ.P_mem hpP
    have hRFM : Realize M.carrier (ZFFormula.forcesF φ)
        (envCons Pκ.P (envCons Pκ.le (envCons p ρ))) :=
      (realize_forcesF Pκ φ hρM).mpr hpF
    have hRFN := (ultrapowerEmb_elementary hSC.1 hSC.2.1 hlamM hU (ZFFormula.forcesF φ)
      (envCons Pκ.P (envCons Pκ.le (envCons p ρ))) (fun i => by
        rcases i with _ | _ | _ | i
        · exact Pκ.P_mem
        · exact Pκ.le_mem
        · exact hpM
        · exact hρM i)).mp hRFM
    have hEnvEq : (j_U ∘ envCons Pκ.P (envCons Pκ.le (envCons p ρ))) =
        envCons Pκ'.P (envCons Pκ'.le (envCons p (j_U ∘ ρ))) := by
      funext i; rcases i with _ | _ | _ | i
      · exact hjP
      · exact hjLe
      · exact hjFixP p hpP
      · rfl
    rw [hEnvEq] at hRFN
    have hpF' : Forces Pκ' φ p (j_U ∘ ρ) :=
      (realize_forcesF Pκ' φ (fun i => ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU
        (hρM i))).mp hRFN
    exact (truth_lemma hG_full φ (fun i => ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU (hρM i))
      (fun i => hjName (ρ i) (hρM i) (hρN i))).mpr ⟨p, hExt p hpG, hpF'⟩
  have hElemNamesIff : ∀ φ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u},
      (∀ i, ρ i ∈ M.carrier) → (∀ i, IsName Pκ.P (ρ i)) →
      (Realize (M.extend Pκ hG_κ).carrier φ (val G_κ ∘ ρ) ↔
        Realize (N_U.extend Pκ' hG_full).carrier φ (val G_full ∘ (j_U ∘ ρ))) := fun φ ρ hρM hρN =>
    ⟨hElemNames φ ρ hρM hρN, fun h => by
      by_contra hNot; exact hElemNames (.not φ) ρ hρM hρN hNot h⟩
  have hWellDef : ∀ τ₁ ∈ M.carrier, IsName Pκ.P τ₁ → ∀ τ₂ ∈ M.carrier, IsName Pκ.P τ₂ →
      val G_κ τ₁ = val G_κ τ₂ → val G_full (j_U τ₁) = val G_full (j_U τ₂) :=
    fun τ₁ h1M h1N τ₂ h2M h2N hEq =>
      hElemNames (.eq 0 1) (envCons τ₁ (envCons τ₂ (fun _ => ∅)))
        (fun | 0 => h1M | 1 => h2M | _ + 2 => TransitiveModel.empty_mem M.carrier)
        (fun | 0 => h1N | 1 => h2N | _ + 2 => isName_empty Pκ.P) hEq
  let liftEmb : ZFSet.{u} → ZFSet.{u} := fun x =>
    open Classical in
    if h : x ∈ (M.extend Pκ hG_κ).carrier then val G_full (j_U (Classical.choose h)) else ∅
  have hLiftVal : ∀ τ ∈ M.carrier, IsName Pκ.P τ → liftEmb (val G_κ τ) = val G_full (j_U τ) := by
    intro τ hτM hτN
    have hMem : val G_κ τ ∈ (M.extend Pκ hG_κ).carrier := ⟨τ, hτM, hτN, rfl⟩
    dsimp only [liftEmb]; simp only [hMem]
    have hSp := Classical.choose_spec hMem
    exact hWellDef _ hSp.1 hSp.2.1 τ hτM hτN hSp.2.2
  have hLiftMem : ∀ x ∈ (M.extend Pκ hG_κ).carrier,
      liftEmb x ∈ (N_U.extend Pκ' hG_full).carrier := by
    rintro _ ⟨τ, hτM, hτN, rfl⟩
    rw [hLiftVal τ hτM hτN]
    exact ⟨j_U τ, ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hτM, hjName τ hτM hτN, rfl⟩
  have hLiftElem : ∀ φ ρ, (∀ i, ρ i ∈ (M.extend Pκ hG_κ).carrier) →
      (Realize (M.extend Pκ hG_κ).carrier φ ρ ↔
        Realize (N_U.extend Pκ' hG_full).carrier φ (liftEmb ∘ ρ)) := fun φ ρ hρ => by
    let σ : ℕ → ZFSet.{u} := fun i => Classical.choose (hρ i)
    have hσM : ∀ i, σ i ∈ M.carrier := fun i => (Classical.choose_spec (hρ i)).1
    have hσN : ∀ i, IsName Pκ.P (σ i) := fun i => (Classical.choose_spec (hρ i)).2.1
    have hσVal : val G_κ ∘ σ = ρ := funext fun i => (Classical.choose_spec (hρ i)).2.2
    have hLiftEq : liftEmb ∘ ρ = val G_full ∘ (j_U ∘ σ) :=
      funext fun i => by
        rw [Function.comp_apply, ← (Classical.choose_spec (hρ i)).2.2]
        exact hLiftVal _ (hσM i) (hσN i)
    rw [hLiftEq, ← hσVal]
    exact hElemNamesIff φ σ hσM hσN
  have hLiftFix : ∀ x ∈ vStageIn M.carrier κ, liftEmb x = x := fun x hxV => by
    have hSmallV : ∀ α ∈ κ, ∃ γ ∈ κ, HasInjectionIn M.carrier (vStageIn M.carrier α) γ :=
      fun α hα => exists_lt_hasInjectionIn_vStageIn_of_isSupercompactIn hSC hα
    have hCkV : check (∅ : ZFSet.{u}) x ∈ vStageIn M.carrier κ :=
      check_mem_vStageIn_of_mem hSC x hxV
    have hCkM : check (∅ : ZFSet.{u}) x ∈ M.carrier :=
      ((mem_vStageIn_iff hSC.1 hSC.2.2.1.1.1).mp hCkV).1
    have h0Gκ : (∅ : ZFSet.{u}) ∈ G_κ := hG_κ.one_mem
    have h0GF : (∅ : ZFSet.{u}) ∈ G_full := hG_full.one_mem
    have h1 := hLiftVal (check (∅ : ZFSet.{u}) x) hCkM (isName_check Pκ.one_mem_P x)
    rw [val_check h0Gκ] at h1
    change liftEmb x = val G_full (ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU (check ∅ x)) at h1
    rw [j_U_eq_self_of_mem_vStageIn hSC.1 hSC.2.1 hSC.2.2.1.1.1 hSmallV hlamM hU hCkV,
      val_check h0GF] at h1
    exact h1
  exact ⟨liftEmb, hLiftVal, hLiftMem, hLiftElem, hLiftFix⟩

/-- Helper: given a surjection `e : λ ↠ dom QP'` in `M`, builds `je : λ → ran (j_U e)` inside
`N_U` satisfying `apply je α = j_U (apply e α)` for all `α ∈ λ`. -/
private theorem exists_je_map_mem_ultrapower (M : CTM.{u}) {κ lam U QP' : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ)
    (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam) (hκLam : κ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    (hQP'H : QP' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hDomNe : (dom QP').Nonempty) :
    ∃ e ∈ M.carrier, ∃ je ∈ (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier,
      e ∈ (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier ∧
      IsSurjection lam (dom QP') e ∧
      IsFunction je ∧
      ∀ α σ, ZFSet.pair α σ ∈ je ↔
        α ∈ lam ∧ σ = ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU (apply e α) := by
  have : TransitiveModel M.carrier := M.model
  let N_U := ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU
  have : TransitiveModel N_U.carrier := N_U.model
  have : TransitiveModel (ultrapowerCarrier M.carrier hSC.1 hSC.2.1 hlamM hU) := N_U.model
  let j_U := ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU
  have hθM := cardSuccIn_mem (M := M.carrier) hlamM
  have hWlam : ZFSet.omega.{u} ⊆ lam := fun z hz =>
    hκLam (hSC.2.2.1.1.1.isTransitive.mem_trans hz hSC.2.1)
  obtain ⟨hθReg, hWθ⟩ := isRegularCardinalIn_cardSuccIn hlamM hlamCard hWlam
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hQP'M : QP' ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hQP'H).1
  have hDomM : dom QP' ∈ M.carrier := dom_mem hQP'M
  have hDomH : dom QP' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) := by
    have hDomSub : dom QP' ⊆ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) := fun σ hσ => by
      obtain ⟨p, hσp⟩ := mem_dom.mp hσ
      have hPrH := hHTrans _ hQP'H hσp
      exact hHTrans _ (hHTrans _ hPrH (ZFSet.mem_insert {σ} { {σ, p} }))
        (ZFSet.mem_singleton.mpr rfl)
    have hDomSubTc : dom QP' ⊆ tc QP' := fun σ hσ => by
      obtain ⟨p, hσp⟩ := mem_dom.mp hσ
      exact isTransitive_tc _ _ (isTransitive_tc _ _ (subset_tc _ hσp)
        (ZFSet.mem_insert {σ} { {σ, p} })) (ZFSet.mem_singleton.mpr rfl)
    obtain ⟨_, ν, hνθ, hTcInj⟩ := (mem_heredCardLtIn hθM hθReg.1).mp hQP'H
    exact mem_heredCardLtIn_of_subset hθM hθReg hWθ hDomM hDomSub
      ⟨ν, hνθ, hasInjectionIn_trans hDomM (tc_mem hQP'M) (TransitiveModel.trans hθM hνθ)
        (hasInjectionIn_of_subset hDomM hDomSubTc) hTcInj⟩
  have hDomInjLam : HasInjectionIn M.carrier (dom QP') lam := by
    obtain ⟨μ, hμθ, hInj⟩ := exists_mem_hasInjectionIn_of_mem_heredCardLtIn hθM hθReg.1 hDomH
    exact hasInjectionIn_trans hDomM (TransitiveModel.trans hθM hμθ) hlamM hInj
      (hasInjectionIn_of_mem_cardSuccIn hlamM hμθ)
  obtain ⟨σ₀, hσ₀⟩ := hDomNe
  obtain ⟨e, heM, heFunc, heSurj⟩ := hasSurjectionIn_of_hasInjectionIn hDomM hlamM hσ₀ hDomInjLam
  have hlamH : lam ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    ordinal_mem_heredCardLtIn hθM hθReg.1 (mem_cardSuccIn_of_isOrdinal hlamM hlamCard.1)
  have heH : e ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 heM
      (prod_mem_heredCardLtIn hθM hθReg hWθ hlamH hDomH) heFunc.1
  have heN : e ∈ N_U.carrier :=
    heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU e heH
  have hjeN : j_U e ∈ N_U.carrier := ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU heM
  have hjeFn : IsFunction (j_U e) := by
    have hR := (ultrapowerEmb_elementary hSC.1 hSC.2.1 hlamM hU (ZFFormula.isFunctionF 0)
      (envCons e (fun _ => ∅)) (fun | 0 => heM | _ + 1 => TransitiveModel.empty_mem M.carrier)).mp
      ((realize_isFunctionF heM).mpr (isFunction_of_isFunc heFunc))
    exact (realize_isFunctionF hjeN).mp hR
  obtain ⟨jLam, hjLamN, hjLamFn, hjLamDom, hjLamApp⟩ :=
    exists_jLamFun_mem_ultrapower M hSC hlamM hlamCard.1 hU
  have hlamN : lam ∈ N_U.carrier :=
    ord_mem_ultrapowerCarrier hSC.1 hSC.2.1 hlamM hU hlamM hlamCard.1
  let je := ZFSet.sep (fun pr => ∃ α ∈ lam, ∃ σ ∈ ran (j_U e),
      pr = ZFSet.pair α σ ∧ ∃ w ∈ ran jLam, ZFSet.pair α w ∈ jLam ∧ ZFSet.pair w σ ∈ j_U e)
    (ZFSet.prod lam (ran (j_U e)))
  have hjeMapN : je ∈ N_U.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ σ ∈ ρ 2, ρ 0 = ZFSet.pair α σ ∧
          ∃ w ∈ ρ 3, ZFSet.pair α w ∈ ρ 4 ∧ ZFSet.pair w σ ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 0 1 8)))))
    have hD := hRaw.toDefinable1 (M := N_U.carrier) [lam, ran (j_U e), ran jLam, jLam, j_U e]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hlamN
        · exact ran_mem hjeN
        · exact ran_mem hjLamN
        · exact hjLamN
        · exact hjeN)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hlamN (ran_mem hjeN))
  have hjPair : ∀ a b, a ∈ M.carrier → b ∈ M.carrier →
      j_U (ZFSet.pair a b) = ZFSet.pair (j_U a) (j_U b) := fun a b haM hbM => by
    have hR := (ultrapowerEmb_elementary hSC.1 hSC.2.1 hlamM hU (ZFFormula.isPair 0 1 2)
      (envCons a (envCons b (envCons (ZFSet.pair a b) (fun _ => ∅))))
      (fun | 0 => haM | 1 => hbM | 2 => TransitiveModel.pair_mem haM hbM
           | _ + 3 => TransitiveModel.empty_mem M.carrier)).mp
      ((realize_isPair (TransitiveModel.trans (M := M.carrier))
        (TransitiveModel.pair_mem haM hbM)).mpr rfl)
    exact (realize_isPair (TransitiveModel.trans (M := N_U.carrier))
      (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU (TransitiveModel.pair_mem haM hbM))).mp hR
  have hjeMapMem : ∀ α σ, ZFSet.pair α σ ∈ je ↔ α ∈ lam ∧ σ = j_U (apply e α) := fun α σ => by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨hα, _⟩, α', _, σ', _, hEq, w, _, hαw, hwσ⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hwEq : w = j_U α := (apply_eq_of_mem hjLamFn hαw).symm.trans (hjLamApp α hα)
      have heApp := pair_apply_mem (isFunction_of_isFunc heFunc)
        ((dom_eq_of_isFunc heFunc).symm ▸ hα)
      have hjIn : ZFSet.pair (j_U α) (j_U (apply e α)) ∈ j_U e := by
        rw [← hjPair α (apply e α) (TransitiveModel.trans hlamM hα)
          (apply_mem heM (TransitiveModel.trans hlamM hα))]
        exact (ultrapowerEmb_mem_iff hSC.1 hSC.2.1 hlamM hU
          (TransitiveModel.pair_mem (TransitiveModel.trans hlamM hα)
            (apply_mem heM (TransitiveModel.trans hlamM hα))) heM).mpr heApp
      exact ⟨hα, hjeFn.2 (j_U α) σ (j_U (apply e α)) (hwEq ▸ hwσ) hjIn⟩
    · rintro ⟨hα, rfl⟩
      have heApp := pair_apply_mem (isFunction_of_isFunc heFunc)
        ((dom_eq_of_isFunc heFunc).symm ▸ hα)
      have hjIn : ZFSet.pair (j_U α) (j_U (apply e α)) ∈ j_U e := by
        rw [← hjPair α (apply e α) (TransitiveModel.trans hlamM hα)
          (apply_mem heM (TransitiveModel.trans hlamM hα))]
        exact (ultrapowerEmb_mem_iff hSC.1 hSC.2.1 hlamM hU
          (TransitiveModel.pair_mem (TransitiveModel.trans hlamM hα)
            (apply_mem heM (TransitiveModel.trans hlamM hα))) heM).mpr heApp
      have hjLamIn : ZFSet.pair α (j_U α) ∈ jLam := by
        have h1 := pair_apply_mem hjLamFn (hjLamDom.symm ▸ hα)
        rwa [hjLamApp α hα] at h1
      exact ⟨⟨hα, mem_ran.mpr ⟨j_U α, hjIn⟩⟩, α, hα, j_U (apply e α), mem_ran.mpr ⟨j_U α, hjIn⟩,
        rfl, j_U α, mem_ran.mpr ⟨α, hjLamIn⟩, hjLamIn, hjIn⟩
  have hjeMapFn : IsFunction je :=
    ⟨fun pr hpr => let ⟨α, _, σ, _, hE⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr); ⟨α, σ, hE⟩,
     fun α s₁ s₂ h1 h2 => ((hjeMapMem α s₁).mp h1).2.trans ((hjeMapMem α s₂).mp h2).2.symm⟩
  exact ⟨e, heM, je, hjeMapN, heN, ⟨heFunc, heSurj⟩, hjeMapFn, hjeMapMem⟩

/-- Membership in `N` of the `Pκ'`-name `τH'` coding the pointwise image `H' = liftEmb '' H`. -/
private theorem liftedHName_mem {N : Set ZFSet.{u}} [TransitiveModel N]
    (PκN : ForcingPoset N) {P₁P lam κ e je : ZFSet.{u}}
    (hP₁P : P₁P ∈ N) (hlam : lam ∈ N) (hκ : κ ∈ N) (he : e ∈ N) (hje : je ∈ N)
    (heFunc : ZFSet.IsFunc lam (ran e) e)
    (hjeFn : IsFunction je) (hjeDom : ∀ α ∈ lam, ZFSet.pair α (apply je α) ∈ je)
    (hP₁Fn : ∀ p ∈ P₁P, IsFunction p) :
    ZFSet.sep (fun pr => ∃ α ∈ lam, ∃ p ∈ P₁P,
      pr = ZFSet.pair (apply je α) p ∧ κ ∈ dom p ∧
      ForcesEq PκN (restrict p κ) (apply e α) (apply p κ)) (ZFSet.prod (ran je) P₁P) ∈ N := by
  have hT := TransitiveModel.trans (M := N)
  have hNe := TransitiveModel.nonempty (M := N)
  have hFEq := definable3_forcesEq PκN
  have hRestrDef : Definable2 N (fun p r => r = restrict p κ) :=
    ⟨ZFFormula.isRestrictF 0 1 2, fun _ => κ, fun _ => hκ, fun ρ hρ => by
      have h0 : interleave ρ (fun _ => κ) 0 = ρ 0 := interleave_even ρ _ 0
      have h1 : interleave ρ (fun _ => κ) 1 = κ := interleave_odd ρ _ 0
      have h2 : interleave ρ (fun _ => κ) 2 = ρ 1 := interleave_even ρ _ 1
      rw [realize_isRestrictF (h0.symm ▸ hρ 0) (h1.symm ▸ hκ) (h2.symm ▸ hρ 1), h0, h1, h2]⟩
  have hInner : DefinablePred N (fun ρ =>
      ∃ r ∈ N, r = restrict (ρ 2) κ ∧ ForcesEq PκN r (ρ 0) (ρ 1)) :=
    (DefinablePred.ex
      ((hRestrDef.reindex (fun | 0 => 3 | 1 => 0 | n => n)).and
        (hFEq.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hMid : DefinablePred N (fun ρ =>
      ∃ v ∈ N, ZFSet.pair κ v ∈ ρ 0 ∧
        ∃ σ ∈ ran e, ZFSet.pair (ρ 1) σ ∈ e ∧
        ∃ r ∈ N, r = restrict (ρ 0) κ ∧ ForcesEq PκN r σ v) :=
    (DefinablePred.ex
      ((((Delta0Pred.pair_mem hT hNe 1 0 2).reindex
          (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n)).spec hκ).toDefinable.and
        (DefinablePred.bex_const hT (ran_mem he)
          ((Delta0Pred.pair_mem_const hT hNe he 3 0).toDefinable.and hInner)))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hP : Definable1 N (fun pr => ∃ α ∈ lam, ∃ p ∈ P₁P,
      (∃ s ∈ ran je, ZFSet.pair α s ∈ je ∧ pr = ZFSet.pair s p) ∧
      (∃ v ∈ N, ZFSet.pair κ v ∈ p ∧
        ∃ σ ∈ ran e, ZFSet.pair α σ ∈ e ∧
        ∃ r ∈ N, r = restrict p κ ∧ ForcesEq PκN r σ v)) :=
    (DefinablePred.bex_const hT hlam
      (DefinablePred.bex_const hT hP₁P
        ((DefinablePred.bex_const hT (ran_mem hje)
            ((Delta0Pred.pair_mem_const hT hNe hje 2 0).toDefinable.and
              (Delta0Pred.isPair hT hNe 0 1 3).toDefinable)).and
          hMid))).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]
  refine TransitiveModel.sep_mem_of_definable (hP.of_iff fun ρ _ => ?_)
    (TransitiveModel.prod_mem (ran_mem hje) hP₁P)
  refine exists_congr fun α => and_congr_right fun hα =>
    exists_congr fun p => and_congr_right fun hp => ?_
  have hpN := hT hP₁P hp
  have hpFn := hP₁Fn p hp
  have heApp := pair_apply_mem (isFunction_of_isFunc heFunc) ((dom_eq_of_isFunc heFunc).symm ▸ hα)
  have hjeApp := hjeDom α hα
  refine and_congr
    ⟨fun ⟨s, _, hαs, hEq⟩ => by rw [apply_eq_of_mem hjeFn hαs]; exact hEq,
     fun hEq => ⟨apply je α, mem_ran.mpr ⟨α, hjeApp⟩, hjeApp, hEq⟩⟩ ?_
  constructor
  · rintro ⟨v, _, hκv, σ, _, hασ, r, _, rfl, hF⟩
    have hvEq : v = apply p κ := (apply_eq_of_mem hpFn hκv).symm
    have hσEq : σ = apply e α := (apply_eq_of_mem (isFunction_of_isFunc heFunc) hασ).symm
    exact ⟨mem_dom.mpr ⟨v, hκv⟩, hvEq ▸ hσEq ▸ hF⟩
  · rintro ⟨hκd, hF⟩
    exact ⟨apply p κ, apply_mem hpN hκ, pair_apply_mem hpFn hκd, apply e α,
      mem_ran.mpr ⟨α, heApp⟩, heApp, restrict p κ, restrict_mem hpN hκ, rfl, hF⟩

/-- Given the generic lifting setup where stage `κ` of `specN` is `(QP', Qle', Qone')` and
`G_full` extends `G₁ = csIterSuccFilter specN hκLt G_κ H` (and restricts back to `G₁` on `P₁`),
the pointwise image `H' = { liftEmb q | q ∈ H }` belongs to `N_U[G_full]`! -/
private theorem exists_lifted_H_mem (M : CTM.{u}) {κ f lam U QP' Qle' Qone' : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfM : f ∈ M.carrier)
    (hfFunc : ZFSet.IsFunc κ (vStageIn M.carrier κ) f)
    (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam) (hκLam : κ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    (hQP'N : IsName (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM).P QP')
    (hQP'H : QP' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    {G_κ : Set ZFSet.{u}}
    (hStageEq :
      let N_U := ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU
      let specN := pfaIterSpec N_U (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)
      let hκLt := (pfaIter_ultrapower_eq M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU).1
      (csIterStageQ N_U specN hκLt).qP = QP' ∧
      (csIterStageQ N_U specN hκLt).qLe = Qle' ∧
      (csIterStageQ N_U specN hκLt).qOne = Qone')
    {H G_full : Set ZFSet.{u}} {liftEmb : ZFSet.{u} → ZFSet.{u}}
    (hG_κN : IsGeneric (csIterPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
      (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM))
      (ZFSet.mem_insert_of_mem _
        (pfaIter_ultrapower_eq M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU).1)) G_κ)
    (hH : IsGeneric ((csIterStageQ (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
      (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM))
      (pfaIter_ultrapower_eq M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU).1).eval hG_κN) H)
    (hG_full : IsGeneric
      (pfaIterPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) G_full)
    (hG₁Sub : ∀ p ∈ csIterSuccFilter
      (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM))
      (pfaIter_ultrapower_eq M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU).1 G_κ H,
      p ∈ G_full)
    (hG₁Back : ∀ p ∈ (csIterPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
      (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM))
      (csIter_succ_mem_insert
        (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
          (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM))
        (pfaIter_ultrapower_eq M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU).1)).P,
      p ∈ G_full → p ∈ csIterSuccFilter
        (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
          (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM))
        (pfaIter_ultrapower_eq M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU).1 G_κ H)
    (hLiftVal : ∀ τ ∈ M.carrier, IsName (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM).P τ →
      liftEmb (val G_κ τ) =
        val G_full (ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU τ)) :
    ∃ H' ∈ ((ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).extend
      (pfaIterPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) hG_full).carrier,
      ∀ y, y ∈ H' ↔ ∃ q ∈ H, y = liftEmb q := by
  have : TransitiveModel M.carrier := M.model
  let N_U := ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU
  have : TransitiveModel N_U.carrier := N_U.model
  have : TransitiveModel (ultrapowerCarrier M.carrier hSC.1 hSC.2.1 hlamM hU) := N_U.model
  let j_U := ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU
  let Pκ := pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM
  have hκ'N := ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1
  have hκ'Ord := ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1
  have hf'N := ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM
  let specN := pfaIterSpec N_U hκ'N hκ'Ord hf'N
  obtain ⟨hκLt, hjP, _, hStageκP, _, _⟩ :=
    pfaIter_ultrapower_eq M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU
  let PκN := csIterPoset N_U specN (ZFSet.mem_insert_of_mem _ hκLt)
  let P₁ := csIterPoset N_U specN (csIter_succ_mem_insert specN hκLt)
  let Pκ' := pfaIterPoset N_U hκ'N hκ'Ord hf'N
  have hQP'M : QP' ∈ M.carrier :=
    ((mem_heredCardLtIn (cardSuccIn_mem hlamM) (isCardinalIn_cardSuccIn hlamM)).mp hQP'H).1
  have hDomM : dom QP' ∈ M.carrier := dom_mem hQP'M
  have hDomNe : (dom QP').Nonempty := by
    have hOneIn : ((csIterStageQ N_U specN hκLt).eval hG_κN).one ∈ val G_κ QP' := by
      rw [← hStageEq.1, ← (csIterStageQ N_U specN hκLt).eval_P hG_κN]
      exact ((csIterStageQ N_U specN hκLt).eval hG_κN).one_mem_P
    obtain ⟨σ, p, hσp, _, _⟩ := mem_val.mp hOneIn
    exact ⟨σ, mem_dom.mpr ⟨p, hσp⟩⟩
  obtain ⟨e, heM, je, hjeMapN, heN, ⟨heFunc, heSurj⟩, hjeMapFn, hjeMapMem⟩ :=
    exists_je_map_mem_ultrapower M hSC hlamM hlamCard hκLam hU hQP'H hDomNe
  have hlamN : lam ∈ N_U.carrier :=
    ord_mem_ultrapowerCarrier hSC.1 hSC.2.1 hlamM hU hlamM hlamCard.1
  -- Build the `Pκ'`-name `τ_H' ∈ N_U.carrier`!
  let τH' := ZFSet.sep (fun pr => ∃ α ∈ lam, ∃ p ∈ P₁.P,
      pr = ZFSet.pair (apply je α) p ∧ κ ∈ dom p ∧
      ForcesEq PκN (restrict p κ) (apply e α) (apply p κ)) (ZFSet.prod (ran je) P₁.P)
  have hκN : κ ∈ N_U.carrier := ord_mem_ultrapowerCarrier hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1
  have hτH'N : τH' ∈ N_U.carrier :=
    liftedHName_mem PκN P₁.P_mem hlamN hκN heN hjeMapN
      ⟨fun z hz => by
        obtain ⟨α, hα, σ, _, rfl⟩ := ZFSet.mem_prod.mp (heFunc.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hz⟩⟩, heFunc.2⟩
      hjeMapFn
      (fun α hα => by
        have hjeApp : ZFSet.pair α (j_U (apply e α)) ∈ je := (hjeMapMem α _).mpr ⟨hα, rfl⟩
        rw [apply_eq_of_mem hjeMapFn hjeApp]; exact hjeApp)
      (fun p hp => ((mem_csIterP specN (csIter_succ_mem_insert specN hκLt)).mp hp).2.1)
  have hτH'Name : IsName Pκ'.P τH' := by
    rw [isName_iff]; intro pr hpr
    obtain ⟨_, α, hα, p, hpP₁, rfl, _, _⟩ := ZFSet.mem_sep.mp hpr
    have hσDom : apply e α ∈ dom QP' := apply_mem_codomain heFunc hα
    obtain ⟨q, hσq⟩ := mem_dom.mp hσDom
    obtain ⟨σ', q', hEq, _, hσName⟩ := (isName_iff.mp hQP'N) _ hσq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hσM : apply e α ∈ M.carrier := TransitiveModel.trans hDomM hσDom
    have hjσName : IsName Pκ'.P (j_U (apply e α)) := by
      have hR := (ultrapowerEmb_elementary hSC.1 hSC.2.1 hlamM hU (ZFFormula.isNameF 0 1)
        (envCons Pκ.P (envCons (apply e α) (fun _ => ∅)))
        (fun
          | 0 => Pκ.P_mem
          | 1 => hσM
          | _ + 2 => TransitiveModel.empty_mem M.carrier)).mp
        ((realize_isNameF Pκ.P_mem hσM).mpr hσName)
      have hP' : (j_U ∘ envCons Pκ.P (envCons (apply e α) (fun _ => ∅))) 0 = Pκ'.P := hjP
      have hR' := (realize_isNameF (hP'.symm ▸ Pκ'.P_mem)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hσM)).mp hR
      rwa [hP'] at hR'
    have hjeEq : apply je α = j_U (apply e α) :=
      apply_eq_of_mem hjeMapFn ((hjeMapMem α _).mpr ⟨hα, rfl⟩)
    have hSuccSub : insert κ κ ⊆ j_U κ := fun z hz => by
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hzκ
      · exact hκLt
      · exact hκ'Ord.isTransitive.mem_trans hzκ hκLt
    have hpPκ' : p ∈ Pκ'.P :=
      csIterP_mono specN (TransitiveModel.insert_mem hκN hκN) hκ'N hSuccSub hpP₁
    exact ⟨apply je α, p, rfl, hpPκ', hjeEq.symm ▸ hjσName⟩
  refine ⟨val G_full τH', ⟨τH', hτH'N, hτH'Name, rfl⟩, fun y => ?_⟩
  rw [mem_val]
  constructor
  · rintro ⟨s, p, hsp, hpGF, rfl⟩
    obtain ⟨_, α, hα, p', hpP₁, hEq, hκd, hFEq⟩ := ZFSet.mem_sep.mp hsp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hpG₁ := hG₁Back p hpP₁ hpGF
    have hrGκ : restrict p κ ∈ G_κ := hpG₁.2.1
    have hqH : val G_κ (apply p κ) ∈ H := hpG₁.2.2 hκd
    have hσDom : apply e α ∈ dom QP' := apply_mem_codomain heFunc hα
    obtain ⟨q, hσq⟩ := mem_dom.mp hσDom
    obtain ⟨σ', q', hE, _, hσName⟩ := (isName_iff.mp hQP'N) _ hσq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
    have hσN : apply e α ∈ N_U.carrier := apply_mem heN (TransitiveModel.trans hlamN hα)
    have hpκB := (((mem_csIterP specN (csIter_succ_mem_insert specN hκLt)).mp hpP₁).2.2.2.2
      κ (ZFSet.mem_insert κ κ) hκd).1
    have hValEq : val G_κ (apply e α) = val G_κ (apply p κ) :=
      (truth_eq hG_κN hσN (TransitiveModel.trans (csIterStageQ N_U specN hκLt).B_mem hpκB)
        (by change IsName (csIterP N_U specN κ) _; rw [hStageκP]; exact hσName)
        ((csIterStageQ N_U specN hκLt).B_names _ hpκB)).mpr ⟨restrict p κ, hrGκ, hFEq⟩
    have hjeEq : apply je α = j_U (apply e α) :=
      apply_eq_of_mem hjeMapFn ((hjeMapMem α _).mpr ⟨hα, rfl⟩)
    refine ⟨val G_κ (apply p κ), hqH, ?_⟩
    rw [hjeEq, ← hValEq, hLiftVal (apply e α) (TransitiveModel.trans hDomM hσDom) hσName]
  · rintro ⟨q, hqH, rfl⟩
    have hqVal : q ∈ val G_κ QP' := by
      rw [← hStageEq.1, ← (csIterStageQ N_U specN hκLt).eval_P hG_κN]; exact hH.subset hqH
    obtain ⟨σ, r₀, hσr₀, _, rfl⟩ := mem_val.mp hqVal
    have hσDom : σ ∈ dom QP' := mem_dom.mpr ⟨r₀, hσr₀⟩
    obtain ⟨σ', r₀', hE, _, hσName⟩ := (isName_iff.mp hQP'N) _ hσr₀
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
    obtain ⟨α, hα, hασ⟩ := heSurj σ hσDom
    have hσEq : apply e α = σ := apply_eq_of_mem (isFunction_of_isFunc heFunc) hασ
    obtain ⟨_, _, hRealizeH⟩ := csIter_extend_succ_generic specN hκLt hG_κN hH
    obtain ⟨p₀, hp₀G₁, hκp₀, hp₀Val⟩ := hRealizeH (val G_κ σ) hqH
    have hp₀B := (((mem_csIterP specN (csIter_succ_mem_insert specN hκLt)).mp hp₀G₁.1).2.2.2.2
      κ (ZFSet.mem_insert κ κ) hκp₀).1
    have hp₀FM := (((mem_csIterP specN (csIter_succ_mem_insert specN hκLt)).mp hp₀G₁.1).2.2.2.2
      κ (ZFSet.mem_insert κ κ) hκp₀).2
    have hσN : σ ∈ N_U.carrier := hσEq ▸ apply_mem heN (TransitiveModel.trans hlamN hα)
    obtain ⟨r₁, hr₁G, hr₁Eq⟩ := (truth_eq hG_κN hσN
      (TransitiveModel.trans (csIterStageQ N_U specN hκLt).B_mem hp₀B)
      (by change IsName (csIterP N_U specN κ) _; rw [hStageκP]; exact hσName)
      ((csIterStageQ N_U specN hκLt).B_names _ hp₀B)).mp hp₀Val.symm
    obtain ⟨r, hrG, hrr₁, hrrp₀⟩ := hG_κN.directed hr₁G hp₀G₁.2.1
    obtain ⟨hpP₁, hpRestr, hκp, hpApp, _⟩ := csIterInsertCoord_props specN hκLt (hG_κN.subset hrG)
      hp₀B (ForcesMem.mono hp₀FM hrrp₀)
    let p := insert (ZFSet.pair κ (apply p₀ κ)) r
    have hpG₁ : p ∈ csIterSuccFilter specN hκLt G_κ H :=
      ⟨hpP₁, hpRestr.symm ▸ hrG, fun _ => hpApp.symm ▸ hp₀Val.symm ▸ hqH⟩
    have hjeEq : apply je α = j_U σ :=
      (apply_eq_of_mem hjeMapFn ((hjeMapMem α _).mpr ⟨hα, rfl⟩)).trans (congrArg j_U hσEq)
    have hPrIn : ZFSet.pair (apply je α) p ∈ τH' :=
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨mem_ran.mpr ⟨α, hjeEq.symm ▸ (hjeMapMem α _).mpr ⟨hα, congrArg j_U hσEq.symm⟩⟩, hpP₁⟩,
        α, hα, p, hpP₁, rfl, hκp, hpRestr.symm ▸ hpApp.symm ▸ hσEq.symm ▸ ForcesEq.mono hr₁Eq hrr₁⟩
    exact ⟨apply je α, p, hPrIn, hG₁Sub p hpG₁,
      by rw [hjeEq, hLiftVal σ (TransitiveModel.trans hDomM hσDom) hσName]⟩

/-- **Baumgartner's Master PFA Reflection Lemma (`pfa_reflection_lemma`)**:
for any proper forcing poset `Q` in the Model 12 extension `M[G_κ]`, there exists a countable
transitive model `N_ext`, an elementary embedding `liftEmb : M[G_κ] ≺ N_ext` fixing `V_κ^M`,
a filter `H` on `Q` meeting EVERY dense set `D ∈ 𝒫^{M[G_κ]}(Q.P)`, AND a set `H' ∈ N_ext`
equal to `{ liftEmb q | q ∈ H }`! -/
theorem pfa_reflection_lemma (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfLaver : IsLaverFunctionIn M.carrier κ f)
    {G_κ : Set ZFSet.{u}}
    (hG_κ : IsGeneric (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) G_κ)
    (Q : ForcingPoset (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier)
    (hProper :
      IsProperIn (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier Q) :
    ∃ (N_ext : CTM.{u}) (liftEmb : ZFSet.{u} → ZFSet.{u}) (H : Set ZFSet.{u}) (H' : ZFSet.{u}),
      (∀ x ∈ (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier,
        liftEmb x ∈ N_ext.carrier) ∧
      (∀ φ ρ, (∀ i, ρ i ∈ (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier) →
        (Realize (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier φ ρ ↔
          Realize N_ext.carrier φ (liftEmb ∘ ρ))) ∧
      (∀ x ∈ vStageIn M.carrier κ, liftEmb x = x) ∧
      IsGeneric Q H ∧
      H' ∈ N_ext.carrier ∧
      (∀ y, y ∈ H' ↔ ∃ q ∈ H, y = liftEmb q) := by
  have : TransitiveModel M.carrier := M.model
  have hκM := hSC.1; have hWκ := hSC.2.1; have hκReg := hSC.2.2.1; have hκOrd := hκReg.1.1
  have hfM := hfLaver.1; have hfFunc := hfLaver.2.1
  let Pκ := pfaIterPoset M hκM hκOrd hfM
  let MG := (M.extend Pκ hG_κ).carrier
  have : TransitiveModel MG := (M.extend Pκ hG_κ).model
  have hKcc : HasKappaCC M.carrier Pκ κ := pfaIterPoset_hasKappaCC M hSC hfM hfFunc
  -- Step 1: Mix `Q` into globally proper `P_κ`-names `(QP', Qle', Qone')`!
  obtain ⟨QP', Qle', Qone', hQP'M, hQle'M, hQone'M, hGoodM, hValP, hValLe, hValOne⟩ :=
    mixProperPosetNames M Pκ rfl hG_κ Q hProper
  let xTriple := ZFSet.pair (ZFSet.pair QP' Qle') Qone'
  have hxM : xTriple ∈ M.carrier :=
    TransitiveModel.pair_mem (TransitiveModel.pair_mem hQP'M hQle'M) hQone'M
  -- Step 2: Choose a cardinal `lam ≥ κ` large enough to capture `P_κ, xTriple, 𝒫^M(dom QP' × P_κ)`!
  let PowDom := TransitiveModel.powersetIn M.carrier (ZFSet.prod (dom QP') Pκ.P)
  have hPowDomM : PowDom ∈ M.carrier :=
    TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem (dom_mem hQP'M) Pκ.P_mem)
  let Big := κ ∪ tc Pκ.P ∪ tc Pκ.le ∪ tc {xTriple} ∪ PowDom
  have hBigM : Big ∈ M.carrier := TransitiveModel.union_mem
    (TransitiveModel.union_mem (TransitiveModel.union_mem
      (TransitiveModel.union_mem hκM (tc_mem Pκ.P_mem)) (tc_mem Pκ.le_mem))
      (tc_mem (TransitiveModel.singleton_mem hxM))) hPowDomM
  let lam := cardIn M.carrier Big
  have hlamM : lam ∈ M.carrier := cardIn_mem hBigM
  have hlamCard : IsCardinalIn M.carrier lam := isCardinalIn_cardIn hBigM
  have hBigInjLam : HasInjectionIn M.carrier Big lam := hasInjectionIn_cardIn hBigM
  have hκSubBig : κ ⊆ Big := fun z hz => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr
    (Or.inl (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hz)))))))
  have hκLam : κ ⊆ lam := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hκOrd hlamCard.1 with hlt | hEq | hgt
    · exact hlamCard.1.isTransitive _ hlt
    · exact hEq ▸ fun _ h => h
    · exact (hκReg.1.2 lam hgt (hasInjectionIn_trans hκM hBigM hlamM
        (hasInjectionIn_of_subset hκM hκSubBig) hBigInjLam)).elim
  have hSubBigInj : ∀ A ∈ M.carrier, A ⊆ Big → HasInjectionIn M.carrier A lam := fun A hAM hSub =>
    hasInjectionIn_trans hAM hBigM hlamM (hasInjectionIn_of_subset hAM hSub) hBigInjLam
  have hθM := cardSuccIn_mem (M := M.carrier) hlamM
  have hθCard := isCardinalIn_cardSuccIn (M := M.carrier) hlamM
  have hlamθ : lam ∈ cardSuccIn M.carrier lam := mem_cardSuccIn_of_isOrdinal hlamM hlamCard.1
  have hMemHOfTc : ∀ z ∈ M.carrier, tc z ⊆ Big →
      z ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) := fun z hzM hSub =>
    (mem_heredCardLtIn hθM hθCard).mpr ⟨hzM, lam, hlamθ, hSubBigInj (tc z) (tc_mem hzM) hSub⟩
  have hPH : Pκ.P ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    hMemHOfTc Pκ.P Pκ.P_mem (fun z hz => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr
      (Or.inl (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr hz))))))))
  have hLeH : Pκ.le ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    hMemHOfTc Pκ.le Pκ.le_mem (fun z hz => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr
      (Or.inl (ZFSet.mem_union.mpr (Or.inr hz))))))
  have hxTcSubBig : tc {xTriple} ⊆ Big := fun z hz =>
    ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr hz)))
  have hPowDomInj : HasInjectionIn M.carrier PowDom lam :=
    hSubBigInj PowDom hPowDomM (fun z hz => ZFSet.mem_union.mpr (Or.inr hz))
  have hxH : xTriple ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    hMemHOfTc xTriple hxM (fun z hz => hxTcSubBig (tc_subset_of_isTransitive
      (isTransitive_tc _ xTriple (subset_tc _ (ZFSet.mem_singleton.mpr rfl)))
      (isTransitive_tc _) hz))
  have hHTrans := heredCardLtIn_isTransitive hθM hθCard
  have hPair12H : ZFSet.pair QP' Qle' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    hHTrans _ (hHTrans _ hxH (ZFSet.mem_insert {ZFSet.pair QP' Qle'} _))
      (ZFSet.mem_singleton.mpr rfl)
  have hQP'H : QP' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    hHTrans _ (hHTrans _ hPair12H (ZFSet.mem_insert {QP'} _)) (ZFSet.mem_singleton.mpr rfl)
  have hQle'H : Qle' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    hHTrans _ (hHTrans _ hPair12H (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
  have hQone'H : Qone' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    hHTrans _ (hHTrans _ hxH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
  -- Step 3: Invoke the Laver function `f` to get `U` with `apply (j_U f) κ = xTriple`!
  obtain ⟨hκM', hWκ', hlamM', U, hU, hfHit⟩ := hfLaver.2.2 xTriple hxM lam hlamM hlamCard.1 hκLam
    (hSubBigInj (tc {xTriple}) (tc_mem (TransitiveModel.singleton_mem hxM)) hxTcSubBig)
  let N_U := ultrapowerCTM M hκM hWκ hlamM hU
  have : TransitiveModel N_U.carrier := N_U.model
  have : TransitiveModel (ultrapowerCarrier M.carrier hκM hWκ hlamM hU) := N_U.model
  let j_U := ultrapowerEmb M.carrier hκM hWκ hlamM hU
  have hκ'N := ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hκM
  have hκ'Ord := ultrapowerEmb_isOrdinal hκM hWκ hlamM hU hκM hκOrd
  have hf'N := ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hfM
  let specN := pfaIterSpec N_U hκ'N hκ'Ord hf'N
  obtain ⟨hκLt, hjP, hjLe, hStageκP, hStageκLe, hjFixP⟩ :=
    pfaIter_ultrapower_eq M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU
  -- Step 4: Verify stage `κ` of `specN` is literally `(QP', Qle', Qone')`!
  have hGoodN : IsGoodStageTriple N_U.carrier Pκ.P Pκ.le QP' Qle' Qone' :=
    isProperIn_ultrapower_transfer M Pκ hSC rfl hKcc hlamM hlamCard hκLam hU
      hPH hLeH hQP'H hQle'H hQone'H hPowDomInj hGoodM
  have hjfFunc : ZFSet.IsFunc (j_U κ) (j_U (vStageIn M.carrier κ)) (j_U f) := by
    have hVκM : vStageIn M.carrier κ ∈ M.carrier := vStageIn_mem hκM
    have hR := (ultrapowerEmb_elementary hκM hWκ hlamM hU (ZFFormula.isFunc 0 1 2)
      (envCons κ (envCons (vStageIn M.carrier κ) (envCons f (fun _ => ∅))))
      (fun | 0 => hκM | 1 => hVκM | 2 => hfM
           | _ + 3 => TransitiveModel.empty_mem M.carrier)).mp
      ((ZFFormula.realize_isFunc (TransitiveModel.trans (M := M.carrier)) hκM hVκM hfM).mpr hfFunc)
    exact (ZFFormula.realize_isFunc (TransitiveModel.trans (M := N_U.carrier)) hκ'N
      (ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hVκM) hf'N).mp hR
  have hjfMem : ZFSet.pair κ (ZFSet.pair (ZFSet.pair QP' Qle') Qone') ∈ j_U f := by
    have hκDom : κ ∈ dom (j_U f) := by rw [dom_eq_of_isFunc hjfFunc]; exact hκLt
    have h1 := pair_apply_mem (isFunction_of_isFunc hjfFunc) hκDom
    rwa [hfHit] at h1
  have hGoodN' : IsGoodStageTriple N_U.carrier (csIterP N_U specN κ) (csIterLe N_U specN κ)
      QP' Qle' Qone' := by
    rw [hStageκP, hStageκLe]; exact hGoodN
  have hStageGood := pfaStageGood_eq (M := N_U.carrier) (isFunction_of_isFunc hjfFunc) hjfMem
    hGoodN'
  have hStageEq : (csIterStageQ N_U specN hκLt).qP = QP' ∧
      (csIterStageQ N_U specN hκLt).qLe = Qle' ∧
      (csIterStageQ N_U specN hκLt).qOne = Qone' := by
    refine ⟨?_, ?_, ?_⟩
    · rw [csIterStageQ_QP]; exact hStageGood.1
    · rw [csIterStageQ_Qle]; exact hStageGood.2.1
    · rw [csIterStageQ_Qone]; exact hStageGood.2.2.1
  -- Step 5: `G_κ` is `N_U`-generic for `P_κ^N_U = P_κ`, take `H` generic for `Q` over `N_U[G_κ]`
  -- (which is also `M[G_κ]`-generic because `𝒫^{M[G_κ]}(Q.P) ⊆ N_U[G_κ]`!)!
  let PκN := csIterPoset N_U specN (ZFSet.mem_insert_of_mem _ hκLt)
  have hG_κN : IsGeneric PκN G_κ := by
    have hPκNP : PκN.P = Pκ.P := hStageκP
    have hPκNLe : PκN.le = Pκ.le := hStageκLe
    refine ⟨⟨fun p hp => hPκNP.symm ▸ hG_κ.subset hp, hG_κ.one_mem,
      fun p' p hp' hpP hLe => hG_κ.upward hp' (hPκNP ▸ hpP)
        (by change ZFSet.pair p' p ∈ Pκ.le; rw [← hPκNLe]; exact hLe),
      fun p₁ p₂ h1 h2 => let ⟨r, hrG, hr1, hr2⟩ := hG_κ.directed h1 h2
        ⟨r, hrG, by change ZFSet.pair r p₁ ∈ PκN.le; rw [hPκNLe]; exact hr1,
         by change ZFSet.pair r p₂ ∈ PκN.le; rw [hPκNLe]; exact hr2⟩⟩, fun D hDN hDDense => ?_⟩
    have hDM : D ∈ M.carrier := ultrapowerCarrier_subset hκM hWκ hlamM hU hDN
    have hDDenseM : Pκ.IsDense D := fun p hp =>
      let ⟨q, hqD, hqp⟩ := hDDense p (hPκNP.symm ▸ hp)
      ⟨q, hqD, by change ZFSet.pair q p ∈ Pκ.le; rw [← hPκNLe]; exact hqp⟩
    exact hG_κ.meets_dense D hDM hDDenseM
  let Q_N := (csIterStageQ N_U specN hκLt).eval hG_κN
  have hQN_P : Q_N.P = Q.P := ((csIterStageQ N_U specN hκLt).eval_P hG_κN).trans
    (hStageEq.1.symm ▸ hValP)
  have hQN_le : Q_N.le = Q.le := ((csIterStageQ N_U specN hκLt).eval_le hG_κN).trans
    (hStageEq.2.1.symm ▸ hValLe)
  have hQN_one : Q_N.one = Q.one := ((csIterStageQ N_U specN hκLt).eval_one hG_κN).trans
    (hStageEq.2.2.symm ▸ hValOne)
  obtain ⟨H, hH_N, _⟩ := exists_generic (N_U.extend PκN hG_κN) Q_N Q_N.one_mem_P
  -- Show `H` is also `MG`-generic for `Q` (since `𝒫^{MG}(Q.P) ⊆ H(λ^+)^{MG} ⊆ N_U[G_κ]`)!
  have hH_MG : IsGeneric Q H := by
    have hQN_eq_poset : PκN = ⟨Pκ.P, Pκ.le, Pκ.one,
        heredCardLtIn_subset_ultrapower hκM hWκ hκReg.1 hlamM hlamCard.1 hU _ hPH,
        heredCardLtIn_subset_ultrapower hκM hWκ hκReg.1 hlamM hlamCard.1 hU _ hLeH,
        TransitiveModel.trans (M := N_U.carrier)
          (heredCardLtIn_subset_ultrapower hκM hWκ hκReg.1 hlamM hlamCard.1 hU _ hPH) Pκ.one_mem_P,
        Pκ.one_mem_P, Pκ.le_subset, Pκ.le_refl, Pκ.le_trans, Pκ.le_one⟩ :=
      forcingPoset_ext hStageκP hStageκLe rfl
    have hG_κN' : IsGeneric _ G_κ := hQN_eq_poset ▸ hG_κN
    have hSubNG : ∀ x ∈ heredCardLtIn MG (cardSuccIn MG lam),
        x ∈ (N_U.extend PκN hG_κN).carrier := fun x hxH => by
      have h1 := heredCardLtIn_extension_subset_ultrapower M Pκ hSC hKcc hlamM hlamCard hκLam hU
        hPH hLeH hG_κN' x hxH
      change x ∈ genericExtension N_U.carrier PκN.P G_κ
      rwa [show PκN.P = Pκ.P from hStageκP]
    obtain ⟨hValH, _⟩ := val_and_powerset_mem_heredCardLtIn M Pκ hSC hKcc hlamM hlamCard hκLam
      hGoodM.2.2.2.1 hQP'H hPowDomInj hG_κ
    have hWlam : ZFSet.omega.{u} ⊆ lam := fun z hz =>
      hκLam (hκOrd.isTransitive.mem_trans hz hWκ)
    have hlamCardMG := hasKappaCC_preserves_cardinals_ge M Pκ hκM hκReg hWκ hKcc hG_κ hlamM
      hlamCard hκLam
    have hθMG := cardSuccIn_mem (M := MG) (subset_genericExtension Pκ hG_κ.one_mem hlamM)
    have hθCardMG := isCardinalIn_cardSuccIn (M := MG)
      (subset_genericExtension Pκ hG_κ.one_mem hlamM)
    refine ⟨⟨fun q hq => hQN_P ▸ hH_N.subset hq, hQN_one ▸ hH_N.one_mem,
      fun q' q hq' hqP hLe => hH_N.upward hq' (hQN_P.symm ▸ hqP)
        (by change ZFSet.pair q' q ∈ Q_N.le; rw [hQN_le]; exact hLe),
      fun q₁ q₂ h1 h2 => let ⟨r, hrH, hr1, hr2⟩ := hH_N.directed h1 h2
        ⟨r, hrH, by change ZFSet.pair r q₁ ∈ Q.le; rw [← hQN_le]; exact hr1,
         by change ZFSet.pair r q₂ ∈ Q.le; rw [← hQN_le]; exact hr2⟩⟩, fun D hDMG hDDense => ?_⟩
    have hDIntMG : D ∩ Q.P ∈ MG := TransitiveModel.sep_mem_of_definable
      ((Delta0Pred.mem_const Q.P_mem 0).toDefinable.of_iff fun _ _ => Iff.rfl) hDMG
    have hDIntH : D ∩ Q.P ∈ heredCardLtIn MG (cardSuccIn MG lam) :=
      subset_mem_heredCardLtIn_of_mem hθMG hθCardMG hDIntMG (hValP ▸ hValH)
        (fun z hz => (ZFSet.mem_sep.mp hz).2)
    have hDIntNG : D ∩ Q.P ∈ (N_U.extend PκN hG_κN).carrier := hSubNG _ hDIntH
    have hDIntDense : Q_N.IsDense (D ∩ Q.P) := fun q hq => by
      obtain ⟨r, hrD, hrq⟩ := hDDense q (hQN_P ▸ hq)
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hrD, hrq.mem_left⟩,
        by change ZFSet.pair r q ∈ Q_N.le; rw [hQN_le]; exact hrq⟩
    obtain ⟨q, hqH, hqDP⟩ := hH_N.meets_dense (D ∩ Q.P) hDIntNG hDIntDense
    exact ⟨q, hqH, (ZFSet.mem_sep.mp hqDP).1⟩
  -- Step 6: Extend `G_κ` to `G₁` on `P_{κ+1}` and `G_full` on `P_{j_U(κ)}`, lift `j_U`, get `H'`!
  obtain ⟨hG₁, hGκSubG₁, _⟩ := csIter_extend_succ_generic specN hκLt hG_κN hH_N
  obtain ⟨G_full, hG_full, hG₁Sub, hG₁Back⟩ :=
    csIter_extend_tail_generic specN (csIter_succ_mem_insert specN hκLt) hG₁
  obtain ⟨liftEmb, hLiftVal, hLiftMem, hLiftElem, hLiftFix⟩ :=
    ultrapower_generic_lift M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU hG_κ hG_full
      (fun p hp => hG₁Sub p (hGκSubG₁ p hp))
  obtain ⟨H', hH'Mem, hH'Iff⟩ := exists_lifted_H_mem M hSC hfM hfFunc hlamM hlamCard hκLam hU
    hGoodM.2.2.2.1 hQP'H hStageEq hG_κN hH_N hG_full hG₁Sub hG₁Back hLiftVal
  exact ⟨N_U.extend (pfaIterPoset N_U hκ'N hκ'Ord hf'N) hG_full, liftEmb, H, H',
    hLiftMem, hLiftElem, hLiftFix, hH_MG, hH'Mem, hH'Iff⟩

/-! ### Part 4E: Baumgartner's Proof of `PFAIn M[G_κ]`! -/

/-- First-order formula expressing "there exists a filter `F` on `(v_0, v_1, v_2)` meeting every
member of `v_3`". -/
private def ZFFormula.existsMeetingFilterF : ZFFormula :=
  .ex (.and (subset 0 1)
    (.and (ZFFormula.mem 3 0)
      (.and (ball 0 (ball 2 (imp (pairMemF 1 0 4) (ZFFormula.mem 0 2))))
        (.and (ball 0 (ball 1 (bex 2 (.and (pairMemF 0 2 5) (pairMemF 0 1 5)))))
          (ball 4 (bex 1 (ZFFormula.mem 0 1)))))))

private theorem realize_existsMeetingFilterF {M : Set ZFSet.{u}} [TransitiveModel M]
    {ρ : ℕ → ZFSet.{u}} (hPM : ρ 0 ∈ M) (hLeM : ρ 1 ∈ M) (hDM : ρ 3 ∈ M) :
    Realize M ZFFormula.existsMeetingFilterF ρ ↔
      ∃ F ∈ M, F ⊆ ρ 0 ∧ ρ 2 ∈ F ∧
        (∀ p ∈ F, ∀ q ∈ ρ 0, ZFSet.pair p q ∈ ρ 1 → q ∈ F) ∧
        (∀ p₁ ∈ F, ∀ p₂ ∈ F, ∃ r ∈ F, ZFSet.pair r p₁ ∈ ρ 1 ∧ ZFSet.pair r p₂ ∈ ρ 1) ∧
        (∀ D ∈ ρ 3, ∃ r ∈ F, r ∈ D) := by
  have hT := TransitiveModel.trans (M := M)
  unfold ZFFormula.existsMeetingFilterF
  rw [realize_ex]
  refine exists_congr fun F => and_congr_right fun hFM => ?_
  rw [realize_and, realize_subset hT (by simpa using hFM), realize_and, realize_mem,
    realize_and, realize_ball_of_transitive hT (by simpa using hFM),
    realize_and, realize_ball_of_transitive hT (by simpa using hFM),
    realize_ball_of_transitive hT (by simpa using hDM)]
  simp only [envCons_zero, envCons_succ]
  refine and_congr_right fun _ => and_congr_right fun _ =>
    and_congr (forall_congr' fun p => imp_congr_right fun _ => ?_)
      (and_congr (forall_congr' fun p₁ => imp_congr_right fun _ => ?_)
        (forall_congr' fun D => imp_congr_right fun _ => ?_))
  · rw [realize_ball_of_transitive hT (by simpa using hPM)]
    refine forall_congr' fun q => imp_congr_right fun _ => ?_
    rw [realize_imp, realize_pairMemF (by simpa using hLeM), realize_mem]; rfl
  · rw [realize_ball_of_transitive hT (by simpa using hFM)]
    refine forall_congr' fun p₂ => imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT (by simpa using hFM)]
    refine exists_congr fun r => and_congr_right fun _ => ?_
    rw [realize_and, realize_pairMemF (by simpa using hLeM), realize_pairMemF (by simpa using hLeM)]
    rfl
  · rw [realize_bex_of_transitive hT (by simpa using hFM)]; rfl

/-- **Model 12 Satisfies Full `PFA` (`pfaIter_satisfies_PFAIn`)** (Baumgartner 1984):
for any `M : CTM`, supercompact `κ ∈ M`, Laver function `f`, and generic `G_κ` for `pfaIterPoset`,
the generic extension `M[G_κ]` satisfies `PFAIn (M.extend P_κ hG_κ).carrier`! -/
theorem pfaIter_satisfies_PFAIn (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfLaver : IsLaverFunctionIn M.carrier κ f)
    {G_κ : Set ZFSet.{u}}
    (hG_κ : IsGeneric (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) G_κ) :
    PFAIn (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier := by
  have : TransitiveModel M.carrier := M.model
  let Pκ := pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1
  let MG := (M.extend Pκ hG_κ).carrier
  have : TransitiveModel MG := (M.extend Pκ hG_κ).model
  have hTransMG := TransitiveModel.trans (M := MG)
  intro Q hProper 𝒟 h𝒟MG h𝒟Size h𝒟Dense
  rcases ZFSet.eq_empty_or_nonempty 𝒟 with rfl | ⟨D₀, hD₀⟩
  · let F₀ := ZFSet.sep (fun r => Q.Le Q.one r) Q.P
    have hF₀MG : F₀ ∈ MG := TransitiveModel.sep_mem_of_definable
      (((Q.delta0_le 0 1).spec Q.one_mem).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) Q.P_mem
    refine ⟨F₀, hF₀MG, ZFSet.sep_subset,
      ZFSet.mem_sep.mpr ⟨Q.one_mem_P, Q.le_refl Q.one Q.one_mem_P⟩,
      fun p hp q hqP hLe => ZFSet.mem_sep.mpr ⟨hqP, (ZFSet.mem_sep.mp hp).2.trans hLe⟩,
      fun p₁ hp₁ p₂ hp₂ => ⟨Q.one, ZFSet.mem_sep.mpr ⟨Q.one_mem_P, Q.le_refl Q.one Q.one_mem_P⟩,
        (ZFSet.mem_sep.mp hp₁).2, (ZFSet.mem_sep.mp hp₂).2⟩,
      fun D hD => (ZFSet.notMem_empty D hD).elim⟩
  · -- Nonempty `𝒟`: get surjection `g : ℵ₁^{MG} ↠ 𝒟`, apply `pfa_reflection_lemma`!
    obtain ⟨g, hgMG, hgFunc, hgSurj⟩ :=
      hasSurjectionIn_of_hasInjectionIn h𝒟MG aleph1In_mem hD₀ h𝒟Size
    obtain ⟨N_ext, liftEmb, H, H', hLiftMem, hLiftElem, hLiftFix, hH, hH'N, hH'Iff⟩ :=
      pfa_reflection_lemma M hSC hfLaver hG_κ Q hProper
    have : TransitiveModel N_ext.carrier := N_ext.model
    have hTransN := TransitiveModel.trans (M := N_ext.carrier)
    -- Show `liftEmb` preserves `∈`, `⊆`, pairs, and fixes `ℵ₁^{MG}` pointwise!
    have hLiftMemIff : ∀ a ∈ MG, ∀ b ∈ MG, liftEmb a ∈ liftEmb b ↔ a ∈ b := fun a ha b hb =>
      (hLiftElem (.mem 0 1) (envCons a (envCons b (fun _ => ∅)))
        (fun | 0 => ha | 1 => hb | _ + 2 => TransitiveModel.empty_mem MG)).symm
    have hLiftPair : ∀ a ∈ MG, ∀ b ∈ MG,
        liftEmb (ZFSet.pair a b) = ZFSet.pair (liftEmb a) (liftEmb b) := fun a ha b hb =>
      (realize_isPair hTransN (hLiftMem _ (TransitiveModel.pair_mem ha hb))).mp
        ((hLiftElem (ZFFormula.isPair 0 1 2)
          (envCons a (envCons b (envCons (ZFSet.pair a b) (fun _ => ∅))))
          (fun | 0 => ha | 1 => hb | 2 => TransitiveModel.pair_mem ha hb
               | _ + 3 => TransitiveModel.empty_mem MG)).mp
          ((realize_isPair hTransMG (TransitiveModel.pair_mem ha hb)).mpr rfl))
    have hAleph1Eq : aleph1In MG = aleph1In M.carrier :=
      pfaIterPoset_preserves_aleph1 M hSC.1 hSC.2.2.1.1.1 hfLaver.1 hG_κ
    have hAleph1κ : aleph1In M.carrier ∈ κ := aleph1In_mem_of_isSupercompactIn hSC
    have hAleph1V : aleph1In MG ∈ vStageIn M.carrier κ := hAleph1Eq.symm ▸
      (mem_vStageIn_iff hSC.1 hSC.2.2.1.1.1).mpr
        ⟨aleph1In_mem, ZFSet.rank_lt_of_mem hAleph1κ⟩
    have hLiftAleph1 : liftEmb (aleph1In MG) = aleph1In MG := hLiftFix _ hAleph1V
    have hLiftξ : ∀ ξ ∈ aleph1In MG, liftEmb ξ = ξ := fun ξ hξ =>
      hLiftFix ξ (vStageIn_trans hSC.1 hSC.2.2.1.1.1 hAleph1V hξ)
    -- In `N_ext`, `liftEmb g` is a surjection `ℵ₁^{MG} ↠ liftEmb 𝒟`!
    have hjgSurj : IsSurjection (aleph1In MG) (liftEmb 𝒟) (liftEmb g) := by
      have hR := (hLiftElem (.and (ZFFormula.isFunc 0 1 2)
          (ZFFormula.ball 1 (ZFFormula.bex 1 (ZFFormula.pairMemF 0 1 4))))
        (envCons (aleph1In MG) (envCons 𝒟 (envCons g (fun _ => ∅))))
        (fun | 0 => aleph1In_mem | 1 => h𝒟MG | 2 => hgMG
             | _ + 3 => TransitiveModel.empty_mem MG)).mp (by
          rw [realize_and, ZFFormula.realize_isFunc hTransMG aleph1In_mem h𝒟MG hgMG,
            realize_ball_of_transitive hTransMG h𝒟MG]
          exact ⟨hgFunc, fun D hD => by
            rw [realize_bex_of_transitive hTransMG aleph1In_mem]
            obtain ⟨ξ, hξ, hξD⟩ := hgSurj D hD
            exact ⟨ξ, hξ, (realize_pairMemF hgMG).mpr hξD⟩⟩)
      rw [realize_and, ZFFormula.realize_isFunc hTransN (hLiftMem _ aleph1In_mem)
        (hLiftMem _ h𝒟MG) (hLiftMem _ hgMG),
        realize_ball_of_transitive hTransN (hLiftMem _ h𝒟MG)] at hR
      refine ⟨by simpa [hLiftAleph1] using hR.1, fun D' hD' => ?_⟩
      have h1 := hR.2 D' hD'
      rw [realize_bex_of_transitive hTransN (hLiftMem _ aleph1In_mem)] at h1
      obtain ⟨ξ, hξ, hξD'⟩ := h1
      exact ⟨ξ, hLiftAleph1 ▸ hξ, (realize_pairMemF (hLiftMem _ hgMG)).mp hξD'⟩
    -- Build the upward closure `F := { r ∈ liftEmb Q.P | ∃ y ∈ H', (y, r) ∈ liftEmb Q.le }`:
    let QP' := liftEmb Q.P; let Qle' := liftEmb Q.le; let Qone' := liftEmb Q.one
    have hQP'N := hLiftMem _ Q.P_mem; have hQle'N := hLiftMem _ Q.le_mem
    have hQone'N := hLiftMem _ Q.one_mem
    let F := ZFSet.sep (fun r => ∃ y ∈ H', ZFSet.pair y r ∈ Qle') QP'
    have hFN : F ∈ N_ext.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ y ∈ ρ 1, ZFSet.pair y (ρ 0) ∈ ρ 2) :=
        PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
      have hD := hRaw.toDefinable1 (M := N_ext.carrier) [H', Qle'] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) hQP'N
    -- Check `Q'` is a raw forcing poset in `N_ext` (by elementarity of `liftEmb`):
    have hRawQ' : IsRawForcingPoset QP' Qle' Qone' :=
      (realize_isRawForcingPosetF hQP'N hQle'N hQone'N).mp
        ((hLiftElem (ZFFormula.isRawForcingPosetF 0 1 2)
          (envCons Q.P (envCons Q.le (envCons Q.one (fun _ => ∅))))
          (fun | 0 => Q.P_mem | 1 => Q.le_mem | 2 => Q.one_mem
               | _ + 3 => TransitiveModel.empty_mem MG)).mp
          ((realize_isRawForcingPosetF Q.P_mem Q.le_mem Q.one_mem).mpr
            ⟨Q.one_mem_P, Q.le_subset, Q.le_refl,
             fun _ _ _ _ _ _ h1 h2 => Q.le_trans h1 h2, Q.le_one⟩))
    -- Verify `N_ext` realizes `existsMeetingFilterF` at `(QP', Qle', Qone', liftEmb 𝒟)`!
    have hRealN : Realize N_ext.carrier ZFFormula.existsMeetingFilterF
        (liftEmb ∘ envCons Q.P (envCons Q.le (envCons Q.one (envCons 𝒟 (fun _ => ∅))))) := by
      rw [realize_existsMeetingFilterF hQP'N hQle'N (hLiftMem _ h𝒟MG)]
      refine ⟨F, hFN, ZFSet.sep_subset, ?_, ?_, ?_, ?_⟩
      · exact ZFSet.mem_sep.mpr ⟨hRawQ'.1, Qone', (hH'Iff Qone').mpr ⟨Q.one, hH.one_mem, rfl⟩,
          hRawQ'.2.2.1 Qone' hRawQ'.1⟩
      · intro p hpF q hqQP' hpq
        obtain ⟨hpQP', y, hyH', hyp⟩ := ZFSet.mem_sep.mp hpF
        have hyQP' : y ∈ QP' := by
          obtain ⟨q₀, hq₀H, rfl⟩ := (hH'Iff y).mp hyH'
          exact (hLiftMemIff q₀ (hTransMG Q.P_mem (hH.subset hq₀H)) Q.P Q.P_mem).mpr
            (hH.subset hq₀H)
        exact ZFSet.mem_sep.mpr
          ⟨hqQP', y, hyH', hRawQ'.2.2.2.1 y hyQP' p hpQP' q hqQP' hyp hpq⟩
      · intro p₁ hp₁ p₂ hp₂
        obtain ⟨hp₁P, y₁, hy₁H', hy₁p₁⟩ := ZFSet.mem_sep.mp hp₁
        obtain ⟨hp₂P, y₂, hy₂H', hy₂p₂⟩ := ZFSet.mem_sep.mp hp₂
        obtain ⟨q₁, hq₁H, rfl⟩ := (hH'Iff y₁).mp hy₁H'
        obtain ⟨q₂, hq₂H, rfl⟩ := (hH'Iff y₂).mp hy₂H'
        obtain ⟨r, hrH, hrq₁, hrq₂⟩ := hH.directed hq₁H hq₂H
        have hrMG := hTransMG Q.P_mem (hH.subset hrH)
        have hq₁MG := hTransMG Q.P_mem (hH.subset hq₁H)
        have hq₂MG := hTransMG Q.P_mem (hH.subset hq₂H)
        have hrP' : liftEmb r ∈ QP' :=
          (hLiftMemIff r hrMG Q.P Q.P_mem).mpr (hH.subset hrH)
        have hrq₁' : ZFSet.pair (liftEmb r) (liftEmb q₁) ∈ Qle' :=
          hLiftPair r hrMG q₁ hq₁MG ▸
            (hLiftMemIff _ (TransitiveModel.pair_mem hrMG hq₁MG) Q.le Q.le_mem).mpr hrq₁
        have hrq₂' : ZFSet.pair (liftEmb r) (liftEmb q₂) ∈ Qle' :=
          hLiftPair r hrMG q₂ hq₂MG ▸
            (hLiftMemIff _ (TransitiveModel.pair_mem hrMG hq₂MG) Q.le Q.le_mem).mpr hrq₂
        have hq₁P' : liftEmb q₁ ∈ QP' := (hLiftMemIff q₁ hq₁MG Q.P Q.P_mem).mpr (hH.subset hq₁H)
        have hq₂P' : liftEmb q₂ ∈ QP' := (hLiftMemIff q₂ hq₂MG Q.P Q.P_mem).mpr (hH.subset hq₂H)
        have hrF : liftEmb r ∈ F := ZFSet.mem_sep.mpr ⟨hrP', liftEmb r,
          (hH'Iff _).mpr ⟨r, hrH, rfl⟩, hRawQ'.2.2.1 _ hrP'⟩
        exact ⟨liftEmb r, hrF, hRawQ'.2.2.2.1 _ hrP' _ hq₁P' _ hp₁P hrq₁' hy₁p₁,
          hRawQ'.2.2.2.1 _ hrP' _ hq₂P' _ hp₂P hrq₂' hy₂p₂⟩
      · intro D' hD'
        obtain ⟨ξ, hξ, hξD'⟩ := hjgSurj.2 D' hD'
        have hξMG := hTransMG aleph1In_mem hξ
        have hDMG' : apply g ξ ∈ 𝒟 := apply_mem_codomain hgFunc hξ
        have hDMemMG := hTransMG h𝒟MG hDMG'
        have hD'Eq : D' = liftEmb (apply g ξ) := by
          have hgApp := pair_apply_mem (isFunction_of_isFunc hgFunc)
            ((dom_eq_of_isFunc hgFunc).symm ▸ hξ)
          have hjApp : ZFSet.pair ξ (liftEmb (apply g ξ)) ∈ liftEmb g := by
            have h1 := (hLiftMemIff _ (TransitiveModel.pair_mem hξMG hDMemMG) g hgMG).mpr hgApp
            rwa [hLiftPair ξ hξMG (apply g ξ) hDMemMG, hLiftξ ξ hξ] at h1
          exact (isFunction_of_isFunc hjgSurj.1).2 ξ D' (liftEmb (apply g ξ)) hξD' hjApp
        obtain ⟨q, hqH, hqD⟩ :=
          hH.meets_dense (apply g ξ) hDMemMG (h𝒟Dense (apply g ξ) hDMG')
        have hqMG := hTransMG Q.P_mem (hH.subset hqH)
        have hqP' : liftEmb q ∈ QP' := (hLiftMemIff q hqMG Q.P Q.P_mem).mpr (hH.subset hqH)
        have hqF : liftEmb q ∈ F := ZFSet.mem_sep.mpr ⟨hqP', liftEmb q,
          (hH'Iff _).mpr ⟨q, hqH, rfl⟩, hRawQ'.2.2.1 _ hqP'⟩
        exact ⟨liftEmb q, hqF, hD'Eq.symm ▸ (hLiftMemIff q hqMG (apply g ξ) hDMemMG).mpr hqD⟩
    -- Reflect `existsMeetingFilterF` back to `MG` by elementarity of `liftEmb`!
    have hRealMG := (hLiftElem ZFFormula.existsMeetingFilterF
      (envCons Q.P (envCons Q.le (envCons Q.one (envCons 𝒟 (fun _ => ∅)))))
      (fun | 0 => Q.P_mem | 1 => Q.le_mem | 2 => Q.one_mem | 3 => h𝒟MG
           | _ + 4 => TransitiveModel.empty_mem MG)).mpr hRealN
    exact (realize_existsMeetingFilterF Q.P_mem Q.le_mem h𝒟MG).mp hRealMG

end UltrapowerAndPFAReflection

/-! ## Section 5: Cardinal Arithmetic in Model 12 -/

section Model12Cardinals

/-! ### Part 5A: `Col(ω₁, B)` and Collapsing All Ordinals `< κ` to `ω₁` -/

/-- The `σ`-closed forcing poset `Col(ω₁, B)` of countable partial functions `ω₁^M ⇀ B`, ordered
by reverse inclusion (`p ≤ q ↔ q ⊆ p`) with top element `∅`. -/
def collOmega1Poset (M : Set ZFSet.{u}) [TransitiveModel M]
    (B : ZFSet.{u}) (hBM : B ∈ M) : ForcingPoset M where
  P := cntPartialFunsIn M (aleph1In M) B
  le := ZFSet.sep (fun pr =>
      ∃ p ∈ cntPartialFunsIn M (aleph1In M) B,
      ∃ q ∈ cntPartialFunsIn M (aleph1In M) B,
        pr = ZFSet.pair p q ∧ q ⊆ p)
    (ZFSet.prod (cntPartialFunsIn M (aleph1In M) B) (cntPartialFunsIn M (aleph1In M) B))
  one := ∅
  P_mem := cntPartialFunsIn_mem aleph1In_mem hBM
  le_mem := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hPM : cntPartialFunsIn M (aleph1In M) B ∈ M := cntPartialFunsIn_mem aleph1In_mem hBM
    have hP : Definable1 M (fun pr =>
        ∃ p ∈ cntPartialFunsIn M (aleph1In M) B,
        ∃ q ∈ cntPartialFunsIn M (aleph1In M) B,
          pr = ZFSet.pair p q ∧ q ⊆ p) :=
      (Delta0Pred.bex_const hTrans hPM
        (Delta0Pred.bex_const hTrans hPM
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            (Delta0Pred.subset hTrans hNe 0 1)))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hPM hPM)
  one_mem := TransitiveModel.empty_mem M
  one_mem_P := by
    rw [mem_cntPartialFunsIn aleph1In_mem hBM]
    refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩, ?_⟩
    have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp [mem_dom]
    rw [hdom0]; exact isCountableIn_empty
  le_subset := ZFSet.sep_subset
  le_refl := fun p hp =>
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, p, hp, p, hp, rfl, fun _ h => h⟩
  le_trans := fun p q r hpq hqr => by
    obtain ⟨_, p', hp', q', _, heq1, hsub1⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq1
    obtain ⟨_, q'', _, r', hr', heq2, hsub2⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq2
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp', hr'⟩, p, hp', r, hr', rfl,
      fun x hx => hsub1 (hsub2 hx)⟩
  le_one := fun p hp => by
    have h0 : (∅ : ZFSet.{u}) ∈ cntPartialFunsIn M (aleph1In M) B := by
      rw [mem_cntPartialFunsIn aleph1In_mem hBM]
      refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
        ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩,
        ?_⟩
      have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp [mem_dom]
      rw [hdom0]; exact isCountableIn_empty
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, h0⟩, p, hp, ∅, h0, rfl,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩

theorem mem_collOmega1Poset_P {M : Set ZFSet.{u}} [TransitiveModel M]
    {B p : ZFSet.{u}} (hBM : B ∈ M) :
    p ∈ (collOmega1Poset M B hBM).P ↔
      p ∈ M ∧ p ⊆ ZFSet.prod (aleph1In M) B ∧ IsFunction p ∧ IsCountableIn M (dom p) :=
  mem_cntPartialFunsIn aleph1In_mem hBM

theorem collOmega1Poset_le_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {B p q : ZFSet.{u}} (hBM : B ∈ M) :
    (collOmega1Poset M B hBM).Le p q ↔
      p ∈ (collOmega1Poset M B hBM).P ∧ q ∈ (collOmega1Poset M B hBM).P ∧ q ⊆ p := by
  change ZFSet.pair p q ∈ (collOmega1Poset M B hBM).le ↔ _
  dsimp only [collOmega1Poset]
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hp, hq⟩, p', _, q', _, heq, hsub⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨hp, hq, hsub⟩
  · rintro ⟨hp, hq, hsub⟩
    exact ⟨⟨hp, hq⟩, p, hp, q, hq, rfl, hsub⟩

/-- `collOmega1Poset M B hBM` is `σ`-closed in `M` (hence proper). -/
theorem collOmega1Poset_isSigmaClosed {M : Set ZFSet.{u}} [TransitiveModel M]
    {B : ZFSet.{u}} (hBM : B ∈ M) : IsSigmaClosed M (collOmega1Poset M B hBM) := by
  intro s hsM hsFunc hdesc
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hsFn := isFunction_of_isFunc hsFunc
  have hsDom := dom_eq_of_isFunc hsFunc
  have hmono : ∀ m n : ℕ, n ≤ m → apply s (zfNat.{u} n) ⊆ apply s (zfNat.{u} m) := by
    intro m; induction m with
    | zero => intro n hn; have h0 : n = 0 := (by omega); rw [h0]
    | succ m ih =>
      intro n hn
      rcases Nat.eq_or_lt_of_le hn with rfl | hlt
      · exact fun _ h => h
      · exact fun x hx => ((collOmega1Poset_le_iff hBM).mp (hdesc m)).2.2
          (ih n (Nat.lt_succ_iff.mp hlt) hx)
  let q := ZFSet.sUnion (ran s)
  have hqM : q ∈ M := TransitiveModel.sUnion_mem (ran_mem hsM)
  have hranP : ∀ p ∈ ran s, p ∈ (collOmega1Poset M B hBM).P := fun p hp => by
    obtain ⟨w, hwp⟩ := mem_ran.mp hp; exact (ZFSet.pair_mem_prod.mp (hsFunc.1 hwp)).2
  have hqsub : q ⊆ ZFSet.prod (aleph1In M) B := fun z hz => by
    obtain ⟨p, hp, hzp⟩ := ZFSet.mem_sUnion.mp hz
    exact ((mem_collOmega1Poset_P hBM).mp (hranP p hp)).2.1 hzp
  have hqFn : IsFunction q := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨p, hp, hzp⟩ := ZFSet.mem_sUnion.mp hz
      exact ((mem_collOmega1Poset_P hBM).mp (hranP p hp)).2.2.1.1 z hzp
    · obtain ⟨p₁, hp₁, h1'⟩ := ZFSet.mem_sUnion.mp h1
      obtain ⟨p₂, hp₂, h2'⟩ := ZFSet.mem_sUnion.mp h2
      obtain ⟨w₁, hw₁⟩ := mem_ran.mp hp₁
      obtain ⟨w₂, hw₂⟩ := mem_ran.mp hp₂
      obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp (hsDom ▸ mem_dom.mpr ⟨p₁, hw₁⟩)
      obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp (hsDom ▸ mem_dom.mpr ⟨p₂, hw₂⟩)
      let m := max n₁ n₂
      have h1m : ZFSet.pair a b₁ ∈ apply s (zfNat.{u} m) :=
        hmono m n₁ (Nat.le_max_left n₁ n₂) ((apply_eq_of_mem hsFn hw₁) ▸ h1')
      have h2m : ZFSet.pair a b₂ ∈ apply s (zfNat.{u} m) :=
        hmono m n₂ (Nat.le_max_right n₁ n₂) ((apply_eq_of_mem hsFn hw₂) ▸ h2')
      exact ((mem_collOmega1Poset_P hBM).mp
        (apply_mem_codomain hsFunc (zfNat_mem_omega m))).2.2.1.2 a b₁ b₂ h1m h2m
  have hDomStepDef : Definable2 M (fun n d =>
      ∃ p ∈ ran s, ZFSet.pair n p ∈ s ∧ d = dom p) :=
    (Delta0Pred.bex_const hTrans (ran_mem hsM)
      ((Delta0Pred.pair_mem_const hTrans hNe hsM 1 0).and
        (Delta0Pred.isDom hTrans hNe 0 2))).toDefinable
  let domAt : ZFSet.{u} → ZFSet.{u} := fun n =>
    open Classical in if n ∈ ZFSet.omega then dom (apply s n) else ∅
  have hDomAtDef : Definable2 M (fun n d => d = domAt n) := by
    have hD : Definable2 M (fun n d =>
        (n ∈ ZFSet.omega ∧ ∃ p ∈ ran s, ZFSet.pair n p ∈ s ∧ d = dom p) ∨
        (n ∉ ZFSet.omega ∧ d = ∅)) :=
      ((Delta0Pred.mem_const hW 0).toDefinable.and hDomStepDef).or
        (((Delta0Pred.mem_const hW 0).not.and (Delta0Pred.isEmpty hTrans hNe 1)).toDefinable)
    refine hD.of_iff fun ρ _ => ?_
    dsimp only [domAt]
    by_cases hn : ρ 0 ∈ ZFSet.omega
    · simp only [hn, ↓reduceIte, not_true_eq_false, false_and, or_false, true_and]
      refine ⟨fun ⟨p, _, hnp, hd⟩ => by rw [hd, apply_eq_of_mem hsFn hnp], fun hd => ?_⟩
      have hpair := pair_apply_mem hsFn (hsDom ▸ hn)
      exact ⟨apply s (ρ 0), mem_ran.mpr ⟨ρ 0, hpair⟩, hpair, hd⟩
    · simp [hn]
  obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ := mkFuncIn_mem hW (fun n hn => by
    dsimp only [domAt]; split_ifs; exact dom_mem (apply_mem hsM (hTrans hW hn))) hDomAtDef
  have hdomq : dom q = ZFSet.sUnion (ran F) := by
    ext x; rw [mem_dom, ZFSet.mem_sUnion]; constructor
    · rintro ⟨y, hxy⟩
      obtain ⟨p, hp, hxyp⟩ := ZFSet.mem_sUnion.mp hxy
      obtain ⟨n, hnp⟩ := mem_ran.mp hp
      have hnw : n ∈ ZFSet.omega := hsDom ▸ mem_dom.mpr ⟨p, hnp⟩
      refine ⟨apply F n, mem_ran.mpr ⟨n, pair_apply_mem hFFn (hFdom ▸ hnw)⟩, ?_⟩
      rw [hFapp n hnw]; dsimp only [domAt]; split_ifs
      exact mem_dom.mpr ⟨y, (apply_eq_of_mem hsFn hnp) ▸ hxyp⟩
    · rintro ⟨d, hdran, hxd⟩
      obtain ⟨n, hnd⟩ := mem_ran.mp hdran
      have hnw : n ∈ ZFSet.omega := hFdom ▸ mem_dom.mpr ⟨d, hnd⟩
      have hdeq : d = dom (apply s n) := by
        have := (apply_eq_of_mem hFFn hnd).symm.trans (hFapp n hnw)
        dsimp only [domAt] at this; split_ifs at this; exact this
      obtain ⟨y, hxy⟩ := mem_dom.mp (hdeq ▸ hxd)
      exact ⟨y, ZFSet.mem_sUnion.mpr ⟨apply s n,
        mem_ran.mpr ⟨n, pair_apply_mem hsFn (hsDom ▸ hnw)⟩, hxy⟩⟩
  have hdomCnt : IsCountableIn M (dom q) := by
    rw [hdomq]
    refine hasInjectionIn_sUnion_of_indexed_countable hW hasInjectionIn_omega_prod_omega
      hFM hFFn hFdom fun n hn => ?_
    rw [hFapp n hn]; dsimp only [domAt]; split_ifs
    exact ((mem_collOmega1Poset_P hBM).mp (apply_mem_codomain hsFunc hn)).2.2.2
  have hqP : q ∈ (collOmega1Poset M B hBM).P :=
    (mem_collOmega1Poset_P hBM).mpr ⟨hqM, hqsub, hqFn, hdomCnt⟩
  exact ⟨q, hqP, fun n => (collOmega1Poset_le_iff hBM).mpr
    ⟨hqP, apply_mem_codomain hsFunc (zfNat_mem_omega n), fun z hz =>
      ZFSet.mem_sUnion.mpr ⟨apply s (zfNat.{u} n),
        mem_ran.mpr ⟨zfNat.{u} n, pair_apply_mem hsFn (hsDom ▸ zfNat_mem_omega n)⟩, hz⟩⟩⟩

/-- For every `y ∈ B`, the set of conditions in `collOmega1Poset M B hBM` containing `y` in their
range is in `M` and dense. -/
private theorem collOmega1Poset_dense_ran {M : Set ZFSet.{u}} [TransitiveModel M]
    {B y : ZFSet.{u}} (hBM : B ∈ M) (hyB : y ∈ B) :
    let D := ZFSet.sep (fun p => ∃ α ∈ aleph1In M, ZFSet.pair α y ∈ p)
      (collOmega1Poset M B hBM).P
    D ∈ M ∧ (collOmega1Poset M B hBM).IsDense D := by
  intro D
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hyM : y ∈ M := hTrans hBM hyB
  have hDM : D ∈ M := by
    have hP : Definable1 M (fun p => ∃ α ∈ aleph1In M, ZFSet.pair α y ∈ p) :=
      (Delta0Pred.bex_const hTrans aleph1In_mem
        ((Delta0Pred.pair_mem hTrans hNe 1 0 2).spec hyM)).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP (collOmega1Poset M B hBM).P_mem
  refine ⟨hDM, fun p hpP => ?_⟩
  obtain ⟨hpM, hpsub, hpFn, hpCnt⟩ := (mem_collOmega1Poset_P hBM).mp hpP
  have hex : ∃ α ∈ aleph1In M, α ∉ dom p := by
    by_contra hno; push Not at hno
    exact not_isCountableIn_aleph1In (isCountableIn_of_hasInjectionIn aleph1In_mem (dom_mem hpM)
      (hasInjectionIn_of_subset aleph1In_mem hno) hpCnt)
  obtain ⟨α, hα1, hαdom⟩ := hex
  have hαM : α ∈ M := hTrans aleph1In_mem hα1
  let q := insert (ZFSet.pair α y) p
  have hqM : q ∈ M := TransitiveModel.insert_mem (TransitiveModel.pair_mem hαM hyM) hpM
  have hqFn : IsFunction q := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | h'
      · exact ⟨α, y, rfl⟩
      · exact hpFn.1 z h'
    · rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1' <;>
        rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2'
      · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'; exact (hαdom (mem_dom.mpr ⟨b₂, h2'⟩)).elim
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'; exact (hαdom (mem_dom.mpr ⟨b₁, h1'⟩)).elim
      · exact hpFn.2 a b₁ b₂ h1' h2'
  have hdomq : dom q = insert α (dom p) := by
    ext z; simp only [mem_dom, q, ZFSet.mem_insert_iff, ZFSet.pair_inj]
    exact ⟨fun ⟨v, h⟩ => h.elim (fun ⟨h1, _⟩ => Or.inl h1) (fun hp => Or.inr ⟨v, hp⟩),
      fun h => h.elim (fun h1 => ⟨y, Or.inl ⟨h1, rfl⟩⟩) (fun ⟨v, hp⟩ => ⟨v, Or.inr hp⟩)⟩
  have hqP : q ∈ (collOmega1Poset M B hBM).P := by
    rw [mem_collOmega1Poset_P hBM]
    refine ⟨hqM, fun z hz => ?_, hqFn, hdomq ▸ isCountableIn_insert hαM (dom_mem hpM) hpCnt⟩
    rcases ZFSet.mem_insert_iff.mp hz with rfl | h'
    · exact ZFSet.pair_mem_prod.mpr ⟨hα1, hyB⟩
    · exact hpsub h'
  exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, α, hα1, ZFSet.mem_insert _ _⟩,
    (collOmega1Poset_le_iff hBM).mpr ⟨hqP, hpP, fun z hz => ZFSet.mem_insert_of_mem _ hz⟩⟩

/-- **Collapsing Every Ordinal `< κ` to `ω₁`**: in Model 12, every `μ ∈ κ` injects into
`ω₁^{M[G_κ]}` (proved by applying Baumgartner's master reflection lemma `pfa_reflection_lemma` to
the `σ`-closed collapse poset `Col(ω₁, μ)`). -/
theorem pfaIter_collapses_lt_kappa (M : CTM.{u}) {κ f μ : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfLaver : IsLaverFunctionIn M.carrier κ f)
    {G_κ : Set ZFSet.{u}}
    (hG_κ : IsGeneric (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) G_κ)
    (hμκ : μ ∈ κ) :
    HasInjectionIn (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier
      μ (aleph1In (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier) := by
  have : TransitiveModel M.carrier := M.model
  have hκM := hSC.1; have hκOrd := hSC.2.2.1.1.1
  let Pκ := pfaIterPoset M hκM hκOrd hfLaver.1
  let MG := (M.extend Pκ hG_κ).carrier
  have : TransitiveModel MG := (M.extend Pκ hG_κ).model
  have hTransMG := TransitiveModel.trans (M := MG)
  rcases ZFSet.eq_empty_or_nonempty μ with rfl | ⟨y₀, hy₀⟩
  · exact ⟨∅, TransitiveModel.empty_mem MG,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  · have hμM : μ ∈ M.carrier := TransitiveModel.trans hκM hμκ
    have hμMG : μ ∈ MG := subset_genericExtension Pκ hG_κ.one_mem hμM
    let Q := collOmega1Poset MG μ hμMG
    have hQProp : IsProperIn MG Q :=
      isProperIn_of_isSigmaClosed Q (collOmega1Poset_isSigmaClosed hμMG)
    obtain ⟨N_ext, liftEmb, H, H', hLiftMem, hLiftElem, hLiftFix, hH, hH'N, hH'Iff⟩ :=
      pfa_reflection_lemma M hSC hfLaver hG_κ Q hQProp
    have : TransitiveModel N_ext.carrier := N_ext.model
    have hTransN := TransitiveModel.trans (M := N_ext.carrier)
    have hLiftMemIff : ∀ a ∈ MG, ∀ b ∈ MG, liftEmb a ∈ liftEmb b ↔ a ∈ b := fun a ha b hb =>
      (hLiftElem (.mem 0 1) (envCons a (envCons b (fun _ => ∅)))
        (fun | 0 => ha | 1 => hb | _ + 2 => TransitiveModel.empty_mem MG)).symm
    have hLiftPair : ∀ a ∈ MG, ∀ b ∈ MG, liftEmb (ZFSet.pair a b) =
        ZFSet.pair (liftEmb a) (liftEmb b) := fun a ha b hb =>
      (ZFFormula.realize_isPair hTransN (hLiftMem _ (TransitiveModel.pair_mem ha hb))).mp
        ((hLiftElem (ZFFormula.isPair 0 1 2)
          (envCons a (envCons b (envCons (ZFSet.pair a b) (fun _ => ∅))))
          (fun | 0 => ha | 1 => hb | 2 => TransitiveModel.pair_mem ha hb
               | _ + 3 => TransitiveModel.empty_mem MG)).mp
          ((ZFFormula.realize_isPair hTransMG (TransitiveModel.pair_mem ha hb)).mpr rfl))
    have hLiftSub : ∀ a ∈ MG, ∀ b ∈ MG, a ⊆ b → liftEmb a ⊆ liftEmb b := fun a ha b hb hab => by
      have hR := (hLiftElem (ZFFormula.ball 0 (.mem 0 2)) (envCons a (envCons b (fun _ => ∅)))
        (fun | 0 => ha | 1 => hb | _ + 2 => TransitiveModel.empty_mem MG)).mp (by
          rw [realize_ball_of_transitive hTransMG ha]; exact fun z hz => hab hz)
      rw [realize_ball_of_transitive hTransN (hLiftMem _ ha)] at hR; exact hR
    have hω₁Eq : aleph1In MG = aleph1In M.carrier :=
      pfaIterPoset_preserves_aleph1 M hκM hκOrd hfLaver.1 hG_κ
    have hω₁κ : aleph1In MG ∈ κ := hω₁Eq ▸ aleph1In_mem_of_isSupercompactIn hSC
    have hLiftω₁ : liftEmb (aleph1In MG) = aleph1In MG :=
      hLiftFix _ ((mem_vStageIn_iff hκM hκOrd).mpr
        ⟨hω₁Eq ▸ aleph1In_mem, ZFSet.rank_lt_of_mem hω₁κ⟩)
    have hLiftμ : liftEmb μ = μ :=
      hLiftFix _ ((mem_vStageIn_iff hκM hκOrd).mpr ⟨hμM, ZFSet.rank_lt_of_mem hμκ⟩)
    have hLiftElemFix : ∀ x ∈ κ, liftEmb x = x := fun x hx =>
      hLiftFix _ ((mem_vStageIn_iff hκM hκOrd).mpr
        ⟨TransitiveModel.trans hκM hx, ZFSet.rank_lt_of_mem hx⟩)
    have hω₁N : aleph1In MG ∈ N_ext.carrier := hLiftω₁ ▸ hLiftMem _ aleph1In_mem
    have hμN : μ ∈ N_ext.carrier := hLiftμ ▸ hLiftMem _ hμMG
    -- `g := ⋃₀ H' ∈ N_ext` is a partial function `ω₁ ⇀ μ` whose range covers `μ`!
    let g := ZFSet.sUnion H'
    have hgN : g ∈ N_ext.carrier := TransitiveModel.sUnion_mem hH'N
    have hLiftQFunc : ∀ q ∈ H, IsFunction (liftEmb q) ∧
        liftEmb q ⊆ ZFSet.prod (aleph1In MG) μ := fun q hqH => by
      obtain ⟨hqMG, hqSub, hqFn, _⟩ := (mem_collOmega1Poset_P hμMG).mp (hH.subset hqH)
      have hqDomSub : dom q ⊆ aleph1In MG := fun α hα => by
        obtain ⟨y, hαy⟩ := mem_dom.mp hα; exact (ZFSet.pair_mem_prod.mp (hqSub hαy)).1
      have hqFunc : ZFSet.IsFunc (dom q) μ q :=
        ⟨fun pr hpr => by
          obtain ⟨α, _, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hqSub hpr)
          exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨y, hpr⟩, hy⟩,
         fun α hα => by
          obtain ⟨y, hαy⟩ := mem_dom.mp hα
          exact ⟨y, hαy, fun y' hαy' => hqFn.2 α y' y hαy' hαy⟩⟩
      have hjFunc : ZFSet.IsFunc (liftEmb (dom q)) μ (liftEmb q) := by
        have hR := (hLiftElem (ZFFormula.isFunc 0 1 2)
          (envCons (dom q) (envCons μ (envCons q (fun _ => ∅))))
          (fun | 0 => dom_mem hqMG | 1 => hμMG | 2 => hqMG
               | _ + 3 => TransitiveModel.empty_mem MG)).mp
          ((ZFFormula.realize_isFunc hTransMG (dom_mem hqMG) hμMG hqMG).mpr hqFunc)
        rw [ZFFormula.realize_isFunc hTransN (hLiftMem _ (dom_mem hqMG))
          (hLiftMem _ hμMG) (hLiftMem _ hqMG)] at hR
        simpa [hLiftμ] using hR
      have hjDomSub : liftEmb (dom q) ⊆ aleph1In MG :=
        hLiftω₁ ▸ hLiftSub _ (dom_mem hqMG) _ aleph1In_mem hqDomSub
      exact ⟨isFunction_of_isFunc hjFunc, fun z hz => by
        obtain ⟨α, hα, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hjFunc.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hjDomSub hα, hy⟩⟩
    have hgSub : g ⊆ ZFSet.prod (aleph1In MG) μ := fun z hz => by
      obtain ⟨s, hsH', hzs⟩ := ZFSet.mem_sUnion.mp hz
      obtain ⟨q, hqH, rfl⟩ := (hH'Iff s).mp hsH'
      exact (hLiftQFunc q hqH).2 hzs
    have hgFn : IsFunction g := by
      refine ⟨fun z hz => by
        obtain ⟨α, _, y, _, rfl⟩ := ZFSet.mem_prod.mp (hgSub hz); exact ⟨α, y, rfl⟩,
       fun α y₁ y₂ h1 h2 => ?_⟩
      obtain ⟨s₁, hs₁, h1'⟩ := ZFSet.mem_sUnion.mp h1
      obtain ⟨s₂, hs₂, h2'⟩ := ZFSet.mem_sUnion.mp h2
      obtain ⟨q₁, hq₁H, rfl⟩ := (hH'Iff s₁).mp hs₁
      obtain ⟨q₂, hq₂H, rfl⟩ := (hH'Iff s₂).mp hs₂
      obtain ⟨q, hqH, hqq₁, hqq₂⟩ := hH.directed hq₁H hq₂H
      have hq₁q := ((collOmega1Poset_le_iff hμMG).mp hqq₁).2.2
      have hq₂q := ((collOmega1Poset_le_iff hμMG).mp hqq₂).2.2
      have hqMG := hTransMG Q.P_mem (hH.subset hqH)
      exact (hLiftQFunc q hqH).1.2 α y₁ y₂
        (hLiftSub q₁ (hTransMG Q.P_mem (hH.subset hq₁H)) q hqMG hq₁q h1')
        (hLiftSub q₂ (hTransMG Q.P_mem (hH.subset hq₂H)) q hqMG hq₂q h2')
    have hgSurj : ∀ y ∈ μ, ∃ α ∈ aleph1In MG, ZFSet.pair α y ∈ g := fun y hy => by
      obtain ⟨hDyMG, hDyDense⟩ := collOmega1Poset_dense_ran hμMG hy
      obtain ⟨q, hqH, hqDy⟩ := hH.meets_dense _ hDyMG hDyDense
      obtain ⟨_, α, hα1, hαyq⟩ := ZFSet.mem_sep.mp hqDy
      have hαMG := hTransMG aleph1In_mem hα1; have hyMG := hTransMG hμMG hy
      have hLiftα : liftEmb α = α := hLiftElemFix α (hκOrd.isTransitive _ hω₁κ hα1)
      have hLifty : liftEmb y = y := hLiftElemFix y (hκOrd.isTransitive _ hμκ hy)
      have hInLift : ZFSet.pair α y ∈ liftEmb q := by
        have h1 := (hLiftMemIff _ (TransitiveModel.pair_mem hαMG hyMG) q
          (hTransMG Q.P_mem (hH.subset hqH))).mpr hαyq
        rwa [hLiftPair α hαMG y hyMG, hLiftα, hLifty] at h1
      exact ⟨α, hα1, ZFSet.mem_sUnion.mpr ⟨liftEmb q, (hH'Iff _).mpr ⟨q, hqH, rfl⟩, hInLift⟩⟩
    -- Extend `g` to a total surjection `gTot : ω₁ ↠ μ` in `N_ext`!
    let pad := ZFSet.sep (fun pr => ∃ α ∈ aleph1In MG,
        (¬ ∃ y ∈ μ, ZFSet.pair α y ∈ g) ∧ pr = ZFSet.pair α y₀) (ZFSet.prod (aleph1In MG) μ)
    have hpadN : pad ∈ N_ext.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ α ∈ ρ 1,
          (¬ ∃ y ∈ ρ 2, ZFSet.pair α y ∈ ρ 3) ∧ ρ 0 = ZFSet.pair α (ρ 4)) :=
        PureDelta0.bex 1
          (((PureDelta0.bex 3 (PureDelta0.pair_mem 1 0 5)).not).and (PureDelta0.isPair 0 5 1))
      have hD := hRaw.toDefinable1 (M := N_ext.carrier) [aleph1In MG, μ, g, y₀] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hω₁N
        · exact hμN
        · exact hgN
        · exact hTransN hμN hy₀)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.prod_mem hω₁N hμN)
    let gTot := g ∪ pad
    have hgTotN : gTot ∈ N_ext.carrier := TransitiveModel.union_mem hgN hpadN
    have hgTotFunc : ZFSet.IsFunc (aleph1In MG) μ gTot := by
      refine ⟨fun z hz => (ZFSet.mem_union.mp hz).elim (fun h => hgSub h)
        (fun h => (ZFSet.mem_sep.mp h).1), fun α hα => ?_⟩
      by_cases hIn : ∃ y ∈ μ, ZFSet.pair α y ∈ g
      · obtain ⟨y, hy, hαy⟩ := hIn
        refine ⟨y, ZFSet.mem_union.mpr (Or.inl hαy), fun y' hαy' => ?_⟩
        rcases ZFSet.mem_union.mp hαy' with h1 | h2
        · exact hgFn.2 α y' y h1 hαy
        · obtain ⟨_, α', _, hNot, hEq⟩ := ZFSet.mem_sep.mp h2
          obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq
          exact (hNot ⟨y, hy, hαy⟩).elim
      · refine ⟨y₀, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hy₀⟩, α, hα, hIn, rfl⟩)), fun y' hαy' => ?_⟩
        rcases ZFSet.mem_union.mp hαy' with h1 | h2
        · exact (hIn ⟨y', (ZFSet.pair_mem_prod.mp (hgSub h1)).2, h1⟩).elim
        · obtain ⟨_, α', _, _, hEq⟩ := ZFSet.mem_sep.mp h2
          exact (ZFSet.pair_inj.mp hEq).2
    have hInjN : HasInjectionIn N_ext.carrier μ (aleph1In MG) :=
      hasInjectionIn_of_hasSurjectionIn hμN hω₁N ⟨gTot, hgTotN, hgTotFunc,
        fun y hy => let ⟨α, hα, hαy⟩ := hgSurj y hy; ⟨α, hα, ZFSet.mem_union.mpr (Or.inl hαy)⟩⟩
    -- Reflect `∃ e, IsInjection μ ω₁ e` back to `MG` via `hLiftElem`!
    obtain ⟨eN, heNN, heNInj⟩ := hInjN
    have hRealN : Realize N_ext.carrier (.ex (ZFFormula.isInjectionF 1 2 0))
        (liftEmb ∘ envCons μ (envCons (aleph1In MG) (fun _ => ∅))) := by
      rw [realize_ex]
      refine ⟨eN, heNN, (realize_isInjectionF hTransN
        (by simpa [hLiftμ] using hμN) (by simpa [hLiftω₁] using hω₁N) heNN).mpr ?_⟩
      simpa [hLiftμ, hLiftω₁] using heNInj
    have hRealMG := (hLiftElem (.ex (ZFFormula.isInjectionF 1 2 0))
      (envCons μ (envCons (aleph1In MG) (fun _ => ∅)))
      (fun | 0 => hμMG | 1 => aleph1In_mem | _ + 2 => TransitiveModel.empty_mem MG)).mpr hRealN
    rw [realize_ex] at hRealMG
    obtain ⟨eMG, heMG, hInjMG⟩ := hRealMG
    exact ⟨eMG, heMG, (realize_isInjectionF hTransMG hμMG aleph1In_mem heMG).mp hInjMG⟩

/-- **`ℵ₂^{M[G_κ]} = κ`**: since `P_κ` preserves `ω₁` and all cardinals `≥ κ` while collapsing
every ordinal `< κ` to `ω₁`, the supercompact cardinal `κ` becomes `ℵ₂` in Model 12! -/
theorem pfaIter_aleph2_eq_kappa (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfLaver : IsLaverFunctionIn M.carrier κ f)
    {G_κ : Set ZFSet.{u}}
    (hG_κ : IsGeneric (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) G_κ) :
    aleph2In (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier = κ := by
  have : TransitiveModel M.carrier := M.model
  have hκM := hSC.1; have hWκ := hSC.2.1; have hκReg := hSC.2.2.1; have hκOrd := hκReg.1.1
  let Pκ := pfaIterPoset M hκM hκOrd hfLaver.1
  let MG := (M.extend Pκ hG_κ).carrier
  have : TransitiveModel MG := (M.extend Pκ hG_κ).model
  have hω₁Eq : aleph1In MG = aleph1In M.carrier :=
    pfaIterPoset_preserves_aleph1 M hκM hκOrd hfLaver.1 hG_κ
  have hω₁κ : aleph1In MG ∈ κ := hω₁Eq ▸ aleph1In_mem_of_isSupercompactIn hSC
  have hκCardMG : IsCardinalIn MG κ :=
    hasKappaCC_preserves_cardinals_ge M Pκ hκM hκReg hWκ
      (pfaIterPoset_hasKappaCC M hSC hfLaver.1 hfLaver.2.1) hG_κ hκM hκReg.1 (fun _ h => h)
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In (M := MG)) hκOrd with hlt | heq | hgt
  · exact (not_hasInjectionIn_cardSuccIn (M := MG) aleph1In_mem
      (pfaIter_collapses_lt_kappa M hSC hfLaver hG_κ hlt)).elim
  · exact heq
  · exact (hκCardMG.2 (aleph1In MG) hω₁κ
      (hasInjectionIn_of_mem_cardSuccIn (M := MG) aleph1In_mem hgt)).elim

/-! ### Part 5B: Nice-Antichain-Name Cardinal Bounds (`𝔠 = 2^{ℵ₁} = ℵ₂` and `2^𝔠 ≤ ℵ₃`) -/

/-- For any `κ`-cc forcing poset of size `≤ κ` in a model where `κ` is supercompact (hence strongly
inaccessible), `|antichainsIn M poset|^M ≤ κ`. -/
private theorem hasInjectionIn_antichainsIn_of_hasKappaCC {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hSC : IsSupercompactIn M κ) (poset : ForcingPoset M)
    (hKcc : HasKappaCC M poset κ) (hPInj : HasInjectionIn M poset.P κ) :
    HasInjectionIn M (antichainsIn M poset) κ := by
  have hκM := hSC.1; have hWκ := hSC.2.1; have hκReg := hSC.2.2.1; have hκOrd := hκReg.1.1
  have hWκSub : ZFSet.omega.{u} ⊆ κ := hκOrd.isTransitive _ hWκ
  have hSI := isStronglyInaccessibleIn_of_isSupercompactIn hSC
  have hAntM := antichainsIn_mem poset
  -- Bounded subsets of `κ`: `U = ⋃_{γ ∈ κ} 𝒫^M(γ)` has size `≤ κ` in `M`.
  let U := ZFSet.sep (fun s => ∃ γ ∈ κ, s ⊆ γ) (TransitiveModel.powersetIn M κ)
  have hUM : U ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ γ ∈ ρ 1, ρ 0 ⊆ γ) :=
      PureDelta0.bex 1 (PureDelta0.subset 1 0)
    have hD := hRaw.toDefinable1 (M := M) [κ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hκM)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.powersetIn_mem hκM)
  let powAt : ZFSet.{u} → ZFSet.{u} := fun γ =>
    open Classical in if γ ∈ κ then TransitiveModel.powersetIn M γ else ∅
  have hPowAtDef : Definable2 M (fun γ y => y = powAt γ) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (ρ 0 ∈ ρ 2 ∧ (∀ s ∈ ρ 1, s ⊆ ρ 0) ∧ (∀ s ∈ ρ 3, s ⊆ ρ 0 → s ∈ ρ 1)) ∨
        (ρ 0 ∉ ρ 2 ∧ ∀ s ∈ ρ 1, s ≠ s)) :=
      ((PureDelta0.mem 0 2).and ((PureDelta0.ball 1 (PureDelta0.subset 0 1)).and
        (PureDelta0.ball 3 ((PureDelta0.subset 0 1).imp (PureDelta0.mem 0 2))))).or
      ((PureDelta0.mem 0 2).not.and (PureDelta0.ball 1 (PureDelta0.eq 0 0).not))
    have hD := (((hRaw.toDefinablePred (M := M)).reindex
      (fun | 0 => 2 | 1 => 3 | 2 => 0 | 3 => 1 | n => n)).spec hκM).spec hUM
    refine hD.of_iff fun ρ hρ => ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ, powAt]
    by_cases hγ : ρ 0 ∈ κ
    · simp only [hγ, ↓reduceIte, not_true_eq_false, false_and, or_false, true_and]
      have hγM := TransitiveModel.trans hκM hγ
      constructor
      · rintro ⟨h1, h2⟩; ext s
        rw [TransitiveModel.mem_powersetIn hγM]
        exact ⟨fun hs => ⟨TransitiveModel.trans (hρ 1) hs, h1 s hs⟩,
          fun ⟨hsM, hsγ⟩ => h2 s (ZFSet.mem_sep.mpr
            ⟨(TransitiveModel.mem_powersetIn hκM).mpr
              ⟨hsM, fun x hx => hκOrd.isTransitive _ hγ (hsγ hx)⟩, ρ 0, hγ, hsγ⟩) hsγ⟩
      · intro hEq; rw [hEq]
        exact ⟨fun s hs => ((TransitiveModel.mem_powersetIn hγM).mp hs).2,
          fun s hs hsγ => (TransitiveModel.mem_powersetIn hγM).mpr
            ⟨TransitiveModel.trans hUM hs, hsγ⟩⟩
    · simp only [hγ, ↓reduceIte, not_false_eq_true, false_and, false_or, true_and]
      constructor
      · intro h; ext s
        exact ⟨fun hs => (h s hs rfl).elim, fun hs => (ZFSet.notMem_empty _ hs).elim⟩
      · intro hEq; rw [hEq]; intro s hs; exact (ZFSet.notMem_empty _ hs).elim
  obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ := mkFuncIn_mem hκM (fun γ hγ => by
    dsimp only [powAt]; simp only [hγ, ↓reduceIte]; exact TransitiveModel.powersetIn_mem
      (TransitiveModel.trans hκM hγ)) hPowAtDef
  have hUSub : U ⊆ ZFSet.sUnion (ran F) := fun s hs => by
    obtain ⟨hsPow, γ, hγκ, hsγ⟩ := ZFSet.mem_sep.mp hs
    refine ZFSet.mem_sUnion.mpr ⟨apply F γ,
      mem_ran.mpr ⟨γ, pair_apply_mem hFFn (hFdom ▸ hγκ)⟩, ?_⟩
    rw [hFapp γ hγκ]; dsimp only [powAt]; simp only [hγκ, ↓reduceIte]
    exact (TransitiveModel.mem_powersetIn (TransitiveModel.trans hκM hγκ)).mpr
      ⟨((TransitiveModel.mem_powersetIn hκM).mp hsPow).1, hsγ⟩
  have hUInj : HasInjectionIn M U κ :=
    hasInjectionIn_trans hUM (TransitiveModel.sUnion_mem (ran_mem hFM)) hκM
      (hasInjectionIn_of_subset hUM hUSub)
      (hasInjectionIn_sUnion_of_indexed_card hκM hκReg.1 hWκSub hκM (hasInjectionIn_refl hκM)
        hFM hFFn hFdom fun γ hγ => by
          rw [hFapp γ hγ]; dsimp only [powAt]; simp only [hγ, ↓reduceIte]; exact hSI.2.2.1 γ hγ)
  -- Map `B ∈ antichainsIn M poset` injectively to `ι '' B ∈ U`!
  obtain ⟨ι, hιM, hιInj⟩ := hPInj
  let Φ := ZFSet.sep (fun pr => ∃ B ∈ antichainsIn M poset, ∃ S ∈ U,
      pr = ZFSet.pair B S ∧
      (∀ y ∈ S, ∃ p ∈ B, ZFSet.pair p y ∈ ι) ∧
      (∀ p ∈ B, ∃ y ∈ S, ZFSet.pair p y ∈ ι)) (ZFSet.prod (antichainsIn M poset) U)
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ B ∈ ρ 1, ∃ S ∈ ρ 2,
        ρ 0 = ZFSet.pair B S ∧
        (∀ y ∈ S, ∃ p ∈ B, ZFSet.pair p y ∈ ρ 3) ∧
        (∀ p ∈ B, ∃ y ∈ S, ZFSet.pair p y ∈ ρ 3)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 7))).and
          (PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 7))))))
    have hD := hRaw.toDefinable1 (M := M) [antichainsIn M poset, U, ι] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hAntM hUM)
  have hΦInj : IsInjection (antichainsIn M poset) U Φ := by
    refine ⟨⟨ZFSet.sep_subset, fun B hB => ?_⟩, fun B₁ hB₁ B₂ hB₂ S _ h1 h2 => ?_⟩
    · obtain ⟨hBM, hBSub, hBAnt⟩ := (mem_antichainsIn poset).mp hB
      let img := ZFSet.sep (fun y => ∃ p ∈ B, ZFSet.pair p y ∈ ι) κ
      have himgM : img ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ p ∈ ρ 1, ZFSet.pair p (ρ 0) ∈ ρ 2) :=
          PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
        have hD := hRaw.toDefinable1 (M := M) [B, ι] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) hκM
      obtain ⟨δ, hδLt, hBInjδ⟩ := hKcc B hBM ⟨hBSub, hBAnt⟩
      have hδM := TransitiveModel.trans hκM hδLt
      have himgInjB : HasInjectionIn M img B := by
        let rι := restrict ι B
        have hrM : rι ∈ M := restrict_mem hιM hBM
        have hrFunc : ZFSet.IsFunc B img rι :=
          ⟨fun z hz => by
            obtain ⟨hzι, x, hxB, y', hEq⟩ := mem_restrict.mp hz
            obtain ⟨p, _, y, hyκ, hEq2⟩ := ZFSet.mem_prod.mp (hιInj.1.1 hzι)
            have hpEq : p = x := (ZFSet.pair_inj.mp (hEq2.symm.trans hEq)).1
            rw [hEq2] at hzι ⊢
            exact ZFSet.pair_mem_prod.mpr ⟨hpEq ▸ hxB,
              ZFSet.mem_sep.mpr ⟨hyκ, p, hpEq ▸ hxB, hzι⟩⟩,
           fun p hp => by
            obtain ⟨y, hpy, hUniq⟩ := hιInj.1.2 p (hBSub hp)
            exact ⟨y, mem_restrict.mpr ⟨hpy, p, hp, y, rfl⟩,
              fun y' h' => hUniq y' (mem_restrict.mp h').1⟩⟩
        exact hasInjectionIn_of_hasSurjectionIn himgM hBM ⟨rι, hrM, hrFunc, fun y hy => by
          obtain ⟨_, p, hpB, hpy⟩ := ZFSet.mem_sep.mp hy
          exact ⟨p, hpB, mem_restrict.mpr ⟨hpy, p, hpB, y, rfl⟩⟩⟩
      have himgLt : ∃ δ' ∈ κ, HasInjectionIn M img δ' :=
        ⟨δ, hδLt, hasInjectionIn_trans himgM hBM hδM himgInjB hBInjδ⟩
      obtain ⟨γ, hγκ, hγBd⟩ := exists_bound_lt_of_regular hκM hκReg hWκ himgM
        ZFSet.sep_subset himgLt
      have himgU : img ∈ U := ZFSet.mem_sep.mpr
        ⟨(TransitiveModel.mem_powersetIn hκM).mpr ⟨himgM, ZFSet.sep_subset⟩, γ, hγκ, hγBd⟩
      refine ⟨img, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hB, himgU⟩, B, hB, img, himgU,
        rfl, fun y hy => (ZFSet.mem_sep.mp hy).2, fun p hp => by
          obtain ⟨y, hpy, _⟩ := hιInj.1.2 p (hBSub hp)
          exact ⟨y, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hιInj.1.1 hpy)).2, p, hp, hpy⟩,
            hpy⟩⟩, fun S' hS' => ?_⟩
      obtain ⟨_, B', _, S'', _, hEq, hS1, hS2⟩ := ZFSet.mem_sep.mp hS'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      ext y; constructor
      · intro hy; obtain ⟨p, hpB, hpy⟩ := hS1 y hy
        exact ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hιInj.1.1 hpy)).2, p, hpB, hpy⟩
      · intro hy; obtain ⟨_, p, hpB, hpy⟩ := ZFSet.mem_sep.mp hy
        obtain ⟨y', hy'S', hpy'⟩ := hS2 p hpB
        exact ((isFunction_of_isFunc hιInj.1).2 p y y' hpy hpy').symm ▸ hy'S'
    · obtain ⟨_, _, _, _, _, hEq1, h1a, h1b⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
      obtain ⟨_, _, _, _, _, hEq2, h2a, h2b⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
      have hB₁Sub := ((mem_antichainsIn poset).mp hB₁).2.1
      have hB₂Sub := ((mem_antichainsIn poset).mp hB₂).2.1
      ext p; constructor
      · intro hp1
        obtain ⟨y, hyS, hpy⟩ := h1b p hp1
        obtain ⟨p₂, hp2, hp₂y⟩ := h2a y hyS
        exact hιInj.2 p (hB₁Sub hp1) p₂ (hB₂Sub hp2) y
          (ZFSet.pair_mem_prod.mp (hιInj.1.1 hpy)).2 hpy hp₂y ▸ hp2
      · intro hp2
        obtain ⟨y, hyS, hpy⟩ := h2b p hp2
        obtain ⟨p₁, hp1, hp₁y⟩ := h1a y hyS
        exact hιInj.2 p (hB₂Sub hp2) p₁ (hB₁Sub hp1) y
          (ZFSet.pair_mem_prod.mp (hιInj.1.1 hpy)).2 hpy hp₁y ▸ hp1
  exact hasInjectionIn_trans hAntM hUM hκM ⟨Φ, hΦM, hΦInj⟩ hUInj

/-- For any supercompact cardinal `κ` in `M`, `|κ^{ω₁}|^M ≤ κ` (since `κ` is regular and strongly
inaccessible and `ω₁^M < κ`). -/
private theorem hasInjectionIn_funsIn_aleph1_kappa {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hSC : IsSupercompactIn M κ) :
    HasInjectionIn M (TransitiveModel.funsIn M (aleph1In M) κ) κ := by
  have hκM := hSC.1; have hWκ := hSC.2.1; have hκReg := hSC.2.2.1; have hκOrd := hκReg.1.1
  have hWκSub : ZFSet.omega.{u} ⊆ κ := hκOrd.isTransitive _ hWκ
  have hSI := isStronglyInaccessibleIn_of_isSupercompactIn hSC
  have hω₁κ : aleph1In M ∈ κ := aleph1In_mem_of_isSupercompactIn hSC
  let Fall := TransitiveModel.funsIn M (aleph1In M) κ
  have hFallM : Fall ∈ M := TransitiveModel.funsIn_mem aleph1In_mem hκM
  let funAt : ZFSet.{u} → ZFSet.{u} := fun γ =>
    open Classical in if γ ∈ κ then TransitiveModel.funsIn M (aleph1In M) γ else ∅
  have hFunAtDef : Definable2 M (fun γ y => y = funAt γ) := by
    have hSubCond : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ p ∈ ρ 0, ∃ a ∈ ρ 4, ∃ b ∈ ρ 1, p = ZFSet.pair a b) :=
      PureDelta0.ball 0 (PureDelta0.bex 5 (PureDelta0.bex 3 (PureDelta0.isPair 1 0 2)))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (ρ 0 ∈ ρ 2 ∧
          (∀ f ∈ ρ 1, f ∈ ρ 3 ∧ ∀ p ∈ f, ∃ a ∈ ρ 4, ∃ b ∈ ρ 0, p = ZFSet.pair a b) ∧
          (∀ f ∈ ρ 3, (∀ p ∈ f, ∃ a ∈ ρ 4, ∃ b ∈ ρ 0, p = ZFSet.pair a b) → f ∈ ρ 1)) ∨
        (ρ 0 ∉ ρ 2 ∧ ∀ s ∈ ρ 1, s ≠ s)) :=
      ((PureDelta0.mem 0 2).and
        ((PureDelta0.ball 1 ((PureDelta0.mem 0 4).and
            (PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 3
              (PureDelta0.isPair 1 0 2)))))).and
          (PureDelta0.ball 3
            ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 3
              (PureDelta0.isPair 1 0 2)))).imp (PureDelta0.mem 0 2))))).or
      ((PureDelta0.mem 0 2).not.and (PureDelta0.ball 1 (PureDelta0.eq 0 0).not))
    have _ := hSubCond
    have hD := ((((hRaw.toDefinablePred (M := M)).reindex
      (fun | 0 => 3 | 1 => 4 | 2 => 0 | 3 => 1 | 4 => 2 | n => n)).spec hκM).spec hFallM).spec
      aleph1In_mem
    refine hD.of_iff fun ρ hρ => ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ, funAt]
    by_cases hγ : ρ 0 ∈ κ
    · simp only [hγ, ↓reduceIte, not_true_eq_false, false_and, or_false, true_and]
      have hγM := TransitiveModel.trans hκM hγ
      constructor
      · rintro ⟨h1, h2⟩; ext f
        rw [TransitiveModel.mem_funsIn aleph1In_mem hγM]
        constructor
        · intro hf
          obtain ⟨hfFall, hfBnd⟩ := h1 f hf
          obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn aleph1In_mem hκM).mp hfFall
          exact ⟨hfM, fun p hp => by
            obtain ⟨a, ha, b, hb, rfl⟩ := hfBnd p hp
            exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, hfFunc.2⟩
        · rintro ⟨hfM, hfFunc⟩
          refine h2 f ((TransitiveModel.mem_funsIn aleph1In_mem hκM).mpr
            ⟨hfM, fun p hp => by
              obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hp)
              exact ZFSet.pair_mem_prod.mpr ⟨ha, hκOrd.isTransitive _ hγ hb⟩, hfFunc.2⟩)
            (fun p hp => by
              obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hp)
              exact ⟨a, ha, b, hb, rfl⟩)
      · intro hEq; rw [hEq]
        refine ⟨fun f hf => ?_, fun f hf hBnd => ?_⟩
        · obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn aleph1In_mem hγM).mp hf
          refine ⟨(TransitiveModel.mem_funsIn aleph1In_mem hκM).mpr ⟨hfM, fun p hp => by
            obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hp)
            exact ZFSet.pair_mem_prod.mpr ⟨ha, hκOrd.isTransitive _ hγ hb⟩, hfFunc.2⟩,
           fun p hp => by
            obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hp)
            exact ⟨a, ha, b, hb, rfl⟩⟩
        · obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn aleph1In_mem hκM).mp hf
          exact (TransitiveModel.mem_funsIn aleph1In_mem hγM).mpr ⟨hfM, fun p hp => by
            obtain ⟨a, ha, b, hb, rfl⟩ := hBnd p hp
            exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, hfFunc.2⟩
    · simp only [hγ, ↓reduceIte, not_false_eq_true, false_and, false_or, true_and]
      constructor
      · intro h; ext s
        exact ⟨fun hs => (h s hs rfl).elim, fun hs => (ZFSet.notMem_empty _ hs).elim⟩
      · intro hEq; rw [hEq]; intro s hs; exact (ZFSet.notMem_empty _ hs).elim
  obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ := mkFuncIn_mem hκM (fun γ hγ => by
    dsimp only [funAt]; simp only [hγ, ↓reduceIte]
    exact TransitiveModel.funsIn_mem aleph1In_mem (TransitiveModel.trans hκM hγ)) hFunAtDef
  have hSub : Fall ⊆ ZFSet.sUnion (ran F) := fun f hf => by
    obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn aleph1In_mem hκM).mp hf
    obtain ⟨γ, hγκ, hγBd⟩ := hκReg.2.2 (aleph1In M) hω₁κ f hfM hfFunc
    refine ZFSet.mem_sUnion.mpr ⟨apply F γ, mem_ran.mpr ⟨γ, pair_apply_mem hFFn (hFdom ▸ hγκ)⟩, ?_⟩
    rw [hFapp γ hγκ]; dsimp only [funAt]; simp only [hγκ, ↓reduceIte]
    exact (TransitiveModel.mem_funsIn aleph1In_mem (TransitiveModel.trans hκM hγκ)).mpr
      ⟨hfM, fun p hp => by
        obtain ⟨a, ha, b, _, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hp)
        have hbEq : b = apply f a := (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hp).symm
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hbEq ▸ hγBd a ha⟩, hfFunc.2⟩
  exact hasInjectionIn_trans hFallM (TransitiveModel.sUnion_mem (ran_mem hFM)) hκM
    (hasInjectionIn_of_subset hFallM hSub)
    (hasInjectionIn_sUnion_of_indexed_card hκM hκReg.1 hWκSub hκM (hasInjectionIn_refl hκM)
      hFM hFFn hFdom fun γ hγ => by
        rw [hFapp γ hγ]; dsimp only [funAt]; simp only [hγ, ↓reduceIte]
        exact hSI.2.2.2.2.1 γ hγ _ hω₁κ)

/-- **`2^{ℵ₁} ≤ κ` in Model 12**: `𝒫^{M[G_κ]}(ω₁^{M[G_κ]})` injects into `κ` inside `M[G_κ]`. -/
theorem pfaIter_powerset_aleph1_le_kappa (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfLaver : IsLaverFunctionIn M.carrier κ f)
    {G_κ : Set ZFSet.{u}}
    (hG_κ : IsGeneric (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) G_κ) :
    HasInjectionIn (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier
      (TransitiveModel.powersetIn
        (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier
        (aleph1In (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier)) κ := by
  have : TransitiveModel M.carrier := M.model
  have hκM := hSC.1; have hκOrd := hSC.2.2.1.1.1
  let Pκ := pfaIterPoset M hκM hκOrd hfLaver.1
  let MG := (M.extend Pκ hG_κ).carrier
  have : TransitiveModel MG := (M.extend Pκ hG_κ).model
  have hSub := subset_genericExtension Pκ hG_κ.one_mem
  have hω₁Eq : aleph1In MG = aleph1In M.carrier :=
    pfaIterPoset_preserves_aleph1 M hκM hκOrd hfLaver.1 hG_κ
  rw [hω₁Eq]
  have h1 := ccc_powersetIn_injects_funsIn_antichains M Pκ hG_κ aleph1In_mem
  have hAntκ : HasInjectionIn M.carrier (antichainsIn M.carrier Pκ) κ :=
    hasInjectionIn_antichainsIn_of_hasKappaCC hSC Pκ
      (pfaIterPoset_hasKappaCC M hSC hfLaver.1 hfLaver.2.1)
      (hasInjectionIn_pfaIterPoset_kappa M hSC hfLaver.1 hfLaver.2.1)
  have hFunsκ : HasInjectionIn M.carrier
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier) (antichainsIn M.carrier Pκ)) κ :=
    hasInjectionIn_trans
      (TransitiveModel.funsIn_mem aleph1In_mem (antichainsIn_mem Pκ))
      (TransitiveModel.funsIn_mem aleph1In_mem hκM) hκM
      (hasInjectionIn_funsIn_of_codomain aleph1In_mem (antichainsIn_mem Pκ) hκM hAntκ)
      (hasInjectionIn_funsIn_aleph1_kappa hSC)
  obtain ⟨e, heM, heInj⟩ := hFunsκ
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hSub aleph1In_mem))
    (hSub (TransitiveModel.funsIn_mem aleph1In_mem (antichainsIn_mem Pκ))) (hSub hκM) h1
    ⟨e, hSub heM, heInj⟩

/-- **`𝔠 = ℵ₂` and `2^{ℵ₁} = 𝔠` in Model 12** (combining `PFA → MA(ℵ₁) → ¬ CH`,
`ℵ₂^{M[G_κ]} = κ`, and `2^{ℵ₁} ≤ κ`). -/
theorem pfaIter_continuum_and_powerAleph1 (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfLaver : IsLaverFunctionIn M.carrier κ f)
    {G_κ : Set ZFSet.{u}}
    (hG_κ : IsGeneric (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) G_κ) :
    ContinuumEqAleph2In (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier ∧
    PowerAleph1EqContinuumIn
      (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier := by
  let Pκ := pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1
  let MG := (M.extend Pκ hG_κ).carrier
  have : TransitiveModel MG := (M.extend Pκ hG_κ).model
  have hPFA := pfaIter_satisfies_PFAIn M hSC hfLaver hG_κ
  have hMA : MartinAxiomAleph1In MG := pfaIn_implies_martinAxiomAleph1In hPFA
  have hNotCH : ¬ CHIn MG := fun h => chIn_implies_not_martinAxiomAleph1In h hMA
  have h2ToPowW : HasInjectionIn MG (aleph2In MG) (TransitiveModel.powersetIn MG ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph1In_mem hNotCH
  have hA2Eq : aleph2In MG = κ := pfaIter_aleph2_eq_kappa M hSC hfLaver hG_κ
  have hPow1ToA2 : HasInjectionIn MG (TransitiveModel.powersetIn MG (aleph1In MG)) (aleph2In MG) :=
    hA2Eq.symm ▸ pfaIter_powerset_aleph1_le_kappa M hSC hfLaver hG_κ
  have hPowWSub : TransitiveModel.powersetIn MG ZFSet.omega ⊆
      TransitiveModel.powersetIn MG (aleph1In MG) := fun s hs => by
    obtain ⟨hsM, hsW⟩ := (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mp hs
    exact (TransitiveModel.mem_powersetIn aleph1In_mem).mpr
      ⟨hsM, fun x hx => omega_subset_aleph1In (hsW hx)⟩
  have hPowWToA2 : HasInjectionIn MG (TransitiveModel.powersetIn MG ZFSet.omega) (aleph2In MG) :=
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
      (hasInjectionIn_of_subset (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hPowWSub)
      hPow1ToA2
  exact ⟨⟨h2ToPowW, hPowWToA2⟩,
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hPow1ToA2 h2ToPowW⟩

/-- **Conditional `¬ (ℵ_ω ≤ 2^𝔠)` in Model 12**: if `2^κ = κ^+` holds in the ground model `M`
(i.e. `𝒫^M(κ)` injects into `(κ^+)^M`), then `2^𝔠 = 2^{ℵ₂} ≤ ℵ₃ < ℵ_ω` in `M[G_κ]`. -/
theorem pfaIter_not_powerContinuumGeAlephOmega (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfLaver : IsLaverFunctionIn M.carrier κ f)
    {G_κ : Set ZFSet.{u}}
    (hG_κ : IsGeneric (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) G_κ)
    (hGCHκ : HasInjectionIn M.carrier
      (TransitiveModel.powersetIn M.carrier κ) (cardSuccIn M.carrier κ)) :
    ¬ PowerContinuumGeAlephOmegaIn
      (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier := by
  have : TransitiveModel M.carrier := M.model
  have hκM := hSC.1; have hWκ := hSC.2.1; have hκReg := hSC.2.2.1; have hκOrd := hκReg.1.1
  let Pκ := pfaIterPoset M hκM hκOrd hfLaver.1
  let MG := (M.extend Pκ hG_κ).carrier
  have : TransitiveModel MG := (M.extend Pκ hG_κ).model
  have hSub := subset_genericExtension Pκ hG_κ.one_mem
  have hA2Eq : aleph2In MG = κ := pfaIter_aleph2_eq_kappa M hSC hfLaver hG_κ
  have hC2 : ContinuumEqAleph2In MG := (pfaIter_continuum_and_powerAleph1 M hSC hfLaver hG_κ).1
  -- Show `cardSuccIn MG κ = cardSuccIn M κ` (so `alephNatIn MG 3 = cardSuccIn M κ`).
  have hSuccM_card : IsCardinalIn MG (cardSuccIn M.carrier κ) :=
    hasKappaCC_preserves_cardinals_ge M Pκ hκM hκReg hWκ
      (pfaIterPoset_hasKappaCC M hSC hfLaver.1 hfLaver.2.1) hG_κ
      (cardSuccIn_mem hκM) (isCardinalIn_cardSuccIn hκM)
      ((isOrdinal_cardSuccIn (M := M.carrier) hκM).isTransitive _
        (mem_cardSuccIn_of_isOrdinal hκM hκOrd))
  have hSuccEq : cardSuccIn MG κ = cardSuccIn M.carrier κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_cardSuccIn (M := MG) (hSub hκM))
        (isOrdinal_cardSuccIn (M := M.carrier) hκM) with hlt | heq | hgt
    · obtain ⟨e, heM, heInj⟩ := hasInjectionIn_of_mem_cardSuccIn (M := M.carrier) hκM hlt
      exact (not_hasInjectionIn_cardSuccIn (M := MG) (hSub hκM) ⟨e, hSub heM, heInj⟩).elim
    · exact heq
    · exact (hSuccM_card.2 κ (mem_cardSuccIn_of_isOrdinal hκM hκOrd)
        (hasInjectionIn_of_mem_cardSuccIn (M := MG) (hSub hκM) hgt)).elim
  have hA3Eq : alephNatIn MG 3 = cardSuccIn M.carrier κ := by
    change cardSuccIn MG (aleph2In MG) = cardSuccIn M.carrier κ
    rw [hA2Eq, hSuccEq]
  -- Bound `𝒫^{MG}(κ) ↪ funsIn M κ (antichainsIn M Pκ) ↪ funsIn M κ κ ↪ 𝒫^M(κ × κ) ↪ 𝒫^M(κ) ↪ κ^+`.
  have h1 := ccc_powersetIn_injects_funsIn_antichains M Pκ hG_κ hκM
  have hAntκ : HasInjectionIn M.carrier (antichainsIn M.carrier Pκ) κ :=
    hasInjectionIn_antichainsIn_of_hasKappaCC hSC Pκ
      (pfaIterPoset_hasKappaCC M hSC hfLaver.1 hfLaver.2.1)
      (hasInjectionIn_pfaIterPoset_kappa M hSC hfLaver.1 hfLaver.2.1)
  have hFunsAntToKK : HasInjectionIn M.carrier
      (TransitiveModel.funsIn M.carrier κ (antichainsIn M.carrier Pκ))
      (TransitiveModel.funsIn M.carrier κ κ) :=
    hasInjectionIn_funsIn_of_codomain hκM (antichainsIn_mem Pκ) hκM hAntκ
  have hFunsKKSub : TransitiveModel.funsIn M.carrier κ κ ⊆
      TransitiveModel.powersetIn M.carrier (ZFSet.prod κ κ) := fun g hg => by
    obtain ⟨hgM, hgFunc⟩ := (TransitiveModel.mem_funsIn hκM hκM).mp hg
    exact (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hκM hκM)).mpr ⟨hgM, hgFunc.1⟩
  have hPowProdToPow : HasInjectionIn M.carrier
      (TransitiveModel.powersetIn M.carrier (ZFSet.prod κ κ))
      (TransitiveModel.powersetIn M.carrier κ) :=
    hasInjectionIn_powersetIn_of_hasInjectionIn (TransitiveModel.prod_mem hκM hκM) hκM
      (hasInjectionIn_card_prod_self hκM hκReg.1 (hκOrd.isTransitive _ hWκ))
  have hFunsAntToSucc : HasInjectionIn M.carrier
      (TransitiveModel.funsIn M.carrier κ (antichainsIn M.carrier Pκ))
      (cardSuccIn M.carrier κ) :=
    hasInjectionIn_trans
      (TransitiveModel.funsIn_mem hκM (antichainsIn_mem Pκ))
      (TransitiveModel.funsIn_mem hκM hκM) (cardSuccIn_mem hκM) hFunsAntToKK
      (hasInjectionIn_trans (TransitiveModel.funsIn_mem hκM hκM)
        (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hκM hκM)) (cardSuccIn_mem hκM)
        (hasInjectionIn_of_subset (TransitiveModel.funsIn_mem hκM hκM) hFunsKKSub)
        (hasInjectionIn_trans (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hκM hκM))
          (TransitiveModel.powersetIn_mem hκM) (cardSuccIn_mem hκM) hPowProdToPow hGCHκ))
  obtain ⟨e, heM, heInj⟩ := hFunsAntToSucc
  have hPow2To3 : HasInjectionIn MG
      (TransitiveModel.powersetIn MG (aleph2In MG)) (alephNatIn MG 3) := by
    rw [hA2Eq, hA3Eq]
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hSub hκM))
      (hSub (TransitiveModel.funsIn_mem hκM (antichainsIn_mem Pκ))) (hSub (cardSuccIn_mem hκM))
      h1 ⟨e, hSub heM, heInj⟩
  -- Deduce `¬ (ℵ_ω ≤ 2^𝔠)` from `𝔠 = ℵ₂` and `𝒫(ℵ₂) ↪ ℵ₃`!
  intro hGe
  have hPPWToPow2 : HasInjectionIn MG
      (TransitiveModel.powersetIn MG (TransitiveModel.powersetIn MG ZFSet.omega))
      (TransitiveModel.powersetIn MG (aleph2In MG)) :=
    hasInjectionIn_powersetIn_of_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph2In_mem hC2.2
  have h4ToAω : HasInjectionIn MG (alephNatIn MG 4) (alephOmegaIn MG) :=
    hasInjectionIn_of_subset (alephNatIn_mem 4) (alephNatIn_subset_alephOmegaIn 4)
  have h4To3 : HasInjectionIn MG (alephNatIn MG 4) (alephNatIn MG 3) :=
    hasInjectionIn_trans (alephNatIn_mem 4) alephOmegaIn_mem (alephNatIn_mem 3) h4ToAω
      (hasInjectionIn_trans alephOmegaIn_mem
        (TransitiveModel.powersetIn_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem))
        (alephNatIn_mem 3) hGe
        (hasInjectionIn_trans
          (TransitiveModel.powersetIn_mem
            (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem))
          (TransitiveModel.powersetIn_mem aleph2In_mem) (alephNatIn_mem 3) hPPWToPow2 hPow2To3))
  exact not_hasInjectionIn_cardSuccIn (alephNatIn_mem 3) h4To3

end Model12Cardinals

/-! ## Section 6: Model 12 Main Consistency Theorems & Relative Consistency -/

section Model12MainTheorems

/-- **Model 12 (Baumgartner 1984): Consistency of Full `PFA` from a Supercompact Cardinal.**
Given ANY countable transitive model `M` of ZFC and a supercompact cardinal `κ ∈ M`, there exists
a countable-support proper generic extension `M₁₂ = M[G_κ]` satisfying full `PFA` together with all
of its flagship combinatorial and cardinal-arithmetic consequences:
* `PFAIn M₁₂.carrier` (and `Satisfies M₁₂.carrier pfaSentence`)
* `MartinAxiomAleph1In M₁₂.carrier` and `OCAAleph1In M₁₂.carrier`
* `ContinuumEqAleph2In M₁₂.carrier` (`𝔠 = ℵ₂`) and `PowerAleph1EqContinuumIn M₁₂.carrier`
* `¬ CHIn M₁₂.carrier`, `¬ ExistsBinarySouslinTreeIn M₁₂.carrier`, `¬ ExistsNSVTowerIn M₁₂.carrier`
* `¬ ClubGuessingStarIn M₁₂.carrier`, `¬ BoundingNumberEqAleph1In M₁₂.carrier`
* `¬ TowerNumberEqAleph1In M₁₂.carrier`, `TowerNumberEqContinuumIn M₁₂.carrier`
* and, whenever `2^κ = κ^+` holds in `M`, also `¬ PowerContinuumGeAlephOmegaIn M₁₂.carrier`. -/
theorem exists_ctm_model12_pfa_of_supercompact (M : CTM.{u}) {κ : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) :
    ∃ M₁₂ : CTM.{u},
      PFAIn M₁₂.carrier ∧
      Satisfies M₁₂.carrier pfaSentence ∧
      MartinAxiomAleph1In M₁₂.carrier ∧
      OCAAleph1In M₁₂.carrier ∧
      ContinuumEqAleph2In M₁₂.carrier ∧
      PowerAleph1EqContinuumIn M₁₂.carrier ∧
      ¬ CHIn M₁₂.carrier ∧
      ¬ ExistsBinarySouslinTreeIn M₁₂.carrier ∧
      ¬ ExistsNSVTowerIn M₁₂.carrier ∧
      ¬ ClubGuessingStarIn M₁₂.carrier ∧
      ¬ BoundingNumberEqAleph1In M₁₂.carrier ∧
      ¬ TowerNumberEqAleph1In M₁₂.carrier ∧
      TowerNumberEqContinuumIn M₁₂.carrier ∧
      (HasInjectionIn M.carrier (TransitiveModel.powersetIn M.carrier κ)
        (cardSuccIn M.carrier κ) → ¬ PowerContinuumGeAlephOmegaIn M₁₂.carrier) := by
  have : TransitiveModel M.carrier := M.model
  obtain ⟨f, _, hfLaver⟩ := exists_laverFunction_of_supercompact (M := M.carrier) hSC
  let Pκ := pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1
  obtain ⟨G_κ, hG_κ, _⟩ := exists_generic M Pκ Pκ.one_mem_P
  let M₁₂ := M.extend Pκ hG_κ
  have : TransitiveModel M₁₂.carrier := M₁₂.model
  have hPFA : PFAIn M₁₂.carrier := pfaIter_satisfies_PFAIn M hSC hfLaver hG_κ
  have hPFASat : Satisfies M₁₂.carrier pfaSentence := satisfies_pfaSentence.mpr hPFA
  have hMA : MartinAxiomAleph1In M₁₂.carrier := pfaIn_implies_martinAxiomAleph1In hPFA
  have hOCA : OCAAleph1In M₁₂.carrier := pfaIn_implies_ocaAleph1In M₁₂ hPFA
  obtain ⟨hC2, hPow1⟩ := pfaIter_continuum_and_powerAleph1 M hSC hfLaver hG_κ
  have hNotCH : ¬ CHIn M₁₂.carrier := fun h => chIn_implies_not_martinAxiomAleph1In h hMA
  have hNotST : ¬ ExistsBinarySouslinTreeIn M₁₂.carrier :=
    martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn hMA
  have hNotNSV : ¬ ExistsNSVTowerIn M₁₂.carrier := pfaIn_implies_not_existsNSVTowerIn M₁₂ hPFA
  have hNotClub : ¬ ClubGuessingStarIn M₁₂.carrier :=
    martinAxiomAleph1In_implies_not_clubGuessingStarIn hMA
  have hNotB1 : ¬ BoundingNumberEqAleph1In M₁₂.carrier :=
    martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In hMA
  have hNotT1 : ¬ TowerNumberEqAleph1In M₁₂.carrier :=
    martinAxiomAleph1In_implies_not_towerNumberEqAleph1In hMA
  have hTC : TowerNumberEqContinuumIn M₁₂.carrier :=
    towerNumberEqContinuumIn_of_not_aleph1_and_le_aleph2 hNotT1 hC2.2
  have hNotPowC :
      HasInjectionIn M.carrier (TransitiveModel.powersetIn M.carrier κ)
        (cardSuccIn M.carrier κ) → ¬ PowerContinuumGeAlephOmegaIn M₁₂.carrier :=
    fun hGCHκ => pfaIter_not_powerContinuumGeAlephOmega M hSC hfLaver hG_κ hGCHκ
  exact ⟨M₁₂, hPFA, hPFASat, hMA, hOCA, hC2, hPow1, hNotCH, hNotST, hNotNSV, hNotClub,
    hNotB1, hNotT1, hTC, hNotPowC⟩

/-- **Model 12 with `2^κ = κ^+` in the Ground Model**: yields all 13 properties unconditionally,
including `¬ PowerContinuumGeAlephOmegaIn M₁₂.carrier`. -/
theorem exists_ctm_model12_pfa_of_supercompact_gchAtKappa (M : CTM.{u}) {κ : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ)
    (hGCHκ : HasInjectionIn M.carrier
      (TransitiveModel.powersetIn M.carrier κ) (cardSuccIn M.carrier κ)) :
    ∃ M₁₂ : CTM.{u},
      PFAIn M₁₂.carrier ∧
      Satisfies M₁₂.carrier pfaSentence ∧
      MartinAxiomAleph1In M₁₂.carrier ∧
      OCAAleph1In M₁₂.carrier ∧
      ContinuumEqAleph2In M₁₂.carrier ∧
      PowerAleph1EqContinuumIn M₁₂.carrier ∧
      ¬ CHIn M₁₂.carrier ∧
      ¬ ExistsBinarySouslinTreeIn M₁₂.carrier ∧
      ¬ ExistsNSVTowerIn M₁₂.carrier ∧
      ¬ ClubGuessingStarIn M₁₂.carrier ∧
      ¬ BoundingNumberEqAleph1In M₁₂.carrier ∧
      ¬ TowerNumberEqAleph1In M₁₂.carrier ∧
      TowerNumberEqContinuumIn M₁₂.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M₁₂.carrier := by
  obtain ⟨M₁₂, hPFA, hSat, hMA, hOCA, hC2, hPow1, hNotCH, hNotST, hNotNSV, hNotClub,
    hNotB1, hNotT1, hTC, hNotPowC⟩ := exists_ctm_model12_pfa_of_supercompact M hSC
  exact ⟨M₁₂, hPFA, hSat, hMA, hOCA, hC2, hPow1, hNotCH, hNotST, hNotNSV, hNotClub,
    hNotB1, hNotT1, hTC, hNotPowC hGCHκ⟩

/-- Joint closed first-order sentence asserting `PFA` together with its 11 unconditional Model 12
consequences (`MA(ℵ₁)`, `OCA(ℵ₁)`, `𝔠 = ℵ₂`, `2^{ℵ₁} = 𝔠`, `¬ CH`, no binary Souslin tree,
no NSV tower, `¬ ♣*`, `𝔟 > ℵ₁`, `𝔱 > ℵ₁`, and `𝔱 = 𝔠`). -/
def pfaProfileSentence : ZFFormula :=
  .and pfaSentence
    (.and martinAxiomAleph1Sentence
      (.and ocaAleph1Sentence
        (.and continuumEqAleph2Sentence
          (.and powerAleph1EqContinuumSentence
            (.and (.not chSentence)
              (.and (.not existsBinarySouslinTreeSentence)
                (.and (.not existsNSVTowerSentence)
                  (.and (.not clubGuessingStarSentence)
                    (.and (.not boundingNumberEqAleph1Sentence)
                      (.and (.not towerNumberEqAleph1Sentence)
                        towerNumberEqContinuumSentence))))))))))

theorem isSentence_pfaProfileSentence : pfaProfileSentence.IsSentence := by
  unfold pfaProfileSentence ZFFormula.IsSentence
  simp only [ZFFormula.freeBound,
    show pfaSentence.freeBound = 0 from isSentence_pfaSentence,
    show martinAxiomAleph1Sentence.freeBound = 0 from isSentence_martinAxiomAleph1Sentence,
    show ocaAleph1Sentence.freeBound = 0 from isSentence_ocaAleph1Sentence,
    show continuumEqAleph2Sentence.freeBound = 0 from isSentence_continuumEqAleph2Sentence,
    show powerAleph1EqContinuumSentence.freeBound = 0 from
      isSentence_powerAleph1EqContinuumSentence,
    show chSentence.freeBound = 0 from isSentence_chSentence,
    show existsBinarySouslinTreeSentence.freeBound = 0 from
      isSentence_existsBinarySouslinTreeSentence,
    show existsNSVTowerSentence.freeBound = 0 from isSentence_existsNSVTowerSentence,
    show clubGuessingStarSentence.freeBound = 0 from isSentence_clubGuessingStarSentence,
    show boundingNumberEqAleph1Sentence.freeBound = 0 from
      isSentence_boundingNumberEqAleph1Sentence,
    show towerNumberEqAleph1Sentence.freeBound = 0 from isSentence_towerNumberEqAleph1Sentence,
    show towerNumberEqContinuumSentence.freeBound = 0 from
      isSentence_towerNumberEqContinuumSentence,
    max_self]

/-- **Syntactic Relative Consistency of `PFA` from a Supercompact Cardinal**: if there is a
countable transitive model of `ZFC + "there exists a supercompact cardinal"`, then `ZFC` does
not refute `PFA` (`¬ Provable zfcTheory (.not pfaSentence)`). -/
theorem not_provable_zfc_not_pfa_of_supercompact
    (hSC : ∃ M : CTM.{0}, Satisfies M.carrier existsSupercompactSentence) :
    ¬ Provable zfcTheory (.not pfaSentence) := by
  obtain ⟨M, hSat⟩ := hSC
  have : TransitiveModel M.carrier := M.model
  obtain ⟨κ, _, hκSC⟩ := satisfies_existsSupercompactSentence.mp hSat
  obtain ⟨M₁₂, _, hPFASat, _⟩ := exists_ctm_model12_pfa_of_supercompact M hκSC
  exact not_provable_zfc_not_of_ctm ⟨M₁₂, hPFASat⟩

/-- **Joint Syntactic Relative Consistency of Full `PFA` + Model 12 Profile**: if there is a
countable transitive model of `ZFC + "there exists a supercompact cardinal"`, then `ZFC` does
not refute `pfaProfileSentence` (`PFA ∧ MA(ℵ₁) ∧ OCA(ℵ₁) ∧ 𝔠 = ℵ₂ ∧ 2^{ℵ₁} = 𝔠 ∧ ¬ CH ∧
¬ Souslin ∧ ¬ ExistsNSVTower ∧ ¬ ♣* ∧ 𝔟 > ℵ₁ ∧ 𝔱 > ℵ₁ ∧ 𝔱 = 𝔠`). -/
theorem not_provable_zfc_not_pfa_profile_of_supercompact
    (hSC : ∃ M : CTM.{0}, Satisfies M.carrier existsSupercompactSentence) :
    ¬ Provable zfcTheory (.not pfaProfileSentence) := by
  obtain ⟨M, hSat⟩ := hSC
  have : TransitiveModel M.carrier := M.model
  obtain ⟨κ, _, hκSC⟩ := satisfies_existsSupercompactSentence.mp hSat
  obtain ⟨M₁₂, _, hPFASat, hMA, hOCA, hC2, hPow1, hNotCH, hNotST, hNotNSV, hNotClub,
    hNotB1, hNotT1, hTC, _⟩ := exists_ctm_model12_pfa_of_supercompact M hκSC
  have : TransitiveModel M₁₂.carrier := M₁₂.model
  refine not_provable_zfc_not_of_ctm ⟨M₁₂, ?_⟩
  simp only [pfaProfileSentence, Satisfies, realize_and, realize_not]
  exact ⟨hPFASat,
    satisfies_martinAxiomAleph1Sentence_iff.mpr hMA,
    satisfies_ocaAleph1Sentence.mpr hOCA,
    satisfies_continuumEqAleph2Sentence_iff.mpr hC2,
    satisfies_powerAleph1EqContinuumSentence_iff.mpr hPow1,
    fun h => hNotCH (satisfies_chSentence_iff.mp h),
    fun h => hNotST (satisfies_existsBinarySouslinTreeSentence_iff.mp h),
    fun h => hNotNSV (satisfies_existsNSVTowerSentence.mp h),
    fun h => hNotClub (satisfies_clubGuessingStarSentence_iff.mp h),
    fun h => hNotB1 (satisfies_boundingNumberEqAleph1Sentence_iff.mp h),
    fun h => hNotT1 (satisfies_towerNumberEqAleph1Sentence_iff.mp h),
    satisfies_towerNumberEqContinuumSentence_iff.mpr hTC⟩

end Model12MainTheorems

end TopologyByExample.Forcing
