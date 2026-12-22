/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PinchedStrip.Base
public import TopologyByExample.Theorems.CozeroComplements
import all TopologyByExample.Spaces.IntervalTip.Cozero
import TopologyByExample.Theorems.CozeroMore

/-!
# Cozero complementation for the pinched strip

Project the original cozero set over each basic open interval of positive
heights. Complement each projection on the closed long ray. The rectangles
obtained this way miss both identified points, and they complement the
original cozero set even along the long edge.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace Function OnePoint
namespace TopologyByExample.PinchedStrip
open Space

private abbrev B := {J : Set unitInterval // J ∈ countableBasis unitInterval ∧ 0 ∉ J}

private instance : Countable B :=
  ((countable_countableBasis unitInterval).mono (sep_subset _ _)).to_subtype

private theorem basic {t : unitInterval} {W : Set unitInterval} (h : W ∈ 𝓝 t) :
    ∃ J : B, J.val.Nonempty ∧ J.val ⊆ W := by
  obtain ⟨V, hv, ho, ht⟩ := mem_nhds_iff.mp h
  have hne : (V \ {0}).Nonempty := by
    by_contra! h0
    have he : V = {0} := by
      have hs : V ⊆ {0} := sdiff_eq_empty.mp h0
      exact hs.antisymm (singleton_subset_iff.mpr (show (0 : unitInterval) ∈ V from
        (mem_singleton_iff.mp (hs ht)) ▸ ht))
    rw [he] at ho
    have hall := IsClopen.eq_univ ⟨isClosed_singleton, ho⟩ (singleton_nonempty 0)
    exact one_ne_zero (show (1 : unitInterval) ∈ ({0} : Set unitInterval) from
      hall.symm ▸ mem_univ _)
  obtain ⟨y, hy⟩ := hne
  obtain ⟨J, hj, hyj, hs⟩ := (isBasis_countableBasis unitInterval).exists_subset_of_mem_open hy
    (ho.sdiff isClosed_singleton)
  exact ⟨⟨J, hj, fun hz ↦ (hs hz).2 rfl⟩, ⟨y, hyj⟩, fun _ hx ↦ hv (hs hx).1⟩

private theorem cozero_union {X ι : Type} [TopologicalSpace X] [Countable ι]
    (V : ι → Set X) (h : ∀ i, IsCozero (V i)) : IsCozero (⋃ i, V i) := by
  rw [← sUnion_range]
  exact isCozero_sUnion (countable_range _) (by rintro _ ⟨i, rfl⟩; exact h i)

private theorem cozero_rect {S : Set (OnePoint LongRay)} (h : IsCozero S) (J : B) :
    IsCozero (S ×ˢ J.val) := by
  have hj : IsCozero J.val :=
    isZeroSet_of_closed_perfectlyNormal (isOpen_of_mem_countableBasis J.property.1).isClosed_compl
  obtain ⟨f, hf, he⟩ := h
  obtain ⟨g, hg, hj⟩ := hj
  refine ⟨fun p ↦ f p.1 * g p.2, (hf.comp continuous_fst).mul (hg.comp continuous_snd), ?_⟩
  ext p
  change f p.1 * g p.2 = 0 ↔ ¬(p.1 ∈ S ∧ p.2 ∈ J.val)
  rw [mul_eq_zero]
  change ((p.1 ∈ f ⁻¹' {0}) ∨ (p.2 ∈ g ⁻¹' {0})) ↔ _
  rw [he, hj]
  simp only [mem_compl_iff]
  tauto

private def shadow (U : Set Strip) (J : B) : Set (OnePoint LongRay) :=
  {x | ∃ t ∈ J.val, (x,t) ∈ U}

private theorem cozero_shadow {U : Set Strip} (hu : IsCozero U) (J : B) :
    IsCozero (shadow U J) := by
  obtain ⟨d, hd⟩ := exists_dense_seq unitInterval
  let A := {n : ℕ // d n ∈ J.val}
  let F (n : A) := (fun x : OnePoint LongRay ↦ (x, d n)) ⁻¹' U
  have he : shadow U J = ⋃ n, F n := by
    ext x
    constructor
    · rintro ⟨t, ht, hx⟩
      obtain ⟨n, hn, hn'⟩ := hd.exists_mem_open
        ((isOpen_of_mem_countableBasis J.property.1).inter
          (hu.isOpen.preimage (continuous_const (y := x) |>.prodMk continuous_id))) ⟨t, ht, hx⟩
      exact mem_iUnion.mpr ⟨⟨n, hn⟩, hn'⟩
    · intro h
      obtain ⟨n, hn⟩ := mem_iUnion.mp h
      exact ⟨_, n.property, hn⟩
  rw [he]
  exact cozero_union F fun n ↦ hu.preimage (continuous_id.prodMk continuous_const)

private theorem at_end {U V : Set (OnePoint LongRay)} (hu : IsCozero U) (hv : IsCozero V)
    (hd : Dense (U ∪ V)) : ∞ ∈ U ∪ V := by
  by_contra h
  have hg : IsGδ (U ∪ V)ᶜ := by
    rw [compl_union]
    exact (IntervalTip.gdelta hu).inter (IntervalTip.gdelta hv)
  obtain ⟨x, hx, hx'⟩ := mem_closure_iff_nhds.mp (hd ∞) _ (IntervalTip.nhds_of_gdelta hg h)
  exact hx hx'

private theorem descend {V : Set Strip} (hv : IsCozero V) (h0 : ∀ p ∈ V, p.2 ≠ 0) :
    ∃ W : Set Core, IsCozero W ∧ q ⁻¹' W = V := by
  obtain ⟨f, hf, he⟩ := hv
  obtain ⟨s, hs⟩ := quotient_q.surjective.hasRightInverse
  have hf0 (x : Strip) (hx : x.2 = 0) : f x = 0 := by
    change x ∈ f ⁻¹' {0}
    rw [he]
    exact fun h ↦ h0 x h hx
  have hcomp : (f ∘ s) ∘ q = f := by
    ext x
    obtain h | ⟨hy, hx, _⟩ := (q_eq _ _).mp (hs (q x))
    · exact congrArg f h
    · exact (hf0 _ hy).trans (hf0 _ hx).symm
  have hc : Continuous (f ∘ s) := quotient_q.continuous_iff.mpr (hcomp.symm ▸ hf)
  refine ⟨((f ∘ s) ⁻¹' {0})ᶜ, ⟨_, hc, (compl_compl _).symm⟩, ?_⟩
  rw [preimage_compl, ← preimage_comp, hcomp, he, compl_compl]

private theorem complement {U : Set Core} (hu : IsCozero U) :
    ∃ W : Set Core, IsCozero W ∧ Disjoint U W ∧ Dense (U ∪ W) ∧ Dense (e ⁻¹' (U ∪ W)) := by
  let D := q ⁻¹' U
  have hd : IsCozero D := hu.preimage continuous_q
  choose V hv hdis hdense using fun J : B ↦
    CozeroMore.closedRay.out _ (cozero_shadow hd J)
  let H := ⋃ J : B, V J ×ˢ J.val
  have hh : IsCozero H := cozero_union _ fun J ↦ cozero_rect (hv J) J
  obtain ⟨W, hw, he⟩ := descend hh fun p hp ↦ by
    obtain ⟨J, _, hJ⟩ := mem_iUnion.mp hp
    change p.2 ∈ J.val at hJ
    intro h
    rw [h] at hJ
    exact J.property.2 hJ
  have rect (x : OnePoint LongRay) (J : B) (hj : J.val.Nonempty)
      (hx : x ∈ shadow D J ∪ V J) : ∃ y ∈ J.val, q (x,y) ∈ U ∪ W := by
    rcases hx with ⟨y, hy, hx⟩ | hx
    · exact ⟨y, hy, .inl hx⟩
    obtain ⟨y, hy⟩ := hj
    refine ⟨y, hy, .inr ?_⟩
    change (x, y) ∈ q ⁻¹' W
    rw [he]
    exact mem_iUnion.mpr ⟨J, hx, hy⟩
  refine ⟨W, hw, disjoint_left.mpr ?_, ?_, ?_⟩
  · intro z hz hwz
    obtain ⟨⟨x,t⟩, rfl⟩ := quotient_q.surjective z
    have h : (x,t) ∈ q ⁻¹' W := hwz
    rw [he] at h
    obtain ⟨J, hx, ht⟩ := mem_iUnion.mp h
    exact disjoint_left.mp (hdis J) ⟨t, ht, hz⟩ hx
  · intro z
    obtain ⟨⟨x,t⟩, rfl⟩ := quotient_q.surjective z
    refine mem_closure_iff_nhds.mpr fun S hs ↦ ?_
    obtain ⟨A, ha, C, hc, hac⟩ := mem_nhds_prod_iff.mp
      (continuous_q.continuousAt.preimage_mem_nhds hs)
    obtain ⟨J, hj, hs⟩ := basic hc
    obtain ⟨x', ha', hx'⟩ := mem_closure_iff_nhds.mp (hdense J x) A ha
    obtain ⟨t', ht', hz'⟩ := rect x' J hj hx'
    exact ⟨_, hac ⟨ha', hs ht'⟩, hz'⟩
  · intro t
    refine mem_closure_iff_nhds.mpr fun S hs ↦ ?_
    obtain ⟨J, hj, hs⟩ := basic hs
    obtain ⟨t', ht', hz'⟩ := rect ∞ J hj (at_end (cozero_shadow hd J) (hv J) (hdense J))
    exact ⟨_, hs ht', hz'⟩

/-- Rectangles of positive height suffice even on the extra open interval. -/
theorem cozero : CozeroComplementedSpace Space := by
  constructor
  intro U hu
  have hb := hu.preimage continuous_base
  have hU : U = proj ⁻¹' (base ⁻¹' U) := by
    obtain ⟨f, hf, he⟩ := hu
    apply compl_injective
    rw [← preimage_compl, ← preimage_compl, ← he]
    ext x
    change f x = 0 ↔ f (base (proj x)) = 0
    rw [((specializes_proj x).map hf).eq]
  obtain ⟨W, hw, hdis, hd, ht⟩ := complement hb
  refine ⟨proj ⁻¹' W, hw.preimage continuous_proj, ?_, ?_⟩
  · rw [hU]
    exact hdis.preimage proj
  rw [hU, ← preimage_union]
  rintro (x | t)
  · exact closure_mono
      (show base '' (base ⁻¹' U ∪ W) ⊆ proj ⁻¹' (base ⁻¹' U ∪ W) from by
        rintro _ ⟨_, hy, rfl⟩
        exact hy)
      (image_closure_subset_closure_image continuous_base ⟨x, hd x, rfl⟩)
  · exact closure_mono
      (show tip '' (e ⁻¹' (base ⁻¹' U ∪ W)) ⊆ proj ⁻¹' (base ⁻¹' U ∪ W) from by
        rintro _ ⟨_, hy, rfl⟩
        exact hy)
      (image_closure_subset_closure_image continuous_tip ⟨t, ht t, rfl⟩)

end TopologyByExample.PinchedStrip
