/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.GridMarks
public import TopologyByExample.Theorems.CoreBase.TimeExtension
import Mathlib.Analysis.Real.Cardinality

/-!
# Transporting active sites along a section

Two different arrangements of active sites control convergence. In the first, each
of the sites specializes to the same point. In the second, the point belongs to the
closure of the sites, but none specializes to it. Both arrangements persist after
enlarging the time coordinate. The same section also transports the witnesses used
to find a row fixed by a homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CoreCube

/-- Conditions on the arrangement of the marked sites, independent of the cutoffs. -/
structure RowPattern (A : Design) : Prop where
  /-- A continuous real-valued function takes all values in an interval on
  the closure of the active marks. -/
  interval : ∃ t : A.B → ℝ, Continuous t ∧
    Ioo 0 1 ⊆ t '' closure (Subtype.val '' A.active)
  /-- Infinitely many active sites specialize to one point. -/
  predecessors : ∃ (b : A.B) (d : ℕ → A.D), Injective d ∧
    (∀ i, d i ∈ A.active) ∧ ∀ i, (d i).val ⤳ b

namespace RowPattern

variable {A B : Design} (h : RowPattern A)

include h

theorem active_nonempty : A.active.Nonempty := by
  obtain ⟨_, d, _, ha, _⟩ := h.predecessors
  exact ⟨d 0, ha 0⟩

theorem infinite : A.D.Infinite := by
  obtain ⟨_, _, hi, _⟩ := h.predecessors
  exact infinite_coe_iff.mp (Infinite.of_injective _ hi)

/-- Some limit of the active marks avoids all marked times, and hence is not a
specialization of any mark. -/
theorem accumulation : ∃ (b : A.B) (D : Set A.D), D ⊆ A.active ∧
    b ∈ closure (Subtype.val '' D) ∧ ∀ d ∈ D, ¬d.val ⤳ b := by
  obtain ⟨t, ht, hi⟩ := h.interval
  have hn : ¬Ioo (0 : ℝ) 1 ⊆ t '' A.D := fun hs ↦
    zero_lt_one.not_ge (Cardinal.Real.Ioo_countable_iff.mp ((A.count.image t).mono hs))
  obtain ⟨z, hz, hne⟩ := not_subset.mp hn
  obtain ⟨b, hb, he⟩ := hi hz
  exact ⟨b, A.active, Subset.rfl, hb, fun d _ hs ↦
    hne ⟨d.val, d.property, ((hs.map ht).eq).trans he⟩⟩

/-- A section preserving the sites and their activity preserves the pattern. -/
theorem lift {f : A.B → B.B} {g : B.B → A.B} (hf : Continuous f)
    (hg : Continuous g) (hgf : LeftInverse g f) (hD : MapsTo f A.D B.D)
    (ha : ∀ d ∈ A.active, (⟨f d.val, hD d.property⟩ : B.D) ∈ B.active) :
    RowPattern B := by
  let k (d : A.D) : B.D := ⟨f d.val, hD d.property⟩
  have hk : Injective k := fun _ _ e ↦ Subtype.ext (hgf.injective (congrArg Subtype.val e))
  constructor
  · obtain ⟨t, ht, hi⟩ := h.interval
    refine ⟨t ∘ g, ht.comp hg, fun z hz ↦ ?_⟩
    obtain ⟨b, hb, he⟩ := hi hz
    refine ⟨f b, ?_, (congrArg t (hgf b)).trans he⟩
    refine closure_mono ?_ (image_closure_subset_closure_image hf (mem_image_of_mem _ hb))
    rintro _ ⟨_, ⟨d, hd, rfl⟩, rfl⟩
    exact ⟨k d, ha _ hd, rfl⟩
  · obtain ⟨b, d, hi, hd, hs⟩ := h.predecessors
    exact ⟨f b, k ∘ d, hk.comp hi, fun n ↦ ha _ (hd n), fun n ↦ (hs n).map hf⟩

end RowPattern

open CoreBase

variable {F Z : Type} {v : F × Grid} {P C Q : Bool}

/-- A system of marks on the enlarged grid. The original marks persist and
additional marks may be placed freely up to time three. -/
structure TimeMarks (E : TimeExtension Z) (M : GridMarks v P C Q) where
  /-- Marked points of the enlarged grid. -/
  D : Set (E.Space v P C Q)
  /-- The family of marked sites is countable. -/
  count : D.Countable
  /-- All original marks are retained. -/
  main : MapsTo E.incl M.D D
  /-- Only rational times may be marked on the final interval. -/
  late : ∀ x ∈ D, 3 < x.val.1.time → x.val.1 ∈ CoreBase.Space.marks v P C Q
  /-- The set of active sites. -/
  active : Set D
  /-- All original active sites remain active. -/
  persists : ∀ d ∈ M.active, (⟨E.incl d.val, main d.property⟩ : D) ∈ active
  /-- Heights distinguishing all rows. -/
  code : D × ℕ ↪ ℕ
  /-- Site of the first attachment. -/
  p : D
  /-- Site of the second attachment. -/
  q : D

variable [TopologicalSpace F] [TopologicalSpace Z]
  {E : TimeExtension Z} {M : GridMarks v P C Q}

theorem GridMarks.pattern (M : GridMarks v P C Q) (u : Bool) : RowPattern (M.design u) :=
  ⟨⟨_, CoreBase.Space.continuous_time, M.interval⟩, M.predecessors⟩

namespace TimeMarks

/-- Design on the enlarged grid. -/
abbrev design (N : TimeMarks E M) (u : Bool) : Design where
  B := E.Space v P C Q
  top := inferInstance
  D := N.D
  count := N.count
  active := N.active
  uniform := u
  code := N.code
  p := N.p
  q := N.q

theorem pattern (N : TimeMarks E M) (u : Bool) : RowPattern (N.design u) :=
  (M.pattern u).lift E.continuous_incl E.continuous_proj (fun _ ↦ rfl) N.main N.persists

end TimeMarks

end TopologyByExample.CoreCube
