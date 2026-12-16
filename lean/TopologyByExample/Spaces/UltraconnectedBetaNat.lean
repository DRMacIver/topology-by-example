/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.CompactHausdorff.Bundle01
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties

/-!
# An ultraconnected space containing `βℕ` without convergent sequences

Add to `βℕ` one point `b_A` for each finite set `A` of ultrafilters. A set `U` is open when its
trace on `βℕ` is open and, whenever `b_A ∈ U`, it contains every point of `A` and every `b_B` with
`B ⊆ A`. The trace of this topology on `βℕ` is the usual one, and `βℕ` is an open subspace.

* The point `b_{A ∪ B}` lies in the closure of each of `b_A` and `b_B` (and `x ∈ βℕ` behaves like
  `b_{x}`), so the closures of any two points meet: the space is ultraconnected.
* Each point `z` has the neighbourhoods `V ∪ {b_B : B ⊆ A}` with `V` open in `βℕ` containing the
  finite set `A` attached to `z`. An injective sequence converging to `z` has infinitely many
  terms in `βℕ`; since `βℕ` is sequentially discrete, an open set `V ⊇ A` misses infinitely many
  of them, which is impossible.

The declarations are in the namespace `TopologyByExample.UltraconnectedBetaNat`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.UltraconnectedBetaNat

/-- `βℕ` together with a point for each finite set of ultrafilters. -/
def UB : Type := Ultrafilter ℕ ⊕ Finset (Ultrafilter ℕ)

/-- The points of `βℕ`. -/
def pt (x : Ultrafilter ℕ) : UB := Sum.inl x

/-- The added points. -/
def b (A : Finset (Ultrafilter ℕ)) : UB := Sum.inr A

theorem pt_injective : Function.Injective pt := Sum.inl_injective

theorem pt_ne_b (x : Ultrafilter ℕ) (A : Finset (Ultrafilter ℕ)) : pt x ≠ b A := Sum.inl_ne_inr

instance : TopologicalSpace UB where
  IsOpen U := IsOpen (pt ⁻¹' U) ∧ ∀ A, b A ∈ U → (∀ x ∈ A, pt x ∈ U) ∧ ∀ B ⊆ A, b B ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨fun _ _ ↦ trivial, fun _ _ ↦ trivial⟩⟩
  isOpen_inter U V hU hV := ⟨hU.1.inter hV.1, fun A hA ↦
    ⟨fun x hx ↦ ⟨(hU.2 A hA.1).1 x hx, (hV.2 A hA.2).1 x hx⟩,
      fun B hB ↦ ⟨(hU.2 A hA.1).2 B hB, (hV.2 A hA.2).2 B hB⟩⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun A hA ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · obtain ⟨U, hU, hAU⟩ := mem_sUnion.1 hA
      exact ⟨fun x hx ↦ mem_sUnion.2 ⟨U, hU, ((hS U hU).2 A hAU).1 x hx⟩,
        fun B hB ↦ mem_sUnion.2 ⟨U, hU, ((hS U hU).2 A hAU).2 B hB⟩⟩

/-- The finite set attached to a point. -/
def F : UB → Finset (Ultrafilter ℕ)
  | Sum.inl x => {x}
  | Sum.inr A => A

/-- The basic neighbourhood `V ∪ {b_B : B ⊆ A}`. -/
def nbhd (V : Set (Ultrafilter ℕ)) (A : Finset (Ultrafilter ℕ)) : Set UB :=
  pt '' V ∪ {z | ∃ B ⊆ A, z = b B}

theorem isOpen_nbhd {V : Set (Ultrafilter ℕ)} (hV : IsOpen V) {A : Finset (Ultrafilter ℕ)}
    (hA : ↑A ⊆ V) : IsOpen (nbhd V A) := by
  refine ⟨?_, fun C hC ↦ ?_⟩
  · convert hV using 1
    ext x
    simp only [nbhd, mem_preimage, mem_union, mem_image, pt_injective.eq_iff, exists_eq_right,
      mem_ofPred_eq]
    constructor
    · rintro (h | ⟨B, -, h⟩)
      · exact h
      · exact absurd h (pt_ne_b x B)
    · exact Or.inl
  · have hCA : C ⊆ A := by
      rcases hC with ⟨x, -, hx⟩ | ⟨B, hB, hBC⟩
      · exact absurd hx (pt_ne_b x C)
      · rwa [show C = B from Sum.inr_injective hBC]
    exact ⟨fun x hx ↦ Or.inl ⟨x, hA (hCA hx), rfl⟩, fun B hB ↦ Or.inr ⟨B, hB.trans hCA, rfl⟩⟩

theorem mem_nbhd (z : UB) {V : Set (Ultrafilter ℕ)} (hV : ↑(F z) ⊆ V) : z ∈ nbhd V (F z) := by
  rcases z with x | A
  · exact Or.inl ⟨x, hV (by simp [F]), rfl⟩
  · exact Or.inr ⟨A, subset_rfl, rfl⟩

theorem isOpen_image_pt {V : Set (Ultrafilter ℕ)} (hV : IsOpen V) : IsOpen (pt '' V) := by
  refine ⟨by rwa [pt_injective.preimage_image], fun A hA ↦ ?_⟩
  obtain ⟨x, -, hx⟩ := hA
  exact absurd hx (pt_ne_b x A)

instance : ContainsBetaNat UB := by
  refine ⟨⟨pt, ?_⟩⟩
  refine (IsOpenEmbedding.of_continuous_injective_isOpenMap ?_ pt_injective
    fun V hV ↦ isOpen_image_pt hV).isEmbedding
  exact continuous_def.2 fun U hU ↦ hU.1

/-- `b_C` lies in the closure of every point whose finite set is contained in `C`. -/
theorem b_mem_closure {a : UB} {C : Finset (Ultrafilter ℕ)} (h : F a ⊆ C) :
    b C ∈ closure {a} := by
  rw [mem_closure_iff]
  intro U hU hCU
  refine ⟨a, ?_, rfl⟩
  rcases a with x | A
  · exact (hU.2 C hCU).1 x (h (by simp [F]))
  · exact (hU.2 C hCU).2 A h

instance : UltraconnectedSpace UB := by
  classical
  refine ⟨fun x y ↦ ⟨b (F x ∪ F y), b_mem_closure Finset.subset_union_left,
    b_mem_closure Finset.subset_union_right⟩⟩

/-- An infinite set of ultrafilters and a finite set `A`: some open `V ⊇ A` misses infinitely
many points of the infinite set. -/
theorem exists_isOpen_superset {W : Set (Ultrafilter ℕ)} (hW : W.Infinite)
    (A : Finset (Ultrafilter ℕ)) : ∃ V, IsOpen V ∧ ↑A ⊆ V ∧ (W \ V).Infinite := by
  classical
  have : SequentiallyDiscreteSpace (Ultrafilter ℕ) := by
    have := StoneCechNaturals.extremallyDisconnected
    exact SequentiallyDiscreteSpace.of_extremallyDisconnected
  induction A using Finset.induction_on with
  | empty => exact ⟨∅, isOpen_empty, by simp, by simpa using hW⟩
  | insert a A _ ih =>
    obtain ⟨V, hV, hAV, hWV⟩ := ih
    obtain ⟨U, hU, haU, hWU⟩ := CoarseBetaSpace.exists_isOpen_infinite_diff hWV a
    refine ⟨V ∪ U, hV.union hU, ?_, by rwa [← sdiff_sdiff]⟩
    rw [Finset.coe_insert, insert_subset_iff]
    exact ⟨Or.inr haU, hAV.trans subset_union_left⟩

theorem not_hasNontrivialConvergentSequence : ¬HasNontrivialConvergentSequence UB := by
  rintro ⟨u, z, hu, hz⟩
  set A := F z
  set W := {x | pt x ∈ range u}
  have hT : {n | u n ∈ {w | ∃ B ⊆ A, w = b B}}.Finite := by
    refine Set.Finite.preimage hu.injOn ?_
    refine ((A.powerset.finite_toSet).image b).subset ?_
    rintro _ ⟨B, hB, rfl⟩
    exact ⟨B, by simpa using hB, rfl⟩
  have hev₀ := hz ((isOpen_nbhd isOpen_univ (subset_univ _)).mem_nhds
    (mem_nbhd z (subset_univ _)))
  rw [← Nat.cofinite_eq_atTop] at hev₀
  have h0 : {n | u n ∉ nbhd univ A}.Finite := Filter.mem_cofinite.1 hev₀
  have hN : {n | u n ∉ range pt}.Finite := by
    refine (h0.union hT).subset fun n hn ↦ ?_
    by_contra h
    simp only [mem_union, mem_ofPred_eq, not_or] at h
    rcases not_not.1 h.1 with ⟨x, -, hx⟩ | hb
    · exact hn ⟨x, hx⟩
    · exact h.2 hb
  have hW : W.Infinite := by
    intro hWf
    have h1 : {n | u n ∈ pt '' W}.Finite := (hWf.image pt).preimage hu.injOn
    refine (infinite_univ (α := ℕ)) ((h1.union hN).subset fun n _ ↦ ?_)
    by_cases h : u n ∈ range pt
    · obtain ⟨x, hx⟩ := h
      exact Or.inl ⟨x, ⟨n, hx.symm⟩, hx⟩
    · exact Or.inr h
  obtain ⟨V, hV, hAV, hWV⟩ := exists_isOpen_superset hW A
  have hev := hz ((isOpen_nbhd hV hAV).mem_nhds (mem_nbhd z hAV))
  rw [← Nat.cofinite_eq_atTop] at hev
  have hM : {n | u n ∈ pt '' (W \ V)}.Infinite := by
    intro hMf
    refine (hWV.image pt_injective.injOn) ((hMf.image u).subset ?_)
    rintro _ ⟨w, hw, rfl⟩
    obtain ⟨n, hn⟩ := hw.1
    exact ⟨n, ⟨w, hw, hn.symm⟩, hn⟩
  refine hM ((Filter.mem_cofinite.1 hev).subset fun n hn ↦ ?_)
  obtain ⟨w, hw, hwn⟩ := hn
  change u n ∉ nbhd V A
  rw [← hwn]
  rintro (⟨v, hv, hvw⟩ | ⟨B, -, hB⟩)
  · exact hw.2 (pt_injective hvw ▸ hv)
  · exact pt_ne_b w B hB

end TopologyByExample.UltraconnectedBetaNat
