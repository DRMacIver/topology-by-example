/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtLimitCfOmegaDoneLaws

/-!
# Positive-arity (`n > 0, k > 0`) tuple-code laws from `n = 0` and `read_tab`

Step 2 of closing `IndExtState.limit_cf_omega_full`: pairs
`read_tab_limit_cf_omega` (`IndExtLimitCfOmega.lean`) with
`exists_joint_code_of_read_table` (`IndExtBorelTowerRo.lean`) and the `n = 0`
tuple-code laws to prove `TowerRO.code_nonpos_false` and
`TowerRO.code_pos_mem_quotient` for ALL `n > 0, k > 0`:

1. `roProjImage_comp`: composition law for `roProjGraph` along
   `S.emb 0 n`, `S.emb n k`, and `S.emb 0 (n + k)`.
2. `cylCodeZF`, `eqCoordCode`, `avoidsRightCode`: extension-invariant
   Cantor-space codes checking equality with a ground real or avoidance of a
   ground countable set on the last `k` coordinates.
3. `sliceRightCode`: fixes the last `k` coordinates of an `(n + k)`-ary
   Cantor code (`0 < n`) to a ground `k`-tuple `y ∈ (2^ω)^k`, preserving
   `HasEval` and `evalCodeOn` across all transitive extensions `W' ⊇ V`.
4. `code_pos_mem_quotient_pos_of_zero`: closes `hpos_q_pos` for all
   `n > 0, k > 0` from `read_tab`, `exists_joint_code_of_read_table`,
   `code_pos_mem_quotient_zero`, and `code_nonpos_false_zero`.
5. `code_nonpos_false_pos_of_zero`: closes `hnonpos_pos` for all
   `n > 0, k > 0` from `read_tab`, `exists_joint_code_of_read_table`,
   `hasCCC_cover_countable_subset`, `HasPosExt`, `swapBlocksCode`,
   `code_pos_mem_quotient_zero`, and `code_nonpos_false_zero`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Projection composition and tuple helpers -/

/-- Helper: successor of an ordinal is an ordinal. -/
private theorem isOrd_succ {α : ZFSet.{u}} (hα : α.IsOrdinal) : (insert α α).IsOrdinal := by
  rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
  refine ⟨fun u hu v hv ↦ ZFSet.mem_insert_iff.mpr (.inr ?_), fun u hu ↦ ?_⟩ <;>
    rcases ZFSet.mem_insert_iff.mp hu with rfl | hu
  exacts [hv, hα.isTransitive.mem_trans hv hu, hα, hα.mem hu]

/-- Composition of `roProjGraph` projections along `0 → n → n + k`. -/
theorem roProjImage_comp (S : RemapStageData s c P_tag δ) (n k : ℕ)
    {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁) :
    projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 (n + k))) G₁ =
      projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n))
        (projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁) := by
  let F₁ := roPreFilter (S.iters (n + k)).poset G₁
  obtain ⟨hF₁, _, _⟩ := roPreFilter_generic hG₁
  have hGn : IsGeneric (roPoset (S.iters n).poset)
      (projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁) :=
    projImage_generic (hasProjection_roProj (S.emb n k)) hG₁
  have hro_0nk : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 (n + k))) G₁ =
      roFilter (S.iters 0).poset
        ((S.emb 0 (n + k)).preimage (roPreFilter (S.iters (n + k)).poset G₁)) := by
    have aux : ∀ (m : ℕ) (hm : 0 + m = m) (H : Set ZFSet.{u})
        (hH : IsGeneric (roPoset (S.iters m).poset) H),
        projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 m)) H =
          roFilter (S.iters 0).poset
            ((S.emb 0 m).preimage (roPreFilter (S.iters m).poset H)) := by
      intro m hm H hH
      have hH' : IsGeneric (roPoset (S.iters (0 + m)).poset) H := by rwa [hm]
      have h := roProjImage_eq_roFilter_preimage (S.emb 0 m) hH'
      have heq_f : roPreFilter (S.iters (0 + m)).poset H = roPreFilter (S.iters m).poset H := by
        simp [roPreFilter, hm]
      rwa [heq_f] at h
    exact aux (n + k) (Nat.zero_add (n + k)) G₁ hG₁
  have hro_0n : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n))
        (projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁) =
      roFilter (S.iters 0).poset ((S.emb 0 n).preimage (roPreFilter (S.iters n).poset
        (projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁))) := by
    have aux : ∀ (m : ℕ) (hm : 0 + m = m) (H : Set ZFSet.{u})
        (hH : IsGeneric (roPoset (S.iters m).poset) H),
        projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 m)) H =
          roFilter (S.iters 0).poset
            ((S.emb 0 m).preimage (roPreFilter (S.iters m).poset H)) := by
      intro m hm H hH
      have hH' : IsGeneric (roPoset (S.iters (0 + m)).poset) H := by rwa [hm]
      have h := roProjImage_eq_roFilter_preimage (S.emb 0 m) hH'
      have heq_f : roPreFilter (S.iters (0 + m)).poset H = roPreFilter (S.iters m).poset H := by
        simp [roPreFilter, hm]
      rwa [heq_f] at h
    exact aux n (Nat.zero_add n) _ hGn
  rw [hro_0nk, hro_0n,
      roProjImage_eq_roFilter_preimage (S.emb n k) hG₁,
      roPreFilter_roFilter_eq ((S.emb n k).preimage_isGeneric hF₁)]
  congr 1; ext p; constructor
  · rintro ⟨hpP, hmem⟩
    have hcomm : apply (S.emb 0 (n + k)).fn p =
        apply (S.emb n k).fn (apply (S.emb 0 n).fn p) := by
      have h := S.emb_comm 0 n k hpP
      have aux : ∀ r (_ : r = 0 + n),
          apply (S.emb 0 (n + k)).fn p = apply (S.emb r k).fn (apply (S.emb 0 n).fn p) := by
        rintro _ rfl; exact h
      exact aux n (Nat.zero_add n).symm
    have hp_n : apply (S.emb 0 n).fn p ∈ (S.iters n).poset.P := by
      have aux : ∀ r (_ : r = 0 + n), apply (S.emb 0 n).fn p ∈ (S.iters r).poset.P := by
        rintro _ rfl; exact (S.emb 0 n).apply_mem_P hpP
      exact aux n (Nat.zero_add n).symm
    exact ⟨hpP, hp_n, hcomm ▸ hmem⟩
  · rintro ⟨hpP, _, hmem⟩
    have hcomm : apply (S.emb 0 (n + k)).fn p =
        apply (S.emb n k).fn (apply (S.emb 0 n).fn p) := by
      have h := S.emb_comm 0 n k hpP
      have aux : ∀ r (_ : r = 0 + n),
          apply (S.emb 0 (n + k)).fn p = apply (S.emb r k).fn (apply (S.emb 0 n).fn p) := by
        rintro _ rfl; exact h
      exact aux n (Nat.zero_add n).symm
    exact ⟨hpP, hcomm.symm ▸ hmem⟩

/-- Helper: `concatTuple n k (dropLast n z) (dropFirst n k z) = z` on `(2^ω)^{n+k}`. -/
private theorem concat_dropLast_dropFirst_cr {W : Set ZFSet.{u}} [TransitiveModel W]
    {n k : ℕ} {z : ZFSet.{u}} (hz : z ∈ tuples W (cantorRealsIn W) (zfNat (n + k))) :
    concatTuple n k (dropLast n z) (dropFirst n k z) = z := by
  have hzf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (n + k))).mp hz
  have hcf : ZFSet.IsFunc (zfNat (n + k)) (cantorRealsIn W)
      (concatTuple n k (dropLast n z) (dropFirst n k z)) :=
    (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (n + k))).mp
      (concatTuple_mem_cantor (dropLast_mem_tuples cantorRealsIn_mem hz)
        (dropFirst_mem_tuples cantorRealsIn_mem hz))
  refine func_ext hcf hzf fun idx hidx ↦ ?_
  obtain ⟨i, rfl⟩ := index_cases hidx
  by_cases hi : i.val < n
  · rw [apply_concatTuple_lt' hi]
    exact apply_dropLast hzf (zfNat_mem_iff.mpr hi)
  · have hlt : i.val - n < k := by have := i.isLt; omega
    have he : i.val = n + (i.val - n) := by omega
    rw [he, apply_concatTuple_add' hlt, apply_dropFirst (l := n) (n := k) (i := ⟨i.val - n, hlt⟩)]

/-- Helper: `dropLast n (concatTuple n k x y) = x` and `dropFirst n k (concatTuple n k x y) = y`. -/
private theorem drop_concat_cr {W : Set ZFSet.{u}} [TransitiveModel W]
    {n k : ℕ} {x y : ZFSet.{u}}
    (hx : x ∈ tuples W (cantorRealsIn W) (zfNat n))
    (hy : y ∈ tuples W (cantorRealsIn W) (zfNat k)) :
    dropLast n (concatTuple n k x y) = x ∧ dropFirst n k (concatTuple n k x y) = y := by
  have hct := concatTuple_mem_cantor hx hy
  have hctf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (n + k))).mp hct
  refine ⟨func_ext ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp
      (dropLast_mem_tuples cantorRealsIn_mem hct))
      ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp hx) fun idx hidx ↦ ?_,
    func_ext ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega k)).mp
      (dropFirst_mem_tuples cantorRealsIn_mem hct))
      ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega k)).mp hy) fun idx hidx ↦ ?_⟩
  · obtain ⟨i, rfl⟩ := index_cases hidx
    exact (apply_dropLast hctf hidx).trans (apply_concatTuple_lt' i.isLt)
  · obtain ⟨i, rfl⟩ := index_cases hidx
    exact (apply_dropFirst (l := n) (n := k) (i := i)).trans (apply_concatTuple_add' i.isLt)

/-- Helper: `HasEval` cast along carrier equality. -/
private theorem hasEval_cast_eq {V₁ V₂ : Set ZFSet.{u}}
    [TransitiveModel V₁] [TransitiveModel V₂] (h : V₁ = V₂)
    {X m C B : ZFSet.{u}} (he : HasEval V₁ X m C B) : HasEval V₂ X m C B := by
  subst h; exact he

/-- Helper: `evalCodeOn` cast along carrier equality. -/
private theorem evalCodeOn_cast_eq {V₁ V₂ : Set ZFSet.{u}}
    [TransitiveModel V₁] [TransitiveModel V₂] (h : V₁ = V₂)
    {m : ℕ} {C z : ZFSet.{u}} : evalCodeOn V₁ m C z ↔ evalCodeOn V₂ m C z := by
  subst h; exact Iff.rfl

/-- Helper: `s.middle.extend Rₙ hGₙ ⊇ s.middle.extend R₀ hG₀` when `Gₙ` projects to `G₀`. -/
private theorem carrier_sub_of_roProj_pos (S : RemapStageData s c P_tag δ) (n k : ℕ)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀)
    {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁)
    (hproj : projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀) :
    (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier ⊆
      (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier := by
  have hπ := hasProjection_roProj (S.emb n k)
  obtain ⟨hK, hCE⟩ := quotient_generic_of_proj hπ hG₁
  have hsub := subset_genericExtension
    (quotientPoset (roPoset (S.iters n).poset) (roPoset (S.iters (n + k)).poset)
      (roProjGraph (S.emb n k)) hπ (projImage_generic hπ hG₁)) hK.one_mem
  have hEq : (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier =
      (s.middle.extend (roPoset (S.iters n).poset) (projImage_generic hπ hG₁)).carrier := by
    have aux : ∀ {H' : Set ZFSet.{u}}, H' = G₀ →
        ∀ (h1g : IsGeneric (roPoset (S.iters n).poset) H')
          (h2g : IsGeneric (roPoset (S.iters n).poset) G₀),
        (s.middle.extend (roPoset (S.iters n).poset) h2g).carrier =
          (s.middle.extend (roPoset (S.iters n).poset) h1g).carrier := by
      rintro _ rfl _ _; rfl
    exact aux hproj (projImage_generic hπ hG₁) hG₀
  exact fun x hx ↦ hCE ▸ hsub (hEq ▸ hx)

/-- Helper: `HasEval` on `c.X` lifted from a Cantor code eval `HasEval V (2^ω) n C Bc`. -/
private theorem hasEval_X_of_cantor_pos {V : Set ZFSet.{u}} [TransitiveModel V]
    {X C Bc : ZFSet.{u}} {m : ℕ} (hX : X ∈ V) (hXsub : X ⊆ cantorRealsIn V)
    (hEc : HasEval V (cantorRealsIn V) (zfNat m) C Bc) :
    HasEval V X (zfNat m) C (Bc ∩ tuples V X (zfNat m)) :=
  hasEval_trace hX hXsub hEc

/-! ### 2. `cylCodeZF`, `eqCoordCode`, and `avoidsRightCode` -/

/-- Single-leaf deterministic cylinder code for arbitrary `j, b ∈ ω`. -/
def cylCodeZF (i j b : ZFSet.{u}) : ZFSet.{u} :=
  {ZFSet.pair ∅ (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)))}

/-- `cylCodeZF i j b ∈ V` whenever `i, j, b ∈ V`. -/
theorem cylCodeZF_mem {V : Set ZFSet.{u}} [TransitiveModel V] {i j b : ZFSet.{u}}
    (hi : i ∈ V) (hj : j ∈ V) (hb : b ∈ V) : cylCodeZF i j b ∈ V :=
  singleton_mem (pair_mem (empty_mem V)
    (pair_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))
      (pair_mem hi (pair_mem hj hb))))

/-- `cylCodeZF i j b ⊆ codeBase (zfNat m)` when `i ∈ zfNat m`, `j, b ∈ ω`. -/
theorem cylCodeZF_sub {m : ℕ} {i j b : ZFSet.{u}}
    (hi : i ∈ zfNat m) (hj : j ∈ ZFSet.omega.{u}) (hb : b ∈ ZFSet.omega.{u}) :
    cylCodeZF i j b ⊆ codeBase (zfNat m) := fun z hz ↦ by
  rw [cylCodeZF, ZFSet.mem_singleton] at hz; subst hz
  exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega, ZFSet.mem_union.mpr (.inr
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
      ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
      i, hi, j, hj, b, hb, rfl⟩))⟩

/-- `cylCodeZF i j b` evaluates to `cylSet W X (zfNat m) i j b` in every `W`. -/
theorem hasEval_cylCodeZF {W : Set ZFSet.{u}} [TransitiveModel W] {X : ZFSet.{u}}
    (hX : X ∈ W) {m : ℕ} {i j b : ZFSet.{u}}
    (hi : i ∈ zfNat m) (hj : j ∈ ZFSet.omega.{u}) (hb : b ∈ ZFSet.omega.{u}) :
    HasEval W X (zfNat m) (cylCodeZF i j b) (cylSet W X (zfNat m) i j b) := by
  have hsub := cylCodeZF_sub hi hj hb
  have hdet : IsDetCode (cylCodeZF i j b) := fun _ _ _ h1 h2 ↦
    (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h1)).2.trans
      (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h2)).2.symm
  have h1m : zfNat.{u} 1 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have h0m : (∅ : ZFSet.{u}) ∈ W := empty_mem W
  have him : i ∈ W := TransitiveModel.trans (TransitiveModel.trans omega_mem (zfNat_mem_omega m)) hi
  have hjm : j ∈ W := TransitiveModel.trans omega_mem hj
  have hbm : b ∈ W := TransitiveModel.trans omega_mem hb
  have hcm : cylSet W X (zfNat m) i j b ∈ W := by
    have htm := tuples_mem _ hX _ (TransitiveModel.trans omega_mem (zfNat_mem_omega m))
    exact sep_mem_of_definable (by zfdef [def_app, app_mem (V := W)]) htm
  let E : ZFSet.{u} := {ZFSet.pair ∅ (cylSet W X (zfNat m) i j b)}
  let rk : ZFSet.{u} := {ZFSet.pair ∅ ∅}
  have hEm : E ∈ W := singleton_mem (pair_mem h0m hcm)
  have hrkm : rk ∈ W := singleton_mem (pair_mem h0m h0m)
  have hEfn : IsFunction E := ⟨fun z hz ↦ by
      rw [ZFSet.mem_singleton.mp hz]; exact ⟨∅, _, rfl⟩,
    fun _ _ _ h1 h2 ↦
      (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h1)).2.trans
        (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h2)).2.symm⟩
  have hRfn : IsFunction rk := ⟨fun z hz ↦ by
      rw [ZFSet.mem_singleton.mp hz]; exact ⟨∅, ∅, rfl⟩,
    fun _ _ _ h1 h2 ↦
      (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h1)).2.trans
        (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h2)).2.symm⟩
  have hdomE : dom E = {∅} := ZFSet.ext fun t ↦ by
    simp only [mem_dom, E, ZFSet.mem_singleton]
    exact ⟨fun ⟨_, h⟩ ↦ (ZFSet.pair_inj.mp h).1, fun h ↦ by subst h; exact ⟨_, rfl⟩⟩
  have hdomR : dom rk = {∅} := ZFSet.ext fun t ↦ by
    simp only [mem_dom, rk, ZFSet.mem_singleton]
    exact ⟨fun ⟨_, h⟩ ↦ (ZFSet.pair_inj.mp h).1, fun h ↦ by subst h; exact ⟨∅, rfl⟩⟩
  refine ⟨hsub, hdet, E, hEm, zfNat 1, h1m, rk, hrkm,
    ⟨isOrdinal_zfNat 1, hEfn, hRfn, hdomR.trans hdomE.symm,
      fun t ht ↦ by
        rw [hdomE, ZFSet.mem_singleton] at ht; subst ht
        have hr0 : apply rk ∅ = ∅ := apply_eq_of_mem hRfn (ZFSet.mem_singleton.mpr rfl)
        rw [hr0]; exact ZFSet.mem_insert _ _,
      fun t ht ↦ by
        rw [hdomE, ZFSet.mem_singleton] at ht; subst ht
        have hE0 : apply E ∅ = cylSet W X (zfNat m) i j b :=
          apply_eq_of_mem hEfn (ZFSet.mem_singleton.mpr rfl)
        exact .inl ⟨i, hi, j, hj, b, hb, ZFSet.mem_singleton.mpr rfl, hE0⟩⟩,
    hdomE ▸ ZFSet.mem_singleton.mpr rfl,
    apply_eq_of_mem hEfn (ZFSet.mem_singleton.mpr rfl)⟩

/-- Deterministic code in `V` testing `apply u (zfNat i) = e` for a fixed `e ∈ 2^ω`. -/
def eqCoordCode (V : Set ZFSet.{u}) [TransitiveModel V] (m i : ℕ) (e : ZFSet.{u}) : ZFSet.{u} :=
  interCode V m (ZFSet.pairSep (fun j C ↦ C = cylCodeZF (zfNat i) j (apply e j))
    ZFSet.omega.{u} (powersetIn V (codeBase (zfNat m))))

/-- `eqCoordCode V m i e ∈ V`. -/
theorem eqCoordCode_mem {V : Set ZFSet.{u}} [TransitiveModel V] {m i : ℕ} (hi : i < m)
    {e : ZFSet.{u}} (he : e ∈ cantorRealsIn V) : eqCoordCode V m i e ∈ V := by
  have heV : e ∈ V := (mem_cantorRealsIn.mp he).1
  have hef : ZFSet.IsFunc ZFSet.omega.{u} (zfNat 2) e := (mem_cantorRealsIn.mp he).2
  have hcb := codeBase_mem (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega m))
  have hi_m : zfNat.{u} i ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega i)
  have h0m : (∅ : ZFSet.{u}) ∈ V := empty_mem V
  have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  let F := ZFSet.pairSep (fun j C ↦ C = cylCodeZF (zfNat i) j (apply e j))
    ZFSet.omega.{u} (powersetIn V (codeBase (zfNat m)))
  have hf : F ∈ V := by
    have hd : Definable2 V fun j C ↦
        ∃ b ∈ V, b = apply e j ∧
          ∀ z ∈ V, z ∈ C ↔ z = ZFSet.pair ∅ (ZFSet.pair (zfNat 2)
            (ZFSet.pair (zfNat i) (ZFSet.pair j b))) := by
      zfdef [def_app, app_mem (V := V)]
    refine pairSep_mem (hd.of_iff fun ρ hρ ↦ ?_) omega_mem (powersetIn_mem hcb)
    constructor
    · rintro ⟨b, _, rfl, hall⟩
      exact ZFSet.ext fun z ↦ by
        by_cases hz : z ∈ V
        · exact (hall z hz).trans (ZFSet.mem_singleton).symm
        · exact ⟨fun h ↦ (hz (TransitiveModel.trans (hρ 1) h)).elim,
            fun h ↦ (hz (TransitiveModel.trans (cylCodeZF_mem hi_m (hρ 0) (apply_mem heV (hρ 0)))
              h)).elim⟩
    · intro hEq
      refine ⟨apply e (ρ 0), apply_mem heV (hρ 0), rfl, fun z _ ↦ ?_⟩
      rw [hEq, cylCodeZF, ZFSet.mem_singleton]
  have hFfn : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn V (codeBase (zfNat m))) F :=
    ⟨Filling.pairSep_subset, fun j hj ↦ by
      have hbj : apply e j ∈ ZFSet.omega.{u} :=
        isOrdinal_omega.isTransitive (zfNat 2) (zfNat_mem_omega 2) (apply_mem_codomain hef hj)
      refine ⟨cylCodeZF (zfNat i) j (apply e j),
        Filling.pair_mem_pairSep.mpr ⟨hj, (mem_powersetIn hcb).mpr
          ⟨cylCodeZF_mem hi_m (TransitiveModel.trans omega_mem hj)
            (TransitiveModel.trans omega_mem hbj),
           cylCodeZF_sub (zfNat_mem_iff.mpr hi) hj hbj⟩, rfl⟩,
        fun _ hc ↦ (Filling.pair_mem_pairSep.mp hc).2.2⟩⟩
  exact interCode_mem m hf fun j hj _ _ hsy ↦ by
    have hEq := (Filling.pair_mem_pairSep.mp
      (pair_apply_mem (isFunction_of_isFunc hFfn) ((dom_eq_of_isFunc hFfn).symm ▸ hj))).2.2
    rw [hEq] at hsy
    have hbj := isOrdinal_omega.isTransitive (zfNat 2) (zfNat_mem_omega 2)
      (apply_mem_codomain hef hj)
    exact (ZFSet.pair_mem_prod.mp (cylCodeZF_sub (zfNat_mem_iff.mpr hi) hj hbj hsy)).1

/-- `eqCoordCode V m i e` evaluates to `{ u ∈ (2^ω)^m | apply u (zfNat i) = e }`
in every transitive extension `W ⊇ V`. -/
theorem hasEval_eqCoordCode_of_sub {V W : Set ZFSet.{u}}
    [TransitiveModel V] [TransitiveModel W] (hVW : V ⊆ W)
    {m i : ℕ} (hi : i < m) {e : ZFSet.{u}} (he : e ∈ cantorRealsIn V) :
    HasEval W (cantorRealsIn W) (zfNat m) (eqCoordCode V m i e)
      (ZFSet.sep (fun u ↦ apply u (zfNat i) = e)
        (tuples W (cantorRealsIn W) (zfNat m))) := by
  have heV : e ∈ V := (mem_cantorRealsIn.mp he).1
  have hef : ZFSet.IsFunc ZFSet.omega.{u} (zfNat 2) e := (mem_cantorRealsIn.mp he).2
  have hcb := codeBase_mem (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega m))
  have hi_m : zfNat.{u} i ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega i)
  have h0m : (∅ : ZFSet.{u}) ∈ V := empty_mem V
  have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  let F := ZFSet.pairSep (fun j C ↦ C = cylCodeZF (zfNat i) j (apply e j))
    ZFSet.omega.{u} (powersetIn V (codeBase (zfNat m)))
  have hFm : F ∈ V := by
    have hd : Definable2 V fun j C ↦
        ∃ b ∈ V, b = apply e j ∧
          ∀ z ∈ V, z ∈ C ↔ z = ZFSet.pair ∅ (ZFSet.pair (zfNat 2)
            (ZFSet.pair (zfNat i) (ZFSet.pair j b))) := by
      zfdef [def_app, app_mem (V := V)]
    refine pairSep_mem (hd.of_iff fun ρ hρ ↦ ?_) omega_mem (powersetIn_mem hcb)
    constructor
    · rintro ⟨b, _, rfl, hall⟩
      exact ZFSet.ext fun z ↦ by
        by_cases hz : z ∈ V
        · exact (hall z hz).trans (ZFSet.mem_singleton).symm
        · exact ⟨fun h ↦ (hz (TransitiveModel.trans (hρ 1) h)).elim,
            fun h ↦ (hz (TransitiveModel.trans (cylCodeZF_mem hi_m (hρ 0) (apply_mem heV (hρ 0)))
              h)).elim⟩
    · intro hEq
      refine ⟨apply e (ρ 0), apply_mem heV (hρ 0), rfl, fun z _ ↦ ?_⟩
      rw [hEq, cylCodeZF, ZFSet.mem_singleton]
  have hFfn : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn V (codeBase (zfNat m))) F :=
    ⟨Filling.pairSep_subset, fun j hj ↦ by
      have hbj : apply e j ∈ ZFSet.omega.{u} :=
        isOrdinal_omega.isTransitive (zfNat 2) (zfNat_mem_omega 2) (apply_mem_codomain hef hj)
      have hjm : j ∈ V := TransitiveModel.trans omega_mem hj
      have hbm : apply e j ∈ V := TransitiveModel.trans omega_mem hbj
      refine ⟨cylCodeZF (zfNat i) j (apply e j),
        Filling.pair_mem_pairSep.mpr ⟨hj, (mem_powersetIn hcb).mpr
          ⟨cylCodeZF_mem hi_m hjm hbm, cylCodeZF_sub (zfNat_mem_iff.mpr hi) hj hbj⟩, rfl⟩,
        fun _ hc ↦ (Filling.pair_mem_pairSep.mp hc).2.2⟩⟩
  have hFapp : ∀ j ∈ ZFSet.omega.{u}, apply F j = cylCodeZF (zfNat i) j (apply e j) :=
    fun j hj ↦ (Filling.pair_mem_pairSep.mp
      (pair_apply_mem (isFunction_of_isFunc hFfn) ((dom_eq_of_isFunc hFfn).symm ▸ hj))).2.2
  have hsub : ∀ j ∈ ZFSet.omega.{u}, apply F j ⊆ codeBase (zfNat m) := fun j hj ↦ by
    rw [hFapp j hj]
    exact cylCodeZF_sub (zfNat_mem_iff.mpr hi) hj
      (isOrdinal_omega.isTransitive (zfNat 2) (zfNat_mem_omega 2) (apply_mem_codomain hef hj))
  have hev := hasEval_interCode_of_sub hVW hFm hsub
    (A := fun j ↦ cylSet W (cantorRealsIn W) (zfNat m) (zfNat i) j (apply e j))
    fun j hj ↦ by
      rw [hFapp j hj]
      exact hasEval_cylCodeZF cantorRealsIn_mem (zfNat_mem_iff.mpr hi) hj
        (isOrdinal_omega.isTransitive (zfNat 2) (zfNat_mem_omega 2) (apply_mem_codomain hef hj))
  have hEq : ZFSet.sep (fun u ↦ ∀ j ∈ ZFSet.omega.{u},
        u ∈ cylSet W (cantorRealsIn W) (zfNat m) (zfNat i) j (apply e j))
      (tuples W (cantorRealsIn W) (zfNat m)) =
      ZFSet.sep (fun u ↦ apply u (zfNat i) = e) (tuples W (cantorRealsIn W) (zfNat m)) := by
    ext u; simp only [ZFSet.mem_sep, cylSet]; refine and_congr_right fun hu ↦ ?_
    have huf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega m)).mp hu
    have huif := (mem_cantorRealsIn.mp (apply_mem_codomain huf (zfNat_mem_iff.mpr hi))).2
    constructor
    · intro hall; exact func_ext huif hef fun j hj ↦ (hall j hj).2
    · intro hEq j hj; exact ⟨hu, hEq ▸ rfl⟩
  exact hEq ▸ hev

/-- `evalCodeOn` on `eqCoordCode V m i e` in any `W ⊇ V`. -/
theorem evalCodeOn_eqCoordCode_of_sub {V W : Set ZFSet.{u}}
    [TransitiveModel V] [TransitiveModel W] (hVW : V ⊆ W)
    {m i : ℕ} (hi : i < m) {e z : ZFSet.{u}} (he : e ∈ cantorRealsIn V)
    (hz : z ∈ tuples W (cantorRealsIn W) (zfNat m)) :
    evalCodeOn W m (eqCoordCode V m i e) z ↔ apply z (zfNat i) = e := by
  rw [evalCodeOn_iff_of_hasEval (hasEval_eqCoordCode_of_sub hVW hi he), ZFSet.mem_sep,
    and_iff_right hz]

set_option linter.longDeclaration false in
/-- Helper: given a countable `E₁ ⊆ cantorRealsIn V` in `V`, build an extension-invariant
code testing that all coordinates `n, …, n + k - 1` avoid `E₁`. -/
theorem exists_avoidsRightCode {V : Set ZFSet.{u}} [TransitiveModel V]
    (n k : ℕ) (hn : 0 < n) {E₁ : ZFSet.{u}} (hE₁m : E₁ ∈ V)
    (hE₁sub : E₁ ⊆ cantorRealsIn V) (hE₁c : IsCountableIn V E₁) :
    ∃ C_av ∈ V, C_av ⊆ codeBase (zfNat (n + k)) ∧
      ∀ (W : Set ZFSet.{u}) [TransitiveModel W], V ⊆ W →
        HasEval W (cantorRealsIn W) (zfNat (n + k)) C_av
          (ZFSet.sep (fun u ↦ ∀ i : Fin k, ∀ e ∈ E₁, apply u (zfNat (n + i.val)) ≠ e)
            (tuples W (cantorRealsIn W) (zfNat (n + k)))) := by
  have hm_pos : 0 < n + k := by omega
  rcases ZFSet.eq_empty_or_nonempty E₁ with rfl | ⟨e₀, he₀⟩
  · refine ⟨topCode V (n + k), topCode_mem (n + k),
      (hasEval_topCode cantorRealsIn_mem hm_pos).1, fun W _ hVW ↦ ?_⟩
    have hEq : ZFSet.sep (fun u ↦ ∀ i : Fin k, ∀ e ∈ (∅ : ZFSet.{u}),
          apply u (zfNat (n + i.val)) ≠ e) (tuples W (cantorRealsIn W) (zfNat (n + k))) =
        tuples W (cantorRealsIn W) (zfNat (n + k)) := by
      ext u; simp only [ZFSet.mem_sep]
      exact ⟨And.left, fun hu ↦ ⟨hu, fun _ e he ↦ (ZFSet.notMem_empty e he).elim⟩⟩
    exact hEq.symm ▸ hasEval_topCode_of_sub hVW hm_pos
  · obtain ⟨inj, hinjM, hinj⟩ := hE₁c
    have hdef_inv : Definable2 V fun j e ↦
        (ZFSet.pair e j ∈ inj ∧ e ∈ E₁) ∨
        ((¬ ∃ e' ∈ E₁, ZFSet.pair e' j ∈ inj) ∧ e = e₀) := by
      have _ : e₀ ∈ V := TransitiveModel.trans hE₁m he₀
      zfdef
    obtain ⟨g, hgm, hgf, hgs⟩ := exists_selector_of_definable omega_mem hE₁m hdef_inv fun j _ ↦ by
      by_cases h : ∃ e' ∈ E₁, ZFSet.pair e' j ∈ inj
      · obtain ⟨e', he', hp⟩ := h; exact ⟨e', he', .inl ⟨hp, he'⟩⟩
      · exact ⟨e₀, he₀, .inr ⟨h, rfl⟩⟩
    have hsurj : ∀ e ∈ E₁, ∃ j ∈ ZFSet.omega.{u}, apply g j = e := by
      intro e he
      obtain ⟨j, hj, -⟩ := hinj.1.2 e he
      have hjw := (ZFSet.pair_mem_prod.mp (hinj.1.1 hj)).2
      refine ⟨j, hjw, ?_⟩
      rcases hgs j hjw with ⟨hp, he'⟩ | ⟨hno, -⟩
      · exact hinj.2 _ he' _ he j hjw hp hj
      · exact (hno ⟨e, he, hj⟩).elim
    -- Build `neqCoordCode m i e`: rank-1 deterministic code for `∃ j ∈ ω, u(i)(j) ≠ e(j)`.
    let neqCoordCode (i : Fin k) (e : ZFSet.{u}) : ZFSet.{u} :=
      open Classical in
      insert (ZFSet.pair ∅ (zfNat 1))
        (ZFSet.sep (fun w ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          b = (if apply e j = ∅ then zfNat 1 else zfNat 0) ∧
          w = ZFSet.pair (ZFSet.pair ∅ j |> fun p ↦ ({p} : ZFSet.{u}))
            (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat (n + i.val)) (ZFSet.pair j b))))
          (codeBase (zfNat (n + k))))
    have hneq_sub : ∀ (i : Fin k) (e : ZFSet.{u}),
        neqCoordCode i e ⊆ codeBase (zfNat (n + k)) := fun i e w hw ↦ by
      rcases ZFSet.mem_insert_iff.mp hw with rfl | hsep
      · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega, ZFSet.mem_union.mpr (.inl
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))⟩
      · exact (ZFSet.mem_sep.mp hsep).1
    have hneq_mem : ∀ (i : Fin k) {e : ZFSet.{u}}, e ∈ V → neqCoordCode i e ∈ V := by
      open Classical in
      intro i e he
      have _ : e ∈ V := he
      have _ : (∅ : ZFSet.{u}) ∈ V := empty_mem V
      have _ : zfNat.{u} 0 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 0)
      have _ : zfNat.{u} 1 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 1)
      have _ : zfNat.{u} 2 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 2)
      have _ : zfNat.{u} (n + i.val) ∈ V :=
        TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega (n + i.val))
      have _ : ZFSet.omega.{u} ∈ V := omega_mem
      have hcb : codeBase (zfNat (n + k)) ∈ V :=
        codeBase_mem (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega (n + k)))
      have hdef : Definable1 V fun w ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          ((apply e j = ∅ ∧ b = zfNat 1) ∨ (apply e j ≠ ∅ ∧ b = zfNat 0)) ∧
          ∃ t ∈ V, (∀ z ∈ V, z ∈ t ↔ z = ZFSet.pair ∅ j) ∧
          w = ZFSet.pair t
            (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat (n + i.val)) (ZFSet.pair j b))) := by
        zfdef [def_app, app_mem (V := V)]
      refine insert_mem
        (pair_mem (empty_mem V) (TransitiveModel.trans omega_mem (zfNat_mem_omega 1)))
        (sep_mem_of_definable (hdef.of_iff fun ρ _ ↦ exists_congr fun j ↦ and_congr_right fun hj ↦
          exists_congr fun b ↦ and_congr_right fun _ ↦ ?_) hcb)
      have hsing_m : ({ZFSet.pair ∅ j} : ZFSet.{u}) ∈ V :=
        singleton_mem (pair_mem (empty_mem V) (TransitiveModel.trans omega_mem hj))
      have hb_iff : ((apply e j = ∅ ∧ b = zfNat 1) ∨ (apply e j ≠ ∅ ∧ b = zfNat 0)) ↔
          b = (if apply e j = ∅ then zfNat 1 else zfNat 0) := by
        by_cases h0 : apply e j = ∅ <;> simp [h0]
      constructor
      · rintro ⟨hb, t, htV, ht_iff, hw⟩
        have ht_eq : t = {ZFSet.pair ∅ j} := ZFSet.ext fun z ↦ by
          by_cases hz : z ∈ V
          · exact (ht_iff z hz).trans ZFSet.mem_singleton.symm
          · exact ⟨fun h ↦ (hz (TransitiveModel.trans htV h)).elim,
              fun h ↦ (hz (TransitiveModel.trans hsing_m h)).elim⟩
        refine ⟨hb_iff.mp hb, ?_⟩
        rw [ht_eq] at hw; exact hw
      · rintro ⟨hb, hw⟩
        exact ⟨hb_iff.mpr hb, {ZFSet.pair ∅ j}, hsing_m, fun _ _ ↦ ZFSet.mem_singleton, hw⟩
    have hneq_ev : ∀ (i : Fin k) {e : ZFSet.{u}}, e ∈ cantorRealsIn V →
        ∀ (W : Set ZFSet.{u}) [TransitiveModel W], V ⊆ W →
          HasEval W (cantorRealsIn W) (zfNat (n + k)) (neqCoordCode i e)
            (ZFSet.sep (fun u ↦ apply u (zfNat (n + i.val)) ≠ e)
              (tuples W (cantorRealsIn W) (zfNat (n + k)))) := by
      open Classical in
      intro i e he W _ hVW
      have heV : e ∈ V := (mem_cantorRealsIn.mp he).1
      have hef : ZFSet.IsFunc ZFSet.omega.{u} (zfNat 2) e := (mem_cantorRealsIn.mp he).2
      have hsub := hneq_sub i e
      have hsn_m : ∀ j ∈ ZFSet.omega.{u},
          ({ZFSet.pair ∅ j} : ZFSet.{u}) ∈ finSeqs ZFSet.omega.{u} :=
        fun j hj ↦ by
          have : ({ZFSet.pair ∅ j} : ZFSet.{u}) = snocSeq ∅ j := by
            unfold snocSeq
            have hd0 : dom (∅ : ZFSet.{u}) = ∅ := ZFSet.ext fun x ↦ by
              simp only [mem_dom, ZFSet.notMem_empty, exists_false]
            rw [hd0]; ext z; simp
          rw [this]; exact snocSeq_mem_finSeqs empty_mem_finSeqs_omega hj
      have h0_ne_sn : ∀ j, (∅ : ZFSet.{u}) ≠ ({ZFSet.pair ∅ j} : ZFSet.{u}) := fun j h ↦ by
        have hm : ZFSet.pair ∅ j ∈ ({ZFSet.pair ∅ j} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
        rw [← h] at hm; exact ZFSet.notMem_empty _ hm
      have hdet : IsDetCode (neqCoordCode i e) := fun s l₁ l₂ h1 h2 ↦ by
        rcases ZFSet.mem_insert_iff.mp h1 with e1 | s1 <;>
        rcases ZFSet.mem_insert_iff.mp h2 with e2 | s2
        · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
        · obtain ⟨j, _, _, _, _, e2⟩ := (ZFSet.mem_sep.mp s2).2
          exact (h0_ne_sn j ((ZFSet.pair_inj.mp e1).1.symm.trans (ZFSet.pair_inj.mp e2).1)).elim
        · obtain ⟨j, _, _, _, _, e1⟩ := (ZFSet.mem_sep.mp s1).2
          exact (h0_ne_sn j ((ZFSet.pair_inj.mp e2).1.symm.trans (ZFSet.pair_inj.mp e1).1)).elim
        · obtain ⟨j₁, _, b₁, _, hb1, e1⟩ := (ZFSet.mem_sep.mp s1).2
          obtain ⟨j₂, _, b₂, _, hb2, e2⟩ := (ZFSet.mem_sep.mp s2).2
          have hseq := (ZFSet.pair_inj.mp e1).1.symm.trans (ZFSet.pair_inj.mp e2).1
          have hj_eq : j₁ = j₂ :=
            (ZFSet.pair_inj.mp (ZFSet.singleton_inj.mp hseq)).2
          subst hj_eq; subst hb1; subst hb2
          exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
      have hωW : ZFSet.omega.{u} ∈ W := omega_mem
      have hfsW : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem hωW
      have hTW := tuples_mem _ (cantorRealsIn_mem (M := W)) _
        (TransitiveModel.trans (M := W) hωW (zfNat_mem_omega (n + k)))
      let flip (j : ZFSet.{u}) : ZFSet.{u} := if apply e j = ∅ then zfNat 1 else zfNat 0
      let A := ZFSet.sep (fun u ↦ apply u (zfNat (n + i.val)) ≠ e)
        (tuples W (cantorRealsIn W) (zfNat (n + k)))
      have hAm : A ∈ W := by
        have _ : e ∈ W := hVW heV
        have _ : zfNat.{u} (n + i.val) ∈ W :=
          TransitiveModel.trans (M := W) hωW (zfNat_mem_omega (n + i.val))
        exact sep_mem_of_definable (by zfdef [def_app, app_mem (V := W)]) hTW
      have hflip_def : Definable2 W fun j b ↦ b = flip j := by
        have _ : e ∈ W := hVW heV
        have _ : (∅ : ZFSet.{u}) ∈ W := empty_mem W
        have _ : zfNat.{u} 0 ∈ W := TransitiveModel.trans (M := W) hωW (zfNat_mem_omega 0)
        have _ : zfNat.{u} 1 ∈ W := TransitiveModel.trans (M := W) hωW (zfNat_mem_omega 1)
        exact (by zfdef [def_app, app_mem (V := W)] : Definable2 W fun j b ↦
          (apply e j = ∅ ∧ b = zfNat 1) ∨ (apply e j ≠ ∅ ∧ b = zfNat 0)).of_iff fun ρ _ ↦ by
          by_cases h0 : apply e (ρ 0) = ∅ <;> simp [flip, h0]
      let E_rest := ZFSet.sep (fun p ↦ ∃ j ∈ ZFSet.omega.{u},
          p = ZFSet.pair ({ZFSet.pair ∅ j})
            (cylSet W (cantorRealsIn W) (zfNat (n + k)) (zfNat (n + i.val)) j (flip j)))
        (ZFSet.prod (finSeqs ZFSet.omega.{u})
          (powersetIn W (tuples W (cantorRealsIn W) (zfNat (n + k)))))
      have hEr_m : E_rest ∈ W := by
        have hωtr := TransitiveModel.trans (M := W)
        have _ : (∅ : ZFSet.{u}) ∈ W := empty_mem W
        have _ : zfNat.{u} (n + i.val) ∈ W := hωtr hωW (zfNat_mem_omega (n + i.val))
        have _ := hTW
        have hcyl_d : Definable3 W fun j b S ↦
            ∀ u ∈ W, u ∈ S ↔ u ∈ tuples W (cantorRealsIn W) (zfNat (n + k)) ∧
              apply (apply u (zfNat (n + i.val))) j = b := by
          zfdef [def_app, app_mem (V := W)]
        have hd : Definable1 W fun p ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u}, b = flip j ∧
            ∃ t ∈ W, (∀ z ∈ W, z ∈ t ↔ z = ZFSet.pair ∅ j) ∧
            ∃ S ∈ W, (∀ u ∈ W, u ∈ S ↔ u ∈ tuples W (cantorRealsIn W) (zfNat (n + k)) ∧
              apply (apply u (zfNat (n + i.val))) j = b) ∧ p = ZFSet.pair t S := by
          zfdef [hflip_def, hcyl_d]
        exact sep_mem_of_definable (hd.of_iff fun σ _ ↦ by
          constructor
          · rintro ⟨j, hj, b, _, hb, t, htW, ht_iff, S, hSW, hS_iff, hp⟩
            subst hb
            have htm : ({ZFSet.pair ∅ j} : ZFSet.{u}) ∈ W :=
              singleton_mem (pair_mem (empty_mem W) (hωtr hωW hj))
            have hcm : cylSet W (cantorRealsIn W) (zfNat (n + k))
                (zfNat (n + i.val)) j (flip j) ∈ W := by
              have _ : j ∈ W := hωtr hωW hj
              have _ : flip j ∈ W := by
                by_cases h0 : apply e j = ∅
                · simp only [flip, h0, ↓reduceIte]; exact hωtr hωW (zfNat_mem_omega 1)
                · simp only [flip, h0, ↓reduceIte]; exact hωtr hωW (zfNat_mem_omega 0)
              exact sep_mem_of_definable (by zfdef [def_app, app_mem (V := W)]) hTW
            have ht_eq : t = {ZFSet.pair ∅ j} := ZFSet.ext fun z ↦ by
              by_cases hz : z ∈ W
              · exact (ht_iff z hz).trans ZFSet.mem_singleton.symm
              · exact ⟨fun h ↦ (hz (hωtr htW h)).elim,
                  fun h ↦ (hz (hωtr htm h)).elim⟩
            have hS_eq : S = cylSet W (cantorRealsIn W) (zfNat (n + k))
                (zfNat (n + i.val)) j (flip j) := ZFSet.ext fun u ↦ by
              by_cases hu : u ∈ W
              · rw [hS_iff u hu]; exact (ZFSet.mem_sep (p := fun u ↦
                  apply (apply u (zfNat (n + i.val))) j = flip j)).symm
              · exact ⟨fun h ↦ (hu (hωtr hSW h)).elim,
                  fun h ↦ (hu (hωtr hcm h)).elim⟩
            exact ⟨j, hj, by rw [hp, ht_eq, hS_eq]⟩
          · rintro ⟨j, hj, hp⟩
            have hbf : flip j ∈ ZFSet.omega.{u} := by
              by_cases h0 : apply e j = ∅ <;> simp [flip, h0, zfNat_mem_omega]
            have hcm : cylSet W (cantorRealsIn W) (zfNat (n + k))
                (zfNat (n + i.val)) j (flip j) ∈ W := by
              have _ : j ∈ W := hωtr hωW hj
              have _ : flip j ∈ W := hωtr hωW hbf
              exact sep_mem_of_definable (by zfdef [def_app, app_mem (V := W)]) hTW
            exact ⟨j, hj, flip j, hbf, rfl, {ZFSet.pair ∅ j},
              singleton_mem (pair_mem (empty_mem W) (hωtr hωW hj)),
              fun _ _ ↦ ZFSet.mem_singleton,
              cylSet W (cantorRealsIn W) (zfNat (n + k)) (zfNat (n + i.val)) j (flip j),
              hcm, fun _ _ ↦ ZFSet.mem_sep, hp⟩) (prod_mem hfsW (powersetIn_mem hTW))
      let E := insert (ZFSet.pair ∅ A) E_rest
      have hEm : E ∈ W := insert_mem (pair_mem (empty_mem W) hAm) hEr_m
      let rk := insert (ZFSet.pair ∅ (zfNat 1))
        (ZFSet.sep (fun p ↦ ∃ j ∈ ZFSet.omega.{u}, p = ZFSet.pair ({ZFSet.pair ∅ j}) (zfNat 0))
          (ZFSet.prod (finSeqs ZFSet.omega.{u}) (zfNat 2)))
      have hrkm : rk ∈ W := by
        have _ : (∅ : ZFSet.{u}) ∈ W := empty_mem W
        have _ : zfNat.{u} 0 ∈ W := TransitiveModel.trans (M := W) hωW (zfNat_mem_omega 0)
        have _ : zfNat.{u} 1 ∈ W := TransitiveModel.trans (M := W) hωW (zfNat_mem_omega 1)
        have h2W : zfNat.{u} 2 ∈ W := TransitiveModel.trans (M := W) hωW (zfNat_mem_omega 2)
        have hd : Definable1 W fun p ↦ ∃ j ∈ ZFSet.omega.{u},
            ∃ t ∈ W, (∀ z ∈ W, z ∈ t ↔ z = ZFSet.pair ∅ j) ∧ p = ZFSet.pair t (zfNat 0) := by
          zfdef
        exact insert_mem (pair_mem (empty_mem W) (TransitiveModel.trans hωW (zfNat_mem_omega 1)))
          (sep_mem_of_definable
            (hd.of_iff fun _ _ ↦ exists_congr fun j ↦ and_congr_right fun hj ↦ by
            have htm : ({ZFSet.pair ∅ j} : ZFSet.{u}) ∈ W :=
              singleton_mem (pair_mem (empty_mem W) (TransitiveModel.trans hωW hj))
            exact ⟨fun ⟨t, htW, hti, hp⟩ ↦ by
                have : t = {ZFSet.pair ∅ j} := ZFSet.ext fun z ↦ by
                  by_cases hz : z ∈ W
                  · exact (hti z hz).trans ZFSet.mem_singleton.symm
                  · exact ⟨fun h ↦ (hz (TransitiveModel.trans htW h)).elim,
                      fun h ↦ (hz (TransitiveModel.trans htm h)).elim⟩
                exact this ▸ hp,
              fun hp ↦ ⟨{ZFSet.pair ∅ j}, htm, fun _ _ ↦ ZFSet.mem_singleton, hp⟩⟩)
            (prod_mem hfsW h2W))
      have hEfn : IsFunction E := ⟨fun z hz ↦ by
          rcases ZFSet.mem_insert_iff.mp hz with rfl | hs
          · exact ⟨∅, A, rfl⟩
          · obtain ⟨_, _, _, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hs); exact ⟨_, _, rfl⟩,
        fun t v₁ v₂ h1 h2 ↦ by
          rcases ZFSet.mem_insert_iff.mp h1 with e1 | s1 <;>
          rcases ZFSet.mem_insert_iff.mp h2 with e2 | s2
          · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
          · obtain ⟨j, _, e2⟩ := (ZFSet.mem_sep.mp s2).2
            exact (h0_ne_sn j ((ZFSet.pair_inj.mp e1).1.symm.trans (ZFSet.pair_inj.mp e2).1)).elim
          · obtain ⟨j, _, e1⟩ := (ZFSet.mem_sep.mp s1).2
            exact (h0_ne_sn j ((ZFSet.pair_inj.mp e2).1.symm.trans (ZFSet.pair_inj.mp e1).1)).elim
          · obtain ⟨j₁, _, e1⟩ := (ZFSet.mem_sep.mp s1).2
            obtain ⟨j₂, _, e2⟩ := (ZFSet.mem_sep.mp s2).2
            have hj := (ZFSet.pair_inj.mp (ZFSet.singleton_inj.mp
              ((ZFSet.pair_inj.mp e1).1.symm.trans (ZFSet.pair_inj.mp e2).1))).2
            rw [(ZFSet.pair_inj.mp e1).2, (ZFSet.pair_inj.mp e2).2, hj]⟩
      have hRfn : IsFunction rk := ⟨fun z hz ↦ by
          rcases ZFSet.mem_insert_iff.mp hz with rfl | hs
          · exact ⟨∅, zfNat 1, rfl⟩
          · obtain ⟨_, _, _, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hs); exact ⟨_, _, rfl⟩,
        fun t v₁ v₂ h1 h2 ↦ by
          rcases ZFSet.mem_insert_iff.mp h1 with e1 | s1 <;>
          rcases ZFSet.mem_insert_iff.mp h2 with e2 | s2
          · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
          · obtain ⟨j, _, e2⟩ := (ZFSet.mem_sep.mp s2).2
            exact (h0_ne_sn j ((ZFSet.pair_inj.mp e1).1.symm.trans (ZFSet.pair_inj.mp e2).1)).elim
          · obtain ⟨j, _, e1⟩ := (ZFSet.mem_sep.mp s1).2
            exact (h0_ne_sn j ((ZFSet.pair_inj.mp e2).1.symm.trans (ZFSet.pair_inj.mp e1).1)).elim
          · obtain ⟨_, _, e1⟩ := (ZFSet.mem_sep.mp s1).2
            obtain ⟨_, _, e2⟩ := (ZFSet.mem_sep.mp s2).2
            exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm⟩
      have hmem_Ej : ∀ j ∈ ZFSet.omega.{u}, ZFSet.pair ({ZFSet.pair ∅ j})
          (cylSet W (cantorRealsIn W) (zfNat (n + k)) (zfNat (n + i.val)) j (flip j)) ∈ E :=
        fun j hj ↦ ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hsn_m j hj, (mem_powersetIn hTW).mpr
            ⟨by have _ : zfNat.{u} (n + i.val) ∈ W :=
                  TransitiveModel.trans (M := W) hωW (zfNat_mem_omega (n + i.val))
                have _ : flip j ∈ W := by
                  by_cases h0 : apply e j = ∅
                  · simp only [flip, h0, ↓reduceIte]
                    exact TransitiveModel.trans (M := W) hωW (zfNat_mem_omega 1)
                  · simp only [flip, h0, ↓reduceIte]
                    exact TransitiveModel.trans (M := W) hωW (zfNat_mem_omega 0)
                have _ : j ∈ W := TransitiveModel.trans (M := W) hωW hj
                exact sep_mem_of_definable (by zfdef [def_app, app_mem (V := W)]) hTW,
             ZFSet.sep_subset⟩⟩, j, hj, rfl⟩)
      have hmem_Rj : ∀ j ∈ ZFSet.omega.{u},
          ZFSet.pair ({ZFSet.pair ∅ j}) (zfNat 0) ∈ rk := fun j hj ↦
        ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hsn_m j hj, zfNat_mem_iff.mpr (by omega)⟩, j, hj, rfl⟩)
      have hdom_eq : dom rk = dom E := ZFSet.ext fun t ↦ by
        simp only [mem_dom]; constructor
        · rintro ⟨_, hz⟩; rcases ZFSet.mem_insert_iff.mp hz with e1 | s1
          · exact ⟨A, (ZFSet.pair_inj.mp e1).1 ▸ ZFSet.mem_insert _ _⟩
          · obtain ⟨j, hj, e1⟩ := (ZFSet.mem_sep.mp s1).2
            exact ⟨_, (ZFSet.pair_inj.mp e1).1 ▸ hmem_Ej j hj⟩
        · rintro ⟨_, hz⟩; rcases ZFSet.mem_insert_iff.mp hz with e1 | s1
          · exact ⟨zfNat 1, (ZFSet.pair_inj.mp e1).1 ▸ ZFSet.mem_insert _ _⟩
          · obtain ⟨j, hj, e1⟩ := (ZFSet.mem_sep.mp s1).2
            exact ⟨zfNat 0, (ZFSet.pair_inj.mp e1).1 ▸ hmem_Rj j hj⟩
      have hsnoc0 : ∀ j, snocSeq (∅ : ZFSet.{u}) j = {ZFSet.pair ∅ j} := fun j ↦ by
        unfold snocSeq
        have hd0 : dom (∅ : ZFSet.{u}) = ∅ := ZFSet.ext fun x ↦ by
          simp only [mem_dom, ZFSet.notMem_empty, exists_false]
        rw [hd0]; ext z; simp
      have hce : IsCodeEval W (cantorRealsIn W) (zfNat (n + k)) (neqCoordCode i e) E (zfNat 2) rk :=
        ⟨isOrdinal_zfNat 2, hEfn, hRfn, hdom_eq,
          fun t ht ↦ by
            obtain ⟨_, hz⟩ := mem_dom.mp (hdom_eq.symm ▸ ht)
            rcases ZFSet.mem_insert_iff.mp hz with e1 | s1
            · rw [(ZFSet.pair_inj.mp e1).1, apply_eq_of_mem hRfn (ZFSet.mem_insert _ _)]
              exact zfNat_mem_iff.mpr (by omega)
            · obtain ⟨j, hj, e1⟩ := (ZFSet.mem_sep.mp s1).2
              rw [(ZFSet.pair_inj.mp e1).1, apply_eq_of_mem hRfn (hmem_Rj j hj)]
              exact zfNat_mem_iff.mpr (by omega),
          fun t ht ↦ by
            obtain ⟨_, hz⟩ := mem_dom.mp ht
            rcases ZFSet.mem_insert_iff.mp hz with e1 | s1
            · rw [(ZFSet.pair_inj.mp e1).1]
              refine .inr (.inr ⟨ZFSet.mem_insert _ _, fun j hj ↦
                ⟨mem_dom.mpr ⟨_, (hsnoc0 j).symm ▸ hmem_Ej j hj⟩, by
                  rw [hsnoc0 j, apply_eq_of_mem hRfn (hmem_Rj j hj),
                    apply_eq_of_mem hRfn (ZFSet.mem_insert _ _)]
                  exact ZFSet.mem_singleton.mpr rfl⟩, ?_⟩)
              rw [apply_eq_of_mem hEfn (ZFSet.mem_insert _ _)]
              ext u; simp only [A, ZFSet.mem_sep]
              refine and_congr_right fun hu ↦ ?_
              have huf := (mem_tuples (cantorRealsIn_mem (M := W)) (zfNat_mem_omega (n + k))).mp hu
              have huif := (mem_cantorRealsIn.mp
                (apply_mem_codomain huf (zfNat_mem_iff.mpr (by omega : n + i.val < n + k)))).2
              constructor
              · intro hne
                by_contra hno
                apply hne; refine func_ext huif hef fun j hj ↦ ?_
                by_contra hdiff
                have hbj := apply_mem_codomain huif hj
                have hej := apply_mem_codomain hef hj
                have hhit : apply (apply u (zfNat (n + i.val))) j = flip j := by
                  rcases ZFSet.mem_insert_iff.mp hej with h1 | h0 <;>
                  rcases ZFSet.mem_insert_iff.mp hbj with u1 | u0
                  · exfalso; exact hdiff (u1.trans h1.symm)
                  · have hne0 : apply e j ≠ ∅ := by
                      rw [h1]
                      exact fun h ↦ by
                        have hm : (∅ : ZFSet.{u}) ∈ zfNat.{u} 1 := ZFSet.mem_singleton.mpr rfl
                        rw [h] at hm; exact ZFSet.notMem_empty _ hm
                    have hu0' : apply (apply u (zfNat (n + i.val))) j = zfNat 0 :=
                      ZFSet.mem_singleton.mp u0
                    simpa [flip, hne0] using hu0'
                  · have he0 : apply e j = ∅ := ZFSet.mem_singleton.mp h0
                    simpa [flip, he0] using u1
                  · exfalso
                    exact hdiff
                      ((ZFSet.mem_singleton.mp u0).trans (ZFSet.mem_singleton.mp h0).symm)
                exact hno ⟨j, hj, (by
                  rw [hsnoc0 j, apply_eq_of_mem hEfn (hmem_Ej j hj)]
                  exact ZFSet.mem_sep.mpr ⟨hu, hhit⟩)⟩
              · rintro ⟨j, hj, hmem⟩ hEq
                rw [hsnoc0 j, apply_eq_of_mem hEfn (hmem_Ej j hj)] at hmem
                have hhit := (ZFSet.mem_sep.mp hmem).2
                rw [hEq] at hhit
                by_cases h0 : apply e j = ∅
                · rw [h0] at hhit; simp only [flip, h0, ↓reduceIte] at hhit
                  have hm : (∅ : ZFSet.{u}) ∈ zfNat.{u} 1 := ZFSet.mem_singleton.mpr rfl
                  have h10 : zfNat.{u} 1 = ∅ := hhit.symm
                  rw [h10] at hm; exact ZFSet.notMem_empty _ hm
                · simp only [flip, h0, ↓reduceIte] at hhit; exact h0 hhit
            · obtain ⟨j, hj, e1⟩ := (ZFSet.mem_sep.mp s1).2
              rw [(ZFSet.pair_inj.mp e1).1]
              have hbf : flip j ∈ ZFSet.omega.{u} := by
                by_cases h0 : apply e j = ∅ <;> simp [flip, h0, zfNat_mem_omega]
              refine .inl ⟨zfNat (n + i.val), zfNat_mem_iff.mpr (by omega), j, hj, flip j, hbf,
                ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
                  ⟨hsn_m j hj, ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
                    ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
                      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (by omega),
                        ZFSet.pair_mem_prod.mpr ⟨hj, hbf⟩⟩⟩,
                     zfNat (n + i.val), zfNat_mem_iff.mpr (by omega), j, hj, flip j, hbf, rfl⟩))⟩,
                  j, hj, flip j, hbf, rfl, rfl⟩),
                apply_eq_of_mem hEfn (hmem_Ej j hj)⟩⟩
      exact ⟨hsub, hdet, E, hEm, zfNat 2, TransitiveModel.trans hωW (zfNat_mem_omega 2),
        rk, hrkm, hce, mem_dom.mpr ⟨A, ZFSet.mem_insert _ _⟩,
        apply_eq_of_mem hEfn (ZFSet.mem_insert _ _)⟩
    -- Build conjunction over `e ∈ E₁` for each `i : Fin k` using `interCode`.
    have hfor_i : ∀ (i : Fin k), ∃ C_i ∈ V, C_i ⊆ codeBase (zfNat (n + k)) ∧
        ∀ (W : Set ZFSet.{u}) [TransitiveModel W], V ⊆ W →
          HasEval W (cantorRealsIn W) (zfNat (n + k)) C_i
            (ZFSet.sep (fun u ↦ ∀ e ∈ E₁, apply u (zfNat (n + i.val)) ≠ e)
              (tuples W (cantorRealsIn W) (zfNat (n + k)))) := fun i ↦ by
      open Classical in
      have hcb := codeBase_mem (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega (n + k)))
      let F := ZFSet.pairSep (fun r C ↦ C = neqCoordCode i (apply g r))
        ZFSet.omega.{u} (powersetIn V (codeBase (zfNat (n + k))))
      have hFm : F ∈ V := by
        have _ : g ∈ V := hgm
        have _ : (∅ : ZFSet.{u}) ∈ V := empty_mem V
        have _ : zfNat.{u} 0 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 0)
        have _ : zfNat.{u} 1 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 1)
        have _ : zfNat.{u} 2 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 2)
        have _ : zfNat.{u} (n + i.val) ∈ V :=
          TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega (n + i.val))
        have _ : ZFSet.omega.{u} ∈ V := omega_mem
        have _ : codeBase (zfNat (n + k)) ∈ V := hcb
        have hd : Definable2 V fun r C ↦
            ∃ e ∈ V, e = apply g r ∧
            ∀ w ∈ V, w ∈ C ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
              (w ∈ codeBase (zfNat (n + k)) ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
                ((apply e j = ∅ ∧ b = zfNat 1) ∨ (apply e j ≠ ∅ ∧ b = zfNat 0)) ∧
                ∃ t ∈ V, (∀ z ∈ V, z ∈ t ↔ z = ZFSet.pair ∅ j) ∧
                w = ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat (n + i.val))
                  (ZFSet.pair j b)))) := by
          zfdef [def_app, app_mem (V := V)]
        refine pairSep_mem (hd.of_iff fun ρ hρ ↦ ?_) omega_mem (powersetIn_mem hcb)
        constructor
        · rintro ⟨e, heV, rfl, hall⟩
          have hnm := hneq_mem i heV
          refine ZFSet.ext fun w ↦ ?_
          by_cases hw : w ∈ V
          · rw [hall w hw]; dsimp only [neqCoordCode]; rw [ZFSet.mem_insert_iff, ZFSet.mem_sep]
            refine or_congr_right (and_congr_right fun _ ↦ exists_congr fun j ↦
              and_congr_right fun hj ↦ exists_congr fun b ↦ and_congr_right fun _ ↦ ?_)
            have hsm : ({ZFSet.pair ∅ j} : ZFSet.{u}) ∈ V :=
              singleton_mem (pair_mem (empty_mem V) (TransitiveModel.trans omega_mem hj))
            have hb_iff : ((apply (apply g (ρ 0)) j = ∅ ∧ b = zfNat 1) ∨
                  (apply (apply g (ρ 0)) j ≠ ∅ ∧ b = zfNat 0)) ↔
                b = (if apply (apply g (ρ 0)) j = ∅ then zfNat 1 else zfNat 0) := by
              by_cases h0 : apply (apply g (ρ 0)) j = ∅ <;> simp [h0]
            exact ⟨fun ⟨hb, t, htV, hti, hp⟩ ↦ ⟨hb_iff.mp hb, (ZFSet.ext fun z ↦ by
                by_cases hz : z ∈ V
                · exact (hti z hz).trans ZFSet.mem_singleton.symm
                · exact ⟨fun h ↦ (hz (TransitiveModel.trans htV h)).elim,
                    fun h ↦ (hz (TransitiveModel.trans hsm h)).elim⟩) ▸ hp⟩,
              fun ⟨hb, hp⟩ ↦ ⟨hb_iff.mpr hb, {ZFSet.pair ∅ j}, hsm,
                fun _ _ ↦ ZFSet.mem_singleton, hp⟩⟩
          · exact ⟨fun h ↦ (hw (TransitiveModel.trans (hρ 1) h)).elim,
              fun h ↦ (hw (TransitiveModel.trans hnm h)).elim⟩
        · intro hEq
          refine ⟨apply g (ρ 0), apply_mem hgm (hρ 0), rfl, fun w _ ↦ ?_⟩
          rw [hEq]; dsimp only [neqCoordCode]; rw [ZFSet.mem_insert_iff, ZFSet.mem_sep]
          refine or_congr_right (and_congr_right fun _ ↦ exists_congr fun j ↦
            and_congr_right fun hj ↦ exists_congr fun b ↦ and_congr_right fun _ ↦ ?_)
          have hsm : ({ZFSet.pair ∅ j} : ZFSet.{u}) ∈ V :=
            singleton_mem (pair_mem (empty_mem V) (TransitiveModel.trans omega_mem hj))
          have hb_iff : ((apply (apply g (ρ 0)) j = ∅ ∧ b = zfNat 1) ∨
                (apply (apply g (ρ 0)) j ≠ ∅ ∧ b = zfNat 0)) ↔
              b = (if apply (apply g (ρ 0)) j = ∅ then zfNat 1 else zfNat 0) := by
            by_cases h0 : apply (apply g (ρ 0)) j = ∅ <;> simp [h0]
          exact ⟨fun ⟨hb, hp⟩ ↦ ⟨hb_iff.mpr hb, {ZFSet.pair ∅ j}, hsm,
              fun _ _ ↦ ZFSet.mem_singleton, hp⟩,
            fun ⟨hb, t, htV, hti, hp⟩ ↦ ⟨hb_iff.mp hb, (ZFSet.ext fun z ↦ by
              by_cases hz : z ∈ V
              · exact (hti z hz).trans ZFSet.mem_singleton.symm
              · exact ⟨fun h ↦ (hz (TransitiveModel.trans htV h)).elim,
                  fun h ↦ (hz (TransitiveModel.trans hsm h)).elim⟩) ▸ hp⟩⟩
      have hFfn : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn V (codeBase (zfNat (n + k)))) F :=
        ⟨Filling.pairSep_subset, fun r hr ↦ by
          have heV := apply_mem hgm (TransitiveModel.trans omega_mem hr)
          exact ⟨_, Filling.pair_mem_pairSep.mpr
            ⟨hr, (mem_powersetIn hcb).mpr ⟨hneq_mem i heV, hneq_sub i _⟩, rfl⟩,
            fun _ hc ↦ (Filling.pair_mem_pairSep.mp hc).2.2⟩⟩
      have hFapp : ∀ r ∈ ZFSet.omega.{u}, apply F r = neqCoordCode i (apply g r) :=
        fun r hr ↦ (Filling.pair_mem_pairSep.mp
          (pair_apply_mem (isFunction_of_isFunc hFfn) ((dom_eq_of_isFunc hFfn).symm ▸ hr))).2.2
      have hFsub : ∀ r ∈ ZFSet.omega.{u}, apply F r ⊆ codeBase (zfNat (n + k)) := fun r hr ↦
        ((mem_powersetIn hcb).mp (apply_mem_codomain hFfn hr)).2
      have hFdom : ∀ r ∈ ZFSet.omega.{u}, ∀ s y,
          ZFSet.pair s y ∈ apply F r → s ∈ finSeqs ZFSet.omega.{u} := fun r hr _ _ h ↦
        (ZFSet.pair_mem_prod.mp (hFsub r hr h)).1
      refine ⟨interCode V (n + k) F, interCode_mem (n + k) hFm hFdom,
        (hasEval_interCode_of_sub (fun _ h ↦ h) hFm hFsub
          (A := fun r ↦ ZFSet.sep (fun u ↦ apply u (zfNat (n + i.val)) ≠ apply g r)
            (tuples V (cantorRealsIn V) (zfNat (n + k))))
          fun r hr ↦ by
            rw [hFapp r hr]
            exact hneq_ev i (hE₁sub (apply_mem_codomain hgf hr)) V (fun _ h ↦ h)).1,
        fun W _ hVW ↦ ?_⟩
      have hev := hasEval_interCode_of_sub hVW hFm hFsub
        (A := fun r ↦ ZFSet.sep (fun u ↦ apply u (zfNat (n + i.val)) ≠ apply g r)
          (tuples W (cantorRealsIn W) (zfNat (n + k))))
        fun r hr ↦ by
          rw [hFapp r hr]
          exact hneq_ev i (hE₁sub (apply_mem_codomain hgf hr)) W hVW
      have hEq : ZFSet.sep (fun u ↦ ∀ r ∈ ZFSet.omega.{u},
            u ∈ ZFSet.sep (fun u ↦ apply u (zfNat (n + i.val)) ≠ apply g r)
              (tuples W (cantorRealsIn W) (zfNat (n + k))))
          (tuples W (cantorRealsIn W) (zfNat (n + k))) =
          ZFSet.sep (fun u ↦ ∀ e ∈ E₁, apply u (zfNat (n + i.val)) ≠ e)
            (tuples W (cantorRealsIn W) (zfNat (n + k))) := by
        ext u; simp only [ZFSet.mem_sep]
        refine and_congr_right fun hu ↦ ⟨fun hall e he ↦ ?_,
          fun hall r hr ↦ ⟨hu, hall _ (apply_mem_codomain hgf hr)⟩⟩
        obtain ⟨r, hr, rfl⟩ := hsurj e he
        exact (hall r hr).2
      exact hEq ▸ hev
    -- Combine the `k` codes with `pairInterCode`.
    have hfold : ∀ r : ℕ, r ≤ k →
        ∃ C_r ∈ V, C_r ⊆ codeBase (zfNat (n + k)) ∧
          ∀ (W : Set ZFSet.{u}) [TransitiveModel W], V ⊆ W →
            HasEval W (cantorRealsIn W) (zfNat (n + k)) C_r
              (ZFSet.sep (fun u ↦ ∀ i : Fin k, i.val < r → ∀ e ∈ E₁,
                  apply u (zfNat (n + i.val)) ≠ e)
                (tuples W (cantorRealsIn W) (zfNat (n + k)))) := by
      intro r; induction r with
      | zero =>
        intro _
        refine ⟨topCode V (n + k), topCode_mem (n + k),
          (hasEval_topCode cantorRealsIn_mem hm_pos).1, fun W _ hVW ↦ ?_⟩
        have hEq : ZFSet.sep (fun u ↦ ∀ i : Fin k, i.val < 0 → ∀ e ∈ E₁,
              apply u (zfNat (n + i.val)) ≠ e) (tuples W (cantorRealsIn W) (zfNat (n + k))) =
            tuples W (cantorRealsIn W) (zfNat (n + k)) := by
          ext u; simp only [ZFSet.mem_sep]
          exact ⟨And.left, fun hu ↦ ⟨hu, fun _ hi ↦ (Nat.not_lt_zero _ hi).elim⟩⟩
        exact hEq.symm ▸ hasEval_topCode_of_sub hVW hm_pos
      | succ r ih =>
        intro hr
        obtain ⟨C_prev, hCpV, _, hCp_ev⟩ := ih (Nat.le_of_succ_le hr)
        obtain ⟨C_cur, hCcV, _, hCc_ev⟩ := hfor_i ⟨r, hr⟩
        let C_new := pairInterCode V (n + k) C_prev C_cur
        have hCnV : C_new ∈ V := pairInterCode_mem_bcl hCpV hCcV
        have hCn_s := (hasEval_pairInterCode cantorRealsIn_mem hCpV hCcV
          (hCp_ev V (fun _ h ↦ h)) (hCc_ev V (fun _ h ↦ h))).1
        refine ⟨C_new, hCnV, hCn_s, fun W _ hVW ↦ ?_⟩
        have hEqC : C_new = pairInterCode W (n + k) C_prev C_cur :=
          pairInterCode_eq_of_sub_cs hVW (n + k) hCpV hCcV
            (hasEval_negCode cantorRealsIn_mem (hCp_ev V (fun _ h ↦ h))).1
            (hasEval_negCode cantorRealsIn_mem (hCc_ev V (fun _ h ↦ h))).1
        rw [hEqC]
        have hI := hasEval_pairInterCode cantorRealsIn_mem (hVW hCpV) (hVW hCcV)
          (hCp_ev W hVW) (hCc_ev W hVW)
        have hEq : ZFSet.sep (fun u ↦ ∀ i : Fin k, i.val < r → ∀ e ∈ E₁,
                apply u (zfNat (n + i.val)) ≠ e) (tuples W (cantorRealsIn W) (zfNat (n + k))) ∩
              ZFSet.sep (fun u ↦ ∀ e ∈ E₁, apply u (zfNat (n + r)) ≠ e)
                (tuples W (cantorRealsIn W) (zfNat (n + k))) =
            ZFSet.sep (fun u ↦ ∀ i : Fin k, i.val < r + 1 → ∀ e ∈ E₁,
                apply u (zfNat (n + i.val)) ≠ e) (tuples W (cantorRealsIn W) (zfNat (n + k))) := by
          ext u; simp only [ZFSet.mem_inter, ZFSet.mem_sep]
          exact ⟨fun ⟨⟨hu, h1⟩, ⟨_, h2⟩⟩ ↦ ⟨hu, fun i hi ↦
              (Nat.lt_succ_iff_lt_or_eq.mp hi).elim (h1 i) (fun he ↦ by
                have : i.val = r := he; rwa [this])⟩,
            fun ⟨hu, h⟩ ↦ ⟨⟨hu, fun i hi ↦ h i (Nat.lt_succ_of_lt hi)⟩,
              ⟨hu, h ⟨r, hr⟩ (Nat.lt_succ_self r)⟩⟩⟩
        exact hEq ▸ hI
    obtain ⟨C_av, hCm, hCs, hCev⟩ := hfold k le_rfl
    refine ⟨C_av, hCm, hCs, fun W _ hVW ↦ ?_⟩
    have hEq : ZFSet.sep (fun u ↦ ∀ i : Fin k, i.val < k → ∀ e ∈ E₁,
          apply u (zfNat (n + i.val)) ≠ e) (tuples W (cantorRealsIn W) (zfNat (n + k))) =
        ZFSet.sep (fun u ↦ ∀ i : Fin k, ∀ e ∈ E₁, apply u (zfNat (n + i.val)) ≠ e)
          (tuples W (cantorRealsIn W) (zfNat (n + k))) := by
      ext u; simp only [ZFSet.mem_sep]
      exact and_congr_right fun _ ↦ ⟨fun h i ↦ h i i.isLt, fun h i _ ↦ h i⟩
    exact hEq ▸ hCev W hVW

/-! ### 3. `sliceRightCode`: fixing the last `k` coordinates to a ground tuple `y` -/

/-- Reachable non-shadowed nodes in `D = dom E` (no proper prefix in `D` is a leaf of `C`). -/
def reachDom (D C : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∀ s ∈ D, s ⊆ t → s ≠ t →
    ¬ ∃ lbl, ZFSet.pair s lbl ∈ C ∧ lbl ≠ zfNat 0 ∧ lbl ≠ zfNat 1) D

/-- Concrete deterministic code fixing the last `k` coordinates of an `(n + k)`-ary
code `C` (with `0 < n`) to a ground tuple `y ∈ (2^ω)^k`, restricted to `Dr`. -/
def sliceRightCodeFin (n k : ℕ) (Dr y C : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  let tagTrue (m : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0)
      (if m = ∅ then zfNat 0 else zfNat 1)))
  let isTrueLeaf (t : ZFSet.{u}) : Prop :=
    ∃ d : Fin k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat (n + d.val)) (ZFSet.pair j b))) ∈ C ∧
      ZFSet.pair j b ∈ apply y (zfNat d.val)
  let isFalseLeaf (t : ZFSet.{u}) : Prop :=
    ∃ d : Fin k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat (n + d.val)) (ZFSet.pair j b))) ∈ C ∧
      ZFSet.pair j b ∉ apply y (zfNat d.val)
  ZFSet.sep (fun p ↦
    (p ∈ C ∧ ∃ t ∈ Dr, ∃ lbl, p = ZFSet.pair t lbl ∧
      (lbl = zfNat 0 ∨ lbl = zfNat 1 ∨
       ∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
         lbl = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)))) ∨
    (∃ t ∈ Dr, isTrueLeaf t ∧
      (p = ZFSet.pair t (zfNat 1) ∨
       ∃ m ∈ ZFSet.omega.{u}, p = ZFSet.pair (snocSeq t m) (tagTrue m))) ∨
    (∃ t ∈ Dr, isFalseLeaf t ∧
      (p = ZFSet.pair t (zfNat 0) ∨
       p = ZFSet.pair (snocSeq t (zfNat 0)) (zfNat 1) ∨
       ∃ m ∈ ZFSet.omega.{u}, p = ZFSet.pair (snocSeq (snocSeq t (zfNat 0)) m) (tagTrue m))))
    (codeBase (zfNat n))

set_option linter.longDeclaration false in
/-- Clean semantic wrapper: `sliceRightCodeFin` produces a `V`-code of arity `n`
whose evaluation in EVERY transitive extension `W ⊇ V` agrees with evaluating
`C` at `concatTuple n k x y`. -/
theorem exists_sliceRightCode_of_dom {V : Set ZFSet.{u}} [TransitiveModel V]
    {n k : ℕ} (hn : 0 < n) {C E α₀ rk A y : ZFSet.{u}}
    (hCm : C ∈ V) (hCsub : C ⊆ codeBase (zfNat (n + k))) (hdet : IsDetCode C)
    (hEm : E ∈ V) (hα₀m : α₀ ∈ V) (hrkm : rk ∈ V)
    (hce : IsCodeEval V (cantorRealsIn V) (zfNat (n + k)) C E α₀ rk)
    (hd0 : ∅ ∈ dom E) (_hA : apply E ∅ = A)
    (hy : y ∈ tuples V (cantorRealsIn V) (zfNat k)) :
    let Dr := reachDom (dom E) C
    let Cs := sliceRightCodeFin n k Dr y C
    Cs ∈ V ∧ Cs ⊆ codeBase (zfNat n) ∧
      ∃ As ∈ V, HasEval V (cantorRealsIn V) (zfNat n) Cs As ∧
      ∀ (W : Set ZFSet.{u}) [TransitiveModel W], V ⊆ W →
        ∀ x ∈ tuples W (cantorRealsIn W) (zfNat n),
          evalCodeOn W n Cs x ↔ evalCodeOn W (n + k) C (concatTuple n k x y) := by
  intro Dr Cs
  have h0m : (∅ : ZFSet.{u}) ∈ V := empty_mem V
  have h1m : zfNat.{u} 1 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have hnm : zfNat.{u} n ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
  have hnkm : zfNat.{u} (n + k) ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega (n + k))
  have hωm : ZFSet.omega.{u} ∈ V := omega_mem
  have hfs_m : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem hωm
  have hcb_m : codeBase (zfNat n) ∈ V := codeBase_mem hnm
  have hDm : dom E ∈ V := dom_mem hEm
  have hym : y ∈ V := TransitiveModel.trans (tuples_mem _ cantorRealsIn_mem _
    (TransitiveModel.trans hωm (zfNat_mem_omega k))) hy
  have hyf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega k)).mp hy
  -- Helper: `zfNat (i_idx - n)` recovery for `i ∈ zfNat (n + k) \ zfNat n`.
  have hidx_eq : ∀ i ∈ zfNat.{u} (n + k), i ∉ zfNat.{u} n →
      ∃ d : Fin k, i = zfNat (n + d.val) := fun i hi hni ↦ by
    obtain ⟨j, rfl⟩ := index_cases hi
    have hge : n ≤ j.val := by
      by_contra hlt; exact hni (zfNat_mem_iff.mpr (Nat.lt_of_not_ge hlt))
    have hd : j.val - n < k := by have := j.isLt; omega
    have hj_eq : j.val = n + (j.val - n) := by omega
    exact ⟨⟨j.val - n, hd⟩, congrArg zfNat hj_eq⟩
  let isLeafLbl (lbl : ZFSet.{u}) : Prop := lbl ≠ zfNat 0 ∧ lbl ≠ zfNat 1
  have hDr_m : Dr ∈ V := by
    have _ : C ∈ V := hCm; have _ : dom E ∈ V := hDm
    have h0' : zfNat.{u} 0 ∈ V := h0m
    have h1' : zfNat.{u} 1 ∈ V := h1m
    have hd : Definable1 V fun t ↦ ∀ s ∈ dom E, s ⊆ t → s ≠ t →
        ¬ ∃ lbl ∈ V, ZFSet.pair s lbl ∈ C ∧ lbl ≠ zfNat 0 ∧ lbl ≠ zfNat 1 := by
      zfdef
    exact sep_mem_of_definable (hd.of_iff fun _ _ ↦ forall_congr' fun s ↦
      imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
      not_congr ⟨fun ⟨lbl, _, h⟩ ↦ ⟨lbl, h⟩, fun ⟨lbl, hp, h⟩ ↦
        ⟨lbl, TransitiveModel.trans (TransitiveModel.trans hCm hp)
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)) |> fun hx ↦
            TransitiveModel.trans hx (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)),
         hp, h⟩⟩) hDm
  have hDr_sub : Dr ⊆ dom E := ZFSet.sep_subset
  have h0_Dr : ∅ ∈ Dr := ZFSet.mem_sep.mpr ⟨hd0, fun s hs hsub hne _ ↦
    hne (ZFSet.ext fun z ↦ ⟨fun hz ↦ (ZFSet.notMem_empty z (hsub hz)).elim,
      fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩)⟩
  have hsnoc_sub : ∀ {t m : ZFSet.{u}}, t ∈ finSeqs ZFSet.omega.{u} → m ∈ ZFSet.omega.{u} →
      t ⊆ snocSeq t m ∧ t ≠ snocSeq t m := fun {t m} ht hm ↦ by
    obtain ⟨len, hlen, htf⟩ := mem_finSeqs.mp ht
    have hdom_t : dom t = len := dom_eq_of_isFunc htf
    refine ⟨fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun hEq ↦ ?_⟩
    have hmem : ZFSet.pair len m ∈ snocSeq t m := by
      unfold snocSeq; rw [hdom_t]; exact ZFSet.mem_insert _ _
    rw [← hEq] at hmem
    have hld : len ∈ dom t := mem_dom.mpr ⟨m, hmem⟩
    exact ZFSet.mem_irrefl len (hdom_t ▸ hld)
  have hsnoc_inj : ∀ {t₁ m₁ t₂ m₂ : ZFSet.{u}},
      t₁ ∈ finSeqs ZFSet.omega.{u} → t₂ ∈ finSeqs ZFSet.omega.{u} →
      snocSeq t₁ m₁ = snocSeq t₂ m₂ → t₁ = t₂ ∧ m₁ = m₂ := by
    intro t₁ m₁ t₂ m₂ ht₁ ht₂ hEq
    obtain ⟨l₁, hl₁, hf₁⟩ := mem_finSeqs.mp ht₁
    obtain ⟨l₂, hl₂, hf₂⟩ := mem_finSeqs.mp ht₂
    have hd1 : dom t₁ = l₁ := dom_eq_of_isFunc hf₁
    have hd2 : dom t₂ = l₂ := dom_eq_of_isFunc hf₂
    have hds : ∀ t l m, ZFSet.IsFunc l ZFSet.omega.{u} t → dom t = l →
        dom (snocSeq t m) = insert l l := fun t l m hf hd ↦
      ZFSet.ext fun a ↦ by
        simp only [mem_dom, snocSeq, hd, ZFSet.mem_insert_iff]
        constructor
        · rintro ⟨w, hp | ht⟩
          · exact .inl (ZFSet.pair_inj.mp hp).1
          · exact .inr (hd ▸ mem_dom.mpr ⟨w, ht⟩)
        · rintro (rfl | ha)
          · exact ⟨m, .inl rfl⟩
          · obtain ⟨w, hw⟩ := mem_dom.mp (hd.symm ▸ ha)
            exact ⟨w, .inr hw⟩
    have hl_eq : l₁ = l₂ := by
      have hd_eq := congrArg dom hEq
      rw [hds t₁ l₁ m₁ hf₁ hd1, hds t₂ l₂ m₂ hf₂ hd2] at hd_eq
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hl₁)
          (isOrdinal_omega.mem hl₂) with hlt | heq | hgt
      · exfalso
        have : l₂ ∈ insert l₁ l₁ := hd_eq.symm ▸ ZFSet.mem_insert l₂ l₂
        rcases ZFSet.mem_insert_iff.mp this with h2e | h2
        · rw [h2e] at hlt; exact ZFSet.mem_irrefl l₁ hlt
        · exact ZFSet.mem_irrefl l₂ ((isOrdinal_omega.mem hl₂).isTransitive l₁ hlt h2)
      · exact heq
      · exfalso
        have : l₁ ∈ insert l₂ l₂ := hd_eq ▸ ZFSet.mem_insert l₁ l₁
        rcases ZFSet.mem_insert_iff.mp this with h1e | h1
        · rw [h1e] at hgt; exact ZFSet.mem_irrefl l₂ hgt
        · exact ZFSet.mem_irrefl l₁ ((isOrdinal_omega.mem hl₁).isTransitive l₂ hgt h1)
    subst hl_eq
    have hmem1 : ZFSet.pair l₁ m₁ ∈ snocSeq t₂ m₂ :=
      hEq ▸ (by unfold snocSeq; rw [hd1]; exact ZFSet.mem_insert _ _)
    have hm_eq : m₁ = m₂ := by
      unfold snocSeq at hmem1; rw [hd2] at hmem1
      rcases ZFSet.mem_insert_iff.mp hmem1 with hp | ht2
      · exact (ZFSet.pair_inj.mp hp).2
      · have hld : l₁ ∈ dom t₂ := mem_dom.mpr ⟨m₁, ht2⟩
        exact (ZFSet.mem_irrefl l₁ (hd2 ▸ hld)).elim
    subst hm_eq
    have ht_eq : t₁ = t₂ := ZFSet.ext fun z ↦ by
      constructor
      · intro hz
        have hzs : z ∈ snocSeq t₂ m₁ := hEq ▸ ZFSet.mem_insert_of_mem _ hz
        unfold snocSeq at hzs; rw [hd2] at hzs
        rcases ZFSet.mem_insert_iff.mp hzs with hp | ht2
        · exfalso; rw [hp] at hz
          have hld : l₁ ∈ dom t₁ := mem_dom.mpr ⟨m₁, hz⟩
          exact ZFSet.mem_irrefl l₁ (hd1 ▸ hld)
        · exact ht2
      · intro hz
        have hzs : z ∈ snocSeq t₁ m₁ := hEq.symm ▸ ZFSet.mem_insert_of_mem _ hz
        unfold snocSeq at hzs; rw [hd1] at hzs
        rcases ZFSet.mem_insert_iff.mp hzs with hp | ht1
        · exfalso; rw [hp] at hz
          have hld : l₁ ∈ dom t₂ := mem_dom.mpr ⟨m₁, hz⟩
          exact ZFSet.mem_irrefl l₁ (hd2 ▸ hld)
        · exact ht1
    exact ⟨ht_eq, rfl⟩
  open Classical in
  let tagTrue (m : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0)
      (if m = ∅ then zfNat 0 else zfNat 1)))
  let isTrueLeaf (t : ZFSet.{u}) : Prop :=
    ∃ d : Fin k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat (n + d.val)) (ZFSet.pair j b))) ∈ C ∧
      ZFSet.pair j b ∈ apply y (zfNat d.val)
  let isFalseLeaf (t : ZFSet.{u}) : Prop :=
    ∃ d : Fin k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat (n + d.val)) (ZFSet.pair j b))) ∈ C ∧
      ZFSet.pair j b ∉ apply y (zfNat d.val)
  have hCs_def_eq : Cs = ZFSet.sep (fun p ↦
      (p ∈ C ∧ ∃ t ∈ Dr, ∃ lbl, p = ZFSet.pair t lbl ∧
        (lbl = zfNat 0 ∨ lbl = zfNat 1 ∨
         ∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
           lbl = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)))) ∨
      (∃ t ∈ Dr, isTrueLeaf t ∧
        (p = ZFSet.pair t (zfNat 1) ∨
         ∃ m ∈ ZFSet.omega.{u}, p = ZFSet.pair (snocSeq t m) (tagTrue m))) ∨
      (∃ t ∈ Dr, isFalseLeaf t ∧
        (p = ZFSet.pair t (zfNat 0) ∨
         p = ZFSet.pair (snocSeq t (zfNat 0)) (zfNat 1) ∨
         ∃ m ∈ ZFSet.omega.{u}, p = ZFSet.pair (snocSeq (snocSeq t (zfNat 0)) m) (tagTrue m))))
      (codeBase (zfNat n)) := by
    dsimp only [Cs, sliceRightCodeFin, tagTrue, isTrueLeaf, isFalseLeaf]
  have hdef_fin_leaf : ∀ (r : ℕ) (P : Fin k → ZFSet.{u} → Prop),
      (∀ d : Fin k, Definable1 V (P d)) →
      Definable1 V fun t ↦ ∃ d : Fin k, d.val < r ∧ P d t := by
    intro r P hP; induction r with
    | zero => exact (by zfdef : Definable1 V fun _ ↦ False).of_iff fun _ _ ↦ by simp
    | succ r ih =>
      by_cases hr : r < k
      · exact (ih.or (hP ⟨r, hr⟩)).of_iff fun _ _ ↦
          ⟨fun h ↦ h.elim (fun ⟨d, hd, hp⟩ ↦ ⟨d, Nat.lt_succ_of_lt hd, hp⟩)
              (fun hp ↦ ⟨⟨r, hr⟩, Nat.lt_succ_self r, hp⟩),
           fun ⟨d, hd, hp⟩ ↦ (Nat.lt_succ_iff_lt_or_eq.mp hd).elim
              (fun hlt ↦ .inl ⟨d, hlt, hp⟩)
              (fun heq ↦ .inr (by have : d = ⟨r, hr⟩ := Fin.ext heq; rwa [← this]))⟩
      · exact ih.of_iff fun _ _ ↦
          ⟨fun ⟨d, hd, hp⟩ ↦ ⟨d, Nat.lt_succ_of_lt hd, hp⟩,
           fun ⟨d, hd, hp⟩ ↦ ⟨d, by omega, hp⟩⟩
  have htrue_def : Definable1 V isTrueLeaf := by
    have h := hdef_fin_leaf k
      (fun d t ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat (n + d.val)) (ZFSet.pair j b))) ∈ C ∧
        ZFSet.pair j b ∈ apply y (zfNat d.val))
      fun d ↦ by
        have _ : zfNat.{u} (n + d.val) ∈ V :=
          TransitiveModel.trans omega_mem (zfNat_mem_omega (n + d.val))
        have _ : zfNat.{u} d.val ∈ V :=
          TransitiveModel.trans omega_mem (zfNat_mem_omega d.val)
        zfdef [def_app, app_mem (V := V)]
    exact h.of_iff fun _ _ ↦ ⟨fun ⟨d, _, hp⟩ ↦ ⟨d, hp⟩, fun ⟨d, hp⟩ ↦ ⟨d, d.isLt, hp⟩⟩
  have hfalse_def : Definable1 V isFalseLeaf := by
    have h := hdef_fin_leaf k
      (fun d t ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat (n + d.val)) (ZFSet.pair j b))) ∈ C ∧
        ZFSet.pair j b ∉ apply y (zfNat d.val))
      fun d ↦ by
        have _ : zfNat.{u} (n + d.val) ∈ V :=
          TransitiveModel.trans omega_mem (zfNat_mem_omega (n + d.val))
        have _ : zfNat.{u} d.val ∈ V :=
          TransitiveModel.trans omega_mem (zfNat_mem_omega d.val)
        zfdef [def_app, app_mem (V := V)]
    exact h.of_iff fun _ _ ↦ ⟨fun ⟨d, _, hp⟩ ↦ ⟨d, hp⟩, fun ⟨d, hp⟩ ↦ ⟨d, d.isLt, hp⟩⟩
  have hsnoc_def : Definable3 V fun t m s ↦ s = snocSeq t m := by
    have hd : Definable3 V fun t m s ↦ ∃ d ∈ V, d = dom t ∧
        ∀ w ∈ V, w ∈ s ↔ w = ZFSet.pair d m ∨ w ∈ t := by
      zfdef [def_dom]
    exact hd.of_iff fun ρ hρ ↦ by
      constructor
      · rintro ⟨d, _, he, hall⟩
        have hsm : snocSeq (ρ 0) (ρ 1) ∈ V :=
          insert_mem (pair_mem (dom_mem (hρ 0)) (hρ 1)) (hρ 0)
        refine ZFSet.ext fun w ↦ ?_
        by_cases hw : w ∈ V
        · exact (hall w hw).trans (by unfold snocSeq; rw [he]; exact ZFSet.mem_insert_iff.symm)
        · exact ⟨fun h ↦ (hw (TransitiveModel.trans (hρ 2) h)).elim,
            fun h ↦ (hw (TransitiveModel.trans hsm h)).elim⟩
      · intro hEq
        refine ⟨dom (ρ 0), dom_mem (hρ 0), rfl, fun w _ ↦ ?_⟩
        rw [hEq, snocSeq, ZFSet.mem_insert_iff]
  have htag_def : Definable2 V fun m l ↦ l = tagTrue m := by
    have _ : zfNat.{u} 0 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
    have _ : zfNat.{u} 1 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
    have _ : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
    have _ : (∅ : ZFSet.{u}) ∈ V := empty_mem V
    exact (by zfdef : Definable2 V fun m l ↦
      (m = ∅ ∧ l = ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 0)))) ∨
      (m ≠ ∅ ∧ l = ZFSet.pair (zfNat 2)
        (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 1))))).of_iff
      fun ρ _ ↦ by unfold tagTrue; by_cases h : ρ 0 = ∅ <;> simp [h]
  have hCsm : Cs ∈ V := by
    have htag_m : Definable2 V fun m l ↦ l = tagTrue m := htag_def
    have hmem_d : Definable1 V fun p ↦
        (p ∈ C ∧ ∃ t ∈ Dr, ∃ lbl ∈ V, p = ZFSet.pair t lbl ∧
          (lbl = zfNat 0 ∨ lbl = zfNat 1 ∨
           ∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
             lbl = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)))) ∨
        (∃ t ∈ Dr, isTrueLeaf t ∧
          (p = ZFSet.pair t (zfNat 1) ∨
           ∃ m ∈ ZFSet.omega.{u}, ∃ s ∈ V, s = snocSeq t m ∧
             ∃ l ∈ V, l = tagTrue m ∧ p = ZFSet.pair s l)) ∨
        (∃ t ∈ Dr, isFalseLeaf t ∧
          (p = ZFSet.pair t (zfNat 0) ∨
           (∃ s ∈ V, s = snocSeq t (zfNat 0) ∧ p = ZFSet.pair s (zfNat 1)) ∨
           ∃ m ∈ ZFSet.omega.{u}, ∃ s1 ∈ V, s1 = snocSeq t (zfNat 0) ∧
             ∃ s ∈ V, s = snocSeq s1 m ∧ ∃ l ∈ V, l = tagTrue m ∧ p = ZFSet.pair s l)) := by
      zfdef [htrue_def, hfalse_def, hsnoc_def, htag_m]
    have hEq_Cs : Cs = ZFSet.sep (fun p ↦
        (p ∈ C ∧ ∃ t ∈ Dr, ∃ lbl ∈ V, p = ZFSet.pair t lbl ∧
          (lbl = zfNat 0 ∨ lbl = zfNat 1 ∨
           ∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
             lbl = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)))) ∨
        (∃ t ∈ Dr, isTrueLeaf t ∧
          (p = ZFSet.pair t (zfNat 1) ∨
           ∃ m ∈ ZFSet.omega.{u}, ∃ s ∈ V, s = snocSeq t m ∧
             ∃ l ∈ V, l = tagTrue m ∧ p = ZFSet.pair s l)) ∨
        (∃ t ∈ Dr, isFalseLeaf t ∧
          (p = ZFSet.pair t (zfNat 0) ∨
           (∃ s ∈ V, s = snocSeq t (zfNat 0) ∧ p = ZFSet.pair s (zfNat 1)) ∨
           ∃ m ∈ ZFSet.omega.{u}, ∃ s1 ∈ V, s1 = snocSeq t (zfNat 0) ∧
             ∃ s ∈ V, s = snocSeq s1 m ∧ ∃ l ∈ V, l = tagTrue m ∧ p = ZFSet.pair s l)))
        (codeBase (zfNat n)) := by
      have hVtr := TransitiveModel.trans (M := V)
      have hsnM : ∀ {t m : ZFSet.{u}}, t ∈ Dr → m ∈ ZFSet.omega.{u} → snocSeq t m ∈ V :=
        fun ht hm ↦ insert_mem (pair_mem (dom_mem (hVtr hDr_m ht))
          (hVtr omega_mem hm)) (hVtr hDr_m ht)
      have htmM : ∀ m, tagTrue m ∈ V := fun m ↦ by
        by_cases hm : m = ∅
        · simp only [tagTrue, hm, ↓reduceIte]; exact pair_mem h2m (pair_mem h0m (pair_mem h0m h0m))
        · simp only [tagTrue, hm, ↓reduceIte]; exact pair_mem h2m (pair_mem h0m (pair_mem h0m h1m))
      rw [hCs_def_eq]; ext p; simp only [ZFSet.mem_sep]
      refine and_congr_right fun _ ↦ or_congr
        (and_congr_right fun hpc ↦ exists_congr fun t ↦ and_congr_right fun _ ↦
          ⟨fun ⟨lbl, hpe, h⟩ ↦ ⟨lbl, by
              have hpair_m : ZFSet.pair t lbl ∈ V := hpe ▸ hVtr hCm hpc
              exact hVtr (hVtr hpair_m (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
                (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)), hpe, h⟩,
           fun ⟨lbl, _, h⟩ ↦ ⟨lbl, h⟩⟩)
        (or_congr
          (exists_congr fun t ↦ and_congr_right fun ht ↦ and_congr_right fun _ ↦
            or_congr_right (exists_congr fun m ↦ and_congr_right fun hm ↦
              ⟨fun hp ↦ ⟨_, hsnM ht hm, rfl, _, htmM m, rfl, hp⟩,
               fun ⟨_, _, rfl, _, _, rfl, hp⟩ ↦ hp⟩))
          (exists_congr fun t ↦ and_congr_right fun ht ↦ and_congr_right fun _ ↦
            or_congr_right (or_congr
              ⟨fun hp ↦ ⟨_, hsnM ht (zfNat_mem_omega 0), rfl, hp⟩,
               fun ⟨_, _, rfl, hp⟩ ↦ hp⟩
              (exists_congr fun m ↦ and_congr_right fun hm ↦
                ⟨fun hp ↦
                   have hs1 := hsnM ht (zfNat_mem_omega 0)
                   ⟨_, hs1, rfl, _, insert_mem (pair_mem (dom_mem hs1)
                     (hVtr omega_mem hm)) hs1, rfl, _, htmM m, rfl, hp⟩,
                 fun ⟨_, _, rfl, _, _, rfl, _, _, rfl, hp⟩ ↦ hp⟩))))
    rw [hEq_Cs]; exact sep_mem_of_definable hmem_d hcb_m
  have hDr_f : ∀ t ∈ Dr, t ∈ finSeqs ZFSet.omega.{u} := fun t ht ↦ by
    rcases hce.node t (hDr_sub ht) with ⟨_, _, _, _, _, _, hC', _⟩ | ⟨hC', _⟩ | ⟨hC', _⟩ <;>
      exact (ZFSet.pair_mem_prod.mp (hCsub hC')).1
  have hdisj_tf : ∀ t, ¬ (isTrueLeaf t ∧ isFalseLeaf t) := by
    rintro t ⟨⟨d₁, j₁, _, b₁, _, hC1, h1⟩, ⟨d₂, j₂, _, b₂, _, hC2, h2⟩⟩
    have hp := ZFSet.pair_inj.mp (hdet t _ _ hC1 hC2)
    have hp1 := ZFSet.pair_inj.mp hp.2
    have hd_eq : d₁ = d₂ := Fin.ext (by have := zfNat_injective hp1.1; omega)
    have hp2 := ZFSet.pair_inj.mp hp1.2
    have hj_eq : j₁ = j₂ := hp2.1
    have hb_eq : b₁ = b₂ := hp2.2
    subst hd_eq; subst hj_eq; subst hb_eq; exact h2 h1
  have hno_snoc_Dr : ∀ t ∈ Dr, isTrueLeaf t ∨ isFalseLeaf t →
      ∀ m ∈ ZFSet.omega.{u}, snocSeq t m ∉ Dr := by
    intro t ht hor m hm hsD
    have hlf : ∃ lbl, ZFSet.pair t lbl ∈ C ∧ isLeafLbl lbl := by
      rcases hor with ⟨d, j, _, b, _, hC', _⟩ | ⟨d, j, _, b, _, hC', _⟩ <;>
      · refine ⟨_, hC', ?_, ?_⟩ <;> intro h
        · have hm' := h ▸ (show {zfNat.{u} 2} ∈ ZFSet.pair (zfNat 2) _ from ZFSet.mem_insert _ _)
          exact ZFSet.notMem_empty _ hm'
        · have hm' : {zfNat.{u} 2} ∈ (zfNat 1 : ZFSet.{u}) := h ▸ ZFSet.mem_insert _ _
          change {zfNat.{u} 2} ∈ ({∅} : ZFSet.{u}) at hm'
          exact ZFSet.notMem_empty _ (ZFSet.mem_singleton.mp hm' ▸ ZFSet.mem_singleton.mpr rfl)
    obtain ⟨hsub, hne⟩ := hsnoc_sub (hDr_f t ht) hm
    exact (ZFSet.mem_sep.mp hsD).2 t (hDr_sub ht) hsub hne hlf
  have hno_snoc2_Dr : ∀ t ∈ Dr, isFalseLeaf t →
      ∀ m ∈ ZFSet.omega.{u}, snocSeq (snocSeq t (zfNat 0)) m ∉ Dr := by
    intro t ht hf m hm hsD
    have hlf : ∃ lbl, ZFSet.pair t lbl ∈ C ∧ isLeafLbl lbl := by
      obtain ⟨d, j, _, b, _, hC', _⟩ := hf
      refine ⟨_, hC', ?_, ?_⟩ <;> intro h
      · have hm' := h ▸ (show {zfNat.{u} 2} ∈ ZFSet.pair (zfNat 2) _ from ZFSet.mem_insert _ _)
        exact ZFSet.notMem_empty _ hm'
      · have hm' : {zfNat.{u} 2} ∈ (zfNat 1 : ZFSet.{u}) := h ▸ ZFSet.mem_insert _ _
        change {zfNat.{u} 2} ∈ ({∅} : ZFSet.{u}) at hm'
        exact ZFSet.notMem_empty _ (ZFSet.mem_singleton.mp hm' ▸ ZFSet.mem_singleton.mpr rfl)
    have h1 := hsnoc_sub (hDr_f t ht) (zfNat_mem_omega 0)
    have h2 := hsnoc_sub (snocSeq_mem_finSeqs (hDr_f t ht) (zfNat_mem_omega 0)) hm
    have hsub : t ⊆ snocSeq (snocSeq t (zfNat 0)) m := h1.1.trans h2.1
    have hne : t ≠ snocSeq (snocSeq t (zfNat 0)) m := fun hEq ↦ by
      have : snocSeq t (zfNat 0) ⊆ t := by
        intro z hz; have := h2.1 hz; rwa [← hEq] at this
      exact h1.2 (ZFSet.ext fun z ↦ ⟨fun h ↦ h1.1 h, fun h ↦ this h⟩)
    exact (ZFSet.mem_sep.mp hsD).2 t (hDr_sub ht) hsub hne hlf
  have hno_snoc12 : ∀ t₁ ∈ Dr, isTrueLeaf t₁ ∨ isFalseLeaf t₁ →
      ∀ t₂ ∈ Dr, isFalseLeaf t₂ → ∀ m₁ m₂ : ZFSet.{u},
      snocSeq t₁ m₁ ≠ snocSeq (snocSeq t₂ (zfNat 0)) m₂ := by
    intro t₁ ht₁ _ t₂ ht₂ hf₂ m₁ m₂ hEq
    have ⟨ht_eq, _⟩ := hsnoc_inj (hDr_f t₁ ht₁)
      (snocSeq_mem_finSeqs (hDr_f t₂ ht₂) (zfNat_mem_omega 0)) hEq
    exact hno_snoc_Dr t₂ ht₂ (.inr hf₂) (zfNat 0) (zfNat_mem_omega 0) (ht_eq ▸ ht₁)
  -- `Cs` is deterministic.
  have hCs_det : IsDetCode Cs := by
    intro s l₁ l₂ h1 h2
    have hm1 := (ZFSet.mem_sep.mp (hCs_def_eq ▸ h1)).2
    have hm2 := (ZFSet.mem_sep.mp (hCs_def_eq ▸ h2)).2
    have hnot_kl : ∀ {t lbl}, t ∈ Dr → ZFSet.pair t lbl ∈ C →
        (lbl = zfNat 0 ∨ lbl = zfNat 1 ∨
         ∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
           lbl = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) →
        ¬ (isTrueLeaf t ∨ isFalseLeaf t) := by
      intro t lbl _ hC' hor hlf
      have hbad : ∀ d : Fin k, ∀ j b,
          ZFSet.pair t (ZFSet.pair (zfNat 2)
            (ZFSet.pair (zfNat (n + d.val)) (ZFSet.pair j b))) ∈ C →
          False := fun d j b hCd ↦ by
        have hEq := hdet t _ _ hC' hCd
        rcases hor with rfl | rfl | ⟨i, hi, _, _, _, _, rfl⟩
        · exact ZFSet.notMem_empty _ (hEq ▸ (show {zfNat.{u} 2} ∈ ZFSet.pair (zfNat 2) _
            from ZFSet.mem_insert _ _))
        · have hm' : {zfNat.{u} 2} ∈ (zfNat 1 : ZFSet.{u}) := hEq ▸ ZFSet.mem_insert _ _
          change {zfNat.{u} 2} ∈ ({∅} : ZFSet.{u}) at hm'
          exact ZFSet.notMem_empty _ (ZFSet.mem_singleton.mp hm' ▸ ZFSet.mem_singleton.mpr rfl)
        · have hi_eq := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hEq).2).1
          rw [hi_eq] at hi
          have : n + d.val < n := zfNat_mem_iff.mp hi
          omega
      rcases hlf with ⟨d, j, _, b, _, hCd, _⟩ | ⟨d, j, _, b, _, hCd, _⟩ <;> exact hbad d j b hCd
    rcases hm1 with ⟨hC1, t₁, ht₁, lbl₁, e1, hk1⟩ | ⟨t₁, ht₁, htl1, e1⟩ | ⟨t₁, ht₁, hfl1, e1⟩ <;>
    rcases hm2 with ⟨hC2, t₂, ht₂, lbl₂, e2, hk2⟩ | ⟨t₂, ht₂, htl2, e2⟩ | ⟨t₂, ht₂, hfl2, e2⟩
    · obtain ⟨hse1, hle1⟩ := ZFSet.pair_inj.mp e1
      obtain ⟨hse2, hle2⟩ := ZFSet.pair_inj.mp e2
      have ht_eq : t₁ = t₂ := hse1.symm.trans hse2
      rw [hle1, hle2]
      exact hdet t₁ lbl₁ lbl₂ (by rw [← hse1, ← hle1]; exact hC1)
        (by rw [ht_eq, ← hse2, ← hle2]; exact hC2)
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
      rcases e2 with e2 | ⟨m, hm, e2⟩
      · obtain ⟨hse, _⟩ := ZFSet.pair_inj.mp e2; subst hse
        exact (hnot_kl ht₁ hC1 hk1 (.inl htl2)).elim
      · obtain ⟨hse, _⟩ := ZFSet.pair_inj.mp e2
        exact (hno_snoc_Dr t₂ ht₂ (.inl htl2) m hm (hse ▸ ht₁)).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
      rcases e2 with e2 | e2 | ⟨m, hm, e2⟩
      · obtain ⟨hse, _⟩ := ZFSet.pair_inj.mp e2; subst hse
        exact (hnot_kl ht₁ hC1 hk1 (.inr hfl2)).elim
      · obtain ⟨hse, _⟩ := ZFSet.pair_inj.mp e2
        exact (hno_snoc_Dr t₂ ht₂ (.inr hfl2) (zfNat 0) (zfNat_mem_omega 0) (hse ▸ ht₁)).elim
      · obtain ⟨hse, _⟩ := ZFSet.pair_inj.mp e2
        exact (hno_snoc2_Dr t₂ ht₂ hfl2 m hm (hse ▸ ht₁)).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
      rcases e1 with e1 | ⟨m, hm, e1⟩
      · obtain ⟨hse, _⟩ := ZFSet.pair_inj.mp e1; subst hse
        exact (hnot_kl ht₂ hC2 hk2 (.inl htl1)).elim
      · obtain ⟨hse, _⟩ := ZFSet.pair_inj.mp e1
        exact (hno_snoc_Dr t₁ ht₁ (.inl htl1) m hm (hse ▸ ht₂)).elim
    · rcases e1 with e1 | ⟨m₁, hm₁, e1⟩ <;> rcases e2 with e2 | ⟨m₂, hm₂, e2⟩
      · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
      · exfalso; have hse := (ZFSet.pair_inj.mp e1).1.symm.trans (ZFSet.pair_inj.mp e2).1
        exact hno_snoc_Dr t₂ ht₂ (.inl htl2) m₂ hm₂ (hse ▸ ht₁)
      · exfalso; have hse := (ZFSet.pair_inj.mp e2).1.symm.trans (ZFSet.pair_inj.mp e1).1
        exact hno_snoc_Dr t₁ ht₁ (.inl htl1) m₁ hm₁ (hse ▸ ht₂)
      · have hse := (ZFSet.pair_inj.mp e1).1.symm.trans (ZFSet.pair_inj.mp e2).1
        have ⟨_, hme⟩ := hsnoc_inj (hDr_f t₁ ht₁) (hDr_f t₂ ht₂) hse
        rw [(ZFSet.pair_inj.mp e1).2, (ZFSet.pair_inj.mp e2).2, hme]
    · rcases e1 with e1 | ⟨m₁, hm₁, e1⟩ <;> rcases e2 with e2 | e2 | ⟨m₂, hm₂, e2⟩
      · have hse := (ZFSet.pair_inj.mp e1).1.symm.trans (ZFSet.pair_inj.mp e2).1
        exact (hdisj_tf t₁ ⟨htl1, hse ▸ hfl2⟩).elim
      · have hse := (ZFSet.pair_inj.mp e1).1.symm.trans (ZFSet.pair_inj.mp e2).1
        exact (hno_snoc_Dr t₂ ht₂ (.inr hfl2) (zfNat 0) (zfNat_mem_omega 0) (hse ▸ ht₁)).elim
      · have hse := (ZFSet.pair_inj.mp e1).1.symm.trans (ZFSet.pair_inj.mp e2).1
        exact (hno_snoc2_Dr t₂ ht₂ hfl2 m₂ hm₂ (hse ▸ ht₁)).elim
      · have hse := (ZFSet.pair_inj.mp e1).1.symm.trans (ZFSet.pair_inj.mp e2).1
        exact (hno_snoc_Dr t₁ ht₁ (.inl htl1) m₁ hm₁ (hse ▸ ht₂)).elim
      · have hse := (ZFSet.pair_inj.mp e1).1.symm.trans (ZFSet.pair_inj.mp e2).1
        have ⟨hte, _⟩ := hsnoc_inj (hDr_f t₁ ht₁) (hDr_f t₂ ht₂) hse
        exact (hdisj_tf t₁ ⟨htl1, hte ▸ hfl2⟩).elim
      · have hse := (ZFSet.pair_inj.mp e1).1.symm.trans (ZFSet.pair_inj.mp e2).1
        exact (hno_snoc12 t₁ ht₁ (.inl htl1) t₂ ht₂ hfl2 m₁ m₂ hse).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
      rcases e1 with e1 | e1 | ⟨m, hm, e1⟩
      · obtain ⟨hse, _⟩ := ZFSet.pair_inj.mp e1; subst hse
        exact (hnot_kl ht₂ hC2 hk2 (.inr hfl1)).elim
      · obtain ⟨hse, _⟩ := ZFSet.pair_inj.mp e1
        exact (hno_snoc_Dr t₁ ht₁ (.inr hfl1) (zfNat 0) (zfNat_mem_omega 0) (hse ▸ ht₂)).elim
      · obtain ⟨hse, _⟩ := ZFSet.pair_inj.mp e1
        exact (hno_snoc2_Dr t₁ ht₁ hfl1 m hm (hse ▸ ht₂)).elim
    · rcases e2 with e2 | ⟨m₂, hm₂, e2⟩ <;> rcases e1 with e1 | e1 | ⟨m₁, hm₁, e1⟩
      · have hse := (ZFSet.pair_inj.mp e1).1.symm.trans (ZFSet.pair_inj.mp e2).1
        exact (hdisj_tf t₁ ⟨hse ▸ htl2, hfl1⟩).elim
      · have hse := (ZFSet.pair_inj.mp e2).1.symm.trans (ZFSet.pair_inj.mp e1).1
        exact (hno_snoc_Dr t₁ ht₁ (.inr hfl1) (zfNat 0) (zfNat_mem_omega 0) (hse ▸ ht₂)).elim
      · have hse := (ZFSet.pair_inj.mp e2).1.symm.trans (ZFSet.pair_inj.mp e1).1
        exact (hno_snoc2_Dr t₁ ht₁ hfl1 m₁ hm₁ (hse ▸ ht₂)).elim
      · have hse := (ZFSet.pair_inj.mp e1).1.symm.trans (ZFSet.pair_inj.mp e2).1
        exact (hno_snoc_Dr t₂ ht₂ (.inl htl2) m₂ hm₂ (hse ▸ ht₁)).elim
      · have hse := (ZFSet.pair_inj.mp e1).1.symm.trans (ZFSet.pair_inj.mp e2).1
        have ⟨hte, _⟩ := hsnoc_inj (hDr_f t₁ ht₁) (hDr_f t₂ ht₂) hse
        exact (hdisj_tf t₁ ⟨hte ▸ htl2, hfl1⟩).elim
      · have hse := (ZFSet.pair_inj.mp e2).1.symm.trans (ZFSet.pair_inj.mp e1).1
        exact (hno_snoc12 t₂ ht₂ (.inl htl2) t₁ ht₁ hfl1 m₂ m₁ hse).elim
    · rcases e1 with e1 | e1 | ⟨m₁, hm₁, e1⟩ <;> rcases e2 with e2 | e2 | ⟨m₂, hm₂, e2⟩
      · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
      · have hse := (ZFSet.pair_inj.mp e1).1.symm.trans (ZFSet.pair_inj.mp e2).1
        exact (hno_snoc_Dr t₂ ht₂ (.inr hfl2) (zfNat 0) (zfNat_mem_omega 0) (hse ▸ ht₁)).elim
      · have hse := (ZFSet.pair_inj.mp e1).1.symm.trans (ZFSet.pair_inj.mp e2).1
        exact (hno_snoc2_Dr t₂ ht₂ hfl2 m₂ hm₂ (hse ▸ ht₁)).elim
      · have hse := (ZFSet.pair_inj.mp e2).1.symm.trans (ZFSet.pair_inj.mp e1).1
        exact (hno_snoc_Dr t₁ ht₁ (.inr hfl1) (zfNat 0) (zfNat_mem_omega 0) (hse ▸ ht₂)).elim
      · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
      · have hse := (ZFSet.pair_inj.mp e1).1.symm.trans (ZFSet.pair_inj.mp e2).1
        have ⟨hte, _⟩ := hsnoc_inj (hDr_f t₁ ht₁)
          (snocSeq_mem_finSeqs (hDr_f t₂ ht₂) (zfNat_mem_omega 0)) hse
        exact (hno_snoc_Dr t₂ ht₂ (.inr hfl2) (zfNat 0) (zfNat_mem_omega 0) (hte ▸ ht₁)).elim
      · have hse := (ZFSet.pair_inj.mp e2).1.symm.trans (ZFSet.pair_inj.mp e1).1
        exact (hno_snoc2_Dr t₁ ht₁ hfl1 m₁ hm₁ (hse ▸ ht₂)).elim
      · have hse := (ZFSet.pair_inj.mp e2).1.symm.trans (ZFSet.pair_inj.mp e1).1
        have ⟨hte, _⟩ := hsnoc_inj (hDr_f t₂ ht₂)
          (snocSeq_mem_finSeqs (hDr_f t₁ ht₁) (zfNat_mem_omega 0)) hse
        exact (hno_snoc_Dr t₁ ht₁ (.inr hfl1) (zfNat 0) (zfNat_mem_omega 0) (hte ▸ ht₂)).elim
      · have hse := (ZFSet.pair_inj.mp e1).1.symm.trans (ZFSet.pair_inj.mp e2).1
        have ⟨_, hme⟩ := hsnoc_inj (snocSeq_mem_finSeqs (hDr_f t₁ ht₁) (zfNat_mem_omega 0))
          (snocSeq_mem_finSeqs (hDr_f t₂ ht₂) (zfNat_mem_omega 0)) hse
        rw [(ZFSet.pair_inj.mp e1).2, (ZFSet.pair_inj.mp e2).2, hme]
  -- Evaluate `Cs` in any `W ⊇ V` by building `(E', succ (succ α₀), rk')` directly.
  have hEval_all : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], V ⊆ W →
      ∃ As ∈ W, HasEval W (cantorRealsIn W) (zfNat n) Cs As ∧
        ∀ x ∈ tuples W (cantorRealsIn W) (zfNat n),
          x ∈ As ↔ evalCodeOn W (n + k) C (concatTuple n k x y) := by
    intro W _ hVW
    have hcrW : cantorRealsIn W ∈ W := cantorRealsIn_mem
    have hωW : ZFSet.omega.{u} ∈ W := omega_mem
    have hfsW : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem hωW
    have hTW := tuples_mem _ hcrW _ (TransitiveModel.trans (M := W) hωW (zfNat_mem_omega n))
    have hTW_nk := tuples_mem _ hcrW _
      (TransitiveModel.trans (M := W) hωW (zfNat_mem_omega (n + k)))
    obtain ⟨EW, hEWm, hceW, hdomW⟩ :=
      isCodeEval_cantor_lift hVW hdet hCm hEm hα₀m hrkm hce
    have hce_d : ∀ t ∈ Dr, t ∈ dom EW := fun t ht ↦ hdomW.symm ▸ hDr_sub ht
    have hsnoc_Dr_of_nonleaf : ∀ {t m}, t ∈ Dr →
        (ZFSet.pair t (zfNat 0) ∈ C ∨ ZFSet.pair t (zfNat 1) ∈ C) →
        m ∈ ZFSet.omega.{u} → snocSeq t m ∈ dom E → snocSeq t m ∈ Dr := by
      intro t m ht hnl hm hsE
      refine ZFSet.mem_sep.mpr ⟨hsE, fun s hs hsub hne ⟨lbl, hCs', hlf⟩ ↦ ?_⟩
      have htf := hDr_f t ht
      obtain ⟨lt, hlt, htf'⟩ := mem_finSeqs.mp htf
      have hs_dom : dom s ⊆ insert lt lt := by
        intro a ha; obtain ⟨w, hw⟩ := mem_dom.mp ha
        have hws := hsub hw
        unfold snocSeq at hws; rw [dom_eq_of_isFunc htf'] at hws
        rcases ZFSet.mem_insert_iff.mp hws with hp | hwt
        · exact (ZFSet.pair_inj.mp hp).1 ▸ ZFSet.mem_insert lt lt
        · exact ZFSet.mem_insert_of_mem _ (dom_eq_of_isFunc htf' ▸ mem_dom.mpr ⟨w, hwt⟩)
      have hsf : s ∈ finSeqs ZFSet.omega.{u} := by
        rcases hce.node s hs with ⟨_, _, _, _, _, _, hC', _⟩ | ⟨hC', _⟩ | ⟨hC', _⟩ <;>
          exact (ZFSet.pair_mem_prod.mp (hCsub hC')).1
      obtain ⟨ls, hls, hsf'⟩ := mem_finSeqs.mp hsf
      have hsub_t : s ⊆ t := by
        by_cases heq_l : ls = lt
        · intro z hz
          have hzs := hsub hz
          unfold snocSeq at hzs; rw [dom_eq_of_isFunc htf'] at hzs
          rcases ZFSet.mem_insert_iff.mp hzs with hp | hwt
          · exfalso
            have hmem_s : ZFSet.pair lt m ∈ s := hp ▸ hz
            exact ZFSet.mem_irrefl lt (heq_l ▸ (ZFSet.pair_mem_prod.mp (hsf'.1 hmem_s)).1)
          · exact hwt
        · have hlt_s : ls ∈ lt := by
            rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hls)
                (isOrdinal_omega.mem hlt) with h1 | h2 | h3
            · exact h1
            · exact (heq_l h2).elim
            · exfalso
              have hm_lt : lt ∈ insert lt lt := ZFSet.mem_insert lt lt
              have : lt ∈ ls := h3
              have hlt_in_ds : lt ∈ dom s := dom_eq_of_isFunc hsf' ▸ this
              obtain ⟨w, hw⟩ := mem_dom.mp hlt_in_ds
              have hws := hsub hw
              unfold snocSeq at hws; rw [dom_eq_of_isFunc htf'] at hws
              have h1 : ZFSet.pair lt m ∈ s := by
                rcases ZFSet.mem_insert_iff.mp hws with hp | hwt
                · exact hp ▸ hw
                · have hld : lt ∈ dom t := mem_dom.mpr ⟨w, hwt⟩
                  exact (ZFSet.mem_irrefl lt (dom_eq_of_isFunc htf' ▸ hld)).elim
              have hls_eq : ls = insert lt lt := by
                have h_le : ls ⊆ insert lt lt := dom_eq_of_isFunc hsf' ▸ hs_dom
                rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hls)
                    (isOrd_succ (isOrdinal_omega.mem hlt)) with ha | hb | hc
                · exfalso; rcases ZFSet.mem_insert_iff.mp ha with hls_lt | h'
                  · rw [hls_lt] at h3; exact ZFSet.mem_irrefl lt h3
                  · exact ZFSet.mem_irrefl lt
                      ((isOrdinal_omega.mem hlt).isTransitive.mem_trans h3 h')
                · exact hb
                · exfalso
                  have h_s2 : insert lt lt ∈ ls := dom_eq_of_isFunc hsf' ▸ hc
                  exact ZFSet.mem_irrefl (insert lt lt) (h_le h_s2)
              have hseq_eq : s = snocSeq t m := by
                refine ZFSet.ext fun z ↦ ⟨fun hz ↦ hsub hz, fun hz ↦ ?_⟩
                unfold snocSeq at hz; rw [dom_eq_of_isFunc htf'] at hz
                rcases ZFSet.mem_insert_iff.mp hz with rfl | hwt
                · exact h1
                · obtain ⟨a, ha, y, _, rfl⟩ := ZFSet.mem_prod.mp (htf'.1 hwt)
                  obtain ⟨y', hy'⟩ := mem_dom.mp (dom_eq_of_isFunc hsf' ▸
                    (hls_eq.symm ▸ ZFSet.mem_insert_of_mem _ ha))
                  have hys := hsub hy'
                  unfold snocSeq at hys; rw [dom_eq_of_isFunc htf'] at hys
                  rcases ZFSet.mem_insert_iff.mp hys with hp | hwt'
                  · exact (ZFSet.mem_irrefl lt ((ZFSet.pair_inj.mp hp).1 ▸ ha)).elim
                  · obtain ⟨_, _, huniq⟩ := htf'.2 a ha
                    exact ((huniq y hwt).trans (huniq y' hwt').symm) ▸ hy'
              exact hne hseq_eq
          intro z hz
          have hzs := hsub hz
          unfold snocSeq at hzs; rw [dom_eq_of_isFunc htf'] at hzs
          rcases ZFSet.mem_insert_iff.mp hzs with hp | hwt
          · exfalso
            have ha := (ZFSet.pair_mem_prod.mp (hsf'.1 (hp ▸ hz))).1
            exact ZFSet.mem_irrefl lt ((isOrdinal_omega.mem hlt).isTransitive ls hlt_s ha)
          · exact hwt
      by_cases hst : s = t
      · subst hst
        rcases hnl with h0 | h1
        · exact hlf.1 (hdet s lbl (zfNat 0) hCs' h0)
        · exact hlf.2 (hdet s lbl (zfNat 1) hCs' h1)
      · exact (ZFSet.mem_sep.mp ht).2 s hs hsub_t hst ⟨lbl, hCs', hlf⟩
    let succ2 (β : ZFSet.{u}) : ZFSet.{u} := insert (insert β β) (insert β β)
    have hsucc2_ord : ∀ {β}, β.IsOrdinal → (succ2 β).IsOrdinal := fun h ↦ isOrd_succ (isOrd_succ h)
    have hsucc2_mono : ∀ {β₁ β₂}, β₂.IsOrdinal → β₁ ∈ β₂ → succ2 β₁ ∈ succ2 β₂ := by
      intro β₁ β₂ h2 h12
      have h1 : β₁.IsOrdinal := h2.mem h12
      have hs12 : insert β₁ β₁ ∈ insert β₂ β₂ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrd_succ h1) h2 with hlt | heq | hgt
        · exact ZFSet.mem_insert_of_mem _ hlt
        · exact heq ▸ ZFSet.mem_insert _ _
        · exfalso; rcases ZFSet.mem_insert_iff.mp hgt with h2e | h21
          · rw [h2e] at h12; exact ZFSet.mem_irrefl β₁ h12
          · exact ZFSet.mem_irrefl β₁ (h1.isTransitive β₂ h21 h12)
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrd_succ (isOrd_succ h1)) (isOrd_succ h2)
          with hlt | heq | hgt
      · exact ZFSet.mem_insert_of_mem _ hlt
      · change insert (insert β₁ β₁) (insert β₁ β₁) ∈ insert (insert β₂ β₂) (insert β₂ β₂)
        rw [heq]; exact ZFSet.mem_insert _ _
      · exfalso; rcases ZFSet.mem_insert_iff.mp hgt with h_eq | h_lt
        · exact ZFSet.mem_irrefl (insert β₁ β₁) (h_eq ▸ hs12)
        · exact ZFSet.mem_irrefl (insert β₁ β₁) ((isOrd_succ h1).isTransitive _ h_lt hs12)
    have h0_lt_s2 : ∀ {β}, β.IsOrdinal → zfNat.{u} 0 ∈ succ2 β := fun {β} h ↦ by
      have h1 : zfNat.{u} 0 ∈ insert β β := by
        rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty h with hlt | heq | hgt
        · exact ZFSet.mem_insert_of_mem _ hlt
        · change (∅ : ZFSet.{u}) ∈ insert β β; rw [← heq]; exact ZFSet.mem_insert _ _
        · exact (ZFSet.notMem_empty β hgt).elim
      exact ZFSet.mem_insert_of_mem _ h1
    have h1_lt_s2 : ∀ {β}, β.IsOrdinal → zfNat.{u} 1 ∈ succ2 β := fun {β} h ↦ by
      have h0 : (∅ : ZFSet.{u}) ∈ insert β β := by
        rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty h with hlt | heq | hgt
        · exact ZFSet.mem_insert_of_mem _ hlt
        · rw [heq]; exact ZFSet.mem_insert _ _
        · exact (ZFSet.notMem_empty β hgt).elim
      change ({∅} : ZFSet.{u}) ∈ insert (insert β β) (insert β β)
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_zfNat 1) (isOrd_succ h)
          with hlt | heq | hgt
      · exact ZFSet.mem_insert_of_mem _ hlt
      · exact heq ▸ ZFSet.mem_insert _ _
      · exfalso; rcases ZFSet.mem_insert_iff.mp hgt with h_eq | h_lt
        · rw [h_eq] at h0; exact ZFSet.mem_irrefl ∅ h0
        · exact ZFSet.notMem_empty _ h_lt
    let Tset := tuples W (cantorRealsIn W) (zfNat n)
    let sliceSet (t : ZFSet.{u}) :=
      ZFSet.sep (fun x ↦ concatTuple n k x y ∈ apply EW t) Tset
    let cylM (m : ZFSet.{u}) := cylSet W (cantorRealsIn W) (zfNat n)
      (zfNat 0) (zfNat 0) (if m = ∅ then zfNat 0 else zfNat 1)
    have hcyl_m : ∀ m ∈ ZFSet.omega.{u}, cylM m ∈ W := fun m _ ↦ by
      unfold cylM cylSet
      have _ : zfNat.{u} 0 ∈ W := TransitiveModel.trans hωW (zfNat_mem_omega 0)
      have _ : zfNat.{u} 1 ∈ W := TransitiveModel.trans hωW (zfNat_mem_omega 1)
      have _ : Tset ∈ W := hTW
      by_cases hm0 : m = ∅ <;> simp only [hm0, ↓reduceIte] <;>
        exact sep_mem_of_definable (by zfdef [def_app, app_mem (V := W)]) hTW
    have hconcat_def : Definable2 W fun x u ↦ x ∈ Tset ∧ u = concatTuple n k x y := by
      have hfin1 : ∀ r : ℕ, Definable2 W fun x u ↦
          ∀ i : Fin n, i.val < r → apply u (zfNat i.val) = apply x (zfNat i.val) := by
        intro r; induction r with
        | zero => exact (by zfdef : Definable2 W fun _ _ ↦ True).of_iff fun _ _ ↦ by simp
        | succ r ih =>
          by_cases hr : r < n
          · have _ : zfNat.{u} r ∈ W := TransitiveModel.trans hωW (zfNat_mem_omega r)
            exact (ih.and (by zfdef [def_app, app_mem (V := W)] :
              Definable2 W fun x u ↦ apply u (zfNat r) = apply x (zfNat r))).of_iff fun _ _ ↦
              ⟨fun ⟨h1, h2⟩ i hi ↦ (Nat.lt_succ_iff_lt_or_eq.mp hi).elim (h1 i)
                  (fun he ↦ by have : i.val = r := he; rwa [this]),
               fun h ↦ ⟨fun i hi ↦ h i (Nat.lt_succ_of_lt hi), h ⟨r, hr⟩ (Nat.lt_succ_self r)⟩⟩
          · exact ih.of_iff fun _ _ ↦
              ⟨fun h i hi ↦ h i (by omega), fun h i hi ↦ h i (Nat.lt_succ_of_lt hi)⟩
      have hfin2 : ∀ r : ℕ, Definable2 W fun _ u ↦
          ∀ d : Fin k, d.val < r → apply u (zfNat (n + d.val)) = apply y (zfNat d.val) := by
        intro r; induction r with
        | zero => exact (by zfdef : Definable2 W fun _ _ ↦ True).of_iff fun _ _ ↦ by simp
        | succ r ih =>
          by_cases hr : r < k
          · have _ : zfNat.{u} (n + r) ∈ W :=
              TransitiveModel.trans (M := W) hωW (zfNat_mem_omega (n + r))
            have _ : zfNat.{u} r ∈ W :=
              TransitiveModel.trans (M := W) hωW (zfNat_mem_omega r)
            have _ : y ∈ W := hVW hym
            exact (ih.and (by zfdef [def_app, app_mem (V := W)] :
              Definable2 W fun _ u ↦ apply u (zfNat (n + r)) = apply y (zfNat r))).of_iff
              fun _ _ ↦
              ⟨fun ⟨h1, h2⟩ d hd ↦ (Nat.lt_succ_iff_lt_or_eq.mp hd).elim (h1 d)
                  (fun he ↦ by have : d.val = r := he; rwa [this]),
               fun h ↦ ⟨fun d hd ↦ h d (Nat.lt_succ_of_lt hd), h ⟨r, hr⟩ (Nat.lt_succ_self r)⟩⟩
          · exact ih.of_iff fun _ _ ↦
              ⟨fun h d hd ↦ h d (by omega), fun h d hd ↦ h d (Nat.lt_succ_of_lt hd)⟩
      have hraw : Definable2 W fun x u ↦ x ∈ Tset ∧
          u ∈ tuples W (cantorRealsIn W) (zfNat (n + k)) ∧
          (∀ i : Fin n, i.val < n → apply u (zfNat i.val) = apply x (zfNat i.val)) ∧
          (∀ d : Fin k, d.val < k → apply u (zfNat (n + d.val)) = apply y (zfNat d.val)) := by
        have _ := hTW; have _ := hTW_nk
        zfdef [hfin1 n, hfin2 k]
      exact hraw.of_iff fun ρ _ ↦ and_congr_right fun hx ↦ by
        have hct := concatTuple_mem_cantor hx (cantor_tuples_sub hVW k hy)
        constructor
        · rintro ⟨hu, h1, h2⟩
          refine func_ext ((mem_tuples hcrW (zfNat_mem_omega (n + k))).mp hu)
            ((mem_tuples hcrW (zfNat_mem_omega (n + k))).mp hct) fun idx hidx ↦ ?_
          obtain ⟨i, rfl⟩ := index_cases hidx
          by_cases hi : i.val < n
          · rw [apply_concatTuple_lt' hi]; exact h1 ⟨i.val, hi⟩ hi
          · have hlt : i.val - n < k := by have := i.isLt; omega
            have he : i.val = n + (i.val - n) := by omega
            rw [he, apply_concatTuple_add' hlt]; exact h2 ⟨i.val - n, hlt⟩ hlt
        · rintro hEq
          rw [hEq]
          exact ⟨hct, fun i _ ↦ apply_concatTuple_lt' i.isLt,
            fun d _ ↦ apply_concatTuple_add' d.isLt⟩
    have hslice_mem : ∀ t ∈ Dr, sliceSet t ∈ W := fun t ht ↦ by
      have hAt : apply EW t ∈ W :=
        apply_mem hEWm (TransitiveModel.trans (dom_mem hEWm) (hce_d t ht))
      have _ := hAt; have _ := hTW_nk
      have hEq : sliceSet t = ZFSet.sep (fun x ↦
          ∃ u ∈ tuples W (cantorRealsIn W) (zfNat (n + k)),
            (x ∈ Tset ∧ u = concatTuple n k x y) ∧ u ∈ apply EW t) Tset := by
        ext x; simp only [sliceSet, ZFSet.mem_sep]
        exact and_congr_right fun hx ↦
          ⟨fun hu ↦ ⟨_, concatTuple_mem_cantor hx (cantor_tuples_sub hVW k hy), ⟨hx, rfl⟩, hu⟩,
           fun ⟨_, _, ⟨_, rfl⟩, hu⟩ ↦ hu⟩
      rw [hEq]; exact sep_mem_of_definable (by zfdef [hconcat_def]) hTW
    have hslice_def : Definable2 W fun t S ↦ t ∈ Dr ∧ S = sliceSet t := by
      have _ : Dr ∈ W := hVW hDr_m; have _ := hTW; have _ := hTW_nk; have _ := hEWm
      have hd : Definable2 W fun t S ↦ t ∈ Dr ∧
          ∀ x ∈ W, x ∈ S ↔ x ∈ Tset ∧
            ∃ u ∈ tuples W (cantorRealsIn W) (zfNat (n + k)),
              (x ∈ Tset ∧ u = concatTuple n k x y) ∧ u ∈ apply EW t := by
        zfdef [hconcat_def, def_app, app_mem (V := W)]
      exact hd.of_iff fun ρ hρ ↦ and_congr_right fun ht ↦ by
        have hsm := hslice_mem (ρ 0) ht
        constructor
        · intro hall; exact ZFSet.ext fun x ↦ by
            by_cases hx : x ∈ W
            · rw [hall x hx, ZFSet.mem_sep]; refine and_congr_right fun hxT ↦ ?_
              exact ⟨fun ⟨_, _, ⟨_, rfl⟩, hu⟩ ↦ hu,
                fun hu ↦ ⟨_, concatTuple_mem_cantor hxT (cantor_tuples_sub hVW k hy),
                  ⟨hxT, rfl⟩, hu⟩⟩
            · exact ⟨fun h ↦ (hx (TransitiveModel.trans (hρ 1) h)).elim,
                fun h ↦ (hx (TransitiveModel.trans hsm h)).elim⟩
        · intro hEq x _; rw [hEq, ZFSet.mem_sep]; refine and_congr_right fun hxT ↦ ?_
          exact ⟨fun hu ↦ ⟨_, concatTuple_mem_cantor hxT (cantor_tuples_sub hVW k hy),
              ⟨hxT, rfl⟩, hu⟩, fun ⟨_, _, ⟨_, rfl⟩, hu⟩ ↦ hu⟩
    have hsnoc_defW : Definable3 W fun t m s ↦ s = snocSeq t m := by
      have hd : Definable3 W fun t m s ↦ ∃ d ∈ W, d = dom t ∧
          ∀ w ∈ W, w ∈ s ↔ w = ZFSet.pair d m ∨ w ∈ t := by
        zfdef [def_dom]
      exact hd.of_iff fun ρ hρ ↦ by
        constructor
        · rintro ⟨d, _, he, hall⟩
          have hsm : snocSeq (ρ 0) (ρ 1) ∈ W :=
            insert_mem (pair_mem (dom_mem (hρ 0)) (hρ 1)) (hρ 0)
          refine ZFSet.ext fun w ↦ ?_
          by_cases hw : w ∈ W
          · exact (hall w hw).trans (by unfold snocSeq; rw [he]; exact ZFSet.mem_insert_iff.symm)
          · exact ⟨fun h ↦ (hw (TransitiveModel.trans (hρ 2) h)).elim,
              fun h ↦ (hw (TransitiveModel.trans hsm h)).elim⟩
        · intro hEq; refine ⟨dom (ρ 0), dom_mem (hρ 0), rfl, fun w _ ↦ ?_⟩
          rw [hEq, snocSeq, ZFSet.mem_insert_iff]
    have hcyl_defW : Definable2 W fun m S ↦ S = cylM m := by
      have _ : zfNat.{u} 0 ∈ W := TransitiveModel.trans (M := W) hωW (zfNat_mem_omega 0)
      have _ : zfNat.{u} 1 ∈ W := TransitiveModel.trans (M := W) hωW (zfNat_mem_omega 1)
      have _ : (∅ : ZFSet.{u}) ∈ W := empty_mem W
      have _ : Tset ∈ W := hTW
      have hd : Definable2 W fun m S ↦
          (m = ∅ ∧ ∀ x ∈ W, x ∈ S ↔ x ∈ Tset ∧ apply (apply x (zfNat 0)) (zfNat 0) = zfNat 0) ∨
          (m ≠ ∅ ∧ ∀ x ∈ W, x ∈ S ↔ x ∈ Tset ∧ apply (apply x (zfNat 0)) (zfNat 0) = zfNat 1) := by
        zfdef [def_app, app_mem (V := W)]
      exact hd.of_iff fun ρ hρ ↦ by
        have hcm : cylM (ρ 0) ∈ W := by
          unfold cylM cylSet
          by_cases hm0 : ρ 0 = ∅ <;> simp only [hm0, ↓reduceIte] <;>
            exact sep_mem_of_definable (by zfdef [def_app, app_mem (V := W)]) hTW
        constructor
        · rintro (⟨hm0, h⟩ | ⟨hm0, h⟩) <;>
          · refine ZFSet.ext fun x ↦ ?_
            by_cases hx : x ∈ W
            · rw [h x hx]; simp only [cylM, cylSet, hm0, ↓reduceIte, ZFSet.mem_sep]
              exact and_congr_right fun _ ↦ Iff.rfl
            · exact ⟨fun h' ↦ (hx (TransitiveModel.trans (M := W) (hρ 1) h')).elim,
                fun h' ↦ (hx (TransitiveModel.trans (M := W) hcm h')).elim⟩
        · intro hEq; by_cases hm0 : ρ 0 = ∅
          · exact .inl ⟨hm0, fun x _ ↦ by
              rw [hEq]; simp only [cylM, cylSet, hm0, ↓reduceIte, ZFSet.mem_sep]
              exact and_congr_right fun _ ↦ Iff.rfl⟩
          · exact .inr ⟨hm0, fun x _ ↦ by
              rw [hEq]; simp only [cylM, cylSet, hm0, ↓reduceIte, ZFSet.mem_sep]
              exact and_congr_right fun _ ↦ Iff.rfl⟩
    have hsucc2_defW : Definable2 W fun t b ↦ t ∈ Dr ∧ b = succ2 (apply rk t) := by
      have _ : Dr ∈ W := hVW hDr_m; have _ : rk ∈ W := hVW hrkm
      zfdef [def_app, app_mem (V := W)]
    have htrue_W : Definable1 W isTrueLeaf := by
      have _ : C ∈ W := hVW hCm; have _ : y ∈ W := hVW hym
      have _ : zfNat.{u} 2 ∈ W := TransitiveModel.trans (M := W) hωW (zfNat_mem_omega 2)
      have _ : ZFSet.omega.{u} ∈ W := hωW
      have hfin : ∀ r : ℕ, Definable1 W fun t ↦ ∃ d : Fin k, d.val < r ∧
          ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
            ZFSet.pair t (ZFSet.pair (zfNat 2)
              (ZFSet.pair (zfNat (n + d.val)) (ZFSet.pair j b))) ∈ C ∧
            ZFSet.pair j b ∈ apply y (zfNat d.val) := by
        intro r; induction r with
        | zero => exact (by zfdef : Definable1 W fun _ ↦ False).of_iff fun _ _ ↦ by simp
        | succ r ih =>
          by_cases hr : r < k
          · have _ : zfNat.{u} (n + r) ∈ W :=
              TransitiveModel.trans (M := W) hωW (zfNat_mem_omega (n + r))
            have _ : zfNat.{u} r ∈ W :=
              TransitiveModel.trans (M := W) hωW (zfNat_mem_omega r)
            exact (ih.or (by zfdef [def_app, app_mem (V := W)])).of_iff fun _ _ ↦
              ⟨fun h' ↦ h'.elim (fun ⟨d, hd, hp⟩ ↦ ⟨d, Nat.lt_succ_of_lt hd, hp⟩)
                  (fun hp ↦ ⟨⟨r, hr⟩, Nat.lt_succ_self r, hp⟩),
               fun ⟨d, hd, hp⟩ ↦ (Nat.lt_succ_iff_lt_or_eq.mp hd).elim
                  (fun hlt ↦ .inl ⟨d, hlt, hp⟩)
                  (fun heq ↦ .inr (by
                    rw [heq] at hp
                    exact hp))⟩
          · exact ih.of_iff fun _ _ ↦
              ⟨fun ⟨d, hd, hp⟩ ↦ ⟨d, Nat.lt_succ_of_lt hd, hp⟩,
               fun ⟨d, hd, hp⟩ ↦ ⟨d, by omega, hp⟩⟩
      exact (hfin k).of_iff fun _ _ ↦ ⟨fun ⟨d, _, hp⟩ ↦ ⟨d, hp⟩, fun ⟨d, hp⟩ ↦ ⟨d, d.isLt, hp⟩⟩
    have hfalse_W : Definable1 W isFalseLeaf := by
      have _ : C ∈ W := hVW hCm; have _ : y ∈ W := hVW hym
      have _ : zfNat.{u} 2 ∈ W := TransitiveModel.trans (M := W) hωW (zfNat_mem_omega 2)
      have _ : ZFSet.omega.{u} ∈ W := hωW
      have hfin : ∀ r : ℕ, Definable1 W fun t ↦ ∃ d : Fin k, d.val < r ∧
          ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
            ZFSet.pair t (ZFSet.pair (zfNat 2)
              (ZFSet.pair (zfNat (n + d.val)) (ZFSet.pair j b))) ∈ C ∧
            ZFSet.pair j b ∉ apply y (zfNat d.val) := by
        intro r; induction r with
        | zero => exact (by zfdef : Definable1 W fun _ ↦ False).of_iff fun _ _ ↦ by simp
        | succ r ih =>
          by_cases hr : r < k
          · have _ : zfNat.{u} (n + r) ∈ W :=
              TransitiveModel.trans (M := W) hωW (zfNat_mem_omega (n + r))
            have _ : zfNat.{u} r ∈ W :=
              TransitiveModel.trans (M := W) hωW (zfNat_mem_omega r)
            have hcur : Definable1 W fun t ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
                ZFSet.pair t (ZFSet.pair (zfNat 2)
                  (ZFSet.pair (zfNat (n + r)) (ZFSet.pair j b))) ∈ C ∧
                ZFSet.pair j b ∉ apply y (zfNat r) := by
              zfdef [def_app, app_mem (V := W)]
            exact (ih.or hcur).of_iff fun _ _ ↦
              ⟨fun h' ↦ h'.elim (fun ⟨d, hd, hp⟩ ↦ ⟨d, Nat.lt_succ_of_lt hd, hp⟩)
                  (fun hp ↦ ⟨⟨r, hr⟩, Nat.lt_succ_self r, hp⟩),
               fun ⟨d, hd, hp⟩ ↦ (Nat.lt_succ_iff_lt_or_eq.mp hd).elim
                  (fun hlt ↦ .inl ⟨d, hlt, hp⟩)
                  (fun heq ↦ .inr (by
                    rw [heq] at hp
                    exact hp))⟩
          · exact ih.of_iff fun _ _ ↦
              ⟨fun ⟨d, hd, hp⟩ ↦ ⟨d, Nat.lt_succ_of_lt hd, hp⟩,
               fun ⟨d, hd, hp⟩ ↦ ⟨d, by omega, hp⟩⟩
      exact (hfin k).of_iff fun _ _ ↦ ⟨fun ⟨d, _, hp⟩ ↦ ⟨d, hp⟩, fun ⟨d, hp⟩ ↦ ⟨d, d.isLt, hp⟩⟩
    let E₁ := ZFSet.pairSep (fun t S ↦ t ∈ Dr ∧ S = sliceSet t) Dr (powersetIn W Tset)
    let E₂ := ZFSet.sep (fun p ↦ ∃ t ∈ Dr, isTrueLeaf t ∧ ∃ m ∈ ZFSet.omega.{u},
      p = ZFSet.pair (snocSeq t m) (cylM m))
      (ZFSet.prod (finSeqs ZFSet.omega.{u}) (powersetIn W Tset))
    let E₃ := ZFSet.sep (fun p ↦ ∃ t ∈ Dr, isFalseLeaf t ∧
      (p = ZFSet.pair (snocSeq t (zfNat 0)) Tset ∨
       ∃ m ∈ ZFSet.omega.{u}, p = ZFSet.pair (snocSeq (snocSeq t (zfNat 0)) m) (cylM m)))
      (ZFSet.prod (finSeqs ZFSet.omega.{u}) (powersetIn W Tset))
    let E_new := E₁ ∪ E₂ ∪ E₃
    let R₁ := ZFSet.pairSep (fun t b ↦ t ∈ Dr ∧ b = succ2 (apply rk t)) Dr (succ2 α₀)
    let R₂ := ZFSet.sep (fun p ↦ ∃ t ∈ Dr, isTrueLeaf t ∧ ∃ m ∈ ZFSet.omega.{u},
      p = ZFSet.pair (snocSeq t m) (zfNat 0)) (ZFSet.prod (finSeqs ZFSet.omega.{u}) (succ2 α₀))
    let R₃ := ZFSet.sep (fun p ↦ ∃ t ∈ Dr, isFalseLeaf t ∧
      (p = ZFSet.pair (snocSeq t (zfNat 0)) (zfNat 1) ∨
       ∃ m ∈ ZFSet.omega.{u}, p = ZFSet.pair (snocSeq (snocSeq t (zfNat 0)) m) (zfNat 0)))
      (ZFSet.prod (finSeqs ZFSet.omega.{u}) (succ2 α₀))
    let rk_new := R₁ ∪ R₂ ∪ R₃
    have hα_new_m : succ2 α₀ ∈ W :=
      insert_mem (insert_mem (hVW hα₀m) (hVW hα₀m)) (insert_mem (hVW hα₀m) (hVW hα₀m))
    have hE₁m : E₁ ∈ W := pairSep_mem hslice_def (hVW hDr_m) (powersetIn_mem hTW)
    have hE₂m : E₂ ∈ W := by
      have hWtr := TransitiveModel.trans (M := W)
      have _ : Dr ∈ W := hVW hDr_m
      have hd : Definable1 W fun p ↦ ∃ t ∈ Dr, isTrueLeaf t ∧ ∃ m ∈ ZFSet.omega.{u},
          ∃ s ∈ W, s = snocSeq t m ∧ ∃ S ∈ W, S = cylM m ∧ p = ZFSet.pair s S := by
        zfdef [htrue_W, hsnoc_defW, hcyl_defW]
      exact sep_mem_of_definable (hd.of_iff fun _ _ ↦
        exists_congr fun t ↦ and_congr_right fun ht ↦ and_congr_right fun _ ↦
        exists_congr fun m ↦ and_congr_right fun hm ↦
        ⟨fun ⟨_, _, rfl, _, _, rfl, hp⟩ ↦ hp,
         fun hp ↦ ⟨_, insert_mem (pair_mem (dom_mem (hWtr (hVW hDr_m) ht)) (hWtr hωW hm))
           (hWtr (hVW hDr_m) ht), rfl, _, hcyl_m m hm, rfl, hp⟩⟩)
        (prod_mem hfsW (powersetIn_mem hTW))
    have hE₃m : E₃ ∈ W := by
      have hWtr := TransitiveModel.trans (M := W)
      have _ : Dr ∈ W := hVW hDr_m; have _ : Tset ∈ W := hTW
      have _ : zfNat.{u} 0 ∈ W := hWtr hωW (zfNat_mem_omega 0)
      have hd : Definable1 W fun p ↦ ∃ t ∈ Dr, isFalseLeaf t ∧
          ((∃ s ∈ W, s = snocSeq t (zfNat 0) ∧ p = ZFSet.pair s Tset) ∨
           ∃ m ∈ ZFSet.omega.{u}, ∃ s1 ∈ W, s1 = snocSeq t (zfNat 0) ∧
             ∃ s ∈ W, s = snocSeq s1 m ∧ ∃ S ∈ W, S = cylM m ∧ p = ZFSet.pair s S) := by
        zfdef [hfalse_W, hsnoc_defW, hcyl_defW]
      exact sep_mem_of_definable (hd.of_iff fun _ _ ↦
        exists_congr fun t ↦ and_congr_right fun ht ↦ and_congr_right fun _ ↦
        have hs1m : snocSeq t (zfNat 0) ∈ W :=
          insert_mem (pair_mem (dom_mem (hWtr (hVW hDr_m) ht))
            (hWtr hωW (zfNat_mem_omega 0))) (hWtr (hVW hDr_m) ht)
        or_congr ⟨fun ⟨_, _, rfl, hp⟩ ↦ hp, fun hp ↦ ⟨_, hs1m, rfl, hp⟩⟩
          (exists_congr fun m ↦ and_congr_right fun hm ↦
            ⟨fun ⟨_, _, rfl, _, _, rfl, _, _, rfl, hp⟩ ↦ hp,
             fun hp ↦ ⟨_, hs1m, rfl, _, insert_mem (pair_mem (dom_mem hs1m)
               (hWtr hωW hm)) hs1m, rfl, _, hcyl_m m hm, rfl, hp⟩⟩))
        (prod_mem hfsW (powersetIn_mem hTW))
    have hR₁m : R₁ ∈ W := pairSep_mem hsucc2_defW (hVW hDr_m) hα_new_m
    have hR₂m : R₂ ∈ W := by
      have hWtr := TransitiveModel.trans (M := W)
      have _ : Dr ∈ W := hVW hDr_m
      have _ : zfNat.{u} 0 ∈ W := hWtr hωW (zfNat_mem_omega 0)
      have hd : Definable1 W fun p ↦ ∃ t ∈ Dr, isTrueLeaf t ∧ ∃ m ∈ ZFSet.omega.{u},
          ∃ s ∈ W, s = snocSeq t m ∧ p = ZFSet.pair s (zfNat 0) := by
        zfdef [htrue_W, hsnoc_defW]
      exact sep_mem_of_definable (hd.of_iff fun _ _ ↦
        exists_congr fun t ↦ and_congr_right fun ht ↦ and_congr_right fun _ ↦
        exists_congr fun m ↦ and_congr_right fun hm ↦
        ⟨fun ⟨_, _, rfl, hp⟩ ↦ hp,
         fun hp ↦ ⟨_, insert_mem (pair_mem (dom_mem (hWtr (hVW hDr_m) ht)) (hWtr hωW hm))
           (hWtr (hVW hDr_m) ht), rfl, hp⟩⟩) (prod_mem hfsW hα_new_m)
    have hR₃m : R₃ ∈ W := by
      have hWtr := TransitiveModel.trans (M := W)
      have _ : Dr ∈ W := hVW hDr_m
      have _ : zfNat.{u} 0 ∈ W := hWtr hωW (zfNat_mem_omega 0)
      have _ : zfNat.{u} 1 ∈ W := hWtr hωW (zfNat_mem_omega 1)
      have hd : Definable1 W fun p ↦ ∃ t ∈ Dr, isFalseLeaf t ∧
          ((∃ s ∈ W, s = snocSeq t (zfNat 0) ∧ p = ZFSet.pair s (zfNat 1)) ∨
           ∃ m ∈ ZFSet.omega.{u}, ∃ s1 ∈ W, s1 = snocSeq t (zfNat 0) ∧
             ∃ s ∈ W, s = snocSeq s1 m ∧ p = ZFSet.pair s (zfNat 0)) := by
        zfdef [hfalse_W, hsnoc_defW]
      exact sep_mem_of_definable (hd.of_iff fun _ _ ↦
        exists_congr fun t ↦ and_congr_right fun ht ↦ and_congr_right fun _ ↦
        have hs1m : snocSeq t (zfNat 0) ∈ W :=
          insert_mem (pair_mem (dom_mem (hWtr (hVW hDr_m) ht))
            (hWtr hωW (zfNat_mem_omega 0))) (hWtr (hVW hDr_m) ht)
        or_congr ⟨fun ⟨_, _, rfl, hp⟩ ↦ hp, fun hp ↦ ⟨_, hs1m, rfl, hp⟩⟩
          (exists_congr fun m ↦ and_congr_right fun hm ↦
            ⟨fun ⟨_, _, rfl, _, _, rfl, hp⟩ ↦ hp,
             fun hp ↦ ⟨_, hs1m, rfl, _, insert_mem (pair_mem (dom_mem hs1m)
               (hWtr hωW hm)) hs1m, rfl, hp⟩⟩)) (prod_mem hfsW hα_new_m)
    have hE_new_m : E_new ∈ W := union_mem (union_mem hE₁m hE₂m) hE₃m
    have hrk_new_m : rk_new ∈ W := union_mem (union_mem hR₁m hR₂m) hR₃m
    have hslice_0 : sliceSet ∅ ∈ W := hslice_mem ∅ h0_Dr
    have hT_union : ∀ x ∈ Tset, ∃ m ∈ ZFSet.omega.{u}, x ∈ cylM m := fun x hx ↦ by
      have hxf := (mem_tuples hcrW (zfNat_mem_omega n)).mp hx
      have hx0 := (mem_cantorRealsIn.mp (apply_mem_codomain hxf (zfNat_mem_iff.mpr hn))).2
      have h00 := apply_mem_codomain hx0 (zfNat_mem_omega 0)
      rcases ZFSet.mem_insert_iff.mp h00 with h1 | h0
      · exact ⟨zfNat 1, zfNat_mem_omega 1, ZFSet.mem_sep.mpr ⟨hx, by
          have hne : (zfNat.{u} 1 : ZFSet.{u}) ≠ ∅ := fun h ↦ by
            have hm : (∅ : ZFSet.{u}) ∈ zfNat.{u} 1 := ZFSet.mem_singleton.mpr rfl
            rw [h] at hm; exact ZFSet.notMem_empty _ hm
          simpa [hne] using h1⟩⟩
      · have h0' : (zfNat.{u} 0 : ZFSet.{u}) = ∅ := rfl
        exact ⟨zfNat 0, zfNat_mem_omega 0, ZFSet.mem_sep.mpr ⟨hx, by
          simp only [h0', ↓reduceIte]; exact ZFSet.mem_singleton.mp h0⟩⟩
    have hcyl_eq : ∀ m, cylM m = cylSet W (cantorRealsIn W) (zfNat n)
        (zfNat 0) (zfNat 0) (if m = ∅ then zfNat 0 else zfNat 1) := fun _ ↦ rfl
    have hpart_disj : ∀ {a},
        (a ∈ Dr → (∃ t ∈ Dr, isTrueLeaf t ∧ ∃ m ∈ ZFSet.omega.{u}, a = snocSeq t m) → False) ∧
        (a ∈ Dr → (∃ t ∈ Dr, isFalseLeaf t ∧ (a = snocSeq t (zfNat 0) ∨
          ∃ m ∈ ZFSet.omega.{u}, a = snocSeq (snocSeq t (zfNat 0)) m)) → False) ∧
        ((∃ t ∈ Dr, isTrueLeaf t ∧ ∃ m ∈ ZFSet.omega.{u}, a = snocSeq t m) →
         (∃ t ∈ Dr, isFalseLeaf t ∧ (a = snocSeq t (zfNat 0) ∨
           ∃ m ∈ ZFSet.omega.{u}, a = snocSeq (snocSeq t (zfNat 0)) m)) → False) := by
      intro a; refine ⟨?_, ?_, ?_⟩
      · rintro ha ⟨t, ht, htl, m, hm, rfl⟩
        exact hno_snoc_Dr t ht (.inl htl) m hm ha
      · rintro ha ⟨t, ht, hfl, rfl | ⟨m, hm, rfl⟩⟩
        · exact hno_snoc_Dr t ht (.inr hfl) (zfNat 0) (zfNat_mem_omega 0) ha
        · exact hno_snoc2_Dr t ht hfl m hm ha
      · rintro ⟨t₁, ht₁, htl1, m₁, _, rfl⟩ ⟨t₂, ht₂, hfl2, hEq | ⟨m₂, _, hEq⟩⟩
        · exact hdisj_tf t₁ ⟨htl1, (hsnoc_inj (hDr_f t₁ ht₁) (hDr_f t₂ ht₂) hEq).1 ▸ hfl2⟩
        · exact hno_snoc12 t₁ ht₁ (.inl htl1) t₂ ht₂ hfl2 m₁ m₂ hEq
    have hE_fn : IsFunction E_new := by
      refine ⟨fun z hz ↦ ?_, fun s v₁ v₂ h1 h2 ↦ ?_⟩
      · rcases ZFSet.mem_union.mp hz with hz12 | hz3
        · rcases ZFSet.mem_union.mp hz12 with hz1 | hz2
          · obtain ⟨a, _, b, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz1
            exact ⟨a, b, rfl⟩
          · obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz2)
            exact ⟨a, b, rfl⟩
        · obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz3)
          exact ⟨a, b, rfl⟩
      · rcases ZFSet.mem_union.mp h1 with h1 | h1 <;>
        rcases ZFSet.mem_union.mp h2 with h2 | h2
        · rcases ZFSet.mem_union.mp h1 with h1 | h1 <;>
          rcases ZFSet.mem_union.mp h2 with h2 | h2
          · exact (Filling.pair_mem_pairSep.mp h1).2.2.2.trans
              (Filling.pair_mem_pairSep.mp h2).2.2.2.symm
          · obtain ⟨t, ht, htl, m, hm, he⟩ := (ZFSet.mem_sep.mp h2).2
            exact (hpart_disj.1 (Filling.pair_mem_pairSep.mp h1).1
              ⟨t, ht, htl, m, hm, (ZFSet.pair_inj.mp he).1⟩).elim
          · obtain ⟨t, ht, htl, m, hm, he⟩ := (ZFSet.mem_sep.mp h1).2
            exact (hpart_disj.1 (Filling.pair_mem_pairSep.mp h2).1
              ⟨t, ht, htl, m, hm, (ZFSet.pair_inj.mp he).1⟩).elim
          · obtain ⟨t₁, ht₁, _, m₁, _, e1⟩ := (ZFSet.mem_sep.mp h1).2
            obtain ⟨t₂, ht₂, _, m₂, _, e2⟩ := (ZFSet.mem_sep.mp h2).2
            have ⟨_, hme⟩ := hsnoc_inj (hDr_f t₁ ht₁) (hDr_f t₂ ht₂)
              ((ZFSet.pair_inj.mp e1).1.symm.trans (ZFSet.pair_inj.mp e2).1)
            rw [(ZFSet.pair_inj.mp e1).2, (ZFSet.pair_inj.mp e2).2, hme]
        · obtain ⟨t₂, ht₂, hfl2, e2⟩ := (ZFSet.mem_sep.mp h2).2
          have hex2 : ∃ t ∈ Dr, isFalseLeaf t ∧ (s = snocSeq t (zfNat 0) ∨
              ∃ m ∈ ZFSet.omega.{u}, s = snocSeq (snocSeq t (zfNat 0)) m) :=
            ⟨t₂, ht₂, hfl2, e2.elim (fun h ↦ .inl (ZFSet.pair_inj.mp h).1)
              (fun ⟨m, hm, h⟩ ↦ .inr ⟨m, hm, (ZFSet.pair_inj.mp h).1⟩)⟩
          rcases ZFSet.mem_union.mp h1 with h1 | h1
          · exact (hpart_disj.2.1 (Filling.pair_mem_pairSep.mp h1).1 hex2).elim
          · obtain ⟨t₁, ht₁, htl1, m₁, hm₁, e1⟩ := (ZFSet.mem_sep.mp h1).2
            exact (hpart_disj.2.2 ⟨t₁, ht₁, htl1, m₁, hm₁, (ZFSet.pair_inj.mp e1).1⟩ hex2).elim
        · obtain ⟨t₁, ht₁, hfl1, e1⟩ := (ZFSet.mem_sep.mp h1).2
          have hex1 : ∃ t ∈ Dr, isFalseLeaf t ∧ (s = snocSeq t (zfNat 0) ∨
              ∃ m ∈ ZFSet.omega.{u}, s = snocSeq (snocSeq t (zfNat 0)) m) :=
            ⟨t₁, ht₁, hfl1, e1.elim (fun h ↦ .inl (ZFSet.pair_inj.mp h).1)
              (fun ⟨m, hm, h⟩ ↦ .inr ⟨m, hm, (ZFSet.pair_inj.mp h).1⟩)⟩
          rcases ZFSet.mem_union.mp h2 with h2 | h2
          · exact (hpart_disj.2.1 (Filling.pair_mem_pairSep.mp h2).1 hex1).elim
          · obtain ⟨t₂, ht₂, htl2, m₂, hm₂, e2⟩ := (ZFSet.mem_sep.mp h2).2
            exact (hpart_disj.2.2 ⟨t₂, ht₂, htl2, m₂, hm₂, (ZFSet.pair_inj.mp e2).1⟩ hex1).elim
        · obtain ⟨t₁, ht₁, hfl1, e1⟩ := (ZFSet.mem_sep.mp h1).2
          obtain ⟨t₂, ht₂, hfl2, e2⟩ := (ZFSet.mem_sep.mp h2).2
          rcases e1 with e1 | ⟨m₁, _, e1⟩ <;> rcases e2 with e2 | ⟨m₂, _, e2⟩
          · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
          · have ⟨hte, _⟩ := hsnoc_inj (hDr_f t₁ ht₁)
              (snocSeq_mem_finSeqs (hDr_f t₂ ht₂) (zfNat_mem_omega 0))
              ((ZFSet.pair_inj.mp e1).1.symm.trans (ZFSet.pair_inj.mp e2).1)
            exact (hno_snoc_Dr t₂ ht₂ (.inr hfl2) (zfNat 0) (zfNat_mem_omega 0) (hte ▸ ht₁)).elim
          · have ⟨hte, _⟩ := hsnoc_inj (hDr_f t₂ ht₂)
              (snocSeq_mem_finSeqs (hDr_f t₁ ht₁) (zfNat_mem_omega 0))
              ((ZFSet.pair_inj.mp e2).1.symm.trans (ZFSet.pair_inj.mp e1).1)
            exact (hno_snoc_Dr t₁ ht₁ (.inr hfl1) (zfNat 0) (zfNat_mem_omega 0) (hte ▸ ht₂)).elim
          · have ⟨_, hme⟩ := hsnoc_inj (snocSeq_mem_finSeqs (hDr_f t₁ ht₁) (zfNat_mem_omega 0))
              (snocSeq_mem_finSeqs (hDr_f t₂ ht₂) (zfNat_mem_omega 0))
              ((ZFSet.pair_inj.mp e1).1.symm.trans (ZFSet.pair_inj.mp e2).1)
            rw [(ZFSet.pair_inj.mp e1).2, (ZFSet.pair_inj.mp e2).2, hme]
    have hR_fn : IsFunction rk_new := by
      refine ⟨fun z hz ↦ ?_, fun s v₁ v₂ h1 h2 ↦ ?_⟩
      · rcases ZFSet.mem_union.mp hz with hz12 | hz3
        · rcases ZFSet.mem_union.mp hz12 with hz1 | hz2
          · obtain ⟨a, _, b, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz1; exact ⟨a, b, rfl⟩
          · obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz2)
            exact ⟨a, b, rfl⟩
        · obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz3)
          exact ⟨a, b, rfl⟩
      · rcases ZFSet.mem_union.mp h1 with h1 | h1 <;>
        rcases ZFSet.mem_union.mp h2 with h2 | h2
        · rcases ZFSet.mem_union.mp h1 with h1 | h1 <;>
          rcases ZFSet.mem_union.mp h2 with h2 | h2
          · exact (Filling.pair_mem_pairSep.mp h1).2.2.2.trans
              (Filling.pair_mem_pairSep.mp h2).2.2.2.symm
          · obtain ⟨t, ht, htl, m, hm, he⟩ := (ZFSet.mem_sep.mp h2).2
            exact (hpart_disj.1 (Filling.pair_mem_pairSep.mp h1).1
              ⟨t, ht, htl, m, hm, (ZFSet.pair_inj.mp he).1⟩).elim
          · obtain ⟨t, ht, htl, m, hm, he⟩ := (ZFSet.mem_sep.mp h1).2
            exact (hpart_disj.1 (Filling.pair_mem_pairSep.mp h2).1
              ⟨t, ht, htl, m, hm, (ZFSet.pair_inj.mp he).1⟩).elim
          · obtain ⟨_, _, _, _, _, e1⟩ := (ZFSet.mem_sep.mp h1).2
            obtain ⟨_, _, _, _, _, e2⟩ := (ZFSet.mem_sep.mp h2).2
            exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
        · obtain ⟨t₂, ht₂, hfl2, e2⟩ := (ZFSet.mem_sep.mp h2).2
          have hex2 : ∃ t ∈ Dr, isFalseLeaf t ∧ (s = snocSeq t (zfNat 0) ∨
              ∃ m ∈ ZFSet.omega.{u}, s = snocSeq (snocSeq t (zfNat 0)) m) :=
            ⟨t₂, ht₂, hfl2, e2.elim (fun h ↦ .inl (ZFSet.pair_inj.mp h).1)
              (fun ⟨m, hm, h⟩ ↦ .inr ⟨m, hm, (ZFSet.pair_inj.mp h).1⟩)⟩
          rcases ZFSet.mem_union.mp h1 with h1 | h1
          · exact (hpart_disj.2.1 (Filling.pair_mem_pairSep.mp h1).1 hex2).elim
          · obtain ⟨t₁, ht₁, htl1, m₁, hm₁, e1⟩ := (ZFSet.mem_sep.mp h1).2
            exact (hpart_disj.2.2 ⟨t₁, ht₁, htl1, m₁, hm₁, (ZFSet.pair_inj.mp e1).1⟩ hex2).elim
        · obtain ⟨t₁, ht₁, hfl1, e1⟩ := (ZFSet.mem_sep.mp h1).2
          have hex1 : ∃ t ∈ Dr, isFalseLeaf t ∧ (s = snocSeq t (zfNat 0) ∨
              ∃ m ∈ ZFSet.omega.{u}, s = snocSeq (snocSeq t (zfNat 0)) m) :=
            ⟨t₁, ht₁, hfl1, e1.elim (fun h ↦ .inl (ZFSet.pair_inj.mp h).1)
              (fun ⟨m, hm, h⟩ ↦ .inr ⟨m, hm, (ZFSet.pair_inj.mp h).1⟩)⟩
          rcases ZFSet.mem_union.mp h2 with h2 | h2
          · exact (hpart_disj.2.1 (Filling.pair_mem_pairSep.mp h2).1 hex1).elim
          · obtain ⟨t₂, ht₂, htl2, m₂, hm₂, e2⟩ := (ZFSet.mem_sep.mp h2).2
            exact (hpart_disj.2.2 ⟨t₂, ht₂, htl2, m₂, hm₂, (ZFSet.pair_inj.mp e2).1⟩ hex1).elim
        · obtain ⟨t₁, ht₁, hfl1, e1⟩ := (ZFSet.mem_sep.mp h1).2
          obtain ⟨t₂, ht₂, hfl2, e2⟩ := (ZFSet.mem_sep.mp h2).2
          rcases e1 with e1 | ⟨m₁, _, e1⟩ <;> rcases e2 with e2 | ⟨m₂, _, e2⟩
          · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
          · have ⟨hte, _⟩ := hsnoc_inj (hDr_f t₁ ht₁)
              (snocSeq_mem_finSeqs (hDr_f t₂ ht₂) (zfNat_mem_omega 0))
              ((ZFSet.pair_inj.mp e1).1.symm.trans (ZFSet.pair_inj.mp e2).1)
            exact (hno_snoc_Dr t₂ ht₂ (.inr hfl2) (zfNat 0) (zfNat_mem_omega 0) (hte ▸ ht₁)).elim
          · have ⟨hte, _⟩ := hsnoc_inj (hDr_f t₂ ht₂)
              (snocSeq_mem_finSeqs (hDr_f t₁ ht₁) (zfNat_mem_omega 0))
              ((ZFSet.pair_inj.mp e2).1.symm.trans (ZFSet.pair_inj.mp e1).1)
            exact (hno_snoc_Dr t₁ ht₁ (.inr hfl1) (zfNat 0) (zfNat_mem_omega 0) (hte ▸ ht₂)).elim
          · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
    have hmem_E1 : ∀ t ∈ Dr, ZFSet.pair t (sliceSet t) ∈ E_new := fun t ht ↦
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl
        (Filling.pair_mem_pairSep.mpr ⟨ht,
          (mem_powersetIn hTW).mpr ⟨hslice_mem t ht, ZFSet.sep_subset⟩, ht, rfl⟩))))
    have hmem_R1 : ∀ t ∈ Dr, ZFSet.pair t (succ2 (apply rk t)) ∈ rk_new := fun t ht ↦ by
      have hrt : apply rk t ∈ α₀ := hce.rank_mem t (hDr_sub ht)
      exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl
        (Filling.pair_mem_pairSep.mpr ⟨ht, hsucc2_mono hce.ord hrt, ht, rfl⟩))))
    have hmem_E2 : ∀ t ∈ Dr, isTrueLeaf t → ∀ m ∈ ZFSet.omega.{u},
        ZFSet.pair (snocSeq t m) (cylM m) ∈ E_new := fun t ht htl m hm ↦
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr
        (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨snocSeq_mem_finSeqs (hDr_f t ht) hm,
          (mem_powersetIn hTW).mpr ⟨hcyl_m m hm, ZFSet.sep_subset⟩⟩,
          t, ht, htl, m, hm, rfl⟩))))
    have hmem_R2 : ∀ t ∈ Dr, isTrueLeaf t → ∀ m ∈ ZFSet.omega.{u},
        ZFSet.pair (snocSeq t m) (zfNat 0) ∈ rk_new := fun t ht htl m hm ↦
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr
        (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨snocSeq_mem_finSeqs (hDr_f t ht) hm,
          h0_lt_s2 hce.ord⟩, t, ht, htl, m, hm, rfl⟩))))
    have hmem_E3a : ∀ t ∈ Dr, isFalseLeaf t →
        ZFSet.pair (snocSeq t (zfNat 0)) Tset ∈ E_new := fun t ht hfl ↦
      ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨snocSeq_mem_finSeqs (hDr_f t ht) (zfNat_mem_omega 0),
          (mem_powersetIn hTW).mpr ⟨hTW, fun _ h ↦ h⟩⟩, t, ht, hfl, .inl rfl⟩))
    have hmem_R3a : ∀ t ∈ Dr, isFalseLeaf t →
        ZFSet.pair (snocSeq t (zfNat 0)) (zfNat 1) ∈ rk_new := fun t ht hfl ↦
      ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨snocSeq_mem_finSeqs (hDr_f t ht) (zfNat_mem_omega 0),
          h1_lt_s2 hce.ord⟩, t, ht, hfl, .inl rfl⟩))
    have hmem_E3b : ∀ t ∈ Dr, isFalseLeaf t → ∀ m ∈ ZFSet.omega.{u},
        ZFSet.pair (snocSeq (snocSeq t (zfNat 0)) m) (cylM m) ∈ E_new := fun t ht hfl m hm ↦
      ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr
          ⟨snocSeq_mem_finSeqs (snocSeq_mem_finSeqs (hDr_f t ht) (zfNat_mem_omega 0)) hm,
           (mem_powersetIn hTW).mpr ⟨hcyl_m m hm, ZFSet.sep_subset⟩⟩,
         t, ht, hfl, .inr ⟨m, hm, rfl⟩⟩))
    have hmem_R3b : ∀ t ∈ Dr, isFalseLeaf t → ∀ m ∈ ZFSet.omega.{u},
        ZFSet.pair (snocSeq (snocSeq t (zfNat 0)) m) (zfNat 0) ∈ rk_new := fun t ht hfl m hm ↦
      ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr
          ⟨snocSeq_mem_finSeqs (snocSeq_mem_finSeqs (hDr_f t ht) (zfNat_mem_omega 0)) hm,
           h0_lt_s2 hce.ord⟩,
         t, ht, hfl, .inr ⟨m, hm, rfl⟩⟩))
    have hdom_eq : dom rk_new = dom E_new := ZFSet.ext fun s ↦ by
      simp only [mem_dom]; constructor
      · rintro ⟨_, hz⟩; rcases ZFSet.mem_union.mp hz with hz12 | hz3
        · rcases ZFSet.mem_union.mp hz12 with hz1 | hz2
          · exact ⟨sliceSet s, hmem_E1 s (Filling.pair_mem_pairSep.mp hz1).1⟩
          · obtain ⟨t, ht, htl, m, hm, he⟩ := (ZFSet.mem_sep.mp hz2).2
            exact ⟨cylM m, (ZFSet.pair_inj.mp he).1 ▸ hmem_E2 t ht htl m hm⟩
        · obtain ⟨t, ht, hfl, he | ⟨m, hm, he⟩⟩ := (ZFSet.mem_sep.mp hz3).2
          · exact ⟨Tset, (ZFSet.pair_inj.mp he).1 ▸ hmem_E3a t ht hfl⟩
          · exact ⟨cylM m, (ZFSet.pair_inj.mp he).1 ▸ hmem_E3b t ht hfl m hm⟩
      · rintro ⟨_, hz⟩; rcases ZFSet.mem_union.mp hz with hz12 | hz3
        · rcases ZFSet.mem_union.mp hz12 with hz1 | hz2
          · exact ⟨succ2 (apply rk s), hmem_R1 s (Filling.pair_mem_pairSep.mp hz1).1⟩
          · obtain ⟨t, ht, htl, m, hm, he⟩ := (ZFSet.mem_sep.mp hz2).2
            exact ⟨zfNat 0, (ZFSet.pair_inj.mp he).1 ▸ hmem_R2 t ht htl m hm⟩
        · obtain ⟨t, ht, hfl, he | ⟨m, hm, he⟩⟩ := (ZFSet.mem_sep.mp hz3).2
          · exact ⟨zfNat 1, (ZFSet.pair_inj.mp he).1 ▸ hmem_R3a t ht hfl⟩
          · exact ⟨zfNat 0, (ZFSet.pair_inj.mp he).1 ▸ hmem_R3b t ht hfl m hm⟩
    have hdom0_new : ∅ ∈ dom E_new := mem_dom.mpr ⟨sliceSet ∅, hmem_E1 ∅ h0_Dr⟩
    have hrank_new : ∀ s ∈ dom E_new, apply rk_new s ∈ succ2 α₀ := fun s hs ↦ by
      obtain ⟨_, hz⟩ := mem_dom.mp (hdom_eq.symm ▸ hs)
      rcases ZFSet.mem_union.mp hz with hz12 | hz3
      · rcases ZFSet.mem_union.mp hz12 with hz1 | hz2
        · have ht := (Filling.pair_mem_pairSep.mp hz1).1
          rw [apply_eq_of_mem hR_fn (hmem_R1 s ht)]
          exact hsucc2_mono hce.ord (hce.rank_mem s (hDr_sub ht))
        · obtain ⟨t, ht, htl, m, hm, he⟩ := (ZFSet.mem_sep.mp hz2).2
          rw [(ZFSet.pair_inj.mp he).1, apply_eq_of_mem hR_fn (hmem_R2 t ht htl m hm)]
          exact h0_lt_s2 hce.ord
      · obtain ⟨t, ht, hfl, he | ⟨m, hm, he⟩⟩ := (ZFSet.mem_sep.mp hz3).2
        · rw [(ZFSet.pair_inj.mp he).1, apply_eq_of_mem hR_fn (hmem_R3a t ht hfl)]
          exact h1_lt_s2 hce.ord
        · rw [(ZFSet.pair_inj.mp he).1, apply_eq_of_mem hR_fn (hmem_R3b t ht hfl m hm)]
          exact h0_lt_s2 hce.ord
    have hnode_new : ∀ s ∈ dom E_new,
        (∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ Cs ∧
          apply E_new s = cylSet W (cantorRealsIn W) (zfNat n) i j b) ∨
        (ZFSet.pair s (zfNat 0) ∈ Cs ∧ snocSeq s (zfNat 0) ∈ dom E_new ∧
          apply rk_new (snocSeq s (zfNat 0)) ∈ apply rk_new s ∧
          apply E_new s = neg Tset (apply E_new (snocSeq s (zfNat 0)))) ∨
        (ZFSet.pair s (zfNat 1) ∈ Cs ∧
          (∀ m ∈ ZFSet.omega.{u}, snocSeq s m ∈ dom E_new ∧
            apply rk_new (snocSeq s m) ∈ apply rk_new s) ∧
          apply E_new s = ZFSet.sep (fun x ↦ ∃ m ∈ ZFSet.omega.{u},
            x ∈ apply E_new (snocSeq s m)) Tset) := fun s hs ↦ by
      obtain ⟨_, hz⟩ := mem_dom.mp hs
      rcases ZFSet.mem_union.mp hz with hz12 | hz3
      · rcases ZFSet.mem_union.mp hz12 with hz1 | hz2
        · have ht : s ∈ Dr := (Filling.pair_mem_pairSep.mp hz1).1
          have hEs : apply E_new s = sliceSet s := apply_eq_of_mem hE_fn (hmem_E1 s ht)
          have hRs : apply rk_new s = succ2 (apply rk s) := apply_eq_of_mem hR_fn (hmem_R1 s ht)
          have hrt_ord : (apply rk s).IsOrdinal := hce.ord.mem (hce.rank_mem s (hDr_sub ht))
          rcases hceW.node s (hce_d s ht) with
            ⟨i, hi, j, hj, b, hb, hC', hEWs⟩ | ⟨hC0, hs0, hlt0, hEWs⟩ | ⟨hC1, hsm, hEWs⟩
          · by_cases hin : i ∈ zfNat n
            · refine .inl ⟨i, hin, j, hj, b, hb, (hCs_def_eq.symm ▸ ZFSet.mem_sep.mpr
                ⟨ZFSet.pair_mem_prod.mpr ⟨hDr_f s ht, ZFSet.mem_union.mpr (.inr
                  (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
                    ZFSet.pair_mem_prod.mpr ⟨hin, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
                    i, hin, j, hj, b, hb, rfl⟩))⟩,
                 .inl ⟨hC', s, ht, _, rfl, .inr (.inr ⟨i, hin, j, hj, b, hb, rfl⟩)⟩⟩), ?_⟩
              rw [hEs]; ext x; simp only [sliceSet, hEWs, cylSet, ZFSet.mem_sep]
              refine and_congr_right fun hx ↦ ?_
              have hct := concatTuple_mem_cantor hx (cantor_tuples_sub hVW k hy)
              obtain ⟨i', rfl⟩ := index_cases hin
              rw [apply_concatTuple_lt' i'.isLt]; exact and_iff_right hct
            · obtain ⟨d, rfl⟩ := hidx_eq i hi hin
              by_cases hhit : ZFSet.pair j b ∈ apply y (zfNat d.val)
              · have htl : isTrueLeaf s := ⟨d, j, hj, b, hb, hC', hhit⟩
                have hCs1 : ZFSet.pair s (zfNat 1) ∈ Cs := hCs_def_eq.symm ▸ ZFSet.mem_sep.mpr
                  ⟨ZFSet.pair_mem_prod.mpr ⟨hDr_f s ht, ZFSet.mem_union.mpr (.inl
                    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))⟩,
                   .inr (.inl ⟨s, ht, htl, .inl rfl⟩)⟩
                refine .inr (.inr ⟨hCs1, fun m hm ↦ ⟨mem_dom.mpr ⟨cylM m, hmem_E2 s ht htl m hm⟩,
                  by rw [apply_eq_of_mem hR_fn (hmem_R2 s ht htl m hm), hRs]
                     exact h0_lt_s2 hrt_ord⟩, ?_⟩)
                rw [hEs]; ext x; simp only [sliceSet, hEWs, cylSet, ZFSet.mem_sep]
                have hval_hit : apply (apply y (zfNat d.val)) j = b :=
                  apply_eq_of_mem (isFunction_of_isFunc (mem_cantorRealsIn.mp
                    (apply_mem_codomain hyf (zfNat_mem_iff.mpr d.isLt))).2) hhit
                refine and_congr_right fun hx ↦ ⟨fun _ ↦ ?_, fun _ ↦
                  ⟨concatTuple_mem_cantor hx (cantor_tuples_sub hVW k hy),
                    (apply_concatTuple_add' d.isLt).symm ▸ hval_hit⟩⟩
                obtain ⟨m, hm, hxm⟩ := hT_union x hx
                exact ⟨m, hm, (apply_eq_of_mem hE_fn (hmem_E2 s ht htl m hm)) ▸ hxm⟩
              · have hfl : isFalseLeaf s := ⟨d, j, hj, b, hb, hC', hhit⟩
                have hCs0 : ZFSet.pair s (zfNat 0) ∈ Cs := hCs_def_eq.symm ▸ ZFSet.mem_sep.mpr
                  ⟨ZFSet.pair_mem_prod.mpr ⟨hDr_f s ht, ZFSet.mem_union.mpr (.inl
                    (ZFSet.mem_insert _ _))⟩,
                   .inr (.inr ⟨s, ht, hfl, .inl rfl⟩)⟩
                refine .inr (.inl ⟨hCs0, mem_dom.mpr ⟨Tset, hmem_E3a s ht hfl⟩,
                  by rw [apply_eq_of_mem hR_fn (hmem_R3a s ht hfl), hRs]
                     exact h1_lt_s2 hrt_ord, ?_⟩)
                rw [hEs, apply_eq_of_mem hE_fn (hmem_E3a s ht hfl)]
                ext x; simp only [sliceSet, hEWs, cylSet, CaptureTraces.mem_neg, ZFSet.mem_sep]
                refine and_congr_right fun hx ↦ ⟨fun ⟨_, heq⟩ ↦ ?_, fun hnot ↦ (hnot hx).elim⟩
                rw [apply_concatTuple_add' d.isLt] at heq
                exact (hhit (heq ▸ pair_apply_mem
                  (isFunction_of_isFunc (mem_cantorRealsIn.mp
                    (apply_mem_codomain hyf (zfNat_mem_iff.mpr d.isLt))).2)
                  ((dom_eq_of_isFunc (mem_cantorRealsIn.mp (apply_mem_codomain hyf
                    (zfNat_mem_iff.mpr d.isLt))).2).symm ▸ hj))).elim
          · have hs0E : snocSeq s (zfNat 0) ∈ dom E := hdomW ▸ hs0
            have hs0Dr := hsnoc_Dr_of_nonleaf ht (.inl hC0) (zfNat_mem_omega 0) hs0E
            have hCs0 : ZFSet.pair s (zfNat 0) ∈ Cs := hCs_def_eq.symm ▸ ZFSet.mem_sep.mpr
              ⟨ZFSet.pair_mem_prod.mpr
                ⟨hDr_f s ht, ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))⟩,
               .inl ⟨hC0, s, ht, zfNat 0, rfl, .inl rfl⟩⟩
            refine .inr (.inl ⟨hCs0, mem_dom.mpr ⟨sliceSet (snocSeq s (zfNat 0)), hmem_E1 _ hs0Dr⟩,
              by rw [apply_eq_of_mem hR_fn (hmem_R1 _ hs0Dr), hRs]
                 exact hsucc2_mono hrt_ord hlt0, ?_⟩)
            rw [hEs, apply_eq_of_mem hE_fn (hmem_E1 _ hs0Dr)]
            ext x; simp only [sliceSet, hEWs, CaptureTraces.mem_neg, ZFSet.mem_sep]
            exact and_congr_right fun hx ↦
              ⟨fun ⟨_, hnot⟩ ⟨_, hm⟩ ↦ hnot hm,
               fun hnot ↦ ⟨concatTuple_mem_cantor hx (cantor_tuples_sub hVW k hy),
                 fun hm ↦ hnot ⟨hx, hm⟩⟩⟩
          · have hCs1 : ZFSet.pair s (zfNat 1) ∈ Cs := hCs_def_eq.symm ▸ ZFSet.mem_sep.mpr
              ⟨ZFSet.pair_mem_prod.mpr ⟨hDr_f s ht, ZFSet.mem_union.mpr (.inl
                (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))⟩,
               .inl ⟨hC1, s, ht, zfNat 1, rfl, .inr (.inl rfl)⟩⟩
            refine .inr (.inr ⟨hCs1, fun m hm ↦ by
              have hsmDr := hsnoc_Dr_of_nonleaf ht (.inr hC1) hm (hdomW ▸ (hsm m hm).1)
              exact ⟨mem_dom.mpr ⟨sliceSet (snocSeq s m), hmem_E1 _ hsmDr⟩,
                by rw [apply_eq_of_mem hR_fn (hmem_R1 _ hsmDr), hRs]
                   exact hsucc2_mono hrt_ord (hsm m hm).2⟩, ?_⟩)
            rw [hEs]; ext x; simp only [sliceSet, hEWs, ZFSet.mem_sep]
            exact and_congr_right fun hx ↦ by
              rw [and_iff_right (concatTuple_mem_cantor hx (cantor_tuples_sub hVW k hy))]
              exact exists_congr fun m ↦ and_congr_right fun hm ↦ by
                have hsmDr := hsnoc_Dr_of_nonleaf ht (.inr hC1) hm (hdomW ▸ (hsm m hm).1)
                rw [apply_eq_of_mem hE_fn (hmem_E1 _ hsmDr), ZFSet.mem_sep, and_iff_right hx]
        · obtain ⟨t, ht, htl, m, hm, he⟩ := (ZFSet.mem_sep.mp hz2).2
          have hse := (ZFSet.pair_inj.mp he).1; subst hse
          have hbm : (if m = ∅ then zfNat.{u} 0 else zfNat.{u} 1) ∈ ZFSet.omega.{u} := by
            by_cases h0 : m = ∅ <;> simp [h0, zfNat_mem_omega]
          refine .inl ⟨zfNat 0, zfNat_mem_iff.mpr hn, zfNat 0, zfNat_mem_omega 0,
            if m = ∅ then zfNat 0 else zfNat 1, hbm,
            hCs_def_eq.symm ▸ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
              ⟨snocSeq_mem_finSeqs (hDr_f t ht) hm, ZFSet.mem_union.mpr (.inr
                (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
                  ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr hn,
                    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 0, hbm⟩⟩⟩,
                  zfNat 0, zfNat_mem_iff.mpr hn, zfNat 0, zfNat_mem_omega 0, _, hbm, rfl⟩))⟩,
             .inr (.inl ⟨t, ht, htl, .inr ⟨m, hm, rfl⟩⟩)⟩,
            apply_eq_of_mem hE_fn (hmem_E2 t ht htl m hm)⟩
      · obtain ⟨t, ht, hfl, he | ⟨m, hm, he⟩⟩ := (ZFSet.mem_sep.mp hz3).2
        · have hse := (ZFSet.pair_inj.mp he).1; subst hse
          have hCs1 : ZFSet.pair (snocSeq t (zfNat 0)) (zfNat 1) ∈ Cs := hCs_def_eq.symm ▸
            ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
              ⟨snocSeq_mem_finSeqs (hDr_f t ht) (zfNat_mem_omega 0),
               ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _
                 (ZFSet.mem_singleton.mpr rfl)))⟩,
             .inr (.inr ⟨t, ht, hfl, .inr (.inl rfl)⟩)⟩
          refine .inr (.inr ⟨hCs1, fun m hm ↦ ⟨mem_dom.mpr ⟨cylM m, hmem_E3b t ht hfl m hm⟩,
            by rw [apply_eq_of_mem hR_fn (hmem_R3b t ht hfl m hm),
                   apply_eq_of_mem hR_fn (hmem_R3a t ht hfl)]
               exact ZFSet.mem_singleton.mpr rfl⟩, ?_⟩)
          rw [apply_eq_of_mem hE_fn (hmem_E3a t ht hfl)]
          ext x; simp only [ZFSet.mem_sep]
          refine ⟨fun hx ↦ ⟨hx, let ⟨m, hm, hxm⟩ := hT_union x hx
            ⟨m, hm, (apply_eq_of_mem hE_fn (hmem_E3b t ht hfl m hm)) ▸ hxm⟩⟩, And.left⟩
        · have hse := (ZFSet.pair_inj.mp he).1; subst hse
          have hbm : (if m = ∅ then zfNat.{u} 0 else zfNat.{u} 1) ∈ ZFSet.omega.{u} := by
            by_cases h0 : m = ∅ <;> simp [h0, zfNat_mem_omega]
          refine .inl ⟨zfNat 0, zfNat_mem_iff.mpr hn, zfNat 0, zfNat_mem_omega 0,
            if m = ∅ then zfNat 0 else zfNat 1, hbm,
            hCs_def_eq.symm ▸ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
              ⟨snocSeq_mem_finSeqs (snocSeq_mem_finSeqs (hDr_f t ht) (zfNat_mem_omega 0)) hm,
               ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
                 ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
                   ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr hn,
                     ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 0, hbm⟩⟩⟩,
                  zfNat 0, zfNat_mem_iff.mpr hn, zfNat 0, zfNat_mem_omega 0, _, hbm, rfl⟩))⟩,
             .inr (.inr ⟨t, ht, hfl, .inr (.inr ⟨m, hm, rfl⟩)⟩)⟩,
            apply_eq_of_mem hE_fn (hmem_E3b t ht hfl m hm)⟩
    have hce_new : IsCodeEval W (cantorRealsIn W) (zfNat n) Cs E_new (succ2 α₀) rk_new :=
      ⟨hsucc2_ord hceW.ord, hE_fn, hR_fn, hdom_eq, hrank_new, hnode_new⟩
    have hE0_eq : apply E_new ∅ = sliceSet ∅ :=
      apply_eq_of_mem hE_fn (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl
        (Filling.pair_mem_pairSep.mpr ⟨h0_Dr,
          (mem_powersetIn hTW).mpr ⟨hslice_0, ZFSet.sep_subset⟩, h0_Dr, rfl⟩)))))
    exact ⟨sliceSet ∅, hslice_0, ⟨hCs_def_eq ▸ ZFSet.sep_subset, hCs_det, E_new, hE_new_m,
      succ2 α₀, hα_new_m, rk_new, hrk_new_m, hce_new, hdom0_new, hE0_eq⟩, fun x hx ↦ by
        have hEv_nk : HasEval W (cantorRealsIn W) (zfNat (n + k)) C (apply EW ∅) :=
          ⟨hCsub, hdet, EW, hEWm, α₀, hVW hα₀m, rk, hVW hrkm, hceW, hdomW.symm ▸ hd0, rfl⟩
        change x ∈ ZFSet.sep (fun x ↦ concatTuple n k x y ∈ apply EW ∅) Tset ↔ _
        rw [ZFSet.mem_sep, and_iff_right hx]
        exact (evalCodeOn_iff_of_hasEval hEv_nk).symm⟩
  obtain ⟨As, hAsm, hAs_ev, _⟩ := hEval_all V (fun _ h ↦ h)
  refine ⟨hCsm, hCs_def_eq ▸ ZFSet.sep_subset, As, hAsm, hAs_ev, fun W _ hVW x hx ↦ ?_⟩
  obtain ⟨AsW, _, hAsW_ev, hiff⟩ := hEval_all W hVW
  exact (evalCodeOn_iff_of_hasEval hAsW_ev).trans (hiff x hx)

/-- Wrapper for `exists_sliceRightCode_of_dom` hiding the evaluation witness. -/
theorem exists_sliceRightCode {V : Set ZFSet.{u}} [TransitiveModel V]
    {n k : ℕ} (hn : 0 < n) {C A y : ZFSet.{u}}
    (hCm : C ∈ V) (hEv : HasEval V (cantorRealsIn V) (zfNat (n + k)) C A)
    (hy : y ∈ tuples V (cantorRealsIn V) (zfNat k)) :
    ∃ Cs ∈ V, Cs ⊆ codeBase (zfNat n) ∧
      ∃ As ∈ V, HasEval V (cantorRealsIn V) (zfNat n) Cs As ∧
      ∀ (W : Set ZFSet.{u}) [TransitiveModel W], V ⊆ W →
        ∀ x ∈ tuples W (cantorRealsIn W) (zfNat n),
          evalCodeOn W n Cs x ↔ evalCodeOn W (n + k) C (concatTuple n k x y) := by
  obtain ⟨hCsub, hdet, E, hEm, α₀, hα₀m, rk, hrkm, hce, hd0, hA⟩ := hEv
  obtain ⟨h1, h2, h3⟩ :=
    exists_sliceRightCode_of_dom hn hCm hCsub hdet hEm hα₀m hrkm hce hd0 hA hy
  exact ⟨_, h1, h2, h3⟩

set_option linter.longDeclaration false in
/-- Definability of `Cs = sliceRightCodeFin n k Dr y C` in `V`. -/
theorem def_sliceRightCodeFin {V : Set ZFSet.{u}} [TransitiveModel V]
    (n k : ℕ) {Dr C : ZFSet.{u}} (hDr : Dr ∈ V) (hCm : C ∈ V) :
    Definable2 V fun y Cs ↦ Cs = sliceRightCodeFin n k Dr y C := by
  open Classical in
  have _ : Dr ∈ V := hDr; have _ : C ∈ V := hCm
  have _ : (∅ : ZFSet.{u}) ∈ V := empty_mem V
  have _ : zfNat.{u} 0 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have _ : zfNat.{u} 1 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have _ : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have _ : zfNat.{u} n ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
  have _ : ZFSet.omega.{u} ∈ V := omega_mem
  have hcb_m : codeBase (zfNat n) ∈ V :=
    codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  have hsnoc_d : Definable3 V fun t m s ↦ s = snocSeq t m := by
    have hd : Definable3 V fun t m s ↦ ∃ d ∈ V, d = dom t ∧
        ∀ w ∈ V, w ∈ s ↔ w = ZFSet.pair d m ∨ w ∈ t := by
      zfdef [def_dom]
    exact hd.of_iff fun ρ hρ ↦ by
      constructor
      · rintro ⟨d, _, he, hall⟩
        have hsm : snocSeq (ρ 0) (ρ 1) ∈ V :=
          insert_mem (pair_mem (dom_mem (hρ 0)) (hρ 1)) (hρ 0)
        refine ZFSet.ext fun w ↦ ?_
        by_cases hw : w ∈ V
        · exact (hall w hw).trans (by unfold snocSeq; rw [he]; exact ZFSet.mem_insert_iff.symm)
        · exact ⟨fun h ↦ (hw (TransitiveModel.trans (hρ 2) h)).elim,
            fun h ↦ (hw (TransitiveModel.trans hsm h)).elim⟩
      · intro hEq; refine ⟨dom (ρ 0), dom_mem (hρ 0), rfl, fun w _ ↦ ?_⟩
        rw [hEq, snocSeq, ZFSet.mem_insert_iff]
  have htag_d : Definable2 V fun m l ↦ l = ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat 0)
      (ZFSet.pair (zfNat 0) (@ite _ (m = ∅) (Classical.propDecidable _) (zfNat 0) (zfNat 1)))) :=
    (by zfdef : Definable2 V fun m l ↦
      (m = ∅ ∧ l = ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 0)))) ∨
      (m ≠ ∅ ∧ l = ZFSet.pair (zfNat 2)
        (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0) (zfNat 1))))).of_iff
      fun ρ _ ↦ by by_cases h : ρ 0 = ∅ <;> simp [h]
  have hfin_d : ∀ (r : ℕ) (P : Fin k → ZFSet.{u} → ZFSet.{u} → Prop),
      (∀ d : Fin k, Definable2 V (P d)) →
      Definable2 V fun y t ↦ ∃ d : Fin k, d.val < r ∧ P d y t := by
    intro r P hP; induction r with
    | zero => exact (by zfdef : Definable2 V fun _ _ ↦ False).of_iff fun _ _ ↦ by simp
    | succ r ih =>
      by_cases hr : r < k
      · exact (ih.or (hP ⟨r, hr⟩)).of_iff fun _ _ ↦
          ⟨fun h ↦ h.elim (fun ⟨d, hd, hp⟩ ↦ ⟨d, Nat.lt_succ_of_lt hd, hp⟩)
              (fun hp ↦ ⟨⟨r, hr⟩, Nat.lt_succ_self r, hp⟩),
           fun ⟨d, hd, hp⟩ ↦ (Nat.lt_succ_iff_lt_or_eq.mp hd).elim
              (fun hlt ↦ .inl ⟨d, hlt, hp⟩)
              (fun heq ↦ .inr (by have : d = ⟨r, hr⟩ := Fin.ext heq; rwa [← this]))⟩
      · exact ih.of_iff fun _ _ ↦
          ⟨fun ⟨d, hd, hp⟩ ↦ ⟨d, Nat.lt_succ_of_lt hd, hp⟩,
           fun ⟨d, hd, hp⟩ ↦ ⟨d, by omega, hp⟩⟩
  have htl_d : Definable2 V fun y t ↦ ∃ d : Fin k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat (n + d.val)) (ZFSet.pair j b))) ∈ C ∧
      ZFSet.pair j b ∈ apply y (zfNat d.val) :=
    (hfin_d k (fun d y t ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat (n + d.val)) (ZFSet.pair j b))) ∈ C ∧
      ZFSet.pair j b ∈ apply y (zfNat d.val)) fun d ↦ by
        have _ : zfNat.{u} (n + d.val) ∈ V :=
          TransitiveModel.trans omega_mem (zfNat_mem_omega (n + d.val))
        have _ : zfNat.{u} d.val ∈ V :=
          TransitiveModel.trans omega_mem (zfNat_mem_omega d.val)
        zfdef [def_app, app_mem (V := V)]).of_iff fun _ _ ↦
      ⟨fun ⟨d, _, h⟩ ↦ ⟨d, h⟩, fun ⟨d, h⟩ ↦ ⟨d, d.isLt, h⟩⟩
  have hfl_d : Definable2 V fun y t ↦ ∃ d : Fin k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat (n + d.val)) (ZFSet.pair j b))) ∈ C ∧
      ZFSet.pair j b ∉ apply y (zfNat d.val) :=
    (hfin_d k (fun d y t ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat (n + d.val)) (ZFSet.pair j b))) ∈ C ∧
      ZFSet.pair j b ∉ apply y (zfNat d.val)) fun d ↦ by
        have _ : zfNat.{u} (n + d.val) ∈ V :=
          TransitiveModel.trans omega_mem (zfNat_mem_omega (n + d.val))
        have _ : zfNat.{u} d.val ∈ V :=
          TransitiveModel.trans omega_mem (zfNat_mem_omega d.val)
        zfdef [def_app, app_mem (V := V)]).of_iff fun _ _ ↦
      ⟨fun ⟨d, _, h⟩ ↦ ⟨d, h⟩, fun ⟨d, h⟩ ↦ ⟨d, d.isLt, h⟩⟩
  have hmem_raw : Definable2 V fun y p ↦
      (p ∈ C ∧ ∃ t ∈ Dr, ∃ lbl ∈ V, p = ZFSet.pair t lbl ∧
        (lbl = zfNat 0 ∨ lbl = zfNat 1 ∨
         ∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
           lbl = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)))) ∨
      (∃ t ∈ Dr, (∃ d : Fin k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          ZFSet.pair t (ZFSet.pair (zfNat 2)
            (ZFSet.pair (zfNat (n + d.val)) (ZFSet.pair j b))) ∈ C ∧
          ZFSet.pair j b ∈ apply y (zfNat d.val)) ∧
        (p = ZFSet.pair t (zfNat 1) ∨
         ∃ m ∈ ZFSet.omega.{u}, ∃ s ∈ V, s = snocSeq t m ∧ ∃ l ∈ V,
           l = ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0)
             (@ite _ (m = ∅) (Classical.propDecidable _) (zfNat 0) (zfNat 1)))) ∧
           p = ZFSet.pair s l)) ∨
      (∃ t ∈ Dr, (∃ d : Fin k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          ZFSet.pair t (ZFSet.pair (zfNat 2)
            (ZFSet.pair (zfNat (n + d.val)) (ZFSet.pair j b))) ∈ C ∧
          ZFSet.pair j b ∉ apply y (zfNat d.val)) ∧
        (p = ZFSet.pair t (zfNat 0) ∨
         (∃ s ∈ V, s = snocSeq t (zfNat 0) ∧ p = ZFSet.pair s (zfNat 1)) ∨
         ∃ m ∈ ZFSet.omega.{u}, ∃ s1 ∈ V, s1 = snocSeq t (zfNat 0) ∧
           ∃ s ∈ V, s = snocSeq s1 m ∧ ∃ l ∈ V,
             l = ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0)
               (@ite _ (m = ∅) (Classical.propDecidable _) (zfNat 0) (zfNat 1)))) ∧
             p = ZFSet.pair s l)) := by
    zfdef [htl_d, hfl_d, hsnoc_d, htag_d]
  have hmem_d : Definable2 V fun y p ↦
      p ∈ codeBase (zfNat n) ∧ p ∈ sliceRightCodeFin n k Dr y C := by
    have hVtr := TransitiveModel.trans (M := V)
    have h0m : zfNat.{u} 0 ∈ V := hVtr omega_mem (zfNat_mem_omega 0)
    have h1m : zfNat.{u} 1 ∈ V := hVtr omega_mem (zfNat_mem_omega 1)
    have h2m : zfNat.{u} 2 ∈ V := hVtr omega_mem (zfNat_mem_omega 2)
    have hsnM : ∀ {t m : ZFSet.{u}}, t ∈ Dr → m ∈ ZFSet.omega.{u} → snocSeq t m ∈ V :=
      fun ht hm ↦ insert_mem (pair_mem (dom_mem (hVtr hDr ht)) (hVtr omega_mem hm)) (hVtr hDr ht)
    have htmM : ∀ m : ZFSet.{u}, ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat 0)
        (@ite _ (m = (∅ : ZFSet.{u})) (Classical.propDecidable _) (zfNat 0) (zfNat 1)))) ∈ V :=
      fun m ↦ by
        by_cases hm : m = (∅ : ZFSet.{u}) <;> simp only [hm, ↓reduceIte]
        · exact pair_mem h2m (pair_mem h0m (pair_mem h0m h0m))
        · exact pair_mem h2m (pair_mem h0m (pair_mem h0m h1m))
    exact ((by zfdef : Definable2 V fun _ p ↦ p ∈ codeBase (zfNat n)).and hmem_raw).of_iff
      fun ρ _ ↦ by
        dsimp only; unfold sliceRightCodeFin; rw [ZFSet.mem_sep]
        refine ⟨fun ⟨hcb, h⟩ ↦ ⟨hcb, hcb, ?_⟩, fun ⟨hcb, _, h⟩ ↦ ⟨hcb, ?_⟩⟩
        · refine (or_congr (and_congr_right fun hpc ↦ exists_congr fun t ↦ and_congr_right fun _ ↦
            ⟨fun ⟨lbl, _, h'⟩ ↦ ⟨lbl, h'⟩,
             fun ⟨lbl, hpe, h'⟩ ↦ ⟨lbl, by
               have hpm : ZFSet.pair t lbl ∈ V := hpe ▸ hVtr hCm hpc
               exact hVtr (hVtr hpm (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
                 (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)), hpe, h'⟩⟩)
            (or_congr
              (exists_congr fun t ↦ and_congr_right fun ht ↦ and_congr_right fun _ ↦
                or_congr_right (exists_congr fun m ↦ and_congr_right fun hm ↦
                  ⟨fun ⟨_, _, rfl, _, _, rfl, hp⟩ ↦ hp,
                   fun hp ↦ ⟨_, hsnM ht hm, rfl, _, htmM m, rfl, hp⟩⟩))
              (exists_congr fun t ↦ and_congr_right fun ht ↦ and_congr_right fun _ ↦
                or_congr_right (or_congr
                  ⟨fun ⟨_, _, rfl, hp⟩ ↦ hp,
                   fun hp ↦ ⟨_, hsnM ht (zfNat_mem_omega 0), rfl, hp⟩⟩
                  (exists_congr fun m ↦ and_congr_right fun hm ↦
                    ⟨fun ⟨_, _, rfl, _, _, rfl, _, _, rfl, hp⟩ ↦ hp,
                     fun hp ↦
                       have hs1 := hsnM ht (zfNat_mem_omega 0)
                       ⟨_, hs1, rfl, _, insert_mem (pair_mem (dom_mem hs1)
                         (hVtr omega_mem hm)) hs1, rfl, _, htmM m, rfl, hp⟩⟩))))).mp h
        · refine (or_congr (and_congr_right fun hpc ↦ exists_congr fun t ↦ and_congr_right fun _ ↦
            ⟨fun ⟨lbl, _, h'⟩ ↦ ⟨lbl, h'⟩,
             fun ⟨lbl, hpe, h'⟩ ↦ ⟨lbl, by
               have hpm : ZFSet.pair t lbl ∈ V := hpe ▸ hVtr hCm hpc
               exact hVtr (hVtr hpm (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
                 (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)), hpe, h'⟩⟩)
            (or_congr
              (exists_congr fun t ↦ and_congr_right fun ht ↦ and_congr_right fun _ ↦
                or_congr_right (exists_congr fun m ↦ and_congr_right fun hm ↦
                  ⟨fun ⟨_, _, rfl, _, _, rfl, hp⟩ ↦ hp,
                   fun hp ↦ ⟨_, hsnM ht hm, rfl, _, htmM m, rfl, hp⟩⟩))
              (exists_congr fun t ↦ and_congr_right fun ht ↦ and_congr_right fun _ ↦
                or_congr_right (or_congr
                  ⟨fun ⟨_, _, rfl, hp⟩ ↦ hp,
                   fun hp ↦ ⟨_, hsnM ht (zfNat_mem_omega 0), rfl, hp⟩⟩
                  (exists_congr fun m ↦ and_congr_right fun hm ↦
                    ⟨fun ⟨_, _, rfl, _, _, rfl, _, _, rfl, hp⟩ ↦ hp,
                     fun hp ↦
                       have hs1 := hsnM ht (zfNat_mem_omega 0)
                       ⟨_, hs1, rfl, _, insert_mem (pair_mem (dom_mem hs1)
                         (hVtr omega_mem hm)) hs1, rfl, _, htmM m, rfl, hp⟩⟩))))).mpr h
  have hd : Definable2 V fun y Cs ↦ ∀ p ∈ V, p ∈ Cs ↔ p ∈ codeBase (zfNat n) ∧
      p ∈ sliceRightCodeFin n k Dr y C := by zfdef [hmem_d]
  exact hd.of_iff fun ρ hρ ↦ by
    obtain ⟨φm, σm, hσm, hφm⟩ := hmem_d
    have hmd1 : Definable1 V fun p ↦ p ∈ codeBase (zfNat n) ∧
        p ∈ sliceRightCodeFin n k Dr (ρ 0) C :=
      ⟨φm.reindex (fun m ↦ if m % 2 = 0 then (if m = 0 then 1 else m - 2) else m + 2),
        envCons (ρ 0) σm,
        fun | 0 => hρ 0 | n + 1 => hσm n, fun τ hτ ↦ by
          rw [realize_reindex]
          have hcmp : interleave τ (envCons (ρ 0) σm) ∘
              (fun m ↦ if m % 2 = 0 then (if m = 0 then 1 else m - 2) else m + 2) =
              interleave (envCons (ρ 0) τ) σm := funext fun i ↦ by
            by_cases hp : i % 2 = 0
            · have hi : i = 2 * (i / 2) := by omega
              rw [Function.comp_apply, hi, interleave_even]
              rw [ite_eq_left (by omega : (2 * (i / 2)) % 2 = 0)]
              cases hj : i / 2 with
              | zero =>
                simp only [mul_zero, ↓reduceIte, envCons]
                rw [show (1 : ℕ) = 2 * 0 + 1 from rfl, interleave_odd]; rfl
              | succ j =>
                rw [ite_eq_right (by omega), show 2 * (j + 1) - 2 = 2 * j by omega,
                  interleave_even]
                rfl
            · have hi : i = 2 * (i / 2) + 1 := by omega
              rw [Function.comp_apply, hi, ite_eq_right (by omega : ¬ (2 * (i / 2) + 1) % 2 = 0),
                show 2 * (i / 2) + 1 + 2 = 2 * (i / 2 + 1) + 1 by omega,
                interleave_odd, interleave_odd]
              rfl
          rw [hcmp]
          exact hφm (envCons (ρ 0) τ) (fun | 0 => hρ 0 | n + 1 => hτ n)⟩
    have hsm : sliceRightCodeFin n k Dr (ρ 0) C ∈ V := by
      have hEq : sliceRightCodeFin n k Dr (ρ 0) C =
          ZFSet.sep (fun p ↦ p ∈ codeBase (zfNat n) ∧ p ∈ sliceRightCodeFin n k Dr (ρ 0) C)
            (codeBase (zfNat n)) := ZFSet.ext fun p ↦ by
        rw [ZFSet.mem_sep]
        have hsub_p : p ∈ sliceRightCodeFin n k Dr (ρ 0) C → p ∈ codeBase (zfNat n) := fun hp ↦ by
          unfold sliceRightCodeFin at hp; exact ZFSet.sep_subset hp
        exact ⟨fun hp ↦ ⟨hsub_p hp, hsub_p hp, hp⟩, fun ⟨_, _, hp⟩ ↦ hp⟩
      rw [hEq]; exact sep_mem_of_definable hmd1 hcb_m
    have hsub_p : ∀ p, p ∈ sliceRightCodeFin n k Dr (ρ 0) C → p ∈ codeBase (zfNat n) :=
      fun p hp ↦ by unfold sliceRightCodeFin at hp; exact ZFSet.sep_subset hp
    constructor
    · intro hall; refine ZFSet.ext fun p ↦ ?_
      by_cases hp : p ∈ V
      · exact ⟨fun h ↦ ((hall p hp).mp h).2, fun h ↦ (hall p hp).mpr ⟨hsub_p p h, h⟩⟩
      · exact ⟨fun h ↦ (hp (TransitiveModel.trans (M := V) (hρ 1) h)).elim,
          fun h ↦ (hp (TransitiveModel.trans (M := V) hsm h)).elim⟩
    · intro hEq p _; rw [hEq]; exact ⟨fun h ↦ ⟨hsub_p p h, h⟩, And.right⟩

/-! ### 4. Step 2: `code_pos_mem_quotient_pos_of_zero` and `code_nonpos_false_pos_of_zero` -/

/-- Helper: `c.X ⊆ cantorRealsIn W` whenever `s.middle.carrier ⊆ W`. -/
private theorem X_sub_cantor_of_mid {W : Set ZFSet.{u}} [TransitiveModel W]
    (hMW : s.middle.carrier ⊆ W) : c.X ⊆ cantorRealsIn W := fun z hz ↦ by
  obtain ⟨hzm, hzf⟩ := mem_cantorRealsIn.mp ((baseTowerLift s c).X_sub_cantor hz)
  exact mem_cantorRealsIn.mpr ⟨hMW hzm, hzf⟩

/-- Helper: `pairInterCode` on Cantor space evaluates to the intersection of the
`c.X`-traces on `c.X^m`. -/
private theorem evalCodeOn_pairInterCode_and {V W : Set ZFSet.{u}}
    [TransitiveModel V] [TransitiveModel W] (hVW : V ⊆ W)
    {m : ℕ} {C₁ C₂ A₁ A₂ z : ZFSet.{u}}
    (h1 : C₁ ∈ V) (h2 : C₂ ∈ V)
    (he₁ : HasEval V (cantorRealsIn V) (zfNat m) C₁ A₁)
    (he₂ : HasEval V (cantorRealsIn V) (zfNat m) C₂ A₂) :
    evalCodeOn W m (pairInterCode V m C₁ C₂) z ↔ evalCodeOn W m C₁ z ∧ evalCodeOn W m C₂ z :=
  evalCodeOn_pairInterCode_sub hVW m h1 h2 he₁ he₂

/-- Helper: cast `projImage (roPoset P₀) (roProjGraph (S.emb 0 m)) G = G₀` along `m = 0 + m`. -/
private theorem projImage_zero_cast (S : RemapStageData s c P_tag δ) (m : ℕ)
    {G₀ G₁ : Set ZFSet.{u}}
    (h : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 m)) G₁ = G₀) :
    projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 (0 + m))) G₁ = G₀ := by
  have aux : ∀ r (_ : r = m),
      projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 r)) G₁ = G₀ := by
    rintro _ rfl; exact h
  exact aux (0 + m) (Nat.zero_add m)

/-- Helper: cast `G₁` generic on `roPoset (S.iters m).poset` along `m = 0 + m`. -/
private theorem isGeneric_zero_cast (S : RemapStageData s c P_tag δ) (m : ℕ)
    {G₁ : Set ZFSet.{u}} (h : IsGeneric (roPoset (S.iters m).poset) G₁) :
    IsGeneric (roPoset (S.iters (0 + m)).poset) G₁ := by
  have aux : ∀ r (_ : r = m), IsGeneric (roPoset (S.iters r).poset) G₁ := by
    rintro _ rfl; exact h
  exact aux (0 + m) (Nat.zero_add m)

set_option linter.longDeclaration false in
/-- Close `TowerRO.code_pos_mem_quotient` for ALL `n > 0, k > 0` from:
- `read_tab` (e.g. `read_tab_limit_cf_omega`),
- `code_pos_mem_quotient` at `n = 0`,
- `code_nonpos_false` at `n = 0`.
Uses `exists_joint_code_of_read_table` and `exists_sliceRightCode` (ZERO
`HasPosExt` needed!). -/
theorem code_pos_mem_quotient_pos_of_zero (S : RemapStageData s c P_tag δ)
    (hread_tab : ∀ (n : ℕ), 0 < n → ∀ (G₀ : Set ZFSet.{u})
      (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀),
      ∃ f_read ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
        ZFSet.IsFunc (roPoset (S.iters n).poset).P
          (powersetIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
            (codeBase (zfNat n))) f_read ∧
        (∀ q ∈ (roPoset (S.iters n).poset).P,
          ∃ B ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
            HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
              (cantorRealsIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
              (zfNat n) (apply f_read q) B) ∧
        ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (roPoset (S.iters n).poset) G),
          projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) G = G₀ →
          ∀ q ∈ (roPoset (S.iters n).poset).P, q ∈ G ↔
            evalCodeOn (s.middle.extend (roPoset (S.iters n).poset) hG).carrier n
              (apply f_read q) (val G (iterZName S n)))
    (hnp_zero : ∀ (m : ℕ) (G₀ : Set ZFSet.{u})
      (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀) (C B : ZFSet.{u}),
      C ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier →
      HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X (zfNat m) C B →
      ¬ Positive (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X (zfNat m) B →
      ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric (roPoset (S.iters (0 + m)).poset) G₁),
        projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 m)) G₁ = G₀ →
        ¬ evalCodeOn (s.middle.extend (roPoset (S.iters (0 + m)).poset) hG₁).carrier m C
          (dropFirst 0 m (val G₁ (iterZName S (0 + m)))))
    (hpq_zero : ∀ (m : ℕ) (G₀ : Set ZFSet.{u})
      (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀) (C B : ZFSet.{u}),
      C ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier →
      HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X (zfNat m) C B →
      Positive (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X (zfNat m) B →
      ∃ r ∈ quotientCarrier (roPoset (S.iters 0).poset) (roPoset (S.iters (0 + m)).poset)
          (roProjGraph (S.emb 0 m)) G₀,
        ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric (roPoset (S.iters (0 + m)).poset) G₁),
          r ∈ G₁ →
          projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 m)) G₁ = G₀ →
          evalCodeOn (s.middle.extend (roPoset (S.iters (0 + m)).poset) hG₁).carrier m C
            (dropFirst 0 m (val G₁ (iterZName S (0 + m)))))
    {n k : ℕ} (hn : 0 < n) (hk : 0 < k)
    {G_n : Set ZFSet.{u}} (hGn : IsGeneric (roPoset (S.iters n).poset) G_n)
    {C B : ZFSet.{u}}
    (hCm : C ∈ (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier)
    (hEv : HasEval (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier
      c.X (zfNat k) C B)
    (hpos : Positive (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier
      c.X (zfNat k) B) :
    ∃ r ∈ quotientCarrier (roPoset (S.iters n).poset) (roPoset (S.iters (n + k)).poset)
        (roProjGraph (S.emb n k)) G_n,
      ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁),
        r ∈ G₁ →
        projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G_n →
        evalCodeOn (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier k C
          (dropFirst n k (val G₁ (iterZName S (n + k)))) := by
  let R₀ := roPoset (S.iters 0).poset
  let Rₙ := roPoset (S.iters n).poset
  let Rₙₖ := roPoset (S.iters (n + k)).poset
  have hπ0n : HasProjection (roPoset (S.iters 0).poset) (roPoset (S.iters n).poset)
      (roProjGraph (S.emb 0 n)) := by
    simpa only [Nat.zero_add] using hasProjection_roProj (S.emb 0 n)
  have hπnk := hasProjection_roProj (S.emb n k)
  have hπ0nk : HasProjection (roPoset (S.iters 0).poset) (roPoset (S.iters (n + k)).poset)
      (roProjGraph (S.emb 0 (n + k))) := by
    simpa only [Nat.zero_add] using hasProjection_roProj (S.emb 0 (n + k))
  let G₀ := projImage R₀ (roProjGraph (S.emb 0 n)) G_n
  have hG₀ : IsGeneric R₀ G₀ := projImage_generic hπ0n hGn
  let W₀ := (s.middle.extend R₀ hG₀).carrier
  let Wₙ := (s.middle.extend Rₙ hGn).carrier
  have hMW₀ : s.middle.carrier ⊆ W₀ := subset_genericExtension R₀ hG₀.one_mem
  have hMWₙ : s.middle.carrier ⊆ Wₙ := subset_genericExtension Rₙ hGn.one_mem
  have hW₀Wₙ : W₀ ⊆ Wₙ := projImage_ext_sub hπ0n hGn
  have hXM : c.X ∈ s.middle.carrier := s.ground_sub c.mem_X
  have hX₀ : c.X ∈ W₀ := hMW₀ hXM
  have hXₙ : c.X ∈ Wₙ := hMWₙ hXM
  have hXsub₀ : c.X ⊆ cantorRealsIn W₀ := X_sub_cantor_of_mid hMW₀
  have hXsubₙ : c.X ⊆ cantorRealsIn Wₙ := X_sub_cantor_of_mid hMWₙ
  -- Step 1: Reading table `f_read ∈ W₀` and joint code `C_joint ∈ W₀`.
  obtain ⟨f_read, hf_m, hf_fn, hf_ev, hf_read⟩ := hread_tab n hn G₀ hG₀
  obtain ⟨Bc, _, hEc, hBinter⟩ := hasEval_lift_to_cantor hXₙ hXsubₙ hCm hEv
  let Fₙ := roPreFilter (S.iters n).poset G_n
  obtain ⟨hFn, hFnro, hCEₙ⟩ := roPreFilter_generic hGn
  have hW₀Wfn : W₀ ⊆ (s.middle.extend (S.iters n).poset hFn).carrier := hCEₙ.symm ▸ hW₀Wₙ
  have hzₙ_W : val G_n (iterZName S n) ∈
      tuples (s.middle.extend (S.iters n).poset hFn).carrier
        (cantorRealsIn (s.middle.extend (S.iters n).poset hFn).carrier) (zfNat n) := by
    have := iterZName_mem_tuples S n hGn
    exact (show ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
      V₁ = V₂ → ∀ z, z ∈ tuples V₁ (cantorRealsIn V₁) (zfNat n) →
        z ∈ tuples V₂ (cantorRealsIn V₂) (zfNat n) from
      by rintro _ _ _ _ rfl _ h; exact h) hCEₙ.symm _ this
  obtain ⟨C_joint, hCJm, hCJs, ⟨BJ, hBJm, hEJ⟩, hJ_iff⟩ :=
    exists_joint_code_of_read_table (ro_ccc (S.cccs n)) hMW₀ hn hk hGn hW₀Wₙ
      hf_m hf_fn hf_ev (hf_read G_n hGn rfl) (iterZName_mem_tuples S n hGn) hCm hEc
  -- Step 2: Define `Q_good` (conditions in `quotientPoset R₀ Rₙₖ G₀` forcing `C_joint(z_{n+k})`).
  let QPₙ := quotientPoset R₀ Rₙ (roProjGraph (S.emb 0 n)) hπ0n hG₀
  let QPₙₖ := quotientPoset R₀ Rₙₖ (roProjGraph (S.emb 0 (n + k))) hπ0nk hG₀
  let τ_z := restrictNameL QPₙₖ.P (iterZName S (n + k))
  let envEval (C' : ZFSet.{u}) : ℕ → ZFSet.{u} :=
    fun i ↦ if i < 7 then
      envCons (check QPₙₖ.one C') (envCons (check QPₙₖ.one (zfNat (n + k))) (envCons τ_z
        (envCons (check QPₙₖ.one (zfNat 0)) (envCons (check QPₙₖ.one (zfNat 1))
          (envCons (check QPₙₖ.one (zfNat 2))
            (fun _ ↦ check QPₙₖ.one ZFSet.omega.{u})))))) i
    else ∅
  have hτ_z_m : τ_z ∈ W₀ :=
    restrictNameL_mem QPₙₖ.P_mem (hMW₀ (iterZName_isName S (n + k)).mem)
  have hτ_z_N : IsName QPₙₖ.P τ_z := restrictNameL_isName
  have hρ_ev_M : ∀ i, envEval C_joint i ∈ W₀ := fun
    | 0 => check_mem QPₙₖ.one_mem hCJm
    | 1 => check_mem QPₙₖ.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega (n + k)))
    | 2 => hτ_z_m
    | 3 => check_mem QPₙₖ.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))
    | 4 => check_mem QPₙₖ.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))
    | 5 => check_mem QPₙₖ.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))
    | 6 => check_mem QPₙₖ.one_mem omega_mem
    | _ + 7 => empty_mem _
  have hρ_ev_N : ∀ i, IsName QPₙₖ.P (envEval C_joint i) := fun
    | 0 => isName_check QPₙₖ.one_mem_P C_joint
    | 1 => isName_check QPₙₖ.one_mem_P (zfNat (n + k))
    | 2 => hτ_z_N
    | 3 => isName_check QPₙₖ.one_mem_P (zfNat 0)
    | 4 => isName_check QPₙₖ.one_mem_P (zfNat 1)
    | 5 => isName_check QPₙₖ.one_mem_P (zfNat 2)
    | 6 => isName_check QPₙₖ.one_mem_P ZFSet.omega.{u}
    | _ + 7 => isName_iff.mpr fun _ h ↦ (ZFSet.notMem_empty _ h).elim
  have hforces_iff : ∀ q ∈ QPₙₖ.P,
      Forces QPₙₖ pointwiseEvalZFF q (envEval C_joint) ↔
      ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric Rₙₖ G₁), q ∈ G₁ →
        projImage R₀ (roProjGraph (S.emb 0 (n + k))) G₁ = G₀ →
        evalCodeOn (s.middle.extend Rₙₖ hG₁).carrier (n + k) C_joint
          (val G₁ (iterZName S (n + k))) := by
    intro q hq
    rw [forces_iff_forall_generic (s.middle.extend R₀ hG₀) QPₙₖ pointwiseEvalZFF hq hρ_ev_M hρ_ev_N]
    have htr : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric QPₙₖ K),
        let hKQ := (generic_of_quotientPoset_generic hπ0nk hG₀ hK).choose
        Realize ((s.middle.extend R₀ hG₀).extend QPₙₖ hK).carrier
          pointwiseEvalZFF (val K ∘ envEval C_joint) ↔
        evalCodeOn (s.middle.extend Rₙₖ hKQ).carrier (n + k) C_joint
          (val K (iterZName S (n + k))) := by
      intro K hK
      have hKQ := generic_of_quotientPoset_generic hπ0nk hG₀ hK
      have hCE := hKQ.choose_spec.2
      have hsubK := subset_genericExtension QPₙₖ hK.one_mem
      have hzv : val K τ_z = val K (iterZName S (n + k)) := val_restrictNameL hK.subset
      have hz_m := (show ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
        V₁ = V₂ → ∀ z, z ∈ tuples V₁ (cantorRealsIn V₁) (zfNat (n + k)) →
          z ∈ tuples V₂ (cantorRealsIn V₂) (zfNat (n + k)) from
        by rintro _ _ _ _ rfl _ h; exact h) hCE.symm _ (iterZName_mem_tuples S (n + k) hKQ.choose)
      have hveq : (val K ∘ envEval C_joint) =
          envCons C_joint (envCons (zfNat (n + k)) (envCons (val K (iterZName S (n + k)))
            (envCons (zfNat 0) (envCons (zfNat 1) (envCons (zfNat 2)
              (envCons ZFSet.omega.{u} (fun _ ↦ ∅))))))) := funext fun i ↦ by
        match i with
        | 0 | 1 | 3 | 4 | 5 | 6 => simp [envEval, val_check hK.one_mem]
        | 2 => simp [envEval, hzv]
        | _ + 7 =>
          simp only [envEval]
          exact ZFSet.ext fun z ↦ ⟨fun h ↦ by
            obtain ⟨_, _, h', _, _⟩ := mem_val.mp h; exact (ZFSet.notMem_empty _ h').elim,
            fun h ↦ (ZFSet.notMem_empty z h).elim⟩
      rw [hveq]
      have hreal_iff := realize_pointwiseEvalZFF
        (W := ((s.middle.extend R₀ hG₀).extend QPₙₖ hK).carrier) (hsubK hCJm) hz_m
      rw [hreal_iff]
      obtain ⟨_, _, hEJW⟩ := hasEval_cantor_lift
        (W := ((s.middle.extend R₀ hG₀).extend QPₙₖ hK).carrier) hsubK hCJm hEJ
      exact (evalCodeOn_iff_pointwiseEvalRk hEJW hz_m).symm.trans (evalCodeOn_cast_eq hCE)
    constructor
    · intro hall G₁ hG₁ hqG hpr
      have hKG : IsGeneric QPₙₖ G₁ := by
        obtain ⟨hK, _⟩ := quotient_generic_of_proj hπ0nk hG₁
        have aux : ∀ {H' : Set ZFSet.{u}}, H' = G₀ →
            ∀ (h1g : IsGeneric R₀ H') (h2g : IsGeneric R₀ G₀),
            IsGeneric (quotientPoset R₀ Rₙₖ (roProjGraph (S.emb 0 (n + k))) hπ0nk h1g) G₁ →
            IsGeneric (quotientPoset R₀ Rₙₖ (roProjGraph (S.emb 0 (n + k))) hπ0nk h2g) G₁ := by
          rintro _ rfl _ _; exact id
        exact aux hpr (projImage_generic hπ0nk hG₁) hG₀ hK
      have h := (htr G₁ hKG).mp (hall G₁ hKG hqG)
      exact h
    · intro hall K hK hqK
      have hKQ := generic_of_quotientPoset_generic hπ0nk hG₀ hK
      exact (htr K hK).mpr (hall K hKQ.choose hqK hKQ.choose_spec.1)
  let Q_good := ZFSet.sep (fun q ↦ Forces QPₙₖ pointwiseEvalZFF q (envEval C_joint)) QPₙₖ.P
  have hQg_m : Q_good ∈ W₀ := by
    obtain ⟨ψ, σ, hσM, hψ⟩ := definable_forces QPₙₖ pointwiseEvalZFF
    let τ : ℕ → ZFSet.{u} := fun i ↦
      if i = 0 then ∅
      else if i ≤ 7 then envEval C_joint (i - 1)
      else σ (i - 8)
    have hτM : ∀ i, τ i ∈ W₀ := fun i ↦ by
      dsimp only [τ]; split_ifs with h1 h2
      · exact empty_mem W₀
      · exact hρ_ev_M (i - 1)
      · exact hσM (i - 8)
    let f : ℕ → ℕ := fun m ↦
      if m % 2 = 0 then
        if m / 2 = 0 then 0
        else if m / 2 ≤ 7 then 2 * (m / 2) + 1
        else 2 * 0 + 1
      else 2 * (m / 2 + 8) + 1
    have hdef_q : Definable1 W₀ fun q ↦ Forces QPₙₖ pointwiseEvalZFF q (envEval C_joint) :=
      ⟨ψ.reindex f, τ, hτM, fun ρ hρ ↦ by
        rw [realize_reindex]
        have hcmp : interleave ρ τ ∘ f = interleave (envCons (ρ 0) (envEval C_joint)) σ := by
          funext m
          by_cases hp : m % 2 = 0
          · have hm : m = 2 * (m / 2) := by omega
            have hdiv : 2 * (m / 2) / 2 = m / 2 := by omega
            rw [Function.comp_apply]; dsimp only [f]; rw [ite_eq_left hp, hm, hdiv, interleave_even]
            by_cases h0 : m / 2 = 0
            · rw [ite_eq_left h0, h0]; exact interleave_even ρ τ 0
            · rw [ite_eq_right h0]
              by_cases h7 : m / 2 ≤ 7
              · rw [ite_eq_left h7, interleave_odd]
                dsimp only [τ]; rw [ite_eq_right (by omega), ite_eq_left (by omega)]
                cases hj : m / 2 with
                | zero => exact (h0 hj).elim
                | succ j => simp [envCons]
              · rw [ite_eq_right h7, interleave_odd]
                dsimp only [τ]; rw [ite_eq_left rfl]
                cases hj : m / 2 with
                | zero => exact (h0 hj).elim
                | succ j =>
                  have hj7 : ¬ j < 7 := by omega
                  simp [envCons, envEval, hj7]
          · have hm : m = 2 * (m / 2) + 1 := by omega
            have hdiv : (2 * (m / 2) + 1) / 2 = m / 2 := by omega
            rw [Function.comp_apply]; dsimp only [f]; rw [ite_eq_right hp, hm, hdiv, interleave_odd,
              interleave_odd]
            dsimp only [τ]; rw [ite_eq_right (by omega), ite_eq_right (by omega)]
            congr 1
        rw [hcmp]
        exact hψ (envCons (ρ 0) (envEval C_joint)) fun
          | 0 => hρ 0
          | i + 1 => hρ_ev_M i⟩
    exact sep_mem_of_definable hdef_q QPₙₖ.P_mem
  let Q_proj := ZFSet.sep (fun a ↦ ∃ q ∈ Q_good, apply (roProjGraph (S.emb n k)) q = a) Rₙ.P
  have hQp_m : Q_proj ∈ W₀ := by
    have _ : Q_good ∈ W₀ := hQg_m
    have _ : roProjGraph (S.emb n k) ∈ W₀ := hMW₀ hπnk.mem
    exact sep_mem_of_definable (by zfdef [def_app, app_mem (V := W₀)]) (hMW₀ Rₙ.P_mem)
  let D_kill := ZFSet.sep (fun p ↦ (∃ a ∈ Q_proj, QPₙ.Le p a) ∨
      ∀ a ∈ Q_proj, ¬ QPₙ.Compat p a) QPₙ.P
  have hDk_m : D_kill ∈ W₀ := by
    have _ := hQp_m; have _ := QPₙ.P_mem; have _ := QPₙ.le_mem
    exact sep_mem_of_definable
      (by unfold ForcingPoset.Compat; zfdef [CapturePatterns.le_def QPₙ]) QPₙ.P_mem
  have hDk_d : QPₙ.IsDense D_kill := fun p hp ↦ by
    by_cases hc : ∃ a ∈ Q_proj, QPₙ.Compat p a
    · obtain ⟨a, haQ, w, hw, hwp, hwa⟩ := hc
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inl ⟨a, haQ, hwa⟩⟩, hwp⟩
    · push Not at hc
      exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr hc⟩, QPₙ.le_refl p hp⟩
  have hGn_QP : IsGeneric QPₙ G_n := (quotient_generic_of_proj hπ0n hGn).1
  obtain ⟨p, hpG, hpD⟩ := hGn_QP.meets_dense D_kill hDk_m hDk_d
  rcases (ZFSet.mem_sep.mp hpD).2 with ⟨a, haQ, hpa⟩ | hno
  · -- Case 1: `a ∈ Q_proj` with `a ∈ G_n` gives the exact quotient witness `q`.
    obtain ⟨_, q, hqG, hqa⟩ := ZFSet.mem_sep.mp haQ
    have hqQP : q ∈ QPₙₖ.P := ZFSet.sep_subset hqG
    have hqR : q ∈ Rₙₖ.P := (mem_quotientCarrier (hπ := hπ0nk) hG₀).mp hqQP |>.1
    have haG : a ∈ G_n := hGn.upward hpG (ZFSet.sep_subset haQ) ((quotientPoset_le hG₀).mp hpa).1
    have hq_quot : q ∈ quotientCarrier Rₙ Rₙₖ (roProjGraph (S.emb n k)) G_n :=
      (mem_quotientCarrier (hπ := hπnk) hGn).mpr ⟨hqR, hqa.symm ▸ haG⟩
    refine ⟨q, hq_quot, fun G₁ hG₁ hqG₁ hpr_n ↦ ?_⟩
    have hpr_0 : projImage R₀ (roProjGraph (S.emb 0 (n + k))) G₁ = G₀ := by
      rw [roProjImage_comp S n k hG₁, hpr_n]
    have hev_J := (hforces_iff q hqQP).mp (ZFSet.mem_sep.mp hqG).2 G₁ hG₁ hqG₁ hpr_0
    have hWₙW₁ : Wₙ ⊆ (s.middle.extend Rₙₖ hG₁).carrier :=
      carrier_sub_of_roProj_pos S n k hGn hG₁ hpr_n
    have hz_eq := iterZName_dropLast S n k hG₁
    rw [hpr_n] at hz_eq
    have hcd := concat_dropLast_dropFirst_cr (iterZName_mem_tuples S (n + k) hG₁)
    rw [hz_eq] at hcd
    rw [← hcd] at hev_J
    exact (hJ_iff (s.middle.extend Rₙₖ hG₁).carrier hWₙW₁
      (dropFirst n k (val G₁ (iterZName S (n + k))))
      (dropFirst_mem_tuples cantorRealsIn_mem (iterZName_mem_tuples S (n + k) hG₁))).mp hev_J
  · -- Case 2: Derive contradiction from `hpq_zero` and `hnp_zero`.
    exfalso
    have hpR : p ∈ Rₙ.P := (mem_quotientCarrier (hπ := hπ0n) hG₀).mp (hGn_QP.subset hpG) |>.1
    obtain ⟨Bp, -, hEp⟩ := hf_ev p hpR
    have hEp_pad := hasEval_padRight cantorRealsIn_mem k hEp
    have hCp_m : apply f_read p ∈ W₀ :=
      apply_mem hf_m (hMW₀ (TransitiveModel.trans Rₙ.P_mem hpR))
    let C_p := pairInterCode W₀ (n + k) (apply f_read p) C_joint
    have hCp_mem : C_p ∈ W₀ := pairInterCode_mem_bcl hCp_m hCJm
    have hCp_Ec := hasEval_pairInterCode cantorRealsIn_mem hCp_m hCJm hEp_pad hEJ
    have hCp_EX := hasEval_X_of_cantor_pos hX₀ hXsub₀ hCp_Ec
    by_cases hp_pos : Positive W₀ c.X (zfNat (n + k))
        ((ZFSet.sep (fun t ↦ dropLast n t ∈ Bp)
          (tuples W₀ (cantorRealsIn W₀) (zfNat (n + k))) ∩ BJ) ∩
          tuples W₀ c.X (zfNat (n + k)))
    · obtain ⟨q, hqQ', hq_hit⟩ := hpq_zero (n + k) G₀ hG₀ C_p _ hCp_mem hCp_EX hp_pos
      have hqQ : q ∈ quotientCarrier R₀ Rₙₖ (roProjGraph (S.emb 0 (n + k))) G₀ := by
        simpa only [Nat.zero_add] using hqQ'
      obtain ⟨G₁, hG₁, hqG₁, hpr_0⟩ := exists_generic_of_mem_quotient hπ0nk hG₀ hqQ
      have hG₁' := isGeneric_zero_cast S (n + k) hG₁
      have hev_p := hq_hit G₁ hG₁' hqG₁ hpr_0
      have hd0 : dropFirst 0 (n + k) (val G₁ (iterZName S (0 + (n + k)))) =
          val G₁ (iterZName S (n + k)) := by
        simpa [Nat.zero_add] using dropFirst_zero_eq_fls
          (W := (s.middle.extend Rₙₖ hG₁).carrier) cantorRealsIn_mem
          (by simpa [Nat.zero_add] using iterZName_mem_tuples S (n + k) hG₁)
      have hW₀W₁ : W₀ ⊆ (s.middle.extend Rₙₖ hG₁).carrier := fun x hx ↦
        projImage_ext_sub hπ0nk hG₁ (by
          have aux : ∀ {H' : Set ZFSet.{u}}, H' = G₀ →
              ∀ (h1g : IsGeneric R₀ H') (h2g : IsGeneric R₀ G₀),
              (s.middle.extend R₀ h2g).carrier = (s.middle.extend R₀ h1g).carrier := by
            rintro _ rfl _ _; rfl
          exact aux hpr_0 (projImage_generic hπ0nk hG₁) hG₀ ▸ hx)
      have hev_both : evalCodeOn (s.middle.extend Rₙₖ hG₁).carrier (n + k) C_p
          (val G₁ (iterZName S (n + k))) := by
        rw [← hd0]; simpa [Nat.zero_add] using hev_p
      have ⟨hev_fr, hev_J⟩ :=
        (evalCodeOn_pairInterCode_and hW₀W₁ hCp_m hCJm hEp_pad hEJ).mp hev_both
      -- First: `q ∈ Q_good`.
      have hq_in_Qg : q ∈ Q_good := by
        refine ZFSet.mem_sep.mpr ⟨hqQ, (hforces_iff q hqQ).mpr fun G₁' hG₁' hqG₁' hpr' ↦ ?_⟩
        have hev' := hq_hit G₁' (isGeneric_zero_cast S (n + k) hG₁') hqG₁' hpr'
        have hd0' : dropFirst 0 (n + k) (val G₁' (iterZName S (0 + (n + k)))) =
            val G₁' (iterZName S (n + k)) := by
          simpa [Nat.zero_add] using dropFirst_zero_eq_fls
            (W := (s.middle.extend Rₙₖ hG₁').carrier) cantorRealsIn_mem
            (by simpa [Nat.zero_add] using iterZName_mem_tuples S (n + k) hG₁')
        have hW₀W₁' : W₀ ⊆ (s.middle.extend Rₙₖ hG₁').carrier := fun x hx ↦
          projImage_ext_sub hπ0nk hG₁' (by
            have aux : ∀ {H' : Set ZFSet.{u}}, H' = G₀ →
                ∀ (h1g : IsGeneric R₀ H') (h2g : IsGeneric R₀ G₀),
                (s.middle.extend R₀ h2g).carrier = (s.middle.extend R₀ h1g).carrier := by
              rintro _ rfl _ _; rfl
            exact aux hpr' (projImage_generic hπ0nk hG₁') hG₀ ▸ hx)
        exact ((evalCodeOn_pairInterCode_and hW₀W₁' hCp_m hCJm hEp_pad hEJ).mp
          (by rw [← hd0']; simpa [Nat.zero_add] using hev')).2
      -- Second: `p ∈ projImage Rₙ G₁`, so `p` and `proj_n(q)` are compatible in `QPₙ`.
      let G_n' := projImage Rₙ (roProjGraph (S.emb n k)) G₁
      have hGn' : IsGeneric Rₙ G_n' := projImage_generic hπnk hG₁
      have hpr_n' : projImage R₀ (roProjGraph (S.emb 0 n)) G_n' = G₀ := by
        rw [← roProjImage_comp S n k hG₁, hpr_0]
      have hW₀Wn' : W₀ ⊆ (s.middle.extend Rₙ hGn').carrier := fun x hx ↦
        projImage_ext_sub hπ0n hGn' (by
          have aux : ∀ {H' : Set ZFSet.{u}}, H' = G₀ →
              ∀ (h1g : IsGeneric R₀ H') (h2g : IsGeneric R₀ G₀),
              (s.middle.extend R₀ h2g).carrier = (s.middle.extend R₀ h1g).carrier := by
            rintro _ rfl _ _; rfl
          exact aux hpr_n' (projImage_generic hπ0n hGn') hG₀ ▸ hx)
      have hWn'W₁ : (s.middle.extend Rₙ hGn').carrier ⊆ (s.middle.extend Rₙₖ hG₁).carrier :=
        projImage_ext_sub hπnk hG₁
      have hz_eq' := iterZName_dropLast S n k hG₁
      obtain ⟨_, _, hEpW₁⟩ := hasEval_cantor_lift hW₀W₁ hCp_m hEp
      have hev_fr_n : evalCodeOn (s.middle.extend Rₙ hGn').carrier n (apply f_read p)
          (val G_n' (iterZName S n)) := by
        have h1 := (evalCodeOn_padRight k hEpW₁ (iterZName_mem_tuples S (n + k) hG₁)).mp hev_fr
        rw [hz_eq'] at h1
        obtain ⟨_, _, hEpWn'⟩ := hasEval_cantor_lift hW₀Wn' hCp_m hEp
        exact (evalCodeOn_abs hWn'W₁ (iterZName_mem_tuples S n hGn')
          ⟨_, hasEval_mem_val hEpWn', hEpWn'⟩ ⟨_, hasEval_mem_val hEpW₁, hEpW₁⟩).mpr h1
      have hp_Gn' : p ∈ G_n' := (hf_read G_n' hGn' hpr_n' p hpR).mpr hev_fr_n
      have ha_Gn' : apply (roProjGraph (S.emb n k)) q ∈ G_n' :=
        ⟨apply_mem_codomain hπnk.func ((mem_quotientCarrier (hπ := hπ0nk) hG₀).mp hqQ).1,
         q, hqG₁, Rₙ.le_refl _ (apply_mem_codomain hπnk.func
           ((mem_quotientCarrier (hπ := hπ0nk) hG₀).mp hqQ).1)⟩
      have ha_Qp : apply (roProjGraph (S.emb n k)) q ∈ Q_proj :=
        ZFSet.mem_sep.mpr ⟨apply_mem_codomain hπnk.func
          ((mem_quotientCarrier (hπ := hπ0nk) hG₀).mp hqQ).1, q, hq_in_Qg, rfl⟩
      obtain ⟨w, hwG', hwp, hwa⟩ := hGn'.directed hp_Gn' ha_Gn'
      have hwQP : w ∈ QPₙ.P := (mem_quotientCarrier (hπ := hπ0n) hG₀).mpr
        ⟨hGn'.subset hwG', by
          have : apply (roProjGraph (S.emb 0 n)) w ∈ G_n' → True := fun _ ↦ trivial
          have hw_proj : apply (roProjGraph (S.emb 0 n)) w ∈ G₀ := by
            rw [← hpr_n']
            exact ⟨apply_mem_codomain hπ0n.func (hGn'.subset hwG'), w, hwG',
              R₀.le_refl _ (apply_mem_codomain hπ0n.func (hGn'.subset hwG'))⟩
          exact hw_proj⟩
      exact hno _ ha_Qp ⟨w, hwQP,
        (quotientPoset_le hG₀).mpr ⟨hwp, hwQP, hGn_QP.subset hpG⟩,
        (quotientPoset_le hG₀).mpr ⟨hwa, hwQP,
          (mem_quotientCarrier (hπ := hπ0n) hG₀).mpr
            ⟨apply_mem_codomain hπnk.func ((mem_quotientCarrier (hπ := hπ0nk) hG₀).mp hqQ).1,
             by rw [← hpr_n']; exact ⟨apply_mem_codomain hπ0n.func
               (apply_mem_codomain hπnk.func ((mem_quotientCarrier (hπ := hπ0nk) hG₀).mp hqQ).1),
               apply (roProjGraph (S.emb n k)) q, ha_Gn',
               R₀.le_refl _ (apply_mem_codomain hπ0n.func
                 (apply_mem_codomain hπnk.func
                   ((mem_quotientCarrier (hπ := hπ0nk) hG₀).mp hqQ).1))⟩⟩⟩⟩
    · -- Non-positive case: pull a witness `y ∈ B` avoiding `E₀` back to `W₀` and apply `hnp_zero`!
      obtain ⟨E₀, hE₀m, hE₀X, hE₀c, hmiss⟩ :
          ∃ E₀ ∈ W₀, E₀ ⊆ c.X ∧ IsCountableIn W₀ E₀ ∧
            ∀ u ∈ tuples W₀ c.X (zfNat (n + k)), Distinct (zfNat (n + k)) u →
              CaptureVertices.Avoids (zfNat (n + k)) u E₀ →
              u ∉ (ZFSet.sep (fun t ↦ dropLast n t ∈ Bp)
                (tuples W₀ (cantorRealsIn W₀) (zfNat (n + k))) ∩ BJ) := by
        by_contra hno'; push Not at hno'
        exact hp_pos fun E₀ hE₀m hE₀X hE₀c ↦ by
          obtain ⟨u, hu, hd, ha, hmem⟩ := hno' E₀ hE₀m hE₀X hE₀c
          exact ⟨u, hu, hd, ha, ZFSet.mem_inter.mpr ⟨hmem, hu⟩⟩
      obtain ⟨y, hy, hyd, hya, hyB⟩ := hpos E₀ (hW₀Wₙ hE₀m) hE₀X
        (let ⟨f, hfm, hf⟩ := hE₀c; ⟨f, hW₀Wₙ hfm, hf⟩)
      have hy_W₀ : y ∈ tuples W₀ c.X (zfNat k) := by
        have h1 : tuples Wₙ c.X (zfNat k) = tuples s.middle.carrier c.X (zfNat k) :=
          CaptureEvents.tuples_ext hMWₙ hXM (zfNat_mem_omega k)
        have h2 : tuples W₀ c.X (zfNat k) = tuples s.middle.carrier c.X (zfNat k) :=
          CaptureEvents.tuples_ext hMW₀ hXM (zfNat_mem_omega k)
        exact h2.symm ▸ (h1 ▸ hy)
      have hy_cr₀ : y ∈ tuples W₀ (cantorRealsIn W₀) (zfNat k) :=
        tuples_sub_cantor hX₀ hXsub₀ _ (zfNat_mem_omega k) hy_W₀
      obtain ⟨Cs, hCsm, _, As, _, hAs_ev, hCs_iff⟩ :=
        exists_sliceRightCode hn hCJm hEJ hy_cr₀
      let C_py := pairInterCode W₀ n (apply f_read p) Cs
      have hCpy_m : C_py ∈ W₀ := pairInterCode_mem_bcl hCp_m hCsm
      have hCpy_Ec := hasEval_pairInterCode cantorRealsIn_mem hCp_m hCsm hEp hAs_ev
      have hCpy_EX := hasEval_X_of_cantor_pos hX₀ hXsub₀ hCpy_Ec
      have hnp_py : ¬ Positive W₀ c.X (zfNat n) ((Bp ∩ As) ∩ tuples W₀ c.X (zfNat n)) := by
        intro hpos_py
        let ranY := ZFSet.sep (fun z ↦ ∃ j ∈ zfNat k, apply y j = z) c.X
        have hranY_m : ranY ∈ W₀ := by
          have _ : y ∈ W₀ := TransitiveModel.trans
            (tuples_mem _ hX₀ _ (TransitiveModel.trans omega_mem (zfNat_mem_omega k))) hy_W₀
          have _ : zfNat.{u} k ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
          exact sep_mem_of_definable (by zfdef [def_app, app_mem (V := W₀)]) hX₀
        have hranY_c : IsCountableIn W₀ ranY := by
          let f := ZFSet.pairSep (fun z j ↦ j ∈ zfNat k ∧ apply y j = z) ranY ZFSet.omega.{u}
          have hy_W₀_m : y ∈ W₀ := TransitiveModel.trans
            (tuples_mem _ hX₀ _ (TransitiveModel.trans omega_mem (zfNat_mem_omega k))) hy_W₀
          have hfm : f ∈ W₀ := by
            have _ := hy_W₀_m
            have _ : zfNat.{u} k ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
            exact pairSep_mem (by zfdef [def_app, app_mem (V := W₀)]) hranY_m omega_mem
          exact ⟨f, hfm, ⟨Filling.pairSep_subset, fun z hz ↦ by
            obtain ⟨_, j, hj, heq⟩ := ZFSet.mem_sep.mp hz
            refine ⟨j, Filling.pair_mem_pairSep.mpr ⟨hz,
              isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hj, hj, heq⟩, fun j' hj' ↦ ?_⟩
            have h' := (Filling.pair_mem_pairSep.mp hj').2.2
            exact hyd j' h'.1 j hj (h'.2.trans heq.symm)⟩,
            fun z₁ _ z₂ _ j _ h1 h2 ↦
              (Filling.pair_mem_pairSep.mp h1).2.2.2.symm.trans
                (Filling.pair_mem_pairSep.mp h2).2.2.2⟩
        let E₁ := E₀ ∪ ranY
        have hE₁m : E₁ ∈ W₀ := union_mem hE₀m hranY_m
        have hE₁X : E₁ ⊆ c.X := fun z hz ↦
          (ZFSet.mem_union.mp hz).elim (hE₀X ·) (ZFSet.sep_subset ·)
        have hE₁c : IsCountableIn W₀ E₁ := isCountableIn_union hE₀m hranY_m hE₀c hranY_c
        obtain ⟨x, hx, hxd, hxa, hx_in⟩ := hpos_py E₁ hE₁m hE₁X hE₁c
        have hx_cr₀ := tuples_sub_cantor hX₀ hXsub₀ _ (zfNat_mem_omega n) hx
        have hxy_t := concatTuple_mem_tuples hX₀ hx hy_W₀
        have hxy_d : Distinct (zfNat (n + k)) (concatTuple n k x y) := by
          intro i hi j hj hij
          obtain ⟨i', rfl⟩ := index_cases hi; obtain ⟨j', rfl⟩ := index_cases hj
          by_cases h1 : i'.val < n <;> by_cases h2 : j'.val < n
          · rw [apply_concatTuple_lt' h1, apply_concatTuple_lt' h2] at hij
            exact hxd _ (index_mem ⟨i'.val, h1⟩) _ (index_mem ⟨j'.val, h2⟩) hij
          · rw [apply_concatTuple_lt' h1, show j'.val = n + (j'.val - n) by omega,
                apply_concatTuple_add' (by omega : j'.val - n < k)] at hij
            exact (hxa _ (index_mem ⟨i'.val, h1⟩) (ZFSet.mem_union.mpr (.inr
              (ZFSet.mem_sep.mpr ⟨apply_mem_codomain ((mem_tuples hX₀ (zfNat_mem_omega n)).mp hx)
                (index_mem ⟨i'.val, h1⟩), _, index_mem ⟨j'.val - n, by omega⟩, hij.symm⟩)))).elim
          · rw [show i'.val = n + (i'.val - n) by omega,
                apply_concatTuple_add' (by omega : i'.val - n < k),
                apply_concatTuple_lt' h2] at hij
            exact (hxa _ (index_mem ⟨j'.val, h2⟩) (ZFSet.mem_union.mpr (.inr
              (ZFSet.mem_sep.mpr ⟨apply_mem_codomain ((mem_tuples hX₀ (zfNat_mem_omega n)).mp hx)
                (index_mem ⟨j'.val, h2⟩), _, index_mem ⟨i'.val - n, by omega⟩, hij⟩)))).elim
          · rw [show i'.val = n + (i'.val - n) by omega,
                show j'.val = n + (j'.val - n) by omega,
                apply_concatTuple_add' (by omega : i'.val - n < k),
                apply_concatTuple_add' (by omega : j'.val - n < k)] at hij
            have he := hyd _ (index_mem ⟨i'.val - n, by omega⟩) _
              (index_mem ⟨j'.val - n, by omega⟩) hij
            exact congrArg zfNat (by have := zfNat_injective he; dsimp only at this; omega)
        have hxy_a : CaptureVertices.Avoids (zfNat (n + k)) (concatTuple n k x y) E₀ := by
          intro i hi; obtain ⟨i', rfl⟩ := index_cases hi
          by_cases h1 : i'.val < n
          · rw [apply_concatTuple_lt' h1]
            exact fun hm ↦ hxa _ (index_mem ⟨i'.val, h1⟩) (ZFSet.mem_union.mpr (.inl hm))
          · rw [show i'.val = n + (i'.val - n) by omega,
                apply_concatTuple_add' (by omega : i'.val - n < k)]
            exact hya _ (index_mem ⟨i'.val - n, by omega⟩)
        have ⟨hxBp, hxAs⟩ := ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hx_in).1
        have hxy_J : concatTuple n k x y ∈ BJ :=
          (evalCodeOn_iff_of_hasEval hEJ).mp
            ((hCs_iff W₀ (fun _ h ↦ h) x hx_cr₀).mp ((evalCodeOn_iff_of_hasEval hAs_ev).mpr hxAs))
        exact hmiss _ hxy_t hxy_d hxy_a (ZFSet.mem_inter.mpr
          ⟨ZFSet.mem_sep.mpr ⟨concatTuple_mem_cantor hx_cr₀ hy_cr₀,
            (drop_concat_cr hx_cr₀ hy_cr₀).1.symm ▸ hxBp⟩, hxy_J⟩)
      have hfail := hnp_zero n G₀ hG₀ C_py _ hCpy_m hCpy_EX hnp_py G_n
        (isGeneric_zero_cast S n hGn) rfl
      have hd0 : dropFirst 0 n (val G_n (iterZName S (0 + n))) = val G_n (iterZName S n) := by
        simpa [Nat.zero_add] using dropFirst_zero_eq_fls (W := Wₙ) cantorRealsIn_mem
          (by simpa [Nat.zero_add] using iterZName_mem_tuples S n hGn)
      have hfail' : ¬ evalCodeOn Wₙ n C_py (val G_n (iterZName S n)) := by
        have hCEz : (s.middle.extend (roPoset (S.iters (0 + n)).poset)
            (isGeneric_zero_cast S n hGn)).carrier = Wₙ := by
          have aux : ∀ {a b : ℕ} (hab : a = b) (H : Set ZFSet.{u})
              (h1 : IsGeneric (roPoset (S.iters a).poset) H)
              (h2 : IsGeneric (roPoset (S.iters b).poset) H),
              (s.middle.extend (roPoset (S.iters a).poset) h1).carrier =
                (s.middle.extend (roPoset (S.iters b).poset) h2).carrier := by
            rintro a _ rfl _ _ _; rfl
          exact aux (Nat.zero_add n) G_n (isGeneric_zero_cast S n hGn) hGn
        have h := hfail
        rw [show dropFirst 0 n (val G_n (iterZName S (0 + n))) =
          val G_n (iterZName S n) from hd0] at h
        exact (evalCodeOn_cast_eq hCEz).not.mp h
      apply hfail'
      refine (evalCodeOn_pairInterCode_and hW₀Wₙ hCp_m hCsm hEp hAs_ev).mpr ?_
      refine ⟨(hf_read G_n hGn rfl p hpR).mp (by
          exact hGn.upward hpG hpR (Rₙ.le_refl _ hpR)), ?_⟩
      refine (hCs_iff Wₙ hW₀Wₙ (val G_n (iterZName S n)) (iterZName_mem_tuples S n hGn)).mpr ?_
      have hy_crₙ := cantor_tuples_sub hW₀Wₙ k hy_cr₀
      have hev_Cy : evalCodeOn Wₙ k C y :=
        (evalCodeOn_iff_of_hasEval hEc).mpr (ZFSet.mem_inter.mp (hBinter ▸ hyB)).1
      exact (hJ_iff Wₙ (fun _ h ↦ h) y hy_crₙ).mpr hev_Cy

set_option linter.longDeclaration false in
/-- Close `TowerRO.code_nonpos_false` for ALL `n > 0, k > 0` from:
- `read_tab` (e.g. `read_tab_limit_cf_omega`),
- `HasPosExt` at `W₀`,
- `code_pos_mem_quotient` at `n = 0`,
- `code_nonpos_false` at `n = 0`.
Uses `exists_joint_code_of_read_table`, `exists_sliceRightCode`,
`exists_avoidsRightCode`, and `swapBlocksCode`. -/
theorem code_nonpos_false_pos_of_zero (S : RemapStageData s c P_tag δ)
    (hread_tab : ∀ (n : ℕ), 0 < n → ∀ (G₀ : Set ZFSet.{u})
      (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀),
      ∃ f_read ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
        ZFSet.IsFunc (roPoset (S.iters n).poset).P
          (powersetIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
            (codeBase (zfNat n))) f_read ∧
        (∀ q ∈ (roPoset (S.iters n).poset).P,
          ∃ B ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
            HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
              (cantorRealsIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
              (zfNat n) (apply f_read q) B) ∧
        ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (roPoset (S.iters n).poset) G),
          projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) G = G₀ →
          ∀ q ∈ (roPoset (S.iters n).poset).P, q ∈ G ↔
            evalCodeOn (s.middle.extend (roPoset (S.iters n).poset) hG).carrier n
              (apply f_read q) (val G (iterZName S n)))
    (hpos_ext : ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
      HasPosExt (s.middle.extend (S.iters 0).poset hG₀).carrier c.X)
    (hnp_zero : ∀ (m : ℕ) (G₀ : Set ZFSet.{u})
      (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀) (C B : ZFSet.{u}),
      C ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier →
      HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X (zfNat m) C B →
      ¬ Positive (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X (zfNat m) B →
      ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric (roPoset (S.iters (0 + m)).poset) G₁),
        projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 m)) G₁ = G₀ →
        ¬ evalCodeOn (s.middle.extend (roPoset (S.iters (0 + m)).poset) hG₁).carrier m C
          (dropFirst 0 m (val G₁ (iterZName S (0 + m)))))
    (hpq_zero : ∀ (m : ℕ) (G₀ : Set ZFSet.{u})
      (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀) (C B : ZFSet.{u}),
      C ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier →
      HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X (zfNat m) C B →
      Positive (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X (zfNat m) B →
      ∃ r ∈ quotientCarrier (roPoset (S.iters 0).poset) (roPoset (S.iters (0 + m)).poset)
          (roProjGraph (S.emb 0 m)) G₀,
        ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric (roPoset (S.iters (0 + m)).poset) G₁),
          r ∈ G₁ →
          projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 m)) G₁ = G₀ →
          evalCodeOn (s.middle.extend (roPoset (S.iters (0 + m)).poset) hG₁).carrier m C
            (dropFirst 0 m (val G₁ (iterZName S (0 + m)))))
    {n k : ℕ} (hn : 0 < n) (hk : 0 < k)
    {G_n : Set ZFSet.{u}} (hGn : IsGeneric (roPoset (S.iters n).poset) G_n)
    {C B : ZFSet.{u}}
    (hCm : C ∈ (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier)
    (hEv : HasEval (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier
      c.X (zfNat k) C B)
    (hnp : ¬ Positive (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier
      c.X (zfNat k) B)
    {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁)
    (hproj : projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G_n) :
    ¬ evalCodeOn (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier k C
      (dropFirst n k (val G₁ (iterZName S (n + k)))) := by
  intro hev_bad
  let R₀ := roPoset (S.iters 0).poset
  let Rₙ := roPoset (S.iters n).poset
  let Rₙₖ := roPoset (S.iters (n + k)).poset
  have hπ0n : HasProjection (roPoset (S.iters 0).poset) (roPoset (S.iters n).poset)
      (roProjGraph (S.emb 0 n)) := by
    simpa only [Nat.zero_add] using hasProjection_roProj (S.emb 0 n)
  have hπnk := hasProjection_roProj (S.emb n k)
  let G₀ := projImage R₀ (roProjGraph (S.emb 0 n)) G_n
  have hG₀ : IsGeneric R₀ G₀ := projImage_generic hπ0n hGn
  let F₀ := roPreFilter (S.iters 0).poset G₀
  obtain ⟨hF₀, _, hCE₀⟩ := roPreFilter_generic hG₀
  let Fₙ := roPreFilter (S.iters n).poset G_n
  obtain ⟨hFn, _, hCEₙ⟩ := roPreFilter_generic hGn
  let W₀ := (s.middle.extend R₀ hG₀).carrier
  let Wₙ := (s.middle.extend Rₙ hGn).carrier
  let W₁ := (s.middle.extend Rₙₖ hG₁).carrier
  have hMW₀ : s.middle.carrier ⊆ W₀ := subset_genericExtension R₀ hG₀.one_mem
  have hMWₙ : s.middle.carrier ⊆ Wₙ := subset_genericExtension Rₙ hGn.one_mem
  have hW₀Wₙ : W₀ ⊆ Wₙ := projImage_ext_sub hπ0n hGn
  have hWₙW₁ : Wₙ ⊆ W₁ := carrier_sub_of_roProj_pos S n k hGn hG₁ hproj
  have hW₀W₁ : W₀ ⊆ W₁ := hW₀Wₙ.trans hWₙW₁
  have hXM : c.X ∈ s.middle.carrier := s.ground_sub c.mem_X
  have hX₀ : c.X ∈ W₀ := hMW₀ hXM
  have hXₙ : c.X ∈ Wₙ := hMWₙ hXM
  have hXsub₀ : c.X ⊆ cantorRealsIn W₀ := X_sub_cantor_of_mid hMW₀
  have hXsubₙ : c.X ⊆ cantorRealsIn Wₙ := X_sub_cantor_of_mid hMWₙ
  -- Step 1: Reading table `f_read ∈ W₀` and joint code `C_joint ∈ W₀`.
  obtain ⟨f_read, hf_m, hf_fn, hf_ev, hf_read⟩ := hread_tab n hn G₀ hG₀
  obtain ⟨Bc, _, hEc, hBinter⟩ := hasEval_lift_to_cantor hXₙ hXsubₙ hCm hEv
  have hzₙ_W : val G_n (iterZName S n) ∈
      tuples (s.middle.extend (S.iters n).poset hFn).carrier
        (cantorRealsIn (s.middle.extend (S.iters n).poset hFn).carrier) (zfNat n) := by
    have := iterZName_mem_tuples S n hGn
    exact (show ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
      V₁ = V₂ → ∀ z, z ∈ tuples V₁ (cantorRealsIn V₁) (zfNat n) →
        z ∈ tuples V₂ (cantorRealsIn V₂) (zfNat n) from
      by rintro _ _ _ _ rfl _ h; exact h) hCEₙ.symm _ this
  obtain ⟨C_joint, hCJm, _, ⟨BJ, hBJm, hEJ⟩, hJ_iff⟩ :=
    exists_joint_code_of_read_table (ro_ccc (S.cccs n)) hMW₀ hn hk hGn hW₀Wₙ
      hf_m hf_fn hf_ev (hf_read G_n hGn rfl) (iterZName_mem_tuples S n hGn) hCm hEc
  -- Step 2: Cover the non-positive witness `E₀ ⊆ c.X` by a countable `E₁ ∈ s.middle.carrier ⊆ W₀`.
  obtain ⟨E₀, hE₀m, hE₀X, hE₀c, hmiss⟩ :
      ∃ E₀ ∈ Wₙ, E₀ ⊆ c.X ∧ IsCountableIn Wₙ E₀ ∧
        ∀ y ∈ tuples Wₙ c.X (zfNat k), Distinct (zfNat k) y →
          CaptureVertices.Avoids (zfNat k) y E₀ → y ∉ B := by
    by_contra hno'; push Not at hno'
    exact hnp fun E₀ hE₀m hE₀X hE₀c ↦ hno' E₀ hE₀m hE₀X hE₀c
  obtain ⟨E₁, hE₁M, hE₀E₁, hE₁X, hE₁c⟩ :=
    hasCCC_cover_countable_subset (S.cccs n) hFn hXM (hCEₙ.symm ▸ hE₀m) hE₀X
      (let ⟨f, hfm, hf⟩ := hE₀c; ⟨f, hCEₙ.symm ▸ hfm, hf⟩)
  have hE₁m : E₁ ∈ W₀ := hMW₀ hE₁M
  have hE₁c₀ : IsCountableIn W₀ E₁ := let ⟨f, hfm, hf⟩ := hE₁c; ⟨f, hMW₀ hfm, hf⟩
  have hE₁_cr₀ : E₁ ⊆ cantorRealsIn W₀ := fun z hz ↦ hXsub₀ (hE₁X hz)
  obtain ⟨C_av, hCav_m, _, hCav_ev⟩ := exists_avoidsRightCode n k hn hE₁m hE₁_cr₀ hE₁c₀
  -- Step 3: Build `T := { y ∈ (X \ E₁)^k | Distinct y }` in `W₀`, and pick `p ∈ G_n`
  -- forcing `∀ y ∈ T, ¬ evalCodeOn Wₙ (n+k) C_joint (concatTuple n k zₙ y)`.
  let T := ZFSet.sep (fun y ↦ Distinct (zfNat k) y ∧ CaptureVertices.Avoids (zfNat k) y E₁)
    (tuples W₀ c.X (zfNat k))
  have hTm : T ∈ W₀ := by
    have _ : E₁ ∈ W₀ := hE₁m
    have _ : zfNat.{u} k ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
    exact sep_mem_of_definable (by
      unfold Distinct CaptureVertices.Avoids; zfdef [def_app, app_mem (V := W₀)])
      (tuples_mem _ hX₀ _ (TransitiveModel.trans omega_mem (zfNat_mem_omega k)))
  have hT_cr₀ : ∀ y ∈ T, y ∈ tuples W₀ (cantorRealsIn W₀) (zfNat k) := fun y hy ↦
    tuples_sub_cantor hX₀ hXsub₀ _ (zfNat_mem_omega k) (ZFSet.sep_subset hy)
  -- Collect `S_codes := { sliceRightCodeFin n k Dr y C_joint | y ∈ T }` in `W₀`.
  obtain ⟨hCJs, hCJdet, E_J, hEJm, α_J, hαJm, rk_J, hrkJm, hceJ, hd0J, hAJ⟩ := hEJ
  have hEJ_save : HasEval W₀ (cantorRealsIn W₀) (zfNat (n + k)) C_joint BJ :=
    ⟨hCJs, hCJdet, E_J, hEJm, α_J, hαJm, rk_J, hrkJm, hceJ, hd0J, hAJ⟩
  let Dr := reachDom (dom E_J) C_joint
  have hDr_m : Dr ∈ W₀ := by
    have _ : C_joint ∈ W₀ := hCJm; have _ : dom E_J ∈ W₀ := dom_mem hEJm
    have _ : zfNat.{u} 0 ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
    have _ : zfNat.{u} 1 ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
    have hd : Definable1 W₀ fun t ↦ ∀ s ∈ dom E_J, s ⊆ t → s ≠ t →
        ¬ ∃ lbl ∈ W₀, ZFSet.pair s lbl ∈ C_joint ∧ lbl ≠ zfNat 0 ∧ lbl ≠ zfNat 1 := by
      zfdef
    exact sep_mem_of_definable (hd.of_iff fun _ _ ↦ forall_congr' fun s ↦
      imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
      not_congr ⟨fun ⟨lbl, _, h⟩ ↦ ⟨lbl, h⟩, fun ⟨lbl, hp, h⟩ ↦
        ⟨lbl, TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans hCJm hp)
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)), hp, h⟩⟩) (dom_mem hEJm)
  have hT_sl : ∀ y ∈ T,
      let Cs := sliceRightCodeFin n k Dr y C_joint
      Cs ∈ W₀ ∧ Cs ⊆ codeBase (zfNat n) ∧
        ∃ As ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) Cs As ∧
        ∀ (W' : Set ZFSet.{u}) [TransitiveModel W'], W₀ ⊆ W' →
          ∀ x ∈ tuples W' (cantorRealsIn W') (zfNat n),
            evalCodeOn W' n Cs x ↔ evalCodeOn W' (n + k) C_joint (concatTuple n k x y) :=
    fun y hy ↦ exists_sliceRightCode_of_dom hn hCJm hCJs hCJdet hEJm hαJm hrkJm hceJ hd0J hAJ
      (hT_cr₀ y hy)
  let S_codes := ZFSet.sep (fun Cs ↦ ∃ y ∈ T, Cs = sliceRightCodeFin n k Dr y C_joint)
    (powersetIn W₀ (codeBase (zfNat n)))
  have hSc_m : S_codes ∈ W₀ := by
    have _ := hTm
    have hdef := def_sliceRightCodeFin n k hDr_m hCJm
    exact sep_mem_of_definable (by zfdef [hdef])
      (powersetIn_mem (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))))
  let QPₙ := quotientPoset R₀ Rₙ (roProjGraph (S.emb 0 n)) hπ0n hG₀
  have hGn_QP : IsGeneric QPₙ G_n := (quotient_generic_of_proj hπ0n hGn).1
  let τ_z := restrictNameL QPₙ.P (iterZName S n)
  have hτ_z_m : τ_z ∈ W₀ := restrictNameL_mem QPₙ.P_mem (hMW₀ (iterZName_isName S n).mem)
  have hτ_z_N : IsName QPₙ.P τ_z := restrictNameL_isName
  let badF : ZFFormula := .not (.ex (.and (.mem 0 1) (pointwiseEvalZFF.reindex fun
    | 0 => 0 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 5 | 5 => 6 | 6 => 7 | _ => 8)))
  let ρ_bad : ℕ → ZFSet.{u} := envCons (check QPₙ.one S_codes)
    (envCons (check QPₙ.one (zfNat n)) (envCons τ_z
      (envCons (check QPₙ.one (zfNat 0)) (envCons (check QPₙ.one (zfNat 1))
        (envCons (check QPₙ.one (zfNat 2))
          (envCons (check QPₙ.one ZFSet.omega.{u}) (fun _ ↦ ∅)))))))
  have hρ_M : ∀ i, ρ_bad i ∈ W₀ := fun
    | 0 => check_mem QPₙ.one_mem hSc_m
    | 1 => check_mem QPₙ.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
    | 2 => hτ_z_m
    | 3 => check_mem QPₙ.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))
    | 4 => check_mem QPₙ.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))
    | 5 => check_mem QPₙ.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))
    | 6 => check_mem QPₙ.one_mem omega_mem
    | _ + 7 => empty_mem W₀
  have hρ_N : ∀ i, IsName QPₙ.P (ρ_bad i) := fun
    | 0 => isName_check QPₙ.one_mem_P S_codes
    | 1 => isName_check QPₙ.one_mem_P (zfNat n)
    | 2 => hτ_z_N
    | 3 => isName_check QPₙ.one_mem_P (zfNat 0)
    | 4 => isName_check QPₙ.one_mem_P (zfNat 1)
    | 5 => isName_check QPₙ.one_mem_P (zfNat 2)
    | 6 => isName_check QPₙ.one_mem_P ZFSet.omega.{u}
    | _ + 7 => isName_empty QPₙ.P
  have htr_bad : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric QPₙ K),
      let hKQ := (generic_of_quotientPoset_generic hπ0n hG₀ hK).choose
      Realize ((s.middle.extend R₀ hG₀).extend QPₙ hK).carrier badF (val K ∘ ρ_bad) ↔
      ∀ y ∈ T, ¬ evalCodeOn (s.middle.extend Rₙ hKQ).carrier (n + k) C_joint
        (concatTuple n k (val K (iterZName S n)) y) := by
    intro K hK
    have hKQ := generic_of_quotientPoset_generic hπ0n hG₀ hK
    have hCE := hKQ.choose_spec.2
    have hsubK : W₀ ⊆ ((s.middle.extend R₀ hG₀).extend QPₙ hK).carrier :=
      subset_genericExtension QPₙ hK.one_mem
    have hzv : val K τ_z = val K (iterZName S n) := val_restrictNameL hK.subset
    have hz_m := (show ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
      V₁ = V₂ → ∀ z, z ∈ tuples V₁ (cantorRealsIn V₁) (zfNat n) →
        z ∈ tuples V₂ (cantorRealsIn V₂) (zfNat n) from
      by rintro _ _ _ _ rfl _ h; exact h) hCE.symm _ (iterZName_mem_tuples S n hKQ.choose)
    simp only [badF, realize_not, realize_ex, realize_and, realize_mem, realize_reindex]
    have h0 : (val K ∘ ρ_bad) 0 = S_codes := by simp [ρ_bad, val_check hK.one_mem]
    have hre : ∀ Cs, (envCons Cs (val K ∘ ρ_bad) ∘ fun
          | 0 => 0 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 5 | 5 => 6 | 6 => 7 | _ => 8) =
        envCons Cs (envCons (zfNat n) (envCons (val K (iterZName S n))
          (envCons (zfNat 0) (envCons (zfNat 1) (envCons (zfNat 2)
            (envCons ZFSet.omega.{u} (fun _ ↦ ∅))))))) := fun Cs ↦ funext fun
      | 0 => rfl
      | 1 | 3 | 4 | 5 | 6 => by simp [ρ_bad, val_check hK.one_mem]
      | 2 => by simp [ρ_bad, hzv]
      | _ + 7 => by
        simp only [Function.comp_apply, envCons, ρ_bad]
        exact ZFSet.ext fun z ↦ ⟨fun h ↦ by
          obtain ⟨_, _, h', _, _⟩ := mem_val.mp h; exact (ZFSet.notMem_empty _ h').elim,
          fun h ↦ (ZFSet.notMem_empty z h).elim⟩
    constructor
    · intro hno y hyT hev
      obtain ⟨hCsm, hCss, As, _, hAsev, hCs_iff⟩ := hT_sl y hyT
      have hCs_in : sliceRightCodeFin n k Dr y C_joint ∈ (val K ∘ ρ_bad) 0 := by
        rw [h0]
        exact ZFSet.mem_sep.mpr ⟨(mem_powersetIn (codeBase_mem
          (TransitiveModel.trans omega_mem (zfNat_mem_omega n)))).mpr ⟨hCsm, hCss⟩,
          y, hyT, rfl⟩
      refine hno ⟨_, hsubK hCsm, hCs_in, ?_⟩
      rw [hre]
      have hreal_iff := realize_pointwiseEvalZFF
        (W := ((s.middle.extend R₀ hG₀).extend QPₙ hK).carrier) (hsubK hCsm) hz_m
      rw [hreal_iff]
      obtain ⟨_, _, hAsW⟩ := hasEval_cantor_lift
        (W := ((s.middle.extend R₀ hG₀).extend QPₙ hK).carrier) hsubK hCsm hAsev
      have hCs_ev_K : evalCodeOn ((s.middle.extend R₀ hG₀).extend QPₙ hK).carrier n
          (sliceRightCodeFin n k Dr y C_joint) (val K (iterZName S n)) :=
        (hCs_iff _ (hsubK) (val K (iterZName S n)) hz_m).mpr
          ((evalCodeOn_cast_eq hCE).mpr hev)
      exact (evalCodeOn_iff_pointwiseEvalRk hAsW hz_m).mp hCs_ev_K
    · rintro hall ⟨Cs, _, hCs_in, hreal⟩
      change Cs ∈ (val K ∘ ρ_bad) 0 at hCs_in
      rw [h0] at hCs_in
      obtain ⟨_, y, hyT, rfl⟩ := ZFSet.mem_sep.mp hCs_in
      obtain ⟨hCsm, _, As, _, hAsev, hCs_iff⟩ := hT_sl y hyT
      rw [hre] at hreal
      have hreal_iff := realize_pointwiseEvalZFF
        (W := ((s.middle.extend R₀ hG₀).extend QPₙ hK).carrier) (hsubK hCsm) hz_m
      rw [hreal_iff] at hreal
      obtain ⟨_, _, hAsW⟩ := hasEval_cantor_lift
        (W := ((s.middle.extend R₀ hG₀).extend QPₙ hK).carrier) hsubK hCsm hAsev
      have hev := (evalCodeOn_iff_pointwiseEvalRk hAsW hz_m).mpr hreal
      exact hall y hyT ((evalCodeOn_cast_eq hCE).mp
        ((hCs_iff _ hsubK (val K (iterZName S n)) hz_m).mp hev))
  have hreal_Gn : Realize ((s.middle.extend R₀ hG₀).extend QPₙ hGn_QP).carrier badF
      (val G_n ∘ ρ_bad) := by
    refine (htr_bad G_n hGn_QP).mpr fun y hyT hev_J ↦ ?_
    have hy_cr₀ := hT_cr₀ y hyT
    have hy_crₙ := cantor_tuples_sub hW₀Wₙ k hy_cr₀
    have hev_Cy : evalCodeOn Wₙ k C y :=
      (hJ_iff Wₙ (fun _ h ↦ h) y hy_crₙ).mp hev_J
    have hy_tₙ : y ∈ tuples Wₙ c.X (zfNat k) :=
      (mem_tuples hXₙ (zfNat_mem_omega k)).mpr
        ((mem_tuples hX₀ (zfNat_mem_omega k)).mp (ZFSet.sep_subset hyT))
    have hy_B : y ∈ B :=
      hBinter ▸ ZFSet.mem_inter.mpr ⟨(evalCodeOn_iff_of_hasEval hEc).mp hev_Cy, hy_tₙ⟩
    have ⟨hyd, hya⟩ := (ZFSet.mem_sep.mp hyT).2
    exact hmiss y hy_tₙ hyd (fun i hi hm ↦ hya i hi (hE₀E₁ hm)) hy_B
  obtain ⟨p, hpG, hpF⟩ :=
    (truth_lemma hGn_QP badF hρ_M hρ_N).mp hreal_Gn
  have hpR : p ∈ Rₙ.P := (mem_quotientCarrier (hπ := hπ0n) hG₀).mp (hGn_QP.subset hpG) |>.1
  have hp_kill : ∀ (G_n' : Set ZFSet.{u}) (hGn' : IsGeneric Rₙ G_n'),
      p ∈ G_n' → projImage R₀ (roProjGraph (S.emb 0 n)) G_n' = G₀ →
      ∀ y ∈ T, ¬ evalCodeOn (s.middle.extend Rₙ hGn').carrier (n + k) C_joint
        (concatTuple n k (val G_n' (iterZName S n)) y) := by
    intro G_n' hGn' hpG' hpr'
    have hK' : IsGeneric QPₙ G_n' := by
      obtain ⟨hK, _⟩ := quotient_generic_of_proj hπ0n hGn'
      have aux : ∀ {H' : Set ZFSet.{u}}, H' = G₀ →
          ∀ (h1g : IsGeneric R₀ H') (h2g : IsGeneric R₀ G₀),
          IsGeneric (quotientPoset R₀ Rₙ (roProjGraph (S.emb 0 n)) hπ0n h1g) G_n' →
          IsGeneric (quotientPoset R₀ Rₙ (roProjGraph (S.emb 0 n)) hπ0n h2g) G_n' := by
        rintro _ rfl _ _; exact id
      exact aux hpr' (projImage_generic hπ0n hGn') hG₀ hK
    exact (htr_bad G_n' hK').mp
      ((truth_lemma hK' badF hρ_M hρ_N).mpr ⟨p, hpG', hpF⟩)
  -- Step 4: Build `C_p := (f_read p ∩ C_joint) ∩ C_av` in `W₀`, show non-positive in `W₀`.
  obtain ⟨Bp, -, hEp⟩ := hf_ev p hpR
  have hEp_pad := hasEval_padRight cantorRealsIn_mem k hEp
  have hCp_m : apply f_read p ∈ W₀ :=
    apply_mem hf_m (hMW₀ (TransitiveModel.trans Rₙ.P_mem hpR))
  let C_p1 := pairInterCode W₀ (n + k) (apply f_read p) C_joint
  have hCp1_m : C_p1 ∈ W₀ := pairInterCode_mem_bcl hCp_m hCJm
  have hCp1_Ec := hasEval_pairInterCode cantorRealsIn_mem hCp_m hCJm hEp_pad hEJ_save
  let C_p := pairInterCode W₀ (n + k) C_p1 C_av
  have hCp_mem : C_p ∈ W₀ := pairInterCode_mem_bcl hCp1_m hCav_m
  have hCav_0 := hCav_ev W₀ (fun _ h ↦ h)
  have hCp_Ec := hasEval_pairInterCode cantorRealsIn_mem hCp1_m hCav_m hCp1_Ec hCav_0
  have hCp_EX := hasEval_X_of_cantor_pos hX₀ hXsub₀ hCp_Ec
  have hnp_Cp : ¬ Positive W₀ c.X (zfNat (n + k))
      (((ZFSet.sep (fun t ↦ dropLast n t ∈ Bp)
          (tuples W₀ (cantorRealsIn W₀) (zfNat (n + k))) ∩ BJ) ∩
        ZFSet.sep (fun u ↦ ∀ i : Fin k, ∀ e ∈ E₁, apply u (zfNat (n + i.val)) ≠ e)
          (tuples W₀ (cantorRealsIn W₀) (zfNat (n + k)))) ∩ tuples W₀ c.X (zfNat (n + k))) := by
    intro hpos_Cp
    obtain ⟨Asw, hAsw_m, hEsw, hsw_iff⟩ := hasEval_swapBlocksCode hCp_mem hCp_Ec
    have hAsw_X := hasEval_X_of_cantor_pos hX₀ hXsub₀ hEsw
    have hAsw_b := hAsw_X.borel hX₀ (TransitiveModel.trans omega_mem (zfNat_mem_omega (k + n)))
    have hpe₀ : HasPosExt W₀ c.X := by
      have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
          V₁ = V₂ → HasPosExt V₁ c.X → HasPosExt V₂ c.X := by
        rintro _ _ _ _ rfl h; exact h
      exact aux hCE₀ (hpos_ext F₀ hF₀)
    obtain ⟨D₀, hD₀m, hD₀X, hD₀c, hpe_sw⟩ := hpe₀ k n _ hAsw_b
    let D := D₀ ∪ E₁
    have hDm : D ∈ W₀ := union_mem hD₀m hE₁m
    have hDX : D ⊆ c.X := fun z hz ↦ (ZFSet.mem_union.mp hz).elim (hD₀X ·) (hE₁X ·)
    have hDc : IsCountableIn W₀ D := isCountableIn_union hD₀m hE₁m hD₀c hE₁c₀
    obtain ⟨u, hu, hud, hua, hu_in⟩ := hpos_Cp D hDm hDX hDc
    have hu_cr₀ := tuples_sub_cantor hX₀ hXsub₀ _ (zfNat_mem_omega (n + k)) hu
    let x := dropLast n u
    let y := dropFirst n k u
    have hx : x ∈ tuples W₀ c.X (zfNat n) := dropLast_mem_tuples hX₀ hu
    have hy : y ∈ tuples W₀ c.X (zfNat k) := dropFirst_mem_tuples hX₀ hu
    have hx_cr₀ := tuples_sub_cantor hX₀ hXsub₀ _ (zfNat_mem_omega n) hx
    have hy_cr₀ := tuples_sub_cantor hX₀ hXsub₀ _ (zfNat_mem_omega k) hy
    have huxy : concatTuple n k x y = u := concat_dropLast_dropFirst_cr hu_cr₀
    have hxd : Distinct (zfNat n) x := fun i hi j hj hij ↦ by
      obtain ⟨i', rfl⟩ := index_cases hi; obtain ⟨j', rfl⟩ := index_cases hj
      exact hud _ (zfNat_mem_iff.mpr (by omega : i'.val < n + k)) _
        (zfNat_mem_iff.mpr (by omega : j'.val < n + k)) (by
          change apply (dropLast n u) (zfNat i'.val) = apply (dropLast n u) (zfNat j'.val) at hij
          rw [apply_dropLast ((mem_tuples hX₀ (zfNat_mem_omega (n + k))).mp hu) hi,
              apply_dropLast ((mem_tuples hX₀ (zfNat_mem_omega (n + k))).mp hu) hj] at hij
          exact hij)
    have hyd : Distinct (zfNat k) y := fun i hi j hj hij ↦ by
      obtain ⟨i', rfl⟩ := index_cases hi; obtain ⟨j', rfl⟩ := index_cases hj
      rw [apply_dropFirst (l := n) (n := k) (i := i'),
          apply_dropFirst (l := n) (n := k) (i := j')] at hij
      have he := hud _ (zfNat_mem_iff.mpr (by omega : n + i'.val < n + k)) _
        (zfNat_mem_iff.mpr (by omega : n + j'.val < n + k)) hij
      exact congrArg zfNat (by have := zfNat_injective he; omega)
    have hxa : CaptureVertices.Avoids (zfNat n) x D₀ := fun i hi hm ↦ by
      rw [apply_dropLast ((mem_tuples hX₀ (zfNat_mem_omega (n + k))).mp hu) hi] at hm
      obtain ⟨i', rfl⟩ := index_cases hi
      exact hua _ (zfNat_mem_iff.mpr (by omega : i'.val < n + k)) (ZFSet.mem_union.mpr (.inl hm))
    have hya : CaptureVertices.Avoids (zfNat k) y E₁ := fun i hi hm ↦ by
      obtain ⟨i', rfl⟩ := index_cases hi
      rw [apply_dropFirst (l := n) (n := k) (i := i')] at hm
      exact hua _ (zfNat_mem_iff.mpr (by omega : n + i'.val < n + k))
        (ZFSet.mem_union.mpr (.inr hm))
    have hdisj : ∀ i ∈ zfNat k, ∀ j ∈ zfNat n, apply y i ≠ apply x j := fun i hi j hj heq ↦ by
      obtain ⟨i', rfl⟩ := index_cases hi; obtain ⟨j', rfl⟩ := index_cases hj
      rw [apply_dropFirst (l := n) (n := k) (i := i'),
          apply_dropLast ((mem_tuples hX₀ (zfNat_mem_omega (n + k))).mp hu) hj] at heq
      have hidx := hud _ (zfNat_mem_iff.mpr (by omega : n + i'.val < n + k)) _
        (zfNat_mem_iff.mpr (by omega : j'.val < n + k)) heq
      have := zfNat_injective hidx; omega
    have hyT : y ∈ T := ZFSet.mem_sep.mpr ⟨hy, hyd, hya⟩
    have hsw_mem : concatTuple k n y x ∈
        Asw ∩ tuples W₀ c.X (zfNat (k + n)) :=
      ZFSet.mem_inter.mpr
        ⟨(hsw_iff y hy_cr₀ x hx_cr₀).mpr (huxy.symm ▸ (ZFSet.mem_inter.mp hu_in).1),
        concatTuple_mem_tuples hX₀ hy hx⟩
    have hpos_fib := (hpe_sw y hy).mpr ⟨x, hx, hxd, hxa, hdisj, hsw_mem⟩
    obtain ⟨hCsm, _, As, _, hAsev, hCs_iff⟩ := hT_sl y hyT
    let C_py := pairInterCode W₀ n (apply f_read p) (sliceRightCodeFin n k Dr y C_joint)
    have hCpy_m : C_py ∈ W₀ := pairInterCode_mem_bcl hCp_m hCsm
    have hCpy_Ec := hasEval_pairInterCode cantorRealsIn_mem hCp_m hCsm hEp hAsev
    have hCpy_EX := hasEval_X_of_cantor_pos hX₀ hXsub₀ hCpy_Ec
    have hfib_sub : ZFSet.sep (fun z ↦ concatTuple k n y z ∈ Asw ∩ tuples W₀ c.X (zfNat (k + n)))
        (tuples W₀ c.X (zfNat n)) ⊆ (Bp ∩ As) ∩ tuples W₀ c.X (zfNat n) := by
      intro z hz
      obtain ⟨hzt, hmem⟩ := ZFSet.mem_sep.mp hz
      have hz_cr₀ := tuples_sub_cantor hX₀ hXsub₀ _ (zfNat_mem_omega n) hzt
      have ⟨hzy_1, _⟩ := ZFSet.mem_inter.mp ((hsw_iff y hy_cr₀ z hz_cr₀).mp
        (ZFSet.mem_inter.mp hmem).1)
      have ⟨hzy_p, hzy_J⟩ := ZFSet.mem_inter.mp hzy_1
      have hzp : z ∈ Bp := by
        have := (ZFSet.mem_sep.mp hzy_p).2
        rwa [(drop_concat_cr hz_cr₀ hy_cr₀).1] at this
      have hzAs : z ∈ As := (evalCodeOn_iff_of_hasEval hAsev).mp
        ((hCs_iff W₀ (fun _ h ↦ h) z hz_cr₀).mpr ((evalCodeOn_iff_of_hasEval hEJ_save).mpr hzy_J))
      exact ZFSet.mem_inter.mpr ⟨ZFSet.mem_inter.mpr ⟨hzp, hzAs⟩, hzt⟩
    have hpos_py : Positive W₀ c.X (zfNat n) ((Bp ∩ As) ∩ tuples W₀ c.X (zfNat n)) :=
      fun E' hE'm hE'X hE'c ↦
        let ⟨z, hz, hzd, hza, hz_in⟩ := hpos_fib E' hE'm hE'X hE'c
        ⟨z, hz, hzd, hza, hfib_sub hz_in⟩
    obtain ⟨q, hqQ', hq_hit⟩ := hpq_zero n G₀ hG₀ C_py _ hCpy_m hCpy_EX hpos_py
    have hqQ : q ∈ quotientCarrier R₀ Rₙ (roProjGraph (S.emb 0 n)) G₀ := by
      simpa only [Nat.zero_add] using hqQ'
    obtain ⟨G_n', hGn', hqG', hpr'⟩ := exists_generic_of_mem_quotient hπ0n hG₀ hqQ
    have hev' := hq_hit G_n' (isGeneric_zero_cast S n hGn') hqG' hpr'
    have hd0' : dropFirst 0 n (val G_n' (iterZName S (0 + n))) = val G_n' (iterZName S n) := by
      simpa [Nat.zero_add] using dropFirst_zero_eq_fls
        (W := (s.middle.extend Rₙ hGn').carrier) cantorRealsIn_mem
        (by simpa [Nat.zero_add] using iterZName_mem_tuples S n hGn')
    have hW₀Wn' : W₀ ⊆ (s.middle.extend Rₙ hGn').carrier := fun w hw ↦
      projImage_ext_sub hπ0n hGn' (by
        have aux : ∀ {H' : Set ZFSet.{u}}, H' = G₀ →
            ∀ (h1g : IsGeneric R₀ H') (h2g : IsGeneric R₀ G₀),
            (s.middle.extend R₀ h2g).carrier = (s.middle.extend R₀ h1g).carrier := by
          rintro _ rfl _ _; rfl
        exact aux hpr' (projImage_generic hπ0n hGn') hG₀ ▸ hw)
    have hCEz' : (s.middle.extend (roPoset (S.iters (0 + n)).poset)
        (isGeneric_zero_cast S n hGn')).carrier = (s.middle.extend Rₙ hGn').carrier := by
      have aux : ∀ {a b : ℕ} (hab : a = b) (H : Set ZFSet.{u})
          (h1 : IsGeneric (roPoset (S.iters a).poset) H)
          (h2 : IsGeneric (roPoset (S.iters b).poset) H),
          (s.middle.extend (roPoset (S.iters a).poset) h1).carrier =
            (s.middle.extend (roPoset (S.iters b).poset) h2).carrier := by
        rintro a _ rfl _ _ _; rfl
      exact aux (Nat.zero_add n) G_n' (isGeneric_zero_cast S n hGn') hGn'
    have hev_p' : evalCodeOn (s.middle.extend Rₙ hGn').carrier n C_py
        (val G_n' (iterZName S n)) := by
      have h := (evalCodeOn_cast_eq hCEz').mp hev'
      rwa [show dropFirst 0 n (val G_n' (iterZName S (0 + n))) = val G_n' (iterZName S n)
        from hd0'] at h
    have ⟨hev_fr', hev_sl'⟩ :=
      (evalCodeOn_pairInterCode_and hW₀Wn' hCp_m hCsm hEp hAsev).mp hev_p'
    have hp_Gn' : p ∈ G_n' := (hf_read G_n' hGn' hpr' p hpR).mpr hev_fr'
    exact hp_kill G_n' hGn' hp_Gn' hpr' y hyT
      ((hCs_iff _ hW₀Wn' (val G_n' (iterZName S n)) (iterZName_mem_tuples S n hGn')).mp hev_sl')
  -- Step 5: Apply `hnp_zero (n + k)` to `C_p` and `G₁` for the final contradiction.
  have hpr_0 : projImage R₀ (roProjGraph (S.emb 0 (n + k))) G₁ = G₀ := by
    rw [roProjImage_comp S n k hG₁, hproj]
  have hfail := hnp_zero (n + k) G₀ hG₀ C_p _ hCp_mem hCp_EX hnp_Cp G₁
    (isGeneric_zero_cast S (n + k) hG₁) hpr_0
  have hd0 : dropFirst 0 (n + k) (val G₁ (iterZName S (0 + (n + k)))) =
      val G₁ (iterZName S (n + k)) := by
    simpa [Nat.zero_add] using dropFirst_zero_eq_fls (W := W₁) cantorRealsIn_mem
      (by simpa [Nat.zero_add] using iterZName_mem_tuples S (n + k) hG₁)
  have hCEz1 : (s.middle.extend (roPoset (S.iters (0 + (n + k))).poset)
      (isGeneric_zero_cast S (n + k) hG₁)).carrier = W₁ := by
    have aux : ∀ {a b : ℕ} (hab : a = b) (H : Set ZFSet.{u})
        (h1 : IsGeneric (roPoset (S.iters a).poset) H)
        (h2 : IsGeneric (roPoset (S.iters b).poset) H),
        (s.middle.extend (roPoset (S.iters a).poset) h1).carrier =
          (s.middle.extend (roPoset (S.iters b).poset) h2).carrier := by
      rintro a _ rfl _ _ _; rfl
    exact aux (Nat.zero_add (n + k)) G₁ (isGeneric_zero_cast S (n + k) hG₁) hG₁
  have hfail' : ¬ evalCodeOn W₁ (n + k) C_p (val G₁ (iterZName S (n + k))) := by
    have h := hfail
    rw [show dropFirst 0 (n + k) (val G₁ (iterZName S (0 + (n + k)))) =
      val G₁ (iterZName S (n + k)) from hd0] at h
    exact (evalCodeOn_cast_eq hCEz1).not.mp h
  apply hfail'
  refine (evalCodeOn_pairInterCode_and hW₀W₁ hCp1_m hCav_m hCp1_Ec hCav_0).mpr ⟨?_, ?_⟩
  · refine (evalCodeOn_pairInterCode_and hW₀W₁ hCp_m hCJm hEp_pad hEJ_save).mpr ⟨?_, ?_⟩
    · obtain ⟨_, _, hEpW₁⟩ := hasEval_cantor_lift hW₀W₁ hCp_m hEp
      obtain ⟨_, _, hEpWₙ⟩ := hasEval_cantor_lift hW₀Wₙ hCp_m hEp
      refine (evalCodeOn_padRight k hEpW₁ (iterZName_mem_tuples S (n + k) hG₁)).mpr ?_
      have hz_eq := iterZName_dropLast S n k hG₁
      rw [hproj] at hz_eq; rw [hz_eq]
      exact (evalCodeOn_abs hWₙW₁ (iterZName_mem_tuples S n hGn)
        ⟨_, hasEval_mem_val hEpWₙ, hEpWₙ⟩ ⟨_, hasEval_mem_val hEpW₁, hEpW₁⟩).mp
        ((hf_read G_n hGn rfl p hpR).mp (hGn.upward hpG hpR (Rₙ.le_refl _ hpR)))
    · have hz_eq := iterZName_dropLast S n k hG₁
      rw [hproj] at hz_eq
      have hcd := concat_dropLast_dropFirst_cr (iterZName_mem_tuples S (n + k) hG₁)
      rw [hz_eq] at hcd; rw [← hcd]
      exact (hJ_iff W₁ hWₙW₁ (dropFirst n k (val G₁ (iterZName S (n + k))))
        (dropFirst_mem_tuples cantorRealsIn_mem (iterZName_mem_tuples S (n + k) hG₁))).mpr hev_bad
  · rw [evalCodeOn_iff_of_hasEval (hCav_ev W₁ hW₀W₁), ZFSet.mem_sep]
    refine ⟨iterZName_mem_tuples S (n + k) hG₁, fun i e he heq ↦ ?_⟩
    have he_cr := hE₁_cr₀ he
    have he_X := hE₁X he
    have hCeq_m : eqCoordCode W₀ (n + k) (n + i.val) e ∈ W₀ :=
      eqCoordCode_mem (by omega) he_cr
    have hCeq_EX := hasEval_X_of_cantor_pos hX₀ hXsub₀
      (hasEval_eqCoordCode_of_sub (fun _ h ↦ h) (by omega : n + i.val < n + k) he_cr)
    have hnp_eq : ¬ Positive W₀ c.X (zfNat (n + k))
        (ZFSet.sep (fun u ↦ apply u (zfNat (n + i.val)) = e)
          (tuples W₀ (cantorRealsIn W₀) (zfNat (n + k))) ∩ tuples W₀ c.X (zfNat (n + k))) := by
      intro hpos_e
      have he_m : e ∈ W₀ := TransitiveModel.trans hX₀ he_X
      obtain ⟨u, _, _, hua, hu_in⟩ := hpos_e {e} (singleton_mem he_m)
        (fun z hz ↦ (ZFSet.mem_singleton.mp hz) ▸ he_X) (isCountableIn_singleton he_m)
      exact hua (zfNat (n + i.val)) (zfNat_mem_iff.mpr (by omega : n + i.val < n + k))
        (ZFSet.mem_singleton.mpr (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp hu_in).1).2)
    have hfail_e := hnp_zero (n + k) G₀ hG₀ _ _ hCeq_m hCeq_EX hnp_eq G₁
      (isGeneric_zero_cast S (n + k) hG₁) hpr_0
    have hfail_e' : ¬ evalCodeOn W₁ (n + k) (eqCoordCode W₀ (n + k) (n + i.val) e)
        (val G₁ (iterZName S (n + k))) := by
      have h := hfail_e
      rw [show dropFirst 0 (n + k) (val G₁ (iterZName S (0 + (n + k)))) =
        val G₁ (iterZName S (n + k)) from hd0] at h
      exact (evalCodeOn_cast_eq hCEz1).not.mp h
    exact hfail_e' ((evalCodeOn_eqCoordCode_of_sub hW₀W₁ (by omega : n + i.val < n + k) he_cr
      (iterZName_mem_tuples S (n + k) hG₁)).mpr heq)

end TopologyByExample.Forcing.CaptureWideModels
