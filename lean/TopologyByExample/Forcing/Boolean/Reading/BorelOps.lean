/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Reading.BorelCode

/-!
# Boolean and substitution operations on deterministic Borel codes

Closure of deterministic Borel codes (`IsDetCode`, `HasEval`, `evalCodeOn`)
under elementary cylinders (`cylCode`), node shifting (`shiftCode`, codomain
`ran C`), complement (`negCode`), binary union (`pairUnionCode`), binary
intersection (`pairInterCode`), `emptyCode n = pairInterCode n (cylCode 0 0 0)
(cylCode 0 0 1)`, and `topCode n = negCode (emptyCode n)`. Also defines
`unionCode n F` and proves its membership, inclusion, and determinism.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Boolean.Reading

open TransitiveModel FormulaMeta

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Helper: `∅ ∈ finSeqs ZFSet.omega`. -/
theorem empty_mem_finSeqs : (∅ : ZFSet.{u}) ∈ finSeqs ZFSet.omega.{u} :=
  mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ by simp [zfNat] at h⟩

/-- Helper: every evaluated node of `IsCodeEval` belongs to `finSeqs ω`. -/
theorem dom_eval_sub_finSeqs {U l C E α r s : ZFSet.{u}}
    (hC : C ⊆ codeBase l) (he : IsCodeEval U l C E α r) (hs : s ∈ dom E) :
    s ∈ finSeqs ZFSet.omega.{u} := by
  rcases he.node s hs with ⟨_, -, _, -, _, -, hc, -⟩ | ⟨hc, -⟩ | ⟨hc, -⟩
  · exact (ZFSet.pair_mem_prod.mp (hC hc)).1
  · exact (ZFSet.pair_mem_prod.mp (hC hc)).1
  · exact (ZFSet.pair_mem_prod.mp (hC hc)).1

omit [TransitiveModel V] in
/-- Helper: the value of `HasEval` is a subset of the ambient space `U`. -/
theorem HasEval.subset_ambient {U l C A : ZFSet.{u}} (h : HasEval V U l C A) : A ⊆ U := by
  obtain ⟨-, -, _, -, _, -, _, -, he, h0, ha⟩ := h
  rw [← ha]
  rcases he.node ∅ h0 with ⟨_, -, _, -, _, -, -, e⟩ | ⟨-, -, -, e⟩ | ⟨-, -, e⟩
  · rw [e]; exact ZFSet.sep_subset
  · rw [e]; exact fun _ h ↦ (ZFSet.mem_sdiff.mp h).1
  · rw [e]; exact ZFSet.sep_subset

/-! ### 1. Elementary cylinders and shifting -/

/-- Singleton code for the elementary cylinder `t(i)(j) = k`. -/
def cylCode (i j k : ℕ) : ZFSet.{u} :=
  {ZFSet.pair ∅ (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i) (ZFSet.pair (zfNat j) (zfNat k))))}

/-- `cylCode i j k ∈ V`. -/
theorem cylCode_mem (i j k : ℕ) : cylCode.{u} i j k ∈ V := by
  have hn (m : ℕ) : zfNat.{u} m ∈ V := trans omega_mem (zfNat_mem_omega m)
  exact singleton_mem (pair_mem (empty_mem V)
    (pair_mem (hn 2) (pair_mem (hn i) (pair_mem (hn j) (hn k)))))

/-- `cylCode i j k` evaluates to `cylSetOn U (zfNat i) (zfNat j) (zfNat k)`. -/
theorem hasEval_cylCode {U : ZFSet.{u}} {n i : ℕ} (hU : U ∈ V) (hi : i < n) (j k : ℕ) :
    HasEval V U (zfNat n) (cylCode i j k) (cylSetOn U (zfNat i) (zfNat j) (zfNat k)) := by
  have hn (m : ℕ) : zfNat.{u} m ∈ V := trans omega_mem (zfNat_mem_omega m)
  have hsub : cylCode.{u} i j k ⊆ codeBase (zfNat n) := fun _ hz ↦ by
    obtain rfl := ZFSet.mem_singleton.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs, ZFSet.mem_union.mpr (.inr
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
          ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr hi,
            ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j, zfNat_mem_omega k⟩⟩⟩,
        zfNat i, zfNat_mem_iff.mpr hi, zfNat j, zfNat_mem_omega j,
        zfNat k, zfNat_mem_omega k, rfl⟩))⟩
  have hdet : IsDetCode (cylCode.{u} i j k) := fun _ _ _ h1 h2 ↦
    (ZFSet.pair_inj.mp ((ZFSet.mem_singleton.mp h1).trans (ZFSet.mem_singleton.mp h2).symm)).2
  let A := cylSetOn U (zfNat i) (zfNat j) (zfNat k)
  let E := ({ZFSet.pair (∅ : ZFSet.{u}) A} : ZFSet.{u})
  let r := ({ZFSet.pair (∅ : ZFSet.{u}) (zfNat 0)} : ZFSet.{u})
  have hfun (v : ZFSet.{u}) : IsFunction ({ZFSet.pair (∅ : ZFSet.{u}) v} : ZFSet.{u}) :=
    ⟨fun _ h ↦ ⟨∅, v, ZFSet.mem_singleton.mp h⟩,
     fun _ _ _ h1 h2 ↦ (ZFSet.pair_inj.mp
       ((ZFSet.mem_singleton.mp h1).trans (ZFSet.mem_singleton.mp h2).symm)).2⟩
  have hdom : dom r = dom E := ZFSet.ext fun _ ↦ by
    simp only [mem_dom, E, r, ZFSet.mem_singleton]
    exact ⟨fun ⟨_, h⟩ ↦ ⟨A, congrArg (fun p ↦ ZFSet.pair p A) (ZFSet.pair_inj.mp h).1⟩,
      fun ⟨_, h⟩ ↦ ⟨zfNat 0, congrArg (fun p ↦ ZFSet.pair p (zfNat 0)) (ZFSet.pair_inj.mp h).1⟩⟩
  refine ⟨hsub, hdet, E, singleton_mem (pair_mem (empty_mem V)
      (cylSetOn_mem hU (hn i) (hn j) (hn k))),
    zfNat 1, hn 1, r, singleton_mem (pair_mem (empty_mem V) (empty_mem V)),
    ⟨(ZFSet.isOrdinal_iff_forall_mem_isTransitive.mpr
        ⟨fun x hx y hy ↦ by
            have : x = ∅ := by simpa [zfNat] using hx
            exact (ZFSet.notMem_empty y (this ▸ hy)).elim,
         fun x hx y z _ ↦ by
            have : x = ∅ := by simpa [zfNat] using hx
            exact (ZFSet.notMem_empty y (this ▸ by assumption)).elim⟩),
      hfun A, hfun (zfNat 0), hdom,
      fun s hs ↦ by
        obtain ⟨_, hy⟩ := mem_dom.mp hs
        have hse : s = ∅ := (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).1
        subst hse; rw [apply_eq_of_mem (hfun (zfNat 0)) (ZFSet.mem_singleton.mpr rfl)]
        exact zfNat_mem_iff.mpr (by decide : 0 < 1),
      fun s hs ↦ by
        obtain ⟨_, hy⟩ := mem_dom.mp hs
        have hse : s = ∅ := (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).1
        subst hse
        exact .inl ⟨zfNat i, zfNat_mem_iff.mpr hi, zfNat j, zfNat_mem_omega j,
          zfNat k, zfNat_mem_omega k, ZFSet.mem_singleton.mpr rfl,
          apply_eq_of_mem (hfun A) (ZFSet.mem_singleton.mpr rfl)⟩⟩,
    mem_dom.mpr ⟨A, ZFSet.mem_singleton.mpr rfl⟩,
    apply_eq_of_mem (hfun A) (ZFSet.mem_singleton.mpr rfl)⟩

/-- `evalCodeOn` on `cylCode i j k`. -/
theorem evalCodeOn_cylCode {U : ZFSet.{u}} {n i : ℕ} (hU : U ∈ V) (hi : i < n) (j k : ℕ) :
    evalCodeOn U (zfNat n) (cylCode i j k) = cylSetOn U (zfNat i) (zfNat j) (zfNat k) :=
  evalCodeOn_of_hasEval (hasEval_cylCode hU hi j k)

/-- Shift every node of a code `C` by prepending `k` (codomain `ran C`). -/
def shiftCode (k C : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun s' lbl ↦ ∃ s ∈ finSeqs ZFSet.omega.{u},
    s' = consSeq k s ∧ ZFSet.pair s lbl ∈ C)
    (finSeqs ZFSet.omega.{u}) (ran C)

/-- `shiftCode k C ∈ V` when `k, C ∈ V`. -/
theorem shiftCode_mem {k C : ZFSet.{u}} (hk : k ∈ V) (hC : C ∈ V) : shiftCode k C ∈ V := by
  have hfs := finSeqs_mem_of_mem (M := V) omega_mem
  have hd : Definable2 V fun s' lbl ↦ ∃ s ∈ finSeqs ZFSet.omega.{u},
      s' = consSeq k s ∧ ZFSet.pair s lbl ∈ C :=
    (DefinablePred.bex_const TransitiveModel.trans hfs
      (((def_consSeq.reindex fun | 0 => 2 | 1 => 0 | _ => 1).spec hk).and
        (Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty
          hC 0 2).toDefinable)).of_iff fun _ _ ↦ by
      simp only [Function.comp_def, envCons_zero, envCons_succ]
  exact pairSep_mem hd hfs (ran_mem hC)

/-- Membership in `shiftCode k C`. -/
theorem mem_shiftCode {k C s' lbl : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u}) :
    ZFSet.pair s' lbl ∈ shiftCode k C ↔
      ∃ s ∈ finSeqs ZFSet.omega.{u}, s' = consSeq k s ∧ ZFSet.pair s lbl ∈ C := by
  rw [shiftCode, ZFSet.mem_pairSep]
  refine ⟨fun ⟨_, _, _, _, he, s, hs, hcs, hm⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact ⟨s, hs, hcs, hm⟩,
    fun ⟨s, hs, hcs, hm⟩ ↦ ⟨s', hcs ▸ consSeq_mem_finSeqs hs hk, lbl, mem_ran.mpr ⟨s, hm⟩,
      rfl, s, hs, hcs, hm⟩⟩

/-- `shiftCode k C ⊆ codeBase l` when `C ⊆ codeBase l`. -/
theorem shiftCode_sub_codeBase {k C l : ZFSet.{u}}
    (hC : C ⊆ codeBase l) : shiftCode k C ⊆ codeBase l := fun _ hz ↦ by
  obtain ⟨_, hs', _, _, rfl, _, -, rfl, hm⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hs', (ZFSet.pair_mem_prod.mp (hC hm)).2⟩

/-! ### 2. Shifted valuation graph helper -/

/-- Shifted graph `{ (∅, v) } ∪ { (consSeq k s, apply X s) | s ∈ dom X }`. -/
def shiftGraph (k X v : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair ∅ v)
    (ZFSet.pairSep (fun s' y ↦ ∃ s ∈ dom X, s' = consSeq k s ∧ y = apply X s)
      (finSeqs ZFSet.omega.{u}) (ran X))

/-- `shiftGraph k X v ∈ V` when `k, X, v ∈ V`. -/
theorem shiftGraph_mem {k X v : ZFSet.{u}} (hk : k ∈ V) (hX : X ∈ V) (hv : v ∈ V) :
    shiftGraph k X v ∈ V := by
  have hu : TreePoset.Uniform.{u} fun _ _ ρ ↦ ρ 1 = apply (ρ 2) (ρ 0) := by uform_auto
  have hcons : DefinablePred V fun ρ ↦ ρ 1 = consSeq k (ρ 0) :=
    ((def_consSeq.reindex fun | 0 => 2 | 1 => 0 | _ => 1).spec hk).of_iff fun _ _ ↦ by
      simp only [Function.comp_def, envCons_zero, envCons_succ]
  have happ : DefinablePred V fun ρ ↦ ρ 2 = apply X (ρ 0) :=
    ((uniform_toDefinablePred hu V).reindex fun | 0 => 1 | 1 => 3 | _ => 0).spec hX
      |>.of_iff fun _ _ ↦ by simp only [Function.comp_def, envCons_zero, envCons_succ]
  have hdef : Definable2 V fun s' y ↦ ∃ s ∈ dom X, s' = consSeq k s ∧ y = apply X s :=
    (DefinablePred.bex_const TransitiveModel.trans (dom_mem hX) (hcons.and happ)).of_iff
      fun _ _ ↦ by simp only [envCons_zero, envCons_succ]
  exact insert_mem (pair_mem (empty_mem V) hv)
    (pairSep_mem hdef (finSeqs_mem_of_mem omega_mem) (ran_mem hX))

/-- `shiftGraph` properties: function graph, domain, root and shifted evaluations. -/
theorem shiftGraph_spec {k X v : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u})
    (hXf : IsFunction X) (hXd : ∀ s ∈ dom X, s ∈ finSeqs ZFSet.omega.{u}) :
    IsFunction (shiftGraph k X v) ∧
    (∀ s', s' ∈ dom (shiftGraph k X v) ↔ s' = ∅ ∨ ∃ s ∈ dom X, s' = consSeq k s) ∧
    apply (shiftGraph k X v) ∅ = v ∧
    ∀ s ∈ dom X, apply (shiftGraph k X v) (consSeq k s) = apply X s := by
  have hfn : IsFunction (shiftGraph k X v) :=
    ⟨fun _ hz ↦ by
        rcases ZFSet.mem_insert_iff.mp hz with h | h
        · exact ⟨∅, v, h⟩
        · obtain ⟨s', _, y, _, rfl, -⟩ := ZFSet.mem_pairSep.mp h; exact ⟨s', y, rfl⟩,
     fun _ _ _ h1 h2 ↦ by
       rcases ZFSet.mem_insert_iff.mp h1 with hp1 | hs1
       · rcases ZFSet.mem_insert_iff.mp h2 with hp2 | hs2
         · exact (ZFSet.pair_inj.mp hp1).2.trans (ZFSet.pair_inj.mp hp2).2.symm
         · obtain ⟨_, -, _, -, he, _, -, hcs, -⟩ := ZFSet.mem_pairSep.mp hs2
           have h := (ZFSet.pair_inj.mp he).1.symm.trans (ZFSet.pair_inj.mp hp1).1
           exact (consSeq_ne_empty _ _ (hcs.symm.trans h)).elim
       · rcases ZFSet.mem_insert_iff.mp h2 with hp2 | hs2
         · obtain ⟨_, -, _, -, he, _, -, hcs, -⟩ := ZFSet.mem_pairSep.mp hs1
           have h := (ZFSet.pair_inj.mp he).1.symm.trans (ZFSet.pair_inj.mp hp2).1
           exact (consSeq_ne_empty _ _ (hcs.symm.trans h)).elim
         · obtain ⟨_, -, _, -, he1, t₁, ht₁, hc1, hy1⟩ := ZFSet.mem_pairSep.mp hs1
           obtain ⟨_, -, _, -, he2, t₂, ht₂, hc2, hy2⟩ := ZFSet.mem_pairSep.mp hs2
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
           obtain ⟨-, rfl⟩ := consSeq_inj hk hk (hXd _ ht₁) (hXd _ ht₂) (hc1.symm.trans hc2)
           exact hy1.trans hy2.symm⟩
  refine ⟨hfn, fun s' ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩,
    apply_eq_of_mem hfn (ZFSet.mem_insert _ _), fun s hs ↦ apply_eq_of_mem hfn
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_pairSep.mpr
        ⟨consSeq k s, consSeq_mem_finSeqs (hXd _ hs) hk,
         apply X s, mem_ran.mpr ⟨s, pair_apply_mem hXf hs⟩, rfl, s, hs, rfl, rfl⟩))⟩
  · obtain ⟨_, hy⟩ := mem_dom.mp h
    rcases ZFSet.mem_insert_iff.mp hy with hp | hps
    · exact .inl (ZFSet.pair_inj.mp hp).1
    · obtain ⟨_, -, _, -, he, s, hs, hcs, -⟩ := ZFSet.mem_pairSep.mp hps
      exact .inr ⟨s, hs, (ZFSet.pair_inj.mp he).1.trans hcs⟩
  · rcases h with rfl | ⟨s, hs, rfl⟩
    · exact mem_dom.mpr ⟨v, ZFSet.mem_insert _ _⟩
    · exact mem_dom.mpr ⟨apply X s, ZFSet.mem_insert_of_mem _ (ZFSet.mem_pairSep.mpr
        ⟨consSeq k s, consSeq_mem_finSeqs (hXd _ hs) hk,
          apply X s, mem_ran.mpr ⟨s, pair_apply_mem hXf hs⟩, rfl, s, hs, rfl, rfl⟩)⟩

/-! ### 3. Complement (`negCode`) -/

/-- Code for the complement `U \ A`. -/
def negCode (C : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair ∅ (zfNat 0)) (shiftCode (zfNat 0) C)

/-- `negCode C ∈ V`. -/
theorem negCode_mem {C : ZFSet.{u}} (hC : C ∈ V) : negCode C ∈ V :=
  insert_mem (pair_mem (empty_mem V) (empty_mem V)) (shiftCode_mem (empty_mem V) hC)

/-- `negCode C ⊆ codeBase l` when `C ⊆ codeBase l`. -/
theorem negCode_sub_codeBase {C l : ZFSet.{u}} (hC : C ⊆ codeBase l) :
    negCode C ⊆ codeBase l := fun _ hz ↦
  (ZFSet.mem_insert_iff.mp hz).elim
    (fun h ↦ h ▸ ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs,
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))⟩)
    (fun h ↦ shiftCode_sub_codeBase hC h)

/-- `negCode C` evaluates to `U \ A`. -/
theorem hasEval_negCode {U C A : ZFSet.{u}} {n : ℕ} (hU : U ∈ V)
    (h : HasEval V U (zfNat n) C A) :
    HasEval V U (zfNat n) (negCode C) (U \ A) := by
  have hAU := h.subset_ambient
  obtain ⟨hsub, hdet, E, hEV, α, hαV, r, hrV, he, h0, ha⟩ := h
  have h0w : zfNat.{u} 0 ∈ ZFSet.omega.{u} := zfNat_mem_omega 0
  have hEd : ∀ s ∈ dom E, s ∈ finSeqs ZFSet.omega.{u} := fun _ ↦ dom_eval_sub_finSeqs hsub he
  have hrd : ∀ s ∈ dom r, s ∈ finSeqs ZFSet.omega.{u} := fun _ hs ↦ hEd _ (he.dom_eq ▸ hs)
  obtain ⟨hEf, hEdom, hE0, hEs⟩ := shiftGraph_spec h0w he.eFun hEd (v := U \ A)
  obtain ⟨hrf, hrdom, hr0, hrs⟩ := shiftGraph_spec h0w he.rFun hrd (v := α)
  have hdet' : IsDetCode (negCode C) := fun _ _ _ h1 h2 ↦ by
    rcases ZFSet.mem_insert_iff.mp h1 with hp1 | hs1
    · rcases ZFSet.mem_insert_iff.mp h2 with hp2 | hs2
      · exact (ZFSet.pair_inj.mp hp1).2.trans (ZFSet.pair_inj.mp hp2).2.symm
      · obtain ⟨_, -, heq, -⟩ := (mem_shiftCode h0w).mp hs2
        exact (consSeq_ne_empty _ _ (heq.symm.trans (ZFSet.pair_inj.mp hp1).1)).elim
    · rcases ZFSet.mem_insert_iff.mp h2 with hp2 | hs2
      · obtain ⟨_, -, heq, -⟩ := (mem_shiftCode h0w).mp hs1
        exact (consSeq_ne_empty _ _ (heq.symm.trans (ZFSet.pair_inj.mp hp2).1)).elim
      · obtain ⟨_, ht₁, he₁, hm₁⟩ := (mem_shiftCode h0w).mp hs1
        obtain ⟨_, ht₂, he₂, hm₂⟩ := (mem_shiftCode h0w).mp hs2
        obtain ⟨-, rfl⟩ := consSeq_inj h0w h0w ht₁ ht₂ (he₁.symm.trans he₂)
        exact hdet _ _ _ hm₁ hm₂
  refine ⟨negCode_sub_codeBase hsub, hdet',
    shiftGraph (zfNat 0) E (U \ A),
    shiftGraph_mem (empty_mem V) hEV (sdiff_mem hU (ha ▸ apply_mem hEV (empty_mem V))),
    insert α α, insert_mem hαV hαV,
    shiftGraph (zfNat 0) r α, shiftGraph_mem (empty_mem V) hrV hαV,
    ⟨ZFSet.isOrdinal_iff_forall_mem_isTransitive.mpr
        ⟨fun x hx y hy ↦ by
            rcases ZFSet.mem_insert_iff.mp hx with rfl | hα
            · exact ZFSet.mem_insert_of_mem _ hy
            · exact ZFSet.mem_insert_of_mem _ (he.ord.isTransitive x hα hy),
         fun x hx y h1 z h2 ↦ by
            rcases ZFSet.mem_insert_iff.mp hx with rfl | hα
            · exact he.ord.isTransitive y h1 h2
            · exact (he.ord.mem hα).isTransitive y h1 h2⟩,
      hEf, hrf, ZFSet.ext fun s' ↦ by rw [hrdom, hEdom, he.dom_eq],
      fun s' hs' ↦ by
        rcases (hEdom s').mp hs' with rfl | ⟨t, ht, rfl⟩
        · rw [hr0]; exact ZFSet.mem_insert _ _
        · rw [hrs t (he.dom_eq.symm ▸ ht)]; exact ZFSet.mem_insert_of_mem _ (he.rank_mem t ht),
      fun s' hs' ↦ by
        rcases (hEdom s').mp hs' with rfl | ⟨t, ht, rfl⟩
        · refine .inr (.inl ⟨ZFSet.mem_insert _ _, ?_, ?_, ?_⟩)
          · rw [← consSeq_empty_eq_snocSeq]; exact (hEdom _).mpr (.inr ⟨∅, h0, rfl⟩)
          · rw [← consSeq_empty_eq_snocSeq, hrs ∅ (he.dom_eq.symm ▸ h0), hr0]
            exact he.rank_mem ∅ h0
          · rw [hE0, ← consSeq_empty_eq_snocSeq, hEs ∅ h0, ha]
        · have htf := hEd t ht
          have hsh {lbl : ZFSet.{u}} (hc : ZFSet.pair t lbl ∈ C) :
              ZFSet.pair (consSeq (zfNat 0) t) lbl ∈ negCode C :=
            ZFSet.mem_insert_of_mem _ ((mem_shiftCode h0w).mpr ⟨t, htf, rfl, hc⟩)
          rcases he.node t ht with ⟨i, hi, j, hj, k, hk, hc, hEt⟩ |
            ⟨hc, hdn, hrn, hEt⟩ | ⟨hc, hdn, hEt⟩
          · exact .inl ⟨i, hi, j, hj, k, hk, hsh hc, by rwa [hEs t ht]⟩
          · exact .inr (.inl ⟨hsh hc, by
                rw [← consSeq_snocSeq htf h0w h0w]; exact (hEdom _).mpr (.inr ⟨_, hdn, rfl⟩),
              by rw [← consSeq_snocSeq htf h0w h0w,
                  hrs (snocSeq t (zfNat 0)) (he.dom_eq.symm ▸ hdn),
                  hrs t (he.dom_eq.symm ▸ ht)]; exact hrn,
              by rw [hEs t ht, ← consSeq_snocSeq htf h0w h0w,
                  hEs (snocSeq t (zfNat 0)) hdn, hEt]⟩)
          · exact .inr (.inr ⟨hsh hc, fun k hk ↦ by
                rw [← consSeq_snocSeq htf h0w hk]
                exact ⟨(hEdom _).mpr (.inr ⟨_, (hdn k hk).1, rfl⟩), by
                  rw [hrs (snocSeq t k) (he.dom_eq.symm ▸ (hdn k hk).1),
                    hrs t (he.dom_eq.symm ▸ ht)]
                  exact (hdn k hk).2⟩,
              by rw [hEs t ht, hEt]; exact ZFSet.ext fun _ ↦ by
                  simp only [ZFSet.mem_sep]
                  exact and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦ by
                    rw [← consSeq_snocSeq htf h0w hk, hEs (snocSeq t k) (hdn k hk).1]⟩)⟩,
    (hEdom ∅).mpr (.inl rfl), hE0⟩

/-- `evalCodeOn` on `negCode C`. -/
theorem evalCodeOn_negCode {U C A : ZFSet.{u}} {n : ℕ} (hU : U ∈ V)
    (h : HasEval V U (zfNat n) C A) :
    evalCodeOn U (zfNat n) (negCode C) = U \ evalCodeOn U (zfNat n) C := by
  rw [evalCodeOn_of_hasEval (hasEval_negCode hU h), evalCodeOn_of_hasEval h]

/-! ### 4. Countable union code (`unionCode`) -/

/-- Countable-union code over an internal sequence `F : ω → Codes`. -/
def unionCode (n : ℕ) (F : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair ∅ (zfNat 1))
    (ZFSet.sep (fun z ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ s ∈ finSeqs ZFSet.omega.{u},
      ∃ lbl ∈ codeLabel (zfNat n),
        z = ZFSet.pair (consSeq k s) lbl ∧ ZFSet.pair s lbl ∈ apply F k)
      (codeBase (zfNat n)))

/-- `unionCode n F ⊆ codeBase (zfNat n)`. -/
theorem unionCode_sub_codeBase (n : ℕ) (F : ZFSet.{u}) :
    unionCode n F ⊆ codeBase (zfNat n) := fun _ hz ↦
  (ZFSet.mem_insert_iff.mp hz).elim
    (fun h ↦ h ▸ ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs,
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))⟩)
    (fun h ↦ ZFSet.sep_subset h)

/-- Membership in `unionCode n F`. -/
theorem mem_unionCode {F w : ZFSet.{u}} {n : ℕ}
    (hsub : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n)) :
    w ∈ unionCode n F ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
      ∃ k ∈ ZFSet.omega.{u}, ∃ t y, ZFSet.pair t y ∈ apply F k ∧
        w = ZFSet.pair (consSeq k t) y := by
  rw [unionCode, ZFSet.mem_insert_iff, ZFSet.mem_sep]
  refine or_congr_right ⟨fun ⟨_, k, hk, t, _, y, _, hw, hty⟩ ↦ ⟨k, hk, t, y, hty, hw⟩, ?_⟩
  rintro ⟨k, hk, t, y, hty, rfl⟩
  obtain ⟨_, ht', _, hy', hp⟩ := ZFSet.mem_prod.mp (hsub k hk hty)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  exact ⟨ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs ht' hk, hy'⟩, k, hk, t, ht', y, hy', rfl, hty⟩

/-- `unionCode n F ∈ V` when `F ∈ V`. -/
theorem unionCode_mem (n : ℕ) {F : ZFSet.{u}} (hF : F ∈ V) : unionCode n F ∈ V := by
  have hT := TransitiveModel.trans (M := V)
  have hfs := finSeqs_mem_of_mem (M := V) omega_mem
  have hcl := codeLabel_mem (V := V) (hT omega_mem (zfNat_mem_omega n))
  have h1 : zfNat.{u} 1 ∈ V := hT omega_mem (zfNat_mem_omega 1)
  have hu : TreePoset.Uniform.{u} fun _ _ ρ ↦ ZFSet.pair (ρ 0) (ρ 1) ∈ apply (ρ 2) (ρ 3) := by
    uform_auto
  have happ_mem : DefinablePred V fun ρ ↦
      ZFSet.pair (ρ 2) (ρ 1) ∈ apply F (ρ 3) :=
    (((uniform_toDefinablePred hu V).reindex
      fun | 0 => 3 | 1 => 2 | 2 => 0 | _ => 4).spec hF).of_iff fun _ _ ↦ by
      simp only [Function.comp_def, envCons_zero, envCons_succ]
  have hd : Definable1 V fun z ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ s ∈ finSeqs ZFSet.omega.{u},
      ∃ lbl ∈ codeLabel (zfNat n), ∃ s' ∈ V, s' = consSeq k s ∧
        z = ZFSet.pair s' lbl ∧ ZFSet.pair s lbl ∈ apply F k :=
    (DefinablePred.bex_const hT omega_mem (DefinablePred.bex_const hT hfs
      (DefinablePred.bex_const hT hcl (DefinablePred.ex
        ((def_consSeq.reindex fun | 0 => 0 | 1 => 3 | _ => 2).and
          ((Delta0Pred.isPair hT TransitiveModel.nonempty 0 1 4).toDefinable.and
            happ_mem)))))).of_iff
      fun _ _ ↦ by simp only [Function.comp_def, envCons_zero, envCons_succ]
  exact insert_mem (pair_mem (empty_mem V) h1)
    (sep_mem_of_definable (hd.of_iff fun _ _ ↦
      ⟨fun ⟨k, hk, s, hs, lbl, hlbl, _, _, rfl, hz, hm⟩ ↦ ⟨k, hk, s, hs, lbl, hlbl, hz, hm⟩,
       fun ⟨k, hk, s, hs, lbl, hlbl, hz, hm⟩ ↦
        ⟨k, hk, s, hs, lbl, hlbl, consSeq k s, consSeq_mem (hT omega_mem hk) (hT hfs hs),
          rfl, hz, hm⟩⟩)
      (codeBase_mem (hT omega_mem (zfNat_mem_omega n))))

/-- Determinism of `unionCode n F`. -/
theorem isDetCode_unionCode {F : ZFSet.{u}} {n : ℕ}
    (hsub : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n))
    (hdet : ∀ k ∈ ZFSet.omega.{u}, IsDetCode (apply F k)) :
    IsDetCode (unionCode n F) := fun _ _ _ h1 h2 ↦ by
  rcases (mem_unionCode hsub).mp h1 with hp1 | ⟨k₁, hk₁, _, _, hm₁, he₁⟩
  · rcases (mem_unionCode hsub).mp h2 with hp2 | ⟨_, -, _, _, _, he₂⟩
    · exact (ZFSet.pair_inj.mp hp1).2.trans (ZFSet.pair_inj.mp hp2).2.symm
    · exact (consSeq_ne_empty _ _
        ((ZFSet.pair_inj.mp he₂).1.symm.trans (ZFSet.pair_inj.mp hp1).1)).elim
  · rcases (mem_unionCode hsub).mp h2 with hp2 | ⟨k₂, hk₂, _, _, hm₂, he₂⟩
    · exact (consSeq_ne_empty _ _
        ((ZFSet.pair_inj.mp he₁).1.symm.trans (ZFSet.pair_inj.mp hp2).1)).elim
    · obtain ⟨hs1, hy1⟩ := ZFSet.pair_inj.mp he₁
      obtain ⟨hs2, hy2⟩ := ZFSet.pair_inj.mp he₂
      obtain ⟨rfl, rfl⟩ := consSeq_inj hk₁ hk₂
        (ZFSet.pair_mem_prod.mp (hsub k₁ hk₁ hm₁)).1
        (ZFSet.pair_mem_prod.mp (hsub k₂ hk₂ hm₂)).1 (hs1.symm.trans hs2)
      exact hy1.trans ((hdet k₁ hk₁ _ _ _ hm₁ hm₂).trans hy2.symm)

end TopologyByExample.Forcing.Boolean.Reading
