/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.DetCodeSubst

/-!
# First-block substitution for deterministic Borel codes (`l + n → n`)

Given a deterministic Borel code `C ∈ V` of arity `l + n` (`0 < n`) evaluating
in `V` on Cantor space `(2^ω)^{l+n}`, and a fixed tuple `z_l ∈ (2^ω)^l` in `V`,
we construct a deterministic Borel code `C' ∈ V` of arity `n` whose `evalCodeOn`
in EVERY transitive extension `W ⊇ V` agrees with
`evalCodeOn W (l + n) C (concatTuple l n z_l v)`.

The construction restricts the evaluation domain to leaf-free nodes `R ⊆ dom E`,
bumps every original ordinal rank by `bump2` (so every node in `R` has rank
`≥ 2`), keeps every non-leaf node verbatim, shifts cylinder coordinates
`i ≥ l` to `i - l`, and replaces cylinder coordinates `i < l` in place by a
2-level `top` or `empty` subtree rooted at the leaf (using `x(0)(0) ∈ {0, 1}`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureBorelStep

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {C z_l β : ZFSet.{u}} {n l : ℕ}

/-! ### Tiny helpers -/

private theorem stag_ne01 : zfNat.{u} 0 ≠ zfNat 1 := by
  intro h; have := zfNat_injective h; omega

private theorem stag_ne02 {y : ZFSet.{u}} : zfNat.{u} 0 ≠ ZFSet.pair (zfNat 2) y := by
  intro h
  have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
    h ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  simp [zfNat] at hm

private theorem stag_ne12 {y : ZFSet.{u}} : zfNat.{u} 1 ≠ ZFSet.pair (zfNat 2) y := by
  intro h
  have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
    h ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
  exact ZFSet.notMem_empty _ (heq ▸ ZFSet.mem_singleton.mpr rfl)

private theorem codeBase_mem_sub (V : Set ZFSet.{u}) [TransitiveModel V] (m : ℕ) :
    codeBase.{u} (zfNat m) ∈ V := by
  have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have h1m : zfNat.{u} 1 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have hnm : zfNat.{u} m ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega m)
  have hpm := prod_mem omega_mem (prod_mem hnm (prod_mem omega_mem omega_mem))
  have hd : Definable1 V fun y ↦
      ∃ i ∈ zfNat m, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) := by zfdef
  exact prod_mem (finSeqs_mem_of_mem omega_mem)
    (union_mem (insert_mem h0m (singleton_mem h1m)) (sep_mem_of_definable hd hpm))

private theorem empty_mem_finSeqs_sub : (∅ : ZFSet.{u}) ∈ finSeqs ZFSet.omega.{u} :=
  mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
    ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩

open Classical in
/-- Shift finite ordinals up by 2, fixing infinite ordinals. -/
private def bump2 (β : ZFSet.{u}) : ZFSet.{u} :=
  if β ∈ ZFSet.omega.{u} then insert (insert β β) (insert β β) else β

private theorem bump2_mem (hβ : β ∈ V) : bump2 β ∈ V := by
  unfold bump2; split_ifs
  · exact insert_mem (insert_mem hβ hβ) (insert_mem hβ hβ)
  · exact hβ

private theorem bump2_isOrdinal (hβ : β.IsOrdinal) : (bump2 β).IsOrdinal := by
  unfold bump2; split_ifs
  · exact ZFSet.isOrdinal_succ (ZFSet.isOrdinal_succ hβ)
  · exact hβ

private theorem bump2_strict_mono {β₁ β₂ : ZFSet.{u}}
    (_h₁ : β₁.IsOrdinal) (h₂ : β₂.IsOrdinal) (hlt : β₁ ∈ β₂) :
    bump2 β₁ ∈ bump2 β₂ := by
  unfold bump2
  by_cases hw₁ : β₁ ∈ ZFSet.omega.{u} <;> by_cases hw₂ : β₂ ∈ ZFSet.omega.{u}
  · rw [ite_eq_left hw₁, ite_eq_left hw₂]
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hw₁
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp hw₂
    have hab : a < b := zfNat_mem_iff.mp hlt
    change zfNat (a + 2) ∈ zfNat (b + 2)
    exact zfNat_mem_iff.mpr (by omega)
  · rw [ite_eq_left hw₁, ite_eq_right hw₂]
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hw₁
    have hw_sub : ZFSet.omega.{u} ⊆ β₂ := by
      rcases isOrdinal_omega.mem_trichotomous h₂ with h | h | h
      · exact fun x hx ↦ h₂.isTransitive _ h hx
      · exact h ▸ fun _ hx ↦ hx
      · exact (hw₂ h).elim
    exact hw_sub (zfNat_mem_omega (a + 2))
  · exfalso; exact hw₁ (isOrdinal_omega.isTransitive β₂ hw₂ hlt)
  · rw [ite_eq_right hw₁, ite_eq_right hw₂]; exact hlt

private theorem zfNat_zero_mem_bump2 (hβ : β.IsOrdinal) : zfNat.{u} 0 ∈ bump2 β := by
  unfold bump2
  by_cases hw : β ∈ ZFSet.omega.{u}
  · rw [ite_eq_left hw]; obtain ⟨a, rfl⟩ := mem_omega_iff.mp hw
    change zfNat 0 ∈ zfNat (a + 2); exact zfNat_mem_iff.mpr (by omega)
  · rw [ite_eq_right hw]
    rcases isOrdinal_omega.mem_trichotomous hβ with h | h | h
    · exact hβ.isTransitive _ h (zfNat_mem_omega 0)
    · exact h ▸ zfNat_mem_omega 0
    · exact (hw h).elim

private theorem zfNat_one_mem_bump2 (hβ : β.IsOrdinal) : zfNat.{u} 1 ∈ bump2 β := by
  unfold bump2
  by_cases hw : β ∈ ZFSet.omega.{u}
  · rw [ite_eq_left hw]; obtain ⟨a, rfl⟩ := mem_omega_iff.mp hw
    change zfNat 1 ∈ zfNat (a + 2); exact zfNat_mem_iff.mpr (by omega)
  · rw [ite_eq_right hw]
    rcases isOrdinal_omega.mem_trichotomous hβ with h | h | h
    · exact hβ.isTransitive _ h (zfNat_mem_omega 1)
    · exact h ▸ zfNat_mem_omega 1
    · exact (hw h).elim

private theorem snocSeq_isFunc {s k : ZFSet.{u}}
    (hs : s ∈ finSeqs ZFSet.omega.{u}) (hk : k ∈ ZFSet.omega.{u}) :
    snocSeq s k ∈ finSeqs ZFSet.omega.{u} ∧ dom (snocSeq s k) = insert (dom s) (dom s) := by
  obtain ⟨m, hm, hsf⟩ := mem_finSeqs.mp hs
  have hdm : dom s = m := dom_eq_of_isFunc hsf
  have hsucc : insert m m ∈ ZFSet.omega.{u} := by
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hm; exact zfNat_mem_omega (a + 1)
  have hf : ZFSet.IsFunc (insert m m) ZFSet.omega.{u} (snocSeq s k) := by
    refine ⟨fun w hw ↦ ?_, fun a ha ↦ ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hw with rfl | hs'
      · exact ZFSet.pair_mem_prod.mpr ⟨hdm.symm ▸ ZFSet.mem_insert m m, hk⟩
      · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hs')
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hx, hy⟩
    · rcases ZFSet.mem_insert_iff.mp ha with rfl | ham
      · refine ⟨k, hdm.symm ▸ ZFSet.mem_insert _ _, fun y hy ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy with he | hs'
        · exact (ZFSet.pair_inj.mp he).2
        · have hmem : a ∈ dom s := mem_dom.mpr ⟨y, hs'⟩
          rw [hdm] at hmem; exact (ZFSet.mem_irrefl a hmem).elim
      · obtain ⟨y, hy, hu⟩ := hsf.2 a ham
        refine ⟨y, ZFSet.mem_insert_of_mem _ hy, fun y' hy' ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy' with he | hs'
        · have hae : a = dom s := (ZFSet.pair_inj.mp he).1
          rw [hae, hdm] at ham; exact (ZFSet.mem_irrefl m ham).elim
        · exact hu y' hs'
  exact ⟨mem_finSeqs.mpr ⟨insert m m, hsucc, hf⟩, (dom_eq_of_isFunc hf).trans (hdm ▸ rfl)⟩

private theorem snocSeq_inj_left {s₁ s₂ k₁ k₂ : ZFSet.{u}}
    (h₁ : s₁ ∈ finSeqs ZFSet.omega.{u}) (h₂ : s₂ ∈ finSeqs ZFSet.omega.{u})
    (hk₁ : k₁ ∈ ZFSet.omega.{u}) (hk₂ : k₂ ∈ ZFSet.omega.{u})
    (he : snocSeq s₁ k₁ = snocSeq s₂ k₂) : s₁ = s₂ := by
  obtain ⟨m₁, hm₁, hf₁⟩ := mem_finSeqs.mp h₁
  obtain ⟨m₂, hm₂, hf₂⟩ := mem_finSeqs.mp h₂
  have hd₁ : dom s₁ = m₁ := dom_eq_of_isFunc hf₁
  have hd₂ : dom s₂ = m₂ := dom_eq_of_isFunc hf₂
  have hde : insert m₁ m₁ = insert m₂ m₂ := by
    have := congrArg dom he
    rwa [(snocSeq_isFunc h₁ hk₁).2, (snocSeq_isFunc h₂ hk₂).2, hd₁, hd₂] at this
  have hm : m₁ = m₂ := by
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hm₁
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp hm₂
    have : zfNat.{u} (a + 1) = zfNat (b + 1) := hde
    have := zfNat_injective this
    exact congrArg zfNat (by omega)
  subst hm
  refine ZFSet.ext fun w ↦ ⟨fun hw ↦ ?_, fun hw ↦ ?_⟩
  · have hmem : w ∈ snocSeq s₂ k₂ := he ▸ ZFSet.mem_insert_of_mem _ hw
    rcases ZFSet.mem_insert_iff.mp hmem with rfl | hw'
    · obtain ⟨a, ha, _, _, hp⟩ := ZFSet.mem_prod.mp (hf₁.1 hw)
      exact (ZFSet.mem_irrefl m₁ ((hd₂ ▸ (ZFSet.pair_inj.mp hp).1) ▸ ha)).elim
    · exact hw'
  · have hmem : w ∈ snocSeq s₁ k₁ := he.symm ▸ ZFSet.mem_insert_of_mem _ hw
    rcases ZFSet.mem_insert_iff.mp hmem with rfl | hw'
    · obtain ⟨a, ha, _, _, hp⟩ := ZFSet.mem_prod.mp (hf₂.1 hw)
      exact (ZFSet.mem_irrefl m₁ ((hd₁ ▸ (ZFSet.pair_inj.mp hp).1) ▸ ha)).elim
    · exact hw'

private theorem sub_of_sub_snocSeq {t s k : ZFSet.{u}}
    (ht : t ∈ finSeqs ZFSet.omega.{u}) (hs : s ∈ finSeqs ZFSet.omega.{u})
    (hk : k ∈ ZFSet.omega.{u}) (hsub : t ⊆ snocSeq s k) (hne : t ≠ snocSeq s k) :
    t ⊆ s := by
  obtain ⟨m, hm, hsf⟩ := mem_finSeqs.mp hs
  obtain ⟨r, hr, htf⟩ := mem_finSeqs.mp ht
  have hds : dom s = m := dom_eq_of_isFunc hsf
  have hdt : dom t = r := dom_eq_of_isFunc htf
  have hpair_not : ZFSet.pair (dom s) k ∉ t := by
    intro hp
    have hmr : m ∈ r := hds ▸ hdt ▸ mem_dom.mpr ⟨k, hp⟩
    have hr_sub : r ⊆ insert m m := fun x hx ↦ by
      obtain ⟨y, hy⟩ := mem_dom.mp (hdt.symm ▸ hx)
      have := (snocSeq_isFunc hs hk).2 ▸ mem_dom.mpr ⟨y, hsub hy⟩
      exact hds ▸ this
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp hr
    have hlt : a < b := zfNat_mem_iff.mp hmr
    have hle : b ≤ a + 1 := by
      by_contra hgt
      have hmem : zfNat.{u} (a + 1) ∈ zfNat (a + 1) :=
        hr_sub (zfNat_mem_iff.mpr (by omega))
      exact ZFSet.mem_irrefl _ hmem
    have hbeq : b = a + 1 := by omega
    subst hbeq
    apply hne
    refine ZFSet.ext fun w ↦ ⟨fun hw ↦ hsub hw, fun hw ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hw with rfl | hws
    · exact hds.symm ▸ hp
    · obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hws)
      obtain ⟨c, hc, rfl⟩ := mem_zfNat_nat_iff.mp hx
      have hc' : c < a + 1 := by omega
      obtain ⟨y', hy'⟩ := mem_dom.mp (hdt.symm ▸ zfNat_mem_iff.mpr hc')
      have hy_eq : y' = y := by
        have h1 : ZFSet.pair (zfNat c) y' ∈ snocSeq s k := hsub hy'
        have h2 : ZFSet.pair (zfNat c) y ∈ snocSeq s k := ZFSet.mem_insert_of_mem _ hws
        obtain ⟨_, _, hsnf⟩ := mem_finSeqs.mp (snocSeq_isFunc hs hk).1
        exact (isFunction_of_isFunc hsnf).2 _ _ _ h1 h2
      exact hy_eq ▸ hy'
  intro w hw
  rcases ZFSet.mem_insert_iff.mp (hsub hw) with rfl | hws
  · exact (hpair_not hw).elim
  · exact hws

private theorem snocSeq_ne_self_sub {s k : ZFSet.{u}}
    (_hs : s ∈ finSeqs ZFSet.omega.{u}) : s ⊆ snocSeq s k ∧ s ≠ snocSeq s k := by
  refine ⟨fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun he ↦ ?_⟩
  have hmem : ZFSet.pair (dom s) k ∈ snocSeq s k := ZFSet.mem_insert _ _
  rw [← he] at hmem
  exact ZFSet.mem_irrefl (dom s) (mem_dom.mpr ⟨k, hmem⟩)

set_option linter.longDeclaration false in
/-- First-block substitution for deterministic Borel codes: given `C ∈ V` of
arity `l + n` (`0 < n`) evaluating in `V` on Cantor space, and `z_l ∈ (2^ω)^l`
in `V`, there exists a deterministic code `C' ∈ V` of arity `n` evaluating in
`V` on Cantor space whose `evalCodeOn` in EVERY transitive extension `W ⊇ V`
agrees with `evalCodeOn W (l + n) C (concatTuple l n z_l v)`. -/
theorem exists_substFirstCode {A : ZFSet.{u}} (hn : 0 < n) (hC : C ∈ V)
    (hzl : z_l ∈ tuples V (cantorRealsIn V) (zfNat l))
    (hev : HasEval V (cantorRealsIn V) (zfNat (l + n)) C A) :
    ∃ C' ∈ V, C' ⊆ codeBase (zfNat n) ∧
      ∃ A' ∈ V, HasEval V (cantorRealsIn V) (zfNat n) C' A' ∧
        ∀ (W : Set ZFSet.{u}) [TransitiveModel W], V ⊆ W →
          ∀ v ∈ tuples W (cantorRealsIn W) (zfNat n),
            evalCodeOn W n C' v ↔
              evalCodeOn W (l + n) C (concatTuple l n z_l v) := by
  classical
  obtain ⟨hCsub, hdet, E, hEm, α, hαm, r, hrm, hce, hd0, -⟩ := hev
  have hCBm := codeBase_mem_sub V n
  have h0w := zfNat_mem_omega.{u} 0
  have h1w := zfNat_mem_omega.{u} 1
  have h2w := zfNat_mem_omega.{u} 2
  have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans omega_mem h0w
  have h1m : zfNat.{u} 1 ∈ V := TransitiveModel.trans omega_mem h1w
  have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem h2w
  have hlm : zfNat.{u} l ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega l)
  have hlnm : zfNat.{u} (l + n) ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega (l + n))
  have hnm : zfNat.{u} n ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
  have hDm : dom E ∈ V := dom_mem hEm
  have hdom_fin : ∀ s ∈ dom E, s ∈ finSeqs ZFSet.omega.{u} := fun s hs ↦ by
    rcases hce.node s hs with ⟨_, _, _, _, _, _, h, _⟩ | ⟨h, _, _, _⟩ | ⟨h, _, _⟩ <;>
      exact (ZFSet.pair_mem_prod.mp (hCsub h)).1
  -- `IsLeaf s` holds when `s` carries a cylinder label in `C`.
  let IsLeaf (s : ZFSet.{u}) : Prop :=
    ∃ i ∈ zfNat (l + n), ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C
  let IsTrueLeaf (s : ZFSet.{u}) : Prop :=
    ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
      apply (apply z_l i) j = b
  let IsFalseLeaf (s : ZFSet.{u}) : Prop :=
    ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
      apply (apply z_l i) j ≠ b
  -- Leaf-free nodes `R ⊆ dom E`.
  let R := ZFSet.sep (fun s ↦ ¬ ∃ t ∈ dom E, t ⊆ s ∧ t ≠ s ∧ IsLeaf t) (dom E)
  have hR_m : R ∈ V := sep_mem_of_definable (by zfdef) hDm
  have hR_sub : R ⊆ dom E := ZFSet.sep_subset
  have hR_fin : ∀ s ∈ R, s ∈ finSeqs ZFSet.omega.{u} := fun s hs ↦ hdom_fin s (hR_sub hs)
  have h0R : (∅ : ZFSet.{u}) ∈ R := ZFSet.mem_sep.mpr ⟨hd0, by
    rintro ⟨t, _, hts, hne, _⟩
    exact hne (ZFSet.ext fun w ↦ ⟨fun h ↦ hts h, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩)⟩
  have hR_snoc : ∀ {s k : ZFSet.{u}}, s ∈ R → ¬ IsLeaf s → k ∈ ZFSet.omega.{u} →
      snocSeq s k ∈ dom E → snocSeq s k ∈ R := fun {s k} hs hnl hk hsnE ↦ by
    refine ZFSet.mem_sep.mpr ⟨hsnE, ?_⟩
    rintro ⟨t, htE, hts, hne, htl⟩
    have hts' : t ⊆ s := sub_of_sub_snocSeq (hdom_fin t htE) (hR_fin s hs) hk hts hne
    by_cases he : t = s
    · exact hnl (he ▸ htl)
    · exact (ZFSet.mem_sep.mp hs).2 ⟨t, htE, hts', he, htl⟩
  have hTL_m : ZFSet.sep IsTrueLeaf R ∈ V :=
    sep_mem_of_definable (by
      have hzl_m : z_l ∈ V := TransitiveModel.trans (tuples_mem _ cantorRealsIn_mem _ hlm) hzl
      zfdef [def_app (V := V), app_mem (V := V)]) hR_m
  have hFL_m : ZFSet.sep IsFalseLeaf R ∈ V :=
    sep_mem_of_definable (by
      have hzl_m : z_l ∈ V := TransitiveModel.trans (tuples_mem _ cantorRealsIn_mem _ hlm) hzl
      zfdef [def_app (V := V), app_mem (V := V)]) hR_m
  let TL := ZFSet.sep IsTrueLeaf R
  let FL := ZFSet.sep IsFalseLeaf R
  -- Auxiliary node sets `L1`, `L2a`, `L2b`.
  let L1 := ZFSet.sep (fun w ↦ ∃ s ∈ TL, ∃ k ∈ ZFSet.omega.{u}, w = snocSeq s k)
    (finSeqs ZFSet.omega.{u})
  let L2a := ZFSet.sep (fun w ↦ ∃ s ∈ FL, w = snocSeq s (zfNat 0))
    (finSeqs ZFSet.omega.{u})
  let L2b := ZFSet.sep (fun w ↦ ∃ s ∈ FL, ∃ k ∈ ZFSet.omega.{u},
    w = snocSeq (snocSeq s (zfNat 0)) k) (finSeqs ZFSet.omega.{u})
  have hsn_m : ∀ a ∈ V, ∀ b ∈ V, snocSeq a b ∈ V := fun _ ha _ hb ↦ snocSeq_mem ha hb
  have hL1_m : L1 ∈ V := sep_mem_of_definable
    (by zfdef [def_snocSeq (V := V), hsn_m]) (finSeqs_mem_of_mem omega_mem)
  have hL2a_m : L2a ∈ V := sep_mem_of_definable
    (by zfdef [def_snocSeq (V := V), hsn_m]) (finSeqs_mem_of_mem omega_mem)
  have hL2b_m : L2b ∈ V := sep_mem_of_definable
    (by zfdef [def_snocSeq (V := V), hsn_m]) (finSeqs_mem_of_mem omega_mem)
  -- Helper: `TL` and `FL` are disjoint.
  have hTL_FL_disj : ∀ {s}, s ∈ TL → s ∉ FL := fun {s} h1 h2 ↦ by
    obtain ⟨_, i₁, hi₁, j₁, _, b₁, _, hc₁, he₁⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, i₂, _, j₂, _, b₂, _, hc₂, hne₂⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp (hdet s _ _ hc₁ hc₂)
    obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    exact hne₂ he₁
  have hLeaf_of_TL : ∀ {s}, s ∈ TL → IsLeaf s := fun {s} h ↦ by
    obtain ⟨_, i, hi, j, hj, b, hb, hc, _⟩ := ZFSet.mem_sep.mp h
    obtain ⟨im, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega l) hi)
    exact ⟨zfNat im, zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hi; omega), j, hj, b, hb, hc⟩
  have hLeaf_of_FL : ∀ {s}, s ∈ FL → IsLeaf s := fun {s} h ↦ by
    obtain ⟨_, i, hi, j, hj, b, hb, hc, _⟩ := ZFSet.mem_sep.mp h
    obtain ⟨im, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega l) hi)
    exact ⟨zfNat im, zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hi; omega), j, hj, b, hb, hc⟩
  -- Pairwise disjointness of `R`, `L1`, `L2a`, `L2b`.
  have hR_L1 : ∀ {w}, w ∈ R → w ∉ L1 := fun {w} hw h1 ↦ by
    obtain ⟨_, s, hs, k, _, rfl⟩ := ZFSet.mem_sep.mp h1
    have hsR := (ZFSet.mem_sep.mp hs).1
    have hsn := snocSeq_ne_self_sub (k := k) (hR_fin s hsR)
    exact (ZFSet.mem_sep.mp hw).2 ⟨s, hR_sub hsR, hsn.1, hsn.2, hLeaf_of_TL hs⟩
  have hR_L2a : ∀ {w}, w ∈ R → w ∉ L2a := fun {w} hw h2 ↦ by
    obtain ⟨_, s, hs, rfl⟩ := ZFSet.mem_sep.mp h2
    have hsR := (ZFSet.mem_sep.mp hs).1
    have hsn := snocSeq_ne_self_sub (k := zfNat 0) (hR_fin s hsR)
    exact (ZFSet.mem_sep.mp hw).2 ⟨s, hR_sub hsR, hsn.1, hsn.2, hLeaf_of_FL hs⟩
  have hR_L2b : ∀ {w}, w ∈ R → w ∉ L2b := fun {w} hw h2 ↦ by
    obtain ⟨_, s, hs, k, _, rfl⟩ := ZFSet.mem_sep.mp h2
    have hsR := (ZFSet.mem_sep.mp hs).1
    have h1 := snocSeq_ne_self_sub (k := zfNat 0) (hR_fin s hsR)
    have h2 := snocSeq_ne_self_sub (k := k) (snocSeq_isFunc (hR_fin s hsR) h0w).1
    exact (ZFSet.mem_sep.mp hw).2 ⟨s, hR_sub hsR, fun x hx ↦ h2.1 (h1.1 hx),
      fun he ↦ by
        have hmem : ZFSet.pair (dom s) (zfNat 0) ∈ snocSeq s (zfNat 0) := ZFSet.mem_insert _ _
        have hmem' := h2.1 hmem
        rw [← he] at hmem'
        exact ZFSet.mem_irrefl (dom s) (mem_dom.mpr ⟨zfNat 0, hmem'⟩),
      hLeaf_of_FL hs⟩
  have hL1_L2a : ∀ {w}, w ∈ L1 → w ∉ L2a := fun {w} h1 h2 ↦ by
    obtain ⟨_, s₁, hs₁, k₁, hk₁, he₁⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, s₂, hs₂, he₂⟩ := ZFSet.mem_sep.mp h2
    have hseq := snocSeq_inj_left (hR_fin s₁ (ZFSet.mem_sep.mp hs₁).1)
      (hR_fin s₂ (ZFSet.mem_sep.mp hs₂).1) hk₁ h0w (he₁.symm.trans he₂)
    exact hTL_FL_disj hs₁ (hseq ▸ hs₂)
  have hL1_L2b : ∀ {w}, w ∈ L1 → w ∉ L2b := fun {w} h1 h2 ↦ by
    obtain ⟨_, s₁, hs₁, k₁, hk₁, he₁⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, s₂, hs₂, k₂, hk₂, he₂⟩ := ZFSet.mem_sep.mp h2
    have hseq := snocSeq_inj_left (hR_fin s₁ (ZFSet.mem_sep.mp hs₁).1)
      (snocSeq_isFunc (hR_fin s₂ (ZFSet.mem_sep.mp hs₂).1) h0w).1 hk₁ hk₂ (he₁.symm.trans he₂)
    exact hR_L2a (ZFSet.mem_sep.mp hs₁).1
      (ZFSet.mem_sep.mpr ⟨hR_fin s₁ (ZFSet.mem_sep.mp hs₁).1, s₂, hs₂, hseq⟩)
  have hL2a_L2b : ∀ {w}, w ∈ L2a → w ∉ L2b := fun {w} h1 h2 ↦ by
    obtain ⟨_, s₁, hs₁, he₁⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, s₂, hs₂, k₂, hk₂, he₂⟩ := ZFSet.mem_sep.mp h2
    have hseq := snocSeq_inj_left (hR_fin s₁ (ZFSet.mem_sep.mp hs₁).1)
      (snocSeq_isFunc (hR_fin s₂ (ZFSet.mem_sep.mp hs₂).1) h0w).1 h0w hk₂ (he₁.symm.trans he₂)
    exact hR_L2a (ZFSet.mem_sep.mp hs₁).1
      (ZFSet.mem_sep.mpr ⟨hR_fin s₁ (ZFSet.mem_sep.mp hs₁).1, s₂, hs₂, hseq⟩)
  -- Define the label relation for `C'`.
  let Label (s y : ZFSet.{u}) : Prop :=
    (s ∈ R ∧ (
      (y = zfNat 0 ∧ ZFSet.pair s (zfNat 0) ∈ C) ∨
      (y = zfNat 1 ∧ ZFSet.pair s (zfNat 1) ∈ C) ∨
      (y = zfNat 1 ∧ s ∈ TL) ∨
      (y = zfNat 0 ∧ s ∈ FL) ∨
      (∃ i : Fin n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat (l + i.val)) (ZFSet.pair j b))) ∈ C ∧
        y = ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i.val) (ZFSet.pair j b))))) ∨
    (s ∈ L1 ∧ ∃ t ∈ TL, ∃ k ∈ ZFSet.omega.{u}, s = snocSeq t k ∧
      y = ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0)
        (if k = zfNat 0 then zfNat 0 else zfNat 1)))) ∨
    (s ∈ L2a ∧ y = zfNat 1) ∨
    (s ∈ L2b ∧ ∃ t ∈ FL, ∃ k ∈ ZFSet.omega.{u}, s = snocSeq (snocSeq t (zfNat 0)) k ∧
      y = ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0)
        (if k = zfNat 0 then zfNat 0 else zfNat 1))))
  let D' := R ∪ L1 ∪ L2a ∪ L2b
  let C' := ZFSet.pairSep Label D' (codeLabel (zfNat n))
  have hD'_m : D' ∈ V := union_mem (union_mem (union_mem hR_m hL1_m) hL2a_m) hL2b_m
  have hLabel_def : Definable2 V Label := by
    have hshift : ∀ (m : ℕ), (∀ i : Fin m, i.val < n) →
        Definable2 V fun s y ↦ ∃ i : Fin m, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          ZFSet.pair s
            (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat (l + i.val)) (ZFSet.pair j b))) ∈ C ∧
          y = ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i.val) (ZFSet.pair j b)) := by
      intro m
      induction m with
      | zero =>
        intro _
        exact (by zfdef : Definable2 V fun _ _ ↦ False).of_iff fun _ _ ↦
          ⟨False.elim, fun ⟨i, _⟩ ↦ Fin.elim0 i⟩
      | succ m ih =>
        intro hm
        have hprev := ih (fun i ↦ hm i.castSucc)
        have h1' : zfNat.{u} (l + m) ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega _)
        have h2' : zfNat.{u} m ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega _)
        have h : Definable2 V fun s y ↦
            (∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
              ZFSet.pair s
                (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat (l + m)) (ZFSet.pair j b))) ∈ C ∧
              y = ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat m) (ZFSet.pair j b))) ∨
            (∃ i : Fin m, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
              ZFSet.pair s
                (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat (l + i.val)) (ZFSet.pair j b))) ∈ C ∧
              y = ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i.val) (ZFSet.pair j b))) := by
          zfdef [hprev]
        exact h.of_iff fun _ _ ↦ by
          constructor
          · rintro (⟨j, hj, b, hb, hc, hy⟩ | ⟨i, j, hj, b, hb, hc, hy⟩)
            · exact ⟨⟨m, Nat.lt_succ_self m⟩, j, hj, b, hb, hc, hy⟩
            · exact ⟨i.castSucc, j, hj, b, hb, hc, hy⟩
          · rintro ⟨i, j, hj, b, hb, hc, hy⟩
            by_cases hi : i.val = m
            · left; rw [hi] at hc hy; exact ⟨j, hj, b, hb, hc, hy⟩
            · right; exact ⟨⟨i.val, by omega⟩, j, hj, b, hb, hc, hy⟩
    have hsh_n := hshift n (fun i ↦ i.isLt)
    have hbit : Definable2 V fun k y ↦
        (k = zfNat 0 ∧ y = ZFSet.pair (zfNat 2)
          (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 0)))) ∨
        (k ≠ zfNat 0 ∧ y = ZFSet.pair (zfNat 2)
          (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 1)))) := by
      zfdef
    have hbit_iff : ∀ k y,
        ((k = zfNat 0 ∧ y = ZFSet.pair (zfNat 2)
            (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 0)))) ∨
         (k ≠ zfNat 0 ∧ y = ZFSet.pair (zfNat 2)
            (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 1))))) ↔
        y = ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0)
          (if k = zfNat 0 then zfNat 0 else zfNat 1))) := fun k y ↦ by
      by_cases h0 : k = zfNat 0
      · simp [h0]
      · simp [h0]
    have hbit' : Definable2 V fun k y ↦
        y = ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0)
          (if k = zfNat 0 then zfNat 0 else zfNat 1))) := hbit.of_iff fun _ _ ↦ hbit_iff _ _
    zfdef [hsh_n, hbit', def_snocSeq (V := V), hsn_m]
  have hcl_m : codeLabel (zfNat.{u} n) ∈ V := by
    have hpm := prod_mem omega_mem (prod_mem hnm (prod_mem omega_mem omega_mem))
    have hd : Definable1 V fun y ↦
        ∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) := by zfdef
    exact union_mem (insert_mem h0m (singleton_mem h1m)) (sep_mem_of_definable hd hpm)
  have hC'_m : C' ∈ V := pairSep_mem hLabel_def hD'_m hcl_m
  have hC'_sub : C' ⊆ codeBase (zfNat n) := fun w hw ↦ by
    obtain ⟨s, hs, y, hy, rfl, _⟩ := ZFSet.mem_pairSep.mp hw
    refine ZFSet.pair_mem_prod.mpr ⟨?_, hy⟩
    rcases ZFSet.mem_union.mp hs with h1 | h2b
    · rcases ZFSet.mem_union.mp h1 with h2 | h2a
      · rcases ZFSet.mem_union.mp h2 with hr | hl1
        · exact hR_fin s hr
        · exact (ZFSet.mem_sep.mp hl1).1
      · exact (ZFSet.mem_sep.mp h2a).1
    · exact (ZFSet.mem_sep.mp h2b).1
  have hdet' : IsDetCode C' := by
    intro s y₁ y₂ h1 h2
    obtain ⟨_, _, hl1⟩ := Filling.pair_mem_pairSep.mp h1
    obtain ⟨_, _, hl2⟩ := Filling.pair_mem_pairSep.mp h2
    rcases hl1 with ⟨hsR, hc1⟩ | ⟨hsL1, t₁, ht₁, k₁, hk₁, he₁, rfl⟩ |
        ⟨hs2a, rfl⟩ | ⟨hs2b, t₁, ht₁, k₁, hk₁, he₁, rfl⟩ <;>
    rcases hl2 with ⟨hsR', hc2⟩ | ⟨hsL1', t₂, ht₂, k₂, hk₂, he₂, rfl⟩ |
        ⟨hs2a', rfl⟩ | ⟨hs2b', t₂, ht₂, k₂, hk₂, he₂, rfl⟩
    · have hcase_R : ∀ {y : ZFSet.{u}},
          ((y = zfNat 0 ∧ ZFSet.pair s (zfNat 0) ∈ C) ∨
           (y = zfNat 1 ∧ ZFSet.pair s (zfNat 1) ∈ C) ∨
           (y = zfNat 1 ∧ s ∈ TL) ∨
           (y = zfNat 0 ∧ s ∈ FL) ∨
           (∃ i : Fin n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
             ZFSet.pair s (ZFSet.pair (zfNat 2)
               (ZFSet.pair (zfNat (l + i.val)) (ZFSet.pair j b))) ∈ C ∧
             y = ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i.val) (ZFSet.pair j b)))) →
          (y = zfNat 0 ∧ (ZFSet.pair s (zfNat 0) ∈ C ∨ s ∈ FL)) ∨
          (y = zfNat 1 ∧ (ZFSet.pair s (zfNat 1) ∈ C ∨ s ∈ TL)) ∨
          (∃ i : Fin n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
            ZFSet.pair s (ZFSet.pair (zfNat 2)
              (ZFSet.pair (zfNat (l + i.val)) (ZFSet.pair j b))) ∈ C ∧
            y = ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i.val) (ZFSet.pair j b))) := by
        rintro _ (⟨h, c⟩ | ⟨h, c⟩ | ⟨h, c⟩ | ⟨h, c⟩ | h)
        · exact .inl ⟨h, .inl c⟩
        · exact .inr (.inl ⟨h, .inl c⟩)
        · exact .inr (.inl ⟨h, .inr c⟩)
        · exact .inl ⟨h, .inr c⟩
        · exact .inr (.inr h)
      have h0_not_1 : ¬ ((ZFSet.pair s (zfNat 0) ∈ C ∨ s ∈ FL) ∧
          (ZFSet.pair s (zfNat 1) ∈ C ∨ s ∈ TL)) := by
        rintro ⟨(c0 | f), (c1 | t)⟩
        · exact stag_ne01 (hdet s _ _ c0 c1)
        · obtain ⟨_, _, _, _, _, _, _, cc, _⟩ := ZFSet.mem_sep.mp t
          exact stag_ne02 (hdet s _ _ c0 cc)
        · obtain ⟨_, _, _, _, _, _, _, cc, _⟩ := ZFSet.mem_sep.mp f
          exact stag_ne12 (hdet s _ _ c1 cc)
        · exact hTL_FL_disj t f
      have h0_not_2 : ∀ {i : Fin n} {j b : ZFSet.{u}},
          ZFSet.pair s (ZFSet.pair (zfNat 2)
            (ZFSet.pair (zfNat (l + i.val)) (ZFSet.pair j b))) ∈ C →
          ¬ (ZFSet.pair s (zfNat 0) ∈ C ∨ s ∈ FL) := by
        rintro i j b c2 (c0 | f)
        · exact stag_ne02 (hdet s _ _ c0 c2)
        · obtain ⟨_, i', hi', _, _, _, _, cc, _⟩ := ZFSet.mem_sep.mp f
          have heq_i : i' = zfNat (l + i.val) :=
            (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (hdet s _ _ cc c2)).2).1
          rw [heq_i] at hi'; have := zfNat_mem_iff.mp hi'; omega
      have h1_not_2 : ∀ {i : Fin n} {j b : ZFSet.{u}},
          ZFSet.pair s (ZFSet.pair (zfNat 2)
            (ZFSet.pair (zfNat (l + i.val)) (ZFSet.pair j b))) ∈ C →
          ¬ (ZFSet.pair s (zfNat 1) ∈ C ∨ s ∈ TL) := by
        rintro i j b c2 (c1 | t)
        · exact stag_ne12 (hdet s _ _ c1 c2)
        · obtain ⟨_, i', hi', _, _, _, _, cc, _⟩ := ZFSet.mem_sep.mp t
          have heq_i : i' = zfNat (l + i.val) :=
            (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (hdet s _ _ cc c2)).2).1
          rw [heq_i] at hi'; have := zfNat_mem_iff.mp hi'; omega
      rcases hcase_R hc1 with ⟨rfl, h1'⟩ | ⟨rfl, h1'⟩ | ⟨i₁, j₁, _, b₁, _, c1, rfl⟩ <;>
      rcases hcase_R hc2 with ⟨rfl, h2'⟩ | ⟨rfl, h2'⟩ | ⟨i₂, j₂, _, b₂, _, c2, rfl⟩
      · rfl
      · exact (h0_not_1 ⟨h1', h2'⟩).elim
      · exact (h0_not_2 c2 h1').elim
      · exact (h0_not_1 ⟨h2', h1'⟩).elim
      · rfl
      · exact (h1_not_2 c2 h1').elim
      · exact (h0_not_2 c1 h2').elim
      · exact (h1_not_2 c1 h2').elim
      · obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp (hdet s _ _ c1 c2)
        obtain ⟨hi, hp'⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        have : i₁ = i₂ := Fin.ext (by have := zfNat_injective hi; omega)
        subst this; rfl
    · exact (hR_L1 hsR hsL1').elim
    · exact (hR_L2a hsR hs2a').elim
    · exact (hR_L2b hsR hs2b').elim
    · exact (hR_L1 hsR' hsL1).elim
    · have ht_eq := snocSeq_inj_left (hR_fin t₁ (ZFSet.mem_sep.mp ht₁).1)
        (hR_fin t₂ (ZFSet.mem_sep.mp ht₂).1) hk₁ hk₂ (he₁.symm.trans he₂)
      subst ht_eq
      have hke : k₁ = k₂ := by
        have hmem : ZFSet.pair (dom t₁) k₁ ∈ snocSeq t₁ k₂ :=
          (he₁.symm.trans he₂) ▸ ZFSet.mem_insert _ _
        rcases ZFSet.mem_insert_iff.mp hmem with hp | hs
        · exact (ZFSet.pair_inj.mp hp).2
        · exact (ZFSet.mem_irrefl (dom t₁) (mem_dom.mpr ⟨k₁, hs⟩)).elim
      rw [hke]
    · exact (hL1_L2a hsL1 hs2a').elim
    · exact (hL1_L2b hsL1 hs2b').elim
    · exact (hR_L2a hsR' hs2a).elim
    · exact (hL1_L2a hsL1' hs2a).elim
    · rfl
    · exact (hL2a_L2b hs2a hs2b').elim
    · exact (hR_L2b hsR' hs2b).elim
    · exact (hL1_L2b hsL1' hs2b).elim
    · exact (hL2a_L2b hs2a' hs2b).elim
    · have hs_eq := snocSeq_inj_left
        (snocSeq_isFunc (hR_fin t₁ (ZFSet.mem_sep.mp ht₁).1) h0w).1
        (snocSeq_isFunc (hR_fin t₂ (ZFSet.mem_sep.mp ht₂).1) h0w).1
        hk₁ hk₂ (he₁.symm.trans he₂)
      have hke : k₁ = k₂ := by
        have hmem : ZFSet.pair (dom (snocSeq t₁ (zfNat 0))) k₁ ∈
            snocSeq (snocSeq t₂ (zfNat 0)) k₂ := (he₁.symm.trans he₂) ▸ ZFSet.mem_insert _ _
        rcases ZFSet.mem_insert_iff.mp (hs_eq ▸ hmem) with hp | hs
        · exact (ZFSet.pair_inj.mp hp).2
        · exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨k₁, hs⟩)).elim
      rw [hke]
  -- Build the rank function `r'` on `D'`.
  let rkRel (s β : ZFSet.{u}) : Prop :=
    (s ∈ R ∧ β = bump2 (apply r s)) ∨
    (s ∈ L1 ∧ β = zfNat 0) ∨
    (s ∈ L2a ∧ β = zfNat 1) ∨
    (s ∈ L2b ∧ β = zfNat 0)
  let r' := ZFSet.pairSep rkRel D' (bump2 α)
  have hba_m : bump2 α ∈ V := bump2_mem hαm
  have hba_ord : (bump2 α).IsOrdinal := bump2_isOrdinal hce.ord
  have hr'_m : r' ∈ V := by
    have hbump_def : Definable2 V fun β γ ↦ γ = bump2 β := by
      have h : Definable2 V fun β γ ↦
          (β ∈ ZFSet.omega.{u} ∧ γ = insert (insert β β) (insert β β)) ∨
          (β ∉ ZFSet.omega.{u} ∧ γ = β) := by zfdef
      exact h.of_iff fun ρ _ ↦ by
        by_cases hw : ρ 0 ∈ ZFSet.omega.{u} <;> simp [bump2, hw]
    have hdef : Definable2 V rkRel := by zfdef [def_app (V := V), app_mem (V := V), hbump_def]
    exact pairSep_mem hdef hD'_m hba_m
  have hr'_fn : ZFSet.IsFunc D' (bump2 α) r' := by
    refine ⟨Filling.pairSep_subset, fun s hs ↦ ?_⟩
    rcases ZFSet.mem_union.mp hs with h1 | h2b
    · rcases ZFSet.mem_union.mp h1 with h2 | h2a
      · rcases ZFSet.mem_union.mp h2 with hr | hl1
        · have hlt := bump2_strict_mono (hce.ord.mem (hce.rank_mem s (hR_sub hr))) hce.ord
            (hce.rank_mem s (hR_sub hr))
          refine ⟨bump2 (apply r s),
            Filling.pair_mem_pairSep.mpr ⟨hs, hlt, .inl ⟨hr, rfl⟩⟩, fun _ hy ↦ ?_⟩
          rcases (Filling.pair_mem_pairSep.mp hy).2.2 with ⟨_, rfl⟩ | ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩
          · rfl
          · exact (hR_L1 hr h).elim
          · exact (hR_L2a hr h).elim
          · exact (hR_L2b hr h).elim
        · refine ⟨zfNat 0,
            Filling.pair_mem_pairSep.mpr ⟨hs, zfNat_zero_mem_bump2 hce.ord, .inr (.inl ⟨hl1, rfl⟩)⟩,
            fun _ hy ↦ ?_⟩
          rcases (Filling.pair_mem_pairSep.mp hy).2.2 with ⟨h, _⟩ | ⟨_, rfl⟩ | ⟨h, _⟩ | ⟨h, _⟩
          · exact (hR_L1 h hl1).elim
          · rfl
          · exact (hL1_L2a hl1 h).elim
          · exact (hL1_L2b hl1 h).elim
      · refine ⟨zfNat 1,
          Filling.pair_mem_pairSep.mpr
            ⟨hs, zfNat_one_mem_bump2 hce.ord, .inr (.inr (.inl ⟨h2a, rfl⟩))⟩,
          fun _ hy ↦ ?_⟩
        rcases (Filling.pair_mem_pairSep.mp hy).2.2 with ⟨h, _⟩ | ⟨h, _⟩ | ⟨_, rfl⟩ | ⟨h, _⟩
        · exact (hR_L2a h h2a).elim
        · exact (hL1_L2a h h2a).elim
        · rfl
        · exact (hL2a_L2b h2a h).elim
    · refine ⟨zfNat 0,
        Filling.pair_mem_pairSep.mpr
          ⟨hs, zfNat_zero_mem_bump2 hce.ord, .inr (.inr (.inr ⟨h2b, rfl⟩))⟩,
        fun _ hy ↦ ?_⟩
      rcases (Filling.pair_mem_pairSep.mp hy).2.2 with ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ | ⟨_, rfl⟩
      · exact (hR_L2b h h2b).elim
      · exact (hL1_L2b h h2b).elim
      · exact (hL2a_L2b h h2b).elim
      · rfl
  have hr'_R : ∀ {s}, s ∈ R → apply r' s = bump2 (apply r s) := fun {s} hs ↦
    apply_eq_of_mem (isFunction_of_isFunc hr'_fn) (Filling.pair_mem_pairSep.mpr
      ⟨ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl hs))))),
       bump2_strict_mono (hce.ord.mem (hce.rank_mem s (hR_sub hs))) hce.ord
         (hce.rank_mem s (hR_sub hs)),
       .inl ⟨hs, rfl⟩⟩)
  have hr'_L1 : ∀ {s}, s ∈ L1 → apply r' s = zfNat 0 := fun {s} hs ↦
    apply_eq_of_mem (isFunction_of_isFunc hr'_fn) (Filling.pair_mem_pairSep.mpr
      ⟨ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr hs))))),
       zfNat_zero_mem_bump2 hce.ord, .inr (.inl ⟨hs, rfl⟩)⟩)
  have hr'_L2a : ∀ {s}, s ∈ L2a → apply r' s = zfNat 1 := fun {s} hs ↦
    apply_eq_of_mem (isFunction_of_isFunc hr'_fn) (Filling.pair_mem_pairSep.mpr
      ⟨ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr hs))),
       zfNat_one_mem_bump2 hce.ord, .inr (.inr (.inl ⟨hs, rfl⟩))⟩)
  have hr'_L2b : ∀ {s}, s ∈ L2b → apply r' s = zfNat 0 := fun {s} hs ↦
    apply_eq_of_mem (isFunction_of_isFunc hr'_fn) (Filling.pair_mem_pairSep.mpr
      ⟨ZFSet.mem_union.mpr (.inr hs), zfNat_zero_mem_bump2 hce.ord, .inr (.inr (.inr ⟨hs, rfl⟩))⟩)
  -- Helper: build `IsCodeEval` for `C'` inside ANY transitive extension `W ⊇ V`
  -- given `IsCodeEval W (cantorRealsIn W) (zfNat (l + n)) C EW α r` with `dom EW = dom E`.
  have hbuild_W : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], V ⊆ W →
      ∀ {EW}, EW ∈ W → IsCodeEval W (cantorRealsIn W) (zfNat (l + n)) C EW α r →
      dom EW = dom E →
      ∃ E'W ∈ W, IsCodeEval W (cantorRealsIn W) (zfNat n) C' E'W (bump2 α) r' ∧
        dom E'W = D' ∧
        ∀ s ∈ R, ∀ v ∈ tuples W (cantorRealsIn W) (zfNat n),
          v ∈ apply E'W s ↔ concatTuple l n z_l v ∈ apply EW s := by
    intro W _ hVW EW hEWm hceW hdomEW
    let U := tuples W (cantorRealsIn W) (zfNat n)
    have hUW : U ∈ W := tuples_mem _ cantorRealsIn_mem _
      (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
    have hPW : powersetIn W U ∈ W := powersetIn_mem hUW
    have hC'_lbl : ∀ {s y}, s ∈ D' → y ∈ codeLabel (zfNat n) → Label s y →
        ZFSet.pair s y ∈ C' := fun hs hy hl ↦
      Filling.pair_mem_pairSep.mpr ⟨hs, hy, hl⟩
    have h0cl : zfNat.{u} 0 ∈ codeLabel (zfNat n) :=
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))
    have h1cl : zfNat.{u} 1 ∈ codeLabel (zfNat n) :=
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
    have h2cl : ∀ (i : Fin n) {j b}, j ∈ ZFSet.omega.{u} → b ∈ ZFSet.omega.{u} →
        ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i.val) (ZFSet.pair j b)) ∈ codeLabel (zfNat n) :=
      fun i {j b} hj hb ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨h2w,
            ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr i.isLt, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
         zfNat i.val, zfNat_mem_iff.mpr i.isLt, j, hj, b, hb, rfl⟩))
    have hbit_cl : ∀ k, ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0)
        (if k = zfNat 0 then zfNat 0 else zfNat 1))) ∈ codeLabel (zfNat n) := fun k ↦ by
      apply h2cl ⟨0, hn⟩ h0w
      by_cases h0 : k = zfNat 0
      · rw [ite_eq_left h0]; exact h0w
      · rw [ite_eq_right h0]; exact h1w
    -- Explicit closed-form evaluation function `E'W` on `D'`.
    have hcat_def : Definable2 W fun v u ↦
        v ∈ U ∧ u = concatTuple l n z_l v := by
      have hTln : tuples W (cantorRealsIn W) (zfNat (l + n)) ∈ W :=
        tuples_mem _ cantorRealsIn_mem _ (TransitiveModel.trans omega_mem (zfNat_mem_omega (l + n)))
      have hzlW : z_l ∈ tuples W (cantorRealsIn W) (zfNat l) := cantor_tuples_sub hVW l hzl
      have hfin_lt : ∀ (m : ℕ), m ≤ l → Definable1 W fun u ↦
          ∀ i : Fin m, apply u (zfNat i.val) = apply z_l (zfNat i.val) := by
        intro m
        induction m with
        | zero =>
          intro _
          exact (by zfdef : Definable1 W fun _ ↦ True).of_iff fun _ _ ↦
            ⟨fun _ i ↦ Fin.elim0 i, fun _ ↦ trivial⟩
        | succ m ih =>
          intro hm
          have hprev := ih (by omega)
          have hzm : apply z_l (zfNat m) ∈ W :=
            hVW (apply_mem (TransitiveModel.trans (M := V)
                (tuples_mem _ cantorRealsIn_mem _ hlm) hzl)
              (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega m)))
          have hmm : zfNat.{u} m ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega m)
          let c := apply z_l (zfNat m)
          have hcm : c ∈ W := hzm
          have h1d : Definable1 W fun u ↦ apply u (zfNat m) = c :=
            (by have hd := def_app (V := W); zfdef [hd] :
              Definable1 W fun u ↦ c = apply u (zfNat m)).of_iff fun _ _ ↦ eq_comm
          have h : Definable1 W fun u ↦ apply u (zfNat m) = apply z_l (zfNat m) ∧
              ∀ i : Fin m, apply u (zfNat i.val) = apply z_l (zfNat i.val) := by
            zfdef [h1d, hprev]
          exact h.of_iff fun _ _ ↦ ⟨fun ⟨h1, h2⟩ i ↦ by
              by_cases hi : i.val = m
              · rw [hi]; exact h1
              · exact h2 ⟨i.val, by omega⟩,
            fun hall ↦ ⟨hall ⟨m, Nat.lt_succ_self m⟩, fun i ↦ hall i.castSucc⟩⟩
      have hfin_ge : ∀ (m : ℕ), m ≤ n → Definable2 W fun v u ↦
          ∀ i : Fin m, apply u (zfNat (l + i.val)) = apply v (zfNat i.val) := by
        intro m
        induction m with
        | zero =>
          intro _
          exact (by zfdef : Definable2 W fun _ _ ↦ True).of_iff fun _ _ ↦
            ⟨fun _ i ↦ Fin.elim0 i, fun _ ↦ trivial⟩
        | succ m ih =>
          intro hm
          have hprev := ih (by omega)
          have h1m' : zfNat.{u} (l + m) ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega _)
          have h2m' : zfNat.{u} m ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega _)
          have h : Definable2 W fun v u ↦ apply u (zfNat (l + m)) = apply v (zfNat m) ∧
              ∀ i : Fin m, apply u (zfNat (l + i.val)) = apply v (zfNat i.val) := by
            zfdef [hprev, def_app (V := W), app_mem (V := W)]
          exact h.of_iff fun _ _ ↦ ⟨fun ⟨h1, h2⟩ i ↦ by
              by_cases hi : i.val = m
              · rw [hi]; exact h1
              · exact h2 ⟨i.val, by omega⟩,
            fun hall ↦ ⟨hall ⟨m, Nat.lt_succ_self m⟩, fun i ↦ hall i.castSucc⟩⟩
      have hlt_l := hfin_lt l le_rfl
      have hge_n := hfin_ge n le_rfl
      have h : Definable2 W fun v u ↦ v ∈ U ∧ u ∈ tuples W (cantorRealsIn W) (zfNat (l + n)) ∧
          (∀ i : Fin l, apply u (zfNat i.val) = apply z_l (zfNat i.val)) ∧
          (∀ i : Fin n, apply u (zfNat (l + i.val)) = apply v (zfNat i.val)) := by
        zfdef [hlt_l, hge_n]
      refine h.of_iff fun ρ _ ↦ and_congr_right fun hv ↦ ?_
      have hcf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + n))).mp
        (concatTuple_mem_cantor hzlW hv)
      constructor
      · rintro ⟨hu, h1, h2⟩
        have huf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp
          (by exact hv) |> fun _ ↦ (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + n))).mp hu
        refine ZFSet.ext fun w ↦ ⟨fun hw ↦ ?_, fun hw ↦ ?_⟩
        · obtain ⟨a, ha, y, _, rfl⟩ := ZFSet.mem_prod.mp (huf.1 hw)
          obtain ⟨i, rfl⟩ := index_cases ha
          have hy : y = apply (concatTuple l n z_l (ρ 0)) (zfNat i.val) := by
            rw [← apply_eq_of_mem (isFunction_of_isFunc huf) hw]
            by_cases hi : i.val < l
            · rw [apply_concatTuple_lt' hi]; exact h1 ⟨i.val, hi⟩
            · have heq_i : i.val = l + (i.val - l) := by omega
              rw [heq_i, apply_concatTuple_add' (by omega)]; exact h2 ⟨i.val - l, by omega⟩
          exact hy ▸ pair_apply_mem (isFunction_of_isFunc hcf)
            ((dom_eq_of_isFunc hcf).symm ▸ zfNat_mem_iff.mpr i.isLt)
        · obtain ⟨a, ha, y, _, rfl⟩ := ZFSet.mem_prod.mp (hcf.1 hw)
          obtain ⟨i, rfl⟩ := index_cases ha
          have hy : y = apply (ρ 1) (zfNat i.val) := by
            rw [← apply_eq_of_mem (isFunction_of_isFunc hcf) hw]
            by_cases hi : i.val < l
            · rw [apply_concatTuple_lt' hi]; exact (h1 ⟨i.val, hi⟩).symm
            · have heq_i : i.val = l + (i.val - l) := by omega
              rw [heq_i, apply_concatTuple_add' (by omega)]; exact (h2 ⟨i.val - l, by omega⟩).symm
          exact hy ▸ pair_apply_mem (isFunction_of_isFunc huf)
            ((dom_eq_of_isFunc huf).symm ▸ zfNat_mem_iff.mpr i.isLt)
      · intro he; rw [he]
        exact ⟨concatTuple_mem_cantor hzlW hv,
          fun i ↦ apply_concatTuple_lt' i.isLt,
          fun i ↦ apply_concatTuple_add' i.isLt⟩
    have hpull_m : ∀ s ∈ R, ZFSet.sep (fun v ↦ concatTuple l n z_l v ∈ apply EW s) U ∈ W := by
      intro s hs
      have hsW := apply_mem hEWm (hVW (TransitiveModel.trans hDm (hR_sub hs)))
      have hd : Definable1 W fun v ↦
          ∃ u ∈ apply EW s, v ∈ U ∧ u = concatTuple l n z_l v := by zfdef [hcat_def]
      refine (show ZFSet.sep (fun v ↦ concatTuple l n z_l v ∈ apply EW s) U =
          ZFSet.sep (fun v ↦ ∃ u ∈ apply EW s, v ∈ U ∧ u = concatTuple l n z_l v) U from
        ZFSet.ext fun v ↦ by
          simp only [ZFSet.mem_sep]
          exact and_congr_right fun hv ↦
            ⟨fun h ↦ ⟨_, h, hv, rfl⟩, fun ⟨_, hu, _, he⟩ ↦ he ▸ hu⟩) ▸
        sep_mem_of_definable hd hUW
    let ValRel (s B : ZFSet.{u}) : Prop :=
      (s ∈ R ∧ B = ZFSet.sep (fun v ↦ concatTuple l n z_l v ∈ apply EW s) U) ∨
      (s ∈ L1 ∧ ∃ t ∈ TL, ∃ k ∈ ZFSet.omega.{u}, s = snocSeq t k ∧
        B = cylSet W (cantorRealsIn W) (zfNat n) (zfNat 0) (zfNat 0)
          (if k = zfNat 0 then zfNat 0 else zfNat 1)) ∨
      (s ∈ L2a ∧ B = U) ∨
      (s ∈ L2b ∧ ∃ t ∈ FL, ∃ k ∈ ZFSet.omega.{u}, s = snocSeq (snocSeq t (zfNat 0)) k ∧
        B = cylSet W (cantorRealsIn W) (zfNat n) (zfNat 0) (zfNat 0)
          (if k = zfNat 0 then zfNat 0 else zfNat 1))
    let E'W := ZFSet.pairSep ValRel D' (powersetIn W U)
    have hVal_def : Definable2 W ValRel := by
      have h0W : zfNat.{u} 0 ∈ W := hVW h0m
      have hsnW : ∀ a ∈ W, ∀ b ∈ W, snocSeq a b ∈ W := fun _ ha _ hb ↦ snocSeq_mem ha hb
      have hRW : R ∈ W := hVW hR_m
      have hTLW : TL ∈ W := hVW hTL_m
      have hFLW : FL ∈ W := hVW hFL_m
      have hL1W : L1 ∈ W := hVW hL1_m
      have hL2aW : L2a ∈ W := hVW hL2a_m
      have hL2bW : L2b ∈ W := hVW hL2b_m
      have h1_d : Definable2 W fun s B ↦ s ∈ R ∧ ∀ v ∈ W, v ∈ B ↔
          v ∈ U ∧ ∃ u ∈ apply EW s, v ∈ U ∧ u = concatTuple l n z_l v := by
        zfdef [def_app (V := W), app_mem (V := W), hcat_def]
      have h1_iff : Definable2 W fun s B ↦
          s ∈ R ∧ B = ZFSet.sep (fun v ↦ concatTuple l n z_l v ∈ apply EW s) U :=
        h1_d.of_iff fun ρ hρ ↦ and_congr_right fun hs ↦ ⟨fun hall ↦ ZFSet.ext fun v ↦ by
            by_cases hv : v ∈ W
            · exact (hall v hv).trans (by
                simp only [ZFSet.mem_sep]
                exact and_congr_right fun hv' ↦
                  ⟨fun ⟨_, hu, _, he⟩ ↦ he ▸ hu, fun hu ↦ ⟨_, hu, hv', rfl⟩⟩)
            · exact ⟨fun h' ↦ (hv (TransitiveModel.trans (hρ 1) h')).elim,
                fun h' ↦ (hv (TransitiveModel.trans hUW (ZFSet.mem_sep.mp h').1)).elim⟩,
          fun he v _ ↦ by
            rw [he, ZFSet.mem_sep]
            exact and_congr_right fun hv' ↦
              ⟨fun hu ↦ ⟨_, hu, hv', rfl⟩, fun ⟨_, hu, _, he'⟩ ↦ he' ▸ hu⟩⟩
      have hcyl_d : Definable2 W fun k B ↦
          ∀ v ∈ W, v ∈ B ↔ v ∈ U ∧ apply (apply v (zfNat 0)) (zfNat 0) =
            (if k = zfNat 0 then zfNat 0 else zfNat 1) := by
        have h1W : zfNat.{u} 1 ∈ W := hVW h1m
        have h : Definable2 W fun k B ↦
            (k = zfNat 0 ∧ ∀ v ∈ W, v ∈ B ↔ v ∈ U ∧ apply (apply v (zfNat 0)) (zfNat 0) = zfNat 0) ∨
            (k ≠ zfNat 0 ∧ ∀ v ∈ W, v ∈ B ↔
              v ∈ U ∧ apply (apply v (zfNat 0)) (zfNat 0) = zfNat 1) := by
          zfdef [def_app (V := W), app_mem (V := W)]
        exact h.of_iff fun ρ _ ↦ by
          dsimp only; by_cases h0 : ρ 0 = zfNat 0 <;> simp [h0]
      have hcyl_eq : Definable2 W fun k B ↦
          B = cylSet W (cantorRealsIn W) (zfNat n) (zfNat 0) (zfNat 0)
            (if k = zfNat 0 then zfNat 0 else zfNat 1) :=
        hcyl_d.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun v ↦ by
            by_cases hv : v ∈ W
            · exact (hall v hv).trans ⟨fun h ↦ ZFSet.mem_sep.mpr h, fun h ↦ ZFSet.mem_sep.mp h⟩
            · exact ⟨fun h' ↦ (hv (TransitiveModel.trans (hρ 1) h')).elim,
                fun h' ↦ (hv (TransitiveModel.trans hUW (ZFSet.mem_sep.mp h').1)).elim⟩,
          fun he v _ ↦ by rw [he]; exact ZFSet.mem_sep⟩
      zfdef [h1_iff, hcyl_eq, def_snocSeq (V := W), hsnW]
    have hE'W_m : E'W ∈ W := pairSep_mem hVal_def (hVW hD'_m) hPW
    have hcyl_mem_P : ∀ k, cylSet W (cantorRealsIn W) (zfNat n) (zfNat 0) (zfNat 0)
        (if k = zfNat 0 then zfNat 0 else zfNat 1) ∈ powersetIn W U := fun k ↦
      (mem_powersetIn hUW).mpr
        ⟨cylSet_mem_V cantorRealsIn_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
          (hVW h0m) (hVW h0m) (by by_cases h0 : k = zfNat 0 <;> simp [h0, hVW h0m, hVW h1m]),
         ZFSet.sep_subset⟩
    have hE'W_fn : ZFSet.IsFunc D' (powersetIn W U) E'W := by
      refine ⟨Filling.pairSep_subset, fun s hs ↦ ?_⟩
      rcases ZFSet.mem_union.mp hs with h1 | h2b
      · rcases ZFSet.mem_union.mp h1 with h2 | h2a
        · rcases ZFSet.mem_union.mp h2 with hr | hl1
          · refine ⟨ZFSet.sep (fun v ↦ concatTuple l n z_l v ∈ apply EW s) U,
              Filling.pair_mem_pairSep.mpr ⟨hs,
                (mem_powersetIn hUW).mpr ⟨hpull_m s hr, ZFSet.sep_subset⟩, .inl ⟨hr, rfl⟩⟩,
              fun _ hy ↦ ?_⟩
            rcases (Filling.pair_mem_pairSep.mp hy).2.2 with ⟨_, rfl⟩ | ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩
            · rfl
            · exact (hR_L1 hr h).elim
            · exact (hR_L2a hr h).elim
            · exact (hR_L2b hr h).elim
          · obtain ⟨_, t, ht, k, hk, he⟩ := ZFSet.mem_sep.mp hl1
            refine ⟨_, Filling.pair_mem_pairSep.mpr
                ⟨hs, hcyl_mem_P k, .inr (.inl ⟨hl1, t, ht, k, hk, he, rfl⟩)⟩, fun _ hy ↦ ?_⟩
            rcases (Filling.pair_mem_pairSep.mp hy).2.2 with
                ⟨h, _⟩ | ⟨_, t', ht', k', hk', he', rfl⟩ | ⟨h, _⟩ | ⟨h, _⟩
            · exact (hR_L1 h hl1).elim
            · have ht_eq := snocSeq_inj_left (hR_fin t (ZFSet.mem_sep.mp ht).1)
                (hR_fin t' (ZFSet.mem_sep.mp ht').1) hk hk' (he.symm.trans he')
              subst ht_eq
              have hke : k = k' := by
                have hm : ZFSet.pair (dom t) k ∈ snocSeq t k' :=
                  (he.symm.trans he') ▸ ZFSet.mem_insert _ _
                rcases ZFSet.mem_insert_iff.mp hm with hp | hst
                · exact (ZFSet.pair_inj.mp hp).2
                · exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨k, hst⟩)).elim
              rw [hke]
            · exact (hL1_L2a hl1 h).elim
            · exact (hL1_L2b hl1 h).elim
        · refine ⟨U, Filling.pair_mem_pairSep.mpr
              ⟨hs, (mem_powersetIn hUW).mpr ⟨hUW, fun _ h ↦ h⟩, .inr (.inr (.inl ⟨h2a, rfl⟩))⟩,
            fun _ hy ↦ ?_⟩
          rcases (Filling.pair_mem_pairSep.mp hy).2.2 with ⟨h, _⟩ | ⟨h, _⟩ | ⟨_, rfl⟩ | ⟨h, _⟩
          · exact (hR_L2a h h2a).elim
          · exact (hL1_L2a h h2a).elim
          · rfl
          · exact (hL2a_L2b h2a h).elim
      · obtain ⟨_, t, ht, k, hk, he⟩ := ZFSet.mem_sep.mp h2b
        refine ⟨_, Filling.pair_mem_pairSep.mpr
            ⟨hs, hcyl_mem_P k, .inr (.inr (.inr ⟨h2b, t, ht, k, hk, he, rfl⟩))⟩, fun _ hy ↦ ?_⟩
        rcases (Filling.pair_mem_pairSep.mp hy).2.2 with
            ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ | ⟨_, t', ht', k', hk', he', rfl⟩
        · exact (hR_L2b h h2b).elim
        · exact (hL1_L2b h h2b).elim
        · exact (hL2a_L2b h h2b).elim
        · have hs_eq := snocSeq_inj_left
            (snocSeq_isFunc (hR_fin t (ZFSet.mem_sep.mp ht).1) h0w).1
            (snocSeq_isFunc (hR_fin t' (ZFSet.mem_sep.mp ht').1) h0w).1
            hk hk' (he.symm.trans he')
          have hke : k = k' := by
            have hm : ZFSet.pair (dom (snocSeq t (zfNat 0))) k ∈
                snocSeq (snocSeq t' (zfNat 0)) k' := (he.symm.trans he') ▸ ZFSet.mem_insert _ _
            rcases ZFSet.mem_insert_iff.mp (hs_eq ▸ hm) with hp | hst
            · exact (ZFSet.pair_inj.mp hp).2
            · exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨k, hst⟩)).elim
          rw [hke]
    have hE'W_R : ∀ {s}, s ∈ R →
        apply E'W s = ZFSet.sep (fun v ↦ concatTuple l n z_l v ∈ apply EW s) U := fun {s} hs ↦
      apply_eq_of_mem (isFunction_of_isFunc hE'W_fn) (Filling.pair_mem_pairSep.mpr
        ⟨ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl hs))))),
         (mem_powersetIn hUW).mpr ⟨hpull_m s hs, ZFSet.sep_subset⟩, .inl ⟨hs, rfl⟩⟩)
    have hE'W_L1 : ∀ {t k}, t ∈ TL → k ∈ ZFSet.omega.{u} →
        apply E'W (snocSeq t k) = cylSet W (cantorRealsIn W) (zfNat n) (zfNat 0) (zfNat 0)
          (if k = zfNat 0 then zfNat 0 else zfNat 1) := fun {t k} ht hk ↦ by
      have hmem : snocSeq t k ∈ L1 := ZFSet.mem_sep.mpr
        ⟨(snocSeq_isFunc (hR_fin t (ZFSet.mem_sep.mp ht).1) hk).1, t, ht, k, hk, rfl⟩
      exact apply_eq_of_mem (isFunction_of_isFunc hE'W_fn) (Filling.pair_mem_pairSep.mpr
        ⟨ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr hmem))))),
         hcyl_mem_P k, .inr (.inl ⟨hmem, t, ht, k, hk, rfl, rfl⟩)⟩)
    have hE'W_L2a : ∀ {t}, t ∈ FL → apply E'W (snocSeq t (zfNat 0)) = U := fun {t} ht ↦ by
      have hmem : snocSeq t (zfNat 0) ∈ L2a := ZFSet.mem_sep.mpr
        ⟨(snocSeq_isFunc (hR_fin t (ZFSet.mem_sep.mp ht).1) h0w).1, t, ht, rfl⟩
      exact apply_eq_of_mem (isFunction_of_isFunc hE'W_fn) (Filling.pair_mem_pairSep.mpr
        ⟨ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr hmem))),
         (mem_powersetIn hUW).mpr ⟨hUW, fun _ h ↦ h⟩, .inr (.inr (.inl ⟨hmem, rfl⟩))⟩)
    have hE'W_L2b : ∀ {t k}, t ∈ FL → k ∈ ZFSet.omega.{u} →
        apply E'W (snocSeq (snocSeq t (zfNat 0)) k) =
          cylSet W (cantorRealsIn W) (zfNat n) (zfNat 0) (zfNat 0)
            (if k = zfNat 0 then zfNat 0 else zfNat 1) := fun {t k} ht hk ↦ by
      have hmem : snocSeq (snocSeq t (zfNat 0)) k ∈ L2b := ZFSet.mem_sep.mpr
        ⟨(snocSeq_isFunc (snocSeq_isFunc (hR_fin t (ZFSet.mem_sep.mp ht).1) h0w).1 hk).1,
         t, ht, k, hk, rfl⟩
      exact apply_eq_of_mem (isFunction_of_isFunc hE'W_fn) (Filling.pair_mem_pairSep.mpr
        ⟨ZFSet.mem_union.mpr (.inr hmem), hcyl_mem_P k,
         .inr (.inr (.inr ⟨hmem, t, ht, k, hk, rfl, rfl⟩))⟩)
    have hdomE' : dom E'W = D' := dom_eq_of_isFunc hE'W_fn
    have hdomr' : dom r' = D' := dom_eq_of_isFunc hr'_fn
    have hzlW : z_l ∈ tuples W (cantorRealsIn W) (zfNat l) := cantor_tuples_sub hVW l hzl
    have htop_union : ZFSet.sep (fun v ↦ ∃ k ∈ ZFSet.omega.{u},
        v ∈ cylSet W (cantorRealsIn W) (zfNat n) (zfNat 0) (zfNat 0)
          (if k = zfNat 0 then zfNat 0 else zfNat 1)) U = U := by
      ext v; simp only [ZFSet.mem_sep]; refine ⟨And.left, fun hv ↦ ⟨hv, ?_⟩⟩
      have hvf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp hv
      have hxf := (mem_cantorRealsIn.mp (apply_mem_codomain hvf (zfNat_mem_iff.mpr hn))).2
      have hb := apply_mem_codomain hxf (zfNat_mem_omega 0)
      obtain ⟨bm, hbm, hbeq⟩ := mem_zfNat_nat_iff.mp hb
      by_cases h0 : bm = 0
      · exact ⟨zfNat 0, h0w, ZFSet.mem_sep.mpr ⟨hv, by rw [ite_eq_left rfl, hbeq, h0]⟩⟩
      · have h1 : bm = 1 := by omega
        exact ⟨zfNat 1, h1w, ZFSet.mem_sep.mpr ⟨hv, by rw [ite_eq_right stag_ne01.symm, hbeq, h1]⟩⟩
    refine ⟨E'W, hE'W_m,
      ⟨hba_ord, isFunction_of_isFunc hE'W_fn, isFunction_of_isFunc hr'_fn,
       hdomr'.trans hdomE'.symm,
       fun s hs ↦ apply_mem_codomain hr'_fn (hdomE' ▸ hs), fun s hs ↦ ?_⟩,
      hdomE', fun s hs v hv ↦ by rw [hE'W_R hs, ZFSet.mem_sep, and_iff_right hv]⟩
    have hsD' : s ∈ D' := hdomE' ▸ hs
    rcases ZFSet.mem_union.mp hsD' with h1 | hs2b
    · rcases ZFSet.mem_union.mp h1 with h2 | hs2a
      · rcases ZFSet.mem_union.mp h2 with hsR | hsL1
        · have hsE : s ∈ dom E := hR_sub hsR
          have hsEW : s ∈ dom EW := hdomEW.symm ▸ hsE
          rcases hce.node s hsE with ⟨i, hi, j, hj, b, hb, hC_s, _⟩ |
              ⟨hC_s, hsn, hrk, _⟩ | ⟨hC_s, hsn, _⟩
          · -- Cylinder leaf in `R`: split `i < l` vs `i ≥ l`.
            obtain ⟨im, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (l + n)) hi)
            have him_lt : im < l + n := zfNat_mem_iff.mp hi
            have hEW_s : apply EW s =
                cylSet W (cantorRealsIn W) (zfNat (l + n)) (zfNat im) j b := by
              rcases hceW.node s hsEW with ⟨i', _, j', _, b', _, hC₂, hE₂⟩ |
                  ⟨hC₂, _, _, _⟩ | ⟨hC₂, _, _⟩
              · obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp (hdet s _ _ hC_s hC₂)
                obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp hp
                obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
                exact hE₂
              · exact (stag_ne02 (hdet s _ _ hC₂ hC_s)).elim
              · exact (stag_ne12 (hdet s _ _ hC₂ hC_s)).elim
            by_cases hlt : im < l
            · by_cases hbit : apply (apply z_l (zfNat im)) j = b
              · have hsTL : s ∈ TL := ZFSet.mem_sep.mpr
                  ⟨hsR, zfNat im, zfNat_mem_iff.mpr hlt, j, hj, b, hb, hC_s, hbit⟩
                right; right
                refine ⟨hC'_lbl hsD' h1cl (.inl ⟨hsR, .inr (.inr (.inl ⟨rfl, hsTL⟩))⟩),
                  fun k hk ↦ ?_, ?_⟩
                · have hsnL1 : snocSeq s k ∈ L1 :=
                    ZFSet.mem_sep.mpr ⟨(snocSeq_isFunc (hR_fin s hsR) hk).1, s, hsTL, k, hk, rfl⟩
                  refine ⟨hdomE'.symm ▸ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr
                      (.inl (ZFSet.mem_union.mpr (.inr hsnL1))))), ?_⟩
                  rw [hr'_L1 hsnL1, hr'_R hsR]
                  exact zfNat_zero_mem_bump2 (hce.ord.mem (hce.rank_mem s hsE))
                · rw [hE'W_R hsR, hEW_s]
                  have heq_l : ZFSet.sep (fun v ↦ concatTuple l n z_l v ∈
                      cylSet W (cantorRealsIn W) (zfNat (l + n)) (zfNat im) j b) U = U := by
                    ext v; simp only [cylSet, ZFSet.mem_sep]
                    exact ⟨And.left, fun hv ↦ ⟨hv, concatTuple_mem_cantor hzlW hv, by
                      rw [apply_concatTuple_lt' hlt]; exact hbit⟩⟩
                  rw [heq_l, ← htop_union]
                  exact ZFSet.ext fun v ↦ by
                    simp only [ZFSet.mem_sep]
                    exact and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦ by
                      rw [hE'W_L1 hsTL hk]
              · have hsFL : s ∈ FL := ZFSet.mem_sep.mpr
                  ⟨hsR, zfNat im, zfNat_mem_iff.mpr hlt, j, hj, b, hb, hC_s, hbit⟩
                have hsn2a : snocSeq s (zfNat 0) ∈ L2a :=
                  ZFSet.mem_sep.mpr ⟨(snocSeq_isFunc (hR_fin s hsR) h0w).1, s, hsFL, rfl⟩
                right; left
                refine ⟨hC'_lbl hsD' h0cl (.inl ⟨hsR, .inr (.inr (.inr (.inl ⟨rfl, hsFL⟩)))⟩),
                  hdomE'.symm ▸ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr hsn2a))),
                  by rw [hr'_L2a hsn2a, hr'_R hsR]
                     exact zfNat_one_mem_bump2 (hce.ord.mem (hce.rank_mem s hsE)),
                  by rw [hE'W_R hsR, hEW_s, hE'W_L2a hsFL]
                     ext v; simp only [cylSet, CaptureTraces.mem_neg, ZFSet.mem_sep]
                     exact ⟨fun ⟨_, _, he⟩ ↦ (hbit (by rwa [apply_concatTuple_lt' hlt] at he)).elim,
                       fun ⟨hv, hn'⟩ ↦ (hn' hv).elim⟩⟩
            · -- Shifted cylinder `im ≥ l`.
              let idx : Fin n := ⟨im - l, by omega⟩
              have hidx_eq : l + idx.val = im := by dsimp [idx]; omega
              left
              refine ⟨zfNat idx.val, zfNat_mem_iff.mpr idx.isLt, j, hj, b, hb,
                hC'_lbl hsD' (h2cl idx hj hb)
                  (.inl ⟨hsR, .inr (.inr (.inr (.inr ⟨idx, j, hj, b, hb, hidx_eq ▸ hC_s, rfl⟩)))⟩),
                ?_⟩
              rw [hE'W_R hsR, hEW_s]
              ext v; simp only [cylSet, ZFSet.mem_sep]
              exact and_congr_right fun hv ↦ by
                rw [and_iff_right (concatTuple_mem_cantor hzlW hv),
                  ← hidx_eq, apply_concatTuple_add' idx.isLt]
          · -- Negation node in `R`.
            have hnl : ¬ IsLeaf s := fun ⟨_, _, _, _, _, _, hc⟩ ↦ stag_ne02 (hdet s _ _ hC_s hc)
            have hsnR : snocSeq s (zfNat 0) ∈ R := hR_snoc hsR hnl h0w hsn
            have hEW_s : apply EW s = CaptureTraces.neg (tuples W (cantorRealsIn W) (zfNat (l + n)))
                (apply EW (snocSeq s (zfNat 0))) := by
              rcases hceW.node s hsEW with ⟨_, _, _, _, _, _, hC₂, _⟩ |
                  ⟨_, _, _, hE₂⟩ | ⟨hC₂, _, _⟩
              · exact (stag_ne02 (hdet s _ _ hC_s hC₂)).elim
              · exact hE₂
              · exact (stag_ne01 (hdet s _ _ hC_s hC₂)).elim
            right; left
            refine ⟨hC'_lbl hsD' h0cl (.inl ⟨hsR, .inl ⟨rfl, hC_s⟩⟩),
              hdomE'.symm ▸ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr
                (.inl (ZFSet.mem_union.mpr (.inl hsnR))))),
              by rw [hr'_R hsnR, hr'_R hsR]
                 exact bump2_strict_mono (hce.ord.mem (hce.rank_mem _ hsn))
                   (hce.ord.mem (hce.rank_mem s hsE)) hrk,
              by rw [hE'W_R hsR, hE'W_R hsnR, hEW_s]
                 ext v; simp only [CaptureTraces.mem_neg, ZFSet.mem_sep]
                 exact and_congr_right fun hv ↦ by
                   rw [and_iff_right (concatTuple_mem_cantor hzlW hv)]
                   exact not_congr (and_iff_right hv).symm⟩
          · -- Union node in `R`.
            have hnl : ¬ IsLeaf s := fun ⟨_, _, _, _, _, _, hc⟩ ↦ stag_ne12 (hdet s _ _ hC_s hc)
            have hEW_s : apply EW s = ZFSet.sep
                (fun u ↦ ∃ k ∈ ZFSet.omega.{u}, u ∈ apply EW (snocSeq s k))
                (tuples W (cantorRealsIn W) (zfNat (l + n))) := by
              rcases hceW.node s hsEW with ⟨_, _, _, _, _, _, hC₂, _⟩ |
                  ⟨hC₂, _, _, _⟩ | ⟨_, _, hE₂⟩
              · exact (stag_ne12 (hdet s _ _ hC_s hC₂)).elim
              · exact (stag_ne01 (hdet s _ _ hC₂ hC_s)).elim
              · exact hE₂
            right; right
            refine ⟨hC'_lbl hsD' h1cl (.inl ⟨hsR, .inr (.inl ⟨rfl, hC_s⟩)⟩),
              fun k hk ↦ ?_, ?_⟩
            · have hsnR : snocSeq s k ∈ R := hR_snoc hsR hnl hk (hsn k hk).1
              refine ⟨hdomE'.symm ▸ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr
                  (.inl (ZFSet.mem_union.mpr (.inl hsnR))))), ?_⟩
              rw [hr'_R hsnR, hr'_R hsR]
              exact bump2_strict_mono (hce.ord.mem (hce.rank_mem _ (hsn k hk).1))
                (hce.ord.mem (hce.rank_mem s hsE)) (hsn k hk).2
            · rw [hE'W_R hsR, hEW_s]
              ext v; simp only [ZFSet.mem_sep]
              exact and_congr_right fun hv ↦ by
                rw [and_iff_right (concatTuple_mem_cantor hzlW hv)]
                exact exists_congr fun k ↦ and_congr_right fun hk ↦ by
                  rw [hE'W_R (hR_snoc hsR hnl hk (hsn k hk).1), ZFSet.mem_sep, and_iff_right hv]
        · -- `s ∈ L1`
          obtain ⟨_, t, ht, k, hk, rfl⟩ := ZFSet.mem_sep.mp hsL1
          left
          refine ⟨zfNat 0, zfNat_mem_iff.mpr hn, zfNat 0, h0w,
            if k = zfNat 0 then zfNat 0 else zfNat 1,
            by by_cases h0 : k = zfNat 0 <;> simp [h0, h0w, h1w],
            hC'_lbl hsD' (hbit_cl k) (.inr (.inl ⟨hsL1, t, ht, k, hk, rfl, rfl⟩)),
            hE'W_L1 ht hk⟩
      · -- `s ∈ L2a`
        obtain ⟨_, t, ht, rfl⟩ := ZFSet.mem_sep.mp hs2a
        right; right
        refine ⟨hC'_lbl hsD' h1cl (.inr (.inr (.inl ⟨hs2a, rfl⟩))),
          fun k hk ↦ ?_, ?_⟩
        · have hsnL2b : snocSeq (snocSeq t (zfNat 0)) k ∈ L2b := ZFSet.mem_sep.mpr
            ⟨(snocSeq_isFunc (snocSeq_isFunc (hR_fin t (ZFSet.mem_sep.mp ht).1) h0w).1 hk).1,
             t, ht, k, hk, rfl⟩
          refine ⟨hdomE'.symm ▸ ZFSet.mem_union.mpr (.inr hsnL2b), ?_⟩
          rw [hr'_L2b hsnL2b, hr'_L2a hs2a]; exact zfNat_mem_iff.mpr (by omega)
        · rw [hE'W_L2a ht, ← htop_union]
          exact ZFSet.ext fun v ↦ by
            simp only [ZFSet.mem_sep]
            exact and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦ by
              rw [hE'W_L2b ht hk]
    · -- `s ∈ L2b`
      obtain ⟨_, t, ht, k, hk, rfl⟩ := ZFSet.mem_sep.mp hs2b
      left
      refine ⟨zfNat 0, zfNat_mem_iff.mpr hn, zfNat 0, h0w,
        if k = zfNat 0 then zfNat 0 else zfNat 1,
        by by_cases h0 : k = zfNat 0 <;> simp [h0, h0w, h1w],
        hC'_lbl hsD' (hbit_cl k) (.inr (.inr (.inr ⟨hs2b, t, ht, k, hk, rfl, rfl⟩))),
        hE'W_L2b ht hk⟩
  -- Instantiate in `V` first to get `A' ∈ V` and `HasEval V ...`.
  obtain ⟨E'V, hE'Vm, hce'V, hdom'V, -⟩ :=
    hbuild_W V (fun _ h ↦ h) hEm hce rfl
  have h0D' : (∅ : ZFSet.{u}) ∈ D' :=
    ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl h0R)))))
  refine ⟨C', hC'_m, hC'_sub, apply E'V ∅, apply_mem hE'Vm (empty_mem V),
    ⟨hC'_sub, hdet', E'V, hE'Vm, bump2 α, hba_m, r', hr'_m, hce'V, hdom'V.symm ▸ h0D', rfl⟩,
    fun W _ hVW v hv ↦ ?_⟩
  obtain ⟨EW, hEWm, hceW, hdomEW⟩ :=
    isCodeEval_cantor_lift hVW hdet hC hEm hαm hrm hce
  obtain ⟨E'W, hE'Wm, hce'W, hdom'W, hiff⟩ := hbuild_W W hVW hEWm hceW hdomEW
  have h0EW : (∅ : ZFSet.{u}) ∈ dom EW := hdomEW.symm ▸ hd0
  have h0E'W : (∅ : ZFSet.{u}) ∈ dom E'W := hdom'W.symm ▸ h0D'
  have hev'W : HasEval W (cantorRealsIn W) (zfNat n) C' (apply E'W ∅) :=
    ⟨hC'_sub, hdet', E'W, hE'Wm, bump2 α, hVW hba_m, r', hVW hr'_m, hce'W, h0E'W, rfl⟩
  have hevW : HasEval W (cantorRealsIn W) (zfNat (l + n)) C (apply EW ∅) :=
    ⟨hCsub, hdet, EW, hEWm, α, hVW hαm, r, hVW hrm, hceW, h0EW, rfl⟩
  rw [evalCodeOn_iff_of_hasEval hev'W, evalCodeOn_iff_of_hasEval hevW]
  exact hiff ∅ h0R v hv

end TopologyByExample.Forcing.CaptureTheta
