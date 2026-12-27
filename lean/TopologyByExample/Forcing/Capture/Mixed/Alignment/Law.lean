/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Alignment.Interval
public import TopologyByExample.Forcing.Capture.Mixed.TraceStep.Earlier
public import TopologyByExample.Forcing.Capture.Mixed.Transfer.Hits

/-!
# Alignment along the mixed iteration

The prefix and terminal orders of an earlier interval do not change
in a later horizontal universe. Masterhood at the end of this interval
transfers to the larger lifted model and the two lifted maps agree on
the old points. This suffices to transfer the extension assertion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureAlignment

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration CapturePairing

variable {Λ : Layout M} {κ : ZFSet.{u}}

variable {K' h' : ZFSet.{u}}

/-- An aligned master remains aligned when the model grows without
acquiring conditions, provided masterhood persists. -/
theorem up (he : ∀ x ∈ K, apply h x = apply h' x)
    (hb : ∀ p ∈ P.P, p ∈ K' → p ∈ K)
    (hm : ∀ p, IsNGenericIn V P K p → IsNGenericIn V P K' p) :
    aligned P K h ⊆ aligned P K' h' := by
  intro p hp
  obtain ⟨hv, hx⟩ := mem_aligned.mp hp
  refine mem_aligned.mpr ⟨hm _ hv, fun a ha ha' q hq hqa ↦ ?_⟩
  rw [← he _ (hb _ ha' ha)]
  exact hx _ (hb _ ha' ha) ha' _ hq hqa

/-- Alignment descends to a smaller model with the same conditions. -/
theorem lower (hs : K ⊆ K') (he : ∀ x ∈ K, apply h x = apply h' x)
    (hb : ∀ p ∈ P.P, p ∈ K' → p ∈ K) :
    aligned P K' h' ⊆ aligned P K h := by
  intro p hp
  obtain ⟨hv, hx⟩ := mem_aligned.mp hp
  refine mem_aligned.mpr ⟨master_down hs hb hv, fun a ha ha' q hq hqa ↦ ?_⟩
  rw [he _ ha]
  exact hx _ (hs ha) ha' _ hq hqa

/-- Transfer of an old interval assertion. -/
theorem Align.transfer (hI : Align P Q K h) (c : Cut P Q) (hw : V ⊆ W)
    (hs : K ⊆ K') (he : ∀ x ∈ K, apply h x = apply h' x)
    (hb : ∀ p ∈ Q.P, p ∈ K' → p ∈ K)
    (hm : ∀ p, IsNGenericIn W (later Q hw) K p → IsNGenericIn W (later Q hw) K' p) :
    Align (later P hw) (later Q hw) K' h' := by
  intro x hx hk p hp hr
  have hp' := lower hs he (P := later P hw) (fun _ hy ↦ hb _ (c.sub hy)) hp
  obtain ⟨q, hq, hqp, hqx⟩ := hI _ hx (hb _ hx hk) _ hp' hr
  exact ⟨_, up he hb hm hq, hqp, hqx⟩

/-- The alignment assertion for all intervals ending at a common cut. -/
def Law (s₀ : Setup Λ X) {i : ZFSet.{u}} (hi : i ∈ Λ.δ) :=
  ∀ G, ∀ hg : IsGeneric (Λ.hor hi) G, ∀ a, ∀ ha : s₀.Common a, ∀ hs : a ⊆ i,
    Align (Λ.old hg ha.mem hs) (Λ.order hg) (Λ.view hg s₀.K) (s₀.image hg)

variable {s₀ : Setup Λ X} {hi : i ∈ Λ.δ}

/-- In the induction we may restrict to nontrivial intervals. -/
theorem law_of_lt
    (hh : ∀ G, ∀ hg : IsGeneric (Λ.hor hi) G, ∀ a, ∀ ha : s₀.Common a, ∀ hu : a ∈ i,
      Align (Λ.old hg ha.mem ((Λ.ord.mem hi).subset_of_mem hu))
        (Λ.order hg) (Λ.view hg s₀.K) (s₀.image hg)) :
    Law s₀ hi := by
  intro G hg a ha hs
  rcases ((Λ.ord.mem ha.mem).subset_iff_eq_or_mem (Λ.ord.mem hi)).mp hs with rfl | hu
  · rw [CaptureNoNew.old_here]
    exact self _ _ _
  exact hh G hg a ha hu

/-- At the initial cut there is no proper earlier interval. -/
theorem law_zero (s₀ : Setup Λ X) (h₀ : ∅ ∈ Λ.δ) : Law s₀ h₀ :=
  law_of_lt fun _ _ _ _ hu ↦ (ZFSet.notMem_empty _ hu).elim

/-- An earlier interval in the current universe. -/
theorem Law.before (hu : s₀.Common i) (ht : Λ.Transfer X hi)
    (hg : IsGeneric (Λ.hor hi) G) (hb : s₀.Common b) (hbi : b ⊆ i)
    (hI : Law s₀ hb.mem) (ha : s₀.Common a) (hab : a ⊆ b) (hai : a ⊆ i) :
    Align (Λ.old hg ha.mem hai) (Λ.old hg hb.mem hbi) (Λ.view hg s₀.K) (s₀.image hg) := by
  have c := Λ.cut hb.mem hi hbi
  have hj := c.generic hg
  obtain ⟨hs, hb', hm⟩ := ht G hg b hb.mem hbi _ _ s₀.pair.iso.model₁ s₀.sub hu.left hb.left
  have h := CaptureNoNew.between (Λ.old_live hj ha.mem hab) (Λ.live hj) ha.mem hb.mem hab
  rw [Λ.old_eq hg hb.mem hbi] at hb' hm ⊢
  rw [CaptureNoNew.old_before hg _ hb.mem hab hbi]
  exact (hI _ hj _ ha hab).transfer (W := (Λ.world hg).carrier) h (c.extension G) hs
    (fun _ hx ↦ s₀.earlier hg hu hb hbi hx) hb' fun _ ↦ (hm _).mp

/-- The initial condition is aligned when fixed by the isomorphism. -/
theorem empty_aligned (H₀ : Action (start V) θ K N h) : ∅ ∈ aligned (start V) K h := by
  have hp : ∅ ∈ (start V).P := (start V).one_mem_P
  refine mem_aligned.mpr ⟨⟨hp, fun D _ hs hd r hr ↦ ?_⟩, fun a _ ha r _ hr ↦ ?_⟩
  · obtain ⟨d, hh, -⟩ := hd _ hp
    rw [ZFSet.mem_singleton.mp (hs hh)] at hh
    exact ⟨_, ZFSet.mem_inter.mpr ⟨hh, H₀.top⟩, _, hr.mem_left, .refl hr.mem_left, hr⟩
  have he : a = (start V).one := ZFSet.mem_singleton.mp ha
  rw [he, H₀.first]
  rwa [he] at hr

/-- Starting alignment at zero gives compatibility at every common cut. -/
theorem compatible (hl : ∀ s₀ : Setup Λ X, ∀ i, ∀ hi : i ∈ Λ.δ, s₀.Common i → Law s₀ hi) :
    Compatible Λ X := by
  intro s₀ i hi hu G hg p hp hk
  have hs : ∅ ⊆ i := fun _ h ↦ (ZFSet.notMem_empty _ h).elim
  have he : Λ.old hg s₀.zero.mem hs = start (Λ.world hg).carrier :=
    record_inj ((Λ.old_live hg _ _).code.symm.trans (Λ.at_zero (Λ.empty hg)).code)
  have h := hl s₀ i hi hu G hg _ s₀.zero hs
  have H₀ := s₀.old hg hu s₀.zero hs
  have c := CaptureNoNew.between (Λ.old_live hg s₀.zero.mem hs) (Λ.live hg)
    s₀.zero.mem hi hs
  rw [he] at h H₀ c
  obtain ⟨a, ha, hr⟩ := c.reduce _ hp
  have hv := ZFSet.mem_singleton.mp ha
  subst a
  obtain ⟨q, hq, -, hqp⟩ := h p hp hk _ (empty_aligned H₀) (mem_shadow.mpr ⟨ha, hr⟩)
  exact ⟨_, hqp.mem_left, hqp, (mem_aligned.mp hq).2 _ hk hp _ (.refl hqp.mem_left) hqp⟩

end TopologyByExample.Forcing.CaptureAlignment
