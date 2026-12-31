/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoGroupTopology
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.FrechetAlpha

/-!
# A countable Fréchet Boolean group with α₃ and without α₂ under 𝔭 = 𝔠

The chosen triangle converges by columns for arrays with a common row
limit. For an iterated limit, subtracting the individual row limits
gives the Ramsey property. The basis rows converge to zero but no set
converging to zero meets them all.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.RamseyGroup

variable (h : CardinalCharacteristics.pseudoIntersectionNumber = Cardinal.continuum)

/-- The underlying space admits the required group operations. -/
theorem group : AdmitsTopologicalGroupStructure (Carrier h) :=
  PolishSpaces.admitsTopologicalGroupStructure_of_addGroup

/-- A selected column agrees character by character with the individual
limits of every selected earlier row. -/
theorem selection (s : ℕ → ℕ → Carrier h) (y : ℕ → Carrier h)
    (hs : ∀ i, Tendsto (s i) atTop (𝓝 (y i))) :
    ∃ M : Set ℕ, M.Infinite ∧ ∀ c ∈ characters h, ∀ᶠ j in atTop,
      j ∈ M → ∀ i ∈ M, i < j → c (vec h (s i j)) = c (vec h (y i)) := by
  let x (i j) := vec h (s i j) - vec h (y i)
  have hx (c) (hc : c ∈ characters h) (i) : ∀ᶠ j in atTop, c (x i j) = 0 := by
    filter_upwards [(tends h).mp (hs i) c hc] with j hj
    dsimp only [x]
    rw [map_sub, hj, sub_self]
  obtain ⟨M, hm, hc⟩ := (spec h).triangle x hx
  refine ⟨M, hm, fun c he ↦ ?_⟩
  filter_upwards [hc c he] with j hj
  intro h' i hi hij
  exact sub_eq_zero.mp ((map_sub c _ _).symm.trans (hj h' i hi hij))

/-- The Ramsey conclusion for arbitrary iterated limits. -/
theorem ramsey (z : Carrier h) (s : ℕ → ℕ → Carrier h) (y : ℕ → Carrier h)
    (hs : ∀ i, Tendsto (s i) atTop (𝓝 (y i))) (hy : Tendsto y atTop (𝓝 z)) :
    ∃ M : Set ℕ, M.Infinite ∧ ∀ U ∈ 𝓝 z, ∃ k : ℕ,
      ∀ i ∈ M, ∀ j ∈ M, k < i → i < j → s i j ∈ U := by
  obtain ⟨M, hm, he⟩ := selection h s y hs
  refine ⟨M, hm, fun U hu ↦ ?_⟩
  obtain ⟨S, hs, hf, ha⟩ := basic h hu
  obtain ⟨a, ha'⟩ := eventually_atTop.1 ((eventually_all_finite hf).mpr
    fun c hc ↦ he c (hs hc))
  obtain ⟨b, hb⟩ := eventually_atTop.1 ((eventually_all_finite hf).mpr
    fun c hc ↦ (tends h).mp hy c (hs hc))
  refine ⟨max a b, fun i hi j hj hki hij ↦ ha _ fun c hc ↦ ?_⟩
  exact (ha' j ((le_max_left _ _).trans (hki.trans hij).le) c hc hj i hi hij).trans
    (hb i ((le_max_right _ _).trans hki.le) c hc)

/-- For converging sets the triangular range catches infinitely many
points of every selected row. -/
theorem alpha_three : Alpha.Space .three (Carrier h) := by
  refine ⟨fun z S hs _ ↦ ?_⟩
  choose s hi hm ht using fun i ↦ Alpha.tendsto_of_infinite (hs i).2.2 (hs i).2.1
  obtain ⟨M, hM, he⟩ := selection h s (fun _ ↦ z) ht
  let A := ⋃ i ∈ M, s i '' (M \ Iic i)
  have hit (i) (h : i ∈ M) : (S i ∩ A).Infinite := by
    refine ((hM.sdiff (finite_Iic i)).image (hi i).injOn).mono ?_
    rintro _ ⟨j, hj, rfl⟩
    exact ⟨hm i j, mem_iUnion₂.mpr ⟨i, h, j, hj, rfl⟩⟩
  obtain ⟨i, h'⟩ := hM.nonempty
  refine ⟨A, ?_, to_countable A, (hit i h').mono inter_subset_right, ?_, hM.mono hit⟩
  · intro v hv
    obtain ⟨i, -, j, -, rfl⟩ := mem_iUnion₂.mp hv
    exact mem_iUnion.mpr ⟨i, hm i j⟩
  intro U hu
  obtain ⟨K, hk, hf, ha⟩ := basic h hu
  obtain ⟨b, hb⟩ := eventually_atTop.1 ((eventually_all_finite hf).mpr
    fun c hc ↦ he c (hk hc))
  refine ((finite_Iic b).biUnion fun i _ ↦ (finite_Iic b).image (s i)).subset ?_
  intro v hv
  obtain ⟨i, hmi, j, hj, rfl⟩ := mem_iUnion₂.mp hv.1
  have hij : i < j := lt_of_not_ge hj.2
  have hlt : j < b := lt_of_not_ge fun h' ↦ hv.2 (ha _ fun c hc ↦ hb j h' c hc hj.1 i hmi hij)
  exact mem_iUnion₂.mpr ⟨i, (hij.trans hlt).le, j, hlt.le, rfl⟩

/-- The countably many basis rows in the topological group. -/
def spike (i j : ℕ) : Carrier h := (vec h).symm (e (i, j))

theorem spike_injective (i : ℕ) : Injective (spike h i) :=
  fun _ _ he ↦ (Prod.mk.inj (e_injective ((vec h).symm.injective he))).2

theorem spike_tends (i : ℕ) : Tendsto (spike h i) atTop (𝓝 0) := by
  refine (tends h).mpr fun c hc ↦ ?_
  have hi : Injective (fun j ↦ e (i, j)) :=
    fun _ _ he ↦ (Prod.mk.inj (e_injective he)).2
  rw [← Nat.cofinite_eq_atTop, map_zero, map_zero]
  refine mem_cofinite.mpr ((((spec h).rows i c hc).preimage hi.injOn).subset fun j hj ↦ ?_)
  exact ⟨mem_range_self _, hj⟩

/-- Any set converging cofinitely to zero misses some whole basis row. -/
theorem misses (A : Set (Carrier h)) (ha : Converges 0 A) :
    ∃ n, Disjoint A (range (spike h n)) := by
  have hn (c) (hc : c ∈ characters h) : Null c (vec h '' A) := by
    have he := ha _ (agreement h 0 (singleton_subset_iff.mpr hc) (finite_singleton c))
    refine (he.image (vec h)).subset ?_
    rintro _ ⟨⟨x, hx, rfl⟩, h'⟩
    refine ⟨x, ⟨hx, fun hm ↦ h' ?_⟩, rfl⟩
    have hz := hm c (mem_singleton _)
    rwa [map_zero, map_zero] at hz
  obtain ⟨n, hn⟩ := (spec h).misses _ hn
  refine ⟨n, disjoint_left.mpr ?_⟩
  rintro _ hx ⟨k, rfl⟩
  exact disjoint_left.mp hn (mem_image_of_mem _ hx) (mem_range_self k)

/-- No sequence tending to zero can meet all of the basis rows. -/
theorem misses_sequence {v : ℕ → Carrier h} (hv : Tendsto v atTop (𝓝 0)) :
    ∃ n, Disjoint (range v) (range (spike h n)) :=
  misses h _ (converges_range hv)

/-- The basis rows witness failure of α₂. -/
theorem not_alpha_two : ¬Alpha.Space .two (Carrier h) := by
  intro ha
  obtain ⟨A, -, -, -, hc, hh⟩ := ha.out 0 (fun n ↦ range (spike h n))
    (fun n ↦ ⟨countable_range _, infinite_range_of_injective (spike_injective h n),
      converges_range (spike_tends h n)⟩) (by simp)
  obtain ⟨n, hn⟩ := misses h A hc
  obtain ⟨v, hv, hv'⟩ := (hh n).nonempty
  exact disjoint_left.mp hn hv' hv

end TopologyByExample.Alpha.RamseyGroup
