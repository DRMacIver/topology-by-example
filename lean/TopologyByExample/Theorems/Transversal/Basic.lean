/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaDisjoint
public import TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Full and partial transversal dichotomies

A thinning keeps infinitely many points in **each** row. In the full
dichotomy one tests whether every thinning admits a convergent set
meeting each row. In the partial dichotomy the set need only meet
infinitely many rows, which can depend on the thinning. We can then take
one point per row met to get an actual transversal. The respective
conclusions are cofinite and infinite capture on infinitely many rows.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {x : X}

/-- The full transversal dichotomy at a point. Either one can keep
cofinite parts of infinitely many rows with convergent union, or after
thinning, no convergent set meets every row. -/
def FullAt (x : X) : Prop :=
  ∀ s, Rows x s → Pairwise (Disjoint on s) →
    (∀ t : ℕ → Set X, (∀ n, t n ⊆ s n) → (∀ n, (t n).Infinite) →
      univ ∈ rowIdeal .hit x t) →
    ∃ A, Converges x A ∧ Captures s A .half

/-- The partial transversal dichotomy at a point. Either one can keep
infinite parts of infinitely many rows with convergent union, or after
thinning, no convergent set meets infinitely many rows. -/
def PartialAt (x : X) : Prop :=
  ∀ s, Rows x s → Pairwise (Disjoint on s) →
    (∀ t : ℕ → Set X, (∀ n, t n ⊆ s n) → (∀ n, (t n).Infinite) →
      ∃ A, Converges x A ∧ Captures t A .four) →
    ∃ A, Converges x A ∧ Captures s A .three

/-- The full transversal dichotomy at each point. -/
class FullTransversalDichotomy (X : Type*) [TopologicalSpace X] : Prop where
  /-- The local condition. -/
  out : ∀ x : X, FullAt x

/-- The partial transversal dichotomy at each point. -/
class PartialTransversalDichotomy (X : Type*) [TopologicalSpace X] : Prop where
  /-- The local condition. -/
  out : ∀ x : X, PartialAt x

/-- The local factorisation of α₁.₅. -/
theorem half_iff_two_full : Selects .half x ↔ Selects .two x ∧ FullAt x := by
  refine ⟨fun h ↦ ⟨h.weaken (by decide), fun s hs hd _ ↦
    selects_iff_disjoint.mp h s hs hd⟩, ?_⟩
  rintro ⟨h, hf⟩
  apply selects_iff_disjoint.mpr
  refine fun s hs hd ↦ hf s hs hd fun t ht hi ↦ ?_
  obtain ⟨A, ha, hc⟩ := selects_iff_disjoint.mp h t
    (fun i ↦ ⟨(hs i).1.mono (ht i), hi i, (hs i).2.2.subset (ht i)⟩)
    (fun i j hij ↦ (hd hij).mono (ht i) (ht j))
  exact ⟨A, ha, fun i _ ↦ (hc i).nonempty⟩

/-- The local factorisation of α₃. -/
theorem three_iff_four_partial : Selects .three x ↔ Selects .four x ∧ PartialAt x := by
  refine ⟨fun h ↦ ⟨h.weaken (by decide), fun s hs hd _ ↦
    selects_iff_disjoint.mp h s hs hd⟩, ?_⟩
  rintro ⟨h, hp⟩
  apply selects_iff_disjoint.mpr
  exact fun s hs hd ↦ hp s hs hd fun t ht hi ↦ selects_iff_disjoint.mp h t
    (fun i ↦ ⟨(hs i).1.mono (ht i), hi i, (hs i).2.2.subset (ht i)⟩)
    (fun i j hij ↦ (hd hij).mono (ht i) (ht j))

/-- Every α₁.₅ space has the full transversal dichotomy. -/
theorem full_of_half (h : Space .half X) : FullTransversalDichotomy X :=
  ⟨fun x ↦ (half_iff_two_full.mp (h.out x)).2⟩

/-- The full transversal dichotomy upgrades α₂ to α₁.₅. -/
theorem half_of_two_full (h : Space .two X) (hf : FullTransversalDichotomy X) :
    Space .half X :=
  ⟨fun x ↦ half_iff_two_full.mpr ⟨h.out x, hf.out x⟩⟩

/-- Every α₃ space has the partial transversal dichotomy. -/
theorem partial_of_three (h : Space .three X) : PartialTransversalDichotomy X :=
  ⟨fun x ↦ (three_iff_four_partial.mp (h.out x)).2⟩

/-- The partial transversal dichotomy upgrades α₄ to α₃. -/
theorem three_of_four_partial (h : Space .four X) (hp : PartialTransversalDichotomy X) :
    Space .three X :=
  ⟨fun x ↦ three_iff_four_partial.mpr ⟨h.out x, hp.out x⟩⟩

/-- Factorisation of α₁.₅ into a selection property and a dichotomy. -/
theorem space_half_iff_two_full :
    Space .half X ↔ Space .two X ∧ FullTransversalDichotomy X :=
  ⟨fun h ↦ ⟨half_two h, full_of_half h⟩, fun h ↦ half_of_two_full h.1 h.2⟩

/-- Factorisation of α₃ into a selection property and a dichotomy. -/
theorem space_three_iff_four_partial :
    Space .three X ↔ Space .four X ∧ PartialTransversalDichotomy X :=
  ⟨fun h ↦ ⟨three_four h, partial_of_three h⟩, fun h ↦ three_of_four_partial h.1 h.2⟩

end TopologyByExample.Alpha
