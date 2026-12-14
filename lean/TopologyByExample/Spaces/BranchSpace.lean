/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.SeparableSubspace

/-!
# The branch space over `ω₁`

Fix an injection `code` of the countable ordinals into the Cantor set `ℕ → Bool`, so that every
countable ordinal `a` determines a branch of the binary tree: the finite binary strings
`branch a k` (`k : ℕ`) that are initial segments of `code a`.

The *branch space* has as points the finite binary strings (the *nodes*) and the countable
ordinals. A set `O` is open when every ordinal `a ∈ O` has

* all smaller ordinals in `O`, and
* the nodes `branch a k` in `O` for all large `k`.

So the nodes are isolated, the ordinals carry the topology of initial segments, and the branch of
an ordinal converges to it. The nodes are what makes the space semiregular: by
`BranchSpace.exists_tail_fn`, the tails of the branches of the countably many ordinals below a
given one can be chosen so thin that no further branch is eventually covered by them.

## Main results

* `BranchSpace.instSemiregularSpace`: the branch space is semiregular.
* `BranchSpace.instHereditarilySeparableSpace`: it is hereditarily separable: a subset has the
  countably many nodes it contains, together with its least ordinal, as a dense subset.
* `BranchSpace.not_lindelofSpace`, `BranchSpace.not_hereditarilyLindelofSpace`,
  `BranchSpace.not_metacompactSpace`: it is not Lindelöf, so not hereditarily Lindelöf, and
  (being separable) not metacompact.
* `BranchSpace.instT0Space`, `BranchSpace.not_t1Space`: it is `T₀` but not `T₁`.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Cardinal Topology

namespace TopologyByExample

namespace BranchSpace

/-- Finite binary strings, as a length together with a function on `Fin`. -/
abbrev Node : Type := Σ n : ℕ, (Fin n → Bool)

/-- The countable ordinals inject into the Cantor set. -/
theorem exists_injective_code : ∃ c : OmegaOne → ℕ → Bool, Injective c := by
  have hle : #OmegaOne ≤ #(ℕ → Bool) := by
    have h1 : #OmegaOne = ℵ₁ := by
      change #(Ordinal.omega 1 : Ordinal.{0}).ToType = ℵ₁
      rw [mk_toType, Ordinal.card_omega]
    have h2 : #(ℕ → Bool) = 𝔠 := by simp [two_power_aleph0]
    rw [h1, h2]
    exact aleph_one_le_continuum
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hle
  exact ⟨e, e.injective⟩

/-- A fixed injection of the countable ordinals into the Cantor set. -/
def code : OmegaOne → ℕ → Bool := exists_injective_code.choose

/-- The fixed coding of the countable ordinals by points of the Cantor set is injective. -/
theorem code_injective : Injective code := exists_injective_code.choose_spec

/-- The node of length `k` on the branch of the ordinal `a`. -/
def branch (a : OmegaOne) (k : ℕ) : Node := ⟨k, fun i ↦ code a i⟩

/-- Equal nodes on two branches have the same length, and the two codes agree below it. -/
theorem branch_eq_branch {a b : OmegaOne} {k l : ℕ} (h : branch a k = branch b l) :
    k = l ∧ ∀ i < k, code a i = code b i := by
  have hk : k = l := congrArg Sigma.fst h
  subst hk
  refine ⟨rfl, fun i hi ↦ ?_⟩
  have h2 := eq_of_heq (Sigma.mk.inj h).2
  exact congrFun h2 ⟨i, hi⟩

/-- The first index at which the codes of two ordinals differ (`0` if they agree). -/
def sep (a b : OmegaOne) : ℕ := by
  classical exact if h : ∃ i, code a i ≠ code b i then Nat.find h else 0

/-- The codes of distinct ordinals cannot agree beyond the index `sep`. -/
theorem le_sep {a b : OmegaOne} (hab : a ≠ b) {k : ℕ} (h : ∀ i < k, code a i = code b i) :
    k ≤ sep a b := by
  classical
  have hex : ∃ i, code a i ≠ code b i := by
    by_contra hne
    push Not at hne
    exact hab (code_injective (funext hne))
  unfold sep
  split
  next h' =>
    by_contra hlt
    exact Nat.find_spec h' (h _ (not_le.1 hlt))
  next h' => exact absurd hex h'

/-- The tail lemma. Given thresholds `m` on the ordinals `b ≤ α`, there are larger thresholds
`e` such that a point `z` of the Cantor set whose initial segments of all large lengths `k` lie
on a branch of some `b ≤ α` beyond the threshold `e b` is itself the code of some `b ≤ α`. -/
theorem exists_tail_fn (α : OmegaOne) (m : OmegaOne → ℕ) :
    ∃ e : OmegaOne → ℕ, (∀ b, m b ≤ e b) ∧ ∀ z : ℕ → Bool, ∀ k₀ : ℕ,
      (∀ k ≥ k₀, ∃ b ≤ α, e b ≤ k ∧ ∀ i < k, z i = code b i) → ∃ b ≤ α, z = code b := by
  classical
  obtain ⟨ν, hν⟩ := Set.countable_iff_exists_injOn.1 (OmegaOne.countable_Iic α)
  let g : ℕ → OmegaOne := Function.invFunOn ν (Iic α)
  have hg : ∀ b ≤ α, g (ν b) = b := fun b hb ↦ hν.leftInvOn_invFunOn hb
  let e : OmegaOne → ℕ := fun b ↦
    max (m b) (2 + (Finset.range (ν b)).sup fun j ↦ sep b (g j))
  have he : ∀ b ≤ α, ∀ b' ≤ α, ν b' < ν b → 2 + sep b b' ≤ e b := by
    intro b _ b' hb' hlt
    have h1 : sep b (g (ν b')) ≤ (Finset.range (ν b)).sup fun j ↦ sep b (g j) :=
      Finset.le_sup (f := fun j ↦ sep b (g j)) (Finset.mem_range.2 hlt)
    rw [hg b' hb'] at h1
    exact le_trans (Nat.add_le_add_left h1 2) (le_max_right _ _)
  refine ⟨e, fun b ↦ le_max_left _ _, fun z k₀ h ↦ ?_⟩
  choose! β hβα hβe hβz using h
  have hstep : ∀ k ≥ k₀, β (k + 1) = β k := by
    intro k hk
    by_contra hne
    have hk1 : k + 1 ≥ k₀ := Nat.le_succ_of_le hk
    have hagree : ∀ i < k, code (β (k + 1)) i = code (β k) i := fun i hi ↦
      (hβz (k + 1) hk1 i (Nat.lt_succ_of_lt hi)).symm.trans (hβz k hk i hi)
    have hνne : ν (β (k + 1)) ≠ ν (β k) := fun h ↦
      hne (hν (hβα _ hk1) (hβα _ hk) h)
    rcases lt_or_gt_of_ne hνne with hlt | hlt
    · have h1 := he (β k) (hβα _ hk) (β (k + 1)) (hβα _ hk1) hlt
      have h2 := le_sep (Ne.symm hne) fun i hi ↦ (hagree i hi).symm
      have h3 := hβe k hk
      omega
    · have h1 := he (β (k + 1)) (hβα _ hk1) (β k) (hβα _ hk) hlt
      have h2 := le_sep hne hagree
      have h3 := hβe (k + 1) hk1
      omega
  have hconst : ∀ k ≥ k₀, β k = β k₀ := by
    intro k hk
    induction k, hk using Nat.le_induction with
    | base => rfl
    | succ k hk ih => rw [hstep k hk, ih]
  refine ⟨β k₀, hβα k₀ le_rfl, funext fun i ↦ ?_⟩
  have hk : max k₀ (i + 1) ≥ k₀ := le_max_left _ _
  have := hβz _ hk i (lt_of_lt_of_le (Nat.lt_succ_self i) (le_max_right _ _))
  rw [hconst _ hk] at this
  exact this

end BranchSpace

/-- The branch space over `ω₁`: the finite binary strings, which are isolated, together with the
countable ordinals, where a neighbourhood of an ordinal contains all smaller ordinals and a tail
of its branch in the binary tree. -/
inductive BranchSpace : Type
  /-- A finite binary string. -/
  | node : BranchSpace.Node → BranchSpace
  /-- A countable ordinal. -/
  | ordi : OmegaOne → BranchSpace

namespace BranchSpace

instance : TopologicalSpace BranchSpace where
  IsOpen O := ∀ a : OmegaOne, ordi a ∈ O →
    (∀ b ≤ a, ordi b ∈ O) ∧ ∃ m, ∀ k ≥ m, node (branch a k) ∈ O
  isOpen_univ := fun _ _ ↦ ⟨fun _ _ ↦ trivial, 0, fun _ _ ↦ trivial⟩
  isOpen_inter := by
    intro s t hs ht a ha
    obtain ⟨hs1, m, hm⟩ := hs a ha.1
    obtain ⟨ht1, n, hn⟩ := ht a ha.2
    exact ⟨fun b hb ↦ ⟨hs1 b hb, ht1 b hb⟩, max m n,
      fun k hk ↦ ⟨hm k (le_trans (le_max_left _ _) hk), hn k (le_trans (le_max_right _ _) hk)⟩⟩
  isOpen_sUnion := by
    intro S hS a ha
    obtain ⟨t, htS, hat⟩ := ha
    obtain ⟨h1, m, hm⟩ := hS t htS a hat
    exact ⟨fun b hb ↦ ⟨t, htS, h1 b hb⟩, m, fun k hk ↦ ⟨t, htS, hm k hk⟩⟩

/-- A set is open in the branch space when, with each ordinal, it contains all smaller ordinals
and a tail of the branch of that ordinal. -/
theorem isOpen_iff {O : Set BranchSpace} : IsOpen O ↔ ∀ a : OmegaOne, ordi a ∈ O →
    (∀ b ≤ a, ordi b ∈ O) ∧ ∃ m, ∀ k ≥ m, node (branch a k) ∈ O := Iff.rfl

/-- A set of nodes is open. -/
theorem isOpen_of_forall_ordi_notMem {O : Set BranchSpace} (h : ∀ a : OmegaOne, ordi a ∉ O) :
    IsOpen O := isOpen_iff.2 fun a ha ↦ absurd ha (h a)

/-- Every node is an isolated point. -/
theorem isOpen_singleton_node (n : Node) : IsOpen ({node n} : Set BranchSpace) :=
  isOpen_of_forall_ordi_notMem fun a ha ↦ by simp at ha

/-- Every node is a closed point. -/
theorem isClosed_singleton_node (n : Node) : IsClosed ({node n} : Set BranchSpace) := by
  rw [← isOpen_compl_iff, isOpen_iff]
  intro a _
  refine ⟨fun b _ ↦ by simp, n.1 + 1, fun k hk hmem ↦ ?_⟩
  have h : branch a k = n := by simpa using hmem
  have h1 : k = n.1 := congrArg Sigma.fst h
  omega

/-- The set of nodes and ordinals at most `α`. -/
def lower (α : OmegaOne) : Set BranchSpace := {p | ∀ a, p = ordi a → a ≤ α}

/-- The nodes together with an initial segment of the ordinals form an open set. -/
theorem isOpen_lower (α : OmegaOne) : IsOpen (lower α) := by
  rw [isOpen_iff]
  intro a ha
  exact ⟨fun b hb c hc ↦ (ordi.inj hc) ▸ hb.trans (ha a rfl), 0,
    fun k _ c hc ↦ absurd hc (by simp)⟩

/-- The basic neighbourhood of the ordinal `α` with tails prescribed by `e`: the ordinals
`b ≤ α` and, for each of them, the nodes of its branch from length `e b` onwards. -/
def basic (α : OmegaOne) (e : OmegaOne → ℕ) : Set BranchSpace :=
  {p | (∃ b ≤ α, p = ordi b) ∨ ∃ b ≤ α, ∃ k ≥ e b, p = node (branch b k)}

/-- The basic neighbourhoods are open. -/
theorem isOpen_basic (α : OmegaOne) (e : OmegaOne → ℕ) : IsOpen (basic α e) := by
  rw [isOpen_iff]
  intro a ha
  have haα : a ≤ α := by
    rcases ha with ⟨b, hb, h⟩ | ⟨b, _, k, _, h⟩
    · exact (ordi.inj h) ▸ hb
    · exact absurd h (by simp)
  exact ⟨fun b hb ↦ Or.inl ⟨b, hb.trans haα, rfl⟩, e a,
    fun k hk ↦ Or.inr ⟨a, haα, k, hk, rfl⟩⟩

/-- Above any thresholds there are thresholds for which the basic neighbourhood of `α` is
regular open. -/
theorem exists_interior_closure_basic_eq (α : OmegaOne) (m : OmegaOne → ℕ) :
    ∃ e : OmegaOne → ℕ, (∀ b, m b ≤ e b) ∧ interior (closure (basic α e)) = basic α e := by
  obtain ⟨e, hme, he⟩ := exists_tail_fn α m
  refine ⟨e, hme, Subset.antisymm ?_ ((isOpen_basic α e).subset_interior_iff.2 subset_closure)⟩
  have hnode : ∀ n : Node, node n ∈ closure (basic α e) → node n ∈ basic α e := by
    intro n hn
    obtain ⟨q, hq1, hq2⟩ := mem_closure_iff.1 hn _ (isOpen_singleton_node n) rfl
    rw [mem_singleton_iff] at hq1
    exact hq1 ▸ hq2
  rintro (n | γ) hq
  · exact hnode n (interior_subset hq)
  · obtain ⟨-, k₀, hk₀⟩ := isOpen_iff.1 isOpen_interior γ hq
    have key : ∀ k ≥ k₀, ∃ b ≤ α, e b ≤ k ∧ ∀ i < k, code γ i = code b i := by
      intro k hk
      rcases hnode _ (interior_subset (hk₀ k hk)) with ⟨b, _, h⟩ | ⟨b, hb, l, hl, h⟩
      · exact absurd h (by simp)
      · obtain ⟨hkl, hag⟩ := branch_eq_branch (node.inj h)
        exact ⟨b, hb, hkl ▸ hl, hag⟩
    obtain ⟨b, hb, hz⟩ := he (code γ) k₀ key
    exact Or.inl ⟨b, hb, congrArg ordi (code_injective hz)⟩

/-- The branch space is semiregular. -/
instance instSemiregularSpace : SemiregularSpace BranchSpace := by
  refine ⟨TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds ?_ ?_⟩
  · intro u hu
    rw [← hu]
    exact isOpen_interior
  · rintro (n | α) u hpu hu
    · refine ⟨{node n}, ?_, rfl, by simpa using hpu⟩
      change interior (closure {node n}) = {node n}
      rw [(isClosed_singleton_node n).closure_eq, (isOpen_singleton_node n).interior_eq]
    · have hlow : ∀ b ≤ α, ordi b ∈ u := (isOpen_iff.1 hu α hpu).1
      choose! m hm using fun b (hb : b ≤ α) ↦ (isOpen_iff.1 hu b (hlow b hb)).2
      obtain ⟨e, hme, hreg⟩ := exists_interior_closure_basic_eq α m
      refine ⟨basic α e, hreg, Or.inl ⟨α, le_rfl, rfl⟩, ?_⟩
      rintro p (⟨b, hb, rfl⟩ | ⟨b, hb, k, hk, rfl⟩)
      · exact hlow b hb
      · exact hm b hb k (le_trans (hme b) hk)

/-- The branch space is hereditarily separable: the nodes of a subset together with its least
ordinal are dense in it. -/
instance instHereditarilySeparableSpace : HereditarilySeparableSpace BranchSpace := by
  classical
  refine ⟨fun S ↦ ?_⟩
  let T : Set OmegaOne := {a | ordi a ∈ S}
  let D₀ : Set BranchSpace := S ∩ range node
  have hD₀ : D₀.Countable := (countable_range (node : Node → BranchSpace)).mono inter_subset_right
  by_cases hT : T.Nonempty
  · obtain ⟨μ, hμT, hμmin⟩ := WellFounded.has_min wellFounded_lt T hT
    refine separableSpace_of_subset_closure (D := D₀ ∪ {ordi μ})
      (hD₀.union (countable_singleton _))
      (union_subset inter_subset_left (singleton_subset_iff.2 hμT)) ?_
    rintro (n | a) hp
    · exact subset_closure (Or.inl ⟨hp, n, rfl⟩)
    · rw [mem_closure_iff]
      intro o ho hao
      exact ⟨ordi μ, (isOpen_iff.1 ho a hao).1 μ (not_lt.1 (hμmin a hp)), Or.inr rfl⟩
  · refine separableSpace_of_subset_closure (D := D₀) hD₀ inter_subset_left ?_
    rintro (n | a) hp
    · exact subset_closure ⟨hp, n, rfl⟩
    · exact absurd ⟨a, hp⟩ hT

/-- The branch space is separable. -/
instance instSeparableSpace : TopologicalSpace.SeparableSpace BranchSpace :=
  CompactHausdorff.hereditarilySeparable_separable

/-- The branch space is not Lindelöf: the open sets consisting of the nodes and an initial
segment of the ordinals have no countable subcover. -/
theorem not_lindelofSpace : ¬LindelofSpace BranchSpace := by
  intro hL
  have hcov : (univ : Set BranchSpace) ⊆ ⋃ α, lower α := by
    rintro (n | a) -
    · exact mem_iUnion.2 ⟨⊥, fun c hc ↦ absurd hc (by simp)⟩
    · exact mem_iUnion.2 ⟨a, fun c hc ↦ (ordi.inj hc) ▸ le_rfl⟩
  obtain ⟨r, hr, hsub⟩ := isLindelof_univ.elim_countable_subcover lower isOpen_lower hcov
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hr
  obtain ⟨b', hb'⟩ := exists_gt b
  have := hsub (mem_univ (ordi b'))
  simp only [mem_iUnion] at this
  obtain ⟨α, hα, hmem⟩ := this
  exact absurd (lt_of_lt_of_le hb' ((hmem b' rfl).trans (hb hα))) (lt_irrefl _)

/-- The branch space is not hereditarily Lindelöf. -/
theorem not_hereditarilyLindelofSpace : ¬HereditarilyLindelofSpace BranchSpace := fun _ ↦
  not_lindelofSpace inferInstance

/-- The branch space is not metacompact, being separable and not Lindelöf. -/
theorem not_metacompactSpace : ¬MetacompactSpace BranchSpace := fun _ ↦
  not_lindelofSpace lindelofSpace_of_separableSpace_of_metacompactSpace

/-- The branch space is a `T₀` space. -/
instance instT0Space : T0Space BranchSpace := by
  have hnode : ∀ (n : Node) (q : BranchSpace), node n ≠ q →
      ∃ U : Set BranchSpace, IsOpen U ∧ Xor (node n ∈ U) (q ∈ U) := fun n q hq ↦
    ⟨{node n}, isOpen_singleton_node n, Or.inl ⟨rfl, fun h ↦ hq (mem_singleton_iff.1 h).symm⟩⟩
  have hord : ∀ a b : OmegaOne, a < b →
      ∃ U : Set BranchSpace, IsOpen U ∧ Xor (ordi a ∈ U) (ordi b ∈ U) := fun a b hab ↦
    ⟨lower a, isOpen_lower a, Or.inl ⟨fun c hc ↦ (ordi.inj hc) ▸ le_rfl,
      fun h ↦ absurd (h b rfl) (not_le.2 hab)⟩⟩
  refine (t0Space_iff_exists_isOpen_xor_mem _).2 fun p q hpq ↦ ?_
  rcases p with n | a
  · exact hnode n q hpq
  · rcases q with n | b
    · obtain ⟨U, hU, h⟩ := hnode n (ordi a) (Ne.symm hpq)
      exact ⟨U, hU, h.symm⟩
    · rcases lt_or_gt_of_ne (fun h ↦ hpq (congrArg ordi h)) with hab | hab
      · exact hord a b hab
      · obtain ⟨U, hU, h⟩ := hord b a hab
        exact ⟨U, hU, h.symm⟩

/-- The branch space is not a `T₁` space: every neighbourhood of an ordinal contains all smaller
ordinals. -/
theorem not_t1Space : ¬T1Space BranchSpace := by
  intro h
  obtain ⟨a, ha⟩ := exists_gt (⊥ : OmegaOne)
  have hopen : IsOpen ({ordi ⊥}ᶜ : Set BranchSpace) := isOpen_compl_singleton
  have hmem : ordi a ∈ ({ordi ⊥}ᶜ : Set BranchSpace) := fun h ↦
    absurd (ordi.inj (mem_singleton_iff.1 h)) (ne_of_gt ha)
  exact (isOpen_iff.1 hopen a hmem).1 ⊥ bot_le (mem_singleton _)

end BranchSpace

end TopologyByExample
