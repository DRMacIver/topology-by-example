/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Block
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Generic
public import TopologyByExample.Forcing.Cardinals.Regular
import all TopologyByExample.OpenProblems.Resolved.CondensedTopology.ProductFinal
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Capturing all sequences along a vertical iteration

A ccc finite support iteration of regular uncountable length adds no
reals at its final limit. This applies to the joint test of a sequence
and its limit. When the blocks are cofinal, an internal array of lists
therefore suffices. The indexing cardinal for the lists may be singular.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel

open Forcing Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ L W : ZFSet.{u}}

/-- Combine L many arrays with κ entries into one array. Only entries
which really are lists need to be copied. -/
theorem pack (hκ : κ ∈ V) (hL : L ∈ V) (hc : IsCardinalIn V κ)
    (hω : ZFSet.omega ∈ L) (hs : L ⊆ κ) (hw : W ∈ V) :
    ∃ U ∈ V, ∀ β ∈ L, ∀ i ∈ κ, apply (apply W β) i ⊆ ZFSet.prod ZFSet.omega rndBinSeqs →
      ∃ j ∈ κ, apply U j = apply (apply W β) i := by
  have hωκ := hc.1.isTransitive _ (hs hω)
  have hinj := hasInjectionIn_prod_of_bounds hκ hc hωκ hL hκ
    (hasInjectionIn_of_subset hL hs) (hasInjectionIn_refl hκ)
  obtain ⟨π, hπ, hπf, hπs⟩ := hasSurjectionIn_of_hasInjectionIn (prod_mem hL hκ) hκ
    (ZFSet.pair_mem_prod.2 ⟨hω, hs hω⟩) hinj
  let D := ZFSet.prod ZFSet.omega rndBinSeqs.{u}
  have hd : D ∈ V := prod_mem omega_mem rndBinSeqs_mem
  let R (j b : ZFSet.{u}) := ∀ β ∈ L, ∀ i ∈ κ, apply π j = ZFSet.pair β i →
    ∀ z ∈ D, z ∈ b ↔ z ∈ apply (apply W β) i
  have hr : Definable2 V R := by unfold R; zfdef
  obtain ⟨U, hU, hUf, hu⟩ := exists_selector_of_definable hκ (powersetIn_mem hd) hr (by
    intro j hj
    obtain ⟨β, hβ, i, hi, he⟩ := ZFSet.mem_prod.1 (apply_mem_codomain hπf hj)
    have hA := apply_mem (apply_mem hw (trans hL hβ)) (trans hκ hi)
    refine ⟨_, (mem_powersetIn hd).2 ⟨inter_mem hd hA, fun _ h ↦ (ZFSet.mem_inter.1 h).1⟩, ?_⟩
    intro β' _ i' _ he' z hz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 (he.symm.trans he')
    exact ZFSet.mem_inter.trans (and_iff_right hz))
  refine ⟨U, hU, fun β hβ i hi hsub ↦ ?_⟩
  obtain ⟨j, hj, hji⟩ := hπs _ (ZFSet.pair_mem_prod.2 ⟨hβ, hi⟩)
  have hle := ((mem_powersetIn hd).1 (apply_mem_codomain hUf hj)).2
  have h := hu j hj β hβ i hi (apply_eq_of_mem (isFunction_of_isFunc hπf) hji)
  exact ⟨j, hj, ZFSet.ext fun z ↦ ⟨fun hz ↦ (h z (hle hz)).1 hz,
    fun hz ↦ (h z (hsub hz)).2 hz⟩⟩

/-- A record of a finite support iteration with an uncountable regular
length and the countable chain condition. -/
structure Vertical (M : CTM.{u}) where
  /-- The ground frame of conditions. -/
  frame : FSFrame M.carrier
  /-- Names for the stage orders. -/
  book : ZFSet.{u}
  /-- The book is in the model. -/
  mem : book ∈ M.carrier
  /-- All iterands have names in the frame. -/
  func : ZFSet.IsFunc frame.L frame.names book
  /-- Regular uncountable length, independent of the indexing cardinal. -/
  regular : IsRegularUncountableIn M.carrier frame.L
  /-- Chain condition of the iteration. -/
  ccc : HasCCC M.carrier (frame.poset book mem func frame.L (ZFSet.mem_insert _ _))

namespace Vertical

variable {M : CTM.{u}} (J : Vertical M)

/-- The forcing at the final limit. -/
abbrev final := J.frame.poset J.book J.mem J.func J.frame.L (ZFSet.mem_insert _ _)

/-- The forcing at a proper cut. -/
abbrev cut {β : ZFSet.{u}} (hβ : β ∈ J.frame.L) :=
  J.frame.poset J.book J.mem J.func β (ZFSet.mem_insert_of_mem _ hβ)

variable {G : Set ZFSet.{u}} {A B X Y β γ : ZFSet.{u}}

/-- A chain of sets of real names need not be guessed. Each actual
subset of a ground countable set occurs at a proper cut. -/
theorem capture_one (hG : IsGeneric J.final G)
    (hX : X ∈ M.carrier) (hc : IsCountableIn M.carrier X)
    (hA : A ∈ (M.extend _ hG).carrier) (hs : A ⊆ X) :
    ∃ β, ∃ hβ : β ∈ J.frame.L, ∃ hK : IsGeneric (J.cut hβ) (J.frame.res G β),
      A ∈ (M.extend _ hK).carrier := by
  have hL := J.frame.L_mem
  have hlim := isLimitOrdinal_of_isCardinalIn hL J.regular.1.1 J.regular.1.2.1
  have hlong := ProductModel.longCut_of_regular hL J.regular
  exact J.frame.no_new_limit (ZFSet.mem_insert _ _) J.ccc hlim.2.1 hlim.2.2 omega_mem
    subset_rfl (fun _ hm hc hs ↦ hlong.bound hL hm hc hs) hG hX hc hA hs

theorem mono {hβ : β ∈ J.frame.L} {hγ : γ ∈ J.frame.L} (hs : β ⊆ γ)
    (hK : IsGeneric (J.cut hβ) (J.frame.res G β))
    (hH : IsGeneric (J.cut hγ) (J.frame.res G γ)) :
    (M.extend _ hK).carrier ⊆ (M.extend _ hH).carrier := by
  have hβ' := ZFSet.mem_insert_of_mem J.frame.L hβ
  have hγ' := ZFSet.mem_insert_of_mem J.frame.L hγ
  refine J.frame.extend_subset J.mem J.func hγ' hβ' hs hK hH ?_
  ext p
  exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, J.frame.conds_mono
    (J.frame.stage_mem hβ') (J.frame.stage_mem hγ') hs h.2⟩, h.2⟩⟩

/-- The sequence and its limit are captured simultaneously. -/
theorem capture_pair (hG : IsGeneric J.final G) {f x : ZFSet.{u}}
    (hf : f ∈ (M.extend _ hG).carrier)
    (hi : IsInjection ZFSet.omega (cantorRealsIn (M.extend _ hG).carrier) f)
    (hx : x ∈ cantorRealsIn (M.extend _ hG).carrier) :
    ∃ β, ∃ hβ : β ∈ J.frame.L, ∃ hK : IsGeneric (J.cut hβ) (J.frame.res G β),
      f ∈ (M.extend _ hK).carrier ∧ x ∈ (M.extend _ hK).carrier := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h2 := trans hw (zfNat_mem_omega 2)
  have h2c := isCountableIn_of_mem_aleph1In (M := M.carrier)
    (isOrdinal_aleph1In.mem_trans (zfNat_mem_omega 2) omega_mem_aleph1In)
  have hX := prod_mem hw h2
  have hXc := isCountableIn_prod hw h2 isCountableIn_omega h2c
  obtain ⟨hxm, hxf⟩ := mem_cantorRealsIn.1 hx
  obtain ⟨β, hβ, hK, hb⟩ := J.capture_one hG (prod_mem hw hX)
    (isCountableIn_prod hw hX isCountableIn_omega hXc) (ProductModel.code_mem hf) ZFSet.sep_subset
  obtain ⟨γ, hγ, hH, hg⟩ := J.capture_one hG hX hXc hxm hxf.1
  have hf' := ProductModel.mem_of_code hi.1 hb
  rcases (J.frame.L_ord.mem hβ).mem_trichotomous (J.frame.L_ord.mem hγ) with h | rfl | h
  · exact ⟨γ, hγ, hH, J.mono ((J.frame.L_ord.mem hγ).subset_of_mem h) hK hH hf', hg⟩
  · exact ⟨β, hβ, hK, hf', hg⟩
  exact ⟨β, hβ, hK, hf', J.mono ((J.frame.L_ord.mem hβ).subset_of_mem h) hH hK hg⟩

/-- Above each proper cut the history W contains an array from a full block. -/
def History (G : Set ZFSet.{u}) (κ W : ZFSet.{u}) : Prop :=
  ∀ β, ∀ hβ : β ∈ J.frame.L, ∀ hK : IsGeneric (J.cut hβ) (J.frame.res G β),
    ∃ N : CTM.{u}, (M.extend _ hK).carrier ⊆ N.carrier ∧
    ∃ γ ∈ J.frame.L, Nonempty (Block N.carrier κ (apply W γ))

/-- The upper bound follows from cofinal blocks. -/
theorem captured (hG : IsGeneric J.final G) (hκ : κ ∈ M.carrier) (hc : IsCardinalIn M.carrier κ)
    (hs : J.frame.L ⊆ κ) (hw : W ∈ (M.extend _ hG).carrier) (hh : J.History G κ W) :
    ∃ U ∈ (M.extend _ hG).carrier, Captured (M.extend _ hG).carrier κ U := by
  have hV : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  obtain ⟨U, hU, hu⟩ := pack (hV hκ) (hV J.frame.L_mem)
    (ccc_preserves_cardinals M J.final J.ccc hG hκ hc) J.regular.2 hs hw
  refine ⟨U, hU, fun f hf hi x hx ↦ ?_⟩
  obtain ⟨β, hβ, hK, hf', hx'⟩ := J.capture_pair hG hf hi hx
  obtain ⟨N, hn, γ, hγ, ⟨D⟩⟩ := hh β hβ hK
  refine ⟨N, hn hf', hn hx', ⟨⟨D.X, D.mem, D.promises, D.color, D.omission, D.few, D.good,
    fun a ↦ ?_⟩⟩⟩
  obtain ⟨i, him, H, hH, he⟩ := D.row a
  obtain ⟨j, hj, he'⟩ := hu γ hγ i him (by rw [he]; exact ZFSet.sep_subset)
  exact ⟨j, hj, H, hH, he'.trans he⟩

/-- Sufficient data at the level of the actual finite support iteration. -/
def construction {f : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hf : f ∈ M.carrier)
    (hc : CountableCofinalityIn M.carrier κ f) (hs : J.frame.L ⊆ κ)
    (hb : Scheduled J.final κ)
    (hh : ∀ G, ∀ hG : IsGeneric J.final G, ∃ W ∈ (M.extend _ hG).carrier, J.History G κ W) :
    Construction.{u} :=
  ⟨M, J.final, J.ccc, κ, f, hκ, hf, hc, hb, fun G hG ↦ by
    obtain ⟨W, hw, hh⟩ := hh G hG
    exact J.captured hG hκ hc.1 hs hw hh⟩

assert_standard_axioms construction

end Vertical

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel
