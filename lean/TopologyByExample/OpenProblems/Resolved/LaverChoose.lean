/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LaverLarge
import all TopologyByExample.Theorems.HurewiczGroupable

/-!
# Large covers with τ-groupable subcovers and the Hurewicz property

Assume the Laver principles, and let every open large cover of a separable metrizable space contain
a τ-groupable open cover. Then the space is a Hurewicz space. For a descending sequence of
increasing open covers, controlled by continuous functions `φ n`, let `G` be the largest open set
on which the covers are bounded. If `G` is not everything, then the sets `G ∪ {x | |φ n x - k| <
1}` form a large cover, and in a τ-groupable subcover each point outside `G` is covered soon enough
by a set from a late row.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.LaverChains

open Alpha SelectionPrinciples

variable {X : Type} [TopologicalSpace X]

/-- Under the Laver principles, countable open covers of a second countable paracompact normal space
in which open large covers have τ-groupable subcovers are bounded. -/
theorem boundedCovers_of_choose_tauGroupable [NormalSpace X] [ParacompactSpace X]
    [SecondCountableTopology X] (hp : LaverPrinciples)
    (h : ∀ 𝒰 ∈ SpmAndArxivSurveys.largeCovers X,
      ∃ 𝒱 ⊆ 𝒰, 𝒱 ∈ SpmAndArxivSurveys.openTauGroupableCovers X) : BoundedCovers X := by
  classical
  refine boundedCovers_of_descending fun W hW ↦ ?_
  suffices hs : BoundedOn W univ from hs.imp fun b hb x ↦ hb x trivial
  let S : Set (Set X) := {V | IsOpen V ∧ BoundedOn W V}
  let G : Set X := ⋃₀ S
  have hGo : IsOpen G := isOpen_sUnion fun V hV ↦ hV.1
  have hGb : BoundedOn W G := by
    obtain ⟨T, hTc, hTS, hT⟩ := TopologicalSpace.isOpen_sUnion_countable S fun V hV ↦ hV.1
    rw [show G = ⋃₀ T from hT.symm]
    exact hW.boundedOn_sUnion hTc fun B hB ↦ (hTS hB).2
  suffices hs : BoundedOn W Gᶜ by
    rw [← union_compl_self G]
    exact hW.boundedOn_union hGb hs
  by_contra hG
  obtain ⟨N, hN⟩ : ∃ N, ∀ k, ¬ Gᶜ ⊆ W N k := by
    by_contra! hc
    choose b hb using hc
    exact hG ⟨b, fun x hx ↦ Eventually.of_forall fun n ↦ hb n hx⟩
  choose φ hφ using hW.exists_height
  have hφW {n k : ℕ} {x : X} (hx : |φ n x - k| < 1) : x ∈ W n (k + 1) := by
    refine (hφ n x).2 (k + 1) ?_
    have := (abs_lt.mp hx).2
    push_cast
    linarith
  let E (n k : ℕ) : Set X := G ∪ {x | |φ (N + n) x - k| < 1}
  have hEo (n k) : IsOpen (E n k) :=
    hGo.union (isOpen_lt ((φ _).continuous.sub continuous_const).abs continuous_const)
  have hEu (n k) : E n k ≠ univ := by
    intro hu
    refine hN (k + 1) fun x hx ↦ ?_
    have hxE : x ∈ E n k := hu ▸ mem_univ x
    exact hW.anti _ (Nat.le_add_right N n) (hφW (hxE.resolve_left hx))
  have hEx (n : ℕ) (x : X) : x ∈ E n ⌊φ (N + n) x⌋₊ := by
    have h1 := Nat.floor_le (hφ (N + n) x).1
    have h2 := Nat.lt_floor_add_one (φ (N + n) x)
    have h3 : |φ (N + n) x - (⌊φ (N + n) x⌋₊ : ℝ)| < 1 := abs_lt.mpr ⟨by linarith, by linarith⟩
    exact Or.inr h3
  let 𝒰 : Set (Set X) := {U | ∃ n k, U = E n k}
  -- every point outside `G` lies in infinitely many members
  have hinf (x : X) (hx : x ∉ G) : {U ∈ 𝒰 | x ∈ U}.Infinite := by
    intro hf
    obtain ⟨U, hU, hUi⟩ : ∃ U ∈ {U ∈ 𝒰 | x ∈ U}, {n | E n ⌊φ (N + n) x⌋₊ = U}.Infinite := by
      by_contra! hc
      refine infinite_univ ((hf.biUnion fun U hU ↦ hc U hU).subset fun n _ ↦ ?_)
      exact mem_iUnion₂.mpr ⟨E n ⌊φ (N + n) x⌋₊, ⟨⟨n, _, rfl⟩, hEx n x⟩, rfl⟩
    refine hx (mem_sUnion.mpr ⟨U, ⟨?_, ?_⟩, hU.2⟩)
    · obtain ⟨n, k, rfl⟩ := hU.1
      exact hEo n k
    · choose ν hν hν' using hUi.exists_gt
      have h1 : BoundedOn W (U \ G) := by
        refine ⟨fun m ↦ ⌊φ (N + ν m) x⌋₊ + 1, fun y hy ↦ Eventually.of_forall fun m ↦ ?_⟩
        have hyE : y ∈ E (ν m) ⌊φ (N + ν m) x⌋₊ := (hν m).symm ▸ hy.1
        exact hW.anti _ ((hν' m).le.trans (Nat.le_add_left _ N)) (hφW (hyE.resolve_left hy.2))
      obtain ⟨b, hb⟩ := hW.boundedOn_union hGb h1
      exact ⟨b, fun y hy ↦ hb y ((em (y ∈ G)).imp id fun hc ↦ ⟨hy, hc⟩)⟩
  obtain ⟨z, hz⟩ : ∃ z, z ∉ G := by
    by_contra! hc
    exact hN 0 fun x hx ↦ (hx (hc x)).elim
  have hlarge : 𝒰 ∈ SpmAndArxivSurveys.largeCovers X := by
    refine ⟨⟨⟨⟨_, 0, 0, rfl⟩, fun x ↦ ⟨_, ⟨0, _, rfl⟩, hEx 0 x⟩, ?_⟩, ?_⟩, fun x ↦ ?_⟩
    · rintro ⟨n, k, hu⟩
      exact hEu n k hu.symm
    · rintro _ ⟨n, k, rfl⟩
      exact hEo n k
    · by_cases hx : x ∈ G
      · refine (hinf z hz).mono ?_
        rintro _ ⟨⟨n, k, rfl⟩, -⟩
        exact ⟨⟨n, k, rfl⟩, Or.inl hx⟩
      · exact hinf x hx
  obtain ⟨𝒱, h𝒱, -, P, hP, hd, hPi, hPc⟩ := h 𝒰 hlarge
  have hchain : IsChainFamily fun x ↦ {j | x ∈ ⋃₀ P j} := ⟨hPi, hPc⟩
  obtain ⟨H, hH⟩ := hchain.exists_many hp fun M ↦ 2 * M + 1
  have hrep (U : Set X) : ∃ q : ℕ × ℕ, U ∈ 𝒰 → U = E q.1 q.2 := by
    by_cases hU : U ∈ 𝒰
    · obtain ⟨n, k, hnk⟩ := hU
      exact ⟨(n, k), fun _ ↦ hnk⟩
    · exact ⟨(0, 0), fun hc ↦ (hU hc).elim⟩
  choose r hr using hrep
  have hbound (M : ℕ) : ∃ K, ∀ j < H M, ∀ U ∈ P j, (r U).2 + 1 ≤ K := by
    have hf : (⋃ j ∈ Iio (H M), P j).Finite := (finite_Iio _).biUnion fun j _ ↦ (hP j).1
    obtain ⟨K, hK⟩ := (hf.image fun U ↦ (r U).2 + 1).bddAbove
    exact ⟨K, fun j hj U hU ↦ hK ⟨U, mem_iUnion₂.mpr ⟨j, hj, hU⟩, rfl⟩⟩
  choose K hK using hbound
  refine hG ⟨K, fun x hx ↦ ?_⟩
  filter_upwards [hH x] with M ⟨s, hs, hs'⟩
  choose! U hU hxU using fun j (hj : j ∈ s) ↦ (hs' j hj).1
  have hUE (j) (hj : j ∈ s) : U j = E (r (U j)).1 (r (U j)).2 :=
    hr _ (h𝒱 ((hP j).2 (hU j hj)))
  have hdist (j) (hj : j ∈ s) : |φ (N + (r (U j)).1) x - (r (U j)).2| < 1 := by
    have h1 : x ∈ E (r (U j)).1 (r (U j)).2 := hUE j hj ▸ hxU j hj
    exact h1.resolve_left hx
  obtain ⟨j, hj, hjM⟩ : ∃ j ∈ s, M ≤ (r (U j)).1 := by
    by_contra! hc
    let f (j : ℕ) : ℕ × ℕ := ((r (U j)).1, (r (U j)).2 - ⌊φ (N + (r (U j)).1) x⌋₊)
    have hfl (j) (hj : j ∈ s) : ⌊φ (N + (r (U j)).1) x⌋₊ ≤ (r (U j)).2 ∧
        (r (U j)).2 ≤ ⌊φ (N + (r (U j)).1) x⌋₊ + 1 := by
      have h1 := abs_lt.mp (hdist j hj)
      constructor
      · refine Nat.lt_succ_iff.mp ((Nat.floor_lt (hφ _ x).1).mpr ?_)
        push_cast
        linarith
      · have h2 := Nat.lt_floor_add_one (φ (N + (r (U j)).1) x)
        have h3 : ((r (U j)).2 : ℝ) < ⌊φ (N + (r (U j)).1) x⌋₊ + 2 := by linarith
        have h4 : (r (U j)).2 < ⌊φ (N + (r (U j)).1) x⌋₊ + 2 := by exact_mod_cast h3
        omega
    have hmaps : ∀ j ∈ s, f j ∈ Finset.range M ×ˢ Finset.range 2 := fun j hj ↦ by
      have := hfl j hj
      exact Finset.mem_product.mpr ⟨Finset.mem_range.mpr (hc j hj),
        Finset.mem_range.mpr (by simp only [f]; omega)⟩
    obtain ⟨i, hi, j, hj, hij, he⟩ := Finset.exists_ne_map_eq_of_card_lt_of_maps_to
      (by rw [hs, Finset.card_product, Finset.card_range, Finset.card_range]; omega) hmaps
    have h1 : (r (U i)).1 = (r (U j)).1 := (Prod.ext_iff.mp he).1
    have h2 : (r (U i)).2 - ⌊φ (N + (r (U i)).1) x⌋₊ =
      (r (U j)).2 - ⌊φ (N + (r (U j)).1) x⌋₊ := (Prod.ext_iff.mp he).2
    have h3 := hfl i hi
    have h4 := hfl j hj
    rw [h1] at h2 h3
    have h5 : (r (U i)).2 = (r (U j)).2 := by omega
    have h6 : U i = U j := by rw [hUE i hi, hUE j hj, h1, h5]
    exact Set.disjoint_left.mp (hd hij) (hU i hi) (h6 ▸ hU j hj)
  exact hW.mono M (hK M j (hs' j hj).2 (U j) (hU j hj))
    (hW.anti _ (hjM.trans (Nat.le_add_left _ N)) (hφW (hdist j hj)))

end TopologyByExample.OpenProblems.Resolved.LaverChains
