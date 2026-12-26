/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Context.Bounds
public import TopologyByExample.Forcing.TreePoset.Params

/-!
# A table of bounds for all horizontal extensions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G J : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}

/-- A submodel contains a value paired with a given key. -/
theorem model_entry (hk : Model V θ K) (hf : f ∈ K) (hi : i ∈ K)
    (ha : ZFSet.pair i a ∈ f) : ∃ b ∈ K, ZFSet.pair i b ∈ f := by
  obtain ⟨b, hb, _, h⟩ := hk.witness (hk.sUnion_mem (hk.sUnion_mem hf))
    (PureDelta0.pair_mem 1 0 2) [i, f] (by simp [hi, hf])
    (P := fun b ↦ ZFSet.pair i b ∈ f) (fun _ _ ↦ Iff.rfl)
    ⟨_, snd_mem_sUnion_sUnion ha, ha⟩
  exact ⟨_, hb, h⟩

/-- Closure under the application operation, with its empty default. -/
theorem model_apply (hk : Model V θ K) (hf : f ∈ K) (hi : i ∈ K) : apply f i ∈ K := by
  have he : apply f i =
      ZFSet.sUnion (ZFSet.sep (fun b ↦ ZFSet.pair i b ∈ f) (ZFSet.sUnion (ZFSet.sUnion f))) := by
    unfold apply
    congr 1
    ext b
    rw [ZFSet.mem_sep, ZFSet.mem_sep, and_iff_right_of_imp (fun h ↦ mem_ran.mpr ⟨i, h⟩),
      and_iff_right_of_imp snd_mem_sUnion_sUnion]
  rw [he]
  exact hk.sUnion_mem (hk.sep (hk.sUnion_mem (hk.sUnion_mem hf)) (PureDelta0.pair_mem 1 0 2)
    [i, f] (by simp [hi, hf]) fun _ _ ↦ Iff.rfl)

/-- Reading the components of a coded order in an elementary submodel. -/
theorem model_record (hk : Model V θ K) (h : record P ∈ K) :
    P.P ∈ K ∧ P.le ∈ K ∧ P.one ∈ K :=
  ⟨(hk.unpair h).1, hk.unpair (hk.unpair h).2⟩

/-- Recover a small power set by separation. -/
theorem model_power (hk : Model V θ K) (ha : a ∈ K) (hb : b ∈ K)
    (hs : powersetIn V a ⊆ b) : powersetIn V a ∈ K := by
  have he : powersetIn V a = ZFSet.sep (fun x ↦ ∀ z ∈ x, z ∈ a) b := by
    ext x
    rw [ZFSet.mem_sep]
    refine ⟨fun h ↦ ⟨hs h, fun _ hz ↦ ((mem_powersetIn (hk.trans ha)).mp h).2 hz⟩, ?_⟩
    rintro ⟨hx, h⟩
    exact (mem_powersetIn (hk.trans ha)).mpr ⟨trans (hk.trans hb) hx, fun _ hz ↦ h _ hz⟩
  rw [he]
  exact hk.sep hb (PureDelta0.ball 0 (PureDelta0.mem 0 2)) [a] (by simp [ha]) fun _ _ ↦ Iff.rfl

/-- In the extension the name table will give a rank bound at each cut. -/
def Supplies (L : Layout M) (α F : ZFSet.{u}) :=
  ∀ i, ∀ hi : i ∈ L.δ, (∃ a, ZFSet.pair i a ∈ F) ∧
    ∀ a, ZFSet.pair i a ∈ F → BoundName (L.hor hi) α a

/-- A single internal table of the required names. -/
theorem supplies (L : Layout M) (hα : α ∈ M.carrier) :
    ∃ F ∈ M.carrier, Supplies L α F := by
  let R i a := Pick boundRule M.carrier (apply L.E i) (check ∅ α) (check ∅ α) (check ∅ α) a
  have hd : Definable2 M.carrier R := by
    have h : Uniform.{u} fun V _ ρ ↦
        Pick boundRule V (apply (ρ 0) (ρ 2)) (ρ 1) (ρ 1) (ρ 1) (ρ 3) := by
      uform [pick_terms boundRule, Term.value]
    exact ((definable h).spec L.horizontal).spec (check_mem (empty_mem _) hα)
  have h (i) (hi : i ∈ L.δ) (a) : R i a ↔ BoundName (L.hor hi) α a := by
    unfold R Pick
    rw [L.read hi, read_record]
    rfl
  obtain ⟨Y, hy, hv⟩ := collection_of_definable hd L.mem fun i hi ↦ by
    have hm := check_mem (empty_mem M.carrier) hα
    obtain ⟨a, ha, hc⟩ := exists_canonical boundRule (L.hor hi).P_mem (L.hor hi).le_mem
      (L.hor hi).one_mem hm hm hm
    exact ⟨_, ha, (h i hi _).mpr hc⟩
  refine ⟨_, pairSep_mem hd L.mem hy, fun i hi ↦ ?_⟩
  obtain ⟨a, ha, hr⟩ := hv _ hi
  exact ⟨⟨a, Filling.pair_mem_pairSep.mpr ⟨hi, ha, hr⟩⟩,
    fun b hb ↦ (h i hi b).mp (Filling.pair_mem_pairSep.mp hb).2.2⟩

/-- A model containing the table has a name for the desired bound at each of its cuts. -/
theorem Supplies.view {L : Layout M} (h : Supplies L α F) {hi : i ∈ L.δ}
    (hg : IsGeneric (L.hor hi) G) (hk : Model M.carrier θ K) (hi' : i ∈ K) (hf : F ∈ K)
    (ha : α ∈ M.carrier) (ho : α.IsOrdinal) :
    bound (L.world hg).carrier α ∈ L.view hg K := by
  obtain ⟨a, ha'⟩ := (h i hi).1
  obtain ⟨b, hb, hb'⟩ := model_entry hk hf hi' ha'
  exact ((h i hi).2 b hb').lift hk hb ha ho (L.top hi) hg

end TopologyByExample.Forcing.CaptureMixed
