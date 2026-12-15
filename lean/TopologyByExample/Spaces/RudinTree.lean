/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.GeneralTopologyDefinitions

/-!
# Rudin's cyclic monotonically normal space

M. E. Rudin, *A cyclic monotonically normal space which is not `K₀`*, Proc. Amer. Math. Soc. 119
(1993), 303-307, built a monotonically normal space on the full ternary tree of height `ω + 1`
in which every monotone neighbourhood operator has a cycle of three points, and which is not a
`K₀`-space. This file formalizes a presentation of her example and proves these three facts.
No novelty is claimed.

## The space

A point of `RudinTree` is a pair of a branch `y : ℕ → Fin 3` and a height in `ℕ∞`. The points of
height `⊤` are the branches of the ternary tree. A point `(w, m)` of finite height stands for the
node `w ↾ m` of the tree. Two such points with the same restriction are different points of the
space, but no neighbourhood below distinguishes them. So the space is Rudin's space with every
node replaced by a discrete set of copies. This avoids finite sequences altogether and changes
nothing in the argument.

The points of finite height are isolated. The basic neighbourhood `nbhd n y` of a branch `y`
consists of `y`, the nodes of `y` of height greater than `n`, and, for every `k > n`, everything
passing through the node `(y ↾ k) ⌢ (y k - 1)`. So at each level above `n` exactly one of the two
siblings of the branch is included together with its cone, and the choice of sibling rotates
with the value of the branch. Rudin includes the sibling `y k + 1` instead; the mirror image is
used here because it matches the direction of the cycles in the definition of acyclic monotone
normality.

## Main results

* `RudinTree.instMonotonicallyNormalSpace`: the operator sending a branch `y` and an open set `U`
  to the union of the basic neighbourhoods of `y` inside `U` witnesses monotone normality. If `y`
  and `y'` first differ at level `k` and `y k = y' k + 1`, then `y'` lies in `nbhd n y` for all
  `n < k`, while for `n ≥ k` the set `nbhd n y` misses every basic neighbourhood of `y'`.
* `RudinTree.not_acyclicallyMonotonicallyNormal`: let `G` be a monotone neighbourhood
  operator, and choose `f y` with `nbhd (f y) y ⊆ G y (nbhd 0 y)`. A diagonal argument
  (`RudinTree.exists_node_of_levels`) gives a node `w ↾ m` and branches `y₀`, `y₁`, `y₂` through
  its three children with `f (yᵢ) < m`. Then `yᵢ₊₁ ∉ nbhd 0 yᵢ`, so by monotonicity the node lies
  in `G yᵢ {yᵢ₊₁}ᶜ` for all three `i`. This is a cycle of length three.
* `RudinTree.not_kZeroSpace`: let `F` be the closed set of branches and let `κ` be an operator
  for `F`. Write `U y n` for the trace on `F` of `nbhd n y`; then `κ (U y n)` contains
  `nbhd (G y n) y` for some level `G y n`. A category argument on the ternary tree
  (`RudinTree.exists_dense_node`), applied twice, gives a node `w ↾ m` and finitely many branches
  `yᵢ` (through the three children of `w ↾ m`) and `z k` (through the siblings
  `(w ↾ k) ⌢ (w k + 1)`, `n < k < m`) such that the isolated point `⟨w, m⟩` lies in `κ` of each
  of the traces `U yᵢ n` and `U (z k) 0`. As `κ` preserves finite intersections, it lies in `κ`
  of their intersection, which is empty; this contradicts `κ ∅ = ∅`. The argument was written
  for this presentation and has not been compared with the one in Rudin's paper.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function

namespace TopologyByExample

/-- The underlying set of Rudin's cyclic monotonically normal space. A point of height `⊤` is a
branch of the full ternary tree. A point `⟨w, m⟩` of finite height `m` represents the node
`w ↾ m`. -/
@[ext]
structure RudinTree : Type where
  /-- A branch through the point. Only the values below the height matter. -/
  branch : ℕ → Fin 3
  /-- The height of the point: `⊤` for a branch, finite for a node. -/
  height : ℕ∞

namespace RudinTree

/-- No element of `Fin 3` is its own successor. -/
lemma fin_three_ne_add_one (a : Fin 3) : a ≠ a + 1 := by decide +revert

/-- No element of `Fin 3` is its own second successor. -/
lemma fin_three_ne_add_two (a : Fin 3) : a ≠ a + 1 + 1 := by decide +revert

/-- Of two distinct elements of `Fin 3` one is the successor of the other. -/
lemma fin_three_eq_add_one_or (a b : Fin 3) (h : a ≠ b) : a = b + 1 ∨ b = a + 1 := by
  decide +revert

/-- The basic neighbourhood of the branch `y` at level `n`. It consists of the points on `y` of
height greater than `n`, and of the points of height greater than `k` which leave `y` at some
level `k > n` through the sibling `y k - 1`. -/
def nbhd (n : ℕ) (y : ℕ → Fin 3) : Set RudinTree :=
  {p | ((n : ℕ∞) < p.height ∧ ∀ i : ℕ, (i : ℕ∞) < p.height → p.branch i = y i) ∨
    ∃ k : ℕ, n < k ∧ (k : ℕ∞) < p.height ∧ (∀ i < k, p.branch i = y i) ∧
      y k = p.branch k + 1}

/-- A branch lies in each of its basic neighbourhoods. -/
lemma top_mem_nbhd (n : ℕ) (y : ℕ → Fin 3) : (⟨y, ⊤⟩ : RudinTree) ∈ nbhd n y :=
  Or.inl ⟨ENat.natCast_lt_top n, fun _ _ => rfl⟩

/-- The basic neighbourhoods of a branch decrease with the level. -/
lemma nbhd_anti {n n' : ℕ} (h : n ≤ n') (y : ℕ → Fin 3) : nbhd n' y ⊆ nbhd n y := by
  rintro p (⟨hn, hp⟩ | ⟨k, hk, hkp, hp, hs⟩)
  · exact Or.inl ⟨lt_of_le_of_lt (Nat.cast_le.2 h) hn, hp⟩
  · exact Or.inr ⟨k, lt_of_le_of_lt h hk, hkp, hp, hs⟩

/-- Every point of `nbhd n y` has height greater than `n` and agrees with `y` up to level `n`
inclusive. -/
lemma lt_height_and_eq_of_mem_nbhd {n : ℕ} {y : ℕ → Fin 3} {p : RudinTree}
    (hp : p ∈ nbhd n y) : (n : ℕ∞) < p.height ∧ ∀ i ≤ n, p.branch i = y i := by
  rcases hp with ⟨hn, hp⟩ | ⟨k, hk, hkp, hp, -⟩
  · exact ⟨hn, fun i hi => hp i (lt_of_le_of_lt (Nat.cast_le.2 hi) hn)⟩
  · exact ⟨lt_trans (Nat.cast_lt.2 hk) hkp, fun i hi => hp i (lt_of_le_of_lt hi hk)⟩

/-- Rudin's topology: a set is open if it contains a basic neighbourhood of each of its
branches. The points of finite height are isolated. -/
instance : TopologicalSpace RudinTree where
  IsOpen U := ∀ y : ℕ → Fin 3, (⟨y, ⊤⟩ : RudinTree) ∈ U → ∃ n, nbhd n y ⊆ U
  isOpen_univ := fun _ _ => ⟨0, subset_univ _⟩
  isOpen_inter := by
    intro U V hU hV y hy
    obtain ⟨n, hn⟩ := hU y hy.1
    obtain ⟨m, hm⟩ := hV y hy.2
    exact ⟨max n m, subset_inter ((nbhd_anti (le_max_left n m) y).trans hn)
      ((nbhd_anti (le_max_right n m) y).trans hm)⟩
  isOpen_sUnion := by
    intro S hS y hy
    obtain ⟨U, hUS, hyU⟩ := hy
    obtain ⟨n, hn⟩ := hS U hUS y hyU
    exact ⟨n, hn.trans (subset_sUnion_of_mem hUS)⟩

/-- The definition of the open sets of `RudinTree`. -/
lemma isOpen_iff {U : Set RudinTree} :
    IsOpen U ↔ ∀ y : ℕ → Fin 3, (⟨y, ⊤⟩ : RudinTree) ∈ U → ∃ n, nbhd n y ⊆ U := Iff.rfl

/-- The basic neighbourhoods are open. -/
lemma isOpen_nbhd (n : ℕ) (y : ℕ → Fin 3) : IsOpen (nbhd n y) := by
  rw [isOpen_iff]
  rintro y' (⟨-, hy'⟩ | ⟨k, hk, -, hy', hs⟩)
  · have hyy' : y' = y := funext fun i => hy' i (ENat.natCast_lt_top i)
    exact ⟨n, hyy' ▸ Subset.rfl⟩
  · refine ⟨k, fun p hp => ?_⟩
    obtain ⟨hkp, hpk⟩ := lt_height_and_eq_of_mem_nbhd hp
    have hs' : y k = y' k + 1 := hs
    exact Or.inr ⟨k, hk, hkp, fun i hi => (hpk i hi.le).trans (hy' i hi),
      by rw [hpk k le_rfl]; exact hs'⟩

/-- Rudin's space is `T₁`. -/
instance instT1Space : T1Space RudinTree := by
  refine ⟨fun p => isOpen_compl_iff.1 ?_⟩
  rw [isOpen_iff]
  intro y hy
  by_cases hb : p.branch = y
  · have hne : p.height ≠ ⊤ := fun h => hy (RudinTree.ext hb.symm h.symm)
    obtain ⟨m, hm⟩ := ENat.ne_top_iff_exists.1 hne
    refine ⟨m, fun q hq hqp => ?_⟩
    have hlt : (m : ℕ∞) < q.height := (lt_height_and_eq_of_mem_nbhd hq).1
    rw [mem_singleton_iff.1 hqp, ← hm] at hlt
    exact lt_irrefl _ hlt
  · obtain ⟨k, hk⟩ := Function.ne_iff.1 hb
    refine ⟨k, fun q hq hqp => ?_⟩
    have heq : q.branch k = y k := (lt_height_and_eq_of_mem_nbhd hq).2 k le_rfl
    rw [mem_singleton_iff.1 hqp] at heq
    exact hk heq

/-- If the branches `y` and `y'` agree below level `k` and `y k = y' k + 1`, then any two basic
neighbourhoods `nbhd n y` and `nbhd n' y'` which meet have `y' ∈ nbhd n y`. -/
lemma top_mem_nbhd_of_mem_of_mem {y y' : ℕ → Fin 3} {k n n' : ℕ} {q : RudinTree}
    (hagree : ∀ i < k, y i = y' i) (hk : y k = y' k + 1)
    (hq : q ∈ nbhd n y) (hq' : q ∈ nbhd n' y') : (⟨y', ⊤⟩ : RudinTree) ∈ nbhd n y := by
  by_cases hnk : n < k
  · exact Or.inr ⟨k, hnk, ENat.natCast_lt_top k, fun i hi => (hagree i hi).symm, hk⟩
  · exfalso
    have hkn : k ≤ n := not_lt.1 hnk
    obtain ⟨hnq, hqy⟩ := lt_height_and_eq_of_mem_nbhd hq
    have hkq : (k : ℕ∞) < q.height := lt_of_le_of_lt (Nat.cast_le.2 hkn) hnq
    have hqk : q.branch k = y k := hqy k hkn
    rcases hq' with ⟨-, hb⟩ | ⟨j, -, hjq, hb, hs⟩
    · have h1 : q.branch k = y' k := hb k hkq
      rw [hqk, hk] at h1
      exact fin_three_ne_add_one _ h1.symm
    · rcases lt_trichotomy j k with hjk | rfl | hjk
      · have h1 : q.branch j = y' j := (hqy j (hjk.le.trans hkn)).trans (hagree j hjk)
        rw [h1] at hs
        exact fin_three_ne_add_one _ hs
      · rw [hqk, hk] at hs
        exact fin_three_ne_add_two _ hs
      · have h1 : q.branch k = y' k := hb k hjk
        rw [hqk, hk] at h1
        exact fin_three_ne_add_one _ h1.symm

/-- If basic neighbourhoods of two branches meet, then one of the branches lies in the given
neighbourhood of the other. -/
lemma top_mem_nbhd_or_of_mem_of_mem {y y' : ℕ → Fin 3} {n n' : ℕ} {q : RudinTree}
    (hq : q ∈ nbhd n y) (hq' : q ∈ nbhd n' y') :
    (⟨y, ⊤⟩ : RudinTree) ∈ nbhd n' y' ∨ (⟨y', ⊤⟩ : RudinTree) ∈ nbhd n y := by
  by_cases h : y = y'
  · subst h
    exact Or.inl (top_mem_nbhd n' y)
  · have hex : ∃ k, y k ≠ y' k := Function.ne_iff.1 h
    classical
    have hmin : ∀ i < Nat.find hex, y i = y' i := fun i hi =>
      not_not.1 (Nat.find_min hex hi)
    rcases fin_three_eq_add_one_or _ _ (Nat.find_spec hex) with h1 | h1
    · exact Or.inr (top_mem_nbhd_of_mem_of_mem hmin h1 hq hq')
    · exact Or.inl (top_mem_nbhd_of_mem_of_mem (fun i hi => (hmin i hi).symm) h1 hq' hq)

/-- The monotone normality operator of Rudin's space. For a branch it is the union of the basic
neighbourhoods of the branch contained in `U`. For a point of finite height it is the
singleton. -/
def mnOp (p : RudinTree) (U : Set RudinTree) : Set RudinTree :=
  {q | (p.height = ⊤ ∧ ∃ n, nbhd n p.branch ⊆ U ∧ q ∈ nbhd n p.branch) ∨
    (p.height ≠ ⊤ ∧ q = p)}

/-- The operator `mnOp` stays inside the given set. -/
lemma mnOp_subset {p : RudinTree} {U : Set RudinTree} (hp : p ∈ U) : mnOp p U ⊆ U := by
  rintro q (⟨-, n, hn, hq⟩ | ⟨-, hqp⟩)
  · exact hn hq
  · exact hqp ▸ hp

/-- The values of `mnOp` are open. -/
lemma isOpen_mnOp (p : RudinTree) (U : Set RudinTree) : IsOpen (mnOp p U) := by
  rw [isOpen_iff]
  rintro y (⟨hp, n, hn, hy⟩ | ⟨hp, hy⟩)
  · obtain ⟨n', hn'⟩ := isOpen_iff.1 (isOpen_nbhd n p.branch) y hy
    exact ⟨n', fun q hq => Or.inl ⟨hp, n, hn, hn' hq⟩⟩
  · exact absurd (congrArg height hy).symm hp

/-- A point of an open set lies in the value of `mnOp` there. -/
lemma mem_mnOp {p : RudinTree} {U : Set RudinTree} (hU : IsOpen U) (hp : p ∈ U) :
    p ∈ mnOp p U := by
  obtain ⟨y, h⟩ := p
  by_cases hh : h = ⊤
  · subst hh
    obtain ⟨n, hn⟩ := isOpen_iff.1 hU y hp
    exact Or.inl ⟨rfl, n, hn, top_mem_nbhd n y⟩
  · exact Or.inr ⟨hh, rfl⟩

/-- Rudin's space is monotonically normal. -/
instance instMonotonicallyNormalSpace : MonotonicallyNormalSpace RudinTree := by
  refine { operator := ⟨mnOp, fun p U hU hp => ⟨isOpen_mnOp p U, mem_mnOp hU hp⟩, ?_⟩ }
  rintro p U hU hp p' V hV hp' ⟨q, hq, hq'⟩
  rcases hq with ⟨hpt, n, hn, hqn⟩ | ⟨-, hqp⟩
  · rcases hq' with ⟨hpt', n', hn', hqn'⟩ | ⟨-, hqp'⟩
    · obtain ⟨y, h⟩ := p
      obtain ⟨y', h'⟩ := p'
      have hh : h = ⊤ := hpt
      have hh' : h' = ⊤ := hpt'
      subst hh hh'
      rcases top_mem_nbhd_or_of_mem_of_mem hqn hqn' with hmem | hmem
      · exact Or.inl (hn' hmem)
      · exact Or.inr (hn hmem)
    · exact Or.inr (hqp' ▸ hn hqn)
  · exact Or.inl (hqp ▸ mnOp_subset hp' hq')

/-- The diagonal step. For every assignment `f` of levels to branches there are a node `w ↾ m`
and branches through each of its three children whose levels are below `m`. -/
lemma exists_node_of_levels (f : (ℕ → Fin 3) → ℕ) :
    ∃ (w : ℕ → Fin 3) (m : ℕ), ∀ i : Fin 3, ∃ y : ℕ → Fin 3,
      (∀ j < m, y j = w j) ∧ y m = i ∧ f y < m := by
  by_contra hcon
  push Not at hcon
  choose c hc using hcon
  let W : ℕ → ℕ → Fin 3 := fun m =>
    Nat.rec (fun _ => 0) (fun m w => Function.update w m (c w m)) m
  have hW : ∀ m, W (m + 1) = Function.update (W m) m (c (W m) m) := fun _ => rfl
  have hstab : ∀ m m', m ≤ m' → ∀ j < m, W m' j = W m j := by
    intro m m' hmm'
    induction m', hmm' using Nat.le_induction with
    | base => exact fun j _ => rfl
    | succ m' hm' ih =>
      intro j hj
      rw [hW, Function.update_of_ne (by omega), ih j hj]
  let y : ℕ → Fin 3 := fun j => W (j + 1) j
  have hy : ∀ m, ∀ j < m, y j = W m j := fun m j hj =>
    (hstab (j + 1) m hj j (Nat.lt_succ_self j)).symm
  have hym : ∀ m, y m = c (W m) m := fun m => by
    change W (m + 1) m = c (W m) m
    rw [hW, Function.update_self]
  have hle : f y + 1 ≤ f y := hc (W (f y + 1)) (f y + 1) y (hy _) (hym _)
  omega

/-- If `y` and `y'` pass through the same node of height `m` and `y' m = y m + 1`, then `y'` is
not in the largest basic neighbourhood of `y`. -/
lemma top_notMem_nbhd_zero {w y y' : ℕ → Fin 3} {m : ℕ} (hy : ∀ j < m, y j = w j)
    (hy' : ∀ j < m, y' j = w j) (hm : y' m = y m + 1) :
    (⟨y', ⊤⟩ : RudinTree) ∉ nbhd 0 y := by
  rintro (⟨-, hb⟩ | ⟨k, -, -, hb, hs⟩)
  · have h1 : y' m = y m := hb m (ENat.natCast_lt_top m)
    rw [hm] at h1
    exact fin_three_ne_add_one _ h1.symm
  · have hs' : y k = y' k + 1 := hs
    rcases lt_trichotomy k m with hkm | rfl | hkm
    · rw [hy k hkm, hy' k hkm] at hs'
      exact fin_three_ne_add_one _ hs'
    · rw [hm] at hs'
      exact fin_three_ne_add_two _ hs'
    · have h1 : y' m = y m := hb m hkm
      rw [hm] at h1
      exact fin_three_ne_add_one _ h1.symm

/-- Rudin's space is not acyclically monotonically normal: every monotone neighbourhood operator
on it has a cycle of three branches. -/
theorem not_acyclicallyMonotonicallyNormal :
    ¬ AcyclicallyMonotonicallyNormal RudinTree := by
  rintro ⟨-, G, hG, hmono, -, hcyc⟩
  have hf : ∀ y : ℕ → Fin 3, ∃ n, nbhd n y ⊆ G ⟨y, ⊤⟩ (nbhd 0 y) := fun y =>
    isOpen_iff.1 (hG ⟨y, ⊤⟩ (nbhd 0 y) (isOpen_nbhd 0 y) (top_mem_nbhd 0 y)).1 y
      (hG ⟨y, ⊤⟩ (nbhd 0 y) (isOpen_nbhd 0 y) (top_mem_nbhd 0 y)).2.1
  choose f hf using hf
  obtain ⟨w, m, hw⟩ := exists_node_of_levels f
  choose ys hys hysm hfys using hw
  let x : Fin (1 + 2) → RudinTree := fun i => ⟨ys i, ⊤⟩
  have hinj : Injective x := by
    intro i j hij
    have hij' : ys i = ys j := congrArg branch hij
    rw [← hysm i, ← hysm j, hij']
  have hempty := hcyc 1 x hinj
  have hmem : (⟨w, m⟩ : RudinTree) ∈ ⋂ i : Fin (1 + 2),
      G (x i) {x ⟨(i.val + 1) % (1 + 2), Nat.mod_lt _ (Nat.succ_pos _)⟩}ᶜ := by
    refine mem_iInter.2 fun i => ?_
    have hi : (⟨(i.val + 1) % (1 + 2), Nat.mod_lt _ (Nat.succ_pos _)⟩ : Fin (1 + 2)) = i + 1 :=
      rfl
    rw [hi]
    refine hmono (x i) (nbhd 0 (ys i)) _ (isOpen_nbhd 0 _) isOpen_compl_singleton
      (top_mem_nbhd 0 _) ?_ (hf (ys i) ?_)
    · intro q hq hqx
      have hqx' : q = ⟨ys (i + 1), ⊤⟩ := hqx
      subst hqx'
      exact top_notMem_nbhd_zero (hys i) (hys (i + 1)) (by rw [hysm, hysm]) hq
    · exact Or.inl ⟨Nat.cast_lt.2 (hfys i), fun j hj => (hys i j (Nat.cast_lt.1 hj)).symm⟩
  rw [hempty] at hmem
  exact hmem


/-- Every element of `Fin 3` is its own third successor. -/
lemma fin_three_eq_add_three (a : Fin 3) : a = a + 1 + 1 + 1 := by decide +revert

/-- The category step. For every assignment `f` of levels to branches and every node `w ↾ m`
there are a bound `j` and a node `w' ↾ m'` extending `w ↾ m` such that every node `w'' ↾ m''`
with `w''` through `w' ↾ m'` has a branch `y` through it with `f y ≤ j`. -/
lemma exists_dense_node (f : (ℕ → Fin 3) → ℕ) (w : ℕ → Fin 3) (m : ℕ) :
    ∃ (j : ℕ) (w' : ℕ → Fin 3) (m' : ℕ), m ≤ m' ∧ (∀ i < m, w' i = w i) ∧
      ∀ (w'' : ℕ → Fin 3) (m'' : ℕ), (∀ i < m', w'' i = w' i) →
        ∃ y : ℕ → Fin 3, (∀ i < m'', y i = w'' i) ∧ f y ≤ j := by
  by_contra hcon
  push Not at hcon
  choose! c d hc using hcon
  let S : ℕ → (ℕ → Fin 3) × ℕ := fun k =>
    Nat.rec (w, m) (fun j s => (c j s.1 s.2, max (d j s.1 s.2) (s.2 + 1))) k
  have hS : ∀ j, S (j + 1) =
      (c j (S j).1 (S j).2, max (d j (S j).1 (S j).2) ((S j).2 + 1)) := fun _ => rfl
  have hinv : ∀ j, m ≤ (S j).2 ∧ ∀ i < m, (S j).1 i = w i := by
    intro j
    induction j with
    | zero => exact ⟨le_rfl, fun _ _ => rfl⟩
    | succ j ih =>
      rw [hS]
      exact ⟨le_max_of_le_right (Nat.le_succ_of_le ih.1), fun i hi =>
        ((hc j _ _ ih.1 ih.2).1 i (lt_of_lt_of_le hi ih.1)).trans (ih.2 i hi)⟩
  have hmono : StrictMono fun j => (S j).2 := strictMono_nat_of_lt_succ fun j => by
    rw [hS]
    exact lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right _ _)
  have hstab : ∀ k k', k ≤ k' → ∀ i < (S k).2, (S k').1 i = (S k).1 i := by
    intro k k' hkk'
    induction k', hkk' using Nat.le_induction with
    | base => exact fun _ _ => rfl
    | succ k' hk' ih =>
      intro i hi
      rw [hS]
      exact ((hc k' _ _ (hinv k').1 (hinv k').2).1 i
        (lt_of_lt_of_le hi (hmono.monotone hk'))).trans (ih i hi)
  let y : ℕ → Fin 3 := fun i => (S (i + 1)).1 i
  have hy : ∀ k, ∀ i < (S k).2, y i = (S k).1 i := by
    intro k i hi
    rcases le_total (i + 1) k with h | h
    · exact (hstab (i + 1) k h i (hmono.le_apply (x := i + 1))).symm
    · exact hstab k (i + 1) h i hi
  have hlt : f y < f y := (hc (f y) _ _ (hinv (f y)).1 (hinv (f y)).2).2 y fun i hi =>
    hy (f y + 1) i (lt_of_lt_of_le hi (le_max_left _ _))
  exact lt_irrefl _ hlt

/-- The branches of Rudin's space form a closed set. -/
lemma isClosed_setOf_height_eq_top : IsClosed {p : RudinTree | p.height = ⊤} := by
  refine isOpen_compl_iff.1 (isOpen_iff.2 fun y hy => ?_)
  exact absurd rfl hy

/-- Rudin's space is not a `K₀`-space: the closed set of branches has no extension operator
for open sets which preserves the empty set and finite intersections. -/
theorem not_kZeroSpace : ¬ KZeroSpace RudinTree := by
  intro hK
  obtain ⟨κ, hκ, hκe, hκi⟩ := hK _ isClosed_setOf_height_eq_top
  -- the traces of the basic neighbourhoods on the set of branches
  let U : (ℕ → Fin 3) → ℕ → Set ↥{p : RudinTree | p.height = ⊤} := fun y n =>
    Subtype.val ⁻¹' nbhd n y
  have hU : ∀ y n, IsOpen (U y n) := fun y n =>
    (isOpen_nbhd n y).preimage continuous_subtypeVal
  have hstar : ∀ y n, ∃ j, nbhd j y ⊆ κ (U y n) := by
    intro y n
    refine isOpen_iff.1 (hκ _ (hU y n)).1 y ?_
    have hmem : (⟨⟨y, ⊤⟩, rfl⟩ : ↥{p : RudinTree | p.height = ⊤}) ∈
        Subtype.val ⁻¹' κ (U y n) := by
      rw [(hκ _ (hU y n)).2]
      exact top_mem_nbhd n y
    exact hmem
  choose G hG using hstar
  -- the first node: each of its extensions has a branch `z` with `G z 0 < n`
  obtain ⟨j₀, w₀, m₀, -, -, hP₀⟩ := exists_dense_node (fun z => G z 0) (fun _ => 0) 0
  obtain ⟨n, hn⟩ : ∃ n, n = max m₀ (j₀ + 1) := ⟨_, rfl⟩
  have hm₀n : m₀ ≤ n := hn ▸ le_max_left _ _
  have hj₀n : j₀ < n := hn ▸ lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right _ _)
  -- the second node: each of its extensions has a branch `y` with `G y n < m`
  obtain ⟨j₁, w₁, m₁, -, hw₁, hP₁⟩ := exists_dense_node (fun y => G y n) w₀ n
  obtain ⟨m, hm⟩ : ∃ m, m = max m₁ (j₁ + 1) := ⟨_, rfl⟩
  have hm₁m : m₁ ≤ m := hm ▸ le_max_left _ _
  have hj₁m : j₁ < m := hm ▸ lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right _ _)
  -- branches through the three children of `w₁ ↾ m`
  have hys : ∀ i : Fin 3, ∃ y : ℕ → Fin 3, (∀ j < m, y j = w₁ j) ∧ y m = i ∧ G y n < m := by
    intro i
    obtain ⟨y, hy, hfy⟩ := hP₁ (update w₁ m i) (m + 1) fun j hj =>
      update_of_ne (by omega) _ _
    refine ⟨y, fun j hj => ?_, ?_, lt_of_le_of_lt hfy hj₁m⟩
    · rw [hy j (by omega), update_of_ne (by omega)]
    · rw [hy m (by omega), update_self]
  choose ys hysw hysm hysG using hys
  -- branches through the siblings `(w₁ ↾ k) ⌢ (w₁ k + 1)` for `k > n`
  have hz : ∀ k, ∃ z : ℕ → Fin 3, n < k →
      (∀ j < k, z j = w₁ j) ∧ z k = w₁ k + 1 ∧ G z 0 < k := by
    intro k
    by_cases hk : n < k
    · obtain ⟨z, hzk, hfz⟩ := hP₀ (update w₁ k (w₁ k + 1)) (k + 1) fun j hj => by
        rw [update_of_ne (by omega)]
        exact hw₁ j (by omega)
      refine ⟨z, fun _ => ⟨fun j hj => ?_, ?_, by omega⟩⟩
      · rw [hzk j (by omega), update_of_ne (by omega)]
      · rw [hzk k (by omega), update_self]
    · exact ⟨w₁, fun h => absurd h hk⟩
  choose z hz using hz
  -- the isolated point `⟨w₁, m⟩` lies in the value of `κ` at each of these traces
  have hpy : ∀ i, (⟨w₁, (m : ℕ∞)⟩ : RudinTree) ∈ κ (U (ys i) n) := fun i =>
    hG (ys i) n (Or.inl ⟨Nat.cast_lt.2 (hysG i), fun j hj =>
      (hysw i j (Nat.cast_lt.1 hj)).symm⟩)
  have hpz : ∀ k, n < k → k < m → (⟨w₁, (m : ℕ∞)⟩ : RudinTree) ∈ κ (U (z k) 0) :=
    fun k hnk hkm => hG (z k) 0 (Or.inr ⟨k, (hz k hnk).2.2, Nat.cast_lt.2 hkm,
      fun j hj => ((hz k hnk).1 j hj).symm, (hz k hnk).2.1⟩)
  -- hence in the value of `κ` at a finite intersection of them
  have hfin : ∀ l, ∃ V : Set ↥{p : RudinTree | p.height = ⊤}, IsOpen V ∧
      (⟨w₁, (m : ℕ∞)⟩ : RudinTree) ∈ κ V ∧ (∀ q ∈ V, ∀ i, q.val ∈ nbhd n (ys i)) ∧
      ∀ q ∈ V, ∀ k, n < k → k < l → k < m → q.val ∈ nbhd 0 (z k) := by
    intro l
    induction l with
    | zero =>
      refine ⟨U (ys 0) n ∩ U (ys 1) n ∩ U (ys 2) n,
        ((hU _ _).inter (hU _ _)).inter (hU _ _), ?_, ?_, fun _ _ k _ hk => absurd hk (by omega)⟩
      · rw [hκi _ _ ((hU _ _).inter (hU _ _)) (hU _ _), hκi _ _ (hU _ _) (hU _ _)]
        exact ⟨⟨hpy 0, hpy 1⟩, hpy 2⟩
      · intro q hq i
        fin_cases i
        · exact hq.1.1
        · exact hq.1.2
        · exact hq.2
    | succ l ih =>
      obtain ⟨V, hVo, hpV, hVy, hVz⟩ := ih
      by_cases hl : n < l ∧ l < m
      · refine ⟨V ∩ U (z l) 0, hVo.inter (hU _ _), ?_, fun q hq => hVy q hq.1, ?_⟩
        · rw [hκi _ _ hVo (hU _ _)]
          exact ⟨hpV, hpz l hl.1 hl.2⟩
        · intro q hq k hnk hkl hkm
          rcases Nat.lt_succ_iff_lt_or_eq.1 hkl with h | rfl
          · exact hVz q hq.1 k hnk h hkm
          · exact hq.2
      · refine ⟨V, hVo, hpV, hVy, fun q hq k hnk hkl hkm => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.1 hkl with h | rfl
        · exact hVz q hq k hnk h hkm
        · exact absurd ⟨hnk, hkm⟩ hl
  obtain ⟨V, hVo, hpV, hVy, hVz⟩ := hfin m
  -- but that intersection is empty
  have hVe : V = ∅ := by
    refine eq_empty_iff_forall_notMem.2 fun q hq => ?_
    obtain ⟨⟨x, h⟩, hqF⟩ := q
    have hh : h = ⊤ := hqF
    subst hh
    have hxy : ∀ i, (⟨x, ⊤⟩ : RudinTree) ∈ nbhd n (ys i) := hVy _ hq
    have hxz : ∀ k, n < k → k < m → (⟨x, ⊤⟩ : RudinTree) ∈ nbhd 0 (z k) := fun k hnk hkm =>
      hVz _ hq k hnk hkm hkm
    by_cases hxw : ∀ j < m, x j = w₁ j
    · refine top_notMem_nbhd_zero (hysw (x m + 1 + 1)) hxw ?_
        (nbhd_anti (Nat.zero_le n) _ (hxy (x m + 1 + 1)))
      rw [hysm]
      exact fin_three_eq_add_three _
    · push Not at hxw
      have hex : ∃ k, k < m ∧ x k ≠ w₁ k := hxw
      classical
      have hkm : Nat.find hex < m := (Nat.find_spec hex).1
      have hne : x (Nat.find hex) ≠ w₁ (Nat.find hex) := (Nat.find_spec hex).2
      have hmin : ∀ j < Nat.find hex, x j = w₁ j := fun j hj =>
        not_not.1 fun hjne => Nat.find_min hex hj ⟨hj.trans hkm, hjne⟩
      have hnk : n < Nat.find hex := by
        by_contra hle
        have h1 : x (Nat.find hex) = ys 0 (Nat.find hex) :=
          (lt_height_and_eq_of_mem_nbhd (hxy 0)).2 _ (not_lt.1 hle)
        exact hne (h1.trans (hysw 0 _ hkm))
      rcases fin_three_eq_add_one_or _ _ hne with h1 | h1
      · refine top_notMem_nbhd_zero (fun j hj => hysw 0 j (hj.trans hkm)) hmin ?_
          (nbhd_anti (Nat.zero_le n) _ (hxy 0))
        rw [hysw 0 _ hkm]
        exact h1
      · refine top_notMem_nbhd_zero (hz _ hnk).1 hmin ?_ (hxz _ hnk hkm)
        rw [(hz _ hnk).2.1, h1]
        exact fin_three_eq_add_three _
  rw [hVe, hκe] at hpV
  exact hpV

end RudinTree

end TopologyByExample
