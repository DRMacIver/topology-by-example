/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Comparison
public import TopologyByExample.Theorems.CellLike.PrincipalCharts
public import TopologyByExample.Theorems.CellLike.WordFamily

/-!
# Induction through the cocycle spaces

Shift each word in a square-free generating system by one. In the
classifying object one degree higher the corresponding classes are
polynomial generators.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {K : Type} {I : Type*} {g : K → ℕ}

namespace Classifier

theorem path_basis (h : ∀ k, 0 < g k) (e : I → K) (w : I → List ℕ)
    (hv : ∀ j, Iterated.Valid (g (e j)) (w j))
    (hf : ((fundamental g).words e w).LocallyFinite)
    (hb : ((fundamental g).words e w).simple.Basis) :
    ((fundamental (raise g)).words e (fun j ↦ Iterated.shift (w j))).powers.Basis := by
  let T := (Principal.path g).primary h
  have ht : ∀ j, Iterated.Valid (T.deg (e j)) (w j) := hv
  rw [← path_base h, ← T.words_base e w ht]
  apply (T.words e w ht).polynomial (scalar (fun _ ↦ Nat.succ_pos _) True) (paths_acyclic g)
  · rw [T.words_fibre]
    exact hf
  · rw [T.words_fibre]
    exact hb

end Classifier

namespace Family

variable {X : SSet.{0}} {U : Family X I} {J : Type*} {V : Family X J}

/-- Transfer finite type along a degree-preserving injection. -/
theorem LocallyFinite.embed (h : V.LocallyFinite) (e : I ↪ J)
    (hd : ∀ i, U.deg i = V.deg (e i)) : U.LocallyFinite := by
  intro n
  let _ := h n
  let t : U.Index n → V.Index n :=
    fun i ↦ ⟨e i, (hd i.val).symm.trans i.property⟩
  exact Finite.of_injective t fun _ _ he ↦
    Subtype.ext (e.injective (congrArg (fun j : V.Index n ↦ j.val) he))

theorem LocallyFinite.next {Y : SSet.{0}} (h : U.LocallyFinite) {W : Family Y I}
    (hd : ∀ i, W.deg i = U.deg i + 1) : W.LocallyFinite := by
  intro n
  let _ := h.through n
  let t : W.Index n → U.Through n :=
    fun i ↦ ⟨i, (Nat.le_succ _).trans_eq ((hd i.val).symm.trans i.property)⟩
  exact Finite.of_injective t fun _ _ he ↦
    Subtype.ext (congrArg (fun j : U.Through n ↦ j.val) he)

end Family

end TopologyByExample.CellLike
