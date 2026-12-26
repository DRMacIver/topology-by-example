/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Masters.Single
public import TopologyByExample.Forcing.Proper.CountableGeneric

/-!
# Bounded tests for product masters

The tests for a master only quantify over a model, the two order
relations and the underlying sets of conditions. Thus they can also
be reflected into countable elementary submodels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

variable {R₀ : ForcingPoset V}

/-- Predensity in the form used for reflection. -/
def Predense (C L K p : ZFSet.{u}) :=
  p ∈ C ∧ ∀ D ∈ K, (D ⊆ C ∧ ∀ u ∈ C, ∃ d ∈ D, ZFSet.pair d u ∈ L) →
    ∀ v ∈ C, ZFSet.pair v p ∈ L →
      ∃ a ∈ D, a ∈ K ∧ ∃ w ∈ C, ZFSet.pair w v ∈ L ∧ ZFSet.pair w a ∈ L

/-- Predensity is bounded. -/
theorem pure_predense (i j k l : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    Predense (ρ i) (ρ j) (ρ k) (ρ l) :=
  (pureDelta0_isNGeneric.reindex (fun | 0 => i | 1 => j | 2 => k | _ => l)).of_iff
    fun _ ↦ Iff.rfl

/-- The bounded and usual versions of model genericity coincide. -/
theorem predense_iff : Predense P.P P.le K p ↔ IsNGenericIn V P K p := by
  refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
  · intro h D hd hsub hden v hv
    obtain ⟨a, ha, ha', hc⟩ := h D hd ⟨hsub, hden⟩ v hv.mem_left hv
    exact ⟨a, ZFSet.mem_inter.mpr ⟨ha, ha'⟩, hc⟩
  rintro h D hd ⟨hsub, hden⟩ v _ hv
  obtain ⟨a, ha, hc⟩ := h D hd hsub hden v hv
  exact ⟨a, (ZFSet.mem_inter.mp ha).1, (ZFSet.mem_inter.mp ha).2, hc⟩

/-- The combined ordinary and product predensity test. -/
def Joint (C L E F K p : ZFSet.{u}) :=
  Predense C L K p ∧ ∀ y ∈ E, (∃ t u, y = ZFSet.pair t u ∧ t = p) → Predense E F K y

/-- The combined test is bounded. -/
theorem pure_joint (i j k l m n : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    Joint (ρ i) (ρ j) (ρ k) (ρ l) (ρ m) (ρ n) :=
  ((pure_predense i j m n).and (PureDelta0.ball k
    ((PureDelta0.bex_pair 0 (PureDelta0.eq 1 (n + 3))).imp
      (pure_predense (k + 1) (l + 1) (m + 1) 0)))).of_iff fun _ ↦ Iff.rfl

/-- The combined test characterizes masters. -/
theorem joint_iff : Joint R₀.P R₀.le (prodPoset R₀ P).P (prodPoset R₀ P).le K p ↔
    Master R₀ P K p := by
  refine ⟨fun h ↦ ⟨predense_iff.mp h.1, fun w hw ↦ predense_iff.mp
    (h.2 _ (ZFSet.pair_mem_prod.mpr ⟨h.1.1, hw⟩) ⟨_, _, rfl, rfl⟩)⟩,
      fun h ↦ ⟨predense_iff.mpr h.basic, ?_⟩⟩
  rintro _ hy ⟨_, w, rfl, rfl⟩
  exact predense_iff.mpr (h.product w (ZFSet.pair_mem_prod.mp hy).2)

/-- The master property is first-order. -/
theorem def_master (R P : ForcingPoset V) : Definable2 V (Master R P) := by
  have hp := P.P_mem
  have hd : Definable2 V fun K p ↦ IsNGenericIn V R K p ∧
      ∀ w ∈ P.P, IsNGenericIn V (prodPoset R P) K (ZFSet.pair p w) := by
    zfdef [definable2_isNGenericIn R, definable2_isNGenericIn (prodPoset R P)]
  exact hd.of_iff fun _ _ ↦ ⟨fun h ↦ ⟨h.1, h.2⟩, fun h ↦ ⟨h.basic, h.product⟩⟩

end TopologyByExample.Forcing.CaptureMarks
