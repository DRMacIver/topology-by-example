/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Proper.LaverDecision
import all TopologyByExample.Forcing.Proper.LaverDecision

/-!
# Hitting a name on a pure Laver extension

For an infinite set named by predense alternatives, consider the indices
possible purely at the stem, and at immediate successors beyond each bound
at each node. A set meeting each infinite test from this list supplies a
pure extension forcing a hit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LaverHitting

variable {M : Set ZFSet.{u}} [TransitiveModel M] {T s H : ZFSet.{u}}
  {D : ZFSet.{u} → ZFSet.{u}} {P : ZFSet.{u} → Prop}

/-- If the test is unbounded then it meets H. -/
@[expose] def HitsTest (H : ZFSet.{u}) (A : ZFSet.{u} → Prop) : Prop :=
  (∀ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, m ∈ i ∧ A i) →
    ∃ i ∈ ZFSet.omega, i ∈ H ∧ A i

/-- The test at t includes all colours possible purely at some child of t
with last entry greater than b. -/
@[expose] def ChildTest (M : Set ZFSet.{u}) [TransitiveModel M] (T : ZFSet.{u})
    (D : ZFSet.{u} → ZFSet.{u}) (t b i : ZFSet.{u}) : Prop :=
  ∃ k ∈ ZFSet.omega, b ∈ k ∧ snoc t k ∈ T ∧ LaverHasColor M T (D i) (snoc t k)

private theorem bound_of_miss {A : ZFSet.{u} → Prop} (hit : HitsTest H A)
    (hm : ∀ i ∈ ZFSet.omega, i ∈ H → ¬ A i) :
    ∃ m ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, m ∈ i → ¬ A i := by
  by_contra! h
  obtain ⟨i, hi, hiH, hA⟩ := hit h
  exact hm i hi hiH hA

private theorem avoid_colors (hT : IsLaverTree M T) (hs : IsLaverStem T s)
    (hD : ∀ i ∈ ZFSet.omega, D i ∈ M) {t m b c : ZFSet.{u}}
    (ht : t ∈ T) (hst : s ⊆ t) (hb : b ∈ ZFSet.omega) (hc : c ∈ ZFSet.omega)
    (hm : ∀ i ∈ ZFSet.omega, m ∈ i → ¬ LaverHasColor M T (D i) t)
    (ha : ∀ i ∈ ZFSet.omega, c ∈ i → ¬ ChildTest M T D t b i) (N) (hN : N ∈ ZFSet.omega) :
    ∃ k ∈ ZFSet.omega, N ∈ k ∧ b ∈ k ∧ snoc t k ∈ T ∧
      ∀ i ∈ ZFSet.omega, m ∈ i → ¬ LaverHasColor M T (D i) (snoc t k) := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hc
  let I := {j : Fin (n + 1) // m ∈ zfNat.{u} j.val}
  let F : I → ZFSet.{u} := fun j ↦ D (zfNat j.val.val)
  obtain ⟨k, hk, hnk, hu, hav⟩ := no_color_succ hT hs (D := F)
    (fun _ ↦ hD _ (zfNat_mem_omega _)) t ht hst
    (fun j ↦ hm _ (zfNat_mem_omega _) j.property) (N ∪ b)
    (union_mem_of_isOrdinal isOrdinal_omega hN hb)
  obtain ⟨hn, hbk⟩ := mem_of_union_mem_omega hN hb hk hnk
  refine ⟨k, hk, hn, hbk, hu, fun i hi hmi hi' ↦ ?_⟩
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hi
  rcases lt_or_ge n j with hj | hj
  · exact ha _ hi (zfNat_mem_iff.mpr hj) ⟨k, hk, hbk, hu, hi'⟩
  exact hav ⟨⟨j, Nat.lt_succ_of_le hj⟩, hmi⟩ hi'

/-- A definable property of nodes closed under joining immediate successors
holds at the stem if it holds whenever a colour from H is possible purely.
The tests depend only on the tree and colour table. -/
theorem of_hits (hT : IsLaverTree M T) (hs : IsLaverStem T s)
    (hD : ∀ i ∈ ZFSet.omega, D i ∈ M)
    (hd : Definable2 M (fun t i ↦ LaverHasColor M T (D i) t))
    (hunb : ∀ R, (laverPoset M).Le R T → ∀ m ∈ ZFSet.omega,
      ∃ i ∈ ZFSet.omega, m ∈ i ∧ ∃ a ∈ D i, (laverPoset M).Compat R a)
    (hstem : HitsTest H (fun i ↦ LaverHasColor M T (D i) s))
    (htests : ∀ t ∈ T, s ⊆ t → ∀ b ∈ ZFSet.omega, HitsTest H (ChildTest M T D t b))
    (hp : Definable1 M P)
    (hbase : ∀ t ∈ T, s ⊆ t → ∀ i ∈ ZFSet.omega, i ∈ H → LaverHasColor M T (D i) t → P t)
    (hjoin : ∀ t ∈ T, s ⊆ t →
      (∀ N ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, N ∈ k ∧ snoc t k ∈ T ∧ P (snoc t k)) → P t) :
    P s := by
  by_contra hnot
  obtain ⟨m, hm, hs'⟩ := bound_of_miss hstem
    (fun i hi hiH h ↦ hnot (hbase s hs.1 (fun _ a ↦ a) i hi hiH h))
  let Bad (t : ZFSet.{u}) := ¬ P t ∧ ∀ i ∈ ZFSet.omega, m ∈ i → ¬ LaverHasColor M T (D i) t
  have ht := TransitiveModel.trans (M := M)
  have hw : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hbad : Definable1 M Bad :=
    hp.not.and (DefinablePred.ball_const ht hw
      (((Delta0Pred.mem TransitiveModel.nonempty 0 1).spec (ht hw hm)).toDefinable.imp
        ((hd.reindex (fun | 0 => 1 | _ => 0)).not)))
  have step (t) (ht' : t ∈ T) (hst : s ⊆ t) (hn : Bad t) (N) (hN : N ∈ ZFSet.omega) :
      ∃ k ∈ ZFSet.omega, N ∈ k ∧ snoc t k ∈ T ∧ Bad (snoc t k) := by
    have h := mt (hjoin t ht' hst) hn.1
    push Not at h
    obtain ⟨b, hb, htail⟩ := h
    obtain ⟨c, hc, hav⟩ := bound_of_miss (htests t ht' hst b hb) (by
      rintro i hi hiH ⟨k, hk, hbk, hu, hx⟩
      exact htail k hk hbk hu (hbase _ hu (fun _ ha ↦ subset_snoc t k (hst ha)) i hi hiH hx))
    obtain ⟨k, hk, hNk, hbk, hu, ha⟩ := avoid_colors hT hs hD ht' hst hb hc hn.2 hav N hN
    exact ⟨k, hk, hNk, hu, htail k hk hbk hu, ha⟩
  obtain ⟨R, hr, hr', hpr⟩ := laver_prune hT hs hbad ⟨hnot, hs'⟩ step
  obtain ⟨i, hi, hmi, a, ha, W, -, hWR, hWa⟩ := hunb R hr m hm
  obtain ⟨hW, hR, hsub⟩ := laverPoset_le_iff.mp hWR
  obtain ⟨w, hw'⟩ := hW.2.2.2
  exact (hpr w (hsub hw'.1) (hw'.subset_of_tree_subset hR.2.1 hsub hr')).2 i hi hmi
    ⟨W, hWR.trans hr, hw', fun _ hv ↦ ⟨a, ha, .of_le (hv.trans hWa)⟩⟩

end TopologyByExample.Forcing.LaverHitting

namespace TopologyByExample.Forcing.LaverHitting

variable {M : Set ZFSet.{u}} [TransitiveModel M] {T s H D : ZFSet.{u}}

/-- Conditions witnessing membership of i according to the table D. -/
@[expose] def column (Q : ForcingPoset M) (D i : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ZFSet.pair p i ∈ D) Q.P

/-- Conditions witnessing membership of some element of H according to D. -/
@[expose] def choices (Q : ForcingPoset M) (D H : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ i ∈ H, ZFSet.pair p i ∈ D) Q.P

theorem column_mem (Q : ForcingPoset M) (hD : D ∈ M) {i} (hi : i ∈ M) :
    column Q D i ∈ M :=
  TransitiveModel.sep_mem_of_definable
    (((Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty hD 1 0).spec
      hi).toDefinable.of_iff fun _ _ ↦ Iff.rfl) Q.P_mem

theorem choices_mem (Q : ForcingPoset M) (hD : D ∈ M) (hH : H ∈ M) :
    choices Q D H ∈ M :=
  TransitiveModel.sep_mem_of_definable
    ((Delta0Pred.bex_const TransitiveModel.trans hH
      (Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty
        hD 1 0)).toDefinable.of_iff fun _ _ ↦ Iff.rfl) Q.P_mem

theorem definable2_color (hT : IsLaverTree M T) (hD : D ∈ M) :
    Definable2 M (fun t i ↦ LaverHasColor M T (column (laverPoset M) D i) t) := by
  let Q := laverPoset M
  have ht := TransitiveModel.trans (M := M)
  have hp : Definable2 M (fun S i ↦ IsPredenseBelow Q (column Q D i) S) := by
    refine (Delta0Pred.ball_const ht Q.P_mem
      ((Q.delta0_le 0 1).imp (Delta0Pred.bex_const ht Q.P_mem
        ((Delta0Pred.pair_mem_const ht TransitiveModel.nonempty hD 0 3).and
          (Q.delta0_compat 1 0))))).toDefinable.of_iff fun _ _ ↦ ?_
    constructor
    · intro h r hr
      obtain ⟨a, ha, hd, hh⟩ := h r hr.mem_left hr
      exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, hd⟩, hh⟩
    intro h r _ hr
    obtain ⟨a, ha, hh⟩ := h r hr
    exact ⟨a, (ZFSet.mem_sep.mp ha).1, (ZFSet.mem_sep.mp ha).2, hh⟩
  refine (DefinablePred.ex (((definable2_laver_le_stem hT).reindex
    (fun | 0 => 1 | _ => 0)).and (hp.reindex (fun | 0 => 0 | _ => 2)))).of_iff fun _ _ ↦ ?_
  exact ⟨fun ⟨S, _, ⟨h, hs⟩, hd⟩ ↦ ⟨S, h, hs, hd⟩, fun ⟨S, h, hs, hd⟩ ↦
    ⟨S, (laverPoset_le_iff.mp h).1.1, ⟨h, hs⟩, hd⟩⟩

/-- For an internal table with arbitrarily high indices densely possible
below T, hitting the infinite tests gives a pure extension making a hit predense. -/
theorem pure (hT : IsLaverTree M T) (hs : IsLaverStem T s) (hD : D ∈ M) (hH : H ∈ M)
    (hunb : ∀ R, (laverPoset M).Le R T → ∀ m ∈ ZFSet.omega,
      ∃ i ∈ ZFSet.omega, m ∈ i ∧
        ∃ a ∈ column (laverPoset M) D i, (laverPoset M).Compat R a)
    (hstem : HitsTest H (fun i ↦ LaverHasColor M T (column (laverPoset M) D i) s))
    (htests : ∀ t ∈ T, s ⊆ t → ∀ b ∈ ZFSet.omega,
      HitsTest H (ChildTest M T (column (laverPoset M) D) t b)) :
    LaverHasColor M T (choices (laverPoset M) D H) s := by
  have hc := choices_mem (laverPoset M) hD hH
  refine of_hits hT hs (fun _ hi ↦ column_mem _ hD
    (TransitiveModel.trans TransitiveModel.omega_mem hi)) (definable2_color hT hD) hunb
    hstem htests (definable1_laverHasColor hT hc) ?_
    (fun _ ht _ ↦ LaverHasColor.of_succ hT hc ht)
  rintro t _ _ i _ hi ⟨S, hS, ht, hp⟩
  refine ⟨S, hS, ht, fun R hr ↦ ?_⟩
  obtain ⟨a, ha, hh⟩ := hp R hr
  exact ⟨a, ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp ha).1, i, hi, (ZFSet.mem_sep.mp ha).2⟩, hh⟩

end TopologyByExample.Forcing.LaverHitting
