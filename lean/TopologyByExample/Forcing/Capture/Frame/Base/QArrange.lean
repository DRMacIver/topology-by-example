/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.QColour
public import TopologyByExample.Forcing.Capture.Frame.Base.QDraw

/-!
# Arranging homogeneous samples

The extra test asks for agreement of each letter with all the requests,
and for agreement between the letters on all columns before their common
level. For each fixed finite prescription and cutoff we can meet both
requirements by starting with a sufficiently large norm.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel


open Trace CreatureQSet CreatureQSet.Params PartitionForcing
open Filter (atTop)

namespace Coding

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {S X B Y a δ z q i j l d e O : ZFSet.{u}} {D : Params M}
  {R T U : ZFSet.{u} → Prop}

variable {w H p α ξ : ZFSet.{u}}
variable {b : ℕ → ℕ} {s t u₀ E : ZFSet.{u}}
  {Γ : ZFSet.{u} → ZFSet.{u} → Prop} {v : ZFSet.{u} → Prop}

/-- The specification for the extra test. -/
def Arranged (S : ZFSet.{u}) (Γ : ZFSet.{u} → ZFSet.{u} → Prop) (E : ZFSet.{u})
    (v : ZFSet.{u} → Prop) (H : ZFSet.{u}) : Prop :=
  ∀ z ∈ S, ∀ n j : ℕ, ∀ O, O ⊆ ZFSet.omega → O ∈ S →
    (row H z (ZFSet.pair (zfNat n) (ZFSet.pair (zfNat j) O)) ↔
      (∀ d ∈ nums O, pattern S Γ E v z (zfNat n) (letter j d)) ∧
        ∀ u ∈ (unpack z).2, Stable E u j (nums O))

/-- The specification can be imposed measurably on the candidate pieces. -/
theorem arrange (F : Frame V S X B) (hs : Stored V S B) (hm : Matrix S B b E)
    (hΓ : Binary S B Γ) (hv : Unary S B v) : ∃ H ∈ B, Arranged S Γ E v H := by
  let P (z q w : ZFSet.{u}) :=
    (∀ d ∈ (unpack w).2, ∃ l ∈ ZFSet.omega,
      Paired (unpack w).1 d l ∧ pattern S Γ E v z q l) ∧
        Agree E (unpack z).2 (unpack w).1 (unpack w).2
  have h := F.alg
  have hω := F.naturals
  have ht : Ternary S B P := by
    unfold P Agree entry
    trace_def h [paired_test h hs, pattern_test F hm.test hΓ hv, binary_row h hm.test]
  obtain ⟨H, hH, hh⟩ := store_test h.toDomain ht
  refine ⟨H, hH, fun z hz n j O ho hs ↦ ?_⟩
  rw [hh z hz _ (h.nat (zfNat_mem_omega _)) _ (h.pair (h.nat (zfNat_mem_omega _)) hs)]
  unfold P
  simp only [unpack_pair, agree_iff ho]
  refine and_congr_left fun _ ↦ ?_
  constructor
  · intro h d hd
    obtain ⟨l, -, ⟨-, -, -, rfl⟩, hh⟩ := h _ hd
    exact hh
  · intro h d hd
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp (ho hd)
    exact ⟨_, letter_mem j d, ⟨zfNat_mem_omega _, zfNat_mem_omega _, letter_mem _ _, rfl⟩,
      h d hd⟩

/-- The specification holds on every chosen piece. -/
theorem Chosen.realizes {n j : ℕ} (hw : Chosen V D Y e H a z (zfNat n)
    (ZFSet.pair (zfNat j) O)) (h : Domain S) (ha : Arranged S Γ E v H) (hz : z ∈ S) :
    (∀ d ∈ nums O, pattern S Γ E v z (zfNat n) (letter j d)) ∧
      ∀ u ∈ (unpack z).2, Stable E u j (nums O) :=
  (ha z hz n j O ((fin_iff omega_mem).mp hw.piece.2.1).2 (fin_sub V h hw.piece.2.1)).mp hw.2.1

/-- A chosen piece for each finite prescription, pattern and cutoff. -/
theorem arranged_choice (h : Domain S) (hp : Positive S B (Large D Y))
    (hb : Bound M b) (hm : Matrix S B b E) (hΓ : Scheme S B (Large D Y) Γ)
    (hd : Refines S Γ (fun z l ↦ row E z l ↔ v z)) (hi : IsInjection (pool V) ZFSet.omega e)
    (ha : Arranged S Γ E v H) (ht : Small S t) (hs : Small S s)
    (hf : Small (aleph1In M) a) (n : ℕ) :
    ∃ j O, Chosen V D Y e H a (ZFSet.pair t s) (zfNat n) (ZFSet.pair (zfNat j) O) := by
  have hm' := initial_positive h hp hm hΓ hd ht hs (zfNat_mem_omega n)
  obtain ⟨k, hk⟩ := stabilize (D := D) hm hs
  obtain ⟨c, hc⟩ := Filter.eventually_atTop.mp hb.pow.prod_le
  obtain ⟨j, hj, A, hg, hr⟩ := hm' a hf (n + k) (max n c)
  obtain ⟨A', hs', hg', hh⟩ := hk j n A (hc _ (by omega)) hg
  refine exists_choice hi (by omega : n ≤ j) hg' (fun d hd ↦ (hr d (hs' hd)).2) ?_
  rintro O ho rfl
  refine (ha _ (h.pair (ht.mem h) (hs.mem h)) n j O ((fin_iff omega_mem).mp ho).2
    (fin_sub V h ho)).mpr ?_
  simp only [pattern, unpack_pair]
  exact ⟨fun d hd ↦ ⟨ht, hs, (hr d (hs' hd)).1⟩, hh⟩

/-- The sampled letters satisfy the finite pattern. -/
theorem sample_meets {r : ZFSet.{u}} (h : Domain S) (ha : Arranged S Γ E v H)
    (hz : z ∈ S) (hq : q ∈ ZFSet.omega) (hh : sample V D Y e H δ r z q l) :
    pattern S Γ E v z q l := by
  obtain ⟨j, hj, O, -, ⟨a, -, -, hw⟩, d, hd, -, hd', -, rfl⟩ := hh
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hq
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd'
  exact (hw.realizes h ha hz).1 d hd

end Coding

end TopologyByExample.Forcing.Capture
