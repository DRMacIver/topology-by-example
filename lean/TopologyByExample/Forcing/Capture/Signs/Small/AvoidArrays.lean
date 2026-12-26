/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.GridChoice
public import TopologyByExample.Forcing.Capture.Signs.Small.Localize

/-!
# One bound on the exceptional columns of all selected arrays

Encode the row number along with the configuration. The localization
property then gives a single bound above which every column eventually
avoids each list in every row of every valid array.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Language Filter CreatureQSet

variable {M : Set ZFSet.{u}} [TransitiveModel M] {L x Y : ZFSet.{u}}
  {E : ZFSet.{u} → ℕ × ℕ → Finset ℕ}

theorem Language.visible_zero (m : Language.{u}) : m.Visible fun _ _ ↦ ∅ := by
  have h := m.alg
  have hh := m.known
  exact ⟨fun _ _ ↦ m.zero, by trace_def h⟩

theorem exception_test (F : Frame V S X B) (hs : Stored V S B)
    (he : (language F).Fn (fun t _ ↦ E t)) :
    ∃ R, Binary S B R ∧ ∀ t ∈ S, ∀ n j p,
      R t (ZFSet.pair (zfNat n) (ZFSet.pair (zfNat j) (zfNat p))) ↔
        Language.Thin (E t) ∧ p ∈ E t (n, j) := by
  let := numerical F hs
  have ht : (language F).Arith fun t _ (a : ℕ × ℕ × ℕ) ↦
      Language.Thin (E t) ∧ a.2.2 ∈ E t (a.1, a.2.1) :=
    he.thin.and (Arith.mem Simple.id.snd.snd.fn
      (he.pull (Simple.id.fst.pair Simple.id.snd.fst)))
  obtain ⟨R, hr, he⟩ := ht.eval (language F).visible_zero
  exact ⟨_, hr, fun t ht n j p ↦ he t ht (n, j, p)⟩

theorem array_relation (F : Frame V S X B) (hs : Stored V S B)
    (he : (language F).Fn (fun t _ ↦ E t)) :
    ∃ G, Ternary S B G ∧
      (∀ z ∈ S, ∀ j : ℕ, ∀ p, G z (zfNat j) p ↔ ∃ n i, (unpack z).2 = zfNat n ∧
        p = zfNat i ∧ Language.Thin (E (unpack z).1) ∧ i ∈ E (unpack z).1 (n, j)) := by
  obtain ⟨R, hr, hh⟩ := exception_test F hs he
  have h := F.alg
  have hw := F.naturals
  refine ⟨fun z j p ↦ (unpack z).2 ∈ ZFSet.omega ∧ p ∈ ZFSet.omega ∧
    R (unpack z).1 (ZFSet.pair (unpack z).2 (ZFSet.pair j p)), by trace_def h [hr],
    fun z hz j p ↦ ?_⟩
  constructor
  · rintro ⟨hn, hp, hr⟩
    obtain ⟨n, hn⟩ := mem_omega_iff.mp hn
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hp
    rw [hn] at hr
    exact ⟨_, i, hn, rfl, (hh _ (h.projections hz).1 _ _ _).mp hr⟩
  rintro ⟨n, i, hn, rfl, he⟩
  rw [hn]
  exact ⟨zfNat_mem_omega _, zfNat_mem_omega _, (hh _ (h.projections hz).1 _ _ _).mpr he⟩

theorem Data.avoid_arrays (h : Data V L x Y) (hmv : M ⊆ V)
    (F : Frame V S X B) (hs : Stored V S B) (hl : Localizes M V S B)
    (he : (language F).Fn (fun t _ ↦ E t)) :
    ∃ ξ ∈ aleph1In V, ∀ b, Small (aleph1In V) b → (∀ α ∈ b, ξ ⊆ α) →
      ∀ t ∈ S, Language.Thin (E t) → ∀ n, ∀ᶠ j in atTop, ∀ α ∈ b,
        (column x α j).val ∉ E t (n, j) := by
  obtain ⟨G, hg, hh⟩ := array_relation F hs he
  have hb : ∀ z ∈ S, ∀ j : ℕ, ∀ p ∈ S, G z (zfNat j) p → p ∈ zfNat (Num.P j) := by
    intro z hz j p _ hp
    obtain ⟨n, i, -, rfl, ht, hi⟩ := (hh z hz j p).mp hp
    exact zfNat_mem_iff.mpr ((ht n j).2 i hi)
  have hf : ∀ z ∈ S, ∀ᶠ j in atTop, (entries S G z j).encard ≤ w 3 j := by
    intro z hz
    apply Eventually.of_forall
    intro j
    by_cases h : (entries S G z j).Nonempty
    · obtain ⟨p, _, hp⟩ := h
      obtain ⟨n, _, hn, _, ht, _⟩ := (hh z hz j p).mp hp
      let A := E (unpack z).1 (n, j)
      have he : entries S G z j ⊆ zfNat '' (A : Set ℕ) := by
        rintro y ⟨_, hy⟩
        obtain ⟨m, i, hm, rfl, _, hi⟩ := (hh z hz j y).mp hy
        obtain rfl := PartitionForcing.zfNat_injective (hm.symm.trans hn)
        exact ⟨_, hi, rfl⟩
      refine (Set.encard_le_encard he).trans ?_
      rw [PartitionForcing.zfNat_injective.encard_image, Set.encard_coe_eq_coe_finsetCard]
      exact Nat.cast_le.mpr (ht n j).1
    rw [Set.not_nonempty_iff_eq_empty.mp h]
    simp
  obtain ⟨ξ, hξ, ha⟩ := h.avoid hmv F.alg hl hg hb hf
  refine ⟨_, hξ, fun b hb ht t hT he n ↦ hb.1.eventually_all.mpr fun α hα ↦ ?_⟩
  have hz := F.alg.pair hT (F.alg.nat (zfNat_mem_omega n))
  filter_upwards [ha _ (hb.2 hα) (ht _ hα) _ hz] with j hj hi
  exact hj _ (F.alg.nat (pos_omega _)) ((h.value (hb.2 hα) j _).mpr rfl)
    ((hh _ hz j _).mpr ⟨n, _, by simp, rfl, by simpa using he, by simpa using hi⟩)

end TopologyByExample.Forcing.CaptureSmall
