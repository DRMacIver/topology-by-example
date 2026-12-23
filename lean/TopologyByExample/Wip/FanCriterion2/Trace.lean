/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FanCriterion2.Good
public import TopologyByExample.Forcing.ProperModels.TraceReflect
import all TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Forcings which keep guides, without a parameter

A forcing keeps guides if it does so for the submodels which contain a parameter. We express this
property of a submodel by a formula about its trace on a set which is determined by the forcing. So
the parameter is not needed.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PPointLimit
open PartitionTight (sep_mem_model)
open PartitionPromise (Widths Guide NameOver Interprets KeepsAt KeepsGuides)

variable {b v : ℕ → ZFSet.{u}} {A B Mk N W X P L F R₁ R₂ R₃ R₄ Y Z β γ Ψ p q θ w x n : ZFSet.{u}}

/-! ### The formula -/

/-- The set `Y` is a name for a function whose values have the width `j`. -/
def NameF (P L F B W R₁ j Y : ZFSet.{u}) : Prop :=
  Y ⊆ R₁ ∧ (∀ r ∈ P, ∀ t ∈ F, ∀ U ∈ B, ZFSet.pair r (ZFSet.pair t U) ∈ Y →
    ZFSet.pair j (ZFSet.pair t U) ∈ W) ∧
  (∀ r ∈ P, ∀ t ∈ F, ∃ r' ∈ P, ZFSet.pair r' r ∈ L ∧ ∃ U ∈ B,
    ZFSet.pair r' (ZFSet.pair t U) ∈ Y) ∧
  (∀ r ∈ P, ∀ r' ∈ P, ZFSet.pair r' r ∈ L → ∀ t ∈ F, ∀ U ∈ B,
    ZFSet.pair r (ZFSet.pair t U) ∈ Y → ZFSet.pair r' (ZFSet.pair t U) ∈ Y) ∧
  ∀ r ∈ P, ∀ t ∈ F, ∀ U ∈ B, ∀ U' ∈ B, ZFSet.pair r (ZFSet.pair t U) ∈ Y →
    ZFSet.pair r (ZFSet.pair t U') ∈ Y → U = U'

/-- The function `Ψ` interprets the name `Y` below `p`. -/
def InterpF (P L F B R₃ Y p Ψ : ZFSet.{u}) : Prop :=
  Ψ ⊆ R₃ ∧ (∀ t ∈ F, ∀ U ∈ B, ∀ U' ∈ B, ZFSet.pair t U ∈ Ψ → ZFSet.pair t U' ∈ Ψ → U = U') ∧
  ∀ t ∈ F, ∃ r ∈ P, ZFSet.pair r p ∈ L ∧ ∀ s ∈ F, s ⊆ t → ∃ U ∈ B, ZFSet.pair s U ∈ Ψ ∧
    ZFSet.pair r (ZFSet.pair s U) ∈ Y

/-- The sets `β` and `γ` code a guide for the set `X`. -/
def GuideF (X F B w W R₃ R₄ β γ : ZFSet.{u}) : Prop :=
  (∀ n ∈ w, ∃ t ∈ F, t ∈ X ∧ ZFSet.pair n t ∈ β ∧ ZFSet.pair n t ∈ R₄ ∧
    ∀ t' ∈ F, ZFSet.pair n t' ∈ β → t' = t) ∧
  (∀ m ∈ w, ∀ n ∈ w, m ⊆ n → ∀ t ∈ F, ∀ t' ∈ F, ZFSet.pair m t ∈ β → ZFSet.pair n t' ∈ β →
    t ⊆ t') ∧
  (∀ D ∈ X, D ⊆ F → (∀ s ∈ F, ∃ t ∈ D, s ⊆ t) → ∃ n ∈ w, ∃ t ∈ D, ZFSet.pair n t ∈ β) ∧
  ∀ Φ ∈ X, Φ ⊆ R₃ → ∀ j ∈ w,
    (∀ t ∈ F, ∀ U ∈ B, ∀ U' ∈ B, ZFSet.pair t U ∈ Φ → ZFSet.pair t U' ∈ Φ → U = U') →
    (∀ t ∈ F, ∃ U ∈ B, ZFSet.pair t U ∈ Φ ∧ ZFSet.pair j (ZFSet.pair t U) ∈ W) →
      ∃ m ∈ w, ∀ n ∈ w, m ⊆ n → ∀ t ∈ F, ZFSet.pair n t ∈ β → ∀ U ∈ B, ZFSet.pair t U ∈ Φ →
        ∀ a ∈ U, ZFSet.pair n a ∈ γ

/-- The condition `x` is below a member of `X` which decides that the value of `Z` at the place
`n` is covered. -/
def AtF (X P L F B β γ Z n x : ZFSet.{u}) : Prop :=
  ∃ t ∈ F, ZFSet.pair n t ∈ β ∧ ∃ r ∈ P, r ∈ X ∧ ZFSet.pair x r ∈ L ∧ ∃ U ∈ B,
    (∀ a ∈ U, ZFSet.pair n a ∈ γ) ∧ ZFSet.pair r (ZFSet.pair t U) ∈ Z

/-- The condition `q` forces that the guide is kept. -/
def ForceF (X P L F B w W R₁ R₂ β γ Y q : ZFSet.{u}) : Prop :=
  (∀ D ∈ X, D ⊆ R₂ → (∀ r ∈ P, ∀ t ∈ F, ∃ r' ∈ P, ∃ e ∈ F, ZFSet.pair r' r ∈ L ∧ t ⊆ e ∧
    ZFSet.pair r' e ∈ D) → ∀ y ∈ P, ZFSet.pair y q ∈ L → ∃ n ∈ w, ∃ t ∈ F, ZFSet.pair n t ∈ β ∧
      ∃ r ∈ P, r ∈ X ∧ ZFSet.pair r t ∈ D ∧ ∃ z ∈ P, ZFSet.pair z y ∈ L ∧ ZFSet.pair z r ∈ L) ∧
  (∀ Z ∈ X, ∀ j ∈ w, NameF P L F B W R₁ j Z → ∀ y ∈ P, ZFSet.pair y q ∈ L →
    ∃ z ∈ P, ZFSet.pair z y ∈ L ∧ ∃ m ∈ w, ∀ n ∈ w, m ⊆ n → ∀ y' ∈ P, ZFSet.pair y' z ∈ L →
      ∃ x ∈ P, ZFSet.pair x y' ∈ L ∧ AtF X P L F B β γ Z n x) ∧
  ∀ n ∈ w, ∀ y ∈ P, ZFSet.pair y q ∈ L → ∃ x ∈ P, ZFSet.pair x y ∈ L ∧ AtF X P L F B β γ Y n x

/-- The forcing keeps all guides for the set `X`. -/
def KeepF (T : Set ZFSet.{u}) (X P L F B w W R₁ R₂ R₃ R₄ : ZFSet.{u}) : Prop :=
  ∀ β ∈ T, ∀ γ ∈ T, GuideF X F B w W R₃ R₄ β γ → ∀ p ∈ P, p ∈ X → ∀ i ∈ w, ∀ Y ∈ X,
    NameF P L F B W R₁ i Y → ∀ Ψ ∈ X, InterpF P L F B R₃ Y p Ψ →
      (∀ n ∈ w, ∀ t ∈ F, ZFSet.pair n t ∈ β → ∀ U ∈ B, ZFSet.pair t U ∈ Ψ →
        ∀ a ∈ U, ZFSet.pair n a ∈ γ) →
        ∃ q ∈ P, ZFSet.pair q p ∈ L ∧ ForceF X P L F B w W R₁ R₂ β γ Y q

theorem pure_keepF : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
    KeepF T (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) (ρ 10) := by
  unfold KeepF ForceF AtF GuideF InterpF NameF
  open CanjarIteration in pure_terms
  · exact (PureDelta0.eq 0 1).toPureFormula
  · exact (PureDelta0.eq 1 0).toPureFormula
  · exact (PureDelta0.eq 1 0).toPureFormula
  · exact (PureDelta0.eq 1 0).toPureFormula
  · exact (PureDelta0.eq 1 0).toPureFormula

/-! ### The meaning of the formula -/

section Meaning

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {j : ZFSet.{u}}

/-- Values of the width `j` belong to the set of values. -/
theorem width_mem (hW : Widths V A B Mk W) {t U : ZFSet.{u}}
    (h : ZFSet.pair j (ZFSet.pair t U) ∈ W) : t ∈ finSeqs A ∧ U ∈ B := by
  obtain ⟨_, -, t', ht, U', hU, he⟩ := hW.sub _ h
  obtain ⟨-, he⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨ht, hU⟩

/-- The formula describes names. -/
theorem nameF_iff (hW : Widths V A B Mk W) : NameF Q.P Q.le (finSeqs A) B W
    (ZFSet.prod Q.P (ZFSet.prod (finSeqs A) B)) j Y ↔ NameOver Q A W j Y := by
  constructor
  · rintro ⟨h1, h2, h3, h4, h5⟩
    have hp {r t U : ZFSet.{u}} (h : ZFSet.pair r (ZFSet.pair t U) ∈ Y) :
        r ∈ Q.P ∧ t ∈ finSeqs A ∧ U ∈ B := by
      obtain ⟨hr, h⟩ := ZFSet.pair_mem_prod.mp (h1 h)
      exact ⟨hr, ZFSet.pair_mem_prod.mp h⟩
    refine ⟨fun w hw ↦ ?_, fun h ↦ h2 _ (hp h).1 _ (hp h).2.1 _ (hp h).2.2 h, fun r hr t ht ↦ ?_,
      fun h hr' hle ↦ h4 _ (hp h).1 _ hr' hle _ (hp h).2.1 _ (hp h).2.2 h,
      fun h h' ↦ h5 _ (hp h).1 _ (hp h).2.1 _ (hp h).2.2 _ (hp h').2.2 h h'⟩
    · obtain ⟨r, hr, z, hz, rfl⟩ := ZFSet.mem_prod.mp (h1 hw)
      obtain ⟨t, ht, U, -, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ⟨r, hr, t, ht, U, rfl⟩
    · obtain ⟨r', hr', hle, U, -, h⟩ := h3 r hr t ht
      exact ⟨r', hr', hle, U, h⟩
  · intro h
    refine ⟨fun w hw ↦ ?_, fun r _ t _ U _ ↦ h.width, fun r hr t ht ↦ ?_,
      fun r _ r' hr' hle t _ U _ h' ↦ h.down h' hr' hle, fun r _ t _ U _ U' _ ↦ h.unique⟩
    · obtain ⟨r, hr, t, ht, U, rfl⟩ := h.sub w hw
      exact ZFSet.pair_mem_prod.mpr ⟨hr, ZFSet.pair_mem_prod.mpr (width_mem hW (h.width hw))⟩
    · obtain ⟨r', hr', hle, U, h'⟩ := h.dense r hr t ht
      exact ⟨r', hr', hle, U, (width_mem hW (h.width h')).2, h'⟩

/-- The formula describes interpretations. -/
theorem interpF_iff (hW : Widths V A B Mk W) (hY : NameOver Q A W j Y) :
    InterpF Q.P Q.le (finSeqs A) B (ZFSet.prod (finSeqs A) B) Y p Ψ ↔ Interprets Q A Y p Ψ := by
  constructor
  · rintro ⟨h1, h2, h3⟩
    refine ⟨fun h h' ↦ ?_, fun w hw ↦ ?_, fun t ht ↦ ?_⟩
    · obtain ⟨ht, hU⟩ := ZFSet.pair_mem_prod.mp (h1 h)
      exact h2 _ ht _ hU _ (ZFSet.pair_mem_prod.mp (h1 h')).2 h h'
    · obtain ⟨t, ht, U, -, rfl⟩ := ZFSet.mem_prod.mp (h1 hw)
      exact ⟨t, ht, U, rfl⟩
    · obtain ⟨r, -, hr, h⟩ := h3 t ht
      refine ⟨r, hr, fun s hs hst ↦ ?_⟩
      obtain ⟨U, -, h⟩ := h s hs hst
      exact ⟨U, h⟩
  · intro h
    refine ⟨fun w hw ↦ ?_, fun t _ U _ U' _ ↦ h.func, fun t ht ↦ ?_⟩
    · obtain ⟨t, ht, U, rfl⟩ := h.sub w hw
      obtain ⟨r, -, h1⟩ := h.decides t ht
      obtain ⟨U', h2, h3⟩ := h1 t ht fun _ h ↦ h
      obtain rfl := h.func hw h2
      exact ZFSet.pair_mem_prod.mpr (width_mem hW (hY.width h3))
    · obtain ⟨r, hr, h1⟩ := h.decides t ht
      refine ⟨r, hr.mem_left, hr, fun s hs hst ↦ ?_⟩
      obtain ⟨U, h2, h3⟩ := h1 s hs hst
      exact ⟨U, (width_mem hW (hY.width h3)).2, h2, h3⟩

/-- The sets `β` and `γ` code the sequences `b` and `v`. -/
structure Coded (F B β γ : ZFSet.{u}) (b v : ℕ → ZFSet.{u}) : Prop where
  seq : ∀ n, b n ∈ F
  path : ∀ n, ∀ t ∈ F, ZFSet.pair (zfNat n) t ∈ β ↔ t = b n
  sets : ∀ n, ∀ U ∈ B, (∀ a ∈ U, ZFSet.pair (zfNat n) a ∈ γ) ↔ U ⊆ v n

/-- The set of the pairs of a number and a sequence of this length. -/
noncomputable def lengths (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun n t ↦ dom t = n) ZFSet.omega (finSeqs A)

theorem mem_lengths {m : ℕ} {t : ZFSet.{u}} : ZFSet.pair (zfNat m) t ∈ lengths A ↔
    t ∈ finSeqs A ∧ dom t = zfNat m := by
  unfold lengths
  constructor
  · intro h
    obtain ⟨n', -, t', ht, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ht, h⟩
  · exact fun ⟨h, h'⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega m, t, h, rfl, h'⟩

/-- The set `X` contains the same relevant sets as the submodel `N`. -/
structure Trace (Q : ForcingPoset V) (A B N X : ZFSet.{u}) : Prop where
  sub : ∀ x ∈ X, x ∈ N
  conds : ∀ x ∈ N, x ∈ Q.P → x ∈ X
  seqs : ∀ x ∈ N, x ∈ finSeqs A → x ∈ X
  sets : ∀ x ∈ N, x ⊆ finSeqs A → x ∈ X
  pairs : ∀ x ∈ N, x ⊆ ZFSet.prod Q.P (finSeqs A) → x ∈ X
  names : ∀ x ∈ N, x ⊆ ZFSet.prod Q.P (ZFSet.prod (finSeqs A) B) → x ∈ X
  funs : ∀ x ∈ N, x ⊆ ZFSet.prod (finSeqs A) B → x ∈ X

/-- Codes of guides satisfy the formula. -/
theorem guideF_of_guide (hX : Trace Q A B N X)
    (hc : Coded (finSeqs A) B β γ b v) (g : Guide V N A W b v) :
    GuideF X (finSeqs A) B ZFSet.omega W (ZFSet.prod (finSeqs A) B) (lengths A) β γ := by
  refine ⟨fun n hn ↦ ?_, fun m hm n hn hmn t ht t' ht' h h' ↦ ?_, fun D hD hDF hd ↦ ?_,
    fun Φ hΦ hΦs j hj h1 h2 ↦ ?_⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨b n, hc.seq n, hX.seqs _ (g.inN n) (hc.seq n), (hc.path n _ (hc.seq n)).mpr rfl,
      mem_lengths.mpr ⟨hc.seq n, g.length n⟩, fun t' ht' h ↦ (hc.path n _ ht').mp h⟩
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [(hc.path m t ht).mp h, (hc.path n t' ht').mp h']
    exact g.mono (zfNat_subset_iff.mp hmn)
  · obtain ⟨n, hn⟩ := g.generic D (hX.sub _ hD) hDF hd
    exact ⟨_, zfNat_mem_omega n, _, hn, (hc.path n _ (hc.seq n)).mpr rfl⟩
  · have hp {t U : ZFSet.{u}} (h : ZFSet.pair t U ∈ Φ) := ZFSet.pair_mem_prod.mp (hΦs h)
    obtain ⟨m, hm⟩ := g.covers Φ (hX.sub _ hΦ) j hj
      (fun t U U' h h' ↦ h1 t (hp h).1 U (hp h).2 U' (hp h').2 h h') fun t ht ↦ by
        obtain ⟨U, -, h⟩ := h2 t ht
        exact ⟨U, h⟩
    refine ⟨_, zfNat_mem_omega m, fun n hn hmn t ht h U hU hUΦ ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [(hc.path n t ht).mp h] at hUΦ
    exact (hc.sets n U hU).mpr (hm n (zfNat_subset_iff.mp hmn) U hUΦ)

/-- The formula gives guides. -/
theorem exists_guide (hW : Widths V A B Mk W) (hm : Model V θ N) (hX : Trace Q A B N X)
    (hF : finSeqs A ∈ N) (hB : B ∈ N) (hβ : β ∈ V) (hγ : γ ∈ V)
    (h : GuideF X (finSeqs A) B ZFSet.omega W (ZFSet.prod (finSeqs A) B) (lengths A) β γ) :
    ∃ b v, Coded (finSeqs A) B β γ b v ∧ Guide V N A W b v := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hFV := hm.trans hF
  have hBV := hm.trans hB
  have hC := sUnion_mem hBV
  choose b hbF hbX hbβ hbL hbu using fun n ↦ h1 _ (zfNat_mem_omega n)
  let v (n : ℕ) : ZFSet.{u} := ZFSet.sep (fun a ↦ ZFSet.pair (zfNat n) a ∈ γ) (ZFSet.sUnion B)
  have hc : Coded (finSeqs A) B β γ b v := by
    refine ⟨hbF, fun n t ht ↦ ⟨hbu n t ht, fun h ↦ h ▸ hbβ n⟩, fun n U hU ↦ ⟨fun h a ha ↦
      ZFSet.mem_sep.mpr ⟨ZFSet.mem_sUnion.mpr ⟨U, hU, ha⟩, h a ha⟩, fun h a ha ↦
        (ZFSet.mem_sep.mp (h ha)).2⟩⟩
  refine ⟨b, v, hc, hbF, fun n ↦ hX.sub _ (hbX n), fun n ↦ (mem_lengths.mp (hbL n)).2,
    fun {m n} hmn ↦ h2 _ (zfNat_mem_omega m) _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr hmn) _
      (hbF m) _ (hbF n) (hbβ m) (hbβ n),
    ⟨ZFSet.pairSep (fun n t ↦ ZFSet.pair n t ∈ β) ZFSet.omega (finSeqs A),
      pairSep_mem (by zfdef) hω hFV, fun n t ↦ ⟨fun h ↦ ?_, ?_⟩⟩,
    ⟨ZFSet.pairSep (fun n x ↦ ∀ a ∈ ZFSet.sUnion B, a ∈ x ↔ ZFSet.pair n a ∈ γ) ZFSet.omega
      (powersetIn V (ZFSet.sUnion B)), pairSep_mem (by zfdef) hω (powersetIn_mem hC),
      fun n x ↦ ⟨fun h ↦ ?_, ?_⟩⟩, fun D hD hDF hd ↦ ?_, fun Φ hΦ j hj hf ht ↦ ?_⟩
  · obtain ⟨n', hn, t', ht, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨n, rfl, hbu n _ ht h⟩
  · rintro ⟨n, rfl, rfl⟩
    exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _, hbF n, rfl, hbβ n⟩
  · obtain ⟨n', hn, x', hx, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    have hxC := ((mem_powersetIn hC).mp hx).2
    exact ⟨n, rfl, ZFSet.ext fun a ↦ ⟨fun ha ↦ ZFSet.mem_sep.mpr ⟨hxC ha, (h a (hxC ha)).mp ha⟩,
      fun ha ↦ (h a (ZFSet.mem_sep.mp ha).1).mpr (ZFSet.mem_sep.mp ha).2⟩⟩
  · rintro ⟨n, rfl, rfl⟩
    have hnV : zfNat.{u} n ∈ V := trans hω (zfNat_mem_omega n)
    exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _, (mem_powersetIn hC).mpr
      ⟨sep_mem_of_definable (by zfdef) hC, ZFSet.sep_subset⟩, rfl,
      fun a ha ↦ ZFSet.mem_sep.trans (and_iff_right ha)⟩
  · obtain ⟨n, hn, t, ht, h⟩ := h3 D (hX.sets _ hD hDF) hDF hd
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨n, hbu n t (hDF ht) h ▸ ht⟩
  · have hne : ∃ a, a ∈ N := ⟨_, hF⟩
    have hR := RandomGuess.prod_in hm hF hB
    let Φ' := ZFSet.sep (fun z ↦ z ∈ Φ) (ZFSet.prod (finSeqs A) B)
    have hΦ' : Φ' ∈ N := sep_mem_model hm hR (by bdef hne)
    have hs : Φ' ⊆ ZFSet.prod (finSeqs A) B := ZFSet.sep_subset
    have hmem {t U : ZFSet.{u}} (ht : t ∈ finSeqs A) (hU : U ∈ B) (h : ZFSet.pair t U ∈ Φ) :
        ZFSet.pair t U ∈ Φ' := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hU⟩, h⟩
    obtain ⟨m, hm', h⟩ := h4 Φ' (hX.funs _ hΦ' hs) hs j hj
      (fun t _ U _ U' _ h h' ↦ hf t U U' (ZFSet.mem_sep.mp h).2 (ZFSet.mem_sep.mp h').2)
      fun t ht' ↦ by
        obtain ⟨U, h5, h6⟩ := ht t ht'
        have hU := (width_mem hW h6).2
        exact ⟨U, hU, hmem ht' hU h5, h6⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm'
    refine ⟨m, fun n hn U hU ↦ ?_⟩
    obtain ⟨U', h5, h6⟩ := ht _ (hbF n)
    obtain rfl := hf _ _ _ hU h5
    have hU' := (width_mem hW h6).2
    exact (hc.sets n U hU').mp (h _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr hn) _ (hbF n) (hbβ n)
      U hU' (hmem (hbF n) hU' hU))

/-- The meaning of the formula for a covered value. -/
theorem atF_iff (hX : Trace Q A B N X) (hc : Coded (finSeqs A) B β γ b v)
    (hZ : Z ⊆ ZFSet.prod Q.P (ZFSet.prod (finSeqs A) B)) {n : ℕ} :
    AtF X Q.P Q.le (finSeqs A) B β γ Z (zfNat n) x ↔ ∃ r ∈ N, Q.Le x r ∧
      ∃ U ⊆ v n, ZFSet.pair r (ZFSet.pair (b n) U) ∈ Z := by
  constructor
  · rintro ⟨t, ht, h1, r, -, hr, hxr, U, hU, h2, h3⟩
    rw [(hc.path n t ht).mp h1] at h3
    exact ⟨r, hX.sub _ hr, hxr, U, (hc.sets n U hU).mp h2, h3⟩
  · rintro ⟨r, hr, hxr, U, hU, h⟩
    obtain ⟨hrP, h'⟩ := ZFSet.pair_mem_prod.mp (hZ h)
    have hUB := (ZFSet.pair_mem_prod.mp h').2
    exact ⟨_, hc.seq n, (hc.path n _ (hc.seq n)).mpr rfl, r, hrP, hX.conds _ hr hrP, hxr, U, hUB,
      (hc.sets n U hUB).mpr hU, h⟩

/-- A condition which satisfies the formula forces that the guide is kept. -/
theorem keepsAt_of_forceF (hW : Widths V A B Mk W) (hX : Trace Q A B N X)
    (hc : Coded (finSeqs A) B β γ b v) (hXV : X ∈ V) (hβ : β ∈ V) (hγ : γ ∈ V)
    (hY : NameOver Q A W j Y) (hYV : Y ∈ V)
    (h : ForceF X Q.P Q.le (finSeqs A) B ZFSet.omega W
      (ZFSet.prod Q.P (ZFSet.prod (finSeqs A) B)) (ZFSet.prod Q.P (finSeqs A)) β γ Y q)
    {G : Set ZFSet.{u}} (hG : IsGeneric Q G) (hq : q ∈ G) : KeepsAt Q A W N b v Y G := by
  obtain ⟨h1, h2, h3⟩ := h
  have hF := finSeqs_mem_of_mem hW.base
  have hB := hW.values
  have hP := Q.P_mem
  have hL := Q.le_mem
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hle := definable_le Q
  have get {Z : ZFSet.{u}} (hZ : Z ⊆ ZFSet.prod Q.P (ZFSet.prod (finSeqs A) B)) {n : ℕ}
      (hx : ∃ x ∈ G, AtF X Q.P Q.le (finSeqs A) B β γ Z (zfNat n) x) : ∃ r ∈ G, r ∈ N ∧
        ∃ U, U ⊆ v n ∧ ZFSet.pair r (ZFSet.pair (b n) U) ∈ Z := by
    obtain ⟨x, hx, h⟩ := hx
    obtain ⟨r, hr, hxr, U, hU, h⟩ := (atF_iff hX hc hZ).mp h
    exact ⟨r, hG.upward hx hxr.mem_right hxr, hr, U, hU, h⟩
  have dAt {Z n : ZFSet.{u}} (hZ : Z ∈ V) (hn : n ∈ V) :
      Definable1 V (AtF X Q.P Q.le (finSeqs A) B β γ Z n) := by
    unfold AtF
    zfdef
  refine ⟨fun D hD hDs hd ↦ ?_, fun Z hZ j hj hZn ↦ ?_, fun n ↦ ?_⟩
  · have hDX := hX.pairs _ hD hDs
    have hDV := trans hXV hDX
    obtain ⟨z, hz, ⟨n, hn, t, ht, hnt, r, hr, hrX, hrD, hzr⟩, -⟩ :=
      hG.meets_definable_denseBelow hq (Q := fun z ↦ ∃ n ∈ ZFSet.omega, ∃ t ∈ finSeqs A,
        ZFSet.pair n t ∈ β ∧ ∃ r ∈ Q.P, r ∈ X ∧ ZFSet.pair r t ∈ D ∧ ZFSet.pair z r ∈ Q.le)
        (by zfdef) fun y hy hyq ↦ by
          obtain ⟨n, hn, t, ht, hnt, r, hr, hrX, hrD, z, hz, hzy, hzr⟩ := h1 D hDX hDs hd y hy hyq
          exact ⟨z, hz, hzy, n, hn, t, ht, hnt, r, hr, hrX, hrD, hzr⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain rfl := (hc.path n t ht).mp hnt
    exact ⟨n, r, hG.upward hz hr hzr, hX.sub _ hrX, hrD⟩
  · have hZF := (nameF_iff hW).mpr hZn
    have hZX := hX.names _ hZ hZF.1
    have hZV := trans hXV hZX
    have hA : Definable2 V fun n x ↦ AtF X Q.P Q.le (finSeqs A) B β γ Z n x := by
      unfold AtF
      zfdef
    obtain ⟨z, hz, ⟨m, hm, h⟩, -⟩ := hG.meets_definable_denseBelow hq (Q := fun z ↦
      ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n → ∀ y' ∈ Q.P, ZFSet.pair y' z ∈ Q.le →
        ∃ x ∈ Q.P, ZFSet.pair x y' ∈ Q.le ∧ AtF X Q.P Q.le (finSeqs A) B β γ Z n x)
      (by zfdef [hA]) fun y hy hyq ↦ by
        obtain ⟨z, hz, hzy, h⟩ := h2 Z hZX j hj hZF y hy hyq
        exact ⟨z, hz, hzy, h⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    refine ⟨m, fun n hn ↦ get hZF.1 ?_⟩
    have hnV : zfNat.{u} n ∈ V := trans hω (zfNat_mem_omega n)
    obtain ⟨x, hx, h', -⟩ := hG.meets_definable_denseBelow hz (dAt hZV hnV) fun y hy hyz ↦ by
      obtain ⟨x, hx, hxy, h'⟩ := h _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr hn) y hy hyz
      exact ⟨x, hx, hxy, h'⟩
    exact ⟨x, hx, h'⟩
  · have hnV : zfNat.{u} n ∈ V := trans hω (zfNat_mem_omega n)
    refine get ((nameF_iff hW).mpr hY).1 ?_
    obtain ⟨x, hx, h', -⟩ := hG.meets_definable_denseBelow hq (dAt hYV hnV) fun y hy hyq ↦ by
      obtain ⟨x, hx, hxy, h'⟩ := h3 _ (zfNat_mem_omega n) y hy hyq
      exact ⟨x, hx, hxy, h'⟩
    exact ⟨x, hx, h'⟩

end Meaning

/-- A condition which forces that the guide is kept satisfies the formula. -/
theorem forceF_of_keepsAt {M : CTM.{u}} {Q : ForcingPoset M.carrier} {j : ZFSet.{u}}
    (hW : Widths M.carrier A B Mk W) (hX : Trace Q A B N X) (hc : Coded (finSeqs A) B β γ b v)
    (hXV : X ∈ M.carrier) (hβ : β ∈ M.carrier) (hγ : γ ∈ M.carrier) (hY : NameOver Q A W j Y)
    (h : ∀ G, IsGeneric Q G → q ∈ G → KeepsAt Q A W N b v Y G) :
    ForceF X Q.P Q.le (finSeqs A) B ZFSet.omega W (ZFSet.prod Q.P (ZFSet.prod (finSeqs A) B))
      (ZFSet.prod Q.P (finSeqs A)) β γ Y q := by
  have hF := finSeqs_mem_of_mem hW.base
  have hB := hW.values
  have hP := Q.P_mem
  have hL := Q.le_mem
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  refine ⟨fun D hD hDs hd y hy hyq ↦ ?_, fun Z hZ j hj hZn y hy hyq ↦ ?_, fun n hn y hy hyq ↦ ?_⟩
  · obtain ⟨G, hG, hyG⟩ := exists_generic M Q hy
    obtain ⟨n, r, hr, hrN, hrD⟩ :=
      (h G hG (hG.upward hyG (ForcingPoset.Le.mem_right hyq) hyq)).meets D (hX.sub _ hD) hDs hd
    obtain ⟨z, hz, hzy, hzr⟩ := hG.directed hyG hr
    exact ⟨_, zfNat_mem_omega n, _, hc.seq n, (hc.path n _ (hc.seq n)).mpr rfl, r, hG.subset hr,
      hX.conds _ hrN (hG.subset hr), hrD, z, hG.subset hz, hzy, hzr⟩
  · have hZV := trans hXV hZ
    obtain ⟨G, hG, hyG⟩ := exists_generic M Q hy
    obtain ⟨m, hm⟩ := (h G hG (hG.upward hyG (ForcingPoset.Le.mem_right hyq) hyq)).covers
      Z (hX.sub _ hZ) j hj ((nameF_iff hW).mp hZn)
    have hmV : zfNat.{u} m ∈ M.carrier := trans hω (zfNat_mem_omega m)
    have hA : Definable2 M.carrier fun n x ↦ AtF X Q.P Q.le (finSeqs A) B β γ Z n x := by
      unfold AtF
      zfdef
    obtain ⟨z, hz, hz', hzy⟩ := hG.meets_definable_denseBelow hyG (Q := fun z ↦
      (∀ n ∈ ZFSet.omega, zfNat m ⊆ n → ∀ y' ∈ Q.P, ZFSet.pair y' z ∈ Q.le →
        ∃ x ∈ Q.P, ZFSet.pair x y' ∈ Q.le ∧ AtF X Q.P Q.le (finSeqs A) B β γ Z n x) ∨
      ∃ n ∈ ZFSet.omega, zfNat m ⊆ n ∧ ∀ x ∈ Q.P, ZFSet.pair x z ∈ Q.le →
        ¬AtF X Q.P Q.le (finSeqs A) B β γ Z n x) (by zfdef [hA]) fun y' hy' _ ↦ by
          by_cases h1 : ∀ n ∈ ZFSet.omega, zfNat m ⊆ n → ∀ y₁ ∈ Q.P, ZFSet.pair y₁ y' ∈ Q.le →
              ∃ x ∈ Q.P, ZFSet.pair x y₁ ∈ Q.le ∧ AtF X Q.P Q.le (finSeqs A) B β γ Z n x
          · exact ⟨y', hy', Q.le_refl y' hy', .inl h1⟩
          · push Not at h1
            obtain ⟨n, hn, hmn, y₁, hy₁, hle, h1⟩ := h1
            exact ⟨y₁, hy₁, hle, .inr ⟨n, hn, hmn, h1⟩⟩
    rcases hz' with hz' | ⟨n, hn, hmn, hz'⟩
    · exact ⟨z, hG.subset hz, hzy, _, zfNat_mem_omega m, hz'⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨r, hr, hrN, U, hU, hrZ⟩ := hm n (zfNat_subset_iff.mp hmn)
      obtain ⟨x, hx, hxz, hxr⟩ := hG.directed hz hr
      exact (hz' x (hG.subset hx) hxz ((atF_iff hX hc hZn.1).mpr ⟨r, hrN, hxr, U, hU, hrZ⟩)).elim
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨G, hG, hyG⟩ := exists_generic M Q hy
    obtain ⟨r, hr, hrN, U, hU, hrY⟩ :=
      (h G hG (hG.upward hyG (ForcingPoset.Le.mem_right hyq) hyq)).keeps n
    obtain ⟨x, hx, hxy, hxr⟩ := hG.directed hyG hr
    exact ⟨x, hG.subset hx, hxy, (atF_iff hX hc ((nameF_iff hW).mpr hY).1).mpr
      ⟨r, hrN, hxr, U, hU, hrY⟩⟩

end TopologyByExample.Forcing.FanIteration
