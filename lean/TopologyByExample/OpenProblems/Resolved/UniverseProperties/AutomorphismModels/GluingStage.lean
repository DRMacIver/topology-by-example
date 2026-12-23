/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Reflect
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.GluingNames
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.LocalRows
public import TopologyByExample.Forcing.TrivialInPowerRows.Reflect
import TopologyByExample.Forcing.SouslinFree.Countable.Family
import TopologyByExample.Forcing.Unpredictable.Relation
import all TopologyByExample.OpenProblems.Resolved.UniverseProperties.TrivialAutomorphismsPrinciple
import all TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.LocallyInduced

/-!
# Candidates at a reflecting stage

Consider a countable support iteration of length `ω₂` over a model of CH whose iterands satisfy the
isomorphism condition and preserve the rows used for escaping pairs. Let `Φ` in the last model lift
an automorphism of the sets of natural numbers modulo finite sets. There are arbitrarily large
stages `ξ < ω₂` of uncountable cofinality such that `Φ` reflects to the model `W` of the stage `ξ`
and has the following property. If the iterand at `ξ` is separable, for example Cohen forcing or
random forcing for one real, then a sequence in `W` of one-to-one partial functions contains, up to
finite sets, all one-to-one partial functions in `W` which induce the restriction of `Φ` to `W` on
the subsets of their domains.

* `exists_candidates_stage`: the result.
* `exists_inducesMap_stage`: if moreover the restriction is induced on densely many sets in `W`,
  then it is induced by a relation in `W` with finite rows.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.TrivialGluing

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.FilterMiller
open Forcing.Unpredictable Forcing.TrivialInPowerRows Forcing.PPointLimit Forcing.MillerReflect
open Forcing.LaverHitting.Successor (stage)
open TrivialAutomorphisms (ReflectsTo below pair_mem_below)

/-! ### The reflected relations -/

/-- The set `b` has an image under `Φ` which is almost equal to `a`. -/
private def Pre (V : Set ZFSet.{u}) (w a b Φ : ZFSet.{u}) : Prop :=
  ∃ c ∈ V, ZFSet.pair b c ∈ Φ ∧ ∃ k ∈ w, ∀ n ∈ w, k ∈ n → (n ∈ c ↔ n ∈ a)

/-- The partial function with the code `a` induces `Φ` at the set `c`, if `c` is contained in its
domain. The set `J` codes the pairs of natural numbers. -/
private def Good (V : Set ZFSet.{u}) (w J a c Φ : ZFSet.{u}) : Prop :=
  (∀ l ∈ c, ∃ j ∈ w, ∃ q ∈ a, ∃ t ∈ V, t = ZFSet.pair l j ∧ ZFSet.pair t q ∈ J) →
    ∀ c' ∈ V, ZFSet.pair c c' ∈ Φ → ∃ k ∈ w, ∀ n ∈ w, k ∈ n →
      ((∃ l ∈ c, ∃ q ∈ a, ∃ t ∈ V, t = ZFSet.pair l n ∧ ZFSet.pair t q ∈ J) ↔ n ∈ c')

/-- The partial function with the code `a` induces `Φ` at all sets, or it does not at the set
`b`. -/
private def Test (V : Set ZFSet.{u}) (a b Φ J : ZFSet.{u}) : Prop :=
  ∃ w ∈ V, w = ZFSet.omega ∧
    ((∀ c ∈ V, c ⊆ w → Good V w J a c Φ) ∨ ¬ Good V w J a b Φ)

private theorem pre_def : PureFormula (fun V : Set ZFSet.{u} ↦ fun ρ ↦
    Pre V (ρ 3) (ρ 0) (ρ 1) (ρ 2)) :=
  .ex ((PureDelta0.pair_mem 2 0 3).and (.bex 4 (.ball 5 ((PureDelta0.mem 1 0).imp
    ((PureDelta0.mem 0 2).iff (.mem 0 3)))))).toPureFormula

private theorem good_def (w J a c Φ : ℕ) : PureFormula (fun V : Set ZFSet.{u} ↦ fun ρ ↦
    Good V (ρ w) (ρ J) (ρ a) (ρ c) (ρ Φ)) := by
  have hb (i : ℕ) {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hR : PureFormula R) :
      PureFormula (fun V ρ ↦ ∃ x ∈ ρ i, R V fun | 0 => x | n + 1 => ρ n) :=
    .of_iff (.ex (.and (PureDelta0.mem 0 (i + 1)).toPureFormula hR)) fun V hV ρ hρ ↦
      ⟨fun ⟨x, _, h⟩ ↦ ⟨x, h⟩, fun ⟨x, hx, h⟩ ↦ ⟨x, hV (hρ i) hx, hx, h⟩⟩
  have ha (i : ℕ) {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hR : PureFormula R) :
      PureFormula (fun V ρ ↦ ∀ x ∈ ρ i, R V fun | 0 => x | n + 1 => ρ n) :=
    .of_iff (.all (.imp (PureDelta0.mem 0 (i + 1)).toPureFormula hR)) fun V hV ρ hρ ↦
      ⟨fun h x hx ↦ h x (hV (hρ i) hx) hx, fun h x _ hx ↦ h x hx⟩
  exact .imp (ha c (hb (w + 1) (hb (a + 2) (.ex ((PureDelta0.isPair 3 2 0).and
    (.pair_mem 0 1 (J + 4))).toPureFormula))))
      (.all (.imp (PureDelta0.pair_mem (c + 1) 0 (Φ + 1)).toPureFormula
        (hb (w + 1) (ha (w + 2) (.imp (PureDelta0.mem 1 0).toPureFormula
          (.iff (hb (c + 3) (hb (a + 4) (.ex ((PureDelta0.isPair 2 3 0).and
            (.pair_mem 0 1 (J + 6))).toPureFormula))) (PureDelta0.mem 0 2).toPureFormula))))))

private theorem test_def : PureFormula (fun V : Set ZFSet.{u} ↦ fun ρ ↦
    Test V (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
  .ex (.and (PureDelta0.isOmega 0).toPureFormula
    (.or (.all (.imp (PureDelta0.subset 0 1).toPureFormula (good_def 1 5 2 0 4)))
      (.not (good_def 0 4 1 2 3))))

/-- The function lifts an automorphism in the model. -/
private def Lifts (V : Set ZFSet.{u}) (Φ : ZFSet.{u}) : Prop :=
  ∃ w ∈ V, w = ZFSet.omega ∧ ∃ p ∈ V, (∀ x ∈ V, x ∈ p ↔ x ⊆ w) ∧ ZFSet.IsFunc p p Φ ∧
    LiftsAut p w Φ

private theorem lifts_def : PureFormula (fun V : Set ZFSet.{u} ↦ fun ρ ↦ Lifts V (ρ 0)) :=
  .ex (.and (PureDelta0.isOmega 0).toPureFormula (.ex (.and
    (.all (.iff (PureDelta0.mem 0 1).toPureFormula (PureDelta0.subset 0 2).toPureFormula))
      (.and (PureDelta0.isFunc 0 0 2).toPureFormula
        ((liftsAut_def.toPureFormula).reindex (fun | 0 => 2 | 3 => 0 | _ => 1))))))

variable {V : Set ZFSet.{u}} [TransitiveModel V]

private theorem lifts_iff {Φ : ZFSet.{u}} : Lifts V Φ ↔
    ZFSet.IsFunc (powersetIn V ZFSet.omega) (powersetIn V ZFSet.omega) Φ ∧
      LiftsAut (powersetIn V ZFSet.omega) ZFSet.omega Φ := by
  constructor
  · rintro ⟨_, -, rfl, p, hp, h1, h2, h3⟩
    obtain rfl : p = powersetIn V ZFSet.omega := ZFSet.ext fun x ↦ by
      rw [mem_powersetIn omega_mem]
      exact ⟨fun h ↦ ⟨trans hp h, (h1 x (trans hp h)).mp h⟩, fun h ↦ (h1 x h.1).mpr h.2⟩
    exact ⟨h2, h3⟩
  · exact fun ⟨h2, h3⟩ ↦ ⟨_, omega_mem, rfl, _, powersetIn_mem omega_mem, fun x hx ↦ by
      rw [mem_powersetIn omega_mem, and_iff_right hx], h2, h3⟩

/-- The coding of the pairs of natural numbers is in each model. -/
private theorem exists_pairing (V : Set ZFSet.{u}) [TransitiveModel V] : ∃ J ∈ V,
    ∀ (l j : ℕ) (q : ZFSet.{u}), ZFSet.pair (ZFSet.pair (en l) (en j)) q ∈ J ↔ q = en (l, j) := by
  have h1 : DefinablePred V (fun ρ : ℕ → ZFSet.{u} ↦ ∃ l ∈ (ZFSet.omega : ZFSet.{u}),
      ∃ j ∈ (ZFSet.omega : ZFSet.{u}), ρ 1 = ZFSet.pair l j ∧
        de (ℕ × ℕ) (ρ 0) = (de ℕ l, de ℕ j)) := by
    have v (k : ℕ) : Term V (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
    have w (k : ℕ) : Term V (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ k)) := .ofDef (.var k)
    have h2 : DefinablePred V (fun ρ : ℕ → ZFSet.{u} ↦ ρ 3 = ZFSet.pair (ρ 1) (ρ 0)) :=
      (PureDelta0.isPair 1 0 3).toDefinablePred
    exact .bex_const trans omega_mem (.bex_const trans omega_mem (h2.and
      (Term.eq (w 2) (.prodMk (v 1) (v 0)))))
  refine ⟨ZFSet.pairSep (fun t q ↦ ∃ l ∈ (ZFSet.omega : ZFSet.{u}),
    ∃ j ∈ (ZFSet.omega : ZFSet.{u}), t = ZFSet.pair l j ∧ de (ℕ × ℕ) q = (de ℕ l, de ℕ j))
      (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega,
    pairSep_mem ((h1.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl)
      (prod_mem omega_mem omega_mem) omega_mem,
    fun l j q ↦ ⟨fun h ↦ ?_, ?_⟩⟩
  · obtain ⟨t, -, q', hq, he, l', hl, j', hj, ht, h2⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ht
    rw [de_en, de_en] at h2
    rw [← h2, en_de hq]
  · rintro rfl
    exact ZFSet.mem_pairSep.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨en_mem_omega l, en_mem_omega j⟩, _,
      en_mem_omega _, rfl, _, en_mem_omega l, _, en_mem_omega j, rfl, by rw [de_en, de_en, de_en]⟩

/-- The meaning of the relation `Good`. -/
private theorem good_iff {J Φ : ZFSet.{u}} (hJ : ∀ (l j : ℕ) (q : ZFSet.{u}),
      ZFSet.pair (ZFSet.pair (en l) (en j)) q ∈ J ↔ q = en (l, j))
    (hΦ : ZFSet.IsFunc (powersetIn V ZFSet.omega) (powersetIn V ZFSet.omega) Φ)
    {X : Set (ℕ × ℕ)} {c : Set ℕ} (hc : Real V c) :
    Good V ZFSet.omega J (st X) (st c) Φ ↔
      ((∀ l ∈ c, ∃ j, (l, j) ∈ X) → image X c =* mapOf Φ c) := by
  have hm (l j : ℕ) : (∃ q ∈ st X, ∃ t ∈ V, t = ZFSet.pair (en l) (en j) ∧ ZFSet.pair t q ∈ J) ↔
      (l, j) ∈ X := by
    constructor
    · rintro ⟨q, hq, _, -, rfl, h⟩
      rw [hJ] at h
      exact en_mem_st.mp (h ▸ hq)
    · exact fun h ↦ ⟨_, en_mem_st.mpr h, _, TransitiveModel.pair_mem
        (TransitiveModel.trans omega_mem (en_mem_omega l))
        (TransitiveModel.trans omega_mem (en_mem_omega j)), rfl, (hJ _ _ _).mpr rfl⟩
  have hv := TrivialGluing.pair_mem hΦ hc
  have h1 : (∀ l ∈ st c, ∃ j ∈ (ZFSet.omega : ZFSet.{u}), ∃ q ∈ st X, ∃ t ∈ V,
      t = ZFSet.pair l j ∧ ZFSet.pair t q ∈ J) ↔ ∀ l ∈ c, ∃ j, (l, j) ∈ X := by
    constructor
    · intro h l hl
      obtain ⟨j, hj, h⟩ := h _ (en_mem_st.mpr hl)
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact ⟨j, (hm l j).mp h⟩
    · intro h l hl
      obtain ⟨l, hl', rfl⟩ := mem_st.mp hl
      obtain ⟨j, h⟩ := h l hl'
      exact ⟨_, en_mem_omega j, (hm l j).mpr h⟩
  have h2 : (∃ k ∈ (ZFSet.omega : ZFSet.{u}), ∀ n ∈ (ZFSet.omega : ZFSet.{u}), k ∈ n →
      ((∃ l ∈ st c, ∃ q ∈ st X, ∃ t ∈ V, t = ZFSet.pair l n ∧ ZFSet.pair t q ∈ J) ↔
        n ∈ apply Φ (st c))) ↔ image X c =* mapOf Φ c := by
    refine eventually_iff_almostEq fun n ↦ iff_congr ⟨?_, ?_⟩ Iff.rfl
    · rintro ⟨l, hl, h⟩
      obtain ⟨l, hl', rfl⟩ := mem_st.mp hl
      exact ⟨l, hl', (hm l n).mp h⟩
    · rintro ⟨l, hl, h⟩
      exact ⟨_, en_mem_st.mpr hl, (hm l n).mpr h⟩
  refine imp_congr h1 ⟨fun h ↦ h2.mp (h _
    ((mem_powersetIn omega_mem).mp (apply_mem hΦ hc)).1 hv), fun h c' _ hc' ↦ ?_⟩
  rw [← apply_eq_of_mem (isFunction_of_isFunc hΦ) hc']
  exact h2.mpr h

/-- The meaning of the relation `Test`, if its first alternative holds. -/
private theorem inducesOn_iff {J Φ : ZFSet.{u}} (hJ : ∀ (l j : ℕ) (q : ZFSet.{u}),
      ZFSet.pair (ZFSet.pair (en l) (en j)) q ∈ J ↔ q = en (l, j))
    (hΦ : ZFSet.IsFunc (powersetIn V ZFSet.omega) (powersetIn V ZFSet.omega) Φ)
    {X : Set (ℕ × ℕ)} (hX : PartialInj X) :
    (∀ c ∈ V, c ⊆ ZFSet.omega → Good V ZFSet.omega J (st X) c Φ) ↔ InducesOn V Φ X := by
  refine ⟨fun h ↦ ⟨hX, fun c hc ↦ (good_iff hJ hΦ hc).mp (h _ hc (st_subset c))⟩,
    fun h c hc hcω ↦ ?_⟩
  have h1 := (good_iff (X := X) hJ hΦ (real_rd (α := ℕ) hc)).mpr (h.2 _ (real_rd hc))
  rwa [st_rd hcω] at h1

/-! ### The stage -/

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}} {Φ : ZFSet.{u}}

/-- **Candidates at a reflecting stage.** Let the function `Φ` in the last model of a countable
support iteration of length `ω₂` lift an automorphism. There are arbitrarily large stages `ξ` of
uncountable cofinality to which `Φ` reflects and with the following property. If the iterand at the
stage `ξ` is separable, then some sequence in the model of this stage of one-to-one partial
functions contains, up to finite sets, all partial functions in this model which induce the
restriction of `Φ`. -/
theorem exists_candidates_stage (hAll : ProperIteration.AllPic S) (hCH : CHIn M.carrier)
    (hrow : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K (hK : IsGeneric (stage S hγ) K),
      KeepsEscape (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hG : IsGeneric (last S) G) (hΦ : Φ ∈ (M.extend _ hG).carrier)
    (hF : ZFSet.IsFunc (powersetIn (M.extend _ hG).carrier ZFSet.omega)
      (powersetIn (M.extend _ hG).carrier ZFSet.omega) Φ)
    (hL : LiftsAut (powersetIn (M.extend _ hG).carrier ZFSet.omega) ZFSet.omega Φ)
    {β₀ : ZFSet.{u}} (hβ₀ : β₀ ∈ aleph2In M.carrier) :
    ∃ ξ, ∃ hξ : ξ ∈ aleph2In M.carrier, β₀ ∈ ξ ∧ CountablyBounded (M.extend _ hG).carrier ξ ∧
      ReflectsTo (At hξ hG).carrier Φ ∧
      (Separable (At hξ hG) ((csIterStageQ M S hξ).eval (part_generic hξ hG)) →
        ∃ h : ℕ → Set (ℕ × ℕ), Real (At hξ hG).carrier {q : ℕ × ℕ × ℕ | q.2 ∈ h q.1} ∧
          (∀ k, PartialInj (h k)) ∧ ∀ X, Real (At hξ hG).carrier X →
            InducesOn (At hξ hG).carrier (below (At hξ hG).carrier Φ) X →
              ∃ k, (X \ h k).Finite) := by
  have := M.model
  have := (M.extend _ hG).model
  obtain ⟨f, hf, hfn, rfl⟩ := hΦ
  obtain ⟨J, hJM, hJ⟩ := exists_pairing M.carrier
  let T : Fin 3 → Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop
    | 0 => fun _ a b Φ _ ↦ ZFSet.pair a b ∈ Φ
    | 1 => fun V a b Φ w ↦ Pre V w a b Φ
    | 2 => fun V a b Φ J ↦ Test V a b Φ J
  let d : Fin 3 → ZFSet.{u}
    | 2 => J
    | _ => ZFSet.omega
  have hap {a : ZFSet.{u}} (ha : a ∈ (M.extend _ hG).carrier) (haω : a ⊆ ZFSet.omega) :=
    (mem_powersetIn (M := (M.extend _ hG).carrier) omega_mem).mpr ⟨ha, haω⟩
  obtain ⟨ξ, hξ, hβξ, hb, hR⟩ := exists_reflecting_stage (T := T) (d := d) hAll hCH hG hf hfn
    (by
      intro i
      fin_cases i
      exacts [omega_mem, omega_mem, hJM])
    (by
      intro i
      fin_cases i
      exacts [(PureDelta0.pair_mem 0 1 2).toPureFormula, pre_def, test_def])
    (by
      intro i a ha haω
      fin_cases i
      · have h1 := (mem_powersetIn omega_mem).mp (apply_mem_codomain hF (hap ha haω))
        exact ⟨_, h1.1, h1.2, (OCAZFC.pair_mem_iff_apply hF (hap ha haω)).mpr rfl⟩
      · obtain ⟨b, hb, c, hc, h1, h2⟩ := hL.2.2.2 a (hap ha haω)
        have h3 := (mem_powersetIn omega_mem).mp hb
        exact ⟨b, h3.1, h3.2, c, ((mem_powersetIn omega_mem).mp hc).1, h1, h2⟩
      · by_cases h1 : ∀ c ∈ (M.extend _ hG).carrier, c ⊆ ZFSet.omega →
            Good (M.extend _ hG).carrier ZFSet.omega J a c (val G f)
        · exact ⟨∅, empty_mem _, fun x hx ↦ (ZFSet.notMem_empty x hx).elim, _, omega_mem, rfl,
            .inl h1⟩
        · push Not at h1
          obtain ⟨c, hc, hcω, h1⟩ := h1
          exact ⟨c, hc, hcω, _, omega_mem, rfl, .inr h1⟩) hβ₀
  have := (At hξ hG).model
  have hξs := isOrdinal_aleph2In.isTransitive _ hξ
  have hWN : (At hξ hG).carrier ⊆ (M.extend _ hG).carrier := carrier_upTo hξs hG
  obtain ⟨R₀, hR₀, h0, h0'⟩ := hR 0
  obtain ⟨R₁, -, h1, h1'⟩ := hR 1
  obtain ⟨R₂, -, h2, h2'⟩ := hR 2
  have h0' (a b) (h : ZFSet.pair a b ∈ R₀) : (a ∈ (At hξ hG).carrier ∧ a ⊆ ZFSet.omega) ∧
      (b ∈ (At hξ hG).carrier ∧ b ⊆ ZFSet.omega) ∧ ∀ H (_ : IsGeneric (last S) H),
        part S hξ H = part S hξ G → ZFSet.pair a b ∈ val H f := h0' a b h
  have h1' (a b) (h : ZFSet.pair a b ∈ R₁) : (a ∈ (At hξ hG).carrier ∧ a ⊆ ZFSet.omega) ∧
      (b ∈ (At hξ hG).carrier ∧ b ⊆ ZFSet.omega) ∧ ∀ H (hH : IsGeneric (last S) H),
        part S hξ H = part S hξ G → Pre (M.extend _ hH).carrier ZFSet.omega a b (val H f) :=
    h1' a b h
  have h2' (a b) (h : ZFSet.pair a b ∈ R₂) : (a ∈ (At hξ hG).carrier ∧ a ⊆ ZFSet.omega) ∧
      (b ∈ (At hξ hG).carrier ∧ b ⊆ ZFSet.omega) ∧ ∀ H (hH : IsGeneric (last S) H),
        part S hξ H = part S hξ G → Test (M.extend _ hH).carrier a b (val H f) J := h2' a b h
  -- the restriction to the stage
  have hpW {x : ZFSet.{u}} := mem_powersetIn (M := (At hξ hG).carrier) (y := x) omega_mem
  have hbel : below (At hξ hG).carrier (val G f) = ZFSet.sep (· ∈ R₀)
      (ZFSet.prod (powersetIn (At hξ hG).carrier ZFSet.omega)
        (powersetIn (At hξ hG).carrier ZFSet.omega)) := by
    ext w
    rw [below, ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun hw ↦ ?_
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hw
    have ha' := hpW.mp ha
    refine ⟨fun h ↦ ?_, fun h ↦ (h0' a b h).2.2 G hG rfl⟩
    obtain ⟨b', hb'⟩ := h0 a ha'.1 ha'.2
    have h3 := (h0' a b' hb').2.2 G hG rfl
    rwa [(isFunction_of_isFunc hF).2 _ _ _ h h3]
  have hpow : powersetIn (At hξ hG).carrier (ZFSet.omega : ZFSet.{u}) ∈ (At hξ hG).carrier :=
    powersetIn_mem omega_mem
  have hRef : ReflectsTo (At hξ hG).carrier (val G f) := by
    refine .of_closed hWN hF hL ?_ (fun a ha ↦ ?_) fun a ha ↦ ?_
    · rw [hbel]
      exact sep_mem_of_definable (by zfdef) (prod_mem hpow hpow)
    · have ha' := hpW.mp ha
      obtain ⟨b, hb⟩ := h0 a ha'.1 ha'.2
      obtain ⟨-, h3, h4⟩ := h0' a b hb
      rw [apply_eq_of_mem (isFunction_of_isFunc hF) (h4 G hG rfl)]
      exact hpW.mpr h3
    · have ha' := hpW.mp ha
      obtain ⟨b, hb⟩ := h1 a ha'.1 ha'.2
      obtain ⟨-, h3, h4⟩ := h1' a b hb
      obtain ⟨c, -, h5, h6⟩ := h4 G hG rfl
      refine ⟨b, hpW.mpr h3, ?_⟩
      rwa [apply_eq_of_mem (isFunction_of_isFunc hF) h5]
  refine ⟨ξ, hξ, hβξ, hb, hRef, fun hS ↦ ?_⟩
  -- a condition forcing that the name gives a lifted automorphism
  obtain ⟨p, hp, hpl⟩ := RowHitting.exists_forces hG lifts_def (ρ := fun _ ↦ f) (fun _ ↦ hf)
    (fun _ ↦ hfn) (lifts_iff.mpr ⟨hF, hL⟩)
  obtain ⟨h, h3, h4, h5⟩ := exists_candidates_of_name (α := aleph2In M.carrier) (f := f)
    (F := {X | Real (At hξ hG).carrier X ∧
      InducesOn (At hξ hG).carrier (below (At hξ hG).carrier (val G f)) X})
    hAll.proper isLimitOrdinal_aleph2In.2.2 hrow
    (fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (fun h ↦ h ▸ hξ) fun h ↦ hξs h)
    (part_generic hξ hG) hS hG rfl hp hf hfn (fun X hX ↦ hX.1) fun H hH hpH hHK ↦ by
      have := (M.extend _ hH).model
      obtain ⟨h6, h7⟩ := lifts_iff.mp (hpl H hH hpH)
      refine ⟨h6, h7, fun X ⟨hX, hi⟩ ↦ ?_⟩
      have hWH : (At hξ hG).carrier ⊆ (M.extend _ hH).carrier := by
        have h8 := carrier_upTo (hc := ZFSet.mem_insert_of_mem _ hξ) hξs hH
        have h9 : Unpredictable.upTo S (ZFSet.mem_insert_of_mem _ hξ) H = part S hξ G := hHK
        rwa [h9] at h8
      obtain ⟨b, hb⟩ := h2 (st X) hX (st_subset X)
      obtain ⟨-, ⟨hbW, hbω⟩, h8⟩ := h2' _ b hb
      obtain ⟨_, -, rfl, h8 | h8⟩ := h8 H hH hHK
      · exact (inducesOn_iff hJ h6 hi.1).mp h8
      · refine (h8 ?_).elim
        have hbr : Real (At hξ hG).carrier (rd ℕ b) := real_rd hbW
        have h9 := (good_iff (X := X) hJ h6 (c := rd ℕ b) (hWH hbr)).mpr fun hd ↦ by
          obtain ⟨b', hb'⟩ := h0 b hbW hbω
          obtain ⟨-, h10, h11⟩ := h0' b b' hb'
          have h12 : ZFSet.pair b b' ∈ below (At hξ hG).carrier (val G f) :=
            pair_mem_below.mpr ⟨⟨hpW.mpr ⟨hbW, hbω⟩, hpW.mpr h10⟩, h11 G hG rfl⟩
          rw [← rd_eq_mapOf h6 hbω (h11 H hH hHK), rd_eq_mapOf hRef.func hbω h12]
          exact hi.2 _ hbr hd
        rwa [st_rd hbω] at h9
  exact ⟨h, h3, h4, fun X hX hi ↦ h5 X ⟨hX, hi⟩⟩

/-- **The restriction to a reflecting stage is induced.** In the situation of
`exists_candidates_stage`, suppose that all iterands at stages of uncountable cofinality are
separable. Then `Φ` reflects to arbitrarily large stages `ξ` of uncountable cofinality such that the
restriction is induced by a relation with finite rows in the model of the stage `ξ`, provided that
in this model it is induced by such relations on the subsets of densely many infinite sets. -/
theorem exists_inducesMap_stage (hAll : ProperIteration.AllPic S) (hCH : CHIn M.carrier)
    (hrow : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K (hK : IsGeneric (stage S hγ) K),
      KeepsEscape (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hG : IsGeneric (last S) G)
    (hS : ∀ ξ (hξ : ξ ∈ aleph2In M.carrier), CountablyBounded (M.extend _ hG).carrier ξ →
      Separable (At hξ hG) ((csIterStageQ M S hξ).eval (part_generic hξ hG)))
    (hΦ : Φ ∈ (M.extend _ hG).carrier)
    (hF : ZFSet.IsFunc (powersetIn (M.extend _ hG).carrier ZFSet.omega)
      (powersetIn (M.extend _ hG).carrier ZFSet.omega) Φ)
    (hL : LiftsAut (powersetIn (M.extend _ hG).carrier ZFSet.omega) ZFSet.omega Φ)
    {β₀ : ZFSet.{u}} (hβ₀ : β₀ ∈ aleph2In M.carrier) :
    ∃ ξ, ∃ hξ : ξ ∈ aleph2In M.carrier, β₀ ∈ ξ ∧ CountablyBounded (M.extend _ hG).carrier ξ ∧
      ReflectsTo (At hξ hG).carrier Φ ∧
      ((∀ c : Set ℕ, Real (At hξ hG).carrier c → c.Infinite → ∃ b g, Real (At hξ hG).carrier b ∧
          b ⊆ c ∧ b.Infinite ∧ Real (At hξ hG).carrier g ∧ (∀ l, {j | (l, j) ∈ g}.Finite) ∧
            ∀ d, Real (At hξ hG).carrier d → d ⊆ b →
              image g d =* mapOf (below (At hξ hG).carrier Φ) d) →
        ∃ E ∈ (At hξ hG).carrier, E ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧
          InducesMap (powersetIn (At hξ hG).carrier ZFSet.omega) ZFSet.omega
            (below (At hξ hG).carrier Φ) E) := by
  obtain ⟨ξ, hξ, h1, h2, h3, h4⟩ := exists_candidates_stage hAll hCH hrow hG hΦ hF hL hβ₀
  have := (At hξ hG).model
  obtain ⟨h, h5, h6, h7⟩ := h4 (hS ξ hξ h2)
  exact ⟨ξ, hξ, h1, h2, h3, exists_inducesMap_of_rows h3.mem h3.func h3.lifts h5 h6 h7⟩

end TopologyByExample.TrivialGluing
