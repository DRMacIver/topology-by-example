/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoKSubgroup
public import TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaSelection
import all TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Theorems.AlphaProductsClosed
import TopologyByExample.Theorems.AlphaTwoUpgradeCompact
import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# Compact subgroup tests in nonarchimedean k-Menger groups

Under α₄ a compact subgroup has α₁. Thus, for each of the four
stronger α-properties, it is enough to find a coset of a compact
subgroup meeting the rows in the prescribed way. Conversely the
k-Menger property gives such a coset from any converging selection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.CompactTails

open CoverGames

universe u


variable {G : Type u} [TopologicalSpace G] [AddGroup G] [NonarchimedeanAddGroup G]

/-- A countably infinite set converging to x lies almost entirely in a
compact subgroup translated to x. -/
theorem coset (h : Wins .compact .fin .sequence G)
    {x : G} {A : Set G} (hc : A.Countable) (hi : A.Infinite) (ht : Converges x A) :
    ∃ K : AddSubgroup G, IsCompact (K : Set G) ∧ (A \ {y | y - x ∈ K}).Finite := by
  have : Countable A := hc.to_subtype
  have : Infinite A := hi.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ A) := nonempty_equiv_of_countable
  let t : ℕ → G := Subtype.val ∘ e
  have he : Injective t := Subtype.val_injective.comp e.injective
  have hu : Tendsto t atTop (𝓝 x) := by
    rw [← Nat.cofinite_eq_atTop]
    exact fun V hv ↦ mem_cofinite.mpr (((ht V hv).preimage he.injOn).subset
      fun n hn ↦ ⟨(e n).property, hn⟩)
  let s (n) := t n - x
  have hs : Tendsto s atTop (𝓝 0) := by
    simpa [s] using hu.sub (tendsto_const_nhds (x := x))
  obtain ⟨n, hn⟩ := compact_tail h hs
  refine ⟨tail s n, hn, ((finite_Iio n).image t).subset ?_⟩
  rintro y ⟨hy, hnot⟩
  obtain ⟨i, hi⟩ := e.surjective ⟨y, hy⟩
  have hiy : t i = y := congrArg Subtype.val hi
  refine ⟨i, show i < n from lt_of_not_ge (fun hle ↦ hnot ?_), hiy⟩
  change y - x ∈ tail s n
  rw [← hiy]
  exact tail_mem hle

omit [TopologicalSpace G] [AddGroup G] [NonarchimedeanAddGroup G] in
private theorem keep {S : ℕ → Set G} {A B : Set G} {k : Kind} (hk : k ≠ .four)
    (h : Captures S A k) (hf : ∀ n, ((S n ∩ A) \ B).Finite) : Captures S B k := by
  have almost (n) (hn : (S n \ A).Finite) : (S n \ B).Finite := by
    refine (hn.union (hf n)).subset ?_
    rintro x ⟨hx, he⟩
    by_cases ha : x ∈ A
    · exact .inr ⟨⟨hx, ha⟩, he⟩
    exact .inl ⟨hx, ha⟩
  have often (n) (hn : (S n ∩ A).Infinite) : (S n ∩ B).Infinite := by
    refine (hn.sdiff (hf n)).mono ?_
    exact fun x hx ↦ ⟨hx.1.1, by_contra fun he ↦ hx.2 ⟨hx.1, he⟩⟩
  cases k <;> simp only [Captures] at h ⊢
  · exact fun n ↦ almost n (h n)
  · exact h.mono fun n hn ↦ almost n hn
  · exact fun n ↦ often n (h n)
  · exact h.mono fun n hn ↦ often n hn
  exact (hk rfl).elim

/-- In an α₄ group an entire coset of a compact subgroup can be
replaced by a converging set, with only finitely many losses per row. -/
private theorem thin [Space .four G] {x : G} {S : ℕ → Set G} (hs : Rows x S)
    (K : AddSubgroup G) (hc : IsCompact (K : Set G)) :
    ∃ A, Converges x A ∧ ∀ n, ((S n ∩ {y | y - x ∈ K}) \ A).Finite := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc
  have : AdmitsTopologicalGroupStructure K :=
    PolishSpaces.admitsTopologicalGroupStructure_of_addGroup
  have : Space .four K := of_embedding IsEmbedding.subtypeVal
  have ho : Space .one K := CompactGroup.one_of_omega fun _ _ ↦ isClosed_closure.isCompact
  let e : K → G := fun z ↦ z.val + x
  have he : IsEmbedding e := (Homeomorph.addRight x).isEmbedding.comp IsEmbedding.subtypeVal
  have h0 : e 0 = x := zero_add x
  have htrace (n) : (e ⁻¹' S n).Countable ∧ Converges 0 (e ⁻¹' S n) :=
    ⟨(hs n).1.preimage he.injective,
      (show Converges (e 0) (S n) from h0.symm ▸ (hs n).2.2).trace he⟩
  obtain ⟨A, -, ha, hf⟩ := one_allow_finite ho 0 _ htrace
  refine ⟨e '' A, h0 ▸ ha.map he.continuous, fun n ↦ ((hf n).image e).subset ?_⟩
  rintro z ⟨⟨hz, hm⟩, he'⟩
  let y : K := ⟨z - x, hm⟩
  have hey : e y = z := sub_add_cancel _ _
  exact ⟨y, ⟨show e y ∈ S n from hey.symm ▸ hz, fun hy ↦ he' ⟨y, hy, hey⟩⟩, hey⟩

/-- All α-properties stronger than α₄ are tested by compact subgroup cosets. -/
theorem criterion [Space .four G] (h : Wins .compact .fin .sequence G)
    (k : Kind) (hk : k ≠ .four) :
    Space k G ↔ ∀ (x : G) (S : ℕ → Set G), Rows x S →
      (k = .half → Pairwise (Disjoint on S)) →
      ∃ K : AddSubgroup G, IsCompact (K : Set G) ∧ Captures S {y | y - x ∈ K} k := by
  constructor
  · intro ha x S hs hd
    obtain ⟨A, -, hc, hi, ht, he⟩ := ha.out x S hs hd
    obtain ⟨K, hK, hf⟩ := coset h hc hi ht
    exact ⟨K, hK, keep hk he fun _ ↦ hf.subset (sdiff_subset_sdiff_left inter_subset_right)⟩
  intro htest
  by_contra hn
  obtain ⟨x, S, hs, hd, hf⟩ := failure hn
  obtain ⟨K, hc, he⟩ := htest x S hs hd
  obtain ⟨A, ht, ha⟩ := thin hs K hc
  exact hf A ht (keep hk he ha)

end TopologyByExample.Alpha.CompactTails
