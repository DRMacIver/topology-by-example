/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ChoiceByRank
public import TopologyByExample.Forcing.Logic.SelectorsOnSets
public import TopologyByExample.Forcing.Logic.ChoiceProfiles
public import TopologyByExample.Forcing.Logic.HpMultiple
public import TopologyByExample.Forcing.Logic.SentenceRules

/-!
# Multiple choice on the well-founded part

A single graph on the nonempty subsets of T supplies choices for
every family of subsets of T. For T equal to the power set of the
natural numbers, the required local well-foundedness is automatic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


open Topology

variable {w A B T : M.Domain}

theorem SelectsIn.subset (h : M.SelectsIn T) (hs : B ⊆ T) : M.SelectsIn B :=
  fun D hd => h D fun E he => subset_trans (hd E he) hs

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

open Topology.MultipleChoice

theorem Topology.MultipleAt.selectsIn (h : MultipleAt M w) (hw : M.Naturals w)
    (ht : M.TransitiveSet T) (hT : M.WellFoundedOn T) : M.SelectsIn T := by
  obtain ⟨f, hf⟩ := samples h T
  obtain ⟨R, hr⟩ := fixed T f
  have hg := good hw ht hT hf hr
  intro D hs he
  let P := fun E x => ∃ B, M.Edge f E B ∧ x ∈ B ∧ M.Edge R B x
  have hd : M.RelDef P := by set_definable
  have total : ∀ E ∈ D, ∃ x ∈ T, P E x := by
    intro E hE
    have sub := hs _ hE
    obtain ⟨B, hb, ⟨⟨k, l⟩, a⟩⟩ := hf.get (mem_parts.mpr ⟨sub, he _ hE⟩)
    obtain ⟨x, hx, e, _⟩ := hg B ⟨⟨subset_trans k sub, l⟩, a⟩
    exact ⟨x, sub _ (k _ hx), B, hb, hx, e⟩
  have uniq : ∀ E ∈ D, ∀ x ∈ T, ∀ y ∈ T, P E x → P E y → x = y := by
    rintro E hE _ _ _ _ ⟨B, hb, hx, ex⟩ ⟨C, hc, hy, ey⟩
    obtain rfl := hf.unique hb hc
    have sub := hs _ hE
    obtain ⟨⟨k, l⟩, a⟩ := hf.2 E (mem_parts.mpr ⟨sub, he _ hE⟩) B hb
    obtain ⟨z, _, _, u⟩ := hg B ⟨⟨subset_trans k sub, l⟩, a⟩
    exact (u _ hx ex).trans (u _ hy ey).symm
  obtain ⟨g, hg, e⟩ := hd.maps D T total uniq
  refine ⟨_, hg.functionOn, ?_⟩
  intro E hE x hx
  obtain ⟨_, _, B, hb, hx, _⟩ := (e E x).mp hx
  exact (hf.2 E (mem_parts.mpr ⟨hs _ hE, he _ hE⟩) B hb).1.1 _ hx

namespace Topology

theorem MultipleAt.selects_reals (h : MultipleAt M w) (hw : M.Naturals w) :
    M.SelectsIn (M.power w) :=
  h.selectsIn hw hw.transitiveSet.power hw.wellFoundedOn.power

theorem MultipleChoice.realChoice (h : MultipleChoice M) : M.Holds countableRealChoice := by
  obtain ⟨w, hw, h⟩ := h
  apply M.profile_realChoice.mp
  apply hw.profile_real.mpr
  exact fun B hb =>
    ((h.selects_reals hw).subset (B := B) fun _ hx => mem_power.mpr (hb _ hx)).on w

theorem Hp.realChoice (h : Hp M) : M.Holds countableRealChoice :=
  h.multipleChoice.realChoice

derive_law Hp.realChoice
derive_law MultipleChoice.realChoice

open AxiomSystem

theorem MultipleChoice.implies_realChoice :
    Provable zermeloWithoutFoundation.theory (MultipleChoice.formula.imp countableRealChoice) :=
  MultipleChoice.realChoice.proof.over zermeloWithoutFoundation

theorem Hp.implies_realChoice :
    Provable zermeloWithoutFoundation.theory (Hp.formula.imp countableRealChoice) :=
  Hp.realChoice.proof.over zermeloWithoutFoundation

end Topology

end TopologyByExample.Forcing.MembershipModel
