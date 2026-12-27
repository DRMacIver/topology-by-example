/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Reading.Table
public import TopologyByExample.Forcing.Boolean.Reading.Transport
public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.TreePoset.Poset

/-!
# Enumerating a named family of sets

A single table suffices to enumerate names in all rows of a named
family. For a ccc forcing of size at most ℵ₁ under CH, each row
requires only ℵ₁ slots when its interpretation is nonempty and of
size at most the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset.Name

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {D I X : ZFSet.{u}}

/-- The members of a row in the interpretation of a name. -/
def row (W : P.Name) (_G) (hg : IsGeneric P _G) (d x : ZFSet.{u}) : Prop :=
  x ∈ apply (W.eval hg) d

/-- Each row has members and admits real codes in every generic extension. -/
def SmallRows (W : P.Name) (D : ZFSet.{u}) : Prop :=
  ∀ d ∈ D, ∀ G, ∀ hg : IsGeneric P G, (∃ x, x ∈ apply (W.eval hg) d) ∧
    HasInjectionIn (M.extend P hg).carrier (apply (W.eval hg) d)
      (powersetIn (M.extend P hg).carrier ZFSet.omega)

/-- Enumerate all rows using a common bound on countable ground relations. -/
theorem enumeration (W : P.Name) (hc : HasCCC M.carrier P)
    (hd : D ∈ M.carrier) (hi : I ∈ M.carrier)
    (h : HasInjectionIn M.carrier (TreePoset.ctbl M.carrier (ZFSet.prod P.P ZFSet.omega)) I)
    (hs : W.SmallRows D) : ∃ X, P.NameTable D I X W.row := by
  have pick := witnesses% P hd [w := .const W, i := .index P hd] in _V for y =>
    y = apply w i
  obtain ⟨T, ht, hn, he⟩ := pick fun d h G hg ↦ by
    exact ⟨_, apply_mem (W.mem_extend hg) ((P.checkName (trans hd h)).mem_extend hg), rfl⟩
  let σ : P.IndexedName hd := .table hd ht hn
  have key (d) (h : d ∈ D) (G) (hg : IsGeneric P G) :
      (σ.entry h).eval hg = apply (W.eval hg) d := by
    exact (he d h G hg).trans
      (congrArg (apply (W.eval hg)) (eval_checkName (P := P) (trans hd h) hg))
  refine σ.catalogs hi (fun d h' ↦ (σ.entry h').exists_catalog hc hi h ?_ ?_) ?_
  · intro G hg
    rw [key d h' G hg]
    exact (hs d h' G hg).1
  · intro G hg
    rw [key d h' G hg]
    exact (hs d h' G hg).2
  · intro d h G hg x _
    rw [key d h G hg]
    rfl

/-- Under CH, names for all members of a small named family fit in
an ℵ₁-column ground table. The number of rows is unrestricted. -/
theorem enumeration_aleph1 (W : P.Name) (hc : HasCCC M.carrier P) (hCH : CHIn M.carrier)
    (hb : HasInjectionIn M.carrier P.P (aleph1In M.carrier))
    (hd : D ∈ M.carrier) (hs : W.SmallRows D) :
    ∃ X, P.NameTable D (aleph1In M.carrier) X W.row := by
  refine W.enumeration hc hd aleph1In_mem ?_ hs
  refine size_countable_subsets 0 hCH (prod_mem P.P_mem omega_mem) ?_
  exact hasInjectionIn_prod_of_bounds aleph1In_mem isCardinalIn_aleph1In
    omega_subset_aleph1In P.P_mem omega_mem hb
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)

end TopologyByExample.Forcing.ForcingPoset.Name
