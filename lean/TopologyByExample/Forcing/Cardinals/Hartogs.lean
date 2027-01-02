/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Injection
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Hartogs' theorem in a transitive model of ZF

An injection of an ordinal into `a` transports its non-strict order to a
relation on `a`. The diagonal records the range, even for ordinals of size
zero or one. Such a relation determines the ordinal uniquely. Collection
therefore bounds all the ordinals admitting an injection into `a`, without
assuming that `a` or its power set can be well-ordered.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Hartogs

variable {M : Set ZFSet.{u}} [TransitiveZF M]
  {a r f g α β i j : ZFSet.{u}}

/-- The image of the non-strict order under an injection. -/
private def Image (α f x y : ZFSet.{u}) : Prop :=
  ∃ i ∈ α, ∃ j ∈ α, (i = j ∨ i ∈ j) ∧ x = apply f i ∧ y = apply f j

private def Presents (a r α f : ZFSet.{u}) : Prop :=
  IsInjection α a f ∧ ∀ x ∈ a, ∀ y ∈ a, ZFSet.pair x y ∈ r ↔ Image α f x y

private theorem Presents.edge (hf : Presents a r α f) (hi : i ∈ α) (hj : j ∈ α) :
    ZFSet.pair (apply f i) (apply f j) ∈ r ↔ i = j ∨ i ∈ j := by
  rw [hf.2 _ (apply_mem_codomain hf.1.1 hi) _ (apply_mem_codomain hf.1.1 hj)]
  refine ⟨?_, fun h ↦ ⟨_, hi, _, hj, h, rfl, rfl⟩⟩
  rintro ⟨k, hk, l, hl, h, he, he'⟩
  rwa [hf.1.apply_inj hi hk he, hf.1.apply_inj hj hl he']

private theorem Presents.matching (hf : Presents a r α f) (hg : Presents a r β g)
    (hi : i ∈ α) : ∃ j ∈ β, apply f i = apply g j := by
  have hx := apply_mem_codomain hf.1.1 hi
  obtain ⟨j, hj, _, _, _, h, _⟩ := (hg.2 _ hx _ hx).mp ((hf.edge hi hi).mpr (.inl rfl))
  exact ⟨j, hj, h⟩

private theorem Presents.pred (hf : Presents a r α f) (hg : Presents a r β g)
    (ha : α.IsOrdinal) (hi : i ∈ α) (hj : j ∈ β) (he : apply f i = apply g j)
    {k : ZFSet.{u}} (hk : k ∈ i) : ∃ l ∈ j, apply f k = apply g l := by
  have hk' := ha.isTransitive _ hi hk
  obtain ⟨l, hl, e⟩ := hf.matching hg hk'
  have h := (hf.edge hk' hi).mpr (.inr hk)
  rw [he, e, hg.edge hl hj] at h
  exact ⟨l, h.resolve_left fun hlj ↦ ZFSet.mem_irrefl i
    (hf.1.apply_inj hk' hi (e.trans ((congrArg _ hlj).trans he.symm)) ▸ hk), e⟩

private theorem Presents.subset (hf : Presents a r α f) (hg : Presents a r β g)
    (ha : α.IsOrdinal) (hb : β.IsOrdinal) : α ⊆ β := by
  have eq : ∀ i ∈ α, ∀ j ∈ β, apply f i = apply g j → i = j := by
    intro i
    refine ZFSet.inductionOn i fun i ih hi j hj he ↦ ZFSet.ext fun k ↦ ⟨?_, ?_⟩
    · intro hk
      obtain ⟨l, hl, e⟩ := hf.pred hg ha hi hj he hk
      exact (ih k hk (ha.isTransitive _ hi hk) l (hb.isTransitive _ hj hl) e).symm ▸ hl
    · intro hk
      obtain ⟨l, hl, e⟩ := hg.pred hf hb hj hi he.symm hk
      exact ih l hl (ha.isTransitive _ hi hl) k (hb.isTransitive _ hj hk) e.symm ▸ hl
  intro i hi
  obtain ⟨j, hj, he⟩ := hf.matching hg hi
  exact (eq _ hi _ hj he).symm ▸ hj

private def Codes (M : Set ZFSet.{u}) (a r α : ZFSet.{u}) : Prop :=
  α.IsOrdinal ∧ ∃ f ∈ M, Presents a r α f

private theorem codes_definable (ha : a ∈ M) : Definable2 M (Codes M a) := by
  unfold Codes Presents Image IsInjection
  zfdef

private theorem exists_code (ha : a ∈ M) (hα : α ∈ M) (ho : α.IsOrdinal)
    (h : HasInjectionIn M α a) :
    ∃ r ∈ powersetIn M (ZFSet.prod a a), Codes M a r α := by
  obtain ⟨f, hfm, hf⟩ := h
  let r := ZFSet.pairSep (Image α f) a a
  have hm : r ∈ M := pairSep_mem (P := Image α f) (by unfold Image; zfdef) ha ha
  refine ⟨r, (mem_powersetIn (prod_mem ha ha)).mpr ⟨hm, ?_⟩, ho, f, hfm, hf,
    fun x hx y hy ↦ ?_⟩
  · intro p hp
    obtain ⟨x, hx, y, hy, rfl, _⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  · exact pair_mem_pairSep.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hx, hy, h⟩⟩

end Hartogs

open Hartogs in
/-- Hartogs' theorem. Some ordinal of the model has no internal injection into
the specified set. This uses Collection and does not require Choice. -/
theorem exists_ordinal_not_hasInjectionIn {M : Set ZFSet.{u}} [TransitiveZF M]
    {a : ZFSet.{u}} (ha : a ∈ M) :
    ∃ γ ∈ M, ZFSet.IsOrdinal γ ∧ ¬ HasInjectionIn M γ a := by
  let orders := ZFSet.sep (fun r ↦ ∃ α ∈ M, Codes M a r α) (powersetIn M (ZFSet.prod a a))
  have hd := codes_definable ha
  have hm : orders ∈ M := sep_mem_of_definable
    (P := fun r ↦ ∃ α ∈ M, Codes M a r α)
    (DefinablePred.ex (hd.reindex fun | 0 => 1 | _ => 0)) (powersetIn_mem (prod_mem ha ha))
  have hu : ∀ r ∈ orders, ∃! α, α ∈ M ∧ Codes M a r α := by
    intro r hr
    obtain ⟨α, hα, ho, f, hf, h⟩ := (ZFSet.mem_sep.mp hr).2
    refine ⟨α, ⟨hα, ho, f, hf, h⟩, ?_⟩
    rintro β ⟨_, hb, g, _, hg⟩
    exact ZFSet.ext fun _ ↦ ⟨fun hx ↦ hg.subset h hb ho hx, fun hx ↦ h.subset hg ho hb hx⟩
  obtain ⟨B, hb, hB⟩ := replacement_of_definable hd hm hu
  have ho : (ZFSet.sUnion B).IsOrdinal := by
    refine isOrdinal_sUnion fun α hα ↦ ?_
    obtain ⟨_, r, _, h⟩ := (hB α).mp hα
    exact h.1
  have hs := succ_ordinal_mem (sUnion_mem hb)
  refine ⟨_, hs, ZFSet.isOrdinal_succ ho, fun hi ↦ ?_⟩
  obtain ⟨r, hr, h⟩ := exists_code ha hs (ZFSet.isOrdinal_succ ho) hi
  have hr' : r ∈ orders := ZFSet.mem_sep.mpr ⟨hr, _, hs, h⟩
  have hmem := (hB _).mpr ⟨hs, r, hr', h⟩
  exact ZFSet.mem_irrefl _ (ZFSet.mem_sUnion.mpr ⟨_, hmem, ZFSet.mem_insert _ _⟩)

end TopologyByExample.Forcing
