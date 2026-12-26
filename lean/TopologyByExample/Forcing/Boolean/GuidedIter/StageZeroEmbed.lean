/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Quotient.Projection
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Points

/-!
# Stage-zero tuple combinators and projection embeddings

Finite-tuple padding/concatenation/projection helpers for `c.forest.power l`,
the complete embedding `dropRightEmbed c n k : J^n → J^{n+k}`, and the exact
computation `retract_principal_dropRight` of the retraction on principal conditions.

This file was written by Gemini (Google's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.GuidedIter

open TransitiveModel CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Pad an `n`-tuple on the right with `k` copies of `rndBinSeqs`. -/
def padRight (n k : ℕ) (p : ZFSet.{u}) : ZFSet.{u} :=
  zfFinSeq (n + k) fun i ↦ if i.val < n then apply p (zfNat i.val) else rndBinSeqs.{u}

/-- Concatenate an `n`-tuple `x` and a `k`-tuple `y` into an `(n + k)`-tuple. -/
def concatTuple (n k : ℕ) (x y : ZFSet.{u}) : ZFSet.{u} :=
  zfFinSeq (n + k) fun i ↦ if i.val < n then apply x (zfNat i.val) else apply y (zfNat (i.val - n))

/-- Restrict an `(n + k)`-tuple to its first `n` entries. -/
def takeLeft (n : ℕ) (p : ZFSet.{u}) : ZFSet.{u} :=
  zfFinSeq n fun i ↦ apply p (zfNat i.val)

theorem apply_padRight_lt {n k : ℕ} {p : ZFSet.{u}} {i : Fin (n + k)} (hi : i.val < n) :
    apply (padRight n k p) (zfNat i.val) = apply p (zfNat i.val) := by simp [padRight, hi]

theorem apply_padRight_ge {n k : ℕ} {p : ZFSet.{u}} {i : Fin (n + k)} (hi : ¬ i.val < n) :
    apply (padRight n k p) (zfNat i.val) = rndBinSeqs.{u} := by simp [padRight, hi]

theorem apply_concatTuple_lt {n k : ℕ} {x y : ZFSet.{u}} {i : Fin (n + k)} (hi : i.val < n) :
    apply (concatTuple n k x y) (zfNat i.val) = apply x (zfNat i.val) := by simp [concatTuple, hi]

theorem apply_concatTuple_ge {n k : ℕ} {x y : ZFSet.{u}} {i : Fin (n + k)} (hi : ¬ i.val < n) :
    apply (concatTuple n k x y) (zfNat i.val) = apply y (zfNat (i.val - n)) := by
  simp [concatTuple, hi]

theorem apply_takeLeft {n : ℕ} {p : ZFSet.{u}} {i : Fin n} :
    apply (takeLeft n p) (zfNat i.val) = apply p (zfNat i.val) := by simp [takeLeft]

theorem padRight_isFunc {c : Construction V} {n k : ℕ} {p : ZFSet.{u}}
    (hp : ZFSet.IsFunc (zfNat n) c.J p) : ZFSet.IsFunc (zfNat (n + k)) c.J (padRight n k p) :=
  tuple_func fun i ↦ by
    by_cases hi : i.val < n
    · simp only [hi, ↓reduceIte]; exact apply_mem_codomain hp (zfNat_mem_iff.mpr hi)
    · simp only [hi, ↓reduceIte]; exact c.forest.full

theorem takeLeft_isFunc {c : Construction V} {n k : ℕ} {p : ZFSet.{u}}
    (hp : ZFSet.IsFunc (zfNat (n + k)) c.J p) : ZFSet.IsFunc (zfNat n) c.J (takeLeft n p) :=
  tuple_func fun i ↦ apply_mem_codomain hp (zfNat_mem_iff.mpr (by omega))

theorem takeLeft_subset_iff {c : Construction V} {n k : ℕ} {p q : ZFSet.{u}}
    (hp : p ∈ (c.forest.power n).P) (hq : q ∈ (c.forest.power (n + k)).P) :
    p ⊆ q ↔ takeLeft n q = p := by
  have hf := c.forest.mem_power.mp hq
  have ht : takeLeft n q ⊆ q := by
    intro z hz
    obtain ⟨i, rfl⟩ := mem_zfFinSeq_iff.mp hz
    exact graph hf (zfNat_mem_iff.mpr (by omega))
  refine ⟨fun h ↦ ?_, fun h ↦ h ▸ ht⟩
  obtain ⟨f, _, rfl⟩ := tuple_cases (c.forest.mem_power.mp hp)
  exact congrArg (zfFinSeq n) (funext fun i ↦
    apply_eq_of_mem (isFunction_of_isFunc hf) (h (mem_zfFinSeq_iff.mpr ⟨i, rfl⟩)))

theorem concatTuple_isFunc {A : ZFSet.{u}} {n k : ℕ} {x y : ZFSet.{u}}
    (hx : ZFSet.IsFunc (zfNat n) A x) (hy : ZFSet.IsFunc (zfNat k) A y) :
    ZFSet.IsFunc (zfNat (n + k)) A (concatTuple n k x y) :=
  tuple_func fun i ↦ by
    by_cases hi : i.val < n
    · simp only [hi, ↓reduceIte]; exact apply_mem_codomain hx (zfNat_mem_iff.mpr hi)
    · simp only [hi, ↓reduceIte]; exact apply_mem_codomain hy (zfNat_mem_iff.mpr (by
        have := i.isLt; omega))

theorem on_concatTuple_iff {n k : ℕ} {x y r : ZFSet.{u}} :
    On (zfNat (n + k)) (concatTuple n k x y) r ↔
      On (zfNat n) x (takeLeft n r) ∧
      ∀ j : Fin k, InTreeBody (apply y (zfNat j.val)) (apply r (zfNat (n + j.val))) := by
  constructor
  · intro h; refine ⟨fun i hi ↦ ?_, fun j ↦ ?_⟩
    · obtain ⟨i, rfl⟩ := index_cases hi
      have h' := h (zfNat i.val) (zfNat_mem_iff.mpr (by omega))
      rw [apply_concatTuple_lt (i := ⟨i.val, by omega⟩) i.isLt] at h'; rwa [apply_takeLeft]
    · have h' := h (zfNat (n + j.val)) (zfNat_mem_iff.mpr (by omega))
      rw [apply_concatTuple_ge (i := ⟨n + j.val, by omega⟩) (by dsimp only; omega),
          show n + j.val - n = j.val by omega] at h'; exact h'
  · rintro ⟨hL, hR⟩ i hi; obtain ⟨i, rfl⟩ := index_cases hi
    by_cases hlt : i.val < n
    · rw [apply_concatTuple_lt hlt]
      have := hL (zfNat i.val) (zfNat_mem_iff.mpr hlt)
      rwa [apply_takeLeft (i := ⟨i.val, hlt⟩)] at this
    · rw [apply_concatTuple_ge hlt]
      have := hR ⟨i.val - n, by omega⟩; rwa [show n + (i.val - n) = i.val by omega] at this

theorem concatTuple_distinct {n k : ℕ} {x y : ZFSet.{u}}
    (hx : Distinct (zfNat n) x) (hy : Distinct (zfNat k) y)
    (hdis : ∀ j : Fin k, ∀ i : Fin n, apply y (zfNat j.val) ≠ apply x (zfNat i.val)) :
    Distinct (zfNat (n + k)) (concatTuple n k x y) := by
  intro i hi j hj heq
  obtain ⟨i, rfl⟩ := index_cases hi; obtain ⟨j, rfl⟩ := index_cases hj
  by_cases hli : i.val < n <;> by_cases hlj : j.val < n
  · rw [apply_concatTuple_lt hli, apply_concatTuple_lt hlj] at heq
    exact hx _ (zfNat_mem_iff.mpr hli) _ (zfNat_mem_iff.mpr hlj) heq
  · rw [apply_concatTuple_lt hli, apply_concatTuple_ge hlj] at heq
    exact (hdis ⟨j.val - n, by omega⟩ ⟨i.val, hli⟩ heq.symm).elim
  · rw [apply_concatTuple_ge hli, apply_concatTuple_lt hlj] at heq
    exact (hdis ⟨i.val - n, by omega⟩ ⟨j.val, hlj⟩ heq).elim
  · rw [apply_concatTuple_ge hli, apply_concatTuple_ge hlj] at heq
    have := zfNat_injective
      (hy _ (zfNat_mem_iff.mpr (by omega)) _ (zfNat_mem_iff.mpr (by omega)) heq)
    exact congrArg zfNat (by omega)

/-- Graph of `padRight n k` between `J^n` and `J^{n+k}`. -/
def padGraph (c : Construction V) (n k : ℕ) : ZFSet.{u} :=
  ZFSet.pairSep (fun p q ↦ ∀ i ∈ zfNat (n + k),
    (i ∈ zfNat n → apply q i = apply p i) ∧ (i ∉ zfNat n → apply q i = rndBinSeqs.{u}))
    (c.forest.power n).P (c.forest.power (n + k)).P

theorem padGraph_mem_iff {c : Construction V} {n k : ℕ} {p q : ZFSet.{u}} :
    ZFSet.pair p q ∈ padGraph c n k ↔
      p ∈ (c.forest.power n).P ∧ q ∈ (c.forest.power (n + k)).P ∧ q = padRight n k p := by
  rw [padGraph, Filling.pair_mem_pairSep]
  refine and_congr_right fun _ ↦ and_congr_right fun hq ↦ ⟨fun hh ↦ ?_, ?_⟩
  · obtain ⟨f, -, rfl⟩ := tuple_cases (c.forest.mem_power.mp hq)
    refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
    · obtain ⟨i, rfl⟩ := mem_zfFinSeq_iff.mp hz; refine mem_zfFinSeq_iff.mpr ⟨i, ?_⟩
      have h' := hh (zfNat i.val) (zfNat_mem_iff.mpr i.isLt); rw [tuple_apply] at h'
      by_cases hlt : i.val < n
      · simp [hlt, h'.1 (zfNat_mem_iff.mpr hlt)]
      · simp [hlt, h'.2 (fun hm ↦ hlt (zfNat_mem_iff.mp hm))]
    · obtain ⟨i, rfl⟩ := mem_zfFinSeq_iff.mp hz; refine mem_zfFinSeq_iff.mpr ⟨i, ?_⟩
      have h' := hh (zfNat i.val) (zfNat_mem_iff.mpr i.isLt); rw [tuple_apply] at h'
      by_cases hlt : i.val < n
      · simp [hlt, h'.1 (zfNat_mem_iff.mpr hlt)]
      · simp [hlt, h'.2 (fun hm ↦ hlt (zfNat_mem_iff.mp hm))]
  · rintro rfl i hi; obtain ⟨i, rfl⟩ := index_cases hi
    exact ⟨fun h ↦ apply_padRight_lt (zfNat_mem_iff.mp h),
           fun h ↦ apply_padRight_ge (fun hlt ↦ h (zfNat_mem_iff.mpr hlt))⟩

theorem padGraph_isFunc (c : Construction V) (n k : ℕ) :
    ZFSet.IsFunc (c.forest.power n).P (c.forest.power (n + k)).P (padGraph c n k) :=
  ⟨fun _ hz ↦ let ⟨_, hp, _, hq, he, _⟩ := ZFSet.mem_pairSep.mp hz
      he ▸ ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩,
   fun p hp ↦ ⟨padRight n k p, padGraph_mem_iff.mpr
      ⟨hp, c.forest.mem_power.mpr (padRight_isFunc (c.forest.mem_power.mp hp)), rfl⟩,
    fun _ hy ↦ (padGraph_mem_iff.mp hy).2.2⟩⟩

theorem padGraph_apply (c : Construction V) (n k : ℕ) {p : ZFSet.{u}}
    (hp : p ∈ (c.forest.power n).P) : apply (padGraph c n k) p = padRight n k p :=
  apply_eq_of_mem (isFunction_of_isFunc (padGraph_isFunc c n k))
    (padGraph_mem_iff.mpr
      ⟨hp, c.forest.mem_power.mpr (padRight_isFunc (c.forest.mem_power.mp hp)), rfl⟩)

private theorem padRight_compat (c : Construction V) (n k : ℕ) {q : ZFSet.{u}}
    (hq : q ∈ (c.forest.power (n + k)).P) :
    ∀ r ∈ (c.forest.power n).P, (c.forest.power n).Le r (takeLeft n q) →
      (c.forest.power (n + k)).Compat (padRight n k r) q := by
  have hqf := c.forest.mem_power.mp hq
  intro r hr hl
  obtain ⟨hrf, -, hble⟩ := c.forest.le_iff.mp hl
  let w := zfFinSeq (n + k) fun i ↦
    if i.val < n then apply r (zfNat i.val) else apply q (zfNat i.val)
  have hwf : ZFSet.IsFunc (zfNat (n + k)) c.J w := tuple_func fun i ↦ by
    by_cases hi : i.val < n
    · simp only [hi, ↓reduceIte]; exact apply_mem_codomain hrf (zfNat_mem_iff.mpr hi)
    · simp only [hi, ↓reduceIte]; exact apply_mem_codomain hqf (zfNat_mem_iff.mpr i.isLt)
  refine ⟨w, c.forest.mem_power.mpr hwf,
    c.forest.le_iff.mpr ⟨hwf, padRight_isFunc hrf, fun i hi ↦ ?_⟩,
    c.forest.le_iff.mpr ⟨hwf, hqf, fun i hi ↦ ?_⟩⟩
  · obtain ⟨i, rfl⟩ := index_cases hi
    by_cases hlt : i.val < n
    · simp [w, hlt, apply_padRight_lt hlt]
    · simp only [w, hlt, ↓reduceIte, tuple_apply, apply_padRight_ge hlt]
      exact (c.forest.tree (apply_mem_codomain hqf hi)).2.1
  · obtain ⟨i, rfl⟩ := index_cases hi
    by_cases hlt : i.val < n
    · simp only [w, hlt, ↓reduceIte, tuple_apply]
      have := hble (zfNat i.val) (zfNat_mem_iff.mpr hlt)
      rwa [apply_takeLeft (i := ⟨i.val, hlt⟩)] at this
    · simp [w, hlt]

/-- Drop the last `k` coordinates: complete embedding `J^n → J^{n+k}`. -/
def dropRightEmbed (c : Construction V) (n k : ℕ) :
    CompleteEmbedding (c.forest.power n) (c.forest.power (n + k)) where
  fn := padGraph c n k
  fn_mem := by
    have h1 : zfNat.{u} (n + k) ∈ V := trans omega_mem (zfNat_mem_omega (n + k))
    have h2 : zfNat.{u} n ∈ V := trans omega_mem (zfNat_mem_omega n)
    have hrnd : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
    unfold padGraph
    exact pairSep_mem (by zfdef [def_app, app_mem])
      (c.forest.power n).P_mem (c.forest.power (n + k)).P_mem
  isFunc := padGraph_isFunc c n k
  map_one := by
    rw [padGraph_apply c n k (c.forest.power n).one_mem_P]
    refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
    · obtain ⟨i, rfl⟩ := mem_zfFinSeq_iff.mp hz; refine mem_zfFinSeq_iff.mpr ⟨i, ?_⟩
      by_cases hi : i.val < n
      · simp only [hi, ↓reduceIte, Forest.power]
        rw [tuple_apply (fun _ : Fin n ↦ rndBinSeqs.{u}) ⟨i.val, hi⟩]
      · simp [hi]
    · obtain ⟨i, rfl⟩ := mem_zfFinSeq_iff.mp hz; refine mem_zfFinSeq_iff.mpr ⟨i, ?_⟩
      by_cases hi : i.val < n
      · simp only [hi, ↓reduceIte, Forest.power]
        rw [tuple_apply (fun _ : Fin n ↦ rndBinSeqs.{u}) ⟨i.val, hi⟩]
      · simp [hi]
  mono := by
    intro p hp q hq hl
    rw [padGraph_apply c n k hp, padGraph_apply c n k hq]
    obtain ⟨hpf, hqf, hble⟩ := c.forest.le_iff.mp hl
    refine c.forest.le_iff.mpr ⟨padRight_isFunc hpf, padRight_isFunc hqf, fun i hi ↦ ?_⟩
    obtain ⟨i, rfl⟩ := index_cases hi
    by_cases hlt : i.val < n
    · rw [apply_padRight_lt hlt, apply_padRight_lt hlt]; exact hble _ (zfNat_mem_iff.mpr hlt)
    · rw [apply_padRight_ge hlt, apply_padRight_ge hlt]
  incompat := by
    intro p hp q hq hnc hc
    rw [padGraph_apply c n k hp, padGraph_apply c n k hq] at hc
    obtain ⟨r, hr, hrp, hrq⟩ := hc
    have hrf := c.forest.mem_power.mp hr
    refine hnc ⟨takeLeft n r, c.forest.mem_power.mpr (takeLeft_isFunc hrf),
      c.forest.le_iff.mpr ⟨takeLeft_isFunc hrf, c.forest.mem_power.mp hp, fun i hi ↦ ?_⟩,
      c.forest.le_iff.mpr ⟨takeLeft_isFunc hrf, c.forest.mem_power.mp hq, fun i hi ↦ ?_⟩⟩
    · obtain ⟨i, rfl⟩ := index_cases hi; rw [apply_takeLeft]
      have h := (c.forest.le_iff.mp hrp).2.2 (zfNat i.val) (zfNat_mem_iff.mpr (by omega))
      rwa [apply_padRight_lt (i := ⟨i.val, by omega⟩) i.isLt] at h
    · obtain ⟨i, rfl⟩ := index_cases hi; rw [apply_takeLeft]
      have h := (c.forest.le_iff.mp hrq).2.2 (zfNat i.val) (zfNat_mem_iff.mpr (by omega))
      rwa [apply_padRight_lt (i := ⟨i.val, by omega⟩) i.isLt] at h
  reduction := by
    intro q hq
    refine ⟨takeLeft n q, c.forest.mem_power.mpr
      (takeLeft_isFunc (c.forest.mem_power.mp hq)), fun r hr hl ↦ ?_⟩
    rw [padGraph_apply c n k hr]
    exact padRight_compat c n k hq r hr hl

/-- Evaluation of `dropRightEmbed`. -/
theorem dropRightEmbed_apply (c : Construction V) (n k : ℕ) {p : ZFSet.{u}}
    (hp : p ∈ (c.forest.power n).P) :
    apply (dropRightEmbed c n k).fn p = padRight n k p :=
  padGraph_apply c n k hp

/-- Projection of a principal condition under `dropRightEmbed` is the principal
condition on its first `n` coordinates. -/
theorem retract_principal_dropRight (c : Construction V) (n k : ℕ)
    {r : ZFSet.{u}} (hr : r ∈ (c.forest.power (n + k)).P) :
    let htl : takeLeft n r ∈ (c.forest.power n).P :=
      c.forest.mem_power.mpr (takeLeft_isFunc (c.forest.mem_power.mp hr))
    BooleanForcing.retract (dropRightEmbed c n k).values
        (RO.principal ((c.forest.power (n + k)).cond r hr)) =
      RO.principal ((c.forest.power n).cond (takeLeft n r) htl) := by
  let P := c.forest.power n
  let e := dropRightEmbed c n k
  have hrf := c.forest.mem_power.mp hr
  have htl : takeLeft n r ∈ P.P := c.forest.mem_power.mpr (takeLeft_isFunc hrf)
  refine e.retract_principal htl hr ?_ ⟨htl, fun p hp hl ↦ ?_⟩
  · rw [dropRightEmbed_apply c n k htl]
    refine c.forest.le_iff.mpr ⟨hrf, padRight_isFunc (takeLeft_isFunc hrf), fun i hi ↦ ?_⟩
    obtain ⟨i, rfl⟩ := index_cases hi
    by_cases hlt : i.val < n
    · rw [apply_padRight_lt hlt, apply_takeLeft (i := ⟨i.val, hlt⟩)]
    · rw [apply_padRight_ge hlt]; exact (c.forest.tree (apply_mem_codomain hrf hi)).2.1
  · rw [dropRightEmbed_apply c n k hp]
    exact padRight_compat c n k hr _ hp hl

end TopologyByExample.Forcing.GuidedIter
