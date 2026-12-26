/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RadialTraces.Last
public import TopologyByExample.OpenProblems.Resolved.RadialTraces.Tests
import TopologyByExample.Forcing.HechlerIteration.Poset
import TopologyByExample.Forcing.HechlerQSet.Separate
import TopologyByExample.Forcing.HechlerQSet.Poset
import TopologyByExample.Forcing.Iteration.Listing
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.Universe.QSet

/-!
# Creation and preservation at a successor

Adapt the generic values of HechlerQSet.Separate to the growth sets of Dow (1997).
When creating the witness, intersect a membership table with the positive information
already in a stem. This gives the limited names used in the hitting lemma.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Dow

open TransitiveModel Hechler Avoid Tower

section
variable {N : Set ZFSet.{u}} [TransitiveModel N] {R O B e : ZFSet.{u}}

private theorem often_values (h : IsCopy (blocks N O B) R O e) (hB : B ∈ N)
    (hO : O ∈ N) (he : e ∈ N) {H ξ : ZFSet.{u}} (hξN : ξ ∈ N)
    (hgen : ∀ D ∈ N, (∀ ξ ∈ O, ∃ η ∈ D, η ∈ O ∧ ZFSet.pair η ξ ∈ R) → ∃ ξ ∈ H, ξ ∈ D)
    (hξ : Often fun k ↦ ZFSet.pair ξ k ∈ B)
    (hi : ξ ∈ O) :
    Often fun k ↦ k ∈ values (blocks N O B) e H ∧ ZFSet.pair ξ k ∈ B := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hF := blocks_mem hO hB
  intro m hm
  let D := ZFSet.sep (fun ζ ↦ ∃ s ∈ FS.{u}, ∃ φ ∈ blocks N O B,
    ZFSet.pair ζ (ZFSet.pair s φ) ∈ e ∧ ∃ k ∈ ZFSet.omega.{u}, m ∈ k ∧ k ∈ ran s ∧
      ZFSet.pair ξ k ∈ B) O
  have hD : D ∈ N := by
    refine sep_mem_of_definable (((PureDelta0.bex.{u} 1 (PureDelta0.bex 3
      ((pair_pair_mem 2 1 0 5).and (PureDelta0.bex 6 ((PureDelta0.mem 8 0).and
        ((PureDelta0.mem_ran 0 2).and (PureDelta0.pair_mem 9 0 10))))))).toDefinable1 (M := N)
        [FS, blocks N O B, e, ZFSet.omega, m, ξ, B] fun z hz ↦ ?_).of_iff fun _ _ ↦ Iff.rfl) hO
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    exacts [FS_mem, hF, he, hw, trans hw hm, hξN, hB]
  obtain ⟨ζ, hζ, hζD⟩ := hgen D hD fun η hη ↦ by
    obtain ⟨s, hs, φ, hφ, hc⟩ := h.total η hη
    have hno := (mem_blocks.mp hφ).2.2 s hs ξ hi
    obtain ⟨c, hcw, hb⟩ := not_often hno
    obtain ⟨k, hk, hck, hkB⟩ := hξ _ (omega_union hm hcw)
    have hmk := mem_of_subset_of_mem hm hk (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hck
    have hck := mem_of_subset_of_mem hcw hk (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hck
    have hsk := snoc_mem_finSeqs hs hk
    obtain ⟨ζ, hζ, hc'⟩ := h.surj _ hsk φ hφ
    exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, _, hsk, φ, hφ, hc', k, hk, hmk,
      mem_ran.mpr ⟨_, mem_snoc.mpr (.inl rfl)⟩, hkB⟩, hζ,
        (h.le_iff ζ hζ η hη _ hsk s hs φ hφ φ hφ hc' hc).mpr
          (.step hs hk fun hp ↦ ZFSet.mem_asymm hck (hb k hk ⟨hkB, hp⟩))⟩
  obtain ⟨-, s, hs, φ, hφ, hc, k, hk, hmk, hks, hkB⟩ := ZFSet.mem_sep.mp hζD
  exact ⟨k, hk, hmk, ZFSet.mem_sep.mpr ⟨hk, ζ, hζ, s, hs, φ, hφ, hc, hks⟩, hkB⟩

end

/-- The growth forcing at a stage, with the growth family `B`. -/
@[expose] def Uses (N : Set ZFSet.{u}) [TransitiveModel N] (R O B : ZFSet.{u}) : Prop :=
  B ∈ N ∧ ∃ e ∈ N, IsCopy (blocks N O B) R O e

/-- All infinite subsets of `C` in the model meet all late sections of `A`. -/
@[expose] def Inside (N : Set ZFSet.{u}) (O A C : ZFSet.{u}) : Prop :=
  ∀ x ∈ N, x ⊆ C → Often (· ∈ x) → ∃ ξ ∈ O, ∀ η ∈ O, ξ ∈ η → Hits A η (· ∈ x)

variable {M : CTM.{u}} {b : Book M} {β A B : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- Every old narrow sequence stays narrow, and the new real works for any old
family of traces on the growth sets. -/
theorem successor (hβ : β ∈ aleph2In M.carrier) (hg : b.Good β)
    (hG : IsGeneric (b.poset (b.index_succ hβ)) G)
    (hK : IsGeneric (b.poset (b.index_lt hβ)) (b.res G β))
    (hc : Uses (M.extend _ hK).carrier (b.rel hβ (b.res G β)) (aleph1In M.carrier) B)
    (hA : A ∈ (M.extend _ hK).carrier) :
    let O := aleph1In M.carrier
    (Narrow (M.extend _ hK).carrier A O → Narrow (M.extend _ hG).carrier A O) ∧
    (Traces O B A → ∃ C ∈ (M.extend _ hG).carrier,
      (∀ i ∈ O, Often (fun k ↦ ZFSet.pair i k ∈ B) → Hits B i (· ∈ C)) ∧
        Inside (M.extend _ hG).carrier O A C) := by
  intro O
  let N := (M.extend _ hK).carrier
  let P := fsStagePoset M b.mem b.func (b.index_lt hβ) (Book.name_mem hβ) hg.1 hK
  have hKG := Book.extend_mono (b.index_succ hβ) (b.index_lt hβ)
    (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG hK
  have h1 : P.P = aleph1In N :=
    (ccc_aleph1In_eq M _ (fsIter_hasCCC M b.mem b.func β (b.index_lt hβ)) hK).symm
  obtain ⟨H, hH, hgen, htable⟩ := last_filter hβ hg hG hK
  obtain ⟨hB, e, he, hc⟩ := hc
  let F := blocks N O B
  have hF : F ∈ N := blocks_mem P.P_mem hB
  have hO : O ∈ N := P.P_mem
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hit (x Γ : ZFSet.{u}) (ho : Often (· ∈ x)) (hΓ : Γ ∈ N)
      (hs : Γ ⊆ ZFSet.prod ZFSet.omega P.P)
      (hm : ∀ j ∈ ZFSet.omega.{u}, j ∈ x ↔ ∃ q ∈ H, ZFSet.pair j q ∈ Γ)
      (ht : Narrow N A O ∨ Traces O B A ∧ ∀ j q, ZFSet.pair j q ∈ Γ → Occurs F e q j) :
      ∃ ξ ∈ O, ∀ η ∈ O, ξ ∈ η → Hits A η (· ∈ x) := by
    have ht' : Narrow N A (aleph1In N) ∨ Traces (aleph1In N) B A ∧
        ∀ j q, ZFSet.pair j q ∈ Γ → Occurs F e q j := by rw [← h1]; exact ht
    obtain ⟨ξ, hξ, h⟩ := hits_late hgen h1 hc he hB hA hΓ hs
      (ho.mono fun j hj ↦ (hm j hj).mp) ht'
    rw [← h1] at hξ h
    exact ⟨ξ, hξ, fun η hη hl ↦ (h η hη hl).mono fun j hj h ↦ ⟨h.1, (hm j hj).mpr h.2⟩⟩
  constructor
  · intro hn x hx ho
    obtain ⟨Y, hY, -, hy⟩ := htable x hx
    let Γ := ZFSet.pairSep (fun j q ↦ ZFSet.pair q j ∈ Y) ZFSet.omega O
    have hm : Γ ∈ N := pairSep_mem (((PureDelta0.pair_mem 1 0 2).toDefinable2
      (M := N) [Y] (by simp [N, hY])).of_iff fun _ _ ↦ Iff.rfl) hw hO
    refine hit x Γ ho hm Filling.pairSep_subset (fun j hj ↦ (hy j hj).trans ?_) (.inl hn)
    exact exists_congr fun q ↦ and_congr_right fun hq ↦
      by
        unfold Γ
        rw [pair_mem_pairSep, and_iff_right hj, and_iff_right (show q ∈ O from hgen.subset hq)]
  intro ha
  refine ⟨values F e H, values_mem (hKG hF) (hKG he) hH, fun i hi ho ↦ ?_, ?_⟩
  · have hv := often_values hc hB hO he (H := H) (trans hO hi) (fun D hD hd ↦
      hgen.meets_dense D hD fun p hp ↦ by
        obtain ⟨q, hq, -, hl⟩ := hd p hp
        exact ⟨q, hq, hl⟩) ho hi
    exact hv.mono fun _ _ h ↦ h.symm
  intro x hx hs ho
  obtain ⟨Y, hY, hy, hxy⟩ := htable x hx
  let Γ := ZFSet.pairSep (fun j q ↦ ZFSet.pair q j ∈ Y ∧ Occurs F e q j) ZFSet.omega O
  have hm : Γ ∈ N := pairSep_mem ((((PureDelta0.pair_mem 1 0 2).and (PureDelta0.bex 3
    (PureDelta0.bex 5 ((pair_pair_mem 3 1 0 7).and (PureDelta0.mem_ran 2 1))))).toDefinable2
      (M := N) [Y, FS, F, e] (by
        simp [show Y ∈ N from hY, FS_mem, hF, show e ∈ N from he])).of_iff fun _ _ ↦ Iff.rfl) hw hO
  refine hit x Γ ho hm Filling.pairSep_subset ?_
    (.inr ⟨ha, fun _ _ h ↦ (pair_mem_pairSep.mp h).2.2.2⟩)
  intro j hj
  constructor
  · intro hjx
    obtain ⟨p, hp, hpy⟩ := (hxy j hj).mp hjx
    obtain ⟨-, q, hq, hq'⟩ := ZFSet.mem_sep.mp (hs hjx)
    obtain ⟨r, hr, hrp, hrq⟩ := hgen.directed hp hq
    exact ⟨r, hr, pair_mem_pairSep.mpr ⟨hj, hgen.subset hr, hy _ _ _ hrp hpy,
      occurs_mono hc hrq hq'⟩⟩
  · rintro ⟨r, hr, hrj⟩
    exact (hxy j hj).mpr ⟨r, hr, (pair_mem_pairSep.mp hrj).2.2.1⟩

end TopologyByExample.Forcing.Dow
