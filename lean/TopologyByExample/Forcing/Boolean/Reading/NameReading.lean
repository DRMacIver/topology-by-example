/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Trace
public import TopologyByExample.Forcing.Boolean.Internal
public import TopologyByExample.Forcing.Proper.CountableCover
public import TopologyByExample.Forcing.TreePoset.Poset
public import TopologyByExample.Forcing.FormulaMeta.Tactic
public import TopologyByExample.Forcing.FormulaMeta.Lib

/-!
# Reading ccc forcing names via `ForcingPoset.readRelation`

Ground-model reading of subsets and reals in ccc forcing extensions, built
natively on `ForcingPoset.exists_readRelation` (`Boolean/Trace.lean`) and
`ForcingPoset.completion` (`Boolean/Internal.lean`):

1. `readCoded` / `exists_nice_subset_code` / `exists_nice_subset_rel`: every
   subset `A ⊆ X` in `M[G]` is coded by a ground function `a : X → ctbl M P.P`
   with antichain fibers.
2. `read_countable_subset`: under `HasCCC M P`, every countable subset of a
   ground set `X` in `M[G]` is covered by a countable `B ∈ ctbl M X`.
3. `exists_nice_real_rel`: under `HasCCC M P`, every `f : ω → ω` in `M[G]`
   is read from a countable ground relation `R ⊆ P.P × (ω × ω)` with
   antichain fibers.
4. `realValue` / `realValue_mem_completion` / `realValue_iSup_countable`:
   Boolean value in `P.completion` of a real-name fiber `R_{n,k}`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Boolean.Reading

open TransitiveModel FormulaMeta
open TreePoset (ctbl ctbl_mem mem_ctbl)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- Read a subset of `X` from a ground function `a : X → 𝒫(P.P)` against `G`. -/
def readCoded (X a : ZFSet.{u}) (G : Set ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ p ∈ G, p ∈ apply a x) X

/-- Membership in `readCoded`. -/
theorem mem_readCoded {X a : ZFSet.{u}} {G : Set ZFSet.{u}} {x : ZFSet.{u}} :
    x ∈ readCoded X a G ↔ x ∈ X ∧ ∃ p ∈ G, p ∈ apply a x :=
  ZFSet.mem_sep

/-- Turn a `Uniform` predicate with free vars `[c₁, ...]` into a `DefinablePred`. -/
theorem def1_of_uform {Q : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → Prop}
    (h : TreePoset.Uniform.{u} fun V _ ρ ↦ Q V (ρ 0)) (V : Set ZFSet.{u}) [TransitiveModel V] :
    Definable1 V (Q V) :=
  uniform_toDefinablePred h V

/-- Specialize a 2-ary `Uniform` predicate in its second argument. -/
theorem def1_spec2 {Q : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → Prop}
    (h : TreePoset.Uniform.{u} fun V _ ρ ↦ Q V (ρ 0) (ρ 1)) {V : Set ZFSet.{u}} [TransitiveModel V]
    {c : ZFSet.{u}} (hc : c ∈ V) : Definable1 V fun x ↦ Q V x c :=
  ((uniform_toDefinablePred h V).reindex fun | 0 => 1 | _ => 0).spec hc

/-- Specialize a 3-ary `Uniform` predicate in its last two arguments. -/
theorem def1_spec3 {Q : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
    ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (h : TreePoset.Uniform.{u} fun V _ ρ ↦ Q V (ρ 0) (ρ 1) (ρ 2))
    {V : Set ZFSet.{u}} [TransitiveModel V] {b c : ZFSet.{u}} (hb : b ∈ V) (hc : c ∈ V) :
    Definable1 V fun x ↦ Q V x b c :=
  (((uniform_toDefinablePred h V).reindex fun | 0 => 2 | 1 => 0 | _ => 1).spec hb).spec hc

/-- Specialize a 3-ary `Uniform` predicate in its last argument. -/
theorem def2_spec3 {Q : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
    ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (h : TreePoset.Uniform.{u} fun V _ ρ ↦ Q V (ρ 0) (ρ 1) (ρ 2))
    {V : Set ZFSet.{u}} [TransitiveModel V] {c : ZFSet.{u}} (hc : c ∈ V) :
    Definable2 V fun x y ↦ Q V x y c :=
  (((uniform_toDefinablePred h V).reindex fun | 0 => 1 | 1 => 2 | _ => 0).spec hc).of_iff
    fun _ _ ↦ by simp only [Function.comp_def, envCons_zero, envCons_succ]

/-- Specialize a 4-ary `Uniform` predicate in its last three arguments. -/
theorem def1_spec4 {Q : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
    ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (h : TreePoset.Uniform.{u} fun V _ ρ ↦ Q V (ρ 0) (ρ 1) (ρ 2) (ρ 3))
    {V : Set ZFSet.{u}} [TransitiveModel V] {a b c : ZFSet.{u}}
    (ha : a ∈ V) (hb : b ∈ V) (hc : c ∈ V) :
    Definable1 V fun x ↦ Q V x a b c :=
  ((((uniform_toDefinablePred h V).reindex fun | 0 => 3 | 1 => 0 | 2 => 1 | _ => 2).spec
    ha).spec hb).spec hc |>.of_iff fun _ _ ↦ by
    simp only [Function.comp_def, envCons_zero, envCons_succ]

/-- Definability of compatibility on `P` in `M.carrier`. -/
theorem definable2_compat (P : ForcingPoset M.carrier) : Definable2 M.carrier P.Compat :=
  (P.delta0_compat 0 1).toDefinable

/-- Every subset `A ⊆ X` in a forcing extension is coded by a ground function
`a : X → antichainsIn M.carrier P` and read directly via `readCoded`. -/
theorem exists_nice_subset_code (hG : IsGeneric P G) {X A : ZFSet.{u}}
    (hX : X ∈ M.carrier) (hA : A ∈ (M.extend P hG).carrier) (hAX : A ⊆ X) :
    ∃ a ∈ funsIn M.carrier X (antichainsIn M.carrier P), A = readCoded X a G := by
  obtain ⟨R, hRm, hReq⟩ := ForcingPoset.exists_readRelation hG hX hA
  have hT := TransitiveModel.trans (M := M.carrier)
  have hN := TransitiveModel.nonempty (M := M.carrier)
  let At (p x : ZFSet.{u}) := p ∈ P.P ∧ ∃ q ∈ P.P, P.Le p q ∧ ZFSet.pair q x ∈ R
  have hAt_def : Definable2 M.carrier At :=
    ((Delta0Pred.mem_const P.P_mem 0).and
      (Delta0Pred.bex_const hT P.P_mem
        ((Delta0Pred.pair_mem_const hT hN P.le_mem 1 0).and
          (Delta0Pred.pair_mem_const hT hN hRm 0 2)))).toDefinable
  have hAt_down : ∀ {p q x}, P.Le q p → At p x → At q x := by
    rintro p q x hqp ⟨_, r, hr, hpr, hrx⟩; exact ⟨hqp.mem_left, r, hr, hqp.trans hpr, hrx⟩
  let Good (x C : ZFSet.{u}) :=
    (∀ p ∈ C, At p x) ∧ ∀ p ∈ P.P, At p x → ∃ q ∈ C, P.Compat p q
  have hGood_def : Definable2 M.carrier Good :=
    ((DefinablePred.ball hT 1 (hAt_def.reindex fun | 0 => 0 | _ => 1)).and
      (DefinablePred.ball_const hT P.P_mem
        ((hAt_def.reindex fun | 0 => 0 | _ => 1).imp
          (DefinablePred.bex hT 2 ((definable2_compat P).reindex fun | 0 => 1 | _ => 0))))).of_iff
      fun _ _ ↦ by simp only [Function.comp_def, envCons_zero, envCons_succ, Good]
  have htot : ∀ x ∈ X, ∃ C ∈ antichainsIn M.carrier P, Good x C := fun x hx ↦ by
    have hAt_x : Definable1 M.carrier (fun p ↦ At p x) :=
      ((hAt_def.reindex fun | 0 => 1 | _ => 0).spec (hT hX hx)).of_iff fun _ _ ↦ by
        simp only [Function.comp_def, envCons_zero, envCons_succ]
    obtain ⟨C, hCa, hCs, hCm⟩ :=
      exists_max_antichain_in_subset P (sep_mem_of_definable hAt_x P.P_mem) ZFSet.sep_subset
    exact ⟨C, hCa, fun _ h ↦ (ZFSet.mem_sep.mp (hCs h)).2,
      fun p hp hAt ↦ hCm p (ZFSet.mem_sep.mpr ⟨hp, hAt⟩)⟩
  obtain ⟨a, ham, haf, hgood⟩ := exists_selector_of_definable hX (antichainsIn_mem P) hGood_def htot
  refine ⟨a, (mem_funsIn hX (antichainsIn_mem P)).mpr ⟨ham, haf⟩, ZFSet.ext fun x ↦ ?_⟩
  rw [mem_readCoded]
  constructor
  · intro hxA
    have hxX : x ∈ X := hAX hxA
    obtain ⟨-, p, hpG, hpR⟩ := (ForcingPoset.mem_readRelation hG.subset).mp
      (by rw [hReq]; exact ZFSet.mem_inter.mpr ⟨hxX, hxA⟩)
    have hAt : At p x := ⟨hG.subset hpG, p, hG.subset hpG, P.le_refl p (hG.subset hpG), hpR⟩
    have hd : Definable1 M.carrier (fun r ↦ ∃ q ∈ apply a x, P.Le r q) :=
      (Delta0Pred.bex_const hT (apply_mem ham (hT hX hxX)) (P.delta0_le 1 0)).toDefinable
    obtain ⟨r, hr, ⟨q, hq, hl⟩, -⟩ := hG.meets_definable_denseBelow hpG hd fun v hv hvp ↦ by
      obtain ⟨q, hq, r, hr, h₁, h₂⟩ := (hgood x hxX).2 v hv (hAt_down hvp hAt)
      exact ⟨r, hr, h₁, q, hq, h₂⟩
    exact ⟨hxX, q, hG.upward hr hl.mem_right hl, hq⟩
  · rintro ⟨hxX, p, hpG, hpa⟩
    obtain ⟨-, q, hqP, hpq, hqR⟩ := (hgood x hxX).1 p hpa
    exact (ZFSet.mem_inter.mp (by
      rw [← hReq]
      exact (ForcingPoset.mem_readRelation hG.subset).mpr ⟨hxX, q, hG.upward hpG hqP hpq, hqR⟩)).2

/-- Under `HasCCC M.carrier P`, every subset `A ⊆ X` in `M[G]` is coded by a
function `a : X → ctbl M.carrier P.P` whose fibers are countable antichains. -/
theorem exists_nice_subset_rel (hc : HasCCC M.carrier P) (hG : IsGeneric P G)
    {X A : ZFSet.{u}} (hX : X ∈ M.carrier) (hA : A ∈ (M.extend P hG).carrier) (hAX : A ⊆ X) :
    ∃ a ∈ funsIn M.carrier X (ctbl M.carrier P.P),
      (∀ x ∈ X, P.IsAntichain (apply a x)) ∧ A = readCoded X a G := by
  obtain ⟨a, ha, rfl⟩ := exists_nice_subset_code hG hX hA hAX
  obtain ⟨ham, haf⟩ := (mem_funsIn hX (antichainsIn_mem P)).mp ha
  refine ⟨a, (mem_funsIn hX (ctbl_mem P.P_mem)).mpr ⟨ham, ⟨fun z hz ↦ ?_, haf.2⟩⟩,
    fun x hx ↦ ((mem_antichainsIn P).mp (apply_mem_codomain haf hx)).2, rfl⟩
  obtain ⟨x, hx, C, hC, rfl⟩ := ZFSet.mem_prod.mp (haf.1 hz)
  obtain ⟨hCm, hCa⟩ := (mem_antichainsIn P).mp hC
  exact ZFSet.pair_mem_prod.mpr ⟨hx, (mem_ctbl P.P_mem).mpr ⟨hCm, hCa.1, hc C hCm hCa⟩⟩

/-- Under `HasCCC M.carrier P`, every countable subset of a ground set `X`
in `M[G]` is covered by a countable ground subset `B ∈ ctbl M.carrier X`. -/
theorem read_countable_subset (hc : HasCCC M.carrier P) (hG : IsGeneric P G)
    {X A : ZFSet.{u}} (hX : X ∈ M.carrier) (hA : A ∈ (M.extend P hG).carrier)
    (hAX : A ⊆ X) (hAc : IsCountableIn (M.extend P hG).carrier A) :
    ∃ B ∈ ctbl M.carrier X, A ⊆ B := by
  obtain ⟨I, hIm, hIc, hAI⟩ :=
    proper_countable_cover M P (isProperIn_of_hasCCC P hc) hG hX hA hAX hAc
  have hB := inter_mem hIm hX
  exact ⟨I ∩ X, (mem_ctbl hX).mpr ⟨hB, fun _ h ↦ (ZFSet.mem_inter.mp h).2,
      isCountableIn_of_subset hB hIm (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hIc⟩,
    fun _ h ↦ ZFSet.mem_inter.mpr ⟨hAI h, hAX h⟩⟩

/-- Under `HasCCC M.carrier P`, every `f : ω → ω` in `M[G]` is read from a
countable ground relation `R ⊆ P.P × (ω × ω)` with antichain fibers. -/
theorem exists_nice_real_rel (hc : HasCCC M.carrier P) (hG : IsGeneric P G)
    {f : ZFSet.{u}} (hf : f ∈ omegaFunsIn (M.extend P hG).carrier) :
    ∃ R ∈ M.carrier, R ⊆ ZFSet.prod P.P (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ∧
      IsCountableIn M.carrier R ∧
      (∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
        P.IsAntichain (ZFSet.sep (fun p ↦ ZFSet.pair p (ZFSet.pair n k) ∈ R) P.P)) ∧
      P.readRelation G (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) R = f := by
  obtain ⟨hfm, hfunc⟩ := mem_omegaFunsIn.mp hf
  have hX : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M.carrier := prod_mem omega_mem omega_mem
  obtain ⟨a, ha, hanti, heq⟩ := exists_nice_subset_rel hc hG hX hfm hfunc.1
  obtain ⟨ham, haf⟩ := (mem_funsIn hX (ctbl_mem P.P_mem)).mp ha
  have hT := TransitiveModel.trans (M := M.carrier)
  have huR : TreePoset.Uniform.{u} fun _ _ ρ ↦
      ∃ p ∈ ρ 1, ∃ x ∈ ρ 2, ρ 0 = ZFSet.pair p x ∧ p ∈ apply (ρ 3) x := by uform_auto
  have hRdef : Definable1 M.carrier fun z ↦ ∃ p ∈ P.P,
      ∃ x ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, z = ZFSet.pair p x ∧ p ∈ apply a x :=
    ((((uniform_toDefinablePred huR M.carrier).reindex fun | 0 => 3 | 1 => 2 | 2 => 1 | _ => 0).spec
      ham).spec hX).spec P.P_mem
  let R := ZFSet.sep (fun z ↦ ∃ p ∈ P.P, ∃ x ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
    z = ZFSet.pair p x ∧ p ∈ apply a x)
    (ZFSet.prod P.P (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))
  have hRm : R ∈ M.carrier := sep_mem_of_definable hRdef (prod_mem P.P_mem hX)
  have hX_cnt : IsCountableIn M.carrier (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) :=
    isCountableIn_prod omega_mem omega_mem
      (hasInjectionIn_of_subset omega_mem fun _ h ↦ h)
      (hasInjectionIn_of_subset omega_mem fun _ h ↦ h)
  have hSdef : Definable2 M.carrier fun S x ↦ S = ZFSet.prod (apply a x) {x} :=
    def2_spec3 (Q := fun _ _ S x f ↦ S = ZFSet.prod (apply f x) {x}) (by uform_auto) ham
  let F := ZFSet.sep (fun S ↦ ∃ x ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
    S = ZFSet.prod (apply a x) {x})
    (powersetIn M.carrier (ZFSet.prod P.P (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})))
  have hFm : F ∈ M.carrier := sep_mem_of_definable
    ((DefinablePred.bex_const hT hX (hSdef.reindex fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ by
      simp only [Function.comp_def, envCons_zero, envCons_succ])
    (powersetIn_mem (prod_mem P.P_mem hX))
  have hFc : IsCountableIn M.carrier F := by
    obtain ⟨s, hsm, hsf, hsR⟩ :=
      exists_selector_of_definable hFm hX hSdef fun _ hS ↦ (ZFSet.mem_sep.mp hS).2
    exact hasInjectionIn_trans hFm hX omega_mem ⟨s, hsm,
      isInjection_of_apply_inj hsf fun S₁ hS₁ S₂ hS₂ h ↦ by rw [hsR S₁ hS₁, hsR S₂ hS₂, h]⟩ hX_cnt
  have hR_cnt : IsCountableIn M.carrier R :=
    isCountableIn_of_subset hRm (sUnion_mem hFm) (fun _ hz ↦ by
        obtain ⟨-, p, _, x, hx, rfl, hpax⟩ := ZFSet.mem_sep.mp hz
        obtain ⟨haxm, haxP, -⟩ := (mem_ctbl P.P_mem).mp (apply_mem_codomain haf hx)
        exact ZFSet.mem_sUnion.mpr ⟨ZFSet.prod (apply a x) {x}, ZFSet.mem_sep.mpr
          ⟨(mem_powersetIn (prod_mem P.P_mem hX)).mpr ⟨prod_mem haxm (singleton_mem (hT hX hx)),
            fun _ hw ↦ let ⟨_, hq, _, hy, he⟩ := ZFSet.mem_prod.mp hw
              he ▸ ZFSet.pair_mem_prod.mpr ⟨haxP hq, (ZFSet.mem_singleton.mp hy).symm ▸ hx⟩⟩,
            x, hx, rfl⟩,
          ZFSet.pair_mem_prod.mpr ⟨hpax, ZFSet.mem_singleton.mpr rfl⟩⟩)
      (isCountableIn_sUnion_of_isCountableIn hFm hFc fun _ hS ↦ by
        obtain ⟨_, x, hx, rfl⟩ := ZFSet.mem_sep.mp hS
        obtain ⟨haxm, -, haxc⟩ := (mem_ctbl P.P_mem).mp (apply_mem_codomain haf hx)
        exact isCountableIn_prod haxm (singleton_mem (hT hX hx)) haxc
          (isCountableIn_singleton (hT hX hx)))
  refine ⟨R, hRm, ZFSet.sep_subset, hR_cnt, fun n hn k hk ↦ ?_, ?_⟩
  · have hsub : ZFSet.sep (fun p ↦ ZFSet.pair p (ZFSet.pair n k) ∈ R) P.P ⊆
        apply a (ZFSet.pair n k) := fun _ hp ↦ by
      obtain ⟨-, _, _, _, _, he, hm⟩ := ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hp).2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact hm
    exact ⟨ZFSet.sep_subset, fun p hp q hq hne hc ↦
      (hanti _ (ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩)).2 p (hsub hp) q (hsub hq) hne hc⟩
  · rw [heq]; ext x
    rw [ForcingPoset.mem_readRelation hG.subset, mem_readCoded]
    refine and_congr_right fun hx ↦ exists_congr fun p ↦ and_congr_right fun hp ↦
      ⟨fun hm ↦ by
          obtain ⟨-, _, _, _, _, he, hmem⟩ := ZFSet.mem_sep.mp hm
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact hmem,
        fun hm ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hG.subset hp, hx⟩,
          p, hG.subset hp, x, hx, rfl, hm⟩⟩

/-- Boolean value in `P.completion` of a real-name fiber `R_{n,k}`. -/
def realValue (P : ForcingPoset M.carrier) (R n k : ZFSet.{u}) : P.Values :=
  P.generatedValue (ZFSet.sep (fun p ↦ ZFSet.pair p (ZFSet.pair n k) ∈ R) P.P)

/-- Every `realValue P R n k` belongs to the internal completion `P.completion`. -/
theorem realValue_mem_completion {R n k : ZFSet.{u}}
    (hR : R ∈ M.carrier) (hn : n ∈ M.carrier) (hk : k ∈ M.carrier) :
    realValue P R n k ∈ P.completion :=
  P.generatedValue_mem (sep_mem_of_definable
    (def1_spec3 (Q := fun _ _ p x r ↦ ZFSet.pair p x ∈ r) (by uform_auto) (pair_mem hn hk) hR)
    P.P_mem)

/-- A condition in fiber `R_{n,k}` lies in `realValue P R n k`. -/
theorem mem_realValue_of_mem {R n k p : ZFSet.{u}} (hp : p ∈ P.P)
    (hmem : ZFSet.pair p (ZFSet.pair n k) ∈ R) :
    P.cond p hp ∈ realValue P R n k :=
  (ForcingPoset.mem_openCode hp).mp (ForcingPoset.openCode_generatedValue P _ ▸
    ForcingPoset.mem_hull.mpr ⟨hp, fun q hq hqp ↦
      ⟨p, ZFSet.mem_sep.mpr ⟨hp, hmem⟩, q, hq, P.le_refl q hq, hqp⟩⟩)

/-- For a countable index set `K`, the join of `realValue` over `K` is countable. -/
theorem realValue_iSup_countable {R n : ZFSet.{u}} {K : Set ZFSet.{u}} (hK : K.Countable) :
    ∃ t ⊆ (fun k ↦ realValue P R n k) '' K, t.Countable ∧
      (⨆ k ∈ K, realValue P R n k) = sSup t :=
  ⟨(fun k ↦ realValue P R n k) '' K, Set.Subset.rfl, hK.image _, by simp [sSup_image]⟩

end TopologyByExample.Forcing.Boolean.Reading
