/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.GuideLiftName
public import TopologyByExample.Forcing.CaptureWideModels.LiftedGuideCode
public import TopologyByExample.Forcing.CaptureWideModels.RemapBorelBuild
public import TopologyByExample.Forcing.CaptureWideModels.RemapStepBorel
import TopologyByExample.Forcing.FormulaMeta.Lib

/-!
# Coherent `BorelTable` sequence from `GuideLiftName` and `LiftedGuideCode`

Connects `GuideLiftName.exists_guideLiftSeq_name`, `LiftedGuideCode`,
`CaptureBorelStep.exists_borel_table_of_guides_code`, and
`RemapBorelSplice.splice_borel_core` to construct the complete coherent
sequence `B, T : ℕ → ZFSet` required by `RemapStageData.push_borel_remap`:

1. `uniform_evalCodeOn` and `uniform_mem_positives_l`: `TreePoset.Uniform`
   characterizations used to define forcing names for `liftedGuideCode`
   directly inside `M.carrier`.
2. `guide0Req`, `good0Req`, and `liftClauseReq`: `CaptureEvents.Requirement`
   wrappers encoding the exact stage-0 and stage-`n > 0` membership clauses
   of `LiftedGuideCode.liftedGuideCode`.
3. `exists_liftedGuideCode_name_zero` and `exists_liftedGuideCode_name_pos`:
   concrete `P_n`-names `g_n ∈ M.carrier` evaluating in every generic
   extension to `r ↦ liftedGuideCode W₀ W_n X (val G₀ B₀) (val G₀ Φ_name) r x_n l n`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureBorelStep CaptureTheta
open CaptureFormula TreePoset

/-! ### 1. `Uniform` helpers for `cantorRealsIn`, `evalCodeOn`, and `positives` -/

/-- `CaptureFormula.Term` for `zfNat.{u} k`. -/
private theorem term_zfNat_bts (k : ℕ) : CaptureFormula.Term.{u} fun _ _ _ ↦ zfNat.{u} k :=
  FormulaMeta.term_zfNat k

/-- `CaptureFormula.Term` for `cantorRealsIn V`. -/
private theorem term_cantorRealsIn_bts :
    CaptureFormula.Term.{u} fun V _ _ ↦ cantorRealsIn V := by
  have heq : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
      cantorRealsIn V = funsIn V ZFSet.omega.{u} (zfNat 2) := fun V _ ↦
    ZFSet.ext fun x ↦ by
      rw [mem_cantorRealsIn, mem_funsIn omega_mem
        (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 2))]
  have ht := FormulaMeta.term_funsIn (CaptureFormula.Term.omega.{u}) (term_zfNat_bts.{u} 2)
  exact ⟨fun V _ ρ hρ ↦ by rw [heq V]; exact ht.mem V ρ hρ,
    ht.graph.of_iff fun V _ ρ _ ↦ by rw [heq V]⟩

/-- `CaptureFormula.Term` for `tuples V (t V ρ) (zfNat k)`. -/
private theorem term_tuples_k
    {t : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : CaptureFormula.Term.{u} t) (k : ℕ) :
    CaptureFormula.Term.{u} fun V _ ρ ↦ tuples V (t V ρ) (zfNat k) := by
  have hfn := FormulaMeta.term_funsIn (term_zfNat_bts.{u} k) ht
  have heq : ∀ (V : Set ZFSet.{u}) [TransitiveModel V] {X : ZFSet.{u}}, X ∈ V →
      tuples V X (zfNat k) = funsIn V (zfNat k) X := fun V _ {X} hX ↦
    ZFSet.ext fun a ↦ by
      have hkm : zfNat.{u} k ∈ V :=
        TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega k)
      rw [mem_tuples hX (zfNat_mem_omega k), mem_funsIn hkm hX]
      exact ⟨fun h ↦ ⟨TransitiveModel.trans (tuples_mem _ hX _ hkm)
          ((mem_tuples hX (zfNat_mem_omega k)).mpr h), h⟩, And.right⟩
  exact ⟨fun V _ ρ hρ ↦ tuples_mem _ (ht.mem V ρ hρ) _
      (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega k)),
    hfn.graph.of_iff fun V _ ρ hρ ↦ by
      rw [heq V (ht.mem V (fun i ↦ ρ (i + 1)) (fun i ↦ hρ (i + 1)))]⟩

/-- `Uniform` helper: `ρ a ∈ ρ b`. -/
private theorem u_mem_bts (a b : ℕ) : Uniform.{u} fun _ _ ρ ↦ ρ a ∈ ρ b :=
  CaptureFormula.mem (.var a) (.var b)

/-- `Uniform` helper: `ρ a ⊆ ρ b`. -/
private theorem u_sub_bts (a b : ℕ) : Uniform.{u} fun _ _ ρ ↦ ρ a ⊆ ρ b :=
  CaptureFormula.sub (.var a) (.var b)

/-- `Uniform` helper: bounded existential `∃ x ∈ ρ a, P V (envCons x ρ)`. -/
private theorem u_ex_mem_bts {a : ℕ}
    {P : ∀ (_V : Set ZFSet.{u}) [TransitiveModel _V], (ℕ → ZFSet.{u}) → Prop}
    (h : Uniform.{u} P) :
    Uniform.{u} fun V _ ρ ↦ ∃ x ∈ ρ a, P V (envCons x ρ) :=
  (Uniform.ex ((u_mem_bts 0 (a + 1)).and h)).of_iff fun _ _ _ hρ ↦
    ⟨fun ⟨x, _, hxa, hp⟩ ↦ ⟨x, hxa, hp⟩,
     fun ⟨x, hxa, hp⟩ ↦ ⟨x, TransitiveModel.trans (hρ a) hxa, hxa, hp⟩⟩

/-- `Uniform` helper: bounded universal `∀ x ∈ ρ a, P V (envCons x ρ)`. -/
private theorem u_all_mem_bts {a : ℕ}
    {P : ∀ (_V : Set ZFSet.{u}) [TransitiveModel _V], (ℕ → ZFSet.{u}) → Prop}
    (h : Uniform.{u} P) :
    Uniform.{u} fun V _ ρ ↦ ∀ x ∈ ρ a, P V (envCons x ρ) :=
  (u_ex_mem_bts h.not).not.of_iff fun _ _ _ _ ↦
    ⟨fun hno x hxa ↦ by_contra fun hn ↦ hno ⟨x, hxa, hn⟩,
     fun hall ⟨x, hxa, hn⟩ ↦ hn (hall x hxa)⟩

/-- `Uniform` characterization of `evalCodeOn V k (ρ 0) (ρ 1)`. -/
theorem uniform_evalCodeOn (k : ℕ) :
    Uniform.{u} fun V _ ρ ↦ evalCodeOn V k (ρ 0) (ρ 1) := by
  have hev : Uniform.{u} fun V _ ρ ↦
      HasEval V (cantorRealsIn V) (zfNat k) (ρ 1) (ρ 0) :=
    FormulaMeta.app₄ CaptureBorelStep.uniform_hasEval
      term_cantorRealsIn_bts (term_zfNat_bts k) (.var 1) (.var 0)
  exact (Uniform.ex (hev.and (CaptureFormula.mem (.var 2) (.var 0)))).of_iff
    fun _ _ _ _ ↦ ⟨fun ⟨A, hA, he, hm⟩ ↦ ⟨A, hA, he, hm⟩,
      fun ⟨A, hA, he, hm⟩ ↦ ⟨A, hA, he, hm⟩⟩

/-- `Uniform` characterization of `ρ 0 ∈ positives V (ρ 1) (zfNat l)`. -/
theorem uniform_mem_positives_l (l : ℕ) :
    Uniform.{u} fun V _ ρ ↦ ρ 0 ∈ positives V (ρ 1) (zfNat l) := by
  have hω : CaptureFormula.Term.{u} fun _ _ _ ↦ ZFSet.omega.{u} := CaptureFormula.Term.omega
  have hhl : CaptureFormula.Term.{u} fun _ _ _ ↦ zfNat.{u} l := term_zfNat_bts l
  have htu_eq : Uniform.{u} fun V _ ρ ↦ ρ 0 = tuples V (ρ 1) (zfNat l) :=
    (term_tuples_k (.var 0) l).graph.of_iff fun _ _ _ _ ↦ Iff.rfl
  have hcyl_eq : Uniform.{u} fun V _ ρ ↦ ρ 0 = cylinders V (ρ 1) (zfNat l) := by
    have hcyl_body : Uniform.{u} fun V _ ρ ↦
        apply (apply (ρ 0) (ρ 3)) (ρ 2) = ρ 1 := by
      uform [CaptureFormula.Term.value]
    have hmem_c : Uniform.{u} fun V _ ρ ↦
        ρ 0 ⊆ ρ 1 ∧ ∃ i ∈ ρ 2, ∃ j ∈ ρ 3, ∃ k ∈ ρ 3,
          ∀ t ∈ ρ 1, t ∈ ρ 0 ↔ apply (apply t i) j = k :=
      (u_sub_bts 0 1).and (u_ex_mem_bts (a := 2) (u_ex_mem_bts (a := 4) (u_ex_mem_bts (a := 5)
        (u_all_mem_bts (a := 4)
          (Uniform.iff (u_mem_bts 0 4)
            (hcyl_body.reindex fun | 0 => 0 | 1 => 1 | 2 => 2 | _ => 3))))))
    have hall : Uniform.{u} fun V _ ρ ↦
        ∀ A ∈ V, A ∈ ρ 2 ↔ A ⊆ ρ 0 ∧ ∃ i ∈ ρ 3, ∃ j ∈ ρ 4, ∃ k ∈ ρ 4,
          ∀ t ∈ ρ 0, t ∈ A ↔ apply (apply t i) j = k :=
      (Uniform.ex ((Uniform.iff (u_mem_bts 0 3)
        (hmem_c.reindex fun | 0 => 0 | 1 => 1 | 2 => 4 | _ => 5)).not)).not.of_iff
        fun _ _ _ _ ↦
          ⟨fun hno A hA ↦ by_contra fun hn ↦ hno ⟨A, hA, hn⟩,
           fun hall ⟨A, hA, hn⟩ ↦ hn (hall A hA)⟩
    have hwrap : Uniform.{u} fun V _ ρ ↦
        ∃ T ∈ V, T = tuples V (ρ 1) (zfNat l) ∧
        ∃ m ∈ V, m = zfNat l ∧
        ∃ ω ∈ V, ω = ZFSet.omega.{u} ∧
          ∀ A ∈ V, A ∈ ρ 0 ↔ A ⊆ T ∧ ∃ i ∈ m, ∃ j ∈ ω, ∃ k ∈ ω,
            ∀ t ∈ T, t ∈ A ↔ apply (apply t i) j = k :=
      Uniform.ex ((htu_eq.reindex fun | 0 => 0 | _ => 2).and
        (Uniform.ex ((hhl.graph.reindex fun | 0 => 0 | _ => 1).and
          (Uniform.ex ((hω.graph.reindex fun | 0 => 0 | _ => 1).and
            (hall.reindex fun | 0 => 2 | 1 => 0 | 2 => 3 | 3 => 1 | _ => 0))))))
    exact hwrap.of_iff fun V _ ρ hρ ↦ by
      have hlm : zfNat.{u} l ∈ V := hhl.mem V ρ hρ
      have hcm : cylinders V (ρ 1) (zfNat l) ∈ V := cylinders_mem _ (hρ 1) _ hlm
      constructor
      · rintro ⟨T, _, hTe, m, _, hme, ω, _, hωe, ha⟩
        change T = tuples V (ρ 1) (zfNat l) at hTe; subst hTe
        change m = zfNat l at hme; subst hme
        change ω = ZFSet.omega.{u} at hωe; subst hωe
        refine ZFSet.ext fun A ↦ ?_
        by_cases hA : A ∈ V
        · exact (ha A hA).trans (by
            rw [mem_cylinders (hρ 1) hlm]; exact ⟨fun h ↦ ⟨hA, h⟩, And.right⟩)
        · exact ⟨fun hm ↦ (hA (TransitiveModel.trans (hρ 0) hm)).elim,
            fun hm ↦ (hA (TransitiveModel.trans hcm hm)).elim⟩
      · intro he
        refine ⟨tuples V (ρ 1) (zfNat l), tuples_mem _ (hρ 1) _ hlm, rfl,
          zfNat l, hlm, rfl, ZFSet.omega.{u}, omega_mem, rfl, fun A hA ↦ ?_⟩
        rw [he, mem_cylinders (hρ 1) hlm]; exact ⟨And.right, fun h ↦ ⟨hA, h⟩⟩
  have hsig : Uniform.{u} fun V _ ρ ↦ SigmaClosed V (ρ 1) (ρ 0) := by
    have h1 := u_all_mem_bts (a := 0) (u_sub_bts 0 2)
    have h2 := u_all_mem_bts (a := 0) (u_ex_mem_bts (a := 1)
      (u_all_mem_bts (a := 3) (by uform : Uniform.{u} fun _ _ ρ ↦ ρ 0 ∈ ρ 1 ↔ ρ 0 ∉ ρ 2)))
    have h3 := (Uniform.ex ((FormulaMeta.u_isCountableIn.reindex fun _ ↦ 0).and
      ((u_sub_bts 0 1).and
        ((CaptureFormula.mem (CaptureFormula.Term.unions (.var 0)) (.var 1)).not)))).not
    exact (h1.and (h2.and h3)).of_iff fun V _ ρ _ ↦ by
      constructor
      · rintro ⟨hs, hc, hj⟩
        refine ⟨hs, fun A hA ↦ ?_, fun C hC hCs hCc ↦
          by_contra fun hn ↦ hj ⟨C, hC, hCc, hCs, hn⟩⟩
        obtain ⟨B, hBb, hBiff⟩ := hc A hA
        have hBeq : B = CaptureTraces.neg (ρ 1) A := ZFSet.ext fun x ↦ by
          by_cases hxp : x ∈ ρ 1
          · rw [CaptureTraces.mem_neg]; exact (hBiff x hxp).trans ⟨fun hn ↦ ⟨hxp, hn⟩, And.right⟩
          · exact ⟨fun h ↦ (hxp (hs B hBb h)).elim,
              fun h ↦ (hxp (CaptureTraces.mem_neg.mp h).1).elim⟩
        exact hBeq ▸ hBb
      · intro hS
        exact ⟨hS.sub, fun A hA ↦ ⟨CaptureTraces.neg (ρ 1) A, hS.compl A hA, fun x hxp ↦ by
            change x ∈ CaptureTraces.neg (ρ 1) A ↔ x ∉ A
            rw [CaptureTraces.mem_neg]; exact ⟨fun h ↦ h.2, fun h ↦ ⟨hxp, h⟩⟩⟩,
          fun ⟨C, hC, hCc, hCs, hn⟩ ↦ hn (hS.join C hC hCs hCc)⟩
  have hB : Uniform.{u} fun V _ ρ ↦ ρ 0 ∈ borel V (ρ 1) (zfNat l) := by
    have hinner : Uniform.{u} fun V _ ρ ↦
        ∀ B ∈ V, SigmaClosed V (ρ 1) B → ρ 0 ⊆ B → ρ 2 ∈ B :=
      (Uniform.ex (((hsig.reindex fun | 0 => 0 | _ => 2).and (u_sub_bts 1 0)).and
        (u_mem_bts 3 0).not)).not.of_iff fun _ _ _ _ ↦
        ⟨fun hno B hBm hsc hcb ↦ by_contra fun hn ↦ hno ⟨B, hBm, ⟨hsc, hcb⟩, hn⟩,
         fun hall ⟨B, hBm, ⟨hsc, hcb⟩, hn⟩ ↦ hn (hall B hBm hsc hcb)⟩
    have hwrap : Uniform.{u} fun V _ ρ ↦
        ∃ T ∈ V, T = tuples V (ρ 1) (zfNat l) ∧
        ∃ G ∈ V, G = cylinders V (ρ 1) (zfNat l) ∧
          ρ 0 ⊆ T ∧ ∀ B ∈ V, SigmaClosed V T B → G ⊆ B → ρ 0 ∈ B :=
      Uniform.ex ((htu_eq.reindex fun | 0 => 0 | _ => 2).and
        (Uniform.ex ((hcyl_eq.reindex fun | 0 => 0 | _ => 3).and
          ((u_sub_bts 2 1).and (hinner.reindex fun | 0 => 0 | 1 => 1 | _ => 2)))))
    exact hwrap.of_iff fun V _ ρ hρ ↦ by
      have hlm : zfNat.{u} l ∈ V := hhl.mem V ρ hρ
      constructor
      · rintro ⟨T, _, hTe, G, _, hGe, hs, hb⟩
        change T = tuples V (ρ 1) (zfNat l) at hTe; subst hTe
        change G = cylinders V (ρ 1) (zfNat l) at hGe; subst hGe
        rw [borel, mem_generated (tuples_mem _ (hρ 1) _ hlm)]
        exact ⟨hρ 0, hs, hb⟩
      · intro h
        rw [borel, mem_generated (tuples_mem _ (hρ 1) _ hlm)] at h
        exact ⟨tuples V (ρ 1) (zfNat l), tuples_mem _ (hρ 1) _ hlm, rfl,
          cylinders V (ρ 1) (zfNat l), cylinders_mem _ (hρ 1) _ hlm, rfl, h.2.1, h.2.2⟩
  have hpos : Uniform.{u} fun V _ ρ ↦ Positive V (ρ 1) (zfNat l) (ρ 0) :=
    CaptureFormula.app₃ CaptureBorelStep.uniform_positive (.var 1) hhl (.var 0)
  exact (hB.and hpos).of_iff fun _ _ _ _ ↦ by
    rw [mem_positives]

/-! ### 2. `Requirement` definitions for `liftedGuideCode` -/

/-- `Requirement` for membership in stage-0 `liftedGuideCode`:
`(c, B, Φ, pair X r)`. -/
def guide0Req (l : ℕ) : Requirement.{u} where
  test := fun V _ c B Φ xr =>
    ∃ X ∈ V, ∃ r ∈ V, xr = ZFSet.pair X r ∧
      c ∈ positives V X (zfNat l) ∧
      c ⊆ B ∧
      (∅ : ZFSet.{u}) ∈ apply (apply Φ (ZFSet.pair r (zfNat 0))) c
  uniform := by
    have hpos : Uniform.{u} fun V _ ρ ↦ ρ 2 ∈ positives V (ρ 1) (zfNat l) :=
      (uniform_mem_positives_l l).reindex fun | 0 => 2 | _ => 1
    have hbody :=
      (CaptureFormula.eq (.var 5) (CaptureFormula.Term.pair (.var 1) (.var 0))).and
        (hpos.and
          ((CaptureFormula.sub (.var 2) (.var 3)).and
            (CaptureFormula.mem .empty
              (FormulaMeta.term_apply
                (FormulaMeta.term_apply (.var 4)
                  (CaptureFormula.Term.pair (.var 0) (term_zfNat_bts 0)))
                (.var 2)))))
    exact (Uniform.ex (Uniform.ex hbody)).of_iff fun _ _ _ _ ↦ Iff.rfl

/-- `Requirement` for `Good₀(r, C, D)` in `W₀`: `C, D` evaluate to `S, U` with
`U ∩ X^n = Φ(r, n)(S ∩ X^{n+l})`. -/
def good0Req (n l : ℕ) : Requirement.{u} where
  test := fun V _ C D Φ xr =>
    ∃ X ∈ V, ∃ r ∈ V, xr = ZFSet.pair X r ∧
      ∃ S ∈ V, ∃ U ∈ V,
        HasEval V (cantorRealsIn V) (zfNat (n + l)) C S ∧
        HasEval V (cantorRealsIn V) (zfNat n) D U ∧
        U ∩ tuples V X (zfNat n) =
          apply (apply Φ (ZFSet.pair r (zfNat n))) (S ∩ tuples V X (zfNat (n + l)))
  uniform := by
    have htn : CaptureFormula.Term.{u} fun V _ ρ ↦ tuples V (ρ 3) (zfNat n) :=
      term_tuples_k (.var 3) n
    have htnl : CaptureFormula.Term.{u} fun V _ ρ ↦ tuples V (ρ 3) (zfNat (n + l)) :=
      term_tuples_k (.var 3) (n + l)
    have hevS : Uniform.{u} fun V _ ρ ↦
        HasEval V (cantorRealsIn V) (zfNat (n + l)) (ρ 4) (ρ 1) :=
      FormulaMeta.app₄ CaptureBorelStep.uniform_hasEval
        term_cantorRealsIn_bts (term_zfNat_bts (n + l)) (.var 4) (.var 1)
    have hevU : Uniform.{u} fun V _ ρ ↦
        HasEval V (cantorRealsIn V) (zfNat n) (ρ 5) (ρ 0) :=
      FormulaMeta.app₄ CaptureBorelStep.uniform_hasEval
        term_cantorRealsIn_bts (term_zfNat_bts n) (.var 5) (.var 0)
    have hinner :=
      Uniform.ex (Uniform.ex
        (hevS.and (hevU.and (CaptureFormula.eq
          (FormulaMeta.term_inter (.var 0) htn)
          (FormulaMeta.term_apply
            (FormulaMeta.term_apply (.var 6)
              (CaptureFormula.Term.pair (.var 2) (term_zfNat_bts n)))
            (FormulaMeta.term_inter (.var 1) htnl))))))
    have hbody :=
      (CaptureFormula.eq (.var 5) (CaptureFormula.Term.pair (.var 1) (.var 0))).and hinner
    exact (Uniform.ex (Uniform.ex hbody)).of_iff fun _ _ _ _ ↦ Iff.rfl

/-- `Requirement` for the `W_n` clauses of `liftedGuideCode` (`n > 0`):
`arg1 = c`, `arg2 = pair C D`, `arg3 = pair X B`, `arg4 = z_n`. -/
def liftClauseReq (n l : ℕ) : Requirement.{u} where
  test := fun V _ c CD XB zn =>
    ∃ X ∈ V, ∃ B ∈ V, XB = ZFSet.pair X B ∧
      ∃ C ∈ V, ∃ D ∈ V, CD = ZFSet.pair C D ∧
        c ∈ positives V X (zfNat l) ∧
        c ⊆ B ∧
        evalCodeOn V n D zn ∧
        (∀ z ∈ B, z ∈ c ↔
          ∃ t ∈ tuples V (cantorRealsIn V) (zfNat (n + l)),
            (∀ i ∈ zfNat n, apply t i = apply zn i) ∧
            (∀ q ∈ zfNat l, apply t (ordAdd (zfNat n) q) = apply z q) ∧
            evalCodeOn V (n + l) C t)
  uniform := by
    have htu_cr : CaptureFormula.Term.{u} fun V _ _ ↦
        tuples V (cantorRealsIn V) (zfNat (n + l)) :=
      term_tuples_k term_cantorRealsIn_bts (n + l)
    have hpos : Uniform.{u} fun V _ ρ ↦ ρ 4 ∈ positives V (ρ 3) (zfNat l) :=
      (uniform_mem_positives_l l).reindex fun | 0 => 4 | _ => 3
    have hevD : Uniform.{u} fun V _ ρ ↦ evalCodeOn V n (ρ 0) (ρ 7) :=
      (uniform_evalCodeOn n).reindex fun | 0 => 0 | _ => 7
    have hevC : Uniform.{u} fun V _ ρ ↦ evalCodeOn V (n + l) (ρ 3) (ρ 0) :=
      (uniform_evalCodeOn (n + l)).reindex fun | 0 => 3 | _ => 0
    have hq_u : ∀ (m : ℕ), Uniform.{u} fun _ _ ρ ↦
        ∀ q ∈ zfNat m, apply (ρ 0) (ordAdd (zfNat n) q) = apply (ρ 1) q := fun m ↦ by
      induction m with
      | zero =>
        exact FormulaMeta.u_true.of_iff fun _ _ _ _ ↦
          ⟨fun _ q hq ↦ (ZFSet.notMem_empty q (by simp [zfNat] at hq)).elim,
           fun _ ↦ trivial⟩
      | succ m ih =>
        have hstep : Uniform.{u} fun _ _ ρ ↦
            apply (ρ 0) (zfNat (n + m)) = apply (ρ 1) (zfNat m) :=
          CaptureFormula.eq
            (FormulaMeta.term_apply (.var 0) (term_zfNat_bts (n + m)))
            (FormulaMeta.term_apply (.var 1) (term_zfNat_bts m))
        exact (ih.and hstep).of_iff fun _ _ ρ _ ↦
          ⟨fun ⟨hi, hs⟩ q hq ↦ by
              rcases ZFSet.mem_insert_iff.mp hq with rfl | hlt
              · rw [ordAdd_zfNat]; exact hs
              · exact hi q hlt,
           fun h ↦ ⟨fun q hq ↦ h q (ZFSet.mem_insert_of_mem _ hq),
              by simpa [ordAdd_zfNat] using h (zfNat m) (ZFSet.mem_insert _ _)⟩⟩
    have hcat_ev : Uniform.{u} fun V _ ρ ↦
        ∃ t ∈ tuples V (cantorRealsIn V) (zfNat (n + l)),
          (∀ i ∈ zfNat n, apply t i = apply (ρ 8) i) ∧
          (∀ q ∈ zfNat l, apply t (ordAdd (zfNat n) q) = apply (ρ 0) q) ∧
          evalCodeOn V (n + l) (ρ 2) t :=
      (Uniform.ex ((CaptureFormula.mem (.var 0) htu_cr).and
        ((Uniform.ex (((term_zfNat_bts.{u} n).graph).and
          (u_all_mem_bts (a := 0)
            (CaptureFormula.eq (FormulaMeta.term_apply (.var 2) (.var 0))
              (FormulaMeta.term_apply (.var 11) (.var 0)))))).and
        ((hq_u l).and hevC)))).of_iff fun V _ ρ _ ↦ by
        have hm : tuples V (cantorRealsIn V) (zfNat (n + l)) ∈ V :=
          tuples_mem _ cantorRealsIn_mem _
            (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega (n + l)))
        have hnm : zfNat.{u} n ∈ V :=
          TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega n)
        exact ⟨fun ⟨t, _, ht, ⟨m, _, hme, h1⟩, h2, h3⟩ ↦
            ⟨t, ht, by change m = zfNat n at hme; subst hme; exact h1, h2, h3⟩,
          fun ⟨t, ht, h1, h2, h3⟩ ↦
            ⟨t, TransitiveModel.trans hm ht, ht, ⟨zfNat n, hnm, rfl, h1⟩, h2, h3⟩⟩
    have hball_z :=
      u_all_mem_bts (a := 2)
        (Uniform.iff (u_mem_bts 0 5) hcat_ev)
    have hinner := Uniform.ex (Uniform.ex
      ((CaptureFormula.eq (.var 5) (CaptureFormula.Term.pair (.var 1) (.var 0))).and
        (hpos.and ((u_sub_bts 4 2).and (hevD.and hball_z)))))
    have houter := Uniform.ex (Uniform.ex
      ((CaptureFormula.eq (.var 4) (CaptureFormula.Term.pair (.var 1) (.var 0))).and hinner))
    exact houter.of_iff fun _ _ _ _ ↦ Iff.rfl

/-! ### 3. Concrete `P_n`-names for `liftedGuideCode` -/

/-- Simple membership test requirement `x ∈ a`. -/
private def memTestBTS : Requirement.{u} where
  test := fun _ _ x a _ _ ↦ x ∈ a
  uniform := by uform

/-- Every `P`-name whose value in `G` is contained in a ground set `D ∈ M.carrier`
agrees in `G` with some name `c ∈ checkPool M P D`. -/
theorem exists_checkPool_eq_of_sub {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {D A : ZFSet.{u}} (ho : P.one = ∅) (hD : D ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hAm : A ∈ (M.extend P hG).carrier) (hAD : A ⊆ D) :
    ∃ c ∈ checkPool M P D, val G c = A := by
  obtain ⟨c₀, hc₀m, hc₀n, rfl⟩ := hAm
  have hPm := P.P_mem; have hlem := P.le_mem
  have h0m : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have hck : Definable2 M.carrier (fun c t ↦ c = check ∅ t) :=
    ((definable2_check (M := M.carrier) h0m).reindex
      (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hcm : ∀ x ∈ M.carrier, check ∅ x ∈ M.carrier := fun _ hx ↦ check_mem h0m hx
  have hfdef : Definable2 M.carrier
      (fun p t ↦ memTestBTS.Forced M.carrier P.P P.le p (check ∅ t) c₀ c₀ c₀) :=
    memTestBTS.forced_term (.const hPm) (.const hlem) (.var 0)
      (check_term (.var 1)) (.const hc₀m) (.const hc₀m) (.const hc₀m)
  let c₁ := ZFSet.sep (fun z ↦ ∃ t ∈ D, ∃ p ∈ P.P,
    z = ZFSet.pair (check ∅ t) p ∧
      memTestBTS.Forced M.carrier P.P P.le p (check ∅ t) c₀ c₀ c₀)
    (ZFSet.prod (RandomGuess.checks ∅ D) P.P)
  have hc₁m : c₁ ∈ M.carrier :=
    sep_mem_of_definable (by zfdef [hck, hcm, hfdef])
      (prod_mem (RandomGuess.checks_mem h0m hD) hPm)
  have hc₁P : c₁ ∈ checkPool M P D :=
    (mem_powersetIn (prod_mem (RandomGuess.checks_mem h0m hD) hPm)).mpr ⟨hc₁m, ZFSet.sep_subset⟩
  refine ⟨c₁, hc₁P, ZFSet.ext fun x ↦ ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩⟩
  · obtain ⟨σ, p, hσp, hpG, rfl⟩ := Forcing.mem_val.mp hx
    obtain ⟨-, t, htD, p', hp'P, hpair, hf⟩ := ZFSet.mem_sep.mp hσp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    have htm := TransitiveModel.trans hD htD
    have hcN : Name P c₀ := ⟨hc₀m, hc₀n⟩
    have hchk : Name P (check ∅ t) := check_name ho htm
    have htest := (memTestBTS.forced_iff hchk hcN hcN hcN hp'P).mp hf G hG hpG
    change val G (check ∅ t) ∈ val G c₀ at htest
    exact htest
  · have htD := hAD hx
    have htm := TransitiveModel.trans hD htD
    have hcN : Name P c₀ := ⟨hc₀m, hc₀n⟩
    have hchk : Name P (check ∅ x) := check_name ho htm
    have htest : memTestBTS.test (M.extend P hG).carrier
        (val G (check ∅ x)) (val G c₀) (val G c₀) (val G c₀) := by
      change val G (check ∅ x) ∈ val G c₀
      rwa [val_check (ho ▸ hG.one_mem)]
    obtain ⟨p, hpG, hf⟩ := (memTestBTS.truth hchk hcN hcN hcN hG).mp htest
    refine Forcing.mem_val.mpr ⟨check ∅ x, p, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨RandomGuess.mem_checks.mpr ⟨x, htD, rfl⟩, hG.subset hpG⟩,
        x, htD, p, hG.subset hpG, rfl, hf⟩, hpG, val_check (ho ▸ hG.one_mem) x⟩

/-- Concrete `P₀`-name `g₀ ∈ M.carrier` for stage-0 `liftedGuideCode` across all
`r ∈ aleph1In M.carrier`. -/
theorem exists_liftedGuideCode_name_zero {M : CTM.{u}} {P₀ : ForcingPoset M.carrier}
    {X B₀ Φ_name : ZFSet.{u}} {l : ℕ}
    (cone₀ : BorelConeName P₀ X (zfNat l) B₀)
    (hΦN : Name P₀ Φ_name) :
    ∃ g₀ ∈ M.carrier, IsFunction g₀ ∧
      (∀ r ∈ aleph1In M.carrier, r ∈ dom g₀) ∧
      (∀ r ∈ aleph1In M.carrier, Name P₀ (apply g₀ r)) ∧
      ∀ G₀, ∀ hG₀ : IsGeneric P₀ G₀, ∀ r ∈ aleph1In M.carrier,
        val G₀ (apply g₀ r) =
          liftedGuideCode (M.extend P₀ hG₀).carrier (M.extend P₀ hG₀).carrier
            X (val G₀ B₀) (val G₀ Φ_name) r ∅ l 0 := by
  let D := tuples M.carrier X (zfNat l)
  have hlv : zfNat.{u} l ∈ M.carrier := TransitiveModel.trans omega_mem cone₀.hl
  have hD : D ∈ M.carrier := tuples_mem _ cone₀.hx _ hlv
  have hCP := checkPool_mem (M := M) (P := P₀) hD
  have hκ := aleph1In_mem (M := M.carrier)
  have hPm := P₀.P_mem; have hlem := P₀.le_mem; have ho : P₀.one = ∅ := cone₀.top
  have h0m : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have hprod_m := prod_mem hCP hPm
  have hpow_m := powersetIn_mem hprod_m
  let xr (r : ZFSet.{u}) : ZFSet.{u} := opairName P₀.one (check ∅ X) (check ∅ r)
  have hxr_N : ∀ r ∈ M.carrier, Name P₀ (xr r) := fun r hr ↦
    ⟨opairName_mem P₀.one_mem (check_mem h0m cone₀.hx) (check_mem h0m hr),
     opairName_isName P₀.one_mem_P (check_name ho cone₀.hx).isName (check_name ho hr).isName⟩
  have hxr_def : Definable2 M.carrier fun y r ↦ y = xr r := by
    have _ : check ∅ X ∈ M.carrier := check_mem h0m cone₀.hx
    have _ := P₀.one_mem
    have hck : Definable2 M.carrier fun c r ↦ c = check ∅ r :=
      ((definable2_check (M := M.carrier) h0m).reindex
        (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
    have hcm : ∀ r ∈ M.carrier, check ∅ r ∈ M.carrier := fun _ hr ↦ check_mem h0m hr
    have hum1 : ∀ a ∈ M.carrier, upairName P₀.one a a ∈ M.carrier :=
      fun _ ha ↦ insert_mem (pair_mem ha P₀.one_mem) (singleton_mem (pair_mem ha P₀.one_mem))
    have hum2 : ∀ a ∈ M.carrier, ∀ b ∈ M.carrier, upairName P₀.one a b ∈ M.carrier :=
      fun _ ha _ hb ↦ insert_mem (pair_mem ha P₀.one_mem) (singleton_mem (pair_mem hb P₀.one_mem))
    have hop : Definable3 M.carrier fun y a b ↦ y = opairName P₀.one a b := by
      -- `opairName one a b` is explicitly defined from `one, a, b`.
      have h : Definable3 M.carrier fun y a b ↦
          ∀ z ∈ M.carrier, z ∈ y ↔
            (z = ZFSet.pair (upairName P₀.one a a) P₀.one ∨
             z = ZFSet.pair (upairName P₀.one a b) P₀.one) := by
        have hup1 : Definable2 M.carrier fun u a ↦ u = upairName P₀.one a a := by
          have _ := P₀.one_mem
          exact (by zfdef : Definable2 M.carrier fun u a ↦
            ∀ z ∈ M.carrier, z ∈ u ↔ z = ZFSet.pair a P₀.one).of_iff fun ρ hρ ↦ by
            constructor
            · intro hh; refine ZFSet.ext fun z ↦ ?_
              by_cases hz : z ∈ M.carrier
              · exact (hh z hz).trans (by simp [upairName, ZFSet.mem_singleton])
              · exact ⟨fun hm ↦ (hz (TransitiveModel.trans (hρ 0) hm)).elim,
                  fun hm ↦ (hz (TransitiveModel.trans (hum1 _ (hρ 1)) hm)).elim⟩
            · intro he z _; rw [he]; simp [upairName, ZFSet.mem_singleton]
        have hup2 : Definable3 M.carrier fun u a b ↦ u = upairName P₀.one a b := by
          have _ := P₀.one_mem
          exact (by zfdef : Definable3 M.carrier fun u a b ↦
            ∀ z ∈ M.carrier, z ∈ u ↔
              z = ZFSet.pair a P₀.one ∨ z = ZFSet.pair b P₀.one).of_iff fun ρ hρ ↦ by
            constructor
            · intro hh; refine ZFSet.ext fun z ↦ ?_
              by_cases hz : z ∈ M.carrier
              · exact (hh z hz).trans (by
                  simp [upairName, ZFSet.mem_insert_iff, ZFSet.mem_singleton])
              · exact ⟨fun hm ↦ (hz (TransitiveModel.trans (hρ 0) hm)).elim,
                  fun hm ↦ (hz (TransitiveModel.trans (hum2 _ (hρ 1) _ (hρ 2)) hm)).elim⟩
            · intro he z _; rw [he]
              simp [upairName, ZFSet.mem_insert_iff, ZFSet.mem_singleton]
        zfdef [hup1, hup2, hum1, hum2]
      exact h.of_iff fun ρ hρ ↦ by
        constructor
        · intro hh; refine ZFSet.ext fun z ↦ ?_
          by_cases hz : z ∈ M.carrier
          · exact (hh z hz).trans (by
              simp [opairName, upairName, ZFSet.mem_insert_iff, ZFSet.mem_singleton])
          · exact ⟨fun hm ↦ (hz (TransitiveModel.trans (hρ 0) hm)).elim,
              fun hm ↦ (hz (TransitiveModel.trans
                (opairName_mem P₀.one_mem (hρ 1) (hρ 2)) hm)).elim⟩
        · intro he z _; rw [he]
          simp [opairName, upairName, ZFSet.mem_insert_iff, ZFSet.mem_singleton]
    have hxm : ∀ r ∈ M.carrier, opairName P₀.one (check ∅ X) (check ∅ r) ∈ M.carrier :=
      fun r hr ↦ opairName_mem P₀.one_mem (check_mem h0m cone₀.hx) (check_mem h0m hr)
    exact (by zfdef [hck, hcm, hop] : Definable2 M.carrier fun y r ↦
        ∃ c ∈ M.carrier, c = check ∅ r ∧
          y = opairName P₀.one (check ∅ X) c).of_iff fun ρ hρ ↦
      ⟨fun ⟨c, _, hc, hy⟩ ↦ by subst hc; exact hy,
       fun hy ↦ ⟨check ∅ (ρ 1), hcm _ (hρ 1), rfl, hy⟩⟩
  have hGood_def : Definable3 M.carrier fun p c r ↦
      (guide0Req l).Forced M.carrier P₀.P P₀.le p c B₀ Φ_name (xr r) := by
    have hf := (guide0Req l).forced_term (.const hPm) (.const hlem) (.var 1)
      (.var 2) (.const cone₀.bName.mem) (.const hΦN.mem) (.var 0)
    have hxm : ∀ r ∈ M.carrier, xr r ∈ M.carrier :=
      fun r hr ↦ (hxr_N r hr).mem
    exact (by zfdef [hxr_def, hxm, hf] : Definable3 M.carrier fun p c r ↦
        ∃ y ∈ M.carrier, y = xr r ∧
          (guide0Req l).Forced M.carrier P₀.P P₀.le p c B₀ Φ_name y).of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, he, h⟩ ↦ by subst he; exact h,
       fun h ↦ ⟨_, hxm _ (hρ 2), rfl, h⟩⟩
  let R (r u : ZFSet.{u}) : Prop :=
    ∀ z ∈ M.carrier, z ∈ u ↔
      z ∈ ZFSet.prod (checkPool M P₀ D) P₀.P ∧
      ∃ c ∈ checkPool M P₀ D, ∃ p ∈ P₀.P, z = ZFSet.pair c p ∧
        (guide0Req l).Forced M.carrier P₀.P P₀.le p c B₀ Φ_name (xr r)
  have hR_def : Definable2 M.carrier R := by
    unfold R; zfdef [hGood_def]
  have hR_tot : ∀ r ∈ aleph1In M.carrier,
      ∃ u ∈ powersetIn M.carrier (ZFSet.prod (checkPool M P₀ D) P₀.P), R r u := fun r _ ↦ by
    let u := ZFSet.sep (fun z ↦ ∃ c ∈ checkPool M P₀ D, ∃ p ∈ P₀.P, z = ZFSet.pair c p ∧
      (guide0Req l).Forced M.carrier P₀.P P₀.le p c B₀ Φ_name (xr r))
      (ZFSet.prod (checkPool M P₀ D) P₀.P)
    have hum : u ∈ M.carrier := by
      have _ : r ∈ M.carrier := TransitiveModel.trans hκ (by assumption)
      exact sep_mem_of_definable (by zfdef [hGood_def]) hprod_m
    exact ⟨u, (mem_powersetIn hprod_m).mpr ⟨hum, ZFSet.sep_subset⟩, fun z _ ↦ ZFSet.mem_sep⟩
  let g₀ := ZFSet.pairSep R (aleph1In M.carrier)
    (powersetIn M.carrier (ZFSet.prod (checkPool M P₀ D) P₀.P))
  have hg₀m : g₀ ∈ M.carrier := pairSep_mem hR_def hκ hpow_m
  have hg₀f : ZFSet.IsFunc (aleph1In M.carrier)
      (powersetIn M.carrier (ZFSet.prod (checkPool M P₀ D) P₀.P)) g₀ :=
    ⟨Filling.pairSep_subset, fun r hr ↦ by
      obtain ⟨u, hu, hRu⟩ := hR_tot r hr
      refine ⟨u, Filling.pair_mem_pairSep.mpr ⟨hr, hu, hRu⟩, fun u' hu' ↦ ?_⟩
      obtain ⟨hu'p, hRu'⟩ := (Filling.pair_mem_pairSep.mp hu').2
      refine ZFSet.ext fun z ↦ ?_
      by_cases hzm : z ∈ M.carrier
      · exact (hRu' z hzm).trans (hRu z hzm).symm
      · exact ⟨fun h ↦ (hzm (TransitiveModel.trans ((mem_powersetIn hprod_m).mp hu'p).1 h)).elim,
          fun h ↦ (hzm (TransitiveModel.trans ((mem_powersetIn hprod_m).mp hu).1 h)).elim⟩⟩
  have hg₀_dom : ∀ r ∈ aleph1In M.carrier, r ∈ dom g₀ :=
    fun r hr ↦ (dom_eq_of_isFunc hg₀f).symm ▸ hr
  have hg₀_name : ∀ r ∈ aleph1In M.carrier, Name P₀ (apply g₀ r) := fun r hr ↦ by
    obtain ⟨hm, hsub⟩ := (mem_powersetIn hprod_m).mp (apply_mem_codomain hg₀f hr)
    exact ⟨hm, isName_iff.mpr fun z hz ↦ by
      obtain ⟨c, hc, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
      exact ⟨c, p, rfl, hp, (isName_of_mem_checkPool ho hD hc).isName⟩⟩
  refine ⟨g₀, hg₀m, isFunction_of_isFunc hg₀f, hg₀_dom, hg₀_name, fun G₀ hG₀ r hr ↦ ?_⟩
  let W₀ := (M.extend P₀ hG₀).carrier
  have hMW₀ : M.carrier ⊆ W₀ := subset_genericExtension P₀ hG₀.one_mem
  have hrm : r ∈ M.carrier := TransitiveModel.trans hκ hr
  have hmem_pair := Filling.pair_mem_pairSep.mp (CaptureVertices.graph hg₀f hr)
  have hRu := hmem_pair.2.2
  have hxrV : val G₀ (xr r) = ZFSet.pair X r := by
    rw [val_opairName hG₀.one_mem, val_check (ho ▸ hG₀.one_mem), val_check (ho ▸ hG₀.one_mem)]
  unfold liftedGuideCode; simp only [ite_true]
  refine ZFSet.ext fun A ↦ ?_
  rw [ZFSet.mem_sep]
  constructor
  · intro hA
    obtain ⟨c, p, hcp, hpG, rfl⟩ := Forcing.mem_val.mp hA
    have hcm := TransitiveModel.trans ((mem_powersetIn hprod_m).mp (apply_mem_codomain hg₀f hr)).1
      hcp
    obtain ⟨-, c', hc'P, p', hp'P, hpair, hf⟩ := (hRu (ZFSet.pair c p) hcm).mp hcp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    have ht := ((guide0Req l).forced_iff (isName_of_mem_checkPool ho hD hc'P)
      cone₀.bName hΦN (hxr_N r hrm) hp'P).mp hf G₀ hG₀ hpG
    obtain ⟨X', -, r', -, hxeq, hpos, hsub, h0⟩ := ht
    rw [hxrV] at hxeq; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hxeq
    exact ⟨ZFSet.mem_sep.mpr ⟨hpos, hsub⟩, h0⟩
  · rintro ⟨hmem_p, h0⟩
    obtain ⟨hpos, hsub⟩ := ZFSet.mem_sep.mp hmem_p
    have hAm : A ∈ W₀ :=
      TransitiveModel.trans (positives_mem (hMW₀ cone₀.hx) (hMW₀ hlv)) hpos
    have hAD : A ⊆ D := by
      rw [show D = tuples W₀ X (zfNat l) from (tuples_eq_ground cone₀.hx cone₀.hl hG₀).symm]
      exact borel_sub (hMW₀ cone₀.hx) (hMW₀ hlv) (mem_positives.mp hpos).1
    obtain ⟨c, hcP, rfl⟩ := exists_checkPool_eq_of_sub ho hD hG₀ hAm hAD
    have htest : (guide0Req l).test W₀ (val G₀ c) (val G₀ B₀) (val G₀ Φ_name) (val G₀ (xr r)) :=
      ⟨X, hMW₀ cone₀.hx, r, hMW₀ hrm, hxrV, hpos, hsub, h0⟩
    obtain ⟨p, hpG, hf⟩ := ((guide0Req l).truth (isName_of_mem_checkPool ho hD hcP)
      cone₀.bName hΦN (hxr_N r hrm) hG₀).mp htest
    have hcp_mem : ZFSet.pair c p ∈ apply g₀ r :=
      (hRu (ZFSet.pair c p) (pair_mem (TransitiveModel.trans hCP hcP)
        (TransitiveModel.trans hPm (hG₀.subset hpG)))).mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hcP, hG₀.subset hpG⟩, c, hcP, p, hG₀.subset hpG, rfl, hf⟩
    exact Forcing.mem_val.mpr ⟨c, p, hcp_mem, hpG, rfl⟩

/-- First-order definability of `y = opairName one a b` inside `M.carrier`. -/
private theorem def_opairName_bts {M : CTM.{u}} {one : ZFSet.{u}} (hone : one ∈ M.carrier) :
    Definable3 M.carrier fun y a b ↦ y = opairName one a b := by
  have hum1 : ∀ a ∈ M.carrier, upairName one a a ∈ M.carrier :=
    fun _ ha ↦ insert_mem (pair_mem ha hone) (singleton_mem (pair_mem ha hone))
  have hum2 : ∀ a ∈ M.carrier, ∀ b ∈ M.carrier, upairName one a b ∈ M.carrier :=
    fun _ ha _ hb ↦ insert_mem (pair_mem ha hone) (singleton_mem (pair_mem hb hone))
  have hup1 : Definable2 M.carrier fun u a ↦ u = upairName one a a :=
    (by zfdef : Definable2 M.carrier fun u a ↦
      ∀ z ∈ M.carrier, z ∈ u ↔ z = ZFSet.pair a one).of_iff fun ρ hρ ↦ by
      constructor
      · intro hh; refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ M.carrier
        · exact (hh z hz).trans (by simp [upairName, ZFSet.mem_singleton])
        · exact ⟨fun hm ↦ (hz (TransitiveModel.trans (hρ 0) hm)).elim,
            fun hm ↦ (hz (TransitiveModel.trans (hum1 _ (hρ 1)) hm)).elim⟩
      · intro he z _; rw [he]; simp [upairName, ZFSet.mem_singleton]
  have hup2 : Definable3 M.carrier fun u a b ↦ u = upairName one a b :=
    (by zfdef : Definable3 M.carrier fun u a b ↦
      ∀ z ∈ M.carrier, z ∈ u ↔ z = ZFSet.pair a one ∨ z = ZFSet.pair b one).of_iff fun ρ hρ ↦ by
      constructor
      · intro hh; refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ M.carrier
        · exact (hh z hz).trans (by simp [upairName, ZFSet.mem_insert_iff, ZFSet.mem_singleton])
        · exact ⟨fun hm ↦ (hz (TransitiveModel.trans (hρ 0) hm)).elim,
            fun hm ↦ (hz (TransitiveModel.trans (hum2 _ (hρ 1) _ (hρ 2)) hm)).elim⟩
      · intro he z _; rw [he]; simp [upairName, ZFSet.mem_insert_iff, ZFSet.mem_singleton]
  have h : Definable3 M.carrier fun y a b ↦
      ∀ z ∈ M.carrier, z ∈ y ↔
        (z = ZFSet.pair (upairName one a a) one ∨
         z = ZFSet.pair (upairName one a b) one) := by
    zfdef [hup1, hup2, hum1, hum2]
  exact h.of_iff fun ρ hρ ↦ by
    constructor
    · intro hh; refine ZFSet.ext fun z ↦ ?_
      by_cases hz : z ∈ M.carrier
      · exact (hh z hz).trans (by
          simp [opairName, upairName, ZFSet.mem_insert_iff, ZFSet.mem_singleton])
      · exact ⟨fun hm ↦ (hz (TransitiveModel.trans (hρ 0) hm)).elim,
          fun hm ↦ (hz (TransitiveModel.trans (opairName_mem hone (hρ 1) (hρ 2)) hm)).elim⟩
    · intro he z _; rw [he]
      simp [opairName, upairName, ZFSet.mem_insert_iff, ZFSet.mem_singleton]

set_option linter.longDeclaration false in
/-- Concrete `P_n`-name `g_n ∈ M.carrier` for stage `n > 0` `liftedGuideCode`
across all `r ∈ aleph1In M.carrier`. -/
theorem exists_liftedGuideCode_name_pos {M : CTM.{u}}
    {P₀ P_n : ForcingPoset M.carrier} (e₀n : CompleteEmbedding P₀ P_n)
    {X B₀ Φ_name z_name : ZFSet.{u}} {n l : ℕ} (hn : 0 < n)
    (cone₀ : BorelConeName P₀ X (zfNat l) B₀)
    (coneₙ : BorelConeName P_n X (zfNat l) (e₀n.mapName B₀))
    (hΦN : Name P₀ Φ_name) (hzN : Name P_n z_name)
    (hXsub : X ⊆ cantorRealsIn M.carrier)
    (hz_mem : ∀ G_n, ∀ hG_n : IsGeneric P_n G_n,
      val G_n z_name ∈ tuples (M.extend P_n hG_n).carrier
        (cantorRealsIn (M.extend P_n hG_n).carrier) (zfNat n)) :
    ∃ g ∈ M.carrier, IsFunction g ∧
      (∀ r ∈ aleph1In M.carrier, r ∈ dom g) ∧
      (∀ r ∈ aleph1In M.carrier, Name P_n (apply g r)) ∧
      ∀ G_n, ∀ hG_n : IsGeneric P_n G_n, ∀ r ∈ aleph1In M.carrier,
        val G_n (apply g r) =
          liftedGuideCode
            (M.extend P₀ (e₀n.preimage_isGeneric hG_n)).carrier
            (M.extend P_n hG_n).carrier
            X (val (e₀n.preimage G_n) B₀) (val (e₀n.preimage G_n) Φ_name)
            r (val G_n z_name) l n := by
  let D := tuples M.carrier X (zfNat l)
  have hlv : zfNat.{u} l ∈ M.carrier := TransitiveModel.trans omega_mem cone₀.hl
  have hnv : zfNat.{u} n ∈ M.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
  have hnlv : zfNat.{u} (n + l) ∈ M.carrier :=
    TransitiveModel.trans omega_mem (zfNat_mem_omega (n + l))
  have hD : D ∈ M.carrier := tuples_mem _ cone₀.hx _ hlv
  have hCP := checkPool_mem (M := M) (P := P_n) hD
  have hκ := aleph1In_mem (M := M.carrier)
  have hP₀m := P₀.P_mem; have hle₀m := P₀.le_mem; have ho₀ : P₀.one = ∅ := cone₀.top
  have hPₙm := P_n.P_mem; have hleₙm := P_n.le_mem; have hoₙ : P_n.one = ∅ := coneₙ.top
  have h0m : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have hprod_m := prod_mem hCP hPₙm
  have hpow_m := powersetIn_mem hprod_m
  let NCnl := niceCodeNames M.carrier P₀.P P₀.le (zfNat (n + l))
  let NCn := niceCodeNames M.carrier P₀.P P₀.le (zfNat n)
  have hNCnl_m : NCnl ∈ M.carrier := niceCodeNames_mem hP₀m hle₀m hnlv
  have hNCn_m : NCn ∈ M.carrier := niceCodeNames_mem hP₀m hle₀m hnv
  let xr (r : ZFSet.{u}) : ZFSet.{u} := opairName P₀.one (check ∅ X) (check ∅ r)
  let XB : ZFSet.{u} := opairName P_n.one (check ∅ X) (e₀n.mapName B₀)
  let CD (cN dN : ZFSet.{u}) : ZFSet.{u} :=
    opairName P_n.one (e₀n.mapName cN) (e₀n.mapName dN)
  have hxr_N : ∀ r ∈ M.carrier, Name P₀ (xr r) := fun r hr ↦
    ⟨opairName_mem P₀.one_mem (check_mem h0m cone₀.hx) (check_mem h0m hr),
     opairName_isName P₀.one_mem_P (check_name ho₀ cone₀.hx).isName (check_name ho₀ hr).isName⟩
  have hXB_N : Name P_n XB :=
    ⟨opairName_mem P_n.one_mem (check_mem h0m cone₀.hx) coneₙ.bName.mem,
     opairName_isName P_n.one_mem_P (check_name hoₙ cone₀.hx).isName coneₙ.bName.isName⟩
  have hCD_N : ∀ cN ∈ NCnl, ∀ dN ∈ NCn, Name P_n (CD cN dN) := fun cN hc dN hd ↦ by
    have hcN₀ := niceCodeName_isName ho₀ hnlv hc
    have hdN₀ := niceCodeName_isName ho₀ hnv hd
    exact ⟨opairName_mem P_n.one_mem (e₀n.mapName_mem hcN₀.mem) (e₀n.mapName_mem hdN₀.mem),
      opairName_isName P_n.one_mem_P (e₀n.isName_mapName hcN₀.isName)
        (e₀n.isName_mapName hdN₀.isName)⟩
  have hnc_cp_nl : ∀ cN ∈ NCnl, cN ∈ checkPool M P₀ (codeBase (zfNat (n + l))) := fun cN hc ↦ by
    obtain ⟨hm, hsub, _⟩ := (mem_niceCodeNames hP₀m hnlv).mp hc
    exact (mem_powersetIn (prod_mem (codeBaseCk_mem hnlv) hP₀m)).mpr ⟨hm, hsub⟩
  have hnc_cp_n : ∀ dN ∈ NCn, dN ∈ checkPool M P₀ (codeBase (zfNat n)) := fun dN hd ↦ by
    obtain ⟨hm, hsub, _⟩ := (mem_niceCodeNames hP₀m hnv).mp hd
    exact (mem_powersetIn (prod_mem (codeBaseCk_mem hnv) hP₀m)).mpr ⟨hm, hsub⟩
  have hxr_def : Definable2 M.carrier fun y r ↦ y = xr r := by
    have _ : check ∅ X ∈ M.carrier := check_mem h0m cone₀.hx
    have hck : Definable2 M.carrier fun c r ↦ c = check ∅ r :=
      ((definable2_check (M := M.carrier) h0m).reindex
        (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
    have hcm : ∀ r ∈ M.carrier, check ∅ r ∈ M.carrier := fun _ hr ↦ check_mem h0m hr
    have hop := def_opairName_bts P₀.one_mem
    exact (by zfdef [hck, hcm, hop] : Definable2 M.carrier fun y r ↦
        ∃ c ∈ M.carrier, c = check ∅ r ∧
          y = opairName P₀.one (check ∅ X) c).of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, hc, hy⟩ ↦ by subst hc; exact hy,
       fun hy ↦ ⟨check ∅ (ρ 1), hcm _ (hρ 1), rfl, hy⟩⟩
  have hCD_def : Definable3 M.carrier fun y cN dN ↦ cN ∈ NCnl ∧ dN ∈ NCn ∧ y = CD cN dN := by
    have hm1 := def_mapName_on_checkPool e₀n ho₀ hoₙ (codeBase_mem (V := M.carrier) hnlv)
    have hm2 := def_mapName_on_checkPool e₀n ho₀ hoₙ (codeBase_mem (V := M.carrier) hnv)
    have hop := def_opairName_bts P_n.one_mem
    have h : Definable3 M.carrier fun y cN dN ↦
        cN ∈ NCnl ∧ dN ∈ NCn ∧
        ∃ a ∈ M.carrier, (cN ∈ checkPool M P₀ (codeBase (zfNat (n + l))) ∧ a = e₀n.mapName cN) ∧
        ∃ b ∈ M.carrier, (dN ∈ checkPool M P₀ (codeBase (zfNat n)) ∧ b = e₀n.mapName dN) ∧
          y = opairName P_n.one a b := by
      zfdef [hm1, hm2, hop]
    exact h.of_iff fun ρ hρ ↦ and_congr_right fun hc ↦ and_congr_right fun hd ↦
      ⟨fun ⟨_, _, ⟨_, ha⟩, _, _, ⟨_, hb⟩, hy⟩ ↦ by subst ha hb; exact hy,
       fun hy ↦ ⟨e₀n.mapName (ρ 1),
         e₀n.mapName_mem (TransitiveModel.trans hNCnl_m hc), ⟨hnc_cp_nl _ hc, rfl⟩,
         e₀n.mapName (ρ 2),
         e₀n.mapName_mem (TransitiveModel.trans hNCn_m hd), ⟨hnc_cp_n _ hd, rfl⟩, hy⟩⟩
  have hG0_def : DefinablePred M.carrier fun ρ ↦
      (good0Req n l).Forced M.carrier P₀.P P₀.le (ρ 0) (ρ 1) (ρ 2) Φ_name (xr (ρ 3)) := by
    have hf := (good0Req n l).forced_term (.const hP₀m) (.const hle₀m) (.var 1)
      (.var 2) (.var 3) (.const hΦN.mem) (.var 0)
    have hxm : ∀ r ∈ M.carrier, xr r ∈ M.carrier := fun r hr ↦ (hxr_N r hr).mem
    exact (by zfdef [hxr_def, hxm, hf] : DefinablePred M.carrier fun ρ ↦
        ∃ y ∈ M.carrier, y = xr (ρ 3) ∧
          (good0Req n l).Forced M.carrier P₀.P P₀.le (ρ 0) (ρ 1) (ρ 2) Φ_name y).of_iff
      fun ρ hρ ↦
        ⟨fun ⟨_, _, he, h⟩ ↦ by subst he; exact h,
         fun h ↦ ⟨_, hxm _ (hρ 3), rfl, h⟩⟩
  have hLC_def : DefinablePred M.carrier fun ρ ↦
      ρ 2 ∈ NCnl ∧ ρ 3 ∈ NCn ∧
      (liftClauseReq n l).Forced M.carrier P_n.P P_n.le (ρ 0) (ρ 1) (CD (ρ 2) (ρ 3)) XB z_name := by
    have hf := (liftClauseReq n l).forced_term (.const hPₙm) (.const hleₙm) (.var 1)
      (.var 2) (.var 0) (.const hXB_N.mem) (.const hzN.mem)
    exact (by zfdef [hCD_def, hf] : DefinablePred M.carrier fun ρ ↦
        ∃ y ∈ M.carrier, (ρ 2 ∈ NCnl ∧ ρ 3 ∈ NCn ∧ y = CD (ρ 2) (ρ 3)) ∧
          (liftClauseReq n l).Forced M.carrier P_n.P P_n.le (ρ 0) (ρ 1) y XB z_name).of_iff
      fun ρ _ ↦
        ⟨fun ⟨_, _, ⟨hc, hd, hy⟩, h⟩ ↦ ⟨hc, hd, by subst hy; exact h⟩,
         fun ⟨hc, hd, h⟩ ↦ ⟨_, (hCD_N _ hc _ hd).mem, ⟨hc, hd, rfl⟩, h⟩⟩
  let Good (r z : ZFSet.{u}) : Prop :=
    ∃ c ∈ checkPool M P_n D, ∃ p ∈ P_n.P, z = ZFSet.pair c p ∧
      ∃ cN ∈ NCnl, ∃ dN ∈ NCn, ∃ q ∈ P₀.P,
        (good0Req n l).Forced M.carrier P₀.P P₀.le q cN dN Φ_name (xr r) ∧
        P_n.Le p (apply e₀n.fn q) ∧
        (liftClauseReq n l).Forced M.carrier P_n.P P_n.le p c (CD cN dN) XB z_name
  have hGood_def : Definable2 M.carrier Good := by
    have _ := e₀n.fn_mem
    have hle_e : Definable2 M.carrier fun p q ↦ q ∈ P₀.P ∧ P_n.Le p (apply e₀n.fn q) := by
      have hd : Definable2 M.carrier fun p q ↦
          q ∈ P₀.P ∧ ∃ w ∈ P_n.P, ZFSet.pair q w ∈ e₀n.fn ∧ P_n.Le p w := by
        zfdef [CapturePatterns.le_def P_n]
      exact hd.of_iff fun _ _ ↦ and_congr_right fun hq ↦
        ⟨fun ⟨_, _, hqw, hle⟩ ↦ by
            have := apply_eq_of_mem (isFunction_of_isFunc e₀n.isFunc) hqw; rwa [this],
         fun hle ↦ ⟨apply e₀n.fn _, e₀n.apply_mem_P hq, CaptureVertices.graph e₀n.isFunc hq, hle⟩⟩
    have hGood_in : DefinablePred M.carrier fun ρ ↦
        ρ 0 ∈ P₀.P ∧ ρ 2 ∈ NCnl ∧ ρ 1 ∈ NCn ∧
        (good0Req n l).Forced M.carrier P₀.P P₀.le (ρ 0) (ρ 2) (ρ 1) Φ_name (xr (ρ 6)) ∧
        P_n.Le (ρ 3) (apply e₀n.fn (ρ 0)) ∧
        (liftClauseReq n l).Forced M.carrier P_n.P P_n.le
          (ρ 3) (ρ 4) (CD (ρ 2) (ρ 1)) XB z_name := by
      have hG0r : DefinablePred M.carrier fun ρ ↦
          (good0Req n l).Forced M.carrier P₀.P P₀.le (ρ 0) (ρ 2) (ρ 1) Φ_name (xr (ρ 6)) :=
        (hG0_def.reindex fun | 0 => 0 | 1 => 2 | 2 => 1 | _ => 6).of_iff fun _ _ ↦ Iff.rfl
      have hLCr : DefinablePred M.carrier fun ρ ↦
          ρ 2 ∈ NCnl ∧ ρ 1 ∈ NCn ∧
          (liftClauseReq n l).Forced M.carrier P_n.P P_n.le (ρ 3) (ρ 4)
            (CD (ρ 2) (ρ 1)) XB z_name :=
        (hLC_def.reindex fun | 0 => 3 | 1 => 4 | 2 => 2 | _ => 1).of_iff fun _ _ ↦ Iff.rfl
      have hle_r : DefinablePred M.carrier fun ρ ↦ ρ 0 ∈ P₀.P ∧ P_n.Le (ρ 3) (apply e₀n.fn (ρ 0)) :=
        (hle_e.reindex fun | 0 => 3 | _ => 0).of_iff fun _ _ ↦ Iff.rfl
      exact (hle_r.and (hG0r.and hLCr)).of_iff fun _ _ ↦
        ⟨fun ⟨⟨hq, hle⟩, hg0, hc, hd, hlc⟩ ↦ ⟨hq, hc, hd, hg0, hle, hlc⟩,
         fun ⟨hq, hc, hd, hg0, hle, hlc⟩ ↦ ⟨⟨hq, hle⟩, hg0, hc, hd, hlc⟩⟩
    have h2 : DefinablePred M.carrier fun ρ ↦ ∃ q ∈ M.carrier,
        q ∈ P₀.P ∧ ρ 1 ∈ NCnl ∧ ρ 0 ∈ NCn ∧
        (good0Req n l).Forced M.carrier P₀.P P₀.le q (ρ 1) (ρ 0) Φ_name (xr (ρ 5)) ∧
        P_n.Le (ρ 2) (apply e₀n.fn q) ∧
        (liftClauseReq n l).Forced M.carrier P_n.P P_n.le (ρ 2) (ρ 3)
          (CD (ρ 1) (ρ 0)) XB z_name :=
      DefinablePred.ex hGood_in
    have h4 : DefinablePred M.carrier fun ρ ↦
        ∃ cN ∈ NCnl, ∃ dN ∈ NCn, ∃ q ∈ P₀.P,
          (good0Req n l).Forced M.carrier P₀.P P₀.le q cN dN Φ_name (xr (ρ 3)) ∧
          P_n.Le (ρ 0) (apply e₀n.fn q) ∧
          (liftClauseReq n l).Forced M.carrier P_n.P P_n.le (ρ 0) (ρ 1)
            (CD cN dN) XB z_name :=
      (DefinablePred.ex (DefinablePred.ex h2)).of_iff fun _ _ ↦ by
        refine exists_congr fun cN ↦ ?_
        constructor
        · rintro ⟨_, dN, _, q, _, hq, hc, hd, hg, hle, hlc⟩
          exact ⟨hc, dN, hd, q, hq, hg, hle, hlc⟩
        · rintro ⟨hc, dN, hd, q, hq, hg, hle, hlc⟩
          exact ⟨TransitiveModel.trans hNCnl_m hc, dN,
            TransitiveModel.trans hNCn_m hd, q,
            TransitiveModel.trans hP₀m hq, hq, hc, hd, hg, hle, hlc⟩
    unfold Good
    have h4r : DefinablePred M.carrier fun ρ ↦
        ∃ cN ∈ NCnl, ∃ dN ∈ NCn, ∃ q ∈ P₀.P,
          (good0Req n l).Forced M.carrier P₀.P P₀.le q cN dN Φ_name (xr (ρ 2)) ∧
          P_n.Le (ρ 0) (apply e₀n.fn q) ∧
          (liftClauseReq n l).Forced M.carrier P_n.P P_n.le (ρ 0) (ρ 1)
            (CD cN dN) XB z_name :=
      (h4.reindex fun | 0 => 0 | 1 => 1 | _ => 2).of_iff fun _ _ ↦ Iff.rfl
    have h4r' : DefinablePred M.carrier fun ρ ↦
        ∃ cN ∈ NCnl, ∃ dN ∈ NCn, ∃ q ∈ P₀.P,
          (good0Req n l).Forced M.carrier P₀.P P₀.le q cN dN Φ_name (xr (ρ 2)) ∧
          P_n.Le (ρ 0) (apply e₀n.fn q) ∧
          (liftClauseReq n l).Forced M.carrier P_n.P P_n.le (ρ 0) (ρ 1)
            (CD cN dN) XB z_name := h4r
    exact (by zfdef [h4r'] : Definable2 M.carrier fun r z ↦
      ∃ c ∈ checkPool M P_n D, ∃ p ∈ P_n.P, z = ZFSet.pair c p ∧
        ∃ cN ∈ NCnl, ∃ dN ∈ NCn, ∃ q ∈ P₀.P,
          (good0Req n l).Forced M.carrier P₀.P P₀.le q cN dN Φ_name (xr r) ∧
          P_n.Le p (apply e₀n.fn q) ∧
          (liftClauseReq n l).Forced M.carrier P_n.P P_n.le p c (CD cN dN) XB z_name)
  let R (r u : ZFSet.{u}) : Prop :=
    ∀ z ∈ M.carrier, z ∈ u ↔ z ∈ ZFSet.prod (checkPool M P_n D) P_n.P ∧ Good r z
  have hR_def : Definable2 M.carrier R := by
    unfold R; zfdef [hGood_def]
  have hR_tot : ∀ r ∈ aleph1In M.carrier,
      ∃ u ∈ powersetIn M.carrier (ZFSet.prod (checkPool M P_n D) P_n.P), R r u := fun r hr ↦ by
    have _ : r ∈ M.carrier := TransitiveModel.trans hκ hr
    let u := ZFSet.sep (Good r) (ZFSet.prod (checkPool M P_n D) P_n.P)
    have hum : u ∈ M.carrier := sep_mem_of_definable (by zfdef [hGood_def]) hprod_m
    exact ⟨u, (mem_powersetIn hprod_m).mpr ⟨hum, ZFSet.sep_subset⟩, fun z _ ↦ ZFSet.mem_sep⟩
  let g := ZFSet.pairSep R (aleph1In M.carrier)
    (powersetIn M.carrier (ZFSet.prod (checkPool M P_n D) P_n.P))
  have hgm : g ∈ M.carrier := pairSep_mem hR_def hκ hpow_m
  have hgf : ZFSet.IsFunc (aleph1In M.carrier)
      (powersetIn M.carrier (ZFSet.prod (checkPool M P_n D) P_n.P)) g :=
    ⟨Filling.pairSep_subset, fun r hr ↦ by
      obtain ⟨u, hu, hRu⟩ := hR_tot r hr
      refine ⟨u, Filling.pair_mem_pairSep.mpr ⟨hr, hu, hRu⟩, fun u' hu' ↦ ?_⟩
      obtain ⟨hu'p, hRu'⟩ := (Filling.pair_mem_pairSep.mp hu').2
      refine ZFSet.ext fun z ↦ ?_
      by_cases hzm : z ∈ M.carrier
      · exact (hRu' z hzm).trans (hRu z hzm).symm
      · exact ⟨fun h ↦ (hzm (TransitiveModel.trans ((mem_powersetIn hprod_m).mp hu'p).1 h)).elim,
          fun h ↦ (hzm (TransitiveModel.trans ((mem_powersetIn hprod_m).mp hu).1 h)).elim⟩⟩
  have hg_dom : ∀ r ∈ aleph1In M.carrier, r ∈ dom g :=
    fun r hr ↦ (dom_eq_of_isFunc hgf).symm ▸ hr
  have hg_name : ∀ r ∈ aleph1In M.carrier, Name P_n (apply g r) := fun r hr ↦ by
    obtain ⟨hm, hsub⟩ := (mem_powersetIn hprod_m).mp (apply_mem_codomain hgf hr)
    exact ⟨hm, isName_iff.mpr fun z hz ↦ by
      obtain ⟨c, hc, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
      exact ⟨c, p, rfl, hp, (isName_of_mem_checkPool hoₙ hD hc).isName⟩⟩
  refine ⟨g, hgm, isFunction_of_isFunc hgf, hg_dom, hg_name, fun G_n hG_n r hr ↦ ?_⟩
  let G₀ := e₀n.preimage G_n
  have hG₀ : IsGeneric P₀ G₀ := e₀n.preimage_isGeneric hG_n
  let W₀ := (M.extend P₀ hG₀).carrier
  let W_n := (M.extend P_n hG_n).carrier
  have hMW₀ : M.carrier ⊆ W₀ := subset_genericExtension P₀ hG₀.one_mem
  have hW₀W : W₀ ⊆ W_n := fun _ ⟨τ, hτm, hτn, he⟩ ↦
    ⟨e₀n.mapName τ, e₀n.mapName_mem hτm, e₀n.isName_mapName hτn, by rw [e₀n.val_mapName hτn, he]⟩
  have hMWₙ : M.carrier ⊆ W_n := hMW₀.trans hW₀W
  have hrm : r ∈ M.carrier := TransitiveModel.trans hκ hr
  have hRu := (Filling.pair_mem_pairSep.mp (CaptureVertices.graph hgf hr)).2.2
  have hxrV : val G₀ (xr r) = ZFSet.pair X r := by
    rw [val_opairName hG₀.one_mem, val_check (ho₀ ▸ hG₀.one_mem), val_check (ho₀ ▸ hG₀.one_mem)]
  have hXBV : val G_n XB = ZFSet.pair X (val G₀ B₀) := by
    rw [val_opairName hG_n.one_mem, val_check (hoₙ ▸ hG_n.one_mem),
      e₀n.val_mapName cone₀.bName.isName]
  have hcat_eq_tup : ∀ {C S z_n z : ZFSet.{u}},
      HasEval W₀ (cantorRealsIn W₀) (zfNat (n + l)) C S →
      C ∈ W₀ →
      z_n ∈ tuples W_n (cantorRealsIn W_n) (zfNat n) →
      z ∈ tuples W_n (cantorRealsIn W_n) (zfNat l) →
      ((∃ t ∈ tuples W_n (cantorRealsIn W_n) (zfNat (n + l)),
          (∀ i ∈ zfNat n, apply t i = apply z_n i) ∧
          (∀ q ∈ zfNat l, apply t (ordAdd (zfNat n) q) = apply z q) ∧
          evalCodeOn W_n (n + l) C t) ↔
        evalCodeOn W_n (n + l) C (concatTuple n l z_n z)) := by
    intro C S z_n z _ _ hzn hz
    have hct := concatTuple_mem_tuples cantorRealsIn_mem hzn hz
    constructor
    · rintro ⟨t, htt, h1, h2, hev⟩
      have heq : t = concatTuple n l z_n z := func_ext
        ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (n + l))).mp htt)
        ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (n + l))).mp hct) fun idx hidx ↦ by
          obtain ⟨k, rfl⟩ := index_cases hidx
          by_cases hk : k.val < n
          · rw [apply_concatTuple_lt' hk]; exact h1 _ (zfNat_mem_iff.mpr hk)
          · have hkeq : k.val = n + (k.val - n) := by omega
            rw [hkeq, apply_concatTuple_add' (by omega), ← ordAdd_zfNat n (k.val - n)]
            exact h2 _ (zfNat_mem_iff.mpr (by omega))
      rwa [← heq]
    · intro hev
      exact ⟨concatTuple n l z_n z, hct,
        fun i hi ↦ by obtain ⟨k, rfl⟩ := index_cases hi; exact apply_concatTuple_lt' k.isLt,
        fun q hq ↦ by
          obtain ⟨k, rfl⟩ := index_cases hq
          rw [ordAdd_zfNat]; exact apply_concatTuple_add' k.isLt, hev⟩
  have hz_cr := hz_mem G_n hG_n
  have hz_in_cr : ∀ {z : ZFSet.{u}}, z ∈ val G₀ B₀ →
      z ∈ tuples W_n (cantorRealsIn W_n) (zfNat l) := fun {z} hzB ↦ by
    have hBsub : val G₀ B₀ ⊆ tuples W₀ X (zfNat l) :=
      borel_sub (hMW₀ cone₀.hx) (hMW₀ hlv) (mem_positives.mp (cone₀.pos G₀ hG₀)).1
    have hXsub₀ : X ⊆ cantorRealsIn W₀ := hXsub.trans (cantorRealsIn_sub_of_subset hMW₀)
    exact cantor_tuples_sub hW₀W l
      (tuples_sub_cantor (hMW₀ cone₀.hx) hXsub₀ _ (zfNat_mem_omega l) (hBsub hzB))
  have hcp_sub : ∀ {k : ℕ} {c : ZFSet.{u}},
      c ∈ checkPool M P₀ (codeBase (zfNat k)) →
      ∀ H, ∀ hH : IsGeneric P₀ H, val H c ⊆ codeBase (zfNat k) := fun {k c} hc H hH x hx ↦ by
    have hsub := ((mem_powersetIn (prod_mem (codeBaseCk_mem
      (TransitiveModel.trans omega_mem (zfNat_mem_omega k))) hP₀m)).mp hc).2
    obtain ⟨w, p, hwp, _, rfl⟩ := Forcing.mem_val.mp hx
    obtain ⟨w₀, hw₀, rfl⟩ := RandomGuess.mem_checks.mp (ZFSet.pair_mem_prod.mp (hsub hwp)).1
    rwa [val_check (ho₀ ▸ hH.one_mem)]
  refine ZFSet.ext fun A ↦ ?_
  rw [mem_liftedGuideCode_pos hn]
  constructor
  · intro hA
    obtain ⟨c, p, hcp, hpG, rfl⟩ := Forcing.mem_val.mp hA
    have hcm := TransitiveModel.trans ((mem_powersetIn hprod_m).mp (apply_mem_codomain hgf hr)).1
      hcp
    obtain ⟨-, c', hc'P, p', hp'P, hpair, cN, hcN, dN, hdN, q, hqP, hf0, hple, hfn⟩ :=
      (hRu (ZFSet.pair c p) hcm).mp hcp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    have hqG₀ : q ∈ G₀ := ⟨hqP, hG_n.upward hpG (e₀n.apply_mem_P hqP) hple⟩
    have hcN₀ := niceCodeName_isName ho₀ hnlv hcN
    have hdN₀ := niceCodeName_isName ho₀ hnv hdN
    have ht0 := ((good0Req n l).forced_iff hcN₀ hdN₀ hΦN (hxr_N r hrm) hqP).mp hf0 G₀ hG₀ hqG₀
    obtain ⟨X₁, -, r₁, -, hxeq, S, hSW₀, U, hUW₀, hCS, hDU, heqΦ⟩ := ht0
    rw [hxrV] at hxeq; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hxeq
    have htn := ((liftClauseReq n l).forced_iff (isName_of_mem_checkPool hoₙ hD hc'P)
      (hCD_N cN hcN dN hdN) hXB_N hzN hp'P).mp hfn G_n hG_n hpG
    obtain ⟨X₂, -, B₂, -, hxbeq, C₂, -, D₂, -, hcdeq, hpos, hsub, hevD, hiff⟩ := htn
    rw [hXBV] at hxbeq; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hxbeq
    have hCDV : val G_n (CD cN dN) = ZFSet.pair (val G₀ cN) (val G₀ dN) := by
      rw [val_opairName hG_n.one_mem, e₀n.val_mapName hcN₀.isName, e₀n.val_mapName hdN₀.isName]
    rw [hCDV] at hcdeq; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hcdeq
    refine ⟨hpos, hsub, val G₀ cN, hcN₀.value hG₀, S, hSW₀, val G₀ dN, hdN₀.value hG₀, U, hUW₀,
      hCS, hDU, heqΦ, hevD, fun z hz ↦ ?_⟩
    rw [hiff z hz]
    exact hcat_eq_tup hCS (hcN₀.value hG₀) hz_cr (hz_in_cr hz)
  · rintro ⟨hpos, hsub, C, hCW₀, S, hSW₀, D, hDW₀, U, hUW₀, hCS, hDU, heqΦ, hevD, hiff⟩
    have hAm : A ∈ W_n :=
      TransitiveModel.trans (positives_mem (hMWₙ cone₀.hx) (hMWₙ hlv)) hpos
    have hAD : A ⊆ tuples M.carrier X (zfNat l) := by
      rw [show tuples M.carrier X (zfNat l) = tuples W_n X (zfNat l) from
        (tuples_eq_ground cone₀.hx cone₀.hl hG_n).symm]
      exact borel_sub (hMWₙ cone₀.hx) (hMWₙ hlv) (mem_positives.mp hpos).1
    obtain ⟨c, hcP, rfl⟩ := exists_checkPool_eq_of_sub hoₙ hD hG_n hAm hAD
    obtain ⟨c₀, hc₀m, hc₀n, rfl⟩ := hCW₀
    obtain ⟨d₀, hd₀m, hd₀n, rfl⟩ := hDW₀
    have hCsub : val G₀ c₀ ⊆ codeBase (zfNat (n + l)) := hCS.1
    have hDsub : val G₀ d₀ ⊆ codeBase (zfNat n) := hDU.1
    obtain ⟨c₁, hc₁P, hc₁_val⟩ := exists_checkPool_eq_of_sub ho₀ (codeBase_mem hnlv) hG₀
      ⟨c₀, hc₀m, hc₀n, rfl⟩ hCsub
    obtain ⟨d₁, hd₁P, hd₁_val⟩ := exists_checkPool_eq_of_sub ho₀ (codeBase_mem hnv) hG₀
      ⟨d₀, hd₀m, hd₀n, rfl⟩ hDsub
    obtain ⟨cN, hcN, hval_cN⟩ := niceCodeNames_represents ho₀ hnlv
      (isName_of_mem_checkPool ho₀ (codeBase_mem hnlv) hc₁P) (hcp_sub hc₁P)
    obtain ⟨dN, hdN, hval_dN⟩ := niceCodeNames_represents ho₀ hnv
      (isName_of_mem_checkPool ho₀ (codeBase_mem hnv) hd₁P) (hcp_sub hd₁P)
    have hcN₀ := niceCodeName_isName ho₀ hnlv hcN
    have hdN₀ := niceCodeName_isName ho₀ hnv hdN
    have ht0 : (good0Req n l).test W₀ (val G₀ cN) (val G₀ dN) (val G₀ Φ_name) (val G₀ (xr r)) :=
      ⟨X, hMW₀ cone₀.hx, r, hMW₀ hrm, hxrV, S, hSW₀, U, hUW₀,
        by rwa [hval_cN G₀ hG₀, hc₁_val], by rwa [hval_dN G₀ hG₀, hd₁_val], heqΦ⟩
    obtain ⟨q, hqG₀, hf0⟩ := ((good0Req n l).truth hcN₀ hdN₀ hΦN (hxr_N r hrm) hG₀).mp ht0
    have hCDV : val G_n (CD cN dN) = ZFSet.pair (val G₀ cN) (val G₀ dN) := by
      rw [val_opairName hG_n.one_mem, e₀n.val_mapName hcN₀.isName, e₀n.val_mapName hdN₀.isName]
    have htn : (liftClauseReq n l).test W_n (val G_n c) (val G_n (CD cN dN))
        (val G_n XB) (val G_n z_name) :=
      ⟨X, hMWₙ cone₀.hx, val G₀ B₀, hW₀W (cone₀.bName.value hG₀), hXBV,
        val G₀ cN, hW₀W (hcN₀.value hG₀), val G₀ dN, hW₀W (hdN₀.value hG₀), hCDV,
        hpos, hsub, by rwa [hval_dN G₀ hG₀, hd₁_val], fun z hz ↦ by
          rw [hiff z hz, hval_cN G₀ hG₀, hc₁_val]
          exact (hcat_eq_tup hCS ⟨c₀, hc₀m, hc₀n, rfl⟩ hz_cr (hz_in_cr hz)).symm⟩
    obtain ⟨p₁, hp₁G, hf₁⟩ := ((liftClauseReq n l).truth
      (isName_of_mem_checkPool hoₙ hD hcP) (hCD_N cN hcN dN hdN) hXB_N hzN hG_n).mp htn
    obtain ⟨p, hpG, hpp₁, hpq⟩ := hG_n.directed hp₁G hqG₀.2
    have hfp : (liftClauseReq n l).Forced M.carrier P_n.P P_n.le p c (CD cN dN) XB z_name :=
      ((liftClauseReq n l).forced_iff (isName_of_mem_checkPool hoₙ hD hcP)
        (hCD_N cN hcN dN hdN) hXB_N hzN (hG_n.subset hpG)).mpr fun H hH hpH ↦
          ((liftClauseReq n l).forced_iff (isName_of_mem_checkPool hoₙ hD hcP)
            (hCD_N cN hcN dN hdN) hXB_N hzN (hG_n.subset hp₁G)).mp hf₁
            H hH (hH.upward hpH (hG_n.subset hp₁G) hpp₁)
    have hcp_mem : ZFSet.pair c p ∈ apply g r :=
      (hRu (ZFSet.pair c p) (pair_mem (TransitiveModel.trans hCP hcP)
        (TransitiveModel.trans hPₙm (hG_n.subset hpG)))).mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hcP, hG_n.subset hpG⟩,
          c, hcP, p, hG_n.subset hpG, rfl, cN, hcN, dN, hdN, q, hqG₀.1, hf0, hpq, hfp⟩
    exact Forcing.mem_val.mpr ⟨c, p, hcp_mem, hpG, rfl⟩

/-! ### 3. Stage `0 → 1` monotonicity, public splice helpers, and `build_borel_table_seq` -/

/-- Monotonicity from stage `0` to stage `1` (`0 < l`): every `A ∈ liftedGuideCode ... 0`
that remains positive in `W₁` also belongs to `liftedGuideCode ... 1`. -/
theorem liftedGuideCode_mono_zero {M : CTM.{u}} {X B₀ : ZFSet.{u}}
    (T : ReadTableTower M X) {l : ℕ} (hl : 0 < l)
    {G₀ G₁ : Set ZFSet.{u}} (hG₀ : IsGeneric (T.order 0) G₀)
    (hG₁ : IsGeneric (T.order 1) G₁)
    (hproj : projImage (T.order 0) (T.forget 0 1) G₁ = G₀)
    (L : BorelGuideLiftSeq (M.extend (T.order 0) hG₀).carrier X l B₀)
    (hB₀ : B₀ ∈ positives (M.extend (T.order 0) hG₀).carrier X (zfNat l))
    {r A : ZFSet.{u}} (hr : r ∈ aleph1In (M.extend (T.order 0) hG₀).carrier)
    (hA₁ : A ∈ positives (M.extend (T.order 1) hG₁).carrier X (zfNat l))
    (hmem : A ∈ liftedGuideCode (M.extend (T.order 0) hG₀).carrier
      (M.extend (T.order 0) hG₀).carrier X B₀ L.Φ_tab r ∅ l 0) :
    A ∈ liftedGuideCode (M.extend (T.order 0) hG₀).carrier
      (M.extend (T.order 1) hG₁).carrier X B₀ L.Φ_tab r (val G₁ (T.z_name 1)) l 1 := by
  let W₀ := (M.extend (T.order 0) hG₀).carrier
  let W₁ := (M.extend (T.order 1) hG₁).carrier
  let x₁ := val G₁ (T.z_name 1)
  have hπ : HasProjection (T.order 0) (T.order 1) (T.forget 0 1) := by
    simpa [Nat.zero_add] using T.proj 0 1
  have hW₀W : W₀ ⊆ W₁ := by
    have hsub := projImage_ext_sub hπ hG₁
    have haux : ∀ {G' G'' : Set ZFSet.{u}} (_ : G' = G'')
        (h1 : IsGeneric (T.order 0) G') (h2 : IsGeneric (T.order 0) G''),
        (M.extend (T.order 0) h1).carrier ⊆ W₁ →
        (M.extend (T.order 0) h2).carrier ⊆ W₁ := by
      intro _ _ he _ _ h; subst he; exact h
    exact haux hproj (projImage_generic hπ hG₁) hG₀ hsub
  have hMW₀ : M.carrier ⊆ W₀ := subset_genericExtension _ hG₀.one_mem
  have hx₀ : X ∈ W₀ := hMW₀ T.X_mem
  have hXsub₀ : X ⊆ cantorRealsIn W₀ :=
    T.X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMW₀)
  have hlm₀ : zfNat.{u} l ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega l)
  have h1m₀ : zfNat.{u} 1 ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have h1lm₀ : zfNat.{u} (1 + l) ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega (1 + l))
  have hB₀sub : B₀ ⊆ tuples W₀ X (zfNat l) := borel_sub hx₀ hlm₀ (mem_positives.mp hB₀).1
  unfold liftedGuideCode at hmem; simp only [ite_true, ZFSet.mem_sep] at hmem
  obtain ⟨⟨hA₀, hAB⟩, h0_in⟩ := hmem
  have hAb₀ : A ∈ borel W₀ X (zfNat l) := (mem_positives.mp hA₀).1
  obtain ⟨C₀, hC₀m, S₀, hS₀b, hC₀S₀, hS₀eq⟩ := exists_cantor_code_of_borel hx₀ hXsub₀ hl hAb₀
  let C := reindexCodeOf l (1 + l) (fun i ↦ ⟨i.val + 1, by have := i.isLt; omega⟩) C₀
  have hCm : C ∈ W₀ := reindexCodeOf_mem _ hC₀m
  have hCS := hasEval_reindexCodeOf cantorRealsIn_mem
    (fun i : Fin l ↦ (⟨i.val + 1, by have := i.isLt; omega⟩ : Fin (1 + l))) hC₀m hC₀S₀
  let S := ZFSet.sep (fun t ↦
    reindexTuple (1 + l) l (fun i ↦ ⟨i.val + 1, by have := i.isLt; omega⟩) t ∈ S₀)
    (tuples W₀ (cantorRealsIn W₀) (zfNat (1 + l)))
  have hS_tr := hasEval_trace hx₀ hXsub₀ hCS
  have hS_int_mem : S ∩ tuples W₀ X (zfNat (1 + l)) ∈ borel W₀ X (zfNat (1 + l)) :=
    hS_tr.borel hx₀ h1lm₀
  have hconcat_iff : ∀ u ∈ tuples W₀ X (zfNat 1), ∀ z ∈ B₀,
      concatTuple 0 l (reindexTuple 1 0 (Fin.castLE (Nat.le_add_right 0 1)) u) z ∈ A ↔
      concatTuple 1 l u z ∈ S ∩ tuples W₀ X (zfNat (1 + l)) := by
    intro u hu z hz
    have hzX : z ∈ tuples W₀ X (zfNat l) := hB₀sub hz
    have hct := concatTuple_mem_tuples hx₀ hu hzX
    have hct_cr := tuples_sub_cantor hx₀ hXsub₀ (zfNat (1 + l)) (zfNat_mem_omega (1 + l)) hct
    have h0e : reindexTuple 1 0 (Fin.castLE (Nat.le_add_right 0 1)) u ∈ tuples W₀ X (zfNat 0) :=
      reindexTuple_mem_tuples hx₀ (Fin.castLE (Nat.le_add_right 0 1)) hu
    have hc0 : concatTuple 0 l (reindexTuple 1 0 (Fin.castLE (Nat.le_add_right 0 1)) u) z = z :=
      func_ext
        ((mem_tuples hx₀ (zfNat_mem_omega (0 + l))).mp (concatTuple_mem_tuples hx₀ h0e hzX))
        ((mem_tuples hx₀ (zfNat_mem_omega (0 + l))).mp (by simpa [Nat.zero_add] using hzX))
        fun i hi ↦ by
          obtain ⟨q, rfl⟩ := index_cases hi
          change apply (zfFinSeq (0 + l) fun t : Fin (0 + l) ↦
            if t.val < 0 then apply _ (zfNat t.val) else apply z (zfNat (t.val - 0)))
            (zfNat q.val) = _
          rw [tuple_apply (i := q)]; simp
    have hre : reindexTuple (1 + l) l (fun i ↦ ⟨i.val + 1, by have := i.isLt; omega⟩)
        (concatTuple 1 l u z) = z :=
      func_ext
        ((mem_tuples hx₀ (zfNat_mem_omega l)).mp
          (reindexTuple_mem_tuples hx₀ _ hct))
        ((mem_tuples hx₀ (zfNat_mem_omega l)).mp hzX) fun i hi ↦ by
          obtain ⟨q, rfl⟩ := index_cases hi
          rw [apply_reindexTuple _ _ q]
          change apply (zfFinSeq (1 + l) fun t : Fin (1 + l) ↦
            if t.val < 1 then apply u (zfNat t.val) else apply z (zfNat (t.val - 1)))
            (zfNat (q.val + 1)) = _
          rw [tuple_apply (i := ⟨q.val + 1, by omega⟩)]; simp
    rw [hc0, ZFSet.mem_inter, and_iff_left hct, ZFSet.mem_sep]
    have hre' : reindexTuple (1 + l) l
        (fun i ↦ ⟨i.val + 1, by have := i.isLt; omega⟩) (concatTuple 1 l u z) = z := hre
    exact ⟨fun h ↦ ⟨hct_cr, by rw [hre']; exact (ZFSet.mem_inter.mp (hS₀eq.symm ▸ h)).1⟩,
      fun ⟨_, h⟩ ↦ by rw [hre'] at h; rw [← hS₀eq]; exact ZFSet.mem_inter.mpr ⟨h, hzX⟩⟩
  have hΦ_func := L.Φ_func r hr 1
  have hΦ₁b : apply (apply L.Φ_tab (ZFSet.pair r (zfNat 1)))
      (S ∩ tuples W₀ X (zfNat (1 + l))) ∈ borel W₀ X (zfNat 1) :=
    apply_mem_codomain hΦ_func hS_int_mem
  obtain ⟨D, hDm, U, hUb, hDU, hUeq⟩ := exists_cantor_code_of_borel hx₀ hXsub₀ Nat.one_pos hΦ₁b
  have hnp_dis := L.padRight_disagree_nonpos r hr (n := 0) (k := 1)
    (by simpa [Nat.zero_add] using hAb₀) hS_int_mem hconcat_iff
  have hnp_notU : ¬ Positive W₀ X (zfNat 1)
      ((tuples W₀ (cantorRealsIn W₀) (zfNat 1) \ U) ∩ tuples W₀ X (zfNat 1)) := by
    intro hp; apply hnp_dis
    refine positive_mono hp fun u hu ↦ ?_
    obtain ⟨hdiff, huX⟩ := ZFSet.mem_inter.mp hu
    have huU : u ∉ U := (ZFSet.mem_sdiff.mp hdiff).2
    have huΦ : u ∉ apply (apply L.Φ_tab (ZFSet.pair r (zfNat 1)))
        (S ∩ tuples W₀ X (zfNat (1 + l))) := by
      intro hm; exact huU (ZFSet.mem_inter.mp (hUeq.symm ▸ hm)).1
    have hu0 : reindexTuple 1 0 (Fin.castLE (Nat.le_add_right 0 1)) u = ∅ := ZFSet.ext fun w ↦
      ⟨fun hw ↦ by
        have hf := (mem_tuples hx₀ (zfNat_mem_omega 0)).mp
          (reindexTuple_mem_tuples hx₀ (Fin.castLE (Nat.le_add_right 0 1)) huX)
        obtain ⟨i, hi, _, _, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hw)
        exact (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim,
       fun hw ↦ (ZFSet.notMem_empty w hw).elim⟩
    exact ZFSet.mem_sep.mpr ⟨huX, fun hiff ↦ huΦ (hiff.mp (hu0.symm ▸ h0_in))⟩
  have hDx₁ : evalCodeOn W₁ 1 D x₁ := by
    by_contra hfalse
    have hnD_ev := hasEval_trace hx₀ hXsub₀ (hasEval_negCode cantorRealsIn_mem hDU)
    have hnD_true : evalCodeOn W₁ 1 (negCode D) x₁ :=
      (evalCodeOn_negCode_of_sub hW₀W hDm hDU (T.z_mem_tuples 1 G₁ hG₁)).mpr hfalse
    exact evalCodeOn_nonpos_false_zero T 1 hG₀ hG₁ hproj (negCode_mem hDm) hnD_ev hnp_notU hnD_true
  have hSm : S ∈ W₀ := TransitiveModel.trans (borel_mem _ cantorRealsIn_mem _ h1lm₀)
    (hCS.borel cantorRealsIn_mem h1lm₀)
  have hUm : U ∈ W₀ := TransitiveModel.trans (borel_mem _ cantorRealsIn_mem _ h1m₀) hUb
  refine (mem_liftedGuideCode_pos Nat.one_pos).mpr
    ⟨hA₁, hAB, C, hCm, S, hSm, D, hDm, U, hUm, hCS, hDU, hUeq, hDx₁, fun z hzB ↦ ?_⟩
  have hzX : z ∈ tuples W₀ X (zfNat l) := hB₀sub hzB
  have hz_cr₀ : z ∈ tuples W₀ (cantorRealsIn W₀) (zfNat l) :=
    tuples_sub_cantor hx₀ hXsub₀ (zfNat l) (zfNat_mem_omega l) hzX
  have hz_cr₁ : z ∈ tuples W₁ (cantorRealsIn W₁) (zfNat l) := cantor_tuples_sub hW₀W l hz_cr₀
  have hC₀_ev_W₁ : HasEval W₁ (cantorRealsIn W₁) (zfNat l) C₀ _ :=
    (hasEval_cantor_lift hW₀W hC₀m hC₀S₀).choose_spec.2
  have hz_iff_C₀ : z ∈ A ↔ evalCodeOn W₁ l C₀ z := by
    rw [evalCodeOn_iff_of_hasEval hC₀_ev_W₁,
      ← hasEval_cantor_mem_iff hW₀W hC₀S₀ hC₀_ev_W₁ hz_cr₀, ← hS₀eq, ZFSet.mem_inter]
    exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, hzX⟩⟩
  rw [hz_iff_C₀, evalCodeOn_reindexCodeOf hW₀W
    (fun i : Fin l ↦ (⟨i.val + 1, by have := i.isLt; omega⟩ : Fin (1 + l))) hC₀m hC₀S₀
    (concatTuple_mem_tuples cantorRealsIn_mem (T.z_mem_tuples 1 G₁ hG₁) hz_cr₁)]
  have hre : reindexTuple (1 + l) l (fun i ↦ ⟨i.val + 1, by have := i.isLt; omega⟩)
      (concatTuple 1 l x₁ z) = z :=
    func_ext
      ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mp
        (reindexTuple_mem_tuples cantorRealsIn_mem _
          (concatTuple_mem_tuples cantorRealsIn_mem (T.z_mem_tuples 1 G₁ hG₁) hz_cr₁)))
      ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mp hz_cr₁) fun i hi ↦ by
        obtain ⟨q, rfl⟩ := index_cases hi
        rw [apply_reindexTuple _ _ q]
        change apply (zfFinSeq (1 + l) fun t : Fin (1 + l) ↦
          if t.val < 1 then apply x₁ (zfNat t.val) else apply z (zfNat (t.val - 1)))
          (zfNat (q.val + 1)) = _
        rw [tuple_apply (i := ⟨q.val + 1, by omega⟩)]; simp
  rw [hre]

private def hasEvalPairBTS : Requirement.{u} where
  test := fun V _ a b xl _ ↦
    ∃ X ∈ V, ∃ l ∈ V, xl = ZFSet.pair X l ∧ HasEval V X l a b
  uniform := by
    have hev : Uniform.{u} fun V _ ρ ↦ HasEval V (ρ 1) (ρ 0) (ρ 2) (ρ 3) :=
      (uniform_hasEval.reindex
        (fun | 0 => 1 | 1 => 0 | 2 => 2 | _ => 3)).of_iff fun _ _ _ _ ↦ Iff.rfl
    have hbody := (CaptureFormula.eq (.var 4) (CaptureFormula.Term.pair (.var 1) (.var 0))).and hev
    exact (Uniform.ex (Uniform.ex hbody)).of_iff fun _ _ _ _ ↦ Iff.rfl

private theorem clip_to_codeBase_bts {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {l : ZFSet.{u}} (ho : P.one = ∅) (hl : l ∈ M.carrier)
    {c₀ : ZFSet.{u}} (hc : Name P c₀) :
    ∃ c₁ ∈ checkPool M P (codeBase l),
      ∀ G, ∀ _hG : IsGeneric P G,
        val G c₁ = val G c₀ ∩ codeBase l := by
  have hPm := P.P_mem; have hlem := P.le_mem
  have h0m : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have hDm : codeBase l ∈ M.carrier := codeBase_mem hl
  have hc₀m := hc.mem
  have hck : Definable2 M.carrier (fun c t ↦ c = check ∅ t) :=
    ((definable2_check (M := M.carrier) h0m).reindex
      (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hcm : ∀ x ∈ M.carrier, check ∅ x ∈ M.carrier := fun _ hx ↦ check_mem h0m hx
  have hfdef : Definable2 M.carrier
      (fun p t ↦ memTestBTS.Forced M.carrier P.P P.le p (check ∅ t) c₀ c₀ c₀) :=
    memTestBTS.forced_term (.const hPm) (.const hlem) (.var 0)
      (check_term (.var 1)) (.const hc₀m) (.const hc₀m) (.const hc₀m)
  let c₁ := ZFSet.sep (fun z ↦ ∃ t ∈ codeBase l, ∃ p ∈ P.P,
    z = ZFSet.pair (check ∅ t) p ∧
      memTestBTS.Forced M.carrier P.P P.le p (check ∅ t) c₀ c₀ c₀)
    (ZFSet.prod (RandomGuess.checks ∅ (codeBase l)) P.P)
  have hc₁m : c₁ ∈ M.carrier :=
    sep_mem_of_definable (by zfdef [hck, hcm, hfdef])
      (prod_mem (RandomGuess.checks_mem h0m hDm) hPm)
  have hc₁P : c₁ ∈ checkPool M P (codeBase l) :=
    (mem_powersetIn (prod_mem (RandomGuess.checks_mem h0m hDm) hPm)).mpr
      ⟨hc₁m, ZFSet.sep_subset⟩
  refine ⟨c₁, hc₁P, fun G hG ↦ ZFSet.ext fun x ↦ ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩⟩
  · obtain ⟨σ, p, hσp, hpG, rfl⟩ := Forcing.mem_val.mp hx
    obtain ⟨-, t, htD, p', hp'P, hpair, hf⟩ := ZFSet.mem_sep.mp hσp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    have htm := TransitiveModel.trans hDm htD
    have hchk : Name P (check ∅ t) := check_name ho htm
    have htest := (memTestBTS.forced_iff hchk hc hc hc hp'P).mp hf G hG hpG
    change val G (check ∅ t) ∈ val G c₀ at htest
    rw [val_check (ho ▸ hG.one_mem)] at htest ⊢
    exact ZFSet.mem_inter.mpr ⟨htest, htD⟩
  · obtain ⟨hx0, htD⟩ := ZFSet.mem_inter.mp hx
    have htm := TransitiveModel.trans hDm htD
    have hchk : Name P (check ∅ x) := check_name ho htm
    have htest : memTestBTS.test (M.extend P hG).carrier
        (val G (check ∅ x)) (val G c₀) (val G c₀) (val G c₀) := by
      change val G (check ∅ x) ∈ val G c₀
      rwa [val_check (ho ▸ hG.one_mem)]
    obtain ⟨p, hpG, hf⟩ := (memTestBTS.truth hchk hc hc hc hG).mp htest
    refine Forcing.mem_val.mpr ⟨check ∅ x, p, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨RandomGuess.mem_checks.mpr ⟨x, htD, rfl⟩, hG.subset hpG⟩,
        x, htD, p, hG.subset hpG, rfl, hf⟩, hpG, val_check (ho ▸ hG.one_mem) x⟩

set_option linter.longDeclaration false in
/-- Mixing inside slice `m` of a `BorelTable` `T` agreeing with `T_base` on slice `m`
(public version for `BorelTableSeq`). -/
theorem table_mix_in_slice_pub {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {X l B T g T_base : ZFSet.{u}} (P_tag : TagPartition M) (m : ℕ)
    (cone : BorelConeName P X l B) (hl0 : (∅ : ZFSet.{u}) ∈ l)
    (hreals : ∀ x ∈ X, x ∈ ZFSet.funs ZFSet.omega.{u} ZFSet.omega.{u})
    (hT : BorelTable P X l B T)
    (hgFil : ∀ G, ∀ hg : IsGeneric P G, ∀ r ∈ aleph1In M.carrier,
      BorelFilter (M.extend _ hg).carrier X l (val G B) (val G (apply g r)))
    (hT_in_g : ∀ G, ∀ _hg : IsGeneric P G, ∀ r ∈ aleph1In M.carrier,
      ∀ ξ ∈ aleph1In M.carrier, val G (apply T (ZFSet.pair r ξ)) ∈ val G (apply g r))
    (hTb_code : ∀ r ∈ aleph1In M.carrier, ∀ a ∈ niceCodeNames M.carrier P.P P.le l,
      ∃ η ∈ aleph1In M.carrier, ∀ G, ∀ hg : IsGeneric P G,
        ∀ A ∈ val G (apply g r),
          HasEval (M.extend _ hg).carrier X l (val G a) A →
            val G (apply T_base (ZFSet.pair r η)) = A)
    (hT_sl : ∀ r ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
      apply T (ZFSet.pair r (P_tag.sliceTag m η)) = apply T_base (ZFSet.pair r η))
    {r : ZFSet.{u}} (hr : r ∈ aleph1In M.carrier)
    {A : ZFSet.{u} → ZFSet.{u} → Prop} (hA : Definable2 M.carrier A)
    (hnum : ∀ p ∈ P.P, ∀ e ∈ entries M.carrier true, A p e →
      ∃ ξ ∈ aleph1In M.carrier, e = ZFSet.pair r ξ)
    (huniq : ∀ p ∈ P.P, ∀ q ∈ P.P, P.Compat p q →
      ∀ e ∈ entries M.carrier true, ∀ e' ∈ entries M.carrier true,
        A p e → A q e' → e = e') :
    ∃ ξ ∈ aleph1In M.carrier, P_tag.InSliceUpTo m ξ ∧
      ∀ p ∈ P.P, ∀ e ∈ entries M.carrier true, A p e →
        ∀ G, ∀ _hg : IsGeneric P G, p ∈ G →
          val G (apply T (ZFSet.pair r ξ)) = val G (apply T e) := by
  have hlv : l ∈ M.carrier := TransitiveModel.trans omega_mem cone.hl
  have hκ := aleph1In_mem (M := M.carrier)
  have hPm := P.P_mem; have hlem := P.le_mem; have ho : P.one = ∅ := cone.top
  have hrm : r ∈ M.carrier := TransitiveModel.trans hκ hr
  have hNC := niceCodeNames_mem hPm hlem hlv
  have hC := codeBaseCk_mem (V := M.carrier) hlv
  have h0m : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  let xl := opairName P.one (check ∅ X) (check ∅ l)
  have hxl : Name P xl := ⟨opairName_mem P.one_mem (check_mem h0m cone.hx) (check_mem h0m hlv),
    opairName_isName P.one_mem_P (check_name ho cone.hx).isName (check_name ho hlv).isName⟩
  have h0N : Name P ∅ := ⟨h0m, isName_iff.mpr fun z hz ↦ (ZFSet.notMem_empty z hz).elim⟩
  have hT_app_m : ∀ ξ ∈ M.carrier, apply T (ZFSet.pair r ξ) ∈ M.carrier :=
    fun ξ hξ ↦ app_mem _ hT.mem _ (pair_mem hrm hξ)
  let IsTarget (q ξ : ZFSet.{u}) : Prop :=
    ξ ∈ aleph1In M.carrier ∧ ∃ p ∈ P.P, P.Le q p ∧ A p (ZFSet.pair r ξ)
  have hIsTarget_def : Definable2 M.carrier IsTarget := by
    unfold IsTarget; zfdef [hA, CapturePatterns.le_def P]
  have hTgt_uniq {q ξ₁ ξ₂ : ZFSet.{u}} (hq : q ∈ P.P)
      (h1 : IsTarget q ξ₁) (h2 : IsTarget q ξ₂) : ξ₁ = ξ₂ := by
    obtain ⟨hξ₁, p₁, hp₁, hle₁, hA₁⟩ := h1
    obtain ⟨hξ₂, p₂, hp₂, hle₂, hA₂⟩ := h2
    exact (ZFSet.pair_inj.mp (huniq p₁ hp₁ p₂ hp₂ ⟨q, hq, hle₁, hle₂⟩ _
      ((mem_entries (wide := true)).mpr ⟨hr, hξ₁⟩) _
      ((mem_entries (wide := true)).mpr ⟨hr, hξ₂⟩) hA₁ hA₂)).2
  have hforc_def : Definable3 M.carrier fun q c b ↦
      hasEvalPairBTS.Forced M.carrier P.P P.le q c b xl ∅ :=
    hasEvalPairBTS.forced_term (.const hPm) (.const hlem) (.var 0)
      (.var 1) (.var 2) (.const hxl.mem) (.const h0m)
  have hdef_app_p : Definable2 M.carrier fun b ξ ↦ b = apply T (ZFSet.pair r ξ) := by
    have _ := hT.mem
    exact (by zfdef [def_app, app_mem] : Definable2 M.carrier fun b ξ ↦
      ∃ p ∈ M.carrier, p = ZFSet.pair r ξ ∧ b = apply T p).of_iff fun ρ hρ ↦
        ⟨fun ⟨_, _, hp, hb⟩ ↦ by subst hp; exact hb,
         fun hb ↦ ⟨_, pair_mem hrm (hρ 1), rfl, hb⟩⟩
  have hforc_T_def : Definable3 M.carrier fun q c ξ ↦
      hasEvalPairBTS.Forced M.carrier P.P P.le q c (apply T (ZFSet.pair r ξ)) xl ∅ := by
    have h : Definable3 M.carrier fun q c ξ ↦
        ∃ b ∈ M.carrier, b = apply T (ZFSet.pair r ξ) ∧
          hasEvalPairBTS.Forced M.carrier P.P P.le q c b xl ∅ := by
      zfdef [hdef_app_p, hT_app_m, hforc_def]
    exact h.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, he, hf⟩ ↦ by change _ = apply T (ZFSet.pair r (ρ 2)) at he; rwa [← he],
       fun hf ↦ ⟨_, hT_app_m _ (hρ 2), rfl, hf⟩⟩
  let Good (q c : ZFSet.{u}) : Prop :=
    c ∈ niceCodeNames M.carrier P.P P.le l ∧
    ((∃ ξ ∈ aleph1In M.carrier, IsTarget q ξ ∧
        hasEvalPairBTS.Forced M.carrier P.P P.le q c (apply T (ZFSet.pair r ξ)) xl ∅) ∨
     ((∀ q' ∈ P.P, P.Le q' q → ¬ ∃ ξ ∈ aleph1In M.carrier, IsTarget q' ξ) ∧
        hasEvalPairBTS.Forced M.carrier P.P P.le q c B xl ∅))
  have hGood_def : Definable2 M.carrier Good := by
    have hf_B : Definable2 M.carrier fun q c ↦
        hasEvalPairBTS.Forced M.carrier P.P P.le q c B xl ∅ :=
      hasEvalPairBTS.forced_term (.const hPm) (.const hlem) (.var 0)
        (.var 1) (.const cone.bName.mem) (.const hxl.mem) (.const h0m)
    unfold Good; zfdef [hIsTarget_def, hforc_T_def, hf_B, CapturePatterns.le_def P]
  let S := ZFSet.sep (fun q ↦ ∃ c ∈ niceCodeNames M.carrier P.P P.le l, Good q c) P.P
  have hSm : S ∈ M.carrier := sep_mem_of_definable (by zfdef [hGood_def]) hPm
  have hS_dense : ∀ q₀ ∈ P.P, ∃ q ∈ S, P.Le q q₀ := by
    intro q₀ hq₀
    have hpick : ∃ q₁ ∈ P.P, P.Le q₁ q₀ ∧
        ((∃ ξ ∈ aleph1In M.carrier, IsTarget q₁ ξ) ∨
          ∀ q' ∈ P.P, P.Le q' q₁ → ¬ ∃ ξ ∈ aleph1In M.carrier, IsTarget q' ξ) := by
      by_cases h : ∃ q' ∈ P.P, P.Le q' q₀ ∧ ∃ ξ ∈ aleph1In M.carrier, IsTarget q' ξ
      · obtain ⟨q₁, hq₁, hle, hξ⟩ := h; exact ⟨q₁, hq₁, hle, .inl hξ⟩
      · push Not at h
        exact ⟨q₀, hq₀, P.le_refl q₀ hq₀,
          .inr fun q' hq' hle ⟨ξ, hξ, htg⟩ ↦ h q' hq' hle ξ hξ htg⟩
    obtain ⟨q₁, hq₁, hq₁0, hbr⟩ := hpick
    obtain ⟨G, hG, hq₁G⟩ := exists_generic M P hq₁
    have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
    have hreal : ∀ t ∈ tuples (M.extend P hG).carrier X l,
        apply (apply t ∅) ∅ ∈ ZFSet.omega.{u} := fun t ht ↦ by
      have htf := (mem_tuples (hsub cone.hx) cone.hl).mp ht
      exact apply_mem_codomain (ZFSet.mem_funs.mp (hreals _ (apply_mem_codomain htf hl0)))
        (zfNat_mem_omega 0)
    have hxlV : val G xl = ZFSet.pair X l := by
      rw [val_opairName hG.one_mem, val_check (ho ▸ hG.one_mem), val_check (ho ▸ hG.one_mem)]
    have hget_code : ∀ {b : ZFSet.{u}}, Name P b → val G b ∈ val G (apply g r) →
        ∃ q ∈ G, P.Le q q₁ ∧ ∃ c ∈ niceCodeNames M.carrier P.P P.le l,
          hasEvalPairBTS.Forced M.carrier P.P P.le q c b xl ∅ := by
      intro b hb hbg
      have hbB := (mem_positives.mp ((hgFil G hG r hr).sub _ hbg).1).1
      obtain ⟨C, hCm, hCE⟩ := exists_code_of_borel (hsub cone.hx) cone.hl hl0 hreal hbB
      obtain ⟨c₀, hc₀m, hc₀n, rfl⟩ := hCm
      obtain ⟨c₁, hc₁P, hc₁_val⟩ := clip_to_codeBase_bts ho hlv ⟨hc₀m, hc₀n⟩
      have hc₁_eq : val G c₁ = val G c₀ := by
        rw [hc₁_val G hG]
        exact ZFSet.ext fun x ↦ ⟨fun h ↦ (ZFSet.mem_inter.mp h).1,
          fun h ↦ ZFSet.mem_inter.mpr ⟨h, hCE.1 h⟩⟩
      obtain ⟨c, hc, hval_eq⟩ := niceCodeNames_represents ho hlv
        (isName_of_mem_checkPool ho (codeBase_mem hlv) hc₁P)
        (fun H hH ↦ by rw [hc₁_val H hH]; exact fun _ h ↦ (ZFSet.mem_inter.mp h).2)
      have hcN : Name P c := niceCodeName_isName ho hlv hc
      have htest : hasEvalPairBTS.test (M.extend P hG).carrier
          (val G c) (val G b) (val G xl) (val G ∅) :=
        ⟨X, hsub cone.hx, l, hsub hlv, hxlV, by rwa [hval_eq G hG, hc₁_eq]⟩
      obtain ⟨q₂, hq₂G, hf₂⟩ := (hasEvalPairBTS.truth hcN hb hxl h0N hG).mp htest
      obtain ⟨q, hqG, hqq₁, hqq₂⟩ := hG.directed hq₁G hq₂G
      exact ⟨q, hqG, hqq₁, c, hc,
        (hasEvalPairBTS.forced_iff hcN hb hxl h0N (hG.subset hqG)).mpr
          fun H hH hqH ↦ (hasEvalPairBTS.forced_iff hcN hb hxl h0N (hG.subset hq₂G)).mp hf₂
            H hH (hH.upward hqH (hG.subset hq₂G) hqq₂)⟩
    rcases hbr with ⟨ξ, hξ, hTgt⟩ | hnone
    · obtain ⟨q, hqG, hqq₁, c, hc, hf⟩ :=
        hget_code (hT.name ((mem_entries (wide := true)).mpr ⟨hr, hξ⟩)) (hT_in_g G hG r hr ξ hξ)
      have hTgt_q : IsTarget q ξ :=
        let ⟨h1, p, hp, hle, hA'⟩ := hTgt; ⟨h1, p, hp, hqq₁.trans hle, hA'⟩
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hG.subset hqG, c, hc, hc, .inl ⟨ξ, hξ, hTgt_q, hf⟩⟩,
        hqq₁.trans hq₁0⟩
    · obtain ⟨q, hqG, hqq₁, c, hc, hf⟩ := hget_code cone.bName (hgFil G hG r hr).top_mem
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hG.subset hqG, c, hc, hc,
        .inr ⟨fun q' hq' hle ↦ hnone q' hq' (hle.trans hqq₁), hf⟩⟩, hqq₁.trans hq₁0⟩
  obtain ⟨E, hE, hES, hEmax⟩ := exists_max_antichain_in_subset P hSm ZFSet.sep_subset
  have hE_pred : ∀ s₀ ∈ P.P, ∃ q ∈ E, P.Compat s₀ q := fun s₀ hs₀ ↦ by
    obtain ⟨q₀, hq₀S, hq₀s⟩ := hS_dense s₀ hs₀
    obtain ⟨q, hqE, w, hw, hwk, hwq⟩ := hEmax q₀ hq₀S
    exact ⟨q, hqE, w, hw, hwk.trans hq₀s, hwq⟩
  obtain ⟨hEm, hEanti⟩ := (mem_antichainsIn P).mp hE
  have hEP : E ⊆ P.P := fun _ hq ↦ ZFSet.sep_subset (hES hq)
  obtain ⟨cfn, hcfn_m, hcfn_f, hcfn_spec⟩ :=
    exists_selector_of_definable hEm hNC hGood_def fun q hq ↦ (ZFSet.mem_sep.mp (hES hq)).2
  let c_mix := ZFSet.sep (fun z ↦ ∃ w ∈ codeBaseCk l, ∃ s' ∈ P.P,
    z = ZFSet.pair w s' ∧ ∃ q ∈ E, P.Le s' q ∧ ∃ s'' ∈ P.P, P.Le s' s'' ∧
      ZFSet.pair w s'' ∈ apply cfn q)
    (ZFSet.prod (codeBaseCk l) P.P)
  have hc_mix_m : c_mix ∈ M.carrier := by
    have _ := hcfn_m; have _ := hEm
    exact sep_mem_of_definable (by zfdef [def_app, app_mem, CapturePatterns.le_def P])
      (prod_mem hC hPm)
  have hc_mix_name : Name P c_mix := ⟨hc_mix_m, by
    rw [isName_iff]; intro z hz
    obtain ⟨-, w, hw, s', hs', rfl, -⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨w₀, hw₀, rfl⟩ := RandomGuess.mem_checks.mp hw
    exact ⟨check ∅ w₀, s', rfl, hs',
      (check_name ho (TransitiveModel.trans (codeBase_mem hlv) hw₀)).isName⟩⟩
  have hcmix_val : ∀ G, ∀ _hg : IsGeneric P G,
      ∀ q ∈ E, q ∈ G → val G c_mix = val G (apply cfn q) := by
    intro G hg q hqE hqG
    have hcq := apply_mem_codomain hcfn_f hqE
    obtain ⟨_, hcq_sub, _⟩ := (mem_niceCodeNames hPm hlv).mp hcq
    ext x; constructor
    · intro hx
      obtain ⟨w, s', hws, hsG, rfl⟩ := Forcing.mem_val.mp hx
      obtain ⟨-, w₀, -, s₀, -, hpair, q', hq'E, hseq, s'', hs''P, hss', hmem'⟩ :=
        ZFSet.mem_sep.mp hws
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      have hq'G : q' ∈ G := hg.upward hsG (hEP hq'E) hseq
      have hqq' : q' = q := by
        by_contra hne
        exact hEanti.2 q' hq'E q hqE hne
          (let ⟨z, hzG, hz1, hz2⟩ := hg.directed hq'G hqG; ⟨z, hg.subset hzG, hz1, hz2⟩)
      subst hqq'
      exact Forcing.mem_val.mpr ⟨w, s'', hmem', hg.upward hsG hs''P hss', rfl⟩
    · intro hx
      obtain ⟨w, s', hws, hsG, rfl⟩ := Forcing.mem_val.mp hx
      obtain ⟨hwC, hsP⟩ := ZFSet.pair_mem_prod.mp (hcq_sub hws)
      obtain ⟨z, hzG, hzs, hzq⟩ := hg.directed hsG hqG
      have hzP := hg.subset hzG
      exact Forcing.mem_val.mpr ⟨w, z, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hwC, hzP⟩, w, hwC, z, hzP, rfl,
          q, hqE, hzq, s', hsP, hzs, hws⟩, hzG, rfl⟩
  have hcmix_sub : ∀ G, ∀ hg : IsGeneric P G, val G c_mix ⊆ codeBase l := by
    intro G hg
    have hD_Em : ZFSet.sep (fun s' ↦ ∃ q ∈ E, P.Le s' q) P.P ∈ M.carrier :=
      sep_mem_of_definable (by zfdef [CapturePatterns.le_def P]) hPm
    obtain ⟨s', hsG, hsD⟩ := hg.meets_dense _ hD_Em fun s₀ hs₀ ↦ by
      obtain ⟨q, hqE, w, hw, hws, hwq⟩ := hE_pred s₀ hs₀
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, q, hqE, hwq⟩, hws⟩
    obtain ⟨q, hqE, hsq⟩ := (ZFSet.mem_sep.mp hsD).2
    rw [hcmix_val G hg q hqE (hg.upward hsG (hEP hqE) hsq)]
    have hcq := apply_mem_codomain hcfn_f hqE
    intro x hx
    obtain ⟨w, s'', hws, _, rfl⟩ := Forcing.mem_val.mp hx
    have hwC := (ZFSet.pair_mem_prod.mp (((mem_niceCodeNames hPm hlv).mp hcq).2.1 hws)).1
    obtain ⟨w₀, _, rfl⟩ := RandomGuess.mem_checks.mp hwC
    rwa [val_check (ho ▸ hg.one_mem)]
  obtain ⟨a_mix, ha_mix, hval_amix⟩ := niceCodeNames_represents ho hlv hc_mix_name hcmix_sub
  obtain ⟨η_mix, hη_mix, hmix_eq⟩ := hTb_code r hr a_mix ha_mix
  refine ⟨P_tag.sliceTag m η_mix, P_tag.sliceTag_mem m hη_mix,
    ⟨m, le_rfl, η_mix, hη_mix, rfl⟩, fun p hp e he hAe G hg hpG ↦ ?_⟩
  obtain ⟨ξ, hξ, rfl⟩ := hnum p hp e he hAe
  have hD_Em : ZFSet.sep (fun s' ↦ ∃ q ∈ E, P.Le s' q) P.P ∈ M.carrier :=
    sep_mem_of_definable (by zfdef [CapturePatterns.le_def P]) hPm
  obtain ⟨s', hsG, hsD⟩ := hg.meets_dense _ hD_Em fun s₀ hs₀ ↦ by
    obtain ⟨q, hqE, w, hw, hws, hwq⟩ := hE_pred s₀ hs₀
    exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, q, hqE, hwq⟩, hws⟩
  obtain ⟨q, hqE, hsq⟩ := (ZFSet.mem_sep.mp hsD).2
  have hqG : q ∈ G := hg.upward hsG (hEP hqE) hsq
  have hcN : Name P (apply cfn q) := niceCodeName_isName ho hlv (apply_mem_codomain hcfn_f hqE)
  have hxlV : val G xl = ZFSet.pair X l := by
    rw [val_opairName hg.one_mem, val_check (ho ▸ hg.one_mem), val_check (ho ▸ hg.one_mem)]
  obtain ⟨w, hwG, hwp, hwq⟩ := hg.directed hpG hqG
  have hTgt_w : IsTarget w ξ := ⟨hξ, p, hp, hwp, hAe⟩
  rcases (hcfn_spec q hqE).2 with ⟨ξ', hξ', hTgt_q, hforc⟩ | ⟨hnone, -⟩
  · have hξeq : ξ' = ξ :=
      hTgt_uniq (hg.subset hwG)
        (let ⟨h1, p', hp', hle', hA'⟩ := hTgt_q; ⟨h1, p', hp', hwq.trans hle', hA'⟩)
        hTgt_w
    subst hξeq
    have htest := (hasEvalPairBTS.forced_iff hcN
      (hT.name ((mem_entries (wide := true)).mpr ⟨hr, hξ'⟩)) hxl h0N (hEP hqE)).mp
      hforc G hg hqG
    obtain ⟨X', -, l', -, hxl', hEv⟩ := htest
    rw [hxlV] at hxl'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hxl'
    have hEv' : HasEval (M.extend P hg).carrier X l (val G a_mix)
        (val G (apply T (ZFSet.pair r ξ'))) := by
      rwa [hval_amix G hg, hcmix_val G hg q hqE hqG]
    rw [hT_sl r hr η_mix hη_mix]
    exact hmix_eq G hg _ (hT_in_g G hg r hr ξ' hξ') hEv'
  · exact (hnone w (hg.subset hwG) hwq ⟨ξ, hξ, hTgt_w⟩).elim

/-- One level of a spliced coherent `BorelTable` sequence built from
`GuideLiftName` and `LiftedGuideCode`. -/
private structure SplicedSeqLevel {M : CTM.{u}} (P_tag : TagPartition M)
    (P : ForcingPoset M.carrier) (X : ZFSet.{u}) (l : ℕ) (B g : ZFSet.{u}) (n : ℕ) where
  /-- The underlying `BorelConeName`. -/
  cone : BorelConeName P X (zfNat l) B
  /-- The spliced `BorelTable`. -/
  T : ZFSet.{u}
  /-- `T` is a valid `BorelTable`. -/
  tbl : BorelTable P X (zfNat l) B T
  /-- `T` is a total function `entries M true → checkPool M P D`. -/
  Tf : ZFSet.IsFunc (entries M.carrier true) (checkPool M P (tuples M.carrier X (zfNat l))) T
  /-- Every entry evaluates inside its guide fiber `apply g r`. -/
  T_in_g : ∀ G, ∀ _hg : IsGeneric P G, ∀ r ∈ aleph1In M.carrier,
    ∀ ξ ∈ aleph1In M.carrier, val G (apply T (ZFSet.pair r ξ)) ∈ val G (apply g r)
  /-- Base tag evaluates to `val G B`. -/
  T_base : ∀ r ∈ aleph1In M.carrier, ∀ G, IsGeneric P G →
    val G (apply T (ZFSet.pair r P_tag.baseTag)) = val G B
  /-- Tags outside `InSliceUpTo (n + 1)` evaluate to `val G B`. -/
  T_out : ∀ r ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier,
    ¬ P_tag.InSliceUpTo (n + 1) ξ → ∀ G, IsGeneric P G →
      val G (apply T (ZFSet.pair r ξ)) = val G B
  /-- Coherence with an optional previous table on `InSliceUpTo n`. -/
  T_step : ∀ (r : ZFSet.{u}), r ∈ aleph1In M.carrier → ∀ ξ ∈ aleph1In M.carrier,
    True
  /-- Mixing at any guide index `r`. -/
  T_mix : ∀ r ∈ aleph1In M.carrier,
    ∀ A : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 M.carrier A →
    (∀ p ∈ P.P, ∀ e ∈ entries M.carrier true, A p e →
      ∃ ξ ∈ aleph1In M.carrier, e = ZFSet.pair r ξ) →
    (∀ p ∈ P.P, ∀ q ∈ P.P, P.Compat p q →
      ∀ e ∈ entries M.carrier true, ∀ e' ∈ entries M.carrier true,
        A p e → A q e' → e = e') →
    ∃ ξ ∈ aleph1In M.carrier,
      ∀ p ∈ P.P, ∀ e ∈ entries M.carrier true, A p e →
        ∀ G, ∀ _hg : IsGeneric P G, p ∈ G →
          val G (apply T (ZFSet.pair r ξ)) = val G (apply T e)

private theorem liftedGuideCode_zero_ultra_of_eq {M : CTM.{u}} {X B₀ : ZFSet.{u}}
    (RT : ReadTableTower M X) {l : ℕ} {P₀ : ForcingPoset M.carrier}
    (h0 : RT.order 0 = P₀) {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric P₀ G₀)
    (L : BorelGuideLiftSeq (M.extend P₀ hG₀).carrier X l B₀)
    {r : ZFSet.{u}} (hr : r ∈ aleph1In (M.extend P₀ hG₀).carrier) :
    IsBorelUltra (M.extend P₀ hG₀).carrier X (zfNat l) B₀
      (liftedGuideCode (M.extend P₀ hG₀).carrier (M.extend P₀ hG₀).carrier
        X B₀ L.Φ_tab r ∅ l 0) := by
  have hG0_rt : IsGeneric (RT.order 0) G₀ := h0.symm ▸ hG₀
  have aux : ∀ {Q : ForcingPoset M.carrier} (_ : Q = P₀)
      (h1 : IsGeneric Q G₀) (h2 : IsGeneric P₀ G₀)
      (L₂ : BorelGuideLiftSeq (M.extend P₀ h2).carrier X l B₀)
      (hr₂ : r ∈ aleph1In (M.extend P₀ h2).carrier)
      (f : ∀ (G₀' : Set ZFSet.{u}) (hG₀' : IsGeneric Q G₀')
        (L₁ : BorelGuideLiftSeq (M.extend Q hG₀').carrier X l B₀)
        (hr₁ : r ∈ aleph1In (M.extend Q hG₀').carrier),
        IsBorelUltra (M.extend Q hG₀').carrier X (zfNat l) B₀
          (liftedGuideCode (M.extend Q hG₀').carrier (M.extend Q hG₀').carrier
            X B₀ L₁.Φ_tab r (val G₀' (RT.z_name 0)) l 0)),
      IsBorelUltra (M.extend P₀ h2).carrier X (zfNat l) B₀
        (liftedGuideCode (M.extend P₀ h2).carrier (M.extend P₀ h2).carrier
          X B₀ L₂.Φ_tab r ∅ l 0) := by
    intro _ he _ _ L₂ hr₂ f; subst he
    simpa [liftedGuideCode] using f G₀ hG₀ L₂ hr₂
  exact aux h0 hG0_rt hG₀ L hr fun G₀' hG₀' L₁ hr₁ ↦
    liftedGuideCode_zero_isBorelUltra RT hG₀' L₁ hr₁

private theorem liftedGuideCode_ultra_of_eq {M : CTM.{u}} {X B₀ : ZFSet.{u}}
    (RT : ReadTableTower M X) {n l : ℕ} (hn : 0 < n)
    {P₀ Pₙ : ForcingPoset M.carrier} (h0 : RT.order 0 = P₀) (hn_eq : RT.order n = Pₙ)
    {G₀ Gₙ : Set ZFSet.{u}} (hG₀ : IsGeneric P₀ G₀) (hGₙ : IsGeneric Pₙ Gₙ)
    (hproj : projImage (RT.order 0) (RT.forget 0 n) Gₙ = G₀)
    (hpe : HasPosExt (M.extend P₀ hG₀).carrier X)
    (L : BorelGuideLiftSeq (M.extend P₀ hG₀).carrier X l B₀)
    (hB₀ : B₀ ∈ positives (M.extend P₀ hG₀).carrier X (zfNat l))
    (hBₙ : B₀ ∈ positives (M.extend Pₙ hGₙ).carrier X (zfNat l))
    {r : ZFSet.{u}} (hr : r ∈ aleph1In (M.extend P₀ hG₀).carrier) :
    IsBorelUltra (M.extend Pₙ hGₙ).carrier X (zfNat l) B₀
      (liftedGuideCode (M.extend P₀ hG₀).carrier (M.extend Pₙ hGₙ).carrier
        X B₀ L.Φ_tab r (val Gₙ (RT.z_name n)) l n) := by
  have aux : ∀ {Q₀ Qₙ : ForcingPoset M.carrier} (he0 : Q₀ = P₀) (hen : Qₙ = Pₙ)
      (h1 : IsGeneric Q₀ G₀) (h2 : IsGeneric Qₙ Gₙ),
      (projImage Q₀ (RT.forget 0 n) Gₙ = G₀ →
       HasPosExt (M.extend Q₀ h1).carrier X →
       ∀ (L₁ : BorelGuideLiftSeq (M.extend Q₀ h1).carrier X l B₀),
       B₀ ∈ positives (M.extend Q₀ h1).carrier X (zfNat l) →
       B₀ ∈ positives (M.extend Qₙ h2).carrier X (zfNat l) →
       r ∈ aleph1In (M.extend Q₀ h1).carrier →
       IsBorelUltra (M.extend Qₙ h2).carrier X (zfNat l) B₀
         (liftedGuideCode (M.extend Q₀ h1).carrier (M.extend Qₙ h2).carrier
           X B₀ L₁.Φ_tab r (val Gₙ (RT.z_name n)) l n)) →
      (projImage Q₀ (RT.forget 0 n) Gₙ = G₀ →
       HasPosExt (M.extend P₀ hG₀).carrier X →
       ∀ (L₂ : BorelGuideLiftSeq (M.extend P₀ hG₀).carrier X l B₀),
       B₀ ∈ positives (M.extend P₀ hG₀).carrier X (zfNat l) →
       B₀ ∈ positives (M.extend Pₙ hGₙ).carrier X (zfNat l) →
       r ∈ aleph1In (M.extend P₀ hG₀).carrier →
       IsBorelUltra (M.extend Pₙ hGₙ).carrier X (zfNat l) B₀
         (liftedGuideCode (M.extend P₀ hG₀).carrier (M.extend Pₙ hGₙ).carrier
           X B₀ L₂.Φ_tab r (val Gₙ (RT.z_name n)) l n)) := by
    intro _ _ he0 hen _ _ f; subst he0; subst hen; exact f
  exact aux h0 hn_eq (h0.symm ▸ hG₀) (hn_eq.symm ▸ hGₙ)
    (fun hp hpe₁ L₁ hB0₁ hBn₁ hr₁ ↦
      liftedGuideCode_isBorelUltra RT hn (h0.symm ▸ hG₀) (hn_eq.symm ▸ hGₙ)
        hp hpe₁ L₁ hB0₁ hBn₁ hr₁)
    hproj hpe L hB₀ hBₙ hr

private theorem liftedGuideCode_zero_covers_of_eq {M : CTM.{u}} {X B₀ : ZFSet.{u}}
    (RT : ReadTableTower M X) {l : ℕ} {P₀ : ForcingPoset M.carrier}
    (h0 : RT.order 0 = P₀) {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric P₀ G₀)
    (L : BorelGuideLiftSeq (M.extend P₀ hG₀).carrier X l B₀)
    {A : ZFSet.{u}} (hA : A ∈ positives (M.extend P₀ hG₀).carrier X (zfNat l))
    (hAB : A ⊆ B₀) :
    ∃ r ∈ aleph1In (M.extend P₀ hG₀).carrier,
      A ∈ liftedGuideCode (M.extend P₀ hG₀).carrier (M.extend P₀ hG₀).carrier
        X B₀ L.Φ_tab r ∅ l 0 := by
  have aux : ∀ {Q : ForcingPoset M.carrier} (he : Q = P₀)
      (h1 : IsGeneric Q G₀)
      (f : ∀ (L₁ : BorelGuideLiftSeq (M.extend Q h1).carrier X l B₀),
        A ∈ positives (M.extend Q h1).carrier X (zfNat l) →
        ∃ r ∈ aleph1In (M.extend Q h1).carrier,
          A ∈ liftedGuideCode (M.extend Q h1).carrier (M.extend Q h1).carrier
            X B₀ L₁.Φ_tab r ∅ l 0),
      ∃ r ∈ aleph1In (M.extend P₀ hG₀).carrier,
        A ∈ liftedGuideCode (M.extend P₀ hG₀).carrier (M.extend P₀ hG₀).carrier
          X B₀ L.Φ_tab r ∅ l 0 := by
    intro _ he _ f; subst he; exact f L hA
  exact aux h0 (h0.symm ▸ hG₀) fun L₁ hA₁ ↦ by
    simpa [liftedGuideCode] using liftedGuideCode_zero_covers RT (h0.symm ▸ hG₀) L₁ hA₁ hAB

private theorem liftedGuideCode_covers_of_eq {M : CTM.{u}} {X B₀ : ZFSet.{u}}
    (RT : ReadTableTower M X) {n l : ℕ} (hn : 0 < n)
    {P₀ Pₙ : ForcingPoset M.carrier} (h0 : RT.order 0 = P₀) (hn_eq : RT.order n = Pₙ)
    {G₀ Gₙ : Set ZFSet.{u}} (hG₀ : IsGeneric P₀ G₀) (hGₙ : IsGeneric Pₙ Gₙ)
    (hproj : projImage (RT.order 0) (RT.forget 0 n) Gₙ = G₀)
    (L : BorelGuideLiftSeq (M.extend P₀ hG₀).carrier X l B₀)
    (hB₀ : B₀ ∈ positives (M.extend P₀ hG₀).carrier X (zfNat l))
    {A : ZFSet.{u}} (hA : A ∈ positives (M.extend Pₙ hGₙ).carrier X (zfNat l))
    (hAB : A ⊆ B₀) :
    ∃ r ∈ aleph1In (M.extend P₀ hG₀).carrier,
      A ∈ liftedGuideCode (M.extend P₀ hG₀).carrier (M.extend Pₙ hGₙ).carrier
        X B₀ L.Φ_tab r (val Gₙ (RT.z_name n)) l n := by
  have aux : ∀ {Q₀ Qₙ : ForcingPoset M.carrier} (he0 : Q₀ = P₀) (hen : Qₙ = Pₙ)
      (h1 : IsGeneric Q₀ G₀) (h2 : IsGeneric Qₙ Gₙ),
      (projImage Q₀ (RT.forget 0 n) Gₙ = G₀ →
       ∀ (L₁ : BorelGuideLiftSeq (M.extend Q₀ h1).carrier X l B₀),
       B₀ ∈ positives (M.extend Q₀ h1).carrier X (zfNat l) →
       A ∈ positives (M.extend Qₙ h2).carrier X (zfNat l) →
       ∃ r ∈ aleph1In (M.extend Q₀ h1).carrier,
         A ∈ liftedGuideCode (M.extend Q₀ h1).carrier (M.extend Qₙ h2).carrier
           X B₀ L₁.Φ_tab r (val Gₙ (RT.z_name n)) l n) →
      (projImage Q₀ (RT.forget 0 n) Gₙ = G₀ →
       ∀ (L₂ : BorelGuideLiftSeq (M.extend P₀ hG₀).carrier X l B₀),
       B₀ ∈ positives (M.extend P₀ hG₀).carrier X (zfNat l) →
       A ∈ positives (M.extend Pₙ hGₙ).carrier X (zfNat l) →
       ∃ r ∈ aleph1In (M.extend P₀ hG₀).carrier,
         A ∈ liftedGuideCode (M.extend P₀ hG₀).carrier (M.extend Pₙ hGₙ).carrier
           X B₀ L₂.Φ_tab r (val Gₙ (RT.z_name n)) l n) := by
    intro _ _ he0 hen _ _ f; subst he0; subst hen; exact f
  exact aux h0 hn_eq (h0.symm ▸ hG₀) (hn_eq.symm ▸ hGₙ)
    (fun hp L₁ hB0₁ hA₁ ↦
      liftedGuideCode_covers RT hn (h0.symm ▸ hG₀) (hn_eq.symm ▸ hGₙ) hp L₁ hB0₁ hA₁ hAB)
    hproj L hB₀ hA

private theorem liftedGuideCode_mono_zero_of_eq {M : CTM.{u}} {X B₀ : ZFSet.{u}}
    (RT : ReadTableTower M X) {l : ℕ} (hl : 0 < l)
    {P₀ P₁ : ForcingPoset M.carrier} (h0 : RT.order 0 = P₀) (h1 : RT.order 1 = P₁)
    {G₀ G₁ : Set ZFSet.{u}} (hG₀ : IsGeneric P₀ G₀) (hG₁ : IsGeneric P₁ G₁)
    (hproj : projImage (RT.order 0) (RT.forget 0 1) G₁ = G₀)
    (L : BorelGuideLiftSeq (M.extend P₀ hG₀).carrier X l B₀)
    (hB₀ : B₀ ∈ positives (M.extend P₀ hG₀).carrier X (zfNat l))
    {r A : ZFSet.{u}} (hr : r ∈ aleph1In (M.extend P₀ hG₀).carrier)
    (hA₁ : A ∈ positives (M.extend P₁ hG₁).carrier X (zfNat l))
    (hmem : A ∈ liftedGuideCode (M.extend P₀ hG₀).carrier (M.extend P₀ hG₀).carrier
      X B₀ L.Φ_tab r ∅ l 0) :
    A ∈ liftedGuideCode (M.extend P₀ hG₀).carrier (M.extend P₁ hG₁).carrier
      X B₀ L.Φ_tab r (val G₁ (RT.z_name 1)) l 1 := by
  have aux : ∀ {Q₀ Q₁ : ForcingPoset M.carrier} (he0 : Q₀ = P₀) (he1 : Q₁ = P₁)
      (h₀ : IsGeneric Q₀ G₀) (h₁ : IsGeneric Q₁ G₁),
      (projImage Q₀ (RT.forget 0 1) G₁ = G₀ →
       ∀ (L₁ : BorelGuideLiftSeq (M.extend Q₀ h₀).carrier X l B₀),
       B₀ ∈ positives (M.extend Q₀ h₀).carrier X (zfNat l) →
       r ∈ aleph1In (M.extend Q₀ h₀).carrier →
       A ∈ positives (M.extend Q₁ h₁).carrier X (zfNat l) →
       A ∈ liftedGuideCode (M.extend Q₀ h₀).carrier (M.extend Q₀ h₀).carrier
         X B₀ L₁.Φ_tab r ∅ l 0 →
       A ∈ liftedGuideCode (M.extend Q₀ h₀).carrier (M.extend Q₁ h₁).carrier
         X B₀ L₁.Φ_tab r (val G₁ (RT.z_name 1)) l 1) →
      (projImage Q₀ (RT.forget 0 1) G₁ = G₀ →
       ∀ (L₂ : BorelGuideLiftSeq (M.extend P₀ hG₀).carrier X l B₀),
       B₀ ∈ positives (M.extend P₀ hG₀).carrier X (zfNat l) →
       r ∈ aleph1In (M.extend P₀ hG₀).carrier →
       A ∈ positives (M.extend P₁ hG₁).carrier X (zfNat l) →
       A ∈ liftedGuideCode (M.extend P₀ hG₀).carrier (M.extend P₀ hG₀).carrier
         X B₀ L₂.Φ_tab r ∅ l 0 →
       A ∈ liftedGuideCode (M.extend P₀ hG₀).carrier (M.extend P₁ hG₁).carrier
         X B₀ L₂.Φ_tab r (val G₁ (RT.z_name 1)) l 1) := by
    intro _ _ he0 he1 _ _ f; subst he0; subst he1; exact f
  exact aux h0 h1 (h0.symm ▸ hG₀) (h1.symm ▸ hG₁)
    (fun hp L₁ hB0₁ hr₁ hA₁' hm₁ ↦
      liftedGuideCode_mono_zero RT hl (h0.symm ▸ hG₀) (h1.symm ▸ hG₁) hp L₁ hB0₁ hr₁ hA₁' hm₁)
    hproj L hB₀ hr hA₁ hmem

private theorem liftedGuideCode_mono_of_eq {M : CTM.{u}} {X B₀ : ZFSet.{u}}
    (RT : ReadTableTower M X) {n l : ℕ} (hn : 0 < n)
    {P₀ Pₙ Pₛ : ForcingPoset M.carrier}
    (h0 : RT.order 0 = P₀) (hn_eq : RT.order n = Pₙ) (hs_eq : RT.order (n + 1) = Pₛ)
    {G₀ Gₙ Gₛ : Set ZFSet.{u}} (hG₀ : IsGeneric P₀ G₀) (hGₙ : IsGeneric Pₙ Gₙ)
    (hGₛ : IsGeneric Pₛ Gₛ)
    (hproj_n : projImage (RT.order 0) (RT.forget 0 n) Gₙ = G₀)
    (hproj_s : projImage (RT.order 0) (RT.forget 0 (n + 1)) Gₛ = G₀)
    (hstep : projImage (RT.order n) (RT.forget n 1) Gₛ = Gₙ)
    (hpe : HasPosExt (M.extend P₀ hG₀).carrier X)
    (L : BorelGuideLiftSeq (M.extend P₀ hG₀).carrier X l B₀)
    (hB₀ : B₀ ∈ positives (M.extend P₀ hG₀).carrier X (zfNat l))
    {r A : ZFSet.{u}} (hr : r ∈ aleph1In (M.extend P₀ hG₀).carrier)
    (hAₛ : A ∈ positives (M.extend Pₛ hGₛ).carrier X (zfNat l))
    (hmem : A ∈ liftedGuideCode (M.extend P₀ hG₀).carrier (M.extend Pₙ hGₙ).carrier
      X B₀ L.Φ_tab r (val Gₙ (RT.z_name n)) l n) :
    A ∈ liftedGuideCode (M.extend P₀ hG₀).carrier (M.extend Pₛ hGₛ).carrier
      X B₀ L.Φ_tab r (val Gₛ (RT.z_name (n + 1))) l (n + 1) := by
  have aux : ∀ {Q₀ Qₙ Qₛ : ForcingPoset M.carrier}
      (he0 : Q₀ = P₀) (hen : Qₙ = Pₙ) (hes : Qₛ = Pₛ)
      (h₀ : IsGeneric Q₀ G₀) (hₙ : IsGeneric Qₙ Gₙ) (hₛ : IsGeneric Qₛ Gₛ),
      (projImage Q₀ (RT.forget 0 n) Gₙ = G₀ →
       projImage Q₀ (RT.forget 0 (n + 1)) Gₛ = G₀ →
       projImage Qₙ (RT.forget n 1) Gₛ = Gₙ →
       HasPosExt (M.extend Q₀ h₀).carrier X →
       ∀ (L₁ : BorelGuideLiftSeq (M.extend Q₀ h₀).carrier X l B₀),
       B₀ ∈ positives (M.extend Q₀ h₀).carrier X (zfNat l) →
       r ∈ aleph1In (M.extend Q₀ h₀).carrier →
       A ∈ positives (M.extend Qₛ hₛ).carrier X (zfNat l) →
       A ∈ liftedGuideCode (M.extend Q₀ h₀).carrier (M.extend Qₙ hₙ).carrier
         X B₀ L₁.Φ_tab r (val Gₙ (RT.z_name n)) l n →
       A ∈ liftedGuideCode (M.extend Q₀ h₀).carrier (M.extend Qₛ hₛ).carrier
         X B₀ L₁.Φ_tab r (val Gₛ (RT.z_name (n + 1))) l (n + 1)) →
      (projImage Q₀ (RT.forget 0 n) Gₙ = G₀ →
       projImage Q₀ (RT.forget 0 (n + 1)) Gₛ = G₀ →
       projImage Qₙ (RT.forget n 1) Gₛ = Gₙ →
       HasPosExt (M.extend P₀ hG₀).carrier X →
       ∀ (L₂ : BorelGuideLiftSeq (M.extend P₀ hG₀).carrier X l B₀),
       B₀ ∈ positives (M.extend P₀ hG₀).carrier X (zfNat l) →
       r ∈ aleph1In (M.extend P₀ hG₀).carrier →
       A ∈ positives (M.extend Pₛ hGₛ).carrier X (zfNat l) →
       A ∈ liftedGuideCode (M.extend P₀ hG₀).carrier (M.extend Pₙ hGₙ).carrier
         X B₀ L₂.Φ_tab r (val Gₙ (RT.z_name n)) l n →
       A ∈ liftedGuideCode (M.extend P₀ hG₀).carrier (M.extend Pₛ hGₛ).carrier
         X B₀ L₂.Φ_tab r (val Gₛ (RT.z_name (n + 1))) l (n + 1)) := by
    intro _ _ _ he0 hen hes _ _ _ f; subst he0; subst hen; subst hes; exact f
  exact aux h0 hn_eq hs_eq (h0.symm ▸ hG₀) (hn_eq.symm ▸ hGₙ) (hs_eq.symm ▸ hGₛ)
    (fun hpn hps hst hpe₁ L₁ hB0₁ hr₁ hAₛ' hm₁ ↦
      liftedGuideCode_mono RT hn (h0.symm ▸ hG₀) (hn_eq.symm ▸ hGₙ) (hs_eq.symm ▸ hGₛ)
        hpn hps hst hpe₁ L₁ hB0₁ hr₁ hAₛ' hm₁)
    hproj_n hproj_s hstep hpe L hB₀ hr hAₛ hmem

set_option linter.longDeclaration false in
/-- Generalized `build_borel_table_seq` accepting normalized tuple names
`z_norm : ℕ → ZFSet` directly, together with the three `liftedGuideCode`
properties (so callers can supply either a `normPoset` or a `roPoset`
`ReadTableTower` via `RoNormEquiv`). -/
theorem build_borel_table_seq_of_lift {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}
    (S : RemapStageData s c P_tag δ)
    (hXsub_M : c.X ⊆ cantorRealsIn s.middle.carrier)
    (hκ_eq : ∀ n, ∀ G, ∀ hG : IsGeneric (normPoset (S.iters n).poset) G,
      aleph1In (s.middle.extend (normPoset (S.iters n).poset) hG).carrier =
        aleph1In s.middle.carrier)
    (hCH : ∀ G, ∀ hG : IsGeneric (normPoset (S.iters 0).poset) G,
      CHIn (s.middle.extend (normPoset (S.iters 0).poset) hG).carrier)
    (hCH₀ : CHIn s.middle.carrier)
    (hsize : ∀ n, HasInjectionIn s.middle.carrier (normPoset (S.iters n).poset).P
      (aleph1In s.middle.carrier))
    (hsec : ∀ G, ∀ hG : IsGeneric (normPoset (S.iters 0).poset) G,
      Sections (s.middle.extend (normPoset (S.iters 0).poset) hG).carrier c.X)
    (hpe : ∀ G, ∀ hG : IsGeneric (normPoset (S.iters 0).poset) G,
      HasPosExt (s.middle.extend (normPoset (S.iters 0).poset) hG).carrier c.X)
    (htrace : ∀ n, ∀ G, ∀ hG : IsGeneric (normPoset (S.iters n).poset) G,
      TraceCCC (s.middle.extend (normPoset (S.iters n).poset) hG).carrier c.X)
    (hreals : ∀ x ∈ c.X, x ∈ ZFSet.funs ZFSet.omega.{u} ZFSet.omega.{u})
    {l : ℕ} (hl : 0 < l) {B₀ : ZFSet.{u}}
    (cone₀ : BorelConeName (normPoset (S.iters 0).poset) c.X (zfNat l) B₀)
    (hB_pos : ∀ n, ∀ G, ∀ hG : IsGeneric (normPoset (S.iters n).poset) G,
      val G ((normConjEmbed (S.emb 0 n)).mapName B₀) ∈
        positives (s.middle.extend (normPoset (S.iters n).poset) hG).carrier c.X (zfNat l))
    (z_norm : ℕ → ZFSet.{u})
    (hzN : ∀ m : ℕ, Name (normPoset (S.iters (m + 1)).poset) (z_norm (m + 1)))
    (hz_mem : ∀ m : ℕ, ∀ G_n, ∀ hG_n : IsGeneric (normPoset (S.iters (m + 1)).poset) G_n,
      val G_n (z_norm (m + 1)) ∈
        tuples (s.middle.extend (normPoset (S.iters (m + 1)).poset) hG_n).carrier
          (cantorRealsIn (s.middle.extend (normPoset (S.iters (m + 1)).poset) hG_n).carrier)
          (zfNat (m + 1)))
    (hUltra : ∀ n, ∀ G_n, ∀ hG_n : IsGeneric (normPoset (S.iters n).poset) G_n,
      ∀ G₀, ∀ hG₀ : IsGeneric (normPoset (S.iters 0).poset) G₀,
        (∀ p, p ∈ G₀ ↔ p ∈ (normPoset (S.iters 0).poset).P ∧
          apply (normConjEmbed (S.emb 0 n)).fn p ∈ G_n) →
        ∀ (L : BorelGuideLiftSeq (s.middle.extend (normPoset (S.iters 0).poset) hG₀).carrier
          c.X l (val G₀ B₀)),
        ∀ r ∈ aleph1In (s.middle.extend (normPoset (S.iters 0).poset) hG₀).carrier,
          IsBorelUltra (s.middle.extend (normPoset (S.iters n).poset) hG_n).carrier
            c.X (zfNat l) (val G₀ B₀)
            (liftedGuideCode (s.middle.extend (normPoset (S.iters 0).poset) hG₀).carrier
              (s.middle.extend (normPoset (S.iters n).poset) hG_n).carrier
              c.X (val G₀ B₀) L.Φ_tab r
              (if n = 0 then ∅ else val G_n (z_norm n)) l n))
    (hCovers : ∀ n, ∀ G_n, ∀ hG_n : IsGeneric (normPoset (S.iters n).poset) G_n,
      ∀ G₀, ∀ hG₀ : IsGeneric (normPoset (S.iters 0).poset) G₀,
        (∀ p, p ∈ G₀ ↔ p ∈ (normPoset (S.iters 0).poset).P ∧
          apply (normConjEmbed (S.emb 0 n)).fn p ∈ G_n) →
        ∀ (L : BorelGuideLiftSeq (s.middle.extend (normPoset (S.iters 0).poset) hG₀).carrier
          c.X l (val G₀ B₀)),
        ∀ A ∈ positives (s.middle.extend (normPoset (S.iters n).poset) hG_n).carrier c.X (zfNat l),
        A ⊆ val G₀ B₀ →
        ∃ r ∈ aleph1In (s.middle.extend (normPoset (S.iters 0).poset) hG₀).carrier,
          A ∈ liftedGuideCode (s.middle.extend (normPoset (S.iters 0).poset) hG₀).carrier
            (s.middle.extend (normPoset (S.iters n).poset) hG_n).carrier
            c.X (val G₀ B₀) L.Φ_tab r
            (if n = 0 then ∅ else val G_n (z_norm n)) l n)
    (hMono : ∀ n, ∀ G, ∀ hG : IsGeneric (normPoset (S.iters (n + 1)).poset) G,
      ∀ G_n, ∀ hG_n : IsGeneric (normPoset (S.iters n).poset) G_n,
      ∀ G₀, ∀ hG₀ : IsGeneric (normPoset (S.iters 0).poset) G₀,
        G_n = (normConjEmbed (S.emb n 1)).preimage G →
        (∀ p, p ∈ G₀ ↔ p ∈ (normPoset (S.iters 0).poset).P ∧
          apply (normConjEmbed (S.emb 0 (n + 1))).fn p ∈ G) →
        ∀ (L : BorelGuideLiftSeq (s.middle.extend (normPoset (S.iters 0).poset) hG₀).carrier
          c.X l (val G₀ B₀)),
        ∀ r ∈ aleph1In (s.middle.extend (normPoset (S.iters 0).poset) hG₀).carrier,
        ∀ A ∈ positives (s.middle.extend (normPoset (S.iters (n + 1)).poset) hG).carrier
          c.X (zfNat l),
        A ∈ liftedGuideCode (s.middle.extend (normPoset (S.iters 0).poset) hG₀).carrier
          (s.middle.extend (normPoset (S.iters n).poset) hG_n).carrier
          c.X (val G₀ B₀) L.Φ_tab r
          (if n = 0 then ∅ else val G_n (z_norm n)) l n →
        A ∈ liftedGuideCode (s.middle.extend (normPoset (S.iters 0).poset) hG₀).carrier
          (s.middle.extend (normPoset (S.iters (n + 1)).poset) hG).carrier
          c.X (val G₀ B₀) L.Φ_tab r (val G (z_norm (n + 1))) l (n + 1)) :
    ∃ (B T : ℕ → ZFSet.{u})
      (_ : ∀ n, BorelTable (normPoset (S.iters n).poset) c.X (zfNat l) (B n) (T n)),
      (∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
        val (normFilter (S.iters (n + (k + 1))).poset G) (B (n + (k + 1))) =
        val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (B n)) ∧
      (∀ n, ∀ r ∈ aleph1In s.middle.carrier,
        ∀ G, IsGeneric (normPoset (S.iters n).poset) G →
          val G (apply (T n) (ZFSet.pair r P_tag.baseTag)) = val G (B n)) ∧
      (∀ n, ∀ r ∈ aleph1In s.middle.carrier, ∀ ξ ∈ aleph1In s.middle.carrier,
        ¬ P_tag.InSliceUpTo (n + 1) ξ →
        ∀ G, IsGeneric (normPoset (S.iters n).poset) G →
          val G (apply (T n) (ZFSet.pair r ξ)) = val G (B n)) ∧
      (∀ n, ∀ r ∈ aleph1In s.middle.carrier, ∀ ξ ∈ aleph1In s.middle.carrier,
        P_tag.InSliceUpTo (n + 1) ξ →
        ∀ G, IsGeneric (normPoset (S.iters (n + 1)).poset) G →
          val G (apply (T (n + 1)) (ZFSet.pair r ξ)) =
            val ((normConjEmbed (S.emb n 1)).preimage G) (apply (T n) (ZFSet.pair r ξ))) ∧
      (∀ n, ∀ r ∈ aleph1In s.middle.carrier,
        ∀ A : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 s.middle.carrier A →
        (∀ p ∈ (normPoset (S.iters n).poset).P, ∀ e ∈ entries s.middle.carrier true, A p e →
          ∃ ξ ∈ aleph1In s.middle.carrier, e = ZFSet.pair r ξ) →
        (∀ p ∈ (normPoset (S.iters n).poset).P, ∀ q ∈ (normPoset (S.iters n).poset).P,
          (normPoset (S.iters n).poset).Compat p q →
          ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
            A p e → A q e' → e = e') →
        ∃ ξ ∈ aleph1In s.middle.carrier,
          ∀ p ∈ (normPoset (S.iters n).poset).P, ∀ e ∈ entries s.middle.carrier true, A p e →
            ∀ G, ∀ _hg : IsGeneric (normPoset (S.iters n).poset) G, p ∈ G →
              val G (apply (T n) (ZFSet.pair r ξ)) = val G (apply (T n) e)) ∧
      (∀ n, B n = (normConjEmbed (S.emb 0 n)).mapName B₀) := by
  have _ := hpe
  let M := s.middle
  let P (n : ℕ) := normPoset (S.iters n).poset
  let embN (n k : ℕ) : CompleteEmbedding (P n) (P (n + k)) := normConjEmbed (S.emb n k)
  let B (n : ℕ) : ZFSet.{u} := (embN 0 n).mapName B₀
  have hB0_eq : B 0 = B₀ := by
    have hmap_id : ∀ {τ : ZFSet.{u}}, IsName (P 0).P τ → (embN 0 0).mapName τ = τ := by
      intro τ hτ
      induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
      | ind α ih =>
        ext z; rw [(embN 0 0).mem_mapName]
        constructor
        · rintro ⟨σ, q, hσq, hqP, rfl⟩
          obtain ⟨_, _, hpair, -, hσn⟩ := isName_iff.mp hτ (ZFSet.pair σ q) hσq
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
          have hσlt : σ.rank < τ.rank :=
            (ZFSet.rank_lt_of_mem (ZFSet.mem_insert_iff.mpr (.inl rfl))).trans
              ((ZFSet.rank_lt_of_mem (ZFSet.mem_insert_iff.mpr (.inl rfl))).trans
                (ZFSet.rank_lt_of_mem hσq))
          obtain ⟨q₀, hq₀, rfl⟩ := mem_normDom.mp hqP
          have he : apply (embN 0 0).fn (normElem (S.iters 0).poset.one q₀) =
              normElem (S.iters 0).poset.one q₀ := by
            rw [apply_normConjEmbed (S.emb 0 0) hq₀, S.apply_emb_zero 0 hq₀]
          rw [ih σ.rank (hr ▸ hσlt) hσn rfl, he]; exact hσq
        · intro hz
          obtain ⟨σ, q, rfl, hqP, hσn⟩ := isName_iff.mp hτ z hz
          have hσlt : σ.rank < τ.rank :=
            (ZFSet.rank_lt_of_mem (ZFSet.mem_insert_iff.mpr (.inl rfl))).trans
              ((ZFSet.rank_lt_of_mem (ZFSet.mem_insert_iff.mpr (.inl rfl))).trans
                (ZFSet.rank_lt_of_mem hz))
          obtain ⟨q₀, hq₀, rfl⟩ := mem_normDom.mp hqP
          have he : apply (embN 0 0).fn (normElem (S.iters 0).poset.one q₀) =
              normElem (S.iters 0).poset.one q₀ := by
            rw [apply_normConjEmbed (S.emb 0 0) hq₀, S.apply_emb_zero 0 hq₀]
          exact ⟨σ, _, hz, hqP, by rw [ih σ.rank (hr ▸ hσlt) hσn rfl, he]⟩
    exact hmap_id cone₀.bName.isName
  have hemb_comm : ∀ n k, ∀ p ∈ (P 0).P,
      apply (embN 0 (n + k)).fn p = apply (embN n k).fn (apply (embN 0 n).fn p) := by
    intro n k p hp
    obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hp
    have hone_eq : ∀ a b, a = b → (S.iters a).poset.one = (S.iters b).poset.one := by
      rintro a _ rfl; rfl
    have h0n : apply (S.emb 0 n).fn q ∈ (S.iters n).poset.P :=
      by simpa [Nat.zero_add] using (S.emb 0 n).apply_mem_P hq
    have h1 := apply_normConjEmbed (S.emb 0 (n + k)) hq
    have h2 := apply_normConjEmbed (S.emb 0 n) hq
    have h3 := apply_normConjEmbed (S.emb n k) h0n
    have hmid : normElem (S.iters (0 + n)).poset.one (apply (S.emb 0 n).fn q) =
        normElem (S.iters n).poset.one (apply (S.emb 0 n).fn q) := by
      rw [hone_eq (0 + n) n (Nat.zero_add n)]
    change apply (normConjEmbed (S.emb 0 (n + k))).fn _ =
      apply (normConjEmbed (S.emb n k)).fn (apply (normConjEmbed (S.emb 0 n)).fn _)
    have hfn_eq : ∀ a b, a = b → ∀ x, apply (S.emb a k).fn x = apply (S.emb b k).fn x := by
      rintro a _ rfl _; rfl
    rw [h1, h2, hmid, h3, hone_eq (0 + (n + k)) (n + k) (Nat.zero_add (n + k))]
    exact congrArg (normElem _) ((S.emb_comm 0 n k hq).trans (hfn_eq (0 + n) n (Nat.zero_add n) _))
  have hmap_comp : ∀ n k {τ : ZFSet.{u}}, IsName (P 0).P τ →
      (embN n k).mapName ((embN 0 n).mapName τ) = (embN 0 (n + k)).mapName τ := by
    intro n k τ hτ
    induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
    | ind α ih =>
      ext z; rw [(embN n k).mem_mapName, (embN 0 (n + k)).mem_mapName]
      constructor
      · rintro ⟨τ', r, hτ'r, hrP, rfl⟩
        obtain ⟨σ, q, hσq, hqP, hpair⟩ := (embN 0 n).mem_mapName.mp hτ'r
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
        obtain ⟨_, _, hp', -, hσn⟩ := isName_iff.mp hτ (ZFSet.pair σ q) hσq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        have hσlt : σ.rank < τ.rank :=
          (ZFSet.rank_lt_of_mem (ZFSet.mem_insert_iff.mpr (.inl rfl))).trans
            ((ZFSet.rank_lt_of_mem (ZFSet.mem_insert_iff.mpr (.inl rfl))).trans
              (ZFSet.rank_lt_of_mem hσq))
        refine ⟨σ, q, hσq, hqP, ?_⟩
        rw [ih σ.rank (hr ▸ hσlt) hσn rfl, hemb_comm n k q hqP]
      · rintro ⟨σ, q, hσq, hqP, rfl⟩
        obtain ⟨_, _, hp', -, hσn⟩ := isName_iff.mp hτ (ZFSet.pair σ q) hσq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        have hσlt : σ.rank < τ.rank :=
          (ZFSet.rank_lt_of_mem (ZFSet.mem_insert_iff.mpr (.inl rfl))).trans
            ((ZFSet.rank_lt_of_mem (ZFSet.mem_insert_iff.mpr (.inl rfl))).trans
              (ZFSet.rank_lt_of_mem hσq))
        have h0n : apply (embN 0 n).fn q ∈ (P n).P :=
          by simpa [Nat.zero_add] using (embN 0 n).apply_mem_P hqP
        refine ⟨(embN 0 n).mapName σ, apply (embN 0 n).fn q,
          (embN 0 n).mem_mapName.mpr ⟨σ, q, hσq, hqP, rfl⟩, h0n, ?_⟩
        rw [ih σ.rank (hr ▸ hσlt) hσn rfl, hemb_comm n k q hqP]
  have hB_map : ∀ n k, B (n + k) = (embN n k).mapName (B n) :=
    fun n k ↦ (hmap_comp n k cone₀.bName.isName).symm
  have hB_eq : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      val (normFilter (S.iters (n + (k + 1))).poset G) (B (n + (k + 1))) =
      val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (B n) := by
    intro n k G hG
    rw [hB_map n (k + 1)]
    have hname : IsName (P n).P (B n) :=
      by simpa [Nat.zero_add] using (embN 0 n).isName_mapName cone₀.bName.isName
    rw [(embN n (k + 1)).val_mapName (G := normFilter _ G) hname,
      preimage_normConjEmbed (S.emb n (k + 1)) hG]
  have hcccN : ∀ n, HasCCC M.carrier (P n) := fun n ↦ normPoset_ccc (S.cccs n)
  have hcone : ∀ n, BorelConeName (P n) c.X (zfNat l) (B n) := fun n ↦
    { top := rfl
      hx := cone₀.hx
      hl := cone₀.hl
      bName := ⟨(embN 0 n).mapName_mem cone₀.bName.mem,
        by simpa [Nat.zero_add] using (embN 0 n).isName_mapName cone₀.bName.isName⟩
      ccc := hcccN n
      traceCCC := htrace n
      pos := hB_pos n }
  have hXsub_of : c.X ⊆ omegaFunsIn M.carrier := fun x hx ↦ by
    obtain ⟨hm, hf⟩ := (mem_cantorRealsIn.mp (hXsub_M hx))
    refine mem_omegaFunsIn.mpr ⟨hm, ⟨fun z hz ↦ ?_, hf.2⟩⟩
    obtain ⟨a, ha, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    refine ZFSet.pair_mem_prod.mpr ⟨ha, ?_⟩
    simp only [zfNat, ZFSet.mem_insert_iff] at hy
    rcases hy with rfl | rfl | h
    · exact zfNat_mem_omega 1
    · exact zfNat_mem_omega 0
    · exact (ZFSet.notMem_empty y h).elim
  obtain ⟨Φ_name, hΦm, hΦn, hΦ_spec⟩ := exists_guideLiftSeq_name (l := l) cone₀.hx hXsub_of
    cone₀.bName.mem cone₀.bName.isName (hκ_eq 0) (fun G hG ↦ by
      have h0 : val G (B 0) ∈ positives (s.middle.extend (P 0) hG).carrier c.X (zfNat l) :=
        hB_pos 0 G hG
      rwa [hB0_eq] at h0)
    hCH hsec hpe
  have hΦN : Name (P 0) Φ_name := ⟨hΦm, hΦn⟩
  have hlv : zfNat.{u} l ∈ M.carrier := TransitiveModel.trans omega_mem cone₀.hl
  have hl0 : (∅ : ZFSet.{u}) ∈ zfNat.{u} l := zfNat_mem_iff.mpr hl
  have hD : tuples M.carrier c.X (zfNat l) ∈ M.carrier := tuples_mem _ cone₀.hx _ hlv
  have hnorm_of : ∀ n, ∀ G_n, ∀ hG_n : IsGeneric (P n) G_n,
      ∃ G₀_raw, ∃ hG₀_raw : IsGeneric (S.iters n).poset G₀_raw,
        normFilter (S.iters n).poset G₀_raw = G_n := fun n G_n hG_n ↦ by
    refine ⟨(normEmbed (S.iters n).poset).preimage G_n,
      (normEmbed (S.iters n).poset).preimage_isGeneric hG_n, ?_⟩
    ext p; constructor
    · rintro ⟨q, ⟨hqP, hqG⟩, rfl⟩
      have h1 := apply_eq_of_mem (isFunction_of_isFunc (normEmbed (S.iters n).poset).isFunc)
        (Filling.pair_mem_pairSep.mpr ⟨hqP, mem_normDom.mpr ⟨q, hqP, rfl⟩, rfl⟩)
      rwa [h1] at hqG
    · intro hp
      obtain ⟨q, hqP, rfl⟩ := mem_normDom.mp (hG_n.subset hp)
      have h1 := apply_eq_of_mem (isFunction_of_isFunc (normEmbed (S.iters n).poset).isFunc)
        (Filling.pair_mem_pairSep.mpr ⟨hqP, mem_normDom.mpr ⟨q, hqP, rfl⟩, rfl⟩)
      exact ⟨q, ⟨hqP, by rwa [h1]⟩, rfl⟩
  let e0n (n : ℕ) : CompleteEmbedding (P 0) (P n) :=
    { fn := (embN 0 n).fn
      fn_mem := (embN 0 n).fn_mem
      isFunc := by
        have h := (embN 0 n).isFunc; simpa only [Nat.zero_add] using h
      map_one := (embN 0 n).map_one
      mono := fun x hx y hy hle ↦ by
        have h := (embN 0 n).mono x hx y hy hle; simpa only [Nat.zero_add] using h
      incompat := fun x hx y hy hnc ↦ by
        have h := (embN 0 n).incompat x hx y hy hnc; simpa only [Nat.zero_add] using h
      reduction := fun y hy ↦ by
        have h := (embN 0 n).reduction y (by simpa only [Nat.zero_add] using hy)
        simpa only [Nat.zero_add] using h }
  have he0n_map : ∀ n τ, (e0n n).mapName τ = (embN 0 n).mapName τ := by
    intro n τ
    induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
    | ind α ih =>
      ext z; rw [(e0n n).mem_mapName, (embN 0 n).mem_mapName]
      exact exists_congr fun σ ↦ exists_congr fun q ↦
        and_congr_right fun hσq ↦ and_congr_right fun _ ↦ by
          have hσlt : σ.rank < τ.rank :=
            (ZFSet.rank_lt_of_mem (ZFSet.mem_insert_iff.mpr (.inl rfl))).trans
              ((ZFSet.rank_lt_of_mem (ZFSet.mem_insert_iff.mpr (.inl rfl))).trans
                (ZFSet.rank_lt_of_mem hσq))
          rw [ih σ.rank (hr ▸ hσlt) σ rfl]
  have hg_exists : ∀ n, ∃ g ∈ M.carrier, IsFunction g ∧
      (∀ r ∈ aleph1In M.carrier, r ∈ dom g) ∧
      (∀ r ∈ aleph1In M.carrier, Name (P n) (apply g r)) ∧
      (∀ G_n, ∀ hG_n : IsGeneric (P n) G_n, ∀ r ∈ aleph1In M.carrier,
        val G_n (apply g r) =
          liftedGuideCode
            (M.extend (P 0) ((e0n n).preimage_isGeneric hG_n)).carrier
            (M.extend (P n) hG_n).carrier
            c.X (val ((e0n n).preimage G_n) B₀) (val ((e0n n).preimage G_n) Φ_name)
            r (if n = 0 then ∅ else val G_n (z_norm n)) l n) := by
    intro n
    cases n with
    | zero =>
      obtain ⟨g₀, hgm, hgf, hgdom, hgN, hgval⟩ := exists_liftedGuideCode_name_zero cone₀ hΦN
      refine ⟨g₀, hgm, hgf, hgdom, hgN, fun G₀ hG₀ r hr ↦ ?_⟩
      have hpre : (e0n 0).preimage G₀ = G₀ := by
        ext p; simp only [e0n, CompleteEmbedding.preimage, Set.mem_ofPred_eq]
        exact ⟨fun ⟨hp, hm⟩ ↦ by
            obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hp
            rwa [apply_normConjEmbed (S.emb 0 0) hq, S.apply_emb_zero 0 hq] at hm,
          fun hp ↦ ⟨hG₀.subset hp, by
            obtain ⟨q, hq, rfl⟩ := mem_normDom.mp (hG₀.subset hp)
            rwa [apply_normConjEmbed (S.emb 0 0) hq, S.apply_emb_zero 0 hq]⟩⟩
      simpa [hpre, hB0_eq] using hgval G₀ hG₀ r hr
    | succ m =>
      have hB_e : (e0n (m + 1)).mapName B₀ = B (m + 1) := he0n_map (m + 1) B₀
      obtain ⟨g, hgm, hgf, hgdom, hgN, hgval⟩ :=
        exists_liftedGuideCode_name_pos (e0n (m + 1)) (Nat.succ_pos m) cone₀
          (hB_e.symm ▸ hcone (m + 1)) hΦN (hzN m) hXsub_M (hz_mem m)
      refine ⟨g, hgm, hgf, hgdom, hgN, fun G_n hG_n r hr ↦ ?_⟩
      simpa only [Nat.succ_ne_zero, ↓reduceIte] using hgval G_n hG_n r hr
  let g (n : ℕ) : ZFSet.{u} := (hg_exists n).choose
  have hgm (n : ℕ) : g n ∈ M.carrier := (hg_exists n).choose_spec.1
  have hgf (n : ℕ) : IsFunction (g n) := (hg_exists n).choose_spec.2.1
  have hgdom (n : ℕ) := (hg_exists n).choose_spec.2.2.1
  have hgN (n : ℕ) := (hg_exists n).choose_spec.2.2.2.1
  have hgval (n : ℕ) := (hg_exists n).choose_spec.2.2.2.2
  have hgUltra : ∀ n, ∀ G_n, ∀ hG_n : IsGeneric (P n) G_n, ∀ r ∈ aleph1In M.carrier,
      IsBorelUltra (M.extend (P n) hG_n).carrier c.X (zfNat l) (val G_n (B n))
        (val G_n (apply (g n) r)) := by
    intro n G_n hG_n r hr
    rw [hgval n G_n hG_n r hr]
    let G₀ := (e0n n).preimage G_n
    have hG₀ : IsGeneric (P 0) G₀ := (e0n n).preimage_isGeneric hG_n
    obtain ⟨L, hLΦ⟩ := hΦ_spec G₀ hG₀
    have hB_eq_n : val G_n (B n) = val G₀ B₀ := by
      change val G_n ((embN 0 n).mapName B₀) = _
      rw [← he0n_map n B₀]; exact (e0n n).val_mapName cone₀.bName.isName
    have hr0 : r ∈ aleph1In (M.extend (P 0) hG₀).carrier := by rwa [hκ_eq 0 G₀ hG₀]
    rw [hB_eq_n, ← hLΦ]
    exact hUltra n G_n hG_n G₀ hG₀ (fun _ ↦ Iff.rfl) L r hr0
  have hgFil : ∀ n, ∀ G_n, ∀ hG_n : IsGeneric (P n) G_n, ∀ r ∈ aleph1In M.carrier,
      BorelFilter (M.extend (P n) hG_n).carrier c.X (zfNat l) (val G_n (B n))
        (val G_n (apply (g n) r)) :=
    fun n G_n hG_n r hr ↦ (hgUltra n G_n hG_n r hr).toBorelFilter
  have hgCover : ∀ n, ∀ G_n, ∀ hG_n : IsGeneric (P n) G_n,
      ∀ A ∈ ((hcone n).poset hG_n).P,
      ∃ r ∈ aleph1In M.carrier, A ∈ val G_n (apply (g n) r) := by
    intro n G_n hG_n A hA
    obtain ⟨hAp, hAB⟩ := mem_restrictBelow.mp hA
    let G₀ := (e0n n).preimage G_n
    have hG₀ : IsGeneric (P 0) G₀ := (e0n n).preimage_isGeneric hG_n
    obtain ⟨L, hLΦ⟩ := hΦ_spec G₀ hG₀
    have hB_eq_n : val G_n (B n) = val G₀ B₀ := by
      change val G_n ((embN 0 n).mapName B₀) = _
      rw [← he0n_map n B₀]; exact (e0n n).val_mapName cone₀.bName.isName
    rw [hB_eq_n] at hAB
    obtain ⟨r, hr0, hAm⟩ := hCovers n G_n hG_n G₀ hG₀ (fun _ ↦ Iff.rfl) L A hAp hAB
    have hr : r ∈ aleph1In M.carrier := by rwa [hκ_eq 0 G₀ hG₀] at hr0
    exact ⟨r, hr, by rw [hgval n G_n hG_n r hr, ← hLΦ]; exact hAm⟩
  have hbase_tbl : ∀ n, ∃ T_base, BorelTable (P n) c.X (zfNat l) (B n) T_base ∧
      (∀ G, ∀ _hg : IsGeneric (P n) G, ∀ r ∈ aleph1In M.carrier, ∀ A,
        (∃ η ∈ aleph1In M.carrier, val G (apply T_base (ZFSet.pair r η)) = A) ↔
          A ∈ val G (apply (g n) r)) ∧
      (∀ r ∈ aleph1In M.carrier, ∀ a ∈ niceCodeNames M.carrier (P n).P (P n).le (zfNat l),
        ∃ η ∈ aleph1In M.carrier, ∀ G, ∀ hg : IsGeneric (P n) G,
          ∀ A ∈ val G (apply (g n) r),
            HasEval (M.extend _ hg).carrier c.X (zfNat l) (val G a) A →
              val G (apply T_base (ZFSet.pair r η)) = A) :=
    fun n ↦ exists_borel_table_of_guides_code (hcone n) hCH₀ (hsize n) hl0 hreals
      (hgm n) (hgf n) (hgdom n) (hgN n) (hgFil n) (hgCover n)
  let base0 : SplicedSeqLevel P_tag (P 0) c.X l (B 0) (g 0) 0 := by
    have hbt := hbase_tbl 0
    let T_base := hbt.choose
    have hTb := hbt.choose_spec.1
    have hTb_guide := hbt.choose_spec.2.1
    have hTb_code := hbt.choose_spec.2.2
    have hb₀_ex := normalize_to_checkPool (hcone 0).top hD (hcone 0).bName (fun G hg ↦ by
      have hsub := subset_genericExtension (P 0) hg.one_mem
      change val G (B 0) ⊆ tuples M.carrier c.X (zfNat l)
      rw [← tuples_eq_ground cone₀.hx cone₀.hl hg]
      exact borel_sub (hsub cone₀.hx) (hsub hlv) (mem_positives.mp ((hcone 0).pos G hg)).1)
    let b₀ := hb₀_ex.choose
    have hb₀ : b₀ ∈ checkPool M (P 0) (tuples M.carrier c.X (zfNat l)) := hb₀_ex.choose_spec.1
    have hb₀_val : ∀ G, IsGeneric (P 0) G → val G b₀ = val G (B 0) := hb₀_ex.choose_spec.2
    have hdisj : ∀ η ∈ aleph1In M.carrier, ¬ (False : Prop) := fun _ _ h ↦ h
    have hsp := splice_borel_core P_tag (hcone 0) hl0 hreals hb₀ hb₀_val (hgFil 0)
      hTb hTb_guide hTb_code 1 (fun _ ↦ False) (by zfdef) (fun _ ↦ b₀)
      (fun _ _ ↦ hb₀) (by
        have _ : b₀ ∈ M.carrier := TransitiveModel.trans (checkPool_mem hD) hb₀; zfdef)
      (fun _ _ _ _ _ _ h ↦ h.elim) hdisj
    let T := hsp.choose
    have hTbl := hsp.choose_spec.1
    have hTf := hsp.choose_spec.2.1
    have hT_sl := hsp.choose_spec.2.2.2.1
    have hT_top := hsp.choose_spec.2.2.2.2
    have hT_in_g : ∀ G, ∀ _hg : IsGeneric (P 0) G, ∀ r ∈ aleph1In M.carrier,
        ∀ ξ ∈ aleph1In M.carrier, val G (apply T (ZFSet.pair r ξ)) ∈ val G (apply (g 0) r) := by
      intro G hg r hr ξ hξ
      by_cases h2 : ∃ η ∈ aleph1In M.carrier, ξ = P_tag.sliceTag 1 η
      · obtain ⟨η, hη, rfl⟩ := h2
        rw [hT_sl r hr η hη]
        exact (hTb_guide G hg r hr _).mp ⟨η, hη, rfl⟩
      · rw [hT_top r hr ξ hξ id h2, hb₀_val G hg]
        exact (hgFil 0 G hg r hr).top_mem
    exact
      { cone := hcone 0
        T := T
        tbl := hTbl
        Tf := hTf
        T_in_g := hT_in_g
        T_base := fun r hr G hg ↦ by
          have hns : ¬ ∃ η ∈ aleph1In M.carrier, P_tag.baseTag = P_tag.sliceTag 1 η :=
            fun ⟨η, hη, he⟩ ↦ by
              have := (P_tag.sliceTag_inj
                (isOrdinal_aleph1In.isTransitive _ omega_mem_aleph1In (zfNat_mem_omega 0))
                hη he).1
              omega
          rw [hT_top r hr P_tag.baseTag P_tag.baseTag_mem id hns, hb₀_val G hg]
        T_out := fun r hr ξ hξ hnot G hg ↦ by
          have hns : ¬ ∃ η ∈ aleph1In M.carrier, ξ = P_tag.sliceTag 1 η :=
            fun ⟨η, hη, he⟩ ↦ hnot ⟨1, le_rfl, η, hη, he⟩
          rw [hT_top r hr ξ hξ id hns, hb₀_val G hg]
        T_step := fun _ _ _ _ ↦ trivial
        T_mix := fun r hr A hA hnum huniq ↦ by
          obtain ⟨ξ, hξ, -, hm⟩ := table_mix_in_slice_pub P_tag 1 (hcone 0) hl0 hreals hTbl
            (hgFil 0) hT_in_g hTb_code hT_sl hr hA hnum huniq
          exact ⟨ξ, hξ, hm⟩ }
  let hstep_data : ∀ (n : ℕ) (prev : SplicedSeqLevel P_tag (P n) c.X l (B n) (g n) n),
      { next : SplicedSeqLevel P_tag (P (n + 1)) c.X l (B (n + 1)) (g (n + 1)) (n + 1) //
        ∀ r ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier,
          P_tag.InSliceUpTo (n + 1) ξ →
          apply next.T (ZFSet.pair r ξ) = (embN n 1).mapName (apply prev.T (ZFSet.pair r ξ)) } :=
    fun n prev ↦ by
      let i := embN n 1
      have hbt := hbase_tbl (n + 1)
      let T_base := hbt.choose
      have hTb := hbt.choose_spec.1
      have hTb_guide := hbt.choose_spec.2.1
      have hTb_code := hbt.choose_spec.2.2
      have hb₀_ex := normalize_to_checkPool (hcone (n + 1)).top hD (hcone (n + 1)).bName
        (fun G hg ↦ by
          have hsub := subset_genericExtension (P (n + 1)) hg.one_mem
          change val G (B (n + 1)) ⊆ tuples M.carrier c.X (zfNat l)
          rw [← tuples_eq_ground cone₀.hx cone₀.hl hg]
          exact borel_sub (hsub cone₀.hx) (hsub hlv)
            (mem_positives.mp ((hcone (n + 1)).pos G hg)).1)
      let b₀ := hb₀_ex.choose
      have hb₀ : b₀ ∈ checkPool M (P (n + 1)) (tuples M.carrier c.X (zfNat l)) :=
        hb₀_ex.choose_spec.1
      have hb₀_val : ∀ G, IsGeneric (P (n + 1)) G → val G b₀ = val G (B (n + 1)) :=
        hb₀_ex.choose_spec.2
      let oldMap : ZFSet.{u} → ZFSet.{u} := fun e ↦
        have := Classical.propDecidable (e ∈ entries M.carrier true)
        if e ∈ entries M.carrier true then i.mapName (apply prev.T e) else ∅
      have hOld_def : Definable1 M.carrier (fun ξ ↦ P_tag.InSliceUpTo (n + 1) ξ) :=
        P_tag.def_inSliceUpTo (n + 1)
      have hOld_mem : ∀ e ∈ entries M.carrier true,
          oldMap e ∈ checkPool M (P (n + 1)) (tuples M.carrier c.X (zfNat l)) :=
        fun e he ↦ by
          simp only [oldMap, he, ↓reduceIte]
          exact mapName_mem_checkPool i rfl rfl hD (apply_mem_codomain prev.Tf he)
      have hOld_def2 : Definable2 M.carrier fun y e ↦ y = oldMap e := by
        have hdm := def_mapName_on_checkPool i rfl rfl hD
        have _ := checkPool_mem (M := M) (P := P n) hD
        have _ := entries_mem (V := M.carrier) true
        have _ := empty_mem M.carrier
        have _ := prev.tbl.mem
        have h : Definable2 M.carrier fun y e ↦
            (e ∈ entries M.carrier true ∧
              ∃ c' ∈ checkPool M (P n) (tuples M.carrier c.X (zfNat l)),
                c' = apply prev.T e ∧
                (c' ∈ checkPool M (P n) (tuples M.carrier c.X (zfNat l)) ∧ y = i.mapName c')) ∨
            (e ∉ entries M.carrier true ∧ y = ∅) := by
          zfdef [hdm, def_app, app_mem]
        exact h.of_iff fun ρ _ ↦ by
          by_cases he : ρ 1 ∈ entries M.carrier true
          · simp only [oldMap, he, ↓reduceIte, true_and, not_true_eq_false, false_and, or_false]
            exact ⟨fun ⟨_, _, hc, _, hy⟩ ↦ by subst hc; exact hy,
              fun hy ↦ ⟨apply prev.T (ρ 1), apply_mem_codomain prev.Tf he, rfl,
                apply_mem_codomain prev.Tf he, hy⟩⟩
          · simp only [oldMap, he, ↓reduceIte, false_and, not_false_eq_true, true_and, false_or]
      have hOld_in_g : ∀ G, ∀ _hg : IsGeneric (P (n + 1)) G, ∀ r ∈ aleph1In M.carrier,
          ∀ ξ ∈ aleph1In M.carrier, P_tag.InSliceUpTo (n + 1) ξ →
            val G (oldMap (ZFSet.pair r ξ)) ∈ val G (apply (g (n + 1)) r) := by
        intro G hG r hr ξ hξ _
        have he := (mem_entries (wide := true)).mpr ⟨hr, hξ⟩
        simp only [oldMap, he, ↓reduceIte]
        rw [i.val_mapName (prev.tbl.name he).isName]
        let G_n := i.preimage G
        have hG_n : IsGeneric (P n) G_n := i.preimage_isGeneric hG
        have hprev_in := prev.T_in_g G_n hG_n r hr ξ hξ
        rw [hgval n G_n hG_n r hr] at hprev_in
        rw [hgval (n + 1) G hG r hr]
        let G₀ := (e0n n).preimage G_n
        have hG₀ : IsGeneric (P 0) G₀ := (e0n n).preimage_isGeneric hG_n
        have hG₀_eq : (e0n (n + 1)).preimage G = G₀ := by
          ext p; simp only [G₀, G_n, i, e0n, CompleteEmbedding.preimage, Set.mem_ofPred_eq]
          exact and_congr_right fun hp ↦ by
            rw [hemb_comm n 1 p hp]
            exact ⟨fun hm ↦ ⟨by simpa only [Nat.zero_add] using (embN 0 n).apply_mem_P hp, hm⟩,
              And.right⟩
        obtain ⟨L, hLΦ⟩ := hΦ_spec G₀ hG₀
        have hB₀_p : val G₀ B₀ ∈ positives (M.extend (P 0) hG₀).carrier c.X (zfNat l) := by
          have h0 : val G₀ (B 0) ∈ _ := hB_pos 0 G₀ hG₀; rwa [hB0_eq] at h0
        have hA_p_n : val G_n (apply prev.T (ZFSet.pair r ξ)) ∈
            positives (M.extend (P n) hG_n).carrier c.X (zfNat l) :=
          (mem_restrictBelow.mp (prev.tbl.cond G_n hG_n he)).1
        have hA_p_s : val G_n (apply prev.T (ZFSet.pair r ξ)) ∈
            positives (M.extend (P (n + 1)) hG).carrier c.X (zfNat l) :=
          positives_upward_of_ccc i (hcccN (n + 1)) hG cone₀.hx
            (zfNat_mem_omega l) hl0 hreals hA_p_n
        have hcast_eq0 : ∀ {H₁ H₂ : Set ZFSet.{u}} (he : H₁ = H₂)
            (h₁ : IsGeneric (P 0) H₁) (h₂ : IsGeneric (P 0) H₂) {A x : ZFSet.{u}} {m : ℕ},
            A ∈ liftedGuideCode (M.extend (P 0) h₁).carrier (M.extend (P (n + 1)) hG).carrier
              c.X (val H₁ B₀) (val H₁ Φ_name) r x l m →
            A ∈ liftedGuideCode (M.extend (P 0) h₂).carrier (M.extend (P (n + 1)) hG).carrier
              c.X (val H₂ B₀) (val H₂ Φ_name) r x l m := by
          intro _ _ he _ _ _ _ _ hm; subst he; exact hm
        apply hcast_eq0 hG₀_eq.symm hG₀ ((e0n (n + 1)).preimage_isGeneric hG)
        rw [← hLΦ] at hprev_in ⊢
        have hr0 : r ∈ aleph1In (M.extend (P 0) hG₀).carrier := by rwa [hκ_eq 0 G₀ hG₀]
        exact hMono n G hG G_n hG_n G₀ hG₀ rfl (fun p ↦ by
          change (p ∈ (P 0).P ∧ apply (embN 0 n).fn p ∈ G_n) ↔
            p ∈ (P 0).P ∧ apply (embN 0 (n + 1)).fn p ∈ G
          refine and_congr_right fun hp ↦ ?_
          rw [hemb_comm n 1 p hp]
          exact ⟨And.right, fun hm ↦ ⟨by simpa only [Nat.zero_add] using (embN 0 n).apply_mem_P hp,
            hm⟩⟩)
          L r hr0 _ hA_p_s hprev_in
      have hdisj : ∀ η ∈ aleph1In M.carrier,
          ¬ P_tag.InSliceUpTo (n + 1) (P_tag.sliceTag (n + 2) η) := by
        intro η hη ⟨j, hj, η', hη', heq⟩
        have := (P_tag.sliceTag_inj hη hη' heq).1
        omega
      have hsp := splice_borel_core P_tag (hcone (n + 1)) hl0 hreals hb₀ hb₀_val (hgFil (n + 1))
        hTb hTb_guide hTb_code (n + 2) (fun ξ ↦ P_tag.InSliceUpTo (n + 1) ξ) hOld_def oldMap
        hOld_mem hOld_def2 hOld_in_g hdisj
      let T := hsp.choose
      have hTbl := hsp.choose_spec.1
      have hTf := hsp.choose_spec.2.1
      have hT_old := hsp.choose_spec.2.2.1
      have hT_sl := hsp.choose_spec.2.2.2.1
      have hT_top := hsp.choose_spec.2.2.2.2
      have hT_in_g : ∀ G, ∀ _hg : IsGeneric (P (n + 1)) G, ∀ r ∈ aleph1In M.carrier,
          ∀ ξ ∈ aleph1In M.carrier,
            val G (apply T (ZFSet.pair r ξ)) ∈ val G (apply (g (n + 1)) r) := by
        intro G hg r hr ξ hξ
        by_cases h1 : P_tag.InSliceUpTo (n + 1) ξ
        · rw [hT_old r hr ξ hξ h1]; exact hOld_in_g G hg r hr ξ hξ h1
        · by_cases h2 : ∃ η ∈ aleph1In M.carrier, ξ = P_tag.sliceTag (n + 2) η
          · obtain ⟨η, hη, rfl⟩ := h2
            rw [hT_sl r hr η hη]
            exact (hTb_guide G hg r hr _).mp ⟨η, hη, rfl⟩
          · rw [hT_top r hr ξ hξ h1 h2, hb₀_val G hg]
            exact (hgFil (n + 1) G hg r hr).top_mem
      exact ⟨{ cone := hcone (n + 1)
               T := T
               tbl := hTbl
               Tf := hTf
               T_in_g := hT_in_g
               T_base := fun r hr G hg ↦ by
                 have h0s : P_tag.InSliceUpTo (n + 1) P_tag.baseTag :=
                   ⟨0, Nat.zero_le _, ∅,
                     isOrdinal_aleph1In.isTransitive _ omega_mem_aleph1In (zfNat_mem_omega 0), rfl⟩
                 have he : ZFSet.pair r P_tag.baseTag ∈ entries M.carrier true :=
                   (mem_entries (wide := true)).mpr ⟨hr, P_tag.baseTag_mem⟩
                 rw [hT_old r hr P_tag.baseTag P_tag.baseTag_mem h0s]
                 dsimp only [oldMap]; rw [ite_eq_left he]
                 rw [i.val_mapName (prev.tbl.name he).isName,
                   prev.T_base r hr (i.preimage G) (i.preimage_isGeneric hg)]
                 obtain ⟨G_raw, hG_raw, hG_eq⟩ := hnorm_of (n + 1) G hg
                 rw [← hG_eq, preimage_normConjEmbed (S.emb n 1) hG_raw]
                 exact (hB_eq n 0 G_raw hG_raw).symm
               T_out := fun r hr ξ hξ hnot G hg ↦ by
                 have h1 : ¬ P_tag.InSliceUpTo (n + 1) ξ :=
                   fun ⟨j, hj, η, hη, he⟩ ↦ hnot ⟨j, hj.trans (Nat.le_succ _), η, hη, he⟩
                 have h2 : ¬ ∃ η ∈ aleph1In M.carrier, ξ = P_tag.sliceTag (n + 2) η :=
                   fun ⟨η, hη, he⟩ ↦ hnot ⟨n + 2, le_rfl, η, hη, he⟩
                 rw [hT_top r hr ξ hξ h1 h2, hb₀_val G hg]
               T_step := fun _ _ _ _ ↦ trivial
               T_mix := fun r hr A hA hnum huniq ↦ by
                 obtain ⟨ξ, hξ, -, hm⟩ := table_mix_in_slice_pub P_tag (n + 2) (hcone (n + 1))
                   hl0 hreals hTbl (hgFil (n + 1)) hT_in_g hTb_code hT_sl hr hA hnum huniq
                 exact ⟨ξ, hξ, hm⟩ },
              fun r hr ξ hξ hs ↦ (hT_old r hr ξ hξ hs).trans (by
                have he : ZFSet.pair r ξ ∈ entries M.carrier true :=
                  (mem_entries (wide := true)).mpr ⟨hr, hξ⟩
                dsimp only [oldMap]; rw [ite_eq_left he])⟩
  let seq : ∀ n, SplicedSeqLevel P_tag (P n) c.X l (B n) (g n) n :=
    Nat.rec base0 fun n prev ↦ (hstep_data n prev).val
  refine ⟨B, fun n ↦ (seq n).T, fun n ↦ (seq n).tbl, hB_eq,
    fun n r hr G hg ↦ (seq n).T_base r hr G hg,
    fun n r hr ξ hξ hnot G hg ↦ (seq n).T_out r hr ξ hξ hnot G hg, ?_,
    fun n r hr A hA hnum huniq ↦ (seq n).T_mix r hr A hA hnum huniq,
    fun _ ↦ rfl⟩
  intro n r hr ξ hξ hslice G hg
  have he := (mem_entries (wide := true)).mpr ⟨hr, hξ⟩
  change val G (apply (hstep_data n (seq n)).val.T (ZFSet.pair r ξ)) = _
  rw [(hstep_data n (seq n)).property r hr ξ hξ hslice,
    (embN n 1).val_mapName ((seq n).tbl.name he).isName]

set_option linter.longDeclaration false in
/-- Build the coherent `(B, T, tbl)` sequence required by
`RemapStageData.push_borel_remap` from a `ReadTableTower` whose orders match
`normPoset (S.iters n).poset` and whose projections match `S.emb`. -/
theorem build_borel_table_seq {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}
    (S : RemapStageData s c P_tag δ)
    (RT : ReadTableTower s.middle c.X)
    (hRT_ord : ∀ n, RT.order n = normPoset (S.iters n).poset)
    (hRT_proj : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + k)).poset G,
      projImage (RT.order n) (RT.forget n k) (normFilter (S.iters (n + k)).poset G) =
        normFilter (S.iters n).poset ((S.emb n k).preimage G))
    (hκ_eq : ∀ n, ∀ G, ∀ hG : IsGeneric (normPoset (S.iters n).poset) G,
      aleph1In (s.middle.extend (normPoset (S.iters n).poset) hG).carrier =
        aleph1In s.middle.carrier)
    (hCH : ∀ G, ∀ hG : IsGeneric (normPoset (S.iters 0).poset) G,
      CHIn (s.middle.extend (normPoset (S.iters 0).poset) hG).carrier)
    (hCH₀ : CHIn s.middle.carrier)
    (hsize : ∀ n, HasInjectionIn s.middle.carrier (normPoset (S.iters n).poset).P
      (aleph1In s.middle.carrier))
    (hsec : ∀ G, ∀ hG : IsGeneric (normPoset (S.iters 0).poset) G,
      Sections (s.middle.extend (normPoset (S.iters 0).poset) hG).carrier c.X)
    (hpe : ∀ G, ∀ hG : IsGeneric (normPoset (S.iters 0).poset) G,
      HasPosExt (s.middle.extend (normPoset (S.iters 0).poset) hG).carrier c.X)
    (htrace : ∀ n, ∀ G, ∀ hG : IsGeneric (normPoset (S.iters n).poset) G,
      TraceCCC (s.middle.extend (normPoset (S.iters n).poset) hG).carrier c.X)
    (hreals : ∀ x ∈ c.X, x ∈ ZFSet.funs ZFSet.omega.{u} ZFSet.omega.{u})
    {l : ℕ} (hl : 0 < l) {B₀ : ZFSet.{u}}
    (cone₀ : BorelConeName (normPoset (S.iters 0).poset) c.X (zfNat l) B₀)
    (hB_pos : ∀ n, ∀ G, ∀ hG : IsGeneric (normPoset (S.iters n).poset) G,
      val G ((normConjEmbed (S.emb 0 n)).mapName B₀) ∈
        positives (s.middle.extend (normPoset (S.iters n).poset) hG).carrier c.X (zfNat l)) :
    ∃ (B T : ℕ → ZFSet.{u})
      (_ : ∀ n, BorelTable (normPoset (S.iters n).poset) c.X (zfNat l) (B n) (T n)),
      (∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
        val (normFilter (S.iters (n + (k + 1))).poset G) (B (n + (k + 1))) =
        val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (B n)) ∧
      (∀ n, ∀ r ∈ aleph1In s.middle.carrier,
        ∀ G, IsGeneric (normPoset (S.iters n).poset) G →
          val G (apply (T n) (ZFSet.pair r P_tag.baseTag)) = val G (B n)) ∧
      (∀ n, ∀ r ∈ aleph1In s.middle.carrier, ∀ ξ ∈ aleph1In s.middle.carrier,
        ¬ P_tag.InSliceUpTo (n + 1) ξ →
        ∀ G, IsGeneric (normPoset (S.iters n).poset) G →
          val G (apply (T n) (ZFSet.pair r ξ)) = val G (B n)) ∧
      (∀ n, ∀ r ∈ aleph1In s.middle.carrier, ∀ ξ ∈ aleph1In s.middle.carrier,
        P_tag.InSliceUpTo (n + 1) ξ →
        ∀ G, IsGeneric (normPoset (S.iters (n + 1)).poset) G →
          val G (apply (T (n + 1)) (ZFSet.pair r ξ)) =
            val ((normConjEmbed (S.emb n 1)).preimage G) (apply (T n) (ZFSet.pair r ξ))) ∧
      (∀ n, ∀ r ∈ aleph1In s.middle.carrier,
        ∀ A : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 s.middle.carrier A →
        (∀ p ∈ (normPoset (S.iters n).poset).P, ∀ e ∈ entries s.middle.carrier true, A p e →
          ∃ ξ ∈ aleph1In s.middle.carrier, e = ZFSet.pair r ξ) →
        (∀ p ∈ (normPoset (S.iters n).poset).P, ∀ q ∈ (normPoset (S.iters n).poset).P,
          (normPoset (S.iters n).poset).Compat p q →
          ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
            A p e → A q e' → e = e') →
        ∃ ξ ∈ aleph1In s.middle.carrier,
          ∀ p ∈ (normPoset (S.iters n).poset).P, ∀ e ∈ entries s.middle.carrier true, A p e →
            ∀ G, ∀ _hg : IsGeneric (normPoset (S.iters n).poset) G, p ∈ G →
              val G (apply (T n) (ZFSet.pair r ξ)) = val G (apply (T n) e)) ∧
      (∀ n, B n = (normConjEmbed (S.emb 0 n)).mapName B₀) := by
  let M := s.middle
  let P (n : ℕ) := normPoset (S.iters n).poset
  let embN (n k : ℕ) : CompleteEmbedding (P n) (P (n + k)) := normConjEmbed (S.emb n k)
  have hnorm_of : ∀ n, ∀ G_n, ∀ hG_n : IsGeneric (P n) G_n,
      ∃ G₀_raw, ∃ hG₀_raw : IsGeneric (S.iters n).poset G₀_raw,
        normFilter (S.iters n).poset G₀_raw = G_n := fun n G_n hG_n ↦ by
    refine ⟨(normEmbed (S.iters n).poset).preimage G_n,
      (normEmbed (S.iters n).poset).preimage_isGeneric hG_n, ?_⟩
    ext p; constructor
    · rintro ⟨q, ⟨hqP, hqG⟩, rfl⟩
      have h1 := apply_eq_of_mem (isFunction_of_isFunc (normEmbed (S.iters n).poset).isFunc)
        (Filling.pair_mem_pairSep.mpr ⟨hqP, mem_normDom.mpr ⟨q, hqP, rfl⟩, rfl⟩)
      rwa [h1] at hqG
    · intro hp
      obtain ⟨q, hqP, rfl⟩ := mem_normDom.mp (hG_n.subset hp)
      have h1 := apply_eq_of_mem (isFunction_of_isFunc (normEmbed (S.iters n).poset).isFunc)
        (Filling.pair_mem_pairSep.mpr ⟨hqP, mem_normDom.mpr ⟨q, hqP, rfl⟩, rfl⟩)
      exact ⟨q, ⟨hqP, by rwa [h1]⟩, rfl⟩
  have hproj_e0n : ∀ m, ∀ G_n, ∀ hG_n : IsGeneric (P m) G_n,
      ∀ G₀, (∀ p, p ∈ G₀ ↔ p ∈ (P 0).P ∧ apply (embN 0 m).fn p ∈ G_n) →
      projImage (RT.order 0) (RT.forget 0 m) G_n = G₀ := by
    intro m G_n hG_n G₀ hG₀_iff
    obtain ⟨G_raw, hG_raw, hGn_eq⟩ := hnorm_of m G_n hG_n
    have hG_raw0 : IsGeneric (S.iters (0 + m)).poset G_raw := by
      have : ∀ a b, a = b → IsGeneric (S.iters a).poset G_raw →
          IsGeneric (S.iters b).poset G_raw := by rintro a _ rfl; exact id
      exact this m (0 + m) (Nat.zero_add m).symm hG_raw
    have hp := hRT_proj 0 m G_raw hG_raw0
    have hGn_eq0 : normFilter (S.iters (0 + m)).poset G_raw = G_n := by
      have : ∀ a b, a = b → normFilter (S.iters a).poset G_raw = G_n →
          normFilter (S.iters b).poset G_raw = G_n := by rintro a _ rfl; exact id
      exact this m (0 + m) (Nat.zero_add m).symm hGn_eq
    rw [hGn_eq0] at hp
    refine hp.trans ?_
    rw [← preimage_normConjEmbed (S.emb 0 m) hG_raw0, hGn_eq0]
    ext p; exact (hG₀_iff p).symm
  have hproj_step : ∀ m, ∀ G_s, ∀ hG_s : IsGeneric (P (m + 1)) G_s,
      projImage (RT.order m) (RT.forget m 1) G_s = (embN m 1).preimage G_s := by
    intro m G_s hG_s
    obtain ⟨G_raw, hG_raw, hGs_eq⟩ := hnorm_of (m + 1) G_s hG_s
    have hp := hRT_proj m 1 G_raw hG_raw
    rw [hGs_eq] at hp
    refine hp.trans ?_
    rw [← hGs_eq]
    exact (preimage_normConjEmbed (S.emb m 1) hG_raw).symm
  have hB0_eq : (embN 0 0).mapName B₀ = B₀ := by
    have hmap_id : ∀ {τ : ZFSet.{u}}, IsName (P 0).P τ → (embN 0 0).mapName τ = τ := by
      intro τ hτ
      induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
      | ind α ih =>
        ext z; rw [(embN 0 0).mem_mapName]
        constructor
        · rintro ⟨σ, q, hσq, hqP, rfl⟩
          obtain ⟨_, _, hpair, -, hσn⟩ := isName_iff.mp hτ (ZFSet.pair σ q) hσq
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
          have hσlt : σ.rank < τ.rank :=
            (ZFSet.rank_lt_of_mem (ZFSet.mem_insert_iff.mpr (.inl rfl))).trans
              ((ZFSet.rank_lt_of_mem (ZFSet.mem_insert_iff.mpr (.inl rfl))).trans
                (ZFSet.rank_lt_of_mem hσq))
          obtain ⟨q₀, hq₀, rfl⟩ := mem_normDom.mp hqP
          have he : apply (embN 0 0).fn (normElem (S.iters 0).poset.one q₀) =
              normElem (S.iters 0).poset.one q₀ := by
            rw [apply_normConjEmbed (S.emb 0 0) hq₀, S.apply_emb_zero 0 hq₀]
          rw [ih σ.rank (hr ▸ hσlt) hσn rfl, he]; exact hσq
        · intro hz
          obtain ⟨σ, q, rfl, hqP, hσn⟩ := isName_iff.mp hτ z hz
          have hσlt : σ.rank < τ.rank :=
            (ZFSet.rank_lt_of_mem (ZFSet.mem_insert_iff.mpr (.inl rfl))).trans
              ((ZFSet.rank_lt_of_mem (ZFSet.mem_insert_iff.mpr (.inl rfl))).trans
                (ZFSet.rank_lt_of_mem hz))
          obtain ⟨q₀, hq₀, rfl⟩ := mem_normDom.mp hqP
          have he : apply (embN 0 0).fn (normElem (S.iters 0).poset.one q₀) =
              normElem (S.iters 0).poset.one q₀ := by
            rw [apply_normConjEmbed (S.emb 0 0) hq₀, S.apply_emb_zero 0 hq₀]
          exact ⟨σ, _, hz, hqP, by rw [ih σ.rank (hr ▸ hσlt) hσn rfl, he]⟩
    exact hmap_id cone₀.bName.isName
  have hB_val_eq : ∀ n, ∀ G_n, ∀ hG_n : IsGeneric (P n) G_n,
      ∀ G₀, ∀ hG₀ : IsGeneric (P 0) G₀,
      (∀ p, p ∈ G₀ ↔ p ∈ (P 0).P ∧ apply (embN 0 n).fn p ∈ G_n) →
      val G_n ((embN 0 n).mapName B₀) = val G₀ B₀ := by
    intro n G_n hG_n G₀ _ hG₀_iff
    have hpre : (embN 0 n).preimage G_n = G₀ := by
      ext p; exact (hG₀_iff p).symm
    have h := (embN 0 n).val_mapName (G := G_n) cone₀.bName.isName
    rwa [hpre] at h
  refine build_borel_table_seq_of_lift S RT.X_sub_cantor hκ_eq hCH hCH₀ hsize hsec hpe htrace
    hreals hl cone₀ hB_pos RT.z_name
    (fun m ↦ ⟨(RT.z_isName (m + 1)).mem, by
      have h := (RT.z_isName (m + 1)).isName; rw [hRT_ord (m + 1)] at h; exact h⟩)
    (fun m G_n hG_n ↦ by
      have hcast_tup : ∀ {Q R : ForcingPoset M.carrier} (h : Q = R)
          {G : Set ZFSet.{u}} (hG : IsGeneric R G) {τ : ZFSet.{u}} (k : ℕ),
          (∀ hG' : IsGeneric Q G, val G τ ∈ tuples (M.extend Q hG').carrier
            (cantorRealsIn (M.extend Q hG').carrier) (zfNat k)) →
          val G τ ∈ tuples (M.extend R hG).carrier
            (cantorRealsIn (M.extend R hG).carrier) (zfNat k) := by
        intro Q R h _ _ _ _ hh; subst h; exact hh ‹_›
      exact hcast_tup (hRT_ord (m + 1)) hG_n (m + 1) (fun hG' ↦ RT.z_mem_tuples (m + 1) G_n hG'))
    (fun n G_n hG_n G₀ hG₀ hG₀_iff L r hr0 ↦ by
      cases n with
      | zero =>
        have hG_eq : G₀ = G_n := by
          ext p; rw [hG₀_iff p]; exact ⟨fun ⟨hp, hm⟩ ↦ by
              obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hp
              rwa [apply_normConjEmbed (S.emb 0 0) hq, S.apply_emb_zero 0 hq] at hm,
            fun hp ↦ ⟨hG_n.subset hp, by
              obtain ⟨q, hq, rfl⟩ := mem_normDom.mp (hG_n.subset hp)
              rwa [apply_normConjEmbed (S.emb 0 0) hq, S.apply_emb_zero 0 hq]⟩⟩
        have aux : ∀ {H₁ H₂ : Set ZFSet.{u}} (he : H₁ = H₂)
            (h₁ : IsGeneric (P 0) H₁) (h₂ : IsGeneric (P 0) H₂),
            (∀ (L₁ : BorelGuideLiftSeq (M.extend (P 0) h₁).carrier c.X l (val H₁ B₀)),
              r ∈ aleph1In (M.extend (P 0) h₁).carrier →
              IsBorelUltra (M.extend (P 0) h₁).carrier c.X (zfNat l) (val H₁ B₀)
                (liftedGuideCode (M.extend (P 0) h₁).carrier (M.extend (P 0) h₁).carrier
                  c.X (val H₁ B₀) L₁.Φ_tab r ∅ l 0)) →
            ∀ (L₁ : BorelGuideLiftSeq (M.extend (P 0) h₁).carrier c.X l (val H₁ B₀)),
              r ∈ aleph1In (M.extend (P 0) h₁).carrier →
              IsBorelUltra (M.extend (P 0) h₂).carrier c.X (zfNat l) (val H₁ B₀)
                (liftedGuideCode (M.extend (P 0) h₁).carrier (M.extend (P 0) h₂).carrier
                  c.X (val H₁ B₀) L₁.Φ_tab r ∅ l 0) := by
          intro _ _ he _ _ f L₁ hr₁; subst he; exact f L₁ hr₁
        simpa only [↓reduceIte] using aux hG_eq hG₀ hG_n
          (fun L₁ hr₁ ↦ liftedGuideCode_zero_ultra_of_eq RT (hRT_ord 0) hG₀ L₁ hr₁) L hr0
      | succ m =>
        have hproj_n := hproj_e0n (m + 1) G_n hG_n G₀ hG₀_iff
        have hB0_p : val G₀ B₀ ∈ positives (M.extend (P 0) hG₀).carrier c.X (zfNat l) := by
          have h0 : val G₀ ((embN 0 0).mapName B₀) ∈ _ := hB_pos 0 G₀ hG₀; rwa [hB0_eq] at h0
        have hBn_p : val G₀ B₀ ∈ positives (M.extend (P (m + 1)) hG_n).carrier c.X (zfNat l) := by
          rw [← hB_val_eq (m + 1) G_n hG_n G₀ hG₀ hG₀_iff]; exact hB_pos (m + 1) G_n hG_n
        exact liftedGuideCode_ultra_of_eq RT (Nat.succ_pos m) (hRT_ord 0) (hRT_ord (m + 1))
          hG₀ hG_n hproj_n (hpe G₀ hG₀) L hB0_p hBn_p hr0)
    (fun n G_n hG_n G₀ hG₀ hG₀_iff L A hAp hAB ↦ by
      cases n with
      | zero =>
        have hG_eq : G₀ = G_n := by
          ext p; rw [hG₀_iff p]; exact ⟨fun ⟨hp, hm⟩ ↦ by
              obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hp
              rwa [apply_normConjEmbed (S.emb 0 0) hq, S.apply_emb_zero 0 hq] at hm,
            fun hp ↦ ⟨hG_n.subset hp, by
              obtain ⟨q, hq, rfl⟩ := mem_normDom.mp (hG_n.subset hp)
              rwa [apply_normConjEmbed (S.emb 0 0) hq, S.apply_emb_zero 0 hq]⟩⟩
        simpa [hG_eq] using liftedGuideCode_zero_covers_of_eq RT (hRT_ord 0) hG₀ L
          (by simpa [hG_eq] using hAp) hAB
      | succ m =>
        have hproj_n := hproj_e0n (m + 1) G_n hG_n G₀ hG₀_iff
        have hB0_p : val G₀ B₀ ∈ positives (M.extend (P 0) hG₀).carrier c.X (zfNat l) := by
          have h0 : val G₀ ((embN 0 0).mapName B₀) ∈ _ := hB_pos 0 G₀ hG₀; rwa [hB0_eq] at h0
        exact liftedGuideCode_covers_of_eq RT (Nat.succ_pos m) (hRT_ord 0) (hRT_ord (m + 1))
          hG₀ hG_n hproj_n L hB0_p hAp hAB)
    (fun n G hG G_n hG_n G₀ hG₀ hGn_eq hG₀_iff L r hr0 A hA_p_s hprev_in ↦ by
      have hB₀_p : val G₀ B₀ ∈ positives (M.extend (P 0) hG₀).carrier c.X (zfNat l) := by
        have h0 : val G₀ ((embN 0 0).mapName B₀) ∈ _ := hB_pos 0 G₀ hG₀; rwa [hB0_eq] at h0
      have hstep_proj : projImage (RT.order n) (RT.forget n 1) G = G_n :=
        (hproj_step n G hG).trans hGn_eq.symm
      have hproj_s := hproj_e0n (n + 1) G hG G₀ hG₀_iff
      cases n with
      | zero =>
        have hG0_eq' : G₀ = G_n := by
          ext p; rw [hG₀_iff p, hGn_eq]; exact Iff.rfl
        have aux : ∀ {H₁ H₂ : Set ZFSet.{u}} (he : H₁ = H₂)
            (h₁ : IsGeneric (P 0) H₁) (h₂ : IsGeneric (P 0) H₂) {B : ZFSet.{u}},
            B ∈ liftedGuideCode (M.extend (P 0) h₁).carrier (M.extend (P 0) h₂).carrier
              c.X (val H₁ B₀) L.Φ_tab r ∅ l 0 →
            B ∈ liftedGuideCode (M.extend (P 0) h₁).carrier (M.extend (P 0) h₁).carrier
              c.X (val H₁ B₀) L.Φ_tab r ∅ l 0 := by
          intro _ _ he _ _ _ hm; subst he; exact hm
        exact liftedGuideCode_mono_zero_of_eq RT hl (hRT_ord 0) (hRT_ord 1) hG₀ hG
          hproj_s L hB₀_p hr0 hA_p_s
          (aux hG0_eq' hG₀ hG_n (by simpa only [↓reduceIte] using hprev_in))
      | succ k =>
        have hGn_iff : ∀ p, p ∈ G₀ ↔ p ∈ (P 0).P ∧ apply (embN 0 (k + 1)).fn p ∈ G_n := by
          intro p; rw [hG₀_iff p, hGn_eq, CompleteEmbedding.preimage, Set.mem_ofPred_eq]
          refine and_congr_right fun hp ↦ ?_
          have h0k := (embN 0 (k + 1)).apply_mem_P hp
          have hcomm : apply (embN 0 (k + 2)).fn p =
              apply (embN (k + 1) 1).fn (apply (embN 0 (k + 1)).fn p) := by
            obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hp
            have h1 := apply_normConjEmbed (S.emb 0 (k + 2)) hq
            have h2 := apply_normConjEmbed (S.emb 0 (k + 1)) hq
            have h3 := apply_normConjEmbed (S.emb (k + 1) 1)
              (by simpa [Nat.zero_add] using (S.emb 0 (k + 1)).apply_mem_P hq)
            have hone : ∀ a b, a = b → (S.iters a).poset.one = (S.iters b).poset.one := by
              rintro a _ rfl; rfl
            have hfn : ∀ a b, a = b → ∀ x, apply (S.emb a 1).fn x = apply (S.emb b 1).fn x := by
              rintro a _ rfl _; rfl
            change apply (normConjEmbed (S.emb 0 (k + 2))).fn _ =
              apply (normConjEmbed (S.emb (k + 1) 1)).fn
                (apply (normConjEmbed (S.emb 0 (k + 1))).fn _)
            rw [h1, h2, hone (0 + (k + 1)) (k + 1) (Nat.zero_add _), h3,
              hone (0 + (k + 2)) (k + 2) (Nat.zero_add _)]
            exact congrArg (normElem _)
              ((S.emb_comm 0 (k + 1) 1 hq).trans (hfn (0 + (k + 1)) (k + 1) (Nat.zero_add _) _))
          rw [hcomm]; exact ⟨fun hm ↦ ⟨by simpa only [Nat.zero_add] using h0k, hm⟩, And.right⟩
        have hproj_n := hproj_e0n (k + 1) G_n hG_n G₀ hGn_iff
        exact liftedGuideCode_mono_of_eq RT (Nat.succ_pos k) (hRT_ord 0)
          (hRT_ord (k + 1)) (hRT_ord (k + 2)) hG₀ hG_n hG
          hproj_n hproj_s hstep_proj (hpe G₀ hG₀) L hB₀_p hr0 hA_p_s hprev_in)

end TopologyByExample.Forcing.CaptureWideModels

