/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.CountableSupport
public import TopologyByExample.Forcing.LargeCardinals.Supercompact

/-!
# Club-Witness Properness, `PFAIn`, `pfaSentence`, and Nice-Name Pools

Extracted from `PFAModel` so `PFAModelCore` and `PFAModelOCA` compile in parallel.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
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
theorem definable2_skolemHull {A R : ZFSet.{u}} (hAM : A ∈ M) (hRM : R ∈ M) :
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

theorem clubProperWitness_mem_heredCardLtIn (poset : ForcingPoset M)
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

/-- There are filters of `Q` in `N` which meet all members of a family of `ℵ₁` dense sets. -/
def HasFiltersIn (N : Set ZFSet.{u}) [TransitiveModel N] (Q : ForcingPoset N) : Prop :=
  ∀ 𝒟 ∈ N, HasInjectionIn N 𝒟 (aleph1In N) → (∀ D ∈ 𝒟, Q.IsDense D) →
    ∃ H ∈ N, H ⊆ Q.P ∧ Q.one ∈ H ∧ (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧ ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D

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
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    constructor
    · rintro ⟨a, ha, h2⟩
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)] at h2
      obtain ⟨b, hb, hp⟩ := h2
      rw [realize_isPair hT (by simpa only [envCons_succ, envCons_zero] using hT hLeM hpr)] at hp
      simp only [envCons_zero, envCons_succ] at hp
      exact hp ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    · intro hprod
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hprod
      refine ⟨a, ha, ?_⟩
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)]
      refine ⟨b, hb, ?_⟩
      rw [realize_isPair hT (by simpa only [envCons_succ, envCons_zero] using hT hLeM hpr)]
      rfl
  · refine forall_congr' fun p => imp_congr_right fun _ => ?_
    rw [realize_pairMemF (by simpa only [envCons_succ] using hLeM)]; rfl
  · refine forall_congr' fun p => imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    refine forall_congr' fun q => imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    refine forall_congr' fun r => imp_congr_right fun _ => ?_
    rw [realize_imp, realize_imp, realize_pairMemF (by simpa only [envCons_succ] using hLeM),
      realize_pairMemF (by simpa using hLeM), realize_pairMemF (by simpa using hLeM)]
    rfl
  · refine forall_congr' fun p => imp_congr_right fun _ => ?_
    rw [realize_pairMemF (by simpa only [envCons_succ] using hLeM)]; rfl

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
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hwM)] at h2
      obtain ⟨m, hm, hmF⟩ := h2
      rw [realize_isFunc hT (by simpa using hT hwM hm) (by simpa using hAM)
        (by simpa only [envCons_succ, envCons_zero] using hT hFSM hs)] at hmF
      exact ⟨m, hw ▸ hm, hmF⟩
    · rintro ⟨m, hmW, hsF⟩
      have hsM : s ∈ M := hT (finSeqs_mem_of_mem hAM) (mem_finSeqs.mpr ⟨m, hmW, hsF⟩)
      have h1 := h s hsM
      rw [realize_iff, realize_mem] at h1
      refine h1.mpr ?_
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hwM)]
      refine ⟨m, by simpa only [envCons_succ, hw] using hmW, ?_⟩
      rw [realize_isFunc hT (by simpa using hT hwM (by simpa [hw] using hmW)) (by simpa using hAM)
        (by simpa only [envCons_succ, envCons_zero] using hsM)]
      exact hsF
  · intro hEq s hsM
    rw [realize_iff, realize_mem, realize_bex_of_transitive hT (by simpa using hwM)]
    simp only [envCons_zero, envCons_succ, hEq, mem_finSeqs, hw]
    refine exists_congr fun m => and_congr_right fun hm => ?_
    rw [realize_isFunc hT (by simpa using hT TransitiveModel.omega_mem hm) (by simpa using hAM)
      (by simpa only [envCons_succ, envCons_zero] using hsM)]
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
    realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM),
    realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)]
  simp only [envCons_zero, envCons_succ, hP]
  have hDenseIff : (∀ u ∈ poset.P, Realize M (bex 1 (pairMemF 0 1 (ile + 3)))
      (envCons u (envCons D ρ))) ↔ poset.IsDense D := by
    refine forall_congr' fun u => imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hDM)]
    refine exists_congr fun d => and_congr_right fun _ => ?_
    rw [realize_pairMemF (by simpa only [envCons_succ] using hLeM)]
    simp only [envCons_zero, envCons_succ, hLe]; rfl
  rw [hDenseIff]
  refine ⟨fun h hDSub hDDense r hrq => ?_, fun h ⟨hDSub, hDDense⟩ r _ => ?_⟩
  · have h1 := h ⟨hDSub, hDDense⟩ r hrq.mem_left
    rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ] using hLeM)] at h1
    simp only [envCons_zero, envCons_succ, hLe] at h1
    have h2 := h1 hrq
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hDM)] at h2
    obtain ⟨a, haD, haN, hw⟩ := h2
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)] at hw
    obtain ⟨w, hwP, hw1, hw2⟩ := hw
    rw [realize_pairMemF (by simpa using hLeM)] at hw1 hw2
    simp only [envCons_zero, envCons_succ, hP, hLe] at hwP hw1 hw2
    exact ⟨a, ZFSet.mem_inter.mpr ⟨haD, haN⟩, w, hwP, hw1, hw2⟩
  · rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ] using hLeM)]
    simp only [envCons_zero, envCons_succ, hLe]
    intro hrq'
    obtain ⟨a, haDN, w, hwP, hwr, hwa⟩ := h hDSub hDDense r hrq'
    obtain ⟨haD, haN⟩ := ZFSet.mem_inter.mp haDN
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hDM)]
    refine ⟨a, haD, haN, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    refine ⟨w, by simpa only [envCons_succ, hP] using hwP, ?_, ?_⟩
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
      rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ] using hgM), realize_and,
        realize_subset hT hyM, realize_hasInjectionF hT hyM (by simpa using hwM)] at h1
      simp only [envCons_zero, envCons_succ, hμ, hw] at h1
      exact h1 hpa
    · intro ⟨hSub, hCnt⟩ y hyM
      rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ] using hgM), realize_and,
        realize_subset hT hyM, realize_hasInjectionF hT hyM (by simpa using hwM)]
      simp only [envCons_zero, envCons_succ, hμ, hw]
      intro hsy
      have hyEq : y = apply (ρ ig) s := (apply_eq_of_mem hgFn hsy).symm
      exact hyEq ▸ ⟨hSub, hCnt⟩
  · refine forall_congr' fun X => imp_congr_right fun hXM => ?_
    rw [realize_imp, realize_and, realize_subset hT hXM,
      realize_hasInjectionF hT hXM (by simpa only [envCons_succ] using hwM),
      realize_imp, realize_ball_of_transitive hT (by simpa only [envCons_succ] using hFSM),
      realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM), and_imp]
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
        rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ] using hgM),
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
    rw [realize_and, realize_pairMemF (by simpa only [envCons_succ] using hLeM),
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
    rw [realize_isPowersetF (by simpa only [envCons_succ] using hPM) hpowM] at hpowEq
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
      (realize_isPowersetF (by simpa only [envCons_succ] using hPM) hPowM).mpr rfl, ?_⟩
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
    rw [realize_isCardSuccF (by simpa only [envCons_succ, envCons_zero] using hW) hw1M] at hw1Eq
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
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hT h𝒟M hD)]
      obtain ⟨d, hdD, hdu⟩ := h𝒟Dense D hD u huP
      refine ⟨d, hdD, ?_⟩
      rw [realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using poset.le_mem)]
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
    rw [realize_imp, realize_isProperPosetF (by simpa only [envCons_succ, envCons_zero] using hPM)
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
      rw [realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hLeM)] at hdu
      exact ⟨d, hdD, hdu⟩
    obtain ⟨H, hHM, hHSub, hOneH, hUp, hDir, hMeet⟩ := hPFA poset hProp 𝒟 h𝒟M h𝒟Inj h𝒟Dense
    refine ⟨H, hHM, (realize_subset hT hHM).mpr hHSub, hOneH, ?_, ?_, ?_⟩
    · rw [realize_ball_of_transitive hT hHM]
      intro p hpH
      rw [realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hPM)]
      intro q hqP
      rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hLeM)]
      exact fun hpq => hUp p hpH q hqP hpq
    · rw [realize_ball_of_transitive hT hHM]
      intro p hpH
      rw [realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hHM)]
      intro q hqH
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hHM)]
      obtain ⟨r, hrH, hr1, hr2⟩ := hDir p hpH q hqH
      refine ⟨r, hrH, ?_, ?_⟩
      · rw [realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hLeM)]; exact hr1
      · rw [realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hLeM)]; exact hr2
    · rw [realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using h𝒟M)]
      intro D hD𝒟
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hHM)]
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
        rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)] at h3
        obtain ⟨p, hpP, hEq⟩ := h3
        rw [realize_isPair hT (by simpa only [envCons_succ, envCons_zero] using hzM)] at hEq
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
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hTM)]
    refine ⟨σ, hσT, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    refine ⟨p, hpP, ?_⟩
    rw [realize_isPair hT (by simpa only [envCons_succ, envCons_zero] using hzM)]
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
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    refine forall_congr' fun s => by
      simp only [envCons_succ, hP]; refine imp_congr_right fun _ => ?_
      rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ] using hAM)]
      refine imp_congr_right fun _ => ?_
      rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)]
      refine forall_congr' fun q => by
        simp only [envCons_succ, hP]; refine imp_congr_right fun _ => ?_
        rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ] using hLeM),
          realize_imp, realize_pairMemF (by simpa only [envCons_succ] using hLeM)]
        simp only [envCons_zero, envCons_succ, hLe]
        refine imp_congr_right fun _ => imp_congr_right fun _ => ?_
        rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)]
        refine exists_congr fun r => by
          simp only [envCons_succ, hP]; refine and_congr_right fun _ => ?_
          rw [realize_and, realize_pairMemF (by simpa only [envCons_succ] using hLeM)]
          simp only [envCons_zero, envCons_succ, hLe]
          refine and_congr_right fun _ => ?_
          rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hDbM)]
          refine exists_congr fun η => by
            simp only [envCons_succ, hDb]; refine and_congr_right fun hη => ?_
            rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)]
            refine exists_congr fun t => by
              simp only [envCons_succ, hP]; refine and_congr_right fun _ => ?_
              rw [realize_and, realize_pairMemF (by simpa only [envCons_succ] using hBM),
                realize_and, realize_pairMemF (by simpa only [envCons_succ] using hLeM), realize_ex]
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
                  · exact (realize_isPair hT (by simpa only [envCons_zero] using hcM)).mp hcP
                  · exact (realize_isPair hT (by simpa only [envCons_zero] using hcM)).mp hcP
                rw [realize_pairMemF (by simpa only [envCons_succ] using hFM)] at hcw
                simp only [envCons_zero, envCons_succ, hcEq] at hcw hrw
                rw [← apply_eq_of_mem hFnF hcw] at hrw
                exact hrw
              · intro hrApp
                let c := if swap then ZFSet.pair η π else ZFSet.pair π η
                refine ⟨c, hcEqM, ?_, apply (ρ iF) c, apply_mem hFM hcEqM, ?_, hrApp⟩
                · cases swap
                  · exact (realize_isPair hT (by simpa [c] using hcEqM)).mpr rfl
                  · exact (realize_isPair hT (by simpa [c] using hcEqM)).mpr rfl
                · rw [realize_pairMemF (by simpa only [envCons_succ] using hFM)]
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
    rw [realize_isDomF (by simpa only [envCons_succ] using hFM) hdFM, eq_comm] at hdF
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
      rw [realize_isPair hT (by simpa only [envCons_zero] using hcM)] at hc
      rw [realize_pairMemF (by simpa only [envCons_succ] using hFM)] at hcw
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
      rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hdFM)]
      intro hab
      obtain ⟨hCl, hStep⟩ := hDom a b hab
      have hdaM : dom a ∈ M := dom_mem haM
      have hdbM : dom b ∈ M := dom_mem hbM
      have hcM : ZFSet.pair a b ∈ M := TransitiveModel.pair_mem haM hbM
      have hwM : apply (ρ iF) (ZFSet.pair a b) ∈ M := apply_mem hFM hcM
      refine ⟨dom a, hdaM, (realize_isDomF (by simpa using haM) hdaM).mpr rfl,
        dom b, hdbM, (realize_isDomF (by simpa using hbM) hdbM).mpr rfl,
        ZFSet.pair a b, hcM, (realize_isPair hT (by simpa only [envCons_zero] using hcM)).mpr rfl,
        apply (ρ iF) (ZFSet.pair a b), hwM,
        (realize_pairMemF (by simpa using hFM)).mpr (pair_apply_mem hFnF hab), ?_, ?_⟩
      · rw [realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hdaM)]
        intro π hπ
        rw [realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hdbM)]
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
    have hAp' := (realize_isForcesEqApproxF poset (by simpa only [envCons_succ] using hP)
      (by simpa only [envCons_succ] using hLe) hFM).mp hAp
    have hcEq : c = ZFSet.pair (ρ iσ) (ρ iτ) := (realize_isPair hT (by simpa using hcM)).mp hc
    rw [realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hFM)] at hcw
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
    rw [realize_isDomF (by simpa only [envCons_succ] using hτM) hdτM, eq_comm] at hdτ
    simp only [envCons_zero, envCons_succ] at hdτ
    subst hdτ
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)] at hall
    intro q hq hqp
    have h1 := hall q (by simpa only [envCons_succ, hP] using hq)
    rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ] using hLeM)] at h1
    have h2 := h1 (by simpa only [envCons_succ, hLe, envCons_zero, ForcingPoset.Le] using hqp)
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)] at h2
    obtain ⟨r, hr, hrq, h3⟩ := h2
    rw [realize_pairMemF (by simpa only [envCons_succ] using hLeM)] at hrq
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hdτM)] at h3
    obtain ⟨η, hη, h4⟩ := h3
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)] at h4
    obtain ⟨t, ht, hηt, hrt, hEq⟩ := h4
    rw [realize_pairMemF (by simpa only [envCons_succ] using hτM)] at hηt
    rw [realize_pairMemF (by simpa only [envCons_succ] using hLeM)] at hrt
    rw [realize_forcesEqF poset (by simpa using hP) (by simpa using hLe)
      (by simpa only [envCons_succ] using hσM) (hT hdτM hη)] at hEq
    exact ⟨r, by simpa [hP] using hr, by simpa [ForcingPoset.Le, hLe] using hrq, η, t, hηt,
      by simpa [hP] using ht, by simpa [ForcingPoset.Le, hLe] using hrt, hEq⟩
  · intro hall
    have hdτM : dom (ρ iτ) ∈ M := dom_mem hτM
    refine ⟨dom (ρ iτ), hdτM, (realize_isDomF (by simpa using hτM) hdτM).mpr rfl, ?_⟩
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    intro q hq
    rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ] using hLeM)]
    intro hqp
    obtain ⟨r, hr, hrq, η, t, hηt, ht, hrt, hEq⟩ :=
      hall q (by simpa [hP] using hq) (by simpa [ForcingPoset.Le, hLe] using hqp)
    have hη : η ∈ dom (ρ iτ) := mem_dom.mpr ⟨t, hηt⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    refine ⟨r, by simpa only [envCons_succ, hP] using hr,
      (realize_pairMemF (by simpa using hLeM)).mpr (by simpa [ForcingPoset.Le, hLe] using hrq), ?_⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hdτM)]
    refine ⟨η, hη, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    refine ⟨t, by simpa [hP] using ht, (realize_pairMemF (by simpa using hτM)).mpr hηt,
      (realize_pairMemF (by simpa using hLeM)).mpr (by simpa [ForcingPoset.Le, hLe] using hrt), ?_⟩
    exact (realize_forcesEqF poset (by simpa using hP) (by simpa using hLe)
      (by simpa only [envCons_succ] using hσM) (hT hdτM hη)).mpr hEq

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
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using poset.P_mem)]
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

section NiceNameAndSubCheckPools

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


end NiceNameAndSubCheckPools

end TopologyByExample.Forcing
