/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.WedgeAt
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Two spaces joined by an interval

Put one unit interval on each side, with zero at the chosen point and one at the free tip.
Identifying the two tips keeps a distinguished closed point for the next attachment.
Any property that holds for the interval and distributes over closed-point wedges
distributes over this operation. The Baire property is one example.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.PilotBridge

open WedgeAt

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- One end of the bridge, with the origin attached to the chosen point. -/
abbrev Arm (a : X) := WedgeAt X I a 0

/-- The free tip of a half-bridge. -/
def tip (a : X) : Arm a := inr (1 : I)

/-- Join two spaces by an interval, subdivided at the midpoint. -/
abbrev Space (a : X) (b : Y) := WedgeAt (Arm a) (Arm b) (tip a) (tip b)

/-- The tip is closed if the chosen point is closed. -/
theorem closed_tip {a : X} (ha : IsClosed ({a} : Set X)) : IsClosed {tip a} := by
  simpa only [image_singleton, tip] using
    (isClosed_image_inr (y₀ := (0 : I)) ha (isClosed_singleton (x := (1 : I))))

/-- The midpoint remains closed, so one can repeat the construction. -/
theorem closed_midpoint {a : X} {b : Y} (ha : IsClosed ({a} : Set X))
    (hb : IsClosed ({b} : Set Y)) : IsClosed ({glue} : Set (Space a b)) :=
  isClosed_singleton_glue (closed_tip ha) (closed_tip hb)

/-- The bridge preserves and reflects connectedness. -/
theorem preconnected_iff (a : X) (b : Y) :
    PreconnectedSpace (Space a b) ↔ PreconnectedSpace X ∧ PreconnectedSpace Y := by
  have hi : PreconnectedSpace I := inferInstance
  exact preconnectedSpace_iff.trans <| and_congr
    (preconnectedSpace_iff.trans (and_iff_left hi))
    (preconnectedSpace_iff.trans (and_iff_left hi))

/-- Reflection and preservation for any property with the three required wedge laws. -/
theorem distribute {P Q R S T U : Prop} (hi : R)
    (hl : S ↔ P ∧ R) (hr : T ↔ Q ∧ R) (hw : U ↔ S ∧ T) :
    U ↔ P ∧ Q :=
  hw.trans <| and_congr (hl.trans (and_iff_left hi)) (hr.trans (and_iff_left hi))

private theorem baire_hits {f : X → Y} (hf : IsOpenEmbedding f) [BaireSpace X]
    (u : ℕ → Set Y) (ho : ∀ n, IsOpen (u n)) (hd : ∀ n, Dense (u n))
    (V : Set Y) (hv : IsOpen V) {x : X} (hx : f x ∈ V) :
    (V ∩ ⋂ n, u n).Nonempty := by
  have h := dense_iInter_of_isOpen_nat (f := fun n ↦ f ⁻¹' u n)
    (fun n ↦ (ho n).preimage hf.continuous) (fun n ↦ (hd n).preimage hf.isOpenMap)
  obtain ⟨y, hy, hy'⟩ := h.inter_open_nonempty _ (hv.preimage hf.continuous) ⟨x, hx⟩
  exact ⟨f y, hy, mem_iInter.mpr fun i ↦ mem_iInter.mp hy' i⟩

private theorem baire_of_punctured {a : X} (ha : IsClosed ({a} : Set X))
    [BaireSpace ({a}ᶜ : Set X)] : BaireSpace X := by
  refine ⟨fun u ho hd ↦ dense_iff_inter_open.mpr fun V hv hne ↦ ?_⟩
  by_cases h : V = {a}
  · exact ⟨a, h.symm ▸ mem_singleton a, mem_iInter.mpr fun i ↦
      (hd i).mem_of_isOpen_singleton (h ▸ hv)⟩
  obtain ⟨x, hx, hxa⟩ : ∃ x ∈ V, x ≠ a := by
    by_contra! h'
    obtain ⟨u, hu⟩ := hne
    exact h (eq_singleton_iff_unique_mem.mpr ⟨h' u hu ▸ hu, h'⟩)
  exact baire_hits ha.isOpen_compl.isOpenEmbedding_subtypeVal u ho hd V hv
    (x := ⟨x, hxa⟩) hx

private theorem open_puncture {f : X → Y} {a : X} (ha : IsClosed ({a} : Set X))
    (hf : IsEmbedding f) (hop : ∀ {U : Set X}, IsOpen U → a ∉ U → IsOpen (f '' U)) :
    IsOpenEmbedding (f ∘ (Subtype.val : ({a}ᶜ : Set X) → X)) where
  toIsEmbedding := hf.comp IsEmbedding.subtypeVal
  isOpen_range := by
    rw [range_comp, Subtype.range_val]
    exact hop ha.isOpen_compl (by simp)

/-- The Baire property distributes over the wedge of two arbitrary closed points. -/
theorem wedge_baire_iff {a : X} {b : Y} (ha : IsClosed ({a} : Set X))
    (hb : IsClosed ({b} : Set Y)) :
    BaireSpace (WedgeAt X Y a b) ↔ BaireSpace X ∧ BaireSpace Y := by
  have hl := open_puncture ha (isClosedEmbedding_inl (x₀ := a) hb).isEmbedding
    isOpen_image_inl_of_notMem
  have hr := open_puncture hb (isClosedEmbedding_inr (y₀ := b) ha).isEmbedding
    isOpen_image_inr_of_notMem
  constructor
  · intro h
    have := hl.baireSpace
    have := hr.baireSpace
    exact ⟨baire_of_punctured ha, baire_of_punctured hb⟩
  rintro ⟨hX, hY⟩
  have := ha.isOpen_compl.baireSpace
  have := hb.isOpen_compl.baireSpace
  refine ⟨fun u ho hd ↦ dense_iff_inter_open.mpr fun V hv hne ↦ ?_⟩
  by_cases h : V = {glue}
  · exact ⟨glue, h.symm ▸ mem_singleton glue, mem_iInter.mpr fun i ↦
      (hd i).mem_of_isOpen_singleton (h ▸ hv)⟩
  obtain ⟨x, hx, hn⟩ : ∃ x ∈ V, x ≠ glue := by
    by_contra! h'
    obtain ⟨u, hu⟩ := hne
    exact h (eq_singleton_iff_unique_mem.mpr ⟨h' u hu ▸ hu, h'⟩)
  cases x with
  | glue => exact (hn rfl).elim
  | left x =>
    exact baire_hits hl u ho hd V hv (x := ⟨x.val, x.property⟩)
      (by simpa only [Function.comp_apply, inl_of_ne x.property] using hx)
  | right y =>
    exact baire_hits hr u ho hd V hv (x := ⟨y.val, y.property⟩)
      (by simpa only [Function.comp_apply, inr_of_ne y.property] using hx)

/-- Baireness of the bridge is equivalent to Baireness of both factors. -/
theorem baire_iff {a : X} {b : Y} (ha : IsClosed ({a} : Set X))
    (hb : IsClosed ({b} : Set Y)) :
    BaireSpace (Space a b) ↔ BaireSpace X ∧ BaireSpace Y :=
  distribute (inferInstance : BaireSpace I)
    (wedge_baire_iff ha isClosed_singleton) (wedge_baire_iff hb isClosed_singleton)
    (wedge_baire_iff (closed_tip ha) (closed_tip hb))

omit [TopologicalSpace X] [TopologicalSpace Y] in
/-- The two retractions jointly separate all points of a wedge. -/
theorem eq_of_coordinates {a : X} {b : Y} {z w : WedgeAt X Y a b}
    (hl : retractLeft z = retractLeft w) (hr : retractRight z = retractRight w) : z = w := by
  have parts : ∀ z : WedgeAt X Y a b, z ∈ range inl ∪ range inr :=
    fun z ↦ range_inl_union_range_inr.symm.subset (mem_univ z)
  rcases parts z with ⟨x, rfl⟩ | ⟨y, rfl⟩ <;>
    rcases parts w with ⟨u, rfl⟩ | ⟨v, rfl⟩ <;>
      simp only [retractLeft_inl, retractRight_inl, retractLeft_inr, retractRight_inr] at hl hr
  · exact congrArg inl hl
  · exact inl_eq_inr_iff.mpr ⟨hl, hr.symm⟩
  · exact (inl_eq_inr_iff.mpr ⟨hl.symm, hr⟩).symm
  · exact congrArg inr hr

/-- The two retractions give an embedding onto the union of the coordinate axes. -/
theorem axes {a : X} {b : Y} (ha : IsClosed ({a} : Set X))
    (hb : IsClosed ({b} : Set Y)) :
    IsClosedEmbedding fun z : WedgeAt X Y a b ↦ (retractLeft z, retractRight z) := by
  let f := fun z : WedgeAt X Y a b ↦ (retractLeft z, retractRight z)
  have parts : ∀ z : WedgeAt X Y a b, z ∈ range inl ∪ range inr :=
    fun z ↦ range_inl_union_range_inr.symm.subset (mem_univ z)
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap
    (continuous_retractLeft.prodMk continuous_retractRight) ?_ ?_
  · intro z w h
    exact eq_of_coordinates (congrArg Prod.fst h) (congrArg Prod.snd h)
  · intro S hS
    have he : f '' S = ((inl ⁻¹' S) ×ˢ {b}) ∪ ({a} ×ˢ (inr ⁻¹' S)) := by
      ext ⟨x,y⟩
      constructor
      · rintro ⟨z, hz, he⟩
        rcases parts z with ⟨u, rfl⟩ | ⟨v, rfl⟩ <;>
          simp only [f, retractLeft_inl, retractRight_inl, retractLeft_inr, retractRight_inr,
            Prod.mk.injEq] at he <;> obtain ⟨rfl, rfl⟩ := he
        · exact Or.inl ⟨hz, rfl⟩
        · exact Or.inr ⟨rfl, hz⟩
      · rintro (⟨hx, hy⟩ | ⟨hx, hy⟩)
        · exact ⟨inl x, hx, by rw [show y = b from hy]; simp [f]⟩
        · exact ⟨inr y, hy, by rw [show x = a from hx]; simp [f]⟩
    change IsClosed (f '' S)
    rw [he]
    exact ((hS.preimage WedgeAt.continuous_inl).prod hb).union
      (ha.prod (hS.preimage WedgeAt.continuous_inr))

end TopologyByExample.PilotBridge
