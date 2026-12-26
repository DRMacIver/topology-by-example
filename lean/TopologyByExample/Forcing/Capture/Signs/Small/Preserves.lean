/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Screening

/-!
# Bounds for simultaneous requests in the model

Once the ordinal bound is fixed, the hypothesis refers only to
earlier tests. The conclusion concerns every finite set of sufficiently
high columns of the specified size.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Check

open Germ Program CaptureFrame CaptureVertices Filter

variable {E W g v e A H c t f l a b n m r d k Z α δ ξ q I u : ZFSet.{u}}
  {P J : Size.{u}} {K : Columns.{u}} {D : Device.{u}}

/-- The bound works for the indicated parameters. -/
def Preserves (V : Set ZFSet.{u}) [TransitiveModel V] (S B r : ZFSet.{u})
    (D : Device.{u}) (q : ZFSet.{u}) (J : Size.{u}) (K : Columns.{u})
    (u ξ : ZFSet.{u}) : Prop :=
  Suitable S B u → ∀ t ∈ S, Allowed u t → (∀ m ∈ ZFSet.omega, J (Screen D q K u t m)) →
    ∀ Z ∈ B, Graded S B (early B r ξ) (scope u) Z →
      ∀ b ∈ pool (aleph1In V), HasInjectionIn V b (quota u) →
        (∀ α ∈ b, ξ ⊆ α) → J (Works D q K u t Z b)

theorem bound_iff {k : ℕ} (hb : Small (aleph1In V) b) :
    HasInjectionIn V b (zfNat k) ↔ {x | x ∈ b}.ncard ≤ k := by
  have hm := trans (pool_mem aleph1In_mem) (mem_pool.mpr hb)
  have hk := trans (omega_mem (M := V)) (zfNat_mem_omega k)
  rw [hasInjectionIn_iff_size hm hk (size_zfNat k ▸ ENat.natCast_ne_top _),
    size_zfNat, size, ← hb.1.cast_ncard_eq, Nat.cast_le]

theorem restrict_early (hr : Ranked V B r) : Internal V (early B r) := by
  have h := hr.graph
  have hm (ξ) (hξ : ξ ∈ V) : early B r ξ ∈ V :=
    sep_mem_of_definable (by zfdef [def_app, app_mem]) hr.mem
  have hd : Definable2 V fun y ξ ↦ ∀ z ∈ V, z ∈ y ↔ z ∈ early B r ξ := by
    zfdef [hr.growth.test]
  refine ⟨hm, hd.of_iff fun ρ hρ ↦ ?_⟩
  exact ⟨fun h ↦ ZFSet.ext fun z ↦
    ⟨fun hz ↦ (h z (trans (hρ 0) hz)).mp hz,
      fun hz ↦ (h z (trans (hm _ (hρ 1)) hz)).mpr hz⟩, fun e z _ ↦ by rw [e]⟩

theorem screen_basic (h : Reserve V P J K) (D : Device.{u}) (hq : q ∈ V) :
    Definable3 V fun u t m ↦ J (Screen D q K u t m) := by
  have hd := basic_def h (screen_def D hq h.definition)
  have he : Definable3 V fun u t m ↦
      J (Screen D q K (unpack (ZFSet.pair u (ZFSet.pair t m))).1
        (unpack (unpack (ZFSet.pair u (ZFSet.pair t m))).2).1
        (unpack (unpack (ZFSet.pair u (ZFSet.pair t m))).2).2) := by zfdef [hd]
  simpa only [unpack_pair] using he

theorem preserves_def (F : Frame V S X B) (hs : Stored V S B) (hr : Ranked V B r)
    (h : Reserve V P J K) (D : Device.{u}) (hq : q ∈ V) :
    Definable2 V (Preserves V S B r D q J K) := by
  have hS := hs.domain
  have hB := hs.tests
  have hω := omega_mem (M := V)
  have hA := pool_mem (aleph1In_mem (M := V))
  have hE := restrict_early hr
  let works (x : ZFSet.{u}) := J (Works D q K (unpack (unpack x).1).1
    (unpack (unpack x).1).2 (unpack (unpack x).2).1 (unpack (unpack x).2).2)
  have hw : Definable1 V works := basic_def h (works_def D hq h.definition)
  have hd : Definable2 V fun u ξ ↦
      Suitable S B u → ∀ t ∈ S, Allowed u t →
        (∀ m ∈ ZFSet.omega, J (Screen D q K u t m)) → ∀ Z ∈ B,
        Graded S B (early B r ξ) (scope u) Z → ∀ b ∈ pool (aleph1In V),
        HasInjectionIn V b (quota u) → (∀ α ∈ b, ξ ⊆ α) →
          works (ZFSet.pair (ZFSet.pair u t) (ZFSet.pair Z b)) := by
    unfold scope quota
    zfdef [suitable_def hs, allowed_def, screen_basic h D hq, graded_def F hs, hE.mem, hE.defn,
      definable_hasInjectionIn (V := V), hw,
      internal_left.mem, internal_left.defn, internal_right.mem, internal_right.defn]
  unfold Preserves
  simpa only [works, unpack_pair] using hd

end Check

end TopologyByExample.Forcing.CaptureSmall
