/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.Decision
public import TopologyByExample.Forcing.Laver.FiniteUnions
public import TopologyByExample.Forcing.Laver.ProtectedNodes
public import TopologyByExample.Forcing.Sequence.Subtrees

/-!
# Localizing a name while preserving a level of Laver fusion

Apply pure decision independently at the stem and each node protected
by the fusion order. Their finite union preserves the protected nodes,
and the resulting pieces are predense below the union. This bounds the
possible values by a function of the fusion level alone.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M] {T : ZFSet.{u}}

/-- To obtain a bounded predense family preserving level n, it suffices to
obtain the property on a subtree with each prescribed stem in the tree. -/
theorem laver_keep_pieces_at (hT : IsLaverTree M T) (n : ℕ) {P : ZFSet.{u} → Prop}
    (hp : ∀ s, IsLaverStem T s → ∀ t ∈ T, s ⊆ t →
      ∃ V, (laverPoset M).Le V T ∧ IsLaverStem V t ∧ P V) :
    ∃ S, LaverLeAt M (zfNat n) S T ∧
      ∃ F : Fin (laverWidth n) → ZFSet.{u}, (∀ i, (laverPoset M).Le (F i) S ∧ P (F i)) ∧
        ∀ R, (laverPoset M).Le R S → ∃ i, (laverPoset M).Compat R (F i) := by
  obtain ⟨s, hs⟩ := hT.2.2.2
  obtain ⟨f, hf⟩ := laver_nodes hT hs n
  have hnode (i) : f i ∈ T ∧ s ⊆ f i := by
    rcases (hf _).mp ⟨i, rfl⟩ with he | h
    · rw [he]
      exact ⟨hs.1, fun _ hx ↦ hx⟩
    exact ⟨(ZFSet.mem_sep.mp h).1, (ZFSet.mem_sep.mp h).2.1⟩
  choose F hF hFs hFp using fun i ↦ hp s hs (f i) (hnode i).1 (hnode i).2
  have htree (i) := (laverPoset_le_iff.mp (hF i)).1
  let S := ZFSet.sUnion (ZFSet.range F)
  have hSM : S ∈ M :=
    TransitiveModel.sUnion_mem (TransitiveModel.finite_range_mem fun i ↦ (htree i).1)
  have hmem (x) : x ∈ S ↔ ∃ i, x ∈ F i := by
    constructor
    · intro hx
      obtain ⟨B, hb, hB⟩ := ZFSet.mem_sUnion.mp hx
      obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hb
      exact ⟨i, hB⟩
    exact fun ⟨i, hi⟩ ↦ ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_range_self (f := F) i, hi⟩
  have hnodeS (x) (hx : x = s ∨ x ∈ KeepNodes T s (zfNat n)) : x ∈ S := by
    obtain ⟨i, rfl⟩ := (hf x).mpr hx
    exact (hmem _).mpr ⟨i, (hFs i).1⟩
  have hsub : S ⊆ T := by
    intro x hx
    obtain ⟨i, hi⟩ := (hmem _).mp hx
    exact (laverPoset_le_iff.mp (hF i)).2.2 hi
  have hstem : IsLaverStem S s := by
    refine ⟨hnodeS _ (.inl rfl), fun v hv ↦ hs.2.1 v (hsub hv), fun v hv hsv N hN ↦ ?_⟩
    obtain ⟨i, hi⟩ := (hmem _).mp hv
    have hex : ∃ j, v ∈ F j ∧ f j ⊆ v := by
      rcases (hFs i).2.1 v hi with hle | hge
      · have hv' : v = s ∨ v ∈ KeepNodes T s (zfNat n) := by
          rcases (hf _).mp ⟨i, rfl⟩ with he | hk
          · rw [he] at hle
            exact .inl (ZFSet.ext fun _ ↦ ⟨fun h ↦ hle h, fun h ↦ hsv h⟩)
          exact .inr (KeepNodes.prefix_mem hT (zfNat_mem_omega n) hk
            (hT.2.1 (hsub hv)) hsv hle)
        obtain ⟨j, rfl⟩ := (hf v).mpr hv'
        exact ⟨j, (hFs j).1, fun _ a ↦ a⟩
      exact ⟨i, hi, hge⟩
    obtain ⟨j, hj, hjv⟩ := hex
    obtain ⟨k, hk, hNk, hsn⟩ := (hFs j).2.2 v hj hjv N hN
    exact ⟨k, hk, hNk, (hmem _).mpr ⟨j, hsn⟩⟩
  have hS : IsLaverTree M S := by
    refine ⟨hSM, fun _ hx ↦ hT.2.1 (hsub hx), fun x hx m hm ↦ ?_, s, hstem⟩
    obtain ⟨i, hi⟩ := (hmem _).mp hx
    exact (hmem _).mpr ⟨i, (htree i).2.2.1 x hi m hm⟩
  refine ⟨S, ⟨hS, hT, hsub, s, hs, hstem, fun _ hx ↦ hnodeS _ (.inr hx)⟩, F,
    fun i ↦ ⟨laverPoset_le_iff.mpr
      ⟨htree i, hS, fun _ hx ↦ (hmem _).mpr ⟨i, hx⟩⟩, hFp i⟩, fun R hr ↦ ?_⟩
  obtain ⟨hR, -, hRS⟩ := laverPoset_le_iff.mp hr
  exact laver_compat_of_finite_cover hR F htree fun _ hx ↦ (hmem _).mp (hRS hx)

/-- A property obtainable by pure extension on each subtree holds on
a bounded predense family below an extension preserving level n. -/
theorem laver_keep_pieces (hT : IsLaverTree M T) (n : ℕ) {P : ZFSet.{u} → Prop}
    (hp : ∀ U, (laverPoset M).Le U T → ∀ u, IsLaverStem U u →
      ∃ V, (laverPoset M).Le V U ∧ IsLaverStem V u ∧ P V) :
    ∃ S, LaverLeAt M (zfNat n) S T ∧
      ∃ F : Fin (laverWidth n) → ZFSet.{u}, (∀ i, (laverPoset M).Le (F i) S ∧ P (F i)) ∧
        ∀ R, (laverPoset M).Le R S → ∃ i, (laverPoset M).Compat R (F i) := by
  refine laver_keep_pieces_at hT n (P := P) ?_
  intro s hs t ht hst
  obtain ⟨hU, hu⟩ := isLaverTree_laverSubtree hT hs ht hst
  have hle := laverPoset_le_iff.mpr ⟨hU, hT, subtreeAt_subset⟩
  obtain ⟨V, hv, hv', hh⟩ := hp _ hle t hu
  exact ⟨V, hv.trans hle, hv', hh⟩

/-- A finite-valued name can be forced into a set of at most `laverWidth n` values
without disturbing the nodes protected by level n of the fusion order. -/
theorem laver_localize (hT : IsLaverTree M T) (n : ℕ) {τ A : ZFSet.{u}}
    (hτ : τ ∈ M) (hA : A ∈ M) (ha : IsFiniteIn M A)
    (h : ForcesMem (laverPoset M) T τ (check (laverPoset M).one A)) :
    ∃ S B, LaverLeAt M (zfNat n) S T ∧ B ∈ M ∧ B ⊆ A ∧
      HasInjectionIn M B (zfNat (laverWidth n)) ∧
      ForcesMem (laverPoset M) S τ (check (laverPoset M).one B) := by
  let P := laverPoset M
  let Q (V) := ∃ x ∈ A, ForcesEq P V τ (check P.one x)
  obtain ⟨S, hS, F, hF, hcov⟩ := laver_keep_pieces hT n (P := Q) fun _ hu _ hs ↦
    laver_pure_decision (laverPoset_le_iff.mp hu).1 hs hτ hA ha (h.mono hu)
  choose f hf he using fun i ↦ (hF i).2
  have hm (i) := TransitiveModel.trans hA (hf i)
  refine ⟨S, ZFSet.range f, hS, TransitiveModel.finite_range_mem hm, ?_,
    hasInjectionIn_fin_range hm, mem_laverP.mpr hS.1, fun R _ hr ↦ ?_⟩
  · intro x hx
    obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hx
    exact hf i
  obtain ⟨i, W, hw, hwr, hwi⟩ := hcov R hr
  exact ⟨W, hw, hwr, check P.one (f i), P.one, mem_check.mpr
    ⟨f i, ZFSet.mem_range_self (f := f) i, rfl⟩, P.one_mem_P, P.le_one W hw, (he i).mono hwi⟩

end TopologyByExample.Forcing
