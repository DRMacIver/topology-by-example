/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Spaces.CuratedPruningPass2Spaces
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PSpaces

/-!
# Rigid Alexandrov spaces assembled from initial segments

Use the disjoint family of reversed initial segments of a well-order.
Each block is rigid and determines its index. An optional four-point fork
below all blocks gives two compact saturated sets with noncompact intersection.
An optional separate copy of the natural numbers in increasing order gives
a directed set without upper bound. These three parts are recognized by the
order on principal neighborhoods.

The space `RigidWellOrderForest I f c` is the upper-set (Alexandrov) topology on this
poset, for a well-order `I` and Boolean flags `f` (the fork is present) and `c` (the chain
is present). It is rigid, locally compact and a P-space; without the chain it is scattered
and a `d`-space, and with the fork but no chain it has the fixed-point property; with the
fork over an infinite index set it is not coherent; with the chain it is not a `d`-space,
not well-filtered and not sober. Over a countable index set it is countable and second
countable; over an uncountable one the blocks give failures of the countable chain
condition, of Lindelöf-ness, and of separability, and over a large index set a large weight
and cardinality.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample

open Topology.IsUpperSet

/-- The rigid Alexandrov space on the following poset, for a well-order `I`: the disjoint union
of the blocks `Set.Iic i` (`i : I`) with the reversed order; if `f = true`, a four-point fork
below every block; if `c = true`, a separate copy of `ℕ` in increasing order. -/
inductive RigidWellOrderForest (I : Type) [LinearOrder I] (f c : Bool)
  /-- One of the four points of the fork (present only when `f = true`). -/
  | fork (hf : f = true) (a : Fin 4)
  /-- One of the points of the increasing chain of natural numbers (present only when
  `c = true`). -/
  | chain (hc : c = true) (n : ℕ)
  /-- A point of the block `Set.Iic i` of the well-order `I`, for some index `i`. -/
  | node (x : UpperSetSigma I)

namespace RigidWellOrderForest

variable {I : Type} [LinearOrder I] {f c : Bool}

/-- The order of the four-point fork: `0` lies below everything, `1` below `2`. -/
def arm (a b : Fin 4) : Prop :=
  a = 0 ∨ a = b ∨ (a = 1 ∧ b = 2)

instance (a b : Fin 4) : Decidable (arm a b) := by unfold arm; infer_instance

/-- The order relation on the forest: the three parts are ordered separately, with the fork
below all blocks. -/
def below : RigidWellOrderForest I f c → RigidWellOrderForest I f c → Prop
  | fork _ a, fork _ b => arm a b
  | fork .., node _ => True
  | chain _ m, chain _ n => m ≤ n
  | node x, node y => x.idx = y.idx ∧ y.el.val ≤ x.el.val
  | _, _ => False

instance : PartialOrder (RigidWellOrderForest I f c) where
  le := below
  le_refl x := by cases x <;> simp [below, arm]
  le_trans x y z h k := by
    cases x <;> cases y <;> cases z <;> simp only [below] at h k ⊢
    · unfold arm at *
      omega
    · exact h.trans k
    · exact ⟨h.1.trans k.1, k.2.trans h.2⟩
  le_antisymm x y h k := by
    cases x <;> cases y <;> simp only [below] at h k
    · congr 1
      unfold arm at *
      omega
    · exact congrArg _ (le_antisymm h k)
    · exact congrArg _ (UpperSetSigma.ext h.1 (le_antisymm k.2 h.2))

instance : TopologicalSpace (RigidWellOrderForest I f c) := Topology.upperSet _
instance : Topology.IsUpperSet (RigidWellOrderForest I f c) := ⟨rfl⟩

private theorem order (e : RigidWellOrderForest I f c ≃ₜ RigidWellOrderForest I f c) {x y} :
    e x ≤ e y ↔ x ≤ y := by
  rw [← specializes_iff_le, ← specializes_iff_le]
  exact e.isInducing.specializes_iff

private def oneChain (x : RigidWellOrderForest I f c) : Prop :=
  ∀ y z, x ≤ y → x ≤ z → y ≤ z ∨ z ≤ y

private def above (x : RigidWellOrderForest I f c) : Prop := ∃ y, ∀ z, x ≤ z → z ≤ y

private theorem chain_map (e : RigidWellOrderForest I f c ≃ₜ RigidWellOrderForest I f c)
    {x} (h : oneChain x) :
    oneChain (e x) := by
  intro y z
  obtain ⟨a, rfl⟩ := e.surjective y
  obtain ⟨b, rfl⟩ := e.surjective z
  simp only [order]
  exact h a b

private theorem above_map (e : RigidWellOrderForest I f c ≃ₜ RigidWellOrderForest I f c)
    {x} (h : above x) :
    above (e x) := by
  obtain ⟨y, hy⟩ := h
  refine ⟨e y, fun z ↦ ?_⟩
  obtain ⟨a, rfl⟩ := e.surjective z
  simpa only [order] using (show e x ≤ e a → e a ≤ e y by
    simp only [order]
    exact hy a)

private theorem node_chain (x : UpperSetSigma I) :
    oneChain (node x : RigidWellOrderForest I f c) := by
  rintro (a | b | y) (d | g | z) h k <;> try exact False.elim h
  all_goals try exact False.elim k
  change x.idx = y.idx ∧ y.el.val ≤ x.el.val at h
  change x.idx = z.idx ∧ z.el.val ≤ x.el.val at k
  have he := h.1.symm.trans k.1
  exact (le_total z.el.val y.el.val).imp (fun l ↦ ⟨he, l⟩) (fun l ↦ ⟨he.symm, l⟩)

private theorem node_above [WellFoundedLT I] (x : UpperSetSigma I) :
    above (node x : RigidWellOrderForest I f c) := by
  let u := wellFounded_lt.min (Set.univ : Set I) ⟨x.idx, trivial⟩
  have hm (i : I) : u ≤ i := le_of_not_gt (wellFounded_lt.not_lt_min _ (mem_univ i))
  refine ⟨node ⟨x.idx, u, hm _⟩, ?_⟩
  rintro (_ | _ | y) h <;> try exact False.elim h
  change x.idx = y.idx ∧ _ at h
  exact ⟨h.1.symm, hm _⟩

/-- The least point of the block over `i`. -/
def bottomNode (i : I) : UpperSetSigma I := ⟨i, i, le_rfl⟩

private theorem fork_many [Nontrivial I] (h : f = true) (a : Fin 4) :
    ¬oneChain (fork h a : RigidWellOrderForest I f c) := by
  obtain ⟨i, j, hij⟩ := exists_pair_ne I
  intro hin
  rcases hin (node (bottomNode i)) (node (bottomNode j)) trivial trivial with hi | hi
  · exact hij hi.1
  exact hij hi.1.symm

private theorem ray_step (h : c = true) (a : ℕ) :
    oneChain (chain h a : RigidWellOrderForest I f c) := by
  intro x y k l
  change below _ _ at k l
  cases x <;> cases y <;> simp only [below] at k l
  rename_i m _ n
  exact le_total m n

private theorem ray_unbounded (h : c = true) (a : ℕ) :
    ¬above (chain h a : RigidWellOrderForest I f c) := by
  rintro ⟨y, hy⟩
  have := hy _ le_rfl
  cases y with
  | chain _ n =>
    exact (Nat.lt_succ_self n).not_ge (hy (chain h (n+1)) (Nat.le_succ_of_le this))
  | _ => exact this

section Symmetry

variable [WellFoundedLT I] [Nontrivial I]

private theorem preserve_node (e : RigidWellOrderForest I f c ≃ₜ RigidWellOrderForest I f c)
    (x : UpperSetSigma I) :
    ∃ y, e (node x) = node y := by
  have h := chain_map e (node_chain x)
  have k := above_map e (node_above x)
  cases he : e (node x) with
  | node y => exact ⟨y, rfl⟩
  | fork hf a => exact (fork_many hf a (he ▸ h)).elim
  | chain hc n => exact (ray_unbounded hc n (he ▸ k)).elim

omit [WellFoundedLT I] in
private theorem preserve_fork (e : RigidWellOrderForest I f c ≃ₜ RigidWellOrderForest I f c)
    (h : f = true) (a : Fin 4) :
    ∃ b, e (fork h a) = fork h b := by
  have hn : ¬ oneChain (e (fork h a)) := fun h' ↦ fork_many h a
    (by simpa using chain_map e.symm h')
  cases hx : e (fork h a) with
  | fork _ b => exact ⟨b, rfl⟩
  | node y => exact (hn (by rw [hx]; exact node_chain y)).elim
  | chain k n => exact (hn (by rw [hx]; exact ray_step k n)).elim

omit [WellFoundedLT I] in
private theorem fix_fork (e : RigidWellOrderForest I f c ≃ₜ RigidWellOrderForest I f c)
    (h : f = true) (a : Fin 4) :
    e (fork h a) = fork h a := by
  choose g hg using preserve_fork e h
  have rel (u v : Fin 4) : arm (g u) (g v) ↔ arm u v := by
    change (fork h (g u) : RigidWellOrderForest I f c) ≤ fork h (g v) ↔ _
    rw [← hg, ← hg, order]
    rfl
  have inj : Function.Injective g := fun x y hxy ↦ by
    have he := e.injective ((hg x).trans (by rw [hxy, hg]))
    exact (fork.inj he)
  have h01 := inj.ne (show (0 : Fin 4) ≠ 1 by decide)
  have h12 := inj.ne (show (1 : Fin 4) ≠ 2 by decide)
  have h03 := inj.ne (show (0 : Fin 4) ≠ 3 by decide)
  have h13 := inj.ne (show (1 : Fin 4) ≠ 3 by decide)
  have h23 := inj.ne (show (2 : Fin 4) ≠ 3 by decide)
  have h1 := (rel 0 1).mpr (by decide)
  have h2 := (rel 1 2).mpr (by decide)
  have h3 := (rel 0 3).mpr (by decide)
  rw [hg]
  congr 1
  unfold arm at h1 h2 h3
  fin_cases a <;> simp only [Fin.zero_eta, Fin.reduceFinMk] <;> omega

private theorem preserve_ray (e : RigidWellOrderForest I f c ≃ₜ RigidWellOrderForest I f c)
    (h : c = true) (a : ℕ) :
    ∃ b, e (chain h a) = chain h b := by
  have hn : ¬ above (e (chain h a)) := fun h' ↦ ray_unbounded h a
    (by simpa using above_map e.symm h')
  cases hx : e (chain h a) with
  | fork k b =>
    exact (fork_many k b (by rw [← hx]; exact chain_map e (ray_step h a))).elim
  | node y => exact (hn (by rw [hx]; exact node_above y)).elim
  | chain _ n => exact ⟨n, rfl⟩

private theorem ray_le (e : RigidWellOrderForest I f c ≃ₜ RigidWellOrderForest I f c)
    (h : c = true) (a : ℕ) :
    chain h a ≤ e (chain h a) := by
  induction a using Nat.strong_induction_on with
  | ind a ih =>
    obtain ⟨b, hb⟩ := preserve_ray e h a
    rw [hb]
    change a ≤ b
    by_contra! hlt
    have hle := ih b hlt
    conv_lhs at hle => rw [← hb]
    exact hlt.not_ge ((order e).mp hle)

private theorem fixed_node (e : RigidWellOrderForest I f c ≃ₜ RigidWellOrderForest I f c)
    (x : UpperSetSigma I) :
    e (node x) = node x := by
  choose g hg using preserve_node e
  choose r hr using preserve_node e.symm
  have cont : ∀ (k : RigidWellOrderForest I f c ≃ₜ RigidWellOrderForest I f c)
      (p : UpperSetSigma I → UpperSetSigma I),
      (∀ z, k (node z) = node (p z)) → Continuous p := by
    intro k p hk
    refine continuous_def.mpr fun S hs ↦ ?_
    intro i b d hb hbd
    apply (UpperSetSigma.mem_open_iff_le _ _).mpr _ S hs hb
    have he := (order k).mpr
      (show (node ⟨i, d⟩ : RigidWellOrderForest I f c) ≤ node ⟨i, b⟩ from ⟨rfl, hbd⟩)
    rw [hk, hk] at he
    exact he
  let iso : UpperSetSigma I ≃ₜ UpperSetSigma I := {
    toFun := g
    invFun := r
    left_inv := fun z ↦ node.inj (show (node (r (g z)) : RigidWellOrderForest I f c) = node z by
      rw [← hr, ← hg, Homeomorph.symm_apply_apply])
    right_inv := fun z ↦ node.inj (show (node (g (r z)) : RigidWellOrderForest I f c) = node z by
      rw [← hg, ← hr, Homeomorph.apply_symm_apply])
    continuous_toFun := cont e g hg
    continuous_invFun := cont e.symm r hr }
  exact (hg x).trans (congrArg node (UpperSetSigma.homeo_eq_id iso x))

instance : RigidSpace (RigidWellOrderForest I f c) where
  out e := by
    ext x
    cases x with
    | node p => exact fixed_node e p
    | fork h a => exact fix_fork e h a
    | chain h a =>
      refine le_antisymm ?_ (ray_le e h a)
      obtain ⟨b, hb⟩ := preserve_ray e h a
      change e (chain h a) ≤ chain h a
      simpa only [← hb, Homeomorph.symm_apply_apply] using ray_le e.symm h b

end Symmetry

theorem isOpen_cone (x : RigidWellOrderForest I f c) : IsOpen (Ici x) :=
  isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)

theorem isCompact_cone (x : RigidWellOrderForest I f c) : IsCompact (Ici x) := by
  classical
  refine isCompact_iff_finite_subcover.2 fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc self_mem_Ici)
  exact ⟨{i}, fun _ h ↦ mem_iUnion₂.mpr
    ⟨i, Finset.mem_singleton_self _, isOpen_iff_isUpperSet.mp (ho i) h hi⟩⟩

instance : LocallyCompactSpace (RigidWellOrderForest I f c) where
  local_compact_nhds x V h := by
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp h
    exact ⟨Ici x, (isOpen_cone x).mem_nhds self_mem_Ici,
      fun _ hy ↦ hu (isOpen_iff_isUpperSet.mp ho hy hx), isCompact_cone x⟩

instance : PSpace (RigidWellOrderForest I f c) where
  isOpen_of_isGδ S h := by
    obtain ⟨A, ha, rfl⟩ := h.eq_iInter_nat
    exact isOpen_iff_isUpperSet.mpr (isUpperSet_iInter fun n ↦ isOpen_iff_isUpperSet.mp (ha n))

/-- The block over `i`: the set of points of the form `node ⟨i, _⟩`. -/
def block (i : I) : Set (RigidWellOrderForest I f c) := Ici (node (bottomNode i))

theorem mem_block (i : I) (x : UpperSetSigma I) :
    (node x : RigidWellOrderForest I f c) ∈ block i ↔ i = x.idx :=
  ⟨fun h ↦ h.1, by rintro rfl; exact ⟨rfl, x.el.property⟩⟩

theorem block_unique {x : RigidWellOrderForest I f c} {i j : I} (hi : x ∈ block i)
    (hj : x ∈ block j) : i = j := by
  cases x with
  | node z => exact hi.1.trans hj.1.symm
  | _ => exact False.elim hi

theorem block_nonempty (i : I) : (block (f := f) (c := c) i).Nonempty :=
  ⟨_, self_mem_Ici⟩

theorem not_coherentSpace [Infinite I] : ¬CoherentSpace (RigidWellOrderForest I true c) := by
  intro h
  let b : RigidWellOrderForest I true c := fork rfl 2
  let d : RigidWellOrderForest I true c := fork rfl 3
  have hk := h.isCompact_inter _ _ (isCompact_cone b) (IsOpen.isSaturated (isOpen_cone b))
    (isCompact_cone d) (IsOpen.isSaturated (isOpen_cone d))
  have hc : Ici b ∩ Ici d ⊆ ⋃ i, block i := by
    rintro x ⟨hb, hd⟩
    cases x with
    | node p => exact mem_iUnion.mpr ⟨_, (mem_block _ _).mpr rfl⟩
    | chain => exact False.elim hb
    | fork _ a =>
      change arm 2 a at hb
      change arm 3 a at hd
      unfold arm at *
      omega
  obtain ⟨s, hs⟩ := isCompact_iff_finite_subcover.mp hk block (fun _ ↦ isOpen_cone _) hc
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset s
  obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp (hs
    (show node (bottomNode i) ∈ Ici b ∩ Ici d from ⟨trivial, trivial⟩))
  exact hi ((show j = i from (mem_block _ _).mp hm) ▸ hj)

private theorem max_exists [WellFoundedLT I] (S : Set (RigidWellOrderForest I f false))
    (hne : S.Nonempty) :
    ∃ x ∈ S, ∀ y ∈ S, x ≤ y → y = x := by
  by_cases hn : ∃ p, node p ∈ S
  · obtain ⟨p, hp⟩ := hn
    let A := {j : I | ∃ z, node z ∈ S ∧ z.idx = p.idx ∧ z.el.val = j}
    have ha : A.Nonempty := ⟨_, p, hp, rfl, rfl⟩
    obtain ⟨z, hz, he, hv⟩ := wellFounded_lt.min_mem A ha
    refine ⟨node z, hz, ?_⟩
    intro y hy h
    cases y with
    | node q =>
      have hq : q.el.val ∈ A := ⟨q, hy, h.1.symm.trans he, rfl⟩
      refine congrArg node (UpperSetSigma.ext h.1.symm (le_antisymm h.2 ?_))
      rw [hv]
      exact le_of_not_gt (wellFounded_lt.not_lt_min _ hq)
    | _ => exact False.elim h
  have hfin : S.Finite := by
    refine (finite_range (fun p : {_a : Fin 4 // f = true} ↦
      (fork p.property p.val : RigidWellOrderForest I f false))).subset ?_
    rintro x hx
    cases x with
    | fork h a => exact ⟨⟨a, h⟩, rfl⟩
    | chain h => cases h
    | node p => exact (hn ⟨p, hx⟩).elim
  obtain ⟨x, hx, hm⟩ := hfin.exists_maximalFor id S hne
  exact ⟨x, hx, fun _ hy h ↦ le_antisymm (hm hy h) h⟩

instance [WellFoundedLT I] : ScatteredSpace (RigidWellOrderForest I f false) where
  eq_empty_of_preperfect S h := by
    by_contra hn
    obtain ⟨x, hx, hm⟩ := max_exists S (ne_empty_iff_nonempty.mp hn)
    obtain ⟨y, ⟨hy, hys⟩, ne⟩ :=
      accPt_iff_nhds.mp (h _ hx) _ ((isOpen_cone x).mem_nhds self_mem_Ici)
    exact ne (hm y hys hy)

private theorem spec {x y : RigidWellOrderForest I f c} : SpecLE x y ↔ x ≤ y :=
  specLE_iff_specializes.trans specializes_iff_le

instance [WellFoundedLT I] : DSpace (RigidWellOrderForest I f false) where
  t0 := inferInstance
  exists_lub_and_mem_closure S hn hd := by
    obtain ⟨x, hx, hm⟩ := max_exists S hn
    refine ⟨x, ⟨?_, fun y hy ↦ hy x hx⟩, subset_closure hx⟩
    intro z hz
    obtain ⟨y, hy, hxy, hzy⟩ := hd x hx z hz
    exact (hm y hy (spec.mp hxy)) ▸ hzy

instance [WellFoundedLT I] : FixedPointProperty (RigidWellOrderForest I true false) where
  out g hg := by
    let o : RigidWellOrderForest I true false := fork rfl 0
    have ho : o ≤ g o := by
      cases g o with
      | fork => exact Or.inl rfl
      | node => trivial
      | chain h => cases h
    have hstep (n : ℕ) : g^[n] o ≤ g (g^[n] o) := by
      induction n with
      | zero => exact ho
      | succ n ih =>
        rw [Function.iterate_succ_apply']
        exact specializes_iff_le.mp ((specializes_iff_le.mpr ih).map hg)
    obtain ⟨_, ⟨n, rfl⟩, hm⟩ := max_exists (range fun n ↦ g^[n] o) (range_nonempty _)
    exact ⟨_, hm _ ⟨n+1, Function.iterate_succ_apply' _ _ _⟩ (hstep n)⟩

theorem not_dSpace : ¬DSpace (RigidWellOrderForest I f true) := by
  intro h
  let u := fun n : ℕ ↦ (chain rfl n : RigidWellOrderForest I f true)
  have hd : DirectedOn SpecLE (range u) := by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    exact ⟨u (max m n), mem_range_self _, spec.mpr (le_max_left m n),
      spec.mpr (le_max_right m n)⟩
  obtain ⟨x, hx, -⟩ := h.exists_lub_and_mem_closure _ (range_nonempty u) hd
  have hu (n : ℕ) := spec.mp (hx.1 _ (mem_range_self n))
  cases x with
  | chain _ n => exact (Nat.lt_succ_self n).not_ge (hu (n+1))
  | _ => exact hu 0

theorem not_wellFilteredSpace : ¬WellFilteredSpace (RigidWellOrderForest I f true) :=
  fun _ ↦ not_dSpace (I := I) (f := f) dSpace_of_wellFilteredSpace

theorem not_soberSpace : ¬SoberSpace (RigidWellOrderForest I f true) :=
  fun _ ↦ not_wellFilteredSpace (I := I) (f := f) wellFilteredSpace_of_soberSpace

/-- The least point `bottomNode i` of the block over `i`, as a point of the forest. -/
def point (i : I) : RigidWellOrderForest I f c := node (bottomNode i)

theorem point_injective : Function.Injective (point (I := I) (f := f) (c := c)) :=
  fun _ _ h ↦ congrArg UpperSetSigma.idx (node.inj h)

private def code : RigidWellOrderForest I f c → (Fin 4 ⊕ ℕ) ⊕ I × I
  | fork _ a => .inl (.inl a)
  | chain _ n => .inl (.inr n)
  | node x => .inr (x.idx, x.el.val)

private theorem code_injective : Function.Injective (code (I := I) (f := f) (c := c)) := by
  intro x y
  cases x <;> cases y <;> simp only [code, reduceCtorEq, Sum.inl.injEq,
    Sum.inr.injEq, Prod.mk.injEq, fork.injEq, chain.injEq, node.injEq, imp_self,
    and_imp]
  exact fun h k ↦ UpperSetSigma.ext h k

/-- The cardinality of the forest is at least that of the index set. -/
theorem card_le : #I ≤ #(RigidWellOrderForest I f c) :=
  mk_le_of_injective point_injective

/-- A forest over a countable index set is countable. -/
instance [Countable I] : Countable (RigidWellOrderForest I f c) := code_injective.countable

/-- A forest over a countable index set is second countable. -/
instance [Countable I] : SecondCountableTopology (RigidWellOrderForest I f c) := by
  have : BSpace (RigidWellOrderForest I f c) := bSpace_of_alexandrovDiscrete
  have : CSpace (RigidWellOrderForest I f c) := cSpace_of_bSpace
  exact secondCountableTopology_of_countable_of_cSpace

/-- A forest over a countable index set is hereditarily separable. -/
instance [Countable I] : HereditarilySeparableSpace (RigidWellOrderForest I f c) :=
  CompactHausdorff.countable_hereditarilySeparable

/-- A forest over a countable index set has weight at most `𝔠`. -/
instance [Countable I] : WeightAtMostContinuum (RigidWellOrderForest I f c) :=
  CompactHausdorff.secondCountable_weightAtMostContinuum

/-- A forest over a countable index set is countably tight. -/
instance [Countable I] : CountablyTightSpace (RigidWellOrderForest I f c) :=
  CompactHausdorff.sequential_countablyTight

/-- A forest over a countable index set is radial. -/
instance [Countable I] : RadialSpace (RigidWellOrderForest I f c) :=
  CompactHausdorff.frechetUrysohn_radial

/-- A forest is core-compact, being locally compact. -/
instance : CoreCompactSpace (RigidWellOrderForest I f c) :=
  coreCompactSpace_of_locallyCompactSpace

/-- A forest over a countable index set has cardinality below `𝔠`. -/
theorem card_lt_continuum [Countable I] : #(RigidWellOrderForest I f c) < 𝔠 :=
  mk_le_aleph0.trans_lt aleph0_lt_continuum

/-- A forest over a countable index set contains no copy of `βℕ`. -/
theorem not_containsBetaNat [Countable I] : ¬ContainsBetaNat (RigidWellOrderForest I f c) := by
  rintro ⟨u, hu⟩
  have h : 𝔠 ≤ #(RigidWellOrderForest I f c) := by
    rw [← StoneCechNaturals.mk_range_branchUltrafilter]
    exact mk_le_of_injective (hu.injective.comp (Subtype.val_injective))
  exact card_lt_continuum.not_ge h

private abbrev Small := RigidWellOrderForest ℕ true false

private def arms : Set Small := range (fun a : Fin 4 ↦ fork rfl a)

private theorem block_finite (i : ℕ) : (block i : Set Small).Finite := by
  refine (finite_range (fun p : Iic i ↦ (node ⟨i, p⟩ : Small))).subset ?_
  intro x hx
  cases x with
  | node z =>
    obtain ⟨j, p⟩ := z
    obtain rfl := (mem_block _ _).mp hx
    exact ⟨p, rfl⟩
  | _ => exact False.elim hx

private theorem compact_of_arm {S : Set Small} (h : (S ∩ arms).Nonempty) :
    IsCompact S := by
  obtain ⟨_, hx, a, rfl⟩ := h
  have hsub : S ⊆ (S ∩ arms) ∪ Ici (fork rfl a) := by
    intro x hy
    cases x with
    | fork _ j => exact Or.inl ⟨hy, mem_range_self j⟩
    | node p => exact Or.inr trivial
    | chain h => cases h
  classical
  refine isCompact_iff_finite_subcover.2 fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
  have hf : (S ∩ arms).Finite := (finite_range _).subset inter_subset_right
  obtain ⟨s, hs⟩ := isCompact_iff_finite_subcover.mp hf.isCompact U ho
    (inter_subset_left.trans hc)
  refine ⟨insert i s, fun x hh ↦ ?_⟩
  rcases hsub hh with ha | ha
  · obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp (hs ha)
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hm⟩
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, isOpen_iff_isUpperSet.mp (ho i) ha hi⟩


/-- The forest over `ℕ` with the fork but without the chain is hereditarily paracompact. -/
instance : HereditarilyParacompactSpace (RigidWellOrderForest ℕ true false) where
  out S := by
    by_cases h : (S ∩ arms).Nonempty
    · have := isCompact_iff_compactSpace.mp (compact_of_arm h)
      infer_instance
    have piece (x : S) : ∃ i : ℕ, x.val ∈ block i := by
      obtain ⟨x, hx⟩ := x
      cases x with
      | fork _ a => exact (h ⟨_, hx, mem_range_self a⟩).elim
      | chain k => cases k
      | node z => exact ⟨z.idx, (mem_block _ _).mpr rfl⟩
    choose idx hidx using piece
    refine ⟨fun α U ho hc ↦ ?_⟩
    let V (x : S) : Set S := Subtype.val ⁻¹' Ici x.val
    have hv (x : S) : IsOpen (V x) := (isOpen_cone _).preimage continuous_subtypeVal
    refine ⟨S, V, hv,
      eq_univ_of_forall (fun x ↦ mem_iUnion.mpr ⟨x, self_mem_Ici⟩), ?_, ?_⟩
    · intro x
      refine ⟨V x, (hv x).mem_nhds self_mem_Ici, ?_⟩
      refine ((block_finite (idx x)).preimage Subtype.val_injective.injOn).subset ?_
      rintro y ⟨z, hy, hx⟩
      have hi : idx x = idx y := block_unique
        (x := z.val) (mem_Ici.mpr (le_trans (mem_Ici.mp (hidx x)) (mem_Ici.mp hx)))
          (mem_Ici.mpr (le_trans (mem_Ici.mp (hidx y)) (mem_Ici.mp hy)))
      exact hi.symm ▸ hidx y
    intro x
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ a, U a by rw [hc]; trivial)
    obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp (ho i)
    rw [← he] at hi
    refine ⟨i, ?_⟩
    rw [← he]
    exact fun _ hy ↦ isOpen_iff_isUpperSet.mp hw hy hi


/-- If the index set has cardinality `𝔠` then so does the forest. -/
theorem card_eq_continuum (h : #I = 𝔠) : #(RigidWellOrderForest I f c) = 𝔠 := by
  apply le_antisymm
  · refine (mk_le_of_injective (code_injective (I := I) (f := f) (c := c))).trans ?_
    rw [mk_sum, mk_prod]
    simp only [lift_id, h, continuum_mul_self]
    exact (add_le_add (mk_le_aleph0.trans aleph0_le_continuum) le_rfl).trans_eq continuum_add_self
  rw [← h]
  exact card_le

/-- If the index set is an uncountable well-order, the forest with the fork has no countable
dispersion set. -/
theorem not_hasCountableDispersionSet [Uncountable I] [WellFoundedLT I] :
    ¬HasCountableDispersionSet (RigidWellOrderForest I true false) := by
  intro h
  obtain ⟨D, hd, ht⟩ := h.exists_set
  have : Nonempty I := inferInstance
  let i := wellFounded_lt.min (Set.univ : Set I) Set.univ_nonempty
  have hi (j : I) : i ≤ j := le_of_not_gt (wellFounded_lt.not_lt_min _ (mem_univ j))
  let q := fun j : I ↦ (node ⟨j, i, hi j⟩ : RigidWellOrderForest I true false)
  have inj : Function.Injective q := fun _ _ e ↦ congrArg UpperSetSigma.idx (node.inj e)
  have count := ((hd.preimage (point_injective (I := I) (f := true) (c := false))).union
      (hd.preimage inj)).insert i
  obtain ⟨j, hj⟩ := not_forall.mp (fun hs ↦
    Set.not_countable_univ (count.mono (fun x _ ↦ hs x)))
  simp only [mem_insert_iff, mem_union, mem_preimage, not_or] at hj
  have hle : (point j : RigidWellOrderForest I true false) ≤ q j := ⟨rfl, hi j⟩
  let S : Set (RigidWellOrderForest I true false) := {point j, q j}
  have hconn : IsPreconnected S := by
    intro U V hu hv _ hU hV
    have aux (W : Set (RigidWellOrderForest I true false)) (ho : IsOpen W)
        (hn : (S ∩ W).Nonempty) : q j ∈ W := by
      rcases hn with ⟨x, (rfl | hx), hm⟩
      · exact isOpen_iff_isUpperSet.mp ho hle hm
      rwa [mem_singleton_iff.mp hx] at hm
    exact ⟨q j, Or.inr rfl, aux U hu hU, aux V hv hV⟩
  have hs : S ⊆ Dᶜ := insert_subset hj.2.1 (singleton_subset_iff.mpr hj.2.2)
  have he := ht S hs hconn (show point j ∈ S from Or.inl rfl) (show q j ∈ S from Or.inr rfl)
  exact hj.1 (congrArg (fun p : UpperSetSigma I ↦ p.el.val) (node.inj he))

/-- If the index set has cardinality above `𝔠` then the forest has weight above `𝔠`. -/
theorem not_weightAtMostContinuum (h : 𝔠 < #I) :
    ¬WeightAtMostContinuum (RigidWellOrderForest I f c) := by
  intro hw
  obtain ⟨B, hb, hc⟩ := hw.out
  have pick (i : I) : ∃ U ∈ B, (point i : RigidWellOrderForest I f c) ∈ U ∧ U ⊆ block i :=
    hb.exists_subset_of_mem_open (self_mem_Ici (a := point i)) (isOpen_cone _)
  choose g hg hp hs using pick
  have inj : Function.Injective (fun i ↦ (⟨g i, hg i⟩ : B)) := by
    intro i j h
    have he : g i = g j := congrArg Subtype.val h
    exact block_unique (x := point i) self_mem_Ici (hs j (he ▸ hp i))
  exact (h.trans_le ((mk_le_of_injective inj).trans hc)).false

/-- A forest over an uncountable index set does not satisfy the countable chain condition: the
blocks are disjoint nonempty open sets. -/
theorem not_countableChainCondition [Uncountable I] :
    ¬(∀ S : Set (Set (RigidWellOrderForest I f c)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro h
  have hc := h (range block) (by
    rintro _ ⟨i, rfl⟩
    exact ⟨isOpen_cone _, block_nonempty i⟩) (by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ he
    exact disjoint_left.mpr fun _ hi hj ↦ he (congrArg _ (block_unique hi hj)))
  have inj : Function.Injective (block (I := I) (f := f) (c := c)) := by
    intro i j he
    obtain ⟨x, hx⟩ := block_nonempty (f := f) (c := c) i
    exact block_unique hx (he ▸ hx)
  have ht : Countable (range (block (I := I) (f := f) (c := c))) := hc
  have : Countable I := Function.Injective.countable
    (f := fun i : I ↦ (⟨block i, mem_range_self _⟩ : range (block (f := f) (c := c))))
    (fun _ _ he ↦ inj (congrArg Subtype.val he))
  exact Set.not_countable_univ (Set.to_countable (Set.univ : Set I))

/-- The index of the block containing a point of a forest without fork (an arbitrary index for
points of the chain). -/
noncomputable def index [Nonempty I] : RigidWellOrderForest I false c → I
  | fork h _ => by cases h
  | chain .. => Classical.choice inferInstance
  | node x => x.idx

theorem index_const [Nonempty I] {x y : RigidWellOrderForest I false c} (h : x ≤ y) :
    index x = index y := by
  cases x with
  | fork hf => cases hf
  | chain =>
    cases y with
    | chain => rfl
    | _ => exact False.elim h
  | node =>
    cases y with
    | node => exact h.1
    | _ => exact False.elim h

/-- A forest without fork over an uncountable index set is not Lindelöf: the fibres of `index`
form an uncountable open partition. -/
theorem not_lindelofSpace [Uncountable I] : ¬LindelofSpace (RigidWellOrderForest I false c) := by
  intro _
  let U (i : I) := {z : RigidWellOrderForest I false c | index z = i}
  have ho (i) : IsOpen (U i) :=
    isOpen_iff_isUpperSet.mpr fun _ _ h hx ↦ (index_const h).symm.trans hx
  obtain ⟨s, hs, h⟩ := isLindelof_univ.elim_countable_subcover U ho
    (fun x _ ↦ mem_iUnion.mpr ⟨index x, rfl⟩)
  apply Set.not_countable_univ (α := I)
  refine hs.mono fun i _ ↦ ?_
  obtain ⟨j, hj, he⟩ := mem_iUnion₂.mp (h (mem_univ (point i)))
  exact (show i = j from he).symm ▸ hj

/-- A forest with neither fork nor chain over an uncountable index set is not separable. -/
theorem not_separableSpace [Uncountable I] :
    ¬SeparableSpace (RigidWellOrderForest I false false) := by
  intro _
  obtain ⟨s, hs, hd⟩ := exists_countable_dense (RigidWellOrderForest I false false)
  apply Set.not_countable_univ (α := I)
  refine (hs.image index).mono fun i _ ↦ ?_
  obtain ⟨x, hx, hs⟩ := hd.inter_open_nonempty (block i) (isOpen_cone _) (block_nonempty i)
  exact ⟨x, hs, (index_const (x := point i) hx).symm⟩

/-- A forest with neither fork nor chain over an infinite index set is not limit point
compact. -/
theorem not_limitPointCompact [Infinite I] :
    ¬(∀ s : Set (RigidWellOrderForest I false false), s.Infinite →
      ∃ x, AccPt x (𝓟 s)) := by
  intro h
  obtain ⟨x, hx⟩ := h (range point) (Set.infinite_range_of_injective point_injective)
  obtain ⟨_, ⟨hy, ⟨i, rfl⟩⟩, he⟩ :=
    accPt_iff_nhds.mp hx _ ((isOpen_cone x).mem_nhds self_mem_Ici)
  apply he
  cases x with
  | node z =>
    have hle : i ≤ z.el.val := hy.2
    exact congrArg node (UpperSetSigma.ext hy.1.symm
      (le_antisymm hle (z.el.property.trans_eq hy.1)))
  | fork h => cases h
  | chain h => cases h

/-- A forest with neither fork nor chain over an infinite index set is not pseudocompact. -/
theorem not_pseudocompactSpace [Infinite I] :
    ¬PseudocompactSpace (RigidWellOrderForest I false false) := by
  intro h
  have : Nonempty I := inferInstance
  let e := Infinite.natEmbedding I
  let r := Function.invFun e
  let g : RigidWellOrderForest I false false → ℝ := fun x ↦ (r (index x) : ℝ)
  have hg : Continuous g := by
    refine continuous_def.mpr fun U _ ↦ isOpen_iff_isUpperSet.mpr ?_
    intro x y hxy hx
    change (r (index y) : ℝ) ∈ U
    rw [← index_const hxy]
    exact hx
  obtain ⟨b, hb⟩ := (h.bddAbove_and_bddBelow_range ⟨g, hg⟩).1
  obtain ⟨n, hn⟩ := exists_nat_gt b
  have he := hb (mem_range_self (point (e n)))
  change (r (e n) : ℝ) ≤ b at he
  rw [show r (e n) = n from Function.leftInverse_invFun e.injective n] at he
  exact hn.not_ge he

/-- A forest with neither fork nor chain over an uncountable index set is not hereditarily
separable. -/
theorem not_hereditarilySeparableSpace [Uncountable I] :
    ¬HereditarilySeparableSpace (RigidWellOrderForest I false false) := by
  intro h
  have := h.out Set.univ
  let e := Homeomorph.Set.univ (RigidWellOrderForest I false false)
  exact not_separableSpace (e.surjective.denseRange.separableSpace e.continuous)

/-- A forest with a chain and no fork over an uncountable index set is not hereditarily
Lindelöf. -/
theorem not_hereditarilyLindelofSpace [Uncountable I] :
    ¬HereditarilyLindelofSpace (RigidWellOrderForest I false true) :=
  fun _ ↦ not_lindelofSpace (I := I) (c := true) inferInstance

end RigidWellOrderForest

end TopologyByExample
