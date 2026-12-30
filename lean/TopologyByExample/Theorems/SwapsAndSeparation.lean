/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle027
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.DenseSets

/-!
# Compact-open tests around transpositions

In a KC space, swapping isolated points near one point gives a small homeomorphism.
If isolated points are dense and closure is given by sequences, we can use two such
swaps to obstruct continuity of composition at every pair of inseparable points.
Inversion, on the other hand, is continuous on every compact KC space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactOpenTests

variable {X : Type*} [TopologicalSpace X] [KCSpace X]

local instance : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X

/-- Inversion exchanges the test on a compact set and an open set with the test
on their complements in reverse order. -/
theorem continuous_symm_of_compact_kc [CompactSpace X] :
    Continuous (fun f : X ≃ₜ X ↦ f.symm) := by
  rw [continuous_induced_rng, continuous_iff_continuousAt]
  intro f
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hK U hU h
  have h' : MapsTo f Uᶜ Kᶜ := by
    intro x hx hx'
    exact hx (by simpa using show f.symm (f x) ∈ U from h hx')
  have hc : Continuous (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) :=
    continuous_induced_dom
  filter_upwards [ContinuousMap.tendsto_nhds_compactOpen.mp (hc.tendsto f) _
    hU.isClosed_compl.isCompact _ (KCSpace.isClosed_of_isCompact K hK).isOpen_compl h'] with g hg
  intro x hx
  by_contra hu
  exact hg hu (by simpa using hx)

open HomeoGroups

private theorem swaps_near [T1Space X] [DecidableEq X]
    (p : X) {N : Set (X ≃ₜ X)} (hN : N ∈ 𝓝 (Homeomorph.refl X)) :
    ∃ P ∈ 𝓝 p, ∀ x ∈ P, ∀ y ∈ P, ∀ (hx : IsOpen ({x} : Set X)) (hy : IsOpen ({y} : Set X)),
      isolatedSwap hx hy ∈ N := by
  classical
  let s (z : X × X) : X ≃ₜ X :=
    if h : IsOpen ({z.1} : Set X) ∧ IsOpen ({z.2} : Set X) then isolatedSwap h.1 h.2
    else Homeomorph.refl X
  have hs : Tendsto s (𝓝 (p, p)) (𝓝 (Homeomorph.refl X)) := by
    rw [nhds_induced, tendsto_comap_iff]
    apply ContinuousMap.tendsto_nhds_compactOpen.mpr
    intro K hK U hU h
    have hku : K ⊆ U := fun _ hx ↦ h hx
    obtain ⟨V, hv, ht⟩ : ∃ V ∈ 𝓝 p, V ⊆ U ∨ Disjoint V K := by
      by_cases hp : p ∈ K
      · exact ⟨U, hU.mem_nhds (hku hp), Or.inl Subset.rfl⟩
      · exact ⟨Kᶜ, (KCSpace.isClosed_of_isCompact _ hK).isOpen_compl.mem_nhds hp,
          Or.inr disjoint_compl_left⟩
    filter_upwards [prod_mem_nhds hv hv] with z hz
    intro x hx
    change s z x ∈ U
    dsimp only [s]
    split
    · rw [isolatedSwap_apply]
      by_cases h₁ : x = z.1
      · rw [h₁, Equiv.swap_apply_left]
        exact ht.elim (fun t ↦ t hz.2) (fun t ↦ (disjoint_left.mp t hz.1 (h₁ ▸ hx)).elim)
      by_cases h₂ : x = z.2
      · rw [h₂, Equiv.swap_apply_right]
        exact ht.elim (fun t ↦ t hz.1) (fun t ↦ (disjoint_left.mp t hz.2 (h₂ ▸ hx)).elim)
      rw [Equiv.swap_apply_of_ne_of_ne h₁ h₂]
      exact hku hx
    · exact hku hx
  obtain ⟨A, ha, B, hb, hab⟩ := mem_nhds_prod_iff.mp (hs hN)
  refine ⟨A ∩ B, inter_mem ha hb, fun x hx y hy hxo hyo ↦ ?_⟩
  have he : s (x, y) ∈ N := hab (show (x, y) ∈ A ×ˢ B from ⟨hx.1, hy.2⟩)
  simpa [s, hxo, hyo] using he

omit [KCSpace X] in
private theorem approx [FrechetUrysohnSpace X] (hd : DenseIsolatedPoints X)
    (p : X) {V : Set X} (hv : V ∈ 𝓝 p) :
    ∃ A : Set X, IsCompact A ∧ A ⊆ V ∧ ∀ P ∈ 𝓝 p, ∃ x ∈ P ∩ A, IsOpen ({x} : Set X) := by
  let D := {x : X | IsOpen ({x} : Set X)}
  have hm : p ∈ closure (V ∩ D) := by
    apply mem_closure_iff_nhds.mpr
    intro U hu
    obtain ⟨z, ⟨hz, hzv⟩, hzd⟩ := mem_closure_iff_nhds.mp (hd p) _ (inter_mem hu hv)
    exact ⟨z, hz, hzv, hzd⟩
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hm
  refine ⟨insert p (range u), ht.isCompact_insert_range,
    insert_subset (mem_of_mem_nhds hv) (range_subset_iff.mpr fun n ↦ (hu n).1), fun P hp ↦ ?_⟩
  obtain ⟨n, hn⟩ := (ht.eventually (eventually_mem_set.mpr hp)).exists
  exact ⟨u n, ⟨hn, Or.inr (mem_range_self n)⟩, (hu n).2⟩

/-- Two small transpositions through a common point detect failure of separation. -/
theorem t2_of_continuous_comp [FrechetUrysohnSpace X] (hd : DenseIsolatedPoints X)
    (hc : Continuous (fun f : (X ≃ₜ X) × (X ≃ₜ X) ↦ f.1.trans f.2)) : T2Space X := by
  classical
  have : T1Space X := ⟨fun x ↦ KCSpace.isClosed_of_isCompact _ isCompact_singleton⟩
  refine ⟨fun p q hpq ↦ ?_⟩
  obtain ⟨A, ha, haq, hp⟩ := approx hd p (isClosed_singleton.isOpen_compl.mem_nhds hpq)
  obtain ⟨B, hb, hba, hq⟩ := approx hd q
    ((KCSpace.isClosed_of_isCompact _ ha).isOpen_compl.mem_nhds (show q ∈ Aᶜ from
      fun h ↦ haq h rfl))
  let e := Homeomorph.refl X
  rw [continuous_induced_rng] at hc
  have hm : MapsTo (e.trans e) A Bᶜ := fun x hx h ↦ hba h hx
  have he := ContinuousMap.tendsto_nhds_compactOpen.mp (hc.tendsto (e, e)) _ ha _
    (KCSpace.isClosed_of_isCompact _ hb).isOpen_compl hm
  obtain ⟨M, hm, N, hn, hmn⟩ := mem_nhds_prod_iff.mp he
  obtain ⟨P, hpP, hs⟩ := swaps_near p hm
  obtain ⟨Q, hqQ, ht⟩ := swaps_near q hn
  obtain ⟨U, huP, hu, hpu⟩ := mem_nhds_iff.mp hpP
  obtain ⟨V, hvQ, hv, hqv⟩ := mem_nhds_iff.mp hqQ
  refine ⟨U, V, hu, hv, hpu, hqv, disjoint_left.mpr fun w hwu hwv ↦ ?_⟩
  obtain ⟨x, ⟨hx, hxa⟩, hxo⟩ := hp _ hpP
  obtain ⟨z, ⟨hz, hzb⟩, hzo⟩ := hq _ hqQ
  obtain ⟨y, ⟨hyu, hyv⟩, hyo⟩ :=
    mem_closure_iff_nhds.mp (hd w) _ ((hu.inter hv).mem_nhds ⟨hwu, hwv⟩)
  have hpair : (isolatedSwap hxo hyo, isolatedSwap hyo hzo) ∈ M ×ˢ N :=
    ⟨hs x hx y (huP hyu) hxo hyo, ht y (hvQ hyv) z hz hyo hzo⟩
  have hno : isolatedSwap hyo hzo (isolatedSwap hxo hyo x) ∉ B := hmn hpair hxa
  exact hno (by simpa using hzb)

/-- In the presence of sequential approximation by isolated points, the compact-open
group property forces Hausdorff separation. -/
theorem t2_of_group [FrechetUrysohnSpace X] [CompactOpenHomeoGroup X]
    (hd : DenseIsolatedPoints X) : T2Space X :=
  t2_of_continuous_comp hd CompactOpenHomeoGroup.continuous_comp

end TopologyByExample.CompactOpenTests
