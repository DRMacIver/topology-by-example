/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.Punctures.Stages

/-!
# Avoiding approaches to a boundary from earlier levels

If earlier levels approach a boundary, color the levels recursively so
that an approach from the opposite color exists. In the closure of one
color, a point of the opposite color on the boundary can be replaced by
a point of countable character. Keep one nonzero difference below the
next cut, so all sufficiently near points of the first color are on
strictly earlier levels. Such approaches cannot occur stationarily.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CoherentNormality.Punctures.Stages

open Set Filter Cardinal Topology

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {Γ X : Type} [TopologicalSpace X] (D : Stages Γ X)

private theorem no_opposite [T2Space X] [CompletelyNormalSpace X]
    (hF : FirstCountableCwh) (hG : HasPoints X) (H : Set X) (hh : H ⊆ D.W) :
    ∃ h : Ω → Ω, ∀ a, ClosedAt h a →
      H ∩ D.U (after D.g a) ⊆ D.earlier a → Disjoint (D.level a) (closure H) := by
  let S := {a | H ∩ D.U (after D.g a) ⊆ D.earlier a ∧
    (D.level a ∩ closure H).Nonempty}
  let Z := closure H
  have hz : IsCompact Z := D.compact.of_isClosed_subset isClosed_closure
    (closure_minimal ((hh.trans D.sub_W).trans sdiff_subset) D.compact.isClosed)
  have hp (a : S) : ∃ d : Z, (𝓝 d).IsCountablyGenerated ∧ d.val ≠ D.t ∧
      (∀ i, D.r i < a.val → D.e d i = D.e D.t i) ∧ d.val ∈ D.U (after D.g a.val) := by
    obtain ⟨x, hx, hxZ⟩ := a.property.2
    obtain ⟨i, hi, hx'⟩ := (mem_after hx).2
    obtain ⟨d, hχ, ht, hd, hd'⟩ :=
      hG.select D.emb.continuous hz hxZ hx.2.2.2 i hx'
    exact ⟨d, hχ, ht, hd, i, hi, hd'⟩
  choose d hχ ht hd hu using hp
  let L (b : Ω) := D.V (after D.g b)
  have ha (a : S) : (d a).val ∈ closure ((⋃ b < a.val, L b) ∩ Z) := by
    refine mem_closure_iff.mpr fun O ho hdO ↦ ?_
    obtain ⟨x, ⟨hx, hxu⟩, hxH⟩ := mem_closure_iff.mp
      (show (d a).val ∈ closure H from (d a).property)
      (O ∩ D.U _) (ho.inter (D.open_U _)) ⟨hdO, hu a⟩
    obtain ⟨b, hb, hl⟩ := mem_iUnion₂.mp (a.property.1 ⟨hxH, hxu⟩)
    exact ⟨x, hx, mem_iUnion₂.mpr ⟨b, hb, mem_after hl⟩, subset_closure hxH⟩
  obtain ⟨h, hh⟩ := no_earlier hF D.emb D.supp D.r hz d hχ ht hd L
    (fun _ ↦ D.sigma_V _) (fun _ ↦ D.notMem_V _) ha
  exact ⟨h, fun a hc hs ↦ disjoint_left.mpr fun x hx hx' ↦
    hh a ⟨hs, x, hx, hx'⟩ hc⟩

/-- Split into two unions of levels. At a level touched by its predecessors,
one may take the approach from the opposite color alone. -/
private theorem two_colors :
    ∃ P Q : Set X, P ⊆ D.W ∧ Q ⊆ D.W ∧ ∀ a, (D.level a ∩ closure (D.earlier a)).Nonempty →
      (P ∩ D.U (after D.g a) ⊆ D.earlier a ∧ (D.level a ∩ closure P).Nonempty) ∨
      (Q ∩ D.U (after D.g a) ⊆ D.earlier a ∧ (D.level a ∩ closure Q).Nonempty) := by
  let step (a : Ω) (old : ∀ b < a, Prop) :=
    (D.level a ∩ closure {x | ∃ b, ∃ hb : b < a, ¬old b hb ∧ x ∈ D.level b}).Nonempty
  let c : Ω → Prop := wellFounded_lt.fix step
  have hc (a : Ω) : c a ↔
      (D.level a ∩ closure {x | ∃ b, ∃ _ : b < a, ¬c b ∧ x ∈ D.level b}).Nonempty :=
    iff_of_eq (wellFounded_lt.fix_eq step a)
  let P := {x | ∃ b, ¬c b ∧ x ∈ D.level b}
  let Q := {x | ∃ b, c b ∧ x ∈ D.level b}
  refine ⟨P, Q, ?_, ?_, fun a ha ↦ ?_⟩
  · rintro _ ⟨b, -, hx⟩
    exact mem_iUnion.mpr ⟨b, hx⟩
  · rintro _ ⟨b, -, hx⟩
    exact mem_iUnion.mpr ⟨b, hx⟩
  have hu {x : X} {b : Ω} (hx : x ∈ D.level b) (hv : x ∈ D.U (after D.g a)) :
      b ≤ a := le_of_not_gt fun h ↦ (lt_of_mem hx hv).not_ge (hx.1.after_le h)
  by_cases h : c a
  · obtain ⟨x, hx, he⟩ := (hc a).mp h
    left
    refine ⟨?_, x, hx, closure_mono ?_ he⟩
    · rintro _ ⟨⟨b, hb, hl⟩, hv⟩
      exact mem_iUnion₂.mpr ⟨b, lt_of_le_of_ne (hu hl hv) (fun h' ↦ hb (h' ▸ h)), hl⟩
    · rintro _ ⟨b, -, hb, hl⟩
      exact ⟨b, hb, hl⟩
  right
  refine ⟨?_, ?_⟩
  · rintro _ ⟨⟨b, hb, hl⟩, hv⟩
    exact mem_iUnion₂.mpr ⟨b, lt_of_le_of_ne (hu hl hv) (fun h' ↦ h (h' ▸ hb)), hl⟩
  let R := {x | ∃ b, ∃ _ : b < a, ¬c b ∧ x ∈ D.level b}
  have hr : D.earlier a ⊆ R ∪ Q := by
    intro x hx
    obtain ⟨b, hb, hl⟩ := mem_iUnion₂.mp hx
    by_cases h : c b
    · exact Or.inr ⟨b, h, hl⟩
    exact Or.inl ⟨b, hb, h, hl⟩
  obtain ⟨x, hx, hx'⟩ := ha
  have hm := closure_mono hr hx'
  rw [closure_union] at hm
  exact ⟨x, hx, hm.resolve_left fun hy ↦ h ((hc a).mpr ⟨x, hx, hy⟩)⟩

/-- At a club of cuts, the boundary misses the closure of all earlier boundaries. -/
theorem cleared [T2Space X] [CompletelyNormalSpace X] (hF : FirstCountableCwh)
    (hG : HasPoints X) :
    ∃ h : Ω → Ω, ∀ a, ClosedAt h a →
      ClosedAt D.g a ∧ Disjoint (D.level a) (closure (D.earlier a)) := by
  obtain ⟨P, Q, hp, hq, hc⟩ := D.two_colors
  obtain ⟨f, hf⟩ := D.no_opposite hF hG P hp
  obtain ⟨g, hg⟩ := D.no_opposite hF hG Q hq
  refine ⟨fun b ↦ max (D.g b) (max (f b) (g b)), fun a ha ↦ ⟨ha.left, ?_⟩⟩
  apply disjoint_left.mpr
  intro x hx hx'
  rcases hc a ⟨x, hx, hx'⟩ with ⟨h, y, hy, hy'⟩ | ⟨h, y, hy, hy'⟩
  · exact disjoint_left.mp (hf a ha.right.left h) hy hy'
  exact disjoint_left.mp (hg a ha.right.right h) hy hy'

end TopologyByExample.CoherentNormality.Punctures.Stages
