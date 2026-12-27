/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CubePrefixes

/-!
# Contractions inside the prefix cylinders

For an allowed prefix through stage n, use the homotopy on
the next stage to determine the entire new prefix by backward
filling. Simultaneously scale every remaining cube coordinate
to zero.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open Set SequentialInverseLimit Topology TopologicalSpace

namespace Inverse

variable {X : ℕ → Type*} [∀ i, TopologicalSpace (X i)]
  (f : ∀ i, C(X (i + 1), X i))

namespace Models

variable [∀ i, Nonempty (X i)] (M : Models X) (S : ∀ i, Set (X i))

theorem contracts_initial (n : ℕ)
    (h : ContractsWithin (fun x : S (n + 1) ↦ f n x.val) (S n)) :
    ContractsWithin (M.coordinates f S) (M.initial f S n) := by
  obtain ⟨p, H, hp, hc, hs, h₀, h₁⟩ := h
  let a := fun x : threads f S ↦ (⟨x.val.val (n + 1), x.property (n + 1)⟩ : S (n + 1))
  have ha : Continuous a :=
    ((projection f (n + 1)).continuous.comp continuous_subtypeVal).subtype_mk _
  let g := fun z : threads f S × I ↦ H (a z.1, z.2)
  have hg : Continuous g := hc.comp ((ha.comp continuous_fst).prodMk continuous_snd)
  let F := fun (z : threads f S × I) i ↦ if i ≤ n then M.e i (extend f n (g z) i)
    else fun j ↦ unitInterval.symm z.2 * M.coordinates f S z.1 i j
  let c := fun i ↦ if i ≤ n then M.e i (extend f n p i) else (0 : Cube)
  refine ⟨c, F, ⟨p, hp, fun i hi ↦ ite_eq_left hi⟩, continuous_pi fun i ↦ ?_,
    fun z ↦ ⟨g z, hs _, fun i hi ↦ ite_eq_left hi⟩, ?_, ?_⟩
  · by_cases hi : i ≤ n
    · simp only [F, ite_eq_left hi]
      exact (M.embedding i).continuous.comp
        ((continuous_apply i).comp ((continuous_extend f n).comp hg))
    · simp only [F, ite_eq_right hi]
      exact continuous_pi fun j ↦ (unitInterval.continuous_symm.comp continuous_snd).mul
        ((continuous_apply j).comp ((continuous_apply i).comp
          ((M.continuous_coordinates f S).comp continuous_fst)))
  · intro x
    funext i
    by_cases hi : i ≤ n
    · have e : g (x, 0) = projection f n x.val :=
        (h₀ (a x)).trans (x.val.property n)
      rw [show F (x, 0) i = M.e i (extend f n (g (x, 0)) i) from ite_eq_left hi, e,
        extend_projection f x.val hi]
      rfl
    · simp [F, hi]
  · intro x
    funext i
    have e : g (x, 1) = p := h₁ _
    by_cases hi : i ≤ n <;> simp [F, c, hi, e]
    rfl

theorem contracts_neighborhood [∀ i, CompactSpace (X i)]
    (hc : ∀ i, IsClosed (S i)) (hm : ∀ i, MapsTo (f i) (S (i + 1)) (S i))
    (h : ∀ i, ContractsWithin (fun x : S (i + 1) ↦ f i x.val) (S i))
    (U : Set (ℕ → Cube)) (ho : IsOpen U) (hu : range (M.coordinates f S) ⊆ U) :
    ContractsWithin (M.coordinates f S) U := by
  rw [← M.iInter_initial f] at hu
  obtain ⟨n, hn⟩ := eventually_inside (M.closed_initial f S hc)
    (M.antitone_initial f S hm) ho hu
  obtain ⟨p, H, hp, hc', hs, h₀, h₁⟩ := M.contracts_initial f S n (h n)
  exact ⟨p, H, hn hp, hc', fun z ↦ hn (hs z), h₀, h₁⟩

end Models

end Inverse

end TopologyByExample.CellLike
