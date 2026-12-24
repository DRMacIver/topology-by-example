/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelChoiceMain
public import TopologyByExample.Forcing.CaptureWideModels.RemapBorelSplice

/-!
# `ω₁`-recursion for `Φ`-equipped Borel guides and lift requests

Implements the CH guide construction of
`notes/forcing/eight-models/guides.md` (lines 118–178) and
`notes/forcing/eight-models/extensions.md` (lines 245–290):

1. `reqFamilyPool V X l`: the internal union
   `⋃_{m ∈ ω} {m} × borel V X (m + l)`, with `reqFamilyPool_mem` and
   `reqFamilyPool_size_aleph1` (under `CHIn V`, via `borel_size_aleph1` and
   `size_product`).
2. `BorelChoiceOp`: packages a full `ω₁`-recursive choice operator
   `Φ : ℕ → ZFSet` (`Φ m : borel V X (m + l) → borel V X m`) together with a
   request family `𝒞 ∈ V` extending an initial countable `𝒞₀` and satisfying
   `BorelReqFIP` on `borelConeAlg` at `r = 0`.
3. `exists_borelChoiceOp`: constructs `BorelChoiceOp` by internal
   `ω₁`-recursion (`exists_recursion_of_definable`) calling `borel_choice_k`
   at `r = 0`, `k = m_α`, `𝒜 = {R_α}` at each step `α ∈ aleph1In V`.
4. `BorelChoiceOp.ultra_zero`: at arity `m = 0`,
   `{ A ∈ positives V X l | ∅ ∈ apply (Φ 0) A }` is an `IsBorelUltra V X l B`.
5. `BorelChoiceOp.disagree_nonpos`: if two requests `(m₁, R₁)` and `(m₂, R₂)`
   have coinciding fibers on `B` along coordinate maps `σ₁, σ₂` on a Borel set
   `U`, then `U ∩ { u | σ₁ u ∈ Φ m₁ R₁ ↔ σ₂ u ∉ Φ m₂ R₂ }` is non-positive
   (giving `g_r^{(n)} ⊆ g_r^{(n+k)}` in every tower lift).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta
open CaptureBorelStep

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}

/-- Helper: `zfNat n ∈ V`. -/
private theorem zfNat_mem_Vbgl (n : ℕ) : zfNat.{u} n ∈ V :=
  TransitiveModel.trans omega_mem (zfNat_mem_omega n)

/-- Helper: `zfFinSeq k f ∈ V` whenever every `f i ∈ V`. -/
private theorem zfFinSeq_mem_Vbgl {k : ℕ} {f : Fin k → ZFSet.{u}} (hf : ∀ i, f i ∈ V) :
    zfFinSeq k f ∈ V := by
  induction k with
  | zero => exact empty_mem V
  | succ k ih =>
    exact insert_mem (pair_mem (zfNat_mem_Vbgl k) (hf (Fin.last k)))
      (ih fun i ↦ hf i.castSucc)

/-- Helper: `zfFinSeq k f` has domain contained in `zfNat k`. -/
private theorem mem_zfFinSeq_dom {k : ℕ} {f : Fin k → ZFSet.{u}} {i v : ZFSet.{u}}
    (h : ZFSet.pair i v ∈ zfFinSeq k f) : i ∈ zfNat k := by
  induction k with
  | zero => exact (ZFSet.notMem_empty _ h).elim
  | succ k ih =>
    rcases ZFSet.mem_insert_iff.mp h with he | hm
    · rw [(ZFSet.pair_inj.mp he).1]; exact ZFSet.mem_insert _ _
    · exact ZFSet.mem_insert_of_mem _ (ih (f := fun j : Fin k ↦ f j.castSucc) hm)

/-- Helper: `(zfNat j, f j) ∈ zfFinSeq k f`. -/
private theorem mem_zfFinSeq_pair {k : ℕ} (f : Fin k → ZFSet.{u}) (j : Fin k) :
    ZFSet.pair (zfNat j.val) (f j) ∈ zfFinSeq k f := by
  induction k with
  | zero => exact j.elim0
  | succ k ih =>
    by_cases hj : j.val = k
    · have : j = Fin.last k := Fin.ext hj
      rw [this]; exact ZFSet.mem_insert _ _
    · have : j = (⟨j.val, by omega⟩ : Fin k).castSucc := Fin.ext rfl
      rw [this]; exact ZFSet.mem_insert_of_mem _ (ih (fun i ↦ f i.castSucc) ⟨j.val, by omega⟩)

/-- Helper: functionality of `zfFinSeq k f`. -/
private theorem uniq_zfFinSeq {k : ℕ} (f : Fin k → ZFSet.{u}) (j : Fin k) (v₁ v₂ : ZFSet.{u})
    (h1 : ZFSet.pair (zfNat j.val) v₁ ∈ zfFinSeq k f)
    (h2 : ZFSet.pair (zfNat j.val) v₂ ∈ zfFinSeq k f) : v₁ = v₂ := by
  induction k with
  | zero => exact j.elim0
  | succ k ih =>
    rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1' <;>
    rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2'
    · exact (ZFSet.pair_inj.mp h1').2.trans (ZFSet.pair_inj.mp h2').2.symm
    · have hj : j.val = k := zfNat_injective (ZFSet.pair_inj.mp h1').1
      have hlt := mem_zfFinSeq_dom (f := fun i : Fin k ↦ f i.castSucc) h2'
      rw [hj] at hlt; exact (ZFSet.mem_irrefl (zfNat k) hlt).elim
    · have hj : j.val = k := zfNat_injective (ZFSet.pair_inj.mp h2').1
      have hlt := mem_zfFinSeq_dom (f := fun i : Fin k ↦ f i.castSucc) h1'
      rw [hj] at hlt; exact (ZFSet.mem_irrefl (zfNat k) hlt).elim
    · by_cases hj : j.val = k
      · have hlt := mem_zfFinSeq_dom (f := fun i : Fin k ↦ f i.castSucc) h1'
        rw [hj] at hlt; exact (ZFSet.mem_irrefl (zfNat k) hlt).elim
      · exact ih (fun i ↦ f i.castSucc) ⟨j.val, by omega⟩ h1' h2'

/-- Helper: `concatTuple 0 k ∅ u = u`. -/
private theorem concatTuple_zero_left_bgl (hx : X ∈ V) {k : ℕ} {u : ZFSet.{u}}
    (hu : u ∈ tuples V X (zfNat k)) : concatTuple 0 k ∅ u = u := by
  have h0t : (∅ : ZFSet.{u}) ∈ tuples V X (zfNat 0) :=
    (mem_tuples hx (zfNat_mem_omega 0)).mpr ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun i hi ↦ (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim⟩
  have hcf := (mem_tuples hx (zfNat_mem_omega (0 + k))).mp (concatTuple_mem_tuples hx h0t hu)
  rw [Nat.zero_add] at hcf
  exact func_ext hcf ((mem_tuples hx (zfNat_mem_omega k)).mp hu) fun idx hidx ↦ by
      obtain ⟨q, rfl⟩ := index_cases hidx
      change apply (zfFinSeq (0 + k) fun w : Fin (0 + k) ↦
        if w.val < 0 then apply ∅ (zfNat w.val) else apply u (zfNat (w.val - 0)))
        (zfNat q.val) = _
      have hq' : (⟨q.val, by omega⟩ : Fin (0 + k)).val = q.val := rfl
      rw [← hq', tuple_apply _ ⟨q.val, by omega⟩]; simp

/-- Helper: `zfFinSeq l (fun i ↦ apply z (zfNat (0 + i.val))) = z`. -/
private theorem tail_zero_eq_bgl (hx : X ∈ V) {l : ℕ} {z : ZFSet.{u}}
    (hz : z ∈ tuples V X (zfNat l)) :
    (zfFinSeq l fun i ↦ apply z (zfNat (0 + i.val))) = z :=
  func_ext (tuple_func (A := X) fun i ↦ by
    simp only [Nat.zero_add]
    exact apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega l)).mp hz) (index_mem i))
    ((mem_tuples hx (zfNat_mem_omega l)).mp hz) fun idx hidx ↦ by
      obtain ⟨q, rfl⟩ := index_cases hidx; rw [tuple_apply _ q]; simp

/-- Helper: `zfFinSeq l (fun i ↦ apply z (zfNat i.val)) = z`. -/
private theorem tail_zero_eq_bgl' (hx : X ∈ V) {l : ℕ} {z : ZFSet.{u}}
    (hz : z ∈ tuples V X (zfNat l)) :
    (zfFinSeq l fun i ↦ apply z (zfNat i.val)) = z := by
  simpa [Nat.zero_add] using tail_zero_eq_bgl hx hz

/-- Helper: countable union over `α ∈ aleph1In V` stays countable in `V`. -/
private theorem isCountableIn_sUnion_of_aleph1 {α f B : ZFSet.{u}}
    (hα : α ∈ aleph1In V) (hfm : f ∈ V) (_hBm : B ∈ V)
    (hff : ZFSet.IsFunc α B f)
    (hcnt : ∀ β ∈ α, IsCountableIn V (apply f β)) :
    IsCountableIn V (ZFSet.sUnion (ran f)) := by
  have hαm : α ∈ V := TransitiveModel.trans aleph1In_mem hα
  have hαc : IsCountableIn V α := isCountableIn_of_mem_aleph1In hα
  have hrc : IsCountableIn V (ran f) := countable_range hαm hαc hfm hff
  by_cases hne : ∃ y, y ∈ ran f
  · obtain ⟨y₀, hy₀⟩ := hne
    obtain ⟨g, hgm, hgr⟩ :=
      exists_funsIn_ran_eq_of_isCountableIn (ran_mem hfm) (ran_mem hfm) (fun _ h ↦ h) hrc hy₀
    obtain ⟨hgV, hgf⟩ := (mem_funsIn omega_mem (ran_mem hfm)).mp hgm
    rw [show ZFSet.sUnion (ran f) = ZFSet.sUnion (ran g) by rw [hgr]]
    exact hasInjectionIn_sUnion_of_indexed_countable
      omega_mem hasInjectionIn_omega_prod_omega hgV (isFunction_of_isFunc hgf)
      (dom_eq_of_isFunc hgf) fun n hn ↦ by
        have hyn : apply g n ∈ ran f := hgr ▸ mem_ran.mpr ⟨n, CaptureVertices.graph hgf hn⟩
        obtain ⟨β, hβ⟩ := mem_ran.mp hyn
        have hβα : β ∈ α := (ZFSet.pair_mem_prod.mp (hff.1 hβ)).1
        have h := hcnt β hβα
        rwa [apply_eq_of_mem (isFunction_of_isFunc hff) hβ] at h
  · push Not at hne
    have h0 : ZFSet.sUnion (ran f) = ∅ := ZFSet.ext fun z ↦
      ⟨fun h ↦ by obtain ⟨y, hy, _⟩ := ZFSet.mem_sUnion.mp h; exact (hne y hy).elim,
       fun h ↦ (ZFSet.notMem_empty z h).elim⟩
    rw [h0]; exact isCountableIn_empty

/-- Helper: `ZFSet.omega × aleph1In V` injects into `aleph1In V` inside `V`. -/
private theorem omega_prod_aleph1_inj :
    HasInjectionIn V (ZFSet.prod ZFSet.omega.{u} (aleph1In V)) (aleph1In V) :=
  CapturePatterns.size_product (V := V) 1 omega_mem aleph1In_mem
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
    (hasInjectionIn_of_subset aleph1In_mem fun _ h ↦ h)

/-- Helper: `signedFiber` characterization at arity `m`, extension `l`. -/
private theorem signedFiber_iff_bgl (hx : X ∈ V) (m l : ℕ) {R Φ S : ZFSet.{u}}
    (hRm : R ∈ V) (hΦm : Φ ∈ V) (hSm : S ∈ V) :
    (∀ t ∈ V, t ∈ S ↔ t ∈ tuples V X (ordAdd (zfNat m) (zfNat l)) ∧
      ((t ∈ R ∧ ∃ u ∈ tuples V X (zfNat m),
          (∀ i ∈ zfNat m, apply u i = apply t i) ∧ u ∈ Φ) ∨
       (t ∉ R ∧ ¬ ∃ u ∈ tuples V X (zfNat m),
          (∀ i ∈ zfNat m, apply u i = apply t i) ∧ u ∈ Φ))) ↔
    S = signedFiber V X m l R Φ := by
  have hsfm := signedFiber_mem hx m l hRm hΦm
  have hre_iff : ∀ t, t ∈ tuples V X (zfNat (m + l)) →
      ((reindexTuple (m + l) m (takePrefix m l) t ∈ Φ) ↔
      ∃ u ∈ tuples V X (zfNat m), (∀ i ∈ zfNat m, apply u i = apply t i) ∧ u ∈ Φ) := by
    intro t ht
    have hrm := reindexTuple_mem_tuples hx (takePrefix m l) ht
    refine ⟨fun hm ↦ ⟨_, hrm, fun i hi ↦ by
      obtain ⟨s, rfl⟩ := index_cases hi
      exact apply_reindexTuple (takePrefix m l) t s, hm⟩,
      fun ⟨u, hu, hall, hum⟩ ↦ ?_⟩
    have he : u = reindexTuple (m + l) m (takePrefix m l) t :=
      func_ext ((mem_tuples hx (zfNat_mem_omega m)).mp hu)
        ((mem_tuples hx (zfNat_mem_omega m)).mp hrm) fun i hi ↦ by
          obtain ⟨s, rfl⟩ := index_cases hi
          rw [hall (zfNat s.val) hi, apply_reindexTuple (takePrefix m l) t s]; rfl
    rwa [← he]
  have hmem_iff : ∀ t, t ∈ signedFiber V X m l R Φ ↔
      t ∈ tuples V X (ordAdd (zfNat m) (zfNat l)) ∧
      ((t ∈ R ∧ ∃ u ∈ tuples V X (zfNat m),
          (∀ i ∈ zfNat m, apply u i = apply t i) ∧ u ∈ Φ) ∨
       (t ∉ R ∧ ¬ ∃ u ∈ tuples V X (zfNat m),
          (∀ i ∈ zfNat m, apply u i = apply t i) ∧ u ∈ Φ)) := fun t ↦ by
    rw [ordAdd_zfNat]
    simp only [signedFiber, ZFSet.mem_union, ZFSet.mem_inter, mem_neg, liftParam, ZFSet.mem_sep]
    constructor
    · rintro (⟨hR, ht, hl⟩ | ⟨⟨ht, hnR⟩, ⟨_, hnl⟩⟩)
      · exact ⟨ht, .inl ⟨hR, (hre_iff t ht).mp hl⟩⟩
      · exact ⟨ht, .inr ⟨hnR, fun hh ↦ hnl ⟨ht, (hre_iff t ht).mpr hh⟩⟩⟩
    · rintro ⟨ht, (⟨hR, hl⟩ | ⟨hnR, hnl⟩)⟩
      · exact .inl ⟨hR, ht, (hre_iff t ht).mpr hl⟩
      · exact .inr ⟨⟨ht, hnR⟩, ht, fun hh ↦ hnl ((hre_iff t ht).mp hh.2)⟩
  constructor
  · intro hall; refine ZFSet.ext fun t ↦ ?_
    by_cases ht : t ∈ V
    · rw [hall t ht, hmem_iff t]
    · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans hSm h1)).elim,
        fun h1 ↦ (ht (TransitiveModel.trans hsfm h1)).elim⟩
  · intro he t _; rw [he, hmem_iff t]

/-! ### 1. The request pool `⋃_{m ∈ ω} {m} × borel V X (m + l)` -/

/-- Internal set `⋃_{m ∈ ω} {m} × borel V X (m + l)`. -/
def reqFamilyPool (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) (l : ℕ) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ m ∈ ZFSet.omega.{u}, ∃ R ∈ borel V X (ordAdd m (zfNat l)),
    p = ZFSet.pair m R)
    (ZFSet.prod ZFSet.omega.{u} (powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega.{u} X))))

/-- Membership in `reqFamilyPool V X l`. -/
theorem mem_reqFamilyPool (hx : X ∈ V) (l : ℕ) {p : ZFSet.{u}} :
    p ∈ reqFamilyPool V X l ↔
      ∃ m : ℕ, ∃ R ∈ borel V X (zfNat (m + l)), p = ZFSet.pair (zfNat m) R := by
  unfold reqFamilyPool; rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨-, m, hm, R, hR, rfl⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
    rw [ordAdd_zfNat] at hR
    exact ⟨k, R, hR, rfl⟩
  · rintro ⟨m, R, hR, rfl⟩
    have hm : zfNat.{u} m ∈ ZFSet.omega.{u} := zfNat_mem_omega m
    have hml : zfNat.{u} (m + l) ∈ V := zfNat_mem_Vbgl (m + l)
    have hRm : R ∈ V := TransitiveModel.trans (borel_mem _ hx _ hml) hR
    have hPωX : ZFSet.prod ZFSet.omega.{u} X ∈ V := prod_mem omega_mem hx
    have hsub : R ⊆ powersetIn V (ZFSet.prod ZFSet.omega.{u} X) := fun t ht ↦ by
      have htt := borel_sub hx hml hR ht
      have htf := (mem_tuples hx (zfNat_mem_omega (m + l))).mp htt
      exact (mem_powersetIn hPωX).mpr
        ⟨TransitiveModel.trans (tuples_mem _ hx _ hml) htt, fun z hz ↦ by
          obtain ⟨i, hi, x, hx', rfl⟩ := ZFSet.mem_prod.mp (htf.1 hz)
          exact ZFSet.pair_mem_prod.mpr
            ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + l)) hi, hx'⟩⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hm, (mem_powersetIn (powersetIn_mem hPωX)).mpr ⟨hRm, hsub⟩⟩,
      zfNat m, hm, R, by rwa [ordAdd_zfNat], rfl⟩

/-- `reqFamilyPool V X l ∈ V`. -/
theorem reqFamilyPool_mem (hx : X ∈ V) (l : ℕ) : reqFamilyPool V X l ∈ V := by
  have _ : ZFSet.omega.{u} ∈ V := omega_mem
  have _ : zfNat.{u} l ∈ V := zfNat_mem_Vbgl l
  have hadd := definable3_ordAdd (M := V)
  have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
  have hB : Definable3 V fun Y X' m ↦ Y = borel V X' m := def_borel
  have hB_m : ∀ m ∈ V, borel V X m ∈ V := fun _ hm ↦ borel_mem _ hx _ hm
  have _ := hx
  have hdef : Definable1 V fun p ↦
      ∃ m ∈ ZFSet.omega.{u}, ∃ n ∈ V, n = ordAdd m (zfNat l) ∧
        ∃ B ∈ V, B = borel V X n ∧ ∃ R ∈ B, p = ZFSet.pair m R := by
    zfdef [hadd, hadd_m, hB, hB_m]
  have hEq : reqFamilyPool V X l = ZFSet.sep (fun p ↦
      ∃ m ∈ ZFSet.omega.{u}, ∃ n ∈ V, n = ordAdd m (zfNat l) ∧
        ∃ B ∈ V, B = borel V X n ∧ ∃ R ∈ B, p = ZFSet.pair m R)
      (ZFSet.prod ZFSet.omega.{u} (powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega.{u} X)))) :=
    ZFSet.ext fun p ↦ by
      simp only [reqFamilyPool, ZFSet.mem_sep]
      exact and_congr_right fun _ ↦ exists_congr fun m ↦ and_congr_right fun hm ↦
        ⟨fun ⟨R, hR, hp⟩ ↦
          ⟨_, ordAdd_mem (TransitiveModel.trans omega_mem hm) (zfNat_mem_Vbgl l), rfl,
           _, borel_mem _ hx _ (ordAdd_mem (TransitiveModel.trans omega_mem hm)
             (zfNat_mem_Vbgl l)), rfl, R, hR, hp⟩,
         fun ⟨_, _, rfl, _, _, rfl, R, hR, hp⟩ ↦ ⟨R, hR, hp⟩⟩
  rw [hEq]
  exact sep_mem_of_definable hdef (prod_mem omega_mem (powersetIn_mem (powersetIn_mem
    (prod_mem omega_mem hx))))

/-- Under `CHIn V`, `reqFamilyPool V X l` injects into `aleph1In V` inside `V`. -/
theorem reqFamilyPool_size_aleph1 (hCH : CHIn V) (hx : X ∈ V) (l : ℕ) :
    HasInjectionIn V (reqFamilyPool V X l) (aleph1In V) := by
  let PωX := ZFSet.prod ZFSet.omega.{u} X
  have hPωX : PωX ∈ V := prod_mem omega_mem hx
  let Amb := powersetIn V (ZFSet.prod (powersetIn V (powersetIn V PωX)) (aleph1In V))
  have hAmb : Amb ∈ V := powersetIn_mem (prod_mem (powersetIn_mem (powersetIn_mem hPωX))
    aleph1In_mem)
  have _ : ZFSet.omega.{u} ∈ V := omega_mem
  have _ : zfNat.{u} l ∈ V := zfNat_mem_Vbgl l
  have _ : aleph1In V ∈ V := aleph1In_mem
  have _ := hx
  have hadd := definable3_ordAdd (M := V)
  have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
  have hB : Definable3 V fun Y X' m ↦ Y = borel V X' m := def_borel
  have hB_m : ∀ m ∈ V, borel V X m ∈ V := fun _ hm ↦ borel_mem _ hx _ hm
  have hgood_def : Definable2 V fun m f ↦
      ∃ n ∈ V, n = ordAdd m (zfNat l) ∧ ∃ B ∈ V, B = borel V X n ∧
        IsInjection B (aleph1In V) f := by
    have hinj : Definable3 V fun f A C ↦ IsInjection A C f := by
      have hf : Definable3 V fun f A C ↦ ZFSet.IsFunc A C f := by
        have h1 : Definable3 V fun f A C ↦ ∀ z ∈ f, ∃ a ∈ A, ∃ c ∈ C, z = ZFSet.pair a c := by
          zfdef
        have h2 : Definable3 V fun f A C ↦
            ∀ a ∈ A, ∃ b ∈ C, ZFSet.pair a b ∈ f ∧
              ∀ b' ∈ C, ZFSet.pair a b' ∈ f → b' = b := by zfdef
        exact (h1.and h2).of_iff fun ρ _ ↦ ⟨fun ⟨hs, hu⟩ ↦
          ⟨fun z hz ↦ by
            obtain ⟨a, ha, c, hc, rfl⟩ := hs z hz
            exact ZFSet.pair_mem_prod.mpr ⟨ha, hc⟩,
           fun a ha ↦ by
            obtain ⟨b, hb, hab, huniq⟩ := hu a ha
            exact ⟨b, hab, fun b' hb' ↦ huniq b' (ZFSet.pair_mem_prod.mp (by
              obtain ⟨a', _, c', hc', he⟩ := hs _ hb'
              obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp he
              exact ZFSet.pair_mem_prod.mpr ⟨ha, hc'⟩)).2 hb'⟩⟩,
          fun ⟨hs, hu⟩ ↦ ⟨fun z hz ↦ by
            obtain ⟨a, ha, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
            exact ⟨a, ha, c, hc, rfl⟩,
           fun a ha ↦ by
            obtain ⟨b, hab, huniq⟩ := hu a ha
            exact ⟨b, (ZFSet.pair_mem_prod.mp (hs hab)).2, hab, fun b' _ hb' ↦ huniq b' hb'⟩⟩⟩
      have hi : Definable3 V fun f A C ↦
          ∀ a₁ ∈ A, ∀ a₂ ∈ A, ∀ b ∈ C, ZFSet.pair a₁ b ∈ f → ZFSet.pair a₂ b ∈ f → a₁ = a₂ := by
        zfdef
      exact (hf.and hi).of_iff fun _ _ ↦ Iff.rfl
    zfdef [hadd, hadd_m, hB, hB_m, hinj]
  obtain ⟨sel, hsel_m, hsel_f, hsel_spec⟩ :=
    exists_selector_of_definable omega_mem hAmb hgood_def fun m hm ↦ by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
      have hkl : ordAdd (zfNat k) (zfNat l) = zfNat (k + l) := ordAdd_zfNat k l
      have hkl_ω : zfNat.{u} (k + l) ∈ ZFSet.omega.{u} := zfNat_mem_omega (k + l)
      have hkl_V : zfNat.{u} (k + l) ∈ V := zfNat_mem_Vbgl (k + l)
      obtain ⟨f, hfm, hfi⟩ := borel_size_aleph1 hCH hx hkl_ω
      have hfAmb : f ∈ Amb := (mem_powersetIn (prod_mem (powersetIn_mem (powersetIn_mem hPωX))
        aleph1In_mem)).mpr ⟨hfm, fun z hz ↦ by
          obtain ⟨R, hR, α, hα, rfl⟩ := ZFSet.mem_prod.mp (hfi.1.1 hz)
          have hRm := TransitiveModel.trans (borel_mem _ hx _ hkl_V) hR
          have hsub : R ⊆ powersetIn V PωX := fun t ht ↦ by
            have htt := borel_sub hx hkl_V hR ht
            have htf := (mem_tuples hx hkl_ω).mp htt
            exact (mem_powersetIn hPωX).mpr
              ⟨TransitiveModel.trans (tuples_mem _ hx _ hkl_V) htt, fun w hw ↦ by
                obtain ⟨i, hi, x, hx', rfl⟩ := ZFSet.mem_prod.mp (htf.1 hw)
                exact ZFSet.pair_mem_prod.mpr
                  ⟨isOrdinal_omega.isTransitive _ hkl_ω hi, hx'⟩⟩
          exact ZFSet.pair_mem_prod.mpr
            ⟨(mem_powersetIn (powersetIn_mem hPωX)).mpr ⟨hRm, hsub⟩, hα⟩⟩
      exact ⟨f, hfAmb, _, hkl_V, hkl.symm, _, borel_mem _ hx _ hkl_V, rfl, hfi⟩
  let g := ZFSet.pairSep (fun p q ↦ ∃ m ∈ ZFSet.omega.{u}, ∃ R ∈ V,
    p = ZFSet.pair m R ∧ q = ZFSet.pair m (apply (apply sel m) R))
    (reqFamilyPool V X l) (ZFSet.prod ZFSet.omega.{u} (aleph1In V))
  have hgm : g ∈ V := by
    have _ := hsel_m
    exact pairSep_mem (by zfdef [def_app (V := V), app_mem (V := V)])
      (reqFamilyPool_mem hx l) (prod_mem omega_mem aleph1In_mem)
  have hgi : IsInjection (reqFamilyPool V X l) (ZFSet.prod ZFSet.omega.{u} (aleph1In V)) g := by
    refine ⟨⟨Filling.pairSep_subset, fun p hp ↦ ?_⟩, fun p₁ hp₁ p₂ hp₂ q _ h1 h2 ↦ ?_⟩
    · obtain ⟨k, R, hR, rfl⟩ := (mem_reqFamilyPool hx l).mp hp
      have hm : zfNat.{u} k ∈ ZFSet.omega.{u} := zfNat_mem_omega k
      obtain ⟨n', _, hkl, _, _, rfl, hfi⟩ := hsel_spec (zfNat k) hm
      have hfi' : IsInjection (borel V X (zfNat (k + l))) (aleph1In V) (apply sel (zfNat k)) := by
        rw [← ordAdd_zfNat k l, ← hkl]; exact hfi
      have hα : apply (apply sel (zfNat k)) R ∈ aleph1In V := apply_mem_codomain hfi'.1 hR
      refine ⟨ZFSet.pair (zfNat k) (apply (apply sel (zfNat k)) R),
        Filling.pair_mem_pairSep.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hm, hα⟩,
          zfNat k, hm, R, TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_Vbgl (k + l))) hR,
          rfl, rfl⟩,
        fun q hq ↦ ?_⟩
      obtain ⟨_, _, m', _, R', _, hpe, rfl⟩ := Filling.pair_mem_pairSep.mp hq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe; rfl
    · obtain ⟨_, _, m₁, hm₁, R₁, _, rfl, hq₁⟩ := Filling.pair_mem_pairSep.mp h1
      obtain ⟨_, _, m₂, hm₂, R₂, _, rfl, hq₂⟩ := Filling.pair_mem_pairSep.mp h2
      obtain ⟨rfl, hαeq⟩ := ZFSet.pair_inj.mp (hq₁.symm.trans hq₂)
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm₁
      obtain ⟨_, _, hkl, _, _, rfl, hfi⟩ := hsel_spec (zfNat k) hm₁
      obtain ⟨k₁, R₁', hR₁', he₁⟩ := (mem_reqFamilyPool hx l).mp hp₁
      obtain ⟨k₂, R₂', hR₂', he₂⟩ := (mem_reqFamilyPool hx l).mp hp₂
      obtain ⟨hk₁, rfl⟩ := ZFSet.pair_inj.mp he₁
      obtain ⟨hk₂, rfl⟩ := ZFSet.pair_inj.mp he₂
      have hk₁' : k₁ = k := zfNat_injective hk₁.symm
      have hk₂' : k₂ = k := zfNat_injective hk₂.symm
      have hR₁'' : R₁ ∈ borel V X (zfNat (k + l)) := hk₁' ▸ hR₁'
      have hR₂'' : R₂ ∈ borel V X (zfNat (k + l)) := hk₂' ▸ hR₂'
      have hfi' : IsInjection (borel V X (zfNat (k + l))) (aleph1In V) (apply sel (zfNat k)) := by
        rw [← ordAdd_zfNat k l, ← hkl]; exact hfi
      have hαm := apply_mem_codomain hfi'.1 hR₁''
      rw [hfi'.2 R₁ hR₁'' R₂ hR₂'' _ hαm
        (CaptureVertices.graph hfi'.1 hR₁'') (hαeq ▸ CaptureVertices.graph hfi'.1 hR₂'')]
  exact hasInjectionIn_trans (reqFamilyPool_mem hx l)
    (prod_mem omega_mem aleph1In_mem) aleph1In_mem ⟨g, hgm, hgi⟩ omega_prod_aleph1_inj

/-! ### 2. Surjective `aleph1In V`-enumeration of `reqFamilyPool V X l` -/

/-- Under `CHIn V`, there is a surjection `e : aleph1In V → reqFamilyPool V X l` in `V`. -/
theorem exists_reqFamilyPool_enum (hCH : CHIn V) (hx : X ∈ V) (l : ℕ) :
    ∃ e ∈ V, ZFSet.IsFunc (aleph1In V) (reqFamilyPool V X l) e ∧
      ∀ p ∈ reqFamilyPool V X l, ∃ α ∈ aleph1In V, apply e α = p := by
  obtain ⟨f, hfm, hfi⟩ := reqFamilyPool_size_aleph1 hCH hx l
  have hRm := reqFamilyPool_mem hx l
  let d₀ := ZFSet.pair (zfNat 0) ∅
  have hd₀ : d₀ ∈ reqFamilyPool V X l :=
    (mem_reqFamilyPool hx l).mpr ⟨0, ∅, by
      simpa [Nat.zero_add] using (borel_closed hx (zfNat_mem_Vbgl l)).empty, rfl⟩
  have hd₀m := TransitiveModel.trans hRm hd₀
  have hdef : Definable2 V fun α p ↦
      (∃ q ∈ reqFamilyPool V X l, ZFSet.pair q α ∈ f ∧ p = q) ∨
      ((¬ ∃ q ∈ reqFamilyPool V X l, ZFSet.pair q α ∈ f) ∧ p = d₀) := by
    have _ := hRm; have _ := hfm; have _ := hd₀m; zfdef
  let e := ZFSet.pairSep (fun α p ↦
      (∃ q ∈ reqFamilyPool V X l, ZFSet.pair q α ∈ f ∧ p = q) ∨
      ((¬ ∃ q ∈ reqFamilyPool V X l, ZFSet.pair q α ∈ f) ∧ p = d₀))
    (aleph1In V) (reqFamilyPool V X l)
  have hem : e ∈ V := pairSep_mem hdef aleph1In_mem hRm
  have hef : ZFSet.IsFunc (aleph1In V) (reqFamilyPool V X l) e := by
    refine ⟨Filling.pairSep_subset, fun α hα ↦ ?_⟩
    by_cases h : ∃ q ∈ reqFamilyPool V X l, ZFSet.pair q α ∈ f
    · obtain ⟨q, hq, hqf⟩ := h
      refine ⟨q, Filling.pair_mem_pairSep.mpr ⟨hα, hq, .inl ⟨q, hq, hqf, rfl⟩⟩, fun p hp ↦ ?_⟩
      rcases (Filling.pair_mem_pairSep.mp hp).2.2 with ⟨q', hq', hq'f, rfl⟩ | ⟨hn, _⟩
      · exact hfi.2 _ hq' _ hq α hα hq'f hqf
      · exact (hn ⟨q, hq, hqf⟩).elim
    · refine ⟨d₀, Filling.pair_mem_pairSep.mpr ⟨hα, hd₀, .inr ⟨h, rfl⟩⟩, fun p hp ↦ ?_⟩
      rcases (Filling.pair_mem_pairSep.mp hp).2.2 with ⟨q', hq', hq'f, _⟩ | ⟨_, rfl⟩
      · exact (h ⟨q', hq', hq'f⟩).elim
      · rfl
  refine ⟨e, hem, hef, fun p hp ↦ ?_⟩
  let α := apply f p
  have hα : α ∈ aleph1In V := apply_mem_codomain hfi.1 hp
  refine ⟨α, hα, apply_eq_of_mem (isFunction_of_isFunc hef)
    (Filling.pair_mem_pairSep.mpr ⟨hα, hp, .inl ⟨p, hp, CaptureVertices.graph hfi.1 hp, rfl⟩⟩)⟩

/-! ### 3. `def_borelReqFIP_zero`, `BorelChoiceOp`, and `exists_borelChoiceOp` -/

/-- First-order definability of `𝒞 ⊆ reqFamilyPool V X l ∧ BorelReqFIP alg 0 𝒞`. -/
theorem def_borelReqFIP_zero (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V)
    (hsec : Sections V X) {l : ℕ} {B : ZFSet.{u}}
    (hBm : B ∈ V) (hBsub : B ⊆ tuples V X (zfNat l))
    (hpos_ext : ∀ (m : ℕ) (R : ZFSet.{u}), R ∈ borel V X (zfNat (m + l)) →
      ∃ D₀ ∈ V, D₀ ⊆ X ∧ IsCountableIn V D₀ ∧
        ∀ x ∈ tuples V X (zfNat m),
          Positive V X (zfNat l) (ZFSet.sep (fun z ↦ concatTuple m l x z ∈ R) B) ↔
            ∃ y ∈ B, Distinct (zfNat l) y ∧
              CaptureVertices.Avoids (zfNat l) y D₀ ∧
              (∀ i ∈ zfNat m, ∀ j ∈ zfNat l, apply x i ≠ apply y j) ∧
              concatTuple m l x y ∈ R)
    (hBb : B ∈ borel V X (zfNat l) := by assumption) :
    Definable1 V fun 𝒞 ↦
      𝒞 ⊆ reqFamilyPool V X l ∧
      BorelReqFIP (borelConeAlg hx hreals hsec hBm hBsub hpos_ext hBb) 0 𝒞 := by
  have _ : ZFSet.omega.{u} ∈ V := omega_mem
  have _ : zfNat.{u} l ∈ V := zfNat_mem_Vbgl l
  have _ : tuples V X (zfNat l) ∈ V := tuples_mem _ hx _ (zfNat_mem_Vbgl l)
  have _ := hBm
  have _ : reqFamilyPool V X l ∈ V := reqFamilyPool_mem hx l
  have _ : powersetIn V X ∈ V := powersetIn_mem hx
  have _ := hx
  have hcnt := definable1_isCountableIn (M := V)
  have hdist : Definable1 V (Distinct (zfNat l)) := by
    unfold Distinct; zfdef [def_app (V := V), app_mem (V := V)]
  have hav : Definable2 V (CaptureVertices.Avoids (zfNat l)) := by
    unfold CaptureVertices.Avoids; zfdef [def_app (V := V), app_mem (V := V)]
  have hdef' : Definable1 V fun 𝒞 ↦
      𝒞 ⊆ reqFamilyPool V X l ∧
      ∀ len ∈ ZFSet.omega.{u}, ∀ seq ∈ V,
        (∀ i ∈ len, ∃ m ∈ ZFSet.omega.{u}, ∃ R ∈ V, ∃ u ∈ V,
          ZFSet.pair m R ∈ 𝒞 ∧
          u ∈ tuples V X m ∧
          ZFSet.pair i (ZFSet.pair (ZFSet.pair m R) u) ∈ seq) →
        (∀ i ∈ len, ∀ v₁ ∈ V, ∀ v₂ ∈ V,
          ZFSet.pair i v₁ ∈ seq → ZFSet.pair i v₂ ∈ seq → v₁ = v₂) →
        ∀ D ∈ powersetIn V X, IsCountableIn V D →
          ∃ z ∈ B, Distinct (zfNat l) z ∧ CaptureVertices.Avoids (zfNat l) z D ∧
            ∀ i ∈ len, ∀ m ∈ ZFSet.omega.{u}, ∀ R ∈ V, ∀ u ∈ V,
              ZFSet.pair i (ZFSet.pair (ZFSet.pair m R) u) ∈ seq →
              ∀ ml ∈ V, ml = ordAdd m (zfNat l) →
              ∀ t ∈ tuples V X ml,
                (∀ p ∈ m, apply t p = apply u p) →
                (∀ q ∈ zfNat.{u} l, ∀ mq ∈ V, mq = ordAdd m q → apply t mq = apply z q) →
                t ∈ R := by
    have hadd := definable3_ordAdd (M := V)
    have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
    have hT := def_tuples_eq hx
    have hTm : ∀ m ∈ V, tuples V X m ∈ V := fun _ hm ↦ tuples_mem _ hx _ hm
    zfdef [hadd, hadd_m, hT, hTm, hcnt, hdist, hav, def_app (V := V), app_mem (V := V)]
  exact hdef'.of_iff fun ρ hρ ↦ and_congr_right fun hsub ↦ by
    have hmem_req : ∀ p ∈ ρ 0, ∃ m : ℕ, ∃ R ∈ borel V X (zfNat (0 + m + l)),
        p = ZFSet.pair (zfNat m) R := fun p hp ↦ by
      obtain ⟨m, R, hR, rfl⟩ := (mem_reqFamilyPool hx l).mp (hsub hp)
      exact ⟨m, R, by simpa [Nat.zero_add] using hR, rfl⟩
    have h0t : (∅ : ZFSet.{u}) ∈ tuples V X (zfNat 0) :=
      (mem_tuples hx (zfNat_mem_omega 0)).mpr ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
        fun i hi ↦ (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim⟩
    have hct_spec : ∀ (m : ℕ) {u z : ZFSet.{u}},
        u ∈ tuples V X (zfNat m) → z ∈ tuples V X (zfNat l) →
        ∀ t ∈ tuples V X (ordAdd (zfNat m) (zfNat l)),
          ((∀ p ∈ zfNat.{u} m, apply t p = apply u p) ∧
           (∀ q ∈ zfNat.{u} l, apply t (ordAdd (zfNat m) q) = apply z q)) ↔
          t = concatTuple m l u z := by
      intro m u z hu hz t ht
      rw [ordAdd_zfNat] at ht
      have hct := concatTuple_mem_tuples hx hu hz
      constructor
      · rintro ⟨h1, h2⟩
        refine func_ext ((mem_tuples hx (zfNat_mem_omega (m + l))).mp ht)
          ((mem_tuples hx (zfNat_mem_omega (m + l))).mp hct) fun idx hidx ↦ ?_
        obtain ⟨s, rfl⟩ := index_cases hidx
        change apply t (zfNat s.val) = apply (zfFinSeq (m + l) fun j : Fin (m + l) ↦
          if j.val < m then apply u (zfNat j.val) else apply z (zfNat (j.val - m))) (zfNat s.val)
        rw [tuple_apply _ s]
        by_cases hlt : s.val < m
        · rw [ite_eq_left hlt]; exact h1 (zfNat s.val) (index_mem ⟨s.val, hlt⟩)
        · rw [ite_eq_right hlt]
          have hq := h2 (zfNat (s.val - m)) (index_mem ⟨s.val - m, by omega⟩)
          rwa [ordAdd_zfNat, show m + (s.val - m) = s.val by omega] at hq
      · rintro rfl
        refine ⟨fun p hp ↦ ?_, fun q hq ↦ ?_⟩
        · obtain ⟨s, rfl⟩ := index_cases hp
          change apply (zfFinSeq (m + l) fun j : Fin (m + l) ↦
            if j.val < m then apply u (zfNat j.val) else apply z (zfNat (j.val - m)))
            (zfNat s.val) = _
          rw [tuple_apply (i := ⟨s.val, by omega⟩), ite_eq_left s.isLt]
        · obtain ⟨s, rfl⟩ := index_cases hq
          rw [ordAdd_zfNat]
          change apply (zfFinSeq (m + l) fun j : Fin (m + l) ↦
            if j.val < m then apply u (zfNat j.val) else apply z (zfNat (j.val - m)))
            (zfNat (m + s.val)) = _
          rw [tuple_apply (i := ⟨m + s.val, by omega⟩), ite_eq_right (by omega : ¬ m + s.val < m)]
          congr 1; exact congrArg zfNat (by dsimp; omega)
    constructor
    · intro hall
      refine ⟨hmem_req, fun s hs a ha ↦ ?_⟩
      have ha0 : a = ∅ := ZFSet.ext fun w ↦ ⟨fun hw ↦ by
        obtain ⟨i, hi, _, _, rfl⟩ := ZFSet.mem_prod.mp
          (((mem_tuples hx (zfNat_mem_omega 0)).mp ha).1 hw)
        exact (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim,
        fun hw ↦ (ZFSet.notMem_empty w hw).elim⟩
      subst ha0
      let seqF : Fin s.length → ZFSet.{u} := fun i ↦
        ZFSet.pair (ZFSet.pair (zfNat s[i.val].1) s[i.val].2.1) s[i.val].2.2
      let seq := zfFinSeq s.length seqF
      have hseq_m : seq ∈ V := zfFinSeq_mem_Vbgl fun i ↦ by
        have hmem := hs s[i.val] (List.getElem_mem i.isLt)
        exact pair_mem (TransitiveModel.trans (hρ 0) hmem.1)
          (TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_Vbgl s[i.val].1)) hmem.2)
      have hseq_ok : ∀ i ∈ zfNat s.length, ∃ m ∈ ZFSet.omega.{u}, ∃ R ∈ V, ∃ u ∈ V,
          ZFSet.pair m R ∈ ρ 0 ∧ u ∈ tuples V X m ∧
          ZFSet.pair i (ZFSet.pair (ZFSet.pair m R) u) ∈ seq := fun i hi ↦ by
        obtain ⟨j, rfl⟩ := index_cases hi
        have hm := hs s[j.val] (List.getElem_mem j.isLt)
        have hRm : s[j.val].2.1 ∈ V := by
          obtain ⟨m', R', hR', hpe⟩ := hmem_req _ hm.1
          obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hpe
          have h1' : s[j.val].1 = m' := zfNat_injective h1
          subst h1'; rw [h2]
          exact TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_Vbgl (0 + s[j.val].1 + l))) hR'
        exact ⟨zfNat s[j.val].1, zfNat_mem_omega _, s[j.val].2.1, hRm, s[j.val].2.2,
          TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_Vbgl s[j.val].1)) hm.2,
          hm.1, hm.2, mem_zfFinSeq_pair seqF j⟩
      have hseq_uniq : ∀ i ∈ zfNat s.length, ∀ v₁ ∈ V, ∀ v₂ ∈ V,
          ZFSet.pair i v₁ ∈ seq → ZFSet.pair i v₂ ∈ seq → v₁ = v₂ := fun i hi v₁ _ v₂ _ h1 h2 ↦ by
        obtain ⟨j, rfl⟩ := index_cases hi
        exact uniq_zfFinSeq seqF j v₁ v₂ h1 h2
      intro D hDm hDX hDc
      obtain ⟨z, hzB, hzd, hza, hzs⟩ := hall (zfNat s.length) (zfNat_mem_omega s.length) seq hseq_m
        hseq_ok hseq_uniq D ((mem_powersetIn hx).mpr ⟨hDm, hDX⟩) hDc
      refine ⟨z, hBsub hzB, hzd, hza, ZFSet.mem_sep.mpr ⟨hzB, ZFSet.mem_sep.mpr
        ⟨by simpa [Nat.zero_add, concatTuple_zero_left_bgl hx (hBsub hzB)] using hBsub hzB,
         fun e he ↦ ?_⟩⟩⟩
      obtain ⟨j, hj, rfl⟩ := List.getElem_of_mem he
      have hu := (hs s[j] (List.getElem_mem hj)).2
      have hRm : s[j].2.1 ∈ V := by
        obtain ⟨m', R', hR', hpe⟩ := hmem_req _ (hs s[j] (List.getElem_mem hj)).1
        obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hpe
        have h1' : s[j].1 = m' := zfNat_injective h1
        subst h1'; rw [h2]
        exact TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_Vbgl (0 + s[j].1 + l))) hR'
      have hres := hzs (zfNat j) (index_mem ⟨j, hj⟩) (zfNat s[j].1) (zfNat_mem_omega _)
        s[j].2.1 hRm s[j].2.2
        (TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_Vbgl s[j].1)) hu)
        (mem_zfFinSeq_pair seqF ⟨j, hj⟩)
        (ordAdd (zfNat s[j].1) (zfNat l)) (ordAdd_mem (zfNat_mem_Vbgl s[j].1) (zfNat_mem_Vbgl l))
        rfl (concatTuple s[j].1 l s[j].2.2 z)
        (by rw [ordAdd_zfNat]; exact concatTuple_mem_tuples hx hu (hBsub hzB))
        ((hct_spec s[j].1 hu (hBsub hzB) _
          (by rw [ordAdd_zfNat]; exact concatTuple_mem_tuples hx hu (hBsub hzB))).mpr rfl).1
        (fun q hq mq _ hmq ↦ by
          subst hmq
          exact ((hct_spec s[j].1 hu (hBsub hzB) _
            (by rw [ordAdd_zfNat]; exact concatTuple_mem_tuples hx hu (hBsub hzB))).mpr rfl).2 q hq)
      simpa [Nat.zero_add, concatTuple_zero_left_bgl hx hu,
        concatTuple_zero_left_bgl hx (hBsub hzB), tail_zero_eq_bgl' hx (hBsub hzB)] using hres
    · intro hfip len hlen seq hseq_m hseq_ok hseq_uniq D hDP hDc
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hlen
      have hpick : ∀ i : Fin k, ∃ e : Σ _ : ℕ, ZFSet.{u} × ZFSet.{u},
          ZFSet.pair (zfNat e.1) e.2.1 ∈ ρ 0 ∧ e.2.2 ∈ tuples V X (zfNat e.1) ∧
          ZFSet.pair (zfNat i.val) (ZFSet.pair (ZFSet.pair (zfNat e.1) e.2.1) e.2.2) ∈ seq := by
        intro i
        obtain ⟨m, hmω, R, _, u, _, hmR, hu, hps⟩ := hseq_ok (zfNat i.val) (index_mem i)
        obtain ⟨m', rfl⟩ := mem_omega_iff.mp hmω
        exact ⟨⟨m', R, u⟩, hmR, hu, hps⟩
      let s := List.ofFn fun i : Fin k ↦ (hpick i).choose
      have hs : ∀ e ∈ s, ZFSet.pair (zfNat e.1) e.2.1 ∈ ρ 0 ∧ e.2.2 ∈ tuples V X (zfNat e.1) := by
        intro e he; obtain ⟨i, rfl⟩ := List.mem_ofFn.mp he
        exact ⟨(hpick i).choose_spec.1, (hpick i).choose_spec.2.1⟩
      obtain ⟨hDm, hDX⟩ := (mem_powersetIn hx).mp hDP
      obtain ⟨z, hzt, hzd, hza, hzS⟩ := hfip.2 s hs ∅ h0t D hDm hDX hDc
      obtain ⟨hzB, hzall⟩ := ZFSet.mem_sep.mp hzS
      refine ⟨z, hzB, hzd, hza, fun i hi m hmω R hRm u hum hps ml _ hml t ht h1 h2 ↦ ?_⟩
      subst hml
      obtain ⟨j, rfl⟩ := index_cases hi
      have he_ps := (hpick j).choose_spec.2.2
      have hpair_m := pair_mem (pair_mem (TransitiveModel.trans omega_mem hmω) hRm) hum
      have hpair_c := pair_mem
        (TransitiveModel.trans (hρ 0) (hpick j).choose_spec.1)
        (TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_Vbgl _)) (hpick j).choose_spec.2.1)
      have hv_eq := hseq_uniq (zfNat j.val) (index_mem j) _ hpair_m _ hpair_c hps he_ps
      obtain ⟨hpm, hu_eq⟩ := ZFSet.pair_inj.mp hv_eq
      obtain ⟨hm_eq, hR_eq⟩ := ZFSet.pair_inj.mp hpm
      subst hm_eq hR_eq hu_eq
      have h2' : ∀ q ∈ zfNat.{u} l, apply t (ordAdd (zfNat (hpick j).choose.1) q) = apply z q :=
        fun q hq ↦ h2 q hq (ordAdd (zfNat (hpick j).choose.1) q)
          (ordAdd_mem (TransitiveModel.trans omega_mem hmω)
            (TransitiveModel.trans omega_mem
              (isOrdinal_omega.isTransitive _ (zfNat_mem_omega l) hq))) rfl
      rw [(hct_spec (hpick j).choose.1 (hpick j).choose_spec.2.1 hzt t ht).mp ⟨h1, h2'⟩]
      have hm_j := (ZFSet.mem_sep.mp hzall).2 (hpick j).choose (List.mem_ofFn.mpr ⟨j, rfl⟩)
      simpa [Nat.zero_add, concatTuple_zero_left_bgl hx (hpick j).choose_spec.2.1,
        concatTuple_zero_left_bgl hx hzt, tail_zero_eq_bgl' hx hzt] using hm_j

/-- Complete `ω₁`-recursive `Φ`-equipped Borel guide over `borelConeAlg` at `r = 0`. -/
structure BorelChoiceOp (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u})
    (l : ℕ) (B 𝒞₀ : ZFSet.{u}) where
  /-- Choice operator `Φ m : borel V X (m + l) → borel V X m` for every `m : ℕ`. -/
  Φ : ℕ → ZFSet.{u}
  /-- Each `Φ m` lies in `V`. -/
  Φ_mem : ∀ m : ℕ, Φ m ∈ V
  /-- Each `Φ m` is a function `borel V X (m + l) → borel V X m`. -/
  Φ_func : ∀ m : ℕ, ZFSet.IsFunc (borel V X (zfNat (m + l))) (borel V X (zfNat m)) (Φ m)
  /-- Accumulated request family `𝒞 ∈ V`. -/
  𝒞 : ZFSet.{u}
  /-- Membership of `𝒞` in `V`. -/
  𝒞_mem : 𝒞 ∈ V
  /-- `𝒞` extends the initial request family `𝒞₀`. -/
  𝒞₀_sub : 𝒞₀ ⊆ 𝒞
  /-- Every entry of `𝒞` lies in `reqFamilyPool V X l`. -/
  𝒞_sub_pool : 𝒞 ⊆ reqFamilyPool V X l
  /-- `𝒞` contains `(zfNat m, signedFiber V X m l R (apply (Φ m) R))` for all `m, R`. -/
  𝒞_has : ∀ m : ℕ, ∀ R ∈ borel V X (zfNat (m + l)),
    ZFSet.pair (zfNat m) (signedFiber V X m l R (apply (Φ m) R)) ∈ 𝒞
  /-- Every finite subset of `𝒞` satisfies positive intersection on `B`. -/
  𝒞_fip : ∀ (s : List (Σ _ : ℕ, ZFSet.{u} × ZFSet.{u})),
    (∀ e ∈ s, ZFSet.pair (zfNat e.1) e.2.1 ∈ 𝒞 ∧ e.2.2 ∈ tuples V X (zfNat e.1)) →
    Positive V X (zfNat l) (ZFSet.sep (fun z ↦ ∀ e ∈ s,
      concatTuple e.1 l e.2.2 z ∈ e.2.1) B)

/-- At arity `m = 0`, `BorelChoiceOp` yields a maximal `IsBorelUltra V X l B`. -/
theorem BorelChoiceOp.ultra_zero {hx : X ∈ V} {l : ℕ} {B 𝒞₀ : ZFSet.{u}}
    (hB : B ∈ positives V X (zfNat l))
    (op : BorelChoiceOp V X l B 𝒞₀) :
    IsBorelUltra V X (zfNat l) B
      (ZFSet.sep (fun A ↦ (∅ : ZFSet.{u}) ∈ apply (op.Φ 0) A)
        (ZFSet.sep (fun A ↦ A ⊆ B) (positives V X (zfNat l)))) := by
  have h0t : (∅ : ZFSet.{u}) ∈ tuples V X (zfNat 0) :=
    (mem_tuples hx (zfNat_mem_omega 0)).mpr ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun i hi ↦ (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim⟩
  have hsf_iff : ∀ A ∈ borel V X (zfNat l), ∀ z ∈ tuples V X (zfNat l),
      z ∈ signedFiber V X 0 l A (apply (op.Φ 0) A) ↔
        ((∅ : ZFSet.{u}) ∈ apply (op.Φ 0) A ↔ z ∈ A) := fun A _ z hz ↦ by
    have h := mem_signedFiber_concat hx (m := 0) (ext := l) (R := A)
      (Φ := apply (op.Φ 0) A) h0t hz
    simpa [concatTuple_zero_left_bgl hx hz] using h
  have hBsub : B ⊆ tuples V X (zfNat l) :=
    borel_sub hx (zfNat_mem_Vbgl l) (mem_positives.mp hB).1
  have hB0 : B ∈ borel V X (zfNat (0 + l)) := by simpa [Nat.zero_add] using (mem_positives.mp hB).1
  refine ⟨⟨fun A hA ↦ ⟨(ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hA).1).1,
      (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hA).1).2⟩, ?_, ?_, ?_⟩, ?_⟩
  · refine ZFSet.mem_sep.mpr ⟨ZFSet.mem_sep.mpr ⟨hB, fun _ h ↦ h⟩, ?_⟩
    by_contra hnot
    let eB : Σ _ : ℕ, ZFSet.{u} × ZFSet.{u} := ⟨0, signedFiber V X 0 l B (apply (op.Φ 0) B), ∅⟩
    have hpos := op.𝒞_fip [eB] fun e he ↦ by
      simp only [List.mem_singleton] at he; subst he
      exact ⟨op.𝒞_has 0 B hB0, h0t⟩
    obtain ⟨z, _, _, _, hz⟩ := hpos ∅ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
    obtain ⟨hzB, hall⟩ := ZFSet.mem_sep.mp hz
    have hm := hall eB (List.mem_singleton_self _)
    dsimp only [eB] at hm
    rw [concatTuple_zero_left_bgl hx (hBsub hzB),
      hsf_iff B (mem_positives.mp hB).1 z (hBsub hzB)] at hm
    exact hnot (hm.mpr hzB)
  · intro A₁ h₁ A₂ h₂
    obtain ⟨h1', h1Φ⟩ := ZFSet.mem_sep.mp h₁
    obtain ⟨h1p, h1B⟩ := ZFSet.mem_sep.mp h1'
    obtain ⟨h2', h2Φ⟩ := ZFSet.mem_sep.mp h₂
    obtain ⟨h2p, _⟩ := ZFSet.mem_sep.mp h2'
    have h1b0 : A₁ ∈ borel V X (zfNat (0 + l)) := by
      simpa [Nat.zero_add] using (mem_positives.mp h1p).1
    have h2b0 : A₂ ∈ borel V X (zfNat (0 + l)) := by
      simpa [Nat.zero_add] using (mem_positives.mp h2p).1
    let e₁ : Σ _ : ℕ, ZFSet.{u} × ZFSet.{u} := ⟨0, signedFiber V X 0 l A₁ (apply (op.Φ 0) A₁), ∅⟩
    let e₂ : Σ _ : ℕ, ZFSet.{u} × ZFSet.{u} := ⟨0, signedFiber V X 0 l A₂ (apply (op.Φ 0) A₂), ∅⟩
    have hpos := op.𝒞_fip [e₁, e₂] fun e he ↦ by
      simp only [List.mem_cons, List.mem_nil_iff, or_false] at he
      rcases he with rfl | rfl
      · exact ⟨op.𝒞_has 0 A₁ h1b0, h0t⟩
      · exact ⟨op.𝒞_has 0 A₂ h2b0, h0t⟩
    have hsub12 : ZFSet.sep (fun z ↦ ∀ e ∈ [e₁, e₂],
        concatTuple e.1 l e.2.2 z ∈ e.2.1) B ⊆ A₁ ∩ A₂ := fun z hz ↦ by
      obtain ⟨hzB, hall⟩ := ZFSet.mem_sep.mp hz
      have hm1 := hall e₁ (by simp)
      have hm2 := hall e₂ (by simp)
      dsimp only [e₁, e₂] at hm1 hm2
      rw [concatTuple_zero_left_bgl hx (hBsub hzB),
        hsf_iff A₁ (mem_positives.mp h1p).1 z (hBsub hzB)] at hm1
      rw [concatTuple_zero_left_bgl hx (hBsub hzB),
        hsf_iff A₂ (mem_positives.mp h2p).1 z (hBsub hzB)] at hm2
      exact ZFSet.mem_inter.mpr ⟨hm1.mp h1Φ, hm2.mp h2Φ⟩
    have h12p : A₁ ∩ A₂ ∈ positives V X (zfNat l) :=
      mem_positives.mpr ⟨borel_inter hx (zfNat_mem_Vbgl l)
        (mem_positives.mp h1p).1 (mem_positives.mp h2p).1, positive_mono hpos hsub12⟩
    have h12b0 : A₁ ∩ A₂ ∈ borel V X (zfNat (0 + l)) := by
      simpa [Nat.zero_add] using (mem_positives.mp h12p).1
    refine ZFSet.mem_sep.mpr
      ⟨ZFSet.mem_sep.mpr ⟨h12p, fun _ hx ↦ h1B (ZFSet.mem_inter.mp hx).1⟩, ?_⟩
    by_contra hnot
    let e₃ : Σ _ : ℕ, ZFSet.{u} × ZFSet.{u} :=
      ⟨0, signedFiber V X 0 l (A₁ ∩ A₂) (apply (op.Φ 0) (A₁ ∩ A₂)), ∅⟩
    have hpos3 := op.𝒞_fip [e₁, e₂, e₃] fun e he ↦ by
      simp only [List.mem_cons, List.mem_nil_iff, or_false] at he
      rcases he with rfl | rfl | rfl
      · exact ⟨op.𝒞_has 0 A₁ h1b0, h0t⟩
      · exact ⟨op.𝒞_has 0 A₂ h2b0, h0t⟩
      · exact ⟨op.𝒞_has 0 (A₁ ∩ A₂) h12b0, h0t⟩
    obtain ⟨z, _, _, _, hz⟩ := hpos3 ∅ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
    obtain ⟨hzB, hall⟩ := ZFSet.mem_sep.mp hz
    have hm1 := hall e₁ (by simp)
    have hm2 := hall e₂ (by simp)
    have hm3 := hall e₃ (by simp)
    dsimp only [e₁, e₂, e₃] at hm1 hm2 hm3
    rw [concatTuple_zero_left_bgl hx (hBsub hzB),
      hsf_iff A₁ (mem_positives.mp h1p).1 z (hBsub hzB)] at hm1
    rw [concatTuple_zero_left_bgl hx (hBsub hzB),
      hsf_iff A₂ (mem_positives.mp h2p).1 z (hBsub hzB)] at hm2
    rw [concatTuple_zero_left_bgl hx (hBsub hzB),
      hsf_iff (A₁ ∩ A₂) (mem_positives.mp h12p).1 z (hBsub hzB)] at hm3
    exact hnot (hm3.mpr (ZFSet.mem_inter.mpr ⟨hm1.mp h1Φ, hm2.mp h2Φ⟩))
  · intro A₁ h₁ A₂ h2p h2B h12
    obtain ⟨h1', h1Φ⟩ := ZFSet.mem_sep.mp h₁
    obtain ⟨h1p, _⟩ := ZFSet.mem_sep.mp h1'
    have h1b0 : A₁ ∈ borel V X (zfNat (0 + l)) := by
      simpa [Nat.zero_add] using (mem_positives.mp h1p).1
    have h2b0 : A₂ ∈ borel V X (zfNat (0 + l)) := by
      simpa [Nat.zero_add] using (mem_positives.mp h2p).1
    refine ZFSet.mem_sep.mpr ⟨ZFSet.mem_sep.mpr ⟨h2p, h2B⟩, ?_⟩
    by_contra hnot
    let e₁ : Σ _ : ℕ, ZFSet.{u} × ZFSet.{u} := ⟨0, signedFiber V X 0 l A₁ (apply (op.Φ 0) A₁), ∅⟩
    let e₂ : Σ _ : ℕ, ZFSet.{u} × ZFSet.{u} := ⟨0, signedFiber V X 0 l A₂ (apply (op.Φ 0) A₂), ∅⟩
    have hpos := op.𝒞_fip [e₁, e₂] fun e he ↦ by
      simp only [List.mem_cons, List.mem_nil_iff, or_false] at he
      rcases he with rfl | rfl
      · exact ⟨op.𝒞_has 0 A₁ h1b0, h0t⟩
      · exact ⟨op.𝒞_has 0 A₂ h2b0, h0t⟩
    obtain ⟨z, _, _, _, hz⟩ := hpos ∅ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
    obtain ⟨hzB, hall⟩ := ZFSet.mem_sep.mp hz
    have hm1 := hall e₁ (by simp)
    have hm2 := hall e₂ (by simp)
    dsimp only [e₁, e₂] at hm1 hm2
    rw [concatTuple_zero_left_bgl hx (hBsub hzB),
      hsf_iff A₁ (mem_positives.mp h1p).1 z (hBsub hzB)] at hm1
    rw [concatTuple_zero_left_bgl hx (hBsub hzB),
      hsf_iff A₂ (mem_positives.mp h2p).1 z (hBsub hzB)] at hm2
    exact hnot (hm2.mpr (h12 (hm1.mp h1Φ)))
  · intro A hAp hAB
    by_cases hAΦ : (∅ : ZFSet.{u}) ∈ apply (op.Φ 0) A
    · exact .inl (ZFSet.mem_sep.mpr ⟨ZFSet.mem_sep.mpr ⟨hAp, hAB⟩, hAΦ⟩)
    · right
      have hAb0 : A ∈ borel V X (zfNat (0 + l)) := by
        simpa [Nat.zero_add] using (mem_positives.mp hAp).1
      have hdiff_b : B \ A ∈ borel V X (zfNat l) := by
        have hEq : B \ A = B ∩ (tuples V X (zfNat l) \ A) := ZFSet.ext fun z ↦ by
          simp only [ZFSet.mem_sdiff, ZFSet.mem_inter]
          exact ⟨fun ⟨hb, hn⟩ ↦ ⟨hb, hBsub hb, hn⟩, fun ⟨hb, _, hn⟩ ↦ ⟨hb, hn⟩⟩
        rw [hEq]
        exact borel_inter hx (zfNat_mem_Vbgl l) (mem_positives.mp hB).1
          ((borel_closed hx (zfNat_mem_Vbgl l)).compl A (mem_positives.mp hAp).1)
      have hdiff_b0 : B \ A ∈ borel V X (zfNat (0 + l)) := by simpa [Nat.zero_add] using hdiff_b
      let eA : Σ _ : ℕ, ZFSet.{u} × ZFSet.{u} := ⟨0, signedFiber V X 0 l A (apply (op.Φ 0) A), ∅⟩
      have hpos := op.𝒞_fip [eA] fun e he ↦ by
        simp only [List.mem_singleton] at he; subst he
        exact ⟨op.𝒞_has 0 A hAb0, h0t⟩
      have hsub_d : ZFSet.sep (fun z ↦ ∀ e ∈ [eA],
          concatTuple e.1 l e.2.2 z ∈ e.2.1) B ⊆ B \ A := fun z hz ↦ by
        obtain ⟨hzB, hall⟩ := ZFSet.mem_sep.mp hz
        have hm := hall eA (List.mem_singleton_self _)
        dsimp only [eA] at hm
        rw [concatTuple_zero_left_bgl hx (hBsub hzB),
          hsf_iff A (mem_positives.mp hAp).1 z (hBsub hzB)] at hm
        exact ZFSet.mem_sdiff.mpr ⟨hzB, mt hm.mpr hAΦ⟩
      have hdp : B \ A ∈ positives V X (zfNat l) :=
        mem_positives.mpr ⟨hdiff_b, positive_mono hpos hsub_d⟩
      refine ZFSet.mem_sep.mpr ⟨ZFSet.mem_sep.mpr ⟨hdp, fun _ hz ↦ (ZFSet.mem_sdiff.mp hz).1⟩, ?_⟩
      by_contra hnot
      let eD : Σ _ : ℕ, ZFSet.{u} × ZFSet.{u} :=
        ⟨0, signedFiber V X 0 l (B \ A) (apply (op.Φ 0) (B \ A)), ∅⟩
      have hpos2 := op.𝒞_fip [eA, eD] fun e he ↦ by
        simp only [List.mem_cons, List.mem_nil_iff, or_false] at he
        rcases he with rfl | rfl
        · exact ⟨op.𝒞_has 0 A hAb0, h0t⟩
        · exact ⟨op.𝒞_has 0 (B \ A) hdiff_b0, h0t⟩
      obtain ⟨z, _, _, _, hz⟩ := hpos2 ∅ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
      obtain ⟨hzB, hall⟩ := ZFSet.mem_sep.mp hz
      have hm1 := hall eA (by simp)
      have hm2 := hall eD (by simp)
      dsimp only [eA, eD] at hm1 hm2
      rw [concatTuple_zero_left_bgl hx (hBsub hzB),
        hsf_iff A (mem_positives.mp hAp).1 z (hBsub hzB)] at hm1
      rw [concatTuple_zero_left_bgl hx (hBsub hzB),
        hsf_iff (B \ A) hdiff_b z (hBsub hzB)] at hm2
      exact hnot (hm2.mpr (ZFSet.mem_sdiff.mpr ⟨hzB, mt hm1.mpr hAΦ⟩))

/-- **Coherence of `BorelChoiceOp`**: if `R₁ ∈ borel (m₁ + l)` and
`R₂ ∈ borel (m₂ + l)` agree on a positive set of `z ∈ B` along coordinate maps
`σ₁, σ₂` for all `u ∈ U`, then `U ∩ { u | σ₁ u ∈ Φ m₁ R₁ ↔ σ₂ u ∉ Φ m₂ R₂ }`
is NOT positive (`g_r^{(n)} ⊆ g_r^{(n+k)}` in every tower lift). -/
theorem BorelChoiceOp.disagree_nonpos {hx : X ∈ V} {l : ℕ} {B 𝒞₀ : ZFSet.{u}}
    (op : BorelChoiceOp V X l B 𝒞₀)
    {N m₁ m₂ : ℕ} (σ₁ : Fin m₁ → Fin N) (σ₂ : Fin m₂ → Fin N)
    {R₁ R₂ U : ZFSet.{u}}
    (hR₁ : R₁ ∈ borel V X (zfNat (m₁ + l)))
    (hR₂ : R₂ ∈ borel V X (zfNat (m₂ + l)))
    (hUsub : U ⊆ tuples V X (zfNat N))
    (hagree : ∀ u ∈ U, ∀ z ∈ B,
      concatTuple m₁ l (reindexTuple N m₁ σ₁ u) z ∈ R₁ ↔
      concatTuple m₂ l (reindexTuple N m₂ σ₂ u) z ∈ R₂) :
    ¬ Positive V X (zfNat N) (ZFSet.sep (fun u ↦
      ¬ (reindexTuple N m₁ σ₁ u ∈ apply (op.Φ m₁) R₁ ↔
         reindexTuple N m₂ σ₂ u ∈ apply (op.Φ m₂) R₂)) U) := by
  intro hpos
  obtain ⟨u, _, _, _, hu⟩ := hpos ∅ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
  obtain ⟨huU, hdis⟩ := ZFSet.mem_sep.mp hu
  have hu₁ := reindexTuple_mem_tuples hx σ₁ (hUsub huU)
  have hu₂ := reindexTuple_mem_tuples hx σ₂ (hUsub huU)
  have hpos_z := op.𝒞_fip
    [⟨m₁, signedFiber V X m₁ l R₁ (apply (op.Φ m₁) R₁), reindexTuple N m₁ σ₁ u⟩,
     ⟨m₂, signedFiber V X m₂ l R₂ (apply (op.Φ m₂) R₂), reindexTuple N m₂ σ₂ u⟩] fun e he ↦ by
      simp only [List.mem_cons, List.mem_nil_iff, or_false] at he
      rcases he with rfl | rfl
      · exact ⟨op.𝒞_has m₁ R₁ hR₁, hu₁⟩
      · exact ⟨op.𝒞_has m₂ R₂ hR₂, hu₂⟩
  obtain ⟨z, hz, _, _, hzS⟩ := hpos_z ∅ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
  obtain ⟨hzB, hall⟩ := ZFSet.mem_sep.mp hzS
  have hm1 := hall ⟨m₁, signedFiber V X m₁ l R₁ (apply (op.Φ m₁) R₁),
    reindexTuple N m₁ σ₁ u⟩ (by simp)
  have hm2 := hall ⟨m₂, signedFiber V X m₂ l R₂ (apply (op.Φ m₂) R₂),
    reindexTuple N m₂ σ₂ u⟩ (by simp)
  dsimp only at hm1 hm2
  rw [mem_signedFiber_concat hx (R := R₁) (Φ := apply (op.Φ m₁) R₁) hu₁ hz] at hm1
  rw [mem_signedFiber_concat hx (R := R₂) (Φ := apply (op.Φ m₂) R₂) hu₂ hz] at hm2
  exact hdis (hm1.trans ((hagree u huU z hzB).trans hm2.symm))

set_option linter.longDeclaration false in
set_option maxHeartbeats 400000 in
-- Internal transfinite recursion step combining `borel_choice_k` with `def_borelReqFIP_zero`.
/-- **Existence of a full `ω₁`-recursive `BorelChoiceOp`** under `CHIn V`,
`Sections V X`, and Statement 3's witness equivalence `hpos_ext`. -/
theorem exists_borelChoiceOp (hCH : CHIn V) (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V)
    (hsec : Sections V X)
    {l : ℕ} {B 𝒞₀ : ZFSet.{u}}
    (hB : B ∈ positives V X (zfNat l))
    (hpos_ext : ∀ (m : ℕ) (R : ZFSet.{u}), R ∈ borel V X (zfNat (m + l)) →
      ∃ D₀ ∈ V, D₀ ⊆ X ∧ IsCountableIn V D₀ ∧
        ∀ x ∈ tuples V X (zfNat m),
          Positive V X (zfNat l) (ZFSet.sep (fun z ↦ concatTuple m l x z ∈ R) B) ↔
            ∃ y ∈ B, Distinct (zfNat l) y ∧
              CaptureVertices.Avoids (zfNat l) y D₀ ∧
              (∀ i ∈ zfNat m, ∀ j ∈ zfNat l, apply x i ≠ apply y j) ∧
              concatTuple m l x y ∈ R)
    (h𝒞₀m : 𝒞₀ ∈ V) (h𝒞₀c : IsCountableIn V 𝒞₀)
    (h𝒞₀sub : 𝒞₀ ⊆ reqFamilyPool V X l)
    (h𝒞₀fip : BorelReqFIP (borelConeAlg hx hreals hsec
      (TransitiveModel.trans
        (positives_mem hx (TransitiveModel.trans omega_mem (zfNat_mem_omega l))) hB)
      (borel_sub hx (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
        (mem_positives.mp hB).1) hpos_ext (mem_positives.mp hB).1) 0 𝒞₀) :
    Nonempty (BorelChoiceOp V X l B 𝒞₀) := by
  have hBm : B ∈ V := TransitiveModel.trans (positives_mem hx (zfNat_mem_Vbgl l)) hB
  have hBsub : B ⊆ tuples V X (zfNat l) :=
    borel_sub hx (zfNat_mem_Vbgl l) (mem_positives.mp hB).1
  let alg := borelConeAlg hx hreals hsec hBm hBsub hpos_ext (mem_positives.mp hB).1
  have hpd : alg.PosDef :=
    borelConeAlg_posDef hx hreals hsec hBm hBsub hpos_ext (mem_positives.mp hB).1
  obtain ⟨e, hem, hef, he_surj⟩ := exists_reqFamilyPool_enum hCH hx l
  let pool := reqFamilyPool V X l
  have hpool_m : pool ∈ V := reqFamilyPool_mem hx l
  let pool0 := reqFamilyPool V X 0
  have hpool0_m : pool0 ∈ V := reqFamilyPool_mem hx 0
  let State := ZFSet.prod pool0 (powersetIn V pool)
  have hState_m : State ∈ V := prod_mem hpool0_m (powersetIn_mem hpool_m)
  let s₀ := ZFSet.pair (ZFSet.pair (zfNat 0) ∅) 𝒞₀
  have hs₀ : s₀ ∈ State := ZFSet.pair_mem_prod.mpr
    ⟨(mem_reqFamilyPool hx 0).mpr ⟨0, ∅, (borel_closed hx (zfNat_mem_Vbgl 0)).empty, rfl⟩,
     (mem_powersetIn hpool_m).mpr ⟨h𝒞₀m, h𝒞₀sub⟩⟩
  have hdef_fip := def_borelReqFIP_zero hx hreals hsec hBm hBsub hpos_ext (mem_positives.mp hB).1
  have hstep_def : Definable3 V fun α prev y ↦
      ∃ m ∈ ZFSet.omega.{u}, ∃ R ∈ V, apply e α = ZFSet.pair m R ∧
      ∃ Φ ∈ V, ∃ 𝒞 ∈ V, y = ZFSet.pair (ZFSet.pair m Φ) 𝒞 ∧
        ZFSet.pair m Φ ∈ pool0 ∧ 𝒞 ∈ powersetIn V pool ∧ IsCountableIn V 𝒞 ∧
        𝒞₀ ⊆ 𝒞 ∧
        (∀ β ∈ α, ∀ z ∈ V, ZFSet.pair β z ∈ prev →
          ∃ p ∈ V, ∃ 𝒞β ∈ V, z = ZFSet.pair p 𝒞β ∧ 𝒞β ⊆ 𝒞) ∧
        (∀ S ∈ V, ∀ ml ∈ V, ml = ordAdd m (zfNat l) →
          (∀ t ∈ V, t ∈ S ↔ t ∈ tuples V X ml ∧
            ((t ∈ R ∧ ∃ u ∈ tuples V X m, (∀ i ∈ m, apply u i = apply t i) ∧ u ∈ Φ) ∨
             (t ∉ R ∧ ¬ ∃ u ∈ tuples V X m, (∀ i ∈ m, apply u i = apply t i) ∧ u ∈ Φ))) →
          ZFSet.pair m S ∈ 𝒞) ∧
        (𝒞 ⊆ pool ∧ BorelReqFIP alg 0 𝒞) := by
    have _ := hem; have _ := hpool0_m; have _ := hpool_m; have _ := h𝒞₀m
    have _ : ZFSet.omega.{u} ∈ V := omega_mem
    have _ : zfNat.{u} l ∈ V := zfNat_mem_Vbgl l
    have hadd := definable3_ordAdd (M := V)
    have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
    have hT := def_tuples_eq hx
    have hTm : ∀ m ∈ V, tuples V X m ∈ V := fun _ hm ↦ tuples_mem _ hx _ hm
    have hcnt := definable1_isCountableIn (M := V)
    have _ := powersetIn_mem hpool_m
    zfdef [hadd, hadd_m, hT, hTm, hcnt, hdef_fip, def_app (V := V), app_mem (V := V)]
  obtain ⟨T, hTm, hTf, hTspec⟩ :=
    exists_recursion_of_definable aleph1In_mem isOrdinal_aleph1In hState_m hs₀ hstep_def
  let Good (α : ZFSet.{u}) : Prop :=
    ∃ m : ℕ, ∃ R Φ 𝒞,
      apply e α = ZFSet.pair (zfNat m) R ∧
      R ∈ borel V X (zfNat (m + l)) ∧
      Φ ∈ borel V X (zfNat m) ∧
      apply T α = ZFSet.pair (ZFSet.pair (zfNat m) Φ) 𝒞 ∧
      𝒞 ∈ V ∧ IsCountableIn V 𝒞 ∧ 𝒞₀ ⊆ 𝒞 ∧ 𝒞 ⊆ pool ∧
      (∀ β ∈ α, ∃ p 𝒞β, apply T β = ZFSet.pair p 𝒞β ∧ 𝒞β ⊆ 𝒞) ∧
      ZFSet.pair (zfNat m) (signedFiber V X m l R Φ) ∈ 𝒞 ∧
      BorelReqFIP alg 0 𝒞
  have hT_good : ∀ α ∈ aleph1In V, Good α := by
    intro α hα
    induction hr : α.rank using WellFoundedLT.induction generalizing α with
    | ind γ ih =>
      have hα_sub : ∀ β ∈ α, β ∈ aleph1In V := fun β hβ ↦
        isOrdinal_aleph1In.isTransitive α hα hβ
      have hprev : ∀ β ∈ α, Good β := fun β hβ ↦
        ih β.rank (hr ▸ ZFSet.rank_lt_of_mem hβ) β (hα_sub β hβ) rfl
      let f_prev := ZFSet.pairSep (fun β c ↦ ∃ p ∈ V, apply T β = ZFSet.pair p c) α
        (powersetIn V pool)
      have hf_prev_m : f_prev ∈ V := by
        have _ := hTm
        exact pairSep_mem (by zfdef [def_app (V := V), app_mem (V := V)])
          (TransitiveModel.trans aleph1In_mem hα) (powersetIn_mem hpool_m)
      have hf_prev_f : ZFSet.IsFunc α (powersetIn V pool) f_prev :=
        ⟨Filling.pairSep_subset, fun β hβ ↦ by
          obtain ⟨mβ, Rβ, Φβ, 𝒞β, -, -, hΦβ, heq, h𝒞βm, -, -, h𝒞βsub, -, -, -⟩ := hprev β hβ
          have hpβm : ZFSet.pair (zfNat mβ) Φβ ∈ V :=
            TransitiveModel.trans hpool0_m
              ((mem_reqFamilyPool hx 0).mpr ⟨mβ, Φβ, by simpa using hΦβ, rfl⟩)
          refine ⟨𝒞β, Filling.pair_mem_pairSep.mpr
            ⟨hβ, (mem_powersetIn hpool_m).mpr ⟨h𝒞βm, h𝒞βsub⟩, ZFSet.pair (zfNat mβ) Φβ, hpβm, heq⟩,
            fun c hc ↦ by
              obtain ⟨_, -, p', _, heq'⟩ := Filling.pair_mem_pairSep.mp hc
              exact (ZFSet.pair_inj.mp (heq'.symm.trans heq)).2⟩⟩
      have hT_pair : ∀ β ∈ aleph1In V,
          apply T β ∈ ZFSet.prod pool0 (powersetIn V pool) := fun β hβ ↦ apply_mem_codomain hTf hβ
      have hf_prev_app : ∀ β (hβ : β ∈ α) {p c}, apply T β = ZFSet.pair p c →
          apply f_prev β = c := fun β hβ {p c} heq ↦ by
        obtain ⟨_, _, _, 𝒞β, -, -, -, heq', h𝒞βm, -, -, h𝒞βsub, -, -, -⟩ := hprev β hβ
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (heq.symm.trans heq')
        have hpm := (ZFSet.pair_mem_prod.mp (heq ▸ hT_pair β (hα_sub β hβ))).1
        exact apply_eq_of_mem (isFunction_of_isFunc hf_prev_f)
          (Filling.pair_mem_pairSep.mpr ⟨hβ, (mem_powersetIn hpool_m).mpr ⟨h𝒞βm, h𝒞βsub⟩,
            _, TransitiveModel.trans hpool0_m hpm, heq⟩)
      let 𝒞_prev := 𝒞₀ ∪ ZFSet.sUnion (ran f_prev)
      have h𝒞pm : 𝒞_prev ∈ V := union_mem h𝒞₀m (sUnion_mem (ran_mem hf_prev_m))
      have h𝒞pc : IsCountableIn V 𝒞_prev := isCountableIn_union h𝒞₀m
        (sUnion_mem (ran_mem hf_prev_m)) h𝒞₀c
        (isCountableIn_sUnion_of_aleph1 hα hf_prev_m (powersetIn_mem hpool_m) hf_prev_f
          fun β hβ ↦ by
            obtain ⟨_, _, _, 𝒞β, -, -, -, heq, -, h𝒞βc, -, -, -, -, -⟩ := hprev β hβ
            rwa [hf_prev_app β hβ heq])
      have h𝒞psub : 𝒞_prev ⊆ pool := fun x hx' ↦ by
        rcases ZFSet.mem_union.mp hx' with h0 | hu
        · exact h𝒞₀sub h0
        · obtain ⟨𝒞β, h𝒞β, hx''⟩ := ZFSet.mem_sUnion.mp hu
          obtain ⟨β, hβ⟩ := mem_ran.mp h𝒞β
          exact ((mem_powersetIn hpool_m).mp (ZFSet.pair_mem_prod.mp (hf_prev_f.1 hβ)).2).2 hx''
      have h𝒞pfip : BorelReqFIP alg 0 𝒞_prev := by
        refine ⟨fun p hp ↦ by
            obtain ⟨m, R, hR, rfl⟩ := (mem_reqFamilyPool hx l).mp (h𝒞psub hp)
            exact ⟨m, R, by simpa [Nat.zero_add] using hR, rfl⟩,
          fun s hs a ha ↦ ?_⟩
        by_cases hne : ∃ e₀ ∈ s, ZFSet.pair (zfNat e₀.1) e₀.2.1 ∉ 𝒞₀
        · have hmax : ∀ (l' : List (Σ _ : ℕ, ZFSet.{u} × ZFSet.{u})),
              (∀ e' ∈ l', ZFSet.pair (zfNat e'.1) e'.2.1 ∈ 𝒞_prev) →
              ∃ β ∈ α, ∀ e' ∈ l', ZFSet.pair (zfNat e'.1) e'.2.1 ∈ apply f_prev β := fun l' ↦ by
            induction l' with
            | nil =>
              intro _
              obtain ⟨e₀, he₀, hnc₀⟩ := hne
              rcases ZFSet.mem_union.mp (hs e₀ he₀).1 with h0 | hu
              · exact (hnc₀ h0).elim
              · obtain ⟨c, hc, _⟩ := ZFSet.mem_sUnion.mp hu
                obtain ⟨β, hβ⟩ := mem_ran.mp hc
                exact ⟨β, (ZFSet.pair_mem_prod.mp (hf_prev_f.1 hβ)).1, fun _ h ↦ nomatch h⟩
            | cons e' es ih' =>
              intro hmem
              obtain ⟨β₁, hβ₁, hall₁⟩ := ih' fun x hx' ↦ hmem x (List.mem_cons_of_mem e' hx')
              have hstep : ∃ β ∈ α,
                  ZFSet.pair (zfNat e'.1) e'.2.1 ∈ apply f_prev β ∧
                  apply f_prev β₁ ⊆ apply f_prev β := by
                rcases ZFSet.mem_union.mp (hmem e' (List.mem_cons_self ..)) with h0 | hu
                · obtain ⟨_, _, _, 𝒞₁, -, -, -, heq₁, -, -, h01, -, -, -, -⟩ := hprev β₁ hβ₁
                  exact ⟨β₁, hβ₁, hf_prev_app β₁ hβ₁ heq₁ ▸ h01 h0, fun _ h ↦ h⟩
                · obtain ⟨c, hc, hce⟩ := ZFSet.mem_sUnion.mp hu
                  obtain ⟨β₂, hβ₂⟩ := mem_ran.mp hc
                  have hβ₂α : β₂ ∈ α := (ZFSet.pair_mem_prod.mp (hf_prev_f.1 hβ₂)).1
                  have hap₂ : apply f_prev β₂ = c :=
                    apply_eq_of_mem (isFunction_of_isFunc hf_prev_f) hβ₂
                  rcases (isOrdinal_aleph1In.mem (hα_sub β₁ hβ₁)).mem_trichotomous
                      (isOrdinal_aleph1In.mem (hα_sub β₂ hβ₂α)) with h12 | rfl | h21
                  · obtain ⟨_, _, _, 𝒞₂, -, -, -, heq₂, -, -, -, -, hmono₂, -, -⟩ :=
                      hprev β₂ hβ₂α
                    obtain ⟨_, 𝒞₁, heq₁, h12s⟩ := hmono₂ β₁ h12
                    refine ⟨β₂, hβ₂α, hap₂ ▸ hce, ?_⟩
                    rw [hf_prev_app β₁ hβ₁ heq₁, hf_prev_app β₂ hβ₂α heq₂]; exact h12s
                  · exact ⟨β₁, hβ₁, hap₂ ▸ hce, fun _ h ↦ h⟩
                  · obtain ⟨_, _, _, 𝒞₁, -, -, -, heq₁, -, -, -, -, hmono₁, -, -⟩ := hprev β₁ hβ₁
                    obtain ⟨_, 𝒞₂, heq₂, h21s⟩ := hmono₁ β₂ h21
                    refine ⟨β₁, hβ₁, ?_, fun _ h ↦ h⟩
                    rw [hf_prev_app β₁ hβ₁ heq₁]
                    exact h21s (hf_prev_app β₂ hβ₂α heq₂ ▸ hap₂ ▸ hce)
              obtain ⟨β, hβ, heβ, hsubβ⟩ := hstep
              refine ⟨β, hβ, fun x hx' ↦ ?_⟩
              rcases List.mem_cons.mp hx' with rfl | hmem'
              · exact heβ
              · exact hsubβ (hall₁ x hmem')
          obtain ⟨β, hβ, hall⟩ := hmax s fun x hx' ↦ (hs x hx').1
          obtain ⟨_, _, _, 𝒞β, -, -, -, heqβ, -, -, -, -, -, -, hfipβ⟩ := hprev β hβ
          exact hfipβ.2 s (fun x hx' ↦ ⟨hf_prev_app β hβ heqβ ▸ hall x hx', (hs x hx').2⟩) a ha
        · push Not at hne
          exact h𝒞₀fip.2 s (fun x hx' ↦ ⟨hne x hx', (hs x hx').2⟩) a ha
      obtain ⟨mα, Rα, hRα, heα⟩ := (mem_reqFamilyPool hx l).mp (apply_mem_codomain hef hα)
      have hRαm : Rα ∈ V := TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_Vbgl (mα + l))) hRα
      have hRαb : ({Rα} : ZFSet.{u}) ⊆ borel V X (zfNat (0 + mα + l)) := fun x hx' ↦ by
        rw [ZFSet.mem_singleton.mp hx']; simpa [Nat.zero_add] using hRα
      obtain ⟨Φfn, -, hΦf, 𝒞', h𝒞'm, h𝒞'c, h𝒞'sub_prev, h𝒞'fip, h𝒞'new⟩ :=
        borel_choice_k hx hreals hsec mα alg hpd 0 h𝒞pm h𝒞pc h𝒞pfip
          (singleton_mem hRαm) (isCountableIn_insert hRαm (empty_mem V) isCountableIn_empty) hRαb
      have hΦα : apply Φfn Rα ∈ borel V X (zfNat mα) := by
        simpa [Nat.zero_add] using apply_mem_codomain hΦf (ZFSet.mem_singleton.mpr rfl)
      have hΦαm : apply Φfn Rα ∈ V :=
        TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_Vbgl mα)) hΦα
      have h𝒞'pool : 𝒞' ⊆ pool := fun p hp ↦ by
        obtain ⟨m, Q, hQ, rfl⟩ := h𝒞'fip.1 p hp
        exact (mem_reqFamilyPool hx l).mpr ⟨m, Q, by simpa [Nat.zero_add] using hQ, rfl⟩
      have hsf_mem : ZFSet.pair (zfNat mα) (signedFiber V X mα l Rα (apply Φfn Rα)) ∈ 𝒞' := by
        simpa [Nat.zero_add] using h𝒞'new Rα (ZFSet.mem_singleton.mpr rfl)
      have hy_in : ZFSet.pair (ZFSet.pair (zfNat mα) (apply Φfn Rα)) 𝒞' ∈ State :=
        ZFSet.pair_mem_prod.mpr
          ⟨(mem_reqFamilyPool hx 0).mpr ⟨mα, apply Φfn Rα, by simpa using hΦα, rfl⟩,
           (mem_powersetIn hpool_m).mpr ⟨h𝒞'm, h𝒞'pool⟩⟩
      have hspec := hTspec α hα ⟨_, hy_in, zfNat mα, zfNat_mem_omega mα, Rα, hRαm, heα,
        apply Φfn Rα, hΦαm, 𝒞', h𝒞'm, rfl,
        (mem_reqFamilyPool hx 0).mpr ⟨mα, apply Φfn Rα, by simpa using hΦα, rfl⟩,
        (mem_powersetIn hpool_m).mpr ⟨h𝒞'm, h𝒞'pool⟩, h𝒞'c,
        fun x hx' ↦ h𝒞'sub_prev (ZFSet.mem_union.mpr (.inl hx')),
        fun β hβ z _ hbz ↦ by
          have heq : z = apply T β :=
            (apply_eq_of_mem (isFunction_of_isFunc hTf) (mem_restrict.mp hbz).1).symm
          subst heq
          obtain ⟨_, _, _, 𝒞β, -, -, -, heqβ, h𝒞βm, -, -, h𝒞βsub, -, -, -⟩ := hprev β hβ
          have hpm := (ZFSet.pair_mem_prod.mp (heqβ ▸ hT_pair β (hα_sub β hβ))).1
          refine ⟨_, TransitiveModel.trans hpool0_m hpm, 𝒞β, h𝒞βm, heqβ,
            fun x hx' ↦ h𝒞'sub_prev (ZFSet.mem_union.mpr (.inr (ZFSet.mem_sUnion.mpr
              ⟨𝒞β, mem_ran.mpr ⟨β, Filling.pair_mem_pairSep.mpr
                ⟨hβ, (mem_powersetIn hpool_m).mpr ⟨h𝒞βm, h𝒞βsub⟩, _,
                  TransitiveModel.trans hpool0_m hpm, heqβ⟩⟩, hx'⟩)))⟩,
        fun S hSm ml _ hml hS ↦ by
          subst hml
          rw [(signedFiber_iff_bgl hx mα l hRαm hΦαm hSm).mp hS]; exact hsf_mem,
        h𝒞'pool, h𝒞'fip⟩
      obtain ⟨m', hm'ω, R', hR'm, he', Φ', hΦ'm, 𝒞'', h𝒞''m, hyT, hΦ'p, _, h𝒞''c,
        h𝒞₀'', hprev'', hsf'', h𝒞''pool, h𝒞''fip⟩ := hspec
      obtain ⟨hm_eq, hR_eq⟩ := ZFSet.pair_inj.mp (he'.symm.trans heα)
      subst hm_eq hR_eq
      have hΦ'_b : Φ' ∈ borel V X (zfNat mα) := by
        obtain ⟨m₂, Φ₂, hΦ₂, hpe⟩ := (mem_reqFamilyPool hx 0).mp hΦ'p
        obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hpe
        have h1' : mα = m₂ := zfNat_injective h1
        subst h1'; rw [h2]; simpa using hΦ₂
      have hsf_in : ZFSet.pair (zfNat mα) (signedFiber V X mα l R' Φ') ∈ 𝒞'' :=
        hsf'' _ (signedFiber_mem hx mα l hR'm hΦ'm)
          (ordAdd (zfNat mα) (zfNat l)) (ordAdd_mem (zfNat_mem_Vbgl mα) (zfNat_mem_Vbgl l)) rfl
          ((signedFiber_iff_bgl hx mα l hR'm hΦ'm (signedFiber_mem hx mα l hR'm hΦ'm)).mpr rfl)
      refine ⟨mα, R', Φ', 𝒞'', heα, hRα, hΦ'_b, hyT, h𝒞''m, h𝒞''c, h𝒞₀'', h𝒞''pool,
        fun β hβ ↦ ?_, hsf_in, h𝒞''fip⟩
      obtain ⟨p, hp, 𝒞β, -, heqβ, hsubβ⟩ := hprev'' β hβ (apply T β)
        (TransitiveModel.trans hState_m (apply_mem_codomain hTf (hα_sub β hβ)))
        (pair_mem_restrict.mpr ⟨CaptureVertices.graph hTf (hα_sub β hβ), hβ⟩)
      exact ⟨p, 𝒞β, heqβ, hsubβ⟩
  -- Assemble `𝒞 = 𝒞₀ ∪ ⋃_{α ∈ aleph1In V} ksnd (apply T α)` and `Φ m`.
  let f_all := ZFSet.pairSep (fun α c ↦ ∃ p ∈ V, apply T α = ZFSet.pair p c)
    (aleph1In V) (powersetIn V pool)
  have hf_all_m : f_all ∈ V := by
    have _ := hTm
    exact pairSep_mem (by zfdef [def_app (V := V), app_mem (V := V)])
      aleph1In_mem (powersetIn_mem hpool_m)
  have hf_all_f : ZFSet.IsFunc (aleph1In V) (powersetIn V pool) f_all :=
    ⟨Filling.pairSep_subset, fun α hα ↦ by
      obtain ⟨mα, _, Φα, 𝒞α, -, -, hΦα, heq, h𝒞αm, -, -, h𝒞αsub, -, -, -⟩ := hT_good α hα
      have hpαm : ZFSet.pair (zfNat mα) Φα ∈ V :=
        TransitiveModel.trans hpool0_m
          ((mem_reqFamilyPool hx 0).mpr ⟨mα, Φα, by simpa using hΦα, rfl⟩)
      refine ⟨𝒞α, Filling.pair_mem_pairSep.mpr
        ⟨hα, (mem_powersetIn hpool_m).mpr ⟨h𝒞αm, h𝒞αsub⟩, ZFSet.pair (zfNat mα) Φα, hpαm, heq⟩,
        fun c hc ↦ by
          obtain ⟨_, -, p', _, heq'⟩ := Filling.pair_mem_pairSep.mp hc
          exact (ZFSet.pair_inj.mp (heq'.symm.trans heq)).2⟩⟩
  have hf_all_app : ∀ α (hα : α ∈ aleph1In V) {p c}, apply T α = ZFSet.pair p c →
      apply f_all α = c := fun α hα {p c} heq ↦ by
    obtain ⟨_, _, _, 𝒞α, -, -, -, heq', h𝒞αm, -, -, h𝒞αsub, -, -, -⟩ := hT_good α hα
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (heq.symm.trans heq')
    have hT_p : apply T α ∈ ZFSet.prod pool0 (powersetIn V pool) := apply_mem_codomain hTf hα
    have hpm := (ZFSet.pair_mem_prod.mp (heq ▸ hT_p)).1
    exact apply_eq_of_mem (isFunction_of_isFunc hf_all_f)
      (Filling.pair_mem_pairSep.mpr ⟨hα, (mem_powersetIn hpool_m).mpr ⟨h𝒞αm, h𝒞αsub⟩,
        _, TransitiveModel.trans hpool0_m hpm, heq⟩)
  let 𝒞 := 𝒞₀ ∪ ZFSet.sUnion (ran f_all)
  have h𝒞m : 𝒞 ∈ V := union_mem h𝒞₀m (sUnion_mem (ran_mem hf_all_m))
  have h𝒞sub : 𝒞 ⊆ pool := fun x hx' ↦ by
    rcases ZFSet.mem_union.mp hx' with h0 | hu
    · exact h𝒞₀sub h0
    · obtain ⟨c, hc, hcx⟩ := ZFSet.mem_sUnion.mp hu
      obtain ⟨α, hα⟩ := mem_ran.mp hc
      exact ((mem_powersetIn hpool_m).mp (ZFSet.pair_mem_prod.mp (hf_all_f.1 hα)).2).2 hcx
  have h𝒞fip : ∀ (s : List (Σ _ : ℕ, ZFSet.{u} × ZFSet.{u})),
      (∀ x ∈ s, ZFSet.pair (zfNat x.1) x.2.1 ∈ 𝒞 ∧ x.2.2 ∈ tuples V X (zfNat x.1)) →
      Positive V X (zfNat l) (ZFSet.sep (fun z ↦ ∀ x ∈ s,
        concatTuple x.1 l x.2.2 z ∈ x.2.1) B) := by
    intro s hs
    have h0t : (∅ : ZFSet.{u}) ∈ tuples V X (zfNat 0) :=
      (mem_tuples hx (zfNat_mem_omega 0)).mpr ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
        fun i hi ↦ (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim⟩
    have hres : Positive V X (zfNat l) (ZFSet.sep (fun z ↦
        concatTuple 0 l ∅ z ∈ ZFSet.sep (fun t ↦ ∀ x ∈ s,
          concatTuple (0 + x.1) l (concatTuple 0 x.1 ∅ x.2.2)
            (zfFinSeq l fun i ↦ apply t (zfNat (0 + i.val))) ∈ x.2.1)
          (tuples V X (zfNat (0 + l)))) B) := by
      by_cases hne : ∃ e₀ ∈ s, ZFSet.pair (zfNat e₀.1) e₀.2.1 ∉ 𝒞₀
      · have hmax : ∀ (l' : List (Σ _ : ℕ, ZFSet.{u} × ZFSet.{u})),
            (∀ x ∈ l', ZFSet.pair (zfNat x.1) x.2.1 ∈ 𝒞) →
            ∃ α ∈ aleph1In V, ∀ x ∈ l', ZFSet.pair (zfNat x.1) x.2.1 ∈ apply f_all α := fun l' ↦ by
          induction l' with
          | nil =>
            intro _
            obtain ⟨e₀, he₀, hnc₀⟩ := hne
            rcases ZFSet.mem_union.mp (hs e₀ he₀).1 with h0 | hu
            · exact (hnc₀ h0).elim
            · obtain ⟨c, hc, _⟩ := ZFSet.mem_sUnion.mp hu
              obtain ⟨α, hα⟩ := mem_ran.mp hc
              exact ⟨α, (ZFSet.pair_mem_prod.mp (hf_all_f.1 hα)).1, fun _ h ↦ nomatch h⟩
          | cons e' es ih' =>
            intro hmem
            obtain ⟨α₁, hα₁, hall₁⟩ := ih' fun x hx' ↦ hmem x (List.mem_cons_of_mem e' hx')
            have hstep : ∃ α ∈ aleph1In V,
                ZFSet.pair (zfNat e'.1) e'.2.1 ∈ apply f_all α ∧
                apply f_all α₁ ⊆ apply f_all α := by
              rcases ZFSet.mem_union.mp (hmem e' (List.mem_cons_self ..)) with h0 | hu
              · obtain ⟨_, _, _, 𝒞₁, -, -, -, heq₁, -, -, h01, -, -, -, -⟩ := hT_good α₁ hα₁
                exact ⟨α₁, hα₁, hf_all_app α₁ hα₁ heq₁ ▸ h01 h0, fun _ h ↦ h⟩
              · obtain ⟨c, hc, hce⟩ := ZFSet.mem_sUnion.mp hu
                obtain ⟨α₂, hα₂⟩ := mem_ran.mp hc
                have hα₂m : α₂ ∈ aleph1In V := (ZFSet.pair_mem_prod.mp (hf_all_f.1 hα₂)).1
                have hap₂ : apply f_all α₂ = c :=
                  apply_eq_of_mem (isFunction_of_isFunc hf_all_f) hα₂
                rcases (isOrdinal_aleph1In.mem hα₁).mem_trichotomous
                    (isOrdinal_aleph1In.mem hα₂m) with h12 | rfl | h21
                · obtain ⟨_, _, _, 𝒞₂, -, -, -, heq₂, -, -, -, -, hmono₂, -, -⟩ :=
                    hT_good α₂ hα₂m
                  obtain ⟨_, 𝒞₁, heq₁, h12s⟩ := hmono₂ α₁ h12
                  refine ⟨α₂, hα₂m, hap₂ ▸ hce, ?_⟩
                  rw [hf_all_app α₁ hα₁ heq₁, hf_all_app α₂ hα₂m heq₂]; exact h12s
                · exact ⟨α₁, hα₁, hap₂ ▸ hce, fun _ h ↦ h⟩
                · obtain ⟨_, _, _, 𝒞₁, -, -, -, heq₁, -, -, -, -, hmono₁, -, -⟩ := hT_good α₁ hα₁
                  obtain ⟨_, 𝒞₂, heq₂, h21s⟩ := hmono₁ α₂ h21
                  refine ⟨α₁, hα₁, ?_, fun _ h ↦ h⟩
                  rw [hf_all_app α₁ hα₁ heq₁]
                  exact h21s (hf_all_app α₂ hα₂m heq₂ ▸ hap₂ ▸ hce)
            obtain ⟨α, hα, heα, hsubα⟩ := hstep
            refine ⟨α, hα, fun x hx' ↦ ?_⟩
            rcases List.mem_cons.mp hx' with rfl | hmem'
            · exact heα
            · exact hsubα (hall₁ x hmem')
        obtain ⟨α, hα, hall⟩ := hmax s fun x hx' ↦ (hs x hx').1
        obtain ⟨_, _, _, 𝒞α, -, -, -, heqα, -, -, -, -, -, -, hfipα⟩ := hT_good α hα
        have h0pos := hfipα.2 s (fun x hx' ↦ ⟨hf_all_app α hα heqα ▸ hall x hx', (hs x hx').2⟩)
          ∅ h0t
        dsimp only [alg, borelConeAlg] at h0pos
        simpa [Nat.zero_add] using h0pos
      · push Not at hne
        have h0pos := h𝒞₀fip.2 s (fun x hx' ↦ ⟨hne x hx', (hs x hx').2⟩) ∅ h0t
        dsimp only [borelConeAlg] at h0pos
        simpa [Nat.zero_add] using h0pos
    refine positive_mono hres fun z hz ↦ ?_
    obtain ⟨hzB, hzS⟩ := ZFSet.mem_sep.mp hz
    refine ZFSet.mem_sep.mpr ⟨hzB, fun x hx' ↦ ?_⟩
    have hm := (ZFSet.mem_sep.mp hzS).2 x hx'
    simpa [Nat.zero_add, concatTuple_zero_left_bgl hx (hs x hx').2,
      concatTuple_zero_left_bgl hx (hBsub hzB), tail_zero_eq_bgl' hx (hBsub hzB)] using hm
  -- Build `Φ m` by picking the least `α ∈ aleph1In V` with `apply e α = (zfNat m, R)`.
  have hmkΦ : ∀ m : ℕ, ∃ Φm ∈ V,
      ZFSet.IsFunc (borel V X (zfNat (m + l))) (borel V X (zfNat m)) Φm ∧
      ∀ R ∈ borel V X (zfNat (m + l)),
        ZFSet.pair (zfNat m) (signedFiber V X m l R (apply Φm R)) ∈ 𝒞 := by
    intro m
    let Bm := borel V X (zfNat m)
    let Bml := borel V X (zfNat (m + l))
    have hBm' : Bm ∈ V := borel_mem _ hx _ (zfNat_mem_Vbgl m)
    have hBml' : Bml ∈ V := borel_mem _ hx _ (zfNat_mem_Vbgl (m + l))
    have hdef : Definable2 V fun R Φ ↦
        ∃ α ∈ aleph1In V, apply e α = ZFSet.pair (zfNat m) R ∧
          (∀ β ∈ α, apply e β ≠ ZFSet.pair (zfNat m) R) ∧
          ∃ 𝒞α ∈ V, apply T α = ZFSet.pair (ZFSet.pair (zfNat m) Φ) 𝒞α := by
      have _ := hem; have _ := hTm
      have _ : zfNat.{u} m ∈ V := zfNat_mem_Vbgl m
      have _ : aleph1In V ∈ V := aleph1In_mem
      zfdef [def_app (V := V), app_mem (V := V)]
    let Φm := ZFSet.pairSep (fun R Φ ↦
        ∃ α ∈ aleph1In V, apply e α = ZFSet.pair (zfNat m) R ∧
          (∀ β ∈ α, apply e β ≠ ZFSet.pair (zfNat m) R) ∧
          ∃ 𝒞α ∈ V, apply T α = ZFSet.pair (ZFSet.pair (zfNat m) Φ) 𝒞α) Bml Bm
    have hΦmm : Φm ∈ V := pairSep_mem hdef hBml' hBm'
    have hfirst : ∀ R ∈ Bml, ∃ α ∈ aleph1In V, apply e α = ZFSet.pair (zfNat m) R ∧
        ∀ β ∈ α, apply e β ≠ ZFSet.pair (zfNat m) R := fun R hR ↦ by
      obtain ⟨α₀, hα₀, he₀⟩ := he_surj _ ((mem_reqFamilyPool hx l).mpr ⟨m, R, hR, rfl⟩)
      have hmin_aux : ∀ α ∈ aleph1In V, apply e α = ZFSet.pair (zfNat m) R →
          ∃ α' ∈ aleph1In V, apply e α' = ZFSet.pair (zfNat m) R ∧
            ∀ β ∈ α', apply e β ≠ ZFSet.pair (zfNat m) R := fun α ↦ by
        induction hr : α.rank using WellFoundedLT.induction generalizing α with
        | ind γ ih =>
          intro hα heα
          by_cases h : ∀ β ∈ α, apply e β ≠ ZFSet.pair (zfNat m) R
          · exact ⟨α, hα, heα, h⟩
          · push Not at h
            obtain ⟨β, hβα, hβe⟩ := h
            exact ih β.rank (hr ▸ ZFSet.rank_lt_of_mem hβα) β rfl
              (isOrdinal_aleph1In.isTransitive α hα hβα) hβe
      exact hmin_aux α₀ hα₀ he₀
    have hΦmf : ZFSet.IsFunc Bml Bm Φm := ⟨Filling.pairSep_subset, fun R hR ↦ by
      obtain ⟨α, hα, heα, hmin⟩ := hfirst R hR
      obtain ⟨m', _, Φα, 𝒞α, he', -, hΦα, hyT, h𝒞αm, -, -, -, -, -, -⟩ := hT_good α hα
      obtain ⟨hm', _⟩ := ZFSet.pair_inj.mp (he'.symm.trans heα)
      have hmeq : m' = m := zfNat_injective hm'
      subst hmeq
      refine ⟨Φα, Filling.pair_mem_pairSep.mpr ⟨hR, hΦα, α, hα, heα, hmin, 𝒞α, h𝒞αm, hyT⟩,
        fun Φ' hΦ' ↦ ?_⟩
      obtain ⟨_, _, α', hα', heα', hmin', _, _, hyT'⟩ := Filling.pair_mem_pairSep.mp hΦ'
      have hαeq : α = α' := by
        rcases (isOrdinal_aleph1In.mem hα).mem_trichotomous (isOrdinal_aleph1In.mem hα') with
            hlt | he | hgt
        · exact (hmin' α hlt heα).elim
        · exact he
        · exact (hmin α' hgt heα').elim
      subst hαeq
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (hyT'.symm.trans hyT)).1).2⟩
    refine ⟨Φm, hΦmm, hΦmf, fun R hR ↦ ?_⟩
    obtain ⟨α, hα, heα, hmin⟩ := hfirst R hR
    obtain ⟨m', R', Φα, 𝒞α, he', -, hΦα, hyT, h𝒞αm, -, -, h𝒞αsub, -, hsfα, -⟩ := hT_good α hα
    obtain ⟨hm', hR'⟩ := ZFSet.pair_inj.mp (he'.symm.trans heα)
    have hmeq : m' = m := zfNat_injective hm'
    subst hmeq hR'
    have happ : apply Φm R' = Φα := apply_eq_of_mem (isFunction_of_isFunc hΦmf)
      (Filling.pair_mem_pairSep.mpr ⟨hR, hΦα, α, hα, heα, hmin, 𝒞α, h𝒞αm, hyT⟩)
    rw [happ]
    exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sUnion.mpr
      ⟨𝒞α, mem_ran.mpr ⟨α, Filling.pair_mem_pairSep.mpr
        ⟨hα, (mem_powersetIn hpool_m).mpr ⟨h𝒞αm, h𝒞αsub⟩, ZFSet.pair (zfNat m') Φα,
          TransitiveModel.trans hpool0_m
            ((mem_reqFamilyPool hx 0).mpr ⟨m', Φα, by simpa using hΦα, rfl⟩), hyT⟩⟩, hsfα⟩))
  exact ⟨{
    Φ := fun m ↦ (hmkΦ m).choose
    Φ_mem := fun m ↦ (hmkΦ m).choose_spec.1
    Φ_func := fun m ↦ (hmkΦ m).choose_spec.2.1
    𝒞 := 𝒞
    𝒞_mem := h𝒞m
    𝒞₀_sub := fun _ hx' ↦ ZFSet.mem_union.mpr (.inl hx')
    𝒞_sub_pool := h𝒞sub
    𝒞_has := fun m R hR ↦ (hmkΦ m).choose_spec.2.2 R hR
    𝒞_fip := h𝒞fip
  }⟩

end TopologyByExample.Forcing.CaptureWideModels
