/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalGroupLimits
import TopologyByExample.Theorems.LocalGroupTrapping
import Mathlib.Topology.Algebra.OpenSubgroup
import Mathlib.Order.Filter.SmallSets
import Mathlib.Algebra.Group.Subgroup.Pointwise

/-!
# Escaping powers

Assume all compact subgroups are totally disconnected. A uniform bound on ratios of
escape times then turns finite trapping into permanent trapping. Unless the whole
group is totally disconnected, powers of arbitrarily small elements must escape
some fixed identity neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology Filter
open scoped Pointwise

namespace TopologyByExample.LocalGroup

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [T2Space G] [LocallyCompactSpace G]

/-- A uniform ratio bound for escape from K if its compact subgroups are
totally disconnected. -/
public theorem escape_bound_in {K U : Set G}
    (ht : ∀ H : Subgroup G, IsCompact (H : Set G) → (H : Set G) ⊆ K → TotallyDisconnectedSpace H)
    (hc : IsCompact K) (hU : U ∈ 𝓝 (1 : G)) :
    ∃ m : ℕ, 0 < m ∧ ∃ V ∈ 𝓝 (1 : G), ∀ Q : Set G, 1 ∈ Q → Q ⊆ V →
      ∀ n : ℕ, Q ^ (m * n) ⊆ K → Q ^ n ⊆ U := by
  classical
  by_contra! h
  let L := (𝓝 (1 : G)).smallSets ⊓ 𝓟 {s | s ∈ 𝓝 (1 : G)}
  have : L.NeBot := frequently_iff_neBot.mp (frequently_smallSets_mem _)
  let u := Ultrafilter.of ((atTop : Filter ℕ) ×ˢ L)
  let W (i : ℕ × Set G) := if i.2 ∈ 𝓝 (1 : G) then i.2 else univ
  have hW (i : ℕ × Set G) : W i ∈ 𝓝 (1 : G) := by
    unfold W
    split
    · assumption
    · exact univ_mem
  choose Q h1 hs n hn hbad using fun i ↦ h (i.1 + 1) (Nat.succ_pos _) _ (hW i)
  have hsmall (V : Set G) (hv : V ∈ 𝓝 (1 : G)) : ∀ᶠ i in u, Q i ⊆ V := by
    have hev : ∀ᶠ S in L, S ∈ 𝓝 (1 : G) ∧ S ⊆ V := by
      unfold L
      rw [eventually_inf_principal]
      exact eventually_smallSets.mpr ⟨V, hv, fun _ h h' ↦ ⟨h', h⟩⟩
    filter_upwards [(tendsto_snd.mono_left (Ultrafilter.of_le _)).eventually hev] with i hi
    apply (hs i).trans
    unfold W
    rw [ite_eq_left hi.1]
    exact hi.2
  have hmul (m : ℕ) : ∀ᶠ i in u, Q i ^ (m * n i) ⊆ K := by
    filter_upwards [(tendsto_fst.mono_left (Ultrafilter.of_le _)).eventually
      (eventually_ge_atTop m)] with i hi
    exact (pow_subset_pow_right (h1 i)
      (Nat.mul_le_mul_right (n i) (hi.trans (Nat.le_succ _)))).trans (hn i)
  obtain ⟨i, hi⟩ := (short_words ht u Q h1 hsmall n hc hmul U hU).exists
  exact hbad i hi

/-- In the absence of nontrivial connected compact subgroups, the escape times of
small generating sets from two fixed neighbourhoods have a uniformly bounded ratio. -/
public theorem escape_bound
    (ht : ∀ H : Subgroup G, IsCompact (H : Set G) → TotallyDisconnectedSpace H)
    {K U : Set G} (hc : IsCompact K) (hU : U ∈ 𝓝 (1 : G)) :
    ∃ m : ℕ, 0 < m ∧ ∃ V ∈ 𝓝 (1 : G), ∀ Q : Set G, 1 ∈ Q → Q ⊆ V →
      ∀ n : ℕ, Q ^ (m * n) ⊆ K → Q ^ n ⊆ U := by
  exact escape_bound_in (fun H hH _ ↦ ht H hH) hc hU

/-- Sufficiently small subgroups together generate a relatively compact subgroup
when every compact subgroup is totally disconnected. -/
public theorem trap_subgroups
    (ht : ∀ H : Subgroup G, IsCompact (H : Set G) → TotallyDisconnectedSpace H)
    {B : Set G} (hc : IsCompact B) (hb : B ∈ 𝓝 (1 : G)) :
    ∃ V ∈ 𝓝 (1 : G), ∀ Q : Set G, 1 ∈ Q → (∀ q ∈ Q, q⁻¹ ∈ Q) →
      (∀ q ∈ Q, ∀ j : ℕ, q ^ j ∈ V) → (Subgroup.closure Q : Set G) ⊆ B := by
  obtain ⟨K, hK, _, htrap⟩ := finite_trapping B hc hb
  obtain ⟨m, _, W, hw, hbound⟩ := escape_bound ht hK hb
  obtain ⟨V, hv, hs⟩ := htrap (m * 2)
  refine ⟨V ∩ W ∩ B, inter_mem (inter_mem hv hw) hb, fun Q hQ hsym hsmall ↦ ?_⟩
  have hsub : Q ⊆ V ∩ W ∩ B := fun q hq ↦ by
    simpa only [pow_one] using hsmall q hq 1
  have hlong (n : ℕ) : Q ^ (n + 1) ⊆ B := by
    induction n with
    | zero =>
      rw [zero_add, pow_one]
      exact hsub.trans inter_subset_right
    | succ n ih =>
      apply hbound Q hQ (hsub.trans (inter_subset_left.trans inter_subset_right))
      have hle : m * (n + 1 + 1) ≤ m * 2 * (n + 1) := by
        rw [mul_assoc]
        exact Nat.mul_le_mul_left m (by omega)
      exact (pow_subset_pow_right hQ hle).trans
        (hs Q hQ hsym (fun q hq j ↦ (hsmall q hq j).1.1) _ ih)
  intro x hx
  have hp : ∃ n : ℕ, x ∈ Q ^ n := by
    induction hx using Subgroup.closure_induction'' with
    | mem y hy => exact ⟨1, by rwa [pow_one]⟩
    | inv_mem y hy => exact ⟨1, by rw [pow_one]; exact hsym y hy⟩
    | one => exact ⟨0, one_mem_pow hQ⟩
    | mul a b _ _ ha hb =>
      obtain ⟨r, hr⟩ := ha
      obtain ⟨s, hs⟩ := hb
      exact ⟨r + s, by rw [pow_add]; exact mul_mem_mul hr hs⟩
  obtain ⟨n, hn⟩ := hp
  exact hlong n (pow_subset_pow_right hQ (Nat.le_succ n) hn)

/-- If the compact subgroups are totally disconnected but the group is not, powers
of arbitrarily small elements escape a fixed identity neighbourhood. -/
public theorem exists_escaping_powers
    (ht : ∀ H : Subgroup G, IsCompact (H : Set G) → TotallyDisconnectedSpace H)
    (hnt : ¬TotallyDisconnectedSpace G) :
    ∃ V ∈ 𝓝 (1 : G), ∀ W ∈ 𝓝 (1 : G), ∃ x ∈ W, ∃ j : ℕ, x ^ j ∉ V := by
  obtain ⟨B, hc, hb⟩ := exists_compact_mem_nhds (1 : G)
  obtain ⟨V, hv, h⟩ := trap_subgroups ht hc hb
  refine ⟨V, hv, fun W hw ↦ ?_⟩
  by_contra! hn
  let Q := W ∩ W⁻¹
  have hQ : Q ∈ 𝓝 (1 : G) := inter_mem hw (inv_mem_nhds_one G hw)
  have hsym (q) (hq : q ∈ Q) : q⁻¹ ∈ Q := ⟨hq.2, inv_mem_inv.mpr hq.1⟩
  let H := (Subgroup.closure Q).topologicalClosure
  have hH : IsCompact (H : Set G) := hc.of_isClosed_subset
    (Subgroup.isClosed_topologicalClosure _) (closure_minimal
      (h Q (mem_of_mem_nhds hQ) hsym fun q hq ↦ hn q hq.1) hc.isClosed)
  have hh : IsClopen (H : Set G) :=
    ⟨hH.isClosed, H.isOpen_of_mem_nhds <| mem_of_superset hQ fun _ hq ↦
      Subgroup.le_topologicalClosure _ (Subgroup.subset_closure hq)⟩
  apply hnt
  apply totallyDisconnectedSpace_iff_connectedComponent_one.mpr
  apply eq_singleton_iff_unique_mem.mpr
  refine ⟨mem_connectedComponent, fun y hy ↦ ?_⟩
  exact totallyDisconnectedSpace_subtype_iff.mp (ht H hH) _
    (hh.connectedComponent_subset H.one_mem) isPreconnected_connectedComponent
    hy mem_connectedComponent

end TopologyByExample.LocalGroup
