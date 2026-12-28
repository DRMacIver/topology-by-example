/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Theorems.BasisMultiplicityFinite
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Data.Set.Card

/-!
# Sum of all nonempty finite particular-point spaces

Each summand is finite and clopen. The closure of the distinguished
point recovers the size of the summand.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.FinitePointSum

/-- One summand of each positive finite cardinality. -/
abbrev Space := Σ n : ℕ, ClosedExtension (Fin n)

private def sectionAt (n : ℕ) : Space := ⟨n, ClosedExtension.point⟩

instance : Nontrivial Space := ⟨sectionAt 0, sectionAt 1, fun h ↦
  Nat.zero_ne_one (congrArg Sigma.fst h)⟩

theorem t0 : T0Space Space := by
  refine (t0Space_iff_inseparable _).mpr ?_
  rintro ⟨m, x⟩ ⟨n, y⟩ h
  have he : m = n := (h.map (show Continuous (Sigma.fst : Space → ℕ) from
    continuous_sigma fun _ ↦ continuous_const)).eq
  subst n
  exact congrArg (Sigma.mk m) (IsEmbedding.sigmaMk.isInducing.inseparable_iff.mp h).eq

private def part (n : ℕ) := range (@Sigma.mk ℕ (fun k ↦ ClosedExtension (Fin k)) n)

private theorem finite_part (n : ℕ) : (part n).Finite := finite_range _

private theorem finite_closure (x : Space) : (closure {x}).Finite := by
  obtain ⟨n, x⟩ := x
  exact (finite_part n).subset (closure_minimal
    (singleton_subset_iff.mpr (mem_range_self x)) isClosed_range_sigmaMk)

theorem locallyFiniteBase : HasLocallyFiniteBase Space := by
  have : LocallyFiniteSpace Space := by
    refine ⟨?_⟩
    rintro ⟨n, x⟩
    exact ⟨_, isOpen_range_sigmaMk.mem_nhds (mem_range_self x), finite_part n⟩
  have : AlexandrovDiscrete Space := LocallyFiniteSpace.alexandrov
  exact (HasPointFiniteBase.of_finite_closure finite_closure).locallyFiniteBase

private theorem size (n : ℕ) : (closure {sectionAt n}).ncard = n + 1 := by
  have h : closure {sectionAt n} = part n := by
    have he := (IsClosedEmbedding.sigmaMk (σ := fun k ↦ ClosedExtension (Fin k)) (i := n))
      |>.closure_image_eq {ClosedExtension.point}
    rw [image_singleton, ClosedExtension.closure_singleton_point, image_univ] at he
    exact he
  rw [h, part, ncard_range_of_injective sigma_mk_injective]
  change Nat.card (Option (Fin n)) = n + 1
  simp

private theorem invariant (e : Space ≃ₜ Space) (x : Space) :
    (closure {e x}).ncard = (closure {x}).ncard := by
  rw [← image_singleton, ← e.image_closure, ncard_image_of_injective _ e.injective]

theorem not_finitelyManyOrbits : ¬ FinitelyManyOrbitsSpace Space := by
  intro h
  obtain ⟨S, hs, he⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp h
  obtain ⟨n, hn⟩ := (hs.image (fun x ↦ (closure {x}).ncard)).bddAbove
  obtain ⟨x, hx, e, hm⟩ := he (sectionAt n)
  have hle := hn (mem_image_of_mem _ hx)
  have hh := invariant e x
  rw [hm, size] at hh
  exact Nat.not_succ_le_self n (hh.trans_le hle)

end TopologyByExample.FinitePointSum
