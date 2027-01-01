/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequentialCore
import all TopologyByExample.Theorems.DimensionOneCompactSupports
import Mathlib.Tactic.FinCases
import Mathlib.Data.Fin.VecNotation

/-!
# Binary shrinkings near a compact sequential image

Let a decreasing sequence of closed sets have empty intersection. When
covering a sufficiently late term by two open sets, one can arrange
disjointness on a neighbourhood of a prescribed compact sequential image
provided the part requiring the first open set misses a later term.

First combine counterexamples on disjoint closed bands into a single
three-set cover. The third member protects the compact part of the core.
Away from that part a late tail can be avoided. A second application of
dimension one removes the boundedness requirement on the whole domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.TailDimension

variable {X : Type*} [TopologicalSpace X] {D : ℕ → Set X} {K : Set X}

/-- A shrinking over a closed domain, disjoint on a neighbourhood of the test set. -/
@[expose] def SplitNear (K B U V : Set X) : Prop :=
  ∃ P Q O : Set X, IsOpen P ∧ IsOpen Q ∧ IsOpen O ∧ P ⊆ U ∧ Q ⊆ V ∧
    B ⊆ P ∪ Q ∧ K ⊆ O ∧ ∀ x ∈ O, x ∈ P → x ∉ Q

private theorem avoid_complement (hd : Antitone D) (hk : IsCompact K)
    {O : Set X} (ho : IsOpen O) (h : K ∩ Core D ⊆ O) :
    ∃ (n : ℕ) (T : Set X), IsOpen T ∧ D n ⊆ T ∧ K ⊆ O ∪ (closure T)ᶜ := by
  let L := K ∩ Oᶜ
  have hl : IsCompact L := hk.inter_right ho.isClosed_compl
  have hex (x : L) : ∃ n, ∃ V : Set X, IsOpen V ∧ D n ⊆ V ∧ x.val ∉ closure V := by
    by_contra! hx
    exact x.property.2 (h ⟨x.property.1, hx⟩)
  choose k V hv hV he using hex
  obtain ⟨s, hs⟩ := hl.elim_finite_subcover (fun x ↦ (closure (V x))ᶜ)
    (fun _ ↦ isClosed_closure.isOpen_compl) fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, he _⟩
  refine ⟨s.sup k, ⋂ i ∈ s, V i, isOpen_biInter_finset fun i _ ↦ hv i, ?_, ?_⟩
  · exact subset_iInter₂ fun i hi ↦ (hd (Finset.le_sup hi)).trans (hV i)
  intro x hx
  refine or_iff_not_imp_left.mpr fun hn ↦ ?_
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hs ⟨hx, hn⟩)
  exact fun hcl ↦ hxi (closure_mono (iInter₂_subset i hi) hcl)

variable [DimAtMostOneSpace X]

private theorem shrink_band {B F U V : Set X} (hb : IsClosed B) (hf : IsClosed F)
    (hd : Disjoint F B) (hu : IsOpen U) (hv : IsOpen V) (hc : B ⊆ U ∪ V) :
    ∃ P Q O : Set X, IsOpen P ∧ IsOpen Q ∧ IsOpen O ∧ P ⊆ U ∧ Q ⊆ V ∧
      B ⊆ P ∪ Q ∧ F ⊆ O ∧ ∀ x ∈ O, x ∈ P → x ∉ Q := by
  let W : Fin 3 → Set X := ![U ∩ Fᶜ, V ∩ Fᶜ, Bᶜ]
  have wo (i : Fin 3) : IsOpen (W i) := by
    fin_cases i
    · exact hu.inter hf.isOpen_compl
    · exact hv.inter hf.isOpen_compl
    · exact hb.isOpen_compl
  have wc : (⋃ i, W i) = univ := by
    refine iUnion_eq_univ_iff.mpr fun x ↦ ?_
    by_cases hx : x ∈ B
    · have hn := disjoint_left.mp hd.symm hx
      rcases hc hx with h | h
      · exact ⟨0, h, hn⟩
      · exact ⟨1, h, hn⟩
    exact ⟨2, hx⟩
  obtain ⟨T, ht, hs, he, hm⟩ := DimAtMostOneSpace.out 3 W wo wc
  refine ⟨T 0, T 1, T 2, ht 0, ht 1, ht 2, (hs 0).trans inter_subset_left,
    (hs 1).trans inter_subset_left, ?_, ?_, ?_⟩
  · intro x hx
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp he x
    fin_cases i
    · exact Or.inl hi
    · exact Or.inr hi
    · exact (hs 2 hi hx).elim
  · intro x hx
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp he x
    fin_cases i
    · exact ((hs 0 hi).2 hx).elim
    · exact ((hs 1 hi).2 hx).elim
    · exact hi
  intro x h₂ h₀ h₁
  have hall : {i | x ∈ T i} = univ := by
    refine eq_univ_of_forall fun i ↦ ?_
    fin_cases i
    · exact h₀
    · exact h₁
    · exact h₂
  have h := hm x
  rw [hall, ncard_univ, Nat.card_fin] at h
  omega

omit [TopologicalSpace X] [DimAtMostOneSpace X] in
private theorem restrict_bands {B : ℕ → Set X} (hd : Pairwise (fun i j ↦ Disjoint (B i) (B j)))
    {U : ℕ → Set X} {i : ℕ} {x : X} (hx : x ∈ B i) :
    x ∈ (⋃ j, B j \ U j)ᶜ ↔ x ∈ U i := by
  refine ⟨fun h ↦ by_contra fun hn ↦ h (mem_iUnion.mpr ⟨i, hx, hn⟩), fun hu h ↦ ?_⟩
  obtain ⟨j, hj, hn⟩ := mem_iUnion.mp h
  by_cases e : i = j
  · exact hn (e ▸ hu)
  exact disjoint_left.mp (hd e) hx hj

private theorem split_bounded (hd : Antitone D) (hc : ∀ i, IsClosed (D i))
    (he : ∀ x, ∃ i, x ∉ D i) (hk : IsCompact K)
    {s : ℕ} (hf : Disjoint (closure (K ∩ Core D)) (D s)) :
    ∃ n, ∀ B U V : Set X, B ⊆ D n → IsClosed B → (∃ j, Disjoint B (D j)) →
      IsOpen U → IsOpen V → B ⊆ U ∪ V → SplitNear K B U V := by
  by_contra! h
  have bad (n : ℕ) : ∃ (B U V : Set X) (j : ℕ), B ⊆ D n ∧ IsClosed B ∧
      Disjoint B (D j) ∧ IsOpen U ∧ IsOpen V ∧ B ⊆ U ∪ V ∧ ¬ SplitNear K B U V := by
    obtain ⟨B, U, V, hb, hb', ⟨j, hj⟩, hu, hv, hw, hn⟩ := h n
    exact ⟨B, U, V, j, hb, hb', hj, hu, hv, hw, hn⟩
  choose A P Q cut ha hcl hj hp hq hcov hn using bad
  let m : ℕ → ℕ := Nat.rec s fun _ j ↦ max (j + 1) (cut j)
  have hmono : StrictMono m := strictMono_nat_of_lt_succ fun i ↦
    (Nat.lt_succ_self _).trans_le (le_max_left _ _)
  let B := A ∘ m
  let U := P ∘ m
  let V := Q ∘ m
  have hsub (i) : B i ⊆ D i := (ha (m i)).trans (hd (hmono.id_le i))
  have sep {i j} (hij : i < j) : Disjoint (B i) (B j) :=
    (hj (m i)).mono_right ((ha (m j)).trans (hd
      (le_trans (show cut (m i) ≤ m (i + 1) from le_max_right ..)
        (hmono.monotone hij))))
  have hdis : Pairwise (fun i j ↦ Disjoint (B i) (B j)) := by
    intro i j hij
    rcases hij.lt_or_gt with h | h
    · exact sep h
    · exact (sep h).symm
  have closed {C : ℕ → Set X} (h₁ : ∀ i, IsClosed (C i)) (h₂ : ∀ i, C i ⊆ B i) :
      IsClosed (⋃ i, C i) := by
    simpa only [mem_univ, iUnion_true] using
      subunion_closed hd hc he h₁ (fun i ↦ (h₂ i).trans (hsub i)) univ
  have hB : IsClosed (⋃ i, B i) := closed (fun i ↦ hcl (m i)) fun _ ↦ Subset.rfl
  have hopen {T : ℕ → Set X} (ht : ∀ i, IsOpen (T i)) :
      IsOpen (⋃ i, B i \ T i)ᶜ :=
    (closed (fun i ↦ (hcl (m i)).sdiff (ht i)) (fun _ ↦ sdiff_subset)).isOpen_compl
  have hF : Disjoint (closure (K ∩ Core D)) (⋃ i, B i) :=
    hf.mono_right (iUnion_subset fun i ↦ (ha (m i)).trans
      (hd (show m 0 ≤ m i from hmono.monotone (Nat.zero_le _))))
  have hw : (⋃ i, B i) ⊆ (⋃ i, B i \ U i)ᶜ ∪ (⋃ i, B i \ V i)ᶜ := by
    intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact (hcov (m i) hi).imp (restrict_bands hdis hi).mpr (restrict_bands hdis hi).mpr
  obtain ⟨R, S, O, hr, hs, ho, hr', hs', hcov', hf', hsep⟩ :=
    shrink_band hB isClosed_closure hF (hopen fun i ↦ hp (m i)) (hopen fun i ↦ hq (m i)) hw
  obtain ⟨i, T, ht, hit, hkt⟩ := avoid_complement hd hk ho (subset_closure.trans hf')
  refine hn (m i) ⟨(R ∩ T) ∩ U i, (S ∩ T) ∩ V i, O ∪ (closure T)ᶜ, (hr.inter ht).inter (hp _),
    (hs.inter ht).inter (hq _),
    ho.union isClosed_closure.isOpen_compl,
    inter_subset_right, inter_subset_right, ?_, hkt, ?_⟩
  · intro x hx
    have hxt := hit (hsub i hx)
    exact (hcov' (mem_iUnion.mpr ⟨i, hx⟩)).imp
      (fun a ↦ ⟨⟨a, hxt⟩, (restrict_bands hdis hx).mp (hr' a)⟩)
      fun b ↦ ⟨⟨b, hxt⟩, (restrict_bands hdis hx).mp (hs' b)⟩
  · intro x hx hy hz
    exact hx.elim (fun a ↦ hsep _ a hy.1.1 hz.1.1) fun b ↦ b (subset_closure hy.1.2)

/-- On a late tail a binary cover of any closed subset can be split near a compact
sequential image, as long as the second member covers a still later tail there. -/
theorem split_tail (hd : Antitone D) (hc : ∀ i, IsClosed (D i))
    (he : ∀ x, ∃ i, x ∉ D i) (hk : IsCompact K)
    (hb : ∃ s, Disjoint (closure (K ∩ Core D)) (D s)) :
    ∃ n, ∀ B U V : Set X, B ⊆ D n → IsClosed B → IsOpen U → IsOpen V →
      B ⊆ U ∪ V → (∃ i, Disjoint (B \ V) (D i)) → SplitNear K B U V := by
  obtain ⟨s, hf⟩ := hb
  obtain ⟨n, h⟩ := split_bounded hd hc he hk hf
  refine ⟨max n s, ?_⟩
  rintro B U V hB hcB hu hv hcov ⟨i, hi⟩
  obtain ⟨O, P, Q, ho, hp, hq, hf', hp', hq', he'⟩ :=
    expand_three isClosed_closure (hcB.sdiff hv) (hc (max i s))
      (hf.mono_right (sdiff_subset.trans (hB.trans (hd (le_max_right ..)))))
      (hf.mono_right (hd (le_max_right ..))) (hi.mono_right (hd (le_max_left ..)))
  obtain ⟨j, T, ht, hj, hkt⟩ := avoid_complement hd hk ho (subset_closure.trans hf')
  let A := B \ ((Q ∩ T) ∩ V)
  have hA : Disjoint A (D (max (max i s) j)) := by
    refine disjoint_left.mpr fun x hx hy ↦ hx.2 ?_
    refine ⟨⟨hq' (hd (le_max_left ..) hy), hj (hd (le_max_right ..) hy)⟩, ?_⟩
    exact by_contra fun hn ↦ disjoint_left.mp hi ⟨hx.1, hn⟩
      (hd ((le_max_left i s).trans (le_max_left ..)) hy)
  have ha : A ⊆ (P ∩ U) ∪ V := by
    intro x hx
    refine or_iff_not_imp_right.mpr fun hn ↦ ?_
    exact ⟨hp' ⟨hx.1, hn⟩, (hcov hx.1).resolve_right hn⟩
  obtain ⟨R, S, L, hr, hs, hl, hr', hs', hc', hk', hsep⟩ :=
    h A _ _ (sdiff_subset.trans (hB.trans (hd (le_max_left ..))))
      (hcB.sdiff ((hq.inter ht).inter hv)) ⟨_, hA⟩ (hp.inter hu) hv ha
  refine ⟨R, S ∪ ((Q ∩ T) ∩ V), L ∩ (O ∪ (closure T)ᶜ), hr,
    hs.union ((hq.inter ht).inter hv), hl.inter (ho.union isClosed_closure.isOpen_compl),
    hr'.trans inter_subset_right, union_subset hs' inter_subset_right, ?_,
    subset_inter hk' hkt, ?_⟩
  · intro x hx
    by_cases hy : x ∈ (Q ∩ T) ∩ V
    · exact Or.inr (Or.inr hy)
    exact (hc' ⟨hx, hy⟩).imp_right Or.inl
  · intro x hx hy hz
    rcases hz with hz | hz
    · exact hsep _ hx.1 hy hz
    exact hx.2.elim (fun a ↦ he' _ a (hr' hy).1 hz.1.1)
      fun a ↦ a (subset_closure hz.1.2)

end TopologyByExample.TailDimension
