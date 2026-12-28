/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ChainPoset
import TopologyByExample.Forcing.Cohen.CCC
import TopologyByExample.Forcing.Cohen.Poset
public import TopologyByExample.Forcing.Names.Valuation
public import TopologyByExample.Forcing.Poset.Generic
public import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Square.Bound

/-!
# Generic increasing sequences modulo finite sets

The poset of finite conditions from `ChainPoset` has the countable chain condition, since its
antichains are antichains of Cohen forcing. The rows of a generic filter form a sequence of subsets
of `ω`, indexed by the ordinal `κ`, that increases strictly modulo finite sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LongChain

open TransitiveModel

/-- The set `X` codes a sequence of subsets of `ω`, indexed by `κ`, that increases strictly modulo
finite sets. -/
def IsChainOn (κ X : ZFSet.{u}) : Prop :=
  ∀ α ∈ κ, ∀ β ∈ α, (∃ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, m ∉ n → ZFSet.pair β m ∈ X →
    ZFSet.pair α m ∈ X) ∧
      ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, m ∉ n ∧ ZFSet.pair α m ∈ X ∧ ZFSet.pair β m ∉ X

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ p q r α β : ZFSet.{u}} {k l m : ℕ}

theorem mem_order (hκ : κ ∈ M) : ZFSet.pair p q ∈ order M κ hκ ↔
    p ∈ conds M κ hκ ∧ q ∈ conds M κ hκ ∧ CLe κ p q := by
  rw [order, ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨-, p', hp, q', hq, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hp, hq, h⟩
  · exact fun ⟨hp, hq, h⟩ ↦ ⟨⟨hp, hq⟩, p, hp, q, hq, rfl, h⟩

theorem exists_one (hκ : κ ∈ M) : ∃ p ∈ conds M κ hκ, IsCond κ p 0 := by
  obtain ⟨p, hp, h, -⟩ := exists_cond (hκ := hκ) Set.finite_empty (fun _ h ↦ h.elim) 0
    fun _ _ ↦ False
  exact ⟨p, hp, h⟩

/-- The poset of finite conditions. -/
noncomputable def poset (hκ : κ ∈ M) (ho : κ.IsOrdinal) : ForcingPoset M where
  P := conds M κ hκ
  le := order M κ hκ
  one := (exists_one hκ).choose
  P_mem := conds_mem hκ
  le_mem := order_mem hκ
  one_mem := trans (conds_mem hκ) (exists_one hκ).choose_spec.1
  one_mem_P := (exists_one hκ).choose_spec.1
  le_subset := ZFSet.sep_subset
  le_refl _ hp := (mem_order hκ).mpr ⟨hp, hp, .refl⟩
  le_trans _ _ _ h h' := by
    rw [mem_order hκ] at h h' ⊢
    exact ⟨h.1, h'.2.1, h.2.2.trans ho (isFunction_of_mem h.1) h'.2.2⟩
  le_one p hp := by
    have h := (exists_one hκ).choose_spec
    have hd (α : ZFSet.{u}) (hα : α ∈ κ) (m : ℕ) : ¬D (exists_one hκ).choose α m :=
      fun h' ↦ absurd (h.2.lt α hα m h') (Nat.not_lt_zero _)
    exact (mem_order hκ).mpr ⟨hp, h.1,
      fun α hα m ↦ ⟨fun h' ↦ (hd α hα m (.inl h')).elim, fun h' ↦ (hd α hα m (.inr h')).elim⟩,
      fun α hα _ _ _ _ h₂ ↦ (hd α hα 0 h₂).elim⟩

variable {hκ : κ ∈ M} {ho : κ.IsOrdinal}

theorem le_iff : (poset hκ ho).Le p q ↔ p ∈ conds M κ hκ ∧ q ∈ conds M κ hκ ∧ CLe κ p q :=
  mem_order hκ

/-- The poset has the countable chain condition. -/
theorem hasCCC : HasCCC M (poset hκ ho) := by
  intro A hA hanti
  refine cohenPoset_hasCCC (insert_mem hκ hκ) A hA ⟨fun p hp ↦
    ((mem_conds hκ).mp (hanti.1 hp)).1, fun p hp q hq hne ⟨r, hr, hrp, hrq⟩ ↦
      hanti.2 p hp q hq hne ?_⟩
  have hpr := ((cohenPoset_le_iff _).mp hrp).2.2
  have hqr := ((cohenPoset_le_iff _).mp hrq).2.2
  obtain ⟨hpC, k, hk⟩ := (mem_conds hκ).mp (hanti.1 hp)
  obtain ⟨hqC, l, hl⟩ := (mem_conds hκ).mp (hanti.1 hq)
  obtain ⟨hpM, hps, -, -⟩ := (mem_cohenPoset_P _).mp hpC
  obtain ⟨hqM, hqs, -, -⟩ := (mem_cohenPoset_P _).mp hqC
  obtain ⟨hrM, hrs, hrf, hrF⟩ := (mem_cohenPoset_P _).mp hr
  have hsub : p ∪ q ⊆ r := fun _ h ↦ (ZFSet.mem_union.mp h).elim (@hpr _) (@hqr _)
  have hf : IsFunction (p ∪ q) :=
    ⟨fun z hz ↦ hrf.1 z (hsub hz), fun a b c h h' ↦ hrf.2 a b c (hsub h) (hsub h')⟩
  obtain rfl := IsCond.eq_of_union hf hk hl
  have hM : p ∪ q ∈ M := union_mem hpM hqM
  have hmem : p ∪ q ∈ conds M κ hκ := (mem_conds hκ).mpr ⟨(mem_cohenPoset_P _).mpr
    ⟨hM, fun _ h ↦ hrs (hsub h), hf, isFiniteIn_of_subset (dom_mem hM) (dom_mem hrM)
      (fun x hx ↦ by
        obtain ⟨y, hy⟩ := mem_dom.mp hx
        exact mem_dom.mpr ⟨y, hsub hy⟩) hrF⟩, k, hk.union hl⟩
  exact ⟨p ∪ q, hmem, le_iff.mpr ⟨hmem, hanti.1 hp, .union_left ho hk hl⟩,
    le_iff.mpr ⟨hmem, hanti.1 hq, .union_right ho hk hl⟩⟩

/-- Every condition has an extension with a new place at which the row `β` has the value `0` and
the row `α` has the value `1`. -/
theorem exists_ext (hp : p ∈ conds M κ hκ) (hα : α ∈ κ) (hβ : β ∈ α) (n : ℕ) (ho : κ.IsOrdinal) :
    ∃ q ∈ conds M κ hκ, CLe κ q p ∧ ∃ m ≥ n, V q β m 0 ∧ V q α m 1 := by
  obtain ⟨hpC, k, hk⟩ := (mem_conds hκ).mp hp
  have hpf := isFunction_of_mem hp
  have hβκ : β ∈ κ := ho.isTransitive.mem_trans hβ hα
  let F₀ : Set ZFSet.{u} := {ξ | ξ ∈ κ ∧ D p ξ 0}
  have hF₀ : F₀.Finite := by
    refine (finite_dom (IsFiniteIn.finite ((mem_cohenPoset_P _).mp hpC).2.2.2)).subset ?_
    rintro ξ ⟨-, h | h⟩ <;> exact mem_dom.mpr ⟨_, mem_dom.mpr ⟨_, h⟩⟩
  let N := max k n
  obtain ⟨q, hq, -, hv⟩ := exists_cond (hκ := hκ) (F := F₀ ∪ {β, α})
    (hF₀.union ((Set.finite_singleton α).insert β)) (by
      rintro ξ (h | rfl | rfl)
      · exact h.1
      · exact hβκ
      · exact hα) (N + 1) fun ξ m ↦ m < k ∧ V p ξ m 1 ∨ m = N ∧ ξ ∉ α
  have hkN : k ≤ N := le_max_left _ _
  have hrow {ξ : ZFSet.{u}} (hξ : ξ ∈ κ) {m : ℕ} (h : D p ξ m) :
      ξ ∈ F₀ ∪ {β, α} ∧ m < k ∧ m < N + 1 := by
    have hm := hk.lt ξ hξ m h
    exact ⟨.inl ⟨hξ, hk.row ξ hξ m h 0 (by omega)⟩, hm, by omega⟩
  refine ⟨q, hq, ⟨fun ξ hξ m ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩, fun ξ hξ η hη m h₁ h₂ h₃ h₄ ↦ ?_⟩,
    N, le_max_right _ _, ?_, ?_⟩
  · obtain ⟨h₁, h₂, h₃⟩ := hrow hξ (.inl h)
    refine ((hv ξ hξ m).2).mpr ⟨h₁, h₃, ?_⟩
    rintro (⟨-, h'⟩ | ⟨h', -⟩)
    · exact val_unique hpf h h'
    · omega
  · obtain ⟨h₁, h₂, h₃⟩ := hrow hξ (.inr h)
    exact ((hv ξ hξ m).1).mpr ⟨h₁, h₃, .inl ⟨h₂, h⟩⟩
  · have hηκ : η ∈ κ := ho.isTransitive.mem_trans hη hξ
    obtain ⟨-, h₅, h₆⟩ := ((hv η hηκ m).1).mp h₃
    refine ((hv ξ hξ m).1).mpr ⟨.inl ⟨hξ, h₂⟩, h₅, ?_⟩
    rcases h₆ with ⟨h₆, -⟩ | ⟨h₆, h₇⟩
    · exact (h₄ (hk.row η hηκ 0 h₁ m h₆)).elim
    · exact .inr ⟨h₆, fun h ↦ h₇ ((ho.mem hα).isTransitive.mem_trans hη h)⟩
  · refine ((hv β hβκ N).2).mpr ⟨.inr (.inl rfl), Nat.lt_succ_self _, ?_⟩
    rintro (⟨h, -⟩ | ⟨-, h⟩)
    · omega
    · exact h hβ
  · exact ((hv α hα N).1).mpr ⟨.inr (.inr rfl), Nat.lt_succ_self _,
      .inr ⟨rfl, ZFSet.mem_irrefl _⟩⟩

theorem exists_mem_generic {G : Set ZFSet.{u}} (hG : IsGeneric (poset hκ ho) G) (hα : α ∈ κ)
    (hβ : β ∈ α) (n : ℕ) : ∃ p ∈ G, ∃ m ≥ n, V p β m 0 ∧ V p α m 1 := by
  have hαM : α ∈ M := trans hκ hα
  have hβM : β ∈ M := trans hαM hβ
  let E := ZFSet.sep (fun p ↦ ∃ m ≥ n, V p β m 0 ∧ V p α m 1) (conds M κ hκ)
  have hE : E ∈ M := by
    have h₀ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ m ∈ ρ 1, m ∉ ρ 2 ∧
        ZFSet.pair (ZFSet.pair (ρ 3) m) (ρ 5) ∈ ρ 0 ∧
          ZFSet.pair (ZFSet.pair (ρ 4) m) (ρ 6) ∈ ρ 0) :=
      .bex 1 ((PureDelta0.mem 0 3).not.and ((rnd_pureDelta0_pairPairMem 4 0 6 1).and
        (rnd_pureDelta0_pairPairMem 5 0 7 1)))
    have hn (n : ℕ) : zfNat.{u} n ∈ M := trans omega_mem (zfNat_mem_omega n)
    have h₁ := h₀.toDefinable1 (M := M) [ZFSet.omega, zfNat n, β, α, zfNat 0, zfNat 1] (by
      simp [hαM, hβM, omega_mem, hn])
    refine sep_mem_of_definable (h₁.of_iff fun ρ _ ↦ ?_) (conds_mem hκ)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      exists_mem_omega, zfNat_mem_iff, not_lt, V]
  obtain ⟨p, hp, hpE⟩ := hG.meets_dense E hE fun p hp ↦ by
    obtain ⟨q, hq, hqp, h⟩ := exists_ext hp hα hβ n ho
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, h⟩, le_iff.mpr ⟨hq, hp, hqp⟩⟩
  exact ⟨p, hp, (ZFSet.mem_sep.mp hpE).2⟩

/-- The rows of a generic filter increase strictly modulo finite sets. -/
theorem exists_isChainOn (M : CTM.{u}) {κ : ZFSet.{u}} {hκ : κ ∈ M.carrier} {ho : κ.IsOrdinal}
    {G : Set ZFSet.{u}} (hG : IsGeneric (poset hκ ho) G) :
    ∃ X ∈ (M.extend (poset hκ ho) hG).carrier, IsChainOn κ X := by
  let P := poset hκ ho
  let N := (M.extend P hG).carrier
  have hN : TransitiveModel N := (M.extend P hG).model
  have hsub : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hF : genericSet P G ∈ N := genericSet_mem_genericExtension P hG.toIsFilter
  let X := ZFSet.sep (fun z ↦ ∃ p ∈ genericSet P G, ZFSet.pair z (zfNat 1) ∈ p)
    (ZFSet.prod κ ZFSet.omega)
  have hX : X ∈ N := by
    have h₀ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ p ∈ ρ 1, ZFSet.pair (ρ 0) (ρ 2) ∈ p) :=
      .bex 1 (.pair_mem 1 3 0)
    have h₁ := h₀.toDefinable1 (M := N) [genericSet P G, zfNat 1] (by
      simp [hF, trans (M := N) omega_mem (zfNat_mem_omega 1)])
    exact sep_mem_of_definable (h₁.of_iff fun ρ _ ↦ by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (prod_mem (hsub hκ) omega_mem)
  have hmem {α : ZFSet.{u}} (hα : α ∈ κ) {m : ℕ} :
      ZFSet.pair α (zfNat m) ∈ X ↔ ∃ p ∈ G, V p α m 1 := by
    simp only [X, ZFSet.mem_sep, ZFSet.pair_mem_prod, hα, zfNat_mem_omega, true_and]
    exact exists_congr fun p ↦ and_congr_left' (mem_genericSet hG.subset)
  refine ⟨X, hX, fun α hα β hβ ↦ ?_⟩
  have hβκ : β ∈ κ := ho.isTransitive.mem_trans hβ hα
  simp only [exists_mem_omega, forall_mem_omega, zfNat_mem_iff, not_lt, hmem hα, hmem hβκ]
  constructor
  · obtain ⟨p, hp, m, -, h₀, h₁⟩ := exists_mem_generic hG hα hβ 0
    obtain ⟨-, k, hk⟩ := (mem_conds hκ).mp (hG.subset hp)
    have hm := hk.lt α hα m (.inr h₁)
    have hd₀ := hk.row β hβκ m (.inl h₀) 0 (by omega)
    have hd₁ := hk.row α hα m (.inr h₁) 0 (by omega)
    refine ⟨k, fun n hn ⟨q, hq, hv⟩ ↦ ?_⟩
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
    exact ⟨r, hr, (le_iff.mp hrp).2.2.mono α hα β hβ n hd₀ hd₁
      (((le_iff.mp hrq).2.2.sub β hβκ n).2 hv) fun h ↦ by
        have := hk.lt β hβκ n h
        omega⟩
  · intro n
    obtain ⟨p, hp, m, hm, h₀, h₁⟩ := exists_mem_generic hG hα hβ n
    refine ⟨m, hm, ⟨p, hp, h₁⟩, fun ⟨q, hq, hv⟩ ↦ ?_⟩
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
    exact val_unique (isFunction_of_mem (hG.subset hr)) (((le_iff.mp hrp).2.2.sub β hβκ m).1 h₀)
      (((le_iff.mp hrq).2.2.sub β hβκ m).2 hv)

end TopologyByExample.Forcing.LongChain
