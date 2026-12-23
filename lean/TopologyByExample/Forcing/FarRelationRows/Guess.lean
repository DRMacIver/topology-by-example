/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SequentialModels.StageLists
public import TopologyByExample.Forcing.SequentialModels.GuessedRelations
public import TopologyByExample.Forcing.SequentialModels.LeastOrder
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The name for the guess at the stage before

At a successor stage `α + 1` of an iteration we need a name for the pair of `α` and the set of
triples which is guessed at the stage `α`. This name is computed from the poset of the stage
`α + 1` alone, with parameters which do not depend on the iteration. So it may be used in the
definition of the iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel ProperIteration StageReflect MillerReflect NamedOrder TreePoset

/-- The parameters of the bookkeeping: a function `W` which lists the elements of sets of small
sets, a pairing function `e`, a function `i` for triples and a guessing sequence `g`. -/
structure Book (M : CTM.{u}) where
  /-- The lists. -/
  W : ZFSet.{u}
  /-- The pairing function. -/
  e : ZFSet.{u}
  /-- The function for triples. -/
  i : ZFSet.{u}
  /-- The guessing sequence. -/
  g : ZFSet.{u}
  W_mem : W ∈ M.carrier
  e_mem : e ∈ M.carrier
  i_mem : i ∈ M.carrier
  g_mem : g ∈ M.carrier
  listing : IsListing M.carrier (powersetIn M.carrier (PartitionForcing.Small M.carrier)) W
  pairing : IsPairing M.carrier e
  tripling : IsTripling M.carrier i
  guessing : IsGuessingSequence M.carrier g

/-- Such parameters exist under the diamond principle. -/
theorem exists_book (M : CTM.{u}) (hD : DiamondStatIn M.carrier) : Nonempty (Book M) := by
  obtain ⟨W, hW, hWl⟩ := exists_isListing
    (powersetIn_mem (PartitionForcing.small_mem (V := M.carrier)))
  obtain ⟨e, he, hee⟩ := exists_isPairing M.carrier
  obtain ⟨i, hi, hii⟩ := exists_isTripling M.carrier
  obtain ⟨g, hg, hgg⟩ := exists_isGuessingSequence hD
  exact ⟨⟨W, e, i, g, hW, he, hi, hg, hWl, hee, hii, hgg⟩⟩

variable {M : CTM.{u}} (B : Book M)

/-- The pair `(t, p)` belongs to the name for the guess at the stage `α`, computed from the set `P`
of conditions of a later stage. -/
def GuessAt (α P t p : ZFSet.{u}) : Prop :=
  (∀ x ∈ dom p, x ∈ α) ∧ ∃ z ∈ triples M.carrier, t = check ∅ z ∧ ∃ ξ ∈ α, ZFSet.pair z ξ ∈ B.i ∧
    ∃ w ∈ α, InList M.carrier B.W B.e ∅ P w p ∧ ∃ n ∈ aleph2In M.carrier,
      ZFSet.pair (ZFSet.pair ξ w) n ∈ B.e ∧ ∃ h ∈ ran B.g, ZFSet.pair α h ∈ B.g ∧
        ZFSet.pair n ZFSet.omega ∈ h

theorem triples_mem : triples M.carrier ∈ M.carrier :=
  prod_mem aleph2In_mem (prod_mem aleph2In_mem aleph2In_mem)

/-- The set of canonical names of triples. -/
abbrev tripleNames (M : CTM.{u}) : ZFSet.{u} := dom (check ∅ (triples M.carrier))

theorem tripleNames_mem : tripleNames M ∈ M.carrier :=
  dom_mem (check_mem (empty_mem _) triples_mem)

theorem definable_guessAt :
    DefinablePred M.carrier fun ρ ↦ GuessAt B (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have h1 := definable_inList B.W_mem B.e_mem (empty_mem M.carrier)
  have h2 := B.i_mem
  have h3 := B.e_mem
  have h4 := B.g_mem
  have h5 := ran_mem h4
  have h6 := triples_mem (M := M)
  have h7 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have h0 := empty_mem M.carrier
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  unfold GuessAt
  zfdef [h1, definable2_check h0]

/-- The name for the guess. -/
def guessName (α P : ZFSet.{u}) : ZFSet.{u} := ZFSet.pairSep (GuessAt B α P) (tripleNames M) P

variable {α P : ZFSet.{u}}

theorem guessName_mem (hα : α ∈ M.carrier) (hP : P ∈ M.carrier) : guessName B α P ∈ M.carrier := by
  have h : Definable2 M.carrier (GuessAt B α P) :=
    (((definable_guessAt B).spec hα).spec hP).of_iff fun _ _ ↦ Iff.rfl
  exact pairSep_mem h tripleNames_mem hP

theorem mem_guessName {t p : ZFSet.{u}} : ZFSet.pair t p ∈ guessName B α P ↔
    t ∈ tripleNames M ∧ p ∈ P ∧ GuessAt B α P t p := by
  refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨h1, h2, h3⟩ ↦ ⟨t, h1, p, h2, rfl, h3⟩⟩
  rintro ⟨t', h1, p', h2, he, h3⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨h1, h2, h3⟩

theorem guessName_mem_codes (P : ForcingPoset M.carrier) (ho : P.one = ∅) (hα : α ∈ M.carrier) :
    guessName B α P.P ∈ codes P (triples M.carrier) := by
  refine (mem_codes _ triples_mem).mpr ⟨guessName_mem B hα P.P_mem, fun z hz ↦ ?_⟩
  obtain ⟨t, ht, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨ho.symm ▸ ht, hp⟩

/-- The name for the pair of the stage before and the guess at this stage. -/
def stageName (β P : ZFSet.{u}) : ZFSet.{u} :=
  opairName ∅ (check ∅ (ZFSet.sUnion β)) (guessName B (ZFSet.sUnion β) P)

theorem stageName_mem {β : ZFSet.{u}} (hβ : β ∈ M.carrier) (hP : P ∈ M.carrier) :
    stageName B β P ∈ M.carrier :=
  opairName_mem (empty_mem _) (check_mem (empty_mem _) (sUnion_mem hβ))
    (guessName_mem B (sUnion_mem hβ) hP)

theorem isName_stageName {β : ZFSet.{u}} (P : ForcingPoset M.carrier) (ho : P.one = ∅)
    (hβ : β ∈ M.carrier) : IsName P.P (stageName B β P.P) :=
  have h0 : ∅ ∈ P.P := ho ▸ P.one_mem_P
  isName_opairName h0 (isName_check h0 _)
    (code_name P triples_mem (guessName_mem_codes B P ho (sUnion_mem hβ)))

/-- The value of the name. -/
theorem val_stageName {β : ZFSet.{u}} {G : Set ZFSet.{u}} (h0 : ∅ ∈ G) :
    val G (stageName B β P) =
      ZFSet.pair (ZFSet.sUnion β) (val G (guessName B (ZFSet.sUnion β) P)) := by
  rw [stageName, val_opairName h0, val_check h0]

/-- The name is definable from the stage and the set of conditions. -/
theorem definable_stageName :
    DefinablePred M.carrier fun ρ ↦ ρ 3 = stageName B (ρ 0) (ρ 1) := by
  have h0 := empty_mem M.carrier
  have hN := tripleNames_mem (M := M)
  have h1 : DefinablePred M.carrier fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 = ZFSet.sUnion (ρ 1) := by
    have h : DefinablePred M.carrier fun ρ : ℕ → ZFSet.{u} ↦
        (∀ x ∈ ρ 0, ∃ y ∈ ρ 1, x ∈ y) ∧ ∀ y ∈ ρ 1, ∀ x ∈ y, x ∈ ρ 0 := by zfdef
    refine h.of_iff fun ρ _ ↦ ⟨fun ⟨h, h'⟩ ↦ ZFSet.ext fun x ↦ ?_, fun h ↦ ?_⟩
    · exact ⟨fun hx ↦ ZFSet.mem_sUnion.mpr (h x hx), fun hx ↦
        let ⟨y, hy, hxy⟩ := ZFSet.mem_sUnion.mp hx; h' y hy x hxy⟩
    · rw [h]
      exact ⟨fun x hx ↦ ZFSet.mem_sUnion.mp hx, fun y hy x hx ↦ ZFSet.mem_sUnion.mpr ⟨y, hy, hx⟩⟩
  have h2 : DefinablePred M.carrier fun ρ : ℕ → ZFSet.{u} ↦ ρ 2 = guessName B (ρ 0) (ρ 1) := by
    refine DefinablePred.eq_value_of_mem (F := fun a P ↦ guessName B a P)
      (fun ha hP ↦ guessName_mem B ha hP) ?_
    have h := (definable_guessAt B).reindex (fun | 0 => 3 | 1 => 4 | 2 => 1 | _ => 0)
    refine (DefinablePred.bex_const trans hN (DefinablePred.bex trans 3
      ((PureDelta0.isPair 1 0 2).toDefinablePred.and h))).of_iff fun ρ _ ↦ ?_
    exact ZFSet.mem_pairSep.symm
  have h3 : DefinablePred M.carrier fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 = check ∅ (ρ 2) := by
    zfdef [definable2_check h0]
  have h4 : DefinablePred M.carrier fun ρ : ℕ → ZFSet.{u} ↦ ρ 6 = opairName ∅ (ρ 0) (ρ 1) :=
    ((definable3_opairName h0).reindex (fun | 0 => 0 | 1 => 1 | _ => 6)).of_iff fun _ _ ↦ Iff.rfl
  refine (DefinablePred.ex (h1.and (DefinablePred.ex ((h2.reindex
    (fun | 0 => 1 | 1 => 3 | _ => 0)).and (DefinablePred.ex (h3.and h4)))))).of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨x, -, hx, y, -, hy, z, -, hz, h⟩
    change x = ZFSet.sUnion (ρ 0) at hx
    change y = guessName B x (ρ 1) at hy
    change z = check ∅ x at hz
    change ρ 3 = opairName ∅ z y at h
    rwa [hz, hy, hx] at h
  · exact fun h ↦ ⟨_, sUnion_mem (hρ 0), rfl, _, guessName_mem B (sUnion_mem (hρ 0)) (hρ 1), rfl, _,
      check_mem h0 (sUnion_mem (hρ 0)), rfl, h⟩

/-! ### The guess at a stage -/

section Value

variable {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G)
  {c ν : ZFSet.{u}}

include hG in
/-- **The name at the stage `α + 1` has the value which is guessed at the stage `α`.** -/
theorem val_guessName (hα : α ∈ aleph2In M.carrier) (hs : insert α α ∈ aleph2In M.carrier)
    (hc : ∀ β ∈ aleph2In M.carrier, ∀ n ∈ β, ∀ p, ZFSet.pair n p ∈ c ↔
      InList M.carrier B.W B.e (full S).one (csIterP M S β) n p)
    (hν : apply ν α ∈ codes (poset (S := S) hα) (triples M.carrier))
    (hνc : ∀ t ∈ dom (check (full S).one (triples M.carrier)), ∀ p ∈ (full S).P,
      ZFSet.pair t p ∈ apply ν α ↔
        InGuess M (full S).one (triples M.carrier) B.i B.e B.g c α t p) :
    val (upTo (S := S) (insert α α) G) (guessName B α (csIterP M S (insert α α))) =
      val (upTo (S := S) α G) (apply ν α) := by
  have hZ := triples_mem (M := M)
  have hK := generic_upTo hG hα
  have hK' := generic_upTo hG hs
  have hαs : α ⊆ insert α α := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hcode : guessName B α (csIterP M S (insert α α)) ∈ codes (poset (S := S) hs)
      (triples M.carrier) := guessName_mem_codes B _ rfl (trans aleph2In_mem hα)
  ext z
  rw [bit _ hK'.one_mem hZ hcode, bit _ hK.one_mem hZ hν]
  have key {p : ZFSet.{u}} (hp : p ∈ (full S).P) (hd : dom p ⊆ α) {t : ZFSet.{u}} :
      GuessAt B α (csIterP M S (insert α α)) t p ↔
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
