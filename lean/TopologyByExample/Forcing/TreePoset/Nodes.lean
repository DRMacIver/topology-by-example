/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreePoset.Model
public import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
public import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import all TopologyByExample.Forcing.TreeIteration.SouslinPreserve
import TopologyByExample.Forcing.RandomSouslin.Tree

/-!
# Nodes of the Souslin trees of a model

A node is a pair of a Souslin tree `T` and an element of `T`. We define the relations between
nodes, and between finite sets of nodes, which are used by the poset adding an uncountable
antichain to every Souslin tree. All of them are bounded.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePoset

open TransitiveModel PPointLimit

/-- The node `d` is an extension of the node `c` in the same tree. -/
def NodeLe (c d : ZFSet.{u}) : Prop :=
  ∃ T x, c = ZFSet.pair T x ∧ ∃ S y, d = ZFSet.pair S y ∧ T = S ∧ x ⊆ y

/-- The nodes `c` and `d` are in the same tree. -/
def SameTree (c d : ZFSet.{u}) : Prop :=
  ∃ T x, c = ZFSet.pair T x ∧ ∃ S y, d = ZFSet.pair S y ∧ T = S

/-- The node `c` has height `β`. -/
def Lev (c β : ZFSet.{u}) : Prop := ∃ T x, c = ZFSet.pair T x ∧ dom x = β

/-- The node `c` has height at most `β`. -/
def LevLe (c β : ZFSet.{u}) : Prop := ∃ T x, c = ZFSet.pair T x ∧ dom x ⊆ β

/-- Every node of `t` extends a node of `s`. -/
def Above (t s : ZFSet.{u}) : Prop := ∀ d ∈ t, ∃ c ∈ s, NodeLe c d

/-- No node of `s` extends a node of `a`. -/
def Free (s a : ZFSet.{u}) : Prop := ∀ c ∈ s, ∀ e ∈ a, ¬ NodeLe e c

/-- Membership of a pair in a separated product. -/
theorem pair_mem_sep {R : ZFSet.{u} → ZFSet.{u} → Prop} {A B a b : ZFSet.{u}} :
    ZFSet.pair a b ∈ ZFSet.pairSep R A B ↔ a ∈ A ∧ b ∈ B ∧ R a b := by
  rw [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨a', ha, b', hb, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ha, hb, h⟩
  · exact fun ⟨ha, hb, h⟩ ↦ ⟨a, ha, b, hb, rfl, h⟩

section Basic

variable {T S x y c d e s t r a β γ : ZFSet.{u}}

/-- The order of nodes, on pairs. -/
@[simp] theorem nodeLe_pair : NodeLe (ZFSet.pair T x) (ZFSet.pair S y) ↔ T = S ∧ x ⊆ y := by
  constructor
  · rintro ⟨_, _, h, _, _, h', h₁, h₂⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
    exact ⟨h₁, h₂⟩
  · exact fun h ↦ ⟨_, _, rfl, _, _, rfl, h⟩

/-- Being in the same tree, on pairs. -/
@[simp] theorem sameTree_pair : SameTree (ZFSet.pair T x) (ZFSet.pair S y) ↔ T = S := by
  constructor
  · rintro ⟨_, _, h, _, _, h', h₁⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
    exact h₁
  · exact fun h ↦ ⟨_, _, rfl, _, _, rfl, h⟩

/-- The level of a node, on pairs. -/
@[simp] theorem lev_pair : Lev (ZFSet.pair T x) β ↔ dom x = β := by
  constructor
  · rintro ⟨_, _, h, h'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact h'
  · exact fun h ↦ ⟨_, _, rfl, h⟩

/-- The bound on the level of a node, on pairs. -/
@[simp] theorem levLe_pair : LevLe (ZFSet.pair T x) β ↔ dom x ⊆ β := by
  constructor
  · rintro ⟨_, _, h, h'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact h'
  · exact fun h ↦ ⟨_, _, rfl, h⟩

/-- The order of nodes is transitive. -/
theorem NodeLe.trans (h : NodeLe c d) (h' : NodeLe d e) : NodeLe c e := by
  obtain ⟨T, x, rfl, S, y, rfl, h₁, h₂⟩ := h
  obtain ⟨_, _, h, R, z, rfl, h₃, h₄⟩ := h'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  exact nodeLe_pair.mpr ⟨h₁.trans h₃, fun _ h ↦ h₄ (h₂ h)⟩

/-- Comparable nodes are in the same tree. -/
theorem NodeLe.sameTree (h : NodeLe c d) : SameTree c d := by
  obtain ⟨T, x, rfl, S, y, rfl, h₁, -⟩ := h
  exact sameTree_pair.mpr h₁

/-- A node of level `β` has level at most `β`. -/
theorem Lev.le (h : Lev c β) : LevLe c β := by
  obtain ⟨T, x, rfl, rfl⟩ := h
  exact levLe_pair.mpr fun _ h ↦ h

/-- A bound on the level can be increased. -/
theorem LevLe.mono (h : LevLe c β) (hs : β ⊆ γ) : LevLe c γ := by
  obtain ⟨T, x, rfl, h⟩ := h
  exact levLe_pair.mpr fun _ hx ↦ hs (h hx)

/-- The level is monotone in the node. -/
theorem NodeLe.level_subset (h : NodeLe c d) (hc : Lev c β) (hd : Lev d γ) : β ⊆ γ := by
  obtain ⟨T, x, rfl, S, y, rfl, h₁, h₂⟩ := h
  rw [← lev_pair.mp hc, ← lev_pair.mp hd]
  intro z hz
  obtain ⟨b, hb⟩ := mem_dom.mp hz
  exact mem_dom.mpr ⟨b, h₂ hb⟩

/-- The relation `Above` is transitive. -/
theorem Above.trans (h : Above r t) (h' : Above t s) : Above r s := fun d hd ↦ by
  obtain ⟨c, hc, hcd⟩ := h d hd
  obtain ⟨b, hb, hbc⟩ := h' c hc
  exact ⟨b, hb, hbc.trans hcd⟩

/-- `Free` is antitone in the second set. -/
theorem Free.mono (h : Free s a) (hc : c ⊆ a) : Free s c := fun x hx e he ↦ h x hx e (hc he)

/-- `Free` is antitone in the first set. -/
theorem Free.of_subset (h : Free s a) (hc : c ⊆ s) : Free c a := fun x hx ↦ h x (hc hx)

end Basic

/-! ### The sets of trees, nodes and finite sets of nodes -/

variable (V : Set ZFSet.{u}) [TransitiveModel V]

/-- A set containing all binary sequences of countable length. -/
def binPairs : ZFSet.{u} := powersetIn V (ZFSet.prod (aleph1In V) (zfNat 2))

/-- The set of Souslin trees of the model. -/
def trees : ZFSet.{u} := ZFSet.sep (IsBinarySouslinTreeIn V) (powersetIn V (binPairs V))

/-- The set of nodes. -/
def nodes : ZFSet.{u} := ZFSet.pairSep (fun T x ↦ x ∈ T) (trees V) (binPairs V)

/-- The set of finite sets of nodes. -/
abbrev fins : ZFSet.{u} := b3FinSubsetsIn V (nodes V)

variable {V}
variable {T S x y c d e s t r a α β γ δ X θ K : ZFSet.{u}}

/-- Natural numbers are in the model. -/
theorem zfNat_mem (n : ℕ) : zfNat.{u} n ∈ V := trans omega_mem (zfNat_mem_omega n)

/-- The set of binary relations on `ω₁ × 2` is in the model. -/
theorem binPairs_mem : binPairs V ∈ V := powersetIn_mem (prod_mem aleph1In_mem (zfNat_mem 2))

/-- The elements of `trees V` are the binary Souslin trees of the model. -/
theorem mem_trees : T ∈ trees V ↔ T ∈ V ∧ IsBinarySouslinTreeIn V T := by
  have hp : ZFSet.prod (aleph1In V) (zfNat.{u} 2) ∈ V := prod_mem aleph1In_mem (zfNat_mem 2)
  rw [trees, ZFSet.mem_sep, mem_powersetIn binPairs_mem]
  refine ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun ⟨h, hT⟩ ↦ ⟨⟨h, fun x hx ↦ ?_⟩, hT⟩⟩
  obtain ⟨α, hα, hf⟩ := hT.1 x hx
  refine (mem_powersetIn hp).mpr ⟨trans h hx, fun z hz ↦ ?_⟩
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive _ hα ha, hb⟩

/-- Being a binary Souslin tree is definable in the model. -/
theorem definable1_isBinarySouslinTreeIn : Definable1 V (IsBinarySouslinTreeIn V) := by
  let σ : ℕ → ZFSet.{u} := fun | 0 => ZFSet.omega | 1 => aleph1In V | _ => zfNat 2
  refine ⟨ZFFormula.isBinarySouslinTreeF 1 3 5 0, σ, ?_, fun ρ hρ ↦ ?_⟩
  · rintro (_ | _ | _)
    exacts [omega_mem, aleph1In_mem, zfNat_mem 2]
  · exact (realize_isBinarySouslinTreeF (ρ := interleave ρ σ) (interleave_odd ρ σ 0)
      (interleave_odd ρ σ 1) (interleave_odd ρ σ 2) (T := 0) (hρ 0)).symm

/-- The set of binary Souslin trees is in the model. -/
theorem trees_mem : trees V ∈ V :=
  sep_mem_of_definable definable1_isBinarySouslinTreeIn (powersetIn_mem binPairs_mem)

/-- A pair is a node if its second component is in its first, a Souslin tree. -/
theorem pair_mem_nodes : ZFSet.pair T x ∈ nodes V ↔ T ∈ trees V ∧ x ∈ T := by
  rw [nodes, pair_mem_sep]
  refine ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, ?_, h.2⟩⟩
  exact ((mem_powersetIn binPairs_mem).mp (ZFSet.mem_sep.mp h.1).1).2 h.2

/-- The defining property of the nodes. -/
theorem mem_nodes : c ∈ nodes V ↔ ∃ T ∈ trees V, ∃ x ∈ T, c = ZFSet.pair T x := by
  constructor
  · intro h
    obtain ⟨T, -, x, -, rfl, -⟩ := ZFSet.mem_pairSep.mp h
    exact ⟨T, (pair_mem_nodes.mp h).1, x, (pair_mem_nodes.mp h).2, rfl⟩
  · rintro ⟨T, hT, x, hx, rfl⟩
    exact pair_mem_nodes.mpr ⟨hT, hx⟩

/-- The set of nodes is in the model. -/
theorem nodes_mem : nodes V ∈ V :=
  pairSep_mem ((DefinablePred.mem nonempty 1 0).of_iff fun _ _ ↦ Iff.rfl) trees_mem binPairs_mem

/-- The set of finite sets of nodes is in the model. -/
theorem fins_mem : fins V ∈ V := b3FinSubsetsIn_mem nodes_mem

/-- The elements of `fins V` are the finite sets of nodes. -/
theorem mem_fins : s ∈ fins V ↔ s ⊆ nodes V ∧ Set.Finite {x | x ∈ s} :=
  mem_finSubsetsIn_iff nodes_mem

/-! ### Trees -/

/-- The elements of a binary Souslin tree are functions. -/
theorem tree_isFunction (hT : IsBinarySouslinTreeIn V T) (hx : x ∈ T) : IsFunction x := by
  obtain ⟨α, -, hf⟩ := hT.1 x hx
  exact isFunction_of_isFunc hf

/-- Two subsets of a function are comparable when their domains are. -/
theorem subset_of_dom (hf : IsFunction r) (hx : x ⊆ r) (hy : y ⊆ r) (hd : dom x ⊆ dom y) :
    x ⊆ y := by
  intro p hp
  obtain ⟨a, b, rfl⟩ := hf.1 p (hx hp)
  obtain ⟨b', hb'⟩ := mem_dom.mp (hd (mem_dom.mpr ⟨b, hp⟩))
  exact hf.2 _ _ _ (hx hp) (hy hb') ▸ hb'

/-- Two restrictions of a function with the same domain are equal. -/
theorem eq_of_dom (hf : IsFunction r) (hx : x ⊆ r) (hy : y ⊆ r) (hd : dom x = dom y) :
    x = y :=
  ZFSet.ext fun _ ↦ ⟨fun h ↦ subset_of_dom hf hx hy (fun _ h ↦ hd ▸ h) h,
    fun h ↦ subset_of_dom hf hy hx (fun _ h ↦ hd ▸ h) h⟩

/-- Every node has a predecessor at every lower height. -/
theorem exists_restrict (hT : IsBinarySouslinTreeIn V T) (hx : x ∈ T) (hγ : γ ∈ aleph1In V)
    (hs : γ ⊆ dom x) : ∃ y ∈ T, dom y = γ ∧ y ⊆ x := by
  have ho := isOrdinal_aleph1In (M := V)
  by_cases he : γ = dom x
  · exact ⟨x, hx, he.symm, fun _ h ↦ h⟩
  have hd := hT.isOrdinal_dom hx
  have hγx : γ ∈ dom x := by
    rcases (ho.mem hγ).mem_trichotomous (ho.mem hd) with h | h | h
    · exact h
    · exact (he h).elim
    · exact (ZFSet.mem_irrefl _ (hs h)).elim
  refine ⟨_, hT.2.2.1 x hx γ hγx, ?_, ZFSet.sep_subset⟩
  obtain ⟨α, -, hf⟩ := hT.1 x hx
  ext a
  rw [mem_dom]
  constructor
  · rintro ⟨b, hb⟩
    obtain ⟨-, a', ha, b', -, he⟩ := ZFSet.mem_sep.mp hb
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ha
  · intro ha
    obtain ⟨b, hb⟩ := mem_dom.mp (hs ha)
    exact ⟨b, ZFSet.mem_sep.mpr ⟨hb, a, ha, b, (ZFSet.pair_mem_prod.mp (hf.1 hb)).2, rfl⟩⟩

/-- The nodes of a tree of the submodel of height in the submodel belong to the submodel. -/
theorem level_subset (h : Model V θ K) (hT : T ∈ trees V) (hTK : T ∈ K) (hx : x ∈ T)
    (hd : dom x ∈ K) : x ∈ K := by
  obtain ⟨hTV, hTS⟩ := mem_trees.mp hT
  have hL : ZFSet.sep (fun t ↦ dom t = dom x) T ∈ K :=
    h.sep hTK (pureDelta0_dom_eq 0 1) [dom x] (by simpa using hd) fun _ _ ↦ Iff.rfl
  exact h.countable_subset hL (isCountableIn_treeLevel hTV hTS (hTS.isOrdinal_dom hx))
    (ZFSet.mem_sep.mpr ⟨hx, rfl⟩)

/-- A submodel contains the nodes of its trees at its own levels. -/
theorem node_mem_of_level (h : Model V θ K) (hc : ZFSet.pair T x ∈ nodes V) (hTK : T ∈ K)
    (hd : dom x ∈ K) : ZFSet.pair T x ∈ K :=
  h.pair hTK (level_subset h (pair_mem_nodes.mp hc).1 hTK (pair_mem_nodes.mp hc).2 hd)

/-! ### Bounded definitions -/

section Bounded

variable (i j : ℕ)

/-- The order of nodes is bounded. -/
theorem pureDelta0_nodeLe : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ NodeLe (ρ i) (ρ j)) :=
  (PureDelta0.bex_pair i (PureDelta0.bex_pair (j + 2)
    ((PureDelta0.eq 3 1).and (PureDelta0.subset 2 0)))).of_iff fun _ ↦ Iff.rfl

/-- Being in the same tree is bounded. -/
theorem pureDelta0_sameTree : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ SameTree (ρ i) (ρ j)) :=
  (PureDelta0.bex_pair i (PureDelta0.bex_pair (j + 2) (PureDelta0.eq 3 1))).of_iff
    fun _ ↦ Iff.rfl

/-- The level relation is bounded. -/
theorem pureDelta0_lev : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Lev (ρ i) (ρ j)) :=
  (PureDelta0.bex_pair i (pureDelta0_dom_eq 0 (j + 2))).of_iff fun _ ↦ Iff.rfl

/-- The bound on the level is a bounded relation. -/
theorem pureDelta0_levLe : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ LevLe (ρ i) (ρ j)) :=
  (PureDelta0.bex_pair i (PureDelta0.ball_dom 0 (PureDelta0.mem 0 (j + 3)))).of_iff
    fun _ ↦ Iff.rfl

/-- The relation `Above` is bounded. -/
theorem pureDelta0_above : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Above (ρ i) (ρ j)) :=
  (PureDelta0.ball i (PureDelta0.bex (j + 1) (pureDelta0_nodeLe 0 1))).of_iff fun _ ↦ Iff.rfl

/-- The relation `Free` is bounded. -/
theorem pureDelta0_free : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Free (ρ i) (ρ j)) :=
  (PureDelta0.ball i (PureDelta0.ball (j + 1) (pureDelta0_nodeLe 0 1).not)).of_iff
    fun _ ↦ Iff.rfl

end Bounded

/-! ### Branches of countable length and their restrictions -/

/-- A pair of a tree and a cofinal branch of the part of the tree below `δ`. -/
def IsBranch (V : Set ZFSet.{u}) [TransitiveModel V] (δ c : ZFSet.{u}) : Prop :=
  ∃ T x, c = ZFSet.pair T x ∧ T ∈ trees V ∧ IsFunction x ∧ dom x = δ ∧
    ∀ γ ∈ δ, ∃ y ∈ T, dom y = γ ∧ y ⊆ x

/-- A node of height `δ` is a branch of length `δ`. -/
theorem isBranch_of_node (hδ : δ ∈ aleph1In V) (hc : c ∈ nodes V) (hl : Lev c δ) :
    IsBranch V δ c := by
  obtain ⟨T, hT, x, hx, rfl⟩ := mem_nodes.mp hc
  have hd := lev_pair.mp hl
  have hTS := (mem_trees.mp hT).2
  have ho := isOrdinal_aleph1In (M := V)
  exact ⟨T, x, rfl, hT, tree_isFunction hTS hx, hd, fun γ hγ ↦ exists_restrict hTS hx
    (ho.isTransitive _ hδ hγ) (hd.symm ▸ (ho.mem hδ).isTransitive _ hγ)⟩

/-- The nodes of height `γ` below a branch in `X`. -/
def cut (V : Set ZFSet.{u}) [TransitiveModel V] (X γ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun c ↦ Lev c γ ∧ ∃ d ∈ X, NodeLe c d) (nodes V)

/-- The defining property of a cut. -/
theorem mem_cut : c ∈ cut V X γ ↔ c ∈ nodes V ∧ Lev c γ ∧ ∃ d ∈ X, NodeLe c d := ZFSet.mem_sep

/-- A set of functions, each paired with a tree. -/
def Funs (X : ZFSet.{u}) : Prop := ∀ d ∈ X, ∃ T x, d = ZFSet.pair T x ∧ IsFunction x

/-- Branches consist of functions. -/
theorem funs_of_branch (h : ∀ d ∈ X, IsBranch V δ d) : Funs X := fun d hd ↦ by
  obtain ⟨T, x, rfl, -, hf, -⟩ := h d hd
  exact ⟨T, x, rfl, hf⟩

/-- Nodes consist of functions. -/
theorem funs_of_nodes (h : X ⊆ nodes V) : Funs X := fun d hd ↦ by
  obtain ⟨T, hT, x, hx, rfl⟩ := mem_nodes.mp (h hd)
  exact ⟨T, x, rfl, tree_isFunction (mem_trees.mp hT).2 hx⟩

/-- The cut of a finite set is finite. -/
theorem finite_cut (hX : Funs X) (hf : Set.Finite {x | x ∈ X}) :
    Set.Finite {x | x ∈ cut V X γ} := by
  classical
  let f (d : ZFSet.{u}) : ZFSet.{u} := if h : ∃ c, Lev c γ ∧ NodeLe c d then h.choose else ∅
  refine (hf.image f).subset fun c hc ↦ ?_
  obtain ⟨-, hl, d, hd, hcd⟩ := mem_cut.mp hc
  refine ⟨d, hd, ?_⟩
  have he : ∃ c, Lev c γ ∧ NodeLe c d := ⟨c, hl, hcd⟩
  simp only [f, dite_eq_left he]
  obtain ⟨hl', hcd'⟩ := he.choose_spec
  generalize he.choose = b at hl' hcd'
  obtain ⟨T, x, rfl, hx⟩ := hX d hd
  obtain ⟨T₁, y, rfl, _, _, h, rfl, h₁⟩ := hcd
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  obtain ⟨T₂, z, rfl, _, _, h, rfl, h₂⟩ := hcd'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  rw [eq_of_dom hx h₂ h₁ ((lev_pair.mp hl').trans (lev_pair.mp hl).symm)]

/-- The cut of a finite set is a finite set of nodes in the model. -/
theorem cut_mem_fins (hX : Funs X) (hf : Set.Finite {x | x ∈ X}) : cut V X γ ∈ fins V :=
  mem_fins.mpr ⟨ZFSet.sep_subset, finite_cut hX hf⟩

/-- The restriction of a branch to a lower height. -/
theorem IsBranch.exists_cut (h : IsBranch V δ d) (hd : d ∈ X) (hγ : γ ∈ δ) :
    ∃ c ∈ cut V X γ, NodeLe c d := by
  obtain ⟨T, x, rfl, hT, -, -, hr⟩ := h
  obtain ⟨y, hy, hdy, hyx⟩ := hr γ hγ
  have hle : NodeLe (ZFSet.pair T y) (ZFSet.pair T x) := nodeLe_pair.mpr ⟨rfl, hyx⟩
  exact ⟨ZFSet.pair T y, mem_cut.mpr ⟨pair_mem_nodes.mpr ⟨hT, hy⟩, lev_pair.mpr hdy, _, hd, hle⟩,
    hle⟩

/-- A node of low height below a function is below each of its high restrictions. -/
theorem nodeLe_of_level (hX : Funs X) (hd : d ∈ X) (he : NodeLe e d) (hc : NodeLe c d)
    (hle : LevLe e γ) (hl : Lev c γ) : NodeLe e c := by
  obtain ⟨T, x, rfl, hx⟩ := hX d hd
  obtain ⟨T₁, y, rfl, _, _, h, rfl, h₁⟩ := he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  obtain ⟨T₂, z, rfl, _, _, h, rfl, h₂⟩ := hc
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  exact nodeLe_pair.mpr ⟨rfl, subset_of_dom hx h₁ h₂ ((lev_pair.mp hl).symm ▸ levLe_pair.mp hle)⟩

end TopologyByExample.Forcing.TreePoset
