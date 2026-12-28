/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Ordinary
public import TopologyByExample.Forcing.Capture.Frame.Base.Profiles

/-!
# Positive samples from countable covers

In a positive pattern, select the first listed profile shared by a
positive set of letters. This choice is measurable by the uniform
positivity test. A single profile contributes at most one answer at
each parameter and coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture.Trace

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S B X D d e : ZFSet.{u}} {b : ℕ → ℕ}
variable {P : (ZFSet.{u} → Prop) → Prop} {Γ : ZFSet.{u} → ZFSet.{u} → Prop}
  {v : ZFSet.{u} → Prop} {E H K : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- A countable cover of a positive test by tests has a positive piece. -/
def CountableCover (S B D : ZFSet.{u}) (P : (ZFSet.{u} → Prop) → Prop) : Prop :=
  ∀ R, Unary S B R → P R → ∀ T, Binary S B T →
    (∀ l ∈ D, R l → ∃ i ∈ ZFSet.omega, T i l) →
      ∃ i ∈ ZFSet.omega, P (fun l ↦ R l ∧ T i l)

/-- A positive piece of a pattern cut out by a listed test. -/
def positivePiece (P : (ZFSet.{u} → Prop) → Prop)
    (H K : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (z q i : ZFSet.{u}) : Prop :=
  P (fun l ↦ H z q l ∧ K z i l)

/-- The first positive piece of the cover. -/
def samplePiece (P : (ZFSet.{u} → Prop) → Prop)
    (H K : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (z q l : ZFSet.{u}) : Prop :=
  H z q l ∧ ∃ i ∈ ZFSet.omega, first (positivePiece P H K) z q i ∧ K z i l

/-- Membership in the selected piece is measurable. -/
theorem samplePiece_test (h : Algebra S B) (hω : ZFSet.omega ∈ B) (hP : Positive S B P D)
    (hH : Ternary S B H) (hK : Ternary S B K) : Ternary S B (samplePiece P H K) := by
  let R a l := H (unpack a).1 (unpack (unpack a).2).1 l ∧
    K (unpack a).1 (unpack (unpack a).2).2 l
  have hr : Binary S B R := by unfold R; trace_def h [hH, hK]
  have ht : Ternary S B (positivePiece P H K) := by
    have hu : Ternary S B fun z q i ↦ P (R (ZFSet.pair z (ZFSet.pair q i))) := by
      trace_def h [hP.test hr]
    exact Read.of_iff h.toDomain hu fun _ _ ↦ by simp only [R, unpack_pair, positivePiece]
  unfold samplePiece
  trace_def h [hH, hK, first_test h ht]

/-- A positive pattern has a positive selected piece whenever the tests cover it. -/
theorem CountableCover.samplePiece_positive (hc : CountableCover S B D P)
    (h : Domain S) (hP : Positive S B P D) (hH : Ternary S B H) (hK : Ternary S B K)
    {z q : ZFSet.{u}} (hz : z ∈ S) (hq : q ∈ ZFSet.omega) (hp : P (H z q))
    (hcov : ∀ l ∈ D, H z q l → ∃ i ∈ ZFSet.omega, K z i l) :
    P (samplePiece P H K z q) := by
  have hr : Unary S B (H z q) := hH.app (.const hz) (.const (h.nat hq)) (.var 0)
  have ht : Binary S B (K z) := hK.app (.const hz) (.var 0) (.var 1)
  have hi : inhabited (positivePiece P H K z q) := hc _ hr hp _ ht hcov
  obtain ⟨i, hi, hf⟩ := exists_first hi
  exact hP.mono hf.1 fun _ _ he ↦ ⟨he.1, _, hi, hf, he.2⟩

/-- A fixed sample captures at most one value of the sparse matrix at each input. -/
theorem profile_few (h : Domain S) (hd : Matrix S B b d D) (hE : Listing S B E)
    {z q u j : ZFSet.{u}} (hz : z ∈ S) (hu : u ∈ (unpack z).2) (hj : j ∈ ZFSet.omega) :
    (outputs d (samplePiece P H (recorded S d E)) z q u j D).encard ≤ 1 := by
  refine Set.encard_le_one_iff.mpr ?_
  rintro x y ⟨hx, l, hl, ⟨_, i, hi, hi', a, ha, h₁, hf⟩, hx'⟩
    ⟨hy, k, hk, ⟨_, r, hr, hr', c, hc, h₂, hg⟩, hy'⟩
  obtain rfl := first_unique hi hr hi' hr'
  have hs := (h.projections hz).2
  obtain rfl := (hE.unique _ hs _ hi).unique ⟨ha, h₁⟩ ⟨hc, h₂⟩
  exact hd.unique u (h.trans hs hu) l hl j hj x hx y hy hx'
    ((hf u hu j hj y hy).mpr ((hg u hu j hj y hy).mp hy'))

/-- Select positive samples with a common profile in the sparse part of the matrix. -/
theorem Sparse.samples (hd : Sparse S D d) (M : Set ZFSet.{u}) [TransitiveModel M]
    (F : Frame V S X B) (hV : Stored V S B) (hP : Positive S B P D)
    (hc : CountableCover S B D P) (he : Matrix S B b e D) (hd' : Matrix S B b d D)
    (hsub : ∀ u ∈ S, ∀ l ∈ D, ∀ j ∈ ZFSet.omega, ∀ x ∈ ZFSet.omega,
      entry d u l j x → entry e u l j x)
    (hΓ : Scheme S B P Γ) (hv : Unary S B v) (hr : Refines S Γ (fun z l ↦ row e z l ↔ v z) D) :
    ∃ G, Samples M S B P Γ d v G D := by
  obtain ⟨E, hE, hall⟩ := hd.listing F hV hd'
  have h := F.alg.toDomain
  have hH := pattern_test F he.test hΓ.test hv
  have hK := recorded_test F hd'.test hE
  refine ⟨_, samplePiece_test F.alg F.naturals hP hH hK, ?_, ?_, ?_⟩
  · rintro z _ q hq l hl ⟨⟨ht, hs, h₁, h₂⟩, _⟩
    exact ⟨ht, hs, h₁, fun u hu j hj x hx h' ↦ h₂ u hu j hj x hx
      (hsub u (hs.2 hu) l hl _ (isOrdinal_omega.isTransitive _ hq hj) x hx h')⟩
  · intro t s ht hs R hh
    obtain ⟨q, hq⟩ := hh.exists
    have hz := h.pair (ht.mem h) (hs.mem h)
    refine hP.mono (hc.samplePiece_positive h hP hH hK hz (zfNat_mem_omega q) ?_ ?_) hq
    · have hp := initial_positive h hP he hΓ hr ht hs (zfNat_mem_omega q)
      refine hP.mono hp fun _ _ h' ↦ ?_
      rw [pattern, unpack_pair]
      exact ⟨ht, hs, h'⟩
    · exact fun l hl h' ↦ hall _ hz h'.2.1 l hl
  · intro r hr z hz
    exact Filter.Eventually.of_forall fun n _ _ _ _ hu ↦
      (profile_few h hd' hE hz hu (zfNat_mem_omega n)).trans (by exact_mod_cast hr.one n)

end TopologyByExample.Forcing.Capture.Trace
