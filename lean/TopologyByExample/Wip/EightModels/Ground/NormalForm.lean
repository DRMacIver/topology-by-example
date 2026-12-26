/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Ground.Points
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.Layer020
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Borel tests are locally constant at late points

Fix a finite tuple `c` of points in the ground model. For each Borel test there is a stage `β` with
the following property: each tuple `x` of a given number of different points after `β` lies in a box
of trees of the stage `β` such that the test has the same truth value at `(x', c)` for all such
tuples `x'` in the box. This is proved by induction on the Borel set. In the step for a countable
union the boxes in which the union holds, together with the boxes which have no such box below them,
form a dense set, and late tuples meet a countable part of it.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel PartitionForcing PartitionTight Encodable RandomGuess IndependentSplitting
  CreatureQSet

variable {V : Set ZFSet.{u}} [TransitiveModel V] {ι r α β γ A : ZFSet.{u}} {G U : ZFSet.{u} → Set ℕ}
  {m n : ℕ} {S S' : Set ℕ} {c : List (Pt (points V U))}

/-- The property `P` of tuples has the same truth value for all tuples of `m` late points in a
suitable box around a given one. The trees of the box belong to the stage `β`. -/
def LocConst (β : ZFSet.{u}) (m : ℕ) (P : List (Pt (points V U)) → Prop) : Prop :=
  ∀ x, Spot m β x → ∃ S, IsBox V U m β S ∧ Within S x ∧
    ∀ x', Spot m β x' → Within S x' → (P x' ↔ P x)

/-- A definable relation between natural numbers is a set of the model. -/
theorem exists_real_of_definable {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 V P) :
    ∃ D ∈ reals V, ∀ i m : ℕ, Nat.pair i m ∈ D ↔ P (zfNat i) (zfNat m) := by
  obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := V) (f := Nat.pair) Primrec₂.natPair
  have hω := omega_mem (M := V)
  refine ⟨{k | P (zfNat k.unpair.1) (zfNat k.unpair.2)}, mem_reals (P := fun k ↦
    ∃ i ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair i m) k ∈ φ ∧ P i m)
    (by zfdef [hP]) fun k ↦ ?_, fun i m ↦ by simp⟩
  simp only [exists_nat, hp, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨i, m, rfl, h⟩
    simpa using h
  · exact fun h ↦ ⟨_, _, (Nat.pair_unpair k).symm, h⟩

namespace IsSystem

variable (H : IsSystem V ι r G U)

include H

theorem locConst_mono {P : List (Pt (points V U)) → Prop} (hβ : β ∈ aleph1In V) (hγβ : γ ∈ β)
    (h : LocConst γ m P) : LocConst β m P := fun x hx ↦
  let ⟨S, hS, hSx, h⟩ := h x (hx.mono hγβ)
  ⟨S, H.isBox_mono hβ hγβ hS, hSx, fun x' hx' hSx' ↦ h x' (hx'.mono hγβ) hSx'⟩

/-- The relation between Borel sets and stages at which they are locally constant is definable. -/
theorem exists_constRel : ∃ L : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop, Definable3 V L ∧
    ∀ (c : List (Pt (points V U))) (m n : ℕ), ∀ β ∈ aleph1In V, ∀ A,
      L (natSet (code c (Nat.pair m n))) β A ↔
        LocConst β m fun x ↦ natSet (code (x ++ c) n) ∈ A := by
  obtain ⟨Z, hZ, hZ'⟩ := H.exists_spotRel
  obtain ⟨W, hW, hW'⟩ := H.exists_withinRel
  obtain ⟨B, hB, hB'⟩ := H.exists_boxRel
  have hPω := powersetIn_mem (omega_mem (M := V))
  have hT := H.isSpace_points.tspace
  have hTm := hT.mem
  refine ⟨fun C β A ↦ ∀ z ∈ tspace (points V U), Z C β z →
    ∃ s ∈ powersetIn V ZFSet.omega.{u}, B C β s ∧ W s z ∧
      ∀ z' ∈ tspace (points V U), Z C β z' → W s z' →
        (z' ∈ A ↔ z ∈ A), by zfdef [hZ, hW, hB], fun c m n β hβ A ↦ ?_⟩
  constructor
  · intro h x hx
    obtain ⟨s, hs, k₁, k₂, k₃⟩ := h _ (code_mem_tspace _ _) ((hZ' c m n β hβ _).mpr ⟨x, hx, rfl⟩)
    obtain ⟨S, hS, rfl⟩ := exists_real hs
    have hb := (hB' c m n β hβ S hS).mp k₁
    refine ⟨S, hb, (within_append hx.length hb.cond.full).mp ((hW' S hS _ _).mp k₂),
      fun x' hx' hSx' ↦ k₃ _ (code_mem_tspace _ _) ((hZ' c m n β hβ _).mpr ⟨x', hx', rfl⟩)
        ((hW' S hS _ _).mpr ((within_append hx'.length hb.cond.full).mpr hSx'))⟩
  · rintro h _ - hz
    obtain ⟨x, hx, rfl⟩ := (hZ' c m n β hβ _).mp hz
    obtain ⟨S, hb, hSx, h⟩ := h x hx
    have hS := hb.cond.real
    refine ⟨_, natSet_mem_powerset hS, (hB' c m n β hβ S hS).mpr hb,
      (hW' S hS _ _).mpr ((within_append hx.length hb.cond.full).mpr hSx), ?_⟩
    rintro _ - hz' hw
    obtain ⟨x', hx', rfl⟩ := (hZ' c m n β hβ _).mp hz'
    exact h x' hx' ((within_append hx'.length hb.cond.full).mp ((hW' S hS _ _).mp hw))

/-- A box of basic open sets which fixes the first `k` values of all points. -/
theorem exists_open_box (k : ℕ) (x : List (Pt (points V U))) :
    ∃ S, IsBox V U x.length ∅ S ∧ Within S x ∧ ∀ x' : List (Pt (points V U)),
      x'.length = x.length → Within S x' → ∀ (i : ℕ) (y y' : Pt (points V U)), x[i]? = some y →
        x'[i]? = some y' → ∀ j < k, (j ∈ y'.val ↔ j ∈ y.val) := by
  classical
  choose ν hν hxν using fun y : Pt (points V U) ↦ exists_stage_of_pt y
  let p (i : ℕ) : Set Str := if h : i < x.length then below Set.univ (seg (pt U (ν x[i])) k)
    else Set.univ
  have h0 := H.isNext (zero_mem_aleph1 (M := V))
  have hp (i : ℕ) : p i ∈ Trees U ∅ := by
    unfold p
    split_ifs
    · exact cone_mem h0 _
    · exact (H.admissible zero_mem_aleph1).full
  have hc := H.isCond_codeTuple (n := x.length) (p := p) (fun i ↦ ⟨∅, zero_mem_aleph1, hp i⟩)
    fun i hi ↦ dite_eq_right (not_lt.mpr hi)
  have hpi {i : ℕ} (hi : i < x.length) : p i = below Set.univ (seg (pt U (ν x[i])) k) :=
    dite_eq_left hi
  refine ⟨codeTuple p, ⟨hc, fun i ↦ by rw [tupleOf_codeTuple]; exact hp i⟩, fun i y hy ↦ ?_,
    fun x' hx' hw i y y' hy hy' j hj ↦ ?_⟩
  · obtain ⟨hi, rfl⟩ := List.getElem?_eq_some_iff.mp hy
    rw [tupleOf_codeTuple, hpi hi, hxν]
    refine meets_pset.mpr fun l ↦ ⟨trivial, ?_⟩
    exact (le_total l k).imp (seg_prefix _) (seg_prefix _)
  · obtain ⟨hi, rfl⟩ := List.getElem?_eq_some_iff.mp hy
    have hw := hw i y' hy'
    rw [tupleOf_codeTuple, hpi hi, hxν] at hw
    have h := ((meets_pset.mp hw k).2.prefix_of_length (by simp)).eq_of_length (by simp)
    rw [hxν y', hxν x[i]]
    have h := congrArg (fun s : Str ↦ s[j]?) h
    simp only [seg, List.getElem?_map, List.getElem?_range hj, Option.map_some,
      Option.some.injEq] at h
    exact Bool.eq_iff_iff.mp h

/-- **Borel tests are locally constant at late points.** -/
theorem exists_locConst (c : List (Pt (points V U))) (m n : ℕ)
    (hA : A ∈ borelIn V (tspace (points V U))) :
    ∃ β ∈ aleph1In V, LocConst β m fun x ↦ natSet (code (x ++ c) n) ∈ A := by
  obtain ⟨L, hL, hL'⟩ : ∃ L : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 V L ∧
      ∀ β ∈ aleph1In V, ∀ A, L β A ↔ LocConst β m fun x ↦ natSet (code (x ++ c) n) ∈ A := by
    obtain ⟨L, hL, hL'⟩ := H.exists_constRel
    have hC : natSet.{u} (code c (Nat.pair m n)) ∈ V := H.isSpace_points.code_real _ _
    exact ⟨L (natSet (code c (Nat.pair m n))), by zfdef [hL], hL' c m n⟩
  have hT := H.isSpace_points.tspace
  have hTm := hT.mem
  have hb := borelIn_mem hTm
  have hω := omega_mem (M := V)
  have ho := aleph1In_mem (M := V)
  suffices h : ∃ β ∈ aleph1In V, L β A from
    let ⟨β, hβ, h⟩ := h
    ⟨β, hβ, (hL' β hβ A).mp h⟩
  refine borel_induction hTm (P := fun A ↦ ∃ β ∈ aleph1In V, L β A) (by zfdef [hL])
    (fun k ↦ ?_) (fun A hA ⟨β, hβ, h⟩ ↦ ?_) (fun f hf hff ih ↦ ?_) hA
  · -- a basic set is decided by finitely many values of the points
    refine ⟨∅, zero_mem_aleph1, (hL' _ zero_mem_aleph1 _).mpr fun x hx ↦ ?_⟩
    obtain ⟨S, hS, hSx, h⟩ := H.exists_open_box (k.unpair.2 + 1) x
    refine ⟨S, hx.length ▸ hS, hSx, fun x' hx' hSx' ↦ ?_⟩
    simp only [ZFSet.mem_sep, code_mem_tspace, true_and, zfNat_mem_natSet]
    have hl : x'.length = x.length := hx'.length.trans hx.length.symm
    rw [← Nat.pair_unpair k]
    rcases hk : k.unpair.1 with _ | i
    · simp [hl]
    · simp only [pair_succ_mem_code]
      by_cases hi : i < x.length
      · have hi' : i < x'.length := hl ▸ hi
        rw [List.getElem?_append_left hi, List.getElem?_append_left hi',
          List.getElem?_eq_getElem hi, List.getElem?_eq_getElem hi']
        simpa using h x' hl hSx' i _ _ (List.getElem?_eq_getElem hi) (List.getElem?_eq_getElem hi')
          _ (Nat.lt_succ_self _)
      · rw [List.getElem?_append_right (not_lt.mp hi), List.getElem?_append_right
          (hl ▸ not_lt.mp hi), hl]
  · refine ⟨β, hβ, (hL' β hβ _).mpr fun x hx ↦ ?_⟩
    obtain ⟨S, hS, hSx, h⟩ := (hL' β hβ A).mp h x hx
    refine ⟨S, hS, hSx, fun x' hx' hSx' ↦ ?_⟩
    simp only [ZFSet.mem_sep, code_mem_tspace, true_and]
    exact not_congr (h x' hx' hSx')
  · -- one stage for all members of the sequence
    have hfA {k A} (h : ZFSet.pair k A ∈ f) := ZFSet.pair_mem_prod.mp (hff.1 h)
    obtain ⟨α, hα, hαf⟩ := exists_countable_bound hω (isCountableIn_omega) (R := fun k β ↦
      ∃ A ∈ borelIn V (tspace (points V U)), ZFSet.pair k A ∈ f ∧ L β A) (by zfdef [hL])
      fun k hk ↦ by
        obtain ⟨A, hA, -⟩ := hff.2 k hk
        obtain ⟨β, hβ, h⟩ := ih k A hA
        exact ⟨β, hβ, A, (hfA hA).2, hA, h⟩
    have hαf {k A} (h : ZFSet.pair k A ∈ f) :
        LocConst α m fun x ↦ natSet (code (x ++ c) n) ∈ A := by
      obtain ⟨β, hβ, A', -, hA', hL⟩ := hαf k (hfA h).1
      obtain rfl : A = A' := (hff.2 k (hfA h).1).unique h hA'
      exact H.locConst_mono hα hβ ((hL' β (mem_aleph1_trans hβ hα) A).mp hL)
    -- the boxes in which the union holds
    obtain ⟨Z, hZ, hZ'⟩ := H.exists_spotRel
    obtain ⟨W, hW, hW'⟩ := H.exists_withinRel
    have hC : natSet.{u} (code c (Nat.pair m n)) ∈ V := H.isSpace_points.code_real _ _
    let Good (s : ZFSet.{u}) : Prop := ∃ k ∈ ZFSet.omega.{u},
      ∃ A ∈ borelIn V (tspace (points V U)), ZFSet.pair k A ∈ f ∧ ∀ z ∈ tspace (points V U),
        Z (natSet (code c (Nat.pair m n))) α z → W s z → z ∈ A
    have hαV := trans ho hα
    have hGood : Definable1 V Good := by zfdef [hZ, hW]
    have hG {S : Set ℕ} (hS : IsCond V U m S) : Good (natSet S) ↔ ∃ k A, ZFSet.pair k A ∈ f ∧
        ∀ x, Spot m α x → Within S x → natSet (code (x ++ c) n) ∈ A := by
      constructor
      · rintro ⟨k, -, A, -, hA, h⟩
        exact ⟨k, A, hA, fun x hx hSx ↦ h _ (code_mem_tspace _ _) ((hZ' c m n α hα _).mpr
          ⟨x, hx, rfl⟩) ((hW' S hS.real _ _).mpr ((within_append hx.length hS.full).mpr hSx))⟩
      · rintro ⟨k, A, hA, h⟩
        refine ⟨k, (hfA hA).1, A, (hfA hA).2, hA, ?_⟩
        rintro _ - hz hw
        obtain ⟨x, hx, rfl⟩ := (hZ' c m n α hα _).mp hz
        exact h x hx ((within_append hx.length hS.full).mp ((hW' S hS.real _ _).mp hw))
    have hPm := (H.power m).P_mem
    have hle := definable_le (H.power m)
    let D := ZFSet.sep (fun s ↦ Good s ∨ ∀ s' ∈ (H.power m).P, (H.power m).Le s' s → ¬ Good s')
      (H.power m).P
    have hD : D ∈ V := sep_mem_of_definable (by zfdef [hGood, hle]) hPm
    obtain ⟨α', hα', hseal⟩ := H.exists_sealed_box hD ZFSet.sep_subset fun p hp ↦ by
      by_cases h : ∃ s ∈ (H.power m).P, (H.power m).Le s p ∧ Good s
      · obtain ⟨s, hs, hsp, h⟩ := h
        exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, .inl h⟩, (ForcingPoset.Compat.of_le hsp).symm⟩
      · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr fun s hs hsp hG ↦ h ⟨s, hs, hsp, hG⟩⟩, .refl hp⟩
    obtain ⟨δ, hδ, hαδ, hα'δ⟩ := exists_max hα hα'
    obtain ⟨ε, hε, hap⟩ := H.exists_apart hδ
    obtain ⟨β, hβ, hδβ, hεβ⟩ := exists_max hδ hε
    have hαβ := mem_trans_aleph1 hβ hαδ hδβ
    have hα'β := mem_trans_aleph1 hβ hα'δ hδβ
    refine ⟨β, hβ, (hL' β hβ _).mpr fun x hx ↦ ?_⟩
    obtain ⟨S, hSD, hS, hSx⟩ := hseal x (hx.mono hα'β)
    refine ⟨S, H.isBox_mono hβ hα'β hS, hSx, fun x' hx' hSx' ↦ ?_⟩
    simp only [ZFSet.mem_sep, code_mem_tspace, true_and]
    rcases (ZFSet.mem_sep.mp hSD).2 with h | h
    · obtain ⟨k, A, hA, h⟩ := (hG hS.cond).mp h
      exact iff_of_true ⟨k, (hfA hA).1, A, (hfA hA).2, hA, h x' (hx'.mono hαβ) hSx'⟩
        ⟨k, (hfA hA).1, A, (hfA hA).2, hA, h x (hx.mono hαβ) hSx⟩
    · -- no member of the sequence holds at a late tuple in the box
      have key {x : List (Pt (points V U))} (hx : Spot m β x) (hSx : Within S x) :
          ¬ ∃ k ∈ ZFSet.omega.{u}, ∃ A ∈ borelIn V (tspace (points V U)), ZFSet.pair k A ∈ f ∧
            natSet (code (x ++ c) n) ∈ A := by
        rintro ⟨k, -, A, -, hA, hxA⟩
        obtain ⟨S', hS', hSx', h'⟩ := hαf hA x (hx.mono hαβ)
        obtain ⟨p, hp, h₁, h₂⟩ := (H.power_compat_iff hS.cond hS'.cond).mpr fun i ↦ by
          rcases Nat.lt_or_ge i m with hi | hi
          · have hi : i < x.length := hx.length.symm ▸ hi
            exact hap _ ((H.isBox_mono hδ hα'δ hS).tree i) _ ((H.isBox_mono hδ hαδ hS').tree i)
              x[i] ((hx.after _ (List.getElem_mem hi)).mono hεβ)
              (hSx i _ (List.getElem?_eq_getElem hi)) (hSx' i _ (List.getElem?_eq_getElem hi))
          · rw [hS.cond.full i hi, hS'.cond.full i hi]
            exact ⟨_, H.admissible_all.full, subset_rfl, subset_rfl⟩
        obtain ⟨p, hpc, rfl⟩ := H.exists_isCond hp
        refine h _ hp h₁ ((hG hpc).mpr ⟨k, A, hA, fun y hy hpy ↦ ?_⟩)
        exact (h' y hy (hpy.mono ((hpc.subset_iff).mpr
          ((H.power_le_iff hpc hS'.cond).mp h₂)))).mpr hxA
      exact iff_of_false (key hx' hSx') (key hx hSx)

end IsSystem

end TopologyByExample.Forcing.EightModels
