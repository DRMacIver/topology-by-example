/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AttachLimits
public import TopologyByExample.Theorems.Metacompactness
public import Mathlib.Analysis.Real.Cardinality
import TopologyByExample.Theorems.NormalCountablyMetacompact
import Mathlib.Order.Zorn
import Mathlib.Topology.DerivedSet
import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Topology.MetricSpace.Perfect

/-!
# Locally compact separable spaces that are not countably metacompact

We start from the binary tree, whose nodes are isolated, and the space of its nodes and branches.
To each pair of a natural number and a sequence of branches with continuum many accumulation points
we attach a limit of some branches of that sequence. The choice is made so that the space of all
these points is Hausdorff. It is locally compact, first countable and scattered, and it has a
countable dense set of isolated points, but it is not countably metacompact. We obtain a
pseudocompact space by attaching the elements of a maximal almost disjoint family, and a space
that is not pseudocompact by attaching infinitely many isolated points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-- A family of at most continuum many sets of size at least the continuum has an injective choice
function. -/
theorem exists_injective_mem_of_continuum {I Y : Type} (hI : #I ≤ 𝔠) (A : I → Set Y)
    (hA : ∀ i, 𝔠 ≤ #(A i)) : ∃ δ : I → Y, Function.Injective δ ∧ ∀ i, δ i ∈ A i := by
  classical
  obtain ⟨f⟩ := (Cardinal.le_def I Cardinal.continuum.ord.ToType).1
    (hI.trans_eq (Cardinal.mk_ord_toType _).symm)
  let r : I → I → Prop := fun i j ↦ f i < f j
  have hr : WellFounded r := InvImage.wf f wellFounded_lt
  have hlt : ∀ i, #{j // r j i} < 𝔠 := fun i ↦ by
    have h : #(Iio (f i)) < 𝔠 := by
      have h : Cardinal.ord #(Cardinal.continuum.ord.ToType) =
          Ordinal.type (α := Cardinal.continuum.ord.ToType) (· < ·) := by
        rw [Cardinal.mk_ord_toType, Ordinal.type_toType]
      simpa only [Cardinal.mk_ord_toType] using Cardinal.mk_Iio_lt (f i) h
    refine (Cardinal.mk_le_of_injective (f := fun j : {j // r j i} ↦
      (⟨f j, j.property⟩ : Iio (f i))) fun a b hab ↦ ?_).trans_lt h
    exact Subtype.ext (f.injective (congrArg Subtype.val hab))
  have ex : ∀ i (g : ∀ j, r j i → Y), ∃ y ∈ A i, ∀ j h, g j h ≠ y := fun i g ↦ by
    by_contra! hc
    refine ((hA i).trans ((Cardinal.mk_le_mk_of_subset (t := range fun j : {j // r j i} ↦
      g j j.property) fun y hy ↦ ?_).trans Cardinal.mk_range_le)).not_gt (hlt i)
    obtain ⟨j, h, hj⟩ := hc y hy
    exact ⟨⟨j, h⟩, hj⟩
  let δ : I → Y := hr.fix fun i g ↦ (ex i g).choose
  have hδ : ∀ i, δ i = (ex i fun j _ ↦ δ j).choose := fun i ↦ hr.fix_eq _ i
  have hm : ∀ i, δ i ∈ A i := fun i ↦ hδ i ▸ (ex i _).choose_spec.1
  have hn : ∀ i j, r j i → δ j ≠ δ i := fun i j h ↦ by
    rw [hδ i]
    exact (ex i fun j _ ↦ δ j).choose_spec.2 j h
  refine ⟨δ, fun i j hij ↦ ?_, hm⟩
  by_contra hne
  rcases (f.injective.ne hne).lt_or_gt with h | h
  exacts [hn j i h hij, hn i j h hij.symm]

namespace BranchLimits

/-! ### Nodes and branches -/

/-- The nodes of the binary tree. -/
def Node := Σ n : ℕ, Fin n → Bool

instance : TopologicalSpace Node := ⊥

instance : DiscreteTopology Node := ⟨rfl⟩

instance : Countable Node := inferInstanceAs (Countable (Σ n : ℕ, Fin n → Bool))

/-- The node of level `n` on a branch. -/
def res (x : ℕ → Bool) (n : ℕ) : Node := ⟨n, fun i ↦ x i⟩

theorem res_eq {x y : ℕ → Bool} {m n : ℕ} (h : res x m = res y n) :
    m = n ∧ ∀ i < m, x i = y i := by
  obtain rfl : m = n := congrArg Sigma.fst h
  exact ⟨rfl, fun i hi ↦ congrFun (eq_of_heq (Sigma.mk.inj h).2) ⟨i, hi⟩⟩

/-- The nodes on a branch. -/
def nodes (x : ℕ → Bool) (n : ℕ) : Set Node := {res x n}

/-- The space of nodes and branches. -/
abbrev Tree := Attach Node nodes

theorem isOpen_nodes (x : ℕ → Bool) (n : ℕ) : IsOpen (nodes x n) := isOpen_discrete _

theorem mem_tail_nodes {x : ℕ → Bool} {m : ℕ} {t : Node} :
    t ∈ Attach.tail nodes x m ↔ ∃ k ≥ m, t = res x k := Attach.mem_tail

theorem exists_ne {x y : ℕ → Bool} (h : x ≠ y) : ∃ j, x j ≠ y j := Function.ne_iff.1 h

instance : T2Space Tree := by
  refine Attach.t2Space isOpen_nodes (fun t x ↦ ⟨{t}, (isOpen_discrete _).mem_nhds rfl, t.1 + 1,
    disjoint_singleton_left.2 fun h ↦ ?_⟩) fun x y hxy ↦ ?_
  · obtain ⟨k, hk, rfl⟩ := mem_tail_nodes.1 h
    exact absurd hk (Nat.not_succ_le_self k)
  · obtain ⟨j, hj⟩ := exists_ne hxy
    refine ⟨j + 1, disjoint_left.2 fun t h h' ↦ ?_⟩
    obtain ⟨k, hk, rfl⟩ := mem_tail_nodes.1 h
    obtain ⟨l, -, hl⟩ := mem_tail_nodes.1 h'
    exact hj ((res_eq hl).2 j hk)

instance : FirstCountableTopology Tree := Attach.firstCountableTopology isOpen_nodes

instance : ScatteredSpace Node := ⟨fun s hs ↦ eq_empty_of_forall_notMem fun t ht ↦ by
  obtain ⟨u, hu, hne⟩ := accPt_iff_nhds.1 (hs t ht) _ ((isOpen_discrete {t}).mem_nhds rfl)
  exact hne hu.1⟩

instance : ScatteredSpace Tree := Attach.scatteredSpace isOpen_nodes

theorem hasCompactOpenNhds_tree : HasCompactOpenNhds Tree :=
  Attach.hasCompactOpenNhds isOpen_nodes .of_discreteTopology fun _ _ ↦ isCompact_singleton

/-! ### Sequences of branches and their limits -/

/-- A sequence of branches with continuum many accumulation points, and a natural number. -/
def Index := {d : ℕ → ℕ → Bool // 𝔠 ≤ #{z | AccPt z (𝓟 (range d))}} × ℕ

theorem mk_index_le : #Index ≤ 𝔠 := by
  refine (Cardinal.mk_le_of_injective (β := (ℕ → ℕ → Bool) × ℕ)
    (f := fun i : Index ↦ (i.1.val, i.2)) fun i j h ↦ ?_).trans ?_
  · have h : (i.1.val, i.2) = (j.1.val, j.2) := h
    exact Prod.ext (Subtype.ext (Prod.mk.inj h).1) (Prod.mk.inj h).2
  · simp

theorem exists_limit : ∃ z : Index → ℕ → Bool, Function.Injective z ∧
    ∀ i, AccPt (z i) (𝓟 (range i.1.val)) :=
  exists_injective_mem_of_continuum mk_index_le _ fun i ↦ i.1.property

/-- The limit in the space of branches that belongs to an index. -/
noncomputable def limit : Index → ℕ → Bool := exists_limit.choose

theorem limit_injective : Function.Injective limit := exists_limit.choose_spec.1

theorem exists_seq (i : Index) : ∃ s : ℕ → ℕ → Bool,
    (∀ k, s k ∈ range i.1.val \ {limit i}) ∧ Tendsto s atTop (𝓝 (limit i)) :=
  mem_closure_iff_seq_limit.1 (accPt_principal_iff_clusterPt.1 (exists_limit.choose_spec.2 i)
    |> mem_closure_iff_clusterPt.2)

/-- The branches converging to the limit. -/
noncomputable def seq (i : Index) : ℕ → ℕ → Bool := (exists_seq i).choose

theorem seq_mem (i : Index) (k : ℕ) : seq i k ∈ range i.1.val := ((exists_seq i).choose_spec.1 k).1

theorem seq_ne (i : Index) (k : ℕ) : seq i k ≠ limit i := ((exists_seq i).choose_spec.1 k).2

theorem eventually_seq (i : Index) (j : ℕ) : ∃ m, ∀ k ≥ m, seq i k j = limit i j :=
  eventually_atTop.1 ((((continuous_apply j).tendsto _).comp
    (exists_seq i).choose_spec.2).eventually ((isOpen_discrete {limit i j}).mem_nhds rfl))

/-- A level from which on the nodes of `seq i k` are used. -/
noncomputable def depth (i : Index) (k : ℕ) : ℕ := max k ((exists_ne (seq_ne i k)).choose + 1)

theorem le_depth (i : Index) (k : ℕ) : k ≤ depth i k := le_max_left _ _

theorem exists_lt_depth (i : Index) (k : ℕ) : ∃ j < depth i k, seq i k j ≠ limit i j :=
  ⟨_, Nat.lt_of_succ_le (le_max_right _ _), (exists_ne (seq_ne i k)).choose_spec⟩

/-- A branch of the sequence with its nodes from some level on. -/
noncomputable def box (i : Index) (k : ℕ) : Set Tree := Attach.basic nodes (seq i k) (depth i k)

theorem isOpen_box (i : Index) (k : ℕ) : IsOpen (box i k) := Attach.isOpen_basic isOpen_nodes _ _

theorem isCompact_box (i : Index) (k : ℕ) : IsCompact (box i k) :=
  Attach.isCompact_basic isOpen_nodes (fun _ _ ↦ isCompact_singleton) _ _

theorem old_mem_box {i : Index} {k : ℕ} {t : Node} (h : (Attach.old t : Tree) ∈ box i k) :
    ∃ l ≥ depth i k, t = res (seq i k) l := mem_tail_nodes.1 (Attach.old_mem_basic.1 h)

theorem new_mem_box {i : Index} {k : ℕ} {x : ℕ → Bool} (h : (Attach.new x : Tree) ∈ box i k) :
    x = seq i k := Attach.new_mem_basic.1 h

/-- The space of nodes, branches and limits. -/
abbrev Base := Attach Tree box

/-- A set disjoint from the late boxes. -/
theorem exists_disjoint (w : Tree) (i : Index) :
    ∃ V ∈ 𝓝 w, ∃ m, Disjoint V (Attach.tail box i m) := by
  induction w using Attach.cases with
  | hold t =>
    refine ⟨{Attach.old t}, ?_, t.1 + 1, disjoint_singleton_left.2 fun h ↦ ?_⟩
    · have := (Attach.isOpenEmbedding_old (K := nodes)).isOpenMap _ (isOpen_discrete {t})
      rw [image_singleton] at this
      exact this.mem_nhds rfl
    · obtain ⟨k, hk, h⟩ := Attach.mem_tail.1 h
      obtain ⟨l, hl, rfl⟩ := old_mem_box h
      exact absurd (hk.trans ((le_depth i k).trans hl)) (Nat.not_succ_le_self l)
  | hnew x =>
    by_cases hx : x = limit i
    · refine ⟨_, (Attach.isOpen_basic isOpen_nodes x 0).mem_nhds (.inl rfl), 0,
        disjoint_left.2 (Attach.cases (fun t h h' ↦ ?_) fun y h h' ↦ ?_)⟩ <;>
        obtain ⟨k, -, h'⟩ := Attach.mem_tail.1 h'
      · obtain ⟨l, -, rfl⟩ := mem_tail_nodes.1 (Attach.old_mem_basic.1 h)
        obtain ⟨l', hl', he⟩ := old_mem_box h'
        obtain ⟨j, hj, hne⟩ := exists_lt_depth i k
        obtain ⟨hll, he⟩ := res_eq he
        exact hne ((he j (hll ▸ hj.trans_le hl')).symm.trans (congrFun hx j))
      · exact seq_ne i k ((new_mem_box h').symm.trans ((Attach.new_mem_basic.1 h).trans hx))
    · obtain ⟨j, hj⟩ := exists_ne hx
      obtain ⟨m, hm⟩ := eventually_seq i j
      refine ⟨_, (Attach.isOpen_basic isOpen_nodes x (j + 1)).mem_nhds (.inl rfl), m,
        disjoint_left.2 (Attach.cases (fun t h h' ↦ ?_) fun y h h' ↦ ?_)⟩ <;>
        obtain ⟨k, hk, h'⟩ := Attach.mem_tail.1 h'
      · obtain ⟨l, hl, rfl⟩ := mem_tail_nodes.1 (Attach.old_mem_basic.1 h)
        obtain ⟨l', -, he⟩ := old_mem_box h'
        exact hj (((res_eq he).2 j hl).trans (hm k hk))
      · obtain rfl := Attach.new_mem_basic.1 h
        exact hj ((congrFun (new_mem_box h') j).trans (hm k hk))

instance : T2Space Base := by
  refine Attach.t2Space isOpen_box exists_disjoint fun i i' hne ↦ ?_
  obtain ⟨j, hj⟩ := exists_ne (limit_injective.ne hne)
  obtain ⟨m, hm⟩ := eventually_seq i j
  obtain ⟨m', hm'⟩ := eventually_seq i' j
  refine ⟨max (j + 1) (max m m'), disjoint_left.2 (Attach.cases (fun t h h' ↦ ?_)
    fun y h h' ↦ ?_)⟩ <;>
    obtain ⟨k, hk, h⟩ := Attach.mem_tail.1 h <;>
    obtain ⟨k', hk', h'⟩ := Attach.mem_tail.1 h' <;>
    have hk₁ := hm k (by lia) <;> have hk₂ := hm' k' (by lia)
  · obtain ⟨l, hl, rfl⟩ := old_mem_box h
    obtain ⟨l', -, he⟩ := old_mem_box h'
    have := le_depth i k
    exact hj (hk₁.symm.trans (((res_eq he).2 j (by lia)).trans hk₂))
  · exact hj (hk₁.symm.trans ((congrFun ((new_mem_box h).symm.trans (new_mem_box h')) j).trans hk₂))

instance : FirstCountableTopology Base := Attach.firstCountableTopology isOpen_box

instance : ScatteredSpace Base := Attach.scatteredSpace isOpen_box

theorem hasCompactOpenNhds_base : HasCompactOpenNhds Base :=
  Attach.hasCompactOpenNhds isOpen_box hasCompactOpenNhds_tree isCompact_box

/-- A node as a point of the space. -/
noncomputable def node (t : Node) : Base := Attach.old (Attach.old t)

/-- A branch as a point of the space. -/
noncomputable def branch (x : ℕ → Bool) : Base := Attach.old (Attach.new x)

theorem node_injective : Function.Injective node :=
  Attach.old_injective.comp Attach.old_injective

theorem branch_injective : Function.Injective branch :=
  Attach.old_injective.comp Attach.new_injective

theorem isOpen_node (t : Node) : IsOpen {node t} := by
  have := (Attach.isOpenEmbedding_old (K := box)).isOpenMap _
    ((Attach.isOpenEmbedding_old (K := nodes)).isOpenMap _ (isOpen_discrete {t}))
  rwa [image_singleton, image_singleton] at this

theorem denseRange_node : DenseRange node := by
  have h : Dense (range (Attach.old : Node → Tree)) := by
    rw [← image_univ]
    exact Attach.dense_image_old dense_univ fun x m ↦ ⟨res x m, mem_tail_nodes.2 ⟨m, le_rfl, rfl⟩⟩
  have := Attach.dense_image_old (K := box) h fun i m ↦
    ⟨Attach.new (seq i m), Attach.mem_tail.2 ⟨m, le_rfl, .inl rfl⟩⟩
  rwa [← range_comp] at this

/-! ### Failure of countable metacompactness -/

/-- An uncountable set of branches contains a sequence with continuum many accumulation points. -/
theorem exists_seq_of_not_countable {B : Set (ℕ → Bool)} (hB : ¬B.Countable) :
    ∃ d : ℕ → ℕ → Bool, range d ⊆ B ∧ 𝔠 ≤ #{z | AccPt z (𝓟 (range d))} := by
  have : Nonempty B := by
    by_contra h
    exact hB (have := not_nonempty_iff.1 h; to_countable B)
  obtain ⟨d, hd⟩ := TopologicalSpace.exists_dense_seq B
  refine ⟨fun k ↦ d k, by rintro _ ⟨k, rfl⟩; exact (d k).property, ?_⟩
  have hBd : B ⊆ closure (range fun k ↦ (d k : ℕ → Bool)) := fun x hx ↦ by
    have := image_closure_subset_closure_image continuous_subtypeVal
      (mem_image_of_mem Subtype.val (hd ⟨x, hx⟩))
    rwa [← range_comp] at this
  have hunc : ¬{z | AccPt z (𝓟 (range fun k ↦ (d k : ℕ → Bool)))}.Countable := fun h ↦
    hB ((h.union (countable_range fun k ↦ (d k : ℕ → Bool))).mono fun x hx ↦ by
      have := hBd hx
      rw [closure_eq_self_union_derivedSet] at this
      exact this.symm)
  have : PolishSpace (ℕ → Bool) := by
    let := metrizableSpaceMetric (ℕ → Bool)
    infer_instance
  obtain ⟨f, hf, -, hfi⟩ := (isClosed_derivedSet _).exists_nat_bool_injection_of_not_countable hunc
  refine (by simp : 𝔠 ≤ #(ℕ → Bool)).trans (Cardinal.mk_le_of_injective (f := fun x ↦
      (⟨f x, hf ⟨x, rfl⟩⟩ :
    {z | AccPt z (𝓟 (range fun k ↦ (d k : ℕ → Bool)))})) fun x y h ↦
      hfi (congrArg Subtype.val h))

/-- A space that contains `Base`, with all sets of limits closed, is not countably metacompact. -/
theorem not_countablyMetacompactSpace {Z : Type*} [TopologicalSpace Z] {φ : Base → Z}
    (hφ : Continuous φ) (hi : Function.Injective φ)
    (hc : ∀ S : Set Index, IsClosed (φ '' (Attach.new '' S))) : ¬CountablyMetacompactSpace Z := by
  intro _
  obtain ⟨G, hG, hFG, hGe⟩ := exists_open_supersets_of_countablyMetacompactSpace
    (fun n ↦ φ '' (Attach.new '' {i : Index | n ≤ i.2})) (fun _ ↦ hc _)
    (fun m n h ↦ image_mono (image_mono fun _ hi ↦ h.trans hi)) (by
      refine eq_empty_of_forall_notMem fun z hz ↦ ?_
      obtain ⟨_, ⟨i, -, rfl⟩, rfl⟩ := mem_iInter.1 hz 0
      obtain ⟨_, ⟨i', hi', rfl⟩, h⟩ := mem_iInter.1 hz (i.2 + 1)
      obtain rfl := Attach.new_injective (hi h)
      exact absurd hi' (Nat.not_succ_le_self _))
  obtain ⟨n, hn⟩ : ∃ n, ¬{x | φ (branch x) ∉ G n}.Countable := by
    by_contra! h
    have hu : ⋃ n, {x | φ (branch x) ∉ G n} = Set.univ := eq_univ_of_forall fun x ↦ by
      by_contra hx
      simp only [mem_iUnion, mem_ofPred_eq, not_exists, not_not] at hx
      exact notMem_empty _ (hGe ▸ mem_iInter.2 hx)
    have hc : (Set.univ : Set (ℕ → Bool)).Countable := hu ▸ countable_iUnion h
    have := Cardinal.mk_le_aleph0_iff.2 (countable_univ_iff.1 hc)
    simp only [Cardinal.mk_pi, Cardinal.mk_bool, Cardinal.prod_const, Cardinal.lift_id,
      Cardinal.mk_nat, Cardinal.two_power_aleph0] at this
    exact this.not_gt Cardinal.aleph0_lt_continuum
  obtain ⟨d, hdB, hd⟩ := exists_seq_of_not_countable hn
  let i : Index := (⟨d, hd⟩, n)
  obtain ⟨m, hm⟩ := ((hG n).preimage hφ).2 i (hFG n ⟨_, ⟨i, le_refl n, rfl⟩, rfl⟩)
  exact hdB (seq_mem i m) (hm m le_rfl (.inl rfl))

/-! ### Attaching a maximal almost disjoint family -/

/-- An infinite set of nodes without accumulation points in the space. -/
def IsScarce (M : Set Node) : Prop := M.Infinite ∧ ∀ w, ∃ V ∈ 𝓝 w, (M ∩ node ⁻¹' V).Finite

theorem exists_family : ∃ 𝒜 : Set (Set Node), (∀ M ∈ 𝒜, IsScarce M) ∧
    (∀ M ∈ 𝒜, ∀ N ∈ 𝒜, M ≠ N → (M ∩ N).Finite) ∧
    ∀ S, IsScarce S → ∃ M ∈ 𝒜, (M ∩ S).Infinite := by
  obtain ⟨𝒜, h𝒜⟩ := zorn_subset {𝒜 : Set (Set Node) | (∀ M ∈ 𝒜, IsScarce M) ∧
    ∀ M ∈ 𝒜, ∀ N ∈ 𝒜, M ≠ N → (M ∩ N).Finite} fun c hc hch ↦
      ⟨⋃₀ c, ⟨fun M ⟨s, hs, hM⟩ ↦ (hc hs).1 M hM, fun M ⟨s, hs, hM⟩ N ⟨t, ht, hN⟩ hne ↦ by
        rcases hch.total hs ht with h | h
        exacts [(hc ht).2 M (h hM) N hN hne, (hc hs).2 M hM N (h hN) hne]⟩,
        fun _ hs ↦ subset_sUnion_of_mem hs⟩
  refine ⟨𝒜, h𝒜.prop.1, h𝒜.prop.2, fun S hS ↦ ?_⟩
  by_contra! h
  have hmem : S ∈ 𝒜 := h𝒜.le_of_ge (y := insert S 𝒜) ⟨by
    rintro M (rfl | hM)
    exacts [hS, h𝒜.prop.1 M hM], by
    rintro M (rfl | hM) N (rfl | hN) hne
    exacts [(hne rfl).elim, inter_comm M N ▸ h N hN, h M hM, h𝒜.prop.2 M hM N hN hne]⟩
    (subset_insert _ _) (mem_insert _ _)
  exact hS.1 (inter_self S ▸ h S hmem)

/-- A maximal almost disjoint family of infinite sets of nodes without accumulation points. -/
noncomputable def family : Set (Set Node) := exists_family.choose

theorem exists_enum (M : family) : Nonempty (ℕ ≃ M.val) :=
  have := (exists_family.choose_spec.1 M M.property).1.to_subtype
  nonempty_equiv_of_countable

/-- An enumeration of an element of the family. -/
noncomputable def enum (M : family) (k : ℕ) : Node := (exists_enum M).some k

theorem enum_injective (M : family) : Function.Injective (enum M) :=
  Subtype.val_injective.comp (exists_enum M).some.injective

theorem range_enum (M : family) : range (enum M) = M.val := by
  change range (Subtype.val ∘ (exists_enum M).some) = _
  rw [(exists_enum M).some.surjective.range_comp, Subtype.range_val]

/-- The points of an element of the family. -/
noncomputable def points (M : family) (k : ℕ) : Set Base := {node (enum M k)}

theorem isOpen_points (M : family) (k : ℕ) : IsOpen (points M k) := isOpen_node _

/-- A finite set contains no late terms of an enumeration. -/
theorem exists_enum_notMem (M : family) {F : Set Node} (hF : (M.val ∩ F).Finite) :
    ∃ m, ∀ k ≥ m, enum M k ∉ F := by
  obtain ⟨m, hm⟩ := (hF.preimage (enum_injective M).injOn).bddAbove
  exact ⟨m + 1, fun k hk h ↦ absurd (hm ⟨range_enum M ▸ ⟨k, rfl⟩, h⟩ : k ≤ m)
    (Nat.not_le_of_lt hk)⟩

/-- The pseudocompact space of nodes, branches and limits. -/
abbrev Space := Attach Base points

theorem isClosed_limits (S : Set Index) :
    IsClosed (Attach.old '' (Attach.new '' S : Set Base) : Set Space) :=
  Attach.isClosed_image_old (Attach.isClosed_image_new S) fun _ ↦ ⟨0, fun _ _ ↦ by
    refine disjoint_singleton_left.2 ?_
    rintro ⟨i, -, h⟩
    exact Attach.old_ne_new _ _ h.symm⟩

instance : Nonempty Space := ⟨Attach.old (branch fun _ ↦ false)⟩

instance : T2Space Space := by
  refine Attach.t2Space isOpen_points (fun w M ↦ ?_) fun M N hne ↦ ?_
  · obtain ⟨V, hV, hf⟩ := (exists_family.choose_spec.1 M M.property).2 w
    obtain ⟨m, hm⟩ := exists_enum_notMem M hf
    refine ⟨V, hV, m, disjoint_left.2 fun y hy hy' ↦ ?_⟩
    obtain ⟨k, hk, rfl⟩ := Attach.mem_tail.1 hy'
    exact hm k hk hy
  · obtain ⟨m, hm⟩ := exists_enum_notMem M (exists_family.choose_spec.2.1 M M.property N
      N.property (Subtype.val_injective.ne hne))
    refine ⟨m, disjoint_left.2 fun y hy hy' ↦ ?_⟩
    obtain ⟨k, hk, rfl⟩ := Attach.mem_tail.1 hy
    obtain ⟨l, -, h⟩ := Attach.mem_tail.1 hy'
    refine hm k hk ?_
    rw [node_injective h, ← range_enum N]
    exact ⟨l, rfl⟩

instance : FirstCountableTopology Space := Attach.firstCountableTopology isOpen_points

instance : ScatteredSpace Space := Attach.scatteredSpace isOpen_points

theorem hasCompactOpenNhds : HasCompactOpenNhds Space :=
  Attach.hasCompactOpenNhds isOpen_points hasCompactOpenNhds_base fun _ _ ↦ isCompact_singleton

instance : LocallyCompactSpace Space := hasCompactOpenNhds.locallyCompactSpace

instance : ZeroDimensionalSpace Space :=
  .of_isTopologicalBasis (u := {s | IsClopen s}) (fun _ h ↦ h)
    hasCompactOpenNhds.isTopologicalBasis

theorem denseRange_old_node : DenseRange fun t ↦ (Attach.old (node t) : Space) := by
  have := Attach.dense_image_old (K := points) denseRange_node fun M m ↦
    ⟨_, Attach.mem_tail.2 ⟨m, le_rfl, rfl⟩⟩
  rwa [← range_comp] at this

instance : SeparableSpace Space := ⟨_, countable_range _, denseRange_old_node⟩

theorem not_countablyMetacompact : ¬CountablyMetacompactSpace Space :=
  not_countablyMetacompactSpace Attach.isOpenEmbedding_old.continuous Attach.old_injective
    isClosed_limits

theorem pseudocompactSpace : PseudocompactSpace Space := by
  refine ⟨fun f ↦ ?_⟩
  suffices h : ∃ C, ∀ t, |f (Attach.old (node t))| ≤ C by
    obtain ⟨C, hC⟩ := h
    have : ∀ y, |f y| ≤ C := fun y ↦ closure_minimal (s := range fun t ↦ (Attach.old (node t) :
      Space)) (t := {y | |f y| ≤ C}) (by rintro _ ⟨t, rfl⟩; exact hC t)
      (isClosed_le f.continuous.abs continuous_const) (denseRange_old_node y)
    exact ⟨⟨C, by rintro _ ⟨y, rfl⟩; exact (abs_le.1 (this y)).2⟩,
      ⟨-C, by rintro _ ⟨y, rfl⟩; exact (abs_le.1 (this y)).1⟩⟩
  by_contra! h
  choose t ht using fun n : ℕ ↦ h n
  have hfin : ∀ c : ℝ, {s ∈ range t | |f (Attach.old (node s))| ≤ c}.Finite := fun c ↦ by
    obtain ⟨n, hn⟩ := exists_nat_ge c
    refine ((finite_Iio n).image t).subset ?_
    rintro _ ⟨⟨k, rfl⟩, hk⟩
    exact ⟨k, Nat.cast_lt.1 ((ht k).trans_le (hk.trans hn)), rfl⟩
  have hloc : ∀ y : Space, {z | |f z| ≤ |f y| + 1} ∈ 𝓝 y := fun y ↦
    f.continuous.abs.continuousAt.eventually (eventually_le_nhds (lt_add_one _))
  have hS : IsScarce (range t) := by
    refine ⟨fun hf ↦ ?_, fun w ↦ ?_⟩
    · obtain ⟨c, hc⟩ := (hf.image fun s ↦ |f (Attach.old (node s))|).bddAbove
      obtain ⟨n, hn⟩ := exists_nat_ge c
      exact ((ht n).trans_le (hc ⟨t n, ⟨n, rfl⟩, rfl⟩)).not_ge hn
    · exact ⟨_, Attach.isOpenEmbedding_old.continuous.continuousAt.preimage_mem_nhds
        (hloc (Attach.old w)), (hfin _).subset fun _ h ↦ h⟩
  obtain ⟨M, hM, hMS⟩ := exists_family.choose_spec.2.2 _ hS
  obtain ⟨m, -, hm⟩ := (Attach.hasBasis_nhds_new isOpen_points ⟨M, hM⟩).mem_iff.1
    (hloc (Attach.new ⟨M, hM⟩))
  refine hMS ((((finite_Iio m).image (enum ⟨M, hM⟩)).union
    (hfin (|f (Attach.new ⟨M, hM⟩)| + 1))).subset
    fun s ⟨hsM, hs⟩ ↦ ?_)
  obtain ⟨k, rfl⟩ : s ∈ range (enum ⟨M, hM⟩) := (range_enum ⟨M, hM⟩).symm ▸ hsM
  by_cases hk : k < m
  · exact .inl ⟨k, hk, rfl⟩
  · exact .inr ⟨hs, hm (Attach.old_mem_basic.2 (Attach.mem_tail.2 ⟨k, not_lt.1 hk, rfl⟩))⟩

theorem mk_sum_le {A B : Type} (hA : #A ≤ 𝔠) (hB : #B ≤ 𝔠) : #(A ⊕ B) ≤ 𝔠 := by
  rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id]
  exact (add_le_add hA hB).trans_eq Cardinal.continuum_add_self

theorem mk_base_le : #Base ≤ 𝔠 :=
  mk_sum_le (mk_sum_le ((Cardinal.mk_le_aleph0 (α := Node)).trans Cardinal.aleph0_le_continuum)
    (by simp)) mk_index_le

theorem mk_space : #Space = 𝔠 := by
  refine (mk_sum_le mk_base_le ((Cardinal.mk_set_le _).trans ?_)).antisymm ?_
  · rw [Cardinal.mk_set]
    exact (Cardinal.power_le_power_left two_ne_zero Cardinal.mk_le_aleph0).trans_eq
      Cardinal.two_power_aleph0
  · refine (by simp : 𝔠 ≤ #(ℕ → Bool)).trans (Cardinal.mk_le_of_injective
      ((Attach.old_injective (K := points)).comp branch_injective))

/-! ### Attaching isolated points -/

/-- No points. -/
def none (_ : ℕ) (_ : ℕ) : Set Base := ∅

theorem isOpen_none (n k : ℕ) : IsOpen (none n k) := isOpen_empty

/-- The space of nodes, branches and limits with infinitely many further isolated points. -/
abbrev SumSpace := Attach Base none

theorem notMem_tail_none {n m : ℕ} {y : Base} : y ∉ Attach.tail none n m := fun h ↦ by
  obtain ⟨_, _, h⟩ := Attach.mem_tail.1 h
  exact h

instance : Nonempty SumSpace := ⟨Attach.new 0⟩

instance : T2Space SumSpace :=
  Attach.t2Space isOpen_none (fun _ _ ↦ ⟨Set.univ, univ_mem, 0, disjoint_left.2 fun _ _ h ↦
    notMem_tail_none h⟩) fun _ _ _ ↦ ⟨0, disjoint_left.2 fun _ h ↦ (notMem_tail_none h).elim⟩

instance : FirstCountableTopology SumSpace := Attach.firstCountableTopology isOpen_none

instance : ScatteredSpace SumSpace := Attach.scatteredSpace isOpen_none

theorem hasCompactOpenNhds_sum : HasCompactOpenNhds SumSpace :=
  Attach.hasCompactOpenNhds isOpen_none hasCompactOpenNhds_base fun _ _ ↦ isCompact_empty

instance : LocallyCompactSpace SumSpace := hasCompactOpenNhds_sum.locallyCompactSpace

instance : ZeroDimensionalSpace SumSpace :=
  .of_isTopologicalBasis (u := {s | IsClopen s}) (fun _ h ↦ h)
    hasCompactOpenNhds_sum.isTopologicalBasis

instance : SeparableSpace SumSpace := by
  refine ⟨range (fun t ↦ Attach.old (node t)) ∪ range Attach.new,
    (countable_range _).union (countable_range _), dense_iff_inter_open.2 fun U hU ⟨x, hx⟩ ↦ ?_⟩
  induction x using Attach.cases with
  | hold y =>
    obtain ⟨_, hz, t, rfl⟩ := denseRange_node.inter_open_nonempty _ hU.1 ⟨y, hx⟩
    exact ⟨_, hz, .inl ⟨t, rfl⟩⟩
  | hnew n => exact ⟨_, hx, .inr ⟨n, rfl⟩⟩

theorem not_countablyMetacompact_sum : ¬CountablyMetacompactSpace SumSpace :=
  not_countablyMetacompactSpace Attach.isOpenEmbedding_old.continuous Attach.old_injective
    fun S ↦ Attach.isClosed_image_old (Attach.isClosed_image_new S) fun _ ↦
      ⟨0, fun _ _ ↦ disjoint_left.2 fun _ h ↦ h.elim⟩

theorem not_pseudocompactSpace_sum : ¬PseudocompactSpace SumSpace := by
  intro h
  let g : SumSpace → ℝ := Sum.elim (fun _ ↦ 0) fun n ↦ n
  have hg : Continuous g := continuous_def.2 fun U _ ↦
    ⟨isOpen_const (p := (0 : ℝ) ∈ U), fun _ _ ↦ ⟨0, fun _ _ _ h ↦ h.elim⟩⟩
  obtain ⟨c, hc⟩ := (h.bddAbove_and_bddBelow_range ⟨g, hg⟩).1
  obtain ⟨n, hn⟩ := exists_nat_gt c
  exact hn.not_ge (hc ⟨Attach.new n, rfl⟩)

theorem mk_sumSpace : #SumSpace = 𝔠 := by
  refine (mk_sum_le mk_base_le ((Cardinal.mk_le_aleph0 (α := ℕ)).trans
    Cardinal.aleph0_le_continuum)).antisymm ?_
  exact (by simp : 𝔠 ≤ #(ℕ → Bool)).trans (Cardinal.mk_le_of_injective
    ((Attach.old_injective (K := none)).comp branch_injective))

/-- The attached limits form a closed discrete set of the size of the continuum. -/
theorem exists_closed_discrete_sum :
    ∃ s : Set SumSpace, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  have hi := (Attach.old_injective (K := none)).comp (Attach.new_injective (K := box))
  have hc : ∀ S : Set Index, IsClosed ((Attach.old ∘ Attach.new) '' S : Set SumSpace) :=
    fun S ↦ image_comp (Attach.old : Base → SumSpace) Attach.new S ▸
      Attach.isClosed_image_old (Attach.isClosed_image_new S) fun _ ↦
        ⟨0, fun _ _ ↦ disjoint_left.2 fun _ h ↦ h.elim⟩
  refine ⟨_, hc Set.univ, ⟨discreteTopology_iff_forall_isClosed.2 fun t ↦ ?_⟩, ?_⟩
  · refine isClosed_induced_iff.2 ⟨_, hc {i | ∃ h, (⟨(Attach.old ∘ Attach.new) i, h⟩ :
      ((Attach.old ∘ Attach.new) '' Set.univ : Set SumSpace)) ∈ t}, ?_⟩
    ext ⟨_, i, -, rfl⟩
    constructor
    · rintro ⟨j, ⟨h, hj⟩, he⟩
      obtain rfl := hi he
      exact hj
    · exact fun h ↦ ⟨i, ⟨_, h⟩, rfl⟩
  · rw [Cardinal.mk_image_eq hi, Cardinal.mk_univ]
    obtain ⟨d, -, hd⟩ := exists_seq_of_not_countable (B := Set.univ) fun h ↦ by
      have := Cardinal.mk_le_aleph0_iff.2 (countable_univ_iff.1 h)
      simp only [Cardinal.mk_pi, Cardinal.mk_bool, Cardinal.prod_const, Cardinal.lift_id,
        Cardinal.mk_nat, Cardinal.two_power_aleph0] at this
      exact this.not_gt Cardinal.aleph0_lt_continuum
    let g : (ℕ → Bool) → ℕ → ℕ → Bool := fun x k ↦ Nat.casesOn k x d
    have hg : ∀ x, range d ⊆ range (g x) := fun x ↦ by
      rintro _ ⟨k, rfl⟩
      exact ⟨k + 1, rfl⟩
    refine (by simp : 𝔠 ≤ #(ℕ → Bool)).trans (Cardinal.mk_le_of_injective (f := fun x ↦
      ((⟨g x, hd.trans (Cardinal.mk_le_mk_of_subset fun _ hz ↦
        hz.mono (principal_mono.2 (hg x)))⟩, 0) : Index)) fun x y h ↦ ?_)
    exact congrFun (congrArg Subtype.val (Prod.mk.inj h).1) 0

end BranchLimits

end TopologyByExample
