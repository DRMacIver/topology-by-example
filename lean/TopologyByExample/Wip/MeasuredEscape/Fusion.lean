/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Fusion
import all TopologyByExample.Forcing.CreatureQSet.Fusion
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.PartitionForcing.Slalom
import TopologyByExample.Forcing.Internal.DependentChoice
import TopologyByExample.Forcing.Internal.Selector

/-!
# Fusion with a right label at each node

In the fusion of `CreatureQSet.Fusion` the steps use only right labels for the functions treated so
far. Here it is enough that each late node has some right label for each of these functions, and the
conditions may be restricted to a given set `𝒩`. This set can be a smaller elementary submodel,
while the steps are chosen by a function in a larger one.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CreatureQSet.Params

open TransitiveModel PartitionForcing PartitionForcing.Different PPointLimit

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {T Y C Γ 𝒩 q : ZFSet.{u}}

/-- Each node of `S` of length at least `l` has a right label for the index `α`. -/
def WeakRight (D : Params M) (T Y α S : ZFSet.{u}) (l : ℕ) : Prop :=
  ∀ t ∈ S, l ≤ lh t → zfNat (lh t) ∈ T → ∃ d ∈ nums (lab S t), D.Right Y α (lh t) d

/-- The intersection of a sequence of steps is a condition, if for each function the late steps have
right labels at all late nodes. -/
theorem isCond_of_weakRight {𝒯 : ℕ → ZFSet.{u}} {ℓ : ℕ → ℕ} {b : ℕ → ZFSet.{u}}
    (h0 : D.IsCond T Y (𝒯 0)) (hℓ : StrictMono ℓ)
    (hs : ∀ n, D.Step T Y (𝒯 n) (b n) n (ℓ (n + 1)) (𝒯 (n + 1)))
    (hr : ∀ α ∈ aleph1In M, ∃ i, ∀ n ≥ i, D.WeakRight T Y α (𝒯 (n + 1)) (ℓ (n + 1)))
    (hq : ∀ t, t ∈ q ↔ ∀ n, t ∈ 𝒯 n) :
    D.IsCond T Y q ∧ ∀ n, ∀ t ∈ 𝒯 n, lh t ≤ ℓ (n + 1) → t ∈ q := by
  have hc : ∀ n, D.IsCond T Y (𝒯 n)
    | 0 => h0
    | n + 1 => (hs n).cond
  have hanti {n k : ℕ} (h : n ≤ k) : 𝒯 k ⊆ 𝒯 n := by
    induction k, h using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ k _ ih => exact fun _ h ↦ ih ((hs k).sub h)
  have hlow {n : ℕ} {t : ZFSet.{u}} (ht : t ∈ 𝒯 n) (hl : lh t ≤ ℓ (n + 1)) : t ∈ q := by
    refine (hq t).mpr fun k ↦ ?_
    rcases le_total k n with hk | hk
    · exact hanti hk ht
    · induction k, hk using Nat.le_induction with
      | base => exact ht
      | succ k hk ih =>
        exact (hs k).low t ih (hl.trans (hℓ.monotone (by omega)))
  have hqT (n : ℕ) : q ⊆ 𝒯 n := fun t ht ↦ (hq t).mp ht n
  have hlab {n : ℕ} {t : ZFSet.{u}} (ht : t ∈ q) (hl : lh t < ℓ (n + 1)) :
      nums (lab q t) = nums (lab (𝒯 n) t) := Set.ext fun d ↦ by
    rw [mem_nums_lab, mem_nums_lab]
    refine ⟨fun h ↦ hqT n h, fun h ↦ hlow h ?_⟩
    rw [lh_snoc ((hc 0).tree.seq (hqT 0 ht))]
    exact hl
  have hblock {i : ℕ} {t : ZFSet.{u}} (hl : ℓ (i + 1) ≤ lh t) :
      ∃ n ≥ i, ℓ (n + 1) ≤ lh t ∧ lh t < ℓ (n + 1 + 1) := by
    obtain ⟨n, hn, hn'⟩ := exists_block hℓ ((hℓ.monotone (Nat.zero_le _)).trans hl)
    have := block_le hℓ hl hn'
    exact ⟨n - 1, by omega, by rwa [Nat.sub_add_cancel (by omega)],
      by rwa [Nat.sub_add_cancel (by omega)]⟩
  refine ⟨⟨fun t ht ↦ (hc 0).sub (hqT 0 ht), (hq _).mpr fun n ↦ (hc n).ne,
    fun t ht s hsS hst ↦ (hq s).mpr fun n ↦ (hc n).down t (hqT n ht) s hsS hst, fun t ht ↦ ?_,
    fun n ↦ ?_, fun α hα ↦ ?_⟩, fun n t ↦ hlow⟩
  · have hl : lh t + 1 ≤ ℓ (lh t + 1) := hℓ.le_apply
    obtain ⟨d, hd⟩ := (hc (lh t)).next t (hqT _ ht)
    exact ⟨d, hlow hd (by rw [lh_snoc ((hc 0).tree.seq (hqT 0 ht))]; exact hl)⟩
  · refine ⟨ℓ (n + 1), fun t ht hl hjT ↦ ?_⟩
    obtain ⟨k, hk, hl1, hl2⟩ := hblock hl
    rw [hlab ht hl2]
    exact ((hs k).big t (hqT _ ht) hl1 hjT).mono hk
  · obtain ⟨i, hi⟩ := hr α hα
    refine ⟨ℓ (i + 1), fun t ht hl hjT ↦ ?_⟩
    obtain ⟨k, hk, hl1, hl2⟩ := hblock hl
    obtain ⟨d, hd, hr⟩ := hi k hk t (hqT _ ht) hl1 hjT
    exact ⟨d, mem_nums_lab.mp (hlab ht hl2 ▸ hd), hr⟩

/-- For an enumeration `ν` of descriptions in the submodel there is a function `g` such that the
functions with index not in the submodel are not fixed by the conditions chosen for the `m`-th
description at the levels from `g m` on, for almost all `m`. -/
private theorem exists_late_free (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V)
    {I 𝔉 Ξ ν θ N : ZFSet.{u}} (hI : I ∈ V) (h𝔉V : 𝔉 ∈ V)
    (h𝔉 : ZFSet.IsFunc (ZFSet.prod I ZFSet.omega) (D.conds V T Y) 𝔉)
    (hΞe : ∀ z ∈ I, ∃ ξ ∈ aleph1In M, ZFSet.pair z ξ ∈ Ξ)
    (hΞs : ∀ z ξ, ZFSet.pair z ξ ∈ Ξ → ∀ α ∈ aleph1In M, ξ ⊆ α → ∀ᶠ j : ℕ in Filter.atTop,
      Misses D.x α (D.fixedValues T (D.stepLabels V T Y 𝔉 z)) (zfNat j))
    (hN : Model V θ N) (hΞN : Ξ ∈ N) (hν : ν ∈ V) (hνf : ZFSet.IsFunc ZFSet.omega (N ∩ I) ν) :
    ∃ g ∈ V, ZFSet.IsFunc ZFSet.omega ZFSet.omega g ∧ ∀ α ∈ aleph1In M, Model.height V N ⊆ α →
      ∀ᶠ m : ℕ in Filter.atTop, ∀ b, ZFSet.pair (zfNat m) (zfNat b) ∈ g → ∀ j, b ≤ j →
        D.Free T (D.stepLabels V T Y 𝔉 (apply ν (zfNat m))) α j := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hINV : N ∩ I ∈ V := inter_mem hN.elem.1 hI
  have hδ := hN.height_mem
  have hδ' : Model.height V N ∈ aleph1In M := hv.aleph1 ▸ hδ
  have hνr (m : ℕ) : ZFSet.pair (zfNat m) (apply ν (zfNat m)) ∈ ν ∧
      apply ν (zfNat m) ∈ N ∩ I :=
    ⟨pair_apply_mem (isFunction_of_isFunc hνf) ((dom_eq_of_isFunc hνf).symm ▸ zfNat_mem_omega m),
      apply_mem_codomain hνf (zfNat_mem_omega m)⟩
  have hd := definable_inSteps (D := D) hMV hT hY h𝔉V
  have hFV := prod_mem hω (prod_mem (hMV D.full_mem) hω)
  let KK := ZFSet.pairSep (fun m y ↦ ∃ z ∈ N ∩ I, ZFSet.pair m z ∈ ν ∧ D.InSteps V T Y 𝔉 z y)
    ZFSet.omega (ZFSet.prod ZFSet.omega (ZFSet.prod D.full ZFSet.omega))
  have hKK : KK ∈ V := pairSep_mem (by zfdef [hd]) hω hFV
  have hKs (m : ℕ) : sec KK (zfNat m) = D.stepLabels V T Y 𝔉 (apply ν (zfNat m)) := by
    refine ZFSet.ext fun y ↦ mem_sec.trans ⟨fun hy ↦ ?_, fun hy ↦ ?_⟩
    · obtain ⟨_, -, _, hy, he', z, hz, hmz, h⟩ := ZFSet.mem_pairSep.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      rw [(isFunction_of_isFunc hνf).2 _ _ _ (hνr m).1 hmz]
      exact ZFSet.mem_sep.mpr ⟨hy, h⟩
    · obtain ⟨hy, h⟩ := ZFSet.mem_sep.mp hy
      exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega m, _, hy, rfl, _, (hνr m).2, (hνr m).1, h⟩
  obtain ⟨g, hg, hgf, hgd⟩ := exists_dominating (D := D) hv hMV hT hKK hδ' (fun m ↦ by
      rw [hKs]
      exact tame_stepLabels hMV hv h𝔉 (ZFSet.mem_inter.mp (hνr m).2).2) fun m α hα hδα ↦ by
    obtain ⟨hzN, hzI⟩ := ZFSet.mem_inter.mp (hνr m).2
    obtain ⟨ξ₁, hξ₁, hξΞ⟩ := hΞe _ hzI
    obtain ⟨ξ, hξN, hξ⟩ := hN.pick (hN.section_mem (hN.aleph1 hΞN) hΞN hzN)
      ⟨ξ₁, ZFSet.mem_sep.mpr ⟨hv.aleph1 ▸ hξ₁, hξΞ⟩⟩
    obtain ⟨hξ1, hξΞ⟩ := ZFSet.mem_sep.mp hξ
    rw [hKs]
    exact hΞs _ ξ hξΞ α hα fun _ hx ↦ hδα ((isOrdinal_aleph1In.mem hδ).isTransitive.subset_of_mem
      (ZFSet.mem_inter.mpr ⟨hξN, hξ1⟩) hx)
  exact ⟨g, hg, hgf, fun α hα h ↦ (hgd α hα h).mono fun m hm ↦ hKs m ▸ hm⟩

/-- **Fusion with weakly right steps.** There is a parameter such that in countable elementary
submodels containing it steps with given properties can be combined. -/
theorem exists_weak_fusion_param (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V)
    (hC : C ∈ V) (hΓ : Γ ∈ V) (h𝒩 : 𝒩 ∈ V)
    (hΓs : ∀ c a S', ∀ l : ℕ, ZFSet.pair (ZFSet.pair c a) (ZFSet.pair (zfNat l) S') ∈ Γ →
      S' ∈ 𝒩 ∧ ∀ α ∈ a, D.WeakRight T Y α S' l) :
    ∃ π ∈ V, ∀ θ N, Model V θ N → π ∈ N → ∀ 𝒞 ∈ V, ∀ p ∈ N, p ∈ 𝒩 → D.IsCond T Y p →
      (∀ n : ℕ, ∀ S ∈ N, S ∈ 𝒩 → D.IsCond T Y S → ∀ a ∈ N, a ⊆ aleph1In M →
        {z | z ∈ a}.Finite → ∃ c ∈ N, c ∈ C ∧ ZFSet.pair (zfNat n) c ∈ 𝒞 ∧ ∃ l₀, ∀ l ≥ l₀,
          ∃ S' ∈ V, D.Step T Y S ∅ n l S' ∧
            ZFSet.pair (ZFSet.pair c a) (ZFSet.pair (zfNat l) S') ∈ Γ) →
      ∃ q ∈ V, D.IsCond T Y q ∧ q ⊆ p ∧ ∀ n : ℕ, ∃ c, ZFSet.pair (zfNat n) c ∈ 𝒞 ∧
        ∃ a, ∃ l : ℕ, ∃ S', ZFSet.pair (ZFSet.pair c a) (ZFSet.pair (zfNat l) S') ∈ Γ ∧
          D.IsCond T Y S' ∧ q ⊆ S' := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h1V : aleph1In M ∈ V := hMV aleph1In_mem
  have hCV := D.conds_mem hMV hT hY
  have hAV : powersetIn V (aleph1In M) ∈ V := powersetIn_mem h1V
  obtain ⟨𝔉, h𝔉V, h𝔉, h𝔉s⟩ := exists_choice (D := D) hv hMV hT hY (prod_mem hC hAV) hΓ
  have hfn := isFunction_of_isFunc h𝔉
  let I := D.descriptions V T Y (ZFSet.prod C (powersetIn V (aleph1In M)))
  have hI : I ∈ V := descriptions_mem hMV hT hY (prod_mem hC hAV)
  obtain ⟨Ξ, hΞ, hΞe, hΞs⟩ := exists_bounds hv hMV hT hY hI h𝔉V h𝔉
  refine ⟨ZFSet.pair 𝔉 (ZFSet.pair Ξ (D.conds V T Y)), pair_mem h𝔉V (pair_mem hΞ hCV),
    fun θ N hN hπ 𝒞 h𝒞 p hpN hp𝒩 hp hreq ↦ ?_⟩
  obtain ⟨h𝔉N, hπ'⟩ := hN.unpair hπ
  obtain ⟨hΞN, hCN⟩ := hN.unpair hπ'
  have hNV : N ∈ V := hN.elem.1
  have hωN : ZFSet.omega ⊆ N :=
    elemSubmodel_omega_subset hN.mem hN.regular hN.omega hN.elem.2.2 ⟨_, hpN⟩
  have hnN (n : ℕ) : zfNat.{u} n ∈ N := hωN (zfNat_mem_omega n)
  -- The descriptions in the submodel.
  let IN := N ∩ I
  have hINV : IN ∈ V := inter_mem hNV hI
  have h0N : (∅ : ZFSet.{u}) ∈ N := hnN 0
  have hdesc {S a c : ZFSet.{u}} (n : ℕ) (hSN : S ∈ N) (hS : D.IsCond T Y S) (haN : a ∈ N)
      (ha : a ⊆ aleph1In M) (hcN : c ∈ N) (hc : c ∈ C) :
      ZFSet.pair S (ZFSet.pair ∅ (ZFSet.pair (zfNat n) (ZFSet.pair c a))) ∈ IN :=
    ZFSet.mem_inter.mpr ⟨hN.pair hSN (hN.pair h0N (hN.pair (hnN n) (hN.pair hcN haN))),
      ZFSet.pair_mem_prod.mpr ⟨(mem_conds_of_valid hMV hv).mpr ⟨hN.trans hSN, hS⟩,
        ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn h1V).mpr ⟨hN.trans h0N,
          fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n,
            ZFSet.pair_mem_prod.mpr ⟨hc, (mem_powersetIn h1V).mpr ⟨hN.trans haN, ha⟩⟩⟩⟩⟩⟩
  have h𝔉mem {z S' : ZFSet.{u}} {l : ℕ} (hz : z ∈ IN)
      (hS' : ZFSet.pair (ZFSet.pair z (zfNat l)) S' ∈ 𝔉) : S' ∈ N := by
    obtain ⟨S₁, hS₁, h⟩ := hN.pick (hN.section_mem hCN h𝔉N
      (hN.pair (ZFSet.mem_inter.mp hz).1 (hnN l)))
      ⟨S', ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (h𝔉.1 hS')).2, hS'⟩⟩
    exact hfn.2 _ _ _ hS' (ZFSet.mem_sep.mp h).2 ▸ hS₁
  -- The countable ordinal of the submodel.
  let δ := Model.height V N
  have hδ : δ ∈ aleph1In V := hN.height_mem
  have hδ' : δ ∈ aleph1In M := hv.aleph1 ▸ hδ
  have hδs : δ ⊆ aleph1In M := isOrdinal_aleph1In.isTransitive.subset_of_mem hδ'
  have hδN : δ ⊆ N := fun _ h ↦ (ZFSet.mem_inter.mp h).1
  have h0δ : (∅ : ZFSet.{u}) ∈ δ :=
    ZFSet.mem_inter.mpr ⟨hnN 0, omega_subset_aleph1In ZFSet.omega_zero⟩
  obtain ⟨e, he, hef, hepr, heq, hes⟩ := exists_enumeration hδ h0δ
  let b (n : ℕ) : ZFSet.{u} := ZFSet.sep (fun α ↦ ∃ i ∈ zfNat.{u} n, ZFSet.pair i α ∈ e) δ
  have hbδ (n : ℕ) : b n ⊆ δ := ZFSet.sep_subset
  have hbf (n : ℕ) : {z | z ∈ b n}.Finite := finite_initial (fun _ _ h ↦ heq h) n
  have hbN (n : ℕ) : b n ∈ N := hN.finite_mem hpN (hbf n) fun z hz ↦ hδN (hbδ n hz)
  have hbs (n : ℕ) : b n ⊆ aleph1In M := fun _ h ↦ hδs (hbδ n h)
  obtain ⟨c₀, hc₀N, hc₀, -⟩ := hreq 0 p hpN hp𝒩 hp _ (hbN 0) (hbs 0) (hbf 0)
  -- An enumeration of the descriptions, and a function bounding the exceptions.
  obtain ⟨ν, hν, hνf, hνs⟩ := exists_repeating hINV (isCountableIn_of_subset hINV hNV
    (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hN.elem.2.1) (hdesc 0 hpN hp (hbN 0) (hbs 0) hc₀N hc₀)
  have hνr (m : ℕ) : ZFSet.pair (zfNat m) (apply ν (zfNat m)) ∈ ν ∧ apply ν (zfNat m) ∈ IN :=
    ⟨pair_apply_mem (isFunction_of_isFunc hνf) ((dom_eq_of_isFunc hνf).symm ▸ zfNat_mem_omega m),
      apply_mem_codomain hνf (zfNat_mem_omega m)⟩
  obtain ⟨g, hg, hgf, hgd⟩ := exists_late_free hv hMV hT hY hI h𝔉V h𝔉 hΞe hΞs hN hΞN hν hνf
  -- The recursion.
  have hst := definable_stepOn (D := D) hMV hT hY
  obtain ⟨z₀, hz₀⟩ : ∃ z₀ : ZFSet.{u}, z₀ = ∅ := ⟨∅, rfl⟩
  have hz₀V : z₀ ∈ V := hz₀ ▸ empty_mem V
  let R (n x y : ZFSet.{u}) : Prop := ∃ l ∈ ZFSet.omega.{u}, ∃ S ∈ D.conds V T Y,
    ∃ l' ∈ ZFSet.omega.{u}, ∃ S' ∈ D.conds V T Y, x = ZFSet.pair l S ∧ y = ZFSet.pair l' S' ∧
      l ∈ l' ∧ ∃ m ∈ ZFSet.omega.{u}, n ⊆ m ∧ (∀ k ∈ ZFSet.omega.{u}, ZFSet.pair m k ∈ g → k ⊆ l') ∧
      ∃ z ∈ IN, ZFSet.pair m z ∈ ν ∧ ZFSet.pair (ZFSet.pair z l') S' ∈ 𝔉 ∧
      D.StepOn V T Y S z₀ n l' S' ∧ ∃ c ∈ C, ZFSet.pair n c ∈ 𝒞 ∧
      ∃ a ∈ powersetIn V (aleph1In M), (∀ i ∈ n, ∀ α ∈ δ, ZFSet.pair i α ∈ e → α ∈ a) ∧
        ZFSet.pair (ZFSet.pair c a) (ZFSet.pair l' S') ∈ Γ
  have hδV := trans h1V hδ'
  have hR : Definable3 V R := by
    unfold R
    have hst' : DefinablePred V fun ρ ↦ D.StepOn V T Y (ρ 0) z₀ (ρ 1) (ρ 2) (ρ 3) :=
      (show DefinablePred V fun ρ ↦ ∃ z ∈ V, z = z₀ ∧
        D.StepOn V T Y (ρ 0) z (ρ 1) (ρ 2) (ρ 3) by
          zfdef [hst]
          exact hst.reindex fun | 0 => 1 | 1 => 0 | 2 => 2 | 3 => 3 | _ => 4).of_iff
        fun _ _ ↦ by simp [hz₀V]
    zfdef [hst']
    exact hst'.reindex fun | 0 => 4 | 1 => 6 | 2 => 3 | _ => 2
  let A := ZFSet.prod ZFSet.omega ((N ∩ 𝒩) ∩ D.conds V T Y)
  have hA : A ∈ V := prod_mem hω (inter_mem (inter_mem hNV h𝒩) hCV)
  have hpA : ZFSet.pair ∅ p ∈ A := ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero,
    ZFSet.mem_inter.mpr ⟨ZFSet.mem_inter.mpr ⟨hpN, hp𝒩⟩,
      (mem_conds_of_valid hMV hv).mpr ⟨hN.trans hpN, hp⟩⟩⟩
  obtain ⟨f, hf, hff, hf0, hfs⟩ := exists_sequence_of_definable hA hpA hR fun n hn x hx ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨l, hl, S, hS, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
    obtain ⟨hSN, hSC⟩ := ZFSet.mem_inter.mp hS
    obtain ⟨hSN, hS𝒩⟩ := ZFSet.mem_inter.mp hSN
    have hSc := ((mem_conds_of_valid hMV hv).mp hSC).2
    obtain ⟨c, hcN, hc, hnc, l₀, hl₀⟩ := hreq n S hSN hS𝒩 hSc _ (hbN n) (hbs n) (hbf n)
    have hz := hdesc n hSN hSc (hbN n) (hbs n) hcN hc
    obtain ⟨m, hm, hmz⟩ := hνs _ hz n
    obtain ⟨k, hk⟩ := mem_omega_iff.mp (apply_mem_codomain hgf (zfNat_mem_omega m))
    have hbA : b n ∈ powersetIn V (aleph1In M) :=
      (mem_powersetIn h1V).mpr ⟨hN.trans (hbN n), hbs n⟩
    obtain ⟨S', hS', hstep, hΓ'⟩ := h𝔉s S hSC ∅ ((mem_powersetIn h1V).mpr
      ⟨empty_mem V, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩) n (ZFSet.pair c (b n))
      (ZFSet.pair_mem_prod.mpr ⟨hc, hbA⟩) (max (l + 1) (max l₀ k))
      (hl₀ _ (by omega))
    have hS'N := h𝔉mem hz hS'
    have hS'𝒩 := (hΓs _ _ _ _ hΓ').1
    have hS'C := (mem_conds_of_valid hMV hv).mpr ⟨hN.trans hS'N, hstep.cond⟩
    refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, ZFSet.mem_inter.mpr
      ⟨ZFSet.mem_inter.mpr ⟨hS'N, hS'𝒩⟩, hS'C⟩⟩,
      _, zfNat_mem_omega l, S, hSC, _, zfNat_mem_omega _, S', hS'C, rfl, rfl,
      zfNat_mem_iff.mpr (by omega), _, zfNat_mem_omega m, zfNat_subset_iff.mpr hm,
      fun k' _ hk' ↦ ?_, _, hz, hmz, hS',
      hz₀ ▸ (stepOn_iff hv hMV hSc.tree).mpr ⟨hN.trans hS'N, hstep⟩, c, hc, hnc, _, hbA,
      fun i hi α hα hiα ↦ ZFSet.mem_sep.mpr ⟨hα, i, hi, hiα⟩, hΓ'⟩
    rw [← apply_eq_of_mem (isFunction_of_isFunc hgf) hk', hk]
    exact zfNat_subset_iff.mpr (by omega)
  have hfn' (n : ℕ) : ∃ (l : ℕ) (S : ZFSet.{u}), S ∈ N ∧ D.IsCond T Y S ∧
      apply f (zfNat n) = ZFSet.pair (zfNat l) S := by
    obtain ⟨l, hl, S, hS, h⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hff (zfNat_mem_omega n))
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
    obtain ⟨hSN, hSC⟩ := ZFSet.mem_inter.mp hS
    exact ⟨l, S, (ZFSet.mem_inter.mp hSN).1, ((mem_conds_of_valid hMV hv).mp hSC).2, h⟩
  choose ℓ 𝒯 h𝒯N h𝒯 hf𝒯 using hfn'
  have h𝒯0 : 𝒯 0 = p := (ZFSet.pair_inj.mp ((hf𝒯 0).symm.trans hf0)).2
  have hsteps (n : ℕ) : ℓ n < ℓ (n + 1) ∧ (∃ m ≥ n, (∀ k, ZFSet.pair (zfNat m) (zfNat k) ∈ g →
      k ≤ ℓ (n + 1)) ∧ ZFSet.pair (ZFSet.pair (apply ν (zfNat m)) (zfNat (ℓ (n + 1))))
        (𝒯 (n + 1)) ∈ 𝔉) ∧ D.Step T Y (𝒯 n) ∅ n (ℓ (n + 1)) (𝒯 (n + 1)) ∧
      ∃ c, ZFSet.pair (zfNat n) c ∈ 𝒞 ∧ ∃ a, b n ⊆ a ∧
        ZFSet.pair (ZFSet.pair c a) (ZFSet.pair (zfNat (ℓ (n + 1))) (𝒯 (n + 1))) ∈ Γ := by
    have h := hfs _ (zfNat_mem_omega n)
    rw [show insert (zfNat.{u} n) (zfNat n) = zfNat (n + 1) from rfl, hf𝒯, hf𝒯] at h
    obtain ⟨l, -, S, -, l', -, S', -, he1, he2, hll, m, hm, hnm, hgm, z, -, hmz, hS',
      hstep, c, -, hc, a, -, hba, hcΓ⟩ := h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    refine ⟨zfNat_mem_iff.mp hll, ⟨m, zfNat_subset_iff.mp hnm, fun k hk ↦
      zfNat_subset_iff.mp (hgm _ (zfNat_mem_omega k) hk), ?_⟩,
      ((stepOn_iff hv hMV (h𝒯 n).tree).mp (hz₀ ▸ hstep)).2, c, hc, a, fun α hα ↦ ?_, hcΓ⟩
    · rwa [apply_eq_of_mem (isFunction_of_isFunc hνf) hmz]
    · obtain ⟨hα, i, hi, hiα⟩ := ZFSet.mem_sep.mp hα
      exact hba i hi α hα hiα
  have hℓ : StrictMono ℓ := strictMono_nat_of_lt_succ fun n ↦ (hsteps n).1
  have hstep (n : ℕ) := (hsteps n).2.2.1
  -- The intersection.
  let q := ZFSet.sep (fun t ↦ ∀ n ∈ ZFSet.omega.{u}, ∀ x ∈ A, ZFSet.pair n x ∈ f →
    ∀ l ∈ ZFSet.omega.{u}, ∀ S ∈ D.conds V T Y, x = ZFSet.pair l S → t ∈ S) p
  have hqV : q ∈ V := sep_mem_of_definable (by zfdef) (hN.trans hpN)
  have hq (t : ZFSet.{u}) : t ∈ q ↔ ∀ n, t ∈ 𝒯 n := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, h⟩ n ↦ ?_, fun h ↦ ⟨h𝒯0 ▸ h 0,
      fun n hn x _ hnx l _ S _ he ↦ ?_⟩⟩
    · have hn := zfNat_mem_omega.{u} n
      exact h _ hn _ (apply_mem_codomain hff hn) (pair_apply_mem (isFunction_of_isFunc hff)
        ((dom_eq_of_isFunc hff).symm ▸ hn)) _ (zfNat_mem_omega (ℓ n)) _
        ((mem_conds_of_valid hMV hv).mpr ⟨hN.trans (h𝒯N n), h𝒯 n⟩) (hf𝒯 n)
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have := (apply_eq_of_mem (isFunction_of_isFunc hff) hnx).symm.trans (hf𝒯 n)
      exact (ZFSet.pair_inj.mp (he.symm.trans this)).2 ▸ h n
  have hbα (α : ZFSet.{u}) (hα : α ∈ δ) : ∃ i, ∀ n ≥ i, α ∈ b n := by
    obtain ⟨i, rfl⟩ := hes α hα
    exact ⟨i + 1, fun n hn ↦ ZFSet.mem_sep.mpr ⟨hα, _, zfNat_mem_iff.mpr (by omega), hepr i⟩⟩
  have hfree (α : ZFSet.{u}) (hα : α ∈ aleph1In M) (hαδ : α ∉ δ) : ∃ i, ∀ n ≥ i,
      ∀ t ∈ 𝒯 (n + 1), ℓ (n + 1) ≤ lh t → zfNat (lh t) ∈ T →
        ¬D.Fixes α (lh t) (nums (lab (𝒯 (n + 1)) t)) := by
    have hs : δ ⊆ α := by
      have hoα := isOrdinal_aleph1In.mem hα
      rcases (isOrdinal_aleph1In.mem hδ').mem_trichotomous hoα with h | h | h
      exacts [hoα.isTransitive.subset_of_mem h, h ▸ fun _ h ↦ h, absurd h hαδ]
    obtain ⟨i, hi⟩ := Filter.eventually_atTop.mp (hgd α hα hs)
    refine ⟨i, fun n hn t ht hl hjT ↦ ?_⟩
    obtain ⟨m, hm, hgm, hS'⟩ := (hsteps n).2.1
    obtain ⟨k, hk⟩ := mem_omega_iff.mp (apply_mem_codomain hgf (zfNat_mem_omega m))
    have hkg := pair_apply_mem (isFunction_of_isFunc hgf)
      ((dom_eq_of_isFunc hgf).symm ▸ zfNat_mem_omega.{u} m)
    rw [hk] at hkg
    have hbig := (hstep n).big t ht hl hjT
    have hSC := (mem_conds_of_valid hMV hv).mpr ⟨hN.trans (h𝒯N (n + 1)), h𝒯 (n + 1)⟩
    have he : labels (D.stepLabels V T Y 𝔉 (apply ν (zfNat m))) (ℓ (n + 1)) t =
        nums (lab (𝒯 (n + 1)) t) :=
      Set.ext fun d ↦ (mem_stepLabels hMV hv hfn hSC hS' d).trans ⟨fun h ↦ h.2.1,
        fun h ↦ ⟨ht, h, hbig.mono (Nat.zero_le _)⟩⟩
    exact he ▸ hi m (hn.trans hm) k hkg (lh t) ((hgm k hkg).trans hl) hjT _ hl t
      ((h𝒯 (n + 1)).sub ht) rfl (he ▸ hbig.nonempty)
  obtain ⟨hqc, -⟩ := isCond_of_weakRight (h𝒯 0) hℓ hstep (fun α hα ↦ by
    by_cases hαδ : α ∈ δ
    · refine (hbα α hαδ).imp fun i hi n hn ↦ ?_
      obtain ⟨c, -, a, hba, hΓ'⟩ := (hsteps n).2.2.2
      exact (hΓs _ _ _ _ hΓ').2 α (hba (hi n hn))
    · exact (hfree α hα hαδ).imp fun i hi n hn t ht hl hjT ↦
        exists_right_of_not_fixes (hi n hn t ht hl hjT)) hq
  refine ⟨q, hqV, hqc, fun t ht ↦ h𝒯0 ▸ (hq t).mp ht 0, fun n ↦ ?_⟩
  obtain ⟨c, hc, a, -, hΓ'⟩ := (hsteps n).2.2.2
  exact ⟨c, hc, a, _, _, hΓ', h𝒯 _, fun t ht ↦ (hq t).mp ht _⟩

end TopologyByExample.Forcing.CreatureQSet.Params
