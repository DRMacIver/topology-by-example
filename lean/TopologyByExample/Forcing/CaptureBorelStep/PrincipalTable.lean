/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBorelStep.TableExists

/-!
# Existence of principal `BorelTable`s for any Case 2 cone `C_l ↾ B`

We prove:

1. `uniform_isCountableIn`, `uniform_distinct`, `uniform_avoids`,
   `uniform_positive`: uniform definability of positivity modulo countable
   exclusion sets across all transitive models.
2. `evalPosTest` and `decPos`: decode any `a ∈ niceCodeNames` into a
   `checkPool` name that evaluates to the decoded set `A` whenever `A` is a
   positive Borel subset of `B`, and to `B` otherwise.
3. `princFilterName`: for any `checkPool` name `b` always evaluating into
   `(cone.poset hg).P`, construct a `P`-name evaluating to
   `principalFilter M[G] X l (val G B) (val G b)` in every generic extension.
4. `exists_borel_table_principal`: every `BorelConeName P X l B` (with
   `∅ ∈ l`, `X ⊆ ω^ω`, `CHIn`, `|P| ≤ ℵ₁`) admits a complete
   `BorelTable P X l B T`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBorelStep

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta
open CaptureIteration CapturePatterns CaptureFormula TreePoset
open RandomGuess (checks checks_mem mem_checks)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {X l B D a b : ZFSet.{u}}

/-- `Uniform` predicate for `IsCountableIn V (ρ 0)`. -/
theorem uniform_isCountableIn :
    Uniform.{u} fun V _ ρ ↦ IsCountableIn V (ρ 0) := by
  have hinj : Uniform.{u} fun _ _ ρ ↦
      ZFSet.IsFunc (ρ 1) ZFSet.omega.{u} (ρ 0) ∧
      ∀ x₁ ∈ ρ 1, ∀ x₂ ∈ ρ 1, ∀ y ∈ ZFSet.omega.{u},
        ZFSet.pair x₁ y ∈ ρ 0 → ZFSet.pair x₂ y ∈ ρ 0 → x₁ = x₂ := by
    uform
  exact (ex hinj).of_iff fun V _ ρ hρ ↦ by
    change (∃ f ∈ V, ZFSet.IsFunc (ρ 0) ZFSet.omega.{u} f ∧
      ∀ x₁ ∈ ρ 0, ∀ x₂ ∈ ρ 0, ∀ y ∈ ZFSet.omega.{u},
        ZFSet.pair x₁ y ∈ f → ZFSet.pair x₂ y ∈ f → x₁ = x₂) ↔ IsCountableIn V (ρ 0)
    rfl

/-- `Uniform` predicate for `Positive V (ρ 0) (ρ 1) (ρ 2)`. -/
theorem uniform_positive :
    Uniform.{u} fun V _ ρ ↦ Positive V (ρ 0) (ρ 1) (ρ 2) := by
  have hcnt : Uniform.{u} fun V _ ρ ↦ IsCountableIn V (ρ 0) := uniform_isCountableIn
  have hmem_tup : Uniform.{u} fun V _ ρ ↦ ρ 0 ∈ tuples V (ρ 2) (ρ 3) :=
    mem (.var 0) (term_tuples (.var 2) (.var 3))
  have hpair_eq : Uniform.{u} fun _ _ ρ ↦
      ZFSet.pair (ρ 2) (ρ 0) ∈ ρ 3 ∧ ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 3 :=
    (mem (Term.pair (.var 2) (.var 0)) (.var 3)).and
      (mem (Term.pair (.var 1) (.var 0)) (.var 3))
  have hdist : Uniform.{u} fun V _ ρ ↦
      ∀ i ∈ V, i ∈ ρ 3 → ∀ j ∈ V, j ∈ ρ 3 → i ≠ j →
        ¬ ∃ x ∈ V, ZFSet.pair i x ∈ ρ 0 ∧ ZFSet.pair j x ∈ ρ 0 :=
    all (imp (mem (.var 0) (.var 4)) (all (imp (mem (.var 0) (.var 5))
      (imp (eq (.var 1) (.var 0)).not (ex hpair_eq).not))))
  have hav_body : Uniform.{u} fun _ _ ρ ↦
      ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 2 → ρ 0 ∉ ρ 3 :=
    imp (mem (Term.pair (.var 1) (.var 0)) (.var 2)) (mem (.var 0) (.var 3)).not
  have hav : Uniform.{u} fun V _ ρ ↦
      ∀ i ∈ V, i ∈ ρ 3 → ∀ x ∈ V, ZFSet.pair i x ∈ ρ 0 → x ∉ ρ 1 :=
    all (imp (mem (.var 0) (.var 4)) (all hav_body))
  have hbody_ex : Uniform.{u} fun V _ ρ ↦
      ρ 0 ∈ tuples V (ρ 2) (ρ 3) ∧
      (∀ i ∈ V, i ∈ ρ 3 → ∀ j ∈ V, j ∈ ρ 3 → i ≠ j →
        ¬ ∃ x ∈ V, ZFSet.pair i x ∈ ρ 0 ∧ ZFSet.pair j x ∈ ρ 0) ∧
      (∀ i ∈ V, i ∈ ρ 3 → ∀ x ∈ V, ZFSet.pair i x ∈ ρ 0 → x ∉ ρ 1) ∧ ρ 0 ∈ ρ 4 :=
    hmem_tup.and (hdist.and (hav.and (mem (.var 0) (.var 4))))
  have hex : Uniform.{u} fun V _ ρ ↦
      ∃ t ∈ tuples V (ρ 1) (ρ 2), Distinct (ρ 2) t ∧
        CaptureVertices.Avoids (ρ 2) t (ρ 0) ∧ t ∈ ρ 3 :=
    (ex (A := fun V _ t ρ ↦
      t ∈ tuples V (ρ 1) (ρ 2) ∧
      (∀ i ∈ V, i ∈ ρ 2 → ∀ j ∈ V, j ∈ ρ 2 → i ≠ j →
        ¬ ∃ x ∈ V, ZFSet.pair i x ∈ t ∧ ZFSet.pair j x ∈ t) ∧
      (∀ i ∈ V, i ∈ ρ 2 → ∀ x ∈ V, ZFSet.pair i x ∈ t → x ∉ ρ 0) ∧ t ∈ ρ 3)
      hbody_ex).of_iff fun V _ ρ hρ ↦ by
        refine exists_congr fun t ↦ ?_
        constructor
        · rintro ⟨htm, htu, hd, ha, hta⟩
          have htf := ((mem_funsIn (hρ 2) (hρ 1)).mp htu).2
          refine ⟨htu, ?_, ?_, hta⟩
          · intro i hi j hj heq
            by_contra hij
            have hxi := apply_mem_codomain htf hi
            exact hd i (TransitiveModel.trans (hρ 2) hi) hi
              j (TransitiveModel.trans (hρ 2) hj) hj hij
              ⟨apply t i, TransitiveModel.trans (hρ 1) hxi,
                graph htf hi, heq ▸ graph htf hj⟩
          · intro i hi hmemD
            have hxi := apply_mem_codomain htf hi
            exact ha i (TransitiveModel.trans (hρ 2) hi) hi
              (apply t i) (TransitiveModel.trans (hρ 1) hxi) (graph htf hi) hmemD
        · rintro ⟨htu, hd, ha, hta⟩
          have htf := ((mem_funsIn (hρ 2) (hρ 1)).mp htu).2
          refine ⟨TransitiveModel.trans (tuples_mem _ (hρ 1) _ (hρ 2)) htu, htu, ?_, ?_, hta⟩
          · rintro i _ hi j _ hj hij ⟨x, -, hix, hjx⟩
            have h1 := apply_eq_of_mem (isFunction_of_isFunc htf) hix
            have h2 := apply_eq_of_mem (isFunction_of_isFunc htf) hjx
            exact hij (hd i hi j hj (h1.trans h2.symm))
          · intro i _ hi x _ hix hxD
            have h1 := apply_eq_of_mem (isFunction_of_isFunc htf) hix
            exact ha i hi (h1 ▸ hxD)
  have hbody : Uniform.{u} fun V _ ρ ↦
      ρ 0 ⊆ ρ 1 → IsCountableIn V (ρ 0) →
      ∃ t ∈ tuples V (ρ 1) (ρ 2), Distinct (ρ 2) t ∧
        CaptureVertices.Avoids (ρ 2) t (ρ 0) ∧ t ∈ ρ 3 :=
    imp (sub (.var 0) (.var 1)) (imp hcnt hex)
  exact (all hbody).of_iff fun _ _ _ _ ↦ Iff.rfl

/-- Uniform membership test decoding a Borel code name into a positive Borel
subset of `B`, falling back to `B` when the code does not evaluate to one. -/
def evalPosTest : Requirement.{u} where
  test := fun V _ t c xl B ↦
    ∃ X ∈ V, ∃ l ∈ V, xl = ZFSet.pair X l ∧
      ((∃ A ∈ V, HasEval V X l c A ∧ Positive V X l A ∧ A ⊆ B ∧ t ∈ A) ∨
       ((¬ ∃ A ∈ V, HasEval V X l c A ∧ Positive V X l A ∧ A ⊆ B) ∧ t ∈ B))
  uniform := by
    have hev : Uniform.{u} fun V _ ρ ↦ HasEval V (ρ 2) (ρ 1) (ρ 4) (ρ 0) :=
      (uniform_hasEval.reindex
        (fun | 0 => 2 | 1 => 1 | 2 => 4 | _ => 0)).of_iff fun _ _ _ _ ↦ Iff.rfl
    have hpos : Uniform.{u} fun V _ ρ ↦ Positive V (ρ 2) (ρ 1) (ρ 0) :=
      (uniform_positive.reindex
        (fun | 0 => 2 | 1 => 1 | _ => 0)).of_iff fun _ _ _ _ ↦ Iff.rfl
    have hex_good : Uniform.{u} fun V _ ρ ↦
        ∃ A ∈ V, HasEval V (ρ 1) (ρ 0) (ρ 3) A ∧ Positive V (ρ 1) (ρ 0) A ∧ A ⊆ ρ 5 :=
      ex (hev.and (hpos.and (sub (.var 0) (.var 6))))
    have hex_hit : Uniform.{u} fun V _ ρ ↦
        ∃ A ∈ V, HasEval V (ρ 1) (ρ 0) (ρ 3) A ∧ Positive V (ρ 1) (ρ 0) A ∧
          A ⊆ ρ 5 ∧ ρ 2 ∈ A :=
      ex (hev.and (hpos.and ((sub (.var 0) (.var 6)).and (mem (.var 3) (.var 0)))))
    have hdisj := hex_hit.or (hex_good.not.and (mem (.var 2) (.var 5)))
    have hbody := (eq (.var 4) (Term.pair (.var 1) (.var 0))).and hdisj
    exact (ex (ex hbody)).of_iff fun _ _ _ _ ↦ Iff.rfl

/-- Decode a Borel code name `a` into a `checkPool` name evaluating to `A`
whenever `HasEval M[G] X l (val G a) A` and `A ∈ (cone.poset hg).P`, and to
`val G B` otherwise. -/
def decPos (P : ForcingPoset M.carrier) (X l B a : ZFSet.{u}) : ZFSet.{u} :=
  let D := tuples M.carrier X l
  let xl := opairName P.one (check ∅ X) (check ∅ l)
  ZFSet.sep (fun z ↦ ∃ t ∈ D, ∃ p ∈ P.P,
    z = ZFSet.pair (check ∅ t) p ∧
      evalPosTest.Forced M.carrier P.P P.le p (check ∅ t) a xl B)
    (ZFSet.prod (checks ∅ D) P.P)

/-- `decPos` stays in `checkPool M P (tuples M.carrier X l)`. -/
theorem decPos_mem_checkPool (cone : BorelConeName P X l B)
    (ha : a ∈ M.carrier) :
    decPos P X l B a ∈ checkPool M P (tuples M.carrier X l) := by
  let D := tuples M.carrier X l
  have hlv : l ∈ M.carrier := TransitiveModel.trans omega_mem cone.hl
  have hD : D ∈ M.carrier := tuples_mem _ cone.hx _ hlv
  have hPm := P.P_mem
  have hlem := P.le_mem
  let xl := opairName P.one (check ∅ X) (check ∅ l)
  have hxlm : xl ∈ M.carrier :=
    opairName_mem P.one_mem (check_mem (empty_mem _) cone.hx) (check_mem (empty_mem _) hlv)
  have hck : Definable2 M.carrier (fun c t ↦ c = check ∅ t) :=
    ((definable2_check (M := M.carrier) (empty_mem M.carrier)).reindex
      (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hcm : ∀ x ∈ M.carrier, check ∅ x ∈ M.carrier :=
    fun _ hx ↦ check_mem (empty_mem M.carrier) hx
  have hf : Definable2 M.carrier
      (fun p t ↦ evalPosTest.Forced M.carrier P.P P.le p (check ∅ t) a xl B) :=
    evalPosTest.forced_term (.const hPm) (.const hlem) (.var 0)
      (check_term (.var 1)) (.const ha) (.const hxlm) (.const cone.bName.mem)
  have hm : decPos P X l B a ∈ M.carrier := by
    dsimp only [decPos]
    exact sep_mem_of_definable (by zfdef [hck, hcm, hf])
      (prod_mem (checks_mem (empty_mem M.carrier) hD) hPm)
  refine (mem_powersetIn (prod_mem (checks_mem (empty_mem M.carrier) hD) hPm)).mpr ⟨hm, ?_⟩
  dsimp only [decPos]; exact ZFSet.sep_subset

/-- Evaluation behavior of `decPos` in any `P`-generic extension. -/
theorem val_decPos (cone : BorelConeName P X l B)
    (ha : a ∈ niceCodeNames M.carrier P.P P.le l) (hg : IsGeneric P G) :
    (∃ A ∈ (M.extend _ hg).carrier, HasEval (M.extend _ hg).carrier X l (val G a) A ∧
      Positive (M.extend _ hg).carrier X l A ∧ A ⊆ val G B ∧
      val G (decPos P X l B a) = A) ∨
    ((¬ ∃ A ∈ (M.extend _ hg).carrier, HasEval (M.extend _ hg).carrier X l (val G a) A ∧
      Positive (M.extend _ hg).carrier X l A ∧ A ⊆ val G B) ∧
      val G (decPos P X l B a) = val G B) := by
  let D := tuples M.carrier X l
  have hlv : l ∈ M.carrier := TransitiveModel.trans omega_mem cone.hl
  have hD : D ∈ M.carrier := tuples_mem _ cone.hx _ hlv
  have ho : P.one = ∅ := cone.top
  have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hg.one_mem
  have hsub : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
  let xl := opairName P.one (check ∅ X) (check ∅ l)
  have hxl : Name P xl :=
    ⟨opairName_mem P.one_mem (check_mem (empty_mem _) cone.hx) (check_mem (empty_mem _) hlv),
     opairName_isName P.one_mem_P (check_name ho cone.hx).isName (check_name ho hlv).isName⟩
  have hxlV : val G xl = ZFSet.pair X l := by
    rw [val_opairName hg.one_mem, val_check h0, val_check h0]
  have haN : Name P a := niceCodeName_isName ho hlv ha
  have hBsub : val G B ⊆ D := by
    change val G B ⊆ tuples M.carrier X l
    rw [← tuples_eq_ground cone.hx cone.hl hg]
    exact borel_sub (hsub cone.hx) (hsub hlv) (mem_positives.mp (cone.pos G hg)).1
  have hmem_iff {t : ZFSet.{u}} :
      t ∈ val G (decPos P X l B a) ↔ t ∈ D ∧
        ((∃ A ∈ (M.extend _ hg).carrier, HasEval (M.extend _ hg).carrier X l (val G a) A ∧
            Positive (M.extend _ hg).carrier X l A ∧ A ⊆ val G B ∧ t ∈ A) ∨
         ((¬ ∃ A ∈ (M.extend _ hg).carrier, HasEval (M.extend _ hg).carrier X l (val G a) A ∧
            Positive (M.extend _ hg).carrier X l A ∧ A ⊆ val G B) ∧ t ∈ val G B)) := by
    constructor
    · intro ht
      obtain ⟨c, p, hcp, hpG, heq⟩ := Forcing.mem_val.mp ht
      obtain ⟨-, t₀, ht₀, p₀, hp₀, hpair, hf⟩ := ZFSet.mem_sep.mp (by
        dsimp only [decPos] at hcp; exact hcp)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      have htt : t = t₀ := heq.symm.trans (val_check h0 t₀)
      subst htt
      have htest := (evalPosTest.forced_iff
        (check_name ho (TransitiveModel.trans hD ht₀)) haN hxl cone.bName hp₀).mp hf G hg hpG
      obtain ⟨X', -, l', -, hxl', hdisj⟩ := htest
      rw [hxlV] at hxl'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hxl'
      rw [val_check h0] at hdisj
      exact ⟨ht₀, hdisj⟩
    · rintro ⟨htD, hdisj⟩
      have hc := check_name ho (TransitiveModel.trans hD htD)
      have htest : evalPosTest.test (M.extend _ hg).carrier
          (val G (check ∅ t)) (val G a) (val G xl) (val G B) :=
        ⟨X, hsub cone.hx, l, hsub hlv, hxlV, by rwa [val_check h0]⟩
      obtain ⟨p, hpG, hf⟩ := (evalPosTest.truth hc haN hxl cone.bName hg).mp htest
      refine Forcing.mem_val.mpr ⟨check ∅ t, p, ?_, hpG, val_check h0 t⟩
      dsimp only [decPos]
      exact ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨mem_checks.mpr ⟨t, htD, rfl⟩, hg.subset hpG⟩,
          t, htD, p, hg.subset hpG, rfl, hf⟩
  by_cases hex : ∃ A ∈ (M.extend _ hg).carrier,
      HasEval (M.extend _ hg).carrier X l (val G a) A ∧
      Positive (M.extend _ hg).carrier X l A ∧ A ⊆ val G B
  · left
    obtain ⟨A, hAm, hAE, hAP, hAB⟩ := hex
    refine ⟨A, hAm, hAE, hAP, hAB, ZFSet.ext fun t ↦ ?_⟩
    rw [hmem_iff]
    exact ⟨fun ⟨_, h⟩ ↦ h.elim (fun ⟨_, _, hE, _, _, ht⟩ ↦ hAE.unique hE ▸ ht)
        (fun ⟨hn, _⟩ ↦ (hn ⟨A, hAm, hAE, hAP, hAB⟩).elim),
      fun ht ↦ ⟨hBsub (hAB ht), .inl ⟨A, hAm, hAE, hAP, hAB, ht⟩⟩⟩
  · right
    refine ⟨hex, ZFSet.ext fun t ↦ ?_⟩
    rw [hmem_iff]
    exact ⟨fun ⟨_, h⟩ ↦ h.elim (fun ⟨A', hA'm, hA'E, hA'P, hA'B, _⟩ ↦
        (hex ⟨A', hA'm, hA'E, hA'P, hA'B⟩).elim) And.right,
      fun ht ↦ ⟨hBsub ht, .inr ⟨hex, ht⟩⟩⟩

/-- Every `decPos` evaluates inside `(cone.poset hg).P`. -/
theorem val_decPos_mem (cone : BorelConeName P X l B)
    (ha : a ∈ niceCodeNames M.carrier P.P P.le l) (hg : IsGeneric P G) :
    val G (decPos P X l B a) ∈ (cone.poset hg).P := by
  have hsub : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
  have hlv : l ∈ M.carrier := TransitiveModel.trans omega_mem cone.hl
  rcases val_decPos cone ha hg with ⟨A, -, hAE, hAP, hAB, heq⟩ | ⟨-, heq⟩
  · rw [heq]
    exact mem_restrictBelow.mpr ⟨mem_positives.mpr ⟨hAE.borel (hsub cone.hx) (hsub hlv), hAP⟩, hAB⟩
  · rw [heq]
    exact mem_restrictBelow.mpr ⟨cone.pos G hg, fun _ h ↦ h⟩

/-- Every condition in `(cone.poset hg).P` is represented by `decPos P X l B a`
for some `a ∈ niceCodeNames`. -/
theorem exists_decPos_eq (cone : BorelConeName P X l B)
    (hl0 : (∅ : ZFSet.{u}) ∈ l)
    (hreals : ∀ x ∈ X, x ∈ ZFSet.funs ZFSet.omega.{u} ZFSet.omega.{u})
    (hg : IsGeneric P G) {A : ZFSet.{u}} (hA : A ∈ (cone.poset hg).P) :
    ∃ a ∈ niceCodeNames M.carrier P.P P.le l, val G (decPos P X l B a) = A := by
  have hsub : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
  have hlv : l ∈ M.carrier := TransitiveModel.trans omega_mem cone.hl
  have ho : P.one = ∅ := cone.top
  obtain ⟨hAp, hAB⟩ := mem_restrictBelow.mp hA
  obtain ⟨hAb, hApos⟩ := mem_positives.mp hAp
  have hAm : A ∈ (M.extend P hg).carrier :=
    TransitiveModel.trans (borel_mem (X := X) (m := l) (hsub cone.hx) (hsub hlv)) hAb
  have hreal : ∀ t ∈ tuples (M.extend P hg).carrier X l,
      apply (apply t ∅) ∅ ∈ ZFSet.omega.{u} := by
    intro t ht
    have htf := (mem_tuples (hsub cone.hx) cone.hl).mp ht
    exact apply_mem_codomain (ZFSet.mem_funs.mp (hreals _ (apply_mem_codomain htf hl0)))
      (zfNat_mem_omega 0)
  obtain ⟨C, hCm, hCE⟩ := exists_code_of_borel (hsub cone.hx) cone.hl hl0 hreal hAb
  obtain ⟨c₀, hc₀m, hc₀n, rfl⟩ := hCm
  have hBmem := codeBase_mem (V := M.carrier) hlv
  have hf : Definable2 M.carrier (fun p t ↦
      (⟨fun _ _ x a _ _ ↦ x ∈ a, by uform⟩ : Requirement.{u}).Forced
        M.carrier P.P P.le p (check ∅ t) c₀ c₀ c₀) :=
    (⟨fun _ _ x a _ _ ↦ x ∈ a, by uform⟩ : Requirement.{u}).forced_term
      (.const P.P_mem) (.const P.le_mem) (.var 0)
      (check_term (.var 1)) (.const hc₀m) (.const hc₀m) (.const hc₀m)
  let c₁ := ZFSet.sep (fun z ↦ ∃ t ∈ codeBase l, ∃ p ∈ P.P,
    z = ZFSet.pair (check ∅ t) p ∧
      (⟨fun _ _ x a _ _ ↦ x ∈ a, by uform⟩ : Requirement.{u}).Forced
        M.carrier P.P P.le p (check ∅ t) c₀ c₀ c₀)
    (ZFSet.prod (checks ∅ (codeBase l)) P.P)
  have hck : Definable2 M.carrier (fun c t ↦ c = check ∅ t) :=
    ((definable2_check (M := M.carrier) (empty_mem M.carrier)).reindex
      (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hcm : ∀ x ∈ M.carrier, check ∅ x ∈ M.carrier :=
    fun _ hx ↦ check_mem (empty_mem M.carrier) hx
  have hc₁m : c₁ ∈ M.carrier := by
    have hpr := prod_mem (checks_mem (empty_mem M.carrier) hBmem) P.P_mem
    have hdp : Definable1 M.carrier fun z ↦
        ∃ t ∈ codeBase l, ∃ p ∈ P.P,
          z = ZFSet.pair (check ∅ t) p ∧
            (⟨fun _ _ x a _ _ ↦ x ∈ a, by uform⟩ : Requirement.{u}).Forced
              M.carrier P.P P.le p (check ∅ t) c₀ c₀ c₀ := by
      have hbody : DefinablePred M.carrier fun ρ ↦
          ρ 2 = ZFSet.pair (check ∅ (ρ 1)) (ρ 0) ∧
            (⟨fun _ _ x a _ _ ↦ x ∈ a, by uform⟩ : Requirement.{u}).Forced
              M.carrier P.P P.le (ρ 0) (check ∅ (ρ 1)) c₀ c₀ c₀ := by
        have h1 : DefinablePred M.carrier fun ρ ↦ ρ 2 = ZFSet.pair (check ∅ (ρ 1)) (ρ 0) :=
          (DefinablePred.ex'
            (P := fun c ρ ↦ c = check ∅ (ρ 1) ∧ ρ 2 = ZFSet.pair c (ρ 0))
            (((hck.reindex (fun | 0 => 0 | _ => 2)).of_iff fun _ _ ↦ Iff.rfl).and
              (DefinablePred.eq' (DefTerm.var 3)
                (DefTerm.pair (DefTerm.var 0) (DefTerm.var 1))))).of_iff
            fun ρ hρ ↦ by
              constructor
              · rintro ⟨c, -, rfl, heq⟩; exact heq
              · intro heq; exact ⟨check ∅ (ρ 1), hcm _ (hρ 1), rfl, heq⟩
        exact h1.and ((hf.reindex (fun | 0 => 0 | _ => 1)).of_iff fun _ _ ↦ Iff.rfl)
      have h2 := DefinablePred.bex_const (P := fun ρ ↦
          ρ 2 = ZFSet.pair (check ∅ (ρ 1)) (ρ 0) ∧
            (⟨fun _ _ x a _ _ ↦ x ∈ a, by uform⟩ : Requirement.{u}).Forced
              M.carrier P.P P.le (ρ 0) (check ∅ (ρ 1)) c₀ c₀ c₀)
        TransitiveModel.trans P.P_mem hbody
      exact (DefinablePred.bex_const TransitiveModel.trans hBmem h2).of_iff fun _ _ ↦ Iff.rfl
    exact sep_mem_of_definable hdp hpr
  have hc₁_val : ∀ H, IsGeneric P H → val H c₁ = val H c₀ ∩ codeBase l := by
    intro H hH
    have h0 : (∅ : ZFSet.{u}) ∈ H := ho ▸ hH.one_mem
    let mReq : Requirement.{u} := ⟨fun _ _ x a _ _ ↦ x ∈ a, by uform⟩
    ext t; rw [ZFSet.mem_inter]
    constructor
    · intro ht
      obtain ⟨c, p, hcp, hpH, heq⟩ := Forcing.mem_val.mp ht
      obtain ⟨-, t₀, ht₀, p₀, hp₀, hpair, hforc⟩ := ZFSet.mem_sep.mp hcp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      have htt : t = t₀ := heq.symm.trans (val_check h0 t₀); subst htt
      have hmem := (mReq.forced_iff (check_name ho (TransitiveModel.trans hBmem ht₀))
        ⟨hc₀m, hc₀n⟩ ⟨hc₀m, hc₀n⟩ ⟨hc₀m, hc₀n⟩ hp₀).mp hforc H hH hpH
      change val H (check ∅ t) ∈ val H c₀ at hmem
      exact ⟨by rwa [val_check h0] at hmem, ht₀⟩
    · rintro ⟨htc, htB⟩
      have hchk := check_name ho (TransitiveModel.trans hBmem htB)
      have hmem : val H (check ∅ t) ∈ val H c₀ := by rwa [val_check h0]
      obtain ⟨p, hpH, hforc⟩ := (mReq.truth hchk ⟨hc₀m, hc₀n⟩ ⟨hc₀m, hc₀n⟩ ⟨hc₀m, hc₀n⟩ hH).mp hmem
      exact Forcing.mem_val.mpr ⟨check ∅ t, p, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨mem_checks.mpr ⟨t, htB, rfl⟩, hH.subset hpH⟩,
          t, htB, p, hH.subset hpH, rfl, hforc⟩, hpH, val_check h0 t⟩
  have hc₁_eq : val G c₁ = val G c₀ := by
    rw [hc₁_val G hg]
    exact ZFSet.ext fun x ↦ ⟨fun h ↦ (ZFSet.mem_inter.mp h).1,
      fun h ↦ ZFSet.mem_inter.mpr ⟨h, hCE.1 h⟩⟩
  obtain ⟨a, ha, hval_eq⟩ := niceCodeNames_represents ho hlv
    (CaptureBranch.name_of_subset ho hc₁m ZFSet.sep_subset)
    (fun H hH ↦ by rw [hc₁_val H hH]; exact fun _ h ↦ (ZFSet.mem_inter.mp h).2)
  refine ⟨a, ha, ?_⟩
  have hAE : HasEval (M.extend _ hg).carrier X l (val G a) A := by rwa [hval_eq G hg, hc₁_eq]
  rcases val_decPos cone ha hg with ⟨A', -, hA'E, -, -, heq⟩ | ⟨hn, -⟩
  · rw [heq, hA'E.unique hAE]
  · exact (hn ⟨A, hAm, hAE, hApos, hAB⟩).elim

/-- Uniform test for membership in the principal filter generated by `b`. -/
def princMemTest : Requirement.{u} where
  test := fun _ _ c b _ _ ↦ b ⊆ c
  uniform := by uform

/-- The ground `P`-name for the principal filter generated by `val G b`
inside `(cone.poset hg).P`. -/
def princFilterName (P : ForcingPoset M.carrier) (X l B b : ZFSet.{u}) : ZFSet.{u} :=
  let D := tuples M.carrier X l
  ZFSet.sep (fun z ↦ ∃ a ∈ niceCodeNames M.carrier P.P P.le l, ∃ p ∈ P.P,
    z = ZFSet.pair (decPos P X l B a) p ∧
      princMemTest.Forced M.carrier P.P P.le p (decPos P X l B a) b b b)
    (ZFSet.prod (checkPool M P D) P.P)

/-- Helper: definability of `y = decPos P X l B a`. -/
private theorem def_decPos (cone : BorelConeName P X l B) :
    Definable2 M.carrier fun y a ↦ y = decPos P X l B a := by
  let D := tuples M.carrier X l
  have hlv : l ∈ M.carrier := TransitiveModel.trans omega_mem cone.hl
  have hD : D ∈ M.carrier := tuples_mem _ cone.hx _ hlv
  have hPm := P.P_mem
  have hlem := P.le_mem
  let xl := opairName P.one (check ∅ X) (check ∅ l)
  have hxlm : xl ∈ M.carrier :=
    opairName_mem P.one_mem (check_mem (empty_mem _) cone.hx) (check_mem (empty_mem _) hlv)
  have hck : Definable2 M.carrier (fun c t ↦ c = check ∅ t) :=
    ((definable2_check (M := M.carrier) (empty_mem M.carrier)).reindex
      (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hcm : ∀ x ∈ M.carrier, check ∅ x ∈ M.carrier :=
    fun _ hx ↦ check_mem (empty_mem M.carrier) hx
  have hforc : Definable3 M.carrier
      (fun p t a ↦ evalPosTest.Forced M.carrier P.P P.le p (check ∅ t) a xl B) :=
    evalPosTest.forced_term (.const hPm) (.const hlem) (.var 0)
      (check_term (.var 1)) (.var 2) (.const hxlm) (.const cone.bName.mem)
  refine CaptureTraces.definable_op₁ (decPos P X l B)
    (fun a ha ↦ TransitiveModel.trans (checkPool_mem hD) (decPos_mem_checkPool cone ha)) ?_
  have hpr := prod_mem (checks_mem (empty_mem M.carrier) hD) hPm
  have h : Definable2 M.carrier fun z a ↦
      z ∈ ZFSet.prod (checks ∅ D) P.P ∧ ∃ t ∈ D, ∃ p ∈ P.P,
        z = ZFSet.pair (check ∅ t) p ∧
          evalPosTest.Forced M.carrier P.P P.le p (check ∅ t) a xl B := by
    zfdef [hck, hcm, hforc]
  exact h.of_iff fun _ _ ↦ by
    change (_ ∈ _ ∧ _) ↔ _ ∈ decPos P X l B _
    dsimp only [decPos]
    rw [ZFSet.mem_sep]

/-- `princFilterName` is a valid `P`-name evaluating to
`principalFilter M[G] X l (val G B) (val G b)` in every generic extension. -/
theorem princFilterName_spec (cone : BorelConeName P X l B)
    (hl0 : (∅ : ZFSet.{u}) ∈ l)
    (hreals : ∀ x ∈ X, x ∈ ZFSet.funs ZFSet.omega.{u} ZFSet.omega.{u})
    (hb : b ∈ checkPool M P (tuples M.carrier X l)) :
    Name P (princFilterName P X l B b) ∧
    ∀ G, ∀ hg : IsGeneric P G,
      val G (princFilterName P X l B b) =
        principalFilter (M.extend _ hg).carrier X l (val G B) (val G b) := by
  let D := tuples M.carrier X l
  have hlv : l ∈ M.carrier := TransitiveModel.trans omega_mem cone.hl
  have hD : D ∈ M.carrier := tuples_mem _ cone.hx _ hlv
  have hCP := checkPool_mem (M := M) (P := P) hD
  have hPm := P.P_mem
  have hlem := P.le_mem
  have hNC := niceCodeNames_mem hPm hlem hlv
  have hbm : b ∈ M.carrier := TransitiveModel.trans hCP hb
  have hd_dec := def_decPos cone
  have hdec_m : ∀ x ∈ M.carrier, decPos P X l B x ∈ M.carrier :=
    fun x hx ↦ TransitiveModel.trans hCP (decPos_mem_checkPool cone hx)
  have hf : Definable2 M.carrier fun p c ↦
      princMemTest.Forced M.carrier P.P P.le p c b b b :=
    princMemTest.forced_term (.const hPm) (.const hlem) (.var 0) (.var 1)
      (.const hbm) (.const hbm) (.const hbm)
  have hm : princFilterName P X l B b ∈ M.carrier := by
    dsimp only [princFilterName]
    exact sep_mem_of_definable (by zfdef [hd_dec, hdec_m, hf]) (prod_mem hCP hPm)
  have hn : Name P (princFilterName P X l B b) :=
    ⟨hm, isName_iff.mpr fun z hz ↦ by
      dsimp only [princFilterName] at hz
      obtain ⟨c, hc, p, hp, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
      exact ⟨c, p, rfl, hp, (isName_of_mem_checkPool cone.top hD hc).isName⟩⟩
  refine ⟨hn, fun G hg ↦ ?_⟩
  have hbN := isName_of_mem_checkPool cone.top hD hb
  ext A
  rw [mem_principalFilter]
  constructor
  · intro hA
    obtain ⟨c, p, hcp, hpG, heq⟩ := Forcing.mem_val.mp hA
    obtain ⟨-, a, ha, p₀, hp₀, hpair, hforc⟩ := ZFSet.mem_sep.mp (by
      dsimp only [princFilterName] at hcp; exact hcp)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    have hcN := isName_of_mem_checkPool cone.top hD
      (decPos_mem_checkPool cone (TransitiveModel.trans hNC ha))
    have hsub := (princMemTest.forced_iff hcN hbN hbN hbN hp₀).mp hforc G hg hpG
    change val G b ⊆ val G (decPos P X l B a) at hsub
    obtain ⟨hAp, hAB⟩ := mem_restrictBelow.mp (val_decPos_mem cone ha hg)
    rw [← heq]
    exact ⟨hAp, hAB, hsub⟩
  · rintro ⟨hAp, hAB, hsub⟩
    obtain ⟨a, ha, hval⟩ := exists_decPos_eq cone hl0 hreals hg (mem_restrictBelow.mpr ⟨hAp, hAB⟩)
    have hcCP := decPos_mem_checkPool cone (TransitiveModel.trans hNC ha)
    have hcN := isName_of_mem_checkPool cone.top hD hcCP
    have htest : princMemTest.test (M.extend _ hg).carrier
        (val G (decPos P X l B a)) (val G b) (val G b) (val G b) := by
      change val G b ⊆ val G (decPos P X l B a); rwa [hval]
    obtain ⟨p, hpG, hforc⟩ := (princMemTest.truth hcN hbN hbN hbN hg).mp htest
    refine Forcing.mem_val.mpr ⟨decPos P X l B a, p, ?_, hpG, hval⟩
    dsimp only [princFilterName]
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hcCP, hg.subset hpG⟩,
      a, ha, p, hg.subset hpG, rfl, hforc⟩

/-- Every `BorelConeName P X l B` (with `∅ ∈ l`, `X ⊆ ω^ω`, `CHIn`, `|P| ≤ ℵ₁`)
admits a complete `BorelTable P X l B T`. -/
theorem exists_borel_table_principal (cone : BorelConeName P X l B)
    (hCH : CHIn M.carrier) (hsize : HasInjectionIn M.carrier P.P (aleph1In M.carrier))
    (hl0 : (∅ : ZFSet.{u}) ∈ l)
    (hreals : ∀ x ∈ X, x ∈ ZFSet.funs ZFSet.omega.{u} ZFSet.omega.{u}) :
    ∃ T, BorelTable P X l B T := by
  let D := tuples M.carrier X l
  have hlv : l ∈ M.carrier := TransitiveModel.trans omega_mem cone.hl
  have hD : D ∈ M.carrier := tuples_mem _ cone.hx _ hlv
  have hCP := checkPool_mem (M := M) (P := P) hD
  have hκ := aleph1In_mem (M := M.carrier)
  have hPm := P.P_mem
  have hlem := P.le_mem
  have hNC := niceCodeNames_mem hPm hlem hlv
  have hNC_size := niceCodeNames_size hCH cone.ccc hsize cone.hl
  -- Choose a fallback `a₀ ∈ niceCodeNames` representing `B`.
  have hBsub : ∀ G, IsGeneric P G → val G B ⊆ D := fun G hg ↦ by
    have hsub : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
    change val G B ⊆ tuples M.carrier X l
    rw [← tuples_eq_ground cone.hx cone.hl hg]
    exact borel_sub (hsub cone.hx) (hsub hlv) (mem_positives.mp (cone.pos G hg)).1
  obtain ⟨b₀, hb₀, hb₀_val⟩ := normalize_to_checkPool cone.top hD cone.bName hBsub
  -- Surject `aleph1In M.carrier` onto `insert b₀ { decPos a | a ∈ niceCodeNames }`.
  let basePool := insert b₀
    (ZFSet.sep (fun c ↦ ∃ a ∈ niceCodeNames M.carrier P.P P.le l, c = decPos P X l B a)
      (checkPool M P D))
  have hd_dec := def_decPos cone
  have hbm : b₀ ∈ M.carrier := TransitiveModel.trans hCP hb₀
  have hbp_mem : basePool ∈ M.carrier :=
    insert_mem hbm (sep_mem_of_definable (by zfdef [hd_dec]) hCP)
  have hbp_sub : basePool ⊆ checkPool M P D :=
    fun _ hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hb₀) (ZFSet.sep_subset ·)
  obtain ⟨ncInj, hncM, hncF, hncI⟩ := hNC_size
  let R (n c : ZFSet.{u}) : Prop :=
    (∃ a ∈ niceCodeNames M.carrier P.P P.le l, ZFSet.pair a n ∈ ncInj ∧ c = decPos P X l B a) ∨
    ((∀ a ∈ niceCodeNames M.carrier P.P P.le l, ZFSet.pair a n ∉ ncInj) ∧ c = b₀)
  have hR : Definable2 M.carrier R := by unfold R; zfdef [hd_dec]
  obtain ⟨f, hfm, hff, hfr⟩ := exists_selector_of_definable hκ hbp_mem hR fun n _ ↦ by
    by_cases h : ∃ a ∈ niceCodeNames M.carrier P.P P.le l, ZFSet.pair a n ∈ ncInj
    · obtain ⟨a, ha, hap⟩ := h
      exact ⟨decPos P X l B a, ZFSet.mem_insert_of_mem b₀
        (ZFSet.mem_sep.mpr ⟨decPos_mem_checkPool cone (TransitiveModel.trans hNC ha), a, ha, rfl⟩),
        .inl ⟨a, ha, hap, rfl⟩⟩
    · push Not at h
      exact ⟨b₀, ZFSet.mem_insert b₀ _, .inr ⟨h, rfl⟩⟩
  have hf_onto : ∀ a ∈ niceCodeNames M.carrier P.P P.le l,
      ∃ n ∈ aleph1In M.carrier, apply f n = decPos P X l B a := by
    intro a ha
    let n := apply ncInj a
    have hn : n ∈ aleph1In M.carrier := apply_mem_codomain hncF ha
    have h2 : ZFSet.pair a n ∈ ncInj := graph hncF ha
    refine ⟨n, hn, ?_⟩
    rcases hfr n hn with ⟨a', ha', hap', heq⟩ | ⟨hno, -⟩
    · rw [heq, hncI a' ha' a ha n hn hap' h2]
    · exact (hno a ha h2).elim
  have hf_pos : ∀ G, ∀ hg : IsGeneric P G, ∀ n ∈ aleph1In M.carrier,
      val G (apply f n) ∈ (cone.poset hg).P := by
    intro G hg n hn
    rcases hfr n hn with ⟨a, ha, -, heq⟩ | ⟨-, heq⟩
    · rw [heq]; exact val_decPos_mem cone ha hg
    · rw [heq, hb₀_val G hg]; exact mem_restrictBelow.mpr ⟨cone.pos G hg, fun _ h ↦ h⟩
  -- Build the `aleph1In`-indexed family `g(n) := princFilterName (apply f n)`.
  have hf_def : Definable2 M.carrier fun y b ↦ y = princFilterName P X l B b := by
    have hdec_m : ∀ x ∈ M.carrier, decPos P X l B x ∈ M.carrier :=
      fun x hx ↦ TransitiveModel.trans hCP (decPos_mem_checkPool cone hx)
    refine CaptureTraces.definable_op₁ (princFilterName P X l B)
      (fun b hb ↦ by
        have hf2 : Definable2 M.carrier fun p c ↦
            princMemTest.Forced M.carrier P.P P.le p c b b b :=
          princMemTest.forced_term (.const hPm) (.const hlem) (.var 0) (.var 1)
            (.const hb) (.const hb) (.const hb)
        dsimp only [princFilterName]
        exact sep_mem_of_definable (by zfdef [hd_dec, hdec_m, hf2]) (prod_mem hCP hPm)) ?_
    have hf3 : Definable3 M.carrier fun p c b ↦
        princMemTest.Forced M.carrier P.P P.le p c b b b :=
      princMemTest.forced_term (.const hPm) (.const hlem) (.var 0) (.var 1)
        (.var 2) (.var 2) (.var 2)
    have hpr := prod_mem hCP hPm
    have h : Definable2 M.carrier fun z b ↦
        z ∈ ZFSet.prod (checkPool M P D) P.P ∧
        ∃ a ∈ niceCodeNames M.carrier P.P P.le l, ∃ p ∈ P.P,
          z = ZFSet.pair (decPos P X l B a) p ∧
            princMemTest.Forced M.carrier P.P P.le p (decPos P X l B a) b b b := by
      zfdef [hd_dec, hdec_m, hf3]
    exact h.of_iff fun _ _ ↦ by
      change (_ ∈ _ ∧ _) ↔ _ ∈ princFilterName P X l B _
      dsimp only [princFilterName]
      rw [ZFSet.mem_sep]
  let g := ZFSet.pairSep (fun n F ↦ F = princFilterName P X l B (apply f n))
    (aleph1In M.carrier) (powersetIn M.carrier (ZFSet.prod (checkPool M P D) P.P))
  have hgm : g ∈ M.carrier :=
    pairSep_mem (by zfdef [hf_def, def_app, app_mem]) hκ (powersetIn_mem (prod_mem hCP hPm))
  have hgf : ZFSet.IsFunc (aleph1In M.carrier)
      (powersetIn M.carrier (ZFSet.prod (checkPool M P D) P.P)) g := by
    refine ⟨Filling.pairSep_subset, fun n hn ↦ ?_⟩
    have hbn := hbp_sub (apply_mem_codomain hff hn)
    have hFm := (princFilterName_spec cone hl0 hreals hbn).1.mem
    exact ⟨princFilterName P X l B (apply f n),
      Filling.pair_mem_pairSep.mpr ⟨hn, (mem_powersetIn (prod_mem hCP hPm)).mpr
        ⟨hFm, by dsimp only [princFilterName]; exact ZFSet.sep_subset⟩, rfl⟩,
      fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩
  have hgapp {n : ZFSet.{u}} (hn : n ∈ aleph1In M.carrier) :
      apply g n = princFilterName P X l B (apply f n) := by
    have hbn := hbp_sub (apply_mem_codomain hff hn)
    have hFm := (princFilterName_spec cone hl0 hreals hbn).1.mem
    exact apply_eq_of_mem (isFunction_of_isFunc hgf)
      (Filling.pair_mem_pairSep.mpr ⟨hn, (mem_powersetIn (prod_mem hCP hPm)).mpr
        ⟨hFm, by dsimp only [princFilterName]; exact ZFSet.sep_subset⟩, rfl⟩)
  obtain ⟨T, hT, -⟩ := exists_borel_table_of_guides cone hCH hsize hl0 hreals
    hgm (isFunction_of_isFunc hgf) (fun n hn ↦ (dom_eq_of_isFunc hgf).symm ▸ hn)
    (fun n hn ↦ by
      rw [hgapp hn]
      exact (princFilterName_spec cone hl0 hreals (hbp_sub (apply_mem_codomain hff hn))).1)
    (fun G hg n hn ↦ by
      have hsub : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
      rw [hgapp hn, (princFilterName_spec cone hl0 hreals
        (hbp_sub (apply_mem_codomain hff hn))).2 G hg]
      obtain ⟨hp, hAB⟩ := mem_restrictBelow.mp (hf_pos G hg n hn)
      exact principalFilter_isBorelFilter (hsub cone.hx) (hsub hlv) (cone.pos G hg) hp hAB)
    (fun G hg A hA ↦ by
      obtain ⟨a, ha, hval⟩ := exists_decPos_eq cone hl0 hreals hg hA
      obtain ⟨n, hn, hfn⟩ := hf_onto a ha
      refine ⟨n, hn, ?_⟩
      rw [hgapp hn, (princFilterName_spec cone hl0 hreals
        (hbp_sub (apply_mem_codomain hff hn))).2 G hg, hfn, hval]
      obtain ⟨hp, hAB⟩ := mem_restrictBelow.mp hA
      exact mem_self_principalFilter hp hAB)
  exact ⟨T, hT⟩

end TopologyByExample.Forcing.CaptureBorelStep
