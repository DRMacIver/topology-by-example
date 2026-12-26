/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Reflect
public import TopologyByExample.Forcing.LaverAlternation.Iteration
public import TopologyByExample.Forcing.Bridge.BorelIn
import TopologyByExample.Forcing.MeasuredModel.EarlyNames
import TopologyByExample.Forcing.MeasuredModel.Elementary
import TopologyByExample.Forcing.MeasuredModel.LaverPoint
import TopologyByExample.Forcing.MeasuredModel.Largest
import TopologyByExample.Forcing.MeasuredModel.Later
import TopologyByExample.Forcing.NoNewReals.NameChain
import TopologyByExample.Forcing.PartitionForcing.Avoid
import TopologyByExample.Forcing.ProperPreservation.SparseAgreement
import TopologyByExample.Forcing.ProperPreservation.Found
import TopologyByExample.Forcing.RandomGuess.Stage
import TopologyByExample.Forcing.PartitionTight.Uniform
import TopologyByExample.Forcing.Examples.MartinAxiom

/-!
# Borel's conjecture after an iteration with Laver reals

Consider an iteration of length `ω₂` in which Laver forcing occurs arbitrarily late, and suppose
that all iterands have the one-step property for all points. Then Borel's conjecture holds in
the last model.

Indeed, let `X` be a nested family of functions and let `g` and `h` be functions which guess the
values of the members of `X` along a Laver real `L` which is added after `X`. If `X` is
uncountable, then some member of `X` does not belong to the extension of a countable elementary
submodel at the stage which adds `L`. The corresponding point avoids the narrow slaloms of this
extension, and by the iteration theorem we may choose the generic set such that this still holds in
the last model. This contradicts the choice of `g` and `h`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredModel

open TransitiveModel PPointLimit PartitionTight PartitionForcing RandomGuess PointKept
open CreatureModel LaverAlternation ProperPreservation Encodable
open ProperIteration (AllPic)

private theorem ArithModel.congr {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    (h : V = W) {θ N : ZFSet.{u}} (hm : ArithModel V θ N) : ArithModel W θ N := by
  subst h
  exact hm

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)}
  {G : Set ZFSet.{u}} {z₀ l X : ZFSet.{u}}

/-- Laver forcing is used at arbitrarily late stages of the iteration. -/
@[expose] def LaverStages (S : CSIterSpec M (aleph2In M.carrier)) : Prop :=
  ∀ α ∈ aleph2In M.carrier, ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, α ⊆ β ∧ ∀ K
    (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K),
      (csIterStageQ M S hβ).eval hK = laverPoset (M.extend _ hK).carrier

/-- The nested family `X` and the Laver real `r` over a model which contains `X` appear at a stage
of the iteration. -/
private theorem exists_laver_stage (hS : AllPic S) (hlav : LaverStages S) (hCH : CHIn M.carrier)
    (hG : IsGeneric (P S (ZFSet.mem_insert _ _)) G)
    (hX : X ∈ (M.extend _ hG).carrier) (hN : IsNested (M.extend _ hG).carrier X)
    (hi : HasInjectionIn (M.extend _ hG).carrier X (aleph1In (M.extend _ hG).carrier)) :
    ∃ β₀, ∃ h₀ : β₀ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier),
      ∃ hJ : IsGeneric (P S h₀) {t | t ∈ (P S h₀).P ∧ t ∈ G},
        (M.extend _ hJ).carrier ⊆ (M.extend _ hG).carrier ∧ X ∈ (M.extend _ hJ).carrier ∧
        ∃ r ∈ omegaFunsIn (M.extend _ hJ).carrier, ∀ θ N, ArithModel (M.extend _ hJ).carrier θ N →
          X ∈ N → r ∈ N → ∀ L : ℕ → ℕ, (∀ i j : ℕ, ZFSet.pair (zfNat i) (zfNat j) ∈ r ↔ L i = j) →
            ∀ z ∈ X, z ∉ N → Covers (reals N) (len L) (pointOf z) := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hww := prod_mem hw hw
  obtain ⟨α, hα, hαX⟩ := (hS.chStages hCH).exists_stage_family hG hww
    (hasInjectionIn_trans hww hw aleph1In_mem hasInjectionIn_omega_prod_omega
      (hasInjectionIn_of_subset hw (omega_subset_alephNatIn 1))) hX
    (fun f hf ↦ (mem_omegaFunsIn.mp (hN.sub hf)).2.1) hi
  obtain ⟨b, hb, hαb, hL⟩ := hlav α hα
  have hXb := hαX b hb hαb
  have hd := ZFSet.mem_insert_of_mem (aleph2In M.carrier) (isLimitOrdinal_aleph2In.2.2 _ hb)
  have hJ := csIter_generic_restrict S hd (ZFSet.mem_insert _ _) (csIter_subset_kappa S hd) hG
  have hsub := restrict_extension_subset (hd := hd) (csIter_subset_kappa S hd) hG
  obtain ⟨hK, H, hH, he⟩ := exists_split_restrict hb hd hJ
  have hXK : X ∈ (M.extend _ hK).carrier := by
    have : {p | p ∈ (P S (ZFSet.mem_insert_of_mem _ hb)).P ∧ p ∈ {t | t ∈ (P S hd).P ∧ t ∈ G}} =
        {p | p ∈ (P S (ZFSet.mem_insert_of_mem _ hb)).P ∧ p ∈ G} :=
      Set.ext fun p ↦ ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦
        ⟨h.1, (lift_le hd (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) (.refl h.1)).mem_left, h.2⟩⟩
    change X ∈ genericExtension M.carrier _ _
    rw [this]
    exact hXb
  obtain ⟨H, hH, he⟩ : ∃ H, ∃ hH : IsGeneric (laverPoset (M.extend _ hK).carrier) H,
      (M.extend _ hJ).carrier = ((M.extend _ hK).extend _ hH).carrier := by
    rw [← hL _ hK]
    exact ⟨H, hH, he⟩
  have hr := mem_omegaFunsIn.mp (laverReal_mem_omegaFunsIn (M.extend _ hK) hH)
  have hNK : IsNested (M.extend _ hK).carrier X := isNested_of_nestedF hXK (nestedF_of_isNested hN)
  have hKJ : (M.extend _ hK).carrier ⊆ (M.extend _ hJ).carrier :=
    he ▸ subset_genericExtension _ hH.one_mem
  exact ⟨_, hd, hJ, hsub, hKJ hXK, _, mem_omegaFunsIn.mpr ⟨he ▸ hr.1, hr.2⟩,
    fun θ N hm hXN hrN L hr z hz hzN ↦
      covers_of_laver hH hXK hNK (ArithModel.congr he hm) hXN hrN hr hz hzN⟩

/-- Binary relations in the model are arithmetical. -/
private theorem ar_rel {V : Set ZFSet.{u}} [TransitiveModel V] {r : ZFSet.{u}} (hr : r ∈ V) :
    Ar (reals V) fun p : ℕ × ℕ ↦ ZFSet.pair (zfNat p.1) (zfNat p.2) ∈ r := by
  have hA := arithClosed_reals (V := V)
  have hU : triples.{u} (fun i j n ↦ encode (i, j) = n) ∈ V := triples_mem (by arith hA)
  have h : {n : ℕ | ∃ p : ℕ × ℕ, encode p = n ∧ ZFSet.pair (zfNat p.1) (zfNat p.2) ∈ r} ∈
      reals V := by
    refine mem_reals (P := fun x ↦ ∃ i ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair i j)
      x ∈ triples.{u} (fun i j n ↦ encode (i, j) = n) ∧ ZFSet.pair i j ∈ r) (by zfdef) fun n ↦ ?_
    constructor
    · rintro ⟨i, hi, j, hj, h1, h2⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact ⟨(i, j), triple_mem.mp h1, h2⟩
    · rintro ⟨p, h1, h2⟩
      exact ⟨_, zfNat_mem_omega p.1, _, zfNat_mem_omega p.2, triple_mem.mpr h1, h2⟩
  refine ((ar_mem h).comp hA (f := fun p : ℕ × ℕ ↦ encode p) Primrec.encode).of_iff fun p ↦ ?_
  exact ⟨fun ⟨_, he, h⟩ ↦ encode_injective he ▸ h, fun h ↦ ⟨p, rfl, h⟩⟩

/-- The function which codes given lengths and a given point. -/
private noncomputable def codeFun (l : ℕ → ℕ) (x : ℕ → Bool) (j : ℕ) : ℕ :=
  if Even j then l (j / 2) else (x (j / 2)).toNat

private theorem lenF_codeFun (l : ℕ → ℕ) (x : ℕ → Bool) : lenF (codeFun l x) = l := by
  funext m
  simp [lenF, codeFun]

private theorem ptF_codeFun (l : ℕ → ℕ) (x : ℕ → Bool) : ptF (codeFun l x) = x := by
  funext i
  have h1 : (2 * i + 1) / 2 = i := by omega
  have h2 : ¬Even (2 * i + 1) := by simp
  rw [ptF, codeFun, ite_eq_right h2, h1]
  cases x i <;> simp

/-- The code of the lengths and of the point belongs to the model. -/
private theorem codeFun_mem {V : Set ZFSet.{u}} [TransitiveModel V] {r z : ZFSet.{u}} {L : ℕ → ℕ}
    (hr : r ∈ V) (hz : z ∈ V)
    (hL : ∀ i j : ℕ, ZFSet.pair (zfNat i) (zfNat j) ∈ r ↔ L i = j) :
    pairs.{u} (fun j v ↦ codeFun (len L) (pointOf z) j = v) ∈ V := by
  have hA := arithClosed_reals (V := V)
  obtain ⟨A, hAA, hAL⟩ : ∃ A : ℕ × ℕ → Prop, Ar (reals V) A ∧ ∀ m v, len L m = v ↔ A (m, v) :=
    ⟨_, ar_len hA ((ar_rel hr).of_iff fun p ↦ hL _ _), fun _ _ ↦ Iff.rfl⟩
  have h5 : Primrec fun i : ℕ ↦ i.unpair.1 := Primrec.fst.comp Primrec.unpair
  have h6 : Primrec fun i : ℕ ↦ i.unpair.2 := Primrec.snd.comp Primrec.unpair
  obtain ⟨B, hB, hBz⟩ : ∃ B : ℕ → Prop, Ar (reals V) B ∧ ∀ i, pointOf z i = true ↔ B i :=
    ⟨_, (ar_rel hz).comp hA (f := fun i : ℕ ↦ i.unpair) Primrec.unpair,
      fun _ ↦ by simp [pointOf]⟩
  have h2 : Primrec fun m : ℕ ↦ 2 * m := Primrec.nat_mul.comp (.const 2) .id
  have h3 : Primrec fun m : ℕ ↦ 2 * m + 1 := Primrec.succ.comp h2
  have h : Ar (reals V) fun p : ℕ × ℕ ↦ (∃ m : ℕ, 2 * m = p.1 ∧ A (m, p.2)) ∨
      ∃ i : ℕ, 2 * i + 1 = p.1 ∧ ((B i ∧ p.2 = 1) ∨ (¬B i ∧ p.2 = 0)) := by
    arith hA [hAA, hB, h2, h3]
  refine pairs_mem (h.of_iff fun p ↦ ?_)
  obtain ⟨j, v⟩ := p
  have he := congrFun (lenF_codeFun (len L) (pointOf z))
  have ho := congrFun (ptF_codeFun (len L) (pointOf z))
  constructor
  · rintro (⟨m, rfl, h⟩ | ⟨i, rfl, h⟩)
    · exact (he m).trans ((hAL _ _).mpr h)
    · have h7 : codeFun (len L) (pointOf z) (2 * i + 1) = (pointOf z i).toNat := by
        have h1 : (2 * i + 1) / 2 = i := by omega
        rw [codeFun, ite_eq_right (by simp), h1]
      dsimp only at h ⊢
      rw [h7]
      rw [← hBz] at h
      rcases h with ⟨h, rfl⟩ | ⟨h, rfl⟩
      · rw [h]; rfl
      · rw [Bool.eq_false_of_not_eq_true h]; rfl
  · intro h
    dsimp only at h ⊢
    rcases Nat.even_or_odd' j with ⟨m, rfl | rfl⟩
    · exact .inl ⟨m, rfl, (hAL _ _).mp ((he m).symm.trans h)⟩
    · refine .inr ⟨m, rfl, ?_⟩
      have h1 : (2 * m + 1) / 2 = m := by omega
      rw [codeFun, ite_eq_right (by simp), h1] at h
      rw [← hBz]
      cases hp : pointOf z m
      · exact .inr ⟨Bool.false_ne_true, h.symm.trans (by rw [hp]; rfl)⟩
      · exact .inl ⟨rfl, h.symm.trans (by rw [hp]; rfl)⟩

/-- **Borel's conjecture in the last model.** -/
theorem borelIn_of_laverStages (hS : AllPic S) (hlav : LaverStages S) (hCH : CHIn M.carrier)
    (hz₀ : z₀ ∈ M.carrier) (hl : l ∈ M.carrier) (h : PointSteps S ∅ z₀ l)
    (hG : IsGeneric (P S (ZFSet.mem_insert _ _)) G) : BorelIn (M.extend _ hG).carrier := by
  intro X hX hs hi hbd hsep hpred
  by_contra hunc
  have hprop := hS.proper
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  have hN : IsNested (M.extend _ hG).carrier X := ⟨hs, hbd, hsep⟩
  obtain ⟨β₀, h₀, hJ, hJG, hXJ, r, hr, hcov⟩ := exists_laver_stage hS hlav hCH hG hX hN hi
  have hrm := mem_omegaFunsIn.mp hr
  obtain ⟨g, hg, k, hk, hgk⟩ := hpred r (mem_omegaFunsIn.mpr ⟨hJG hrm.1, hrm.2⟩)
  have h₀κ := csIter_subset_kappa S h₀
  have hPP : (P S h₀).P ⊆ (P S hκ).P :=
    csIterP_mono S (csIter_mem_M S h₀) (csIter_mem_M S hκ) h₀κ
  have hPr {β : ZFSet.{u}} (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :
      IsProperIn M.carrier (P S hβ) :=
    csIter_isProper_of_shelahIH S hβ (csIter_shelah_extension S hprop hβ)
  have hval {G' : Set ZFSet.{u}} {τ : ZFSet.{u}} (hτ : IsName (P S h₀).P τ) :
      val G' τ = val {t | t ∈ (P S h₀).P ∧ t ∈ G'} τ :=
    val_eq_of_inter_eq (Set.ext fun _ ↦ and_comm) hτ
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hchk {β x : ZFSet.{u}} (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
      (hx : x ∈ M.carrier) : check (P S hβ).one x ∈ M.carrier ∧
        IsName (P S hβ).P (check (P S hβ).one x) :=
    ⟨check_mem (trans (P S hβ).P_mem (P S hβ).one_mem_P) hx, isName_check (P S hβ).one_mem_P x⟩
  -- the names
  obtain ⟨Xn, hXn, hXname, hXv⟩ := id hXJ
  obtain ⟨rn, hrn, hrname, hrv⟩ := id hrm.1
  obtain ⟨gn, hgn, hgname, hgv⟩ := id (mem_omegaFunsIn.mp hg).1
  obtain ⟨kn, hkn, hkname, hkv⟩ := id (mem_omegaFunsIn.mp hk).1
  obtain ⟨L, hL⟩ := exists_value hr
  -- a condition which forces that the functions guess
  obtain ⟨p, hpG, hp⟩ := exists_forces_asg hG pure_hitF
    (l := [check (P S hκ).one ZFSet.omega, Xn, rn, gn, kn]) (by
      simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      exact ⟨hchk hκ hω, ⟨hXn, isName_of_subset hPP hXname⟩, ⟨hrn, isName_of_subset hPP hrname⟩,
        ⟨hgn, hgname⟩, hkn, hkname⟩) (by
      change HitF (val G (check _ _)) (val G Xn) (val G rn) (val G gn) (val G kn)
      rw [val_check hG.one_mem, hval hXname, hval hrname, hXv, hrv, hgv, hkv]
      have hgf := (mem_omegaFunsIn.mp hg).2
      have hkf := (mem_omegaFunsIn.mp hk).2
      refine ⟨hgf, hkf, fun x hx N hN' ↦ ?_⟩
      obtain ⟨n, hn, hNn, hh⟩ := hgk x hx N hN'
      have hxf := (mem_omegaFunsIn.mp (hs hx)).2
      have hrn := apply_mem_codomain hrm.2 hn
      have hat {f a : ZFSet.{u}} (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega f)
          (ha : a ∈ ZFSet.omega) : ZFSet.pair a (apply f a) ∈ f :=
        pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ ha)
      exact ⟨n, hn, hNn, _, hrn, hat hrm.2 hn, _, apply_mem_codomain hxf hrn, hat hxf hrn,
        hh.imp (fun h ↦ by rw [h]; exact hat hgf hn) fun h ↦ by rw [h]; exact hat hkf hn⟩)
  -- the table for the lengths
  obtain ⟨E, hEM, hE, hEf⟩ := exists_table (hPr h₀) hJ (codeFun_mem hrm.1 (empty_mem _) hL)
  obtain ⟨z₁, hz₁, hlater⟩ := exists_later_generic hprop
    (fun γ hγ ↦ isLimitOrdinal_aleph2In.2.2 _ hγ) hz₀ hl
    (fun γ hγ _ ↦ h γ hγ (ZFSet.empty_subset _)) hEM hE
  -- the submodel
  have hPκ := (P S hκ).P_mem
  obtain ⟨θ, N, hm, hx, hPN, q₀, hq₀, hgen⟩ := exists_model_generic (hPr h₀) hJ
    (xs := [z₁, p, Xn, rn, gn, kn, (P S hκ).P, (P S hκ).le, primSet,
      powersetIn M.carrier (P S hκ).P, powersetIn M.carrier (P S h₀).P]) (by
      simp [hz₁, hXn, hrn, hgn, hkn, hPκ, (P S hκ).le_mem, primSet_mem, powersetIn_mem hPκ,
        powersetIn_mem (P S h₀).P_mem, trans hPκ (hG.subset hpG)])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hx
  obtain ⟨⟨hz₁N, -⟩, ⟨hpN, -⟩, ⟨hXnN, -⟩, ⟨hrnN, -⟩, ⟨hgnN, -⟩, ⟨hknN, -⟩, ⟨h1N, -⟩, ⟨h2N, -⟩,
    ⟨hprN, -⟩, ⟨-, hpow⟩, -, hpow₀⟩ := hx
  have hmJ : ArithModel (M.extend _ hJ).carrier θ
      (genericSubmodel (P S h₀) N {t | t ∈ (P S h₀).P ∧ t ∈ G}) :=
    ⟨NoNewReals.model_extend hJ (proper_preserves_aleph1 M _ (hPr h₀) hJ) hm hPN.carrier hPN.order
      hpow₀ hgen hq₀, sub_extend' hm hPN hJ hprN⟩
  have hXN := (mem_genericSubmodel_iff _ hJ.one_mem).mpr ⟨Xn, hXnN, hXname, hXv⟩
  have hrN := (mem_genericSubmodel_iff _ hJ.one_mem).mpr ⟨rn, hrnN, hrname, hrv⟩
  -- a member of the family outside the submodel
  obtain ⟨z, hz, hzN⟩ : ∃ z ∈ X, z ∉ genericSubmodel (P S h₀) N {t | t ∈ (P S h₀).P ∧ t ∈ G} := by
    by_contra! hall
    have hc := isCountableIn_of_subset hXJ (genericSubmodel_mem _ hm.elem.1 hJ) hall
      (genericSubmodel_isCountableIn _ hm.elem.1 hm.elem.2.1 hJ)
    obtain ⟨e, he, hei⟩ := hc
    exact hunc ⟨e, hJG he, hei⟩
  have hcz := hcov θ _ hmJ hXN hrN L hL z hz hzN
  have hzJ := trans hXJ hz
  obtain ⟨zn, hzn, hzname, hzv⟩ := id hzJ
  -- the table for the lengths and the point
  obtain ⟨D₀, hD₀M, hD₀, hDf⟩ := exists_table (hPr h₀) hJ (codeFun_mem hrm.1 hzJ hL)
  let D := mixTable E D₀
  have hDM : D ∈ M.carrier := mixTable_mem hEM hD₀M hE hD₀
  have hD : Table (P S h₀) ZFSet.omega ZFSet.omega grid D := table_mixTable hE hD₀
  have hDv (j v : ℕ) : (∃ t ∈ {t | t ∈ (P S h₀).P ∧ t ∈ G},
      ZFSet.pair t (ZFSet.pair (zfNat j) (zfNat v)) ∈ D) ↔
        codeFun (len L) (pointOf z) j = v := by
    by_cases hj : Even j
    · have he : codeFun (len L) (pointOf z) j = codeFun (len L) (pointOf ∅) j := by
        simp [codeFun, hj]
      rw [he, ← hEf]
      refine exists_congr fun t ↦ and_congr_right fun _ ↦ mem_mixTable.trans ?_
      rw [ite_eq_left hj]
    · rw [← hDf]
      refine exists_congr fun t ↦ and_congr_right fun _ ↦ mem_mixTable.trans ?_
      rw [ite_eq_right hj]
  -- a condition which forces that the table codes a member of the family
  obtain ⟨he1, he2, he3, he4, he5⟩ := codeRels_mem.{u} (V := M.carrier)
  obtain ⟨s, hsJ, hsf⟩ := exists_forces_asg hJ pure_codeF
    (l := [check (P S h₀).one ZFSet.omega, rn, zn, gDot (P S h₀).P (P S h₀).one,
      check (P S h₀).one D, check (P S h₀).one evenRel, check (P S h₀).one oddRel,
      check (P S h₀).one sqRel, check (P S h₀).one fstRel, check (P S h₀).one sndRel, Xn]) (by
      simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      exact ⟨hchk h₀ hω, ⟨hrn, hrname⟩, ⟨hzn, hzname⟩, ⟨gDot_mem _, isName_gDot (P S h₀).one_mem_P⟩,
        hchk h₀ hDM, hchk h₀ he1, hchk h₀ he2, hchk h₀ he3, hchk h₀ he4, hchk h₀ he5, hXn,
        hXname⟩) (by
      simp only [asg, List.getD_cons_zero, List.getD_cons_succ, val_check hJ.one_mem,
        val_gDot hJ.toIsFilter, hXv, hrv, hzv]
      refine ⟨⟨hz, hrm.2, nestedF_of_isNested hN⟩, (codeF_iff hL fun j v ↦ ?_).mpr
        ⟨lenF_codeFun _ _, ptF_codeFun _ _⟩⟩
      simp only [mem_genericSet hJ.subset]
      exact hDv j v)
  -- the other generic set
  obtain ⟨G', hG', hpG', hsG', hm', hcov'⟩ := hlater (D := D) hG hJ hm hpow ⟨h1N, h2N⟩ hz₁N hpG hpN
    hsJ.2 hsJ.1 hq₀.2 hgen hDM hD (fun t m v ↦ mem_mixTable.trans (by rw [ite_eq_left (by simp)]))
    fun f hf _ ↦ by
      have : f = codeFun (len L) (pointOf z) := funext fun j ↦ (hf j _).mp (by
        obtain ⟨t, ht, h⟩ := (hDv j _).mpr rfl
        exact ⟨t, ht.2, h⟩)
      rw [this, lenF_codeFun, ptF_codeFun]
      exact hcz
  have hJ' := csIter_generic_restrict S h₀ hκ h₀κ hG'
  have hs' := hsf _ hJ' ⟨hsJ.1, hsG'⟩
  simp only [asg, List.getD_cons_zero, List.getD_cons_succ, val_check hJ'.one_mem,
    val_gDot hJ'.toIsFilter, ← hval hXname, ← hval hrname, ← hval hzname] at hs'
  obtain ⟨⟨hzX, hrf, hXf⟩, hcode⟩ := hs'
  have hp' : HitF (val G' (check _ _)) (val G' Xn) (val G' rn) (val G' gn) (val G' kn) :=
    hp G' hG' hpG'
  rw [val_check hG'.one_mem] at hp'
  obtain ⟨hgf', hkf', hhit⟩ := hp'
  have hin {τ : ZFSet.{u}} (hτ : τ ∈ N) (hτ' : IsName (P S hκ).P τ) :
      val G' τ ∈ genericSubmodel (P S hκ) N G' :=
    (mem_genericSubmodel_iff _ hG'.one_mem).mpr ⟨τ, hτ, hτ', rfl⟩
  have hXN' := hin hXnN (isName_of_subset hPP hXname)
  have hrN' := hin hrnN (isName_of_subset hPP hrname)
  have hgN' := hin hgnN hgname
  have hkN' := hin hknN hkname
  have hNX' : IsNested (M.extend _ hG').carrier (val G' Xn) :=
    isNested_of_nestedF (hm'.model.trans hXN') hXf
  obtain ⟨L', hL'⟩ := exists_value (mem_omegaFunsIn.mpr ⟨hm'.model.trans hrN', hrf⟩)
  obtain ⟨f, hf⟩ := exists_values_stage hκ h₀κ hG' hDM hD
  obtain ⟨hf1, hf2⟩ := (codeF_iff hL' (f := f) fun j v ↦ by
    simp only [mem_genericSet hJ'.subset]
    rw [← hf]
    exact ⟨fun ⟨t, ht, h⟩ ↦ ⟨t, ht.2, h⟩, fun ⟨t, ht, h⟩ ↦ ⟨t, ⟨(hD.mem h).1, ht⟩, h⟩⟩).mp hcode
  have hc := hcov' f hf
  rw [hf1, hf2] at hc
  have h1 := eventually_ne_of_covers hNX' hm' hXN' hrN' hL' hgN'
    (mem_omegaFunsIn.mpr ⟨hm'.model.trans hgN', hgf'⟩) hzX hc
  have h2 := eventually_ne_of_covers hNX' hm' hXN' hrN' hL' hkN'
    (mem_omegaFunsIn.mpr ⟨hm'.model.trans hkN', hkf'⟩) hzX hc
  obtain ⟨m₀, hm₀⟩ := Filter.eventually_atTop.mp (h1.and h2)
  obtain ⟨n, hn, hle, a, ha, hra, v, hv, hzv', h3⟩ := hhit _ hzX _ (zfNat_mem_omega m₀)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
  obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
  obtain rfl := (hL' _ _).mp hra
  obtain ⟨h4, h5⟩ := hm₀ n (zfNat_subset_iff.mp hle)
  exact h3.elim (h4 v hzv') (h5 v hzv')

/-- **Borel's conjecture after the alternation of Laver forcing with splitting posets.** -/
theorem borelIn_of_pointSteps {F : SplittingPoset M} (hS : IsAlternation F S)
    (hCH : CHIn M.carrier) (hz₀ : z₀ ∈ M.carrier) (hl : l ∈ M.carrier) (h : PointSteps S ∅ z₀ l)
    (hG : IsGeneric (P S (ZFSet.mem_insert _ _)) G) : BorelIn (M.extend _ hG).carrier :=
  borelIn_of_laverStages hS.allPic hS.laver hCH hz₀ hl h hG

end TopologyByExample.Forcing.MeasuredModel
