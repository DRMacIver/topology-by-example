/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.TreeTests
public import TopologyByExample.Theorems.ScottGames.ScottGame.Stable

/-!
# The locally compact lattice of trees with iterated requirements

Each cell uses the ordinary support estimates. The extra bit tests
at a rational threshold below one are finite in number, so they
can all be settled before the ordinary union argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.Tower

open SequentialScott.Tokens
open Cardinal hiding univ

open CoverFamilies He Columns

variable {H : CoverFamilies} {E F : Set OmegaOne} {s t : ℚ}

/-- Each row fits the ordinal bounds, with the active bits fixed. -/
def Fits (H : CoverFamilies) (s : ℚ) (E : Set OmegaOne) :=
  (∀ c, H.fits (CoverFamilies.low s) (u s) c (entries E c)) ∧ Agrees s E

theorem Fits.restrict (h : Fits H t F) (hst : s ≤ t) (he : E ⊆ F) : Fits H s E := by
  refine ⟨fun c ↦ ?_, h.2.restrict hst he⟩
  have hx : H.fits (CoverFamilies.low s) (u s) c (entries F c) :=
    hst.eq_or_lt.elim (fun e ↦ e.symm ▸ h.1 c)
      fun hl ↦ H.grid.widen (H.grid.lower hl (h.1 c))
  exact hx.weaken le_rfl le_rfl (fun _ h ↦ he h)

theorem Fits.of_single (g : Cell → OmegaOne) (h : ∀ c, entries E c ⊆ {g c}) :
    Fits H s E := by
  refine ⟨fun c ↦ (H.singleton _ _ _ _).weaken le_rfl le_rfl (h c), ?_⟩
  intro q _ a ha b hb
  rw [show a = g q.1 from h _ ha, show b = g q.1 from h _ hb]

theorem Fits.one (H : CoverFamilies) (s : ℚ) (z : OmegaOne) : Fits H s {z} := by
  obtain ⟨⟨d, b⟩, rfl⟩ := code.surjective z
  refine of_single (fun _ ↦ b) fun c a h ↦ ?_
  exact congrArg Prod.snd (code.injective (show code (c, a) = code (d, b) from h))

theorem Fits.small (h : Fits H s E) : E.Countable := by
  have hc : (code ⁻¹' E).Countable := small_board h.1
  apply (hc.image code).mono
  intro a ha
  exact ⟨code.symm a, show code (code.symm a) ∈ E by simpa, code.apply_symm_apply _⟩

theorem Fits.limit {ι : Type} (f : Ultrafilter ι) (A : ι → Set OmegaOne)
    (h : ∀ i, Fits H s (A i)) : Fits H s (limSet f A) :=
  ⟨fun c ↦ limit_fits f (fun i ↦ entries (A i) c) (fun i ↦ (h i).1 c),
    Agrees.limit f A fun i ↦ (h i).2⟩

theorem Fits.tails (hst : s < t) (hs : s < 1) {ι : Type} (f : Ultrafilter ι)
    (A : ι → Set OmegaOne) (h : ∀ i, Fits H t (A i)) (hl : (limSet f A).Countable) :
    ∃ (e : ℕ → ι) (B : ℕ → Set OmegaOne), (∀ n, Fits H s (B n)) ∧
      Antitone B ∧ (∀ n, A (e n) ⊆ B n) ∧ (∀ a, (∀ n, a ∈ B n) ↔ a ∈ limSet f A) := by
  obtain ⟨I, hi, ha⟩ := Agrees.together hs f A fun i ↦ (h i).2.restrict hst.le Subset.rfl
  obtain ⟨p, hp, he⟩ := both f A (fun i ↦ (h i).small) hl (fun _ i ↦ i ∈ I) fun _ ↦ hi
  let D (n : ℕ) : Board OmegaOne := code ⁻¹' A (p n)
  have hn (n c) : H.fits (CoverFamilies.high s) (He.p s) c (row (D n) c) :=
    H.grid.lower hst ((h (p n)).1 c)
  obtain ⟨r, hr, hw⟩ := widen_sequence D hn
  let B n := ⋃ i ≥ n, A (p (r i))
  refine ⟨p ∘ r, B, fun n ↦ ⟨fun c ↦ ?_, ?_⟩, ?_, fun n _ hz ↦
    mem_iUnion₂.mpr ⟨n, le_rfl, hz⟩, fun a ↦ ?_⟩
  · apply (hw c).weaken le_rfl le_rfl
    intro a hz
    obtain ⟨i, _, hh⟩ := mem_iUnion₂.mp (show code (c, a) ∈ B n from hz)
    exact mem_iUnion.mpr ⟨i, hh⟩
  · exact ha.restrict le_rfl (iUnion₂_subset fun i _ ↦
      subset_iUnion₂_of_subset (p (r i)) (hp 0 _ (Nat.zero_le _)) Subset.rfl)
  · exact fun _ _ h ↦ iUnion₂_subset fun i hi ↦
      subset_iUnion₂_of_subset i (h.trans hi) Subset.rfl
  obtain ⟨k, hk⟩ := eventually_atTop.mp (he a)
  constructor
  · intro hm
    obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp (hm k)
    exact (hk _ (hi.trans (hr i))).mp hi'
  exact fun hm n ↦ mem_iUnion₂.mpr ⟨max k n, le_max_right _ _,
    (hk _ ((le_max_left k n).trans (hr _))).mpr hm⟩

/-- The support system with iterated dependencies. -/
def system (H : CoverFamilies) : System where
  req := rule
  allow := Fits H
  restrict h hs h' := h'.restrict h hs
  one := Fits.one H
  small h := h.small
  tails := Fits.tails

/-- The complete lattice equipped with its Scott topology. -/
abbrev Space (H : CoverFamilies) := Columns.X (system H)

theorem stable (H : CoverFamilies) : Stable (system H) :=
  fun f A h ↦ Fits.limit f A h

instance (H : CoverFamilies) : LocallyCompactSpace (Space H) :=
  Columns.local_compact (stable H)

end TopologyByExample.ScottGame.Tower
