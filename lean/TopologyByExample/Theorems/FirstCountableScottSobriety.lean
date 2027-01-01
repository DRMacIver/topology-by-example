/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FirstCountableScottTrees
import TopologyByExample.Theorems.IrreducibleBaire
import TopologyByExample.Theorems.ScottClosedSubspace

/-!
# Sobriety for first-countable locally compact Scott dcpos

This proves the assertion in Zhengmao He's Problem 4.6 (arXiv:2612.04077).
Given a sequence of dense open sets, construct an increasing sequence
visiting them in order.

At each index we have a family of finite trees admitting arbitrarily
fine refinements. Successively refine one tree and take a common point
of its compact pieces. The point is below the marked points of all the
children that occur along the way. These children again form a family
admitting arbitrarily fine refinements. First countability lets us keep
the next common point above the present one.

Directed completeness now gives the Baire property. The same proof
applies in every closed subspace, yielding sobriety.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace TopologyByExample.CoherentScott

namespace TopologyByExample.FirstCountableScott

variable {X : Type*} [TopologicalSpace X] {I : Set (Set X)} {G : ℕ → Set X}
  {i : ℕ} {B : Bases X} {S : Set (Tree X)} {R : X → X → Prop}

/-- Every member admits arbitrarily fine refinements within the family. -/
private structure Serial (I : Set (Set X)) (G : ℕ → Set X) (B : Bases X) (R : X → X → Prop)
    (i : ℕ) (S : Set (Tree X)) : Prop where
  nonempty : S.Nonempty
  valid : ∀ t ∈ S, ∃ V, Tree.Valid I G i V t
  step : ∀ t ∈ S, ∀ k : ℕ, ∃ n ≥ k, ∃ s ∈ S, Tree.Next R B n t s

/-- Restricting to trees with root piece inside a fixed piece
preserves the ability to refine. -/
private theorem Serial.restrict (h : Serial I G B R i S) (t : Tree X) (ht : t ∈ S) :
    Serial I G B R i {s ∈ S | s.carrier ⊆ t.carrier} := by
  refine ⟨⟨t, ht, Subset.rfl⟩, fun _ hs ↦ h.valid _ hs.1, ?_⟩
  intro s hs k
  obtain ⟨n, hn, u, hu, hsu⟩ := h.step s hs.1 k
  exact ⟨n, hn, u, ⟨hu, hsu.restriction.1.subset.trans hs.2⟩, hsu⟩

/-- A sequence of refinements can meet any countable collection of opens
containing the marked points. The children at all the stages together
form a family to which this argument can be applied again. -/
private theorem Serial.advance (h : Serial I G B R i S) (U : ℕ → Set X)
    (hu : ∀ j, IsOpen (U j)) (hs : ∀ t ∈ S, ∀ j, t.point ∈ U j) :
    ∃ y ∈ G i, (∀ j, y ∈ U j) ∧ (∃ t ∈ S, y ∈ t.carrier) ∧
      ∃ T, Serial I G B R (i + 1) T ∧ Tree.PairIn R T ∧ ∀ f ∈ T, SpecLE y f.point := by
  have step (j : ℕ) (t : S) : ∃ n ≥ j, ∃ s : S,
      Tree.Next R B n t.val s.val ∧ s.val.carrier ⊆ U j := by
    obtain ⟨m, hm⟩ := B.small _ _ (hu j) (hs _ t.property j)
    obtain ⟨n, hn, s, hs', hn'⟩ := h.step _ t.property (max j m)
    exact ⟨n, (le_max_left _ _).trans hn, ⟨s, hs'⟩, hn',
      hn'.restriction.2.trans ((B.anti _ ((le_max_right _ _).trans hn)).trans hm)⟩
  choose n hn g hg hsub using step
  let t : ℕ → S := Nat.rec ⟨h.nonempty.some, h.nonempty.some_mem⟩ g
  let A (j : ℕ) := (t j).val.carrier
  have root (j : ℕ) : IsCompact (A j) ∧ (t j).val.point ∈ A j ∧ A j ⊆ G i ∧
      ∀ x ∈ A j, ∀ f ∈ (t j).val.children, SpecLE x f.point := by
    obtain ⟨_, hv⟩ := h.valid _ (t j).property
    exact hv.root
  obtain ⟨y, hy⟩ := Restricts.intersection A (root 0).1
    (fun j ↦ ⟨_, (root j).2.1⟩) fun j ↦ (hg j (t j)).restriction.1
  let F (j : ℕ) := {f | f ∈ (t j).val.children}
  have hm : Monotone F := monotone_nat_of_le_succ fun j _ hf ↦ (hg j (t j)).keep _ hf
  let T := ⋃ j, F j
  have hp : Tree.PairIn R T := (hg 0 (t 0)).pair.mono (subset_iUnion F 1)
  refine ⟨y, (root 0).2.2.1 (hy 0), fun j ↦ hsub j (t j) (hy (j + 1)),
    ⟨_, (t 0).property, hy 0⟩, T, ⟨?_, ?_, ?_⟩, hp, ?_⟩
  · obtain ⟨f, hf, -⟩ := hp
    exact ⟨f false, hf false⟩
  · intro f hf
    obtain ⟨j, hj⟩ := mem_iUnion.mp hf
    obtain ⟨_, hv⟩ := h.valid _ (t j).property
    exact hv.child hj
  · intro f hf k
    obtain ⟨j, hj⟩ := mem_iUnion.mp hf
    let l := max j k
    obtain ⟨s, hmem, hnext⟩ := (hg l (t l)).child f (hm (le_max_left j k) hj)
    exact ⟨n l (t l), (le_max_right j k).trans (hn l (t l)),
      s, mem_iUnion.mpr ⟨l + 1, hmem⟩, hnext⟩
  · intro f hf
    obtain ⟨j, hj⟩ := mem_iUnion.mp hf
    exact (root j).2.2.2 y (hy j) f hj

variable [LocallyCompactSpace X] [ScottTopologySpace X]

private theorem start (hi : Avoidable univ I) (seed : Tree.Seeds I G R)
    (ho : ∀ i, IsOpen (G i)) (hd : ∀ i, Dense (G i)) (B : Bases X)
    {O : Set X} (hO : IsOpen O) (hne : O.Nonempty) :
    ∃ S, Serial I G B R 0 S ∧ ∀ t ∈ S, t.point ∈ O := by
  let S := {t : Tree X | (∃ V, Tree.Valid I G 0 V t) ∧ t.carrier ⊆ O}
  refine ⟨S, ⟨?_, fun _ ht ↦ ht.1, ?_⟩, ?_⟩
  · obtain ⟨W, p, hp, hs⟩ := exists_viable hi (hO.inter (ho 0))
      (dense_iff_inter_open.mp (hd 0) O hO hne) hi.empty_mem
    obtain ⟨a, ha⟩ := p.exists_strong B W
    exact ⟨Tree.node p a [], ⟨W, .mk hp (fun _ hx ↦ (hs hx).1.2) ha
      (fun _ h ↦ (List.not_mem_nil h).elim) (fun _ h ↦ (List.not_mem_nil h).elim)⟩,
      fun _ hx ↦ (hs hx).1.1⟩
  · rintro t ⟨⟨V, ht⟩, hs⟩ k
    obtain ⟨s, hv, hnext, _⟩ := ht.refine seed B k univ (Or.inl rfl)
    exact ⟨k, le_rfl, s, ⟨⟨V, hv⟩, hnext.restriction.1.subset.trans hs⟩, hnext⟩
  · rintro t ⟨⟨_, hv⟩, hs⟩
    exact hs hv.root.2.1

/-- If a pair of fresh children can always be chosen with relation R
on their root pieces, each chosen point can have two successors related
by R. This allows both a single chain and a branching construction. -/
theorem exists_successors (hi : Avoidable univ I) (seed : Tree.Seeds I G R)
    (ho : ∀ i, IsOpen (G i)) (hd : ∀ i, Dense (G i)) (B : Bases X)
    {O : Set X} (hO : IsOpen O) (hne : O.Nonempty) :
    ∃ P : ℕ → Set X, (P 0 ∩ O).Nonempty ∧ (∀ i, P i ⊆ G i) ∧
      ∀ i, ∀ x ∈ P i, ∃ f : Bool → X,
        (∀ b, f b ∈ P (i + 1) ∧ SpecLE x (f b)) ∧ R (f false) (f true) := by
  obtain ⟨S, hs, hsub⟩ := start hi seed ho hd B hO hne
  obtain ⟨a, ha, haO, -, h⟩ := hs.advance (fun _ ↦ O) (fun _ ↦ hO) (fun t ht _ ↦ hsub t ht)
  let P (i : ℕ) := {x ∈ G i | ∃ T, Serial I G B R (i + 1) T ∧
    Tree.PairIn R T ∧ ∀ f ∈ T, SpecLE x f.point}
  refine ⟨P, ⟨a, ⟨ha, h⟩, haO 0⟩, fun _ _ hx ↦ hx.1, ?_⟩
  rintro i x ⟨-, T, ht, ⟨f, hf, hr⟩, hl⟩
  have step (b : Bool) : ∃ y ∈ P (i + 1), SpecLE x y ∧ y ∈ (f b).carrier := by
    obtain ⟨y, hy, hle, ⟨t, hmem, hyt⟩, ht'⟩ :=
      (ht.restrict _ (hf b)).advance (B.nbhd x) (B.isOpen _) fun t h j ↦
        specLE_iff_forall_isOpen.mp (hl t h.1) _ (B.isOpen _ _) (B.mem _ j)
    exact ⟨y, ⟨hy, ht'⟩, B.spec hle, hmem.2 hyt⟩
  choose g hg hle hm using step
  exact ⟨g, fun b ↦ ⟨hg b, hle b⟩, hr _ (hm false) _ (hm true)⟩

variable [FirstCountableTopology X]

/-- In a first-countable locally compact Scott space, one can follow
any sequence of dense open sets by an increasing sequence, starting
in any prescribed nonempty open set. -/
theorem exists_chain (G : ℕ → Set X) (ho : ∀ i, IsOpen (G i)) (hd : ∀ i, Dense (G i))
    {O : Set X} (hO : IsOpen O) (hne : O.Nonempty) :
    ∃ x : ℕ → X, x 0 ∈ O ∧ (∀ i, x i ∈ G i) ∧ ∀ i, SpecLE (x i) (x (i + 1)) := by
  obtain ⟨B⟩ := Bases.exists_bases (X := X)
  obtain ⟨I, hi⟩ := exists_maximal_avoidable (univ : Set X)
  obtain ⟨P, ⟨a, ha, haO⟩, hG, next⟩ :=
    exists_successors hi.prop (Tree.seeds_of_dense hi ho hd B) ho hd B hO hne
  have step (i : ℕ) (x : P i) : ∃ y : P (i + 1), SpecLE x.val y.val := by
    obtain ⟨f, hf, -⟩ := next i _ x.property
    exact ⟨⟨f false, (hf false).1⟩, (hf false).2⟩
  choose f hf using step
  let x : ∀ i, P i := Nat.rec (motive := fun i ↦ P i) ⟨a, ha⟩ f
  exact ⟨fun i ↦ (x i).val, haO, fun i ↦ hG i (x i).property, fun i ↦ hf i (x i)⟩

variable [DSpace X]

/-- A first-countable locally compact Scott dcpo is Baire. -/
theorem baireSpace : BaireSpace X where
  baire_property G ho hd := by
    rw [dense_iff_inter_open]
    intro O hO hne
    obtain ⟨x, hx, hm, hs⟩ := exists_chain G ho hd hO hne
    have hle (i j : ℕ) (h : i ≤ j) : SpecLE (x i) (x j) := by
      induction h with
      | refl => exact specLE_refl _
      | step _ ih => exact ih.trans (hs _)
    have hdir : DirectedOn SpecLE (range x) := directedOn_range.mpr fun i j ↦
      ⟨max i j, hle i _ (le_max_left _ _), hle j _ (le_max_right _ _)⟩
    obtain ⟨z, hz, _⟩ := DSpace.exists_lub_and_mem_closure _ (range_nonempty x) hdir
    exact ⟨z, specLE_iff_forall_isOpen.mp (hz.1 _ (mem_range_self 0)) _ hO hx,
      mem_iInter.mpr fun i ↦ specLE_iff_forall_isOpen.mp
        (hz.1 _ (mem_range_self i)) _ (ho i) (hm i)⟩

/-- Each closed subspace of a first-countable locally compact Scott
dcpo is Baire. -/
theorem baireSpace_of_isClosed {A : Set X} (ha : IsClosed A) : BaireSpace A := by
  have : DSpace A := ScottClosed.dSpace ha
  have : ScottTopologySpace A := ScottClosed.scottTopologySpace ha
  have : LocallyCompactSpace A := ha.locallyCompactSpace
  exact baireSpace

/-- Every first-countable locally compact Scott dcpo is sober. -/
theorem soberSpace : SoberSpace X :=
  soberSpace_iff_baireSpace_of_irreducible_closed.mpr fun _ _ ha ↦ baireSpace_of_isClosed ha

/-- A sequence converging to every point can occur only if the space
has a greatest point. In particular, the sequence is bounded. -/
theorem greatest_of_universal {p : ℕ → X} (h : ∀ y, Tendsto p atTop (𝓝 y)) :
    ∃ z : X, ∀ x, SpecLE x z := by
  have : SoberSpace X := soberSpace
  have hi : IsIrreducible (univ : Set X) := by
    refine ⟨⟨p 0, mem_univ _⟩, ?_⟩
    rintro U V hu hv ⟨u, _, hU⟩ ⟨v, _, hV⟩
    obtain ⟨i, hi⟩ := (((h u).eventually (hu.mem_nhds hU)).and
      ((h v).eventually (hv.mem_nhds hV))).exists
    exact ⟨p i, mem_univ _, hi⟩
  obtain ⟨z, hz⟩ := QuasiSober.sober hi isClosed_univ
  exact ⟨z, fun x ↦ specLE_iff_specializes.mpr (hz.specializes (mem_univ x))⟩

end TopologyByExample.FirstCountableScott
