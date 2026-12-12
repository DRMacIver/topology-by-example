/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import Mathlib.SetTheory.Cardinal.Regular

/-!
# Adding a countable dense set to a Dowker space

Suppose continuum many clopen sets suffice to separate disjoint closed sets of a
Dowker space. Adjoin a countable set of isolated points, indexed by finite binary
patterns. At the old points require open traces and agreement with finitely many
coordinates on the new points. The old space is a closed subspace, and clopen
separators extend coordinate by coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.SeparableDowker

variable {X ι : Type}

/-- Countable subsets of a set of size at most continuum can be coded by reals. -/
theorem countableSubsets_le (h : #X ≤ 𝔠) : #{s : Set X // s.Countable} ≤ 𝔠 := by
  calc
    _ ≤ #{s : Set X // #s ≤ ℵ₀} :=
      mk_subtype_le_of_subset fun _ hs ↦ le_aleph0_iff_set_countable.mpr hs
    _ ≤ max #X ℵ₀ ^ ℵ₀ := mk_bounded_set_le X ℵ₀
    _ ≤ 𝔠 ^ ℵ₀ := power_le_power_right (max_le h aleph0_le_continuum)
    _ = 𝔠 := continuum_power_aleph0

private abbrev Code := Finset ℕ × Finset (Finset ℕ) × ℕ

open Classical in
private def trace (s : Set ℕ) (t : Finset ℕ) := t.filter fun n ↦ n ∈ s

private def reads (s : Set ℕ) (c : Code) : Prop := trace s c.1 ∈ c.2.1

private theorem realize (e : ι ↪ Set ℕ) (s : Finset ι) (p : ι → Prop) (n : ℕ) :
    ∃ c : Code, n ≤ c.2.2 ∧ ∀ i ∈ s, reads (e i) c ↔ p i := by
  classical
  have hsep (i j : ι) : ∃ k, (k ∈ e i ↔ k ∈ e j) → i = j := by
    by_contra! h
    exact (h 0).2 (e.injective (Set.ext fun k ↦ (h k).1))
  choose k hk using hsep
  let t := (s ×ˢ s).image (fun ij ↦ k ij.1 ij.2)
  let f := fun i ↦ trace (e i) t
  refine ⟨(t, (s.filter p).image f, n), le_rfl, fun i hi ↦ ?_⟩
  change f i ∈ (s.filter p).image f ↔ p i
  constructor
  · intro h
    obtain ⟨j, hj, he⟩ := Finset.mem_image.mp h
    obtain ⟨hjs, hp⟩ := Finset.mem_filter.mp hj
    have hkt : k j i ∈ t := Finset.mem_image.mpr ⟨(j, i), Finset.mem_product.mpr ⟨hjs, hi⟩, rfl⟩
    have hji := hk j i (by
      have := Finset.ext_iff.mp he (k j i)
      simpa [f, trace, hkt] using this)
    exact hji ▸ hp
  · exact fun hp ↦ Finset.mem_image.mpr ⟨i, Finset.mem_filter.mpr ⟨hi, hp⟩, rfl⟩

variable (U : ι → Set X) (e : ι ↪ Set ℕ)

private def Extension (_U : ι → Set X) (_e : ι ↪ Set ℕ) := X ⊕ Code

private def old (x : X) : Extension U e := Sum.inl x
private def fresh (c : Code) : Extension U e := Sum.inr c

variable [TopologicalSpace X]

private instance : TopologicalSpace (Extension U e) where
  IsOpen A := IsOpen (old U e ⁻¹' A) ∧ ∀ x, old U e x ∈ A →
    ∃ (s : Finset ι) (n : ℕ), ∀ c : Code, n ≤ c.2.2 →
      (∀ i ∈ s, reads (e i) c ↔ x ∈ U i) → fresh U e c ∈ A
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨∅, 0, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter A B hA hB := by
    classical
    refine ⟨hA.1.inter hB.1, fun x hx ↦ ?_⟩
    obtain ⟨s, n, hs⟩ := hA.2 x hx.1
    obtain ⟨t, m, ht⟩ := hB.2 x hx.2
    exact ⟨s ∪ t, max n m, fun c hc h ↦
      ⟨hs c (le_trans (le_max_left _ _) hc) fun i hi ↦ h i (Finset.mem_union_left _ hi),
        ht c (le_trans (le_max_right _ _) hc) fun i hi ↦ h i (Finset.mem_union_right _ hi)⟩⟩
  isOpen_sUnion D hD := by
    refine ⟨?_, fun x hx ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun A hA ↦ (hD A hA).1
    obtain ⟨A, hA, hxA⟩ := mem_sUnion.mp hx
    obtain ⟨s, n, hs⟩ := (hD A hA).2 x hxA
    exact ⟨s, n, fun c hc h ↦ mem_sUnion.mpr ⟨A, hA, hs c hc h⟩⟩

private theorem old_closed : IsClosedEmbedding (old U e) := by
  refine IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
    ⟨⟨fun _ h ↦ h.1⟩, Sum.inl_injective, fun A hA ↦ ?_⟩
  refine isOpen_compl_iff.mp ⟨?_, fun _ _ ↦ ⟨∅, 0, fun c _ _ ↦ ?_⟩⟩
  · rw [preimage_compl, preimage_image_eq _ (show Injective (old U e) from Sum.inl_injective)]
    exact hA.isOpen_compl
  · rintro ⟨_, _, h⟩
    cases h

private instance [T1Space X] : T1Space (Extension U e) where
  t1 z := by
    cases z with
    | inl x =>
      change IsClosed ({old U e x} : Set (Extension U e))
      simpa only [image_singleton] using
        (old_closed U e).isClosedMap _ (isClosed_singleton (x := x))
    | inr c =>
      refine isOpen_compl_iff.mp ⟨?_, fun _ _ ↦ ⟨∅, c.2.2 + 1, fun d hd _ h ↦ ?_⟩⟩
      · convert isOpen_univ using 1
        ext x
        exact iff_of_true (fun h ↦ by cases h) trivial
      · have he : d = c := Sum.inr.inj h
        exact Nat.not_succ_le_self _ (he ▸ hd)

private instance : SeparableSpace (Extension U e) := by
  refine ⟨range (fresh U e), countable_range _, dense_iff_inter_open.mpr ?_⟩
  rintro A hA ⟨z, hz⟩
  cases z with
  | inr c => exact ⟨_, hz, c, rfl⟩
  | inl x =>
    obtain ⟨s, n, hs⟩ := hA.2 x hz
    obtain ⟨c, hn, hc⟩ := realize e s (fun i ↦ x ∈ U i) n
    exact ⟨_, hs c hn hc, c, rfl⟩

private def cut (i : ι) : Set (Extension U e) :=
  {z | Sum.elim (fun x ↦ x ∈ U i) (reads (e i)) z}

private theorem cut_clopen (i : ι) (hi : IsClopen (U i)) : IsClopen (cut U e i) := by
  classical
  refine ⟨isOpen_compl_iff.mp ⟨hi.isClosed.isOpen_compl, fun x hx ↦
    ⟨{i}, 0, fun c _ hc h ↦ hx ((hc i (Finset.mem_singleton_self _)).mp h)⟩⟩,
    hi.isOpen, fun x hx ↦
      ⟨{i}, 0, fun c _ hc ↦ (hc i (Finset.mem_singleton_self _)).mpr hx⟩⟩

private theorem isolated (A : Set (Extension U e)) :
    IsOpen (A ∩ (range (old U e))ᶜ) := by
  have h x : old U e x ∉ A ∩ (range (old U e))ᶜ := fun hx ↦ hx.2 ⟨x, rfl⟩
  exact ⟨by rw [show old U e ⁻¹' (A ∩ (range (old U e))ᶜ) = ∅ from
    eq_empty_iff_forall_notMem.mpr h]; exact isOpen_empty, fun x hx ↦ (h x hx).elim⟩

private theorem separate {A B : Set (Extension U e)} (hA : IsClosed A) (hB : IsClosed B)
    (hd : Disjoint A B) (i : ι) (hi : IsClopen (U i)) (ha : old U e ⁻¹' A ⊆ U i)
    (hb : Disjoint (U i) (old U e ⁻¹' B)) : SeparatedNhds A B := by
  let Q := cut U e i
  let D := (range (old U e))ᶜ
  have hQ : IsClopen Q := cut_clopen U e i hi
  refine ⟨(Q \ B) ∪ (A ∩ D), (Qᶜ \ A) ∪ (B ∩ D),
    (hQ.isOpen.sdiff hB).union (isolated U e A),
    (hQ.compl.isOpen.sdiff hA).union (isolated U e B), ?_, ?_, ?_⟩
  · intro z hz
    by_cases h : z ∈ range (old U e)
    · obtain ⟨x, rfl⟩ := h
      exact Or.inl ⟨ha hz, disjoint_left.mp hd hz⟩
    exact Or.inr ⟨hz, h⟩
  · intro z hz
    by_cases h : z ∈ range (old U e)
    · obtain ⟨x, rfl⟩ := h
      exact Or.inl ⟨disjoint_right.mp hb hz, disjoint_right.mp hd hz⟩
    exact Or.inr ⟨hz, h⟩
  · exact disjoint_left.mpr fun _ h k ↦ h.elim
      (fun a ↦ k.elim (fun b ↦ b.1 a.1) (fun b ↦ a.2 b.1))
      (fun a ↦ k.elim (fun b ↦ b.2 a.1) (fun b ↦ disjoint_left.mp hd a.1 b.1))

/-- A Dowker space with a family of at most continuum many clopen separators has
a separable Dowker extension. Only the sets actually used need be clopen. -/
theorem of_separators [T1Space X] (hX : ¬ CountablyParacompactSpace X) (hι : #ι ≤ 𝔠)
    (hU : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      ∃ i, IsClopen (U i) ∧ ((A ⊆ U i ∧ Disjoint (U i) B) ∨ (B ⊆ U i ∧ Disjoint (U i) A))) :
    OpenProblems.SetTheoreticFlagship.SeparableDowkerSpaceZfc := by
  have he : Nonempty (ι ↪ Set ℕ) := by
    change #ι ≤ #(Set ℕ)
    rwa [mk_set, mk_nat, two_power_aleph0]
  obtain ⟨e⟩ := he
  refine ⟨Extension U e, inferInstance, ⟨⟨?_⟩, inferInstance, fun h ↦
    hX (old_closed U e).countablyParacompactSpace⟩, inferInstance⟩
  intro A B hA hB hd
  have hc := (old_closed U e).continuous
  obtain ⟨i, hi, h | h⟩ := hU _ _ (hA.preimage hc) (hB.preimage hc) (hd.preimage _)
  · exact separate U e hA hB hd i hi h.1 h.2
  · exact (separate U e hB hA hd.symm i hi h.1 h.2).symm

end TopologyByExample.SeparableDowker
