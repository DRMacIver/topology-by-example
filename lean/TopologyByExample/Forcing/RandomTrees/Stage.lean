/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTrees.Poset
public import TopologyByExample.Forcing.TreePoset.Stage

/-!
# Names for the conditions of the poset for all good ideals

For a forcing `P` in `M` we define a set of names for all conditions of the poset for the good
ideals of `M[G]`, uniformly in `P`. We start from the canonical names of the countable ordinals of
`M` and form names for subsets and pairs. The names suffice if `P` preserves `ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomTrees

open TransitiveModel TreePoset
open Iterand (powN pairN checkN powN_mem pairN_mem checkN_mem defTerm_powN defTerm_pairN isName_powN
  isName_pairN isName_checkN Covers covers_checkN)

section Pool

variable (M : Set ZFSet.{u}) [TransitiveModel M]

/-- Names for all sets of countable ordinals. -/
def setN (P : ZFSet.{u}) : ZFSet.{u} := powN M P (checkN (aleph1In M))

/-- Names for all good ideals. -/
def goodN (P : ZFSet.{u}) : ZFSet.{u} := powN M P (setN M P)

/-- Names for all points. -/
def pointN (P : ZFSet.{u}) : ZFSet.{u} := pairN (goodN M P) (checkN (aleph1In M))

/-- Names for all promises. -/
def promiseN (P : ZFSet.{u}) : ZFSet.{u} :=
  pairN (powN M P (goodN M P)) (powN M P (powN M P (pointN M P)))

/-- Names for all conditions. -/
def idealPool (P : ZFSet.{u}) : ZFSet.{u} :=
  pairN (powN M P (pointN M P)) (powN M P (promiseN M P))

variable {M} {P τ : ZFSet.{u}}

/-- The set of names for sets of countable ordinals is in the model. -/
theorem setN_mem (hP : P ∈ M) : setN M P ∈ M := powN_mem hP (checkN_mem aleph1In_mem)

/-- The set of names for good ideals is in the model. -/
theorem goodN_mem (hP : P ∈ M) : goodN M P ∈ M := powN_mem hP (setN_mem hP)

/-- The set of names for points is in the model. -/
theorem pointN_mem (hP : P ∈ M) : pointN M P ∈ M :=
  pairN_mem (goodN_mem hP) (checkN_mem aleph1In_mem)

/-- The set of names for promises is in the model. -/
theorem promiseN_mem (hP : P ∈ M) : promiseN M P ∈ M :=
  pairN_mem (powN_mem hP (goodN_mem hP)) (powN_mem hP (powN_mem hP (pointN_mem hP)))

/-- The set of names for conditions is in the model. -/
theorem idealPool_mem (hP : P ∈ M) : idealPool M P ∈ M :=
  pairN_mem (powN_mem hP (pointN_mem hP)) (powN_mem hP (promiseN_mem hP))

/-- The set of names is uniformly definable from the forcing. -/
theorem definable_idealPool : Definable2 M (fun P y ↦ y = idealPool M P) := by
  have hP : DefTerm M (fun ρ ↦ ρ 0) := .var 0
  have hc : DefTerm M (fun _ ↦ checkN (aleph1In M)) := .const (checkN_mem aleph1In_mem)
  have hg := defTerm_powN hP (defTerm_powN hP hc)
  have hx := defTerm_powN hP (defTerm_pairN hg hc)
  have h := defTerm_pairN hx (defTerm_powN hP
    (defTerm_pairN (defTerm_powN hP hg) (defTerm_powN hP hx)))
  exact (h.graph.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl

/-- The elements of `goodN M P` are names. -/
theorem isName_goodN (hP : P ∈ M) (h0 : ∅ ∈ P) (hτ : τ ∈ goodN M P) : IsName P τ :=
  isName_powN hP (setN_mem hP) (fun _ ↦ isName_powN hP (checkN_mem aleph1In_mem)
    fun _ ↦ isName_checkN h0) hτ

/-- The elements of `pointN M P` are names. -/
theorem isName_pointN (hP : P ∈ M) (h0 : ∅ ∈ P) (hτ : τ ∈ pointN M P) : IsName P τ :=
  isName_pairN h0 (fun _ ↦ isName_goodN hP h0) (fun _ ↦ isName_checkN h0) hτ

/-- The elements of `promiseN M P` are names. -/
theorem isName_promiseN (hP : P ∈ M) (h0 : ∅ ∈ P) (hτ : τ ∈ promiseN M P) : IsName P τ :=
  isName_pairN h0 (fun _ ↦ isName_powN hP (goodN_mem hP) fun _ ↦ isName_goodN hP h0)
    (fun _ ↦ isName_powN hP (powN_mem hP (pointN_mem hP)) fun _ ↦
      isName_powN hP (pointN_mem hP) fun _ ↦ isName_pointN hP h0) hτ

/-- The elements of the pool are names. -/
theorem isName_idealPool (hP : P ∈ M) (h0 : ∅ ∈ P) (hτ : τ ∈ idealPool M P) : IsName P τ :=
  isName_pairN h0 (fun _ ↦ isName_powN hP (pointN_mem hP) fun _ ↦ isName_pointN hP h0)
    (fun _ ↦ isName_powN hP (promiseN_mem hP) fun _ ↦ isName_promiseN hP h0) hτ

end Pool

/-! ### Evaluation of the names -/

section Eval

variable (M : CTM.{u}) {P : ForcingPoset M.carrier} (ho : P.one = ∅) {G : Set ZFSet.{u}}
  (hG : IsGeneric P G) (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)

include ho h1

/-- All good ideals of the extension have names in `goodN` if `ω₁` is preserved. -/
theorem covers_goodN : Covers G (goodN M.carrier P.P) (goods (M.extend P hG).carrier) := by
  have h0P := hG.subset (ho ▸ hG.one_mem : (∅ : ZFSet.{u}) ∈ G)
  have hc := checkN_mem (M := M.carrier) aleph1In_mem
  have hs : Covers G (setN M.carrier P.P)
      (ctbl (M.extend P hG).carrier (aleph1In (M.extend P hG).carrier)) :=
    (covers_checkN M ho hG _).pow M hG hc (fun _ ↦ isName_checkN h0P) fun y hy ↦ by
      obtain ⟨hy, hyW, -⟩ := (mem_ctbl aleph1In_mem).mp hy
      exact ⟨hy, h1 ▸ hyW⟩
  exact hs.pow M hG (setN_mem P.P_mem)
    (fun _ ↦ isName_powN P.P_mem hc fun _ ↦ isName_checkN h0P)
    fun I hI ↦ by
      have hd := (mem_goods.mp hI).1
      exact ⟨hd.mem, fun x hx ↦ (mem_ctbl aleph1In_mem).mpr
        ⟨trans hd.mem hx, hd.subset x hx, hd.countable x hx⟩⟩

/-- All points of the extension have names in `pointN` if `ω₁` is preserved. -/
theorem covers_pointN : Covers G (pointN M.carrier P.P) (points (M.extend P hG).carrier) :=
  Covers.pair (ho ▸ hG.one_mem) (covers_goodN M ho hG h1) (covers_checkN M ho hG _)
    fun z hz ↦ by rwa [points, h1] at hz

/-- All promises of the extension have names in `promiseN` if `ω₁` is preserved. -/
theorem covers_promiseN :
    Covers G (promiseN M.carrier P.P) (promises (M.extend P hG).carrier) := by
  have h0P := hG.subset (ho ▸ hG.one_mem : (∅ : ZFSet.{u}) ∈ G)
  have hf : Covers G (powN M.carrier P.P (goodN M.carrier P.P))
      (b3FinSubsetsIn (M.extend P hG).carrier (goods (M.extend P hG).carrier)) :=
    (covers_goodN M ho hG h1).pow M hG (goodN_mem P.P_mem) (fun _ ↦ isName_goodN P.P_mem h0P)
      fun y hy ↦ ⟨((mem_b3FinSubsetsIn goods_mem).mp hy).1,
        ((mem_b3FinSubsetsIn goods_mem).mp hy).2.1⟩
  have hx : Covers G (powN M.carrier P.P (pointN M.carrier P.P))
      (ctbl (M.extend P hG).carrier (points (M.extend P hG).carrier)) :=
    (covers_pointN M ho hG h1).pow M hG (pointN_mem P.P_mem) (fun _ ↦ isName_pointN P.P_mem h0P)
      fun y hy ↦ ⟨((mem_ctbl points_mem).mp hy).1, ((mem_ctbl points_mem).mp hy).2.1⟩
  exact Covers.pair (ho ▸ hG.one_mem) hf (hx.pow M hG (powN_mem P.P_mem (pointN_mem P.P_mem))
    (fun _ ↦ isName_powN P.P_mem (pointN_mem P.P_mem) fun _ ↦ isName_pointN P.P_mem h0P)
      fun y hy ↦ (mem_powersetIn (ctbl_mem points_mem)).mp hy) fun _ h ↦ h

end Eval

end TopologyByExample.Forcing.RandomTrees
