/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.SplittingNumber

/-!
# CH and GCH consistency resolutions for Wave 7A set-theoretic topology problems

This module proves ten classical set-theoretic topology and cardinal-characteristic consistency
results under `CH` (`𝔠 = ℵ₁`) or `GCH` (`∀ κ ≥ ℵ₀, 2^κ = κ⁺`):

1. `TBE-OP-0376` (`GoodSpaceContinuumSize`, under CH): `ω₁` with the order topology is a good
   space (regular, `T₁`, countably compact, locally countable) of cardinality `ℵ₁ = 𝔠`.
2. `TBE-OP-0360` (`TallDominatingFamilyOmegaOneToOmegaSmall`, refuted under GCH): under `2^ℵ₁ = ℵ₂`,
   every family `F ⊆ (ω₁ → ℕ)` of size `< 2^ℵ₁` has size `≤ ℵ₁` and is diagonalized on `ω₁`.
3. `TBE-OP-0352` (`NormalSpaceExpExtentLeExpDensity`, under GCH): Jones's Lemma yields
   `2^|F| ≤ 2^d(X)` for every closed discrete subset `F` of a normal `T₁` space `X`; under GCH
   this forces `|F| ≤ d(X)`, hence `e(X) ≤ d(X)` and `2^{e(X)} ≤ 2^{d(X)}`.
4. `TBE-OP-2543` (`SeqCompactProductCardinalEqualsTower`, under CH) &
5. `TBE-OP-2952` (`SeqCompactProductCardinalEqualsSplitting`, under CH): countable products of
   sequentially compact spaces are sequentially compact (diagonal subsequence), while
   `Bool^(ℕ → Bool)` is not sequentially compact, giving `ℵ₁ ≤ μ ≤ 𝔠 = ℵ₁ = 𝔱 = 𝔰`.
6. `TBE-OP-2694` (`PartitionReapingNumberEqualsMaxReapingDominating`, under CH): every 2-coloring
   reaping family is a reaping family (`𝔯 ≤ 𝔯₂`), while infinite Ramsey's theorem for pairs gives
   `𝔯₂ ≤ 𝔠`, collapsing `𝔯₂ = ℵ₁ = max(𝔯, 𝔡)` under CH.
7. `TBE-OP-3845` (`NonMeagreAndDominatingEqContinuumImpliesKLusinSet`, under CH): transfinite
   `ω₁`-recursion constructs a `K`-Lusin set in `ℕ → ℕ` of size `ℵ₁ = 𝔠` meeting every `σ`-compact
   subset in a countable set.
8. `TBE-OP-3003` (`RudinD10PPointImpliesChainOfLengthContinuumPoint`, under CH): any `P`-point
   `u ∈ ℕ*` admits a strictly `⊆*`-decreasing `ω₁`-chain base whose clopens intersect to `{u}`.
9. `TBE-OP-2693` (`GeneralizedDominatingLeReapingBelowAlephOmega`, under GCH) &
10. `TBE-OP-1396` (`GeneralizedDominatingLeReapingAtAlephOne`, under GCH): for every regular
    successor cardinal `κ = ℵ_n` (`n ≥ 1`), `κ`-recursion splits any family of `≤ κ` sets of
    size `κ`, yielding `𝔡(κ) ≤ 2^κ = κ⁺ ≤ 𝔯(κ)`.

## Attribution

Antigravity (Google's Gemini 4 Neon) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave7A

private theorem mk_omegaOne : #(TopologyByExample.OmegaOne) = ℵ₁ := by
  have h1 : Cardinal.lift.{1, 0} #(TopologyByExample.OmegaOne) =
      Cardinal.lift.{1, 0} (ℵ₁ : Cardinal.{0}) := by
    have heq := Cardinal.lift_mk_eq'.mpr ⟨TopologyByExample.OmegaOne.mk.symm.toEquiv⟩
    rw [Cardinal.lift_uzero, Ordinal.cardinalMk_Iio, Ordinal.card_omega] at heq
    exact heq
  exact Cardinal.lift_injective h1

private theorem exists_surj_of_le {α β : Type} [Nonempty α] (h : #α ≤ #β) :
    ∃ f : β → α, Surjective f := by
  obtain ⟨g⟩ := (Cardinal.le_def α β).mp h
  exact ⟨Function.invFun g, Function.invFun_surjective g.injective⟩

/-! ### 1. `TBE-OP-0376`: Good space of size `𝔠` under CH -/

/-- Under CH (`𝔠 = ℵ₁`), `ω₁` is a good space of cardinality `𝔠` (`TBE-OP-0376`). -/
theorem goodSpaceContinuumSize_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    SetTheoreticFlagship.GoodSpaceContinuumSize := by
  refine ⟨TopologyByExample.OmegaOne, inferInstance, inferInstance, inferInstance, inferInstance,
    fun x => ⟨Set.Iic x, TopologyByExample.OmegaOne.isOpen_Iic x, Set.mem_Iic.mpr le_rfl,
      TopologyByExample.OmegaOne.countable_Iic x⟩,
    mk_omegaOne.trans hch.symm⟩

/-! ### 2. `TBE-OP-0360`: No dominating family of size `< 2^{ℵ₁}` in `ω₁ → ℕ` under GCH -/

/-- Under GCH, `2^{ℵ₁} = ℵ₂`, so every family of `< 2^{ℵ₁}` functions `ω₁ → ℕ` has size `≤ ℵ₁`
and is defeated by a Cantor diagonal (`TBE-OP-0360`). -/
theorem tallDominatingFamilyOmegaOneToOmegaSmall_not_of_gch
    (hgch : TopologyByExample.Cardinals.GCH.{0}) :
    ¬ Opit1SetTheoretic.TallDominatingFamilyOmegaOneToOmegaSmall := by
  rintro ⟨F, hFlt, hDom⟩
  rw [hgch ℵ₁ Cardinal.aleph0_lt_aleph_one.le] at hFlt
  have hFle : #F ≤ ℵ₁ := Order.lt_succ_iff.mp hFlt
  by_cases hne : F.Nonempty
  · have : Nonempty F := hne.to_subtype
    have hle : #F ≤ #TopologyByExample.OmegaOne := by rwa [mk_omegaOne]
    obtain ⟨e, he⟩ := exists_surj_of_le hle
    let g : TopologyByExample.OmegaOne → ℕ := fun α => (e α).val α + 1
    obtain ⟨f, hfF, hfg⟩ := hDom g
    obtain ⟨α, hα⟩ := he ⟨f, hfF⟩
    have h1 := hfg α
    simp only [g, hα] at h1
    omega
  · obtain ⟨f, hfF, _⟩ := hDom (fun _ => 0)
    exact hne ⟨f, hfF⟩

/-! ### 3. `TBE-OP-0352`: Generalized Jones's Lemma (`2^{e(X)} ≤ 2^{d(X)}`) under GCH -/

private theorem jones_lemma {X : Type} [TopologicalSpace X] [NormalSpace X]
    {D F : Set X} (hD : Dense D) (hFcl : IsClosed F) (hFdisc : IsDiscrete F) :
    (2 : Cardinal.{0}) ^ #F ≤ (2 : Cardinal.{0}) ^ #D := by
  have : DiscreteTopology F := isDiscrete_iff_discreteTopology.mp hFdisc
  have hSubCl : ∀ A : Set F, IsClosed (((↑) : F → X) '' A) := fun A =>
    hFcl.isClosedMap_subtypeVal A (isClosed_discrete A)
  have hSep : ∀ A : Set F, ∃ U V : Set X,
      IsOpen U ∧ IsOpen V ∧ (((↑) : F → X) '' A) ⊆ U ∧ (((↑) : F → X) '' Aᶜ) ⊆ V ∧
      Disjoint U V := fun A => by
    have hdisj : Disjoint (((↑) : F → X) '' A) (((↑) : F → X) '' Aᶜ) :=
      Set.disjoint_image_of_injective Subtype.val_injective disjoint_compl_right
    exact normal_separation (hSubCl A) (hSubCl Aᶜ) hdisj
  choose U V hUo hVo hAU hAV hUV using hSep
  let φ : Set F → Set D := fun A => {d : D | d.val ∈ U A}
  have hφinj : Injective φ := by
    intro A B hAB
    by_contra hne
    have hdiff : (A \ B).Nonempty ∨ (B \ A).Nonempty := by
      by_contra h
      push Not at h
      apply hne
      exact Set.Subset.antisymm (Set.sdiff_eq_empty.mp h.1) (Set.sdiff_eq_empty.mp h.2)
    have step : ∀ X₁ X₂ : Set F, φ X₁ = φ X₂ → (X₁ \ X₂).Nonempty → False := by
      intro X₁ X₂ heq ⟨x, hx1, hx2⟩
      have hxU : x.val ∈ U X₁ := hAU X₁ ⟨x, hx1, rfl⟩
      have hxV : x.val ∈ V X₂ := hAV X₂ ⟨x, hx2, rfl⟩
      have hopen : IsOpen (U X₁ ∩ V X₂) := (hUo X₁).inter (hVo X₂)
      obtain ⟨y, hyUV, hyD⟩ := hD.inter_open_nonempty (U X₁ ∩ V X₂) hopen ⟨x.val, hxU, hxV⟩
      have hmem1 : (⟨y, hyD⟩ : D) ∈ φ X₁ := hyUV.1
      rw [heq] at hmem1
      exact Set.disjoint_left.mp (hUV X₂) hmem1 hyUV.2
    rcases hdiff with h1 | h2
    · exact step A B hAB h1
    · exact step B A hAB.symm h2
  have hmk : #(Set F) ≤ #(Set D) := Cardinal.mk_le_of_injective hφinj
  simpa only [Cardinal.mk_set] using hmk

private theorem card_le_of_two_pow_le_of_gch (hgch : TopologyByExample.Cardinals.GCH.{0})
    {a b : Cardinal.{0}} (h : (2 : Cardinal.{0}) ^ a ≤ (2 : Cardinal.{0}) ^ b) : a ≤ b := by
  by_contra hlt
  push Not at hlt
  by_cases hb : (ℵ₀ : Cardinal.{0}) ≤ b
  · have hsucc : Order.succ b ≤ a := Order.succ_le_of_lt hlt
    have h1 : (2 : Cardinal.{0}) ^ b = Order.succ b := hgch b hb
    have h2 : (2 : Cardinal.{0}) ^ b < (2 : Cardinal.{0}) ^ a :=
      (h1.trans_le hsucc).trans_lt (Cardinal.cantor a)
    exact not_lt_of_ge h h2
  · push Not at hb
    obtain ⟨n, rfl⟩ := Cardinal.lt_aleph0.mp hb
    have ha : a < ℵ₀ := by
      by_contra hage
      push Not at hage
      have hfin : (2 : Cardinal.{0}) ^ (n : Cardinal.{0}) < ℵ₀ := by
        have hcast : (2 : Cardinal.{0}) ^ (n : Cardinal.{0}) = ((2 ^ n : ℕ) : Cardinal.{0}) := by
          norm_cast
        rw [hcast]
        exact Cardinal.lt_aleph0.mpr ⟨2 ^ n, rfl⟩
      have hinf : (ℵ₀ : Cardinal.{0}) ≤ (2 : Cardinal.{0}) ^ a :=
        hage.trans (Cardinal.cantor a).le
      exact not_lt_of_ge (hinf.trans h) hfin
    obtain ⟨m, rfl⟩ := Cardinal.lt_aleph0.mp ha
    have hpow : (2 ^ m : ℕ) ≤ 2 ^ n := by
      have hm : (2 : Cardinal.{0}) ^ (m : Cardinal.{0}) = ((2 ^ m : ℕ) : Cardinal.{0}) := by
        norm_cast
      have hn : (2 : Cardinal.{0}) ^ (n : Cardinal.{0}) = ((2 ^ n : ℕ) : Cardinal.{0}) := by
        norm_cast
      rw [hm, hn] at h
      exact Nat.cast_le.mp h
    have hmn : m ≤ n := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp hpow
    exact not_lt_of_ge (Nat.cast_le.mpr hmn) hlt

/-- Under GCH, every normal `T₁` space satisfies `2^{e(X)} ≤ 2^{d(X)}` (`TBE-OP-0352`). -/
theorem normalSpaceExpExtentLeExpDensity_of_gch
    (hgch : TopologyByExample.Cardinals.GCH.{0}) :
    CardinalInvariantsAndPartitions.NormalSpaceExpExtentLeExpDensity := by
  intro X _ _ _
  have hDne : ({κ : Cardinal.{0} | ∃ D : Set X, Dense D ∧ #D = κ}).Nonempty :=
    ⟨#X, Set.univ, dense_univ, Cardinal.mk_univ⟩
  obtain ⟨D, hD, hDcard⟩ := csInf_mem hDne
  have hext : topExtent X ≤ topDensity X := by
    apply csSup_le
    · refine ⟨0, ∅, isClosed_empty, isDiscrete_iff_discreteTopology.mpr inferInstance, ?_⟩
      simp
    · rintro κ ⟨F, hFcl, hFdisc, rfl⟩
      dsimp only [topDensity]
      rw [← hDcard]
      exact card_le_of_two_pow_le_of_gch hgch (jones_lemma hD hFcl hFdisc)
  exact Cardinal.power_le_power_left (by norm_num) hext

/-! ### 4 & 5. `TBE-OP-2543`, `TBE-OP-2952`: Van Douwen's `μ = 𝔱 = 𝔰` under CH -/

private theorem seqCompactSpace_pi_of_countable {I : Type} [Countable I]
    {X : I → Type} [∀ i, TopologicalSpace (X i)] [∀ i, SeqCompactSpace (X i)] :
    SeqCompactSpace (∀ i, X i) := by
  refine ⟨fun x _ => ?_⟩
  by_cases hne : Nonempty I
  · obtain ⟨e, he⟩ := exists_surjective_nat I
    have hstep : ∀ (n : ℕ) (φ : ℕ → ℕ), StrictMono φ →
        ∃ (σ : ℕ → ℕ) (y : X (e n)), StrictMono σ ∧
          Tendsto (fun k => x (φ (σ k)) (e n)) atTop (𝓝 y) := by
      intro n φ _
      obtain ⟨y, _, σ, hσ, hconv⟩ :=
        isSeqCompact_univ (x := fun k => x (φ k) (e n)) (fun _ => mem_univ _)
      exact ⟨σ, y, hσ, hconv⟩
    let nextStep : ℕ → {φ : ℕ → ℕ // StrictMono φ} → {φ : ℕ → ℕ // StrictMono φ} :=
      fun n prev =>
        ⟨prev.val ∘ Classical.choose (hstep n prev.val prev.property),
          prev.property.comp
            (Classical.choose_spec (Classical.choose_spec (hstep n prev.val prev.property))).1⟩
    let build : ℕ → {φ : ℕ → ℕ // StrictMono φ} :=
      Nat.rec ⟨id, strictMono_id⟩ nextStep
    have hbuild_conv : ∀ n : ℕ, ∃ y : X (e n),
        Tendsto (fun k => x ((build (n + 1)).val k) (e n)) atTop (𝓝 y) := fun n => by
      let prev := build n
      refine ⟨Classical.choose (Classical.choose_spec (hstep n prev.val prev.property)), ?_⟩
      exact (Classical.choose_spec (Classical.choose_spec (hstep n prev.val prev.property))).2
    have hbuild_sub : ∀ n m : ℕ, n ≤ m →
        ∃ τ : ℕ → ℕ, StrictMono τ ∧ (build m).val = (build n).val ∘ τ := by
      intro n m hnm
      induction hnm with
      | refl => exact ⟨id, strictMono_id, rfl⟩
      | @step k _ ih =>
        obtain ⟨τ, hτ, hτeq⟩ := ih
        let prev := build k
        let σ := Classical.choose (hstep k prev.val prev.property)
        have hσ : StrictMono σ :=
          (Classical.choose_spec (Classical.choose_spec (hstep k prev.val prev.property))).1
        refine ⟨τ ∘ σ, hτ.comp hσ, ?_⟩
        change prev.val ∘ σ = (build n).val ∘ (τ ∘ σ)
        rw [hτeq]; rfl
    let ψ : ℕ → ℕ := fun k => (build k).val k
    have hψmono : StrictMono ψ := by
      refine strictMono_nat_of_lt_succ fun k => ?_
      obtain ⟨τ, hτ, hτeq⟩ := hbuild_sub k (k + 1) (Nat.le_succ k)
      change (build k).val k < (build (k + 1)).val (k + 1)
      rw [hτeq]
      exact (build k).property (lt_of_lt_of_le (Nat.lt_succ_self k) (hτ.id_le (k + 1)))
    have hcoord : ∀ n : ℕ, ∃ y : X (e n), Tendsto (fun k => x (ψ k) (e n)) atTop (𝓝 y) := by
      intro n
      obtain ⟨y, hy⟩ := hbuild_conv n
      refine ⟨y, ?_⟩
      have htail : ∀ k : ℕ, ∃ j : ℕ, k + (n + 1) ≤ j ∧
          ψ (k + (n + 1)) = (build (n + 1)).val j := by
        intro k
        obtain ⟨τ, hτ, hτeq⟩ := hbuild_sub (n + 1) (k + (n + 1)) (Nat.le_add_left _ _)
        refine ⟨τ (k + (n + 1)), hτ.id_le _, ?_⟩
        change (build (k + (n + 1))).val (k + (n + 1)) = _
        rw [hτeq]; rfl
      choose j hjle hjeq using htail
      have hjtop : Tendsto j atTop atTop :=
        tendsto_atTop_mono hjle (tendsto_add_atTop_nat (n + 1))
      have hshift : Tendsto (fun k => x (ψ (k + (n + 1))) (e n)) atTop (𝓝 y) := by
        have := hy.comp hjtop
        simpa only [Function.comp_def, ← hjeq] using this
      exact (tendsto_add_atTop_iff_nat (n + 1)).mp hshift
    have hall : ∀ i : I, ∃ y : X i, Tendsto (fun k => x (ψ k) i) atTop (𝓝 y) := fun i => by
      obtain ⟨n, rfl⟩ := he i
      exact hcoord n
    choose y hy using hall
    exact ⟨y, mem_univ _, ψ, hψmono, tendsto_pi_nhds.mpr hy⟩
  · have : IsEmpty I := not_nonempty_iff.mp hne
    exact ⟨fun i => isEmptyElim i, mem_univ _, id, strictMono_id,
      tendsto_pi_nhds.mpr fun i => isEmptyElim i⟩

private theorem not_seqCompactSpace_bool_pow_cantor :
    ¬ SeqCompactSpace ((ℕ → Bool) → Bool) := by
  intro hsc
  classical
  let seq : ℕ → ((ℕ → Bool) → Bool) := fun k f => f k
  obtain ⟨y, _, φ, hφ, hconv⟩ := hsc.isSeqCompact_univ (x := seq) (fun _ => mem_univ _)
  let f : ℕ → Bool := fun n =>
    if h : ∃ m : ℕ, φ m = n then decide (Classical.choose h % 2 = 0) else false
  have hf : ∀ m : ℕ, f (φ m) = decide (m % 2 = 0) := fun m => by
    have hex : ∃ m' : ℕ, φ m' = φ m := ⟨m, rfl⟩
    simp only [f, dite_eq_left hex]
    have hch : Classical.choose hex = m := hφ.injective (Classical.choose_spec hex)
    rw [hch]
  have hconv_f : Tendsto (fun m => f (φ m)) atTop (𝓝 (y f)) :=
    (tendsto_pi_nhds.mp hconv) f
  rw [nhds_discrete, tendsto_pure] at hconv_f
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp hconv_f
  have heven := hN (2 * N) (by omega)
  have hodd := hN (2 * N + 1) (by omega)
  rw [hf (2 * N)] at heven
  rw [hf (2 * N + 1)] at hodd
  have h0 : (2 * N) % 2 = 0 := by omega
  have h1 : (2 * N + 1) % 2 = 1 := by omega
  rw [h0] at heven
  rw [h1] at hodd
  have hev' : true = y f := by simpa only [decide_true] using heven
  have hod' : false = y f := by simpa only [show ¬(1 = 0) by decide, decide_false] using hodd
  exact Bool.noConfusion (hev'.trans hod'.symm)

private theorem seqCompactProductCardinal_eq_aleph_one_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    EncyclopediaAndHandbook.seqCompactProductCardinal = ℵ₁ := by
  have hwitness : (𝔠 : Cardinal.{0}) ∈
      {κ : Cardinal.{0} |
        ∃ (I : Type) (X : I → Type) (_ : ∀ i, TopologicalSpace (X i)),
          #I = κ ∧ (∀ i, T35Space (X i) ∧ SeqCompactSpace (X i)) ∧
          ¬ SeqCompactSpace (∀ i, X i)} := by
    refine ⟨ℕ → Bool, fun _ => Bool, fun _ => inferInstance, ?_,
      fun _ => ⟨inferInstance, inferInstance⟩, not_seqCompactSpace_bool_pow_cantor⟩
    simp only [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_bool, Cardinal.mk_nat,
      Cardinal.two_power_aleph0]
  have hle : EncyclopediaAndHandbook.seqCompactProductCardinal ≤ ℵ₁ :=
    (csInf_le' hwitness).trans hch.le
  have hge : ℵ₁ ≤ EncyclopediaAndHandbook.seqCompactProductCardinal := by
    refine le_csInf ⟨𝔠, hwitness⟩ ?_
    rintro κ ⟨I, X, hτ, rfl, hprops, hnot⟩
    by_contra hlt
    push Not at hlt
    have hle0 : #I ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
    have : Countable I := Cardinal.mk_le_aleph0_iff.mp hle0
    have : ∀ i, SeqCompactSpace (X i) := fun i => (hprops i).2
    exact hnot seqCompactSpace_pi_of_countable
  exact le_antisymm hle hge

/-- Under CH (`𝔠 = ℵ₁`), van Douwen's cardinal `μ` equals `𝔱` (`TBE-OP-2543`). -/
theorem seqCompactProductCardinalEqualsTower_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    EncyclopediaAndHandbook.SeqCompactProductCardinalEqualsTower := by
  have ht : TopologyByExample.towerNumber = ℵ₁ :=
    le_antisymm (TopologyByExample.towerNumber_le_continuum.trans hch.le)
      TopologyByExample.aleph_one_le_towerNumber
  rw [EncyclopediaAndHandbook.SeqCompactProductCardinalEqualsTower,
    seqCompactProductCardinal_eq_aleph_one_of_ch hch, ht]

/-- Under CH (`𝔠 = ℵ₁`), van Douwen's cardinal `μ` equals `𝔰` (`TBE-OP-2952`). -/
theorem seqCompactProductCardinalEqualsSplitting_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    EncyclopediaAndHandbook.SeqCompactProductCardinalEqualsSplitting := by
  have hs : CardinalCharacteristics.splittingNumber = ℵ₁ :=
    le_antisymm (CardinalCharacteristics.splittingNumber_le_continuum.trans hch.le)
      CardinalCharacteristics.aleph_one_le_splittingNumber
  rw [EncyclopediaAndHandbook.SeqCompactProductCardinalEqualsSplitting,
    seqCompactProductCardinal_eq_aleph_one_of_ch hch, hs]

/-! ### 6. `TBE-OP-2694`: Partition reaping number `𝔯₂ = max(𝔯, 𝔡)` under CH -/

private theorem ramsey_pairs_bool (c : ℕ → ℕ → Bool) :
    ∃ (A : Set ℕ) (b : Bool), A.Infinite ∧
      ∀ x ∈ A, ∀ y ∈ A, x < y → c x y = b := by
  have hstep : ∀ S : Set ℕ, S.Infinite →
      ∃ (a : ℕ) (b : Bool) (S' : Set ℕ),
        a ∈ S ∧ S' ⊆ S ∧ S'.Infinite ∧ ∀ y ∈ S', a < y ∧ c a y = b := by
    intro S hS
    obtain ⟨a, ha⟩ := hS.nonempty
    let T := {y ∈ S | a < y}
    have hTinf : T.Infinite := by
      have hsub : S \ (Finset.range (a + 1) : Set ℕ) ⊆ T := fun y ⟨hyS, hynot⟩ => by
        refine ⟨hyS, ?_⟩
        simp only [Finset.mem_coe, Finset.mem_range] at hynot
        omega
      exact (hS.sdiff (Finset.finite_toSet _)).mono hsub
    have hunion : T = {y ∈ T | c a y = true} ∪ {y ∈ T | c a y = false} := by
      ext y; cases h : c a y <;> simp [h]
    rcases Set.infinite_union.mp (hunion ▸ hTinf) with htr | hfl
    · exact ⟨a, true, {y ∈ T | c a y = true}, ha, fun _ hy => hy.1.1, htr,
        fun _ hy => ⟨hy.1.2, hy.2⟩⟩
    · exact ⟨a, false, {y ∈ T | c a y = false}, ha, fun _ hy => hy.1.1, hfl,
        fun _ hy => ⟨hy.1.2, hy.2⟩⟩
  let nextS : {S : Set ℕ // S.Infinite} → {S : Set ℕ // S.Infinite} := fun prev =>
    ⟨Classical.choose (Classical.choose_spec (Classical.choose_spec
        (hstep prev.val prev.property))),
      (Classical.choose_spec (Classical.choose_spec (Classical.choose_spec
        (hstep prev.val prev.property)))).2.2.1⟩
  let seq : ℕ → {S : Set ℕ // S.Infinite} :=
    Nat.rec ⟨Set.univ, Set.infinite_univ⟩ (fun _ prev => nextS prev)
  let a : ℕ → ℕ := fun n => Classical.choose (hstep (seq n).val (seq n).property)
  let b : ℕ → Bool := fun n =>
    Classical.choose (Classical.choose_spec (hstep (seq n).val (seq n).property))
  have ha_mem : ∀ n, a n ∈ (seq n).val := fun n =>
    (Classical.choose_spec (Classical.choose_spec (Classical.choose_spec
      (hstep (seq n).val (seq n).property)))).1
  have hsub_step : ∀ n, (seq (n + 1)).val ⊆ (seq n).val := fun n =>
    (Classical.choose_spec (Classical.choose_spec (Classical.choose_spec
      (hstep (seq n).val (seq n).property)))).2.1
  have hprop_step : ∀ n, ∀ y ∈ (seq (n + 1)).val, a n < y ∧ c (a n) y = b n := fun n =>
    (Classical.choose_spec (Classical.choose_spec (Classical.choose_spec
      (hstep (seq n).val (seq n).property)))).2.2.2
  have hanti : ∀ m n, m ≤ n → (seq n).val ⊆ (seq m).val := by
    intro m n hmn
    induction hmn with
    | refl => exact Subset.rfl
    | @step k _ ih => exact (hsub_step k).trans ih
  have hpair : ∀ m n, m < n → a m < a n ∧ c (a m) (a n) = b m := fun m n hmn =>
    hprop_step m (a n) (hanti (m + 1) n hmn (ha_mem n))
  have hamono : StrictMono a := fun _ _ h => (hpair _ _ h).1
  have hsplit : (Set.univ : Set ℕ) = {n | b n = true} ∪ {n | b n = false} := by
    ext n; cases h : b n <;> simp [h]
  rcases Set.infinite_union.mp (hsplit ▸ Set.infinite_univ) with htr | hfl
  · refine ⟨a '' {n | b n = true}, true, htr.image hamono.injective.injOn, ?_⟩
    rintro _ ⟨m, hm, rfl⟩ _ ⟨n, hn, rfl⟩ hlt
    have hmn : m < n := hamono.lt_iff_lt.mp hlt
    rw [(hpair m n hmn).2, hm]
  · refine ⟨a '' {n | b n = false}, false, hfl.image hamono.injective.injOn, ?_⟩
    rintro _ ⟨m, hm, rfl⟩ _ ⟨n, hn, rfl⟩ hlt
    have hmn : m < n := hamono.lt_iff_lt.mp hlt
    rw [(hpair m n hmn).2, hm]

private theorem openProblems_dominatingNumber_eq_aleph_one_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    OpenProblems.dominatingNumber = ℵ₁ := by
  have hw : (𝔠 : Cardinal.{0}) ∈
      {κ : Cardinal.{0} | ∃ F : Set (ℕ → ℕ), #F = κ ∧
        ∀ g : ℕ → ℕ, ∃ f ∈ F, EventuallyLeNat g f} := by
    refine ⟨Set.univ, ?_, fun g => ⟨g, mem_univ _, 0, fun _ _ => le_rfl⟩⟩
    simp only [Cardinal.mk_univ, Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_nat,
      Cardinal.aleph0_power_aleph0]
  have hle : OpenProblems.dominatingNumber ≤ ℵ₁ := (csInf_le' hw).trans hch.le
  have hge : ℵ₁ ≤ OpenProblems.dominatingNumber := by
    refine le_csInf ⟨𝔠, hw⟩ ?_
    rintro κ ⟨F, rfl, hdom⟩
    by_contra hlt
    push Not at hlt
    have hle0 : #F ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
    have : Countable F := Cardinal.mk_le_aleph0_iff.mp hle0
    by_cases hne : F.Nonempty
    · have : Nonempty F := hne.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat F
      let g : ℕ → ℕ := fun n => (∑ i ∈ Finset.range (n + 1), (e i).val n) + 1
      obtain ⟨f, hfF, N, hN⟩ := hdom g
      obtain ⟨i, hi⟩ := he ⟨f, hfF⟩
      have h1 := hN (max N i) (le_max_left _ _)
      have hmem : i ∈ Finset.range (max N i + 1) :=
        Finset.mem_range.mpr (Nat.lt_succ_of_le (le_max_right _ _))
      have hsum : (e i).val (max N i) ≤
          ∑ j ∈ Finset.range (max N i + 1), (e j).val (max N i) :=
        Finset.single_le_sum (f := fun j => (e j).val (max N i)) (fun _ _ => Nat.zero_le _) hmem
      have heq : (e i).val = f := congrArg Subtype.val hi
      rw [heq] at hsum
      have hg : g (max N i) = (∑ j ∈ Finset.range (max N i + 1), (e j).val (max N i)) + 1 := rfl
      omega
    · obtain ⟨f, hfF, _⟩ := hdom (fun _ => 0)
      exact hne ⟨f, hfF⟩
  exact le_antisymm hle hge

/-- Under CH (`𝔠 = ℵ₁`), `𝔯₂ = max(𝔯, 𝔡)` (`TBE-OP-2694`). -/
theorem partitionReapingNumberEqualsMaxReapingDominating_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PorterWoodsMonkSetTheory.PartitionReapingNumberEqualsMaxReapingDominating := by
  dsimp only [PorterWoodsMonkSetTheory.PartitionReapingNumberEqualsMaxReapingDominating]
  have hr : CardinalCharacteristics.reapingNumber = ℵ₁ :=
    le_antisymm (CardinalCharacteristics.reapingNumber_le_continuum.trans hch.le)
      CardinalCharacteristics.aleph_one_le_reapingNumber
  have hd : OpenProblems.dominatingNumber = ℵ₁ :=
    openProblems_dominatingNumber_eq_aleph_one_of_ch hch
  rw [hr, hd, max_self]
  let S := {κ : Cardinal.{0} | ∃ ℋ : Set (Set ℕ), #ℋ = κ ∧ (∀ A ∈ ℋ, A.Infinite) ∧
    ∀ c : ℕ → ℕ → Bool, ∃ A ∈ ℋ, ∃ (b : Bool) (F : Finset ℕ),
      ∀ x ∈ A, ∀ y ∈ A, x ∉ F → y ∉ F → x < y → c x y = b}
  have hw : #{A : Set ℕ | A.Infinite} ∈ S := by
    refine ⟨{A : Set ℕ | A.Infinite}, rfl, fun _ hA => hA, fun c => ?_⟩
    obtain ⟨A, b, hA, hmono⟩ := ramsey_pairs_bool c
    exact ⟨A, hA, b, ∅, fun x hx y hy _ _ hlt => hmono x hx y hy hlt⟩
  have hle : sInf S ≤ ℵ₁ := by
    refine (csInf_le' hw).trans ?_
    exact ((Cardinal.mk_set_le _).trans (by rw [Cardinal.mk_set_nat])).trans hch.le
  have hge : ℵ₁ ≤ sInf S := by
    refine le_csInf ⟨_, hw⟩ ?_
    rintro κ ⟨ℋ, rfl, hinf, hram⟩
    have hreap : CardinalCharacteristics.IsReapingFamily ℋ := by
      refine ⟨hinf, ?_⟩
      rintro ⟨X, _, hsplits⟩
      classical
      let c : ℕ → ℕ → Bool := fun _ y => decide (y ∈ X)
      obtain ⟨A, hA, b, F, hmono⟩ := hram c
      have hAF : (A \ (F : Set ℕ)).Infinite := (hinf A hA).sdiff (Finset.finite_toSet F)
      obtain ⟨x₀, hx₀A, hx₀F⟩ := hAF.nonempty
      cases b
      · have hsub : A ∩ X ⊆ (F : Set ℕ) ∪ (Finset.range (x₀ + 1) : Set ℕ) := by
          intro y ⟨hyA, hyX⟩
          by_contra hnot
          simp only [mem_union, Finset.mem_coe, Finset.mem_range, not_or] at hnot
          have hlt : x₀ < y := by omega
          have hfalse := hmono x₀ hx₀A y hyA hx₀F hnot.1 hlt
          simp [c, hyX] at hfalse
        exact (hsplits A hA).1 (((Finset.finite_toSet F).union (Finset.finite_toSet _)).subset hsub)
      · have hsub : A \ X ⊆ (F : Set ℕ) ∪ (Finset.range (x₀ + 1) : Set ℕ) := by
          intro y ⟨hyA, hyX⟩
          by_contra hnot
          simp only [mem_union, Finset.mem_coe, Finset.mem_range, not_or] at hnot
          have hlt : x₀ < y := by omega
          have htrue := hmono x₀ hx₀A y hyA hx₀F hnot.1 hlt
          simp [c, hyX] at htrue
        exact (hsplits A hA).2 (((Finset.finite_toSet F).union (Finset.finite_toSet _)).subset hsub)
    exact CardinalCharacteristics.aleph_one_le_reapingNumber.trans
      (CardinalCharacteristics.reapingNumber_le_of_witness hreap)
  exact le_antisymm hle hge

/-! ### 7. `TBE-OP-3845`: `K`-Lusin set in `ℕ → ℕ` under CH -/

private theorem exists_strict_dom_countable (S : Set (ℕ → ℕ)) (hS : S.Countable) :
    ∃ g : ℕ → ℕ, ∀ f ∈ S, ∃ N : ℕ, ∀ n ≥ N, f n < g n := by
  by_cases hne : S.Nonempty
  · have : Countable S := hS.to_subtype
    have : Nonempty S := hne.to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat S
    refine ⟨fun n => (∑ i ∈ Finset.range (n + 1), (e i).val n) + 1, fun f hf => ?_⟩
    obtain ⟨i, hi⟩ := he ⟨f, hf⟩
    refine ⟨i, fun n hn => ?_⟩
    have hmem : i ∈ Finset.range (n + 1) := Finset.mem_range.mpr (Nat.lt_succ_of_le hn)
    have hsum : (e i).val n ≤ ∑ j ∈ Finset.range (n + 1), (e j).val n :=
      Finset.single_le_sum (f := fun j => (e j).val n) (fun _ _ => Nat.zero_le _) hmem
    have heq : (e i).val = f := congrArg Subtype.val hi
    rw [heq] at hsum
    dsimp only
    omega
  · exact ⟨fun _ => 0, fun f hf => (hne ⟨f, hf⟩).elim⟩

private theorem compact_nat_fun_bdd {K : Set (ℕ → ℕ)} (hK : IsCompact K) :
    ∃ g : ℕ → ℕ, ∀ f ∈ K, ∀ n : ℕ, f n ≤ g n := by
  have hfin : ∀ n : ℕ, ((fun f : ℕ → ℕ => f n) '' K).Finite := fun n =>
    (hK.image (continuous_apply n)).finite_of_discrete
  refine ⟨fun n => (hfin n).toFinset.sup id, fun f hf n => ?_⟩
  exact Finset.le_sup (f := id) ((hfin n).mem_toFinset.mpr ⟨f, hf, rfl⟩)

/-- Under CH (`𝔠 = ℵ₁`), Baire space `ℕ → ℕ` contains a `K`-Lusin set of size `𝔠`
(`TBE-OP-3845`). -/
theorem nonMeagreAndDominatingEqContinuumImpliesKLusinSet_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PorterWoodsMonkSetTheory.NonMeagreAndDominatingEqContinuumImpliesKLusinSet := by
  intro _ _
  have hmk : #(ℕ → ℕ) = #TopologyByExample.OmegaOne := by
    simp only [mk_omegaOne, Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_nat,
      Cardinal.aleph0_power_aleph0, hch]
  obtain ⟨e⟩ := Cardinal.eq.mp hmk.symm
  let x : TopologyByExample.OmegaOne → (ℕ → ℕ) :=
    WellFoundedLT.fix fun α ih =>
      let S : Set (ℕ → ℕ) :=
        (e '' Set.Iio α) ∪ Set.range (fun β : Set.Iio α => ih β.val β.property)
      have hSc : S.Countable := by
        have hIio := TopologyByExample.OmegaOne.countable_Iio α
        have : Countable (Set.Iio α) := hIio.to_subtype
        exact (hIio.image e).union (Set.countable_range _)
      Classical.choose (exists_strict_dom_countable S hSc)
  have hx_dom : ∀ α β : TopologyByExample.OmegaOne, β < α →
      (∃ N, ∀ n ≥ N, e β n < x α n) ∧ (∃ N, ∀ n ≥ N, x β n < x α n) := by
    intro α β hβα
    have hspec := Classical.choose_spec
      (exists_strict_dom_countable
        ((e '' Set.Iio α) ∪ Set.range (fun γ : Set.Iio α => x γ.val))
        (by
          have hIio := TopologyByExample.OmegaOne.countable_Iio α
          have : Countable (Set.Iio α) := hIio.to_subtype
          exact (hIio.image e).union (Set.countable_range _)))
    have hxα : x α = Classical.choose
      (exists_strict_dom_countable
        ((e '' Set.Iio α) ∪ Set.range (fun γ : Set.Iio α => x γ.val))
        (by
          have hIio := TopologyByExample.OmegaOne.countable_Iio α
          have : Countable (Set.Iio α) := hIio.to_subtype
          exact (hIio.image e).union (Set.countable_range _))) := by
      conv_lhs => unfold x
      rw [WellFoundedLT.fix_eq]
    rw [hxα]
    exact ⟨hspec (e β) (Or.inl ⟨β, hβα, rfl⟩), hspec (x β) (Or.inr ⟨⟨β, hβα⟩, rfl⟩)⟩
  have hx_inj : Injective x := by
    intro α β hab
    rcases lt_trichotomy α β with hlt | heq | hgt
    · obtain ⟨N, hN⟩ := (hx_dom β α hlt).2
      have := hN N le_rfl
      rw [hab] at this
      exact (lt_irrefl _ this).elim
    · exact heq
    · obtain ⟨N, hN⟩ := (hx_dom α β hgt).2
      have := hN N le_rfl
      rw [hab] at this
      exact (lt_irrefl _ this).elim
  refine ⟨Set.range x, ?_, fun K hK => ?_⟩
  · rw [Cardinal.mk_range_eq x hx_inj, mk_omegaOne, hch]
  · rw [Set.inter_iUnion]
    refine Set.countable_iUnion fun n => ?_
    obtain ⟨g, hg⟩ := compact_nat_fun_bdd (hK n)
    let β₀ : TopologyByExample.OmegaOne := e.symm g
    have hsub : Set.range x ∩ K n ⊆ x '' Set.Iic β₀ := by
      rintro _ ⟨⟨α, rfl⟩, hαK⟩
      refine ⟨α, ?_, rfl⟩
      by_contra hnot
      have hlt : β₀ < α := lt_of_not_ge hnot
      obtain ⟨N, hN⟩ := (hx_dom α β₀ hlt).1
      have h1 : e β₀ N < x α N := hN N le_rfl
      have h2 : x α N ≤ g N := hg (x α) hαK N
      have h3 : e β₀ = g := e.apply_symm_apply g
      rw [h3] at h1
      omega
    exact ((TopologyByExample.OmegaOne.countable_Iic β₀).image x).mono hsub

/-! ### 8. `TBE-OP-3003`: P-point implies `𝔠`-chain point in `ℕ*` under CH -/

private theorem pPoint_pseudoIntersection_countable {u : Ultrafilter ℕ}
    (hu : TopologyByExample.SetTheory.IsPPointUltrafilter u)
    (A : ℕ → Set ℕ) (hA : ∀ n, A n ∈ u) :
    ∃ B ∈ u, ∀ n, (B \ A n).Finite := by
  let C : ℕ → Set ℕ := fun n => ⋂ k ≤ n, A k
  have hCmem : ∀ n, C n ∈ u := fun n => by
    have hfin : (Set.Iic n).Finite := Set.finite_Iic n
    exact (Filter.biInter_mem hfin).mpr fun k _ => hA k
  have hCanti : ∀ m n, m ≤ n → C n ⊆ C m := fun m n hmn x hx =>
    Set.mem_iInter₂.mpr fun k (hk : k ≤ m) => Set.mem_iInter₂.mp hx k (le_trans hk hmn)
  by_cases hI : (⋂ n, C n) ∈ u
  · refine ⟨⋂ n, C n, hI, fun n => ?_⟩
    have hsub : (⋂ m, C m) ⊆ A n := fun x hx =>
      Set.mem_iInter₂.mp (Set.mem_iInter.mp hx n) n le_rfl
    rw [Set.sdiff_eq_empty.mpr hsub]
    exact Set.finite_empty
  · let P : ℕ → Set ℕ
      | 0 => (⋂ n, C n) ∪ (C 0)ᶜ
      | n + 1 => C n \ C (n + 1)
    have hPpart : TopologyByExample.SetTheory.IsIndexedPartition P := by
      refine ⟨?_, ?_⟩
      · ext x
        simp only [mem_iUnion, mem_univ, iff_true]
        by_cases hall : ∀ n, x ∈ C n
        · exact ⟨0, Or.inl (mem_iInter.mpr hall)⟩
        · push Not at hall
          classical
          let m := Nat.find hall
          have hm : x ∉ C m := Nat.find_spec hall
          cases hmeq : m with
          | zero =>
            rw [hmeq] at hm
            exact ⟨0, Or.inr hm⟩
          | succ k =>
            have hk : x ∈ C k := not_not.mp (Nat.find_min hall (by omega))
            rw [hmeq] at hm
            exact ⟨k + 1, hk, hm⟩
      · intro m n hne
        ext x
        simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
        intro hxm hxn
        cases m with
        | zero =>
          cases n with
          | zero => exact hne rfl
          | succ k =>
            rcases hxm with hall | hc0
            · exact hxn.2 (mem_iInter.mp hall (k + 1))
            · exact hc0 (hCanti 0 k (Nat.zero_le k) hxn.1)
        | succ j =>
          cases n with
          | zero =>
            rcases hxn with hall | hc0
            · exact hxm.2 (mem_iInter.mp hall (j + 1))
            · exact hc0 (hCanti 0 j (Nat.zero_le j) hxm.1)
          | succ k =>
            rcases lt_or_gt_of_ne (fun h => hne (congrArg Nat.succ h)) with hlt | hgt
            · exact hxm.2 (hCanti (j + 1) k hlt hxn.1)
            · exact hxn.2 (hCanti (k + 1) j hgt hxm.1)
    have hPnot : ∀ n, P n ∉ u := by
      intro n
      cases n with
      | zero =>
        intro hmem
        rcases Ultrafilter.union_mem_iff.mp hmem with h1 | h2
        · exact hI h1
        · exact Ultrafilter.compl_notMem_iff.mpr (hCmem 0) h2
      | succ k =>
        intro hmem
        have hsub : P (k + 1) ⊆ (C (k + 1))ᶜ := fun _ hx => hx.2
        exact Ultrafilter.compl_notMem_iff.mpr (hCmem (k + 1)) (Filter.mem_of_superset hmem hsub)
    rcases hu.2 P hPpart with ⟨n, hn, _⟩ | ⟨B, hBu, hBfin⟩
    · exact (hPnot n hn).elim
    · refine ⟨B, hBu, fun n => ?_⟩
      have hsub : B \ A n ⊆ ⋃ k ≤ n, (B ∩ P k) := by
        intro x ⟨hxB, hxAn⟩
        have hxCn : x ∉ C n := fun h => hxAn (Set.mem_iInter₂.mp h n le_rfl)
        have hex : ∃ m, x ∉ C m := ⟨n, hxCn⟩
        classical
        let m := Nat.find hex
        have hmle : m ≤ n := Nat.find_min' hex hxCn
        have hm : x ∉ C m := Nat.find_spec hex
        cases hmeq : m with
        | zero =>
          rw [hmeq] at hm
          exact Set.mem_iUnion₂.mpr ⟨0, Nat.zero_le n, ⟨hxB, Or.inr hm⟩⟩
        | succ k =>
          have hk : x ∈ C k := not_not.mp (Nat.find_min hex (by omega))
          rw [hmeq] at hm
          exact Set.mem_iUnion₂.mpr ⟨k + 1, hmeq ▸ hmle, ⟨hxB, hk, hm⟩⟩
      exact ((Set.finite_Iic n).biUnion fun k _ => hBfin k).subset hsub

private theorem split_infinite_in_ultrafilter {u : Ultrafilter ℕ}
    (hfree : TopologyByExample.SetTheory.IsFreeUltrafilter u) {B : Set ℕ} (hBu : B ∈ u) :
    ∃ B' ∈ u, B' ⊆ B ∧ (B \ B').Infinite := by
  have hBinf : B.Infinite := by
    intro hfin
    have hcof : Bᶜ ∈ (u : Filter ℕ) := hfree (Filter.mem_cofinite.mpr (by simpa))
    exact Ultrafilter.compl_notMem_iff.mpr hBu hcof
  let f : ℕ → ℕ := Nat.nth (· ∈ B)
  have hf_inj : Injective f := Nat.nth_injective hBinf
  have hf_mem : ∀ k, f k ∈ B := fun k => Nat.nth_mem_of_infinite hBinf k
  let B0 : Set ℕ := f '' {k : ℕ | k % 2 = 0}
  let B1 : Set ℕ := B \ B0
  have hB0sub : B0 ⊆ B := by rintro _ ⟨k, _, rfl⟩; exact hf_mem k
  have hB0inf : B0.Infinite :=
    (Set.infinite_of_injective_forall_mem (f := fun k => 2 * k)
      (fun a b h => by dsimp only at h; omega) (fun k => by simp)).image hf_inj.injOn
  have hB1inf : B1.Infinite := by
    have hsub : f '' {k : ℕ | k % 2 = 1} ⊆ B1 := by
      rintro _ ⟨k, hk, rfl⟩
      refine ⟨hf_mem k, ?_⟩
      rintro ⟨j, hj, hfj⟩
      have hjk := hf_inj hfj
      change k % 2 = 1 at hk
      change j % 2 = 0 at hj
      omega
    exact ((Set.infinite_of_injective_forall_mem (f := fun k => 2 * k + 1)
      (fun a b h => by dsimp only at h; omega) (fun k => by simp)).image hf_inj.injOn).mono hsub
  have hunion : B = B0 ∪ B1 := (Set.union_sdiff_cancel hB0sub).symm
  rcases Ultrafilter.union_mem_iff.mp (hunion ▸ hBu) with h0 | h1
  · exact ⟨B0, h0, hB0sub, hB1inf⟩
  · refine ⟨B1, h1, Set.sdiff_subset, ?_⟩
    have hsub : B0 ⊆ B \ B1 := fun x hx => ⟨hB0sub hx, fun h => h.2 hx⟩
    exact hB0inf.mono hsub

private theorem exists_free_ultrafilter_of_infinite {S : Set ℕ} (hS : S.Infinite) :
    ∃ q : BetaNatRemainder, S ∈ q.val := by
  have hne : (Filter.cofinite ⊓ 𝓟 S).NeBot := by
    rw [Filter.inf_principal_neBot_iff]
    intro T hT
    have hTc : Tᶜ.Finite := Filter.mem_cofinite.mp hT
    obtain ⟨x, hxS, hxT⟩ := (hS.sdiff hTc).nonempty
    exact ⟨x, not_not.mp hxT, hxS⟩
  let q : Ultrafilter ℕ := Ultrafilter.of (Filter.cofinite ⊓ 𝓟 S)
  have hqle : (q : Filter ℕ) ≤ Filter.cofinite ⊓ 𝓟 S := Ultrafilter.of_le _
  refine ⟨⟨q, hqle.trans inf_le_left⟩, ?_⟩
  exact (hqle.trans inf_le_right) (Filter.mem_principal_self S)

/-- Under CH (`𝔠 = ℵ₁`), any `P`-point in `ℕ*` is the intersection of a strictly decreasing
well-ordered `𝔠`-chain of open sets (`TBE-OP-3003`). -/
theorem rudinD10PPointImpliesChainOfLengthContinuumPoint_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PearlTopologyProceedings2.RudinD10PPointImpliesChainOfLengthContinuumPoint := by
  rintro ⟨u, hu⟩
  let Uset : Type := {A : Set ℕ // A ∈ u}
  have hUle : #Uset ≤ #TopologyByExample.OmegaOne := by
    rw [mk_omegaOne, ← hch, ← Cardinal.mk_set_nat]
    exact Cardinal.mk_subtype_le _
  have : Nonempty Uset := ⟨⟨Set.univ, Filter.univ_mem⟩⟩
  obtain ⟨e, he⟩ := exists_surj_of_le hUle
  have hstep : ∀ (α : TopologyByExample.OmegaOne)
      (prev : ∀ β < α, {B : Set ℕ // B ∈ u}),
      ∃ B ∈ u, (B \ (e α).val).Finite ∧
        ∀ β (hβ : β < α), (B \ (prev β hβ).val).Finite ∧ ((prev β hβ).val \ B).Infinite := by
    intro α prev
    have hIio := TopologyByExample.OmegaOne.countable_Iio α
    have : Countable (Set.Iio α) := hIio.to_subtype
    let fam : Option (Set.Iio α) → Set ℕ
      | none => (e α).val
      | some β => (prev β.val β.property).val
    have hfam : ∀ o, fam o ∈ u := fun o => by
      cases o with
      | none => exact (e α).property
      | some β => exact (prev β.val β.property).property
    obtain ⟨g, hg⟩ := exists_surjective_nat (Option (Set.Iio α))
    obtain ⟨B₀, hB₀u, hB₀fin⟩ :=
      pPoint_pseudoIntersection_countable hu (fun n => fam (g n)) (fun n => hfam (g n))
    obtain ⟨B, hBu, hBsub, hBdiff⟩ := split_infinite_in_ultrafilter hu.1 hB₀u
    refine ⟨B, hBu, ?_, fun β hβ => ⟨?_, ?_⟩⟩
    · obtain ⟨n, hn⟩ := hg none
      have h1 : (B₀ \ (e α).val).Finite := by simpa [fam, hn] using hB₀fin n
      exact h1.subset (Set.sdiff_subset_sdiff_left hBsub)
    · obtain ⟨n, hn⟩ := hg (some ⟨β, hβ⟩)
      have h1 : (B₀ \ (prev β hβ).val).Finite := by simpa [fam, hn] using hB₀fin n
      exact h1.subset (Set.sdiff_subset_sdiff_left hBsub)
    · obtain ⟨n, hn⟩ := hg (some ⟨β, hβ⟩)
      have h1 : (B₀ \ (prev β hβ).val).Finite := by simpa [fam, hn] using hB₀fin n
      have hsub : (B₀ \ B) \ (B₀ \ (prev β hβ).val) ⊆ (prev β hβ).val \ B := by
        rintro x ⟨⟨hx0, hxB⟩, hnot⟩
        refine ⟨?_, hxB⟩
        by_contra hnp
        exact hnot ⟨hx0, hnp⟩
      exact (hBdiff.sdiff h1).mono hsub
  let Brec : TopologyByExample.OmegaOne → {B : Set ℕ // B ∈ u} :=
    WellFoundedLT.fix fun α ih =>
      ⟨Classical.choose (hstep α ih), (Classical.choose_spec (hstep α ih)).1⟩
  have hBspec : ∀ α : TopologyByExample.OmegaOne,
      ((Brec α).val \ (e α).val).Finite ∧
      ∀ β < α, ((Brec α).val \ (Brec β).val).Finite ∧ ((Brec β).val \ (Brec α).val).Infinite := by
    intro α
    have h1 := (Classical.choose_spec (hstep α (fun β _ => Brec β))).2
    have heq : (Brec α).val = Classical.choose (hstep α (fun β _ => Brec β)) := by
      conv_lhs => unfold Brec
      rw [WellFoundedLT.fix_eq]
    rw [heq]
    exact h1
  let p : BetaNatRemainder := ⟨u, hu.1⟩
  let U : TopologyByExample.OmegaOne → Set BetaNatRemainder :=
    fun α => {q : BetaNatRemainder | (Brec α).val ∈ q.val}
  refine ⟨p, TopologyByExample.OmegaOne, inferInstance, inferInstance,
    mk_omegaOne.trans hch.symm, fun α => ?_, U, ?_, ?_, ?_⟩
  · have hle : #(Set.Iio α) ≤ ℵ₀ :=
      Cardinal.le_aleph0_iff_set_countable.mpr (TopologyByExample.OmegaOne.countable_Iio α)
    exact hle.trans_lt (hch ▸ Cardinal.aleph0_lt_aleph_one)
  · intro α
    exact (ultrafilter_isOpen_basic (Brec α).val).preimage continuous_subtypeVal
  · intro β α hβα
    refine ⟨fun q hq => ?_, fun hsub => ?_⟩
    · have hfin := ((hBspec α).2 β hβα).1
      have hcof : ((Brec α).val \ (Brec β).val)ᶜ ∈ (q.val : Filter ℕ) :=
        q.property (Filter.mem_cofinite.mpr (by simpa))
      have hinter : (Brec α).val ∩ ((Brec α).val \ (Brec β).val)ᶜ ∈ q.val :=
        Filter.inter_mem hq hcof
      refine Filter.mem_of_superset hinter ?_
      rintro x ⟨hxα, hnot⟩
      by_contra hxβ
      exact hnot ⟨hxα, hxβ⟩
    · obtain ⟨q, hq⟩ := exists_free_ultrafilter_of_infinite ((hBspec α).2 β hβα).2
      have hqβ : q ∈ U β := Filter.mem_of_superset hq Set.sdiff_subset
      have hqα : q ∈ U α := hsub hqβ
      have hnot : ((Brec α).val)ᶜ ∈ q.val :=
        Filter.mem_of_superset hq fun _ hx => hx.2
      exact Ultrafilter.compl_notMem_iff.mpr hqα hnot
  · ext q
    simp only [mem_iInter, mem_singleton_iff]
    constructor
    · intro hq
      apply Subtype.ext
      apply Ultrafilter.eq_of_le
      intro A hAu
      obtain ⟨α, hα⟩ := he ⟨A, hAu⟩
      have hfin : ((Brec α).val \ A).Finite := by
        have := (hBspec α).1
        rwa [hα] at this
      have hcof : ((Brec α).val \ A)ᶜ ∈ (q.val : Filter ℕ) :=
        q.property (Filter.mem_cofinite.mpr (by simpa))
      refine Filter.mem_of_superset (Filter.inter_mem (hq α) hcof) ?_
      rintro x ⟨hxα, hnot⟩
      by_contra hxA
      exact hnot ⟨hxα, hxA⟩
    · rintro rfl α
      exact (Brec α).property

/-! ### 9 & 10. `TBE-OP-2693`, `TBE-OP-1396`: `𝔡(κ) ≤ 𝔯(κ)` below `ℵ_ω` under GCH -/

private theorem card_split_reaping_family {I : Type} {κ : Cardinal.{0}}
    (hκinf : ℵ₀ ≤ κ) (hI : #I = κ)
    {ℛ : Set (Set I)} (hℛle : #ℛ ≤ κ) (hℛsz : ∀ A ∈ ℛ, #A = κ) :
    ∃ B : Set I, ∀ A ∈ ℛ, κ ≤ #(A ∩ B : Set I) ∧ κ ≤ #(A \ B : Set I) := by
  by_cases hne : ℛ.Nonempty
  · have : Nonempty ℛ := hne.to_subtype
    have hInonempty : Nonempty I :=
      Cardinal.mk_ne_zero_iff.mp (hI ▸ (Cardinal.aleph0_pos.trans_le hκinf).ne')
    let J := κ.ord.ToType
    have hJ : #J = κ := by simp [J]
    have hprod_le : #(ℛ × I) ≤ #J := by
      rw [hJ, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, hI]
      exact (mul_le_mul' hℛle le_rfl).trans (le_of_eq (Cardinal.mul_eq_self hκinf))
    obtain ⟨e, he⟩ := exists_surj_of_le hprod_le
    have hIio_lt : ∀ α : J, #(Set.Iio α) < κ := fun α => by
      let o : Set.Iio κ.ord := (Ordinal.ToType.mk : Set.Iio κ.ord ≃o J).symm α
      let eIio : Set.Iio α ≃ Set.Iio o.val :=
        { toFun := fun β =>
            ⟨((Ordinal.ToType.mk : Set.Iio κ.ord ≃o J).symm β.val).val,
              (Ordinal.ToType.mk : Set.Iio κ.ord ≃o J).symm.lt_iff_lt.mpr β.property⟩
          invFun := fun γ =>
            ⟨(Ordinal.ToType.mk : Set.Iio κ.ord ≃o J)
                ⟨γ.val, Set.mem_Iio.mpr (lt_trans (Set.mem_Iio.mp γ.property)
                  (Set.mem_Iio.mp o.property))⟩, by
              have hlt : (⟨γ.val, Set.mem_Iio.mpr (lt_trans (Set.mem_Iio.mp γ.property)
                  (Set.mem_Iio.mp o.property))⟩ : Set.Iio κ.ord) < o := γ.property
              simpa [o] using (Ordinal.ToType.mk : Set.Iio κ.ord ≃o J).lt_iff_lt.mpr hlt⟩
          left_inv := fun β => Subtype.ext (by simp)
          right_inv := fun γ => Subtype.ext (by simp) }
      have hlift : Cardinal.lift.{1, 0} #(Set.Iio α) = Cardinal.lift.{1, 0} o.val.card := by
        have := Cardinal.lift_mk_eq'.mpr ⟨eIio⟩
        rwa [Cardinal.lift_uzero, Ordinal.cardinalMk_Iio] at this
      rw [Cardinal.lift_injective hlift]
      exact Cardinal.lt_ord.mp o.property
    have hstep : ∀ (α : J) (prev : ∀ β < α, I × I),
        ∃ p : I × I, p.1 ∈ (e α).1.val ∧ p.2 ∈ (e α).1.val ∧ p.1 ≠ p.2 ∧
          ∀ β (hβ : β < α),
            p.1 ≠ (prev β hβ).1 ∧ p.1 ≠ (prev β hβ).2 ∧
            p.2 ≠ (prev β hβ).1 ∧ p.2 ≠ (prev β hβ).2 := by
      intro α prev
      let A : Set I := (e α).1.val
      let Used : Set I :=
        Set.range (fun β : Set.Iio α => (prev β.val β.property).1) ∪
        Set.range (fun β : Set.Iio α => (prev β.val β.property).2)
      have hUsed_lt : #Used < κ := by
        have h1 : #(Set.range (fun β : Set.Iio α => (prev β.val β.property).1)) < κ :=
          Cardinal.mk_range_le.trans_lt (hIio_lt α)
        have h2 : #(Set.range (fun β : Set.Iio α => (prev β.val β.property).2)) < κ :=
          Cardinal.mk_range_le.trans_lt (hIio_lt α)
        exact (Cardinal.mk_union_le _ _).trans_lt (Cardinal.add_lt_of_lt hκinf h1 h2)
      have hAcard : #A = κ := hℛsz A (e α).1.property
      have hdiff1 : (A \ Used).Nonempty := by
        by_contra hemp
        have hsub : A ⊆ Used := Set.sdiff_eq_empty.mp (Set.not_nonempty_iff_eq_empty.mp hemp)
        exact not_lt_of_ge (hAcard ▸ Cardinal.mk_le_mk_of_subset hsub) hUsed_lt
      obtain ⟨x, hxA, hxU⟩ := hdiff1
      have hUsed2_lt : #(insert x Used : Set I) < κ := by
        rw [Set.insert_eq]
        exact (Cardinal.mk_union_le ({x} : Set I) Used).trans_lt
          (Cardinal.add_lt_of_lt hκinf
            (by simpa using Cardinal.one_lt_aleph0.trans_le hκinf) hUsed_lt)
      have hdiff2 : (A \ insert x Used).Nonempty := by
        by_contra hemp
        have hsub : A ⊆ insert x Used :=
          Set.sdiff_eq_empty.mp (Set.not_nonempty_iff_eq_empty.mp hemp)
        exact not_lt_of_ge (hAcard ▸ Cardinal.mk_le_mk_of_subset hsub) hUsed2_lt
      obtain ⟨y, hyA, hyU⟩ := hdiff2
      refine ⟨(x, y), hxA, hyA, fun hxy => hyU (Or.inl hxy.symm), fun β hβ => ?_⟩
      refine ⟨fun h => hxU (Or.inl ⟨⟨β, hβ⟩, h.symm⟩),
        fun h => hxU (Or.inr ⟨⟨β, hβ⟩, h.symm⟩),
        fun h => hyU (Or.inr (Or.inl ⟨⟨β, hβ⟩, h.symm⟩)),
        fun h => hyU (Or.inr (Or.inr ⟨⟨β, hβ⟩, h.symm⟩))⟩
    let recPair : J → I × I := WellFoundedLT.fix fun α ih => Classical.choose (hstep α ih)
    have hrec : ∀ α : J,
        (recPair α).1 ∈ (e α).1.val ∧ (recPair α).2 ∈ (e α).1.val ∧
        (recPair α).1 ≠ (recPair α).2 ∧
        ∀ β < α, (recPair α).1 ≠ (recPair β).1 ∧ (recPair α).1 ≠ (recPair β).2 ∧
          (recPair α).2 ≠ (recPair β).1 ∧ (recPair α).2 ≠ (recPair β).2 := by
      intro α
      have hspec := Classical.choose_spec (hstep α (fun β _ => recPair β))
      have heq : recPair α = Classical.choose (hstep α (fun β _ => recPair β)) := by
        conv_lhs => unfold recPair
        rw [WellFoundedLT.fix_eq]
      rw [heq]
      exact hspec
    have h1inj : Injective (fun α => (recPair α).1) := fun α β h => by
      rcases lt_trichotomy α β with hlt | heq | hgt
      · exact ((hrec β).2.2.2 α hlt).1 h.symm |>.elim
      · exact heq
      · exact ((hrec α).2.2.2 β hgt).1 h |>.elim
    have h2inj : Injective (fun α => (recPair α).2) := fun α β h => by
      rcases lt_trichotomy α β with hlt | heq | hgt
      · exact ((hrec β).2.2.2 α hlt).2.2.2 h.symm |>.elim
      · exact heq
      · exact ((hrec α).2.2.2 β hgt).2.2.2 h |>.elim
    have hdisj : ∀ α β : J, (recPair α).1 ≠ (recPair β).2 := fun α β => by
      rcases lt_trichotomy α β with hlt | rfl | hgt
      · exact ((hrec β).2.2.2 α hlt).2.2.1.symm
      · exact (hrec α).2.2.1
      · exact ((hrec α).2.2.2 β hgt).2.1
    let B : Set I := Set.range (fun α => (recPair α).1)
    refine ⟨B, fun A hA => ?_⟩
    let idx : I → J := fun i => Classical.choose (he (⟨A, hA⟩, i))
    have hidx_eq : ∀ i, e (idx i) = (⟨A, hA⟩, i) := fun i =>
      Classical.choose_spec (he (⟨A, hA⟩, i))
    have hidx_inj : Injective idx := fun i₁ i₂ h => by
      have h1 : ((⟨A, hA⟩ : ℛ), i₁) = ((⟨A, hA⟩ : ℛ), i₂) :=
        (hidx_eq i₁).symm.trans ((congrArg e h).trans (hidx_eq i₂))
      exact congrArg Prod.snd h1
    constructor
    · let f1 : I → (A ∩ B : Set I) := fun i =>
        ⟨(recPair (idx i)).1, by
          have hmem := (hrec (idx i)).1
          rw [hidx_eq i] at hmem
          exact ⟨hmem, idx i, rfl⟩⟩
      have hf1 : Injective f1 := fun i₁ i₂ h =>
        hidx_inj (h1inj (congrArg Subtype.val h))
      exact hI ▸ Cardinal.mk_le_of_injective hf1
    · let f2 : I → (A \ B : Set I) := fun i =>
        ⟨(recPair (idx i)).2, by
          have hmem := (hrec (idx i)).2.1
          rw [hidx_eq i] at hmem
          refine ⟨hmem, ?_⟩
          rintro ⟨α, hα⟩
          exact hdisj α (idx i) hα⟩
      have hf2 : Injective f2 := fun i₁ i₂ h =>
        hidx_inj (h2inj (congrArg Subtype.val h))
      exact hI ▸ Cardinal.mk_le_of_injective hf2
  · exact ⟨∅, fun A hA => (hne ⟨A, hA⟩).elim⟩

private theorem generalized_dominating_le_reaping_of_gch
    (hgch : TopologyByExample.Cardinals.GCH.{0})
    {I : Type} [LinearOrder I] {κ : Cardinal.{0}} (hκinf : ℵ₀ ≤ κ) (hI : #I = κ) :
    sInf {μ : Cardinal.{0} | ∃ 𝒟 : Set (I → I), #𝒟 = μ ∧
      ∀ f : I → I, ∃ g ∈ 𝒟, #{α : I | g α < f α} < κ} ≤
    sInf {μ : Cardinal.{0} | ∃ ℛ : Set (Set I), #ℛ = μ ∧ (∀ A ∈ ℛ, #A = κ) ∧
      ∀ B : Set I, ∃ A ∈ ℛ, #((A ∩ B : Set I)) < κ ∨ #((A \ B : Set I)) < κ} := by
  have hd_le : sInf {μ : Cardinal.{0} | ∃ 𝒟 : Set (I → I), #𝒟 = μ ∧
      ∀ f : I → I, ∃ g ∈ 𝒟, #{α : I | g α < f α} < κ} ≤ Order.succ κ := by
    have hw : #(Set.univ : Set (I → I)) ∈
        {μ : Cardinal.{0} | ∃ 𝒟 : Set (I → I), #𝒟 = μ ∧
          ∀ f : I → I, ∃ g ∈ 𝒟, #{α : I | g α < f α} < κ} := by
      refine ⟨Set.univ, rfl, fun f => ⟨f, mem_univ _, ?_⟩⟩
      simp only [lt_self_iff_false, Set.ofPred_false, Cardinal.mk_eq_zero]
      exact Cardinal.aleph0_pos.trans_le hκinf
    refine (csInf_le' hw).trans ?_
    simp only [Cardinal.mk_univ, Cardinal.mk_arrow, Cardinal.lift_id, hI,
      Cardinal.power_self_eq hκinf, hgch κ hκinf, le_rfl]
  have hr_ne : ({μ : Cardinal.{0} | ∃ ℛ : Set (Set I), #ℛ = μ ∧ (∀ A ∈ ℛ, #A = κ) ∧
      ∀ B : Set I, ∃ A ∈ ℛ, #((A ∩ B : Set I)) < κ ∨ #((A \ B : Set I)) < κ}).Nonempty := by
    refine ⟨#{A : Set I | #A = κ}, {A : Set I | #A = κ}, rfl, fun _ hA => hA, fun B => ?_⟩
    by_cases hB : #B = κ
    · refine ⟨B, hB, Or.inr ?_⟩
      simp only [Set.sdiff_self, Cardinal.mk_eq_zero]
      exact Cardinal.aleph0_pos.trans_le hκinf
    · have hBlt : #B < κ := lt_of_le_of_ne (hI ▸ Cardinal.mk_set_le B) hB
      have hBc : #(Bᶜ : Set I) = κ := by
        have hle : #(Bᶜ : Set I) ≤ κ := hI ▸ Cardinal.mk_set_le Bᶜ
        refine le_antisymm hle ?_
        by_contra hlt
        push Not at hlt
        have hunion : #I ≤ #B + #(Bᶜ : Set I) := by
          have := Cardinal.mk_union_le B Bᶜ
          rwa [Set.union_compl_self, Cardinal.mk_univ] at this
        rw [hI] at hunion
        exact not_lt_of_ge hunion (Cardinal.add_lt_of_lt hκinf hBlt hlt)
      refine ⟨Bᶜ, hBc, Or.inl ?_⟩
      simp only [Set.compl_inter_self, Cardinal.mk_eq_zero]
      exact Cardinal.aleph0_pos.trans_le hκinf
  have hr_ge : Order.succ κ ≤
      sInf {μ : Cardinal.{0} | ∃ ℛ : Set (Set I), #ℛ = μ ∧ (∀ A ∈ ℛ, #A = κ) ∧
        ∀ B : Set I, ∃ A ∈ ℛ, #((A ∩ B : Set I)) < κ ∨ #((A \ B : Set I)) < κ} := by
    refine le_csInf hr_ne ?_
    rintro μ ⟨ℛ, rfl, hℛsz, hℛreap⟩
    by_contra hlt
    push Not at hlt
    have hℛle : #ℛ ≤ κ := Order.lt_succ_iff.mp hlt
    obtain ⟨B, hB⟩ := card_split_reaping_family hκinf hI hℛle hℛsz
    obtain ⟨A, hA, hbad⟩ := hℛreap B
    rcases hbad with h1 | h2
    · exact not_lt_of_ge (hB A hA).1 h1
    · exact not_lt_of_ge (hB A hA).2 h2
  exact hd_le.trans hr_ge

/-- Under GCH, `𝔡(ℵ_n) ≤ 𝔯(ℵ_n)` for every positive integer `n ≥ 1` (`TBE-OP-2693`). -/
theorem generalizedDominatingLeReapingBelowAlephOmega_of_gch
    (hgch : TopologyByExample.Cardinals.GCH.{0}) :
    PorterWoodsMonkSetTheory.GeneralizedDominatingLeReapingBelowAlephOmega := by
  dsimp only [PorterWoodsMonkSetTheory.GeneralizedDominatingLeReapingBelowAlephOmega]
  intro n _ I _ _ hI _
  exact generalized_dominating_le_reaping_of_gch hgch (Cardinal.aleph0_le_aleph _) hI

/-- Under GCH, `𝔡(ℵ₁) ≤ 𝔯(ℵ₁)` (`TBE-OP-1396`). -/
theorem generalizedDominatingLeReapingAtAlephOne_of_gch
    (hgch : TopologyByExample.Cardinals.GCH.{0}) :
    PorterWoodsMonkSetTheory.GeneralizedDominatingLeReapingAtAlephOne := by
  intro I _ _ hI _
  exact generalized_dominating_le_reaping_of_gch hgch Cardinal.aleph0_lt_aleph_one.le hI

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave7A
