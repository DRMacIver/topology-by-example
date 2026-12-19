/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPoints
import all TopologyByExample.Theorems.CdhCutSides

/-!
# The two sides of a cut in a homogeneous space

If a puncture admits a partition into three nonempty open sets, then choosing a
point of a countable dense set in each part determines the puncture. By homogeneity
the same holds at every point, contradicting uncountability.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.HomogeneousCut

/-- Triples of points of a countable set cannot specify every point of an uncountable space
if no triple can specify two different points. -/
public theorem no_countable_triples {X : Type*} [Uncountable X] (D : Set X) (hD : D.Countable)
    (R : X → X → X → X → Prop) (hex : ∀ p, ∃ a ∈ D, ∃ b ∈ D, ∃ c ∈ D, R p a b c)
    (huniq : ∀ {p q a b c}, R p a b c → R q a b c → p = q) : False := by
  have : Countable D := hD.to_subtype
  have hex' (p : X) : ∃ t : D × D × D, R p t.1 t.2.1 t.2.2 := by
    obtain ⟨a, ha, b, hb, c, hc, h⟩ := hex p
    exact ⟨(⟨a, ha⟩, ⟨b, hb⟩, ⟨c, hc⟩), h⟩
  choose f hf using hex'
  have hi : Function.Injective f := by
    intro p q hpq
    have h := hf p
    rw [hpq] at h
    exact huniq h (hf q)
  exact not_countable hi.countable

variable {X : Type*} [TopologicalSpace X]

/-- A homeomorphism taking a point of each of B and C back into its branch cannot
take their common cut point into A. -/
private theorem miss_branch [PreconnectedSpace X] {p b c : X} {A B C : Set X}
    (ha : IsOpen A) (hb : IsOpen B) (hc : IsOpen C)
    (hab : Disjoint A B) (hac : Disjoint A C) (hbc : Disjoint B C)
    (hu : A ∪ (B ∪ C) = {p}ᶜ) (hB : b ∈ B) (hC : c ∈ C)
    (g : X ≃ₜ X) (gb : g b ∈ B) (gc : g c ∈ C) : g p ∉ A := by
  intro gp
  have hd := disjoint_union_right.mpr ⟨hab, hac⟩
  let S := g ⁻¹' insert p (B ∪ C)
  have hS : IsPreconnected S := g.isPreconnected_preimage.mpr
    (CdhCut.insert_side ha (hb.union hc) hd hu)
  have hp : p ∉ S := by
    rintro (h | h)
    · exact hu.subset (Or.inl (h ▸ gp)) rfl
    exact disjoint_left.mp hd gp h
  have hcov : S ⊆ B ∪ (A ∪ C) := by
    rw [union_left_comm, hu]
    exact fun z hz he ↦ hp ((show z = p from he) ▸ hz)
  obtain ⟨_, _, h, h'⟩ := hS B (A ∪ C) hb (ha.union hc) hcov
    ⟨b, Or.inr (Or.inl gb), hB⟩ ⟨c, Or.inr (Or.inr gc), Or.inr hC⟩
  exact disjoint_left.mp (disjoint_union_right.mpr ⟨hab.symm, hbc⟩) h h'

private theorem connected_side [PreconnectedSpace X] [SeparableSpace X] [HomogeneousSpace X]
    [Uncountable X] {p : X} {A B : Set X} (ha : IsOpen A) (hb : IsOpen B) (hA : A.Nonempty)
    (hd : Disjoint A B) (hu : A ∪ B = {p}ᶜ) : IsPreconnected B := by
  by_contra hn
  obtain ⟨U, V, hoU, hoV, hU, hV, huv, he⟩ := CdhCut.split_open hb hn
  rw [← he] at hu hd
  obtain ⟨hab, hac⟩ := disjoint_union_right.mp hd
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  let R (q a b c : X) := ∃ g : X ≃ₜ X, g p = q ∧ a ∈ g '' A ∧ b ∈ g '' U ∧ c ∈ g '' V
  apply no_countable_triples D hDc R
  · intro q
    obtain ⟨g, hgp⟩ := HomogeneousSpace.out p q
    obtain ⟨a, haA, haD⟩ := hDd.inter_open_nonempty _ (g.isOpenMap _ ha) (hA.image g)
    obtain ⟨b, hbU, hbD⟩ := hDd.inter_open_nonempty _ (g.isOpenMap _ hoU) (hU.image g)
    obtain ⟨c, hcV, hcD⟩ := hDd.inter_open_nonempty _ (g.isOpenMap _ hoV) (hV.image g)
    exact ⟨a, haD, b, hbD, c, hcD, g, hgp, haA, hbU, hcV⟩
  rintro _ _ _ _ _ ⟨g, rfl, ⟨a, haA, rfl⟩, ⟨b, hbU, rfl⟩, ⟨c, hcV, rfl⟩⟩
    ⟨f, rfl, hfa, hfb, hfc⟩
  let e := g.trans f.symm
  have ea : e a ∈ A := by rwa [f.image_eq_preimage_symm] at hfa
  have eb : e b ∈ U := by rwa [f.image_eq_preimage_symm] at hfb
  have ec : e c ∈ V := by rwa [f.image_eq_preimage_symm] at hfc
  by_contra h
  have hp : e p ≠ p := fun h' ↦ h (f.symm_apply_eq.mp h')
  rcases hu.symm.subset hp with h | h | h
  · exact miss_branch ha hoU hoV hab hac huv hu hbU hcV e eb ec h
  · exact miss_branch hoU ha hoV hab.symm huv hac
      ((union_left_comm ..).trans hu) haA hcV e ea ec h
  exact miss_branch hoV ha hoU hac.symm huv.symm hab
    (by rw [union_left_comm, union_comm V, hu]) haA hbU e ea eb h

/-- Removing a point of an uncountable separable homogeneous T₁ cut-point space
leaves two nonempty open connected sides. -/
public theorem two_sides [T1Space X] [SeparableSpace X] [HomogeneousSpace X]
    [CutPointSpace X] [Uncountable X] (p : X) :
    ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ IsConnected A ∧ IsConnected B ∧
      Disjoint A B ∧ A ∪ B = ({p} : Set X)ᶜ := by
  obtain ⟨A, B, ha, hb, hA, hB, hd, hu⟩ :=
    CdhCut.split_open isClosed_singleton.isOpen_compl (CutPointSpace.cut p)
  exact ⟨A, B, ha, hb, ⟨hA, connected_side hb ha hB hd.symm ((union_comm ..).trans hu)⟩,
    ⟨hB, connected_side ha hb hA hd hu⟩, hd, hu⟩

end TopologyByExample.HomogeneousCut
