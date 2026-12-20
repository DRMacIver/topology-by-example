/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PseudoRelative
public import TopologyByExample.Spaces.StoneCechNaturals

/-!
# Exterior limits forced by a copy of βℕ

In a pseudoradial space each branch of the binary tree supplies a limit
outside the copy. Open extensions of the branch clopens isolate these
limits from one another.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.RadialMore.Pseudo

open StoneCechNaturals

variable {X : Type} [TopologicalSpace X] {e : Ultrafilter ℕ → X}

private theorem exterior {a : ℕ → ℕ} (ha : Function.Injective a) (he : IsEmbedding e)
    {x : X} (h : Tendsto (fun n ↦ e (pure (a n))) atTop (𝓝 x)) : x ∉ range e := by
  rintro ⟨p, rfl⟩
  have hp : Tendsto (fun n ↦ (pure (a n) : Ultrafilter ℕ)) atTop (𝓝 p) :=
    he.isInducing.tendsto_nhds_iff.mpr h
  let A := range fun k ↦ a (2 * k)
  by_cases hm : A ∈ p
  · obtain ⟨n, hn⟩ := eventually_atTop.mp (hp.eventually ((ultrafilter_isOpen_basic A).mem_nhds hm))
    obtain ⟨k, hk⟩ : a (2 * n + 1) ∈ A := hn _ (by omega)
    have := ha hk
    omega
  · have hc := Ultrafilter.compl_mem_iff_notMem.mpr hm
    obtain ⟨n, hn⟩ := eventually_atTop.mp
      (hp.eventually ((ultrafilter_isOpen_basic Aᶜ).mem_nhds hc))
    have h' : a (2 * n) ∉ A := hn _ (by omega)
    exact h' ⟨n, rfl⟩

/-- The closure of any copy of βℕ in a pseudoradial space contains a discrete
subspace of size continuum disjoint from the copy. -/
theorem discrete_exterior [Pseudo X] (he : IsEmbedding e) :
    ∃ D : Set X, D ⊆ closure (range e) \ range e ∧ DiscreteTopology D ∧ #D = 𝔠 := by
  choose U ho hu using fun f ↦ he.isInducing.isOpen_iff.mp
    (ultrafilter_isOpen_basic (range (branchCode f)))
  have tr (f : ℕ → Bool) (n : ℕ) :
      e (pure n) ∈ U f ↔ n ∈ range (branchCode f) := by
    change (pure n : Ultrafilter ℕ) ∈ e ⁻¹' U f ↔ _
    rw [hu]
    rfl
  have pick (f : ℕ → Bool) : ∃ x ∈ U f, ∃ φ : ℕ → ℕ, StrictMono φ ∧
      Tendsto (fun n ↦ e (pure (branchCode f (φ n)))) atTop (𝓝 x) := by
    have hc := (ultrafilter_isClosed_basic (range (branchCode f))).isCompact.image he.continuous
    obtain ⟨p, ⟨q, hq, rfl⟩, hp⟩ := hc.exists_mapClusterPt (f := atTop)
      (u := fun n ↦ e (pure (branchCode f n))) (le_principal_iff.mpr <| mem_map.mpr
        (Eventually.of_forall fun n ↦ ⟨pure (branchCode f n), mem_range_self _, rfl⟩))
    have : q ∈ e ⁻¹' U f := (hu f).symm ▸ hq
    exact subsequence_in_open (ho f) this hp
  choose x hx φ hφ ht using pick
  have sep (f g : ℕ → Bool) (h : x g ∈ U f) : g = f := by
    obtain ⟨n, hn⟩ := eventually_atTop.mp ((ht g).eventually ((ho f).mem_nhds h))
    ext k
    let m := n + k + 1
    have hm : m ≤ φ g m := (hφ g).id_le m
    obtain ⟨i, hi⟩ := (tr f _).mp (hn m (by unfold m; omega))
    exact ((eq_of_branchCode_eq hi).2 k (lt_of_lt_of_le (by unfold m; omega) hm)).symm
  have inj : Function.Injective x := fun f g h ↦ sep g f (h.symm ▸ hx g)
  refine ⟨range x, ?_, ?_, by rw [mk_range_eq _ inj]; simp⟩
  · rintro _ ⟨f, rfl⟩
    exact ⟨mem_closure_of_tendsto (ht f) (Eventually.of_forall fun _ ↦ mem_range_self _),
      exterior ((branchCode_injective f).comp (hφ f).injective) he (ht f)⟩
  refine discreteTopology_iff_isOpen_singleton.mpr ?_
  rintro ⟨_, f, rfl⟩
  refine isOpen_induced_iff.mpr ⟨U f, ho f, ?_⟩
  ext ⟨_, g, rfl⟩
  simp only [mem_preimage, mem_singleton_iff, Subtype.ext_iff, inj.eq_iff]
  exact ⟨sep f g, fun h ↦ h.symm ▸ hx f⟩

end TopologyByExample.RadialMore.Pseudo
