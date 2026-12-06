/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch28

/-!
# Halbeisen 28.2: a stronger condition with blocks of levels for Shelah's product tree forcing

Let `f₀` be a strictly increasing function, `k` a sequence of levels with `k m + 2 ≤ k (m + 1)`, and `T` a
condition of Shelah's product tree forcing for a P-family `V`. The item says that some stronger condition `T'`
and a sequence of finite sets of naturals `s m` exist, such that the union of the `s m` lies in `V`; the sets
`s m` are increasing blocks lying above the values of `f₀` and inside the levels `fbt (k m)` of `T'`; and, at
each level `n` of a block, every meta-level set of `T'` is full up to `k m` and carries a fixed pattern of bits
between the levels `k m` and `k (m + 1)`. The Lean statement is one existential with a conjunction for the
claims, using the glossary notions `ShelahTreeForcing`, `metaLevel`, `fbt`, `binRestrict`, `fullBinaryTree` and
the order `≥` of the forcing.

Readings and restored conditions (DECISIONS S7 and S3):

* The book takes `V` to be a P-family throughout the section. Its hypothesis `IsPFamily V` is restored
  explicitly, since the forcing `𝕋^⊗_V` is only meant for P-families.
* The book's `min(s m)` and `max(s m) < min(s (m + 1))` presuppose nonempty sets, so each `s m` is required to be
  nonempty as a conjunct of the claim. The bounds are stated elementwise (every element of `s m` is at least
  `f₀ m`, and every element of `s m` is below every element of `s (m + 1)`), which is the same statement for
  nonempty sets.
* The book asserts `t(k_m) = 1` outright for every `t` in a meta-level set at `n`, which presupposes that the
  coordinate `k_m` exists, that is `k_m < n`. That bound is stated as part of the claim; it also gives the bound
  `k_m ≤ n` under which the book writes `Θ|_{k_m}`.
* In the clause `t(j) = 0` for `k_m < j < k_{m+1}`, `j` ranges over the coordinates of `t` (`j < n`). The book's
  proof gives `k (m + 1) ≤ n`, so this covers every such `j` there; the statement does not assert that bound, which
  the book does not state.

Nothing in the item is deferred. The proof follows the book's argument in three stages. First, the Maiden's
strategy in the star game is shown not to be winning because `V` is a P-family, which gives blocks of Death's
moves with union in `V`; the Maiden's moves are chosen above the previous moves and above `k (m + 1)`, so the
blocks are ordered and lie in the levels of the original condition. Second, the blocks that are nonempty are
selected, which makes every block nonempty. Third, the condition `T'` is obtained from `T` by keeping exactly
the nodes whose new coordinate at each block level has the prescribed bit pattern. The argument also checks
what the book leaves implicit: that `T'` is perfect and nonempty, and that every `fbt` set of `T'` lies in
`V` (the pruning changes these sets at higher levels, and this is handled by the filter property of `V`).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-! ### Auxiliary facts about the glossary notions -/

/-- Restricting a full restriction to fewer coordinates gives the full restriction. -/
private theorem binRestrict_mono {k k' n : ℕ} (hkk : k ≤ k') {Θ : Set (Fin n → Fin 2)}
    (h : binRestrict k' Θ = fullBinaryTree k') : binRestrict k Θ = fullBinaryTree k := by
  ext f
  refine ⟨fun _ => Set.mem_univ _, fun _ => ?_⟩
  have hg : (fun i : Fin k' => if hi : (i : ℕ) < k then f ⟨i, hi⟩ else 0) ∈ binRestrict k' Θ := by
    rw [h]
    exact Set.mem_univ _
  obtain ⟨t, ht, hk', hgt⟩ := hg
  refine ⟨t, ht, le_trans hkk hk', ?_⟩
  funext i
  have h1 := congrFun hgt (Fin.castLE hkk i)
  simp at h1
  exact h1

/-- A full restriction gives the full restriction to the coordinates of the same kind. -/
private theorem binRestrict_univ_of {kk n : ℕ} {Θ : Set (Fin n → Fin 2)}
    (h : ∀ u : Fin kk → Fin 2, ∃ t ∈ Θ, ∃ h : kk ≤ n, u = fun i => t (Fin.castLE h i)) :
    binRestrict kk Θ = fullBinaryTree kk := by
  ext f
  exact ⟨fun _ => Set.mem_univ _, fun _ => h f⟩

/-- The fbt sets decrease as the level index grows. -/
private theorem fbt_anti (T : Set ProductTreeNode) {k k' : ℕ} (hkk : k ≤ k') :
    fbt k' T ⊆ fbt k T := by
  intro n hn
  rw [mem_fbt_iff] at hn ⊢
  intro x hx
  obtain ⟨hne, hfull⟩ := hn x hx
  exact ⟨hne, binRestrict_mono hkk hfull⟩

/-- The index `m` is at most `k m`, since the levels grow by at least two. -/
private theorem k_ge {k : ℕ → ℕ} (hk : ∀ m, k m + 2 ≤ k (m + 1)) (m : ℕ) : m ≤ k m := by
  induction m with
  | zero => exact Nat.zero_le _
  | succ m ih =>
    have := hk m
    omega

/-- The level sequence is monotone. -/
private theorem k_mono {k : ℕ → ℕ} (hk : ∀ m, k m + 2 ≤ k (m + 1)) {a b : ℕ} (h : a ≤ b) :
    k a ≤ k b :=
  monotone_nat_of_le_succ (fun n => by have := hk n; omega) h

/-! ### Positivity of the family `V` -/

/-- A cofinite set lies in a free filter. -/
private theorem mem_Ici_of_free {F : Filter ℕ} (hF : IsFreeFilter F) (N : ℕ) : Ici N ∈ F := by
  apply ((isFreeFilter_iff F).1 hF).2
  rw [Set.compl_Ici]
  exact Set.finite_Iio N

/-- Removing an initial segment keeps a positive set positive. -/
private theorem sdiff_Iio_mem_pos {V : Set (Set ℕ)} {F : Filter ℕ} (hF : IsFreeFilter F)
    (hVeq : V = positiveSets F) {A : Set ℕ} (hA : A ∈ V) (N : ℕ) : A \ Iio N ∈ V := by
  subst hVeq
  rw [mem_positiveSets_iff] at hA ⊢
  intro z hz
  obtain ⟨p, hpA, hpz⟩ := hA (z ∩ Ici N) (Filter.inter_mem hz (mem_Ici_of_free hF N))
  exact ⟨p, ⟨hpA, (not_lt.2 hpz.2 : ¬ p < N)⟩, hpz.1⟩

/-- A positive set is infinite. -/
private theorem infinite_of_mem_pos {V : Set (Set ℕ)} {F : Filter ℕ} (hF : IsFreeFilter F)
    (hVeq : V = positiveSets F) {A : Set ℕ} (hA : A ∈ V) : A.Infinite := by
  subst hVeq
  rw [mem_positiveSets_iff] at hA
  apply Set.infinite_of_forall_exists_gt
  intro N
  obtain ⟨p, hpA, hpN⟩ := hA (Ici (N + 1)) (mem_Ici_of_free hF (N + 1))
  exact ⟨p, hpA, Nat.lt_of_lt_of_le (Nat.lt_succ_self N) hpN⟩

/-! ### The star game: blocks from the P-family property -/

/-- The bound of a history: the sum of the bounds of the Death moves in it. -/
private def histBnd (h : List (Set ℕ × Finset ℕ)) : ℕ :=
  (h.map fun p => p.2.sup id + 1).sum

private theorem length_runHistory {α β : Type} (r : Run α β) (n : ℕ) :
    (runHistory r n).length = n := by
  simp [runHistory]

private theorem histBnd_succ (r : Run (Set ℕ) (Finset ℕ)) (n : ℕ) :
    histBnd (runHistory r (n + 1)) = histBnd (runHistory r n) + ((r n).2.sup id + 1) := by
  simp [histBnd, runHistory, List.range_succ, List.map_append, List.sum_append]

private theorem lt_histBnd (r : Run (Set ℕ) (Finset ℕ)) {j n : ℕ} (h : j < n) :
    (r j).2.sup id < histBnd (runHistory r n) := by
  induction n with
  | zero => exact absurd h (Nat.not_lt_zero _)
  | succ n ih =>
    rw [histBnd_succ]
    by_cases hjn : j < n
    · have := ih hjn
      omega
    · have hj : j = n := by omega
      subst hj
      omega

private theorem histBnd_mono (r : Run (Set ℕ) (Finset ℕ)) {n n' : ℕ} (h : n ≤ n') :
    histBnd (runHistory r n) ≤ histBnd (runHistory r n') := by
  induction n', h using Nat.le_induction with
  | base => exact le_rfl
  | succ m _ ih =>
    rw [histBnd_succ]
    omega

/-- The Maiden's strategy: in round `m` she plays `X m` with the initial segment below `lo m` and below all the
Death moves so far removed. -/
private def maidenMove (X : ℕ → Set ℕ) (lo : ℕ → ℕ) : MaidenStrategy (Set ℕ) (Finset ℕ) :=
  fun h => X h.length \ Iio (lo h.length + histBnd h)

private theorem maidenMove_mem {V : Set (Set ℕ)} {F : Filter ℕ} (hF : IsFreeFilter F)
    (hVeq : V = positiveSets F) (X : ℕ → Set ℕ) (hXV : ∀ i, X i ∈ V) (lo : ℕ → ℕ)
    (h : List (Set ℕ × Finset ℕ)) : maidenMove X lo h ∈ V :=
  sdiff_Iio_mem_pos hF hVeq (hXV _) _

/-- The star game, played by the Maiden against the P-family `V`: a play of the Maiden's strategy in which the
Death moves obey their rules gives blocks, indexed by rounds, with the stated bounds and with union in `V`. -/
private theorem game {V : Set (Set ℕ)} (hV : IsPFamily V) (X : ℕ → Set ℕ) (hXV : ∀ i, X i ∈ V)
    (hX : ∀ i, X (i + 1) ⊆ X i) (lo : ℕ → ℕ) (hlo : Monotone lo) :
    ∃ B : ℕ → Finset ℕ, (∀ i, (B i : Set ℕ) ⊆ X i) ∧ (∀ i, ∀ x ∈ B i, lo i ≤ x) ∧
      (∀ i j, i < j → ∀ x ∈ B i, ∀ y ∈ B j, x < y) ∧ (⋃ i, (B i : Set ℕ)) ∈ V := by
  unfold IsPFamily at hV
  obtain ⟨hfree, hno⟩ := hV
  unfold IsFreeFamily at hfree
  obtain ⟨F, hF, hVeq⟩ := hfree
  have hinto : IsStrategyInto V (maidenMove X lo) := by
    unfold IsStrategyInto
    intro h _
    exact maidenMove_mem hF hVeq X hXV lo h
  have hnw : ¬ IsWinningStrategy maidenStarDeathLegal (maidenStarLegal V) (maidenStarDeathWins V)
      (maidenMove X lo) :=
    fun hw => hno ⟨maidenMove X lo, hinto, hw⟩
  unfold IsWinningStrategy at hnw
  push Not at hnw
  obtain ⟨r, hfol, hdl, hnot⟩ := hnw
  have hmove : ∀ i, (r i).1 = X i \ Iio (lo i + histBnd (runHistory r i)) := by
    intro i
    rw [hfol i]
    simp only [maidenMove, length_runHistory]
  have hmem : ∀ i, (r i).1 ∈ V := fun i => by
    rw [hfol i]
    exact maidenMove_mem hF hVeq X hXV lo _
  have hsubr : ∀ i, ((r i).2 : Set ℕ) ⊆ (r i).1 := fun i => hdl i
  have hlt : ∀ j i, j < i → ∀ x ∈ (r j).2, x < lo i + histBnd (runHistory r i) := by
    intro j i hji x hx
    have h1 : x ≤ (r j).2.sup id := Finset.le_sup (f := id) hx
    have h2 := lt_histBnd r hji
    omega
  have hNmono : ∀ a b, a ≤ b →
      lo a + histBnd (runHistory r a) ≤ lo b + histBnd (runHistory r b) := by
    intro a b hab
    have h1 := hlo hab
    have h2 := histBnd_mono r hab
    omega
  have hLegal : maidenStarLegal V r := by
    intro i
    refine ⟨hmem i, hsubr i, ?_⟩
    intro y hy
    rw [hmove (i + 1)] at hy
    rw [hmove i]
    obtain ⟨hyX, hyN⟩ := hy
    refine ⟨⟨hX i hyX, fun h => hyN (lt_of_lt_of_le h (hNmono i (i + 1) (by omega)))⟩, ?_⟩
    intro hmem'
    simp only [Set.mem_iUnion] at hmem'
    obtain ⟨j, hj, hyj⟩ := hmem'
    exact hyN (hlt j (i + 1) (by omega) y (Finset.mem_coe.1 hyj))
  have hDW : maidenStarDeathWins V r := hnot hLegal
  refine ⟨fun i => (r i).2, fun i x hx => ?_, fun i x hx => ?_, fun i j hij x hx y hy => ?_, hDW⟩
  · have h1 := hsubr i (Finset.mem_coe.2 hx)
    rw [hmove i] at h1
    exact h1.1
  · have h1 := hsubr i (Finset.mem_coe.2 hx)
    rw [hmove i] at h1
    have h2 : ¬ x < lo i + histBnd (runHistory r i) := h1.2
    omega
  · have h1 := hlt i (i + 1) (Nat.lt_succ_self i) x (Finset.mem_coe.2 hx)
    have h2 := hNmono (i + 1) j hij
    have h3 := hsubr j (Finset.mem_coe.2 hy)
    rw [hmove j] at h3
    have h4 : ¬ y < lo j + histBnd (runHistory r j) := h3.2
    omega

/-- Selecting the nonempty blocks of the game gives blocks that are all nonempty, still ordered, and with the same
union. -/
private theorem pick_blocks {V : Set (Set ℕ)} {F : Filter ℕ} (hF : IsFreeFilter F)
    (hVeq : V = positiveSets F) (X : ℕ → Set ℕ) (hX : ∀ i, X (i + 1) ⊆ X i) (lo : ℕ → ℕ)
    (hlo : Monotone lo) (B : ℕ → Finset ℕ) (hBX : ∀ i, (B i : Set ℕ) ⊆ X i)
    (hBlo : ∀ i, ∀ x ∈ B i, lo i ≤ x)
    (hBord : ∀ i j, i < j → ∀ x ∈ B i, ∀ y ∈ B j, x < y) (hBU : (⋃ i, (B i : Set ℕ)) ∈ V) :
    ∃ s : ℕ → Finset ℕ, (∀ j, (s j).Nonempty) ∧ (∀ j, ∀ x ∈ s j, lo j ≤ x) ∧
      (∀ i j, i < j → ∀ x ∈ s i, ∀ y ∈ s j, x < y) ∧ (∀ j, (s j : Set ℕ) ⊆ X j) ∧
      (⋃ j, (s j : Set ℕ)) ∈ V := by
  classical
  have hinf : (Set.ofPred fun i => (B i).Nonempty).Infinite := by
    intro hfin
    obtain ⟨M, hM⟩ := hfin.bddAbove
    refine infinite_of_mem_pos hF hVeq hBU (Set.Finite.subset (Finset.finite_toSet
      ((Finset.range (M + 1)).biUnion B)) ?_)
    intro x hx
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hx
    have hiM : i ≤ M := hM (show i ∈ Set.ofPred fun i => (B i).Nonempty from ⟨x, Finset.mem_coe.1 hi⟩)
    exact Finset.mem_coe.2 (Finset.mem_biUnion.2 ⟨i, Finset.mem_range.2 (by omega), Finset.mem_coe.1 hi⟩)
  have ha : StrictMono (Nat.nth fun i => (B i).Nonempty) := Nat.nth_strictMono hinf
  have hane : ∀ j, (B (Nat.nth (fun i => (B i).Nonempty) j)).Nonempty :=
    fun j => Nat.nth_mem_of_infinite hinf j
  have hid : ∀ j, j ≤ Nat.nth (fun i => (B i).Nonempty) j := fun j => ha.id_le j
  have hanti : Antitone X := antitone_nat_of_succ_le (fun n => hX n)
  refine ⟨fun j => B (Nat.nth (fun i => (B i).Nonempty) j), hane, ?_, ?_, ?_, ?_⟩
  · intro j x hx
    exact le_trans (hlo (hid j)) (hBlo _ x hx)
  · intro i j hij x hx y hy
    exact hBord _ _ (ha hij) x hx y hy
  · intro j x hx
    exact hanti (hid j) (hBX _ hx)
  · have heq : (⋃ j, ((B (Nat.nth (fun i => (B i).Nonempty) j)) : Set ℕ)) = ⋃ i, (B i : Set ℕ) := by
      apply Set.Subset.antisymm
      · exact Set.iUnion_subset fun j => Set.subset_iUnion (fun i => (B i : Set ℕ)) _
      · refine Set.iUnion_subset fun i => ?_
        intro x hx
        have hi : (B i).Nonempty := ⟨x, Finset.mem_coe.1 hx⟩
        have hc : Nat.nth (fun i => (B i).Nonempty) (Nat.count (fun i => (B i).Nonempty) i) = i :=
          Nat.nth_count hi
        exact Set.mem_iUnion.2 ⟨Nat.count (fun i => (B i).Nonempty) i, by
          rw [hc]
          exact hx⟩
    rw [heq]
    exact hBU

/-! ### The pruned tree -/

/-- The bit pattern at a level: the coordinate `a` is `1` and the coordinates strictly between `a` and `b` are
`0`, whenever the coordinate `a` exists. -/
private def OkBits (a b : ℕ) {n : ℕ} (t : Fin n → Fin 2) : Prop :=
  ∀ h : a < n, t ⟨a, h⟩ = 1 ∧ ∀ j (hj : j < n), a < j → j < b → t ⟨j, hj⟩ = 0

/-- A node is good when, at each level `n` of a block `j`, its new coordinate has the bit pattern of block `j`. -/
private def GoodNode (s : ℕ → Finset ℕ) (k : ℕ → ℕ) (ν : ProductTreeNode) : Prop :=
  ∀ j n (hn : n < ν.1 + 1), n ∈ s j → OkBits (k j) (k (j + 1)) (ν.2 ⟨n, hn⟩)

/-- The pruned tree: the nodes of `T` that are good. -/
private def pruned (T : Set ProductTreeNode) (s : ℕ → Finset ℕ) (k : ℕ → ℕ) : Set ProductTreeNode :=
  {ν | ν ∈ T ∧ GoodNode s k ν}

private theorem mem_pruned {T : Set ProductTreeNode} {s : ℕ → Finset ℕ} {k : ℕ → ℕ}
    {ν : ProductTreeNode} : ν ∈ pruned T s k ↔ ν ∈ T ∧ GoodNode s k ν :=
  Iff.rfl

private theorem extendNode_apply_lt (y : ProductTreeNode) (t : Fin (y.1 + 1) → Fin 2) {l : ℕ}
    (hl : l < y.1 + 1) (hl' : l < y.1 + 1 + 1) :
    (extendNode y t).2 ⟨l, hl'⟩ = y.2 ⟨l, hl⟩ := by
  change Fin.snoc (α := fun l : Fin (y.1 + 1 + 1) => Fin (l : ℕ) → Fin 2) y.2 t
    (Fin.castSucc ⟨l, hl⟩) = y.2 ⟨l, hl⟩
  rw [Fin.snoc_castSucc]

private theorem extendNode_apply_last (y : ProductTreeNode) (t : Fin (y.1 + 1) → Fin 2)
    (hl : y.1 + 1 < y.1 + 1 + 1) : (extendNode y t).2 ⟨y.1 + 1, hl⟩ = t := by
  change Fin.snoc (α := fun l : Fin (y.1 + 1 + 1) => Fin (l : ℕ) → Fin 2) y.2 t
    (Fin.last (y.1 + 1)) = t
  rw [Fin.snoc_last]

/-- The goodness of an extension of a good node is the bit pattern of the new coordinate. -/
private theorem good_extendNode_iff {s : ℕ → Finset ℕ} {k : ℕ → ℕ} {x : ProductTreeNode}
    (hx : GoodNode s k x) (t : Fin (x.1 + 1) → Fin 2) :
    GoodNode s k (extendNode x t) ↔ ∀ j, x.1 + 1 ∈ s j → OkBits (k j) (k (j + 1)) t := by
  constructor
  · intro h j hj
    have hv := h j (x.1 + 1) (Nat.lt_succ_self _) hj
    rw [extendNode_apply_last x t (Nat.lt_succ_self _)] at hv
    exact hv
  · intro h j n hn hnj
    rcases Nat.lt_or_ge n (x.1 + 1) with hlt | hge
    · rw [extendNode_apply_lt x t hlt hn]
      exact hx j n hlt hnj
    · have hn' : n = x.1 + 1 := by
        have : n < x.1 + 1 + 1 := hn
        omega
      subst hn'
      rw [extendNode_apply_last x t hn]
      exact h j hnj

private theorem tree_child {T : Set ProductTreeNode} (hTp : IsPerfectProductTree T)
    {y : ProductTreeNode} (hy : y ∈ T) : ∃ t : Fin (y.1 + 1) → Fin 2, extendNode y t ∈ T := by
  obtain ⟨ν, hν, ν', hν', hyν, hyν', hn1, _⟩ := hTp.2 y hy
  have hlev : y.1 < ν.1 := by
    by_contra hc
    apply hn1
    have := hyν'.1
    refine ⟨by omega, fun l hl hm => ?_⟩
    have hl' : l < y.1 + 1 := by have := hyν.1; omega
    exact (hyν.2 l hl' hl).symm.trans (hyν'.2 l hl' hm)
  refine ⟨ν.2 ⟨y.1 + 1, Nat.succ_lt_succ hlev⟩, ?_⟩
  refine hTp.1 ν hν _ ⟨by show y.1 + 1 ≤ ν.1; omega, fun l hl hm => ?_⟩
  by_cases hl' : l < y.1 + 1
  · rw [extendNode_apply_lt y _ hl' hl]
    exact hyν.2 l hl' hm
  · have hlE : l = y.1 + 1 := by
      have : l < y.1 + 1 + 1 := hl
      omega
    subst hlE
    exact extendNode_apply_last y _ hl

private theorem block_child {T : Set ProductTreeNode}
    {s : ℕ → Finset ℕ} {k : ℕ → ℕ} (hk : ∀ m, k m + 2 ≤ k (m + 1))
    (hsf : ∀ j, ∀ x ∈ s j, x ∈ fbt (k (j + 1)) T) (hlt : ∀ j, ∀ x ∈ s j, k (j + 1) < x)
    (hord : ∀ i j, i < j → ∀ x ∈ s i, ∀ y ∈ s j, x < y)
    {j : ℕ} {y : ProductTreeNode} (hy : y ∈ pruned T s k) (hyj : y.1 + 1 ∈ s j)
    (u : Fin (k j) → Fin 2) :
    ∃ t : Fin (y.1 + 1) → Fin 2, extendNode y t ∈ pruned T s k ∧
      ∃ h : k j ≤ y.1 + 1, u = fun i => t (Fin.castLE h i) := by
  obtain ⟨hyT, hyG⟩ := mem_pruned.1 hy
  have hkj1 : k j < k (j + 1) := by have := hk j; omega
  have hkjy : k (j + 1) < y.1 + 1 := hlt j _ hyj
  have hfull : (fun i : Fin (k (j + 1)) => if hi : (i : ℕ) < k j then u ⟨i, hi⟩
      else if (i : ℕ) = k j then (1 : Fin 2) else 0) ∈ binRestrict (k (j + 1)) (thetaSet T y) := by
    have hk1 := hsf j _ hyj
    rw [mem_fbt_iff] at hk1
    obtain ⟨-, hK2⟩ := hk1 y ⟨hyT, rfl⟩
    rw [hK2]
    exact Set.mem_univ _
  obtain ⟨t, ht, h', hvt⟩ := hfull
  have hv : ∀ i : Fin (k (j + 1)), (if hi : (i : ℕ) < k j then u ⟨i, hi⟩
      else if (i : ℕ) = k j then (1 : Fin 2) else 0) = t (Fin.castLE h' i) :=
    fun i => congrFun hvt i
  have hb1 : ∀ h : k j < y.1 + 1, t ⟨k j, h⟩ = 1 := by
    intro h
    have h1 := hv ⟨k j, hkj1⟩
    simpa using h1.symm
  have hb2 : ∀ j' (hj' : j' < y.1 + 1), k j < j' → j' < k (j + 1) → t ⟨j', hj'⟩ = 0 := by
    intro j' hj' h1 h2
    have h3 := hv ⟨j', h2⟩
    have h4 : ¬ j' < k j := by omega
    have h5 : j' ≠ k j := by omega
    simpa [h4, h5] using h3.symm
  have hOk : OkBits (k j) (k (j + 1)) t := fun h => ⟨hb1 h, fun j' hj' h1 h2 => hb2 j' hj' h1 h2⟩
  have hext : extendNode y t ∈ pruned T s k := by
    refine mem_pruned.2 ⟨ht, ?_⟩
    refine (good_extendNode_iff hyG t).2 ?_
    intro j' hj'
    rcases lt_trichotomy j' j with h1 | h1 | h1
    · exact absurd (hord j' j h1 _ hj' _ hyj) (lt_irrefl _)
    · subst h1
      exact hOk
    · exact absurd (hord j j' h1 _ hyj _ hj') (lt_irrefl _)
  refine ⟨t, hext, by omega, ?_⟩
  funext i
  have h3 := hv ⟨i, lt_of_lt_of_le i.isLt (Nat.le_of_lt hkj1)⟩
  have hi : (i : ℕ) < k j := i.isLt
  have h4 : u i = t (Fin.castLE h' ⟨i, lt_of_lt_of_le i.isLt (Nat.le_of_lt hkj1)⟩) := by
    simpa [hi] using h3
  exact h4

private theorem pruned_child {T : Set ProductTreeNode} (hTp : IsPerfectProductTree T)
    {s : ℕ → Finset ℕ} {k : ℕ → ℕ} (hk : ∀ m, k m + 2 ≤ k (m + 1))
    (hsf : ∀ j, ∀ x ∈ s j, x ∈ fbt (k (j + 1)) T) (hlt : ∀ j, ∀ x ∈ s j, k (j + 1) < x)
    (hord : ∀ i j, i < j → ∀ x ∈ s i, ∀ y ∈ s j, x < y)
    {y : ProductTreeNode} (hy : y ∈ pruned T s k) :
    ∃ t : Fin (y.1 + 1) → Fin 2, extendNode y t ∈ pruned T s k := by
  by_cases hc : ∃ j, y.1 + 1 ∈ s j
  · obtain ⟨j, hj⟩ := hc
    obtain ⟨t, ht, -⟩ := block_child hk hsf hlt hord hy hj (fun _ => 0)
    exact ⟨t, ht⟩
  · obtain ⟨t, ht⟩ := tree_child hTp (mem_pruned.1 hy).1
    refine ⟨t, mem_pruned.2 ⟨ht, ?_⟩⟩
    exact (good_extendNode_iff (mem_pruned.1 hy).2 t).2 (fun j hj => absurd ⟨j, hj⟩ hc)

private theorem pruned_desc {T : Set ProductTreeNode} (hTp : IsPerfectProductTree T)
    {s : ℕ → Finset ℕ} {k : ℕ → ℕ} (hk : ∀ m, k m + 2 ≤ k (m + 1))
    (hsf : ∀ j, ∀ x ∈ s j, x ∈ fbt (k (j + 1)) T) (hlt : ∀ j, ∀ x ∈ s j, k (j + 1) < x)
    (hord : ∀ i j, i < j → ∀ x ∈ s i, ∀ y ∈ s j, x < y)
    {η : ProductTreeNode} (hη : η ∈ pruned T s k) :
    ∀ M, η.1 ≤ M → ∃ y ∈ pruned T s k, productPreccurlyeq η y ∧ y.1 = M := by
  intro M hM
  induction M, hM using Nat.le_induction with
  | base => exact ⟨η, hη, productPreccurlyeq_refl η, rfl⟩
  | succ m hm ih =>
    obtain ⟨y, hy, hηy, hyM⟩ := ih
    obtain ⟨t, ht⟩ := pruned_child hTp hk hsf hlt hord hy
    refine ⟨extendNode y t, ht, productPreccurlyeq_trans hηy (productPreccurlyeq_extendNode y t), ?_⟩
    show y.1 + 1 = m + 1
    omega

/-- The pruned tree is a perfect tree, when the blocks are nonempty and each block index is positive where the
branching is used. -/
private theorem pruned_perfect {T : Set ProductTreeNode} (hTp : IsPerfectProductTree T)
    {s : ℕ → Finset ℕ} {k : ℕ → ℕ} (hk : ∀ m, k m + 2 ≤ k (m + 1))
    (hne : ∀ j, (s j).Nonempty)
    (hsf : ∀ j, ∀ x ∈ s j, x ∈ fbt (k (j + 1)) T) (hlt : ∀ j, ∀ x ∈ s j, k (j + 1) < x)
    (hord : ∀ i j, i < j → ∀ x ∈ s i, ∀ y ∈ s j, x < y) :
    IsPerfectProductTree (pruned T s k) := by
  refine ⟨?_, ?_⟩
  · intro η hη ν hν
    obtain ⟨hηT, hηG⟩ := mem_pruned.1 hη
    refine mem_pruned.2 ⟨hTp.1 η hηT ν hν, ?_⟩
    intro j n hn hnj
    have hn' : n < η.1 + 1 := by
      have := hν.1
      omega
    rw [hν.2 n hn hn']
    exact hηG j n hn' hnj
  · intro η hη
    obtain ⟨hηT, -⟩ := mem_pruned.1 hη
    obtain ⟨x, hx⟩ := hne (η.1 + 1)
    have hxlt := hlt (η.1 + 1) x hx
    have hkge := k_ge hk (η.1 + 1 + 1)
    obtain ⟨y, hy, hηy, hyx⟩ := pruned_desc hTp hk hsf hlt hord hη (x - 1) (by omega)
    have hyS : y.1 + 1 ∈ s (η.1 + 1) := by
      have : y.1 + 1 = x := by omega
      rw [this]
      exact hx
    have hj1 : 1 ≤ k (η.1 + 1) := by
      have := k_ge hk (η.1 + 1)
      omega
    obtain ⟨t1, ht1, h1, hu1⟩ := block_child hk hsf hlt hord hy hyS (fun _ => 0)
    obtain ⟨t2, ht2, h2, hu2⟩ := block_child hk hsf hlt hord hy hyS
      (fun i => if (i : ℕ) = 0 then (1 : Fin 2) else 0)
    have hne12 : t1 ≠ t2 := by
      intro heq
      have e1 : (0 : Fin 2) = t1 (Fin.castLE h1 ⟨0, hj1⟩) := congrFun hu1 ⟨0, hj1⟩
      have e2 : (1 : Fin 2) = t1 (Fin.castLE h2 ⟨0, hj1⟩) := by
        have := congrFun hu2 ⟨0, hj1⟩
        rw [← heq] at this
        exact this
      exact absurd (e1.trans e2.symm) (by decide)
    refine ⟨extendNode y t1, ht1, extendNode y t2, ht2, ?_, ?_, ?_, ?_⟩
    · exact productPreccurlyeq_trans hηy (productPreccurlyeq_extendNode y t1)
    · exact productPreccurlyeq_trans hηy (productPreccurlyeq_extendNode y t2)
    · exact not_productPreccurlyeq_extendNode hne12
    · exact not_productPreccurlyeq_extendNode hne12.symm

private theorem pruned_nonempty {T : Set ProductTreeNode} (hTp : IsPerfectProductTree T)
    (hTne : T.Nonempty) {s : ℕ → Finset ℕ} {k : ℕ → ℕ}
    (hlt : ∀ j, ∀ x ∈ s j, k (j + 1) < x) : (pruned T s k).Nonempty := by
  obtain ⟨η, hη⟩ := hTne
  let r0 : ProductTreeNode := ⟨0, fun l => η.2 ⟨l.1, by have := l.isLt; omega⟩⟩
  have hr0T : r0 ∈ T := hTp.1 η hη r0 ⟨Nat.zero_le _, fun l hl hm => rfl⟩
  refine ⟨r0, mem_pruned.2 ⟨hr0T, ?_⟩⟩
  intro j n hn hnj
  have hn0 : n = 0 := by
    have : n < 0 + 1 := hn
    omega
  have := hlt j n hnj
  omega

/-- A block of `s` lies in `fbt` of the pruned tree at every level up to the block's own level. -/
private theorem fbt_of_block {T : Set ProductTreeNode}
    {s : ℕ → Finset ℕ} {k : ℕ → ℕ} (hk : ∀ m, k m + 2 ≤ k (m + 1))
    (hsf : ∀ j, ∀ x ∈ s j, x ∈ fbt (k (j + 1)) T) (hlt : ∀ j, ∀ x ∈ s j, k (j + 1) < x)
    (hord : ∀ i j, i < j → ∀ x ∈ s i, ∀ y ∈ s j, x < y)
    {kk j p : ℕ} (hkj : kk ≤ k j) (hp : p ∈ s j) : p ∈ fbt kk (pruned T s k) := by
  rw [mem_fbt_iff]
  intro x hx
  obtain ⟨hxP, hxp⟩ := hx
  subst hxp
  have hbl : ∀ u : Fin (k j) → Fin 2, ∃ t ∈ thetaSet (pruned T s k) x,
      ∃ h : k j ≤ x.1 + 1, u = fun i => t (Fin.castLE h i) := by
    intro u
    obtain ⟨t, ht, h', hu⟩ := block_child hk hsf hlt hord hxP hp u
    exact ⟨t, ht, h', hu⟩
  have hbin := binRestrict_univ_of hbl
  obtain ⟨t0, ht0, -⟩ := hbl (fun _ => 0)
  exact ⟨⟨t0, ht0⟩, binRestrict_mono hkj hbin⟩

private theorem pruned_fbt {T : Set ProductTreeNode}
    {s : ℕ → Finset ℕ} {k : ℕ → ℕ} (hk : ∀ m, k m + 2 ≤ k (m + 1))
    (hsf : ∀ j, ∀ x ∈ s j, x ∈ fbt (k (j + 1)) T) (hlt : ∀ j, ∀ x ∈ s j, k (j + 1) < x)
    (hord : ∀ i j, i < j → ∀ x ∈ s i, ∀ y ∈ s j, x < y)
    {V : Set (Set ℕ)} {F : Filter ℕ} (hF : IsFreeFilter F) (hVeq : V = positiveSets F)
    (hfbt : ∀ kk, fbt kk T ∈ V) (kk : ℕ) :
    fbt kk (pruned T s k) ∈ V := by
  subst hVeq
  rw [mem_positiveSets_iff]
  intro z hz
  set N := 1 + (Finset.range kk).sup (fun j => (s j).sup id) with hN
  obtain ⟨p, hp1, hp2⟩ := (mem_positiveSets_iff F (fbt kk T)).1 (hfbt kk) (z ∩ Ici N)
    (Filter.inter_mem hz (mem_Ici_of_free hF N))
  by_cases hS : ∃ j, p ∈ s j
  · obtain ⟨j, hj⟩ := hS
    have hkk : kk ≤ j := by
      by_contra hc
      have h1 : p ≤ (s j).sup id := Finset.le_sup (f := id) hj
      have h2 : (s j).sup id ≤ (Finset.range kk).sup (fun j => (s j).sup id) :=
        Finset.le_sup (f := fun j => (s j).sup id) (Finset.mem_range.2 (by omega))
      have h3 : N ≤ p := hp2.2
      omega
    exact ⟨p, fbt_of_block hk hsf hlt hord (le_trans hkk (k_ge hk j)) hj, hp2.1⟩
  · simp only [not_exists] at hS
    have hpf : p ∈ fbt kk (pruned T s k) := by
      rw [mem_fbt_iff]
      intro x hx
      obtain ⟨hxP, hxp⟩ := hx
      have hxT : x ∈ T := (mem_pruned.1 hxP).1
      have hxG : GoodNode s k x := (mem_pruned.1 hxP).2
      have hΘ : thetaSet (pruned T s k) x = thetaSet T x := by
        ext t
        show extendNode x t ∈ pruned T s k ↔ extendNode x t ∈ T
        rw [mem_pruned]
        constructor
        · exact fun h => h.1
        · intro h
          refine ⟨h, (good_extendNode_iff hxG t).2 ?_⟩
          intro j hj
          exact absurd (hxp ▸ hj) (hS j)
      rw [hΘ]
      exact (mem_fbt_iff kk T p).1 hp1 x ⟨hxT, hxp⟩
    exact ⟨p, hpf, hp2.1⟩

/-! ### The main theorem -/

/-- Halbeisen 28.2. Given a strictly increasing `f₀`, levels `k` with gaps of at least two, and a condition `T`
of Shelah's product tree forcing for a P-family `V`, there are a condition `T' ≥ T` and finite sets `s m` of
naturals whose union lies in `V`, with the blocks increasing above `f₀`, the blocks lying in `fbt (k m)` of `T'`,
and the meta-level sets of `T'` at each element of a block being full up to `k m` with the stated bit pattern. -/
theorem exists_shelah_condition_and_levels (V : Set (Set ℕ)) (hV : IsPFamily V)
    (f₀ : ℕ → ℕ) (hf₀ : StrictMono f₀) (k : ℕ → ℕ) (hk : ∀ m, k m + 2 ≤ k (m + 1))
    (T : ShelahTreeForcing V) :
    ∃ (T' : ShelahTreeForcing V) (s : ℕ → Finset ℕ),
      T' ≥ T ∧
      (⋃ m, (s m : Set ℕ)) ∈ V ∧
      (∀ m, (s m).Nonempty ∧ (∀ x ∈ s m, f₀ m ≤ x) ∧ (∀ a ∈ s m, ∀ b ∈ s (m + 1), a < b) ∧
        ∀ n ∈ s m, n ∈ fbt (k m) T'.1) ∧
      (∀ m, ∀ n ∈ s m, ∀ p ∈ metaLevel T'.1 n,
        ∃ h : k m < p.1, binRestrict (k m) p.2 = fullBinaryTree (k m) ∧
        ∀ t ∈ p.2, t ⟨k m, h⟩ = 1 ∧
          ∀ j (hj : j < p.1), k m < j → j < k (m + 1) → t ⟨j, hj⟩ = 0) := by
  have hT0 : IsPerfectProductTree T.1 ∧ T.1.Nonempty ∧ ∀ kk, fbt kk T.1 ∈ V := T.2
  obtain ⟨hTp, hTne, hTfbt⟩ := hT0
  have hfree : IsFreeFamily V := hV.1
  obtain ⟨F, hF, hVeq⟩ := hfree
  have hlo : Monotone (fun i => f₀ i + k (i + 1) + 1) := by
    intro a b hab
    have h1 := hf₀.monotone hab
    have h2 := k_mono hk (show a + 1 ≤ b + 1 by omega)
    show f₀ a + k (a + 1) + 1 ≤ f₀ b + k (b + 1) + 1
    omega
  have hX : ∀ i, fbt (k (i + 1 + 1)) T.1 ⊆ fbt (k (i + 1)) T.1 :=
    fun i => fbt_anti T.1 (by have := hk (i + 1); omega)
  obtain ⟨B, hBX, hBlo, hBord, hBU⟩ :=
    game hV (fun i => fbt (k (i + 1)) T.1) (fun i => hTfbt _) hX (fun i => f₀ i + k (i + 1) + 1) hlo
  obtain ⟨s, hsne, hslo, hsord, hsX, hsU⟩ := pick_blocks hF hVeq (fun i => fbt (k (i + 1)) T.1) hX
    (fun i => f₀ i + k (i + 1) + 1) hlo B hBX hBlo hBord hBU
  have hsf : ∀ j, ∀ x ∈ s j, x ∈ fbt (k (j + 1)) T.1 := fun j x hx => hsX j hx
  have hslt : ∀ j, ∀ x ∈ s j, k (j + 1) < x := by
    intro j x hx
    have h : f₀ j + k (j + 1) + 1 ≤ x := hslo j x hx
    omega
  have hsord' : ∀ i j, i < j → ∀ x ∈ s i, ∀ y ∈ s j, x < y := hsord
  have hperf := pruned_perfect hTp hk hsne hsf hslt hsord'
  have hne' := pruned_nonempty hTp hTne hslt
  have hVfbt : ∀ kk, fbt kk (pruned T.1 s k) ∈ V := fun kk =>
    pruned_fbt hk hsf hslt hsord' hF hVeq hTfbt kk
  let T' : ShelahTreeForcing V := ⟨pruned T.1 s k, ⟨hperf, hne', hVfbt⟩⟩
  refine ⟨T', s, ?_, hsU, ?_, ?_⟩
  · exact (ShelahTreeForcing.le_iff T T').2 (fun x hx => (mem_pruned.1 hx).1)
  · intro m
    refine ⟨hsne m, fun x hx => ?_, fun a ha b hb => hsord' m (m + 1) (Nat.lt_succ_self m) a ha b hb,
      fun n hn => fbt_of_block hk hsf hslt hsord' (le_refl _) hn⟩
    have h : f₀ m + k (m + 1) + 1 ≤ x := hslo m x hx
    omega
  · intro m n hn p hp
    obtain ⟨x, ⟨hxP, hxn⟩, rfl⟩ := hp
    subst hxn
    have hlt' : k m < x.1 + 1 := by
      have := hslt m _ hn
      have := hk m
      omega
    refine ⟨hlt', binRestrict_univ_of (fun u => ?_), fun t ht => ?_⟩
    · obtain ⟨t', ht', h', hu⟩ := block_child hk hsf hslt hsord' hxP hn u
      exact ⟨t', ht', h', hu⟩
    · have hg : GoodNode s k (extendNode x t) := (mem_pruned.1 (show extendNode x t ∈ pruned T.1 s k from ht)).2
      exact (good_extendNode_iff (mem_pruned.1 hxP).2 t).1 hg m hn hlt'

end Halbeisen
