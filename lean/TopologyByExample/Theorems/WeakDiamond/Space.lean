/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubOstaszewski.Tree
import TopologyByExample.Theorems.WeakDiamond.Guess
import TopologyByExample.Theorems.WeakDiamond.TwoRows

/-!
# A countably compact sub-Ostaszewski space from a Souslin tree and `𝔠 < 2 ^ ℵ₁`

Let the nodes of a Souslin tree carry the system of neighbourhoods given by a function `g` from the
countable ordinals to `Bool`, where `g γ` chooses between two rows at the nodes of the level
`γ + 1`. For each `g` the space is sub-Ostaszewski. A pair of a function `g` and a set `B` of nodes
is coded by a function `f` on the countable ordinals whose values are pairs of a bit and a set of
natural numbers, and the restriction of `f` to `γ` determines the neighbourhoods and the members of
`B` at the levels below `γ`. So it determines whether the first of the two rows at the first node of
the level `γ + 1` accumulates at this part of `B`. If `𝔠 < 2 ^ ℵ₁`, then some `g` predicts this
correctly at unboundedly many `γ`, for all `B`. For this `g` the space is countably compact.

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

variable (T)

/-- The cardinality of the countable ordinals. -/
private theorem mk_omegaOne' : #OmegaOne = ℵ₁ := by
  rw [OmegaOne, mk_toType, Ordinal.card_omega]

/-- If `𝔠 < 2 ^ ℵ₁`, then the nodes of a Souslin tree carry a system of neighbourhoods which
satisfies the requirements of the construction and gives a countably compact space. -/
theorem exists_countablyCompact_system_of_lt (h2 : (𝔠 : Cardinal.{0}) < 2 ^ ℵ₁) :
    ∃ (N : T.Listed → ℕ → Set T.Listed) (hN : IsSystem N),
      (∀ d, IsTreeStage (fun s t : T.Listed ↦ T.Prefix s t) (fun t ↦ T.height t) (fun _ ↦ ∅) N d
        (N d)) ∧ @CountablyCompactSpace T.Listed (NeighbourhoodSystem.topology N hN) := by
  classical
  have hT := T.isLevelTree
  obtain ⟨N, hN, hS, hloc, hacc⟩ := hT.exists_isSystem_bool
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
  -- a numbering of each level
  choose num hnum using fun a ↦ countable_iff_exists_injOn.mp (T.countable_level a)
  -- the set of nodes coded by `f`, below the level `γ`
  let B (f : OmegaOne → Bool × Set ℕ) (γ : OmegaOne) : Set T.Listed :=
    {x | T.height x < γ ∧ num (T.height x) x ∈ (f (T.height x)).2}
  let F (γ : OmegaOne) (f : OmegaOne → Bool × Set ℕ) : Prop :=
    ∀ n, (N (Function.update (T.bit fun β ↦ (f β).1) (d γ) true) (d γ) n ∩ B f γ).Infinite
  have hF (γ : OmegaOne) (f f' : OmegaOne → Bool × Set ℕ) (h : ∀ β < γ, f β = f' β) :
      F γ f ↔ F γ f' := by
    have hB : B f γ = B f' γ := by
      ext x
      exact and_congr_right fun hx ↦ by rw [h _ hx]
    have hNN : N (Function.update (T.bit fun β ↦ (f β).1) (d γ) true) (d γ) =
        N (Function.update (T.bit fun β ↦ (f' β).1) (d γ) true) (d γ) := by
      refine hloc _ _ _ fun x hx ↦ ?_
      rcases hx.lt_or_eq with hx | rfl
      · rw [Function.update_of_ne hx.ne, Function.update_of_ne hx.ne]
        exact bit_congr (hdlt γ x hx) fun β hβ ↦ by rw [h β hβ]
      · rw [Function.update_self, Function.update_self]
    simp only [F, hB, hNN]
  have hA : #(Bool × Set ℕ) ≤ 𝔠 := by simp
  obtain ⟨g, hg⟩ := WeakDiamond.exists_guess (mk_omegaOne'.trans_le aleph_one_le_continuum)
    OmegaOne.countable_Iic (fun _ ↦ OmegaOne.bddAbove_of_countable) hA
    (mk_omegaOne'.symm ▸ h2) F hF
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
  -- code the pair of `g` and `D`
  let f (β : OmegaOne) : Bool × Set ℕ := (g β, num β '' {x | x ∈ D ∧ T.height x = β})
  obtain ⟨γ, hbγ, hγ⟩ := hg f b
  have hDγ {x : T.Listed} (hx : x ∈ D) : T.height x < γ :=
    (hb (mem_image_of_mem _ hx)).trans_lt hbγ
  have hBD : B f γ = D := by
    ext x
    refine ⟨?_, fun hx ↦ ⟨hDγ hx, mem_image_of_mem _ ⟨hx, rfl⟩⟩⟩
    rintro ⟨-, y, ⟨hy, hyx⟩, h⟩
    exact hnum _ hyx rfl h ▸ hy
  have hDd : D ⊆ Iio (d γ) := fun x hx ↦
    hT.lt_of_lev (hd γ ▸ (hDγ hx).trans (lt_succ γ))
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

/-- **A Souslin tree and `𝔠 < 2 ^ ℵ₁` give a countably compact sub-Ostaszewski space.** -/
theorem existsCountablyCompactSubOstaszewskiSpace_of_continuum_lt
    (h : SuslinLine.ExistsBinarySouslinTree) (h2 : (𝔠 : Cardinal.{0}) < 2 ^ ℵ₁) :
    ExistsCountablyCompactSubOstaszewskiSpace := by
  obtain ⟨T⟩ := h
  have := T.uncountable_listed
  obtain ⟨N, hN, hS, hc⟩ := T.exists_countablyCompact_system_of_lt h2
  exact ⟨T.Listed, NeighbourhoodSystem.topology N hN, inferInstance,
    (T.isDenseSystem hN hS).isSubOstaszewski T.isLevelTree.countable_Iio, hc⟩

end TopologyByExample
