/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.LeastBit
public import TopologyByExample.Forcing.Logic.DedekindFinite
public import TopologyByExample.Forcing.Logic.Laws

/-!
# The empty real as an accumulation point

The empty real is adherent to a set that meets every least-bit
fibre. Thus in a sequential Cantor space a family of nonempty reals
meeting every such fibre must admit an injection from ω.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology

variable {M : MembershipModel.{u}}
variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

variable {w A z : M.Domain}

theorem adherent_zero (hw : M.Naturals w) (hz : M.IsZero z)
    (ha : ∀ x ∈ A, x ⊆ w) (hh : ∀ n ∈ w, ∃ x ∈ A, M.LeastBit n x) :
    Adherent M (Cube.opens w w) A z := by
  intro U hu hzu
  obtain ⟨F, ⟨hf, hk⟩, he⟩ := (Cube.mem_opens.mp hu).2 z hzu
  obtain ⟨n, hn, he'⟩ := hk.bounded hw hf
  obtain ⟨x, hx, _, hbit⟩ := hh n hn
  refine ⟨x, hx, he x (mem_power.mpr (ha x hx)) ?_⟩
  exact fun k hk => iff_of_false (hbit k (he' k hk)) (hz k)

theorem CantorSequential.injection (h : CantorSequential M) (hw : M.Naturals w)
    (ha : ∀ x ∈ A, x ⊆ w) (hne : ∀ x ∈ A, ∃ k, k ∈ x)
    (hh : ∀ n ∈ w, ∃ x ∈ A, M.LeastBit n x) : M.BoundedBy w A := by
  apply Classical.byContradiction
  intro hn
  have hs := (onCantor_iff hw _).mp h
  have hc := hs.closed_of_no_injection hw (Cube.isTopology hw w)
    (Cube.hausdorff hw w).t1 (fun x hx => mem_power.mpr (ha x hx)) hn
  obtain ⟨z, _, hz⟩ := hw.zero
  have hza := hc.mem (mem_power.mpr (hz.subset _)) (adherent_zero hw hz ha hh)
  obtain ⟨k, hk⟩ := hne z hza
  exact hz k hk

derive_law CantorSequential.injection

end Topology

end TopologyByExample.Forcing.MembershipModel
