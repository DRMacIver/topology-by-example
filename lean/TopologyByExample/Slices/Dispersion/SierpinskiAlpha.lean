/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Sierpinski
public import TopologyByExample.Slices.Dispersion.Alpha
import Mathlib.Tactic.TypeStar

/-!
# Amalgamating converging sets in the Sierpiński product

The projection has finite fibres. Amalgamate the projected sets, then retain only
points whose second coordinates belong to the least neighbourhood of the limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.PilotSierpinski

open Pilot

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem finite_lift {S : Set X} (hs : S.Finite) :
    ((Prod.fst : X × Prop → X) ⁻¹' S).Finite :=
  (hs.prod (toFinite (univ : Set Prop))).subset fun _ h ↦ ⟨h, trivial⟩

private theorem project {s : Set (X × Prop)} {z : X × Prop}
    (h : ∀ U ∈ 𝓝 z, (s \ U).Finite) (V : Set X) (hv : V ∈ 𝓝 z.1) :
    (Prod.fst '' s \ V).Finite := by
  refine ((h _ (continuous_fst.continuousAt.preimage_mem_nhds hv)).image Prod.fst).subset ?_
  rintro _ ⟨⟨a, ha, rfl⟩, hb⟩
  exact ⟨a, ⟨ha, hb⟩, rfl⟩

/-- The α₁ property passes from the base to the product. -/
theorem alphaOne (h : AlphaOne X) : AlphaOne (X × Prop) := by
  intro z s hs
  have hi (n : ℕ) : (Prod.fst '' s n).Infinite := fun hf ↦
    (hs n).2.1 ((finite_lift hf).subset (subset_preimage_image _ _))
  obtain ⟨B, _, _, _, hb, hm⟩ := h z.1 (fun n ↦ Prod.fst '' s n)
    (fun n ↦ ⟨(hs n).1.image _, hi n, project (hs n).2.2⟩)
  let V : Set Prop := {p | p ⤳ z.2}
  have hv : V ∈ 𝓝 z.2 := by
    by_cases hp : z.2
    · refine mem_of_superset (isOpen_singleton_true.mem_nhds (eq_true hp)) ?_
      rintro p (he : p = True)
      exact show p ⤳ z.2 by rw [he, eq_true hp]
    · refine mem_of_superset univ_mem fun p _ ↦ ?_
      change p ⤳ z.2
      rw [eq_false hp, Specializes, nhds_false]
      exact le_top
  let A := (⋃ n, s n) ∩ (B ×ˢ V)
  have ha : A ⊆ ⋃ n, s n := inter_subset_left
  have hf (n : ℕ) : (s n \ A).Finite := by
    refine ((finite_lift (hm n)).union
      ((hs n).2.2 _ (continuous_snd.continuousAt.preimage_mem_nhds hv))).subset ?_
    rintro y ⟨hy, hen⟩
    by_cases he : y.1 ∈ B
    · exact Or.inr ⟨hy, fun hy' ↦ hen ⟨mem_iUnion.mpr ⟨n, hy⟩, he, hy'⟩⟩
    exact Or.inl ⟨mem_image_of_mem _ hy, he⟩
  refine ⟨A, ha, (countable_iUnion fun n ↦ (hs n).1).mono ha,
    ((hs 0).2.1.sdiff (hf 0)).mono
      (fun _ hz ↦ by by_contra k; exact hz.2 ⟨hz.1, k⟩), ?_, hf⟩
  intro U hu
  obtain ⟨L, hl, ho, hz⟩ := mem_nhds_iff.mp hu
  obtain ⟨P, Q, hP, hQ, hp, hq, hs⟩ := isOpen_prod_iff.mp ho z.1 z.2 hz
  refine (finite_lift (hb _ (hP.mem_nhds hp))).subset ?_
  rintro y ⟨⟨_, hy, hy'⟩, hn⟩
  exact ⟨hy, fun he ↦ hn (hl (hs ⟨he, Specializes.mem_open hy' hQ hq⟩))⟩

/-- Restriction to the upper level reflects α₁. -/
theorem alphaOne_iff : AlphaOne (X × Prop) ↔ AlphaOne X := by
  refine ⟨?_, alphaOne⟩
  intro h x s hs
  let i := level (X := X) True
  have hi := embedding_level (X := X) True
  obtain ⟨A, ha, hc, hn, ht, hm⟩ := h (i x) (fun n ↦ i '' s n)
    (fun n ↦ ⟨(hs n).1.image _, (hs n).2.1.image hi.injective.injOn, fun V hv ↦ by
      refine (((hs n).2.2 _ (hi.continuous.continuousAt.preimage_mem_nhds hv)).image i).subset ?_
      rintro _ ⟨⟨y, hy, rfl⟩, he⟩
      exact ⟨_, ⟨hy, he⟩, rfl⟩⟩)
  refine ⟨Prod.fst '' A, ?_, hc.image _, fun hf ↦ hn ((finite_lift hf).subset
    (subset_preimage_image _ _)), project ht, fun n ↦ ?_⟩
  · rintro _ ⟨y, hy, rfl⟩
    obtain ⟨n, w, hw, rfl⟩ := mem_iUnion.mp (ha hy)
    exact mem_iUnion.mpr ⟨n, hw⟩
  · refine ((hm n).image Prod.fst).subset ?_
    exact fun y hy ↦ ⟨i y, ⟨mem_image_of_mem i hy.1, fun e ↦ hy.2 ⟨i y, e, rfl⟩⟩, rfl⟩

end TopologyByExample.PilotSierpinski
