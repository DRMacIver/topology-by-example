/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerQSet.Poset
public import TopologyByExample.Forcing.TowerQSet.Ultrafilter
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.HechlerQSet.Poset
import all TopologyByExample.Forcing.HechlerQSet.Step

/-!
# Laver-Prikry forcing keeps a tower

Consider a name for an infinite set of natural numbers in the Laver-Prikry poset of a good
ultrafilter `U`. For a finite sequence `t`, let `F(t)` be the set of numbers that no condition with
first coordinate `t` can exclude, and let `m(t, k)` be the least element of `F(t ⌢ k) \ F(t)`. If
this difference is nonempty for almost all `k`, then `m(t, ·)` is constant on no member of `U`, and
so it maps a member of `U` into a section of the narrow sequence `A`. There are countably many `t`,
hence one index serves for all of them. No condition forces that the named set is almost disjoint
from a later section of `A`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler Filling Avoid

namespace Tower

variable {N : Set ZFSet.{u}} [TransitiveModel N] {A O U R e V t : ZFSet.{u}}

/-- Later sections of `A` contain almost all of the earlier ones. -/
@[expose] def Increasing (A O : ZFSet.{u}) : Prop :=
  ∀ α ∈ O, ∀ β ∈ O, α ∈ β → ∃ m ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, m ∈ j →
    ZFSet.pair α j ∈ A → ZFSet.pair β j ∈ A

/-- The complements of the members of a tower increase. -/
theorem Codes.increasing {T : ZFSet.{u}} (h : Codes T A O) : Increasing A O := by
  intro α hα β hβ hlt
  obtain ⟨m, hm, hs⟩ := h.decreasing α hα β hβ hlt
  refine ⟨m, hm, fun j hj hmj hjA ↦ (h.mem_iff β hβ j hj).mpr fun hjT ↦ ?_⟩
  exact (h.mem_iff α hα j hj).mp hjA (hs j hjT hmj)

/-- The number `j` is the least new open number at `t ⌢ k`. -/
private def Least (V t k j : ZFSet.{u}) : Prop := Gap V t k j ∧ ∀ i ∈ j, ¬ Gap V t k i

private def Flat (U V t : ZFSet.{u}) : Prop :=
  ∃ D ∈ U, ∀ k ∈ D, ¬ ∃ j ∈ ZFSet.omega.{u}, Gap V t k j

private def Steep (A U V t ξ : ZFSet.{u}) : Prop :=
  ∃ D ∈ U, ∀ k ∈ D, ∃ j ∈ ZFSet.omega.{u}, Least V t k j ∧ ZFSet.pair ξ j ∈ A

private theorem exists_flat_or_steep (hU : Good N A O U) (hV : V ∈ N)
    (ht : t ∈ FS.{u}) (hsmall : ∀ j ∈ ZFSet.omega.{u}, ∃ D ∈ U, ∀ k ∈ D, ¬ Gap V t k j) :
    Flat U V t ∨ ∃ ξ ∈ O, Steep A U V t ξ := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hsub {D k : ZFSet.{u}} (hD : D ∈ U) (hk : k ∈ D) := (hU.infinite D hD).1 hk
  let X := ZFSet.sep (fun k ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ s ∈ FS.{u}, s = snoc t k ∧
    ZFSet.pair s j ∈ V ∧ ZFSet.pair t j ∉ V) ZFSet.omega
  have hX : X ∈ N := sep_mem_of_definable (((PureDelta0.bex 1
    (delta0_gap 3 5 4 1 0)).toDefinable1 (M := N) [ZFSet.omega, FS, t, V]
      (by simp [hw, FS_mem, TransitiveModel.trans FS_mem ht, hV])).of_iff
        fun _ _ ↦ Iff.rfl) hw
  have hXm {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u}) :
      k ∈ X ↔ ∃ j ∈ ZFSet.omega.{u}, Gap V t k j :=
    ZFSet.mem_sep.trans ((and_iff_right hk).trans (exists_congr fun j ↦
      and_congr_right fun _ ↦ gap_iff ht hk))
  obtain ⟨D, hD, h | h⟩ := hU.decides X hX
  swap
  · exact .inl ⟨D, hD, fun k hk hg ↦ h k hk ((hXm (hsub hD hk)).mpr hg)⟩
  let g := ZFSet.pairSep (fun k j ↦ (∃ s ∈ FS.{u}, s = snoc t k ∧ ZFSet.pair s j ∈ V ∧
      ZFSet.pair t j ∉ V) ∧ (∀ i ∈ j, ¬ ∃ s ∈ FS.{u}, s = snoc t k ∧ ZFSet.pair s i ∈ V ∧
        ZFSet.pair t i ∉ V) ∨ k ∉ X ∧ j = ∅) ZFSet.omega ZFSet.omega
  have hg : g ∈ N := pairSep_mem ((((delta0_gap 2 4 3 0 1).and (PureDelta0.ball 1
    (delta0_gap 3 5 4 1 0).not)).or ((PureDelta0.mem 0 5).not.and
      (PureDelta0.isEmpty 1))).toDefinable2 (M := N) [FS, t, V, X] (by
        simp [FS_mem, TransitiveModel.trans FS_mem ht, hV, hX]) |>.of_iff
          fun _ _ ↦ Iff.rfl) hw hw
  have hgm {k j : ZFSet.{u}} : ZFSet.pair k j ∈ g ↔ k ∈ ZFSet.omega ∧ j ∈ ZFSet.omega ∧
      (Least V t k j ∨ k ∉ X ∧ j = ∅) := by
    refine pair_mem_pairSep.trans (and_congr_right fun hk ↦ and_congr_right fun hj ↦
      or_congr (and_congr (gap_iff ht hk) (forall₂_congr fun i _ ↦ not_congr (gap_iff ht hk)))
        Iff.rfl)
  have hgf : ZFSet.IsFunc ZFSet.omega ZFSet.omega g := by
    refine ⟨pairSep_subset, fun k hk ↦ ?_⟩
    by_cases hkX : k ∈ X
    · obtain ⟨j, hj, hjg⟩ := (hXm hk).mp hkX
      obtain ⟨i, hi, h1, h2⟩ := exists_least hj hjg
      refine ⟨i, hgm.mpr ⟨hk, hi, .inl ⟨h1, h2⟩⟩, fun l hl ↦ ?_⟩
      obtain ⟨-, hl, ⟨h3, h4⟩ | ⟨h3, -⟩⟩ := hgm.mp hl
      · rcases (isOrdinal_omega.mem hl).mem_trichotomous (isOrdinal_omega.mem hi) with h | h | h
        exacts [(h2 l h h3).elim, h, (h4 i h h1).elim]
      · exact (h3 hkX).elim
    · refine ⟨∅, hgm.mpr ⟨hk, ZFSet.omega_zero, .inr ⟨hkX, rfl⟩⟩, fun l hl ↦ ?_⟩
      obtain ⟨-, hl, ⟨h3, -⟩ | ⟨-, h3⟩⟩ := hgm.mp hl
      · exact (hkX ((hXm hk).mpr ⟨l, hl, h3⟩)).elim
      · exact h3
  obtain ⟨D', hD', ht'⟩ := hU.tame g hg hgf
  obtain ⟨E, hE, hED, hED'⟩ := hU.directed D hD D' hD'
  rcases ht' with ⟨n, hn, hc⟩ | ⟨ξ, hξ, hc⟩
  · obtain ⟨D₁, hD₁, h₁⟩ := hsmall n hn
    obtain ⟨E₁, hE₁, h₂, h₃⟩ := hU.directed E hE D₁ hD₁
    obtain ⟨k, -, -, hk⟩ := (hU.infinite E₁ hE₁).2 ∅ ZFSet.omega_zero
    obtain ⟨-, -, h' | h'⟩ := hgm.mp (hc k (hED' (h₂ hk)))
    · exact (h₁ k (h₃ hk) h'.1).elim
    · exact (h'.1 (h k (hED (h₂ hk)))).elim
  · refine .inr ⟨ξ, hξ, E, hE, fun k hk ↦ ?_⟩
    obtain ⟨j, hj, hkj, hjA⟩ := hc k (hED' hk)
    obtain ⟨-, -, h' | h'⟩ := hgm.mp hkj
    · exact ⟨j, hj, h', hjA⟩
    · exact (h'.1 (h k (hED hk))).elim

private theorem definable_flat (hU : U ∈ N) (hUs : ∀ D ∈ U, D ⊆ ZFSet.omega.{u})
    (hV : V ∈ N) (hA : A ∈ N) :
    Definable2 N (fun t ξ ↦ t ∈ FS.{u} → (Flat U V t ∨ Steep A U V t ξ)) := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hraw := ((PureDelta0.bex.{u} 3 (PureDelta0.ball 0 (PureDelta0.bex 4
    (delta0_gap 7 9 3 1 0)).not)).or (PureDelta0.bex 3 (PureDelta0.ball 0 (PureDelta0.bex 4
      (((delta0_gap 7 9 3 1 0).and (PureDelta0.ball 0 (delta0_gap 8 10 4 2 0).not)).and
        (PureDelta0.pair_mem 4 0 8))))))
  refine (((PureDelta0.mem 0 4).imp hraw).toDefinable2 (M := N) [ZFSet.omega, U, FS, A, V]
    (by simp [hw, hU, FS_mem, hA, hV])).of_iff fun ρ _ ↦ imp_congr_right fun ht ↦ or_congr ?_ ?_
  · exact exists_congr fun D ↦ and_congr_right fun hD ↦ forall₂_congr fun k hk ↦ not_congr
      (exists_congr fun j ↦ and_congr_right fun _ ↦
        gap_iff (V := V) (t := ρ 0) (j := j) ht (hUs D hD hk))
  · exact exists_congr fun D ↦ and_congr_right fun hD ↦ forall₂_congr fun k hk ↦
      exists_congr fun j ↦ and_congr_right fun _ ↦ and_congr (and_congr
        (gap_iff (V := V) (t := ρ 0) (j := j) ht (hUs D hD hk)) (forall₂_congr fun i _ ↦ not_congr
          (gap_iff (V := V) (t := ρ 0) (j := i) ht (hUs D hD hk)))) Iff.rfl

omit [TransitiveModel N] in
/-- The least new open number tends to infinity along the ultrafilter. -/
private theorem exists_no_gap (hU : Good N A O U)
    (hsmall : ∀ j ∈ ZFSet.omega.{u}, ∃ D ∈ U, ∀ k ∈ D, ¬ Gap V t k j) {b : ZFSet.{u}}
    (hb : b ∈ ZFSet.omega.{u}) : ∃ D ∈ U, ∀ j ∈ b, ∀ k ∈ D, ¬ Gap V t k j := by
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
  clear hb
  induction b with
  | zero =>
    obtain ⟨D, hD⟩ := hU.nonempty
    exact ⟨D, hD, fun j hj ↦ (ZFSet.notMem_empty _ hj).elim⟩
  | succ b ih =>
    obtain ⟨D, hD, h⟩ := ih
    obtain ⟨D', hD', h'⟩ := hsmall _ (zfNat_mem_omega b)
    obtain ⟨E, hE, h1, h2⟩ := hU.directed D hD D' hD'
    refine ⟨E, hE, fun j hj k hk ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
    exacts [h' k (h2 hk), h j hj k (h1 hk)]

/-- Under a good ultrafilter the Laver-Prikry poset is robust. -/
theorem robust_dual (h : IsCopy (dual N U) R (aleph1In N) e) (hUN : U ∈ N)
    (hU : Good N A (aleph1In N) U) (he : e ∈ N) (hA : A ∈ N) (hN : Narrow N A (aleph1In N))
    (hAi : Increasing A (aleph1In N)) (hRO : R ⊆ ZFSet.prod (aleph1In N) (aleph1In N)) :
    Robust N A (aleph1In N) R := by
  intro Neg hn Pos hnm hpm hnp ξ₀ hex
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hO := aleph1In_mem (M := N)
  have ho := isOrdinal_aleph1In (M := N)
  obtain ⟨V, hV, hVs, hVo⟩ := exists_open_set (N := N) (dual_mem hUN) hO he hn
  have hsn {t k : ZFSet.{u}} (ht : t ∈ FS.{u}) (hk : k ∈ ZFSet.omega.{u}) :=
    snoc_mem_finSeqs ht hk
  have hVw {t j : ZFSet.{u}} (h : ZFSet.pair t j ∈ V) : j ∈ ZFSet.omega.{u} :=
    (ZFSet.pair_mem_prod.mp (hVs h)).2
  have hsub {D k : ZFSet.{u}} (hD : D ∈ U) (hk : k ∈ D) := (hU.infinite D hD).1 hk
  -- each number is new at a null set of immediate successors
  have hsmall {t : ZFSet.{u}} (ht : t ∈ FS.{u}) : ∀ j ∈ ZFSet.omega.{u}, ∃ D ∈ U, ∀ k ∈ D,
      ¬ Gap V t k j := fun j hj ↦ by
    by_cases ho : ZFSet.pair t j ∈ V
    · obtain ⟨D, hD⟩ := hU.nonempty
      exact ⟨D, hD, fun k _ hg ↦ hg.2 ho⟩
    rw [hVo t ht] at ho
    simp only [Avoid.Open, not_and, not_forall, not_not] at ho
    obtain ⟨ξ, hξ, ψ, hψ, hc, hjξ⟩ := ho hj
    obtain ⟨D, hD, hDψ⟩ := (mem_dual.mp hψ).2.2 t ht
    refine ⟨D, hD, fun k hk hg ↦ ?_⟩
    have hkw := hsub hD hk
    obtain ⟨η, hη, hc'⟩ := h.surj _ (hsn ht hkw) ψ hψ
    exact ((hVo _ (hsn ht hkw) j).mp hg.1).2 η hη ψ hψ hc' (hnm _ _ _ hjξ
      ((h.le_iff η hη ξ hξ _ (hsn ht hkw) t ht ψ hψ ψ hψ hc' hc).mpr
        (.step ht hkw (hDψ k hk))))
  obtain ⟨ξ₁, hξ₁, hs₁⟩ := exists_countable_bound FS_mem isCountableIn_finSeqs_omega
    (definable_flat hUN (fun D hD ↦ (hU.infinite D hD).1) hV hA) fun t ht ↦ by
      rcases exists_flat_or_steep hU hV ht (hsmall ht) with h | ⟨ξ, hξ, h⟩
      · exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun _ ↦ .inl h⟩
      · exact ⟨ξ, hξ, fun _ ↦ .inr h⟩
  obtain ⟨ξ₂, hξ₂, hs₂⟩ := hN.sections hA FS_mem isCountableIn_finSeqs_omega hV
  refine ⟨ξ₁ ∪ ξ₂, union_mem_of_isOrdinal ho hξ₁ hξ₂, fun η₀ hη₀ hlt ξ₃ hξ₃ m hm ↦ ?_⟩
  have hlt' {ξ' : ZFSet.{u}} (hξ' : ξ' ∈ aleph1In N) (hs : ξ' ⊆ ξ₁ ∪ ξ₂) : ξ' ∈ η₀ := by
    rcases (ho.mem hξ').mem_trichotomous (ho.mem hη₀) with h | h | h
    · exact h
    · exact (ZFSet.mem_irrefl _ (hs (h ▸ hlt))).elim
    · exact (ZFSet.mem_asymm hlt (hs h)).elim
  by_contra hcon
  push Not at hcon
  have hle {ξ η : ZFSet.{u}} (h : ZFSet.pair ξ η ∈ R) := ZFSet.pair_mem_prod.mp (hRO h)
  obtain ⟨s, hs, φ, hφ, hc₁⟩ := h.total ξ₃ (hle hξ₃).1
  -- numbers open at a sequence allowed by `φ` avoid the section from `m` on
  have hAv {t j : ZFSet.{u}} (ht : t ∈ FS.{u}) (hal : ALe t φ s φ)
      (hj : ZFSet.pair t j ∈ V) (hja : ZFSet.pair η₀ j ∈ A) (hmj : m ∈ j) : False := by
    obtain ⟨η, hη, hc⟩ := h.surj t ht φ hφ
    have hηξ := (h.le_iff η hη ξ₃ (hle hξ₃).1 t ht s hs φ hφ φ hφ hc hc₁).mpr hal
    exact ((hVo t ht j).mp hj).2 η hη φ hφ hc (hnm _ _ _ (hcon j (hVw hj) hmj hja) hηξ)
  -- at sequences allowed by `φ` the set of values with new open numbers is null
  have hG {t : ZFSet.{u}} (ht : t ∈ FS.{u}) (hal : ALe t φ s φ) : Flat U V t := by
    obtain ⟨ξ, hξ, hfs⟩ := hs₁ t ht
    refine (hfs ht).resolve_right fun ⟨D, hD, hDs⟩ ↦ ?_
    have hξη : ξ ∈ η₀ := (ho.mem hη₀).isTransitive _ (hlt' hξ₁ fun _ h ↦
      ZFSet.mem_union.mpr (.inl h)) hξ
    obtain ⟨n, hn, hinc⟩ := hAi ξ (ho.isTransitive _ hξ₁ hξ) η₀ hη₀ hξη
    have hb := ZFSet.omega_succ (omega_union hm hn)
    obtain ⟨D', hD', h'⟩ := exists_no_gap hU (hsmall ht) hb
    obtain ⟨D₁, hD₁, h₁⟩ := (mem_dual.mp hφ).2.2 t ht
    obtain ⟨E, hE, hE1, hE2⟩ := hU.directed D hD D' hD'
    obtain ⟨E', hE', hE1', hE2'⟩ := hU.directed E hE D₁ hD₁
    obtain ⟨k, hkw, -, hk⟩ := (hU.infinite E' hE').2 ∅ ZFSet.omega_zero
    obtain ⟨j, hj, hl, hjA⟩ := hDs k (hE1 (hE1' hk))
    have hbj : m ∪ n ∈ j := by
      rcases (isOrdinal_omega.mem hj).mem_trichotomous
        (isOrdinal_omega.mem (omega_union hm hn)) with h | h | h
      · exact (h' j (ZFSet.mem_insert_of_mem _ h) k (hE2 (hE1' hk)) hl.1).elim
      · exact (h' j (h ▸ ZFSet.mem_insert _ _) k (hE2 (hE1' hk)) hl.1).elim
      · exact h
    refine hAv (hsn ht hkw) ((ALe.step ht hkw (h₁ k (hE2' hk))).trans hal (hsn ht hkw) ht)
      hl.1.1 (hinc j hj ?_ hjA) ?_
    · exact mem_of_subset_of_mem hn hj (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hbj
    · exact mem_of_subset_of_mem hm hj (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hbj
  let K₀ := ZFSet.pairSep (fun t k ↦ (∃ j ∈ ZFSet.omega.{u}, ∃ s ∈ FS.{u}, s = snoc t k ∧
    ZFSet.pair s j ∈ V ∧ ZFSet.pair t j ∉ V) ∧ ∃ D ∈ U, k ∉ D ∧ ∀ i ∈ D,
      ¬ ∃ j ∈ ZFSet.omega.{u}, ∃ s ∈ FS.{u}, s = snoc t i ∧
        ZFSet.pair s j ∈ V ∧ ZFSet.pair t j ∉ V) FS ZFSet.omega
  have hK₀m {t k : ZFSet.{u}} (ht : t ∈ FS.{u}) (hk : k ∈ ZFSet.omega.{u})
      (hg : ∃ j ∈ ZFSet.omega.{u}, Gap V t k j) (hf : Flat U V t) : ZFSet.pair t k ∈ K₀ := by
    obtain ⟨D, hD, hDf⟩ := hf
    refine pair_mem_pairSep.mpr ⟨ht, hk, hg.imp fun j h ↦ ⟨h.1, (gap_iff ht hk).mpr h.2⟩, D, hD,
      fun hkD ↦ hDf k hkD hg, fun i hi ⟨j, hj, h⟩ ↦ hDf i hi ⟨j, hj,
        (gap_iff ht (hsub hD hi)).mp h⟩⟩
  have hK₀ : K₀ ∈ dual N U := by
    refine mem_dual.mpr ⟨pairSep_mem (((PureDelta0.bex 2 (delta0_gap 4 5 1 2 0)).and
      (PureDelta0.bex 5 ((PureDelta0.mem 2 0).not.and (PureDelta0.ball 0 (PureDelta0.bex 4
        (delta0_gap 6 7 3 1 0)).not)))).toDefinable2 (M := N) [ZFSet.omega, FS, V, U]
          (by simp [hw, FS_mem, hV, hUN]) |>.of_iff fun _ _ ↦ Iff.rfl) FS_mem hw,
      pairSep_subset, fun t ht ↦ ?_⟩
    by_cases hf : Flat U V t
    · obtain ⟨D, hD, hDf⟩ := hf
      refine ⟨D, hD, fun k hk hkK ↦ ?_⟩
      obtain ⟨-, -, ⟨j, hj, hg⟩, -⟩ := pair_mem_pairSep.mp hkK
      exact hDf k hk ⟨j, hj, (gap_iff ht (hsub hD hk)).mp hg⟩
    · obtain ⟨D, hD⟩ := hU.nonempty
      refine ⟨D, hD, fun k _ hkK ↦ hf ?_⟩
      obtain ⟨-, -, -, D', hD', -, h'⟩ := pair_mem_pairSep.mp hkK
      exact ⟨D', hD', fun i hi ⟨j, hj, hg⟩ ↦ h' i hi ⟨j, hj,
        (gap_iff ht (hsub hD' hi)).mpr hg⟩⟩
  have hψ := union_dual hU.directed hφ hK₀
  have hal' {t : ZFSet.{u}} (hal : ALe t (φ ∪ K₀) s (φ ∪ K₀)) : ALe t φ s φ :=
    ⟨hal.1, fun _ h ↦ h, fun u hu k hk h1 h2 h3 ↦
      hal.2.2 u hu k hk h1 h2 (ZFSet.mem_union.mpr (.inl h3))⟩
  have hD {t : ZFSet.{u}} (ht : t ∈ FS.{u}) :
      ALe t (φ ∪ K₀) s (φ ∪ K₀) → ∀ j, ZFSet.pair t j ∈ V → ZFSet.pair s j ∈ V := by
    generalize hd : dom t = d
    induction d using ZFSet.inductionOn generalizing t with
    | h d ih =>
      intro hal j hj
      rcases eq_empty_or_snoc ht with rfl | ⟨r, hr, k, hk, rfl⟩
      · rwa [(ZFSet.eq_empty s).mpr fun x hx ↦ ZFSet.notMem_empty x (hal.1 hx)]
      · rcases (subset_snoc_iff hs hr hk).mp hal.1 with rfl | hsr
        · exact hj
        · have hal₂ : ALe r (φ ∪ K₀) s (φ ∪ K₀) := ⟨hsr, fun _ h ↦ h, fun u hu k' hk' h1 h2 ↦
            hal.2.2 u hu k' hk' h1 (h2.trans (subset_snoc r k))⟩
          refine ih (dom r) (hd ▸ dom_snoc hr hk ▸ ZFSet.mem_insert _ _) hr rfl hal₂ j ?_
          by_contra hjr
          exact hal.2.2 r hr k hk hsr (fun _ h ↦ h) (ZFSet.mem_union.mpr (.inr (hK₀m hr hk
            ⟨j, hVw hj, hj, hjr⟩ (hG hr (hal' hal₂)))))
  have hfs : ¬ Often fun j ↦ ZFSet.pair s j ∈ V := fun hof ↦ by
    obtain ⟨j, -, hmj, hja, hj⟩ := hs₂ η₀ hη₀ (hlt' hξ₂ fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
      s hs hof m hm
    exact hAv hs .refl hj hja hmj
  obtain ⟨c, hc, hcb⟩ := not_often hfs
  obtain ⟨ζ, hζ, hcζ⟩ := h.surj s hs _ hψ
  have hζ₁ : ZFSet.pair ζ ξ₃ ∈ R := (h.le_iff ζ hζ ξ₃ (hle hξ₃).1 s hs s hs _ hψ φ hφ hcζ hc₁).mpr
    (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
  obtain ⟨η, hηζ, j, hj, hcj, hjη⟩ := hex ζ
    (h.trans hζ (hle hξ₃).1 (hle hξ₃).2 hζ₁ hξ₃) c hc
  have hη := (hle hηζ).1
  obtain ⟨t, ht, χ, hχ, hcη⟩ := h.total η hη
  have h1 := (h.le_iff η hη ζ hζ t ht s hs χ hχ _ hψ hcη hcζ).mp hηζ
  refine ZFSet.mem_asymm hcj (hcb j hj (hD ht ⟨h1.1, fun _ h ↦ h, h1.2.2⟩ j
    ((hVo t ht j).mpr ⟨hj, fun η' hη' χ' hχ' hc' hjn ↦ ?_⟩)))
  have hθ := union_dual hU.directed hχ hχ'
  obtain ⟨ν, hν, hcν⟩ := h.surj t ht _ hθ
  exact hnp j ν (hnm _ _ _ hjn ((h.le_iff ν hν η' hη' t ht t ht _ hθ χ' hχ' hcν hc').mpr
    (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inr h)))) (hpm _ _ _ hjη ((h.le_iff ν hν η hη t ht t
      ht _ hθ χ hχ hcν hcη).mpr (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h))))

end Tower

end TopologyByExample.Forcing
