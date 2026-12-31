/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BaireSpread.Selections
public import TopologyByExample.Theorems.AlphaDichotomy.Generic

/-!
# Forcing open sets with almost disjoint earlier closures

The support forcing selects an open set together with a point in it.
The side condition for that point allows earlier choices whose closures
the point avoids. Every countable part of the final family thus has
a point in a further member meeting only finitely many of its closures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.BaireSpread

universe u

variable {X : Type u} [TopologicalSpace X]

open AlphaDichotomy

namespace Selection

variable (D : Selection X)

theorem avoid (F : Set (Set (Label X))) (hf : F.Countable) :
    ∃ a, ∀ A ∈ F, ¬ D.good A → a ∉ A := by
  by_contra! h
  refine D.noCover ⟨{A ∈ F | ¬ D.good A}, hf.mono (fun _ h ↦ h.1),
    fun _ h ↦ h.2, ?_⟩
  intro a
  obtain ⟨A, ha, hn, hx⟩ := h a
  exact ⟨A, ⟨ha, hn⟩, hx⟩

theorem choose_point [BaireSpace X] (F : Set (Set (Label X))) (hf : F.Countable)
    (a : Label X) : ∃ x ∈ a.val, ∀ A ∈ F, D.good A → D.good (A ∩ side x) := by
  let H := {A ∈ F | D.good A}
  have : Countable H := (hf.mono (show H ⊆ F from fun _ h ↦ h.1)).to_subtype
  choose E he ho hr using fun A : H ↦ D.restrict A A.property.2
  let S := ⋃ A, E A
  have hl (U) (hu : U ∈ S) : IsOpen U ∧ Dense U := by
    obtain ⟨A, ha⟩ := mem_iUnion.mp hu
    exact ho A U ha
  have hd : Dense (⋂₀ S) :=
    dense_sInter_of_isOpen (fun U hu ↦ (hl U hu).1) (countable_iUnion he)
      (fun U hu ↦ (hl U hu).2)
  obtain ⟨x, hx, hy⟩ := dense_iff_inter_open.mp hd a.val a.property.1 a.property.2
  refine ⟨x, hx, fun A ha hg ↦ hr ⟨A, ha, hg⟩ x ?_⟩
  exact mem_sInter.mpr fun U hu ↦ mem_sInter.mp hy U (mem_iUnion.mpr ⟨_, hu⟩)

/-- Couple a label to the set of exteriors containing a chosen point of it. -/
def system [BaireSpace X] : AlphaDichotomy.System (Label X) where
  small A := ¬ D.good A
  good := D.good
  valid a B := ∃ x ∈ a.val, B = side x
  one := D.one
  nonempty := D.nonempty
  pick A h := D.sample A (not_not.mp h)
  solve F hf := by
    obtain ⟨a, ha⟩ := D.avoid F hf
    obtain ⟨x, hx, he⟩ := D.choose_point F hf a
    exact ⟨a, side x, ⟨x, hx, rfl⟩, ha, he⟩

/-- The family of simultaneously selected labels. -/
theorem family [BaireSpace X] (hp : SetTheory.PFAFor.{u}) (D : Selection X) :
    ∃ Y : Set (Label X), ∀ T ⊆ Y, T.Countable →
      ∃ a ∈ Y, a ∉ T ∧ ∃ x ∈ a.val, (T \ side x).Finite := by
  obtain ⟨G, hg⟩ := D.system.generic hp
  refine ⟨AlphaDichotomy.System.points G, ?_⟩
  intro T ht hc
  obtain ⟨a, ha, hn, B, ⟨x, hx, he⟩, hf⟩ := AlphaDichotomy.System.bound hg _ ht hc
  exact ⟨a, ha, hn, x, hx, he ▸ hf⟩

end Selection

/-- Repeated countable covering by closures contradicts the simultaneous selection. -/
theorem impossible [BaireSpace X] [CountableSpread X] (hp : SetTheory.PFAFor.{u})
    (D : Selection X) : False := by
  obtain ⟨Y, hy⟩ := D.family hp
  have step (T : Set (Label X)) :
      ∃ S ⊆ Y \ T, S.Countable ∧
        ∀ a ∈ Y \ T, ∀ x ∈ a.val, ∃ b ∈ S, x ∈ closure b.val := by
    obtain ⟨B, hb, he⟩ := NoS.pfa_closures hp.base (fun i : ↥(Y \ T) ↦ i.val.val)
      (fun i ↦ i.val.property.1)
    refine ⟨Subtype.val '' B, image_subset_iff.mpr (fun i _ ↦ i.property), hb.image _, ?_⟩
    intro a ha x hx
    obtain ⟨b, hb', hx'⟩ := mem_iUnion₂.mp (he (mem_iUnion.mpr ⟨⟨a, ha⟩, hx⟩))
    exact ⟨b.val, mem_image_of_mem _ hb', hx'⟩
  choose S hs hc he using step
  let f : ℕ → Set (Label X) := Nat.rec ∅ fun _ T ↦ T ∪ S T
  have hm : Monotone f := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  let T := ⋃ n, S (f n)
  obtain ⟨a, ha, hn, x, hx, hf⟩ := hy T (iUnion_subset fun n ↦
    (hs _).trans sdiff_subset) (countable_iUnion fun n ↦ hc (f n))
  have ho (n : ℕ) : a ∉ f n := by
    induction n with
    | zero => exact notMem_empty _
    | succ n ih => exact fun h ↦ h.elim ih (fun h ↦ hn (mem_iUnion.mpr ⟨n, h⟩))
  choose b hb hv using fun n ↦ he (f n) a ⟨ha, ho n⟩ x hx
  have hne {m n} (h : m < n) : b m ≠ b n := by
    intro e
    have H : b m ∈ f (m + 1) := Or.inr (hb m)
    exact (hs _ (hb n)).2 (e ▸ hm h H)
  have hi : Function.Injective b := fun i j h ↦
    (lt_trichotomy i j).resolve_left (fun e ↦ hne e h) |>.resolve_right fun e ↦ hne e h.symm
  refine infinite_range_of_injective hi (hf.subset ?_)
  rintro _ ⟨n, rfl⟩
  exact ⟨mem_iUnion.mpr ⟨n, hb n⟩, fun h ↦ h (hv n)⟩

/-- Under PFA every Baire space of countable spread has countably many
nonempty open sets refining the closures of all nonempty open sets. -/
theorem small [BaireSpace X] [CountableSpread X] (hp : SetTheory.PFAFor.{u}) :
    ChoquetSpread.Small (univ : Set X) := by
  by_contra h
  obtain ⟨D⟩ := exists_selection hp.base h
  exact impossible hp D

end TopologyByExample.BaireSpread
