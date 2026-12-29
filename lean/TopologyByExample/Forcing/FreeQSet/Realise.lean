/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Strengthen

/-!
# Matching generic filters through an iteration

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary

variable {M : CTM.{u}} {B : Book M} {α β R e T A θ K δ ξ m i t : ZFSet.{u}}
  {ι : Type} {G : ι → Set ZFSet.{u}} {c : ι → Bool} {p q : ι → ZFSet.{u}}

/-- Parameters kept fixed when taking shorter prefixes and duplicating sides. -/
structure Frame (B : Book M) (e T A θ K ξ : ZFSet.{u}) : Prop extends Inside B T A θ K where
  enumeration : e ∈ K
  high : ξ ∉ K

/-- Generic filters through the starting conditions, agreeing on the submodel
and containing cofinally many aligned tuples. -/
structure Realises (B : Book M) (e T A K ξ m : ZFSet.{u}) (c : ι → Bool)
    (hα : B.Index α) (p : ι → ZFSet.{u}) (G : ι → Set ZFSet.{u}) : Prop where
  generic : ∀ i, IsGeneric (B.poset hα) (G i)
  mem : ∀ i, p i ∈ G i
  agree : Agrees K G
  cofinal : ∀ x : ι → ZFSet.{u}, (∀ i, x i ∈ G i) → ∃ y, (∀ i, y i ∈ G i) ∧
    (∀ i, (B.poset hα).Le (y i) (x i)) ∧ Aligned B e T A K ξ m c y

/-- The first part of the induction step, before making the high rows private. -/
@[expose] def Weak (B : Book M) (e T A K ξ m : ZFSet.{u}) (hα : B.Index α) : Prop :=
  ∀ (ι : Type) [Finite ι] [Nonempty ι] (c : ι → Bool) (p : ι → ZFSet.{u}),
    (∀ i, p i ∈ fsDomain M.carrier α) → Aligned B e T A K ξ m c p →
      ∃ G, Realises B e T A K ξ m c hα p G

/-- Realisation with omission of high rows, for all relevant countable models. -/
@[expose] def Strong (B : Book M) (e T A : ZFSet.{u}) (hα : B.Index α) : Prop :=
  ∀ ⦃θ K ξ⦄, Frame B e T A θ K ξ → ∀ m, ∀ (ι : Type) [Finite ι] [Nonempty ι]
    (c : ι → Bool) (p : ι → ZFSet.{u}), (∀ i, p i ∈ fsDomain M.carrier α) →
      Aligned B e T A K ξ m c p → ∃ G, Realises B e T A K ξ m c hα p G ∧ Fresh B T K α G

/-- Every proper positive prefix has the full conclusion. -/
@[expose] def Earlier (B : Book M) (e T A α : ZFSet.{u}) : Prop :=
  ∀ β ∈ α, ∀ hβ : B.Index β, ∅ ∈ β → Strong B e T A hβ

variable {hα : B.Index α}

/-- Find an aligned stronger tuple in the filters meeting one additional constraint. -/
theorem Realises.refine (hg : Realises B e T A K ξ m c hα p G)
    (i : ι) {b : ZFSet.{u}} (hb : b ∈ G i) :
    ∃ q, (∀ j, q j ∈ G j) ∧ (∀ j, (B.poset hα).Le (q j) (p j)) ∧
      Aligned B e T A K ξ m c q ∧ (B.poset hα).Le (q i) b := by
  classical
  obtain ⟨u, hu, hu₁, hu₂⟩ := (hg.generic i).directed (hg.mem i) hb
  have hx (j) : Function.update p i u j ∈ G j := by
    by_cases hji : j = i
    · subst j
      simpa using hu
    rw [Function.update_of_ne hji]
    exact hg.mem j
  obtain ⟨q, hqg, hq, ha'⟩ := hg.cofinal _ hx
  have hqi := hq i
  rw [Function.update_self] at hqi
  refine ⟨q, hqg, fun j ↦ ?_, ha', (B.poset hα).le_trans hqi hu₂⟩
  by_cases hji : j = i
  · subst j
    exact (B.poset hα).le_trans hqi hu₁
  simpa only [Function.update_of_ne hji] using hq j

/-- Simultaneous realisation suffices for the dense sets on individual sides. -/
theorem Weak.meet [Finite ι] [Nonempty ι] (h : Weak B e T A K ξ m hα)
    (hp : ∀ i, p i ∈ fsDomain M.carrier α) (ha : Aligned B e T A K ξ m c p)
    (i : ι) {D : ZFSet.{u}} (hd : D ∈ M.carrier) (hdense : (B.poset hα).IsDense D) :
    ∃ q, (∀ j, (B.poset hα).Le (q j) (p j)) ∧ Aligned B e T A K ξ m c q ∧
      ∃ b ∈ D, (B.poset hα).Le (q i) b := by
  obtain ⟨G, hg⟩ := h ι c p hp ha
  obtain ⟨b, hb, hb'⟩ := (hg.generic i).meets_dense _ hd hdense
  obtain ⟨q, -, hq, ha', hle⟩ := hg.refine i hb
  exact ⟨q, hq, ha', _, hb', hle⟩

theorem Weak.test [Finite ι] [Nonempty ι] (h : Weak B e T A K ξ m hα)
    (hp : ∀ i, p i ∈ fsDomain M.carrier α) (ha : Aligned B e T A K ξ m c p)
    (i j : ι) (ht : t ∈ K) (hle : (B.poset hα).Le (p i) t) :
    (B.poset hα).Compat (p j) t := by
  obtain ⟨G, hg⟩ := h ι c p hp ha
  exact (hg.generic j).compat (hg.mem j)
    (hg.agree i j t ht ((hg.generic i).upward (hg.mem i) hle.mem_right hle))

end TopologyByExample.Forcing.FreeQSet
