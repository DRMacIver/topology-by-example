/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.Punctures.Fronts
public import Mathlib.Topology.Separation.GDelta
import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# Reading the earliest differences from a center

Enumerate the coordinates by countable ordinals. The points already
differing from the center before a specified height form an open set,
σ-compact inside each compact set. In a compact space with points of
countable character in every nonempty closed Gδ, one may fix countably
many coordinates and retain such a point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CoherentNormality.Punctures

open Set Filter Cardinal Topology

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {Γ X : Type} [TopologicalSpace X] {t : X} {B : Set X}
  {e : X → Γ → ℝ} {r : Γ ↪ Ω}

/-- Every nonempty closed Gδ in each compact subspace contains a point
of countable character relative to that compact subspace. -/
def HasPoints (X : Type) [TopologicalSpace X] : Prop :=
  ∀ Z : Set X, IsCompact Z →
    ∀ P : Set Z, IsClosed P → IsGδ P → P.Nonempty →
      ∃ y ∈ P, (𝓝 y).IsCountablyGenerated

/-- Points already distinguished from the center using coordinates below `a`. -/
def prior (e : X → Γ → ℝ) (r : Γ ↪ Ω) (t : X) (a : Ω) : Set X :=
  {x | ∃ i, r i < a ∧ e x i ≠ e t i}

omit [TopologicalSpace X] in
theorem prior_mono (e : X → Γ → ℝ) (r : Γ ↪ Ω) (t : X) :
    Monotone (prior e r t) := by
  rintro a b hab x ⟨i, hi, h⟩
  exact ⟨i, hi.trans_le hab, h⟩

omit [TopologicalSpace X] in
theorem notMem_prior (t : X) (a : Ω) : t ∉ prior e r t a := by
  rintro ⟨i, -, h⟩
  exact h rfl

private theorem prior_compl (he : Continuous e) (r : Γ ↪ Ω) (t : X) (a : Ω) :
    IsClosed (prior e r t a)ᶜ ∧ IsGδ (prior e r t a)ᶜ := by
  have hc : {i | r i < a}.Countable :=
    (countable_Iic a).preimage r.injective |>.mono fun i h ↦ (show r i < a from h).le
  let V (i : Γ) := {x | e x i = e t i}
  have hV (i : Γ) : IsClosed (V i) ∧ IsGδ (V i) :=
    ⟨isClosed_eq ((continuous_apply i).comp he) continuous_const,
     (isClosed_singleton (x := e t i)).isGδ.preimage ((continuous_apply i).comp he)⟩
  have ha : (prior e r t a)ᶜ = ⋂ i ∈ {i | r i < a}, V i := by
    ext x
    simp [prior, V]
  rw [ha]
  exact ⟨isClosed_biInter fun i _ ↦ (hV i).1, IsGδ.biInter hc fun i _ ↦ (hV i).2⟩

theorem isOpen_prior (he : Continuous e) (r : Γ ↪ Ω) (t : X) (a : Ω) :
    IsOpen (prior e r t a) := isClosed_compl_iff.mp (prior_compl he r t a).1

theorem compact_prior (he : Continuous e) (r : Γ ↪ Ω) (t : X) (hb : IsCompact B) (a : Ω) :
    IsSigmaCompact (B ∩ prior e r t a) := by
  obtain ⟨V, hv, heq⟩ := (prior_compl he r t a).2.eq_iInter_nat
  refine ⟨fun n ↦ B \ V n, fun n ↦ hb.diff (hv n), ?_⟩
  rw [← sdiff_iInter, ← heq]
  exact Set.sdiff_compl

/-- Keep a difference at one specified coordinate while agreeing with the
center below the specified height. -/
theorem HasPoints.select (h : HasPoints X) (he : Continuous e) {Z : Set X}
    (hz : IsCompact Z) {a : Ω} {x : X} (hx : x ∈ Z) (hp : x ∉ prior e r t a)
    (γ : Γ) (hγ : e x γ ≠ e t γ) :
    ∃ d : Z, (𝓝 d).IsCountablyGenerated ∧ d.val ≠ t ∧
      (∀ i, r i < a → e d i = e t i) ∧ e d γ ≠ e t γ := by
  let P := (↑) ⁻¹' (prior e r t a)ᶜ ∩ {y : Z | e y γ = e x γ}
  have hv := prior_compl he r t a
  have hc : Continuous (fun y : Z ↦ e y γ) :=
    ((continuous_apply γ).comp he).comp continuous_subtypeVal
  obtain ⟨d, hd, hχ⟩ := h Z hz P
    ((hv.1.preimage continuous_subtypeVal).inter (isClosed_eq hc continuous_const))
    ((hv.2.preimage continuous_subtypeVal).inter
      ((isClosed_singleton (x := e x γ)).isGδ.preimage hc))
    ⟨⟨x, hx⟩, hp, rfl⟩
  have hne : e d γ ≠ e t γ := ne_of_eq_of_ne hd.2 hγ
  exact ⟨d, hχ, fun heq ↦ hne (by rw [heq]),
    fun i hi ↦ by_contra fun h' ↦ hd.1 ⟨i, hi, h'⟩, hne⟩

end TopologyByExample.CoherentNormality.Punctures
