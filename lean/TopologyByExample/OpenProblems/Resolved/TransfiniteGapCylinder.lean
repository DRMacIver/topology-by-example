/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapLists
import Mathlib.Tactic

/-!
# Relative exactness over a compact cylinder

The prism identity transports relative exactness between sufficiently close
slices. Compactness makes the time step uniform over the whole base and its
closed subspace. Connectedness of the interval then compares the two ends.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Gap

namespace Lists
open Filter Topology Set
open scoped unitInterval

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Vanishing on sufficiently small tuples at every point of a set. -/
def Away (a : Co X) (A : Set X) : Prop :=
  ∀ p ∈ A, ∃ U ∈ 𝓝 p, ZeroOn a U

/-- A primitive which vanishes near a specified subspace. -/
def Trivial (a : Co X) (A : Set X) : Prop :=
  ∃ b : Co X, Away b A ∧ Away (a + d b) univ

omit [TopologicalSpace X] in
/-- Sums preserve local vanishing. -/
theorem ZeroOn.add {a b : Co X} {U : Set X} (ha : ZeroOn a U) (hb : ZeroOn b U) :
    ZeroOn (a + b) U := fun w hw ↦ by rw [Pi.add_apply, ha _ hw, hb _ hw, add_zero]

omit [TopologicalSpace X] in
/-- Restrict the patch. -/
theorem ZeroOn.mono {a : Co X} {U V : Set X} (ha : ZeroOn a U) (e : V ⊆ U) : ZeroOn a V :=
  fun w hw ↦ ha w (fun x hx ↦ e (hw x hx))

/-- Addition preserves vanishing near a subset. -/
theorem Away.add {a b : Co X} {A : Set X} (ha : Away a A) (hb : Away b A) :
    Away (a + b) A := by
  intro p hp
  obtain ⟨U, hu, he⟩ := ha p hp
  obtain ⟨V, hv, hf⟩ := hb p hp
  exact ⟨U ∩ V, inter_mem hu hv, (he.mono inter_subset_left).add (hf.mono inter_subset_right)⟩

/-- The zero cochain vanishes everywhere. -/
theorem away_zero (A : Set X) : Away 0 A :=
  fun _ _ ↦ ⟨univ, univ_mem, fun _ _ ↦ rfl⟩

/-- Pullback preserves vanishing. -/
theorem Away.pre {a : Co Y} {A : Set Y} {B : Set X} {f : X → Y} (ha : Away a A)
    (hf : Continuous f) (hm : MapsTo f B A) : Away (Lists.pre f a) B := by
  intro p hp
  obtain ⟨U, hu, he⟩ := ha (f p) (hm hp)
  refine ⟨f ⁻¹' U, hf.continuousAt hu, fun w hw ↦ he (w.map f) ?_⟩
  intro y hy
  obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hy
  exact hw x hx

/-- Coboundaries preserve vanishing. -/
theorem Away.d {a : Co X} {A : Set X} (ha : Away a A) : Away (Lists.d a) A := by
  intro p hp
  obtain ⟨U, hu, he⟩ := ha p hp
  exact ⟨U, hu, he.d⟩

/-- Multiplying by any bit preserves vanishing. -/
theorem Away.times {a : Co X} {A : Set X} (ha : Away a A) (q : X → Bit) :
    Away (Lists.times q a) A := by
  intro p hp
  obtain ⟨U, hu, he⟩ := ha p hp
  refine ⟨U, hu, ?_⟩
  rintro (_ | ⟨x, l⟩) hl
  · rfl
  · rw [Lists.times, he _ hl, mul_zero]

/-- The horizontal inclusion at time t. -/
def atTime (t : I) (x : X) : X × I := (x, t)

/-- Horizontal inclusions are continuous. -/
theorem continuous_time (t : I) : Continuous (atTime (X := X) t) :=
  continuous_id.prodMk continuous_const

private theorem near_strip {A : Set X} (hA : IsCompact A) {a : Co (X × I)}
    (ha : Away a (A ×ˢ univ)) (t : I) :
    ∀ᶠ s in 𝓝 t, ∀ p ∈ A, ∃ U ∈ 𝓝 p, ∃ V : Set I, t ∈ V ∧ s ∈ V ∧ ZeroOn a (U ×ˢ V) := by
  let W : Set (X × I) := {z | ∃ U ∈ 𝓝 z.1, ∃ V : Set I, t ∈ V ∧ z.2 ∈ V ∧ ZeroOn a (U ×ˢ V)}
  have hin : A ×ˢ {t} ⊆ interior W := by
    rintro ⟨p, s⟩ ⟨hp, hs⟩
    change s = t at hs
    subst s
    obtain ⟨B, hb, hB⟩ := ha (p, t) ⟨hp, mem_univ _⟩
    obtain ⟨U, hu, V, hv, he⟩ := mem_nhds_prod_iff.mp hb
    refine mem_interior_iff_mem_nhds.mpr <|
      mem_of_superset (prod_mem_nhds (interior_mem_nhds.mpr hu) hv) ?_
    rintro ⟨x, r⟩ ⟨hx, hr⟩
    exact ⟨U, mem_interior_iff_mem_nhds.mp hx, V, mem_of_mem_nhds hv, hr, hB.mono he⟩
  obtain ⟨_, V, _, hv, hu, ht, he⟩ := generalized_tube_lemma hA isCompact_singleton
    isOpen_interior hin
  filter_upwards [hv.mem_nhds (ht (mem_singleton t))] with s hs p hp
  exact show (p, s) ∈ W from interior_subset (he ⟨hu hp, hs⟩)

private theorem strip {A : Set X} (hA : IsCompact A) [CompactSpace X] {a : Co (X × I)}
    (ha : Away a (A ×ˢ univ)) (hd : Away (d a) univ) (t : I) :
    ∀ᶠ s in 𝓝 t, Trivial (pre (atTime t) a + pre (atTime s) a) A := by
  have he : Away (d a) ((univ : Set X) ×ˢ univ) := fun p _ ↦ hd p (mem_univ _)
  filter_upwards [near_strip hA ha t, near_strip isCompact_univ he t] with s hs hg
  refine ⟨prism (atTime t) (atTime s) a, ?_, ?_⟩
  · intro p hp
    obtain ⟨U, hu, V, ht, hv, hz⟩ := hs p hp
    exact ⟨U, hu, fun w hw ↦ prism_zero hz w (fun x hx ↦ ⟨hw x hx, ht⟩)
      (fun x hx ↦ ⟨hw x hx, hv⟩)⟩
  · intro p hp
    obtain ⟨U, hu, V, ht, hv, hz⟩ := hg p hp
    refine ⟨U, hu, fun w hw ↦ ?_⟩
    have eq := prism_zero (f := atTime t) (g := atTime s) hz w (fun x hx ↦ ⟨hw x hx, ht⟩)
      (fun x hx ↦ ⟨hw x hx, hv⟩)
    simp only [Pi.add_apply, ← prism_identity, eq]
    grind only

/-- A coboundary difference transports relative exactness. -/
theorem transport {a b : Co X} {A : Set X} (he : Trivial (a + b) A) (ha : Trivial a A) :
    Trivial b A := by
  obtain ⟨g, hg, eg⟩ := he
  obtain ⟨f, hf, ef⟩ := ha
  refine ⟨g + f, hg.add hf, ?_⟩
  have e : b + d (g + f) = a + b + d g + (a + d f) := by
    rw [d_add]
    funext w
    simp only [Pi.add_apply]
    grind only
  rw [e]
  exact eg.add ef

/-- Exactness at one end of a relative cocycle implies exactness at the other. -/
theorem ends [CompactSpace X] {A : Set X} (hA : IsCompact A) {a : Co (X × I)}
    (ha : Away a (A ×ˢ univ)) (hd : Away (d a) univ)
    (h : Trivial (pre (atTime 0) a) A) : Trivial (pre (atTime 1) a) A := by
  let S : Set I := {t | Trivial (pre (atTime t) a) A}
  have hc : IsClopen S := by
    constructor
    · apply isOpen_compl_iff.mp
      refine isOpen_iff_mem_nhds.mpr fun t ht ↦ ?_
      filter_upwards [strip hA ha hd t] with s hs
      rw [add_comm] at hs
      exact fun hm ↦ ht (transport hs hm)
    · refine isOpen_iff_mem_nhds.mpr fun t ht ↦ ?_
      filter_upwards [strip hA ha hd t] with s hs
      exact transport hs ht
  exact show (1 : I) ∈ S from (hc.eq_univ ⟨0, h⟩).symm.subset (mem_univ _)

end Lists
end TopologyByExample.OpenProblems.Resolved.Gap
