/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.OneStepSlalom
public import TopologyByExample.Forcing.PartitionTight.Choose
public import TopologyByExample.Forcing.TestSystems.Protect
import TopologyByExample.Forcing.MeasuredTrees.SectionTest

/-!
# Reading rows with few options

Below a condition of a finitely decisive forcing, at place m of a
sequence one can arrange that there are at most m + 1 possible values.
For natural-number codes, the requirement belongs to the submodel,
and the lists of options are arithmetic along any chosen sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionTight PartitionForcing Encodable

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {N θ X A R p q : ZFSet.{u}}

/-- The numbers which some extension can decide at position m. -/
def options (Q : ForcingPoset V) (X p : ZFSet.{u}) (m : ℕ) :=
  {a : ℕ | ∃ v ∈ Q.P, Q.Le v p ∧ ZFSet.pair v (ZFSet.pair (zfNat m) (zfNat a)) ∈ X}

/-- A bound on the number of options, independent of the submodel. -/
def FewOptions (Q : ForcingPoset V) (X p : ZFSet.{u}) :=
  ∀ m, (options Q X p m).encard ≤ (↑(m+1) : ℕ∞)

theorem FewOptions.mono (h : FewOptions Q X p) (hq : Q.Le q p) : FewOptions Q X q := by
  intro m
  refine (Set.encard_le_encard ?_).trans (h m)
  rintro _ ⟨v, hv, h, h'⟩
  exact ⟨v, hv, h.trans hq, h'⟩

theorem dense_fewOptions (hQ : FinitelyDecisive V Q) (hA : A ∈ V)
    (hx : X ∈ V) (hX : RatedRow Q A R X) : Q.IsDense (ZFSet.sep (FewOptions Q X) Q.P) := by
  intro p hp
  obtain ⟨ρ, -, ht⟩ := hX
  obtain ⟨γ, hγ⟩ : ∃ γ, Width V (fun n ↦ n + 1) γ :=
    exists_width (R := fun x y ↦ y = insert x x) (by zfdef) fun n m ↦
      ⟨fun h ↦ zfNat_injective (a₁ := m) (a₂ := n + 1) h, fun h ↦ h ▸ rfl⟩
  obtain ⟨q, hq, S, hs, hh⟩ := hQ.exists_hit (X := A) (D := X) (p := p) hγ
    (fun k ↦ ⟨k, fun n hn ↦ by omega⟩) (fun n ↦ by omega)
    ⟨hx, hA, fun _ _ _ h ↦ ht.mem h, fun _ _ _ _ h h' ↦ ht.down h' h, fun _ _ _ _ ↦ ht.unique,
      fun n hn v hv ↦ by
        obtain ⟨t, a, h1, h2⟩ := ht.dense v hv.mem_left n hn
        exact ⟨t, h1, a, h2⟩⟩ hp
  refine ⟨q, ZFSet.mem_sep.mpr ⟨hq.mem_left, fun m ↦ ?_⟩, hq⟩
  refine (Set.encard_le_encard_of_injOn (f := zfNat) ?_ zfNat_injective.injOn).trans (hs.bound m)
  rintro a ⟨v, -, hv, ha⟩
  obtain ⟨t, ht', b, hb, h⟩ := hh _ (zfNat_mem_omega m) v hv
  exact ht.unique hb (ht.down ht' ha) ▸ h

private theorem encard_iff_list (B : Set ℕ) (m : ℕ) :
    B.encard ≤ (↑(m+1) : ℕ∞) ↔ ∃ l : List ℕ, l.length ≤ m+1 ∧ ∀ a ∈ B, a ∈ l := by
  constructor
  · intro hb
    have hf := Set.finite_of_encard_le_coe hb
    rw [hf.encard_eq_coe_toFinset_card, Nat.cast_le] at hb
    exact ⟨_, (Finset.length_toList _).trans_le hb, fun _ h ↦
      Finset.mem_toList.mpr (hf.mem_toFinset.mpr h)⟩
  rintro ⟨l, hl, h⟩
  refine (Set.encard_le_encard (t := (↑l.toFinset : Set ℕ)) fun a ha ↦
    List.mem_toFinset.mpr (h a ha)).trans ?_
  rw [Set.encard_coe_eq_coe_finsetCard, Nat.cast_le]
  exact l.toFinset_card_le.trans hl

theorem fewOptions_mem (h : ArithModel V θ N) (hn : Has N Q) (hx : X ∈ N) :
    ZFSet.sep (FewOptions Q X) Q.P ∈ N := by
  obtain ⟨hp, hl⟩ := hn
  have hne := h.nonempty
  have ho := h.omega
  have ha := h.arithClosed
  obtain ⟨Len, hL, eL⟩ := MeasuredTrees.bounded_two h
    (R := fun m t ↦ ∃ l : List ℕ, encode l = t ∧ l.length ≤ m+1) (by arith ha)
  obtain ⟨Mem, hM, eM⟩ := MeasuredTrees.bounded_two h
    (R := fun t a ↦ ∃ l : List ℕ, encode l = t ∧ a ∈ l) (by arith ha)
  let E := ZFSet.sep (fun p ↦ ∀ m ∈ ZFSet.omega, ∃ t ∈ ZFSet.omega, Len m t ∧
    ∀ a ∈ ZFSet.omega, (∃ v ∈ Q.P, ZFSet.pair v p ∈ Q.le ∧
      ZFSet.pair v (ZFSet.pair m a) ∈ X) → Mem t a) Q.P
  have he : E ∈ N := sep_mem_model h.model hp (by bdef hne [hL _ _, hM _ _])
  suffices E = ZFSet.sep (FewOptions Q X) Q.P by rwa [← this]
  ext p
  simp only [E, ZFSet.mem_sep, FewOptions, forall_mem_omega, exists_mem_omega, eL, eM,
    encard_iff_list, options, Set.mem_ofPred_eq, ForcingPoset.Le]
  refine and_congr_right fun _ ↦ forall_congr' fun m ↦ ?_
  constructor
  · rintro ⟨_, ⟨l, rfl, hl⟩, h⟩
    exact ⟨l, hl, fun a ha ↦ by obtain ⟨u, hu, ha⟩ := h a ha; exact encode_injective hu ▸ ha⟩
  rintro ⟨l, hl, h⟩
  exact ⟨_, ⟨l, rfl, hl⟩, fun a ha ↦ ⟨l, rfl, h a ha⟩⟩

theorem ar_options (h : ArithModel V θ N) (hn : Has N Q) (hx : X ∈ N)
    {f : ℕ → ZFSet.{u}} (hf : Chosen N Q.P f) :
    Ar (reals N) fun p : ℕ × ℕ × ℕ ↦ p.2.2 ∈ options Q X (f p.1) p.2.1 := by
  obtain ⟨hp, hl⟩ := hn
  obtain ⟨hf, F, hF, he⟩ := hf
  have hne := h.nonempty
  have ha := h.arithClosed
  have H := ar_of_bdef h (R := fun i m a _ _ ↦ ∃ p ∈ Q.P, ZFSet.pair i p ∈ F ∧
    ∃ v ∈ Q.P, ZFSet.pair v p ∈ Q.le ∧ ZFSet.pair v (ZFSet.pair m a) ∈ X) (by bdef hne)
  refine (H.comp ha (f := fun p : ℕ × ℕ × ℕ ↦ (p.1,p.2.1,p.2.2,0,0))
    (by arith ha)).of_iff fun p ↦ ?_
  exact ⟨fun ⟨q, hq, h, ha⟩ ↦ (he _ _ hq).mp h ▸ ha,
    fun ha ↦ ⟨_, hf _, (he _ _ (hf _)).mpr rfl, ha⟩⟩

end TopologyByExample.Forcing.RandomGuess
