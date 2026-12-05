/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib
import Halbeisen.Glossary.Basic
import Halbeisen.Glossary.Ch04
import Halbeisen.Glossary.Ch09
import Halbeisen.Glossary.Ch10
import Halbeisen.Glossary.Ch11
import Halbeisen.Glossary.Ch12.Part1

/-!
# Halbeisen glossary, Chapter 12, part 2: segmented partitions, trees, matrices and shattering

This file gives the second part of the glossary of Chapter 12. It defines the segmented partitions of
`ω` and the partitions `P_x` and `Q_s` built from sets and finite sets of positive numbers, the
families `⟨ω⟩^ω` and `⟨ω⟩^(n)`, the star-neighbourhoods `⟨P⟩^(n)*`, `(S, X)^(n)*`, `(X)^(n)*`,
`(S, T)^m` and `(U, Z)^(<ω)*`, the `𝒞`-density of a set of finite partitions, the trees of finite
sequences with their levels, leaves, perfect and finitely branching trees, the supporting and
dominating relations, the `(h, k)`-dense sets and matrices of Halpern and Läuchli, partition
regular matrices, Ramseyan ultrafilters, almost orthogonal and compatible partitions, maximal almost
orthogonal families, shattering, and the dual shattering number. The first part of the glossary
defines the partitions themselves, the dual Ellentuck space and the partition game.

Conventions fixed by the chapter's opening paragraphs and section openings:

* `ω̇` is `omegaDot`, the set of positive natural numbers. A number used as a set is `Finset.range n`
  or `Set.Iio n`, as in part 1.
* A finite sequence is a `List`. For sequences, `s ⊆ t` is the initial-segment relation
  `List.IsPrefix s t` (`s <+: t`), `dom(s)` is `s.length`, and the restriction `s|k` is `s.take k`.
  `seq(2)` is `seqTwo`, the lists over `Fin 2`; `^{<ω}ω` is the lists over `ℕ`.
* A tree is a set of lists closed under restriction (`IsTree`). A product of sets of lists is a set of
  tuples indexed by `Fin d` (`productOfTrees`).
* Partitions of `ω` are sets of sets of naturals, as in part 1: `⟨ω⟩^ω` is `segmentedPartitions`
  (segmented partitions of `ω`), `⟨ω⟩^(n)` is `segmentedFiniteBlocks n`, and `P_x`, `Q_s` are
  `segmentPartition x` and `segmentFinitePartition s`. Every `⟨ω⟩^(n)` member has the form `Q_s`.
* The arrow `⊑` and `≼` are part 1's `IsCoarserThan` and `PrecEqPartition`; `S^*` is `partitionStar`.
* The book's "`A` supports (dominates) `B`" is split into `SupportsSeqs A B` and `DominatesSeqs A B`.
  "`B` is dominated by `D`" is `DominatesSeqs D B`.
* Almost orthogonality and compatibility of two partitions of `ω` are defined through the meet
  `IsPartitionMeet` of part 1. The book's dichotomy presupposes that the meet exists; the predicates
  below assert its existence, see the dropped-conditions file.
* Partition regularity is stated for solution vectors with positive entries. Without this the zero
  vector would be a monochromatic solution for every matrix, so this is a degenerate-case convention.
* `(N)^n`, the `n`-block partitions of a number `N` used by the Graham–Rothschild result, is
  `finNBlocks N n`, and the `n`-block coarsenings of a partition `H` form `nBlockCoarsenings H n`.
* The notions that drop a book condition are listed in the dropped file (`ch12.part2.dropped.json`)
  and in the entries.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

universe u

/-! ### Segmented partitions -/

/-- Halbeisen 12.D.segmented_partition. A family of sets of naturals is segmented when, for any two
distinct blocks, one of them has a largest element that lies strictly below a least element of the
other block. new; dropped: the book applies the word to partitions of subsets of `ω` only, and the predicate does
not require `P` to be a partition (`segmentedPartitions` adds it). -/
def IsSegmentedPartition (P : Set (Set ℕ)) : Prop :=
  ∀ p ∈ P, ∀ q ∈ P, p ≠ q →
    (∃ a, IsGreatest p a ∧ ∃ b, IsLeast q b ∧ a < b) ∨ (∃ a, IsGreatest q a ∧ ∃ b, IsLeast p b ∧ a < b)

/-- Halbeisen 12.D.segmented_partition. The set `⟨ω⟩^ω` of segmented partitions of `ω`. new. -/
def segmentedPartitions : Set (Set (Set ℕ)) :=
  {P | IsPartitionOf Set.univ P ∧ IsSegmentedPartition P}

/-- Halbeisen 12.D.omega_dot. The set `ω̇` of positive natural numbers, that is `ω` without `0`. new. -/
def omegaDot : Set ℕ :=
  {n : ℕ | n ≠ 0}

/-- Halbeisen 12.D.p_x (helper). The sequence `k_0 = 0` and `k_{i+1}`, the `i`-th element of `x` in
increasing order counting from zero, for a set `x` of naturals. new. -/
noncomputable def segmentK (x : Set ℕ) (i : ℕ) : ℕ :=
  if i = 0 then 0 else Nat.nth (fun n => n ∈ x) (i - 1)

/-- Halbeisen 12.D.p_x (helper). The family of intervals `[k_i, k_{i+1})` for the indices `i` in a set
`N` of naturals, where `k` is `segmentK x`. new. -/
noncomputable def segmentBlocks (x N : Set ℕ) : Set (Set ℕ) :=
  (fun i => Set.Ico (segmentK x i) (segmentK x (i + 1))) '' N

/-- Halbeisen 12.D.p_x. For a set `x` of positive numbers, the family `P_x = {[k_i, k_{i+1}) : i ∈ ω}`
with `k_0 = 0`. new; dropped: the standing assumption `x ∈ [ω̇]^ω` (for other sets the value is a
family that need not be a partition). -/
noncomputable def segmentPartition (x : Set ℕ) : Set (Set ℕ) :=
  segmentBlocks x Set.univ

/-- Halbeisen 12.D.q_s. For a finite set `s` of naturals, the family `Q_s = {[k_i, k_{i+1}) : i ∈ n}`
where `n = |s|` and `k_0 = 0`, so that `k_1 < … < k_n` enumerate `s`. new; dropped: the standing
assumptions `s ⊆ ω̇` (and that `s` is nonempty when its domain is used). -/
noncomputable def segmentFinitePartition (s : Finset ℕ) : Set (Set ℕ) :=
  segmentBlocks (s : Set ℕ) (Set.Iio s.card)

/-- Halbeisen 12.D.angle_notation. The family `⟨ω⟩^(n) = {Q_s : s ∈ [ω̇]^n}`. new. -/
def segmentedFiniteBlocks (n : ℕ) : Set (Set (Set ℕ)) :=
  {Q | ∃ s : Finset ℕ, (s : Set ℕ) ⊆ omegaDot ∧ s.card = n ∧ Q = segmentFinitePartition s}

/-- Halbeisen 12.D.angle_notation. For `P ∈ ⟨ω⟩^ω`, the family `⟨P⟩^(n)* = {Q ∈ ⟨ω⟩^(n) : Q^* ⊑ P}`. new; dropped:
the standing assumption `P ∈ ⟨ω⟩^ω`. -/
def segmentedStar (P : Set (Set ℕ)) (n : ℕ) : Set (Set (Set ℕ)) :=
  {Q | Q ∈ segmentedFiniteBlocks n ∧ IsCoarserThan (partitionStar Q) P}

/-! ### Star-neighbourhoods -/

/-- Halbeisen 12.D.s_x_n_star. Given a dual Ellentuck neighbourhood `(S, X)^ω` and a number `n`, put
`(S, X)^(n)* = {U ∈ (ω)^(n) : S ≼ U ∧ U^* ⊑ X}`. new; dropped: the requirement that `(S, X)` is a
standing pair, and the bound `|S| ≤ n` that the book imposes where it uses the family.
-/

def dualEllentuckStarNbhd (S X : Set (Set ℕ)) (n : ℕ) : Set (Set (Set ℕ)) :=
  {U | U ∈ omegaFiniteNBlocks n ∧ PrecEqPartition S U ∧ IsCoarserThan (partitionStar U) X}

/-- Halbeisen 12.D.x_n_star. For `n` and a partition `X ∈ (ω)^ω`, the set
`(X)^(n)* = {S ∈ (ω)^(n) : S^* ⊑ X}`. new; dropped: the assumption `X ∈ (ω)^ω`. -/
def xNStar (X : Set (Set ℕ)) (n : ℕ) : Set (Set (Set ℕ)) :=
  {S | S ∈ omegaFiniteNBlocks n ∧ IsCoarserThan (partitionStar S) X}

/-- Halbeisen 12.D.c_dense. A family `D` of partitions with `m` blocks is dense for a family `𝒞` inside
the neighbourhood `(S, X)^(m)*` when every `Y` of `(S, X)^ω` lying in `𝒞` has some member of `(S, Y)^(m)*`
belonging to `D`. new; dropped: the positivity of `m`, the inclusion `D ⊆ (ω)^(m)` and the
standing pair `(S, X)`.
-/

def IsCDense (C : Set (Set (Set ℕ))) (S X : Set (Set ℕ)) (m : ℕ) (D : Set (Set (Set ℕ))) : Prop :=
  ∀ Y ∈ dualEllentuckNbhd S X ∩ C, (dualEllentuckStarNbhd S Y m ∩ D).Nonempty

/-- Halbeisen 12.D.s_t_m. For `S, T ∈ ((ω))` and a number `m`, the set `(S, T)^m` of finite partitions
`U ∈ ((ω))` with `Dom(U) = Dom(T)`, `S ≼ U ⊑ T` and `|U| = m`. new; dropped: the standing assumptions
`S ≼ T`, `|S| ≤ m` and `S, T ∈ ((ω))`. -/
def finiteBlockSet (S T : Set (Set ℕ)) (m : ℕ) : Set (Set (Set ℕ)) :=
  {U | U ∈ omegaFinPartitions ∧ partitionDom U = partitionDom T ∧ PrecEqPartition S U ∧
    IsCoarserThan U T ∧ U.encard = (m : ℕ∞)}

/-- Halbeisen 12.D.u_z_lt_omega_star. For a dual Ellentuck neighbourhood `(U, Z)^ω`, the set
`(U, Z)^(<ω)* = ⋃_{k ∈ ω} (U, Z)^(k)*`. new; dropped: the standing pair `(U, Z)`. -/
def dualEllentuckStarNbhdLt (U Z : Set (Set ℕ)) : Set (Set (Set ℕ)) :=
  ⋃ k : ℕ, dualEllentuckStarNbhd U Z k

/-! ### Trees -/

/-- Halbeisen 12.D.tree. A set `T` of finite sequences is a tree when, for each `s ∈ T` and each
`k` in the domain of `s`, the restriction `s|k` lies in `T`. The book states this for `T ⊆ seq(2)`;
the same notion is used for `^{<ω}ω` and for any type of entries. variant: Mathlib's
`Descriptive.tree` is the same property, with the bridge `isTree_iff_append`. -/
def IsTree {α : Type u} (T : Set (List α)) : Prop :=
  ∀ s ∈ T, ∀ k < s.length, s.take k ∈ T

/-- Halbeisen 12.D.tree. The set `seq(2)` of all finite sequences of zeros and ones. new. -/
def seqTwo : Set (List (Fin 2)) :=
  Set.univ

/-- Halbeisen 12.D.tree (basic API). The set `seq(2)` is a tree. new. -/
theorem isTree_seqTwo : IsTree seqTwo := by
  intro s _ k _
  simp [seqTwo]

/-- Halbeisen 12.D.tree (bridge to Mathlib). A set of finite sequences is a tree exactly when every
sequence `x ++ [a]` in it has its initial part `x` in it; this is the defining property of Mathlib's
`Descriptive.tree`. variant. -/
theorem isTree_iff_append {α : Type u} (T : Set (List α)) :
    IsTree T ↔ ∀ x a, x ++ [a] ∈ T → x ∈ T := by
  constructor
  · intro hT x a h
    have h' := hT (x ++ [a]) h x.length (by simp)
    simpa using h'
  · intro h
    have key : ∀ s : List α, s ∈ T → ∀ k, s.take k ∈ T := by
      intro s
      induction s using List.reverseRecOn with
      | nil =>
        intro hs k
        simpa using hs
      | append_singleton x a ih =>
        intro hs k
        have hx : x ∈ T := h x a hs
        by_cases hk : k ≤ x.length
        · rw [List.take_append_of_le_length hk]
          exact ih hx k
        · rw [List.take_of_length_le (by simp; omega)]
          exact hs
    intro s hs k _
    exact key s hs k

/-- Halbeisen 12.D.tree (bridge to Mathlib). A set of finite sequences is a tree exactly when it is a member of
Mathlib's complete sublattice `Descriptive.tree α` of trees. variant. -/
theorem isTree_iff_mem_tree {α : Type u} (T : Set (List α)) :
    IsTree T ↔ T ∈ Descriptive.tree α := by
  rw [isTree_iff_append]
  exact ⟨fun h x a hx => h x a hx, fun h x a hx => h hx⟩

/-- Halbeisen 12.D.tree_level. For a tree `T` and a number `l`, the level `T(l) = {s ∈ T : dom(s) = l}`.
new; dropped: the standing assumption that `T` is a tree. -/
def treeLevel {α : Type u} (T : Set (List α)) (l : ℕ) : Set (List α) :=
  {s | s ∈ T ∧ s.length = l}

/-- Halbeisen 12.D.product_tree_level (the product). For sets `T_0, …, T_{d-1}` of finite sequences, the
set of `d`-tuples whose `i`-th entry lies in `T_i`, that is the product `T_0 × … × T_{d-1}`. new.
-/

def productOfTrees {α : Type u} {d : ℕ} (T : Fin d → Set (List α)) : Set (Fin d → List α) :=
  Set.pi Set.univ T

/-- Halbeisen 12.D.product_tree_level. For a finite product `𝒯` of sets of sequences and a number `l`,
let `𝒯(l)` consist of the tuples of `𝒯` all of whose entries have length `l`; in symbols
`𝒯 ∩ (T_0(l) × … × T_{d-1}(l))`. new; dropped: the standing assumption that each `T_i` is a tree.
-/

def productTreeLevel {α : Type u} {d : ℕ} (T : Fin d → Set (List α)) (l : ℕ) :
    Set (Fin d → List α) :=
  productOfTrees T ∩ Set.pi Set.univ (fun i => treeLevel (T i) l)

/-- Halbeisen 12.D.perfect_tree. A tree `T ⊆ seq(2)` is perfect when, for each `s ∈ T`, there is a length
`n > dom(s)` and two distinct sequences `t_0, t_1 ∈ T` of length `n` whose restrictions to `dom(s)`
both equal `s`. The empty tree satisfies this vacuously; the book's perfect trees are non-empty where it
matters. new; dropped: the standing assumption that `T` is a tree. -/
def IsPerfectTree (T : Set (List (Fin 2))) : Prop :=
  ∀ s ∈ T, ∃ n : ℕ, s.length < n ∧ ∃ t₀ ∈ T, ∃ t₁ ∈ T, t₀.length = n ∧ t₁.length = n ∧ t₀ ≠ t₁ ∧
    t₀.take s.length = s ∧ t₁.take s.length = s

/-- Halbeisen 12.D.finitely_branching_tree. A set `T ⊆ ^{<ω}ω` is a finitely branching tree when it is a
tree and, for each `s ∈ T`, only finitely many members of `T` extend `s` by one further entry. new. -/
def IsFinitelyBranchingTree (T : Set (List ℕ)) : Prop :=
  IsTree T ∧ ∀ s ∈ T, {t | t ∈ T ∧ List.IsPrefix s t ∧ t.length = s.length + 1}.Finite

/-- Halbeisen 12.D.leaf. An element `s` of a tree `T` is a leaf when no member of `T` properly extends
`s`. new; dropped: the standing assumption that `T` is a tree. -/
def IsLeaf {α : Type u} (T : Set (List α)) (s : List α) : Prop :=
  s ∈ T ∧ ∀ t ∈ T, ¬ (List.IsPrefix s t ∧ s ≠ t)

/-- Halbeisen 12.D.supports. For sets `A` and `B` of finite sequences, `A` supports `B` when every `t ∈ B`
has an initial segment in `A`. new. -/
def SupportsSeqs {α : Type u} (A B : Set (List α)) : Prop :=
  ∀ t ∈ B, ∃ s ∈ A, List.IsPrefix s t

/-- Halbeisen 12.D.supports. For sets `A` and `B` of finite sequences, `A` dominates `B` when every
`t ∈ B` is an initial segment of some member of `A`. new. -/
def DominatesSeqs {α : Type u} (A B : Set (List α)) : Prop :=
  ∀ t ∈ B, ∃ s ∈ A, List.IsPrefix t s

/-- Halbeisen 12.D.hk_dense. A set `D` of finite sequences is `(h, k)`-dense in `T` when there is
`s ∈ T` of length `h` such that the members of `T` of length `h + k` that extend `s` are dominated by
`D`. new; dropped: the standing assumption that `D` is a subset of the tree `T`. -/
def IsHKDense {α : Type u} (T : Set (List α)) (h k : ℕ) (D : Set (List α)) : Prop :=
  ∃ s ∈ T, s.length = h ∧ DominatesSeqs D {t | t ∈ T ∧ List.IsPrefix s t ∧ t.length = h + k}

/-- Halbeisen 12.D.hk_matrix. For a product of trees `T_i` and sets `A_i`, the product `⨉ A_i` is an
`(h, k)`-matrix when each `A_i` is contained in `T_i` and is `(h, k)`-dense in `T_i`. new; dropped: the
standing assumption that each `T_i` is a tree. -/
def IsHKMatrix {α : Type u} {d : ℕ} (T A : Fin d → Set (List α)) (h k : ℕ) : Prop :=
  (∀ i, A i ⊆ T i) ∧ ∀ i, IsHKDense (T i) h k (A i)

/-! ### Partition regular matrices and Ramseyan ultrafilters -/

/-- Halbeisen 12.D.partition_regular_matrix. A matrix `A` with rational entries, in which each row has
finitely many non-zero entries, is partition regular when every finite colouring of the natural
numbers admits a monochromatic vector `x` with `A x = 0`. Here the entries of `x` are positive
natural numbers, and the matrix may be finite or infinite (`ι` indexes the rows, `κ` the columns).
new; dropped: none; the positivity of the entries is a degenerate-case convention. -/
def IsPartitionRegularMatrix {ι κ : Type*} (A : ι → κ → ℚ) : Prop :=
  (∀ i, {j | A i j ≠ 0}.Finite) ∧
    ∀ (r : ℕ) (π : ℕ → Fin r), ∃ x : κ → ℕ, (∀ j, 0 < x j) ∧ (∀ j j', π (x j) = π (x j')) ∧
      ∀ i, ∑ᶠ j, A i j * (x j : ℚ) = 0

/-- Halbeisen 12.D.ramseyan_ultrafilter. A partition-ultrafilter `𝒰^*` inside `(ω)^ω` is Ramseyan when, for
each number `n` and each colouring of the family `(ω)^(n)` with finitely many colours, some member `X` of
`𝒰^*` makes the family `(X)^(n)*` receive a single colour. new.
-/

def IsRamseyanUltrafilter (U : Set (Set (Set ℕ))) : Prop :=
  IsPartitionUltrafilter U ∧
    ∀ (n r : ℕ) (π : Set (Set ℕ) → Fin r), ∃ X ∈ U, ∃ c : Fin r, ∀ S ∈ xNStar X n, π S = c

/-! ### Almost orthogonal and compatible partitions, shattering -/

/-- Halbeisen 12.D.almost_orthogonal. Two partitions `X, Y ∈ (ω)^ω` are almost orthogonal, written
`X ⊥* Y`, when their meet exists and is not an infinite partition of `ω`. The book presupposes that the
meet `X ⊓ Y` exists (it does for partitions of `ω`, which is not proved here); the predicate asserts it. new;
dropped: the standing assumption `X, Y ∈ (ω)^ω`. -/
def IsAlmostOrthogonal (X Y : Set (Set ℕ)) : Prop :=
  ∃ Z, IsPartitionMeet X Y Z ∧ Z ∉ omegaInfPartitions

/-- Halbeisen 12.D.almost_orthogonal. Two partitions `X, Y ∈ (ω)^ω` are compatible when their meet exists
and is an infinite partition of `ω`. As for `IsAlmostOrthogonal`, the existence of the meet is asserted, so
that the book's "not almost orthogonal" is `IsCompatible` only once the meet is known to exist. new; dropped:
the standing assumption `X, Y ∈ (ω)^ω`. -/
def IsCompatible (X Y : Set (Set ℕ)) : Prop :=
  ∃ Z, IsPartitionMeet X Y Z ∧ Z ∈ omegaInfPartitions

/-- Halbeisen 12.D.maximal_almost_orthogonal. A family of partitions in `(ω)^ω` is pairwise almost
orthogonal when any two distinct members are almost orthogonal. new. -/
def IsPairwiseAlmostOrthogonal (A : Set (Set (Set ℕ))) : Prop :=
  ∀ X ∈ A, ∀ Y ∈ A, X ≠ Y → IsAlmostOrthogonal X Y

/-- Halbeisen 12.D.maximal_almost_orthogonal. A family `𝒜^*` of partitions is a maximal almost orthogonal
family (mao) when it is infinite, lies in `(ω)^ω`, is pairwise almost orthogonal, and no strictly larger
subfamily of `(ω)^ω` is pairwise almost orthogonal. The book presents mao families as the dual form of mad
families (Related Result 103), and mad families are infinite (`IsMADFamily`); the infiniteness condition
carries that convention over. Without it, a single partition compatible with every partition in `(ω)^ω`
(for instance the partition into singletons, which is finer than all of them) would form a mao family of
one member. new. -/
def IsMaximalAlmostOrthogonal (A : Set (Set (Set ℕ))) : Prop :=
  A.Infinite ∧ A ⊆ omegaInfPartitions ∧ IsPairwiseAlmostOrthogonal A ∧
    ∀ B : Set (Set (Set ℕ)), B ⊆ omegaInfPartitions → IsPairwiseAlmostOrthogonal B → A ⊆ B → B = A

/-- Halbeisen 12.D.shatters. A family `H` of mao families shatters a partition `X` when some member `𝒜`
of `H` contains two distinct partitions, each compatible with `X`. new; dropped: the standing
assumptions that `X ∈ (ω)^ω` and that the members of `H` are mao families. -/
def ShattersPartition (H : Set (Set (Set (Set ℕ)))) (X : Set (Set ℕ)) : Prop :=
  ∃ A ∈ H, ∃ Y ∈ A, ∃ Y' ∈ A, Y ≠ Y' ∧ IsCompatible X Y ∧ IsCompatible X Y'

/-- Halbeisen 12.D.shattering. A family of mao families is shattering when it shatters every partition in
`(ω)^ω`. new. -/
def IsDualShatteringFamily (H : Set (Set (Set (Set ℕ)))) : Prop :=
  (∀ A ∈ H, IsMaximalAlmostOrthogonal A) ∧ ∀ X ∈ omegaInfPartitions, ShattersPartition H X

/-- Halbeisen 12.D.dual_shattering_number. The dual shattering number `𝔥` is the least cardinality of a
shattering family. Mathlib's `sInf` gives the value `0` when no shattering family exists; the book's
minimum presupposes one, so statements about `𝔥` must supply that. new; dropped: the existence of a
shattering family. -/
noncomputable def dualShatteringNumber : Cardinal.{0} :=
  sInf {κ | ∃ H : Set (Set (Set (Set ℕ))), IsDualShatteringFamily H ∧ #H = κ}

/-- Halbeisen 12.D.dual_shattering_number (basic API). Every shattering family has at least `𝔥` members.
new. -/
theorem dualShatteringNumber_le_mk {H : Set (Set (Set (Set ℕ)))} (hH : IsDualShatteringFamily H) :
    dualShatteringNumber ≤ #H := by
  unfold dualShatteringNumber
  exact csInf_le' ⟨H, hH, rfl⟩

/-! ### Partitions of a natural number with `n` blocks -/

/-- Halbeisen, Related Result 95 (glossary). The set `(N)^n` of partitions of the number `N`, that is of
`{0, …, N-1}`, into exactly `n` blocks. new. -/
def finNBlocks (N n : ℕ) : Set (Set (Set ℕ)) :=
  {X | IsPartitionOf (Set.Iio N) X ∧ X.encard = (n : ℕ∞)}

/-- Halbeisen, Related Result 95 (glossary). The `n`-block coarsenings of a partition `H`: the partitions with
the same domain as `H`, exactly `n` blocks, each block a union of blocks of `H`. new. -/
def nBlockCoarsenings (H : Set (Set ℕ)) (n : ℕ) : Set (Set (Set ℕ)) :=
  {Y | IsCoarser Y H ∧ Y.encard = (n : ℕ∞)}

/-! ### Basic facts about the partitions `P_x` -/

/-- Halbeisen 12.D.p_x (helper lemma). The index sequence starts with `0`. new. -/
private lemma segmentK_zero (x : Set ℕ) : segmentK x 0 = 0 := by
  simp [segmentK]

/-- Halbeisen 12.D.p_x (helper lemma). Each later index picks the next element of `x`. new. -/
private lemma segmentK_succ (x : Set ℕ) (i : ℕ) :
    segmentK x (i + 1) = Nat.nth (fun n => n ∈ x) i := by
  simp [segmentK]

/-- Halbeisen 12.D.p_x (helper lemma). For an infinite set of positive numbers, the index sequence is
strictly increasing. new. -/
private lemma segmentK_strictMono {x : Set ℕ} (hx : x ⊆ omegaDot) (hinf : x.Infinite) :
    StrictMono (segmentK x) := by
  have hn : (Set.ofPred (fun n => n ∈ x)).Infinite := hinf
  apply strictMono_nat_of_lt_succ
  intro i
  cases i with
  | zero =>
    simp only [segmentK_zero, segmentK_succ]
    have hmem : Nat.nth (fun n => n ∈ x) 0 ∈ x := Nat.nth_mem_of_infinite hn 0
    have hpos : Nat.nth (fun n => n ∈ x) 0 ≠ 0 := hx hmem
    exact Nat.pos_of_ne_zero hpos
  | succ i =>
    simp only [segmentK_succ]
    exact Nat.nth_strictMono hn (Nat.lt_succ_self i)

/-- Halbeisen 12.D.p_x (helper lemma). For an infinite set `x`, the index sequence is unbounded. new. -/
private lemma segmentK_unbounded {x : Set ℕ} (hinf : x.Infinite) (m : ℕ) :
    ∃ i, m < segmentK x i := by
  have hn : (Set.ofPred (fun n => n ∈ x)).Infinite := hinf
  refine ⟨m + 2, ?_⟩
  have h2 : segmentK x (m + 2) = Nat.nth (fun n => n ∈ x) (m + 1) := segmentK_succ x (m + 1)
  have h3 : m + 1 ≤ Nat.nth (fun n => n ∈ x) (m + 1) :=
    (Nat.nth_strictMono hn).id_le (m + 1)
  rw [h2]
  omega

/-- Halbeisen 12.D.p_x (helper lemma). The blocks of `P_x` are the intervals `[k_i, k_{i+1})`. new. -/
private lemma segmentPartition_eq (x : Set ℕ) :
    segmentPartition x = Set.range (fun i => Set.Ico (segmentK x i) (segmentK x (i + 1))) := by
  simp [segmentPartition, segmentBlocks, Set.image_univ]

/-- Halbeisen 12.D.p_x (basic API). For an infinite set `x` of positive numbers, `P_x` is a segmented
partition of `ω`, that is `P_x ∈ ⟨ω⟩^ω`. new. -/
theorem segmentPartition_mem_segmentedPartitions {x : Set ℕ} (hx : x ⊆ omegaDot)
    (hinf : x.Infinite) : segmentPartition x ∈ segmentedPartitions := by
  have hmono : StrictMono (segmentK x) := segmentK_strictMono hx hinf
  have hlt : ∀ i, segmentK x i < segmentK x (i + 1) := fun i => hmono (Nat.lt_succ_self i)
  -- the blocks are pairwise disjoint when their indices differ
  have hdisj : ∀ i j, i < j → Disjoint (Set.Ico (segmentK x i) (segmentK x (i + 1)))
      (Set.Ico (segmentK x j) (segmentK x (j + 1))) := by
    intro i j hij
    rw [Set.Ico_disjoint_Ico]
    have hm : segmentK x (i + 1) ≤ segmentK x j := hmono.monotone (Nat.succ_le_of_lt hij)
    exact le_trans (min_le_left _ _) (le_trans hm (le_max_right _ _))
  -- the blocks are segmented
  have hseg : ∀ i j, i < j →
      (∃ a, IsGreatest (Set.Ico (segmentK x i) (segmentK x (i + 1))) a ∧
        ∃ b, IsLeast (Set.Ico (segmentK x j) (segmentK x (j + 1))) b ∧ a < b) := by
    intro i j hij
    have hm : segmentK x (i + 1) ≤ segmentK x j := hmono.monotone (Nat.succ_le_of_lt hij)
    have hi := hlt i
    have hj := hlt j
    refine ⟨segmentK x (i + 1) - 1, ⟨?_, ?_⟩, segmentK x j, ⟨?_, ?_⟩, ?_⟩
    · simp only [Set.mem_Ico]
      omega
    · intro y hy
      simp only [Set.mem_Ico] at hy
      omega
    · simp only [Set.mem_Ico]
      omega
    · intro y hy
      simp only [Set.mem_Ico] at hy
      omega
    · have : segmentK x i ≤ segmentK x (i + 1) := le_of_lt hi
      omega
  have hpart : IsPartition (segmentPartition x) := by
    refine ⟨?_, ?_⟩
    · rw [segmentPartition_eq]
      rintro ⟨i, hi⟩
      have hmem : segmentK x i ∈ Set.Ico (segmentK x i) (segmentK x (i + 1)) :=
        ⟨le_refl _, hlt i⟩
      rw [show Set.Ico (segmentK x i) (segmentK x (i + 1)) = ∅ from hi] at hmem
      exact hmem
    · intro p hp q hq hpq
      rw [segmentPartition_eq] at hp hq
      obtain ⟨i, rfl⟩ := hp
      obtain ⟨j, rfl⟩ := hq
      have hij : i ≠ j := fun h => hpq (by rw [h])
      rcases Nat.lt_or_gt_of_ne hij with h | h
      · exact hdisj i j h
      · exact (hdisj j i h).symm
  have hcover : ⋃₀ segmentPartition x = Set.univ := by
    apply Set.eq_univ_of_forall
    intro n
    classical
    have hex : ∃ j, n < segmentK x j := segmentK_unbounded hinf n
    have hj : n < segmentK x (Nat.find hex) := Nat.find_spec hex
    have hj0 : Nat.find hex ≠ 0 := by
      intro h0
      rw [h0, segmentK_zero] at hj
      omega
    obtain ⟨i, hi⟩ : ∃ i, Nat.find hex = i + 1 := ⟨Nat.find hex - 1, by omega⟩
    have hnot : ¬ n < segmentK x i := Nat.find_min hex (by omega)
    rw [hi] at hj
    refine Set.mem_sUnion.mpr ⟨Set.Ico (segmentK x i) (segmentK x (i + 1)), ?_, ?_⟩
    · rw [segmentPartition_eq]
      exact ⟨i, rfl⟩
    · simp only [Set.mem_Ico]
      exact ⟨by omega, hj⟩
  have hsegPart : IsSegmentedPartition (segmentPartition x) := by
    intro p hp q hq hpq
    rw [segmentPartition_eq] at hp hq
    obtain ⟨i, rfl⟩ := hp
    obtain ⟨j, rfl⟩ := hq
    have hij : i ≠ j := fun h => hpq (by rw [h])
    rcases Nat.lt_or_gt_of_ne hij with h | h
    · exact Or.inl (hseg i j h)
    · exact Or.inr (hseg j i h)
  exact ⟨⟨hpart, hcover⟩, hsegPart⟩

end Halbeisen
