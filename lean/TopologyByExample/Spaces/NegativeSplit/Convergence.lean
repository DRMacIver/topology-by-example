/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidenceTags
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Tightness and convergence with incidence tags

Except at isolated right tags, neighbourhoods come from a single original point
by adjoining a fixed finite set. This lets us work in the original space both
for countable tightness and for amalgamation of converging sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.IncidenceTags

variable {X : Type} [o : LinearOrder X] [TopologicalSpace X]

local notation "P" => Point X o
local notation "ι" => Point.old (o := o)
local notation "τ" => Point.tag (o := o)
local notation "a" => (fun x : X ↦ τ (Sum.inl x))
local notation "b" => (fun x : X ↦ τ (Sum.inr x))
local notation "c" => Point.tip (o := o)

private theorem enlarge_nhds {p : P} {x : X} {F : Set P} (hp : p ∈ F)
    (ho : ∀ V, IsOpen V → x ∈ V → IsOpen (ι '' V ∪ F)) :
    ∀ U ∈ 𝓝 x, ι '' U ∪ F ∈ 𝓝 p := by
  intro U hu
  obtain ⟨V, hv, hv', hx⟩ := mem_nhds_iff.mp hu
  exact Filter.mem_of_superset ((ho V hv' hx).mem_nhds (.inr hp))
    (union_subset_union_left F (image_mono hv))

private theorem local_form (p : P) :
    IsOpen ({p} : Set P) ∨ ∃ (x : X) (F : Set P), ι x ⤳ p ∧ F.Finite ∧
      ∀ U ∈ 𝓝 x, ι '' U ∪ F ∈ 𝓝 p := by
  rcases p with x | (x | x) | z
  · refine .inr ⟨x, ∅, specializes_rfl, finite_empty, fun U hu ↦ ?_⟩
    rw [union_empty]
    exact oldEmbedding.isOpenMap.image_mem_nhds hu
  · refine .inr ⟨x, {a x}, specializes_iff_forall_open.mpr (fun _ h ↦ h.2.1 x),
      finite_singleton _, enlarge_nhds rfl ?_⟩
    intro V hv hx
    refine ⟨?_, by simp [hx], by simp⟩
    rwa [show ι ⁻¹' (ι '' V ∪ {a x}) = V by ext; simp]
  · refine .inl ⟨?_, by simp, by simp⟩
    rw [show ι ⁻¹' ({b x} : Set P) = ∅ by ext; simp]
    exact isOpen_empty
  · refine .inr ⟨z.val.1, {c z, a z.val.1, b z.val.2},
      specializes_iff_forall_open.mpr (fun _ h hz ↦ h.2.1 _ (h.2.2 z hz).1),
      by simp, enlarge_nhds (mem_insert _ _) ?_⟩
    intro V hv hx
    refine ⟨?_, by simp [hx], by simp⟩
    rwa [show ι ⁻¹' (ι '' V ∪ {c z, a z.val.1, b z.val.2}) = V by ext; simp]

/-- Adding incidence tags preserves countable tightness. -/
theorem tight (h : CountablyTightSpace X) : CountablyTightSpace P := by
  constructor
  intro A p hp
  rcases local_form p with ho | ⟨x, F, hsp, hf, hu⟩
  · obtain ⟨q, hq, ha⟩ := mem_closure_iff.mp hp _ ho rfl
    obtain rfl : q = p := hq
    exact ⟨{q}, singleton_subset_iff.mpr ha, countable_singleton _, subset_closure rfl⟩
  rw [← inter_union_sdiff A F, closure_union] at hp
  rcases hp with hp | hp
  · exact ⟨_, inter_subset_left, (hf.inter_of_right A).countable, hp⟩
  have hx : x ∈ closure (ι ⁻¹' A) := by
    apply mem_closure_iff_nhds.mpr
    intro U hU
    obtain ⟨y, hy, ha, hn⟩ := mem_closure_iff_nhds.mp hp _ (hu U hU)
    obtain ⟨t, ht, rfl⟩ := hy.resolve_right hn
    exact ⟨t, ht, ha⟩
  obtain ⟨C, hc, hcount, hcl⟩ := h.out _ _ hx
  exact ⟨ι '' C, image_subset_iff.mpr hc, hcount.image _,
    hsp.mem_closed isClosed_closure (image_closure_subset_closure_image
      oldEmbedding.continuous (mem_image_of_mem ι hcl))⟩

/-- Adding incidence tags preserves the α₁ property. -/
theorem alpha (h : Alpha.Space .one X) : Alpha.Space .one P := by
  constructor
  intro p s hs _
  rcases local_form p with ho | ⟨x, F, hsp, hf, hu⟩
  · exact False.elim ((hs 0).2.1 ((((hs 0).2.2 _ (ho.mem_nhds rfl)).union
      (finite_singleton p)).subset fun _ hy ↦ or_iff_not_imp_right.mpr fun hn ↦ ⟨hy, hn⟩))
  have almost (n : ℕ) (U : Set X) (hU : U ∈ 𝓝 x) : (s n \ ι '' U).Finite := by
    refine (((hs n).2.2 _ (hu U hU)).union hf).subset ?_
    exact fun _ hy ↦ or_iff_not_imp_right.mpr fun hn ↦
      ⟨hy.1, fun h ↦ hy.2 (h.resolve_right hn)⟩
  have rem (n : ℕ) : (s n \ range ι).Finite := by
    simpa only [image_univ] using almost n univ Filter.univ_mem
  let T := fun n ↦ ι ⁻¹' s n
  have hi : Function.Injective ι := oldEmbedding.injective
  have ht (n : ℕ) : (T n).Countable ∧ (T n).Infinite ∧ Alpha.Converges x (T n) := by
    refine ⟨(hs n).1.preimage hi, .of_image ι ?_, ?_⟩
    · dsimp only [T]
      rw [image_preimage_eq_inter_range]
      exact (hs n).2.1.inter_of_finite_sdiff (rem n)
    · intro U hU
      refine ((almost n U hU).preimage hi.injOn).subset fun _ hy ↦ ⟨hy.1, ?_⟩
      rintro ⟨t, ht, he⟩
      exact hy.2 (hi he ▸ ht)
  obtain ⟨A, ha, hc, hinf, hconv, hk⟩ := h.out x T ht (by simp)
  refine ⟨ι '' A, image_subset_iff.mpr ?_, hc.image _, hinf.image hi.injOn, ?_, ?_⟩
  · intro y hy
    obtain ⟨n, hn⟩ := mem_iUnion.mp (ha hy)
    exact mem_iUnion.mpr ⟨n, hn⟩
  · intro U hU
    have hv : ι ⁻¹' U ∈ 𝓝 x :=
      oldEmbedding.continuous.continuousAt.preimage_mem_nhds (hsp.nhds_le_nhds hU)
    refine ((hconv _ hv).image ι).subset ?_
    rintro _ ⟨⟨y, hy, rfl⟩, hn⟩
    exact ⟨y, ⟨hy, hn⟩, rfl⟩
  · change ∀ n, (T n \ A).Finite at hk
    intro n
    refine ((rem n).union ((hk n).image ι)).subset ?_
    intro y hy
    by_cases hr : y ∈ range ι
    · obtain ⟨t, rfl⟩ := hr
      exact .inr ⟨t, ⟨hy.1, fun h ↦ hy.2 (mem_image_of_mem _ h)⟩, rfl⟩
    · exact .inl ⟨hy.1, hr⟩

end TopologyByExample.IncidenceTags
