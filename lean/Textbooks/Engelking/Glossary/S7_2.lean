module

public import Engelking.Glossary.S7_1

@[expose] public section

/-!
# Glossary for Engelking, Section 7.2 (Dimension theory of normal spaces: sum theorems, Dowker's theorem, partitions)

Conventions (see `docs/glossary/7.2.md` for the plain-English version):
* Spaces are types `X : Type u` with `[TopologicalSpace X]` (decision D6). Item ids refer to `items/7.2.json`.
* The dimension `dim`, `ind`, `Ind`, the order `OrderLE`, the predicates `DimLE` and the swelling/shrinking notions are
  those of `S7_1`, and the cover, refinement, star-finite, paracompact and Lindelöf notions are those of earlier sections.
  Nothing is redefined here.
* Covers, families and refinements are indexed (decision D1). "Open shrinking" and "closed shrinking" are indexed shrinkings
  (`IsShrinking`, `S7_1`) whose members are all open, respectively all closed.
* "Functionally closed partition" is not a separate definition: it is `IsFunctionallyClosed L ∧ IsPartition L A B`.
* The named set of Example 7.2.11, `Q_m^n`, is `QmnSet m n` in `Fin n → ℝ` (the product topology, which is the Euclidean
  topology of ℝⁿ, as in §3.2).
* The sum theorems 7.2.1 and 7.2.3, the Dowker theorem 7.2.4, and the other results of this section are theorems, not
  definitions: they are for translators to state with the vocabulary below.
* Item ids refer to `items/7.2.json`.
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u

/-! ## Partitions (7.2.D.partition) -/

/-- Engelking 7.2.D.partition: a closed set `L` is a *partition* between `A` and `B` if there exist open sets `U`, `V`
with `A ⊆ U`, `B ⊆ V`, `U ∩ V = ∅` and `X \ L = U ∪ V`. Here `X \ L` is `Lᶜ`, the complement in the ambient space. -/
def IsPartition {X : Type u} [TopologicalSpace X] (L A B : Set X) : Prop :=
  IsClosed L ∧ ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅ ∧ Lᶜ = U ∪ V

/-- Engelking 7.2.D.partition (API): a partition is in particular a closed set. -/
theorem IsPartition.isClosed {X : Type u} [TopologicalSpace X] {L A B : Set X} (h : IsPartition L A B) :
    IsClosed L :=
  h.1

/-- Engelking 7.2.D.partition (API): the open sets `U`, `V` of the definition, with equation (9) `X \ L = U ∪ V`. -/
theorem IsPartition.exists_open {X : Type u} [TopologicalSpace X] {L A B : Set X} (h : IsPartition L A B) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅ ∧ Lᶜ = U ∪ V :=
  h.2

/-! ## Open and closed shrinkings (7.2.D.paracompact-variants, 7.2.2, 7.2.4) -/

/-- Engelking 7.1.D.shrinking, open form (used in 7.2.2, 7.2.4 and 7.2.D.paracompact-variants): `B` is an *open shrinking*
of the family `A` if `B` is a shrinking of `A` (a cover with `B_s ⊆ A_s` for each `s`, `IsShrinking`) whose members are all open. -/
def IsOpenShrinking {X S : Type u} [TopologicalSpace X] (A B : S → Set X) : Prop :=
  IsShrinking A B ∧ ∀ s, IsOpen (B s)

/-- Engelking 7.2.D.paracompact-variants, closed form: `B` is a *closed shrinking* of `A` if `B` is a shrinking of `A`
whose members are all closed. -/
def IsClosedShrinking {X S : Type u} [TopologicalSpace X] (A B : S → Set X) : Prop :=
  IsShrinking A B ∧ ∀ s, IsClosed (B s)

/-- Engelking 7.2.2, 7.2.4 (bridge): `B` is an open shrinking of `A` iff `B` is an open cover with `B_s ⊆ A_s` for every `s`. -/
theorem isOpenShrinking_iff {X S : Type u} [TopologicalSpace X] {A B : S → Set X} :
    IsOpenShrinking A B ↔ IsOpenCover B ∧ ∀ s, B s ⊆ A s := by
  simp only [IsOpenShrinking, IsShrinking, IsOpenCover]
  tauto

/-- Engelking 7.2.D.paracompact-variants (bridge): `B` is a closed shrinking of `A` iff `B` is a closed cover with
`B_s ⊆ A_s` for every `s`. -/
theorem isClosedShrinking_iff {X S : Type u} [TopologicalSpace X] {A B : S → Set X} :
    IsClosedShrinking A B ↔ IsClosedCover B ∧ ∀ s, B s ⊆ A s := by
  simp only [IsClosedShrinking, IsShrinking, IsClosedCover]
  tauto

/-- Engelking 7.2.D.paracompact-variants (API): an open shrinking is an open cover. -/
theorem IsOpenShrinking.isOpenCover {X S : Type u} [TopologicalSpace X] {A B : S → Set X}
    (h : IsOpenShrinking A B) : IsOpenCover B :=
  (isOpenShrinking_iff.1 h).1

/-! ## The set Q_m^n of Example 7.2.11 -/

/-- Engelking 7.2.11: for natural numbers `m`, `n`, `Q_m^n` is the subspace of `ℝ^n` (`Fin n → ℝ`) consisting of all
points which have exactly `m` irrational coordinates. Use it as `↥(QmnSet m n)`. The book takes `0 ≤ m ≤ n`, `n ≥ 1`;
the definition is stated for all `m`, `n`. -/
def QmnSet (m n : ℕ) : Set (Fin n → ℝ) :=
  {x | {i : Fin n | Irrational (x i)}.ncard = m}

/-- Engelking 7.2.11 (bridge): a point `x` lies in `Q_m^n` iff exactly `m` of its coordinates are irrational. -/
theorem mem_QmnSet_iff {m n : ℕ} {x : Fin n → ℝ} :
    x ∈ QmnSet m n ↔ {i : Fin n | Irrational (x i)}.ncard = m :=
  Iff.rfl

end Engelking

end
