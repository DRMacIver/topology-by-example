/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SimonRetract.Exclude
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.OpenProblems.Resolved.RemainderStars

/-!
# A surjection with no simultaneous limits

Under CH every subset of the integers supplies a coordinate and every
sequence of nodes in Simon's tree can be excluded at a countable stage.
The resulting surjection from ℕ* to the compactum has no continuous
section realized as the ultrafilter limits of such a sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.SimonRetract

open Set Filter Topology

open PsiRemainder Cardinal

variable {e : OmegaOne ≃ Set ℕ} {d : Frame}

private def Stage (e : OmegaOne ≃ Set ℕ) (d : Frame) :=
  Valid (coord e) d ∧ Small d ∧ d.sets = ∅

private theorem step (hd : Stage e d) (i : OmegaOne) (g : ℕ → K) :
    ∃ a, Grows d a ∧ Stage e a ∧ ¬ Compatible e a g ∧ ∃ f, (i, f) ∈ a.coords := by
  obtain ⟨a, hda, ha, hsa, hna, hg⟩ := exclude_map hd.1 hd.2.1 hd.2.2 g
  obtain ⟨b, hab, hb, hsb, hf⟩ := extend_coord (continuous_coord e) ha hsa i
  let v : Frame := ⟨∅, b.coords⟩
  have hav : Grows a v := ⟨hna.subset, hab.coords⟩
  refine ⟨v, hda.trans hav, ⟨⟨fun _ h ↦ h.elim, fun _ h ↦ h.elim, fun _ h ↦ h.elim,
    hb.total, ?_⟩, ⟨countable_empty, hsb.2⟩, rfl⟩, fun h ↦ hg (h.restrict hav), hf⟩
  intro x
  obtain ⟨p, hp, _, hx⟩ := hb.onto x
  exact ⟨p, hp, fun _ h ↦ h.elim, hx⟩

private theorem construction (e : OmegaOne ≃ Set ℕ) (g : OmegaOne → ℕ → K) :
    ∃ d, Valid (coord e) d ∧ (∀ i, ¬ Compatible e d (g i)) ∧
      ∀ i, ∃ f, (i, f) ∈ d.coords := by
  classical
  let ok (i : OmegaOne) (prev : Iio i → Frame) (d : Frame) :=
    Grows (join prev) d ∧ Stage e d ∧ ¬ Compatible e d (g i) ∧ ∃ f, (i, f) ∈ d.coords
  let make (i : OmegaOne) (prev : ∀ j < i, Frame) : Frame :=
    if h : ∃ d, ok i (fun j ↦ prev j j.prop) d then h.choose else ⟨∅, ∅⟩
  let a : OmegaOne → Frame := WellFoundedLT.fix make
  have ha (i) : a i = make i (fun j _ ↦ a j) := by
    conv_lhs => unfold a; rw [WellFoundedLT.fix_eq]
  have ho (i) : ok i (fun j ↦ a j) (a i) := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      have : Countable (Iio i) := (OmegaOne.countable_Iio i).to_subtype
      have hm (j l : Iio i) (h : j ≤ l) : Grows (a j) (a l) := by
        rcases h.eq_or_lt with rfl | h
        · exact .refl _
        · exact (grows_join (fun u : Iio l.val ↦ a u) ⟨j, h⟩).trans (ih _ l.prop).1
      have hj : Stage e (join (fun j : Iio i ↦ a j)) := by
        refine ⟨valid_join (continuous_coord e) _ (fun j ↦ (ih j j.prop).2.1.1) hm,
          small_join _ (fun j ↦ (ih j j.prop).2.1.2.1), ?_⟩
        exact eq_empty_of_forall_notMem fun A ha ↦ by
          obtain ⟨j, hj⟩ := mem_iUnion.mp ha
          exact Set.notMem_empty A ((ih j j.prop).2.1.2.2.subset hj)
      have hex : ∃ d, ok i (fun j ↦ a j) d := step hj _ _
      rw [ha]
      unfold make
      rw [dite_eq_left hex]
      exact hex.choose_spec
  have hm (i j) (h : i ≤ j) : Grows (a i) (a j) := by
    rcases h.eq_or_lt with rfl | h
    · exact .refl _
    · exact (grows_join (fun u : Iio j ↦ a u) ⟨i, h⟩).trans (ho j).1
  refine ⟨join a, valid_join (continuous_coord e) a (fun i ↦ (ho i).2.1.1) hm,
    fun i h ↦ (ho i).2.2.1 (h.restrict (grows_join a i)), fun i ↦ ?_⟩
  obtain ⟨f, hf⟩ := (ho i).2.2.2
  exact ⟨f, (grows_join a i).coords hf⟩

theorem surjection (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ r : BetaNatRemainder → K, Continuous r ∧ Function.Surjective r ∧
      ∀ f : ℕ → List ℕ, ¬ ∀ x, ∃ p, r p = x ∧ Ultrafilter.extend (point ∘ f) p.val = x := by
  have he : #OmegaOne = #(Set ℕ) := by
    rw [OrdinalCardinalities.omegaOne, mk_set, mk_nat, two_power_aleph0, ch]
  have hb : #OmegaOne = #(ℕ → ℕ) := by
    simp only [OrdinalCardinalities.omegaOne, mk_arrow, lift_id, mk_nat, aleph0_power_aleph0, ch]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  obtain ⟨b⟩ := Cardinal.eq.mp hb
  obtain ⟨l, hl⟩ := exists_surjective_nat (List ℕ)
  let g (i : OmegaOne) := point ∘ l ∘ b i
  obtain ⟨d, hd, hg, hf⟩ := construction e g
  choose f hf using hf
  choose r hr using fun p : BetaNatRemainder ↦ hd.total p.val p.prop
  have value (p : BetaNatRemainder) (i : OmegaOne) :
      coord e (r p) i = Ultrafilter.extend (f i) p.val :=
    (hr p (i, f i) (hf i)).symm
  refine ⟨r, ?_, ?_, ?_⟩
  · apply (coord_embedding e).continuous_iff.mpr
    apply continuous_pi
    intro i
    simp only [Function.comp_apply, value]
    exact (continuous_ultrafilter_extend _).comp continuous_subtypeVal
  · intro x
    obtain ⟨p, hp, _, hx⟩ := hd.onto x
    refine ⟨⟨p, hp⟩, (coord_embedding e).injective ?_⟩
    funext i
    exact (value _ i).trans (hx (i, f i) (hf i))
  · intro u hu
    choose v hv using fun n ↦ hl (u n)
    obtain ⟨i, hi⟩ := b.surjective v
    apply hg i
    intro x
    obtain ⟨p, rfl, hp⟩ := hu x
    have hgi : g i = point ∘ u := by
      funext n
      simp only [g, Function.comp_apply, hi, hv]
    exact ⟨p.val, p.prop, hr p, hgi.symm ▸ hp⟩

end TopologyByExample.OpenProblems.Resolved.SimonRetract
