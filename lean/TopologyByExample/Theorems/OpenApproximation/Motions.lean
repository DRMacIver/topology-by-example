/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OpenApproximation.Scheme

/-!
# Compact relations approximated by homeomorphisms

A motion on a compact set is a reflexive continuous relation with homeomorphisms in the
relation meeting each of finitely many prescribed open rectangles. Both properties pass
to composition, so local motions may be assembled one at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenApproximation

variable {X : Type} [MetricSpace X]

/-- An allowed class of homeomorphisms closed under composition. -/
structure Changes (X : Type) [MetricSpace X] where
  /-- Which homeomorphisms may be used in approximations. -/
  accepts : (X ≃ₜ X) → Prop
  /-- The trivial change is allowed. -/
  refl : accepts (Homeomorph.refl X)
  /-- Allowed changes compose. -/
  trans : ∀ {f g}, accepts f → accepts g → accepts (f.trans g)

/-- A relation meets an open rectangle within its parameter domain. -/
def Family.Hits {A B : Set X} (D : Family A B) (U V : Set X) : Prop :=
  ∃ x ∈ B, x ∈ U ∧ (D.value x ∩ V).Nonempty

/-- The finite test for approximability by homeomorphisms supported inside the set. -/
def Approximable (G : Changes X) {B : Set X} (D : Family B B) : Prop :=
  ∀ {ι : Type} [Finite ι] (U V : ι → Set X), (∀ i, IsOpen (U i)) → (∀ i, IsOpen (V i)) →
    (∀ i, D.Hits (U i) (V i)) → ∃ h : X ≃ₜ X, G.accepts h ∧
      (∀ x, x ∉ interior B → h x = x) ∧ (∀ x ∈ B, h x ∈ D.value x) ∧
        ∀ i, ∃ x ∈ B, x ∈ U i ∧ h x ∈ V i

/-- An approximable motion is reflexive, so including an extra step can only enlarge
the sets of accessible points. -/
structure Motion (G : Changes X) (B : Set X) extends Family B B where
  /-- The motion allows standing still. -/
  refl : ∀ x ∈ B, x ∈ value x
  /-- Approximation by permitted homeomorphisms. -/
  approx : Approximable G toFamily

variable {G : Changes X} {B : Set X}

namespace Family

/-- The graph of a closed compact-valued family on a compact parameter set. -/
theorem compact_graph {A : Set X} (D : Family A B) (ha : IsCompact A) (hb : IsCompact B) :
    IsCompact {p : X × X | p.1 ∈ B ∧ p.2 ∈ D.value p.1} :=
  (hb.prod ha).of_isClosed_subset D.closed fun _ h ↦ ⟨h.1, D.subset _ h.1 h.2⟩

/-- Compose two continuous relations on a compact set, in order from left to right. -/
def trans (D E : Family B B) (hb : IsCompact B) : Family B B where
  value x := {z | ∃ y ∈ D.value x, z ∈ E.value y}
  closed := by
    let s := {p : (X × X) × X | p.1.1 ∈ B ∧ p.2 ∈ D.value p.1.1}
    let t := {p : (X × X) × X | p.2 ∈ B ∧ p.1.2 ∈ E.value p.2}
    have hs : IsClosed s := D.closed.preimage (continuous_fst.fst.prodMk continuous_snd)
    have ht : IsClosed t := E.closed.preimage (continuous_snd.prodMk continuous_fst.snd)
    have hc : IsCompact (s ∩ t) := by
      apply ((hb.prod hb).prod hb).of_isClosed_subset (hs.inter ht)
      exact fun _ h ↦ ⟨⟨h.1.1, E.subset _ h.2.1 h.2.2⟩, h.2.1⟩
    convert (hc.image continuous_fst).isClosed using 1
    ext ⟨x, z⟩
    constructor
    · rintro ⟨hx, y, hy, hz⟩
      exact ⟨((x, z), y), ⟨⟨hx, hy⟩, D.subset _ hx hy, hz⟩, rfl⟩
    · rintro ⟨⟨p, y⟩, ⟨⟨hx, hy⟩, _, hz⟩, he⟩
      change p = _ at he
      subst p
      exact ⟨hx, y, hy, hz⟩
  lower := by
    rintro x hx U hU ⟨z, ⟨y, hy, hz⟩, hzu⟩
    obtain ⟨V, hV, hyV, hv⟩ := E.lower y (D.subset _ hx hy) U hU ⟨z, hz, hzu⟩
    obtain ⟨W, hW, hxW, hw⟩ := D.lower x hx V hV ⟨y, hy, hyV⟩
    refine ⟨W, hW, hxW, ?_⟩
    intro a ha hab
    obtain ⟨b, hb', hbV⟩ := hw a ha hab
    obtain ⟨c, hc, hcU⟩ := hv b hbV (D.subset _ hab hb')
    exact ⟨c, ⟨b, hb', hc⟩, hcU⟩
  subset := by
    rintro x hx _ ⟨y, hy, hz⟩
    exact E.subset _ (D.subset _ hx hy) hz
  nonempty := by
    intro x hx
    obtain ⟨y, hy⟩ := D.nonempty x hx
    obtain ⟨z, hz⟩ := E.nonempty y (D.subset _ hx hy)
    exact ⟨z, y, hy, hz⟩

end Family

/-- The finite approximation test is stable under composition. -/
theorem Approximable.trans {D E : Family B B} (hD : Approximable G D) (hE : Approximable G E)
    (hb : IsCompact B) : Approximable G (D.trans E hb) := by
  intro ι _ U V hU hV hh
  have aux (i) : ∃ W : Set X, IsOpen W ∧ D.Hits (U i) W ∧
      ∀ y ∈ W, y ∈ B → (E.value y ∩ V i).Nonempty := by
    obtain ⟨x, hx, hxu, z, ⟨y, hy, hz⟩, hzv⟩ := hh i
    obtain ⟨W, hW, hyW, hw⟩ := E.lower y (D.subset _ hx hy) _ (hV i) ⟨z, hz, hzv⟩
    exact ⟨W, hW, ⟨x, hx, hxu, y, hy, hyW⟩, hw⟩
  choose W hW hw hw' using aux
  obtain ⟨f, hf, hf', hf'', hhit⟩ := hD U W hU hW hw
  have he (i) : E.Hits (f '' U i) (V i) := by
    obtain ⟨x, hx, hxU, hfx⟩ := hhit i
    have hfx' := D.subset _ hx (hf'' x hx)
    exact ⟨f x, hfx', mem_image_of_mem _ hxU, hw' i _ hfx hfx'⟩
  obtain ⟨g, hg, hg', hg'', ghit⟩ :=
    hE (fun i ↦ f '' U i) V (fun i ↦ f.isOpenMap _ (hU i)) hV he
  refine ⟨f.trans g, G.trans hf hg, fun x hx ↦ by simp [hf' _ hx, hg' _ hx],
    fun x hx ↦ ⟨f x, hf'' x hx, hg'' _ (D.subset _ hx (hf'' x hx))⟩, ?_⟩
  intro i
  obtain ⟨_, hy, ⟨x, hx, rfl⟩, hv⟩ := ghit i
  refine ⟨x, ?_, hx, hv⟩
  exact by_contra fun hn ↦ hn (hf' x (fun h ↦ hn (interior_subset h)) ▸ hy)

namespace Motion

/-- The identity motion. -/
def identity (G : Changes X) (hb : IsCompact B) : Motion G B where
  value x := {x}
  closed := (hb.isClosed.preimage continuous_fst).inter
    (isClosed_eq continuous_snd continuous_fst)
  lower := by
    rintro y _ U hu ⟨_, rfl, h⟩
    exact ⟨U, hu, h, fun z hz _ ↦ ⟨z, rfl, hz⟩⟩
  subset _ h := singleton_subset_iff.mpr h
  nonempty _ _ := singleton_nonempty _
  refl _ _ := rfl
  approx := by
    intro ι _ U V _ _ h
    refine ⟨Homeomorph.refl X, G.refl, fun _ _ ↦ rfl, fun _ _ ↦ rfl, ?_⟩
    intro i
    obtain ⟨x, hx, hu, _, rfl, hv⟩ := h i
    exact ⟨_, hx, hu, hv⟩

/-- Successive motions define another motion. -/
def trans (D E : Motion G B) (hb : IsCompact B) : Motion G B where
  toFamily := D.toFamily.trans E.toFamily hb
  refl x hx := ⟨x, D.refl x hx, E.refl x hx⟩
  approx := Approximable.trans D.approx E.approx hb

/-- All nontrivial pairs have both endpoints in the supporting set. -/
def Within (D : Motion G B) (S : Set X) : Prop :=
  ∀ x ∈ B, ∀ y ∈ D.value x, y = x ∨ (x ∈ S ∧ y ∈ S)

/-- The composition of motions supported in a set is supported there. -/
theorem Within.trans {D E : Motion G B} {S : Set X} (hD : D.Within S) (hE : E.Within S)
    (hb : IsCompact B) : (D.trans E hb).Within S := by
  rintro x hx z ⟨y, hy, hz⟩
  have h := hE y (D.subset _ hx hy) z hz
  rcases hD x hx y hy with rfl | h'
  · exact h
  · rcases h with rfl | h
    · exact Or.inr h'
    · exact Or.inr ⟨h'.1, h.2⟩

end Motion

end TopologyByExample.OpenApproximation
