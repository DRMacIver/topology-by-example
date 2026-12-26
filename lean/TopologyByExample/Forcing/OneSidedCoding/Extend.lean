/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OneSidedCoding.Coding
public import TopologyByExample.Forcing.BoundedQSet.Fusion

/-!
# Extending conditions of the one-sided coding

Conditions of the one-sided coding can be changed at finitely many places, and can be extended to be
defined almost everywhere on a given set of the almost disjoint family. If a set of conditions is
dense and open, then every condition which is not defined on a finite set `F` has an extension which
is not defined on `F` either, such that all further extensions defined on `F` belong to the set. The
proofs follow `BoundedQSet/Extend.lean`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OneSidedCoding

open TransitiveModel PartitionForcing
open BoundedQSet (Ev ev_iff Has Free IsCode IsTower tree has_tree tree_mem Has.mono Free.mono
  subset_of_has definable_has definable_free one_ne_empty not_free)

/-- The data for the coding: a tower, an almost disjoint family and a set to be coded. -/
structure Setting (V : Set ZFSet.{u}) [TransitiveModel V] (B A e Y : ZFSet.{u}) : Prop
    extends BoundedQSet.Setting V B A e Y

/-- The coding conditions. -/
abbrev Cnd (V : Set ZFSet.{u}) [TransitiveModel V] (B A e Y : ZFSet.{u}) : ZFSet.{u} :=
  codeP V (aleph1In V) B A e Y

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B A e Y p q r F w k b l : ZFSet.{u}}

namespace Setting

variable (S : Setting V B A e Y)

include S

/-- The set of conditions belongs to the model. -/
theorem memC : Cnd V B A e Y ∈ V := codeP_mem aleph1In_mem S.memB S.memA S.meme S.memY

/-- The conditions are the coding sets. -/
theorem mem_iff : p ∈ Cnd V B A e Y ↔ p ∈ V ∧ IsCoding (aleph1In V) B A e (· ∈ Y) p := by
  refine mem_codeP.trans (and_congr_right fun _ ↦ ⟨?_, fun h ↦ .inr ⟨⟨S.code, S.tower⟩, h⟩⟩)
  rintro (rfl | h)
  · have hf {k b} : ¬Has e rndBinSeqs.{u} k b := fun ⟨_, hs, _, h⟩ ↦ h hs
    have h0 : (∅ : ZFSet.{u}) ∈ ZFSet.omega := ZFSet.omega_zero
    refine ⟨fun _ h ↦ h, fun s hs h ↦ (h hs).elim, fun _ _ h ↦ hf h.1,
      ⟨∅, omega_subset_alephNatIn 1 h0, ∅, h0, fun _ _ _ _ _ _ ↦ hf⟩,
      fun i hi ↦ ⟨fun _ ↦ ⟨∅, h0, fun _ _ _ _ ↦ hf⟩, fun _ m hm ↦ ?_⟩⟩
    obtain ⟨k, hk, hmk, h⟩ := S.tower.2.2.2.1 i hi m hm
    exact ⟨k, hk, hmk, h, hf⟩
  · exact h.2

/-- A condition does not have two values at the same place. -/
theorem single (hp : p ∈ Cnd V B A e Y) (hk : k ∈ ZFSet.omega) (h₀ : Has e p k ∅)
    (h₁ : Has e p k (zfNat 1)) : False := (S.mem_iff.mp hp).2.2.2.1 k hk ⟨h₀, h₁⟩

/-- Extension of conditions in terms of values. -/
theorem subset (hq : q ∈ Cnd V B A e Y) (hp : p ∈ Cnd V B A e Y)
    (h : ∀ k ∈ ZFSet.omega, ∀ b ∈ zfNat.{u} 2, Has e p k b → Has e q k b) : q ⊆ p :=
  subset_of_has (S.mem_iff.mp hq).2.1 (S.mem_iff.mp hp).2.2.1 S.code h

/-- Some set of the tower is almost disjoint from the domain of a condition. -/
theorem exists_free (hp : p ∈ Cnd V B A e Y) : ∃ i ∈ aleph1In V,
    ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair i (zfNat k) ∈ B → Free e p (zfNat k) :=
  let ⟨i, hi, h⟩ := (S.mem_iff.mp hp).2.2.2.2.1
  ⟨i, hi, ev_iff.mp h⟩

/-- A condition has few ones on a set with index in `Y`. -/
theorem no_ones (hp : p ∈ Cnd V B A e Y) (hl : l ∈ aleph1In V) (hy : l ∈ Y) :
    ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair l (zfNat k) ∈ A → ¬Has e p (zfNat k) (zfNat 1) :=
  ev_iff.mp (((S.mem_iff.mp hp).2.2.2.2.2 l hl).1 hy)

/-- A condition leaves out many zeros on a set with index outside `Y`. -/
theorem not_zeros (hp : p ∈ Cnd V B A e Y) (hl : l ∈ aleph1In V) (hy : l ∉ Y) :
    ∃ᶠ k : ℕ in Filter.atTop, ZFSet.pair l (zfNat k) ∈ A ∧ ¬Has e p (zfNat k) ∅ :=
  fr_iff.mp (((S.mem_iff.mp hp).2.2.2.2.2 l hl).2 hy)

/-- Changing a condition at finitely many places gives a condition. -/
theorem modify {h : ZFSet.{u} → ZFSet.{u} → Prop} (hp : p ∈ Cnd V B A e Y) (hh : Definable2 V h)
    (h1 : ∀ k ∈ ZFSet.omega, ¬(h k ∅ ∧ h k (zfNat 1)))
    (h2 : ∀ᶠ k : ℕ in Filter.atTop, ∀ b ∈ zfNat.{u} 2, h (zfNat k) b → Has e p (zfNat k) b) :
    tree e h ∈ Cnd V B A e Y := by
  obtain ⟨i, hi, h3⟩ := S.exists_free hp
  refine S.mem_iff.mpr ⟨tree_mem S.meme hh, isCoding_tree S.code h1 ⟨i, hi, ?_⟩
    (fun j hj hy ↦ ?_) fun j hj hy ↦ ?_⟩
  · filter_upwards [h3, h2] with k h₁ h₂ hkB b hb hhb
    exact h₁ hkB b hb (h₂ b hb hhb)
  · filter_upwards [S.no_ones hp hj hy, h2] with k h₁ h₂ hkA hh
    exact h₁ hkA (h₂ _ zfNat_one_mem_two hh)
  · exact ((S.not_zeros hp hj hy).and_eventually h2).mono fun k ⟨⟨h₁, h₂⟩, h₃⟩ ↦
      ⟨h₁, fun hh ↦ h₂ (h₃ _ empty_mem_zfNat_two hh)⟩

/-- A condition can be filled, except on `F`, with the values of a set below a given number. -/
theorem exists_fill (hp : p ∈ Cnd V B A e Y) (hF : F ∈ V) (hw : w ∈ V) (m : ℕ) :
    ∃ q ∈ Cnd V B A e Y, q ⊆ p ∧
      (∀ k, k ∈ F ∨ k ∉ zfNat m → Free e p k → k ∈ ZFSet.omega → Free e q k) ∧
      ∀ k ∈ zfNat.{u} m, k ∉ F → Free e p k →
        (k ∈ w → Has e q k (zfNat 1)) ∧ (k ∉ w → Has e q k ∅) := by
  have hpV := trans S.memC hp
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have hmV : zfNat.{u} m ∈ V := trans omega_mem (zfNat_mem_omega m)
  have hhas := definable_has S.meme
  have hfr := definable_free S.meme
  let h k b := Has e p k b ∨ (k ∈ zfNat.{u} m ∧ k ∉ F ∧ Free e p k ∧
    ((k ∈ w ∧ b = zfNat 1) ∨ (k ∉ w ∧ b = ∅)))
  have hh : Definable2 V h := by unfold h; zfdef [hhas, hfr]
  have hq : tree e h ∈ Cnd V B A e Y := by
    refine S.modify hp hh (fun k hk ⟨h₀, h₁⟩ ↦ ?_) ?_
    · rcases h₀ with h₀ | ⟨-, -, hf, ⟨-, h₀⟩ | ⟨h₀, -⟩⟩
      · rcases h₁ with h₁ | ⟨-, -, hf, -⟩
        · exact S.single hp hk h₀ h₁
        · exact hf _ empty_mem_zfNat_two h₀
      · exact one_ne_empty h₀.symm
      · rcases h₁ with h₁ | ⟨-, -, -, ⟨h₁, -⟩ | ⟨-, h₁⟩⟩
        · exact hf _ zfNat_one_mem_two h₁
        · exact h₀ h₁
        · exact one_ne_empty h₁
    · filter_upwards [Filter.eventually_ge_atTop m] with k hk b _ hb
      refine hb.resolve_right fun hb ↦ ?_
      exact absurd (zfNat_mem_iff.mp hb.1) (not_lt.mpr hk)
  refine ⟨_, hq, S.subset hq hp fun k hk b hb hh ↦ (has_tree S.code hk hb).mpr (.inl hh),
    fun k hkF hf hk b hb hh ↦ ?_, fun k hk hkF hf ↦ ?_⟩
  · rcases (has_tree S.code hk hb).mp hh with hh | ⟨hm, hn, -⟩
    · exact hf b hb hh
    · exact hkF.elim hn fun h ↦ h hm
  · obtain ⟨k, -, rfl⟩ := mem_zfNat_nat_iff.mp hk
    have hkω := zfNat_mem_omega.{u} k
    exact ⟨fun h ↦ (has_tree S.code hkω zfNat_one_mem_two).mpr (.inr ⟨hk, hkF, hf, .inl ⟨h, rfl⟩⟩),
      fun h ↦ (has_tree S.code hkω empty_mem_zfNat_two).mpr (.inr ⟨hk, hkF, hf, .inr ⟨h, rfl⟩⟩)⟩

/-- A condition can be extended to be defined almost everywhere on a given member of the almost
disjoint family. New values are needed only on this member and outside a given finite set. -/
theorem exists_decide (hp : p ∈ Cnd V B A e Y) (hF : F ∈ V) (hl : l ∈ aleph1In V) {m : ℕ}
    (hFm : F ⊆ zfNat m) :
    ∃ q ∈ Cnd V B A e Y, q ⊆ p ∧
      (∀ k ∈ ZFSet.omega, (ZFSet.pair l k ∈ A → k ∈ F) → Free e p k → Free e q k) ∧
      ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair l (zfNat k) ∈ A → ¬Free e q (zfNat k) := by
  have hpV := trans S.memC hp
  have hlV := trans aleph1In_mem hl
  have hA := S.memA
  have hY := S.memY
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have hhas := definable_has S.meme
  have hfr := definable_free S.meme
  let h k b := Has e p k b ∨ (ZFSet.pair l k ∈ A ∧ k ∉ F ∧ Free e p k ∧
    ((l ∉ Y ∧ b = zfNat 1) ∨ (l ∈ Y ∧ b = ∅)))
  have hh : Definable2 V h := by unfold h; zfdef [hhas, hfr]
  have hls : insert l l ∈ aleph1In V := isLimitOrdinal_aleph1In.2.2 l hl
  have ho := isOrdinal_aleph1In (M := V)
  obtain ⟨i, hi, h3⟩ := S.exists_free hp
  obtain ⟨j, hj, hij, hlj⟩ : ∃ j ∈ aleph1In V, (i = j ∨ i ∈ j) ∧ l ∈ j := by
    rcases (ho.mem hls).mem_trichotomous (ho.mem hi) with h | h | h
    · exact ⟨i, hi, .inl rfl, (ho.mem hi).isTransitive _ h (ZFSet.mem_insert l l)⟩
    · exact ⟨i, hi, .inl rfl, h ▸ ZFSet.mem_insert l l⟩
    · exact ⟨_, hls, .inr h, ZFSet.mem_insert l l⟩
  have hq : tree e h ∈ Cnd V B A e Y := by
    refine S.mem_iff.mpr ⟨tree_mem S.meme hh, isCoding_tree S.code (fun k hk ⟨h₀, h₁⟩ ↦ ?_)
      ⟨j, hj, ?_⟩ (fun i hi hy ↦ ?_) fun i hi hy ↦ ?_⟩
    · rcases h₀ with h₀ | ⟨-, -, hf, ⟨-, h₀⟩ | ⟨h₀, -⟩⟩
      · rcases h₁ with h₁ | ⟨-, -, hf, -⟩
        · exact S.single hp hk h₀ h₁
        · exact hf _ empty_mem_zfNat_two h₀
      · exact one_ne_empty h₀.symm
      · rcases h₁ with h₁ | ⟨-, -, -, ⟨h₁, -⟩ | ⟨-, h₁⟩⟩
        · exact hf _ zfNat_one_mem_two h₁
        · exact h₁ h₀
        · exact one_ne_empty h₁
    · filter_upwards [S.index_mono hj hij h3, ev_iff.mp (S.tower.2.2.1 j hj l hlj)]
        with k h₁ h₂ hkB b hb hhb
      rcases hhb with hhb | ⟨hA, -⟩
      · exact h₁ hkB b hb hhb
      · exact h₂ hA hkB
    · by_cases hil : i = l
      · subst hil
        filter_upwards [S.no_ones hp hi hy] with k h₁ hkA hh
        rcases hh with hh | ⟨-, -, -, ⟨hh, -⟩ | ⟨-, hh⟩⟩
        · exact h₁ hkA hh
        · exact hh hy
        · exact one_ne_empty hh
      · filter_upwards [S.no_ones hp hi hy, S.disjoint hi hl hil] with k h₁ h₂ hkA hh
        exact hh.elim (h₁ hkA) fun hh ↦ h₂ hkA hh.1
    · by_cases hil : i = l
      · subst hil
        refine (S.not_zeros hp hi hy).mono fun k ⟨h₁, h₂⟩ ↦ ⟨h₁, fun hh ↦ ?_⟩
        rcases hh with hh | ⟨-, -, -, ⟨-, hh⟩ | ⟨hh, -⟩⟩
        · exact h₂ hh
        · exact one_ne_empty hh.symm
        · exact hy hh
      · exact ((S.not_zeros hp hi hy).and_eventually (S.disjoint hi hl hil)).mono
          fun k ⟨⟨h₁, h₂⟩, h₃⟩ ↦ ⟨h₁, fun hh ↦ hh.elim h₂ fun hh ↦ h₃ h₁ hh.1⟩
  refine ⟨_, hq, S.subset hq hp fun k hk b hb hh ↦ (has_tree S.code hk hb).mpr (.inl hh),
    fun k hk hkF hf b hb hh ↦ ?_, ?_⟩
  · rcases (has_tree S.code hk hb).mp hh with hh | ⟨hA, hn, -⟩
    · exact hf b hb hh
    · exact hn (hkF hA)
  · filter_upwards [Filter.eventually_ge_atTop m] with k hk hkA
    have hkF : zfNat k ∉ F := fun h ↦ not_lt.mpr hk (zfNat_mem_iff.mp (hFm h))
    have hkω := zfNat_mem_omega.{u} k
    rw [not_free, has_tree S.code hkω empty_mem_zfNat_two, has_tree S.code hkω zfNat_one_mem_two]
    by_cases hf : Free e p (zfNat k)
    · by_cases hy : l ∈ Y
      · exact .inl (.inr ⟨hkA, hkF, hf, .inr ⟨hy, rfl⟩⟩)
      · exact .inr (.inr ⟨hkA, hkF, hf, .inl ⟨hy, rfl⟩⟩)
    · exact (not_free.mp hf).imp .inl .inl

/-- Put the values of the set `v` on the finite set `F`. -/
private theorem exists_put (hp : p ∈ Cnd V B A e Y) (hF : F ∈ V) {v : ZFSet.{u}} (hv : v ∈ V)
    {m : ℕ} (hFm : F ⊆ zfNat m) (hf : ∀ k ∈ F, Free e p k) :
    ∃ q ∈ Cnd V B A e Y, q ⊆ p ∧ (∀ k ∈ ZFSet.omega, k ∉ F → Free e p k → Free e q k) ∧
      ∀ k ∈ F, (k ∈ v → Has e q k (zfNat 1)) ∧ (k ∉ v → Has e q k ∅) := by
  have hE : ZFSet.sep (fun k ↦ k ∉ F) (zfNat.{u} m) ∈ V :=
    sep_mem_of_definable (by zfdef) (trans omega_mem (zfNat_mem_omega m))
  obtain ⟨q, hq, hqp, hfr, h⟩ := S.exists_fill hp hE hv m
  refine ⟨q, hq, hqp, fun k hk hkF hkp ↦ hfr k ?_ hkp hk, fun k hk ↦ h k (hFm hk)
    (fun h ↦ (ZFSet.mem_sep.mp h).2 hk) (hf k hk)⟩
  by_cases hkm : k ∈ zfNat m
  · exact .inl (ZFSet.mem_sep.mpr ⟨hkm, hkF⟩)
  · exact .inr hkm

/-- Among the extensions of a condition with given values on a finite set there is a weakest one. -/
theorem exists_corner (hp : p ∈ Cnd V B A e Y) (hF : F ∈ V) {v : ZFSet.{u}} (hv : v ∈ V)
    {m : ℕ} (hFm : F ⊆ zfNat m) (hf : ∀ k ∈ F, Free e p k) :
    ∃ q ∈ Cnd V B A e Y, q ⊆ p ∧ (∀ k ∈ F, ¬Free e q k) ∧
      ∀ s ∈ Cnd V B A e Y, s ⊆ p → (∀ k ∈ F, ¬Free e s k ∧ (k ∈ v ↔ Has e s k (zfNat 1))) →
        s ⊆ q := by
  obtain ⟨q, hq, hqp, hfr, hval⟩ := S.exists_put hp hF hv hFm hf
  refine ⟨q, hq, hqp, fun k hk ↦ not_free.mpr ?_, fun s hs hsp hsF ↦
    S.subset hs hq fun k hk b hb hh ↦ ?_⟩
  · by_cases hkv : k ∈ v
    · exact .inr ((hval k hk).1 hkv)
    · exact .inl ((hval k hk).2 hkv)
  · by_cases hkF : k ∈ F
    · obtain ⟨hsf, hkv⟩ := hsF k hkF
      by_cases hv : k ∈ v
      · rcases mem_zfNat_two_iff.mp hb with rfl | rfl
        · exact (S.single hq hk hh ((hval k hkF).1 hv)).elim
        · exact hkv.mp hv
      · rcases mem_zfNat_two_iff.mp hb with rfl | rfl
        · exact (not_free.mp hsf).resolve_right fun h ↦ hv (hkv.mpr h)
        · exact (S.single hq hk ((hval k hkF).2 hv) hh).elim
    · have hpf : ¬Free e p k := fun h ↦ hfr k hk hkF h b hb hh
      rcases not_free.mp hpf with h | h <;> rcases mem_zfNat_two_iff.mp hb with rfl | rfl
      · exact h.mono hsp
      · exact (S.single hq hk (h.mono hqp) hh).elim
      · exact (S.single hq hk hh (h.mono hqp)).elim
      · exact h.mono hsp

/-- Remove the values on the finite set `F`. -/
private theorem exists_drop (hp : p ∈ Cnd V B A e Y) (hF : F ∈ V) :
    ∃ q ∈ Cnd V B A e Y, ∀ k ∈ ZFSet.omega, ∀ b ∈ zfNat.{u} 2,
      Has e q k b ↔ Has e p k b ∧ k ∉ F := by
  have hpV := trans S.memC hp
  have hhas := definable_has S.meme
  refine ⟨tree e fun k b ↦ Has e p k b ∧ k ∉ F, S.modify hp (by zfdef [hhas])
    (fun k hk h ↦ S.single hp hk h.1.1 h.2.1) (.of_forall fun k b _ h ↦ h.1), fun k hk b hb ↦ ?_⟩
  exact has_tree S.code hk hb

/-- If conditions, together with an auxiliary parameter, can be extended to satisfy an open
relation, then this can be done for all values on a finite set simultaneously. -/
theorem exists_decided {σ : Type*} [Preorder σ] {Γ : σ → ZFSet.{u} → Prop}
    (hΓ : ∀ s r, r ∈ Cnd V B A e Y → r ⊆ p → ∃ s', s ≤ s' ∧ ∃ r' ∈ Cnd V B A e Y, r' ⊆ r ∧ Γ s' r')
    (hmono : ∀ s s' r r', Γ s r → s ≤ s' → r' ∈ Cnd V B A e Y → r' ⊆ r → Γ s' r')
    (hq : q ∈ Cnd V B A e Y) (hqp : q ⊆ p) (hF : F ∈ V) {m : ℕ} (hFm : F ⊆ zfNat m)
    (hf : ∀ k ∈ F, Free e q k) (s : σ) :
    ∃ s', s ≤ s' ∧ ∃ r ∈ Cnd V B A e Y, r ⊆ q ∧ (∀ k ∈ F, Free e r k) ∧
      ∀ t ∈ Cnd V B A e Y, t ⊆ r → (∀ k ∈ F, ¬Free e t k) → Γ s' t := by
  have hFω {k} (hk : k ∈ F) : k ∈ ZFSet.omega := by
    obtain ⟨k, -, rfl⟩ := mem_zfNat_nat_iff.mp (hFm hk)
    exact zfNat_mem_omega k
  let K : Set ZFSet.{u} := {v | v ∈ powersetIn V (zfNat.{u} m)}
  have hK : K.Finite := by
    refine Set.encard_ne_top_iff.mp ?_
    change size _ ≠ ⊤
    rw [size_powersetIn m]
    exact_mod_cast ENat.natCast_ne_top (2 ^ m)
  have key : ∀ K' ⊆ K, K'.Finite → ∃ s', s ≤ s' ∧ ∃ r ∈ Cnd V B A e Y, r ⊆ q ∧
      (∀ k ∈ F, Free e r k) ∧ ∀ t ∈ Cnd V B A e Y, t ⊆ r → (∀ k ∈ F, ¬Free e t k) →
        ∀ v ∈ K', (∀ k ∈ F, k ∈ v ↔ Has e t k (zfNat 1)) → Γ s' t := by
    intro K' hK' hfin
    induction K', hfin using Set.Finite.induction_on with
    | empty => exact ⟨s, le_rfl, q, hq, fun _ h ↦ h, hf, fun _ _ _ _ v hv ↦ hv.elim⟩
    | @insert v K' _ _ ih =>
      obtain ⟨s', hs, r, hr, hrq, hrf, h⟩ := ih fun _ h ↦ hK' (.inr h)
      have hvV : v ∈ V :=
        trans (powersetIn_mem (trans omega_mem (zfNat_mem_omega m))) (hK' (.inl rfl))
      obtain ⟨r₀, hr₀, hr₀r, -, hval⟩ := S.exists_put hr hF hvV hFm hrf
      obtain ⟨s'', hs', r₁, hr₁, hr₁₀, hg⟩ := hΓ s' r₀ hr₀ fun _ h ↦ hqp (hrq (hr₀r h))
      obtain ⟨r₂, hr₂, hhas⟩ := S.exists_drop hr₁ hF
      have hr₂r : r₂ ⊆ r := S.subset hr₂ hr fun k hk b hb hh ↦ (hhas k hk b hb).mpr
        ⟨hh.mono fun _ h ↦ hr₀r (hr₁₀ h), fun hkF ↦ hrf k hkF b hb hh⟩
      refine ⟨s'', hs.trans hs', r₂, hr₂, fun _ h ↦ hrq (hr₂r h), fun k hk b hb hh ↦
        ((hhas k (hFω hk) b hb).mp hh).2 hk, fun t ht htr htf v' hv' hvt ↦ ?_⟩
      rcases hv' with rfl | hv'
      · refine hmono _ _ _ _ hg le_rfl ht (S.subset ht hr₁ fun k hk b hb hh ↦ ?_)
        by_cases hkF : k ∈ F
        · by_cases hkv : k ∈ v'
          · have h1 := ((hval k hkF).1 hkv).mono hr₁₀
            rcases mem_zfNat_two_iff.mp hb with rfl | rfl
            · exact (S.single hr₁ hk hh h1).elim
            · exact (hvt k hkF).mp hkv
          · have h0 := ((hval k hkF).2 hkv).mono hr₁₀
            rcases mem_zfNat_two_iff.mp hb with rfl | rfl
            · exact (not_free.mp (htf k hkF)).resolve_right fun h ↦ hkv ((hvt k hkF).mpr h)
            · exact (S.single hr₁ hk h0 hh).elim
        · exact ((hhas k hk b hb).mpr ⟨hh, hkF⟩).mono htr
      · exact hmono _ _ _ _ (h t ht (fun _ h ↦ hr₂r (htr h)) htf v' hv' hvt) hs' ht fun _ h ↦ h
  obtain ⟨s', hs, r, hr, hrq, hrf, h⟩ := key K (fun _ h ↦ h) hK
  refine ⟨s', hs, r, hr, hrq, hrf, fun t ht htr htf ↦ ?_⟩
  have htV := trans S.memC ht
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have hmV : zfNat.{u} m ∈ V := trans omega_mem (zfNat_mem_omega m)
  have hhas := definable_has S.meme
  exact h t ht htr htf (ZFSet.sep (fun k ↦ Has e t k (zfNat 1)) (zfNat m))
    ((mem_powersetIn hmV).mpr ⟨sep_mem_of_definable (by zfdef [hhas]) hmV, ZFSet.sep_subset⟩)
    fun k hk ↦ ZFSet.mem_sep.trans (and_iff_right (hFm hk))

/-- Every condition can be extended to be defined on a finite set. -/
theorem exists_total {s : ZFSet.{u}} (hs : s ∈ Cnd V B A e Y) (m : ℕ) :
    ∃ t ∈ Cnd V B A e Y, t ⊆ s ∧ ∀ k ∈ zfNat.{u} m, ¬Free e t k := by
  have hE : (∅ : ZFSet.{u}) ∈ V := TransitiveModel.empty_mem _
  obtain ⟨t, ht, hts, -, h⟩ := S.exists_fill hs hE hE m
  refine ⟨t, ht, hts, fun k hk ↦ ?_⟩
  by_cases hf : Free e s k
  · exact not_free.mpr (.inl ((h k hk (ZFSet.notMem_empty k) hf).2 (ZFSet.notMem_empty k)))
  · exact fun h ↦ hf fun b hb hh ↦ h b hb (hh.mono hts)

/-- The values of a condition on a finite set. -/
theorem values_mem {s : ZFSet.{u}} (hs : s ∈ Cnd V B A e Y) (hF : F ∈ V) :
    ZFSet.sep (fun k ↦ Has e s k (zfNat 1)) F ∈ V := by
  have hsV := trans S.memC hs
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have hhas := definable_has S.meme
  exact sep_mem_of_definable (by zfdef [hhas]) hF

end Setting

end TopologyByExample.Forcing.OneSidedCoding
