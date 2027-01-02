/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Bounds
public import TopologyByExample.Forcing.Logic.ForcedTheory
public import TopologyByExample.Forcing.Logic.ZFC

/-!
# ZF is forced at every condition of an admitted name domain

Apply the closure checks directly to the graph of names. The result
works for arbitrary transitive ZF grounds, with no countability
assumption on the ground and no generic filter parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace IsNameDomain

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M}
  {H : ZFSet.{u} → Prop} (D : IsNameDomain P H)

/-- View the ordinary check name in the domain. -/
abbrev groundName (x : M) : D.semantics.Name :=
  ⟨check P.one x.val, check_mem P.one_mem x.property, D.ground x.property⟩

/-- Each ground member occurs permanently and there are no other active entries. -/
theorem checks : D.entries.Checks (MembershipModel.ofClass M TransitiveZF.nonempty)
    D.groundName := by
  intro p a x
  rw [D.active_iff]
  constructor
  · rintro ⟨s, _, he, _⟩
    obtain ⟨y, hy, h⟩ := mem_check.mp he
    exact ⟨⟨y, trans a.property hy⟩, hy, Subtype.ext (ZFSet.pair_inj.mp h).1.symm⟩
  rintro ⟨y, hy, rfl⟩
  exact ⟨_, P.one_mem_P, mem_check.mpr ⟨y.val, hy, rfl⟩, P.le_one _ p.property⟩

theorem _root_.TopologyByExample.Forcing.MembershipModel.wf_ofClass
    {A : Set ZFSet.{u}} (hne : A.Nonempty) :
    WellFounded (MembershipModel.ofClass A hne).mem := by
  refine WellFounded.intro fun x ↦ ?_
  induction hr : x.val.rank using WellFoundedLT.induction generalizing x with
  | ind o ih =>
    constructor
    intro y hy
    subst o
    exact ih _ (ZFSet.rank_lt_of_mem hy) y rfl

/-- Bounded absoluteness for ground names. -/
def groundCopy : D.semantics.Ground (MembershipModel.ofClass M TransitiveZF.nonempty) :=
  D.checks.ground (MembershipModel.wf_ofClass TransitiveZF.nonempty)
    (MembershipModel.profile_extensionality.mp
      (fun φ h ↦ TransitiveZF.models M φ (.inl ⟨.extensionality, trivial, h⟩)))

theorem entries_closed : D.entries.Closed where
  extensional := D.forces_extensionality
  pairs := D.entries_pair
  unions := D.entries_union
  cuts := D.entries_cut
  subsets := D.entries_subsets
  infinity p := NameModel.Presentation.inductive_of_omega
    (D.groundCopy.infinity (TransitiveZF.models M _ (.inl ⟨.omegaInfinity, trivial, rfl⟩)) p)

/-- Every axiom, including every individual schema instance, is forced. -/
theorem forces_zf (p : P.order.Condition) :
    D.semantics.ForcesTheory p AxiomSystem.zf.theory :=
  D.entries_closed.zf D.entries_witnesses D.entries_wf p

/-- Use a first-order proof over any fragment implied by ZF. -/
theorem force_from {T : AxiomSystem} {Q : ZFProperty.{u}} {s : Statement Q}
    {p : ZFSet.{u}} (hp : p ∈ P.P) (hT : AxiomSystem.zf.Implies T)
    (h : Provable T.theory s.sentence) : D.Forces p s :=
  D.of_derivation hp ((D.forces_zf ⟨p, hp⟩).implies hT) h

theorem force_zermelo {Q : ZFProperty.{u}} {s : Statement Q} {p : ZFSet.{u}}
    (hp : p ∈ P.P) (h : Provable AxiomSystem.zermeloWithoutFoundation.theory s.sentence) :
    D.Forces p s :=
  D.of_derivation hp (D.entries_closed.zermelo ⟨p, hp⟩) h

end IsNameDomain

end TopologyByExample.Forcing
