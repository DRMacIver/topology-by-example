/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelChoiceFull
public import TopologyByExample.Forcing.CaptureWideModels.BorelChoiceZeroFIP
public import TopologyByExample.Forcing.CaptureWideModels.BorelChoiceHitBase

/-!
# Internal encoding of outside-vertex patterns

Provides the internal `ZFSet` encoding of `OutsidePat D r m j` needed by
`borel_choice_k` (`notes/forcing/eight-models/guides.md` lines 77–116):

1. `patSymCode r j D` and `patCode V D r m j`: membership and countability
   in `V` whenever `D ∈ V` is countable in `V`.
2. `encodePat`, `decodePat`, `decodePat_encodePat`, `encodePat_decodePat`:
   bijection between `OutsidePat D r m j` and `patCode V D r m j`.
3. `substLastCode`: internal `substLast` on `patCode V D r m (j + 1)` and
   `d ∈ D`, with uniform definability.
4. `evalPatTuple`, `patPullback`: pulling back `A ∈ borel V X (zfNat (r + m + ext))`
   along a pattern code yields a Borel set in `borel V X (zfNat (r + j + ext))`,
   uniformly definable in `(A, code)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}

/-- Helper: `zfNat n ∈ V`. -/
private theorem zfNat_mem_V19 (n : ℕ) : zfNat.{u} n ∈ V :=
  TransitiveModel.trans omega_mem (zfNat_mem_omega n)

/-- Helper: `zfFinSeq m f ∈ V` whenever every `f i ∈ V`. -/
private theorem zfFinSeq_mem_V19 {m : ℕ} {f : Fin m → ZFSet.{u}} (hf : ∀ i, f i ∈ V) :
    zfFinSeq m f ∈ V := by
  induction m with
  | zero => exact empty_mem V
  | succ m ih =>
    exact insert_mem (pair_mem (zfNat_mem_V19 m) (hf (Fin.last m)))
      (ih fun i ↦ hf i.castSucc)

/-- Helper: `zfFinSeq m f ∈ funsIn V (zfNat m) A` when `f i ∈ A` and `A ∈ V`. -/
private theorem zfFinSeq_mem_funsIn' {m : ℕ} {A : ZFSet.{u}} (hAm : A ∈ V)
    {f : Fin m → ZFSet.{u}} (hf : ∀ i, f i ∈ A) :
    zfFinSeq m f ∈ funsIn V (zfNat m) A :=
  (mem_funsIn (zfNat_mem_V19 m) hAm).mpr
    ⟨zfFinSeq_mem_V19 fun i ↦ TransitiveModel.trans hAm (hf i), tuple_func hf⟩

/-- Helper: finite `funsIn V (zfNat m) A` is countable when `A` is countable in `V`. -/
private theorem isCountableIn_funsIn_zfNat' {A : ZFSet.{u}} (hAm : A ∈ V) (hAc : IsCountableIn V A)
    (m : ℕ) : IsCountableIn V (funsIn V (zfNat m) A) := by
  induction m with
  | zero =>
    have hEq : funsIn V (zfNat 0) A = {∅} := ZFSet.ext fun f ↦ by
      rw [mem_funsIn (zfNat_mem_V19 0) hAm, ZFSet.mem_singleton]
      constructor
      · rintro ⟨_, hf⟩
        exact ZFSet.ext fun z ↦
          ⟨fun hz ↦ by
            obtain ⟨i, hi, _, _, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
            exact (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim,
           fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
      · rintro rfl; exact ⟨empty_mem V,
          ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
           fun i hi ↦ (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim⟩⟩
    rw [hEq]; exact isCountableIn_insert (empty_mem V) (empty_mem V) isCountableIn_empty
  | succ m ih =>
    let F := funsIn V (zfNat m) A
    have hFm : F ∈ V := funsIn_mem (M := V) (zfNat_mem_V19 m) hAm
    have hPm : ZFSet.prod F A ∈ V := prod_mem hFm hAm
    have hPc : IsCountableIn V (ZFSet.prod F A) := isCountableIn_prod_bc hFm hAm ih hAc
    let G := funsIn V (zfNat (m + 1)) A
    have hGm : G ∈ V := funsIn_mem (M := V) (zfNat_mem_V19 (m + 1)) hAm
    have hdef : Definable2 V fun p g ↦ ∃ f ∈ V, ∃ a ∈ V, p = ZFSet.pair f a ∧
        g = insert (ZFSet.pair (zfNat m) a) f := by
      have _ : zfNat.{u} m ∈ V := zfNat_mem_V19 m
      have h : Definable2 V fun p g ↦ ∃ f ∈ V, ∃ a ∈ V, p = ZFSet.pair f a ∧
          ∀ z ∈ V, z ∈ g ↔ z = ZFSet.pair (zfNat m) a ∨ z ∈ f := by zfdef
      exact h.of_iff fun ρ hρ ↦ by
        constructor
        · rintro ⟨f, hfm, a, ham, hp, hall⟩
          refine ⟨f, hfm, a, ham, hp, ZFSet.ext fun z ↦ ?_⟩
          by_cases hzm : z ∈ V
          · rw [hall z hzm, ZFSet.mem_insert_iff]
          · exact ⟨fun h1 ↦ (hzm (TransitiveModel.trans (hρ 1) h1)).elim,
              fun h1 ↦ (hzm (TransitiveModel.trans
                (insert_mem (pair_mem (zfNat_mem_V19 m) ham) hfm) h1)).elim⟩
        · rintro ⟨f, hfm, a, ham, hp, he⟩
          exact ⟨f, hfm, a, ham, hp, fun z _ ↦ by rw [he, ZFSet.mem_insert_iff]⟩
    let mp := ZFSet.pairSep (fun p g ↦ ∃ f ∈ V, ∃ a ∈ V, p = ZFSet.pair f a ∧
      g = insert (ZFSet.pair (zfNat m) a) f) (ZFSet.prod F A) G
    have hmp_m : mp ∈ V := pairSep_mem hdef hPm hGm
    have hstep_f : ∀ f ∈ F, ∀ a ∈ A, insert (ZFSet.pair (zfNat m) a) f ∈ G := fun f hf a ha ↦ by
      obtain ⟨hfm, hff⟩ := (mem_funsIn (zfNat_mem_V19 m) hAm).mp hf
      refine (mem_funsIn (zfNat_mem_V19 (m + 1)) hAm).mpr
        ⟨insert_mem (pair_mem (zfNat_mem_V19 m) (TransitiveModel.trans hAm ha)) hfm,
          fun z hz ↦ ?_, fun i hi ↦ ?_⟩
      · rcases ZFSet.mem_insert_iff.mp hz with rfl | hzf
        · exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (Nat.lt_succ_self m), ha⟩
        · obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hzf)
          exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hi, hv⟩
      · rcases ZFSet.mem_insert_iff.mp hi with rfl | him
        · refine ⟨a, ZFSet.mem_insert _ _, fun v hv ↦ ?_⟩
          rcases ZFSet.mem_insert_iff.mp hv with h1 | h1
          · exact (ZFSet.pair_inj.mp h1).2
          · exact (ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (hff.1 h1)).1).elim
        · obtain ⟨v, hvi, huniq⟩ := hff.2 i him
          refine ⟨v, ZFSet.mem_insert_of_mem _ hvi, fun v' hv' ↦ ?_⟩
          rcases ZFSet.mem_insert_iff.mp hv' with h1 | h1
          · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp h1).1 ▸ him)).elim
          · exact huniq v' h1
    have hmp_f : ZFSet.IsFunc (ZFSet.prod F A) G mp := ⟨Filling.pairSep_subset, fun p hp ↦ by
      obtain ⟨f, hf, a, ha, rfl⟩ := ZFSet.mem_prod.mp hp
      refine ⟨insert (ZFSet.pair (zfNat m) a) f,
        Filling.pair_mem_pairSep.mpr ⟨hp, hstep_f f hf a ha, f,
          TransitiveModel.trans hFm hf, a, TransitiveModel.trans hAm ha, rfl, rfl⟩,
        fun g hg ↦ ?_⟩
      obtain ⟨_, _, f', -, a', -, hpe, rfl⟩ := Filling.pair_mem_pairSep.mp hg
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe; rfl⟩
    have hran : ran mp = G := ZFSet.ext fun g ↦ by
      rw [mem_ran]
      refine ⟨fun ⟨_, h⟩ ↦ (ZFSet.pair_mem_prod.mp (hmp_f.1 h)).2, fun hg ↦ ?_⟩
      obtain ⟨hgm, hgf⟩ := (mem_funsIn (zfNat_mem_V19 (m + 1)) hAm).mp hg
      let f := restrict g (zfNat m)
      have hff : ZFSet.IsFunc (zfNat m) A f := ⟨fun z hz ↦ by
        obtain ⟨h1, i, hi, v, rfl⟩ := mem_restrict.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hi, (ZFSet.pair_mem_prod.mp (hgf.1 h1)).2⟩,
        fun i hi ↦ by
          obtain ⟨v, hvi, huniq⟩ := hgf.2 i (ZFSet.mem_insert_of_mem _ hi)
          exact ⟨v, mem_restrict.mpr ⟨hvi, i, hi, v, rfl⟩,
            fun v' hv' ↦ huniq v' (mem_restrict.mp hv').1⟩⟩
      have hfm : f ∈ V := by
        have _ := hgm; have _ : zfNat.{u} m ∈ V := zfNat_mem_V19 m
        have hEqf : f = ZFSet.sep (fun z ↦ ∃ i ∈ zfNat.{u} m, ∃ v ∈ V, z = ZFSet.pair i v) g :=
          ZFSet.ext fun z ↦ by
            rw [ZFSet.mem_sep, mem_restrict]
            exact and_congr_right fun hz ↦ exists_congr fun i ↦ and_congr_right fun _ ↦
              exists_congr fun v ↦ ⟨fun he ↦ ⟨by
                have hpm : ZFSet.pair i v ∈ V := he ▸ TransitiveModel.trans hgm hz
                have hab : ({i, v} : ZFSet.{u}) ∈ V :=
                  TransitiveModel.trans hpm (ZFSet.mem_insert_of_mem _
                    (ZFSet.mem_singleton.mpr rfl))
                exact TransitiveModel.trans hab (ZFSet.mem_insert_of_mem _
                  (ZFSet.mem_singleton.mpr rfl)),
                he⟩, And.right⟩
        rw [hEqf]; exact sep_mem_of_definable (by zfdef) hgm
      have hfF : f ∈ F := (mem_funsIn (zfNat_mem_V19 m) hAm).mpr ⟨hfm, hff⟩
      have haA : apply g (zfNat m) ∈ A :=
        apply_mem_codomain hgf (zfNat_mem_iff.mpr (Nat.lt_succ_self m))
      have heq_g : g = insert (ZFSet.pair (zfNat m) (apply g (zfNat m))) f :=
        ZFSet.ext fun z ↦ by
          constructor
          · intro hz
            obtain ⟨i, hi, v, _, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
            rcases ZFSet.mem_insert_iff.mp hi with rfl | him
            · exact ZFSet.mem_insert_iff.mpr (.inl (congrArg (ZFSet.pair _)
                (apply_eq_of_mem (isFunction_of_isFunc hgf) hz).symm))
            · exact ZFSet.mem_insert_of_mem _ (mem_restrict.mpr ⟨hz, i, him, v, rfl⟩)
          · intro hz
            rcases ZFSet.mem_insert_iff.mp hz with rfl | hzf
            · exact pair_apply_mem (isFunction_of_isFunc hgf)
                ((dom_eq_of_isFunc hgf).symm ▸ zfNat_mem_iff.mpr (Nat.lt_succ_self m))
            · exact (mem_restrict.mp hzf).1
      exact ⟨ZFSet.pair f (apply g (zfNat m)), Filling.pair_mem_pairSep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hfF, haA⟩, hg, f, hfm, apply g (zfNat m),
          TransitiveModel.trans hAm haA, rfl, heq_g⟩⟩
    have hG_eq : funsIn V (zfNat (m + 1)) A = ran mp := hran.symm
    rw [hG_eq]; exact countable_range hPm hPc hmp_m hmp_f

/-! ### 1. Internal pattern symbol and pattern code sets -/

/-- Internal set encoding `PatSym r j` relative to `D`. -/
def patSymCode (D : ZFSet.{u}) (r j : ℕ) : ZFSet.{u} :=
  (ZFSet.prod {zfNat.{u} 0} D) ∪
    ((ZFSet.prod {zfNat.{u} 1} (zfNat.{u} r)) ∪ (ZFSet.prod {zfNat.{u} 2} (zfNat.{u} j)))

/-- `patSymCode D r j ∈ V`. -/
theorem patSymCode_mem {D : ZFSet.{u}} (hDm : D ∈ V) (r j : ℕ) : patSymCode D r j ∈ V :=
  union_mem (prod_mem (insert_mem (zfNat_mem_V19 0) (empty_mem V)) hDm)
    (union_mem (prod_mem (insert_mem (zfNat_mem_V19 1) (empty_mem V)) (zfNat_mem_V19 r))
      (prod_mem (insert_mem (zfNat_mem_V19 2) (empty_mem V)) (zfNat_mem_V19 j)))

/-- `patSymCode D r j` is countable in `V` whenever `D` is countable in `V`. -/
theorem patSymCode_countable {D : ZFSet.{u}} (hDm : D ∈ V) (hDc : IsCountableIn V D) (r j : ℕ) :
    IsCountableIn V (patSymCode D r j) := by
  have hs0 : IsCountableIn V ({zfNat.{u} 0} : ZFSet.{u}) :=
    isCountableIn_insert (zfNat_mem_V19 0) (empty_mem V) isCountableIn_empty
  have hs1 : IsCountableIn V ({zfNat.{u} 1} : ZFSet.{u}) :=
    isCountableIn_insert (zfNat_mem_V19 1) (empty_mem V) isCountableIn_empty
  have hs2 : IsCountableIn V ({zfNat.{u} 2} : ZFSet.{u}) :=
    isCountableIn_insert (zfNat_mem_V19 2) (empty_mem V) isCountableIn_empty
  have h0m := insert_mem (zfNat_mem_V19 (V := V) 0) (empty_mem V)
  have h1m := insert_mem (zfNat_mem_V19 (V := V) 1) (empty_mem V)
  have h2m := insert_mem (zfNat_mem_V19 (V := V) 2) (empty_mem V)
  exact isCountableIn_union (prod_mem h0m hDm)
    (union_mem (prod_mem h1m (zfNat_mem_V19 r)) (prod_mem h2m (zfNat_mem_V19 j)))
    (isCountableIn_prod_bc h0m hDm hs0 hDc)
    (isCountableIn_union (prod_mem h1m (zfNat_mem_V19 r)) (prod_mem h2m (zfNat_mem_V19 j))
      (isCountableIn_prod_bc h1m (zfNat_mem_V19 r) hs1 (isCountableIn_zfNat (V := V) r))
      (isCountableIn_prod_bc h2m (zfNat_mem_V19 j) hs2 (isCountableIn_zfNat (V := V) j)))

/-- Internal set encoding `OutsidePat D r m j`. -/
def patCode (V : Set ZFSet.{u}) [TransitiveModel V] (D : ZFSet.{u}) (r m j : ℕ) : ZFSet.{u} :=
  ZFSet.sep (fun f ↦ ∀ q ∈ zfNat.{u} j, ∃ i ∈ zfNat.{u} m,
    apply f i = ZFSet.pair (zfNat.{u} 2) q) (funsIn V (zfNat.{u} m) (patSymCode D r j))

/-- `patCode V D r m j ∈ V`. -/
theorem patCode_mem {D : ZFSet.{u}} (hDm : D ∈ V) (r m j : ℕ) : patCode V D r m j ∈ V := by
  have _ : zfNat.{u} j ∈ V := zfNat_mem_V19 j
  have _ : zfNat.{u} m ∈ V := zfNat_mem_V19 m
  have _ : zfNat.{u} 2 ∈ V := zfNat_mem_V19 2
  exact sep_mem_of_definable (by zfdef [def_app (V := V), app_mem (V := V)])
    (funsIn_mem (M := V) (zfNat_mem_V19 m) (patSymCode_mem hDm r j))

/-- `patCode V D r m j` is countable in `V` whenever `D` is countable in `V`. -/
theorem patCode_countable {D : ZFSet.{u}} (hDm : D ∈ V) (hDc : IsCountableIn V D) (r m j : ℕ) :
    IsCountableIn V (patCode V D r m j) := by
  obtain ⟨g, hgm, hgf, hgi⟩ :=
    isCountableIn_funsIn_zfNat' (patSymCode_mem hDm r j) (patSymCode_countable hDm hDc r j) m
  have hsub : patCode V D r m j ⊆ funsIn V (zfNat m) (patSymCode D r j) := ZFSet.sep_subset
  have hrm : restrict g (patCode V D r m j) ∈ V := by
    have _ := patCode_mem (V := V) hDm r m j; have _ := hgm
    have hEq : restrict g (patCode V D r m j) =
        ZFSet.sep (fun z ↦ ∃ a ∈ patCode V D r m j, ∃ b ∈ V, z = ZFSet.pair a b) g :=
      ZFSet.ext fun z ↦ by
        rw [ZFSet.mem_sep, mem_restrict]
        exact and_congr_right fun hz ↦ exists_congr fun a ↦ and_congr_right fun _ ↦
          exists_congr fun b ↦ ⟨fun he ↦ ⟨by
            have hpm : ZFSet.pair a b ∈ V := he ▸ TransitiveModel.trans hgm hz
            have hab : ({a, b} : ZFSet.{u}) ∈ V :=
              TransitiveModel.trans hpm (ZFSet.mem_insert_of_mem _
                (ZFSet.mem_singleton.mpr rfl))
            exact TransitiveModel.trans hab (ZFSet.mem_insert_of_mem _
              (ZFSet.mem_singleton.mpr rfl)),
            he⟩, And.right⟩
    rw [hEq]; exact sep_mem_of_definable (by zfdef) hgm
  refine ⟨restrict g (patCode V D r m j), hrm,
    ⟨fun z hz ↦ by
      obtain ⟨hzg, a, ha, b, rfl⟩ := mem_restrict.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.pair_mem_prod.mp (hgf.1 hzg)).2⟩,
     fun a ha ↦ by
      obtain ⟨b, hba, hu⟩ := hgf.2 a (hsub ha)
      exact ⟨b, mem_restrict.mpr ⟨hba, a, ha, b, rfl⟩,
        fun b' hb' ↦ hu b' (mem_restrict.mp hb').1⟩⟩,
    fun a₁ ha₁ a₂ ha₂ b hb h1 h2 ↦ hgi a₁ (hsub ha₁) a₂ (hsub ha₂) b hb
      (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩

/-! ### 2. Encoding and decoding `OutsidePat` -/

/-- Encode a single `PatSym r j` as a `ZFSet`. -/
def encodeSym {r j : ℕ} : PatSym r j → ZFSet.{u}
  | .const d => ZFSet.pair (zfNat 0) d
  | .outer p => ZFSet.pair (zfNat 1) (zfNat p.val)
  | .fresh q => ZFSet.pair (zfNat 2) (zfNat q.val)

/-- Encode `π : OutsidePat D r m j` into `patCode V D r m j`. -/
def encodePat {D : ZFSet.{u}} {r m j : ℕ} (π : OutsidePat D r m j) : ZFSet.{u} :=
  zfFinSeq m fun i ↦ encodeSym (π.sym i)

/-- `encodePat π ∈ patCode V D r m j`. -/
theorem encodePat_mem {D : ZFSet.{u}} (hDm : D ∈ V) {r m j : ℕ} (π : OutsidePat D r m j) :
    encodePat π ∈ patCode V D r m j := by
  have henc_s : ∀ i : Fin m, encodeSym (π.sym i) ∈ patSymCode D r j := fun i ↦ by
    cases hs : π.sym i with
    | const d =>
      exact ZFSet.mem_union.mpr (.inl (ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.mem_singleton.mpr rfl, π.const_mem i d hs⟩))
    | outer p =>
      exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl (ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.mem_singleton.mpr rfl, index_mem p⟩))))
    | fresh q =>
      exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.mem_singleton.mpr rfl, index_mem q⟩))))
  refine ZFSet.mem_sep.mpr ⟨zfFinSeq_mem_funsIn' (patSymCode_mem hDm r j) henc_s, fun q hq ↦ ?_⟩
  obtain ⟨q', rfl⟩ := index_cases hq
  obtain ⟨i, hi⟩ := π.fresh_surj q'
  exact ⟨zfNat i.val, index_mem i, by dsimp only [encodePat]; rw [tuple_apply _ i, hi]; rfl⟩

/-- Decode a single symbol `s ∈ patSymCode D r j`. -/
def decodeSym {D : ZFSet.{u}} {r j : ℕ} {s : ZFSet.{u}} (hs : s ∈ patSymCode D r j) :
    PatSym r j := by
  classical
  exact if h0 : ∃ d ∈ D, s = ZFSet.pair (zfNat 0) d then .const h0.choose
  else if h1 : ∃ p : Fin r, s = ZFSet.pair (zfNat 1) (zfNat p.val) then .outer h1.choose
  else .fresh (by
    have h2 : ∃ q : Fin j, s = ZFSet.pair (zfNat 2) (zfNat q.val) := by
      rcases ZFSet.mem_union.mp hs with h | h
      · obtain ⟨t, ht, d, hd, rfl⟩ := ZFSet.mem_prod.mp h
        exact (h0 ⟨d, hd, by rw [ZFSet.mem_singleton.mp ht]⟩).elim
      · rcases ZFSet.mem_union.mp h with h | h
        · obtain ⟨t, ht, p, hp, rfl⟩ := ZFSet.mem_prod.mp h
          obtain ⟨p', rfl⟩ := index_cases hp
          exact (h1 ⟨p', by rw [ZFSet.mem_singleton.mp ht]⟩).elim
        · obtain ⟨t, ht, q, hq, rfl⟩ := ZFSet.mem_prod.mp h
          obtain ⟨q', rfl⟩ := index_cases hq
          exact ⟨q', by rw [ZFSet.mem_singleton.mp ht]⟩
    exact h2.choose)

/-- `encodeSym (decodeSym hs) = s`. -/
theorem encodeSym_decodeSym {D : ZFSet.{u}} {r j : ℕ} {s : ZFSet.{u}}
    (hs : s ∈ patSymCode D r j) : encodeSym (decodeSym hs) = s := by
  classical
  unfold decodeSym
  split_ifs with h0 h1
  · exact h0.choose_spec.2.symm
  · exact h1.choose_spec.symm
  · have h2 : ∃ q : Fin j, s = ZFSet.pair (zfNat 2) (zfNat q.val) := by
      rcases ZFSet.mem_union.mp hs with h | h
      · obtain ⟨t, ht, d, hd, rfl⟩ := ZFSet.mem_prod.mp h
        exact (h0 ⟨d, hd, by rw [ZFSet.mem_singleton.mp ht]⟩).elim
      · rcases ZFSet.mem_union.mp h with h | h
        · obtain ⟨t, ht, p, hp, rfl⟩ := ZFSet.mem_prod.mp h
          obtain ⟨p', rfl⟩ := index_cases hp
          exact (h1 ⟨p', by rw [ZFSet.mem_singleton.mp ht]⟩).elim
        · obtain ⟨t, ht, q, hq, rfl⟩ := ZFSet.mem_prod.mp h
          obtain ⟨q', rfl⟩ := index_cases hq
          exact ⟨q', by rw [ZFSet.mem_singleton.mp ht]⟩
    exact h2.choose_spec.symm

/-- `decodeSym` preserves `const ∈ D`. -/
theorem decodeSym_const_mem {D : ZFSet.{u}} {r j : ℕ} {s : ZFSet.{u}}
    (hs : s ∈ patSymCode D r j) {d : ZFSet.{u}} (he : decodeSym hs = .const d) : d ∈ D := by
  have h := encodeSym_decodeSym hs; rw [he] at h; dsimp only [encodeSym] at h
  rcases ZFSet.mem_union.mp hs with h0 | h12
  · obtain ⟨_, _, d', hd', hse⟩ := ZFSet.mem_prod.mp h0
    rw [hse] at h; exact (ZFSet.pair_inj.mp h).2 ▸ hd'
  · rcases ZFSet.mem_union.mp h12 with h1 | h2
    · obtain ⟨t, ht, _, _, hse⟩ := ZFSet.mem_prod.mp h1
      rw [hse, ZFSet.mem_singleton.mp ht] at h
      exact (Nat.zero_ne_one (zfNat_injective (ZFSet.pair_inj.mp h).1)).elim
    · obtain ⟨t, ht, _, _, hse⟩ := ZFSet.mem_prod.mp h2
      rw [hse, ZFSet.mem_singleton.mp ht] at h
      exact False.elim (by have := zfNat_injective (ZFSet.pair_inj.mp h).1; omega)

/-- `decodeSym` on `encodeSym sym` returns `sym`. -/
theorem decodeSym_encodeSym {D : ZFSet.{u}} {r j : ℕ} (sym : PatSym r j)
    (hmem : encodeSym sym ∈ patSymCode D r j) : decodeSym hmem = sym := by
  have h := encodeSym_decodeSym hmem
  cases hs : decodeSym hmem with
  | const d =>
    cases sym with
    | const d' => rw [hs] at h; exact congrArg PatSym.const (ZFSet.pair_inj.mp h).2
    | outer _ => rw [hs] at h; exact absurd (zfNat_injective (ZFSet.pair_inj.mp h).1) (by omega)
    | fresh _ => rw [hs] at h; exact absurd (zfNat_injective (ZFSet.pair_inj.mp h).1) (by omega)
  | outer p =>
    cases sym with
    | const _ => rw [hs] at h; exact absurd (zfNat_injective (ZFSet.pair_inj.mp h).1) (by omega)
    | outer p' =>
      rw [hs] at h; exact congrArg PatSym.outer (Fin.ext (zfNat_injective (ZFSet.pair_inj.mp h).2))
    | fresh _ => rw [hs] at h; exact absurd (zfNat_injective (ZFSet.pair_inj.mp h).1) (by omega)
  | fresh q =>
    cases sym with
    | const _ => rw [hs] at h; exact absurd (zfNat_injective (ZFSet.pair_inj.mp h).1) (by omega)
    | outer _ => rw [hs] at h; exact absurd (zfNat_injective (ZFSet.pair_inj.mp h).1) (by omega)
    | fresh q' =>
      rw [hs] at h; exact congrArg PatSym.fresh (Fin.ext (zfNat_injective (ZFSet.pair_inj.mp h).2))

/-- Decode `code ∈ patCode V D r m j` into an `OutsidePat D r m j`. -/
def decodePat {D : ZFSet.{u}} (hDm : D ∈ V) {r m j : ℕ} {code : ZFSet.{u}}
    (hcode : code ∈ patCode V D r m j) : OutsidePat D r m j where
  sym i := decodeSym (apply_mem_codomain
    ((mem_funsIn (TransitiveModel.trans omega_mem (zfNat_mem_omega m))
      (patSymCode_mem hDm r j)).mp (ZFSet.mem_sep.mp hcode).1).2 (index_mem i))
  const_mem i _ h := decodeSym_const_mem _ h
  fresh_surj q := by
    obtain ⟨i, hi, he⟩ := (ZFSet.mem_sep.mp hcode).2 (zfNat q.val) (index_mem q)
    obtain ⟨i', rfl⟩ := index_cases hi
    refine ⟨i', ?_⟩
    have hm := apply_mem_codomain
      ((mem_funsIn (zfNat_mem_V19 m) (patSymCode_mem hDm r j)).mp
        (ZFSet.mem_sep.mp hcode).1).2 (index_mem i')
    have h1 := decodeSym_encodeSym (D := D) (r := r) (j := j) (.fresh q)
      (by dsimp only [encodeSym]; rwa [← he])
    convert h1 using 2; exact he

/-- `encodePat (decodePat hDm hcode) = code`. -/
theorem encodePat_decodePat {D : ZFSet.{u}} (hDm : D ∈ V) {r m j : ℕ} {code : ZFSet.{u}}
    (hcode : code ∈ patCode V D r m j) : encodePat (decodePat hDm hcode) = code := by
  have hcf := ((mem_funsIn (zfNat_mem_V19 m) (patSymCode_mem hDm r j)).mp
    (ZFSet.mem_sep.mp hcode).1).2
  refine func_ext (tuple_func fun i ↦ by
      dsimp only [decodePat]; rw [encodeSym_decodeSym]; exact apply_mem_codomain hcf (index_mem i))
    hcf fun i hi ↦ ?_
  obtain ⟨s, rfl⟩ := index_cases hi
  dsimp only [encodePat]; rw [tuple_apply _ s]; dsimp only [decodePat]; exact encodeSym_decodeSym _

/-- `decodePat hDm (encodePat_mem hDm π) = π`. -/
theorem decodePat_encodePat {D : ZFSet.{u}} (hDm : D ∈ V) {r m j : ℕ} (π : OutsidePat D r m j) :
    decodePat hDm (encodePat_mem hDm π) = π := by
  cases π with
  | mk sym cm fs =>
    have hsym_eq : (decodePat hDm (encodePat_mem hDm ⟨sym, cm, fs⟩)).sym = sym := by
      funext i; dsimp only [decodePat, encodePat]
      have happ : apply (zfFinSeq m fun i ↦ encodeSym (sym i)) (zfNat i.val) = encodeSym (sym i) :=
        tuple_apply _ i
      have hmem1 := apply_mem_codomain
        ((mem_funsIn (zfNat_mem_V19 m) (patSymCode_mem hDm r j)).mp
          (ZFSet.mem_sep.mp (encodePat_mem hDm ⟨sym, cm, fs⟩)).1).2 (index_mem i)
      have h1 := decodeSym_encodeSym (D := D) (sym i) (by rwa [← happ])
      refine (Eq.trans ?_ h1)
      congr 1
    cases h : decodePat hDm (encodePat_mem hDm ⟨sym, cm, fs⟩) with
    | mk sym' cm' fs' =>
      rw [h] at hsym_eq; subst hsym_eq; rfl

/-! ### 3. Internal `substLastCode` on `patCode V D r m (j + 1)` -/

/-- Internal `substLast` replacing symbol `(2, j)` by `(0, d)`. -/
def substLastCode (m j : ℕ) (code d : ZFSet.{u}) : ZFSet.{u} :=
  zfFinSeq m fun i ↦
    @ite _ (apply code (zfNat i.val) = ZFSet.pair (zfNat 2) (zfNat j)) (Classical.propDecidable _)
      (ZFSet.pair (zfNat 0) d) (apply code (zfNat i.val))

/-- `substLastCode` maps `patCode V D r m (j + 1)` and `d ∈ D` into `patCode V D r m j`. -/
theorem substLastCode_mem {D : ZFSet.{u}} (hDm : D ∈ V) {r m j : ℕ}
    {code d : ZFSet.{u}} (hcode : code ∈ patCode V D r m (j + 1)) (hd : d ∈ D) :
    substLastCode m j code d ∈ patCode V D r m j := by
  classical
  have hcf := ((mem_funsIn (zfNat_mem_V19 m) (patSymCode_mem hDm r (j + 1))).mp
    (ZFSet.mem_sep.mp hcode).1).2
  have hval_mem : ∀ i : Fin m,
      @ite _ (apply code (zfNat i.val) = ZFSet.pair (zfNat 2) (zfNat j))
        (Classical.propDecidable _) (ZFSet.pair (zfNat 0) d) (apply code (zfNat i.val)) ∈
      patSymCode D r j := fun i ↦ by
    split_ifs with he
    · exact ZFSet.mem_union.mpr (.inl (ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.mem_singleton.mpr rfl, hd⟩))
    · have hm := apply_mem_codomain hcf (index_mem i)
      rcases ZFSet.mem_union.mp hm with h0 | h12
      · exact ZFSet.mem_union.mpr (.inl h0)
      · rcases ZFSet.mem_union.mp h12 with h1 | h2
        · exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl h1)))
        · obtain ⟨t, ht, q, hq, hqe⟩ := ZFSet.mem_prod.mp h2
          obtain ⟨q', rfl⟩ := index_cases hq
          have hqne : q'.val ≠ j := fun h ↦
            he (by rw [hqe, ZFSet.mem_singleton.mp ht, h])
          refine ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr ?_)))
          rw [hqe, ZFSet.mem_singleton.mp ht]
          exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl,
            index_mem (⟨q'.val, by omega⟩ : Fin j)⟩
  refine ZFSet.mem_sep.mpr ⟨zfFinSeq_mem_funsIn' (patSymCode_mem hDm r j) hval_mem, fun q hq ↦ ?_⟩
  obtain ⟨q', rfl⟩ := index_cases hq
  obtain ⟨i, hi, hei⟩ := (ZFSet.mem_sep.mp hcode).2 (zfNat q'.val) (index_mem ⟨q'.val, by omega⟩)
  obtain ⟨i', rfl⟩ := index_cases hi
  refine ⟨zfNat i'.val, index_mem i', ?_⟩
  dsimp only [substLastCode]; rw [tuple_apply _ i', hei]
  rw [ite_eq_right (fun h ↦ absurd (zfNat_injective (ZFSet.pair_inj.mp h).2) (by omega))]

/-- `substLastCode` corresponds exactly to `OutsidePat.substLast`. -/
theorem substLastCode_eq_encodePat {D : ZFSet.{u}} (hDm : D ∈ V) {r m j : ℕ}
    (π : OutsidePat D r m (j + 1)) {d : ZFSet.{u}} (hd : d ∈ D) :
    substLastCode m j (encodePat π) d = encodePat (π.substLast hd) := by
  have h1 := ((mem_funsIn (zfNat_mem_V19 m) (patSymCode_mem hDm r j)).mp
    (ZFSet.mem_sep.mp (substLastCode_mem hDm (encodePat_mem hDm π) hd)).1).2
  have h2 := ((mem_funsIn (zfNat_mem_V19 m) (patSymCode_mem hDm r j)).mp
    (ZFSet.mem_sep.mp (encodePat_mem hDm (π.substLast hd))).1).2
  refine func_ext h1 h2 fun i hi ↦ ?_
  obtain ⟨s, rfl⟩ := index_cases hi
  dsimp only [substLastCode, encodePat, OutsidePat.substLast]
  rw [tuple_apply _ s, tuple_apply _ s, tuple_apply _ s]
  cases hs : π.sym s with
  | const c =>
    dsimp only [encodeSym]
    have hne : ZFSet.pair (zfNat 0) c ≠ ZFSet.pair (zfNat 2) (zfNat j) :=
      fun h ↦ absurd (zfNat_injective (ZFSet.pair_inj.mp h).1) (by omega)
    exact ite_eq_right hne
  | outer p =>
    dsimp only [encodeSym]
    have hne : ZFSet.pair (zfNat 1) (zfNat p.val) ≠ ZFSet.pair (zfNat 2) (zfNat j) :=
      fun h ↦ absurd (zfNat_injective (ZFSet.pair_inj.mp h).1) (by omega)
    exact ite_eq_right hne
  | fresh q =>
    dsimp only [encodeSym]
    by_cases hlt : q.val < j
    · have hne : ZFSet.pair (zfNat 2) (zfNat q.val) ≠ ZFSet.pair (zfNat 2) (zfNat j) :=
        fun h ↦ absurd (zfNat_injective (ZFSet.pair_inj.mp h).2) (by omega)
      rw [dite_eq_left hlt]; exact ite_eq_right hne
    · have hqj : q.val = j := by omega
      rw [dite_eq_right hlt]
      exact ite_eq_left (congrArg (ZFSet.pair (zfNat 2)) (congrArg zfNat hqj))

/-- Membership characterization for `zfFinSeq m f`. -/
theorem mem_zfFinSeq_iff {m : ℕ} {f : Fin m → ZFSet.{u}} {z : ZFSet.{u}} :
    z ∈ zfFinSeq m f ↔ ∃ i : Fin m, z = ZFSet.pair (zfNat i.val) (f i) := by
  induction m with
  | zero =>
    change z ∈ (∅ : ZFSet.{u}) ↔ _
    exact ⟨fun h ↦ (ZFSet.notMem_empty z h).elim, fun ⟨i, _⟩ ↦ i.elim0⟩
  | succ m ih =>
    change z ∈ insert (ZFSet.pair (zfNat m) (f (Fin.last m)))
      (zfFinSeq m fun i ↦ f i.castSucc) ↔ _
    rw [ZFSet.mem_insert_iff, ih]
    constructor
    · rintro (rfl | ⟨i, rfl⟩)
      · exact ⟨Fin.last m, rfl⟩
      · exact ⟨i.castSucc, rfl⟩
    · rintro ⟨i, rfl⟩
      by_cases h : i.val = m
      · exact .inl (by have : i = Fin.last m := Fin.ext h; subst this; rfl)
      · exact .inr ⟨⟨i.val, by omega⟩, rfl⟩

/-- Uniform definability of `out = substLastCode m j code d`. -/
theorem def_substLastCode (m j : ℕ) :
    Definable3 V fun out code d ↦ out = substLastCode m j code d := by
  have _ : zfNat.{u} 0 ∈ V := zfNat_mem_V19 0
  have _ : zfNat.{u} 2 ∈ V := zfNat_mem_V19 2
  have _ : zfNat.{u} m ∈ V := zfNat_mem_V19 m
  have _ : zfNat.{u} j ∈ V := zfNat_mem_V19 j
  have h1 : Definable3 V fun out code d ↦
      ∀ z ∈ V, z ∈ out ↔ ∃ i ∈ zfNat.{u} m, ∃ v ∈ V,
        ((apply code i = ZFSet.pair (zfNat 2) (zfNat j) ∧ v = ZFSet.pair (zfNat 0) d) ∨
         (apply code i ≠ ZFSet.pair (zfNat 2) (zfNat j) ∧ v = apply code i)) ∧
        z = ZFSet.pair i v := by zfdef [def_app (V := V), app_mem (V := V)]
  exact h1.of_iff fun ρ hρ ↦ by
    have hsm : substLastCode m j (ρ 1) (ρ 2) ∈ V := zfFinSeq_mem_V19 fun i ↦ by
      by_cases he : apply (ρ 1) (zfNat i.val) = ZFSet.pair (zfNat 2) (zfNat j)
      · simp only [he, ↓reduceIte]; exact pair_mem (zfNat_mem_V19 0) (hρ 2)
      · simp only [he, ↓reduceIte]; exact apply_mem (hρ 1) (zfNat_mem_V19 i.val)
    have hmem_iff : ∀ z, z ∈ substLastCode m j (ρ 1) (ρ 2) ↔ ∃ i ∈ zfNat.{u} m, ∃ v ∈ V,
        ((apply (ρ 1) i = ZFSet.pair (zfNat 2) (zfNat j) ∧ v = ZFSet.pair (zfNat 0) (ρ 2)) ∨
         (apply (ρ 1) i ≠ ZFSet.pair (zfNat 2) (zfNat j) ∧ v = apply (ρ 1) i)) ∧
        z = ZFSet.pair i v := fun z ↦ by
      unfold substLastCode; rw [mem_zfFinSeq_iff]
      constructor
      · rintro ⟨i, rfl⟩
        by_cases he : apply (ρ 1) (zfNat i.val) = ZFSet.pair (zfNat 2) (zfNat j)
        · exact ⟨zfNat i.val, index_mem i, ZFSet.pair (zfNat 0) (ρ 2),
            pair_mem (zfNat_mem_V19 0) (hρ 2), .inl ⟨he, rfl⟩, by simp only [he, ↓reduceIte]⟩
        · exact ⟨zfNat i.val, index_mem i, apply (ρ 1) (zfNat i.val),
            apply_mem (hρ 1) (zfNat_mem_V19 i.val), .inr ⟨he, rfl⟩, by simp only [he, ↓reduceIte]⟩
      · rintro ⟨i, hi, v, -, (⟨he, rfl⟩ | ⟨hne, rfl⟩), rfl⟩
        · obtain ⟨i', rfl⟩ := index_cases hi
          exact ⟨i', by simp only [he, ↓reduceIte]⟩
        · obtain ⟨i', rfl⟩ := index_cases hi
          exact ⟨i', by simp only [hne, ↓reduceIte]⟩
    constructor
    · intro hall; refine ZFSet.ext fun z ↦ ?_
      by_cases hzm : z ∈ V
      · rw [hall z hzm, hmem_iff z]
      · exact ⟨fun h1 ↦ (hzm (TransitiveModel.trans (hρ 0) h1)).elim,
          fun h1 ↦ (hzm (TransitiveModel.trans hsm h1)).elim⟩
    · intro he z _; rw [he, hmem_iff z]

/-! ### 4. Pattern pullback of Borel relations -/

/-- Pull back a relation `A ∈ borel V X (zfNat (r + m + ext))` along an
`OutsidePat D r m j` to `tuples V X (zfNat (r + j + ext))`. -/
def patPullback (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u})
    {D : ZFSet.{u}} {r m j : ℕ} (ext : ℕ) (π : OutsidePat D r m j) (A : ZFSet.{u}) : ZFSet.{u} :=
  let mapTuple (t : ZFSet.{u}) : ZFSet.{u} :=
    zfFinSeq (r + m + ext) fun p ↦
      if h1 : p.val < r then apply t (zfNat p.val)
      else if h2 : p.val < r + m then
        match π.sym ⟨p.val - r, by omega⟩ with
        | .const d => d
        | .outer q => apply t (zfNat q.val)
        | .fresh q => apply t (zfNat (r + q.val))
      else apply t (zfNat (r + j + (p.val - (r + m))))
  ZFSet.sep (fun t ↦ mapTuple t ∈ A) (tuples V X (zfNat (r + j + ext)))

/-- Internal `ZFSet` version of `patPullback`, parameterized by `code ∈ patCode V D r m j`. -/
def patPullbackZF (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u})
    (r m j ext : ℕ) (code A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ s ∈ tuples V X (zfNat (r + m + ext)),
    (∀ p ∈ zfNat.{u} r, apply s p = apply t p) ∧
    (∀ i ∈ zfNat.{u} m,
      (∃ d ∈ V, apply code i = ZFSet.pair (zfNat 0) d ∧
        apply s (ordAdd (zfNat r) i) = d) ∨
      (∃ q ∈ zfNat.{u} r, apply code i = ZFSet.pair (zfNat 1) q ∧
        apply s (ordAdd (zfNat r) i) = apply t q) ∨
      (∃ q ∈ zfNat.{u} j, apply code i = ZFSet.pair (zfNat 2) q ∧
        apply s (ordAdd (zfNat r) i) = apply t (ordAdd (zfNat r) q))) ∧
    (∀ w ∈ zfNat.{u} ext,
      apply s (ordAdd (zfNat (r + m)) w) = apply t (ordAdd (zfNat (r + j)) w)) ∧
    s ∈ A) (tuples V X (zfNat (r + j + ext)))

/-- `patPullbackZF` equals `patPullback` when `code = encodePat π`. -/
theorem patPullbackZF_eq (hx : X ∈ V) {D : ZFSet.{u}} (hDX : D ⊆ X)
    {r m j : ℕ} (ext : ℕ) (π : OutsidePat D r m j) (A : ZFSet.{u}) :
    patPullbackZF V X r m j ext (encodePat π) A = patPullback V X ext π A := by
  ext t; simp only [patPullbackZF, patPullback, ZFSet.mem_sep]
  refine and_congr_right fun ht ↦ ?_
  have htf := (mem_tuples hx (zfNat_mem_omega (r + j + ext))).mp ht
  let f : Fin (r + m + ext) → ZFSet.{u} := fun p ↦
    if h1 : p.val < r then apply t (zfNat p.val)
    else if h2 : p.val < r + m then
      match π.sym ⟨p.val - r, by omega⟩ with
      | .const d => d
      | .outer q => apply t (zfNat q.val)
      | .fresh q => apply t (zfNat (r + q.val))
    else apply t (zfNat (r + j + (p.val - (r + m))))
  have hfX : ∀ p : Fin (r + m + ext), f p ∈ X := fun p ↦ by
    dsimp only [f]
    split_ifs with h1 h2
    · exact apply_mem_codomain htf (index_mem ⟨p.val, by omega⟩)
    · cases hs : π.sym ⟨p.val - r, by omega⟩ with
      | const d => exact hDX (π.const_mem _ d hs)
      | outer q => exact apply_mem_codomain htf (index_mem ⟨q.val, by omega⟩)
      | fresh q => exact apply_mem_codomain htf (index_mem ⟨r + q.val, by omega⟩)
    · exact apply_mem_codomain htf (index_mem ⟨r + j + (p.val - (r + m)), by omega⟩)
  have hsm : zfFinSeq (r + m + ext) f ∈ tuples V X (zfNat (r + m + ext)) :=
    (mem_tuples hx (zfNat_mem_omega (r + m + ext))).mpr (tuple_func hfX)
  constructor
  · rintro ⟨s, hs, h1, h2, h3, hsA⟩
    have hse : s = zfFinSeq (r + m + ext) f :=
      func_ext ((mem_tuples hx (zfNat_mem_omega _)).mp hs) (tuple_func hfX) fun idx hidx ↦ by
        obtain ⟨p, rfl⟩ := index_cases hidx
        rw [tuple_apply f p]; dsimp only [f]
        by_cases hp1 : p.val < r
        · rw [dite_eq_left hp1]; exact h1 (zfNat p.val) (index_mem ⟨p.val, hp1⟩)
        · rw [dite_eq_right hp1]
          by_cases hp2 : p.val < r + m
          · rw [dite_eq_left hp2]
            have hi := h2 (zfNat (p.val - r)) (index_mem ⟨p.val - r, by omega⟩)
            rw [ordAdd_zfNat, show r + (p.val - r) = p.val by omega] at hi
            dsimp only [encodePat] at hi
            rw [tuple_apply _ ⟨p.val - r, by omega⟩] at hi
            cases hsym : π.sym ⟨p.val - r, by omega⟩ with
            | const d =>
              rw [hsym] at hi; dsimp only [encodeSym] at hi
              rcases hi with ⟨_, _, he, hval⟩ | ⟨_, _, he, _⟩ | ⟨_, _, he, _⟩
              · rw [hval, (ZFSet.pair_inj.mp he).2]
              · exact absurd (zfNat_injective (ZFSet.pair_inj.mp he).1) (by omega)
              · exact absurd (zfNat_injective (ZFSet.pair_inj.mp he).1) (by omega)
            | outer q =>
              simp only [hsym, encodeSym] at hi
              rcases hi with ⟨_, _, he, _⟩ | ⟨_, _, he, hval⟩ | ⟨_, _, he, _⟩
              · exact absurd (zfNat_injective (ZFSet.pair_inj.mp he).1) (by omega)
              · exact hval.trans (congrArg (apply t) (ZFSet.pair_inj.mp he).2.symm)
              · exact absurd (zfNat_injective (ZFSet.pair_inj.mp he).1) (by omega)
            | fresh q =>
              simp only [hsym, encodeSym] at hi
              rcases hi with ⟨_, _, he, _⟩ | ⟨_, _, he, _⟩ | ⟨_, _, he, hval⟩
              · exact absurd (zfNat_injective (ZFSet.pair_inj.mp he).1) (by omega)
              · exact absurd (zfNat_injective (ZFSet.pair_inj.mp he).1) (by omega)
              · exact hval.trans (congrArg (apply t)
                  ((congrArg (ordAdd (zfNat r)) (ZFSet.pair_inj.mp he).2.symm).trans
                    (ordAdd_zfNat r q.val)))
          · rw [dite_eq_right hp2]
            have hw := h3 (zfNat (p.val - (r + m))) (index_mem ⟨p.val - (r + m), by omega⟩)
            rw [ordAdd_zfNat, ordAdd_zfNat, show r + m + (p.val - (r + m)) = p.val by omega] at hw
            exact hw
    exact hse ▸ hsA
  · intro hA
    refine ⟨zfFinSeq (r + m + ext) f, hsm, ?_, ?_, ?_, hA⟩
    · intro p hp; obtain ⟨q, rfl⟩ := index_cases hp
      rw [tuple_apply f ⟨q.val, by omega⟩]; dsimp only [f]; rw [dite_eq_left q.isLt]
    · intro i hi; obtain ⟨i', rfl⟩ := index_cases hi
      rw [ordAdd_zfNat, tuple_apply f ⟨r + i'.val, by omega⟩]
      dsimp only [f, encodePat]
      rw [dite_eq_right (by omega : ¬ r + i'.val < r),
        dite_eq_left (by omega : r + i'.val < r + m),
        tuple_apply _ i']
      have hsub : (⟨r + i'.val - r, by omega⟩ : Fin m) = i' := Fin.ext (by dsimp; omega)
      cases hsym : π.sym i' with
      | const d =>
        have hdm : d ∈ V := TransitiveModel.trans hx (hDX (π.const_mem i' d hsym))
        refine .inl ⟨d, hdm, by dsimp only [encodeSym], ?_⟩
        simp only [hsub, hsym]
      | outer q =>
        refine .inr (.inl ⟨zfNat q.val, index_mem q, by dsimp only [encodeSym], ?_⟩)
        simp only [hsub, hsym]
      | fresh q =>
        refine .inr (.inr ⟨zfNat q.val, index_mem q, by dsimp only [encodeSym], ?_⟩)
        simp only [hsub, hsym, ordAdd_zfNat]
    · intro w hw; obtain ⟨w', rfl⟩ := index_cases hw
      rw [ordAdd_zfNat, ordAdd_zfNat, tuple_apply f ⟨r + m + w'.val, by omega⟩]
      dsimp only [f]
      rw [dite_eq_right (by omega : ¬ r + m + w'.val < r),
        dite_eq_right (by omega : ¬ r + m + w'.val < r + m)]
      congr 1; congr 1; omega

/-- `patPullback V X ext π A ∈ borel V X (zfNat (r + j + ext))` whenever
`A ∈ borel V X (zfNat (r + m + ext))`. -/
theorem patPullback_borel (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V)
    {D : ZFSet.{u}} (hDm : D ∈ V) (hDX : D ⊆ X)
    {r m j : ℕ} (ext : ℕ) (π : OutsidePat D r m j)
    {A : ZFSet.{u}} (hA : A ∈ borel V X (zfNat (r + m + ext))) :
    patPullback V X ext π A ∈ borel V X (zfNat (r + j + ext)) := by
  let _ := hreals
  let mapT (t : ZFSet.{u}) : ZFSet.{u} :=
    zfFinSeq (r + m + ext) fun p ↦
      if h1 : p.val < r then apply t (zfNat p.val)
      else if h2 : p.val < r + m then
        match π.sym ⟨p.val - r, by omega⟩ with
        | .const d => d
        | .outer q => apply t (zfNat q.val)
        | .fresh q => apply t (zfNat (r + q.val))
      else apply t (zfNat (r + j + (p.val - (r + m))))
  have hmap_mem : ∀ t ∈ tuples V X (zfNat (r + j + ext)),
      mapT t ∈ tuples V X (zfNat (r + m + ext)) := fun t ht ↦ by
    have htf := (mem_tuples hx (zfNat_mem_omega (r + j + ext))).mp ht
    refine (mem_tuples hx (zfNat_mem_omega (r + m + ext))).mpr (tuple_func fun p ↦ ?_)
    split_ifs with h1 h2
    · exact apply_mem_codomain htf (index_mem ⟨p.val, by omega⟩)
    · cases hs : π.sym ⟨p.val - r, by omega⟩ with
      | const d => exact hDX (π.const_mem _ d hs)
      | outer q => exact apply_mem_codomain htf (index_mem ⟨q.val, by omega⟩)
      | fresh q => exact apply_mem_codomain htf (index_mem ⟨r + q.val, by omega⟩)
    · exact apply_mem_codomain htf (index_mem ⟨r + j + (p.val - (r + m)), by omega⟩)
  have hdef_map : Definable2 V fun s t ↦
      t ∈ tuples V X (zfNat (r + j + ext)) ∧ s = mapT t := by
    have h := patPullbackZF_eq (V := V) (X := X) hx hDX ext π
    have hcode_m : encodePat π ∈ V :=
      TransitiveModel.trans (patCode_mem hDm r m j) (encodePat_mem hDm π)
    have _ := hcode_m; have _ := tuples_mem _ hx _ (zfNat_mem_V19 (r + j + ext))
    have _ : zfNat.{u} 0 ∈ V := zfNat_mem_V19 0
    have _ : zfNat.{u} 1 ∈ V := zfNat_mem_V19 1
    have _ : zfNat.{u} 2 ∈ V := zfNat_mem_V19 2
    have _ : zfNat.{u} r ∈ V := zfNat_mem_V19 r
    have _ : zfNat.{u} m ∈ V := zfNat_mem_V19 m
    have _ : zfNat.{u} j ∈ V := zfNat_mem_V19 j
    have _ : zfNat.{u} ext ∈ V := zfNat_mem_V19 ext
    have _ : zfNat.{u} (r + m) ∈ V := zfNat_mem_V19 (r + m)
    have _ : zfNat.{u} (r + j) ∈ V := zfNat_mem_V19 (r + j)
    have _ : zfNat.{u} (r + m + ext) ∈ V := zfNat_mem_V19 (r + m + ext)
    have _ := tuples_mem _ hx _ (zfNat_mem_V19 (r + m + ext))
    have hadd := definable3_ordAdd (M := V)
    have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
    have h1 : Definable2 V fun s t ↦
        t ∈ tuples V X (zfNat (r + j + ext)) ∧ s ∈ tuples V X (zfNat (r + m + ext)) ∧
        (∀ p ∈ zfNat.{u} r, apply s p = apply t p) ∧
        (∀ i ∈ zfNat.{u} m, ∃ ri ∈ V, ri = ordAdd (zfNat r) i ∧
          ((∃ d ∈ V, apply (encodePat π) i = ZFSet.pair (zfNat 0) d ∧ apply s ri = d) ∨
           (∃ q ∈ zfNat.{u} r, apply (encodePat π) i = ZFSet.pair (zfNat 1) q ∧
              apply s ri = apply t q) ∨
           (∃ q ∈ zfNat.{u} j, apply (encodePat π) i = ZFSet.pair (zfNat 2) q ∧
              ∃ rq ∈ V, rq = ordAdd (zfNat r) q ∧ apply s ri = apply t rq))) ∧
        (∀ w ∈ zfNat.{u} ext, ∃ mw ∈ V, mw = ordAdd (zfNat (r + m)) w ∧
          ∃ jw ∈ V, jw = ordAdd (zfNat (r + j)) w ∧ apply s mw = apply t jw) := by
      zfdef [hadd, hadd_m, def_app (V := V), app_mem (V := V)]
    exact h1.of_iff fun ρ _ ↦ by
      refine and_congr_right fun ht ↦ ?_
      have hEq_s := h {ρ 0}
      have hbody : ∀ (s t : ZFSet.{u}),
          ((∀ i ∈ zfNat.{u} m, ∃ ri ∈ V, ri = ordAdd (zfNat r) i ∧
            ((∃ d ∈ V, apply (encodePat π) i = ZFSet.pair (zfNat 0) d ∧ apply s ri = d) ∨
             (∃ q ∈ zfNat.{u} r, apply (encodePat π) i = ZFSet.pair (zfNat 1) q ∧
                apply s ri = apply t q) ∨
             (∃ q ∈ zfNat.{u} j, apply (encodePat π) i = ZFSet.pair (zfNat 2) q ∧
                ∃ rq ∈ V, rq = ordAdd (zfNat r) q ∧ apply s ri = apply t rq))) ∧
           (∀ w ∈ zfNat.{u} ext, ∃ mw ∈ V, mw = ordAdd (zfNat (r + m)) w ∧
            ∃ jw ∈ V, jw = ordAdd (zfNat (r + j)) w ∧ apply s mw = apply t jw)) ↔
          ((∀ i ∈ zfNat.{u} m,
            (∃ d ∈ V, apply (encodePat π) i = ZFSet.pair (zfNat 0) d ∧
              apply s (ordAdd (zfNat r) i) = d) ∨
            (∃ q ∈ zfNat.{u} r, apply (encodePat π) i = ZFSet.pair (zfNat 1) q ∧
              apply s (ordAdd (zfNat r) i) = apply t q) ∨
            (∃ q ∈ zfNat.{u} j, apply (encodePat π) i = ZFSet.pair (zfNat 2) q ∧
              apply s (ordAdd (zfNat r) i) = apply t (ordAdd (zfNat r) q))) ∧
           (∀ w ∈ zfNat.{u} ext,
            apply s (ordAdd (zfNat (r + m)) w) = apply t (ordAdd (zfNat (r + j)) w))) :=
        fun s t ↦ and_congr
          (forall_congr' fun i ↦ imp_congr_right fun hi ↦
            ⟨fun ⟨_, _, rfl, hd⟩ ↦ hd.elim .inl (fun h2 ↦ h2.elim (.inr ∘ .inl)
              (fun ⟨q, hq, he, _, _, rfl, hv⟩ ↦ .inr (.inr ⟨q, hq, he, hv⟩))),
             fun hd ↦ ⟨_, hadd_m _ (zfNat_mem_V19 r) _ (TransitiveModel.trans (zfNat_mem_V19 m) hi),
               rfl, hd.elim .inl (fun h2 ↦ h2.elim (.inr ∘ .inl)
                 (fun ⟨q, hq, he, hv⟩ ↦ .inr (.inr ⟨q, hq, he, _, hadd_m _ (zfNat_mem_V19 r) _
                   (TransitiveModel.trans (zfNat_mem_V19 j) hq), rfl, hv⟩)))⟩⟩)
          (forall_congr' fun w ↦ imp_congr_right fun hw ↦
            ⟨fun ⟨_, _, rfl, _, _, rfl, hv⟩ ↦ hv,
             fun hv ↦ ⟨_, hadd_m _ (zfNat_mem_V19 (r + m)) _
               (TransitiveModel.trans (zfNat_mem_V19 ext) hw), rfl,
               _, hadd_m _ (zfNat_mem_V19 (r + j)) _
               (TransitiveModel.trans (zfNat_mem_V19 ext) hw), rfl, hv⟩⟩)
      constructor
      · rintro ⟨hsm, h1', h2', h3'⟩
        have ⟨h2'', h3''⟩ := (hbody (ρ 0) (ρ 1)).mp ⟨h2', h3'⟩
        have hmem : ρ 1 ∈ patPullbackZF V X r m j ext (encodePat π) {ρ 0} :=
          ZFSet.mem_sep.mpr ⟨ht, ρ 0, hsm, h1', h2'', h3'', ZFSet.mem_singleton.mpr rfl⟩
        rw [hEq_s, patPullback, ZFSet.mem_sep] at hmem
        exact (ZFSet.mem_singleton.mp hmem.2).symm
      · rintro he
        have hmem : ρ 1 ∈ patPullback V X ext π {ρ 0} := by
          unfold patPullback
          exact ZFSet.mem_sep.mpr ⟨ht, ZFSet.mem_singleton.mpr he.symm⟩
        rw [← hEq_s, patPullbackZF, ZFSet.mem_sep] at hmem
        obtain ⟨-, s, hsm, h1', h2', h3', hs_eq⟩ := hmem
        rw [ZFSet.mem_singleton.mp hs_eq] at hsm h1' h2' h3'
        have ⟨h2'', h3''⟩ := (hbody (ρ 0) (ρ 1)).mpr ⟨h2', h3'⟩
        exact ⟨hsm, h1', h2'', h3''⟩
  refine borel_preimage_of_cyl hx mapT hmap_mem hdef_map (fun C hC ↦ ?_) hA
  obtain ⟨-, -, i, hi, n, hn, v, hv, hCiff⟩ :=
    (mem_cylinders hx (zfNat_mem_V19 (r + m + ext))).mp hC
  obtain ⟨p, rfl⟩ := index_cases hi
  have happ : ∀ t ∈ tuples V X (zfNat (r + j + ext)),
      apply (mapT t) (zfNat p.val) =
      if h1 : p.val < r then apply t (zfNat p.val)
      else if h2 : p.val < r + m then
        match π.sym ⟨p.val - r, by omega⟩ with
        | .const d => d
        | .outer q => apply t (zfNat q.val)
        | .fresh q => apply t (zfNat (r + q.val))
      else apply t (zfNat (r + j + (p.val - (r + m)))) := fun t _ ↦ tuple_apply _ p
  have hEq : ZFSet.sep (fun t ↦ mapT t ∈ C) (tuples V X (zfNat (r + j + ext))) =
      ZFSet.sep (fun t ↦ apply (apply (mapT t) (zfNat p.val)) n = v)
        (tuples V X (zfNat (r + j + ext))) :=
    ZFSet.ext fun t ↦ by
      simp only [ZFSet.mem_sep]
      exact and_congr_right fun ht ↦ hCiff _ (hmap_mem t ht)
  rw [hEq]
  by_cases h1 : p.val < r
  · have hEq_c : ZFSet.sep (fun t ↦ apply (apply (mapT t) (zfNat p.val)) n = v)
        (tuples V X (zfNat (r + j + ext))) =
        ZFSet.sep (fun t ↦ apply (apply t (zfNat p.val)) n = v)
        (tuples V X (zfNat (r + j + ext))) :=
      ZFSet.ext fun t ↦ by
        simp only [ZFSet.mem_sep]
        exact and_congr_right fun ht ↦ by rw [happ t ht, dite_eq_left h1]
    rw [hEq_c]
    exact coordinate hx (zfNat_mem_V19 (r + j + ext))
      (index_mem (⟨p.val, by omega⟩ : Fin (r + j + ext))) hn hv
  · by_cases h2 : p.val < r + m
    · cases hsym : π.sym ⟨p.val - r, by omega⟩ with
      | const d =>
        by_cases hdv : apply d n = v
        · have hEq_c : ZFSet.sep (fun t ↦ apply (apply (mapT t) (zfNat p.val)) n = v)
              (tuples V X (zfNat (r + j + ext))) = tuples V X (zfNat (r + j + ext)) :=
            ZFSet.ext fun t ↦ by
              simp only [ZFSet.mem_sep]
              exact ⟨And.left, fun ht ↦ ⟨ht, by
                rw [happ t ht, dite_eq_right h1, dite_eq_left h2, hsym]; exact hdv⟩⟩
          rw [hEq_c]; exact tuples_mem_borel' hx (r + j + ext)
        · have hEq_c : ZFSet.sep (fun t ↦ apply (apply (mapT t) (zfNat p.val)) n = v)
              (tuples V X (zfNat (r + j + ext))) = ∅ :=
            ZFSet.ext fun t ↦ by
              simp only [ZFSet.mem_sep, ZFSet.notMem_empty, iff_false]
              rintro ⟨ht, he⟩
              rw [happ t ht, dite_eq_right h1, dite_eq_left h2, hsym] at he
              exact hdv he
          rw [hEq_c]; exact (borel_closed hx (zfNat_mem_V19 (r + j + ext))).empty
      | outer q =>
        have hEq_c : ZFSet.sep (fun t ↦ apply (apply (mapT t) (zfNat p.val)) n = v)
            (tuples V X (zfNat (r + j + ext))) =
            ZFSet.sep (fun t ↦ apply (apply t (zfNat q.val)) n = v)
            (tuples V X (zfNat (r + j + ext))) :=
          ZFSet.ext fun t ↦ by
            simp only [ZFSet.mem_sep]
            exact and_congr_right fun ht ↦ by
              rw [happ t ht, dite_eq_right h1, dite_eq_left h2, hsym]
        rw [hEq_c]
        exact coordinate hx (zfNat_mem_V19 (r + j + ext))
          (index_mem (⟨q.val, by omega⟩ : Fin (r + j + ext))) hn hv
      | fresh q =>
        have hEq_c : ZFSet.sep (fun t ↦ apply (apply (mapT t) (zfNat p.val)) n = v)
            (tuples V X (zfNat (r + j + ext))) =
            ZFSet.sep (fun t ↦ apply (apply t (zfNat (r + q.val))) n = v)
            (tuples V X (zfNat (r + j + ext))) :=
          ZFSet.ext fun t ↦ by
            simp only [ZFSet.mem_sep]
            exact and_congr_right fun ht ↦ by
              rw [happ t ht, dite_eq_right h1, dite_eq_left h2, hsym]
        rw [hEq_c]
        exact coordinate hx (zfNat_mem_V19 (r + j + ext))
          (index_mem (⟨r + q.val, by omega⟩ : Fin (r + j + ext))) hn hv
    · have hEq_c : ZFSet.sep (fun t ↦ apply (apply (mapT t) (zfNat p.val)) n = v)
          (tuples V X (zfNat (r + j + ext))) =
          ZFSet.sep (fun t ↦ apply (apply t (zfNat (r + j + (p.val - (r + m))))) n = v)
          (tuples V X (zfNat (r + j + ext))) :=
        ZFSet.ext fun t ↦ by
          simp only [ZFSet.mem_sep]
          exact and_congr_right fun ht ↦ by rw [happ t ht, dite_eq_right h1, dite_eq_right h2]
      rw [hEq_c]
      exact coordinate hx (zfNat_mem_V19 (r + j + ext))
        (index_mem (⟨r + j + (p.val - (r + m)), by omega⟩ : Fin (r + j + ext))) hn hv

/-- `patPullbackZF` belongs to `V`. -/
theorem patPullbackZF_mem (hx : X ∈ V) (r m j ext : ℕ) {code A : ZFSet.{u}}
    (hcm : code ∈ V) (hAm : A ∈ V) :
    patPullbackZF V X r m j ext code A ∈ V := by
  have _ := hcm; have _ := hAm
  have _ : zfNat.{u} 0 ∈ V := zfNat_mem_V19 0
  have _ : zfNat.{u} 1 ∈ V := zfNat_mem_V19 1
  have _ : zfNat.{u} 2 ∈ V := zfNat_mem_V19 2
  have _ : zfNat.{u} r ∈ V := zfNat_mem_V19 r
  have _ : zfNat.{u} m ∈ V := zfNat_mem_V19 m
  have _ : zfNat.{u} j ∈ V := zfNat_mem_V19 j
  have _ : zfNat.{u} ext ∈ V := zfNat_mem_V19 ext
  have _ : zfNat.{u} (r + m) ∈ V := zfNat_mem_V19 (r + m)
  have _ : zfNat.{u} (r + j) ∈ V := zfNat_mem_V19 (r + j)
  have _ := tuples_mem _ hx _ (zfNat_mem_V19 (r + m + ext))
  have hadd := definable3_ordAdd (M := V)
  have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
  have hdef : Definable1 V fun t ↦
      ∃ s ∈ tuples V X (zfNat (r + m + ext)),
        (∀ p ∈ zfNat.{u} r, apply s p = apply t p) ∧
        (∀ i ∈ zfNat.{u} m, ∃ ri ∈ V, ri = ordAdd (zfNat r) i ∧
          ((∃ d ∈ V, apply code i = ZFSet.pair (zfNat 0) d ∧ apply s ri = d) ∨
           (∃ q ∈ zfNat.{u} r, apply code i = ZFSet.pair (zfNat 1) q ∧
              apply s ri = apply t q) ∨
           (∃ q ∈ zfNat.{u} j, apply code i = ZFSet.pair (zfNat 2) q ∧
              ∃ rq ∈ V, rq = ordAdd (zfNat r) q ∧ apply s ri = apply t rq))) ∧
        (∀ w ∈ zfNat.{u} ext, ∃ mw ∈ V, mw = ordAdd (zfNat (r + m)) w ∧
          ∃ jw ∈ V, jw = ordAdd (zfNat (r + j)) w ∧ apply s mw = apply t jw) ∧
        s ∈ A := by zfdef [hadd, hadd_m, def_app (V := V), app_mem (V := V)]
  have hEq : patPullbackZF V X r m j ext code A =
      ZFSet.sep (fun t ↦ ∃ s ∈ tuples V X (zfNat (r + m + ext)),
        (∀ p ∈ zfNat.{u} r, apply s p = apply t p) ∧
        (∀ i ∈ zfNat.{u} m, ∃ ri ∈ V, ri = ordAdd (zfNat r) i ∧
          ((∃ d ∈ V, apply code i = ZFSet.pair (zfNat 0) d ∧ apply s ri = d) ∨
           (∃ q ∈ zfNat.{u} r, apply code i = ZFSet.pair (zfNat 1) q ∧
              apply s ri = apply t q) ∨
           (∃ q ∈ zfNat.{u} j, apply code i = ZFSet.pair (zfNat 2) q ∧
              ∃ rq ∈ V, rq = ordAdd (zfNat r) q ∧ apply s ri = apply t rq))) ∧
        (∀ w ∈ zfNat.{u} ext, ∃ mw ∈ V, mw = ordAdd (zfNat (r + m)) w ∧
          ∃ jw ∈ V, jw = ordAdd (zfNat (r + j)) w ∧ apply s mw = apply t jw) ∧
        s ∈ A) (tuples V X (zfNat (r + j + ext))) := ZFSet.ext fun t ↦ by
    simp only [patPullbackZF, ZFSet.mem_sep]
    exact and_congr_right fun _ ↦ exists_congr fun s ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ and_congr
        (forall_congr' fun i ↦ imp_congr_right fun hi ↦
          ⟨fun hd ↦ ⟨_, hadd_m _ (zfNat_mem_V19 r) _ (TransitiveModel.trans (zfNat_mem_V19 m) hi),
             rfl, hd.elim .inl (fun h2 ↦ h2.elim (.inr ∘ .inl)
               (fun ⟨q, hq, he, hv⟩ ↦ .inr (.inr ⟨q, hq, he, _, hadd_m _ (zfNat_mem_V19 r) _
                 (TransitiveModel.trans (zfNat_mem_V19 j) hq), rfl, hv⟩)))⟩,
           fun ⟨_, _, rfl, hd⟩ ↦ hd.elim .inl (fun h2 ↦ h2.elim (.inr ∘ .inl)
             (fun ⟨q, hq, he, _, _, rfl, hv⟩ ↦ .inr (.inr ⟨q, hq, he, hv⟩)))⟩)
        (and_congr_left fun _ ↦ forall_congr' fun w ↦ imp_congr_right fun hw ↦
          ⟨fun hv ↦ ⟨_, hadd_m _ (zfNat_mem_V19 (r + m)) _
             (TransitiveModel.trans (zfNat_mem_V19 ext) hw), rfl,
             _, hadd_m _ (zfNat_mem_V19 (r + j)) _
             (TransitiveModel.trans (zfNat_mem_V19 ext) hw), rfl, hv⟩,
           fun ⟨_, _, rfl, _, _, rfl, hv⟩ ↦ hv⟩)
  rw [hEq]; exact sep_mem_of_definable hdef (tuples_mem _ hx _ (zfNat_mem_V19 (r + j + ext)))

/-- Uniform definability of `out = patPullbackZF V X r m j ext code A`. -/
theorem def_patPullbackZF (hx : X ∈ V) (r m j ext : ℕ) :
    Definable3 V fun out code A ↦ out = patPullbackZF V X r m j ext code A := by
  have _ : zfNat.{u} 0 ∈ V := zfNat_mem_V19 0
  have _ : zfNat.{u} 1 ∈ V := zfNat_mem_V19 1
  have _ : zfNat.{u} 2 ∈ V := zfNat_mem_V19 2
  have _ : zfNat.{u} r ∈ V := zfNat_mem_V19 r
  have _ : zfNat.{u} m ∈ V := zfNat_mem_V19 m
  have _ : zfNat.{u} j ∈ V := zfNat_mem_V19 j
  have _ : zfNat.{u} ext ∈ V := zfNat_mem_V19 ext
  have _ : zfNat.{u} (r + m) ∈ V := zfNat_mem_V19 (r + m)
  have _ : zfNat.{u} (r + j) ∈ V := zfNat_mem_V19 (r + j)
  have _ := tuples_mem _ hx _ (zfNat_mem_V19 (r + m + ext))
  have _ := tuples_mem _ hx _ (zfNat_mem_V19 (r + j + ext))
  have hadd := definable3_ordAdd (M := V)
  have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
  have h1 : Definable3 V fun out code A ↦
      ∀ t ∈ V, t ∈ out ↔ t ∈ tuples V X (zfNat (r + j + ext)) ∧
        ∃ s ∈ tuples V X (zfNat (r + m + ext)),
          (∀ p ∈ zfNat.{u} r, apply s p = apply t p) ∧
          (∀ i ∈ zfNat.{u} m, ∃ ri ∈ V, ri = ordAdd (zfNat r) i ∧
            ((∃ d ∈ V, apply code i = ZFSet.pair (zfNat 0) d ∧ apply s ri = d) ∨
             (∃ q ∈ zfNat.{u} r, apply code i = ZFSet.pair (zfNat 1) q ∧
                apply s ri = apply t q) ∨
             (∃ q ∈ zfNat.{u} j, apply code i = ZFSet.pair (zfNat 2) q ∧
                ∃ rq ∈ V, rq = ordAdd (zfNat r) q ∧ apply s ri = apply t rq))) ∧
          (∀ w ∈ zfNat.{u} ext, ∃ mw ∈ V, mw = ordAdd (zfNat (r + m)) w ∧
            ∃ jw ∈ V, jw = ordAdd (zfNat (r + j)) w ∧ apply s mw = apply t jw) ∧
          s ∈ A := by zfdef [hadd, hadd_m, def_app (V := V), app_mem (V := V)]
  exact h1.of_iff fun ρ hρ ↦ by
    have hPm := patPullbackZF_mem hx r m j ext (hρ 1) (hρ 2)
    have hiff : ∀ t,
        (∃ s ∈ tuples V X (zfNat (r + m + ext)),
          (∀ p ∈ zfNat.{u} r, apply s p = apply t p) ∧
          (∀ i ∈ zfNat.{u} m, ∃ ri ∈ V, ri = ordAdd (zfNat r) i ∧
            ((∃ d ∈ V, apply (ρ 1) i = ZFSet.pair (zfNat 0) d ∧ apply s ri = d) ∨
             (∃ q ∈ zfNat.{u} r, apply (ρ 1) i = ZFSet.pair (zfNat 1) q ∧
                apply s ri = apply t q) ∨
             (∃ q ∈ zfNat.{u} j, apply (ρ 1) i = ZFSet.pair (zfNat 2) q ∧
                ∃ rq ∈ V, rq = ordAdd (zfNat r) q ∧ apply s ri = apply t rq))) ∧
          (∀ w ∈ zfNat.{u} ext, ∃ mw ∈ V, mw = ordAdd (zfNat (r + m)) w ∧
            ∃ jw ∈ V, jw = ordAdd (zfNat (r + j)) w ∧ apply s mw = apply t jw) ∧
          s ∈ ρ 2) ↔
        (∃ s ∈ tuples V X (zfNat (r + m + ext)),
          (∀ p ∈ zfNat.{u} r, apply s p = apply t p) ∧
          (∀ i ∈ zfNat.{u} m,
            (∃ d ∈ V, apply (ρ 1) i = ZFSet.pair (zfNat 0) d ∧
              apply s (ordAdd (zfNat r) i) = d) ∨
            (∃ q ∈ zfNat.{u} r, apply (ρ 1) i = ZFSet.pair (zfNat 1) q ∧
              apply s (ordAdd (zfNat r) i) = apply t q) ∨
            (∃ q ∈ zfNat.{u} j, apply (ρ 1) i = ZFSet.pair (zfNat 2) q ∧
              apply s (ordAdd (zfNat r) i) = apply t (ordAdd (zfNat r) q))) ∧
          (∀ w ∈ zfNat.{u} ext,
            apply s (ordAdd (zfNat (r + m)) w) = apply t (ordAdd (zfNat (r + j)) w)) ∧
          s ∈ ρ 2) := fun t ↦
      exists_congr fun s ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr
        (forall_congr' fun i ↦ imp_congr_right fun hi ↦
          ⟨fun ⟨_, _, rfl, hd⟩ ↦ hd.elim .inl (fun h2 ↦ h2.elim (.inr ∘ .inl)
             (fun ⟨q, hq, he, _, _, rfl, hv⟩ ↦ .inr (.inr ⟨q, hq, he, hv⟩))),
           fun hd ↦ ⟨_, hadd_m _ (zfNat_mem_V19 r) _ (TransitiveModel.trans (zfNat_mem_V19 m) hi),
             rfl, hd.elim .inl (fun h2 ↦ h2.elim (.inr ∘ .inl)
               (fun ⟨q, hq, he, hv⟩ ↦ .inr (.inr ⟨q, hq, he, _, hadd_m _ (zfNat_mem_V19 r) _
                 (TransitiveModel.trans (zfNat_mem_V19 j) hq), rfl, hv⟩)))⟩⟩)
        (and_congr_left fun _ ↦ forall_congr' fun w ↦ imp_congr_right fun hw ↦
          ⟨fun ⟨_, _, rfl, _, _, rfl, hv⟩ ↦ hv,
           fun hv ↦ ⟨_, hadd_m _ (zfNat_mem_V19 (r + m)) _
             (TransitiveModel.trans (zfNat_mem_V19 ext) hw), rfl,
             _, hadd_m _ (zfNat_mem_V19 (r + j)) _
             (TransitiveModel.trans (zfNat_mem_V19 ext) hw), rfl, hv⟩⟩)
    constructor
    · intro hall; refine ZFSet.ext fun t ↦ ?_
      by_cases htm : t ∈ V
      · rw [hall t htm, patPullbackZF, ZFSet.mem_sep]
        exact and_congr_right fun _ ↦ hiff t
      · exact ⟨fun h1 ↦ (htm (TransitiveModel.trans (hρ 0) h1)).elim,
          fun h1 ↦ (htm (TransitiveModel.trans hPm h1)).elim⟩
    · intro he t _; rw [he, patPullbackZF, ZFSet.mem_sep]
      exact and_congr_right fun _ ↦ (hiff t).symm

end TopologyByExample.Forcing.CaptureWideModels

