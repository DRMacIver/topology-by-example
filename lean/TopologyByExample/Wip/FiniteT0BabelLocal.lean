/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.FiniteT0BabelWeak
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Wip.FiniteT0BabelWeak
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Homotopy classes carried by neighbourhoods in products

A neighbourhood contains a cylinder about its basepoint. Varying just one
unrestricted coordinate brings every based homotopy class of that coordinate
into the neighbourhood. Thus infinitely many coordinates with nontrivial
fundamental group obstruct semilocal simple connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.FinitePoset.Babel

open Topology Topology.Homotopy Function Set

variable {ι : Type*} {X : ι → Type*} [∀ i, TopologicalSpace (X i)]
  {x : ∀ i, X i} {U : Set (∀ i, X i)}

/-- Outside a finite set of coordinates, the image of the inclusion projects
onto each homotopy group of the corresponding factor, in every degree at once. -/
theorem local_surjective (hU : U ∈ 𝓝 x) :
    ∃ I : Finset ι, ∀ i ∉ I, ∀ n : ℕ, Surjective
      (induced (coord i) n x ∘ induced (ContinuousMap.subtypeVal U) n ⟨x, mem_of_mem_nhds hU⟩) := by
  classical
  obtain ⟨V, hVU, hV, hx⟩ := mem_nhds_iff.mp hU
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp hV x hx
  refine ⟨I, ?_⟩
  intro i hi n a
  have hmem (b : X i) : update x i b ∈ U := by
    apply hVU
    apply hsub
    intro j hj
    rw [update_of_ne (show j ≠ i from fun he ↦ hi (he ▸ hj))]
    exact (hu j hj).2
  refine Quotient.inductionOn a fun p ↦ ?_
  let q : GenLoop (Fin n) U ⟨x, mem_of_mem_nhds hU⟩ :=
    ⟨⟨fun t ↦ ⟨_, hmem (p t)⟩,
      (continuous_const.update i p.val.continuous).subtype_mk _⟩, fun t ht ↦ by
        apply Subtype.ext
        change update x i (p t) = x
        rw [show p t = x i from p.property t ht, update_eq_self]⟩
  refine ⟨Quotient.mk' q, ?_⟩
  have he : postLoop (coord i) (postLoop (ContinuousMap.subtypeVal U) q) = p := by
    ext t
    exact update_self i (p t) x
  exact congrArg Quotient.mk' he

/-- If infinitely many factors have nontrivial homotopy in degree `n`, then the
inclusion of every neighbourhood has nontrivial image in that degree. -/
theorem local_nontrivial (n : ℕ)
    (hinf : {i | Nontrivial (π_ n (X i) (x i))}.Infinite) (hU : U ∈ 𝓝 x) :
    (range (induced (ContinuousMap.subtypeVal U) n ⟨x, mem_of_mem_nhds hU⟩)).Nontrivial := by
  obtain ⟨I, hI⟩ := local_surjective hU
  obtain ⟨i, hi, hmem⟩ := hinf.exists_notMem_finset I
  obtain ⟨a, b, hne⟩ := nontrivial_iff.mp hi
  obtain ⟨p, rfl⟩ := hI i hmem n a
  obtain ⟨q, rfl⟩ := hI i hmem n b
  exact ⟨_, mem_range_self p, _, mem_range_self q, fun h ↦ hne (congrArg (induced (coord i) n x) h)⟩

/-- Every neighbourhood carries a loop based at the chosen point that does not
contract in the whole product. -/
theorem local_essential_loop (hinf : {i | Nontrivial (FundamentalGroup (X i) (x i))}.Infinite)
    (hU : U ∈ 𝓝 x) :
    ∃ p : Path x x, (∀ t, p t ∈ U) ∧ ¬ p.Homotopic (Path.refl x) := by
  have h₁ : {i | Nontrivial (π_ 1 (X i) (x i))}.Infinite := by
    apply hinf.mono
    intro i hi
    have : Nontrivial (FundamentalGroup (X i) (x i)) := hi
    exact HomotopyGroup.pi1EquivFundamentalGroup.surjective.nontrivial
  obtain ⟨_, ⟨a, rfl⟩, _, ⟨b, rfl⟩, hne⟩ := local_nontrivial 1 h₁ hU
  by_contra! hall
  apply hne
  apply HomotopyGroup.pi1EquivFundamentalGroup.injective
  refine Quotient.inductionOn₂ a b fun p q ↦ ?_
  let loop (r : GenLoop (Fin 1) U ⟨x, mem_of_mem_nhds hU⟩) : Path x x :=
    genLoopEquivOfUnique (Fin 1) (postLoop (ContinuousMap.subtypeVal U) r)
  have hnull (r : GenLoop (Fin 1) U ⟨x, mem_of_mem_nhds hU⟩) :
      (loop r).Homotopic (Path.refl x) := hall _ (fun t ↦ (r (fun _ ↦ t)).property)
  apply CategoryTheory.End.homEquiv.injective
  exact Quotient.sound ((hnull p).trans (hnull q).symm)

/-- Infinitely many nontrivial coordinate fundamental groups at one point
prevent semilocal simple connectedness. -/
theorem not_semiSimple (hinf : {i | Nontrivial (FundamentalGroup (X i) (x i))}.Infinite) :
    ¬ LocalHomotopy.SemiSimple (∀ i, X i) := by
  intro h
  obtain ⟨s, hs, hc⟩ := h x
  obtain ⟨p, hp, hne⟩ := local_essential_loop hinf hs
  exact hne (hc p hp)

private theorem trivial_above {A : Type*} [PartialOrder A] [TopologicalSpace A]
    [Topology.IsUpperSet A] {a : A} {n : ℕ} (p : GenLoop (Fin n) A a)
    (hp : ∀ t, a ≤ p t) : GenLoop.Homotopic p GenLoop.const := by
  classical
  let S : Set (unitInterval × (Fin n → unitInterval)) := Prod.fst ⁻¹' {1}
  have hS : IsClosed S := isClosed_singleton.preimage continuous_fst
  have hc : Continuous (S.piecewise (fun _ ↦ a) (fun q ↦ p q.2)) :=
    hS.continuous_piecewise_of_specializes continuous_const (p.val.continuous.comp continuous_snd)
      (fun q ↦ Topology.IsUpperSet.specializes_iff_le.mpr (hp q.2))
  refine ⟨⟨⟨⟨_, hc⟩, fun t ↦ ?_, fun t ↦ ?_⟩, ?_⟩⟩
  · simp [S, piecewise]
  · simp [S, piecewise, GenLoop.const]
  · intro s t ht
    change S.piecewise (fun _ ↦ a) (fun q ↦ p q.2) (s, t) = p t
    by_cases h : (s, t) ∈ S
    · rw [piecewise_eq_of_mem _ _ _ h]
      exact (p.property t ht).symm
    · exact piecewise_eq_of_notMem _ _ _ h

/-- In a product of upper-set spaces the only class in the image of every
neighbourhood is the identity. Restricting just one coordinate to its principal
upper set kills the projection of that class. -/
theorem trivial_common_image [∀ i, PartialOrder (X i)] [∀ i, Topology.IsUpperSet (X i)]
    (n : ℕ) (a : π_ (n + 1) (∀ i, X i) x)
    (h : ∀ (U : Set (∀ i, X i)) (hU : U ∈ 𝓝 x),
      a ∈ range (induced (ContinuousMap.subtypeVal U) (n + 1) ⟨x, mem_of_mem_nhds hU⟩)) :
    a = 1 := by
  apply (productEquiv (n + 1) x).injective
  funext i
  let U := (coord i) ⁻¹' Ici (x i)
  have hU : U ∈ 𝓝 x :=
    ((Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici (x i))).preimage
      (coord i).continuous).mem_nhds (show x ∈ U from le_rfl)
  obtain ⟨b, rfl⟩ := h U hU
  refine Quotient.inductionOn b fun p ↦ ?_
  let q := postLoop (coord i) (postLoop (ContinuousMap.subtypeVal U) p)
  have hq : ∀ t, x i ≤ q t := fun t ↦ (p t).property
  exact Quotient.sound (trivial_above q hq)

assert_standard_axioms local_surjective
assert_standard_axioms local_nontrivial
assert_standard_axioms not_semiSimple
assert_standard_axioms trivial_common_image

end TopologyByExample.FinitePoset.Babel
