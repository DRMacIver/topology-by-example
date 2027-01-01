/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.ScottAvoidCones
public import TopologyByExample.Wip.ScottAntichainObstruction
import all TopologyByExample.Wip.ScottLowerBounds
import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Order.Filter.Finite

/-!
# Increasing sets of limits on compact antichains

Build finite increasing rows inside prescribed compact layers, avoiding
the upper cones of finitely many prescribed points. Each column belongs
to a fixed compact antichain and can be bounded by a finite set in the
dense lower set. Along one ultrafilter the sets of limits of the columns
increase. They yield an infinite antichain, every finite part of which
consists of simultaneous limits of a later column.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.ScottLowerBounds

namespace TopologyByExample.OpenProblems.Scott6120.Antichains

variable {X : Type} [TopologicalSpace X] {V D K L : Set X}

/-- After finitely many points have been chosen in the lower set, we
can use just the minimal points below at least one of them. -/
private theorem compact_layer [ScottTopologySpace X] [T0Space X]
    (hl : ∀ x ∈ D, ∀ y, SpecLE y x → y ∈ D)
    (hk : IsCompact K) (hc : IsCompact L) (hs : L ⊆ interior K) :
    ∃ M T : Set X, M ⊆ K ∩ D ∧ IsCompact M ∧ IsAntichain SpecLE M ∧
      T.Finite ∧ T ⊆ D ∧ M ⊆ ⋃ t ∈ T, closure {t} ∧
      ∀ y ∈ L ∩ D, ∃ x ∈ M, SpecLE x y := by
  have hw : WayBelowOpen L (interior K) := by
    refine ⟨hs, fun B ho hcov ↦ ?_⟩
    rw [sUnion_eq_biUnion] at hcov
    obtain ⟨F, hf, hfin, hsub⟩ := hc.elim_finite_subcover_image (c := id) ho (hs.trans hcov)
    exact ⟨F, hf, hfin, by rw [sUnion_eq_biUnion]; exact hsub⟩
  obtain ⟨T, ht, hT, h⟩ := CoherentScott.finiteLowerCovers hl isOpen_interior hw
    (L ∩ D) (fun _ h ↦ ⟨h.2, h.1⟩)
  let H := ⋃ t ∈ T, closure {t}
  have hcl : IsClosed H := ht.isClosed_biUnion (fun _ _ ↦ isClosed_closure)
  refine ⟨mins K ∩ H, T, ?_, (compact_mins hk).inter_right hcl,
    fun _ ha _ hb ↦ anti K ha.1 hb.1, ht, hT.trans inter_subset_right, inter_subset_right, ?_⟩
  · intro x hx
    obtain ⟨t, ht, hxt⟩ := mem_iUnion₂.mp hx.2
    exact ⟨hx.1.1, hl _ (hT ht).2 _ hxt⟩
  intro y hy
  obtain ⟨t, ht, d, hd, hdy, hdt⟩ := h y hy
  obtain ⟨x, hx, hxd⟩ := min_below hk (interior_subset hd.2)
  exact ⟨x, ⟨hx, mem_iUnion₂.mpr ⟨t, ht, hxd.trans hdt⟩⟩, hxd.trans hdy⟩

private theorem row (K M : ℕ → Set X) (hs : ∀ i, M i ⊆ K i ∩ D)
    (hc : ∀ i, ∀ y ∈ K (i + 1) ∩ D, ∃ x ∈ M i, SpecLE x y)
    (n : ℕ) (y : X) (hy : y ∈ K (n + 1) ∩ D) :
    ∃ a : ℕ → X, (∀ i ≤ n, a i ∈ M i ∧ SpecLE (a i) y) ∧
      ∀ i < n, SpecLE (a i) (a (i + 1)) := by
  induction n generalizing y with
  | zero =>
    obtain ⟨x, hx⟩ := hc 0 y hy
    exact ⟨fun _ ↦ x, fun i hi ↦ (Nat.eq_zero_of_le_zero hi).symm ▸ hx, by simp⟩
  | succ n ih =>
    obtain ⟨x, hx, hxy⟩ := hc (n + 1) y hy
    obtain ⟨a, ha, ha'⟩ := ih x (hs _ hx)
    refine ⟨fun i ↦ if i ≤ n then a i else x, ?_, ?_⟩
    · intro i hi
      dsimp only
      split
      · next h => exact ⟨(ha i h).1, (ha i h).2.trans hxy⟩
      · next h =>
        have : i = n + 1 := by omega
        exact ⟨this.symm ▸ hx, hxy⟩
    intro i hi
    dsimp only
    rw [ite_eq_left (show i ≤ n by omega)]
    split
    · exact ha' i (by omega)
    · exact (ha i (by omega)).2

private theorem filters (K M : ℕ → Set X) (hs : ∀ i, M i ⊆ K i ∩ D)
    (hc : ∀ i, ∀ y ∈ K (i + 1) ∩ D, ∃ x ∈ M i, SpecLE x y)
    (avoid : ∀ F : Set X, F.Finite → F ⊆ V → ∀ i, ∃ y ∈ K i ∩ D, ∀ x ∈ F, ¬ SpecLE x y) :
    ∃ u : ℕ → Ultrafilter X, (∀ i, M i ∈ u i) ∧
      (∀ i, ∀ x ∈ V, ∀ᶠ y in (u i : Filter X), ¬ SpecLE x y) ∧
      Monotone (fun i ↦ {x : X | (u i : Filter X) ≤ 𝓝 x}) := by
  classical
  let J := ℕ × Finset X
  let f : Ultrafilter J := Ultrafilter.of atTop
  have large (n : ℕ) (s : Finset X) : ∀ᶠ j in (f : Filter J), n ≤ j.1 ∧ s ⊆ j.2 :=
    (eventually_ge_atTop (α := J) (n, s)).filter_mono (Ultrafilter.of_le _)
  choose y hy hy' using fun j : J ↦ avoid ((j.2 : Set X) ∩ V)
    (j.2.finite_toSet.inter_of_left V) inter_subset_right (j.1 + 1)
  choose a ha ha' using fun j : J ↦ row K M hs hc j.1 (y j) (hy j)
  let u (i : ℕ) := f.map (fun j ↦ a j i)
  refine ⟨u, fun i ↦ ?_, fun i x hx ↦ ?_, monotone_nat_of_le_succ ?_⟩
  · exact (large i ∅).mono fun j hj ↦ (ha j i hj.1).1
  · exact (large i {x}).mono fun j hj h ↦ hy' j x
      ⟨hj.2 (Finset.mem_singleton_self _), hx⟩ (h.trans (ha j i hj.1).2)
  intro i x hx
  change Tendsto (fun j ↦ a j i) (f : Filter J) (𝓝 x) at hx
  change Tendsto (fun j ↦ a j (i + 1)) (f : Filter J) (𝓝 x)
  refine tendsto_nhds.mpr fun W hw hxW ↦ ?_
  filter_upwards [large (i + 1) ∅, hx.eventually (hw.mem_nhds hxW)] with j hj hj'
  exact specLE_iff_forall_isOpen.mp (ha' j i hj.1) W hw hj'

variable [DSpace X] [FirstCountableTopology X] [LocallyCompactSpace X] [ScottTopologySpace X]

/-- In a region where finite unions of upper cones can be avoided,
find incomparable points tending to every point. Any finite prefix
consists of simultaneous limits of an ultrafilter concentrated on
a compact antichain avoiding the principal ideals of the prefix.
It also avoids the upper cone of every individual point in the region. -/
theorem limit_columns (p : ℕ → X) (hp : ∀ x, Tendsto p atTop (𝓝 x))
    (htop : ¬ ∃ z : X, ∀ y, SpecLE y z) (hv : IsOpen V) (hne : V.Nonempty)
    (hl : ∀ x ∈ D, ∀ y, SpecLE y x → y ∈ D)
    (avoid : ∀ F : Set X, F.Finite → F ⊆ V →
      ∀ U : Set X, IsOpen U → U.Nonempty → ∃ y ∈ U ∩ D, ∀ x ∈ F, ¬ SpecLE x y) :
    ∃ q : ℕ → X, (∀ x, Tendsto q atTop (𝓝 x)) ∧ (∀ i, q i ∈ V) ∧
      (∀ i j, i ≠ j → ¬ SpecLE (q i) (q j)) ∧
      ∀ n, ∃ (M T : Set X) (u : Ultrafilter X),
        IsCompact M ∧ IsAntichain SpecLE M ∧ M ⊆ V ∧ M ∈ u ∧
        T.Finite ∧ T ⊆ D ∧ M ⊆ ⋃ t ∈ T, closure {t} ∧
        (∀ i ≤ n, (u : Filter X) ≤ 𝓝 (q i)) ∧ (∀ i ≤ n, ∀ x ∈ M, ¬ SpecLE x (q i)) ∧
        ∀ x ∈ V, ∀ᶠ y in (u : Filter X), ¬ SpecLE x y := by
  have : T0Space X := DSpace.t0
  obtain ⟨K, hk, ht, hV, hn, hf⟩ := compact_layers p hp hv hne
  have hanti : Antitone K := antitone_nat_of_succ_le fun i ↦ (ht i).trans interior_subset
  choose M T hs hc ha hfin hT hcov hmin using fun i ↦ compact_layer hl (hk i) (hk _) (ht i)
  have av (F : Set X) (hF : F.Finite) (hFV : F ⊆ V) (i : ℕ) :
      ∃ y ∈ K i ∩ D, ∀ x ∈ F, ¬ SpecLE x y := by
    obtain ⟨y, hy, h⟩ := avoid _ hF hFV _ isOpen_interior (hn i)
    exact ⟨y, ⟨interior_subset hy.1, hy.2⟩, h⟩
  obtain ⟨u, hu, hu', hm⟩ := filters K M hs hmin av
  let E := ⋃ i, {x : X | (u i : Filter X) ≤ 𝓝 x}
  let U := interior ∘ K
  have miss : ¬ ∃ z ∈ (univ : Set X), ∀ i, z ∈ U i := by
    rintro ⟨z, -, hz⟩
    apply htop
    refine ⟨z, fun y ↦ specLE_iff_forall_isOpen.mpr fun W hw hy ↦ ?_⟩
    obtain ⟨i, hi⟩ := hf W hw ⟨_, hy⟩
    exact hi (interior_subset (hz i))
  have meet (i : ℕ) : (E ∩ U i).Nonempty := by
    obtain ⟨x, hx, hx'⟩ := (hc (i + 1)).ultrafilter_le_nhds' _ (hu _)
    exact ⟨x, mem_iUnion.mpr ⟨i + 1, hx'⟩, ht i (hs _ hx).1⟩
  obtain ⟨q, hq, hbad⟩ := incompatible isClosed_univ U (fun _ ↦ isOpen_interior)
    (fun _ _ hij ↦ interior_mono (hanti hij)) miss E (subset_univ _) meet
  refine ⟨q, ?_, fun i ↦ hV _ (interior_subset (hq i).2), ?_, ?_⟩
  · intro x
    refine tendsto_nhds.mpr fun W hw hx ↦ ?_
    obtain ⟨i, hi⟩ := hf W hw ⟨x, hx⟩
    exact eventually_atTop.mpr ⟨i, fun j hj ↦
      hi (hanti (hj.trans (Nat.le_succ j)) (interior_subset (hq j).2))⟩
  · intro i j hij h
    rcases lt_or_gt_of_ne hij with h' | h'
    · exact hbad _ _ h' _ (hq j).1 h (specLE_refl _)
    · exact hbad _ _ h' _ (hq j).1 (specLE_refl _) h
  intro n
  choose t htt using fun i ↦ mem_iUnion.mp (hq i).1
  have out (i) : ∃ k, K k ⊆ (closure {q i})ᶜ := by
    apply hf _ isClosed_closure.isOpen_compl
    by_contra h
    exact htop ⟨q i, fun x ↦ Classical.byContradiction fun hx ↦ h ⟨x, hx⟩⟩
  choose k hk' using out
  let j := (Finset.Iic n).sup fun i ↦ max (t i) (k i)
  have le (i) (hi : i ≤ n) : max (t i) (k i) ≤ j :=
    Finset.le_sup (f := fun i ↦ max (t i) (k i)) (Finset.mem_Iic.mpr hi)
  exact ⟨M j, T j, u j, hc j, ha j, (hs j).trans (inter_subset_left.trans (hV j)), hu j,
    hfin j, hT j, hcov j, fun i hi ↦ hm ((le_max_left _ _).trans (le i hi)) (htt i),
    fun i hi _ hx ↦ hk' i (hanti ((le_max_right _ _).trans (le i hi)) (hs j hx).1), hu' j⟩

end TopologyByExample.OpenProblems.Scott6120.Antichains
