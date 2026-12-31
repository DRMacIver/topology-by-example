/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.RadialMore

/-!
# Weak bases and transfinite sequences in submaximal spaces

A closure test at a given point can be arranged to have no other
missing point. Local closedness of every subset then allows a return
to the original test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SubmaximalSpace

variable {X : Type*} [TopologicalSpace X]


private theorem neighbourhood (h : SubmaximalSpace X) {A : Set X} (x : X) :
    ∃ U, IsOpen U ∧ x ∈ U ∧ U ∩ closure A ⊆ insert x A := by
  obtain ⟨U, F, hu, hf, he⟩ := iff_locallyClosed.mp h (insert x A)
  have hs : insert x A ⊆ U ∩ F := he.subset
  exact ⟨U, hu, (hs (mem_insert x _)).1, (inter_subset_inter_right _
    (closure_minimal ((subset_insert x A).trans (hs.trans inter_subset_right)) hf)).trans
      he.symm.subset⟩

/-- Every member of a weak base is an ordinary neighbourhood. -/
theorem firstCountable [RadialMore.Weak X] (h : SubmaximalSpace X) :
    FirstCountableTopology X := by
  obtain ⟨B, hr, ha, ho⟩ := RadialMore.Weak.out (X := X)
  constructor
  intro x
  have hb (n : ℕ) : B x n ∈ 𝓝 x := by
    let A := (B x n)ᶜ
    obtain ⟨U, hu, hx, hs⟩ := neighbourhood (A := A) h x
    let V := insert x (closure A)ᶜ
    have hv : IsOpen V := by
      apply (ho V).mpr
      rintro y (hy | hy)
      · subst y
        obtain ⟨m, hm⟩ := (ho U).mp hu x hx
        refine ⟨max m n, fun z hz ↦ or_iff_not_imp_left.mpr fun hne he ↦ ?_⟩
        exact ((hs ⟨hm (ha x (le_max_left ..) hz), he⟩).resolve_left hne)
          (ha x (le_max_right ..) hz)
      · obtain ⟨k, hk⟩ := (ho _).mp isClosed_closure.isOpen_compl y hy
        exact ⟨k, hk.trans (subset_insert _ _)⟩
    exact mem_of_superset (hv.mem_nhds (mem_insert x _))
      (insert_subset (hr x n) fun z hz ↦ by_contra fun hn ↦ hz (subset_closure hn))
  have H : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (B x) := by
    refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
    · obtain ⟨V, hs, hv, hx⟩ := mem_nhds_iff.mp hu
      obtain ⟨n, hn⟩ := (ho V).mp hv x hx
      exact ⟨n, trivial, hn.trans hs⟩
    exact fun ⟨n, _, hn⟩ ↦ mem_of_superset (hb n) hn
  exact H.isCountablyGenerated

/-- Pseudoradiality suffices to reach a prescribed closure point. -/
theorem radial [RadialMore.Pseudo X] (h : SubmaximalSpace X) : RadialSpace X := by
  classical
  constructor
  intro A x hx
  by_cases ha : x ∈ A
  · exact exists_wellOrdered_subset_of_net (f := fun _ : ℕ ↦ x)
      (fun _ ↦ ha) tendsto_const_nhds
  by_contra hn
  let B := closure A \ {x}
  have hs : A ⊆ B := fun y hy ↦ ⟨subset_closure hy, fun he ↦ ha (he ▸ hy)⟩
  suffices hb : IsClosed B from (closure_minimal hs hb hx).2 rfl
  apply RadialMore.Pseudo.out
  intro S _ _ _ hS y hy
  have hcy := isClosed_closure.mem_of_tendsto hy
    (Eventually.of_forall fun i ↦ (hS i.property).1)
  refine ⟨hcy, fun he ↦ hn ?_⟩
  obtain ⟨U, hu, hyu, hu'⟩ := neighbourhood (A := A) h x
  have hev : ∀ᶠ i : S in atTop, i.val ∈ A := by
    filter_upwards [hy.eventually (hu.eventually_mem ((show y = x from he).symm ▸ hyu))]
      with i hi
    exact (hu' ⟨hi, (hS i.property).1⟩).resolve_left (hS i.property).2
  obtain ⟨i₀, hi⟩ := hev.exists
  let f (i : S) := if i.val ∈ A then i.val else i₀.val
  have ht : Tendsto f atTop (𝓝 x) := by
    rw [← (show y = x from he)]
    exact hy.congr' (hev.mono fun i h ↦ by simp [f, h])
  exact exists_wellOrdered_subset_of_net (fun i ↦ by simp only [f]; split <;> assumption) ht

end TopologyByExample.SubmaximalSpace
