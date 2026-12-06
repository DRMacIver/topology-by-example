/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch01

/-!
# Halbeisen 1.S.par_uncountable: the partition number is uncountable

The item restates, for the partition number `𝔭𝔞𝔯`, that this cardinal is uncountable. The glossary's
`partitionNumber` is used unchanged, and "uncountable" for a cardinal is rendered as `Cardinal.aleph0 < 𝔭𝔞𝔯`,
that is, strictly greater than `ℵ₀` (a convention, the same as in Chapter 9). The claim is stated with no
hypotheses, and no Cited, Related Result or Unproved proposition is used. No degenerate-case hypothesis is added.

Deferred, not formalized: the second clause of the item, an independence claim about the relation between
`𝔭𝔞𝔯` and `𝔠` over ZFC (a meta-level statement about provability and models, class `DEFERRED_META`; the
book points to Chapter 18 for it).

The proof is self-contained in this file. Suppose a countable family of two-colourings of pairs were a witness
for `𝔭𝔞𝔯`, enumerated as `f 0, f 1, …`. Infinite Ramsey for pairs is proved for each colouring, and a
diagonal sequence of infinite sets, each homogeneous for the next colouring after removing its least element,
gives the set of least elements. That set is almost homogeneous for every colouring in the enumeration, which
contradicts the witness property. The Ramsey step is a private argument for two colours of pairs, and the
diagonal step is a private argument for countably many colourings.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- The sequence of sets obtained by iterating `nxt` from `S`. -/
private noncomputable def iterSeq (S : Set ℕ) (nxt : Set ℕ → Set ℕ) : ℕ → Set ℕ
  | 0 => S
  | k + 1 => nxt (iterSeq S nxt k)

/-- The diagonal sequence: `diagSeq hom 0 = univ` and `diagSeq hom (k + 1)` is `hom k` applied to the
`k`-th set with its least element removed. -/
private noncomputable def diagSeq (hom : ℕ → Set ℕ → Set ℕ) : ℕ → Set ℕ
  | 0 => Set.univ
  | k + 1 => hom k (diagSeq hom k \ {sInf (diagSeq hom k)})

/-- Pair step: for an infinite set `T`, with `a = sInf T`, one colour class of the pairs `{a, x}` with
`x ∈ T \ {a}` is infinite, and it lies in `T \ {a}`. -/
private theorem exists_colour_step (π : Finset ℕ → Fin 2) (T : Set ℕ) (hT : T.Infinite) :
    ∃ c : Fin 2, ∃ T' ⊆ T \ {sInf T}, T'.Infinite ∧ ∀ x ∈ T', π {sInf T, x} = c := by
  have hRinf : (T \ {sInf T}).Infinite := hT.sdiff (Set.finite_singleton _)
  have hcover : T \ {sInf T} ⊆ {x | x ∈ T \ {sInf T} ∧ π {sInf T, x} = 0} ∪
      {x | x ∈ T \ {sInf T} ∧ π {sInf T, x} = 1} := by
    intro x hx
    have hv : ∀ v : Fin 2, v = 0 ∨ v = 1 := by decide
    rcases hv (π {sInf T, x}) with e | e
    · exact Set.mem_union_left _ ⟨hx, e⟩
    · exact Set.mem_union_right _ ⟨hx, e⟩
  have hA : {x | x ∈ T \ {sInf T} ∧ π {sInf T, x} = 0}.Infinite ∨
      {x | x ∈ T \ {sInf T} ∧ π {sInf T, x} = 1}.Infinite := by
    by_contra h
    rw [not_or, Set.not_infinite, Set.not_infinite] at h
    exact hRinf ((h.1.union h.2).subset hcover)
  rcases hA with h | h
  · exact ⟨0, {x | x ∈ T \ {sInf T} ∧ π {sInf T, x} = 0}, fun x hx => hx.1, h, fun x hx => hx.2⟩
  · exact ⟨1, {x | x ∈ T \ {sInf T} ∧ π {sInf T, x} = 1}, fun x hx => hx.1, h, fun x hx => hx.2⟩

/-- Infinite Ramsey theorem for pairs with two colours: an infinite `S` contains an infinite set that is
homogeneous for the colouring of pairs. The argument builds `a 0 < a 1 < …`, each `a k` the least point of an
infinite set `T k`, with all pairs `{a k, x}` for `x` in `T (k + 1)` of one colour `col (T k)`. An infinite
set of indices with a common colour then gives the homogeneous set. -/
private theorem ramsey_pairs (π : Finset ℕ → Fin 2) (S : Set ℕ) (hS : S.Infinite) :
    ∃ H ⊆ S, H.Infinite ∧ IsHomogeneous π 2 H := by
  choose! col nxt hsub hinf hcol using exists_colour_step π
  obtain ⟨T, hT0, hTs⟩ : ∃ T : ℕ → Set ℕ, T 0 = S ∧ ∀ k, T (k + 1) = nxt (T k) :=
    ⟨iterSeq S nxt, rfl, fun k => rfl⟩
  have hTinf : ∀ k, (T k).Infinite := by
    intro k
    induction k with
    | zero => rw [hT0]; exact hS
    | succ k ih => rw [hTs]; exact hinf _ ih
  have hTsub : ∀ k, T (k + 1) ⊆ T k := fun k => by
    rw [hTs]
    exact (hsub _ (hTinf k)).trans Set.sdiff_subset
  have hanti : Antitone T := antitone_nat_of_succ_le fun k => hTsub k
  have ha_mem : ∀ k, sInf (T k) ∈ T k := fun k => Nat.sInf_mem (hTinf k).nonempty
  have hpair : ∀ i j, i < j → π {sInf (T i), sInf (T j)} = col (T i) := by
    intro i j hij
    have hj : sInf (T j) ∈ T (i + 1) := (hanti (Nat.succ_le_of_lt hij) : T j ⊆ T (i + 1)) (ha_mem j)
    rw [hTs] at hj
    exact hcol (T i) (hTinf i) _ hj
  have hlt : ∀ i j, i < j → sInf (T i) < sInf (T j) := by
    intro i j hij
    have hj : sInf (T j) ∈ T (i + 1) := (hanti (Nat.succ_le_of_lt hij) : T j ⊆ T (i + 1)) (ha_mem j)
    rw [hTs] at hj
    have hm := hsub _ (hTinf i) hj
    exact lt_of_le_of_ne (Nat.sInf_le hm.1) (fun h => hm.2 (Set.mem_singleton_iff.2 h.symm))
  have hmono : StrictMono (fun k => sInf (T k)) :=
    strictMono_nat_of_lt_succ (fun k => hlt k (k + 1) (Nat.lt_succ_self k))
  obtain ⟨c, hc⟩ : ∃ c : Fin 2, {k | col (T k) = c}.Infinite := by
    by_contra h
    have h' : ∀ c : Fin 2, {k | col (T k) = c}.Finite := fun c => by
      by_contra hc
      exact h ⟨c, hc⟩
    have h0 := h' 0
    have h1 := h' 1
    refine (Set.infinite_univ (α := ℕ)) ((h0.union h1).subset fun k _ => ?_)
    have hv : ∀ v : Fin 2, v = 0 ∨ v = 1 := by decide
    rcases hv (col (T k)) with e | e
    · exact Or.inl e
    · exact Or.inr e
  refine ⟨(fun k => sInf (T k)) '' {k | col (T k) = c}, ?_, hc.image hmono.injective.injOn, ?_⟩
  · rintro _ ⟨k, -, rfl⟩
    have hk : sInf (T k) ∈ T 0 := (hanti (Nat.zero_le k) : T k ⊆ T 0) (ha_mem k)
    rw [hT0] at hk
    exact hk
  · unfold IsHomogeneous IsMonochromatic
    refine ⟨c, fun x hx => ?_⟩
    simp only [finSubsets, Set.mem_ofPred_eq] at hx
    obtain ⟨hxH, hxcard⟩ := hx
    obtain ⟨u, v, huv, rfl⟩ := Finset.card_eq_two.1 hxcard
    have hu := hxH (show u ∈ (({u, v} : Finset ℕ) : Set ℕ) by simp)
    have hv := hxH (show v ∈ (({u, v} : Finset ℕ) : Set ℕ) by simp)
    obtain ⟨i, hi, rfl⟩ := hu
    obtain ⟨j, hj, rfl⟩ := hv
    have hi' : col (T i) = c := hi
    have hj' : col (T j) = c := hj
    have hij : i ≠ j := by
      rintro rfl
      exact huv rfl
    rcases Nat.lt_or_gt_of_ne hij with h | h
    · exact (hpair i j h).trans hi'
    · rw [Finset.pair_comm]
      exact (hpair j i h).trans hj'

/-- Set-theoretic subset transfer of homogeneity: a subset of a homogeneous set is homogeneous. -/
private theorem isHomogeneous_subset_of {κ : Type*} {π : Finset ℕ → κ} {n : ℕ} {H H' : Set ℕ}
    (hsub : H' ⊆ H) (h : IsHomogeneous π n H) : IsHomogeneous π n H' := by
  obtain ⟨c, hc⟩ := h
  refine ⟨c, fun x hx => hc x ?_⟩
  simp only [finSubsets, Set.mem_ofPred_eq] at hx ⊢
  exact ⟨hx.1.trans hsub, hx.2⟩

/-- Diagonal step: given, for each `k`, a way to pass from an infinite set to an infinite set homogeneous for
`f k`, the diagonal sequence yields an infinite set that is almost homogeneous for every `f k`. -/
private theorem diag_of_seq (f : ℕ → Finset ℕ → Fin 2) (hom : ℕ → Set ℕ → Set ℕ)
    (hsub : ∀ k S, S.Infinite → hom k S ⊆ S) (hinf : ∀ k S, S.Infinite → (hom k S).Infinite)
    (hhom : ∀ k S, S.Infinite → IsHomogeneous (f k) 2 (hom k S)) (T : ℕ → Set ℕ)
    (hT0 : T 0 = Set.univ) (hTs : ∀ k, T (k + 1) = hom k (T k \ {sInf (T k)})) :
    ∃ H : Set ℕ, H.Infinite ∧ ∀ k, IsAlmostHomogeneous (f k) 2 H := by
  have hTinf : ∀ k, (T k).Infinite := by
    intro k
    induction k with
    | zero => rw [hT0]; exact Set.infinite_univ
    | succ k ih => rw [hTs]; exact hinf _ _ (ih.sdiff (Set.finite_singleton _))
  have hTsub : ∀ k, T (k + 1) ⊆ T k \ {sInf (T k)} := fun k => by
    rw [hTs]
    exact hsub _ _ ((hTinf k).sdiff (Set.finite_singleton _))
  have hanti : Antitone T := antitone_nat_of_succ_le fun k => (hTsub k).trans Set.sdiff_subset
  have ha_mem : ∀ k, sInf (T k) ∈ T k := fun k => Nat.sInf_mem (hTinf k).nonempty
  have hlt : ∀ k, sInf (T k) < sInf (T (k + 1)) := by
    intro k
    have hm := hTsub k (ha_mem (k + 1))
    exact lt_of_le_of_ne (Nat.sInf_le hm.1) (fun h => hm.2 (Set.mem_singleton_iff.2 h.symm))
  have hmono : StrictMono (fun k => sInf (T k)) := strictMono_nat_of_lt_succ hlt
  have hHinf : (Set.range (fun k => sInf (T k))).Infinite :=
    Set.infinite_range_of_injective hmono.injective
  refine ⟨Set.range (fun k => sInf (T k)), hHinf, fun k => ?_⟩
  have hThom : IsHomogeneous (f k) 2 (T (k + 1)) := by
    rw [hTs]
    exact hhom _ _ ((hTinf k).sdiff (Set.finite_singleton _))
  unfold IsAlmostHomogeneous
  refine ⟨hHinf, (fun j => sInf (T j)) '' Set.Iio (k + 1), (Set.finite_Iio (k + 1)).image _, ?_⟩
  refine isHomogeneous_subset_of ?_ hThom
  rintro x ⟨⟨j, rfl⟩, hj⟩
  rcases le_or_gt (k + 1) j with hkj | hjk
  · exact (hanti hkj : T j ⊆ T (k + 1)) (ha_mem j)
  · exact (hj ⟨j, hjk, rfl⟩).elim

/-- Countably many two-colourings of pairs are not a witness for `𝔭𝔞𝔯`: there is an infinite set that is
almost homogeneous for every colouring in the enumeration `f`. -/
private theorem exists_almost_homogeneous_countable (f : ℕ → Finset ℕ → Fin 2) :
    ∃ H : Set ℕ, H.Infinite ∧ ∀ k, IsAlmostHomogeneous (f k) 2 H := by
  have key : ∀ k (S : Set ℕ), S.Infinite → ∃ H ⊆ S, H.Infinite ∧ IsHomogeneous (f k) 2 H :=
    fun k S hS => ramsey_pairs (f k) S hS
  choose! hom hsub hinf hhom using key
  exact diag_of_seq f hom hsub hinf hhom (diagSeq hom) rfl (fun k => rfl)

/-- Halbeisen 1.S.par_uncountable. The partition number `𝔭𝔞𝔯` is uncountable, that is, `ℵ₀` is strictly
smaller than `𝔭𝔞𝔯`. -/
theorem partitionNumber_uncountable : Cardinal.aleph0 < partitionNumber := by
  by_contra hle
  rw [not_lt] at hle
  obtain ⟨P, hP, hPc⟩ := partitionNumber_exists_witness
  have hcount : P.Countable := Cardinal.le_aleph0_iff_set_countable.1 (by rw [hPc]; exact hle)
  have hne : P.Nonempty := by
    obtain ⟨π, hπ, -⟩ := hP Set.univ ((mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, Set.infinite_univ⟩)
    exact ⟨π, hπ⟩
  obtain ⟨f, hf⟩ := hcount.exists_eq_range hne
  obtain ⟨H, hHinf, hHall⟩ := exists_almost_homogeneous_countable f
  obtain ⟨π, hπP, hnot⟩ := hP H ((mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hHinf⟩)
  rw [hf] at hπP
  obtain ⟨k, rfl⟩ := hπP
  exact hnot (hHall k)

end Halbeisen
