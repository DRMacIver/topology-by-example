/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.OpenProblems.Resolved.NbhdSystem

/-!
# A Moore space with a sharp base and no uniform base

There is a zero-dimensional Moore space with a sharp base that has no uniform base. This answers
Question 3.13 of Chapter 63 of *Open Problems in Topology II* in the negative.

Let `K` be the inductive type of well-founded trees whose nodes have a sequence of parents: a node
`α` has a parent `par j α` for each `j`, which may be the root. A node is good if for `i ≠ j` its
`i`-ancestors and its `j`-ancestors are different. The points of the space are the good nodes and
the `j`-branches, that is, the infinite sequences of good nodes in which each node is the
`j`-parent of the next one. The `n`-th neighbourhood of a node `α` consists of `α` and all
`j`-branches through `α` with `j ≥ n`, and that of a branch consists of the branches of the same
kind that agree with it up to the `n`-th node. Two different nodes lie on common `j`-branches for
at most one `j`, which gives the sharp base. If the good nodes are covered by a sequence of sets
`L j`, then some `L j` contains a `j`-branch, because otherwise maximal finite `j`-chains in the
sets `L j`, chosen in turn, would give a good node in no `L j`. This excludes a uniform base.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ParentTrees

/-! ### Nodes and their parents -/

/-- Well-founded trees: a node has a sequence of parents. -/
private inductive K : Type
  | root
  | node (p : ℕ → K)

/-- The `j`-parent. -/
private def par (j : ℕ) : K → K
  | K.root => K.root
  | K.node p => p j

/-- The `j`-ancestor in `m` steps. -/
private def anc (j m : ℕ) (α : K) : K := (par j)^[m] α

private theorem anc_succ (j m : ℕ) (α : K) : anc j (m + 1) α = anc j m (par j α) := rfl

private theorem anc_succ' (j m : ℕ) (α : K) : anc j (m + 1) α = par j (anc j m α) :=
  Function.iterate_succ_apply' _ _ _

private theorem anc_root (j m : ℕ) : anc j m K.root = K.root := by
  induction m with
  | zero => rfl
  | succ m ih => exact ih

/-- The relation of being a parent. -/
private def Sub (β α : K) : Prop := α ≠ K.root ∧ ∃ j, β = par j α

private theorem wf_sub : WellFounded Sub := by
  refine ⟨fun α ↦ ?_⟩
  induction α with
  | root => exact ⟨_, fun β h ↦ absurd rfl h.1⟩
  | node p ih =>
    refine ⟨_, fun β h ↦ ?_⟩
    obtain ⟨-, j, rfl⟩ := h
    exact ih j

private theorem transGen_anc {j m : ℕ} {α : K} (h : anc j (m + 1) α ≠ K.root) :
    Relation.TransGen Sub (anc j (m + 1) α) α := by
  induction m generalizing α with
  | zero =>
    refine .single ⟨?_, j, rfl⟩
    rintro rfl
    exact h rfl
  | succ m ih =>
    rw [anc_succ] at h ⊢
    refine (ih h).tail ⟨?_, j, rfl⟩
    rintro rfl
    exact h (anc_root _ _)

private theorem irrefl {α : K} (h : Relation.TransGen Sub α α) : False :=
  wf_sub.transGen.irrefl.irrefl α h

/-- A node other than the root whose ancestors of different kinds are different. -/
private def Good (α : K) : Prop :=
  α ≠ K.root ∧ ∀ i j m n, i ≠ j → anc i (m + 1) α = anc j (n + 1) α → anc i (m + 1) α = K.root

/-- The infinite sequences of good nodes in which each node is the `j`-parent of the next one. -/
private def Branch (j : ℕ) (z : ℕ → K) : Prop :=
  par j (z 0) = K.root ∧ (∀ n, par j (z (n + 1)) = z n) ∧ ∀ n, Good (z n)

private theorem Branch.anc_eq {j : ℕ} {z : ℕ → K} (h : Branch j z) (n i : ℕ) :
    anc j i (z (n + i)) = z n := by
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [anc_succ, ← Nat.add_assoc, h.2.1]
    exact ih

private theorem Branch.eq_level {j : ℕ} {z y : ℕ → K} (hz : Branch j z) (hy : Branch j y) :
    ∀ {k l : ℕ}, z k = y l → k = l ∧ ∀ i ≤ k, z i = y i
  | 0, 0, h => ⟨rfl, fun i hi ↦ by rw [Nat.le_zero.mp hi, h]⟩
  | 0, l + 1, h => by
      have := hz.1
      rw [h, hy.2.1] at this
      exact absurd this (hy.2.2 l).1
  | k + 1, 0, h => by
      have := hy.1
      rw [← h, hz.2.1] at this
      exact absurd this (hz.2.2 k).1
  | k + 1, l + 1, h => by
      have h1 : z k = y l := by rw [← hz.2.1 k, h, hy.2.1]
      obtain ⟨rfl, h2⟩ := hz.eq_level hy h1
      refine ⟨rfl, fun i hi ↦ ?_⟩
      rcases Nat.le_succ_iff.mp hi with hi | rfl
      · exact h2 i hi
      · exact h

/-- The nodes `α` and `β` lie on a common `j`-branch. -/
private def Comm (j : ℕ) (α β : K) : Prop := ∃ z, Branch j z ∧ α ∈ range z ∧ β ∈ range z

private theorem Comm.cases {j : ℕ} {α β : K} (h : Comm j α β) (hne : α ≠ β) :
    ∃ r, α = anc j (r + 1) β ∨ β = anc j (r + 1) α := by
  obtain ⟨z, hz, ⟨m, rfl⟩, ⟨k, rfl⟩⟩ := h
  rcases lt_trichotomy m k with hlt | rfl | hlt
  · obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_lt hlt
    exact ⟨r, Or.inl (hz.anc_eq m (r + 1)).symm⟩
  · exact absurd rfl hne
  · obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_lt hlt
    exact ⟨r, Or.inr (hz.anc_eq k (r + 1)).symm⟩

private theorem comm_unique {i j : ℕ} {α β : K} (hα : Good α) (hβ : Good β) (hne : α ≠ β)
    (hi : Comm i α β) (hj : Comm j α β) : i = j := by
  by_contra hij
  have hloop (a b r s : ℕ) (h1 : α = anc a (r + 1) β) (h2 : β = anc b (s + 1) α) : False := by
    have h3 := transGen_anc (h1 ▸ hα.1)
    have h4 := transGen_anc (h2 ▸ hβ.1)
    rw [← h1] at h3
    rw [← h2] at h4
    exact irrefl (h3.trans h4)
  obtain ⟨r, h1 | h1⟩ := hi.cases hne <;> obtain ⟨s, h2 | h2⟩ := hj.cases hne
  · exact hα.1 (h1.trans (hβ.2 i j r s hij (h1.symm.trans h2)))
  · exact hloop i j r s h1 h2
  · exact hloop j i s r h2 h1
  · exact hβ.1 (h1.trans (hα.2 i j r s hij (h1.symm.trans h2)))

/-! ### Branches in countable covers -/

/-- Nodes chosen in turn, each depending on the ancestors of the earlier ones. -/
private noncomputable def turn (t : ℕ → Set K → K) (j : ℕ) : K :=
  t j {β | ∃ i, ∃ _ : i < j, ∃ m, β = anc i m (turn t i)}
termination_by j

private theorem exists_top (L : ℕ → Set K) (hL : ∀ i, ∀ α ∈ L i, Good α)
    (hno : ∀ j z, Branch j z → ∃ n, z n ∉ L j) (j : ℕ) (F : Set K) :
    ∃ t, (∀ m, anc j m t = K.root ∨ anc j m t ∈ L j \ F) ∧ ∀ α ∈ L j \ F, par j α ≠ t := by
  by_contra! hcon
  let Ch : Type := {t : K // ∀ m, anc j m t = K.root ∨ anc j m t ∈ L j \ F}
  have hnext (t : Ch) : ∃ s : Ch, s.val ∈ L j \ F ∧ par j s.val = t.val := by
    obtain ⟨α, hα, hαt⟩ := hcon t.val t.property
    refine ⟨⟨α, fun m ↦ ?_⟩, hα, hαt⟩
    rcases m with _ | m
    · exact Or.inr hα
    · rw [anc_succ, hαt]
      exact t.property m
  choose s hs hst using hnext
  let r : ℕ → Ch := fun n ↦ s^[n] ⟨K.root, fun m ↦ Or.inl (anc_root j m)⟩
  have hr (n : ℕ) : r (n + 1) = s (r n) := Function.iterate_succ_apply' _ _ _
  have hz : Branch j fun n ↦ (r (n + 1)).val := by
    refine ⟨?_, fun n ↦ ?_, fun n ↦ ?_⟩
    · change par j (r 1).val = _
      rw [hr 0, hst]
      rfl
    · change par j (r (n + 1 + 1)).val = _
      rw [hr (n + 1), hst]
    · change Good (r (n + 1)).val
      rw [hr n]
      exact hL j _ (hs _).1
  obtain ⟨n, hn⟩ := hno j _ hz
  refine hn ?_
  rw [hr n]
  exact (hs _).1

/-- If the good nodes are covered by sets `L j`, then some `L j` contains a `j`-branch. -/
private theorem exists_branch (L : ℕ → Set K) (hL : ∀ i, ∀ α ∈ L i, Good α)
    (hc : ∀ α, Good α → ∃ i, α ∈ L i) : ∃ j z, Branch j z ∧ ∀ n, z n ∈ L j := by
  by_contra! hno
  choose t ht1 ht2 using exists_top L hL hno
  let T := turn t
  let F (j : ℕ) : Set K := {β | ∃ i, ∃ _ : i < j, ∃ m, β = anc i m (T i)}
  have hT (j : ℕ) : T j = t j (F j) := by
    change turn t j = _
    rw [turn]
  have h1 (j m : ℕ) : anc j m (T j) = K.root ∨ anc j m (T j) ∈ L j \ F j := by
    rw [hT]
    exact ht1 j (F j) m
  have key (i j m n : ℕ) (hij : i < j) (h : anc i m (T i) = anc j n (T j)) :
      anc j n (T j) = K.root :=
    (h1 j n).resolve_right fun h2 ↦ h2.2 ⟨i, hij, m, h.symm⟩
  have hgood : Good (K.node T) := by
    refine ⟨K.noConfusion, fun i j m n hij h ↦ ?_⟩
    have h' : anc i m (T i) = anc j n (T j) := h
    change anc i m (T i) = K.root
    rcases lt_or_gt_of_ne hij with hlt | hlt
    · exact h'.trans (key i j m n hlt h')
    · exact key j i n m hlt h'.symm
  obtain ⟨i, hi⟩ := hc _ hgood
  refine ht2 i (F i) _ ⟨hi, ?_⟩ (hT i)
  rintro ⟨k, -, m, hm⟩
  have h2 : anc k (m + 1) (K.node T) = K.node T := hm.symm
  have h3 := transGen_anc (j := k) (m := m) (α := K.node T) fun h ↦ hgood.1 (h2.symm.trans h)
  rw [h2] at h3
  exact irrefl h3

/-! ### The space -/

/-- The points: the good nodes and the branches. -/
private inductive X : Type
  | nd (α : K) (h : Good α)
  | br (j : ℕ) (z : ℕ → K) (h : Branch j z)

/-- The neighbourhoods. -/
private def g (n : ℕ) : X → Set X
  | X.nd α h => {x | x = X.nd α h ∨ ∃ j z h', n ≤ j ∧ α ∈ range z ∧ x = X.br j z h'}
  | X.br j z _ => {x | ∃ z' h', z' n = z n ∧ x = X.br j z' h'}

private theorem nd_mem_nd {n : ℕ} {α β : K} {hα : Good α} {hβ : Good β} :
    X.nd β hβ ∈ g n (X.nd α hα) ↔ β = α := by
  constructor
  · rintro (h | ⟨j, z, h', -, -, h⟩)
    · injection h
    · cases h
  · rintro rfl
    exact Or.inl rfl

private theorem br_mem_nd {n j : ℕ} {α : K} {hα : Good α} {z : ℕ → K} {hz : Branch j z} :
    X.br j z hz ∈ g n (X.nd α hα) ↔ n ≤ j ∧ α ∈ range z := by
  constructor
  · rintro (h | ⟨i, y, h', h1, h2, h⟩)
    · cases h
    · cases h
      exact ⟨h1, h2⟩
  · exact fun h ↦ Or.inr ⟨j, z, hz, h.1, h.2, rfl⟩

private theorem nd_notMem_br {n j : ℕ} {β : K} {hβ : Good β} {z : ℕ → K} {hz : Branch j z} :
    X.nd β hβ ∉ g n (X.br j z hz) := by
  rintro ⟨y, h', -, h⟩
  cases h

private theorem br_mem_br {n i j : ℕ} {z y : ℕ → K} {hz : Branch j z} {hy : Branch i y} :
    X.br i y hy ∈ g n (X.br j z hz) ↔ i = j ∧ y n = z n := by
  constructor
  · rintro ⟨w, h', h1, h⟩
    cases h
    exact ⟨rfl, h1⟩
  · rintro ⟨rfl, h⟩
    exact ⟨y, hy, h, rfl⟩

/-- The neighbourhoods form a system. -/
private def S : NbhdSystem X where
  g := g
  self n x := by
    rcases x with ⟨α, hα⟩ | ⟨j, z, hz⟩
    · exact nd_mem_nd.mpr rfl
    · exact br_mem_br.mpr ⟨rfl, rfl⟩
  anti x := by
    intro m n hmn y hy
    rcases x with ⟨α, hα⟩ | ⟨j, z, hz⟩
    · rcases y with ⟨β, hβ⟩ | ⟨i, y, hy'⟩
      · exact nd_mem_nd.mpr (nd_mem_nd.mp hy)
      · have := br_mem_nd.mp hy
        exact br_mem_nd.mpr ⟨hmn.trans this.1, this.2⟩
    · rcases y with ⟨β, hβ⟩ | ⟨i, y, hy'⟩
      · exact absurd hy nd_notMem_br
      · obtain ⟨rfl, h⟩ := br_mem_br.mp hy
        exact br_mem_br.mpr ⟨rfl, (hy'.eq_level hz h).2 m hmn⟩
  nbhd n x w hw := by
    rcases x with ⟨α, hα⟩ | ⟨j, z, hz⟩
    · rcases w with ⟨β, hβ⟩ | ⟨i, y, hy⟩
      · obtain rfl := nd_mem_nd.mp hw
        exact ⟨n, Subset.rfl⟩
      · obtain ⟨hn, k, hk⟩ := br_mem_nd.mp hw
        refine ⟨k, ?_⟩
        rintro _ ⟨z', h', h, rfl⟩
        exact br_mem_nd.mpr ⟨hn, k, h.trans hk⟩
    · rcases w with ⟨β, hβ⟩ | ⟨i, y, hy⟩
      · exact absurd hw nd_notMem_br
      · obtain ⟨rfl, h⟩ := br_mem_br.mp hw
        refine ⟨n, ?_⟩
        rintro _ ⟨z', h', h1, rfl⟩
        exact br_mem_br.mpr ⟨rfl, h1.trans h⟩

private instance : TopologicalSpace X := S.topology

private instance : S.Compatible := ⟨rfl⟩

private theorem exists_disjoint (n : ℕ) (x w : X) (hw : w ∉ g n x) :
    ∃ k, Disjoint (g k w) (g n x) := by
  rcases x with ⟨α, hα⟩ | ⟨j, z, hz⟩
  · rcases w with ⟨β, hβ⟩ | ⟨i, y, hy⟩
    · have hne : β ≠ α := fun h ↦ hw (nd_mem_nd.mpr h)
      have key (k : ℕ) (hk : ∀ i, k ≤ i → ¬ Comm i β α) :
          Disjoint (g k (X.nd β hβ)) (g n (X.nd α hα)) := by
        refine disjoint_left.mpr ?_
        rintro (⟨γ, hγ⟩ | ⟨i, y, hy⟩) h1 h2
        · exact hne ((nd_mem_nd.mp h1).symm.trans (nd_mem_nd.mp h2))
        · have h1 := br_mem_nd.mp h1
          exact hk i h1.1 ⟨y, hy, h1.2, (br_mem_nd.mp h2).2⟩
      by_cases h : ∃ i, Comm i β α
      · obtain ⟨i, hi⟩ := h
        refine ⟨i + 1, key _ fun l hl hc ↦ ?_⟩
        have := comm_unique hβ hα hne hi hc
        omega
      · exact ⟨0, key _ fun l _ hc ↦ h ⟨l, hc⟩⟩
    · by_cases hn : n ≤ i
      · have hα' : α ∉ range y := fun h ↦ hw (br_mem_nd.mpr ⟨hn, h⟩)
        have key (k : ℕ) (hk : ∀ y', Branch i y' → y' k = y k → α ∉ range y') :
            Disjoint (g k (X.br i y hy)) (g n (X.nd α hα)) := by
          refine disjoint_left.mpr ?_
          rintro _ ⟨y', hy', h, rfl⟩ h2
          exact hk y' hy' h (br_mem_nd.mp h2).2
        by_cases h : ∃ y', Branch i y' ∧ α ∈ range y'
        · obtain ⟨y₁, hy₁, k, hk⟩ := h
          refine ⟨k, key k ?_⟩
          rintro y' hy' h' ⟨l, hl⟩
          obtain ⟨rfl, -⟩ := hy₁.eq_level hy' (hk.trans hl.symm)
          exact hα' ⟨k, h'.symm.trans hl⟩
        · exact ⟨0, key 0 fun y' hy' _ hα ↦ h ⟨y', hy', hα⟩⟩
      · refine ⟨0, disjoint_left.mpr ?_⟩
        rintro _ ⟨y', hy', h, rfl⟩ h2
        exact hn (br_mem_nd.mp h2).1
  · rcases w with ⟨β, hβ⟩ | ⟨i, y, hy⟩
    · refine ⟨j + 1, disjoint_left.mpr ?_⟩
      rintro x h1 ⟨z', h', h2, rfl⟩
      have := (br_mem_nd.mp h1).1
      omega
    · refine ⟨n, disjoint_left.mpr ?_⟩
      rintro x ⟨y', hy', h1, rfl⟩ h2
      obtain ⟨rfl, h3⟩ := br_mem_br.mp h2
      exact hw (br_mem_br.mpr ⟨rfl, h1.symm.trans h3⟩)

private theorem t1Space_X : T1Space X := by
  refine S.t1Space fun x w hne ↦ ?_
  change ∃ n, w ∉ g n x
  rcases x with ⟨α, hα⟩ | ⟨j, z, hz⟩
  · rcases w with ⟨β, hβ⟩ | ⟨i, y, hy⟩
    · refine ⟨0, fun h ↦ hne ?_⟩
      obtain rfl := nd_mem_nd.mp h
      rfl
    · refine ⟨i + 1, fun h ↦ ?_⟩
      have := (br_mem_nd.mp h).1
      omega
  · rcases w with ⟨β, hβ⟩ | ⟨i, y, hy⟩
    · exact ⟨0, nd_notMem_br⟩
    · by_contra! hall
      obtain ⟨rfl, -⟩ := br_mem_br.mp (hall 0)
      have : y = z := funext fun n ↦ (br_mem_br.mp (hall n)).2
      subst this
      exact hne rfl

private theorem isMooreSpace_X : IsMooreSpace X := by
  refine ⟨S.regularSpace exists_disjoint, t1Space_X, fun n ↦ range (g n), fun n ↦ ⟨?_, ?_⟩, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact S.isOpen n x
  · exact eq_univ_of_forall fun x ↦ ⟨g n x, ⟨x, rfl⟩, S.self n x⟩
  · intro x U hU hx
    obtain ⟨m, hm⟩ := S.isOpen_iff.mp hU x hx
    rcases x with ⟨α, hα⟩ | ⟨j, z, hz⟩
    · refine ⟨m, Subset.trans ?_ hm⟩
      rintro y ⟨_, ⟨⟨w, rfl⟩, hw⟩, hy⟩
      rcases w with ⟨β, hβ⟩ | ⟨i, y, hy⟩
      · obtain rfl := nd_mem_nd.mp hw
        exact hy
      · exact absurd hw nd_notMem_br
    · refine ⟨max m (j + 1), Subset.trans ?_ ((S.anti _ (le_max_left m (j + 1))).trans hm)⟩
      rintro y ⟨_, ⟨⟨w, rfl⟩, hw⟩, hy⟩
      rcases w with ⟨β, hβ⟩ | ⟨i, w, hi⟩
      · have := (le_max_right m (j + 1)).trans (br_mem_nd.mp hw).1
        omega
      · obtain ⟨rfl, h⟩ := br_mem_br.mp hw
        rcases y with ⟨β, hβ⟩ | ⟨i, y, hy'⟩
        · exact absurd hy nd_notMem_br
        · obtain ⟨rfl, h1⟩ := br_mem_br.mp hy
          exact br_mem_br (hz := hz) |>.mpr ⟨rfl, h1.trans h.symm⟩

private theorem hasSharpBase_X : Opit2Ch57To70.HasSharpBase X := by
  refine ⟨_, S.isTopologicalBasis, fun x b hb hbx U hU hx ↦ ?_⟩
  obtain ⟨n₀, hn₀⟩ := S.isOpen_iff.mp hU x hx
  have hsub (k : ℕ) : (⋂ l ≤ k, b l) ⊆ b k := fun _ h ↦ mem_iInter₂.mp h k le_rfl
  rcases x with ⟨α, hα⟩ | ⟨j, z, hz⟩
  · have h1 (k : ℕ) : ∃ n, b k = g n (X.nd α hα) := by
      obtain ⟨⟨n, w, hw⟩, hmem⟩ := hbx k
      change b k = g n w at hw
      rw [hw] at hmem
      rcases w with ⟨β, hβ⟩ | ⟨i, y, hy⟩
      · obtain rfl := nd_mem_nd.mp hmem
        exact ⟨n, hw⟩
      · exact absurd hmem nd_notMem_br
    choose m hm using h1
    have hinj : Function.Injective m := fun k l h ↦ hb (by rw [hm, hm, h])
    obtain ⟨k, hk⟩ := (hinj.nat_tendsto_atTop.eventually (eventually_ge_atTop n₀)).exists
    refine ⟨k, (hsub k).trans ?_⟩
    rw [hm k]
    exact (S.anti _ hk).trans hn₀
  · have h1 (N : ℕ) : ∃ k, b k ⊆ U ∨ ∃ n m, N < m ∧ b k = g n (X.nd (z m) (hz.2.2 m)) := by
      by_contra! hno
      let E : Set (Set X) := (fun n ↦ g n (X.br j z hz)) '' Iio n₀ ∪
        (fun p : ℕ × ℕ ↦ g p.1 (X.nd (z p.2) (hz.2.2 p.2))) '' (Iic j ×ˢ Iic N)
      have hE : E.Finite := ((finite_Iio n₀).image _).union
        (((finite_Iic j).prod (finite_Iic N)).image _)
      have hbE (k : ℕ) : b k ∈ E := by
        obtain ⟨⟨n, w, hw⟩, hmem⟩ := hbx k
        change b k = g n w at hw
        rw [hw] at hmem
        rcases w with ⟨β, hβ⟩ | ⟨i, y, hy⟩
        · obtain ⟨hnj, m, rfl⟩ := br_mem_nd.mp hmem
          refine Or.inr ⟨(n, m), ⟨hnj, ?_⟩, hw.symm⟩
          by_contra hlt
          exact (hno k).2 n m (not_le.mp hlt) hw
        · obtain ⟨rfl, h⟩ := br_mem_br.mp hmem
          have hg : b k = g n (X.br j z hz) := by
            rw [hw]
            ext x
            rcases x with ⟨β, hβ⟩ | ⟨i, x, hx⟩
            · exact iff_of_false nd_notMem_br nd_notMem_br
            · rw [br_mem_br, br_mem_br, h]
          refine Or.inl ⟨n, ?_, hg.symm⟩
          rw [mem_Iio]
          by_contra hlt
          refine (hno k).1 ?_
          rw [hg]
          exact (S.anti _ (not_lt.mp hlt)).trans hn₀
      exact infinite_range_of_injective hb (hE.subset (range_subset_iff.mpr hbE))
    obtain ⟨k, hk | ⟨n, m, hm, hk⟩⟩ := h1 n₀
    · exact ⟨k, (hsub k).trans hk⟩
    obtain ⟨l, hl | ⟨n', m', hm', hl⟩⟩ := h1 m
    · exact ⟨l, (hsub l).trans hl⟩
    refine ⟨max k l, fun x hx ↦ hn₀ ?_⟩
    have hxk : x ∈ b k := mem_iInter₂.mp hx k (le_max_left k l)
    have hxl : x ∈ b l := mem_iInter₂.mp hx l (le_max_right k l)
    rw [hk] at hxk
    rw [hl] at hxl
    have hne : z m ≠ z m' := fun h ↦ hm'.ne (hz.eq_level hz h).1
    change x ∈ g n₀ (X.br j z hz)
    rcases x with ⟨β, hβ⟩ | ⟨i, y, hy⟩
    · exact absurd ((nd_mem_nd.mp hxk).symm.trans (nd_mem_nd.mp hxl)) hne
    · have h2 := (br_mem_nd.mp hxk).2
      have h3 := (br_mem_nd.mp hxl).2
      obtain rfl : i = j := comm_unique (hz.2.2 m) (hz.2.2 m') hne ⟨y, hy, h2, h3⟩
        ⟨z, hz, mem_range_self m, mem_range_self m'⟩
      obtain ⟨p, hp⟩ := h2
      obtain ⟨rfl, h4⟩ := hy.eq_level hz hp
      exact br_mem_br.mpr ⟨rfl, h4 n₀ hm.le⟩

private theorem not_hasUniformBase_X : ¬ Opit2Ch57To70.HasUniformBase X := by
  rintro ⟨B, hB, hu⟩
  have h1 (α : K) (hα : Good α) : ∃ V ∈ B, X.nd α hα ∈ V ∧ V ⊆ g 0 (X.nd α hα) :=
    hB.exists_subset_of_mem_open (S.self 0 (X.nd α hα)) (S.isOpen 0 (X.nd α hα))
  choose V hVB hV hVg using h1
  have h2 (α : K) (hα : Good α) : ∃ n, g n (X.nd α hα) ⊆ V α hα :=
    S.isOpen_iff.mp (hB.isOpen (hVB α hα)) _ (hV α hα)
  choose n hn using h2
  obtain ⟨j, z, hz, hzL⟩ := exists_branch (fun i ↦ {α | ∃ h : Good α, n α h ≤ i})
    (fun i α h ↦ h.1) fun α hα ↦ ⟨n α hα, hα, le_rfl⟩
  have h3 (m : ℕ) : X.br j z hz ∈ V (z m) (hz.2.2 m) := by
    obtain ⟨h, hle⟩ := hzL m
    exact hn _ h (br_mem_nd.mpr ⟨hle, mem_range_self m⟩)
  have hinj : Function.Injective fun m ↦ V (z m) (hz.2.2 m) := by
    intro m m' h
    have h4 : X.nd (z m) (hz.2.2 m) ∈ V (z m') (hz.2.2 m') := by
      rw [← show V (z m) (hz.2.2 m) = V (z m') (hz.2.2 m') from h]
      exact hV _ _
    exact (hz.eq_level hz (nd_mem_nd.mp (hVg _ _ h4))).1
  obtain ⟨m, hm⟩ := hu (X.br j z hz) _ hinj (fun m ↦ ⟨hVB _ _, h3 m⟩) (g 0 (X.br j z hz))
    (S.isOpen 0 (X.br j z hz)) (S.self 0 (X.br j z hz))
  exact nd_notMem_br (hm (hV _ _))

/-- **TBE-OP-2237**, answered in the negative: there is a Moore space with a sharp base that has no
uniform base. -/
public theorem op2237 : ¬ Opit2Ch57To70.GalwayMooreSharpBaseHasUniformBase := fun h ↦
  not_hasUniformBase_X (h X isMooreSpace_X hasSharpBase_X)

end TopologyByExample.OpenProblems.Resolved.ParentTrees
