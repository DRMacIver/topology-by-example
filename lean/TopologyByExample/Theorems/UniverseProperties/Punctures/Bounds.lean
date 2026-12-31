/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.Punctures.Steps

/-!
# Closures of σ-compact sets in a punctured compactum

If the closure escapes every initial segment, then after fixing the
early coordinates equal to the center we can still choose a point of
countable character different from the center. This contradicts the
restriction on approaches from earlier σ-compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CoherentNormality.Punctures

open Set Filter Cardinal Topology

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {Γ X : Type} [TopologicalSpace X] [T2Space X] [CompletelyNormalSpace X]
  {t : X} {B : Set X} {e : X → Γ → ℝ}

/-- A σ-compact subset missing the center has closure away from the center
already visible on some countable initial segment. -/
theorem closure_bound (hF : FirstCountableCwh) (hG : HasPoints X)
    (he : IsEmbedding e) (hs : ∀ x, {i | e x i ≠ 0}.Countable) (r : Γ ↪ Ω)
    (hb : IsCompact B) {V : Set X} (hvb : V ⊆ B) (hv : IsSigmaCompact V)
    (ht : t ∉ V) :
    ∃ a, closure V \ {t} ⊆ prior e r t a := by
  let Z := closure V
  have hz : IsCompact Z := hb.of_isClosed_subset isClosed_closure (closure_minimal hvb hb.isClosed)
  obtain ⟨b, -⟩ := OrdinalCombinatorics.exists_bound_of_countable (countable_empty (α := Ω))
  by_contra! hn
  have hw (a : Ioi b) : ∃ d : Z, (𝓝 d).IsCountablyGenerated ∧ d.val ≠ t ∧
      ∀ i, r i < a.val → e d i = e t i := by
    obtain ⟨x, hx, hp⟩ := not_subset.mp (hn a.val)
    have hγ : ∃ i, e x i ≠ e t i := by
      by_contra! heq
      exact hx.2 (he.injective (funext heq))
    obtain ⟨γ, hγ⟩ := hγ
    obtain ⟨d, hχ, hne, hd, -⟩ := hG.select he.continuous hz hx.1 hp γ hγ
    exact ⟨d, hχ, hne, hd⟩
  choose d hχ hd hi using hw
  have ha (a : Ioi b) : (d a).val ∈ closure ((⋃ _c < a.val, V) ∩ Z) :=
    closure_mono (show V ⊆ (⋃ _c < a.val, V) ∩ Z from
      fun x hx ↦ ⟨mem_iUnion₂.mpr ⟨b, a.property, hx⟩, subset_closure hx⟩) (d a).property
  obtain ⟨h, hh⟩ := no_earlier hF he hs r hz d hχ hd hi
    (fun _ ↦ V) (fun _ ↦ hv) (fun _ ↦ ht) ha
  exact hh (after h b) (lt_after h b) (closedAt_after h b)

/-- The initial segments have simultaneous closure bounds. -/
theorem exists_growth (hF : FirstCountableCwh) (hG : HasPoints X)
    (he : IsEmbedding e) (hs : ∀ x, {i | e x i ≠ 0}.Countable) (r : Γ ↪ Ω)
    (hb : IsCompact B) (t : X) :
    ∃ g : Ω → Ω, ∀ a, closure (B ∩ prior e r t a) \ {t} ⊆ prior e r t (g a) := by
  choose g hg using fun a ↦ closure_bound hF hG he hs r hb inter_subset_left
    (compact_prior he.continuous r t hb a) (fun h ↦ notMem_prior t a h.2)
  exact ⟨g, hg⟩

end TopologyByExample.CoherentNormality.Punctures
