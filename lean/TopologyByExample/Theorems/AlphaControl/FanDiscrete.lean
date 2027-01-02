/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.FanStrips

/-!
# Every injective grid in a Hausdorff space has a discrete refinement

Choose infinitely many rows and infinitely many points in each chosen
row. At each retained point a neighbourhood misses all but finitely
many rows and a second neighbourhood misses all but finitely many
points of the remaining rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Control.Fans

/-- Pass to infinitely many rows and thin each of them independently. -/
def grid (r : ℕ → ℕ) (c : ℕ → ℕ → ℕ) (a : ℕ × ℕ) : ℕ × ℕ := (r a.1, c a.1 a.2)

/-- The refinement preserves distinctness. -/
theorem grid_injective {r : ℕ → ℕ} {c : ℕ → ℕ → ℕ} (hr : Injective r)
    (hc : ∀ i, Injective (c i)) : Injective (grid r c) := by
  rintro ⟨i, j⟩ ⟨k, l⟩ h
  obtain rfl : i = k := hr (Prod.mk.inj h).1
  exact Prod.ext rfl (hc i (Prod.mk.inj h).2)

variable {X : Type*} [TopologicalSpace X] [T2Space X] {t : ℕ × ℕ → X}

private theorem discrete_of_avoidance
    (hr : ∀ y ∈ range t, ∃ U ∈ 𝓝 y, ∀ᶠ i in atTop, ∀ j, t (i, j) ∉ U)
    (hc : ∀ y ∈ range t, ∀ i, ∃ V ∈ 𝓝 y, ∀ᶠ j in atTop, t (i, j) ∉ V) :
    IsDiscrete (range t) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun y hy ↦ ?_
  obtain ⟨U, hu, hn⟩ := hr y hy
  obtain ⟨n, hn⟩ := eventually_atTop.mp hn
  choose V hv hm using hc y hy
  have hf (i : ℕ) : {j | t (i, j) ∈ V i}.Finite := by
    have h := hm i
    rw [← Nat.cofinite_eq_atTop, eventually_iff, mem_cofinite] at h
    exact h.subset fun _ hj ↦ not_not.mpr hj
  let W := U ∩ ⋂ i < n, V i
  have hw : W ∈ 𝓝 y := inter_mem hu ((biInter_mem (finite_Iio n)).mpr fun i _ ↦ hv i)
  have hF : (W ∩ range t).Finite := by
    refine ((finite_Iio n).biUnion fun i _ ↦
      (hf i).image (fun j ↦ t (i, j))).subset ?_
    rintro _ ⟨hw, ⟨i, j⟩, rfl⟩
    exact mem_iUnion₂.mpr ⟨i, lt_of_not_ge fun h ↦ hn i h j hw.1,
      j, mem_iInter₂.mp hw.2 i (lt_of_not_ge fun h ↦ hn i h j hw.1), rfl⟩
  obtain ⟨A, ha, ho, hya⟩ := mem_nhds_iff.mp (inter_mem hw
    ((hF.sdiff (t := {y})).isClosed.isOpen_compl.mem_nhds (fun h ↦ h.2 rfl)))
  refine ⟨A, ho, Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨hya, hy⟩)⟩
  exact fun _ hz ↦ by_contra fun hn ↦ (ha hz.1).2 ⟨⟨(ha hz.1).1, hz.2⟩, hn⟩

/-- Every injective grid admits a discrete refinement missing a prescribed
point. No separation between the closures of different rows is required. -/
theorem discrete_subgrid (ht : Injective t) (x : X) :
    ∃ (r : ℕ → ℕ) (c : ℕ → ℕ → ℕ), Injective r ∧ (∀ i, Injective (c i)) ∧
      x ∉ range (t ∘ grid r c) ∧ IsDiscrete (range (t ∘ grid r c)) := by
  classical
  have : Nonempty X := ⟨x⟩
  let p (i : ℕ) := (hyperfilter ℕ).map (fun j ↦ t (i, j))
  let y (i : ℕ) := lim (p i : Filter X)
  obtain ⟨b, hb, hf⟩ := thin_limits ht y
  let q := (hyperfilter ℕ).bind (p ∘ b)
  let M := insert x (insert (lim (q : Filter X)) (range (y ∘ b)))
  let S := range t \ M
  have hs : S.Countable := (countable_range t).mono sdiff_subset
  have hS (i : ℕ) : S ∈ p (b i) := by
    let u (j : ℕ) := t (b i, j)
    have hi : Injective u := fun _ _ he ↦ (Prod.mk.inj (ht he)).2
    have hm : (range u ∩ M).Finite :=
      (((hf i).insert (lim (q : Filter X))).insert x).subset fun z hz ↦ by
        rcases hz.2 with h | h | h
        · exact .inl h
        · exact .inr (.inl h)
        exact .inr (.inr ⟨hz.1, h⟩)
    change u ⁻¹' S ∈ hyperfilter ℕ
    exact mem_of_superset (hm.preimage hi.injOn).compl_mem_hyperfilter fun j hj ↦
      ⟨mem_range_self _, fun h ↦ hj ⟨mem_range_self j, h⟩⟩
  obtain ⟨V, hv, hv'⟩ := strips q hs fun h ↦ h.2 (.inr (.inl rfl))
  choose W hw hw' using fun i ↦ strips (p (b i)) hs fun h ↦
    h.2 (.inr (.inr (mem_range_self i)))
  obtain ⟨a, ha, hav⟩ := pick_large (fun n ↦ {i | V n ∈ p (b i)}) (fun n ↦ hv n)
  have hm (i j : ℕ) : {k | t (b (a i), k) ∈ S ∩ V i ∩ W (a i) j} ∈ hyperfilter ℕ :=
    show S ∩ V i ∩ W (a i) j ∈ p (b (a i)) from
      inter_mem (inter_mem (hS _) (hav i)) (hw _ _)
  choose c hc hmc using fun i ↦ pick_large _ (hm i)
  let u := t ∘ grid (b ∘ a) c
  have sub : range u ⊆ S := by
    rintro _ ⟨⟨i, j⟩, rfl⟩
    exact (hmc i j).1.1
  refine ⟨b ∘ a, c, hb.comp ha, hc, fun h ↦ (sub h).2 (.inl rfl),
    discrete_of_avoidance ?_ ?_⟩
  · intro z hz
    obtain ⟨U, hu, hd⟩ := hv' z (sub hz)
    exact ⟨U, hu, hd.mono fun i hi j h ↦ disjoint_left.mp hi h (hmc i j).1.2⟩
  intro z hz i
  obtain ⟨U, hu, hd⟩ := hw' (a i) z (sub hz)
  exact ⟨U, hu, hd.mono fun j hj h ↦ disjoint_left.mp hj h (hmc i j).2⟩

end TopologyByExample.Alpha.Control.Fans
