/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaReplacement.Reading
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Writing sequences from spaces without separation

An injection that reads converging sets need not read sequences
if the target is Hausdorff and a constant sequence in the source
has more than one limit. At the chosen limit collapse every
point in the intersection of its neighbourhoods to the limit label.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology OnePoint

namespace TopologyByExample.Alpha.SimulatesOn

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {x : X} {D : Set X} {A : Set (Set ℕ)}

/-- Collapse all constant sequences converging to x. -/
theorem of_set_injection [T1Space Y] {i : X → Y} (hi : Injective i)
    (he : ∀ S : Set X, Converges (i x) (i '' S) ↔ Converges x S) :
    SimulatesOn x D Y := by
  classical
  let P (b : X) := ∀ U ∈ 𝓝 x, b ∈ U
  have px : P x := fun _ hu ↦ mem_of_mem_nhds hu
  let f (b) := if P b then i x else i b
  have hf : f x = i x := ite_eq_left px
  have ha (S : Set X) : Converges (i x) (f '' S) ↔ Converges x S := by
    have hp : Converges x {b | P b} := fun U hu ↦
      finite_empty.subset fun _ hm ↦ (hm.2 (hm.1 U hu)).elim
    constructor
    · intro h
      apply (he S).mp
      refine (h.union ((he _).mpr hp)).subset ?_
      rintro _ ⟨b, hb, rfl⟩
      by_cases h : P b
      · exact .inr ⟨b, h, rfl⟩
      exact .inl ⟨b, hb, ite_eq_right h⟩
    intro h
    refine ((he _).mpr (h.union (show Converges x {x} from fun _ _ ↦
      (finite_singleton _).sdiff))).subset ?_
    rintro _ ⟨b, hb, rfl⟩
    by_cases h : P b
    · exact ⟨x, .inr rfl, (ite_eq_left h).symm⟩
    exact ⟨b, .inl hb, (ite_eq_right h).symm⟩
  refine ⟨f, fun a _ ↦ ?_⟩
  rw [hf, tendsto_iff_range (a := f ∘ a), range_comp, ha, tendsto_iff_exceptions]
  refine and_congr_right fun _ ↦ ⟨fun h b hb ↦ ?_, fun h b hb ↦ ?_⟩
  · by_cases hm : b ∈ range f
    · obtain ⟨v, rfl⟩ := hm
      have hv : ¬P v := fun h ↦ hb (ite_eq_left h)
      refine (h v hv).subset fun n hn ↦ hi ?_
      have h' : f (a n) = f v := hn
      have hv' : ¬P (a n) := fun h ↦ hb (h'.symm.trans (ite_eq_left h))
      simpa only [f, ite_eq_right hv', ite_eq_right hv] using h'
    exact finite_empty.subset fun n hn ↦ (hm ⟨a n, hn⟩).elim
  refine (h (i b) (hi.ne fun e ↦ hb (e.symm ▸ px))).subset fun n hn ↦ ?_
  exact (show f (a n) = i b by rw [show a n = b from hn]; exact ite_eq_right hb)

/-- A comparison on a larger subspace works on any supported sequence. -/
theorem of_subspace {E : Set X} (hs : D ⊆ E) (p : E)
    (h : SimulatesOn p univ Y) : SimulatesOn p.val D Y := by
  have : Nonempty E := ⟨p⟩
  let r : X → E := invFun Subtype.val
  have hr : LeftInverse r Subtype.val := leftInverse_invFun Subtype.val_injective
  obtain ⟨f, hf⟩ := h
  refine ⟨f ∘ r, fun a ha ↦ ?_⟩
  have he : Subtype.val ∘ r ∘ a = a :=
    funext fun n ↦ congrArg Subtype.val (hr ⟨a n, hs (ha n)⟩)
  have ht := hf (r ∘ a) fun n ↦ mem_univ _
  rw [IsEmbedding.subtypeVal.tendsto_nhds_iff, he] at ht
  rw [comp_apply, hr p]
  exact ht

/-- Any code for a larger subspace gives a comparison on D. -/
theorem of_code {E : Set X} (hs : D ⊆ E) {p : E} (c : Companion.Code p A) :
    SimulatesOn p.val D (OnePoint (PsiSpace A)) := by
  have := PsiSpace.t2Space c.ad.finite_inter
  exact of_subspace hs p (of_set_injection c.leftInverse.injective c.write_iff)

end TopologyByExample.Alpha.SimulatesOn
