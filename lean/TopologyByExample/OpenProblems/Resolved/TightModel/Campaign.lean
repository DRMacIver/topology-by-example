/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.CodeExact

/-!
# A single iteration serving both kinds of names

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageReflection TreePromises LevelSelection CoherentTree

variable {T α β γ δ Ω μ a b d e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]
  {hg : FinalGeneric I G} {H : Set ZFSet.{u}}

/-- Alphabet, with one spare value in each coordinate. -/
def letters (Ω T : ZFSet.{u}) :=
  insert ∅ (ZFSet.prod (insert Ω Ω) (insert T T))

/-- All labels fit into one small alphabet. -/
theorem letters_small (ht : T ∈ V) (hs : IsBinarySouslinTreeIn V T) :
    Sized V 1 (letters (aleph1In V) T) := by
  have h : Sized V 1 T := ⟨ht, (souslinTree_empty_and_inj ht hs).2⟩
  unfold letters
  rw [ZFSet.insert_eq, ZFSet.insert_eq, ZFSet.insert_eq T]
  exact (Sized.tag 1 (empty_mem _)).union (((Sized.tag 1 aleph1In_mem).union
    (Sized.initial V 1)).prod ((Sized.tag 1 ht).union h))

/-- The argument at this prefix gives one of the two valid readings. -/
def ValidAt (N : CTM.{u}) (x : ZFSet.{u}) :=
  (∃ E : IdealRead.Data N.carrier, IdealGuess E x ∧ E.Valid) ∨
    ∃ E : Reading N.carrier, SpaceGuess E x ∧ E.Valid

/-- What one successful cut gives, for a table B in the last model. -/
structure ResponseAt (hg : FinalGeneric I G) (T B δ x : ZFSet.{u})
    (hd : δ ∈ aleph2In M.carrier) : Prop where
  /-- The value belongs to the prefix model. -/
  mem : x ∈ (stage hg hd).carrier
  /-- The unique tree tag. -/
  tag : Marked x T
  /-- Exact agreement of the first δ columns. -/
  reads : ∀ a l, letter x a l ↔ a ∈ δ ∧ ZFSet.pair a l ∈ B
  /-- The consequence of a valid reading on every final branch. -/
  effect : ValidAt (stage hg hd) x → ∀ {ht : T ∈ (M.extend _ hg).carrier}
      {hs : IsBinarySouslinTreeIn (M.extend _ hg).carrier T} {H : Set ZFSet.{u}}
      (hh : IsGeneric (b3SouslinTreePoset T ht hs) H),
    Effect ((M.extend _ hg).extend _ hh).carrier (genericSet (b3SouslinTreePoset T ht hs) H) x

/-- Properties of the iteration used for reflection. -/
structure Campaign (hg : FinalGeneric I G) (T : ZFSet.{u}) : Prop where
  /-- Ground continuum hypothesis. -/
  ch : CHIn M.carrier
  /-- The iteration satisfies the isomorphism condition. -/
  pic : AllPicOn I ∅
  /-- The tree is in the ground model. -/
  tree : T ∈ M.carrier
  /-- It stays Souslin at every earlier stage. -/
  earlier : ∀ {δ} (hd : δ ∈ aleph2In M.carrier),
    IsBinarySouslinTreeIn (stage hg hd).carrier T
  /-- It is Souslin at the end. -/
  souslin : IsBinarySouslinTreeIn (M.extend _ hg).carrier T
  /-- Stationary sets lift out of every prefix. -/
  lift : ∀ {δ} (hd : δ ∈ aleph2In M.carrier),
    Lift (stage hg hd).carrier (M.extend _ hg).carrier
  /-- Every final table has a correct cut satisfying any eventual requirement. -/
  cut : ∀ {U}, Eventual hg U → ∀ {B}, B ∈ (M.extend _ hg).carrier →
    B ⊆ ZFSet.prod (aleph2In M.carrier) (letters (aleph1In M.carrier) T) →
      ∃ δ, ∃ hr : Reflects hg δ U, ∃ x, ResponseAt hg T B δ x hr.index

open Guessing

/-- Run the same iteration for both kinds of requirements. -/
theorem campaign (hc : GCHIn M.carrier) (hl : Satisfies M.carrier axL.{u})
    (ht : T ∈ M.carrier) (hs : IsBinarySouslinTreeIn M.carrier T) :
    ∃ I : CSIterSpec M (aleph2In M.carrier), ∀ G, ∀ hg : FinalGeneric I G,
      Campaign hg T ∧ (¬ BoundingNumberEqAleph1In (M.extend _ hg).carrier) ∧
        (¬ SplittingNumberEqAleph1In (M.extend _ hg).carrier) ∧
        ContinuumEqAleph2In (M.extend _ hg).carrier ∧
        PowerAleph1EqContinuumIn (M.extend _ hg).carrier ∧
        HighDiamond.AboveTwo (M.extend _ hg).carrier := by
  obtain ⟨ψ, hψ⟩ := effect_formula.{u}
  obtain ⟨φ, hφ⟩ := action_formula.{u} ψ
  have hL := letters_small ht hs
  have hΩ := range_mem (aleph2In_mem (M := M.carrier)) ht hL.mem
  obtain ⟨d₀ : Portfolio φ hΩ⟩ := StageChoice.exists_table aleph2In_mem (bundle_def φ hΩ)
  obtain ⟨c⟩ := codec hl (tc_mem d₀.mem) (isTransitive_tc _) ht hL
  have hp {α : ZFSet.{u}} {G : Set ZFSet.{u}} :=
    d₀.protects (α := α) (G := G) c.target ht hs hφ (fun α _ _ _ h ↦ c.tag α h)
      (fun _ _ ht _ _ h hx ↦ (h T ht hx).1)
  have hch := gchIn_implies_chIn hc
  refine ⟨d₀.run c.target, fun G hg ↦ ⟨?_, d₀.arithmetic c.target hc hl hg⟩⟩
  refine ⟨hch, d₀.picOn _, ht, fun hd ↦ hp _ (generic_upTo hg hd), hp _ hg,
    fun hd ↦ d₀.lift _ hc hg hd, ?_⟩
  intro U hu B hb hs
  obtain ⟨δ, hd, hm, hr⟩ := c.exact_cut (c.covers d₀ rfl hc) hg (d₀.pic c.target) hch hu hb hs
  refine ⟨δ, hd, _, d₀.argument_mem c.target hg hd.index, hm, hr, ?_⟩
  intro hv ht' hs' H hh
  apply d₀.delivers c.target hc hg hd.index hψ hφ ht hd.high.1 hm _ hh
  obtain ⟨h1, h2⟩ := d₀.bounds c.target hc hg hd.index
  rcases hv with ⟨E, h, he⟩ | ⟨E, h, he⟩
  · exact h.available h1 h2 he hψ
  exact h.available h1 h2 he hψ

end TopologyByExample.Forcing.TightIteration
