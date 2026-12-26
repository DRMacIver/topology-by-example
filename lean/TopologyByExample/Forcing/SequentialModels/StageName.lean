/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SequentialModels.StageLists
public import TopologyByExample.Forcing.SequentialModels.GuessedRelations
public import TopologyByExample.Forcing.SequentialModels.FreeSteps
public import TopologyByExample.Forcing.PartitionForcing.Avoid
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Unpredictable.Extend

/-!
# The name of the guess at a stage

The guess at the stage `α` is a name which depends on the list of the conditions of the whole
iteration. Its part which is used can be computed from the forcing at the stage `α`, and also from
the forcing at the next stage. We define a name which only depends on the stage and the forcing, and
which has at the stages `α` and `α + 1` the same value: the pair of `α` and of the set which is
guessed at the stage `α`. We obtain the choice of orders for the iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.NamedOrder

open TransitiveModel ProperIteration StageReflect MillerReflect

/-- The constants of the construction of guesses: a listing of conditions, a pairing function, an
injective enumeration of the triples of ordinals, and a guessing sequence. -/
structure Guides (M : CTM.{u}) where
  /-- The listing. -/
  W : ZFSet.{u}
  /-- The pairing function. -/
  e : ZFSet.{u}
  /-- The enumeration of triples. -/
  i : ZFSet.{u}
  /-- The guessing sequence. -/
  g : ZFSet.{u}
  W_mem : W ∈ M.carrier
  e_mem : e ∈ M.carrier
  i_mem : i ∈ M.carrier
  g_mem : g ∈ M.carrier
  isListing : IsListing M.carrier (powersetIn M.carrier (PartitionForcing.Small M.carrier)) W
  isPairing : IsPairing M.carrier e
  isTripling : IsTripling M.carrier i
  isGuessing : IsGuessingSequence M.carrier g

/-- The constants exist if the diamond principle holds at the ordinals of uncountable cofinality
below `ω₂`. -/
theorem exists_guides {M : CTM.{u}} (hD : DiamondStatIn M.carrier) : Nonempty (Guides M) := by
  obtain ⟨W, hW, hW'⟩ := exists_isListing (powersetIn_mem (PartitionForcing.small_mem
    (V := M.carrier)))
  obtain ⟨e, he, he'⟩ := exists_isPairing M.carrier
  obtain ⟨i, hi, hi'⟩ := exists_isTripling M.carrier
  obtain ⟨g, hg, hg'⟩ := exists_isGuessingSequence hD
  exact ⟨⟨W, e, i, g, hW, he, hi, hg, hW', he', hi', hg'⟩⟩

namespace Guides

variable {M : CTM.{u}} (D : Guides M)

/-- The pair `(t, p)` belongs to the name of the guess at `α`, where the list of conditions is
computed from `P`. -/
def InG (α P t p : ZFSet.{u}) : Prop :=
  (∀ x ∈ dom p, x ∈ α) ∧ ∃ z ∈ triples M.carrier, t = check ∅ z ∧ ∃ ξ ∈ α, ZFSet.pair z ξ ∈ D.i ∧
    ∃ w ∈ α, InList M.carrier D.W D.e ∅ P w p ∧ ∃ n ∈ aleph2In M.carrier,
      ZFSet.pair (ZFSet.pair ξ w) n ∈ D.e ∧ ∃ h ∈ ran D.g, ZFSet.pair α h ∈ D.g ∧
        ZFSet.pair n ZFSet.omega ∈ h

theorem definable_inG : DefinablePred M.carrier fun ρ ↦ D.InG (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have h0 := empty_mem M.carrier
  have hl := definable_inList D.W_mem D.e_mem h0
  have hc := definable2_check h0
  have hκ := aleph2In_mem (M := M.carrier)
  have hZ : triples M.carrier ∈ M.carrier := prod_mem hκ (prod_mem hκ hκ)
  have hi := D.i_mem
  have he := D.e_mem
  have hg := D.g_mem
  have hr := ran_mem hg
  unfold InG
  zfdef [hl, hc]

/-- The set of the canonical names of the triples. -/
def tripleNames (M : CTM.{u}) : ZFSet.{u} := dom (check ∅ (triples M.carrier))

theorem tripleNames_mem : tripleNames M ∈ M.carrier :=
  have hκ := aleph2In_mem (M := M.carrier)
  dom_mem (check_mem (empty_mem _) (prod_mem hκ (prod_mem hκ hκ)))

/-- The name of the guess at `α`, computed from `P`. -/
def guess (α P : ZFSet.{u}) : ZFSet.{u} := ZFSet.pairSep (D.InG α P) (tripleNames M) P

variable {α P : ZFSet.{u}}

theorem mem_guess {t p : ZFSet.{u}} :
    ZFSet.pair t p ∈ D.guess α P ↔ t ∈ tripleNames M ∧ p ∈ P ∧ D.InG α P t p := by
  refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨h, h', h''⟩ ↦ ⟨t, h, p, h', rfl, h''⟩⟩
  rintro ⟨_, h, _, h', he, h''⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨h, h', h''⟩

theorem guess_mem (hα : α ∈ M.carrier) (hP : P ∈ M.carrier) : D.guess α P ∈ M.carrier := by
  have hd : Definable2 M.carrier (D.InG α P) :=
    ((D.definable_inG.reindex (fun | 0 => 1 | 1 => 0 | 2 => 2 | _ => 3)).spec hP).spec hα
  exact pairSep_mem (by zfdef [hd]) tripleNames_mem hP

theorem isName_guess (h0 : ∅ ∈ P) : IsName P (D.guess α P) := by
  refine isName_iff.mpr fun z hz ↦ ?_
  obtain ⟨t, -, p, hp, rfl, -, x, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ⟨_, p, rfl, hp, isName_check h0 x⟩

/-- The name for the pair of the ordinal `⋃ β` and the guess at this ordinal. -/
def pairName (β P _le : ZFSet.{u}) : ZFSet.{u} :=
  opairName ∅ (check ∅ (ZFSet.sUnion β)) (D.guess (ZFSet.sUnion β) P)

theorem pairName_mem {β le : ZFSet.{u}} (hβ : β ∈ M.carrier) (hP : P ∈ M.carrier) :
    D.pairName β P le ∈ M.carrier :=
  opairName_mem (empty_mem _) (check_mem (empty_mem _) (sUnion_mem hβ))
    (D.guess_mem (sUnion_mem hβ) hP)

theorem isName_pairName {β le : ZFSet.{u}} (h0 : ∅ ∈ P) : IsName P (D.pairName β P le) :=
  isName_opairName h0 (isName_check h0 _) (D.isName_guess h0)

theorem definable_pairName :
    DefinablePred M.carrier fun ρ ↦ ρ 3 = D.pairName (ρ 0) (ρ 1) (ρ 2) := by
  have h0 := empty_mem M.carrier
  have hN := tripleNames_mem (M := M)
  -- the variables are the name, the canonical name, the union and then the given ones
  have h1 : DefinablePred M.carrier fun ρ ↦ ρ 2 = ZFSet.sUnion (ρ 3) := by
    refine ((PureDelta0.ball 2 (PureDelta0.bex 4 (PureDelta0.mem 1 0))).and
      (PureDelta0.ball 3 (PureDelta0.ball 0 (PureDelta0.mem 0 4)))).toDefinablePred.of_iff
        fun ρ _ ↦ ?_
    change ((∀ z ∈ ρ 2, ∃ y ∈ ρ 3, z ∈ y) ∧ ∀ y ∈ ρ 3, ∀ z ∈ y, z ∈ ρ 2) ↔ _
    constructor
    · exact fun ⟨h, h'⟩ ↦ ZFSet.ext fun z ↦ ⟨fun hz ↦ ZFSet.mem_sUnion.mpr (h z hz), fun hz ↦
        let ⟨y, hy, hz⟩ := ZFSet.mem_sUnion.mp hz
        h' y hy z hz⟩
    · intro h
      rw [h]
      exact ⟨fun z hz ↦ ZFSet.mem_sUnion.mp hz, fun y hy z hz ↦ ZFSet.mem_sUnion.mpr ⟨y, hy, hz⟩⟩
  have h2 : DefinablePred M.carrier fun ρ ↦ ρ 1 = check ∅ (ρ 2) := by
    zfdef [definable2_check h0]
  have h3 : DefinablePred M.carrier fun ρ ↦ ∀ z ∈ M.carrier, z ∈ ρ 0 ↔ ∃ t ∈ M.carrier,
      ∃ p ∈ M.carrier, t ∈ tripleNames M ∧ p ∈ ρ 4 ∧ z = ZFSet.pair t p ∧
        D.InG (ρ 2) (ρ 4) t p := by
    have h := D.definable_inG.reindex (fun | 0 => 5 | 1 => 7 | 2 => 1 | _ => 0)
    have h' : DefinablePred M.carrier fun ρ ↦ ρ 1 ∈ tripleNames M := by zfdef
    exact DefinablePred.all ((DefinablePred.mem nonempty 0 1).iff (DefinablePred.ex
      (DefinablePred.ex (h'.and ((DefinablePred.mem nonempty 0 7).and
        ((PureDelta0.isPair 1 0 2).toDefinablePred.and h))))))
  have h4 := (definable3_opairName h0).reindex (fun | 0 => 1 | 1 => 0 | _ => 6)
  refine (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex
    (h1.and (h2.and (h3.and h4)))))).of_iff fun ρ hρ ↦ ?_
  have key {n : ZFSet.{u}} (hn : n ∈ M.carrier) : (∀ z ∈ M.carrier, z ∈ n ↔ ∃ t ∈ M.carrier,
      ∃ p ∈ M.carrier, t ∈ tripleNames M ∧ p ∈ ρ 1 ∧ z = ZFSet.pair t p ∧
        D.InG (ZFSet.sUnion (ρ 0)) (ρ 1) t p) ↔ n = D.guess (ZFSet.sUnion (ρ 0)) (ρ 1) := by
    have hg := D.guess_mem (sUnion_mem (hρ 0)) (hρ 1)
    have h (z : ZFSet.{u}) : z ∈ D.guess (ZFSet.sUnion (ρ 0)) (ρ 1) ↔ ∃ t ∈ M.carrier,
        ∃ p ∈ M.carrier, t ∈ tripleNames M ∧ p ∈ ρ 1 ∧ z = ZFSet.pair t p ∧
          D.InG (ZFSet.sUnion (ρ 0)) (ρ 1) t p := by
      refine ZFSet.mem_pairSep.trans ⟨?_, ?_⟩
      · rintro ⟨t, ht, p, hp, he, h⟩
        exact ⟨t, trans hN ht, p, trans (hρ 1) hp, ht, hp, he, h⟩
      · rintro ⟨t, -, p, -, ht, hp, he, h⟩
        exact ⟨t, ht, p, hp, he, h⟩
    constructor
    · refine fun h' ↦ ZFSet.ext fun z ↦ ⟨fun hz ↦ (h z).mpr ((h' z (trans hn hz)).mp hz),
        fun hz ↦ (h' z (trans hg hz)).mpr ((h z).mp hz)⟩
    · rintro rfl z -
      exact h z
  constructor
  · rintro ⟨a, -, c, -, n, hn, ha, hc, hk, h⟩
    have ha : a = ZFSet.sUnion (ρ 0) := ha
    subst ha
    have hc : c = check ∅ (ZFSet.sUnion (ρ 0)) := hc
    subst hc
    have hk := (key hn).mp hk
    subst hk
    exact h
  · intro h
    exact ⟨_, sUnion_mem (hρ 0), _, check_mem h0 (sUnion_mem (hρ 0)), _,
      D.guess_mem (sUnion_mem (hρ 0)) (hρ 1), rfl, rfl,
        (key (D.guess_mem (sUnion_mem (hρ 0)) (hρ 1))).mpr rfl, h⟩

/-! ### The choice of orders -/

/-- The set of possible conditions: the empty set and the pairs of ordinals below `ω₂`. -/
def condSet (M : CTM.{u}) : ZFSet.{u} := pairs (aleph2In M.carrier)

theorem condSet_mem : condSet M ∈ M.carrier := pairs_mem aleph2In_mem

theorem empty_mem_condSet : ∅ ∈ condSet M := ZFSet.mem_insert _ _

theorem condSet_small : condSet M ⊆ PartitionForcing.Small M.carrier := fun x hx ↦ by
  have hs {ξ} (hξ : ξ ∈ aleph2In M.carrier) : ξ ∈ PartitionForcing.Small M.carrier :=
    ordinal_mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In hξ
  rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
  · exact PartitionForcing.small_empty
  · obtain ⟨ξ, hξ, η, hη, rfl⟩ := ZFSet.mem_prod.mp hx
    exact PartitionForcing.small_pair (hs hξ) (hs hη)

/-- The choice of orders which add free sequences and preserve the tree `S`. -/
def choice {S : ZFSet.{u}} (hS : S ∈ M.carrier) : Choice M (condSet M) where
  form := modelFormula_stepF.{u}.choose
  par := stepPar (aleph1In M.carrier) S (condSet M)
  aux := D.pairName
  pure := modelFormula_stepF.{u}.choose_spec.1
  par_mem i := by
    rcases i with _ | _ | _ | _ | i
    exacts [condSet_mem, singleton_mem (pair_mem (empty_mem _) (empty_mem _)), hS, aleph1In_mem,
      omega_mem]
  X_mem := condSet_mem
  X_small := condSet_small
  empty_mem_X := empty_mem_condSet
  aux_mem hβ hP _ := D.pairName_mem hβ hP
  definable_aux := D.definable_pairName
  isName_aux _ P ho := D.isName_pairName (ho ▸ P.one_mem_P)

theorem chosen_iff {N : CTM.{u}} (hMN : M.carrier ⊆ N.carrier) {S : ZFSet.{u}}
    (hS : S ∈ M.carrier) {a r : ZFSet.{u}} (ha : a ∈ N.carrier) (hr : r ∈ N.carrier) :
    Chosen (D.choice hS).form (condSet M) a (D.choice hS).par N.carrier r ↔
      Chosen StepF (condSet M) a (stepPar (aleph1In M.carrier) S (condSet M)) N.carrier r := by
  have h {s : ZFSet.{u}} (hs : s ∈ N.carrier) : (D.choice hS).form N.carrier
      (vars s a (D.choice hS).par) ↔ StepF N.carrier
        (vars s a (stepPar (aleph1In M.carrier) S (condSet M))) := by
    refine modelFormula_stepF.{u}.choose_spec.2 N.carrier N.model _ fun i ↦ ?_
    rcases i with _ | _ | i
    exacts [hs, ha, hMN ((D.choice hS).par_mem i)]
  unfold Chosen
  rw [h hr]
  refine and_congr_right fun _ ↦ or_congr_right (and_congr_left' (not_congr ?_))
  exact exists_congr fun s ↦ and_congr_right fun hs ↦ and_congr_right fun _ ↦ h hs

/-! ### The value of the name -/

variable {T : CSIterSpec M (aleph2In M.carrier)}

/-- The name of the guess, computed at a stage `β ⊇ α`, is the name of the guess at `α`. -/
theorem guess_eq {c ν : ZFSet.{u}}
    (hc : ∀ α ∈ aleph2In M.carrier, ∀ n ∈ α, ∀ p, ZFSet.pair n p ∈ c ↔
      InList M.carrier D.W D.e (full T).one (csIterP M T α) n p)
    (hν : ∀ α (hα : α ∈ aleph2In M.carrier), apply ν α ∈ codes (poset (S := T) hα)
      (triples M.carrier) ∧ ∀ t ∈ dom (check (full T).one (triples M.carrier)), ∀ p ∈ (full T).P,
        ZFSet.pair t p ∈ apply ν α ↔
          InGuess M (full T).one (triples M.carrier) D.i D.e D.g c α t p)
    {β : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (hβ : β ∈ aleph2In M.carrier) (hαβ : α ⊆ β) :
    D.guess α (csIterP M T β) = apply ν α := by
  have hκ := aleph2In_mem (M := M.carrier)
  have hZ : triples M.carrier ∈ M.carrier := prod_mem hκ (prod_mem hκ hκ)
  have hβκ := isOrdinal_aleph2In.isTransitive _ hβ
  have hPβ : csIterP M T β ⊆ (full T).P := csIterP_mono T (trans hκ hβ) hκ hβκ
  have hPα : csIterP M T α ⊆ csIterP M T β := csIterP_mono T (trans hκ hα) (trans hκ hβ) hαβ
  obtain ⟨h1, h2⟩ := hν α hα
  have h1 := ((mem_codes _ hZ).mp h1).2
  have hiff (t p : ZFSet.{u}) : D.InG α (csIterP M T β) t p ↔
      InGuess M (full T).one (triples M.carrier) D.i D.e D.g c α t p := by
    refine and_congr_right fun _ ↦ exists_congr fun z ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ exists_congr fun ξ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun w ↦ and_congr_right fun hw ↦ and_congr_left' ?_
    exact (hc β hβ w (hαβ hw) p).symm
  ext z
  constructor
  · intro hz
    obtain ⟨t, ht, p, hp, rfl, h⟩ := ZFSet.mem_pairSep.mp hz
    exact (h2 t ht p (hPβ hp)).mpr ((hiff t p).mp h)
  · intro hz
    obtain ⟨t, ht, p, hp, rfl⟩ := ZFSet.mem_prod.mp (h1 hz)
    have hp := hPα hp
    exact D.mem_guess.mpr ⟨ht, hp, (hiff t p).mpr ((h2 t ht p (hPβ hp)).mp hz)⟩

/-- **The value of the name at a stage.** -/
theorem val_pairName {c ν : ZFSet.{u}}
    (hc : ∀ α ∈ aleph2In M.carrier, ∀ n ∈ α, ∀ p, ZFSet.pair n p ∈ c ↔
      InList M.carrier D.W D.e (full T).one (csIterP M T α) n p)
    (hν : ∀ α (hα : α ∈ aleph2In M.carrier), apply ν α ∈ codes (poset (S := T) hα)
      (triples M.carrier) ∧ ∀ t ∈ dom (check (full T).one (triples M.carrier)), ∀ p ∈ (full T).P,
        ZFSet.pair t p ∈ apply ν α ↔
          InGuess M (full T).one (triples M.carrier) D.i D.e D.g c α t p)
    {β le : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (hβ : β ∈ aleph2In M.carrier) (hαβ : α ⊆ β)
    (hu : ZFSet.sUnion β = α) {G : Set ZFSet.{u}} (hG : IsGeneric (full T) G) :
    val (upTo (S := T) β G) (D.pairName β (csIterP M T β) le) =
      ZFSet.pair α (val (upTo (S := T) α G) (apply ν α)) := by
  have hκ := aleph2In_mem (M := M.carrier)
  have hZ : triples M.carrier ∈ M.carrier := prod_mem hκ (prod_mem hκ hκ)
  have h0 : (∅ : ZFSet.{u}) ∈ upTo (S := T) β G := (PartitionForcing.generic_upTo hG hβ).one_mem
  have hPα : csIterP M T α ⊆ csIterP M T β := csIterP_mono T (trans hκ hα) (trans hκ hβ) hαβ
  rw [pairName, val_opairName h0, val_check h0, hu, D.guess_eq hc hν hα hβ hαβ]
  congr 1
  refine Unpredictable.val_congr (A := csIterP M T α) (G := upTo (S := T) β G)
    (H := upTo (S := T) α G) (fun p hp ↦
    ⟨fun h ↦ ⟨hp, h.2⟩, fun h ↦ ⟨hPα hp, h.2⟩⟩) ?_
  rw [← D.guess_eq hc hν hα hα fun _ h ↦ h]
  exact D.isName_guess (PartitionForcing.generic_upTo hG hα).one_mem.1

end Guides

end TopologyByExample.Forcing.NamedOrder
