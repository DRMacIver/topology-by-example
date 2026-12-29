/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiTrees.CompactBridge
public import TopologyByExample.Theorems.SplittingCompacta.Supports
import TopologyByExample.Theorems.SupportedSplitting.System
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Splitting reals with countable supports give a countably compact dense system

Let the neighbourhoods of the countable
ordinal `a` be given by a splitting real whose index avoids a support of the pieces at `a`, the
indices of different ordinals being different. The set of the indices of the pieces which meet a set
`E` of smaller ordinals is a set of first differences of data coding the pieces and `E`. So if `E`
is not covered by the neighbourhoods of finitely many points, it accumulates at each point whose
index is outside a support of `E`.

For an infinite countable set `E` these are all but countably many points, which gives cluster
points of sequences. An uncountable set `Y` agrees below some `δ` with a set supported by indices
which are not used from `δ` on, so `Y` accumulates at all points from `δ` on.

The argument follows research notes in this repository.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.SplittingCompacta

open OrdinalCombinatorics NeighbourhoodSystem

variable {I : Type} {N : OmegaOne → ℕ → Set OmegaOne} {e : ℕ → OmegaOne} {a δ : OmegaOne}

/-- Different ordinals have different indices, which avoid given countable sets. -/
private theorem exists_index (hI : ℵ₁ ≤ #I) :
    ∃ i : OmegaOne → Set I → I, (∀ a B, B.Countable → i a B ∉ B) ∧
      ∀ a B a' B', i a B = i a' B' → a = a' := by
  have h0 : ℵ₀ ≤ #I := aleph0_lt_aleph_one.le.trans hI
  have h1 : #OmegaOne ≤ #I := by
    change #(Ordinal.omega _).ToType ≤ _
    rwa [mk_toType, Ordinal.card_omega, Nat.cast_zero, zero_add]
  obtain ⟨g⟩ : #(OmegaOne × OmegaOne) ≤ #I := by
    rw [mk_prod, lift_id]
    exact (mul_le_mul' h1 h1).trans (mul_eq_self h0).le
  have key (a : OmegaOne) (B : Set I) : ∃ ξ, B.Countable → g (a, ξ) ∉ B := by
    by_contra! h
    have hB := (h a).1
    have h' : (univ : Set OmegaOne).Countable :=
      countable_of_injective_of_countable_image (f := fun ξ ↦ g (a, ξ))
        (fun ξ _ η _ h ↦ (Prod.mk.inj (g.injective h)).2)
        (hB.mono (by rintro _ ⟨ξ, -, rfl⟩; exact (h ξ).2))
    obtain ⟨b, hb⟩ := exists_forall_lt h'
    exact (hb b (mem_univ _)).false
  choose ξ hξ using key
  exact ⟨fun a B ↦ g (a, ξ a B), hξ, fun a B a' B' h ↦ (Prod.mk.inj (g.injective h)).1⟩

/-- The data describing the pieces at `a`. -/
private def pieceSet (N : OmegaOne → ℕ → Set OmegaOne) (e : ℕ → OmegaOne) (a : OmegaOne) :
    Set (OmegaOne × OmegaOne) :=
  {p | p.1 < a ∧ ∃ j, p.2 = num j ∧ p.1 ∈ piece N (firstSets e) j}

private theorem countable_pieceSet : (pieceSet N e a).Countable := by
  refine ((countable_Iio a).prod (countable_range num)).mono ?_
  rintro ⟨x, y⟩ ⟨hx, j, hj, -⟩
  exact ⟨hx, j, hj.symm⟩

/-- The indices of the pieces which meet a set are a set of first differences. -/
private theorem firstDiffs_pieceSet {E : Set OmegaOne} {Y : Set (OmegaOne × OmegaOne)}
    (hδ : δ ≤ a) (hE : ∀ x ∈ E, x < δ)
    (hY : ∀ u < δ, ∀ v < δ, ((u, v) ∈ Y ↔ u = v ∧ u ∈ E)) :
    firstDiffs ∅ (pieceSet N e a) Y δ δ δ = meetSet N e E := by
  ext n
  simp only [firstDiffs, pieceSet, meetSet, mem_ofPred_eq, mem_empty_iff_false, false_iff, not_not]
  constructor
  · rintro ⟨d, hd, ⟨-, j, hj, hdj⟩, k, hk, hkd, -⟩
    obtain ⟨rfl, hkE⟩ := (hY k hk d hd).mp hkd
    exact ⟨k, num_injective hj ▸ hdj, hkE⟩
  · rintro ⟨x, hx, hxE⟩
    have hxδ := hE x hxE
    refine ⟨x, hxδ, ⟨hxδ.trans_le hδ, n, rfl, hx⟩, x, hxδ, (hY x hxδ x hxδ).mpr ⟨rfl, hxE⟩,
      fun b hb hxb ↦ hb.ne' ((hY x hxδ b (hb.trans hxδ)).mp hxb).1⟩

variable {r : I → Set ℕ} {S : Set I → Set (OmegaOne × OmegaOne) → Prop}

private theorem HasSupports.exists_system (h : HasSupports r S) (hI : ℵ₁ ≤ #I) :
    ∃ N : OmegaOne → ℕ → Set OmegaOne, IsDenseSystem N ∧
      ∀ f : ℕ → OmegaOne, ∃ x, ∀ n k : ℕ, ∃ i > k, f i ∈ N x n := by
  classical
  obtain ⟨hsupp, hsplit, hseq⟩ := h
  choose! A hAc hA using hsupp
  obtain ⟨i, hi, hinj⟩ := exists_index hI
  have henum (a : OmegaOne) : ∃ e : ℕ → OmegaOne, ((Iio a).Nonempty → ∀ n, e n < a) ∧
      ∀ x < a, ∃ n, e n = x := by
    by_cases ha : (Iio a).Nonempty
    · obtain ⟨e, he⟩ := (countable_Iio a).exists_eq_range ha
      exact ⟨e, fun _ n ↦ (he ▸ mem_range_self n : e n ∈ Iio a), fun x hx ↦
        (he ▸ hx : x ∈ range e)⟩
    · exact ⟨fun _ ↦ a, fun h ↦ (ha h).elim, fun x hx ↦ (ha ⟨x, hx⟩).elim⟩
  choose e he hs using henum
  let j (N : OmegaOne → ℕ → Set OmegaOne) (a : OmegaOne) : I :=
    i a (A ∅ ∪ A (pieceSet N (e a) a))
  obtain ⟨N, hN, hrow⟩ := exists_system_of_rule he hs (fun N a ↦ r (j N a)) fun N N' a h ↦ by
    have : pieceSet N (e a) a = pieceSet N' (e a) a := by
      ext p
      refine and_congr_right fun hp ↦ exists_congr fun k ↦ and_congr_right fun _ ↦ ?_
      rw [piece_congr fun n ↦ h _ (he a ⟨_, hp⟩ n)]
    exact congrArg (fun P ↦ r (i a (A ∅ ∪ A P))) this
  have hj (a : OmegaOne) : j N a ∉ A ∅ ∪ A (pieceSet N (e a) a) :=
    hi _ _ ((hAc _ countable_empty).union (hAc _ countable_pieceSet))
  -- a set accumulates at each point whose index is outside a support of the set
  have hacc {E : Set OmegaOne} {Y : Set (OmegaOne × OmegaOne)} {C : Set I} {δ a : OmegaOne}
      (hC : S C Y) (hδ : δ ≤ a) (hE : ∀ x ∈ E, x < δ)
      (hY : ∀ u < δ, ∀ v < δ, ((u, v) ∈ Y ↔ u = v ∧ u ∈ E)) (ha : j N a ∉ C)
      (hsp : Spread N a E) : (∀ n, (N a n ∩ E).Infinite) ∧
        ∀ s : Finset OmegaOne, (∀ p ∈ s, p ≤ a) → ∃ x ∈ E, ∀ p ∈ s, x ∉ N p 0 := by
    have hne : (Iio a).Nonempty := by
      obtain ⟨x, hx, -⟩ := hsp ∅ (by simp)
      exact ⟨x, (hE x hx).trans_le hδ⟩
    have hinf := hsp.infinite_meetSet hN (fun x hx ↦ (hE x hx).trans_le hδ) (he a hne) (hs a)
    have hd := firstDiffs_pieceSet (N := N) (e := e a) hδ hE hY
    have := hsplit _ _ _ _ _ _ (hA ∅ countable_empty) (hA _ (countable_pieceSet (N := N)
      (e := e a) (a := a))) hC (j N a) (fun h ↦ hj a (.inl h)) (fun h ↦ hj a (.inr h)) ha δ δ δ
      (hd ▸ hinf)
    rw [hd] at this
    exact accumulates_of_splits hN (he a hne) (hs a) (hrow a hne) this.1 this.2
  refine ⟨N, ⟨hN, fun Y hY ↦ ?_⟩, fun f ↦ ?_⟩
  · -- density
    have hgt (ξ : OmegaOne) : ∃ y ∈ Y, ξ < y := by
      by_contra! hc
      exact hY ((countable_Iio ξ).insert ξ |>.mono fun y hy ↦ (hc y hy).eq_or_lt)
    choose y hyY hy using hgt
    obtain ⟨c, hc⟩ := hseq {p | p.1 = p.2 ∧ p.1 ∈ Y}
    let g (ξ : OmegaOne) : OmegaOne := if h : ∃ a, j N a = c ξ then h.choose else ξ
    obtain ⟨δ, ⟨ξ₀, hξ₀⟩, hδ, C, E', hC, hCδ, hE'⟩ := hc fun ξ ↦ max (y ξ) (g ξ)
    have hyδ {ξ : OmegaOne} (hξ : ξ < δ) : y ξ < δ := (le_max_left _ _).trans_lt (hδ ξ hξ)
    have hsp : Spread N δ (Y ∩ Iio δ) := by
      intro s hsδ
      obtain ⟨ξ, hξ, hmax⟩ : ∃ ξ < δ, ∀ p ∈ s, p ≤ ξ := by
        rcases s.eq_empty_or_nonempty with rfl | hne
        · exact ⟨ξ₀, hξ₀, by simp⟩
        · obtain ⟨q, hq, hmax⟩ := s.exists_max_image id hne
          exact ⟨q, hsδ q hq, hmax⟩
      exact ⟨y ξ, ⟨hyY ξ, hyδ hξ⟩, fun p hp hyp ↦
        ((hy ξ).trans_le (((hN p).le hyp).trans (hmax p hp))).false⟩
    have hout (a : OmegaOne) (ha : δ ≤ a) : j N a ∉ C := by
      intro haC
      obtain ⟨ξ, hξ, hca⟩ := hCδ _ haC
      have hex : ∃ b, j N b = c ξ := ⟨a, hca.symm⟩
      have hg : g ξ = a :=
        (dite_eq_left hex).trans (hinj _ _ _ _ (hex.choose_spec.trans hca))
      exact (hg ▸ (le_max_right _ _).trans_lt (hδ ξ hξ)).not_ge ha
    refine ⟨δ, fun a ha n ↦ ?_⟩
    refine (hsp.accumulates (fun a ha ↦ hacc hC ha (fun x hx ↦ hx.2) (fun u hu v hv ↦ ?_)
      (hout a ha)) ha.le n).nonempty.mono (inter_subset_inter_right _ inter_subset_left)
    exact (hE' u hu v hv).trans (and_congr_right fun _ ↦ ⟨fun h ↦ ⟨h, hu⟩, fun h ↦ h.1⟩)
  · -- cluster points
    suffices hx : ∃ x, ∀ n, (f ⁻¹' N x n).Infinite by
      obtain ⟨x, hx⟩ := hx
      exact ⟨x, fun n k ↦ ((hx n).exists_gt k).imp fun _ h ↦ ⟨h.2, h.1⟩⟩
    by_cases hE : (range f).Infinite
    · suffices hx : ∃ x, ∀ n, (N x n ∩ range f).Infinite by
        obtain ⟨x, hx⟩ := hx
        refine ⟨x, fun n hfin ↦ hx n ((hfin.image f).subset ?_)⟩
        rintro _ ⟨hz, m, rfl⟩
        exact ⟨m, hz, rfl⟩
      let Y : Set (OmegaOne × OmegaOne) := {p | p.1 = p.2 ∧ p.1 ∈ range f}
      have hYc : Y.Countable := by
        refine ((countable_range f).image fun x ↦ (x, x)).mono ?_
        rintro ⟨u, v⟩ ⟨huv, hu⟩
        exact ⟨u, hu, Prod.ext rfl huv⟩
      have hbad : {a | j N a ∈ A Y}.Countable :=
        (hAc Y hYc).preimage_of_injOn fun a _ b _ h ↦ hinj _ _ _ _ h
      obtain ⟨b, hb⟩ := exists_forall_lt ((countable_range f).union hbad)
      by_cases hsp : Spread N b (range f)
      · exact ⟨b, hsp.accumulates (fun a ha ↦ hacc (δ := b) (hA Y hYc) ha
          (fun x hx ↦ hb x (.inl hx)) (fun u _ v _ ↦ Iff.rfl)
          fun h ↦ (hb a (.inr h)).not_ge ha) le_rfl⟩
      · unfold Spread at hsp
        push Not at hsp
        obtain ⟨s, -, hs⟩ := hsp
        exact exists_accumulation hN hE hs
    · obtain ⟨x, hx⟩ : ∃ x, (f ⁻¹' {x}).Infinite := by
        by_contra! hc
        refine infinite_univ (α := ℕ) (((not_infinite.mp hE).biUnion fun x _ ↦ hc x).subset
          fun n _ ↦ mem_iUnion₂.mpr ⟨f n, mem_range_self n, rfl⟩)
      refine ⟨x, fun n ↦ hx.mono ?_⟩
      rintro m (hm : f m = x)
      rw [mem_preimage, hm]
      exact (hN x).mem n

/-- An uncountable family of splitting reals with supports gives a countably compact
dense system. -/
theorem HasSupports.existsCompactDenseSystem (h : HasSupports r S) (hI : ℵ₁ ≤ #I) :
    ExistsCompactDenseSystem := by
  have key (o : Ordinal.{0}) (ho : Ordinal.omega ((0 : ℕ) + 1) = o) :
      ∃ N : o.ToType → ℕ → Set o.ToType, IsDenseSystem N ∧
        ∀ f : ℕ → o.ToType, ∃ x, ∀ n k : ℕ, ∃ i > k, f i ∈ N x n := by
    subst ho
    exact h.exists_system hI
  exact key _ (by simp)

/-- Splitting reals with countable supports give a countably compact dense system. -/
theorem SupportedSplitting.existsCompactDenseSystem (h : SupportedSplitting) :
    ExistsCompactDenseSystem := by
  obtain ⟨I, r, N, ⟨f, hf⟩, hs⟩ := h
  exact hs.existsCompactDenseSystem (aleph_one_le_continuum.trans
    (by simpa using mk_le_of_injective hf))

end TopologyByExample.SplittingCompacta
