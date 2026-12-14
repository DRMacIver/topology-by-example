/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Connected.TotallyDisconnected
public import TopologyByExample.Spaces.BranchSpace

/-!
# The Hausdorff branch space over `ω₁`

This is the variant of the branch space over `ω₁` in which a neighbourhood of an ordinal `a`
need not contain all smaller ordinals, but only those whose code agrees with the code of `a` on
an initial segment. Its points are again the finite binary strings and the countable ordinals,
and a set `O` is open when every ordinal `a ∈ O` has

* some `m` such that every `b ≤ a` whose code agrees with that of `a` below `m` lies in `O`, and
* the nodes `branch a k` in `O` for all large `k`.

The cylinders of the binary tree are now clopen, so the space is totally separated, hence
Hausdorff. It is still semiregular, hereditarily separable and not Lindelöf.

## Main results

* `HausdorffBranchSpace.continuous_toBranchSpace`: the topology is finer than that of the branch
  space over `ω₁`.
* `HausdorffBranchSpace.instTotallySeparatedSpace`: the space is totally separated.
* `HausdorffBranchSpace.instSemiregularSpace`: it is semiregular.
* `HausdorffBranchSpace.instHereditarilySeparableSpace`: it is hereditarily separable: a subset
  has the countably many nodes it contains, together with its least ordinal in each cylinder, as
  a dense subset.
* `HausdorffBranchSpace.not_lindelofSpace`, `HausdorffBranchSpace.not_hereditarilyLindelofSpace`,
  `HausdorffBranchSpace.not_metacompactSpace`: it is not Lindelöf, so not hereditarily Lindelöf,
  and (being separable) not metacompact.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample

/-- The Hausdorff branch space over `ω₁`: the finite binary strings, which are isolated, together
with the countable ordinals, where a neighbourhood of an ordinal contains the smaller ordinals in
a cylinder around it and a tail of its branch in the binary tree. -/
inductive HausdorffBranchSpace : Type
  /-- A finite binary string. -/
  | node : BranchSpace.Node → HausdorffBranchSpace
  /-- A countable ordinal. -/
  | ordi : OmegaOne → HausdorffBranchSpace

namespace HausdorffBranchSpace

open BranchSpace (Node code code_injective branch branch_eq_branch exists_tail_fn)

instance : TopologicalSpace HausdorffBranchSpace where
  IsOpen O := ∀ a : OmegaOne, ordi a ∈ O →
    (∃ m, ∀ b ≤ a, (∀ i < m, code b i = code a i) → ordi b ∈ O) ∧
      ∃ m, ∀ k ≥ m, node (branch a k) ∈ O
  isOpen_univ := fun _ _ ↦ ⟨⟨0, fun _ _ _ ↦ trivial⟩, 0, fun _ _ ↦ trivial⟩
  isOpen_inter := by
    intro s t hs ht a ha
    obtain ⟨⟨m₁, h₁⟩, n₁, hn₁⟩ := hs a ha.1
    obtain ⟨⟨m₂, h₂⟩, n₂, hn₂⟩ := ht a ha.2
    refine ⟨⟨max m₁ m₂, fun b hb hag ↦
      ⟨h₁ b hb fun i hi ↦ hag i (lt_of_lt_of_le hi (le_max_left _ _)),
        h₂ b hb fun i hi ↦ hag i (lt_of_lt_of_le hi (le_max_right _ _))⟩⟩, max n₁ n₂,
      fun k hk ↦ ⟨hn₁ k (le_trans (le_max_left _ _) hk), hn₂ k (le_trans (le_max_right _ _) hk)⟩⟩
  isOpen_sUnion := by
    intro S hS a ha
    obtain ⟨t, htS, hat⟩ := ha
    obtain ⟨⟨m, h⟩, n, hn⟩ := hS t htS a hat
    exact ⟨⟨m, fun b hb hag ↦ ⟨t, htS, h b hb hag⟩⟩, n, fun k hk ↦ ⟨t, htS, hn k hk⟩⟩

/-- A set is open in the Hausdorff branch space when, with each ordinal, it contains the smaller
ordinals of a cylinder around it and a tail of its branch. -/
theorem isOpen_iff {O : Set HausdorffBranchSpace} : IsOpen O ↔ ∀ a : OmegaOne, ordi a ∈ O →
    (∃ m, ∀ b ≤ a, (∀ i < m, code b i = code a i) → ordi b ∈ O) ∧
      ∃ m, ∀ k ≥ m, node (branch a k) ∈ O := Iff.rfl

/-- The identity map onto the branch space over `ω₁`, whose topology is coarser. -/
def toBranchSpace : HausdorffBranchSpace → BranchSpace
  | node n => BranchSpace.node n
  | ordi a => BranchSpace.ordi a

/-- Every open set of the branch space over `ω₁` is open in the Hausdorff branch space. -/
theorem continuous_toBranchSpace : Continuous toBranchSpace :=
  continuous_def.2 fun _ hO ↦ isOpen_iff.2 fun a ha ↦
    ⟨⟨0, fun b hb _ ↦ (BranchSpace.isOpen_iff.1 hO a ha).1 b hb⟩,
      (BranchSpace.isOpen_iff.1 hO a ha).2⟩

/-- The identity map onto the branch space over `ω₁` is surjective. -/
theorem surjective_toBranchSpace : Surjective toBranchSpace
  | BranchSpace.node n => ⟨node n, rfl⟩
  | BranchSpace.ordi a => ⟨ordi a, rfl⟩

/-- The identity map onto the branch space over `ω₁` matches the nodes of the two spaces. -/
theorem preimage_singleton_node (n : Node) :
    toBranchSpace ⁻¹' {BranchSpace.node n} = {node n} := by
  ext (m | a) <;> simp [toBranchSpace]

/-- Every node is an isolated point. -/
theorem isOpen_singleton_node (n : Node) : IsOpen ({node n} : Set HausdorffBranchSpace) := by
  rw [← preimage_singleton_node]
  exact (BranchSpace.isOpen_singleton_node n).preimage continuous_toBranchSpace

/-- Every node is a closed point. -/
theorem isClosed_singleton_node (n : Node) : IsClosed ({node n} : Set HausdorffBranchSpace) := by
  rw [← preimage_singleton_node]
  exact (BranchSpace.isClosed_singleton_node n).preimage continuous_toBranchSpace

/-! ### Separation -/

/-- The cylinder of the points lying over the initial segment of length `m` of `z`: the nodes of
length at least `m` and the ordinals whose code agrees with `z` below `m`. -/
def cyl (z : ℕ → Bool) (m : ℕ) : Set HausdorffBranchSpace :=
  {p | match p with
    | node t => m ≤ t.1 ∧ ∀ i : Fin t.1, (i : ℕ) < m → t.2 i = z i
    | ordi a => ∀ i < m, code a i = z i}

/-- The cylinders are clopen. -/
theorem isClopen_cyl (z : ℕ → Bool) (m : ℕ) : IsClopen (cyl z m) := by
  refine ⟨isOpen_compl_iff.1 (isOpen_iff.2 fun a ha ↦ ?_), isOpen_iff.2 fun a ha ↦ ?_⟩
  · have ha' : ¬∀ i < m, code a i = z i := ha
    push Not at ha'
    obtain ⟨i, hi, hne⟩ := ha'
    refine ⟨⟨m, fun b _ hag hb ↦ hne ((hag i hi).symm.trans (hb i hi))⟩, m, fun k hk hmem ↦ ?_⟩
    exact hne (hmem.2 ⟨i, lt_of_lt_of_le hi hk⟩ hi)
  · have ha' : ∀ i < m, code a i = z i := ha
    exact ⟨⟨m, fun b _ hag i hi ↦ (hag i hi).trans (ha' i hi)⟩, m,
      fun k hk ↦ ⟨hk, fun i hi ↦ ha' i hi⟩⟩

/-- The Hausdorff branch space is totally separated. -/
instance instTotallySeparatedSpace : TotallySeparatedSpace HausdorffBranchSpace := by
  have hnode : ∀ n : Node, IsClopen ({node n} : Set HausdorffBranchSpace) := fun n ↦
    ⟨isClosed_singleton_node n, isOpen_singleton_node n⟩
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun p q hpq ↦ ?_
  rcases p with n | a
  · exact ⟨{node n}, hnode n, mem_singleton _, fun hq ↦ hpq (mem_singleton_iff.1 hq).symm⟩
  · rcases q with n | b
    · exact ⟨{node n}ᶜ, (hnode n).compl, hpq, fun hq ↦ hq (mem_singleton _)⟩
    · have hne : code a ≠ code b := fun h ↦ hpq (congrArg ordi (code_injective h))
      obtain ⟨i, hi⟩ := Function.ne_iff.1 hne
      exact ⟨cyl (code a) (i + 1), isClopen_cyl _ _, fun _ _ ↦ rfl,
        fun h ↦ hi (h i (Nat.lt_succ_self i)).symm⟩

/-! ### Semiregularity -/

/-- The basic neighbourhood of the ordinal `α` with cylinder length `m` and tails prescribed by
`e`: the ordinals `b ≤ α` whose code agrees with that of `α` below `m` and, for each of them, the
nodes of its branch from length `e b` onwards. -/
def basic (α : OmegaOne) (m : ℕ) (e : OmegaOne → ℕ) : Set HausdorffBranchSpace :=
  {p | (∃ b ≤ α, (∀ i < m, code b i = code α i) ∧ p = ordi b) ∨
    ∃ b ≤ α, (∀ i < m, code b i = code α i) ∧ ∃ k ≥ e b, p = node (branch b k)}

/-- The basic neighbourhoods are open. -/
theorem isOpen_basic (α : OmegaOne) (m : ℕ) (e : OmegaOne → ℕ) : IsOpen (basic α m e) := by
  rw [isOpen_iff]
  intro a ha
  have haα : a ≤ α ∧ ∀ i < m, code a i = code α i := by
    rcases ha with ⟨b, hb, hag, h⟩ | ⟨b, _, _, k, _, h⟩
    · exact (ordi.inj h) ▸ ⟨hb, hag⟩
    · exact absurd h (by simp)
  exact ⟨⟨m, fun b hb hag ↦
      Or.inl ⟨b, hb.trans haα.1, fun i hi ↦ (hag i hi).trans (haα.2 i hi), rfl⟩⟩,
    e a, fun k hk ↦ Or.inr ⟨a, haα.1, haα.2, k, hk, rfl⟩⟩

/-- Above any thresholds there are thresholds for which the basic neighbourhood of `α` with
cylinder length `m` is regular open. -/
theorem exists_interior_closure_basic_eq (α : OmegaOne) (m : ℕ) (m' : OmegaOne → ℕ) :
    ∃ e : OmegaOne → ℕ, (∀ b, m' b ≤ e b) ∧
      interior (closure (basic α m e)) = basic α m e := by
  obtain ⟨e, hme, he⟩ := exists_tail_fn α (fun b ↦ max (m' b) m)
  refine ⟨e, fun b ↦ le_trans (le_max_left _ _) (hme b), Subset.antisymm ?_
    ((isOpen_basic α m e).subset_interior_iff.2 subset_closure)⟩
  have hnode : ∀ n : Node, node n ∈ closure (basic α m e) → node n ∈ basic α m e := by
    intro n hn
    obtain ⟨q, hq1, hq2⟩ := mem_closure_iff.1 hn _ (isOpen_singleton_node n) rfl
    rw [mem_singleton_iff] at hq1
    exact hq1 ▸ hq2
  rintro (n | γ) hq
  · exact hnode n (interior_subset hq)
  · obtain ⟨-, k₀, hk₀⟩ := isOpen_iff.1 isOpen_interior γ hq
    have key : ∀ k ≥ k₀, ∃ b ≤ α, (e b ≤ k ∧ ∀ i < k, code γ i = code b i) ∧
        ∀ i < m, code b i = code α i := by
      intro k hk
      rcases hnode _ (interior_subset (hk₀ k hk)) with ⟨b, _, _, h⟩ | ⟨b, hb, hbα, l, hl, h⟩
      · exact absurd h (by simp)
      · obtain ⟨hkl, hag⟩ := branch_eq_branch (node.inj h)
        exact ⟨b, hb, ⟨hkl ▸ hl, hag⟩, hbα⟩
    obtain ⟨b, hb, hz⟩ := he (code γ) k₀ fun k hk ↦ (key k hk).imp fun b h ↦ ⟨h.1, h.2.1⟩
    have hγ : γ = b := code_injective hz
    obtain ⟨b', -, ⟨-, hag⟩, hb'α⟩ := key (max k₀ m) (le_max_left _ _)
    refine Or.inl ⟨γ, hγ ▸ hb, fun i hi ↦ ?_, rfl⟩
    exact (hag i (lt_of_lt_of_le hi (le_max_right _ _))).trans (hb'α i hi)

/-- The Hausdorff branch space is semiregular. -/
instance instSemiregularSpace : SemiregularSpace HausdorffBranchSpace := by
  refine ⟨TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds ?_ ?_⟩
  · intro u hu
    rw [← hu]
    exact isOpen_interior
  · rintro (n | α) u hpu hu
    · refine ⟨{node n}, ?_, rfl, by simpa using hpu⟩
      change interior (closure {node n}) = {node n}
      rw [(isClosed_singleton_node n).closure_eq, (isOpen_singleton_node n).interior_eq]
    · obtain ⟨m, hlow⟩ := (isOpen_iff.1 hu α hpu).1
      choose! m' hm' using fun b (hb : b ≤ α ∧ ∀ i < m, code b i = code α i) ↦
        (isOpen_iff.1 hu b (hlow b hb.1 hb.2)).2
      obtain ⟨e, hme, hreg⟩ := exists_interior_closure_basic_eq α m m'
      refine ⟨basic α m e, hreg, Or.inl ⟨α, le_rfl, fun _ _ ↦ rfl, rfl⟩, ?_⟩
      rintro p (⟨b, hb, hag, rfl⟩ | ⟨b, hb, hag, k, hk, rfl⟩)
      · exact hlow b hb hag
      · exact hm' b ⟨hb, hag⟩ k (le_trans (hme b) hk)

/-! ### Hereditary separability and the failure of the Lindelöf property -/

/-- The Hausdorff branch space is hereditarily separable: the nodes of a subset together with
its least ordinal in each cylinder are dense in it. -/
instance instHereditarilySeparableSpace : HereditarilySeparableSpace HausdorffBranchSpace := by
  classical
  refine ⟨fun S ↦ ?_⟩
  let T : Node → Set OmegaOne := fun s ↦ {a | ordi a ∈ S ∧ ∀ i : Fin s.1, code a i = s.2 i}
  have hex : ∀ s, ∃ d, (T s).Nonempty → d ∈ T s ∧ ∀ a ∈ T s, d ≤ a := by
    intro s
    by_cases h : (T s).Nonempty
    · exact ⟨wellFounded_lt.min (T s) h, fun _ ↦ ⟨wellFounded_lt.min_mem _ h,
        fun a ha ↦ not_lt.1 (wellFounded_lt.not_lt_min (T s) ha)⟩⟩
    · exact ⟨⊥, fun h' ↦ absurd h' h⟩
  choose μ hμ using hex
  let D : Set HausdorffBranchSpace :=
    (S ∩ range node) ∪ {p | ∃ s, (T s).Nonempty ∧ p = ordi (μ s)}
  have hDc : D.Countable := by
    refine ((countable_range (node : Node → HausdorffBranchSpace)).mono
      inter_subset_right).union ?_
    refine (countable_range fun s : Node ↦ ordi (μ s)).mono ?_
    rintro p ⟨s, -, rfl⟩
    exact ⟨s, rfl⟩
  have hDS : D ⊆ S := by
    rintro p (hp | ⟨s, hs, rfl⟩)
    · exact hp.1
    · exact (hμ s hs).1.1
  refine separableSpace_of_subset_closure hDc hDS ?_
  rintro (n | a) hp
  · exact subset_closure (Or.inl ⟨hp, n, rfl⟩)
  · rw [mem_closure_iff]
    intro o ho hao
    obtain ⟨m, hm⟩ := (isOpen_iff.1 ho a hao).1
    have haT : a ∈ T (branch a m) := ⟨hp, fun _ ↦ rfl⟩
    obtain ⟨hμT, hμle⟩ := hμ _ ⟨a, haT⟩
    exact ⟨ordi (μ (branch a m)), hm _ (hμle a haT) fun i hi ↦ hμT.2 ⟨i, hi⟩,
      Or.inr ⟨branch a m, ⟨a, haT⟩, rfl⟩⟩

/-- The Hausdorff branch space is separable. -/
instance instSeparableSpace : TopologicalSpace.SeparableSpace HausdorffBranchSpace :=
  CompactHausdorff.hereditarilySeparable_separable

/-- The Hausdorff branch space is not Lindelöf, because its continuous image, the branch space
over `ω₁`, is not. -/
theorem not_lindelofSpace : ¬LindelofSpace HausdorffBranchSpace := fun _ ↦
  BranchSpace.not_lindelofSpace <| isLindelof_univ_iff.1 <| by
    rw [← surjective_toBranchSpace.range_eq]
    exact isLindelof_range continuous_toBranchSpace

/-- The Hausdorff branch space is not hereditarily Lindelöf. -/
theorem not_hereditarilyLindelofSpace : ¬HereditarilyLindelofSpace HausdorffBranchSpace :=
  fun _ ↦ not_lindelofSpace inferInstance

/-- The Hausdorff branch space is not metacompact, being separable and not Lindelöf. -/
theorem not_metacompactSpace : ¬MetacompactSpace HausdorffBranchSpace := fun _ ↦
  not_lindelofSpace lindelofSpace_of_separableSpace_of_metacompactSpace

end HausdorffBranchSpace

end TopologyByExample
