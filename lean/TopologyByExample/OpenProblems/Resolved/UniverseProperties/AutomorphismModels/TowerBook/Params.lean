/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.TowerBook.TowerOrder
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.StageReflect
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The data for a tower at a stage of an iteration

We define the parameters of the formula for the iterands (`params`) and describe the meaning of the
formula at a stage `α < ω₂` of a finite support iteration.

* `TowerData.meaning`: data for a tower give a tower along a filtration of the stage by earlier
  stages for the function given by the guess.
* `exists_towerData`: conversely, such a tower gives data.
* `exists_iterand`: at each stage there is a relation which satisfies the formula.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.Book
  Forcing.MillerReflect Forcing.OCAZFC Forcing.PartitionForcing Forcing.FilterMiller
  IndependentSplitting

private theorem pair_mem_sep2 {P : ZFSet.{u} → ZFSet.{u} → Prop} {A B a b : ZFSet.{u}} :
    ZFSet.pair a b ∈ ZFSet.pairSep P A B ↔ a ∈ A ∧ b ∈ B ∧ P a b := by
  rw [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨_, h₁, _, h₂, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h₁, h₂, h⟩
  · exact fun ⟨h₁, h₂, h⟩ ↦ ⟨_, h₁, _, h₂, rfl, h⟩

section Sets

variable (M : Set ZFSet.{u}) [TransitiveModel M]

/-- The pairs of an ordinal of uncountable cofinality below `ω₂` and a cofinal sequence. -/
noncomputable def seqSet : ZFSet.{u} :=
  ZFSet.pairSep (fun α m ↦ ZFSet.IsFunc (aleph1In M) α m ∧ (∀ ε ∈ aleph1In M, ∀ δ ∈ ε,
    ∀ a ∈ aleph2In M, ∀ b ∈ aleph2In M, ZFSet.pair δ a ∈ m → ZFSet.pair ε b ∈ m → a ∈ b) ∧
      (∀ β ∈ α, ∃ ε ∈ aleph1In M, ∃ a ∈ aleph2In M, ZFSet.pair ε a ∈ m ∧ β ∈ a) ∧
        CountablyBounded M α) (aleph2In M)
    (powersetIn M (ZFSet.prod (aleph1In M) (aleph2In M)))

/-- The pairs of a stage and a name with supports in this stage of a subset of `D`. -/
noncomputable def suppSet (D : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun ν τ ↦ ∀ k ∈ D, ∀ v ∈ cntSubsetsIn M (fsDomain M (aleph2In M)),
    ZFSet.pair k v ∈ τ → ∀ t ∈ v, dom t ⊆ ν) (aleph2In M) (ocaNames M D)

/-- The set of all `((i, n), t)` such that `t` occurs at `n` in the name with number `i`. -/
noncomputable def forceSet (E : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun q t ↦ ∃ i ∈ aleph2In M, ∃ n ∈ (ZFSet.omega : ZFSet.{u}), q = ZFSet.pair i n ∧
    ∃ r ∈ ocaNamesT M, ZFSet.pair i r ∈ E ∧ ∃ v ∈ cntSubsetsIn M (fsDomain M (aleph2In M)),
      ZFSet.pair (ZFSet.pair n ∅) v ∈ r ∧ t ∈ v)
    (ZFSet.prod (aleph2In M) ZFSet.omega) (fsDomain M (aleph2In M))

/-- The parameters of the formula for the iterands. -/
@[expose] noncomputable def params (E g R₀ : ZFSet.{u}) : Params.{u} where
  O := aleph1In M
  D := ZFSet.prod (aleph1In M) ZFSet.omega
  S := seqSet M
  Q := suppSet M ZFSet.omega
  Q' := suppSet M (ZFSet.prod (aleph1In M) ZFSet.omega)
  g := g
  E := forceSet M E
  R₀ := R₀

variable {M}

theorem suppSet_mem {D : ZFSet.{u}} (hD : D ∈ M) : suppSet M D ∈ M := by
  have h2 := aleph2In_mem (M := M)
  have hK := cntSubsetsIn_mem (fsDomain_mem h2)
  exact pairSep_mem (by zfdef) h2 (ocaNames_mem hD)

theorem params_in {E g R₀ : ZFSet.{u}} (hE : E ∈ M) (hg : g ∈ M) (hR : R₀ ∈ M) :
    (params M E g R₀).In M := by
  have h1 := aleph1In_mem (M := M)
  have h2 := aleph2In_mem (M := M)
  have hω := omega_mem (M := M)
  have hK := cntSubsetsIn_mem (fsDomain_mem h2)
  have hT := ocaNamesT_mem (M := M)
  have hc := definable1_countablyBounded (M := M)
  exact ⟨h1, prod_mem h1 hω, pairSep_mem (by zfdef [hc]) h2 (powersetIn_mem (prod_mem h1 h2)),
    suppSet_mem hω, suppSet_mem (prod_mem h1 hω), hg,
    pairSep_mem (by zfdef) (prod_mem h2 hω) (fsDomain_mem h2), hR⟩

theorem mem_seqSet {α m : ZFSet.{u}} (hα : α ∈ aleph2In M) :
    ZFSet.pair α m ∈ seqSet M ↔ CofinalSeq M α m ∧ CountablyBounded M α := by
  have hs := isOrdinal_aleph2In.isTransitive _ hα
  have h1 := aleph1In_mem (M := M)
  have h2 := aleph2In_mem (M := M)
  rw [seqSet, pair_mem_sep2, and_iff_right hα, mem_powersetIn (prod_mem h1 h2)]
  constructor
  · rintro ⟨⟨hm, -⟩, hf, hl, hc, hb⟩
    refine ⟨⟨hm, hf, fun ε hε δ hδ ↦ ?_, fun β hβ ↦ ?_⟩, hb⟩
    · have hδ1 := isOrdinal_aleph1In.isTransitive _ hε hδ
      exact hl ε hε δ hδ _ (hs (apply_mem_codomain hf hδ1)) _ (hs (apply_mem_codomain hf hε))
        ((pair_mem_iff_apply hf hδ1).mpr rfl) ((pair_mem_iff_apply hf hε).mpr rfl)
    · obtain ⟨ε, hε, a, -, h3, h4⟩ := hc β hβ
      exact ⟨ε, hε, (pair_mem_iff_apply hf hε).mp h3 ▸ h4⟩
  · rintro ⟨hm, hb⟩
    refine ⟨⟨hm.mem, fun z hz ↦ ?_⟩, hm.func, fun ε hε δ hδ a _ b _ h3 h4 ↦ ?_, fun β hβ ↦ ?_, hb⟩
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hm.func.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hs hb⟩
    · rw [(pair_mem_iff_apply hm.func (isOrdinal_aleph1In.isTransitive _ hε hδ)).mp h3,
        (pair_mem_iff_apply hm.func hε).mp h4]
      exact hm.lt ε hε δ hδ
    · obtain ⟨ε, hε, h3⟩ := hm.cofinal β hβ
      exact ⟨ε, hε, _, hs (apply_mem_codomain hm.func hε),
        (pair_mem_iff_apply hm.func hε).mpr rfl, h3⟩

theorem mem_suppSet {ν τ D : ZFSet.{u}} (hD : D ∈ M) : ZFSet.pair ν τ ∈ suppSet M D ↔
    ν ∈ aleph2In M ∧ τ ∈ ocaNames M D ∧ SuppIn M τ ν := by
  have hK := cntSubsetsIn_mem (fsDomain_mem (aleph2In_mem (M := M)))
  rw [suppSet, pair_mem_sep2]
  refine and_congr_right fun _ ↦ and_congr_right fun hτ ↦ ⟨fun h k _ v _ hkv t ht ↦ ?_,
    fun h k hk v hv hkv t ht ↦ h k (trans hD hk) v (trans hK hv) hkv t ht⟩
  obtain ⟨hk, hv⟩ := ZFSet.pair_mem_prod.mp (((mem_ocaNames hD).mp hτ).2.1 hkv)
  exact h k hk v hv hkv t ht

theorem mem_realAt_iff {E s i n : ZFSet.{u}} (hE : RealNames M E) (hi : i ∈ aleph2In M)
    (hn : n ∈ (ZFSet.omega : ZFSet.{u})) :
    n ∈ realAt E s i ↔ ∃ t ∈ s, ZFSet.pair (ZFSet.pair i n) t ∈ forceSet M E := by
  have h2 := aleph2In_mem (M := M)
  have hr := apply_mem_codomain hE.func hi
  have hrf := ((mem_ocaNames codeIndex_mem).mp hr).2
  have hc := pair_empty_mem_codeIndex hn
  have hv := apply_mem_codomain hrf hc
  rw [realAt, ZFSet.mem_sep, and_iff_right hn]
  constructor
  · rintro ⟨t, ht, hts⟩
    refine ⟨t, hts, pair_mem_sep2.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩, ?_, i, hi, n, hn, rfl, _,
      hr, (pair_mem_iff_apply hE.func hi).mpr rfl, _, hv, (pair_mem_iff_apply hrf hc).mpr rfl, ht⟩⟩
    exact ((mem_cntSubsetsIn (fsDomain_mem h2)).mp hv).2.1 ht
  · rintro ⟨t, hts, h⟩
    obtain ⟨-, -, i', -, n', -, he, r, -, h3, v, -, h4, h5⟩ := pair_mem_sep2.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain rfl := (pair_mem_iff_apply hE.func hi).mp h3
    obtain rfl := (pair_mem_iff_apply hrf hc).mp h4
    exact ⟨t, h5, hts⟩

end Sets

section Guess

variable {M W : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel W]
  {E g s α F : ZFSet.{u}} (hE : RealNames M E) (hM : M ⊆ W) (hs : s ∈ W) (hα : α ∈ aleph2In M)

include hE hM

theorem realIn_iff {i x : ZFSet.{u}} (hi : i ∈ aleph2In M) (hx : x ⊆ ZFSet.omega) :
    RealIn W (forceSet M E) s i x ↔ x = realAt E s i := by
  have hiW := hM (trans aleph2In_mem hi)
  constructor
  · intro h
    ext n
    have key (hn : n ∈ (ZFSet.omega : ZFSet.{u})) : n ∈ x ↔ n ∈ realAt E s i := by
      rw [h n hn, mem_realAt_iff hE hi hn]
      refine exists_congr fun t ↦ and_congr_right fun _ ↦ ⟨?_, fun h ↦
        ⟨_, pair_mem hiW (trans omega_mem hn), rfl, h⟩⟩
      rintro ⟨_, -, rfl, h⟩
      exact h
    exact ⟨fun hn ↦ (key (hx hn)).mp hn, fun hn ↦ (key (realAt_subset hn)).mpr hn⟩
  · rintro rfl n hn
    rw [mem_realAt_iff hE hi hn]
    refine exists_congr fun t ↦ and_congr_right fun _ ↦ ⟨fun h ↦
      ⟨_, pair_mem hiW (trans omega_mem hn), rfl, h⟩, ?_⟩
    rintro ⟨_, -, rfl, h⟩
    exact h

include hs hα

/-- **The meaning of the guess.** -/
theorem guessIn_iff (hgM : g ∈ M) {A : ZFSet.{u}} (hg : ZFSet.IsFunc (aleph2In M) A g)
    (hF : F ∈ W) : GuessIn W (forceSet M E) g s α F ↔ F = decode W E s α (apply g α) ∧
      ZFSet.IsFunc (powersetIn W ZFSet.omega) (powersetIn W ZFSet.omega) F := by
  have hω := omega_mem (M := W)
  have hαs := isOrdinal_aleph2In.isTransitive _ hα
  have hp {x : ZFSet.{u}} : x ∈ powersetIn W ZFSet.omega ↔ x ∈ W ∧ x ⊆ ZFSet.omega :=
    mem_powersetIn hω
  have h1 (z : ZFSet.{u}) : (∃ x ∈ W, ∃ y ∈ W, z = ZFSet.pair x y ∧
      (∀ k ∈ x, k ∈ (ZFSet.omega : ZFSet.{u})) ∧ (∀ k ∈ y, k ∈ (ZFSet.omega : ZFSet.{u})) ∧
        ∃ i ∈ α, ∃ j ∈ α, (∃ h ∈ W, ZFSet.pair α h ∈ g ∧ ZFSet.pair i j ∈ h) ∧
          RealIn W (forceSet M E) s i x ∧ RealIn W (forceSet M E) s j y) ↔
      z ∈ decode W E s α (apply g α) := by
    rw [decode, ZFSet.mem_sep]
    constructor
    · rintro ⟨x, hx, y, hy, rfl, hxs, hys, i, hi, j, hj, ⟨h, -, hh, hij⟩, h1, h2⟩
      obtain rfl := (pair_mem_iff_apply hg hα).mp hh
      refine ⟨ZFSet.pair_mem_prod.mpr ⟨hp.mpr ⟨hx, hxs⟩, hp.mpr ⟨hy, hys⟩⟩, i, hi, j, hj, hij, ?_⟩
      rw [(realIn_iff hE hM (hαs hi) hxs).mp h1, (realIn_iff hE hM (hαs hj) hys).mp h2]
    · rintro ⟨-, i, hi, j, hj, hij, rfl⟩
      have hh : ZFSet.pair α (apply g α) ∈ g := (pair_mem_iff_apply hg hα).mpr rfl
      refine ⟨_, hE.realAt_mem hM hs (hαs hi), _, hE.realAt_mem hM hs (hαs hj), rfl,
        fun _ h ↦ realAt_subset h, fun _ h ↦ realAt_subset h, i, hi, j, hj,
          ⟨_, hM (apply_mem hgM (trans aleph2In_mem hα)), hh, hij⟩, ?_, ?_⟩
      exacts [(realIn_iff hE hM (hαs hi) realAt_subset).mpr rfl,
        (realIn_iff hE hM (hαs hj) realAt_subset).mpr rfl]
  have hdW {z : ZFSet.{u}} (hz : z ∈ decode W E s α (apply g α)) : z ∈ W := by
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
    exact pair_mem (hp.mp hx).1 (hp.mp hy).1
  constructor
  · rintro ⟨h2, h3⟩
    have h4 : F = decode W E s α (apply g α) := by
      ext z
      exact ⟨fun hz ↦ (h1 z).mp ((h2 z (trans hF hz)).mp hz),
        fun hz ↦ (h2 z (hdW hz)).mpr ((h1 z).mpr hz)⟩
    refine ⟨h4, fun z hz ↦ (ZFSet.mem_sep.mp (h4 ▸ hz)).1, fun x hx ↦ ?_⟩
    obtain ⟨hxW, hxs⟩ := hp.mp hx
    obtain ⟨y, -, h5, h6⟩ := h3 x hxW fun _ h ↦ hxs h
    refine ⟨y, h5, fun y' h7 ↦ ?_⟩
    have h8 := (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp (h4 ▸ h7)).1).2
    exact h6 y' (hp.mp h8).1 h7
  · rintro ⟨h2, h3⟩
    refine ⟨fun z _ ↦ by rw [h1, h2], fun x hx hxs ↦ ?_⟩
    have hxp := hp.mpr ⟨hx, fun _ h ↦ hxs _ h⟩
    refine ⟨apply F x, (hp.mp (apply_mem_codomain h3 hxp)).1, (pair_mem_iff_apply h3 hxp).mpr rfl,
      fun y' _ h ↦ (pair_mem_iff_apply h3 hxp).mp h⟩

end Guess

end TopologyByExample.TrivialAutomorphisms
