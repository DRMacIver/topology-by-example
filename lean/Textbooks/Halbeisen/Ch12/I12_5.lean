/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12
import Halbeisen.Ch12.I12_3
import Halbeisen.Ch12.S_ramsey_partition_family_examples

/-!
# Halbeisen 12.5: a weak Halpern–Läuchli theorem

The item says that for every positive `d` and every colouring with finitely many colours of the union, over all
lengths `l`, of the `d`-tuples of binary sequences of length `l`, one can find a product of perfect trees
`T 0 × … × T (d-1)` together with an infinite set `H` of lengths. Collecting, over `l ∈ H`, the tuples of that
product at height `l` gives a set on which the colouring is constant. The domain of the colouring is written as
`⋃ l, productTreeLevel (fun _ => seqTwo) l`, which is the set of such tuples; the colouring is a total function
on all `d`-tuples of finite sequences, and only its values on that domain are used.

The book's word "tree" is restored explicitly for each factor, since the glossary's `IsPerfectTree` and
`productTreeLevel` do not require it. Each factor is also required to be nonempty: the empty set is vacuously
perfect, so without this the existence claim would be trivial. This is the degenerate-case hypothesis of the
standing conventions, flagged for review. `H` is required to be infinite, as the book's infinite set.

The proof follows the book. A `d`-tuple of binary sequences of length `l` is read as a word of length `l` over the
`2 ^ d` letters `Fin d → Fin 2`, and a finite partition of an initial segment of `ω` with `2 ^ d` blocks codes such
a word: the blocks are ranked by their least elements and the block of rank `k` carries the letter numbered `k`.
The Partition Ramsey Theorem 12.3, applied to the Ramsey partition-family `(ω)^ω` and to the colouring induced
through this coding, gives an infinite partition `X` and a colour `c`. The trees consist of the sequences that are
constant on the blocks of `X` and are prescribed on its first `2 ^ d` blocks, which receive all the letters in
order; `H` is the set of least elements of the remaining blocks. At a height `l ∈ H`, each tuple of the product is
coded by the partition of `l` into the classes of positions carrying the same letter, which lies in `(X)^(2^d)*`, so
it has colour `c`. The hypothesis `0 < d` is not needed by the argument.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

section WeakHL

open Set Classical

/-! ### Coding `d`-tuples of bits by numbers below `2 ^ d`

A letter is a function `Fin d → Fin 2`, the `d` bits that a `d`-tuple of binary sequences carries at one
position. Letters are numbered by `finFunctionFinEquiv`; numbers from `2 ^ d` on get a junk letter. -/

/-- The letter with number `k`. -/
private noncomputable def whlLetter (d k : ℕ) : Fin d → Fin 2 :=
  if h : k < 2 ^ d then finFunctionFinEquiv.symm ⟨k, h⟩ else fun _ => 0

private lemma whlLetter_eq {d k : ℕ} (hk : k < 2 ^ d) :
    whlLetter d k = finFunctionFinEquiv.symm ⟨k, hk⟩ := by
  unfold whlLetter
  exact dite_eq_left hk

private lemma whlLetter_code (d : ℕ) (a : Fin d → Fin 2) :
    whlLetter d (finFunctionFinEquiv a) = a := by
  rw [whlLetter_eq (finFunctionFinEquiv a).2, Fin.eta, Equiv.symm_apply_apply]

private lemma whlLetter_decode {d k : ℕ} (hk : k < 2 ^ d) :
    ((finFunctionFinEquiv (whlLetter d k) : Fin (2 ^ d)) : ℕ) = k := by
  rw [whlLetter_eq hk, Equiv.apply_symm_apply]

private lemma whlLetter_inj {d k k' : ℕ} (hk : k < 2 ^ d) (hk' : k' < 2 ^ d)
    (h : whlLetter d k = whlLetter d k') : k = k' := by
  rw [← whlLetter_decode hk, ← whlLetter_decode hk', h]

/-! ### The colouring of finite partitions

A finite partition `S` of an initial segment of `ω` is read as a `d`-tuple of binary sequences: its blocks are
ranked by their least elements, the block of rank `k` gets the letter with number `k`, and position `j` carries
the letter of its block. -/

/-- The union of the blocks of `S` that contain `j`, which is the block of `j` when `S` is a partition. -/
private def whlBlk (S : Set (Set ℕ)) (j : ℕ) : Set ℕ := ⋃₀ {p | p ∈ S ∧ j ∈ p}

/-- The rank of the block of `j` in `S`: the number of blocks with a smaller least element. -/
private noncomputable def whlRank (S : Set (Set ℕ)) (j : ℕ) : ℕ :=
  {q | q ∈ S ∧ sInf q < sInf (whlBlk S j)}.ncard

/-- The `d`-tuple of binary sequences coded by a finite partition `S`. -/
private noncomputable def whlEta (d : ℕ) (S : Set (Set ℕ)) : Fin d → List (Fin 2) :=
  fun i => List.ofFn fun j : Fin (partitionDom S).ncard => whlLetter d (whlRank S j) i

private lemma whlBlk_eq {X : Set (Set ℕ)} (hX : IsPartition X) {x : Set ℕ} (hx : x ∈ X) {j : ℕ}
    (hj : j ∈ x) : whlBlk X j = x := by
  ext k
  constructor
  · rintro ⟨x', ⟨hx', hjx'⟩, hk⟩
    by_cases h : x' = x
    · exact h ▸ hk
    · exact absurd hj (Set.disjoint_left.mp (hX.2 x' hx' x hx h) hjx')
  · intro hk
    exact ⟨x, ⟨hx, hj⟩, hk⟩

/-! ### Least elements of blocks of an infinite partition -/

/-- The least element of the block of `j`. -/
private noncomputable def whlB (X : Set (Set ℕ)) (j : ℕ) : ℕ := sInf (whlBlk X j)

private lemma whl_exists_block {X : Set (Set ℕ)} (hX : IsPartitionOf univ X) (j : ℕ) :
    ∃ x ∈ X, j ∈ x := by
  have h : j ∈ ⋃₀ X := hX.2 ▸ mem_univ j
  exact Set.mem_sUnion.mp h

private lemma whl_sInf_mem {X : Set (Set ℕ)} (hX : IsPartition X) {x : Set ℕ} (hx : x ∈ X) :
    sInf x ∈ x :=
  Nat.sInf_mem (Set.ne_empty_iff_nonempty.mp fun h => hX.1 (h ▸ hx))

private lemma whlB_eq {X : Set (Set ℕ)} (hX : IsPartition X) {x : Set ℕ} (hx : x ∈ X) {j : ℕ}
    (hj : j ∈ x) : whlB X j = sInf x := by
  unfold whlB
  rw [whlBlk_eq hX hx hj]

private lemma whlB_mem {X : Set (Set ℕ)} (hX : IsPartitionOf univ X) (j : ℕ) :
    whlB X j ∈ partitionMin X := by
  obtain ⟨x, hx, hj⟩ := whl_exists_block hX j
  rw [whlB_eq hX.1 hx hj]
  exact ⟨x, hx, rfl⟩

private lemma whlB_le {X : Set (Set ℕ)} (hX : IsPartitionOf univ X) (j : ℕ) : whlB X j ≤ j := by
  obtain ⟨x, hx, hj⟩ := whl_exists_block hX j
  rw [whlB_eq hX.1 hx hj]
  exact Nat.sInf_le hj

private lemma whlB_of_mem {X : Set (Set ℕ)} (hX : IsPartition X) {m : ℕ} (hm : m ∈ partitionMin X) :
    whlB X m = m := by
  obtain ⟨x, hx, rfl⟩ := hm
  exact whlB_eq hX hx (whl_sInf_mem hX hx)

private lemma whlB_idem {X : Set (Set ℕ)} (hX : IsPartitionOf univ X) (j : ℕ) :
    whlB X (whlB X j) = whlB X j :=
  whlB_of_mem hX.1 (whlB_mem hX j)

private lemma whlMin_infinite {X : Set (Set ℕ)} (hX : X ∈ omegaInfPartitions) :
    (partitionMin X).Infinite := by
  refine hX.2.image fun x hx y hy hxy => ?_
  by_contra hne
  have h1 := whl_sInf_mem hX.1.1 hx
  have h2 := whl_sInf_mem hX.1.1 hy
  have hxy' : sInf x = sInf y := hxy
  rw [hxy'] at h1
  exact Set.disjoint_left.mp (hX.1.1.2 x hx y hy hne) h1 h2

/-! ### The trees

The `i`-th tree consists of the binary sequences that are constant on the traces of the blocks of `X` and that,
on the block of rank `k < 2 ^ d`, take the `i`-th bit of the letter with number `k`. -/

/-- The `i`-th perfect tree built from the partition `X`. -/
private noncomputable def whlTree (X : Set (Set ℕ)) (d : ℕ) (i : Fin d) : Set (List (Fin 2)) :=
  {s | ∀ j < s.length, s[j]? = s[whlB X j]? ∧
    (Nat.count (· ∈ partitionMin X) (whlB X j) < 2 ^ d →
      s[j]? = some (whlLetter d (Nat.count (· ∈ partitionMin X) (whlB X j)) i))}

private lemma mem_whlTree {X : Set (Set ℕ)} {d : ℕ} {i : Fin d} {s : List (Fin 2)} :
    s ∈ whlTree X d i ↔ ∀ j < s.length, s[j]? = s[whlB X j]? ∧
      (Nat.count (· ∈ partitionMin X) (whlB X j) < 2 ^ d →
        s[j]? = some (whlLetter d (Nat.count (· ∈ partitionMin X) (whlB X j)) i)) :=
  Iff.rfl

private lemma whlTree_isTree {X : Set (Set ℕ)} (hX : IsPartitionOf univ X) (d : ℕ) (i : Fin d) :
    IsTree (whlTree X d i) := by
  intro s hs k hk
  rw [mem_whlTree] at hs ⊢
  intro j hj
  have hjk : j < k := by simp at hj; omega
  have hjs : j < s.length := by simp at hj; omega
  have hb : whlB X j < k := lt_of_le_of_lt (whlB_le hX j) hjk
  rw [List.getElem?_take_of_lt hjk, List.getElem?_take_of_lt hb]
  exact hs j hjs

private lemma whlMin_setOf_infinite {X : Set (Set ℕ)} (hX : X ∈ omegaInfPartitions) :
    ({k | k ∈ partitionMin X} : Set ℕ).Infinite := by
  simpa using whlMin_infinite hX

private lemma whlTree_perfect {X : Set (Set ℕ)} (hX : X ∈ omegaInfPartitions) (d : ℕ) (i : Fin d) :
    IsPerfectTree (whlTree X d i) := by
  intro s hs
  rw [mem_whlTree] at hs
  have hMi := whlMin_setOf_infinite hX
  set a := s.length with ha
  set m := Nat.nth (· ∈ partitionMin X) (2 ^ d + a) with hm
  have hmM : m ∈ partitionMin X := Nat.nth_mem_of_infinite hMi _
  have hρm : Nat.count (· ∈ partitionMin X) m = 2 ^ d + a := Nat.count_nth_of_infinite hMi _
  have ham : 2 ^ d + a ≤ m := (Nat.nth_strictMono hMi).id_le _
  have hbm : whlB X m = m := whlB_of_mem hX.1.1 hmM
  have haM : a ≤ m := le_trans (Nat.le_add_left a (2 ^ d)) ham
  let G : Fin 2 → ℕ → Fin 2 := fun e m' =>
    if m' < a then s[m']?.getD 0
    else if Nat.count (· ∈ partitionMin X) m' < 2 ^ d then
      whlLetter d (Nat.count (· ∈ partitionMin X) m') i
    else e
  let t : Fin 2 → List (Fin 2) := fun e => List.ofFn fun j : Fin (m + 1) => G e (whlB X j)
  have ht : ∀ e j, j < m + 1 → (t e)[j]? = some (G e (whlB X j)) := by
    intro e j hj
    simp only [t, List.getElem?_ofFn, dite_eq_left hj]
  have hlen : ∀ e, (t e).length = m + 1 := fun e => by simp [t]
  -- values of `s` agree with the values at least elements of blocks
  have hsb : ∀ j < a, s[j]? = some (s[whlB X j]?.getD 0) := by
    intro j hj
    rw [← (hs j hj).1, List.getElem?_eq_getElem hj]
    rfl
  have hmem : ∀ e, t e ∈ whlTree X d i := by
    intro e
    rw [mem_whlTree]
    intro j hj
    rw [hlen] at hj
    have hbj : whlB X j < m + 1 := lt_of_le_of_lt (whlB_le hX.1 j) hj
    refine ⟨by rw [ht e j hj, ht e _ hbj, whlB_idem hX.1], fun hlt => ?_⟩
    rw [ht e j hj]
    congr 1
    simp only [G]
    split_ifs with h1
    · have h2 := (hs (whlB X j) h1).2
      rw [whlB_idem hX.1] at h2
      rw [h2 hlt]
      rfl
    · rfl
  have hGm : ∀ e, G e m = e := by
    intro e
    have h1 : ¬ m < a := not_lt.mpr haM
    have h2 : ¬ Nat.count (· ∈ partitionMin X) m < 2 ^ d := by
      rw [hρm]
      exact not_lt.mpr (Nat.le_add_right _ _)
    simp only [G]
    rw [ite_eq_right h1, ite_eq_right h2]
  refine ⟨m + 1, by omega, t 0, hmem 0, t 1, hmem 1, hlen 0, hlen 1, ?_, ?_, ?_⟩
  · intro h
    have h' := congrArg (fun l : List (Fin 2) => l[m]?) h
    simp only [ht _ m (Nat.lt_succ_self m), hbm] at h'
    have h'' := Option.some.inj h'
    rw [hGm, hGm] at h''
    exact absurd h'' (by decide)
  all_goals
    apply List.ext_getElem?
    intro j
    by_cases hj : j < a
    · rw [List.getElem?_take_of_lt hj, ht _ j (Nat.lt_succ_of_lt (lt_of_lt_of_le hj haM)), hsb j hj]
      congr 1
      simp only [G]
      rw [ite_eq_left (lt_of_le_of_lt (whlB_le hX.1 j) hj)]
    · rw [List.getElem?_eq_none (by simp; omega), List.getElem?_eq_none (by omega)]

private lemma whlH_infinite {X : Set (Set ℕ)} (hX : X ∈ omegaInfPartitions) (d : ℕ) :
    {l | l ∈ partitionMin X ∧ 2 ^ d ≤ Nat.count (· ∈ partitionMin X) l}.Infinite := by
  have hMi := whlMin_setOf_infinite hX
  refine Set.Infinite.mono ?_ ((Set.Ici_infinite (2 ^ d)).image
    (Nat.nth_strictMono hMi).injective.injOn)
  rintro _ ⟨k, hk, rfl⟩
  exact ⟨Nat.nth_mem_of_infinite hMi k, by rw [Nat.count_nth_of_infinite hMi]; exact hk⟩

/-! ### The levels in `H`

For `l ∈ H`, every tuple `f` of the product at height `l` is coded by the partition of `l` into the classes of
positions carrying the same letter; this partition lies in `(X)^(2^d)*`. -/

private lemma whl_level {X : Set (Set ℕ)} (hX : X ∈ omegaInfPartitions) {d l : ℕ}
    (hl : l ∈ {l | l ∈ partitionMin X ∧ 2 ^ d ≤ Nat.count (· ∈ partitionMin X) l})
    {f : Fin d → List (Fin 2)} (hf : ∀ i, f i ∈ whlTree X d i ∧ (f i).length = l) :
    ∃ S ∈ xNStar X (2 ^ d), whlEta d S = f := by
  have hXp := hX.1
  have hMi := whlMin_setOf_infinite hX
  obtain ⟨hlM, hlc⟩ := hl
  set ρ : ℕ → ℕ := Nat.count (· ∈ partitionMin X) with hρ
  set ν : ℕ → ℕ := Nat.nth (· ∈ partitionMin X) with hν
  set b : ℕ → ℕ := whlB X with hbdef
  let w : ℕ → Fin d → Fin 2 := fun j i => (f i)[j]?.getD 0
  let K : ℕ → ℕ := fun j => (finFunctionFinEquiv (w j) : ℕ)
  have hK : ∀ j, K j < 2 ^ d := fun j => (finFunctionFinEquiv (w j)).2
  have hKw : ∀ j, whlLetter d (K j) = w j := fun j => whlLetter_code d (w j)
  have hF1 : ∀ i, ∀ j < l, (f i)[j]? = some (w j i) := by
    intro i j hj
    rw [List.getElem?_eq_getElem (by rw [(hf i).2]; exact hj)]
    simp [w, List.getElem?_eq_getElem (by rw [(hf i).2]; exact hj)]
  have hF2 : ∀ j < l, w (b j) = w j := by
    intro j hj
    funext i
    have := ((mem_whlTree.mp (hf i).1) j (by rw [(hf i).2]; exact hj)).1
    simp only [w, hbdef, this]
  have hF3 : ∀ j < l, ρ (b j) < 2 ^ d → w j = whlLetter d (ρ (b j)) := by
    intro j hj hlt
    funext i
    have := ((mem_whlTree.mp (hf i).1) j (by rw [(hf i).2]; exact hj)).2 hlt
    rw [hbdef] at hlt ⊢
    simp only [w, this, Option.getD_some, hρ]
  have hF4 : ∀ k < 2 ^ d, ν k < l := fun k hk =>
    Nat.nth_lt_of_lt_count (lt_of_lt_of_le hk hlc)
  have hF5 : ∀ k < 2 ^ d, w (ν k) = whlLetter d k := by
    intro k hk
    have hmem : ν k ∈ partitionMin X := Nat.nth_mem_of_infinite hMi k
    have hb : b (ν k) = ν k := whlB_of_mem hXp.1 hmem
    have hc : ρ (ν k) = k := Nat.count_nth_of_infinite hMi k
    have := hF3 (ν k) (hF4 k hk) (by rw [hb, hc]; exact hk)
    rw [this, hb, hc]
  let C : (Fin d → Fin 2) → Set ℕ := fun a => {j | j < l ∧ w j = a}
  have hcover : ∀ a, ∃ j < l, w j = a := by
    intro a
    refine ⟨ν (finFunctionFinEquiv a), hF4 _ (finFunctionFinEquiv a).2, ?_⟩
    rw [hF5 _ (finFunctionFinEquiv a).2, whlLetter_code]
  have hCinj : Function.Injective C := by
    intro a a' h
    obtain ⟨j, hj, rfl⟩ := hcover a
    have hmem : j ∈ C (w j) := ⟨hj, rfl⟩
    rw [h] at hmem
    exact hmem.2
  -- the least element of a class
  have hF6 : ∀ j < l, sInf (C (w j)) = ν (K j) := by
    intro j hj
    have hmem : ν (K j) ∈ C (w j) := ⟨hF4 _ (hK j), by rw [hF5 _ (hK j), hKw]⟩
    refine le_antisymm (Nat.sInf_le hmem) (le_csInf ⟨_, hmem⟩ fun j' hj' => ?_)
    by_contra hlt
    rw [not_le] at hlt
    obtain ⟨hj'l, hwj'⟩ := hj'
    have hbM : b j' ∈ partitionMin X := whlB_mem hXp j'
    have hblt : b j' < ν (K j) := lt_of_le_of_lt (whlB_le hXp j') hlt
    have hρlt : ρ (b j') < K j := by
      have := Nat.count_strict_mono (p := (· ∈ partitionMin X)) hbM hblt
      rwa [Nat.count_nth_of_infinite hMi] at this
    have h1 := hF3 j' hj'l (lt_trans hρlt (hK j))
    rw [hwj', ← hKw] at h1
    exact absurd (whlLetter_inj (hK j) (lt_trans hρlt (hK j)) h1) (ne_of_gt hρlt)
  let S : Set (Set ℕ) := Set.range C
  have hSpart : IsPartition S := by
    refine ⟨?_, ?_⟩
    · rintro ⟨a, ha⟩
      obtain ⟨j, hj, rfl⟩ := hcover a
      have hmem : j ∈ C (w j) := ⟨hj, rfl⟩
      rw [ha] at hmem
      exact hmem
    · rintro _ ⟨a, rfl⟩ _ ⟨a', rfl⟩ hne
      rw [Set.disjoint_left]
      rintro j ⟨-, hja⟩ ⟨-, hja'⟩
      exact hne (by rw [← hja, ← hja'])
  have hSdom : partitionDom S = Iio l := by
    ext j
    simp only [partitionDom, Set.mem_sUnion, Set.mem_Iio]
    constructor
    · rintro ⟨_, ⟨a, rfl⟩, hj, -⟩
      exact hj
    · intro hj
      exact ⟨C (w j), ⟨w j, rfl⟩, hj, rfl⟩
  have hSncard : (partitionDom S).ncard = l := by rw [hSdom, Set.ncard_Iio_nat]
  have hSenc : S.encard = ((2 ^ d : ℕ) : ℕ∞) := by
    show (Set.range C).encard = _
    rw [← Set.image_univ, hCinj.injOn.encard_image, Set.encard_univ, ENat.card_eq_coe_fintype_card]
    simp
  -- the coarsening property of the star
  have hstarEq : partitionStar S = insert {l} S := by
    unfold partitionStar
    rw [hSncard]
  have hDstar : ∀ k, k ∈ partitionDom (partitionStar S) ↔ k ≤ l := by
    intro k
    rw [hstarEq]
    simp only [partitionDom, Set.sUnion_insert, Set.mem_union, Set.mem_singleton_iff]
    rw [← partitionDom, hSdom, Set.mem_Iio]
    omega
  have hXdom : partitionDom X = univ := hXp.2
  have hbl : b l = l := whlB_of_mem hXp.1 hlM
  have hstar : IsCoarserThan (partitionStar S) X := by
    intro p hp
    rw [hXdom, Set.inter_univ]
    rw [hstarEq, Set.mem_insert_iff] at hp
    rcases hp with rfl | ⟨a, rfl⟩
    · refine ⟨{x | x ∈ X ∧ l ∈ x}, fun x hx => hx.1, ?_⟩
      ext k
      simp only [Set.mem_singleton_iff, Set.mem_sUnion, Set.mem_image]
      constructor
      · rintro rfl
        obtain ⟨x, hx, hlx⟩ := whl_exists_block hXp k
        exact ⟨x ∩ partitionDom (partitionStar S), ⟨x, ⟨hx, hlx⟩, rfl⟩, hlx, (hDstar k).2 le_rfl⟩
      · rintro ⟨_, ⟨x, ⟨hx, hlx⟩, rfl⟩, hkx, hkD⟩
        have hkl := (hDstar k).1 hkD
        have h1 : b k = b l := by
          simp only [hbdef, whlB_eq hXp.1 hx hkx, whlB_eq hXp.1 hx hlx]
        have h2 := whlB_le hXp k
        rw [← hbdef] at h2
        omega
    · refine ⟨{x | x ∈ X ∧ ∃ j' ∈ x, j' < l ∧ w j' = a}, fun x hx => hx.1, ?_⟩
      ext k
      simp only [Set.mem_sUnion, Set.mem_image]
      constructor
      · rintro ⟨hkl, hka⟩
        obtain ⟨x, hx, hkx⟩ := whl_exists_block hXp k
        exact ⟨x ∩ partitionDom (partitionStar S), ⟨x, ⟨hx, k, hkx, hkl, hka⟩, rfl⟩, hkx,
          (hDstar k).2 hkl.le⟩
      · rintro ⟨_, ⟨x, ⟨hx, j', hj'x, hj'l, hj'a⟩, rfl⟩, hkx, hkD⟩
        have hkl := (hDstar k).1 hkD
        have h1 : b k = b j' := by
          simp only [hbdef, whlB_eq hXp.1 hx hkx, whlB_eq hXp.1 hx hj'x]
        have h2 := whlB_le hXp j'
        rw [← hbdef] at h2
        have hk : k < l := by
          rcases lt_or_eq_of_le hkl with h | rfl
          · exact h
          · rw [hbl] at h1
            omega
        refine ⟨hk, ?_⟩
        rw [← hF2 k hk, h1, hF2 j' hj'l, hj'a]
  have hSmem : S ∈ xNStar X (2 ^ d) :=
    ⟨⟨⟨hSpart, l, hSdom⟩, hSenc⟩, hstar⟩
  -- the rank of the class of a position is the number of its letter
  have hF9 : ∀ j < l, whlRank S j = K j := by
    intro j hj
    have hblk : whlBlk S j = C (w j) := whlBlk_eq hSpart ⟨w j, rfl⟩ ⟨hj, rfl⟩
    unfold whlRank
    rw [hblk, hF6 j hj]
    have hset : {q | q ∈ S ∧ sInf q < ν (K j)} =
        (fun k => C (whlLetter d k)) '' Iio (K j) := by
      ext q
      constructor
      · rintro ⟨⟨a, rfl⟩, hlt⟩
        obtain ⟨j', hj', rfl⟩ := hcover a
        rw [hF6 j' hj'] at hlt
        refine ⟨K j', (Nat.nth_strictMono hMi).lt_iff_lt.mp hlt, ?_⟩
        simp only [hKw]
      · rintro ⟨k, hk, rfl⟩
        have hk' : k < 2 ^ d := lt_trans hk (hK j)
        refine ⟨⟨_, rfl⟩, ?_⟩
        show sInf (C (whlLetter d k)) < ν (K j)
        rw [← hF5 k hk', hF6 _ (hF4 k hk')]
        have hKk : K (ν k) = k := by
          simp only [K, hF5 k hk', whlLetter_decode hk']
        rw [hKk]
        exact (Nat.nth_strictMono hMi) hk
    rw [hset, Set.InjOn.ncard_image, Set.ncard_Iio_nat]
    intro k hk k' hk' h
    exact whlLetter_inj (lt_trans hk (hK j)) (lt_trans hk' (hK j)) (hCinj h)
  refine ⟨S, hSmem, ?_⟩
  funext i
  apply List.ext_getElem?
  intro j
  simp only [whlEta, List.getElem?_ofFn]
  by_cases hj : j < l
  · rw [dite_eq_left (hSncard ▸ hj), hF1 i j hj]
    simp only [hF9 j hj, hKw]
  · rw [dite_eq_right (hSncard ▸ hj), List.getElem?_eq_none (by rw [(hf i).2]; omega)]

end WeakHL

/-- Halbeisen 12.5. For every positive `d` and every colouring with finitely many colours of the union over
`l` of the level-`l` tuples of binary sequences, there are perfect trees `T i`, each nonempty and a tree, and an
infinite set `H` of lengths such that the union over `l ∈ H` of the level-`l` parts of their product is
monochromatic. -/
theorem weak_halpern_lauchli_theorem (d : ℕ) (hd : 0 < d) (r : ℕ)
    (π : (Fin d → List (Fin 2)) → Fin r) :
    ∃ T : Fin d → Set (List (Fin 2)),
      (∀ i, IsTree (T i) ∧ IsPerfectTree (T i) ∧ (T i).Nonempty) ∧
      ∃ H : Set ℕ, H.Infinite ∧ ∃ c : Fin r, ∀ f ∈ ⋃ l ∈ H, productTreeLevel T l, π f = c := by
  classical
  have _ := hd
  have hr : 0 < r := by
    rcases Nat.eq_zero_or_pos r with rfl | h
    · exact (π fun _ => []).elim0
    · exact h
  obtain ⟨X, -, hX, c, hc⟩ := partition_ramsey_theorem omegaInfPartitions_isRamseyPartitionFamily
    (pow_pos two_pos d) hr (fun S => π (whlEta d S))
  refine ⟨whlTree X d, fun i => ⟨whlTree_isTree hX.1 d i, whlTree_perfect hX d i,
    ⟨[], mem_whlTree.mpr fun j hj => absurd hj (Nat.not_lt_zero j)⟩⟩,
    {l | l ∈ partitionMin X ∧ 2 ^ d ≤ Nat.count (· ∈ partitionMin X) l}, whlH_infinite hX d, c, ?_⟩
  intro f hf
  simp only [Set.mem_iUnion] at hf
  obtain ⟨l, hl, hfl⟩ := hf
  obtain ⟨S, hS, rfl⟩ := whl_level hX hl
    (fun i => ⟨hfl.1 i (Set.mem_univ i), (hfl.2 i (Set.mem_univ i)).2⟩)
  exact hc S hS

end Halbeisen
