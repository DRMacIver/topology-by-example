/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakFiniteLimits
public import TopologyByExample.Theorems.DomainTheoryProperties
import all TopologyByExample.Theorems.WeakBaseLimits
import all TopologyByExample.Theorems.AlphaNetworkLimits

/-!
# Weak bases with saturated members

Passing to saturations makes the weak neighbourhoods see the limits
of constant sequences. A second condition on infinite converging sets
then makes them absorb every converging sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.WeakLimits

variable {X : Type*} [TopologicalSpace X]

/-- Each infinite set converging to a point outside the closures of its
singletons has a thinning for which a neighbourhood of the point avoids
every other limit of any infinite subset. -/
@[expose] def IsolatesLimits (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (x : X) (S : Set X), S.Infinite → Alpha.Converges x S →
    Disjoint S (saturation {x}) →
    ∃ T ⊆ S, T.Infinite ∧ ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
      ∀ y ∈ U, ∀ V ⊆ T, V.Infinite → Alpha.Converges y V → y = x

variable {B : X → ℕ → Set X} (ha : ∀ x, Antitone (B x))
  (ho : ∀ U : Set X, IsOpen U ↔ ∀ x ∈ U, ∃ n, B x n ⊆ U)


include ha ho in
private theorem hit_sat {x : X} {T U : Set X} (hs : T.Infinite) (hc : Alpha.Converges x T)
    (hd : Disjoint T (saturation {x})) (hu : IsOpen U) (hx : x ∈ U)
    (hi : ∀ y ∈ U, ∀ V ⊆ T, V.Infinite → Alpha.Converges y V → y = x)
    (k : ℕ) : (T ∩ saturation (B x k)).Nonempty := by
  let D := ⋃ z ∈ T, closure ({z} : Set X)
  have hxd : x ∉ D := by
    intro h
    obtain ⟨z, hz, hzx⟩ := mem_iUnion₂.mp h
    exact disjoint_left.mp hd hz (mem_saturation_iff.mpr ⟨x, rfl, hzx⟩)
  have hn : ¬ IsOpen (U \ D) := by
    intro ho'
    exact hs ((hc _ (ho'.mem_nhds ⟨hx, hxd⟩)).subset
      fun z hz ↦ ⟨hz, fun h ↦ h.2 (mem_iUnion₂.mpr ⟨z, hz, subset_closure rfl⟩)⟩)
  rw [ho] at hn
  push Not at hn
  obtain ⟨y, hy, hb⟩ := hn
  obtain ⟨m, hm⟩ := (ho U).mp hu y hy.1
  have hit (n : ℕ) : ∃ z ∈ T, z ∈ saturation (B y n) := by
    obtain ⟨p, hp, hp'⟩ := not_subset.mp (hb (max m n))
    have hpd : p ∈ D := by_contra fun h ↦ hp' ⟨hm (ha y (le_max_left ..) hp), h⟩
    obtain ⟨z, hz, h⟩ := mem_iUnion₂.mp hpd
    exact ⟨z, hz, mem_saturation_iff.mpr ⟨p, ha y (le_max_right ..) hp, h⟩⟩
  choose z hz hz' using hit
  have ht : Tendsto z atTop (𝓝 y) := by
    apply tendsto_nhds.mpr
    intro V hv hyv
    obtain ⟨i, h⟩ := (ho V).mp hv y hyv
    exact (eventually_ge_atTop i).mono fun n hn ↦
      mem_sInter.mp (hz' n) _ ⟨hv, (ha y hn).trans h⟩
  have hin : (range z).Infinite := by
    intro hf
    have hcl : IsClosed (⋃ p ∈ range z, closure ({p} : Set X)) :=
      hf.isClosed_biUnion fun _ _ ↦ isClosed_closure
    obtain ⟨p, hp, hpy⟩ := mem_iUnion₂.mp (hcl.mem_of_tendsto ht
      (Eventually.of_forall fun n ↦ mem_iUnion₂.mpr
        ⟨z n, mem_range_self n, subset_closure rfl⟩))
    exact hy.2 (mem_iUnion₂.mpr ⟨p, range_subset_iff.mpr hz hp, hpy⟩)
  obtain rfl := hi y hy.1 (range z) (range_subset_iff.mpr hz) hin (range_converges ht)
  exact ⟨z k, hz k, hz' k⟩

private theorem sat_mono {S T : Set X} (h : S ⊆ T) : saturation S ⊆ saturation T := by
  intro z hz
  obtain ⟨x, hx, he⟩ := mem_saturation_iff.mp hz
  exact mem_saturation_iff.mpr ⟨x, h hx, he⟩

variable (hr : ∀ x n, x ∈ B x n)

include ha ho hr in
private theorem sat_absorbs (h : IsolatesLimits X) :
    Absorbs (fun x n ↦ saturation (B x n)) := by
  intro x S hs k
  by_contra hin
  let A := S \ saturation (B x k)
  have hd : Disjoint A (saturation {x}) :=
    disjoint_left.mpr fun _ hz he ↦ hz.2 (sat_mono (singleton_subset_iff.mpr (hr x k)) he)
  obtain ⟨T, hT, hi, U, hu, hx, hl⟩ := h x A hin
    (fun V hv ↦ (hs V hv).subset (sdiff_subset_sdiff_left sdiff_subset)) hd
  obtain ⟨z, hz, he⟩ := hit_sat ha ho hi
    (fun V hv ↦ (hs V hv).subset (sdiff_subset_sdiff_left (hT.trans sdiff_subset)))
    (hd.mono_left hT) hu hx hl k
  exact (hT hz).2 he

variable [RadialMore.Weak X]

/-- Saturated weak neighbourhoods suffice for almost containing every row. -/
theorem IsolatesLimits.alpha (h : IsolatesLimits X) : Alpha.Space .one X := by
  obtain ⟨D, hd, hm, he⟩ := RadialMore.Weak.out (X := X)
  refine alpha_of_absorbs (fun x _ _ hn ↦ sat_mono (hm x hn)) ?_
    (sat_absorbs hm he hd h)
  intro x U hu hx
  obtain ⟨k, hk⟩ := (he U).mp hu x hx
  exact ⟨k, sInter_subset_of_mem ⟨hu, hk⟩⟩

/-- Under Fréchet selection these saturations are genuine neighbourhoods. -/
theorem IsolatesLimits.first [FrechetUrysohnSpace X] (h : IsolatesLimits X) :
    FirstCountableTopology X := by
  obtain ⟨D, hd, hm, he⟩ := RadialMore.Weak.out (X := X)
  have hb (x : X) (n : ℕ) : saturation (D x n) ∈ 𝓝 x := by
    by_contra hn
    have hcl : x ∈ closure (saturation (D x n))ᶜ := by
      rwa [closure_compl, mem_compl_iff, mem_interior_iff_mem_nhds]
    obtain ⟨f, hf, ht⟩ := mem_closure_iff_seq_limit.mp hcl
    obtain ⟨i, hi⟩ := SigmaLocallyFiniteKNetwork.Absorbs.meets
      (x := x) (V := saturation (D x n))
      ⟨sat_mono (singleton_subset_iff.mpr (hd x n)),
        fun _ hc ↦ sat_absorbs hm he hd h hc n⟩ ht
    exact hf i hi
  constructor
  intro x
  have H : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ saturation (D x n)) := by
    refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
    · obtain ⟨V, hs, hv, hx⟩ := mem_nhds_iff.mp hu
      obtain ⟨n, hn⟩ := (he V).mp hv x hx
      exact ⟨n, trivial,
        (show saturation (D x n) ⊆ V from sInter_subset_of_mem ⟨hv, hn⟩).trans hs⟩
    exact fun ⟨n, _, hn⟩ ↦ mem_of_superset (hb x n) hn
  exact H.isCountablyGenerated

end TopologyByExample.WeakLimits
