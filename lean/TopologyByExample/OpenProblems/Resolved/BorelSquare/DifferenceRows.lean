/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelSquare.DifferenceTests
public import TopologyByExample.OpenProblems.Resolved.BorelSquare.Selected
import TopologyByExample.Theorems.OmegaLindelofPowers

/-!
# Open ω-covers testing differences

A finite set with no forbidden differences avoids one closed test
in each row. The tube lemma gives the same avoidance on a neighbourhood.
If the differences meet every diagonal of the tests simultaneously,
then no finite selections from these rows give an ω-cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.TranslatedGamma

open TopologicalSpace

open SelectionPrinciples

variable {Y : Set ℝ}

private def safe (U : Set Y) (n k : ℕ) : Prop :=
  ∀ x ∈ U, ∀ y ∈ U, x.val - y.val ∉ test n k

private theorem safe_open (hY : ∀ z ∈ Y, ∀ y ∈ Y, z - y ∉ forbidden)
    (n : ℕ) (S : Set Y) (hs : S.Finite) :
    ∃ U : Set Y, S ⊆ U ∧ IsOpen U ∧ ∀ᶠ k in atTop, safe U n k := by
  have he : ∀ᶠ k in atTop, safe S n k :=
    hs.eventually_all.mpr fun z _ ↦ hs.eventually_all.mpr fun y _ ↦
      escape_test (hY z z.property y y.property) n
  obtain ⟨k, hk⟩ := he.exists
  let d (p : Y × Y) := p.1.val - p.2.val
  have hd : Continuous d :=
    (continuous_subtypeVal.comp continuous_fst).sub
      (continuous_subtypeVal.comp continuous_snd)
  have hp : S ×ˢ S ⊆ d ⁻¹' (test n k)ᶜ := fun z hz ↦ hk _ hz.1 _ hz.2
  obtain ⟨U, V, hu, hv, hU, hV, h⟩ := generalized_tube_lemma hs.isCompact hs.isCompact
    ((closed_test n k).isOpen_compl.preimage hd) hp
  refine ⟨U ∩ V, subset_inter hU hV, hu.inter hv, ?_⟩
  filter_upwards [eventually_ge_atTop k] with j hj
  exact fun z hz y hy hzy ↦ h (show (z, y) ∈ U ×ˢ V from ⟨hz.1, hy.2⟩)
    (anti_test n hj hzy)

private theorem safe_row (hY : ∀ z ∈ Y, ∀ y ∈ Y, z - y ∉ forbidden)
    (hbad : ∀ f : ℕ → ℕ, ∃ x y : Y, ∀ n, x.val - y.val ∈ test n (f n)) (n : ℕ) :
    ∃ U ∈ Rows Y, ∀ V ∈ U, ∀ᶠ k in atTop, safe V n k := by
  have hthin : CoverGames.CountableSubcover .omega Y :=
    CoverGames.countableSubcover_omega_iff_lindelof_fin.mpr fun _ ↦ inferInstance
  let P := {V : Set Y | IsOpen V ∧ ∀ᶠ k in atTop, safe V n k}
  obtain ⟨I, hi, hI⟩ := hthin.thin_omega (fun v : P ↦ v.val) (fun v ↦ v.property.1) (by
    intro S hs
    obtain ⟨V, hv, ho, he⟩ := safe_open hY n S hs
    exact ⟨⟨V, ho, he⟩, hv⟩)
  let U := Subtype.val '' I
  have hm : U ⊆ P := Subtype.coe_image_subset _ _
  have hω : U ∈ omegaCovers Y := by
    refine mem_omegaCovers_of_forall_finset_subset (fun _ h ↦ (hm h).1) ?_ ?_
    · intro h
      obtain ⟨k, hk⟩ := (hm h).2.exists
      obtain ⟨x, y, hx⟩ := hbad (fun _ ↦ k)
      exact hk x (mem_univ _) y (mem_univ _) (hx n)
    intro F
    obtain ⟨v, hv, hs⟩ := hI F F.finite_toSet
    exact ⟨_, mem_image_of_mem _ hv, hs⟩
  exact ⟨U, ⟨hω.2, hi.image _, fun V hV _ ho _ _ ↦ ho V (hm hV).1⟩, fun _ h ↦ (hm h).2⟩

/-- Even finite selection fails when the difference set avoids all finite
support codes and meets every prescribed diagonal of the closed tests. -/
theorem no_finite (hY : ∀ z ∈ Y, ∀ y ∈ Y, z - y ∉ forbidden)
    (hbad : ∀ f : ℕ → ℕ, ∃ x y : Y, ∀ n, x.val - y.val ∈ test n (f n)) :
    ¬ SelectionSfin (Rows Y) (Rows Y) := by
  choose U hu he using safe_row hY hbad
  intro h
  obtain ⟨F, hf, hω⟩ := h U hu
  have hex (n) : ∀ᶠ k in atTop, ∀ V ∈ F n, safe V n k :=
    (hf n).1.eventually_all.mpr fun V hV ↦ he n V ((hf n).2 hV)
  choose f hsafe using fun n ↦ (hex n).exists
  obtain ⟨x, y, hxy⟩ := hbad f
  obtain ⟨V, hv, hV⟩ := hω.1.finite_subset {x, y}
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  exact hsafe n V hn x (hV (by simp)) y (hV (by simp)) (hxy n)

end TopologyByExample.OpenProblems.Resolved.TranslatedGamma
