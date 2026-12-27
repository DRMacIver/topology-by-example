/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalHomotopyTracks
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Homotopies moving in a compact metrizable set

To control tracks in a compact metrizable subset one can choose
countably many coordinates, even if the whole target is nonmetrizable.
This permits the use of countable paracompactness in the product theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.NormalHomotopy

universe u

variable {X : Type*} [TopologicalSpace X] [NormalSpace X] {A : Set X}
  {Y : Type u} [TopologicalSpace Y] {K : Set Y}

/-- If coordinates separating points of the compact set give a
normal product, all homotopies moving within this set extend. -/
theorem of_track_coordinates {J : Type u} [NormalSpace (Y × (J → I))]
    (hA : IsClosed A) (hY : IsNormalANR Y) (f : C(face A (0 : I), Y))
    (hK : IsCompact K) (e : C(Y, J → I)) (he : InjOn e K)
    (hf : ∀ a : face A (0 : I), start f a.val.1 = f a ∨ start f a.val.1 ∈ K ∧ f a ∈ K) :
    ∃ F : C(X × I, Y), ∀ a : face A (0 : I), F a = f a := by
  have := hY.1
  have := hY.2.1
  have : T4Space Y := ⟨⟩
  let D := diagonal Y ∪ K ×ˢ K
  let G := (start f).comp (ContinuousMap.fst : C(X × I, X))
  let p : C(face A (0 : I), D) :=
    ⟨_, ((G.continuous.comp continuous_subtypeVal).prodMk f.continuous).codRestrict hf⟩
  let q : C(D, Y) := ⟨_, continuous_subtypeVal.snd⟩
  refine of_proper_coordinates hA hY p q (isProperMap_diagonal_union_square hK) (e.comp q)
    ?_ G (fun _ ↦ rfl)
  rintro ⟨⟨x, y⟩, hy⟩ ⟨⟨x', z⟩, hz⟩ h h'
  change x = x' at h
  subst x'
  change x = y ∨ x ∈ K ∧ y ∈ K at hy
  change x = z ∨ x ∈ K ∧ z ∈ K at hz
  refine Subtype.ext (Prod.ext rfl ?_)
  by_cases hx : x ∈ K
  · exact he (hy.elim (fun h ↦ h ▸ hx) And.right) (hz.elim (fun h ↦ h ▸ hx) And.right) h'
  exact (hy.resolve_right fun h ↦ hx h.1).symm.trans (hz.resolve_right fun h ↦ hx h.1)

/-- A compact metrizable bound on the moving tracks allows countable
paracompactness of the target in place of paracompactness. -/
theorem of_metrizable_compact_tracks [CountablyParacompactSpace Y] [MetrizableSpace K]
    (hA : IsClosed A) (hY : IsNormalANR Y) (f : C(face A (0 : I), Y)) (hK : IsCompact K)
    (hf : ∀ a : face A (0 : I), start f a.val.1 = f a ∨ start f a.val.1 ∈ K ∧ f a ∈ K) :
    ∃ F : C(X × I, Y), ∀ a : face A (0 : I), F a = f a := by
  have := hY.1
  have := hY.2.1
  have : T4Space Y := ⟨⟩
  have : TietzeExtension.{u} I := .of_retract ⟨_, continuous_subtypeVal⟩
    ⟨projIcc 0 1 zero_le_one, continuous_projIcc⟩
    (by ext1 i; exact projIcc_val zero_le_one i)
  let _ := metrizableSpaceMetric K
  have := isCompact_iff_compactSpace.mp hK
  obtain ⟨i, hi⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := K)
  obtain ⟨e, he⟩ := (⟨i, hi.continuous⟩ : C(K, ℕ → I)).exists_restrict_eq hK.isClosed
  let e' : C(Y, ULift.{u} ℕ → I) :=
    ⟨fun y n ↦ e y n.down, continuous_pi fun n ↦ (continuous_apply n.down).comp e.continuous⟩
  have : NormalSpace (Y × (ULift.{u} ℕ → I)) := normalSpace_prod_of_countablyParacompactSpace
  refine of_track_coordinates hA hY f hK e' ?_ hf
  intro x hx y hy h
  have hxy : e x = e y := funext fun n ↦ congrFun h (ULift.up n)
  exact congrArg Subtype.val (hi.injective
    ((DFunLike.congr_fun he ⟨x, hx⟩).symm.trans (hxy.trans (DFunLike.congr_fun he ⟨y, hy⟩))))

end TopologyByExample.NormalHomotopy
