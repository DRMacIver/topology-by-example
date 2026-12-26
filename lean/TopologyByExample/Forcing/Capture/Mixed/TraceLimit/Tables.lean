/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.TraceLimit.Lists

/-!
# Tables of models at varying cuts

Use a single table of the horizontal orders. Applying the same
formula at each cut gives names for the base model, for the outer
model, and for the remaining list of outer models.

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

/-- Recognition of a name for a family of models. -/
def GroupName (V : Set ZFSet.{u}) (B o T Y : ZFSet.{u}) :=
  ∀ z ∈ V, z ∈ Y ↔ ∃ N ∈ T, ∃ y ∈ V, ModelName B o N y ∧ z = ZFSet.pair y o

/-- The internal description of the name gives exactly the set of
canonical names with the indicated condition. -/
theorem groupName_iff (P : ForcingPoset V) (ht : T ∈ V) (hy : Y ∈ V) :
    GroupName V P.P P.one T Y ↔ Y = familyName P T := by
  constructor
  · intro h
    ext z
    rw [mem_familyName]
    constructor
    · intro hz
      obtain ⟨N, hn, y, -, he, hv⟩ := (h z (trans hy hz)).mp hz
      exact ⟨_, hn, hv.trans (congrArg (ZFSet.pair · P.one) (modelName_iff.mp he))⟩
    rintro ⟨N, hn, rfl⟩
    have hm := genericSubmodelName_mem P (trans ht hn)
    exact (h _ (pair_mem hm P.one_mem)).mpr ⟨_, hn, _, hm, modelName_iff.mpr rfl, rfl⟩
  rintro rfl z _
  rw [mem_familyName]
  refine ⟨?_, ?_⟩
  · rintro ⟨N, hn, rfl⟩
    exact ⟨_, hn, _, genericSubmodelName_mem P (trans ht hn), modelName_iff.mpr rfl, rfl⟩
  rintro ⟨N, hn, y, -, he, rfl⟩
  exact ⟨_, hn, congrArg (ZFSet.pair · P.one) (modelName_iff.mp he)⟩

/-- All the lifts of a definable sequence of models at its own cuts. -/
theorem listed_views {hσ : σ ∈ Λ.δ} (hg : IsGeneric (Λ.hor hσ) G)
    (hi : I ∈ M.carrier) (hi' : I ⊆ Λ.δ) (hs : I ⊆ σ)
    {F : ZFSet.{u} → ZFSet.{u}} (hf : Definable2 M.carrier fun j y ↦ y = F j)
    (hm : ∀ j ∈ I, F j ∈ M.carrier) :
    Listed (Λ.world hg).carrier I fun j hj ↦
      genericSubmodel (Λ.hor (hi' hj)) (F j) (part (Λ.hor (hi' hj)) G) := by
  let R j y := ∃ K ∈ M.carrier, K = F j ∧
    Read M.carrier (apply Λ.E j) fun B _ o ↦ ModelName B o K y
  have hn : Definable2 M.carrier IsName := CaptureCanonical.definable TreePoset.Uniform.isName
  have hd : Definable2 M.carrier R := by
    have he := Λ.horizontal
    unfold R Read triple ModelName
    zfdef [hf, hn, apply_def (V := M.carrier), apply_internal]
  refine evaluated hg hi hi' hs
    (F := fun j hj ↦ genericSubmodelName (Λ.hor (hi' hj)) (F j))
    (listed hi hd (fun j hj ↦ genericSubmodelName_mem _ (hm j hj)) ?_)
    (fun _ _ ↦ isName_genericSubmodelName _ _)
  intro j hj y _
  unfold R
  rw [Λ.read (hi' hj)]
  simp only [read_record, modelName_iff]
  exact ⟨fun ⟨_, _, he, hv⟩ ↦ he ▸ hv, fun hv ↦ ⟨_, hm j hj, rfl, hv⟩⟩

/-- The name for the full remaining segment is available at every cut. -/
theorem listed_families {hσ : σ ∈ Λ.δ} (hg : IsGeneric (Λ.hor hσ) G)
    (hi : I ∈ M.carrier) (hi' : I ⊆ Λ.δ) (hs : I ⊆ σ)
    {F : ZFSet.{u} → ZFSet.{u}} (hf : Definable2 M.carrier fun j y ↦ y = F j)
    (hm : ∀ j ∈ I, F j ∈ M.carrier) (hc : ∀ j ∈ I, IsCountableIn M.carrier (F j)) :
    Listed (Λ.world hg).carrier I fun j hj ↦
      family (Λ.hor (hi' hj)) (part (Λ.hor (hi' hj)) G) (F j) := by
  let R j y := ∃ T ∈ M.carrier, T = F j ∧
    Read M.carrier (apply Λ.E j) fun B _ o ↦ GroupName M.carrier B o T y
  have hn : Definable2 M.carrier IsName := CaptureCanonical.definable TreePoset.Uniform.isName
  have hd : Definable2 M.carrier R := by
    have he := Λ.horizontal
    unfold R Read triple GroupName ModelName
    zfdef [hf, hn, apply_def (V := M.carrier), apply_internal]
  have ht : Listed M.carrier I fun j hj ↦ familyName (Λ.hor (hi' hj)) (F j) := by
    refine listed hi hd (fun j hj ↦ familyName_mem _ (hm j hj) (hc j hj)) ?_
    intro j hj y hy
    unfold R
    rw [Λ.read (hi' hj)]
    simp only [read_record]
    constructor
    · rintro ⟨T, hT, rfl, hv⟩
      exact (groupName_iff _ hT hy).mp hv
    exact fun hv ↦ ⟨_, hm j hj, rfl, (groupName_iff _ (hm j hj) hy).mpr hv⟩
  obtain ⟨f, hf', he⟩ := evaluated hg hi hi' hs ht (fun _ _ ↦ familyName_name _)
  refine ⟨_, hf', fun j hj ↦ (he j hj).trans ?_⟩
  exact familyName_val ((Λ.cut (hi' hj) hσ ((Λ.ord.mem hσ).subset_of_mem (hs hj))).generic hg) _

/-- Segments are definable from their endpoints. -/
theorem def_segment (hn : n ∈ V) (hi : i ∈ V) :
    Definable2 V fun j y ↦ y = seg n j i := by
  have hd : Definable2 V fun j y ↦ ∀ N ∈ V, N ∈ y ↔
      ∃ k ∈ i, j ⊆ k ∧ ZFSet.pair k N ∈ n := by zfdef
  refine hd.of_iff fun ρ hρ ↦ ⟨fun h ↦ ZFSet.ext fun N ↦ ?_, fun h N _ ↦ ?_⟩
  · rw [mem_seg]
    refine ⟨fun hN ↦ (h _ (trans (hρ 1) hN)).mp hN, fun hv ↦ ?_⟩
    obtain ⟨k, hk, hs, he⟩ := hv
    exact (h _ (trans (ran_mem hn) (mem_ran.mpr ⟨_, he⟩))).mpr ⟨k, hk, hs, he⟩
  rw [show ρ 1 = seg n (ρ 0) i from h]
  exact mem_seg

end TopologyByExample.Forcing.CaptureNoNew
