/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.PPoint.Recursion
import Mathlib.Data.Finset.Max
import Mathlib.Order.Interval.Finset.Nat

/-!
# Unbounded subsets of `ω₁` in a transitive model

If countably many definable pieces cover an unbounded subset of `ω₁`, one of them is unbounded.
Every unbounded subset of `ω₁` in the model belongs to an ultrafilter in the model all of whose
members are unbounded. The ultrafilter is built by recursion along an enumeration of the subsets
of `ω₁`: a set is chosen if its intersection with any finitely many of the sets chosen before is
unbounded in the given set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem pair_mem_pairSep {R : ZFSet.{u} → ZFSet.{u} → Prop} {A B a b : ZFSet.{u}} :
    ZFSet.pair a b ∈ ZFSet.pairSep R A B ↔ a ∈ A ∧ b ∈ B ∧ R a b := by
  rw [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨x, hx, y, hy, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hx, hy, h⟩
  · exact fun ⟨hx, hy, h⟩ ↦ ⟨a, hx, b, hy, rfl, h⟩

/-- A finite sequence has finite range. -/
theorem finite_ran_of_mem_finSeqs {A s : ZFSet.{u}} (hs : s ∈ finSeqs A) :
    {x | x ∈ ran s}.Finite := by
  obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  refine ((Set.finite_Iio k).image fun i ↦ apply s (zfNat i)).subset fun x hx ↦ ?_
  obtain ⟨i, hi⟩ := mem_ran.mp hx
  have hin := (ZFSet.pair_mem_prod.mp (hf.1 hi)).1
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hin hn)
  exact ⟨j, (zfNat_mem_zfNat_iff j k).mp hin, apply_eq_of_mem (isFunction_of_isFunc hf) hi⟩

/-- Every finite set is the range of a finite sequence. -/
theorem exists_finSeq_ran {A : ZFSet.{u}} (F : Finset ZFSet.{u}) (hF : ∀ x ∈ F, x ∈ A) :
    ∃ s ∈ finSeqs A, ∀ x, x ∈ ran s ↔ x ∈ F := by
  induction F using Finset.cons_induction with
  | empty =>
    refine ⟨∅, mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
      ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩, ?_⟩
    simp [mem_ran]
  | cons a F _ ih =>
    obtain ⟨s, hs, h⟩ := ih fun x hx ↦ hF x (Finset.mem_cons_of_mem hx)
    have ha := hF a (Finset.mem_cons_self _ _)
    refine ⟨consFinSeq a s, consFinSeq_mem_finSeqs ha hs, fun x ↦ ?_⟩
    obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp hs
    have hf' : ZFSet.IsFunc n (ran s) s := ⟨fun p hp ↦ by
      obtain ⟨k, hk, v, _, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hk, mem_ran.mpr ⟨k, hp⟩⟩, hf.2⟩
    rw [Finset.mem_cons, ← h, mem_ran, mem_ran]
    simp only [mem_consFinSeq ⟨n, hn, hf'⟩, ZFSet.pair_inj]
    constructor
    · rintro ⟨i, ⟨-, rfl⟩ | ⟨k, v, hkv, -, rfl⟩⟩
      · exact .inl rfl
      · exact .inr ⟨k, hkv⟩
    · rintro (rfl | ⟨k, hk⟩)
      · exact ⟨_, .inl ⟨rfl, rfl⟩⟩
      · exact ⟨_, .inr ⟨k, x, hk, rfl, rfl⟩⟩

/-- Finitely many terms form a finite sequence. -/
theorem exists_finSeq_isFunc {A : ZFSet.{u}} (m : ℕ) (a : ℕ → ZFSet.{u}) (ha : ∀ i < m, a i ∈ A) :
    ∃ s, ZFSet.IsFunc (zfNat m) A s ∧ ∀ i < m, ZFSet.pair (zfNat i) (a i) ∈ s := by
  induction m generalizing a with
  | zero => exact ⟨∅, ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩, by simp⟩
  | succ m ih =>
    obtain ⟨s, hs, h⟩ := ih (fun i ↦ a (i + 1)) fun i hi ↦ ha _ (by omega)
    obtain ⟨n, _, hn, h1, h0, h2⟩ := consFinSeq_isConsFinSeq (ha 0 (by omega))
      (zfNat_mem_omega m) hs
    obtain rfl : n = zfNat m := (dom_eq_of_isFunc hn).symm.trans (dom_eq_of_isFunc hs)
    refine ⟨_, h1, fun i hi ↦ ?_⟩
    rcases i with _ | i
    · exact h0
    · exact h2 _ ((zfNat_mem_zfNat_iff _ _).mpr (by omega)) _ (ha _ hi) (h i (by omega))

/-- Some member of `J` lies above each countable ordinal of the model. -/
@[expose] def IsCofinalAleph1In (M : Set ZFSet.{u}) [TransitiveModel M] (J : ZFSet.{u}) : Prop :=
  ∀ γ ∈ aleph1In M, ∃ ξ ∈ J, γ ∈ ξ

/-- A larger set is also unbounded. -/
theorem IsCofinalAleph1In.mono {J K : ZFSet.{u}} (h : IsCofinalAleph1In M J) (hJK : J ⊆ K) :
    IsCofinalAleph1In M K := fun γ hγ ↦ let ⟨ξ, hξ, h⟩ := h γ hγ; ⟨ξ, hJK hξ, h⟩

/-- The set of all countable ordinals is unbounded. -/
theorem isCofinalAleph1In_aleph1In : IsCofinalAleph1In M (aleph1In M) := fun γ hγ ↦
  ⟨_, isLimitOrdinal_aleph1In.2.2 γ hγ, ZFSet.mem_insert _ _⟩

/-- Membership is transitive on the countable ordinals. -/
theorem mem_aleph1In_trans {α β γ : ZFSet.{u}} (hγ : γ ∈ aleph1In M) (h1 : α ∈ β) (h2 : β ∈ γ) :
    α ∈ γ := (isOrdinal_aleph1In.mem hγ).isTransitive _ h2 h1

/-- If countably many definable pieces cover an unbounded set, one of them is unbounded. -/
theorem IsCofinalAleph1In.exists_fibre {J C : ZFSet.{u}} (hJ : IsCofinalAleph1In M J) (hJM : J ∈ M)
    (hJs : J ⊆ aleph1In M) (hC : C ∈ M) (hCc : IsCountableIn M C)
    {K : ZFSet.{u} → ZFSet.{u} → Prop} (hK : Definable2 M K) (h : ∀ ξ ∈ J, ∃ k ∈ C, K ξ k) :
    ∃ k ∈ C, IsCofinalAleph1In M (ZFSet.sep (fun ξ ↦ K ξ k) J) := by
  by_contra hno
  have hno' : ∀ k ∈ C, ∃ γ ∈ aleph1In M, ∀ ξ ∈ J, K ξ k → γ ∉ ξ := by
    intro k hk
    by_contra h
    push Not at h
    exact hno ⟨k, hk, fun γ hγ ↦
      let ⟨ξ, hξ, h1, h2⟩ := h γ hγ; ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, h1⟩, h2⟩⟩
  obtain ⟨α, hα, hb⟩ := exists_countable_bound hC hCc
    (R := fun k γ ↦ ∀ ξ ∈ J, K ξ k → γ ∉ ξ)
    ((DefinablePred.ball_const trans hJM ((hK.reindex (fun | 0 => 0 | _ => 1)).imp
      (PureDelta0.mem 2 0).toDefinablePred.not)).of_iff fun _ _ ↦ Iff.rfl) hno'
  obtain ⟨ξ, hξ, hαξ⟩ := hJ α hα
  obtain ⟨k, hk, hKk⟩ := h ξ hξ
  obtain ⟨γ, hγ, hb⟩ := hb k hk
  exact hb ξ hξ hKk (mem_aleph1In_trans (hJs hξ) hγ hαξ)

/-- If finitely many sets cover an unbounded set, one of them is unbounded. -/
theorem IsCofinalAleph1In.exists_of_finite {J : ZFSet.{u}} (hJ : IsCofinalAleph1In M J)
    (hJs : J ⊆ aleph1In M) {ι : Type*} (F : Finset ι) (K : ι → ZFSet.{u})
    (h : ∀ ξ ∈ J, ∃ i ∈ F, ξ ∈ K i) : ∃ i ∈ F, IsCofinalAleph1In M (K i) := by
  by_contra hno
  simp only [IsCofinalAleph1In] at hno
  push Not at hno
  have hmax : ∃ α ∈ aleph1In M, ∀ i ∈ F, ∀ ξ ∈ K i, α ∉ ξ ∨ ξ ∉ J := by
    clear h
    induction F using Finset.cons_induction with
    | empty => exact ⟨_, omega_mem_aleph1In, by simp⟩
    | cons i F _ ih =>
      obtain ⟨α, hα, h1⟩ := ih fun j hj ↦ hno j (Finset.mem_cons_of_mem hj)
      obtain ⟨β, hβ, h2⟩ := hno i (Finset.mem_cons_self _ _)
      have key : ∃ δ ∈ aleph1In M, ∀ ξ ∈ J, δ ∈ ξ → α ∈ ξ ∧ β ∈ ξ := by
        rcases (isOrdinal_aleph1In.mem hα).mem_trichotomous (isOrdinal_aleph1In.mem hβ) with
          h | rfl | h
        · exact ⟨β, hβ, fun ξ hξ hb ↦ ⟨mem_aleph1In_trans (hJs hξ) h hb, hb⟩⟩
        · exact ⟨α, hα, fun ξ _ hb ↦ ⟨hb, hb⟩⟩
        · exact ⟨α, hα, fun ξ hξ hb ↦ ⟨hb, mem_aleph1In_trans (hJs hξ) h hb⟩⟩
      obtain ⟨δ, hδ, key⟩ := key
      refine ⟨δ, hδ, fun j hj ξ hξ ↦ ?_⟩
      by_cases hξJ : ξ ∈ J
      swap
      · exact .inr hξJ
      refine .inl fun hb ↦ ?_
      obtain ⟨ha, hb⟩ := key ξ hξJ hb
      rcases Finset.mem_cons.mp hj with rfl | hj
      · exact h2 ξ hξ hb
      · exact (h1 j hj ξ hξ).elim (fun h ↦ h ha) fun h ↦ h hξJ
  obtain ⟨α, hα, hb⟩ := hmax
  obtain ⟨ξ, hξ, hαξ⟩ := hJ α hα
  obtain ⟨i, hi, hiξ⟩ := h ξ hξ
  exact (hb i hi ξ hiξ).elim (fun h ↦ h hαξ) fun h ↦ h hξ

/-- An ultrafilter in the model on `ω₁` whose members are all unbounded. -/
structure IsUniformUltrafilterIn (M : Set ZFSet.{u}) [TransitiveModel M] (U : ZFSet.{u}) :
    Prop where
  /-- The ultrafilter belongs to the model. -/
  mem : U ∈ M
  /-- It is closed under intersections. -/
  inter : ∀ A ∈ U, ∀ B ∈ U, A ∩ B ∈ U
  /-- It is closed under supersets. -/
  upward : ∀ A ∈ U, ∀ B ∈ M, B ⊆ aleph1In M → A ⊆ B → B ∈ U
  /-- It contains each set of the model or its complement. -/
  ultra : ∀ A ∈ M, A ⊆ aleph1In M → A ∈ U ∨ aleph1In M \ A ∈ U
  /-- Its members are sets of countable ordinals. -/
  subset : ∀ A ∈ U, A ⊆ aleph1In M
  /-- Its members are unbounded. -/
  unbounded : ∀ A ∈ U, IsCofinalAleph1In M A

/-- Finitely many members of an ultrafilter have a common member above any countable ordinal. -/
theorem IsUniformUltrafilterIn.exists_common {U : ZFSet.{u}} (hU : IsUniformUltrafilterIn M U)
    {ι : Type*} (F : Finset ι) (A : ι → ZFSet.{u}) (hA : ∀ i ∈ F, A i ∈ U)
    {γ : ZFSet.{u}} (hγ : γ ∈ aleph1In M) :
    ∃ η ∈ aleph1In M, γ ∈ η ∧ ∀ i ∈ F, η ∈ A i := by
  have h : ∃ B ∈ U, ∀ i ∈ F, B ⊆ A i := by
    induction F using Finset.cons_induction with
    | empty =>
      rcases hU.ultra _ aleph1In_mem (fun _ h ↦ h) with h | h
      · exact ⟨_, h, by simp⟩
      · exact ⟨_, h, by simp⟩
    | cons i F _ ih =>
      obtain ⟨B, hB, h⟩ := ih fun j hj ↦ hA j (Finset.mem_cons_of_mem hj)
      refine ⟨_, hU.inter _ (hA i (Finset.mem_cons_self _ _)) _ hB, fun j hj x hx ↦ ?_⟩
      obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hx
      rcases Finset.mem_cons.mp hj with rfl | hj
      · exact h1
      · exact h j hj h2
  obtain ⟨B, hB, h⟩ := h
  obtain ⟨η, hη, hγη⟩ := hU.unbounded B hB γ hγ
  exact ⟨η, hU.subset B hB hη, hγη, fun i hi ↦ h i hi hη⟩

/-- The set with index `α` meets any finitely many sets chosen before in an unbounded subset
of `J`. -/
private def Good (Fs W J Q f o α r : ZFSet.{u}) : Prop :=
  ∀ s ∈ Fs, (∀ β ∈ ran s, β = α ∨ (β ∈ α ∧ ZFSet.pair β o ∈ r)) →
    ∀ γ ∈ W, ∃ x ∈ J, γ ∈ x ∧ ∀ β ∈ ran s, ∀ A ∈ Q, ZFSet.pair β A ∈ f → x ∈ A

private theorem pureDelta0_good : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Good (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7)) :=
  PureDelta0.ball 0 ((PureDelta0.ball_ran 0 ((PureDelta0.eq 0 8).or
    ((PureDelta0.mem 0 8).and (PureDelta0.pair_mem 0 7 9)))).imp
      (PureDelta0.ball 2 (PureDelta0.bex 4 ((PureDelta0.mem 1 0).and
        (PureDelta0.ball_ran 2 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 9).imp
          (PureDelta0.mem 2 0))))))))

/-- Every unbounded subset of `ω₁` belongs to a uniform ultrafilter in the model. -/
theorem exists_isUniformUltrafilterIn {J : ZFSet.{u}} (hJ : IsCofinalAleph1In M J) (hJM : J ∈ M)
    (hJs : J ⊆ aleph1In M) : ∃ U, IsUniformUltrafilterIn M U ∧ J ∈ U := by
  classical
  have hW : aleph1In M ∈ M := aleph1In_mem
  have hQ := powersetIn_mem hW
  have h2 : zfNat.{u} 2 ∈ M := trans omega_mem (zfNat_mem_omega 2)
  have h1 : zfNat.{u} 1 ∈ M := trans omega_mem (zfNat_mem_omega 1)
  have h02 : zfNat.{u} 0 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have h12 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have h01 : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h ↦ by simpa using zfNat_injective h
  obtain ⟨θ, hθ, hθo, f, hf, hff, hfs⟩ := TransitiveModel.choice hQ
  have hfi := isFunction_of_isFunc hff
  have hFs : finSeqs θ ∈ M := finSeqs_mem_of_mem hθ
  let R (α r y : ZFSet.{u}) := Good (finSeqs θ) (aleph1In M) J (powersetIn M (aleph1In M)) f
    (zfNat 1) α r ↔ y = zfNat 1
  have hR : Definable3 M R := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
        Good (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 0) (ρ 1) ↔ ρ 2 = ρ 8) :=
      (pureDelta0_good.reindex (fun
        | 0 => 3 | 1 => 4 | 2 => 5 | 3 => 6 | 4 => 7 | 5 => 8 | 6 => 0 | _ => 1)).iff
          (PureDelta0.eq 2 8)
    exact (h.toDefinable3 (M := M)
      [finSeqs θ, aleph1In M, J, powersetIn M (aleph1In M), f, zfNat 1]
      (by simp [hFs, hW, hJM, hQ, hf, h1])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨T, hT, hTf, hTs⟩ := exists_recursion_of_definable hθ hθo h2 h02 hR
  have hTi := isFunction_of_isFunc hTf
  have hTR (α : ZFSet.{u}) (hα : α ∈ θ) : Good (finSeqs θ) (aleph1In M) J
      (powersetIn M (aleph1In M)) f (zfNat 1) α (restrict T α) ↔ ZFSet.pair α (zfNat 1) ∈ T := by
    have hp := pair_apply_mem hTi ((dom_eq_of_isFunc hTf).symm ▸ hα)
    refine (hTs α hα ?_).trans ⟨fun h ↦ h ▸ hp, apply_eq_of_mem hTi⟩
    by_cases h : Good (finSeqs θ) (aleph1In M) J (powersetIn M (aleph1In M)) f (zfNat 1) α
      (restrict T α)
    · exact ⟨_, h12, by simp [R, h]⟩
    · exact ⟨_, h02, by simp [R, h, h01]⟩
  -- finitely many chosen sets have unbounded intersection in `J`
  have key (F : Finset ZFSet.{u}) (hF : ∀ β ∈ F, ZFSet.pair β (zfNat 1) ∈ T) :
      ∀ γ ∈ aleph1In M, ∃ x ∈ J, γ ∈ x ∧ ∀ β ∈ F, ∀ A, ZFSet.pair β A ∈ f → x ∈ A := by
    intro γ hγ
    have hFθ (β : ZFSet.{u}) (hβ : β ∈ F) : β ∈ θ := (ZFSet.pair_mem_prod.mp (hTf.1 (hF β hβ))).1
    rcases F.eq_empty_or_nonempty with rfl | hne
    · obtain ⟨x, hx, h⟩ := hJ γ hγ
      exact ⟨x, hx, h, by simp⟩
    obtain ⟨α, hα, hmax⟩ := F.exists_max_image ZFSet.rank hne
    obtain ⟨s, hs, hsr⟩ : ∃ s ∈ finSeqs θ, ∀ x, x ∈ ran s ↔ x ∈ F := exists_finSeq_ran F hFθ
    obtain ⟨x, hx, hγx, h⟩ := (hTR α (hFθ α hα)).mpr (hF α hα) s hs (fun β hβ ↦ by
      have hβF := (hsr β).mp hβ
      rcases (hθo.mem (hFθ β hβF)).mem_trichotomous (hθo.mem (hFθ α hα)) with h | h | h
      · exact .inr ⟨h, mem_restrict.mpr ⟨hF β hβF, β, h, _, rfl⟩⟩
      · exact .inl h
      · exact ((ZFSet.rank_lt_of_mem h).not_ge (hmax β hβF)).elim) γ hγ
    exact ⟨x, hx, hγx, fun β hβ A hA ↦ h β ((hsr β).mpr hβ) A
      (ZFSet.pair_mem_prod.mp (hff.1 hA)).2 hA⟩
  let U := ZFSet.sep (fun A ↦ ∃ β ∈ θ, ZFSet.pair β A ∈ f ∧ ZFSet.pair β (zfNat 1) ∈ T)
    (powersetIn M (aleph1In M))
  have hUm (A : ZFSet.{u}) : A ∈ U ↔ ∃ β, ZFSet.pair β A ∈ f ∧ ZFSet.pair β (zfNat 1) ∈ T := by
    rw [ZFSet.mem_sep]
    exact ⟨fun ⟨_, β, _, h⟩ ↦ ⟨β, h⟩, fun ⟨β, h⟩ ↦
      ⟨(ZFSet.pair_mem_prod.mp (hff.1 h.1)).2, β, (ZFSet.pair_mem_prod.mp (hff.1 h.1)).1, h⟩⟩
  -- finitely many members of `U` have unbounded intersection in `J`
  have keyU (F : Finset ZFSet.{u}) (hF : ∀ A ∈ F, A ∈ U) :
      ∀ γ ∈ aleph1In M, ∃ x ∈ J, γ ∈ x ∧ ∀ A ∈ F, x ∈ A := by
    intro γ hγ
    have hex (A : ZFSet.{u}) : ∃ β, A ∈ F → ZFSet.pair β A ∈ f ∧ ZFSet.pair β (zfNat 1) ∈ T := by
      by_cases hA : A ∈ F
      · obtain ⟨β, h⟩ := (hUm A).mp (hF A hA)
        exact ⟨β, fun _ ↦ h⟩
      · exact ⟨∅, fun h ↦ (hA h).elim⟩
    choose b hb using hex
    obtain ⟨x, hx, hγx, h⟩ := key (F.image b) (fun β hβ ↦ by
      obtain ⟨A, hA, rfl⟩ := Finset.mem_image.mp hβ
      exact (hb A hA).2) γ hγ
    exact ⟨x, hx, hγx, fun A hA ↦ h _ (Finset.mem_image_of_mem b hA) A (hb A hA).1⟩
  have hU : U ∈ M := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ β ∈ ρ 1, ZFSet.pair β (ρ 0) ∈ ρ 2 ∧
        ZFSet.pair β (ρ 4) ∈ ρ 3) :=
      PureDelta0.bex 1 ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 5 4))
    exact sep_mem_of_definable ((h.toDefinable1 (M := M) [θ, f, T, zfNat 1]
      (by simp [hθ, hf, hT, h1])).of_iff fun _ _ ↦ Iff.rfl) hQ
  have hultra (A : ZFSet.{u}) (hA : A ∈ M) (hAs : A ⊆ aleph1In M) :
      A ∈ U ∨ aleph1In M \ A ∈ U := by
    by_contra hno
    push Not at hno
    -- a set which is not chosen is almost disjoint from a finite intersection of chosen sets
    have hbad (B : ZFSet.{u}) (hB : B ∈ M) (hBs : B ⊆ aleph1In M) (hBU : B ∉ U) :
        ∃ F : Finset ZFSet.{u}, (∀ β ∈ F, ZFSet.pair β (zfNat 1) ∈ T) ∧ ∃ γ ∈ aleph1In M,
          ∀ x ∈ J, γ ∈ x → (∀ β ∈ F, ∀ A, ZFSet.pair β A ∈ f → x ∈ A) → x ∉ B := by
      obtain ⟨α, hα, hαB⟩ := hfs B ((mem_powersetIn hW).mpr ⟨hB, hBs⟩)
      have hn : ZFSet.pair α (zfNat 1) ∉ T := fun h ↦ hBU ((hUm B).mpr ⟨α, hαB, h⟩)
      rw [← hTR α hα] at hn
      simp only [Good] at hn
      push Not at hn
      obtain ⟨s, hs, hsr, γ, hγ, h⟩ := hn
      have hfin : {β | β ∈ ran s}.Finite := finite_ran_of_mem_finSeqs hs
      refine ⟨hfin.toFinset.filter (· ≠ α), fun β hβ ↦ ?_, γ, hγ, fun x hx hγx hx' hxB ↦ ?_⟩
      · obtain ⟨hβ, hne⟩ := Finset.mem_filter.mp hβ
        exact (mem_restrict.mp ((hsr β (by simpa using hβ)).resolve_left hne).2).1
      · obtain ⟨β, hβ, A, hA, hβA, hxA⟩ := h x hx hγx
        by_cases he : β = α
        · subst he
          exact hxA (hfi.2 _ _ _ hαB hβA ▸ hxB)
        · exact hxA (hx' β (Finset.mem_filter.mpr ⟨by simpa using hβ, he⟩) A hβA)
    obtain ⟨F, hF, γ, hγ, h⟩ := hbad A hA hAs hno.1
    obtain ⟨F', hF', γ', hγ', h'⟩ := hbad _ (sdiff_mem hW hA)
      (fun x hx ↦ (ZFSet.mem_sdiff.mp hx).1) hno.2
    obtain ⟨δ, hδ, hb⟩ : ∃ δ ∈ aleph1In M, ∀ x ∈ J, δ ∈ x → γ ∈ x ∧ γ' ∈ x := by
      rcases (isOrdinal_aleph1In.mem hγ).mem_trichotomous (isOrdinal_aleph1In.mem hγ') with
        h | rfl | h
      · exact ⟨γ', hγ', fun x hx hb ↦ ⟨mem_aleph1In_trans (hJs hx) h hb, hb⟩⟩
      · exact ⟨γ, hγ, fun x _ hb ↦ ⟨hb, hb⟩⟩
      · exact ⟨γ, hγ, fun x hx hb ↦ ⟨hb, mem_aleph1In_trans (hJs hx) h hb⟩⟩
    obtain ⟨x, hx, hδx, hxF⟩ := key (F ∪ F') (fun β hβ ↦
      (Finset.mem_union.mp hβ).elim (hF β) (hF' β)) δ hδ
    have h1 := h x hx (hb x hx hδx).1 fun β hβ ↦ hxF β (Finset.mem_union_left _ hβ)
    have h2 := h' x hx (hb x hx hδx).2 fun β hβ ↦ hxF β (Finset.mem_union_right _ hβ)
    exact h2 (ZFSet.mem_sdiff.mpr ⟨hJs hx, h1⟩)
  have hsub (A : ZFSet.{u}) (hA : A ∈ U) : A ∈ M ∧ A ⊆ aleph1In M :=
    (mem_powersetIn hW).mp (ZFSet.mem_sep.mp hA).1
  have hup (A : ZFSet.{u}) (hA : A ∈ U) (B : ZFSet.{u}) (hB : B ∈ M) (hBs : B ⊆ aleph1In M)
      (hAB : A ⊆ B) : B ∈ U := by
    refine (hultra B hB hBs).resolve_right fun h ↦ ?_
    obtain ⟨x, -, -, hx⟩ := keyU {A, aleph1In M \ B} (by simp [hA, h]) _ omega_mem_aleph1In
    exact (ZFSet.mem_sdiff.mp (hx (aleph1In M \ B) (by simp))).2 (hAB (hx A (by simp)))
  refine ⟨U, ⟨hU, fun A hA B hB ↦ ?_, hup, hultra, fun A hA ↦ (hsub A hA).2, fun A hA γ hγ ↦ ?_⟩,
    ?_⟩
  · refine (hultra (A ∩ B) (inter_mem (hsub A hA).1 (hsub B hB).1)
      (fun x hx ↦ (hsub A hA).2 (ZFSet.mem_inter.mp hx).1)).resolve_right fun h ↦ ?_
    obtain ⟨x, -, -, hx⟩ := keyU {A, B, aleph1In M \ (A ∩ B)} (by simp [hA, hB, h]) _
      omega_mem_aleph1In
    exact (ZFSet.mem_sdiff.mp (hx (aleph1In M \ (A ∩ B)) (by simp))).2
      (ZFSet.mem_inter.mpr ⟨hx A (by simp), hx B (by simp)⟩)
  · obtain ⟨x, hx, hγx, h⟩ := keyU {A} (by simpa using hA) γ hγ
    exact ⟨x, h A (by simp), hγx⟩
  · refine (hultra J hJM hJs).resolve_right fun h ↦ ?_
    obtain ⟨x, hx, -, h⟩ := keyU {aleph1In M \ J} (by simpa using h) _ omega_mem_aleph1In
    exact (ZFSet.mem_sdiff.mp (h (aleph1In M \ J) (by simp))).2 hx

end TopologyByExample.Forcing
