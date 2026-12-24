/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.ReadTableTower
public import TopologyByExample.Forcing.CaptureTheta.FanCodeSeq

/-!
# Tail substitution of deterministic Borel codes by a ground bit table

Given `0 < n`, `0 < k`, a deterministic Cantor Borel code `C` of arity `n + k`
in `V`, and a `V`-internal table `g : zfNat k × ω → powersetIn V (codeBase n)`
where every `g(i, j)` evaluates on Cantor space in `V`, we construct a
deterministic Cantor Borel code `substTailCode n k g C` of arity `n` in `V`
evaluating in every transitive extension `W ⊇ V` at every
`u ∈ tuples W (cantorRealsIn W) (zfNat n)` to:

> `evalCodeOn W (n + k) C (concatTuple n k u (bitTuple g W n k u))`

where `bitTuple g W n k u (i)(j) = if evalCodeOn W n (g i j) u then 1 else 0`.

This is the exact dual of `ReadTableTower.substFirstCode` and powers
`familyLift_large_transfer_pos` in `FanStepBuild.lean`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureBorelStep

/-! ### 1. Finite-sequence concatenation `appendSeq` and `subNat` helpers -/

private theorem subNat_add_st {l n j : ℕ} (hj : j < n) :
    subNat.{u} l n (zfNat (l + j)) = zfNat j := by
  have hex : ∃ a : Fin n, zfNat.{u} (l + j) = zfNat (l + a.val) := ⟨⟨j, hj⟩, rfl⟩
  unfold subNat; rw [dite_eq_left hex]
  have := zfNat_injective hex.choose_spec
  congr 1; omega

private theorem subNat_mem_st {l n : ℕ} {i : ZFSet.{u}} (hi : i ∈ zfNat (l + n))
    (hnl : i ∉ zfNat l) : subNat l n i ∈ zfNat n := by
  obtain ⟨m, hm⟩ := index_cases hi
  have hge : l ≤ m.val := by
    by_contra h; exact hnl (hm ▸ zfNat_mem_iff.mpr (by omega))
  have he : m.val = l + (m.val - l) := by omega
  rw [hm, he, subNat_add_st (by omega)]
  exact zfNat_mem_iff.mpr (by omega)

private theorem def_subNat_st {V : Set ZFSet.{u}} [TransitiveModel V] (l n : ℕ) :
    Definable2 V fun i i' ↦ i ∈ zfNat.{u} (l + n) ∧ i ∉ zfNat l ∧ i' = subNat l n i := by
  have hstep : ∀ d : ℕ, d ≤ n →
      Definable2 V fun i i' ↦ ∃ j : ℕ, j < d ∧ i = zfNat (l + j) ∧ i' = zfNat j := by
    intro d hd
    induction d with
    | zero => exact (show Definable2 V fun _ _ ↦ False by zfdef).of_iff fun _ _ ↦ by simp
    | succ d ih =>
      have _ : zfNat.{u} (l + d) ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega (l + d))
      have _ : zfNat.{u} d ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega d)
      exact ((ih (Nat.le_of_succ_le hd)).or (by zfdef : Definable2 V fun i i' ↦
          i = zfNat (l + d) ∧ i' = zfNat d)).of_iff fun _ _ ↦ by
        constructor
        · rintro (⟨j, hj, h1, h2⟩ | ⟨h1, h2⟩)
          · exact ⟨j, Nat.lt_succ_of_lt hj, h1, h2⟩
          · exact ⟨d, Nat.lt_succ_self d, h1, h2⟩
        · rintro ⟨j, hj, h1, h2⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hlt | rfl
          · exact .inl ⟨j, hlt, h1, h2⟩
          · exact .inr ⟨h1, h2⟩
  refine (hstep n le_rfl).of_iff fun ρ _ ↦ ?_
  constructor
  · rintro ⟨j, hj, h1, h2⟩
    rw [h1, h2]
    exact ⟨zfNat_mem_iff.mpr (by omega),
      fun h ↦ by have := zfNat_mem_iff.mp h; omega, (subNat_add_st hj).symm⟩
  · rintro ⟨hi, hnl, h1⟩
    obtain ⟨m, hm⟩ := index_cases hi
    have hge : l ≤ m.val := by
      by_contra h; exact hnl (hm ▸ zfNat_mem_iff.mpr (by omega))
    have he : m.val = l + (m.val - l) := by omega
    exact ⟨m.val - l, by omega, hm.trans (congrArg zfNat he),
      h1.trans (by rw [hm, he, subNat_add_st (by omega)]; congr 1; omega)⟩

/-- Concatenate two finite `ω`-sequences `s, u ∈ finSeqs ω`. -/
def appendSeq (s u : ZFSet.{u}) : ZFSet.{u} :=
  s ∪ ZFSet.pairSep (fun i b ↦ ∃ j ∈ dom u, i = ordAdd (dom s) j ∧ b = apply u j)
    (ordAdd (dom s) (dom u)) ZFSet.omega.{u}

/-- `appendSeq s u` is a finite sequence in `finSeqs ω`. -/
theorem appendSeq_mem_finSeqs {s u : ZFSet.{u}}
    (hs : s ∈ finSeqs ZFSet.omega.{u}) (hu : u ∈ finSeqs ZFSet.omega.{u}) :
    appendSeq s u ∈ finSeqs ZFSet.omega.{u} := by
  obtain ⟨ls, hls, hsf⟩ := mem_finSeqs.mp hs
  obtain ⟨lu, hlu, huf⟩ := mem_finSeqs.mp hu
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp hls
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hlu
  have hds : dom s = zfNat a := dom_eq_of_isFunc hsf
  have hdu : dom u = zfNat b := dom_eq_of_isFunc huf
  refine mem_finSeqs.mpr ⟨zfNat (a + b), zfNat_mem_omega _, ?_, fun i hi ↦ ?_⟩
  · intro z hz
    rcases ZFSet.mem_union.mp hz with h1 | h2
    · obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 h1)
      obtain ⟨i', rfl⟩ := index_cases hi
      exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (by omega), hy⟩
    · obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset h2)
      rw [hds, hdu, ordAdd_zfNat] at hi
      exact ZFSet.pair_mem_prod.mpr ⟨hi, hy⟩
  · obtain ⟨m, hm⟩ := index_cases hi
    rw [hm]
    by_cases hlt : m.val < a
    · have him : zfNat.{u} m.val ∈ zfNat a := zfNat_mem_iff.mpr hlt
      obtain ⟨y, hy, hyu⟩ := hsf.2 _ him
      refine ⟨y, ZFSet.mem_union.mpr (.inl hy), fun y' hy' ↦ ?_⟩
      rcases ZFSet.mem_union.mp hy' with h1 | h2
      · exact hyu y' h1
      · obtain ⟨i₀, _, y₀, _, hp, j, hj, he, -⟩ := ZFSet.mem_pairSep.mp h2
        rw [hdu] at hj; obtain ⟨j', hj'⟩ := index_cases hj
        rw [hds, hj', ordAdd_zfNat] at he
        have h1e : zfNat.{u} m.val = zfNat (a + j'.val) :=
          (ZFSet.pair_inj.mp hp).1.trans he
        have := zfNat_injective h1e; omega
    · have hj : zfNat.{u} (m.val - a) ∈ dom u := hdu ▸ zfNat_mem_iff.mpr (by omega)
      have he : zfNat.{u} m.val = ordAdd (dom s) (zfNat (m.val - a)) := by
        rw [hds, ordAdd_zfNat]; exact congrArg zfNat (by omega)
      have hy_m : ZFSet.pair (zfNat m.val) (apply u (zfNat (m.val - a))) ∈ appendSeq s u :=
        ZFSet.mem_union.mpr (.inr (Filling.pair_mem_pairSep.mpr
          ⟨by rw [hds, hdu, ordAdd_zfNat]; exact hm ▸ hi,
           apply_mem_codomain huf (hdu ▸ hj), zfNat (m.val - a), hj, he, rfl⟩))
      refine ⟨_, hy_m, fun y' hy' ↦ ?_⟩
      rcases ZFSet.mem_union.mp hy' with h1 | h2
      · obtain ⟨i', hi', _, _, hp⟩ := ZFSet.mem_prod.mp (hsf.1 h1)
        have := zfNat_mem_iff.mp ((ZFSet.pair_inj.mp hp).1 ▸ hi'); omega
      · obtain ⟨i₀, _, y₀, _, hp, j, hj', he', hye⟩ := ZFSet.mem_pairSep.mp h2
        rw [hdu] at hj'; obtain ⟨j', hj'⟩ := index_cases hj'
        rw [hds, hj', ordAdd_zfNat] at he'
        have h1e : zfNat.{u} m.val = zfNat (a + j'.val) :=
          (ZFSet.pair_inj.mp hp).1.trans he'
        have hje : m.val - a = j'.val := by
          have := zfNat_injective h1e; omega
        rw [(ZFSet.pair_inj.mp hp).2, hye, hj', hje]

/-- `dom (appendSeq s u) = ordAdd (dom s) (dom u)` on `finSeqs ω`. -/
theorem dom_appendSeq {s u : ZFSet.{u}}
    (hs : s ∈ finSeqs ZFSet.omega.{u}) (hu : u ∈ finSeqs ZFSet.omega.{u}) :
    dom (appendSeq s u) = ordAdd (dom s) (dom u) := by
  obtain ⟨ls, hls, hsf⟩ := mem_finSeqs.mp hs
  obtain ⟨lu, hlu, huf⟩ := mem_finSeqs.mp hu
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp hls
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hlu
  have hds : dom s = zfNat a := dom_eq_of_isFunc hsf
  have hdu : dom u = zfNat b := dom_eq_of_isFunc huf
  rw [hds, hdu, ordAdd_zfNat]
  ext i; rw [mem_dom]
  constructor
  · rintro ⟨y, hy⟩
    rcases ZFSet.mem_union.mp hy with h1 | h2
    · obtain ⟨i', hi', _, _, hp⟩ := ZFSet.mem_prod.mp (hsf.1 h1)
      have h1e := (ZFSet.pair_inj.mp hp).1
      obtain ⟨j', hj'⟩ := index_cases (h1e ▸ hi')
      exact hj' ▸ zfNat_mem_iff.mpr (by omega)
    · obtain ⟨i', hi', _, _, hp⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset h2)
      rw [hds, hdu, ordAdd_zfNat] at hi'
      exact (ZFSet.pair_inj.mp hp).1 ▸ hi'
  · intro hi
    obtain ⟨m, rfl⟩ := index_cases hi
    by_cases hlt : m.val < a
    · obtain ⟨y, hy, -⟩ := hsf.2 _ (zfNat_mem_iff.mpr hlt)
      exact ⟨y, ZFSet.mem_union.mpr (.inl hy)⟩
    · have hj : zfNat.{u} (m.val - a) ∈ dom u := hdu ▸ zfNat_mem_iff.mpr (by omega)
      have he : zfNat.{u} m.val = ordAdd (dom s) (zfNat (m.val - a)) := by
        rw [hds, ordAdd_zfNat]; exact congrArg zfNat (by omega)
      exact ⟨_, ZFSet.mem_union.mpr (.inr (Filling.pair_mem_pairSep.mpr
        ⟨by rw [hds, hdu, ordAdd_zfNat]; exact hi,
         apply_mem_codomain huf (hdu ▸ hj), zfNat (m.val - a), hj, he, rfl⟩))⟩

/-- `appendSeq s ∅ = s`. -/
theorem appendSeq_empty (s : ZFSet.{u}) : appendSeq s ∅ = s := by
  unfold appendSeq
  ext z; rw [ZFSet.mem_union]
  refine ⟨fun h ↦ h.elim id fun h2 ↦ ?_, Or.inl⟩
  obtain ⟨-, -, -, -, -, j, hj, -⟩ := ZFSet.mem_pairSep.mp h2
  obtain ⟨y, hy⟩ := mem_dom.mp hj
  exact (ZFSet.notMem_empty _ hy).elim

/-- `appendSeq s (snocSeq u m) = snocSeq (appendSeq s u) m` for `s, u ∈ finSeqs ω`, `m ∈ ω`. -/
theorem appendSeq_snoc {s u m : ZFSet.{u}}
    (hs : s ∈ finSeqs ZFSet.omega.{u}) (hu : u ∈ finSeqs ZFSet.omega.{u})
    (hm : m ∈ ZFSet.omega.{u}) :
    appendSeq s (snocSeq u m) = snocSeq (appendSeq s u) m := by
  obtain ⟨ls, hls, hsf⟩ := mem_finSeqs.mp hs
  obtain ⟨lu, hlu, huf⟩ := mem_finSeqs.mp hu
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp hls
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hlu
  have hds : dom s = zfNat a := dom_eq_of_isFunc hsf
  have hdu : dom u = zfNat b := dom_eq_of_isFunc huf
  have hsn_dom : dom (snocSeq u m) = zfNat (b + 1) := by
    rw [dom_snocSeq, hdu]; rfl
  have hsn_f : IsFunction (snocSeq u m) :=
    ⟨fun z hz ↦ by
        rcases ZFSet.mem_insert_iff.mp hz with rfl | hzu
        · exact ⟨_, _, rfl⟩
        · exact (isFunction_of_isFunc huf).1 z hzu,
     fun i y₁ y₂ h1 h2 ↦ by
        rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1 <;>
        rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
        · exact (ZFSet.pair_inj.mp h1).2.trans (ZFSet.pair_inj.mp h2).2.symm
        · have hi := (ZFSet.pair_inj.mp h1).1
          exact (ZFSet.mem_irrefl (dom u) (mem_dom.mpr ⟨y₂, hi ▸ h2⟩)).elim
        · have hi := (ZFSet.pair_inj.mp h2).1
          exact (ZFSet.mem_irrefl (dom u) (mem_dom.mpr ⟨y₁, hi ▸ h1⟩)).elim
        · exact (isFunction_of_isFunc huf).2 i y₁ y₂ h1 h2⟩
  have hmem_app : ∀ {x y : ZFSet.{u}}, y ∈ finSeqs ZFSet.omega.{u} →
      ∀ {z : ZFSet.{u}}, z ∈ appendSeq x y ↔
        z ∈ x ∨ ∃ i ∈ ordAdd (dom x) (dom y), ∃ b ∈ ZFSet.omega.{u},
          z = ZFSet.pair i b ∧ ∃ j ∈ dom y, i = ordAdd (dom x) j ∧ b = apply y j :=
    fun _ ↦ by unfold appendSeq; exact ZFSet.mem_union.trans (or_congr_right ZFSet.mem_pairSep)
  have hmem_sn : ∀ {x c z : ZFSet.{u}}, z ∈ snocSeq x c ↔
      z = ZFSet.pair (dom x) c ∨ z ∈ x := fun {_ _ _} ↦ ZFSet.mem_insert_iff
  ext z
  rw [hmem_app (mem_finSeqs.mpr ⟨zfNat (b + 1), zfNat_mem_omega _,
        by
          have : dom (snocSeq u m) = zfNat (b + 1) := hsn_dom
          refine ⟨fun w hw ↦ ?_, fun i hi ↦ ?_⟩
          · rcases hmem_sn.mp hw with rfl | hwu
            · exact ZFSet.pair_mem_prod.mpr ⟨hdu ▸ zfNat_mem_iff.mpr (by omega), hm⟩
            · obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (huf.1 hwu)
              obtain ⟨i', rfl⟩ := index_cases hi
              exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (by omega), hy⟩
          · obtain ⟨i', rfl⟩ := index_cases hi
            rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ i'.isLt) with hlt | heq
            · obtain ⟨y, hy, hyu⟩ := huf.2 _ (zfNat_mem_iff.mpr hlt)
              refine ⟨y, hmem_sn.mpr (.inr hy), fun y' hy' ↦ ?_⟩
              rcases hmem_sn.mp hy' with he | hys
              · have := hdu ▸ (ZFSet.pair_inj.mp he).1
                have := zfNat_mem_iff.mp (this ▸ zfNat_mem_iff.mpr hlt); omega
              · exact hyu y' hys
            · refine ⟨m, hmem_sn.mpr (.inl (by rw [hdu, heq])), fun y' hy' ↦ ?_⟩
              rcases hmem_sn.mp hy' with he | hys
              · exact (ZFSet.pair_inj.mp he).2
              · have := mem_dom.mpr ⟨y', hys⟩
                rw [hdu] at this
                have := zfNat_mem_iff.mp (heq ▸ this); omega⟩),
    hmem_sn, hmem_app hu]
  constructor
  · rintro (h1 | ⟨i, _, y, hy, hz, j, hj, hei, hye⟩)
    · exact .inr (.inl h1)
    · rw [hsn_dom] at hj
      obtain ⟨j', hj'⟩ := index_cases hj
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ j'.isLt) with hlt | heq
      · have hju : zfNat.{u} j'.val ∈ dom u := hdu ▸ zfNat_mem_iff.mpr hlt
        have hap : apply (snocSeq u m) (zfNat j'.val) = apply u (zfNat j'.val) :=
          apply_eq_of_mem hsn_f (hmem_sn.mpr (.inr
            (pair_apply_mem (isFunction_of_isFunc huf) hju)))
        refine .inr (.inr ⟨ordAdd (dom s) (zfNat j'.val), ?_, y, hy, ?_,
          zfNat j'.val, hju, rfl, hye.trans (by rw [hj', hap])⟩)
        · rw [hds, hdu, ordAdd_zfNat, ordAdd_zfNat]; exact zfNat_mem_iff.mpr (by omega)
        · rw [hz, hei, hj']
      · have hap : apply (snocSeq u m) (zfNat j'.val) = m :=
          apply_eq_of_mem hsn_f (hmem_sn.mpr (.inl (by rw [heq, hdu])))
        exact .inl (by rw [hz, hei, hj', dom_appendSeq hs hu, hds, hdu, heq, hye, hj', hap])
  · rintro (rfl | h1 | ⟨i, _, y, hy, hz, j, hj, hei, hye⟩)
    · refine .inr ⟨dom (appendSeq s u), ?_, m, hm, rfl, dom u, ?_, ?_, ?_⟩
      · rw [dom_appendSeq hs hu, hds, hdu, hsn_dom, ordAdd_zfNat, ordAdd_zfNat]
        exact zfNat_mem_iff.mpr (by omega)
      · rw [hsn_dom, hdu]; exact zfNat_mem_iff.mpr (by omega)
      · exact dom_appendSeq hs hu
      · exact (apply_eq_of_mem hsn_f (hmem_sn.mpr (.inl rfl))).symm
    · exact .inl h1
    · have hjs : j ∈ dom (snocSeq u m) := by rw [dom_snocSeq]; exact ZFSet.mem_insert_of_mem _ hj
      have hap : apply (snocSeq u m) j = apply u j :=
        apply_eq_of_mem hsn_f (hmem_sn.mpr (.inr (pair_apply_mem (isFunction_of_isFunc huf) hj)))
      refine .inr ⟨i, ?_, y, hy, hz, j, hjs, hei, hye.trans hap.symm⟩
      rw [hdu] at hj; obtain ⟨j', hj'⟩ := index_cases hj
      rw [hei, hds, hj', hsn_dom, ordAdd_zfNat, ordAdd_zfNat]; exact zfNat_mem_iff.mpr (by omega)

/-- `s ⊆ appendSeq s u`. -/
theorem subset_appendSeq (s u : ZFSet.{u}) : s ⊆ appendSeq s u :=
  fun _ h ↦ ZFSet.mem_union.mpr (.inl h)

/-- Prefix comparability: if `appendSeq s₁ u₁ = appendSeq s₂ u₂`, then
`s₁ ⊆ s₂ ∨ s₂ ⊆ s₁`, and if `s₁ = s₂` then `u₁ = u₂`. -/
theorem appendSeq_prefix_comp {s₁ s₂ u₁ u₂ : ZFSet.{u}}
    (hs₁ : s₁ ∈ finSeqs ZFSet.omega.{u}) (hs₂ : s₂ ∈ finSeqs ZFSet.omega.{u})
    (hu₁ : u₁ ∈ finSeqs ZFSet.omega.{u}) (hu₂ : u₂ ∈ finSeqs ZFSet.omega.{u})
    (he : appendSeq s₁ u₁ = appendSeq s₂ u₂) :
    (s₁ ⊆ s₂ ∨ s₂ ⊆ s₁) ∧ (s₁ = s₂ → u₁ = u₂) := by
  obtain ⟨l₁, hl₁, hf₁⟩ := mem_finSeqs.mp hs₁
  obtain ⟨l₂, hl₂, hf₂⟩ := mem_finSeqs.mp hs₂
  obtain ⟨a₁, rfl⟩ := mem_omega_iff.mp hl₁
  obtain ⟨a₂, rfl⟩ := mem_omega_iff.mp hl₂
  have hd₁ : dom s₁ = zfNat a₁ := dom_eq_of_isFunc hf₁
  have hd₂ : dom s₂ = zfNat a₂ := dom_eq_of_isFunc hf₂
  refine ⟨?_, ?_⟩
  · by_cases hle : a₁ ≤ a₂
    · exact .inl (fun z hz ↦ by
        obtain ⟨i, hi, y, _, rfl⟩ := ZFSet.mem_prod.mp (hf₁.1 hz)
        have hzq : ZFSet.pair i y ∈ appendSeq s₂ u₂ := he ▸ subset_appendSeq s₁ u₁ hz
        rcases ZFSet.mem_union.mp hzq with h1 | h2
        · exact h1
        · obtain ⟨i₀, _, y₀, _, hp, j, hj, hei, -⟩ := ZFSet.mem_pairSep.mp h2
          obtain ⟨lb, hlb, huf₂⟩ := mem_finSeqs.mp hu₂
          obtain ⟨b, rfl⟩ := mem_omega_iff.mp hlb
          rw [dom_eq_of_isFunc huf₂] at hj
          obtain ⟨j', hj'⟩ := index_cases hj
          rw [hd₂, hj', ordAdd_zfNat] at hei
          have h1e : i = zfNat (a₂ + j'.val) := (ZFSet.pair_inj.mp hp).1.trans hei
          have := zfNat_mem_iff.mp (h1e ▸ hi); omega)
    · exact .inr (fun z hz ↦ by
        obtain ⟨i, hi, y, _, rfl⟩ := ZFSet.mem_prod.mp (hf₂.1 hz)
        have hzp : ZFSet.pair i y ∈ appendSeq s₁ u₁ := he.symm ▸ subset_appendSeq s₂ u₂ hz
        rcases ZFSet.mem_union.mp hzp with h1 | h2
        · exact h1
        · obtain ⟨i₀, _, y₀, _, hp, j, hj, hei, -⟩ := ZFSet.mem_pairSep.mp h2
          obtain ⟨lb, hlb, huf₁⟩ := mem_finSeqs.mp hu₁
          obtain ⟨b, rfl⟩ := mem_omega_iff.mp hlb
          rw [dom_eq_of_isFunc huf₁] at hj
          obtain ⟨j', hj'⟩ := index_cases hj
          rw [hd₁, hj', ordAdd_zfNat] at hei
          have h1e : i = zfNat (a₁ + j'.val) := (ZFSet.pair_inj.mp hp).1.trans hei
          have := zfNat_mem_iff.mp (h1e ▸ hi); omega)
  · intro hseq; subst hseq
    obtain ⟨lb₁, hlb₁, huf₁⟩ := mem_finSeqs.mp hu₁
    obtain ⟨lb₂, hlb₂, huf₂⟩ := mem_finSeqs.mp hu₂
    obtain ⟨b₁, rfl⟩ := mem_omega_iff.mp hlb₁
    obtain ⟨b₂, rfl⟩ := mem_omega_iff.mp hlb₂
    have hde : zfNat.{u} (a₁ + b₁) = zfNat (a₁ + b₂) := by
      have := congrArg dom he
      rwa [dom_appendSeq hs₁ hu₁, dom_appendSeq hs₁ hu₂, hd₁,
        dom_eq_of_isFunc huf₁, dom_eq_of_isFunc huf₂, ordAdd_zfNat, ordAdd_zfNat] at this
    have hbe : b₁ = b₂ := by have := zfNat_injective hde; omega
    subst hbe
    refine func_ext huf₁ huf₂ fun j hj ↦ ?_
    obtain ⟨j', rfl⟩ := index_cases hj
    have hmem1 : ZFSet.pair (zfNat (a₁ + j'.val)) (apply u₁ (zfNat j'.val)) ∈
        appendSeq s₁ u₂ := he ▸ ZFSet.mem_union.mpr (.inr (Filling.pair_mem_pairSep.mpr
      ⟨by rw [hd₁, dom_eq_of_isFunc huf₁, ordAdd_zfNat]; exact zfNat_mem_iff.mpr (by omega),
       apply_mem_codomain huf₁ hj, zfNat j'.val, dom_eq_of_isFunc huf₁ ▸ hj,
       by rw [hd₁, ordAdd_zfNat], rfl⟩))
    rcases ZFSet.mem_union.mp hmem1 with h1 | h2
    · obtain ⟨i', hi', _, _, hp⟩ := ZFSet.mem_prod.mp (hf₁.1 h1)
      have := zfNat_mem_iff.mp ((ZFSet.pair_inj.mp hp).1 ▸ hi'); omega
    · obtain ⟨i₀, _, y₀, _, hp, j₂, hj₂, hei, hye⟩ := ZFSet.mem_pairSep.mp h2
      rw [dom_eq_of_isFunc huf₂] at hj₂
      obtain ⟨j₂', hj₂'⟩ := index_cases hj₂
      rw [hd₁, hj₂', ordAdd_zfNat] at hei
      have h1e : zfNat.{u} (a₁ + j'.val) = zfNat (a₁ + j₂'.val) :=
        (ZFSet.pair_inj.mp hp).1.trans hei
      have hje : j'.val = j₂'.val := by have := zfNat_injective h1e; omega
      rw [(ZFSet.pair_inj.mp hp).2, hye, hj₂', hje]

/-- `appendSeq s u ∈ V` whenever `s, u ∈ V`. -/
theorem appendSeq_mem {V : Set ZFSet.{u}} [TransitiveModel V] {s u : ZFSet.{u}}
    (hs : s ∈ V) (hu : u ∈ V) : appendSeq s u ∈ V := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hds : dom s ∈ V := dom_mem hs
  have hdu : dom u ∈ V := dom_mem hu
  have hoa : ordAdd (dom s) (dom u) ∈ V := ordAdd_mem hds hdu
  have hdef : Definable2 V fun i b ↦
      ∃ j ∈ dom u, i = ordAdd (dom s) j ∧ b = apply u j := by
    zfdef [definable3_ordAdd, def_app, app_mem]
  exact union_mem hs (pairSep_mem hdef hoa hω)

/-- Definability of `w = appendSeq s u`. -/
theorem def_appendSeq {V : Set ZFSet.{u}} [TransitiveModel V] :
    Definable3 V fun s u w ↦ w = appendSeq s u := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hdm : ∀ x ∈ V, dom x ∈ V := fun _ hx ↦ dom_mem hx
  have hdef_dm : Definable2 V fun x d ↦ d = dom x := by
    have h : Definable2 V fun x d ↦ ∀ i ∈ V, i ∈ d ↔ ∃ b ∈ V, ZFSet.pair i b ∈ x := by zfdef
    refine h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun i ↦ by
        by_cases hi : i ∈ V
        · refine (hall i hi).trans ?_; rw [mem_dom]
          exact ⟨fun ⟨b, _, hb⟩ ↦ ⟨b, hb⟩, fun ⟨b, hb⟩ ↦ ⟨b,
            TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans (hρ 0) hb)
              (by unfold ZFSet.pair
                  exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
              (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)), hb⟩⟩
        · exact ⟨fun h1 ↦ (hi (TransitiveModel.trans (hρ 1) h1)).elim,
            fun h1 ↦ (hi (TransitiveModel.trans (dom_mem (hρ 0)) h1)).elim⟩,
      fun he i _ ↦ by
        rw [he, mem_dom]
        exact ⟨fun ⟨b, hb⟩ ↦ ⟨b,
          TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans (hρ 0) hb)
            (by unfold ZFSet.pair
                exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
            (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)), hb⟩,
          fun ⟨b, _, hb⟩ ↦ ⟨b, hb⟩⟩⟩
  have h : Definable3 V fun s u w ↦ ∀ z ∈ V, z ∈ w ↔ z ∈ s ∨
      ∃ ds ∈ V, ds = dom s ∧ ∃ du ∈ V, du = dom u ∧
      ∃ oa ∈ V, oa = ordAdd ds du ∧
      ∃ i ∈ oa, ∃ b ∈ ZFSet.omega.{u}, z = ZFSet.pair i b ∧
        ∃ j ∈ du, i = ordAdd ds j ∧ b = apply u j := by
    zfdef [hdef_dm, definable3_ordAdd, def_app, app_mem]
  exact h.of_iff fun ρ hρ ↦ by
    have hapm : appendSeq (ρ 0) (ρ 1) ∈ V := appendSeq_mem (hρ 0) (hρ 1)
    have hoam : ordAdd (dom (ρ 0)) (dom (ρ 1)) ∈ V :=
      ordAdd_mem (hdm _ (hρ 0)) (hdm _ (hρ 1))
    constructor
    · intro hall; refine ZFSet.ext fun z ↦ ?_
      by_cases hz : z ∈ V
      · refine (hall z hz).trans ?_
        unfold appendSeq; rw [ZFSet.mem_union, ZFSet.mem_pairSep]
        exact or_congr_right
          ⟨fun ⟨_, _, h1, _, _, h2, _, _, h3, i, hi, b, hb, hz, j, hj, hei, hbe⟩ ↦ by
            subst h1; subst h2; subst h3; exact ⟨i, hi, b, hb, hz, j, hj, hei, hbe⟩,
          fun ⟨i, hi, b, hb, hz, j, hj, hei, hbe⟩ ↦
            ⟨dom (ρ 0), hdm _ (hρ 0), rfl, dom (ρ 1), hdm _ (hρ 1), rfl,
              _, hoam, rfl, i, hi, b, hb, hz, j, hj, hei, hbe⟩⟩
      · exact ⟨fun h1 ↦ (hz (TransitiveModel.trans (hρ 2) h1)).elim,
          fun h1 ↦ (hz (TransitiveModel.trans hapm h1)).elim⟩
    · intro he z _; rw [he]; unfold appendSeq; rw [ZFSet.mem_union, ZFSet.mem_pairSep]
      exact or_congr_right ⟨fun ⟨i, hi, b, hb, hz, j, hj, hei, hbe⟩ ↦
          ⟨dom (ρ 0), hdm _ (hρ 0), rfl, dom (ρ 1), hdm _ (hρ 1), rfl,
            _, hoam, rfl, i, hi, b, hb, hz, j, hj, hei, hbe⟩,
        fun ⟨_, _, h1, _, _, h2, _, _, h3, i, hi, b, hb, hz, j, hj, hei, hbe⟩ ↦ by
          subst h1; subst h2; subst h3; exact ⟨i, hi, b, hb, hz, j, hj, hei, hbe⟩⟩

/-! ### 2. Tail substitution `substTailCode` -/

/-- Helper code for bit value `b ∈ ω` and code `D`: returns `D` for `b = 1`,
`negCode D` for `b = 0`, and `{⟨∅, (2,0,0,2)⟩}` for `b ≥ 2`. -/
def bitCode (b D : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if b = zfNat 1 then D
  else if b = zfNat 0 then negCode D
  else singleton (ZFSet.pair ∅ (ZFSet.pair (zfNat 2)
    (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 2)))))

/-- Helper: bit tuple determined by a ground bit table `g : zfNat k → (ω → codes n)`
at `u ∈ tuples W (cantorRealsIn W) (zfNat n)`. -/
def bitTuple (W : Set ZFSet.{u}) [TransitiveModel W] (n k : ℕ) (g u : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.pairSep (fun i r ↦
    r = ZFSet.pairSep (fun j b ↦
      (evalCodeOn W n (apply (apply g i) j) u ∧ b = zfNat 1) ∨
      (¬ evalCodeOn W n (apply (apply g i) j) u ∧ b = zfNat 0))
      ZFSet.omega.{u} (zfNat 2))
    (zfNat k) (cantorRealsIn W)

/-- `bitTuple W n k g u ∈ tuples W (cantorRealsIn W) (zfNat k)`. -/
theorem bitTuple_mem {W : Set ZFSet.{u}} [TransitiveModel W] {n k : ℕ}
    {g u : ZFSet.{u}} (hgm : g ∈ W) (hum : u ∈ W) :
    bitTuple W n k g u ∈ tuples W (cantorRealsIn W) (zfNat k) := by
  have hω : ZFSet.omega.{u} ∈ W := omega_mem
  have h0w : zfNat.{u} 0 ∈ ZFSet.omega.{u} := zfNat_mem_omega 0
  have h1w : zfNat.{u} 1 ∈ ZFSet.omega.{u} := zfNat_mem_omega 1
  have h2w : zfNat.{u} 2 ∈ ZFSet.omega.{u} := zfNat_mem_omega 2
  have h0m : zfNat.{u} 0 ∈ W := TransitiveModel.trans hω h0w
  have h1m : zfNat.{u} 1 ∈ W := TransitiveModel.trans hω h1w
  have h2m : zfNat.{u} 2 ∈ W := TransitiveModel.trans hω h2w
  have hkm : zfNat.{u} k ∈ W := TransitiveModel.trans hω (zfNat_mem_omega k)
  have hnm : zfNat.{u} n ∈ W := TransitiveModel.trans hω (zfNat_mem_omega n)
  have hcr : cantorRealsIn W ∈ W := cantorRealsIn_mem
  have hdef_ev : Definable2 W fun C y ↦ evalCodeOn W n C y := by
    unfold evalCodeOn; zfdef [def_hasEval hcr hnm]
  have hr_mem : ∀ i ∈ zfNat k,
      ZFSet.pairSep (fun j b ↦
        (evalCodeOn W n (apply (apply g i) j) u ∧ b = zfNat 1) ∨
        (¬ evalCodeOn W n (apply (apply g i) j) u ∧ b = zfNat 0))
        ZFSet.omega.{u} (zfNat 2) ∈ cantorRealsIn W := fun i _ ↦ by
    have _ := apply_mem hgm (TransitiveModel.trans hkm ‹_›)
    have hdef : Definable2 W fun j b ↦
        (evalCodeOn W n (apply (apply g i) j) u ∧ b = zfNat 1) ∨
        (¬ evalCodeOn W n (apply (apply g i) j) u ∧ b = zfNat 0) := by
      zfdef [hdef_ev, def_app, app_mem]
    have hrm : _ ∈ W := pairSep_mem hdef hω h2m
    refine mem_cantorRealsIn.mpr ⟨hrm, Filling.pairSep_subset, fun j _ ↦ ?_⟩
    by_cases h : evalCodeOn W n (apply (apply g i) j) u
    · refine ⟨zfNat 1, Filling.pair_mem_pairSep.mpr
          ⟨‹_›, zfNat_mem_iff.mpr (by omega), .inl ⟨h, rfl⟩⟩,
        fun b hb ↦ (Filling.pair_mem_pairSep.mp hb).2.2.elim
          And.right fun ⟨hn, _⟩ ↦ (hn h).elim⟩
    · refine ⟨zfNat 0, Filling.pair_mem_pairSep.mpr
          ⟨‹_›, zfNat_mem_iff.mpr (by omega), .inr ⟨h, rfl⟩⟩,
        fun b hb ↦ (Filling.pair_mem_pairSep.mp hb).2.2.elim
          (fun ⟨hp, _⟩ ↦ (h hp).elim) And.right⟩
  refine (mem_tuples hcr (zfNat_mem_omega k)).mpr ⟨Filling.pairSep_subset, fun i hi ↦ ?_⟩
  exact ⟨_, Filling.pair_mem_pairSep.mpr ⟨hi, hr_mem i hi, rfl⟩,
    fun r hr ↦ (Filling.pair_mem_pairSep.mp hr).2.2⟩

/-- Bit evaluation of `bitTuple W n k g u`. -/
theorem apply_bitTuple_iff {W : Set ZFSet.{u}} [TransitiveModel W] {n k : ℕ}
    {g u i j b : ZFSet.{u}} (hgm : g ∈ W) (hum : u ∈ W)
    (hi : i ∈ zfNat k) (hj : j ∈ ZFSet.omega.{u}) (hb : b ∈ ZFSet.omega.{u}) :
    apply (apply (bitTuple W n k g u) i) j = b ↔
      (evalCodeOn W n (apply (apply g i) j) u ∧ b = zfNat 1) ∨
      (¬ evalCodeOn W n (apply (apply g i) j) u ∧ b = zfNat 0) := by
  have hf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega k)).mp (bitTuple_mem (n := n) hgm hum)
  have hmem_p := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hi)
  have hreq : apply (bitTuple W n k g u) i =
      ZFSet.pairSep (fun j' b' ↦
        (evalCodeOn W n (apply (apply g i) j') u ∧ b' = zfNat 1) ∨
        (¬ evalCodeOn W n (apply (apply g i) j') u ∧ b' = zfNat 0))
        ZFSet.omega.{u} (zfNat 2) := (Filling.pair_mem_pairSep.mp hmem_p).2.2
  have hrf := (mem_cantorRealsIn.mp (apply_mem_codomain hf hi)).2
  rw [hreq] at hrf ⊢
  constructor
  · intro he
    have hp := pair_apply_mem (isFunction_of_isFunc hrf) ((dom_eq_of_isFunc hrf).symm ▸ hj)
    rw [he] at hp
    exact (Filling.pair_mem_pairSep.mp hp).2.2
  · intro h
    have hb2 : b ∈ zfNat 2 := by
      rcases h with ⟨_, rfl⟩ | ⟨_, rfl⟩ <;> exact zfNat_mem_iff.mpr (by omega)
    exact apply_eq_of_mem (isFunction_of_isFunc hrf)
      (Filling.pair_mem_pairSep.mpr ⟨hj, hb2, h⟩)

/-- Explicit, definable tail substitution on deterministic Borel codes:
at every good leaf `s` of `C` with coordinate `n + i` (`i < k`), splice in
`bitCode b (apply (apply g i) j)`. -/
def substTailCode (n k : ℕ) (g C : ZFSet.{u}) : ZFSet.{u} :=
  let IsLeaf (s : ZFSet.{u}) :=
    ∃ i ∈ zfNat (n + k), ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C
  let IsGood (s : ZFSet.{u}) :=
    s ∈ finSeqs ZFSet.omega.{u} ∧ ¬ ∃ t ∈ finSeqs ZFSet.omega.{u}, t ⊆ s ∧ t ≠ s ∧ IsLeaf t
  ZFSet.sep (fun z ↦
    (∃ s ∈ finSeqs ZFSet.omega.{u}, IsGood s ∧
      ((ZFSet.pair s (zfNat 0) ∈ C ∧ z = ZFSet.pair s (zfNat 0)) ∨
       (ZFSet.pair s (zfNat 1) ∈ C ∧ z = ZFSet.pair s (zfNat 1)) ∨
       (∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
          z = ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)))))) ∨
    (∃ s ∈ finSeqs ZFSet.omega.{u}, IsGood s ∧
      ∃ i ∈ zfNat (n + k), i ∉ zfNat n ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
        ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ codeLabel (zfNat n),
          ZFSet.pair t y ∈ bitCode b (apply (apply g (subNat n k i)) j) ∧
          z = ZFSet.pair (appendSeq s t) y))
    (codeBase (zfNat n))

/-- Helper: `bitCode b D ∈ V` and `HasEval V (2^ω) n (bitCode b D) ...`. -/
theorem hasEval_bitCode {V : Set ZFSet.{u}} [TransitiveModel V] {n : ℕ}
    {b D A : ZFSet.{u}} (hn : 0 < n) (_hb : b ∈ ZFSet.omega.{u}) (hDm : D ∈ V)
    (hev : HasEval V (cantorRealsIn V) (zfNat n) D A) :
    bitCode b D ∈ V ∧ bitCode b D ⊆ codeBase (zfNat n) ∧
    ∃ B ∈ V, HasEval V (cantorRealsIn V) (zfNat n) (bitCode b D) B ∧
      ∀ W : Set ZFSet.{u}, ∀ _ : TransitiveModel W, V ⊆ W →
        ∀ u ∈ tuples W (cantorRealsIn W) (zfNat n),
          evalCodeOn W n (bitCode b D) u ↔
            (evalCodeOn W n D u ∧ b = zfNat 1) ∨
            (¬ evalCodeOn W n D u ∧ b = zfNat 0) := by
  have hcr : cantorRealsIn V ∈ V := cantorRealsIn_mem
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans hω (zfNat_mem_omega 0)
  have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans hω (zfNat_mem_omega 2)
  have h0n : zfNat.{u} 0 ∈ zfNat n := zfNat_mem_iff.mpr hn
  have h0w : zfNat.{u} 0 ∈ ZFSet.omega.{u} := zfNat_mem_omega 0
  have h2w : zfNat.{u} 2 ∈ ZFSet.omega.{u} := zfNat_mem_omega 2
  unfold bitCode
  by_cases h1 : b = zfNat 1
  · simp only [h1, ite_true]
    exact ⟨hDm, hev.1, A, hasEval_mem_val hev, hev, fun W _ hVW u _ ↦ by
      have : (zfNat.{u} 1) ≠ zfNat 0 := fun h ↦ by have := zfNat_injective h; omega
      simp [this]⟩
  · simp only [h1, ite_false]
    by_cases h0 : b = zfNat 0
    · simp only [h0, ite_true]
      have hn_ev := hasEval_negCode hcr hev
      refine ⟨negCode_mem hDm, hn_ev.1, _, hasEval_mem_val hn_ev, hn_ev, fun W _ hVW u hu ↦ ?_⟩
      obtain ⟨AW, -, hAW⟩ := hasEval_cantor_lift hVW hDm hev
      rw [evalCodeOn_negCode hAW hu]
      simp
    · simp only [h0, ite_false]
      have hf_ev := hasEval_cylCode (V := V) (n := n) hcr hn 0 2
      have hfm : cylCode 0 0 2 ∈ V :=
        singleton_mem (pair_mem (empty_mem V) (pair_mem h2m (pair_mem h0m (pair_mem h0m h2m))))
      refine ⟨hfm, hf_ev.1, _, hasEval_mem_val hf_ev, hf_ev, fun W _ hVW u hu ↦ ?_⟩
      have hW_ev := hasEval_cylCode (V := W) (n := n) cantorRealsIn_mem hn 0 2
      have hfalse : ¬ evalCodeOn W n (cylCode 0 0 2) u := by
        rw [evalCodeOn_iff_of_hasEval hW_ev, cylSet, ZFSet.mem_sep]
        rintro ⟨-, heq⟩
        have huf := (mem_cantorRealsIn.mp
          (apply_mem_codomain ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp hu) h0n)).2
        have hlt := zfNat_mem_iff.mp (heq ▸ apply_mem_codomain huf h0w)
        omega
      change evalCodeOn W n (cylCode 0 0 2) u ↔ _
      simp [hfalse]

set_option maxHeartbeats 800000 in
-- `hasEval_substTailCode` runs `zfdef` and checks disjointness of the two node sets.
set_option linter.longDeclaration false in
/-- `substTailCode n k g C` preserves `HasEval` on Cantor space and computes
tail substitution at `bitTuple g W n k u` in every extension `W ⊇ V`. -/
theorem hasEval_substTailCode {V : Set ZFSet.{u}} [TransitiveModel V] {n k : ℕ}
    {g C A : ZFSet.{u}} (hn : 0 < n) (_hk : 0 < k) (hgm : g ∈ V) (hCm : C ∈ V)
    (hg_ev : ∀ i ∈ zfNat k, ∀ j ∈ ZFSet.omega.{u},
      apply (apply g i) j ∈ V ∧
      ∃ B ∈ V, HasEval V (cantorRealsIn V) (zfNat n) (apply (apply g i) j) B)
    (hev : HasEval V (cantorRealsIn V) (zfNat (n + k)) C A) :
    let C' := substTailCode n k g C
    C' ∈ V ∧ C' ⊆ codeBase (zfNat n) ∧
    (∃ A' ∈ V, HasEval V (cantorRealsIn V) (zfNat n) C' A') ∧
    ∀ (W : Set ZFSet.{u}) [TransitiveModel W], V ⊆ W →
      ∀ u ∈ tuples W (cantorRealsIn W) (zfNat n),
        evalCodeOn W n C' u ↔ evalCodeOn W (n + k) C (concatTuple n k u (bitTuple W n k g u)) := by
  intro C'
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h0w : zfNat.{u} 0 ∈ ZFSet.omega.{u} := zfNat_mem_omega 0
  have h1w : zfNat.{u} 1 ∈ ZFSet.omega.{u} := zfNat_mem_omega 1
  have h2w : zfNat.{u} 2 ∈ ZFSet.omega.{u} := zfNat_mem_omega 2
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hkw : zfNat.{u} k ∈ ZFSet.omega.{u} := zfNat_mem_omega k
  have hlnw : zfNat.{u} (n + k) ∈ ZFSet.omega.{u} := zfNat_mem_omega (n + k)
  have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans hω h0w
  have h1m : zfNat.{u} 1 ∈ V := TransitiveModel.trans hω h1w
  have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans hω h2w
  have hnm : zfNat.{u} n ∈ V := TransitiveModel.trans hω hnw
  have hkm : zfNat.{u} k ∈ V := TransitiveModel.trans hω hkw
  have hlnm : zfNat.{u} (n + k) ∈ V := TransitiveModel.trans hω hlnw
  have hcr : cantorRealsIn V ∈ V := cantorRealsIn_mem
  have hfs : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem hω
  have hcb_n : codeBase.{u} (zfNat n) ∈ V := codeBase_mem hnm
  have hcl_n : codeLabel.{u} (zfNat n) ∈ V := codeLabel_mem_as V n
  have h0n : zfNat.{u} 0 ∈ zfNat n := zfNat_mem_iff.mpr hn
  have hCsub : C ⊆ codeBase (zfNat (n + k)) := hev.1
  have hdet : IsDetCode C := hev.2.1
  have hne01 : zfNat.{u} 0 ≠ zfNat 1 := fun h ↦ by have := zfNat_injective h; omega
  have hne02 : ∀ {w : ZFSet.{u}}, zfNat.{u} 0 ≠ ZFSet.pair (zfNat 2) w := fun h ↦ by
    have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
      h ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
    simp [zfNat] at hm
  have hne12 : ∀ {w : ZFSet.{u}}, zfNat.{u} 1 ≠ ZFSet.pair (zfNat 2) w := fun h ↦ by
    have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
      h ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
    have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
    exact ZFSet.notMem_empty _ (heq ▸ ZFSet.mem_singleton.mpr rfl)
  let IsLeaf (s : ZFSet.{u}) :=
    ∃ i ∈ zfNat (n + k), ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C
  let IsGood (s : ZFSet.{u}) :=
    s ∈ finSeqs ZFSet.omega.{u} ∧ ¬ ∃ t ∈ finSeqs ZFSet.omega.{u}, t ⊆ s ∧ t ≠ s ∧ IsLeaf t
  let IsTail (s : ZFSet.{u}) := IsGood s ∧
    ∃ i ∈ zfNat (n + k), i ∉ zfNat n ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C
  have hgood_tail_inj : ∀ {s₁ s₂ t₁ t₂ : ZFSet.{u}},
      IsTail s₁ → IsTail s₂ → t₁ ∈ finSeqs ZFSet.omega.{u} → t₂ ∈ finSeqs ZFSet.omega.{u} →
      appendSeq s₁ t₁ = appendSeq s₂ t₂ → s₁ = s₂ ∧ t₁ = t₂ := by
    intro s₁ s₂ t₁ t₂ h1 h2 ht₁ ht₂ he
    obtain ⟨hcomp, hinj⟩ := appendSeq_prefix_comp h1.1.1 h2.1.1 ht₁ ht₂ he
    have hL : ∀ {s}, IsTail s → IsLeaf s := fun ⟨_, i, hi, _, j, hj, b, hb, hc⟩ ↦
      ⟨i, hi, j, hj, b, hb, hc⟩
    have hse : s₁ = s₂ := by
      rcases hcomp with h12 | h21
      · by_contra hne; exact h2.1.2 ⟨s₁, h1.1.1, h12, hne, hL h1⟩
      · by_contra hne; exact h1.1.2 ⟨s₂, h2.1.1, h21, fun h ↦ hne h.symm, hL h2⟩
    exact ⟨hse, hinj hse⟩
  have hgood_ne_tail_app : ∀ {s₁ s₂ t : ZFSet.{u}},
      IsGood s₁ → IsTail s₂ → t ∈ finSeqs ZFSet.omega.{u} →
      s₁ = appendSeq s₂ t → s₁ = s₂ ∧ t = ∅ := by
    intro s₁ s₂ t h1 h2 ht he
    have h2sub : s₂ ⊆ s₁ := he ▸ subset_appendSeq s₂ t
    have hL : IsLeaf s₂ := let ⟨_, i, hi, _, j, hj, b, hb, hc⟩ := h2; ⟨i, hi, j, hj, b, hb, hc⟩
    have hse : s₁ = s₂ := by
      by_contra hne; exact h1.2 ⟨s₂, h2.1.1, h2sub, fun h ↦ hne h.symm, hL⟩
    have hte : t = ∅ := by
      have := (appendSeq_prefix_comp h2.1.1 h2.1.1 ht
        (mem_finSeqs.mpr ⟨zfNat 0, h0w, ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
          fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩)
        (by rw [appendSeq_empty, ← he, hse])).2 rfl
      exact this
    exact ⟨hse, hte⟩
  have hC'_sub : C' ⊆ codeBase (zfNat n) := by
    dsimp only [C', substTailCode]; exact ZFSet.sep_subset
  -- Simplify `substTailCode` membership: note the first disjunct in `substTailCode` is redundant
  -- with the second disjunct — wait, let's check both in `hdet'` and `hev_in`.
  have hmem_C' : ∀ {z}, z ∈ C' ↔ z ∈ codeBase (zfNat n) ∧
      ((∃ s ∈ finSeqs ZFSet.omega.{u}, IsGood s ∧
          ((ZFSet.pair s (zfNat 0) ∈ C ∧ z = ZFSet.pair s (zfNat 0)) ∨
           (ZFSet.pair s (zfNat 1) ∈ C ∧ z = ZFSet.pair s (zfNat 1)) ∨
           (∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
              ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
              z = ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)))))) ∨
       (∃ s ∈ finSeqs ZFSet.omega.{u}, IsGood s ∧
          ∃ i ∈ zfNat (n + k), i ∉ zfNat n ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
            ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
            ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ codeLabel (zfNat n),
              ZFSet.pair t y ∈ bitCode b (apply (apply g (subNat n k i)) j) ∧
              z = ZFSet.pair (appendSeq s t) y)) := by
    dsimp only [C', substTailCode]; exact ZFSet.mem_sep
  have hbit_det : ∀ {i j b}, i ∈ zfNat (n + k) → i ∉ zfNat n →
      j ∈ ZFSet.omega.{u} → b ∈ ZFSet.omega.{u} →
      ∃ A_b ∈ V, HasEval V (cantorRealsIn V) (zfNat n)
        (bitCode b (apply (apply g (subNat n k i)) j)) A_b := by
    intro i j b hi hnl hj hb
    have hgi := hg_ev _ (subNat_mem_st hi hnl) j hj
    obtain ⟨B, -, hB⟩ := hgi.2
    obtain ⟨_, _, A_b, hAbm, hAb, -⟩ := hasEval_bitCode hn hb hgi.1 hB
    exact ⟨A_b, hAbm, hAb⟩
  have hdet' : IsDetCode C' := by
    intro w y₁ y₂ h1 h2
    rcases (hmem_C'.mp h1).2 with
        ⟨s1, _, hg1, c1⟩ |
        ⟨s1, _, hg1, i1, hi1, hn1, j1, hj1, b1, hb1, hc1, t1, ht1, _, _, hy1, he1⟩ <;>
    rcases (hmem_C'.mp h2).2 with
        ⟨s2, _, hg2, c2⟩ |
        ⟨s2, _, hg2, i2, hi2, hn2, j2, hj2, b2, hb2, hc2, t2, ht2, _, _, hy2, he2⟩
    · rcases c1 with ⟨a1, p1⟩ | ⟨a1, p1⟩ | ⟨i1, hi1, j1, _, b1, _, a1, p1⟩ <;>
      rcases c2 with ⟨a2, p2⟩ | ⟨a2, p2⟩ | ⟨i2, hi2, j2, _, b2, _, a2, p2⟩
      · exact (ZFSet.pair_inj.mp p1).2.trans (ZFSet.pair_inj.mp p2).2.symm
      · have hs := (ZFSet.pair_inj.mp p1).1.symm.trans (ZFSet.pair_inj.mp p2).1
        exact (hne01 (hdet _ _ _ a1 (hs ▸ a2))).elim
      · have hs := (ZFSet.pair_inj.mp p1).1.symm.trans (ZFSet.pair_inj.mp p2).1
        exact (hne02 (hdet _ _ _ a1 (hs ▸ a2))).elim
      · have hs := (ZFSet.pair_inj.mp p2).1.symm.trans (ZFSet.pair_inj.mp p1).1
        exact (hne01 (hdet _ _ _ a2 (hs ▸ a1))).elim
      · exact (ZFSet.pair_inj.mp p1).2.trans (ZFSet.pair_inj.mp p2).2.symm
      · have hs := (ZFSet.pair_inj.mp p1).1.symm.trans (ZFSet.pair_inj.mp p2).1
        exact (hne12 (hdet _ _ _ a1 (hs ▸ a2))).elim
      · have hs := (ZFSet.pair_inj.mp p2).1.symm.trans (ZFSet.pair_inj.mp p1).1
        exact (hne02 (hdet _ _ _ a2 (hs ▸ a1))).elim
      · have hs := (ZFSet.pair_inj.mp p2).1.symm.trans (ZFSet.pair_inj.mp p1).1
        exact (hne12 (hdet _ _ _ a2 (hs ▸ a1))).elim
      · have hs := (ZFSet.pair_inj.mp p1).1.symm.trans (ZFSet.pair_inj.mp p2).1
        exact (ZFSet.pair_inj.mp p1).2.trans
          ((hdet _ _ _ a1 (hs ▸ a2)).trans (ZFSet.pair_inj.mp p2).2.symm)
    · obtain ⟨hsw, rfl⟩ := ZFSet.pair_inj.mp he2
      have htl2 : IsTail s2 := ⟨hg2, i2, hi2, hn2, j2, hj2, b2, hb2, hc2⟩
      rcases c1 with ⟨a1, p1⟩ | ⟨a1, p1⟩ | ⟨i1, hi1, _, _, _, _, a1, p1⟩ <;>
      (obtain ⟨hse, rfl⟩ := ZFSet.pair_inj.mp p1
       obtain ⟨rfl, _⟩ := hgood_ne_tail_app hg1 htl2 ht2 (hse.symm.trans hsw)
       first
        | exact (hne02 (hdet _ _ _ a1 hc2)).elim
        | exact (hne12 (hdet _ _ _ a1 hc2)).elim
        | (obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp (hdet _ _ _ a1 hc2)
           obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp; exact (hn2 hi1).elim))
    · obtain ⟨hsw, rfl⟩ := ZFSet.pair_inj.mp he1
      have htl1 : IsTail s1 := ⟨hg1, i1, hi1, hn1, j1, hj1, b1, hb1, hc1⟩
      rcases c2 with ⟨a2, p2⟩ | ⟨a2, p2⟩ | ⟨i2, hi2, _, _, _, _, a2, p2⟩ <;>
      (obtain ⟨hse, rfl⟩ := ZFSet.pair_inj.mp p2
       obtain ⟨rfl, _⟩ := hgood_ne_tail_app hg2 htl1 ht1 (hse.symm.trans hsw)
       first
        | exact (hne02 (hdet _ _ _ a2 hc1)).elim
        | exact (hne12 (hdet _ _ _ a2 hc1)).elim
        | (obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp (hdet _ _ _ a2 hc1)
           obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp; exact (hn1 hi2).elim))
    · obtain ⟨hsw1, rfl⟩ := ZFSet.pair_inj.mp he1
      obtain ⟨hsw2, rfl⟩ := ZFSet.pair_inj.mp he2
      have htl1 : IsTail s1 := ⟨hg1, i1, hi1, hn1, j1, hj1, b1, hb1, hc1⟩
      have htl2 : IsTail s2 := ⟨hg2, i2, hi2, hn2, j2, hj2, b2, hb2, hc2⟩
      obtain ⟨rfl, rfl⟩ := hgood_tail_inj htl1 htl2 ht1 ht2 (hsw1.symm.trans hsw2)
      obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp (hdet _ _ _ hc1 hc2)
      obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      obtain ⟨_, _, hbd⟩ := hbit_det hi1 hn1 hj1 hb1
      exact hbd.2.1 _ _ _ hy1 hy2
  -- Definability & membership `C' ∈ V`.
  have hC'm : C' ∈ V := by
    have hsub_d := def_subNat_st (V := V) n k
    have hap_d := def_appendSeq (V := V)
    have hap_m : ∀ a ∈ V, ∀ b ∈ V, appendSeq a b ∈ V := fun _ ha _ hb ↦ appendSeq_mem ha hb
    have hdef_n := def_negCode_sub (V := V) n
    have hcyc : singleton (ZFSet.pair ∅ (ZFSet.pair (zfNat 2)
        (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 2))))) ∈ V :=
      singleton_mem (pair_mem (empty_mem V) (pair_mem h2m (pair_mem h0m (pair_mem h0m h2m))))
    have hdef_in : Definable1 V fun z ↦
        (∃ s ∈ finSeqs ZFSet.omega.{u}, IsGood s ∧
          ((ZFSet.pair s (zfNat 0) ∈ C ∧ z = ZFSet.pair s (zfNat 0)) ∨
           (ZFSet.pair s (zfNat 1) ∈ C ∧ z = ZFSet.pair s (zfNat 1)) ∨
           (∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
              ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
              z = ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)))))) ∨
        (∃ s ∈ finSeqs ZFSet.omega.{u}, IsGood s ∧
          ∃ i ∈ zfNat (n + k), i ∉ zfNat n ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
            ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
            ∃ i' ∈ zfNat k, (i ∈ zfNat (n + k) ∧ i ∉ zfNat n ∧ i' = subNat n k i) ∧
            ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ codeLabel (zfNat n),
              ((b = zfNat 1 ∧ ZFSet.pair t y ∈ apply (apply g i') j) ∨
               (b = zfNat 0 ∧ ∃ B ∈ V, (apply (apply g i') j ⊆ codeBase (zfNat n) ∧
                  B = negCode (apply (apply g i') j)) ∧ ZFSet.pair t y ∈ B) ∨
               (b ≠ zfNat 1 ∧ b ≠ zfNat 0 ∧
                  ZFSet.pair t y ∈ ({ZFSet.pair (∅ : ZFSet.{u}) (ZFSet.pair (zfNat 2)
                    (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 2))))} : ZFSet.{u}))) ∧
              ∃ w ∈ V, w = appendSeq s t ∧ z = ZFSet.pair w y) := by
      zfdef [hsub_d, hap_d, hap_m, hdef_n, def_app, app_mem]
    have heq : C' = ZFSet.sep (fun z ↦
        (∃ s ∈ finSeqs ZFSet.omega.{u}, IsGood s ∧
          ((ZFSet.pair s (zfNat 0) ∈ C ∧ z = ZFSet.pair s (zfNat 0)) ∨
           (ZFSet.pair s (zfNat 1) ∈ C ∧ z = ZFSet.pair s (zfNat 1)) ∨
           (∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
              ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
              z = ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)))))) ∨
        (∃ s ∈ finSeqs ZFSet.omega.{u}, IsGood s ∧
          ∃ i ∈ zfNat (n + k), i ∉ zfNat n ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
            ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
            ∃ i' ∈ zfNat k, (i ∈ zfNat (n + k) ∧ i ∉ zfNat n ∧ i' = subNat n k i) ∧
            ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ codeLabel (zfNat n),
              ((b = zfNat 1 ∧ ZFSet.pair t y ∈ apply (apply g i') j) ∨
               (b = zfNat 0 ∧ ∃ B ∈ V, (apply (apply g i') j ⊆ codeBase (zfNat n) ∧
                  B = negCode (apply (apply g i') j)) ∧ ZFSet.pair t y ∈ B) ∨
               (b ≠ zfNat 1 ∧ b ≠ zfNat 0 ∧
                  ZFSet.pair t y ∈ ({ZFSet.pair (∅ : ZFSet.{u}) (ZFSet.pair (zfNat 2)
                    (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 2))))} : ZFSet.{u}))) ∧
              ∃ w ∈ V, w = appendSeq s t ∧ z = ZFSet.pair w y)) (codeBase (zfNat n)) := by
      ext z; rw [hmem_C', ZFSet.mem_sep]
      refine and_congr_right fun _ ↦ or_congr_right ?_
      refine exists_congr fun s ↦ and_congr_right fun hs ↦ and_congr_right fun _ ↦
        exists_congr fun i ↦ and_congr_right fun hi ↦ and_congr_right fun hnl ↦
          exists_congr fun j ↦ and_congr_right fun hj ↦
            exists_congr fun b ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
      have hg_info := hg_ev (subNat n k i) (subNat_mem_st hi hnl) j hj
      have hg_sub : apply (apply g (subNat n k i)) j ⊆ codeBase (zfNat n) :=
        let ⟨_, _, hB⟩ := hg_info.2; hB.1
      have hneg_m : negCode (apply (apply g (subNat n k i)) j) ∈ V := negCode_mem hg_info.1
      have hsm : s ∈ V := TransitiveModel.trans hfs hs
      constructor
      · rintro ⟨t, ht, y, hy, hty, hz⟩
        have htm : t ∈ V := TransitiveModel.trans hfs ht
        refine ⟨subNat n k i, subNat_mem_st hi hnl, ⟨hi, hnl, rfl⟩, t, ht, y, hy, ?_,
          appendSeq s t, appendSeq_mem hsm htm, rfl, hz⟩
        unfold bitCode at hty
        by_cases h1 : b = zfNat 1
        · exact .inl ⟨h1, by simpa [h1] using hty⟩
        · by_cases h0 : b = zfNat 0
          · exact .inr (.inl ⟨h0, _, hneg_m, ⟨hg_sub, rfl⟩, by simpa [h0, hne01] using hty⟩)
          · exact .inr (.inr ⟨h1, h0, by simpa [h1, h0] using hty⟩)
      · rintro ⟨_, _, ⟨_, _, rfl⟩, t, ht, y, hy, hty, _, _, rfl, hz⟩
        refine ⟨t, ht, y, hy, ?_, hz⟩
        unfold bitCode
        rcases hty with ⟨rfl, h⟩ | ⟨rfl, _, _, ⟨_, rfl⟩, h⟩ | ⟨h1, h0, h⟩
        · simpa using h
        · simpa [hne01] using h
        · simpa [h1, h0] using h
    rw [heq]; exact sep_mem_of_definable hdef_in hcb_n
  -- Build well-founded evaluation of `C'` in every `W ⊇ V`.
  have hev_in : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], V ⊆ W →
      ∃ A' ∈ W, HasEval W (cantorRealsIn W) (zfNat n) C' A' ∧
        ∀ u ∈ tuples W (cantorRealsIn W) (zfNat n),
          u ∈ A' ↔ evalCodeOn W (n + k) C (concatTuple n k u (bitTuple W n k g u)) := by
    intro W _ hVW
    have hcrW : cantorRealsIn W ∈ W := cantorRealsIn_mem
    have hTn : tuples W (cantorRealsIn W) (zfNat n) ∈ W :=
      tuples_mem _ hcrW _ (TransitiveModel.trans (M := W) omega_mem hnw)
    have hTn_p : powersetIn W (tuples W (cantorRealsIn W) (zfNat n)) ∈ W := powersetIn_mem hTn
    have ha1_V : aleph1In V ∈ V := aleph1In_mem
    have ha1_ord : (aleph1In V).IsOrdinal := isOrdinal_aleph1In
    have hbit_eval_V : ∀ i ∈ zfNat k, ∀ j ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u},
        ∃ E ∈ V, ∃ r ∈ V, IsCodeEval V (cantorRealsIn V) (zfNat n)
          (bitCode b (apply (apply g i) j)) E (aleph1In V) r ∧ ∅ ∈ dom E := by
      intro i hi j hj b hb
      obtain ⟨hgm_ij, B, -, hB⟩ := hg_ev i hi j hj
      obtain ⟨_, _, A_b, -, hAb, -⟩ := hasEval_bitCode hn hb hgm_ij hB
      obtain ⟨E, hEm, α, hα, r, hrm, hce, hd0, -⟩ := hasEval_countable_rank hAb
      exact ⟨E, hEm, r, hrm,
        ⟨ha1_ord, hce.eFun, hce.rFun, hce.dom_eq,
         fun s hs ↦ ha1_ord.isTransitive _ hα (hce.rank_mem s hs), hce.node⟩, hd0⟩
    -- Use `hasEval_cantor_lift` for `C` inside `W`.
    obtain ⟨AW, -, hEvW⟩ := hasEval_cantor_lift hVW hCm hev
    obtain ⟨_, _, EW, hEWm, αW, hαWm, rW, hrWm, hceW, hd0W, hAW_eq⟩ := hEvW
    -- Pick a ground table `r_tab ∈ V` assigning to every `(i, j, b)` a rank function
    -- `r_b : D_b → aleph1In V` witnessing well-foundedness of `bitCode b (g i j)`.
    let domG := ZFSet.prod (zfNat k) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
    have hdomG_m : domG ∈ V := prod_mem hkm (prod_mem hω hω)
    have hcodR_m : powersetIn V (ZFSet.prod (finSeqs ZFSet.omega.{u}) (aleph1In V)) ∈ V :=
      powersetIn_mem (prod_mem hfs ha1_V)
    have hdef_R_rel : Definable2 V fun p r_b ↦
        ∃ i ∈ zfNat k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          p = ZFSet.pair i (ZFSet.pair j b) ∧
          ∃ B ∈ V, ((b = zfNat 1 ∧ B = apply (apply g i) j) ∨
                    (b = zfNat 0 ∧ apply (apply g i) j ⊆ codeBase (zfNat n) ∧
                      B = negCode (apply (apply g i) j)) ∨
                    (b ≠ zfNat 1 ∧ b ≠ zfNat 0 ∧
                      B = singleton (ZFSet.pair ∅ (ZFSet.pair (zfNat 2)
                        (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 2))))))) ∧
          ∃ D ∈ powersetIn V (finSeqs ZFSet.omega.{u}),
            ∅ ∈ D ∧ ZFSet.IsFunc D (aleph1In V) r_b ∧
            ∀ t ∈ D,
              (∃ i₀ ∈ zfNat n, ∃ j₀ ∈ ZFSet.omega.{u}, ∃ b₀ ∈ ZFSet.omega.{u},
                ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i₀ (ZFSet.pair j₀ b₀))) ∈ B) ∨
              (ZFSet.pair t (zfNat 0) ∈ B ∧ snocSeq t (zfNat 0) ∈ D ∧
                apply r_b (snocSeq t (zfNat 0)) ∈ apply r_b t) ∨
              (ZFSet.pair t (zfNat 1) ∈ B ∧ ∀ m ∈ ZFSet.omega.{u},
                snocSeq t m ∈ D ∧ apply r_b (snocSeq t m) ∈ apply r_b t) := by
      have hsn : ∀ a ∈ V, ∀ b ∈ V, snocSeq a b ∈ V :=
        fun _ ha _ hb ↦ CaptureBorelStep.snocSeq_mem ha hb
      have hdef_n := def_negCode_sub (V := V) n
      have hcyc : singleton (ZFSet.pair ∅ (ZFSet.pair (zfNat 2)
          (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 2))))) ∈ V :=
        singleton_mem (pair_mem (empty_mem V) (pair_mem h2m (pair_mem h0m (pair_mem h0m h2m))))
      have _ := powersetIn_mem hfs
      have _ := empty_mem V
      zfdef [hdef_n, CaptureBorelStep.def_snocSeq, hsn, def_app, app_mem]
    have hdef_R_clean : Definable2 V fun p r_b ↦
        ∃ i ∈ zfNat k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          p = ZFSet.pair i (ZFSet.pair j b) ∧
          ∃ D ∈ powersetIn V (finSeqs ZFSet.omega.{u}),
            ∅ ∈ D ∧ ZFSet.IsFunc D (aleph1In V) r_b ∧
            ∀ t ∈ D,
              (∃ i₀ ∈ zfNat n, ∃ j₀ ∈ ZFSet.omega.{u}, ∃ b₀ ∈ ZFSet.omega.{u},
                ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i₀ (ZFSet.pair j₀ b₀))) ∈
                  bitCode b (apply (apply g i) j)) ∨
              (ZFSet.pair t (zfNat 0) ∈ bitCode b (apply (apply g i) j) ∧
                snocSeq t (zfNat 0) ∈ D ∧ apply r_b (snocSeq t (zfNat 0)) ∈ apply r_b t) ∨
              (ZFSet.pair t (zfNat 1) ∈ bitCode b (apply (apply g i) j) ∧
                ∀ m ∈ ZFSet.omega.{u},
                  snocSeq t m ∈ D ∧ apply r_b (snocSeq t m) ∈ apply r_b t) := by
      refine hdef_R_rel.of_iff fun ρ _ ↦ exists_congr fun i ↦ and_congr_right fun hi ↦
        exists_congr fun j ↦ and_congr_right fun hj ↦ exists_congr fun b ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ ?_
      have hg_info := hg_ev i hi j hj
      have hg_sub : apply (apply g i) j ⊆ codeBase (zfNat n) :=
        let ⟨_, _, hB⟩ := hg_info.2; hB.1
      have hbc_m : bitCode b (apply (apply g i) j) ∈ V := by
        unfold bitCode; split
        · exact hg_info.1
        · split
          · exact negCode_mem hg_info.1
          · exact singleton_mem (pair_mem (empty_mem V)
              (pair_mem h2m (pair_mem h0m (pair_mem h0m h2m))))
      constructor
      · rintro ⟨B, -, hB, hrest⟩
        have hBeq : B = bitCode b (apply (apply g i) j) := by
          unfold bitCode
          rcases hB with ⟨rfl, rfl⟩ | ⟨rfl, _, rfl⟩ | ⟨h1, h0, rfl⟩
          · simp
          · simp [hne01]
          · simp [h1, h0]
        exact hBeq ▸ hrest
      · intro hrest
        refine ⟨bitCode b (apply (apply g i) j), hbc_m, ?_, hrest⟩
        unfold bitCode
        by_cases h1 : b = zfNat 1
        · exact .inl ⟨h1, by simp [h1]⟩
        · by_cases h0 : b = zfNat 0
          · exact .inr (.inl ⟨h0, hg_sub, by simp [h0, hne01]⟩)
          · exact .inr (.inr ⟨h1, h0, by simp [h1, h0]⟩)
    obtain ⟨r_tab, hr_tab_m, hr_tab_f, hr_tab_r⟩ :=
      exists_selector_of_definable hdomG_m hcodR_m hdef_R_clean fun p hp ↦ by
        obtain ⟨i, hi, jb, hjb, rfl⟩ := ZFSet.mem_prod.mp hp
        obtain ⟨j, hj, b, hb, rfl⟩ := ZFSet.mem_prod.mp hjb
        obtain ⟨E_b, hEb, r_b, hr_b, hce_b, hd0_b⟩ := hbit_eval_V i hi j hj b hb
        have hDb_sub : dom E_b ⊆ finSeqs ZFSet.omega.{u} := fun t ht ↦ by
          obtain ⟨hgm_ij, B₀, -, hB₀⟩ := hg_ev i hi j hj
          have hsub_b := (hasEval_bitCode hn hb hgm_ij hB₀).2.1
          rcases hce_b.node t ht with ⟨_, _, _, _, _, _, h, _⟩ | ⟨h, _, _, _⟩ | ⟨h, _, _⟩ <;>
            exact (ZFSet.pair_mem_prod.mp (hsub_b h)).1
        have hr_func : ZFSet.IsFunc (dom E_b) (aleph1In V) r_b :=
          ⟨fun z hz ↦ by
              obtain ⟨t, ht, γ, _, rfl⟩ := ZFSet.mem_prod.mp (by
                have ht' : z ∈ ZFSet.prod (dom r_b) (ran r_b) := by
                  obtain ⟨t, γ, rfl⟩ := hce_b.rFun.1 z hz
                  exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨γ, hz⟩, mem_ran.mpr ⟨t, hz⟩⟩
                exact ht')
              rw [hce_b.dom_eq] at ht
              exact ZFSet.pair_mem_prod.mpr ⟨ht, by
                have hγe : γ = apply r_b t := (apply_eq_of_mem hce_b.rFun hz).symm
                rw [hγe]; exact hce_b.rank_mem t (hce_b.dom_eq ▸ ht)⟩,
           fun t ht ↦ ⟨apply r_b t,
              pair_apply_mem hce_b.rFun (hce_b.dom_eq.symm ▸ ht),
              fun γ hγ ↦ (apply_eq_of_mem hce_b.rFun hγ).symm⟩⟩
        have hrb_sub : r_b ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) (aleph1In V) := fun z hz ↦ by
          obtain ⟨t, ht, γ, hγ, rfl⟩ := ZFSet.mem_prod.mp (hr_func.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hDb_sub ht, hγ⟩
        exact ⟨r_b, (mem_powersetIn (prod_mem hfs ha1_V)).mpr ⟨hr_b, hrb_sub⟩,
          i, hi, j, hj, b, hb, rfl, dom E_b,
          (mem_powersetIn hfs).mpr ⟨dom_mem hEb, hDb_sub⟩, hd0_b, hr_func, fun t ht ↦ by
            rcases hce_b.node t ht with ⟨i₀, hi₀, j₀, hj₀, b₀, hb₀, hC, _⟩ |
                ⟨hC, hsn, hr, _⟩ | ⟨hC, hsn, _⟩
            · exact .inl ⟨i₀, hi₀, j₀, hj₀, b₀, hb₀, hC⟩
            · exact .inr (.inl ⟨hC, hce_b.dom_eq ▸ hsn, hr⟩)
            · exact .inr (.inr ⟨hC, fun m hm ↦ ⟨hce_b.dom_eq ▸ (hsn m hm).1, (hsn m hm).2⟩⟩)⟩
    -- Use `hasEval_cantor_lift` for `C` inside `W`.
    obtain ⟨AW, -, hEvW⟩ := hasEval_cantor_lift hVW hCm hev
    obtain ⟨_, _, EW, hEWm, αW, hαWm, rW, hrWm, hceW, hd0W, hAW_eq⟩ := hEvW
    -- Build the evaluated `E_g` table in `W` for every `(i, j, b) ∈ domG`.
    have hD_info : ∀ i ∈ zfNat k, ∀ j ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u},
        ∃ E_b ∈ W, ∃ B_b ∈ W,
          HasEval W (cantorRealsIn W) (zfNat n) (bitCode b (apply (apply g i) j)) B_b ∧
          IsCodeEval W (cantorRealsIn W) (zfNat n) (bitCode b (apply (apply g i) j))
            E_b (aleph1In V) (apply r_tab (ZFSet.pair i (ZFSet.pair j b))) ∧
          ∅ ∈ dom E_b := by
      intro i hi j hj b hb
      have hp : ZFSet.pair i (ZFSet.pair j b) ∈ domG :=
        ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩
      obtain ⟨i', _, j', _, b', _, heq, D, hDp, hd0, hrf, hnode⟩ := hr_tab_r _ hp
      obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      obtain ⟨hDm, -⟩ := (mem_powersetIn hfs).mp hDp
      have hrm : apply r_tab (ZFSet.pair i (ZFSet.pair j b)) ∈ V :=
        TransitiveModel.trans (powersetIn_mem (prod_mem hfs ha1_V)) (apply_mem_codomain hr_tab_f hp)
      obtain ⟨hgm_ij, B₀, -, hB₀⟩ := hg_ev i hi j hj
      obtain ⟨hbc_m, hbc_sub, A_bc, -, hbc_ev, -⟩ := hasEval_bitCode hn hb hgm_ij hB₀
      obtain ⟨E_b, hEb, hce_b, hdom_b⟩ := exists_eval_of_rank (W := W) cantorRealsIn_mem hnw
        (hVW hbc_m) (hVW hDm) (hVW ha1_V) (hVW hrm) ha1_ord
        (isFunction_of_isFunc hrf) (dom_eq_of_isFunc hrf)
        (fun t ht ↦ apply_mem_codomain hrf ht) hnode hbc_ev.2.1
      exact ⟨E_b, hEb, apply E_b ∅, apply_mem hEb (empty_mem W),
        ⟨hbc_sub, hbc_ev.2.1, E_b, hEb, aleph1In V, hVW ha1_V, _, hVW hrm, hce_b,
          hdom_b.symm ▸ hd0, rfl⟩,
        hce_b, hdom_b.symm ▸ hd0⟩
    -- Build the combined domain `D' = R ∪ T_nodes`, rank `r'`, and evaluation `E'` in `W`!
    have hR_m : ZFSet.sep (fun s ↦ IsGood s ∧
        ¬ ∃ i ∈ zfNat (n + k), i ∉ zfNat n ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C)
        (dom EW) ∈ W := by
      have _ := hVW hCm
      have _ : ZFSet.omega.{u} ∈ W := omega_mem
      have _ : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem omega_mem
      have _ : zfNat.{u} n ∈ W := TransitiveModel.trans (M := W) omega_mem hnw
      have _ : zfNat.{u} (n + k) ∈ W := TransitiveModel.trans (M := W) omega_mem hlnw
      have _ : zfNat.{u} 2 ∈ W := TransitiveModel.trans (M := W) omega_mem h2w
      exact sep_mem_of_definable (by zfdef) (dom_mem hEWm)
    let R := ZFSet.sep (fun s ↦ IsGood s ∧
        ¬ ∃ i ∈ zfNat (n + k), i ∉ zfNat n ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C) (dom EW)
    let T_n := ZFSet.sep (fun w ↦ ∃ s ∈ dom EW, IsGood s ∧
        ∃ i ∈ zfNat (n + k), i ∉ zfNat n ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
          ∃ t ∈ dom (apply r_tab (ZFSet.pair (subNat n k i) (ZFSet.pair j b))),
            w = appendSeq s t)
      (finSeqs ZFSet.omega.{u})
    have hTn_node_m : T_n ∈ W := by
      have _ := hVW hCm; have _ := hVW hr_tab_m
      have _ : ZFSet.omega.{u} ∈ W := omega_mem
      have _ : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem omega_mem
      have _ : zfNat.{u} n ∈ W := TransitiveModel.trans (M := W) omega_mem hnw
      have _ : zfNat.{u} k ∈ W := TransitiveModel.trans (M := W) omega_mem hkw
      have _ : zfNat.{u} (n + k) ∈ W := TransitiveModel.trans (M := W) omega_mem hlnw
      have _ : zfNat.{u} 2 ∈ W := TransitiveModel.trans (M := W) omega_mem h2w
      have hsub_d := def_subNat_st (V := W) n k
      have hap_d := def_appendSeq (V := W)
      have hap_m : ∀ a ∈ W, ∀ b ∈ W, appendSeq a b ∈ W := fun _ ha _ hb ↦ appendSeq_mem ha hb
      have hdm_m : ∀ x ∈ W, dom x ∈ W := fun _ hx ↦ dom_mem hx
      have hdef_dm : Definable2 W fun t x ↦ t ∈ dom x := by
        have h : Definable2 W fun t x ↦ ∃ y ∈ W, ZFSet.pair t y ∈ x := by zfdef
        exact h.of_iff fun ρ hρ ↦ by
          dsimp only; rw [mem_dom]
          exact ⟨fun ⟨y, _, hy⟩ ↦ ⟨y, hy⟩, fun ⟨y, hy⟩ ↦ ⟨y, TransitiveModel.trans
            (TransitiveModel.trans (TransitiveModel.trans (hρ 1) hy)
              (by unfold ZFSet.pair
                  exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
            (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)), hy⟩⟩
      exact sep_mem_of_definable (by
        have h : Definable1 W fun w ↦ ∃ s ∈ dom EW, IsGood s ∧
            ∃ i ∈ zfNat (n + k), i ∉ zfNat n ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
              ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
              ∃ i' ∈ zfNat k, (i ∈ zfNat (n + k) ∧ i ∉ zfNat n ∧ i' = subNat n k i) ∧
              ∃ t ∈ finSeqs ZFSet.omega.{u},
                t ∈ dom (apply r_tab (ZFSet.pair i' (ZFSet.pair j b))) ∧
                w = appendSeq s t := by
          zfdef [hsub_d, hap_d, hap_m, hdef_dm, def_app, app_mem]
        exact h.of_iff fun _ _ ↦ exists_congr fun s ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ exists_congr fun i ↦ and_congr_right fun hi ↦
            and_congr_right fun hnl ↦ exists_congr fun j ↦ and_congr_right fun hj ↦
              exists_congr fun b ↦ and_congr_right fun hb ↦ and_congr_right fun _ ↦
                ⟨fun ⟨_, _, ⟨_, _, he⟩, t, ht, htd, hw⟩ ↦ ⟨t, he ▸ htd, hw⟩,
                 fun ⟨t, htd, hw⟩ ↦ by
                   have hp : ZFSet.pair (subNat n k i) (ZFSet.pair j b) ∈ domG :=
                     ZFSet.pair_mem_prod.mpr
                       ⟨subNat_mem_st hi hnl, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩
                   obtain ⟨_, _, _, _, _, _, _, D, hDp, -, hrf, -⟩ := hr_tab_r _ hp
                   have htfs : t ∈ finSeqs ZFSet.omega.{u} :=
                     ((mem_powersetIn hfs).mp hDp).2 (dom_eq_of_isFunc hrf ▸ htd)
                   exact ⟨subNat n k i, subNat_mem_st hi hnl, ⟨hi, hnl, rfl⟩,
                     t, htfs, htd, hw⟩⟩) (finSeqs_mem_of_mem omega_mem)
    let D' := R ∪ T_n
    have hD'm : D' ∈ W := union_mem hR_m hTn_node_m
    have hRT_disj : ∀ w, w ∈ R → w ∉ T_n := fun w hwR hwT ↦ by
      obtain ⟨_, hg, hnt⟩ := ZFSet.mem_sep.mp hwR
      obtain ⟨_, s, _, hgs, i, hi, hnl, j, hj, b, hb, hc, t, htd, he⟩ := ZFSet.mem_sep.mp hwT
      have hp : ZFSet.pair (subNat n k i) (ZFSet.pair j b) ∈ domG :=
        ZFSet.pair_mem_prod.mpr ⟨subNat_mem_st hi hnl, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩
      obtain ⟨_, _, _, _, _, _, _, D, hDp, -, hrf, -⟩ := hr_tab_r _ hp
      have htfs : t ∈ finSeqs ZFSet.omega.{u} :=
        ((mem_powersetIn hfs).mp hDp).2 (dom_eq_of_isFunc hrf ▸ htd)
      obtain ⟨rfl, _⟩ := hgood_ne_tail_app hg ⟨hgs, i, hi, hnl, j, hj, b, hb, hc⟩ htfs he
      exact hnt ⟨i, hi, hnl, j, hj, b, hb, hc⟩
    have hT_uniq : ∀ {w s₁ s₂ t₁ t₂ : ZFSet.{u}},
        IsTail s₁ → IsTail s₂ →
        t₁ ∈ finSeqs ZFSet.omega.{u} → t₂ ∈ finSeqs ZFSet.omega.{u} →
        w = appendSeq s₁ t₁ → w = appendSeq s₂ t₂ →
        s₁ = s₂ ∧ t₁ = t₂ := fun h1 h2 ht1 ht2 he1 he2 ↦
      hgood_tail_inj h1 h2 ht1 ht2 (he1.symm.trans he2)
    let α' := ordAdd (aleph1In V) αW
    have hα'_ord : α'.IsOrdinal := isOrdinal_ordAdd ha1_ord hceW.ord
    have hα'm : α' ∈ W := ordAdd_mem (hVW ha1_V) hαWm
    have hlt_ord : ∀ {x y : ZFSet.{u}}, x.IsOrdinal → y.IsOrdinal → x ∈ y →
        ordAdd (aleph1In V) x ∈ ordAdd (aleph1In V) y := fun {x y} hx hy hxy ↦ by
      rw [ordAdd_eq_toZFSet ha1_ord hx, ordAdd_eq_toZFSet ha1_ord hy]
      have hlt : ZFSet.rank x < ZFSet.rank y :=
        Ordinal.toZFSet_mem_toZFSet_iff.mp (by rwa [hx.toZFSet_rank_eq, hy.toZFSet_rank_eq])
      exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (add_lt_add_right hlt _)
    have hlt_base : ∀ {x β : ZFSet.{u}}, x ∈ aleph1In V → β.IsOrdinal →
        x ∈ ordAdd (aleph1In V) β := fun {x β} hx hβ ↦ by
      rw [ordAdd_eq_toZFSet ha1_ord hβ]
      have hlt : ZFSet.rank x < ZFSet.rank (aleph1In V) :=
        Ordinal.toZFSet_mem_toZFSet_iff.mp
          (by rwa [(ha1_ord.mem hx).toZFSet_rank_eq, ha1_ord.toZFSet_rank_eq])
      rw [← (ha1_ord.mem hx).toZFSet_rank_eq]
      exact Ordinal.toZFSet_mem_toZFSet_iff.mpr
        (lt_of_lt_of_le hlt (by
          simpa only [Ordinal.bot_eq_zero, add_zero] using
            add_le_add_right (bot_le : (0 : Ordinal.{u}) ≤ ZFSet.rank β)
              (ZFSet.rank (aleph1In V))))
    -- Define `r' : D' → α'` in `W`.
    have hr'_def : Definable2 W fun w γ ↦
        (w ∈ R ∧ γ = ordAdd (aleph1In V) (apply rW w)) ∨
        (w ∉ R ∧ ∃ s ∈ dom EW, IsGood s ∧
          ∃ i ∈ zfNat (n + k), i ∉ zfNat n ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
            ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
            ∃ i' ∈ zfNat k, (i ∈ zfNat (n + k) ∧ i ∉ zfNat n ∧ i' = subNat n k i) ∧
            ∃ t ∈ finSeqs ZFSet.omega.{u},
              t ∈ dom (apply r_tab (ZFSet.pair i' (ZFSet.pair j b))) ∧
              w = appendSeq s t ∧
              γ = apply (apply r_tab (ZFSet.pair i' (ZFSet.pair j b))) t) := by
      have _ := hR_m; have _ := hrWm; have _ := hVW ha1_V; have _ := hVW hCm
      have _ := hVW hr_tab_m; have _ := hEWm
      have _ : ZFSet.omega.{u} ∈ W := omega_mem
      have _ : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem omega_mem
      have _ : zfNat.{u} n ∈ W := TransitiveModel.trans (M := W) omega_mem hnw
      have _ : zfNat.{u} k ∈ W := TransitiveModel.trans (M := W) omega_mem hkw
      have _ : zfNat.{u} (n + k) ∈ W := TransitiveModel.trans (M := W) omega_mem hlnw
      have _ : zfNat.{u} 2 ∈ W := TransitiveModel.trans (M := W) omega_mem h2w
      have hsub_d := def_subNat_st (V := W) n k
      have hap_d := def_appendSeq (V := W)
      have hap_m : ∀ a ∈ W, ∀ b ∈ W, appendSeq a b ∈ W := fun _ ha _ hb ↦ appendSeq_mem ha hb
      have hdef_dm : Definable2 W fun t x ↦ t ∈ dom x := by
        have h : Definable2 W fun t x ↦ ∃ y ∈ W, ZFSet.pair t y ∈ x := by zfdef
        exact h.of_iff fun ρ hρ ↦ by
          dsimp only; rw [mem_dom]
          exact ⟨fun ⟨y, _, hy⟩ ↦ ⟨y, hy⟩, fun ⟨y, hy⟩ ↦ ⟨y, TransitiveModel.trans
            (TransitiveModel.trans (TransitiveModel.trans (hρ 1) hy)
              (by unfold ZFSet.pair
                  exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
            (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)), hy⟩⟩
      zfdef [hsub_d, hap_d, hap_m, hdef_dm, def_app, app_mem, definable3_ordAdd]
    obtain ⟨r', hr'm, hr'f, hr'r⟩ := exists_selector_of_definable hD'm hα'm hr'_def fun w hw ↦ by
      rcases ZFSet.mem_union.mp hw with hwR | hwT
      · have hwE := (ZFSet.mem_sep.mp hwR).1
        have hβ := hceW.rank_mem w hwE
        exact ⟨ordAdd (aleph1In V) (apply rW w), hlt_ord (hceW.ord.mem hβ) hceW.ord hβ,
          .inl ⟨hwR, rfl⟩⟩
      · have hnR : w ∉ R := fun h ↦ hRT_disj w h hwT
        obtain ⟨_, s, hsE, hgs, i, hi, hnl, j, hj, b, hb, hc, t, htd, he⟩ := ZFSet.mem_sep.mp hwT
        have hp : ZFSet.pair (subNat n k i) (ZFSet.pair j b) ∈ domG :=
          ZFSet.pair_mem_prod.mpr ⟨subNat_mem_st hi hnl, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩
        obtain ⟨_, _, _, _, _, _, _, D, hDp, -, hrf, -⟩ := hr_tab_r _ hp
        have htfs : t ∈ finSeqs ZFSet.omega.{u} :=
          ((mem_powersetIn hfs).mp hDp).2 (dom_eq_of_isFunc hrf ▸ htd)
        have hγ := apply_mem_codomain hrf (dom_eq_of_isFunc hrf ▸ htd)
        exact ⟨_, hα'_ord.isTransitive _ (hlt_ord (hceW.ord.mem (hceW.rank_mem ∅ hd0W)) hceW.ord
            (hceW.rank_mem ∅ hd0W)) (hlt_base hγ (hceW.ord.mem (hceW.rank_mem ∅ hd0W))),
          .inr ⟨hnR, s, hsE, hgs, i, hi, hnl, j, hj, b, hb, hc,
            subNat n k i, subNat_mem_st hi hnl, ⟨hi, hnl, rfl⟩, t, htfs, htd, he, rfl⟩⟩
    -- Define `E' : D' → P(tuples W (2^ω) n)` using `BoolEval.boolEval_uniform` for `T_n` nodes!
    have hdef_ev_W : Definable2 W fun C₀ y ↦ evalCodeOn W n C₀ y := by
      have hhe := def_hasEval hcrW (TransitiveModel.trans (M := W) omega_mem hnw)
      have h1 : DefinablePred W fun ρ ↦ HasEval W (cantorRealsIn W) (zfNat n) (ρ 1) (ρ 0) :=
        hhe.reindex fun | 0 => 1 | 1 => 0 | i => i
      have h2 : DefinablePred W fun ρ ↦ ρ 2 ∈ ρ 0 := by zfdef
      exact (DefinablePred.ex (h1.and h2)).of_iff fun _ _ ↦ by
        unfold evalCodeOn; exact exists_congr fun _ ↦ and_congr_right fun _ ↦ Iff.rfl
    have hdef_bt : Definable2 W fun u v ↦
        u ∈ tuples W (cantorRealsIn W) (zfNat n) ∧ v = bitTuple W n k g u := by
      have _ := hVW hgm
      have _ : ZFSet.omega.{u} ∈ W := omega_mem
      have _ : zfNat.{u} n ∈ W := TransitiveModel.trans (M := W) omega_mem hnw
      have _ : zfNat.{u} k ∈ W := TransitiveModel.trans (M := W) omega_mem hkw
      have _ : zfNat.{u} 0 ∈ W := TransitiveModel.trans (M := W) omega_mem h0w
      have _ : zfNat.{u} 1 ∈ W := TransitiveModel.trans (M := W) omega_mem h1w
      have _ : zfNat.{u} 2 ∈ W := TransitiveModel.trans (M := W) omega_mem h2w
      have _ := hcrW; have _ := hTn
      have hTk : tuples W (cantorRealsIn W) (zfNat k) ∈ W :=
        tuples_mem _ hcrW _ (TransitiveModel.trans (M := W) omega_mem hkw)
      have h : Definable2 W fun u v ↦
          u ∈ tuples W (cantorRealsIn W) (zfNat n) ∧
          v ∈ tuples W (cantorRealsIn W) (zfNat k) ∧
          ∀ i ∈ zfNat k, ∀ j ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u},
            apply (apply v i) j = b ↔
              (evalCodeOn W n (apply (apply g i) j) u ∧ b = zfNat 1) ∨
              (¬ evalCodeOn W n (apply (apply g i) j) u ∧ b = zfNat 0) := by
        zfdef [hdef_ev_W, def_app, app_mem]
      refine h.of_iff fun ρ _ ↦ and_congr_right fun hu ↦ ?_
      have hum := TransitiveModel.trans hTn hu
      have hbt := bitTuple_mem (n := n) (k := k) (hVW hgm) hum
      constructor
      · rintro ⟨hv, hall⟩
        refine func_ext ((mem_tuples hcrW hkw).mp hv) ((mem_tuples hcrW hkw).mp hbt) fun i hi ↦ ?_
        have hvf := (mem_cantorRealsIn.mp (apply_mem_codomain ((mem_tuples hcrW hkw).mp hv) hi)).2
        have hbf := (mem_cantorRealsIn.mp
          (apply_mem_codomain ((mem_tuples hcrW hkw).mp hbt) hi)).2
        refine func_ext hvf hbf fun j hj ↦ ?_
        have hb_ω : apply (apply (bitTuple W n k g (ρ 0)) i) j ∈ ZFSet.omega.{u} :=
          isOrdinal_omega.isTransitive _ h2w (apply_mem_codomain hbf hj)
        exact (hall i hi j hj _ hb_ω).mpr
          ((apply_bitTuple_iff (hVW hgm) hum hi hj hb_ω).mp rfl)
      · intro he; rw [he]; exact ⟨hbt, fun i hi j hj b hb ↦
          apply_bitTuple_iff (hVW hgm) hum hi hj hb⟩
    have hcc_iff : ∀ {w u : ZFSet.{u}}, u ∈ tuples W (cantorRealsIn W) (zfNat n) →
        ((∃ v ∈ W, (u ∈ tuples W (cantorRealsIn W) (zfNat n) ∧ v = bitTuple W n k g u) ∧
          ∃ z ∈ tuples W (cantorRealsIn W) (zfNat (n + k)),
            (∀ i ∈ zfNat n, apply z i = apply u i) ∧
            (∀ i ∈ zfNat k, ∀ i' ∈ zfNat (n + k),
              ZFSet.pair i i' ∈ shiftNat n k → apply z i' = apply v i) ∧
            z ∈ apply EW w) ↔
        concatTuple n k u (bitTuple W n k g u) ∈ apply EW w) := by
      intro w u hu
      have hum := TransitiveModel.trans hTn hu
      have hbt := bitTuple_mem (n := n) (k := k) (hVW hgm) hum
      have hcc := concatTuple_mem_cantor hu hbt
      constructor
      · rintro ⟨v, -, ⟨-, rfl⟩, z, hz, h1, h2, hm⟩
        have hze := func_ext ((mem_tuples hcrW hlnw).mp hz) ((mem_tuples hcrW hlnw).mp hcc)
          fun i hi ↦ by
            obtain ⟨j, rfl⟩ := index_cases hi
            by_cases hj : j.val < n
            · rw [h1 _ (zfNat_mem_iff.mpr hj), apply_concatTuple_lt' hj]
            · have he : j.val = n + (j.val - n) := by omega
              rw [h2 _ (zfNat_mem_iff.mpr (by omega)) _ hi
                  (mem_shiftNat.mpr ⟨j.val - n, by omega, rfl, congrArg zfNat he⟩),
                show zfNat.{u} j.val = zfNat (n + (j.val - n)) from congrArg zfNat he,
                apply_concatTuple_add' (by omega)]
        exact hze ▸ hm
      · intro hm
        exact ⟨_, TransitiveModel.trans (tuples_mem _ hcrW _
          (TransitiveModel.trans (M := W) omega_mem hkw)) hbt, ⟨hu, rfl⟩,
          _, hcc,
          fun i hi ↦ by obtain ⟨j, rfl⟩ := index_cases hi; exact apply_concatTuple_lt' j.isLt,
          fun i _ i' _ hs ↦ by
            obtain ⟨j, hjk, rfl, rfl⟩ := mem_shiftNat.mp hs; exact apply_concatTuple_add' hjk,
          hm⟩
    have hdef_R_E : Definable2 W fun w B ↦ w ∈ R ∧ ∀ u ∈ W, u ∈ B ↔
        u ∈ tuples W (cantorRealsIn W) (zfNat n) ∧
        concatTuple n k u (bitTuple W n k g u) ∈ apply EW w := by
      have _ := hR_m; have _ := hEWm; have _ := hTn
      have hTnk : tuples W (cantorRealsIn W) (zfNat (n + k)) ∈ W :=
        tuples_mem _ hcrW _ (TransitiveModel.trans (M := W) omega_mem hlnw)
      have hsh : shiftNat.{u} n k ∈ W := shiftNat_mem W n k
      have _ : ZFSet.omega.{u} ∈ W := omega_mem
      have _ : zfNat.{u} n ∈ W := TransitiveModel.trans (M := W) omega_mem hnw
      have _ : zfNat.{u} k ∈ W := TransitiveModel.trans (M := W) omega_mem hkw
      have _ : zfNat.{u} (n + k) ∈ W := TransitiveModel.trans (M := W) omega_mem hlnw
      have h : Definable2 W fun w B ↦ w ∈ R ∧ ∀ u ∈ W, u ∈ B ↔
          u ∈ tuples W (cantorRealsIn W) (zfNat n) ∧
          ∃ v ∈ W, (u ∈ tuples W (cantorRealsIn W) (zfNat n) ∧ v = bitTuple W n k g u) ∧
          ∃ z ∈ tuples W (cantorRealsIn W) (zfNat (n + k)),
            (∀ i ∈ zfNat n, apply z i = apply u i) ∧
            (∀ i ∈ zfNat k, ∀ i' ∈ zfNat (n + k),
              ZFSet.pair i i' ∈ shiftNat n k → apply z i' = apply v i) ∧
            z ∈ apply EW w := by
        zfdef [hdef_bt, def_app, app_mem]
      exact h.of_iff fun _ _ ↦ and_congr_right fun _ ↦ forall₂_congr fun _ _ ↦
        iff_congr Iff.rfl (and_congr_right fun hu ↦ hcc_iff hu)
    -- Build `E'` in `W` by directly picking `E_b` for `(s, t)` using `def_hasEval`?
    -- `E'` on `T_n` depends on `(s, t)` only through `IsCodeEval ... E_b (aleph1In V) r_b`,
    -- which is uniquely determined by `r_b` (`IsCodeEval.unique`)!
    have hE'_def : Definable2 W fun w B ↦
        (w ∈ R ∧ ∀ u ∈ W, u ∈ B ↔
          u ∈ tuples W (cantorRealsIn W) (zfNat n) ∧
          concatTuple n k u (bitTuple W n k g u) ∈ apply EW w) ∨
        (w ∉ R ∧ ∃ s ∈ dom EW, IsGood s ∧
          ∃ i ∈ zfNat (n + k), i ∉ zfNat n ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
            ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
            ∃ i' ∈ zfNat k, (i ∈ zfNat (n + k) ∧ i ∉ zfNat n ∧ i' = subNat n k i) ∧
            ∃ t ∈ finSeqs ZFSet.omega.{u},
              t ∈ dom (apply r_tab (ZFSet.pair i' (ZFSet.pair j b))) ∧
              w = appendSeq s t ∧
              ∃ C_b ∈ W, ((b = zfNat 1 ∧ C_b = apply (apply g i') j) ∨
                          (b = zfNat 0 ∧ apply (apply g i') j ⊆ codeBase (zfNat n) ∧
                            C_b = negCode (apply (apply g i') j)) ∨
                          (b ≠ zfNat 1 ∧ b ≠ zfNat 0 ∧
                            C_b = singleton (ZFSet.pair ∅ (ZFSet.pair (zfNat 2)
                              (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 2))))))) ∧
              ∃ E_b ∈ W, ∃ r₀ ∈ W, r₀ = apply r_tab (ZFSet.pair i' (ZFSet.pair j b)) ∧
                IsCodeEval W (cantorRealsIn W) (zfNat n) C_b E_b (aleph1In V) r₀ ∧
                B = apply E_b t) := by
      have _ := hR_m; have _ := hEWm; have _ := hVW hCm; have _ := hVW hgm
      have _ := hVW hr_tab_m; have _ := hVW ha1_V; have _ := hcrW
      have _ : ZFSet.omega.{u} ∈ W := omega_mem
      have _ : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem omega_mem
      have _ : zfNat.{u} 0 ∈ W := TransitiveModel.trans (M := W) omega_mem h0w
      have _ : zfNat.{u} 1 ∈ W := TransitiveModel.trans (M := W) omega_mem h1w
      have _ : zfNat.{u} 2 ∈ W := TransitiveModel.trans (M := W) omega_mem h2w
      have _ : zfNat.{u} n ∈ W := TransitiveModel.trans (M := W) omega_mem hnw
      have _ : zfNat.{u} k ∈ W := TransitiveModel.trans (M := W) omega_mem hkw
      have _ : zfNat.{u} (n + k) ∈ W := TransitiveModel.trans (M := W) omega_mem hlnw
      have hsub_d := def_subNat_st (V := W) n k
      have hap_d := def_appendSeq (V := W)
      have hap_m : ∀ a ∈ W, ∀ b ∈ W, appendSeq a b ∈ W := fun _ ha _ hb ↦ appendSeq_mem ha hb
      have hdef_n := def_negCode_sub (V := W) n
      have hcyc : singleton (ZFSet.pair ∅ (ZFSet.pair (zfNat 2)
          (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 2))))) ∈ W :=
        singleton_mem (pair_mem (empty_mem W)
          (pair_mem (TransitiveModel.trans (M := W) omega_mem h2w)
          (pair_mem (TransitiveModel.trans (M := W) omega_mem h0w)
            (pair_mem (TransitiveModel.trans (M := W) omega_mem h0w)
              (TransitiveModel.trans (M := W) omega_mem h2w)))))
      have hdef_dm : Definable2 W fun t x ↦ t ∈ dom x := by
        have h : Definable2 W fun t x ↦ ∃ y ∈ W, ZFSet.pair t y ∈ x := by zfdef
        exact h.of_iff fun ρ hρ ↦ by
          dsimp only; rw [mem_dom]
          exact ⟨fun ⟨y, _, hy⟩ ↦ ⟨y, hy⟩, fun ⟨y, hy⟩ ↦ ⟨y, TransitiveModel.trans
            (TransitiveModel.trans (TransitiveModel.trans (hρ 1) hy)
              (by unfold ZFSet.pair
                  exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
            (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)), hy⟩⟩
      have hdef_ce := def_isCodeEval_pair hcrW (TransitiveModel.trans (M := W) omega_mem hnw)
      have hdef_ce4 : DefinablePred W fun ρ ↦
          IsCodeEval W (cantorRealsIn W) (zfNat n) (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
        have h : DefinablePred W fun ρ ↦
            ∃ p ∈ W, ∃ q ∈ W, p = ZFSet.pair (ρ 0) (ρ 1) ∧ q = ZFSet.pair (ρ 2) (ρ 3) ∧
              ∃ C₀ ∈ W, ∃ E₀ ∈ W, ∃ α₀ ∈ W, ∃ r₀ ∈ W,
                p = ZFSet.pair C₀ E₀ ∧ q = ZFSet.pair α₀ r₀ ∧
                IsCodeEval W (cantorRealsIn W) (zfNat n) C₀ E₀ α₀ r₀ := by
          zfdef [hdef_ce]
        exact h.of_iff fun ρ hρ ↦ by
          constructor
          · rintro ⟨_, _, _, _, rfl, rfl, C₀, _, E₀, _, α₀, _, r₀, _, h1, h2, hce⟩
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
            exact hce
          · intro hce
            exact ⟨_, pair_mem (hρ 0) (hρ 1), _, pair_mem (hρ 2) (hρ 3), rfl, rfl,
              ρ 0, hρ 0, ρ 1, hρ 1, ρ 2, hρ 2, ρ 3, hρ 3, rfl, rfl, hce⟩
      have hdef_ce3 : Definable3 W fun r₀ E_b C_b ↦
          IsCodeEval W (cantorRealsIn W) (zfNat n) C_b E_b (aleph1In V) r₀ := by
        have h1 : DefinablePred W fun ρ ↦ ρ 0 = aleph1In V := by zfdef
        have h2 : DefinablePred W fun ρ ↦
            IsCodeEval W (cantorRealsIn W) (zfNat n) (ρ (2 + 1)) (ρ (1 + 1)) (ρ 0) (ρ (0 + 1)) :=
          hdef_ce4.reindex fun | 0 => 3 | 1 => 2 | 2 => 0 | 3 => 1 | i => i
        exact (DefinablePred.ex (h1.and h2)).of_iff fun _ _ ↦
          ⟨fun ⟨_, _, rfl, hc⟩ ↦ hc, fun hc ↦ ⟨_, hVW ha1_V, rfl, hc⟩⟩
      have hraw : Definable2 W fun w B ↦
          (w ∈ R ∧ ∀ u ∈ W, u ∈ B ↔
            u ∈ tuples W (cantorRealsIn W) (zfNat n) ∧
            concatTuple n k u (bitTuple W n k g u) ∈ apply EW w) ∨
          (w ∉ R ∧ ∃ s ∈ dom EW, IsGood s ∧
            ∃ i ∈ zfNat (n + k), i ∉ zfNat n ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
              ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
              ∃ i' ∈ zfNat k, (i ∈ zfNat (n + k) ∧ i ∉ zfNat n ∧ i' = subNat n k i) ∧
              ∃ t ∈ finSeqs ZFSet.omega.{u},
                t ∈ dom (apply r_tab (ZFSet.pair i' (ZFSet.pair j b))) ∧
                w = appendSeq s t ∧
                ∃ C_b ∈ W, ((b = zfNat 1 ∧ C_b = apply (apply g i') j) ∨
                            (b = zfNat 0 ∧ apply (apply g i') j ⊆ codeBase (zfNat n) ∧
                              C_b = negCode (apply (apply g i') j)) ∨
                            (b ≠ zfNat 1 ∧ b ≠ zfNat 0 ∧
                              C_b = singleton (ZFSet.pair ∅ (ZFSet.pair (zfNat 2)
                                (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 2))))))) ∧
                ∃ E_b ∈ W, ∃ r₀ ∈ W, r₀ = apply r_tab (ZFSet.pair i' (ZFSet.pair j b)) ∧
                  IsCodeEval W (cantorRealsIn W) (zfNat n) C_b E_b (aleph1In V) r₀ ∧
                  B = apply E_b t) := by
        zfdef [hdef_R_E, hsub_d, hap_d, hap_m, hdef_n, hdef_dm, def_app, app_mem, hdef_ce3]
      exact hraw.of_iff fun _ _ ↦ or_congr_right (and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
          Iff.rfl)
    obtain ⟨E', hE'm, hE'f, hE'r⟩ := exists_selector_of_definable hD'm hTn_p hE'_def fun w hw ↦ by
      rcases ZFSet.mem_union.mp hw with hwR | hwT
      · have hdef_u : Definable1 W fun u ↦
            u ∈ tuples W (cantorRealsIn W) (zfNat n) ∧
            concatTuple n k u (bitTuple W n k g u) ∈ apply EW w := by
          have _ := apply_mem hEWm (TransitiveModel.trans hR_m hwR)
          have hTnk : tuples W (cantorRealsIn W) (zfNat (n + k)) ∈ W :=
            tuples_mem _ hcrW _ (TransitiveModel.trans (M := W) omega_mem hlnw)
          have hsh : shiftNat.{u} n k ∈ W := shiftNat_mem W n k
          have _ : ZFSet.omega.{u} ∈ W := omega_mem
          have _ : zfNat.{u} n ∈ W := TransitiveModel.trans (M := W) omega_mem hnw
          have _ : zfNat.{u} k ∈ W := TransitiveModel.trans (M := W) omega_mem hkw
          have _ : zfNat.{u} (n + k) ∈ W := TransitiveModel.trans (M := W) omega_mem hlnw
          have h : Definable1 W fun u ↦
              u ∈ tuples W (cantorRealsIn W) (zfNat n) ∧
              ∃ v ∈ W, (u ∈ tuples W (cantorRealsIn W) (zfNat n) ∧ v = bitTuple W n k g u) ∧
              ∃ z ∈ tuples W (cantorRealsIn W) (zfNat (n + k)),
                (∀ i ∈ zfNat n, apply z i = apply u i) ∧
                (∀ i ∈ zfNat k, ∀ i' ∈ zfNat (n + k),
                  ZFSet.pair i i' ∈ shiftNat n k → apply z i' = apply v i) ∧
                z ∈ apply EW w := by
            zfdef [hdef_bt, def_app, app_mem]
          exact h.of_iff fun _ _ ↦ and_congr_right fun hu ↦ hcc_iff hu
        have hsep_eq : ZFSet.sep (fun u ↦ u ∈ tuples W (cantorRealsIn W) (zfNat n) ∧
            concatTuple n k u (bitTuple W n k g u) ∈ apply EW w)
            (tuples W (cantorRealsIn W) (zfNat n)) =
          ZFSet.sep (fun u ↦ concatTuple n k u (bitTuple W n k g u) ∈ apply EW w)
            (tuples W (cantorRealsIn W) (zfNat n)) := by
          ext u; simp only [ZFSet.mem_sep]
          exact ⟨fun ⟨h1, _, h2⟩ ↦ ⟨h1, h2⟩, fun ⟨h1, h2⟩ ↦ ⟨h1, h1, h2⟩⟩
        exact ⟨ZFSet.sep (fun u ↦ concatTuple n k u (bitTuple W n k g u) ∈ apply EW w)
            (tuples W (cantorRealsIn W) (zfNat n)),
          (mem_powersetIn hTn).mpr ⟨hsep_eq ▸ sep_mem_of_definable hdef_u hTn, ZFSet.sep_subset⟩,
          .inl ⟨hwR, fun _ _ ↦ ZFSet.mem_sep⟩⟩
      · have hnR : w ∉ R := fun h ↦ hRT_disj w h hwT
        obtain ⟨_, s, hsE, hgs, i, hi, hnl, j, hj, b, hb, hc, t, htd, he⟩ := ZFSet.mem_sep.mp hwT
        have hi' := subNat_mem_st hi hnl
        obtain ⟨E_b, hEb, _, -, -, hce_b, -⟩ := hD_info (subNat n k i) hi' j hj b hb
        have hsub_Eb : apply E_b t ⊆ tuples W (cantorRealsIn W) (zfNat n) := by
          rcases hce_b.node t (hce_b.dom_eq.symm ▸ htd) with
              ⟨_, _, _, _, _, _, _, hE⟩ | ⟨_, _, _, hE⟩ | ⟨_, _, hE⟩
          · rw [hE, cylSet]; exact ZFSet.sep_subset
          · rw [hE]; exact fun _ h ↦ (CaptureTraces.mem_neg.mp h).1
          · rw [hE]; exact ZFSet.sep_subset
        have hBm : apply E_b t ∈ powersetIn W (tuples W (cantorRealsIn W) (zfNat n)) :=
          (mem_powersetIn hTn).mpr
            ⟨apply_mem hEb (TransitiveModel.trans (dom_mem hEb) (hce_b.dom_eq.symm ▸ htd)),
             hsub_Eb⟩
        have hbc_case : bitCode b (apply (apply g (subNat n k i)) j) ∈ W ∧
            ((b = zfNat 1 ∧ bitCode b (apply (apply g (subNat n k i)) j) =
                apply (apply g (subNat n k i)) j) ∨
             (b = zfNat 0 ∧ apply (apply g (subNat n k i)) j ⊆ codeBase (zfNat n) ∧
                bitCode b (apply (apply g (subNat n k i)) j) =
                  negCode (apply (apply g (subNat n k i)) j)) ∨
             (b ≠ zfNat 1 ∧ b ≠ zfNat 0 ∧
                bitCode b (apply (apply g (subNat n k i)) j) =
                  singleton (ZFSet.pair ∅ (ZFSet.pair (zfNat 2)
                    (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 2))))))) := by
          obtain ⟨hgm_ij, B₀, -, hB₀⟩ := hg_ev (subNat n k i) hi' j hj
          refine ⟨hVW (hasEval_bitCode hn hb hgm_ij hB₀).1, ?_⟩
          unfold bitCode
          by_cases h1 : b = zfNat 1
          · exact .inl ⟨h1, by simp [h1]⟩
          · by_cases h0 : b = zfNat 0
            · exact .inr (.inl ⟨h0, hB₀.1, by simp [h0, hne01]⟩)
            · exact .inr (.inr ⟨h1, h0, by simp [h1, h0]⟩)
        have hp : ZFSet.pair (subNat n k i) (ZFSet.pair j b) ∈ domG :=
          ZFSet.pair_mem_prod.mpr ⟨hi', ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩
        obtain ⟨_, _, _, _, _, _, _, D, hDp, -, hrf, -⟩ := hr_tab_r _ hp
        have htfs : t ∈ finSeqs ZFSet.omega.{u} :=
          ((mem_powersetIn hfs).mp hDp).2 (dom_eq_of_isFunc hrf ▸ htd)
        exact ⟨apply E_b t, hBm, .inr ⟨hnR, s, hsE, hgs, i, hi, hnl, j, hj, b, hb, hc,
          subNat n k i, hi', ⟨hi, hnl, rfl⟩, t, htfs, htd, he,
          _, hbc_case.1, hbc_case.2, E_b, hEb,
          _, apply_mem (hVW hr_tab_m) (hVW (TransitiveModel.trans hdomG_m hp)),
          rfl, hce_b, rfl⟩⟩
    have hdomE' : dom E' = D' := dom_eq_of_isFunc hE'f
    have hdom_r' : dom r' = D' := dom_eq_of_isFunc hr'f
    have hE'_R : ∀ s ∈ R, apply E' s =
        ZFSet.sep (fun u ↦ concatTuple n k u (bitTuple W n k g u) ∈ apply EW s)
          (tuples W (cantorRealsIn W) (zfNat n)) := fun s hs ↦ by
      rcases hE'r s (ZFSet.mem_union.mpr (.inl hs)) with ⟨_, hall⟩ | ⟨hn, _⟩
      · have hAm := TransitiveModel.trans hTn_p
          (apply_mem_codomain hE'f (ZFSet.mem_union.mpr (.inl hs)))
        exact ZFSet.ext fun u ↦ by
          by_cases hu : u ∈ W
          · exact ⟨fun h ↦ ZFSet.mem_sep.mpr ((hall u hu).mp h),
              fun h ↦ (hall u hu).mpr (ZFSet.mem_sep.mp h)⟩
          · exact ⟨fun h ↦ (hu (TransitiveModel.trans hAm h)).elim,
              fun h ↦ (hu (TransitiveModel.trans hTn (ZFSet.mem_sep.mp h).1)).elim⟩
      · exact (hn hs).elim
    have hE'_T : ∀ {s i j b t E_b : ZFSet.{u}},
        s ∈ dom EW → IsTail s →
        i ∈ zfNat (n + k) → i ∉ zfNat n → j ∈ ZFSet.omega.{u} → b ∈ ZFSet.omega.{u} →
        ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C →
        t ∈ dom (apply r_tab (ZFSet.pair (subNat n k i) (ZFSet.pair j b))) →
        IsCodeEval W (cantorRealsIn W) (zfNat n)
          (bitCode b (apply (apply g (subNat n k i)) j)) E_b
          (aleph1In V) (apply r_tab (ZFSet.pair (subNat n k i) (ZFSet.pair j b))) →
        apply E' (appendSeq s t) = apply E_b t ∧
        apply r' (appendSeq s t) =
          apply (apply r_tab (ZFSet.pair (subNat n k i) (ZFSet.pair j b))) t := by
      intro s i j b t E_b hsE htl hi hnl hj hb hc htd hce_b
      have hp : ZFSet.pair (subNat n k i) (ZFSet.pair j b) ∈ domG :=
        ZFSet.pair_mem_prod.mpr ⟨subNat_mem_st hi hnl, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩
      obtain ⟨_, _, _, _, _, _, _, D, hDp, -, hrf, -⟩ := hr_tab_r _ hp
      have htfs : t ∈ finSeqs ZFSet.omega.{u} :=
        ((mem_powersetIn hfs).mp hDp).2 (dom_eq_of_isFunc hrf ▸ htd)
      have hwT : appendSeq s t ∈ T_n := ZFSet.mem_sep.mpr
        ⟨appendSeq_mem_finSeqs htl.1.1 htfs, s, hsE, htl.1, i, hi, hnl, j, hj, b, hb, hc,
          t, htd, rfl⟩
      have hwD : appendSeq s t ∈ D' := ZFSet.mem_union.mpr (.inr hwT)
      have hnR : appendSeq s t ∉ R := fun h ↦ hRT_disj _ h hwT
      constructor
      · rcases hE'r _ hwD with ⟨h, _⟩ | ⟨_, s₂, _, hg₂, i₂, hi₂, hn₂, j₂, hj₂, b₂, hb₂, hc₂,
            _, _, ⟨_, _, rfl⟩, t₂, ht₂, ht₂d, he₂, C₂, -, hC₂, E₂, -, _, -, rfl, hce₂, hBE⟩
        · exact (hnR h).elim
        · obtain ⟨rfl, rfl⟩ :=
            hT_uniq htl ⟨hg₂, i₂, hi₂, hn₂, j₂, hj₂, b₂, hb₂, hc₂⟩ htfs ht₂ rfl he₂
          obtain ⟨_, hp₁⟩ := ZFSet.pair_inj.mp (hdet _ _ _ hc hc₂)
          obtain ⟨rfl, hp₂⟩ := ZFSet.pair_inj.mp hp₁
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂
          have hC₂_eq : C₂ = bitCode b (apply (apply g (subNat n k i)) j) := by
            unfold bitCode
            rcases hC₂ with ⟨rfl, rfl⟩ | ⟨rfl, _, rfl⟩ | ⟨h1, h0, rfl⟩
            · simp
            · simp [hne01]
            · simp [h1, h0]
          rw [hC₂_eq] at hce₂
          obtain ⟨hgm_ij, _, -, hB₀⟩ := hg_ev (subNat n k i) (subNat_mem_st hi hnl) j hj
          obtain ⟨_, _, _, -, hbc_ev, -⟩ := hasEval_bitCode hn hb hgm_ij hB₀
          have hEeq := IsCodeEval.unique hbc_ev.2.1 hce₂ hce_b t
            (hce₂.dom_eq.symm ▸ htd) (hce_b.dom_eq.symm ▸ htd)
          rw [hBE, hEeq]
      · rcases hr'r _ hwD with ⟨h, _⟩ | ⟨_, s₂, _, hg₂, i₂, hi₂, hn₂, j₂, hj₂, b₂, hb₂, hc₂,
            _, _, ⟨_, _, rfl⟩, t₂, ht₂, _, he₂, hγ⟩
        · exact (hnR h).elim
        · obtain ⟨rfl, rfl⟩ :=
            hT_uniq htl ⟨hg₂, i₂, hi₂, hn₂, j₂, hj₂, b₂, hb₂, hc₂⟩ htfs ht₂ rfl he₂
          obtain ⟨_, hp₁⟩ := ZFSet.pair_inj.mp (hdet _ _ _ hc hc₂)
          obtain ⟨rfl, hp₂⟩ := ZFSet.pair_inj.mp hp₁
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂
          exact hγ
    have h0R : (∅ : ZFSet.{u}) ∈ R ∨ (∅ : ZFSet.{u}) ∈ T_n := by
      have h0g : IsGood ∅ :=
        ⟨mem_finSeqs.mpr ⟨zfNat 0, h0w, ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
          fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩,
         fun ⟨t, _, hts, hne, _⟩ ↦ hne (ZFSet.ext fun z ↦
           ⟨fun h ↦ hts h, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩)⟩
      by_cases ht : ∃ i ∈ zfNat (n + k), i ∉ zfNat n ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          ZFSet.pair ∅ (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C
      · obtain ⟨i, hi, hnl, j, hj, b, hb, hc⟩ := ht
        have hp : ZFSet.pair (subNat n k i) (ZFSet.pair j b) ∈ domG :=
          ZFSet.pair_mem_prod.mpr ⟨subNat_mem_st hi hnl, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩
        obtain ⟨_, _, _, _, _, _, _, D, hDp, hd0, hrf, -⟩ := hr_tab_r _ hp
        exact .inr (ZFSet.mem_sep.mpr ⟨h0g.1, ∅, hd0W, h0g, i, hi, hnl, j, hj, b, hb, hc,
          ∅, dom_eq_of_isFunc hrf ▸ hd0, (appendSeq_empty ∅).symm⟩)
      · exact .inl (ZFSet.mem_sep.mpr ⟨hd0W, h0g, ht⟩)
    have h0D' : (∅ : ZFSet.{u}) ∈ D' :=
      h0R.elim (fun h ↦ ZFSet.mem_union.mpr (.inl h)) (fun h ↦ ZFSet.mem_union.mpr (.inr h))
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
    have hsn_isFunc_st : ∀ {s m : ZFSet.{u}}, s ∈ finSeqs ZFSet.omega.{u} → m ∈ ZFSet.omega.{u} →
        ZFSet.IsFunc (dom (snocSeq s m)) ZFSet.omega.{u} (snocSeq s m) := fun {s m} hs hm ↦ by
      obtain ⟨l₀, _, hsf⟩ := mem_finSeqs.mp hs
      have hdl := dom_eq_of_isFunc hsf
      have hd : dom (snocSeq s m) = insert l₀ l₀ := by rw [dom_snocSeq, hdl]
      refine ⟨fun w hw ↦ ?_, fun a ha ↦ ?_⟩
      · rcases ZFSet.mem_insert_iff.mp hw with rfl | hws
        · exact ZFSet.pair_mem_prod.mpr ⟨by rw [hd, hdl]; exact ZFSet.mem_insert _ _, hm⟩
        · obtain ⟨a, ha, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hws)
          exact ZFSet.pair_mem_prod.mpr ⟨by rw [hd]; exact ZFSet.mem_insert_of_mem _ ha, hy⟩
      · rw [hd] at ha
        rcases ZFSet.mem_insert_iff.mp ha with rfl | hal
        · refine ⟨m, hdl ▸ ZFSet.mem_insert _ _, fun y hy ↦ ?_⟩
          rcases ZFSet.mem_insert_iff.mp hy with he | hys
          · exact (ZFSet.pair_inj.mp he).2
          · exact (ZFSet.mem_irrefl (dom s) (mem_dom.mpr ⟨y, by rwa [← hdl] at hys⟩)).elim
        · obtain ⟨y, hya, hu⟩ := hsf.2 a hal
          refine ⟨y, ZFSet.mem_insert_of_mem _ hya, fun y' hy' ↦ ?_⟩
          rcases ZFSet.mem_insert_iff.mp hy' with he | hys
          · have : a = l₀ := hdl ▸ (ZFSet.pair_inj.mp he).1
            exact (ZFSet.mem_irrefl l₀ (this ▸ hal)).elim
          · exact hu y' hys
    have hfin_sn : ∀ {s m}, s ∈ finSeqs ZFSet.omega.{u} → m ∈ ZFSet.omega.{u} →
        snocSeq s m ∈ finSeqs ZFSet.omega.{u} := fun hs hm ↦
      mem_finSeqs.mpr ⟨dom (snocSeq _ _), by
        obtain ⟨l₀, hl₀, hf₀⟩ := mem_finSeqs.mp hs
        rw [dom_snocSeq, dom_eq_of_isFunc hf₀]
        obtain ⟨k₀, rfl⟩ := mem_omega_iff.mp hl₀
        exact zfNat_mem_omega (k₀ + 1), hsn_isFunc_st hs hm⟩
    have sub_of_sub_snocSeq_rt : ∀ {t s m : ZFSet.{u}},
        t ∈ finSeqs ZFSet.omega.{u} → s ∈ finSeqs ZFSet.omega.{u} →
        m ∈ ZFSet.omega.{u} → t ⊆ snocSeq s m → t ≠ snocSeq s m → t ⊆ s := by
      intro t s m ht hs hm hts hne
      obtain ⟨lt, hlt, htf⟩ := mem_finSeqs.mp ht
      obtain ⟨ls, hls, hsf⟩ := mem_finSeqs.mp hs
      obtain ⟨mt, rfl⟩ := mem_omega_iff.mp hlt
      obtain ⟨ms, rfl⟩ := mem_omega_iff.mp hls
      have hds := dom_eq_of_isFunc hsf
      have hdt := dom_eq_of_isFunc htf
      have hle : mt ≤ ms := by
        by_contra hgt; push Not at hgt
        have hmt_le : mt ≤ ms + 1 := by
          by_contra hgt2; push Not at hgt2
          have hmem : zfNat.{u} (ms + 1) ∈ dom t := hdt ▸ zfNat_mem_iff.mpr hgt2
          obtain ⟨y, hy⟩ := mem_dom.mp hmem
          have := mem_dom.mpr ⟨y, hts hy⟩
          rw [dom_snocSeq, hds] at this
          have hthis : zfNat.{u} (ms + 1) ∈ zfNat (ms + 1) := this
          exact ZFSet.mem_irrefl _ hthis
        have heq_m : mt = ms + 1 := by omega
        subst heq_m
        apply hne
        have hdom_sn : dom (snocSeq s m) = zfNat (ms + 1) := by rw [dom_snocSeq, hds]; rfl
        have hsn_f' : ZFSet.IsFunc (zfNat (ms + 1)) ZFSet.omega.{u} (snocSeq s m) :=
          hdom_sn ▸ hsn_isFunc_st hs hm
        refine func_ext htf hsn_f' fun a ha ↦ ?_
        have h1 : ZFSet.pair a (apply t a) ∈ snocSeq s m :=
          hts (pair_apply_mem (isFunction_of_isFunc htf) (hdt.symm ▸ ha))
        exact (apply_eq_of_mem (isFunction_of_isFunc hsn_f') h1).symm
      intro z hz
      rcases ZFSet.mem_insert_iff.mp (hts hz) with he | hzs
      · obtain ⟨a, ha, _, _, hp⟩ := ZFSet.mem_prod.mp (htf.1 hz)
        have hae : a = zfNat ms := hds ▸ (ZFSet.pair_inj.mp (hp.symm.trans he)).1
        have := zfNat_mem_iff.mp (hae ▸ ha); omega
      · exact hzs
    have hchild_mem : ∀ {s m}, s ∈ dom EW → IsGood s →
        (ZFSet.pair s (zfNat 0) ∈ C ∨ ZFSet.pair s (zfNat 1) ∈ C) →
        snocSeq s m ∈ dom EW → m ∈ ZFSet.omega.{u} →
        apply rW (snocSeq s m) ∈ apply rW s →
        snocSeq s m ∈ D' ∧ apply r' (snocSeq s m) ∈ apply r' s := by
      intro s m hsE hgs hCs hsnE hm hsrk
      have hsnG : IsGood (snocSeq s m) := ⟨hfin_sn hgs.1 hm,
        fun ⟨t, ht, hts, hne, htl⟩ ↦ by
          have hts' : t ⊆ s := sub_of_sub_snocSeq_rt ht hgs.1 hm hts hne
          by_cases he : t = s
          · obtain ⟨i, _, j, _, b, _, hcl⟩ := he ▸ htl
            rcases hCs with h0 | h1
            · exact hne02 (hdet _ _ _ h0 hcl)
            · exact hne12 (hdet _ _ _ h1 hcl)
          · exact hgs.2 ⟨t, ht, hts', he, htl⟩⟩
      have hsr_not_tail : ¬ ∃ i ∈ zfNat (n + k), i ∉ zfNat n ∧ ∃ j ∈ ZFSet.omega.{u},
          ∃ b ∈ ZFSet.omega.{u},
          ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C := by
        rintro ⟨i, _, _, j, _, b, _, hcl⟩
        rcases hCs with h0 | h1
        · exact hne02 (hdet _ _ _ h0 hcl)
        · exact hne12 (hdet _ _ _ h1 hcl)
      have hsR : s ∈ R := ZFSet.mem_sep.mpr ⟨hsE, hgs, hsr_not_tail⟩
      have hsrk' : apply r' s = ordAdd (aleph1In V) (apply rW s) := by
        rcases hr'r s (ZFSet.mem_union.mpr (.inl hsR)) with ⟨_, h⟩ | ⟨hn, _⟩
        · exact h
        · exact (hn hsR).elim
      by_cases htail_sn : ∃ i ∈ zfNat (n + k), i ∉ zfNat n ∧ ∃ j ∈ ZFSet.omega.{u},
          ∃ b ∈ ZFSet.omega.{u},
          ZFSet.pair (snocSeq s m) (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C
      · obtain ⟨i, hi, hnl, j, hj, b, hb, hcl⟩ := htail_sn
        have hp : ZFSet.pair (subNat n k i) (ZFSet.pair j b) ∈ domG :=
          ZFSet.pair_mem_prod.mpr ⟨subNat_mem_st hi hnl, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩
        obtain ⟨_, _, _, _, _, _, _, D, hDp, hd0, hrf, -⟩ := hr_tab_r _ hp
        have h0d :
            (∅ : ZFSet.{u}) ∈ dom (apply r_tab (ZFSet.pair (subNat n k i) (ZFSet.pair j b))) :=
          dom_eq_of_isFunc hrf ▸ hd0
        obtain ⟨E_b, _, _, -, -, hce_b, -⟩ :=
          hD_info (subNat n k i) (subNat_mem_st hi hnl) j hj b hb
        have hsnT : snocSeq s m ∈ T_n := ZFSet.mem_sep.mpr
          ⟨hsnG.1, snocSeq s m, hsnE, hsnG, i, hi, hnl, j, hj, b, hb, hcl,
           ∅, h0d, (appendSeq_empty _).symm⟩
        have hsnrk' : apply r' (snocSeq s m) =
            apply (apply r_tab (ZFSet.pair (subNat n k i) (ZFSet.pair j b))) ∅ := by
          have := (hE'_T hsnE ⟨hsnG, i, hi, hnl, j, hj, b, hb, hcl⟩ hi hnl hj hb hcl h0d hce_b).2
          rwa [appendSeq_empty] at this
        refine ⟨ZFSet.mem_union.mpr (.inr hsnT), ?_⟩
        rw [hsnrk', hsrk']
        exact hlt_base (apply_mem_codomain hrf hd0) (hceW.ord.mem (hceW.rank_mem s hsE))
      · have hsnR : snocSeq s m ∈ R := ZFSet.mem_sep.mpr ⟨hsnE, hsnG, htail_sn⟩
        have hsnrk' : apply r' (snocSeq s m) = ordAdd (aleph1In V) (apply rW (snocSeq s m)) := by
          rcases hr'r _ (ZFSet.mem_union.mpr (.inl hsnR)) with ⟨_, h⟩ | ⟨hn, _⟩
          · exact h
          · exact (hn hsnR).elim
        refine ⟨ZFSet.mem_union.mpr (.inl hsnR), ?_⟩
        rw [hsnrk', hsrk']
        exact hlt_ord (hceW.ord.mem (hceW.rank_mem _ hsnE))
          (hceW.ord.mem (hceW.rank_mem s hsE)) hsrk
    have hce' : IsCodeEval W (cantorRealsIn W) (zfNat n) C' E' α' r' := by
      refine ⟨hα'_ord, isFunction_of_isFunc hE'f, isFunction_of_isFunc hr'f,
        hdom_r'.trans hdomE'.symm, fun w hw ↦ apply_mem_codomain hr'f (hdomE' ▸ hw),
        fun w hw ↦ ?_⟩
      have hwD : w ∈ D' := hdomE' ▸ hw
      rcases ZFSet.mem_union.mp hwD with hwR | hwT
      · obtain ⟨hwE, hgw, hnt⟩ := ZFSet.mem_sep.mp hwR
        rcases hceW.node w hwE with ⟨i, hi, j, hj, b, hb, hCw, hEw⟩ |
            ⟨hCw, hsn, hrk, hEw⟩ | ⟨hCw, hsn, hEw⟩
        · have hin : i ∈ zfNat n := by
            by_contra hnl; exact hnt ⟨i, hi, hnl, j, hj, b, hb, hCw⟩
          refine .inl ⟨i, hin, j, hj, b, hb,
            hmem_C'.mpr ⟨hlbl_mem hgw.1 (h2l hin hj hb),
              .inl ⟨w, hgw.1, hgw, .inr (.inr ⟨i, hin, j, hj, b, hb, hCw, rfl⟩)⟩⟩, ?_⟩
          rw [hE'_R w hwR, hEw]; ext u; simp only [cylSet, ZFSet.mem_sep]
          refine and_congr_right fun hu ↦ ?_
          have hum := TransitiveModel.trans hTn hu
          have hcc := concatTuple_mem_cantor hu (bitTuple_mem (n := n) (k := k) (hVW hgm) hum)
          rw [and_iff_right hcc]
          obtain ⟨i₀, rfl⟩ := index_cases hin
          rw [apply_concatTuple_lt' i₀.isLt]
        · obtain ⟨hsnD, hsnrk⟩ := hchild_mem hwE hgw (.inl hCw) hsn h0w hrk
          refine .inr (.inl ⟨hmem_C'.mpr ⟨hlbl_mem hgw.1 h0l,
              .inl ⟨w, hgw.1, hgw, .inl ⟨hCw, rfl⟩⟩⟩,
            hdomE'.symm ▸ hsnD, hsnrk, ?_⟩)
          rw [hE'_R w hwR, hEw]
          ext u; simp only [ZFSet.mem_sep, CaptureTraces.mem_neg]
          refine and_congr_right fun hu ↦ ?_
          have hum := TransitiveModel.trans hTn hu
          have hcc := concatTuple_mem_cantor hu (bitTuple_mem (n := n) (k := k) (hVW hgm) hum)
          rw [and_iff_right hcc]
          have hsn_eval : u ∈ apply E' (snocSeq w (zfNat 0)) ↔
              concatTuple n k u (bitTuple W n k g u) ∈ apply EW (snocSeq w (zfNat 0)) := by
            by_cases htail_sn : ∃ i ∈ zfNat (n + k), i ∉ zfNat n ∧ ∃ j ∈ ZFSet.omega.{u},
                ∃ b ∈ ZFSet.omega.{u},
                ZFSet.pair (snocSeq w (zfNat 0))
                  (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C
            · obtain ⟨i, hi, hnl, j, hj, b, hb, hcl⟩ := htail_sn
              have hsnG : IsGood (snocSeq w (zfNat 0)) :=
                ⟨hfin_sn hgw.1 h0w, fun ⟨t, ht, hts, hne, htl⟩ ↦ by
                  have hts' := sub_of_sub_snocSeq_rt ht hgw.1 h0w hts hne
                  by_cases he : t = w
                  · obtain ⟨i₀, _, j₀, _, b₀, _, hc₀⟩ := he ▸ htl
                    exact hne02 (hdet _ _ _ hCw hc₀)
                  · exact hgw.2 ⟨t, ht, hts', he, htl⟩⟩
              obtain ⟨E_b, _, _, -, hbc_ev, hce_b, hd0_b⟩ :=
                hD_info (subNat n k i) (subNat_mem_st hi hnl) j hj b hb
              have hEeq := (hE'_T hsn ⟨hsnG, i, hi, hnl, j, hj, b, hb, hcl⟩ hi hnl hj hb hcl
                (hce_b.dom_eq.symm ▸ hd0_b) hce_b).1
              rw [appendSeq_empty] at hEeq
              rw [hEeq]
              obtain ⟨hgm_ij, _, -, hB₀⟩ := hg_ev (subNat n k i) (subNat_mem_st hi hnl) j hj
              obtain ⟨_, hbc_sub, _, _, _, hbe⟩ := hasEval_bitCode hn hb hgm_ij hB₀
              have hiff_b := hbe W _ hVW u hu
              rw [← evalCodeOn_iff_of_hasEval ⟨hbc_sub,
                hbc_ev.2.1, E_b, ‹_›, aleph1In V, hVW ha1_V, _,
                apply_mem (hVW hr_tab_m) (hVW (TransitiveModel.trans hdomG_m
                  (ZFSet.pair_mem_prod.mpr
                    ⟨subNat_mem_st hi hnl, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩))),
                hce_b, hd0_b, rfl⟩, hiff_b]
              rcases hceW.node _ hsn with
                  ⟨i', _, j', _, b', _, hc', hEs'⟩ | ⟨hc', _, _, _⟩ | ⟨hc', _, _⟩
              · obtain ⟨_, hp₁⟩ := ZFSet.pair_inj.mp (hdet _ _ _ hcl hc')
                obtain ⟨rfl, hp₂⟩ := ZFSet.pair_inj.mp hp₁
                obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂
                rw [hEs', cylSet, ZFSet.mem_sep, and_iff_right hcc]
                obtain ⟨m, hm⟩ := index_cases hi
                have hge : n ≤ m.val := by
                  by_contra h; exact hnl (hm ▸ zfNat_mem_iff.mpr (by omega))
                have he : m.val = n + (m.val - n) := by omega
                rw [hm, he, apply_concatTuple_add' (by omega),
                  show subNat n k (zfNat (n + (m.val - n))) = zfNat (m.val - n) from
                    subNat_add_st (by omega),
                  apply_bitTuple_iff (hVW hgm) hum (zfNat_mem_iff.mpr (by omega)) hj hb]
              · exact (hne02 (hdet _ _ _ hc' hcl)).elim
              · exact (hne12 (hdet _ _ _ hc' hcl)).elim
            · have hsnG : IsGood (snocSeq w (zfNat 0)) :=
                ⟨hfin_sn hgw.1 h0w, fun ⟨t, ht, hts, hne, htl⟩ ↦ by
                  have hts' := sub_of_sub_snocSeq_rt ht hgw.1 h0w hts hne
                  by_cases he : t = w
                  · obtain ⟨i₀, _, j₀, _, b₀, _, hc₀⟩ := he ▸ htl
                    exact hne02 (hdet _ _ _ hCw hc₀)
                  · exact hgw.2 ⟨t, ht, hts', he, htl⟩⟩
              rw [hE'_R _ (ZFSet.mem_sep.mpr ⟨hsn, hsnG, htail_sn⟩),
                ZFSet.mem_sep, and_iff_right hu]
          exact not_congr hsn_eval.symm
        · refine .inr (.inr ⟨hmem_C'.mpr ⟨hlbl_mem hgw.1 h1l,
            .inl ⟨w, hgw.1, hgw, .inr (.inl ⟨hCw, rfl⟩)⟩⟩,
            fun m hm ↦ let ⟨hd, hr⟩ := hchild_mem hwE hgw (.inr hCw) (hsn m hm).1 hm (hsn m hm).2
              ⟨hdomE'.symm ▸ hd, hr⟩, ?_⟩)
          rw [hE'_R w hwR, hEw]; ext u; simp only [ZFSet.mem_sep]
          refine and_congr_right fun hu ↦ ?_
          have hum := TransitiveModel.trans hTn hu
          have hcc := concatTuple_mem_cantor hu (bitTuple_mem (n := n) (k := k) (hVW hgm) hum)
          rw [and_iff_right hcc]
          refine exists_congr fun m ↦ and_congr_right fun hm ↦ ?_
          by_cases htail_sn : ∃ i ∈ zfNat (n + k), i ∉ zfNat n ∧ ∃ j ∈ ZFSet.omega.{u},
              ∃ b ∈ ZFSet.omega.{u},
              ZFSet.pair (snocSeq w m)
                (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C
          · obtain ⟨i, hi, hnl, j, hj, b, hb, hcl⟩ := htail_sn
            have hsnG : IsGood (snocSeq w m) :=
              ⟨hfin_sn hgw.1 hm, fun ⟨t, ht, hts, hne, htl⟩ ↦ by
                have hts' := sub_of_sub_snocSeq_rt ht hgw.1 hm hts hne
                by_cases he : t = w
                · obtain ⟨i₀, _, j₀, _, b₀, _, hc₀⟩ := he ▸ htl
                  exact hne12 (hdet _ _ _ hCw hc₀)
                · exact hgw.2 ⟨t, ht, hts', he, htl⟩⟩
            obtain ⟨E_b, _, _, -, hbc_ev, hce_b, hd0_b⟩ :=
              hD_info (subNat n k i) (subNat_mem_st hi hnl) j hj b hb
            have hEeq := (hE'_T (hsn m hm).1 ⟨hsnG, i, hi, hnl, j, hj, b, hb, hcl⟩ hi hnl hj hb hcl
              (hce_b.dom_eq.symm ▸ hd0_b) hce_b).1
            rw [appendSeq_empty] at hEeq; rw [hEeq]
            obtain ⟨hgm_ij, _, -, hB₀⟩ := hg_ev (subNat n k i) (subNat_mem_st hi hnl) j hj
            obtain ⟨_, hbc_sub, _, _, _, hbe⟩ := hasEval_bitCode hn hb hgm_ij hB₀
            rw [← evalCodeOn_iff_of_hasEval ⟨hbc_sub,
              hbc_ev.2.1, E_b, ‹_›, aleph1In V, hVW ha1_V, _,
              apply_mem (hVW hr_tab_m) (hVW (TransitiveModel.trans hdomG_m
                (ZFSet.pair_mem_prod.mpr
                  ⟨subNat_mem_st hi hnl, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩))),
              hce_b, hd0_b, rfl⟩, hbe W _ hVW u hu]
            rcases hceW.node _ (hsn m hm).1 with
                ⟨i', _, j', _, b', _, hc', hEs'⟩ | ⟨hc', _, _, _⟩ | ⟨hc', _, _⟩
            · obtain ⟨_, hp₁⟩ := ZFSet.pair_inj.mp (hdet _ _ _ hcl hc')
              obtain ⟨rfl, hp₂⟩ := ZFSet.pair_inj.mp hp₁
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂
              rw [hEs', cylSet, ZFSet.mem_sep, and_iff_right hcc]
              obtain ⟨q, hq⟩ := index_cases hi
              have hge : n ≤ q.val := by
                by_contra h; exact hnl (hq ▸ zfNat_mem_iff.mpr (by omega))
              have he : q.val = n + (q.val - n) := by omega
              rw [hq, he, apply_concatTuple_add' (by omega),
                show subNat n k (zfNat (n + (q.val - n))) = zfNat (q.val - n) from
                  subNat_add_st (by omega),
                apply_bitTuple_iff (hVW hgm) hum (zfNat_mem_iff.mpr (by omega)) hj hb]
            · exact (hne02 (hdet _ _ _ hc' hcl)).elim
            · exact (hne12 (hdet _ _ _ hc' hcl)).elim
          · have hsnG : IsGood (snocSeq w m) :=
              ⟨hfin_sn hgw.1 hm, fun ⟨t, ht, hts, hne, htl⟩ ↦ by
                have hts' := sub_of_sub_snocSeq_rt ht hgw.1 hm hts hne
                by_cases he : t = w
                · obtain ⟨i₀, _, j₀, _, b₀, _, hc₀⟩ := he ▸ htl
                  exact hne12 (hdet _ _ _ hCw hc₀)
                · exact hgw.2 ⟨t, ht, hts', he, htl⟩⟩
            rw [hE'_R _ (ZFSet.mem_sep.mpr ⟨(hsn m hm).1, hsnG, htail_sn⟩),
              ZFSet.mem_sep, and_iff_right hu]
      · obtain ⟨_, s, hsE, hgs, i, hi, hnl, j, hj, b, hb, hc, t, htd, rfl⟩ := ZFSet.mem_sep.mp hwT
        have hi' := subNat_mem_st hi hnl
        obtain ⟨E_b, _, _, -, hbc_ev, hce_b, -⟩ := hD_info (subNat n k i) hi' j hj b hb
        have hp : ZFSet.pair (subNat n k i) (ZFSet.pair j b) ∈ domG :=
          ZFSet.pair_mem_prod.mpr ⟨hi', ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩
        obtain ⟨_, _, _, _, _, _, _, D, hDp, -, hrf, -⟩ := hr_tab_r _ hp
        have htfs : t ∈ finSeqs ZFSet.omega.{u} :=
          ((mem_powersetIn hfs).mp hDp).2 (dom_eq_of_isFunc hrf ▸ htd)
        have htl : IsTail s := ⟨hgs, i, hi, hnl, j, hj, b, hb, hc⟩
        obtain ⟨hEeq, hreq⟩ := hE'_T hsE htl hi hnl hj hb hc htd hce_b
        have hsub_bc := (hasEval_bitCode hn hb (hg_ev (subNat n k i) hi' j hj).1
          (hg_ev (subNat n k i) hi' j hj).2.choose_spec.2).2.1
        rcases hce_b.node t (hce_b.dom_eq.symm ▸ htd) with
            ⟨i₀, hi₀, j₀, hj₀, b₀, hb₀, hCb, hEb⟩ |
            ⟨hCb, hsn, hrk, hEb⟩ | ⟨hCb, hsn, hEb⟩
        · refine .inl ⟨i₀, hi₀, j₀, hj₀, b₀, hb₀,
            hmem_C'.mpr ⟨hlbl_mem (appendSeq_mem_finSeqs hgs.1 htfs) (h2l hi₀ hj₀ hb₀),
              .inr ⟨s, hgs.1, hgs, i, hi, hnl, j, hj, b, hb, hc,
                t, htfs, _, h2l hi₀ hj₀ hb₀, hCb, rfl⟩⟩, by rw [hEeq, hEb]⟩
        · have hsn_d :
              snocSeq t (zfNat 0) ∈
                dom (apply r_tab (ZFSet.pair (subNat n k i) (ZFSet.pair j b))) :=
            hce_b.dom_eq ▸ hsn
          obtain ⟨hEsn, hrsn⟩ := hE'_T hsE htl hi hnl hj hb hc hsn_d hce_b
          rw [appendSeq_snoc hgs.1 htfs h0w] at hEsn hrsn
          have hsnT : snocSeq (appendSeq s t) (zfNat 0) ∈ T_n := ZFSet.mem_sep.mpr
            ⟨hfin_sn (appendSeq_mem_finSeqs hgs.1 htfs) h0w,
             s, hsE, hgs, i, hi, hnl, j, hj, b, hb, hc,
             snocSeq t (zfNat 0), hsn_d, (appendSeq_snoc hgs.1 htfs h0w).symm⟩
          refine .inr (.inl ⟨hmem_C'.mpr ⟨hlbl_mem (appendSeq_mem_finSeqs hgs.1 htfs) h0l,
              .inr ⟨s, hgs.1, hgs, i, hi, hnl, j, hj, b, hb, hc, t, htfs, zfNat 0, h0l, hCb, rfl⟩⟩,
            hdomE'.symm ▸ ZFSet.mem_union.mpr (.inr hsnT), by rw [hrsn, hreq]; exact hrk,
            by rw [hEeq, hEsn, hEb]⟩)
        · refine .inr (.inr ⟨hmem_C'.mpr ⟨hlbl_mem (appendSeq_mem_finSeqs hgs.1 htfs) h1l,
              .inr ⟨s, hgs.1, hgs, i, hi, hnl, j, hj, b, hb, hc, t, htfs, zfNat 1, h1l, hCb, rfl⟩⟩,
            fun m hm ↦ ?_, by
              rw [hEeq, hEb]; ext u; simp only [ZFSet.mem_sep]
              refine and_congr_right fun _ ↦ exists_congr fun m ↦ and_congr_right fun hm ↦ ?_
              have hsn_d := hce_b.dom_eq ▸ (hsn m hm).1
              have hEsn := (hE'_T hsE htl hi hnl hj hb hc hsn_d hce_b).1
              rw [appendSeq_snoc hgs.1 htfs hm] at hEsn; rw [hEsn]⟩)
          have hsn_d := hce_b.dom_eq ▸ (hsn m hm).1
          have hrsn := (hE'_T hsE htl hi hnl hj hb hc hsn_d hce_b).2
          rw [appendSeq_snoc hgs.1 htfs hm] at hrsn
          have hsnT : snocSeq (appendSeq s t) m ∈ T_n := ZFSet.mem_sep.mpr
            ⟨hfin_sn (appendSeq_mem_finSeqs hgs.1 htfs) hm,
             s, hsE, hgs, i, hi, hnl, j, hj, b, hb, hc,
             snocSeq t m, hsn_d, (appendSeq_snoc hgs.1 htfs hm).symm⟩
          exact ⟨hdomE'.symm ▸ ZFSet.mem_union.mpr (.inr hsnT),
            by rw [hrsn, hreq]; exact (hsn m hm).2⟩
    refine ⟨apply E' ∅, apply_mem hE'm (empty_mem W),
      ⟨hC'_sub, hdet', E', hE'm, α', hα'm, r', hr'm, hce', hdomE'.symm ▸ h0D', rfl⟩,
      fun u hu ↦ ?_⟩
    rw [evalCodeOn_iff_of_hasEval ⟨hCsub, hdet, EW, hEWm, αW, hαWm, rW, hrWm, hceW, hd0W, hAW_eq⟩,
      ← hAW_eq]
    rcases h0R with hR0 | hT0
    · rw [hE'_R ∅ hR0, ZFSet.mem_sep, and_iff_right hu]
    · obtain ⟨h0fs, s₀, hs₀E, h0g, i, hi, hnl, j, hj, b, hb, hc, t₀, ht₀d, he₀⟩ :=
        ZFSet.mem_sep.mp hT0
      have hi' := subNat_mem_st hi hnl
      have hp : ZFSet.pair (subNat n k i) (ZFSet.pair j b) ∈ domG :=
        ZFSet.pair_mem_prod.mpr ⟨hi', ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩
      obtain ⟨_, _, _, _, _, _, _, D₀, hD₀p, -, hrf₀, -⟩ := hr_tab_r _ hp
      have ht₀fs : t₀ ∈ finSeqs ZFSet.omega.{u} :=
        ((mem_powersetIn hfs).mp hD₀p).2 (dom_eq_of_isFunc hrf₀ ▸ ht₀d)
      have h0g' : IsGood ∅ := ⟨h0fs, fun ⟨t, _, hts, hne, _⟩ ↦ hne (ZFSet.ext fun z ↦
        ⟨fun h ↦ hts h, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩)⟩
      obtain ⟨rfl, rfl⟩ := hgood_ne_tail_app h0g' ⟨h0g, i, hi, hnl, j, hj, b, hb, hc⟩ ht₀fs he₀
      obtain ⟨E_b, _, _, -, hbc_ev, hce_b, hd0_b⟩ := hD_info (subNat n k i) hi' j hj b hb
      have hEeq := (hE'_T hd0W ⟨h0g, i, hi, hnl, j, hj, b, hb, hc⟩ hi hnl hj hb hc
        (hce_b.dom_eq.symm ▸ hd0_b) hce_b).1
      rw [appendSeq_empty] at hEeq; rw [hEeq]
      obtain ⟨hgm_ij, B₀, -, hB₀⟩ := hg_ev (subNat n k i) hi' j hj
      obtain ⟨_, hbc_sub, _, _, _, hbe⟩ := hasEval_bitCode hn hb hgm_ij hB₀
      rw [← evalCodeOn_iff_of_hasEval ⟨hbc_sub, hbc_ev.2.1, E_b, ‹_›, aleph1In V, hVW ha1_V,
        _, apply_mem (hVW hr_tab_m) (hVW (TransitiveModel.trans hdomG_m hp)),
        hce_b, hd0_b, rfl⟩, hbe W _ hVW u hu]
      rcases hceW.node ∅ hd0W with ⟨i', _, j', _, b', _, hc', hEs'⟩ | ⟨hc', _, _, _⟩ | ⟨hc', _, _⟩
      · obtain ⟨_, hp₁⟩ := ZFSet.pair_inj.mp (hdet _ _ _ hc hc')
        obtain ⟨rfl, hp₂⟩ := ZFSet.pair_inj.mp hp₁
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂
        have hum := TransitiveModel.trans hTn hu
        have hcc := concatTuple_mem_cantor hu (bitTuple_mem (n := n) (k := k) (hVW hgm) hum)
        rw [hEs', cylSet, ZFSet.mem_sep, and_iff_right hcc]
        obtain ⟨q, hq⟩ := index_cases hi
        have hge : n ≤ q.val := by by_contra h; exact hnl (hq ▸ zfNat_mem_iff.mpr (by omega))
        have he : q.val = n + (q.val - n) := by omega
        rw [hq, he, apply_concatTuple_add' (by omega),
          show subNat n k (zfNat (n + (q.val - n))) = zfNat (q.val - n) from
            subNat_add_st (by omega),
          apply_bitTuple_iff (hVW hgm) hum (zfNat_mem_iff.mpr (by omega)) hj hb]
      · exact (hne02 (hdet _ _ _ hc' hc)).elim
      · exact (hne12 (hdet _ _ _ hc' hc)).elim
  obtain ⟨A₀, hA₀m, hEv₀, -⟩ := hev_in V Set.Subset.rfl
  refine ⟨hC'm, hC'_sub, ⟨A₀, hA₀m, hEv₀⟩, fun W _ hVW u hu ↦ ?_⟩
  obtain ⟨AW, _, hEvW, hiffW⟩ := hev_in W hVW
  rw [evalCodeOn_iff_of_hasEval hEvW, hiffW u hu]

end TopologyByExample.Forcing.CaptureTheta
