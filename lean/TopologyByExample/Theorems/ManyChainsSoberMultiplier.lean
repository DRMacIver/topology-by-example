/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.ManyChainsTop
public import TopologyByExample.Theorems.OrderScottSobriety
public import TopologyByExample.Theorems.ScottDefinitions
import all TopologyByExample.Spaces.ManyChainsTop.Basic

/-!
# A sober product multiplier which is not core-compact

Take the countably many chains with a common top (`ManyChainsTop`). Every
irreducible Scott-closed subset of its product with a poset is a rectangle.
Cut off the part above a fixed point of a chain, keeping all fibres containing
the top intact. This leaves a Scott-closed set because only the top can be a
directed supremum without being attained. Irreducibility then forces all
nonempty fibres to coincide.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.ManyChainsSoberMultiplier

open TopologyByExample.OpenProblems TopologyByExample.OrderScottSobriety
open TopologyByExample.OpenProblems.Solutions.TbeOp5131
open TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop

/-- The specialisation partial order on `ManyChainsTop`. -/
@[instance_reducible]
public def partialOrder : PartialOrder ManyChainsTop where
  le := SpecLE
  le_refl := specLE_refl
  le_trans _ _ _ := SpecLE.trans
  le_antisymm _ _ := SpecLE.antisymm

attribute [local instance] partialOrder

private theorem topology_eq : Topology.scott ManyChainsTop univ = instTopologicalSpace := by
  conv_lhs => rw [← generateFrom_setOfPred_isOpen (Topology.scott ManyChainsTop univ)]
  conv_rhs => rw [← generateFrom_setOfPred_isOpen instTopologicalSpace]
  congr 1
  ext U
  have hL : IsOpen[Topology.scott ManyChainsTop univ] U ↔ IsUpperSet U ∧ DirSupInacc U := by
    let : TopologicalSpace ManyChainsTop := Topology.scott ManyChainsTop univ
    have : Topology.IsScott ManyChainsTop univ := ⟨rfl⟩
    rw [Topology.IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ), dirSupInaccOn_univ]
  rw [Set.mem_ofPred_eq, Set.mem_ofPred_eq, hL,
    scottTopologySpace.isOpen_iff_isScottOpenSpec,
    IsScottOpenSpec, isSaturated_iff_forall_specLE]
  refine and_congr ⟨fun h a ha b hab ↦ h hab ha, fun h a b hab ha ↦ h a ha b hab⟩ ?_
  constructor
  · intro h D hn hd x hx hxU
    exact h hn (fun a ha b hb ↦ hd a ha b hb) ⟨hx.1, fun u hu ↦ hx.2 u hu⟩ hxU
  · intro h D hn hd x hx hxU
    exact h D hn (fun a ha b hb ↦ hd a ha b hb) x ⟨hx.1, fun u hu ↦ hx.2 hu⟩ hxU

/-- The Scott topology on `ManyChainsTop` is sober. -/
public theorem isSoberSpace_scott :
    @IsSoberSpace ManyChainsTop (Topology.scott ManyChainsTop univ) := by
  rw [topology_eq]
  intro F hc hi
  obtain ⟨x, hx⟩ := ManyChainsTop.sober.sober hi hc
  refine ⟨x, hx, fun y hy ↦ SpecLE.antisymm ?_ ?_⟩
  · exact (show closure {y} ⊆ closure {x} from (hy.trans hx.symm).subset) (specLE_refl y)
  · exact (show closure {x} ⊆ closure {y} from (hx.trans hy.symm).subset) (specLE_refl x)

/-- `ManyChainsTop` is a dcpo under its specialisation order. -/
public theorem isDcpo :
    ∀ D : Set ManyChainsTop, D.Nonempty → (∀ a ∈ D, ∀ b ∈ D, ∃ c ∈ D, a ≤ c ∧ b ≤ c) →
      ∃ s : ManyChainsTop, (∀ a ∈ D, a ≤ s) ∧ ∀ u : ManyChainsTop, (∀ a ∈ D, a ≤ u) → s ≤ u := by
  intro D hn hd
  have hi : IsIrreducible D := by
    refine ⟨hn, ?_⟩
    rintro U V hu hv ⟨x, hx, hxu⟩ ⟨y, hy, hyv⟩
    obtain ⟨z, hz, hxz, hyz⟩ := hd x hx y hy
    exact ⟨z, hz, specLE_iff_forall_isOpen.mp hxz U hu hxu,
      specLE_iff_forall_isOpen.mp hyz V hv hyv⟩
  obtain ⟨x, hx⟩ := ManyChainsTop.sober.sober hi.closure isClosed_closure
  refine ⟨x, fun d hd ↦ ?_, fun y hy ↦ ?_⟩
  · exact hx.symm.subset (subset_closure hd)
  · exact closure_minimal (show D ⊆ closure {y} from fun d h ↦ hy d h)
      isClosed_closure (hx.subset (specLE_refl x))

/-- The Scott topology on `ManyChainsTop` is not core-compact. -/
public theorem not_coreCompactSpace_scott :
    ¬ @CoreCompactSpace ManyChainsTop (Topology.scott ManyChainsTop univ) := by
  rw [topology_eq]
  exact not_coreCompactSpace

/-- Every nonempty subset with a supremum below the top attains it. -/
private theorem attained {D : Set ManyChainsTop} (hn : D.Nonempty)
    {x : ManyChainsTop} (hx : IsLUB D x) (hne : x ≠ top) : x ∈ D := by
  rcases pt_or_top x with h | ⟨m, k, rfl⟩
  · exact (hne h).elim
  by_contra h
  have aux (y) (hy : y ∈ D) : y ≤ pt m (k - 1) ∧ 0 < k := by
    have hl := specLE_iff.mp (hx.1 hy)
    rcases pt_or_top y with rfl | ⟨i, j, rfl⟩
    · exact False.elim hl
    obtain ⟨rfl, hj⟩ := hl
    have hjk : j ≠ k := fun e ↦ h (e ▸ hy)
    exact ⟨specLE_iff.mpr ⟨rfl, by omega⟩, by omega⟩
  obtain ⟨y, hy⟩ := hn
  have hk := (aux y hy).2
  have hm : pt m k ≤ pt m (k - 1) := hx.2 (fun z hz ↦ (aux z hz).1)
  have ht := (specLE_iff.mp hm).2
  omega

variable {P Q : Type} [PartialOrder P] [PartialOrder Q]

/-- The preimage of a Scott-closed set under a monotone map preserving suprema. -/
private theorem pull {f : P → Q} (hm : Monotone f)
    (hs : ∀ {D : Set P} {a}, D.Nonempty → IsLUB D a → IsLUB (f '' D) (f a))
    {F : Set Q} (hc : ScottClosed F) : ScottClosed (f ⁻¹' F) := by
  refine ⟨fun _ _ h hx ↦ hc.1 (hm h) hx, ?_⟩
  intro D hd hn hdir a ha
  exact hc.2 (image_subset_iff.mpr hd) (hn.image f)
    (hdir.mono_comp (fun _ _ h ↦ hm h)) (hs hn ha)

private theorem left {F : Set P} (hc : ScottClosed F) :
    ScottClosed {z : P × Q | z.1 ∈ F} :=
  pull (P := P × Q) (f := Prod.fst) (by intro a b h; exact h.1) (fun _ h ↦ (isLUB_prod.mp h).1) hc

private theorem right {F : Set Q} (hc : ScottClosed F) :
    ScottClosed {z : P × Q | z.2 ∈ F} :=
  pull (P := P × Q) (f := Prod.snd) (by intro a b h; exact h.2) (fun _ h ↦ (isLUB_prod.mp h).2) hc

private theorem row {F : Set (P × Q)} (hc : ScottClosed F) (x : P) :
    ScottClosed {y | (x, y) ∈ F} := by
  refine pull (Q := P × Q) (f := fun y ↦ (x, y)) (by intro a b h; exact ⟨le_rfl, h⟩) ?_ hc
  intro D a hn ha
  rw [isLUB_prod, image_image, image_image]
  exact ⟨by simp [hn], by simpa using ha⟩

private theorem col {F : Set (P × Q)} (hc : ScottClosed F) (y : Q) :
    ScottClosed {x | (x, y) ∈ F} := by
  refine pull (Q := P × Q) (f := fun x ↦ (x, y)) (by intro a b h; exact ⟨h, le_rfl⟩) ?_ hc
  intro D a hn ha
  rw [isLUB_prod, image_image, image_image]
  exact ⟨by simpa using ha, by simp [hn]⟩

variable {F : Set (ManyChainsTop × Q)}

/-- Remove points above a threshold in the first coordinate, except in full fibres. -/
private theorem cut (hc : ScottClosed F) (x : ManyChainsTop) :
    ScottClosed {z | z ∈ F ∧ (x ≤ z.1 → (top, z.2) ∈ F)} := by
  refine ⟨fun _ _ h hz ↦ ⟨hc.1 h hz.1, fun hx ↦
    (row hc top).1 h.2 (hz.2 (hx.trans h.1))⟩, ?_⟩
  intro D hd hn hdir a ha
  have hf := hc.2 (fun _ hz ↦ (hd hz).1) hn hdir ha
  refine ⟨hf, fun hx ↦ ?_⟩
  by_cases he : a.1 = top
  · rw [← he]
    exact hf
  obtain ⟨d, hdD, hda⟩ := attained (hn.image Prod.fst) (isLUB_prod.mp ha).1 he
  apply (right (P := ManyChainsTop) (row hc top)).2 _ hn hdir ha
  intro e heD
  obtain ⟨c, hcD, hdc, hec⟩ := hdir d hdD e heD
  exact (row hc top).1 hec.2 ((hd hcD).2 (hx.trans (hda ▸ hdc.1)))

/-- Each pair of points contributes the two other corners of its rectangle. -/
private theorem corner (hc : ScottClosed F) (hi : OrdIrred F)
    {a b : ManyChainsTop × Q} (ha : a ∈ F) (hb : b ∈ F) : (a.1, b.2) ∈ F := by
  let C := {x | (x, b.2) ∈ F}
  let T := {y | (top, y) ∈ F}
  have cover : F ⊆ {z | z.1 ∈ C} ∪ {z | z.2 ∈ T} := by
    intro z hz
    by_cases ht : (top, z.2) ∈ F
    · exact Or.inr ht
    left
    have hcov : F ⊆ {p | p ∈ F ∧ (z.1 ≤ p.1 → (top, p.2) ∈ F)} ∪
        {p | (z.1, p.2) ∈ F} := by
      intro p hp
      by_cases h : z.1 ≤ p.1
      · exact Or.inr (hc.1 ⟨h, le_rfl⟩ hp)
      exact Or.inl ⟨hp, fun h' ↦ (h h').elim⟩
    exact ((hi.2 _ _ (cut hc z.1) (right (row hc z.1)) hcov).resolve_left
      (fun h ↦ ht ((h hz).2 le_rfl))) hb
  rcases hi.2 _ _ (left (col hc b.2)) (right (row hc top)) cover with h | h
  · exact h ha
  · exact (col hc b.2).1 (show a.1 ≤ top from specLE_iff.mpr trivial) (h hb)

private theorem principal (hs : @IsSoberSpace Q (Topology.scott Q univ)) {S : Set P}
    (hi : OrdIrred S) (f : P → Q) (hf : ∀ {A}, ScottClosed A → ScottClosed (f ⁻¹' A))
    (hc : ScottClosed (f '' S)) : ∃ y, f '' S = Iic y := by
  have hir : OrdIrred (f '' S) := by
    refine ⟨hi.1.image _, fun A B ha hb h ↦ ?_⟩
    exact (hi.2 _ _ (hf ha) (hf hb) (image_subset_iff.mp h)).imp
      image_subset_iff.mpr image_subset_iff.mpr
  obtain ⟨y, hy, -⟩ := hs _ (isClosed_scott_iff.mpr hc) (isIrreducible_scott_iff.mpr hir)
  exact ⟨y, hy.symm.trans (closure_singleton_scott _)⟩

/-- The product of `ManyChainsTop` with any poset whose Scott space is sober has a sober Scott
space. -/
public theorem isSoberSpace_scott_prod (hs : @IsSoberSpace Q (Topology.scott Q univ)) :
    @IsSoberSpace (ManyChainsTop × Q) (Topology.scott (ManyChainsTop × Q) univ) := by
  apply isSoberSpace_scott_of_forall
  intro S hc hi
  obtain ⟨a, ha⟩ := hi.1
  have h₁ : Prod.fst '' S = {x | (x, a.2) ∈ S} := by
    ext x
    exact ⟨by rintro ⟨b, hb, rfl⟩; exact corner hc hi hb ha, fun h ↦ ⟨(x, a.2), h, rfl⟩⟩
  have h₂ : Prod.snd '' S = {y | (a.1, y) ∈ S} := by
    ext y
    exact ⟨by rintro ⟨b, hb, rfl⟩; exact corner hc hi ha hb, fun h ↦ ⟨(a.1, y), h, rfl⟩⟩
  obtain ⟨x, hx⟩ := principal isSoberSpace_scott hi Prod.fst (fun h ↦ left h) (h₁ ▸ col hc a.2)
  obtain ⟨y, hy⟩ := principal hs hi Prod.snd (fun h ↦ right h) (h₂ ▸ row hc a.1)
  refine ⟨(x, y), Subset.antisymm (fun z hz ↦ ⟨hx.subset (mem_image_of_mem _ hz),
    hy.subset (mem_image_of_mem _ hz)⟩) ?_⟩
  intro z hz
  obtain ⟨b, hb, he⟩ := hx.symm.subset (mem_Iic.mpr hz.1)
  obtain ⟨c, hc', he'⟩ := hy.symm.subset (mem_Iic.mpr hz.2)
  exact (Prod.ext he he' : (b.1, c.2) = z) ▸ corner hc hi hb hc'

end TopologyByExample.ManyChainsSoberMultiplier
