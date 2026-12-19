/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.DependentChoice
public import TopologyByExample.Forcing.Proper.LaverSlalomFusion

/-!
# Internal fusion for definable requirements

Suppose each requirement can be met by a pure extension, and for each n
all sufficiently late requirements can be met preserving level n. At
step j preserve as high a level as possible up to j. Eventual fusion
then yields one condition meeting all the requirements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M] {T : ZFSet.{u}}
  {P : ZFSet.{u} → ZFSet.{u} → Prop}

private def preserveLevels (M : Set ZFSet.{u}) (P : ZFSet.{u} → ZFSet.{u} → Prop)
    (j p q : ZFSet.{u}) : Prop :=
  P j q ∧ ∀ n ∈ ZFSet.omega, n ⊆ j →
    (∃ r ∈ M, (n ∈ ZFSet.omega ∧ LaverLeAt M n r p) ∧ P j r) →
      n ∈ ZFSet.omega ∧ LaverLeAt M n q p

private theorem definable3_preserveLevels (hP : Definable2 M P) :
    Definable3 M (fun j p q ↦ (laverPoset M).Le q p ∧ preserveLevels M P j p q) := by
  have ht := TransitiveModel.trans (M := M)
  have hw : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h := definable3_laverLevel (M := M)
  refine (((laverPoset M).delta0_le 2 1).toDefinable.and
    ((hP.reindex (fun | 0 => 0 | _ => 2)).and
      (DefinablePred.ball_const ht hw
        ((Delta0Pred.subset ht TransitiveModel.nonempty 0 1).toDefinable.imp
          ((DefinablePred.ex ((h.reindex (fun | 0 => 1 | 1 => 0 | _ => 3)).and
            (hP.reindex (fun | 0 => 2 | _ => 0)))).imp
              (h.reindex (fun | 0 => 0 | 1 => 3 | _ => 2))))))).of_iff fun _ _ ↦ ?_
  exact Iff.rfl

private theorem preserveLevels_exists {p j : ZFSet.{u}}
    (h₀ : ∃ q, LaverLeAt M ∅ q p ∧ P j q) (hj : j ∈ ZFSet.omega) :
    ∃ q, (laverPoset M).Le q p ∧ preserveLevels M P j p q := by
  have h (m : ℕ) : ∃ q, (laverPoset M).Le q p ∧ P j q ∧
      ∀ n : ℕ, n ≤ m → (∃ r, LaverLeAt M (zfNat n) r p ∧ P j r) →
        LaverLeAt M (zfNat n) q p := by
    induction m with
    | zero =>
      obtain ⟨q, hq, hp⟩ := h₀
      refine ⟨q, hq.le, hp, fun n hn _ ↦ ?_⟩
      rw [Nat.eq_zero_of_le_zero hn]
      exact hq
    | succ m ih =>
      by_cases he : ∃ q, LaverLeAt M (zfNat (m + 1)) q p ∧ P j q
      · obtain ⟨q, hq, hp⟩ := he
        exact ⟨q, hq.le, hp, fun n hn _ ↦ hq.mono (zfNat_mem_omega n)
          (zfNat_mem_omega _) (zfNat_subset_iff.mpr hn)⟩
      obtain ⟨q, hq, hp, hl⟩ := ih
      refine ⟨q, hq, hp, fun n hn h' ↦ ?_⟩
      rcases Nat.eq_or_lt_of_le hn with rfl | hlt
      · exact (he h').elim
      exact hl n (Nat.le_of_lt_succ hlt) h'
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hj
  obtain ⟨q, hq, hp, hl⟩ := h k
  refine ⟨q, hq, hp, fun n hn hnk h' ↦ ⟨hn, ?_⟩⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨r, -, ⟨-, hr⟩, hp'⟩ := h'
  exact hl i (zfNat_subset_iff.mp hnk) ⟨r, hr, hp'⟩

/-- Meet an internal sequence of downward closed requirements. Each one
must be achievable preserving level zero, and each fixed level must be
preservable for all sufficiently late requirements. -/
theorem laver_fusion_meet (hT : IsLaverTree M T) (hP : Definable2 M P)
    (hmono : ∀ j ∈ ZFSet.omega, ∀ p q, (laverPoset M).Le q p → P j p → P j q)
    (h₀ : ∀ j ∈ ZFSet.omega, ∀ p, (laverPoset M).Le p T →
      ∃ q, LaverLeAt M ∅ q p ∧ P j q)
    (he : ∀ n : ℕ, ∃ m : ℕ, ∀ j ≥ m, ∀ p, (laverPoset M).Le p T →
      ∃ q, LaverLeAt M (zfNat n) q p ∧ P (zfNat j) q) :
    ∃ S, (laverPoset M).Le S T ∧ ∀ j ∈ ZFSet.omega, P j S := by
  let A := ZFSet.sep (fun p ↦ (laverPoset M).Le p T) (laverP M)
  have hA : A ∈ M := by
    have hd : Definable1 M (fun p ↦ (laverPoset M).Le p T) :=
      (((laverPoset M).delta0_le 1 0).spec hT.1).toDefinable
    exact TransitiveModel.sep_mem_of_definable hd laverP_mem
  have hm (p) : p ∈ A ↔ (laverPoset M).Le p T :=
    ⟨fun hp ↦ (ZFSet.mem_sep.mp hp).2, fun hp ↦ ZFSet.mem_sep.mpr ⟨hp.mem_left, hp⟩⟩
  have hTA : T ∈ A := (hm _).mpr (.refl (mem_laverP.mpr hT))
  obtain ⟨f, hf, hF, hstart, hstep⟩ := exists_sequence_of_definable hA hTA
    (definable3_preserveLevels hP) fun j hj p hp ↦ by
      have hp' := (hm p).mp hp
      obtain ⟨q, hq, hl⟩ := preserveLevels_exists (h₀ j hj p hp') hj
      exact ⟨q, (hm _).mpr (hq.trans hp'), hq, hl⟩
  have hF' : ZFSet.IsFunc ZFSet.omega (laverP M) f := by
    refine ⟨fun p hp ↦ ?_, hF.2⟩
    obtain ⟨j, hj, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hj, ((hm _).mp hq).mem_left⟩
  have htail (n : ℕ) : ∃ m : ℕ, ∀ j ≥ m,
      LaverLeAt M (zfNat n) (apply f (zfNat (j + 1))) (apply f (zfNat j)) := by
    obtain ⟨m, hm'⟩ := he n
    refine ⟨max n m, fun j hj ↦ ?_⟩
    have hj' := zfNat_mem_omega.{u} j
    obtain ⟨q, hq, hp⟩ := hm' j ((le_max_right _ _).trans hj) _
      ((hm _).mp (apply_mem_codomain hF hj'))
    have hn := zfNat_mem_omega.{u} n
    exact ((hstep _ hj').2.2 _ hn (zfNat_subset_iff.mpr ((le_max_left _ _).trans hj))
      ⟨q, hq.1.1, ⟨hn, hq⟩, hp⟩).2
  obtain ⟨S, hs⟩ := laver_eventual_fusion hf hF'
    (fun j ↦ (hstep _ (zfNat_mem_omega j)).1) htail
  refine ⟨S, hstart ▸ hs ∅ ZFSet.omega_zero, fun j hj ↦ ?_⟩
  exact hmono _ hj _ _ (hs _ (ZFSet.omega_succ hj)) (hstep _ hj).2.1

end TopologyByExample.Forcing
