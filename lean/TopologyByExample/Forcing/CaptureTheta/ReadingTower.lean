/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.TowerStep
public import TopologyByExample.Forcing.CaptureTheta.ReadCode
public import TopologyByExample.Forcing.CaptureTheta.TreeStep
public import TopologyByExample.Forcing.CaptureTheta.FanTower
public import TopologyByExample.Forcing.CaptureTheta.GuideLift

/-!
# `ReadingTower`: `StrongThetaTower` enriched with ground Borel readings

We enrich `StrongThetaTower M X` with an explicit ground Borel reading
`read : ℕ → ZFSet → ZFSet` mapping each condition `p ∈ (order n).P` to a
ground Borel set `read n p ∈ borel M.carrier X (zfNat (shift + n))`
(with fixed prefix arity `shift : ℕ` so Case 2 `C_l ↾ B` shifts preserve
Borelness identically with zero projection loss):

1. `ReadingTower M X`: `StrongThetaTower M X` + `shift : ℕ` + `read`
   satisfying `read_borel`, `read_pos`, `read_mono`, `read_compat_pos`,
   `read_forget`, `read_embed`, and `read_def`.
2. `ReadingTower.zero' c`: unconditional base reading tower on `J^n`
   using `shift = 0` and `read n p = rectSet c n p` (from `RectBorel`).
3. `ReadingTower.shift_borel`: shifts across any Case 2 `C_l ↾ B` step
   with `shift' = T.shift + l` and `read' n p = T.read (l + n) p` (zero
   Borel-projection loss!).
4. `ReadingTower.tree_step`: lifts across any Case 1 Souslin tree step
   `treeProdPoset` preserving `shift` and reading `(p, s) ↦ T.read n p`.
5. `ReadingTower.ro_fan_step`: lifts across any `L` fan step `roFanTower`
   preserving `shift` and reading a regular-open set `A ∈ roCarrier (FP n)`
   as the Borel set `read n A := ⋃ { T.read n p | (p, s, τ) ∈ A }`
   (reduced to a countable dense antichain by `fanProd_ccc`!).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureWide
open CaptureIteration CaptureFan

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {X p q r s t : ZFSet.{u}}

/-- A `StrongThetaTower M X` enriched with a ground Borel reading of every
condition as a positive Borel subset of `tuples M.carrier X (shift + n)`. -/
structure ReadingTower (M : CTM.{u}) (X : ZFSet.{u}) extends StrongThetaTower M X where
  /-- Fixed prefix arity accumulated from earlier Case 2 `C_l ↾ B` steps. -/
  shift : ℕ
  /-- Ground Borel reading of a condition `p ∈ (order n).P`. -/
  read : ℕ → ZFSet.{u} → ZFSet.{u}
  /-- Every condition reads as a ground Borel set of arity `shift + n`. -/
  read_borel : ∀ n p, p ∈ (order n).P →
    read n p ∈ borel M.carrier X (zfNat (shift + n))
  /-- Every condition reads as a positive Borel set. -/
  read_pos : ∀ n p, p ∈ (order n).P →
    Positive M.carrier X (zfNat (shift + n)) (read n p)
  /-- Refinement implies inclusion of Borel readings. -/
  read_mono : ∀ n p q, (order n).Le p q → read n p ⊆ read n q
  /-- Compatible conditions have positive intersection of readings. -/
  read_compat_pos : ∀ n p q, p ∈ (order n).P → q ∈ (order n).P →
    (order n).Compat p q →
    Positive M.carrier X (zfNat (shift + n)) (read n p ∩ read n q)
  /-- Forgetting the last `k` coordinates projects readings by `dropLast`. -/
  read_forget : ∀ n k q, q ∈ (order (n + k)).P →
    ∀ t ∈ read (n + k) q,
      dropLast (shift + n) t ∈ read n (apply (forget n k) q)
  /-- Right-padding preserves readings on the first `shift + n` coordinates. -/
  read_embed : ∀ n k p, p ∈ (order n).P →
    ∀ t ∈ tuples M.carrier X (zfNat (shift + (n + k))),
      t ∈ read (n + k) (embed n k p) ↔ dropLast (shift + n) t ∈ read n p
  /-- Definability of the Borel reading graph in `M.carrier`. -/
  read_def : ∀ n, Definable2 M.carrier fun p B ↦ p ∈ (order n).P ∧ B = read n p

namespace ReadingTower

/-- Helper: `dropLast` preserves `On` for `c.forest.power`. -/
private theorem on_dropLast_rect {c : Construction M.carrier} {n k : ℕ}
    {q t : ZFSet.{u}} (hq : q ∈ (extraZero c (n + k)).P)
    (ht : t ∈ tuples M.carrier c.X (zfNat (n + k)))
    (hon : On (zfNat (n + k)) t q) :
    On (zfNat n) (dropLast n t) (dropLast n q) := by
  have hqf := c.forest.mem_power.mp hq
  have htf := (mem_tuples c.mem_X (zfNat_mem_omega (n + k))).mp ht
  intro i hi
  obtain ⟨j, rfl⟩ := index_cases hi
  rw [apply_dropLast htf hi, apply_dropLast hqf hi]
  exact hon (zfNat j.val) (index_mem ⟨j.val, by omega⟩)

/-- Helper: `dropLast` of a tuple in `tuples V X (zfNat (n + k))` belongs to
`tuples V X (zfNat n)`. -/
private theorem dropLast_mem_tuples' {V : Set ZFSet.{u}} [TransitiveModel V]
    {X t : ZFSet.{u}} {n k : ℕ} (hX : X ∈ V)
    (ht : t ∈ tuples V X (zfNat (n + k))) :
    dropLast n t ∈ tuples V X (zfNat n) := by
  have htf := (mem_tuples hX (zfNat_mem_omega (n + k))).mp ht
  exact (mem_tuples hX (zfNat_mem_omega n)).mpr (dropLast_func htf)

/-- Helper: `On` on `padRight n k p` depends only on `dropLast n t` and `p`. -/
private theorem on_padRight_iff {c : Construction M.carrier} {n k : ℕ}
    {p t : ZFSet.{u}} (_hp : p ∈ (extraZero c n).P)
    (ht : t ∈ tuples M.carrier c.X (zfNat (n + k))) :
    On (zfNat (n + k)) t (padRight n k p) ↔ On (zfNat n) (dropLast n t) p := by
  have htf := (mem_tuples c.mem_X (zfNat_mem_omega (n + k))).mp ht
  constructor
  · intro hon i hi
    obtain ⟨j, rfl⟩ := index_cases hi
    rw [apply_dropLast htf hi]
    have h := hon (zfNat j.val) (index_mem ⟨j.val, by omega⟩)
    have hval := tuple_apply
      (f := fun s : Fin (n + k) ↦
        if s.val < n then apply p (zfNat s.val) else rndBinSeqs)
      ⟨j.val, by omega⟩
    change InTreeBody (apply t (zfNat j.val))
      (apply (zfFinSeq (n + k) fun s : Fin (n + k) ↦
        if s.val < n then apply p (zfNat s.val) else rndBinSeqs) (zfNat j.val)) at h
    rw [hval] at h
    simpa [j.isLt] using h
  · intro hon i hi
    obtain ⟨j, rfl⟩ := index_cases hi
    have hval := tuple_apply
      (f := fun s : Fin (n + k) ↦
        if s.val < n then apply p (zfNat s.val) else rndBinSeqs) j
    change InTreeBody (apply t (zfNat j.val))
      (apply (zfFinSeq (n + k) fun s : Fin (n + k) ↦
        if s.val < n then apply p (zfNat s.val) else rndBinSeqs) (zfNat j.val))
    rw [hval]
    split_ifs with hj
    · have h := hon (zfNat j.val) (index_mem ⟨j.val, hj⟩)
      rwa [apply_dropLast htf (index_mem ⟨j.val, hj⟩)] at h
    · have hcr := (mem_cantorRealsIn.mp
        (c.points (apply_mem_codomain htf (index_mem j)))).2
      intro w hw _
      exact mem_finSeqs.mpr (mem_finSeqs.mp hw)

/-- `rectSet c n` is definable in `M.carrier`. -/
theorem rectSet_def (c : Construction M.carrier) (n : ℕ) :
    Definable2 M.carrier fun p B ↦ p ∈ (extraZero c n).P ∧ B = rectSet c n p := by
  have hPm := (extraZero c n).P_mem
  have hn : zfNat.{u} n ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega n)
  have hTm := tuples_mem _ c.mem_X _ hn
  have h : Definable2 M.carrier fun p B ↦
      p ∈ (extraZero c n).P ∧ ∀ t ∈ M.carrier,
        t ∈ B ↔ t ∈ tuples M.carrier c.X (zfNat n) ∧ On (zfNat n) t p := by
    zfdef [definable_on]
  exact h.of_iff fun ρ hρ ↦ and_congr_right fun hp ↦ by
    have hpm : ρ 0 ∈ M.carrier := TransitiveModel.trans hPm hp
    have hrm : rectSet c n (ρ 0) ∈ M.carrier := rectSet_mem c hpm
    constructor
    · intro hall
      exact ZFSet.ext fun t ↦ by
        by_cases htM : t ∈ M.carrier
        · exact (hall t htM).trans mem_rectSet.symm
        · exact ⟨fun h' ↦ (htM (TransitiveModel.trans (hρ 1) h')).elim,
            fun h' ↦ (htM (TransitiveModel.trans hrm h')).elim⟩
    · intro he t _; rw [he]; exact mem_rectSet

/-- Unconditional base `ReadingTower M c.X` at cut `0` with `shift = 0` and
`read n p = rectSet c n p`. -/
def zero' (c : Construction M.carrier) : ReadingTower M c.X where
  toStrongThetaTower := StrongThetaTower.zero' c
  shift := 0
  read := fun n p ↦ rectSet c n p
  read_borel := fun n p hp ↦ by
    simpa [Nat.zero_add] using rectSet_borel c hp
  read_pos := fun n p hp ↦ by
    simpa [Nat.zero_add] using rectSet_positive c hp
  read_mono := fun n p q hle ↦ rectSet_mono hle
  read_compat_pos := fun n p q hp hq hc ↦ by
    simpa [Nat.zero_add] using rectSet_inter_positive c hp hq hc
  read_forget := fun n k q hq t ht ↦ by
    simp only [Nat.zero_add] at ht ⊢
    obtain ⟨htT, hon⟩ := mem_rectSet.mp ht
    change dropLast n t ∈ rectSet c n (apply (forgetZero c n k) q)
    rw [apply_forgetZero c hq]
    exact mem_rectSet.mpr ⟨dropLast_mem_tuples' c.mem_X htT, on_dropLast_rect hq htT hon⟩
  read_embed := fun n k p hp t ht ↦ by
    simp only [Nat.zero_add] at ht ⊢
    rw [mem_rectSet, mem_rectSet]
    exact ⟨fun ⟨_, hon⟩ ↦ ⟨dropLast_mem_tuples' c.mem_X ht,
        (on_padRight_iff hp ht).mp hon⟩,
      fun ⟨_, hon⟩ ↦ ⟨ht, (on_padRight_iff hp ht).mpr hon⟩⟩
  read_def := fun n ↦ rectSet_def c n

/-- Helper: transport `borel` membership along an equality of arities. -/
private theorem borel_cast_eq {a b : ℕ} (h : a = b) {B : ZFSet.{u}} :
    B ∈ borel M.carrier X (zfNat a) ↔ B ∈ borel M.carrier X (zfNat b) := by
  subst h; rfl

/-- Helper: transport `Positive` along an equality of arities. -/
private theorem positive_cast_eq {a b : ℕ} (h : a = b) {B : ZFSet.{u}} :
    Positive M.carrier X (zfNat a) B ↔ Positive M.carrier X (zfNat b) B := by
  subst h; rfl

/-- Helper: transport `tuples` membership along an equality of arities. -/
private theorem tuples_cast_eq {a b : ℕ} (h : a = b) {t : ZFSet.{u}} :
    t ∈ tuples M.carrier X (zfNat a) ↔ t ∈ tuples M.carrier X (zfNat b) := by
  subst h; rfl

/-- Helper: transport `dropLast` along an equality of prefix arities. -/
private theorem dropLast_cast_eq {a b : ℕ} (h : a = b) {t : ZFSet.{u}} :
    dropLast a t = dropLast b t := by
  subst h; rfl

/-- Helper: membership in `belowPoset P hB`. -/
private theorem mem_below_iff' {P : ForcingPoset M.carrier} {B x : ZFSet.{u}}
    {hB : B ∈ P.P} :
    x ∈ (belowPoset P hB).P ↔ x ∈ P.P ∧ P.Le x B := by
  change x ∈ ZFSet.sep (fun p ↦ P.Le p B) P.P ↔ _
  exact ZFSet.mem_sep

/-- Helper: evaluating `belowGraph` agrees with `g`. -/
private theorem apply_below_eq' {P Q : ForcingPoset M.carrier} {g q₀ x : ZFSet.{u}}
    (hπ : HasProjection P Q g) (hq₀ : q₀ ∈ Q.P) (hx : x ∈ (belowPoset Q hq₀).P) :
    apply (belowGraph P Q g hq₀ hπ) x = apply g x := by
  let PB := belowPoset P (apply_mem_codomain hπ.func hq₀)
  let QB := belowPoset Q hq₀
  have hfunc : ZFSet.IsFunc QB.P PB.P (belowGraph P Q g hq₀ hπ) := by
    refine ⟨Filling.pairSep_subset, fun y hy ↦ ?_⟩
    obtain ⟨hyQ, hyq⟩ := mem_below_iff'.mp hy
    exact ⟨apply g y, Filling.pair_mem_pairSep.mpr ⟨hy, mem_below_iff'.mpr
      ⟨apply_mem_codomain hπ.func hyQ, hπ.mono y hyQ q₀ hq₀ hyq⟩, rfl⟩,
      fun _ hz ↦ (Filling.pair_mem_pairSep.mp hz).2.2⟩
  obtain ⟨hxQ, hxq⟩ := mem_below_iff'.mp hx
  exact apply_eq_of_mem (isFunction_of_isFunc hfunc)
    (Filling.pair_mem_pairSep.mpr ⟨hx, mem_below_iff'.mpr
      ⟨apply_mem_codomain hπ.func hxQ, hπ.mono x hxQ q₀ hq₀ hxq⟩, rfl⟩)

/-- Shift a `ReadingTower M X` across a Case 2 `C_l ↾ B` step below
`q₀ ∈ (T.order l).P`, setting `shift' := T.shift + l` and
`read' n p := T.read (l + n) p` (zero projection loss!). -/
@[nolint defsWithUnderscore]
def shift_borel (T : ReadingTower M X) (hX : X ∈ M.carrier) (l : ℕ)
    {q₀ : ZFSet.{u}} (hq₀ : q₀ ∈ (T.order l).P) : ReadingTower M X where
  toStrongThetaTower := T.toStrongThetaTower.shift_borel hX l hq₀
  shift := T.shift + l
  read := fun n p ↦ T.read (l + n) p
  read_borel := fun n p hp ↦ by
    have hp' := (mem_below_iff'.mp
      (show p ∈ (belowPoset (T.order (l + n)) (T.embed_mem l n q₀ hq₀)).P from hp)).1
    exact (borel_cast_eq (Nat.add_assoc T.shift l n).symm).mp (T.read_borel (l + n) p hp')
  read_pos := fun n p hp ↦ by
    have hp' := (mem_below_iff'.mp
      (show p ∈ (belowPoset (T.order (l + n)) (T.embed_mem l n q₀ hq₀)).P from hp)).1
    exact (positive_cast_eq (Nat.add_assoc T.shift l n).symm).mp (T.read_pos (l + n) p hp')
  read_mono := fun n p q hle ↦ by
    have hle' := (belowPoset_le.mp
      (show (belowPoset (T.order (l + n)) (T.embed_mem l n q₀ hq₀)).Le p q from hle)).1
    exact T.read_mono (l + n) p q hle'
  read_compat_pos := fun n p q hp hq ⟨r, hr, hrp, hrq⟩ ↦ by
    have hp' := (mem_below_iff'.mp
      (show p ∈ (belowPoset (T.order (l + n)) (T.embed_mem l n q₀ hq₀)).P from hp)).1
    have hq' := (mem_below_iff'.mp
      (show q ∈ (belowPoset (T.order (l + n)) (T.embed_mem l n q₀ hq₀)).P from hq)).1
    have hr' := (mem_below_iff'.mp
      (show r ∈ (belowPoset (T.order (l + n)) (T.embed_mem l n q₀ hq₀)).P from hr)).1
    have hle1 := (belowPoset_le.mp
      (show (belowPoset (T.order (l + n)) (T.embed_mem l n q₀ hq₀)).Le r p from hrp)).1
    have hle2 := (belowPoset_le.mp
      (show (belowPoset (T.order (l + n)) (T.embed_mem l n q₀ hq₀)).Le r q from hrq)).1
    exact (positive_cast_eq (Nat.add_assoc T.shift l n).symm).mp
      (T.read_compat_pos (l + n) p q hp' hq' ⟨r, hr', hle1, hle2⟩)
  read_forget := fun n k q hq t ht ↦ by
    have hq_cast : q ∈ (belowPoset (T.order ((l + n) + k))
        (by rw [Nat.add_assoc]; exact T.embed_mem l (n + k) q₀ hq₀)).P := by
      have heq : ∀ {a b : ℕ} (h : a = b) {x : ZFSet.{u}}
          {h1 : T.embed l (n + k) q₀ ∈ (T.order a).P}
          {h2 : T.embed l (n + k) q₀ ∈ (T.order b).P},
          x ∈ (belowPoset (T.order a) h1).P → x ∈ (belowPoset (T.order b) h2).P := by
        intro a b h x _ _ hx; subst h; exact hx
      exact heq (Nat.add_assoc l n k).symm
        (h1 := T.embed_mem l (n + k) q₀ hq₀)
        (h2 := by rw [Nat.add_assoc]; exact T.embed_mem l (n + k) q₀ hq₀) hq
    have hqQ := (mem_below_iff'.mp hq_cast).1
    have hq'P : T.embed l (n + k) q₀ ∈ (T.order ((l + n) + k)).P := by
      rw [Nat.add_assoc]; exact T.embed_mem l (n + k) q₀ hq₀
    have happ := apply_below_eq' (T.proj (l + n) k) hq'P hq_cast
    change dropLast ((T.shift + l) + n) t ∈
      T.read (l + n) (apply (belowGraph (T.order (l + n)) (T.order ((l + n) + k))
        (T.forget (l + n) k) hq'P (T.proj (l + n) k)) q)
    rw [happ, dropLast_cast_eq (Nat.add_assoc T.shift l n)]
    have ht_cast : ∀ {a b : ℕ} (h : a = b),
        t ∈ T.read a q → t ∈ T.read b q := by
      intro a b h h'; subst h; exact h'
    exact T.read_forget (l + n) k q hqQ t (ht_cast (Nat.add_assoc l n k).symm ht)
  read_embed := fun n k p hp t ht ↦ by
    have hp' := (mem_below_iff'.mp
      (show p ∈ (belowPoset (T.order (l + n)) (T.embed_mem l n q₀ hq₀)).P from hp)).1
    have ht_cast : t ∈ tuples M.carrier X (zfNat (T.shift + ((l + n) + k))) :=
      (tuples_cast_eq (by omega)).mp ht
    have hiff := T.read_embed (l + n) k p hp' t ht_cast
    rw [dropLast_cast_eq (Nat.add_assoc T.shift l n)]
    have hrc : ∀ {a b : ℕ} (h : a = b) {x : ZFSet.{u}},
        t ∈ T.read a x ↔ t ∈ T.read b x := by
      intro a b h _; subst h; exact Iff.rfl
    change t ∈ T.read (l + (n + k)) (T.embed (l + n) k p) ↔
      dropLast (T.shift + (l + n)) t ∈ T.read (l + n) p
    rwa [hrc (Nat.add_assoc l n k).symm]
  read_def := fun n ↦ by
    have hBm := (belowPoset (T.order (l + n)) (T.embed_mem l n q₀ hq₀)).P_mem
    have hd := T.read_def (l + n)
    have h : Definable2 M.carrier fun p B ↦
        p ∈ (belowPoset (T.order (l + n)) (T.embed_mem l n q₀ hq₀)).P ∧
        (p ∈ (T.order (l + n)).P ∧ B = T.read (l + n) p) := by zfdef [hd]
    exact h.of_iff fun _ _ ↦ by
      change (_ ∧ _ ∧ _) ↔ (_ ∈ (belowPoset (T.order (l + n)) (T.embed_mem l n q₀ hq₀)).P ∧ _)
      exact ⟨fun ⟨hb, _, he⟩ ↦ ⟨hb, he⟩,
        fun ⟨hb, he⟩ ↦ ⟨hb, (mem_below_iff'.mp hb).1, he⟩⟩

/-- Lift a `ReadingTower M X` across a Case 1 Souslin tree step
(`StrongThetaTower.tree_step`), keeping `shift` unchanged and reading
`(p, s) ↦ T.read n p`. -/
@[nolint defsWithUnderscore]
def tree_step (T : ReadingTower M X) (hX : X ∈ M.carrier)
    (hcomp : ∀ n k p, p ∈ (T.order (n + k)).P →
      apply (T.forget 0 n) (apply (T.forget n k) p) = apply (T.forget 0 (n + k)) p)
    (π_name : ZFSet.{u}) (hπn : Name (T.order 0) π_name)
    (hlev : ∀ G₀, ∀ hG₀ : IsGeneric (T.order 0) G₀,
      LevelData (M.extend (T.order 0) hG₀).carrier (aleph1In M.carrier) (val G₀ π_name))
    (hTall : ∀ n, ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (T.order n) G),
      LevelData (M.extend (T.order n) hG).carrier (aleph1In M.carrier)
        (val (projImage (T.order 0) (T.forget 0 n) G) π_name) →
      CaptureBranch.Tall (M.extend (T.order n) hG).carrier (aleph1In M.carrier)
        (val (projImage (T.order 0) (T.forget 0 n) G) π_name)) :
    ReadingTower M X :=
  let ST := T.toStrongThetaTower.tree_step (π_name := π_name) hX hcomp hπn hlev hTall
  let fstOf (pr : ZFSet.{u}) : ZFSet.{u} :=
    let _ := Classical.propDecidable (∃ p s : ZFSet.{u}, pr = ZFSet.pair p s)
    if h : ∃ p s : ZFSet.{u}, pr = ZFSet.pair p s then Classical.choose h else ∅
  have hfst_pair (p s : ZFSet.{u}) : fstOf (ZFSet.pair p s) = p := by
    have hex : ∃ a b : ZFSet.{u}, ZFSet.pair p s = ZFSet.pair a b := ⟨p, s, rfl⟩
    unfold fstOf; dsimp only; rw [dite_eq_left hex]
    obtain ⟨a, ha⟩ := Classical.choose_spec hex
    exact (ZFSet.pair_inj.mp ha).1.symm
  { toStrongThetaTower := ST
    shift := T.shift
    read := fun n pr ↦ T.read n (fstOf pr)
    read_borel := fun n pr hpr ↦ by
      obtain ⟨p, hp, s, -, rfl⟩ := ZFSet.mem_prod.mp (show pr ∈ ZFSet.prod _ _ from hpr)
      rw [hfst_pair]; exact T.read_borel n p hp
    read_pos := fun n pr hpr ↦ by
      obtain ⟨p, hp, s, -, rfl⟩ := ZFSet.mem_prod.mp (show pr ∈ ZFSet.prod _ _ from hpr)
      rw [hfst_pair]; exact T.read_pos n p hp
    read_mono := fun n pr₁ pr₂ hle ↦ by
      obtain ⟨p₁, _, s₁, _, rfl⟩ := ZFSet.mem_prod.mp (show pr₁ ∈ ZFSet.prod _ _ from hle.mem_left)
      obtain ⟨p₂, _, s₂, _, rfl⟩ := ZFSet.mem_prod.mp (show pr₂ ∈ ZFSet.prod _ _ from hle.mem_right)
      rw [hfst_pair, hfst_pair]
      exact T.read_mono n p₁ p₂
        ((treeProd_le_iff (hπ₀ := proj0_cast T.toStrongThetaTower n)
          (hπn := hπn) (hlev := hlev)).mp hle).2.2.2.2.1
    read_compat_pos := fun n pr₁ pr₂ h1 h2 ⟨u, hu, hu1, hu2⟩ ↦ by
      obtain ⟨p₁, hp₁, s₁, -, rfl⟩ := ZFSet.mem_prod.mp (show pr₁ ∈ ZFSet.prod _ _ from h1)
      obtain ⟨p₂, hp₂, s₂, -, rfl⟩ := ZFSet.mem_prod.mp (show pr₂ ∈ ZFSet.prod _ _ from h2)
      obtain ⟨q, hq, t, -, rfl⟩ := ZFSet.mem_prod.mp (show u ∈ ZFSet.prod _ _ from hu)
      rw [hfst_pair, hfst_pair]
      exact T.read_compat_pos n p₁ p₂ hp₁ hp₂
        ⟨q, hq,
          ((treeProd_le_iff (hπ₀ := proj0_cast T.toStrongThetaTower n)
            (hπn := hπn) (hlev := hlev)).mp hu1).2.2.2.2.1,
          ((treeProd_le_iff (hπ₀ := proj0_cast T.toStrongThetaTower n)
            (hπn := hπn) (hlev := hlev)).mp hu2).2.2.2.2.1⟩
    read_forget := fun n k pr hpr t ht ↦ by
      obtain ⟨q, hq, s, hs, rfl⟩ := ZFSet.mem_prod.mp (show pr ∈ ZFSet.prod _ _ from hpr)
      rw [hfst_pair] at ht
      have happ := apply_eq_of_mem (isFunction_of_isFunc (ST.proj n k).func)
        (Filling.pair_mem_pairSep.mpr ⟨hpr,
          ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain (T.proj n k).func hq, hs⟩,
          q, hq, s, hs, rfl, rfl⟩)
      change dropLast (T.shift + n) t ∈
        T.read n (fstOf (apply (ST.forget n k) (ZFSet.pair q s)))
      rw [happ, hfst_pair]
      exact T.read_forget n k q hq t ht
    read_embed := fun n k pr hpr t ht ↦ by
      obtain ⟨p, hp, s, -, rfl⟩ := ZFSet.mem_prod.mp (show pr ∈ ZFSet.prod _ _ from hpr)
      change t ∈ T.read (n + k)
          (fstOf (StrongThetaTower.prodEmbed (T.embed n k) (ZFSet.pair p s))) ↔
        dropLast (T.shift + n) t ∈ T.read n (fstOf (ZFSet.pair p s))
      rw [StrongThetaTower.prodEmbed_pair, hfst_pair, hfst_pair]
      exact T.read_embed n k p hp t ht
    read_def := fun n ↦ by
      have hPm := (T.order n).P_mem
      have hTDm := treeDom_mem (aleph1In_mem (M := M.carrier))
      have hd := T.read_def n
      have h : Definable2 M.carrier fun pr B ↦
          ∃ p ∈ (T.order n).P, ∃ s ∈ treeDom (aleph1In M.carrier),
            pr = ZFSet.pair p s ∧ (p ∈ (T.order n).P ∧ B = T.read n p) := by zfdef [hd]
      exact h.of_iff fun _ _ ↦ by
        change _ ↔ (_ ∈ ZFSet.prod (T.order n).P (treeDom (aleph1In M.carrier)) ∧ _)
        constructor
        · rintro ⟨p, hp, s, hs, he, -, hB⟩
          exact ⟨he ▸ ZFSet.pair_mem_prod.mpr ⟨hp, hs⟩, by rw [he, hfst_pair, hB]⟩
        · rintro ⟨hmem, hB⟩
          obtain ⟨p, hp, s, hs, he⟩ := ZFSet.mem_prod.mp hmem
          exact ⟨p, hp, s, hs, he, hp, by rw [hB, he, hfst_pair]⟩ }

end ReadingTower

end TopologyByExample.Forcing.CaptureTheta
