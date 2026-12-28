/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerPathsFinite

/-!
# Countably many tests for each walk family

Use an enumeration of the initial ordinal segment ending at i to choose
a growth set of codes that eventually crosses each of these cuts.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Dow

open TransitiveModel Hechler Avoid


namespace Walk

open Filling

variable {N : Set ZFSet.{u}} [TransitiveModel N] {T W i : ZFSet.{u}}

private theorem finite_in (S : Set ZFSet.{u}) (hs : S.Finite) (h : ∀ n ∈ S, n ∈ ZFSet.omega.{u}) :
    ∃ F ∈ nsvFinSubsetsIn N ZFSet.omega, ∀ n, n ∈ F ↔ n ∈ S := by
  induction S, hs using Set.Finite.induction_on with
  | empty =>
    exact ⟨∅, (mem_nsvFinSubsetsIn omega_mem).mpr
      ⟨empty_mem N, ZFSet.empty_subset _, isFiniteIn_empty⟩, fun n ↦ by simp⟩
  | @insert n S _ _ ih =>
    obtain ⟨F, hf, he⟩ := ih fun k hk ↦ h k (Set.mem_insert_of_mem _ hk)
    obtain ⟨hf, hs, hfin⟩ := (mem_nsvFinSubsetsIn omega_mem).mp hf
    have hn := h n (Set.mem_insert _ _)
    have hm := trans (M := N) omega_mem hn
    have he' (k) : k ∈ insert n F ↔ k ∈ insert n S := by
      rw [ZFSet.mem_insert_iff, Set.mem_insert_iff, he]
    exact ⟨_, (mem_nsvFinSubsetsIn omega_mem).mpr ⟨insert_mem hm hf,
      fun k hk ↦ h k ((he' k).mp hk), isFiniteIn_insert hm hf hfin⟩, he'⟩

/-- An internal enumeration of all finite lists, in increasing order. -/
theorem lists (N : Set ZFSet.{u}) [TransitiveModel N] : ∃ W ∈ N, Lists W := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hL := nsvFinSubsetsIn_mem hw
  obtain ⟨f, hf, hff, hfs⟩ := hasSurjectionIn_of_hasInjectionIn hL hw
    ((mem_nsvFinSubsetsIn hw).mpr ⟨empty_mem N, ZFSet.empty_subset _, isFiniteIn_empty⟩)
    (isCountableIn_nsvFinSubsetsIn hw (hasInjectionIn_refl hw))
  let W := ZFSet.pairSep (fun k n ↦ ∃ F ∈ nsvFinSubsetsIn N ZFSet.omega,
    ZFSet.pair k F ∈ f ∧ n ∈ F) ZFSet.omega ZFSet.omega
  have hm : W ∈ N := pairSep_mem (by zfdef) hw hw
  have he {k F : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u}) (ha : ZFSet.pair k F ∈ f)
      (n) (hn : n ∈ ZFSet.omega.{u}) : ZFSet.pair k n ∈ W ↔ n ∈ F := by
    unfold W
    rw [pair_mem_pairSep, and_iff_right hk, and_iff_right hn]
    exact ⟨fun ⟨_, _, h, h'⟩ ↦ (isFunction_of_isFunc hff).2 _ _ _ h ha ▸ h',
      fun h ↦ ⟨_, (ZFSet.pair_mem_prod.mp (hff.1 ha)).2, ha, h⟩⟩
  refine ⟨W, hm, fun k hk ↦ ?_, fun S hs hh ↦ ?_⟩
  · obtain ⟨F, ha, -⟩ := hff.2 _ hk
    have hF := (mem_nsvFinSubsetsIn hw).mp (ZFSet.pair_mem_prod.mp (hff.1 ha)).2
    exact hF.2.2.finite.subset fun n hn ↦ (he hk ha n hn.1).mp hn.2
  obtain ⟨F, hF, hh⟩ := finite_in (N := N) S hs hh
  obtain ⟨k, hk, ha⟩ := hfs _ hF
  exact ⟨_, hk, fun n hn ↦ (he hk ha n hn).trans (hh n)⟩

/-- The requirements on the codes assigned to stage i. -/
@[expose] def Row (T W i D : ZFSet.{u}) : Prop :=
  Often (· ∈ D) ∧
  (∀ k ∈ D, Low ZFSet.omega T W k (insert i i) ∧ ¬ Low ZFSet.omega T W k i) ∧
  (∀ a ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u}, ∀ k ∈ D, b ∈ k → High ZFSet.omega W k a) ∧
  (∀ x ∈ insert i i, ∃ b ∈ ZFSet.omega.{u}, ∀ k ∈ D, b ∈ k →
    Pass ZFSet.omega T W k x (insert x x))

private theorem row (h : IntervalOrder.Strict ZFSet.omega (aleph1In N) T)
    (ht : T ∈ N) (hl : Lists W) (hw : W ∈ N) (hi : i ∈ aleph1In N) :
    ∃ D ∈ powersetIn N ZFSet.omega, Row T W i D := by
  have hi' := isLimitOrdinal_aleph1In.2.2 i hi
  have him := trans aleph1In_mem hi
  have hI := trans aleph1In_mem hi'
  have ho : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hI ho
    (ZFSet.mem_insert _ _) (isCountableIn_of_mem_aleph1In hi')
  let P (m k : ZFSet.{u}) := m ∈ k ∧ High ZFSet.omega W k m ∧
    Low ZFSet.omega T W k (insert i i) ∧ ¬ Low ZFSet.omega T W k i ∧
    ∀ j ∈ m, ∀ x ∈ insert i i, ZFSet.pair j x ∈ e → Pass ZFSet.omega T W k x (insert x x)
  have hd : Definable2 N P := by unfold P High Low Pass; zfdef
  obtain ⟨f, hf, hff, hh⟩ := exists_selector_of_definable ho ho hd fun m hm ↦ by
    have hf : m.toSet.Finite := by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      exact (isFiniteIn_zfNat (M := N) m).finite
    have hs := (hf.image (apply e)).insert i
    obtain ⟨k, hk, h₁, h₂, h₃, h₄, h₅⟩ := finite_walk h hl hi _ hs (by
      rintro x (rfl | ⟨j, hj, rfl⟩)
      · exact ZFSet.mem_insert _ _
      exact apply_mem_codomain hef (isOrdinal_omega.isTransitive _ hm hj))
      (Set.mem_insert _ _) hm
    exact ⟨k, hk, h₁, h₂, h₃, h₄, fun j hj x _ hx ↦
      h₅ x (Set.mem_insert_of_mem _ ⟨j, hj, apply_eq_of_mem (isFunction_of_isFunc hef) hx⟩)⟩
  have hr {k} (hk : k ∈ ran f) : ∃ m ∈ ZFSet.omega.{u}, apply f m = k := by
    obtain ⟨m, hm⟩ := mem_ran.mp hk
    exact ⟨m, (ZFSet.pair_mem_prod.mp (hff.1 hm)).1,
      apply_eq_of_mem (isFunction_of_isFunc hff) hm⟩
  have late (a) (ha : a ∈ ZFSet.omega.{u}) :
      ∃ b ∈ ZFSet.omega.{u}, ∀ k ∈ ran f, b ∈ k →
        ∃ m ∈ ZFSet.omega.{u}, a ∈ m ∧ apply f m = k := by
    obtain ⟨n, hn⟩ := mem_omega_iff.mp ha
    subst a
    have hfin := (isFiniteIn_zfNat (M := N) (n + 1)).finite.image (apply f)
    obtain ⟨b, hb, hu⟩ := bound hfin (by
      rintro _ ⟨m, hm, rfl⟩
      exact apply_mem_codomain hff (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hm))
    refine ⟨b, hb, fun k hk hbk ↦ ?_⟩
    obtain ⟨m, hm, rfl⟩ := hr hk
    refine ⟨m, hm, ?_, rfl⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    by_contra hn
    have hmn := Nat.lt_succ_of_le (le_of_not_gt (mt zfNat_mem_iff.mpr hn))
    exact ZFSet.mem_asymm hbk (hu _ ⟨_, zfNat_mem_iff.mpr hmn, rfl⟩)
  refine ⟨ran f, (mem_powersetIn ho).mpr ⟨ran_mem hf, ?_⟩, ?_, ?_, ?_, ?_⟩
  · intro k hk
    obtain ⟨m, hm, rfl⟩ := hr hk
    exact apply_mem_codomain hff hm
  · intro m hm
    exact ⟨_, apply_mem_codomain hff hm, (hh _ hm).1,
      mem_ran.mpr ⟨m, pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hm)⟩⟩
  · intro k hk
    obtain ⟨m, hm, rfl⟩ := hr hk
    exact ⟨(hh _ hm).2.2.1, (hh _ hm).2.2.2.1⟩
  · intro a ha
    obtain ⟨b, hb, hb'⟩ := late a ha
    refine ⟨b, hb, fun k hk hbk ↦ ?_⟩
    obtain ⟨m, hm, ham, rfl⟩ := hb' k hk hbk
    exact fun n hn hn' ↦ (isOrdinal_omega.mem hn).isTransitive _ ((hh _ hm).2.1 n hn hn') ham
  intro x hx
  obtain ⟨j, hj, hjx⟩ := hes _ hx
  obtain ⟨b, hb, hb'⟩ := late j hj
  refine ⟨b, hb, fun k hk hbk ↦ ?_⟩
  obtain ⟨m, hm, hjm, rfl⟩ := hb' k hk hbk
  exact (hh _ hm).2.2.2.2 j hjm x hx hjx

/-- Simultaneous choice of the growth sets in the ground model. -/
theorem rows (h : IntervalOrder.Strict ZFSet.omega (aleph1In N) T)
    (ht : T ∈ N) (hl : Lists W) (hw : W ∈ N) :
    ∃ B ∈ N, (∀ i k, ZFSet.pair i k ∈ B → i ∈ aleph1In N) ∧
      ∀ i ∈ aleph1In N, ∃ D ∈ powersetIn N ZFSet.omega,
        Row T W i D ∧ ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ B ↔ k ∈ D := by
  have ho : ZFSet.omega.{u} ∈ N := omega_mem
  have hp := powersetIn_mem ho
  have hO : aleph1In N ∈ N := aleph1In_mem
  have hd : Definable2 N (Row T W) := by unfold Row Often High Low Pass; zfdef
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable hO hp hd (fun _ ↦ row h ht hl hw)
  let B := ZFSet.pairSep (fun i k ↦ ∃ D ∈ powersetIn N ZFSet.omega,
    ZFSet.pair i D ∈ f ∧ k ∈ D) (aleph1In N) ZFSet.omega
  have hb : B ∈ N := pairSep_mem (by zfdef) hO ho
  refine ⟨B, hb, fun _ _ h ↦ (pair_mem_pairSep.mp h).1, fun i hi ↦
    ⟨_, apply_mem_codomain hff hi, he i hi, fun k hk ↦ ?_⟩⟩
  unfold B
  rw [pair_mem_pairSep, and_iff_right hi, and_iff_right hk]
  exact ⟨fun ⟨_, _, h, h'⟩ ↦ (apply_eq_of_mem (isFunction_of_isFunc hff) h).symm ▸ h',
    fun h ↦ ⟨_, apply_mem_codomain hff hi, pair_apply_mem (isFunction_of_isFunc hff)
      ((dom_eq_of_isFunc hff).symm ▸ hi), h⟩⟩

/-- The sections consisting of walks entirely below a cut, as a function
and as a relation. -/
theorem levels (ht : T ∈ N) (hw : W ∈ N) :
    ∃ A ∈ N, ∃ Z ∈ N, (∀ i ∈ aleph1In N, ∀ k ∈ ZFSet.omega.{u},
      k ∈ apply A i ↔ Low ZFSet.omega T W k i) ∧
      ∀ i ∈ aleph1In N, ∀ k ∈ ZFSet.omega.{u},
        ZFSet.pair i k ∈ Z ↔ k ∈ apply A i := by
  have ho : ZFSet.omega.{u} ∈ N := omega_mem
  have hO : aleph1In N ∈ N := aleph1In_mem
  have hd : Definable2 N (fun i D ↦ ∀ k ∈ ZFSet.omega.{u},
      k ∈ D ↔ Low ZFSet.omega T W k i) := by unfold Low; zfdef
  obtain ⟨A, ha, _, he⟩ := exists_selector_of_definable hO (powersetIn_mem ho) hd fun i hi ↦ by
    have him := trans hO hi
    exact ⟨ZFSet.sep (fun k ↦ Low ZFSet.omega T W k i) ZFSet.omega, (mem_powersetIn ho).mpr
      ⟨sep_mem_of_definable (by unfold Low; zfdef) ho, ZFSet.sep_subset⟩,
        fun k hk ↦ by rw [ZFSet.mem_sep, and_iff_right hk]⟩
  let Z := ZFSet.pairSep (fun i k ↦ Low ZFSet.omega T W k i) (aleph1In N) ZFSet.omega
  have hz : Z ∈ N := pairSep_mem (by unfold Low; zfdef) hO ho
  refine ⟨_, ha, _, hz, he, fun i hi k hk ↦ ?_⟩
  unfold Z
  rw [pair_mem_pairSep, and_iff_right hi, and_iff_right hk, he i hi k hk]

/-- At a late walk a cut is either crossed once or above the whole walk. -/
@[expose] def Good (w T W k x y : ZFSet.{u}) : Prop :=
  Pass w T W k x y ∨ (Low w T W k x ∧ Low w T W k y)

/-- When i precedes x, the walks assigned to i eventually lie below x. -/
theorem Row.low {D x : ZFSet.{u}} (hd : Row T W i D)
    (h : IntervalOrder.Strict ZFSet.omega (aleph1In N) T)
    (hi : i ∈ aleph1In N) (hx : x ∈ aleph1In N) (hix : i ∈ x) :
    ∃ b ∈ ZFSet.omega.{u}, ∀ k ∈ D, b ∈ k → Low ZFSet.omega T W k x := by
  have hsi := isLimitOrdinal_aleph1In.2.2 i hi
  have hs : insert i i ⊆ x := by
    intro z hz
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    exacts [hix, (isOrdinal_aleph1In.mem hx).isTransitive _ hix hz]
  rcases (isOrdinal_aleph1In.mem hsi).mem_trichotomous (isOrdinal_aleph1In.mem hx)
    with hh | rfl | hh
  · obtain ⟨m, hm, h⟩ := (h.2 _ hsi _ hx hh).1
    obtain ⟨b, hb, hu⟩ := hd.2.2.1 m hm
    exact ⟨_, hb, fun k hk hbk n hn hn' ↦ h n hn (hu k hk hbk n hn hn')
      ((hd.2.1 k hk).1 n hn hn')⟩
  · exact ⟨_, ZFSet.omega_zero, fun k hk _ ↦ (hd.2.1 k hk).1⟩
  exact (ZFSet.mem_irrefl _ (hs hh)).elim

/-- Every cut has at most finitely many bad walks on every growth set. -/
theorem Row.good {D x : ZFSet.{u}} (hd : Row T W i D)
    (h : IntervalOrder.Strict ZFSet.omega (aleph1In N) T)
    (hi : i ∈ aleph1In N) (hx : x ∈ aleph1In N) (hs : D ⊆ ZFSet.omega) :
    ∃ b ∈ ZFSet.omega.{u}, ∀ k ∈ D, b ∈ k → Good ZFSet.omega T W k x (insert x x) := by
  by_cases hh : x ∈ insert i i
  · obtain ⟨b, hb, hu⟩ := hd.2.2.2 x hh
    exact ⟨b, hb, fun k hk hbk ↦ .inl (hu k hk hbk)⟩
  have hix : i ∈ x := by
    rcases (isOrdinal_aleph1In.mem hi).mem_trichotomous (isOrdinal_aleph1In.mem hx)
      with h | rfl | h
    exacts [h, (hh (ZFSet.mem_insert _ _)).elim, (hh (ZFSet.mem_insert_of_mem _ h)).elim]
  obtain ⟨b, hb, hu⟩ := hd.low h hi hx hix
  obtain ⟨c, hc, hv⟩ := hd.low h hi (isLimitOrdinal_aleph1In.2.2 x hx)
    (ZFSet.mem_insert_of_mem _ hix)
  refine ⟨_, omega_union hb hc, fun k hk hl ↦ .inr ⟨hu k hk ?_, hv k hk ?_⟩⟩
  · exact mem_of_subset_of_mem hb (hs hk) (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hl
  · exact mem_of_subset_of_mem hc (hs hk) (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hl


end Walk

end TopologyByExample.Forcing.Dow
