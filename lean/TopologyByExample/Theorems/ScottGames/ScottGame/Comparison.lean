/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Survival
public import TopologyByExample.Theorems.ScottGames.ScottGame.Singletons

/-!
# Explicit neighbourhood moves and the size bound

To use the selector without any point game, discard the most recent
reply if it fails the desired comparison. A permanent reply must be
above the target. A small set of generators suffices for this rule.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ScottGame.Replies

open FirstCountableScott
open Cardinal hiding univ

variable {X : Type*} [TopologicalSpace X] {K : Set X}

/-- The move depends only on the target and the last carrier.
It is either the whole space or the complement of a principal ideal. -/
theorem force_one (x : X) :
    ∃ U : Set X → Set X, (∀ A, IsOpen (U A) ∧ x ∈ U A) ∧
      ∀ (K : Set X), IsCompact K → ¬HasCantorImage K →
        ∀ (A : ℕ → Set X), Restricts (A 0) K → (∀ n, (A n).Nonempty) →
          (∀ n, Restricts (A (n + 1)) (A n)) → (∀ n, A (n + 1) ⊆ U (A n)) →
          ∃ y, (∀ n, y ∈ A n) ∧ SpecLE x y := by
  classical
  have : Nonempty X := ⟨x⟩
  obtain ⟨r, -, hr⟩ := survivor (X := X)
  let U (A : Set X) := if SpecLE x (r A) then univ else (closure {r A})ᶜ
  refine ⟨U, fun A ↦ ?_, fun B hb hc A h0 hn hd hu ↦ ?_⟩
  · by_cases h : SpecLE x (r A)
    · simp [U, h]
    rw [show U A = (closure {r A})ᶜ by simp [U, h]]
    exact ⟨isClosed_closure.isOpen_compl, h⟩
  obtain ⟨y, hy, h⟩ := hr B hb hc A h0 hn hd
  refine ⟨y, hy, ?_⟩
  obtain ⟨i, e⟩ := h.exists
  by_contra hn'
  have he := hu i (hy (i + 1))
  rw [show U (A i) = (closure {y})ᶜ by simp [U, e, hn']] at he
  exact he (subset_closure (mem_singleton y))

/-- Every map of a closed subspace of the carrier onto Cantor space
is already onto when restricted to the generators in its domain. -/
theorem large_generators (h : HasCantorImage K)
    {G : Set X} (hg : G ⊆ K) (hc : K ⊆ saturation G) : 𝔠 ≤ #G := by
  obtain ⟨D, hd, f, hf, hs⟩ := h
  let B := {z : D | z.val.val ∈ G}
  let v (z : B) : G := ⟨z.val.val.val, z.property⟩
  have hv : Function.Injective v :=
    fun _ _ he ↦ Subtype.ext (Subtype.ext (Subtype.ext
      (congrArg (Subtype.val : G → X) he)))
  have he : Function.Surjective (fun z : B ↦ f z.val) := by
    intro a
    obtain ⟨z, rfl⟩ := hs a
    obtain ⟨g, hgm, hgz⟩ := mem_saturation_iff.mp (hc z.val.property)
    let t : K := ⟨g, hg hgm⟩
    have ht : z.val ⤳ t :=
      IsInducing.subtypeVal.specializes_iff.mp (specLE_iff_specializes.mp hgz)
    let b : D := ⟨t, ht.mem_closed hd z.property⟩
    have hb : z ⤳ b := IsInducing.subtypeVal.specializes_iff.mp ht
    exact ⟨⟨b, hgm⟩, (hb.map hf).eq.symm⟩
  have hb : 𝔠 ≤ #B := by
    simpa [mk_arrow] using lift_mk_le_lift_mk_of_surjective he
  exact hb.trans (mk_le_of_injective hv)

theorem no_cantor_of_generated {G : Set X} (hg : G ⊆ K)
    (hc : K ⊆ saturation G) (hs : #G < 𝔠) : ¬HasCantorImage K :=
  fun h ↦ hs.not_ge (large_generators h hg hc)

end TopologyByExample.ScottGame.Replies
