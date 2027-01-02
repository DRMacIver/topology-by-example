/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcingNaturals
public import TopologyByExample.Forcing.Logic.GroundNames
public import TopologyByExample.Forcing.Logic.NaturalGrowth
public import TopologyByExample.Forcing.Logic.FullNumerals
public import TopologyByExample.Forcing.Logic.FullTheory

/-!
# Which natural numbers survive ground interpretation

In a ground with externally well-founded natural numbers,
the name for its least inductive set is forced to remain least.
There is no well-foundedness hypothesis on the whole ground.
For a full ground we can also recover an actual numeral locally.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

open MembershipModel

namespace NameModel

variable {P : ForcingOrder.{u}} {S : NameModel.{u,v} P}
  {p q r : P.Condition} {φ ψ : ZFFormula} {ρ σ : Nat → S.Name}

universe w

namespace Ground

variable {V : MembershipModel.{w}} (g : S.Ground V)

theorem zero {x : V.Domain} (hx : V.IsZero x) (p : P.Condition) :
    IsZero.forcing S p (g.name x) :=
  (g.delta (isDelta0_isEmpty 0) p (fun _ => x)).mpr ((V.eval_isEmpty _ _).mpr hx)

theorem next {x y : V.Domain} (hy : V.Next x y) (p : P.Condition) :
    Next.forcing S p (g.name x) (g.name y) :=
  (g.delta (isDelta0_isSucc 0 1) p (cons x fun _ => y)).mpr ((V.eval_isSucc _ _ _).mpr hy)

theorem inductiveSet {a : V.Domain} (ha : V.Inductive a) (p : P.Condition) :
    Inductive.forcing S p (g.name a) := by
  have d : IsDelta0Formula (isInductiveSet 0) :=
    .and (.bex _ (isDelta0_isEmpty _)) (.ball _ (.bex _ (isDelta0_isSucc _ _)))
  exact (g.delta d p (fun _ => a)).mpr ((V.eval_isInductiveSet _ _).mpr ha)

theorem naturals [V.Has .separation] {ω : V.Domain} (hw : V.Naturals ω)
    (ha : ∀ i ∈ ω, Acc V.mem i) (he : S.Forces p zfcExtensionality) :
    Naturals.forcing S p (g.name ω) := by
  refine Naturals.forcing_iff.mpr ⟨g.inductiveSet hw.toInductive p, ?_⟩
  intro q hq a hi r hr x hx
  apply (S.regular_mem x a).of_dense
  apply ((g.generate _ _ _).mp hx).map
  rintro s hs ⟨n, hn, eq⟩
  apply NameModel.mem.left _ eq.symm
  have ext := he.mono (P.trans hs (P.trans hr hq))
  have h := hi.mono (P.trans hs hr)
  clear eq
  induction (ha n hn) with
  | intro n _ ih =>
    rcases hw.zero_or_next hn with hz | ⟨m, hm, hn⟩
    · exact h.mem_zero ext (g.zero hz _)
    exact h.mem_next ext (ih m hn.mem hm) (g.next hn _)

variable {U : MembershipModel.{w+1}} [Full U] (f : S.Ground U)

theorem omega (he : S.Forces p zfcExtensionality) :
    Naturals.forcing S p (f.name (Full.omega U)) := by
  letI : U.Has .separation := ⟨profile_separation.mpr (Full.separates U)⟩
  apply f.naturals (Full.naturals U) _ he
  intro i hi
  obtain ⟨n, rfl⟩ := Full.mem_omega.mp hi
  exact Full.numeral_acc U n

/-- Any member of the ground ω is locally a numeral. -/
theorem read {x : S.Name} (h : S.mem p x (f.name (Full.omega U))) :
    P.DenseBelow p (fun q => ∃ n, S.eq q x (f.name (Full.numeral U n))) := by
  apply ((f.generate _ _ _).mp h).map
  rintro _ _ ⟨y, hy, he⟩
  obtain ⟨n, rfl⟩ := Full.mem_omega.mp hy
  exact ⟨n, he⟩

theorem read_lt {x : S.Name} {n : Nat} (h : S.mem p x (f.name (Full.numeral U n))) :
    P.DenseBelow p (fun q => ∃ i, i < n ∧ S.eq q x (f.name (Full.numeral U i))) := by
  apply ((f.generate _ _ _).mp h).map
  rintro _ _ ⟨y, hy, he⟩
  obtain ⟨i, hi, rfl⟩ := Full.mem_numeral.mp hy
  exact ⟨i, hi, he⟩

end Ground

end NameModel

end TopologyByExample.Forcing
