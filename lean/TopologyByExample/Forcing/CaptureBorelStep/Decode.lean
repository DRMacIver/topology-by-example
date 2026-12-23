/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBorelStep.CodePool

/-!
# Evaluating countable Borel codes

We define the append operation `snocSeq` on `finSeqs ZFSet.omega` and the
inductive semantic evaluator `EvalAt V X l C s A` for a Borel code
`C ⊆ codeBase l` over `tuples V X l`:

1. `snocSeq_mem_finSeqs`, `snocSeq_inj`, `snocSeq_ne_empty`: basic sequence
   algebra for `s ⌢ [k]`.
2. `EvalAt.unique`: every node `s` in a deterministic code `C` evaluates to
   at most one set `A`.
3. `EvalAt.mem` and `EvalAt.borel`: every evaluated set belongs to
   `borel V X l` (with zero extra assumptions — the `union` constructor
   directly carries the internal countable sequence `f : ω → 𝒫_V(U)`).
4. `IsDetCode.shift`: syntactic prefixing `prependSeq k` yields `codeNeg`
   and `codeUnion` preserving determinism and exact evaluation.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBorelStep

open TransitiveModel CaptureVertices CaptureTraces CaptureStart

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X l C s s₁ s₂ k k₁ k₂ A A₁ A₂ : ZFSet.{u}}

/-- Append an element `k` to a finite sequence `s : n → ω`. -/
def snocSeq (s k : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair (dom s) k) s

/-- Domain of `snocSeq s k` is `insert (dom s) (dom s)`. -/
theorem dom_snocSeq (s k : ZFSet.{u}) :
    dom (snocSeq s k) = insert (dom s) (dom s) := by
  ext x
  rw [mem_dom, ZFSet.mem_insert_iff]
  constructor
  · rintro ⟨y, hy⟩
    rcases ZFSet.mem_insert_iff.mp hy with heq | hs
    · exact .inl (ZFSet.pair_inj.mp heq).1
    · exact .inr (mem_dom.mpr ⟨y, hs⟩)
  · rintro (rfl | hx)
    · exact ⟨k, ZFSet.mem_insert _ _⟩
    · obtain ⟨y, hy⟩ := mem_dom.mp hx
      exact ⟨y, ZFSet.mem_insert_of_mem _ hy⟩

/-- `snocSeq s k` stays inside `finSeqs ZFSet.omega`. -/
theorem snocSeq_mem_finSeqs (hs : s ∈ finSeqs ZFSet.omega.{u}) (hk : k ∈ ZFSet.omega.{u}) :
    snocSeq s k ∈ finSeqs ZFSet.omega.{u} := by
  obtain ⟨n, hn, hsf⟩ := mem_finSeqs.mp hs
  have hdom : dom s = n := dom_eq_of_isFunc hsf
  refine mem_finSeqs.mpr ⟨insert n n, by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      exact zfNat_mem_omega (m + 1), ?_, ?_⟩
  · intro z hz
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hzs
    · rw [hdom]; exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert n n, hk⟩
    · obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hzs)
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hi, hy⟩
  · intro i hi
    rcases ZFSet.mem_insert_iff.mp hi with rfl | hin
    · refine ⟨k, ?_, fun y hy ↦ ?_⟩
      · change ZFSet.pair i k ∈ insert (ZFSet.pair (dom s) k) s
        rw [hdom]; exact ZFSet.mem_insert _ _
      · rcases ZFSet.mem_insert_iff.mp hy with heq | hys
        · exact (ZFSet.pair_inj.mp heq).2
        · have hne : i ∈ dom s := mem_dom.mpr ⟨y, hys⟩
          rw [hdom] at hne
          exact (ZFSet.mem_irrefl i hne).elim
    · obtain ⟨y, hy, hu⟩ := hsf.2 i hin
      refine ⟨y, ZFSet.mem_insert_of_mem _ hy, fun y' hy' ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hy' with heq | hys
      · have heqi : i = n := by rw [← hdom]; exact (ZFSet.pair_inj.mp heq).1
        subst heqi
        exact (ZFSet.mem_irrefl i hin).elim
      · exact hu y' hys

/-- Ordinal successor is injective on `ω`. -/
private theorem succ_inj_omega (h₁ : s₁ ∈ ZFSet.omega.{u}) (h₂ : s₂ ∈ ZFSet.omega.{u})
    (heq : insert s₁ s₁ = insert s₂ s₂) : s₁ = s₂ := by
  obtain ⟨m₁, rfl⟩ := mem_omega_iff.mp h₁
  obtain ⟨m₂, rfl⟩ := mem_omega_iff.mp h₂
  have hm : m₁ + 1 = m₂ + 1 := zfNat_injective heq
  exact congrArg zfNat (by omega)

/-- `snocSeq` is injective on `finSeqs ω × ω`. -/
theorem snocSeq_inj (h₁ : s₁ ∈ finSeqs ZFSet.omega.{u})
    (h₂ : s₂ ∈ finSeqs ZFSet.omega.{u})
    (heq : snocSeq s₁ k₁ = snocSeq s₂ k₂) : s₁ = s₂ ∧ k₁ = k₂ := by
  obtain ⟨n₁, hn₁, hf₁⟩ := mem_finSeqs.mp h₁
  obtain ⟨n₂, hn₂, hf₂⟩ := mem_finSeqs.mp h₂
  have hd₁ : dom s₁ = n₁ := dom_eq_of_isFunc hf₁
  have hd₂ : dom s₂ = n₂ := dom_eq_of_isFunc hf₂
  have hdoms : insert n₁ n₁ = insert n₂ n₂ := by
    rw [← hd₁, ← hd₂, ← dom_snocSeq s₁ k₁, ← dom_snocSeq s₂ k₂, heq]
  have hn : n₁ = n₂ := succ_inj_omega hn₁ hn₂ hdoms
  subst hn
  have hmem₁ : ZFSet.pair n₁ k₁ ∈ snocSeq s₂ k₂ := by
    rw [← heq, snocSeq, hd₁]; exact ZFSet.mem_insert _ _
  have hk : k₁ = k₂ := by
    rcases ZFSet.mem_insert_iff.mp hmem₁ with hp | hs
    · exact (ZFSet.pair_inj.mp hp).2
    · have : n₁ ∈ dom s₂ := mem_dom.mpr ⟨k₁, hs⟩
      rw [hd₂] at this
      exact (ZFSet.mem_irrefl n₁ this).elim
  subst hk
  refine ⟨?_, rfl⟩
  ext z
  constructor
  · intro hz
    have : z ∈ snocSeq s₂ k₁ := heq ▸ ZFSet.mem_insert_of_mem _ hz
    rcases ZFSet.mem_insert_iff.mp this with rfl | hz'
    · have : dom s₂ ∈ dom s₁ := mem_dom.mpr ⟨k₁, hz⟩
      rw [hd₁, hd₂] at this
      exact (ZFSet.mem_irrefl n₁ this).elim
    · exact hz'
  · intro hz
    have : z ∈ snocSeq s₁ k₁ := heq.symm ▸ ZFSet.mem_insert_of_mem _ hz
    rcases ZFSet.mem_insert_iff.mp this with rfl | hz'
    · have : dom s₁ ∈ dom s₂ := mem_dom.mpr ⟨k₁, hz⟩
      rw [hd₁, hd₂] at this
      exact (ZFSet.mem_irrefl n₁ this).elim
    · exact hz'

/-- `snocSeq s k` is never the empty sequence. -/
theorem snocSeq_ne_empty (s k : ZFSet.{u}) : snocSeq s k ≠ ∅ := by
  intro heq
  have : ZFSet.pair (dom s) k ∈ (∅ : ZFSet.{u}) := heq ▸ ZFSet.mem_insert _ _
  exact ZFSet.notMem_empty _ this

/-- A Borel code `C` assigns at most one label to each sequence node `s`. -/
def IsDetCode (C : ZFSet.{u}) : Prop :=
  ∀ s lbl₁ lbl₂, ZFSet.pair s lbl₁ ∈ C → ZFSet.pair s lbl₂ ∈ C → lbl₁ = lbl₂

/-- Semantic evaluation of a Borel code `C` at node `s` on `tuples V X l`. -/
inductive EvalAt (V : Set ZFSet.{u}) [TransitiveModel V]
    (X l C : ZFSet.{u}) : ZFSet.{u} → ZFSet.{u} → Prop where
  /-- Elementary cylinder node `(2, (i, (j, k)))`. -/
  | cyl {s i j k : ZFSet.{u}} (hi : i ∈ l) (hj : j ∈ ZFSet.omega.{u})
      (hk : k ∈ ZFSet.omega.{u})
      (h : ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k))) ∈ C) :
      EvalAt V X l C s
        (ZFSet.sep (fun t ↦ apply (apply t i) j = k) (tuples V X l))
  /-- Complement node `0`, negating child `s ⌢ [0]`. -/
  | neg {s A : ZFSet.{u}} (h : ZFSet.pair s (zfNat 0) ∈ C)
      (hchild : EvalAt V X l C (snocSeq s (zfNat 0)) A) :
      EvalAt V X l C s (tuples V X l \ A)
  /-- Countable-union node `1`, uniting children `s ⌢ [k]` via an internal
  sequence `f : ω → 𝒫_V(tuples V X l)`. -/
  | union {s f : ZFSet.{u}} (h : ZFSet.pair s (zfNat 1) ∈ C)
      (hfm : f ∈ V)
      (hff : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn V (tuples V X l)) f)
      (hchild : ∀ k ∈ ZFSet.omega.{u}, EvalAt V X l C (snocSeq s k) (apply f k)) :
      EvalAt V X l C s (ZFSet.sUnion (ran f))

/-- Distinct tag numbers for `0`, `1`, and `(2, _)`. -/
private theorem tag_ne_01 : zfNat.{u} 0 ≠ zfNat 1 := by
  intro h
  have := zfNat_injective h
  omega

private theorem tag_ne_02 {y : ZFSet.{u}} : zfNat.{u} 0 ≠ ZFSet.pair (zfNat 2) y := by
  intro h
  have hmem : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 := h ▸ by
    unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  simp [zfNat] at hmem

private theorem tag_ne_12 {y : ZFSet.{u}} : zfNat.{u} 1 ≠ ZFSet.pair (zfNat 2) y := by
  intro h
  have hmem : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 := h ▸ by
    unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hmem
  have : zfNat.{u} 2 ∈ (∅ : ZFSet.{u}) := heq ▸ ZFSet.mem_singleton.mpr rfl
  exact ZFSet.notMem_empty _ this

/-- On a deterministic code `C`, each node evaluates to at most one set. -/
theorem EvalAt.unique (hdet : IsDetCode C)
    (h₁ : EvalAt V X l C s A₁) (h₂ : EvalAt V X l C s A₂) : A₁ = A₂ := by
  induction h₁ generalizing A₂ with
  | @cyl s i j k _ _ _ h =>
    cases h₂ with
    | cyl _ _ _ h' =>
      have hl := hdet s _ _ h h'
      obtain ⟨-, heq⟩ := ZFSet.pair_inj.mp hl
      obtain ⟨rfl, heq'⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq'
      rfl
    | neg h' _ => exact (tag_ne_02 (hdet s _ _ h' h)).elim
    | union h' _ _ _ => exact (tag_ne_12 (hdet s _ _ h' h)).elim
  | @neg s A h _ ih =>
    cases h₂ with
    | cyl _ _ _ h' => exact (tag_ne_02 (hdet s _ _ h h')).elim
    | neg _ hc' => rw [ih hc']
    | union h' _ _ _ => exact (tag_ne_01 (hdet s _ _ h h')).elim
  | @union s f h _ hff _ ih =>
    cases h₂ with
    | cyl _ _ _ h' => exact (tag_ne_12 (hdet s _ _ h h')).elim
    | neg h' _ => exact (tag_ne_01 (hdet s _ _ h' h)).elim
    | @union _ g _ _ hgf hg =>
      ext t
      simp only [ZFSet.mem_sUnion]
      constructor
      · rintro ⟨Y, hY, htY⟩
        obtain ⟨k, hk⟩ := mem_ran.mp hY
        have hkw := (ZFSet.pair_mem_prod.mp (hff.1 hk)).1
        have hYeq : Y = apply f k := (apply_eq_of_mem (isFunction_of_isFunc hff) hk).symm
        refine ⟨apply g k, mem_ran.mpr ⟨k, graph hgf hkw⟩, ?_⟩
        rw [← ih k hkw (hg k hkw), ← hYeq]
        exact htY
      · rintro ⟨Y, hY, htY⟩
        obtain ⟨k, hk⟩ := mem_ran.mp hY
        have hkw := (ZFSet.pair_mem_prod.mp (hgf.1 hk)).1
        have hYeq : Y = apply g k := (apply_eq_of_mem (isFunction_of_isFunc hgf) hk).symm
        refine ⟨apply f k, mem_ran.mpr ⟨k, graph hff hkw⟩, ?_⟩
        rw [ih k hkw (hg k hkw), ← hYeq]
        exact htY

/-- Every set evaluated by `EvalAt` belongs to `borel V X l`. -/
theorem EvalAt.borel (hx : X ∈ V) (hl : l ∈ V)
    (h : EvalAt V X l C s A) : A ∈ CaptureTraces.borel V X l := by
  have hT := tuples_mem _ hx _ hl
  have hcl := borel_closed hx hl
  induction h with
  | @cyl s i j k hi hj hk _ =>
    refine cylinder_borel hx hl ((mem_cylinders hx hl).mpr ⟨?_, ZFSet.sep_subset,
      i, hi, j, hj, k, hk, fun t ht ↦ ZFSet.mem_sep.trans (and_iff_right ht)⟩)
    exact sep_mem_of_definable (by
      have him : i ∈ V := trans hl hi
      have hjm : j ∈ V := trans omega_mem hj
      have hkm : k ∈ V := trans omega_mem hk
      zfdef [def_app, app_mem]) hT
  | @neg s A _ _ ih =>
    exact hcl.compl _ ih
  | @union s f _ hfm hff _ ih =>
    refine hcl.join (ran f) (ran_mem hfm) ?_
      (countable_range omega_mem (hasInjectionIn_of_subset omega_mem fun _ hx ↦ hx) hfm hff)
    intro Y hY
    obtain ⟨k, hk⟩ := mem_ran.mp hY
    have hkw := (ZFSet.pair_mem_prod.mp (hff.1 hk)).1
    have hYeq : Y = apply f k := (apply_eq_of_mem (isFunction_of_isFunc hff) hk).symm
    exact hYeq ▸ ih k hkw

/-- Prefix a finite sequence `s : n → ω` with a head element `k ∈ ω`. -/
def consSeq (k s : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair (zfNat 0) k)
    (ZFSet.pairSep (fun i y ↦ ∃ j ∈ dom s, i = insert j j ∧ y = apply s j)
      ZFSet.omega.{u} ZFSet.omega.{u})

/-- `consSeq` commutes with `snocSeq`: `cons k (s ⌢ [r]) = (cons k s) ⌢ [r]`. -/
theorem consSeq_snoc (hs : s ∈ finSeqs ZFSet.omega.{u})
    (_hk : k ∈ ZFSet.omega.{u}) (hr : k₁ ∈ ZFSet.omega.{u}) :
    consSeq k (snocSeq s k₁) = snocSeq (consSeq k s) k₁ := by
  obtain ⟨n, hn, hsf⟩ := mem_finSeqs.mp hs
  have hds : dom s = n := dom_eq_of_isFunc hsf
  have hdom_cons : dom (consSeq k s) = insert n n := by
    ext i
    rw [mem_dom, ZFSet.mem_insert_iff]
    constructor
    · rintro ⟨y, hy⟩
      rcases ZFSet.mem_insert_iff.mp hy with heq | hps
      · have hi0 : i = zfNat 0 := (ZFSet.pair_inj.mp heq).1
        rw [hi0]
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
        cases m with
        | zero => exact .inl rfl
        | succ m => exact .inr (zfNat_mem_iff.mpr (Nat.zero_lt_succ m))
      · obtain ⟨w, -, r, -, hpair, j, hj, hweq, -⟩ := ZFSet.mem_pairSep.mp hps
        have hiw : i = w := (ZFSet.pair_inj.mp hpair).1
        rw [hiw, hweq]
        rw [hds] at hj
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hj)
        have hlt : a < m := zfNat_mem_iff.mp hj
        by_cases he : a + 1 = m
        · exact .inl (by rw [← he]; rfl)
        · exact .inr (zfNat_mem_iff.mpr (show a + 1 < m by omega))
    · rintro (rfl | hin)
      · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
        cases m with
        | zero => exact ⟨k, ZFSet.mem_insert _ _⟩
        | succ m =>
          refine ⟨apply s (zfNat m), ZFSet.mem_insert_of_mem _ ?_⟩
          exact Filling.pair_mem_pairSep.mpr
            ⟨zfNat_mem_omega (m + 1),
              apply_mem_codomain hsf (hds ▸ zfNat_mem_iff.mpr (Nat.lt_succ_self m)),
              zfNat m, hds ▸ zfNat_mem_iff.mpr (Nat.lt_succ_self m), rfl, rfl⟩
      · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hin)
        cases a with
        | zero => exact ⟨k, ZFSet.mem_insert _ _⟩
        | succ a =>
          have hlt : a < m := Nat.lt_of_succ_lt (zfNat_mem_iff.mp hin)
          refine ⟨apply s (zfNat a), ZFSet.mem_insert_of_mem _ ?_⟩
          exact Filling.pair_mem_pairSep.mpr
            ⟨zfNat_mem_omega (a + 1),
              apply_mem_codomain hsf (zfNat_mem_iff.mpr hlt),
              zfNat a, hds ▸ zfNat_mem_iff.mpr hlt, rfl, rfl⟩
  have hsnoc_func : ZFSet.IsFunc (insert n n) ZFSet.omega.{u} (insert (ZFSet.pair n k₁) s) := by
    refine ⟨?_, ?_⟩
    · intro z hz
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hzs
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert n n, hr⟩
      · obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hzs)
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hi, hy⟩
    · intro i hi
      rcases ZFSet.mem_insert_iff.mp hi with rfl | hin
      · refine ⟨k₁, ZFSet.mem_insert _ _, fun y hy ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy with hp | hys
        · exact (ZFSet.pair_inj.mp hp).2
        · have : i ∈ dom s := mem_dom.mpr ⟨y, hys⟩
          rw [hds] at this; exact (ZFSet.mem_irrefl i this).elim
      · obtain ⟨y, hy, hu⟩ := hsf.2 i hin
        refine ⟨y, ZFSet.mem_insert_of_mem _ hy, fun y' hy' ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy' with hp | hys
        · have heq : i = n := (ZFSet.pair_inj.mp hp).1
          subst heq; exact (ZFSet.mem_irrefl i hin).elim
        · exact hu y' hys
  have hsnoc_at_n : apply (insert (ZFSet.pair n k₁) s) n = k₁ :=
    apply_eq_of_mem (isFunction_of_isFunc hsnoc_func) (ZFSet.mem_insert _ _)
  have hsnoc_at_old {j : ZFSet.{u}} (hj : j ∈ dom s) :
      apply (insert (ZFSet.pair n k₁) s) j = apply s j :=
    apply_eq_of_mem (isFunction_of_isFunc hsnoc_func)
      (ZFSet.mem_insert_of_mem _ (pair_apply_mem (isFunction_of_isFunc hsf) hj))
  ext z
  simp only [consSeq, snocSeq, ZFSet.mem_insert_iff, ZFSet.mem_pairSep, hds]
  rw [show dom (insert (ZFSet.pair (zfNat 0) k)
      (ZFSet.pairSep (fun i y ↦ ∃ j ∈ n, i = insert j j ∧ y = apply s j)
        ZFSet.omega ZFSet.omega)) = insert n n from by
    simpa [consSeq, hds] using hdom_cons]
  constructor
  · rintro (rfl | ⟨i, hi, y, hy, rfl, j, hj, rfl, rfl⟩)
    · exact .inr (.inl rfl)
    · have hj' : j ∈ insert n n := by
        rwa [show insert (ZFSet.pair n k₁) s = snocSeq s k₁ by rw [snocSeq, hds],
          dom_snocSeq, hds] at hj
      rcases ZFSet.mem_insert_iff.mp hj' with hjn | hjn
      · left
        have hj' : j = n := hjn
        subst hj'
        rw [hsnoc_at_n]
      · right; right
        have hjn' : j ∈ dom s := hds ▸ hjn
        rw [hsnoc_at_old hjn']
        exact ⟨insert j j, hi, apply s j, hsnoc_at_old hjn' ▸ hy, rfl, j, hjn, rfl, rfl⟩
  · rintro (rfl | rfl | ⟨i, hi, y, hy, rfl, j, hj, rfl, rfl⟩)
    · right
      have hi_mem : insert n n ∈ ZFSet.omega.{u} := by
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn; exact zfNat_mem_omega (m + 1)
      have hndom : n ∈ dom (insert (ZFSet.pair n k₁) s) := by
        rw [show insert (ZFSet.pair n k₁) s = snocSeq s k₁ by rw [snocSeq, hds],
          dom_snocSeq, hds]
        exact ZFSet.mem_insert n n
      exact ⟨insert n n, hi_mem, k₁, hr, rfl, n, hndom, rfl, hsnoc_at_n.symm⟩
    · exact .inl rfl
    · right
      have hjd : j ∈ dom s := hds ▸ hj
      have hjdom : j ∈ dom (insert (ZFSet.pair n k₁) s) := by
        rw [show insert (ZFSet.pair n k₁) s = snocSeq s k₁ by rw [snocSeq, hds],
          dom_snocSeq, hds]
        exact ZFSet.mem_insert_of_mem _ hj
      exact ⟨insert j j, hi, apply s j, hy, rfl, j, hjdom, rfl, (hsnoc_at_old hjd).symm⟩

end TopologyByExample.Forcing.CaptureBorelStep
