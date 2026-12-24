/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FanPureEval

/-!
# Stable pure truth along a generic branch for lifted Laver-fan extensions

Using `FanPureEval.exists_hom_subtree` and `FanPureEval.join_chain_descent`,
we define the canonical branch-tail predicate `PureK1` for a Borel event
`E : CaptureEvents.Borel F₀.poset X (zfNat k)` (with `0 < k`) and prove all
Boolean and countable-union laws:

1. `system_hasCCC`: every `CaptureFan.System V` has `HasCCC V F.poset`.
2. `LargeTransfer`: unified largeness-transfer hypothesis satisfied by both
   `FanPureEval.familyLift_large_transfer_zero` and
   `FanPureEval.familyLift_large_transfer_pos`.
3. `PureK1`: eventual satisfaction of `Value F₀ (At E) (restrict b₀ m)` by `y`
   in `W₁` via any ground Cantor code in `W₀`.
4. `pureK1_iff_of_code_map`, `pureK1_iff_exists_stem`, `pureK1_cyl`,
   `pureK1_mask`, `pureK1_opposite`, `pureK1_same`, `pureK1_sUnion`.
5. `pureK1_false_of_avoid`: ground countable covering implies `¬ PureK1`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureBorelStep
open CaptureFrame CaptureIteration Capture.Trace CaptureEvents CaptureFan CaptureRank
open CreatureQSet (lab definable_snoc snoc_mem_model)

/-! ### 1. Basic helpers for `CaptureFan.System` -/

/-- Helper: if `ZFSet.pair a b ∈ V`, both components belong to `V`. -/
private theorem pair_lr_pk1 {V : Set ZFSet.{u}} [TransitiveModel V] {a b : ZFSet.{u}}
    (hp : ZFSet.pair a b ∈ V) : a ∈ V ∧ b ∈ V :=
  ⟨TransitiveModel.trans (TransitiveModel.trans hp (by
      unfold ZFSet.pair; exact ZFSet.mem_insert _ _)) (ZFSet.mem_singleton.mpr rfl),
   TransitiveModel.trans (TransitiveModel.trans hp (by
      unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))⟩

/-- Helper: `d = dom t` is definable in any transitive model. -/
private theorem def_eq_dom_pk1 (V : Set ZFSet.{u}) [TransitiveModel V] :
    Definable2 V fun t d ↦ d = dom t := by
  have h : Definable2 V fun t d ↦ ∀ a ∈ V, a ∈ d ↔ ∃ b ∈ V, ZFSet.pair a b ∈ t := by zfdef
  refine h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun a ↦ ?_, fun he a _ ↦ ?_⟩
  · by_cases ha : a ∈ V
    · exact (hall a ha).trans (by
        rw [mem_dom]
        exact ⟨fun ⟨b, _, h⟩ ↦ ⟨b, h⟩,
          fun ⟨b, h⟩ ↦ ⟨b, (pair_lr_pk1 (TransitiveModel.trans (hρ 0) h)).2, h⟩⟩)
    · exact ⟨fun h1 ↦ (ha (TransitiveModel.trans (hρ 1) h1)).elim, fun h1 ↦ by
        obtain ⟨b, hb⟩ := mem_dom.mp h1
        exact (ha (pair_lr_pk1 (TransitiveModel.trans (hρ 0) hb)).1).elim⟩
  · rw [he, mem_dom]
    exact ⟨fun ⟨b, h⟩ ↦ ⟨b, (pair_lr_pk1 (TransitiveModel.trans (hρ 0) h)).2, h⟩,
      fun ⟨b, _, h⟩ ↦ ⟨b, h⟩⟩

/-- Helper: `a = (unpack pr).1` and `b = (unpack pr).2` are definable in `V`. -/
private theorem def_fst_snd_pk1 (V : Set ZFSet.{u}) [TransitiveModel V] :
    Definable2 V (fun pr a ↦ a = (unpack pr).1) ∧
    Definable2 V (fun pr b ↦ b = (unpack pr).2) := by
  have h1 : Definable2 V fun pr a ↦
      (∃ x ∈ V, ∃ y ∈ V, pr = ZFSet.pair x y ∧ a = x) ∨
      ((¬ ∃ x ∈ V, ∃ y ∈ V, pr = ZFSet.pair x y) ∧ a = ∅) := by zfdef
  have h2 : Definable2 V fun pr b ↦
      (∃ x ∈ V, ∃ y ∈ V, pr = ZFSet.pair x y ∧ b = y) ∨
      ((¬ ∃ x ∈ V, ∃ y ∈ V, pr = ZFSet.pair x y) ∧ b = ∅) := by zfdef
  refine ⟨h1.of_iff fun ρ hρ ↦ ?_, h2.of_iff fun ρ hρ ↦ ?_⟩
  · rcases unpack_cases (ρ 0) with he | hnp
    · obtain ⟨hx, hy⟩ := pair_lr_pk1 (he ▸ hρ 0)
      exact ⟨fun o ↦ o.elim (fun ⟨_, _, _, _, he', ha⟩ ↦
          ha.trans (ZFSet.pair_inj.mp (he'.symm.trans he)).1)
        (fun ⟨hn, _⟩ ↦ (hn ⟨_, hx, _, hy, he⟩).elim),
        fun ha ↦ .inl ⟨_, hx, _, hy, he, ha⟩⟩
    · have hf : (unpack (ρ 0)).1 = ∅ := congrArg Prod.fst hnp
      dsimp only; rw [hf]
      exact ⟨fun o ↦ o.elim (fun ⟨x, _, y, _, he, ha⟩ ↦ by
          have hp := congrArg Prod.fst (unpack_pair x y)
          rw [← he, hf] at hp; exact ha.trans hp.symm) And.right,
        fun ha ↦ by
          by_cases hex : ∃ x ∈ V, ∃ y ∈ V, ρ 0 = ZFSet.pair x y
          · obtain ⟨x, hx, y, hy, he⟩ := hex
            have hp := congrArg Prod.fst (unpack_pair x y)
            rw [← he, hf] at hp; exact .inl ⟨x, hx, y, hy, he, ha.trans hp⟩
          · exact .inr ⟨hex, ha⟩⟩
  · rcases unpack_cases (ρ 0) with he | hnp
    · obtain ⟨hx, hy⟩ := pair_lr_pk1 (he ▸ hρ 0)
      exact ⟨fun o ↦ o.elim (fun ⟨_, _, _, _, he', ha⟩ ↦
          ha.trans (ZFSet.pair_inj.mp (he'.symm.trans he)).2)
        (fun ⟨hn, _⟩ ↦ (hn ⟨_, hx, _, hy, he⟩).elim),
        fun ha ↦ .inl ⟨_, hx, _, hy, he, ha⟩⟩
    · have hs : (unpack (ρ 0)).2 = ∅ := congrArg Prod.snd hnp
      dsimp only; rw [hs]
      exact ⟨fun o ↦ o.elim (fun ⟨x, _, y, _, he, ha⟩ ↦ by
          have hp := congrArg Prod.snd (unpack_pair x y)
          rw [← he, hs] at hp; exact ha.trans hp.symm) And.right,
        fun ha ↦ by
          by_cases hex : ∃ x ∈ V, ∃ y ∈ V, ρ 0 = ZFSet.pair x y
          · obtain ⟨x, hx, y, hy, he⟩ := hex
            have hp := congrArg Prod.snd (unpack_pair x y)
            rw [← he, hs] at hp; exact .inl ⟨x, hx, y, hy, he, ha.trans hp⟩
          · exact .inr ⟨hex, ha⟩⟩

/-- Helper: `evalCodeOn W k C u` is definable in `W`. -/
private theorem def_evalCodeOn_pk1 (W : Set ZFSet.{u}) [TransitiveModel W] (k : ℕ) :
    Definable2 W fun C u ↦ evalCodeOn W k C u := by
  have hcr : cantorRealsIn W ∈ W := cantorRealsIn_mem
  have hkv : zfNat.{u} k ∈ W := TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega k)
  have h : Definable2 W fun C u ↦ ∃ C' ∈ W, C' = C ∧
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat k) C' A ∧ u ∈ A := by
    zfdef [def_hasEval (V := W) hcr hkv]
  exact h.of_iff fun ρ hρ ↦
    ⟨fun ⟨_, _, hC, A, hAm, hE', hu⟩ ↦ ⟨A, hAm, hC ▸ hE', hu⟩,
     fun ⟨A, hAm, hE', hu⟩ ↦ ⟨ρ 0, hρ 0, rfl, A, hAm, hE', hu⟩⟩

/-- Every ultrafilter Laver forcing `F.poset` satisfies the countable chain condition. -/
theorem system_hasCCC {V : Set ZFSet.{u}} [TransitiveModel V] (F : CaptureFan.System V) :
    HasCCC V F.poset :=
  isSigmaCentredIn_implies_hasCCC _ F.isSigmaCentred

/-- For a generic filter `K` on `F.poset` and any condition `S ∈ K` with stem `s`,
`s = restrict (branch K) (dom s)` and every finite prefix `restrict (branch K) m`
with `dom s ⊆ m` belongs to `S` and extends `s`. -/
theorem stem_eq_restrict_branch {V : Set ZFSet.{u}} [TransitiveModel V]
    {F : CaptureFan.System V} {K : Set ZFSet.{u}} (hK : IsGeneric F.poset K)
    {S s : ZFSet.{u}} (hSK : S ∈ K) (hstem : F.Stem S s) :
    s = restrict (branch K) (dom s) ∧
      ∀ m ∈ ZFSet.omega.{u}, dom s ⊆ m →
        restrict (branch K) m ∈ S ∧ s ⊆ restrict (branch K) m := by
  have hS := hK.subset hSK
  have hSf : S ⊆ finSeqs ZFSet.omega.{u} := (F.mem_poset.mp hS).1.2.1
  have hs_fin := hSf hstem.1
  obtain ⟨l, hlω, hsf⟩ := mem_finSeqs.mp hs_fin
  have hdom_s : dom s = l := dom_eq_of_isFunc hsf
  have hbr_f := System.isFunc_branch hK
  have hsub_br : s ⊆ branch K := fun z hz ↦ by
    obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hz)
    exact (System.pair_mem_branch hK).mpr ⟨S, hSK, s, hstem, hz⟩
  have hres_s : s = restrict (branch K) (dom s) := by
    rw [hdom_s]
    refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
    · obtain ⟨a, ha, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hz)
      exact pair_mem_restrict.mpr ⟨hsub_br hz, ha⟩
    · obtain ⟨hzb, a, ha, b, rfl⟩ := mem_restrict.mp hz
      obtain ⟨b', hb'⟩ := mem_dom.mp (hdom_s.symm ▸ ha)
      have hbe := (isFunction_of_isFunc hbr_f).2 a b b' hzb (hsub_br hb')
      exact hbe ▸ hb'
  have hpref : ∀ m ∈ ZFSet.omega.{u}, dom s ⊆ m →
      restrict (branch K) m ∈ S ∧ s ⊆ restrict (branch K) m := by
    intro m hm hdm
    have hsm : s ⊆ restrict (branch K) m := fun z hz ↦ by
      obtain ⟨a, ha, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hz)
      exact pair_mem_restrict.mpr ⟨hsub_br hz, hdm (mem_dom.mpr ⟨b, hz⟩)⟩
    -- Meet a condition in `K` whose stem has length ≥ `m`.
    obtain ⟨r, hrω⟩ := mem_omega_iff.mp hm
    have hdef : Definable1 V fun p ↦ ∃ t ∈ finSeqs ZFSet.omega.{u}, F.Stem p t ∧ m ⊆ dom t := by
      have _ : m ∈ V := TransitiveModel.trans (M := V) omega_mem hm
      have _ : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
      zfdef [F.definable_stem, def_eq_dom_pk1 V]
    have hdense : F.poset.IsDense (ZFSet.sep (fun p ↦
        ∃ t ∈ finSeqs ZFSet.omega.{u}, F.Stem p t ∧ m ⊆ dom t) F.poset.P) := by
      intro p hp
      obtain ⟨hpl, t₀, ht₀⟩ := F.mem_poset.mp hp
      have hext : ∀ n : ℕ, ∀ t ∈ p, t₀ ⊆ t →
          ∃ t' ∈ p, t₀ ⊆ t' ∧ zfNat.{u} n ⊆ dom t' := by
        intro n
        induction n with
        | zero => intro t ht hst; exact ⟨t, ht, hst, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
        | succ n ih =>
          intro t ht hst
          obtain ⟨t', ht', hst', hdt⟩ := ih t ht hst
          have ht'_fin := hpl.2.1 ht'
          obtain ⟨d', hd'ω, ht'f⟩ := mem_finSeqs.mp ht'_fin
          have hdd : dom t' = d' := dom_eq_of_isFunc ht'f
          by_cases hmem : zfNat.{u} n ∈ dom t'
          · refine ⟨t', ht', hst', fun x hx ↦ ?_⟩
            rcases ZFSet.mem_insert_iff.mp hx with rfl | hx'
            · exact hmem
            · exact hdt hx'
          · have hdt_eq : d' = zfNat.{u} n := by
              obtain ⟨k', rfl⟩ := mem_omega_iff.mp hd'ω
              have hle : n ≤ k' := by
                by_contra hlt; push Not at hlt
                have hkm : zfNat.{u} k' ∈ zfNat.{u} n := zfNat_mem_iff.mpr hlt
                exact ZFSet.mem_irrefl _ (hdd ▸ hdt hkm)
              have heq : k' = n := by
                by_contra hne
                exact hmem (hdd.symm ▸ zfNat_mem_iff.mpr (by omega))
              rw [heq]
            obtain ⟨j, _, _, hj_in⟩ := (ht₀.laver hpl.2.1).2.2 t' ht' hst' ∅ ZFSet.omega_zero
            refine ⟨snoc t' j, hj_in, fun _ h ↦ subset_snoc t' j (hst' h), fun x hx ↦ ?_⟩
            rcases ZFSet.mem_insert_iff.mp hx with rfl | hx'
            · exact mem_dom.mpr ⟨j, hdt_eq ▸ hdd.symm ▸ mem_snoc.mpr (.inl rfl)⟩
            · exact mem_dom.mpr (let ⟨b, hb⟩ := mem_dom.mp (hdt hx'); ⟨b, subset_snoc t' j hb⟩)
      obtain ⟨t', ht', hst', hdt'⟩ := hext r t₀ ht₀.1 (fun _ h ↦ h)
      obtain ⟨hle, hst''⟩ := ht₀.cone hp ht' hst'
      exact ⟨_, ZFSet.mem_sep.mpr ⟨hle.mem_left, t', hpl.2.1 ht', hst'', hrω ▸ hdt'⟩, hle⟩
    obtain ⟨p, hpK, hpD⟩ := hK.meets_dense _ (sep_mem_of_definable hdef F.poset.P_mem) hdense
    obtain ⟨t, _, ht_stem, hmt⟩ := (ZFSet.mem_sep.mp hpD).2
    obtain ⟨w, hwK, hwS, hwp⟩ := hK.directed hSK hpK
    obtain ⟨_, tw, htw⟩ := F.mem_poset.mp (hK.subset hwK)
    have htw_in_S : tw ∈ S := (F.le_iff.mp hwS).2.2 htw.1
    have ht_sub_tw : t ⊆ tw := htw.mono hwp ht_stem
    have htw_sub_br : tw ⊆ branch K := fun z hz ↦ by
      obtain ⟨dw, -, htwf⟩ := mem_finSeqs.mp ((F.mem_poset.mp (hK.subset hwK)).1.2.1 htw.1)
      obtain ⟨a, _, b, _, hze⟩ := ZFSet.mem_prod.mp (htwf.1 hz)
      exact hze.symm ▸ (System.pair_mem_branch hK).mpr ⟨w, hwK, tw, htw, hze ▸ hz⟩
    have hres_eq : restrict (branch K) m = restrict tw m := by
      ext z; rw [mem_restrict, mem_restrict]
      refine ⟨fun ⟨hzb, a, ha, b, hze⟩ ↦ ?_,
        fun ⟨hzt, a, ha, b, hze⟩ ↦ ⟨htw_sub_br hzt, a, ha, b, hze⟩⟩
      have hz_eq : z = ZFSet.pair a b := hze
      rw [hz_eq] at hzb ⊢
      have hdom_tw : a ∈ dom tw := by
        obtain ⟨b', hb'⟩ := mem_dom.mp (hmt ha)
        exact mem_dom.mpr ⟨b', ht_sub_tw hb'⟩
      obtain ⟨b', hb'⟩ := mem_dom.mp hdom_tw
      have hbe := (isFunction_of_isFunc hbr_f).2 a b b' hzb (htw_sub_br hb')
      exact ⟨hbe ▸ hb', a, ha, b, rfl⟩
    have hres_in_S : restrict (branch K) m ∈ S := by
      rw [hres_eq]
      by_cases heq : m = dom tw
      · have : restrict tw m = tw := by
          rw [heq]; ext z; rw [mem_restrict]
          exact ⟨And.left, fun hz ↦ by
            obtain ⟨dw, -, htwf⟩ := mem_finSeqs.mp ((F.mem_poset.mp (hK.subset hwK)).1.2.1 htw.1)
            obtain ⟨a, _, b, _, hze⟩ := ZFSet.mem_prod.mp (htwf.1 hz)
            exact ⟨hz, a, mem_dom.mpr ⟨b, hze ▸ hz⟩, b, hze⟩⟩
        rw [this]; exact htw_in_S
      · have hmd : m ∈ dom tw := by
          obtain ⟨dw, hdwω, htwf⟩ := mem_finSeqs.mp
            ((F.mem_poset.mp (hK.subset hwK)).1.2.1 htw.1)
          have hdd : dom tw = dw := dom_eq_of_isFunc htwf
          obtain ⟨dw_n, hdw_eq⟩ := mem_omega_iff.mp hdwω
          have hlt : r < dw_n := by
            by_contra hge; push Not at hge
            have hsub : zfNat.{u} dw_n ⊆ zfNat.{u} r := zfNat_subset_iff.mpr hge
            have heq' : zfNat.{u} r = zfNat.{u} dw_n := ZFSet.ext fun x ↦
              ⟨fun hx ↦ hdw_eq ▸ hdd ▸ (by
                  obtain ⟨b, hb⟩ := mem_dom.mp (hmt (hrω ▸ hx))
                  exact mem_dom.mpr ⟨b, ht_sub_tw hb⟩),
               fun hx ↦ hsub hx⟩
            exact heq (hrω.trans (heq'.trans (hdw_eq.symm.trans hdd.symm)))
          exact hdd.symm ▸ hdw_eq.symm ▸ hrω.symm ▸ zfNat_mem_iff.mpr hlt
        exact (F.mem_poset.mp hS).1.2.2.1 tw htw_in_S m hmd
    exact ⟨hres_in_S, hsm⟩
  exact ⟨hres_s, hpref⟩

/-! ### 2. `LargeTransfer` and `PureK1` -/

/-- Unified largeness-transfer property from `F₀` (in `W₀`) to `F₁` (in `W₁`)
at tuple `y ∈ tuples W₁ X (zfNat k)`. Satisfied by both
`familyLift_large_transfer_zero` and `familyLift_large_transfer_pos`. -/
def LargeTransfer (W₀ W₁ : Set ZFSet.{u}) [TransitiveModel W₀] [TransitiveModel W₁]
    (F₀ : CaptureFan.System W₀) (F₁ : CaptureFan.System W₁)
    (X y : ZFSet.{u}) (k : ℕ) : Prop :=
  ∀ v ∈ finSeqs ZFSet.omega.{u},
  ∀ R ∈ funsIn W₀ ZFSet.omega.{u} (borel W₀ X (zfNat k)),
  ∀ B ∈ borel W₀ X (zfNat k),
    (∀ t ∈ tuples W₀ X (zfNat k), t ∈ B → Large (F₀.fan v) (fun j ↦ t ∈ apply R j)) →
  ∀ C_B ∈ W₀, (∃ A_B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat k) C_B A_B ∧
      A_B ∩ tuples W₀ X (zfNat k) = B) →
  ∀ C_seq ∈ funsIn W₀ ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat k))),
    (∀ j ∈ ZFSet.omega.{u}, ∃ A_j ∈ W₀,
      HasEval W₀ (cantorRealsIn W₀) (zfNat k) (apply C_seq j) A_j ∧
      A_j ∩ tuples W₀ X (zfNat k) = apply R j) →
    evalCodeOn W₁ k C_B y →
    Large (F₁.fan v) (fun j ↦ evalCodeOn W₁ k (apply C_seq j) y)

/-- Eventual satisfaction of the pure-value sets `Value F₀ (At E) (restrict b₀ m)`
at `y` in `W₁`, witnessed by ground deterministic Cantor codes in `M₀.carrier`. -/
def PureK1 (W₀ W₁ : Set ZFSet.{u}) [TransitiveModel W₀] [TransitiveModel W₁]
    (F₀ : CaptureFan.System W₀) (X : ZFSet.{u}) (k : ℕ)
    (b₀ E y : ZFSet.{u}) : Prop :=
  ∃ m₀ ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u}, m₀ ⊆ m →
    ∃ C ∈ W₀, ∃ B ∈ W₀,
      HasEval W₀ (cantorRealsIn W₀) (zfNat k) C B ∧
      B ∩ tuples W₀ X (zfNat k) =
        ZFSet.sep (Value F₀ (At E) (restrict b₀ m)) (tuples W₀ X (zfNat k)) ∧
      evalCodeOn W₁ k C y

private theorem cbMem_pk1 (V : Set ZFSet.{u}) [TransitiveModel V] (m : ℕ) :
    codeBase.{u} (zfNat m) ∈ V :=
  codeBase_mem (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega m))

/-- Every `CaptureEvents.Borel F₀.poset X (zfNat k) E` yields Borel pure-value
slices `Test M₀.carrier X (zfNat k) (Value F₀ (At E) v)` for every `v ∈ finSeqs ω`. -/
theorem borel_value_test {M₀ : CTM.{u}}
    {F₀ : CaptureFan.System M₀.carrier} {X E v : ZFSet.{u}} {k : ℕ}
    (hX : X ∈ M₀.carrier) (hTrace : TraceCCC M₀.carrier X)
    (hLim : CaptureRank.Limits F₀ X (zfNat k))
    (hE : CaptureEvents.Borel F₀.poset X (zfNat k) E)
    (hv : v ∈ finSeqs ZFSet.omega.{u}) :
    CaptureTraces.Test M₀.carrier X (zfNat k) (Value F₀ (At E) v) :=
  CaptureRank.successor hX (zfNat_mem_omega k) hTrace hLim hE hv

/-- Build an `M₀.carrier`-internal Cantor-code map `P_code : finSeqs ω → codes k`
for the pure-value sets `Value F₀ (At E) v` (for `0 < k`). -/
theorem exists_value_code_map {M₀ : CTM.{u}}
    {F₀ : CaptureFan.System M₀.carrier} {X E : ZFSet.{u}} {k : ℕ}
    (hX : X ∈ M₀.carrier) (hXsub : X ⊆ cantorRealsIn M₀.carrier) (hk : 0 < k)
    (hTrace : TraceCCC M₀.carrier X) (hLim : CaptureRank.Limits F₀ X (zfNat k))
    (hE : CaptureEvents.Borel F₀.poset X (zfNat k) E) :
    ∃ P_code ∈ funsIn M₀.carrier (finSeqs ZFSet.omega.{u})
        (powersetIn M₀.carrier (codeBase (zfNat k))),
      ∀ v ∈ finSeqs ZFSet.omega.{u}, ∃ A ∈ M₀.carrier,
        HasEval M₀.carrier (cantorRealsIn M₀.carrier) (zfNat k) (apply P_code v) A ∧
        A ∩ tuples M₀.carrier X (zfNat k) =
          ZFSet.sep (Value F₀ (At E) v) (tuples M₀.carrier X (zfNat k)) := by
  have hkw : zfNat.{u} k ∈ ZFSet.omega.{u} := zfNat_mem_omega k
  have hkv : zfNat.{u} k ∈ M₀.carrier := TransitiveModel.trans (M := M₀.carrier) omega_mem hkw
  have hcr : cantorRealsIn M₀.carrier ∈ M₀.carrier := cantorRealsIn_mem
  have hcb : codeBase.{u} (zfNat k) ∈ M₀.carrier := cbMem_pk1 M₀.carrier k
  have hpcb : powersetIn M₀.carrier (codeBase (zfNat k)) ∈ M₀.carrier := powersetIn_mem hcb
  have hfm : finSeqs ZFSet.omega.{u} ∈ M₀.carrier := finSeqs_mem_of_mem omega_mem
  have hTx : tuples M₀.carrier X (zfNat k) ∈ M₀.carrier := tuples_mem _ hX _ hkv
  have _ : E ∈ M₀.carrier := hE.toCode.mem
  have hdef_val : Definable2 M₀.carrier fun v t ↦ Value F₀ (At E) v t := by
    have _ := F₀.poset.P_mem
    have _ := F₀.poset.one_mem
    unfold Value System.Pure System.Often
    zfdef [def_at (V := M₀.carrier), F₀.definable_stem, definable_le F₀.poset]
  have hdef : Definable2 M₀.carrier fun v D ↦
      ∃ A ∈ M₀.carrier, HasEval M₀.carrier (cantorRealsIn M₀.carrier) (zfNat k) D A ∧
        ∀ t ∈ M₀.carrier, (t ∈ A ∧ t ∈ tuples M₀.carrier X (zfNat k)) ↔
          (t ∈ tuples M₀.carrier X (zfNat k) ∧ Value F₀ (At E) v t) := by
    zfdef [def_hasEval hcr hkv, hdef_val]
  obtain ⟨P_code, hPm, hPf, hPr⟩ := exists_selector_of_definable hfm hpcb hdef fun v hv ↦ by
    have hB : ZFSet.sep (Value F₀ (At E) v) (tuples M₀.carrier X (zfNat k)) ∈
        borel M₀.carrier X (zfNat k) :=
      borel_value_test hX hTrace hLim hE hv
    obtain ⟨D, hDm, A, hAb, hDA, hAe⟩ := exists_cantor_code_of_borel hX hXsub hk hB
    have hAm : A ∈ M₀.carrier := TransitiveModel.trans (borel_mem _ hcr _ hkv) hAb
    exact ⟨D, (mem_powersetIn hcb).mpr ⟨hDm, hDA.1⟩, A, hAm, hDA, fun t _ ↦ by
      rw [← ZFSet.mem_inter, hAe, ZFSet.mem_sep]⟩
  refine ⟨P_code, (mem_funsIn hfm hpcb).mpr ⟨hPm, hPf⟩, fun v hv ↦ ?_⟩
  obtain ⟨A, hAm, hDA, hiff⟩ := hPr v hv
  refine ⟨A, hAm, hDA, ZFSet.ext fun t ↦ ?_⟩
  by_cases ht : t ∈ M₀.carrier
  · rw [ZFSet.mem_inter, ZFSet.mem_sep]; exact hiff t ht
  · exact ⟨fun h' ↦ (ht (TransitiveModel.trans hTx (ZFSet.mem_inter.mp h').2)).elim,
      fun h' ↦ (ht (TransitiveModel.trans hTx (ZFSet.mem_sep.mp h').1)).elim⟩

/-! ### 3. `PureK1` characterization and Boolean/countable-union laws -/

/-- Helper: `restrict b₀ m ∈ finSeqs ω` when `b₀ : ω → ω`. -/
theorem restrict_mem_finSeqs {b₀ m : ZFSet.{u}}
    (hb : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} b₀) (hm : m ∈ ZFSet.omega.{u}) :
    restrict b₀ m ∈ finSeqs ZFSet.omega.{u} :=
  mem_finSeqs.mpr ⟨m, hm, ⟨fun w hw ↦ by
      obtain ⟨hwb, a, ha, y, rfl⟩ := mem_restrict.mp hw
      exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.pair_mem_prod.mp (hb.1 hwb)).2⟩,
    fun a ha ↦ by
      obtain ⟨y, hy, hu⟩ := hb.2 a (isOrdinal_omega.isTransitive m hm ha)
      exact ⟨y, pair_mem_restrict.mpr ⟨hy, ha⟩,
        fun y' hy' ↦ hu y' (pair_mem_restrict.mp hy').1⟩⟩⟩

/-- Helper: `dom (restrict b₀ m) = m` when `b₀ : ω → ω` and `m ∈ ω`. -/
theorem dom_restrict_omega {b₀ m : ZFSet.{u}}
    (hb : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} b₀) (hm : m ∈ ZFSet.omega.{u}) :
    dom (restrict b₀ m) = m :=
  dom_eq_of_isFunc ⟨fun w hw ↦ by
      obtain ⟨hwb, a, ha, y, rfl⟩ := mem_restrict.mp hw
      exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.pair_mem_prod.mp (hb.1 hwb)).2⟩,
    fun a ha ↦ by
      obtain ⟨y, hy, hu⟩ := hb.2 a (isOrdinal_omega.isTransitive m hm ha)
      exact ⟨y, pair_mem_restrict.mpr ⟨hy, ha⟩,
        fun y' hy' ↦ hu y' (pair_mem_restrict.mp hy').1⟩⟩

/-- Helper: `PureK1` is equivalent to eventual evaluation along any fixed
`W₀`-table `P_code` of Cantor codes for `Value F₀ (At E) v`. -/
theorem pureK1_iff_of_code_map
    {W₀ W₁ : Set ZFSet.{u}} [TransitiveModel W₀] [TransitiveModel W₁]
    {F₀ : CaptureFan.System W₀} {X b₀ E P_code y : ZFSet.{u}} {k : ℕ}
    (hW₀W₁ : W₀ ⊆ W₁) (hX : X ∈ W₀) (hXsub : X ⊆ cantorRealsIn W₀)
    (hbf : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} b₀)
    (hPc : P_code ∈ funsIn W₀ (finSeqs ZFSet.omega.{u}) (powersetIn W₀ (codeBase (zfNat k))))
    (hPc_ev : ∀ v ∈ finSeqs ZFSet.omega.{u}, ∃ A ∈ W₀,
      HasEval W₀ (cantorRealsIn W₀) (zfNat k) (apply P_code v) A ∧
      A ∩ tuples W₀ X (zfNat k) = ZFSet.sep (Value F₀ (At E) v) (tuples W₀ X (zfNat k)))
    (hy : y ∈ tuples W₁ X (zfNat k))
    (hnonpos : ∀ C D, C ∈ W₀ → HasEval W₀ X (zfNat k) C D →
      ¬ Positive W₀ X (zfNat k) D → ¬ evalCodeOn W₁ k C y) :
    PureK1 W₀ W₁ F₀ X k b₀ E y ↔
      ∃ m₀ ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u}, m₀ ⊆ m →
        evalCodeOn W₁ k (apply P_code (restrict b₀ m)) y := by
  have hkw : zfNat.{u} k ∈ ZFSet.omega.{u} := zfNat_mem_omega k
  have hX₁ : X ∈ W₁ := hW₀W₁ hX
  have hXsub₁ : X ⊆ cantorRealsIn W₁ := hXsub.trans (cantorRealsIn_sub_of_subset hW₀W₁)
  have hy_c : y ∈ tuples W₁ (cantorRealsIn W₁) (zfNat k) :=
    tuples_sub_cantor hX₁ hXsub₁ _ hkw hy
  have hcb := cbMem_pk1 W₀ k
  have hpcb := powersetIn_mem hcb
  have hfm : finSeqs ZFSet.omega.{u} ∈ W₀ := finSeqs_mem_of_mem omega_mem
  have hPf := ((mem_funsIn hfm hpcb).mp hPc).2
  constructor
  · rintro ⟨m₀, hm₀, hall⟩
    refine ⟨m₀, hm₀, fun m hm hle ↦ ?_⟩
    obtain ⟨C, hCm, B, -, hCB, hBe, hCy⟩ := hall m hm hle
    have hrm := restrict_mem_finSeqs hbf hm
    obtain ⟨A, -, hA, hAe⟩ := hPc_ev _ hrm
    have hPcm := TransitiveModel.trans hpcb (apply_mem_codomain hPf hrm)
    exact (evalCodeOn_eq_of_agree_on_X hW₀W₁ hX hXsub hCm hPcm hCB hA (fun t ht ↦ by
      have h1 := congrArg (t ∈ ·) hBe
      have h2 := congrArg (t ∈ ·) hAe
      rw [ZFSet.mem_inter, and_iff_left ht] at h1 h2
      exact Iff.of_eq (h1.trans h2.symm)) hnonpos hy_c).mp hCy
  · rintro ⟨m₀, hm₀, hall⟩
    refine ⟨m₀, hm₀, fun m hm hle ↦ ?_⟩
    have hrm := restrict_mem_finSeqs hbf hm
    obtain ⟨A, hAm, hA, hAe⟩ := hPc_ev _ hrm
    have hPcm := TransitiveModel.trans hpcb (apply_mem_codomain hPf hrm)
    exact ⟨apply P_code (restrict b₀ m), hPcm, A, hAm, hA, hAe, hall m hm hle⟩

/-- Helper: `LargeTransfer` gives both positive and negative child transfer
for any `P_code` representing `Value F₀ (At E)`. -/
theorem hom_subtree_of_value_code
    {M₀ : CTM.{u}} {W₁ : Set ZFSet.{u}} [TransitiveModel W₁]
    {F₀ : CaptureFan.System M₀.carrier} {F₁ : CaptureFan.System W₁}
    {X E P_code y S s : ZFSet.{u}} {k : ℕ}
    (hW₀W₁ : M₀.carrier ⊆ W₁) (hX : X ∈ M₀.carrier) (hXsub : X ⊆ cantorRealsIn M₀.carrier)
    (_hk : 0 < k) (hTrace : TraceCCC M₀.carrier X) (hLim : CaptureRank.Limits F₀ X (zfNat k))
    (hE : CaptureEvents.Borel F₀.poset X (zfNat k) E)
    (htr : LargeTransfer M₀.carrier W₁ F₀ F₁ X y k)
    (hPc : P_code ∈ funsIn M₀.carrier (finSeqs ZFSet.omega.{u})
      (powersetIn M₀.carrier (codeBase (zfNat k))))
    (hPc_ev : ∀ v ∈ finSeqs ZFSet.omega.{u}, ∃ A ∈ M₀.carrier,
      HasEval M₀.carrier (cantorRealsIn M₀.carrier) (zfNat k) (apply P_code v) A ∧
      A ∩ tuples M₀.carrier X (zfNat k) =
        ZFSet.sep (Value F₀ (At E) v) (tuples M₀.carrier X (zfNat k)))
    (hy : y ∈ tuples W₁ X (zfNat k))
    (_hnonpos : ∀ C D, C ∈ M₀.carrier → HasEval M₀.carrier X (zfNat k) C D →
      ¬ Positive M₀.carrier X (zfNat k) D → ¬ evalCodeOn W₁ k C y)
    (hS : S ∈ F₁.poset.P) (hstem : F₁.Stem S s) :
    ∃ S' ∈ F₁.poset.P, F₁.poset.Le S' S ∧ F₁.Stem S' s ∧
      ∀ v ∈ S', s ⊆ v →
        (evalCodeOn W₁ k (apply P_code v) y ↔ evalCodeOn W₁ k (apply P_code s) y) := by
  let W₀ := M₀.carrier
  have hkw : zfNat.{u} k ∈ ZFSet.omega.{u} := zfNat_mem_omega k
  have hkv : zfNat.{u} k ∈ W₀ := TransitiveModel.trans (M := W₀) omega_mem hkw
  have hcr₀ : cantorRealsIn W₀ ∈ W₀ := cantorRealsIn_mem
  have hcb := cbMem_pk1 W₀ k
  have hpcb := powersetIn_mem hcb
  have hfm : finSeqs ZFSet.omega.{u} ∈ W₀ := finSeqs_mem_of_mem omega_mem
  have hTx : tuples W₀ X (zfNat k) ∈ W₀ := tuples_mem _ hX _ hkv
  have hBk : borel W₀ X (zfNat k) ∈ W₀ := borel_mem _ hX _ hkv
  have hPcm : P_code ∈ W₀ := ((mem_funsIn hfm hpcb).mp hPc).1
  have hPf := ((mem_funsIn hfm hpcb).mp hPc).2
  have hX₁ : X ∈ W₁ := hW₀W₁ hX
  have hXsub₁ : X ⊆ cantorRealsIn W₁ := hXsub.trans (cantorRealsIn_sub_of_subset hW₀W₁)
  have hy_c : y ∈ tuples W₁ (cantorRealsIn W₁) (zfNat k) :=
    tuples_sub_cantor hX₁ hXsub₁ _ hkw hy
  have hym : y ∈ W₁ :=
    TransitiveModel.trans (M := W₁) (tuples_mem _ cantorRealsIn_mem _ (hW₀W₁ hkv)) hy_c
  refine exists_hom_subtree hW₀W₁ hPcm hym hS hstem ?_ ?_
  · intro v hv hvy
    have hdef_R : Definable2 W₀ fun j B ↦
        B = ZFSet.sep (Value F₀ (At E) (snoc v j)) (tuples W₀ X (zfNat k)) := by
      have _ : v ∈ W₀ := TransitiveModel.trans hfm hv
      have _ : E ∈ W₀ := hE.toCode.mem
      have _ := F₀.poset.P_mem; have _ := F₀.poset.one_mem
      have hdv : Definable2 W₀ fun u t ↦ Value F₀ (At E) u t := by
        unfold Value System.Pure System.Often
        zfdef [def_at (V := W₀), F₀.definable_stem, definable_le F₀.poset]
      have h : Definable2 W₀ fun j B ↦ ∀ t ∈ W₀, t ∈ B ↔
          t ∈ tuples W₀ X (zfNat k) ∧ Value F₀ (At E) (snoc v j) t := by
        zfdef [hdv, CreatureQSet.definable_snoc, CreatureQSet.snoc_mem_model]
      exact h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun t ↦ by
          by_cases ht : t ∈ W₀
          · exact (hall t ht).trans (by rw [ZFSet.mem_sep])
          · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans (hρ 1) h1)).elim,
              fun h1 ↦ (ht (TransitiveModel.trans hTx (ZFSet.mem_sep.mp h1).1)).elim⟩,
        fun he t _ ↦ by rw [he, ZFSet.mem_sep]⟩
    obtain ⟨R, hRm, hRf, hRr⟩ := exists_selector_of_definable omega_mem hBk hdef_R fun j hj ↦
      ⟨_, borel_value_test hX hTrace hLim hE (snoc_mem_finSeqs hv hj), rfl⟩
    have hdef_C : Definable2 W₀ fun j D ↦ D = apply P_code (snoc v j) := by
      have _ : v ∈ W₀ := TransitiveModel.trans hfm hv
      zfdef [def_app, app_mem, CreatureQSet.definable_snoc, CreatureQSet.snoc_mem_model]
    obtain ⟨C_seq, hCsm, hCsf, hCsr⟩ := exists_selector_of_definable omega_mem hpcb hdef_C
      fun j hj ↦ ⟨_, apply_mem_codomain hPf (snoc_mem_finSeqs hv hj), rfl⟩
    obtain ⟨Av, hAvm, hAv, hAve⟩ := hPc_ev v hv
    obtain ⟨a, ha, hall⟩ := htr v hv R ((mem_funsIn omega_mem hBk).mpr ⟨hRm, hRf⟩)
      (ZFSet.sep (Value F₀ (At E) v) (tuples W₀ X (zfNat k)))
      (borel_value_test hX hTrace hLim hE hv)
      (fun t ht htB ↦ by
        obtain ⟨a₀, ha₀, h0⟩ := value_large_children (ZFSet.mem_sep.mp htB).2
        refine ⟨a₀, ha₀, fun j hj ↦ ?_⟩
        have hjw := ((mem_powersetIn omega_mem).mp ((F₀.ultra v hv).sub ha₀)).2 hj
        dsimp only; rw [hRr j hjw, ZFSet.mem_sep]
        exact ⟨ht, h0 j hj⟩)
      (apply P_code v) (TransitiveModel.trans hpcb (apply_mem_codomain hPf hv))
      ⟨Av, hAvm, hAv, hAve⟩
      C_seq ((mem_funsIn omega_mem hpcb).mpr ⟨hCsm, hCsf⟩)
      (fun j hj ↦ by
        rw [hCsr j hj, hRr j hj]
        exact hPc_ev _ (snoc_mem_finSeqs hv hj))
      hvy
    refine ⟨a, ha, fun j hj ↦ ?_⟩
    have hjw := ((mem_powersetIn omega_mem).mp ((F₁.ultra v hv).sub ha)).2 hj
    have := hall j hj
    dsimp only at this ⊢; rwa [hCsr j hjw] at this
  · intro v hv hvy
    have hdef_R : Definable2 W₀ fun j B ↦
        B = ZFSet.sep (fun t ↦ ¬ Value F₀ (At E) (snoc v j) t)
          (tuples W₀ X (zfNat k)) := by
      have _ : v ∈ W₀ := TransitiveModel.trans hfm hv
      have _ : E ∈ W₀ := hE.toCode.mem
      have _ := F₀.poset.P_mem; have _ := F₀.poset.one_mem
      have hdv : Definable2 W₀ fun u t ↦ Value F₀ (At E) u t := by
        unfold Value System.Pure System.Often
        zfdef [def_at (V := W₀), F₀.definable_stem, definable_le F₀.poset]
      have h : Definable2 W₀ fun j B ↦ ∀ t ∈ W₀, t ∈ B ↔
          t ∈ tuples W₀ X (zfNat k) ∧ ¬ Value F₀ (At E) (snoc v j) t := by
        zfdef [hdv, CreatureQSet.definable_snoc, CreatureQSet.snoc_mem_model]
      exact h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun t ↦ by
          by_cases ht : t ∈ W₀
          · exact (hall t ht).trans (by rw [ZFSet.mem_sep])
          · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans (hρ 1) h1)).elim,
              fun h1 ↦ (ht (TransitiveModel.trans hTx (ZFSet.mem_sep.mp h1).1)).elim⟩,
        fun he t _ ↦ by rw [he, ZFSet.mem_sep]⟩
    obtain ⟨R, hRm, hRf, hRr⟩ := exists_selector_of_definable omega_mem hBk hdef_R fun j hj ↦
      ⟨_, (borel_value_test hX hTrace hLim hE (snoc_mem_finSeqs hv hj)).not hX hkv, rfl⟩
    have hdef_C : Definable2 W₀ fun j D ↦
        apply P_code (snoc v j) ⊆ codeBase (zfNat k) ∧
        D = negCode (apply P_code (snoc v j)) := by
      have _ : v ∈ W₀ := TransitiveModel.trans hfm hv
      zfdef [def_negCode_sub (V := W₀) k, def_app, app_mem,
        CreatureQSet.definable_snoc, CreatureQSet.snoc_mem_model]
    obtain ⟨C_seq, hCsm, hCsf, hCsr⟩ := exists_selector_of_definable omega_mem hpcb hdef_C
      fun j hj ↦ by
        obtain ⟨_, _, hAj, -⟩ := hPc_ev _ (snoc_mem_finSeqs hv hj)
        have hcm := TransitiveModel.trans hpcb
          (apply_mem_codomain hPf (snoc_mem_finSeqs hv hj))
        exact ⟨negCode (apply P_code (snoc v j)),
          (mem_powersetIn hcb).mpr ⟨negCode_mem hcm, (hasEval_negCode hcr₀ hAj).1⟩,
          hAj.1, rfl⟩
    obtain ⟨Av, hAvm, hAv, hAve⟩ := hPc_ev v hv
    have hcv_m := TransitiveModel.trans hpcb (apply_mem_codomain hPf hv)
    obtain ⟨AvW, -, hAvW⟩ := hasEval_cantor_lift hW₀W₁ hcv_m hAv
    have hnv_ev : evalCodeOn W₁ k (negCode (apply P_code v)) y :=
      (evalCodeOn_negCode hAvW hy_c).mpr hvy
    have hTc0 := tuples_mem _ hcr₀ _ hkv
    have hBneg : ZFSet.sep (fun t ↦ ¬ Value F₀ (At E) v t) (tuples W₀ X (zfNat k)) ∈
        borel W₀ X (zfNat k) := (borel_value_test hX hTrace hLim hE hv).not hX hkv
    have hBneg_ev : (tuples W₀ (cantorRealsIn W₀) (zfNat k) \ Av) ∩ tuples W₀ X (zfNat k) =
        ZFSet.sep (fun t ↦ ¬ Value F₀ (At E) v t) (tuples W₀ X (zfNat k)) := by
      ext t; simp only [ZFSet.mem_inter, ZFSet.mem_sdiff, ZFSet.mem_sep]
      refine ⟨fun ⟨⟨_, hn⟩, ht⟩ ↦ ⟨ht, fun hv' ↦ hn (by
          have : t ∈ Av ∩ tuples W₀ X (zfNat k) := hAve.symm ▸ ZFSet.mem_sep.mpr ⟨ht, hv'⟩
          exact (ZFSet.mem_inter.mp this).1)⟩,
        fun ⟨ht, hn⟩ ↦ ⟨⟨tuples_sub_cantor hX hXsub _ hkw ht, fun hta ↦ hn (by
          have : t ∈ ZFSet.sep (Value F₀ (At E) v) (tuples W₀ X (zfNat k)) :=
            hAve ▸ ZFSet.mem_inter.mpr ⟨hta, ht⟩
          exact (ZFSet.mem_sep.mp this).2)⟩, ht⟩⟩
    obtain ⟨a, ha, hall⟩ := htr v hv R ((mem_funsIn omega_mem hBk).mpr ⟨hRm, hRf⟩)
      _ hBneg
      (fun t ht htB ↦ by
        obtain ⟨a₀, ha₀, h0⟩ :=
          value_neg_large_children hTx hE.toCode ht hv (ZFSet.mem_sep.mp htB).2
        refine ⟨a₀, ha₀, fun j hj ↦ ?_⟩
        have hjw := ((mem_powersetIn omega_mem).mp ((F₀.ultra v hv).sub ha₀)).2 hj
        dsimp only; rw [hRr j hjw, ZFSet.mem_sep]
        exact ⟨ht, h0 j hj⟩)
      (negCode (apply P_code v)) (negCode_mem hcv_m)
      ⟨_, sdiff_mem hTc0 hAvm, hasEval_negCode hcr₀ hAv, hBneg_ev⟩
      C_seq ((mem_funsIn omega_mem hpcb).mpr ⟨hCsm, hCsf⟩)
      (fun j hj ↦ by
        obtain ⟨Aj, hAjm, hAj, hAje⟩ := hPc_ev _ (snoc_mem_finSeqs hv hj)
        refine ⟨_, sdiff_mem hTc0 hAjm, (hCsr j hj).2 ▸ hasEval_negCode hcr₀ hAj, ?_⟩
        rw [hRr j hj]; ext t; simp only [ZFSet.mem_inter, ZFSet.mem_sdiff, ZFSet.mem_sep]
        refine ⟨fun ⟨⟨_, hn⟩, ht⟩ ↦ ⟨ht, fun hv' ↦ hn (by
            have : t ∈ Aj ∩ tuples W₀ X (zfNat k) := hAje.symm ▸ ZFSet.mem_sep.mpr ⟨ht, hv'⟩
            exact (ZFSet.mem_inter.mp this).1)⟩,
          fun ⟨ht, hn⟩ ↦ ⟨⟨tuples_sub_cantor hX hXsub _ hkw ht, fun hta ↦ hn (by
            have : t ∈ ZFSet.sep (Value F₀ (At E) (snoc v j))
                (tuples W₀ X (zfNat k)) := hAje ▸ ZFSet.mem_inter.mpr ⟨hta, ht⟩
            exact (ZFSet.mem_sep.mp this).2)⟩, ht⟩⟩)
      hnv_ev
    refine ⟨a, ha, fun j hj ↦ ?_⟩
    have hjw := ((mem_powersetIn omega_mem).mp ((F₁.ultra v hv).sub ha)).2 hj
    obtain ⟨Aj, -, hAj, -⟩ := hPc_ev _ (snoc_mem_finSeqs hv hjw)
    have hcm := TransitiveModel.trans hpcb (apply_mem_codomain hPf (snoc_mem_finSeqs hv hjw))
    obtain ⟨_, -, hAjW⟩ := hasEval_cantor_lift hW₀W₁ hcm hAj
    have := hall j hj
    dsimp only at this ⊢; rw [(hCsr j hjw).2] at this
    exact (evalCodeOn_negCode hAjW hy_c).mp this

/-- By genericity of `K₁` over `W₁`, `PureK1` holds iff some condition `S ∈ K₁`
with stem `s` already decides `evalCodeOn W₁ k (apply P_code s) y` homogeneously
above `s` — and for the forward direction we get such an `S` for free. -/
theorem pureK1_iff_exists_hom_stem
    {M₀ : CTM.{u}} {W₁ : Set ZFSet.{u}} [TransitiveModel W₁]
    {F₀ : CaptureFan.System M₀.carrier} {F₁ : CaptureFan.System W₁}
    {K₁ : Set ZFSet.{u}} (hK₁ : IsGeneric F₁.poset K₁)
    {X E P_code y : ZFSet.{u}} {k : ℕ}
    (hW₀W₁ : M₀.carrier ⊆ W₁) (hX : X ∈ M₀.carrier) (hXsub : X ⊆ cantorRealsIn M₀.carrier)
    (hk : 0 < k) (hTrace : TraceCCC M₀.carrier X) (hLim : CaptureRank.Limits F₀ X (zfNat k))
    (hE : CaptureEvents.Borel F₀.poset X (zfNat k) E)
    (htr : LargeTransfer M₀.carrier W₁ F₀ F₁ X y k)
    (hPc : P_code ∈ funsIn M₀.carrier (finSeqs ZFSet.omega.{u})
      (powersetIn M₀.carrier (codeBase (zfNat k))))
    (hPc_ev : ∀ v ∈ finSeqs ZFSet.omega.{u}, ∃ A ∈ M₀.carrier,
      HasEval M₀.carrier (cantorRealsIn M₀.carrier) (zfNat k) (apply P_code v) A ∧
      A ∩ tuples M₀.carrier X (zfNat k) =
        ZFSet.sep (Value F₀ (At E) v) (tuples M₀.carrier X (zfNat k)))
    (hy : y ∈ tuples W₁ X (zfNat k))
    (hnonpos : ∀ C D, C ∈ M₀.carrier → HasEval M₀.carrier X (zfNat k) C D →
      ¬ Positive M₀.carrier X (zfNat k) D → ¬ evalCodeOn W₁ k C y) :
    PureK1 M₀.carrier W₁ F₀ X k (branch K₁) E y ↔
      ∃ S ∈ K₁, ∃ s, F₁.Stem S s ∧ evalCodeOn W₁ k (apply P_code s) y ∧
        ∀ v ∈ S, s ⊆ v →
          (evalCodeOn W₁ k (apply P_code v) y ↔ evalCodeOn W₁ k (apply P_code s) y) := by
  let W₀ := M₀.carrier
  have hbr_f := System.isFunc_branch hK₁
  have hkw : zfNat.{u} k ∈ ZFSet.omega.{u} := zfNat_mem_omega k
  have hkv : zfNat.{u} k ∈ W₁ := TransitiveModel.trans (M := W₁) omega_mem hkw
  have hPcm : P_code ∈ W₁ := hW₀W₁ ((mem_funsIn (finSeqs_mem_of_mem omega_mem)
    (powersetIn_mem (cbMem_pk1 W₀ k))).mp hPc).1
  have hym : y ∈ W₁ := TransitiveModel.trans (M := W₁)
    (tuples_mem _ (hW₀W₁ hX) _ hkv) hy
  have hdef_ev : Definable2 W₁ fun C u ↦ evalCodeOn W₁ k C u := def_evalCodeOn_pk1 W₁ k
  have hQ : Definable1 W₁ fun v ↦ evalCodeOn W₁ k (apply P_code v) y := by
    have h : Definable1 W₁ fun v ↦ ∃ C ∈ W₁, C = apply P_code v ∧ evalCodeOn W₁ k C y := by
      zfdef [def_app (V := W₁), app_mem (V := W₁), hdef_ev]
    exact h.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, he, h'⟩ ↦ by dsimp only; rwa [← he],
       fun h' ↦ ⟨_, apply_mem hPcm (hρ 0), rfl, h'⟩⟩
  rw [pureK1_iff_of_code_map hW₀W₁ hX hXsub hbr_f hPc hPc_ev hy hnonpos]
  constructor
  · rintro ⟨m₀, hm₀, hall⟩
    have hdef : Definable1 W₁ fun S ↦
        ∃ s ∈ finSeqs ZFSet.omega.{u}, F₁.Stem S s ∧ m₀ ⊆ dom s ∧
          ∀ v ∈ S, s ⊆ v →
            (evalCodeOn W₁ k (apply P_code v) y ↔ evalCodeOn W₁ k (apply P_code s) y) := by
      have _ : m₀ ∈ W₁ := TransitiveModel.trans (M := W₁) omega_mem hm₀
      have _ : finSeqs ZFSet.omega.{u} ∈ W₁ := finSeqs_mem_of_mem omega_mem
      zfdef [F₁.definable_stem, def_eq_dom_pk1 W₁, hQ]
    have hdense : F₁.poset.IsDense (ZFSet.sep (fun S ↦
        ∃ s ∈ finSeqs ZFSet.omega.{u}, F₁.Stem S s ∧ m₀ ⊆ dom s ∧
          ∀ v ∈ S, s ⊆ v →
            (evalCodeOn W₁ k (apply P_code v) y ↔ evalCodeOn W₁ k (apply P_code s) y))
        F₁.poset.P) := by
      intro p hp
      obtain ⟨hpl, t₀, ht₀⟩ := F₁.mem_poset.mp hp
      obtain ⟨r, hrω⟩ := mem_omega_iff.mp hm₀
      have hext : ∀ n : ℕ, ∀ t ∈ p, t₀ ⊆ t →
          ∃ t' ∈ p, t₀ ⊆ t' ∧ zfNat.{u} n ⊆ dom t' := by
        intro n; induction n with
        | zero => intro t ht hst; exact ⟨t, ht, hst, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
        | succ n ih =>
          intro t ht hst; obtain ⟨t', ht', hst', hdt⟩ := ih t ht hst
          obtain ⟨d', _, ht'f⟩ := mem_finSeqs.mp (hpl.2.1 ht')
          by_cases hmem : zfNat.{u} n ∈ dom t'
          · exact ⟨t', ht', hst', fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hmem) (hdt ·)⟩
          · obtain ⟨j, _, _, hj_in⟩ := (ht₀.laver hpl.2.1).2.2 t' ht' hst' ∅ ZFSet.omega_zero
            refine ⟨snoc t' j, hj_in,
              fun _ h ↦ subset_snoc t' j (hst' h), fun x hx ↦ ?_⟩
            rcases ZFSet.mem_insert_iff.mp hx with rfl | hx'
            · obtain ⟨d', _, ht'f⟩ := mem_finSeqs.mp (hpl.2.1 ht')
              have hdt_eq : d' = zfNat.{u} n := by
                obtain ⟨k', rfl⟩ := mem_omega_iff.mp ‹_›
                exact congrArg zfNat (by
                  have h1 : ∀ a < n, a < k' := fun a ha ↦ by
                    have hm' : zfNat.{u} a ∈ dom t' := hdt (zfNat_mem_iff.mpr ha)
                    exact zfNat_mem_iff.mp (dom_eq_of_isFunc ht'f ▸ hm')
                  by_contra hne
                  rcases lt_or_gt_of_ne hne with hgt | hlt
                  · exact (lt_irrefl k' (h1 k' hgt))
                  · exact hmem (dom_eq_of_isFunc ht'f ▸ zfNat_mem_iff.mpr hlt))
              exact mem_dom.mpr ⟨j, by
                have := mem_snoc.mpr (.inl rfl : ZFSet.pair (dom t') j = ZFSet.pair (dom t') j ∨ _)
                rwa [dom_eq_of_isFunc ht'f, hdt_eq] at this⟩
            · exact mem_dom.mpr (let ⟨b, hb⟩ := mem_dom.mp (hdt hx'); ⟨b, subset_snoc t' j hb⟩)
      obtain ⟨t', ht', hst', hdt'⟩ := hext r t₀ ht₀.1 (fun _ h ↦ h)
      obtain ⟨hle, hst''⟩ := ht₀.cone hp ht' hst'
      obtain ⟨S', hS', hle', hstem', hhom⟩ := hom_subtree_of_value_code hW₀W₁ hX hXsub hk
        hTrace hLim hE htr hPc hPc_ev hy hnonpos hle.mem_left hst''
      exact ⟨S', ZFSet.mem_sep.mpr ⟨hS', t', hpl.2.1 ht', hstem', hrω ▸ hdt', hhom⟩,
        hle'.trans hle⟩
    obtain ⟨S, hSK, hSD⟩ := hK₁.meets_dense _ (sep_mem_of_definable hdef F₁.poset.P_mem) hdense
    obtain ⟨s, hs_fin, hstem, hds, hhom⟩ := (ZFSet.mem_sep.mp hSD).2
    obtain ⟨dω, hdω, hsf⟩ := mem_finSeqs.mp hs_fin
    have hdom_ω : dom s ∈ ZFSet.omega.{u} := dom_eq_of_isFunc hsf ▸ hdω
    have hres := (stem_eq_restrict_branch hK₁ hSK hstem).1
    exact ⟨S, hSK, s, hstem, hres.symm ▸ hall (dom s) hdom_ω hds, hhom⟩
  · rintro ⟨S, hSK, s, hstem, hsy, hhom⟩
    obtain ⟨d₁, hd₁ω, hs₁f⟩ := mem_finSeqs.mp ((F₁.mem_poset.mp (hK₁.subset hSK)).1.2.1 hstem.1)
    have hdom₁ : dom s ∈ ZFSet.omega.{u} := dom_eq_of_isFunc hs₁f ▸ hd₁ω
    refine ⟨dom s, hdom₁, fun m hm hle ↦ ?_⟩
    obtain ⟨hmem_S, hs_sub⟩ := (stem_eq_restrict_branch hK₁ hSK hstem).2 m hm hle
    exact (hhom _ hmem_S hs_sub).mpr hsy

/-- `PureK1` commutes with negation of a Borel event. -/
theorem pureK1_opposite
    {M₀ : CTM.{u}} {W₁ : Set ZFSet.{u}} [TransitiveModel W₁]
    {F₀ : CaptureFan.System M₀.carrier} {F₁ : CaptureFan.System W₁}
    {K₁ : Set ZFSet.{u}} (hK₁ : IsGeneric F₁.poset K₁)
    {X E y : ZFSet.{u}} {k : ℕ}
    (hW₀W₁ : M₀.carrier ⊆ W₁) (hX : X ∈ M₀.carrier) (hXsub : X ⊆ cantorRealsIn M₀.carrier)
    (hk : 0 < k) (hTrace : TraceCCC M₀.carrier X) (hLim : CaptureRank.Limits F₀ X (zfNat k))
    (hE : CaptureEvents.Borel F₀.poset X (zfNat k) E)
    (htr : LargeTransfer M₀.carrier W₁ F₀ F₁ X y k)
    (hy : y ∈ tuples W₁ X (zfNat k))
    (hnonpos : ∀ C D, C ∈ M₀.carrier → HasEval M₀.carrier X (zfNat k) C D →
      ¬ Positive M₀.carrier X (zfNat k) D → ¬ evalCodeOn W₁ k C y) :
    PureK1 M₀.carrier W₁ F₀ X k (branch K₁)
        (opposite F₀.poset (tuples M₀.carrier X (zfNat k)) E) y ↔
      ¬ PureK1 M₀.carrier W₁ F₀ X k (branch K₁) E y := by
  let W₀ := M₀.carrier
  have hkw : zfNat.{u} k ∈ ZFSet.omega.{u} := zfNat_mem_omega k
  have hkv : zfNat.{u} k ∈ W₀ := TransitiveModel.trans (M := W₀) omega_mem hkw
  have hcr₀ : cantorRealsIn W₀ ∈ W₀ := cantorRealsIn_mem
  have hcb := cbMem_pk1 W₀ k
  have hpcb := powersetIn_mem hcb
  have hfm : finSeqs ZFSet.omega.{u} ∈ W₀ := finSeqs_mem_of_mem omega_mem
  have hTx : tuples W₀ X (zfNat k) ∈ W₀ := tuples_mem _ hX _ hkv
  have hTc0 : tuples W₀ (cantorRealsIn W₀) (zfNat k) ∈ W₀ := tuples_mem _ hcr₀ _ hkv
  have hX₁ : X ∈ W₁ := hW₀W₁ hX
  have hXsub₁ : X ⊆ cantorRealsIn W₁ := hXsub.trans (cantorRealsIn_sub_of_subset hW₀W₁)
  have hy_c : y ∈ tuples W₁ (cantorRealsIn W₁) (zfNat k) :=
    tuples_sub_cantor hX₁ hXsub₁ _ hkw hy
  have hEop : CaptureEvents.Borel F₀.poset X (zfNat k)
      (opposite F₀.poset (tuples W₀ X (zfNat k)) E) :=
    (borel_iff hX hkw).mpr ⟨opposite_code F₀.poset hTx hE.toCode.mem, fun G hG ↦ by
      have hsub := subset_genericExtension F₀.poset hG.one_mem
      have hev_b := ((borel_iff hX hkw).mp hE).2 G hG
      have h_eq : eval (tuples W₀ X (zfNat k))
            (opposite F₀.poset (tuples W₀ X (zfNat k)) E) G =
          CaptureTraces.neg (tuples W₀ X (zfNat k)) (eval (tuples W₀ X (zfNat k)) E G) := by
        ext t; simp only [eval, Happens, ZFSet.mem_sep, CaptureTraces.mem_neg]
        refine and_congr_right fun ht ↦ ⟨?_, ?_⟩
        · rintro ⟨p, hpG, hpt⟩ ⟨_, q, hqG, hqt⟩
          obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hqG
          exact (at_opposite.mp hpt).2.2 r (hG.subset hrG) hrp (hE.toCode.down hrq hqt)
        · intro hno
          have hdef_d : Definable1 W₀ fun p ↦ CaptureEvents.Forces F₀.poset E p t ∨
              Refutes F₀.poset E p t := by
            have htM : t ∈ M₀.carrier := TransitiveModel.trans (M := M₀.carrier) hTx ht
            have hle := definable_le F₀.poset
            have hpair_t : Definable1 M₀.carrier fun r ↦ ZFSet.pair r t ∈ E := by
              have hdef_pair : Definable3 M₀.carrier fun w r t' ↦ w = ZFSet.pair r t' :=
                (PureDelta0.isPair 1 2 0).toDefinablePred
              have h := DefinablePred.bex_const (TransitiveModel.trans (M := M₀.carrier))
                hE.toCode.mem ((hdef_pair.reindex fun | 0 => 0 | 1 => 1 | _ => 2).and
                  (DefinablePred.mem_const hE.toCode.mem 0))
              have h2 : Definable2 M₀.carrier fun r t' ↦ ZFSet.pair r t' ∈ E :=
                h.of_iff fun ρ _ ↦
                  ⟨fun ⟨_, _, he, hm⟩ ↦ by dsimp only at he ⊢; exact he ▸ hm,
                   fun hm ↦ ⟨_, hm, rfl, hm⟩⟩
              have h3 := (h2.reindex fun | 0 => 1 | _ => 0).spec htM
              exact h3.of_iff fun _ _ ↦ Iff.rfl
            have h_inner : Definable2 M₀.carrier fun q p ↦
                F₀.poset.Le q p →
                  ∃ r ∈ F₀.poset.P, F₀.poset.Le r q ∧ ZFSet.pair r t ∈ E :=
              hle.imp (DefinablePred.bex_const (TransitiveModel.trans (M := M₀.carrier))
                F₀.poset.P_mem ((hle.reindex fun | 0 => 0 | _ => 1).and
                  (hpair_t.reindex fun _ ↦ 0)))
            have h1 : Definable1 M₀.carrier fun p ↦ CaptureEvents.Forces F₀.poset E p t :=
              (DefinablePred.ball_const (TransitiveModel.trans (M := M₀.carrier))
                F₀.poset.P_mem h_inner).of_iff fun _ _ ↦ Iff.rfl
            have h2 : Definable1 M₀.carrier fun p ↦ Refutes F₀.poset E p t :=
              (DefinablePred.ball_const (TransitiveModel.trans (M := M₀.carrier))
                F₀.poset.P_mem (hle.imp ((hpair_t.reindex fun _ ↦ 0).not))).of_iff fun _ _ ↦
                Iff.rfl
            exact h1.or h2
          have hd : F₀.poset.IsDense (ZFSet.sep (fun p ↦ CaptureEvents.Forces F₀.poset E p t ∨
              Refutes F₀.poset E p t) F₀.poset.P) := fun p hp ↦ by
            by_cases hr : Refutes F₀.poset E p t
            · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr hr⟩, F₀.poset.le_refl p hp⟩
            · unfold Refutes at hr; push Not at hr
              obtain ⟨q, _, hqp, hqt⟩ := hr
              exact ⟨q, ZFSet.mem_sep.mpr ⟨hqp.mem_left,
                .inl (fun u _ huq ↦ ⟨u, huq.mem_left, F₀.poset.le_refl u huq.mem_left,
                  hE.toCode.down huq hqt⟩)⟩, hqp⟩
          obtain ⟨p, hpG, hpS⟩ := hG.meets_dense _ (sep_mem_of_definable hdef_d F₀.poset.P_mem) hd
          rcases (ZFSet.mem_sep.mp hpS).2 with hf | hr
          · exact (hno ⟨ht, hf.truth hE.toCode.mem (TransitiveModel.trans (M := W₀) hTx ht)
              hG hpG⟩).elim
          · exact ⟨p, hpG, at_opposite.mpr ⟨hG.subset hpG, ht, hr⟩⟩
      let N := M₀.extend F₀.poset hG
      have hsubN : M₀.carrier ⊆ N.carrier := hsub
      have h_mem : eval (tuples W₀ X (zfNat k))
            (opposite F₀.poset (tuples W₀ X (zfNat k)) E) G ∈
          borel N.carrier X (zfNat k) := by
        rw [h_eq, ← tuples_ext hsubN hX hkw]
        exact (borel_closed (V := N.carrier) (hsubN hX) (hsubN hkv)).compl _
          (by rw [tuples_ext hsubN hX hkw]; exact hev_b)
      exact h_mem⟩
  obtain ⟨Pc, hPc, hPc_ev⟩ := exists_value_code_map hX hXsub hk hTrace hLim hE
  have hPcf := ((mem_funsIn hfm hpcb).mp hPc).2
  have hdef_n : Definable2 W₀ fun v D ↦
      apply Pc v ⊆ codeBase (zfNat k) ∧ D = negCode (apply Pc v) := by
    have hPcm' : Pc ∈ W₀ := ((mem_funsIn hfm hpcb).mp hPc).1
    have hdn := def_negCode_sub (V := W₀) k
    have h1 : Definable2 W₀ fun v D ↦
        ∃ C ∈ W₀, C = apply Pc v ∧ C ⊆ codeBase (zfNat k) ∧ D = negCode C := by
      have _ := hcb; have _ := hPcm'
      zfdef [hdn, def_app (V := W₀), app_mem (V := W₀)]
    exact h1.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, hC, hs, hD⟩ ↦ by dsimp only; rw [← hC]; exact ⟨hs, hD⟩,
       fun ⟨hs, hD⟩ ↦ ⟨_, apply_mem hPcm' (hρ 0), rfl, hs, hD⟩⟩
  obtain ⟨Pcn, hPcnm, hPcnf, hPcnr⟩ := exists_selector_of_definable hfm hpcb hdef_n
    fun v hv ↦ by
      obtain ⟨_, _, hAv, -⟩ := hPc_ev v hv
      have hcm := TransitiveModel.trans (M := W₀) hpcb (apply_mem_codomain hPcf hv)
      exact ⟨negCode (apply Pc v),
        (mem_powersetIn hcb).mpr ⟨negCode_mem hcm, (hasEval_negCode hcr₀ hAv).1⟩,
        hAv.1, rfl⟩
  have hPcn_ev : ∀ v ∈ finSeqs ZFSet.omega.{u}, ∃ A ∈ W₀,
      HasEval W₀ (cantorRealsIn W₀) (zfNat k) (apply Pcn v) A ∧
      A ∩ tuples W₀ X (zfNat k) =
        ZFSet.sep (Value F₀ (At (opposite F₀.poset (tuples W₀ X (zfNat k)) E)) v)
          (tuples W₀ X (zfNat k)) := fun v hv ↦ by
    obtain ⟨Av, hAvm, hAv, hAve⟩ := hPc_ev v hv
    refine ⟨_, sdiff_mem hTc0 hAvm, (hPcnr v hv).2 ▸ hasEval_negCode hcr₀ hAv, ?_⟩
    ext t; simp only [ZFSet.mem_inter, ZFSet.mem_sdiff, ZFSet.mem_sep]
    refine ⟨fun ⟨⟨_, hn⟩, ht⟩ ↦ ⟨ht, (value_opposite hTx hE.toCode ht hv).mpr fun hv' ↦ hn (by
        have : t ∈ Av ∩ tuples W₀ X (zfNat k) := hAve.symm ▸ ZFSet.mem_sep.mpr ⟨ht, hv'⟩
        exact (ZFSet.mem_inter.mp this).1)⟩,
      fun ⟨ht, ho⟩ ↦ ⟨⟨tuples_sub_cantor hX hXsub _ hkw ht, fun hta ↦
        (value_opposite hTx hE.toCode ht hv).mp ho (by
          have : t ∈ ZFSet.sep (Value F₀ (At E) v) (tuples W₀ X (zfNat k)) :=
            hAve ▸ ZFSet.mem_inter.mpr ⟨hta, ht⟩
          exact (ZFSet.mem_sep.mp this).2)⟩, ht⟩⟩
  have hneg_iff : ∀ v ∈ finSeqs ZFSet.omega.{u},
      evalCodeOn W₁ k (apply Pcn v) y ↔ ¬ evalCodeOn W₁ k (apply Pc v) y := fun v hv ↦ by
    obtain ⟨_, _, hAv, -⟩ := hPc_ev v hv
    have hcm := TransitiveModel.trans hpcb (apply_mem_codomain hPcf hv)
    obtain ⟨_, -, hAvW⟩ := hasEval_cantor_lift hW₀W₁ hcm hAv
    rw [(hPcnr v hv).2]
    exact evalCodeOn_negCode hAvW hy_c
  rw [pureK1_iff_exists_hom_stem hK₁ hW₀W₁ hX hXsub hk hTrace hLim hEop htr
        ((mem_funsIn hfm hpcb).mpr ⟨hPcnm, hPcnf⟩) hPcn_ev hy hnonpos,
      pureK1_iff_exists_hom_stem hK₁ hW₀W₁ hX hXsub hk hTrace hLim hE htr hPc hPc_ev hy hnonpos]
  constructor
  · rintro ⟨S₁, hS₁K, s₁, hst₁, hy₁, hhom₁⟩ ⟨S₂, hS₂K, s₂, hst₂, hy₂, hhom₂⟩
    obtain ⟨W, hWK, hWS₁, hWS₂⟩ := hK₁.directed hS₁K hS₂K
    obtain ⟨_, sw, hsw⟩ := F₁.mem_poset.mp (hK₁.subset hWK)
    have h1 := (hhom₁ sw ((F₁.le_iff.mp hWS₁).2.2 hsw.1) (hsw.mono hWS₁ hst₁)).mpr hy₁
    have h2 := (hhom₂ sw ((F₁.le_iff.mp hWS₂).2.2 hsw.1) (hsw.mono hWS₂ hst₂)).mpr hy₂
    exact (hneg_iff sw ((F₁.mem_poset.mp (hK₁.subset hWK)).1.2.1 hsw.1)).mp h1 h2
  · intro hnot
    have hdef_hom : Definable1 W₁ fun S ↦
        ∃ s ∈ finSeqs ZFSet.omega.{u}, F₁.Stem S s ∧ ∀ v ∈ S, s ⊆ v →
          (evalCodeOn W₁ k (apply Pc v) y ↔ evalCodeOn W₁ k (apply Pc s) y) := by
      have hPcm : Pc ∈ W₁ := hW₀W₁ ((mem_funsIn hfm hpcb).mp hPc).1
      have _ : finSeqs ZFSet.omega.{u} ∈ W₁ := finSeqs_mem_of_mem omega_mem
      have hdef_ev : Definable2 W₁ fun C u ↦ evalCodeOn W₁ k C u := def_evalCodeOn_pk1 W₁ k
      have _ : y ∈ W₁ := TransitiveModel.trans (M := W₁)
        (tuples_mem _ (hW₀W₁ hX) _ (hW₀W₁ hkv)) hy
      have hQ : Definable1 W₁ fun v ↦ evalCodeOn W₁ k (apply Pc v) y := by
        have h : Definable1 W₁ fun v ↦ ∃ C ∈ W₁, C = apply Pc v ∧ evalCodeOn W₁ k C y := by
          zfdef [def_app (V := W₁), app_mem (V := W₁), hdef_ev]
        exact h.of_iff fun ρ hρ ↦
          ⟨fun ⟨_, _, he, h'⟩ ↦ by dsimp only; rwa [← he],
           fun h' ↦ ⟨_, apply_mem hPcm (hρ 0), rfl, h'⟩⟩
      zfdef [F₁.definable_stem, hQ]
    have hd : F₁.poset.IsDense (ZFSet.sep (fun S ↦
        ∃ s ∈ finSeqs ZFSet.omega.{u}, F₁.Stem S s ∧ ∀ v ∈ S, s ⊆ v →
          (evalCodeOn W₁ k (apply Pc v) y ↔ evalCodeOn W₁ k (apply Pc s) y)) F₁.poset.P) :=
      fun p hp ↦ by
        obtain ⟨_, sp, hsp⟩ := F₁.mem_poset.mp hp
        obtain ⟨S', hS', hle', hst', hhom'⟩ := hom_subtree_of_value_code hW₀W₁ hX hXsub hk
          hTrace hLim hE htr hPc hPc_ev hy hnonpos hp hsp
        have hS'f := (F₁.mem_poset.mp hS').1.2.1
        exact ⟨S', ZFSet.mem_sep.mpr ⟨hS', sp, hS'f hst'.1, hst', hhom'⟩, hle'⟩
    obtain ⟨S, hSK, hSD⟩ := hK₁.meets_dense _ (sep_mem_of_definable hdef_hom F₁.poset.P_mem) hd
    obtain ⟨s, _, hst, hhom⟩ := (ZFSet.mem_sep.mp hSD).2
    have hns : ¬ evalCodeOn W₁ k (apply Pc s) y := fun hs ↦ hnot ⟨S, hSK, s, hst, hs, hhom⟩
    have hSf := (F₁.mem_poset.mp (hK₁.subset hSK)).1.2.1
    refine ⟨S, hSK, s, hst, (hneg_iff s (hSf hst.1)).mpr hns, fun v hv hsv ↦ ?_⟩
    rw [hneg_iff v (hSf hv), hneg_iff s (hSf hst.1)]
    exact not_congr (hhom v hv hsv)

/-- The singleton deterministic Borel code of a cylinder `(i, j, b)`. -/
private def cylCodeAt (i j b : ℕ) : ZFSet.{u} :=
  {ZFSet.pair ∅ (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i) (ZFSet.pair (zfNat j) (zfNat b))))}

private theorem cylCodeAt_mem {V : Set ZFSet.{u}} [TransitiveModel V] (i j b : ℕ) :
    cylCodeAt.{u} i j b ∈ V := by
  have h2 : zfNat.{u} 2 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 2)
  have hi : zfNat.{u} i ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega i)
  have hj : zfNat.{u} j ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega j)
  have hb : zfNat.{u} b ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega b)
  exact singleton_mem (pair_mem (empty_mem V) (pair_mem h2 (pair_mem hi (pair_mem hj hb))))

private theorem hasEval_cylCodeAt {V : Set ZFSet.{u}} [TransitiveModel V]
    {k i j b : ℕ} (hi : i < k) (hb : b < 2) :
    HasEval V (cantorRealsIn V) (zfNat k) (cylCodeAt i j b)
      (cylSet V (cantorRealsIn V) (zfNat k) (zfNat i) (zfNat j) (zfNat b)) := by
  have hcr : cantorRealsIn V ∈ V := cantorRealsIn_mem
  have hkv : zfNat.{u} k ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega k)
  have hT : tuples V (cantorRealsIn V) (zfNat k) ∈ V := tuples_mem _ hcr _ hkv
  let A := cylSet V (cantorRealsIn V) (zfNat k) (zfNat i) (zfNat j) (zfNat b)
  have hAm : A ∈ V := TransitiveModel.trans (borel_mem _ hcr _ hkv)
    (cylinder_borel hcr hkv (cylSet_mem_cylinders hcr hkv
      (zfNat_mem_iff.mpr hi) (zfNat_mem_omega j)
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) (zfNat_mem_iff.mpr hb))))
  have he0 : (∅ : ZFSet.{u}) ∈ finSeqs ZFSet.omega.{u} :=
    mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
      ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ by simp [zfNat] at h⟩⟩
  have hsub : cylCodeAt.{u} i j b ⊆ codeBase (zfNat k) := fun z hz ↦ by
    rw [cylCodeAt, ZFSet.mem_singleton] at hz; subst hz
    exact ZFSet.pair_mem_prod.mpr ⟨he0, ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2, ZFSet.pair_mem_prod.mpr
        ⟨zfNat_mem_iff.mpr hi,
         ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j, zfNat_mem_omega b⟩⟩⟩,
       zfNat i, zfNat_mem_iff.mpr hi, zfNat j, zfNat_mem_omega j,
       zfNat b, zfNat_mem_omega b, rfl⟩))⟩
  have hdet : IsDetCode (cylCodeAt.{u} i j b) := fun _ _ _ h1 h2 ↦ by
    rw [cylCodeAt, ZFSet.mem_singleton] at h1 h2
    exact (ZFSet.pair_inj.mp (h1.trans h2.symm)).2
  let E : ZFSet.{u} := {ZFSet.pair (∅ : ZFSet.{u}) A}
  let r : ZFSet.{u} := {ZFSet.pair (∅ : ZFSet.{u}) (zfNat.{u} 0)}
  have hEm : E ∈ V := singleton_mem (pair_mem (empty_mem V) hAm)
  have hrm : r ∈ V := singleton_mem (pair_mem (empty_mem V)
    (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 0)))
  have hEf : IsFunction E := ⟨fun z hz ↦ by
      rw [ZFSet.mem_singleton.mp hz]; exact ⟨_, _, rfl⟩,
    fun _ _ _ h1 h2 ↦ (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h1)).2.trans
      (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h2)).2.symm⟩
  have hrf : IsFunction r := ⟨fun z hz ↦ by
      rw [ZFSet.mem_singleton.mp hz]; exact ⟨_, _, rfl⟩,
    fun _ _ _ h1 h2 ↦ (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h1)).2.trans
      (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h2)).2.symm⟩
  have hdomE : dom E = {∅} := ZFSet.ext fun s ↦ mem_dom.trans
    ⟨fun ⟨_, h⟩ ↦ ZFSet.mem_singleton.mpr (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)).1,
     fun h ↦ ⟨A, ZFSet.mem_singleton.mpr (ZFSet.mem_singleton.mp h ▸ rfl)⟩⟩
  have hdomr : dom r = {∅} := ZFSet.ext fun s ↦ mem_dom.trans
    ⟨fun ⟨_, h⟩ ↦ ZFSet.mem_singleton.mpr (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)).1,
     fun h ↦ ⟨zfNat 0, ZFSet.mem_singleton.mpr (ZFSet.mem_singleton.mp h ▸ rfl)⟩⟩
  have hE0 : apply E ∅ = A := apply_eq_of_mem hEf (ZFSet.mem_singleton.mpr rfl)
  have hr0 : apply r ∅ = zfNat 0 := apply_eq_of_mem hrf (ZFSet.mem_singleton.mpr rfl)
  have h1m : zfNat.{u} 1 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 1)
  have _ := hT
  refine ⟨hsub, hdet, E, hEm, zfNat 1, h1m, r, hrm,
    ⟨isOrdinal_omega.mem (zfNat_mem_omega 1), hEf, hrf, hdomr.trans hdomE.symm,
     fun s hs ↦ by
       rw [hdomE, ZFSet.mem_singleton] at hs; subst hs
       rw [hr0]; exact zfNat_mem_iff.mpr (by omega),
     fun s hs ↦ by
       rw [hdomE, ZFSet.mem_singleton] at hs; subst hs
       exact .inl ⟨zfNat i, zfNat_mem_iff.mpr hi, zfNat j, zfNat_mem_omega j,
         zfNat b, zfNat_mem_omega b, ZFSet.mem_singleton.mpr rfl, hE0⟩⟩,
    hdomE.symm ▸ ZFSet.mem_singleton.mpr rfl, hE0⟩

/-- `PureK1` on a cylinder base event equals membership of `y` in that cylinder. -/
theorem pureK1_cyl
    {M₀ : CTM.{u}} {W₁ : Set ZFSet.{u}} [TransitiveModel W₁]
    {F₀ : CaptureFan.System M₀.carrier}
    {X b₀ y : ZFSet.{u}} {k i j b : ℕ}
    (hW₀W₁ : M₀.carrier ⊆ W₁) (hX : X ∈ M₀.carrier) (hXsub : X ⊆ cantorRealsIn M₀.carrier)
    (hi : i < k) (hb : b < 2)
    (hbf : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} b₀)
    (hy : y ∈ tuples W₁ X (zfNat k))
    (hnonpos : ∀ C D, C ∈ M₀.carrier → HasEval M₀.carrier X (zfNat k) C D →
      ¬ Positive M₀.carrier X (zfNat k) D → ¬ evalCodeOn W₁ k C y) :
    PureK1 M₀.carrier W₁ F₀ X k b₀
        (ZFSet.prod F₀.poset.P (cylSet M₀.carrier X (zfNat k) (zfNat i) (zfNat j) (zfNat b))) y ↔
      apply (apply y (zfNat i)) (zfNat j) = zfNat b := by
  let W₀ := M₀.carrier
  have hkw : zfNat.{u} k ∈ ZFSet.omega.{u} := zfNat_mem_omega k
  have hkv : zfNat.{u} k ∈ W₀ := TransitiveModel.trans (M := W₀) omega_mem hkw
  have hcr₀ : cantorRealsIn W₀ ∈ W₀ := cantorRealsIn_mem
  have hX₁ : X ∈ W₁ := hW₀W₁ hX
  have hXsub₁ : X ⊆ cantorRealsIn W₁ := hXsub.trans (cantorRealsIn_sub_of_subset hW₀W₁)
  have hy_c : y ∈ tuples W₁ (cantorRealsIn W₁) (zfNat k) :=
    tuples_sub_cantor hX₁ hXsub₁ _ hkw hy
  have hcy_ev : HasEval W₀ (cantorRealsIn W₀) (zfNat k) (cylCodeAt i j b)
      (cylSet W₀ (cantorRealsIn W₀) (zfNat k) (zfNat i) (zfNat j) (zfNat b)) :=
    hasEval_cylCodeAt hi hb
  have hcy_m : cylCodeAt.{u} i j b ∈ W₀ := cylCodeAt_mem i j b
  have hcy_eq : cylSet W₀ (cantorRealsIn W₀) (zfNat k) (zfNat i) (zfNat j) (zfNat b) ∩
      tuples W₀ X (zfNat k) = cylSet W₀ X (zfNat k) (zfNat i) (zfNat j) (zfNat b) := by
    ext t; simp only [ZFSet.mem_inter, cylSet, ZFSet.mem_sep]
    exact ⟨fun ⟨⟨_, h⟩, ht⟩ ↦ ⟨ht, h⟩, fun ⟨ht, h⟩ ↦ ⟨⟨tuples_sub_cantor hX hXsub _ hkw ht, h⟩, ht⟩⟩
  have hcy_W₁ : evalCodeOn W₁ k (cylCodeAt i j b) y ↔
      apply (apply y (zfNat i)) (zfNat j) = zfNat b := by
    have hev : HasEval W₁ (cantorRealsIn W₁) (zfNat k) (cylCodeAt i j b)
        (cylSet W₁ (cantorRealsIn W₁) (zfNat k) (zfNat i) (zfNat j) (zfNat b)) :=
      hasEval_cylCodeAt hi hb
    rw [evalCodeOn_iff_of_hasEval hev]
    change y ∈ ZFSet.sep (fun u ↦ apply (apply u (zfNat i)) (zfNat j) = zfNat b)
      (tuples W₁ (cantorRealsIn W₁) (zfNat k)) ↔ _
    rw [ZFSet.mem_sep, and_iff_right hy_c]
  have hval_eq : ∀ v ∈ finSeqs ZFSet.omega.{u},
      ZFSet.sep (Value F₀ (At (ZFSet.prod F₀.poset.P
        (cylSet W₀ X (zfNat k) (zfNat i) (zfNat j) (zfNat b)))) v) (tuples W₀ X (zfNat k)) =
      cylSet W₀ X (zfNat k) (zfNat i) (zfNat j) (zfNat b) := fun v hv ↦ by
    ext t; simp only [ZFSet.mem_sep, cylSet]
    refine ⟨fun ⟨ht, hval⟩ ↦ ⟨ht, (ZFSet.mem_sep.mp ((value_const F₀ hv).mp hval)).2⟩,
      fun ⟨ht, heq⟩ ↦ ⟨ht, (value_const F₀ hv).mpr (ZFSet.mem_sep.mpr ⟨ht, heq⟩)⟩⟩
  constructor
  · rintro ⟨m₀, hm₀, hall⟩
    obtain ⟨C, hCm, B, -, hCB, hBe, hCy⟩ := hall m₀ hm₀ (fun _ h ↦ h)
    have heq := (evalCodeOn_eq_of_agree_on_X hW₀W₁ hX hXsub hCm hcy_m hCB hcy_ev (fun t ht ↦ by
      have h1 := congrArg (t ∈ ·) hBe
      have h2 := congrArg (t ∈ ·) (hval_eq _ (restrict_mem_finSeqs hbf hm₀))
      have h3 := congrArg (t ∈ ·) hcy_eq
      rw [ZFSet.mem_inter, and_iff_left ht] at h1 h3
      exact Iff.of_eq ((h1.trans h2).trans h3.symm)) hnonpos hy_c).mp hCy
    exact hcy_W₁.mp heq
  · intro heq
    refine ⟨zfNat 0, zfNat_mem_omega 0, fun m hm _ ↦ ?_⟩
    refine ⟨cylCodeAt i j b, hcy_m, _,
      TransitiveModel.trans (borel_mem _ hcr₀ _ hkv)
        (cylinder_borel hcr₀ hkv (cylSet_mem_cylinders hcr₀ hkv
          (zfNat_mem_iff.mpr hi) (zfNat_mem_omega j)
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) (zfNat_mem_iff.mpr hb)))),
      hcy_ev, hcy_eq.trans (hval_eq _ (restrict_mem_finSeqs hbf hm)).symm, hcy_W₁.mpr heq⟩

/-- `PureK1` on a masked event `mask D T E` equals `(∃ q ∈ K₀, q ∈ D) ∧ PureK1 E`. -/
theorem pureK1_mask
    {M₀ : CTM.{u}} {W₁ : Set ZFSet.{u}} [TransitiveModel W₁]
    {F₀ : CaptureFan.System M₀.carrier} {K₀ : Set ZFSet.{u}}
    (hK₀ : IsGeneric F₀.poset K₀)
    {X D E y : ZFSet.{u}} {k : ℕ}
    (hW₀W₁ : M₀.carrier ⊆ W₁) (hX : X ∈ M₀.carrier) (hXsub : X ⊆ cantorRealsIn M₀.carrier)
    (hk : 0 < k) (hD : Region F₀.poset D) (hE : CaptureEvents.Borel F₀.poset X (zfNat k) E)
    (hy : y ∈ tuples W₁ X (zfNat k))
    (hnonpos : ∀ C B, C ∈ M₀.carrier → HasEval M₀.carrier X (zfNat k) C B →
      ¬ Positive M₀.carrier X (zfNat k) B → ¬ evalCodeOn W₁ k C y) :
    PureK1 M₀.carrier W₁ F₀ X k (branch K₀) (mask D (tuples M₀.carrier X (zfNat k)) E) y ↔
      (∃ q ∈ K₀, q ∈ D) ∧ PureK1 M₀.carrier W₁ F₀ X k (branch K₀) E y := by
  let W₀ := M₀.carrier
  have hkw : zfNat.{u} k ∈ ZFSet.omega.{u} := zfNat_mem_omega k
  have hkv : zfNat.{u} k ∈ W₀ := TransitiveModel.trans (M := W₀) omega_mem hkw
  have hcr₀ : cantorRealsIn W₀ ∈ W₀ := cantorRealsIn_mem
  have hX₁ : X ∈ W₁ := hW₀W₁ hX
  have hXsub₁ : X ⊆ cantorRealsIn W₁ := hXsub.trans (cantorRealsIn_sub_of_subset hW₀W₁)
  have hy_c : y ∈ tuples W₁ (cantorRealsIn W₁) (zfNat k) :=
    tuples_sub_cantor hX₁ hXsub₁ _ hkw hy
  have hbr_f := System.isFunc_branch hK₀
  by_cases hhit : ∃ q ∈ K₀, q ∈ D
  · obtain ⟨q, hqK, hqD⟩ := hhit
    obtain ⟨_, s₀, hs₀⟩ := F₀.mem_poset.mp (hK₀.subset hqK)
    obtain ⟨d₀, hd₀ω, hs₀f⟩ := mem_finSeqs.mp
      ((F₀.mem_poset.mp (hK₀.subset hqK)).1.2.1 hs₀.1)
    have hdom₀ : dom s₀ ∈ ZFSet.omega.{u} := dom_eq_of_isFunc hs₀f ▸ hd₀ω
    have hch_all : ∀ m ∈ ZFSet.omega.{u}, dom s₀ ⊆ m → Chosen F₀ D (restrict (branch K₀) m) := by
      intro m hm hdm
      obtain ⟨hmem_q, hsm⟩ := (stem_eq_restrict_branch hK₀ hqK hs₀).2 m hm hdm
      obtain ⟨hle, hstm⟩ := hs₀.cone (hK₀.subset hqK) hmem_q hsm
      exact ⟨_, hle.mem_left, hstm, fun r hr hrle ↦ ⟨r, hr, F₀.poset.le_refl r hr,
        hD.down (hrle.trans hle) hqD⟩⟩
    have hval_eq : ∀ m ∈ ZFSet.omega.{u}, dom s₀ ⊆ m →
        ZFSet.sep (Value F₀ (At (mask D (tuples W₀ X (zfNat k)) E)) (restrict (branch K₀) m))
          (tuples W₀ X (zfNat k)) =
        ZFSet.sep (Value F₀ (At E) (restrict (branch K₀) m)) (tuples W₀ X (zfNat k)) :=
      fun m hm hdm ↦ ZFSet.ext fun t ↦ ZFSet.mem_sep.trans (and_congr_right fun _ ↦
        (value_mask hE.toCode hD).trans (and_iff_right (hch_all m hm hdm))) |>.trans
          ZFSet.mem_sep.symm
    refine ⟨fun ⟨m₀, hm₀, hall⟩ ↦ ⟨⟨q, hqK, hqD⟩, dom s₀ ∪ m₀, ?_, fun m hm hle ↦ ?_⟩,
      fun ⟨_, m₀, hm₀, hall⟩ ↦ ⟨dom s₀ ∪ m₀, ?_, fun m hm hle ↦ ?_⟩⟩
    · obtain ⟨a, ha⟩ := mem_omega_iff.mp hdom₀; obtain ⟨b, hb⟩ := mem_omega_iff.mp hm₀
      rw [ha, hb]; rcases le_total a b with h | h
      · have : zfNat.{u} a ∪ zfNat.{u} b = zfNat.{u} b := ZFSet.ext fun x ↦
          ZFSet.mem_union.trans ⟨fun o ↦ o.elim (zfNat_subset_iff.mpr h ·) id, Or.inr⟩
        rw [this]; exact zfNat_mem_omega b
      · have : zfNat.{u} a ∪ zfNat.{u} b = zfNat.{u} a := ZFSet.ext fun x ↦
          ZFSet.mem_union.trans ⟨fun o ↦ o.elim id (zfNat_subset_iff.mpr h ·), Or.inl⟩
        rw [this]; exact zfNat_mem_omega a
    · obtain ⟨C, hCm, B, hBm, hCB, hBe, hCy⟩ :=
        hall m hm (fun _ h ↦ hle (ZFSet.mem_union.mpr (.inr h)))
      exact ⟨C, hCm, B, hBm, hCB,
        hBe.trans (hval_eq m hm (fun _ h ↦ hle (ZFSet.mem_union.mpr (.inl h)))), hCy⟩
    · obtain ⟨a, ha⟩ := mem_omega_iff.mp hdom₀; obtain ⟨b, hb⟩ := mem_omega_iff.mp hm₀
      rw [ha, hb]; rcases le_total a b with h | h
      · have : zfNat.{u} a ∪ zfNat.{u} b = zfNat.{u} b := ZFSet.ext fun x ↦
          ZFSet.mem_union.trans ⟨fun o ↦ o.elim (zfNat_subset_iff.mpr h ·) id, Or.inr⟩
        rw [this]; exact zfNat_mem_omega b
      · have : zfNat.{u} a ∪ zfNat.{u} b = zfNat.{u} a := ZFSet.ext fun x ↦
          ZFSet.mem_union.trans ⟨fun o ↦ o.elim id (zfNat_subset_iff.mpr h ·), Or.inl⟩
        rw [this]; exact zfNat_mem_omega a
    · obtain ⟨C, hCm, B, hBm, hCB, hBe, hCy⟩ :=
        hall m hm (fun _ h ↦ hle (ZFSet.mem_union.mpr (.inr h)))
      exact ⟨C, hCm, B, hBm, hCB,
        hBe.trans (hval_eq m hm (fun _ h ↦ hle (ZFSet.mem_union.mpr (.inl h)))).symm, hCy⟩
  · refine iff_of_false ?_ (fun h ↦ hhit h.1)
    rintro ⟨m₀, hm₀, hall⟩
    have _ : D ∈ W₀ := hD.mem
    have hdef : Definable1 W₀ fun p ↦ p ∈ D ∨ ∀ r ∈ D, ¬ F₀.poset.Compat p r := by
      zfdef [compat_def F₀.poset]
    have hd : F₀.poset.IsDense (ZFSet.sep (fun p ↦ p ∈ D ∨ ∀ r ∈ D, ¬ F₀.poset.Compat p r)
        F₀.poset.P) := fun p hp ↦ by
      by_cases hex : ∃ r ∈ D, F₀.poset.Compat p r
      · obtain ⟨r, hrD, w, hw, hwp, hwr⟩ := hex
        exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inl (hD.down hwr hrD)⟩, hwp⟩
      · push Not at hex
        exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr hex⟩, F₀.poset.le_refl p hp⟩
    obtain ⟨q, hqK, hqS⟩ := hK₀.meets_dense _ (sep_mem_of_definable hdef F₀.poset.P_mem) hd
    have hq_inc : ∀ r ∈ D, ¬ F₀.poset.Compat q r :=
      (ZFSet.mem_sep.mp hqS).2.resolve_left fun hqD ↦ hhit ⟨q, hqK, hqD⟩
    obtain ⟨_, s₀, hs₀⟩ := F₀.mem_poset.mp (hK₀.subset hqK)
    obtain ⟨d₀, hd₀ω, hs₀f⟩ := mem_finSeqs.mp
      ((F₀.mem_poset.mp (hK₀.subset hqK)).1.2.1 hs₀.1)
    have hdom₀ : dom s₀ ∈ ZFSet.omega.{u} := dom_eq_of_isFunc hs₀f ▸ hd₀ω
    have hm_ex : ∃ m ∈ ZFSet.omega.{u}, dom s₀ ⊆ m ∧ m₀ ⊆ m := by
      obtain ⟨a, ha⟩ := mem_omega_iff.mp hdom₀; obtain ⟨b, hb⟩ := mem_omega_iff.mp hm₀
      exact ⟨zfNat (max a b), zfNat_mem_omega _,
        ha ▸ zfNat_subset_iff.mpr (le_max_left a b),
        hb ▸ zfNat_subset_iff.mpr (le_max_right a b)⟩
    obtain ⟨m, hm, hdm₀, hm₀m⟩ := hm_ex
    obtain ⟨hmem_q, hsm⟩ := (stem_eq_restrict_branch hK₀ hqK hs₀).2 m hm hdm₀
    obtain ⟨hqm, hstm⟩ := hs₀.cone (hK₀.subset hqK) hmem_q hsm
    have hnch : ¬ Chosen F₀ D (restrict (branch K₀) m) := by
      rintro ⟨p, hp, hstp, hf⟩
      obtain ⟨w, hw, hwp, hwqm⟩ := hstp.compat hp hstm hqm.mem_left
      obtain ⟨r, hr, hrw, hrD⟩ := hf w hw hwp
      exact hq_inc r hrD ⟨r, hr, (hrw.trans hwqm).trans hqm, F₀.poset.le_refl r hr⟩
    obtain ⟨C, hCm, B, -, hCB, hBe, hCy⟩ := hall m hm hm₀m
    have hB_emp : B ∩ tuples W₀ X (zfNat k) = ∅ := hBe.trans (ZFSet.ext fun t ↦
      ⟨fun ht ↦ (hnch ((value_mask hE.toCode hD).mp (ZFSet.mem_sep.mp ht).2).1).elim,
       fun ht ↦ (ZFSet.notMem_empty _ ht).elim⟩)
    have hemp_ev := hasEval_emptyCode (V := W₀) hcr₀ hk
    have hnot_Cy : ¬ evalCodeOn W₁ k (emptyCode W₀ k) y := fun he ↦ by
      have hnp : ¬ Positive W₀ X (zfNat k) ∅ := fun hpos ↦ by
        obtain ⟨_, _, _, _, hm'⟩ := hpos ∅ (empty_mem W₀) (ZFSet.empty_subset _) isCountableIn_empty
        exact ZFSet.notMem_empty _ hm'
      have ht := hasEval_trace hX hXsub hemp_ev
      have he' : (∅ : ZFSet.{u}) ∩ tuples W₀ X (zfNat k) = ∅ := by ext u; simp
      rw [he'] at ht
      exact hnonpos _ _ (emptyCode_mem k) ht hnp he
    exact hnot_Cy ((evalCodeOn_eq_of_agree_on_X hW₀W₁ hX hXsub hCm (emptyCode_mem k)
      hCB hemp_ev (fun t ht ↦ by
        have h1 := congrArg (t ∈ ·) hB_emp
        rw [ZFSet.mem_inter, and_iff_left ht] at h1
        exact Iff.of_eq h1) hnonpos hy_c).mp hCy)

/-- `PureK1` respects forcing equivalence `Same F₀.poset T E F q₀` for `q₀ ∈ K₀`. -/
theorem pureK1_same
    {M₀ : CTM.{u}} {W₁ : Set ZFSet.{u}} [TransitiveModel W₁]
    {F₀ : CaptureFan.System M₀.carrier} {K₀ : Set ZFSet.{u}}
    (hK₀ : IsGeneric F₀.poset K₀)
    {X E F q₀ y : ZFSet.{u}} {k : ℕ}
    (hq₀ : q₀ ∈ K₀)
    (hsame : Same F₀.poset (tuples M₀.carrier X (zfNat k)) E F q₀) :
    PureK1 M₀.carrier W₁ F₀ X k (branch K₀) E y ↔
      PureK1 M₀.carrier W₁ F₀ X k (branch K₀) F y := by
  let W₀ := M₀.carrier
  obtain ⟨_, s₀, hs₀⟩ := F₀.mem_poset.mp (hK₀.subset hq₀)
  obtain ⟨d₀, hd₀ω, hs₀f⟩ := mem_finSeqs.mp
    ((F₀.mem_poset.mp (hK₀.subset hq₀)).1.2.1 hs₀.1)
  have hdom₀ : dom s₀ ∈ ZFSet.omega.{u} := dom_eq_of_isFunc hs₀f ▸ hd₀ω
  have hval_eq : ∀ m ∈ ZFSet.omega.{u}, dom s₀ ⊆ m →
      ZFSet.sep (Value F₀ (At E) (restrict (branch K₀) m)) (tuples W₀ X (zfNat k)) =
      ZFSet.sep (Value F₀ (At F) (restrict (branch K₀) m)) (tuples W₀ X (zfNat k)) := by
    intro m hm hdm
    obtain ⟨hmem_q, hsm⟩ := (stem_eq_restrict_branch hK₀ hq₀ hs₀).2 m hm hdm
    obtain ⟨hqm, hstm⟩ := hs₀.cone (hK₀.subset hq₀) hmem_q hsm
    ext t; simp only [ZFSet.mem_sep]
    refine and_congr_right fun ht ↦ ?_
    rw [value_iff, value_iff]
    constructor
    · rintro ⟨p, hp, hstp, hf⟩
      obtain ⟨hr, hstr⟩ := hstp.inter hp hstm hqm.mem_left
      have hrp : F₀.poset.Le (p ∩ laverSubtree q₀ (restrict (branch K₀) m)) p :=
        F₀.le_iff.mpr ⟨hr, hp, fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩
      have hrq : F₀.poset.Le (p ∩ laverSubtree q₀ (restrict (branch K₀) m)) q₀ :=
        (F₀.le_iff.mpr ⟨hr, hqm.mem_left, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩).trans hqm
      exact ⟨_, hr, hstr, ((hsame.mono hrq).forces ht).mp (hf.mono hrp)⟩
    · rintro ⟨p, hp, hstp, hf⟩
      obtain ⟨hr, hstr⟩ := hstp.inter hp hstm hqm.mem_left
      have hrp : F₀.poset.Le (p ∩ laverSubtree q₀ (restrict (branch K₀) m)) p :=
        F₀.le_iff.mpr ⟨hr, hp, fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩
      have hrq : F₀.poset.Le (p ∩ laverSubtree q₀ (restrict (branch K₀) m)) q₀ :=
        (F₀.le_iff.mpr ⟨hr, hqm.mem_left, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩).trans hqm
      exact ⟨_, hr, hstr, ((hsame.mono hrq).forces ht).mpr (hf.mono hrp)⟩
  have hmax : ∀ {a b : ZFSet.{u}}, a ∈ ZFSet.omega.{u} → b ∈ ZFSet.omega.{u} →
      ∃ c ∈ ZFSet.omega.{u}, a ⊆ c ∧ b ⊆ c := fun ha hb ↦ by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp ha; obtain ⟨n, rfl⟩ := mem_omega_iff.mp hb
    exact ⟨zfNat (max m n), zfNat_mem_omega _,
      zfNat_subset_iff.mpr (le_max_left m n), zfNat_subset_iff.mpr (le_max_right m n)⟩
  constructor
  · rintro ⟨m₀, hm₀, hall⟩
    obtain ⟨m₁, hm₁, hd, hm⟩ := hmax hdom₀ hm₀
    refine ⟨m₁, hm₁, fun m hm' hle ↦ ?_⟩
    obtain ⟨C, hCm, B, hBm, hCB, hBe, hCy⟩ := hall m hm' (hm.trans hle)
    exact ⟨C, hCm, B, hBm, hCB, hBe.trans (hval_eq m hm' (hd.trans hle)), hCy⟩
  · rintro ⟨m₀, hm₀, hall⟩
    obtain ⟨m₁, hm₁, hd, hm⟩ := hmax hdom₀ hm₀
    refine ⟨m₁, hm₁, fun m hm' hle ↦ ?_⟩
    obtain ⟨C, hCm, B, hBm, hCB, hBe, hCy⟩ := hall m hm' (hm.trans hle)
    exact ⟨C, hCm, B, hBm, hCB, hBe.trans (hval_eq m hm' (hd.trans hle)).symm, hCy⟩

/-- If `q₀ ∈ K₀` forces (via a ground countable `E₀ ∈ M₀.carrier`, `E₀ ⊆ X`)
that no distinct `k`-tuple avoiding `E₀` satisfies `E`, then `¬ PureK1 ... E y`. -/
theorem pureK1_false_of_avoid
    {M₀ : CTM.{u}} {W₁ : Set ZFSet.{u}} [TransitiveModel W₁]
    {F₀ : CaptureFan.System M₀.carrier} {K₀ : Set ZFSet.{u}}
    (hK₀ : IsGeneric F₀.poset K₀)
    {X E E₀ q₀ y : ZFSet.{u}} {k : ℕ}
    (_hW₀W₁ : M₀.carrier ⊆ W₁) (hX : X ∈ M₀.carrier) (hXsub : X ⊆ cantorRealsIn M₀.carrier)
    (_hk : 0 < k) (hq₀ : q₀ ∈ K₀)
    (hE₀m : E₀ ∈ M₀.carrier) (hE₀X : E₀ ⊆ X) (hE₀c : IsCountableIn M₀.carrier E₀)
    (havoid : ∀ r ∈ F₀.poset.P, F₀.poset.Le r q₀ →
      ∀ t ∈ tuples M₀.carrier X (zfNat k), Distinct (zfNat k) t →
        CaptureVertices.Avoids (zfNat k) t E₀ → ¬ CaptureEvents.Forces F₀.poset E r t)
    (_hy : y ∈ tuples W₁ X (zfNat k))
    (hnonpos : ∀ C D, C ∈ M₀.carrier → HasEval M₀.carrier X (zfNat k) C D →
      ¬ Positive M₀.carrier X (zfNat k) D → ¬ evalCodeOn W₁ k C y) :
    ¬ PureK1 M₀.carrier W₁ F₀ X k (branch K₀) E y := by
  rintro ⟨m₀, hm₀, hall⟩
  obtain ⟨_, s₀, hs₀⟩ := F₀.mem_poset.mp (hK₀.subset hq₀)
  obtain ⟨d₀, hd₀ω, hs₀f⟩ := mem_finSeqs.mp
    ((F₀.mem_poset.mp (hK₀.subset hq₀)).1.2.1 hs₀.1)
  have hdom₀ : dom s₀ ∈ ZFSet.omega.{u} := dom_eq_of_isFunc hs₀f ▸ hd₀ω
  have hmax_m : ∃ m ∈ ZFSet.omega.{u}, dom s₀ ⊆ m ∧ m₀ ⊆ m := by
    obtain ⟨a, ha⟩ := mem_omega_iff.mp hdom₀; obtain ⟨b, hb⟩ := mem_omega_iff.mp hm₀
    exact ⟨zfNat (max a b), zfNat_mem_omega _,
      ha ▸ zfNat_subset_iff.mpr (le_max_left a b),
      hb ▸ zfNat_subset_iff.mpr (le_max_right a b)⟩
  obtain ⟨m, hm, hdm, hm₀m⟩ := hmax_m
  obtain ⟨C, hCm, B, -, hCB, hBe, hCy⟩ := hall m hm hm₀m
  have hnp : ¬ Positive M₀.carrier X (zfNat k) (B ∩ tuples M₀.carrier X (zfNat k)) := by
    rw [hBe]; intro hpos
    obtain ⟨t, ht, hdt, hat, htS⟩ := hpos E₀ hE₀m hE₀X hE₀c
    obtain ⟨p, hp, hstp, hf⟩ := value_iff.mp (ZFSet.mem_sep.mp htS).2
    obtain ⟨hmem_q, hsm⟩ := (stem_eq_restrict_branch hK₀ hq₀ hs₀).2 m hm hdm
    obtain ⟨hqm, hstm⟩ := hs₀.cone (hK₀.subset hq₀) hmem_q hsm
    obtain ⟨r, hr, hrp, hrqm⟩ := hstp.compat hp hstm hqm.mem_left
    exact havoid r hr (hrqm.trans hqm) t ht hdt hat (hf.mono hrp)
  exact hnonpos C _ hCm (hasEval_trace hX hXsub hCB) hnp hCy

set_option linter.longDeclaration false in
/-- `PureK1` commutes with countable unions of Borel events. -/
theorem pureK1_sUnion
    {M₀ : CTM.{u}} {W₁ : Set ZFSet.{u}} [TransitiveModel W₁]
    {F₀ : CaptureFan.System M₀.carrier} {F₁ : CaptureFan.System W₁}
    {K₁ : Set ZFSet.{u}} (hK₁ : IsGeneric F₁.poset K₁)
    {X C_fam y : ZFSet.{u}} {k : ℕ}
    (hW₀W₁ : M₀.carrier ⊆ W₁) (hX : X ∈ M₀.carrier) (hXsub : X ⊆ cantorRealsIn M₀.carrier)
    (hk : 0 < k) (hTrace : TraceCCC M₀.carrier X) (hLim : CaptureRank.Limits F₀ X (zfNat k))
    (hCm : C_fam ∈ M₀.carrier) (hCcnt : IsCountableIn M₀.carrier C_fam)
    (hCb : ∀ F ∈ C_fam, CaptureEvents.Borel F₀.poset X (zfNat k) F)
    (htr : LargeTransfer M₀.carrier W₁ F₀ F₁ X y k)
    (hy : y ∈ tuples W₁ X (zfNat k))
    (hnonpos : ∀ C D, C ∈ M₀.carrier → HasEval M₀.carrier X (zfNat k) C D →
      ¬ Positive M₀.carrier X (zfNat k) D → ¬ evalCodeOn W₁ k C y) :
    PureK1 M₀.carrier W₁ F₀ X k (branch K₁) (ZFSet.sUnion C_fam) y ↔
      ∃ F ∈ C_fam, PureK1 M₀.carrier W₁ F₀ X k (branch K₁) F y := by
  let W₀ := M₀.carrier
  have hkw : zfNat.{u} k ∈ ZFSet.omega.{u} := zfNat_mem_omega k
  have hkv : zfNat.{u} k ∈ W₀ := TransitiveModel.trans (M := W₀) omega_mem hkw
  have hcr₀ : cantorRealsIn W₀ ∈ W₀ := cantorRealsIn_mem
  have hcb := cbMem_pk1 W₀ k
  have hpcb := powersetIn_mem hcb
  have hfm : finSeqs ZFSet.omega.{u} ∈ W₀ := finSeqs_mem_of_mem omega_mem
  have hTx : tuples W₀ X (zfNat k) ∈ W₀ := tuples_mem _ hX _ hkv
  have hBk : borel W₀ X (zfNat k) ∈ W₀ := borel_mem _ hX _ hkv
  have hX₁ : X ∈ W₁ := hW₀W₁ hX
  have hXsub₁ : X ⊆ cantorRealsIn W₁ := hXsub.trans (cantorRealsIn_sub_of_subset hW₀W₁)
  have hy_c : y ∈ tuples W₁ (cantorRealsIn W₁) (zfNat k) :=
    tuples_sub_cantor hX₁ hXsub₁ _ hkw hy
  have hbr_f := System.isFunc_branch hK₁
  have hEU : CaptureEvents.Borel F₀.poset X (zfNat k) (ZFSet.sUnion C_fam) :=
    (borel_iff hX hkw).mpr
      ⟨⟨sUnion_mem hCm,
        fun pr hpr ↦ by
          obtain ⟨F, hFC, hp⟩ := ZFSet.mem_sUnion.mp hpr
          exact (hCb F hFC).toCode.sub hp,
        fun {p q t} hqp hmem ↦ by
          obtain ⟨F, hFC, hFp⟩ := ZFSet.mem_sUnion.mp hmem
          exact ZFSet.mem_sUnion.mpr ⟨F, hFC, (hCb F hFC).toCode.down hqp hFp⟩⟩,
       fun G hG ↦ by
         have hsub := subset_genericExtension F₀.poset hG.one_mem
         have heq : eval (tuples W₀ X (zfNat k)) (ZFSet.sUnion C_fam) G =
             ZFSet.sUnion (ZFSet.sep (fun A ↦
               ∃ F ∈ C_fam, A = eval (tuples W₀ X (zfNat k)) F G)
               (borel (M₀.extend F₀.poset hG).carrier X (zfNat k))) := by
           ext t; simp only [eval, Happens, ZFSet.mem_sep, ZFSet.mem_sUnion]
           constructor
           · rintro ⟨ht, p, hpG, hmem⟩
             obtain ⟨F, hFC, hpt⟩ := ZFSet.mem_sUnion.mp hmem
             have hFb : eval (tuples W₀ X (zfNat k)) F G ∈
                 borel (M₀.extend F₀.poset hG).carrier X (zfNat k) :=
               ((borel_iff hX hkw).mp (hCb F hFC)).2 G hG
             exact ⟨_, ⟨hFb, F, hFC, rfl⟩, by
               simpa only [eval, Happens, ZFSet.mem_sep] using ⟨ht, p, hpG, hpt⟩⟩
           · rintro ⟨A, ⟨_, F, hFC, rfl⟩, hAt⟩
             obtain ⟨ht, p, hpG, hpt⟩ := by simpa only [eval, Happens, ZFSet.mem_sep] using hAt
             exact ⟨ht, p, hpG, ZFSet.mem_sUnion.mpr ⟨F, hFC, hpt⟩⟩
         let N := M₀.extend F₀.poset hG
         have hsubN : M₀.carrier ⊆ N.carrier := hsub
         have h_mem : eval (tuples W₀ X (zfNat k)) (ZFSet.sUnion C_fam) G ∈
             borel N.carrier X (zfNat k) := by
           rw [heq]
           let Tx := tuples W₀ X (zfNat k)
           let Gm := genericSet F₀.poset G
           have hGm : Gm ∈ N.carrier :=
             genericSet_mem_genericExtension F₀.poset hG.toIsFilter
           have hdef_ev : Definable2 N.carrier fun F A ↦
               A = eval Tx F G := by
             have _ : Tx ∈ N.carrier := hsubN hTx
             have _ : Gm ∈ N.carrier := hGm
             have h : Definable2 N.carrier fun F A ↦
                 ∀ t ∈ N.carrier, t ∈ A ↔
                   t ∈ Tx ∧ ∃ p ∈ Gm, ZFSet.pair p t ∈ F := by zfdef
             exact h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun t ↦ by
                 by_cases ht : t ∈ N.carrier
                 · exact (hall t ht).trans (by
                     rw [eval, ZFSet.mem_sep]; exact and_congr_right fun _ ↦
                       exists_congr fun p ↦ by rw [mem_genericSet hG.subset]; rfl)
                 · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans (M := N.carrier) (hρ 1) h1)).elim,
                     fun h1 ↦ (ht (TransitiveModel.trans (M := N.carrier) (hsubN hTx)
                       (ZFSet.mem_sep.mp h1).1)).elim⟩,
               fun he t _ ↦ by
                 rw [he, eval, ZFSet.mem_sep]
                 exact and_congr_right fun _ ↦
                   exists_congr fun p ↦ by rw [mem_genericSet hG.subset]; rfl⟩
           have hsel_m : ∀ F ∈ C_fam, ∃ A ∈ borel N.carrier X (zfNat k),
               A = eval Tx F G := fun F hFC ↦
             ⟨_, ((borel_iff hX hkw).mp (hCb F hFC)).2 G hG, rfl⟩
           obtain ⟨g, hgm, hgf, hgr⟩ := exists_selector_of_definable (M := N.carrier) (hsubN hCm)
             (borel_mem _ (hsubN hX) _ (hsubN hkv)) hdef_ev hsel_m
           have hFam_eq : ZFSet.sep (fun A ↦
               ∃ F ∈ C_fam, A = eval Tx F G)
               (borel N.carrier X (zfNat k)) = ran g := by
             ext A; simp only [ZFSet.mem_sep, mem_ran]; constructor
             · rintro ⟨_, F, hFC, rfl⟩
               exact ⟨F, hgr F hFC ▸ pair_apply_mem (isFunction_of_isFunc hgf)
                 ((dom_eq_of_isFunc hgf).symm ▸ hFC)⟩
             · rintro ⟨F, hFA⟩
               have hFC : F ∈ C_fam := (ZFSet.pair_mem_prod.mp (hgf.1 hFA)).1
               have hAb : A ∈ borel N.carrier X (zfNat k) :=
                 (ZFSet.pair_mem_prod.mp (hgf.1 hFA)).2
               exact ⟨hAb, F, hFC,
                 (apply_eq_of_mem (isFunction_of_isFunc hgf) hFA).symm.trans (hgr F hFC)⟩
           rw [hFam_eq]
           have hCcnt' : IsCountableIn N.carrier C_fam := by
             obtain ⟨e, heM, heI⟩ := hCcnt
             exact ⟨e, hsubN heM, heI⟩
           exact (borel_closed (V := N.carrier) (hsubN hX) (hsubN hkv)).join (ran g) (ran_mem hgm)
             (fun A hA ↦ by
               obtain ⟨F, hFA⟩ := mem_ran.mp hA
               exact (ZFSet.pair_mem_prod.mp (hgf.1 hFA)).2)
             (countable_range (hsubN hCm) hCcnt' hgm hgf)
         exact h_mem⟩
  -- Handle `C_fam = ∅` first!
  by_cases hne : ∃ F₀_el ∈ C_fam, True
  swap
  · push Not at hne
    have hCE : C_fam = ∅ := ZFSet.ext fun x ↦
      ⟨fun h ↦ (hne x h).elim, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
    rw [hCE]
    refine iff_of_false ?_ (by rintro ⟨F, hF, _⟩; exact ZFSet.notMem_empty _ hF)
    rintro ⟨m₀, hm₀, hall⟩
    obtain ⟨C, hCm, B, -, hCB, hBe, hCy⟩ := hall m₀ hm₀ (fun _ h ↦ h)
    have hemp_ev := hasEval_emptyCode (V := W₀) hcr₀ hk
    have hBe' : B ∩ tuples W₀ X (zfNat k) = ∅ := hBe.trans (ZFSet.ext fun t ↦
      ⟨fun ht ↦ by
          obtain ⟨p, hp, _, hf⟩ := value_iff.mp (ZFSet.mem_sep.mp ht).2
          obtain ⟨_, _, _, hmem⟩ := hf p hp (F₀.poset.le_refl p hp)
          rw [ZFSet.sUnion_empty] at hmem; exact (ZFSet.notMem_empty _ hmem).elim,
       fun ht ↦ (ZFSet.notMem_empty _ ht).elim⟩)
    have hnp : ¬ Positive W₀ X (zfNat k) ∅ := fun hpos ↦ by
      obtain ⟨_, _, _, _, hm'⟩ := hpos ∅ (empty_mem W₀) (ZFSet.empty_subset _) isCountableIn_empty
      exact ZFSet.notMem_empty _ hm'
    have hnot : ¬ evalCodeOn W₁ k (emptyCode W₀ k) y := fun he ↦ by
      have ht := hasEval_trace hX hXsub hemp_ev
      have he' : (∅ : ZFSet.{u}) ∩ tuples W₀ X (zfNat k) = ∅ := by ext u; simp
      rw [he'] at ht; exact hnonpos _ _ (emptyCode_mem k) ht hnp he
    exact hnot ((evalCodeOn_eq_of_agree_on_X hW₀W₁ hX hXsub hCm (emptyCode_mem k)
      hCB hemp_ev (fun t ht ↦ by
        have h1 := congrArg (t ∈ ·) hBe'
        rw [ZFSet.mem_inter, and_iff_left ht] at h1
        exact Iff.of_eq h1) hnonpos hy_c).mp hCy)
  -- Now `C_fam` is nonempty and countable in `W₀`: surject `e_C : ω → C_fam`.
  obtain ⟨F₀_el, hF₀_el, -⟩ := hne
  obtain ⟨e_C, heCm, heCf, heCs⟩ := exists_surj_of_countable_ne hCm hCcnt F₀_el hF₀_el
  -- Build `(→)` via `CaptureRank.chain` + `join_chain_descent` and `(←)` via monotonicity!
  constructor
  · intro hU
    -- Build the `CaptureRank.Chain` for `R v t := ∃ F ∈ C_fam, Value F₀ (At F) v t`.
    let R (v t : ZFSet.{u}) : Prop := ∃ F ∈ C_fam, Value F₀ (At F) v t
    have hR_def : Definable2 W₀ R := by
      unfold R Value System.Pure System.Often
      have _ := F₀.poset.P_mem; have _ := F₀.poset.one_mem
      zfdef [def_at (V := W₀), F₀.definable_stem, definable_le F₀.poset]
    have hR_b : ∀ s ∈ finSeqs ZFSet.omega.{u}, CaptureTraces.Test W₀ X (zfNat k) (R s) :=
      fun s hs ↦ by
        have hd' : Definable2 W₀ fun F t ↦ Value F₀ (At F) s t := by
          have _ : s ∈ W₀ := TransitiveModel.trans hfm hs
          unfold Value System.Pure System.Often
          have _ := F₀.poset.P_mem; have _ := F₀.poset.one_mem
          zfdef [def_at (V := W₀), F₀.definable_stem, definable_le F₀.poset]
        exact CaptureTraces.Test.ex hX hkv hCm hCcnt hd'
          fun F hFC ↦ borel_value_test hX hTrace hLim (hCb F hFC) hs
    obtain ⟨H, hH⟩ := CaptureRank.chain (finSeqs_mem_of_mem omega_mem) hTx
      (def_add F₀ hR_def)
    have hadd_s : ∀ A ∈ W₀, Slices W₀ X (zfNat k) (finSeqs ZFSet.omega.{u}) A →
        ∀ s ∈ finSeqs ZFSet.omega.{u}, CaptureTraces.Test W₀ X (zfNat k) (Add F₀ R A s) :=
      fun _ ha hs' _ hs ↦ add_slices hX hkv hLim hR_b ha hs' hs
    obtain ⟨α₀, hα₀, hfix⟩ := hH.stabilizes hX hkw hTrace isCountableIn_finSeqs_omega
      (pointwise_add F₀ _) hadd_s
    have hH_eq : ∀ v ∈ finSeqs ZFSet.omega.{u},
        ZFSet.sep (Value F₀ (At (ZFSet.sUnion C_fam)) v) (tuples W₀ X (zfNat k)) =
        ZFSet.sep (fun t ↦ ZFSet.pair v t ∈ apply H α₀) (tuples W₀ X (zfNat k)) := by
      intro v hv; ext t; simp only [ZFSet.mem_sep]
      refine and_congr_right fun ht ↦ ?_
      rw [CaptureRank.at_union]
      refine ⟨complete (hH.stage hα₀) (TransitiveModel.trans hTx ht) (hfix t ht) ?_,
        sound hH (by zfdef [def_at (V := W₀)]) ?_ hα₀ hv ht⟩
      · rintro p hp u hu ⟨F, hFC, hFt⟩
        exact ⟨F, hFC, p, hp, F₀.poset.le_one p hp, hu,
          fun q hq hqp ↦ ⟨q, hq, F₀.poset.le_refl q hq, (hCb F hFC).toCode.down hqp hFt⟩⟩
      · rintro u _ t' _ ⟨F, hFC, p, hp, hle, hsu, hh⟩
        refine ⟨p, hp, hle, hsu, fun q hq hqp ↦ ?_⟩
        obtain ⟨r, hr, hrq, hrt⟩ := hh q hq hqp
        exact ⟨r, hr, hrq, F, hFC, hrt⟩
    -- Build Cantor codes `P_ch` on `succ α₀ × finSeqs ω` for slices of `H`.
    let A₀ := insert α₀ α₀
    have hA₀m : A₀ ∈ W₀ := insert_mem (TransitiveModel.trans aleph1In_mem hα₀)
      (TransitiveModel.trans aleph1In_mem hα₀)
    have hA₀_a1 : ∀ β ∈ A₀, β ∈ aleph1In W₀ := fun β hβ ↦
      (ZFSet.mem_insert_iff.mp hβ).elim (· ▸ hα₀) (isOrdinal_aleph1In.isTransitive α₀ hα₀ ·)
    have hA₀_ord : A₀.IsOrdinal := ZFSet.isOrdinal_succ (isOrdinal_aleph1In.mem hα₀)
    have hdef_Pch : Definable2 W₀ fun pr D ↦
        ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat k) D A ∧
          ∀ t ∈ W₀, (t ∈ A ∧ t ∈ tuples W₀ X (zfNat k)) ↔
            (t ∈ tuples W₀ X (zfNat k) ∧
              ZFSet.pair (unpack pr).2 t ∈ apply H (unpack pr).1) := by
      have _ := hH.mem
      have hpr_def := def_fst_snd_pk1 W₀
      have h : Definable2 W₀ fun pr D ↦
          ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat k) D A ∧
            ∀ t ∈ W₀, (t ∈ A ∧ t ∈ tuples W₀ X (zfNat k)) ↔
              (t ∈ tuples W₀ X (zfNat k) ∧
                ∃ β ∈ W₀, ∃ v ∈ W₀, β = (unpack pr).1 ∧ v = (unpack pr).2 ∧
                  ZFSet.pair v t ∈ apply H β) := by
        zfdef [def_hasEval hcr₀ hkv, hpr_def.1, hpr_def.2, def_app, app_mem]
      exact h.of_iff fun ρ hρ ↦ exists_congr fun A ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ forall₂_congr fun t _ ↦
          iff_congr Iff.rfl (and_congr_right fun _ ↦ by
            have hul : (unpack (ρ 0)).1 ∈ W₀ ∧ (unpack (ρ 0)).2 ∈ W₀ := by
              rcases unpack_cases (ρ 0) with he | hnp
              · exact pair_lr_pk1 (he ▸ hρ 0)
              · rw [congrArg Prod.fst hnp, congrArg Prod.snd hnp]
                exact ⟨empty_mem W₀, empty_mem W₀⟩
            exact ⟨fun ⟨_, _, _, _, h1, h2, hp⟩ ↦ h1 ▸ h2 ▸ hp,
              fun hp ↦ ⟨_, hul.1, _, hul.2, rfl, rfl, hp⟩⟩)
    obtain ⟨P_ch, hPchm, hPchf, hPchr⟩ :=
      exists_selector_of_definable (prod_mem hA₀m hfm) hpcb hdef_Pch fun pr hpr ↦ by
        obtain ⟨β, hβ, v, hv, rfl⟩ := ZFSet.mem_prod.mp hpr
        have hB : ZFSet.sep (fun t ↦ ZFSet.pair v t ∈ apply H β) (tuples W₀ X (zfNat k)) ∈
            borel W₀ X (zfNat k) := hH.slices hX hkv hadd_s (hA₀_a1 β hβ) v hv
        obtain ⟨D, hDm, A, hAb, hDA, hAe⟩ := exists_cantor_code_of_borel hX hXsub hk hB
        exact ⟨D, (mem_powersetIn hcb).mpr ⟨hDm, hDA.1⟩, A,
          TransitiveModel.trans (borel_mem _ hcr₀ _ hkv) hAb, hDA, fun t _ ↦ by
            rw [← ZFSet.mem_inter, hAe, ZFSet.mem_sep, unpack_pair]⟩
    have hPch_ev : ∀ β ∈ A₀, ∀ v ∈ finSeqs ZFSet.omega.{u}, ∃ A ∈ W₀,
        HasEval W₀ (cantorRealsIn W₀) (zfNat k) (apply P_ch (ZFSet.pair β v)) A ∧
        A ∩ tuples W₀ X (zfNat k) =
          ZFSet.sep (fun t ↦ ZFSet.pair v t ∈ apply H β) (tuples W₀ X (zfNat k)) := by
      intro β hβ v hv
      obtain ⟨A, hAm, hDA, hiff⟩ := hPchr _ (ZFSet.pair_mem_prod.mpr ⟨hβ, hv⟩)
      refine ⟨A, hAm, hDA, ZFSet.ext fun t ↦ ?_⟩
      by_cases ht : t ∈ W₀
      · rw [ZFSet.mem_inter, ZFSet.mem_sep]; have := hiff t ht; rwa [unpack_pair] at this
      · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans hTx (ZFSet.mem_inter.mp h1).2)).elim,
          fun h1 ↦ (ht (TransitiveModel.trans hTx (ZFSet.mem_sep.mp h1).1)).elim⟩
    -- Build Cantor codes `P_b` on `ω × finSeqs ω` for the summands `apply e_C j`.
    have hdef_Pb : Definable2 W₀ fun pr D ↦
        ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat k) D A ∧
          ∀ t ∈ W₀, (t ∈ A ∧ t ∈ tuples W₀ X (zfNat k)) ↔
            (t ∈ tuples W₀ X (zfNat k) ∧
              Value F₀ (At (apply e_C (unpack pr).1)) (unpack pr).2 t) := by
      have _ := F₀.poset.P_mem; have _ := F₀.poset.one_mem
      have hpr_def := def_fst_snd_pk1 W₀
      have hdv : Definable3 W₀ fun F v t ↦ Value F₀ (At F) v t := by
        unfold Value System.Pure System.Often
        zfdef [def_at (V := W₀), F₀.definable_stem, definable_le F₀.poset]
      have h : Definable2 W₀ fun pr D ↦
          ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat k) D A ∧
            ∀ t ∈ W₀, (t ∈ A ∧ t ∈ tuples W₀ X (zfNat k)) ↔
              (t ∈ tuples W₀ X (zfNat k) ∧
                ∃ j ∈ W₀, ∃ v ∈ W₀, j = (unpack pr).1 ∧ v = (unpack pr).2 ∧
                  Value F₀ (At (apply e_C j)) v t) := by
        zfdef [def_hasEval hcr₀ hkv, hpr_def.1, hpr_def.2, hdv, def_app, app_mem]
      exact h.of_iff fun ρ hρ ↦ exists_congr fun A ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ forall₂_congr fun t _ ↦
          iff_congr Iff.rfl (and_congr_right fun _ ↦ by
            have hul : (unpack (ρ 0)).1 ∈ W₀ ∧ (unpack (ρ 0)).2 ∈ W₀ := by
              rcases unpack_cases (ρ 0) with he | hnp
              · exact pair_lr_pk1 (he ▸ hρ 0)
              · rw [congrArg Prod.fst hnp, congrArg Prod.snd hnp]
                exact ⟨empty_mem W₀, empty_mem W₀⟩
            exact ⟨fun ⟨_, _, _, _, h1, h2, hp⟩ ↦ h1 ▸ h2 ▸ hp,
              fun hp ↦ ⟨_, hul.1, _, hul.2, rfl, rfl, hp⟩⟩)
    obtain ⟨P_b, hPbm, hPbf, hPbr⟩ :=
      exists_selector_of_definable (prod_mem omega_mem hfm) hpcb hdef_Pb fun pr hpr ↦ by
        obtain ⟨j, hj, v, hv, rfl⟩ := ZFSet.mem_prod.mp hpr
        have hB := borel_value_test hX hTrace hLim (hCb _ (apply_mem_codomain heCf hj)) hv
        obtain ⟨D, hDm, A, hAb, hDA, hAe⟩ := exists_cantor_code_of_borel hX hXsub hk hB
        exact ⟨D, (mem_powersetIn hcb).mpr ⟨hDm, hDA.1⟩, A,
          TransitiveModel.trans (borel_mem _ hcr₀ _ hkv) hAb, hDA, fun t _ ↦ by
            rw [← ZFSet.mem_inter, hAe, ZFSet.mem_sep, unpack_pair]⟩
    have hPb_ev : ∀ j ∈ ZFSet.omega.{u}, ∀ v ∈ finSeqs ZFSet.omega.{u}, ∃ A ∈ W₀,
        HasEval W₀ (cantorRealsIn W₀) (zfNat k) (apply P_b (ZFSet.pair j v)) A ∧
        A ∩ tuples W₀ X (zfNat k) =
          ZFSet.sep (Value F₀ (At (apply e_C j)) v) (tuples W₀ X (zfNat k)) := by
      intro j hj v hv
      obtain ⟨A, hAm, hDA, hiff⟩ := hPbr _ (ZFSet.pair_mem_prod.mpr ⟨hj, hv⟩)
      refine ⟨A, hAm, hDA, ZFSet.ext fun t ↦ ?_⟩
      by_cases ht : t ∈ W₀
      · rw [ZFSet.mem_inter, ZFSet.mem_sep]; have := hiff t ht; rwa [unpack_pair] at this
      · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans hTx (ZFSet.mem_inter.mp h1).2)).elim,
          fun h1 ↦ (ht (TransitiveModel.trans hTx (ZFSet.mem_sep.mp h1).1)).elim⟩
    -- Obtain `m₀` where `apply P_ch (α₀, restrict b₀ m₀)` holds at `y`.
    obtain ⟨m₀, hm₀, hall⟩ := hU
    obtain ⟨C₀, hC₀m, B₀, -, hC₀B₀, hB₀e, hC₀y⟩ := hall m₀ hm₀ (fun _ h ↦ h)
    have hrm₀ := restrict_mem_finSeqs hbr_f hm₀
    obtain ⟨A₀', -, hA₀', hA₀'e⟩ := hPch_ev α₀ (ZFSet.mem_insert _ _) _ hrm₀
    have hα₀_ev : evalCodeOn W₁ k (apply P_ch (ZFSet.pair α₀ (restrict (branch K₁) m₀))) y :=
      (evalCodeOn_eq_of_agree_on_X hW₀W₁ hX hXsub hC₀m
        (TransitiveModel.trans hpcb
          (apply_mem_codomain hPchf (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hrm₀⟩)))
        hC₀B₀ hA₀' (fun t ht ↦ by
          have h1 := congrArg (t ∈ ·) (hB₀e.trans (hH_eq _ hrm₀))
          have h2 := congrArg (t ∈ ·) hA₀'e
          rw [ZFSet.mem_inter, and_iff_left ht] at h1 h2
          exact Iff.of_eq (h1.trans h2.symm)) hnonpos hy_c).mp hC₀y
    -- Verify the step hypothesis of `join_chain_descent`!
    have hstep : ∀ β ∈ A₀, ∀ v ∈ finSeqs ZFSet.omega.{u},
        evalCodeOn W₁ k (apply P_ch (ZFSet.pair β v)) y →
        (∃ j ∈ ZFSet.omega.{u}, evalCodeOn W₁ k (apply P_b (ZFSet.pair j v)) y) ∨
        (∃ γ ∈ β, Large (F₁.fan v)
          (fun l ↦ evalCodeOn W₁ k (apply P_ch (ZFSet.pair γ (snoc v l))) y)) := by
      intro β hβ v hv hβy
      by_cases hβ0 : β = ∅
      · exfalso; subst hβ0
        obtain ⟨A, -, hA, hAe⟩ := hPch_ev ∅ hβ v hv
        have hAe_emp : A ∩ tuples W₀ X (zfNat k) = ∅ := hAe.trans (ZFSet.ext fun t ↦
          ⟨fun ht ↦ by
              obtain ⟨γ, hγ, _⟩ := (hH.iff ∅ (hA₀_a1 ∅ hβ) v hv t (ZFSet.mem_sep.mp ht).1).mp
                (ZFSet.mem_sep.mp ht).2
              exact (ZFSet.notMem_empty γ hγ).elim,
           fun ht ↦ (ZFSet.notMem_empty _ ht).elim⟩)
        have hnp : ¬ Positive W₀ X (zfNat k) (A ∩ tuples W₀ X (zfNat k)) := by
          rw [hAe_emp]; intro hpos
          obtain ⟨_, _, _, _, hm'⟩ := hpos ∅ (empty_mem W₀) (ZFSet.empty_subset _)
            isCountableIn_empty
          exact ZFSet.notMem_empty _ hm'
        exact hnonpos _ _ (TransitiveModel.trans hpcb
          (apply_mem_codomain hPchf (ZFSet.pair_mem_prod.mpr ⟨hβ, hv⟩)))
          (hasEval_trace hX hXsub hA) hnp hβy
      · have hex_β : ∃ γ₀ ∈ β, True := by
          by_contra hno; push Not at hno
          exact hβ0 (ZFSet.ext fun x ↦ ⟨fun h ↦ (hno x h).elim,
            fun h ↦ (ZFSet.notMem_empty _ h).elim⟩)
        obtain ⟨γ₀, hγ₀, -⟩ := hex_β
        have hβm : β ∈ W₀ := TransitiveModel.trans aleph1In_mem (hA₀_a1 β hβ)
        obtain ⟨e_β, heβm, heβf, heβs⟩ := exists_surj_of_countable_ne hβm
          (isCountableIn_of_mem_aleph1In (hA₀_a1 β hβ)) γ₀ hγ₀
        -- Build `D_seq : ω → codes k` combining `P_b(m, v)` and `Large(F₀.fan v, H(e_β m, ...))`.
        have hdef_Rlim : Definable2 W₀ fun m B ↦
            ∀ t ∈ W₀, t ∈ B ↔ t ∈ tuples W₀ X (zfNat k) ∧
              Large (F₀.fan v) (fun l ↦
                ZFSet.pair (snoc v l) t ∈ apply H (apply e_β m)) := by
          have _ := hH.mem; have _ : v ∈ W₀ := TransitiveModel.trans hfm hv
          unfold Large
          zfdef [F₀.defn, F₀.mem, def_app, app_mem,
            CreatureQSet.definable_snoc, CreatureQSet.snoc_mem_model]
        obtain ⟨R_lim, hRlm, hRlf, hRlr⟩ :=
          exists_selector_of_definable omega_mem hBk hdef_Rlim fun m hm ↦ by
            have hγm : apply e_β m ∈ aleph1In W₀ := hA₀_a1 _ (hA₀_ord.isTransitive β hβ
              (apply_mem_codomain heβf hm))
            have hd_l : Definable2 W₀ fun l t ↦
                ZFSet.pair (snoc v l) t ∈ apply H (apply e_β m) := by
              have hvm : v ∈ W₀ := TransitiveModel.trans (M := W₀) hfm hv
              have hγm' : apply e_β m ∈ W₀ := TransitiveModel.trans (M := W₀) aleph1In_mem hγm
              let Hγ := apply H (apply e_β m)
              have hHγ : Hγ ∈ W₀ := apply_mem hH.mem hγm'
              have h1 : Definable2 W₀ fun l t ↦
                  ∃ s ∈ W₀, s = snoc v l ∧ ZFSet.pair s t ∈ Hγ := by
                have _ := hHγ
                zfdef [CreatureQSet.definable_snoc, CreatureQSet.snoc_mem_model]
              exact h1.of_iff fun ρ hρ ↦
                ⟨fun ⟨_, _, hs, hp⟩ ↦ by dsimp only; rwa [← hs],
                 fun hp ↦ ⟨_, CreatureQSet.snoc_mem_model _ hvm _ (hρ 0), rfl, hp⟩⟩
            have hB := hLim v hv _ hd_l
              fun l hl ↦ hH.slices hX hkv hadd_s hγm (snoc v l) (snoc_mem_finSeqs hv hl)
            exact ⟨_, hB, fun t _ ↦ ZFSet.mem_sep⟩
        have hdef_Dlim : Definable2 W₀ fun m D ↦
            ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat k) D A ∧
              ∀ t ∈ W₀, (t ∈ A ∧ t ∈ tuples W₀ X (zfNat k)) ↔ t ∈ apply R_lim m := by
          zfdef [def_hasEval hcr₀ hkv, def_app, app_mem]
        obtain ⟨D_lim, hDlm, hDlf, hDlr⟩ :=
          exists_selector_of_definable omega_mem hpcb hdef_Dlim fun m hm ↦ by
            obtain ⟨D, hDm, A, hAb, hDA, hAe⟩ :=
              exists_cantor_code_of_borel hX hXsub hk (apply_mem_codomain hRlf hm)
            exact ⟨D, (mem_powersetIn hcb).mpr ⟨hDm, hDA.1⟩, A,
              TransitiveModel.trans (borel_mem _ hcr₀ _ hkv) hAb, hDA, fun t _ ↦ by
                rw [← ZFSet.mem_inter, hAe]⟩
        -- Form two `unionCode`s (`U₁` for `P_b(·, v)`, `U₂` for `D_lim`), then `pairUnionCode`.
        have hdef_Pbv : Definable2 W₀ fun m D ↦ D = apply P_b (ZFSet.pair m v) := by
          have _ : v ∈ W₀ := TransitiveModel.trans hfm hv
          have h1 : Definable2 W₀ fun m D ↦
              ∃ pr ∈ W₀, pr = ZFSet.pair m v ∧ D = apply P_b pr := by
            have hpm : ∀ a ∈ W₀, ∀ b ∈ W₀, ZFSet.pair a b ∈ W₀ := fun _ ha _ hb ↦ pair_mem ha hb
            zfdef [hpm, def_app, app_mem]
          exact h1.of_iff fun ρ hρ ↦
            ⟨fun ⟨_, _, he, hD⟩ ↦ by dsimp only; rwa [← he],
             fun hD ↦ ⟨_, pair_mem (hρ 0) (TransitiveModel.trans hfm hv), rfl, hD⟩⟩
        obtain ⟨Pbv, hPbvm, hPbvf, hPbvr⟩ := exists_selector_of_definable omega_mem hpcb hdef_Pbv
          fun m hm ↦ ⟨apply P_b (ZFSet.pair m v),
            apply_mem_codomain hPbf (ZFSet.pair_mem_prod.mpr ⟨hm, hv⟩), rfl⟩
        have hPbv_sub : ∀ m ∈ ZFSet.omega.{u}, apply Pbv m ⊆ codeBase (zfNat k) := fun m hm ↦
          ((mem_powersetIn hcb).mp (apply_mem_codomain hPbvf hm)).2
        have hDlim_sub : ∀ m ∈ ZFSet.omega.{u}, apply D_lim m ⊆ codeBase (zfNat k) := fun m hm ↦
          ((mem_powersetIn hcb).mp (apply_mem_codomain hDlf hm)).2
        have hPbv_ev : ∀ m ∈ ZFSet.omega.{u}, ∃ A ∈ W₀,
            HasEval W₀ (cantorRealsIn W₀) (zfNat k) (apply Pbv m) A := fun m hm ↦ by
          obtain ⟨A, hAm, hA, -⟩ := hPb_ev m hm v hv
          exact ⟨A, hAm, (hPbvr m hm).symm ▸ hA⟩
        have hDlim_ev : ∀ m ∈ ZFSet.omega.{u}, ∃ A ∈ W₀,
            HasEval W₀ (cantorRealsIn W₀) (zfNat k) (apply D_lim m) A := fun m hm ↦ by
          obtain ⟨A, hAm, hA, -⟩ := hDlr m hm; exact ⟨A, hAm, hA⟩
        classical
        let A1 (m : ZFSet.{u}) : ZFSet.{u} :=
          if hm : m ∈ ZFSet.omega.{u} then Classical.choose (hPbv_ev m hm) else ∅
        let A2 (m : ZFSet.{u}) : ZFSet.{u} :=
          if hm : m ∈ ZFSet.omega.{u} then Classical.choose (hDlim_ev m hm) else ∅
        have hA1 : ∀ m ∈ ZFSet.omega.{u},
            HasEval W₀ (cantorRealsIn W₀) (zfNat k) (apply Pbv m) (A1 m) :=
          fun m hm ↦ by
            dsimp [A1]; rw [dite_eq_left hm]; exact (Classical.choose_spec (hPbv_ev m hm)).2
        have hA2 : ∀ m ∈ ZFSet.omega.{u},
            HasEval W₀ (cantorRealsIn W₀) (zfNat k) (apply D_lim m) (A2 m) :=
          fun m hm ↦ by
            dsimp [A2]; rw [dite_eq_left hm]; exact (Classical.choose_spec (hDlim_ev m hm)).2
        let U₁ := unionCode k Pbv
        let U₂ := unionCode k D_lim
        have hU1m : U₁ ∈ W₀ := unionCode_mem k hPbvm
        have hU2m : U₂ ∈ W₀ := unionCode_mem k hDlm
        have hU1_ev := hasEval_unionCode hcr₀ hPbvm hPbv_sub hA1
        have hU2_ev := hasEval_unionCode hcr₀ hDlm hDlim_sub hA2
        let PU := pairUnionCode W₀ k U₁ U₂
        have hPUm : PU ∈ W₀ := by
          have _ : zfNat.{u} 0 ∈ W₀ := TransitiveModel.trans (M := W₀) omega_mem (zfNat_mem_omega 0)
          exact unionCode_mem k (pairSep_mem (by zfdef) omega_mem hpcb)
        have hPU_ev := hasEval_pairUnionCode hcr₀ hU1m hU2m hU1_ev hU2_ev
        obtain ⟨Aβ, -, hAβ, hAβe⟩ := hPch_ev β hβ v hv
        have hPUy : evalCodeOn W₁ k PU y :=
          evalCodeOn_mono_on_X hW₀W₁ hX hXsub
            (TransitiveModel.trans hpcb
              (apply_mem_codomain hPchf (ZFSet.pair_mem_prod.mpr ⟨hβ, hv⟩)))
            hPUm hAβ hPU_ev
            (fun t ht htA ↦ by
              have h1 := congrArg (t ∈ ·) hAβe
              have htH : ZFSet.pair v t ∈ apply H β := by
                rw [ZFSet.mem_inter, and_iff_left ht] at h1
                exact (ZFSet.mem_sep.mp (Iff.mp (Iff.of_eq h1) htA)).2
              obtain ⟨γ, hγβ, hR | hL⟩ := (hH.iff β (hA₀_a1 β hβ) v hv t ht).mp htH
              · obtain ⟨F, hFC, hFt⟩ := hR
                obtain ⟨j, hj, hFj⟩ := heCs F hFC
                obtain ⟨Aj, -, hAj, hAje⟩ := hPb_ev j hj v hv
                have htAj : t ∈ Aj :=
                  (ZFSet.mem_inter.mp (hAje.symm ▸ ZFSet.mem_sep.mpr ⟨ht, hFj.symm ▸ hFt⟩)).1
                have htA1 : t ∈ A1 j :=
                  HasEval.unique ((hPbvr j hj).symm ▸ hAj) (hA1 j hj) ▸ htAj
                exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_sep.mpr
                  ⟨tuples_sub_cantor hX hXsub _ hkw ht, j, hj, htA1⟩))
              · obtain ⟨j, hj, hγj⟩ := heβs γ hγβ
                obtain ⟨Aj, -, hAj, hAje⟩ := hDlr j hj
                have htRj : t ∈ apply R_lim j :=
                  (hRlr j hj t (TransitiveModel.trans hTx ht)).mpr ⟨ht, hγj.symm ▸ hL⟩
                have htAj : t ∈ Aj :=
                  (ZFSet.mem_inter.mp ((hAje t (TransitiveModel.trans hTx ht)).mpr htRj |> fun h ↦
                    ZFSet.mem_inter.mpr ⟨h.1, ht⟩)).1
                have htA2 : t ∈ A2 j := HasEval.unique hAj (hA2 j hj) ▸ htAj
                exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
                  ⟨tuples_sub_cantor hX hXsub _ hkw ht, j, hj, htA2⟩)))
            hnonpos hy_c hβy
        -- Split `PU` into `U₁` or `U₂` in `W₁`.
        have hPU_eqW : pairUnionCode W₀ k U₁ U₂ = pairUnionCode W₁ k U₁ U₂ := by
          unfold pairUnionCode; congr 1; ext w; simp only [ZFSet.mem_pairSep]
          constructor
          · rintro ⟨a, ha, b, hb, h1, h2⟩
            exact ⟨a, ha, b, (mem_powersetIn (cbMem_pk1 W₁ k)).mpr
              ⟨hW₀W₁ ((mem_powersetIn hcb).mp hb).1, ((mem_powersetIn hcb).mp hb).2⟩, h1, h2⟩
          · rintro ⟨a, ha, b, _, hw, h1⟩
            rcases h1 with ⟨h0, hbe⟩ | ⟨hne, hbe⟩
            · exact ⟨a, ha, U₁, (mem_powersetIn hcb).mpr ⟨hU1m, hU1_ev.1⟩,
                hw.trans (congrArg (ZFSet.pair a) hbe), .inl ⟨h0, rfl⟩⟩
            · exact ⟨a, ha, U₂, (mem_powersetIn hcb).mpr ⟨hU2m, hU2_ev.1⟩,
                hw.trans (congrArg (ZFSet.pair a) hbe), .inr ⟨hne, rfl⟩⟩
        obtain ⟨A1W, -, hA1W⟩ := hasEval_cantor_lift hW₀W₁ hU1m hU1_ev
        obtain ⟨A2W, -, hA2W⟩ := hasEval_cantor_lift hW₀W₁ hU2m hU2_ev
        have hPU_split : evalCodeOn W₁ k U₁ y ∨ evalCodeOn W₁ k U₂ y := by
          change evalCodeOn W₁ k (pairUnionCode W₀ k U₁ U₂) y at hPUy
          rw [hPU_eqW] at hPUy
          have hpw := hasEval_pairUnionCode (V := W₁) cantorRealsIn_mem
            (hW₀W₁ hU1m) (hW₀W₁ hU2m) hA1W hA2W
          have hmem := (evalCodeOn_iff_of_hasEval hpw).mp hPUy
          rcases ZFSet.mem_union.mp hmem with h1 | h2
          · exact .inl ((evalCodeOn_iff_of_hasEval hA1W).mpr h1)
          · exact .inr ((evalCodeOn_iff_of_hasEval hA2W).mpr h2)
        rcases hPU_split with hU1y | hU2y
        · have hA1W_ev : ∀ m ∈ ZFSet.omega.{u}, ∃ A' ∈ W₁,
              HasEval W₁ (cantorRealsIn W₁) (zfNat k) (apply Pbv m) A' := fun m hm ↦
            hasEval_cantor_lift hW₀W₁ (TransitiveModel.trans hpcb (apply_mem_codomain hPbvf hm))
              (hA1 m hm)
          obtain ⟨j, hj, hjy⟩ := (evalCodeOn_unionCode (hW₀W₁ hPbvm) hPbv_sub
            (A := fun m ↦ if hm : m ∈ ZFSet.omega.{u} then Classical.choose (hA1W_ev m hm) else ∅)
            (fun m hm ↦ by rw [dite_eq_left hm]; exact (Classical.choose_spec (hA1W_ev m hm)).2)
            hy_c).mp hU1y
          exact .inl ⟨j, hj, (hPbvr j hj) ▸ hjy⟩
        · have hA2W_ev : ∀ m ∈ ZFSet.omega.{u}, ∃ A' ∈ W₁,
              HasEval W₁ (cantorRealsIn W₁) (zfNat k) (apply D_lim m) A' := fun m hm ↦
            hasEval_cantor_lift hW₀W₁ (TransitiveModel.trans hpcb (apply_mem_codomain hDlf hm))
              (hA2 m hm)
          obtain ⟨j, hj, hjy⟩ := (evalCodeOn_unionCode (hW₀W₁ hDlm) hDlim_sub
            (A := fun m ↦ if hm : m ∈ ZFSet.omega.{u} then Classical.choose (hA2W_ev m hm) else ∅)
            (fun m hm ↦ by rw [dite_eq_left hm]; exact (Classical.choose_spec (hA2W_ev m hm)).2)
            hy_c).mp hU2y
          have hγj : apply e_β j ∈ β := apply_mem_codomain heβf hj
          have hγA : apply e_β j ∈ A₀ := hA₀_ord.isTransitive β hβ hγj
          -- Transfer `Large(F₀.fan v, H(e_β j, snoc v ·))` into `F₁.fan v`!
          have hdef_R' : Definable2 W₀ fun l B ↦
              B = ZFSet.sep (fun t ↦ ZFSet.pair (snoc v l) t ∈ apply H (apply e_β j))
                (tuples W₀ X (zfNat k)) := by
            have hvm : v ∈ W₀ := TransitiveModel.trans (M := W₀) hfm hv
            have hγm' : apply e_β j ∈ W₀ :=
              TransitiveModel.trans (M := W₀) aleph1In_mem (hA₀_a1 _ hγA)
            let Hγ := apply H (apply e_β j)
            let Tx := tuples W₀ X (zfNat k)
            have hHγ : Hγ ∈ W₀ := apply_mem hH.mem hγm'
            have hTx' : Tx ∈ W₀ := hTx
            have h : Definable2 W₀ fun l B ↦ ∀ t ∈ W₀, t ∈ B ↔
                t ∈ Tx ∧ ∃ s ∈ W₀, s = snoc v l ∧ ZFSet.pair s t ∈ Hγ := by
              have _ := hHγ; have _ := hTx'
              zfdef [CreatureQSet.definable_snoc, CreatureQSet.snoc_mem_model]
            exact h.of_iff fun ρ hρ ↦ ⟨fun hall' ↦ ZFSet.ext fun t ↦ by
                by_cases ht : t ∈ W₀
                · exact (hall' t ht).trans (by
                    rw [ZFSet.mem_sep]; exact and_congr_right fun _ ↦
                      ⟨fun ⟨_, _, hs, hp⟩ ↦ hs ▸ hp,
                       fun hp ↦ ⟨_, CreatureQSet.snoc_mem_model _ hvm _ (hρ 0), rfl, hp⟩⟩)
                · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans (M := W₀) (hρ 1) h1)).elim,
                    fun h1 ↦ (ht (TransitiveModel.trans (M := W₀) hTx
                      (ZFSet.mem_sep.mp h1).1)).elim⟩,
              fun he t _ ↦ by
                rw [he, ZFSet.mem_sep]; exact and_congr_right fun _ ↦
                  ⟨fun hp ↦ ⟨_, CreatureQSet.snoc_mem_model _ hvm _ (hρ 0), rfl, hp⟩,
                   fun ⟨_, _, hs, hp⟩ ↦ hs ▸ hp⟩⟩
          obtain ⟨Rl, hRlm', hRlf', hRlr'⟩ := exists_selector_of_definable omega_mem hBk hdef_R'
            fun l hl ↦ ⟨_, hH.slices hX hkv hadd_s (hA₀_a1 _ hγA) _ (snoc_mem_finSeqs hv hl), rfl⟩
          have hdef_Cl : Definable2 W₀ fun l D ↦
              D = apply P_ch (ZFSet.pair (apply e_β j) (snoc v l)) := by
            have _ : v ∈ W₀ := TransitiveModel.trans hfm hv
            have _ : apply e_β j ∈ W₀ := TransitiveModel.trans aleph1In_mem (hA₀_a1 _ hγA)
            have h1 : Definable2 W₀ fun l D ↦ ∃ s ∈ W₀, s = snoc v l ∧
                ∃ pr ∈ W₀, pr = ZFSet.pair (apply e_β j) s ∧ D = apply P_ch pr := by
              have hpm : ∀ a ∈ W₀, ∀ b ∈ W₀, ZFSet.pair a b ∈ W₀ := fun _ ha _ hb ↦ pair_mem ha hb
              zfdef [CreatureQSet.definable_snoc, CreatureQSet.snoc_mem_model,
                hpm, def_app (V := W₀), app_mem (V := W₀)]
            exact h1.of_iff fun ρ hρ ↦
              ⟨fun ⟨_, _, hs, _, _, hp, hD⟩ ↦ by dsimp only; rw [hs] at hp; rw [hp] at hD; exact hD,
               fun hD ↦ by
                 have hsm : snoc v (ρ 0) ∈ W₀ :=
                   CreatureQSet.snoc_mem_model _ (TransitiveModel.trans (M := W₀) hfm hv) _ (hρ 0)
                 exact ⟨_, hsm, rfl, _,
                   pair_mem (TransitiveModel.trans (M := W₀) aleph1In_mem (hA₀_a1 _ hγA)) hsm,
                   rfl, hD⟩⟩
          obtain ⟨Cl, hClm, hClf, hClr⟩ := exists_selector_of_definable omega_mem hpcb hdef_Cl
            fun l hl ↦ ⟨_, apply_mem_codomain hPchf
              (ZFSet.pair_mem_prod.mpr ⟨hγA, snoc_mem_finSeqs hv hl⟩), rfl⟩
          obtain ⟨Al, hAlm, hAl, hAl_iff⟩ := hDlr j hj
          have hAl_eq : Al ∩ tuples W₀ X (zfNat k) = apply R_lim j := ZFSet.ext fun t ↦ by
            by_cases ht : t ∈ W₀
            · rw [ZFSet.mem_inter]; exact hAl_iff t ht
            · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans hTx (ZFSet.mem_inter.mp h1).2)).elim,
                fun h1 ↦ (ht (TransitiveModel.trans
                  (apply_mem hRlm (TransitiveModel.trans (M := W₀) omega_mem hj)) h1)).elim⟩
          obtain ⟨a, ha, ha_all⟩ := htr v hv Rl ((mem_funsIn omega_mem hBk).mpr ⟨hRlm', hRlf'⟩)
            (apply R_lim j) (apply_mem_codomain hRlf hj)
            (fun t ht htB ↦ by
              obtain ⟨a₀, ha₀, h0⟩ := ((hRlr j hj t (TransitiveModel.trans hTx ht)).mp htB).2
              refine ⟨a₀, ha₀, fun l hl ↦ ?_⟩
              have hlw := ((mem_powersetIn omega_mem).mp ((F₀.ultra v hv).sub ha₀)).2 hl
              dsimp only; rw [hRlr' l hlw, ZFSet.mem_sep]; exact ⟨ht, h0 l hl⟩)
            (apply D_lim j) (TransitiveModel.trans hpcb (apply_mem_codomain hDlf hj))
            ⟨Al, hAlm, hAl, hAl_eq⟩
            Cl ((mem_funsIn omega_mem hpcb).mpr ⟨hClm, hClf⟩)
            (fun l hl ↦ by
              rw [hClr l hl, hRlr' l hl]
              exact hPch_ev (apply e_β j) hγA _ (snoc_mem_finSeqs hv hl))
            hjy
          refine .inr ⟨apply e_β j, hγj, a, ha, fun l hl ↦ ?_⟩
          have hlw := ((mem_powersetIn omega_mem).mp ((F₁.ultra v hv).sub ha)).2 hl
          have := ha_all l hl; dsimp only at this ⊢; rwa [hClr l hlw] at this
    -- Meet a condition in `K₁` whose stem has length ≥ `m₀`, descend with `join_chain_descent`,
    -- and prune to a homogeneous subtree for the winning summand `apply e_C j`!
    have hdef_ev : Definable2 W₁ fun C u ↦ evalCodeOn W₁ k C u := def_evalCodeOn_pk1 W₁ k
    have hPch_W₁ : P_ch ∈ W₁ := hW₀W₁ hPchm
    have hPb_W₁ : P_b ∈ W₁ := hW₀W₁ hPbm
    have hym : y ∈ W₁ := TransitiveModel.trans (M := W₁) (tuples_mem _ hX₁ _ (hW₀W₁ hkv)) hy
    have hα₀_W₁ : α₀ ∈ W₁ := hW₀W₁ (TransitiveModel.trans aleph1In_mem hα₀)
    have hQα : Definable1 W₁ fun v ↦ evalCodeOn W₁ k (apply P_ch (ZFSet.pair α₀ v)) y := by
      have h : Definable1 W₁ fun v ↦ ∃ pr ∈ W₁, pr = ZFSet.pair α₀ v ∧
          ∃ C ∈ W₁, C = apply P_ch pr ∧ evalCodeOn W₁ k C y := by
        have hpm : ∀ a ∈ W₁, ∀ b ∈ W₁, ZFSet.pair a b ∈ W₁ := fun _ ha _ hb ↦ pair_mem ha hb
        zfdef [hpm, def_app (V := W₁), app_mem (V := W₁), hdef_ev]
      exact h.of_iff fun ρ hρ ↦
        ⟨fun ⟨_, _, hp, _, _, hC, he⟩ ↦ by dsimp only; rw [hp] at hC; rw [hC] at he; exact he,
         fun he ↦ ⟨_, pair_mem hα₀_W₁ (hρ 0), rfl, _,
           apply_mem hPch_W₁ (pair_mem hα₀_W₁ (hρ 0)), rfl, he⟩⟩
    have hdef_S0 : Definable1 W₁ fun S ↦
        ∃ s ∈ finSeqs ZFSet.omega.{u}, F₁.Stem S s ∧ m₀ ⊆ dom s ∧
          ∀ v ∈ S, s ⊆ v →
            (evalCodeOn W₁ k (apply P_ch (ZFSet.pair α₀ v)) y ↔
             evalCodeOn W₁ k (apply P_ch (ZFSet.pair α₀ s)) y) := by
      have _ : m₀ ∈ W₁ := TransitiveModel.trans (M := W₁) omega_mem hm₀
      have _ : finSeqs ZFSet.omega.{u} ∈ W₁ := finSeqs_mem_of_mem omega_mem
      zfdef [F₁.definable_stem, def_eq_dom_pk1 W₁, hQα]
    have hd_S0 : F₁.poset.IsDense (ZFSet.sep (fun S ↦
        ∃ s ∈ finSeqs ZFSet.omega.{u}, F₁.Stem S s ∧ m₀ ⊆ dom s ∧
          ∀ v ∈ S, s ⊆ v →
            (evalCodeOn W₁ k (apply P_ch (ZFSet.pair α₀ v)) y ↔
             evalCodeOn W₁ k (apply P_ch (ZFSet.pair α₀ s)) y)) F₁.poset.P) := by
      intro p hp
      obtain ⟨hpl, t₀, ht₀⟩ := F₁.mem_poset.mp hp
      obtain ⟨r, hrω⟩ := mem_omega_iff.mp hm₀
      have hext : ∀ n : ℕ, ∀ t ∈ p, t₀ ⊆ t →
          ∃ t' ∈ p, t₀ ⊆ t' ∧ zfNat.{u} n ⊆ dom t' := by
        intro n; induction n with
        | zero => intro t ht hst; exact ⟨t, ht, hst, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
        | succ n ih =>
          intro t ht hst; obtain ⟨t', ht', hst', hdt⟩ := ih t ht hst
          by_cases hmem : zfNat.{u} n ∈ dom t'
          · exact ⟨t', ht', hst', fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hmem) (hdt ·)⟩
          · obtain ⟨j, _, _, hj_in⟩ := (ht₀.laver hpl.2.1).2.2 t' ht' hst' ∅ ZFSet.omega_zero
            refine ⟨snoc t' j, hj_in,
              fun _ h ↦ subset_snoc t' j (hst' h), fun x hx ↦ ?_⟩
            rcases ZFSet.mem_insert_iff.mp hx with rfl | hx'
            · obtain ⟨d', _, ht'f⟩ := mem_finSeqs.mp (hpl.2.1 ht')
              have hdt_eq : d' = zfNat.{u} n := by
                obtain ⟨k', rfl⟩ := mem_omega_iff.mp ‹_›
                exact congrArg zfNat (by
                  have h1 : ∀ a < n, a < k' := fun a ha ↦ by
                    have hm' : zfNat.{u} a ∈ dom t' := hdt (zfNat_mem_iff.mpr ha)
                    exact zfNat_mem_iff.mp (dom_eq_of_isFunc ht'f ▸ hm')
                  by_contra hne
                  rcases lt_or_gt_of_ne hne with hgt | hlt
                  · exact (lt_irrefl k' (h1 k' hgt))
                  · exact hmem (dom_eq_of_isFunc ht'f ▸ zfNat_mem_iff.mpr hlt))
              exact mem_dom.mpr ⟨j, by
                have := mem_snoc.mpr (.inl rfl : ZFSet.pair (dom t') j = ZFSet.pair (dom t') j ∨ _)
                rwa [dom_eq_of_isFunc ht'f, hdt_eq] at this⟩
            · exact mem_dom.mpr (let ⟨b, hb⟩ := mem_dom.mp (hdt hx'); ⟨b, subset_snoc t' j hb⟩)
      obtain ⟨t', ht', hst', hdt'⟩ := hext r t₀ ht₀.1 (fun _ h ↦ h)
      obtain ⟨hle, hst''⟩ := ht₀.cone hp ht' hst'
      -- Now apply `hom_subtree_of_value_code` to `ZFSet.sUnion C_fam` and convert via `hH_eq`!
      obtain ⟨P_U, hPUc, hPU_ev'⟩ := exists_value_code_map hX hXsub hk hTrace hLim hEU
      obtain ⟨S', hS', hle', hstem', hhom'⟩ := hom_subtree_of_value_code hW₀W₁ hX hXsub hk
        hTrace hLim hEU htr hPUc hPU_ev' hy hnonpos hle.mem_left hst''
      refine ⟨S', ZFSet.mem_sep.mpr ⟨hS', t', hpl.2.1 ht', hstem', hrω ▸ hdt', fun v hv hsv ↦ ?_⟩,
        hle'.trans hle⟩
      have hvf := (F₁.mem_poset.mp hS').1.2.1 hv
      have htf := hpl.2.1 ht'
      have hcv : evalCodeOn W₁ k (apply P_ch (ZFSet.pair α₀ v)) y ↔
          evalCodeOn W₁ k (apply P_U v) y := by
        obtain ⟨Av, -, hAv, hAve⟩ := hPch_ev α₀ (ZFSet.mem_insert _ _) v hvf
        obtain ⟨Bv, -, hBv, hBve⟩ := hPU_ev' v hvf
        exact evalCodeOn_eq_of_agree_on_X hW₀W₁ hX hXsub
          (TransitiveModel.trans hpcb
            (apply_mem_codomain hPchf (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hvf⟩)))
          (TransitiveModel.trans hpcb
            (apply_mem_codomain ((mem_funsIn hfm hpcb).mp hPUc).2 hvf))
          hAv hBv (fun t ht ↦ by
            have h1 := congrArg (t ∈ ·) hAve
            have h2 := congrArg (t ∈ ·) (hBve.trans (hH_eq v hvf))
            rw [ZFSet.mem_inter, and_iff_left ht] at h1 h2
            exact Iff.of_eq (h1.trans h2.symm)) hnonpos hy_c
      have hct : evalCodeOn W₁ k (apply P_ch (ZFSet.pair α₀ t')) y ↔
          evalCodeOn W₁ k (apply P_U t') y := by
        obtain ⟨At, -, hAt, hAte⟩ := hPch_ev α₀ (ZFSet.mem_insert _ _) t' htf
        obtain ⟨Bt, -, hBt, hBte⟩ := hPU_ev' t' htf
        exact evalCodeOn_eq_of_agree_on_X hW₀W₁ hX hXsub
          (TransitiveModel.trans hpcb
            (apply_mem_codomain hPchf (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, htf⟩)))
          (TransitiveModel.trans hpcb
            (apply_mem_codomain ((mem_funsIn hfm hpcb).mp hPUc).2 htf))
          hAt hBt (fun t ht ↦ by
            have h1 := congrArg (t ∈ ·) hAte
            have h2 := congrArg (t ∈ ·) (hBte.trans (hH_eq t' htf))
            rw [ZFSet.mem_inter, and_iff_left ht] at h1 h2
            exact Iff.of_eq (h1.trans h2.symm)) hnonpos hy_c
      rw [hcv, hct]; exact hhom' v hv hsv
    obtain ⟨S₀, hS₀K, hS₀D⟩ := hK₁.meets_dense _ (sep_mem_of_definable hdef_S0 F₁.poset.P_mem) hd_S0
    obtain ⟨s₀, hs₀_fin, hstem₀, hds₀, hhom₀⟩ := (ZFSet.mem_sep.mp hS₀D).2
    obtain ⟨d₀, hd₀ω, hs₀f⟩ := mem_finSeqs.mp hs₀_fin
    have hdom₀ : dom s₀ ∈ ZFSet.omega.{u} := dom_eq_of_isFunc hs₀f ▸ hd₀ω
    have hα₀_s₀ : evalCodeOn W₁ k (apply P_ch (ZFSet.pair α₀ s₀)) y := by
      have hres := (stem_eq_restrict_branch hK₁ hS₀K hstem₀).1
      rw [hres]
      obtain ⟨C', hC'm, B', -, hC'B', hB'e, hC'y⟩ := hall (dom s₀) hdom₀ hds₀
      have hrm := restrict_mem_finSeqs hbr_f hdom₀
      obtain ⟨A', -, hA', hA'e⟩ := hPch_ev α₀ (ZFSet.mem_insert _ _) _ hrm
      exact (evalCodeOn_eq_of_agree_on_X hW₀W₁ hX hXsub hC'm
        (TransitiveModel.trans hpcb
          (apply_mem_codomain hPchf (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hrm⟩)))
        hC'B' hA' (fun t ht ↦ by
          have h1 := congrArg (t ∈ ·) (hB'e.trans (hH_eq _ hrm))
          have h2 := congrArg (t ∈ ·) hA'e
          rw [ZFSet.mem_inter, and_iff_left ht] at h1 h2
          exact Iff.of_eq (h1.trans h2.symm)) hnonpos hy_c).mp hC'y
    -- Now meet a condition in `K₁` deciding a winning summand `apply e_C j` homogeneously!
    have hQb : Definable2 W₁ fun j v ↦ evalCodeOn W₁ k (apply P_b (ZFSet.pair j v)) y := by
      have h : Definable2 W₁ fun j v ↦ ∃ pr ∈ W₁, pr = ZFSet.pair j v ∧
          ∃ C ∈ W₁, C = apply P_b pr ∧ evalCodeOn W₁ k C y := by
        have hpm : ∀ a ∈ W₁, ∀ b ∈ W₁, ZFSet.pair a b ∈ W₁ := fun _ ha _ hb ↦ pair_mem ha hb
        zfdef [hpm, def_app (V := W₁), app_mem (V := W₁), hdef_ev]
      exact h.of_iff fun ρ hρ ↦
        ⟨fun ⟨_, _, hp, _, _, hC, he⟩ ↦ by dsimp only; rw [hp] at hC; rw [hC] at he; exact he,
         fun he ↦ ⟨_, pair_mem (hρ 0) (hρ 1), rfl, _,
           apply_mem hPb_W₁ (pair_mem (hρ 0) (hρ 1)), rfl, he⟩⟩
    have _ : S₀ ∈ W₁ := TransitiveModel.trans F₁.poset.P_mem (hK₁.subset hS₀K)
    have hdef_d : Definable1 W₁ fun S ↦
        ¬ F₁.poset.Compat S S₀ ∨
        (F₁.poset.Le S S₀ ∧ ∃ s ∈ finSeqs ZFSet.omega.{u}, F₁.Stem S s ∧
          ∃ j ∈ ZFSet.omega.{u}, evalCodeOn W₁ k (apply P_b (ZFSet.pair j s)) y ∧
            ∀ v ∈ S, s ⊆ v →
              (evalCodeOn W₁ k (apply P_b (ZFSet.pair j v)) y ↔
               evalCodeOn W₁ k (apply P_b (ZFSet.pair j s)) y)) := by
      have _ : finSeqs ZFSet.omega.{u} ∈ W₁ := finSeqs_mem_of_mem omega_mem
      have hcd : Definable1 W₁ fun S ↦ F₁.poset.Compat S S₀ := by
        have hle1 := definable_le F₁.poset
        have hS₀m : S₀ ∈ W₁ := TransitiveModel.trans (M := W₁) F₁.poset.P_mem (hK₁.subset hS₀K)
        have h := DefinablePred.bex_const (TransitiveModel.trans (M := W₁)) F₁.poset.P_mem
          ((hle1.reindex fun | 0 => 0 | _ => 1).and
            (((hle1.reindex fun | 0 => 1 | _ => 0).spec hS₀m).reindex fun _ ↦ 0))
        exact h.of_iff fun _ _ ↦ Iff.rfl
      zfdef [hcd, definable_le F₁.poset, F₁.definable_stem, hQb]
    have hd_win : F₁.poset.IsDense (ZFSet.sep (fun S ↦
        ¬ F₁.poset.Compat S S₀ ∨
        (F₁.poset.Le S S₀ ∧ ∃ s ∈ finSeqs ZFSet.omega.{u}, F₁.Stem S s ∧
          ∃ j ∈ ZFSet.omega.{u}, evalCodeOn W₁ k (apply P_b (ZFSet.pair j s)) y ∧
            ∀ v ∈ S, s ⊆ v →
              (evalCodeOn W₁ k (apply P_b (ZFSet.pair j v)) y ↔
               evalCodeOn W₁ k (apply P_b (ZFSet.pair j s)) y))) F₁.poset.P) := fun p hp ↦ by
      by_cases hc : F₁.poset.Compat p S₀
      · obtain ⟨w, hw, hwp, hwS₀⟩ := hc
        obtain ⟨_, sw, hsw⟩ := F₁.mem_poset.mp hw
        have hsw_ev : evalCodeOn W₁ k (apply P_ch (ZFSet.pair α₀ sw)) y :=
          (hhom₀ sw ((F₁.le_iff.mp hwS₀).2.2 hsw.1) (hsw.mono hwS₀ hstem₀)).mpr hα₀_s₀
        obtain ⟨S', hS', hS'w, s', hstem', j, hj, hbj⟩ :=
          join_chain_descent hA₀_ord
            (fun β v ↦ apply P_ch (ZFSet.pair β v))
            (fun j v ↦ apply P_b (ZFSet.pair j v))
            hstep (ZFSet.mem_insert _ _) hw hsw hsw_ev
        have hdef_Pj : Definable2 W₀ fun v D ↦ D = apply P_b (ZFSet.pair j v) := by
          have _ : j ∈ W₀ := TransitiveModel.trans (M := W₀) omega_mem hj
          have h1 : Definable2 W₀ fun v D ↦
              ∃ pr ∈ W₀, pr = ZFSet.pair j v ∧ D = apply P_b pr := by
            have hpm : ∀ a ∈ W₀, ∀ b ∈ W₀, ZFSet.pair a b ∈ W₀ := fun _ ha _ hb ↦ pair_mem ha hb
            zfdef [hpm, def_app, app_mem]
          exact h1.of_iff fun ρ hρ ↦
            ⟨fun ⟨_, _, hp', hD⟩ ↦ by dsimp only; rwa [← hp'],
             fun hD ↦ ⟨_, pair_mem (TransitiveModel.trans (M := W₀) omega_mem hj) (hρ 0), rfl, hD⟩⟩
        obtain ⟨Pj, hPjm, hPjf, hPjr⟩ := exists_selector_of_definable hfm hpcb hdef_Pj
          fun v hv ↦ ⟨_, apply_mem_codomain hPbf (ZFSet.pair_mem_prod.mpr ⟨hj, hv⟩), rfl⟩
        obtain ⟨S'', hS'', hS''S', hstem'', hhom''⟩ := hom_subtree_of_value_code
          hW₀W₁ hX hXsub hk hTrace hLim (hCb _ (apply_mem_codomain heCf hj)) htr
          ((mem_funsIn hfm hpcb).mpr ⟨hPjm, hPjf⟩)
          (fun v hv ↦ by rw [hPjr v hv]; exact hPb_ev j hj v hv)
          hy hnonpos hS' hstem'
        have hS''f := (F₁.mem_poset.mp hS'').1.2.1
        have hbj'' : evalCodeOn W₁ k (apply P_b (ZFSet.pair j s')) y := hbj
        exact ⟨S'', ZFSet.mem_sep.mpr ⟨hS'', .inr ⟨(hS''S'.trans hS'w).trans hwS₀,
          s', hS''f hstem''.1, hstem'',
          j, hj, hbj'', fun v hv hsv ↦ by
            have h1 := hhom'' v hv hsv
            rwa [hPjr v (hS''f hv), hPjr s' (hS''f hstem''.1)] at h1⟩⟩,
          (hS''S'.trans hS'w).trans hwp⟩
      · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inl hc⟩, F₁.poset.le_refl p hp⟩
    obtain ⟨S, hSK, hSD⟩ := hK₁.meets_dense _ (sep_mem_of_definable hdef_d F₁.poset.P_mem) hd_win
    obtain ⟨_, s, _, hstem, j, hj, hbj, hhom⟩ :=
      (ZFSet.mem_sep.mp hSD).2.resolve_left fun hinc ↦
        hinc (hK₁.directed hSK hS₀K |> fun ⟨w, hw, h1, h2⟩ ↦ ⟨w, hK₁.subset hw, h1, h2⟩)
    have hdef_Pj : Definable2 W₀ fun v D ↦ D = apply P_b (ZFSet.pair j v) := by
      have _ : j ∈ W₀ := TransitiveModel.trans (M := W₀) omega_mem hj
      have h1 : Definable2 W₀ fun v D ↦
          ∃ pr ∈ W₀, pr = ZFSet.pair j v ∧ D = apply P_b pr := by
        have hpm : ∀ a ∈ W₀, ∀ b ∈ W₀, ZFSet.pair a b ∈ W₀ := fun _ ha _ hb ↦ pair_mem ha hb
        zfdef [hpm, def_app, app_mem]
      exact h1.of_iff fun ρ hρ ↦
        ⟨fun ⟨_, _, hp', hD⟩ ↦ by dsimp only; rwa [← hp'],
         fun hD ↦ ⟨_, pair_mem (TransitiveModel.trans (M := W₀) omega_mem hj) (hρ 0), rfl, hD⟩⟩
    obtain ⟨Pj, hPjm, hPjf, hPjr⟩ := exists_selector_of_definable hfm hpcb hdef_Pj
      fun v hv ↦ ⟨_, apply_mem_codomain hPbf (ZFSet.pair_mem_prod.mpr ⟨hj, hv⟩), rfl⟩
    have hSf := (F₁.mem_poset.mp (hK₁.subset hSK)).1.2.1
    refine ⟨apply e_C j, apply_mem_codomain heCf hj,
      (pureK1_iff_exists_hom_stem hK₁ hW₀W₁ hX hXsub hk hTrace hLim
        (hCb _ (apply_mem_codomain heCf hj)) htr
        ((mem_funsIn hfm hpcb).mpr ⟨hPjm, hPjf⟩)
        (fun v hv ↦ by rw [hPjr v hv]; exact hPb_ev j hj v hv)
        hy hnonpos).mpr
        ⟨S, hSK, s, hstem, (hPjr s (hSf hstem.1)).symm ▸ hbj, fun v hv hsv ↦ by
          rw [hPjr v (hSf hv), hPjr s (hSf hstem.1)]; exact hhom v hv hsv⟩⟩
  · rintro ⟨F, hFC, m₀, hm₀, hall⟩
    refine ⟨m₀, hm₀, fun m hm hle ↦ ?_⟩
    obtain ⟨C, hCm, B, -, hCB, hBe, hCy⟩ := hall m hm hle
    have hrm := restrict_mem_finSeqs hbr_f hm
    have hBU := borel_value_test hX hTrace hLim hEU hrm
    obtain ⟨CU, hCUm, AU, hAUb, hCUAU, hAUe⟩ := exists_cantor_code_of_borel hX hXsub hk hBU
    have hCUy : evalCodeOn W₁ k CU y :=
      evalCodeOn_mono_on_X hW₀W₁ hX hXsub hCm hCUm hCB hCUAU (fun t ht htB ↦ by
        have htF : Value F₀ (At F) (restrict (branch K₁) m) t :=
          (ZFSet.mem_sep.mp (hBe ▸ ZFSet.mem_inter.mpr ⟨htB, ht⟩)).2
        obtain ⟨p, hp, hstp, hf⟩ := value_iff.mp htF
        have htU : Value F₀ (At (ZFSet.sUnion C_fam)) (restrict (branch K₁) m) t :=
          value_iff.mpr ⟨p, hp, hstp, fun q hq hqp ↦
            let ⟨r, hr, hrq, hrt⟩ := hf q hq hqp
            ⟨r, hr, hrq, ZFSet.mem_sUnion.mpr ⟨F, hFC, hrt⟩⟩⟩
        exact (ZFSet.mem_inter.mp (hAUe.symm ▸ ZFSet.mem_sep.mpr ⟨ht, htU⟩)).1)
        hnonpos hy_c hCy
    exact ⟨CU, hCUm, AU, TransitiveModel.trans (borel_mem _ cantorRealsIn_mem _ hkv) hAUb,
      hCUAU, hAUe, hCUy⟩

end TopologyByExample.Forcing.CaptureTheta


