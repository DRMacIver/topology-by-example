/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBorelStep.Table

/-!
# Check-pool normalization and building a `BorelTable`

We provide the clean `P`-name normalization and table-assembly lemmas for
Case 2 (`C_l ↾ B`) steps:

1. `normalize_to_checkPool`: every `P`-name `a` forced to evaluate to a subset
   of a ground set `D ∈ M.carrier` is equivalent in every `P`-generic extension
   to a check-pool name `a' ∈ checkPool M P D`.
2. `interName`: for two check-pool names `a, b` over `D`, the canonical
   intersection name `interName P D a b` lies in the check pool and evaluates
   to `val G a ∩ val G b` in every `P`-generic extension `M[G]`.
3. `borel_table_of_pool`: given a `BorelConeName P X l B`, a ground family
   `Pool` of size at most `ℵ₁` of check-pool names closed under `interName`
   and covering all conditions in every generic extension, we assemble a
   complete `BorelTable P X l B T`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBorelStep

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta CapturePatterns
open CaptureIteration
open RandomGuess (checks checks_mem mem_checks)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {X l B D a b Pool : ZFSet.{u}}

/-- The check-pool ambient set `𝒫_M((checks ∅ D) × P.P)`. -/
def checkPool (M : CTM.{u}) (P : ForcingPoset M.carrier) (D : ZFSet.{u}) : ZFSet.{u} :=
  powersetIn M.carrier (ZFSet.prod (checks ∅ D) P.P)

/-- The check pool belongs to `M.carrier`. -/
theorem checkPool_mem (hD : D ∈ M.carrier) : checkPool M P D ∈ M.carrier :=
  powersetIn_mem (prod_mem (checks_mem (empty_mem M.carrier) hD) P.P_mem)

/-- Every element of `checkPool M P D` is a valid `P`-name. -/
theorem isName_of_mem_checkPool (ho : P.one = ∅) (hD : D ∈ M.carrier)
    (ha : a ∈ checkPool M P D) : Name P a := by
  have hprod := prod_mem (checks_mem (empty_mem M.carrier) hD) P.P_mem
  obtain ⟨ham, has⟩ := (mem_powersetIn hprod).mp ha
  exact CaptureBranch.name_of_subset ho ham has

/-- Uniform membership test for `normalize_to_checkPool`. -/
private def memberTest : Requirement.{u} where
  test := fun _ _ x a _ _ ↦ x ∈ a
  uniform := by uform

/-- Canonical check-pool normalization of any `P`-name `a` always evaluating to
a subset of a ground set `D ∈ M.carrier`. -/
theorem normalize_to_checkPool (ho : P.one = ∅) (hD : D ∈ M.carrier)
    (ha : Name P a) (hsub : ∀ G, IsGeneric P G → val G a ⊆ D) :
    ∃ a' ∈ checkPool M P D, ∀ G, IsGeneric P G → val G a' = val G a := by
  let a' := ZFSet.sep (fun z ↦ ∃ t ∈ D, ∃ p ∈ P.P,
    z = ZFSet.pair (check ∅ t) p ∧
      memberTest.Forced M.carrier P.P P.le p (check ∅ t) a a a)
    (ZFSet.prod (checks ∅ D) P.P)
  have hPm : P.P ∈ M.carrier := P.P_mem
  have hlem : P.le ∈ M.carrier := P.le_mem
  have ham : a ∈ M.carrier := ha.mem
  have hck : Definable2 M.carrier (fun c t ↦ c = check ∅ t) :=
    ((definable2_check (M := M.carrier) (empty_mem M.carrier)).reindex
      (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hcm : ∀ x ∈ M.carrier, check ∅ x ∈ M.carrier :=
    fun _ hx ↦ check_mem (empty_mem M.carrier) hx
  have hforc_def : Definable2 M.carrier
      (fun p t ↦ memberTest.Forced M.carrier P.P P.le p (check ∅ t) a a a) :=
    memberTest.forced_term (.const hPm) (.const hlem) (.var 0)
      (check_term (.var 1)) (.const ham) (.const ham) (.const ham)
  have ha'm : a' ∈ M.carrier :=
    sep_mem_of_definable (by zfdef [hck, hcm, hforc_def])
      (prod_mem (checks_mem (empty_mem M.carrier) hD) hPm)
  refine ⟨a', (mem_powersetIn (prod_mem (checks_mem (empty_mem M.carrier) hD) hPm)).mpr
    ⟨ha'm, ZFSet.sep_subset⟩, fun G hG ↦ ?_⟩
  have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  ext t
  constructor
  · intro ht
    obtain ⟨c, p, hcp, hpG, heq⟩ := Forcing.mem_val.mp ht
    obtain ⟨-, t₀, ht₀, p₀, hp₀, hpair, hforc⟩ := ZFSet.mem_sep.mp hcp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    have htt : t = t₀ := heq.symm.trans (val_check h0 t₀)
    subst htt
    have hmem := (memberTest.forced_iff (check_name ho (trans hD ht₀)) ha ha ha hp₀).mp
      hforc G hG hpG
    change val G (check ∅ t) ∈ val G a at hmem
    rwa [val_check h0] at hmem
  · intro ht
    have htD : t ∈ D := hsub G hG ht
    have hc := check_name ho (trans hD htD)
    have hmem : val G (check ∅ t) ∈ val G a := by rwa [val_check h0]
    obtain ⟨p, hpG, hforc⟩ := (memberTest.truth hc ha ha ha hG).mp hmem
    refine Forcing.mem_val.mpr ⟨check ∅ t, p, ?_, hpG, val_check h0 t⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨mem_checks.mpr ⟨t, htD, rfl⟩, hG.subset hpG⟩,
      t, htD, p, hG.subset hpG, rfl, hforc⟩

/-- Canonical intersection name of two check-pool names over `D`. -/
def interName (P : ForcingPoset M.carrier) (D a b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ t ∈ D, ∃ p ∈ P.P,
    z = ZFSet.pair (check ∅ t) p ∧
      (∃ q ∈ P.P, P.Le p q ∧ ZFSet.pair (check ∅ t) q ∈ a) ∧
      (∃ r ∈ P.P, P.Le p r ∧ ZFSet.pair (check ∅ t) r ∈ b))
    (ZFSet.prod (checks ∅ D) P.P)

/-- `interName` stays inside `checkPool M P D`. -/
theorem interName_mem_checkPool (hD : D ∈ M.carrier)
    (ha : a ∈ M.carrier) (hb : b ∈ M.carrier) :
    interName P D a b ∈ checkPool M P D := by
  have hPm : P.P ∈ M.carrier := P.P_mem
  have hck : Definable2 M.carrier (fun c t ↦ c = check ∅ t) :=
    ((definable2_check (M := M.carrier) (empty_mem M.carrier)).reindex
      (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hcm : ∀ x ∈ M.carrier, check ∅ x ∈ M.carrier :=
    fun _ hx ↦ check_mem (empty_mem M.carrier) hx
  have hm : interName P D a b ∈ M.carrier :=
    sep_mem_of_definable (by zfdef [hck, hcm, CapturePatterns.le_def P])
      (prod_mem (checks_mem (empty_mem M.carrier) hD) hPm)
  exact (mem_powersetIn (prod_mem (checks_mem (empty_mem M.carrier) hD) hPm)).mpr
    ⟨hm, ZFSet.sep_subset⟩

/-- Evaluating `interName` in any `P`-generic extension yields `val G a ∩ val G b`. -/
theorem val_interName (ho : P.one = ∅) (hD : D ∈ M.carrier)
    (ha : a ∈ checkPool M P D) (hb : b ∈ checkPool M P D) (hG : IsGeneric P G) :
    val G (interName P D a b) = val G a ∩ val G b := by
  have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  have hprod := prod_mem (checks_mem (empty_mem M.carrier) hD) P.P_mem
  have hsubA := ((mem_powersetIn hprod).mp ha).2
  have hsubB := ((mem_powersetIn hprod).mp hb).2
  ext t
  rw [ZFSet.mem_inter]
  constructor
  · intro ht
    obtain ⟨c, p, hcp, hpG, heq⟩ := Forcing.mem_val.mp ht
    obtain ⟨-, t₀, _, p₀, _, hpair, ⟨q, hqP, hpq, hqa⟩, ⟨r, hrP, hpr, hrb⟩⟩ :=
      ZFSet.mem_sep.mp hcp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    have htt : t = t₀ := heq.symm.trans (val_check h0 t₀)
    subst htt
    exact ⟨Forcing.mem_val.mpr
        ⟨check ∅ t, q, hqa, hG.upward hpG hqP hpq, val_check h0 t⟩,
      Forcing.mem_val.mpr
        ⟨check ∅ t, r, hrb, hG.upward hpG hrP hpr, val_check h0 t⟩⟩
  · rintro ⟨htA, htB⟩
    obtain ⟨c₁, q, hqa, hqG, heq₁⟩ := Forcing.mem_val.mp htA
    obtain ⟨c₂, r, hrb, hrG, heq₂⟩ := Forcing.mem_val.mp htB
    obtain ⟨t₁, ht₁D, rfl⟩ := mem_checks.mp (ZFSet.pair_mem_prod.mp (hsubA hqa)).1
    obtain ⟨t₂, _, rfl⟩ := mem_checks.mp (ZFSet.pair_mem_prod.mp (hsubB hrb)).1
    have h1 : t = t₁ := heq₁.symm.trans (val_check h0 t₁)
    have h2 : t = t₂ := heq₂.symm.trans (val_check h0 t₂)
    subst h1
    have ht12 : t = t₂ := h2
    subst ht12
    obtain ⟨p, hpG, hpq, hpr⟩ := hG.directed hqG hrG
    refine Forcing.mem_val.mpr ⟨check ∅ t, p, ?_, hpG, val_check h0 t⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨mem_checks.mpr ⟨t, ht₁D, rfl⟩, hG.subset hpG⟩,
      t, ht₁D, p, hG.subset hpG, rfl,
      ⟨q, hG.subset hqG, hpq, hqa⟩, ⟨r, hG.subset hrG, hpr, hrb⟩⟩

/-- Assemble a `BorelTable P X l B T` from a ground family `Pool` of size at
most `ℵ₁` of check-pool names closed under `interName` and covering all
conditions in every `P`-generic extension. -/
theorem borel_table_of_pool (cone : BorelConeName P X l B)
    (hPool_mem : Pool ∈ M.carrier)
    (hPool_sub : Pool ⊆ checkPool M P (tuples M.carrier X l))
    (hPool_size : HasInjectionIn M.carrier Pool (aleph1In M.carrier))
    (hPool_cond : ∀ G, ∀ hg : IsGeneric P G, ∀ a ∈ Pool,
      val G a ∈ (cone.poset hg).P)
    (hPool_entry : ∀ G, ∀ hg : IsGeneric P G, ∀ A ∈ (cone.poset hg).P,
      ∃ a ∈ Pool, val G a = A)
    (hPool_inter : ∀ a ∈ Pool, ∀ b ∈ Pool,
      interName P (tuples M.carrier X l) a b ∈ Pool)
    (hPool_ne : ∃ a₀ ∈ Pool, True) :
    ∃ T, BorelTable P X l B T := by
  let D := tuples M.carrier X l
  have hD : D ∈ M.carrier := tuples_mem _ cone.hx _ (trans (M := M.carrier) omega_mem cone.hl)
  obtain ⟨a₀, ha₀, -⟩ := hPool_ne
  have ha₀m : a₀ ∈ M.carrier := trans hPool_mem ha₀
  obtain ⟨g, hgm, hgfunc, hginj⟩ := hPool_size
  let Rel (ξ a : ZFSet.{u}) :=
    (∃ b ∈ Pool, ZFSet.pair b ξ ∈ g ∧ a = b) ∨
    ((∀ b ∈ Pool, ZFSet.pair b ξ ∉ g) ∧ a = a₀)
  have hRel : Definable2 M.carrier Rel := by
    unfold Rel
    zfdef
  have htot : ∀ ξ ∈ aleph1In M.carrier, ∃ a ∈ Pool, Rel ξ a := by
    intro ξ _
    by_cases h : ∃ b ∈ Pool, ZFSet.pair b ξ ∈ g
    · obtain ⟨b, hb, hbg⟩ := h
      exact ⟨b, hb, .inl ⟨b, hb, hbg, rfl⟩⟩
    · push Not at h
      exact ⟨a₀, ha₀, .inr ⟨h, rfl⟩⟩
  obtain ⟨e, hem, hefunc, hereal⟩ :=
    exists_selector_of_definable aleph1In_mem hPool_mem hRel htot
  have he_onto : ∀ a ∈ Pool, ∃ ξ ∈ aleph1In M.carrier, apply e ξ = a := by
    intro a ha
    let ξ := apply g a
    have hξ : ξ ∈ aleph1In M.carrier := apply_mem_codomain hgfunc ha
    have h2 : ZFSet.pair a ξ ∈ g := CaptureVertices.graph hgfunc ha
    refine ⟨ξ, hξ, ?_⟩
    rcases hereal ξ hξ with ⟨b, hb, hbg, heq⟩ | ⟨hnone, -⟩
    · exact heq.trans (hginj b hb a ha ξ hξ hbg h2)
    · exact (hnone a ha h2).elim
  let T := ZFSet.pairSep (fun p a ↦ ∃ n ∈ letters M.carrier true,
    ∃ ξ ∈ aleph1In M.carrier, p = ZFSet.pair n ξ ∧ a = apply e ξ)
    (entries M.carrier true) Pool
  have hTmem : T ∈ M.carrier := by
    have hL := letters_mem (V := M.carrier) (wide := true)
    have hκ := aleph1In_mem (M := M.carrier)
    exact pairSep_mem (by zfdef [def_app, app_mem]) (entries_mem true) hPool_mem
  have hTfunc : ZFSet.IsFunc (entries M.carrier true) Pool T := by
    refine ⟨Filling.pairSep_subset, fun p hp ↦ ?_⟩
    obtain ⟨n, hn, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp hp
    refine ⟨apply e ξ, Filling.pair_mem_pairSep.mpr
      ⟨hp, apply_mem_codomain hefunc hξ, n, hn, ξ, hξ, rfl, rfl⟩, fun a ha ↦ ?_⟩
    obtain ⟨-, -, n', -, ξ', -, hpair, rfl⟩ := Filling.pair_mem_pairSep.mp ha
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    rfl
  have hTapply {n ξ} (hn : n ∈ letters M.carrier true) (hξ : ξ ∈ aleph1In M.carrier) :
      apply T (ZFSet.pair n ξ) = apply e ξ := by
    have hp : ZFSet.pair n ξ ∈ entries M.carrier true :=
      (mem_entries (wide := true)).mpr ⟨hn, hξ⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hTfunc)
      (Filling.pair_mem_pairSep.mpr
        ⟨hp, apply_mem_codomain hefunc hξ, n, hn, ξ, hξ, rfl, rfl⟩)
  refine ⟨T, cone, hTmem, isFunction_of_isFunc hTfunc, ?_, ?_, ?_, ?_, ?_⟩
  · intro p hp
    exact hPool_sub (apply_mem_codomain hTfunc hp)
  · intro p hp
    exact isName_of_mem_checkPool cone.top hD (hPool_sub (apply_mem_codomain hTfunc hp))
  · intro G hg p hp
    exact hPool_cond G hg _ (apply_mem_codomain hTfunc hp)
  · intro G hg A hA
    obtain ⟨a, ha, hval⟩ := hPool_entry G hg A hA
    obtain ⟨ξ, hξ, hξa⟩ := he_onto a ha
    have hn : (∅ : ZFSet.{u}) ∈ letters M.carrier true :=
      omega_subset_aleph1In (M := M.carrier) ZFSet.omega_zero
    refine ⟨ZFSet.pair ∅ ξ, (mem_entries (wide := true)).mpr ⟨hn, hξ⟩, ?_⟩
    rw [hTapply hn hξ, hξa, hval]
  · intro n ξ η hn hξ hη
    have ha := apply_mem_codomain hefunc hξ
    have hb := apply_mem_codomain hefunc hη
    have hc := hPool_inter _ ha _ hb
    obtain ⟨ζ, hζ, hζc⟩ := he_onto _ hc
    refine ⟨ζ, hζ, fun G hg ↦ ?_⟩
    rw [hTapply hn hζ, hTapply hn hξ, hTapply hn hη, hζc]
    exact val_interName cone.top hD (hPool_sub ha) (hPool_sub hb) hg

end TopologyByExample.Forcing.CaptureBorelStep
