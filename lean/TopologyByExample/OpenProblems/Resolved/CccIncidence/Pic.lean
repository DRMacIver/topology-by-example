/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.ProperIteration.Frame
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep

/-!
# Isomorphisms fixing common labels

For simultaneous forcing with promises as in Eisworth, Nyikos and Shelah,
*Gently killing S-spaces*, one needs agreement on the common coordinate
labels. The labels may come from any fixed ground set. At all other
elements an isomorphism can act freely, subject to preserving the forcing.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B K L h : ZFSet.{u}}
  {Q : ForcingPoset V}

/-- Every label belonging to both submodels is fixed. -/
def FixesLabels (A K L h : ZFSet.{u}) : Prop :=
  ∀ x ∈ A, x ∈ K → x ∈ L → apply h x = x

/-- The isomorphism condition restricted to pairs fixing common labels in A. -/
def IsPicOn (A : ZFSet.{u}) (Q : ForcingPoset V) : Prop :=
  ∀ θ K L h, IsoPair V θ K L h → FixesLabels A K L h →
    powersetIn V Q.P ∈ heredCardLtIn V θ →
    Q.P ∈ K → Q.le ∈ K → apply h Q.P = Q.P → apply h Q.le = Q.le →
    ∀ p ∈ Q.P, p ∈ K → ∃ q, Q.Le q p ∧ IsNGenericIn V Q K q ∧ Moves Q K h q

/-- The original unrestricted hypothesis works for any set of labels. -/
theorem IsPicIn.on (hs : IsPicIn V Q) (A : ZFSet.{u}) : IsPicOn A Q :=
  fun θ K L h hi _ ↦ hs θ K L h hi

/-- Enlarging the permitted set of labels weakens the requirement on the poset. -/
theorem IsPicOn.mono (hs : IsPicOn A Q) (hab : A ⊆ B) : IsPicOn B Q :=
  fun θ K L h hi hf ↦ hs θ K L h hi fun x hx ↦ hf x (hab hx)

/-- The identity fixes every label. -/
theorem IsPicOn.proper (hs : IsPicOn A Q) : IsProperIn V Q := by
  intro θ ht hr h1 hp K hK hP hL p hpP hpK
  obtain ⟨i, hi, ha⟩ := IsoPair.refl ht hr h1 hK
  obtain ⟨q, hq, hg, -⟩ := hs θ K K i hi (fun x _ hx _ ↦ ha x hx)
    hp hP hL (ha _ hP) (ha _ hL) p hpP hpK
  exact ⟨q, hq.mem_left, hq, hg⟩

/-- A single condition lies below witnesses to density on the left and
below their images on the right. -/
def PairedMaster (Q : ForcingPoset V) (K h q : ZFSet.{u}) : Prop :=
  ∀ D ∈ K, D ⊆ Q.P → Q.IsDense D →
    ∃ p ∈ D, p ∈ K ∧ Q.Le q p ∧ Q.Le q (apply h p)

/-- The form of the isomorphism condition produced by total properness fusion. -/
def TotalPicOn (A : ZFSet.{u}) (Q : ForcingPoset V) : Prop :=
  ∀ θ K L h, IsoPair V θ K L h → FixesLabels A K L h →
    powersetIn V Q.P ∈ heredCardLtIn V θ →
    Q.P ∈ K → Q.le ∈ K → apply h Q.P = Q.P → apply h Q.le = Q.le →
    ∀ p ∈ Q.P, p ∈ K → ∃ q, Q.Le q p ∧ PairedMaster Q K h q

/-- The paired master moves the whole generic filter. -/
theorem TotalPicOn.pic (hs : TotalPicOn A Q) : IsPicOn A Q := by
  intro θ K L h hi hf hp hP hL ha hb p hpp hpk
  obtain ⟨q, hq, hm⟩ := hs θ K L h hi hf hp hP hL ha hb p hpp hpk
  let F := {r | Q.Le q r ∧ Q.Le q (apply h r)}
  have he (D) (hd : D ∈ K) (hs : D ⊆ Q.P) (hd' : Q.IsDense D) :
      ∃ p ∈ F, p ∈ D ∧ p ∈ K := by
    obtain ⟨r, hr, hrk, h₁, h₂⟩ := hm D hd hs hd'
    exact ⟨r, ⟨h₁, h₂⟩, hr, hrk⟩
  exact ⟨q, hq, generic_of_filter hq.mem_left he (fun _ h ↦ h.1),
    moves_of_filter hi hP hL hb he (fun _ h ↦ h.1) (fun _ h ↦ h.2)⟩

/-- The same fusion for the identity gives total properness. -/
theorem TotalPicOn.total (hs : TotalPicOn A Q) : RowHitting.TotallyProper V Q := by
  intro θ ht hr h1 hp K hK hP hL p hpP hpK
  obtain ⟨i, hi, ha⟩ := IsoPair.refl ht hr h1 hK
  obtain ⟨q, hq, hm⟩ := hs θ K K i hi (fun x _ hx _ ↦ ha x hx)
    hp hP hL (ha _ hP) (ha _ hL) p hpP hpK
  refine ⟨q, hq, fun D hd hsub hden ↦ ?_⟩
  obtain ⟨r, hr, hrk, he, -⟩ := hm D hd hsub hden
  exact ⟨r, hr, hrk, he⟩

variable {M : CTM.{u}} {κ : ZFSet.{u}} {spec : CSIterSpec M κ}

/-- One ground set bounds the labels of all iterands, in all extensions. -/
def AllPicOn (spec : CSIterSpec M κ) (A : ZFSet.{u}) : Prop :=
  A ∈ M.carrier ∧ ∀ γ (hγ : γ ∈ κ) (G : Set ZFSet.{u})
    (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγ)) G),
    IsPicOn A ((csIterStageQ M spec hγ).eval hG)

/-- Each iterand is proper. -/
theorem AllPicOn.proper (hs : AllPicOn spec A) : CSIterAllProper M spec :=
  fun γ hγ G hG ↦ (hs.2 γ hγ G hG).proper

/-- Every stage of such an iteration is proper, including the last. -/
theorem AllPicOn.isProper_stage (hs : AllPicOn spec A)
    {α : ZFSet.{u}} (hα : α ∈ insert κ κ) : IsProperIn M.carrier (csIterPoset M spec hα) :=
  csIter_isProper_of_shelahIH spec hα (csIter_shelah_extension spec hs.proper hα)

end TopologyByExample.Forcing.ProperIteration
