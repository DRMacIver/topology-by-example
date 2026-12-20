/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibreChain.Base
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Sober
import Mathlib.Data.Set.Finite.Lemmas

/-!
# Rigidity of finite chains over a dense set

Specialization recovers the fibres and their linear orders. A homeomorphism
preserves each point's level and the length of its fibre. Thus a dense set
of fibres with unique lengths forces the induced map on a Hausdorff base to
be the identity. Each irreducible closed set is contained in a single fibre,
where its point of greatest level is generic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.FibreChain

variable {X : Type} [TopologicalSpace X] {n : X → ℕ}

/-- On a separable space, a countable dense set can be given distinct positive labels. -/
theorem exists_label (X : Type) [TopologicalSpace X] [SeparableSpace X] :
    ∃ n : X → ℕ, Dense {x | 0 < n x} ∧ InjOn n {x | 0 < n x} := by
  classical
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  let := hc.toEncodable
  let n (x : X) := if h : x ∈ D then (Encodable.encode (⟨x, h⟩ : D)).succ else 0
  have hD : {x | 0 < n x} = D := by
    ext x
    by_cases hx : x ∈ D <;> simp [n, hx]
  refine ⟨n, ?_⟩
  rw [hD]
  refine ⟨hd, ?_⟩
  intro x hx y hy h
  simp only [n, dite_eq_left hx, dite_eq_left hy, Nat.succ.injEq] at h
  exact congrArg Subtype.val (Encodable.encode_injective h)

omit [TopologicalSpace X] in
private theorem eq_of_base_level {u v : Space n} (hb : u.base = v.base)
    (hl : u.level.val = v.level.val) : u = v := by
  rcases u with ⟨x, i⟩
  rcases v with ⟨y, j⟩
  change x = y at hb
  subst y
  exact congrArg (Space.mk x) (Fin.ext hl)

/-- The specialization order is the disjoint union of the reversed chains. -/
theorem specializes_iff_base_level [T1Space X] {u v : Space n} :
    u ⤳ v ↔ u.base = v.base ∧ v.level.val ≤ u.level.val := by
  rcases u with ⟨x, i⟩
  rcases v with ⟨y, j⟩
  constructor
  · intro h
    have hb : x = y := (h.map continuous_base).eq
    subst y
    exact ⟨rfl, (specializes_iff x i j).mp h⟩
  · rintro ⟨hb, hl⟩
    change x = y at hb
    subst y
    exact (specializes_iff x i j).mpr hl

/-- The fibre orders distinguish all points when the base is T₁. -/
theorem t0 [T1Space X] : T0Space (Space n) := by
  refine ⟨fun _ _ h ↦ ?_⟩
  obtain ⟨hb, hl⟩ := specializes_iff_base_level.mp h.specializes
  exact eq_of_base_level hb ((specializes_iff_base_level.mp h.specializes').2.antisymm hl)

/-- Over a Hausdorff base, every irreducible closed set has a greatest level. -/
theorem quasiSober [T2Space X] : QuasiSober (Space n) := by
  refine ⟨fun {S} hs hc ↦ ?_⟩
  obtain ⟨⟨x, i⟩, hi⟩ := hs.nonempty
  have h := (hs.isPreirreducible.image _ continuous_base.continuousOn).subsingleton
  let I := {j : Fin (n x + 1) | (⟨x, j⟩ : Space n) ∈ S}
  obtain ⟨j, hj, hmax⟩ := Set.exists_max_image I id I.toFinite ⟨i, hi⟩
  refine ⟨⟨x, j⟩, isGenericPoint_iff_specializes.mpr ?_⟩
  rintro ⟨y, k⟩
  refine ⟨fun hsp ↦ hsp.mem_closed hc hj, fun hk ↦ ?_⟩
  have hxy : x = y := h (mem_image_of_mem _ hi) (mem_image_of_mem _ hk)
  subst y
  exact (specializes_iff x j k).mpr (hmax k hk)

/-- The images of all smaller levels must fit strictly below the image of a point. -/
private theorem level_le [T1Space X] (e : Space n ≃ₜ Space n) (z : Space n) :
    z.level.val ≤ (e z).level.val := by
  rcases z with ⟨x, i, hi⟩
  change i ≤ (e ⟨x, ⟨i, hi⟩⟩).level.val
  induction i with
  | zero => exact Nat.zero_le _
  | succ i ih =>
    let u : Space n := ⟨x, ⟨i, by omega⟩⟩
    let v : Space n := ⟨x, ⟨i + 1, hi⟩⟩
    have hv : v ⤳ u := specializes_iff_base_level.mpr ⟨rfl, Nat.le_succ i⟩
    obtain ⟨hb, hl⟩ := specializes_iff_base_level.mp (hv.map e.continuous)
    have hlt : (e u).level.val < (e v).level.val := by
      refine lt_of_le_of_ne hl fun he ↦ ?_
      have he' := e.injective (eq_of_base_level hb.symm he)
      exact (Nat.lt_succ_self i).ne (congrArg (fun z ↦ z.level.val) he')
    exact Nat.succ_le_of_lt (lt_of_le_of_lt (ih (by omega)) hlt)

/-- The top of a fibre maps into the fibre of the image of any of its points. -/
private theorem label_le [T1Space X] (e : Space n ≃ₜ Space n) (z : Space n) :
    n z.base ≤ n (e z).base := by
  have hb := (((specializes_top z).map e.continuous).map continuous_base).eq
  rw [← hb]
  exact (level_le e (top n z.base)).trans (Nat.le_of_lt_succ (e (top n z.base)).level.isLt)

/-- Homeomorphisms preserve the label of each fibre. -/
theorem label_eq [T1Space X] (e : Space n ≃ₜ Space n) (z : Space n) :
    n (e z).base = n z.base := by
  refine le_antisymm ?_ (label_le e z)
  simpa only [e.symm_apply_apply] using label_le e.symm (e z)

/-- Distinct positive labels on a dense set force every homeomorphism to be the identity. -/
theorem rigid [T2Space X] (hd : Dense {x | 0 < n x}) (hi : InjOn n {x | 0 < n x}) :
    RigidSpace (Space n) := by
  refine ⟨fun e ↦ ?_⟩
  have h : Space.base ∘ e ∘ bottom n = id := by
    refine Continuous.ext_on hd (continuous_base.comp (e.continuous.comp continuous_bottom))
      continuous_id ?_
    intro x hx
    have he : n (e (bottom n x)).base = n x := label_eq e (bottom n x)
    exact hi (show 0 < n (e (bottom n x)).base from he.symm ▸ hx) hx he
  apply Homeomorph.ext
  intro z
  refine eq_of_base_level ?_ (le_antisymm ?_ (level_le e z))
  · exact (((specializes_bottom z).map e.continuous).map continuous_base).eq.trans
      (congrFun h z.base)
  · have hl := level_le e.symm (e z)
    rw [e.symm_apply_apply] at hl
    exact hl

end TopologyByExample.FibreChain
