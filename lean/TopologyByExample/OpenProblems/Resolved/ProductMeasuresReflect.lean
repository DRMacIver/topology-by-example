/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProductMeasuresSlots
public import TopologyByExample.OpenProblems.Resolved.FanReflect
import TopologyByExample.Forcing.Cardinals.Finite

/-!
# Finite control in a Cohen extension

If `κ` carries a normal fine ultrafilter on the small subsets of `λ`, then after adding `κ` Cohen
reals the set `λ` has finite control. For a small set `S` of the ground model let `z_S` be the set
of those `i ∈ S` at whose slot the generic real has the value one. For given `x` and `y` the values
of a function `F` at `(x, z_S)` and `(y, z_S)` are bounded, for a suitable `S`, by the
stable bounds.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.FiniteControl

open Forcing Forcing.TransitiveModel Forcing.CohenSymmetry FanReflection

/-- Finite control inside a transitive model. The function of the definition is replaced by a
total relation `T`, and the finite sets and bounds are given by a total relation `R`. -/
def ControlledIn (N : Set ZFSet.{u}) (L : ZFSet.{u}) : Prop :=
  ∀ T ∈ N, (∀ x ∈ L, ∀ z ∈ N, z ⊆ L → ∃ v ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair x z) v ∈ T) →
    ∃ R ∈ N, (∀ x ∈ L, ∀ k ∈ ZFSet.omega, ∃ E ∈ N, ∃ m ∈ ZFSet.omega, IsFiniteIn N E ∧
        ZFSet.pair (ZFSet.pair x k) (ZFSet.pair E m) ∈ R) ∧
      ∀ x ∈ L, ∀ y ∈ L, ∀ k ∈ ZFSet.omega, ∀ l ∈ ZFSet.omega, ∀ E ∈ N, ∀ E' ∈ N,
        ∀ m ∈ ZFSet.omega, ∀ m' ∈ ZFSet.omega,
        ZFSet.pair (ZFSet.pair x k) (ZFSet.pair E m) ∈ R →
        ZFSet.pair (ZFSet.pair y l) (ZFSet.pair E' m') ∈ R → m ⊆ l →
        ∀ t ∈ N, t ⊆ L → HasInjectionIn N t l →
          (∀ c ∈ N, c ⊆ t → c ⊆ E → HasInjectionIn N c k) → ∀ a ∈ N, a ⊆ t →
          ∃ z ∈ N, z ⊆ L ∧ (∀ i ∈ t, i ∈ z ↔ i ∈ a) ∧
            (∃ v ∈ ZFSet.omega, v ⊆ m ∧ ZFSet.pair (ZFSet.pair x z) v ∈ T) ∧
            ∃ v ∈ ZFSet.omega, v ⊆ m' ∧ ZFSet.pair (ZFSet.pair y z) v ∈ T

section Definability

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem hits_triple_def {P H : ZFSet.{u}} (hP : P ∈ M) (hH : H ∈ M) :
    DefinablePred M (fun ρ ↦
      Hits P H (ρ 0) (ZFSet.pair (ZFSet.pair (ρ 1) (ρ 2)) (ρ 3))) := by
  refine (DefinablePred.ex ((assign_def 0 2 3 4).and
    ((hits_def hP hH).reindex (fun | 0 => 1 | _ => 0)))).of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨d, _, hd, h⟩
    change d = ZFSet.pair (ZFSet.pair (ρ 1) (ρ 2)) (ρ 3) at hd
    subst hd
    exact h
  · exact fun h ↦ ⟨_, pair_mem (pair_mem (hρ 1) (hρ 2)) (hρ 3), rfl, h⟩

/-- A code for a condition with a finite set and a bound. -/
def tuple (r x k E m : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair r (ZFSet.pair (ZFSet.pair x k) (ZFSet.pair E m))

private theorem tuple_def (d r x k E m : ℕ) : DefinablePred M (fun ρ ↦
    ρ d = tuple (ρ r) (ρ x) (ρ k) (ρ E) (ρ m)) := by
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  refine (DefinablePred.ex (DefinablePred.ex
    ((Delta0Pred.isPair ht hn (E + 2) (m + 2) 1).toDefinable.and
      ((assign_def 0 (x + 2) (k + 2) 1).and
        (Delta0Pred.isPair ht hn (r + 2) 0 (d + 2)).toDefinable)))).of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨e, _, c, _, he, hc, hd⟩
    change e = ZFSet.pair (ρ E) (ρ m) at he
    change c = ZFSet.pair (ZFSet.pair (ρ x) (ρ k)) e at hc
    change ρ d = ZFSet.pair (ρ r) c at hd
    rw [hd, hc, he, tuple]
  · intro h
    have he := pair_mem (hρ E) (hρ m)
    exact ⟨_, he, _, pair_mem (pair_mem (hρ x) (hρ k)) he, rfl, rfl, h⟩

end Definability

section Values

variable {N : Set ZFSet.{u}} [TransitiveModel N] {κ lam I Λ g T : ZFSet.{u}}

/-- The generic real has the value one at the slot of `i`. -/
def IsOne (κ Λ g S i : ZFSet.{u}) : Prop :=
  i ∈ S ∧ ∃ ξ ∈ κ, Slot Λ S i ξ ∧ ∃ a ∈ g, ZFSet.pair (ZFSet.pair ξ (zfNat 0)) (zfNat 1) ∈ a

private theorem bit_mem_def (c : ℕ) (ξ a : ℕ) : DefinablePred N (fun ρ ↦
    ZFSet.pair (ZFSet.pair (ρ ξ) (zfNat 0)) (zfNat c) ∈ ρ a) := by
  have hc : zfNat.{u} c ∈ N := trans omega_mem (zfNat_mem_omega c)
  have h0 : zfNat.{u} 0 ∈ N := trans omega_mem (zfNat_mem_omega 0)
  refine (DefinablePred.ex ((((slotBit_def 1 (ξ + 2) 0).spec hc)).and
    (DefinablePred.mem nonempty 0 (a + 1)))).of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨z, _, hz, h⟩
    change z = ZFSet.pair (ZFSet.pair (ρ ξ) (zfNat 0)) (zfNat c) at hz
    subst hz
    exact h
  · exact fun h ↦ ⟨_, pair_mem (pair_mem (hρ ξ) h0) hc, rfl, h⟩

theorem isOne_def (hk : κ ∈ N) (hΛ : Λ ∈ N) (hg : g ∈ N) : Definable2 N (IsOne κ Λ g) :=
  (DefinablePred.mem nonempty 1 0).and (DefinablePred.bex_const trans hk ((slot_def hΛ 1 2 0).and
    (DefinablePred.bex_const trans hg (bit_mem_def 1 1 0))))

/-- Choose the values of a total relation at the sets given by the generic real. -/
theorem exists_values (hk : κ ∈ N) (hl : lam ∈ N) (hI : I ∈ N) (hΛ : Λ ∈ N) (hg : g ∈ N)
    (hT : T ∈ N)
    (h : ∀ x ∈ lam, ∀ z ∈ N, z ⊆ lam → ∃ v ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair x z) v ∈ T) :
    ∃ Φ ∈ N, ZFSet.IsFunc (ZFSet.prod I lam) ZFSet.omega Φ ∧ ∀ S ∈ I, ∀ x ∈ lam,
      ZFSet.pair (ZFSet.pair x (ZFSet.sep (IsOne κ Λ g S) lam)) (apply Φ (ZFSet.pair S x)) ∈ T := by
  have ht := trans (M := N)
  have hn := nonempty (M := N)
  have hone := isOne_def hk hΛ hg
  have hz {S : ZFSet.{u}} (hS : S ∈ I) : ZFSet.sep (IsOne κ Λ g S) lam ∈ N :=
    have hd : Definable1 N (IsOne κ Λ g S) := hone.spec (ht hI hS)
    sep_mem_of_definable hd hl
  let R (p v : ZFSet.{u}) : Prop := ∃ S ∈ I, ∃ x ∈ lam, p = ZFSet.pair S x ∧ ∃ z ∈ N,
    ((∀ i ∈ z, i ∈ lam ∧ IsOne κ Λ g S i) ∧ ∀ i ∈ lam, IsOne κ Λ g S i → i ∈ z) ∧
      ZFSet.pair (ZFSet.pair x z) v ∈ T
  have hR : Definable2 N R := DefinablePred.bex_const ht hI (DefinablePred.bex_const ht hl
    ((Delta0Pred.isPair ht hn 1 0 2).toDefinable.and (DefinablePred.ex
      (((DefinablePred.ball ht 0 ((DefinablePred.mem_const hl 0).and
        (hone.reindex (fun | 0 => 3 | _ => 0)))).and (DefinablePred.ball_const ht hl
          ((hone.reindex (fun | 0 => 3 | _ => 0)).imp (DefinablePred.mem hn 0 1)))).and
            (slot_def hT 1 0 4)))))
  obtain ⟨Φ, hΦ, hΦf, hΦs⟩ := exists_selector_of_definable (prod_mem hI hl) omega_mem hR (by
    intro p hp
    obtain ⟨S, hS, x, hx, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨v, hv, h'⟩ := h x hx _ (hz hS) ZFSet.sep_subset
    exact ⟨v, hv, S, hS, x, hx, rfl, _, hz hS, ⟨fun i hi ↦ ZFSet.mem_sep.mp hi,
      fun i hi hi' ↦ ZFSet.mem_sep.mpr ⟨hi, hi'⟩⟩, h'⟩)
  refine ⟨Φ, hΦ, hΦf, fun S hS x hx ↦ ?_⟩
  obtain ⟨S', _, x', _, hp, z, _, ⟨h1, h2⟩, h'⟩ := hΦs _ (ZFSet.pair_mem_prod.mpr ⟨hS, hx⟩)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  have he : z = ZFSet.sep (IsOne κ Λ g S) lam := ZFSet.ext fun i ↦
    ⟨fun hi ↦ ZFSet.mem_sep.mpr (h1 i hi), fun hi ↦
      h2 i (ZFSet.mem_sep.mp hi).1 (ZFSet.mem_sep.mp hi).2⟩
  exact he ▸ h'

end Values

/-- Finite control of `λ` in the extension by `κ` Cohen reals. -/
theorem controlledIn_extension (M : CTM.{u}) {κ lam U : ZFSet.{u}} (h : Setting M.carrier κ lam U)
    (hc : IsCardinalIn M.carrier κ) (hω : ZFSet.omega ⊆ κ) (hkl : κ ⊆ lam) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier κ h.kappa) G) :
    ControlledIn (M.extend (cohenPoset M.carrier κ h.kappa) hG).carrier lam := by
  classical
  intro T hT hTt
  let P := cohenPoset M.carrier κ h.kappa
  let N := (M.extend P hG).carrier
  let I := pKappaLambdaIn M.carrier κ lam
  let W := finSets M.carrier lam
  have hk : κ ∈ M.carrier := h.kappa
  have hl : lam ∈ M.carrier := h.lambda
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hsub : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have ht := trans (M := M.carrier)
  have hn := nonempty (M := M.carrier)
  have htN := trans (M := N)
  have hnN := nonempty (M := N)
  have hI : I ∈ M.carrier := h.small_mem
  have hW : W ∈ M.carrier := finSets_mem hl
  have hPM : P.P ∈ M.carrier := P.P_mem
  have hle {p q : ZFSet.{u}} : P.Le p q ↔ p ∈ P.P ∧ q ∈ P.P ∧ q ⊆ p := cohenPoset_le_iff hk
  have hup {a q : ZFSet.{u}} (hq : q ∈ G) (ha : a ∈ P.P) (hs : a ⊆ q) : a ∈ G :=
    hG.upward hq ha (hle.mpr ⟨hG.subset hq, ha, hs⟩)
  have hg : genericSet P G ∈ N := genericSet_mem_genericExtension P hG.toIsFilter
  have hgG {a : ZFSet.{u}} : a ∈ genericSet P G ↔ a ∈ G := mem_genericSet hG.subset
  obtain ⟨Λ, hΛM, hΛ⟩ := exists_slots hk hc hω hl
  obtain ⟨Φ, hΦ, hΦf, hΦs⟩ :=
    exists_values (hsub hk) (hsub hl) (hsub hI) (hsub hΛM) hg hT hTt
  -- names for the values
  obtain ⟨H, hH, hHP, hHs⟩ := exists_hits hG (prod_mem (prod_mem hI hl) hw) hΦ
  let D (q S x v : ZFSet.{u}) : Prop := Hits P.P H q (ZFSet.pair (ZFSet.pair S x) v)
  have dD : DefinablePred M.carrier (fun ρ ↦ D (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := hits_triple_def hPM hH
  have hD_true {q S x v : ZFSet.{u}} (hq : q ∈ G) (hS : S ∈ I) (hx : x ∈ lam)
      (hv : v ∈ ZFSet.omega) (hd : D q S x v) : v = apply Φ (ZFSet.pair S x) := by
    obtain ⟨a, ha, haH, haq⟩ := hd
    exact (apply_eq_of_mem (isFunction_of_isFunc hΦf) ((hHs _ (ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hS, hx⟩, hv⟩)).mpr ⟨a, hup hq ha haq, haH⟩)).symm
  -- a condition below which all values are decided
  let Bad (q : ZFSet.{u}) : Prop := ∃ S ∈ I, ∃ x ∈ lam, ∀ q' ∈ P.P, q ⊆ q' →
    ∀ v ∈ ZFSet.omega, ¬D q' S x v
  have dBad : Definable1 M.carrier Bad := DefinablePred.bex_const ht hI
    (DefinablePred.bex_const ht hl (DefinablePred.ball_const ht hPM
      ((Delta0Pred.subset ht hn 3 0).toDefinable.imp (DefinablePred.ball_const ht hw
        (dD.reindex (fun | 0 => 1 | 1 => 3 | 2 => 2 | _ => 0)).not))))
  obtain ⟨p₀, hp₀, havoid⟩ := exists_avoiding hG dBad (by
    rintro q hq ⟨S, hS, x, hx, hb⟩
    have hSx := ZFSet.pair_mem_prod.mpr ⟨hS, hx⟩
    have hv := apply_mem_codomain hΦf hSx
    obtain ⟨a, haG, haH⟩ := (hHs _ (ZFSet.pair_mem_prod.mpr ⟨hSx, hv⟩)).mp (graph hΦf hSx)
    obtain ⟨r, hr, hrq, hra⟩ := hG.directed hq haG
    exact hb r (hG.subset hr) (hle.mp hrq).2.2 _ hv ⟨a, hG.subset haG, haH, (hle.mp hra).2.2⟩)
  have hp₀P : p₀ ∈ P.P := hG.subset hp₀
  have hDec : Deciding M.carrier hk D I lam p₀ := by
    refine ⟨dD, ?_, fun S hS x hx q hq hs ↦ ?_⟩
    · rintro q q' S x v ⟨a, ha, haH, haq⟩ hqq
      exact ⟨a, ha, haH, fun _ hz ↦ hqq (haq hz)⟩
    · by_contra hcon
      push Not at hcon
      exact havoid q hq (hle.mpr ⟨hq, hp₀P, hs⟩) ⟨S, hS, x, hx, hcon⟩
  -- the stable triples whose condition belongs to the generic filter
  have hst := stable_def hk h dD hΛM
  let Q₀ (d : ZFSet.{u}) : Prop := ∃ r ∈ P.P, ∃ x ∈ lam, ∃ k ∈ ZFSet.omega, ∃ E ∈ W,
    ∃ m ∈ ZFSet.omega, d = tuple r x k E m ∧ Stable hk lam U D Λ x k r E m
  have hQ₀ : Definable1 M.carrier Q₀ := DefinablePred.bex_const ht hPM
    (DefinablePred.bex_const ht hl (DefinablePred.bex_const ht hw (DefinablePred.bex_const ht hW
      (DefinablePred.bex_const ht hw ((tuple_def 5 4 3 2 1 0).and
        (hst.reindex (fun | 0 => 3 | 1 => 2 | 2 => 4 | 3 => 1 | _ => 0)))))))
  have hB : ZFSet.prod (ZFSet.prod lam ZFSet.omega) (ZFSet.prod W ZFSet.omega) ∈ M.carrier :=
    prod_mem (prod_mem hl hw) (prod_mem hW hw)
  let St := ZFSet.sep Q₀ (ZFSet.prod P.P
    (ZFSet.prod (ZFSet.prod lam ZFSet.omega) (ZFSet.prod W ZFSet.omega)))
  have hSt : St ∈ M.carrier := sep_mem_of_definable hQ₀ (prod_mem hPM hB)
  let R := ZFSet.sep (fun d ↦ ∃ r ∈ genericSet P G, ZFSet.pair r d ∈ St)
    (ZFSet.prod (ZFSet.prod lam ZFSet.omega) (ZFSet.prod W ZFSet.omega))
  have dR : Definable1 N (fun d ↦ ∃ r ∈ genericSet P G, ZFSet.pair r d ∈ St) :=
    DefinablePred.bex_const htN hg
      (Delta0Pred.pair_mem_const htN hnN (hsub hSt) 0 1).toDefinable
  have hRN : R ∈ N := sep_mem_of_definable dR (hsub hB)
  have hR {x k E m : ZFSet.{u}} : ZFSet.pair (ZFSet.pair x k) (ZFSet.pair E m) ∈ R ↔
      (x ∈ lam ∧ k ∈ ZFSet.omega ∧ E ∈ W ∧ m ∈ ZFSet.omega) ∧
        ∃ r ∈ G, Stable hk lam U D Λ x k r E m := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod,
      and_assoc (a := x ∈ lam)]
    refine and_congr_right fun ⟨hx, hk', hE, hm⟩ ↦ ⟨?_, fun ⟨r, hr, hs⟩ ↦ ?_⟩
    · rintro ⟨r, hr, hd⟩
      obtain ⟨_, r', _, x', _, k', _, E', _, m', _, he, hs⟩ := ZFSet.mem_sep.mp hd
      obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      exact ⟨r, hgG.mp hr, hs⟩
    · exact ⟨r, hgG.mpr hr, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hG.subset hr,
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hk'⟩,
          ZFSet.pair_mem_prod.mpr ⟨hE, hm⟩⟩⟩, r, hG.subset hr, x, hx, k, hk', E, hE, m, hm, rfl,
            hs⟩⟩
  refine ⟨R, hRN, fun x hx k hkω ↦ ?_, ?_⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hkω
    have hxM := ht hl hx
    have hkM := ht hw hkω
    obtain ⟨r, hr, ⟨E, hE, m, hm, hs⟩, _⟩ := hG.meets_definable_denseBelow hp₀
      (Q := fun r ↦ ∃ E ∈ W, ∃ m ∈ ZFSet.omega, Stable hk lam U D Λ x (zfNat n) r E m)
      (DefinablePred.bex_const ht hW (DefinablePred.bex_const ht hw
        (((hst.reindex (fun | 0 => 1 | 1 => 0 | 2 => 4 | 3 => 3 | _ => 2)).spec hkM).spec hxM))) (by
      intro q hq hqp
      obtain ⟨r, hr, hqr, E, hE, hEf, hEl, m, hm, hs⟩ :=
        exists_stable hk h hkl hDec hΛ hΛM n hx hq (hle.mp hqp).2.2
      exact ⟨r, hr, hle.mpr ⟨hr, hq, hqr⟩, E, (mem_finSets hl).mpr ⟨hE, hEl, hEf⟩, m, hm, hs⟩)
    have hEN := hsub (ht hW hE)
    exact ⟨E, hEN, m, hm, isFiniteIn_of_finite hEN (IsFiniteIn.finite ((mem_finSets hl).mp hE).2.2),
      hR.mpr ⟨⟨hx, hkω, hE, hm⟩, r, hr, hs⟩⟩
  -- two points
  intro x hx y hy k hkω l hlω E _ E' _ m hm m' hm' h1 h2 hml t htN' htl hti htk a haN hat
  obtain ⟨⟨_, _, hEW, _⟩, r, hr, hs⟩ := hR.mp h1
  obtain ⟨⟨_, _, _, _⟩, r', hr', hs'⟩ := hR.mp h2
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkω
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hlω
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨m', rfl⟩ := mem_omega_iff.mp hm'
  obtain ⟨hfin, hcard⟩ := (hasInjectionIn_zfNat htN').mp hti
  have hmt {i : ZFSet.{u}} : i ∈ hfin.toFinset ↔ i ∈ t := hfin.mem_toFinset
  obtain ⟨t₁, ht₁, _, ht₁s⟩ := exists_isFiniteIn_of_finite (M := M.carrier)
    (K := {i | i ∈ t ∧ i ∈ a}) (hfin.subset fun i hi ↦ hi.1) fun i hi ↦ ht hl (htl hi.1)
  obtain ⟨t₀, ht₀, _, ht₀s⟩ := exists_isFiniteIn_of_finite (M := M.carrier)
    (K := {i | i ∈ t ∧ i ∉ a}) (hfin.subset fun i hi ↦ hi.1) fun i hi ↦ ht hl (htl hi.1)
  let b (i : ZFSet.{u}) : ZFSet.{u} := if i ∈ a then zfNat 1 else zfNat 0
  let V (t' : ZFSet.{u}) (c : ℕ) (q S : ZFSet.{u}) : Prop := ∀ i ∈ t', i ∈ S ∧ ∃ ξ ∈ κ,
    Slot Λ S i ξ ∧ ZFSet.pair (ZFSet.pair ξ (zfNat 0)) (zfNat c) ∈ q
  have hV {t' : ZFSet.{u}} (ht' : t' ∈ M.carrier) (c : ℕ) : Definable2 M.carrier (V t' c) :=
    DefinablePred.ball_const ht ht' ((DefinablePred.mem hn 0 2).and (DefinablePred.bex_const ht hk
      ((slot_def hΛM 3 1 0).and (bit_mem_def c 0 2))))
  let A (q : ZFSet.{u}) : Prop := ∃ S ∈ I, (V t₁ 1 q S ∧ V t₀ 0 q S) ∧
    (∃ v ∈ ZFSet.omega, v ⊆ zfNat m ∧ D q S x v) ∧ ∃ v ∈ ZFSet.omega, v ⊆ zfNat m' ∧ D q S y v
  have dval {y' : ZFSet.{u}} (hy' : y' ∈ lam) (n : ℕ) : Definable2 M.carrier (fun q S ↦
      ∃ v ∈ ZFSet.omega, v ⊆ zfNat n ∧ D q S y' v) :=
    DefinablePred.bex_const ht hw (((Delta0Pred.subset ht hn 1 0).toDefinable.spec
      (ht hw (zfNat_mem_omega n))).and
        ((dD.reindex (fun | 0 => 2 | 1 => 3 | 2 => 0 | _ => 1)).spec (ht hl hy')))
  have dA : Definable1 M.carrier A := DefinablePred.bex_const ht hI
    ((((hV ht₁ 1).reindex (fun | 0 => 1 | _ => 0)).and
      ((hV ht₀ 0).reindex (fun | 0 => 1 | _ => 0))).and
        (((dval hx m).reindex (fun | 0 => 1 | _ => 0)).and
          ((dval hy m').reindex (fun | 0 => 1 | _ => 0))))
  -- some condition in the generic filter realises all requirements
  have hA : ∃ q ∈ G, A q := by
    by_contra hcon
    push Not at hcon
    obtain ⟨p₁, hp₁, hno⟩ := exists_avoiding hG dA hcon
    obtain ⟨g, hgG', hgs⟩ := exists_lower hG (s := {p₁, r, r'}) (by simp) (by
      rintro q (rfl | rfl | rfl)
      · exact hp₁
      · exact hr
      · exact hr')
    have hgs' {q : ZFSet.{u}} (hq : q ∈ ({p₁, r, r'} : Set ZFSet.{u})) : q ⊆ g :=
      (hle.mp (hgs q hq)).2.2
    obtain ⟨S, hS, htS, q, hq, hgq, hval, hv, hv'⟩ := stable_common hk h hkl hΛ hs hs'
      (hG.subset hgG') (hgs' (by simp)) (hgs' (by simp)) (zfNat_subset_iff.mp hml)
      (t := hfin.toFinset) (fun i hi ↦ htl (hmt.mp hi))
      (by rwa [← Set.ncard_eq_toFinset_card _ hfin]) (fun c hct hcE ↦ by
        obtain ⟨c', hc', _, hcs⟩ := exists_isFiniteIn_of_finite (M := N) (K := (c : Set ZFSet.{u}))
          c.finite_toSet fun i hi ↦ htN htN' (hmt.mp (hct hi))
        have hsame : Same c' c := hcs
        exact (hsame.inj hc').mp (htk c' hc' (fun i hi ↦ hmt.mp (hct ((hsame i).mp hi)))
          fun i hi ↦ hcE i ((hsame i).mp hi)))
      (b := b) (fun i _ ↦ by
        by_cases hi : i ∈ a
        · simp only [b, hi, ite_true]
          exact zfNat_one_mem_two
        · simp only [b, hi, ite_false]
          exact zero_mem_two)
    refine hno q hq (hle.mpr ⟨hq, hG.subset hp₁, fun _ hz ↦ hgq (hgs' (by simp) hz)⟩)
      ⟨S, hS, ⟨fun i hi ↦ ?_, fun i hi ↦ ?_⟩, hv, hv'⟩
    · obtain ⟨hit, hia⟩ := (ht₁s i).mp hi
      obtain ⟨ξ, hξ, hsl, hb⟩ := hval i (hmt.mpr hit)
      simp only [b, hia, ite_true] at hb
      exact ⟨htS i (hmt.mpr hit), ξ, hξ, hsl, hb⟩
    · obtain ⟨hit, hia⟩ := (ht₀s i).mp hi
      obtain ⟨ξ, hξ, hsl, hb⟩ := hval i (hmt.mpr hit)
      simp only [b, hia, ite_false] at hb
      exact ⟨htS i (hmt.mpr hit), ξ, hξ, hsl, hb⟩
  obtain ⟨q, hq, S, hS, ⟨hV₁, hV₀⟩, ⟨v, hv, hvm, hd⟩, v', hv', hvm', hd'⟩ := hA
  have dS : Definable1 N (IsOne κ Λ (genericSet P G) S) :=
    (isOne_def (hsub hk) (hsub hΛM) hg).spec (hsub (ht hI hS))
  refine ⟨_, sep_mem_of_definable dS (hsub hl), ZFSet.sep_subset,
    fun i hi ↦ ?_, ⟨v, hv, hvm, ?_⟩, v', hv', hvm', ?_⟩
  · rw [ZFSet.mem_sep, and_iff_right (htl hi)]
    constructor
    · rintro ⟨_, ξ, _, hsl, c, hc', hc1⟩
      by_contra hia
      obtain ⟨_, ξ', _, hsl', hq0⟩ := hV₀ i ((ht₀s i).mpr ⟨hi, hia⟩)
      obtain rfl := hΛ.unique hsl hsl'
      obtain ⟨u, hu, huq, huc⟩ := hG.directed hq (hgG.mp hc')
      have hfu := ((mem_cohenPoset_P hk).mp (hG.subset hu)).2.2.1
      have := zfNat_injective
        (hfu.2 _ _ _ ((hle.mp huq).2.2 hq0) ((hle.mp huc).2.2 hc1))
      omega
    · intro hia
      obtain ⟨hiS, ξ, hξ, hsl, hq1⟩ := hV₁ i ((ht₁s i).mpr ⟨hi, hia⟩)
      exact ⟨hiS, ξ, hξ, hsl, q, hgG.mpr hq, hq1⟩
  · rw [hD_true hq hS hx hv hd]
    exact hΦs S hS x hx
  · rw [hD_true hq hS hy hv' hd']
    exact hΦs S hS y hy

end TopologyByExample.OpenProblems.Resolved.FiniteControl
