/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Fin.Tuple.Basic
public import Mathlib.Logic.Encodable.Pi
public import Mathlib.Order.Zorn
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.MetricSpace.PiNat

/-!
# Finite grids of binary strings

A refinement assigns a longer string to each input string in each coordinate.
In particular, boxes sharing a coordinate receive a common refinement there.
Compactness on spaces of tables turns finite monochromatic grids in dimension
$d$ into a simultaneous decision principle. Baire category then gives the
finite grids in dimension $d+1$.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set PiNat

namespace TopologyByExample.ParameterizedHL

/-- The Cantor space used for each coordinate. -/
abbrev Path := ℕ → Bool

/-- A node is identified with its cylinder. A smaller set means a longer string. -/
def Node := {s : Set Path // ∃ (x : Path) (n : ℕ), s = cylinder x n}

deriving instance PartialOrder for Node

/-- A cylinder of length `n` around a given branch. -/
def node (x : Path) (n : ℕ) : Node := ⟨cylinder x n, x, n, rfl⟩

instance : Inhabited Node := ⟨node default 0⟩

/-- The set of paths passing through a node. -/
def cone (s : Node) : Set Path := s.val

theorem cone_mono {s t : Node} (h : s ≤ t) : cone s ⊆ cone t := h

theorem cone_nonempty (s : Node) : (cone s).Nonempty := by
  obtain ⟨x, n, hs⟩ := s.property
  exact ⟨x, show x ∈ s.val from hs.symm ▸ self_mem_cylinder x n⟩

theorem cone_open (s : Node) : IsOpen (cone s) := by
  obtain ⟨x, n, hs⟩ := s.property
  unfold cone
  rw [hs]
  exact isOpen_cylinder (fun _ ↦ Bool) x n

theorem cone_closed (s : Node) : IsClosed (cone s) := by
  obtain ⟨x, n, hs⟩ := s.property
  unfold cone
  rw [hs, cylinder_eq_pi]
  exact isClosed_set_pi fun _ _ ↦ isClosed_singleton

theorem node_le_of_mem {s : Node} {x : Path} (hx : x ∈ cone s) :
    ∃ n, ∀ m ≥ n, node x m ≤ s := by
  obtain ⟨y, n, hs⟩ := s.property
  change x ∈ s.val at hx
  rw [hs] at hx
  refine ⟨n, fun m hm ↦ ?_⟩
  change cylinder x m ⊆ s.val
  rw [hs, ← mem_cylinder_iff_eq.mp hx]
  exact cylinder_anti x hm

theorem exists_node_in_open {U : Set Path} (hU : IsOpen U) {x : Path} (hx : x ∈ U) :
    ∃ n, cylinder x n ⊆ U := by
  obtain ⟨s, ⟨y, n, rfl⟩, hy, hs⟩ :=
    (isTopologicalBasis_cylinders (fun _ ↦ Bool)).exists_subset_of_mem_open hx hU
  exact ⟨n, by rw [mem_cylinder_iff_eq.mp hy]; exact hs⟩

instance : Countable Node := by
  choose x n h using fun s : Node ↦ s.property
  apply Function.Injective.countable (f := fun s ↦ (n s, res (x s) (n s)))
  intro s t he
  apply Subtype.ext
  rw [h s, h t, cylinder_eq_res, cylinder_eq_res]
  obtain ⟨h₁, h₂⟩ := Prod.mk.inj he
  rw [h₂, h₁]

/-- A tuple of nodes, one for each factor. -/
abbrev Box (d : ℕ) := Fin d → Node

/-- A choice of one extension for each input node in each factor. -/
structure Refinement (d : ℕ) where
  /-- The coordinate maps. -/
  act : Fin d → Node → Node
  /-- Each map refines its input. -/
  le : ∀ j s, act j s ≤ s

variable {d : ℕ} {D : Type} {J : Type*}

/-- Refine a whole box coordinatewise. -/
def Refinement.run (φ : Refinement d) (u : Box d) : Box d := fun j ↦ φ.act j (u j)

theorem Refinement.run_le (φ : Refinement d) (u : Box d) : φ.run u ≤ u :=
  fun j ↦ φ.le j _

/-- The identity refinement. -/
def idle (d : ℕ) : Refinement d := ⟨fun _ s ↦ s, fun _ _ ↦ le_rfl⟩

/-- Compose two refinements. -/
def Refinement.comp (φ ψ : Refinement d) : Refinement d :=
  ⟨fun j s ↦ φ.act j (ψ.act j s), fun j s ↦ (φ.le j _).trans (ψ.le j s)⟩

/-- The finite grid principle below any prescribed box. -/
def Grid (d : ℕ) (D : Type) : Prop :=
  ∀ (h : Box d → D) (p : Box d), ∃ q ≤ p, ∃ e : D,
    ∀ s : Finset (Box d), (∀ u ∈ s, u ≤ q) →
      ∃ φ : Refinement d, ∀ u ∈ s, h (φ.run u) = e

/-- A box decides the colour of every subbox. -/
def Decides (h : Box d → D) (u : Box d) (e : D) : Prop := ∀ v ≤ u, h v = e

theorem Decides.mono {h : Box d → D} {u v : Box d} {e : D} (hu : Decides h u e)
    (hv : v ≤ u) : Decides h v e := fun w hw ↦ hu w (hw.trans hv)

/-- A colour can be decided below any box. -/
def DecidableOnCones (h : Box d → D) : Prop := ∀ p, ∃ q ≤ p, ∃ e, Decides h q e

/-- A table whose columns are colourings of the boxes. -/
abbrev Table (d : ℕ) (D : Type) (J : Type*) := J × Box d → D

/-- Invariance under simultaneous coordinate refinements. -/
def Stable (K : Set (Table d D J)) : Prop :=
  ∀ H ∈ K, ∀ φ : Refinement d, (fun p ↦ H (p.1, φ.run p.2)) ∈ K

section Compactness

variable [Finite D] [TopologicalSpace D] [DiscreteTopology D]

private theorem compact_grid (hg : Grid d D) (K : Set (Table d D J))
    (hc : IsClosed K) (hne : K.Nonempty) (hi : Stable K) :
    ∃ H ∈ K, ∀ j, DecidableOnCones (fun u ↦ H (j, u)) := by
  classical
  let family := {M : Set (Table d D J) | IsClosed M ∧ M.Nonempty ∧ Stable M}
  have chains : ∀ c ⊆ family, IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ M ∈ family, ∀ L ∈ c, M ⊆ L := by
    intro c hsub hchain hne'
    have : Nonempty c := hne'.coe_sort
    have hdir : IsChain (· ⊇ ·) c := hchain.symm
    refine ⟨⋂₀ c, ⟨isClosed_sInter fun _ h ↦ (hsub h).1, ?_, ?_⟩,
      fun _ h ↦ sInter_subset_of_mem h⟩
    · exact IsCompact.nonempty_sInter_of_directed_nonempty_isCompact_isClosed
        hdir.directedOn (fun _ h ↦ (hsub h).2.1) (fun _ h ↦ (hsub h).1.isCompact)
        (fun _ h ↦ (hsub h).1)
    · intro H hH φ
      exact mem_sInter.mpr fun L hL ↦ (hsub hL).2.2 H (mem_sInter.mp hH L hL) φ
  obtain ⟨M, hMK, hmin⟩ := zorn_superset_nonempty family chains K ⟨hc, hne, hi⟩
  obtain ⟨hclosed, ⟨H, hH⟩, hstable⟩ := hmin.prop
  refine ⟨H, hMK hH, fun j p ↦ ?_⟩
  obtain ⟨q, hq, e, hgrid⟩ := hg (fun u ↦ H (j, u)) p
  let test (u : Set.Iic q) := {F : Table d D J | F (j, u.val) = e}
  have htest (u) : IsClosed (test u) :=
    isClosed_eq (continuous_apply (j, u.val)) continuous_const
  have hmeet : (M ∩ ⋂ u, test u).Nonempty := by
    apply hclosed.isCompact.inter_iInter_nonempty test htest
    intro s
    obtain ⟨φ, hφ⟩ := hgrid (s.image Subtype.val) (by
      intro u hu
      obtain ⟨v, _, rfl⟩ := Finset.mem_image.mp hu
      exact v.property)
    refine ⟨_, hstable _ hH φ, mem_iInter₂.mpr fun u hu ↦ ?_⟩
    exact hφ u (Finset.mem_image_of_mem _ hu)
  have hstable' : Stable (M ∩ ⋂ u, test u) := by
    rintro F ⟨hF, htests⟩ φ
    refine ⟨hstable _ hF φ, mem_iInter.mpr fun u ↦ ?_⟩
    exact mem_iInter.mp htests ⟨φ.run u, (φ.run_le u).trans u.property⟩
  have heq : M ∩ ⋂ u, test u = M :=
    hmin.eq_of_subset ⟨hclosed.inter (isClosed_iInter htest), hmeet, hstable'⟩ inter_subset_left
  have hall : H ∈ M ∩ ⋂ u, test u := heq.symm ▸ hH
  exact ⟨q, hq, e, fun u hu ↦ mem_iInter.mp hall.2 ⟨u, hu⟩⟩

end Compactness

variable {I : Type*} [Nonempty I] [SemilatticeSup I]

/-- A relation on entries can be met simultaneously using one index and
one common refinement, above any prescribed lower bound on the index. -/
def Realises (R : I → J → Box d → D → Prop) (H : Table d D J) : Prop :=
  ∀ (a : I) (s : Finset (J × Box d)), ∃ i ≥ a, ∃ φ : Refinement d,
    ∀ p ∈ s, R i p.1 (φ.run p.2) (H p)

/-- Compactness in the space of all possible tables. The input relation can
specify actual colours or require that a colour be decided on a whole cone. -/
theorem exists_table [Finite D] [Nonempty D] (hg : Grid d D)
    (R : I → J → Box d → D → Prop)
    (hR : ∀ (i : I) (s : Finset (J × Box d)), ∃ φ : Refinement d,
      ∀ p ∈ s, ∃ e, R i p.1 (φ.run p.2) e) :
    ∃ H : Table d D J, Realises R H ∧ ∀ j, DecidableOnCones (fun u ↦ H (j, u)) := by
  classical
  let _ : TopologicalSpace D := ⊥
  have : DiscreteTopology D := ⟨rfl⟩
  let test (a : I × Finset (J × Box d)) :=
    {H : Table d D J | ∃ i ≥ a.1, ∃ φ : Refinement d,
      ∀ p ∈ a.2, R i p.1 (φ.run p.2) (H p)}
  have hc (a) : IsClosed (test a) := by
    let patterns := {f : a.2 → D | ∃ i ≥ a.1, ∃ φ : Refinement d,
      ∀ p : a.2, R i p.val.1 (φ.run p.val.2) (f p)}
    have heq : test a = (fun H : Table d D J ↦ fun p : a.2 ↦ H p.val) ⁻¹' patterns := by
      ext H
      constructor
      · rintro ⟨i, hi, φ, hφ⟩
        exact ⟨i, hi, φ, fun p ↦ hφ _ p.property⟩
      · rintro ⟨i, hi, φ, hφ⟩
        exact ⟨i, hi, φ, fun p hp ↦ hφ ⟨p, hp⟩⟩
    rw [heq]
    exact (Set.toFinite patterns).isClosed.preimage (continuous_pi fun p ↦ continuous_apply p.val)
  have hne (a) : (test a).Nonempty := by
    obtain ⟨φ, hφ⟩ := hR a.1 a.2
    choose! H hH using hφ
    exact ⟨H, a.1, le_rfl, φ, hH⟩
  have hd : Directed (· ⊇ ·) test := by
    intro a b
    refine ⟨(a.1 ⊔ b.1, a.2 ∪ b.2), ?_, ?_⟩
    · rintro H ⟨i, hi, φ, hφ⟩
      exact ⟨i, le_sup_left.trans hi, φ, fun p hp ↦ hφ p (Finset.mem_union_left _ hp)⟩
    · rintro H ⟨i, hi, φ, hφ⟩
      exact ⟨i, le_sup_right.trans hi, φ, fun p hp ↦ hφ p (Finset.mem_union_right _ hp)⟩
  have hstab : Stable (⋂ a, test a) := by
    intro H hH ψ
    refine mem_iInter.mpr fun a ↦ ?_
    let f : J × Box d → J × Box d := fun p ↦ (p.1, ψ.run p.2)
    obtain ⟨i, hi, φ, hφ⟩ := mem_iInter.mp hH (a.1, a.2.image f)
    exact ⟨i, hi, φ.comp ψ, fun p hp ↦ hφ (f p) (Finset.mem_image_of_mem f hp)⟩
  have hmeet := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    test hd hne (fun a ↦ (hc a).isCompact) hc
  obtain ⟨H, hH, hreg⟩ := compact_grid hg _ (isClosed_iInter hc) hmeet hstab
  exact ⟨H, fun a s ↦ mem_iInter.mp hH (a, s), hreg⟩

private theorem dense_cell {α : Type} [Countable α] (cells : α → Set Path)
    (cover : ∀ x, ∃ a, x ∈ cells a) (p : Node) :
    ∃ a, ∃ q ≤ p, ∀ s ≤ q, ∃ x ∈ cone s, x ∈ cells a := by
  have hcover : (⋃ a, closure (cells a)) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨a, ha⟩ := cover x
    exact mem_iUnion.mpr ⟨a, subset_closure ha⟩
  have hden := dense_iUnion_interior_of_closed (fun _ ↦ isClosed_closure) hcover
  obtain ⟨x, hxp, hx⟩ := hden.inter_open_nonempty (cone p) (cone_open p) (cone_nonempty p)
  obtain ⟨a, ha⟩ := mem_iUnion.mp hx
  obtain ⟨n, hn⟩ := exists_node_in_open (isOpen_interior.inter (cone_open p)) ⟨ha, hxp⟩
  refine ⟨a, node x n, hn.trans inter_subset_right, fun s hs ↦ ?_⟩
  obtain ⟨y, hy⟩ := cone_nonempty s
  exact mem_closure_iff.mp (interior_subset (hn (cone_mono hs hy)).1)
    (cone s) (cone_open s) hy

private theorem grid_succ [Finite D] [Nonempty D] (hg : Grid d D) : Grid (d + 1) D := by
  classical
  intro h p
  let R := fun (n : ℕ) (x : Path) (u : Box d) (e : D) ↦
    h (Fin.cons (node x n) u) = e
  obtain ⟨H, hH, hdec⟩ := exists_table hg R
    (fun _ _ ↦ ⟨idle _, fun _ _ ↦ ⟨_, rfl⟩⟩)
  let cells := fun a : Iic (Fin.tail p) × D ↦
    {x : Path | Decides (fun u ↦ H (x, u)) a.1.val a.2}
  have cover (x : Path) : ∃ a, x ∈ cells a := by
    obtain ⟨q, hq, e, he⟩ := hdec x (Fin.tail p)
    exact ⟨(⟨q, hq⟩, e), he⟩
  obtain ⟨⟨⟨q, hq⟩, e⟩, w, hw, hcell⟩ := dense_cell cells cover (p 0)
  refine ⟨Fin.cons w q, Fin.cons_le.mpr ⟨hw, hq⟩, e, ?_⟩
  intro s hs
  choose! x hx hxe using hcell
  have hlen (v : Node) (hv : v ≤ w) : ∃ n, ∀ m ≥ n, node (x v) m ≤ v :=
    node_le_of_mem (hx v hv)
  choose! len hlen' using hlen
  let sample (u : Box (d + 1)) : Path × Box d := (x (u 0), Fin.tail u)
  obtain ⟨n, hn, φ, hφ⟩ := hH (s.sup (fun u ↦ len (u 0))) (s.image sample)
  let f (v : Node) := if node (x v) n ≤ v then node (x v) n else v
  have hf (v : Node) : f v ≤ v := by
    unfold f
    split
    · assumption
    · exact le_rfl
  let ψ : Refinement (d + 1) := ⟨Fin.cons f φ.act, by
    intro j
    cases j using Fin.cases with
    | zero => exact hf
    | succ j => simpa only [Fin.cons_succ] using φ.le j⟩
  refine ⟨ψ, fun u hu ↦ ?_⟩
  obtain ⟨hu₀, hut⟩ := Fin.le_cons.mp (hs u hu)
  have hn' := hlen' (u 0) hu₀ n ((Finset.le_sup (f := fun z ↦ len (z 0)) hu).trans hn)
  have heq : ψ.run u = Fin.cons (node (x (u 0)) n) (φ.run (Fin.tail u)) := by
    funext j
    cases j using Fin.cases with
    | zero => exact ite_eq_left hn'
    | succ j => simp only [ψ, Refinement.run, Fin.cons_succ, Fin.tail]
  rw [heq]
  exact (hφ (sample u) (Finset.mem_image_of_mem sample hu)).trans
    (hxe (u 0) hu₀ (Fin.tail u) hut)

/-- The finite grid principle for every finite product and finite palette. -/
theorem grid (d : ℕ) (D : Type) [Finite D] [Nonempty D] : Grid d D := by
  induction d with
  | zero =>
    intro h p
    exact ⟨p, le_rfl, h p, fun _ _ ↦ ⟨idle _,
      fun _ _ ↦ congrArg h (Subsingleton.elim _ _)⟩⟩
  | succ d ih => exact grid_succ ih

end TopologyByExample.ParameterizedHL
