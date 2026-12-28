/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilterModelsTests
public import TopologyByExample.OpenProblems.Resolved.FilterModelsWide
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Internal.Selector

/-!
# Countable unions of almost disjoint families

A promise is a set of subsets of `ω` in a transitive model which is, in the model, a countable
union of almost disjoint families. Countable unions of promises are promises. The test sequences for
promises show that being wide for a promise is a property which the model can express.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.AlmostDisjointness

open Forcing Forcing.FilterMiller Forcing.TransitiveModel

/-- Two subsets of `ω` have a bounded intersection. -/
def Thin (a b : ZFSet.{u}) : Prop := ∃ k ∈ ZFSet.omega.{u}, ∀ i ∈ a, i ∈ b → i ∈ k

/-- The set `e` of pairs lists `𝒜` as a countable union of almost disjoint families. -/
def Lists (𝒜 e : ZFSet.{u}) : Prop :=
  (∀ a ∈ 𝒜, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n a ∈ e) ∧
    ∀ n ∈ ZFSet.omega.{u}, ∀ a ∈ 𝒜, ∀ b ∈ 𝒜, ZFSet.pair n a ∈ e → ZFSet.pair n b ∈ e →
      a = b ∨ Thin a b

/-- A countable union of almost disjoint families of subsets of `ω`. -/
structure Rows (V : Set ZFSet.{u}) (𝒜 : ZFSet.{u}) : Prop where
  /-- The family belongs to the model. -/
  mem : 𝒜 ∈ V
  /-- Its members are subsets of `ω`. -/
  sub : ∀ a ∈ 𝒜, a ⊆ ZFSet.omega.{u}
  /-- The model divides it into countably many almost disjoint families. -/
  count : ∃ e ∈ V, Lists 𝒜 e

/-- The sets of numbers whose codes belong to a set. -/
def fam (𝒜 : ZFSet.{u}) : Set (Set ℕ) := {A | st A ∈ 𝒜}

variable {V : Set ZFSet.{u}} [TransitiveModel V] {𝒜 ℬ X a b : ZFSet.{u}}

omit [TransitiveModel V] in
/-- Membership in the family of a set. -/
theorem mem_fam {A : Set ℕ} : A ∈ fam 𝒜 ↔ st A ∈ 𝒜 := Iff.rfl

omit [TransitiveModel V] in
/-- Larger sets give larger families. -/
theorem fam_mono (h : 𝒜 ⊆ ℬ) : fam 𝒜 ⊆ fam ℬ := fun _ hA ↦ h (mem_fam.mp hA)

omit [TransitiveModel V] in
/-- The family of a union. -/
theorem fam_union : fam (𝒜 ∪ ℬ) = fam 𝒜 ∪ fam ℬ := Set.ext fun _ ↦
  mem_fam.trans ZFSet.mem_union

omit [TransitiveModel V] in
/-- The empty set gives the empty family. -/
theorem fam_empty : fam (∅ : ZFSet.{u}) = ∅ :=
  Set.eq_empty_of_forall_notMem fun _ h ↦ ZFSet.notMem_empty _ (mem_fam.mp h)

omit [TransitiveModel V] in
/-- A subset of `ω` is the code of the set of its numbers. -/
theorem st_rd (h : a ⊆ ZFSet.omega) : st (rd ℕ a) = a := by
  ext x
  rw [mem_st]
  constructor
  · rintro ⟨n, hn, rfl⟩
    exact hn
  · intro hx
    exact ⟨de ℕ x, by rwa [rd, Set.mem_ofPred_eq, en_de (h hx)], (en_de (h hx)).symm⟩

omit [TransitiveModel V] in
/-- Members of a promise give members of its family. -/
theorem Rows.rd_mem (h : Rows V 𝒜) (ha : a ∈ 𝒜) : rd ℕ a ∈ fam 𝒜 := by
  rw [fam, Set.mem_ofPred_eq, st_rd (h.sub a ha)]
  exact ha

/-- The members of the family of a promise belong to the model. -/
theorem Rows.real (h : Rows V 𝒜) {A : Set ℕ} (hA : A ∈ fam 𝒜) : Real V A :=
  trans h.mem (mem_fam.mp hA)

/-- The set of all subsets of `ω` in the model. -/
noncomputable def reals (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  powersetIn V ZFSet.omega

/-- The set of all families of subsets of `ω` in the model. -/
noncomputable def promises (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  powersetIn V (reals V)

/-- The subsets of `ω` form a set of the model. -/
theorem reals_mem : reals V ∈ V := powersetIn_mem omega_mem

/-- The families of subsets of `ω` form a set of the model. -/
theorem promises_mem : promises V ∈ V := powersetIn_mem reals_mem

/-- The defining property of `reals`. -/
theorem mem_reals : a ∈ reals V ↔ a ∈ V ∧ a ⊆ ZFSet.omega := mem_powersetIn omega_mem

/-- The defining property of `promises`. -/
theorem mem_promises : 𝒜 ∈ promises V ↔ 𝒜 ∈ V ∧ 𝒜 ⊆ reals V := mem_powersetIn reals_mem

/-- Promises are families of subsets of `ω`. -/
theorem Rows.mem_promises (h : Rows V 𝒜) : 𝒜 ∈ promises V :=
  AlmostDisjointness.mem_promises.mpr
    ⟨h.mem, fun a ha ↦ mem_reals.mpr ⟨trans h.mem ha, h.sub a ha⟩⟩

/-- Listing is definable. -/
theorem definable_lists : Definable2 V Lists := by
  unfold Lists Thin
  zfdef

/-- Being a promise is definable. -/
theorem definable_rows : Definable1 V (Rows V) := by
  have hl := definable_lists (V := V)
  have h : Definable1 V fun 𝒜 ↦ (∀ a ∈ 𝒜, a ⊆ ZFSet.omega.{u}) ∧ ∃ e ∈ V, Lists 𝒜 e := by
    zfdef [hl]
  exact h.of_iff fun ρ hρ ↦ ⟨fun ⟨h₁, h₂⟩ ↦ ⟨hρ 0, h₁, h₂⟩, fun h ↦ ⟨h.sub, h.count⟩⟩

/-- **Countable unions.** A countable union of promises is a promise. -/
theorem rows_sUnion (hX : X ∈ V) (hc : IsCountableIn V X) (hr : ∀ 𝒜 ∈ X, Rows V 𝒜) :
    Rows V (ZFSet.sUnion X) := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hR := reals_mem (V := V)
  have hS := sUnion_mem hX
  have hP := prod_mem hw hR
  let W := powersetIn V (ZFSet.prod ZFSet.omega (reals V))
  have hW : W ∈ V := powersetIn_mem hP
  have hl := definable_lists (V := V)
  refine ⟨hS, fun a ha ↦ ?_, ?_⟩
  · obtain ⟨𝒜, h𝒜, ha⟩ := ZFSet.mem_sUnion.mp ha
    exact (hr 𝒜 h𝒜).sub a ha
  obtain ⟨E, hE, hEf, hEs⟩ := exists_selector_of_definable hX hW (P := Lists) hl fun 𝒜 h𝒜 ↦ by
    obtain ⟨e, he, h, h'⟩ := (hr 𝒜 h𝒜).count
    refine ⟨ZFSet.sep (· ∈ e) (ZFSet.prod ZFSet.omega (reals V)), (mem_powersetIn hP).mpr
      ⟨sep_mem_of_definable (by zfdef) hP, ZFSet.sep_subset⟩, fun a ha ↦ ?_,
        fun n hn a ha b hb h₁ h₂ ↦
          h' n hn a ha b hb (ZFSet.mem_sep.mp h₁).2 (ZFSet.mem_sep.mp h₂).2⟩
    obtain ⟨n, hn, hna⟩ := h a ha
    exact ⟨n, hn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hn, mem_reals.mpr ⟨trans (hr 𝒜 h𝒜).mem ha, (hr 𝒜 h𝒜).sub a ha⟩⟩, hna⟩⟩
  obtain ⟨j, hj, hjf, hji⟩ := isCountableIn_prod hX hw hc (hasInjectionIn_of_subset hw fun _ h ↦ h)
  let e := ZFSet.sep (fun z ↦ ∃ m ∈ ZFSet.omega.{u}, ∃ a ∈ reals V, z = ZFSet.pair m a ∧
    ∃ 𝒜 ∈ X, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair 𝒜 n) m ∈ j ∧
      ∃ e ∈ W, ZFSet.pair 𝒜 e ∈ E ∧ a ∈ 𝒜 ∧ ZFSet.pair n a ∈ e) (ZFSet.prod ZFSet.omega (reals V))
  have hei {m a} (h : ZFSet.pair m a ∈ e) : ∃ 𝒜 ∈ X, ∃ n ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair 𝒜 n) m ∈ j ∧ ∃ e ∈ W, ZFSet.pair 𝒜 e ∈ E ∧ a ∈ 𝒜 ∧
        ZFSet.pair n a ∈ e := by
    obtain ⟨-, m', -, a', -, he, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  refine ⟨e, sep_mem_of_definable (by zfdef) hP, fun a ha ↦ ?_, fun m hm a _ b _ h h' ↦ ?_⟩
  · obtain ⟨𝒜, h𝒜, ha⟩ := ZFSet.mem_sUnion.mp ha
    obtain ⟨e', he', -⟩ := hEf.2 _ h𝒜
    have hs := hEs _ h𝒜
    rw [apply_eq_of_mem (isFunction_of_isFunc hEf) he'] at hs
    obtain ⟨n, hn, hna⟩ := hs.1 a ha
    obtain ⟨m, hm, -⟩ := hjf.2 _ (ZFSet.pair_mem_prod.mpr ⟨h𝒜, hn⟩)
    have hmw := (ZFSet.pair_mem_prod.mp (hjf.1 hm)).2
    have haR := mem_reals.mpr ⟨trans (hr 𝒜 h𝒜).mem ha, (hr 𝒜 h𝒜).sub a ha⟩
    exact ⟨m, hmw, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hmw, haR⟩, m, hmw, a, haR, rfl, 𝒜,
      h𝒜, n, hn, hm, e', (ZFSet.pair_mem_prod.mp (hEf.1 he')).2, he', ha, hna⟩⟩
  · obtain ⟨𝒜, h𝒜, n, hn, hm₁, e₁, -, he₁, ha, hna⟩ := hei h
    obtain ⟨𝒜', h𝒜', n', hn', hm₂, e₂, -, he₂, hb, hnb⟩ := hei h'
    have hp := hji _ (ZFSet.pair_mem_prod.mpr ⟨h𝒜, hn⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨h𝒜', hn'⟩) m hm hm₁ hm₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain rfl := (isFunction_of_isFunc hEf).2 _ _ _ he₁ he₂
    have hs := hEs _ h𝒜
    rw [apply_eq_of_mem (isFunction_of_isFunc hEf) he₁] at hs
    exact hs.2 n hn a ha b hb hna hnb

/-- The union of two promises is a promise. -/
theorem Rows.union (h : Rows V 𝒜) (h' : Rows V ℬ) : Rows V (𝒜 ∪ ℬ) := by
  refine rows_sUnion (X := {𝒜, ℬ}) (upair_mem h.mem h'.mem) (isCountableIn_upair h.mem h'.mem) ?_
  intro 𝒞 h𝒞
  rcases ZFSet.mem_pair.mp h𝒞 with rfl | rfl
  exacts [h, h']

/-- An almost disjoint family is a promise. -/
theorem rows_of_thin (h : 𝒜 ∈ V) (hs : ∀ a ∈ 𝒜, a ⊆ ZFSet.omega.{u})
    (ht : ∀ a ∈ 𝒜, ∀ b ∈ 𝒜, a = b ∨ Thin a b) : Rows V 𝒜 := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  exact ⟨h, hs, _, prod_mem hw h, fun a ha ↦ ⟨zfNat 0, zfNat_mem_omega 0,
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 0, ha⟩⟩, fun _ _ a ha b hb _ _ ↦ ht a ha b hb⟩

/-- The empty family is a promise. -/
theorem rows_empty : Rows V (∅ : ZFSet.{u}) :=
  rows_of_thin (empty_mem V) (fun a ha ↦ (ZFSet.notMem_empty a ha).elim)
    fun a ha ↦ (ZFSet.notMem_empty a ha).elim

omit [TransitiveModel V] in
/-- Bounded intersections are finite. -/
theorem Thin.finite {A B : Set ℕ} (h : Thin (st.{u} A) (st B)) : (A ∩ B).Finite := by
  obtain ⟨k, hk, h⟩ := h
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  refine (Set.finite_Iio k).subset fun i ⟨hA, hB⟩ ↦ ?_
  exact zfNat_mem_iff.mp (h _ (en_mem_st.mpr hA) (en_mem_st.mpr hB))

/-- Test sequences for promises. -/
theorem Rows.exists_tests (h : Rows V 𝒜) {P : Set ℕ → Prop} (hP : Positivity P)
    (hPd : DefinablePred V fun ρ ↦ P (rd ℕ (ρ 0))) (hw : ∀ F ⊆ fam 𝒜, F.Finite → P (⋃₀ F)ᶜ) :
    ∃ T : ℕ → Set ℕ, (DefinablePred V fun ρ ↦ de ℕ (ρ 0) ∈ T (de ℕ (ρ 1))) ∧ (∀ j, P (T j)) ∧
      ∀ A ∈ fam 𝒜, ∃ k, ∀ j ≥ k, ¬ P (T j ∩ A) := by
  obtain ⟨e, he, h1, h2⟩ := h.count
  have h𝒜 := h.mem
  let Q (n : ℕ) (A : Set ℕ) : Prop := st A ∈ 𝒜 ∧ ZFSet.pair (zfNat n) (st A) ∈ e
  have hQ : DefinablePred V fun ρ ↦ Q (de ℕ (ρ 0)) (rd ℕ (ρ 1)) := by
    have h3 : DefinablePred V fun ρ ↦ rd ℕ (ρ 0) ⊆ rd ℕ (ρ 3) ∧ rd ℕ (ρ 3) ⊆ rd ℕ (ρ 0) := by rdef
    have h4 : DefinablePred V fun ρ ↦ de ℕ (ρ 0) = de ℕ (ρ 1) := by rdef
    have h5 : DefinablePred V fun ρ ↦ ∃ x ∈ ZFSet.omega.{u}, de ℕ x = de ℕ (ρ 0) ∧ ∃ a ∈ 𝒜,
        (rd ℕ a ⊆ rd ℕ (ρ 1) ∧ rd ℕ (ρ 1) ⊆ rd ℕ a) ∧ ZFSet.pair x a ∈ e := by zfdef [h3, h4]
    refine h5.of_iff fun ρ _ ↦ ⟨?_, fun ⟨h, h'⟩ ↦ ⟨_, zfNat_mem_omega _, nt_zfNat _, _, h, ?_, h'⟩⟩
    · rintro ⟨x, hx, hxn, a, ha, ⟨h, h'⟩, hxa⟩
      have he : st (rd ℕ (ρ 1)) = a := by rw [← h.antisymm h', st_rd (Rows.sub ‹_› a ha)]
      refine ⟨by rwa [he], ?_⟩
      rw [he, ← hxn]
      change ZFSet.pair (en (de ℕ x)) a ∈ e
      rwa [en_de hx]
    · simp
  obtain ⟨T, hT, hTP, hTA⟩ := AlmostDisjointness.exists_tests hP (Q := Q)
    (fun n A B _ _ hA hB hne ↦ ((h2 _ (zfNat_mem_omega n) _ hA.1 _ hB.1 hA.2 hB.2).resolve_left
      fun h ↦ hne (by rw [← rd_st.{u} A, h, rd_st])).finite)
    (fun F hf hF ↦ hw F (fun A hA ↦ (hF A hA).2.choose_spec.1) hf) hPd hQ
  refine ⟨T, hT, hTP, fun A hA ↦ ?_⟩
  obtain ⟨n, hn, hnA⟩ := h1 _ (mem_fam.mp hA)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  exact hTA n A (h.real hA) ⟨hA, hnA⟩

end TopologyByExample.OpenProblems.Resolved.AlmostDisjointness
