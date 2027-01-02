/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.ColumnGame

/-!
# Local compactness from stability of the profile system

Take the pointwise membership limit of the supports and use the
lower endpoint for the height. The construction of a compact
neighbourhood works at each positive height.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.SequentialScott.Tokens

namespace TopologyByExample.ScottGame.Columns

variable {P : System}

/-- The compact band at or above t with the indicated exclusions. -/
def band (P : System) (t : ℚ) (F : Finset OmegaOne) :=
  {x : X P | (t : ℝ) ≤ x.ht ∧ ∀ a ∈ F, a ∉ x.E}

theorem compact_band (h : Stable P) {t : ℚ} (ht : 0 < (t : ℝ)) (ht' : (t : ℝ) ≤ 1)
    (F : Finset OmegaOne) : IsCompact (band P t F) := by
  classical
  apply isCompact_iff_ultrafilter_le_nhds'.mpr
  intro f hf
  let E (x : X P) := if x ∈ band P t F then x.E else ∅
  have hb : ∀ᶠ x in (f : Filter (X P)), x ∈ band P t F := hf
  have hm : ∀ᶠ x in (f : Filter (X P)), E x = x.E := hb.mono fun _ he ↦ ite_eq_left he
  have he (s : ℚ) (hs : 0 < (s : ℝ)) (h' : (s : ℝ) < t) :
      P.allow s (limSet f E) := by
    apply h
    intro x
    unfold E
    split
    next hq => exact x.fit s hs (h'.trans_le hq.1)
    exact P.restrict le_rfl (empty_subset _) (P.one s ⊥)
  have hd (a) (ha : a ∈ limSet f E) (j) : P.req a j ∈ limSet f E := by
    change ∀ᶠ x in (f : Filter (X P)), P.req a j ∈ E x
    filter_upwards [hm, show ∀ᶠ x in (f : Filter (X P)), a ∈ E x from ha] with x hv hx
    rw [hv] at hx ⊢
    exact x.deps _ hx _
  let y : X P := ⟨t, limSet f E, ht.le, ht', fun h ↦ (ht.ne' h).elim, he, hd⟩
  refine ⟨y, ⟨le_rfl, fun a ha h' ↦ ?_⟩, ?_⟩
  · obtain ⟨x, ⟨hx, hh⟩, h₁⟩ := ((hb.and hm).and
      (show ∀ᶠ x in (f : Filter (X P)), a ∈ E x from h')).exists
    exact hx.2 a ha (hh ▸ h₁)
  change Tendsto id (f : Filter (X P)) (𝓝 y)
  refine converges (fun _ _ he ↦ hb.mono fun x hx ↦ he.trans_le hx.1) fun a ha ↦ ?_
  exact Ultrafilter.eventually_not.mpr fun he ↦ ha
    ((hm.and he).mono fun _ h ↦ h.1.symm ▸ h.2)

theorem local_compact (h : Stable P) : LocallyCompactSpace (X P) where
  local_compact_nhds x U hu := by
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    rcases x.pos.eq_or_lt with he | he
    · exact ⟨univ, univ_mem, fun y _ ↦ hv ((scott_open.mp ho).1 (least he.symm y) hx),
        isCompact_univ⟩
    obtain ⟨s, F, hs, hh, hi⟩ := basis ho hx he
    obtain ⟨t, ht, ht'⟩ := exists_rat_btwn hh.1
    refine ⟨band P t F, ?_, fun y hy ↦ hv (hi ⟨ht.trans_le hy.1, hy.2⟩),
      compact_band h (hs.trans ht) (ht'.le.trans x.bound) F⟩
    exact mem_of_superset ((open_basic P (hs.trans ht).le F).mem_nhds
      (show x ∈ basic P t F from ⟨ht', hh.2⟩)) fun _ h ↦ ⟨h.1.le, h.2⟩

end TopologyByExample.ScottGame.Columns
