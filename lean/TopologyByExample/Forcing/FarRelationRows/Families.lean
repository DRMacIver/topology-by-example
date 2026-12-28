/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.FarRelationRows.GoodSets
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.IndependentSplitting.Ultrafilter

/-!
# Countable families of good sets

Let `δ` be a countable ordinal. Each good set belongs to an ultrafilter which contains the first
`δ` sets of the decreasing sequence and which is inside the good set. If the relation has no free
sequence of length `ω₁`, then for each such ultrafilter `p`, inside `W`, there is a countable family
of good subsets of `W` such that each set around `p` almost contains the intersection of a member of
the family with one of the first `δ` sets of the sequence. This is the general
statement on positive sets, for the sets which meet each of the first `δ` sets of the sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k B : ZFSet.{u}}
variable {A A' C F K O W W' X δ ξ α β p : ZFSet.{u}}

namespace Setting

variable (S : Setting V R k B)

include S

/-! ### Points inside good sets -/

private theorem finite_seq {L : Set ZFSet.{u}} (hL : L.Finite) (hδ : δ ∈ aleph1In V)
    (h0 : ∅ ∈ δ) (hLδ : ∀ ξ ∈ L, ξ ∈ δ) :
    ∃ ζ ∈ δ, ∃ N ∈ ZFSet.omega.{u}, ∀ j ∈ apply B ζ, N ∈ j → ∀ ξ ∈ L, j ∈ apply B ξ := by
  have hw {ξ} (h : ξ ∈ δ) : ξ ∈ aleph1In V := isOrdinal_aleph1In.isTransitive _ hδ h
  induction L, hL using Set.Finite.induction_on with
  | empty => exact ⟨∅, h0, _, ZFSet.omega_zero, fun _ _ _ _ h ↦ h.elim⟩
  | @insert a L _ _ ih =>
    obtain ⟨ζ, hζ, N, hN, h⟩ := ih fun ξ hξ ↦ hLδ ξ (.inr hξ)
    have ha := hLδ a (.inl rfl)
    obtain ⟨η, hη, h1, h2⟩ : ∃ η ∈ δ, AlmostSubset (apply B η) (apply B a) ∧
        AlmostSubset (apply B η) (apply B ζ) := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem (hw ha))
        (isOrdinal_aleph1In.mem (hw hζ)) with h' | rfl | h'
      · exact ⟨ζ, hζ, S.seq_anti (hw hζ) h', .of_subset fun _ h ↦ h⟩
      · exact ⟨a, ha, .of_subset fun _ h ↦ h, .of_subset fun _ h ↦ h⟩
      · exact ⟨a, ha, .of_subset fun _ h ↦ h, S.seq_anti (hw ha) h'⟩
    obtain ⟨N₁, hN₁, h1⟩ := h1
    obtain ⟨N₂, hN₂, h2⟩ := h2
    obtain ⟨c, hc, hc'⟩ := omega_max hN₁ hN₂
    obtain ⟨d, hd, hd'⟩ := omega_max hc hN
    refine ⟨η, hη, d, hd, fun j hj hdj ξ hξ ↦ ?_⟩
    have hjω := sub_omega (S.seq_reals (hw hη)) hj
    obtain ⟨h3, h4⟩ := hd' j hjω hdj
    obtain ⟨h5, h6⟩ := hc' j hjω h3
    rcases hξ with rfl | hξ
    exacts [h1 j hj h5, h j (h2 j hj h6) h4 ξ hξ]

/-- A set which meets the first sets of the sequence belongs to an ultrafilter which contains
these sets. -/
theorem exists_point (hδ : δ ∈ aleph1In V) (h0 : ∅ ∈ δ) (hK : K ∈ realsIn V) (h : Meets B δ K) :
    ∃ ξ ∈ aleph1In V, In k ξ K ∧ ∀ α ∈ δ, In k ξ (apply B α) := by
  have hw {ξ} (h : ξ ∈ δ) : ξ ∈ aleph1In V := isOrdinal_aleph1In.isTransitive _ hδ h
  obtain ⟨s, hs, hsi, hsK, hsB⟩ := IndependentSplitting.exists_pseudointersection (K := K)
    (T := B) hδ S.seq_mem (mem_reals.mp hK).1 fun L hL hLδ m hm ↦ by
      obtain ⟨ζ, hζ, N, hN, hj⟩ := S.finite_seq (L := {x | x ∈ L})
        (IsFiniteIn.finite ((mem_finSubsetsIn aleph1In_mem).mp hL).2.2) hδ h0
          fun ξ hξ ↦ hLδ hξ
      obtain ⟨c, hc, hc'⟩ := omega_max hN hm
      obtain ⟨j, hjK, hcj⟩ := (h ζ hζ).2 c hc
      obtain ⟨hjK, hjB⟩ := ZFSet.mem_inter.mp hjK
      have hjω := sub_omega hK hjK
      refine ⟨j, hjω, (hc' j hjω hcj).2, hjK, fun ξ hξ D _ hD ↦ ?_⟩
      rw [← apply_eq_of_mem (isFunction_of_isFunc S.seq_func) hD]
      exact hj j hjB (hc' j hjω hcj).1 ξ hξ
  obtain ⟨ξ, hξ, h'⟩ := S.exists_in (mem_reals.mpr ⟨hs, hsi.1⟩) hsi
  exact ⟨ξ, hξ, S.up h' hK (.of_subset hsK), fun α hα ↦ S.up h' (S.seq_reals (hw hα))
    (hsB α hα _ (S.seq_reals (hw hα)) (pair_apply_mem (isFunction_of_isFunc S.seq_func)
      ((dom_eq_of_isFunc S.seq_func).symm ▸ hw hα)))⟩

/-! ### Families of good sets -/

/-- Each set around the ultrafilter `p` almost contains the intersection of a member of `C` with one
of the first `δ` sets of the sequence. -/
@[expose] def _root_.TopologyByExample.Forcing.FarRelationRows.Covers
    (V : Set ZFSet.{u}) [TransitiveModel V] (R k B δ p C : ZFSet.{u}) : Prop :=
  ∀ X ∈ realsIn V, Inside V R k p X → ∃ O ∈ C, ∃ α ∈ δ, AlmostSubset (O ∩ apply B α) X

/-- **Countable families of good sets.** If there is no free sequence, then for each ultrafilter
`p` inside `W` which contains the first `δ` sets there is a countable family of good subsets of `W`
which describes the sets around `p`. -/
theorem exists_family (hF : NoFree V R) (hδ : δ ∈ aleph1In V) (h0 : ∅ ∈ δ)
    (hp : p ∈ aleph1In V) (hpB : ∀ α ∈ δ, In k p (apply B α)) (hW : W ∈ realsIn V)
    (hWp : Inside V R k p W) :
    ∃ C ∈ V, C ⊆ realsIn V ∧ IsCountableIn V C ∧ (∀ O ∈ C, Good V R B δ O ∧ O ⊆ W) ∧
      Covers V R k B δ p C := by
  have hP := realsIn_mem (V := V)
  have h1 := aleph1In_mem (M := V)
  have hk := S.filt_mem
  have hpV := trans h1 hp
  have hδV := trans h1 hδ
  let z := ZFSet.sep (fun F ↦ ZFSet.pair p F ∈ k) (realsIn V)
  let J := ZFSet.sep (fun K ↦ ∃ α ∈ δ, ¬ IsInfiniteSubOmega (K ∩ apply B α)) (realsIn V)
  have hz : z ∈ V := sep_mem_of_definable (by zfdef) hP
  have hJ : J ∈ V := by
    refine sep_mem_of_definable ?_ hP
    unfold Definable1
    refine .bex' (.const hδV) (.not ?_)
    exact definable1_infiniteSubOmega.app
      (.inter (.var 1) (.apply (.const S.seq_mem) (.var 0)))
  have hmJ {K} (hK : K ∈ realsIn V) : K ∉ J ↔ Meets B δ K := by
    rw [ZFSet.mem_sep, and_iff_right hK, Meets]
    push Not
    rfl
  have hin {X} (h : Inside V R k p X) : Around V R z X :=
    let ⟨F, hF, hFk, h⟩ := h
    ⟨F, hF, ZFSet.mem_sep.mpr ⟨hF, hFk⟩, h⟩
  obtain ⟨C, hC, hCs, hCc, hCg, hd⟩ := S.toFarRel.exists_family hF hJ
    (ZFSet.mem_sep.mpr ⟨mem_reals.mpr ⟨empty_mem V, ZFSet.empty_subset _⟩, ∅, h0, fun h ↦
      let ⟨_, hn, _⟩ := h.2 _ ZFSet.omega_zero
      ZFSet.notMem_empty _ (ZFSet.mem_inter.mp hn).1⟩) hz (fun K hK ↦ by
        obtain ⟨hK, hKp⟩ := ZFSet.mem_sep.mp hK
        exact (hmJ hK).mpr fun α hα ↦ S.infinite (S.inter hKp (hpB α hα)))
    (fun K hK L hL ↦ by
      obtain ⟨hK, hKp⟩ := ZFSet.mem_sep.mp hK
      obtain ⟨hL, hLp⟩ := ZFSet.mem_sep.mp hL
      exact ZFSet.mem_sep.mpr ⟨inter_reals hK hL, S.inter hKp hLp⟩) hW (hin hWp)
  refine ⟨C, hC, hCs, hCc, fun O hO ↦ ⟨?_, (hCg O hO).2⟩, fun X hX hi ↦ ?_⟩
  · obtain ⟨K, hK, h, hKJ⟩ := (hCg O hO).1
    exact ⟨K, hK, h, (hmJ hK).mp hKJ⟩
  · obtain ⟨O, hO, h⟩ := hd X hX (hin hi)
    obtain ⟨-, α, hα, h⟩ := ZFSet.mem_sep.mp h
    refine ⟨O, hO, α, hα, by_contra fun hn ↦ h ?_⟩
    have := infinite_of_not_almostSubset
      (fun _ h ↦ sub_omega (hCs hO) (ZFSet.mem_inter.mp h).1) hn
    rwa [show O ∩ co X ∩ apply B α = O ∩ apply B α ∩ co X from ZFSet.ext fun n ↦ by
      simp only [ZFSet.mem_inter, and_right_comm]]

end Setting

end TopologyByExample.Forcing.FarRelationRows
