/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Choices

/-!
# A simultaneous choice of pairs of blocks

Choose at the nth step with the greatest attainable depth below n. The resulting pairs
eventually meet every fixed depth requirement. A later thinning will remove conflicts
between different rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {f r q k n w i : ZFSet.{u}}

/-- Read the pair of chosen sets at a given row and index. -/
def atPair (f r n : ZFSet.{u}) := apply f (ZFSet.pair r n)

namespace Scene

variable (C : Scene V)

/-- Meet all the attainable depth requirements below n. -/
def Best (i w : ZFSet.{u}) : Prop :=
  C.Initial (fst i) (snd i) w ∧
  ∀ k ∈ snd i, ∀ v ∈ C.options, C.Initial (fst i) (snd i) v →
    C.Depth (fst i) (snd i) k v → C.Depth (fst i) (snd i) k w

private theorem exists_best (hi : i ∈ ZFSet.prod C.R ZFSet.omega)
    : ∃ w ∈ C.options, C.Best i w := by
  obtain ⟨r, hr, n, hn, rfl⟩ := ZFSet.mem_prod.mp hi
  simp only [Best, fst_pair, snd_pair]
  let A := {k ∈ n | ∃ w ∈ C.options, C.Initial r n w ∧ C.Depth r n k w}
  by_cases he : A.Nonempty
  · obtain ⟨k, ⟨hk, w, hw, hi, hd⟩, hl⟩ := largest (A := A)
      ((omega_fin hn).subset (fun _ h ↦ h.1)) (fun _ h ↦ omega_sub hn h.1) he
    exact ⟨w, hw, hi, fun j hj v hv hi' hd' ↦
      C.depth_mono hn (omega_sub hn hk) (omega_sub hn hj)
        (hl j ⟨hj, v, hv, hi', hd'⟩) hw hi hr hd⟩
  obtain ⟨w, hw, hi⟩ := C.initial_empty r n
  exact ⟨w, hw, hi, fun k hk v hv hi' hd' ↦ (he ⟨k, hk, v, hv, hi', hd'⟩).elim⟩

private theorem definable_initial : Definable3 V C.Initial := by
  have ha := C.am
  have hs := C.sm
  have hk := C.km
  have he := C.em
  have hg := C.gm
  unfold Initial both block book Inside low ball disc hood window
  zfdef [definable_hits, definable_fst, definable_snd] <;>
    first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem

private theorem definable_depth :
    Definable3 V fun i k w ↦ C.Depth (fst i) (snd i) k w := by
  have ha := C.am
  have hs := C.sm
  have hk := C.km
  have he := C.em
  have hg := C.gm
  have hr := C.act.mem
  unfold Depth Many both Inside ball disc hood higher window Occurs block book low
  zfdef [definable_hasInjectionIn, definable_hits, definable_fst, definable_snd] <;>
    first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem

private theorem definable_best : Definable2 V C.Best := by
  have ho := C.options_mem
  unfold Best
  zfdef [C.definable_initial, C.definable_depth, definable_fst, definable_snd] <;>
    first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem

/-- A choice table with the initial and eventual properties. -/
structure Table (f : ZFSet.{u}) : Prop where
  mem : f ∈ V
  init : ∀ r ∈ C.R, ∀ n ∈ ZFSet.omega, C.Initial r n (atPair f r n)
  late : ∀ r ∈ C.R, ∀ k ∈ ZFSet.omega, Late fun n ↦ C.Depth r n k (atPair f r n)

theorem exists_table : ∃ f, C.Table f := by
  obtain ⟨f, hf, -, h⟩ := exists_selector_of_definable (prod_mem C.act.mem omega_mem)
    C.options_mem C.definable_best (fun _ hi ↦ C.exists_best hi)
  have hb {r n} (hr : r ∈ C.R) (hn : n ∈ ZFSet.omega) :
      C.Initial r n (atPair f r n) ∧ ∀ k ∈ n, ∀ v ∈ C.options, C.Initial r n v →
        C.Depth r n k v → C.Depth r n k (atPair f r n) := by
    simpa only [Best, fst_pair, snd_pair, atPair] using
      h _ (ZFSet.pair_mem_prod.mpr ⟨hr, hn⟩)
  refine ⟨f, hf, fun _ hr _ hn ↦ (hb hr hn).1, fun r hr k hk ↦ ?_⟩
  refine ((late_mem hk).and (C.depth_exists hr hk)).mono fun n hn he ↦ ?_
  obtain ⟨hk, v, hv, hi, hd⟩ := he
  exact (hb hr hn).2 k hk v hv hi hd

end Scene

end TopologyByExample.Forcing.SplittingLimit.Build
