/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiGenerated
public import TopologyByExample.Theorems.QuasiOuter
import all TopologyByExample.Theorems.QuasiOuter
public import TopologyByExample.Theorems.IrreducibleBaire
public import TopologyByExample.Theorems.CompletelyBaire

/-!
# Countability and sobriety from convergence

With locally closed points, a convergent strategy can be forced to
converge to a given point. Over a compact set, a finite tree level suffices
to keep every point in play. At a closed point there can be no other
limit along any branch through the point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The Baire criterion for sobriety applies in particular when all closed
subspaces are Baire. -/
theorem soberSpace_of_completelyBaire [FirstCountableTopology X] [DSpace X]
    (h : CompletelyBaire X) : SoberSpace X :=
  soberSpace_iff_baireSpace_of_irreducible_closed.mpr fun F _ hf ↦ h F hf

namespace ConvergentlyStronglyChoquetSpace

/-- Local closedness prevents a fixed mark converging to a different point
inside a suitable open set. -/
theorem firstCountable_of_tD [TDSpace X] (h : ConvergentlyStronglyChoquetSpace X) :
    FirstCountableTopology X := by
  constructor
  intro x
  obtain ⟨U, F, ho, hc, he⟩ := TDSpace.isLocallyClosed_singleton x
  have hx : x ∈ U ∩ F := he.symm ▸ mem_singleton x
  obtain ⟨y, hy, hu, B, hb⟩ := h.approximate x (fun _ ↦ U) fun _ ↦ ho.mem_nhds hx.1
  have hxy : y = x := by
    have hm : y ∈ U ∩ F := ⟨hu 0, hy.mem_closed hc hx.2⟩
    rwa [← he] at hm
  subst y
  exact hb.toHasBasis.isCountablyGenerated

/-- A single countable family of ambient open sets supplies a neighbourhood
base at every closed point of a compact subset. -/
theorem basisOnCompact_of_minimal (h : ConvergentlyStronglyChoquetSpace X) {K : Set X}
    (hk : IsCompact K) : ∃ B : Set (Set X), B.Countable ∧ (∀ U ∈ B, IsOpen U) ∧
      ∀ x ∈ K, (∀ y, x ⤳ y → y = x) → ∀ U ∈ 𝓝 x, ∃ W ∈ B, x ∈ W ∧ W ⊆ U := by
  obtain ⟨V, hv, hw⟩ := h
  obtain ⟨F, hf, hc, hp⟩ := levels V hv hk
  refine ⟨⋃ n, region V n '' F n, countable_iUnion fun n ↦ (hf n).countable.image _, ?_, ?_⟩
  · intro U hu
    obtain ⟨n, t, _, rfl⟩ := mem_iUnion.mp hu
    cases n <;> simp [region]
  intro x hx hmin U hu
  let A (n) := {t ∈ F n | x ∈ region V n t}
  have ha (n) : (A n).Nonempty := by
    obtain ⟨t, ht, ht'⟩ := mem_iUnion₂.mp (hc n hx)
    exact ⟨t, ht, ht'⟩
  have hcut (n) (t) (ht : t ∈ A (n + 1)) : cut (Nat.le_succ n) t ∈ A n := by
    obtain ⟨hp', hm, he⟩ := hp n _ ht.1
    refine ⟨hp', ?_⟩
    rw [← he]
    exact (hv n (cut (Nat.le_succ n) t) _ hm).2 (interior_subset ht.2)
  obtain ⟨p, hb⟩ := branch A (fun n ↦ (hf n).subset fun _ ht ↦ ht.1) ha hcut
  have hm (n : ℕ) : (p n).2 ∈ 𝓝 (p n).1 := (hp n _ (hb (n + 1)).1).2.1
  have he (n : ℕ) : (p n).2 = region V n (fun i ↦ p i) := (hp n _ (hb (n + 1)).1).2.2
  have hx' (n : ℕ) : x ∈ (p n).2 := (he n).symm ▸ (hb n).2
  obtain ⟨y, _, hy⟩ := hw p hm fun n ↦ by
    rw [he (n + 1), region]
    exact interior_subset
  have hxy : x ⤳ y := by
    refine specializes_iff_forall_open.mpr fun W hW hyW ↦ ?_
    obtain ⟨n, hn⟩ := hy W (hW.mem_nhds hyW)
    exact hn (hx' n)
  obtain rfl := (hmin y hxy).symm
  obtain ⟨n, hn⟩ := hy U hu
  exact ⟨_, mem_iUnion.mpr ⟨n, _, (hb n).1, (he n).symm⟩, hx' n, hn⟩

variable [T1Space X]

/-- A single countable family of ambient open sets supplies a neighbourhood
base at each point of a compact subset. -/
theorem basisOnCompact (h : ConvergentlyStronglyChoquetSpace X) {K : Set X}
    (hk : IsCompact K) : ∃ B : Set (Set X), B.Countable ∧ (∀ U ∈ B, IsOpen U) ∧
      ∀ x ∈ K, ∀ U ∈ 𝓝 x, ∃ W ∈ B, x ∈ W ∧ W ⊆ U := by
  obtain ⟨B, hc, ho, hb⟩ := h.basisOnCompact_of_minimal hk
  exact ⟨B, hc, ho, fun x hx ↦ hb x hx fun _ hy ↦ (specializes_iff_eq.mp hy).symm⟩

/-- Countably many compact sets together supply a countable base. -/
theorem secondCountable_of_sigmaCompact [SigmaCompactSpace X]
    (h : ConvergentlyStronglyChoquetSpace X) : SecondCountableTopology X := by
  obtain ⟨K, hk, he⟩ := SigmaCompactSpace.exists_compact_covering (X := X)
  choose B hc ho hb using fun n ↦ h.basisOnCompact (hk n)
  refine IsTopologicalBasis.secondCountableTopology ?_ (countable_iUnion hc)
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · intro U hu
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    exact ho n U hn
  · intro x U hx hU
    obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm ▸ mem_univ x : x ∈ ⋃ n, K n)
    obtain ⟨W, hw, hm⟩ := hb n x hn U (hU.mem_nhds hx)
    exact ⟨W, mem_iUnion.mpr ⟨n, hw⟩, hm⟩

/-- In particular a compact T₁ space with a convergent strategy is second countable. -/
theorem secondCountable_of_compact [CompactSpace X] (h : ConvergentlyStronglyChoquetSpace X) :
    SecondCountableTopology X :=
  h.secondCountable_of_sigmaCompact

end ConvergentlyStronglyChoquetSpace
end TopologyByExample
