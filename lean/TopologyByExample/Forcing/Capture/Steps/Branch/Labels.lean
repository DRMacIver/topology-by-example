/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Effective
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Request
public import TopologyByExample.Forcing.RandomGuess.PowerName

/-!
# Names for subsets of the set of nodes

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureGuides

open CaptureIteration CapturePatterns CaptureVertices
open TreePoset (ctbl ctbl_mem mem_ctbl)
open RandomGuess (checks checks_mem mem_checks)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
variable {Ω π α β γ η ξ k l a b n B C D E F X Y U R S T p q r x y z f m t L J c i j A : ZFSet.{u}}

/-- The canonical names of the elements of a set admit an injection back
into the set. -/
theorem checks_small (hx : X ∈ V) : HasInjectionIn V (checks ∅ X) X := by
  have hd : Definable2 V (fun c x ↦ c = check ∅ x) :=
    ((definable2_check (M := V) (empty_mem V)).reindex (fun | 0 => 1 | _ => 0)).of_iff
      fun _ _ ↦ Iff.rfl
  obtain ⟨f, hf, hff, hh⟩ := exists_selector_of_definable (checks_mem (empty_mem V) hx)
    hx hd (fun _ h ↦ mem_checks.mp h)
  refine ⟨_, hf, hff, ?_⟩
  intro c hc d hd x _ he he'
  have h := hh c hc
  have h' := hh d hd
  rw [apply_eq_of_mem (isFunction_of_isFunc hff) he] at h
  rw [apply_eq_of_mem (isFunction_of_isFunc hff) he'] at h'
  exact h.trans h'.symm

/-- The labels of the small names for a tree stage. -/
def labels (V : Set ZFSet.{u}) [TransitiveModel V] (A : ZFSet.{u}) :=
  ctbl V (ZFSet.prod (checks ∅ (nodes (aleph1In V))) A)

/-- The set of small names is internal. -/
theorem labels_mem (hA : A ∈ V) : labels V A ∈ V :=
  ctbl_mem (prod_mem (checks_mem (empty_mem V) (nodes_mem aleph1In_mem)) hA)

/-- There are at most ω₁ many labels. -/
theorem labels_small (hA : A ∈ V) (hCH : CHIn V) (hs : HasInjectionIn V A (aleph1In V)) :
    HasInjectionIn V (labels V A) (aleph1In V) := by
  have hn := nodes_mem (aleph1In_mem (M := V))
  have hc := checks_mem (empty_mem V) hn
  have hi := hasInjectionIn_trans hc hn aleph1In_mem (checks_small hn)
    (exists_numbering (V := V) rfl)
  exact size_countable_subsets 0 hCH (prod_mem hc hA) (size_product 1 hc hA hi hs)

/-- All small names are ordinary forcing names. -/
theorem name_of_subset (ho : P.one = ∅) (ha : a ∈ M.carrier)
    (hs : a ⊆ ZFSet.prod (checks ∅ X) P.P) : Name P a := by
  refine ⟨ha, isName_iff.mpr ?_⟩
  intro z hz
  obtain ⟨e, he, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
  obtain ⟨x, _, rfl⟩ := mem_checks.mp he
  exact ⟨_, p, rfl, hp, isName_check (ho ▸ P.one_mem_P) _⟩

/-- A label can be interpreted in any prefix extension. -/
theorem label_name (ho : P.one = ∅) (hc : c ∈ labels M.carrier P.P) : Name P c := by
  have h := prod_mem (checks_mem (empty_mem M.carrier) (nodes_mem aleph1In_mem)) P.P_mem
  obtain ⟨hc, hs, -⟩ := (mem_ctbl h).mp hc
  exact name_of_subset ho hc hs

/-- The larger pool contains all ordinary names for subsets of nodes
with canonical names in their first projection. -/
def pool (V : Set ZFSet.{u}) [TransitiveModel V] (A : ZFSet.{u}) :=
  powersetIn V (ZFSet.prod (checks ∅ (nodes (aleph1In V))) A)

/-- The pool belongs to the model. -/
theorem pool_mem (hA : A ∈ V) : pool V A ∈ V :=
  powersetIn_mem (prod_mem (checks_mem (empty_mem V) (nodes_mem aleph1In_mem)) hA)

/-- Every member of the pool is a forcing name. -/
theorem pool_name (ho : P.one = ∅) (hc : c ∈ pool M.carrier P.P) : Name P c := by
  have h := prod_mem (checks_mem (empty_mem M.carrier) (nodes_mem aleph1In_mem)) P.P_mem
  obtain ⟨hc, hs⟩ := (mem_powersetIn h).mp hc
  exact name_of_subset ho hc hs


end TopologyByExample.Forcing.CaptureBranch
