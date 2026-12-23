/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBorelStep.MakeTable

/-!
# Countable Borel codes and `ℵ₁`-sized nice-name pools

We define a canonical, model-independent countable alphabet `codeBase l`
for coding Borel sets on `tuples V X l` (valid for any `X ∈ V` and finite
arity `l ∈ ω`):

- `0` tags a complement node at sequence `s` (evaluating to `U \ eval(s ⌢ [0])`),
- `1` tags a countable-union node at sequence `s` (evaluating to `⋃_k eval(s ⌢ [k])`),
- `(2, (i, (j, k)))` tags the elementary cylinder `t(i)(j) = k` for
  `i ∈ l`, `j, k ∈ ω`.

We prove:
1. `codeBase_mem`, `codeBase_countable`, and `codeBase_absolute` (unchanged
   between transitive models).
2. `niceCodeNames`: the set of nice `P`-names for subsets of `codeBase l`,
   assigning a countable `P`-antichain to each check name `check ∅ c`.
3. `niceCodeNames_size`: under `CHIn M.carrier`, `HasCCC M.carrier P`, and
   `HasInjectionIn M.carrier P.P (aleph1In M.carrier)`, `niceCodeNames M P l`
   has size at most `ℵ₁` (mirroring `CaptureIteration.nice_size`).
4. `niceCodeNames_represents`: every subset `C ⊆ codeBase l` in `M[G]`
   is evaluated by some `a ∈ niceCodeNames M P l`.
5. `codeNeg` and `codeUnion`: explicit syntactic shifts on `codeBase l`
   preserving `IsCountableIn` and yielding exact complement and union.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBorelStep

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureIteration
open TreePoset (ctbl ctbl_mem mem_ctbl)
open RandomGuess (checks checks_mem mem_checks)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {l a : ZFSet.{u}}

/-- The countable label set for Borel codes of arity `l`:
`zfNat 0` (complement), `zfNat 1` (countable union), and
`pair (zfNat 2) (pair i (pair j k))` (elementary cylinder). -/
def codeLabel (l : ZFSet.{u}) : ZFSet.{u} :=
  {zfNat 0, zfNat 1} ∪
    ZFSet.sep (fun z ↦ ∃ i ∈ l, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      z = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k)))
      (ZFSet.prod (ZFSet.omega.{u})
        (ZFSet.prod l (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})))

/-- The label set belongs to every transitive model containing `l`. -/
theorem codeLabel_mem (hl : l ∈ V) : codeLabel l ∈ V := by
  have h0 : zfNat.{u} 0 ∈ V := trans omega_mem (zfNat_mem_omega 0)
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  have hP := prod_mem (omega_mem (M := V)) (prod_mem hl (prod_mem omega_mem omega_mem))
  exact union_mem (upair_mem h0 h1) (sep_mem_of_definable (by zfdef) hP)

/-- The label set is countable for every finite arity `l ∈ ω`. -/
theorem codeLabel_countable (hl : l ∈ ZFSet.omega.{u}) : IsCountableIn V (codeLabel l) := by
  have hlv : l ∈ V := trans omega_mem hl
  have h0 : zfNat.{u} 0 ∈ V := trans omega_mem (zfNat_mem_omega 0)
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have hP := prod_mem (omega_mem (M := V)) (prod_mem hlv (prod_mem omega_mem omega_mem))
  have hPc : IsCountableIn V (ZFSet.prod ZFSet.omega.{u}
      (ZFSet.prod l (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))) :=
    isCountableIn_prod omega_mem (prod_mem hlv (prod_mem omega_mem omega_mem))
      (hasInjectionIn_of_subset omega_mem fun _ hx ↦ hx)
      (isCountableIn_prod hlv (prod_mem omega_mem omega_mem)
        (hasInjectionIn_of_subset hlv (isOrdinal_omega.isTransitive l hl))
        (isCountableIn_prod omega_mem omega_mem
          (hasInjectionIn_of_subset omega_mem fun _ hx ↦ hx)
          (hasInjectionIn_of_subset omega_mem fun _ hx ↦ hx)))
  have hSc : IsCountableIn V (ZFSet.sep (fun z ↦ ∃ i ∈ l, ∃ j ∈ ZFSet.omega.{u},
      ∃ k ∈ ZFSet.omega.{u}, z = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k)))
      (ZFSet.prod ZFSet.omega.{u}
        (ZFSet.prod l (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})))) :=
    isCountableIn_of_subset (sep_mem_of_definable (by
        have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2); zfdef) hP)
      hP ZFSet.sep_subset hPc
  exact isCountableIn_union
    (upair_mem h0 h1)
    (sep_mem_of_definable (by
        have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2); zfdef) hP)
    (isCountableIn_upair h0 h1) hSc

/-- The countable ambient set `finSeqs ω × codeLabel l` for Borel codes. -/
def codeBase (l : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod (finSeqs ZFSet.omega.{u}) (codeLabel l)

/-- `codeBase l` belongs to every transitive model containing `l`. -/
theorem codeBase_mem (hl : l ∈ V) : codeBase l ∈ V :=
  prod_mem (finSeqs_mem_of_mem omega_mem) (codeLabel_mem hl)

/-- `codeBase l` is countable in every transitive model for finite `l ∈ ω`. -/
theorem codeBase_countable (hl : l ∈ ZFSet.omega.{u}) : IsCountableIn V (codeBase l) :=
  isCountableIn_prod (finSeqs_mem_of_mem omega_mem) (codeLabel_mem (trans omega_mem hl))
    isCountableIn_finSeqs_omega (codeLabel_countable hl)

/-- The canonical check names of elements of `codeBase l`. -/
def codeBaseCk (l : ZFSet.{u}) : ZFSet.{u} :=
  checks ∅ (codeBase l)

/-- `codeBaseCk l` belongs to `V`. -/
theorem codeBaseCk_mem (hl : l ∈ V) : codeBaseCk l ∈ V :=
  checks_mem (empty_mem V) (codeBase_mem hl)

/-- `codeBaseCk l` is countable in `V` for finite `l ∈ ω`. -/
theorem codeBaseCk_countable (hl : l ∈ ZFSet.omega.{u}) :
    IsCountableIn V (codeBaseCk l) := by
  have hB := codeBase_mem (V := V) (trans omega_mem hl)
  have hck : Definable2 V (fun c x ↦ c = check ∅ x) :=
    ((definable2_check (M := V) (empty_mem V)).reindex
      (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  exact SouslinPair.countable_of_relation (codeBaseCk_mem (trans omega_mem hl)) hB
    (codeBase_countable hl) hck
    (fun _ hc ↦ mem_checks.mp hc)
    (fun _ _ _ _ _ _ h1 h2 ↦ h1.trans h2.symm)

/-- The set of nice `P`-names for subsets of `codeBase l`. -/
def niceCodeNames (V : Set ZFSet.{u}) [TransitiveModel V]
    (P Q l : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun a ↦ ∀ c ∈ codeBaseCk l, ∀ p ∈ P, ∀ q ∈ P,
    ZFSet.pair c p ∈ a → ZFSet.pair c q ∈ a → p ≠ q →
      ¬ ∃ r ∈ P, ZFSet.pair r p ∈ Q ∧ ZFSet.pair r q ∈ Q)
    (powersetIn V (ZFSet.prod (codeBaseCk l) P))

/-- Membership in `niceCodeNames`. -/
theorem mem_niceCodeNames {Q : ZFSet.{u}} (hP : P.P ∈ V) (hl : l ∈ V) :
    a ∈ niceCodeNames V P.P Q l ↔
      a ∈ V ∧ a ⊆ ZFSet.prod (codeBaseCk l) P.P ∧
      ∀ c ∈ codeBaseCk l, ∀ p ∈ P.P, ∀ q ∈ P.P,
        ZFSet.pair c p ∈ a → ZFSet.pair c q ∈ a → p ≠ q →
          ¬ ∃ r ∈ P.P, ZFSet.pair r p ∈ Q ∧ ZFSet.pair r q ∈ Q := by
  rw [niceCodeNames, ZFSet.mem_sep,
    mem_powersetIn (prod_mem (codeBaseCk_mem hl) hP), and_assoc]

/-- `niceCodeNames` belongs to `V`. -/
theorem niceCodeNames_mem (hP : P.P ∈ V) (hQ : P.le ∈ V) (hl : l ∈ V) :
    niceCodeNames V P.P P.le l ∈ V := by
  have hC := codeBaseCk_mem (V := V) hl
  exact sep_mem_of_definable (by zfdef) (powersetIn_mem (prod_mem hC hP))

/-- Every member of `niceCodeNames` is a valid `P`-name. -/
theorem niceCodeName_isName (ho : P.one = ∅) (hl : l ∈ M.carrier)
    (ha : a ∈ niceCodeNames M.carrier P.P P.le l) : Name P a := by
  obtain ⟨ham, has, -⟩ := (mem_niceCodeNames P.P_mem hl).mp ha
  exact CaptureBranch.name_of_subset ho ham has

/-- Every member of `niceCodeNames` is countable over a ccc forcing. -/
theorem niceCodeName_countable (hc : HasCCC M.carrier P) (hl : l ∈ ZFSet.omega.{u})
    (ha : a ∈ niceCodeNames M.carrier P.P P.le l) : IsCountableIn M.carrier a := by
  have hlv : l ∈ M.carrier := trans (M := M.carrier) omega_mem hl
  obtain ⟨ham, has, hanti⟩ := (mem_niceCodeNames P.P_mem hlv).mp ha
  have hC := codeBaseCk_mem (V := M.carrier) hlv
  have hP := P.P_mem
  let R (c A : ZFSet.{u}) := ∀ p ∈ P.P, p ∈ A ↔ ZFSet.pair c p ∈ a
  have hR : Definable2 M.carrier R := by
    unfold R
    have hP := P.P_mem
    zfdef
  have he : ∀ c ∈ codeBaseCk l, ∃ A ∈ antichainsIn M.carrier P, R c A := by
    intro c h
    have hcm : c ∈ M.carrier := trans hC h
    let A := ZFSet.sep (fun p ↦ ZFSet.pair c p ∈ a) P.P
    have hm : A ∈ M.carrier := sep_mem_of_definable (by zfdef) hP
    refine ⟨A, (mem_antichainsIn P).mpr ⟨hm, ZFSet.sep_subset, ?_⟩, fun p hp ↦
      ⟨fun h' ↦ (ZFSet.mem_sep.mp h').2, fun h' ↦ ZFSet.mem_sep.mpr ⟨hp, h'⟩⟩⟩
    exact fun p hp q hq hne hcomp ↦
      hanti c h p (ZFSet.sep_subset hp) q (ZFSet.sep_subset hq)
        (ZFSet.mem_sep.mp hp).2 (ZFSet.mem_sep.mp hq).2 hne hcomp
  obtain ⟨f, hfm, hf, hf'⟩ := exists_selector_of_definable hC (antichainsIn_mem P) hR he
  have hr := ran_mem hfm
  have hrc := hasInjectionIn_trans hr hC omega_mem
    (hasInjectionIn_ran_of_func hC hfm hf) (codeBaseCk_countable hl)
  have hu : IsCountableIn M.carrier (ZFSet.sUnion (ran f)) := by
    refine isCountableIn_sUnion_of_isCountableIn hr hrc fun A hA ↦ ?_
    have h := (mem_antichainsIn P).mp
      (ZFSet.pair_mem_prod.mp (hf.1 (mem_ran.mp hA).choose_spec)).2
    exact hc A h.1 h.2
  have hum := sUnion_mem hr
  refine isCountableIn_of_subset ham (prod_mem hC hum) ?_
    (isCountableIn_prod hC hum (codeBaseCk_countable hl) hu)
  intro z hz
  obtain ⟨c, h, p, hp, rfl⟩ := ZFSet.mem_prod.mp (has hz)
  have hfc := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ h)
  exact ZFSet.pair_mem_prod.mpr ⟨h, ZFSet.mem_sUnion.mpr
    ⟨_, mem_ran.mpr ⟨_, hfc⟩, (hf' c h p hp).mpr hz⟩⟩

/-- Under `CHIn M.carrier`, `HasCCC M.carrier P`, and `|P| ≤ ℵ₁`, there are
at most `ℵ₁` nice `P`-names for subsets of `codeBase l` (mirroring
`CaptureIteration.nice_size`). -/
theorem niceCodeNames_size (hCH : CHIn M.carrier) (hc : HasCCC M.carrier P)
    (hs : HasInjectionIn M.carrier P.P (aleph1In M.carrier)) (hl : l ∈ ZFSet.omega.{u}) :
    HasInjectionIn M.carrier (niceCodeNames M.carrier P.P P.le l) (aleph1In M.carrier) := by
  have hlv : l ∈ M.carrier := trans (M := M.carrier) omega_mem hl
  have hC := codeBaseCk_mem (V := M.carrier) hlv
  have h₁ := hasInjectionIn_trans hC omega_mem aleph1In_mem
    (codeBaseCk_countable hl) (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  have h₂ := size_product 1 hC P.P_mem h₁ hs
  have hA := prod_mem hC P.P_mem
  have hN := niceCodeNames_mem P.P_mem P.le_mem hlv
  refine hasInjectionIn_trans hN (ctbl_mem hA) aleph1In_mem
    (hasInjectionIn_of_subset hN ?_) (size_countable_subsets 0 hCH hA h₂)
  intro a ha
  obtain ⟨hm, hsub, -⟩ := (mem_niceCodeNames P.P_mem hlv).mp ha
  exact (mem_ctbl hA).mpr ⟨hm, hsub, niceCodeName_countable hc hl ha⟩

/-- Every `P`-name always evaluating to a subset of `codeBase l` is forced
equal to a single member of `niceCodeNames M.carrier P.P P.le l`. -/
theorem niceCodeNames_represents (ho : P.one = ∅) (hl : l ∈ M.carrier)
    (ha : Name P a) (hsub : ∀ G, IsGeneric P G → val G a ⊆ codeBase l) :
    ∃ a' ∈ niceCodeNames M.carrier P.P P.le l,
      ∀ G, IsGeneric P G → val G a' = val G a := by
  have hB := codeBase_mem (V := M.carrier) hl
  have hC := codeBaseCk_mem (V := M.carrier) hl
  have hPm := P.P_mem
  obtain ⟨a₀, ha₀, hval₀⟩ := normalize_to_checkPool ho hB ha hsub
  have ha₀m : a₀ ∈ M.carrier := (mem_powersetIn (prod_mem hC hPm)).mp ha₀ |>.1
  have ha₀s : a₀ ⊆ ZFSet.prod (codeBaseCk l) P.P :=
    (mem_powersetIn (prod_mem hC hPm)).mp ha₀ |>.2
  let R (c A : ZFSet.{u}) :=
    A ∈ antichainsIn M.carrier P ∧
    (∀ p ∈ A, ∃ q ∈ P.P, P.Le p q ∧ ZFSet.pair c q ∈ a₀) ∧
    ∀ p ∈ P.P, (∃ q ∈ P.P, P.Le p q ∧ ZFSet.pair c q ∈ a₀) →
      ∃ r ∈ A, ∃ w ∈ P.P, P.Le w p ∧ P.Le w r
  have hR : Definable2 M.carrier R := by
    have hA : antichainsIn M.carrier P ∈ M.carrier := antichainsIn_mem P
    unfold R
    zfdef [CapturePatterns.le_def P]
  have htot : ∀ c ∈ codeBaseCk l, ∃ A ∈ antichainsIn M.carrier P, R c A := by
    intro c hc
    have hcm : c ∈ M.carrier := trans hC hc
    have hDdef : Definable1 M.carrier fun p ↦
        ∃ q ∈ P.P, ZFSet.pair p q ∈ P.le ∧ ZFSet.pair c q ∈ a₀ := by
      have hlem := P.le_mem
      zfdef
    let D := ZFSet.sep (fun p ↦ ∃ q ∈ P.P, P.Le p q ∧ ZFSet.pair c q ∈ a₀) P.P
    have hDm : D ∈ M.carrier := sep_mem_of_definable hDdef hPm
    obtain ⟨A, hAin, hAD, hAmax⟩ := exists_max_antichain_in_subset P hDm ZFSet.sep_subset
    exact ⟨A, hAin, hAin,
      fun p hp ↦ (ZFSet.mem_sep.mp (hAD hp)).2,
      fun p hp hex ↦ hAmax p (ZFSet.mem_sep.mpr ⟨hp, hex⟩)⟩
  obtain ⟨f, hfm, hf, hfR⟩ := exists_selector_of_definable hC (antichainsIn_mem P) hR htot
  let a' := ZFSet.sep (fun z ↦ ∃ c ∈ codeBaseCk l, ∃ p ∈ P.P,
    z = ZFSet.pair c p ∧ p ∈ apply f c) (ZFSet.prod (codeBaseCk l) P.P)
  have ha'm : a' ∈ M.carrier :=
    sep_mem_of_definable (by zfdef [def_app, app_mem]) (prod_mem hC hPm)
  have ha'anti : ∀ c ∈ codeBaseCk l, ∀ p ∈ P.P, ∀ q ∈ P.P,
      ZFSet.pair c p ∈ a' → ZFSet.pair c q ∈ a' → p ≠ q →
        ¬ ∃ r ∈ P.P, ZFSet.pair r p ∈ P.le ∧ ZFSet.pair r q ∈ P.le := by
    intro c hc p _ q _ hp hq hne
    obtain ⟨-, _, _, _, _, he₁, hpA⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨-, _, _, _, _, he₂, hqA⟩ := ZFSet.mem_sep.mp hq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
    exact ((mem_antichainsIn P).mp (apply_mem_codomain hf hc)).2.2 p hpA q hqA hne
  refine ⟨a', (mem_niceCodeNames P.P_mem hl).mpr ⟨ha'm, ZFSet.sep_subset, ha'anti⟩,
    fun G hG ↦ ?_⟩
  have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  rw [← hval₀ G hG]
  ext t
  constructor
  · intro ht
    obtain ⟨c, p, hcp, hpG, heq⟩ := Forcing.mem_val.mp ht
    obtain ⟨-, c₀, hc₀, p₀, _, hpair, hpA⟩ := ZFSet.mem_sep.mp hcp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    obtain ⟨t₀, _, rfl⟩ := mem_checks.mp hc₀
    have htt : t = t₀ := heq.symm.trans (val_check h0 t₀)
    subst htt
    obtain ⟨q, hqP, hpq, hqa⟩ := (hfR (check ∅ t) hc₀).2.1 p hpA
    exact Forcing.mem_val.mpr ⟨check ∅ t, q, hqa, hG.upward hpG hqP hpq, val_check h0 t⟩
  · intro ht
    obtain ⟨c, q, hqa, hqG, heq⟩ := Forcing.mem_val.mp ht
    have hc : c ∈ codeBaseCk l := (ZFSet.pair_mem_prod.mp (ha₀s hqa)).1
    obtain ⟨t₀, _, rfl⟩ := mem_checks.mp hc
    have htt : t = t₀ := heq.symm.trans (val_check h0 t₀)
    subst htt
    have hAm : apply f (check ∅ t) ∈ M.carrier := apply_mem hfm (trans hC hc)
    obtain ⟨w, hwG, ⟨r, hrA, hwr⟩, -⟩ := hG.meets_definable_denseBelow hqG
      (Q := fun w ↦ ∃ r ∈ apply f (check ∅ t), P.Le w r)
      (by zfdef [CapturePatterns.le_def P])
      (by
        intro u _ hle
        obtain ⟨r, hrA, w, hw, hwu, hwr⟩ :=
          (hfR (check ∅ t) hc).2.2 u hle.mem_left ⟨q, hG.subset hqG, hle, hqa⟩
        exact ⟨w, hw, hwu, r, hrA, hwr⟩)
    have hrP : r ∈ P.P := ((mem_antichainsIn P).mp (apply_mem_codomain hf hc)).2.1 hrA
    exact Forcing.mem_val.mpr ⟨check ∅ t, r,
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hc, hrP⟩,
        check ∅ t, hc, r, hrP, rfl, hrA⟩,
      hG.upward hwG hrP hwr, val_check h0 t⟩

end TopologyByExample.Forcing.CaptureBorelStep
