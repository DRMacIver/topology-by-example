/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.CompactTests
public import Mathlib.Data.Nat.Pairing

/-!
# Products with a first countable factor and products of hemicompact spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ProductSelections

noncomputable section

open CompactTests CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Allocate infinitely many rows to each neighbourhood of the second coordinate.
The argument works with finite sets and with singletons. -/
theorem fan {r : Size} (hx : FanTightness r X) [FirstCountableTopology Y] :
    FanTightness r (X × Y) := by
  constructor
  rintro ⟨x,y⟩ S hs
  obtain ⟨V, hv⟩ := (𝓝 y).exists_antitone_basis
  let B (i j : ℕ) := {u : X | ∃ v ∈ V i, (u,v) ∈ S (Nat.pair i j)}
  have hb (i j) : x ∈ closure (B i j) := by
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    obtain ⟨⟨u,v⟩, ⟨hu',hv'⟩, h⟩ := mem_closure_iff_nhds.mp (hs (Nat.pair i j)) _
      (mem_nhds_prod_iff.mpr ⟨U, hu, V i, hv.mem _, Subset.rfl⟩)
    exact ⟨u, hu', v, hv', h⟩
  choose T ht hr hc using fun i ↦ hx.out x _ (hb i)
  choose w hw hw' using fun i j (u : T i j) ↦ ht i j u.property
  let pick (i j : ℕ) := fun u : T i j ↦ (u.val, w i j u)
  let A (n : ℕ) := range (pick n.unpair.1 n.unpair.2)
  refine ⟨A, ?_, fun n ↦ Size.allows_range (hr _ _) _, ?_⟩
  · rintro n _ ⟨u, rfl⟩
    simpa only [Nat.pair_unpair] using hw' n.unpair.1 n.unpair.2 u
  refine mem_closure_iff.mpr fun W ho hxy ↦ ?_
  obtain ⟨U,Z,hu,hz,hxu,hyz,hsub⟩ := isOpen_prod_iff.mp ho x y hxy
  obtain ⟨i,hi⟩ := hv.mem_iff.mp (hz.mem_nhds hyz)
  obtain ⟨u,hu',ht'⟩ := mem_closure_iff.mp (hc i) U hu hxu
  obtain ⟨j,hj⟩ := mem_iUnion.mp ht'
  let t : T i j := ⟨u,hj⟩
  refine ⟨pick i j t, hsub ⟨hu', hi (hw _ _ t)⟩, mem_iUnion.mpr ⟨Nat.pair i j, ?_⟩⟩
  unfold A
  rw [Nat.unpair_pair]
  exact mem_range_self t

/-- The first countable factor may come first. -/
theorem fan_left {r : Size} [FirstCountableTopology X] (hy : FanTightness r Y) :
    FanTightness r (X × Y) :=
  FanTightness.of_isEmbedding (Homeomorph.prodComm X Y).isEmbedding (fan hy)

/-- Rectangles formed from cofinal compact families are cofinal. -/
theorem hemi [h : Hemicompact X] [h' : Hemicompact Y] : Hemicompact (X × Y) := by
  obtain ⟨K, hk, hk'⟩ := h.out
  obtain ⟨L, hl, hl'⟩ := h'.out
  refine ⟨fun n ↦ K n.unpair.1 ×ˢ L n.unpair.2, fun n ↦ (hk _).prod (hl _), fun A ha ↦ ?_⟩
  obtain ⟨i, hi⟩ := hk' _ (ha.image continuous_fst)
  obtain ⟨j, hj⟩ := hl' _ (ha.image continuous_snd)
  refine ⟨Nat.pair i j, ?_⟩
  simp only [Nat.unpair_pair]
  exact fun _ h ↦ ⟨hi (mem_image_of_mem _ h), hj (mem_image_of_mem _ h)⟩

/-- Hemicompactness passes to retracts. -/
theorem retract [h : Hemicompact X] {i : Y → X} {p : X → Y}
    (hi : Continuous i) (hp : Continuous p) (e : Function.LeftInverse p i) :
    Hemicompact Y := by
  obtain ⟨K, hk, hk'⟩ := h.out
  refine ⟨fun n ↦ p '' K n, fun n ↦ (hk n).image hp, fun A ha ↦ ?_⟩
  obtain ⟨n, hn⟩ := hk' _ (ha.image hi)
  exact ⟨n, fun y hy ↦ ⟨i y, hn (mem_image_of_mem _ hy), e y⟩⟩

/-- A nonempty product is hemicompact exactly when both factors are. -/
theorem hemi_iff [Nonempty X] [Nonempty Y] :
    Hemicompact (X × Y) ↔ Hemicompact X ∧ Hemicompact Y := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  refine ⟨fun _ ↦ ⟨?_, ?_⟩, fun ⟨_, _⟩ ↦ hemi⟩
  · exact retract (continuous_id.prodMk (continuous_const (y := y))) continuous_fst (fun _ ↦ rfl)
  · exact retract ((continuous_const (y := x)).prodMk continuous_id) continuous_snd (fun _ ↦ rfl)

end

end TopologyByExample.ProductSelections
