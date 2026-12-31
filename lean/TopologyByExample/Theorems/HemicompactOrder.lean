/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.OrderExtra

/-!
# Hemicompact GO-spaces

At a point with no compact neighbourhood we would be able to choose a
convergent sequence escaping a given increasing cofinal family of compact
sets. The limit may be a different point in a compact set cofinal on one
side of the original point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Filter Set Topology

namespace TopologyByExample.GeneralizedOrderedSpace

open CompactTests

variable {X : Type*} [TopologicalSpace X]

section Order

variable [LinearOrder X]

/-- Every point has a neighbourhood base of convex sets. -/
private def ConvexBase (X : Type*) [TopologicalSpace X] [LinearOrder X] : Prop :=
  ∀ x : X, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, OrdConnected V ∧ V ⊆ U

private theorem interlaced (cv : ConvexBase X) {a u : ℕ → X} (hm : Monotone a)
    (h : ∀ n, a n < u n ∧ u n < a (n + 1)) {p : X} (hp : MapClusterPt p atTop a) :
    Tendsto u atTop (𝓝 p) := by
  intro U hu
  obtain ⟨V, hv, hc, hs⟩ := cv p U hu
  have hf := mapClusterPt_iff_frequently.mp hp V hv
  obtain ⟨N, hN⟩ := hf.exists
  refine mem_map.mpr (mem_of_superset (Ici_mem_atTop N) ?_)
  intro n hn
  obtain ⟨j, hj, hj'⟩ := frequently_atTop.mp hf (n + 1)
  exact hs (hc.out hN hj' ⟨(hm hn).trans (h n).1.le, (h n).2.le.trans (hm hj)⟩)

private theorem left_side [T1Space X] (cv : ConvexBase X) (x : X) {K : ℕ → Set X}
    (hk : ∀ n, IsCompact (K n)) (hm : Monotone K) (hc : ∀ C, IsCompact C → ∃ n, C ⊆ K n) :
    ∃ n, ∃ U ∈ 𝓝 x, ∀ y ∈ U, y < x → y ∈ K n := by
  classical
  by_contra! hb
  have step (n : ℕ) {z : X} (hz : z < x) : ∃ y, z < y ∧ y < x ∧ y ∉ K n := by
    obtain ⟨V, hv, hv', hs⟩ := cv x {z}ᶜ (isClosed_singleton.isOpen_compl.mem_nhds hz.ne')
    obtain ⟨y, hy, hyx, hyK⟩ := hb n V hv
    exact ⟨y, lt_of_not_ge fun hyz ↦ hs (hv'.out hy (mem_of_mem_nhds hv) ⟨hyz, hz.le⟩) rfl,
      hyx, hyK⟩
  have impossible {u : ℕ → X} {p : X} (h : ∀ n, u n ∉ K n) (ht : Tendsto u atTop (𝓝 p)) :
      False := by
    obtain ⟨n, hn⟩ := hc _ ht.isCompact_insert_range
    exact h n (hn (.inr (mem_range_self n)))
  by_cases co : ∃ i, ∀ z : X, z < x → ∃ w ∈ K i, z < w ∧ w < x
  · obtain ⟨i, hco⟩ := co
    let L := K i ∩ Iio x
    obtain ⟨z, -, hz, -⟩ := hb 0 univ univ_mem
    obtain ⟨a, ha, -, hax⟩ := hco z hz
    have next_step (n : ℕ) (b : L) : ∃ c : L, ∃ y : X, b.val < y ∧ y < c.val ∧ y ∉ K n := by
      obtain ⟨y, hby, hy, hyK⟩ := step n b.property.2
      obtain ⟨w, hw, hyw, hwx⟩ := hco y hy
      exact ⟨⟨w, hw, hwx⟩, y, hby, hyw, hyK⟩
    choose c y hy hy' hyK using next_step
    let f : ℕ → L := Nat.rec (motive := fun _ ↦ L) ⟨a, ha, hax⟩ c
    let v n := (f n).val
    let u n := y n (f n)
    have hbet (n) : v n < u n ∧ u n < v (n + 1) := ⟨hy n (f n), hy' n (f n)⟩
    have hmono : StrictMono v := strictMono_nat_of_lt_succ fun n ↦ (hbet n).1.trans (hbet n).2
    obtain ⟨p, -, hp⟩ := (hk i).exists_mapClusterPt (f := atTop) (u := v)
      (le_principal_iff.mpr (mem_map.mpr (Eventually.of_forall fun n ↦ (f n).property.1)))
    exact impossible (u := u) (fun n ↦ hyK n (f n)) (interlaced cv hmono.monotone hbet hp)
  push Not at co
  choose b hb' hb'' using co
  choose u hu hu' huK using fun n ↦ step n (hb' n)
  apply impossible (p := x) huK
  intro U hU
  obtain ⟨V, hv, hconv, hsub⟩ := cv x U hU
  obtain ⟨v, hvV, hvx, -⟩ := hb 0 V hv
  obtain ⟨N, hN⟩ := hc {v} isCompact_singleton
  refine mem_map.mpr (mem_of_superset (Ici_mem_atTop N) ?_)
  intro n hn
  have hvb : v ≤ b n := le_of_not_gt fun h ↦ hvx.not_ge (hb'' n v (hm hn (hN rfl)) h)
  exact hsub (hconv.out hvV (mem_of_mem_nhds hv) ⟨hvb.trans (hu n).le, (hu' n).le⟩)

end Order

/-- Hemicompactness implies local compactness in a GO-space. -/
theorem locallyCompact_of_hemicompact [g : GeneralizedOrderedSpace X] [h : Hemicompact X] :
    LocallyCompactSpace X := by
  have : T2Space X := t2_of_go
  obtain ⟨o, cv⟩ := g.out
  obtain ⟨C, hC, hco⟩ := h.out
  let K (n : ℕ) := ⋃ i ≤ n, C i
  have hk (n) : IsCompact (K n) := (finite_le_nat n).isCompact_biUnion fun i _ ↦ hC i
  have hm : Monotone K := by
    intro i j hij z hz
    obtain ⟨n, hn, hz⟩ := mem_iUnion₂.mp hz
    exact mem_iUnion₂.mpr ⟨n, hn.trans hij, hz⟩
  have hc : ∀ A, IsCompact A → ∃ n, A ⊆ K n := by
    intro A ha
    obtain ⟨n, hn⟩ := hco A ha
    exact ⟨n, fun _ hh ↦ mem_iUnion₂.mpr ⟨n, le_rfl, hn hh⟩⟩
  have : T1Space Xᵒᵈ := inferInstanceAs (T1Space X)
  have cv' : ConvexBase Xᵒᵈ := by
    intro x U hu
    obtain ⟨V, hv, hc, hs⟩ := cv x U hu
    exact ⟨V, hv, hc.dual, hs⟩
  have : WeaklyLocallyCompactSpace X := by
    constructor
    intro x
    obtain ⟨i, U, hU, hL⟩ := left_side cv x hk hm hc
    obtain ⟨j, V, hV, hR⟩ := left_side (X := Xᵒᵈ) cv' x (K := K) hk hm hc
    refine ⟨insert x (K i ∪ K j), ((hk i).union (hk j)).insert _,
      mem_of_superset (inter_mem hU hV) ?_⟩
    intro y hy
    rcases lt_trichotomy y x with h | h | h
    · exact Or.inr (Or.inl (hL y hy.1 h))
    · exact Or.inl h
    · exact Or.inr (Or.inr (hR y hy.2 h))
  infer_instance

end TopologyByExample.GeneralizedOrderedSpace

end
