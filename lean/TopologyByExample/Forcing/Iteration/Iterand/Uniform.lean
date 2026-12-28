/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Iterand.Formula

/-!
# Iterands whose conditions are not subsets of a set of the ground model

If the conditions of a poset are built from sets of the extension in several steps, for example as
pairs of a countable set of trees and a countable set of families of trees, then the nice names for
subsets of a set of the ground model do not suffice. To get an iterand from such a poset one gives

* a formula for the order, uniform in all transitive models, with parameters in the ground model
  (`OrderFormula`);
* a set of names, definable from the set of conditions of the preceding forcing, usually by the
  operations `powN`, `pairN` and `checkN`;
* a proof that each name for a condition is equivalent to a name in this set.

The result is `OrderFormula.iterand`. The iterands of its iteration `Iterand.spec` are the posets of
the extensions, by `Iterand.supplies_spec`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Iterand.OrderFormula

open TransitiveModel PartitionForcing

variable {M : CTM.{u}} (F : OrderFormula M.carrier)

/-- The iterand of the posets `poset N`, whose order is given by the formula `F` in all transitive
models, with the names `names P` for the conditions in the extension by a forcing whose set of
conditions is `P`. -/
def iterand {names : ZFSet.{u} → ZFSet.{u}} {one : ZFSet.{u}}
    (poset : ∀ (N : Set ZFSet.{u}) [TransitiveModel N], ForcingPoset N)
    (form_iff : ∀ (N : Set ZFSet.{u}) [TransitiveModel N], ∀ c ∈ N, ∀ g ∈ N, ∀ σ ∈ N, ∀ τ ∈ N,
      M.carrier ⊆ N → (F.form N (assign F.par c g σ τ) ↔ (poset N).Le σ τ))
    (names_mem : ∀ {P}, P ∈ M.carrier → names P ∈ M.carrier)
    (definable_names : Definable2 M.carrier fun P y ↦ y = names P)
    (isName_names : ∀ {P τ}, P ∈ M.carrier → ∅ ∈ P → τ ∈ names P → IsName P τ)
    (one_mem_names : ∀ {P}, P ∈ M.carrier → ∅ ∈ P → one ∈ names P)
    (poset_one : ∀ (N : Set ZFSet.{u}) [TransitiveModel N] {G : Set ZFSet.{u}}, ∅ ∈ G →
      (poset N).one = val G one)
    (exists_name : ∀ P : ForcingPoset M.carrier, P.one = ∅ → ∀ σ ∈ M.carrier, IsName P.P σ →
      ∃ τ ∈ names P.P, ∀ {G : Set ZFSet.{u}} (hG : IsGeneric P G),
        val G σ ∈ (poset (M.extend P hG).carrier).P → val G τ = val G σ) : Iterand M where
  names P _ := names P
  ForcesLe := F.ForcesLe ∅
  one := one
  poset _ P _ _ hG := poset (M.extend P hG).carrier
  names_mem hP _ := names_mem hP
  definable_names := (definable_names.reindex (fun | 0 => 0 | _ => 2)).of_iff fun _ _ ↦ Iff.rfl
  isName_names P ho _ hτ := isName_names P.P_mem (ho ▸ P.one_mem_P) hτ
  definable_forcesLe := F.definable_forcesLe (empty_mem _)
  forcesLe_iff hβ P ho G hG σ hσ τ hτ := by
    have h0 : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
    have hB := names_mem P.P_mem
    have hs := isName_names P.P_mem h0 hσ
    have ht := isName_names P.P_mem h0 hτ
    have hN := subset_genericExtension P hG.one_mem
    exact (F.forcesLe_iff (empty_mem _) hβ P ho hG (trans hB hσ) hs (trans hB hτ) ht).trans
      (form_iff (M.extend P hG).carrier _ (hN (entry_mem (empty_mem _) hβ)) _
        (genericSet_mem_genericExtension P hG.toIsFilter) _ ⟨σ, trans hB hσ, hs, rfl⟩ _
          ⟨τ, trans hB hτ, ht, rfl⟩ hN)
  one_mem :=
    have h : ({∅} : ZFSet.{u}) ∈ M.carrier := singleton_mem (empty_mem _)
    trans (names_mem h) (one_mem_names h (ZFSet.mem_singleton.mpr rfl))
  one_mem_names P ho := one_mem_names P.P_mem (ho ▸ P.one_mem_P)
  poset_one _ P ho _ hG := poset_one _ (ho ▸ hG.one_mem)
  exists_name _ P ho σ hσ hn := exists_name P ho σ hσ hn

end TopologyByExample.Forcing.Iterand.OrderFormula
