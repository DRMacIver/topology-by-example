/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer012
public import VaughtConjecture.Layer020
public import VaughtConjecture.Layer031
public import VaughtConjecture.Layer034
public import VaughtConjecture.Layer039
public import VaughtConjecture.Layer052
public import VaughtConjecture.Layer053
public import VaughtConjecture.Layer063
public import VaughtConjecture.Layer147

/-!
# `VaughtConjecture.Layer150`

DAG-level consolidated bundle of 5 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.CapReceivingModel
section _Consolidated_001

/-! # Finite-cut receiving supplies the old model requests

This direction uses the constructed finite coface supplier, not ordinary receiving
in an already established model. The reverse implication remains downstream.
Ordinal zero is a positive extended-ordinal observation cutoff, not bottom; we
never assert that capping a lawful labelling at this cutoff is lawful.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight
open TypeTower StageType KnightRealization Value ExtOrd
universe w
variable {α : LimitStage} {M : Type w} {R : KnightRealization α M}

namespace FiniteCutReceiving

private theorem eq_of_cap_lt {x y δ : ExtOrd}
    (h : min x δ = min y δ) (hy : y < δ) : x = y := by
  rw [min_eq_left hy.le] at h
  rcases le_or_gt x δ with hx | hx
  · rwa [min_eq_left hx] at h
  · rw [min_eq_right hx.le] at h
    exact False.elim (hy.ne h.symm)

/-- The four original clauses, with structural assumptions retained explicitly.
The bottom-pattern source still has no stage bound. -/
theorem isModel (hFC : FiniteCutReceiving R) (hne : Nonempty M)
    (hcons : R.IsExactParentConsistent) (hcover : R.IsInitialSegmentCovering) :
    R.IsModel := by
  refine ⟨hne, hcons, hcover, ?_, ?_, ?_, ?_⟩
  · intro n t p ht D hD
    obtain ⟨q, hqD, hqp⟩ := exists_coface_of_extendsDomain α.2 p D hD
    obtain ⟨y, hy, r, hr, he, _⟩ := hFC t p ht q hqp (ofOrd 0)
      (bot_lt_ofOrd _) (ofOrd_lt_ofOrd.mpr α.2.bot_lt)
    exact ⟨y, hy, r, he.trans hqD, isCoface_of_consistent hcons ht hr, hr⟩
  · intro n t p ht D hD l hl hext
    obtain ⟨q, ⟨hqD, hpat⟩, hqp⟩ := bottomPatternFamily_nonempty α.2 hD l hl hext
    obtain ⟨y, hy, r, hr, he, hcap⟩ := hFC t p ht q hqp (ofOrd 0)
      (bot_lt_ofOrd _) (ofOrd_lt_ofOrd.mpr α.2.bot_lt)
    refine ⟨y, hy, r, ⟨he.trans hqD, ?_⟩, isCoface_of_consistent hcons ht hr, hr⟩
    intro d
    have hc := hcap (SemScheme.castCell (he.trans hqD).symm d.val)
    have hb : r.label (SemScheme.castCell (he.trans hqD).symm d.val) = ⊥ ↔
        q.label (SemScheme.castCell hqD.symm d.val) = ⊥ := by
      have hh := congrArg (fun x : ExtOrd => x = ⊥) hc
      simp only [min_eq_bot, ofOrd_ne_bot, or_false] at hh
      exact Iff.of_eq hh
    exact hb.trans (hpat d)
  · intro n t p ht γ hγ hγα
    obtain ⟨q, ⟨d, hlo, hhi⟩, hqp⟩ :=
      FixedHeight.exists_uniformity_coface (CanonicalCoatomSupply.supply α.2) p γ hγ hγα
    obtain ⟨a, ha⟩ : ∃ a : Ordinal.{0}, q.label d = ofOrd a := by
      rcases ExtOrd.cases (q.label d) with hb | ht | h
      · rw [hb] at hlo
        exact False.elim ((not_le_of_gt (bot_lt_ofOrd γ)) hlo)
      · rw [ht] at hhi
        exact False.elim ((not_lt_of_ge le_top) hhi)
      · exact h
    have haα : a < α.1 := ofOrd_lt_ofOrd.mp
      ((q.label_bound d).resolve_right (by rw [ha]; exact ofOrd_ne_top _) |> fun h => ha ▸ h)
    obtain ⟨y, hy, r, hr, he, hcap⟩ := hFC t p ht q hqp (ofOrd (a + 1))
      (bot_lt_ofOrd _) (ofOrd_lt_ofOrd.mpr (α.2.succ_lt haα))
    have hd : r.label (SemScheme.castCell he.symm d) = q.label d :=
      eq_of_cap_lt (hcap _) (by rw [ha, ofOrd_lt_ofOrd]; exact Order.lt_succ a)
    refine ⟨y, hy, r, ⟨SemScheme.castCell he.symm d, ?_, ?_⟩,
      isCoface_of_consistent hcons ht hr, hr⟩
    · rwa [hd]
    · rwa [hd]
  · intro n t p ht γ hγα
    obtain ⟨q, ⟨d, hgrade, hhigh⟩, hqp⟩ :=
      FixedHeight.exists_highGrade_coface (CanonicalCoatomSupply.supply α.2) p γ hγα
    obtain ⟨y, hy, r, hr, he, hcap⟩ := hFC t p ht q hqp (ofOrd (γ + 1))
      (bot_lt_ofOrd _) (ofOrd_lt_ofOrd.mpr (α.2.succ_lt hγα))
    refine ⟨y, hy, r, ⟨SemScheme.castCell he.symm d, ?_, ?_⟩,
      isCoface_of_consistent hcons ht hr, hr⟩
    · have hgcast : ∀ {X Y : SemScheme (n + 1)} (e : X = Y) (d : Cell X.scheme),
          Y.scheme.grade (SemScheme.castCell e d) = X.scheme.grade d := by
        intro X Y e d
        cases e
        rfl
      exact (hgcast he.symm d).trans hgrade
    · have hc := hcap (SemScheme.castCell he.symm d)
      have hh : ofOrd γ < min (q.label d) (ofOrd (γ + 1)) :=
        lt_min hhigh (ofOrd_lt_ofOrd.mpr (Order.lt_succ γ))
      change min (r.label (SemScheme.castCell he.symm d)) (ofOrd (γ + 1)) =
        min (q.label d) (ofOrd (γ + 1)) at hc
      rw [← hc] at hh
      exact hh.trans_le (min_le_left _ _)

end FiniteCutReceiving
end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.CapReceivingPositive
section _Consolidated_002

/-! # Complete positive-root cap receiving using an actual positive chart

The finite singleton attachment is constructed by the ordinary finite supplier.
No actual singleton chart, target modelhood, uniformity or dominance is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FiniteCutReceiving
open TypeTower StageType KnightRealization Value ExtOrd CellScheme.restrictFace
universe w
variable {α : LimitStage} {M : Type w} {R : KnightRealization α M}

/-- A single positive chart bootstraps empty-root receiving. -/
theorem of_positive_chart (hcons : R.IsExactParentConsistent)
    (hchart : ∃ (m : ℕ) (u : Fin (m + 1) ↪ M) (P : S α.1 (m + 1)), R.eval u = some P)
    (hpos : ∀ {n : ℕ}, 0 < n → ∀ (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
      ∀ q : S α.1 (n + 1), IsCoface p q →
        ∀ δ : ExtOrd, ⊥ < δ → δ < ofOrd α.1 →
          ∃ (y : M) (hy : y ∉ Set.range t) (r : S α.1 (n + 1)),
            R.eval (snoc t y hy) = some r ∧ ∃ he : r.scheme = q.scheme,
              ∀ d, min (r.label d) δ = min (q.label (SemScheme.castCell he d)) δ) :
    FiniteCutReceiving R := by
  intro n t p hp q hqp δ hδ hδα
  cases n with
  | succ n => exact hpos (Nat.succ_pos n) t p hp q hqp δ hδ hδα
  | zero =>
    obtain ⟨m, u, P, hP⟩ := hchart
    obtain ⟨Q, hQP, hQq, _⟩ := exists_amalgam_point (CanonicalCoatomSupply.supply α.2)
      m (Fin.last (m + 1)) P q
    have hcof : IsCoface P Q := by
      change typeMap Fin.castSuccEmb Q = some P
      rw [castSuccEmb_eq_succAboveEmb_last]
      exact hQP
    obtain ⟨y, hy, r, hr, he, hcap⟩ := hpos (Nat.succ_pos m) u P hP Q hcof δ hδ hδα
    obtain ⟨rs, rl, rb, rr⟩ := r
    dsimp only at he
    subst rs
    let r : S α.1 (m + 2) := ⟨Q.scheme, rl, rb, rr⟩
    let f := pointEmb (Fin.last (m + 1))
    have hv : Finset.univ.image f ∈ Q.scheme.scheme.plan :=
      (typeMap_isSome_iff f Q).mp (by rw [hQq]; rfl)
    have heq : Q.restrictFace f hv = q :=
      Option.some.inj ((typeMap_eq_some f Q hv).symm.trans hQq)
    have hlabels : ∀ {a b : S α.1 1} (h : a = b) (d : Cell a.scheme.scheme),
        a.label d = b.label (SemScheme.castCell (congrArg StageType.scheme h) d) := by
      intro a b h d
      cases h
      rfl
    have hy0 : y ∉ Set.range t := fun ⟨i, _⟩ => i.elim0
    have htup : f.trans (snoc u y hy) = snoc t y hy0 := by
      ext i
      obtain rfl : i = Fin.last 0 := Subsingleton.elim _ _
      change snoc u y hy (Fin.last (m + 1)) = snoc t y hy0 (Fin.last 0)
      simp only [snoc_apply_last]
    have hscheme := congrArg StageType.scheme heq
    change (r.restrictFace f hv).scheme = q.scheme at hscheme
    refine ⟨y, hy0, r.restrictFace f hv, ?_, hscheme, ?_⟩
    · rw [← htup, hcons _ r f hr]
      exact typeMap_eq_some f r hv
    · intro d
      exact (hcap (toCell Q.scheme.scheme f hv d)).trans
        (congrArg (fun x => min x δ) (hlabels heq d))

/-- Nonemptiness and covering supply the positive chart, without a model request clause. -/
theorem of_positive (hne : Nonempty M) (hcons : R.IsExactParentConsistent)
    (hcover : R.IsInitialSegmentCovering)
    (hpos : ∀ {n : ℕ}, 0 < n → ∀ (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
      ∀ q : S α.1 (n + 1), IsCoface p q →
        ∀ δ : ExtOrd, ⊥ < δ → δ < ofOrd α.1 →
          ∃ (y : M) (hy : y ∉ Set.range t) (r : S α.1 (n + 1)),
            R.eval (snoc t y hy) = some r ∧ ∃ he : r.scheme = q.scheme,
              ∀ d, min (r.label d) δ = min (q.label (SemScheme.castCell he d)) δ) :
    FiniteCutReceiving R := by
  refine of_positive_chart hcons ?_ hpos
  obtain ⟨x⟩ := hne
  let t : Fin 1 ↪ M := ⟨fun _ => x, fun a b _ => Subsingleton.elim a b⟩
  obtain ⟨k, u, _, hu⟩ := hcover t
  obtain ⟨P, hP⟩ := Option.isSome_iff_exists.mp hu
  refine ⟨k, ?_⟩
  have hh : ∃ (u : Fin (1 + k) ↪ M) (P : S α.1 (1 + k)), R.eval u = some P :=
    ⟨u, P, hP⟩
  rw [Nat.add_comm 1 k] at hh
  exact hh

end VaughtConjecture.Knight.FiniteCutReceiving

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.TopFreePinnedExtension
section _Consolidated_003

/-! # Top-free pinned extensions for capped requests

The exact finite supplier is capped only after choosing a proper self-visible bound
above the entire old master and the observation cutoff. The master stays literal;
the donor retains its exact scheme and every observation, but need not retain tops.
No self-visibility of the observation cutoff itself is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.TopFreePinnedExtension
open TypeTower StageType Value ExtOrd FixedHeight CellScheme.restrictFace

variable {β : LimitStage} {n m : ℕ}

noncomputable def cap (Q : S β.1 (n + 1)) (γ : ExtOrd)
    (hγ : extVisibilityReplace γ (n + 1) (n + 1) = γ) (hγβ : γ < ofOrd β.1) :
    S β.1 (n + 1) where
  scheme := Q.scheme
  label d := min (Q.label d) γ
  label_bound _ := Or.inl ((min_le_right _ _).trans_lt hγβ)
  respects := FiniteCutCapping.respects_cap Q.respects hγ

theorem cap_typeMap_fixed (Q : S β.1 (n + 1)) (γ : ExtOrd)
    (hγ : extVisibilityReplace γ (n + 1) (n + 1) = γ) (hγβ : γ < ofOrd β.1)
    (f : Fin m ↪ Fin (n + 1)) (P : S β.1 m) (hf : typeMap f Q = some P)
    (hP : ∀ d, P.label d ≤ γ) : typeMap f (cap Q γ hγ hγβ) = some P := by
  have hv := (typeMap_isSome_iff f Q).mp (by rw [hf]; rfl)
  have he := Option.some.inj ((typeMap_eq_some f Q hv).symm.trans hf)
  subst P
  rw [typeMap_eq_some f (cap Q γ hγ hγβ) hv]
  congr 1
  refine StageType.ext (t₁ := (cap Q γ hγ hγβ).restrictFace f hv)
    (t₂ := Q.restrictFace f hv) rfl ?_
  apply heq_of_eq
  funext d
  exact min_eq_left (hP d)

/-- An arbitrary prescribed donor over a visible face of a top-free master is
received at any proper observation cutoff by a top-free literal master extension.
Includes the empty master/root, bottom cutoff and donor labels equal to top. -/
theorem exists_pinned {N n : ℕ} (P : S β.1 N) (hP : ∀ d, P.label d ≠ ⊤)
    (g : Fin n ↪ Fin N) (p : S β.1 n) (hg : typeMap g P = some p)
    (q : S β.1 (n + 1)) (hq : IsCoface p q)
    (δ : ExtOrd) (hδ : δ < ofOrd β.1) :
    ∃ Q : S β.1 (N + 1), IsCoface P Q ∧ (∀ d, Q.label d ≠ ⊤) ∧
      ∃ q' : S β.1 (n + 1), typeMap (extendFace g) Q = some q' ∧
        ∃ he : q'.scheme = q.scheme,
          ∀ d, min (q'.label d) δ = min (q.label (SemScheme.castCell he d)) δ := by
  classical
  obtain ⟨Q, hQP, hQq⟩ :=
    pinnedCofaceSupply_of_supply (CanonicalCoatomSupply.supply β.2) P g p hg q hq
  let v : Cell P.scheme.scheme ⊕ Unit → ExtOrd := Sum.elim P.label (fun _ => δ)
  have hv : ∀ i, v i < ofOrd β.1 := by
    intro i
    cases i with
    | inl d => exact (P.label_bound d).resolve_right (hP d)
    | inr u => exact hδ
  obtain ⟨γ, hγ, _, hvγ, hγβ⟩ :=
    FiniteCutCapping.exists_cap_below_limit v β.2 hv (N + 1)
  have hδγ : δ ≤ γ := hvγ (.inr ())
  have hPγ : ∀ d, P.label d ≤ γ := fun d => hvγ (.inl d)
  let Q' := cap Q γ hγ hγβ
  have hqvis := (typeMap_isSome_iff (extendFace g) Q).mp (by rw [hQq]; rfl)
  have he := Option.some.inj ((typeMap_eq_some (extendFace g) Q hqvis).symm.trans hQq)
  subst q
  refine ⟨Q', cap_typeMap_fixed Q γ hγ hγβ Fin.castSuccEmb P hQP hPγ,
    fun d => ne_top_of_lt ((min_le_right (Q.label d) γ).trans_lt hγβ),
    Q'.restrictFace (extendFace g) hqvis, typeMap_eq_some (extendFace g) Q' hqvis, rfl, ?_⟩
  intro d
  change min (min _ γ) δ = min _ δ
  rw [min_assoc, min_eq_right hδγ]
  rfl

end VaughtConjecture.Knight.TopFreePinnedExtension

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.TopFreeCapHenkin
section _Consolidated_004

/-! # Capped scheduling with top-free masters

Requests specify a whole coface and an observation cutoff. The existence endpoint
uses the shared finite-master dense-set scheduler: absorb the root, then resolve
the request permanently. Each finite step uses the constructed top-free pinned
extension, and every union label comes from a top-free finite master.

The historical repeated-run statements remain for compatibility, but neither
existence endpoint uses them. Only the donor is approximated at a cutoff; the old
master is always retained literally. No exact realization of a top donor is claimed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.TopFreeCapHenkin
open TypeTower StageType Value ExtOrd KnightRealization FixedHeight AmalgamationPlan
universe w
variable {β : LimitStage} {M : Type w}

structure State (β : LimitStage) (M : Type w) extends RunState β M where
  proper : ∀ d, P.label d ≠ ⊤

theorem State.topFree (st : State β M) {n : ℕ} (t : Fin n ↪ M)
    (p : S β.1 n) (hp : st.A.eval t = some p) : ∀ d, p.label d ≠ ⊤ := by
  obtain ⟨f, rfl⟩ := st.hM t (by rw [hp]; rfl)
  have hf : typeMap f st.P = some p := (st.hA.consistent _ _ f st.htup).symm.trans hp
  have hv := (typeMap_isSome_iff f st.P).mp (by rw [hf]; rfl)
  have he := Option.some.inj ((typeMap_eq_some f st.P hv).symm.trans hf)
  subst p
  exact fun d => st.proper _

noncomputable def initial (β : LimitStage) (M : Type w) : State β M :=
  { initState β M with
    proper := by
      intro d
      have hp := (initState β M).P.scheme.scheme.grade_pos d
      have h := FiniteCoverReceiving.grade_le_points (initState β M).P.scheme d
      change (initState β M).P.scheme.scheme.grade d ≤ 0 at h
      omega }

theorem install (st : State β M) {y : M} (hy : y ∉ Set.range st.tup)
    (Q : S β.1 (st.N + 1)) (hQ : IsCoface st.P Q) (hproper : ∀ d, Q.label d ≠ ⊤) :
    ∃ st' : State β M, Extends st.A st'.A ∧ Set.range st.tup ⊆ Set.range st'.tup ∧
      st'.A.eval (snoc st.tup y hy) = some Q ∧ y ∈ Set.range st'.tup := by
  let st' : State β M := ⟨RunState.ofMaster ⟨_, snoc st.tup y hy, Q⟩, hproper⟩
  have hm : st.toRunState.master ≤ st'.toRunState.master :=
    ⟨Fin.castSuccEmb, castSuccEmb_trans_snoc st.tup y hy, hQ⟩
  exact ⟨st', RunState.extends_of_master hm, hm.range_mono, st'.htup,
    ⟨Fin.last _, snoc_apply_last st.tup y hy⟩⟩

abbrev Request (β : LimitStage) (M : Type w) :=
  Σ n, (Fin n ↪ M) × Σ p : S β.1 n,
    {q : S β.1 (n + 1) // IsCoface p q} × {ν : Ordinal.{0} // ν < β.1}

def Applicable (A : KnightRealization β M) : Request β M → Prop
  | ⟨_, t, p, _, _⟩ => A.eval t = some p

def Serves (A : KnightRealization β M) : Request β M → Prop
  | ⟨n, t, _, q, ν⟩ =>
    ∃ (y : M) (hy : y ∉ Set.range t) (r : S β.1 (n + 1)),
      A.eval (snoc t y hy) = some r ∧ ∃ he : r.scheme = q.1.scheme,
        ∀ d, min (r.label d) (ofOrd ν.1) =
          min (q.1.label (SemScheme.castCell he d)) (ofOrd ν.1)

theorem service [Infinite M] (st : State β M) (r : Request β M)
    (hr : Applicable st.A r) :
    ∃ st' : State β M, Extends st.A st'.A ∧ Set.range st.tup ⊆ Set.range st'.tup ∧
      Serves st'.A r := by
  obtain ⟨n, t, p, q, ν⟩ := r
  obtain ⟨f, hf⟩ := st.hM t (by rw [show st.A.eval t = some p from hr]; rfl)
  have hface : typeMap f st.P = some p := by
    have hh := st.hA.consistent _ _ f st.htup
    rw [hf] at hh
    exact hh.symm.trans hr
  obtain ⟨Q, hQP, hQtop, q', hQq, he, hcap⟩ := TopFreePinnedExtension.exists_pinned
    st.P st.proper f p hface q.1 q.2 (ofOrd ν.1) (ofOrd_lt_ofOrd.mpr ν.2)
  obtain ⟨y, hy, _⟩ := exists_fresh st.hA.finite st.tup
  obtain ⟨st', hext, hrange, hQ, _⟩ := install st hy Q hQP hQtop
  have hyt : y ∉ Set.range t := by
    rintro ⟨i, rfl⟩
    exact hy ⟨f i, congrArg (fun e : Fin n ↪ M => e i) hf⟩
  refine ⟨st', hext, hrange, y, hyt, q', ?_, he, hcap⟩
  have htup : (extendFace f).trans (snoc st.tup y hy) = snoc t y hyt := by
    subst t
    exact extendFace_trans_snoc f hy hyt
  rw [← htup]
  rw [st'.hA.consistent _ Q (extendFace f) hQ]
  exact hQq

theorem absorb (st : State β M) {x : M} (hx : x ∉ Set.range st.tup) :
    ∃ st' : State β M, Extends st.A st'.A ∧ Set.range st.tup ⊆ Set.range st'.tup ∧
      x ∈ Set.range st'.tup := by
  obtain ⟨q, _, hq⟩ := exists_highGrade_coface (CanonicalCoatomSupply.supply β.2)
    st.P 0 β.2.pos
  obtain ⟨Q, hQ, hproper, _⟩ := TopFreePinnedExtension.exists_pinned st.P st.proper
    (Function.Embedding.refl _) st.P (typeMap_refl _) q hq ⊥ (bot_lt_ofOrd _)
  obtain ⟨st', hext, hrange, _, hx'⟩ := install st hx Q hQ hproper
  exact ⟨st', hext, hrange, hx'⟩

def StepServes (A : KnightRealization β M) (st : State β M) : Request β M ⊕ M → Prop
  | .inl r => Applicable A r → Serves st.A r
  | .inr x => x ∈ Set.range st.tup

theorem step [Infinite M] (st : State β M) (i : Request β M ⊕ M) :
    ∃ st' : State β M, Extends st.A st'.A ∧ Set.range st.tup ⊆ Set.range st'.tup ∧
      StepServes st.A st' i := by
  classical
  cases i with
  | inl r =>
    by_cases hr : Applicable st.A r
    · obtain ⟨st', hext, hrange, hs⟩ := service st r hr
      exact ⟨st', hext, hrange, fun _ => hs⟩
    · exact ⟨st, Extends.refl _, subset_rfl, fun h => False.elim (hr h)⟩
  | inr x =>
    by_cases hx : x ∈ Set.range st.tup
    · exact ⟨st, Extends.refl _, subset_rfl, hx⟩
    · exact absorb st hx

noncomputable def run [Infinite M] (e : ℕ → Request β M ⊕ M) : ℕ → State β M
  | 0 => initial β M
  | k + 1 => (step (run e k) (e k)).choose

theorem run_spec [Infinite M] (e : ℕ → Request β M ⊕ M) (k : ℕ) :
    Extends (run e k).A (run e (k + 1)).A ∧
      Set.range (run e k).tup ⊆ Set.range (run e (k + 1)).tup ∧
      StepServes (run e k).A (run e (k + 1)) (e k) :=
  (step (run e k) (e k)).choose_spec

theorem run_chain [Infinite M] (e : ℕ → Request β M ⊕ M) (k : ℕ) :
    Extends (run e k).A (run e (k + 1)).A := (run_spec e k).1

theorem run_range_mono [Infinite M] (e : ℕ → Request β M ⊕ M) {j k : ℕ} (hjk : j ≤ k) :
    Set.range (run e j).tup ⊆ Set.range (run e k).tup := by
  induction hjk with
  | refl => exact subset_rfl
  | step _ ih => exact ih.trans (run_spec e _).2.1

/-- A serviced observation is a literal finite evaluation, so it persists. -/
theorem Serves.mono {A B : KnightRealization β M} (h : Extends A B)
    {r : Request β M} (hr : Serves A r) : Serves B r := by
  obtain ⟨n, t, p, q, ν⟩ := r
  obtain ⟨y, hy, s, hs, he, hcap⟩ := hr
  exact ⟨y, hy, s, h _ _ hs, he, hcap⟩

/-- The cutoff belongs to the task's answer predicate, not to master extension. -/
def task : Request β M → RootedTask knightTower β M
  | r@⟨n, t, p, _, _⟩ => ⟨n, t, p, fun A => Serves A r, fun h hs => hs.mono h⟩

theorem run_receiving [Infinite M] (e : ℕ → Request β M ⊕ M)
    (he : ∀ x k, ∃ m, k ≤ m ∧ e m = x) :
    FiniteCutReceiving (chainLimit fun k => (run e k).A) := by
  intro n t p hp q hq δ hδ hδβ
  obtain ⟨ν, rfl, hν⟩ : ∃ ν : Ordinal.{0}, δ = ofOrd ν ∧ ν < β.1 := by
    rcases ExtOrd.cases δ with rfl | rfl | ⟨ν, rfl⟩
    · exact False.elim (lt_irrefl _ hδ)
    · exact False.elim ((not_lt_of_ge le_top) hδβ)
    · exact ⟨ν, rfl, ofOrd_lt_ofOrd.mp hδβ⟩
  let r : Request β M := ⟨n, t, p, ⟨q, hq⟩, ⟨ν, hν⟩⟩
  obtain ⟨k, hk⟩ := chainLimit_eval_some_exists hp
  obtain ⟨m, hkm, hem⟩ := he (.inl r) k
  have hs := (run_spec e m).2.2
  rw [hem] at hs
  have hr : Applicable (run e m).A r := extends_of_le (run_chain e) hkm _ _ hk
  exact (hs hr).mono (extends_chainLimit (run_chain e) (m + 1))

theorem run_covering [Infinite M] (e : ℕ → Request β M ⊕ M)
    (he : ∀ x k, ∃ m, k ≤ m ∧ e m = x) :
    (chainLimit fun k => (run e k).A).IsInitialSegmentCovering := by
  intro n t
  have habs : ∀ i : Fin n, ∃ k, t i ∈ Set.range (run e k).tup := by
    intro i
    obtain ⟨m, _, hm⟩ := he (.inr (t i)) 0
    have hs := (run_spec e m).2.2
    rw [hm] at hs
    exact ⟨m + 1, hs⟩
  choose ks hks using habs
  let k := Finset.univ.sup ks
  have ht : ∀ i, t i ∈ Set.range (run e k).tup := fun i =>
    run_range_mono e (Finset.le_sup (Finset.mem_univ i)) (hks i)
  obtain ⟨m, s, hst, hs⟩ := initialSegmentCover_of_mastered (run e k).hA.consistent
    (by rw [(run e k).htup]; rfl) t ht
  obtain ⟨Q, hQ⟩ := Option.isSome_iff_exists.mp hs
  exact ⟨m, s, hst, by rw [extends_chainLimit (run_chain e) k s Q hQ]; rfl⟩

theorem run_topFree [Infinite M] (e : ℕ → Request β M ⊕ M)
    {n : ℕ} (t : Fin n ↪ M) (p : S β.1 n)
    (hp : (chainLimit fun k => (run e k).A).eval t = some p) : ∀ d, p.label d ≠ ⊤ := by
  obtain ⟨k, hk⟩ := chainLimit_eval_some_exists hp
  exact (run e k).topFree t p hk

/-- Invisible faces of an old master remain undefined in the union. Mere
preservation of defined evaluations would not state this receipt. -/
theorem run_invisible [Infinite M] (e : ℕ → Request β M ⊕ M) (k : ℕ)
    {n : ℕ} (f : Fin n ↪ Fin (run e k).N)
    (hf : Finset.univ.image f ∉ (run e k).P.scheme.scheme.plan) :
    (chainLimit fun k => (run e k).A).eval (f.trans (run e k).tup) = none :=
  eval_invisible_of_master (chainLimit_consistent (run_chain e) (fun k => (run e k).hA.consistent))
    (extends_chainLimit (run_chain e) k _ _ (run e k).htup) f hf

theorem run_isModel [Infinite M] (e : ℕ → Request β M ⊕ M)
    (he : ∀ x k, ∃ m, k ≤ m ∧ e m = x) :
    (chainLimit fun k => (run e k).A).IsModel :=
  FiniteCutReceiving.isModel (run_receiving e he) inferInstance
    (chainLimit_consistent (run_chain e) (fun k => (run e k).hA.consistent))
    (run_covering e he)

/-- At every countable limit stage there is a top-free model on any countable
infinite carrier. The request alphabet is countable, not asserted computable. -/
theorem exists_topFree_model [Countable M] [Infinite M]
    (hβ : β.1.card ≤ Cardinal.aleph0) :
    ∃ R : KnightRealization β M, R.IsModel ∧
      ∀ {n} (t : Fin n ↪ M) (p : S β.1 n), R.eval t = some p → ∀ d, p.label d ≠ ⊤ := by
  have : ∀ n : ℕ, Countable (S β.1 n) := StageType.countable_S hβ
  have : Countable {ν : Ordinal.{0} // ν < β.1} := countable_lt hβ
  have : Countable (Request β M) := by unfold Request; infer_instance
  let master : State β M → FiniteMaster knightTower β M := fun s => s.toRunState.master
  have habs : ∀ s x, ∃ t, master s ≤ master t ∧ x ∈ Set.range (master t).tuple := by
    intro s x
    by_cases hx : x ∈ Set.range s.tup
    · exact ⟨s, le_rfl, hx⟩
    · obtain ⟨t, hext, _, ht⟩ := absorb s hx
      exact ⟨t, RunState.master_extends hext, ht⟩
  have hserve : ∀ s r, (master s).chart.eval (task r).root = some (task r).base →
      ∃ t, master s ≤ master t ∧ (task r).Served (master t).chart := by
    intro s r hr
    obtain ⟨n, t, p, q, ν⟩ := r
    change s.toRunState.master.chart.eval t = some p at hr
    rw [RunState.chart_eq] at hr
    obtain ⟨s', hext, _, hs'⟩ := service s ⟨n, t, p, q, ν⟩ hr
    exact ⟨s', RunState.master_extends hext, s'.toRunState.chart_eq.symm ▸ hs'⟩
  obtain ⟨R, hc, hcover, _, hs, hfinite⟩ :=
    FiniteMasterScheduler.exists_realization master habs task hserve (initial β M)
  have hreceiving : FiniteCutReceiving R := by
    intro n t p hp q hq δ hδ hδβ
    obtain ⟨ν, rfl, hν⟩ : ∃ ν : Ordinal.{0}, δ = ofOrd ν ∧ ν < β.1 := by
      rcases ExtOrd.cases δ with rfl | rfl | ⟨ν, rfl⟩
      · exact False.elim (lt_irrefl _ hδ)
      · exact False.elim ((not_lt_of_ge le_top) hδβ)
      · exact ⟨ν, rfl, ofOrd_lt_ofOrd.mp hδβ⟩
    exact hs ⟨n, t, p, ⟨q, hq⟩, ⟨ν, hν⟩⟩ hp
  refine ⟨R, hreceiving.isModel inferInstance hc
    (hcover.toInitialSegment knightTower_permTotal hc.isVisibleFaceConsistent), ?_⟩
  intro n t p hp
  obtain ⟨s, hs⟩ := hfinite t p hp
  exact s.topFree t p (s.toRunState.chart_eq ▸ hs)

theorem exists_terminal_model [Countable M] [Infinite M]
    (hβ : β.1.card ≤ Cardinal.aleph0) :
    ∃ R : KnightRealization β M, R.IsModel ∧
      ∀ (γ : LimitStage) (hβγ : β < γ), R.NoProlongationToIn IsModelClass hβγ.le := by
  obtain ⟨R, hR, htop⟩ := exists_topFree_model (M := M) hβ
  exact ⟨R, hR, fun _ hβγ => hR.noProlongation_of_topFree hβγ htop⟩

end VaughtConjecture.Knight.TopFreeCapHenkin

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.ConstructedTerminalLoss
section _Consolidated_005

/-! # Nonempty losses and the lower spectrum bound without global termination

The top-free capped scheduler constructs a terminal model at every countable
block. Unique expansion puts its base class in that block's successor loss.
These losses are disjoint, so choosing one class in each injects the countable
ordinals into the counted classes. No classification or global termination is
used to produce these witnesses or obtain the lower cardinal bound.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.ExpansionDomain

open TypeTower KnightRealization Cardinal StoppingRankFiltration

/-- Every countable block has a nonempty successor loss, supplied by a locally
constructed top-free terminal model. This includes block zero. -/
theorem loss_nonempty {ξ : Ordinal.{0}} (hξ : ξ < (aleph 1).ord) :
    (domain ξ \ domain (ξ + 1)).Nonempty := by
  obtain ⟨W, hW, hterm⟩ := TopFreeCapHenkin.exists_terminal_model
    (β := blockStage ξ) (M := ℕ)
    (Cardinal.lt_aleph_one_iff.mp (Cardinal.lt_ord.mp (blockLevel_lt_ord_aleph_one hξ)))
  exact ⟨_, terminalModel_mem_loss ⟨W, hW,
    hterm _ (blockStage_strictMono (Order.lt_add_one_iff.mpr le_rfl))⟩⟩

/-- In particular successor losses are cofinally nonempty below `ω₁`. -/
theorem cofinal_losses (η : Ordinal.{0}) (hη : η < (aleph 1).ord) :
    ∃ ξ, η ≤ ξ ∧ ξ < (aleph 1).ord ∧ (domain ξ \ domain (ξ + 1)).Nonempty :=
  ⟨η, le_rfl, hη, loss_nonempty hη⟩

/-- The lower bound comes from disjoint successor losses, not from a stopping
rank or a theorem asserting that every class eventually departs. -/
theorem aleph_one_le_classes : aleph 1 ≤ #Classes := by
  classical
  choose q hq using fun ξ : Set.Iio (aleph 1).ord => loss_nonempty ξ.2
  have hinj : Function.Injective q := by
    intro ξ η heq
    apply Subtype.ext
    apply le_antisymm
    · by_contra hle
      exact (hq η).2 (domain_antitone (Order.add_one_le_of_lt (lt_of_not_ge hle))
        (heq ▸ (hq ξ).1))
    · by_contra hle
      exact (hq ξ).2 (domain_antitone (Order.add_one_le_of_lt (lt_of_not_ge hle))
        (heq.symm ▸ (hq η).1))
  simpa only [CountableLoss.mk_Iio_ord_aleph_one] using Cardinal.mk_le_of_injective hinj

end VaughtConjecture.Knight.ExpansionDomain

end

end _Consolidated_005
