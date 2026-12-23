/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubOstaszewski.Tree
public import TopologyByExample.Theorems.BorelGuesses.Principle
import TopologyByExample.Theorems.BorelGuesses.System

/-!
# A countably compact sub-Ostaszewski space from a Souslin tree and missed Borel guesses

Let the nodes of a Souslin tree carry the system of neighbourhoods given by a function `g` from the
countable ordinals to `Bool`, where `g γ` chooses between two rows at the nodes of the level
`γ + 1`. For each `g` the space is sub-Ostaszewski. A countable set `B` of nodes is coded by a real,
and it is a Borel property of `B` and of the bits before `γ` that the first of the two rows at the
first node `d` of the level `γ + 1` accumulates at the part of `B` below `d`. If Borel guesses are
missed, then for some `g` the bit `g γ` tells this correctly at unboundedly many `γ`, for all `B`.
For this `g` the space is countably compact.

In particular `𝔠 < 2 ^ ℵ₁` and a Souslin tree give such a space.

The construction of the space follows ideas from an unpublished construction of M. Dahroug, reported
by A. Dow and by A. Rinot and R. Shalev.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Order Topology Filter Cardinal

namespace TopologyByExample.SuslinLine.BinarySouslinTree

open NeighbourhoodSystem

variable (T : BinarySouslinTree)

open Classical in
/-- The bits at the nodes given by a function on the countable ordinals. The bit at a node of the
level `γ + 1` is the value at `γ`. -/
private noncomputable def bit (g : OmegaOne → Bool) (x : T.Listed) : Bool :=
  decide (∃ γ, succ γ = T.height x ∧ g γ = true)

variable {T}

private theorem bit_iff (g : OmegaOne → Bool) (x : T.Listed) :
    T.bit g x = true ↔ ∃ γ, succ γ = T.height x ∧ g γ = true := by
  classical exact decide_eq_true_iff

private theorem bit_eq (g : OmegaOne → Bool) {x : T.Listed} {γ : OmegaOne}
    (hx : T.height x = succ γ) : T.bit g x = g γ := by
  refine Bool.eq_iff_iff.mpr ((bit_iff g x).trans ⟨?_, fun h ↦ ⟨γ, hx.symm, h⟩⟩)
  rintro ⟨β, hβ, h⟩
  rwa [succ_injective (hβ.trans hx)] at h

private theorem bit_congr {g g' : OmegaOne → Bool} {x : T.Listed} {γ : OmegaOne}
    (hx : T.height x ≤ γ) (h : ∀ β < γ, g β = g' β) : T.bit g x = T.bit g' x := by
  refine Bool.eq_iff_iff.mpr ((bit_iff g x).trans (Iff.trans ?_ (bit_iff g' x).symm))
  refine exists_congr fun β ↦ and_congr_right fun hβ ↦ ?_
  rw [h β ((lt_succ β).trans_le (hβ ▸ hx))]

private theorem measurable_bit (x : T.Listed) : Measurable fun g ↦ T.bit g x := by
  by_cases h : ∃ γ, T.height x = succ γ
  · obtain ⟨γ, hγ⟩ := h
    simpa only [bit_eq _ hγ] using measurable_pi_apply γ
  · have he (g : OmegaOne → Bool) : T.bit g x = false :=
      Bool.eq_false_iff.mpr fun hx ↦ h (((bit_iff g x).mp hx).imp fun _ h ↦ h.1.symm)
    simp only [he, measurable_const]

variable (T)

/-- The cardinality of the countable ordinals. -/
private theorem mk_omegaOne' : #OmegaOne = ℵ₁ := by
  rw [OmegaOne, mk_toType, Ordinal.card_omega]

/-- If Borel guesses are missed, then the nodes of a Souslin tree carry a system of neighbourhoods
which satisfies the requirements of the construction and gives a countably compact space. -/
theorem exists_countablyCompact_system (h : BorelGuessesMissed) :
    ∃ (N : T.Listed → ℕ → Set T.Listed) (hN : IsSystem N),
      (∀ d, IsTreeStage (fun s t : T.Listed ↦ T.Prefix s t) (fun t ↦ T.height t) (fun _ ↦ ∅) N d
        (N d)) ∧ @CountablyCompactSpace T.Listed (NeighbourhoodSystem.topology N hN) := by
  classical
  have hT := T.isLevelTree
  obtain ⟨N, hN, hS, hloc, hacc, hNm⟩ := hT.exists_measurable_isSystem_bool
  -- the first node of the level `γ + 1`
  have hfirst (γ : OmegaOne) : ∃ d : T.Listed, T.height d = succ γ ∧
      ∀ x < d, T.height x ≤ γ := by
    obtain ⟨d₀, hd₀⟩ := hT.exists_lev (succ γ)
    have hne : {x : T.Listed | T.height x = succ γ}.Nonempty := ⟨d₀, hd₀⟩
    refine ⟨wellFounded_lt.min _ hne, wellFounded_lt.min_mem _ hne, fun x hx ↦ ?_⟩
    have hle : T.height x ≤ succ γ :=
      (hT.lev_mono hx.le).trans_eq (wellFounded_lt.min_mem _ hne)
    exact lt_succ_iff.mp (hle.lt_of_ne fun h ↦ wellFounded_lt.not_lt_min _ h hx)
  choose d hd hdlt using hfirst
  -- the set of nodes coded by `r`, before the node `d γ`
  obtain ⟨y⟩ : Nonempty (T.Listed ↪ (ℕ → Bool)) := Cardinal.le_def _ _ |>.mp (by
    refine (mk_le_of_injective T.place_injective).trans ?_
    change #(OmegaOne × ℕ) ≤ _
    rw [mk_prod, lift_id, lift_id, mk_omegaOne', ← power_def, mk_bool, mk_nat, two_power_aleph0]
    exact mul_le_of_le aleph0_le_continuum aleph_one_le_continuum aleph0_le_continuum)
  let B (r : ℕ → ℕ → Bool) (γ : OmegaOne) : Set T.Listed := {x | x < d γ ∧ ∃ n, r n = y x}
  let F (γ : OmegaOne) (g : OmegaOne → Bool) (r : ℕ → ℕ → Bool) : Prop :=
    ∀ n, (N (Function.update (T.bit g) (d γ) true) (d γ) n ∩ B r γ).Infinite
  have hF (γ : OmegaOne) (g g' : OmegaOne → Bool) (r : ℕ → ℕ → Bool)
      (h : ∀ β < γ, g β = g' β) : F γ g r ↔ F γ g' r := by
    have hNN : N (Function.update (T.bit g) (d γ) true) (d γ) =
        N (Function.update (T.bit g') (d γ) true) (d γ) := by
      refine hloc _ _ _ fun x hx ↦ ?_
      rcases hx.lt_or_eq with hx | rfl
      · rw [Function.update_of_ne hx.ne, Function.update_of_ne hx.ne]
        exact bit_congr (hdlt γ x hx) h
      · rw [Function.update_self, Function.update_self]
    simp only [F, hNN]
  have hFm (γ : OmegaOne) :
      Measurable fun p : (OmegaOne → Bool) × (ℕ → ℕ → Bool) ↦ F γ p.1 p.2 := by
    have hu : Measurable fun p : (OmegaOne → Bool) × (ℕ → ℕ → Bool) ↦
        Function.update (T.bit p.1) (d γ) true := by
      refine measurable_pi_iff.mpr fun x ↦ ?_
      by_cases hx : x = d γ
      · subst hx
        simp only [Function.update_self, measurable_const]
      · simp only [Function.update_of_ne hx]
        exact (measurable_bit x).comp measurable_fst
    refine .forall fun n ↦ BorelGuesses.measurable_infinite (hT.countable_Iio (d γ))
      (fun p x hx ↦ hx.2.1) fun x ↦ ((hNm (d γ) n x).comp hu).and
        (measurable_const.and (.exists fun m ↦ ?_))
    exact BorelGuesses.measurable_eq (show Measurable fun p : (OmegaOne → Bool) × (ℕ → ℕ → Bool) ↦
      p.2 m from (measurable_pi_apply m).comp measurable_snd) (y x)
  obtain ⟨g, hg⟩ := h.exists_guess mk_omegaOne' OmegaOne.countable_Iic F hFm hF
  refine ⟨N (T.bit g), hN _, hS _, ?_⟩
  let _ := NeighbourhoodSystem.topology (N (T.bit g)) (hN _)
  have := (hN (T.bit g)).t2Space
  rw [← isCountablyCompact_univ_iff, isCountablyCompact_iff_infinite_subset_has_accPt]
  intro C _ hC
  let u := hC.natEmbedding
  let D : Set T.Listed := range fun n ↦ (u n : T.Listed)
  have hDC : D ⊆ C := range_subset_iff.mpr fun n ↦ (u n).property
  have hDi : D.Infinite := infinite_range_of_injective (Subtype.val_injective.comp u.injective)
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
    ((countable_range fun n ↦ (u n : T.Listed)).image T.height)
  obtain ⟨γ, hbγ, hγ⟩ := hg (fun n ↦ y (u n)) b
  have hDd : D ⊆ Iio (d γ) := fun x hx ↦ hT.lt_of_lev (hd γ ▸
    ((hb (mem_image_of_mem _ hx)).trans_lt hbγ).trans (lt_succ γ))
  have hBD : B (fun n ↦ y (u n)) γ = D := by
    ext x
    refine ⟨fun ⟨_, n, hn⟩ ↦ ⟨n, y.injective hn⟩, ?_⟩
    rintro ⟨n, rfl⟩
    exact ⟨hDd ⟨n, rfl⟩, n, rfl⟩
  have hdl : ¬ IsSuccLimit (T.height (d γ)) :=
    hd γ ▸ fun h ↦ h.isSuccPrelimit γ (covBy_succ γ)
  -- the prediction gives an accumulation point
  obtain ⟨x, hx⟩ : ∃ x, ∀ n, (N (T.bit g) x n ∩ D).Infinite := by
    have hup {i : Bool} (hi : g γ = i) : Function.update (T.bit g) (d γ) i = T.bit g := by
      rw [← hi, ← bit_eq g (hd γ), Function.update_eq_self]
    have hγ' : (∀ n, (N (Function.update (T.bit g) (d γ) true) (d γ) n ∩ D).Infinite) ↔
        g γ = true := hBD ▸ hγ
    rcases hacc (T.bit g) (d γ) hdl D hDd hDi with ⟨x, -, hx⟩ | ⟨i, hi⟩
    · exact ⟨x, hx⟩
    · refine ⟨d γ, ?_⟩
      cases hgγ : g γ with
      | true => exact hup hgγ ▸ hγ'.mpr hgγ
      | false =>
        cases i with
        | true => exact absurd (hγ'.mp hi) (by simp [hgγ])
        | false => rwa [hup hgγ] at hi
  refine ⟨x, mem_univ _, ?_⟩
  rw [accPt_iff_nhds]
  intro U hU
  obtain ⟨n, -, hn⟩ := ((hN _).hasBasis x).mem_iff.mp hU
  obtain ⟨y, hy, hyx⟩ := (hx n).exists_notMem_finite (finite_singleton x)
  exact ⟨y, ⟨hn hy.1, hDC hy.2⟩, hyx⟩

end TopologyByExample.SuslinLine.BinarySouslinTree

namespace TopologyByExample

/-- **A Souslin tree gives a countably compact sub-Ostaszewski space if Borel guesses are
missed.** -/
theorem existsCountablyCompactSubOstaszewskiSpace_of_borelGuessesMissed
    (h : SuslinLine.ExistsBinarySouslinTree) (h' : BorelGuessesMissed) :
    ExistsCountablyCompactSubOstaszewskiSpace := by
  obtain ⟨T⟩ := h
  have := T.uncountable_listed
  obtain ⟨N, hN, hS, hc⟩ := T.exists_countablyCompact_system h'
  exact ⟨T.Listed, NeighbourhoodSystem.topology N hN, inferInstance,
    (T.isDenseSystem hN hS).isSubOstaszewski T.isLevelTree.countable_Iio, hc⟩

/-- **A Souslin tree and `𝔠 < 2 ^ ℵ₁` give a countably compact sub-Ostaszewski space.** -/
example (h : SuslinLine.ExistsBinarySouslinTree) (h2 : (𝔠 : Cardinal.{0}) < 2 ^ ℵ₁) :
    ExistsCountablyCompactSubOstaszewskiSpace :=
  existsCountablyCompactSubOstaszewskiSpace_of_borelGuessesMissed h
    (borelGuessesMissed_of_continuum_lt h2)

end TopologyByExample
