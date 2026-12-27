/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Capture.Mixed.Threads.Thread

/-!
# Reconstructing the possible conditions from cofinally many values

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureThreads

open TransitiveModel CaptureCuts

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ : ZFSet.{u}}
  {G J : Set ZFSet.{u}}

/-- At a particular cut the possible conditions are precisely the ones
compatible with the given Boolean value. -/
def Represents (P : ForcingPoset V) (X A : ZFSet.{u}) : Prop :=
  ∀ p ∈ P.P, p ∈ X ↔ Over P p A

/-- The representation law projects across a complete inclusion. -/
theorem Represents.project (hx : Represents Q X A) (h : Cut P Q) :
    Represents P X (cover P Q A) :=
  fun _ hp ↦ (hx _ (h.sub hp)).trans (h.over hp).symm

/-- A representation makes the family stable at that order. -/
theorem Represents.stable (hx : Represents Q X A) (ha : Value Q A) (h : Cut Q P) :
    Stable P Q.P X := by
  intro p hp hv
  obtain ⟨x, hu, q, hq, hqp, hqx⟩ := (hx _ hp).mp hv
  refine ⟨q, hq, h.mono hqp, fun r hr hl ↦ (hx _ hr).mpr ?_⟩
  exact ⟨_, ha.down (((h.le hr hq).mp hl).trans hqx) hu, .refl hr⟩

/-- From cofinally many representations we get coherence throughout the system. -/
theorem make_thread (s : System P D) (hm : X ∈ V) (hs : X ⊆ P.P) (ho : P.one ∈ X)
    (hu : ∀ ⦃p q⦄, P.Le p q → p ∈ X → q ∈ X)
    (hd : ∀ Q, Earlier Q P D → ∃ R, Cut Q R ∧ ∃ A, Represents R X A) :
    Thread P D X := by
  refine ⟨hm, hs, ho, hu, fun B hb ↦ ?_⟩
  obtain ⟨Q, h, rfl⟩ := s.atCut _ hb
  obtain ⟨R, g, A, hx⟩ := hd _ h
  exact (hx.project g).stable (g.value _) h.toCut

/-- An old point belongs to the family of a single later condition exactly when
it is compatible with the projection of that condition. -/
theorem over_shadow (h : Cut P R) (hp : p ∈ P.P) :
    Over P p (shadow P R r) ↔ R.Compat p r := by
  rw [shadow, h.over hp]
  simp only [Over, ZFSet.mem_singleton, exists_eq_left]

/-- A represented value at a cut is the projection of any realization. -/
theorem Represents.shadow_eq (hx : Represents Q X A) (ha : Value Q A)
    (h : Cut Q R) (hv : ∀ p ∈ Q.P, R.Compat p r ↔ p ∈ X) : shadow Q R r = A := by
  rw [← (h.principal r).eq, ← ha.eq]
  ext p
  rw [mem_cover, mem_cover]
  refine and_congr_right fun _ ↦ forall_congr' fun q ↦ forall_congr' fun hq ↦
    forall_congr' fun _ ↦ ?_
  rw [over_shadow h hq, hv _ hq, hx _ hq]

/-- The upward closure of any family of pieces. -/
def possible (P : ForcingPoset V) (K : ZFSet.{u}) :=
  ZFSet.sep (fun p ↦ ∃ q ∈ K, P.Le q p) P.P

/-- Membership is witnessed by a member of the family. -/
theorem mem_possible : p ∈ possible P K ↔ ∃ q ∈ K, P.Le q p :=
  ZFSet.mem_sep.trans (and_iff_right_of_imp fun ⟨_, _, hl⟩ ↦ hl.mem_right)

/-- The upward closure is internal. -/
theorem possible_mem (P : ForcingPoset V) (hk : K ∈ V) : possible P K ∈ V :=
  sep_mem_of_definable (by zfdef [definable_le P]) P.P_mem

/-- Weakening is allowed. -/
theorem possible_up (hl : P.Le p q) (hp : p ∈ possible P K) : q ∈ possible P K := by
  obtain ⟨_, hx, hv⟩ := mem_possible.mp hp
  exact mem_possible.mpr ⟨_, hx, hv.trans hl⟩

end TopologyByExample.Forcing.CaptureThreads
