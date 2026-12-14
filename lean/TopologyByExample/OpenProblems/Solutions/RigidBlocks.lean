/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.CuratedPruningPass2Spaces
import TopologyByExample.Spaces.StoneCechNaturals
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.SigmaLocallyFiniteBase

/-!
# Rigid Alexandrov spaces assembled from initial segments

Use the disjoint family of reversed initial segments of a well-order.
Each block is rigid and determines its index. An optional four-point fork
below all blocks gives two compact saturated sets with noncompact intersection.
An optional separate copy of the natural numbers in increasing order gives
a directed set without upper bound. These three parts are recognized by the
order on principal neighborhoods.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample.OpenProblems.Solutions.RigidBlocks

open FrontierMined

open Topology.IsUpperSet

private inductive Forest (I : Type) [LinearOrder I] (f c : Bool)
  | fork (hf : f = true) (a : Fin 4)
  | chain (hc : c = true) (n : ℕ)
  | node (x : UpperSetSigma I)

open Forest

variable {I : Type} [LinearOrder I] {f c : Bool}

private def arm (a b : Fin 4) : Prop :=
  a = 0 ∨ a = b ∨ (a = 1 ∧ b = 2)

private instance (a b : Fin 4) : Decidable (arm a b) := by unfold arm; infer_instance

private def below : Forest I f c → Forest I f c → Prop
  | fork _ a, fork _ b => arm a b
  | fork .., node _ => True
  | chain _ m, chain _ n => m ≤ n
  | node x, node y => x.idx = y.idx ∧ y.el.val ≤ x.el.val
  | _, _ => False

private instance : PartialOrder (Forest I f c) where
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

private instance : TopologicalSpace (Forest I f c) := Topology.upperSet _
private instance : Topology.IsUpperSet (Forest I f c) := ⟨rfl⟩

private theorem order (e : Forest I f c ≃ₜ Forest I f c) {x y} :
    e x ≤ e y ↔ x ≤ y := by
  rw [← specializes_iff_le, ← specializes_iff_le]
  exact e.isInducing.specializes_iff

private def oneChain (x : Forest I f c) : Prop :=
  ∀ y z, x ≤ y → x ≤ z → y ≤ z ∨ z ≤ y

private def above (x : Forest I f c) : Prop := ∃ y, ∀ z, x ≤ z → z ≤ y

private theorem chain_map (e : Forest I f c ≃ₜ Forest I f c) {x} (h : oneChain x) :
    oneChain (e x) := by
  intro y z
  obtain ⟨a, rfl⟩ := e.surjective y
  obtain ⟨b, rfl⟩ := e.surjective z
  simp only [order]
  exact h a b

private theorem above_map (e : Forest I f c ≃ₜ Forest I f c) {x} (h : above x) :
    above (e x) := by
  obtain ⟨y, hy⟩ := h
  refine ⟨e y, fun z ↦ ?_⟩
  obtain ⟨a, rfl⟩ := e.surjective z
  simpa only [order] using (show e x ≤ e a → e a ≤ e y by
    simp only [order]
    exact hy a)

private theorem node_chain (x : UpperSetSigma I) : oneChain (node x : Forest I f c) := by
  rintro (a | b | y) (d | g | z) h k <;> try exact False.elim h
  all_goals try exact False.elim k
  change x.idx = y.idx ∧ y.el.val ≤ x.el.val at h
  change x.idx = z.idx ∧ z.el.val ≤ x.el.val at k
  have he := h.1.symm.trans k.1
  exact (le_total z.el.val y.el.val).imp (fun l ↦ ⟨he, l⟩) (fun l ↦ ⟨he.symm, l⟩)

private theorem node_above [WellFoundedLT I] (x : UpperSetSigma I) :
    above (node x : Forest I f c) := by
  let u := wellFounded_lt.min (Set.univ : Set I) ⟨x.idx, trivial⟩
  have hm (i : I) : u ≤ i := le_of_not_gt (wellFounded_lt.not_lt_min _ (mem_univ i))
  refine ⟨node ⟨x.idx, u, hm _⟩, ?_⟩
  rintro (_ | _ | y) h <;> try exact False.elim h
  change x.idx = y.idx ∧ _ at h
  exact ⟨h.1.symm, hm _⟩

private def bottomNode (i : I) : UpperSetSigma I := ⟨i, i, le_rfl⟩

private theorem fork_many [Nontrivial I] (h : f = true) (a : Fin 4) :
    ¬oneChain (fork h a : Forest I f c) := by
  obtain ⟨i, j, hij⟩ := exists_pair_ne I
  intro hin
  rcases hin (node (bottomNode i)) (node (bottomNode j)) trivial trivial with hi | hi
  · exact hij hi.1
  exact hij hi.1.symm

private theorem ray_step (h : c = true) (a : ℕ) :
    oneChain (chain h a : Forest I f c) := by
  intro x y k l
  change below _ _ at k l
  cases x <;> cases y <;> simp only [below] at k l
  rename_i m _ n
  exact le_total m n

private theorem ray_unbounded (h : c = true) (a : ℕ) :
    ¬above (chain h a : Forest I f c) := by
  rintro ⟨y, hy⟩
  have := hy _ le_rfl
  cases y with
  | chain _ n =>
    exact (Nat.lt_succ_self n).not_ge (hy (chain h (n+1)) (Nat.le_succ_of_le this))
  | _ => exact this

section Symmetry

variable [WellFoundedLT I] [Nontrivial I]

private theorem preserve_node (e : Forest I f c ≃ₜ Forest I f c) (x : UpperSetSigma I) :
    ∃ y, e (node x) = node y := by
  have h := chain_map e (node_chain x)
  have k := above_map e (node_above x)
  cases he : e (node x) with
  | node y => exact ⟨y, rfl⟩
  | fork hf a => exact (fork_many hf a (he ▸ h)).elim
  | chain hc n => exact (ray_unbounded hc n (he ▸ k)).elim

omit [WellFoundedLT I] in
private theorem preserve_fork (e : Forest I f c ≃ₜ Forest I f c) (h : f = true) (a : Fin 4) :
    ∃ b, e (fork h a) = fork h b := by
  have hn : ¬ oneChain (e (fork h a)) := fun h' ↦ fork_many h a
    (by simpa using chain_map e.symm h')
  cases hx : e (fork h a) with
  | fork _ b => exact ⟨b, rfl⟩
  | node y => exact (hn (by rw [hx]; exact node_chain y)).elim
  | chain k n => exact (hn (by rw [hx]; exact ray_step k n)).elim

omit [WellFoundedLT I] in
private theorem fix_fork (e : Forest I f c ≃ₜ Forest I f c) (h : f = true) (a : Fin 4) :
    e (fork h a) = fork h a := by
  choose g hg using preserve_fork e h
  have rel (u v : Fin 4) : arm (g u) (g v) ↔ arm u v := by
    change (fork h (g u) : Forest I f c) ≤ fork h (g v) ↔ _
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

private theorem preserve_ray (e : Forest I f c ≃ₜ Forest I f c) (h : c = true) (a : ℕ) :
    ∃ b, e (chain h a) = chain h b := by
  have hn : ¬ above (e (chain h a)) := fun h' ↦ ray_unbounded h a
    (by simpa using above_map e.symm h')
  cases hx : e (chain h a) with
  | fork k b =>
    exact (fork_many k b (by rw [← hx]; exact chain_map e (ray_step h a))).elim
  | node y => exact (hn (by rw [hx]; exact node_above y)).elim
  | chain _ n => exact ⟨n, rfl⟩

private theorem ray_le (e : Forest I f c ≃ₜ Forest I f c) (h : c = true) (a : ℕ) :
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

private theorem fixed_node (e : Forest I f c ≃ₜ Forest I f c) (x : UpperSetSigma I) :
    e (node x) = node x := by
  choose g hg using preserve_node e
  choose r hr using preserve_node e.symm
  have cont : ∀ (k : Forest I f c ≃ₜ Forest I f c) (p : UpperSetSigma I → UpperSetSigma I),
      (∀ z, k (node z) = node (p z)) → Continuous p := by
    intro k p hk
    refine continuous_def.mpr fun S hs ↦ ?_
    intro i b d hb hbd
    apply (UpperSetSigma.mem_open_iff_le _ _).mpr _ S hs hb
    have he := (order k).mpr
      (show (node ⟨i, d⟩ : Forest I f c) ≤ node ⟨i, b⟩ from ⟨rfl, hbd⟩)
    rw [hk, hk] at he
    exact he
  let iso : UpperSetSigma I ≃ₜ UpperSetSigma I := {
    toFun := g
    invFun := r
    left_inv := fun z ↦ node.inj (show (node (r (g z)) : Forest I f c) = node z by
      rw [← hr, ← hg, Homeomorph.symm_apply_apply])
    right_inv := fun z ↦ node.inj (show (node (g (r z)) : Forest I f c) = node z by
      rw [← hg, ← hr, Homeomorph.apply_symm_apply])
    continuous_toFun := cont e g hg
    continuous_invFun := cont e.symm r hr }
  exact (hg x).trans (congrArg node (UpperSetSigma.homeo_eq_id iso x))

private instance : RigidSpace (Forest I f c) where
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

private theorem cone_open (x : Forest I f c) : IsOpen (Ici x) :=
  isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)

private theorem cone_compact (x : Forest I f c) : IsCompact (Ici x) := by
  classical
  refine isCompact_iff_finite_subcover.2 fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc self_mem_Ici)
  exact ⟨{i}, fun _ h ↦ mem_iUnion₂.mpr
    ⟨i, Finset.mem_singleton_self _, isOpen_iff_isUpperSet.mp (ho i) h hi⟩⟩

private instance : LocallyCompactSpace (Forest I f c) where
  local_compact_nhds x V h := by
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp h
    exact ⟨Ici x, (cone_open x).mem_nhds self_mem_Ici,
      fun _ hy ↦ hu (isOpen_iff_isUpperSet.mp ho hy hx), cone_compact x⟩

private instance : PSpace (Forest I f c) where
  isOpen_of_isGδ S h := by
    obtain ⟨A, ha, rfl⟩ := h.eq_iInter_nat
    exact isOpen_iff_isUpperSet.mpr (isUpperSet_iInter fun n ↦ isOpen_iff_isUpperSet.mp (ha n))

private def block (i : I) : Set (Forest I f c) := Ici (node (bottomNode i))

private theorem mem_block (i : I) (x : UpperSetSigma I) :
    (node x : Forest I f c) ∈ block i ↔ i = x.idx :=
  ⟨fun h ↦ h.1, by rintro rfl; exact ⟨rfl, x.el.property⟩⟩

private theorem block_unique {x : Forest I f c} {i j : I} (hi : x ∈ block i)
    (hj : x ∈ block j) : i = j := by
  cases x with
  | node z => exact hi.1.trans hj.1.symm
  | _ => exact False.elim hi

private theorem block_ne (i : I) : (block (f := f) (c := c) i).Nonempty :=
  ⟨_, self_mem_Ici⟩

private theorem incoherent [Infinite I] : ¬CoherentSpace (Forest I true c) := by
  intro h
  let b : Forest I true c := fork rfl 2
  let d : Forest I true c := fork rfl 3
  have hk := h.isCompact_inter _ _ (cone_compact b) (IsOpen.isSaturated (cone_open b))
    (cone_compact d) (IsOpen.isSaturated (cone_open d))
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
  obtain ⟨s, hs⟩ := isCompact_iff_finite_subcover.mp hk block (fun _ ↦ cone_open _) hc
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset s
  obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp (hs
    (show node (bottomNode i) ∈ Ici b ∩ Ici d from ⟨trivial, trivial⟩))
  exact hi ((show j = i from (mem_block _ _).mp hm) ▸ hj)

private theorem max_exists [WellFoundedLT I] (S : Set (Forest I f false)) (hne : S.Nonempty) :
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
      (fork p.property p.val : Forest I f false))).subset ?_
    rintro x hx
    cases x with
    | fork h a => exact ⟨⟨a, h⟩, rfl⟩
    | chain h => cases h
    | node p => exact (hn ⟨p, hx⟩).elim
  obtain ⟨x, hx, hm⟩ := hfin.exists_maximalFor id S hne
  exact ⟨x, hx, fun _ hy h ↦ le_antisymm (hm hy h) h⟩

private instance [WellFoundedLT I] : ScatteredSpace (Forest I f false) where
  eq_empty_of_preperfect S h := by
    by_contra hn
    obtain ⟨x, hx, hm⟩ := max_exists S (ne_empty_iff_nonempty.mp hn)
    obtain ⟨y, ⟨hy, hys⟩, ne⟩ :=
      accPt_iff_nhds.mp (h _ hx) _ ((cone_open x).mem_nhds self_mem_Ici)
    exact ne (hm y hys hy)

private theorem spec {x y : Forest I f c} : SpecLE x y ↔ x ≤ y :=
  specLE_iff_specializes.trans specializes_iff_le

private instance [WellFoundedLT I] : DSpace (Forest I f false) where
  t0 := inferInstance
  exists_lub_and_mem_closure S hn hd := by
    obtain ⟨x, hx, hm⟩ := max_exists S hn
    refine ⟨x, ⟨?_, fun y hy ↦ hy x hx⟩, subset_closure hx⟩
    intro z hz
    obtain ⟨y, hy, hxy, hzy⟩ := hd x hx z hz
    exact (hm y hy (spec.mp hxy)) ▸ hzy

private instance [WellFoundedLT I] : FixedPointProperty (Forest I true false) where
  out g hg := by
    let o : Forest I true false := fork rfl 0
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

private theorem not_d : ¬DSpace (Forest I f true) := by
  intro h
  let u := fun n : ℕ ↦ (chain rfl n : Forest I f true)
  have hd : DirectedOn SpecLE (range u) := by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    exact ⟨u (max m n), mem_range_self _, spec.mpr (le_max_left m n), spec.mpr (le_max_right m n)⟩
  obtain ⟨x, hx, -⟩ := h.exists_lub_and_mem_closure _ (range_nonempty u) hd
  have hu (n : ℕ) := spec.mp (hx.1 _ (mem_range_self n))
  cases x with
  | chain _ n => exact (Nat.lt_succ_self n).not_ge (hu (n+1))
  | _ => exact hu 0

private theorem not_well : ¬WellFilteredSpace (Forest I f true) :=
  fun _ ↦ not_d (I := I) (f := f) dSpace_of_wellFilteredSpace

private theorem not_sober : ¬SoberSpace (Forest I f true) :=
  fun _ ↦ not_well (I := I) (f := f) wellFilteredSpace_of_soberSpace

private def point (i : I) : Forest I f c := node (bottomNode i)

private theorem point_inj : Function.Injective (point (I := I) (f := f) (c := c)) :=
  fun _ _ h ↦ congrArg UpperSetSigma.idx (node.inj h)

private def code : Forest I f c → (Fin 4 ⊕ ℕ) ⊕ I × I
  | fork _ a => .inl (.inl a)
  | chain _ n => .inl (.inr n)
  | node x => .inr (x.idx, x.el.val)

private theorem code_inj : Function.Injective (code (I := I) (f := f) (c := c)) := by
  intro x y
  cases x <;> cases y <;> simp only [code, reduceCtorEq, Sum.inl.injEq,
    Sum.inr.injEq, Prod.mk.injEq, fork.injEq, chain.injEq, node.injEq, imp_self,
    and_imp]
  exact fun h k ↦ UpperSetSigma.ext h k

private abbrev Small := Forest ℕ true false

private instance : Countable Small := code_inj.countable

private instance : SecondCountableTopology Small := by
  have : BSpace Small := bSpace_of_alexandrovDiscrete
  have : CSpace Small := cSpace_of_bSpace
  exact secondCountableTopology_of_countable_of_cSpace

private instance : HereditarilySeparableSpace Small :=
  CompactHausdorff.countable_hereditarilySeparable
private instance : WeightAtMostContinuum Small :=
  CompactHausdorff.secondCountable_weightAtMostContinuum
private instance : CountablyTightSpace Small := CompactHausdorff.sequential_countablyTight
private instance : RadialSpace Small := CompactHausdorff.frechetUrysohn_radial
private instance : CoreCompactSpace Small := coreCompactSpace_of_locallyCompactSpace

private theorem small_lt : #Small < 𝔠 := mk_le_aleph0.trans_lt aleph0_lt_continuum

private theorem no_beta : ¬ContainsBetaNat Small := by
  rintro ⟨u, hu⟩
  have h : 𝔠 ≤ #Small := by
    rw [← StoneCechNaturals.mk_range_branchUltrafilter]
    exact mk_le_of_injective (hu.injective.comp (Subtype.val_injective))
  exact small_lt.not_ge h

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

private instance : HereditarilyParacompactSpace Small where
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
    have hv (x : S) : IsOpen (V x) := (cone_open _).preimage continuous_subtypeVal
    refine ⟨S, V, hv, eq_univ_of_forall (fun x ↦ mem_iUnion.mpr ⟨x, self_mem_Ici⟩), ?_, ?_⟩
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

private structure Line where
  val : ℝ

open scoped Classical in
private noncomputable instance : LinearOrder Line := linearOrderOfSTO WellOrderingRel

private instance : WellFoundedLT Line :=
  ⟨(IsWellOrder.wf (α := Line) (r := WellOrderingRel)).apply⟩

private def lineEquiv : Line ≃ ℝ := ⟨Line.val, Line.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
private instance : Uncountable Line := by
  rw [uncountable_iff_not_countable, ← mk_le_aleph0_iff, mk_congr lineEquiv, mk_real]
  exact aleph0_lt_continuum.not_ge

private abbrev Middle := Forest Line true false

private theorem middle_card : #Middle = 𝔠 := by
  have h : #Line = 𝔠 := (mk_congr lineEquiv).trans mk_real
  apply le_antisymm
  · refine (mk_le_of_injective (code_inj (I := Line) (f := true) (c := false))).trans ?_
    rw [mk_sum, mk_prod]
    simp only [lift_id, h, continuum_mul_self]
    exact (add_le_add (mk_le_aleph0.trans aleph0_le_continuum) le_rfl).trans_eq continuum_add_self
  rw [← h]
  exact mk_le_of_injective point_inj

private theorem no_dispersion : ¬HasCountableDispersionSet Middle := by
  intro h
  obtain ⟨D, hd, ht⟩ := h.exists_set
  let i := wellFounded_lt.min (Set.univ : Set Line) ⟨⟨0⟩, trivial⟩
  have hi (j : Line) : i ≤ j := le_of_not_gt (wellFounded_lt.not_lt_min _ (mem_univ j))
  let q := fun j : Line ↦ (node ⟨j, i, hi j⟩ : Middle)
  have inj : Function.Injective q := fun _ _ e ↦ congrArg UpperSetSigma.idx (node.inj e)
  have count := ((hd.preimage (point_inj (I := Line) (f := true) (c := false))).union
      (hd.preimage inj)).insert i
  obtain ⟨j, hj⟩ := not_forall.mp (fun hs ↦
    Set.not_countable_univ (count.mono (fun x _ ↦ hs x)))
  simp only [mem_insert_iff, mem_union, mem_preimage, not_or] at hj
  have hle : (point j : Middle) ≤ q j := ⟨rfl, hi j⟩
  let S : Set Middle := {point j, q j}
  have hconn : IsPreconnected S := by
    intro U V hu hv _ hU hV
    have aux (W : Set Middle) (ho : IsOpen W) (hn : (S ∩ W).Nonempty) : q j ∈ W := by
      rcases hn with ⟨x, (rfl | hx), hm⟩
      · exact isOpen_iff_isUpperSet.mp ho hle hm
      rwa [mem_singleton_iff.mp hx] at hm
    exact ⟨q j, Or.inr rfl, aux U hu hU, aux V hv hV⟩
  have hs : S ⊆ Dᶜ := insert_subset hj.2.1 (singleton_subset_iff.mpr hj.2.2)
  have he := ht S hs hconn (show point j ∈ S from Or.inl rfl) (show q j ∈ S from Or.inr rfl)
  exact hj.1 (congrArg (fun p : UpperSetSigma Line ↦ p.el.val) (node.inj he))

private abbrev Big := SupercontinuumWellOrder

private instance : Uncountable Big := by
  rw [uncountable_iff_not_countable]
  exact fun _ ↦ (aleph0_le_continuum.trans_lt ((cantor 𝔠).trans
    SupercontinuumWellOrder.card_gt)).not_ge mk_le_aleph0

private abbrev Wide (c : Bool) := Forest Big false c

private theorem size : 2 ^ 𝔠 < #(Wide c) :=
  SupercontinuumWellOrder.card_gt.trans_le (mk_le_of_injective point_inj)

private theorem weight : ¬WeightAtMostContinuum (Wide c) := by
  intro h
  obtain ⟨B, hb, hc⟩ := h.out
  have pick (i : Big) : ∃ U ∈ B, (point i : Wide c) ∈ U ∧ U ⊆ block i :=
    hb.exists_subset_of_mem_open (self_mem_Ici (a := point i)) (cone_open _)
  choose g hg hp hs using pick
  have inj : Function.Injective (fun i ↦ (⟨g i, hg i⟩ : B)) := by
    intro i j h
    have he : g i = g j := congrArg Subtype.val h
    exact block_unique (x := point i) self_mem_Ici (hs j (he ▸ hp i))
  exact ((cantor 𝔠).trans SupercontinuumWellOrder.card_gt).not_ge
    ((mk_le_of_injective inj).trans hc)

private theorem no_ccc :
    ¬(∀ S : Set (Set (Wide c)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro h
  have hc := h (range block) (by
    rintro _ ⟨i, rfl⟩
    exact ⟨cone_open _, block_ne i⟩) (by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ he
    exact disjoint_left.mpr fun _ hi hj ↦ he (congrArg _ (block_unique hi hj)))
  have inj : Function.Injective (block (I := Big) (f := false) (c := c)) := by
    intro i j he
    obtain ⟨x, hx⟩ := block_ne (f := false) (c := c) i
    exact block_unique hx (he ▸ hx)
  have ht : Countable (range (block (I := Big) (f := false) (c := c))) := hc
  have : Countable Big := Function.Injective.countable
    (f := fun i : Big ↦ (⟨block i, mem_range_self _⟩ : range (block (f := false) (c := c))))
    (fun _ _ he ↦ inj (congrArg Subtype.val he))
  exact Set.not_countable_univ (Set.to_countable (Set.univ : Set Big))

private noncomputable def index [Nonempty I] : Forest I false c → I
  | fork h _ => by cases h
  | chain .. => Classical.choice inferInstance
  | node x => x.idx

private theorem index_const [Nonempty I] {x y : Forest I false c} (h : x ≤ y) :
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

private theorem no_lindelof : ¬LindelofSpace (Wide c) := by
  intro _
  let U (i : Big) := {z : Wide c | index z = i}
  have ho (i) : IsOpen (U i) :=
    isOpen_iff_isUpperSet.mpr fun _ _ h hx ↦ (index_const h).symm.trans hx
  obtain ⟨s, hs, h⟩ := isLindelof_univ.elim_countable_subcover U ho
    (fun x _ ↦ mem_iUnion.mpr ⟨index x, rfl⟩)
  apply Set.not_countable_univ (α := Big)
  refine hs.mono fun i _ ↦ ?_
  obtain ⟨j, hj, he⟩ := mem_iUnion₂.mp (h (mem_univ (point i)))
  exact (show i = j from he).symm ▸ hj

private theorem nonsep : ¬SeparableSpace (Wide false) := by
  intro _
  obtain ⟨s, hs, hd⟩ := exists_countable_dense (Wide false)
  apply Set.not_countable_univ (α := Big)
  refine (hs.image index).mono fun i _ ↦ ?_
  obtain ⟨x, hx, hs⟩ := hd.inter_open_nonempty (block i) (cone_open _) (block_ne i)
  exact ⟨x, hs, (index_const (x := point i) hx).symm⟩

private theorem no_acc :
    ¬(∀ s : Set (Wide false), s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  obtain ⟨x, hx⟩ := h (range point) (Set.infinite_range_of_injective point_inj)
  obtain ⟨_, ⟨hy, ⟨i, rfl⟩⟩, he⟩ := accPt_iff_nhds.mp hx _ ((cone_open x).mem_nhds self_mem_Ici)
  apply he
  cases x with
  | node z =>
    have hle : i ≤ z.el.val := hy.2
    exact congrArg node (UpperSetSigma.ext hy.1.symm
      (le_antisymm hle (z.el.property.trans_eq hy.1)))
  | fork h => cases h
  | chain h => cases h

private theorem no_pseudo : ¬PseudocompactSpace (Wide false) := by
  intro h
  let e := Infinite.natEmbedding Big
  let r := Function.invFun e
  let g : Wide false → ℝ := fun x ↦ (r (index x) : ℝ)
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

private theorem no_hered : ¬HereditarilySeparableSpace (Wide false) := by
  intro h
  have := h.out Set.univ
  let e := Homeomorph.Set.univ (Wide false)
  exact nonsep (e.surjective.denseRange.separableSpace e.continuous)

private theorem no_hered_lindelof : ¬HereditarilyLindelofSpace (Wide true) :=
  fun _ ↦ no_lindelof (c := true) inferInstance

public section

/-- TBE-OP-7766. Alexandrov, rigid, not coherent. -/
theorem op7766 : Curated100Frontier7766 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-7785. Locally compact, rigid, not coherent. -/
theorem op7785 : Curated100Frontier7785 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-8044. $d$-space, rigid, not coherent. -/
theorem op8044 : Curated100Frontier8044 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-8060. Fixed-point property, rigid, not coherent. -/
theorem op8060 : Curated100Frontier8060 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-8714. Rigid, scattered, not coherent. -/
theorem op8714 : Curated100Frontier8714 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-8732. Rigid, not coherent, contains no copy of $\beta\mathbb{N}$. -/
theorem op8732 : Curated100Frontier8732 :=
  ⟨Small, inferInstance, inferInstance, incoherent, no_beta⟩

/-- TBE-OP-9257. Rigid, second countable, not coherent. -/
theorem op9257 : Curated100Frontier9257 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9287. Countable tightness, rigid, not coherent. -/
theorem op9287 : Curated100Frontier9287 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9440. First countable, rigid, not coherent. -/
theorem op9440 : Curated100Frontier9440 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9534. Countable, rigid, not coherent. -/
theorem op9534 : Curated100Frontier9534 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9631. Rigid, has a σ-locally finite base, not coherent. -/
theorem op9631 : Curated100Frontier9631 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9663. Rigid, sequential, not coherent. -/
theorem op9663 : Curated100Frontier9663 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9716. Fréchet–Urysohn, rigid, not coherent. -/
theorem op9716 : Curated100Frontier9716 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9882. Radial, rigid, not coherent. -/
theorem op9882 : Curated100Frontier9882 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10204. Cardinality at most $2^{\mathfrak{c}}$, rigid, not coherent. -/
theorem op10204 : Curated100Frontier10204 :=
  ⟨Small, inferInstance, (small_lt.trans (cantor _)).le, inferInstance, incoherent⟩

/-- TBE-OP-10299. Cardinality less than $\mathfrak{c}$, rigid, not coherent. -/
theorem op10299 : Curated100Frontier10299 :=
  ⟨Small, inferInstance, small_lt, inferInstance, incoherent⟩

/-- TBE-OP-10455. Hereditarily paracompact, rigid, not coherent. -/
theorem op10455 : Curated100Frontier10455 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10496. Hereditarily separable, rigid, not coherent. -/
theorem op10496 : Curated100Frontier10496 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10624. Has a countable dispersion set, rigid, not coherent. -/
theorem op10624 : Curated100Frontier10624 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10693. Hereditarily Lindelöf, rigid, not coherent. -/
theorem op10693 : Curated100Frontier10693 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10694. Rigid, weight at most $\mathfrak{c}$, not coherent. -/
theorem op10694 : Curated100Frontier10694 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10778. Core-compact, rigid, not coherent. -/
theorem op10778 : Curated100Frontier10778 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10884. P-space, rigid, not coherent. -/
theorem op10884 : Curated100Frontier10884 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10920. Alexandrov, hereditarily paracompact, not coherent. -/
theorem op10920 : Curated100Frontier10920 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10952. Cardinality less than $\mathfrak{c}$, hereditarily paracompact, not coherent. -/
theorem op10952 : Curated100Frontier10952 :=
  ⟨Small, inferInstance, small_lt, inferInstance, incoherent⟩

/-- TBE-OP-11032. Countable, hereditarily paracompact, not coherent. -/
theorem op11032 : Curated100Frontier11032 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-11034. Hereditarily paracompact, P-space, not coherent. -/
theorem op11034 : Curated100Frontier11034 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10627. Rigid, not coherent, fails the $d$-space property. -/
theorem op10627 : Curated100Frontier10627 :=
  ⟨Forest ℕ true true, inferInstance, inferInstance, incoherent, not_d⟩

/-- TBE-OP-10695. Rigid, not coherent, not sober. -/
theorem op10695 : Curated100Frontier10695 :=
  ⟨Forest ℕ true true, inferInstance, inferInstance, incoherent, not_sober⟩

/-- TBE-OP-10696. Rigid, not coherent, not well-filtered. -/
theorem op10696 : Curated100Frontier10696 :=
  ⟨Forest ℕ true true, inferInstance, inferInstance, incoherent, not_well⟩

/-- TBE-OP-8748. Rigid, scattered, not separable. -/
theorem op8748 : Curated100Frontier8748 :=
  ⟨Wide false, inferInstance, inferInstance, inferInstance, nonsep⟩

/-- TBE-OP-9499. Rigid, scattered, cardinality exceeding $2^{\mathfrak{c}}$. -/
theorem op9499 : Curated100Frontier9499 :=
  ⟨Wide false, inferInstance, inferInstance, inferInstance, size.not_ge⟩

/-- TBE-OP-10032. Rigid, scattered, weight exceeding $\mathfrak{c}$. -/
theorem op10032 : Curated100Frontier10032 :=
  ⟨Wide false, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10140. Rigid, scattered, not hereditarily separable. -/
theorem op10140 : Curated100Frontier10140 :=
  ⟨Wide false, inferInstance, inferInstance, inferInstance, no_hered⟩

/-- TBE-OP-10777. Rigid, scattered, cardinality at least $\mathfrak{c}$. -/
theorem op10777 : Curated100Frontier10777 :=
  ⟨Wide false, inferInstance, inferInstance, inferInstance, ((cantor _).trans size).not_gt⟩

/-- TBE-OP-10922. Alexandrov, rigid, fails limit point compactness. -/
theorem op10922 : Curated100Frontier10922 :=
  ⟨Wide false, inferInstance, inferInstance, inferInstance, no_acc⟩

/-- TBE-OP-10923. Alexandrov, rigid, not pseudocompact. -/
theorem op10923 : Curated100Frontier10923 :=
  ⟨Wide false, inferInstance, inferInstance, inferInstance, no_pseudo⟩

/-- TBE-OP-11153. Rigid, scattered, fails limit point compactness. -/
theorem op11153 : Curated100Frontier11153 :=
  ⟨Wide false, inferInstance, inferInstance, inferInstance, no_acc⟩

/-- TBE-OP-11155. Rigid, scattered, not pseudocompact. -/
theorem op11155 : Curated100Frontier11155 :=
  ⟨Wide false, inferInstance, inferInstance, inferInstance, no_pseudo⟩

/-- TBE-OP-9597. Rigid, not hereditarily Lindelöf, not well-filtered. -/
theorem op9597 : Curated100Frontier9597 :=
  ⟨Wide true, inferInstance, inferInstance, no_hered_lindelof, not_well⟩

/-- TBE-OP-10135. Rigid, fails the $d$-space property, not hereditarily Lindelöf. -/
theorem op10135 : Curated100Frontier10135 :=
  ⟨Wide true, inferInstance, inferInstance, not_d, no_hered_lindelof⟩

/-- TBE-OP-10243. Rigid, cardinality exceeding $2^{\mathfrak{c}}$, fails the $d$-space property. -/
theorem op10243 : Curated100Frontier10243 :=
  ⟨Wide true, inferInstance, inferInstance, size.not_ge, not_d⟩

/-- TBE-OP-10248. Rigid, fails ccc, fails the $d$-space property. -/
theorem op10248 : Curated100Frontier10248 :=
  ⟨Wide true, inferInstance, inferInstance, no_ccc, not_d⟩

/-- TBE-OP-10255. Rigid, fails the $d$-space property, not Lindelöf. -/
theorem op10255 : Curated100Frontier10255 :=
  ⟨Wide true, inferInstance, inferInstance, not_d, no_lindelof⟩

/-- TBE-OP-10345. Rigid, weight exceeding $\mathfrak{c}$, not well-filtered. -/
theorem op10345 : Curated100Frontier10345 :=
  ⟨Wide true, inferInstance, inferInstance, weight, not_well⟩

/-- TBE-OP-10368. Rigid, cardinality exceeding $2^{\mathfrak{c}}$, not well-filtered. -/
theorem op10368 : Curated100Frontier10368 :=
  ⟨Wide true, inferInstance, inferInstance, size.not_ge, not_well⟩

/-- TBE-OP-10378. Rigid, fails ccc, not well-filtered. -/
theorem op10378 : Curated100Frontier10378 :=
  ⟨Wide true, inferInstance, inferInstance, no_ccc, not_well⟩

/-- TBE-OP-10392. Rigid, not Lindelöf, not well-filtered. -/
theorem op10392 : Curated100Frontier10392 :=
  ⟨Wide true, inferInstance, inferInstance, no_lindelof, not_well⟩

/-- TBE-OP-10692. Rigid, cardinality exceeding $2^{\mathfrak{c}}$, not sober. -/
theorem op10692 : Curated100Frontier10692 :=
  ⟨Wide true, inferInstance, inferInstance, size.not_ge, not_sober⟩

/-- TBE-OP-10701. Rigid, fails ccc, not sober. -/
theorem op10701 : Curated100Frontier10701 :=
  ⟨Wide true, inferInstance, inferInstance, no_ccc, not_sober⟩

/-- TBE-OP-10711. Rigid, fails the $d$-space property, weight exceeding $\mathfrak{c}$. -/
theorem op10711 : Curated100Frontier10711 :=
  ⟨Wide true, inferInstance, inferInstance, not_d, weight⟩

/-- TBE-OP-10372. Rigid, not coherent, without a countable dispersion set. -/
theorem op10372 : Curated100Frontier10372 :=
  ⟨Middle, inferInstance, inferInstance, incoherent, no_dispersion⟩

/-- TBE-OP-10427. Cardinality equal to $\mathfrak{c}$, rigid, not coherent. -/
theorem op10427 : Curated100Frontier10427 :=
  ⟨Middle, inferInstance, middle_card, inferInstance, incoherent⟩

/-- TBE-OP-10919. Alexandrov, cardinality equal to $\mathfrak{c}$, rigid. -/
theorem op10919 : Curated100Frontier10919 :=
  ⟨Middle, inferInstance, inferInstance, middle_card, inferInstance⟩

/-- TBE-OP-10948. Cardinality equal to $\mathfrak{c}$, P-space, rigid. -/
theorem op10948 : Curated100Frontier10948 :=
  ⟨Middle, inferInstance, middle_card, inferInstance, inferInstance⟩

/-- TBE-OP-10949. Cardinality equal to $\mathfrak{c}$, rigid, scattered. -/
theorem op10949 : Curated100Frontier10949 :=
  ⟨Middle, inferInstance, middle_card, inferInstance, inferInstance⟩

end

end TopologyByExample.OpenProblems.Solutions.RigidBlocks
