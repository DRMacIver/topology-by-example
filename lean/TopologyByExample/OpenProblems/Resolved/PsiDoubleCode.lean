/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Resolved.CpRealSupport
import TopologyByExample.Theorems.CpExtraDensity
import Mathlib.Tactic.Choose

/-!
# Coding a continuous functional on Cₚ(X)

For each strict rational sublevel set choose an ambient open set of
the full product. Its closure is controlled by countably many coordinates
by the countable chain condition. Use a common enumeration of all these
coordinates and record which basic opens in the countable product miss
each projected open set. This code compares functionals even when their
coordinate lists are different.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.PsiDouble

variable {X : Type}

private theorem support {U : Set (X → ℝ)} (ho : IsOpen U) :
    ∃ D : Set X, D.Countable ∧ ∀ z ∈ U, ∀ w, (∀ x ∈ D, z x = w x) → w ∈ closure U := by
  let J (_ : X) := (univ : Set ℝ)
  let p (g : ∀ x, J x) (x : X) := (g x).val
  let j (g : X → ℝ) (x : X) : J x := ⟨g x, trivial⟩
  have hp : Continuous p :=
    continuous_pi fun x => continuous_subtypeVal.comp (continuous_apply x)
  obtain ⟨D, hd, h⟩ := CpReal.support_open (J := J) (ho.preimage hp)
  refine ⟨D, hd, fun z hz w hw => ?_⟩
  have hmem : j w ∈ closure (p ⁻¹' U) :=
    h (j z) hz (j w) fun x hx => Subtype.ext (hw x hx)
  exact closure_mono (image_preimage_subset p U)
    (image_closure_subset_closure_image hp ⟨_, hmem, rfl⟩)

private def readAt (s : ℕ → X) (g : X → ℝ) (n : ℕ) := g (s n)

private theorem lift {U : Set (X → ℝ)} {D : Set X}
    (h : ∀ z ∈ U, ∀ w, (∀ x ∈ D, z x = w x) → w ∈ closure U)
    {s : ℕ → X} (hs : D ⊆ range s) (w : X → ℝ)
    (hw : readAt s w ∈ closure (readAt s '' U)) : w ∈ closure U := by
  classical
  let r (y : ℕ → ℝ) (x : X) := if x ∈ D then y (Function.invFun s x) else w x
  have hr : Continuous r := by
    apply continuous_pi
    intro x
    by_cases hx : x ∈ D
    · simp only [r, ite_eq_left hx]
      exact continuous_apply _
    · simp only [r, ite_eq_right hx]
      exact continuous_const
  have he (z : X → ℝ) (x : X) (hx : x ∈ D) : r (readAt s z) x = z x := by
    simp [r, hx, readAt, Function.invFun_eq (hs hx)]
  have he' : r (readAt s w) = w := by
    funext x
    by_cases hx : x ∈ D
    · exact he w x hx
    simp [r, hx]
  have hsub : r '' (readAt s '' U) ⊆ closure U := by
    rintro _ ⟨_, ⟨z, hz, rfl⟩, rfl⟩
    exact h z hz _ fun x hx => (he z x hx).symm
  exact closure_minimal hsub isClosed_closure
    (image_closure_subset_closure_image hr ⟨_, hw, he'⟩)

variable [TopologicalSpace X] [T35Space X]

private theorem dense : DenseRange (Subtype.val : CpSpace X → X → ℝ) := by
  intro z
  refine closure_mono ?_ (PointwiseFunctionSpace.denseRange_toFun z)
  rintro _ ⟨f, rfl⟩
  exact ⟨⟨f.toFun, f.toContinuousMap.continuous⟩, rfl⟩

private theorem lower (f : CpSpace (CpSpace X)) (q : ℚ) :
    ∃ (U : Set (X → ℝ)) (D : Set X), D.Countable ∧
      (∀ g : CpSpace X, f.val g < q → g.val ∈ U) ∧
      ∀ s : ℕ → X, D ⊆ range s → ∀ g : CpSpace X,
        readAt s g.val ∈ closure (readAt s '' U) → f.val g ≤ q := by
  obtain ⟨U, ho, he⟩ := isOpen_induced_iff.mp (isOpen_Iio.preimage f.property :
    IsOpen (f.val ⁻¹' Iio (q : ℝ)))
  obtain ⟨D, hc, hd⟩ := support ho
  let p (g : CpSpace X) := g.val
  have hi : IsInducing p := ⟨rfl⟩
  have he' : p ⁻¹' U = f.val ⁻¹' Iio (q : ℝ) := he
  refine ⟨U, D, hc, fun g hg => show g ∈ p ⁻¹' U by rw [he']; exact hg,
    fun s hs g hg => ?_⟩
  have hin : g ∈ closure (p ⁻¹' U) := by
    rw [hi.closure_eq_preimage_closure_image]
    exact closure_minimal (dense.subset_closure_image_preimage_of_isOpen ho)
      isClosed_closure (lift hd hs g.val hg)
  rw [he'] at hin
  exact closure_minimal (preimage_mono Iio_subset_Iic_self)
    (isClosed_Iic.preimage f.property) hin

/-- One sequence of labels in X and one real code per functional are enough
to compare evaluations across different label sequences. -/
public theorem codes [Nonempty X] :
    ∃ (s : CpSpace (CpSpace X) → ℕ → X) (c : CpSpace (CpSpace X) → ℝ),
      ∀ f f' g g', c f = c f' →
        (∀ n, (g : CpSpace X).val (s f n) = (g' : CpSpace X).val (s f' n)) →
        f.val g = f'.val g' := by
  classical
  choose U D hc hop hcl using lower (X := X)
  choose s hs using fun f => countable_iff_exists_subset_range.mp (countable_iUnion (hc f))
  obtain ⟨B, hb, _, hbase⟩ := exists_countable_basis (ℕ → ℝ)
  let C (f : CpSpace (CpSpace X)) : Set (ℚ × B) :=
    {p | Disjoint p.2.val (readAt (s f) '' U f p.1)}
  have hB : Countable B := hb
  obtain ⟨e⟩ : Nonempty (Set (ℚ × B) ↪ ℝ) := by
    apply (le_def _ _).mp
    rw [mk_set, mk_real, ← two_power_aleph0]
    exact power_le_power_left two_ne_zero (mk_le_aleph0 (α := ℚ × B))
  have le (f f' : CpSpace (CpSpace X)) (g g' : CpSpace X) (he : C f = C f')
      (hm : ∀ n, g.val (s f n) = g'.val (s f' n)) : f'.val g' ≤ f.val g := by
    by_contra! hlt
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn hlt
    apply hq'.not_ge
    apply hcl f' q (s f') ((subset_iUnion _ q).trans (hs f')) g'
    by_contra hn
    obtain ⟨V, hV, hy, hv⟩ := hbase.exists_subset_of_mem_open
      (show readAt (s f') g'.val ∈ (closure (readAt (s f') '' U f' q))ᶜ from hn)
      isClosed_closure.isOpen_compl
    have hmem : (q, ⟨V, hV⟩) ∈ C f' :=
      disjoint_left.mpr fun _ h₁ h₂ => hv h₁ (subset_closure h₂)
    rw [← he] at hmem
    have heq : readAt (s f) g.val = readAt (s f') g'.val := funext hm
    exact disjoint_left.mp (show Disjoint V (readAt (s f) '' U f q) from hmem)
      hy ⟨g.val, hop f q g hq, heq⟩
  refine ⟨s, fun f => e (C f), fun f f' g g' h h' => ?_⟩
  exact le_antisymm (le f' f g' g (e.injective h).symm fun n => (h' n).symm)
    (le f f' g g' (e.injective h) h')

end TopologyByExample.OpenProblems.Resolved.PsiDouble
