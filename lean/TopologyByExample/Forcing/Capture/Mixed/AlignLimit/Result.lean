/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.AlignLimit.Choices
public import TopologyByExample.Forcing.Capture.Mixed.Flow.Fusion

/-!
# The fused condition aligns the two traces

Every choice forces the pending condition and its image. The
successor choices consequently give simultaneous witnesses to
density in both models. A reduction argument transports these
witnesses back to the endpoint.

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
  {A B C D E F H I K L N S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration CapturePairing CaptureAlignment CaptureFlow

variable {Λ : Layout M} {κ : ZFSet.{u}}

variable {s₀ : Setup Λ X}

namespace Site

variable (s : Site s₀)

/-- The fusion output for the given root. -/
abbrev Fused := Fusion s.ambient s.U s.old s.choices s.moves

/-- At every choice, the pending condition and its image are both forced. -/
theorem both {n : ℕ} (h : s.Fused a b d S) (hp : At S n x p)
    (hr : s.ambient.Le r d) (hrp : s.ambient.Le r p) :
    s.ambient.Le r x ∧ s.ambient.Le r (apply s.g x) := by
  have hx := (h.valid hp).1
  have hz := s.included hx
  have hs (n' : ℕ) (_ : n ≤ n') (y) (_ : y ∈ s.U) (z) (_ : z ∈ s.U)
      (he : s.moves n' y z) (hy : s.ambient.Le y x) := he.1.trans hy
  refine ⟨h.force hp hz hr hrp (R := fun z ↦ s.ambient.Le z x) (.refl hz) hs ?_,
    h.force hp (s.image hx).1 hr hrp (R := fun z ↦ s.ambient.Le z x) (.refl hz) hs ?_⟩
  · exact fun _ _ _ _ hl _ hq ↦ shadow_mono _ hl (mem_piece.mp hq).2.1
  intro k _ z hz' hl q hq
  rw [← (s.image hx).2]
  exact shadow_mono _ (s.map_le hz' hx hl) (mem_piece.mp hq).2.2

/-- Along the fused choices simultaneous witnesses are predense below
the resulting condition in the endpoint order. -/
theorem meets (h : s.Fused a b d S) (hv : (Λ.order s.hg).Le v d) :
    MeetsPair (Λ.order s.hg) s.T s.g v := by
  intro D hD hs hd
  obtain ⟨n, he⟩ := (s.duties _).mpr ⟨_, hD, hs, hd, rfl⟩
  obtain ⟨w, -, hw, hwv⟩ := s.system_cut.below h.below.mem_left
    ⟨_, hv.mem_left, hv, .refl hv.mem_left⟩
  obtain ⟨y, p, hp, r, hr, hrw, hrp⟩ := h.meets hw (n + 1)
  obtain ⟨x, -, u, -, -, e, hh, hle⟩ := h.move hp
  rw [he] at hh
  obtain ⟨heD, hek⟩ := ZFSet.mem_inter.mp hh
  obtain ⟨hry, hrh⟩ := s.both h hp (hrw.trans hw) hrp
  obtain ⟨z, hz, hzr, hzv⟩ := hwv r hr hrw
  have hyk := (ZFSet.mem_inter.mp (h.valid hp).1).2
  have him := (s₀.current s.hg s.endpoint).le hyk hek (s.system_cut.mono hle)
  exact ⟨_, heD, hek, _, hz, hzv, hzr.trans (s.system_cut.mono (hry.trans hle)),
    hzr.trans ((s.system_cut.mono hrh).trans him)⟩

/-- Fusing the choice events extends the aligned master from the first cut. -/
theorem extend : Align (s.far 0) (Λ.order s.hg) s.T s.g := by
  intro x hx hk p hp hs
  have hu : x ∈ s.U := ZFSet.mem_inter.mpr ⟨hx, hk⟩
  have ha := s₀.old s.hg s.endpoint (s.common 0) (s.below 0)
  have H₀ := s₀.current s.hg s.endpoint
  obtain ⟨b, hb, hbp⟩ := CaptureAlignment.extend ha ha H₀ (.refl _) (s.far_cut 0)
    (CaptureAlignment.self _ _ _) hp hk hs
  rw [s.choices_eq _ hu] at hb
  obtain ⟨Q, D, hi, ht⟩ := s.scheme
  obtain ⟨d, S, h⟩ := ht.fuse hi hu hb
  have hdx := (s.both h h.root (.refl h.below.mem_left) h.below).1
  exact ⟨_, of_dense (Λ.live s.hg).normal H₀ (s.system_cut.sub h.below.mem_left)
    (fun _ hv ↦ s.meets h hv), (s.system_cut.mono h.below).trans ((s.far_cut 0).mono hbp),
    s.system_cut.mono hdx⟩

end Site

end TopologyByExample.Forcing.CaptureAlignLimit
