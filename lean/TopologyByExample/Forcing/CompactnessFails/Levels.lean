/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactnessFails.Exhaustion
public import TopologyByExample.Forcing.Examples.CichonInternal
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.NoNewReals.Base
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.PartitionTight.Stage
import all TopologyByExample.Forcing.PartitionTight.Cover

/-!
# Models with an increasing sequence of submodels of length `ω₁`

Let `N` be a transitive model which contains an increasing sequence of transitive models of length
`ω₁` such that every subset in `N` of a countable set of the ground model belongs to one of them.

* If `N` contains functions which dominate the functions of each of the submodels, then
  `𝔡 = ℵ₁`, and the Cantor space of `N` has a partition into `ℵ₁` closed sets.
* If `N` contains points outside the nowhere dense trees of each of the submodels, then
  `non(ℳ) = ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactnessFails

open TransitiveModel PartitionTight PartitionForcing Encodable

variable {N₀ N : Set ZFSet.{u}} [TransitiveModel N₀] [TransitiveModel N]
  {V : ZFSet.{u} → Set ZFSet.{u}}

/-- The classes `V β` for `β < ω₁` are transitive models which increase from `N₀` to `N`, and each
subset in `N` of a countable set of `N₀` belongs to one of them. -/
structure IsLevels (N₀ N : Set ZFSet.{u}) [TransitiveModel N₀] [TransitiveModel N]
    (V : ZFSet.{u} → Set ZFSet.{u}) : Prop where
  model : ∀ β ∈ aleph1In N, TransitiveModel (V β)
  base : ∀ β ∈ aleph1In N, N₀ ⊆ V β
  sub : ∀ β ∈ aleph1In N, V β ⊆ N
  mono : ∀ β ∈ aleph1In N, ∀ α ∈ β, V α ⊆ V β
  level : ∀ A ∈ N₀, IsCountableIn N₀ A → ∃ S ∈ N, ∀ β ∈ aleph1In N, ∀ x, x ⊆ A →
    (ZFSet.pair β x ∈ S ↔ x ∈ V β)
  cover : ∀ A ∈ N₀, IsCountableIn N₀ A → ∀ x ∈ N, x ⊆ A → ∃ β ∈ aleph1In N, x ∈ V β

private theorem isCountableIn_omega : IsCountableIn N₀ ZFSet.omega := hasInjectionIn_refl omega_mem

private theorem isCountableIn_prod_omega :
    IsCountableIn N₀ (ZFSet.prod ZFSet.omega ZFSet.omega) :=
  hasInjectionIn_card_prod_self omega_mem (isCardinalIn_alephNatIn 0) fun _ h ↦ h

omit [TransitiveModel N] in
private theorem apply_subset_iff {f g n : ZFSet.{u}} : apply f n ⊆ apply g n ↔
    ∀ y ∈ ran f, ZFSet.pair n y ∈ f → ∀ z ∈ y, ∃ w ∈ ran g, ZFSet.pair n w ∈ g ∧ z ∈ w := by
  constructor
  · intro h y hy hny z hz
    obtain ⟨w, hw, hz⟩ := ZFSet.mem_sUnion.mp
      (h (ZFSet.mem_sUnion.mpr ⟨y, ZFSet.mem_sep.mpr ⟨hy, hny⟩, hz⟩))
    exact ⟨w, (ZFSet.mem_sep.mp hw).1, (ZFSet.mem_sep.mp hw).2, hz⟩
  · intro h z hz
    obtain ⟨y, hy, hz⟩ := ZFSet.mem_sUnion.mp hz
    obtain ⟨w, hw, hnw, hz⟩ := h y (ZFSet.mem_sep.mp hy).1 (ZFSet.mem_sep.mp hy).2 z hz
    exact ZFSet.mem_sUnion.mpr ⟨w, ZFSet.mem_sep.mpr ⟨hw, hnw⟩, hz⟩

/-- The order modulo finite sets is definable. -/
private theorem definable_eventuallyLe : Definable2 N EventuallyLe.{u} := by
  have h := PureDelta0.bex.{u} 2 (PureDelta0.ball 3 ((PureDelta0.subset 1 0).imp
    (PureDelta0.ball_ran 2 ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.ball 0
      (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 3 0 6).and (PureDelta0.mem 1 0))))))))
  refine (h.toDefinable2 (M := N) [ZFSet.omega] (by simp [omega_mem])).of_iff fun ρ _ ↦ ?_
  exact exists_congr fun k ↦ and_congr_right fun _ ↦ forall₂_congr fun n _ ↦
    imp_congr_right fun _ ↦ apply_subset_iff.symm

/-- A choice of dominating functions in `N`. -/
private theorem exists_dominating_seq (hV : IsLevels N₀ N V)
    (hd : ∀ β ∈ aleph1In N, ∃ h ∈ omegaFunsIn N, ∀ f ∈ V β, ZFSet.IsFunc ZFSet.omega ZFSet.omega f →
      EventuallyLe f h) :
    ∃ F ∈ N, ZFSet.IsFunc (aleph1In N) (omegaFunsIn N) F ∧ ∀ β ∈ aleph1In N, ∀ f ∈ V β,
      ZFSet.IsFunc ZFSet.omega ZFSet.omega f → EventuallyLe f (apply F β) := by
  have h1 := aleph1In_mem (M := N)
  have hO := omegaFunsIn_mem (M := N)
  have hω := omega_mem (M := N)
  obtain ⟨S, hS, hSV⟩ := hV.level _ (prod_mem omega_mem omega_mem) isCountableIn_prod_omega
  have hle : Definable2 N EventuallyLe := definable_eventuallyLe
  obtain ⟨F, hF, hFf, h⟩ := exists_selector_of_definable (M := N) (P := fun β g ↦
    ∀ f ∈ omegaFunsIn N, ZFSet.pair β f ∈ S → EventuallyLe f g) h1 hO (by zfdef [hle])
    fun β hβ ↦ by
      obtain ⟨g, hg, h⟩ := hd β hβ
      refine ⟨g, hg, fun f hf hfS ↦ ?_⟩
      have hff := (mem_omegaFunsIn.mp hf).2
      exact h f ((hSV β hβ f hff.1).mp hfS) hff
  exact ⟨F, hF, hFf, fun β hβ f hf hff ↦ h β hβ f (mem_omegaFunsIn.mpr ⟨hV.sub β hβ hf, hff⟩)
    ((hSV β hβ f hff.1).mpr hf)⟩

/-- The range of a sequence of length `ω₁` has size at most `ℵ₁`. -/
private theorem hasInjectionIn_ran {F B : ZFSet.{u}} (hF : F ∈ N)
    (hFf : ZFSet.IsFunc (aleph1In N) B F) : HasInjectionIn N (ran F) (aleph1In N) :=
  hasInjectionIn_of_hasSurjectionIn (ran_mem hF) aleph1In_mem ⟨F, hF, ⟨fun z hz ↦ by
    obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (hFf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩, hFf.2⟩, fun y hy ↦ by
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact ⟨x, (ZFSet.pair_mem_prod.mp (hFf.1 hx)).1, hx⟩⟩

private theorem apply_mem_ran {F B β : ZFSet.{u}} (hFf : ZFSet.IsFunc (aleph1In N) B F)
    (hβ : β ∈ aleph1In N) : apply F β ∈ ran F :=
  mem_ran.mpr ⟨β, pair_apply_mem (isFunction_of_isFunc hFf) (dom_eq_of_isFunc hFf ▸ hβ)⟩

private theorem ran_subset {F B : ZFSet.{u}} (hFf : ZFSet.IsFunc (aleph1In N) B F) : ran F ⊆ B :=
  fun y hy ↦ by
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hFf.1 hx)).2

/-- If there are dominating functions for each of the submodels, then `𝔡 = ℵ₁`. -/
theorem IsLevels.dominatingNumberEqAleph1In (hV : IsLevels N₀ N V)
    (hd : ∀ β ∈ aleph1In N, ∃ h ∈ omegaFunsIn N, ∀ f ∈ V β, ZFSet.IsFunc ZFSet.omega ZFSet.omega f →
      EventuallyLe f h) : DominatingNumberEqAleph1In N := by
  obtain ⟨F, hF, hFf, h⟩ := exists_dominating_seq hV hd
  refine ⟨ran F, ran_mem hF, hasInjectionIn_ran hF hFf, ran_subset hFf, fun f hf ↦ ?_⟩
  obtain ⟨hfN, hff⟩ := mem_omegaFunsIn.mp hf
  obtain ⟨β, hβ, hfβ⟩ := hV.cover _ (prod_mem omega_mem omega_mem) isCountableIn_prod_omega f hfN
    hff.1
  exact ⟨_, apply_mem_ran hFf hβ, h β hβ f hfβ hff⟩

/-- If there are points outside the nowhere dense trees of each of the submodels, then
`non(ℳ) = ℵ₁`. -/
theorem IsLevels.meagreUniformityEqAleph1In (hV : IsLevels N₀ N V)
    (hc : ∀ β ∈ aleph1In N, ∃ c ∈ cantorRealsIn N, ∀ T ∈ V β, IsNowhereDenseTree T →
      ¬ InTreeBody c T) : MeagreUniformityEqAleph1In N := by
  have h1 := aleph1In_mem (M := N)
  have hB := rndBinSeqs_mem (M := N)
  have hP := powersetIn_mem hB
  have hω := omega_mem (M := N)
  obtain ⟨S, hS, hSV⟩ := hV.level _ rndBinSeqs_mem isCountableIn_rndBinSeqs
  have hnd : Definable1 N IsNowhereDenseTree := by unfold IsNowhereDenseTree; zfdef
  have hbd : Definable2 N InTreeBody := by unfold InTreeBody; zfdef
  obtain ⟨F, hF, hFf, h⟩ := exists_selector_of_definable (M := N) (P := fun β c ↦
    ∀ T ∈ powersetIn N rndBinSeqs, ZFSet.pair β T ∈ S → IsNowhereDenseTree T → ¬ InTreeBody c T)
    h1 cantorRealsIn_mem (by zfdef [hnd, hbd]) fun β hβ ↦ by
      obtain ⟨c, hc, h⟩ := hc β hβ
      exact ⟨c, hc, fun T hT hTS ↦ h T ((hSV β hβ T ((mem_powersetIn hB).mp hT).2).mp hTS)⟩
  refine ⟨ran F, ran_mem hF, hasInjectionIn_ran hF hFf, ran_subset hFf, fun ℱ hℱ hcℱ hnℱ ↦ ?_⟩
  obtain ⟨e, he, hef, hei⟩ := hcℱ
  let R := ZFSet.sep (fun p ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ s ∈ rndBinSeqs.{u}, p = ZFSet.pair n s ∧
    ∃ T ∈ ℱ, ZFSet.pair T n ∈ e ∧ s ∈ T) (ZFSet.prod ZFSet.omega rndBinSeqs)
  have hR : R ∈ N := sep_mem_of_definable (by zfdef) (prod_mem hω hB)
  have hRm {n s : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) (hs : s ∈ rndBinSeqs.{u}) :
      ZFSet.pair n s ∈ R ↔ ∃ T ∈ ℱ, ZFSet.pair T n ∈ e ∧ s ∈ T := by
    refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hs⟩, n, hn, s, hs, rfl,
      h⟩⟩
    rintro ⟨-, n', -, s', -, hp, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact h
  obtain ⟨β, hβ, hRβ⟩ := hV.cover (ZFSet.prod ZFSet.omega rndBinSeqs)
    (prod_mem omega_mem rndBinSeqs_mem) (hasInjectionIn_trans
      (prod_mem omega_mem rndBinSeqs_mem) (prod_mem omega_mem omega_mem) omega_mem
      (hasInjectionIn_prod_map omega_mem rndBinSeqs_mem omega_mem omega_mem
        (hasInjectionIn_refl omega_mem) isCountableIn_rndBinSeqs) isCountableIn_prod_omega) R hR
    ZFSet.sep_subset
  have := hV.model β hβ
  refine ⟨_, apply_mem_ran hFf hβ, fun T hT ↦ ?_⟩
  have hTB := (hnℱ T hT).1
  obtain ⟨n, hn, -⟩ := hef.2 T hT
  have hnω := (ZFSet.pair_mem_prod.mp (hef.1 hn)).2
  have hTβ : T ∈ V β := by
    have hnβ : n ∈ V β := trans omega_mem hnω
    have : T = ZFSet.sep (fun s ↦ ZFSet.pair n s ∈ R) rndBinSeqs := by
      ext s
      rw [ZFSet.mem_sep]
      constructor
      · exact fun hs ↦ ⟨hTB hs, (hRm hnω (hTB hs)).mpr ⟨T, hT, hn, hs⟩⟩
      · rintro ⟨hs, h⟩
        obtain ⟨T', hT', hn', hs'⟩ := (hRm hnω hs).mp h
        exact hei T' hT' T hT n hnω hn' hn ▸ hs'
    rw [this]
    exact sep_mem_of_definable (by zfdef) rndBinSeqs_mem
  exact h β hβ T ((mem_powersetIn hB).mpr ⟨trans hℱ hT, hTB⟩) ((hSV β hβ T hTB).mpr hTβ) (hnℱ T hT)

/-- A function with an arithmetical graph is represented by a set in the model. -/
private theorem exists_width_of_ar {f : ℕ → ℕ}
    (hf : Ar (reals N) fun p : ℕ × ℕ ↦ f p.1 = p.2) : ∃ φ, Width N f φ := by
  obtain ⟨S, hS, hSf⟩ : ∃ S ∈ reals N, ∀ p : ℕ × ℕ, Nat.pair p.1 p.2 ∈ S ↔ f p.1 = p.2 := by
    refine ⟨_, hf, fun p ↦ ⟨?_, fun h ↦ ⟨p, by simp [← encodek p], h⟩⟩⟩
    rintro ⟨q, hq, h⟩
    have : q = p := Option.some.inj (hq.symm.trans (encodek p))
    exact this ▸ h
  obtain ⟨π, hπ, hπi⟩ :=
    CreatureQSet.exists_graph_of_primrec (V := N) (f := Nat.pair) Primrec₂.natPair
  have hS' : natSet.{u} S ∈ N := hS
  refine exists_width (R := fun n m ↦ ∃ c ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n m) c ∈ π ∧
    c ∈ natSet S) (by zfdef) fun n m ↦ ?_
  simp only [CreatureQSet.exists_nat, hπi, zfNat_mem_natSet, exists_eq_left]
  exact (hSf (n, m)).trans eq_comm

/-- The places at which a point of the model is seen to be outside given closed sets are given by a
function in the model. -/
private theorem exists_escape {x : ℕ → Bool} (hx : {i | x i = true} ∈ reals N) {G : Set ℕ}
    (hG : G ∈ reals N) (hout : ∀ j, ¬ InBody (setsOf G j) x) :
    ∃ f : ℕ → ℕ, (∃ φ, Width N f φ) ∧ ∀ j, ∃ k, encode (seg x k) = f j ∧ seg x k ∉ setsOf G j := by
  classical
  have hA := arithClosed_reals (V := N)
  obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ → Prop, Ar (reals N) Q ∧ ∀ i, x i = true ↔ Q i :=
    ⟨fun i ↦ i ∈ {i | x i = true}, by unfold Ar; simpa using hx, fun _ ↦ Iff.rfl⟩
  obtain ⟨W, hW, hW'⟩ : ∃ W : ℕ × Str → Prop, Ar (reals N) W ∧ ∀ j s,
      s ∈ setsOf G j ↔ W (j, s) := ⟨_, uar_setsOf.ar hG hG, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨P, hR, hP'⟩ : ∃ P : ℕ × ℕ → Prop, Ar (reals N) P ∧
      ∀ j v, P (j, v) ↔ ∃ s : Str, encode s = v ∧ ¬ W (j, s) ∧
        ∀ (i : ℕ) (b : Bool), s[i]? = some b → ((b = true → Q i) ∧ (Q i → b = true)) :=
    ⟨fun p ↦ ∃ s : Str, encode s = p.2 ∧ ¬ W (p.1, s) ∧ ∀ (i : ℕ) (b : Bool), s[i]? = some b →
      ((b = true → Q i) ∧ (Q i → b = true)), by arith hA [hW, hQ], fun _ _ ↦ Iff.rfl⟩
  have hP (j : ℕ) : ∃ v, P (j, v) := by
    obtain ⟨k, hk⟩ := not_forall.mp (hout j)
    refine ⟨_, (hP' _ _).mpr ⟨seg x k, rfl, fun h ↦ hk ((hW' _ _).mpr h), fun i b hb ↦ ?_⟩⟩
    have hi := (List.getElem?_eq_some_iff.mp hb).1
    have : x i = b := by simpa [seg, show i < k by simpa using hi] using hb
    rw [← hQ' i, this]
    exact ⟨id, id⟩
  refine ⟨fun j ↦ Nat.find (hP j), exists_width_of_ar ?_, fun j ↦ ?_⟩
  · have : Ar (reals N) fun p : ℕ × ℕ ↦ P p ∧ ∀ w : ℕ, w < p.2 → ¬ P (p.1, w) := by
      arith hA [hR, Primrec.nat_lt]
    exact this.of_iff fun p ↦ (Nat.find_eq_iff (hP p.1)).symm
  · obtain ⟨s, hs, hsW, hsx⟩ := (hP' _ _).mp (Nat.find_spec (hP j))
    have hsx : s = seg x s.length := eq_seg_of_bits fun i b hb ↦ by
      change _ ↔ x i = true
      rw [hQ' i]
      exact iff_def.mpr (hsx i b hb)
    exact ⟨s.length, by rw [← hsx, hs], by rwa [← hsx, hW']⟩

/-- If there are dominating functions for each of the submodels, then the Cantor space has a
partition into `ℵ₁` closed sets. -/
theorem IsLevels.closedPartitionIn (hV : IsLevels N₀ N V)
    (hd : ∀ β ∈ aleph1In N, ∃ h ∈ omegaFunsIn N, ∀ f ∈ V β, ZFSet.IsFunc ZFSet.omega ZFSet.omega f →
      EventuallyLe f h) : ClosedPartitionIn N := by
  have h1 := aleph1In_mem (M := N)
  have hω := omega_mem (M := N)
  obtain ⟨F, hF, hFf, hdom⟩ := exists_dominating_seq hV hd
  have hFn := isFunction_of_isFunc hFf
  have hFa {β} (hβ : β ∈ aleph1In N) := (mem_omegaFunsIn.mp (apply_mem_codomain hFf hβ)).2
  have hval (β : ZFSet.{u}) (n : ℕ) : ∃ m : ℕ, β ∈ aleph1In N → apply (apply F β) (zfNat n) =
      zfNat m := by
    by_cases hβ : β ∈ aleph1In N
    · obtain ⟨m, hm⟩ := mem_omega_iff.mp (apply_mem_codomain (hFa hβ) (zfNat_mem_omega n))
      exact ⟨m, fun _ ↦ hm⟩
    · exact ⟨0, fun h ↦ (hβ h).elim⟩
  choose h hh using hval
  obtain ⟨S, hS, hSV⟩ := hV.level _ omega_mem isCountableIn_omega
  obtain ⟨π, hπ, hπi⟩ :=
    CreatureQSet.exists_graph_of_primrec (V := N) (f := Nat.pair) Primrec₂.natPair
  let L := ZFSet.sep (fun p ↦ ∃ β ∈ aleph1In N, ∃ x ∈ powersetIn N ZFSet.omega,
    p = ZFSet.pair β x) S
  have hP := powersetIn_mem hω
  have hL : L ∈ N := sep_mem_of_definable (by zfdef) hS
  have hLm {β x : ZFSet.{u}} (hβ : β ∈ aleph1In N) (hx : x ⊆ ZFSet.omega) :
      ZFSet.pair β x ∈ L ↔ x ∈ V β := by
    rw [ZFSet.mem_sep, hSV β hβ x hx]
    exact and_iff_left_of_imp fun h ↦ ⟨β, hβ, x, (mem_powersetIn hω).mpr ⟨hV.sub β hβ h, hx⟩, rfl⟩
  have hLω {β x : ZFSet.{u}} (h : ZFSet.pair β x ∈ L) : x ⊆ ZFSet.omega := by
    obtain ⟨-, β', -, x', hx, he⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ((mem_powersetIn hω).mp hx).2
  let D := ZFSet.pairSep (fun β c ↦ ∃ g ∈ omegaFunsIn N, ZFSet.pair β g ∈ F ∧
    ∃ j ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair j v) c ∈ π ∧
      ZFSet.pair j v ∈ g) (aleph1In N) ZFSet.omega
  have hO := omegaFunsIn_mem (M := N)
  have hD : D ∈ N := pairSep_mem (by zfdef) h1 hω
  have hE : IsExhaustion N L D h := by
    refine ⟨hL, hD, fun T hT ↦ ?_, fun β hβ α hα x hx ↦ ?_, fun γ hγ j v ↦ ?_⟩
    · obtain ⟨β, hβ, h⟩ := hV.cover _ omega_mem isCountableIn_omega (natSet T) hT (natSet_subset T)
      exact ⟨β, hβ, (hLm hβ (natSet_subset T)).mpr h⟩
    · have hα1 := isOrdinal_aleph1In.isTransitive _ hβ hα
      exact (hLm hβ (hLω hx)).mpr (hV.mono β hβ α hα ((hLm hα1 (hLω hx)).mp hx))
    · have hg := isFunction_of_isFunc (hFa hγ)
      have hmem (j v : ℕ) : ZFSet.pair (zfNat j) (zfNat v) ∈ apply F γ ↔ v = h γ j := by
        have hj := pair_apply_mem hg ((dom_eq_of_isFunc (hFa hγ)).symm ▸ zfNat_mem_omega.{u} j)
        rw [hh γ j hγ] at hj
        exact ⟨fun h' ↦ zfNat_injective (hg.2 _ _ _ h' hj), fun h' ↦ h' ▸ hj⟩
      refine NoNewReals.pair_mem_pairSep.trans ⟨?_, fun hv ↦ ⟨hγ, zfNat_mem_omega _, _,
        apply_mem_codomain hFf hγ, pair_apply_mem hFn (dom_eq_of_isFunc hFf ▸ hγ), _,
        zfNat_mem_omega j, _, zfNat_mem_omega v, (hπi _ _ _).mpr rfl, (hmem j v).mpr hv⟩⟩
      rintro ⟨-, -, g, -, hγg, i, hi, w, hw, hc, hg⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨w, rfl⟩ := mem_omega_iff.mp hw
      obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp ((hπi _ _ _).mp hc)
      rw [← apply_eq_of_mem hFn hγg] at hg
      exact (hmem _ _).mp hg
  refine closedPartitionIn_of_isExhaustion hE fun x hx ↦ ?_
  obtain ⟨α, hα, hxα⟩ := hV.cover _ omega_mem isCountableIn_omega _ hx (natSet_subset _)
  refine ⟨α, hα, fun γ hγ hαγ G hG hout ↦ ?_⟩
  have := hV.model γ hγ
  obtain ⟨f, ⟨φ, hφ⟩, hf⟩ := exists_escape (N := V γ) (hV.mono γ hγ α hαγ hxα)
    ((hLm hγ (natSet_subset G)).mp hG) hout
  obtain ⟨n, hn, hle⟩ := hdom γ hγ φ hφ.mem hφ.func
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  refine ⟨n, fun m hm ↦ ?_⟩
  obtain ⟨k, hk, hkG⟩ := hf m
  refine ⟨k, hk ▸ ?_, hkG⟩
  have := hle _ (zfNat_mem_omega m) (zfNat_subset_iff.mpr hm)
  rw [apply_eq_of_mem (isFunction_of_isFunc hφ.func) (hφ.val m), hh γ m hγ] at this
  exact zfNat_subset_iff.mp this

end TopologyByExample.Forcing.CompactnessFails
