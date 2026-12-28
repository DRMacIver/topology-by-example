/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemMaximal
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.SmallDiagonalTests
public import Mathlib.Logic.Equiv.Fin.Basic

/-!
# A paired maximal ladder space has no small diagonal

A fixed-point-free involution of the nodes preserving each ladder
provides an uncountable family of pairs. In any infinite subfamily,
infinitely many pairs have both coordinates on a single ladder.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.LadderSystems.Data

open Space

variable {I N : Type} (A : Data I N)

/-- The isolated nodes must belong to every dense subset. -/
theorem submaximal : SubmaximalSpace A.Space := by
  intro D hd
  refine isOpen_iff.mpr fun i hi ↦ ⟨0, ?_⟩
  rintro (j | u) hp
  · exact (tip_mem_basic.mp hp).symm ▸ hi
  exact hd.mem_of_isOpen_singleton (A.isOpen_node u)

/-- An involution pairs the nodes within every ladder. -/
def Paired : Prop :=
  ∃ f : N → N, Involutive f ∧ (∀ u, f u ≠ u) ∧
    ∀ i, MapsTo f (range (A.s i)) (range (A.s i))

private theorem eventually_node {U : Set A.Space} {i : I}
    (ho : IsOpen U) (hi : tip i ∈ U) :
    {u ∈ range (A.s i) | node u ∉ U}.Finite := by
  obtain ⟨k, hk⟩ := basic_of_open ho hi
  refine ((finite_Iio k).image (A.s i)).subset ?_
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact ⟨n, lt_of_not_ge (fun he ↦ hn (hk (node_mem_basic.mpr ⟨n, he, rfl⟩))), rfl⟩

/-- The paired nodes defeat the small diagonal test. -/
theorem not_smallDiagonal (hm : ¬ Countable N ∧ A.Maximal) (hp : A.Paired) :
    ¬ SmallDiagonal A.Space := by
  obtain ⟨f, hf, hn, hs⟩ := hp
  let g (u : N) : A.Space × A.Space := (node u, node (f u))
  have hu : ¬ (range g).Countable := by
    have hi : Injective g := fun _ _ h ↦ node.inj (congrArg Prod.fst h)
    exact fun h ↦ hm.1 (countable_univ_iff.mp (by simpa using h.preimage hi))
  intro h
  obtain ⟨T, ht, hc, hd⟩ := h (range g) hu (by
    rintro _ ⟨u, rfl⟩ he
    exact hn u (node.inj (Eq.symm he)))
  have hi : (g ⁻¹' T).Infinite := by
    intro he
    exact hc ((he.countable.image g).mono (image_preimage_eq_of_subset ht).symm.subset)
  obtain ⟨i, hi⟩ := hm.2 _ hi
  refine hd (tip i, tip i) ?_ rfl
  refine mem_closure_iff.mpr fun W ho hw ↦ ?_
  obtain ⟨U, V, hu, hv, hU, hV, hW⟩ := isOpen_prod_iff.mp ho _ _ hw
  have h₁ := A.eventually_node hu hU
  have h₂ := (A.eventually_node hv hV).preimage hf.injective.injOn
  obtain ⟨u, ⟨hT, hL⟩, he⟩ := hi.exists_notMem_finite (h₁.union h₂)
  exact ⟨g u, hW ⟨by_contra fun h ↦ he (.inl ⟨hL, h⟩),
    by_contra fun h ↦ he (.inr ⟨hs i hL, h⟩)⟩, hT⟩

/-- Replace each successive rung by two adjacent copies. -/
def doubleNodes : Data I (N × Fin 2) where
  s i n := (A.s i ((Nat.divModEquiv 2) n).1, ((Nat.divModEquiv 2) n).2)
  inj i _ _ he := (Nat.divModEquiv 2).injective
    (Prod.ext (A.inj i (Prod.mk.inj he).1) (Prod.mk.inj he).2)
  apart {i j} h := by
    obtain ⟨k, hk⟩ := A.apart h
    refine ⟨2 * k, ?_⟩
    rintro n hn ⟨m, he⟩
    exact hk (n / 2) (by omega) ⟨m / 2, congrArg Prod.fst he⟩

/-- The new ladder contains both copies of each original node on that ladder. -/
theorem mem_range_doubleNodes (i : I) (p : N × Fin 2) :
    p ∈ range (A.doubleNodes.s i) ↔ p.1 ∈ range (A.s i) := by
  constructor
  · rintro ⟨n, rfl⟩
    exact ⟨n / 2, rfl⟩
  rintro ⟨n, hn⟩
  refine ⟨(Nat.divModEquiv 2).symm (n, p.2), ?_⟩
  simp only [doubleNodes, Equiv.apply_symm_apply, hn]

/-- Pair the two copies of each original node. -/
theorem paired_doubleNodes : A.doubleNodes.Paired := by
  refine ⟨fun p ↦ (p.1, Fin.rev p.2), fun p ↦ by simp, fun p h ↦ ?_, fun i p h ↦ ?_⟩
  · have hn : ∀ b : Fin 2, Fin.rev b ≠ b := by decide
    exact hn p.2 (congrArg Prod.snd h)
  exact (A.mem_range_doubleNodes i _).mpr ((A.mem_range_doubleNodes i p).mp h)

/-- Doubling preserves maximality on uncountably many nodes. -/
theorem maximal_doubleNodes (hn : ¬ Countable N) (hm : A.Maximal) :
    ¬ Countable (N × Fin 2) ∧ A.doubleNodes.Maximal := by
  refine ⟨fun _ ↦ hn (Function.Injective.countable (f := fun u : N ↦ (u, (0 : Fin 2)))
    (fun _ _ h ↦ congrArg Prod.fst h)), fun D hd ↦ ?_⟩
  have hi : (Prod.fst '' D).Infinite := by
    intro hf
    exact hd ((hf.prod (finite_univ (α := Fin 2))).subset fun p hp ↦
      ⟨mem_image_of_mem _ hp, mem_univ _⟩)
  obtain ⟨i, hi⟩ := hm _ hi
  refine ⟨i, fun hf ↦ hi ((hf.image Prod.fst).subset ?_)⟩
  rintro _ ⟨⟨p, hp, rfl⟩, he⟩
  exact ⟨p, ⟨hp, (A.mem_range_doubleNodes i p).mpr he⟩, rfl⟩

end TopologyByExample.LadderSystems.Data
