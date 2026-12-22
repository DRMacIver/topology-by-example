/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.FanCompactCovers
public import TopologyByExample.Theorems.RadialMore
import all TopologyByExample.Theorems.CompactRadialOrbits
import all TopologyByExample.Theorems.FanCompactCovers
import all TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Theorems.SparseTwin081
import Mathlib.Order.OrderIsoNat
import Mathlib.Tactic.TypeStar

/-!
# A countable relatively compact cover from a k-Menger strategy

If countably many response targets cannot cover the space, transfinite
recursion gives an uncountable sequence meeting each compact set only
finitely often. In a Lindelöf space this contradicts either compact
coherence or the combination of countable tightness and pseudoradiality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CoverGames

open SatE

variable {X : Type*} [TopologicalSpace X]

section

variable (ht : CompactlyCoherentSpace X ∨ CountablyTightSpace X ∧ RadialMore.Pseudo X)

include ht

private theorem compact_hits [LindelofSpace X] (x : OmegaOne → X) :
    ∃ K : Set X, IsCompact K ∧ {i | x i ∈ K}.Infinite := by
  by_contra! hf
  let I (K : Set X) := {i | x i ∈ saturation K}
  have hfin (K) (hk : IsCompact K) : (I K).Finite := hf _ (IsCompact.saturation hk)
  let D (s : Set OmegaOne) := ⋃ i ∈ s, closure ({x i} : Set X)
  have trace (s) (K : Set X) (hk : IsCompact K) :
      IsClosed ((Subtype.val : K → X) ⁻¹' D s) := by
    have he : (Subtype.val : K → X) ⁻¹' D s = Subtype.val ⁻¹' D (s ∩ I K) := by
      ext z
      constructor
      · intro hz
        obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (show z.val ∈ D s from hz)
        exact mem_iUnion₂.mpr ⟨i, ⟨hi, mem_saturation_iff.mpr ⟨z.val, z.property, hx⟩⟩, hx⟩
      intro hz
      obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (show z.val ∈ D (s ∩ I K) from hz)
      exact mem_iUnion₂.mpr ⟨i, hi.1, hx⟩
    rw [he]
    exact (((hfin K hk).inter_of_right s).isClosed_biUnion fun _ _ ↦
      isClosed_closure).preimage continuous_subtypeVal
  have hd (s) : IsClosed (D s) := by
    rcases ht with h | ⟨h, hp⟩
    · exact (CompactlyCoherentSpace.isClosed_iff _).mpr (trace s)
    apply isClosed_of_closure_subset
    intro z hz
    obtain ⟨A, ha, hc, hza⟩ := CountablyTightSpace.out _ _ hz
    obtain ⟨f, rfl⟩ := hc.exists_eq_range (closure_nonempty_iff.mp ⟨z, hza⟩)
    choose i hi hm using fun n ↦ mem_iUnion₂.mp (show f n ∈ D s from ha (mem_range_self n))
    let V (n : ℕ) := closure ({x (i n)} : Set X)
    have he : (⋃ n, V n) = D (range i) := by simp [D, V]
    have hv : IsClosed (⋃ n, V n) := by
      apply CompactRadialOrbits.closed_of_countable_union V (fun _ ↦ isClosed_closure)
      rw [he]
      intro u y hu hy
      let K := insert y (range u)
      let v (n : ℕ) : K := ⟨u n, Or.inr (mem_range_self n)⟩
      have hv : Filter.Tendsto v Filter.atTop (𝓝 (⟨y, Or.inl rfl⟩ : K)) :=
        tendsto_subtype_rng.mpr hy
      exact (trace (range i) K hy.isCompact_insert_range).mem_of_tendsto hv
        (Filter.Eventually.of_forall hu)
    have hzv := closure_minimal
      (range_subset_iff.mpr fun n ↦ mem_iUnion.mpr ⟨n, show f n ∈ V n from hm n⟩) hv hza
    obtain ⟨n, hn⟩ := mem_iUnion.mp hzv
    exact mem_iUnion₂.mpr ⟨i n, hi n, hn⟩
  let U (p : X) := (D (I {p})ᶜ)ᶜ
  have hu (p) : U p ∈ 𝓝 p := by
    apply (hd _).isOpen_compl.mem_nhds
    intro h
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp h
    exact hi (mem_saturation_iff.mpr ⟨p, rfl, hx⟩)
  obtain ⟨S, hs, hcov⟩ := countable_cover_nhds hu
  apply not_countable_univ (α := OmegaOne)
  refine (hs.biUnion fun p _ ↦ (hfin {p} isCompact_singleton).countable).mono fun i _ ↦ ?_
  obtain ⟨p, hp, hx⟩ := mem_iUnion₂.mp (hcov.symm ▸ mem_univ (x i) : x i ∈ ⋃ p ∈ S, U p)
  exact mem_iUnion₂.mpr ⟨p, hp, by_contra fun h ↦
    hx (mem_iUnion₂.mpr ⟨i, h, subset_closure rfl⟩)⟩

private theorem compact_continuations [LindelofSpace X] {ι : Type*} (start : ι)
    (B : ι → Set X) (next : ι → X → ι)
    (hn : ∀ S : Set ι, S.Countable → ∃ x, ∀ i ∈ S, x ∉ B i) :
    ∃ (K : Set X) (D : Set ι), IsCompact K ∧ start ∈ D ∧
      ∀ i ∈ D, ∃ y ∈ K, y ∉ B i ∧ next i y ∈ D := by
  classical
  let R (S : Set X) := range fun l : List S ↦ l.foldr (fun x i ↦ next i x.val) start
  have hm : Monotone R := by
    rintro A B h _ ⟨l, rfl⟩
    exact ⟨l.map (inclusion h), by simp [List.foldr_map]⟩
  have hnext (S) {i} (hi : i ∈ R S) {y} (hy : y ∈ S) : next i y ∈ R S := by
    obtain ⟨l, rfl⟩ := hi
    exact ⟨⟨y, hy⟩ :: l, rfl⟩
  obtain ⟨z, -⟩ := hn ∅ countable_empty
  choose G hG using fun S : Set X ↦ show ∃ y, S.Countable → ∀ i ∈ R S, y ∉ B i by
    by_cases hs : S.Countable
    · have := hs.to_subtype
      obtain ⟨y, hy⟩ := hn (R S) (countable_range _)
      exact ⟨y, fun _ ↦ hy⟩
    exact ⟨z, fun h ↦ absurd h hs⟩
  let x : OmegaOne → X := WellFounded.fix (wellFounded_lt (α := OmegaOne))
    fun α rec ↦ G (range fun β : Iio α ↦ rec β β.property)
  have hx (α) : x α = G (x '' Iio α) := by
    rw [show x α = G (range fun β : Iio α ↦ x β) from WellFounded.fix_eq _ _ _]
    congr 1
    ext y
    simp
  obtain ⟨K, hk, hi⟩ := compact_hits ht x
  let A := {i | x i ∈ K}
  have : Infinite A := hi.to_subtype
  obtain ⟨a, ha | ha⟩ := Infinite.exists_strictMono_or_strictAnti A
  · let P (n : ℕ) := x '' Iio (a n).val
    refine ⟨K, ⋃ n, R (P n), hk, mem_iUnion.mpr ⟨0, [], rfl⟩, ?_⟩
    intro i h
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    refine ⟨x (a n), (a n).property, ?_, mem_iUnion.mpr ⟨n + 1, ?_⟩⟩
    · rw [hx]
      exact hG _ ((OmegaOne.countable_Iio _).image x) i hn
    have hlt : (a n).val < (a (n + 1)).val := ha (Nat.lt_succ_self n)
    exact hnext _ (hm (image_mono (Iio_subset_Iio hlt.le)) hn) (mem_image_of_mem _ hlt)
  exact (not_strictAnti_of_wellFoundedLT a ha).elim

private theorem sigmaRelative_of_strategy (h : Wins .compact .fin .history X) :
    SigmaRelative X := by
  classical
  have : LindelofSpace X := menger_lindelof (point_of_finite_choices (k := .compact)
    (fun _ hs ↦ hs) (fun _ ↦ isCompact_singleton) (fun _ ↦ trivial) h.selection)
  obtain ⟨F, hF, hw⟩ := h.out
  let B (s : History X) := {y | ∀ U, Legal .compact U →
    y ∈ ⋃₀ F (extend s.val.1 s.val.2 U) s.val.2}
  have hb (s : History X) (U) (hu : Legal .point U) :
      ∃ V ⊆ U, V.Finite ∧ B s ⊆ ⋃₀ V := by
    by_cases he : univ ∈ unions U
    · obtain ⟨V, hv, hf, hV⟩ := he
      exact ⟨V, hv, hf, hV.symm ▸ subset_univ _⟩
    have hl := unions_legal (k := .compact) (fun _ hs ↦ hs) hu he
    have hlegal (i) : Legal .compact (extend s.val.1 s.val.2 (unions U) i) := by
      rcases lt_or_ge i s.val.2 with hi | hi
      · rw [extend_of_lt hi]
        exact s.property i hi
      rw [extend_of_le hi]
      exact hl
    obtain ⟨hs, hf⟩ := (hw _ hlegal).1 s.val.2
    rw [extend_of_le le_rfl] at hs
    obtain ⟨V, hv, hfin, hsub⟩ := flatten_finite hs hf
    exact ⟨V, hv, hfin, fun _ hx ↦ hsub (hx _ hl)⟩
  by_contra hn
  have avoid (S : Set (History X)) (hs : S.Countable) : ∃ x, ∀ i ∈ S, x ∉ B i := by
    by_contra! hc
    have : Nonempty (History X) := ⟨startHistory⟩
    obtain ⟨f, hf⟩ := countable_iff_exists_subset_range.mp hs
    refine hn ⟨B ∘ f, eq_univ_of_forall fun x ↦ ?_, fun n ↦ hb (f n)⟩
    obtain ⟨i, hi, hx⟩ := hc x
    obtain ⟨n, rfl⟩ := hf hi
    exact mem_iUnion.mpr ⟨n, hx⟩
  have reply (s : History X) (y : X) (hy : y ∉ B s) :
      ∃ V : {U : Set (Set X) // Legal .compact U},
        y ∉ ⋃₀ F (extend s.val.1 s.val.2 V.val) s.val.2 := by
    obtain ⟨U, hU⟩ := not_forall.mp hy
    obtain ⟨hl, hm⟩ := not_imp.mp hU
    exact ⟨⟨U, hl⟩, hm⟩
  let T (s : History X) (y : X) :=
    if hy : y ∉ B s then nextHistory s (reply s y hy).choose else s
  obtain ⟨K, D, hk, h0, hs⟩ := compact_continuations ht startHistory B T avoid
  apply escapes_history F (fun U V n h ↦ hF U V n h) (fun U hu ↦ (hw U hu).2) hk h0
  intro s hsd
  obtain ⟨y, hy, hm, ht⟩ := hs s hsd
  rw [show T s y = _ from dite_eq_left hm] at ht
  exact ⟨_, fun hsub ↦ (reply s y hm).choose_spec (hsub hy), ht⟩

end

/-- On a compactly coherent space a winning k-Menger strategy gives a
countable cover by relatively compact sets. -/
theorem sigmaRelative_of_kOne [CompactlyCoherentSpace X] (h : Wins .compact .fin .history X) :
    SigmaRelative X :=
  sigmaRelative_of_strategy (.inl inferInstance) h

/-- The same strategy bound holds for countably tight pseudoradial spaces. -/
theorem sigmaRelative_of_tight_pseudo [CountablyTightSpace X] [RadialMore.Pseudo X]
    (h : Wins .compact .fin .history X) : SigmaRelative X :=
  sigmaRelative_of_strategy (.inr ⟨inferInstance, inferInstance⟩) h

end TopologyByExample.CoverGames
