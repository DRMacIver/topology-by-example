/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.OpenProblems.Resolved.EssentialCC.Compact
public import TopologyByExample.OpenProblems.Resolved.EssentialCC.Isolate
import TopologyByExample.Theorems.SigmaPowers

/-!
# Essential density below total density in a countably compact group under CH

The countably supported subgroup is dense and essential. Total density
forces meeting every fibre over a branch pattern in the second projection,
by considering the inverse images of the two-element subgroups. There are
strictly more such patterns than countably supported elements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.EssentialCC

open FinallyDense

private def small : AddSubgroup K where
  carrier := {x | (support x).Countable}
  zero_mem' := by simp
  add_mem' := fun {x y} hx hy ↦ (hx.union hy).mono (support_add x y)
  neg_mem' := fun {x} hx ↦ by
    change (support (-x)).Countable
    rwa [support_neg]

private abbrev Factor := Multiplicative (UnitAddCircle × UnitAddCircle)

variable (L : Family) (X : OmegaOne → Dual)

private def part : AddSubgroup (group L X) := small.comap (group L X).subtype

private theorem part_size (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) : #(part L X) ≤ 𝔠 := by
  have : TopologicalSpace.MetrizableSpace Factor :=
    (inferInstance : TopologicalSpace.MetrizableSpace (UnitAddCircle × UnitAddCircle))
  have h : #small = 𝔠 :=
    SigmaPowers.card_continuum (M := Factor) (mk_omegaOne.trans hCH.symm)
  let e (x : part L X) : small := ⟨x.val.val, x.property⟩
  rw [← h]
  exact mk_le_of_injective (f := e) fun _ _ he ↦
    Subtype.ext (Subtype.ext (congrArg (fun u : small ↦ u.val) he))

private theorem part_dense : Dense (part L X : Set (group L X)) := by
  have hd : Dense (small : Set K) := SigmaPowers.dense (I := OmegaOne) (M := Factor)
  intro x
  rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
  apply closure_mono _ (hd x.val)
  exact fun y hy ↦ ⟨⟨y, small_mem L X hy⟩, hy, rfl⟩

private theorem essential (hX : Good X) (N : AddSubgroup (group L X))
    (hc : IsClosed (N : Set (group L X))) (hn : Nontrivial N) :
    ∃ x : group L X, x ∈ part L X ∧ x ∈ N ∧ x ≠ 0 := by
  obtain ⟨x, hx⟩ := exists_ne (0 : N)
  by_cases hm : x.val ∈ part L X
  · exact ⟨x.val, hm, x.property, fun h ↦ hx (Subtype.ext h)⟩
  let W := closure (Subtype.val '' (N : Set (group L X)))
  have hw (n : ℕ) : n • ((2 : ℤ) • x.val.val) ∈ W :=
    subset_closure ⟨_, N.nsmul_mem (N.zsmul_mem x.property 2) n, rfl⟩
  obtain ⟨w, hW, hws, hw0⟩ := isolate hX x.val hm isClosed_closure hw
  let y : group L X := ⟨w, small_mem L X hws⟩
  refine ⟨y, hws, ?_, fun h ↦ hw0 (congrArg Subtype.val h)⟩
  change y ∈ (N : Set (group L X))
  rw [← hc.closure_eq, IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
  exact hW

private abbrev Y := OmegaOne → UnitAddCircle

private def project : group L X →+ Y :=
  AddMonoidHom.mk' (fun x i ↦ (x.val i).2) (fun _ _ ↦ rfl)

private theorem meets (H : AddSubgroup (group L X))
    (ht : ∀ N : AddSubgroup (group L X), IsClosed (N : Set (group L X)) →
      (N : Set (group L X)) ⊆ closure ((H : Set (group L X)) ∩ (N : Set (group L X))))
    {b : Y} (hb : b + b = 0) (x : group L X) (hx : project L X x = b) :
    ∃ y : H, project L X y.val = b := by
  by_cases h0 : b = 0
  · exact ⟨0, h0.symm⟩
  have hp : Continuous (project L X) :=
    continuous_pi fun i ↦ ((continuous_apply i).comp continuous_subtypeVal).snd
  let line : AddSubgroup Y := {
    carrier := {y | y = 0 ∨ y = b}
    zero_mem' := Or.inl rfl
    add_mem' := by
      rintro u v (rfl | rfl) (rfl | rfl)
      · exact .inl (zero_add _)
      · exact .inr (zero_add _)
      · exact .inr (add_zero _)
      · exact .inl hb
    neg_mem' := by
      rintro u (rfl | rfl)
      · exact .inl neg_zero
      · exact .inr (neg_eq_of_add_eq_zero_left hb) }
  let N := line.comap (project L X)
  have hc : IsClosed (N : Set (group L X)) := by
    have hl : IsClosed (line : Set Y) :=
      (isClosed_singleton (x := 0)).union (isClosed_singleton (x := b))
    exact hl.preimage hp
  have hm : x ∈ N := Or.inr hx
  have hu := (isClosed_singleton (x := (0 : Y))).isOpen_compl.preimage hp
  obtain ⟨y, hy, hyH, hyN⟩ := mem_closure_iff.mp (ht N hc hm) _ hu
    (show project L X x ≠ 0 from hx ▸ h0)
  exact ⟨⟨y, hyH⟩, (show project L X y = 0 ∨ project L X y = b from hyN).resolve_left hy⟩

private theorem total (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) (H : AddSubgroup (group L X))
    (ht : ∀ N : AddSubgroup (group L X), IsClosed (N : Set (group L X)) →
      (N : Set (group L X)) ⊆ closure ((H : Set (group L X)) ∩ (N : Set (group L X)))) :
    𝔠 < #H := by
  obtain ⟨b, hb⟩ := exists_bit
  let p (f : Branch) (i : OmegaOne) := bit ((L.arm f).indicator (fun _ ↦ b) i)
  have hs (f : Branch) : ∃ y : H, project L X y.val = p f := by
    refine meets L X H ht ?_ ⟨_, branch_mem L X f b⟩ rfl
    funext i
    exact bit_two _
  choose e he using hs
  have hi : Injective e := by
    intro f g h
    have hh : p f = p g := by rw [← he, h, he]
    by_contra hfg
    apply L.large f
    apply (L.thin f g hfg).mono
    intro i hii
    refine ⟨hii, ?_⟩
    by_contra hgi
    have heq := congrFun hh i
    simp only [p, indicator_of_mem hii, indicator_of_notMem hgi, map_zero] at heq
    exact hb heq
  apply lt_of_lt_of_le _ (mk_le_of_injective hi)
  change 𝔠 < #(OmegaOne → Bool)
  rw [mk_arrow, lift_id, lift_id, mk_bool, mk_omegaOne, ← hCH]
  exact cantor _

/-- A positive answer to TBE-OP-2449 under CH. -/
public theorem op2449_of_ch (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    TopologicalGroups.ComfortCountablyCompactAbelianEdLtTdZFC := by
  obtain ⟨L⟩ := exists_family hCH
  obtain ⟨X, hX⟩ := exists_good hCH
  refine ⟨Multiplicative (group L X), inferInstance, inferInstance, inferInstance,
    (inferInstance : T2Space (group L X)), countablyCompact L hX,
    (part L X).toSubgroup, part_dense L X, ?_, ?_⟩
  · intro N hc hn
    exact essential L X hX N.toAddSubgroup hc hn
  intro H hH
  exact (part_size L X hCH).trans_lt (total L X hCH H.toAddSubgroup fun N ↦ hH N.toSubgroup)

end TopologyByExample.OpenProblems.Resolved.EssentialCC
