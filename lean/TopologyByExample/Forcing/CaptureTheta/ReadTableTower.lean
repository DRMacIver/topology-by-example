/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.ReadTupleTower
public import TopologyByExample.Forcing.CaptureTheta.BoolEval
public import TopologyByExample.Forcing.CaptureTheta.FanReadAllSeq

/-!
# `ReadTableTower`: `ReadTupleTower` with an internal condition-reading table

We enrich `ReadTupleTower M X` with the internal reading table `read_tab`
required by `ReadTupleTower.fan_step` and `FanReadAll.exists_fan_read_table`:

> For every `0 < n` and every `order 0`-generic `G₀`, there exists an internal
> function `f_read ∈ M[G₀]` mapping every `q ∈ (order n).P` to a deterministic
> Cantor Borel code of arity `n` evaluating in `M[G₀]` such that for every
> `order n`-generic `G` projecting to `G₀`:
> `q ∈ G ↔ evalCodeOn M[G] n (apply f_read q) (val G (z_name n))`.

We construct:
1. `substFirstCode l n z_l C`: an explicit, first-order definable first-block
   substitution on deterministic Borel codes, evaluating in every transitive
   extension `W ⊇ V` as `evalCodeOn W (l + n) C (concatTuple l n z_l v)`.
2. `ReadTableTower.zero'`: base constructor using `rectCode`.
3. `ReadTableTower.tree_step`: Case 1 Souslin tree step.
4. `ReadTableTower.shift_borel`: Case 2 `C_l ↾ B` shift using `substFirstCode`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureWide
open CaptureBorelStep CaptureIteration CaptureGuides CaptureBranch

variable {M : CTM.{u}} {X : ZFSet.{u}}

/-! ### 1. Helpers -/

/-- Elements of `zfNat 2` are `0` and `1`. -/
private theorem mem_zf2_iff_rt {x : ZFSet.{u}} : x ∈ zfNat 2 ↔ x = zfNat 0 ∨ x = zfNat 1 := by
  change x ∈ insert (zfNat.{u} 1) (zfNat.{u} 1) ↔ _
  change x ∈ insert (zfNat.{u} 1) (insert (zfNat.{u} 0) (zfNat.{u} 0)) ↔ _
  simp [zfNat, or_comm]

private theorem cbMem_rt (V : Set ZFSet.{u}) [TransitiveModel V] (m : ℕ) :
    codeBase.{u} (zfNat m) ∈ V :=
  codeBase_mem (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega m))

private theorem tag_ne01_rt : zfNat.{u} 0 ≠ zfNat 1 := fun h ↦ by
  have := zfNat_injective h; omega

private theorem tag_ne02_rt {w : ZFSet.{u}} : zfNat.{u} 0 ≠ ZFSet.pair (zfNat 2) w := fun h ↦ by
  have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
    h ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  simp [zfNat] at hm

private theorem tag_ne12_rt {w : ZFSet.{u}} : zfNat.{u} 1 ≠ ZFSet.pair (zfNat 2) w := fun h ↦ by
  have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
    h ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
  exact ZFSet.notMem_empty _ (heq ▸ ZFSet.mem_singleton.mpr rfl)

private theorem pair_app_mem_rt {A B f a : ZFSet.{u}} (hf : ZFSet.IsFunc A B f) (ha : a ∈ A) :
    ZFSet.pair a (apply f a) ∈ f :=
  pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ ha)

private theorem snocSeq_ne_self_rt {s k : ZFSet.{u}} :
    s ⊆ snocSeq s k ∧ s ≠ snocSeq s k := by
  refine ⟨fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun he ↦ ?_⟩
  have hmem : ZFSet.pair (dom s) k ∈ snocSeq s k := ZFSet.mem_insert _ _
  rw [← he] at hmem
  exact ZFSet.mem_irrefl (dom s) (mem_dom.mpr ⟨k, hmem⟩)

private theorem snocSeq_isFunc_rt {s k : ZFSet.{u}}
    (hs : s ∈ finSeqs ZFSet.omega.{u}) (hk : k ∈ ZFSet.omega.{u}) :
    ZFSet.IsFunc (dom (snocSeq s k)) ZFSet.omega.{u} (snocSeq s k) := by
  obtain ⟨l, hl, hsf⟩ := mem_finSeqs.mp hs
  have hdl : dom s = l := dom_eq_of_isFunc hsf
  have hd : dom (snocSeq s k) = insert l l := by
    rw [dom_snocSeq, hdl]
  refine ⟨fun w hw ↦ ?_, fun a ha ↦ ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hw with rfl | hws
    · exact ZFSet.pair_mem_prod.mpr ⟨by rw [hd, hdl]; exact ZFSet.mem_insert _ _, hk⟩
    · obtain ⟨a, ha, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hws)
      exact ZFSet.pair_mem_prod.mpr ⟨by rw [hd]; exact ZFSet.mem_insert_of_mem _ ha, hy⟩
  · rw [hd] at ha
    rcases ZFSet.mem_insert_iff.mp ha with rfl | hal
    · refine ⟨k, hdl ▸ ZFSet.mem_insert _ _, fun y hy ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hy with he | hys
      · exact (ZFSet.pair_inj.mp he).2
      · exact (ZFSet.mem_irrefl (dom s) (mem_dom.mpr ⟨y, by rwa [← hdl] at hys⟩)).elim
    · obtain ⟨y, hya, hu⟩ := hsf.2 a hal
      refine ⟨y, ZFSet.mem_insert_of_mem _ hya, fun y' hy' ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hy' with he | hys
      · have : a = l := hdl ▸ (ZFSet.pair_inj.mp he).1
        exact (ZFSet.mem_irrefl l (this ▸ hal)).elim
      · exact hu y' hys

private theorem zfNat_succ_rt (m : ℕ) : zfNat.{u} (m + 1) = insert (zfNat m) (zfNat m) := rfl

private theorem sub_of_sub_snocSeq_rt {t s k : ZFSet.{u}}
    (ht : t ∈ finSeqs ZFSet.omega.{u}) (hs : s ∈ finSeqs ZFSet.omega.{u})
    (hk : k ∈ ZFSet.omega.{u}) (hts : t ⊆ snocSeq s k) (hne : t ≠ snocSeq s k) :
    t ⊆ s := by
  obtain ⟨lt, hlt, htf⟩ := mem_finSeqs.mp ht
  obtain ⟨ls, hls, hsf⟩ := mem_finSeqs.mp hs
  have hd_t : dom t = lt := dom_eq_of_isFunc htf
  have hd_s : dom s = ls := dom_eq_of_isFunc hsf
  have hsnf := snocSeq_isFunc_rt hs hk
  obtain ⟨mt, rfl⟩ := mem_omega_iff.mp hlt
  obtain ⟨ms, rfl⟩ := mem_omega_iff.mp hls
  have hle : mt ≤ ms + 1 := by
    by_contra hgt; push Not at hgt
    have hm : zfNat.{u} (ms + 1) ∈ dom t := hd_t ▸ zfNat_mem_iff.mpr (by omega)
    obtain ⟨y, hy⟩ := mem_dom.mp hm
    have hmem : zfNat.{u} (ms + 1) ∈ dom (snocSeq s k) := mem_dom.mpr ⟨y, hts hy⟩
    rw [dom_snocSeq, hd_s] at hmem
    exact ZFSet.mem_irrefl (zfNat (ms + 1)) (by rwa [zfNat_succ_rt])
  rcases Nat.lt_or_eq_of_le hle with hlt' | heq
  · intro w hw
    rcases ZFSet.mem_insert_iff.mp (hts hw) with rfl | hws
    · exfalso
      obtain ⟨a, ha, _, _, he⟩ := ZFSet.mem_prod.mp (htf.1 hw)
      have hae : a = zfNat ms := hd_s ▸ (ZFSet.pair_inj.mp he).1.symm
      have : ms < mt := zfNat_mem_iff.mp (hae ▸ ha)
      omega
    · exact hws
  · exfalso; apply hne
    have hsn_f : ZFSet.IsFunc (zfNat (ms + 1)) ZFSet.omega.{u} (snocSeq s k) := by
      have hd : dom (snocSeq s k) = zfNat (ms + 1) := by rw [dom_snocSeq, hd_s, ← zfNat_succ_rt]
      rwa [hd] at hsnf
    refine func_ext (heq ▸ htf) hsn_f fun i hi ↦ ?_
    exact (apply_eq_of_mem (isFunction_of_isFunc hsn_f)
      (hts (pair_app_mem_rt (heq ▸ htf) hi))).symm

private theorem snocSeq_inj_rt {s₁ s₂ k₁ k₂ : ZFSet.{u}}
    (hs₁ : s₁ ∈ finSeqs ZFSet.omega.{u}) (hs₂ : s₂ ∈ finSeqs ZFSet.omega.{u})
    (hk₁ : k₁ ∈ ZFSet.omega.{u}) (hk₂ : k₂ ∈ ZFSet.omega.{u})
    (he : snocSeq s₁ k₁ = snocSeq s₂ k₂) : s₁ = s₂ ∧ k₁ = k₂ := by
  obtain ⟨l₁, hl₁, hf₁⟩ := mem_finSeqs.mp hs₁
  obtain ⟨l₂, hl₂, hf₂⟩ := mem_finSeqs.mp hs₂
  have hd₁ : dom s₁ = l₁ := dom_eq_of_isFunc hf₁
  have hd₂ : dom s₂ = l₂ := dom_eq_of_isFunc hf₂
  obtain ⟨m₁, rfl⟩ := mem_omega_iff.mp hl₁
  obtain ⟨m₂, rfl⟩ := mem_omega_iff.mp hl₂
  have hde : zfNat.{u} (m₁ + 1) = zfNat (m₂ + 1) := by
    have := congrArg dom he
    rw [dom_snocSeq, dom_snocSeq, hd₁, hd₂, ← zfNat_succ_rt, ← zfNat_succ_rt] at this
    exact this
  have hme : m₁ = m₂ := by have := zfNat_injective hde; omega
  subst hme
  have hke : k₁ = k₂ := by
    have h1 : ZFSet.pair (zfNat m₁) k₁ ∈ snocSeq s₂ k₂ :=
      he ▸ hd₁ ▸ ZFSet.mem_insert _ _
    rcases ZFSet.mem_insert_iff.mp h1 with hp | hs
    · exact (ZFSet.pair_inj.mp hp).2
    · exact (ZFSet.mem_irrefl (dom s₂) (mem_dom.mpr ⟨k₁, by rwa [hd₂]⟩)).elim
  subst hke
  have _ := hk₁; have _ := hk₂
  refine ⟨func_ext hf₁ hf₂ fun i hi ↦ ?_, rfl⟩
  have h1 : ZFSet.pair i (apply s₁ i) ∈ snocSeq s₂ k₁ :=
    he ▸ ZFSet.mem_insert_of_mem _ (pair_app_mem_rt hf₁ hi)
  rcases ZFSet.mem_insert_iff.mp h1 with hp | hs
  · have hie : i = zfNat m₁ := hd₂ ▸ (ZFSet.pair_inj.mp hp).1
    exact (ZFSet.mem_irrefl (zfNat m₁) (hie ▸ hi)).elim
  · exact (apply_eq_of_mem (isFunction_of_isFunc hf₂) hs).symm

/-- Helper: `apply` agrees with `belowGraph`. -/
private theorem apply_belowG_rt {P Q : ForcingPoset M.carrier} {g q₀ x : ZFSet.{u}}
    (hπ : HasProjection P Q g) (hq₀ : q₀ ∈ Q.P) (hx : x ∈ (belowPoset Q hq₀).P) :
    apply (belowGraph P Q g hq₀ hπ) x = apply g x := by
  let PB := belowPoset P (apply_mem_codomain hπ.func hq₀)
  let QB := belowPoset Q hq₀
  have hfunc : ZFSet.IsFunc QB.P PB.P (belowGraph P Q g hq₀ hπ) := by
    refine ⟨Filling.pairSep_subset, fun y hy ↦ ?_⟩
    obtain ⟨hyQ, hyq⟩ := ZFSet.mem_sep.mp
      (by change y ∈ ZFSet.sep (fun p ↦ Q.Le p q₀) Q.P at hy; exact hy)
    exact ⟨apply g y, Filling.pair_mem_pairSep.mpr ⟨hy,
      (show apply g y ∈ ZFSet.sep (fun p ↦ P.Le p (apply g q₀)) P.P from
        ZFSet.mem_sep.mpr ⟨apply_mem_codomain hπ.func hyQ, hπ.mono y hyQ q₀ hq₀ hyq⟩), rfl⟩,
      fun _ hz ↦ (Filling.pair_mem_pairSep.mp hz).2.2⟩
  obtain ⟨hxQ, hxq⟩ := ZFSet.mem_sep.mp
    (by change x ∈ ZFSet.sep (fun p ↦ Q.Le p q₀) Q.P at hx; exact hx)
  exact apply_eq_of_mem (isFunction_of_isFunc hfunc)
    (Filling.pair_mem_pairSep.mpr ⟨hx,
      (show apply g x ∈ ZFSet.sep (fun p ↦ P.Le p (apply g q₀)) P.P from
        ZFSet.mem_sep.mpr ⟨apply_mem_codomain hπ.func hxQ, hπ.mono x hxQ q₀ hq₀ hxq⟩), rfl⟩)

/-! ### 2. Explicit definable first-block substitution `substFirstCode` -/

/-- Index shift `i - l` for `l ≤ i < l + n`. -/
def subNat (l n : ℕ) (i : ZFSet.{u}) : ZFSet.{u} := by
  classical
  exact if h : ∃ j : Fin n, i = zfNat (l + j.val) then zfNat h.choose.val else i

private theorem subNat_add {l n j : ℕ} (hj : j < n) :
    subNat.{u} l n (zfNat (l + j)) = zfNat j := by
  have hex : ∃ a : Fin n, zfNat.{u} (l + j) = zfNat (l + a.val) := ⟨⟨j, hj⟩, rfl⟩
  unfold subNat; rw [dite_eq_left hex]
  have := zfNat_injective hex.choose_spec
  congr 1; omega

private theorem subNat_mem {l n : ℕ} {i : ZFSet.{u}} (hi : i ∈ zfNat (l + n))
    (hnl : i ∉ zfNat l) : subNat l n i ∈ zfNat n := by
  obtain ⟨m, hm⟩ := index_cases hi
  have hge : l ≤ m.val := by
    by_contra h; exact hnl (hm ▸ zfNat_mem_iff.mpr (by omega))
  have he : m.val = l + (m.val - l) := by omega
  rw [hm, he, subNat_add (by omega)]
  exact zfNat_mem_iff.mpr (by omega)

private theorem def_subNat {V : Set ZFSet.{u}} [TransitiveModel V] (l n : ℕ) :
    Definable2 V fun i i' ↦ i ∈ zfNat.{u} (l + n) ∧ i ∉ zfNat l ∧ i' = subNat l n i := by
  have hstep : ∀ d : ℕ, d ≤ n →
      Definable2 V fun i i' ↦ ∃ j : ℕ, j < d ∧ i = zfNat (l + j) ∧ i' = zfNat j := by
    intro d
    induction d with
    | zero =>
      intro _
      exact (by zfdef : Definable2 V fun _ _ ↦ False).of_iff
        fun _ _ ↦ ⟨False.elim, fun ⟨_, h, _⟩ ↦ (Nat.not_lt_zero _ h).elim⟩
    | succ d ih =>
      intro hd
      have hprev := ih (by omega)
      have _ : zfNat.{u} (l + d) ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega _)
      have _ : zfNat.{u} d ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega _)
      have hone : Definable2 V fun i i' ↦ i = zfNat (l + d) ∧ i' = zfNat d := by zfdef
      exact (hprev.or hone).of_iff fun _ _ ↦
        ⟨fun h ↦ h.elim (fun ⟨j, hj, he⟩ ↦ ⟨j, by omega, he⟩) (fun he ↦ ⟨d, by omega, he⟩),
         fun ⟨j, hj, he⟩ ↦ by
           by_cases hlt : j < d
           · exact .inl ⟨j, hlt, he⟩
           · exact .inr ((by omega : j = d) ▸ he)⟩
  refine (hstep n (le_refl n)).of_iff fun ρ _ ↦ ?_
  constructor
  · rintro ⟨j, hj, h0, h1⟩
    rw [h0, h1]
    exact ⟨zfNat_mem_iff.mpr (by omega),
      fun h ↦ by have := zfNat_mem_iff.mp h; omega,
      (subNat_add hj).symm⟩
  · rintro ⟨hi, hnl, h1⟩
    obtain ⟨m, hm⟩ := index_cases hi
    have hge : l ≤ m.val := by
      by_contra h; exact hnl (hm ▸ zfNat_mem_iff.mpr (by omega))
    have he : m.val = l + (m.val - l) := by omega
    refine ⟨m.val - l, by omega, hm.trans (congrArg zfNat he), ?_⟩
    rw [h1, hm, he, subNat_add (by omega)]
    congr 1; omega

/-- Explicit, first-order definable first-block substitution on deterministic Borel codes
of arity `l + n` (`0 < n`) substituting `z_l ∈ (2^ω)^l` into the first `l` coordinates. -/
def substFirstCode (l n : ℕ) (z_l C : ZFSet.{u}) : ZFSet.{u} :=
  let IsLeaf (s : ZFSet.{u}) :=
    ∃ i ∈ zfNat (l + n), ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C
  let IsGood (s : ZFSet.{u}) :=
    s ∈ finSeqs ZFSet.omega.{u} ∧ ¬ ∃ t ∈ finSeqs ZFSet.omega.{u}, t ⊆ s ∧ t ≠ s ∧ IsLeaf t
  let IsTL (s : ZFSet.{u}) := IsGood s ∧
    ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
      apply (apply z_l i) j = b
  let IsFL (s : ZFSet.{u}) := IsGood s ∧
    ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
      apply (apply z_l i) j ≠ b
  ZFSet.sep (fun w ↦
    (∃ s ∈ finSeqs ZFSet.omega.{u}, IsGood s ∧
      ((ZFSet.pair s (zfNat 0) ∈ C ∧ w = ZFSet.pair s (zfNat 0)) ∨
       (ZFSet.pair s (zfNat 1) ∈ C ∧ w = ZFSet.pair s (zfNat 1)) ∨
       (∃ i ∈ zfNat (l + n), i ∉ zfNat l ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
         ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
         w = ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair (subNat l n i) (ZFSet.pair j b)))) ∨
       (IsTL s ∧ w = ZFSet.pair s (zfNat 1)) ∨
       (IsFL s ∧ w = ZFSet.pair s (zfNat 0)))) ∨
    (∃ s ∈ finSeqs ZFSet.omega.{u}, IsTL s ∧ ∃ m ∈ ZFSet.omega.{u},
      ((m = zfNat 0 ∧
          w = ZFSet.pair (snocSeq s m)
            (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 0))))) ∨
       (m ≠ zfNat 0 ∧
          w = ZFSet.pair (snocSeq s m)
            (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 1))))))) ∨
    (∃ s ∈ finSeqs ZFSet.omega.{u}, IsFL s ∧
      w = ZFSet.pair (snocSeq s (zfNat 0)) (zfNat 1)) ∨
    (∃ s ∈ finSeqs ZFSet.omega.{u}, IsFL s ∧ ∃ m ∈ ZFSet.omega.{u},
      ((m = zfNat 0 ∧
          w = ZFSet.pair (snocSeq (snocSeq s (zfNat 0)) m)
            (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 0))))) ∨
       (m ≠ zfNat 0 ∧
          w = ZFSet.pair (snocSeq (snocSeq s (zfNat 0)) m)
            (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 1))))))))
    (codeBase (zfNat n))

/-- Definability of `C' = substFirstCode l n z_l C` inside `V`. -/
theorem def_eq_substFirstCode {V : Set ZFSet.{u}} [TransitiveModel V]
    (l n : ℕ) {z_l : ZFSet.{u}} (hzl : z_l ∈ V) :
    Definable2 V fun C C' ↦ C' = substFirstCode l n z_l C := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans hω (zfNat_mem_omega 0)
  have h1m : zfNat.{u} 1 ∈ V := TransitiveModel.trans hω (zfNat_mem_omega 1)
  have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans hω (zfNat_mem_omega 2)
  have hlm : zfNat.{u} l ∈ V := TransitiveModel.trans hω (zfNat_mem_omega l)
  have hlnm : zfNat.{u} (l + n) ∈ V := TransitiveModel.trans hω (zfNat_mem_omega (l + n))
  have hfm : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem hω
  have hcb : codeBase.{u} (zfNat n) ∈ V := cbMem_rt V n
  have hsn_m : ∀ a ∈ V, ∀ b ∈ V, snocSeq a b ∈ V :=
    fun _ ha _ hb ↦ CaptureBorelStep.snocSeq_mem ha hb
  have hsub_d := def_subNat (V := V) l n
  have hdef_leaf : Definable2 V fun C s ↦
      ∃ i ∈ zfNat (l + n), ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C := by zfdef
  have hdef_good : Definable2 V fun C s ↦
      s ∈ finSeqs ZFSet.omega.{u} ∧ ¬ ∃ t ∈ finSeqs ZFSet.omega.{u}, t ⊆ s ∧ t ≠ s ∧
        ∃ i ∈ zfNat (l + n), ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C := by
    zfdef [hdef_leaf]
  have hdef_tl : Definable2 V fun C s ↦
      (s ∈ finSeqs ZFSet.omega.{u} ∧ ¬ ∃ t ∈ finSeqs ZFSet.omega.{u}, t ⊆ s ∧ t ≠ s ∧
        ∃ i ∈ zfNat (l + n), ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C) ∧
      ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
        apply (apply z_l i) j = b := by
    zfdef [hdef_good, def_app, app_mem]
  have hdef_fl : Definable2 V fun C s ↦
      (s ∈ finSeqs ZFSet.omega.{u} ∧ ¬ ∃ t ∈ finSeqs ZFSet.omega.{u}, t ⊆ s ∧ t ≠ s ∧
        ∃ i ∈ zfNat (l + n), ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C) ∧
      ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
        apply (apply z_l i) j ≠ b := by
    zfdef [hdef_good, def_app, app_mem]
  have hnm : zfNat.{u} n ∈ V := TransitiveModel.trans hω (zfNat_mem_omega n)
  have hdef_in : Definable2 V fun C w ↦ w ∈ substFirstCode l n z_l C := by
    have h1 : Definable2 V fun C w ↦ w ∈ codeBase (zfNat n) ∧
      ((∃ s ∈ finSeqs ZFSet.omega.{u},
          (s ∈ finSeqs ZFSet.omega.{u} ∧ ¬ ∃ t ∈ finSeqs ZFSet.omega.{u}, t ⊆ s ∧ t ≠ s ∧
            ∃ i ∈ zfNat (l + n), ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
              ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C) ∧
          ((ZFSet.pair s (zfNat 0) ∈ C ∧ w = ZFSet.pair s (zfNat 0)) ∨
           (ZFSet.pair s (zfNat 1) ∈ C ∧ w = ZFSet.pair s (zfNat 1)) ∨
           (∃ i ∈ zfNat (l + n), i ∉ zfNat l ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
             ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
             ∃ i' ∈ zfNat n, (i ∈ zfNat (l + n) ∧ i ∉ zfNat l ∧ i' = subNat l n i) ∧
             w = ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i' (ZFSet.pair j b)))) ∨
           (((s ∈ finSeqs ZFSet.omega.{u} ∧ ¬ ∃ t ∈ finSeqs ZFSet.omega.{u}, t ⊆ s ∧ t ≠ s ∧
              ∃ i ∈ zfNat (l + n), ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
                ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C) ∧
             ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
               ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
               apply (apply z_l i) j = b) ∧ w = ZFSet.pair s (zfNat 1)) ∨
           (((s ∈ finSeqs ZFSet.omega.{u} ∧ ¬ ∃ t ∈ finSeqs ZFSet.omega.{u}, t ⊆ s ∧ t ≠ s ∧
              ∃ i ∈ zfNat (l + n), ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
                ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C) ∧
             ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
               ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
               apply (apply z_l i) j ≠ b) ∧ w = ZFSet.pair s (zfNat 0)))) ∨
       (∃ s ∈ finSeqs ZFSet.omega.{u},
          ((s ∈ finSeqs ZFSet.omega.{u} ∧ ¬ ∃ t ∈ finSeqs ZFSet.omega.{u}, t ⊆ s ∧ t ≠ s ∧
            ∃ i ∈ zfNat (l + n), ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
              ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C) ∧
           ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
             ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
             apply (apply z_l i) j = b) ∧
          ∃ m ∈ ZFSet.omega.{u},
            ((m = zfNat 0 ∧
                w = ZFSet.pair (snocSeq s m)
                  (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 0))))) ∨
             (m ≠ zfNat 0 ∧
                w = ZFSet.pair (snocSeq s m)
                  (ZFSet.pair (zfNat 2)
                    (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 1))))))) ∨
       (∃ s ∈ finSeqs ZFSet.omega.{u},
          ((s ∈ finSeqs ZFSet.omega.{u} ∧ ¬ ∃ t ∈ finSeqs ZFSet.omega.{u}, t ⊆ s ∧ t ≠ s ∧
            ∃ i ∈ zfNat (l + n), ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
              ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C) ∧
           ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
             ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
             apply (apply z_l i) j ≠ b) ∧
          w = ZFSet.pair (snocSeq s (zfNat 0)) (zfNat 1)) ∨
       (∃ s ∈ finSeqs ZFSet.omega.{u},
          ((s ∈ finSeqs ZFSet.omega.{u} ∧ ¬ ∃ t ∈ finSeqs ZFSet.omega.{u}, t ⊆ s ∧ t ≠ s ∧
            ∃ i ∈ zfNat (l + n), ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
              ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C) ∧
           ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
             ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
             apply (apply z_l i) j ≠ b) ∧
          ∃ m ∈ ZFSet.omega.{u},
            ((m = zfNat 0 ∧
                w = ZFSet.pair (snocSeq (snocSeq s (zfNat 0)) m)
                  (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 0))))) ∨
             (m ≠ zfNat 0 ∧
                w = ZFSet.pair (snocSeq (snocSeq s (zfNat 0)) m)
                  (ZFSet.pair (zfNat 2)
                    (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 1)))))))) := by
      zfdef [hdef_good, hdef_tl, hdef_fl, hsub_d, CaptureBorelStep.def_snocSeq, hsn_m]
    exact h1.of_iff fun _ _ ↦ by
      unfold substFirstCode; simp only [ZFSet.mem_sep]
      exact and_congr_right fun _ ↦
        ⟨fun h ↦ h.elim (fun ⟨s, hs, hg, hc⟩ ↦ .inl ⟨s, hs, hg, hc.elim .inl fun h ↦
            h.elim (.inr ∘ .inl) fun h ↦ h.elim
              (fun ⟨i, hi, hnl, j, hj, b, hb, hc, _, _, ⟨_, _, he⟩, hw⟩ ↦
                .inr (.inr (.inl ⟨i, hi, hnl, j, hj, b, hb, hc, he ▸ hw⟩)))
              (.inr ∘ .inr ∘ .inr)⟩)
            .inr,
         fun h ↦ h.elim (fun ⟨s, hs, hg, hc⟩ ↦ .inl ⟨s, hs, hg, hc.elim .inl fun h ↦
            h.elim (.inr ∘ .inl) fun h ↦ h.elim
              (fun ⟨i, hi, hnl, j, hj, b, hb, hc, hw⟩ ↦
                .inr (.inr (.inl ⟨i, hi, hnl, j, hj, b, hb, hc,
                  subNat l n i, subNat_mem hi hnl, ⟨hi, hnl, rfl⟩, hw⟩)))
              (.inr ∘ .inr ∘ .inr)⟩)
            .inr⟩
  have hdef_all : Definable2 V fun C C' ↦ ∀ w ∈ V, w ∈ C' ↔ w ∈ substFirstCode l n z_l C := by
    zfdef [hdef_in]
  exact hdef_all.of_iff fun ρ hρ ↦ by
    have hsm : substFirstCode l n z_l (ρ 0) ∈ V := by
      have h1 : Definable1 V fun w ↦ w ∈ substFirstCode l n z_l (ρ 0) :=
        (hdef_in.spec (hρ 0)).of_iff fun _ _ ↦ Iff.rfl
      have heq : substFirstCode l n z_l (ρ 0) =
          ZFSet.sep (fun w ↦ w ∈ substFirstCode l n z_l (ρ 0)) (codeBase (zfNat n)) :=
        ZFSet.ext fun w ↦ by
          rw [ZFSet.mem_sep]
          exact ⟨fun h ↦ ⟨by unfold substFirstCode at h; exact ZFSet.sep_subset h, h⟩, And.right⟩
      rw [heq]; exact sep_mem_of_definable h1 hcb
    exact ⟨fun hall ↦ ZFSet.ext fun w ↦ by
        by_cases hw : w ∈ V
        · exact hall w hw
        · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (hρ 1) h1)).elim,
            fun h1 ↦ (hw (TransitiveModel.trans hsm h1)).elim⟩,
      fun he w _ ↦ by rw [he]⟩

set_option maxHeartbeats 800000 in
-- `hasEval_substFirstCode` runs several `zfdef` calls and case splits over the 4 node sets.
set_option linter.longDeclaration false in
/-- `substFirstCode l n z_l C` preserves `HasEval` on Cantor space and computes
first-block substitution in every transitive extension `W ⊇ V`. -/
theorem hasEval_substFirstCode {V : Set ZFSet.{u}} [TransitiveModel V] {l n : ℕ}
    {z_l C A : ZFSet.{u}} (hn : 0 < n) (hCm : C ∈ V)
    (hzl : z_l ∈ tuples V (cantorRealsIn V) (zfNat l))
    (hev : HasEval V (cantorRealsIn V) (zfNat (l + n)) C A) :
    let C' := substFirstCode l n z_l C
    C' ∈ V ∧ C' ⊆ codeBase (zfNat n) ∧
      (∃ A' ∈ V, HasEval V (cantorRealsIn V) (zfNat n) C' A') ∧
      ∀ (W : Set ZFSet.{u}) [TransitiveModel W], V ⊆ W →
        ∀ v ∈ tuples W (cantorRealsIn W) (zfNat n),
          evalCodeOn W n C' v ↔ evalCodeOn W (l + n) C (concatTuple l n z_l v) := by
  intro C'
  have hcr : cantorRealsIn V ∈ V := cantorRealsIn_mem
  have h0w : zfNat.{u} 0 ∈ ZFSet.omega.{u} := zfNat_mem_omega 0
  have h1w : zfNat.{u} 1 ∈ ZFSet.omega.{u} := zfNat_mem_omega 1
  have h2w : zfNat.{u} 2 ∈ ZFSet.omega.{u} := zfNat_mem_omega 2
  have hlw : zfNat.{u} l ∈ ZFSet.omega.{u} := zfNat_mem_omega l
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hlnw : zfNat.{u} (l + n) ∈ ZFSet.omega.{u} := zfNat_mem_omega (l + n)
  have hzl_m : z_l ∈ V :=
    TransitiveModel.trans (tuples_mem _ hcr _ (TransitiveModel.trans omega_mem hlw)) hzl
  obtain ⟨hCsub, hdet, E, hEm, α, hαm, r, hrm, hce, hd0, -⟩ := hev
  let IsLeaf (s : ZFSet.{u}) :=
    ∃ i ∈ zfNat (l + n), ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C
  let IsGood (s : ZFSet.{u}) :=
    s ∈ finSeqs ZFSet.omega.{u} ∧ ¬ ∃ t ∈ finSeqs ZFSet.omega.{u}, t ⊆ s ∧ t ≠ s ∧ IsLeaf t
  let IsTL (s : ZFSet.{u}) := IsGood s ∧
    ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
      apply (apply z_l i) j = b
  let IsFL (s : ZFSet.{u}) := IsGood s ∧
    ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
      apply (apply z_l i) j ≠ b
  have hdom_fin : ∀ s ∈ dom E, s ∈ finSeqs ZFSet.omega.{u} := fun s hs ↦ by
    rcases hce.node s hs with ⟨_, _, _, _, _, _, h, _⟩ | ⟨h, _, _, _⟩ | ⟨h, _, _⟩ <;>
      exact (ZFSet.pair_mem_prod.mp (hCsub h)).1
  have hTL_FL : ∀ {s}, IsTL s → ¬ IsFL s := fun {s} ⟨_, i₁, _, j₁, _, b₁, _, c₁, e₁⟩
      ⟨_, i₂, _, j₂, _, b₂, _, c₂, n₂⟩ ↦ by
    obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp (hdet s _ _ c₁ c₂)
    obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    exact n₂ e₁
  have hL_TL : ∀ {s}, IsTL s → IsLeaf s := fun ⟨_, i, hi, j, hj, b, hb, c, _⟩ ↦ by
    obtain ⟨m, rfl⟩ := index_cases hi
    exact ⟨zfNat m.val, zfNat_mem_iff.mpr (by omega), j, hj, b, hb, c⟩
  have hL_FL : ∀ {s}, IsFL s → IsLeaf s := fun ⟨_, i, hi, j, hj, b, hb, c, _⟩ ↦ by
    obtain ⟨m, rfl⟩ := index_cases hi
    exact ⟨zfNat m.val, zfNat_mem_iff.mpr (by omega), j, hj, b, hb, c⟩
  have hG_sn1 : ∀ {s m}, IsGood s → IsLeaf s → m ∈ ZFSet.omega.{u} → ¬ IsGood (snocSeq s m) :=
    fun {s} _ hs hl _ hg ↦ hg.2 ⟨s, hs.1, snocSeq_ne_self_rt.1, snocSeq_ne_self_rt.2, hl⟩
  have hG_sn2 : ∀ {s m}, IsGood s → IsLeaf s → m ∈ ZFSet.omega.{u} →
      ¬ IsGood (snocSeq (snocSeq s (zfNat 0)) m) := fun {s} {m} hs hl _ hg ↦
    hg.2 ⟨s, hs.1,
      fun _ h ↦ snocSeq_ne_self_rt.1 (snocSeq_ne_self_rt.1 h),
      fun he ↦ by
        have hm : ZFSet.pair (dom s) (zfNat 0) ∈ snocSeq (snocSeq s (zfNat 0)) m :=
          ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)
        rw [← he] at hm
        exact ZFSet.mem_irrefl (dom s) (mem_dom.mpr ⟨zfNat 0, hm⟩), hl⟩
  have hsn1_sn2_ne : ∀ {s₁ s₂ m₁ m₂}, IsTL s₁ → IsFL s₂ →
      m₁ ∈ ZFSet.omega.{u} → m₂ ∈ ZFSet.omega.{u} →
      snocSeq s₁ m₁ ≠ snocSeq (snocSeq s₂ (zfNat 0)) m₂ := by
    intro s₁ s₂ m₁ m₂ h1 h2 hm₁ hm₂ he
    have hsn₂ := snocSeq_isFunc_rt h2.1.1 h0w
    have hfin₂ : snocSeq s₂ (zfNat 0) ∈ finSeqs ZFSet.omega.{u} :=
      mem_finSeqs.mpr ⟨dom (snocSeq s₂ (zfNat 0)), by
        obtain ⟨l₂, hl₂, hf₂⟩ := mem_finSeqs.mp h2.1.1
        rw [dom_snocSeq, dom_eq_of_isFunc hf₂]
        obtain ⟨k₂, rfl⟩ := mem_omega_iff.mp hl₂
        rw [← zfNat_succ_rt]; exact zfNat_mem_omega _, hsn₂⟩
    obtain ⟨hs, -⟩ := snocSeq_inj_rt h1.1.1 hfin₂ hm₁ hm₂ he
    exact hG_sn1 h2.1 (hL_FL h2) h0w (hs ▸ h1.1)
  have hsn0_sn2_ne : ∀ {s₁ s₂ m₂}, IsFL s₁ → IsFL s₂ → m₂ ∈ ZFSet.omega.{u} →
      snocSeq s₁ (zfNat 0) ≠ snocSeq (snocSeq s₂ (zfNat 0)) m₂ := by
    intro s₁ s₂ m₂ h1 h2 hm₂ he
    have hfin₂ : snocSeq s₂ (zfNat 0) ∈ finSeqs ZFSet.omega.{u} :=
      mem_finSeqs.mpr ⟨dom (snocSeq s₂ (zfNat 0)), by
        obtain ⟨l₂, hl₂, hf₂⟩ := mem_finSeqs.mp h2.1.1
        rw [dom_snocSeq, dom_eq_of_isFunc hf₂]
        obtain ⟨k₂, rfl⟩ := mem_omega_iff.mp hl₂
        rw [← zfNat_succ_rt]; exact zfNat_mem_omega _, snocSeq_isFunc_rt h2.1.1 h0w⟩
    obtain ⟨hs, -⟩ := snocSeq_inj_rt h1.1.1 hfin₂ h0w hm₂ he
    exact hG_sn1 h2.1 (hL_FL h2) h0w (hs ▸ h1.1)
  have hsn1_sn0_ne : ∀ {s₁ s₂ m₁}, IsTL s₁ → IsFL s₂ → m₁ ∈ ZFSet.omega.{u} →
      snocSeq s₁ m₁ ≠ snocSeq s₂ (zfNat 0) := by
    intro s₁ s₂ m₁ h1 h2 hm₁ he
    obtain ⟨hs, -⟩ := snocSeq_inj_rt h1.1.1 h2.1.1 hm₁ h0w he
    exact hTL_FL h1 (hs ▸ h2)
  have hlbl_mem : ∀ {s y}, s ∈ finSeqs ZFSet.omega.{u} → y ∈ codeLabel (zfNat n) →
      ZFSet.pair s y ∈ codeBase (zfNat n) := fun hs hy ↦ ZFSet.pair_mem_prod.mpr ⟨hs, hy⟩
  have h0l : zfNat.{u} 0 ∈ codeLabel (zfNat n) :=
    ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))
  have h1l : zfNat.{u} 1 ∈ codeLabel (zfNat n) :=
    ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
  have h2l : ∀ {i j b}, i ∈ zfNat n → j ∈ ZFSet.omega.{u} → b ∈ ZFSet.omega.{u} →
      ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∈ codeLabel (zfNat n) :=
    fun hi hj hb ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨h2w,
        ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
       _, hi, _, hj, _, hb, rfl⟩))
  have h0n_m : zfNat.{u} 0 ∈ zfNat n := zfNat_mem_iff.mpr hn
  have hfin_sn : ∀ {s m}, s ∈ finSeqs ZFSet.omega.{u} → m ∈ ZFSet.omega.{u} →
      snocSeq s m ∈ finSeqs ZFSet.omega.{u} := fun {s} {m} hs hm ↦
    mem_finSeqs.mpr ⟨dom (snocSeq s m), by
      obtain ⟨l₀, hl₀, hf₀⟩ := mem_finSeqs.mp hs
      rw [dom_snocSeq, dom_eq_of_isFunc hf₀]
      obtain ⟨k₀, rfl⟩ := mem_omega_iff.mp hl₀
      rw [← zfNat_succ_rt]; exact zfNat_mem_omega _, snocSeq_isFunc_rt hs hm⟩
  have hC'_sub : C' ⊆ codeBase (zfNat n) := by
    dsimp only [C', substFirstCode]; exact ZFSet.sep_subset
  have hmem_C' : ∀ {x}, x ∈ C' ↔ x ∈ codeBase (zfNat n) ∧
      ((∃ s ∈ finSeqs ZFSet.omega.{u}, IsGood s ∧
          ((ZFSet.pair s (zfNat 0) ∈ C ∧ x = ZFSet.pair s (zfNat 0)) ∨
           (ZFSet.pair s (zfNat 1) ∈ C ∧ x = ZFSet.pair s (zfNat 1)) ∨
           (∃ i ∈ zfNat (l + n), i ∉ zfNat l ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
             ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
             x = ZFSet.pair s
               (ZFSet.pair (zfNat 2) (ZFSet.pair (subNat l n i) (ZFSet.pair j b)))) ∨
           (IsTL s ∧ x = ZFSet.pair s (zfNat 1)) ∨
           (IsFL s ∧ x = ZFSet.pair s (zfNat 0)))) ∨
       (∃ s ∈ finSeqs ZFSet.omega.{u}, IsTL s ∧ ∃ m ∈ ZFSet.omega.{u},
          ((m = zfNat 0 ∧ x = ZFSet.pair (snocSeq s m)
              (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 0))))) ∨
           (m ≠ zfNat 0 ∧ x = ZFSet.pair (snocSeq s m)
              (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 1))))))) ∨
       (∃ s ∈ finSeqs ZFSet.omega.{u}, IsFL s ∧
          x = ZFSet.pair (snocSeq s (zfNat 0)) (zfNat 1)) ∨
       (∃ s ∈ finSeqs ZFSet.omega.{u}, IsFL s ∧ ∃ m ∈ ZFSet.omega.{u},
          ((m = zfNat 0 ∧ x = ZFSet.pair (snocSeq (snocSeq s (zfNat 0)) m)
              (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 0))))) ∨
           (m ≠ zfNat 0 ∧ x = ZFSet.pair (snocSeq (snocSeq s (zfNat 0)) m)
              (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 1)))))))) :=
    by dsimp only [C', substFirstCode]; exact ZFSet.mem_sep
  have hdet' : IsDetCode C' := by
    open Classical in
    intro w y₁ y₂ h1 h2
    have hcase : ∀ {y}, ZFSet.pair w y ∈ C' →
        (IsGood w ∧
          ((ZFSet.pair w (zfNat 0) ∈ C ∧ y = zfNat 0) ∨
           (ZFSet.pair w (zfNat 1) ∈ C ∧ y = zfNat 1) ∨
           (∃ i ∈ zfNat (l + n), i ∉ zfNat l ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
             ZFSet.pair w (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
             y = ZFSet.pair (zfNat 2) (ZFSet.pair (subNat l n i) (ZFSet.pair j b))) ∨
           (IsTL w ∧ y = zfNat 1) ∨ (IsFL w ∧ y = zfNat 0))) ∨
        (∃ s m, IsTL s ∧ m ∈ ZFSet.omega.{u} ∧ w = snocSeq s m ∧
          y = ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0)
            (if m = zfNat 0 then zfNat 0 else zfNat 1)))) ∨
        (∃ s, IsFL s ∧ w = snocSeq s (zfNat 0) ∧ y = zfNat 1) ∨
        (∃ s m, IsFL s ∧ m ∈ ZFSet.omega.{u} ∧ w = snocSeq (snocSeq s (zfNat 0)) m ∧
          y = ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0)
            (if m = zfNat 0 then zfNat 0 else zfNat 1)))) := by
      intro y hy
      rcases (hmem_C'.mp hy).2 with
          ⟨s, _, hg, hc⟩ | ⟨s, _, ht, m, hm, hc⟩ | ⟨s, _, hf, hp⟩ | ⟨s, _, hf, m, hm, hc⟩
      · left
        rcases hc with ⟨hc, hp⟩ | ⟨hc, hp⟩ | ⟨i, hi, hnl, j, hj, b, hb, hc, hp⟩ |
            ⟨ht, hp⟩ | ⟨hf, hp⟩ <;>
          (obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; first
            | exact ⟨hg, .inl ⟨hc, rfl⟩⟩
            | exact ⟨hg, .inr (.inl ⟨hc, rfl⟩)⟩
            | exact ⟨hg, .inr (.inr (.inl ⟨i, hi, hnl, j, hj, b, hb, hc, rfl⟩))⟩
            | exact ⟨hg, .inr (.inr (.inr (.inl ⟨ht, rfl⟩)))⟩
            | exact ⟨hg, .inr (.inr (.inr (.inr ⟨hf, rfl⟩)))⟩)
      · right; left
        rcases hc with ⟨rfl, hp⟩ | ⟨hne, hp⟩
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          exact ⟨s, zfNat 0, ht, h0w, rfl, by simp⟩
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          exact ⟨s, m, ht, hm, rfl, by simp [hne]⟩
      · right; right; left
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨s, hf, rfl, rfl⟩
      · right; right; right
        rcases hc with ⟨rfl, hp⟩ | ⟨hne, hp⟩
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          exact ⟨s, zfNat 0, hf, h0w, rfl, by simp⟩
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          exact ⟨s, m, hf, hm, rfl, by simp [hne]⟩
    rcases hcase h1 with ⟨hg1, c1⟩ | ⟨s1, m1, ht1, hm1, rfl, rfl⟩ |
        ⟨s1, hf1, rfl, rfl⟩ | ⟨s1, m1, hf1, hm1, rfl, rfl⟩ <;>
    rcases hcase h2 with ⟨hg2, c2⟩ | ⟨s2, m2, ht2, hm2, he, hy2⟩ |
        ⟨s2, hf2, he, hy2⟩ | ⟨s2, m2, hf2, hm2, he, hy2⟩
    · rcases c1 with ⟨a1, rfl⟩ | ⟨a1, rfl⟩ | ⟨i1, _, hn1, j1, _, b1, _, a1, rfl⟩ |
          ⟨t1, rfl⟩ | ⟨f1, rfl⟩ <;>
      rcases c2 with ⟨a2, rfl⟩ | ⟨a2, rfl⟩ | ⟨i2, _, hn2, j2, _, b2, _, a2, rfl⟩ |
          ⟨t2, rfl⟩ | ⟨f2, rfl⟩
      all_goals try rfl
      · exact (tag_ne01_rt (hdet _ _ _ a1 a2)).elim
      · exact (tag_ne02_rt (hdet _ _ _ a1 a2)).elim
      · obtain ⟨_, _, _, _, _, _, _, a2, _⟩ := t2; exact (tag_ne02_rt (hdet _ _ _ a1 a2)).elim
      · exact (tag_ne01_rt (hdet _ _ _ a2 a1)).elim
      · exact (tag_ne12_rt (hdet _ _ _ a1 a2)).elim
      · obtain ⟨_, _, _, _, _, _, _, a2, _⟩ := f2; exact (tag_ne12_rt (hdet _ _ _ a1 a2)).elim
      · exact (tag_ne02_rt (hdet _ _ _ a2 a1)).elim
      · exact (tag_ne12_rt (hdet _ _ _ a2 a1)).elim
      · obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp (hdet _ _ _ a1 a2)
        obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'; rfl
      · obtain ⟨_, i2, hi2, _, _, _, _, a2, _⟩ := t2
        obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp (hdet _ _ _ a1 a2)
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨i2', hi2'⟩ := index_cases hi2
        exact (hn1 (hi2' ▸ zfNat_mem_iff.mpr (by omega))).elim
      · obtain ⟨_, i2, hi2, _, _, _, _, a2, _⟩ := f2
        obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp (hdet _ _ _ a1 a2)
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨i2', hi2'⟩ := index_cases hi2
        exact (hn1 (hi2' ▸ zfNat_mem_iff.mpr (by omega))).elim
      · obtain ⟨_, _, _, _, _, _, _, a1, _⟩ := t1; exact (tag_ne02_rt (hdet _ _ _ a2 a1)).elim
      · obtain ⟨_, i1, hi1, _, _, _, _, a1, _⟩ := t1
        obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp (hdet _ _ _ a1 a2)
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨i1', hi1'⟩ := index_cases hi1
        exact (hn2 (hi1' ▸ zfNat_mem_iff.mpr (by omega))).elim
      · exact (hTL_FL t1 f2).elim
      · obtain ⟨_, _, _, _, _, _, _, a1, _⟩ := f1; exact (tag_ne12_rt (hdet _ _ _ a2 a1)).elim
      · obtain ⟨_, i1, hi1, _, _, _, _, a1, _⟩ := f1
        obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp (hdet _ _ _ a1 a2)
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨i1', hi1'⟩ := index_cases hi1
        exact (hn2 (hi1' ▸ zfNat_mem_iff.mpr (by omega))).elim
      · exact (hTL_FL t2 f1).elim
    · exact (hG_sn1 ht2.1 (hL_TL ht2) hm2 (he ▸ hg1)).elim
    · exact (hG_sn1 hf2.1 (hL_FL hf2) h0w (he ▸ hg1)).elim
    · exact (hG_sn2 hf2.1 (hL_FL hf2) hm2 (he ▸ hg1)).elim
    · exact (hG_sn1 ht1.1 (hL_TL ht1) hm1 hg2).elim
    · obtain ⟨-, rfl⟩ := snocSeq_inj_rt ht1.1.1 ht2.1.1 hm1 hm2 he; exact hy2.symm
    · exact (hsn1_sn0_ne ht1 hf2 hm1 he).elim
    · exact (hsn1_sn2_ne ht1 hf2 hm1 hm2 he).elim
    · exact (hG_sn1 hf1.1 (hL_FL hf1) h0w hg2).elim
    · exact (hsn1_sn0_ne ht2 hf1 hm2 he.symm).elim
    · exact hy2.symm
    · exact (hsn0_sn2_ne hf1 hf2 hm2 he).elim
    · exact (hG_sn2 hf1.1 (hL_FL hf1) hm1 hg2).elim
    · exact (hsn1_sn2_ne ht2 hf1 hm2 hm1 he.symm).elim
    · exact (hsn0_sn2_ne hf2 hf1 hm1 he.symm).elim
    · have hfin₁ := hfin_sn hf1.1.1 h0w
      have hfin₂ := hfin_sn hf2.1.1 h0w
      obtain ⟨-, rfl⟩ := snocSeq_inj_rt hfin₁ hfin₂ hm1 hm2 he; exact hy2.symm
  -- Build well-founded evaluation of `C'` in any `W ⊇ V` (including `W = V`!).
  have hev_in : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], V ⊆ W →
      ∃ A' ∈ W, HasEval W (cantorRealsIn W) (zfNat n) C' A' ∧
        ∀ v ∈ tuples W (cantorRealsIn W) (zfNat n),
          v ∈ A' ↔ evalCodeOn W (l + n) C (concatTuple l n z_l v) := by
    intro W _ hVW
    have hcrW : cantorRealsIn W ∈ W := cantorRealsIn_mem
    have hTn : tuples W (cantorRealsIn W) (zfNat n) ∈ W :=
      tuples_mem _ hcrW _ (TransitiveModel.trans (M := W) omega_mem hnw)
    have hTn_p : powersetIn W (tuples W (cantorRealsIn W) (zfNat n)) ∈ W := powersetIn_mem hTn
    obtain ⟨AW, hAWm, hEvW⟩ := hasEval_cantor_lift hVW hCm
      ⟨hCsub, hdet, E, hEm, α, hαm, r, hrm, hce, hd0, rfl⟩
    obtain ⟨_, _, EW, hEWm, αW, hαWm, rW, hrWm, hceW, hd0W, hAW_eq⟩ := hEvW
    have hR_set : ZFSet.sep IsGood (dom EW) ∈ W := by
      have _ := hVW hCm
      have _ := hVW hzl_m
      have _ : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem omega_mem
      have _ : zfNat.{u} l ∈ W := TransitiveModel.trans (M := W) omega_mem hlw
      have _ : zfNat.{u} (l + n) ∈ W := TransitiveModel.trans (M := W) omega_mem hlnw
      have _ : zfNat.{u} 2 ∈ W := TransitiveModel.trans (M := W) omega_mem h2w
      exact sep_mem_of_definable (by zfdef [def_app, app_mem]) (dom_mem hEWm)
    let R := ZFSet.sep IsGood (dom EW)
    have hL1_set : ZFSet.sep (fun w ↦ ∃ s ∈ R, IsTL s ∧ ∃ m ∈ ZFSet.omega.{u}, w = snocSeq s m)
        (finSeqs ZFSet.omega.{u}) ∈ W := by
      have _ := hVW hCm; have _ := hVW hzl_m
      have _ : ZFSet.omega.{u} ∈ W := omega_mem
      have _ : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem omega_mem
      have _ : zfNat.{u} l ∈ W := TransitiveModel.trans (M := W) omega_mem hlw
      have _ : zfNat.{u} (l + n) ∈ W := TransitiveModel.trans (M := W) omega_mem hlnw
      have _ : zfNat.{u} 2 ∈ W := TransitiveModel.trans (M := W) omega_mem h2w
      exact sep_mem_of_definable (by
        have hsn : ∀ a ∈ W, ∀ b ∈ W, snocSeq a b ∈ W :=
          fun _ ha _ hb ↦ CaptureBorelStep.snocSeq_mem ha hb
        zfdef [CaptureBorelStep.def_snocSeq, hsn, def_app, app_mem])
        (finSeqs_mem_of_mem omega_mem)
    have hL2a_set : ZFSet.sep (fun w ↦ ∃ s ∈ R, IsFL s ∧ w = snocSeq s (zfNat 0))
        (finSeqs ZFSet.omega.{u}) ∈ W := by
      have _ := hVW hCm; have _ := hVW hzl_m
      have _ : ZFSet.omega.{u} ∈ W := omega_mem
      have _ : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem omega_mem
      have _ : zfNat.{u} 0 ∈ W := TransitiveModel.trans (M := W) omega_mem h0w
      have _ : zfNat.{u} l ∈ W := TransitiveModel.trans (M := W) omega_mem hlw
      have _ : zfNat.{u} (l + n) ∈ W := TransitiveModel.trans (M := W) omega_mem hlnw
      have _ : zfNat.{u} 2 ∈ W := TransitiveModel.trans (M := W) omega_mem h2w
      exact sep_mem_of_definable (by
        have hsn : ∀ a ∈ W, ∀ b ∈ W, snocSeq a b ∈ W :=
          fun _ ha _ hb ↦ CaptureBorelStep.snocSeq_mem ha hb
        zfdef [CaptureBorelStep.def_snocSeq, hsn, def_app, app_mem])
        (finSeqs_mem_of_mem omega_mem)
    have hL2b_set : ZFSet.sep
        (fun w ↦ ∃ s ∈ R, IsFL s ∧ ∃ m ∈ ZFSet.omega.{u},
          w = snocSeq (snocSeq s (zfNat 0)) m) (finSeqs ZFSet.omega.{u}) ∈ W := by
      have _ := hVW hCm; have _ := hVW hzl_m
      have _ : ZFSet.omega.{u} ∈ W := omega_mem
      have _ : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem omega_mem
      have _ : zfNat.{u} 0 ∈ W := TransitiveModel.trans (M := W) omega_mem h0w
      have _ : zfNat.{u} l ∈ W := TransitiveModel.trans (M := W) omega_mem hlw
      have _ : zfNat.{u} (l + n) ∈ W := TransitiveModel.trans (M := W) omega_mem hlnw
      have _ : zfNat.{u} 2 ∈ W := TransitiveModel.trans (M := W) omega_mem h2w
      exact sep_mem_of_definable (by
        have hsn : ∀ a ∈ W, ∀ b ∈ W, snocSeq a b ∈ W :=
          fun _ ha _ hb ↦ CaptureBorelStep.snocSeq_mem ha hb
        zfdef [CaptureBorelStep.def_snocSeq, hsn, def_app, app_mem])
        (finSeqs_mem_of_mem omega_mem)
    let L1 := ZFSet.sep (fun w ↦ ∃ s ∈ R, IsTL s ∧ ∃ m ∈ ZFSet.omega.{u}, w = snocSeq s m)
      (finSeqs ZFSet.omega.{u})
    let L2a := ZFSet.sep (fun w ↦ ∃ s ∈ R, IsFL s ∧ w = snocSeq s (zfNat 0))
      (finSeqs ZFSet.omega.{u})
    let L2b := ZFSet.sep
      (fun w ↦ ∃ s ∈ R, IsFL s ∧ ∃ m ∈ ZFSet.omega.{u},
        w = snocSeq (snocSeq s (zfNat 0)) m) (finSeqs ZFSet.omega.{u})
    let D := R ∪ L1 ∪ L2a ∪ L2b
    have hDm : D ∈ W := union_mem (union_mem (union_mem hR_set hL1_set) hL2a_set) hL2b_set
    have h0R : (∅ : ZFSet.{u}) ∈ R := ZFSet.mem_sep.mpr ⟨hd0W,
      ⟨mem_finSeqs.mpr ⟨zfNat 0, h0w, ZFSet.empty_subset _, fun _ h ↦ by simp [zfNat] at h⟩,
       fun ⟨t, _, hts, hne, _⟩ ↦ hne (ZFSet.ext fun w ↦
         ⟨fun h ↦ hts h, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩)⟩⟩
    have h0D : (∅ : ZFSet.{u}) ∈ D :=
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl h0R)))))
    -- Ranks: `0` on `L1 ∪ L2b`, `1` on `L2a`, `ordAdd (zfNat 2) (apply rW w)` on `R`.
    let α' := ordAdd (zfNat 2) αW
    have h2_ord : (zfNat.{u} 2).IsOrdinal := isOrdinal_zfNat 2
    have hα'_ord : α'.IsOrdinal := isOrdinal_ordAdd h2_ord hceW.ord
    have hα'm : α' ∈ W := ordAdd_mem (TransitiveModel.trans (M := W) omega_mem h2w) hαWm
    have hr_shift : ∀ β, β ∈ αW → ordAdd (zfNat 2) β ∈ α' ∧
        (∀ γ ∈ β, ordAdd (zfNat 2) γ ∈ ordAdd (zfNat 2) β) ∧
        zfNat 0 ∈ ordAdd (zfNat 2) β ∧
        zfNat 1 ∈ ordAdd (zfNat 2) β := by
      have hlt_add : ∀ {x y : ZFSet.{u}}, x.IsOrdinal → y.IsOrdinal → x ∈ y →
          ordAdd (zfNat 2) x ∈ ordAdd (zfNat 2) y := by
        intro x y hx hy hxy
        rw [ordAdd_eq_toZFSet h2_ord hx, ordAdd_eq_toZFSet h2_ord hy]
        have hlt : x.rank < y.rank :=
          Ordinal.toZFSet_mem_toZFSet_iff.mp (by rwa [hx.toZFSet_rank_eq, hy.toZFSet_rank_eq])
        exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (add_lt_add_right hlt _)
      have hmem_add : ∀ {k : ℕ} {β : ZFSet.{u}}, k < 2 → β.IsOrdinal →
          zfNat.{u} k ∈ ordAdd (zfNat 2) β := by
        intro k β hk hβ
        rw [ordAdd_eq_toZFSet h2_ord hβ, zfNat_eq_toZFSet, zfNat_eq_toZFSet, Ordinal.rank_toZFSet]
        exact Ordinal.toZFSet_mem_toZFSet_iff.mpr
          (lt_of_lt_of_le (Nat.cast_lt.mpr hk)
            (by simpa only [Ordinal.bot_eq_zero, add_zero, Nat.cast_ofNat] using
              add_le_add_right (bot_le : (0 : Ordinal.{u}) ≤ β.rank) (2 : Ordinal.{u})))
      intro β hβ
      have hβ_o : β.IsOrdinal := hceW.ord.mem hβ
      exact ⟨hlt_add hβ_o hceW.ord hβ,
        fun γ hγ ↦ hlt_add (hβ_o.mem hγ) hβ_o hγ,
        hmem_add (by omega) hβ_o, hmem_add (by omega) hβ_o⟩
    open Classical in
    let rkVal (w : ZFSet.{u}) : ZFSet.{u} :=
      if w ∈ R then ordAdd (zfNat 2) (apply rW w)
      else if w ∈ L2a then zfNat 1
      else zfNat 0
    have hr_def : Definable2 W fun w γ ↦ γ = rkVal w := by
      have _ := hR_set; have _ := hL2a_set; have _ := hrWm
      have _ : zfNat.{u} 0 ∈ W := TransitiveModel.trans (M := W) omega_mem h0w
      have _ : zfNat.{u} 1 ∈ W := TransitiveModel.trans (M := W) omega_mem h1w
      have _ : zfNat.{u} 2 ∈ W := TransitiveModel.trans (M := W) omega_mem h2w
      have h : Definable2 W fun w γ ↦
          (w ∈ R ∧ ∃ β ∈ W, β = apply rW w ∧ γ = ordAdd (zfNat 2) β) ∨
          (w ∉ R ∧ w ∈ L2a ∧ γ = zfNat 1) ∨
          (w ∉ R ∧ w ∉ L2a ∧ γ = zfNat 0) := by
        zfdef [def_app, app_mem, definable3_ordAdd]
      exact h.of_iff fun ρ _ ↦ by
        unfold rkVal
        by_cases hR : ρ 0 ∈ R
        · simp only [hR, ite_true, true_and, not_true_eq_false, false_and, or_false]
          exact ⟨fun ⟨_, _, he, hγ⟩ ↦ he ▸ hγ,
            fun hγ ↦ ⟨apply rW (ρ 0), apply_mem hrWm (TransitiveModel.trans hDm (by
              exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl
                (ZFSet.mem_union.mpr (.inl hR))))))), rfl, hγ⟩⟩
        · by_cases hL : ρ 0 ∈ L2a <;> simp [hR, hL]
    obtain ⟨r', hr'm, hr'f, hr'r⟩ := exists_selector_of_definable hDm hα'm hr_def fun w hw ↦ by
      refine ⟨rkVal w, ?_, rfl⟩
      rcases ZFSet.mem_union.mp hw with h12 | h2b
      · rcases ZFSet.mem_union.mp h12 with hR1 | h2a
        · rcases ZFSet.mem_union.mp hR1 with hR | h1
          · unfold rkVal; rw [ite_eq_left hR]
            exact (hr_shift _ (hceW.rank_mem w (ZFSet.mem_sep.mp hR).1)).1
          · obtain ⟨_, s, hsR, ht, m, hm, rfl⟩ := ZFSet.mem_sep.mp h1
            have hnR : snocSeq s m ∉ R := fun h ↦ hG_sn1 ht.1 (hL_TL ht) hm (ZFSet.mem_sep.mp h).2
            have hnL : snocSeq s m ∉ L2a := fun h ↦ by
              obtain ⟨_, s', _, hf', he⟩ := ZFSet.mem_sep.mp h
              exact hsn1_sn0_ne ht hf' hm he
            unfold rkVal; simp only [hnR, hnL, ite_false]
            exact hα'_ord.isTransitive _ (hr_shift _ (hceW.rank_mem ∅ hd0W)).1
              (hr_shift _ (hceW.rank_mem ∅ hd0W)).2.2.1
        · obtain ⟨_, s, hsR, hf, rfl⟩ := ZFSet.mem_sep.mp h2a
          have hnR : snocSeq s (zfNat 0) ∉ R :=
            fun h ↦ hG_sn1 hf.1 (hL_FL hf) h0w (ZFSet.mem_sep.mp h).2
          unfold rkVal; simp only [hnR, ite_false, h2a, ite_true]
          exact hα'_ord.isTransitive _ (hr_shift _ (hceW.rank_mem ∅ hd0W)).1
            (hr_shift _ (hceW.rank_mem ∅ hd0W)).2.2.2
      · obtain ⟨_, s, hsR, hf, m, hm, rfl⟩ := ZFSet.mem_sep.mp h2b
        have hnR : snocSeq (snocSeq s (zfNat 0)) m ∉ R :=
          fun h ↦ hG_sn2 hf.1 (hL_FL hf) hm (ZFSet.mem_sep.mp h).2
        have hnL : snocSeq (snocSeq s (zfNat 0)) m ∉ L2a := fun h ↦ by
          obtain ⟨_, s', _, hf', he⟩ := ZFSet.mem_sep.mp h
          exact hsn0_sn2_ne hf' hf hm he.symm
        unfold rkVal; simp only [hnR, hnL, ite_false]
        exact hα'_ord.isTransitive _ (hr_shift _ (hceW.rank_mem ∅ hd0W)).1
          (hr_shift _ (hceW.rank_mem ∅ hd0W)).2.2.1
    -- Define `E' : D → P(tuples W (2^ω) n)` pulling back `EW` along `concatTuple l n z_l`.
    have hE'_def : Definable2 W fun w B ↦
        (w ∈ R ∧ ∀ v ∈ W, v ∈ B ↔
          v ∈ tuples W (cantorRealsIn W) (zfNat n) ∧ concatTuple l n z_l v ∈ apply EW w) ∨
        (w ∉ R ∧ w ∈ L2a ∧ B = tuples W (cantorRealsIn W) (zfNat n)) ∨
        (w ∉ R ∧ w ∉ L2a ∧
          ((∃ s ∈ R, IsTL s ∧ w = snocSeq s (zfNat 0) ∧
              B = cylSet W (cantorRealsIn W) (zfNat n) (zfNat 0) (zfNat 0) (zfNat 0)) ∨
           (∃ s ∈ R, IsTL s ∧ ∃ m ∈ ZFSet.omega.{u}, m ≠ zfNat 0 ∧ w = snocSeq s m ∧
              B = cylSet W (cantorRealsIn W) (zfNat n) (zfNat 0) (zfNat 0) (zfNat 1)) ∨
           (∃ s ∈ R, IsFL s ∧ w = snocSeq (snocSeq s (zfNat 0)) (zfNat 0) ∧
              B = cylSet W (cantorRealsIn W) (zfNat n) (zfNat 0) (zfNat 0) (zfNat 0)) ∨
           (∃ s ∈ R, IsFL s ∧ ∃ m ∈ ZFSet.omega.{u}, m ≠ zfNat 0 ∧
              w = snocSeq (snocSeq s (zfNat 0)) m ∧
              B = cylSet W (cantorRealsIn W) (zfNat n) (zfNat 0) (zfNat 0) (zfNat 1)))) := by
      have hzlW : z_l ∈ W := hVW hzl_m
      have _ := hVW hCm
      have _ := hR_set; have _ := hL2a_set; have _ := hEWm; have _ := hTn
      have _ : zfNat.{u} 0 ∈ W := TransitiveModel.trans (M := W) omega_mem h0w
      have _ : zfNat.{u} 1 ∈ W := TransitiveModel.trans (M := W) omega_mem h1w
      have _ : zfNat.{u} 2 ∈ W := TransitiveModel.trans (M := W) omega_mem h2w
      have _ : zfNat.{u} l ∈ W := TransitiveModel.trans (M := W) omega_mem hlw
      have _ : zfNat.{u} (l + n) ∈ W := TransitiveModel.trans (M := W) omega_mem hlnw
      have _ : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem omega_mem
      have hcyl0 : cylSet W (cantorRealsIn W) (zfNat n) (zfNat 0) (zfNat 0) (zfNat 0) ∈ W :=
        sep_mem_of_definable (by zfdef [def_app, app_mem]) hTn
      have hcyl1 : cylSet W (cantorRealsIn W) (zfNat n) (zfNat 0) (zfNat 0) (zfNat 1) ∈ W :=
        sep_mem_of_definable (by zfdef [def_app, app_mem]) hTn
      have hdef_cc : Definable2 W fun v u ↦
          v ∈ tuples W (cantorRealsIn W) (zfNat n) ∧ u = concatTuple l n z_l v := by
        have hTln : tuples W (cantorRealsIn W) (zfNat (l + n)) ∈ W :=
          tuples_mem _ hcrW _ (TransitiveModel.trans (M := W) omega_mem hlnw)
        have hsh : shiftNat.{u} l n ∈ W := shiftNat_mem W l n
        have _ : ZFSet.omega.{u} ∈ W := omega_mem
        have _ : zfNat.{u} n ∈ W := TransitiveModel.trans (M := W) omega_mem hnw
        have h : Definable2 W fun v u ↦
            v ∈ tuples W (cantorRealsIn W) (zfNat n) ∧
            u ∈ tuples W (cantorRealsIn W) (zfNat (l + n)) ∧
            (∀ i ∈ zfNat l, apply u i = apply z_l i) ∧
            (∀ i ∈ zfNat n, ∀ i' ∈ zfNat (l + n),
              ZFSet.pair i i' ∈ shiftNat l n → apply u i' = apply v i) := by
          zfdef [def_app, app_mem]
        exact h.of_iff fun ρ _ ↦ and_congr_right fun hv ↦ by
          have hc := concatTuple_mem_cantor (cantor_tuples_sub hVW l hzl) hv
          constructor
          · rintro ⟨hu, h1, h2⟩
            exact func_ext ((mem_tuples hcrW hlnw).mp hu)
              ((mem_tuples hcrW hlnw).mp hc) fun i hi ↦ by
              obtain ⟨j, rfl⟩ := index_cases hi
              by_cases hj : j.val < l
              · rw [h1 _ (zfNat_mem_iff.mpr hj), apply_concatTuple_lt' hj]
              · have he : j.val = l + (j.val - l) := by omega
                rw [h2 _ (zfNat_mem_iff.mpr (by omega)) _ hi
                    (mem_shiftNat.mpr ⟨j.val - l, by omega, rfl, congrArg zfNat he⟩),
                  show zfNat.{u} j.val = zfNat (l + (j.val - l)) from congrArg zfNat he,
                  apply_concatTuple_add' (by omega)]
          · intro hρ1
            rw [hρ1]
            refine ⟨hc, fun i hi ↦ ?_, fun i hi i' _ hsh ↦ ?_⟩
            · obtain ⟨j, rfl⟩ := index_cases hi; exact apply_concatTuple_lt' j.isLt
            · obtain ⟨j, hjn, rfl, rfl⟩ := mem_shiftNat.mp hsh
              exact apply_concatTuple_add' hjn
      have hsn : ∀ a ∈ W, ∀ b ∈ W, snocSeq a b ∈ W :=
        fun _ ha _ hb ↦ CaptureBorelStep.snocSeq_mem ha hb
      have hdef_R : Definable2 W fun w B ↦ w ∈ R ∧ ∀ v ∈ W, v ∈ B ↔
          v ∈ tuples W (cantorRealsIn W) (zfNat n) ∧
          ∃ u ∈ W, (v ∈ tuples W (cantorRealsIn W) (zfNat n) ∧ u = concatTuple l n z_l v) ∧
            u ∈ apply EW w := by zfdef [hdef_cc, def_app, app_mem]
      have hdef_R' : Definable2 W fun w B ↦ w ∈ R ∧ ∀ v ∈ W, v ∈ B ↔
          v ∈ tuples W (cantorRealsIn W) (zfNat n) ∧ concatTuple l n z_l v ∈ apply EW w :=
        hdef_R.of_iff fun _ _ ↦ and_congr_right fun _ ↦ forall₂_congr fun v _ ↦
          iff_congr Iff.rfl (and_congr_right fun hv ↦
            ⟨fun ⟨_, _, ⟨_, he⟩, hm⟩ ↦ he ▸ hm,
             fun hm ↦ ⟨concatTuple l n z_l v,
               TransitiveModel.trans (tuples_mem _ hcrW _
                 (TransitiveModel.trans (M := W) omega_mem hlnw))
                 (concatTuple_mem_cantor (cantor_tuples_sub hVW l hzl) hv), ⟨hv, rfl⟩, hm⟩⟩)
      zfdef [hdef_R', CaptureBorelStep.def_snocSeq, hsn, def_app, app_mem]
    have hcyl0 : cylSet W (cantorRealsIn W) (zfNat n) (zfNat 0) (zfNat 0) (zfNat 0) ∈ W :=
      sep_mem_of_definable (by
        have _ : zfNat.{u} 0 ∈ W := TransitiveModel.trans (M := W) omega_mem h0w
        zfdef [def_app, app_mem]) hTn
    have hcyl1 : cylSet W (cantorRealsIn W) (zfNat n) (zfNat 0) (zfNat 0) (zfNat 1) ∈ W :=
      sep_mem_of_definable (by
        have _ : zfNat.{u} 0 ∈ W := TransitiveModel.trans (M := W) omega_mem h0w
        have _ : zfNat.{u} 1 ∈ W := TransitiveModel.trans (M := W) omega_mem h1w
        zfdef [def_app, app_mem]) hTn
    obtain ⟨E', hE'm, hE'f, hE'r⟩ := exists_selector_of_definable hDm hTn_p hE'_def fun w hw ↦ by
      rcases ZFSet.mem_union.mp hw with h12 | h2b
      · rcases ZFSet.mem_union.mp h12 with hR1 | h2a
        · rcases ZFSet.mem_union.mp hR1 with hR | h1
          · have hBm : ZFSet.sep (fun v ↦ concatTuple l n z_l v ∈ apply EW w)
                (tuples W (cantorRealsIn W) (zfNat n)) ∈ W := by
              have hTln : tuples W (cantorRealsIn W) (zfNat (l + n)) ∈ W :=
                tuples_mem _ hcrW _ (TransitiveModel.trans (M := W) omega_mem hlnw)
              have hsh : shiftNat.{u} l n ∈ W := shiftNat_mem W l n
              have hzlW : z_l ∈ W := hVW hzl_m
              have _ := apply_mem hEWm (TransitiveModel.trans hR_set hR)
              have _ : zfNat.{u} l ∈ W := TransitiveModel.trans (M := W) omega_mem hlw
              have _ : zfNat.{u} n ∈ W := TransitiveModel.trans (M := W) omega_mem hnw
              have _ : zfNat.{u} (l + n) ∈ W := TransitiveModel.trans (M := W) omega_mem hlnw
              have hdef_v : Definable1 W fun v ↦
                  ∃ u ∈ tuples W (cantorRealsIn W) (zfNat (l + n)),
                    (∀ i ∈ zfNat l, apply u i = apply z_l i) ∧
                    (∀ i ∈ zfNat n, ∀ i' ∈ zfNat (l + n),
                      ZFSet.pair i i' ∈ shiftNat l n → apply u i' = apply v i) ∧
                    u ∈ apply EW w := by zfdef [def_app, app_mem]
              have heq : ZFSet.sep (fun v ↦ concatTuple l n z_l v ∈ apply EW w)
                    (tuples W (cantorRealsIn W) (zfNat n)) =
                  ZFSet.sep (fun v ↦ ∃ u ∈ tuples W (cantorRealsIn W) (zfNat (l + n)),
                    (∀ i ∈ zfNat l, apply u i = apply z_l i) ∧
                    (∀ i ∈ zfNat n, ∀ i' ∈ zfNat (l + n),
                      ZFSet.pair i i' ∈ shiftNat l n → apply u i' = apply v i) ∧
                    u ∈ apply EW w) (tuples W (cantorRealsIn W) (zfNat n)) := by
                ext v; simp only [ZFSet.mem_sep]
                refine and_congr_right fun hv ↦ ?_
                have hc := concatTuple_mem_cantor (cantor_tuples_sub hVW l hzl) hv
                exact ⟨fun hm ↦ ⟨_, hc,
                    fun i hi ↦ by
                      obtain ⟨j, rfl⟩ := index_cases hi; exact apply_concatTuple_lt' j.isLt,
                    fun i _ i' _ hs ↦ by
                      obtain ⟨j, hjn, rfl, rfl⟩ := mem_shiftNat.mp hs
                      exact apply_concatTuple_add' hjn,
                    hm⟩,
                  fun ⟨u, hu, h1, h2, hm⟩ ↦ by
                    have hue := func_ext ((mem_tuples hcrW hlnw).mp hu)
                      ((mem_tuples hcrW hlnw).mp hc) fun i hi ↦ by
                        obtain ⟨j, rfl⟩ := index_cases hi
                        by_cases hj : j.val < l
                        · rw [h1 _ (zfNat_mem_iff.mpr hj), apply_concatTuple_lt' hj]
                        · have he : j.val = l + (j.val - l) := by omega
                          rw [h2 _ (zfNat_mem_iff.mpr (by omega)) _ hi
                              (mem_shiftNat.mpr ⟨j.val - l, by omega, rfl, congrArg zfNat he⟩),
                            show zfNat.{u} j.val = zfNat (l + (j.val - l)) from congrArg zfNat he,
                            apply_concatTuple_add' (by omega)]
                    exact hue ▸ hm⟩
              rw [heq]; exact sep_mem_of_definable hdef_v hTn
            exact ⟨_, (mem_powersetIn hTn).mpr ⟨hBm, ZFSet.sep_subset⟩,
              .inl ⟨hR, fun _ _ ↦ ZFSet.mem_sep⟩⟩
          · obtain ⟨_, s, hsR, ht, m, hm, rfl⟩ := ZFSet.mem_sep.mp h1
            have hnR : snocSeq s m ∉ R := fun h ↦ hG_sn1 ht.1 (hL_TL ht) hm (ZFSet.mem_sep.mp h).2
            have hnL : snocSeq s m ∉ L2a := fun h ↦ by
              obtain ⟨_, s', _, hf', he⟩ := ZFSet.mem_sep.mp h
              exact hsn1_sn0_ne ht hf' hm he
            by_cases hm0 : m = zfNat 0
            · exact ⟨_, (mem_powersetIn hTn).mpr ⟨hcyl0, ZFSet.sep_subset⟩,
                .inr (.inr ⟨hnR, hnL, .inl ⟨s, hsR, ht, hm0 ▸ rfl, rfl⟩⟩)⟩
            · exact ⟨_, (mem_powersetIn hTn).mpr ⟨hcyl1, ZFSet.sep_subset⟩,
                .inr (.inr ⟨hnR, hnL, .inr (.inl ⟨s, hsR, ht, m, hm, hm0, rfl, rfl⟩)⟩)⟩
        · obtain ⟨_, s, hsR, hf, rfl⟩ := ZFSet.mem_sep.mp h2a
          have hnR : snocSeq s (zfNat 0) ∉ R :=
            fun h ↦ hG_sn1 hf.1 (hL_FL hf) h0w (ZFSet.mem_sep.mp h).2
          exact ⟨_, (mem_powersetIn hTn).mpr ⟨hTn, fun _ h ↦ h⟩,
            .inr (.inl ⟨hnR, h2a, rfl⟩)⟩
      · obtain ⟨_, s, hsR, hf, m, hm, rfl⟩ := ZFSet.mem_sep.mp h2b
        have hnR : snocSeq (snocSeq s (zfNat 0)) m ∉ R :=
          fun h ↦ hG_sn2 hf.1 (hL_FL hf) hm (ZFSet.mem_sep.mp h).2
        have hnL : snocSeq (snocSeq s (zfNat 0)) m ∉ L2a := fun h ↦ by
          obtain ⟨_, s', _, hf', he⟩ := ZFSet.mem_sep.mp h
          exact hsn0_sn2_ne hf' hf hm he.symm
        by_cases hm0 : m = zfNat 0
        · exact ⟨_, (mem_powersetIn hTn).mpr ⟨hcyl0, ZFSet.sep_subset⟩,
            .inr (.inr ⟨hnR, hnL, .inr (.inr (.inl ⟨s, hsR, hf, hm0 ▸ rfl, rfl⟩))⟩)⟩
        · exact ⟨_, (mem_powersetIn hTn).mpr ⟨hcyl1, ZFSet.sep_subset⟩,
            .inr (.inr ⟨hnR, hnL, .inr (.inr (.inr ⟨s, hsR, hf, m, hm, hm0, rfl, rfl⟩))⟩)⟩
    have hE'_R : ∀ s ∈ R, apply E' s =
        ZFSet.sep (fun v ↦ concatTuple l n z_l v ∈ apply EW s)
          (tuples W (cantorRealsIn W) (zfNat n)) := fun s hs ↦ by
      rcases hE'r s (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl
          (ZFSet.mem_union.mpr (.inl hs)))))) with ⟨_, hall⟩ | ⟨hn, _⟩ | ⟨hn, _⟩
      · have hAm := TransitiveModel.trans hTn_p (apply_mem_codomain hE'f
          (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl hs)))))))
        exact ZFSet.ext fun v ↦ by
          by_cases hv : v ∈ W
          · exact ⟨fun h ↦ ZFSet.mem_sep.mpr ((hall v hv).mp h),
              fun h ↦ (hall v hv).mpr (ZFSet.mem_sep.mp h)⟩
          · exact ⟨fun h1 ↦ (hv (TransitiveModel.trans hAm h1)).elim,
              fun h1 ↦ (hv (TransitiveModel.trans hTn (ZFSet.mem_sep.mp h1).1)).elim⟩
      · exact (hn hs).elim
      · exact (hn hs).elim
    have hdomE' : dom E' = D := dom_eq_of_isFunc hE'f
    have hdom_r' : dom r' = D := dom_eq_of_isFunc hr'f
    have hce' : IsCodeEval W (cantorRealsIn W) (zfNat n) C' E' α' r' := by
      refine ⟨hα'_ord, isFunction_of_isFunc hE'f, isFunction_of_isFunc hr'f,
        hdom_r'.trans hdomE'.symm, fun w hw ↦ apply_mem_codomain hr'f (hdomE' ▸ hw),
        fun w hw ↦ ?_⟩
      have hwD : w ∈ D := hdomE' ▸ hw
      rcases ZFSet.mem_union.mp hwD with h12 | h2b
      · rcases ZFSet.mem_union.mp h12 with hR1 | h2a
        · rcases ZFSet.mem_union.mp hR1 with hR | h1
          · obtain ⟨hsE, hgs⟩ := ZFSet.mem_sep.mp hR
            rcases hceW.node w hsE with ⟨i, hi, j, hj, b, hb, hCs, hEs⟩ |
                ⟨hCs, hsn, hr, hEs⟩ | ⟨hCs, hsn, hEs⟩
            · by_cases hil : i ∈ zfNat l
              · have hbit : apply (apply z_l i) j = b ∨ apply (apply z_l i) j ≠ b := Classical.em _
                rcases hbit with heq | hne
                · have htl : IsTL w := ⟨hgs, i, hil, j, hj, b, hb, hCs, heq⟩
                  have hCW : ZFSet.pair w (zfNat 1) ∈ C' :=
                    hmem_C'.mpr ⟨hlbl_mem hgs.1 h1l,
                      .inl ⟨w, hgs.1, hgs, .inr (.inr (.inr (.inl ⟨htl, rfl⟩)))⟩⟩
                  have hsn_mem : ∀ m ∈ ZFSet.omega.{u}, snocSeq w m ∈ D := fun m hm ↦
                    ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr
                      (.inr (ZFSet.mem_sep.mpr ⟨hfin_sn hgs.1 hm, w, hR, htl, m, hm, rfl⟩))))))
                  have hsn_rk : ∀ m ∈ ZFSet.omega.{u}, apply r' (snocSeq w m) ∈ apply r' w := by
                    intro m hm
                    have hnR : snocSeq w m ∉ R :=
                      fun h ↦ hG_sn1 hgs (hL_TL htl) hm (ZFSet.mem_sep.mp h).2
                    have hnL : snocSeq w m ∉ L2a := fun h ↦ by
                      obtain ⟨_, s', _, hf', he⟩ := ZFSet.mem_sep.mp h
                      exact hsn1_sn0_ne htl hf' hm he
                    rw [hr'r _ (hsn_mem m hm), hr'r w hwD]
                    unfold rkVal; simp only [hnR, hnL, ite_false, hR, ite_true]
                    exact (hr_shift _ (hceW.rank_mem w hsE)).2.2.1
                  refine .inr (.inr ⟨hCW, fun m hm ↦ ⟨hdomE'.symm ▸ hsn_mem m hm, hsn_rk m hm⟩, ?_⟩)
                  rw [hE'_R w hR, hEs]
                  ext v; simp only [ZFSet.mem_sep]
                  refine and_congr_right fun hv ↦ ?_
                  have hcc : concatTuple l n z_l v ∈ cylSet W (cantorRealsIn W) (zfNat (l + n))
                      i j b := by
                    refine ZFSet.mem_sep.mpr
                      ⟨concatTuple_mem_cantor (cantor_tuples_sub hVW l hzl) hv, ?_⟩
                    obtain ⟨j₀, rfl⟩ := index_cases hil
                    rw [apply_concatTuple_lt' j₀.isLt]; exact heq
                  refine ⟨fun _ ↦ ?_, fun _ ↦ hcc⟩
                  have hv0f := (mem_cantorRealsIn.mp
                    (apply_mem_codomain ((mem_tuples hcrW hnw).mp hv) h0n_m)).2
                  rcases mem_zf2_iff_rt.mp (apply_mem_codomain hv0f h0w) with h0 | h1
                  · refine ⟨zfNat 0, h0w, ?_⟩
                    have hnR : snocSeq w (zfNat 0) ∉ R :=
                      fun h ↦ hG_sn1 hgs (hL_TL htl) h0w (ZFSet.mem_sep.mp h).2
                    have hnL : snocSeq w (zfNat 0) ∉ L2a := fun h ↦ by
                      obtain ⟨_, s', _, hf', he⟩ := ZFSet.mem_sep.mp h
                      exact hsn1_sn0_ne htl hf' h0w he
                    rcases hE'r _ (hsn_mem _ h0w) with ⟨h, _⟩ | ⟨_, h, _⟩ | ⟨_, _, h⟩
                    · exact (hnR h).elim
                    · exact (hnL h).elim
                    · rcases h with ⟨_, _, _, _, hB⟩ | ⟨s', hs', _, m', hm', hne', he', _⟩ |
                          ⟨s', _, hf', he', _⟩ | ⟨s', _, hf', m', hm', _, he', _⟩
                      · rw [hB]; exact ZFSet.mem_sep.mpr ⟨hv, h0⟩
                      · obtain ⟨_, he0⟩ := snocSeq_inj_rt hgs.1 (ZFSet.mem_sep.mp hs').2.1
                          h0w hm' he'
                        exact (hne' he0.symm).elim
                      · exact (hsn1_sn2_ne htl hf' h0w h0w he').elim
                      · exact (hsn1_sn2_ne htl hf' h0w hm' he').elim
                  · refine ⟨zfNat 1, h1w, ?_⟩
                    have hnR : snocSeq w (zfNat 1) ∉ R :=
                      fun h ↦ hG_sn1 hgs (hL_TL htl) h1w (ZFSet.mem_sep.mp h).2
                    have hnL : snocSeq w (zfNat 1) ∉ L2a := fun h ↦ by
                      obtain ⟨_, s', _, hf', he⟩ := ZFSet.mem_sep.mp h
                      exact hsn1_sn0_ne htl hf' h1w he
                    rcases hE'r _ (hsn_mem _ h1w) with ⟨h, _⟩ | ⟨_, h, _⟩ | ⟨_, _, h⟩
                    · exact (hnR h).elim
                    · exact (hnL h).elim
                    · rcases h with ⟨s', hs', _, he', _⟩ | ⟨_, _, _, _, _, _, _, hB⟩ |
                          ⟨s', _, hf', he', _⟩ | ⟨s', _, hf', m', hm', _, he', _⟩
                      · obtain ⟨_, he0⟩ := snocSeq_inj_rt hgs.1 (ZFSet.mem_sep.mp hs').2.1
                          h1w h0w he'
                        exact (tag_ne01_rt he0.symm).elim
                      · rw [hB]; exact ZFSet.mem_sep.mpr ⟨hv, h1⟩
                      · exact (hsn1_sn2_ne htl hf' h1w h0w he').elim
                      · exact (hsn1_sn2_ne htl hf' h1w hm' he').elim
                · have hfl : IsFL w := ⟨hgs, i, hil, j, hj, b, hb, hCs, hne⟩
                  have hCW : ZFSet.pair w (zfNat 0) ∈ C' :=
                    hmem_C'.mpr ⟨hlbl_mem hgs.1 h0l,
                      .inl ⟨w, hgs.1, hgs, .inr (.inr (.inr (.inr ⟨hfl, rfl⟩)))⟩⟩
                  have hsn_mem : snocSeq w (zfNat 0) ∈ D :=
                    ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr
                      (ZFSet.mem_sep.mpr ⟨hfin_sn hgs.1 h0w, w, hR, hfl, rfl⟩))))
                  have hnR : snocSeq w (zfNat 0) ∉ R :=
                    fun h ↦ hG_sn1 hgs (hL_FL hfl) h0w (ZFSet.mem_sep.mp h).2
                  have hL2 : snocSeq w (zfNat 0) ∈ L2a :=
                    ZFSet.mem_sep.mpr ⟨hfin_sn hgs.1 h0w, w, hR, hfl, rfl⟩
                  have hsn_rk : apply r' (snocSeq w (zfNat 0)) ∈ apply r' w := by
                    rw [hr'r _ hsn_mem, hr'r w hwD]
                    unfold rkVal; simp only [hnR, ite_false, hL2, ite_true, hR]
                    exact (hr_shift _ (hceW.rank_mem w hsE)).2.2.2
                  refine .inr (.inl ⟨hCW, hdomE'.symm ▸ hsn_mem, hsn_rk, ?_⟩)
                  have hE_sn : apply E' (snocSeq w (zfNat 0)) =
                      tuples W (cantorRealsIn W) (zfNat n) := by
                    rcases hE'r _ hsn_mem with ⟨h, _⟩ | ⟨_, _, h⟩ | ⟨_, h, _⟩
                    · exact (hnR h).elim
                    · exact h
                    · exact (h hL2).elim
                  rw [hE'_R w hR, hE_sn, hEs]
                  ext v; simp only [ZFSet.mem_sep, CaptureTraces.mem_neg]
                  refine ⟨fun ⟨hv, hc⟩ ↦ ⟨hv, fun _ ↦ ?_⟩, fun ⟨hv, hno⟩ ↦ (hno hv).elim⟩
                  obtain ⟨j₀, rfl⟩ := index_cases hil
                  have := (ZFSet.mem_sep.mp hc).2
                  rw [apply_concatTuple_lt' j₀.isLt] at this
                  exact (hne this).elim
              · have hCW : ZFSet.pair w (ZFSet.pair (zfNat 2)
                    (ZFSet.pair (subNat l n i) (ZFSet.pair j b))) ∈ C' :=
                  hmem_C'.mpr ⟨hlbl_mem hgs.1 (h2l (subNat_mem hi hil) hj hb),
                    .inl ⟨w, hgs.1, hgs, .inr (.inr (.inl
                      ⟨i, hi, hil, j, hj, b, hb, hCs, rfl⟩))⟩⟩
                refine .inl ⟨subNat l n i, subNat_mem hi hil, j, hj, b, hb, hCW, ?_⟩
                rw [hE'_R w hR, hEs]
                ext v; simp only [cylSet, ZFSet.mem_sep]
                refine and_congr_right fun hv ↦ ?_
                have hcc := concatTuple_mem_cantor (cantor_tuples_sub hVW l hzl) hv
                rw [and_iff_right hcc]
                obtain ⟨m, hm⟩ := index_cases hi
                have hge : l ≤ m.val := by
                  by_contra h; exact hil (hm ▸ zfNat_mem_iff.mpr (by omega))
                have he : m.val = l + (m.val - l) := by omega
                rw [hm, he, subNat_add (by omega), apply_concatTuple_add' (by omega)]
            · have hCW : ZFSet.pair w (zfNat 0) ∈ C' :=
                hmem_C'.mpr ⟨hlbl_mem hgs.1 h0l, .inl ⟨w, hgs.1, hgs, .inl ⟨hCs, rfl⟩⟩⟩
              have hsnG : IsGood (snocSeq w (zfNat 0)) :=
                ⟨hfin_sn hgs.1 h0w, fun ⟨t, ht, hts, hne, htl⟩ ↦ by
                  have htw := sub_of_sub_snocSeq_rt ht hgs.1 h0w hts hne
                  by_cases he : t = w
                  · obtain ⟨i, _, j, _, b, _, hc⟩ := he ▸ htl
                    exact tag_ne02_rt (hdet _ _ _ hCs hc)
                  · exact hgs.2 ⟨t, ht, htw, he, htl⟩⟩
              have hsnR : snocSeq w (zfNat 0) ∈ R := ZFSet.mem_sep.mpr ⟨hsn, hsnG⟩
              have hsnD : snocSeq w (zfNat 0) ∈ D :=
                ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl
                  (ZFSet.mem_union.mpr (.inl hsnR)))))
              have hsn_rk : apply r' (snocSeq w (zfNat 0)) ∈ apply r' w := by
                rw [hr'r _ hsnD, hr'r w hwD]
                unfold rkVal; simp only [hsnR, hR, ite_true]
                exact (hr_shift _ (hceW.rank_mem w hsE)).2.1 _ hr
              refine .inr (.inl ⟨hCW, hdomE'.symm ▸ hsnD, hsn_rk, ?_⟩)
              rw [hE'_R w hR, hE'_R _ hsnR, hEs]
              ext v; simp only [ZFSet.mem_sep, CaptureTraces.mem_neg]
              refine and_congr_right fun hv ↦ ?_
              have hcc := concatTuple_mem_cantor (cantor_tuples_sub hVW l hzl) hv
              rw [and_iff_right hcc, and_iff_right hv]
            · have hCW : ZFSet.pair w (zfNat 1) ∈ C' :=
                hmem_C'.mpr ⟨hlbl_mem hgs.1 h1l,
                  .inl ⟨w, hgs.1, hgs, .inr (.inl ⟨hCs, rfl⟩)⟩⟩
              have hsnR : ∀ m ∈ ZFSet.omega.{u}, snocSeq w m ∈ R := fun m hm ↦
                ZFSet.mem_sep.mpr ⟨(hsn m hm).1, hfin_sn hgs.1 hm,
                  fun ⟨t, ht, hts, hne, htl⟩ ↦ by
                    have htw := sub_of_sub_snocSeq_rt ht hgs.1 hm hts hne
                    by_cases he : t = w
                    · obtain ⟨i, _, j, _, b, _, hc⟩ := he ▸ htl
                      exact tag_ne12_rt (hdet _ _ _ hCs hc)
                    · exact hgs.2 ⟨t, ht, htw, he, htl⟩⟩
              have hsnD : ∀ m ∈ ZFSet.omega.{u}, snocSeq w m ∈ D := fun m hm ↦
                ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl
                  (ZFSet.mem_union.mpr (.inl (hsnR m hm))))))
              have hsn_rk : ∀ m ∈ ZFSet.omega.{u}, apply r' (snocSeq w m) ∈ apply r' w := by
                intro m hm; rw [hr'r _ (hsnD m hm), hr'r w hwD]
                unfold rkVal; simp only [hsnR m hm, hR, ite_true]
                exact (hr_shift _ (hceW.rank_mem w hsE)).2.1 _ (hsn m hm).2
              refine .inr (.inr ⟨hCW, fun m hm ↦ ⟨hdomE'.symm ▸ hsnD m hm, hsn_rk m hm⟩, ?_⟩)
              rw [hE'_R w hR, hEs]
              ext v; simp only [ZFSet.mem_sep]
              refine and_congr_right fun hv ↦ ?_
              have hcc := concatTuple_mem_cantor (cantor_tuples_sub hVW l hzl) hv
              rw [and_iff_right hcc]
              refine exists_congr fun m ↦ and_congr_right fun hm ↦ ?_
              rw [hE'_R _ (hsnR m hm), ZFSet.mem_sep, and_iff_right hv]
          · obtain ⟨_, s, hsR, htl, m, hm, rfl⟩ := ZFSet.mem_sep.mp h1
            have hnR : snocSeq s m ∉ R :=
              fun h ↦ hG_sn1 htl.1 (hL_TL htl) hm (ZFSet.mem_sep.mp h).2
            have hnL : snocSeq s m ∉ L2a := fun h ↦ by
              obtain ⟨_, s', _, hf', he⟩ := ZFSet.mem_sep.mp h
              exact hsn1_sn0_ne htl hf' hm he
            by_cases hm0 : m = zfNat 0
            · subst hm0
              refine .inl ⟨zfNat 0, h0n_m, zfNat 0, h0w, zfNat 0, h0w,
                hmem_C'.mpr ⟨hlbl_mem (hfin_sn htl.1.1 h0w) (h2l h0n_m h0w h0w),
                  .inr (.inl ⟨s, htl.1.1, htl, zfNat 0, h0w, .inl ⟨rfl, rfl⟩⟩)⟩, ?_⟩
              rcases hE'r _ hwD with ⟨h, _⟩ | ⟨_, h, _⟩ | ⟨_, _, h⟩
              · exact (hnR h).elim
              · exact (hnL h).elim
              · rcases h with ⟨_, _, _, _, hB⟩ | ⟨s', hs', ht', m', hm', hne', he', _⟩ |
                    ⟨s', _, hf', he', _⟩ | ⟨s', _, hf', m', hm', _, he', _⟩
                · exact hB
                · obtain ⟨_, he0⟩ := snocSeq_inj_rt htl.1.1 (ZFSet.mem_sep.mp hs').2.1 h0w hm' he'
                  exact (hne' he0.symm).elim
                · exact (hsn1_sn2_ne htl hf' h0w h0w he').elim
                · exact (hsn1_sn2_ne htl hf' h0w hm' he').elim
            · refine .inl ⟨zfNat 0, h0n_m, zfNat 0, h0w, zfNat 1, h1w,
                hmem_C'.mpr ⟨hlbl_mem (hfin_sn htl.1.1 hm) (h2l h0n_m h0w h1w),
                  .inr (.inl ⟨s, htl.1.1, htl, m, hm, .inr ⟨hm0, rfl⟩⟩)⟩, ?_⟩
              rcases hE'r _ hwD with ⟨h, _⟩ | ⟨_, h, _⟩ | ⟨_, _, h⟩
              · exact (hnR h).elim
              · exact (hnL h).elim
              · rcases h with ⟨s', hs', ht', he', _⟩ | ⟨_, _, _, _, _, _, _, hB⟩ |
                    ⟨s', _, hf', he', _⟩ | ⟨s', _, hf', m', hm', _, he', _⟩
                · obtain ⟨_, he0⟩ := snocSeq_inj_rt htl.1.1 (ZFSet.mem_sep.mp hs').2.1 hm h0w he'
                  exact (hm0 he0).elim
                · exact hB
                · exact (hsn1_sn2_ne htl hf' hm h0w he').elim
                · exact (hsn1_sn2_ne htl hf' hm hm' he').elim
        · obtain ⟨_, s, hsR, hfl, rfl⟩ := ZFSet.mem_sep.mp h2a
          have hsn_mem : ∀ m ∈ ZFSet.omega.{u}, snocSeq (snocSeq s (zfNat 0)) m ∈ D :=
            fun m hm ↦ ZFSet.mem_union.mpr (.inr
              (ZFSet.mem_sep.mpr ⟨hfin_sn (hfin_sn hfl.1.1 h0w) hm, s, hsR, hfl, m, hm, rfl⟩))
          have hsn_rk : ∀ m ∈ ZFSet.omega.{u},
              apply r' (snocSeq (snocSeq s (zfNat 0)) m) ∈ apply r' (snocSeq s (zfNat 0)) := by
            intro m hm
            have hnR1 : snocSeq s (zfNat 0) ∉ R :=
              fun h ↦ hG_sn1 hfl.1 (hL_FL hfl) h0w (ZFSet.mem_sep.mp h).2
            have hnR2 : snocSeq (snocSeq s (zfNat 0)) m ∉ R :=
              fun h ↦ hG_sn2 hfl.1 (hL_FL hfl) hm (ZFSet.mem_sep.mp h).2
            have hnL2 : snocSeq (snocSeq s (zfNat 0)) m ∉ L2a := fun h ↦ by
              obtain ⟨_, s', _, hf', he⟩ := ZFSet.mem_sep.mp h
              exact hsn0_sn2_ne hf' hfl hm he.symm
            rw [hr'r _ (hsn_mem m hm), hr'r _ hwD]
            unfold rkVal; simp only [hnR1, hnR2, hnL2, ite_false, h2a, ite_true]
            exact zfNat_mem_iff.mpr (by omega)
          refine .inr (.inr ⟨hmem_C'.mpr ⟨hlbl_mem (hfin_sn hfl.1.1 h0w) h1l,
            .inr (.inr (.inl ⟨s, hfl.1.1, hfl, rfl⟩))⟩,
            fun m hm ↦ ⟨hdomE'.symm ▸ hsn_mem m hm, hsn_rk m hm⟩, ?_⟩)
          have hE_top : apply E' (snocSeq s (zfNat 0)) =
              tuples W (cantorRealsIn W) (zfNat n) := by
            have hnR1 : snocSeq s (zfNat 0) ∉ R :=
              fun h ↦ hG_sn1 hfl.1 (hL_FL hfl) h0w (ZFSet.mem_sep.mp h).2
            rcases hE'r _ hwD with ⟨h, _⟩ | ⟨_, _, h⟩ | ⟨_, h, _⟩
            · exact (hnR1 h).elim
            · exact h
            · exact (h h2a).elim
          rw [hE_top]; ext v; simp only [ZFSet.mem_sep]
          refine ⟨fun hv ↦ ⟨hv, ?_⟩, And.left⟩
          have hv0f := (mem_cantorRealsIn.mp
            (apply_mem_codomain ((mem_tuples hcrW hnw).mp hv) h0n_m)).2
          rcases mem_zf2_iff_rt.mp (apply_mem_codomain hv0f h0w) with h0 | h1
          · refine ⟨zfNat 0, h0w, ?_⟩
            have hnR : snocSeq (snocSeq s (zfNat 0)) (zfNat 0) ∉ R :=
              fun h ↦ hG_sn2 hfl.1 (hL_FL hfl) h0w (ZFSet.mem_sep.mp h).2
            have hnL : snocSeq (snocSeq s (zfNat 0)) (zfNat 0) ∉ L2a := fun h ↦ by
              obtain ⟨_, s', _, hf', he⟩ := ZFSet.mem_sep.mp h
              exact hsn0_sn2_ne hf' hfl h0w he.symm
            rcases hE'r _ (hsn_mem _ h0w) with ⟨h, _⟩ | ⟨_, h, _⟩ | ⟨_, _, h⟩
            · exact (hnR h).elim
            · exact (hnL h).elim
            · rcases h with ⟨s', _, ht', he', _⟩ | ⟨s', _, ht', m', hm', _, he', _⟩ |
                  ⟨_, _, _, _, hB⟩ | ⟨s', hs', _, m', hm', hne', he', _⟩
              · exact (hsn1_sn2_ne ht' hfl h0w h0w he'.symm).elim
              · exact (hsn1_sn2_ne ht' hfl hm' h0w he'.symm).elim
              · rw [hB]; exact ZFSet.mem_sep.mpr ⟨hv, h0⟩
              · obtain ⟨_, he0⟩ := snocSeq_inj_rt (hfin_sn hfl.1.1 h0w)
                  (hfin_sn (ZFSet.mem_sep.mp hs').2.1 h0w) h0w hm' he'
                exact (hne' he0.symm).elim
          · refine ⟨zfNat 1, h1w, ?_⟩
            have hnR : snocSeq (snocSeq s (zfNat 0)) (zfNat 1) ∉ R :=
              fun h ↦ hG_sn2 hfl.1 (hL_FL hfl) h1w (ZFSet.mem_sep.mp h).2
            have hnL : snocSeq (snocSeq s (zfNat 0)) (zfNat 1) ∉ L2a := fun h ↦ by
              obtain ⟨_, s', _, hf', he⟩ := ZFSet.mem_sep.mp h
              exact hsn0_sn2_ne hf' hfl h1w he.symm
            rcases hE'r _ (hsn_mem _ h1w) with ⟨h, _⟩ | ⟨_, h, _⟩ | ⟨_, _, h⟩
            · exact (hnR h).elim
            · exact (hnL h).elim
            · rcases h with ⟨s', _, ht', he', _⟩ | ⟨s', _, ht', m', hm', _, he', _⟩ |
                  ⟨s', hs', _, he', _⟩ | ⟨_, _, _, _, _, _, _, hB⟩
              · exact (hsn1_sn2_ne ht' hfl h0w h1w he'.symm).elim
              · exact (hsn1_sn2_ne ht' hfl hm' h1w he'.symm).elim
              · obtain ⟨_, he0⟩ := snocSeq_inj_rt (hfin_sn hfl.1.1 h0w)
                  (hfin_sn (ZFSet.mem_sep.mp hs').2.1 h0w) h1w h0w he'
                exact (tag_ne01_rt he0.symm).elim
              · rw [hB]; exact ZFSet.mem_sep.mpr ⟨hv, h1⟩
      · obtain ⟨_, s, hsR, hfl, m, hm, rfl⟩ := ZFSet.mem_sep.mp h2b
        have hnR : snocSeq (snocSeq s (zfNat 0)) m ∉ R :=
          fun h ↦ hG_sn2 hfl.1 (hL_FL hfl) hm (ZFSet.mem_sep.mp h).2
        have hnL : snocSeq (snocSeq s (zfNat 0)) m ∉ L2a := fun h ↦ by
          obtain ⟨_, s', _, hf', he⟩ := ZFSet.mem_sep.mp h
          exact hsn0_sn2_ne hf' hfl hm he.symm
        by_cases hm0 : m = zfNat 0
        · subst hm0
          refine .inl ⟨zfNat 0, h0n_m, zfNat 0, h0w, zfNat 0, h0w,
            hmem_C'.mpr ⟨hlbl_mem (hfin_sn (hfin_sn hfl.1.1 h0w) h0w) (h2l h0n_m h0w h0w),
              .inr (.inr (.inr ⟨s, hfl.1.1, hfl, zfNat 0, h0w, .inl ⟨rfl, rfl⟩⟩))⟩, ?_⟩
          rcases hE'r _ hwD with ⟨h, _⟩ | ⟨_, h, _⟩ | ⟨_, _, h⟩
          · exact (hnR h).elim
          · exact (hnL h).elim
          · rcases h with ⟨s', _, ht', he', _⟩ | ⟨s', _, ht', m', hm', _, he', _⟩ |
                ⟨_, _, _, _, hB⟩ | ⟨s', hs', _, m', hm', hne', he', _⟩
            · exact (hsn1_sn2_ne ht' hfl h0w h0w he'.symm).elim
            · exact (hsn1_sn2_ne ht' hfl hm' h0w he'.symm).elim
            · exact hB
            · obtain ⟨_, he0⟩ := snocSeq_inj_rt (hfin_sn hfl.1.1 h0w)
                (hfin_sn (ZFSet.mem_sep.mp hs').2.1 h0w) h0w hm' he'
              exact (hne' he0.symm).elim
        · refine .inl ⟨zfNat 0, h0n_m, zfNat 0, h0w, zfNat 1, h1w,
            hmem_C'.mpr ⟨hlbl_mem (hfin_sn (hfin_sn hfl.1.1 h0w) hm) (h2l h0n_m h0w h1w),
              .inr (.inr (.inr ⟨s, hfl.1.1, hfl, m, hm, .inr ⟨hm0, rfl⟩⟩))⟩, ?_⟩
          rcases hE'r _ hwD with ⟨h, _⟩ | ⟨_, h, _⟩ | ⟨_, _, h⟩
          · exact (hnR h).elim
          · exact (hnL h).elim
          · rcases h with ⟨s', _, ht', he', _⟩ | ⟨s', _, ht', m', hm', _, he', _⟩ |
                ⟨s', hs', _, he', _⟩ | ⟨_, _, _, _, _, _, _, hB⟩
            · exact (hsn1_sn2_ne ht' hfl h0w hm he'.symm).elim
            · exact (hsn1_sn2_ne ht' hfl hm' hm he'.symm).elim
            · obtain ⟨_, he0⟩ := snocSeq_inj_rt (hfin_sn hfl.1.1 h0w)
                (hfin_sn (ZFSet.mem_sep.mp hs').2.1 h0w) hm h0w he'
              exact (hm0 he0).elim
            · exact hB
    refine ⟨apply E' ∅, apply_mem hE'm (empty_mem W),
      ⟨hC'_sub, hdet', E', hE'm, α', hα'm, r', hr'm, hce', hdomE'.symm ▸ h0D, rfl⟩,
      fun v hv ↦ ?_⟩
    rw [hE'_R ∅ h0R, ZFSet.mem_sep, and_iff_right hv,
      evalCodeOn_iff_of_hasEval ⟨hCsub, hdet, EW, hEWm, αW, hαWm, rW, hrWm, hceW, hd0W, hAW_eq⟩,
      ← hAW_eq]
  -- Package `C' ∈ V` using `def_eq_substFirstCode`.
  have hC'm : C' ∈ V := by
    have hω : ZFSet.omega.{u} ∈ V := omega_mem
    have _ : zfNat.{u} 0 ∈ V := TransitiveModel.trans hω (zfNat_mem_omega 0)
    have _ : zfNat.{u} 1 ∈ V := TransitiveModel.trans hω (zfNat_mem_omega 1)
    have _ : zfNat.{u} 2 ∈ V := TransitiveModel.trans hω (zfNat_mem_omega 2)
    have _ : zfNat.{u} l ∈ V := TransitiveModel.trans hω (zfNat_mem_omega l)
    have _ : zfNat.{u} n ∈ V := TransitiveModel.trans hω (zfNat_mem_omega n)
    have _ : zfNat.{u} (l + n) ∈ V := TransitiveModel.trans hω (zfNat_mem_omega (l + n))
    have _ : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem hω
    have hsn_m : ∀ a ∈ V, ∀ b ∈ V, snocSeq a b ∈ V :=
      fun _ ha _ hb ↦ CaptureBorelStep.snocSeq_mem ha hb
    have hsub_d := def_subNat (V := V) l n
    have hdef_w : Definable1 V fun w ↦ w ∈ C' := by
      have h1 : Definable1 V fun w ↦ w ∈ codeBase (zfNat n) ∧
        ((∃ s ∈ finSeqs ZFSet.omega.{u},
            (s ∈ finSeqs ZFSet.omega.{u} ∧ ¬ ∃ t ∈ finSeqs ZFSet.omega.{u}, t ⊆ s ∧ t ≠ s ∧
              ∃ i ∈ zfNat (l + n), ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
                ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C) ∧
            ((ZFSet.pair s (zfNat 0) ∈ C ∧ w = ZFSet.pair s (zfNat 0)) ∨
             (ZFSet.pair s (zfNat 1) ∈ C ∧ w = ZFSet.pair s (zfNat 1)) ∨
             (∃ i ∈ zfNat (l + n), i ∉ zfNat l ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
               ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
               ∃ i' ∈ zfNat n, (i ∈ zfNat (l + n) ∧ i ∉ zfNat l ∧ i' = subNat l n i) ∧
               w = ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i' (ZFSet.pair j b)))) ∨
             (((s ∈ finSeqs ZFSet.omega.{u} ∧ ¬ ∃ t ∈ finSeqs ZFSet.omega.{u}, t ⊆ s ∧ t ≠ s ∧
                ∃ i ∈ zfNat (l + n), ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
                  ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C) ∧
               ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
                 ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
                 apply (apply z_l i) j = b) ∧ w = ZFSet.pair s (zfNat 1)) ∨
             (((s ∈ finSeqs ZFSet.omega.{u} ∧ ¬ ∃ t ∈ finSeqs ZFSet.omega.{u}, t ⊆ s ∧ t ≠ s ∧
                ∃ i ∈ zfNat (l + n), ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
                  ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C) ∧
               ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
                 ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
                 apply (apply z_l i) j ≠ b) ∧ w = ZFSet.pair s (zfNat 0)))) ∨
         (∃ s ∈ finSeqs ZFSet.omega.{u},
            ((s ∈ finSeqs ZFSet.omega.{u} ∧ ¬ ∃ t ∈ finSeqs ZFSet.omega.{u}, t ⊆ s ∧ t ≠ s ∧
              ∃ i ∈ zfNat (l + n), ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
                ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C) ∧
             ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
               ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
               apply (apply z_l i) j = b) ∧
            ∃ m ∈ ZFSet.omega.{u},
              ((m = zfNat 0 ∧
                  w = ZFSet.pair (snocSeq s m)
                    (ZFSet.pair (zfNat 2)
                      (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 0))))) ∨
               (m ≠ zfNat 0 ∧
                  w = ZFSet.pair (snocSeq s m)
                    (ZFSet.pair (zfNat 2)
                      (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 1))))))) ∨
         (∃ s ∈ finSeqs ZFSet.omega.{u},
            ((s ∈ finSeqs ZFSet.omega.{u} ∧ ¬ ∃ t ∈ finSeqs ZFSet.omega.{u}, t ⊆ s ∧ t ≠ s ∧
              ∃ i ∈ zfNat (l + n), ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
                ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C) ∧
             ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
               ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
               apply (apply z_l i) j ≠ b) ∧
            w = ZFSet.pair (snocSeq s (zfNat 0)) (zfNat 1)) ∨
         (∃ s ∈ finSeqs ZFSet.omega.{u},
            ((s ∈ finSeqs ZFSet.omega.{u} ∧ ¬ ∃ t ∈ finSeqs ZFSet.omega.{u}, t ⊆ s ∧ t ≠ s ∧
              ∃ i ∈ zfNat (l + n), ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
                ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C) ∧
             ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
               ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
               apply (apply z_l i) j ≠ b) ∧
            ∃ m ∈ ZFSet.omega.{u},
              ((m = zfNat 0 ∧
                  w = ZFSet.pair (snocSeq (snocSeq s (zfNat 0)) m)
                    (ZFSet.pair (zfNat 2)
                      (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 0))))) ∨
               (m ≠ zfNat 0 ∧
                  w = ZFSet.pair (snocSeq (snocSeq s (zfNat 0)) m)
                    (ZFSet.pair (zfNat 2)
                      (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 1)))))))) := by
        have _ := cbMem_rt V n
        zfdef [hsub_d, CaptureBorelStep.def_snocSeq, hsn_m, def_app, app_mem]
      exact h1.of_iff fun _ _ ↦ by
        change _ ↔ _ ∈ substFirstCode l n z_l C
        unfold substFirstCode; rw [ZFSet.mem_sep]
        exact and_congr_right fun _ ↦ or_congr_left
          (exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
            or_congr_right (or_congr_right (or_congr_left
              (exists_congr fun i ↦ and_congr_right fun hi ↦ and_congr_right fun hnl ↦
                exists_congr fun _ ↦ and_congr_right fun _ ↦
                  exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
                    ⟨fun ⟨_, _, ⟨_, _, he⟩, hw⟩ ↦ he ▸ hw,
                     fun hw ↦ ⟨subNat l n i, subNat_mem hi hnl, ⟨hi, hnl, rfl⟩, hw⟩⟩))))
    have heq : C' = ZFSet.sep (fun w ↦ w ∈ C') (codeBase (zfNat n)) :=
      ZFSet.ext fun w ↦ by rw [ZFSet.mem_sep]; exact ⟨fun h ↦ ⟨hC'_sub h, h⟩, And.right⟩
    rw [heq]; exact sep_mem_of_definable hdef_w (cbMem_rt V n)
  obtain ⟨A₀, hA₀m, hEv₀, -⟩ := hev_in V Set.Subset.rfl
  refine ⟨hC'm, hC'_sub, ⟨A₀, hA₀m, hEv₀⟩, fun W _ hVW v hv ↦ ?_⟩
  obtain ⟨AW, _, hEvW, hiffW⟩ := hev_in W hVW
  rw [evalCodeOn_iff_of_hasEval hEvW, hiffW v hv]

end TopologyByExample.Forcing.CaptureTheta
