/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0508.Contractions
public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.OpenProblems.Solutions.TbeOp0058.Dimension

/-!
# Finite subsets with the Hausdorff metric

Use tuples with repetitions for compactness. An open cover of order two gives
a Vietoris cover whose members have multiplicity at most `2 ^ (n * 2)`,
since a set with at most `n` points can meet at most `n * 2` members of the
original cover.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Metric unitInterval TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0508

/-- Nonempty finite sets with the metric induced from the Hausdorff metric. -/
abbrev FiniteSets (X : Type) [MetricSpace X] (n : ℕ) :=
  {A : NonemptyCompacts X // (A : Set X).Finite ∧ (A : Set X).ncard ≤ n}

namespace FiniteSets

variable {X Y : Type} [MetricSpace X] [MetricSpace Y] {n : ℕ}

/-- Forget both subtype wrappers. -/
abbrev pts (A : FiniteSets X n) : Set X := A.val

/-- Equality is determined by the underlying sets of points. -/
theorem eq_of_pts {A B : FiniteSets X n} (h : pts A = pts B) : A = B :=
  Subtype.ext (NonemptyCompacts.ext h)

/-- The catalogue's symmetric product with its Vietoris topology. -/
noncomputable def homeomorph (X : Type) [MetricSpace X] [CompactSpace X] (n : ℕ) :
    SymmetricProductSpace X n ≃ₜ FiniteSets X n :=
  (vietoris X).subtype fun _ ↦ Iff.rfl

/-- Every finite set of size at most `n` is represented by the range of an `n`-tuple. -/
theorem tuple (A : FiniteSets X n) : ∃ p : Fin n → X, range p = pts A := by
  let : Fintype ↥(pts A) := A.property.1.fintype
  let : Nonempty ↥(pts A) := A.val.nonempty.to_subtype
  have h : Fintype.card ↥(pts A) ≤ Fintype.card (Fin n) := by
    rw [← Nat.card_eq_fintype_card, Nat.card_coe_set_eq, Fintype.card_fin]
    exact A.property.2
  obtain ⟨e⟩ := Function.Embedding.nonempty_of_card_le h
  refine ⟨fun i ↦ (Function.invFun e i).val, Subset.antisymm
    (range_subset_iff.mpr fun i ↦ (Function.invFun e i).property) ?_⟩
  intro x hx
  exact ⟨e ⟨x, hx⟩, congrArg Subtype.val (Function.leftInverse_invFun e.injective ⟨x, hx⟩)⟩

private def ofTuple (hn : 1 ≤ n) (p : Fin n → X) : FiniteSets X n :=
  ⟨⟨⟨range p, (finite_range p).isCompact⟩, ⟨_, mem_range_self (⟨0, hn⟩ : Fin n)⟩⟩,
    finite_range p, by
      change (range p).ncard ≤ n
      rw [← image_univ]
      exact (ncard_image_le (f := p)).trans_eq ((ncard_univ _).trans (Nat.card_fin n))⟩

/-- A positive symmetric product of a nonempty space is nonempty. -/
theorem inhabited [Nonempty X] (hn : 1 ≤ n) : Nonempty (FiniteSets X n) :=
  ⟨ofTuple hn (fun _ ↦ Classical.arbitrary X)⟩

/-- Compactness follows by continuously mapping the compact space of tuples onto
the symmetric product. -/
theorem compact [CompactSpace X] (hn : 1 ≤ n) : CompactSpace (FiniteSets X n) := by
  have hc : Continuous (ofTuple (X := X) hn) := by
    apply continuous_induced_rng.mpr
    apply continuous_induced_rng.mpr
    exact TopologicalSpace.vietoris.continuous_range_of_finite
  have hs : Function.Surjective (ofTuple (X := X) hn) := by
    intro A
    obtain ⟨p, hp⟩ := tuple A
    exact ⟨p, eq_of_pts hp⟩
  exact ⟨hs.range_eq ▸ isCompact_range hc⟩

/-- Direct image of a finite subset under a continuous map. -/
def push (f : X → Y) (hf : Continuous f) (A : FiniteSets X n) : FiniteSets Y n :=
  ⟨A.val.map f hf, A.property.1.image _, (ncard_image_le A.property.1).trans A.property.2⟩

/-- Continuity of direct image. -/
theorem continuous_push {f : X → Y} (hf : Continuous f) :
    Continuous (push (n := n) f hf) :=
  (hf.nonemptyCompacts_map.comp continuous_subtypeVal).subtype_mk _

/-- The homotopy induced on finite sets by a homotopy of points. -/
def lift (H : I × X → X) (hc : Continuous H) (p : I × FiniteSets X n) : FiniteSets X n :=
  push (fun x ↦ H (p.1, x)) (hc.comp (continuous_const.prodMk continuous_id)) p.2

/-- Continuity of an induced homotopy, including the time parameter. -/
theorem continuous_lift {H : I × X → X} (hc : Continuous H) :
    Continuous (lift (n := n) H hc) := by
  have h : Continuous (fun p : I × FiniteSets X n ↦ p.2.val) :=
    continuous_snd.subtypeVal
  exact (h.nonemptyCompacts_map' (g := fun p x ↦ H (p.1, x))
    (hc.comp (continuous_fst.fst.prodMk continuous_snd))).subtype_mk _

/-- The Vietoris neighborhood given by a family of subsets. -/
def basic {ι : Type} (V : ι → Set X) : Set (FiniteSets X n) :=
  {A | pts A ⊆ ⋃ i, V i} ∩ ⋂ i, {A | (pts A ∩ V i).Nonempty}

/-- A finite family of open sets gives an open Vietoris neighborhood. -/
theorem isOpen_basic {ι : Type} [Finite ι] {V : ι → Set X} (ho : ∀ i, IsOpen (V i)) :
    IsOpen (basic (n := n) V) :=
  ((NonemptyCompacts.isOpen_subsets_of_isOpen (isOpen_iUnion ho)).preimage
    continuous_subtypeVal).inter (isOpen_iInter_of_finite fun i ↦
      (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen (ho i)).preimage continuous_subtypeVal)

private theorem close {ι : Type} {V : ι → Set X} {η : ℝ}
    (hd : ∀ i, ∀ x ∈ V i, ∀ y ∈ V i, dist x y ≤ η)
    {A B : FiniteSets X n} (ha : A ∈ basic V) (hb : B ∈ basic V) :
    ∀ x ∈ pts A, ∃ y ∈ pts B, dist x y ≤ η := by
  intro x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp (ha.1 hx)
  obtain ⟨y, hy, hy'⟩ := mem_iInter.mp hb.2 i
  exact ⟨y, hy, hd i _ hi _ hy'⟩

private theorem fine_of_orderTwo {η : ℝ} (hη : 0 < η) {ι : Type} [Finite ι]
    (V : ι → Set X) (ho : ∀ i, IsOpen (V i)) (hc : ∀ x, ∃ i, x ∈ V i)
    (hd : ∀ i, ∀ x ∈ V i, ∀ y ∈ V i, dist x y ≤ η) (ht : TbeOp0058.OrderTwo V) :
    ∃ (J : Type) (_ : Finite J) (U : J → Set (FiniteSets X n)),
      (∀ j, IsOpen (U j)) ∧ (∀ A, ∃ j, A ∈ U j) ∧
      (∀ j, ∀ A ∈ U j, ∀ B ∈ U j, dist A B ≤ η) ∧
      ∀ s : Finset J, ∀ A, (∀ j ∈ s, A ∈ U j) → s.card ≤ 2 ^ (n * 2) := by
  classical
  let : Fintype ι := Fintype.ofFinite _
  let U (s : Finset ι) := basic (n := n) fun i : s ↦ V i.val
  refine ⟨Finset ι, inferInstance, U, fun _ ↦ isOpen_basic fun _ ↦ ho _, ?_, ?_, ?_⟩
  · intro A
    let s := Finset.univ.filter fun i ↦ (pts A ∩ V i).Nonempty
    refine ⟨s, ?_, mem_iInter.mpr fun i ↦ (Finset.mem_filter.mp i.property).2⟩
    intro x hx
    obtain ⟨i, hi⟩ := hc x
    exact mem_iUnion.mpr ⟨⟨i, Finset.mem_filter.mpr ⟨Finset.mem_univ _, x, hx, hi⟩⟩, hi⟩
  · intro s A ha B hb
    exact hausdorffDist_le_of_mem_dist hη.le
      (close (fun i : s ↦ hd i.val) ha hb) (close (fun i : s ↦ hd i.val) hb ha)
  · intro s A hs
    obtain ⟨p, hp⟩ := tuple A
    let F (k : Fin n) := Finset.univ.filter fun i ↦ p k ∈ V i
    have htwo (k : Fin n) : (F k).card ≤ 2 := by
      by_contra! h
      obtain ⟨a, ha, b, hb, c, hc, hab, hac, hbc⟩ := Finset.two_lt_card.mp h
      exact hbc (ht _ _ _ _ (Finset.mem_filter.mp ha).2 (Finset.mem_filter.mp hb).2
        (Finset.mem_filter.mp hc).2 hab hac)
    let t := Finset.univ.biUnion F
    have ht : t.card ≤ n * 2 := by
      calc
        t.card ≤ ∑ k, (F k).card := Finset.card_biUnion_le
        _ ≤ ∑ _k : Fin n, 2 := Finset.sum_le_sum fun _ _ ↦ htwo _
        _ = n * 2 := by simp
    have hsub : s ⊆ t.powerset := by
      intro J hJ
      apply Finset.mem_powerset.mpr
      intro i hi
      obtain ⟨x, hx, hv⟩ := mem_iInter.mp (hs J hJ).2 (⟨i, hi⟩ : J)
      obtain ⟨k, rfl⟩ := (hp.symm ▸ hx : x ∈ range p)
      exact Finset.mem_biUnion.mpr ⟨k, Finset.mem_univ _, Finset.mem_filter.mpr
        ⟨Finset.mem_univ _, hv⟩⟩
    exact (Finset.card_le_card hsub).trans
      ((Finset.card_powerset _).le.trans (Nat.pow_le_pow_right (by decide) ht))

/-- On a subspace of a dendroid the symmetric product admits arbitrarily fine
covers with a uniform bound on multiplicity. -/
theorem fine (hX : IsDendroid X) (T : Set X) (n : ℕ) :
    Fine (FiniteSets T n) (2 ^ (n * 2)) := by
  intro η hη
  obtain ⟨ι, _, F, _, hcov, hd, ht⟩ := TbeOp0058.fine_orderTwo hX hη
  refine fine_of_orderTwo hη (fun i ↦ Subtype.val ⁻¹' interior (F i))
    (fun _ ↦ isOpen_interior.preimage continuous_subtypeVal) (fun x ↦ hcov x.val)
    (fun i x hx y hy ↦ (hd i _ (interior_subset hx) _ (interior_subset hy)).le) ?_
  exact fun x i j k hi hj hk ↦ ht x.val i j k (interior_subset hi)
    (interior_subset hj) (interior_subset hk)

end FiniteSets

end TopologyByExample.OpenProblems.Solutions.TbeOp0508
