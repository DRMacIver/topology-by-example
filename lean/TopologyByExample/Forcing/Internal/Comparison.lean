/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.HpChoice
public import TopologyByExample.Forcing.Internal.AlternativesComparison
public import TopologyByExample.Forcing.Internal.CountablyCompactComparison
public import TopologyByExample.Forcing.Internal.ExpansionComparison
public import TopologyByExample.Forcing.Internal.CountableAlpha
public import TopologyByExample.Forcing.Internal.AgreementCovers
public import TopologyByExample.Forcing.Internal.Reals.Stability
public import TopologyByExample.Forcing.Logic.ChoiceStatements

/-!
# Simultaneous comparison after removing Choice

Choose one high symmetric extension. Thirteen comparisons use uniform
bounds. Hp fails in every such extension because it implies Choice.
A caller can ask to retain an additional assertion in the same extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveZF N]

/-- Every existing counterexample to a space law can be protected. -/
theorem SpaceLaw.keep_failure {P : ZFProperty.{u}} (law : SpaceLaw P) (M : Set ZFSet.{u})
    [TransitiveZF M] : StableAbove M (fun N _ ↦ ¬ P M → ¬ P N) := by
  by_cases h : P M
  · exact ⟨∅, empty_mem M, fun _ _ hn ↦ (hn h).elim⟩
  obtain ⟨X, hx, hp⟩ := law.failure h
  exact ⟨X, hx, fun e he _ ↦ hp e he⟩

/-- Uniformly small tests. This part of the comparison does not require
a choice principle in either model. -/
structure SmallComparison (M N : Set ZFSet.{u}) [TransitiveZF M] [TransitiveZF N] : Prop where
  ch : CHIn N ↔ CHIn M
  continuum : ContinuumEqAleph2In N ↔ ContinuumEqAleph2In M
  a : A N ↔ A M
  b : B N ↔ B M
  j : J N ↔ J M
  k : K N ↔ K M
  t : T N ↔ T M
  v : V N ↔ V M
  mp : Mp N ↔ Mp M
  tr : Tr N ↔ Tr M

theorem SmallComparison.of_agreement {e : Agreement M N}
    (hb : e.Protects (sepBound M)) : SmallComparison M N := by
  have hr := protects_reals hb
  have heq := SameRealSets.of_agreement hr.carrier
  exact ⟨e.ch hr.carrier, e.continuum_eq_aleph2 hr.carrier,
    A.agrees hb, B.agrees hb, J.agrees hb, K.agrees hb, T.agrees hr, V.agrees hb,
    Mp.sameRealSets_iff heq, Tr.sameRealSets_iff heq⟩

/-- The part of the comparison common to both support sizes.
In the four remaining cases the implication is from extension to ground. -/
structure LowerComparison (M N : Set ZFSet.{u}) [TransitiveZF M] [TransitiveZF N] : Prop
    extends SmallComparison M N where
  al : Al N ↔ Al M
  not_hp : ¬ Hp N
  f_down : F N → F M
  l_down : L N → L M
  n_down : Internal.N N → Internal.N M
  i_down : I N → I M

theorem SpaceLaw.Reduces.descend {P : ZFProperty.{u}} {law : SpaceLaw P} {d : TestBound.{u}}
    (r : law.Reduces d) {G : Set ZFSet.{u}} [TransitiveModel G] {e : Agreement G N}
    (h : e.Protects (d.val G)) (hp : P N) : P G :=
  r.of_tests ((law.tests_iff h).mp (law.tests hp))

theorem LowerComparison.of_agreement {G : Set ZFSet.{u}} [TransitiveModel G]
    {e : Agreement G N} (hi : e.Protects (piBound G))
    (hu : CountableUnionsIn N) (hn : ¬ ChoiceIn N) : LowerComparison G N := by
  have hb := protects_separable hi
  have hr := protects_reals hb
  have hw : e.Protects ZFSet.omega := ⟨e.naturals, hr.carrier⟩
  exact ⟨SmallComparison.of_agreement hb, Al.agrees hu hw, not_hp_of_not_choice hn,
    F.reduces.descend hr, L.reduces.descend hr, Internal.N.reduces.descend hr, I.reduces.descend hi⟩

/-- All fourteen readings, including the negative answer for Hp. -/
structure Comparison (M N : Set ZFSet.{u}) [TransitiveZF M] [TransitiveZF N] : Prop
    extends LowerComparison M N where
  f_up : F M → F N
  l_up : L M → L N
  n_up : Internal.N M → Internal.N N
  i_up : I M → I N

namespace Comparison

theorem f (h : Comparison M N) : F N ↔ F M := ⟨h.f_down, h.f_up⟩
theorem l (h : Comparison M N) : L N ↔ L M := ⟨h.l_down, h.l_up⟩
theorem n (h : Comparison M N) : Internal.N N ↔ Internal.N M := ⟨h.n_down, h.n_up⟩
theorem i (h : Comparison M N) : I N ↔ I M := ⟨h.i_down, h.i_up⟩

/-- A sufficiently high symmetric extension always has this comparison. -/
theorem of_interval {G : CTM.{u}} {E : Symmetric.Interval G}
    (hi : E.Protects (piBound G.carrier)) : Comparison G.carrier E.middle.carrier := by
  have hm := powersetIn_mem (omega_mem (M := G.carrier))
  have hs := hi.of_injection sepBound_mem (hasInjectionIn_self_powersetIn sepBound_mem)
  have hr := hs.of_injection hm (hasInjectionIn_self_powersetIn hm)
  exact ⟨LowerComparison.of_agreement hi.1 E.middle.holds.countableChoice.unions E.no_choice,
    (F.middle hr).mpr, (L.middle hr).mpr, (N.middle hr).mpr, (I.middle hi).mpr⟩

/-- A common extension, also keeping the assertion supplied by the caller. -/
theorem retaining {G : CTM.{u}} {Q : ZFProperty.{u}} (hq : StableAbove G.carrier Q) :
    ∃ W : CTMOf.{u} DependentChoiceIn, G.carrier ⊆ W.carrier ∧ ¬ ChoiceIn W.carrier ∧
      Comparison G.carrier W.carrier ∧ Q W.carrier := by
  obtain ⟨X, hx, keep⟩ := hq
  obtain ⟨E, he⟩ := Symmetric.Interval.exists_protecting
    (union_mem hx (piBound_mem (M := G.carrier)))
  exact ⟨E.middle, E.lower.subset, E.no_choice, of_interval (he.right piBound_mem),
    keep E.lower (he.1.left hx)⟩

/-- Drop full Choice while retaining DC and the indicated comparisons. -/
theorem exists_extension (G : CTM.{u}) :
    ∃ W : CTMOf.{u} DependentChoiceIn, G.carrier ⊆ W.carrier ∧ ¬ ChoiceIn W.carrier ∧
      Comparison G.carrier W.carrier := by
  obtain ⟨W, hw, hn, h, _⟩ := retaining (G := G) (Q := fun _ _ ↦ True)
    ⟨∅, empty_mem G.carrier, fun _ _ ↦ trivial⟩
  exact ⟨W, hw, hn, h⟩

end Comparison

end TopologyByExample.Forcing.Internal
