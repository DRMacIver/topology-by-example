/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AddOmegaTwo.ChainCondition
public import TopologyByExample.Forcing.FarRelationRows.FreeForm
public import TopologyByExample.Forcing.FarRelationRows.Guess
public import TopologyByExample.Forcing.FarRelationRows.SmallCopy

/-!
# Iterands for guessed relations

Let `Ψ` be a formula about a relation between sets of natural numbers of a model and a larger
model. We define an iterand which, at a stage `β`, is an order which satisfies the isomorphism
condition, is totally proper and makes `Ψ` true for the relation which was guessed two stages
before, if there is such an order.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel ProperIteration CanjarIteration NamedOrder RowHitting StageReflect
open MillerReflect SymmetricSystems

/-! ### Decoding in larger models -/

/-- The described relation does not depend on the model. -/
theorem decodeRel_eq {K L : Set ZFSet.{u}} [TransitiveModel K] [TransitiveModel L] (hKL : K ⊆ L)
    {α Y : ZFSet.{u}} (hα : α ∈ K) (hY : Y ∈ K) : decodeRel L α Y = decodeRel K α Y := by
  have hω : ZFSet.omega.{u} ∈ K := omega_mem
  have h0 := empty_mem K
  have hdown {a x : ZFSet.{u}} (ha : a ∈ powersetIn L ZFSet.omega) (hx : x ∈ α)
      (h : ∀ k ∈ ZFSet.omega, k ∈ a ↔ ZFSet.pair x (ZFSet.pair k ∅) ∈ Y) :
      a ∈ powersetIn K ZFSet.omega := by
    have hs := ((mem_powersetIn (hKL hω)).mp ha).2
    refine (mem_powersetIn hω).mpr ⟨?_, hs⟩
    have hxK := trans hα hx
    have he : a = ZFSet.sep (fun k ↦ ZFSet.pair x (ZFSet.pair k ∅) ∈ Y) ZFSet.omega :=
      ZFSet.ext fun k ↦ ⟨fun hk ↦ ZFSet.mem_sep.mpr ⟨hs hk, (h k (hs hk)).mp hk⟩, fun hk ↦
        (h k (ZFSet.mem_sep.mp hk).1).mpr (ZFSet.mem_sep.mp hk).2⟩
    rw [he]
    exact sep_mem_of_definable (by zfdef) hω
  have hup {a : ZFSet.{u}} (ha : a ∈ powersetIn K ZFSet.omega) : a ∈ powersetIn L ZFSet.omega :=
    let ⟨h, h'⟩ := (mem_powersetIn hω).mp ha
    (mem_powersetIn (hKL hω)).mpr ⟨hKL h, h'⟩
  ext z
  unfold decodeRel
  rw [ZFSet.mem_sep, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, a, ha, b, hb, rfl, x, hx, y, hy, hxy, hax, hby⟩
    have ha := hdown ha hx hax
    have hb := hdown hb hy hby
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, a, ha, b, hb, rfl, x, hx, y, hy, hxy, hax, hby⟩
  · rintro ⟨-, a, ha, b, hb, rfl, h⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hup ha, hup hb⟩, a, hup ha, b, hup hb, rfl, h⟩

/-! ### The formula -/

variable {Ψ : Set ZFSet.{u} → ZFSet.{u} → Prop}
  (hΨ : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ Ψ T (ρ 0))

/-- The formula which says that each generic extension satisfies `Ψ`. -/
def guessPsi : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop :=
  (modelFormula_forcedF.{u} hΨ.exists_formula.choose 0 1 2).choose

theorem guessPsi_iff (N : CTM.{u}) (P : ForcingPoset N.carrier) (ho : P.one = ∅)
    {x : ZFSet.{u}} (hx : x ∈ N.carrier) :
    guessPsi hΨ N.carrier (envCons P.P (envCons P.le fun _ ↦ x)) ↔
      ∀ H (hH : IsGeneric P H), Ψ (N.extend P hH).carrier x := by
  have hs := (modelFormula_forcedF.{u} hΨ.exists_formula.choose 0 1 2).choose_spec
  refine (hs.2 N.carrier N.model _ ?_).trans
    (forcedF_iff (fun T _ ↦
      hΨ.exists_formula.choose_spec T TransitiveModel.trans) N P ho hx)
  rintro (_ | _ | i)
  exacts [P.P_mem, P.le_mem, hx]

/-- **The formula for the orders which make `Ψ` true.** The variables are the order, the pair
of an ordinal and a set of triples, the set `ω` and a parameter, usually `ω₁`. -/
def GuessForm (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ R ∈ T, (FieldF T (ρ 0) R ∧ PicF T R (ρ 0) ∧ TotF T R (ρ 0)) ∧ ∃ α ∈ T, ∃ Y ∈ T,
    ρ 1 = ZFSet.pair α Y ∧ ∃ e ∈ T, e = ∅ ∧ ∃ p ∈ T, ∃ F ∈ T, DecodeF T (ρ 2) e α Y p F ∧
      ∃ q ∈ T, q = ZFSet.pair (ρ 3) p ∧ ∃ x ∈ T, x = ZFSet.pair q F ∧
        guessPsi hΨ T (envCons R (envCons (ρ 0) fun _ ↦ x))

theorem pure_guessForm : PureFormula (GuessForm hΨ) := by
  have hpsi : PureFormula (guessPsi hΨ) :=
    (modelFormula_forcedF.{u} hΨ.exists_formula.choose 0 1 2).choose_spec.1
  refine pure_ex (.and (.and (pure_fieldF 1 0) (.and (pure_picF 0 1) (pure_totF 0 1)))
    (pure_ex (pure_ex (.and (PureDelta0.isPair 1 0 4).toPureFormula (pure_ex (.and
      (PureDelta0.isEmpty 0).toPureFormula (pure_ex (pure_ex (.and (pure_decodeF 8 2 4 3 1 0)
        (pure_ex (.and (PureDelta0.isPair 10 2 0).toPureFormula (pure_ex (.and
          (PureDelta0.isPair 1 2 0).toPureFormula ?_)))))))))))))
  refine (hpsi.reindex (fun | 0 => 7 | 1 => 8 | _ => 0)).of_iff fun T _ ρ _ ↦ ?_
  refine Iff.of_eq (congrArg _ ?_)
  funext i
  rcases i with _ | _ | i <;> rfl

/-- The orders satisfy the isomorphism condition and are totally proper. -/
theorem GuessForm.good {V : Set ZFSet.{u}} [TransitiveModel V] {X r a : ZFSet.{u}}
    {par : ℕ → ZFSet.{u}} (hX : X ∈ V) (hr : r ∈ V) (ho : IsOrderOn X r)
    (h : GuessForm hΨ V (vars r a par)) :
    IsPicIn V (orderPoset hX hr ho) ∧ TotallyProper V (orderPoset hX hr ho) := by
  obtain ⟨R, hR, ⟨hf, h2, h3⟩, -⟩ := h
  obtain rfl := (fieldF_iff hX hr ho hR).mp hf
  exact ⟨(picF_iff (orderPoset hX hr ho)).mp h2, (totF_iff (orderPoset hX hr ho)).mp h3⟩

/-- Include an arbitrary fixed parameter alongside the reals and the guessed relation. -/
theorem guessForm_iff_of_mem (N : CTM.{u}) {X r α Y : ZFSet.{u}} {par : ℕ → ZFSet.{u}}
    (h0 : par 0 = ZFSet.omega) (h1 : par 1 ∈ N.carrier) (hX : X ∈ N.carrier)
    (hr : r ∈ N.carrier) (ho : IsOrderOn X r) (hα : α ∈ N.carrier) (hY : Y ∈ N.carrier) :
    GuessForm hΨ N.carrier (vars r (ZFSet.pair α Y) par) ↔
      (IsPicIn N.carrier (orderPoset hX hr ho) ∧ TotallyProper N.carrier (orderPoset hX hr ho)) ∧
        ∀ H (hH : IsGeneric (orderPoset hX hr ho) H),
          Ψ (N.extend _ hH).carrier (ZFSet.pair (ZFSet.pair (par 1)
            (powersetIn N.carrier ZFSet.omega)) (decodeRel N.carrier α Y)) := by
  let Q := orderPoset hX hr ho
  have hP : powersetIn N.carrier ZFSet.omega ∈ N.carrier := powersetIn_mem omega_mem
  have hF : decodeRel N.carrier α Y ∈ N.carrier := decodeRel_mem hα hY
  have hx := pair_mem (pair_mem h1 hP) hF
  have key : guessPsi hΨ N.carrier (envCons Q.P (envCons r fun _ ↦ ZFSet.pair (ZFSet.pair
      (par 1) (powersetIn N.carrier ZFSet.omega)) (decodeRel N.carrier α Y))) ↔
        ∀ H (hH : IsGeneric Q H),
          Ψ (N.extend _ hH).carrier (ZFSet.pair (ZFSet.pair (par 1)
            (powersetIn N.carrier ZFSet.omega)) (decodeRel N.carrier α Y)) := by
    exact guessPsi_iff hΨ N Q rfl hx
  unfold GuessForm
  constructor
  · rintro ⟨R, hR, ⟨hf, h2, h3⟩, α', -, Y', -, he, _, -, rfl, p, hp, F, hFN, hd, _, -, rfl, _, -,
      rfl, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show ZFSet.pair α Y = ZFSet.pair α' Y' from he)
    obtain rfl := (fieldF_iff hX hr ho hR).mp hf
    change DecodeF N.carrier (par 0) ∅ α Y p F at hd
    rw [h0, decodeF_iff hα hp hFN] at hd
    obtain ⟨rfl, rfl⟩ := hd
    exact ⟨⟨(picF_iff Q).mp h2, (totF_iff Q).mp h3⟩, key.mp h⟩
  · rintro ⟨⟨h2, h3⟩, h⟩
    refine ⟨Q.P, Q.P_mem, ⟨(fieldF_iff hX hr ho Q.P_mem).mpr rfl, (picF_iff Q).mpr h2,
      (totF_iff Q).mpr h3⟩, α, hα, Y, hY, rfl, ∅, empty_mem _, rfl, _, hP, _, hF, ?_, _,
        pair_mem h1 hP, rfl, _, hx, rfl, key.mpr h⟩
    change DecodeF N.carrier (par 0) ∅ α Y _ _
    rw [h0, decodeF_iff hα hP hF]
    exact ⟨rfl, rfl⟩

/-- **The meaning of the formula.** -/
theorem guessForm_iff (N : CTM.{u}) {X r α Y : ZFSet.{u}} {par : ℕ → ZFSet.{u}}
    (h0 : par 0 = ZFSet.omega) (h1 : par 1 = aleph1In N.carrier) (hX : X ∈ N.carrier)
    (hr : r ∈ N.carrier) (ho : IsOrderOn X r) (hα : α ∈ N.carrier) (hY : Y ∈ N.carrier) :
    GuessForm hΨ N.carrier (vars r (ZFSet.pair α Y) par) ↔
      (IsPicIn N.carrier (orderPoset hX hr ho) ∧ TotallyProper N.carrier (orderPoset hX hr ho)) ∧
        ∀ H (hH : IsGeneric (orderPoset hX hr ho) H),
          Ψ (N.extend _ hH).carrier (ZFSet.pair (ZFSet.pair (aleph1In N.carrier)
            (powersetIn N.carrier ZFSet.omega)) (decodeRel N.carrier α Y)) := by
  rw [guessForm_iff_of_mem hΨ N h0 (h1.symm ▸ aleph1In_mem) hX hr ho hα hY, h1]

variable {M : CTM.{u}} (B : Book M)

/-- **The iterand which makes `Ψ` true.** -/
def guessChoice : Choice M (Pairs M) where
  form := GuessForm hΨ
  par
    | 0 => ZFSet.omega
    | _ => aleph1In M.carrier
  aux β P _ := stageName B (ZFSet.sUnion β) P
  pure := pure_guessForm hΨ
  par_mem i := by
    rcases i with _ | i
    exacts [omega_mem, aleph1In_mem]
  X_mem := pairs_mem aleph2In_mem
  X_small := pairs_small
  empty_mem_X := ZFSet.mem_insert _ _
  aux_mem hβ hP _ := stageName_mem B (sUnion_mem hβ) hP
  definable_aux := by
    have h1 : DefinablePred M.carrier fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 = ZFSet.sUnion (ρ 1) :=
      (PureDelta0.isSUnion 1 0).toDefinablePred
    refine (DefinablePred.ex (h1.and ((definable_stageName B).reindex
      (fun | 0 => 0 | 1 => 2 | _ => 4)))).of_iff fun ρ hρ ↦ ?_
    constructor
    · rintro ⟨x, -, hx, h⟩
      change x = ZFSet.sUnion (ρ 0) at hx
      change ρ 3 = stageName B x (ρ 1) at h
      rwa [hx] at h
    · exact fun h ↦ ⟨_, sUnion_mem (hρ 0), rfl, h⟩
  isName_aux hβ P ho := isName_stageName B P ho (sUnion_mem hβ)

theorem supplies_guess_isPicIn : Supplies (guessChoice hΨ B).orders.spec fun N Q ↦
    IsPicIn N.carrier Q ∧ TotallyProper N.carrier Q := by
  refine supplies_of_form _ fun β hβ P ho G hG r hX hr hor h ↦ ?_
  rcases h with h | h
  · exact GuessForm.good hΨ hX hr hor h
  · exact ⟨isPicIn_trivial h, totallyProper_trivial h⟩

section Stage

variable {β : ZFSet.{u}} (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier)
  (ho : P.one = ∅) {G : Set ZFSet.{u}} (hG : IsGeneric P G)

/-- **The iterand makes `Ψ` true** if some poset of small conditions does so. -/
theorem guess_of_poset (hcc : HasAleph2CC M.carrier P)
    (hs : P.P ⊆ PartitionForcing.Small M.carrier) (hpw : PowerOneLeTwoIn (M.extend P hG).carrier)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (h2 : aleph2In (M.extend P hG).carrier = aleph2In M.carrier)
    (Q : ForcingPoset (M.extend P hG).carrier)
    (hQs : Q.P ⊆ PartitionForcing.Small (M.extend P hG).carrier)
    (hQp : IsPicIn (M.extend P hG).carrier Q) (hQt : TotallyProper (M.extend P hG).carrier Q)
    (hQ : ∀ H (hH : IsGeneric Q H), Ψ ((M.extend P hG).extend _ hH).carrier
      (ZFSet.pair (ZFSet.pair (aleph1In (M.extend P hG).carrier)
        (powersetIn (M.extend P hG).carrier ZFSet.omega)) (decodeRel (M.extend P hG).carrier
          (ZFSet.sUnion (ZFSet.sUnion β))
        (val G (guessName B (ZFSet.sUnion (ZFSet.sUnion β)) P.P)))))
    {H : Set ZFSet.{u}} (hH : IsGeneric ((guessChoice hΨ B).orders.stagePoset P ho hG hβ) H) :
    Ψ ((M.extend P hG).extend _ hH).carrier
      (ZFSet.pair (ZFSet.pair (aleph1In (M.extend P hG).carrier)
        (powersetIn (M.extend P hG).carrier ZFSet.omega)) (decodeRel (M.extend P hG).carrier
          (ZFSet.sUnion (ZFSet.sUnion β))
        (val G (guessName B (ZFSet.sUnion (ZFSet.sUnion β)) P.P)))) := by
  let N := M.extend P hG
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension P hG.one_mem
  have hα : ZFSet.sUnion (ZFSet.sUnion β) ∈ N.carrier := hMN (sUnion_mem (sUnion_mem hβ))
  have hc := guessName_mem_codes B P ho (sUnion_mem (sUnion_mem hβ))
  have hY : val G (guessName B (ZFSet.sUnion (ZFSet.sUnion β)) P.P) ∈ N.carrier :=
    ⟨_, guessName_mem B (sUnion_mem (sUnion_mem hβ)) P.P_mem,
      MillerReflect.code_name P triples_mem hc, rfl⟩
  have hv : val G ((guessChoice hΨ B).aux β P.P P.le) = ZFSet.pair (ZFSet.sUnion (ZFSet.sUnion β))
      (val G (guessName B (ZFSet.sUnion (ZFSet.sUnion β)) P.P)) := val_stageName B (ho ▸ hG.one_mem)
  have key {r : ZFSet.{u}} (hr : r ∈ N.carrier) (hor : IsOrderOn (Pairs M) r) := guessForm_iff hΨ N
    (par := (guessChoice hΨ B).par) rfl h1.symm (hMN (pairs_mem aleph2In_mem)) hr hor hα hY
  obtain ⟨r, hr, hor, π, C, hp, ht⟩ := exists_copy Q (code_mem_hered hpw Q hQs)
  have hor' : IsOrderOn (pairs (aleph2In M.carrier)) r := by rwa [h2] at hor
  have hex : (guessChoice hΨ B).form N.carrier
      (vars r (val G ((guessChoice hΨ B).aux β P.P P.le)) (guessChoice hΨ B).par) := by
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
  have h := form_of_exists (guessChoice hΨ B) hβ P ho hcc hs hG ⟨r, hr, hor', hex⟩
  rw [hv] at h
  exact ((key _ _).mp h).2 H hH

end Stage

/-! ### The guess at a later stage -/

section Value

variable {M : CTM.{u}} (B : Book M)
variable {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G)
  {c ν : ZFSet.{u}}

include hG in
/-- **The name at a later stage has the value which is guessed at the stage `α`.** -/
theorem val_guessName_later {α β : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (hs : β ∈ aleph2In M.carrier) (hαs : α ⊆ β)
    (hc : ∀ β ∈ aleph2In M.carrier, ∀ n ∈ β, ∀ p, ZFSet.pair n p ∈ c ↔
      InList M.carrier B.W B.e (full S).one (csIterP M S β) n p)
    (hν : apply ν α ∈ codes (poset (S := S) hα) (triples M.carrier))
    (hνc : ∀ t ∈ dom (check (full S).one (triples M.carrier)), ∀ p ∈ (full S).P,
      ZFSet.pair t p ∈ apply ν α ↔
        InGuess M (full S).one (triples M.carrier) B.i B.e B.g c α t p) :
    val (upTo (S := S) β G) (guessName B α (csIterP M S β)) =
      val (upTo (S := S) α G) (apply ν α) := by
  have hZ := triples_mem (M := M)
  have hK := generic_upTo hG hα
  have hK' := generic_upTo hG hs
  have hcode : guessName B α (csIterP M S β) ∈ codes (poset (S := S) hs)
      (triples M.carrier) := guessName_mem_codes B _ rfl (trans aleph2In_mem hα)
  ext z
  rw [bit _ hK'.one_mem hZ hcode, bit _ hK.one_mem hZ hν]
  have key {p : ZFSet.{u}} (hp : p ∈ (full S).P) (hd : dom p ⊆ α) {t : ZFSet.{u}} :
      GuessAt B α (csIterP M S β) t p ↔
        InGuess M (full S).one (triples M.carrier) B.i B.e B.g c α t p := by
    unfold GuessAt InGuess
    refine and_congr_right fun _ ↦ exists_congr fun z ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ exists_congr fun ξ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun w ↦ and_congr_right fun hw ↦ and_congr_left fun _ ↦ ?_
    exact (hc _ hs w (hαs hw) p).symm
  constructor
  · rintro ⟨p, hp, h⟩
    obtain ⟨ht, -, h⟩ := (mem_guessName B).mp h
    have hpP := ((poset_iff (S := S) hs).mp hp.1).1
    have hd : dom p ⊆ α := h.1
    exact ⟨p, ⟨(poset_iff (S := S) hα).mpr ⟨hpP, hd⟩, hp.2⟩,
      (hνc _ ht p hpP).mpr ((key hpP hd).mp h)⟩
  · rintro ⟨p, hp, h⟩
    obtain ⟨hpP, hd⟩ := (poset_iff (S := S) hα).mp hp.1
    have ht := (ZFSet.pair_mem_prod.mp (((mem_codes _ hZ).mp hν).2 h)).1
    have hp' := (poset_iff (S := S) hs).mpr ⟨hpP, hd.trans hαs⟩
    exact ⟨p, ⟨hp', hp.2⟩, (mem_guessName B).mpr
      ⟨ht, hp', (key hpP hd).mpr ((hνc _ ht p hpP).mp h)⟩⟩

end Value

end TopologyByExample.Forcing.FarRelationRows
