/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Catalogue

/-!
# Taking the first array representing a germ

Keep the first array in the catalogue in which a germ occurs and use
its transversal to choose the parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Germ

open CaptureVertices Partition

variable {A E P U r w c f g h x y z t v k a d η : ZFSet.{u}}

/-- A germ has a presentation before a given ordinal. -/
def Earlier (S A E r η f x : ZFSet.{u}) : Prop :=
  ∃ g ∈ A, apply r g ∈ η ∧ ∃ y ∈ S, same E f g x y

/-- The proposed representative belongs to the first available array. -/
def Represents (S A E r c f x g y : ZFSet.{u}) : Prop :=
  g ∈ A ∧ y ∈ apply c g ∧ same E f g x y ∧ ¬ Earlier S A E r (apply r g) f x

/-- A representative is a configuration. -/
theorem Represents.param (p : Represents S A E r c f x g y)
    (H : Catalogue V S X B A E P r w c) (a : Algebra S B) : y ∈ S :=
  a.sub (H.picks p.1).mem p.2.1

namespace Catalogue

variable (C : Catalogue V S X B A E P r w c)

include C

/-- The first available array depends only on the germ. -/
theorem change (a : Algebra S B) (hf : f ∈ A) (hh : h ∈ A) (hx : x ∈ S) (hz : z ∈ S)
    (p : Represents S A E r c f x g y) (q : same E f h x z) :
    Represents S A E r c h z g y := by
  have hy := p.param C a
  obtain ⟨h₁, h₂, he, hn⟩ := p
  refine ⟨h₁, h₂, C.trans hh hf h₁ hz hx hy (C.symm hf hh hx hz q) he, ?_⟩
  rintro ⟨v, hv, hv', u, hu, eq⟩
  exact hn ⟨v, hv, hv', u, hu, C.trans hf hh hv hx hz hu q eq⟩

/-- Every germ has a presentation. -/
theorem represents (a : Algebra S B) (hf : f ∈ A) (hx : x ∈ S) :
    ∃ g y, Represents S A E r c f x g y := by
  have step (η) (p : Earlier S A E r η f x) :
      ∃ g y, Represents S A E r c f x g y := by
    induction η using ZFSet.inductionOn with
    | h η ih =>
      obtain ⟨g, hg, hi, y, hy, he⟩ := p
      by_cases hp : Earlier S A E r (apply r g) f x
      · exact ih _ hi hp
      obtain ⟨t, ht, het⟩ := (C.picks hg).hits y hy
      have ht' := a.sub (C.picks hg).mem ht
      exact ⟨g, t, hg, ht, C.trans hf hg hg hx hy ht' he het, hp⟩
  exact step _ ⟨f, hf, C.rank hf, x, hx, C.refl hf hx⟩

/-- There is only one chosen presentation of a germ. -/
theorem unique_repr (a : Algebra S B) (hf : f ∈ A) (hx : x ∈ S)
    (p : Represents S A E r c f x g y) (q : Represents S A E r c f x h z) :
    g = h ∧ y = z := by
  have h₁ := isOrdinal_aleph1In (M := V)
  have hy := p.param C a
  have hz := q.param C a
  rcases (h₁.mem (C.rank p.1)).mem_trichotomous (h₁.mem (C.rank q.1)) with e | e | e
  · exact (q.2.2.2 ⟨_, p.1, e, _, hy, p.2.2.1⟩).elim
  · obtain rfl := C.index.apply_inj p.1 q.1 e
    exact ⟨rfl, (C.picks p.1).unique p.2.1 q.2.1 (C.trans p.1 hf p.1 hy hx hz
      (C.symm hf p.1 hx hy p.2.2.1) q.2.2.1)⟩
  exact (p.2.2.2 ⟨_, q.1, e, _, hz, q.2.2.1⟩).elim

/-- A new presentation never has to search beyond the input index. -/
theorem below (p : Represents S A E r c f x g y) (hf : f ∈ A) (hx : x ∈ S) :
    apply r g ∈ insert (apply r f) (apply r f) := by
  have h₁ := isOrdinal_aleph1In (M := V)
  rcases (h₁.mem (C.rank p.1)).mem_trichotomous (h₁.mem (C.rank hf)) with e | e | e
  · exact ZFSet.mem_insert_of_mem _ e
  · exact ZFSet.mem_insert_iff.mpr (.inl e)
  exact (p.2.2.2 ⟨_, hf, e, _, hx, C.refl hf hx⟩).elim

end Catalogue

end Germ

end TopologyByExample.Forcing.CaptureSmall
