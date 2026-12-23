/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitReflect
public import TopologyByExample.Forcing.ProperPreservation.Tests
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.Examples.PFADefs
import TopologyByExample.Forcing.Internal.ElementarySeparation
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.Examples.PFADefs

/-!
# Properties of the traces of countable elementary submodels

Suppose that the trace `N ∩ A` of every countable elementary submodel `N` which contains a suitable
parameter has a property given by one formula. Then the parameter is not needed: in the model there
is a closure relation whose closed countable sets are such traces, and by elementarity each
submodel which contains `A` also contains a closure relation with this property. We apply this to
the generic conditions which preserve the sets meeting the rows of a relation.

The closure relation is adapted from the characterisation of proper posets in
`Forcing/Examples/PFADefs`, which was written by Gemini and Antigravity (Google's AI models).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N A c : ZFSet.{u}}

private theorem mem_of_pair {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ V) : a ∈ V ∧ b ∈ V := by
  have h1 : ({a, b} : ZFSet.{u}) ∈ V := TransitiveModel.trans h (ZFSet.mem_pair.mpr (.inr rfl))
  exact ⟨TransitiveModel.trans h1 (ZFSet.mem_pair.mpr (.inl rfl)),
    TransitiveModel.trans h1 (ZFSet.mem_pair.mpr (.inr rfl))⟩

private theorem pair_mem_pairSep {R : ZFSet.{u} → ZFSet.{u} → Prop} {A B a b : ZFSet.{u}} :
    ZFSet.pair a b ∈ ZFSet.pairSep R A B ↔ a ∈ A ∧ b ∈ B ∧ R a b := by
  rw [ZFSet.mem_pairSep]
  refine ⟨?_, fun ⟨ha, hb, h⟩ ↦ ⟨a, ha, b, hb, rfl, h⟩⟩
  rintro ⟨x, hx, y, hy, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨hx, hy, h⟩

/-- The countable subsets of `A` closed under a suitable relation are traces of submodels. -/
private theorem exists_closure (hA : A ∈ V) (hc : c ∈ V) :
    ∃ g ∈ V, g ⊆ ZFSet.prod (finSeqs A) A ∧
      (∀ s ∈ finSeqs A, IsCountableIn V (ZFSet.sep (fun y ↦ ZFSet.pair s y ∈ g) A)) ∧
      ∀ X ∈ V, X ⊆ A → IsCountableIn V X → (∀ s ∈ finSeqs X, ∀ y, ZFSet.pair s y ∈ g → y ∈ X) →
        ∃ θ N, Model V θ N ∧ c ∈ N ∧ N ∩ A = X := by
  obtain ⟨θ, hθ, hr, h1, hp⟩ := exists_regular_uncountable_cardinal_with (upair_mem hA hc)
  have htr := heredCardLtIn_isTransitive hθ hr.1
  have hAH := htr _ hp (ZFSet.mem_pair.mpr (.inl rfl))
  have hcH := htr _ hp (ZFSet.mem_pair.mpr (.inr rfl))
  let H := heredCardLtIn V θ
  have hH : H ∈ V := heredCardLtIn_mem hθ
  obtain ⟨R, hR, hwo⟩ := exists_strictWellOrder_mem hH
  have hB : ({c} : ZFSet.{u}) ∈ V := singleton_mem hc
  have hBH : ({c} : ZFSet.{u}) ⊆ H := fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hcH
  have hF : finSeqs A ∈ V := finSeqs_mem_of_mem hA
  have hsub (x : ZFSet.{u}) (h : x ∈ V) : ran x ∪ {c} ∈ V := union_mem (ran_mem h) hB
  have hS : DefinablePred V (fun ρ ↦ ρ 1 ∈ skolemHull H R (ran (ρ 0) ∪ {c})) := by
    have h1 := definable2_skolemHull (M := V) hH hR
    have h2 : DefinablePred V (fun ρ ↦ ∃ U ∈ V, (∀ z ∈ V, z ∈ U ↔ (∃ i ∈ V,
        ZFSet.pair i z ∈ ρ 0) ∨ z = c) ∧ ∃ K ∈ V, K = skolemHull H R U ∧ ρ 1 ∈ K) := by
      zfdef [h1]
    refine h2.of_iff fun ρ hρ ↦ ⟨?_, fun h ↦ ⟨_, hsub _ (hρ 0), fun z hz ↦ ?_, _,
      skolemHull_mem_general hH hR (hsub _ (hρ 0)), rfl, h⟩⟩
    · rintro ⟨U, hU, h, _, -, rfl, h'⟩
      convert h' using 2
      ext z
      rw [ZFSet.mem_union, ZFSet.mem_singleton, mem_ran]
      constructor
      · intro hz
        have hzV : z ∈ V := hz.elim (fun ⟨i, hi⟩ ↦ (mem_of_pair (trans (hρ 0) hi)).2)
          fun h ↦ h ▸ hc
        exact (h z hzV).mpr (hz.imp_left fun ⟨i, hi⟩ ↦
          ⟨i, (mem_of_pair (trans (hρ 0) hi)).1, hi⟩)
      · intro hz
        exact ((h z (trans hU hz)).mp hz).imp_left fun ⟨i, _, hi⟩ ↦ ⟨i, hi⟩
    · rw [ZFSet.mem_union, ZFSet.mem_singleton, mem_ran]
      exact or_congr_left ⟨fun ⟨i, hi⟩ ↦ ⟨i, (mem_of_pair (trans (hρ 0) hi)).1, hi⟩,
        fun ⟨i, _, hi⟩ ↦ ⟨i, hi⟩⟩
  let g := ZFSet.pairSep (fun s y ↦ y ∈ skolemHull H R (ran s ∪ {c})) (finSeqs A) A
  have hg {s y : ZFSet.{u}} : ZFSet.pair s y ∈ g ↔ s ∈ finSeqs A ∧ y ∈ A ∧
      y ∈ skolemHull H R (ran s ∪ {c}) := pair_mem_pairSep
  have hgV : g ∈ V := pairSep_mem (hS.of_iff fun _ _ ↦ Iff.rfl) hF hA
  refine ⟨g, hgV, fun z hz ↦ ?_, fun s hs ↦ ?_, fun X hX hXA hXc hcl ↦ ?_⟩
  · obtain ⟨s, hs, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hs, hy⟩
  · have hsV := trans hF hs
    obtain ⟨n, hn, hsf⟩ := mem_finSeqs.mp hs
    have hrs : ran s ⊆ H := fun y hy ↦ by
      obtain ⟨i, hi⟩ := mem_ran.mp hy
      exact htr _ hAH (ZFSet.pair_mem_prod.mp (hsf.1 hi)).2
    have hrc : IsCountableIn V (ran s) := countable_ran_of_isFunction hsV
      (isFunction_of_isFunc hsf) ((dom_eq_of_isFunc hsf).symm ▸
        hasInjectionIn_of_subset (trans omega_mem hn) (isOrdinal_omega.isTransitive _ hn))
    refine isCountableIn_of_subset
      (sep_mem_of_definable (by zfdef) hA)
      (skolemHull_mem_general hH hR (hsub _ hsV)) (fun y hy ↦ (hg.mp (ZFSet.mem_sep.mp hy).2).2.2)
      (isCountableIn_skolemHull hH hR (hsub _ hsV) (fun y hy ↦ ?_) hwo
        (isCountableIn_union (ran_mem hsV) hB hrc (isCountableIn_singleton hc)))
    exact (ZFSet.mem_union.mp hy).elim (hrs ·) (hBH ·)
  · have hXH : X ⊆ H := fun x hx ↦ htr _ hAH (hXA hx)
    have hXB : X ∪ {c} ∈ V := union_mem hX hB
    have hXBH : X ∪ {c} ⊆ H := fun y hy ↦ (ZFSet.mem_union.mp hy).elim (hXH ·) (hBH ·)
    have hsk := skolemHull_subset_base (R := R) hXBH
    refine ⟨θ, skolemHull H R (X ∪ {c}), ⟨hθ, hr, h1, skolemHull_mem_general hH hR hXB,
      isCountableIn_skolemHull hH hR hXB hXBH hwo
        (isCountableIn_union hX hB hXc (isCountableIn_singleton hc)),
      skolemHull_subset_ambient, fun φ ρ hρ ↦ skolemHull_realize_iff hwo φ ρ hρ⟩,
      hsk (ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl))), ZFSet.ext fun z ↦ ?_⟩
    rw [ZFSet.mem_inter]
    refine ⟨fun ⟨hz, hzA⟩ ↦ ?_, fun hz ↦ ⟨hsk (ZFSet.mem_union.mpr (.inl hz)), hXA hz⟩⟩
    obtain ⟨s, hs, hzs⟩ := skolemHull_finite_char hXH hBH z hz
    obtain ⟨n, hn, hsf⟩ := mem_finSeqs.mp hs
    refine hcl s hs z (hg.mpr ⟨mem_finSeqs.mpr ⟨n, hn, fun x hx ↦ ?_, hsf.2⟩, hzA, hzs⟩)
    obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hx)
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hXA hy⟩

/-- The closed countable subsets of `A` have the property `R`. The variables are the relation, the
set of finite sequences, `A`, `ω` and the parameters of `R`. -/
private def Closing (R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) (T : Set ZFSet.{u})
    (ρ : ℕ → ZFSet.{u}) : Prop :=
  (∀ s ∈ ρ 1, ∀ Y ∈ T, Y ⊆ ρ 2 → (∀ y ∈ Y, ZFSet.pair s y ∈ ρ 0) →
    ∃ f ∈ T, IsInjection Y (ρ 3) f) ∧
  ∀ X ∈ T, X ⊆ ρ 2 → (∃ f ∈ T, IsInjection X (ρ 3) f) →
    (∀ s ∈ ρ 1, (∀ p ∈ s, ∃ i ∈ ρ 3, ∃ x ∈ X, p = ZFSet.pair i x) →
      ∀ y ∈ ρ 2, ZFSet.pair s y ∈ ρ 0 → y ∈ X) → R T (envCons X fun i ↦ ρ (i + 4))

private theorem pure_closing {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hR : PureFormula R) :
    PureFormula (Closing R) := by
  have hi (a w f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsInjection (ρ a) (ρ w) (ρ f)) :=
    ((PureDelta0.isFunc a w f).and (.ball a (.ball (a + 1) (.ball (w + 2)
      ((PureDelta0.pair_mem 2 0 (f + 3)).imp ((PureDelta0.pair_mem 1 0 (f + 3)).imp
        (PureDelta0.eq 2 1))))))).of_iff fun _ ↦ Iff.rfl
  have hR' : PureFormula (fun T ρ ↦ R T (envCons (ρ 0) fun i ↦ ρ (i + 5))) := by
    refine (hR.reindex (fun | 0 => 0 | i + 1 => i + 5)).of_iff fun T _ ρ _ ↦ ?_
    apply iff_of_eq
    congr 1
    funext i
    cases i <;> rfl
  exact (PureFormula.ball 1 (PureFormula.all ((PureDelta0.subset 0 4).toPureFormula.imp
    ((PureDelta0.ball 0 (PureDelta0.pair_mem 2 0 3)).toPureFormula.imp
      (PureFormula.ex (hi 1 6 0).toPureFormula))))).and (PureFormula.all
        ((PureDelta0.subset 0 3).toPureFormula.imp ((PureFormula.ex (hi 1 5 0).toPureFormula).imp
          ((PureDelta0.ball 2 ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 3
            (PureDelta0.isPair 1 0 2)))).imp (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 3).imp
              (PureDelta0.mem 0 2))))).toPureFormula.imp hR'))))

/-- **Removing a parameter.** Let `R` be given by a formula. If the traces on `A` of the countable
elementary submodels which contain the parameter `c` satisfy `R`, then so do the traces of all
countable elementary submodels which contain `A` and the parameters of `R`. -/
theorem trace_of_param {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hR : PureFormula R)
    (hm : Model V θ N) (hA : A ∈ N) {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ N)
    (hdown : ∀ Y ∈ V, R V (envCons Y ρ) →
      R {z | z ∈ heredCardLtIn V θ} (envCons Y ρ)) (hc : c ∈ V)
    (h : ∀ θ N, Model V θ N → c ∈ N → R V (envCons (N ∩ A) ρ)) :
    R {z | z ∈ heredCardLtIn V θ} (envCons (N ∩ A) ρ) := by
  have hr := hm.regular
  have hel := hm.elem.2.2
  have htr := heredCardLtIn_isTransitive hm.mem hr.1
  have hAV := hm.trans hA
  have hωN := elemSubmodel_omega_mem hm.mem hr hm.omega hel ⟨_, hA⟩
  have hFN : finSeqs A ∈ N := elemSubmodel_finSeqs_mem hm.mem hr hm.omega hel hA hωN
  have hV {x : ZFSet.{u}} (hx : x ∈ heredCardLtIn V θ) : x ∈ V :=
    ((mem_heredCardLtIn hm.mem hr.1).mp hx).1
  have hcount {Y : ZFSet.{u}} (hY : Y ∈ heredCardLtIn V θ) :
      (∃ f ∈ heredCardLtIn V θ, IsInjection Y ZFSet.omega f) ↔ IsCountableIn V Y :=
    ⟨fun ⟨f, hf, h⟩ ↦ ⟨f, hV hf, h⟩, fun ⟨f, hf, h⟩ ↦ ⟨f,
      subset_mem_heredCardLtIn_of_mem hm.mem hr.1 hf
        (prod_mem_heredCardLtIn hm.mem hr hm.omega hY (hel.1 hωN)) h.1.1, h⟩⟩
  obtain ⟨g, hg, hgs, hgc, hgX⟩ := exists_closure hAV hc
  have hgH : g ∈ heredCardLtIn V θ := subset_mem_heredCardLtIn_of_mem hm.mem hr.1 hg
    (prod_mem_heredCardLtIn hm.mem hr hm.omega (hel.1 hFN) (hel.1 hA)) hgs
  let σ : ℕ → ZFSet.{u} := fun | 0 => finSeqs A | 1 => A | 2 => ZFSet.omega | i + 3 => ρ i
  have hσ (i) : σ i ∈ N := by
    rcases i with _ | _ | _ | i <;> [exact hFN; exact hA; exact hωN; exact hρ i]
  obtain ⟨φ, hφ⟩ := pure_closing hR
  have hφ' {g : ZFSet.{u}} (hg : g ∈ heredCardLtIn V θ) :=
    hφ {z | z ∈ heredCardLtIn V θ} (fun _ _ hu hv ↦ htr _ hu hv) (envCons g σ)
      fun i ↦ by cases i <;> [exact hg; exact hel.1 (hσ _)]
  obtain ⟨k, hk, hkc⟩ := elemSubmodel_witness hel hσ ⟨g, hgH, (hφ' hgH).mpr (by
    refine ⟨fun s hs Y hY hYA h ↦ (hcount hY).mpr ?_, fun X hX hXA hXc hcl ↦ ?_⟩
    · change s ∈ finSeqs A at hs
      change Y ⊆ A at hYA
      change ∀ y ∈ Y, ZFSet.pair s y ∈ g at h
      have hsV := trans (hm.trans hFN) hs
      exact isCountableIn_of_subset (hV hY) (sep_mem_of_definable (by zfdef) hAV)
        (fun y hy ↦ ZFSet.mem_sep.mpr ⟨hYA hy, h y hy⟩) (hgc s hs)
    · obtain ⟨θ', N', hm', hcN, rfl⟩ := hgX X (hV hX) hXA ((hcount hX).mp hXc) fun s hs y hy ↦ by
        obtain ⟨hsA, hyA⟩ := ZFSet.pair_mem_prod.mp (hgs hy)
        refine hcl s hsA (fun p hp ↦ ?_) y hyA hy
        obtain ⟨n, hn, hsf⟩ := mem_finSeqs.mp hs
        obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hp)
        exact ⟨i, isOrdinal_omega.isTransitive _ hn hi, x, hx, rfl⟩
      exact hdown _ (hV hX) (h θ' N' hm' hcN))⟩
  obtain ⟨h1, h2⟩ := (hφ' (hel.1 hk)).mp hkc
  have hXV : N ∩ A ∈ V := inter_mem hm.elem.1 hAV
  have hXc : IsCountableIn V (N ∩ A) := isCountableIn_of_subset hXV hm.elem.1
    (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hm.elem.2.1
  have hXH : N ∩ A ∈ heredCardLtIn V θ := subset_mem_heredCardLtIn_of_mem hm.mem hr.1 hXV
    (hel.1 hA) fun _ h ↦ (ZFSet.mem_inter.mp h).2
  refine h2 _ hXH (fun _ h ↦ (ZFSet.mem_inter.mp h).2) ((hcount hXH).mpr hXc)
    fun s hs hsX y hy hsy ↦ ZFSet.mem_inter.mpr ⟨?_, hy⟩
  have hsN : s ∈ N := by
    refine elemSubmodel_finSeq_mem hm.mem hr hm.omega hel ⟨_, hA⟩ ?_
    obtain ⟨n, hn, hsf⟩ := mem_finSeqs.mp hs
    refine mem_finSeqs.mpr ⟨n, hn, fun p hp ↦ ?_, hsf.2⟩
    obtain ⟨i, -, x, hx, rfl⟩ := hsX p hp
    exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp (hsf.1 hp)).1,
      (ZFSet.mem_inter.mp hx).1⟩
  have hY := hm.section_mem hA hk hsN
  exact elemSubmodel_countable_subset hm.mem hr hm.omega hel hY ((hcount (hel.1 hY)).mp
    (h1 s hs _ (hel.1 hY) ZFSet.sep_subset fun y hy ↦ (ZFSet.mem_sep.mp hy).2))
      (ZFSet.mem_sep.mpr ⟨hy, hsy⟩)

section Rows

open RowHitting ProperPreservation
open LaverHitting (choices)

/-- There are conditions which are generic over `X` and preserve the closed sets. -/
private def Rows (T : Set ZFSet.{u}) (X P le e r w : ZFSet.{u}) : Prop :=
  ∀ H ∈ T, H ⊆ w → (∀ i ∈ w, ∀ j ∈ w, ZFSet.pair i j ∈ r → i ∈ H → j ∈ H) →
    (∀ W ∈ X, W ⊆ w → (∀ m ∈ w, ∃ i ∈ W, ZFSet.pair m i ∈ e) → ∃ i ∈ W, i ∈ H) →
    ∀ t ∈ P, t ∈ X → ∃ S ∈ P, ZFSet.pair S t ∈ le ∧
      (∀ E ∈ X, E ⊆ P → (∀ x ∈ P, ∃ y ∈ E, ZFSet.pair y x ∈ le) → ∀ v ∈ P, ZFSet.pair v S ∈ le →
        ∃ a ∈ E, a ∈ X ∧ ∃ z ∈ P, ZFSet.pair z v ∈ le ∧ ZFSet.pair z a ∈ le) ∧
      ∀ D ∈ X, (∀ x ∈ P, ∀ m ∈ w, ∃ i ∈ w, ZFSet.pair m i ∈ e ∧ ∃ a ∈ P, ZFSet.pair a x ∈ le ∧
        ZFSet.pair a i ∈ D) → ∀ v ∈ P, ZFSet.pair v S ∈ le →
          ∃ a ∈ P, (∃ i ∈ H, ZFSet.pair a i ∈ D) ∧
            ∃ z ∈ P, ZFSet.pair z v ∈ le ∧ ZFSet.pair z a ∈ le

private theorem pure_rows : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
    Rows T (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  unfold Rows
  open CanjarIteration in pure_terms

private theorem powerset_mem {P B : ZFSet.{u}} (hm : Model V θ N) (hP : P ∈ V)
    (hpow : powersetIn V P ∈ heredCardLtIn V θ) (hB : B ∈ N) (hi : HasInjectionIn V B P) :
    powersetIn V B ∈ N := by
  have hBV := hm.trans hB
  have hBH := hm.elem.2.2.1 hB
  refine elemSubmodel_powersetIn_mem hm.mem hm.regular hm.elem.2.2 hBV hB
    (mem_heredCardLtIn_of_subset hm.mem hm.regular hm.omega (powersetIn_mem hBV)
      (fun x hx ↦ ?_) ?_)
  · obtain ⟨hx, hxB⟩ := (mem_powersetIn hBV).mp hx
    exact subset_mem_heredCardLtIn_of_mem hm.mem hm.regular.1 hx hBH hxB
  · obtain ⟨h1, k, hk, hki⟩ := (mem_heredCardLtIn hm.mem hm.regular.1).mp hpow
    refine ⟨k, hk, hasInjectionIn_trans (powersetIn_mem hBV) h1 (trans hm.mem hk)
      (hasInjectionIn_powersetIn_of_hasInjectionIn hBV hP hi)
      (hasInjectionIn_trans h1 (tc_mem h1) (trans hm.mem hk)
        (hasInjectionIn_of_subset h1 (subset_tc _)) hki)⟩

private theorem prod_omega {P : ZFSet.{u}} (hP : P ∈ V) (hω : HasInjectionIn V ZFSet.omega P) :
    HasInjectionIn V (ZFSet.prod P ZFSet.omega) P := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hk := cardIn_mem (M := V) hP
  have hc := isCardinalIn_cardIn (M := V) hP
  have h1 := hasInjectionIn_cardIn (M := V) hP
  have h2 := hasInjectionIn_trans hw hP hk hω h1
  have hsub : ZFSet.omega ⊆ cardIn V P := by
    rcases isOrdinal_omega.mem_trichotomous hc.1 with h | h | h
    · exact hc.1.isTransitive _ h
    · exact h.subset
    · exact ((isCardinalIn_alephNatIn (M := V) 0).2 _ h h2).elim
  have h3 : HasInjectionIn V (cardIn V P) P := by
    by_contra h
    obtain ⟨a, ha, h⟩ := exists_mem_hasInjectionIn_of_not_hasInjectionIn hk hc.1 hP h
    exact ZFSet.mem_irrefl a (cardIn_le_of_hasInjectionIn hP (trans hk ha) (hc.1.mem ha) h ha)
  exact hasInjectionIn_trans (prod_mem hP hw) hk hP
    (hasInjectionIn_prod_of_bounds hk hc hsub hP hw h1 (hasInjectionIn_of_subset hw hsub))
    h3

/-- Submodels are closed under products. -/
theorem prod_mem_submodel {a b : ZFSet.{u}} (hm : Model V θ N) (ha : a ∈ N) (hb : b ∈ N) :
    ZFSet.prod a b ∈ N := by
  have htr := heredCardLtIn_isTransitive hm.mem hm.regular.1
  have hel := hm.elem.2.2
  obtain ⟨φ, hφ⟩ := ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.bex 4
    (PureDelta0.isPair 1 0 2)))).and (PureDelta0.ball 1 (PureDelta0.ball 3
      (PureDelta0.pair_mem 1 0 2)))).toPureFormula
  refine elemSubmodel_mem_of_unique_def hel (φ := φ) (ρ := fun | 0 => a | _ => b)
    (fun i ↦ by cases i <;> assumption)
    (prod_mem_heredCardLtIn hm.mem hm.regular hm.omega (hel.1 ha) (hel.1 hb)) fun z hz ↦ ?_
  rw [hφ {z | z ∈ heredCardLtIn V θ} (fun _ _ hu hv ↦ htr _ hu hv) _ (fun i ↦ by
    rcases i with _ | _ | _ <;> [exact hz; exact hel.1 ha; exact hel.1 hb])]
  change ((∀ p ∈ z, ∃ x ∈ a, ∃ y ∈ b, p = ZFSet.pair x y) ∧ ∀ x ∈ a, ∀ y ∈ b,
    ZFSet.pair x y ∈ z) ↔ z = ZFSet.prod a b
  constructor
  · refine fun ⟨h1, h2⟩ ↦ ZFSet.ext fun p ↦ ZFSet.mem_prod.trans ⟨?_, h1 p⟩ |>.symm
    rintro ⟨x, hx, y, hy, rfl⟩
    exact h2 x hx y hy
  · rintro rfl
    exact ⟨fun p hp ↦ ZFSet.mem_prod.mp hp, fun x hx y hy ↦ ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩⟩

/-- **Preservation with a parameter.** For an infinite poset, the preservation property for the
closed sets follows from its case for the submodels which contain a given parameter. -/
theorem rowPreservingOn_of_param {Q : ForcingPoset V} {e r : ZFSet.{u}}
    (hω : HasInjectionIn V ZFSet.omega Q.P) (hc : c ∈ V)
    (h : ∀ θ N, Model V θ N → c ∈ N → Q.P ∈ N → Q.le ∈ N → e ∈ N → r ∈ N →
      ∀ H ∈ V, ClosedUnder r H → (∀ W ∈ N, MeetsSet e W → ∃ i ∈ W, i ∈ H) → ∀ t ∈ N, t ∈ Q.P →
        ∃ S, Q.Le S t ∧ IsNGenericIn V Q N S ∧
          ∀ D ∈ N, SetTable Q e D → IsPredenseBelow Q (choices Q D H) S) :
    RowPreservingOn V Q e r := by
  intro H hH hHc θ N t hθ hreg h1 hpow hN hP hle he hr _ hit ht htP
  have hm : Model V θ N := ⟨hθ, hreg, h1, hN⟩
  have hV {x : ZFSet.{u}} (hx : x ∈ N) : x ∈ V := hm.trans hx
  have hωN := elemSubmodel_omega_mem hθ hreg hm.omega hN.2.2 ⟨_, hP⟩
  have hω' : ZFSet.omega.{u} ∈ V := omega_mem
  have hPV := Q.P_mem
  have hpr := prod_mem hPV hω'
  have hprod := prod_omega Q.P_mem hω
  have hprN : ZFSet.prod Q.P ZFSet.omega ∈ N := prod_mem_submodel hm hP hωN
  let A := Q.P ∪ (powersetIn V Q.P ∪ (powersetIn V ZFSet.omega ∪
    powersetIn V (ZFSet.prod Q.P ZFSet.omega)))
  have hu {x y : ZFSet.{u}} (hx : x ∈ N) (hy : y ∈ N) : x ∪ y ∈ N :=
    elemSubmodel_union_mem hθ hreg hm.omega hN.2.2 hx hy
  have hA : A ∈ N := hu hP (hu (powerset_mem hm hPV hpow hP (hasInjectionIn_refl hPV))
    (hu (powerset_mem hm hPV hpow hωN hω) (powerset_mem hm hPV hpow hprN hprod)))
  have hA1 {x : ZFSet.{u}} (hx : x ∈ Q.P) : x ∈ A := ZFSet.mem_union.mpr (.inl hx)
  have hA2 {x : ZFSet.{u}} (hx : x ∈ V) (hs : x ⊆ Q.P) : x ∈ A :=
    ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl ((mem_powersetIn hPV).mpr ⟨hx, hs⟩))))
  have hA3 {x : ZFSet.{u}} (hx : x ∈ V) (hs : x ⊆ ZFSet.omega) : x ∈ A :=
    ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl
      ((mem_powersetIn hω').mpr ⟨hx, hs⟩))))))
  have hA4 {x : ZFSet.{u}} (hx : x ∈ V) (hs : x ⊆ ZFSet.prod Q.P ZFSet.omega) : x ∈ A :=
    ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr
      ((mem_powersetIn hpr).mpr ⟨hx, hs⟩))))))
  let ρ : ℕ → ZFSet.{u} := fun | 0 => Q.P | 1 => Q.le | 2 => e | 3 => r | _ => ZFSet.omega
  have hρ (i) : ρ i ∈ N := by rcases i with _ | _ | _ | _ | i <;> assumption
  obtain ⟨z, hz, hzN⟩ : ∃ z ∈ V, ∀ θ N, Model V θ N → z ∈ N →
      c ∈ N ∧ Q.P ∈ N ∧ Q.le ∈ N ∧ e ∈ N ∧ r ∈ N := by
    refine ⟨ZFSet.pair c (ZFSet.pair Q.P (ZFSet.pair Q.le (ZFSet.pair e r))), pair_mem hc
      (pair_mem hPV (pair_mem Q.le_mem (pair_mem (hV he) (hV hr)))), fun θ N hm h ↦ ?_⟩
    have hp {x y : ZFSet.{u}} := elemSubmodel_pair_proj_mem (x := x) (y := y) hm.mem hm.regular
      hm.elem.2.2
    exact ⟨(hp h).1, (hp (hp h).2).1, (hp (hp (hp h).2).2).1, hp (hp (hp (hp h).2).2).2⟩
  have hsub : ∀ x ∈ heredCardLtIn V θ, x ∈ V := fun x hx ↦ ((mem_heredCardLtIn hθ hreg.1).mp hx).1
  have key : Rows {z | z ∈ heredCardLtIn V θ} (N ∩ A) Q.P Q.le e r ZFSet.omega := by
    refine trace_of_param pure_rows hm hA hρ (fun Y _ h H hH ↦ h H (hsub H hH)) hz
      fun θ' N' hm' hz' ↦ ?_
    obtain ⟨hc', hP', hle', he', hr'⟩ := hzN θ' N' hm' hz'
    intro H hH hHω hHc hit t htP ht
    have hin {x : ZFSet.{u}} (hx : x ∈ N' ∩ A) : x ∈ N' := (ZFSet.mem_inter.mp hx).1
    obtain ⟨S, hSt, hS, hSD⟩ := h θ' N' hm' hc' hP' hle' he' hr' H hH hHc
      (fun W hW hWe ↦ hit W (ZFSet.mem_inter.mpr ⟨hW, hA3 (hm'.trans hW) hWe.1⟩) hWe.1 hWe.2) t
      (hin ht) htP
    refine ⟨S, hS.1, hSt, fun E hE hEP hEd v _ hv ↦ ?_, fun D hD hDt v _ hv ↦ ?_⟩
    · obtain ⟨a, ha, hc⟩ := hS.2 E (hin hE) hEP hEd v hv
      obtain ⟨ha, haN⟩ := ZFSet.mem_inter.mp ha
      exact ⟨a, ha, ZFSet.mem_inter.mpr ⟨haN, hA1 (hEP ha)⟩, hc⟩
    · obtain ⟨a, ha, hc⟩ := hSD D (hin hD) hDt v hv
      obtain ⟨haP, ha⟩ := ZFSet.mem_sep.mp ha
      exact ⟨a, haP, ha, hc⟩
  have hHH : H ∩ ZFSet.omega ∈ heredCardLtIn V θ := subset_mem_heredCardLtIn_of_mem hθ hreg.1
    (inter_mem hH hω') (hN.2.2.1 hωN) fun _ h ↦ (ZFSet.mem_inter.mp h).2
  obtain ⟨S, hS, hSt, hgen, hSD⟩ := key _ hHH (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
    (fun i hi j hj hij h ↦ ZFSet.mem_inter.mpr ⟨hHc i hi j hj hij (ZFSet.mem_inter.mp h).1, hj⟩)
    (fun W hW hWω hWe ↦ by
      obtain ⟨i, hi, hiH⟩ := hit W (ZFSet.mem_inter.mp hW).1 ⟨hWω, hWe⟩
      exact ⟨i, hi, ZFSet.mem_inter.mpr ⟨hiH, hWω hi⟩⟩) t htP (ZFSet.mem_inter.mpr ⟨ht, hA1 htP⟩)
  refine ⟨S, hSt, ⟨hS, fun E hE hEP hEd v hv ↦ ?_⟩, fun D hD hDt v hv ↦ ?_⟩
  · obtain ⟨a, ha, haN, hc⟩ := hgen E (ZFSet.mem_inter.mpr ⟨hE, hA2 (hV hE) hEP⟩) hEP hEd v
      hv.mem_left hv
    exact ⟨a, ZFSet.mem_inter.mpr ⟨ha, (ZFSet.mem_inter.mp haN).1⟩, hc⟩
  -- Only the part of a table in the product matters.
  have hD' : D ∩ ZFSet.prod Q.P ZFSet.omega ∈ N := by
    refine (?_ : ZFSet.sep (· ∈ ZFSet.prod Q.P ZFSet.omega) D ∈ N)
    exact elemSubmodel_sep_mem_of_pureDelta0 hθ hreg hm.omega hN hD (PureDelta0.mem 0 1)
      [ZFSet.prod Q.P ZFSet.omega] (by simpa using hprN) fun _ _ ↦ Iff.rfl
  obtain ⟨a, haP, ⟨i, hi, hai⟩, hc⟩ := hSD _ (ZFSet.mem_inter.mpr ⟨hD', hA4 (hV hD')
    fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩) (fun x hx m hm ↦ by
      obtain ⟨i, hi, hie, a, ha, hax, hai⟩ := hDt x hx m hm
      exact ⟨i, hi, hie, a, ha, hax, ZFSet.mem_inter.mpr ⟨hai, ZFSet.pair_mem_prod.mpr ⟨ha, hi⟩⟩⟩)
    v hv.mem_left hv
  exact ⟨a, ZFSet.mem_sep.mpr ⟨haP, i, (ZFSet.mem_inter.mp hi).1, (ZFSet.mem_inter.mp hai).1⟩, hc⟩

end Rows

end TopologyByExample.Forcing.ProperIteration
