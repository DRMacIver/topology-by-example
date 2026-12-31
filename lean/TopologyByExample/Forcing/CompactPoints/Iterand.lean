/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AddOmegaTwo.ChainCondition
public import TopologyByExample.Forcing.CompactPoints.OneStep
public import TopologyByExample.Forcing.FarRelationRows.GuessForm

/-!
# Iterands for two consecutive steps

Let `Ψ` be a formula about a relation between sets of natural numbers of a model and a larger
model.

* `AfterF hΨ`: the formula which says that some good poset makes `Ψ` true in all its extensions.
* `afterF_iff`: the meaning of this formula in a model of `2^ℵ₁ ≤ ℵ₂`.
* `choiceAt hΨ B`: the iterand which at a stage `β` makes `Ψ` true for the relation which was
  guessed at the stage `⋃ (s β)`, if some good poset does so. Here `s` is a definable function.
* `choiceAt_of_poset`: this iterand has the required property.
* `choiceWith`: the same choice with a fixed parameter in place of `ω₁`.

If the iterand for `AfterF hΨ` is used at one stage and the iterand for `Ψ` at the next, then `Ψ`
becomes true whenever this can be done by two good posets.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration CanjarIteration NamedOrder RowHitting StageReflect
open MillerReflect SymmetricSystems FarRelationRows

/-! ### Orders and small sets of ordinals -/

/-- The set `r` is an order on `X` with the largest element `e`. -/
def OrderOnF (X e r : ZFSet.{u}) : Prop :=
  (∀ z ∈ r, ∃ x ∈ X, ∃ y ∈ X, z = ZFSet.pair x y) ∧ ZFSet.pair e e ∈ r ∧
    (∀ x ∈ X, ∀ y ∈ X, ZFSet.pair x y ∈ r → (ZFSet.pair x x ∈ r ∧ ZFSet.pair y y ∈ r) ∧
      ZFSet.pair x e ∈ r) ∧
    ∀ x ∈ X, ∀ y ∈ X, ∀ z ∈ X, ZFSet.pair x y ∈ r → ZFSet.pair y z ∈ r → ZFSet.pair x z ∈ r

theorem orderOnF_iff {X r : ZFSet.{u}} : OrderOnF X ∅ r ↔ IsOrderOn X r := by
  refine and_congr ⟨fun h z hz ↦ ?_, fun h z hz ↦ ZFSet.mem_prod.mp (h hz)⟩ Iff.rfl
  exact ZFSet.mem_prod.mpr (h z hz)

theorem pure_orderOnF (X e r : ℕ) :
    PureFormula fun _ (ρ : ℕ → ZFSet.{u}) ↦ OrderOnF (ρ X) (ρ e) (ρ r) := by
  have h : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ OrderOnF (ρ X) (ρ e) (ρ r) :=
    .and (.ball r (.bex (X + 1) (.bex (X + 2) (.isPair 1 0 2)))) (.and (.pair_mem e e r) (.and
      (.ball X (.ball (X + 1) (.imp (.pair_mem 1 0 (r + 2)) (.and (.and (.pair_mem 1 1 (r + 2))
        (.pair_mem 0 0 (r + 2))) (.pair_mem 1 (e + 2) (r + 2))))))
      (.ball X (.ball (X + 1) (.ball (X + 2) (.imp (.pair_mem 2 1 (r + 3))
        (.imp (.pair_mem 1 0 (r + 3)) (.pair_mem 2 0 (r + 3)))))))))
  exact h.toPureFormula

/-- The set `X` consists of `e` and of pairs of ordinals which are not larger than `o`. -/
def PairsF (T : Set ZFSet.{u}) (o e X : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, x = e ∨ ∃ s ∈ T, ZFSet.IsOrdinal s ∧ (∀ a ∈ s, HasInjectionIn T a o) ∧
    ∃ a ∈ s, ∃ b ∈ s, x = ZFSet.pair a b

theorem pure_pairsF (o e X : ℕ) :
    PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ PairsF T (ρ o) (ρ e) (ρ X) :=
  pure_ball X (.or (PureDelta0.eq 0 (e + 1)).toPureFormula (pure_ex (.and
    (PureDelta0.isOrdinal 0).toPureFormula (.and (pure_ball 0
      (PureFormula.hasInjectionIn 0 (o + 3))) (pure_bex 0 (pure_bex 1
        (PureDelta0.isPair 1 0 3).toPureFormula))))))

theorem PairsF.small {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}
    (h : PairsF V (aleph1In V) ∅ X) : X ⊆ PartitionForcing.Small V := by
  intro x hx
  rcases h x hx with rfl | ⟨s, hs, hso, hsi, a, ha, b, hb, rfl⟩
  · exact PartitionForcing.small_empty
  have key {i} (hi : i ∈ s) : i ∈ PartitionForcing.Small V := by
    have h1 := aleph1In_mem (M := V)
    have hiV : i ∈ V := TransitiveModel.trans hs hi
    refine ordinal_mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In (by_contra fun hno ↦ ?_)
    have hsub : aleph2In V ⊆ i := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hso.mem hi) (isOrdinal_aleph2In (M := V)) with
        h | h | h
      exacts [(hno h).elim, h.symm.subset, (hso.mem hi).isTransitive _ h]
    exact not_hasInjectionIn_cardSuccIn h1 (hasInjectionIn_trans aleph2In_mem hiV h1
      (hasInjectionIn_of_subset aleph2In_mem hsub) (hsi i hi))
  exact PartitionForcing.small_pair (key ha) (key hb)

theorem pairsF_pairs {V : Set ZFSet.{u}} [TransitiveModel V] :
    PairsF V (aleph1In V) ∅ (pairs (aleph2In V)) := by
  intro x hx
  rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
  · exact .inl rfl
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hx
  exact .inr ⟨_, aleph2In_mem, isOrdinal_aleph2In, fun i hi ↦
    hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hi, a, ha, b, hb, rfl⟩

/-! ### The formula -/

variable {Ψ : Set ZFSet.{u} → ZFSet.{u} → Prop}
  (hΨ : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ Ψ T (ρ 0))

/-- **Some good poset makes `Ψ` true.** The set `x` consists of the first uncountable cardinal, a
set and a relation. -/
def AfterF (T : Set ZFSet.{u}) (x : ZFSet.{u}) : Prop :=
  ∃ o ∈ T, ∃ p ∈ T, ∃ q ∈ T, ∃ C ∈ T, q = ZFSet.pair o p ∧ x = ZFSet.pair q C ∧
    ∃ e ∈ T, e = ∅ ∧ ∃ X ∈ T, ∃ r ∈ T, ∃ R ∈ T, PairsF T o e X ∧ OrderOnF X e r ∧
      (FieldF T r R ∧ PicF T R r ∧ TotF T R r) ∧ guessPsi hΨ T (envCons R (envCons r fun _ ↦ x))

theorem pure_afterF : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ AfterF hΨ T (ρ 0) := by
  have hpsi : PureFormula (guessPsi hΨ) :=
    (modelFormula_forcedF.{u} hΨ.exists_formula.choose 0 1 2).choose_spec.1
  unfold AfterF
  refine pure_ex (pure_ex (pure_ex (pure_ex (.and (PureDelta0.isPair 3 2 1).toPureFormula (.and
    (PureDelta0.isPair 1 0 4).toPureFormula (pure_ex (.and (PureDelta0.isEmpty 0).toPureFormula
      (pure_ex (pure_ex (pure_ex (.and (pure_pairsF 7 3 2) (.and (pure_orderOnF 2 3 1) (.and
        (.and (pure_fieldF 1 0) (.and (pure_picF 0 1) (pure_totF 0 1))) ?_)))))))))))))
  refine (hpsi.reindex (fun | 0 => 0 | 1 => 1 | _ => 8)).of_iff fun T _ ρ _ ↦ ?_
  refine Iff.of_eq (congrArg _ ?_)
  funext i
  rcases i with _ | _ | i <;> rfl

/-- **The meaning of the formula.** -/
theorem afterF_iff (N : CTM.{u}) (hpw : PowerOneLeTwoIn N.carrier) {p C : ZFSet.{u}}
    (hp : p ∈ N.carrier)
    (hC : C ∈ N.carrier) :
    AfterF hΨ N.carrier (ZFSet.pair (ZFSet.pair (aleph1In N.carrier) p) C) ↔
      ∃ Q : ForcingPoset N.carrier, GoodPoset N Q ∧ ∀ H (hH : IsGeneric Q H),
        Ψ (N.extend Q hH).carrier (ZFSet.pair (ZFSet.pair (aleph1In N.carrier) p) C) := by
  have ho : aleph1In N.carrier ∈ N.carrier := aleph1In_mem
  have hq := pair_mem ho hp
  have hx := pair_mem hq hC
  constructor
  · rintro ⟨o, -, p', -, _, -, C', -, rfl, he, _, -, rfl, X, hX, r, hr, R, hR, h1, h2,
      ⟨h3, h4, h5⟩, h6⟩
    obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    have hor := orderOnF_iff.mp h2
    obtain rfl := (fieldF_iff hX hr hor hR).mp h3
    let Q := orderPoset hX hr hor
    exact ⟨Q, ⟨fun a ha ↦ h1.small (mem_orderPoset.mp ha).1, (picF_iff Q).mp h4,
      (totF_iff Q).mp h5⟩, (guessPsi_iff hΨ N Q rfl hx).mp h6⟩
  · rintro ⟨Q, hQ, h⟩
    obtain ⟨r, hr, hor, π, D, h1, h2⟩ := exists_copy Q (code_mem_hered hpw Q hQ.small)
    have hX := pairs_mem (V := N.carrier) aleph2In_mem
    let Q' := orderPoset hX hr hor
    refine ⟨_, ho, p, hp, _, hq, C, hC, rfl, rfl, ∅, empty_mem _, rfl, _, hX, r, hr, Q'.P, Q'.P_mem,
      pairsF_pairs, orderOnF_iff.mpr hor, ⟨(fieldF_iff hX hr hor Q'.P_mem).mpr rfl,
        (picF_iff Q').mpr (h1 hQ.pic), (totF_iff Q').mpr (h2 hQ.totallyProper)⟩,
          (guessPsi_iff hΨ N Q' rfl hx).mpr fun H hH ↦ ?_⟩
    obtain ⟨H', hH', he⟩ := D.exists_extend hH
    exact he ▸ h H' hH'

/-! ### The iterand -/

variable {M : CTM.{u}} (B : FarRelationRows.Book M) {s : ZFSet.{u} → ZFSet.{u}}
  (hs : ∀ β ∈ M.carrier, s β ∈ M.carrier)
  (hsd : DefinablePred M.carrier fun ρ ↦ ρ 0 = s (ρ 1))

/-- Choose a poset for the guessed relation and the ground parameter `z`. -/
def choiceWith {z : ZFSet.{u}} (hz : z ∈ M.carrier) : Choice M (Pairs M) where
  form := GuessForm hΨ
  par
    | 0 => ZFSet.omega
    | _ => z
  aux β P _ := stageName B (s β) P
  pure := pure_guessForm hΨ
  par_mem i := by
    rcases i with _ | i
    exacts [omega_mem, hz]
  X_mem := pairs_mem aleph2In_mem
  X_small := pairs_small
  empty_mem_X := ZFSet.mem_insert _ _
  aux_mem hβ hP _ := stageName_mem B (hs _ hβ) hP
  definable_aux := by
    refine (DefinablePred.ex (hsd.and ((definable_stageName B).reindex
      (fun | 0 => 0 | 1 => 2 | _ => 4)))).of_iff fun ρ hρ ↦ ?_
    constructor
    · rintro ⟨x, -, hx, h⟩
      change x = s (ρ 0) at hx
      change ρ 3 = stageName B x (ρ 1) at h
      rwa [hx] at h
    · exact fun h ↦ ⟨_, hs _ (hρ 0), rfl, h⟩
  isName_aux hβ P ho := isName_stageName B P ho (hs _ hβ)

theorem supplies_choiceWith {z : ZFSet.{u}} (hz : z ∈ M.carrier) :
    Supplies (choiceWith hΨ B hs hsd hz).orders.spec fun N Q ↦
    IsPicIn N.carrier Q ∧ TotallyProper N.carrier Q := by
  refine supplies_of_form _ fun β hβ P ho G hG r hX hr hor h ↦ ?_
  rcases h with h | h
  · exact GuessForm.good hΨ hX hr hor h
  · exact ⟨isPicIn_trivial h, totallyProper_trivial h⟩

/-- **The iterand which makes `Ψ` true** for the relation guessed at the stage `⋃ (s β)`. -/
def choiceAt : Choice M (Pairs M) := choiceWith hΨ B hs hsd aleph1In_mem

/-- The iterand satisfies the isomorphism condition and is totally proper. -/
theorem supplies_choiceAt : Supplies (choiceAt hΨ B hs hsd).orders.spec fun N Q ↦
    IsPicIn N.carrier Q ∧ TotallyProper N.carrier Q :=
  supplies_choiceWith hΨ B hs hsd aleph1In_mem

section Stage

variable {β : ZFSet.{u}} (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier)
  (ho : P.one = ∅) {G : Set ZFSet.{u}} (hG : IsGeneric P G)

/-- The choice with a parameter succeeds whenever some good order works. -/
theorem choiceWith_of_poset {z : ZFSet.{u}} (hz : z ∈ M.carrier) (hcc : HasAleph2CC M.carrier P)
    (hPs : P.P ⊆ PartitionForcing.Small M.carrier) (hpw : PowerOneLeTwoIn (M.extend P hG).carrier)
    (h2 : aleph2In (M.extend P hG).carrier = aleph2In M.carrier)
    (Q : ForcingPoset (M.extend P hG).carrier)
    (hQs : Q.P ⊆ PartitionForcing.Small (M.extend P hG).carrier)
    (hQp : IsPicIn (M.extend P hG).carrier Q) (hQt : TotallyProper (M.extend P hG).carrier Q)
    (hQ : ∀ H (hH : IsGeneric Q H), Ψ ((M.extend P hG).extend _ hH).carrier
      (ZFSet.pair (ZFSet.pair z
        (powersetIn (M.extend P hG).carrier ZFSet.omega)) (decodeRel (M.extend P hG).carrier
          (ZFSet.sUnion (s β))
        (val G (guessName B (ZFSet.sUnion (s β)) P.P)))))
    {H : Set ZFSet.{u}}
    (hH : IsGeneric ((choiceWith hΨ B hs hsd hz).orders.stagePoset P ho hG hβ) H) :
    Ψ ((M.extend P hG).extend _ hH).carrier
      (ZFSet.pair (ZFSet.pair z
        (powersetIn (M.extend P hG).carrier ZFSet.omega)) (decodeRel (M.extend P hG).carrier
          (ZFSet.sUnion (s β))
        (val G (guessName B (ZFSet.sUnion (s β)) P.P)))) := by
  let N := M.extend P hG
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension P hG.one_mem
  have hα : ZFSet.sUnion (s β) ∈ N.carrier := hMN (sUnion_mem (hs β hβ))
  have hc := guessName_mem_codes B P ho (sUnion_mem (hs β hβ))
  have hY : val G (guessName B (ZFSet.sUnion (s β)) P.P) ∈ N.carrier :=
    ⟨_, guessName_mem B (sUnion_mem (hs β hβ)) P.P_mem,
      MillerReflect.code_name P triples_mem hc, rfl⟩
  let E := choiceWith hΨ B hs hsd hz
  have hv : val G (E.aux β P.P P.le) = ZFSet.pair (ZFSet.sUnion (s β))
      (val G (guessName B (ZFSet.sUnion (s β)) P.P)) := val_stageName B (ho ▸ hG.one_mem)
  have key {r : ZFSet.{u}} (hr : r ∈ N.carrier) (hor : IsOrderOn (Pairs M) r) :=
    guessForm_iff_of_mem hΨ N (par := E.par) rfl (hMN hz)
      (hMN (pairs_mem aleph2In_mem)) hr hor hα hY
  obtain ⟨r, hr, hor, π, C, hp, ht⟩ := exists_copy Q (code_mem_hered hpw Q hQs)
  have hor' : IsOrderOn (pairs (aleph2In M.carrier)) r := by rwa [h2] at hor
  have hex : E.form N.carrier (vars r (val G (E.aux β P.P P.le)) E.par) := by
    rw [hv]
    refine (key hr hor').mpr ?_
    revert C hp ht
    generalize pairs_mem (V := N.carrier) aleph2In_mem = hX
    revert hor hX
    rw [h2]
    intro hor hX C hp ht
    refine ⟨⟨hp hQp, ht hQt⟩, fun H hH ↦ ?_⟩
    obtain ⟨H', hH', he⟩ := C.exists_extend hH
    exact he ▸ hQ H' hH'
  have h := form_of_exists E hβ P ho hcc hPs hG ⟨r, hr, hor', hex⟩
  rw [hv] at h
  exact ((key _ _).mp h).2 H hH

/-- **The iterand makes `Ψ` true** if some poset of small conditions does so. -/
theorem choiceAt_of_poset (hcc : HasAleph2CC M.carrier P)
    (hPs : P.P ⊆ PartitionForcing.Small M.carrier) (hpw : PowerOneLeTwoIn (M.extend P hG).carrier)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (h2 : aleph2In (M.extend P hG).carrier = aleph2In M.carrier)
    (Q : ForcingPoset (M.extend P hG).carrier)
    (hQs : Q.P ⊆ PartitionForcing.Small (M.extend P hG).carrier)
    (hQp : IsPicIn (M.extend P hG).carrier Q) (hQt : TotallyProper (M.extend P hG).carrier Q)
    (hQ : ∀ H (hH : IsGeneric Q H), Ψ ((M.extend P hG).extend _ hH).carrier
      (ZFSet.pair (ZFSet.pair (aleph1In (M.extend P hG).carrier)
        (powersetIn (M.extend P hG).carrier ZFSet.omega)) (decodeRel (M.extend P hG).carrier
          (ZFSet.sUnion (s β))
        (val G (guessName B (ZFSet.sUnion (s β)) P.P)))))
    {H : Set ZFSet.{u}} (hH : IsGeneric ((choiceAt hΨ B hs hsd).orders.stagePoset P ho hG hβ) H) :
    Ψ ((M.extend P hG).extend _ hH).carrier
      (ZFSet.pair (ZFSet.pair (aleph1In (M.extend P hG).carrier)
        (powersetIn (M.extend P hG).carrier ZFSet.omega)) (decodeRel (M.extend P hG).carrier
          (ZFSet.sUnion (s β))
        (val G (guessName B (ZFSet.sUnion (s β)) P.P)))) := by
  rw [h1] at hQ ⊢
  exact choiceWith_of_poset hΨ B hs hsd hβ P ho hG aleph1In_mem hcc hPs hpw h2 Q
    hQs hQp hQt hQ hH

end Stage

end TopologyByExample.Forcing.CompactPoints
