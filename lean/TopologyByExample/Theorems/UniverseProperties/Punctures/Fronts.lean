/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.Punctures.Discreteness
public import TopologyByExample.Theorems.UniverseProperties.Punctures.Heights

/-!
# Approaches to points of countable character from earlier sets

Choose points approaching only the center outside their own coordinate
blocks. If they are approached from earlier σ-compact sets, their indices
avoid a club. Indeed take locally finite expansions after deleting the
center. At any stage, only countably many expansions can meet its set.
Closing under these countable bounds eliminates earlier approaches.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CoherentNormality.Punctures

open Set Filter Cardinal Topology

local notation "Ω" => OrdinalCombinatorics.OmegaOne

open OrdinalCombinatorics (exists_bound_of_countable)

variable {Γ X : Type} [TopologicalSpace X] {t : X} {Z : Set X}
  {e : X → Γ → ℝ} {S : Set Ω}

omit [TopologicalSpace X] in
private theorem thin (r : Γ → Ω) (hs : ∀ x, {i | e x i ≠ 0}.Countable)
    (t : X) (d : S → Z) (hi : ∀ a : S, ∀ i, r i < a.val → e (d a) i = e t i) :
    ∃ h : Ω → Ω, ∀ a b : S, ClosedAt h a.val → ClosedAt h b.val →
      ∀ i, e (d a) i ≠ e t i → e (d b) i ≠ e t i → a = b := by
  have hc (a : S) : {i | e (d a) i ≠ e t i}.Countable := by
    refine ((hs (d a)).union (hs t)).mono fun i h ↦ or_iff_not_imp_left.mpr ?_
    exact fun hz hz' ↦ h ((not_ne_iff.mp hz).trans hz'.symm)
  choose g hg using fun a ↦ exists_bound_of_countable ((hc a).image r)
  let h := Function.extend (Subtype.val : S → Ω) g id
  have hlt (a b : S) (hab : a < b) (hb : ClosedAt h b.val)
      (i : Γ) (ha : e (d a) i ≠ e t i) : e (d b) i = e t i := by
    have he : h a.val = g a := Subtype.val_injective.extend_apply g id a
    exact hi b i ((show r i < g a from hg a ⟨i, ha, rfl⟩).trans
      (he ▸ hb a.val hab))
  refine ⟨h, fun a b ha hb i hai hbi ↦ ?_⟩
  rcases lt_trichotomy a b with h | h | h
  · exact (hbi (hlt _ _ h hb i hai)).elim
  · exact h
  · exact (hai (hlt _ _ h ha i hbi)).elim

/-- At club many heights there is no selected point with all its differences
above that height lying in the closure of earlier σ-compact sets. -/
theorem no_earlier [T2Space X] [CompletelyNormalSpace X] (hF : FirstCountableCwh)
    (he : IsEmbedding e) (hs : ∀ x, {i | e x i ≠ 0}.Countable) (r : Γ → Ω)
    (hz : IsCompact Z) (d : S → Z)
    (hχ : ∀ a, (𝓝 (d a)).IsCountablyGenerated) (ht : ∀ a, (d a).val ≠ t)
    (hi : ∀ a : S, ∀ i, r i < a.val → e (d a) i = e t i)
    (L : Ω → Set X) (hl : ∀ b, IsSigmaCompact (L b)) (ho : ∀ b, t ∉ L b)
    (ha : ∀ a : S, (d a).val ∈ closure ((⋃ b < a.val, L b) ∩ Z)) :
    ∃ h : Ω → Ω, ∀ a ∈ S, ¬ClosedAt h a := by
  obtain ⟨g, hg⟩ := thin r hs t d hi
  let R := {a | a ∈ S ∧ ClosedAt g a}
  let f (a : R) : S := ⟨a.val, a.property.1⟩
  have hc : #R ≤ ℵ₁ := (mk_set_le R).trans (by simp [Cardinal.mk_toType])
  obtain ⟨U, hu, hU⟩ := expand_disjoint hF he hz (d ∘ f) hc (fun i ↦ ht (f i))
    (fun i j k h h' ↦ Subtype.ext (congrArg (fun a : S ↦ a.val)
      (hg (f i) (f j) i.property.2 j.property.2 k h h'))) (fun i ↦ hχ (f i))
  choose h hh using fun b ↦ exists_bound_of_countable
    ((hU _ (hl b) (ho b)).image Subtype.val)
  refine ⟨fun b ↦ max (g b) (h b), fun a ha' hc ↦ ?_⟩
  let i : R := ⟨a, ha', hc.left⟩
  obtain ⟨x, hx, hx', hxZ⟩ :=
    mem_closure_iff.mp (ha (f i)) (U i) (hu i).1 (hu i).2
  obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.mp hx'
  exact (hc.right b hb).not_ge (show a < h b from hh b ⟨i, ⟨x, ⟨hx, hxb⟩, hxZ⟩, rfl⟩).le

end TopologyByExample.CoherentNormality.Punctures
