/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Tree
public import TopologyByExample.Forcing.CoherentTree.Twist
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.SouslinPair.Coherent
import all TopologyByExample.Forcing.QSetIteration.Model
import all TopologyByExample.Forcing.CoherentTree.Martin
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Posets with a ccc product as iterands

Let `T` be a ccc poset of size at most `ℵ₁` in the ground model. A set given by a bookkeeping
function and the generic filter of an iteration describe a relation on `ω₁`. If this relation is a
preorder with the largest element `∅` whose product with `T` is ccc, then the iterand is this
preorder, and otherwise it is the poset with one condition. In both cases the product of the iterand
with `T` is ccc if `T` is ccc, and the iterand satisfies the isomorphism condition. So these
iterands can be used in countable support iterations together with other proper posets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CodedMartin

open TransitiveModel PartitionForcing ProperIteration CoherentTree BoundedQSet

section Decode

variable {N : Set ZFSet.{u}} [TransitiveModel N] {w Λ r c g : ZFSet.{u}}

/-- The relation on `w` described by `c` and `g`. -/
def relOf (w c g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ p ∈ g, ZFSet.pair p z ∈ c) (ZFSet.prod w w)

/-- The described relation belongs to the model. -/
theorem relOf_mem (hw : w ∈ N) (hc : c ∈ N) (hg : g ∈ N) : relOf w c g ∈ N :=
  sep_mem_of_definable (by zfdef) (prod_mem hw hw)

/-- The relation `r` is a preorder on `w` with the largest element `∅`, and its twist by `Λ` has no
uncountable antichain. -/
def IsMartinCode (N : Set ZFSet.{u}) (w Λ r : ZFSet.{u}) : Prop :=
  ∅ ∈ w ∧ (∀ ξ ∈ w, ZFSet.pair ξ ξ ∈ r) ∧ (∀ ξ ∈ w, ZFSet.pair ξ ∅ ∈ r) ∧
    (∀ ξ ∈ w, ∀ η ∈ w, ∀ ζ ∈ w, ZFSet.pair ξ η ∈ r → ZFSet.pair η ζ ∈ r → ZFSet.pair ξ ζ ∈ r) ∧
      RelThin N w (twistRel w Λ r)

/-- The poset on `w` with the described order. -/
def codedPoset (hw : w ∈ N) (hc : c ∈ N) (hg : g ∈ N) (h : IsMartinCode N w Λ (relOf w c g)) :
    ForcingPoset N where
  P := w
  le := relOf w c g
  one := ∅
  P_mem := hw
  le_mem := relOf_mem hw hc hg
  one_mem := empty_mem N
  one_mem_P := h.1
  le_subset := ZFSet.sep_subset
  le_refl := h.2.1
  le_trans := fun ξ η ζ h1 h2 ↦ by
    obtain ⟨hξ, hη⟩ := ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp h1).1
    exact h.2.2.2.1 ξ hξ η hη ζ (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp h2).1).2 h1 h2
  le_one := h.2.2.1

open Classical in
variable (N) in
/-- The iterand: the described poset if it is admissible, and otherwise the poset with one
condition. -/
def martinStage (Λ : ZFSet.{u}) (hw : w ∈ N) (hc : c ∈ N) (hg : g ∈ N) : ForcingPoset N :=
  if h : IsMartinCode N w Λ (relOf w c g) then codedPoset hw hc hg h else onePoset N

variable {hw : w ∈ N} {hc : c ∈ N} {hg : g ∈ N}

/-- The iterand for an admissible relation. -/
theorem martinStage_code (h : IsMartinCode N w Λ (relOf w c g)) :
    martinStage N Λ hw hc hg = codedPoset hw hc hg h := dite_eq_left h

/-- The iterand if no admissible relation is described. -/
theorem martinStage_one (h : ¬IsMartinCode N w Λ (relOf w c g)) :
    martinStage N Λ hw hc hg = onePoset N := dite_eq_right h

/-- The largest condition is the empty set. -/
theorem martinStage_one_eq : (martinStage N Λ hw hc hg).one = ∅ := by
  by_cases h : IsMartinCode N w Λ (relOf w c g)
  · rw [martinStage_code h]; rfl
  · rw [martinStage_one h]; rfl

/-- The order of the iterand. -/
theorem martinStage_le {s t : ZFSet.{u}} : (martinStage N Λ hw hc hg).Le s t ↔
    (IsMartinCode N w Λ (relOf w c g) ∧ ZFSet.pair s t ∈ relOf w c g) ∨
      (¬IsMartinCode N w Λ (relOf w c g) ∧ s = ∅ ∧ t = ∅) := by
  by_cases h : IsMartinCode N w Λ (relOf w c g)
  · rw [martinStage_code h]
    simp only [h, true_and, not_true_eq_false, false_and, or_false]
    exact Iff.rfl
  · rw [martinStage_one h, onePoset_le]
    simp only [h, false_and, not_false_eq_true, true_and, false_or]

end Decode

/-- The product of the poset with one condition and a ccc poset is ccc. -/
theorem onePoset_prod_hasCCC {N : Set ZFSet.{u}} [TransitiveModel N] {T : ForcingPoset N}
    (hT : HasCCC N T) : HasCCC N (b3ProdPoset (onePoset N) T) := by
  intro A hA ha
  have hP := T.P_mem
  have hTA {t : ZFSet.{u}} (h : ZFSet.pair ∅ t ∈ A) : t ∈ T.P :=
    (ZFSet.pair_mem_prod.mp (ha.1 h)).2
  have hB : ZFSet.sep (fun t ↦ ZFSet.pair ∅ t ∈ A) T.P ∈ N := by
    have h0 := empty_mem N
    exact sep_mem_of_definable (by zfdef) hP
  have h0P : (∅ : ZFSet.{u}) ∈ (onePoset N).P := (onePoset N).one_mem_P
  have hform {x : ZFSet.{u}} (hx : x ∈ A) : ∃ t, x = ZFSet.pair ∅ t := by
    obtain ⟨e, he, t, ht, rfl⟩ := ZFSet.mem_prod.mp (ha.1 hx)
    exact ⟨t, by rw [ZFSet.mem_singleton.mp he]⟩
  refine SouslinPair.countable_of_relation (R := fun x t ↦ ∃ e ∈ ({∅} : ZFSet.{u}),
    x = ZFSet.pair e t) hA hB (hT _ hB ⟨ZFSet.sep_subset, fun t ht s hs hne hc ↦ ?_⟩)
    (by have : ({∅} : ZFSet.{u}) ∈ N := singleton_mem (empty_mem N); zfdef) (fun x hx ↦ ?_)
    fun x hx y hy t _ h h' ↦ ?_
  · obtain ⟨htP, htA⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨hsP, hsA⟩ := ZFSet.mem_sep.mp hs
    exact ha.2 _ htA _ hsA (fun he ↦ hne (ZFSet.pair_inj.mp he).2)
      ((b3ProdPoset_compat_iff h0P htP h0P hsP).mpr
        ⟨⟨∅, h0P, (onePoset N).le_refl _ h0P, (onePoset N).le_refl _ h0P⟩, hc⟩)
  · obtain ⟨t, rfl⟩ := hform hx
    exact ⟨t, ZFSet.mem_sep.mpr ⟨hTA hx, hx⟩, ∅, ZFSet.mem_singleton.mpr rfl, rfl⟩
  · obtain ⟨e, he, rfl⟩ := h
    obtain ⟨e', he', rfl⟩ := h'
    rw [ZFSet.mem_singleton.mp he, ZFSet.mem_singleton.mp he']

/-- The first factor of a ccc product is ccc. -/
theorem hasCCC_of_prod {N : Set ZFSet.{u}} [TransitiveModel N] {Q T : ForcingPoset N}
    (h : HasCCC N (b3ProdPoset Q T)) : HasCCC N Q :=
  fun A hA ha ↦ thinIn_fst_of_prod h A hA ha.1 ha.2

section Properties

variable {M : Set ZFSet.{u}} [TransitiveModel M] {T : ForcingPoset M} {θ Λ : ZFSet.{u}}
  {f h : ZFSet.{u} → ZFSet.{u}} {N : Set ZFSet.{u}} [TransitiveModel N] (hMN : M ⊆ N)
  {c g : ZFSet.{u}} (hc : c ∈ N) (hg : g ∈ N)

include hMN in
/-- The identity function on `ω₁` presents a poset on `ω₁`. -/
private theorem exists_identity : ∃ φ ∈ N, ZFSet.IsFunc (aleph1In M) (aleph1In M) φ ∧
    ∀ ξ ∈ aleph1In M, apply φ ξ = ξ := by
  have h1 := hMN (aleph1In_mem (M := M))
  have hm {x y : ZFSet.{u}} : ZFSet.pair x y ∈ ZFSet.pairSep (fun x y ↦ x = y) (aleph1In M)
      (aleph1In M) ↔ x ∈ aleph1In M ∧ x = y := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨a, ha, b, hb, he, rfl⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, rfl⟩
    · rintro ⟨hx, rfl⟩
      exact ⟨x, hx, x, hx, rfl, rfl⟩
  have hf : ZFSet.IsFunc (aleph1In M) (aleph1In M)
      (ZFSet.pairSep (fun x y ↦ x = y) (aleph1In M) (aleph1In M)) := by
    refine ⟨fun z hz ↦ ?_, fun ξ hξ ↦ ⟨ξ, hm.mpr ⟨hξ, rfl⟩, fun y hy ↦ (hm.mp hy).2.symm⟩⟩
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  exact ⟨_, pairSep_mem (by zfdef) h1 h1, hf, fun ξ hξ ↦
    apply_eq_of_mem (isFunction_of_isFunc hf) (hm.mpr ⟨hξ, rfl⟩)⟩

/-- **The product of the iterand with `T` is ccc** in every model in which `T` is ccc. -/
theorem martinStage_prod_hasCCC (hC : IsCode T θ Λ f h) (hT : HasCCC N (T.lift hMN)) :
    HasCCC N (b3ProdPoset (martinStage N Λ (hMN aleph1In_mem) hc hg) (T.lift hMN)) := by
  by_cases hr : IsMartinCode N (aleph1In M) Λ (relOf (aleph1In M) c g)
  · rw [martinStage_code hr]
    obtain ⟨φ, hφ, hφf, hφi⟩ := exists_identity hMN
    refine hC.prod_hasCCC hMN hφ hφf (fun q hq ↦ ⟨q, hq, hφi q hq⟩)
      (R := relOf (aleph1In M) c g) (fun ξ hξ η hη ↦ ?_) hr.2.2.2.2
    rw [hφi ξ hξ, hφi η hη]
    exact Iff.rfl
  · rw [martinStage_one hr]
    exact onePoset_prod_hasCCC hT

/-- A described preorder is admissible if its product with `T` is ccc. -/
theorem isMartinCode_of_prod (hC : IsCode T θ Λ f h) (Q : ForcingPoset N) (hQP : Q.P = aleph1In M)
    (hQ1 : Q.one = ∅) (hQ : HasCCC N (b3ProdPoset Q (T.lift hMN))) :
    IsMartinCode N (aleph1In M) Λ Q.le := by
  obtain ⟨φ, hφ, hφf, hφi⟩ := exists_identity hMN
  refine ⟨hQ1 ▸ hQP ▸ Q.one_mem_P, fun ξ hξ ↦ Q.le_refl ξ (hQP ▸ hξ),
    fun ξ hξ ↦ hQ1 ▸ Q.le_one ξ (hQP ▸ hξ), fun _ _ _ _ _ _ h h' ↦ Q.le_trans h h', ?_⟩
  refine hC.relThin_twistRel hMN hφ (hQP ▸ hφf) (fun q hq ↦ ?_) (fun ξ hξ η hη ↦ ?_) hQ
  · have hq' : q ∈ aleph1In M := hQP ▸ hq
    exact ⟨q, hq', hφi q hq'⟩
  · rw [hφi ξ hξ, hφi η hη]
    exact Iff.rfl

include hMN in
/-- The countable ordinals of a smaller model are hereditarily countable. -/
private theorem aleph1_hered : aleph1In M ⊆ heredCardLtIn N (aleph1In N) := by
  intro ξ hξ
  obtain ⟨e, he, hi⟩ := isCountableIn_of_mem_aleph1In hξ
  have hξN := hMN (trans aleph1In_mem hξ)
  have hcN : IsCountableIn N ξ := ⟨e, hMN he, hi⟩
  have hξo : ZFSet.IsOrdinal ξ := isOrdinal_aleph1In.mem hξ
  have hno : ¬aleph1In N ⊆ ξ := fun hs ↦
    not_isCountableIn_aleph1In (isCountableIn_of_subset aleph1In_mem hξN hs hcN)
  refine ordinal_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In ?_
  rcases hξo.mem_trichotomous (isOrdinal_aleph1In (M := N)) with h | h | h
  · exact h
  · exact (hno (h ▸ fun _ h ↦ h)).elim
  · exact (hno (hξo.isTransitive _ h)).elim

/-- The iterand satisfies the isomorphism condition in every model in which `T` is ccc. -/
theorem martinStage_isPicIn (hC : IsCode T θ Λ f h) :
    IsPicIn N (martinStage N Λ (hMN aleph1In_mem) hc hg) := by
  by_cases hr : IsMartinCode N (aleph1In M) Λ (relOf (aleph1In M) c g)
  · rw [martinStage_code hr]
    refine isPicIn_of_countable (isProperIn_of_hasCCC _ (hasCCC_of_prod (T := T.lift hMN) ?_))
      (aleph1_hered hMN)
    obtain ⟨φ, hφ, hφf, hφi⟩ := exists_identity hMN
    refine hC.prod_hasCCC hMN hφ hφf (fun q hq ↦ ⟨q, hq, hφi q hq⟩)
      (R := relOf (aleph1In M) c g) (fun ξ hξ η hη ↦ ?_) hr.2.2.2.2
    rw [hφi ξ hξ, hφi η hη]
    exact Iff.rfl
  · rw [martinStage_one hr]
    refine isPicIn_of_countable onePoset_finitelyDecisive.isProper fun x hx ↦ ?_
    rw [ZFSet.mem_singleton.mp hx]
    exact empty_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In omega_mem_aleph1In

end Properties

/-! ### The formula -/

/-- The variable `0` is the described relation and the variable `1` its twist, for the formula
below. -/
def DescribedOn (W : Set ZFSet.{u}) (R S : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  (∀ z ∈ W, z ∈ R ↔ (∃ a ∈ ρ 2, ∃ b ∈ ρ 2, z = ZFSet.pair a b) ∧ ∃ p ∈ ρ 10,
    ZFSet.pair p z ∈ ρ 9) ∧
  ∀ z ∈ W, z ∈ S ↔ (∃ a ∈ ρ 2, ∃ b ∈ ρ 2, z = ZFSet.pair a b) ∧ ∃ v ∈ R, ZFSet.pair z v ∈ ρ 4

/-- The relation `R` with the twist `S` is admissible, for the formula below. -/
def AdmissibleOn (W : Set ZFSet.{u}) (R S : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ρ 3 ∈ ρ 2 ∧ (∀ ξ ∈ ρ 2, ZFSet.pair ξ ξ ∈ R) ∧ (∀ ξ ∈ ρ 2, ZFSet.pair ξ (ρ 3) ∈ R) ∧
    (∀ ξ ∈ ρ 2, ∀ η ∈ ρ 2, ∀ ζ ∈ ρ 2, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R →
      ZFSet.pair ξ ζ ∈ R) ∧
    ∀ A ∈ W, A ⊆ ρ 2 → (∀ ξ ∈ A, ∀ η ∈ A, ¬ξ = η → ∀ ζ ∈ ρ 2,
      ¬(ZFSet.pair ζ ξ ∈ S ∧ ZFSet.pair ζ η ∈ S)) → HasInjectionIn W A (ρ 6)

/-- The formula for the order. -/
def MartinOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  (∃ R ∈ W, ∃ S ∈ W, (DescribedOn W R S ρ ∧ AdmissibleOn W R S ρ) ∧ ZFSet.pair (ρ 0) (ρ 1) ∈ R) ∨
    (¬(∃ R ∈ W, ∃ S ∈ W, DescribedOn W R S ρ ∧ AdmissibleOn W R S ρ) ∧ ρ 0 = ρ 3 ∧ ρ 1 = ρ 3)

open CanjarIteration in
private theorem pure_body : PureFormula (fun W (ρ : ℕ → ZFSet.{u}) ↦
    DescribedOn W (ρ 1) (ρ 0) (fun i ↦ ρ (i + 2)) ∧
      AdmissibleOn W (ρ 1) (ρ 0) fun i ↦ ρ (i + 2)) := by
  unfold DescribedOn AdmissibleOn
  refine .and (.and (pure_all ((PureDelta0.mem 0 2).toPureFormula.iff (.and ?_ ?_)))
    (pure_all ((PureDelta0.mem 0 1).toPureFormula.iff (.and ?_ ?_)))) ?_
  · exact pure_bex 5 (pure_bex 6 (PureDelta0.isPair 1 0 2).toPureFormula)
  · pure_terms
  · exact pure_bex 5 (pure_bex 6 (PureDelta0.isPair 1 0 2).toPureFormula)
  · pure_terms
  · refine .and ?_ (.and ?_ (.and ?_ (.and ?_ (pure_all (.imp ?_ (.imp ?_ ?_))))))
    · pure_terms
    · pure_terms
    · pure_terms
    · pure_terms
    · pure_terms
    · exact pure_ball 0 (pure_ball 1 (.imp (PureDelta0.eq 1 0).toPureFormula.not (by pure_terms)))
    · exact PureFormula.hasInjectionIn 0 9

open CanjarIteration in
/-- The order is given by a formula. -/
theorem pure_martinOn : PureFormula (MartinOn.{u}) := by
  unfold MartinOn
  exact (pure_ex (pure_ex (pure_body.and (PureDelta0.pair_mem 2 3 1).toPureFormula))).or
    ((pure_ex (pure_ex pure_body)).not.and ((PureDelta0.eq 0 3).toPureFormula.and
      (PureDelta0.eq 1 3).toPureFormula))

section Spec

variable (M : CTM.{u}) {Λ : ZFSet.{u}} (hΛ : Λ ∈ M.carrier)

/-- The parameters of the formula. -/
def martinPar (Λ : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 2 => aleph1In M.carrier
  | 4 => Λ
  | 6 => ZFSet.omega
  | _ => ∅

variable {M} in
include hΛ in
/-- The formula describes the order of the iterand. -/
theorem martinOn_iff {N : Set ZFSet.{u}} [TransitiveModel N] (hN : M.carrier ⊆ N)
    {c g : ZFSet.{u}} (hc : c ∈ N) (hg : g ∈ N) {σ τ : ZFSet.{u}} :
    MartinOn N (assign (martinPar M Λ) c g σ τ) ↔
      (martinStage N Λ (hN aleph1In_mem) hc hg).Le σ τ := by
  let w := aleph1In M.carrier
  have hw : w ∈ N := hN aleph1In_mem
  have hR : relOf w c g ∈ N := relOf_mem hw hc hg
  have hΛN := hN hΛ
  have hS : twistRel w Λ (relOf w c g) ∈ N := sep_mem_of_definable (by zfdef) (prod_mem hw hw)
  have hsep {X : ZFSet.{u}} (hX : X ∈ N) {P : ZFSet.{u} → Prop}
      (hY : ZFSet.sep P (ZFSet.prod w w) ∈ N) :
      (∀ z ∈ N, z ∈ X ↔ (∃ a ∈ w, ∃ b ∈ w, z = ZFSet.pair a b) ∧ P z) ↔
        X = ZFSet.sep P (ZFSet.prod w w) := by
    have hi (z : ZFSet.{u}) : z ∈ ZFSet.sep P (ZFSet.prod w w) ↔
        (∃ a ∈ w, ∃ b ∈ w, z = ZFSet.pair a b) ∧ P z := by
      rw [ZFSet.mem_sep, ZFSet.mem_prod]
    refine ⟨fun h ↦ ZFSet.ext fun z ↦ ⟨fun hz ↦ (hi z).mpr ((h z (trans hX hz)).mp hz),
      fun hz ↦ (h z (trans hY hz)).mpr ((hi z).mp hz)⟩, ?_⟩
    rintro rfl z -
    exact hi z
  have key (R) (hRN : R ∈ N) (S) (hSN : S ∈ N) :
      DescribedOn N R S (assign (martinPar M Λ) c g σ τ) ∧
        AdmissibleOn N R S (assign (martinPar M Λ) c g σ τ) ↔
      (R = relOf w c g ∧ S = twistRel w Λ (relOf w c g)) ∧ IsMartinCode N w Λ (relOf w c g) := by
    have h1 : DescribedOn N R S (assign (martinPar M Λ) c g σ τ) ↔
        R = relOf w c g ∧ S = twistRel w Λ (relOf w c g) := by
      refine (and_congr_left' (hsep hRN hR)).trans (and_congr_right fun he ↦ ?_)
      subst he
      exact hsep hSN hS
    rw [h1]
    refine and_congr_right fun ⟨h, h'⟩ ↦ ?_
    subst h h'
    exact Iff.rfl
  have hex : (∃ R ∈ N, ∃ S ∈ N, DescribedOn N R S (assign (martinPar M Λ) c g σ τ) ∧
      AdmissibleOn N R S (assign (martinPar M Λ) c g σ τ)) ↔ IsMartinCode N w Λ (relOf w c g) :=
    ⟨fun ⟨R, hR, S, hS, h⟩ ↦ ((key R hR S hS).mp h).2,
      fun h ↦ ⟨_, hR, _, hS, (key _ hR _ hS).mpr ⟨⟨rfl, rfl⟩, h⟩⟩⟩
  rw [martinStage_le, MartinOn, hex]
  refine or_congr ⟨?_, fun ⟨h, h'⟩ ↦ ⟨_, hR, _, hS,
    (key _ hR _ hS).mpr ⟨⟨rfl, rfl⟩, h⟩, h'⟩⟩ Iff.rfl
  rintro ⟨R, hRN, S, hSN, h, h'⟩
  obtain ⟨⟨rfl, -⟩, ht⟩ := (key R hRN S hSN).mp h
  exact ⟨ht, h'⟩

/-- The posets given by the described relations. -/
def martinData : Described M.carrier where
  form := MartinOn
  par := martinPar M Λ
  X := aleph1In M.carrier
  one := ∅
  pure := pure_martinOn
  par_mem i := by
    unfold martinPar
    split
    exacts [aleph1In_mem, hΛ, omega_mem, empty_mem _]
  X_mem := aleph1In_mem
  one_mem := empty_mem _
  one_subset := ZFSet.empty_subset _
  poset := fun N _ hN _ _ hc hg ↦ martinStage N Λ (hN aleph1In_mem) hc hg
  poset_one := fun _ _ _ _ _ _ _ ↦ martinStage_one_eq
  poset_subset := fun N _ hN c g hc hg p hp ↦ by
    by_cases h : IsMartinCode N (aleph1In M.carrier) Λ (relOf (aleph1In M.carrier) c g)
    · rw [martinStage_code h] at hp
      exact isOrdinal_aleph1In.isTransitive _ hp
    · rw [martinStage_one h] at hp
      rw [ZFSet.mem_singleton.mp hp]
      exact ZFSet.empty_subset _
  form_iff := fun _ _ hN _ _ hc hg _ _ _ _ ↦ martinOn_iff hΛ hN hc hg

variable {M} {b : ZFSet.{u}} (hb : b ∈ M.carrier) {T : ForcingPoset M.carrier} {θ : ZFSet.{u}}
  {f h : ZFSet.{u} → ZFSet.{u}}

/-- The iterands satisfy the isomorphism condition. -/
theorem supplies_martin_isPicIn (hC : IsCode T θ Λ f h) :
    Supplies ((martinData M hΛ).spec hb) fun N Q ↦ IsPicIn N.carrier Q :=
  (martinData M hΛ).supplies_spec hb fun _ hN _ _ hc hg ↦ martinStage_isPicIn hN hc hg hC

/-- The names of the conditions are small. -/
theorem martin_names_small {P : ForcingPoset M.carrier} (hcc : HasAleph2CC M.carrier P)
    (hs : P.P ⊆ PartitionForcing.Small M.carrier) :
    (martinData M hΛ).names P.P P.le ⊆ PartitionForcing.Small M.carrier :=
  (martinData M hΛ).names_small hcc hs (fun _ hξ ↦ ordinal_mem_heredCardLtIn aleph2In_mem
    isCardinalIn_aleph2In (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hξ))
    (hasInjectionIn_of_subset aleph1In_mem fun _ h ↦ h)

/-- **The iterands preserve the Souslin tree** with the given code. -/
theorem supplies_martin_souslin {S : ZFSet.{u}} (hS : S ∈ M.carrier)
    (hT : IsBinarySouslinTreeIn M.carrier S)
    (hC : IsCode (b3SouslinTreePoset S hS hT) θ Λ f h) :
    Supplies ((martinData M hΛ).spec hb) fun N Q ↦ IsBinarySouslinTreeIn N.carrier S →
      ∀ H (hH : IsGeneric Q H), IsBinarySouslinTreeIn (N.extend Q hH).carrier S :=
  (martinData M hΛ).supplies_spec hb fun N hN _ _ hc hg hTN _ hH ↦
    b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree N _ (hN hS) hTN
      (martinStage_prod_hasCCC hN hc hg hC (b3SouslinTreePoset_hasCCC S (hN hS) hTN)) hH

end Spec

end TopologyByExample.Forcing.CodedMartin
