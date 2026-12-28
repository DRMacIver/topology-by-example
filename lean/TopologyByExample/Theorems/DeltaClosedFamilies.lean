/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaSetSpaceRank
public import Mathlib.Topology.Compactness.CountablyCompact
import Mathlib.Order.Zorn

/-!
# Maximal families of closed sets in countably compact Δ-spaces

Inside a maximal centred family of closed sets, countable intersections
are members by countable compactness. In a Δ-space such a family has to
contain a set on which any prescribed natural-valued map is bounded.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.DeltaSetSpace

/-- A maximal centred family of closed sets whose intersection is empty. -/
structure FreeFamily (X : Type*) [TopologicalSpace X] where
  /-- The family. -/
  sets : Set (Set X)
  /-- The whole space belongs. -/
  univ_mem : univ ∈ sets
  /-- All members are closed. -/
  closed : ∀ C ∈ sets, IsClosed C
  /-- All members are nonempty. -/
  nonempty : ∀ C ∈ sets, C.Nonempty
  /-- The family is closed under binary intersections. -/
  inter : ∀ C ∈ sets, ∀ D ∈ sets, C ∩ D ∈ sets
  /-- A closed set outside the family misses some member. -/
  maximal : ∀ C, IsClosed C → C ∉ sets → ∃ D ∈ sets, Disjoint C D
  /-- The total intersection is empty. -/
  free : ∀ x, ∃ C ∈ sets, x ∉ C

namespace FreeFamily

variable {X : Type*} [TopologicalSpace X]

/-- Every noncompact space admits a maximal free closed family. -/
theorem exists_of_not_compact (hn : ¬ CompactSpace X) : Nonempty (FreeFamily X) := by
  have hn' : ¬ IsCompact (univ : Set X) := fun h ↦ hn ⟨h⟩
  rw [isCompact_iff_ultrafilter_le_nhds'] at hn'
  push Not at hn'
  obtain ⟨u, -, hu⟩ := hn'
  let P : Set (Set (Set X)) := {m | (∀ C ∈ m, IsClosed C ∧ C.Nonempty) ∧
    ∀ C ∈ m, ∀ D ∈ m, C ∩ D ∈ m}
  let B := {C : Set X | IsClosed C ∧ C ∈ u}
  have hb : B ∈ P :=
    ⟨fun _ h ↦ ⟨h.1, Filter.nonempty_of_mem h.2⟩,
      fun _ h _ k ↦ ⟨h.1.inter k.1, inter_mem h.2 k.2⟩⟩
  obtain ⟨M, hM, hmax⟩ := zorn_subset_nonempty P (fun c hc ht _ ↦
    ⟨⋃₀ c, ⟨fun C ⟨_, h, hC⟩ ↦ (hc h).1 C hC,
      fun C ⟨A, ha, hC⟩ D ⟨B, hb, hD⟩ ↦ by
        rcases ht.total ha hb with h | h
        · exact ⟨B, hb, (hc hb).2 C (h hC) D hD⟩
        · exact ⟨A, ha, (hc ha).2 C hC D (h hD)⟩⟩,
      fun _ h ↦ subset_sUnion_of_mem h⟩) B hb
  obtain ⟨hm, hi⟩ := hmax.prop
  have hu' : univ ∈ M := hM ⟨isClosed_univ, Filter.univ_mem⟩
  refine ⟨M, hu', fun _ h ↦ (hm _ h).1, fun _ h ↦ (hm _ h).2, hi, ?_, ?_⟩
  · intro C hc hC
    by_contra! he
    let Q := {D : Set X | IsClosed D ∧ ∃ A ∈ M, C ∩ A ⊆ D}
    have hq : Q ∈ P := by
      constructor
      · rintro D ⟨hd, A, ha, hs⟩
        exact ⟨hd, (not_disjoint_iff_nonempty_inter.mp (he A ha)).mono hs⟩
      rintro D ⟨hd, A, ha, hs⟩ E ⟨he', B, hb, ht⟩
      exact ⟨hd.inter he', A ∩ B, hi _ ha _ hb,
        fun _ h ↦ ⟨hs ⟨h.1, h.2.1⟩, ht ⟨h.1, h.2.2⟩⟩⟩
    exact hC (hmax.2 hq (fun D hd ↦ ⟨(hm D hd).1, D, hd, inter_subset_right⟩)
      ⟨hc, univ, hu', inter_subset_left⟩)
  intro x
  by_contra! he
  refine hu x (mem_univ x) fun U hU ↦ ?_
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hU
  refine mem_of_superset (show V ∈ (u : Filter X) from ?_) hv
  by_contra h
  exact he Vᶜ (hM ⟨ho.isClosed_compl, Ultrafilter.compl_mem_iff_notMem.mpr h⟩) hx

variable (M : FreeFamily X)

/-- Closure under finite intersections. -/
theorem finite_inter {ι : Type*} (s : Finset ι) {C : ι → Set X}
    (h : ∀ i ∈ s, C i ∈ M.sets) : (⋂ i ∈ s, C i) ∈ M.sets := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using M.univ_mem
  | @insert i s _ ih =>
    rw [Finset.set_biInter_insert]
    exact M.inter _ (h _ (Finset.mem_insert_self ..)) _
      (ih fun j hj ↦ h j (Finset.mem_insert_of_mem hj))

/-- An ultrafilter extending the family. -/
theorem extension : ∃ u : Ultrafilter X, M.sets ⊆ u.sets := by
  refine Ultrafilter.exists_ultrafilter_of_finite_inter_nonempty _ fun T ht ↦ M.nonempty _ ?_
  rw [sInter_eq_biInter]
  exact M.finite_inter T (fun _ h ↦ ht h)

variable [CountablyCompactSpace X]

/-- Every countable family of members has a common point. -/
theorem countable_inter {ι : Type*} [Countable ι] (C : ι → Set X) (h : ∀ i, C i ∈ M.sets) :
    (⋂ i, C i).Nonempty := by
  by_contra hn
  obtain ⟨s, hs⟩ := CountablyCompactSpace.isCountablyCompact_univ.elim_finite_subcover
    (fun i ↦ (M.closed _ (h i)).isOpen_compl)
    (fun x _ ↦ mem_iUnion.mpr (not_forall.mp fun hx ↦ hn ⟨x, mem_iInter.mpr hx⟩))
  obtain ⟨x, hx⟩ := M.nonempty _ (M.finite_inter s (fun i _ ↦ h i))
  obtain ⟨i, hi, hn⟩ := mem_iUnion₂.mp (hs (mem_univ x))
  exact hn (mem_iInter₂.mp hx i hi)

/-- Some member of the family bounds a prescribed natural-valued map. -/
theorem bounded (hd : DeltaSetSpace X) (f : X → ℕ) :
    ∃ C ∈ M.sets, ∃ n : ℕ, ∀ x ∈ C, f x ≤ n := by
  obtain ⟨g, hg, hc⟩ := iff_majorants.mp hd f
  by_contra! hn
  have hh (n : ℕ) : {x | g x ≤ n} ∉ M.sets := by
    intro hm
    obtain ⟨x, hx, hx'⟩ := hn _ hm n
    exact hx'.not_ge ((hg x).trans hx)
  choose A ha hs using fun n ↦ M.maximal _ (hc n) (hh n)
  obtain ⟨x, hx⟩ := M.countable_inter A ha
  exact disjoint_left.mp (hs (g x)) (le_refl (g x)) (mem_iInter.mp hx _)

/-- Only finitely many fibres can meet every member. -/
theorem finite_fibres (hd : DeltaSetSpace X) {Y : Type*} (f : X → Y) :
    {y | ∀ C ∈ M.sets, ∃ x ∈ C, f x = y}.Finite := by
  by_contra hi
  let e := Set.Infinite.natEmbedding _ hi
  obtain ⟨g, hg⟩ := (Subtype.val_injective.comp e.injective).hasLeftInverse
  obtain ⟨C, hc, n, hn⟩ := M.bounded hd (g ∘ f)
  obtain ⟨x, hx, he⟩ := (e (n + 1)).property C hc
  have h := hn x hx
  rw [Function.comp_apply, he] at h
  exact Nat.not_succ_le_self n ((hg (n + 1)).symm.le.trans h)

/-- Every ultrafilter extension is countably complete. -/
theorem countable_complete (hd : DeltaSetSpace X) {u : Ultrafilter X}
    (hu : M.sets ⊆ u.sets) : CountableInterFilter (u : Filter X) := by
  classical
  constructor
  intro S hs hm
  rcases S.eq_empty_or_nonempty with h | h
  · rw [h, sInter_empty]
    exact Filter.univ_mem
  obtain ⟨C, rfl⟩ := hs.exists_eq_range h
  rw [sInter_range]
  have h (x : X) : ∃ n, x ∈ C n → x ∈ ⋂ i, C i := by
    by_contra! hn
    exact (hn 0).2 (mem_iInter.mpr fun i ↦ (hn i).1)
  choose f hf using h
  obtain ⟨A, ha, n, hn⟩ := M.bounded hd f
  have hu' : A ∈ (u : Filter X) := hu ha
  have hi : (⋂ i ≤ n, C i) ∈ (u : Filter X) :=
    (Filter.biInter_mem (finite_le_nat n)).mpr fun i _ ↦ hm _ (mem_range_self i)
  exact mem_of_superset (inter_mem hu' hi) fun x hx ↦
    hf x (mem_iInter₂.mp hx.2 _ (hn x hx.1))

end FreeFamily

end TopologyByExample.DeltaSetSpace
