/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.TraceStep.Successor
public import TopologyByExample.Forcing.Capture.Mixed.TracePlay.Solution
import all TopologyByExample.Forcing.NoNewReals.NameChain

/-!
# Simultaneous evaluation of lifted models

In the horizontal universe where the thread is built, the models at
all earlier cuts and their remaining tower segments are available in
tables. The tables of names can be chosen in the original universe.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureNoNew

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open NoNewReals (Tower)
open NoNewReals.Tower (seg mem_seg)

variable {Λ : Layout M}

open CaptureStages CaptureIteration

variable {O : ZFSet.{u}}

/-- A definable choice of the desired value at each index gives a table. -/
theorem listed {F : ∀ j ∈ I, ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hi : I ∈ V) (hd : Definable2 V R)
    (hm : ∀ j, ∀ hj : j ∈ I, F j hj ∈ V)
    (he : ∀ j, ∀ hj : j ∈ I, ∀ y ∈ V, R j y ↔ y = F j hj) : Listed V I F := by
  obtain ⟨Y, hy, hh⟩ := collection_of_definable hd hi
    fun j hj ↦ ⟨_, hm j hj, (he _ hj _ (hm j hj)).mpr rfl⟩
  obtain ⟨f, hf, hv, h⟩ := exists_selector_of_definable hi hy hd hh
  exact ⟨_, hf, fun j hj ↦
    (he _ hj _ (trans hy (apply_mem_codomain hv hj))).mp (h j hj)⟩

/-- All the earlier names can be evaluated from a single internal table. -/
theorem evaluated {hσ : σ ∈ Λ.δ} (hg : IsGeneric (Λ.hor hσ) G)
    (hi : I ∈ M.carrier) (hi' : I ⊆ Λ.δ) (hs : I ⊆ σ) {F : ∀ j ∈ I, ZFSet.{u}}
    (hf : Listed M.carrier I F)
    (hn : ∀ j, ∀ hj : j ∈ I, IsName (Λ.hor (hi' hj)).P (F j hj)) :
    Listed (Λ.world hg).carrier I fun j hj ↦ val (part (Λ.hor (hi' hj)) G) (F j hj) := by
  obtain ⟨f, hf, hh⟩ := hf
  have h (j) (hj : j ∈ I) := CaptureStages.lift (G := G)
    (Λ.cut (hi' hj) hσ ((Λ.ord.mem hσ).subset_of_mem (hs hj))) (hn j hj)
  have ht := pack_name (Λ.top hσ) hi hf fun j hj ↦ by rw [hh _ hj]; exact (h j hj).1
  refine ⟨_, ht.value hg, fun j hj ↦ ?_⟩
  rw [values_apply (Λ.empty hg) hj, hh _ hj]
  exact (h j hj).2.symm

/-- The test for a canonical submodel name with variable order. -/
def ModelName (B o K Y : ZFSet.{u}) :=
  (∀ z ∈ Y, ∃ t ∈ K, IsName B t ∧ z = ZFSet.pair t o) ∧
    ∀ t ∈ K, IsName B t → ZFSet.pair t o ∈ Y

/-- Characterization of the canonical name. -/
theorem modelName_iff : ModelName P.P P.one K Y ↔ Y = genericSubmodelName P K := by
  constructor
  · rintro ⟨h, h'⟩
    ext z
    constructor
    · intro hz
      obtain ⟨t, ht, hn, rfl⟩ := h z hz
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_singleton.mpr rfl⟩,
        t, ht, hn, rfl⟩
    intro hz
    obtain ⟨-, t, ht, hn, rfl⟩ := ZFSet.mem_sep.mp hz
    exact h' t ht hn
  rintro rfl
  exact ⟨fun _ h ↦ (ZFSet.mem_sep.mp h).2, fun t ht hn ↦ ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_singleton.mpr rfl⟩, t, ht, hn, rfl⟩⟩

/-- The canonical name for a whole segment. -/
def familyName (P : ForcingPoset V) (T : ZFSet.{u}) :=
  ZFSet.range fun N : T ↦ ZFSet.pair (genericSubmodelName P N.val) P.one

/-- Entries in the canonical name for a segment. -/
theorem mem_familyName (P : ForcingPoset V) (T z : ZFSet.{u}) :
    z ∈ familyName P T ↔ ∃ N ∈ T, z = ZFSet.pair (genericSubmodelName P N) P.one := by
  rw [familyName, ZFSet.mem_range]
  exact ⟨fun ⟨j, h⟩ ↦ ⟨_, j.property, h.symm⟩, fun ⟨_, hj, h⟩ ↦ ⟨⟨_, hj⟩, h.symm⟩⟩

/-- The name is internal for a countable family. -/
theorem familyName_mem (P : ForcingPoset V) (ht : T ∈ V) (hc : IsCountableIn V T) :
    familyName P T ∈ V := by
  obtain ⟨θ, K, hk, he⟩ := TreePoset.exists_model_list [P.P, P.one, T] (by
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨P.P_mem, P.one_mem, ht⟩)
  obtain ⟨Y, hy, h⟩ := NoNewReals.exists_canonSet P hk (he _ (by simp)) (he _ (by simp))
    (he T (by simp)) hc
  have he' : Y = familyName P T := ZFSet.ext fun z ↦ (h z).trans (mem_familyName P T z).symm
  exact he' ▸ hk.trans hy

/-- The name evaluates to the intended collection of lifted models. -/
theorem familyName_val {P : ForcingPoset M.carrier} (hg : IsGeneric P G)
    (T : ZFSet.{u}) : val G (familyName P T) = family P G T :=
  ZFSet.ext fun x ↦ (NoNewReals.val_canonSet hg (mem_familyName P T) x).trans
    (lifts_family P G T x).symm

/-- This is a name for the indicated forcing. -/
theorem familyName_name {P : ForcingPoset M.carrier} (T : ZFSet.{u}) :
    IsName P.P (familyName P T) := NoNewReals.isName_canonSet (mem_familyName P T)

end TopologyByExample.Forcing.CaptureNoNew
