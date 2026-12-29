/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.Resolved.Essential.Rotations
import TopologyByExample.Theorems.SigmaPowers
import TopologyByExample.Theorems.Subspaces.Dense

/-!
# Essential density below total density in a pseudocompact group

Adjoin lifts of every Boolean pattern to a Σ-product of circles and
two-element groups. Every totally dense subgroup must project onto the
Boolean cube. For essentiality, double a nonzero element and use the
circle parameters to find a nonzero vector of countable support in the
closure of its cyclic subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


noncomputable section

open Set Function Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.Essential

private def small : AddSubgroup K where
  carrier := {x | (support x).Countable}
  zero_mem' := by simp
  add_mem' := fun {x y} hx hy ↦ (hx.union hy).mono (support_add x y)
  neg_mem' := fun {x} hx ↦ by
    change (support (-x)).Countable
    rwa [support_neg]

private abbrev Factor := Multiplicative (UnitAddCircle × ZMod 2)

private theorem small_size : #small = 𝔠 := by
  have : TopologicalSpace.MetrizableSpace Factor :=
    (inferInstance : TopologicalSpace.MetrizableSpace (UnitAddCircle × ZMod 2))
  exact SigmaPowers.card_continuum (M := Factor) mk_real

private theorem small_dense : Dense (small : Set K) :=
  SigmaPowers.dense (I := ℝ) (M := Factor)

private theorem small_pc : PseudocompactSpace small := by
  have : CountablyCompactSpace small :=
    (inferInstance : CountablyCompactSpace (sigmaProduct ℝ Factor))
  constructor
  intro f
  have hc := (CountablyCompactSpace.isCountablyCompact_univ.image f.continuous).isCompact
  rw [image_univ] at hc
  exact ⟨hc.bddAbove, hc.bddBelow⟩

private def group (t : Table) : AddSubgroup K := small ⊔ (combine t).range

private def part (t : Table) : AddSubgroup (group t) := small.comap (group t).subtype

private theorem part_size (t : Table) : #(part t) ≤ 𝔠 := by
  let e (x : part t) : small := ⟨x.val.val, x.property⟩
  rw [← small_size]
  apply mk_le_of_injective (f := e)
  intro x y he
  exact Subtype.ext (Subtype.ext (congrArg (fun u : small ↦ u.val) he))

private def inc (t : Table) (x : small) : group t := ⟨x.val, AddSubgroup.mem_sup_left x.property⟩

private theorem inc_dense (t : Table) : DenseRange (inc t) := by
  intro x
  rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
  apply closure_mono _ (small_dense x.val)
  intro y hy
  exact ⟨_, mem_range_self (f := inc t) (⟨y,hy⟩ : small), rfl⟩

private theorem part_dense (t : Table) : Dense (part t : Set (group t)) := by
  apply (show Dense (range (inc t)) from inc_dense t).mono
  rintro _ ⟨x, rfl⟩
  exact x.property

private theorem pc (t : Table) : PseudocompactSpace (group t) :=
  Subspaces.pseudocompact_of_dense (h := small_pc)
    (f := inc t) (continuous_subtypeVal.subtype_mk _) (inc_dense t)

private theorem lift {t : Table} (ht : DenseRange (fun n : ℕ ↦ n • t))
    {W : Set K} (hW : IsClosed W) {s : K} (hs : s ∈ small) {c : Coeff} (hc : c ≠ 0)
    (hm : ∀ n : ℕ, n • ((2 : ℤ) • (s + combine t c)) ∈ W) :
    ∃ w ∈ W, w ∈ small ∧ w ≠ 0 := by
  let D := support s
  have hd : D.Countable := hs
  obtain ⟨i, u, hi, hn, hu⟩ := isolate hc hd
  let p (x : K) (j : ↥Dᶜ) := x j
  have hp : Continuous p := continuous_pi fun j ↦ continuous_apply j.val
  have hv : p (twice c u) ∈ p '' W := by
    refine ht.induction_on u
      ((hW.isCompact.image hp).isClosed.preimage (hp.comp (continuous_twice c))) ?_
    intro n
    refine ⟨_, hm n, ?_⟩
    rw [twice_smul]
    funext j
    have hz : s j = 0 := not_not.mp j.property
    simp only [p, Pi.smul_apply, Pi.add_apply, hz, zero_add, twice]
  obtain ⟨w, hw, he⟩ := hv
  refine ⟨w, hw, ?_, ?_⟩
  · change (support w).Countable
    apply (hd.insert i).mono
    intro j hj
    by_contra hz
    obtain ⟨hji, hjd⟩ := not_or.mp hz
    exact hj ((congrFun he ⟨j, hjd⟩).trans (hu j hji))
  intro hw0
  exact hn ((congrFun he ⟨i, hi⟩).symm.trans (congrFun hw0 i))

private theorem essential {t : Table} (ht : DenseRange (fun n : ℕ ↦ n • t))
    (N : AddSubgroup (group t)) (hc : IsClosed (N : Set (group t))) (hn : Nontrivial N) :
    ∃ x : group t, x ∈ part t ∧ x ∈ N ∧ x ≠ 0 := by
  obtain ⟨x, hx⟩ := exists_ne (0 : N)
  have hne : x.val ≠ 0 := fun h ↦ hx (Subtype.ext h)
  by_cases hm : x.val ∈ part t
  · exact ⟨x.val, hm, x.property, hne⟩
  obtain ⟨s, hs, _, ⟨c, rfl⟩, hsc⟩ := AddSubgroup.mem_sup.mp x.val.property
  have hnz : c ≠ 0 := by
    rintro rfl
    rw [map_zero, add_zero] at hsc
    exact hm (show x.val.val ∈ small from hsc ▸ hs)
  let W := closure (Subtype.val '' (N : Set (group t)))
  have hw (n : ℕ) : n • ((2 : ℤ) • (s + combine t c)) ∈ W := by
    rw [hsc]
    exact subset_closure ⟨_, N.nsmul_mem (N.zsmul_mem x.property 2) n, rfl⟩
  obtain ⟨w, hW, hws, hw0⟩ := lift ht isClosed_closure hs hnz hw
  let y : group t := ⟨w, AddSubgroup.mem_sup_left hws⟩
  refine ⟨y, hws, ?_, fun h ↦ hw0 (congrArg Subtype.val h)⟩
  change y ∈ (N : Set (group t))
  rw [← hc.closure_eq, IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
  exact hW

private def project (t : Table) : group t →+ Y :=
  AddMonoidHom.mk' (fun x i ↦ (x.val i).2) (fun _ _ ↦ rfl)

private theorem onto (t : Table) : Surjective (project t) := by
  intro b
  have h : gen t b ∈ (combine t).range := ⟨Finsupp.single b 1, combine_single t b⟩
  exact ⟨⟨_, AddSubgroup.mem_sup_right h⟩, rfl⟩

private def line (b : Y) : AddSubgroup Y where
  carrier := {y | y = 0 ∨ y = b}
  zero_mem' := Or.inl rfl
  add_mem' := by
    rintro x y (rfl | rfl) (rfl | rfl)
    · exact .inl (zero_add _)
    · exact .inr (zero_add _)
    · exact .inr (add_zero _)
    · left
      ext i
      exact (show ∀ a : ZMod 2, a + a = 0 by decide) _
  neg_mem' := by
    rintro x (rfl | rfl)
    · exact .inl neg_zero
    · right
      ext i
      exact (show ∀ a : ZMod 2, -a = a by decide) _

private theorem total {t : Table} (H : AddSubgroup (group t))
    (ht : ∀ N : AddSubgroup (group t), IsClosed (N : Set (group t)) →
      (N : Set (group t)) ⊆ closure ((H : Set (group t)) ∩ (N : Set (group t)))) :
    𝔠 < #H := by
  have hp : Continuous (project t) :=
    continuous_pi fun i ↦ ((continuous_apply i).comp continuous_subtypeVal).snd
  have hs : Surjective (fun x : H ↦ project t x.val) := by
    intro b
    by_cases hb : b = 0
    · exact ⟨0, hb.symm⟩
    obtain ⟨x, hx⟩ := onto t b
    let N := (line b).comap (project t)
    have hc : IsClosed (N : Set (group t)) := by
      have hl : IsClosed (line b : Set Y) :=
        (isClosed_singleton (x := 0)).union (isClosed_singleton (x := b))
      exact hl.preimage hp
    have hm : x ∈ N := Or.inr hx
    have hu := (isClosed_singleton (x := (0 : Y))).isOpen_compl.preimage hp
    obtain ⟨y, hy, hyH, hyN⟩ := mem_closure_iff.mp (ht N hc hm) _ hu
      (show project t x ≠ 0 from hx ▸ hb)
    exact ⟨⟨y, hyH⟩, (show project t y = 0 ∨ project t y = b from hyN).resolve_left hy⟩
  apply lt_of_lt_of_le _ (mk_le_of_surjective hs)
  change 𝔠 < #(ℝ → ZMod 2)
  rw [mk_arrow, lift_id, lift_id, mk_real]
  simpa using cantor (𝔠 : Cardinal.{0})

/-- TBE-OP-3265 has a positive answer in ZFC. -/
public theorem op3265 : Opit2Ch38To55.ComfortPseudocompactAbelianEdLtTdZFC := by
  obtain ⟨t, ht⟩ := dense_parameters
  refine ⟨Multiplicative (group t), inferInstance, inferInstance, inferInstance,
    (inferInstance : T2Space (group t)), pc t, (part t).toSubgroup, part_dense t, ?_, ?_⟩
  · intro N hc hn
    exact essential ht N.toAddSubgroup hc hn
  intro H hH
  exact (part_size t).trans_lt (total H.toAddSubgroup fun N ↦ hH N.toSubgroup)

end TopologyByExample.OpenProblems.Resolved.Essential
