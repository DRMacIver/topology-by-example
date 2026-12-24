/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelChoiceStep

/-!
# General `m`-ary Borel choice theorem (`borel_choice_k`)

Completes the full inductive Borel choice theorem of
`notes/forcing/eight-models/guides.md` lines 40–116:

- `borel_choice_k`: for any `k, r : ℕ`, any `BorelChoiceAlg V X ext` with
  `PosDef`, any countable `BorelReqFIP alg r 𝒞`, and any countable
  `𝒜 ⊆ borel V X (zfNat (r + k + ext))`, produces an internal function
  `Φfn ∈ V` (`ZFSet.IsFunc 𝒜 (borel V X (zfNat (r + k))) Φfn`) and a
  countable extension `𝒞' ⊇ 𝒞` preserving `BorelReqFIP alg r` that records
  `(zfNat k, signedFiber V X (r + k) ext A (apply Φfn A))` for all `A ∈ 𝒜`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}

/-- Helper: `zfNat n ∈ V`. -/
private theorem zfNat_mem_V22 (n : ℕ) : zfNat.{u} n ∈ V :=
  TransitiveModel.trans omega_mem (zfNat_mem_omega n)

/-- Helper: `zfFinSeq m f ∈ V` whenever every `f i ∈ V`. -/
private theorem zfFinSeq_mem_V22 {m : ℕ} {f : Fin m → ZFSet.{u}} (hf : ∀ i, f i ∈ V) :
    zfFinSeq m f ∈ V := by
  induction m with
  | zero => exact empty_mem V
  | succ m ih =>
    exact insert_mem (pair_mem (zfNat_mem_V22 m) (hf (Fin.last m)))
      (ih fun i ↦ hf i.castSucc)

/-- Helper: `reindexTuple` with `concatTuple r k a u` and `tail` equals
`concatTuple (r + k) ext (concatTuple r k a u) tail`. -/
private theorem reindex_for_req (hx : X ∈ V) {r k ext N : ℕ}
    {a u tail : ZFSet.{u}}
    (hat : a ∈ tuples V X (zfNat r)) (hut : u ∈ tuples V X (zfNat k))
    (htail : tail ∈ tuples V X (zfNat ext))
    {w : ZFSet.{u}} (hwt : w ∈ tuples V X (zfNat N))
    (φ : Fin (r + k) → Fin N)
    (hφ_a : ∀ p : Fin r, apply w (zfNat (φ ⟨p.val, by omega⟩).val) = apply a (zfNat p.val))
    (hφ_u : ∀ i : Fin k, apply w (zfNat (φ ⟨r + i.val, by omega⟩).val) = apply u (zfNat i.val)) :
    let f : Fin (r + k + ext) → Fin (N + ext) := fun i ↦
      if h : i.val < r + k then ⟨(φ ⟨i.val, h⟩).val, by have := (φ ⟨i.val, h⟩).isLt; omega⟩
      else ⟨N + (i.val - (r + k)), by omega⟩
    reindexTuple (N + ext) (r + k + ext) f (concatTuple N ext w tail) =
      concatTuple (r + k) ext (concatTuple r k a u) tail := by
  have hcw := concatTuple_mem_tuples hx hwt htail
  have hca := concatTuple_mem_tuples hx hat hut
  have hct := concatTuple_mem_tuples hx hca htail
  refine func_ext
    ((mem_tuples hx (zfNat_mem_omega _)).mp (reindexTuple_mem_tuples hx _ hcw))
    ((mem_tuples hx (zfNat_mem_omega _)).mp hct)
    fun idx hidx ↦ ?_
  obtain ⟨s, rfl⟩ := index_cases hidx
  rw [apply_reindexTuple _ _ s]
  change apply (zfFinSeq (N + ext) fun j : Fin (N + ext) ↦
      if j.val < N then apply w (zfNat j.val) else apply tail (zfNat (j.val - N))) _ =
    apply (zfFinSeq (r + k + ext) fun j : Fin (r + k + ext) ↦
      if j.val < r + k then apply (concatTuple r k a u) (zfNat j.val)
      else apply tail (zfNat (j.val - (r + k)))) (zfNat s.val)
  rw [tuple_apply (i := s)]
  by_cases h1 : s.val < r + k
  · have hlt : (φ ⟨s.val, h1⟩).val < N := (φ ⟨s.val, h1⟩).isLt
    rw [dite_eq_left h1, ite_eq_left h1]
    rw [tuple_apply (i := ⟨(φ ⟨s.val, h1⟩).val, by omega⟩), ite_eq_left hlt]
    change apply w (zfNat (φ ⟨s.val, h1⟩).val) =
      apply (zfFinSeq (r + k) fun j : Fin (r + k) ↦
        if j.val < r then apply a (zfNat j.val) else apply u (zfNat (j.val - r))) (zfNat s.val)
    rw [tuple_apply (i := ⟨s.val, h1⟩)]
    by_cases h2 : s.val < r
    · rw [ite_eq_left h2]; exact hφ_a ⟨s.val, h2⟩
    · rw [ite_eq_right h2]
      have hsub : (⟨s.val, h1⟩ : Fin (r + k)) = ⟨r + (s.val - r), by omega⟩ :=
        Fin.ext (by dsimp; omega)
      have hu := hφ_u ⟨s.val - r, by omega⟩
      have hidx_eq :
          (⟨(φ ⟨s.val, h1⟩).val, by have := (φ ⟨s.val, h1⟩).isLt; omega⟩ : Fin (N + ext)) =
          ⟨(φ ⟨r + (s.val - r), by omega⟩).val,
            by have := (φ ⟨r + (s.val - r), by omega⟩).isLt; omega⟩ :=
        Fin.ext (congrArg (fun x : Fin (r + k) ↦ (φ x).val) hsub)
      exact (congrArg (fun j : Fin (N + ext) ↦ apply w (zfNat j.val)) hidx_eq).trans hu
  · rw [dite_eq_right h1, ite_eq_right h1]
    have hsi : s.val < r + k + ext := s.isLt
    rw [tuple_apply (i := ⟨N + (s.val - (r + k)), by omega⟩),
      ite_eq_right (show ¬ N + (s.val - (r + k)) < N by omega)]
    congr 1; exact congrArg zfNat (by change N + (s.val - (r + k)) - N = s.val - (r + k); omega)

/-- Helper: `concatTuple r k a u` matches `a` on `< r` and `u` on `r + i`. -/
private theorem apply_concatTuple_lt {r k : ℕ} {a u : ZFSet.{u}} (i : Fin r) :
    apply (concatTuple r k a u) (zfNat i.val) = apply a (zfNat i.val) := by
  change apply (zfFinSeq (r + k) fun j : Fin (r + k) ↦
    if j.val < r then apply a (zfNat j.val) else apply u (zfNat (j.val - r))) (zfNat i.val) = _
  rw [tuple_apply (i := ⟨i.val, by omega⟩), ite_eq_left i.isLt]

/-- Helper: `concatTuple r k a u` matches `u` on `r + i`. -/
private theorem apply_concatTuple_ge {r k : ℕ} {a u : ZFSet.{u}} (i : Fin k) :
    apply (concatTuple r k a u) (zfNat (r + i.val)) = apply u (zfNat i.val) := by
  change apply (zfFinSeq (r + k) fun j : Fin (r + k) ↦
    if j.val < r then apply a (zfNat j.val) else apply u (zfNat (j.val - r)))
    (zfNat (r + i.val)) = _
  rw [tuple_apply (i := ⟨r + i.val, by omega⟩), ite_eq_right (by omega : ¬ r + i.val < r)]
  congr 1; exact congrArg zfNat (by dsimp; omega)

/-- Helper: `reindexTuple (r + k + 0 + ext)` for `j = 0` pattern pullback. -/
private theorem patPullback_concat_iff (hx : X ∈ V) {D : ZFSet.{u}} (hDX : D ⊆ X)
    {r k ext : ℕ} (π : OutsidePat D r k 0) {A a z : ZFSet.{u}}
    (hat : a ∈ tuples V X (zfNat r)) (hzt : z ∈ tuples V X (zfNat ext)) :
    concatTuple r ext a z ∈ patPullback V X ext π A ↔
      concatTuple (r + k) ext (concatTuple r k a (π.evalInner a ∅)) z ∈ A := by
  have hct_az := concatTuple_mem_tuples hx hat hzt
  have h0t : (∅ : ZFSet.{u}) ∈ tuples V X (zfNat 0) :=
    (mem_tuples hx (zfNat_mem_omega 0)).mpr ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun i hi ↦ (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim⟩
  have hu := π.evalInner_mem_tuples hx hDX hat h0t
  have hct_auz := concatTuple_mem_tuples hx (concatTuple_mem_tuples hx hat hu) hzt
  have hmap_eq : (zfFinSeq (r + k + ext) fun p ↦
      if h1 : p.val < r then apply (concatTuple r ext a z) (zfNat p.val)
      else if h2 : p.val < r + k then
        match π.sym ⟨p.val - r, by omega⟩ with
        | .const d => d
        | .outer q => apply (concatTuple r ext a z) (zfNat q.val)
        | .fresh q => apply (concatTuple r ext a z) (zfNat (r + q.val))
      else apply (concatTuple r ext a z) (zfNat (r + 0 + (p.val - (r + k))))) =
      concatTuple (r + k) ext (concatTuple r k a (π.evalInner a ∅)) z := by
    refine func_ext (tuple_func (A := X) fun p ↦ ?_)
      ((mem_tuples hx (zfNat_mem_omega _)).mp hct_auz) fun idx hidx ↦ ?_
    · by_cases h1 : p.val < r
      · rw [dite_eq_left h1, apply_concatTuple_lt ⟨p.val, h1⟩]
        exact apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega r)).mp hat)
          (index_mem ⟨p.val, h1⟩)
      · rw [dite_eq_right h1]
        by_cases h2 : p.val < r + k
        · rw [dite_eq_left h2]
          cases hs : π.sym ⟨p.val - r, by omega⟩ with
          | const d => exact hDX (π.const_mem _ d hs)
          | outer q =>
            dsimp only
            rw [apply_concatTuple_lt q]
            exact apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega r)).mp hat) (index_mem q)
          | fresh q => exact q.elim0
        · rw [dite_eq_right h2]
          have hpi : p.val < r + k + ext := p.isLt
          have heq_idx : r + 0 + (p.val - (r + k)) = r + (p.val - (r + k)) := by omega
          rw [heq_idx, apply_concatTuple_ge ⟨p.val - (r + k), by omega⟩]
          exact apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega ext)).mp hzt)
            (index_mem ⟨p.val - (r + k), by omega⟩)
    · obtain ⟨p, rfl⟩ := index_cases hidx
      rw [tuple_apply _ p]
      by_cases h1 : p.val < r
      · rw [dite_eq_left h1, apply_concatTuple_lt ⟨p.val, h1⟩,
          apply_concatTuple_lt ⟨p.val, by omega⟩, apply_concatTuple_lt ⟨p.val, h1⟩]
      · rw [dite_eq_right h1]
        by_cases h2 : p.val < r + k
        · rw [dite_eq_left h2]
          have hsub : r + (p.val - r) = p.val := by omega
          conv_rhs =>
            rw [show (zfNat p.val : ZFSet.{u}) = zfNat (r + (p.val - r)) by rw [hsub],
              apply_concatTuple_lt ⟨r + (p.val - r), by omega⟩,
              apply_concatTuple_ge ⟨p.val - r, by omega⟩]
          dsimp only [OutsidePat.evalInner]; rw [tuple_apply _ ⟨p.val - r, by omega⟩]
          cases hs : π.sym ⟨p.val - r, by omega⟩ with
          | const d => rfl
          | outer q => dsimp only [OutsidePat.evalSym]; exact apply_concatTuple_lt q
          | fresh q => exact q.elim0
        · rw [dite_eq_right h2]
          have hpi : p.val < r + k + ext := p.isLt
          have hsub : r + k + (p.val - (r + k)) = p.val := by omega
          rw [show r + 0 + (p.val - (r + k)) = r + (p.val - (r + k)) by omega,
            apply_concatTuple_ge ⟨p.val - (r + k), by omega⟩,
            show (zfNat p.val : ZFSet.{u}) = zfNat (r + k + (p.val - (r + k))) by rw [hsub],
            apply_concatTuple_ge ⟨p.val - (r + k), by omega⟩]
  unfold patPullback; rw [ZFSet.mem_sep]
  have hmatch_eq : (zfFinSeq (r + k + ext) fun p ↦
      if h1 : p.val < r then apply (concatTuple r ext a z) (zfNat p.val)
      else if h2 : p.val < r + k then
        match π.sym ⟨p.val - r, by omega⟩ with
        | .const d => d
        | .outer q => apply (concatTuple r ext a z) (zfNat q.val)
        | .fresh q => apply (concatTuple r ext a z) (zfNat (r + q.val))
      else apply (concatTuple r ext a z) (zfNat (r + 0 + (p.val - (r + k))))) =
      concatTuple (r + k) ext (concatTuple r k a (π.evalInner a ∅)) z := hmap_eq
  have hmatch_eq' : ∀ (f : Fin (r + k + ext) → ZFSet.{u}),
      (∀ p, f p = if h1 : p.val < r then apply (concatTuple r ext a z) (zfNat p.val)
        else if h2 : p.val < r + k then
          match π.sym ⟨p.val - r, by omega⟩ with
          | .const d => d
          | .outer q => apply (concatTuple r ext a z) (zfNat q.val)
          | .fresh q => apply (concatTuple r ext a z) (zfNat (r + q.val))
        else apply (concatTuple r ext a z) (zfNat (r + 0 + (p.val - (r + k))))) →
      zfFinSeq (r + k + ext) f =
        concatTuple (r + k) ext (concatTuple r k a (π.evalInner a ∅)) z :=
    fun f hf ↦ (congrArg (zfFinSeq (r + k + ext)) (funext hf)).trans hmatch_eq
  refine ⟨fun ⟨_, h⟩ ↦ ?_, fun h ↦ ⟨by simpa [Nat.add_zero] using hct_az, ?_⟩⟩
  · exact (congrArg (· ∈ A) (hmatch_eq' _ fun p ↦ by
      by_cases h1 : p.val < r
      · simp [h1]
      · by_cases h2 : p.val < r + k
        · simp only [h1, h2, ↓reduceDIte]
          cases π.sym ⟨p.val - r, by omega⟩ <;> rfl
        · simp [h1, h2])).mp h
  · exact (congrArg (· ∈ A) (hmatch_eq' _ fun p ↦ by
      by_cases h1 : p.val < r
      · simp [h1]
      · by_cases h2 : p.val < r + k
        · simp only [h1, h2, ↓reduceDIte]
          cases π.sym ⟨p.val - r, by omega⟩ <;> rfl
        · simp [h1, h2])).mpr h

/-- Helper: on `canonCell V X π` with `j = 0`, `u = π.evalInner a ∅`. -/
private theorem inner_eq_evalInner_zero (hx : X ∈ V) {D : ZFSet.{u}} {r k : ℕ}
    (π : OutsidePat D r k 0) {a u : ZFSet.{u}}
    (hat : a ∈ tuples V X (zfNat r)) (hut : u ∈ tuples V X (zfNat k))
    (hc : concatTuple r k a u ∈ canonCell V X π) :
    u = π.evalInner a ∅ := by
  have hm := (ZFSet.mem_sep.mp hc).2.1
  refine func_ext ((mem_tuples hx (zfNat_mem_omega k)).mp hut)
    (tuple_func (A := X) fun i ↦ ?_) fun idx hidx ↦ ?_
  · cases hs : π.sym i with
    | const d =>
      have hv := hm.1 i; rw [hs] at hv; dsimp only at hv
      rw [apply_concatTuple_ge i] at hv; rw [← hv]
      exact apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega k)).mp hut) (index_mem i)
    | outer q =>
      dsimp only [OutsidePat.evalSym]
      exact apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega r)).mp hat) (index_mem q)
    | fresh q => exact q.elim0
  · obtain ⟨i, rfl⟩ := index_cases hidx
    dsimp only [OutsidePat.evalInner]; rw [tuple_apply _ i]
    have hv := hm.1 i
    cases hs : π.sym i with
    | const d =>
      simp only [hs] at hv; rw [apply_concatTuple_ge i] at hv; exact hv
    | outer q =>
      simp only [hs] at hv
      rw [apply_concatTuple_ge i, apply_concatTuple_lt q] at hv; exact hv
    | fresh q => exact q.elim0

/-- Helper: build a tuple containing all elements of a list `l` (subset of `X`). -/
private theorem exists_tuple_of_list (hx : X ∈ V) (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ X) :
    ∃ z ∈ tuples V X (zfNat l.length),
      ∀ i : Fin l.length, apply z (zfNat i.val) = l[i.val] :=
  ⟨zfFinSeq l.length fun i ↦ l[i.val],
    (mem_tuples hx (zfNat_mem_omega l.length)).mpr
      (tuple_func fun i ↦ hl _ (List.getElem_mem i.isLt)),
    fun i ↦ tuple_apply (fun i : Fin l.length ↦ l[i.val]) i⟩

/-- Helper: replace every occurrence of `y` in a tuple `u` by `d`. -/
private def replaceVertTuple (k : ℕ) (u y d : ZFSet.{u}) : ZFSet.{u} :=
  zfFinSeq k fun i ↦
    @ite _ (apply u (zfNat i.val) = y) (Classical.propDecidable _) d (apply u (zfNat i.val))

private theorem replaceVertTuple_mem (hx : X ∈ V) {k : ℕ} {u y d : ZFSet.{u}}
    (hut : u ∈ tuples V X (zfNat k)) (hdX : d ∈ X) :
    replaceVertTuple k u y d ∈ tuples V X (zfNat k) :=
  (mem_tuples hx (zfNat_mem_omega k)).mpr (tuple_func fun i ↦ by
    by_cases h : apply u (zfNat i.val) = y
    · rw [ite_eq_left h]; exact hdX
    · rw [ite_eq_right h]
      exact apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega k)).mp hut) (index_mem i))

private theorem apply_replaceVertTuple {k : ℕ} {u y d : ZFSet.{u}} (i : Fin k) :
    apply (replaceVertTuple k u y d) (zfNat i.val) =
      @ite _ (apply u (zfNat i.val) = y) (Classical.propDecidable _) d (apply u (zfNat i.val)) :=
  tuple_apply _ i

/-- Any nonempty finite subset of `omegaFunsIn V` has a `lexLt`-largest element. -/
private theorem exists_lex_max (T : Finset ZFSet.{u}) (hT : T.Nonempty)
    (hTr : ∀ x ∈ T, x ∈ omegaFunsIn V) :
    ∃ m ∈ T, ∀ x ∈ T, x = m ∨ lexLt x m := by
  classical
  induction T using Finset.cons_induction with
  | empty => exact (Finset.not_nonempty_empty hT).elim
  | cons a s ha ih =>
    by_cases hs : s.Nonempty
    · obtain ⟨m, hm, hall⟩ := ih hs fun x hx ↦ hTr x (Finset.mem_cons_of_mem hx)
      have hma := hTr m (Finset.mem_cons_of_mem hm)
      have ha' := hTr a (Finset.mem_cons_self a s)
      rcases lexLt_trichotomous ha' hma with hlt | heq | hgt
      · refine ⟨m, Finset.mem_cons_of_mem hm, fun x hx ↦ ?_⟩
        rcases Finset.mem_cons.mp hx with rfl | hxs
        · exact .inr hlt
        · exact hall x hxs
      · refine ⟨m, Finset.mem_cons_of_mem hm, fun x hx ↦ ?_⟩
        rcases Finset.mem_cons.mp hx with rfl | hxs
        · exact .inr (by exfalso; exact ha (heq ▸ hm))
        · exact hall x hxs
      · refine ⟨a, Finset.mem_cons_self a s, fun x hx ↦ ?_⟩
        rcases Finset.mem_cons.mp hx with rfl | hxs
        · exact .inl rfl
        · rcases hall x hxs with rfl | hxm
          · exact .inr hgt
          · exact .inr (lexLt_trans ha' hxm hgt)
    · rw [Finset.not_nonempty_iff_eq_empty] at hs; subst hs
      exact ⟨a, Finset.mem_cons_self a ∅, fun x hx ↦ .inl (by simpa using hx)⟩

set_option maxHeartbeats 800000 in
-- Strong induction combining definability, pattern pullback, and FIP transfer.
set_option linter.longDeclaration false in
/-- **General `m`-ary Borel choice theorem** (`guides.md` lines 77–116):
proved by strong induction on `k : ℕ`, generalizing `{ext}`, `alg`, `hpd`, `r`,
`𝒞`, and `𝒜`. -/
theorem borel_choice_k (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V) (hsec : Sections V X)
    (k : ℕ) :
    ∀ {ext : ℕ} (alg : BorelChoiceAlg V X ext) (_ : alg.PosDef) (r : ℕ)
      {𝒞 𝒜 : ZFSet.{u}},
      𝒞 ∈ V → IsCountableIn V 𝒞 → BorelReqFIP alg r 𝒞 →
      𝒜 ∈ V → IsCountableIn V 𝒜 → 𝒜 ⊆ borel V X (zfNat (r + k + ext)) →
      ∃ Φfn ∈ V, ZFSet.IsFunc 𝒜 (borel V X (zfNat (r + k))) Φfn ∧
        ∃ 𝒞' ∈ V, IsCountableIn V 𝒞' ∧ 𝒞 ⊆ 𝒞' ∧ BorelReqFIP alg r 𝒞' ∧
          ∀ A ∈ 𝒜, ZFSet.pair (zfNat k) (signedFiber V X (r + k) ext A (apply Φfn A)) ∈ 𝒞' := by
  induction k using Nat.strong_induction_on with
  | ind k ih =>
    intro ext alg hpd r 𝒞 𝒜 h𝒞m h𝒞cnt hfip h𝒜m h𝒜cnt h𝒜sub
    cases k with
    | zero =>
      simpa using borel_choice_zero_internal hx hsec alg hpd r h𝒞m h𝒞cnt hfip h𝒜m h𝒜cnt h𝒜sub
    | succ k' =>
      let k := k' + 1
      -- Step 1: form `𝒞𝒜 = 𝒞 ∪ ({zfNat k} × 𝒜)` and obtain hitting set `D` + base `𝒞_D`.
      let prodA := ZFSet.prod {zfNat.{u} k} 𝒜
      have hsing_m : ({zfNat.{u} k} : ZFSet.{u}) ∈ V :=
        insert_mem (zfNat_mem_V22 k) (empty_mem V)
      have hsing_c : IsCountableIn V ({zfNat.{u} k} : ZFSet.{u}) :=
        isCountableIn_insert (zfNat_mem_V22 k) (empty_mem V) isCountableIn_empty
      have hprodA_m : prodA ∈ V := prod_mem hsing_m h𝒜m
      have hprodA_c : IsCountableIn V prodA :=
        isCountableIn_prod_bc hsing_m h𝒜m hsing_c h𝒜cnt
      let 𝒞𝒜 := 𝒞 ∪ prodA
      have h𝒞𝒜m : 𝒞𝒜 ∈ V := union_mem h𝒞m hprodA_m
      have h𝒞𝒜cnt : IsCountableIn V 𝒞𝒜 := isCountableIn_union h𝒞m hprodA_m h𝒞cnt hprodA_c
      have h𝒞𝒜b : ∀ p ∈ 𝒞𝒜, ∃ m : ℕ, ∃ R ∈ borel V X (zfNat (r + m + ext)),
          p = ZFSet.pair (zfNat m) R := fun p hp ↦ by
        rcases ZFSet.mem_union.mp hp with hc | hpA
        · exact hfip.1 p hc
        · obtain ⟨x, hx', A, hA, rfl⟩ := ZFSet.mem_prod.mp hpA
          rw [ZFSet.mem_singleton.mp hx']
          exact ⟨k, A, h𝒜sub hA, rfl⟩
      obtain ⟨D, hDm, hDX, hDc, hDm', 𝒞_D, hCD_m, hCD_c, hCD_fip, hCD_out, hCD_inn, hCD_pres⟩ :=
        exists_hit_set_and_aux_base hx hreals hsec alg hpd r h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜b
      -- Step 2: solve `j = 0` via `borel_choice_zero_internal`.
      let P0 := ZFSet.prod 𝒜 (patCode V D r k 0)
      have hP0m : P0 ∈ V := prod_mem h𝒜m (patCode_mem hDm r k 0)
      have hP0c : IsCountableIn V P0 :=
        isCountableIn_prod_bc h𝒜m (patCode_mem hDm r k 0) h𝒜cnt (patCode_countable hDm hDc r k 0)
      have hdef_pb0 : Definable2 V fun p B ↦ ∃ A ∈ V, ∃ code ∈ V, p = ZFSet.pair A code ∧
          B = patPullbackZF V X r k 0 ext code A := by
        have hpb := def_patPullbackZF hx r k 0 ext
        have hpb' : DefinablePred V fun ρ ↦
            ρ 0 = patPullbackZF V X r k 0 ext (ρ 1) (ρ 2) := hpb
        have hd : Definable2 V fun p B ↦ ∃ A ∈ V, ∃ code ∈ V, p = ZFSet.pair A code ∧
            ∃ B' ∈ V, B' = patPullbackZF V X r k 0 ext code A ∧ B = B' := by
          zfdef [hpb']
        exact hd.of_iff fun ρ _ ↦ exists_congr fun A ↦ and_congr_right fun hAm ↦
          exists_congr fun code ↦ and_congr_right fun hcm ↦ and_congr_right fun _ ↦
            ⟨fun ⟨_, _, he, hBe⟩ ↦ hBe.trans he,
             fun hB ↦ ⟨_, patPullbackZF_mem hx r k 0 ext hcm hAm, rfl, hB⟩⟩
      let 𝒜₀ := ZFSet.sep (fun B ↦ ∃ p ∈ P0, ∃ A ∈ V, ∃ code ∈ V, p = ZFSet.pair A code ∧
        B = patPullbackZF V X r k 0 ext code A) (borel V X (zfNat (r + 0 + ext)))
      have h𝒜₀_pair : ∀ A ∈ 𝒜, ∀ code ∈ patCode V D r k 0,
          patPullbackZF V X r k 0 ext code A ∈ borel V X (zfNat (r + 0 + ext)) :=
        fun A hA code hcode ↦ by
          let π : OutsidePat D r k 0 := decodePat hDm hcode
          have henc : encodePat π = code := encodePat_decodePat hDm hcode
          rw [← henc, patPullbackZF_eq hx hDX ext π A]
          exact patPullback_borel hx hreals hDm hDX ext π (h𝒜sub hA)
      obtain ⟨h𝒜₀m, h𝒜₀c⟩ := isCountableIn_image_of_def hP0m
        (borel_mem _ hx _ (zfNat_mem_V22 (r + 0 + ext))) hP0c _ hdef_pb0 fun p hp ↦ by
          obtain ⟨A, hA, code, hcode, rfl⟩ := ZFSet.mem_prod.mp hp
          refine ⟨patPullbackZF V X r k 0 ext code A,
            ⟨h𝒜₀_pair A hA code hcode, A, TransitiveModel.trans h𝒜m hA,
              code, TransitiveModel.trans (patCode_mem hDm r k 0) hcode, rfl, rfl⟩,
            fun B hB ↦ ?_⟩
          obtain ⟨_, A', _, code', _, hpe, rfl⟩ := hB
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe; rfl
      obtain ⟨Φ₀, hΦ₀m, hΦ₀f, 𝒞₀, h𝒞₀m, h𝒞₀c, h𝒞₀sub, h𝒞₀fip, h𝒞₀new⟩ :=
        borel_choice_zero_internal hx hsec alg hpd r h𝒞m h𝒞cnt hfip h𝒜₀m h𝒜₀c ZFSet.sep_subset
      -- Wrap Φ₀ as `Ψ₀ : 𝒜 × patCode V D r k 0 → borel V X (zfNat (r + 0))`.
      let Ψ₀ := ZFSet.pairSep (fun p S ↦ ∃ A ∈ V, ∃ code ∈ V, p = ZFSet.pair A code ∧
        S = apply Φ₀ (patPullbackZF V X r k 0 ext code A)) P0 (borel V X (zfNat (r + 0)))
      have hΨ₀m : Ψ₀ ∈ V := by
        have _ := hΦ₀m; have hpb := def_patPullbackZF hx r k 0 ext
        have hd : Definable2 V fun p S ↦ ∃ A ∈ V, ∃ code ∈ V, p = ZFSet.pair A code ∧
            ∃ B ∈ V, B = patPullbackZF V X r k 0 ext code A ∧ S = apply Φ₀ B := by
          zfdef [hpb, def_app (V := V), app_mem (V := V)]
        exact pairSep_mem (hd.of_iff fun _ _ ↦ exists_congr fun A ↦ and_congr_right fun hAm ↦
          exists_congr fun code ↦ and_congr_right fun hcm ↦ and_congr_right fun _ ↦
            ⟨fun ⟨_, _, rfl, hS⟩ ↦ hS,
             fun hS ↦ ⟨_, patPullbackZF_mem hx r k 0 ext hcm hAm, rfl, hS⟩⟩)
          hP0m (borel_mem _ hx _ (zfNat_mem_V22 (r + 0)))
      have hΨ₀f : ZFSet.IsFunc P0 (borel V X (zfNat (r + 0))) Ψ₀ :=
        ⟨Filling.pairSep_subset, fun p hp ↦ by
          obtain ⟨A, hA, code, hcode, rfl⟩ := ZFSet.mem_prod.mp hp
          have hBmem : patPullbackZF V X r k 0 ext code A ∈ 𝒜₀ :=
            ZFSet.mem_sep.mpr ⟨h𝒜₀_pair A hA code hcode, ZFSet.pair A code, hp,
              A, TransitiveModel.trans h𝒜m hA, code,
              TransitiveModel.trans (patCode_mem hDm r k 0) hcode, rfl, rfl⟩
          refine ⟨apply Φ₀ (patPullbackZF V X r k 0 ext code A),
            Filling.pair_mem_pairSep.mpr ⟨hp, apply_mem_codomain hΦ₀f hBmem,
              A, TransitiveModel.trans h𝒜m hA, code,
              TransitiveModel.trans (patCode_mem hDm r k 0) hcode, rfl, rfl⟩,
            fun S hS ↦ ?_⟩
          obtain ⟨_, _, A', _, code', _, hpe, rfl⟩ := Filling.pair_mem_pairSep.mp hS
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe; rfl⟩
      have hΨ₀_eq : ∀ A ∈ 𝒜, ∀ code ∈ patCode V D r k 0,
          apply Ψ₀ (ZFSet.pair A code) = apply Φ₀ (patPullbackZF V X r k 0 ext code A) :=
        fun A hA code hcode ↦ apply_eq_of_mem (isFunction_of_isFunc hΨ₀f)
          (Filling.pair_mem_pairSep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hA, hcode⟩,
            apply_mem_codomain hΦ₀f (ZFSet.mem_sep.mpr ⟨h𝒜₀_pair A hA code hcode,
              ZFSet.pair A code, ZFSet.pair_mem_prod.mpr ⟨hA, hcode⟩,
              A, TransitiveModel.trans h𝒜m hA, code,
              TransitiveModel.trans (patCode_mem hDm r k 0) hcode, rfl, rfl⟩),
            A, TransitiveModel.trans h𝒜m hA, code,
            TransitiveModel.trans (patCode_mem hDm r k 0) hcode, rfl, rfl⟩)
      -- Step 3: finite induction `j = 0, ..., k` using IH at `j < k` on `powersetAlg`.
      let palg := powersetAlg hx hDm' hDX hDc
      have hppd : palg.PosDef := powersetAlg_posDef hx hDm' hDX hDc
      have htower : ∀ j : ℕ, j ≤ k →
          ∃ (Ψs : ℕ → ZFSet.{u}) (𝒞D : ZFSet.{u}),
            Ψs 0 = Ψ₀ ∧
            (∀ i ≤ j, Ψs i ∈ V ∧
              ZFSet.IsFunc (ZFSet.prod 𝒜 (patCode V D r k i))
                (borel V X (zfNat (r + i))) (Ψs i)) ∧
            𝒞D ∈ V ∧ IsCountableIn V 𝒞D ∧ 𝒞_D ⊆ 𝒞D ∧ BorelReqFIP palg (r + 1) 𝒞D ∧
            (∀ i : ℕ, i < j → ∀ A ∈ 𝒜, ∀ code ∈ patCode V D r k (i + 1),
              let B := stepB V X D r k i (Ψs i) A code
              let Φ := ZFSet.sep (fun t ↦
                reindexTuple (r + 1 + i) (r + i + 1) (swapFromR r i) t ∈
                  apply (Ψs (i + 1)) (ZFSet.pair A code)) (tuples V X (zfNat (r + 1 + i)))
              ZFSet.pair (zfNat i) (signedFiber V X (r + 1 + i) 1 B Φ) ∈ 𝒞D) := by
        intro j
        induction j with
        | zero =>
          intro _
          refine ⟨fun _ ↦ Ψ₀, 𝒞_D, rfl, fun i hi ↦ ?_, hCD_m, hCD_c, fun _ h ↦ h, hCD_fip,
            fun _ hi ↦ absurd hi (Nat.not_lt_zero _)⟩
          have hi0 : i = 0 := Nat.le_zero.mp hi; subst hi0
          exact ⟨hΨ₀m, hΨ₀f⟩
        | succ j ihj =>
          intro hj_le
          obtain ⟨Ψs, 𝒞D_j, hΨ0_id, hΨs, hCDj_m, hCDj_c, hCDj_sub, hCDj_fip, hmem_j⟩ :=
            ihj (Nat.le_of_succ_le hj_le)
          let Pj := ZFSet.prod 𝒜 (patCode V D r k (j + 1))
          have hPjm : Pj ∈ V := prod_mem h𝒜m (patCode_mem hDm r k (j + 1))
          have hPjc : IsCountableIn V Pj := isCountableIn_prod_bc h𝒜m
            (patCode_mem hDm r k (j + 1)) h𝒜cnt (patCode_countable hDm hDc r k (j + 1))
          have hdef_B : Definable2 V fun p B ↦ ∃ A ∈ V, ∃ code ∈ V, p = ZFSet.pair A code ∧
              B = stepB V X D r k j (Ψs j) A code :=
            (def_stepB hx hDm (hΨs j le_rfl).1 r k j).reindex (fun | 0 => 1 | _ => 0)
          have hB_borel : ∀ A ∈ 𝒜, ∀ code ∈ patCode V D r k (j + 1),
              stepB V X D r k j (Ψs j) A code ∈ borel V X (zfNat (r + 1 + j + 1)) :=
            fun A hA code hcode ↦
              stepB_borel hx hreals hDm hDX hDc h𝒜m (hΨs j le_rfl).1 (hΨs j le_rfl).2 hA hcode
          let ℬ := ZFSet.sep (fun B ↦ ∃ p ∈ Pj, ∃ A ∈ V, ∃ code ∈ V, p = ZFSet.pair A code ∧
            B = stepB V X D r k j (Ψs j) A code) (borel V X (zfNat (r + 1 + j + 1)))
          obtain ⟨hℬm, hℬc⟩ := isCountableIn_image_of_def hPjm
            (borel_mem _ hx _ (zfNat_mem_V22 (r + 1 + j + 1))) hPjc _ hdef_B fun p hp ↦ by
              obtain ⟨A, hA, code, hcode, rfl⟩ := ZFSet.mem_prod.mp hp
              refine ⟨stepB V X D r k j (Ψs j) A code,
                ⟨hB_borel A hA code hcode, A, TransitiveModel.trans h𝒜m hA,
                  code, TransitiveModel.trans (patCode_mem hDm r k (j + 1)) hcode, rfl, rfl⟩,
                fun B hB ↦ ?_⟩
              obtain ⟨_, A', _, code', _, hpe, rfl⟩ := hB
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe; rfl
          obtain ⟨Φnext, hΦnm, hΦnf, 𝒞D_next, hCDn_m, hCDn_c, hCDn_sub, hCDn_fip, hCDn_new⟩ :=
            ih j (by omega : j < k) palg hppd (r + 1)
              hCDj_m hCDj_c hCDj_fip hℬm hℬc ZFSet.sep_subset
          let wrap (B : ZFSet.{u}) : ZFSet.{u} :=
            ZFSet.sep (fun t ↦ reindexTuple (r + (j + 1)) (r + 1 + j) (swapToR r j) t ∈
              apply Φnext B) (tuples V X (zfNat (r + (j + 1))))
          have hwrap_m : ∀ B ∈ V, wrap B ∈ V := fun B hBm ↦ by
            have hset_eq : wrap B = ZFSet.sep (fun t ↦ ∃ u ∈ V,
                (u ∈ tuples V X (zfNat (r + 1 + j)) ∧
                  u = reindexTuple (r + (j + 1)) (r + 1 + j) (swapToR r j) t) ∧
                u ∈ apply Φnext B) (tuples V X (zfNat (r + (j + 1)))) := ZFSet.ext fun t ↦ by
              simp only [wrap, ZFSet.mem_sep]
              exact and_congr_right fun ht ↦
                ⟨fun hm ↦ ⟨_, TransitiveModel.trans
                  (tuples_mem _ hx _ (zfNat_mem_V22 (r + 1 + j)))
                  (reindexTuple_mem_tuples hx _ ht),
                  ⟨reindexTuple_mem_tuples hx _ ht, rfl⟩, hm⟩,
                 fun ⟨_, _, ⟨_, hu⟩, hm⟩ ↦ hu ▸ hm⟩
            rw [hset_eq]
            have _ := apply_mem hΦnm hBm
            have _ := tuples_mem _ hx _ (zfNat_mem_V22 (r + 1 + j))
            have hre := def_reindexTuple_eq hx (swapToR r j)
            have hre' : Definable2 V fun u t ↦
                u ∈ tuples V X (zfNat (r + 1 + j)) ∧
                  u = reindexTuple (r + (j + 1)) (r + 1 + j) (swapToR r j) t := hre
            exact sep_mem_of_definable (by zfdef [hre'])
              (tuples_mem _ hx _ (zfNat_mem_V22 (r + (j + 1))))
          let Ψnext := ZFSet.pairSep (fun p S ↦ ∃ A ∈ V, ∃ code ∈ V, p = ZFSet.pair A code ∧
            S = wrap (stepB V X D r k j (Ψs j) A code)) Pj (borel V X (zfNat (r + (j + 1))))
          have hΨnm : Ψnext ∈ V := by
            have hdef_re : Definable2 V fun u t ↦
                u ∈ tuples V X (zfNat (r + 1 + j)) ∧
                  u = reindexTuple (r + (j + 1)) (r + 1 + j) (swapToR r j) t :=
              def_reindexTuple_eq hx (swapToR r j)
            have hdef_B' := def_stepB hx hDm (hΨs j le_rfl).1 r k j
            have _ := hΦnm
            have _ := tuples_mem _ hx _ (zfNat_mem_V22 (r + (j + 1)))
            have _ := tuples_mem _ hx _ (zfNat_mem_V22 (r + 1 + j))
            have hd : Definable2 V fun p S ↦ ∃ A ∈ V, ∃ code ∈ V, p = ZFSet.pair A code ∧
                ∃ B ∈ V, (∃ A' ∈ V, ∃ c' ∈ V, ZFSet.pair A code = ZFSet.pair A' c' ∧
                  B = stepB V X D r k j (Ψs j) A' c') ∧
                ∀ t ∈ V, t ∈ S ↔ t ∈ tuples V X (zfNat (r + (j + 1))) ∧
                  ∃ u ∈ V, (u ∈ tuples V X (zfNat (r + 1 + j)) ∧
                    u = reindexTuple (r + (j + 1)) (r + 1 + j) (swapToR r j) t) ∧
                    u ∈ apply Φnext B := by
              zfdef [hdef_B', hdef_re, def_app (V := V), app_mem (V := V)]
            exact pairSep_mem (hd.of_iff fun ρ hρ ↦ exists_congr fun A ↦ and_congr_right fun hAm ↦
              exists_congr fun code ↦ and_congr_right fun hcm ↦ and_congr_right fun _ ↦ by
                have hBm := stepB_mem hx hDm (hΨs j le_rfl).1 hAm hcm r k j
                have hwm := hwrap_m _ hBm
                constructor
                · rintro ⟨B, _, ⟨A', _, c', _, hpe, rfl⟩, hall⟩
                  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
                  refine ZFSet.ext fun t ↦ ?_
                  by_cases htm : t ∈ V
                  · rw [hall t htm]; simp only [wrap, ZFSet.mem_sep]
                    exact and_congr_right fun ht ↦
                      ⟨fun ⟨_, _, ⟨_, hu⟩, hm⟩ ↦ hu ▸ hm,
                       fun hm ↦ ⟨_, TransitiveModel.trans
                         (tuples_mem _ hx _ (zfNat_mem_V22 (r + 1 + j)))
                         (reindexTuple_mem_tuples hx _ ht),
                         ⟨reindexTuple_mem_tuples hx _ ht, rfl⟩, hm⟩⟩
                  · exact ⟨fun h1 ↦ (htm (TransitiveModel.trans (hρ 1) h1)).elim,
                      fun h1 ↦ (htm (TransitiveModel.trans hwm h1)).elim⟩
                · intro he
                  refine ⟨_, hBm, ⟨A, hAm, code, hcm, rfl, rfl⟩, fun t _ ↦ ?_⟩
                  rw [he]; simp only [wrap, ZFSet.mem_sep]
                  exact and_congr_right fun ht ↦
                    ⟨fun hm ↦ ⟨_, TransitiveModel.trans
                       (tuples_mem _ hx _ (zfNat_mem_V22 (r + 1 + j)))
                       (reindexTuple_mem_tuples hx _ ht),
                       ⟨reindexTuple_mem_tuples hx _ ht, rfl⟩, hm⟩,
                     fun ⟨_, _, ⟨_, hu⟩, hm⟩ ↦ hu ▸ hm⟩)
              hPjm (borel_mem _ hx _ (zfNat_mem_V22 (r + (j + 1))))
          have hΨnf : ZFSet.IsFunc Pj (borel V X (zfNat (r + (j + 1)))) Ψnext :=
            ⟨Filling.pairSep_subset, fun p hp ↦ by
              obtain ⟨A, hA, code, hcode, rfl⟩ := ZFSet.mem_prod.mp hp
              have hBmem : stepB V X D r k j (Ψs j) A code ∈ ℬ :=
                ZFSet.mem_sep.mpr ⟨hB_borel A hA code hcode, ZFSet.pair A code, hp,
                  A, TransitiveModel.trans h𝒜m hA, code,
                  TransitiveModel.trans (patCode_mem hDm r k (j + 1)) hcode, rfl, rfl⟩
              have hwb : wrap (stepB V X D r k j (Ψs j) A code) ∈
                  borel V X (zfNat (r + (j + 1))) :=
                borel_reindex hx (swapToR r j) (apply_mem_codomain hΦnf hBmem)
              refine ⟨wrap (stepB V X D r k j (Ψs j) A code),
                Filling.pair_mem_pairSep.mpr ⟨hp, hwb, A, TransitiveModel.trans h𝒜m hA,
                  code, TransitiveModel.trans (patCode_mem hDm r k (j + 1)) hcode, rfl, rfl⟩,
                fun S hS ↦ ?_⟩
              obtain ⟨_, _, A', _, code', _, hpe, rfl⟩ := Filling.pair_mem_pairSep.mp hS
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe; rfl⟩
          let Ψs' (i : ℕ) : ZFSet.{u} := if i = j + 1 then Ψnext else Ψs i
          refine ⟨Ψs', 𝒞D_next, by
            dsimp only [Ψs']; rw [ite_eq_right (Nat.succ_ne_zero j).symm]; exact hΨ0_id,
            fun i hi ↦ ?_, hCDn_m, hCDn_c,
            fun x hx' ↦ hCDn_sub (hCDj_sub hx'), hCDn_fip, fun i hi A hA code hcode ↦ ?_⟩
          · dsimp only [Ψs']
            by_cases he : i = j + 1
            · rw [ite_eq_left he, he]; exact ⟨hΨnm, hΨnf⟩
            · rw [ite_eq_right he]; exact hΨs i (by omega)
          · rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with hlt | rfl
            · dsimp only [Ψs']
              rw [ite_eq_right (by omega : i ≠ j + 1), ite_eq_right (by omega : i + 1 ≠ j + 1)]
              exact hCDn_sub (hmem_j i hlt A hA code hcode)
            · dsimp only [Ψs']
              rw [ite_eq_right (by omega : i ≠ i + 1), ite_eq_left rfl]
              have hBmem : stepB V X D r k i (Ψs i) A code ∈ ℬ :=
                ZFSet.mem_sep.mpr ⟨hB_borel A hA code hcode, ZFSet.pair A code,
                  ZFSet.pair_mem_prod.mpr ⟨hA, hcode⟩, A, TransitiveModel.trans h𝒜m hA,
                  code, TransitiveModel.trans (patCode_mem hDm r k (i + 1)) hcode, rfl, rfl⟩
              have hΨ_app : apply Ψnext (ZFSet.pair A code) =
                  wrap (stepB V X D r k i (Ψs i) A code) :=
                apply_eq_of_mem (isFunction_of_isFunc hΨnf)
                  (Filling.pair_mem_pairSep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hA, hcode⟩,
                    borel_reindex hx (swapToR r i) (apply_mem_codomain hΦnf hBmem),
                    A, TransitiveModel.trans h𝒜m hA, code,
                    TransitiveModel.trans (patCode_mem hDm r k (i + 1)) hcode, rfl, rfl⟩)
              have hback_eq : ZFSet.sep (fun t ↦
                  reindexTuple (r + 1 + i) (r + i + 1) (swapFromR r i) t ∈
                    apply Ψnext (ZFSet.pair A code)) (tuples V X (zfNat (r + 1 + i))) =
                  apply Φnext (stepB V X D r k i (Ψs i) A code) := by
                ext t; simp only [ZFSet.mem_sep, hΨ_app, wrap]
                have hΦsub := borel_sub hx (zfNat_mem_V22 (r + 1 + i))
                  (apply_mem_codomain hΦnf hBmem)
                constructor
                · rintro ⟨ht, -, hmem⟩
                  have heq : reindexTuple (r + (i + 1)) (r + 1 + i) (swapToR r i)
                      (reindexTuple (r + 1 + i) (r + i + 1) (swapFromR r i) t) = t :=
                    func_ext
                      ((mem_tuples hx (zfNat_mem_omega _)).mp (reindexTuple_mem_tuples hx _
                        (reindexTuple_mem_tuples hx _ ht)))
                      ((mem_tuples hx (zfNat_mem_omega _)).mp ht)
                      fun idx hidx ↦ by
                        obtain ⟨s, rfl⟩ := index_cases hidx
                        rw [apply_reindexTuple _ _ s, apply_reindexTuple _ _ _,
                          swapFromR_swapToR]
                  rwa [heq] at hmem
                · intro hmem
                  have ht := hΦsub hmem
                  refine ⟨ht, reindexTuple_mem_tuples hx _ ht, ?_⟩
                  have heq : reindexTuple (r + (i + 1)) (r + 1 + i) (swapToR r i)
                      (reindexTuple (r + 1 + i) (r + i + 1) (swapFromR r i) t) = t :=
                    func_ext
                      ((mem_tuples hx (zfNat_mem_omega _)).mp (reindexTuple_mem_tuples hx _
                        (reindexTuple_mem_tuples hx _ ht)))
                      ((mem_tuples hx (zfNat_mem_omega _)).mp ht)
                      fun idx hidx ↦ by
                        obtain ⟨s, rfl⟩ := index_cases hidx
                        rw [apply_reindexTuple _ _ s, apply_reindexTuple _ _ _,
                          swapFromR_swapToR]
                  rwa [heq]
              rw [hback_eq]
              exact hCDn_new _ hBmem
      obtain ⟨Ψs, 𝒞D_k, hΨ0_id, hΨs, hCDk_m, hCDk_c, hCDk_sub, hCDk_fip, hmem_k⟩ := htower k le_rfl
      -- Step 4: assemble `Φfn : 𝒜 → borel V X (zfNat (r + k))`.
      let fullPhi (A : ZFSet.{u}) : ZFSet.{u} :=
        ZFSet.sep (fun t ↦ ∃ j : ℕ, j ≤ k ∧ t ∈ assembleSlice V X D r k j (Ψs j) A)
          (tuples V X (zfNat (r + k)))
      have hfull_b : ∀ A ∈ 𝒜, fullPhi A ∈ borel V X (zfNat (r + k)) := fun A hA ↦
        borel_finUnion_le hx k (fun j ↦ assembleSlice V X D r k j (Ψs j) A) fun j hj ↦
          assembleSlice_borel hx hreals hDm hDX hDc h𝒜m (hΨs j hj).1 (hΨs j hj).2 hA
      have hdef_full : Definable2 V fun A S ↦ S = fullPhi A := by
        let part (m : ℕ) (A : ZFSet.{u}) : ZFSet.{u} :=
          ZFSet.sep (fun t ↦ ∃ j : ℕ, j ≤ m ∧ t ∈ assembleSlice V X D r k j (Ψs j) A)
            (tuples V X (zfNat (r + k)))
        have hfin : ∀ m : ℕ, m ≤ k →
            (∀ A ∈ V, part m A ∈ V) ∧ Definable2 V fun A S ↦ S = part m A := fun m ↦ by
          induction m with
          | zero =>
            intro _
            have h0 := def_assembleSlice hx hDm (hΨs 0 (Nat.zero_le k)).1 r k 0
            have hEq : ∀ A, part 0 A = assembleSlice V X D r k 0 (Ψs 0) A := fun A ↦
              ZFSet.ext fun t ↦ by
                simp only [part, ZFSet.mem_sep, Nat.le_zero, exists_eq_left]
                exact ⟨And.right, fun ht ↦ ⟨(ZFSet.mem_sep.mp ht).1, ht⟩⟩
            exact ⟨fun A hAm ↦ by
                rw [hEq]; exact assembleSlice_mem hx hDm (hΨs 0 (Nat.zero_le k)).1 hAm r k 0,
              (h0.reindex fun | 0 => 1 | _ => 0).of_iff fun ρ _ ↦ by
                change ρ 1 = assembleSlice V X D r k 0 (Ψs 0) (ρ 0) ↔ ρ 1 = part 0 (ρ 0)
                rw [hEq]⟩
          | succ m ihm =>
            intro hm
            obtain ⟨hpm, hpd'⟩ := ihm (Nat.le_of_succ_le hm)
            have hs := def_assembleSlice hx hDm (hΨs (m + 1) hm).1 r k (m + 1)
            have hEq : ∀ A, part (m + 1) A =
                part m A ∪ assembleSlice V X D r k (m + 1) (Ψs (m + 1)) A := fun A ↦
              ZFSet.ext fun t ↦ by
                simp only [part, ZFSet.mem_sep, ZFSet.mem_union]
                constructor
                · rintro ⟨ht, j, hj, hmem⟩
                  rcases Nat.lt_or_eq_of_le hj with hlt | rfl
                  · exact .inl ⟨ht, j, Nat.le_of_lt_succ hlt, hmem⟩
                  · exact .inr hmem
                · rintro (⟨ht, j, hj, hmem⟩ | hmem)
                  · exact ⟨ht, j, Nat.le_succ_of_le hj, hmem⟩
                  · exact ⟨(ZFSet.mem_sep.mp hmem).1, m + 1, le_rfl, hmem⟩
            have hd : Definable2 V fun A S ↦
                ∃ S0 ∈ V, S0 = part m A ∧
                ∃ S1 ∈ V, S1 = assembleSlice V X D r k (m + 1) (Ψs (m + 1)) A ∧
                ∀ t ∈ V, t ∈ S ↔ t ∈ S0 ∨ t ∈ S1 := by
              have hs' : Definable2 V fun A S1 ↦
                  S1 = assembleSlice V X D r k (m + 1) (Ψs (m + 1)) A :=
                (hs.reindex fun | 0 => 1 | _ => 0).of_iff fun _ _ ↦ Iff.rfl
              zfdef [hpd', hs']
            exact ⟨fun A hAm ↦ by
                rw [hEq]
                exact union_mem (hpm A hAm)
                  (assembleSlice_mem hx hDm (hΨs (m + 1) hm).1 hAm r k (m + 1)),
              hd.of_iff fun ρ hρ ↦ by
                change (∃ S0 ∈ V, S0 = part m (ρ 0) ∧
                  ∃ S1 ∈ V, S1 = assembleSlice V X D r k (m + 1) (Ψs (m + 1)) (ρ 0) ∧
                  ∀ t ∈ V, t ∈ ρ 1 ↔ t ∈ S0 ∨ t ∈ S1) ↔ ρ 1 = part (m + 1) (ρ 0)
                rw [hEq]
                have hS0m := hpm (ρ 0) (hρ 0)
                have hS1m := assembleSlice_mem hx hDm (hΨs (m + 1) hm).1 (hρ 0) r k (m + 1)
                constructor
                · rintro ⟨_, _, rfl, _, _, rfl, hall⟩
                  refine ZFSet.ext fun t ↦ ?_
                  by_cases htm : t ∈ V
                  · rw [hall t htm, ZFSet.mem_union]
                  · exact ⟨fun h1 ↦ (htm (TransitiveModel.trans (hρ 1) h1)).elim,
                      fun h1 ↦ (htm (TransitiveModel.trans (union_mem hS0m hS1m) h1)).elim⟩
                · intro he
                  exact ⟨_, hS0m, rfl, _, hS1m, rfl, fun t _ ↦ by rw [he, ZFSet.mem_union]⟩⟩
        exact (hfin k le_rfl).2
      let Φfn := ZFSet.pairSep (fun A S ↦ S = fullPhi A) 𝒜 (borel V X (zfNat (r + k)))
      have hΦfn_m : Φfn ∈ V := pairSep_mem hdef_full h𝒜m (borel_mem _ hx _ (zfNat_mem_V22 (r + k)))
      have hΦfn_f : ZFSet.IsFunc 𝒜 (borel V X (zfNat (r + k))) Φfn :=
        ⟨Filling.pairSep_subset, fun A hA ↦ ⟨fullPhi A,
          Filling.pair_mem_pairSep.mpr ⟨hA, hfull_b A hA, rfl⟩,
          fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
      have hΦfn_app : ∀ A ∈ 𝒜, apply Φfn A = fullPhi A := fun A hA ↦
        apply_eq_of_mem (isFunction_of_isFunc hΦfn_f)
          (Filling.pair_mem_pairSep.mpr ⟨hA, hfull_b A hA, rfl⟩)
      -- Step 5: form `𝒞_new` and `𝒞' = 𝒞 ∪ 𝒞_new`.
      let 𝒞_new := ZFSet.sep (fun p ↦ ∃ A ∈ 𝒜,
        p = ZFSet.pair (zfNat k) (signedFiber V X (r + k) ext A (apply Φfn A)))
        (ZFSet.prod {zfNat.{u} k} (borel V X (zfNat (r + k + ext))))
      have hsf_b : ∀ A ∈ 𝒜,
          signedFiber V X (r + k) ext A (apply Φfn A) ∈ borel V X (zfNat (r + k + ext)) :=
        fun A hA ↦ signedFiber_borel hx (r + k) ext (h𝒜sub hA) (apply_mem_codomain hΦfn_f hA)
      have hdef_sf : Definable2 V fun A p ↦
          p = ZFSet.pair (zfNat k) (signedFiber V X (r + k) ext A (apply Φfn A)) := by
        have hds := def_signedFiber_inter hx (r + k) ext
        have _ : zfNat.{u} k ∈ V := zfNat_mem_V22 k
        have _ := hΦfn_m
        have _ := tuples_mem _ hx _ (zfNat_mem_V22 (r + k + ext))
        have hds_T : Definable3 V fun S A Φ ↦
            S = signedFiber V X (r + k) ext A Φ := by
          have _ : zfNat.{u} (r + k) ∈ V := zfNat_mem_V22 (r + k)
          have _ : tuples V X (zfNat (r + k + ext)) ∈ V :=
            tuples_mem _ hx _ (zfNat_mem_V22 (r + k + ext))
          have _ : tuples V X (zfNat (r + k)) ∈ V :=
            tuples_mem _ hx _ (zfNat_mem_V22 (r + k))
          have hdef : Definable3 V fun S A Φ ↦
              ∀ t ∈ V, t ∈ S ↔ t ∈ tuples V X (zfNat (r + k + ext)) ∧
                ((t ∈ A ∧ ∃ y ∈ tuples V X (zfNat (r + k)),
                    (∀ i ∈ zfNat (r + k), apply y i = apply t i) ∧ y ∈ Φ) ∨
                 (t ∉ A ∧ ¬ (∃ y ∈ tuples V X (zfNat (r + k)),
                    (∀ i ∈ zfNat (r + k), apply y i = apply t i) ∧ y ∈ Φ))) := by
            zfdef [def_app (V := V), app_mem (V := V)]
          exact hdef.of_iff fun ρ hρ ↦ by
            have hsm := signedFiber_mem hx (r + k) ext (hρ 1) (hρ 2)
            have hre_iff : ∀ t, t ∈ tuples V X (zfNat (r + k + ext)) →
                ((reindexTuple (r + k + ext) (r + k) (takePrefix (r + k) ext) t ∈ ρ 2) ↔
                ∃ y ∈ tuples V X (zfNat (r + k)),
                  (∀ i ∈ zfNat (r + k), apply y i = apply t i) ∧ y ∈ ρ 2) := by
              intro t ht
              have hrm := reindexTuple_mem_tuples hx (takePrefix (r + k) ext) ht
              refine ⟨fun hm ↦ ⟨_, hrm, fun i hi ↦ by
                obtain ⟨s, rfl⟩ := index_cases hi
                exact apply_reindexTuple (takePrefix (r + k) ext) t s, hm⟩,
                fun ⟨y, hy, hall, hym⟩ ↦ ?_⟩
              have he : y = reindexTuple (r + k + ext) (r + k) (takePrefix (r + k) ext) t :=
                func_ext ((mem_tuples hx (zfNat_mem_omega (r + k))).mp hy)
                  ((mem_tuples hx (zfNat_mem_omega (r + k))).mp hrm) fun i hi ↦ by
                    obtain ⟨s, rfl⟩ := index_cases hi
                    rw [hall (zfNat s.val) hi, apply_reindexTuple (takePrefix (r + k) ext) t s]; rfl
              rwa [← he]
            have hmem_iff : ∀ t, t ∈ signedFiber V X (r + k) ext (ρ 1) (ρ 2) ↔
                t ∈ tuples V X (zfNat (r + k + ext)) ∧
                ((t ∈ ρ 1 ∧ ∃ y ∈ tuples V X (zfNat (r + k)),
                    (∀ i ∈ zfNat (r + k), apply y i = apply t i) ∧ y ∈ ρ 2) ∨
                 (t ∉ ρ 1 ∧ ¬ (∃ y ∈ tuples V X (zfNat (r + k)),
                    (∀ i ∈ zfNat (r + k), apply y i = apply t i) ∧ y ∈ ρ 2))) := fun t ↦ by
              simp only [signedFiber, ZFSet.mem_union, ZFSet.mem_inter, mem_neg,
                liftParam, ZFSet.mem_sep]
              constructor
              · rintro (⟨hA, ht, hl⟩ | ⟨⟨ht, hnA⟩, ⟨_, hnl⟩⟩)
                · exact ⟨ht, .inl ⟨hA, (hre_iff t ht).mp hl⟩⟩
                · exact ⟨ht, .inr ⟨hnA, fun hh ↦ hnl ⟨ht, (hre_iff t ht).mpr hh⟩⟩⟩
              · rintro ⟨ht, (⟨hA, hl⟩ | ⟨hnA, hnl⟩)⟩
                · exact .inl ⟨hA, ht, (hre_iff t ht).mpr hl⟩
                · exact .inr ⟨⟨ht, hnA⟩, ht, fun hh ↦ hnl ((hre_iff t ht).mp hh.2)⟩
            constructor
            · intro hall; refine ZFSet.ext fun t ↦ ?_
              by_cases ht : t ∈ V
              · rw [hall t ht, hmem_iff t]
              · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans (hρ 0) h1)).elim,
                  fun h1 ↦ (ht (TransitiveModel.trans hsm h1)).elim⟩
            · intro he t _; rw [he, hmem_iff t]
        have hdef_sf_body : Definable2 V fun A p ↦
            ∃ Φ ∈ V, Φ = apply Φfn A ∧
            ∃ S ∈ V, S = signedFiber V X (r + k) ext A Φ ∧
            p = ZFSet.pair (zfNat k) S := by
          zfdef [hds_T, def_app (V := V), app_mem (V := V)]
        exact hdef_sf_body.of_iff fun ρ hρ ↦ by
            change (∃ Φ ∈ V, Φ = apply Φfn (ρ 0) ∧
              ∃ S ∈ V, S = signedFiber V X (r + k) ext (ρ 0) Φ ∧
                ρ 1 = ZFSet.pair (zfNat k) S) ↔
              ρ 1 = ZFSet.pair (zfNat k) (signedFiber V X (r + k) ext (ρ 0) (apply Φfn (ρ 0)))
            constructor
            · rintro ⟨_, _, rfl, _, _, rfl, h⟩; exact h
            · intro h
              have hΦm := apply_mem hΦfn_m (hρ 0)
              have hSm := signedFiber_mem hx (r + k) ext (hρ 0) hΦm
              exact ⟨_, hΦm, rfl, _, hSm, rfl, h⟩
      obtain ⟨h𝒞nm, h𝒞nc⟩ := isCountableIn_image_of_def h𝒜m
        (prod_mem hsing_m (borel_mem _ hx _ (zfNat_mem_V22 (r + k + ext))))
        h𝒜cnt _ hdef_sf fun A hA ↦
          ⟨ZFSet.pair (zfNat k) (signedFiber V X (r + k) ext A (apply Φfn A)),
            ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hsf_b A hA⟩, rfl⟩,
            fun _ h ↦ h.2⟩
      let 𝒞' := 𝒞 ∪ 𝒞_new
      have h𝒞'm : 𝒞' ∈ V := union_mem h𝒞m h𝒞nm
      have h𝒞'c : IsCountableIn V 𝒞' := isCountableIn_union h𝒞m h𝒞nm h𝒞cnt h𝒞nc
      have h𝒞'sub : ∀ p ∈ 𝒞', ∃ m : ℕ, ∃ Q ∈ borel V X (zfNat (r + m + ext)),
          p = ZFSet.pair (zfNat m) Q := fun p hp ↦ by
        rcases ZFSet.mem_union.mp hp with hc | hn
        · exact hfip.1 p hc
        · obtain ⟨-, A, hA, rfl⟩ := ZFSet.mem_sep.mp hn
          exact ⟨k, signedFiber V X (r + k) ext A (apply Φfn A), hsf_b A hA, rfl⟩
      refine ⟨Φfn, hΦfn_m, hΦfn_f, 𝒞', h𝒞'm, h𝒞'c, fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
        ⟨h𝒞'sub, fun s hs a ha ↦ ?_⟩, fun A hA ↦
          ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hsf_b A hA⟩, A, hA, rfl⟩))⟩
      -- Step 6: verify `BorelReqFIP alg r 𝒞'` by strong induction on outside vertices in `s_new`.
      classical
      have hmem_outSet : ∀ (isOut : ZFSet.{u} → Prop) [DecidablePred isOut]
          (s : List (Σ _ : ℕ, ZFSet.{u} × ZFSet.{u})) (v : ZFSet.{u}),
          v ∈ (s.filter (fun e ↦ decide (ZFSet.pair (zfNat e.1) e.2.1 ∉ 𝒞))).foldr
            (fun e acc ↦
              ((Finset.univ : Finset (Fin e.1)).image (fun i ↦ apply e.2.2 (zfNat i.val))
                |>.filter isOut) ∪ acc) ∅ ↔
          ∃ e ∈ s, ZFSet.pair (zfNat e.1) e.2.1 ∉ 𝒞 ∧ isOut v ∧
            ∃ i : Fin e.1, apply e.2.2 (zfNat i.val) = v := by
        intro isOut _ l v
        have haux : ∀ (l' : List (Σ _ : ℕ, ZFSet.{u} × ZFSet.{u})),
            v ∈ l'.foldr (fun e acc ↦
              ((Finset.univ : Finset (Fin e.1)).image (fun i ↦ apply e.2.2 (zfNat i.val))
                |>.filter isOut) ∪ acc) ∅ ↔
            ∃ e ∈ l', isOut v ∧ ∃ i : Fin e.1, apply e.2.2 (zfNat i.val) = v := fun l' ↦ by
          induction l' with
          | nil => simp
          | cons e es ih =>
            simp only [List.foldr_cons, Finset.mem_union, Finset.mem_filter, Finset.mem_image,
              Finset.mem_univ, true_and, ih, List.mem_cons, exists_eq_or_imp]
            tauto
        rw [haux]
        simp only [List.mem_filter, decide_eq_true_eq]
        exact exists_congr fun _ ↦ by tauto
      have h0t : (∅ : ZFSet.{u}) ∈ tuples V X (zfNat 0) :=
        (mem_tuples hx (zfNat_mem_omega 0)).mpr ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
          fun i hi ↦ (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim⟩
      have hmain : ∀ (n : ℕ) (s : List (Σ _ : ℕ, ZFSet.{u} × ZFSet.{u})),
          (∀ e ∈ s, ZFSet.pair (zfNat e.1) e.2.1 ∈ 𝒞' ∧ e.2.2 ∈ tuples V X (zfNat e.1)) →
          let isOut (v : ZFSet.{u}) : Prop :=
            v ∉ D ∧ ∀ p : Fin r, v ≠ apply a (zfNat p.val)
          let outSet (s : List (Σ _ : ℕ, ZFSet.{u} × ZFSet.{u})) : Finset ZFSet.{u} :=
            (s.filter (fun e ↦ decide (ZFSet.pair (zfNat e.1) e.2.1 ∉ 𝒞))).foldr
              (fun e acc ↦
                ((Finset.univ : Finset (Fin e.1)).image (fun i ↦ apply e.2.2 (zfNat i.val))
                  |>.filter isOut) ∪ acc) ∅
          (outSet s).card ≤ n →
          alg.pos r (ZFSet.sep (fun t ↦ ∀ e ∈ s,
            concatTuple (r + e.1) ext (concatTuple r e.1 a e.2.2)
              (zfFinSeq ext fun i ↦ apply t (zfNat (r + i.val))) ∈ e.2.1)
            (tuples V X (zfNat (r + ext)))) a := by
        intro n
        induction n with
        | zero =>
          intro s hs isOut outSet hcard
          have hout_empty : ∀ e ∈ s, ZFSet.pair (zfNat e.1) e.2.1 ∉ 𝒞 →
              ∀ i : Fin e.1, ¬ isOut (apply e.2.2 (zfNat i.val)) := fun e he hnc i ho ↦ by
            have hmem : apply e.2.2 (zfNat i.val) ∈ outSet s := by
              dsimp only [outSet]
              exact (hmem_outSet isOut s _).mpr ⟨e, he, hnc, ho, i, rfl⟩
            exact absurd (Finset.card_pos.mpr ⟨_, hmem⟩) (by omega)
          -- Map each new entry to its `j = 0` pattern pullback request in `𝒞₀`.
          have hmap_e : ∀ e ∈ s, ∃ e₀ : Σ _ : ℕ, ZFSet.{u} × ZFSet.{u},
              ZFSet.pair (zfNat e₀.1) e₀.2.1 ∈ 𝒞₀ ∧ e₀.2.2 ∈ tuples V X (zfNat e₀.1) ∧
              ∀ tail ∈ tuples V X (zfNat ext),
                concatTuple (r + e₀.1) ext (concatTuple r e₀.1 a e₀.2.2) tail ∈ e₀.2.1 →
                concatTuple (r + e.1) ext (concatTuple r e.1 a e.2.2) tail ∈ e.2.1 := by
            intro e he
            by_cases hc : ZFSet.pair (zfNat e.1) e.2.1 ∈ 𝒞
            · exact ⟨e, h𝒞₀sub hc, (hs e he).2, fun _ _ h ↦ h⟩
            · have hn := (ZFSet.mem_union.mp (hs e he).1).resolve_left hc
              obtain ⟨-, A, hA, hpe⟩ := ZFSet.mem_sep.mp hn
              obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hpe
              have h1' : e.1 = k := zfNat_injective h1
              have he2 : e.2.2 ∈ tuples V X (zfNat e.1) := (hs e he).2
              cases e with | mk ek ep =>
              dsimp only at h1' h2; subst h1'; rw [h2]
              have hcat := concatTuple_mem_tuples hx ha he2
              obtain ⟨j, hj, π, hct⟩ := exists_canonPat hx hreals D hcat
              have hj0 : j = 0 := by
                by_contra hne
                have hlt : 0 < j := Nat.pos_of_ne_zero hne
                let w := π.freshWitness ⟨0, hlt⟩
                have hm := (ZFSet.mem_sep.mp hct).2.1
                have hnd := hm.2.1 ⟨0, hlt⟩
                have hno := hm.2.2.1 ⟨0, hlt⟩
                rw [apply_concatTuple_ge w] at hnd hno
                refine hout_empty ⟨k, ep⟩ he hc w ⟨hnd, fun p ↦ ?_⟩
                have := hno p; rwa [apply_concatTuple_lt p] at this
              subst hj0
              have hu_eq := inner_eq_evalInner_zero hx (π : OutsidePat D r k 0) ha he2 hct
              have hB := patPullbackZF_eq hx hDX ext π A
              have hcode0 := encodePat_mem hDm π
              have hBmem : patPullbackZF V X r k 0 ext (encodePat π) A ∈ 𝒜₀ :=
                ZFSet.mem_sep.mpr ⟨h𝒜₀_pair A hA _ hcode0, ZFSet.pair A (encodePat π),
                  ZFSet.pair_mem_prod.mpr ⟨hA, hcode0⟩, A, TransitiveModel.trans h𝒜m hA,
                  encodePat π, TransitiveModel.trans (patCode_mem hDm r k 0) hcode0, rfl, rfl⟩
              let B₀ := patPullbackZF V X r k 0 ext (encodePat π) A
              let ΦB := apply Φ₀ B₀
              refine ⟨⟨0, signedFiber V X r ext B₀ ΦB, ∅⟩, h𝒞₀new B₀ hBmem, h0t,
                fun tail htail hmem ↦ ?_⟩
              have hct0 : concatTuple (r + 0) ext (concatTuple r 0 a ∅) tail =
                  concatTuple r ext a tail := by
                simp only [Nat.add_zero, concatTuple_zero_right hx ha]
              have hmem' : a ∈ ΦB ↔ concatTuple r ext a tail ∈ B₀ := by
                dsimp only at hmem
                rw [hct0] at hmem
                rwa [mem_signedFiber_concat hx ha htail] at hmem
              rw [mem_signedFiber_concat hx hcat htail]
              have hpb_iff : concatTuple r ext a tail ∈ B₀ ↔
                  concatTuple (r + k) ext (concatTuple r k a ep.2) tail ∈ A := by
                dsimp only [B₀]; rw [hB, patPullback_concat_iff hx hDX π ha htail, ← hu_eq]
              have hΦ_iff : concatTuple r k a ep.2 ∈ apply Φfn A ↔ a ∈ ΦB := by
                rw [hΦfn_app A hA]
                have hm := mem_assemblePhi_of_canon hx hreals hDm (Nat.zero_le k) Ψs
                  (fun i hi ↦ isFunction_of_isFunc (hΨs i hi).2) (A := A) π hct
                have hre_a : reindexTuple (r + k) (r + 0) (freshMap π) (concatTuple r k a ep.2) =
                    a := func_ext
                  ((mem_tuples hx (zfNat_mem_omega _)).mp (reindexTuple_mem_tuples hx _ hcat))
                  ((mem_tuples hx (zfNat_mem_omega _)).mp ha) fun idx hidx ↦ by
                    obtain ⟨p, rfl⟩ := index_cases hidx
                    rw [apply_reindexTuple _ _ p]; dsimp only [freshMap]
                    have hp_lt : p.val < r := p.isLt
                    rw [dite_eq_left hp_lt]
                    exact apply_concatTuple_lt p
                rw [show fullPhi A = ZFSet.sep (fun t ↦ ∃ i : ℕ, i ≤ k ∧
                  t ∈ assembleSlice V X D r k i (Ψs i) A) (tuples V X (zfNat (r + k))) from rfl,
                  ZFSet.mem_sep, and_iff_right hcat, hm, hre_a]
                rw [hΨ0_id, hΨ₀_eq A hA _ hcode0]
              rw [hΦ_iff, ← hpb_iff]; exact hmem'
          let s₀ := s.filterMap fun e ↦ if h : e ∈ s then some (hmap_e e h).choose else none
          have hs₀ : ∀ e₀ ∈ s₀, ZFSet.pair (zfNat e₀.1) e₀.2.1 ∈ 𝒞₀ ∧
              e₀.2.2 ∈ tuples V X (zfNat e₀.1) := fun e₀ he₀ ↦ by
            obtain ⟨e, he, hfm⟩ := List.mem_filterMap.mp he₀
            rw [dite_eq_left he] at hfm; simp only [Option.some.injEq] at hfm; subst hfm
            exact ⟨(hmap_e e he).choose_spec.1, (hmap_e e he).choose_spec.2.1⟩
          refine alg.pos_mono r _ _ a (fun t ht ↦ ?_) (h𝒞₀fip.2 s₀ hs₀ a ha)
          obtain ⟨htT, hall⟩ := ZFSet.mem_sep.mp ht
          refine ZFSet.mem_sep.mpr ⟨htT, fun e he ↦ ?_⟩
          have htail : (zfFinSeq ext fun i ↦ apply t (zfNat (r + i.val))) ∈
              tuples V X (zfNat ext) :=
            (mem_tuples hx (zfNat_mem_omega ext)).mpr (tuple_func fun i ↦
              apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega (r + ext))).mp htT)
                (index_mem ⟨r + i.val, by omega⟩))
          exact (hmap_e e he).choose_spec.2.2 _ htail (hall _ (List.mem_filterMap.mpr
            ⟨e, he, by rw [dite_eq_left he]⟩))
        | succ n ihn =>
          intro s hs isOut outSet hcard
          by_cases h0 : (outSet s).card = 0
          · exact ihn s hs (by rw [h0]; exact Nat.zero_le n)
          · have hne : (outSet s).Nonempty := Finset.card_pos.mp (Nat.pos_of_ne_zero h0)
            obtain ⟨y, hy_mem, hy_max⟩ := exists_lex_max (outSet s) hne fun v hv ↦ by
              dsimp only [outSet] at hv
              obtain ⟨e, he, -, -, i, rfl⟩ := (hmem_outSet isOut s v).mp hv
              exact hreals (apply_mem_codomain
                ((mem_tuples hx (zfNat_mem_omega e.1)).mp (hs e he).2) (index_mem i))
            obtain ⟨_, -, -, ⟨hy_nD, hy_na⟩, _⟩ :=
              (hmem_outSet isOut s y).mp (by dsimp only [outSet] at hy_mem; exact hy_mem)
            have hyX : y ∈ X := by
              obtain ⟨e, he, -, -, i, rfl⟩ :=
                (hmem_outSet isOut s y).mp (by dsimp only [outSet] at hy_mem; exact hy_mem)
              exact apply_mem_codomain
                ((mem_tuples hx (zfNat_mem_omega e.1)).mp (hs e he).2) (index_mem i)
            -- Collect all vertices `≠ y` appearing in any tuple of `s`.
            let otherVerts : List ZFSet.{u} :=
              s.flatMap fun e ↦
                (List.ofFn fun i : Fin e.1 ↦ apply e.2.2 (zfNat i.val)).filter
                  (fun v ↦ decide (v ≠ y))
            have hov_X : ∀ v ∈ otherVerts, v ∈ X := fun v hv ↦ by
              obtain ⟨e, he, hv'⟩ := List.mem_flatMap.mp hv
              obtain ⟨hv_fn, -⟩ := List.mem_filter.mp hv'
              obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hv_fn
              exact apply_mem_codomain
                ((mem_tuples hx (zfNat_mem_omega e.1)).mp (hs e he).2) (index_mem i)
            have hov_ne : ∀ v ∈ otherVerts, v ≠ y := fun v hv ↦ by
              obtain ⟨_, -, hv'⟩ := List.mem_flatMap.mp hv
              exact of_decide_eq_true (List.mem_filter.mp hv').2
            let m := otherVerts.length
            obtain ⟨z, hzt, hz_app⟩ := exists_tuple_of_list hx otherVerts hov_X
            have hov_idx : ∀ v ∈ otherVerts, ∃ idx : Fin m, apply z (zfNat idx.val) = v :=
              fun v hv ↦ by
                obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem hv
                exact ⟨⟨i, hi⟩, hz_app ⟨i, hi⟩⟩
            let ay := snocTuple r a y
            have hay : ay ∈ tuples V X (zfNat (r + 1)) := snocTuple_mem_tuples hx ha hyX
            -- Build coordinate map `φ_e : Fin (r + e.1) → Fin (r + 1 + m)` for every `e ∈ s`.
            have hmk_φ : ∀ e ∈ s, ∃ φ : Fin (r + e.1) → Fin (r + 1 + m),
                (∀ p : Fin r, (φ ⟨p.val, by omega⟩).val = p.val) ∧
                (∀ i : Fin e.1,
                  (apply e.2.2 (zfNat i.val) = y → (φ ⟨r + i.val, by omega⟩).val = r) ∧
                  (apply e.2.2 (zfNat i.val) ≠ y →
                    ∃ idx : Fin m, (φ ⟨r + i.val, by omega⟩).val = r + 1 + idx.val ∧
                      apply z (zfNat idx.val) = apply e.2.2 (zfNat i.val))) := by
              intro e he
              have hv_in : ∀ i : Fin e.1, apply e.2.2 (zfNat i.val) ≠ y →
                  apply e.2.2 (zfNat i.val) ∈ otherVerts := fun i hne ↦
                List.mem_flatMap.mpr ⟨e, he, List.mem_filter.mpr
                  ⟨List.mem_ofFn.mpr ⟨i, rfl⟩, decide_eq_true hne⟩⟩
              let φ : Fin (r + e.1) → Fin (r + 1 + m) := fun s' ↦
                if h1 : s'.val < r then ⟨s'.val, by omega⟩
                else if h2 : apply e.2.2 (zfNat (s'.val - r)) = y then ⟨r, by omega⟩
                else
                  let idx := (hov_idx _ (hv_in ⟨s'.val - r, by omega⟩ h2)).choose
                  ⟨r + 1 + idx.val, by omega⟩
              refine ⟨φ, fun p ↦ by dsimp only [φ]; rw [dite_eq_left p.isLt], fun i ↦ ?_⟩
              have hsub : r + i.val - r = i.val := by omega
              constructor
              · intro heq
                dsimp only [φ]; rw [dite_eq_right (by omega : ¬ r + i.val < r)]
                simp only [hsub, heq, ↓reduceDIte]
              · intro hne
                refine ⟨(hov_idx _ (hv_in i hne)).choose, ?_,
                  (hov_idx _ (hv_in i hne)).choose_spec⟩
                dsimp only [φ]; rw [dite_eq_right (by omega : ¬ r + i.val < r)]
                simp only [hsub, hne, ↓reduceDIte]
            -- Build `lits` for `preservePosSet`.
            have hφ_spec : ∀ (e : Σ _ : ℕ, ZFSet.{u} × ZFSet.{u}) (he : e ∈ s),
                let φ := (hmk_φ e he).choose
                (∀ p : Fin r, (φ ⟨p.val, by omega⟩).val = p.val) ∧
                (∀ i : Fin e.1,
                  (apply e.2.2 (zfNat i.val) = y → (φ ⟨r + i.val, by omega⟩).val = r) ∧
                  (apply e.2.2 (zfNat i.val) ≠ y →
                    ∃ idx : Fin m, (φ ⟨r + i.val, by omega⟩).val = r + 1 + idx.val ∧
                      apply z (zfNat idx.val) = apply e.2.2 (zfNat i.val))) :=
              fun e he ↦ (hmk_φ e he).choose_spec
            let litOf (e : Σ _ : ℕ, ZFSet.{u} × ZFSet.{u}) :
                Option (Σ m' : ℕ, Bool × ZFSet.{u} × (Fin (r + m') → Fin (r + 1 + m))) :=
              if he : e ∈ s then
                let φ := (hmk_φ e he).choose
                if hc : ZFSet.pair (zfNat e.1) e.2.1 ∈ 𝒞 then
                  some ⟨e.1, false, e.2.1, φ⟩
                else
                  let hn := (ZFSet.mem_union.mp (hs e he).1).resolve_left hc
                  let A := (ZFSet.mem_sep.mp hn).2.choose
                  let b := decide (concatTuple r e.1 a e.2.2 ∉ apply Φfn A)
                  some ⟨e.1, b, A, φ⟩
              else none
            let lits := s.filterMap litOf
            have hlits_mem : ∀ l ∈ lits, ZFSet.pair (zfNat l.1) l.2.2.1 ∈ 𝒞𝒜 := fun l hl ↦ by
              obtain ⟨e, he, hfm⟩ := List.mem_filterMap.mp hl
              dsimp only [litOf] at hfm
              rw [dite_eq_left he] at hfm
              by_cases hc : ZFSet.pair (zfNat e.1) e.2.1 ∈ 𝒞
              · rw [dite_eq_left hc] at hfm; simp only [Option.some.injEq] at hfm; subst hfm
                exact ZFSet.mem_union.mpr (.inl hc)
              · rw [dite_eq_right hc] at hfm; simp only [Option.some.injEq] at hfm; subst hfm
                let hn := (ZFSet.mem_union.mp (hs e he).1).resolve_left hc
                obtain ⟨hA, hpe⟩ := (ZFSet.mem_sep.mp hn).2.choose_spec
                have h1' : e.1 = k := zfNat_injective (ZFSet.pair_inj.mp hpe).1
                exact ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr
                  ⟨by rw [h1']; exact ZFSet.mem_singleton.mpr rfl, hA⟩))
            -- Build the 4 parts of `s_aux` for `hCDk_fip` at `ay`.
            let s_out : List (Σ _ : ℕ, ZFSet.{u} × ZFSet.{u}) :=
              List.ofFn fun i : Fin r ↦ ⟨0, avoidOuterSet V X r i, ∅⟩
            let s_inn : List (Σ _ : ℕ, ZFSet.{u} × ZFSet.{u}) :=
              otherVerts.map fun v ↦ ⟨1, avoidInnerSet V X r, zfFinSeq 1 fun _ ↦ v⟩
            let s_pres : List (Σ _ : ℕ, ZFSet.{u} × ZFSet.{u}) :=
              [⟨m, preservePosSet alg r m lits, z⟩]
            have hstep_mk : ∀ e (he : e ∈ s),
                ZFSet.pair (zfNat e.1) e.2.1 ∉ 𝒞 →
                (∃ i : Fin e.1, apply e.2.2 (zfNat i.val) = y) →
                ∃ e_aux : Σ _ : ℕ, ZFSet.{u} × ZFSet.{u},
                  ZFSet.pair (zfNat e_aux.1) e_aux.2.1 ∈ 𝒞D_k ∧
                  e_aux.2.2 ∈ tuples V X (zfNat e_aux.1) ∧
                  ∀ d ∈ D,
                    concatTuple (r + 1 + e_aux.1) 1 (concatTuple (r + 1) e_aux.1 ay e_aux.2.2)
                      (zfFinSeq 1 fun _ ↦ d) ∈ e_aux.2.1 →
                    ∀ (hnc' : ZFSet.pair (zfNat e.1) e.2.1 ∉ 𝒞),
                    let hn := (ZFSet.mem_union.mp (hs e he).1).resolve_left hnc'
                    let A := (ZFSet.mem_sep.mp hn).2.choose
                    (concatTuple r e.1 a (replaceVertTuple e.1 e.2.2 y d) ∈ apply Φfn A ↔
                     concatTuple r e.1 a e.2.2 ∈ apply Φfn A) := by
              intro e he hnc ⟨i₀, hi₀⟩
              let hn := (ZFSet.mem_union.mp (hs e he).1).resolve_left hnc
              let A := (ZFSet.mem_sep.mp hn).2.choose
              have ⟨hA, hpe⟩ := (ZFSet.mem_sep.mp hn).2.choose_spec
              obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hpe
              have h1' : e.1 = k := zfNat_injective h1
              have he2 : e.2.2 ∈ tuples V X (zfNat e.1) := (hs e he).2
              cases e with | mk ek ep =>
              dsimp only at h1' h2 hi₀ he2; subst h1'
              have hcat := concatTuple_mem_tuples hx ha he2
              obtain ⟨j, hj, π, hct⟩ := exists_canonPat hx hreals D hcat
              obtain ⟨-, hm, htie⟩ := ZFSet.mem_sep.mp hct
              have hi₀_fresh : ∃ q₀ : Fin j, π.sym i₀ = PatSym.fresh q₀ := by
                cases hs₀ : π.sym i₀ with
                | const c =>
                  have hv := hm.1 i₀; rw [hs₀] at hv; dsimp only at hv
                  rw [apply_concatTuple_ge i₀, hi₀] at hv
                  exact (hy_nD (hv ▸ π.const_mem i₀ c hs₀)).elim
                | outer p =>
                  have hv := hm.1 i₀; rw [hs₀] at hv; dsimp only at hv
                  rw [apply_concatTuple_ge i₀, apply_concatTuple_lt p, hi₀] at hv
                  exact (hy_na p hv).elim
                | fresh q₀ => exact ⟨q₀, rfl⟩
              obtain ⟨q₀, hq₀⟩ := hi₀_fresh
              have hj_pos : 0 < j := lt_of_le_of_lt (Nat.zero_le _) q₀.isLt
              obtain ⟨j', rfl⟩ : ∃ j', j = j' + 1 := ⟨j - 1, by omega⟩
              have hfw_q₀ : apply (concatTuple r k a ep.2)
                  (zfNat (r + (π.freshWitness q₀).val)) = y := by
                have := hm.1 i₀; rw [hq₀] at this; dsimp only at this
                rw [apply_concatTuple_ge i₀, hi₀] at this; exact this.symm
              have hq₀_last : q₀ = Fin.last j' := by
                apply Fin.ext; by_contra hne
                have hlt : q₀.val < j' := by have := q₀.isLt; change q₀.val ≠ j' at hne; omega
                have hlex : lexLt y (apply (concatTuple r k a ep.2)
                    (zfNat (r + (π.freshWitness (Fin.last j')).val))) := by
                  rw [← hfw_q₀]; exact hm.2.2.2 q₀ (Fin.last j') hlt
                have hlast_out : apply (concatTuple r k a ep.2)
                    (zfNat (r + (π.freshWitness (Fin.last j')).val)) ∈ outSet s := by
                  dsimp only [outSet]
                  refine (hmem_outSet isOut s _).mpr ⟨⟨k, ep⟩, he, hnc, ⟨?_, ?_⟩,
                    π.freshWitness (Fin.last j'), ?_⟩
                  · exact hm.2.1 (Fin.last j')
                  · intro p; have := hm.2.2.1 (Fin.last j') p; rwa [apply_concatTuple_lt p] at this
                  · exact (apply_concatTuple_ge _).symm
                have hre_y := hreals hyX
                rcases hy_max _ hlast_out with heq | hgt
                · exact lexLt_irrefl _ (heq ▸ hlex)
                · exact lexLt_irrefl _ (lexLt_trans hre_y hlex hgt)
              have hfw_last : apply (concatTuple r k a ep.2)
                  (zfNat (r + (π.freshWitness (Fin.last j')).val)) = y := hq₀_last ▸ hfw_q₀
              let z' := zfFinSeq j' fun q : Fin j' ↦
                apply (concatTuple r k a ep.2) (zfNat (r + (π.freshWitness ⟨q.val, by omega⟩).val))
              have hz't : z' ∈ tuples V X (zfNat j') :=
                (mem_tuples hx (zfNat_mem_omega j')).mpr (tuple_func fun q ↦
                  apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega (r + k))).mp hcat)
                    (index_mem ⟨r + (π.freshWitness ⟨q.val, by omega⟩).val,
                      by have := (π.freshWitness ⟨q.val, by omega⟩).isLt; omega⟩))
              let B := stepB V X D r k j' (Ψs j') A (encodePat π)
              let Φ := ZFSet.sep (fun t ↦
                reindexTuple (r + 1 + j') (r + j' + 1) (swapFromR r j') t ∈
                  apply (Ψs (j' + 1)) (ZFSet.pair A (encodePat π)))
                (tuples V X (zfNat (r + 1 + j')))
              refine ⟨⟨j', signedFiber V X (r + 1 + j') 1 B Φ, z'⟩,
                hmem_k j' (by change j' + 1 ≤ k at hj; omega) A hA (encodePat π)
                  (encodePat_mem hDm π),
                hz't, fun d hd hmem ↦ ?_⟩
              have hd1 : (zfFinSeq 1 fun _ ↦ d) ∈ tuples V X (zfNat 1) :=
                (mem_tuples hx (zfNat_mem_omega 1)).mpr (tuple_func fun _ ↦ hDX hd)
              have hayz := concatTuple_mem_tuples hx hay hz't
              rw [mem_signedFiber_concat hx hayz hd1] at hmem
              -- Identify LHS (`concatTuple (r + 1 + j') 1 ayz [d] ∈ B`) with `t' ∈ apply Φfn A`.
              obtain ⟨ht'T, hct', ht'_out, ht'_fw⟩ :=
                canonMatches_substLast hx hDX π hcat ⟨hm, htie⟩ hd
              have ht'_eq : substLastTuple π (concatTuple r k a ep.2) d =
                  concatTuple r k a (replaceVertTuple k ep.2 y d) := by
                have hrep := replaceVertTuple_mem hx he2 (hDX hd) (y := y)
                refine func_ext
                  ((mem_tuples hx (zfNat_mem_omega _)).mp ht'T)
                  ((mem_tuples hx (zfNat_mem_omega _)).mp (concatTuple_mem_tuples hx ha hrep))
                  fun idx hidx ↦ ?_
                obtain ⟨s', rfl⟩ := index_cases hidx
                by_cases h1 : s'.val < r
                · rw [ht'_out ⟨s'.val, h1⟩, apply_concatTuple_lt ⟨s'.val, h1⟩,
                    apply_concatTuple_lt ⟨s'.val, h1⟩]
                · have hsub : r + (s'.val - r) = s'.val := by omega
                  let i : Fin k := ⟨s'.val - r, by omega⟩
                  have hs_eq : (zfNat s'.val : ZFSet.{u}) = zfNat (r + i.val) :=
                    congrArg zfNat hsub.symm
                  rw [hs_eq, apply_concatTuple_ge i, apply_replaceVertTuple i]
                  dsimp only [substLastTuple]
                  rw [tuple_apply _ ⟨r + i.val, by omega⟩,
                    dite_eq_right (by omega : ¬ r + i.val < r)]
                  have hsub' : (⟨r + i.val - r, by omega⟩ : Fin k) = i := Fin.ext (by dsimp; omega)
                  rw [hsub']
                  cases hsi : π.sym i with
                  | const c =>
                    have hne : apply ep.2 (zfNat i.val) ≠ y := fun heq ↦ by
                      have hv := hm.1 i; rw [hsi] at hv; dsimp only at hv
                      rw [apply_concatTuple_ge i, heq] at hv
                      exact hy_nD (hv ▸ π.const_mem i c hsi)
                    rw [ite_eq_right hne, apply_concatTuple_ge i]
                  | outer p =>
                    have hne : apply ep.2 (zfNat i.val) ≠ y := fun heq ↦ by
                      have hv := hm.1 i; rw [hsi] at hv; dsimp only at hv
                      rw [apply_concatTuple_ge i, apply_concatTuple_lt p, heq] at hv
                      exact hy_na p hv
                    rw [ite_eq_right hne, apply_concatTuple_ge i]
                  | fresh q =>
                    dsimp only
                    by_cases hqj : q.val = j'
                    · have heq : apply ep.2 (zfNat i.val) = y := by
                        have hv := hm.1 i; rw [hsi] at hv; dsimp only at hv
                        rw [apply_concatTuple_ge i] at hv
                        have hqeq : q = Fin.last j' := Fin.ext hqj
                        rw [hqeq] at hv; exact hv.trans hfw_last
                      rw [ite_eq_left hqj, ite_eq_left heq]
                    · have hne : apply ep.2 (zfNat i.val) ≠ y := fun heq ↦ by
                        have hv := hm.1 i; rw [hsi] at hv; dsimp only at hv
                        rw [apply_concatTuple_ge i, heq] at hv
                        have hqlt : q.val < j' :=
                          Nat.lt_of_le_of_ne (Nat.lt_succ_iff.mp q.isLt) hqj
                        have hlex := hm.2.2.2 q (Fin.last j') hqlt
                        rw [← hv, hfw_last] at hlex; exact lexLt_irrefl _ hlex
                      rw [ite_eq_right hqj, ite_eq_right hne, apply_concatTuple_ge i]
              have hB_iff : concatTuple (r + 1 + j') 1 (concatTuple (r + 1) j' ay z')
                  (zfFinSeq 1 fun _ ↦ d) ∈ B ↔
                  concatTuple r k a (replaceVertTuple k ep.2 y d) ∈ apply Φfn A := by
                have hct_all := concatTuple_mem_tuples hx hayz hd1
                have hdrop_eq : reindexTuple (r + 1 + j' + 1) (r + j') (dropYAndD r j')
                    (concatTuple (r + 1 + j') 1 (concatTuple (r + 1) j' ay z')
                      (zfFinSeq 1 fun _ ↦ d)) =
                    reindexTuple (r + k) (r + j') (freshMap (π.substLast hd))
                      (substLastTuple π (concatTuple r k a ep.2) d) :=
                  func_ext
                    ((mem_tuples hx (zfNat_mem_omega _)).mp (reindexTuple_mem_tuples hx _ hct_all))
                    ((mem_tuples hx (zfNat_mem_omega _)).mp (reindexTuple_mem_tuples hx _ ht'T))
                    fun idx hidx ↦ by
                      obtain ⟨s', rfl⟩ := index_cases hidx
                      rw [apply_reindexTuple _ _ s', apply_reindexTuple _ _ s']
                      dsimp only [dropYAndD, freshMap]
                      by_cases h1 : s'.val < r
                      · rw [ite_eq_left h1, dite_eq_left h1,
                          apply_concatTuple_lt ⟨s'.val, by omega⟩,
                          apply_concatTuple_lt ⟨s'.val, by omega⟩,
                          apply_snocTuple_lt hx ha hyX (index_mem ⟨s'.val, h1⟩),
                          ht'_out ⟨s'.val, h1⟩, apply_concatTuple_lt ⟨s'.val, h1⟩]
                      · rw [ite_eq_right h1, dite_eq_right h1,
                          apply_concatTuple_lt ⟨s'.val + 1, by omega⟩,
                          show (zfNat (s'.val + 1) : ZFSet.{u}) =
                            zfNat (r + 1 + (s'.val - r)) by congr 1; omega,
                          apply_concatTuple_ge ⟨s'.val - r, by omega⟩]
                        dsimp only [z']; rw [tuple_apply _ ⟨s'.val - r, by omega⟩,
                          ← ht'_fw ⟨s'.val - r, by omega⟩]
                have hlast_eq : apply (concatTuple (r + 1 + j') 1
                    (concatTuple (r + 1) j' ay z') (zfFinSeq 1 fun _ ↦ d))
                    (zfNat (r + 1 + j')) = d := by
                  change apply (concatTuple (r + 1 + j') 1 _ _) (zfNat (r + 1 + j' + 0)) = d
                  rw [apply_concatTuple_ge ⟨0, Nat.zero_lt_one⟩, tuple_apply _ ⟨0, Nat.zero_lt_one⟩]
                change _ ∈ stepB V X D r k j' (Ψs j') A (encodePat π) ↔ _
                simp only [stepB, ZFSet.mem_sep, hct_all, true_and, hlast_eq, hd, hdrop_eq,
                  substLastCode_eq_encodePat hDm π hd]
                rw [hΦfn_app A hA, show fullPhi A = ZFSet.sep (fun t ↦ ∃ i : ℕ, i ≤ k ∧
                  t ∈ assembleSlice V X D r k i (Ψs i) A) (tuples V X (zfNat (r + k))) from rfl,
                  ZFSet.mem_sep, ← ht'_eq, and_iff_right ht'T,
                  mem_assemblePhi_of_canon hx hreals hDm (by change j' + 1 ≤ k at hj; omega) Ψs
                    (fun i hi ↦ isFunction_of_isFunc (hΨs i hi).2) (π.substLast hd)
                    (ZFSet.mem_sep.mpr ⟨ht'T, hct'⟩)]
              have hΦ_iff : concatTuple (r + 1) j' ay z' ∈ Φ ↔
                  concatTuple r k a ep.2 ∈ apply Φfn A := by
                have hswap_eq : reindexTuple (r + 1 + j') (r + j' + 1) (swapFromR r j')
                    (concatTuple (r + 1) j' ay z') =
                    reindexTuple (r + k) (r + (j' + 1)) (freshMap π) (concatTuple r k a ep.2) :=
                  func_ext
                    ((mem_tuples hx (zfNat_mem_omega _)).mp (reindexTuple_mem_tuples hx _ hayz))
                    ((mem_tuples hx (zfNat_mem_omega _)).mp (reindexTuple_mem_tuples hx _ hcat))
                    fun idx hidx ↦ by
                      obtain ⟨s', rfl⟩ := index_cases hidx
                      rw [apply_reindexTuple (swapFromR r j') _ s',
                        apply_reindexTuple (freshMap π) _ ⟨s'.val, by omega⟩]
                      dsimp only [swapFromR, freshMap]
                      by_cases h1 : s'.val < r
                      · rw [dite_eq_left h1, dite_eq_left h1,
                          apply_concatTuple_lt ⟨s'.val, by omega⟩,
                          apply_snocTuple_lt hx ha hyX (index_mem ⟨s'.val, h1⟩),
                          apply_concatTuple_lt ⟨s'.val, h1⟩]
                      · rw [dite_eq_right h1, dite_eq_right h1]
                        by_cases h2 : s'.val < r + j'
                        · rw [dite_eq_left h2,
                            show (zfNat (s'.val + 1) : ZFSet.{u}) =
                              zfNat (r + 1 + (s'.val - r)) by congr 1; omega,
                            apply_concatTuple_ge ⟨s'.val - r, by omega⟩]
                          dsimp only [z']; rw [tuple_apply _ ⟨s'.val - r, by omega⟩]
                        · rw [dite_eq_right h2, apply_concatTuple_lt ⟨r, Nat.lt_succ_self r⟩,
                            apply_snocTuple_last hx ha hyX]
                          have hlast : s'.val - r = j' := by omega
                          have hfw' : (π.freshWitness ⟨s'.val - r, by omega⟩).val =
                              (π.freshWitness (Fin.last j')).val :=
                            congrArg (fun x ↦ (π.freshWitness x).val) (Fin.ext hlast)
                          rw [show (⟨r + (π.freshWitness ⟨s'.val - r, by omega⟩).val,
                              by have := (π.freshWitness ⟨s'.val - r, by omega⟩).isLt; omega⟩ :
                              Fin (r + k)).val = r + (π.freshWitness (Fin.last j')).val
                              by dsimp; rw [hfw'], hfw_last]
                simp only [Φ, ZFSet.mem_sep, hayz, true_and, hswap_eq]
                rw [hΦfn_app A hA, show fullPhi A = ZFSet.sep (fun t ↦ ∃ i : ℕ, i ≤ k ∧
                  t ∈ assembleSlice V X D r k i (Ψs i) A) (tuples V X (zfNat (r + k))) from rfl,
                  ZFSet.mem_sep, and_iff_right hcat,
                  mem_assemblePhi_of_canon hx hreals hDm hj Ψs
                    (fun i hi ↦ isFunction_of_isFunc (hΨs i hi).2) π hct]
              rw [hB_iff, hΦ_iff] at hmem
              intro _; exact hmem.symm
            -- Assemble `s_aux` and obtain `d ∈ D` from `hCDk_fip`.
            let s_step : List (Σ _ : ℕ, ZFSet.{u} × ZFSet.{u}) :=
              s.filterMap fun e ↦
                if h : e ∈ s ∧ ZFSet.pair (zfNat e.1) e.2.1 ∉ 𝒞 ∧
                    ∃ i : Fin e.1, apply e.2.2 (zfNat i.val) = y
                then some (hstep_mk e h.1 h.2.1 h.2.2).choose
                else none
            let s_aux := s_out ++ s_inn ++ s_pres ++ s_step
            have hs_aux : ∀ e_aux ∈ s_aux,
                ZFSet.pair (zfNat e_aux.1) e_aux.2.1 ∈ 𝒞D_k ∧
                e_aux.2.2 ∈ tuples V X (zfNat e_aux.1) := fun e_aux he_aux ↦ by
              simp only [s_aux, List.mem_append] at he_aux
              rcases he_aux with ((ho | hi) | hp) | hst
              · obtain ⟨i, rfl⟩ := List.mem_ofFn.mp ho
                exact ⟨hCDk_sub (hCD_out i), h0t⟩
              · obtain ⟨v, hv, rfl⟩ := List.mem_map.mp hi
                exact ⟨hCDk_sub hCD_inn,
                  (mem_tuples hx (zfNat_mem_omega 1)).mpr (tuple_func fun _ ↦ hov_X v hv)⟩
              · simp only [s_pres, List.mem_singleton] at hp; subst hp
                exact ⟨hCDk_sub (hCD_pres m lits hlits_mem), hzt⟩
              · obtain ⟨e, -, hfm⟩ := List.mem_filterMap.mp hst
                by_cases h : e ∈ s ∧ ZFSet.pair (zfNat e.1) e.2.1 ∉ 𝒞 ∧
                    ∃ i : Fin e.1, apply e.2.2 (zfNat i.val) = y
                · rw [dite_eq_left h] at hfm; simp only [Option.some.injEq] at hfm; subst hfm
                  exact ⟨(hstep_mk e h.1 h.2.1 h.2.2).choose_spec.1,
                    (hstep_mk e h.1 h.2.1 h.2.2).choose_spec.2.1⟩
                · rw [dite_eq_right h] at hfm; exact nomatch hfm
            obtain ⟨d, hdD, hd_in⟩ := hCDk_fip.2 s_aux hs_aux ay hay
            -- Replace `y` by `d` in all tuples of `s` and apply IH on `n`.
            let s' : List (Σ _ : ℕ, ZFSet.{u} × ZFSet.{u}) :=
              s.map fun e ↦ ⟨e.1, e.2.1, replaceVertTuple e.1 e.2.2 y d⟩
            have hs' : ∀ e' ∈ s',
                ZFSet.pair (zfNat e'.1) e'.2.1 ∈ 𝒞' ∧ e'.2.2 ∈ tuples V X (zfNat e'.1) :=
              fun e' he' ↦ by
                obtain ⟨e, he, rfl⟩ := List.mem_map.mp he'
                exact ⟨(hs e he).1, replaceVertTuple_mem hx (hs e he).2 (hDX hdD)⟩
            have hout_sub : outSet s' ⊆ (outSet s).erase y := fun v hv ↦ by
              obtain ⟨e', he', hnc, ho, i, hvi⟩ := (hmem_outSet isOut s' v).mp hv
              obtain ⟨e, he, rfl⟩ := List.mem_map.mp he'
              dsimp only at hvi; rw [apply_replaceVertTuple i] at hvi
              by_cases hiy : apply e.2.2 (zfNat i.val) = y
              · rw [ite_eq_left hiy] at hvi; exact (ho.1 (hvi ▸ hdD)).elim
              · rw [ite_eq_right hiy] at hvi
                exact Finset.mem_erase.mpr ⟨hvi ▸ hiy,
                  (hmem_outSet isOut s v).mpr ⟨e, he, hnc, ho, i, hvi⟩⟩
            have hcard' : (outSet s').card ≤ n := by
              have hlt : (outSet s').card < (outSet s).card :=
                lt_of_le_of_lt (Finset.card_le_card hout_sub)
                  (Finset.card_erase_lt_of_mem hy_mem)
              omega
            have hpos' := ihn s' hs' hcard'
            -- Use `preservePosSet` at `(ay, z, d)` to transfer positivity from `s'` back to `s`.
            have hpres_mem : concatTuple (r + 1 + m) 1 (concatTuple (r + 1) m ay z)
                (zfFinSeq 1 fun _ ↦ d) ∈ preservePosSet alg r m lits := by
              have h := (ZFSet.mem_sep.mp hd_in).2 ⟨m, preservePosSet alg r m lits, z⟩
                (by simp [s_aux, s_pres])
              have htail_d : (zfFinSeq 1 fun i : Fin 1 ↦ apply (snocTuple (r + 1) ay d)
                  (zfNat (r + 1 + i.val))) = zfFinSeq 1 fun _ ↦ d :=
                congrArg (zfFinSeq 1) (funext fun i ↦ by
                  have hi0 : i.val = 0 := by omega
                  rw [hi0, Nat.add_zero, apply_snocTuple_last hx hay (hDX hdD)])
              dsimp only at h
              rwa [htail_d] at h
            have hcond_act : (∀ i : Fin r, apply (concatTuple (r + 1 + m) 1
                (concatTuple (r + 1) m ay z) (zfFinSeq 1 fun _ ↦ d)) (zfNat r) ≠
                  apply (concatTuple (r + 1 + m) 1
                (concatTuple (r + 1) m ay z) (zfFinSeq 1 fun _ ↦ d)) (zfNat i.val)) ∧
              (∀ j : Fin m, apply (concatTuple (r + 1 + m) 1
                (concatTuple (r + 1) m ay z) (zfFinSeq 1 fun _ ↦ d)) (zfNat r) ≠
                  apply (concatTuple (r + 1 + m) 1
                (concatTuple (r + 1) m ay z) (zfFinSeq 1 fun _ ↦ d)) (zfNat (r + 1 + j.val))) :=
              ⟨fun i ↦ by
                rw [apply_concatTuple_lt ⟨r, by omega⟩,
                  apply_concatTuple_lt ⟨r, Nat.lt_succ_self r⟩,
                  apply_snocTuple_last hx ha hyX,
                  apply_concatTuple_lt ⟨i.val, by omega⟩, apply_concatTuple_lt ⟨i.val, by omega⟩,
                  apply_snocTuple_lt hx ha hyX (index_mem i)]
                exact hy_na i,
               fun j ↦ by
                rw [apply_concatTuple_lt ⟨r, by omega⟩,
                  apply_concatTuple_lt ⟨r, Nat.lt_succ_self r⟩,
                  apply_snocTuple_last hx ha hyX,
                  apply_concatTuple_lt ⟨r + 1 + j.val, by omega⟩,
                  apply_concatTuple_ge j]
                exact (hov_ne _ (by
                  have := hz_app j; rw [this]; exact List.getElem_mem j.isLt)).symm⟩
            have hpos_iff := by
              unfold preservePosSet at hpres_mem
              dsimp only at hpres_mem
              exact (ZFSet.mem_sep.mp hpres_mem).2 hcond_act
            -- Show `s'` evaluates identically to `replaceYWithD` and `s` to `dropLastD`.
            have hΦ_pres : ∀ e (he : e ∈ s) (hnc : ZFSet.pair (zfNat e.1) e.2.1 ∉ 𝒞),
                let hn := (ZFSet.mem_union.mp (hs e he).1).resolve_left hnc
                let A := (ZFSet.mem_sep.mp hn).2.choose
                concatTuple r e.1 a (replaceVertTuple e.1 e.2.2 y d) ∈ apply Φfn A ↔
                concatTuple r e.1 a e.2.2 ∈ apply Φfn A := by
              intro e he hnc
              by_cases hex : ∃ i : Fin e.1, apply e.2.2 (zfNat i.val) = y
              · have he_in : (hstep_mk e he hnc hex).choose ∈ s_aux :=
                  List.mem_append_right _ (List.mem_filterMap.mpr
                    ⟨e, he, by rw [dite_eq_left ⟨he, hnc, hex⟩]⟩)
                have hraw := (ZFSet.mem_sep.mp hd_in).2 (hstep_mk e he hnc hex).choose he_in
                have htail_d : (zfFinSeq 1 fun i : Fin 1 ↦
                    apply (snocTuple (r + 1) ay d) (zfNat (r + 1 + i.val))) =
                    zfFinSeq 1 fun _ ↦ d :=
                  congrArg (zfFinSeq 1) (funext fun i ↦ by
                    have hi0 : i.val = 0 := by omega
                    rw [hi0, Nat.add_zero, apply_snocTuple_last hx hay (hDX hdD)])
                rw [htail_d] at hraw
                exact (hstep_mk e he hnc hex).choose_spec.2.2 d hdD hraw hnc
              · push Not at hex
                have heq : replaceVertTuple e.1 e.2.2 y d = e.2.2 :=
                  func_ext
                    ((mem_tuples hx (zfNat_mem_omega _)).mp
                      (replaceVertTuple_mem hx (hs e he).2 (hDX hdD)))
                    ((mem_tuples hx (zfNat_mem_omega _)).mp (hs e he).2)
                    fun idx hidx ↦ by
                      obtain ⟨i, rfl⟩ := index_cases hidx
                      rw [apply_replaceVertTuple i, ite_eq_right (hex i)]
                rw [heq]
            -- Transfer positivity via `alg.pos_reindex` + `alg.pos_congr`.
            let takeR : Fin r → Fin (r + 1 + m) := fun p ↦ ⟨p.val, by omega⟩
            let fExt : ∀ (m' : ℕ), (Fin (r + m') → Fin (r + 1 + m)) →
                Fin (r + m' + ext) → Fin (r + 1 + m + ext) := fun m' φ i ↦
              if h : i.val < r + m' then
                ⟨(φ ⟨i.val, h⟩).val, by have := (φ ⟨i.val, h⟩).isLt; omega⟩
              else ⟨r + 1 + m + (i.val - (r + m')), by omega⟩
            have hdrop_tuple : reindexTuple (r + 1 + m + 1) (r + 1 + m) (dropLastD r m)
                (concatTuple (r + 1 + m) 1 (concatTuple (r + 1) m ay z) (zfFinSeq 1 fun _ ↦ d)) =
                concatTuple (r + 1) m ay z :=
              func_ext
                ((mem_tuples hx (zfNat_mem_omega _)).mp (reindexTuple_mem_tuples hx _
                  (concatTuple_mem_tuples hx (concatTuple_mem_tuples hx hay hzt)
                    ((mem_tuples hx (zfNat_mem_omega 1)).mpr (tuple_func fun _ ↦ hDX hdD)))))
                ((mem_tuples hx (zfNat_mem_omega _)).mp (concatTuple_mem_tuples hx hay hzt))
                fun idx hidx ↦ by
                  obtain ⟨s', rfl⟩ := index_cases hidx
                  rw [apply_reindexTuple _ _ s']
                  exact apply_concatTuple_lt s'
            have had_tuple : reindexTuple (r + 1 + m + 1) (r + 1 + m) (replaceYWithD r m)
                (concatTuple (r + 1 + m) 1 (concatTuple (r + 1) m ay z) (zfFinSeq 1 fun _ ↦ d)) =
                concatTuple (r + 1) m (snocTuple r a d) z := by
              have hsn_d := snocTuple_mem_tuples hx ha (hDX hdD)
              refine func_ext
                ((mem_tuples hx (zfNat_mem_omega _)).mp (reindexTuple_mem_tuples hx _
                  (concatTuple_mem_tuples hx (concatTuple_mem_tuples hx hay hzt)
                    ((mem_tuples hx (zfNat_mem_omega 1)).mpr (tuple_func fun _ ↦ hDX hdD)))))
                ((mem_tuples hx (zfNat_mem_omega _)).mp (concatTuple_mem_tuples hx hsn_d hzt))
                fun idx hidx ↦ by
                  obtain ⟨s', rfl⟩ := index_cases hidx
                  rw [apply_reindexTuple _ _ s']; dsimp only [replaceYWithD]
                  by_cases h1 : s'.val = r
                  · rw [dite_eq_left h1]
                    change apply (concatTuple (r + 1 + m) 1 _ _) (zfNat (r + 1 + m + 0)) = _
                    rw [apply_concatTuple_ge ⟨0, Nat.zero_lt_one⟩,
                      tuple_apply _ ⟨0, Nat.zero_lt_one⟩,
                      h1, apply_concatTuple_lt ⟨r, Nat.lt_succ_self r⟩,
                      apply_snocTuple_last hx ha (hDX hdD)]
                  · rw [dite_eq_right h1, apply_concatTuple_lt s']
                    by_cases h2 : s'.val < r
                    · rw [apply_concatTuple_lt ⟨s'.val, by omega⟩,
                        apply_concatTuple_lt ⟨s'.val, by omega⟩,
                        apply_snocTuple_lt hx ha hyX (index_mem ⟨s'.val, h2⟩),
                        apply_snocTuple_lt hx ha (hDX hdD) (index_mem ⟨s'.val, h2⟩)]
                    · rw [show (zfNat s'.val : ZFSet.{u}) = zfNat (r + 1 + (s'.val - (r + 1))) by
                          congr 1; omega,
                        apply_concatTuple_ge ⟨s'.val - (r + 1), by omega⟩,
                        apply_concatTuple_ge ⟨s'.val - (r + 1), by omega⟩]
            have hayz_t := concatTuple_mem_tuples hx hay hzt
            have hadz_t := concatTuple_mem_tuples hx (snocTuple_mem_tuples hx ha (hDX hdD)) hzt
            have hre_a_y : reindexTuple (r + 1 + m) r takeR (concatTuple (r + 1) m ay z) = a :=
              func_ext
                ((mem_tuples hx (zfNat_mem_omega _)).mp (reindexTuple_mem_tuples hx _ hayz_t))
                ((mem_tuples hx (zfNat_mem_omega _)).mp ha) fun idx hidx ↦ by
                  obtain ⟨p, rfl⟩ := index_cases hidx
                  rw [apply_reindexTuple _ _ p]; dsimp only [takeR]
                  rw [apply_concatTuple_lt ⟨p.val, by omega⟩,
                    apply_snocTuple_lt hx ha hyX (index_mem p)]
            have hre_a_d : reindexTuple (r + 1 + m) r takeR
                (concatTuple (r + 1) m (snocTuple r a d) z) = a :=
              func_ext
                ((mem_tuples hx (zfNat_mem_omega _)).mp (reindexTuple_mem_tuples hx _ hadz_t))
                ((mem_tuples hx (zfNat_mem_omega _)).mp ha) fun idx hidx ↦ by
                  obtain ⟨p, rfl⟩ := index_cases hidx
                  rw [apply_reindexTuple _ _ p]; dsimp only [takeR]
                  rw [apply_concatTuple_lt ⟨p.val, by omega⟩,
                    apply_snocTuple_lt hx ha (hDX hdD) (index_mem p)]
            have hpos_drop : alg.pos (r + 1 + m) (evalLits V X r ext (r + 1 + m) lits)
                (reindexTuple (r + 1 + m + 1) (r + 1 + m) (dropLastD r m)
                  (concatTuple (r + 1 + m) 1 (concatTuple (r + 1) m ay z)
                    (zfFinSeq 1 fun _ ↦ d))) ↔
                alg.pos r (ZFSet.sep (fun t ↦ ∀ e ∈ s,
                  concatTuple (r + e.1) ext (concatTuple r e.1 a e.2.2)
                    (zfFinSeq ext fun i ↦ apply t (zfNat (r + i.val))) ∈ e.2.1)
                  (tuples V X (zfNat (r + ext)))) a := by
              rw [hdrop_tuple]
              have hre := alg.pos_reindex takeR (ZFSet.sep (fun t ↦ ∀ e ∈ s,
                concatTuple (r + e.1) ext (concatTuple r e.1 a e.2.2)
                  (zfFinSeq ext fun i ↦ apply t (zfNat (r + i.val))) ∈ e.2.1)
                (tuples V X (zfNat (r + ext)))) (concatTuple (r + 1) m ay z) hayz_t
              rw [hre_a_y] at hre
              refine (alg.pos_congr (r + 1 + m) _ _ _ hayz_t fun tail htail ↦ ?_).trans hre.symm
              have hct_all := concatTuple_mem_tuples hx hayz_t htail
              simp only [ZFSet.mem_sep, evalLits]
              have htail_re : (zfFinSeq ext fun i : Fin ext ↦
                  apply (reindexTuple (r + 1 + m + ext) (r + ext)
                    (fun i : Fin (r + ext) ↦
                      if h : i.val < r then ⟨(takeR ⟨i.val, h⟩).val, by omega⟩
                      else ⟨r + 1 + m + (i.val - r), by omega⟩)
                    (concatTuple (r + 1 + m) ext (concatTuple (r + 1) m ay z) tail))
                    (zfNat (r + i.val))) = tail :=
                func_ext (tuple_func (A := X) fun i ↦ by
                    rw [apply_reindexTuple _ _ ⟨r + i.val, by omega⟩,
                      dite_eq_right (by omega : ¬ r + i.val < r),
                      show (zfNat (r + 1 + m + (r + i.val - r)) : ZFSet.{u}) =
                        zfNat (r + 1 + m + i.val) by congr 1; omega,
                      apply_concatTuple_ge i]
                    exact apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega ext)).mp htail)
                      (index_mem i))
                  ((mem_tuples hx (zfNat_mem_omega ext)).mp htail) fun idx hidx ↦ by
                    obtain ⟨i, rfl⟩ := index_cases hidx
                    rw [tuple_apply _ i, apply_reindexTuple _ _ ⟨r + i.val, by omega⟩,
                      dite_eq_right (by omega : ¬ r + i.val < r),
                      show (zfNat (r + 1 + m + (r + i.val - r)) : ZFSet.{u}) =
                        zfNat (r + 1 + m + i.val) by congr 1; omega,
                      apply_concatTuple_ge i]
              rw [htail_re]
              constructor
              · rintro ⟨-, hall⟩
                refine ⟨hct_all, reindexTuple_mem_tuples hx _ hct_all, fun e he ↦ ?_⟩
                have hlit_in : (litOf e).isSome := by
                  dsimp only [litOf]; rw [dite_eq_left he]; split_ifs <;> rfl
                obtain ⟨l, hl⟩ := Option.isSome_iff_exists.mp hlit_in
                have hlm := hall l (List.mem_filterMap.mpr ⟨e, he, hl⟩)
                dsimp only [litOf] at hl; rw [dite_eq_left he] at hl
                obtain ⟨hφa, hφu⟩ := hφ_spec e he
                have hre_e := reindex_for_req hx ha (hs e he).2 htail hayz_t (hmk_φ e he).choose
                  (fun p ↦ by rw [hφa p, apply_concatTuple_lt ⟨p.val, by omega⟩,
                    apply_snocTuple_lt hx ha hyX (index_mem p)])
                  (fun i ↦ by
                    by_cases heq : apply e.2.2 (zfNat i.val) = y
                    · rw [(hφu i).1 heq, heq, apply_concatTuple_lt ⟨r, Nat.lt_succ_self r⟩,
                        apply_snocTuple_last hx ha hyX]
                    · obtain ⟨idx, hidx, hzidx⟩ := (hφu i).2 heq
                      rw [hidx, apply_concatTuple_ge idx, hzidx])
                by_cases hc : ZFSet.pair (zfNat e.1) e.2.1 ∈ 𝒞
                · rw [dite_eq_left hc] at hl; simp only [Option.some.injEq] at hl; subst hl
                  simp only [Bool.false_eq_true, ↓reduceIte, liftLiteral, ZFSet.mem_sep] at hlm
                  exact (show reindexTuple (r + 1 + m + ext) (r + e.1 + ext) _
                      (concatTuple (r + 1 + m) ext (concatTuple (r + 1) m ay z) tail) = _ from
                      hre_e) ▸ hlm.2
                · rw [dite_eq_right hc] at hl; simp only [Option.some.injEq] at hl; subst hl
                  obtain ⟨-, hpe⟩ :=
                    (ZFSet.mem_sep.mp
                      ((ZFSet.mem_union.mp (hs e he).1).resolve_left hc)).2.choose_spec
                  have h1' : e.1 = k := zfNat_injective (ZFSet.pair_inj.mp hpe).1
                  have h2' := (ZFSet.pair_inj.mp hpe).2
                  let A₀ := (ZFSet.mem_sep.mp
                    ((ZFSet.mem_union.mp (hs e he).1).resolve_left hc)).2.choose
                  have hsf := mem_signedFiber_concat hx (R := A₀) (Φ := apply Φfn A₀)
                    (concatTuple_mem_tuples hx ha (hs e he).2) htail
                  have hsf_eq : signedFiber V X (r + k) ext A₀ (apply Φfn A₀) =
                      signedFiber V X (r + e.1) ext A₀ (apply Φfn A₀) :=
                    congrArg (fun n ↦ signedFiber V X (r + n) ext A₀ (apply Φfn A₀)) h1'.symm
                  rw [h2', hsf_eq, hsf]
                  have hre_e' : reindexTuple (r + 1 + m + ext) (r + e.1 + ext)
                      (extSubst (r + e.1) (r + 1 + m) ext (hmk_φ e he).choose)
                      (concatTuple (r + 1 + m) ext (concatTuple (r + 1) m ay z) tail) =
                      concatTuple (r + e.1) ext (concatTuple r e.1 a e.2.2) tail := hre_e
                  by_cases hΦ : concatTuple r e.1 a e.2.2 ∈ apply Φfn A₀
                  · have hdec : decide (concatTuple r e.1 a e.2.2 ∉ apply Φfn A₀) = false :=
                      decide_eq_false (not_not.mpr hΦ)
                    dsimp only at hlm; rw [hdec] at hlm
                    simp only [Bool.false_eq_true, ↓reduceIte, liftLiteral, ZFSet.mem_sep] at hlm
                    rw [hre_e'] at hlm; exact iff_of_true hΦ hlm.2
                  · have hdec : decide (concatTuple r e.1 a e.2.2 ∉ apply Φfn A₀) = true :=
                      decide_eq_true hΦ
                    dsimp only at hlm; rw [hdec] at hlm
                    simp only [↓reduceIte, neg, liftLiteral, ZFSet.mem_sep] at hlm
                    rw [hre_e'] at hlm; exact iff_of_false hΦ (fun hm ↦ hlm.2 ⟨hct_all, hm⟩)
              · rintro ⟨-, -, hall⟩
                refine ⟨hct_all, fun l hl ↦ ?_⟩
                obtain ⟨e, he, hl⟩ := List.mem_filterMap.mp hl
                have hme := hall e he
                dsimp only [litOf] at hl; rw [dite_eq_left he] at hl
                obtain ⟨hφa, hφu⟩ := hφ_spec e he
                have hre_e := reindex_for_req hx ha (hs e he).2 htail hayz_t (hmk_φ e he).choose
                  (fun p ↦ by rw [hφa p, apply_concatTuple_lt ⟨p.val, by omega⟩,
                    apply_snocTuple_lt hx ha hyX (index_mem p)])
                  (fun i ↦ by
                    by_cases heq : apply e.2.2 (zfNat i.val) = y
                    · rw [(hφu i).1 heq, heq, apply_concatTuple_lt ⟨r, Nat.lt_succ_self r⟩,
                        apply_snocTuple_last hx ha hyX]
                    · obtain ⟨idx, hidx, hzidx⟩ := (hφu i).2 heq
                      rw [hidx, apply_concatTuple_ge idx, hzidx])
                have hre_e' : reindexTuple (r + 1 + m + ext) (r + e.1 + ext) _
                    (concatTuple (r + 1 + m) ext (concatTuple (r + 1) m ay z) tail) =
                    concatTuple (r + e.1) ext (concatTuple r e.1 a e.2.2) tail := hre_e
                by_cases hc : ZFSet.pair (zfNat e.1) e.2.1 ∈ 𝒞
                · rw [dite_eq_left hc] at hl; simp only [Option.some.injEq] at hl; subst hl
                  simp only [Bool.false_eq_true, ↓reduceIte, liftLiteral, ZFSet.mem_sep]
                  exact ⟨hct_all, hre_e' ▸ hme⟩
                · rw [dite_eq_right hc] at hl; simp only [Option.some.injEq] at hl; subst hl
                  obtain ⟨-, hpe⟩ :=
                    (ZFSet.mem_sep.mp
                      ((ZFSet.mem_union.mp (hs e he).1).resolve_left hc)).2.choose_spec
                  have h1' : e.1 = k := zfNat_injective (ZFSet.pair_inj.mp hpe).1
                  have h2' := (ZFSet.pair_inj.mp hpe).2
                  let A₀ := (ZFSet.mem_sep.mp
                    ((ZFSet.mem_union.mp (hs e he).1).resolve_left hc)).2.choose
                  have hsf := mem_signedFiber_concat hx (R := A₀) (Φ := apply Φfn A₀)
                    (concatTuple_mem_tuples hx ha (hs e he).2) htail
                  have hsf_eq : signedFiber V X (r + k) ext A₀ (apply Φfn A₀) =
                      signedFiber V X (r + e.1) ext A₀ (apply Φfn A₀) :=
                    congrArg (fun n ↦ signedFiber V X (r + n) ext A₀ (apply Φfn A₀)) h1'.symm
                  rw [h2', hsf_eq, hsf] at hme
                  have hre_e'' : reindexTuple (r + 1 + m + ext) (r + e.1 + ext)
                      (extSubst (r + e.1) (r + 1 + m) ext (hmk_φ e he).choose)
                      (concatTuple (r + 1 + m) ext (concatTuple (r + 1) m ay z) tail) =
                      concatTuple (r + e.1) ext (concatTuple r e.1 a e.2.2) tail := hre_e
                  by_cases hΦ : concatTuple r e.1 a e.2.2 ∈ apply Φfn A₀
                  · have hdec : decide (concatTuple r e.1 a e.2.2 ∉ apply Φfn A₀) = false :=
                      decide_eq_false (not_not.mpr hΦ)
                    dsimp only; rw [hdec]
                    simp only [Bool.false_eq_true, ↓reduceIte, liftLiteral, ZFSet.mem_sep]
                    exact ⟨hct_all, by rw [hre_e'']; exact hme.mp hΦ⟩
                  · have hdec : decide (concatTuple r e.1 a e.2.2 ∉ apply Φfn A₀) = true :=
                      decide_eq_true hΦ
                    dsimp only; rw [hdec]
                    simp only [↓reduceIte, neg, liftLiteral, ZFSet.mem_sep]
                    exact ⟨hct_all, fun ⟨_, hm⟩ ↦ hΦ (hme.mpr (hre_e'' ▸ hm))⟩
            have hpos_rep : alg.pos (r + 1 + m) (evalLits V X r ext (r + 1 + m) lits)
                (reindexTuple (r + 1 + m + 1) (r + 1 + m) (replaceYWithD r m)
                  (concatTuple (r + 1 + m) 1 (concatTuple (r + 1) m ay z)
                    (zfFinSeq 1 fun _ ↦ d))) ↔
                alg.pos r (ZFSet.sep (fun t ↦ ∀ e ∈ s',
                  concatTuple (r + e.1) ext (concatTuple r e.1 a e.2.2)
                    (zfFinSeq ext fun i ↦ apply t (zfNat (r + i.val))) ∈ e.2.1)
                  (tuples V X (zfNat (r + ext)))) a := by
              rw [had_tuple]
              have hre := alg.pos_reindex takeR (ZFSet.sep (fun t ↦ ∀ e ∈ s',
                concatTuple (r + e.1) ext (concatTuple r e.1 a e.2.2)
                  (zfFinSeq ext fun i ↦ apply t (zfNat (r + i.val))) ∈ e.2.1)
                (tuples V X (zfNat (r + ext))))
                (concatTuple (r + 1) m (snocTuple r a d) z) hadz_t
              rw [hre_a_d] at hre
              refine (alg.pos_congr (r + 1 + m) _ _ _ hadz_t fun tail htail ↦ ?_).trans hre.symm
              have hct_all := concatTuple_mem_tuples hx hadz_t htail
              simp only [ZFSet.mem_sep, evalLits]
              have htail_re : (zfFinSeq ext fun i : Fin ext ↦
                  apply (reindexTuple (r + 1 + m + ext) (r + ext)
                    (fun i : Fin (r + ext) ↦
                      if h : i.val < r then ⟨(takeR ⟨i.val, h⟩).val, by omega⟩
                      else ⟨r + 1 + m + (i.val - r), by omega⟩)
                    (concatTuple (r + 1 + m) ext (concatTuple (r + 1) m (snocTuple r a d) z) tail))
                    (zfNat (r + i.val))) = tail :=
                func_ext (tuple_func (A := X) fun i ↦ by
                    rw [apply_reindexTuple _ _ ⟨r + i.val, by omega⟩,
                      dite_eq_right (by omega : ¬ r + i.val < r),
                      show (zfNat (r + 1 + m + (r + i.val - r)) : ZFSet.{u}) =
                        zfNat (r + 1 + m + i.val) by congr 1; omega,
                      apply_concatTuple_ge i]
                    exact apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega ext)).mp htail)
                      (index_mem i))
                  ((mem_tuples hx (zfNat_mem_omega ext)).mp htail) fun idx hidx ↦ by
                    obtain ⟨i, rfl⟩ := index_cases hidx
                    rw [tuple_apply _ i, apply_reindexTuple _ _ ⟨r + i.val, by omega⟩,
                      dite_eq_right (by omega : ¬ r + i.val < r),
                      show (zfNat (r + 1 + m + (r + i.val - r)) : ZFSet.{u}) =
                        zfNat (r + 1 + m + i.val) by congr 1; omega,
                      apply_concatTuple_ge i]
              rw [htail_re]
              constructor
              · rintro ⟨-, hall⟩
                refine ⟨hct_all, reindexTuple_mem_tuples hx _ hct_all, fun e' he' ↦ ?_⟩
                obtain ⟨e, he, rfl⟩ := List.mem_map.mp he'
                have hlit_in : (litOf e).isSome := by
                  dsimp only [litOf]; rw [dite_eq_left he]; split_ifs <;> rfl
                obtain ⟨l, hl⟩ := Option.isSome_iff_exists.mp hlit_in
                have hlm := hall l (List.mem_filterMap.mpr ⟨e, he, hl⟩)
                dsimp only [litOf] at hl; rw [dite_eq_left he] at hl
                obtain ⟨hφa, hφu⟩ := hφ_spec e he
                have hre_e := reindex_for_req hx ha (replaceVertTuple_mem hx (hs e he).2 (hDX hdD))
                  htail hadz_t (hmk_φ e he).choose
                  (fun p ↦ by rw [hφa p, apply_concatTuple_lt ⟨p.val, by omega⟩,
                    apply_snocTuple_lt hx ha (hDX hdD) (index_mem p)])
                  (fun i ↦ by
                    by_cases heq : apply e.2.2 (zfNat i.val) = y
                    · rw [(hφu i).1 heq, apply_replaceVertTuple i, ite_eq_left heq,
                        apply_concatTuple_lt ⟨r, Nat.lt_succ_self r⟩,
                        apply_snocTuple_last hx ha (hDX hdD)]
                    · obtain ⟨idx, hidx, hzidx⟩ := (hφu i).2 heq
                      rw [hidx, apply_replaceVertTuple i, ite_eq_right heq,
                        apply_concatTuple_ge idx, hzidx])
                have hre_e' : reindexTuple (r + 1 + m + ext) (r + e.1 + ext) _
                    (concatTuple (r + 1 + m) ext (concatTuple (r + 1) m (snocTuple r a d) z) tail) =
                    concatTuple (r + e.1) ext (concatTuple r e.1 a
                      (replaceVertTuple e.1 e.2.2 y d)) tail := hre_e
                by_cases hc : ZFSet.pair (zfNat e.1) e.2.1 ∈ 𝒞
                · rw [dite_eq_left hc] at hl; simp only [Option.some.injEq] at hl; subst hl
                  simp only [Bool.false_eq_true, ↓reduceIte, liftLiteral, ZFSet.mem_sep] at hlm
                  exact hre_e' ▸ hlm.2
                · rw [dite_eq_right hc] at hl; simp only [Option.some.injEq] at hl; subst hl
                  obtain ⟨-, hpe⟩ :=
                    (ZFSet.mem_sep.mp
                      ((ZFSet.mem_union.mp (hs e he).1).resolve_left hc)).2.choose_spec
                  have h1' : e.1 = k := zfNat_injective (ZFSet.pair_inj.mp hpe).1
                  have h2' := (ZFSet.pair_inj.mp hpe).2
                  let A₀ := (ZFSet.mem_sep.mp
                    ((ZFSet.mem_union.mp (hs e he).1).resolve_left hc)).2.choose
                  have hsf := mem_signedFiber_concat hx (R := A₀) (Φ := apply Φfn A₀)
                    (concatTuple_mem_tuples hx ha
                      (replaceVertTuple_mem hx (hs e he).2 (hDX hdD) (y := y))) htail
                  have hsf_eq : signedFiber V X (r + k) ext A₀ (apply Φfn A₀) =
                      signedFiber V X (r + e.1) ext A₀ (apply Φfn A₀) :=
                    congrArg (fun n ↦ signedFiber V X (r + n) ext A₀ (apply Φfn A₀)) h1'.symm
                  have hΦp : concatTuple r e.1 a (replaceVertTuple e.1 e.2.2 y d) ∈ apply Φfn A₀ ↔
                      concatTuple r e.1 a e.2.2 ∈ apply Φfn A₀ := hΦ_pres e he hc
                  dsimp only
                  rw [h2', hsf_eq, hsf, hΦp]
                  have hre_e'' : reindexTuple (r + 1 + m + ext) (r + e.1 + ext)
                      (extSubst (r + e.1) (r + 1 + m) ext (hmk_φ e he).choose)
                      (concatTuple (r + 1 + m) ext
                        (concatTuple (r + 1) m (snocTuple r a d) z) tail) =
                      concatTuple (r + e.1) ext (concatTuple r e.1 a
                        (replaceVertTuple e.1 e.2.2 y d)) tail := hre_e
                  by_cases hΦ : concatTuple r e.1 a e.2.2 ∈ apply Φfn A₀
                  · have hdec : decide (concatTuple r e.1 a e.2.2 ∉ apply Φfn A₀) = false :=
                      decide_eq_false (not_not.mpr hΦ)
                    dsimp only at hlm; rw [hdec] at hlm
                    simp only [Bool.false_eq_true, ↓reduceIte, liftLiteral, ZFSet.mem_sep] at hlm
                    rw [hre_e''] at hlm; exact iff_of_true hΦ hlm.2
                  · have hdec : decide (concatTuple r e.1 a e.2.2 ∉ apply Φfn A₀) = true :=
                      decide_eq_true hΦ
                    dsimp only at hlm; rw [hdec] at hlm
                    simp only [↓reduceIte, neg, liftLiteral, ZFSet.mem_sep] at hlm
                    rw [hre_e''] at hlm; exact iff_of_false hΦ (fun hm ↦ hlm.2 ⟨hct_all, hm⟩)
              · rintro ⟨-, -, hall⟩
                refine ⟨hct_all, fun l hl ↦ ?_⟩
                obtain ⟨e, he, hl⟩ := List.mem_filterMap.mp hl
                have hme := hall ⟨e.1, e.2.1, replaceVertTuple e.1 e.2.2 y d⟩
                  (List.mem_map.mpr ⟨e, he, rfl⟩)
                dsimp only [litOf] at hl; rw [dite_eq_left he] at hl
                obtain ⟨hφa, hφu⟩ := hφ_spec e he
                have hre_e := reindex_for_req hx ha (replaceVertTuple_mem hx (hs e he).2 (hDX hdD))
                  htail hadz_t (hmk_φ e he).choose
                  (fun p ↦ by rw [hφa p, apply_concatTuple_lt ⟨p.val, by omega⟩,
                    apply_snocTuple_lt hx ha (hDX hdD) (index_mem p)])
                  (fun i ↦ by
                    by_cases heq : apply e.2.2 (zfNat i.val) = y
                    · rw [(hφu i).1 heq, apply_replaceVertTuple i, ite_eq_left heq,
                        apply_concatTuple_lt ⟨r, Nat.lt_succ_self r⟩,
                        apply_snocTuple_last hx ha (hDX hdD)]
                    · obtain ⟨idx, hidx, hzidx⟩ := (hφu i).2 heq
                      rw [hidx, apply_replaceVertTuple i, ite_eq_right heq,
                        apply_concatTuple_ge idx, hzidx])
                have hre_e' : reindexTuple (r + 1 + m + ext) (r + e.1 + ext) _
                    (concatTuple (r + 1 + m) ext (concatTuple (r + 1) m (snocTuple r a d) z) tail) =
                    concatTuple (r + e.1) ext (concatTuple r e.1 a
                      (replaceVertTuple e.1 e.2.2 y d)) tail := hre_e
                by_cases hc : ZFSet.pair (zfNat e.1) e.2.1 ∈ 𝒞
                · rw [dite_eq_left hc] at hl; simp only [Option.some.injEq] at hl; subst hl
                  simp only [Bool.false_eq_true, ↓reduceIte, liftLiteral, ZFSet.mem_sep]
                  exact ⟨hct_all, hre_e' ▸ hme⟩
                · rw [dite_eq_right hc] at hl; simp only [Option.some.injEq] at hl; subst hl
                  obtain ⟨-, hpe⟩ :=
                    (ZFSet.mem_sep.mp
                      ((ZFSet.mem_union.mp (hs e he).1).resolve_left hc)).2.choose_spec
                  have h1' : e.1 = k := zfNat_injective (ZFSet.pair_inj.mp hpe).1
                  have h2' := (ZFSet.pair_inj.mp hpe).2
                  let A₀ := (ZFSet.mem_sep.mp
                    ((ZFSet.mem_union.mp (hs e he).1).resolve_left hc)).2.choose
                  have hsf := mem_signedFiber_concat hx (R := A₀) (Φ := apply Φfn A₀)
                    (concatTuple_mem_tuples hx ha
                      (replaceVertTuple_mem hx (hs e he).2 (hDX hdD) (y := y))) htail
                  have hsf_eq : signedFiber V X (r + k) ext A₀ (apply Φfn A₀) =
                      signedFiber V X (r + e.1) ext A₀ (apply Φfn A₀) :=
                    congrArg (fun n ↦ signedFiber V X (r + n) ext A₀ (apply Φfn A₀)) h1'.symm
                  have hΦp : concatTuple r e.1 a (replaceVertTuple e.1 e.2.2 y d) ∈ apply Φfn A₀ ↔
                      concatTuple r e.1 a e.2.2 ∈ apply Φfn A₀ := hΦ_pres e he hc
                  dsimp only at hme
                  rw [h2', hsf_eq, hsf, hΦp] at hme
                  have hre_e'' : reindexTuple (r + 1 + m + ext) (r + e.1 + ext)
                      (extSubst (r + e.1) (r + 1 + m) ext (hmk_φ e he).choose)
                      (concatTuple (r + 1 + m) ext
                        (concatTuple (r + 1) m (snocTuple r a d) z) tail) =
                      concatTuple (r + e.1) ext (concatTuple r e.1 a
                        (replaceVertTuple e.1 e.2.2 y d)) tail := hre_e
                  by_cases hΦ : concatTuple r e.1 a e.2.2 ∈ apply Φfn A₀
                  · have hdec : decide (concatTuple r e.1 a e.2.2 ∉ apply Φfn A₀) = false :=
                      decide_eq_false (not_not.mpr hΦ)
                    dsimp only; rw [hdec]
                    simp only [Bool.false_eq_true, ↓reduceIte, liftLiteral, ZFSet.mem_sep]
                    exact ⟨hct_all, by rw [hre_e'']; exact hme.mp hΦ⟩
                  · have hdec : decide (concatTuple r e.1 a e.2.2 ∉ apply Φfn A₀) = true :=
                      decide_eq_true hΦ
                    dsimp only; rw [hdec]
                    simp only [↓reduceIte, neg, liftLiteral, ZFSet.mem_sep]
                    exact ⟨hct_all, fun ⟨_, hm⟩ ↦ hΦ (hme.mpr (hre_e'' ▸ hm))⟩
            exact hpos_drop.mp (hpos_iff.mpr (hpos_rep.mpr hpos'))
      exact hmain _ s hs le_rfl

end TopologyByExample.Forcing.CaptureWideModels
