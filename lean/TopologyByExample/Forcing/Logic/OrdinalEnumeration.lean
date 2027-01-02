/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.OrdinalRecursion
public import TopologyByExample.Forcing.Logic.OrdinalSurjections
public import TopologyByExample.Forcing.Logic.Hartogs
public import TopologyByExample.Forcing.Logic.NonemptySubsets

/-!
# Local well-ordering by repeated choice

A selector on the nonempty subsets of X enumerates X before any
ordinal which fails to inject into X. The recursion takes values in
X, so only the construction of the ordinal bound needs Replacement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

variable {A X g : M.Domain}

/-- Delete the values which already occur in the graph. -/
abbrev unused (X f : M.Domain) : M.Domain :=
  M.cut X fun x => ¬ ∃ j, M.Edge f j x

theorem Selector.wellOrderable (h : M.Selector X g) (ho : M.Ordinal A)
    (hne : ¬ M.BoundedBy A X) : M.WellOrderable X := by
  apply Classical.byContradiction
  intro hn
  let step := fun (_ f x : M.Domain) => M.Edge g (unused X f) x
  have total : ∀ i ∈ A, ∀ f, M.Maps i X f → ∃ x ∈ X, step i f x := by
    intro i hi f hf
    apply h.1.total
    refine mem_parts.mpr ⟨fun _ h => (mem_cut.mp h).1, ?_⟩
    apply Classical.byContradiction
    intro he
    refine hn ⟨i, ho.mem hi, f, hf, fun x hx => ?_⟩
    apply Classical.byContradiction
    intro no
    exact he ⟨x, mem_cut.mpr ⟨hx, fun ⟨j, e⟩ => no ⟨j, hf.source e, e⟩⟩⟩
  obtain ⟨f, hf, hr, _⟩ := ho.recursionIn X step total
    (fun _ _ _ _ _ _ _ _ => h.1.unique)
  have fresh {i x} (e : M.Edge f i x) : x ∈ unused X (M.restrictTo f i) :=
    h.2 _ _ (hr.2 i (hf.source e) x e)
  have distinct {i j x} (e : M.Edge f i x) (d : M.Edge f j x) : i ∉ j :=
    fun hij => (mem_cut.mp (fresh d)).2 ⟨i, edge_restrict.mpr ⟨hij, e⟩⟩
  apply hne
  apply Injects.bound (f := f)
  refine ⟨hf, fun i hi j hj _ _ e d => ?_⟩
  exact ((ho.2.2.1 i hi j hj).resolve_left (distinct e d)).resolve_right (distinct d e)

theorem SelectsIn.wellOrderable_of_hartogs (h : M.SelectsIn X) (hk : M.Hartogs X A) :
    M.WellOrderable X := by
  obtain ⟨_, hg⟩ := h.graph
  exact hg.wellOrderable hk.1 hk.2.1

theorem SelectsIn.wellOrderable [M.Has .replacement] (h : M.SelectsIn X) :
    M.WellOrderable X := h.wellOrderable_of_hartogs (hartogs_spec X)

theorem wellOrderable_iff [M.Has .replacement] : M.WellOrderable X ↔ M.SelectsIn X :=
  ⟨WellOrderable.selectsIn, SelectsIn.wellOrderable⟩

theorem ordinalChoice_of_choice [M.Has .replacement] (h : M.Holds choiceFunctions) :
    M.OrdinalChoice := by
  intro X
  exact SelectsIn.wellOrderable fun D _ => selects_of_choice (M.profile_choice.mpr h) D

end TopologyByExample.Forcing.MembershipModel
