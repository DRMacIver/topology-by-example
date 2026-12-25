/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FullZero
public import TopologyByExample.Forcing.CaptureTheta.SplitZero
public import TopologyByExample.Forcing.CaptureTheta.TwoStepMap

/-!
# Successor steps on extra-vertex towers `StrongThetaTower`

We enrich `FullThetaTower` with a canonical right-padding embedding
`embed n k : (order n).P → (order (n + k)).P` satisfying the adjunction
`(order n).Le (apply (forget n k) b) p → (order (n + k)).Le b (embed n k p)`,
and prove the exact successor-step closure theorems:

1. `StrongThetaTower.zero' c`: wraps `FullThetaTower.zero' c` with
   `embed n k := padRight n k`.
2. `StrongThetaTower.shift_borel`: given any `l : ℕ` and `q₀ ∈ (T.order l).P`,
   shifting to `n ↦ belowPoset (T.order (l + n)) (T.embed l n q₀)` yields a
   complete `StrongThetaTower M X` (Case 2 `C_l ↾ B` step).
3. `b3Prod_fst_generic`, `b3Prod_snd_generic`, `b3Prod_extension`: product
   decomposition for `b3ProdPoset P R`.
4. `StrongThetaTower.prod_fixed`: multiplying every level `T.order n` on the
   right by a fixed ground poset `R` that stays ccc and adds no new countable
   subsets over every `T.order n`-generic extension preserves the entire
   `StrongThetaTower M X` (including `quotient` at every base arity `n : ℕ`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureWide

variable {M : CTM.{u}} {G H : Set ZFSet.{u}} {X : ZFSet.{u}}

/-- A `FullThetaTower` equipped with canonical right-padding embeddings
`embed n k : (order n).P → (order (n + k)).P` adjoint to `forget n k`. -/
structure StrongThetaTower (M : CTM.{u}) (X : ZFSet.{u})
    extends FullThetaTower M X where
  /-- Right-padding embedding leaving the last `k` extra vertices unconstrained. -/
  embed : ℕ → ℕ → ZFSet.{u} → ZFSet.{u}
  /-- `embed` maps conditions of `order n` into `order (n + k)`. -/
  embed_mem : ∀ n k p, p ∈ (order n).P → embed n k p ∈ (order (n + k)).P
  /-- `embed` is monotone. -/
  embed_mono : ∀ n k p q, (order n).Le p q →
    (order (n + k)).Le (embed n k p) (embed n k q)
  /-- `embed` is definable in `M.carrier`. -/
  embed_def : ∀ n k, Definable2 M.carrier fun p q ↦ p ∈ (order n).P ∧ q = embed n k p
  /-- Successive right-paddings compose coherently (up to `Nat.add_assoc`). -/
  embed_add : ∀ n k r p, p ∈ (order n).P →
    embed n (k + r) p = embed (n + k) r (embed n k p)
  /-- Forgetting the padded coordinates recovers the original condition. -/
  forget_embed : ∀ n k p, p ∈ (order n).P →
    apply (forget n k) (embed n k p) = p
  /-- Cone adjunction: projecting below `p` implies lying below `embed n k p`. -/
  pull_cone : ∀ n k b p, b ∈ (order (n + k)).P → p ∈ (order n).P →
    (order n).Le (apply (forget n k) b) p → (order (n + k)).Le b (embed n k p)

namespace StrongThetaTower

/-- Helper: `padRight` is associative across `n + (k + r) = (n + k) + r`. -/
theorem padRight_add {c : Construction M.carrier} {n k r : ℕ} {p : ZFSet.{u}}
    (hp : p ∈ (extraZero c n).P) :
    padRight n (k + r) p = padRight (n + k) r (padRight n k p) := by
  have hpf := c.forest.mem_power.mp hp
  have h1 : ZFSet.IsFunc (zfNat (n + (k + r))) c.J (padRight n (k + r) p) :=
    padRight_func c hpf
  have h2 : ZFSet.IsFunc (zfNat (n + (k + r))) c.J (padRight (n + k) r (padRight n k p)) := by
    have h := padRight_func c (k := r) (padRight_func c (k := k) hpf)
    rwa [Nat.add_assoc] at h
  refine func_ext h1 h2 fun i hi ↦ ?_
  obtain ⟨j, rfl⟩ := index_cases hi
  have hlhs := tuple_apply
    (f := fun s : Fin (n + (k + r)) ↦
      if s.val < n then apply p (zfNat s.val) else rndBinSeqs) j
  have hrhs := tuple_apply
    (f := fun s : Fin ((n + k) + r) ↦
      if s.val < n + k then apply (padRight n k p) (zfNat s.val) else rndBinSeqs)
    ⟨j.val, by omega⟩
  change apply (zfFinSeq (n + (k + r)) fun s : Fin (n + (k + r)) ↦
      if s.val < n then apply p (zfNat s.val) else rndBinSeqs) (zfNat j.val) =
    apply (zfFinSeq ((n + k) + r) fun s : Fin ((n + k) + r) ↦
      if s.val < n + k then apply (padRight n k p) (zfNat s.val) else rndBinSeqs)
      (zfNat j.val)
  rw [hlhs, hrhs]
  by_cases hj : j.val < n
  · have hlt : j.val < n + k := by omega
    simp only [hj, hlt, ite_true]
    have hmid := tuple_apply
      (f := fun s : Fin (n + k) ↦
        if s.val < n then apply p (zfNat s.val) else rndBinSeqs) ⟨j.val, hlt⟩
    change apply p (zfNat j.val) =
      apply (zfFinSeq (n + k) fun s : Fin (n + k) ↦
        if s.val < n then apply p (zfNat s.val) else rndBinSeqs) (zfNat j.val)
    rw [hmid]
    simp [hj]
  · by_cases hlt : j.val < n + k
    · simp only [hj, hlt, ite_false, ite_true]
      have hmid := tuple_apply
        (f := fun s : Fin (n + k) ↦
          if s.val < n then apply p (zfNat s.val) else rndBinSeqs) ⟨j.val, hlt⟩
      change rndBinSeqs =
        apply (zfFinSeq (n + k) fun s : Fin (n + k) ↦
          if s.val < n then apply p (zfNat s.val) else rndBinSeqs) (zfNat j.val)
      rw [hmid]
      simp [hj]
    · simp [hj, hlt]

/-- Helper: `padRight` is monotone on `extraZero c`. -/
theorem padRight_mono {c : Construction M.carrier} {n k : ℕ} {p q : ZFSet.{u}}
    (hle : (extraZero c n).Le p q) :
    (extraZero c (n + k)).Le (padRight n k p) (padRight n k q) := by
  obtain ⟨hpf, hqf, hsub⟩ := c.forest.le_iff.mp hle
  refine c.forest.le_iff.mpr ⟨padRight_func c hpf, padRight_func c hqf, fun i hi ↦ ?_⟩
  obtain ⟨j, rfl⟩ := index_cases hi
  have h1 := tuple_apply
    (f := fun s : Fin (n + k) ↦
      if s.val < n then apply p (zfNat s.val) else rndBinSeqs) j
  have h2 := tuple_apply
    (f := fun s : Fin (n + k) ↦
      if s.val < n then apply q (zfNat s.val) else rndBinSeqs) j
  change apply (zfFinSeq (n + k) fun s : Fin (n + k) ↦
      if s.val < n then apply p (zfNat s.val) else rndBinSeqs) (zfNat j.val) ⊆
    apply (zfFinSeq (n + k) fun s : Fin (n + k) ↦
      if s.val < n then apply q (zfNat s.val) else rndBinSeqs) (zfNat j.val)
  rw [h1, h2]
  split_ifs with hj
  · exact hsub (zfNat j.val) (index_mem ⟨j.val, hj⟩)
  · exact fun _ h ↦ h

/-- Helper: `padRight` is definable in `M.carrier`. -/
theorem padRight_def {c : Construction M.carrier} {n k : ℕ} :
    Definable2 M.carrier fun p q ↦ p ∈ (extraZero c n).P ∧ q = padRight n k p := by
  have hPm := (extraZero c n).P_mem
  have hPkm := (extraZero c (n + k)).P_mem
  have hnm : zfNat.{u} n ∈ M.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
  have hfm := forgetZero_mem c n k
  have hrm : rndBinSeqs.{u} ∈ M.carrier := by
    have hfull := c.forest.full
    have hJ : c.J ∈ M.carrier := c.forest.mem
    exact TransitiveModel.trans hJ hfull
  have hspec : ∀ p ∈ (extraZero c n).P, ∀ q ∈ (extraZero c (n + k)).P,
      q = padRight n k p ↔
        apply (forgetZero c n k) q = p ∧
        ∀ i ∈ zfNat (n + k), zfNat n ⊆ i → apply q i = rndBinSeqs := by
    intro p hp q hq
    have hpf := c.forest.mem_power.mp hp
    have hqf := c.forest.mem_power.mp hq
    have hpr := padRight_func c (k := k) hpf
    constructor
    · rintro rfl
      refine ⟨?_, fun i hi hni ↦ ?_⟩
      · rw [apply_forgetZero c hq]
        refine func_ext (dropLast_func hpr) hpf fun i hi ↦ ?_
        obtain ⟨j, rfl⟩ := index_cases hi
        rw [apply_dropLast hpr hi]
        have h1 := tuple_apply
          (f := fun s : Fin (n + k) ↦
            if s.val < n then apply p (zfNat s.val) else rndBinSeqs)
          ⟨j.val, by omega⟩
        change apply (zfFinSeq (n + k) fun s : Fin (n + k) ↦
          if s.val < n then apply p (zfNat s.val) else rndBinSeqs) (zfNat j.val) =
          apply p (zfNat j.val)
        rw [h1]; simp [j.isLt]
      · obtain ⟨j, rfl⟩ := index_cases hi
        have hnj : ¬ j.val < n := fun hlt ↦ by
          have : zfNat j.val ∈ zfNat n := index_mem (⟨j.val, hlt⟩ : Fin n)
          exact ZFSet.mem_irrefl (zfNat j.val) (hni this)
        have h1 := tuple_apply
          (f := fun s : Fin (n + k) ↦
            if s.val < n then apply p (zfNat s.val) else rndBinSeqs) j
        change apply (zfFinSeq (n + k) fun s : Fin (n + k) ↦
          if s.val < n then apply p (zfNat s.val) else rndBinSeqs) (zfNat j.val) = rndBinSeqs
        rw [h1]; simp [hnj]
    · rintro ⟨hfg, htail⟩
      rw [apply_forgetZero c hq] at hfg
      refine func_ext hqf hpr fun i hi ↦ ?_
      obtain ⟨j, rfl⟩ := index_cases hi
      have h1 := tuple_apply
        (f := fun s : Fin (n + k) ↦
          if s.val < n then apply p (zfNat s.val) else rndBinSeqs) j
      change apply q (zfNat j.val) =
        apply (zfFinSeq (n + k) fun s : Fin (n + k) ↦
          if s.val < n then apply p (zfNat s.val) else rndBinSeqs) (zfNat j.val)
      rw [h1]
      by_cases hj : j.val < n
      · simp only [hj, ite_true]
        have := apply_dropLast hqf (index_mem (⟨j.val, hj⟩ : Fin n))
        rw [← this, hfg]
      · simp only [hj, ite_false]
        refine htail (zfNat j.val) hi fun x hx ↦ ?_
        obtain ⟨m, rfl⟩ := index_cases hx
        exact index_mem (⟨m.val, by omega⟩ : Fin j.val)
  have hnk : zfNat.{u} (n + k) ∈ M.carrier :=
    TransitiveModel.trans omega_mem (zfNat_mem_omega (n + k))
  have hd : Definable2 M.carrier fun p q ↦
      p ∈ (extraZero c n).P ∧ q ∈ (extraZero c (n + k)).P ∧
      apply (forgetZero c n k) q = p ∧
      ∀ i ∈ zfNat (n + k), zfNat n ⊆ i → apply q i = rndBinSeqs := by
    zfdef [def_app, app_mem]
  refine hd.of_iff fun ρ _ ↦ ?_
  constructor
  · rintro ⟨hp, hq, hfg, htail⟩
    exact ⟨hp, (hspec (ρ 0) hp (ρ 1) hq).mpr ⟨hfg, htail⟩⟩
  · rintro ⟨hp, heq⟩
    have hq : ρ 1 ∈ (extraZero c (n + k)).P := heq ▸ padRight_mem c (n := k) hp
    exact ⟨hp, hq, (hspec (ρ 0) hp (ρ 1) hq).mp heq⟩

/-- Unconditional base `StrongThetaTower M c.X` at cut `0`. -/
def zero' (c : Construction M.carrier) : StrongThetaTower M c.X where
  toFullThetaTower := FullThetaTower.zero' c
  embed := padRight
  embed_mem _ _ _ hp := padRight_mem c hp
  embed_mono _ _ _ _ hle := padRight_mono hle
  embed_def _ _ := padRight_def
  embed_add _ _ _ _ hp := padRight_add hp
  forget_embed n k p hp := by
    have hr := padRight_mem c (n := k) hp
    change apply (forgetZero c n k) (padRight n k p) = p
    rw [apply_forgetZero c hr]
    have hpf := c.forest.mem_power.mp hp
    refine func_ext (dropLast_func (padRight_func c hpf)) hpf fun i hi ↦ ?_
    obtain ⟨j, rfl⟩ := index_cases hi
    rw [apply_dropLast (padRight_func c hpf) hi]
    have h1 := tuple_apply
      (f := fun s : Fin (n + k) ↦
        if s.val < n then apply p (zfNat s.val) else rndBinSeqs) ⟨j.val, by omega⟩
    change apply (zfFinSeq (n + k) fun s : Fin (n + k) ↦
      if s.val < n then apply p (zfNat s.val) else rndBinSeqs) (zfNat j.val) =
      apply p (zfNat j.val)
    rw [h1]; simp [j.isLt]
  pull_cone n k b p hb hp hle := by
    have hbf := c.forest.mem_power.mp hb
    have hpf := c.forest.mem_power.mp hp
    change (extraZero c n).Le (apply (forgetZero c n k) b) p at hle
    rw [apply_forgetZero c hb] at hle
    obtain ⟨-, -, hsub⟩ := c.forest.le_iff.mp hle
    refine c.forest.le_iff.mpr ⟨hbf, padRight_func c hpf, fun i hi ↦ ?_⟩
    obtain ⟨j, rfl⟩ := index_cases hi
    have h1 := tuple_apply
      (f := fun s : Fin (n + k) ↦
        if s.val < n then apply p (zfNat s.val) else rndBinSeqs) j
    change apply b (zfNat j.val) ⊆
      apply (zfFinSeq (n + k) fun s : Fin (n + k) ↦
        if s.val < n then apply p (zfNat s.val) else rndBinSeqs) (zfNat j.val)
    rw [h1]
    by_cases hj : j.val < n
    · simp only [hj, ite_true]
      have h := hsub (zfNat j.val) (index_mem ⟨j.val, hj⟩)
      rwa [apply_dropLast hbf (index_mem ⟨j.val, hj⟩)] at h
    · simp only [hj, ite_false]
      exact (mem_sacksP.mp (c.forest.sub (apply_mem_codomain hbf hi))).2.1

/-- `ω₁` is preserved by every `T.order n`. -/
theorem aleph1_eq (T : StrongThetaTower M X) {n : ℕ} (hG : IsGeneric (T.order n) G) :
    aleph1In (M.extend (T.order n) hG).carrier = aleph1In M.carrier :=
  T.toFullThetaTower.aleph1_eq hG

/-- `TraceCCC` holds in every `T.order n`-generic extension. -/
theorem traceCCC (T : StrongThetaTower M X) {n : ℕ} (hG : IsGeneric (T.order n) G) :
    TraceCCC (M.extend (T.order n) hG).carrier X :=
  T.toFullThetaTower.traceCCC hG

/-- Helper: membership in `belowPoset P hB`. -/
private theorem mem_belowPoset' {P : ForcingPoset M.carrier} {B x : ZFSet.{u}}
    {hB : B ∈ P.P} :
    x ∈ (belowPoset P hB).P ↔ x ∈ P.P ∧ P.Le x B := by
  change x ∈ ZFSet.sep (fun p ↦ P.Le p B) P.P ↔ _
  exact ZFSet.mem_sep

/-- Helper: evaluating `belowGraph` agrees with the underlying graph `g`. -/
private theorem apply_belowGraph' {P Q : ForcingPoset M.carrier} {g q₀ x : ZFSet.{u}}
    (hπ : HasProjection P Q g) (hq₀ : q₀ ∈ Q.P)
    (hx : x ∈ (belowPoset Q hq₀).P) :
    apply (belowGraph P Q g hq₀ hπ) x = apply g x := by
  let PB := belowPoset P (apply_mem_codomain hπ.func hq₀)
  let QB := belowPoset Q hq₀
  have hfunc : ZFSet.IsFunc QB.P PB.P (belowGraph P Q g hq₀ hπ) := by
    refine ⟨Filling.pairSep_subset, fun y hy ↦ ?_⟩
    obtain ⟨hyQ, hyq⟩ := mem_belowPoset'.mp hy
    exact ⟨apply g y, Filling.pair_mem_pairSep.mpr ⟨hy, mem_belowPoset'.mpr
      ⟨apply_mem_codomain hπ.func hyQ, hπ.mono y hyQ q₀ hq₀ hyq⟩, rfl⟩,
      fun _ hz ↦ (Filling.pair_mem_pairSep.mp hz).2.2⟩
  obtain ⟨hxQ, hxq⟩ := mem_belowPoset'.mp hx
  exact apply_eq_of_mem (isFunction_of_isFunc hfunc)
    (Filling.pair_mem_pairSep.mpr ⟨hx, mem_belowPoset'.mpr
      ⟨apply_mem_codomain hπ.func hxQ, hπ.mono x hxQ q₀ hq₀ hxq⟩, rfl⟩)

/-- Helper: transport `belowPoset` membership along `a = b`. -/
private theorem mem_below_cast {P : ℕ → ForcingPoset M.carrier} {a b : ℕ} (he : a = b)
    {x q : ZFSet.{u}} {ha : q ∈ (P a).P} {hb : q ∈ (P b).P} :
    x ∈ (belowPoset (P a) ha).P ↔ x ∈ (belowPoset (P b) hb).P := by
  subst he; rfl

/-- Helper: transport `belowPoset` ordering along `a = b`. -/
private theorem le_below_cast {P : ℕ → ForcingPoset M.carrier} {a b : ℕ} (he : a = b)
    {x y q : ZFSet.{u}} {ha : q ∈ (P a).P} {hb : q ∈ (P b).P} :
    (belowPoset (P a) ha).Le x y ↔ (belowPoset (P b) hb).Le x y := by
  subst he; rfl

/-- Shift a `StrongThetaTower M X` across a Case 2 `C_l ↾ B` step below any
condition `q₀ ∈ (T.order l).P`. Zero permutations needed! -/
@[nolint defsWithUnderscore]
def shift_borel (T : StrongThetaTower M X) (hX : X ∈ M.carrier) (l : ℕ)
    {q₀ : ZFSet.{u}} (hq₀ : q₀ ∈ (T.order l).P) : StrongThetaTower M X :=
  let q : ℕ → ZFSet.{u} := fun n ↦ T.embed l n q₀
  have hq : ∀ n, q n ∈ (T.order (l + n)).P := fun n ↦ T.embed_mem l n q₀ hq₀
  have hproj_q : ∀ n k, apply (T.forget (l + n) k) (q (n + k)) = q n := by
    intro n k
    change apply (T.forget (l + n) k) (T.embed l (n + k) q₀) = T.embed l n q₀
    rw [T.embed_add l n k q₀ hq₀]
    exact T.forget_embed (l + n) k _ (hq n)
  have honto : ∀ n k, ∀ p ∈ (T.order (l + n)).P, (T.order (l + n)).Le p (q n) →
      ∃ r ∈ (T.order ((l + n) + k)).P,
        (T.order ((l + n) + k)).Le r (q (n + k)) ∧
        apply (T.forget (l + n) k) r = p := by
    intro n k p hp hle
    refine ⟨T.embed (l + n) k p, T.embed_mem (l + n) k p hp, ?_,
      T.forget_embed (l + n) k p hp⟩
    change (T.order ((l + n) + k)).Le (T.embed (l + n) k p) (T.embed l (n + k) q₀)
    rw [T.embed_add l n k q₀ hq₀]
    exact T.embed_mono (l + n) k p (q n) hle
  have hpull_cone : ∀ n k, ∀ b ∈ (T.order ((l + n) + k)).P,
      (T.order (l + n)).Le (apply (T.forget (l + n) k) b) (q n) →
      (T.order ((l + n) + k)).Le b (q (n + k)) := by
    intro n k b hb hle
    change (T.order ((l + n) + k)).Le b (T.embed l (n + k) q₀)
    rw [T.embed_add l n k q₀ hq₀]
    exact T.pull_cone (l + n) k b (q n) hb (hq n) hle
  { toFullThetaTower := T.toFullThetaTower.shift_borel hX l q hq hproj_q honto hpull_cone
    embed := fun n k p ↦ T.embed (l + n) k p
    embed_mem := fun n k p hp ↦ by
      have hp' := mem_belowPoset'.mp (show p ∈ (belowPoset (T.order (l + n)) (hq n)).P from hp)
      have hm : T.embed (l + n) k p ∈ (T.order ((l + n) + k)).P :=
        T.embed_mem (l + n) k p hp'.1
      have hle : (T.order ((l + n) + k)).Le (T.embed (l + n) k p) (q (n + k)) := by
        have h := T.embed_mono (l + n) k p (q n) hp'.2
        rwa [← T.embed_add l n k q₀ hq₀] at h
      have hq'P : q (n + k) ∈ (T.order ((l + n) + k)).P := by
        rw [Nat.add_assoc]; exact hq (n + k)
      exact (mem_below_cast (P := T.order) (Nat.add_assoc l n k) (ha := hq'P)
        (hb := hq (n + k))).mp (mem_belowPoset'.mpr ⟨hm, hle⟩)
    embed_mono := fun n k p p' hle ↦ by
      have h := belowPoset_le.mp (show (belowPoset (T.order (l + n)) (hq n)).Le p p' from hle)
      have h1 : (T.order ((l + n) + k)).Le (T.embed (l + n) k p) (T.embed (l + n) k p') :=
        T.embed_mono (l + n) k p p' h.1
      have h2 : (T.order ((l + n) + k)).Le (T.embed (l + n) k p) (q (n + k)) := by
        have := T.embed_mono (l + n) k p (q n) h.2.1
        rwa [← T.embed_add l n k q₀ hq₀] at this
      have h3 : (T.order ((l + n) + k)).Le (T.embed (l + n) k p') (q (n + k)) := by
        have := T.embed_mono (l + n) k p' (q n) h.2.2
        rwa [← T.embed_add l n k q₀ hq₀] at this
      have hq'P : q (n + k) ∈ (T.order ((l + n) + k)).P := by
        rw [Nat.add_assoc]; exact hq (n + k)
      exact (le_below_cast (P := T.order) (Nat.add_assoc l n k) (ha := hq'P)
        (hb := hq (n + k))).mp (belowPoset_le.mpr ⟨h1, h2, h3⟩)
    embed_def := fun n k ↦ by
      have hBm := (belowPoset (T.order (l + n)) (hq n)).P_mem
      have hd := T.embed_def (l + n) k
      have h' : Definable2 M.carrier fun p r ↦
          p ∈ (belowPoset (T.order (l + n)) (hq n)).P ∧
          (p ∈ (T.order (l + n)).P ∧ r = T.embed (l + n) k p) := by zfdef [hd]
      exact h'.of_iff fun ρ _ ↦
        ⟨fun ⟨hb, _, he⟩ ↦ ⟨hb, he⟩,
         fun ⟨hb, he⟩ ↦ ⟨hb, ((mem_belowPoset' (hB := hq n)).mp hb).1, he⟩⟩
    embed_add := fun n k r p hp ↦ by
      have h1 : p ∈ (T.order (l + n)).P :=
        (mem_belowPoset'.mp (show p ∈ (belowPoset (T.order (l + n)) (hq n)).P from hp)).1
      have h := T.embed_add (l + n) k r p h1
      have heq : (l + n) + k = l + (n + k) := Nat.add_assoc l n k
      change T.embed (l + n) (k + r) p = T.embed (l + (n + k)) r (T.embed (l + n) k p)
      rwa [heq] at h
    forget_embed := fun n k p hp ↦ by
      have hp' := mem_belowPoset'.mp (show p ∈ (belowPoset (T.order (l + n)) (hq n)).P from hp)
      have hq'P : q (n + k) ∈ (T.order ((l + n) + k)).P := by
        rw [Nat.add_assoc]; exact hq (n + k)
      have hle_emb : (T.order ((l + n) + k)).Le (T.embed (l + n) k p) (q (n + k)) := by
        have h := T.embed_mono (l + n) k p (q n) hp'.2
        rwa [← T.embed_add l n k q₀ hq₀] at h
      have hmem_emb : T.embed (l + n) k p ∈ (belowPoset (T.order ((l + n) + k)) hq'P).P :=
        mem_belowPoset'.mpr ⟨T.embed_mem (l + n) k p hp'.1, hle_emb⟩
      change apply (belowGraph (T.order (l + n)) (T.order ((l + n) + k))
        (T.forget (l + n) k) hq'P (T.proj (l + n) k)) (T.embed (l + n) k p) = p
      rw [apply_belowGraph' (T.proj (l + n) k) hq'P hmem_emb]
      exact T.forget_embed (l + n) k p hp'.1
    pull_cone := fun n k b p hb hp hle ↦ by
      have hq'P : q (n + k) ∈ (T.order ((l + n) + k)).P := by
        rw [Nat.add_assoc]; exact hq (n + k)
      have hb_cast : b ∈ (belowPoset (T.order ((l + n) + k)) hq'P).P :=
        (mem_below_cast (P := T.order) (Nat.add_assoc l n k) (ha := hq'P)
          (hb := hq (n + k))).mpr hb
      have hb' := mem_belowPoset'.mp hb_cast
      have hp' := mem_belowPoset'.mp (show p ∈ (belowPoset (T.order (l + n)) (hq n)).P from hp)
      have happ := apply_belowGraph' (T.proj (l + n) k) hq'P hb_cast
      have hgb_le : (T.order (l + n)).Le (apply (T.forget (l + n) k) b) p := by
        have h : (T.order (l + n)).Le
            (apply (belowGraph (T.order (l + n)) (T.order ((l + n) + k))
              (T.forget (l + n) k) hq'P (T.proj (l + n) k)) b) p :=
          (belowPoset_le.mp (show (belowPoset (T.order (l + n)) (hq n)).Le _ p from hle)).1
        rwa [happ] at h
      have hb_emb : (T.order ((l + n) + k)).Le b (T.embed (l + n) k p) :=
        T.pull_cone (l + n) k b p hb'.1 hp'.1 hgb_le
      have hemb_q : (T.order ((l + n) + k)).Le (T.embed (l + n) k p) (q (n + k)) := by
        have h := T.embed_mono (l + n) k p (q n) hp'.2
        rwa [← T.embed_add l n k q₀ hq₀] at h
      exact (le_below_cast (P := T.order) (Nat.add_assoc l n k) (ha := hq'P)
        (hb := hq (n + k))).mp (belowPoset_le.mpr ⟨hb_emb, hb'.2, hemb_q⟩) }

/-! ### Product decomposition for `b3ProdPoset P R` -/

/-- Left-factor projection of a generic filter on `b3ProdPoset P R`. -/
def b3Fst (H : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { p | ∃ r, ZFSet.pair p r ∈ H }

/-- Right-factor projection of a generic filter on `b3ProdPoset P R`. -/
def b3Snd (H : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { r | ∃ p, ZFSet.pair p r ∈ H }

/-- Helper: unpack membership in `b3ProdPoset P R`. -/
private theorem mem_b3Prod_iff {P R : ForcingPoset M.carrier} {p r : ZFSet.{u}} :
    ZFSet.pair p r ∈ (b3ProdPoset P R).P ↔ p ∈ P.P ∧ r ∈ R.P := by
  change ZFSet.pair p r ∈ ZFSet.prod P.P R.P ↔ _
  exact ZFSet.pair_mem_prod

/-- `b3Fst H` is generic for `P` over `M`. -/
theorem b3Prod_fst_generic {P R : ForcingPoset M.carrier}
    (hH : IsGeneric (b3ProdPoset P R) H) :
    IsGeneric P (b3Fst H) := by
  have hsub : b3Fst H ⊆ P.P := fun _ ⟨_, hpr⟩ ↦ (mem_b3Prod_iff.mp (hH.subset hpr)).1
  have hfilt : IsFilter P (b3Fst H) := by
    refine ⟨hsub, ⟨R.one, hH.one_mem⟩, ?_, ?_⟩
    · rintro p q ⟨r, hpr⟩ hqP hpq
      obtain ⟨hpP, hrR⟩ := mem_b3Prod_iff.mp (hH.subset hpr)
      exact ⟨r, hH.upward hpr (mem_b3Prod_iff.mpr ⟨hqP, hrR⟩)
        (b3ProdPoset_le_iff.mpr ⟨hpP, hrR, hqP, hrR, hpq, R.le_refl r hrR⟩)⟩
    · rintro p₁ p₂ ⟨r₁, h₁⟩ ⟨r₂, h₂⟩
      obtain ⟨pr, hprH, hl1, hl2⟩ := hH.directed h₁ h₂
      obtain ⟨p, hpP, r, hrR, rfl⟩ := ZFSet.mem_prod.mp (hH.subset hprH)
      exact ⟨p, ⟨r, hprH⟩, (b3ProdPoset_le_iff.mp hl1).2.2.2.2.1,
        (b3ProdPoset_le_iff.mp hl2).2.2.2.2.1⟩
  refine ⟨hfilt, fun D hDM hDD ↦ ?_⟩
  let D' := ZFSet.prod D R.P
  have hD'M : D' ∈ M.carrier := prod_mem hDM R.P_mem
  have hD'd : (b3ProdPoset P R).IsDense D' := by
    intro pr hpr
    obtain ⟨p, hpP, r, hrR, rfl⟩ := ZFSet.mem_prod.mp hpr
    obtain ⟨d, hdD, hdp⟩ := hDD p hpP
    exact ⟨ZFSet.pair d r, ZFSet.pair_mem_prod.mpr ⟨hdD, hrR⟩,
      b3ProdPoset_le_iff.mpr ⟨hdp.mem_left, hrR, hpP, hrR, hdp, R.le_refl r hrR⟩⟩
  obtain ⟨pr, hprH, hprD'⟩ := hH.meets_dense D' hD'M hD'd
  obtain ⟨p, hpD, r, -, rfl⟩ := ZFSet.mem_prod.mp hprD'
  exact ⟨p, ⟨r, hprH⟩, hpD⟩

/-- `b3Snd H` is generic for `R` over `M[b3Fst H]`. -/
theorem b3Prod_snd_generic {P R : ForcingPoset M.carrier}
    (hH : IsGeneric (b3ProdPoset P R) H) :
    IsGeneric (R.lift (N := (M.extend P (b3Prod_fst_generic hH)).carrier)
        (subset_genericExtension P (b3Prod_fst_generic hH).one_mem))
      (b3Snd H) := by
  let hG := b3Prod_fst_generic hH
  let W := (M.extend P hG).carrier
  have hsub : M.carrier ⊆ W := subset_genericExtension P hG.one_mem
  have hfilt : IsFilter (R.lift (N := W) hsub) (b3Snd H) := by
    refine ⟨fun _ ⟨_, hpr⟩ ↦ (mem_b3Prod_iff.mp (hH.subset hpr)).2,
      ⟨P.one, hH.one_mem⟩, ?_, ?_⟩
    · rintro r s ⟨p, hpr⟩ hsR hrs
      obtain ⟨hpP, hrR⟩ := mem_b3Prod_iff.mp (hH.subset hpr)
      exact ⟨p, hH.upward hpr (mem_b3Prod_iff.mpr ⟨hpP, hsR⟩)
        (b3ProdPoset_le_iff.mpr ⟨hpP, hrR, hpP, hsR, P.le_refl p hpP, hrs⟩)⟩
    · rintro r₁ r₂ ⟨p₁, h₁⟩ ⟨p₂, h₂⟩
      obtain ⟨pr, hprH, hl1, hl2⟩ := hH.directed h₁ h₂
      obtain ⟨p, hpP, r, hrR, rfl⟩ := ZFSet.mem_prod.mp (hH.subset hprH)
      exact ⟨r, ⟨p, hprH⟩, (b3ProdPoset_le_iff.mp hl1).2.2.2.2.2,
        (b3ProdPoset_le_iff.mp hl2).2.2.2.2.2⟩
  refine ⟨hfilt, fun D hDW hDD ↦ ?_⟩
  obtain ⟨τ, hτM, hτN, rfl⟩ := hDW
  have hTM := TransitiveModel.trans (M := M.carrier)
  have hPm := P.P_mem; have hRm := R.P_mem
  have hPlem := P.le_mem; have hRlem := R.le_mem
  let Φ (p r : ZFSet.{u}) : Prop :=
    ∃ d ∈ R.P, R.Le d r ∧ ForcesMem P p (check P.one d) τ
  have h_fm : Definable3 M.carrier fun p d σ ↦ ForcesMem P p d σ :=
    ((definable3_forcesMem P).reindex (fun | 0 => 0 | 1 => 1 | _ => 2)).of_iff
      fun _ _ ↦ Iff.rfl
  have h_ck : Definable2 M.carrier fun c d ↦ c = check P.one d :=
    ((definable2_check P.one_mem).reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have h_cm : ∀ d ∈ M.carrier, check P.one d ∈ M.carrier :=
    fun _ hd ↦ check_mem P.one_mem hd
  have hΦ : Definable2 M.carrier Φ := by
    unfold Φ; zfdef [h_fm, h_ck, h_cm, CapturePatterns.le_def R]
  let D' := ZFSet.sep (fun pr ↦ ∃ p ∈ P.P, ∃ r ∈ R.P, pr = ZFSet.pair p r ∧
    (ForcesMem P p (check P.one r) τ ∨ ∀ q ∈ P.P, P.Le q p → ¬ Φ q r)) (b3ProdPoset P R).P
  have hD'M : D' ∈ M.carrier := sep_mem_of_definable
    (by zfdef [h_fm, h_ck, h_cm, hΦ, CapturePatterns.le_def P]) (b3ProdPoset P R).P_mem
  have hD'd : (b3ProdPoset P R).IsDense D' := by
    intro pr hpr
    obtain ⟨p, hpP, r, hrR, rfl⟩ := ZFSet.mem_prod.mp hpr
    by_cases h : ∃ q ∈ P.P, P.Le q p ∧ Φ q r
    · obtain ⟨q, hqP, hqp, d, hdR, hdr, hf⟩ := h
      exact ⟨ZFSet.pair q d, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hqP, hdR⟩,
        q, hqP, d, hdR, rfl, .inl hf⟩,
        b3ProdPoset_le_iff.mpr ⟨hqP, hdR, hpP, hrR, hqp, hdr⟩⟩
    · push Not at h
      exact ⟨ZFSet.pair p r, ZFSet.mem_sep.mpr ⟨hpr, p, hpP, r, hrR, rfl, .inr h⟩,
        (b3ProdPoset P R).le_refl _ hpr⟩
  obtain ⟨pr, hprH, hprD'⟩ := hH.meets_dense D' hD'M hD'd
  obtain ⟨-, p, hpP, r, hrR, rfl, hcase⟩ := ZFSet.mem_sep.mp hprD'
  rcases hcase with hfm | hno
  · have hmem : r ∈ val (b3Fst H) τ := by
      have hpG : p ∈ b3Fst H := ⟨r, hprH⟩
      have h := (forcesMem_iff_forall_generic M P hpP (check_mem P.one_mem (hTM hRm hrR)) hτM
        (isName_check P.one_mem_P r) hτN).mp hfm (b3Fst H) hG hpG
      rwa [val_check hG.one_mem] at h
    exact ⟨r, ⟨p, hprH⟩, hmem⟩
  · exfalso
    obtain ⟨d, hdD, hdr⟩ := hDD r hrR
    have hdR : d ∈ R.P := hdr.mem_left
    have hmem : val (b3Fst H) (check P.one d) ∈ val (b3Fst H) τ := by
      rwa [val_check hG.one_mem]
    obtain ⟨q₀, hq₀G, hfq₀⟩ :=
      (truth_mem hG (check_mem P.one_mem (hTM hRm hdR)) hτM
        (isName_check P.one_mem_P d) hτN).mp hmem
    obtain ⟨q, hqG, hqp, hqq₀⟩ := hG.directed (⟨r, hprH⟩ : p ∈ b3Fst H) hq₀G
    exact hno q (hG.subset hqG) hqp ⟨d, hdR, hdr, hfq₀.mono hqq₀⟩

/-- A generic filter on `b3ProdPoset P R` equals the Cartesian product of its
two projections. -/
theorem b3Prod_eq_prod {P R : ForcingPoset M.carrier}
    (hH : IsGeneric (b3ProdPoset P R) H) :
    ∀ p r, ZFSet.pair p r ∈ H ↔ p ∈ b3Fst H ∧ r ∈ b3Snd H := by
  intro p r
  constructor
  · intro hpr; exact ⟨⟨r, hpr⟩, ⟨p, hpr⟩⟩
  · rintro ⟨⟨r₀, h₁⟩, ⟨p₀, h₂⟩⟩
    obtain ⟨pr, hprH, hl1, hl2⟩ := hH.directed h₁ h₂
    obtain ⟨a, haP, b, hbR, rfl⟩ := ZFSet.mem_prod.mp (hH.subset hprH)
    have hpP := (mem_b3Prod_iff.mp (hH.subset h₁)).1
    have hrR := (mem_b3Prod_iff.mp (hH.subset h₂)).2
    exact hH.upward hprH (mem_b3Prod_iff.mpr ⟨hpP, hrR⟩)
      (b3ProdPoset_le_iff.mpr ⟨haP, hbR, hpP, hrR,
        (b3ProdPoset_le_iff.mp hl1).2.2.2.2.1,
        (b3ProdPoset_le_iff.mp hl2).2.2.2.2.2⟩)

/-- The generic extension by `b3ProdPoset P R` coincides with the two-step
extension by `P` followed by `R`. -/
theorem b3Prod_extension {P R : ForcingPoset M.carrier}
    (hH : IsGeneric (b3ProdPoset P R) H) :
    (M.extend (b3ProdPoset P R) hH).carrier =
      ((M.extend P (b3Prod_fst_generic hH)).extend
        (R.lift (N := (M.extend P (b3Prod_fst_generic hH)).carrier)
          (subset_genericExtension P (b3Prod_fst_generic hH).one_mem))
        (b3Prod_snd_generic hH)).carrier := by
  let hG := b3Prod_fst_generic hH
  let hK := b3Prod_snd_generic hH
  let V := (M.extend (b3ProdPoset P R) hH).carrier
  let W := (M.extend P hG).carrier
  let WK := ((M.extend P hG).extend
    (R.lift (N := W) (subset_genericExtension P hG.one_mem)) hK).carrier
  have hsubMV : M.carrier ⊆ V := subset_genericExtension _ hH.one_mem
  have hsubMW : M.carrier ⊆ W := subset_genericExtension P hG.one_mem
  have hsubWK : W ⊆ WK := subset_genericExtension _ hK.one_mem
  have h1 : V ⊆ WK := by
    refine genericExtension_subset_of_mem _ hH.subset (fun _ hm ↦ hsubWK (hsubMW hm)) ?_
    have heq : genericSet (b3ProdPoset P R) H =
        ZFSet.prod (genericSet P (b3Fst H))
          (genericSet (R.lift (N := W) hsubMW) (b3Snd H)) := by
      ext z
      rw [mem_genericSet hH.subset, ZFSet.mem_prod]
      constructor
      · intro hz
        obtain ⟨p, -, r, -, rfl⟩ := ZFSet.mem_prod.mp (hH.subset hz)
        exact ⟨p, (mem_genericSet hG.subset).mpr ⟨r, hz⟩,
          r, (mem_genericSet hK.subset).mpr ⟨p, hz⟩, rfl⟩
      · rintro ⟨p, hp, r, hr, rfl⟩
        exact (b3Prod_eq_prod hH p r).mpr
          ⟨(mem_genericSet hG.subset).mp hp, (mem_genericSet hK.subset).mp hr⟩
    rw [heq]
    exact prod_mem (hsubWK (genericSet_mem_genericExtension P hG.toIsFilter))
      (genericSet_mem_genericExtension _ hK.toIsFilter)
  have h2 : W ⊆ V := by
    refine genericExtension_subset_of_mem _ hG.subset hsubMV ?_
    have heq : genericSet P (b3Fst H) =
        ZFSet.sep (fun p ↦ ∃ r ∈ R.P, ZFSet.pair p r ∈ genericSet (b3ProdPoset P R) H) P.P := by
      ext p
      rw [mem_genericSet hG.subset, ZFSet.mem_sep]
      constructor
      · rintro ⟨r, hpr⟩
        exact ⟨(mem_b3Prod_iff.mp (hH.subset hpr)).1,
          r, (mem_b3Prod_iff.mp (hH.subset hpr)).2, (mem_genericSet hH.subset).mpr hpr⟩
      · rintro ⟨-, r, -, hpr⟩
        exact ⟨r, (mem_genericSet hH.subset).mp hpr⟩
    rw [heq]
    have hGm := genericSet_mem_genericExtension _ hH.toIsFilter
    have hTV := TransitiveModel.trans (M := V)
    have hNV := TransitiveModel.nonempty (M := V)
    have hdef : Definable1 V fun p ↦
        ∃ r ∈ R.P, ZFSet.pair p r ∈ genericSet (b3ProdPoset P R) H :=
      (DefinablePred.bex_const hTV (hsubMV R.P_mem)
        (Delta0Pred.pair_mem_const hTV hNV hGm 1 0).toDefinable).of_iff fun _ _ ↦ Iff.rfl
    exact sep_mem_of_definable (M := V) hdef (hsubMV P.P_mem)
  have h3 : WK ⊆ V := by
    refine genericExtension_subset_of_mem _ hK.subset h2 ?_
    have heq : genericSet (R.lift (N := W) hsubMW) (b3Snd H) =
        ZFSet.sep (fun r ↦ ∃ p ∈ P.P, ZFSet.pair p r ∈ genericSet (b3ProdPoset P R) H) R.P := by
      ext r
      rw [mem_genericSet hK.subset, ZFSet.mem_sep]
      constructor
      · rintro ⟨p, hpr⟩
        exact ⟨(mem_b3Prod_iff.mp (hH.subset hpr)).2,
          p, (mem_b3Prod_iff.mp (hH.subset hpr)).1, (mem_genericSet hH.subset).mpr hpr⟩
      · rintro ⟨-, p, -, hpr⟩
        exact ⟨p, (mem_genericSet hH.subset).mp hpr⟩
    rw [heq]
    have hGm := genericSet_mem_genericExtension _ hH.toIsFilter
    have hTV := TransitiveModel.trans (M := V)
    have hNV := TransitiveModel.nonempty (M := V)
    have hdef : Definable1 V fun r ↦
        ∃ p ∈ P.P, ZFSet.pair p r ∈ genericSet (b3ProdPoset P R) H :=
      (DefinablePred.bex_const hTV (hsubMV P.P_mem)
        (Delta0Pred.pair_mem_const hTV hNV hGm 0 1).toDefinable).of_iff fun _ _ ↦ Iff.rfl
    exact sep_mem_of_definable (M := V) hdef (hsubMV R.P_mem)
  exact Set.Subset.antisymm h1 h3

/-- Helper: right-padding a condition of `b3ProdPoset P R` in the first factor. -/
def prodEmbed (e : ZFSet.{u} → ZFSet.{u}) (pr : ZFSet.{u}) : ZFSet.{u} :=
  let _ := Classical.propDecidable (∃ p r : ZFSet.{u}, pr = ZFSet.pair p r)
  if h : ∃ p r : ZFSet.{u}, pr = ZFSet.pair p r then
    ZFSet.pair (e (Classical.choose h)) (Classical.choose (Classical.choose_spec h))
  else pr

theorem prodEmbed_pair (e : ZFSet.{u} → ZFSet.{u}) (p r : ZFSet.{u}) :
    prodEmbed e (ZFSet.pair p r) = ZFSet.pair (e p) r := by
  have hex : ∃ a b : ZFSet.{u}, ZFSet.pair p r = ZFSet.pair a b := ⟨p, r, rfl⟩
  unfold prodEmbed
  dsimp only
  rw [dite_eq_left hex]
  have hspec := Classical.choose_spec (Classical.choose_spec hex)
  obtain ⟨he1, he2⟩ := ZFSet.pair_inj.mp hspec
  exact congrArg₂ ZFSet.pair (congrArg e he1.symm) he2.symm

/-- Multiplying a `StrongThetaTower M X` on the right by a fixed ground poset
`R` that stays ccc and preserves `FixedCounts` over every `T.order n`-generic
extension yields a complete `StrongThetaTower M X` (Case 1 Souslin tree!). -/
@[nolint defsWithUnderscore]
def prod_fixed (T : StrongThetaTower M X) (hX : X ∈ M.carrier) (R : ForcingPoset M.carrier)
    (hRccc : ∀ n, ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (T.order n) G),
      HasCCC (M.extend (T.order n) hG).carrier
        (R.lift (N := (M.extend (T.order n) hG).carrier)
          (subset_genericExtension _ hG.one_mem)))
    (hRfix : ∀ n, ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (T.order n) G),
      ∀ (K : Set ZFSet.{u})
        (hK : IsGeneric (R.lift (N := (M.extend (T.order n) hG).carrier)
          (subset_genericExtension _ hG.one_mem)) K),
      FixedCounts (M.extend (T.order n) hG).carrier
        ((M.extend (T.order n) hG).extend _ hK).carrier) :
    StrongThetaTower M X where
  order n := b3ProdPoset (T.order n) R
  forget n k := prodLeftGraph (T.order n) (T.order (n + k)) R (T.forget n k)
  ccc n := b3ProdPoset_ccc_of_thin (T.ccc n) (hRccc n)
  proj n k := hasProjection_prod_left (T.proj n k) R
  quotient n H hH k := by
    let P := T.order n
    let Q := T.order (n + k)
    let g := T.forget n k
    let hπ := T.proj n k
    let PR := b3ProdPoset P R
    let QR := b3ProdPoset Q R
    let gR := prodLeftGraph P Q R g
    let hπR := hasProjection_prod_left hπ R
    let hG := b3Prod_fst_generic hH
    let hK := b3Prod_snd_generic hH
    let W := (M.extend P hG).carrier
    let V := (M.extend PR hH).carrier
    have hVeq : V = ((M.extend P hG).extend
        (R.lift (N := W) (subset_genericExtension P hG.one_mem)) hK).carrier := b3Prod_extension hH
    have hEqM : M.extend PR hH = (M.extend P hG).extend
        (R.lift (N := W) (subset_genericExtension P hG.one_mem)) hK := model_eq hVeq
    have hfix : FixedCounts W V := by
      have hf := hRfix n (b3Fst H) hG (b3Snd H) hK
      exact ⟨hVeq.symm ▸ hf.sub, fun A hA Y hY hYA hYc ↦ hf.old A hA Y (hVeq ▸ hY) hYA (hVeq ▸ hYc)⟩
    have hsubMW : M.carrier ⊆ W := subset_genericExtension P hG.one_mem
    have hsubMV : M.carrier ⊆ V := subset_genericExtension PR hH.one_mem
    have hk := zfNat_mem_omega.{u} k
    have hPos_eq : positives V X (zfNat k) = positives W X (zfNat k) := by
      ext A
      rw [mem_positives, mem_positives, hfix.borel_eq (hsubMW hX) hk,
        hfix.positive_iff (hsubMW hX) hk]
    obtain ⟨e₀, he₀m, he₀f, hcomp₀⟩ := T.quotient n (b3Fst H) hG k
    have happ_gR {q r : ZFSet.{u}} (hq : q ∈ Q.P) (hr : r ∈ R.P) :
        apply gR (ZFSet.pair q r) = ZFSet.pair (apply g q) r :=
      apply_eq_of_mem (isFunction_of_isFunc hπR.func)
        (Filling.pair_mem_pairSep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hr⟩,
          ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hπ.func hq, hr⟩,
          q, hq, r, hr, rfl, rfl⟩)
    let Pos := positives V X (zfNat k)
    let QC := quotientCarrier PR QR gR H
    have hPos_m : Pos ∈ V :=
      positives_mem (hsubMV hX) (hsubMV (TransitiveModel.trans omega_mem hk))
    have hQC_m : QC ∈ V := (quotientPoset PR QR gR hπR hH).P_mem
    have he₀mV : e₀ ∈ V := hfix.sub he₀m
    have hR1m : R.one ∈ V := hsubMV R.one_mem
    have hTV := TransitiveModel.trans (M := V)
    have hNV := TransitiveModel.nonempty (M := V)
    let e := ZFSet.pairSep (fun A pr ↦ pr = ZFSet.pair (apply e₀ A) R.one) Pos QC
    have he_m : e ∈ V :=
      pairSep_mem (by zfdef [def_app, app_mem]) hPos_m hQC_m
    have he_mem_QC : ∀ A ∈ Pos, ZFSet.pair (apply e₀ A) R.one ∈ QC := by
      intro A hA
      have hA' : A ∈ positives W X (zfNat k) := hPos_eq ▸ hA
      obtain ⟨hqQ, hqg⟩ := (mem_quotientCarrier (hπ := hπ) hG).mp (apply_mem_codomain he₀f hA')
      refine (mem_quotientCarrier (hπ := hπR) hH).mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hqQ, R.one_mem_P⟩, ?_⟩
      rw [happ_gR hqQ R.one_mem_P]
      exact (b3Prod_eq_prod hH _ R.one).mpr ⟨hqg, ⟨P.one, hH.one_mem⟩⟩
    have he_f : ZFSet.IsFunc Pos QC e := by
      refine ⟨Filling.pairSep_subset, fun A hA ↦ ?_⟩
      exact ⟨ZFSet.pair (apply e₀ A) R.one,
        Filling.pair_mem_pairSep.mpr ⟨hA, he_mem_QC A hA, rfl⟩,
        fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩
    have he_app {A : ZFSet.{u}} (hA : A ∈ Pos) : apply e A = ZFSet.pair (apply e₀ A) R.one :=
      apply_eq_of_mem (isFunction_of_isFunc he_f)
        (Filling.pair_mem_pairSep.mpr ⟨hA, he_mem_QC A hA, rfl⟩)
    refine ⟨e, he_m, he_f, fun A hA B hB hcompat ↦ ?_⟩
    have hA' : A ∈ positives W X (zfNat k) := hPos_eq ▸ hA
    have hB' : B ∈ positives W X (zfNat k) := hPos_eq ▸ hB
    obtain ⟨pr, hprQC, hleA, hleB⟩ := hcompat
    obtain ⟨hprQR, hprg⟩ := (mem_quotientCarrier (hπ := hπR) hH).mp hprQC
    obtain ⟨q, hqQ, r, hrR, rfl⟩ := ZFSet.mem_prod.mp hprQR
    rw [happ_gR hqQ hrR] at hprg
    have hq_QC : q ∈ quotientCarrier P Q g (b3Fst H) :=
      (mem_quotientCarrier (hπ := hπ) hG).mpr ⟨hqQ, ⟨r, hprg⟩⟩
    have hle1 := (b3ProdPoset_le_iff.mp
      ((he_app hA) ▸ ((quotientPoset_le (hπ := hπR) hH).mp hleA).1)).2.2.2.2.1
    have hle2 := (b3ProdPoset_le_iff.mp
      ((he_app hB) ▸ ((quotientPoset_le (hπ := hπR) hH).mp hleB).1)).2.2.2.2.1
    have hposW := hcomp₀ A hA' B hB' ⟨q, hq_QC,
      (quotientPoset_le (hπ := hπ) hG).mpr ⟨hle1, hq_QC, apply_mem_codomain he₀f hA'⟩,
      (quotientPoset_le (hπ := hπ) hG).mpr ⟨hle2, hq_QC, apply_mem_codomain he₀f hB'⟩⟩
    exact (hfix.positive_iff (hsubMW hX) hk).mpr hposW
  embed n k := prodEmbed (T.embed n k)
  embed_mem n k pr hpr := by
    obtain ⟨p, hp, r, hr, rfl⟩ := ZFSet.mem_prod.mp hpr
    rw [prodEmbed_pair]
    exact ZFSet.pair_mem_prod.mpr ⟨T.embed_mem n k p hp, hr⟩
  embed_mono n k pr₁ pr₂ hle := by
    obtain ⟨pr₁', h1', pr₂', h2', he⟩ :=
      ZFSet.mem_prod.mp ((b3ProdPoset (T.order n) R).le_subset hle)
    obtain ⟨p₁, hp₁, r₁, hr₁, rfl⟩ := ZFSet.mem_prod.mp h1'
    obtain ⟨p₂, hp₂, r₂, hr₂, rfl⟩ := ZFSet.mem_prod.mp h2'
    obtain ⟨he₁, he₂⟩ := ZFSet.pair_inj.mp he
    rw [he₁, he₂]
    rw [he₁, he₂] at hle
    obtain ⟨-, -, -, -, h1, h2⟩ := b3ProdPoset_le_iff.mp hle
    rw [prodEmbed_pair, prodEmbed_pair]
    exact b3ProdPoset_le_iff.mpr ⟨T.embed_mem n k p₁ hp₁, hr₁,
      T.embed_mem n k p₂ hp₂, hr₂, T.embed_mono n k p₁ p₂ h1, h2⟩
  embed_def n k := by
    have hPm := (T.order n).P_mem
    have hRm := R.P_mem
    have hd := T.embed_def n k
    have hTM := TransitiveModel.trans (M := M.carrier)
    have hNM := TransitiveModel.nonempty (M := M.carrier)
    have h : Definable2 M.carrier fun pr₁ pr₂ ↦
        ∃ p ∈ (T.order n).P, ∃ r ∈ R.P, ∃ q ∈ M.carrier,
          pr₁ = ZFSet.pair p r ∧ (p ∈ (T.order n).P ∧ q = T.embed n k p) ∧
          pr₂ = ZFSet.pair q r := by
      zfdef [hd]
    refine h.of_iff fun ρ _ ↦ ?_
    constructor
    · rintro ⟨p, hp, r, hr, q, -, h1, ⟨-, rfl⟩, h2⟩
      exact ⟨h1 ▸ ZFSet.pair_mem_prod.mpr ⟨hp, hr⟩,
        by rw [h1, h2, prodEmbed_pair]⟩
    · rintro ⟨hmem, heq⟩
      obtain ⟨p, hp, r, hr, h1⟩ := ZFSet.mem_prod.mp hmem
      exact ⟨p, hp, r, hr, T.embed n k p, hTM (T.order (n + k)).P_mem (T.embed_mem n k p hp),
        h1, ⟨hp, rfl⟩, by rw [heq, h1, prodEmbed_pair]⟩
  embed_add n k r pr hpr := by
    obtain ⟨p, hp, s, -, rfl⟩ := ZFSet.mem_prod.mp hpr
    rw [prodEmbed_pair, prodEmbed_pair, prodEmbed_pair, T.embed_add n k r p hp]
  forget_embed n k pr hpr := by
    obtain ⟨p, hp, r, hr, rfl⟩ := ZFSet.mem_prod.mp hpr
    rw [prodEmbed_pair]
    have hf := (hasProjection_prod_left (T.proj n k) R).func
    have happ := apply_eq_of_mem (isFunction_of_isFunc hf)
      (Filling.pair_mem_pairSep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨T.embed_mem n k p hp, hr⟩,
          ZFSet.pair_mem_prod.mpr
            ⟨apply_mem_codomain (T.proj n k).func (T.embed_mem n k p hp), hr⟩,
          T.embed n k p, T.embed_mem n k p hp, r, hr, rfl, rfl⟩)
    rw [happ, T.forget_embed n k p hp]
  pull_cone n k b pr hb hpr hle := by
    obtain ⟨bq, hbq, br, hbr, rfl⟩ := ZFSet.mem_prod.mp hb
    obtain ⟨p, hp, r, hr, rfl⟩ := ZFSet.mem_prod.mp hpr
    have hf := (hasProjection_prod_left (T.proj n k) R).func
    have happ := apply_eq_of_mem (isFunction_of_isFunc hf)
      (Filling.pair_mem_pairSep.mpr ⟨hb,
        ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain (T.proj n k).func hbq, hbr⟩,
        bq, hbq, br, hbr, rfl, rfl⟩)
    rw [happ] at hle
    obtain ⟨-, -, -, -, hl1, hl2⟩ := b3ProdPoset_le_iff.mp hle
    rw [prodEmbed_pair]
    exact b3ProdPoset_le_iff.mpr ⟨hbq, hbr, T.embed_mem n k p hp, hr,
      T.pull_cone n k bq p hbq hp hl1, hl2⟩

end StrongThetaTower

end TopologyByExample.Forcing.CaptureTheta
