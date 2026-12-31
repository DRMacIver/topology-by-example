/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PsiRemainder.Thin

/-!
# Meeting infinite sets and excluding unwanted functions

If a candidate function takes different values on two representatives
of the same point, combine thin subsets of the representatives into a
new member of the family. Its two distinct limits prevent continuity
at the corresponding point of the Ψ-space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.PsiRemainder

open Set Filter Topology

variable {K : Type} {c : K → OmegaOne → unitInterval}
  {d e : Frame} {p q : Ultrafilter ℕ} {A B : Set ℕ} {x : K}

/-- An infinite test set meets some member of the family infinitely often. -/
def Meets (d : Frame) (X : Set ℕ) : Prop :=
  X.Infinite → ∃ A ∈ d.sets, (A ∩ X).Infinite

/-- All free ultrafilters on a given member give the same limit of `f`. -/
def Permitted (d : Frame) (f : ℕ → unitInterval) : Prop :=
  ∀ A ∈ d.sets, ∀ p q, Free p → Free q → A ∈ p → A ∈ q →
    Ultrafilter.extend f p = Ultrafilter.extend f q

/-- If `f` is permitted, its limit is determined on the remainder by the target point. -/
def Decided (c : K → OmegaOne → unitInterval) (d : Frame) (f : ℕ → unitInterval) : Prop :=
  Permitted d f → ∀ x p q, Free p → Free q → Avoids d p → Avoids d q →
    Matches c d p x → Matches c d q x → Ultrafilter.extend f p = Ultrafilter.extend f q

theorem Meets.mono (hm : Meets d A) (he : Grows d e) : Meets e A := by
  intro hi
  obtain ⟨B, hb, hh⟩ := hm hi
  exact ⟨B, he.sets hb, hh⟩

theorem Decided.mono {f} (hm : Decided c d f) (he : Grows d e) : Decided c e f :=
  fun h x p q hp hq ha hb hx hy ↦ hm (fun _ hA ↦ h _ (he.sets hA)) x p q hp hq
    (ha.restrict he) (hb.restrict he) (hx.restrict he) (hy.restrict he)

private theorem not_mem_disjoint (h : Disjoint A B) (hb : B ∈ p) : A ∉ p := by
  intro ha
  obtain ⟨x, hx, hy⟩ := Filter.nonempty_of_mem (inter_mem ha hb)
  exact Set.disjoint_left.mp h hx hy

theorem meet (hd : Valid c d) (hs : Small d) (X) :
    ∃ e, Grows d e ∧ Valid c e ∧ Small e ∧ Meets e X := by
  by_cases hm : Meets d X
  · exact ⟨d, .refl _, hd, hs, hm⟩
  unfold Meets at hm
  push Not at hm
  obtain ⟨hi, he⟩ := hm
  obtain ⟨p, hp, hX⟩ := free_mem hi
  obtain ⟨x, hx⟩ := hd.total p hp
  have ha : Avoids d p := fun A hA h ↦ hp.not_finite (inter_mem h hX) (he A hA)
  obtain ⟨S, hS, hsi, hsec, _⟩ := section_at hs hp ha hx hX (fun _ ↦ 0)
  obtain ⟨B, hb, hbi, D, hd', hdi, hbd⟩ := split_infinite hsi
  obtain ⟨q, hq, hD⟩ := free_mem hdi
  obtain ⟨haq, hxq⟩ := hsec q hq (mem_of_superset hD hd')
  refine ⟨_, grows_adjoin d B,
    valid_adjoin hd hbi (hsec.mono hb) hq haq hxq (not_mem_disjoint hbd hD),
    small_adjoin hs _, fun _ ↦ ⟨B, mem_insert .., ?_⟩⟩
  rwa [inter_eq_self_of_subset_left (hb.trans hS)]

theorem decide_function (hd : Valid c d) (hs : Small d) (f : ℕ → unitInterval) :
    ∃ e, Grows d e ∧ Valid c e ∧ Small e ∧ Decided c e f := by
  by_cases hm : Decided c d f
  · exact ⟨d, .refl _, hd, hs, hm⟩
  unfold Decided at hm
  push Not at hm
  obtain ⟨_, x, p, q, hp, hq, hap, haq, hxp, hxq, hne⟩ := hm
  obtain ⟨E, _, hi, hsec, hv⟩ := section_at hs hp hap hxp univ_mem f
  obtain ⟨F, _, hj, hsec', hv'⟩ := section_at hs hq haq hxq univ_mem f
  obtain ⟨B, hb, hbi, D, hd', hdi, hbd⟩ := split_infinite hi
  obtain ⟨u, hu, hD⟩ := free_mem hdi
  have hE : E ∈ u := mem_of_superset hD hd'
  obtain ⟨hau, hxu⟩ := hsec u hu hE
  have hnot : B ∪ F ∉ u := by
    intro h
    rcases Ultrafilter.eventually_or.mp h with h | h
    · exact not_mem_disjoint hbd hD h
    · exact hne ((hv u hu hE).symm.trans (hv' u hu h))
  have hsec'' := (hsec.mono hb).union hsec'
  refine ⟨_, grows_adjoin d (B ∪ F),
    valid_adjoin hd (hbi.mono subset_union_left) hsec'' hu hau hxu hnot,
    small_adjoin hs _, fun h ↦ False.elim ?_⟩
  obtain ⟨v, hvf, hvb⟩ := free_mem hbi
  obtain ⟨w, hwf, hwf'⟩ := free_mem hj
  have he := h _ (mem_insert ..) v w hvf hwf (mem_of_superset hvb subset_union_left)
    (mem_of_superset hwf' subset_union_right)
  exact hne ((hv v hvf (mem_of_superset hvb hb)).symm.trans (he.trans (hv' w hwf hwf')))

end TopologyByExample.OpenProblems.Resolved.PsiRemainder
