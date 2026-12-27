/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Layers.Pieces
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Perfect
public import TopologyByExample.Theorems.PolishSpacesZeroDimChar
import TopologyByExample.Theorems.SparseTwin042

/-!
# Countable atomless families of clopens and their Cantor quotients

Close countable sets under finite Boolean combinations and clopen
splitting. Each resulting family is the pullback of the algebra
of clopens of Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CubeBeta.Layers

/-! ## Countable atomless families of clopens

A family contains the finite Boolean combinations of its members when
it contains each clopen determined by finitely many tests in the family.
We require in addition that each nonempty member split. The countable
families satisfying both conditions form a cofinal family closed under
countable directed unions.
-/

section

open Set Function TopologicalSpace

namespace Atomless

variable {X : Type} [TopologicalSpace X]

/-- Agreement with respect to a family of tests. -/
def Agree (D : Set (Clopens X)) (x y : X) := ∀ b ∈ D, x ∈ b ↔ y ∈ b

/-- The clopens determined by a fixed set of tests. -/
def determined (D : Set (Clopens X)) : Set (Clopens X) :=
  {b | ∀ x y : X, Agree D x y → (x ∈ b ↔ y ∈ b)}

theorem finite_determined {D : Set (Clopens X)} (hD : D.Finite) : (determined D).Finite := by
  classical
  have := hD.to_subtype
  let sig (x : X) : Set D := {b | x ∈ b.val}
  let f (b : determined D) : Set (Set D) := sig '' (b.val : Set X)
  have hi : Injective f := by
    intro b c he
    have h {b c : determined D} (he : f b = f c) : (b.val : Set X) ⊆ c.val := by
      intro x hx
      have hm : sig x ∈ f c := he ▸ mem_image_of_mem _ hx
      obtain ⟨y, hy, he'⟩ := hm
      exact (c.property y x (fun A hA ↦ Set.ext_iff.mp he' ⟨A, hA⟩)).mp hy
    exact Subtype.ext (SetLike.coe_injective (Subset.antisymm (h he) (h he.symm)))
  exact finite_coe_iff.mp (Finite.of_injective f hi)

/-- A clopen splits another if both parts are nonempty. -/
def Splits (b c : Clopens X) : Prop := ∃ x ∈ b, ∃ y ∈ b, x ∈ c ∧ y ∉ c

/-- A countable atomless subalgebra, expressed using finite tests. -/
structure Good (D : Set (Clopens X)) : Prop where
  /-- Countably many tests. -/
  small : D.Countable
  /-- Closure under finite Boolean combinations. -/
  closed : ∀ F : Finset (Clopens X), (F : Set (Clopens X)) ⊆ D → determined ↑F ⊆ D
  /-- Every nonempty member can be split. -/
  split : ∀ b ∈ D, (b : Set X).Nonempty → ∃ c ∈ D, Splits b c

theorem Good.all {D : Set (Clopens X)} (hd : Good D) : ⊤ ∈ D :=
  hd.closed ∅ (by simp) (fun _ _ _ ↦ iff_of_true trivial trivial)

theorem Good.of_agree [CompactSpace X] {D : Set (Clopens X)} (hd : Good D)
    {b : Clopens X} (h : b ∈ determined D) : b ∈ D := by
  classical
  let U (c : D) : Set (X × X) := (c.val : Set X) ×ˢ (c.val : Set X)ᶜ ∪
    (c.val : Set X)ᶜ ×ˢ (c.val : Set X)
  have ho (c : D) : IsOpen (U c) :=
    (c.val.isOpen.prod c.val.isClosed.isOpen_compl).union
      (c.val.isClosed.isOpen_compl.prod c.val.isOpen)
  have hv : (b : Set X) ×ˢ (b : Set X)ᶜ ⊆ ⋃ c : D, U c := by
    rintro ⟨x, y⟩ ⟨hx, hy⟩
    by_contra hn
    apply hy
    apply (h x y _).mp hx
    intro c hc
    exact ⟨fun h' ↦ by_contra fun k ↦ hn (mem_iUnion.mpr ⟨⟨c, hc⟩, Or.inl ⟨h', k⟩⟩),
      fun h' ↦ by_contra fun k ↦ hn (mem_iUnion.mpr ⟨⟨c, hc⟩, Or.inr ⟨k, h'⟩⟩)⟩
  have hk := b.isClosed.isCompact.prod b.isOpen.isClosed_compl.isCompact
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover U ho hv
  let E : Finset (Clopens X) := F.image Subtype.val
  have he : (E : Set (Clopens X)) ⊆ D := by
    intro c hc
    obtain ⟨d, _, rfl⟩ := Finset.mem_image.mp hc
    exact d.property
  have hh (x y : X) (ha : Agree ↑E x y) (hx : x ∈ b) : y ∈ b := by
    by_contra hy
    obtain ⟨c, hc, hd⟩ := mem_iUnion₂.mp (hf (show (x, y) ∈ _ from ⟨hx, hy⟩))
    have h' := ha _ (Finset.mem_image_of_mem _ hc)
    rcases hd with ⟨hx', hy'⟩ | ⟨hx', hy'⟩
    · exact hy' (h'.mp hx')
    exact hx' (h'.mpr hy')
  exact hd.closed E he fun x y ha ↦ ⟨hh x y ha, hh y x fun c hc ↦ (ha c hc).symm⟩

variable [ZeroDimensionalSpace X] [T1Space X] [PerfectSpace X]

private theorem exists_split (b : Clopens X) :
    ∃ c : Clopens X, (b : Set X).Nonempty → Splits b c := by
  by_cases hb : (b : Set X).Nonempty
  · obtain ⟨x, hx⟩ := hb
    obtain ⟨y, ⟨hy, _⟩, hn⟩ := preperfect_iff_nhds.mp PerfectSpace.univ_preperfect
      x (mem_univ _) _ (b.isOpen.mem_nhds hx)
    obtain ⟨V, hv, hy', he⟩ := exists_isClopen_mem_of_isOpen
      (isClosed_singleton (x := x)).isOpen_compl hn
    exact ⟨⟨V, hv⟩, fun _ ↦ ⟨y, hy, x, hx, hy', fun h ↦ he h rfl⟩⟩
  exact ⟨b, fun h ↦ (hb h).elim⟩

theorem extend {Q : Set (Clopens X)} (hQ : Q.Countable) :
    ∃ D, Good D ∧ Q ⊆ D := by
  choose split hs using exists_split (X := X)
  let K (F : Finset (Clopens X)) := determined ↑F ∪ split '' (F : Set (Clopens X))
  have hk (F) : (K F).Countable :=
    ((finite_determined F.finite_toSet).union (F.finite_toSet.image split)).countable
  obtain ⟨D, hc, hsub, hf⟩ := (countableDomains _).closed_extension K hk hQ
  refine ⟨D, ⟨hc, fun F h ↦ subset_union_left.trans (hf F h), ?_⟩, hsub⟩
  intro b hb h
  exact ⟨split b, hf {b} (by simpa using hb) (Or.inr (mem_image_of_mem _ (by simp))), hs b h⟩

/-- The closed cofinal family of countable atomless subalgebras. -/
def domains (X : Type) [TopologicalSpace X] [ZeroDimensionalSpace X] [T1Space X]
    [PerfectSpace X] : Domains (Clopens X) where
  family := {D | Good D}
  small _ hd := hd.small
  extend _ h := extend h
  union_mem A ha hn hd hs := by
    refine ⟨ha.sUnion fun _ h ↦ (hs h).small, ?_, ?_⟩
    · intro F hF
      obtain ⟨D, hD, h⟩ := hd.exists_mem_subset_of_finite_of_subset_sUnion hn F.finite_toSet hF
      exact ((hs hD).closed F h).trans (subset_sUnion_of_mem hD)
    intro b hb h
    obtain ⟨D, hD, h'⟩ := mem_sUnion.mp hb
    obtain ⟨c, hc, hh⟩ := (hs hD).split b h' h
    exact ⟨c, subset_sUnion_of_mem hD hc, hh⟩

end Atomless

end

/-! ## Cantor quotients for countable atomless families

Evaluate all the clopens in a domain. The image is compact, metrizable
and zero-dimensional. An isolated point would pull back to a nonempty
member of the family with no splitting member. Brouwer's theorem now
identifies the quotient with Cantor space.
-/

section

open Set Function TopologicalSpace Topology

namespace Atomless

variable {X : Type} [TopologicalSpace X] {D : Set (Clopens X)}

/-- A clopen pulled back by a continuous map. -/
def pull {Y : Type} [TopologicalSpace Y] {q : X → Y} (hq : Continuous q)
    (b : Clopens Y) : Clopens X := ⟨q ⁻¹' (b : Set Y), b.isClopen.preimage hq⟩

theorem Good.quotient [CompactSpace X] [Nonempty X] (hd : Good D) :
    ∃ q : X → ℕ → Bool, Continuous q ∧ Surjective q ∧
      ∀ x y, q x = q y ↔ Agree D x y := by
  have := hd.small.to_subtype
  let φ := code (Subtype.val : D → Clopens X)
  have hφ : Continuous φ := continuous_code _
  let K := range φ
  let q : X → K := rangeFactorization φ
  have hc : Continuous q := hφ.subtype_mk _
  have hs : Surjective q := by rintro ⟨_, x, rfl⟩; exact ⟨x, rfl⟩
  have he (x y) : q x = q y ↔ Agree D x y := by
    constructor
    · exact fun h b hb ↦ code_eq.mp (congrFun (congrArg Subtype.val h) ⟨b, hb⟩)
    intro h
    exact Subtype.ext (funext fun c ↦ code_eq.mpr (h c.val c.property))
  have : Nonempty K := Nonempty.map q inferInstance
  have : CompactSpace K := isCompact_iff_compactSpace.mp (isCompact_range hφ)
  have : ZeroDimensionalSpace (D → ZMod 2) :=
    OpenProblems.Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi
  have : ZeroDimensionalSpace K := zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal
  have hno : ¬HasIsolatedPoint K := by
    rintro ⟨z, hz⟩
    let b : Clopens X := ⟨q ⁻¹' {z}, isClosed_singleton.preimage hc, hz.preimage hc⟩
    have hb : b ∈ D := hd.of_agree fun x y h ↦ by
      change q x = z ↔ q y = z
      rw [(he x y).mpr h]
    obtain ⟨c, hc, x, hx, y, hy, hxc, hyc⟩ := hd.split b hb (hs z)
    exact hyc (((he x y).mp ((show q x = z from hx).trans
      (show q y = z from hy).symm) c hc).mp hxc)
  obtain ⟨e⟩ :=
    PolishSpaces.nonempty_homeomorph_cantorSet_of_compact_zeroDimensional_noIsolatedPoint hno
  exact ⟨_, e.continuous.comp hc, e.surjective.comp hs, fun x y ↦
    e.injective.eq_iff.trans (he x y)⟩

theorem Good.pull_range [CompactSpace X] (hd : Good D)
    {q : X → ℕ → Bool} (hc : Continuous q) (hs : Surjective q)
    (he : ∀ x y, q x = q y ↔ Agree D x y) : range (pull hc) = D := by
  ext b
  constructor
  · rintro ⟨A, rfl⟩
    exact hd.of_agree fun x y h ↦ show q x ∈ A ↔ q y ∈ A by rw [(he x y).mpr h]
  intro hb
  have hh : q ⁻¹' (q '' (b : Set X)) = b := by
    refine Subset.antisymm ?_ (subset_preimage_image _ _)
    rintro x ⟨y, hy, hxy⟩
    exact (((he y x).mp hxy) b hb).mp hy
  have ho : IsOpen (q '' (b : Set X)) :=
    (hc.isClosedMap.isQuotientMap hc hs).isOpen_preimage.mp (hh.symm ▸ b.isOpen)
  exact ⟨⟨_, hc.isClosedMap _ b.isClosed, ho⟩, SetLike.coe_injective hh⟩

theorem Good.finite_misses [CompactSpace X] [Nonempty X] (hd : Good D)
    (F : Finset (Clopens X)) : ∃ x y : X, Agree ↑F x y ∧ ¬Agree D x y := by
  obtain ⟨q, _, hs, he⟩ := hd.quotient
  choose u hu using hs
  let f (z : ℕ → Bool) : Set F := {b | u z ∈ b.val}
  by_contra hn
  have hi : Injective f := by
    intro z w h
    have ha : Agree ↑F (u z) (u w) := fun b hb ↦ Set.ext_iff.mp h ⟨b, hb⟩
    have hq := (he (u z) (u w)).mpr (by_contra fun h ↦ hn ⟨_, _, ha, h⟩)
    exact (hu z).symm.trans (hq.trans (hu w))
  have := Finite.of_injective f hi
  exact _root_.not_finite (ℕ → Bool)

end Atomless

end

end TopologyByExample.CubeBeta.Layers
