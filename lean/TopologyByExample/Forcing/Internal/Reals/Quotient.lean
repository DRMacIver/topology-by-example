/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Quotient
public import TopologyByExample.Forcing.Internal.Reals.Correspondence
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Automorphisms of the actual quotient set

The quotient is a set of sets of reals in the model. Its order is
almost inclusion on representatives. We compare its order automorphisms
with total relations on reals. The graph on classes exists by uniqueness,
and its inverse image is a relation without any choices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel QuotientSet

namespace ModFinite

variable {M : Set ZFSet.{u}} [TransitiveZF M] {p x y a b F f g : ZFSet.{u}}

theorem equivalence : Equivalence (@Agree.{u}) :=
  ⟨Agree.refl, Agree.symm, Agree.trans⟩

theorem definable : Definable2 M Agree := by
  unfold Agree Eventually
  zfdef

theorem space_mem (hp : p ∈ M) : space p Agree ∈ M :=
  QuotientSet.space_mem hp definable

/-- Order on the classes, independent of representatives. -/
def ClassBelow (U V : ZFSet.{u}) : Prop := ∀ x ∈ U, ∀ y ∈ V, Below x y

theorem classBelow_iff (hx : x ∈ p) (hy : y ∈ p) :
    ClassBelow (block p Agree x) (block p Agree y) ↔ Below x y :=
  ⟨fun h ↦ h _ (mem_self equivalence hx) _ (mem_self equivalence hy),
    fun h _ ha _ hb ↦ ((mem_block.mp ha).2.congr (mem_block.mp hb).2).mpr h⟩

/-- An internal function on the quotient preserving and reflecting order and onto. -/
structure Automorphism (p f : ZFSet.{u}) : Prop where
  func : ZFSet.IsFunc (space p Agree) (space p Agree) f
  order : ∀ U ∈ space p Agree, ∀ V ∈ space p Agree,
    ClassBelow U V ↔ ClassBelow (apply f U) (apply f V)
  onto : ∀ V ∈ space p Agree, ∃ U ∈ space p Agree, apply f U = V

/-- The order is antisymmetric on the quotient, hence an automorphism is injective. -/
theorem antisymm {U V : ZFSet.{u}} (hu : U ∈ space p Agree) (hv : V ∈ space p Agree)
    (h : ClassBelow U V) (k : ClassBelow V U) : U = V := by
  obtain ⟨x, hx, rfl⟩ := mem_space.mp hu
  obtain ⟨y, hy, rfl⟩ := mem_space.mp hv
  exact block_eq equivalence (((classBelow_iff hx hy).mp h).antisymm
    ((classBelow_iff hy hx).mp k))

theorem Automorphism.inj (h : Automorphism p f) {U V : ZFSet.{u}}
    (hu : U ∈ space p Agree) (hv : V ∈ space p Agree) (he : apply f U = apply f V) : U = V := by
  have refl : ClassBelow (apply f U) (apply f U) := by
    obtain ⟨x, hx, hx'⟩ := mem_space.mp (apply_mem_codomain h.func hu)
    rw [hx', classBelow_iff hx hx]
    exact Below.refl _
  exact antisymm hu hv ((h.order U hu V hv).mpr (by rw [← he]; exact refl))
    ((h.order V hv U hu).mpr (by rw [← he]; exact refl))

theorem congr (h : LiftsOrderAut ZFSet.omega p F)
    (hx : x ∈ p) (hy : y ∈ p) (ha : a ∈ p) (hb : b ∈ p)
    (hxa : ZFSet.pair x a ∈ F) (hyb : ZFSet.pair y b ∈ F) (he : Agree x y) : Agree a b :=
  Below.antisymm ((h.1 _ hx _ hy _ ha _ hb hxa hyb).mp he.below)
    ((h.1 _ hy _ hx _ hb _ ha hyb hxa).mp he.symm.below)

/-- A total representative relation yields a graph on the quotient in the same model. -/
theorem descend (hp : p ∈ M) (hF : F ∈ M) (ht : Total p F)
    (hl : LiftsOrderAut ZFSet.omega p F) :
    ∃ f ∈ M, Automorphism p f ∧ Represents p Agree F f := by
  obtain ⟨f, hf, hu, he⟩ := QuotientSet.descend equivalence (space_mem hp) hF ht.2
    (fun _ hx _ hy _ ha _ hb ↦ congr hl hx hy ha hb)
  refine ⟨f, hf, ⟨hu, ?_, ?_⟩, he⟩
  · intro U hU V hV
    obtain ⟨x, hx, rfl⟩ := mem_space.mp hU
    obtain ⟨y, hy, rfl⟩ := mem_space.mp hV
    obtain ⟨a, ha, hxa⟩ := ht.2 _ hx
    obtain ⟨b, hb, hyb⟩ := ht.2 _ hy
    rw [he _ hx _ ha hxa, he _ hy _ hb hyb, classBelow_iff hx hy, classBelow_iff ha hb]
    exact hl.1 x hx y hy a ha b hb hxa hyb
  · intro V hV
    obtain ⟨y, hy, rfl⟩ := mem_space.mp hV
    obtain ⟨x, hx, a, ha, hxa, heq⟩ := hl.2 _ hy
    exact ⟨_, proj hx, (he _ hx _ ha hxa).trans (block_eq equivalence heq)⟩

/-- Every automorphism is represented by the full inverse image of its graph. -/
theorem Automorphism.pullback (h : Automorphism p f) :
    Total p (QuotientSet.pullback p Agree f) ∧
    LiftsOrderAut ZFSet.omega p (QuotientSet.pullback p Agree f) := by
  refine ⟨⟨pullback_subset, pullback_total h.func⟩, ?_, ?_⟩
  · intro x hx y hy a ha b hb hxa hyb
    have he := h.order _ (proj hx) _ (proj hy)
    rw [(mem_pullback.mp hxa).2.2, (mem_pullback.mp hyb).2.2,
      classBelow_iff hx hy, classBelow_iff ha hb] at he
    exact he
  · intro y hy
    obtain ⟨U, hu, he⟩ := h.onto _ (proj hy)
    obtain ⟨x, hx, rfl⟩ := mem_space.mp hu
    exact ⟨x, hx, y, hy, mem_pullback.mpr ⟨hx, hy, he⟩, Agree.refl y⟩

/-- For each real, its preimage under the map belongs to the required output class. -/
def Induced (p f g : ZFSet.{u}) : Prop :=
  ∀ x ∈ p, ZFSet.sep (fun n ↦ ∃ m ∈ x, ZFSet.pair n m ∈ g) ZFSet.omega ∈
    apply f (block p Agree x)

theorem induced_iff (hp : p = powersetIn M ZFSet.omega) (hg : g ∈ M)
    (ht : Total p F) (he : Represents p Agree F f) :
    Induced p f g ↔ GivenByMap ZFSet.omega p F g := by
  subst p
  constructor
  · intro h x hx y hy hxy
    have hs := h x hx
    rw [he _ hx _ hy hxy, mem_block] at hs
    obtain ⟨k, hk, h⟩ := hs.2
    exact ⟨k, hk, fun i hi hki ↦ (h i hi hki).symm.trans
      (ZFSet.mem_sep.trans (and_iff_right hi))⟩
  · intro h x hx
    obtain ⟨y, hy, hxy⟩ := ht.2 x hx
    have hw := omega_mem (M := M)
    have hm := trans (powersetIn_mem hw) hx
    rw [he _ hx _ hy hxy, mem_block, mem_powersetIn hw]
    refine ⟨⟨sep_mem_of_definable (by zfdef) hw, ZFSet.sep_subset⟩, ?_⟩
    obtain ⟨k, hk, h⟩ := h _ hx _ hy hxy
    exact ⟨k, hk, fun i hi hki ↦ (ZFSet.mem_sep.trans (and_iff_right hi)).trans
      (h i hi hki).symm⟩

end ModFinite

open ModFinite

/-- The literal statement about functions on the quotient is equivalent in ZF
to the smaller first-order test on relations. -/
theorem Tr.iff_quotient {M : Set ZFSet.{u}} [TransitiveZF M] :
    Tr M ↔ ∀ f ∈ M, Automorphism (powersetIn M ZFSet.omega) f →
      ∃ g ∈ M, ZFSet.IsFunc ZFSet.omega ZFSet.omega g ∧ Induced (powersetIn M ZFSet.omega) f g := by
  constructor
  · intro h f hf ha
    obtain ⟨ht, hl⟩ := ha.pullback
    obtain ⟨g, hg, hu, hi⟩ := h _ (pullback_mem (powersetIn_mem omega_mem) definable hf) ht hl
    exact ⟨g, hg, hu, (induced_iff rfl hg ht (fun _ _ _ _ h ↦ (mem_pullback.mp h).2.2)).mpr hi⟩
  · intro h F hF ht hl
    obtain ⟨f, hf, ha, he⟩ := ModFinite.descend (powersetIn_mem omega_mem) hF ht hl
    obtain ⟨g, hg, hu, hi⟩ := h f hf ha
    exact ⟨g, hg, hu, (induced_iff rfl hg ht he).mp hi⟩

end TopologyByExample.Forcing.Internal
