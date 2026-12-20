/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN

/-!
# Homogeneous sets and reductions of open colorings

Under OCA an uncountable separable metrizable space has an uncountable homogeneous
set for either color, since some member of a countable cover must be uncountable.
On such a set the relation together with the diagonal is either universal or the
diagonal. This gives both reduction principles at once.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.OpenColoringReductions

open SpmAndArxivSurveys

private theorem soca (h : SetTheory.OCA) : AxiomSOCA := by
  intro X t hs hm hu K ho hsym
  let : MetricSpace X := metrizableSpaceMetric X
  rcases h X K ho hsym with ⟨H, hH, hh⟩ | ⟨C, hc, hind⟩
  · exact ⟨H, hH, Or.inl hh⟩
  · have hex : ∃ n, ¬ (C n).Countable := by
      by_contra! hcnt
      exact hu (hc ▸ countable_iUnion hcnt)
    obtain ⟨n, hn⟩ := hex
    exact ⟨C n, hn, Or.inr (hind n)⟩

private theorem universal {X : Type} {K : Set (X × X)} {Y : Set X}
    (h : ∀ x ∈ Y, ∀ y ∈ Y, x ≠ y → (x, y) ∈ K) :
    {p : Y × Y | (p.1.val, p.2.val) ∈ K} ∪ {p : Y × Y | p.1 = p.2} = univ := by
  apply eq_univ_of_forall
  rintro ⟨x, y⟩
  by_cases he : x = y
  · exact Or.inr he
  · exact Or.inl (h _ x.property _ y.property (fun heq => he (Subtype.ext heq)))

private theorem clopen (h : SetTheory.OCA) : ClopenReductionPrinciple := by
  intro X t hs hm hu K ho hsym
  obtain ⟨Y, hy, hhom | hhom⟩ := soca h X hu K ho hsym
  · exact ⟨Y, hy, by rw [universal hhom]; exact isClosed_univ⟩
  · refine ⟨Y, hy, ?_⟩
    have hsub : {p : Y × Y | (p.1.val, p.2.val) ∈ K} ⊆ {p : Y × Y | p.1 = p.2} := by
      rintro ⟨x, y⟩ hxy
      apply Subtype.ext
      by_contra hne
      exact hhom _ x.property _ y.property hne hxy
    rw [union_eq_self_of_subset_left hsub]
    exact isClosed_eq continuous_fst continuous_snd

private theorem dense (h : SetTheory.OCA) : DenseReductionPrinciple := by
  intro X t hs hm hu K ho hsym
  obtain ⟨Y, hy, hhom | hhom⟩ := soca h X hu K ho hsym
  · exact ⟨Y, hy, Or.inl (by rw [universal hhom]; exact dense_univ)⟩
  · exact ⟨Y, hy, Or.inr hhom⟩

/-- TBE-OP-1300 holds since OCA gives the conclusion. -/
theorem implication (h : SetTheory.OCA) : OngayValverdeOcaArsImpliesSoca :=
  fun _ => soca h

/-- TBE-OP-2991 requires the failure of SOCA. -/
theorem notClopen (h : SetTheory.OCA) : ¬ OngayValverdeClopenSocaStrictlyWeakerThanSoca :=
  fun hp => hp.2 (soca h)

/-- TBE-OP-2992 requires the failure of SOCA. -/
theorem notDense (h : SetTheory.OCA) : ¬ OngayValverdeDenseSocaStrictlyWeakerThanSoca :=
  fun hp => hp.2 (soca h)

/-- TBE-OP-3729 holds under OCA since both principles hold. -/
theorem clopenIff (h : SetTheory.OCA) : OngayValverdeClopenSocaEquivDenseReduction :=
  ⟨fun _ => dense h, fun _ X _ _ _ hu K ho _ hs => soca h X hu K ho hs⟩

/-- TBE-OP-3730 holds under OCA since both principles hold. -/
theorem denseIff (h : SetTheory.OCA) : OngayValverdeDenseSocaEquivClopenReduction :=
  ⟨fun _ => clopen h, fun _ X _ _ _ hu K ho hs _ => soca h X hu K ho hs⟩

end TopologyByExample.OpenProblems.Resolved.OpenColoringReductions
