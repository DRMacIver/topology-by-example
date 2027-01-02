/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.Convergence.Finite
public import TopologyByExample.Theorems.BranchHedgehog.Bisequential

/-!
# Countable tightness gives bisequentiality in core-compact Scott spaces

There is no separation, coherence or directed completeness assumption.
We adapt the common predecessor argument of CoherentLocalScottFamilies.
A minimal closed set meeting a countable family of opens replaces a
minimal point in their intersection. Thus sobriety is unnecessary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.Convergence

open BranchHedgehog CoherentScott

variable {X : Type*} [TopologicalSpace X]

/-- A closed set minimal among those in the given principal ideal
meeting every interpolated open. -/
theorem minimal_hits {U : ℕ → Set X} (hs : ∀ i, WayBelowOpen (U (i + 1)) (U i))
    {y : X} (hy : ∀ i, y ∈ U i) :
    ∃ M ⊆ closure {y}, IsClosed M ∧ (∀ i, (U i ∩ M).Nonempty) ∧
      ∀ W : Set X, IsOpen W → (W ∩ M).Nonempty → ∃ i, U i ∩ M ⊆ W := by
  let P := {T : Set X | IsOpen T ∧ ∀ i, ¬U i ⊆ T}
  have h0 : (closure {y})ᶜ ∈ P :=
    ⟨isClosed_closure.isOpen_compl, fun i h ↦ h (hy i) (specLE_refl _)⟩
  have chain (c : Set (Set X)) (hc : c ⊆ P) (hd : IsChain (· ⊆ ·) c)
      (hn : c.Nonempty) : ∃ T ∈ P, ∀ t ∈ c, t ⊆ T := by
    refine ⟨⋃₀ c, ⟨isOpen_sUnion fun _ h ↦ (hc h).1, fun i he ↦ ?_⟩,
      fun _ h ↦ subset_sUnion_of_mem h⟩
    obtain ⟨F, hf, hfin, hm⟩ := (hs i).2 c (fun _ h ↦ (hc h).1) he
    have hb : ∃ T ∈ c, ⋃₀ F ⊆ T := by
      clear hm
      induction F, hfin using Set.Finite.induction_on with
      | empty => exact ⟨_, hn.some_mem, by simp⟩
      | @insert s F _ _ ih =>
        obtain ⟨t, ht, h⟩ := ih (insert_subset_iff.mp hf).2
        obtain ⟨w, hw, hs', ht'⟩ := hd.directedOn s (hf (mem_insert _ _)) t ht
        exact ⟨w, hw, by rw [sUnion_insert]; exact union_subset hs' (h.trans ht')⟩
    obtain ⟨t, ht, ht'⟩ := hb
    exact (hc ht).2 (i + 1) (hm.trans ht')
  obtain ⟨B, hb, hmax⟩ := zorn_subset_nonempty P chain _ h0
  have hp : B ∈ P := hmax.prop
  refine ⟨Bᶜ, by simpa using compl_subset_compl.mpr hb, hp.1.isClosed_compl, ?_, ?_⟩
  · intro i
    obtain ⟨z, hz, hn⟩ := not_subset.mp (hp.2 i)
    exact ⟨z, hz, hn⟩
  rintro W hw ⟨z, hz, he⟩
  by_contra! h
  have h' : B ∪ W ∈ P := by
    refine ⟨hp.1.union hw, fun i hh ↦ h i fun x hx ↦ (hh hx.1).resolve_left hx.2⟩
  have eq : B = B ∪ W := hmax.eq_of_le h' subset_union_left
  exact he (eq.symm ▸ (show z ∈ B ∪ W from Or.inr hz))

/-- The points where a single ultrafilter admits a countably generated
intermediate filter. -/
def refined (f : Ultrafilter X) : Set X :=
  {y | ∃ g : Filter X, g.IsCountablyGenerated ∧ (f : Filter X) ≤ g ∧ g ≤ 𝓝 y}

/-- Countable tightness at x lets us combine all the intermediate filters. -/
theorem combine {f : Ultrafilter X} {x : X}
    (ht : ∀ S : Set X, x ∈ closure S → ∃ C ⊆ S, C.Countable ∧ x ∈ closure C)
    (hx : x ∈ closure (refined f)) : x ∈ refined f := by
  obtain ⟨C, hc, hd, he⟩ := ht _ hx
  have := hd.to_subtype
  choose g hg hfg hgy using fun y : C ↦ hc y.property
  exact ⟨⨅ y, g y, inferInstance, le_iInf hfg, le_nhds_iff.mpr fun V hV ho ↦ by
    obtain ⟨y, hy, hym⟩ := mem_closure_iff.mp he V ho hV
    exact (iInf_le g ⟨y, hym⟩) ((hgy ⟨y, hym⟩) (ho.mem_nhds hy))⟩

variable [ScottTopologySpace X]

/-- On a member of the ultrafilter, every predecessor in V shares
predecessors in U with an ultrafilter-large set. -/
theorem good_predecessors (f : Ultrafilter X) {V U : Set X} (hu : IsOpen U)
    (hw : WayBelowOpen V U) :
    ∀ᶠ y in (f : Filter X), ∀ a ∈ V, SpecLE a y → saturation (U ∩ closure {a}) ∈ f := by
  let C (a : X) := saturation (U ∩ closure {a})
  let bad := {a ∈ V | C a ∉ f}
  obtain ⟨F, hf, hfb, hr⟩ := finiteLowerCovers
    (A := (univ : Set X)) (by simp) hu hw bad (fun _ h ↦ ⟨trivial, h.1⟩)
  have he : ∀ᶠ y in (f : Filter X), ∀ r ∈ F, y ∉ C r :=
    (eventually_all_finite hf).mpr fun _ h ↦ Ultrafilter.eventually_not.mpr (hfb h).2
  refine he.mono fun y hy a ha hay ↦ by_contra fun hn ↦ ?_
  obtain ⟨r, hrf, d, hd, hda, hdr⟩ := hr a ⟨ha, hn⟩
  exact hy r hrf (mem_saturation_iff.mpr ⟨d, ⟨hd.2, hdr⟩, hda.trans hay⟩)

variable [CoreCompactSpace X]

/-- This part requires no countability assumption. The refinable points
are dense among all limits of the ultrafilter. -/
theorem dense_refined (f : Ultrafilter X) {x : X} (hx : (f : Filter X) ≤ 𝓝 x) :
    x ∈ closure (refined f) := by
  refine mem_closure_iff.mpr fun O ho hxo ↦ ?_
  obtain ⟨V, hv, hxv, hw⟩ := CoreCompactSpace.exists_wayBelowOpen O ho x hxo
  obtain ⟨W, hw', hxw, he⟩ := CoreCompactSpace.exists_wayBelowOpen V hv x hxv
  obtain ⟨U, heq, hu, hsub, hs⟩ := exists_interpolating_seq ho hw
  let good (i : ℕ) (t : X) := ∀ a ∈ U (i + 1), SpecLE a t →
    saturation (U i ∩ closure {a}) ∈ f
  have hg (n : ℕ) : ∃ t ∈ W, ∀ i ≤ n, good i t :=
    ((show ∀ᶠ t in (f : Filter X), t ∈ W from hx (hw'.mem_nhds hxw)).and
      ((eventually_all_finite (finite_Iic n)).mpr fun i _ ↦
        show ∀ᶠ t in (f : Filter X), good i t from good_predecessors _ (hu i) (hs i))).exists
  choose t ht ht' using hg
  obtain ⟨y, hy, hy'⟩ := exists_lower_bound hv he t ht
  obtain ⟨M, hm, hc, hh, hsmall⟩ := minimal_hits hs (fun i ↦ hsub i hy)
  let B (i : ℕ) := saturation (U i ∩ M)
  have hb (i : ℕ) : B i ∈ f := by
    obtain ⟨a, ha, ha'⟩ := hh (i + 1)
    obtain ⟨n, hn, hyn⟩ := hy' i
    have hay : SpecLE a y := hm ha'
    have he' := ht' n i hn a ha (hay.trans hyn)
    refine mem_of_superset he' fun b hb' ↦ ?_
    obtain ⟨d, ⟨hd, hda⟩, hdb⟩ := mem_saturation_iff.mp hb'
    exact mem_saturation_iff.mpr ⟨d, ⟨hd, closure_minimal
      (singleton_subset_iff.mpr ha') hc hda⟩, hdb⟩
  obtain ⟨z, hz, hz'⟩ := hh 0
  refine ⟨z, heq ▸ hz, ⨅ i, 𝓟 (B i), inferInstance, le_iInf fun i ↦
    le_principal_iff.mpr (hb i), le_nhds_iff.mpr fun G hzG hG ↦ ?_⟩
  obtain ⟨i, hi⟩ := hsmall G hG ⟨z, hzG, hz'⟩
  exact (iInf_le (fun j ↦ 𝓟 (B j)) i) (show B i ⊆ G from fun _ h ↦ h G ⟨hG, hi⟩)

/-- In a core-compact Scott space countable tightness even at one
point suffices for bisequentiality there. -/
theorem bisequential_at {x : X}
    (ht : ∀ S : Set X, x ∈ closure S → ∃ C ⊆ S, C.Countable ∧ x ∈ closure C)
    (f : Ultrafilter X) (hx : (f : Filter X) ≤ 𝓝 x) : x ∈ refined f :=
  combine ht (dense_refined f hx)

theorem bisequential [CountablyTightSpace X] : Bisequential X :=
  fun x f hx ↦ bisequential_at (fun S ↦ CountablyTightSpace.out S x) f hx

end TopologyByExample.ScottGame.Convergence
