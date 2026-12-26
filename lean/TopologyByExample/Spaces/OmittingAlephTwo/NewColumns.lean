/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmittingAlephTwo.OldColumns

/-!
# Adjoining the new block of columns

The active restriction of a prospective limit determines its entire source at
this stage. Thus at most ℵ₁ sets of rows have to be split, one for each such
restriction and each finite set of older columns.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.OmittingAlephTwo

namespace Coding

variable {C : Coding} {d : Stage} {A : Stage → Table}

private abbrev Old (d : Stage) := {p : Column // p.1 < d}

private theorem mk_old (d : Stage) : #(Old d) ≤ ℵ₁ := by
  let f (p : Old d) : Iio d × Tag := (⟨p.val.1, p.property⟩, p.val.2)
  have hf : Injective f := by
    intro p q he
    have he' := Prod.mk.inj he
    exact Subtype.ext (Prod.ext (congrArg Subtype.val he'.1) he'.2)
  exact (mk_le_of_injective hf).trans (mk_prod_one (mk_stage_Iio d) mk_tag)

private def eligible (d : Stage) (O : Table) (t : Branch) (F : Idx → Branch)
    (s : Finset (Old d)) : Set Branch :=
  (cut d ∘ F) '' {i | ∀ p ∈ s, O (cut d (F i)) p = O t p}

private theorem eligible_large {O : Table} {t : Branch} {F : Idx → Branch}
    (h : C.Source d t F) (hf : Frequent d O F (O t)) (s : Finset (Old d)) :
    ¬(eligible d O t F s).Countable := by
  classical
  intro hc
  apply hf (s.image Subtype.val)
  apply (hc.preimage h.inj).mono
  intro i hi
  exact ⟨i, fun p hp ↦ hi p (Finset.mem_image_of_mem _ hp), rfl⟩

private def join (d : Stage) (O : Table) (L : Branch → Tag → Bool) : Table :=
  fun t p ↦ if p.1 < d then O t p else if p.1 = d then L t p.2 else false

private theorem frequent_join {O : Table} {L : Branch → Tag → Bool}
    {t : Branch} {F : Idx → Branch}
    (h : ∀ (s : Finset (Old d)) (u : Finset Tag) (w : Tag → Bool),
      ¬{x | x ∈ eligible d O t F s ∧ ∀ q ∈ u, L x q = w q}.Countable) :
    Frequent d (join d O L) F (join d O L t) := by
  classical
  intro s hc
  apply h (s.subtype (fun p ↦ p.1 < d)) (s.image Prod.snd) (L t)
  apply (hc.image (cut d ∘ F)).mono
  rintro _ ⟨⟨i, hi, rfl⟩, hw⟩
  refine ⟨i, fun p hp ↦ ?_, rfl⟩
  by_cases hl : p.1 < d
  · have ht := hi ⟨p, hl⟩ (Finset.mem_subtype.mpr hp)
    simpa only [join, hl, ite_true] using ht
  · by_cases he : p.1 = d
    · have ht := hw p.2 (Finset.mem_image_of_mem _ hp)
      simpa [join, he] using ht
    · simp [join, hl, he]

/-- Perform one successor or limit step after any valid history. -/
theorem Past.extend (h : C.Past d A) (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ R, C.Rules d A R := by
  classical
  obtain ⟨O, ho⟩ := h.old
  let T := {t | ∃ F, C.Source d t F}
  have ht : T ⊆ C.rows d := by
    rintro _ ⟨_, _, _, hx, rfl⟩
    exact hx.mem_rows
  let G (z : T) := z.property.choose
  have hg (z : T) : C.Source d z (G z) := z.property.choose_spec
  let S (q : T × Finset (Old d)) := eligible d O q.1 (G q.1) q.2
  have hm : #(T × Finset (Old d)) ≤ ℵ₁ :=
    mk_prod_one ((mk_le_mk_of_subset ht).trans (C.mk_rows hch d)) (mk_finset_one (mk_old d))
  have hs (q) : ¬(S q).Countable := eligible_large (hg q.1) ((ho _).2 _ (hg q.1)) _
  obtain ⟨L, hl, hw⟩ := color_rows (C.rows d) (C.mk_rows hch d) S hm hs
  refine ⟨join d O L, fun t a ha hx p hp ↦ ?_, ?_, fun t F hf ↦ ?_⟩
  · simpa only [join, hp.trans_lt ha, ite_true] using (ho t).1 a ha hx p hp
  · simpa [join] using hl
  · let z : T := ⟨t, F, hf⟩
    have hf' : Frequent d (join d O L) (G z) (join d O L t) :=
      frequent_join (fun s ↦ hw (z, s))
    exact hf'.transfer fun i ↦ congrArg (join d O L) ((hg z).same hf i)

/-- A coherent system of tables satisfying all separation and approximation conditions. -/
theorem exists_tables (C : Coding) (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ A : Stage → Table, ∀ d, C.Rules d A (A d) :=
  exists_assignment wellFounded_lt C.Rules
    (fun _ _ _ _ he h ↦ h.transfer he) (fun _ _ h ↦ Past.extend h hch)

end Coding

end TopologyByExample.OmittingAlephTwo
