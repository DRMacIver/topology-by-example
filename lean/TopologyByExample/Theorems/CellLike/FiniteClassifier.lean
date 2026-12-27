/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Adjoin
public import TopologyByExample.Theorems.CellLike.FiniteFamily

/-!
# Finiteness of classifier simplices

A simplex is determined by its coordinates of degree at most its
dimension. Each such cochain is determined by its values on the finitely
many simplices in that degree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {B E X : SSet.{0}} {K : Type} {g : K → ℕ} {f : E ⟶ B} {n : ℕ}

/-- Only finitely many simplices in each dimension. -/
def FiniteLevels (X : SSet.{0}) : Prop := ∀ n, Finite (X _⦋n⦌)

/-- A family of degrees with only finitely many coordinates up to each bound. -/
def FiniteDegrees (g : K → ℕ) : Prop := ∀ n, Finite {k // g k ≤ n}

theorem Family.locallyFinite_iff (U : Family X K) : U.LocallyFinite ↔ FiniteDegrees U.deg := by
  refine ⟨fun h n ↦ h.through n, fun h n ↦ ?_⟩
  let _ := h n
  exact Finite.of_injective (fun i : U.Index n ↦ (⟨i.val, i.property.le⟩ : U.Through n))
    fun _ _ e ↦ Subtype.ext (congrArg (fun i : U.Through n ↦ i.val) e)

theorem FiniteDegrees.of_finite [Finite K] (g : K → ℕ) : FiniteDegrees g :=
  fun _ ↦ inferInstance

theorem FiniteDegrees.raise (h : FiniteDegrees g) : FiniteDegrees (CellLike.raise g) := by
  intro n
  let _ := h n
  let t : {k // CellLike.raise g k ≤ n} → {k // g k ≤ n} :=
    fun i ↦ ⟨i.val, (Nat.le_succ _).trans i.property⟩
  exact Finite.of_injective t fun _ _ e ↦
    Subtype.ext (congrArg (fun i : {k // g k ≤ n} ↦ i.val) e)

theorem finite_normal (X : SSet.{0}) (n : ℕ) [Finite (X _⦋n⦌)] :
    Finite {a : Co X // Normal n a} := by
  let t : {a : Co X // Normal n a} → X _⦋n⦌ → F := fun a x ↦ a.val (.mk x)
  exact Finite.of_injective t fun a b e ↦ Subtype.ext
    (a.property.ext b.property fun x ↦ congrFun e x.val)

theorem FiniteLevels.classifier (h : FiniteDegrees g) (P : Prop) :
    FiniteLevels (CellLike.classifier g P) := by
  intro n
  let _ := h n
  let _ (k : {k // g k ≤ n}) := finite_normal (Simplex n) (g k.val)
  let t : CellLike.classifier g P _⦋n⦌ →
      ∀ k : {k // g k ≤ n}, {a : Co (Simplex n) // Normal (g k.val) a} :=
    fun x k ↦ ⟨x.val k, x.property.normal k⟩
  refine Finite.of_injective t ?_
  intro x y e
  refine Subtype.ext (funext fun k ↦ ?_)
  by_cases hk : g k ≤ n
  · exact congrArg Subtype.val (congrFun e ⟨_, hk⟩)
  · have hz (x : CellLike.classifier g P _⦋n⦌) : x.val k = 0 :=
      Simplex.high_zero (x.property.normal k).pure (x.property.normal k).nrm (lt_of_not_ge hk)
    exact (hz x).trans (hz y).symm

theorem Principal.finiteLevels (P : Principal f g) (hg : FiniteDegrees g) (hB : FiniteLevels B) :
    FiniteLevels E := by
  intro n
  let _ := hB n
  let _ := FiniteLevels.classifier hg False n
  let h : Admissible g False P.b := fun k ↦ ⟨P.normal k, False.elim⟩
  let v := Classifier.classify h
  let t : E _⦋n⦌ → B _⦋n⦌ × Paths g _⦋n⦌ := fun e ↦ (f.app _ e, v.app _ e)
  refine Finite.of_injective t fun x y he ↦ P.simplex_ext (congrArg Prod.fst he) ?_
  intro k
  exact congrArg (fun z : Paths g _⦋n⦌ ↦ z.val k) (congrArg Prod.snd he)

end TopologyByExample.CellLike
