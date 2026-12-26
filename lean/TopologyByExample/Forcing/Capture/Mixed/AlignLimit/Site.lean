/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Alignment.Successor
public import TopologyByExample.Forcing.Capture.Mixed.Flow.Fusion
public import TopologyByExample.Forcing.Capture.Mixed.TraceLimit.Duties

/-!
# Common sequences for the alignment construction

The two models agree on their initial cuts below a common endpoint.
The supremum of these cuts has countable cofinality. The model
conditions and the list of dense traces are visible there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureAlignLimit

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N S X Y Z : ZFSet.{u}}
  {a b c d e f h i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration CapturePairing CaptureAlignment CaptureFlow

variable {Λ : Layout M} {κ : ZFSet.{u}}

variable {s₀ : Setup Λ X}

/-- At the supremum of the common cuts we can read the model conditions
and a countable list of the dense traces, even when the endpoint has
uncountable cofinality. -/
theorem duties (hu : s₀.Common i) (hg : IsGeneric (Λ.hor hu.mem) G) (hl : Limit i)
    (hb : Λ.Bounded X hu.mem) (hσ : σ ∈ Λ.δ) (hs : σ ⊆ i) (hc : s₀.K ∩ i ⊆ σ)
    (he : ZFSet.sUnion (s₀.K ∩ i) = σ) :
    let N := Λ.view hg s₀.K
    let P := Λ.order hg
    let U := Λ.old hg hσ hs
    let W := (Λ.world ((Λ.cut hσ hu.mem hs).generic hg)).carrier
    (σ = i ∨ ¬Short (Λ.world hg).carrier i) ∧ P.P ∩ N ∈ W ∧ P.P ∩ N ⊆ U.P ∧
      ∃ Z ∈ W, IsCountableIn W Z ∧
        ∀ z, z ∈ Z ↔ ∃ D ∈ N, D ⊆ P.P ∧ P.IsDense D ∧ z = D ∩ N := by
  have hk := s₀.pair.iso.model₁
  by_cases hv : Short (Λ.world hg).carrier i
  swap
  · exact ⟨Or.inr hv, hb _ hg hl hv _ _ hk s₀.sub hu.left σ hσ hs hc⟩
  have h' := (short_iff (s₀.base.ccc hu.mem) hg (trans Λ.mem hu.mem) (Λ.ord.mem hu.mem)).mp hv
  have hσi : σ = i := he.symm.trans (short_sup hk hu.left (Λ.ord.mem hu.mem) h')
  clear he
  subst σ
  have hw : (Λ.world hg).carrier ⊆ (Λ.world ((Λ.cut hu.mem hu.mem hs).generic hg)).carrier := by
    change genericExtension M.carrier (Λ.hor hu.mem).P G ⊆
      genericExtension M.carrier (Λ.hor hu.mem).P (part (Λ.hor hu.mem) G)
    rw [part_self hg.toIsFilter]
  have hm := (s₀.iso hg hu).model₁
  obtain ⟨Z, hz, hh, he⟩ := CaptureNoNew.dense_traces (Λ.order hg) hm.elem.1 hm.elem.2.1
  refine ⟨Or.inl rfl, hw (inter_mem (Λ.order hg).P_mem hm.elem.1), ?_, _, hw hz,
    HasInjectionIn.in_larger_model hh hw, he⟩
  rw [CaptureNoNew.old_here hg hs]
  exact fun _ h ↦ (ZFSet.mem_inter.mp h).1

/-- A list of dense traces with an internal graph. -/
theorem enumerate (hz : Z ∈ V) (hc : IsCountableIn V Z) (ha : a ∈ Z) :
    ∃ D : ℕ → ZFSet.{u}, Series V D ∧ (∀ n, D n ∈ Z) ∧ ∀ z ∈ Z, ∃ n, D n = z := by
  obtain ⟨f, hf, hv⟩ := hasSurjectionIn_of_hasInjectionIn hz omega_mem ha hc
  have hn := isFunction_of_isFunc hv.1
  let D n := apply f (zfNat n)
  refine ⟨D, ?_, fun n ↦ apply_mem_codomain hv.1 (zfNat_mem_omega n), ?_⟩
  · refine ⟨_, hf, fun z ↦ ⟨?_, ?_⟩⟩
    · intro h
      obtain ⟨k, v, rfl⟩ := hn.1 _ h
      have hk := mem_dom.mpr ⟨_, h⟩
      rw [dom_eq_of_isFunc hv.1] at hk
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
      exact ⟨n, congrArg _ (apply_eq_of_mem hn h).symm⟩
    rintro ⟨n, rfl⟩
    exact pair_apply_mem hn ((dom_eq_of_isFunc hv.1).symm ▸ zfNat_mem_omega n)
  intro z h
  obtain ⟨k, hk, h'⟩ := hv.2 _ h
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
  exact ⟨n, apply_eq_of_mem hn h'⟩

/-- Data for the alignment induction at a common limit. -/
structure Site (s₀ : Setup Λ X) where
  /-- The common endpoint. -/
  i : ZFSet.{u}
  endpoint : s₀.Common i
  limit : Limit i
  /-- The horizontal generic at the endpoint. -/
  G : Set ZFSet.{u}
  hg : IsGeneric (Λ.hor endpoint.mem) G
  /-- The supremum of earlier common cuts. -/
  σ : ZFSet.{u}
  hσ : σ ∈ Λ.δ
  le : σ ⊆ i
  cuts : s₀.K ∩ i ⊆ σ
  cases : σ = i ∨ ¬Short (Λ.world hg).carrier i
  /-- An internal cofinal sequence of these cuts. -/
  η : ℕ → ZFSet.{u}
  ladder : Ladder M.carrier σ η
  listed : ∀ n, η n ∈ s₀.K ∩ i
  seen : (Λ.order hg).P ∩ Λ.view hg s₀.K ∈
    (Λ.world ((Λ.cut hσ endpoint.mem le).generic hg)).carrier
  bound : (Λ.order hg).P ∩ Λ.view hg s₀.K ⊆ (Λ.old hg hσ le).P
  /-- Dense traces in the final lifted model. -/
  D : ℕ → ZFSet.{u}
  series : Series (Λ.world ((Λ.cut hσ endpoint.mem le).generic hg)).carrier D
  duties : ∀ z, (∃ n, D n = z) ↔ ∃ E ∈ Λ.view hg s₀.K, E ⊆ (Λ.order hg).P ∧
    (Λ.order hg).IsDense E ∧ z = E ∩ Λ.view hg s₀.K
  /-- Masterhood persists. -/
  transfer : Λ.Transfer X endpoint.mem
  /-- Earlier induction hypotheses. -/
  prior : ∀ j ∈ i, ∀ hj : s₀.Common j, Law s₀ hj.mem

namespace Site

variable (s : Site s₀)

/-- The lifted model at the endpoint. -/
abbrev T := Λ.view s.hg s₀.K

/-- The lifted isomorphism at the endpoint. -/
abbrev g := s₀.image s.hg

/-- The set of model conditions. -/
abbrev U := (Λ.order s.hg).P ∩ s.T

/-- The horizontal generic at the supremum. -/
theorem here : IsGeneric (Λ.hor s.hσ) (part (Λ.hor s.hσ) s.G) :=
  (Λ.cut s.hσ s.endpoint.mem s.le).generic s.hg

/-- The universe in which to fuse the choices. -/
abbrev world := Λ.world s.here

/-- The limit forcing at the supremum. -/
abbrev ambient := Λ.order s.here

/-- Partial version of the model at the supremum. -/
abbrev T₀ := Λ.view s.here s₀.K

/-- Partial version of the isomorphism at the supremum. -/
abbrev g₀ := s₀.image s.here

/-- The complete cut corresponding to the supremum. -/
theorem system_cut :
    Cut (later (V := s.world.carrier) (W := (Λ.world s.hg).carrier) s.ambient
      ((Λ.cut s.hσ s.endpoint.mem s.le).extension s.G)) (Λ.order s.hg) := by
  have h := CaptureNoNew.between (Λ.old_live s.hg s.hσ s.le) (Λ.live s.hg)
    s.hσ s.endpoint.mem s.le
  rw [Λ.old_eq] at h
  exact h

/-- The intermediate order contains every final model condition. -/
theorem included : s.U ⊆ s.ambient.P := by
  have h := s.bound
  rw [Λ.old_eq s.hg s.hσ s.le] at h
  exact h

/-- Each listed cut belongs to both models. -/
theorem common (n : ℕ) : s₀.Common (s.η n) :=
  s.endpoint.before (ZFSet.mem_inter.mp (s.listed n)).2 (ZFSet.mem_inter.mp (s.listed n)).1

/-- Each listed cut is bounded by the supremum. -/
theorem inside (n : ℕ) : s.η n ⊆ s.σ := (Λ.ord.mem s.hσ).subset_of_mem (s.ladder.mem n)

/-- Each listed cut is bounded by the endpoint. -/
theorem below (n : ℕ) : s.η n ⊆ s.i := fun _ h ↦ s.le (s.inside n h)

/-- Comparison of consecutive cuts. -/
theorem step (n : ℕ) : s.η n ⊆ s.η (n + 1) :=
  (Λ.ord.mem (s.common (n + 1)).mem).subset_of_mem (s.ladder.step n)

/-- The vertical forcing at a listed cut in the universe of the supremum. -/
abbrev old (n : ℕ) := Λ.old s.here (s.common n).mem (s.inside n)

/-- The same vertical forcing in the universe of the endpoint. -/
abbrev far (n : ℕ) := Λ.old s.hg (s.common n).mem (s.below n)

/-- The two readings are identical. -/
theorem unchanged (n : ℕ) :
    s.far n = later (V := s.world.carrier) (W := (Λ.world s.hg).carrier) (s.old n)
      ((Λ.cut s.hσ s.endpoint.mem s.le).extension s.G) :=
  CaptureNoNew.old_before s.hg (s.common n).mem s.hσ (s.inside n) s.le (s.below n)

/-- Complete cut into the intermediate limit order. -/
theorem cut (n : ℕ) : Cut (s.old n) s.ambient :=
  CaptureNoNew.between (Λ.old_live s.here _ _) (Λ.live s.here)
    (s.common n).mem s.hσ (s.inside n)

/-- Complete cut into the final order. -/
theorem far_cut (n : ℕ) : Cut (s.far n) (Λ.order s.hg) :=
  CaptureNoNew.between (Λ.old_live s.hg _ _) (Λ.live s.hg)
    (s.common n).mem s.endpoint.mem (s.below n)

/-- Consecutive cuts are complete. -/
theorem increase (n : ℕ) : Cut (s.old n) (s.old (n + 1)) :=
  CaptureNoNew.between (Λ.old_live s.here _ _) (Λ.old_live s.here _ _)
    (s.common n).mem (s.common (n + 1)).mem (s.step n)

/-- The complete cuts in the final universe are also increasing. -/
theorem far_increase (n : ℕ) : Cut (s.far n) (s.far (n + 1)) :=
  CaptureNoNew.between (Λ.old_live s.hg _ _) (Λ.old_live s.hg _ _)
    (s.common n).mem (s.common (n + 1)).mem (s.step n)

end Site

end TopologyByExample.Forcing.CaptureAlignLimit
