/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Iterand.Uniform
public import TopologyByExample.Forcing.LadderRows.Poset

/-!
# The iterand uniformising a ladder system

We define the names for the poset uniformising a ladder system of the ground model in the form
required by countable support iterations. The construction is the one for the tree poset.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LadderPoset

open TransitiveModel
open Iterand (powN pairN checkN mem_powN powN_mem mem_pairN pairN_mem checkN_mem defTerm_powN
  defTerm_pairN isName_powN isName_pairN isName_checkN exists_powN Covers covers_checkN
  OrderFormula)
open TreePoset (Uniform pair_mem_sep)

/-! ### Names for the conditions -/

section Pool

variable (M : Set ZFSet.{u}) [TransitiveModel M]

/-- The set of all triples `(d, n, k)`. -/
def tris : ZFSet.{u} := ZFSet.prod (ZFSet.prod (aleph1In M) ZFSet.omega) ZFSet.omega

/-- Names for triples `(f, y, k)`. -/
def cellN (P : ZFSet.{u}) : ZFSet.{u} :=
  pairN (powN M P (checkN (tris M))) (checkN (ZFSet.prod (aleph1In M) ZFSet.omega))

/-- Names for sets of triples `(f, y, k)`. -/
def pool (P : ZFSet.{u}) : ZFSet.{u} := powN M P (cellN M P)

variable {M} {P τ : ZFSet.{u}}

/-- The set of triples is in the model. -/
theorem tris_mem : tris M ∈ M := prod_mem (prod_mem aleph1In_mem omega_mem) omega_mem

/-- The set of names for triples is in the model. -/
theorem cellN_mem (hP : P ∈ M) : cellN M P ∈ M :=
  pairN_mem (powN_mem hP (checkN_mem tris_mem)) (checkN_mem (prod_mem aleph1In_mem omega_mem))

/-- The set of names is in the model. -/
theorem pool_mem (hP : P ∈ M) : pool M P ∈ M := powN_mem hP (cellN_mem hP)

/-- The set of names is uniformly definable from the forcing. -/
theorem definable_pool : Definable2 M (fun P y ↦ y = pool M P) := by
  have hP : DefTerm M (fun ρ ↦ ρ 0) := .var 0
  have h := defTerm_powN hP (defTerm_pairN (defTerm_powN hP
    (.const (checkN_mem (M := M) tris_mem)))
      (.const (checkN_mem (M := M) (prod_mem aleph1In_mem omega_mem))))
  exact (h.graph.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl

/-- The elements of `cellN M P` are names. -/
theorem isName_cellN (hP : P ∈ M) (h0 : ∅ ∈ P) (hτ : τ ∈ cellN M P) : IsName P τ :=
  isName_pairN h0 (fun _ ↦ isName_powN hP (checkN_mem tris_mem) fun _ ↦ isName_checkN h0)
    (fun _ ↦ isName_checkN h0) hτ

/-- The elements of the pool are names. -/
theorem isName_pool (hP : P ∈ M) (h0 : ∅ ∈ P) (hτ : τ ∈ pool M P) : IsName P τ :=
  isName_powN hP (cellN_mem hP) (fun _ ↦ isName_cellN hP h0) hτ

end Pool

/-! ### The iterand -/

variable (M : CTM.{u})

/-- The parameter has the right first component. -/
def IsParam (x : ZFSet.{u}) : Prop := ∃ E L, x = param (aleph1In M.carrier) E L

variable {M} {x : ZFSet.{u}} (hx : x ∈ M.carrier) (hxp : IsParam M x)

/-- The formula for the order of the poset uniformising a ladder system. -/
def ladderFormula : OrderFormula M.carrier where
  form V _ ρ := (ladderPoset V (ρ 2)).Le (ρ 0) (ρ 1)
  par _ := x
  uniform := uniform_le
  par_mem _ := hx

/-- **The iterand.** The poset uniformising a ladder system of the ground model, in the extension by
the preceding forcing. -/
def ladderIterand : Iterand M :=
  (ladderFormula hx).iterand (one := ∅) (fun N _ ↦ ladderPoset N x)
    (fun _ _ _ _ _ _ _ _ _ _ _ ↦ Iff.rfl) pool_mem definable_pool isName_pool
    (fun hP _ ↦ (mem_powN hP (cellN_mem hP)).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩)
    (fun _ _ _ _ ↦ (val_empty _).symm) fun P ho σ hσ hσn ↦ by
      have h0P : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
      obtain ⟨τ, hτ, hv⟩ := exists_powN M P (PureDelta0.mem 0 1) (cellN_mem P.P_mem)
        (fun _ ↦ isName_cellN P.P_mem h0P) hσ hσn
      refine ⟨τ, hτ, fun {G} hG hm ↦ ZFSet.ext fun z ↦ (hv G hG z).trans
        ⟨fun ⟨_, _, _, h⟩ ↦ h, fun hz ↦ ?_⟩⟩
      obtain ⟨hV, hc⟩ := mem_conds.mp hm
      rcases hc with hc | ⟨-, ⟨E, L, hxe, hg⟩, -⟩
      · exact (ZFSet.notMem_empty _ (hc ▸ hz)).elim
      obtain ⟨E₀, L₀, hx₀⟩ := hxp
      have h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier :=
        (ZFSet.pair_inj.mp (hxe.symm.trans hx₀)).1
      have hcov : Covers G (cellN M.carrier P.P) (cells (M.extend P hG).carrier) := by
        refine Covers.pair (ho ▸ hG.one_mem) ((covers_checkN M ho hG (tris M.carrier)).pow M hG
          (checkN_mem tris_mem) (fun _ ↦ isName_checkN h0P)
            (Y := powersetIn (M.extend P hG).carrier (tris M.carrier)) fun y hy ↦ ?_)
          (covers_checkN M ho hG _) fun z hz ↦ ?_
        · exact (mem_powersetIn (M := (M.extend P hG).carrier)
            (subset_genericExtension P hG.one_mem tris_mem)).mp hy
        · rwa [cells, h1] at hz
      obtain ⟨ρ, hρ, he⟩ := hcov z (hg.subset_cells hV hz)
      exact ⟨ρ, hρ, he, hz⟩

variable {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ)

/-- The countable support iteration of the poset, of any length in the model. -/
def iterSpec : CSIterSpec M κ := (ladderIterand hx hxp).spec hκ ho

end TopologyByExample.Forcing.LadderPoset
