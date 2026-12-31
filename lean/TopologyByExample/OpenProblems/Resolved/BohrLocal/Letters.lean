/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLocal.Line
public import TopologyByExample.OpenProblems.Resolved.BohrLocal.Directions

/-!
# Encoding tuples by letters in a finite abelian group

One letter consists of q elements of the cyclic group of the given
exponent. On any line of the cube, varying a coordinate of the letter
gives the corresponding sum of chosen directions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLocal

open BohrRetract (Dual K bundle mem_K eval_continuous split_character decrease overgroups extend)
open scoped BohrRetract
open BohrEmbedding (Matches)

variable {A X I : Type} [AddCommGroup A] [AddCommGroup X] {N : ℕ}

theorem cyclic_generator (x : A) (h : N • x = 0) :
    ∃ g : ZMod N →+ A, g 1 = x := by
  let f : ℤ →+ A := {
    toFun := fun k ↦ k • x
    map_zero' := zero_smul _ _
    map_add' := fun i j ↦ add_smul i j x }
  have hf : f N = 0 := by simpa [f] using h
  refine ⟨ZMod.lift N ⟨f, hf⟩, ?_⟩
  simpa [f] using ZMod.lift_coe N ⟨f, hf⟩ 1

/-- Sum the coordinate homomorphisms. -/
def combine [Fintype I] (g : I → X →+ A) : (I → X) →+ A where
  toFun u := ∑ i, g i (u i)
  map_zero' := by simp
  map_add' := by intro u v; simp [Finset.sum_add_distrib]

theorem combine_single [Fintype I] [DecidableEq I] (g : I → X →+ A) (i : I) (x : X) :
    combine g (Pi.single i x) = g i x := by
  change ∑ j, g j ((Pi.single i x : I → X) j) = g i x
  rw [Finset.sum_eq_single i]
  · simp
  · intro j _ hj
    simp [Pi.single_eq_of_ne hj]
  simp

theorem combine_vary [Fintype I] (g : I → X →+ A) (S : Finset I) (x : X) :
    combine g (vary S x) = ∑ i ∈ S, g i x := by
  classical
  change ∑ i, g i (vary S x i) = _
  rw [← Finset.sum_subset (f := fun i ↦ g i (vary S x i)) (Finset.subset_univ S) (by
    intro i _ hi
    simp [vary_apply, hi])]
  exact Finset.sum_congr rfl fun i hi ↦ by simp [vary_apply, hi]

/-- The finite alphabet acting on each coordinate. -/
abbrev Alphabet (N n : ℕ) := Fin n → ZMod N

theorem encode {D E : Type} [AddCommGroup D] [AddCommGroup E] {f : D → E}
    (h : Active f) (hE : ∀ x : E, N • x = 0) (n : ℕ) (L : AddSubgroup (Dual E))
    (ho : IsOpen (L : Set (Dual E))) (I : Type) [Finite I] :
    ∃ F : (I → Alphabet N n) →+ Dual E, (∀ u, F u ∈ L) ∧
      ∀ S : Finset I, S.Nonempty → Detect f n (fun j ↦ F (vary S (Pi.single j 1))) := by
  let := Fintype.ofFinite I
  obtain ⟨b, hb, hd⟩ := h.directions n L ho I
  have hex (i j) : ∃ g : ZMod N →+ L, g 1 = ⟨b i j, hb i j⟩ := by
    apply cyclic_generator
    apply Subtype.ext
    ext x
    change N • b i j x = 0
    rw [← map_nsmul, hE, map_zero]
  choose g hg using hex
  let F := combine (fun i ↦ combine (g i))
  refine ⟨L.subtype.comp F, fun u ↦ (F u).property, fun S hs ↦ ?_⟩
  suffices he : (fun j ↦ (L.subtype.comp F) (vary S (Pi.single j 1))) =
      ∑ i ∈ S, b i from he.symm ▸ hd S hs
  funext j
  simp only [AddMonoidHom.comp_apply, F, combine_vary, combine_single, hg, map_sum,
    AddSubgroup.subtype_apply, Finset.sum_apply]

end TopologyByExample.OpenProblems.Resolved.BohrLocal
