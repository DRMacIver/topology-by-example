/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Satisfaction.Basic

/-!
# The definable power set

The set of subsets of `A` which are definable over `A` with parameters, and a well-order of this set
which extends a given well-order of `A`. A definable subset is ordered by the least formula and
parameters which define it.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- The definable powerset `Def(A)`: subsets of `A` definable over `(A, ∈)` with parameters in
`A`. -/
def defPowerset (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun y => ∃ φ : ZFFormula, ∃ s ∈ finSeqs A,
      ∀ x ∈ A, x ∈ y ↔ Realize { z : ZFSet.{u} | z ∈ A } φ (envCons x (envOfFinSeq s)))
    A.powerset

theorem mem_defPowerset {A y : ZFSet.{u}} :
    y ∈ defPowerset A ↔ y ⊆ A ∧ ∃ φ : ZFFormula, ∃ s ∈ finSeqs A,
      ∀ x ∈ A, x ∈ y ↔ Realize { z : ZFSet.{u} | z ∈ A } φ (envCons x (envOfFinSeq s)) := by
  rw [defPowerset, ZFSet.mem_sep, ZFSet.mem_powerset]

/-- `Δ₀` relation: `(φ, s)` defines `y` over `(A, ∈)` using `F = finSeqs A`, `S = satRel A`. -/
def DefinesIn (w A F S y φ s : ZFSet.{u}) : Prop :=
  y ⊆ A ∧ ∀ x ∈ A, x ∈ y ↔ ∃ s' ∈ F, IsConsFinSeq w A x s s' ∧ ZFSet.pair φ s' ∈ S

theorem definesIn_iff {A y s : ZFSet.{u}} {φ : ZFFormula} (hs : s ∈ finSeqs A) :
    DefinesIn ZFSet.omega A (finSeqs A) (satRel A) y (codeFormula.{u} φ) s ↔
      y ⊆ A ∧ ∀ x ∈ A, x ∈ y ↔
        Realize { z : ZFSet.{u} | z ∈ A } φ (envCons x (envOfFinSeq s)) := by
  obtain ⟨n, hnw, hsF⟩ := mem_finSeqs.mp hs
  refine and_congr_right fun _ => forall_congr' fun x => imp_congr_right fun hxA =>
    iff_congr Iff.rfl ?_
  constructor
  · rintro ⟨s', hs'F, hcons, hmem⟩
    have hs'eq : s' = consFinSeq x s := isConsFinSeq_unique hcons
    rw [hs'eq] at hmem hs'F
    have hreal := (pair_mem_satRel hs'F).mp hmem
    rwa [envOfFinSeq_consFinSeq hxA hnw hsF] at hreal
  · intro hreal
    have hcons := consFinSeq_isConsFinSeq hxA hnw hsF
    have hcMem : consFinSeq x s ∈ finSeqs A := consFinSeq_mem_finSeqs hxA hs
    refine ⟨consFinSeq x s, hcMem, hcons, (pair_mem_satRel hcMem).mpr ?_⟩
    rwa [envOfFinSeq_consFinSeq hxA hnw hsF]

/-- `Δ₀` characterization of `D = defPowerset A`. -/
def IsDefPowerset (w A F C S D : ZFSet.{u}) : Prop :=
  (∀ y ∈ D, ∃ φ ∈ C, ∃ s ∈ F, DefinesIn w A F S y φ s) ∧
  ∀ φ ∈ C, ∀ s ∈ F, ∃ y ∈ D, DefinesIn w A F S y φ s

theorem isDefPowerset_iff {A D : ZFSet.{u}} :
    IsDefPowerset ZFSet.omega A (finSeqs A) codedFormulas (satRel A) D ↔ D = defPowerset A := by
  constructor
  · rintro ⟨hSub, hEx⟩
    ext y; rw [mem_defPowerset]
    constructor
    · intro hyD
      obtain ⟨c, hcC, s, hsF, hdef⟩ := hSub y hyD
      obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hcC
      obtain ⟨hyA, hspec⟩ := (definesIn_iff hsF).mp hdef
      exact ⟨hyA, φ, s, hsF, hspec⟩
    · rintro ⟨hyA, φ, s, hsF, hspec⟩
      obtain ⟨y', hy'D, hdef'⟩ := hEx _ (codeFormula_mem_codedFormulas φ) s hsF
      obtain ⟨hy'A, hspec'⟩ := (definesIn_iff hsF).mp hdef'
      have heq : y = y' := ZFSet.ext fun x =>
        ⟨fun hx => (hspec' x (hyA hx)).mpr ((hspec x (hyA hx)).mp hx),
         fun hx => (hspec x (hy'A hx)).mpr ((hspec' x (hy'A hx)).mp hx)⟩
      exact heq ▸ hy'D
  · rintro rfl
    refine ⟨fun y hy => ?_, fun c hc s hs => ?_⟩
    · obtain ⟨hyA, φ, s, hsF, hspec⟩ := mem_defPowerset.mp hy
      exact ⟨codeFormula φ, codeFormula_mem_codedFormulas φ, s, hsF,
        (definesIn_iff hsF).mpr ⟨hyA, hspec⟩⟩
    · obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hc
      let y := ZFSet.sep (fun x => Realize { z : ZFSet.{u} | z ∈ A } φ
        (envCons x (envOfFinSeq s))) A
      refine ⟨y, mem_defPowerset.mpr ⟨ZFSet.sep_subset, φ, s, hs, fun x hx => ?_⟩,
        (definesIn_iff hs).mpr ⟨ZFSet.sep_subset, fun x hx => ?_⟩⟩
      · simp only [SetLike.setOfPred_mem_eq, ZFSet.mem_sep, hx, true_and, y]
      · simp only [SetLike.setOfPred_mem_eq, ZFSet.mem_sep, hx, true_and, y]

/-- `Δ₀` lexicographic order on finite sequences `finSeqs A` induced by `(A, R)`. -/
def LexFinSeqLt (w A R s₁ s₂ : ZFSet.{u}) : Prop :=
  ∃ n₁ ∈ w, ∃ n₂ ∈ w, ZFSet.IsFunc n₁ A s₁ ∧ ZFSet.IsFunc n₂ A s₂ ∧
    (n₁ ∈ n₂ ∨ (n₁ = n₂ ∧ ∃ k ∈ n₁,
      (∀ j ∈ k, ∀ v ∈ A, ZFSet.pair j v ∈ s₁ → ZFSet.pair j v ∈ s₂) ∧
      ∃ v₁ ∈ A, ∃ v₂ ∈ A, ZFSet.pair k v₁ ∈ s₁ ∧ ZFSet.pair k v₂ ∈ s₂ ∧ ZFSet.pair v₁ v₂ ∈ R))

theorem lexFinSeqLt_irrefl {A R s : ZFSet.{u}} (hR : IsStrictWellOrder A R) :
    ¬ LexFinSeqLt ZFSet.omega A R s s := by
  rintro ⟨n₁, _, n₂, _, hF1, hF2, hlt | ⟨_, k, _, _, v₁, hv₁A, v₂, _, h1, h2, hv12⟩⟩
  · have heq : n₁ = n₂ := (dom_eq_of_isFunc hF1).symm.trans (dom_eq_of_isFunc hF2)
    exact ZFSet.mem_irrefl _ (heq ▸ hlt)
  · have hv : v₁ = v₂ := (isFunction_of_isFunc hF1).2 k v₁ v₂ h1 h2
    exact hR.2.1 v₁ hv₁A (hv ▸ hv12)

theorem lexFinSeqLt_trans {A R s₁ s₂ s₃ : ZFSet.{u}} (hR : IsStrictWellOrder A R)
    (h12 : LexFinSeqLt ZFSet.omega A R s₁ s₂) (h23 : LexFinSeqLt ZFSet.omega A R s₂ s₃) :
    LexFinSeqLt ZFSet.omega A R s₁ s₃ := by
  obtain ⟨n₁, hn₁, n₂, hn₂, hF1, hF2, hord1⟩ := h12
  obtain ⟨n₂', _, n₃, hn₃, hF2', hF3, hord2⟩ := h23
  have hn2eq : n₂' = n₂ := (dom_eq_of_isFunc hF2').symm.trans (dom_eq_of_isFunc hF2)
  subst hn2eq
  refine ⟨n₁, hn₁, n₃, hn₃, hF1, hF3, ?_⟩
  rcases hord1 with hlt1 | ⟨rfl, k₁, hk₁, heq1, a₁, ha₁, b₁, hb₁, h1a, h2b, hab⟩
  · rcases hord2 with hlt2 | ⟨rfl, _⟩
    · exact Or.inl ((isOrdinal_omega.mem hn₃).isTransitive.mem_trans hlt1 hlt2)
    · exact Or.inl hlt1
  · rcases hord2 with hlt2 | ⟨rfl, k₂, hk₂, heq2, a₂, ha₂, c₂, hc₂, h2a, h3c, hac⟩
    · exact Or.inl hlt2
    · right; refine ⟨rfl, ?_⟩
      rcases ZFSet.IsOrdinal.mem_trichotomous
          ((isOrdinal_omega.mem hn₁).mem hk₁) ((isOrdinal_omega.mem hn₁).mem hk₂) with
          hklt | rfl | hkgt
      · refine ⟨k₁, hk₁, fun j hj v hv h1v => heq2 j
            (((isOrdinal_omega.mem hn₁).mem hk₂).isTransitive.mem_trans hj hklt)
            v hv (heq1 j hj v hv h1v),
          a₁, ha₁, b₁, hb₁, h1a, heq2 k₁ hklt b₁ hb₁ h2b, hab⟩
      · have hba : b₁ = a₂ := (isFunction_of_isFunc hF2).2 k₁ b₁ a₂ h2b h2a
        refine ⟨k₁, hk₁, fun j hj v hv h1v => heq2 j hj v hv (heq1 j hj v hv h1v),
          a₁, ha₁, c₂, hc₂, h1a, h3c, hR.2.2.1 a₁ ha₁ b₁ hb₁ c₂ hc₂ hab (hba ▸ hac)⟩
      · have h1a₂ : ZFSet.pair k₂ a₂ ∈ s₁ := by
          obtain ⟨v, hv, _⟩ := hF1.2 k₂ hk₂
          have hvA : v ∈ A := (ZFSet.pair_mem_prod.mp (hF1.1 hv)).2
          have hv2 := heq1 k₂ hkgt v hvA hv
          have hveq : v = a₂ := (isFunction_of_isFunc hF2).2 k₂ v a₂ hv2 h2a
          exact hveq ▸ hv
        refine ⟨k₂, hk₂, fun j hj v hv h1v => heq2 j hj v hv
            (heq1 j (((isOrdinal_omega.mem hn₁).mem hk₁).isTransitive.mem_trans hj hkgt)
              v hv h1v),
          a₂, ha₂, c₂, hc₂, h1a₂, h3c, hac⟩

theorem lexFinSeqLt_trichotomous {A R s₁ s₂ : ZFSet.{u}} (hR : IsStrictWellOrder A R)
    (hs₁ : s₁ ∈ finSeqs A) (hs₂ : s₂ ∈ finSeqs A) :
    LexFinSeqLt ZFSet.omega A R s₁ s₂ ∨ s₁ = s₂ ∨ LexFinSeqLt ZFSet.omega A R s₂ s₁ := by
  obtain ⟨n₁, hn₁, hF1⟩ := mem_finSeqs.mp hs₁
  obtain ⟨n₂, hn₂, hF2⟩ := mem_finSeqs.mp hs₂
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hn₁) (isOrdinal_omega.mem hn₂) with
    hlt | rfl | hgt
  · exact Or.inl ⟨n₁, hn₁, n₂, hn₂, hF1, hF2, Or.inl hlt⟩
  · by_cases hEq : ∀ j ∈ n₁, apply s₁ j = apply s₂ j
    · right; left
      ext p; constructor
      · intro hp
        obtain ⟨k, hk, v, _, rfl⟩ := ZFSet.mem_prod.mp (hF1.1 hp)
        have hv : v = apply s₁ k := (apply_eq_of_mem (isFunction_of_isFunc hF1) hp).symm
        rw [hv, hEq k hk]
        exact pair_apply_mem (isFunction_of_isFunc hF2) ((dom_eq_of_isFunc hF2).symm ▸ hk)
      · intro hp
        obtain ⟨k, hk, v, _, rfl⟩ := ZFSet.mem_prod.mp (hF2.1 hp)
        have hv : v = apply s₂ k := (apply_eq_of_mem (isFunction_of_isFunc hF2) hp).symm
        rw [hv, ← hEq k hk]
        exact pair_apply_mem (isFunction_of_isFunc hF1) ((dom_eq_of_isFunc hF1).symm ▸ hk)
    · classical
      obtain ⟨j, hjm, hne⟩ : ∃ j ∈ n₁, apply s₁ j ≠ apply s₂ j := by
        by_contra hall; exact hEq fun j hj => by_contra fun hne => hall ⟨j, hj, hne⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn₁
      have hex : ∃ r : ℕ, r < m ∧ apply s₁ (zfNat.{u} r) ≠ apply s₂ (zfNat.{u} r) := by
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hjm (zfNat_mem_omega m))
        exact ⟨r, zfNat_mem_iff.mp hjm, hne⟩
      let r := Nat.find hex
      have hr : r < m ∧ apply s₁ (zfNat.{u} r) ≠ apply s₂ (zfNat.{u} r) := Nat.find_spec hex
      have hrmin : ∀ j < r, apply s₁ (zfNat.{u} j) = apply s₂ (zfNat.{u} j) := fun j hj => by
        by_contra hne; exact Nat.find_min hex hj ⟨lt_trans hj hr.1, hne⟩
      have hrm : zfNat.{u} r ∈ zfNat.{u} m := zfNat_mem_iff.mpr hr.1
      have hv1A : apply s₁ (zfNat.{u} r) ∈ A := apply_mem_codomain hF1 hrm
      have hv2A : apply s₂ (zfNat.{u} r) ∈ A := apply_mem_codomain hF2 hrm
      have hp1 : ZFSet.pair (zfNat.{u} r) (apply s₁ (zfNat.{u} r)) ∈ s₁ :=
        pair_apply_mem (isFunction_of_isFunc hF1) ((dom_eq_of_isFunc hF1).symm ▸ hrm)
      have hp2 : ZFSet.pair (zfNat.{u} r) (apply s₂ (zfNat.{u} r)) ∈ s₂ :=
        pair_apply_mem (isFunction_of_isFunc hF2) ((dom_eq_of_isFunc hF2).symm ▸ hrm)
      rcases hR.2.2.2.1 _ hv1A _ hv2A with hlt | heq | hgt
      · refine Or.inl ⟨zfNat m, zfNat_mem_omega m, zfNat m, zfNat_mem_omega m, hF1, hF2,
          Or.inr ⟨rfl, zfNat r, hrm, fun j hj v _ h1 => ?_, _, hv1A, _, hv2A, hp1, hp2, hlt⟩⟩
        obtain ⟨j', rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega r))
        have hjm : zfNat.{u} j' ∈ zfNat.{u} m :=
          zfNat_mem_iff.mpr (lt_trans (zfNat_mem_iff.mp hj) hr.1)
        have hv : v = apply s₁ (zfNat j') := (apply_eq_of_mem (isFunction_of_isFunc hF1) h1).symm
        rw [hv, hrmin j' (zfNat_mem_iff.mp hj)]
        exact pair_apply_mem (isFunction_of_isFunc hF2) ((dom_eq_of_isFunc hF2).symm ▸ hjm)
      · exact (hr.2 heq).elim
      · refine Or.inr (Or.inr ⟨zfNat m, zfNat_mem_omega m, zfNat m, zfNat_mem_omega m, hF2, hF1,
          Or.inr ⟨rfl, zfNat r, hrm, fun j hj v _ h2 => ?_, _, hv2A, _, hv1A, hp2, hp1, hgt⟩⟩)
        obtain ⟨j', rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega r))
        have hjm : zfNat.{u} j' ∈ zfNat.{u} m :=
          zfNat_mem_iff.mpr (lt_trans (zfNat_mem_iff.mp hj) hr.1)
        have hv : v = apply s₂ (zfNat j') := (apply_eq_of_mem (isFunction_of_isFunc hF2) h2).symm
        rw [hv, ← hrmin j' (zfNat_mem_iff.mp hj)]
        exact pair_apply_mem (isFunction_of_isFunc hF1) ((dom_eq_of_isFunc hF1).symm ▸ hjm)
  · exact Or.inr (Or.inr ⟨n₂, hn₂, n₁, hn₁, hF2, hF1, Or.inl hgt⟩)

theorem wellFounded_lexFinSeqLt {A R : ZFSet.{u}} (hR : IsStrictWellOrder A R) :
    WellFounded (fun s₁ s₂ : { s : ZFSet.{u} // s ∈ finSeqs A } =>
      LexFinSeqLt ZFSet.omega A R s₁.val s₂.val) := by
  let Lt := fun s₁ s₂ : { s : ZFSet.{u} // s ∈ finSeqs A } =>
    LexFinSeqLt ZFSet.omega A R s₁.val s₂.val
  have hLen : ∀ n : ℕ, ∀ s : { s : ZFSet.{u} // s ∈ finSeqs A },
      ZFSet.IsFunc (zfNat.{u} n) A s.val → Acc Lt s := by
    intro n
    refine Nat.strong_induction_on n fun n ih => ?_
    cases n with
    | zero =>
      intro s hsF
      refine Acc.intro s fun t ht => ?_
      obtain ⟨n₁, _, n₂, _, _, hF2, hlt | ⟨rfl, k, hk, _⟩⟩ := ht
      · have hn2 : n₂ = zfNat.{u} 0 := (dom_eq_of_isFunc hF2).symm.trans (dom_eq_of_isFunc hsF)
        exact (ZFSet.notMem_empty _ (hn2 ▸ hlt)).elim
      · have hn1 : n₁ = zfNat.{u} 0 := (dom_eq_of_isFunc hF2).symm.trans (dom_eq_of_isFunc hsF)
        exact (ZFSet.notMem_empty _ (hn1 ▸ hk)).elim
    | succ n =>
      let shiftDown : ZFSet.{u} → ZFSet.{u} := fun s =>
        ZFSet.sep (fun p => ∃ j ∈ zfNat.{u} n, ∃ v ∈ A,
            ZFSet.pair (insert j j) v ∈ s ∧ p = ZFSet.pair j v)
          (ZFSet.prod (zfNat.{u} n) A)
      have hShiftF : ∀ s, ZFSet.IsFunc (zfNat.{u} (n + 1)) A s →
          ZFSet.IsFunc (zfNat.{u} n) A (shiftDown s) := by
        intro s hsF
        refine ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun j hj => ?_⟩
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega n))
        have hr1 : zfNat.{u} (r + 1) ∈ zfNat.{u} (n + 1) :=
          zfNat_mem_iff.mpr
            (Nat.succ_lt_succ (zfNat_mem_iff.mp hj))
        obtain ⟨v, hrv, huniq⟩ := hsF.2 _ hr1
        have hvA : v ∈ A := (ZFSet.pair_mem_prod.mp (hsF.1 hrv)).2
        refine ⟨v, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hvA⟩, zfNat r, hj, v, hvA,
          hrv, rfl⟩, fun w hw => ?_⟩
        obtain ⟨_, j', _, v', _, h', hp⟩ := ZFSet.mem_sep.mp hw
        obtain ⟨hjeq, rfl⟩ := ZFSet.pair_inj.mp hp
        subst hjeq; exact huniq w h'
      have hSubWF : WellFounded (fun u v : { u : ZFSet.{u} // ZFSet.IsFunc (zfNat.{u} n) A u } =>
          Lt ⟨u.val, mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, u.property⟩⟩
             ⟨v.val, mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, v.property⟩⟩) := by
        refine ⟨fun u => ?_⟩
        have hAcc := ih n (Nat.lt_succ_self n)
          ⟨u.val, mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, u.property⟩⟩ u.property
        have hPull : ∀ t : { s : ZFSet.{u} // s ∈ finSeqs A }, Acc Lt t →
            ∀ v : { u : ZFSet.{u} // ZFSet.IsFunc (zfNat.{u} n) A u }, v.val = t.val →
              Acc (fun u v : { u : ZFSet.{u} // ZFSet.IsFunc (zfNat.{u} n) A u } =>
                Lt ⟨u.val, mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, u.property⟩⟩
                   ⟨v.val, mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, v.property⟩⟩) v := by
          intro t ht; induction ht with
          | intro t _ iht =>
            intro v hvt
            refine Acc.intro v fun w hw => iht ⟨w.val, mem_finSeqs.mpr
              ⟨zfNat n, zfNat_mem_omega n, w.property⟩⟩ (by
                change LexFinSeqLt ZFSet.omega A R w.val t.val
                rw [← hvt]; exact hw) w rfl
        exact hPull _ hAcc u rfl
      have hWFprod := WellFounded.prod_lex hR.2.2.2.2 hSubWF
      have hStep : ∀ (p : { a : ZFSet.{u} // a ∈ A } ×
            { u : ZFSet.{u} // ZFSet.IsFunc (zfNat.{u} n) A u }),
          ∀ s : { s : ZFSet.{u} // s ∈ finSeqs A },
            ∀ hsF : ZFSet.IsFunc (zfNat.{u} (n + 1)) A s.val,
            apply s.val (zfNat.{u} 0) = p.1.val → shiftDown s.val = p.2.val → Acc Lt s := by
        intro p
        refine WellFounded.induction
          (C := fun p : { a : ZFSet.{u} // a ∈ A } ×
            { u : ZFSet.{u} // ZFSet.IsFunc (zfNat.{u} n) A u } =>
            ∀ s : { s : ZFSet.{u} // s ∈ finSeqs A },
              ZFSet.IsFunc (zfNat.{u} (n + 1)) A s.val →
              apply s.val (zfNat.{u} 0) = p.1.val → shiftDown s.val = p.2.val → Acc Lt s)
          hWFprod p fun p ihp s hsF h0 hsh => ?_
        refine Acc.intro s fun t ht => ?_
        obtain ⟨n₁, hn₁, n₂, _, hF1, hF2, hlt | ⟨rfl, k, hk, heq, v₁, hv₁A, v₂, hv₂A,
          h1, h2, hv12⟩⟩ := ht
        · have hn2 : n₂ = zfNat.{u} (n + 1) :=
            (dom_eq_of_isFunc hF2).symm.trans (dom_eq_of_isFunc hsF)
          subst hn2
          obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn₁
          exact ih m (zfNat_mem_iff.mp hlt) t hF1
        · have hn1 : n₁ = zfNat.{u} (n + 1) :=
            (dom_eq_of_isFunc hF2).symm.trans (dom_eq_of_isFunc hsF)
          subst hn1
          obtain ⟨r, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive.mem_trans hk (zfNat_mem_omega (n + 1)))
          have h0in : zfNat.{u} 0 ∈ zfNat.{u} (n + 1) :=
            zfNat_mem_iff.mpr (Nat.zero_lt_succ n)
          have ht0A : apply t.val (zfNat.{u} 0) ∈ A := apply_mem_codomain hF1 h0in
          cases r with
          | zero =>
            have ht0eq : apply t.val (zfNat.{u} 0) = v₁ :=
              apply_eq_of_mem (isFunction_of_isFunc hF1) h1
            have hs0eq : apply s.val (zfNat.{u} 0) = v₂ :=
              apply_eq_of_mem (isFunction_of_isFunc hsF) h2
            exact ihp (⟨apply t.val (zfNat 0), ht0A⟩, ⟨shiftDown t.val, hShiftF t.val hF1⟩)
              (Prod.Lex.left _ _ (by
                change ZFSet.pair (apply t.val (zfNat 0)) p.1.val ∈ R
                rw [ht0eq, ← h0, hs0eq]; exact hv12))
              t hF1 rfl rfl
          | succ r =>
            have h0lt : zfNat.{u} 0 ∈ zfNat.{u} (r + 1) :=
              zfNat_mem_iff.mpr (Nat.zero_lt_succ r)
            have ht0s : apply t.val (zfNat.{u} 0) = apply s.val (zfNat.{u} 0) := by
              have hpairT : ZFSet.pair (zfNat.{u} 0) (apply t.val (zfNat.{u} 0)) ∈ t.val :=
                pair_apply_mem (isFunction_of_isFunc hF1) ((dom_eq_of_isFunc hF1).symm ▸ h0in)
              exact (apply_eq_of_mem (isFunction_of_isFunc hsF) (heq _ h0lt _ ht0A hpairT)).symm
            have hSubLt : LexFinSeqLt ZFSet.omega A R (shiftDown t.val) (shiftDown s.val) := by
              have hrn : zfNat.{u} r ∈ zfNat.{u} n :=
                zfNat_mem_iff.mpr
                  (Nat.lt_of_succ_lt_succ (zfNat_mem_iff.mp hk))
              refine ⟨zfNat n, zfNat_mem_omega n, zfNat n, zfNat_mem_omega n,
                hShiftF t.val hF1, hShiftF s.val hsF,
                Or.inr ⟨rfl, zfNat r, hrn, fun j hj v hv hjt => ?_, v₁, hv₁A, v₂, hv₂A, ?_, ?_,
                  hv12⟩⟩
              · obtain ⟨_, j', hj', v', hv', h1', hp⟩ := ZFSet.mem_sep.mp hjt
                obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
                obtain ⟨q, rfl⟩ := mem_omega_iff.mp
                  (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega r))
                have hqlt : zfNat.{u} (q + 1) ∈ zfNat.{u} (r + 1) :=
                  zfNat_mem_iff.mpr
                    (Nat.succ_lt_succ (zfNat_mem_iff.mp hj))
                exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj', hv'⟩, zfNat q, hj',
                  v, hv', heq _ hqlt v hv' h1', rfl⟩
              · exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hrn, hv₁A⟩, zfNat r, hrn,
                  v₁, hv₁A, h1, rfl⟩
              · exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hrn, hv₂A⟩, zfNat r, hrn,
                  v₂, hv₂A, h2, rfl⟩
            have hValEq : (⟨apply t.val (zfNat 0), ht0A⟩ : { a : ZFSet.{u} // a ∈ A }) = p.1 :=
              Subtype.ext (ht0s.trans h0)
            have hLex : Prod.Lex
                (fun x y : { a : ZFSet.{u} // a ∈ A } => ZFSet.pair x.val y.val ∈ R)
                (fun u v : { u : ZFSet.{u} // ZFSet.IsFunc (zfNat.{u} n) A u } =>
                  Lt ⟨u.val, mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, u.property⟩⟩
                     ⟨v.val, mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, v.property⟩⟩)
                (⟨apply t.val (zfNat 0), ht0A⟩, ⟨shiftDown t.val, hShiftF t.val hF1⟩) p := by
              rw [hValEq]
              exact Prod.Lex.right _ (by
                change LexFinSeqLt ZFSet.omega A R (shiftDown t.val) p.2.val
                rw [← hsh]; exact hSubLt)
            exact ihp _ hLex t hF1 rfl rfl
      intro s hsF
      have h0in : zfNat.{u} 0 ∈ zfNat.{u} (n + 1) :=
        zfNat_mem_iff.mpr (Nat.zero_lt_succ n)
      exact hStep (⟨apply s.val (zfNat 0), apply_mem_codomain hsF h0in⟩,
        ⟨shiftDown s.val, hShiftF s.val hsF⟩) s hsF rfl rfl
  refine ⟨fun s => ?_⟩
  obtain ⟨n, hnw, hsF⟩ := mem_finSeqs.mp s.property
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnw
  exact hLen m s hsF

/-- `Δ₀` combined order on `(φ, s) ∈ C × F`: compare `φ` via `O`, then `s` via `LexFinSeqLt`. -/
def CodePairLt (w A O R φ₁ s₁ φ₂ s₂ : ZFSet.{u}) : Prop :=
  ZFSet.pair φ₁ φ₂ ∈ O ∨ (φ₁ = φ₂ ∧ LexFinSeqLt w A R s₁ s₂)

/-- `Δ₀` predicate: `(φ, s)` is the `(O, LexFinSeqLt)`-least pair in `C × F` defining `y`
over `A`. -/
def IsLeastDef (w A F C S O R y φ s : ZFSet.{u}) : Prop :=
  φ ∈ C ∧ s ∈ F ∧ DefinesIn w A F S y φ s ∧
  ∀ φ' ∈ C, ∀ s' ∈ F, DefinesIn w A F S y φ' s' → ¬ CodePairLt w A O R φ' s' φ s

/-- Canonical well-order on `defPowerset A` end-extending `R` on `A`. -/
def defPowersetOrder (A R : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun y₁ y₂ =>
      (y₁ ∈ A ∧ y₂ ∈ A ∧ ZFSet.pair y₁ y₂ ∈ R) ∨
      (y₁ ∈ A ∧ y₂ ∉ A) ∨
      (y₁ ∉ A ∧ y₂ ∉ A ∧
        ∃ φ₁ ∈ codedFormulas.{u}, ∃ s₁ ∈ finSeqs A,
        ∃ φ₂ ∈ codedFormulas.{u}, ∃ s₂ ∈ finSeqs A,
          IsLeastDef ZFSet.omega A (finSeqs A) codedFormulas (satRel A) formOrder R y₁ φ₁ s₁ ∧
          IsLeastDef ZFSet.omega A (finSeqs A) codedFormulas (satRel A) formOrder R y₂ φ₂ s₂ ∧
          CodePairLt ZFSet.omega A formOrder R φ₁ s₁ φ₂ s₂))
    (defPowerset A) (defPowerset A)

/-- `Δ₀` characterization of `R' = defPowersetOrder A R`. -/
def IsDefPowersetOrder (w A F C S O R D R' : ZFSet.{u}) : Prop :=
  (∀ p ∈ R', ∃ y₁ ∈ D, ∃ y₂ ∈ D, p = ZFSet.pair y₁ y₂) ∧
  ∀ y₁ ∈ D, ∀ y₂ ∈ D, ZFSet.pair y₁ y₂ ∈ R' ↔
    (y₁ ∈ A ∧ y₂ ∈ A ∧ ZFSet.pair y₁ y₂ ∈ R) ∨
    (y₁ ∈ A ∧ y₂ ∉ A) ∨
    (y₁ ∉ A ∧ y₂ ∉ A ∧
      ∃ φ₁ ∈ C, ∃ s₁ ∈ F, ∃ φ₂ ∈ C, ∃ s₂ ∈ F,
        IsLeastDef w A F C S O R y₁ φ₁ s₁ ∧
        IsLeastDef w A F C S O R y₂ φ₂ s₂ ∧
        CodePairLt w A O R φ₁ s₁ φ₂ s₂)

theorem isDefPowersetOrder_iff {A R R' : ZFSet.{u}} :
    IsDefPowersetOrder ZFSet.omega A (finSeqs A) codedFormulas (satRel A) formOrder R
      (defPowerset A) R' ↔ R' = defPowersetOrder A R := by
  constructor
  · rintro ⟨hSub, hRel⟩
    ext p; constructor
    · intro hp
      obtain ⟨y₁, hy₁, y₂, hy₂, rfl⟩ := hSub p hp
      exact ZFSet.mem_pairSep.mpr ⟨y₁, hy₁, y₂, hy₂, rfl, (hRel y₁ hy₁ y₂ hy₂).mp hp⟩
    · intro hp
      obtain ⟨y₁, hy₁, y₂, hy₂, rfl, hcond⟩ := ZFSet.mem_pairSep.mp hp
      exact (hRel y₁ hy₁ y₂ hy₂).mpr hcond
  · rintro rfl
    refine ⟨fun p hp => ?_, fun y₁ hy₁ y₂ hy₂ => ?_⟩
    · obtain ⟨y₁, hy₁, y₂, hy₂, rfl, _⟩ := ZFSet.mem_pairSep.mp hp
      exact ⟨y₁, hy₁, y₂, hy₂, rfl⟩
    · rw [defPowersetOrder, ZFSet.mem_pairSep]
      constructor
      · rintro ⟨a, _, b, _, hp, hcond⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hcond
      · intro hcond; exact ⟨y₁, hy₁, y₂, hy₂, rfl, hcond⟩

/-- Every `y ∈ defPowerset A` has a unique `(formOrder, LexFinSeqLt)`-least defining pair `(φ, s)`
when `R` is a strict well-order on `A`. -/
theorem exists_unique_isLeastDef {A R y : ZFSet.{u}} (hR : IsStrictWellOrder A R)
    (hy : y ∈ defPowerset A) :
    ∃ φ ∈ codedFormulas.{u}, ∃ s ∈ finSeqs A,
      IsLeastDef ZFSet.omega A (finSeqs A) codedFormulas (satRel A) formOrder R y φ s := by
  let P := ZFFormula × { s : ZFSet.{u} // s ∈ finSeqs A }
  let PLt : P → P → Prop := Prod.Lex formLt (fun s₁ s₂ => LexFinSeqLt ZFSet.omega A R s₁.val s₂.val)
  have hWF : WellFounded PLt := WellFounded.prod_lex wellFounded_formLt (wellFounded_lexFinSeqLt hR)
  let S : Set P :=
    { p | DefinesIn ZFSet.omega A (finSeqs A) (satRel A) y (codeFormula p.1) p.2.val }
  obtain ⟨hyA, φ₀, s₀, hs₀, hspec₀⟩ := mem_defPowerset.mp hy
  have hSne : S.Nonempty := ⟨(φ₀, ⟨s₀, hs₀⟩), (definesIn_iff hs₀).mpr ⟨hyA, hspec₀⟩⟩
  let m := WellFounded.min hWF S hSne
  have hmS : m ∈ S := WellFounded.min_mem hWF S hSne
  refine ⟨codeFormula m.1, codeFormula_mem_codedFormulas m.1, m.2.val, m.2.property,
    codeFormula_mem_codedFormulas m.1, m.2.property, hmS, fun c' hc' s' hs' hdef' hlt => ?_⟩
  obtain ⟨φ', rfl⟩ := mem_codedFormulas.mp hc'
  have hPLt : PLt (φ', ⟨s', hs'⟩) m := by
    rcases hlt with hO | ⟨heq, hLex⟩
    · exact Prod.Lex.left _ _ (pair_mem_formOrder.mp hO)
    · have hφeq : φ' = m.1 := codeFormula_injective heq
      rw [hφeq]; exact Prod.Lex.right _ hLex
  exact WellFounded.not_lt_min hWF S (show (φ', ⟨s', hs'⟩) ∈ S from hdef') hPLt

/-- If `R` is a strict total well-order on `A`, then `defPowersetOrder A R` is a strict total
well-order on `defPowerset A` that end-extends `R`. -/
theorem isStrictWellOrder_defPowersetOrder {A R : ZFSet.{u}} (hR : IsStrictWellOrder A R) :
    IsStrictWellOrder (defPowerset A) (defPowersetOrder A R) := by
  have hCodeIrrefl : ∀ φ ∈ codedFormulas.{u}, ∀ s ∈ finSeqs A,
      ¬ CodePairLt ZFSet.omega A formOrder R φ s φ s := by
    intro c hc s _ h
    obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hc
    rcases h with hO | ⟨_, hLex⟩
    · exact formLt_irrefl φ (pair_mem_formOrder.mp hO)
    · exact lexFinSeqLt_irrefl hR hLex
  have hCodeTrans : ∀ φ₁ ∈ codedFormulas.{u}, ∀ s₁ ∈ finSeqs A,
      ∀ φ₂ ∈ codedFormulas.{u}, ∀ s₂ ∈ finSeqs A,
      ∀ φ₃ ∈ codedFormulas.{u}, ∀ s₃ ∈ finSeqs A,
      CodePairLt ZFSet.omega A formOrder R φ₁ s₁ φ₂ s₂ →
      CodePairLt ZFSet.omega A formOrder R φ₂ s₂ φ₃ s₃ →
      CodePairLt ZFSet.omega A formOrder R φ₁ s₁ φ₃ s₃ := by
    intro c₁ hc₁ s₁ _ c₂ hc₂ s₂ _ c₃ hc₃ s₃ _ h12 h23
    obtain ⟨φ₁, rfl⟩ := mem_codedFormulas.mp hc₁
    obtain ⟨φ₂, rfl⟩ := mem_codedFormulas.mp hc₂
    obtain ⟨φ₃, rfl⟩ := mem_codedFormulas.mp hc₃
    rcases h12 with hO1 | ⟨heq1, hL1⟩ <;> rcases h23 with hO2 | ⟨heq2, hL2⟩
    · exact Or.inl (pair_mem_formOrder.mpr
        (formLt_trans (pair_mem_formOrder.mp hO1) (pair_mem_formOrder.mp hO2)))
    · rw [← heq2]; exact Or.inl hO1
    · rw [heq1]; exact Or.inl hO2
    · exact Or.inr ⟨heq1.trans heq2, lexFinSeqLt_trans hR hL1 hL2⟩
  have hCodeTrich : ∀ φ₁ ∈ codedFormulas.{u}, ∀ s₁ ∈ finSeqs A,
      ∀ φ₂ ∈ codedFormulas.{u}, ∀ s₂ ∈ finSeqs A,
      CodePairLt ZFSet.omega A formOrder R φ₁ s₁ φ₂ s₂ ∨
      (φ₁ = φ₂ ∧ s₁ = s₂) ∨
      CodePairLt ZFSet.omega A formOrder R φ₂ s₂ φ₁ s₁ := by
    intro c₁ hc₁ s₁ hs₁ c₂ hc₂ s₂ hs₂
    obtain ⟨φ₁, rfl⟩ := mem_codedFormulas.mp hc₁
    obtain ⟨φ₂, rfl⟩ := mem_codedFormulas.mp hc₂
    rcases formLt_trichotomous φ₁ φ₂ with hlt | rfl | hgt
    · exact Or.inl (Or.inl (pair_mem_formOrder.mpr hlt))
    · rcases lexFinSeqLt_trichotomous hR hs₁ hs₂ with hl | rfl | hg
      · exact Or.inl (Or.inr ⟨rfl, hl⟩)
      · exact Or.inr (Or.inl ⟨rfl, rfl⟩)
      · exact Or.inr (Or.inr (Or.inr ⟨rfl, hg⟩))
    · exact Or.inr (Or.inr (Or.inl (pair_mem_formOrder.mpr hgt)))
  have hLeastUniq : ∀ {y φ₁ s₁ φ₂ s₂},
      IsLeastDef ZFSet.omega A (finSeqs A) codedFormulas (satRel A) formOrder R y φ₁ s₁ →
      IsLeastDef ZFSet.omega A (finSeqs A) codedFormulas (satRel A) formOrder R y φ₂ s₂ →
      φ₁ = φ₂ ∧ s₁ = s₂ := by
    intro y φ₁ s₁ φ₂ s₂ h1 h2
    rcases hCodeTrich φ₁ h1.1 s₁ h1.2.1 φ₂ h2.1 s₂ h2.2.1 with hlt | heq | hgt
    · exact (h2.2.2.2 φ₁ h1.1 s₁ h1.2.1 h1.2.2.1 hlt).elim
    · exact heq
    · exact (h1.2.2.2 φ₂ h2.1 s₂ h2.2.1 h2.2.2.1 hgt).elim
  have hPairMem : ∀ {y₁ y₂}, y₁ ∈ defPowerset A → y₂ ∈ defPowerset A →
      (ZFSet.pair y₁ y₂ ∈ defPowersetOrder A R ↔
        (y₁ ∈ A ∧ y₂ ∈ A ∧ ZFSet.pair y₁ y₂ ∈ R) ∨
        (y₁ ∈ A ∧ y₂ ∉ A) ∨
        (y₁ ∉ A ∧ y₂ ∉ A ∧
          ∃ φ₁ ∈ codedFormulas.{u}, ∃ s₁ ∈ finSeqs A,
          ∃ φ₂ ∈ codedFormulas.{u}, ∃ s₂ ∈ finSeqs A,
            IsLeastDef ZFSet.omega A (finSeqs A) codedFormulas (satRel A) formOrder R y₁ φ₁ s₁ ∧
            IsLeastDef ZFSet.omega A (finSeqs A) codedFormulas (satRel A) formOrder R y₂ φ₂ s₂ ∧
            CodePairLt ZFSet.omega A formOrder R φ₁ s₁ φ₂ s₂)) :=
    fun hy₁ hy₂ => (isDefPowersetOrder_iff.mpr rfl).2 _ hy₁ _ hy₂
  refine ⟨fun p hp => ?_, fun x hx hxx => ?_, fun x hx y hy z hz hxy hyz => ?_,
    fun x hx y hy => ?_, ?_⟩
  · obtain ⟨y₁, hy₁, y₂, hy₂, rfl, _⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hy₁, hy₂⟩
  · rcases (hPairMem hx hx).mp hxx with ⟨hxA, _, hRxx⟩ | ⟨hxA, hnxA⟩ |
      ⟨_, _, φ₁, hφ₁, s₁, hs₁, φ₂, _, s₂, _, hL1, hL2, hlt⟩
    · exact hR.2.1 x hxA hRxx
    · exact hnxA hxA
    · obtain ⟨rfl, rfl⟩ := hLeastUniq hL1 hL2
      exact hCodeIrrefl φ₁ hφ₁ s₁ hs₁ hlt
  · rw [hPairMem hx hz]
    rcases (hPairMem hx hy).mp hxy with ⟨hxA, hyA, hRxy⟩ | ⟨hxA, hnyA⟩ |
      ⟨hnxA, hnyA, φ₁, hφ₁, s₁, hs₁, φ₂, hφ₂, s₂, hs₂, hL1, hL2, hlt1⟩
    · rcases (hPairMem hy hz).mp hyz with ⟨_, hzA, hRyz⟩ | ⟨_, hnzA⟩ | ⟨hnyA', _⟩
      · exact Or.inl ⟨hxA, hzA, hR.2.2.1 x hxA y hyA z hzA hRxy hRyz⟩
      · exact Or.inr (Or.inl ⟨hxA, hnzA⟩)
      · exact (hnyA' hyA).elim
    · rcases (hPairMem hy hz).mp hyz with ⟨hyA', _⟩ | ⟨hyA', _⟩ | ⟨_, hnzA, _⟩
      · exact (hnyA hyA').elim
      · exact (hnyA hyA').elim
      · exact Or.inr (Or.inl ⟨hxA, hnzA⟩)
    · rcases (hPairMem hy hz).mp hyz with ⟨hyA', _⟩ | ⟨hyA', _⟩ |
        ⟨_, hnzA, φ₂', _, s₂', _, φ₃, hφ₃, s₃, hs₃, hL2', hL3, hlt2⟩
      · exact (hnyA hyA').elim
      · exact (hnyA hyA').elim
      · obtain ⟨rfl, rfl⟩ := hLeastUniq hL2 hL2'
        exact Or.inr (Or.inr ⟨hnxA, hnzA, φ₁, hφ₁, s₁, hs₁, φ₃, hφ₃, s₃, hs₃, hL1, hL3,
          hCodeTrans φ₁ hφ₁ s₁ hs₁ φ₂ hφ₂ s₂ hs₂ φ₃ hφ₃ s₃ hs₃ hlt1 hlt2⟩)
  · by_cases hxA : x ∈ A <;> by_cases hyA : y ∈ A
    · rcases hR.2.2.2.1 x hxA y hyA with hlt | heq | hgt
      · exact Or.inl ((hPairMem hx hy).mpr (Or.inl ⟨hxA, hyA, hlt⟩))
      · exact Or.inr (Or.inl heq)
      · exact Or.inr (Or.inr ((hPairMem hy hx).mpr (Or.inl ⟨hyA, hxA, hgt⟩)))
    · exact Or.inl ((hPairMem hx hy).mpr (Or.inr (Or.inl ⟨hxA, hyA⟩)))
    · exact Or.inr (Or.inr ((hPairMem hy hx).mpr (Or.inr (Or.inl ⟨hyA, hxA⟩))))
    · obtain ⟨φ₁, hφ₁, s₁, hs₁, hL1⟩ := exists_unique_isLeastDef hR hx
      obtain ⟨φ₂, hφ₂, s₂, hs₂, hL2⟩ := exists_unique_isLeastDef hR hy
      rcases hCodeTrich φ₁ hφ₁ s₁ hs₁ φ₂ hφ₂ s₂ hs₂ with hlt | ⟨rfl, rfl⟩ | hgt
      · exact Or.inl ((hPairMem hx hy).mpr (Or.inr (Or.inr ⟨hxA, hyA, φ₁, hφ₁, s₁, hs₁,
          φ₂, hφ₂, s₂, hs₂, hL1, hL2, hlt⟩)))
      · right; left
        exact ZFSet.ext fun z =>
          ⟨fun hz => (hL2.2.2.1.2 z (hL1.2.2.1.1 hz)).mpr ((hL1.2.2.1.2 z (hL1.2.2.1.1 hz)).mp hz),
           fun hz => (hL1.2.2.1.2 z (hL2.2.2.1.1 hz)).mpr ((hL2.2.2.1.2 z (hL2.2.2.1.1 hz)).mp hz)⟩
      · exact Or.inr (Or.inr ((hPairMem hy hx).mpr (Or.inr (Or.inr ⟨hyA, hxA, φ₂, hφ₂, s₂, hs₂,
          φ₁, hφ₁, s₁, hs₁, hL2, hL1, hgt⟩))))
  · -- Well-foundedness: first all elements of `A` are accessible (from `hR.2.2.2.2`),
    -- then all elements of `defPowerset A \ A` are accessible via `Prod.Lex formLt lexFinSeqLt`.
    let LtD := fun x y : { z : ZFSet.{u} // z ∈ defPowerset A } =>
      ZFSet.pair x.val y.val ∈ defPowersetOrder A R
    have hAccA : ∀ a : { z : ZFSet.{u} // z ∈ A },
        ∀ x : { z : ZFSet.{u} // z ∈ defPowerset A }, x.val = a.val → Acc LtD x := by
      intro a
      refine WellFounded.induction
        (C := fun a : { z : ZFSet.{u} // z ∈ A } =>
          ∀ x : { z : ZFSet.{u} // z ∈ defPowerset A }, x.val = a.val → Acc LtD x)
        hR.2.2.2.2 a fun a iha x hxa => ?_
      refine Acc.intro x fun y hyx => ?_
      have hyx' := (hPairMem y.property x.property).mp hyx
      rw [hxa] at hyx'
      rcases hyx' with ⟨hyA, _, hRya⟩ | ⟨_, hna⟩ | ⟨_, hna, _⟩
      · exact iha ⟨y.val, hyA⟩ hRya y rfl
      · exact (hna a.property).elim
      · exact (hna a.property).elim
    let P := ZFFormula × { s : ZFSet.{u} // s ∈ finSeqs A }
    let PLt : P → P → Prop := Prod.Lex formLt
      (fun s₁ s₂ => LexFinSeqLt ZFSet.omega A R s₁.val s₂.val)
    have hWFP : WellFounded PLt :=
      WellFounded.prod_lex wellFounded_formLt (wellFounded_lexFinSeqLt hR)
    have hAccNew : ∀ p : P, ∀ x : { z : ZFSet.{u} // z ∈ defPowerset A },
        x.val ∉ A →
        IsLeastDef ZFSet.omega A (finSeqs A) codedFormulas (satRel A) formOrder R x.val
          (codeFormula p.1) p.2.val →
        Acc LtD x := by
      intro p
      refine WellFounded.induction
        (C := fun p : P => ∀ x : { z : ZFSet.{u} // z ∈ defPowerset A },
          x.val ∉ A →
          IsLeastDef ZFSet.omega A (finSeqs A) codedFormulas (satRel A) formOrder R x.val
            (codeFormula p.1) p.2.val →
          Acc LtD x)
        hWFP p fun p ihp x hnxA hLx => ?_
      refine Acc.intro x fun y hyx => ?_
      rcases (hPairMem y.property x.property).mp hyx with ⟨_, hxA, _⟩ | ⟨hyA, _⟩ |
        ⟨hnyA, _, φ₁, hφ₁, s₁, hs₁, φ₂, _, s₂, _, hLy, hLx', hlt⟩
      · exact (hnxA hxA).elim
      · exact hAccA ⟨y.val, hyA⟩ y rfl
      · obtain ⟨rfl, rfl⟩ := hLeastUniq hLx hLx'
        obtain ⟨ψ, rfl⟩ := mem_codedFormulas.mp hφ₁
        have hPLt : PLt (ψ, ⟨s₁, hs₁⟩) p := by
          rcases hlt with hO | ⟨heq, hLex⟩
          · exact Prod.Lex.left _ _ (pair_mem_formOrder.mp hO)
          · have hψ : ψ = p.1 := codeFormula_injective heq
            rw [hψ]; exact Prod.Lex.right _ hLex
        exact ihp (ψ, ⟨s₁, hs₁⟩) hPLt y hnyA hLy
    refine ⟨fun x => ?_⟩
    by_cases hxA : x.val ∈ A
    · exact hAccA ⟨x.val, hxA⟩ x rfl
    · obtain ⟨c, hc, s, hs, hLx⟩ := exists_unique_isLeastDef hR x.property
      obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hc
      exact hAccNew (φ, ⟨s, hs⟩) x hxA hLx

end TopologyByExample.Forcing
