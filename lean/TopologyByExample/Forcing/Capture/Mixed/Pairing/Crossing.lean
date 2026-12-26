/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Pairing.Proper
public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# Compatibility from separated reductions

The earlier reduction and its image are compatible at a common
cut. Combine their common refinement first with the earlier target,
and then with the later one. The same argument works horizontally
and vertically.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePairing

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration

variable {Λ : Layout M} {κ : ZFSet.{u}}

/-- The second uncountable ordinal is a nonzero limit. -/
theorem limit_two : Limit (aleph2In V) := by
  have h := isLimitOrdinal_aleph2In (M := V)
  refine ⟨h.1.mem_trans (isOrdinal_aleph1In.mem_trans (by simp) omega_mem_aleph1In)
    aleph1In_mem_aleph2In, fun hu ↦ ?_⟩
  exact ZFSet.mem_irrefl _ (ZFSet.mem_sUnion.mpr ⟨_, h.2.2 _ hu, ZFSet.mem_insert _ _⟩)

/-- A countable subset of the second uncountable ordinal is bounded. -/
theorem long_two : ¬Short V (aleph2In V) := by
  rintro ⟨A, ha, hs, hc, he⟩
  obtain ⟨b, hb, hv⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 ha hs
    (hasInjectionIn_trans ha omega_mem aleph1In_mem hc
      (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1)))
  have hb' : b ∈ ZFSet.sUnion A := he ▸ hb
  obtain ⟨x, hx, hh⟩ := ZFSet.mem_sUnion.mp hb'
  exact ZFSet.mem_irrefl _ ((isOrdinal_aleph2In.mem hb).mem_trans hh (hv hx))

/-- Two reductions at different cuts. The first target must have
appeared by the cut of the second reduction. -/
theorem crossing {S : ForcingPoset V} (c : Cut P Q) (d : Cut P R) (e : Cut R S)
    (ha : a ∈ R.P) (hx : x ∈ shadow Q S a) (hy : y ∈ shadow R S b) (hc : P.Compat x y) :
    S.Compat a b := by
  obtain ⟨z, hz, hzx, hzy⟩ := hc
  have hz' := d.sub hz
  have hv := (mem_shadow.mp hx).2 _ (c.sub hz) (c.mono hzx)
  obtain ⟨w, hw, hwz, hwa⟩ := e.reflect hz' ha hv
  obtain ⟨u, hu, huw, hub⟩ := (mem_shadow.mp hy).2 _ hw (hwz.trans (d.mono hzy))
  exact ⟨_, hu, huw.trans (e.mono hwa), hub⟩

namespace Setup

variable (s₀ : Setup Λ X)

/-- Horizontal orders at the two distinguished indices are matched. -/
theorem matched (hi : s₀.i ∈ Λ.δ) (hj : s₀.j ∈ Λ.δ) :
    apply s₀.h (Λ.hor hi).P = (Λ.hor hj).P ∧
      apply s₀.h (Λ.hor hi).le = (Λ.hor hj).le ∧
      apply s₀.h (Λ.hor hi).one = (Λ.hor hj).one := by
  have hk := (s₀.base.tables s₀.sub).2.1
  have hn := (s₀.base.tables s₀.sub').2.1
  have he := map_apply s₀.pair.iso hk s₀.pair.left
  rw [s₀.pair.fixed _ hk hn, s₀.pair.map, Λ.read hi, Λ.read hj] at he
  exact map_record s₀.pair.iso
    (Λ.read hi ▸ model_apply s₀.pair.iso.model₁ hk s₀.pair.left) he

/-- Choose a reduction in the model and transfer it to the other cut. -/
theorem reductions (hi : s₀.i ∈ Λ.δ) (hj : s₀.j ∈ Λ.δ)
    (hp : p ∈ (Λ.hor s₀.end_mem).P) (hk : p ∈ s₀.K) :
    ∃ v ∈ s₀.K, v ∈ shadow (Λ.hor hi) (Λ.hor s₀.end_mem) p ∧
      apply s₀.h v ∈ shadow (Λ.hor hj) (Λ.hor s₀.end_mem) (apply s₀.h p) := by
  have H₀ := s₀.pair.iso
  have c := Λ.cut hi s₀.end_mem (isOrdinal_aleph2In.subset_of_mem s₀.pair.first)
  have h₁ := s₀.base.knows H₀.model₁ s₀.sub hi s₀.pair.left
  have h₂ := s₀.base.knows H₀.model₁ s₀.sub s₀.end_mem s₀.ord
  have h₃ := s₀.base.knows H₀.model₂ s₀.sub' s₀.end_mem s₀.ord'
  obtain ⟨v, hv, hv', hr⟩ := H₀.model₁.witness h₁.points
    (CaptureNoNew.pure_reduction 1 2 3 4 0 5)
    [(Λ.hor hi).P, (Λ.hor hi).le, (Λ.hor s₀.end_mem).P, (Λ.hor s₀.end_mem).le, p]
    (by simp [h₁.points, h₁.order, h₂.points, h₂.order, hk])
    (P := fun v ↦ Reduces (Λ.hor hi) (Λ.hor s₀.end_mem) v p)
    (fun _ _ ↦ Iff.rfl) (c.reduce _ hp)
  obtain ⟨he, he', -⟩ := s₀.matched hi hj
  refine ⟨_, hv, mem_shadow.mpr ⟨hv', hr⟩, mem_shadow.mpr
    ⟨he ▸ (H₀.mem_iff hv h₁.points).mp hv', ?_⟩⟩
  have hh : CaptureNoNew.Reduction (apply s₀.h (Λ.hor hi).P)
      (apply s₀.h (Λ.hor hi).le) (apply s₀.h (Λ.hor s₀.end_mem).P)
      (apply s₀.h (Λ.hor s₀.end_mem).le) (apply s₀.h v) (apply s₀.h p) :=
    (H₀.transfer_list (CaptureNoNew.pure_reduction 0 1 2 3 4 5)
      [(Λ.hor hi).P, (Λ.hor hi).le, (Λ.hor s₀.end_mem).P, (Λ.hor s₀.end_mem).le, v, p]
      (by simp [h₁.points, h₁.order, h₂.points, h₂.order, hv, hk]) hv).mp hr
  rw [he, he', s₀.pair.fixed _ h₂.points h₃.points, s₀.pair.fixed _ h₂.order h₃.order] at hh
  exact hh

/-- Corresponding horizontal conditions at the last cut are compatible. -/
theorem horizontal (hd : Λ.Continuous)
    (hp : p ∈ (Λ.hor s₀.end_mem).P) (hk : p ∈ s₀.K) :
    (Λ.hor s₀.end_mem).Compat p (apply s₀.h p) := by
  have h := s₀.pair
  have hi := Λ.ord.mem_trans h.first s₀.end_mem
  have hj := Λ.ord.mem_trans h.second s₀.end_mem
  obtain ⟨v, hv, hu, hw⟩ := s₀.reductions hi hj hp hk
  obtain ⟨a, ha, hai, hv'⟩ :=
    find_index h.iso.model₁ (s₀.base.tables s₀.sub).2.1 hv h.left
      (fun _ ht ↦ Λ.hor (Λ.ord.mem_trans ht hi)) (fun _ ht ↦ Λ.read (Λ.ord.mem_trans ht hi))
      (hd _ hi h.limit h.long v (mem_shadow.mp hu).1)
  have ha' := Λ.ord.mem_trans hai hi
  have hcom : s₀.Common a := ⟨isOrdinal_aleph2In.mem_trans hai h.first, ha, h.same ha hai⟩
  obtain ⟨G, hg, hvg⟩ := exists_generic M (Λ.hor ha') hv'
  have hc := hg.compat hvg ((s₀.agree hg hcom hv' hv).mp hvg)
  refine crossing (Λ.cut ha' hi ((Λ.ord.mem hi).subset_of_mem hai))
    (Λ.cut ha' hj ((Λ.ord.mem hj).subset_of_mem ((Λ.ord.mem hj).mem_trans hai h.lt)))
    (Λ.cut hj s₀.end_mem (isOrdinal_aleph2In.subset_of_mem h.second)) ?_ hu hw hc
  exact s₀.base.horizontal_bound hd s₀.end_mem limit_two long_two h.iso.model₁ s₀.sub s₀.ord hj
    (fun _ hx ↦ h.below _ (ZFSet.mem_inter.mp hx).1 (ZFSet.mem_inter.mp hx).2) _ hp hk

end Setup

end TopologyByExample.Forcing.CapturePairing
