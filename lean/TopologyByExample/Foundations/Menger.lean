/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Foundations.Topology
public import TopologyByExample.Foundations.Pullback
public import TopologyByExample.Forcing.Logic.MengerRules

/-!
# Menger selections indexed by the internal natural numbers

The selection proof below uses an internal map between the two sets of opens.
No sequence of choices of preimages is required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open TopologyByExample.Forcing
open MembershipModel

namespace TopologyByExample.Foundations

open MembershipModel.Topology

variable {M : MembershipModel.{u}} {X Y τ σ w : M.Domain}

/-- A literal cover by members of a given collection of sets. -/
def CoversBy (X : M.Domain) (a : Part τ) : Prop :=
  ∀ x : Elem X, ∃ U : Elem τ, U ∈ a ∧ x.val ∈ U.val

theorem coversBy_iff (X : M.Domain) (a : Part τ) :
    CoversBy X a ↔ Covers M X a.val := by
  constructor
  · intro h x hx
    obtain ⟨U, hu, e⟩ := h ⟨x, hx⟩
    exact ⟨_, hu, e⟩
  · intro h x
    obtain ⟨U, hu, e⟩ := h _ x.property
    exact ⟨⟨U, a.sub _ hu⟩, hu, e⟩

variable [M.Has .extensionality] [M.Has .powerset]

/-- The selected subfamilies are finite and their union covers X. -/
def Selection (X : M.Domain) (a c : Parts w τ) : Prop :=
  (∀ n : Elem w, c n ⊆ a n ∧ Finite M w (c n).val) ∧
    ∀ x : Elem X, ∃ (n : Elem w) (U : Elem τ), U ∈ c n ∧ x.val ∈ U.val

variable [M.Has .pairing]

theorem selection_iff (X : M.Domain) (a c : Parts w τ) :
    Selection X a c ↔
      (∀ n ∈ w, At M a.graph n fun A => At M c.graph n fun B => FinitePart M w A B) ∧
        ∀ x ∈ X, ∃ n ∈ w, At M c.graph n fun B => ∃ U ∈ B, x ∈ U := by
  apply and_congr
  · constructor
    · intro h n hn
      let i : Elem w := ⟨n, hn⟩
      exact (a.at_iff i).mpr ((c.at_iff i).mpr ⟨Part.subset_iff.mp (h i).1, (h i).2⟩)
    · intro h i
      have e := (c.at_iff i).mp ((a.at_iff i).mp (h _ i.property))
      exact ⟨Part.subset_iff.mpr e.1, e.2⟩
  · constructor
    · intro h x hx
      obtain ⟨i, U, hu, e⟩ := h ⟨x, hx⟩
      exact ⟨_, i.property, (c.at_iff i).mpr ⟨_, hu, e⟩⟩
    · intro h x
      obtain ⟨n, hn, hit⟩ := h _ x.property
      let i : Elem w := ⟨n, hn⟩
      obtain ⟨U, hu, e⟩ := (c.at_iff i).mp hit
      exact ⟨i, ⟨U, (c i).sub _ hu⟩, hu, e⟩

/-- The typed statement uses precisely the sequences quantified over in Mp. -/
theorem menger_iff :
    MengerOpen M w X τ ↔ ∀ a : Parts w τ, (∀ i, CoversBy X (a i)) →
      ∃ c : Parts w τ, Selection X a c := by
  constructor
  · intro h a cov
    obtain ⟨g, hg, e⟩ := h a.graph a.valid ((a.all_iff (Covers M X)).mpr
      fun i => (coversBy_iff X _).mp (cov i))
    exact ⟨⟨g, hg⟩, (selection_iff X a ⟨g, hg⟩).mpr e⟩
  · intro h f hf cov
    let a : Parts w τ := ⟨f, hf⟩
    obtain ⟨c, e⟩ := h a fun i => (coversBy_iff X _).mpr ((a.all_iff _).mp cov i)
    exact ⟨c.graph, c.valid, (selection_iff X a c).mp e⟩

variable [M.Has .union] [M.Has .separation]

/-- Pull each cover back, make one selection, and keep all its original members.
Injectivity of the pullback on opens makes the resulting selections finite. -/
theorem menger_transfer (hw : M.Naturals w) (f : Map X Y) (g : Map σ τ)
    (onto : f.Surjective) (inj : g.Injective)
    (pull : ∀ (x : Elem X) (U : Elem σ), x.val ∈ (g U).val ↔ (f x).val ∈ U.val)
    (h : MengerOpen M w X τ) : MengerOpen M w Y σ := by
  apply menger_iff.mpr
  intro a covers
  have cover (i : Elem w) : CoversBy X (a.image g i) := by
    intro x
    obtain ⟨U, hu, e⟩ := covers i (f x)
    rw [Parts.image_apply]
    exact ⟨g U, (g.mem_image _ _).mpr ⟨U, hu, rfl⟩, (pull x U).mpr e⟩
  obtain ⟨c, chosen, hits⟩ := menger_iff.mp h (a.image g) cover
  refine ⟨a.select g c, fun i => ⟨?_, ?_⟩, ?_⟩
  · exact fun x hx => ((a.mem_select g c i x).mp hx).1
  · exact inj.finite_of_image_subset hw (chosen i).2 fun x hx =>
      ((a.mem_select g c i x).mp hx).2
  · intro y
    obtain ⟨x, rfl⟩ := onto y
    obtain ⟨i, V, hv, e⟩ := hits x
    have hv' := (chosen i).1 V hv
    rw [Parts.image_apply] at hv'
    obtain ⟨U, hu, rfl⟩ := (g.mem_image _ _).mp hv'
    exact ⟨i, U, (a.mem_select g c i U).mpr ⟨hu, hv⟩, (pull x U).mp e⟩

/-- Construct the internal map between the two families of opens. -/
def pullOpens (f : Map X Y) (τ σ : M.Domain)
    (cont : ∀ U ∈ σ, ∃ V ∈ τ, Pullback M f.graph X U V) : Map σ τ :=
  Map.ofRelation σ τ (Pullback M f.graph X) cont (fun _ _ _ _ _ _ h k => h.unique k)

theorem pullOpens_spec (f : Map X Y) {cont} (U : Elem σ) :
    Pullback M f.graph X U.val (pullOpens f τ σ cont U).val :=
  Map.satisfies (R := Pullback M f.graph X) U

theorem menger_image (hw : M.Naturals w) (f : Map X Y) (onto : f.Surjective)
    (opens : Family M Y σ) (cont : ∀ U ∈ σ, ∃ V ∈ τ, Pullback M f.graph X U V)
    (h : MengerOpen M w X τ) : MengerOpen M w Y σ := by
  let g := pullOpens f τ σ cont
  have pull (x : Elem X) (U : Elem σ) : x.val ∈ (g U).val ↔ (f x).val ∈ U.val :=
    Pullback.point f.valid (pullOpens_spec f U) (f.edge x)
  apply menger_transfer hw f g onto _ pull h
  intro U V e
  let part (W : Elem σ) : Part Y := ⟨W.val, opens _ W.property⟩
  have same : part U = part V := by
    apply Part.ext
    intro y
    obtain ⟨x, rfl⟩ := onto y
    exact (pull x U).symm.trans (e.symm ▸ pull x V)
  exact Subtype.ext (congrArg Part.val same)

/-- A continuous surjective image of a Menger space is Menger. -/
theorem Space.Continuous.menger {S D : Space M} {f : Map S.carrier D.carrier}
    (cont : S.Continuous D f) (onto : f.Surjective) (hw : M.Naturals w)
    (h : MengerOpen M w S.carrier S.opens) : MengerOpen M w D.carrier D.opens :=
  menger_image hw f onto D.valid.1 (fun U hu =>
    ⟨_, cont ⟨U, hu⟩, f.pullback (D.part ⟨U, hu⟩)⟩) h

/-- Relational adapter for use in a model or at a forcing condition. -/
theorem continuous_image {f : M.Domain} (hw : M.Naturals w) (hf : M.Maps X Y f)
    (onto : ∀ y ∈ Y, ∃ x ∈ X, M.Edge f x y)
    (opens : Family M Y σ) (cont : ∀ U ∈ σ, ∃ V ∈ τ, Pullback M f X U V)
    (h : MengerOpen M w X τ) : MengerOpen M w Y σ := by
  apply menger_image hw ⟨f, hf⟩ _ opens cont h
  intro y
  obtain ⟨x, hx, e⟩ := onto _ y.property
  exact ⟨⟨x, hx⟩, Subtype.ext ((hf.edge_iff_eq hx).mp e).symm⟩

derive_law continuous_image
derive_forcing_law continuous_image as forced_continuous_image

end TopologyByExample.Foundations
