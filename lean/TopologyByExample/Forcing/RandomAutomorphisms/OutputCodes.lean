/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.GroundLabels
public import TopologyByExample.Forcing.RandomAutomorphisms.GroundMap
public import TopologyByExample.Forcing.TrivialAutomorphisms.RealNames

/-!
# Coding the action on clopen names along a finite support iteration

Index the input reals by the ground enumeration of names. Each output consists of a
sequence of ordinals and a real. The ground labels for the possible ordinals reduce the
first sequence to a real too. Thus two ground functions on the indices code the outputs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.FSFrame Forcing.Book IndependentSplitting TrivialAutomorphisms

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
  {κ E F a D s f g i : ZFSet.{u}}

theorem defTerm_realAt {j : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hE : E ∈ V) (hs : s ∈ V)
    (hj : DefTerm V j) : DefTerm V fun ρ ↦ realAt E s (j ρ) :=
  .sep (.const omega_mem) (.bex' (((DefTerm.const hE).apply hj.shift).apply
    ((DefTerm.var 0).pair (.const (empty_mem V)))) (.mem' (.var 0) (.const hs)))

/-- Read the output at index `i` from the labels `D` and two functions numbering reals. -/
def outputAt (κ E s D f g i : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (fromLabels κ D i (realAt E s (apply f i))) (realAt E s (apply g i))

theorem defTerm_outputAt {j : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hκ : κ ∈ V)
    (hE : E ∈ V) (hs : s ∈ V) (hD : D ∈ V) (hf : f ∈ V) (hg : g ∈ V)
    (hj : DefTerm V j) : DefTerm V fun ρ ↦ outputAt κ E s D f g (j ρ) :=
  (defTerm_fromLabels hκ (.const hD) hj
    (defTerm_realAt hE hs ((DefTerm.const hf).apply hj))).pair
    (defTerm_realAt hE hs ((DefTerm.const hg).apply hj))

variable (hG : IsGeneric (B.poset B.index_top) G)

private theorem exists_code_of_term (hE : RealNames M.carrier E)
    {t : ZFSet.{u} → ZFSet.{u}} (ht : DefTerm (St hG B.index_top) fun ρ ↦ t (ρ 0))
    (hts : ∀ i ∈ aleph2In M.carrier, t i ⊆ ZFSet.omega) :
    ∃ f ∈ M.carrier, ZFSet.IsFunc (aleph2In M.carrier) (aleph2In M.carrier) f ∧
      ∀ i ∈ aleph2In M.carrier, realAt E (gs (G := G) B.index_top) (apply f i) = t i := by
  have hI := ground_subset hG B.index_top aleph2In_mem
  obtain ⟨u, hu, huf, hv⟩ := exists_selector_of_definable hI (powersetIn_mem omega_mem)
    (P := fun i r ↦ r = t i) (.eq' (.var 1) ht) fun i hi ↦
      ⟨t i, (mem_powersetIn omega_mem).mpr ⟨ht.mem (fun _ ↦ i) fun _ ↦ trans hI hi, hts i hi⟩, rfl⟩
  obtain ⟨f, hf, hff, hfv⟩ := hE.exists_code hG hu huf
  exact ⟨f, hf, hff, fun i hi ↦ (hfv i hi).trans (hv i hi)⟩

/-- The labels and indices for the outputs belong to the ground model. -/
structure OutputCodes (B : Book M) (G : Set ZFSet.{u}) (κ E F D f g : ZFSet.{u}) : Prop where
  memD : D ∈ M.carrier
  memF : f ∈ M.carrier
  memG : g ∈ M.carrier
  funcF : ZFSet.IsFunc (aleph2In M.carrier) (aleph2In M.carrier) f
  funcG : ZFSet.IsFunc (aleph2In M.carrier) (aleph2In M.carrier) g
  value : ∀ i ∈ aleph2In M.carrier, outputAt κ E (gs (G := G) B.index_top) D f g i =
    apply F (realAt E (gs (G := G) B.index_top) i)

/-- Every ground map of the last model admits ground labels and two functions on
the enumeration of names. -/
theorem exists_outputCodes [Book.Ccc B] (hκ : κ ∈ M.carrier) (hE : RealNames M.carrier E)
    (h : GroundMap (St hG B.index_top) κ a F) :
    ∃ D f g, OutputCodes B G κ E F D f g := by
  let s := gs (G := G) B.index_top
  let V := St hG B.index_top
  have hs : s ∈ V := gs_mem hG B.index_top
  have hN := ground_subset hG B.index_top
  let z (i : ZFSet.{u}) := apply F (realAt E s i)
  let e (i : ZFSet.{u}) := pairFst (z i)
  let r (i : ZFSet.{u}) := pairSnd (z i)
  have hz : DefTerm V fun ρ ↦ z (ρ 0) := (DefTerm.const h.mem).apply
    (defTerm_realAt (hN hE.mem) hs (.var 0))
  have hout (i) (hi : i ∈ aleph2In M.carrier) :
      IsInjection ZFSet.omega κ (e i) ∧ r i ⊆ ZFSet.omega ∧ ZFSet.pair (e i) (r i) = z i := by
    have hv : z i ∈ outputs V κ := apply_mem_codomain h.func
      ((mem_powersetIn omega_mem).mpr ⟨hE.realAt_mem hN hs hi, realAt_subset⟩)
    obtain ⟨e', -, hi', r', hr', he⟩ := (mem_outputs (hN hκ)).mp hv
    simp only [e, r, he, pairFst_pair, pairSnd_pair]
    exact ⟨hi', ((mem_powersetIn omega_mem).mp hr').2, trivial⟩
  obtain ⟨D, hD, hd⟩ := exists_labels (res_gen hG B.index_top) (B.hasCCC B.index_top)
    aleph2In_mem hκ (f := e) (defTerm_fst hz) fun i hi ↦ (hout i hi).1.1
  obtain ⟨f, hf, hff, hfv⟩ := exists_code_of_term hG hE (t := fun i ↦ labelCode D i (e i))
    (defTerm_labelCode (.const (hN hD)) (.var 0) (defTerm_fst hz)) fun _ _ ↦
      Forcing.FilterMiller.st_subset _
  obtain ⟨g, hg, hgf, hgv⟩ := exists_code_of_term hG hE (t := r) (defTerm_snd hz)
    fun i hi ↦ (hout i hi).2.1
  refine ⟨D, f, g, hD, hf, hg, hff, hgf, fun i hi ↦ ?_⟩
  rw [outputAt, hfv i hi, hgv i hi, (hd i hi).recover (hout i hi).1.1]
  exact (hout i hi).2.2

end TopologyByExample.RandomAutomorphisms
