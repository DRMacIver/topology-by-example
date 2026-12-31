/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.OpenProblems.Resolved.LotsImages.Hulls
import TopologyByExample.OpenProblems.Resolved.LotsImages.Tests
import TopologyByExample.OpenProblems.Resolved.CompactCpImages
import TopologyByExample.Cardinals.StandardQualitative
import Mathlib.Topology.Order.Separable

/-!
# Compact images of function spaces over linearly ordered spaces

Under Martin's axiom at ℵ₁, every compact Hausdorff continuous image of the
pointwise function space over a Lindelöf linearly ordered space is metrizable.
This gives the positive consistency direction for TBE-OP-1093.

A nonmetrizable compact image would realize every pattern on ℵ₁ pairs of
disjoint closed sets. Each positive bit has a finite test on fixed coordinates.
An uncountable set of positive bits has an uncountable part with a common test,
and each tested coordinate can be restricted to one convex patch on which the
test succeeds. This would force infinitely many positive bits in one of ℵ₁ fixed
sets of indices, contradicting the choice of pattern.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LotsImages

noncomputable section

variable {K I : Type}

private theorem uncountable_piece {J : Type} [Countable J] {S : Set I}
    (hs : ¬ S.Countable) (P : I → J → Prop) (hp : ∀ i ∈ S, ∃ j, P i j) :
    ∃ j, ¬ {i ∈ S | P i j}.Countable := by
  by_contra! h
  have hc : (⋃ j, {i ∈ S | P i j}).Countable := countable_iUnion h
  apply hs
  apply hc.mono
  intro i hi
  obtain ⟨j, hj⟩ := hp i hi
  exact mem_iUnion.mpr ⟨j, hi, hj⟩

variable [TopologicalSpace K] [LinearOrder K] [OrderTopology K] [LindelofSpace K]

/-- Inverse images of open subsets of the line under a continuous function
are countable unions of convex sets. -/
private theorem patches (g : CpSpace K) {U : Set ℝ} (ho : IsOpen U) :
    ∃ D : Set (Set K), D.Countable ∧ (∀ V ∈ D, V.OrdConnected ∧ V ⊆ g.val ⁻¹' U) ∧
      ∀ x, g.val x ∈ U → ∃ V ∈ D, x ∈ V := by
  have hl : IsLindelof (g.val ⁻¹' U) := by
    obtain ⟨A, ha, he⟩ := ho.isClosed_compl.isGδ.eq_iInter_nat
    rw [← compl_compl U, he, compl_iInter, preimage_iUnion]
    exact isLindelof_iUnion fun i ↦ ((ha i).isClosed_compl.preimage g.property).isLindelof
  choose V hv hc hx hs using fun x : g.val ⁻¹' U ↦
    exists_isOpen_ordConnected_mem_subset (ho.preimage g.property) x.property
  obtain ⟨A, ha, hsub⟩ := hl.elim_countable_subcover V hv
    (fun x h ↦ mem_iUnion.mpr ⟨⟨x, h⟩, hx _⟩)
  refine ⟨V '' A, ha.image _, ?_, fun x h ↦ ?_⟩
  · rintro _ ⟨i, -, rfl⟩
    exact ⟨hc i, hs i⟩
  obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp (hsub h)
  exact ⟨_, mem_image_of_mem _ hi, hi'⟩

/-- Simultaneously restrict the finitely many tested coordinates to convex patches. -/
private theorem accepted_hull (s : I → ℕ → K) (g : CpSpace K) (t : Test)
    {S : Set I} (hs : ¬ S.Countable) (h : ∀ i ∈ S, accepts t (g.val ∘ s i)) :
    ∃ A : Finset I, (S ∩ hull s t.1 A).Infinite ∧
      ∀ i ∈ hull s t.1 A, accepts t (g.val ∘ s i) := by
  choose D hc hD hcov using fun j : t.1 ↦
    patches g (isOpen_of_mem_countableBasis (t.2 j).property)
  have : ∀ j, Countable (D j) := fun j ↦ (hc j).to_subtype
  let P (i : I) (V : ∀ j, D j) := ∀ j : t.1, s i j ∈ (V j).val
  have hp (i) (hi : i ∈ S) : ∃ V, P i V := by
    choose V hv hv' using fun j ↦ hcov j _ (h i hi j)
    exact ⟨fun j ↦ ⟨V j, hv j⟩, hv'⟩
  obtain ⟨V, hv⟩ := uncountable_piece hs P hp
  obtain ⟨A, ha, hi⟩ := infinite_hull s t.1 hv
  refine ⟨A, hi.mono (inter_subset_inter_left _ (sep_subset _ _)), fun i hi j ↦ ?_⟩
  obtain ⟨a, ha', b, hb', hab⟩ := hi j j.property
  obtain ⟨hord, hsub⟩ := hD j _ (V j).property
  exact hsub (hord.out ((ha ha').2 j) ((ha hb').2 j) hab)

private theorem obstruction (hMA : SetTheory.MartinsAxiomKappa ℵ₁) (hI : #I = ℵ₁)
    (s : I → ℕ → K) (T : I → Set Test)
    (hr : ∀ c : I → Bool, ∃ g : CpSpace K,
      ∀ i, c i = true ↔ ∃ t ∈ T i, accepts t (g.val ∘ s i)) : False := by
  have : Infinite I := aleph0_le_mk_iff.mp (aleph0_lt_aleph_one.le.trans hI.ge)
  let H (p : Test × Finset I) := {i | p.1 ∈ T i} ∩ hull s p.1.1 p.2
  have hcard : #(Test × Finset I) ≤ ℵ₁ := by
    rw [mk_prod, lift_id, lift_id, mk_finset_of_infinite, hI]
    exact Cardinal.mul_le_of_le aleph0_lt_aleph_one.le
      (mk_le_aleph0.trans aleph0_lt_aleph_one.le) le_rfl
  obtain ⟨c, hc, hred⟩ := colour hMA hI H hcard
  obtain ⟨g, hg⟩ := hr c
  obtain ⟨t, ht⟩ := uncountable_piece hc
    (fun i t ↦ t ∈ T i ∧ accepts t (g.val ∘ s i)) (fun i hi ↦ (hg i).mp hi)
  obtain ⟨A, hi, ht'⟩ := accepted_hull s g t ht (fun _ hi ↦ hi.2.2)
  have hH : (H (t, A)).Infinite := by
    apply hi.mono
    intro _ h
    exact ⟨h.1.2.1, h.2⟩
  obtain ⟨i, ⟨hi, hi'⟩, he⟩ := hred _ hH
  exact Bool.false_ne_true (he.symm.trans ((hg i).mpr ⟨t, hi, ht' i hi'⟩))

/-- Under Martin's axiom at ℵ₁ a compact Hausdorff image of the pointwise
function space over a Lindelöf LOTS must be metrizable. -/
public theorem metrizable [T35Space K] {L : Type} [TopologicalSpace L]
    [CompactSpace L] [T2Space L] (hMA : SetTheory.MartinsAxiomKappa ℵ₁)
    {f : CpSpace K → L} (hf : Continuous f) (hs : Function.Surjective f) :
    MetrizableSpace L := by
  classical
  suffices h : CountableNetwork (range f) by
    rw [hs.range_eq] at h
    have : CountableNetwork L := (CountableNetwork.invariant (Homeomorph.Set.univ _)).mp h
    have : SecondCountableTopology L := Cardinals.Standard.secondCountable_of_compact
    infer_instance
  by_contra hn
  have : Nonempty K := by
    by_contra hempty
    have : IsEmpty K := not_nonempty_iff.mp hempty
    have : Subsingleton (CpSpace K) := ⟨fun _ _ ↦
      Subtype.ext (funext fun k ↦ isEmptyElim k)⟩
    have : Countable (range f) := (countable_range f).to_subtype
    exact hn CountableNetwork.of_countable
  obtain ⟨J, D, hj, hd, hdis, hr⟩ := CompactCpImages.patterns hf hn
  let I := (ℵ₁ : Cardinal.{0}).ord.ToType
  have hi : #I = ℵ₁ := mk_ord_toType _
  obtain ⟨e⟩ : Nonempty (I ↪ J) := (Cardinal.le_def _ _).mp (hi.le.trans hj)
  choose s T hyes hno using fun i : I ↦
    separate hf (hd (e i) true) (hd (e i) false) (hdis (e i)).symm
  refine obstruction hMA hi s T (fun c ↦ ?_)
  obtain ⟨y, hy⟩ := hr (Function.extend e c (fun _ ↦ false))
  obtain ⟨g, rfl⟩ := hs y
  refine ⟨g, fun i ↦ ?_⟩
  have h := hy (e i)
  rw [e.injective.extend_apply] at h
  cases hc : c i with
  | true =>
    rw [hc] at h
    exact iff_of_true rfl (hyes i g h)
  | false =>
    rw [hc] at h
    exact iff_of_false Bool.false_ne_true fun ⟨t, ht, h'⟩ ↦ hno i g h t ht h'

/-- TBE-OP-1093 holds under Martin's axiom at ℵ₁. -/
public theorem op1093_of_ma (hMA : SetTheory.MartinsAxiomKappa ℵ₁) :
    TkachukCpOpenProblems.CompactLotsCpCompactImageMetrizable := by
  rintro K L _ _ f _ _ _ ⟨o, ho⟩ _ _ hf hs
  exact metrizable hMA hf hs

end

end TopologyByExample.OpenProblems.Resolved.LotsImages
