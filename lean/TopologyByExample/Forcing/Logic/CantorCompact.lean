/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.BinaryBranch
public import TopologyByExample.Forcing.Logic.Cantor
public import TopologyByExample.Forcing.Logic.Tails
public import TopologyByExample.Forcing.Logic.Zermelo

/-!
# Compactness of the Cantor space in weak set theory

If an open cover has no finite subcover, the prefixes that cannot be
covered by finitely many members form a pruned tree. Definable recursion
produces a branch in the model. One open set then covers a whole prefix.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology.Cube

variable (M : MembershipModel.{u})

/-- Some finite part of the cover suffices on this cylinder. -/
def FinitePatch (w X 𝒰 i x : M.Domain) : Prop :=
  ∃ C, C ⊆ 𝒰 ∧ Finite M w C ∧ ∀ y ∈ X, Agrees M i y x → ∃ U ∈ C, y ∈ U

derive_membership FinitePatch

variable {M} {w i j x y X 𝒰 U : M.Domain}

theorem Agrees.extend (h : Agrees M i y x) (s : M.Next i j) (e : i ∈ y ↔ i ∈ x) :
    Agrees M j y x := by
  intro k hk
  rcases s.cases hk with rfl | hki
  · exact e
  exact h _ hki

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

theorem prefix_inside (hw : M.Naturals w) (hU : U ∈ opens w w) (hx : x ∈ U) :
    ∃ i ∈ w, ∀ y ∈ M.power w, Agrees M i y x → y ∈ U := by
  obtain ⟨F, ⟨hs, hf⟩, h⟩ := (mem_opens.mp hU).2 x hx
  obtain ⟨i, hi, hFi⟩ := hf.bounded hw hs
  exact ⟨i, hi, fun y hy ha => h y hy (ha.restrict hFi)⟩

theorem FinitePatch.split (hw : M.Naturals w) (hi : i ∈ w) (s : M.Next i j) (hx : x ⊆ i)
    (h : FinitePatch M w X 𝒰 j x) (k : FinitePatch M w X 𝒰 j (M.insert i x)) :
    FinitePatch M w X 𝒰 i x := by
  obtain ⟨C, hC, hf, hc⟩ := h
  obtain ⟨D, hD, hg, hd⟩ := k
  refine ⟨M.join C D, fun _ ht => (mem_join.mp ht).elim (hC _) (hD _), hf.join hg hw, ?_⟩
  intro y hy ha
  by_cases e : i ∈ y
  · have a : Agrees M i y (M.insert i x) := by
      intro l hl
      have ne : l ≠ i := fun eq => hw.irrefl hi (eq ▸ hl)
      exact (ha _ hl).trans (mem_insert.trans
        ⟨fun he => he.resolve_left ne, Or.inr⟩).symm
    obtain ⟨U, hu, hu'⟩ := hd y hy (a.extend s
      ⟨fun _ => mem_insert.mpr (.inl rfl), fun _ => e⟩)
    exact ⟨U, mem_join.mpr (.inr hu), hu'⟩
  obtain ⟨U, hu, hu'⟩ := hc y hy (ha.extend s
    ⟨fun he => (e he).elim, fun he => (hw.irrefl hi (hx _ he)).elim⟩)
  exact ⟨U, mem_join.mpr (.inl hu), hu'⟩

theorem cantor_compact (hw : M.Naturals w) : Compact M w (M.power w) (opens w w) := by
  intro 𝒰 hu hcov
  apply Classical.byContradiction
  intro hb
  have tree : Pruned M w (fun i x => ¬FinitePatch M w (M.power w) 𝒰 i x) := by
    constructor
    · rintro o ho ⟨C, hc, hf, h⟩
      exact hb ⟨C, hc, hf, fun y hy => h y hy fun k hk => (ho k hk).elim⟩
    · intro i hi j s x hx bad
      by_cases h : FinitePatch M w (M.power w) 𝒰 j x
      · exact .inr fun k => bad (h.split hw hi s hx k)
      exact .inl h
  obtain ⟨r, hr, hp⟩ := branch hw tree
  obtain ⟨U, hU, hrU⟩ := hcov r (mem_power.mpr hr)
  obtain ⟨i, hi, e⟩ := prefix_inside hw (hu _ hU) hrU
  obtain ⟨x, _, bad, ha⟩ := hp i hi
  refine bad ⟨M.single U, ?_, Finite.single hw U, ?_⟩
  · intro V hv
    obtain rfl := (M.mem_single U V).mp hv
    exact hU
  · exact fun y hy ay => ⟨U, (M.mem_single U U).mpr rfl, e _ hy (ay.trans ha.symm)⟩

end Topology.Cube

namespace Topology

open AxiomSystem

theorem CantorCompact.proof : Provable zermeloWithoutFoundation.theory CantorCompact.formula := by
  apply prove_zermelo
  intro V _ _ _ _ _ w hw
  exact (CantorCompact.holds V).mpr
    ((onCantor_iff hw _).mpr (Cube.cantor_compact hw))

end Topology

end TopologyByExample.Forcing.MembershipModel
