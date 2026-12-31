/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Realise

/-!
# Meeting countably many joint requirements

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary

variable {M : CTM.{u}} {B : Book M} {α β R e T A θ K δ ξ m i t : ZFSet.{u}}
  {ι : Type} {G : ι → Set ZFSet.{u}} {c : ι → Bool} {p q : ι → ZFSet.{u}}

open Hechler

/-- The density and compatibility tests on the aligned tuples. -/
structure Extends (B : Book M) (e T A K ξ m : ZFSet.{u}) (c : ι → Bool)
    (hα : B.Index α) : Prop where
  meet : ∀ p : ι → ZFSet.{u}, (∀ i, p i ∈ fsDomain M.carrier α) →
    Aligned B e T A K ξ m c p → ∀ i, ∀ D ∈ M.carrier, (B.poset hα).IsDense D →
      ∃ q, (∀ j, (B.poset hα).Le (q j) (p j)) ∧ Aligned B e T A K ξ m c q ∧
        ∃ b ∈ D, (B.poset hα).Le (q i) b
  test : ∀ p : ι → ZFSet.{u}, (∀ i, p i ∈ fsDomain M.carrier α) →
    Aligned B e T A K ξ m c p → ∀ i j, ∀ t ∈ K, (B.poset hα).Le (p i) t →
      (B.poset hα).Compat (p j) t

variable {hα : B.Index α} [Finite ι] [Nonempty ι]

/-- If every tuple can be realised, both tests hold. -/
theorem Weak.tests (h : Weak B e T A K ξ m hα) (c : ι → Bool) :
    Extends B e T A K ξ m c hα :=
  ⟨fun _ hp ha i _ hd ↦ h.meet hp ha i hd, fun _ hp ha i j _ ht ↦ h.test hp ha i j ht⟩

/-- Realise a tuple and additionally meet a countable family of external requirements. -/
theorem Extends.realise {J : Type*} [Countable J] (h : Extends B e T A K ξ m c hα)
    (D : J → (ι → ZFSet.{u}) → Prop)
    (dense : ∀ x, (∀ i, x i ∈ fsDomain M.carrier α) → Aligned B e T A K ξ m c x → ∀ k,
      ∃ y, (∀ j, (B.poset hα).Le (y j) (x j)) ∧ Aligned B e T A K ξ m c y ∧ D k y)
    (hp : ∀ i, p i ∈ fsDomain M.carrier α) (ha : Aligned B e T A K ξ m c p) :
    ∃ G, Realises B e T A K ξ m c hα p G ∧ ∀ k, ∃ x, (∀ i, x i ∈ G i) ∧ D k x := by
  let P := B.poset hα
  have pre : IsPre P.P P.le :=
    ⟨P.le_subset, P.one_mem_P, P.le_refl, P.le_one, fun _ _ _ h₁ h₂ ↦ P.le_trans h₁ h₂⟩
  obtain ⟨g, hg, h₁, h₂, h₃, h₄⟩ := Pairing.exists_family
    (V := fun _ : ι ↦ M.carrier) (R := fun _ ↦ P.le) (A := Aligned B e T A K ξ m c)
    (K := K) (fun _ ↦ M.countable) (fun _ ↦ P.P_mem) (fun _ ↦ P.le_mem)
    (fun _ ↦ pre) h.meet (fun x hx he i j t ht hle ↦ by
      obtain ⟨b, -, hb⟩ := h.test x hx he i j t ht hle
      exact ⟨b, hb⟩) D dense hp ha
  refine ⟨fun i ↦ {a | a ∈ g i}, ⟨fun i ↦ ?_, h₁, h₂, h₃⟩, h₄⟩
  exact ⟨⟨fun _ ha ↦ (hg i).sub ha, (hg i).zero, fun _ _ ha _ hb ↦ (hg i).up _ ha _ hb,
    fun _ _ ha hb ↦ (hg i).dir _ ha _ hb⟩, (hg i).meets⟩

theorem Extends.realise_only (h : Extends B e T A K ξ m c hα)
    (hp : ∀ i, p i ∈ fsDomain M.carrier α) (ha : Aligned B e T A K ξ m c p) :
    ∃ G, Realises B e T A K ξ m c hα p G := by
  obtain ⟨G, hg, -⟩ := h.realise (fun (_ : Empty) _ ↦ True) (fun _ _ _ k ↦ nomatch k) hp ha
  exact ⟨G, hg⟩

end TopologyByExample.Forcing.FreeQSet
