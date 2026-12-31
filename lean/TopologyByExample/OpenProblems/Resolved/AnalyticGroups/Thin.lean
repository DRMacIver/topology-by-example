/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.AnalyticGroups.Separated
public import TopologyByExample.OpenProblems.Resolved.AnalyticGroups.Dichotomy
public import Mathlib.Topology.Algebra.IsUniformGroup.Defs
public import Mathlib.Topology.Metrizable.Uniformity

/-!
# The nowhere dense alternative

Use closed sets with complements dense in the sequential coreflection.
If a local π-network avoids this class, closures of the sets yield
sequential neighborhoods. Either they give a countable neighborhood
base by taking differences, or the separation argument contradicts
remote sequentiality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.AnalyticGroups

variable {X : Type} [TopologicalSpace X]

/-- The complement is dense for the sequential coreflection. -/
def Thin (P : Set X) : Prop :=
  ∀ F : Set X, IsSeqClosed F → Pᶜ ⊆ F → F = univ

theorem Thin.union {A B : Set X} (ha : Thin A) (hb : Thin B) (hc : IsClosed A) :
    Thin (A ∪ B) := by
  intro F hF hs
  have h : IsSeqClosed (F ∪ A) := by
    intro s z hm ht
    by_cases hz : z ∈ A
    · exact Or.inr hz
    obtain ⟨n, hn⟩ := eventually_atTop.mp (ht.eventually (hc.isOpen_compl.mem_nhds hz))
    exact Or.inl (@hF (fun k ↦ s (k + n)) z
      (fun k ↦ (hm _).resolve_right (hn _ (Nat.le_add_left n k)))
      (ht.comp (tendsto_add_atTop_nat n)))
  have hu := hb _ h (by grind)
  apply ha _ hF
  intro x hx
  have hv : x ∈ F ∪ A := hu.symm ▸ mem_univ x
  exact hv.resolve_right hx

theorem Thin.of_subset {A B : Set X} (ha : Thin A) (hs : B ⊆ A) : Thin B :=
  fun F hF h ↦ ha F hF ((compl_subset_compl.mpr hs).trans h)

private theorem thick {P : Set X} (h : ¬ Thin P) :
    ∃ x ∈ P, ∀ s : ℕ → X, Tendsto s atTop (𝓝 x) → ∀ᶠ n in atTop, s n ∈ P := by
  unfold Thin at h
  push Not at h
  obtain ⟨F, hf, hs, hn⟩ := h
  obtain ⟨x, hx⟩ : ∃ x, x ∉ F := by
    by_contra! h
    exact hn (eq_univ_of_forall h)
  refine ⟨x, Classical.byContradiction fun h ↦ hx (hs h), fun s ht ↦ ?_⟩
  by_contra h'
  obtain ⟨p, hp, he⟩ := extraction_of_frequently_atTop
    (show ∃ᶠ n in atTop, s n ∉ P from not_eventually.mp h')
  exact hx (@hf (s ∘ p) x (fun n ↦ hs (he n)) (ht.comp hp.tendsto_atTop))

open scoped Pointwise
open QagtPartQ3

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- A refining family of sequential neighborhoods gives first countability. -/
theorem first_of_traps [Countable G] (hr : IsRemotelySequentialSpace G)
    (V : ℕ → Set G) (hv : ∀ i, Trap (V i)) (hb : ∀ U ∈ 𝓝 (1 : G), ∃ i, V i ⊆ U) :
    FirstCountableTopology G := by
  let W := fun i ↦ interior (closure (V i))
  have hW (i) : (W i).Nonempty :=
    ne_empty_iff_nonempty.mp fun h ↦ trap_obstruction hr V hv hb (hv i) h
  have ha : (𝓝 (1 : G)).HasBasis (fun _ : ℕ ↦ True) (fun i ↦ W i * (W i)⁻¹) := by
    refine ⟨fun U ↦ ⟨fun hu ↦ ?_, ?_⟩⟩
    · obtain ⟨T, ht, hc, hi, hm⟩ := exists_closed_nhds_one_inv_eq_mul_subset hu
      obtain ⟨i, hs⟩ := hb T ht
      have h : W i ⊆ T := interior_subset.trans (closure_minimal hs hc)
      exact ⟨i, trivial, (mul_subset_mul h ((inv_subset_inv.mpr h).trans_eq hi)).trans hm⟩
    · rintro ⟨i, -, hi⟩
      obtain ⟨x, hx⟩ := hW i
      refine mem_of_superset ((isOpen_interior.mul_right).mem_nhds ?_) hi
      simpa using mul_mem_mul hx (inv_mem_inv.mpr hx)
  have := ha.isCountablyGenerated
  let : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  have : (uniformity G).IsCountablyGenerated := by
    change (comap (fun p : G × G ↦ p.2 * p.1⁻¹) (𝓝 (1 : G))).IsCountablyGenerated
    infer_instance
  infer_instance

/-- Failure of first countability forces capture by a family of thin closed sets. -/
theorem closed_capture [Countable G] (hr : IsRemotelySequentialSpace G)
    (h : Dichotomy (1 : G)) (hn : ¬ FirstCountableTopology G) :
    Captures (1 : G) (fun P ↦ IsClosed P ∧ Thin P) := by
  rcases h (fun P ↦ Thin (closure P)) with ⟨A, ha, hs⟩ | ⟨A, ha, hnw⟩
  · refine ⟨fun i ↦ closure (A i), fun i ↦ ⟨isClosed_closure, ha i⟩, fun s ht ↦ ?_⟩
    obtain ⟨i, hi⟩ := hs s ht
    exact ⟨i, hi.mono fun _ h ↦ subset_closure h⟩
  choose x hx ht using fun i ↦ thick (ha i)
  let V := fun i ↦ (fun y ↦ y * x i) ⁻¹' closure (A i)
  exfalso
  refine hn (first_of_traps hr V (fun i s hs ↦ ?_) fun U hu ↦ ?_)
  · apply ht i (fun n ↦ s n * x i)
    simpa using hs.mul (tendsto_const_nhds (x := x i))
  obtain ⟨T, ht, hc, hi, hm⟩ := exists_closed_nhds_one_inv_eq_mul_subset hu
  obtain ⟨i, hs⟩ := hnw _ ht
  have hsub := closure_minimal hs hc
  refine ⟨i, fun y hy ↦ ?_⟩
  have hxi : (x i)⁻¹ ∈ T := by rw [← hi]; exact inv_mem_inv.mpr (hsub (hx i))
  simpa using hm (mul_mem_mul (hsub (show y * x i ∈ closure (A i) from hy)) hxi)

end TopologyByExample.OpenProblems.Resolved.AnalyticGroups
