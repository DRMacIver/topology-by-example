/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlsterConsequences
public import TopologyByExample.Theorems.LindelofTubes
public import TopologyByExample.Theorems.HurewiczPowers

/-!
# Products of Alster and Hurewicz spaces

For each compact subset of the Alster factor the finite selections
work on a Gδ superset, simultaneously for all points of the second
factor. The countable subcover theorem then allows diagonal selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alster

open SelectionPrinciples

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem hurewicz_tubes (h : Hurewicz Y) {ι : ℕ → Type*}
    (U : ∀ n, ι n → Set (X × Y)) (ho : ∀ n i, IsOpen (U n i))
    (hc : ∀ n z, ∃ i, z ∈ U n i) {K : Set X} (hk : IsCompact K) :
    ∃ (G : Set X) (F : ∀ n, Finset (ι n)), IsGδ G ∧ K ⊆ G ∧
      ∀ x ∈ G, ∀ y, ∀ᶠ n in atTop, ∃ i ∈ F n, (x, y) ∈ U n i := by
  classical
  choose A B T ha hb hs hm ht using fun n ↦ tube hk (U n) (ho n) (hc n)
  obtain ⟨D, hd⟩ := h.select B hb fun n y ↦ ⟨y, hm n y⟩
  let W (n) := ⋂ y ∈ D n, A n y
  have hw (n) : IsOpen (W n) :=
    isOpen_biInter_finset fun y _ ↦ ha n y
  refine ⟨⋂ n, W n, fun n ↦ (D n).biUnion (T n), .iInter_of_isOpen hw,
    subset_iInter (fun n ↦ subset_iInter₂ fun y _ ↦ hs n y), ?_⟩
  intro x hx y
  filter_upwards [hd y] with n ⟨z, hz, hy⟩
  have hx' := mem_iInter₂.mp (mem_iInter.mp hx n) z hz
  obtain ⟨i, hi, hxy⟩ := mem_iUnion₂.mp (ht n z (a := (x, y)) ⟨hx', hy⟩)
  exact ⟨i, Finset.mem_biUnion.mpr ⟨z, hz, hi⟩, hxy⟩

/-- An Alster factor preserves the Hurewicz property. -/
theorem prod_hurewicz (h : Alster X) (k : Hurewicz Y) : Hurewicz (X × Y) := by
  classical
  apply hurewicz_iff_indexed.mpr
  intro ι U ho hc
  choose G F hg hs hf using fun K : {s : Set X // IsCompact s} ↦
    hurewicz_tubes k U ho hc K.property
  obtain ⟨a, ha⟩ := h.sequence G hg fun K hk ↦ ⟨⟨K, hk⟩, hs ⟨K, hk⟩⟩
  refine ⟨fun n ↦ (Finset.range (n + 1)).biUnion fun i ↦ F (a i) n, fun ⟨x, y⟩ ↦ ?_⟩
  obtain ⟨j, hj⟩ := ha x
  filter_upwards [hf (a j) x hj y, eventually_ge_atTop j] with n ⟨i, hi, hxy⟩ hn
  exact ⟨i, Finset.mem_biUnion.mpr ⟨j, Finset.mem_range.mpr (Nat.lt_succ_of_le hn), hi⟩, hxy⟩

/-- In particular every Alster space is Hurewicz. -/
theorem hurewicz (h : Alster X) : Hurewicz X :=
  (h.prod_hurewicz (Y := Unit) hurewicz_of_sigmaCompact).image continuous_fst Prod.fst_surjective

/-- The Hurewicz property holds in every finite power. -/
theorem omegaHurewicz (h : Alster X) : OmegaHurewicz X := fun n ↦ (h.fin n).hurewicz

/-- An Alster factor preserves Hurewiczness of every finite power. -/
theorem prod_omegaHurewicz (h : Alster X) (k : OmegaHurewicz Y) : OmegaHurewicz (X × Y) := by
  intro n
  exact ((h.fin n).prod_hurewicz (k n)).image (f := fun p i ↦ (p.1 i, p.2 i))
    (continuous_pi fun i ↦ ((continuous_apply i).comp continuous_fst).prodMk
      ((continuous_apply i).comp continuous_snd))
    fun g ↦ ⟨(fun i ↦ (g i).1, fun i ↦ (g i).2), rfl⟩

end TopologyByExample.Alster
