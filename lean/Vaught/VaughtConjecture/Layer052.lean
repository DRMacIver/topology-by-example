/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer017
public import VaughtConjecture.Layer020
public import VaughtConjecture.Layer028
public import VaughtConjecture.Layer031
public import VaughtConjecture.ModelTheory.ProjectedExtension

/-!
# `VaughtConjecture.Layer052`

DAG-level consolidated bundle of 4 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.CapReceivingReduction
section _Consolidated_001

/-! # Direct reduction and cofinal reflection of finite-cut receiving

Reduction repairs the donor to the actual upper root using only its finite
bountifulness. Reflection needs a reduct above the observation cutoff, not above
all donor labels. Neither proof assumes old modelhood or invokes its reduction
theorem. Structural consistency and covering transfer separately.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FiniteCutReceiving
open TypeTower StageType KnightRealization Value ExtOrd FiniteCoverReceiving
universe w
variable {M : Type w} {α β : LimitStage}

private theorem label_cast {δ : Ordinal.{0}} {n : ℕ} {p q : S δ n}
    (h : p = q) (d : Cell p.scheme.scheme) :
    q.label (SemScheme.castCell (congrArg StageType.scheme h) d) = p.label d := by
  cases h
  rfl

private theorem coface_read {δ : Ordinal.{0}} {n : ℕ}
    {p : S δ n} {q : S δ (n + 1)} (h : IsCoface p q)
    (d : Cell p.scheme.scheme) : q.label (h.extendsDomain.cellOf d) = p.label d := by
  have hp : q.restrictFace Fin.castSuccEmb h.extendsDomain.visible = p :=
    Option.some.inj ((typeMap_eq_some _ q h.extendsDomain.visible).symm.trans h)
  rw [← label_cast hp.symm d]
  rfl

/-- The actual upper root is restored before receiving; lower caps need not be lawful. -/
theorem reduct {R : KnightRealization β M} (hFC : FiniteCutReceiving R) (hαβ : α ≤ β) :
    FiniteCutReceiving (R.reduct hαβ) := by
  intro n t p hp q hqp δ hδ hδα
  obtain ⟨P, hP, rfl⟩ := Option.map_eq_some_iff.mp hp
  obtain ⟨ν, rfl, hν⟩ : ∃ ν : Ordinal.{0}, δ = ofOrd ν ∧ ν < α.1 := by
    rcases ExtOrd.cases δ with rfl | rfl | ⟨ν, rfl⟩
    · exact False.elim (lt_irrefl _ hδ)
    · exact False.elim ((not_lt_of_ge le_top) hδα)
    · exact ⟨ν, rfl, ofOrd_lt_ofOrd.mp hδα⟩
  let γ := ofOrd (ν + (n + 1 : ℕ))
  have hγα : γ < ofOrd α.1 := ofOrd_lt_ofOrd.mpr (add_nat_lt_limitStage hν _)
  have hγβ : γ < ofOrd β.1 := hγα.trans_le (ofOrd_le_ofOrd.mpr hαβ)
  have hδγ : ofOrd ν ≤ γ := ofOrd_le_ofOrd.mpr (le_add_nat ν _)
  have hD : ExtendsDomain P q.scheme :=
    ⟨hqp.extendsDomain.visible, hqp.extendsDomain.restrict⟩
  have hag : ∀ d, min (q.label (hD.cellOf d)) γ = min (P.label d) γ := by
    intro d
    have hd := coface_read hqp d
    change q.label (hD.cellOf d) = truncExt α.1 (P.label d) at hd
    rw [hd, min_truncExt_of_lt hγα]
  obtain ⟨⟨Ds, labels, bounds, lawful⟩, hDs, hup, hcap⟩ :=
    exists_stage_extends_capped hD q.respects (selfVis_ofOrd_add_nat ν (n + 1)) hγβ hag
  dsimp only at hDs
  subst Ds
  let u : S β.1 (n + 1) := ⟨q.scheme, labels, bounds, lawful⟩
  obtain ⟨y, hy, s, hs, he, hscap⟩ := hFC t P hP u hup γ (bot_lt_ofOrd _) hγβ
  refine ⟨y, hy, reduceType α.2 hαβ s,
    congrArg (Option.map (reduceType α.2 hαβ)) hs, he, ?_⟩
  intro d
  change min (truncExt α.1 (s.label d)) (ofOrd ν) = _
  rw [min_truncExt_of_lt (ofOrd_lt_ofOrd.mpr hν)]
  apply GradeTailRestoration.cap_below (M := γ) _ hδγ
  rw [hscap d]
  exact hcap (SemScheme.castCell he d)

/-- Reflection from sufficiently high literal reducts, without stabilizing donor labels. -/
theorem of_cofinal_reducts {R : KnightRealization α M}
    (hcof : ∀ ν : Ordinal.{0}, ν < α.1 →
      ∃ (β : LimitStage) (hβα : β ≤ α), ν < β.1 ∧ FiniteCutReceiving (R.reduct hβα)) :
    FiniteCutReceiving R := by
  intro n t p hp q hqp δ hδ hδα
  obtain ⟨ν, rfl, hν⟩ : ∃ ν : Ordinal.{0}, δ = ofOrd ν ∧ ν < α.1 := by
    rcases ExtOrd.cases δ with rfl | rfl | ⟨ν, rfl⟩
    · exact False.elim (lt_irrefl _ hδ)
    · exact False.elim ((not_lt_of_ge le_top) hδα)
    · exact ⟨ν, rfl, ofOrd_lt_ofOrd.mp hδα⟩
  obtain ⟨β, hβα, hνβ, hFC⟩ := hcof ν hν
  have hpβ : (R.reduct hβα).eval t = some (reduceType β.2 hβα p) :=
    congrArg (Option.map (reduceType β.2 hβα)) hp
  have hqβ : IsCoface (reduceType β.2 hβα p) (reduceType β.2 hβα q) :=
    (typeMap_reduceType_comm β.2 hβα Fin.castSuccEmb q).trans
      (congrArg (Option.map (reduceType β.2 hβα)) hqp)
  obtain ⟨y, hy, s, hs, he, hcap⟩ := hFC t _ hpβ _ hqβ (ofOrd ν)
    (bot_lt_ofOrd _) (ofOrd_lt_ofOrd.mpr hνβ)
  obtain ⟨s', hs', rfl⟩ := Option.map_eq_some_iff.mp hs
  change s'.scheme = q.scheme at he
  refine ⟨y, hy, s', hs', he, ?_⟩
  intro d
  have hc := hcap d
  change min (truncExt β.1 (s'.label d)) (ofOrd ν) =
    min (truncExt β.1 (q.label (SemScheme.castCell he d))) (ofOrd ν) at hc
  exact (min_truncExt_eq_iff (ofOrd_le_ofOrd.mpr hνβ.le)).mp hc

end VaughtConjecture.Knight.FiniteCutReceiving

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.OneSidedTransfer
section _Consolidated_002

/-! # One-sided uniform transfer into one receiving realization

The transfer step of the uniform finite-cover comparison needs only the target side. A
consistent cap-receiving realization at block `β + 1` receives any finite legal donor over its
actual root, and the received cover reduces to block `β` exactly as the donor does. There is no
source model: the donor is a lawful stage type, and its face along `f` must be the target's
actual root type literally (`typeMap f Q = some p`), not merely up to a cap.

This is one direction of one back-and-forth step. It is not a back-and-forth equivalence and
does not give an isomorphism: comparison needs the step in both directions, and the two-model
wrappers in `UniformCoverComparisonCore` apply it once in each direction. It is not a new
receiving construction either; it is `finiteCoverReceiving_of_receiving` at the cutoff
`blockStage β`, read as an exact reduction. For models, the ordinary receiver still supplies
the receiving hypothesis. This module imports neither that receiver nor any modelhood endpoint.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower KnightRealization StageType Value ExtOrd

universe w

/-- **One-sided uniform transfer.**  Let `W'` at block `β + 1` be exactly parent-consistent and
satisfy finite-cut receiving. A lawful donor `Q` on `m` points whose face along `f` is the actual
root type `p` of `tb` in `W'` is received over `tb` literally: some cover `ub` extends `tb` and
reduces to block `β` exactly as `Q` does, whatever the size of the cover.

Only the target is used. The empty root (`n = 0`) needs no separate case. Repeated
coordinates never reach this lemma: the root is an embedding, and the forth step handles a
repeated point through the chart's selector, without transfer. One direction of one step does
not give back-and-forth equivalence. -/
theorem receive_donor_uniform (β : Ordinal.{0}) {N : Type w}
    {W' : KnightRealization (blockStage (β + 1)) N} (hcons : W'.IsExactParentConsistent)
    (hFC : FiniteCutReceiving W') {n m : ℕ} (Q : S (blockStage (β + 1)).1 m)
    (f : Fin n ↪ Fin m) (tb : Fin n ↪ N) (p : S (blockStage (β + 1)).1 n)
    (hp : typeMap f Q = some p) (htb : W'.eval tb = some p) :
    ∃ (ub : Fin m ↪ N) (Q' : S (blockStage (β + 1)).1 m), f.trans ub = tb ∧
      W'.eval ub = some Q' ∧
      reduceType (blockStage β).2 (blockStage_le_succ β) Q' =
        reduceType (blockStage β).2 (blockStage_le_succ β) Q := by
  have hlt : (blockStage β).1 < (blockStage (β + 1)).1 :=
    Subtype.coe_lt_coe.mpr (blockStage_strictMono (Order.lt_add_one_iff.mpr le_rfl))
  obtain ⟨ub, Q', hfub, hub, hs, hagree⟩ :=
    FiniteCoverReceiving.finiteCoverReceiving_of_receiving hcons hFC Q f tb p hp htb
      (ofOrd (blockStage β).1) (bot_lt_ofOrd _) (ofOrd_lt_ofOrd.mpr hlt)
  refine ⟨ub, Q', hfub, hub, ext_of_scheme_label hs fun d => ?_⟩
  change truncExt (blockStage β).1 (Q'.label d) =
    truncExt (blockStage β).1 (Q.label (SemScheme.castCell hs d))
  exact min_eq_min_iff_truncExt_eq.mp (hagree d)

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.StructuralChartComparison
section _Consolidated_003

/-! # Structural chart comparison without modelhood

Exactly parent-consistent, covering, finite-cut receiving realizations supply actual
chart receipts at each block. Lowering uses the structural reduct laws and the existing
capped receiving reduction, not a modelhood theorem or inverse donor lifting. The one-sided
step needs covering only on the source and receiving only on the target. Both sides supply
these hypotheses for BF comparison.

Tuples are arbitrary coordinate selections from injective actual containers. Repeated
coordinates and empty roots are retained. Fixed block-zero structures are part of the
receipt, and an initial common chart is explicit. `RankedMatchingFamily` supplies the only
ordinal induction; this module constructs receipts and finite extension steps only.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.StructuralChartComparison

open TypeTower FirstOrder Language KnightRealization
open VaughtConjecture.ModelTheory

universe w w'

/-- The fixed block-zero chart language, identified with the ω-stage by `blockStage_zero`. -/
noncomputable abbrev baseLang := stageLang (blockStage 0)

theorem lowerChart {α β : LimitStage} (h : β ≤ α) {M : Type w} {N : Type w'}
    {W : KnightRealization α M} {W' : KnightRealization α N} {n : ℕ}
    {a : Fin n → M} {b : Fin n → N} (hc : HasCommonChart W W' a b) :
    HasCommonChart (W.reduct h) (W'.reduct h) a b := by
  obtain ⟨k, ta, tb, σ, p, hta, htb, ha, hb⟩ := hc
  refine ⟨k, ta, tb, σ, reduceType β.2 h p, ?_, ?_, ha, hb⟩
  · rw [Realization.reduct_eval, hta]; rfl
  · rw [Realization.reduct_eval, htb]; rfl

theorem reverseChart {α : LimitStage} {M : Type w} {N : Type w'}
    {W : KnightRealization α M} {W' : KnightRealization α N} {n : ℕ}
    {a : Fin n → M} {b : Fin n → N} (hc : HasCommonChart W W' a b) :
    HasCommonChart W' W b a := by
  obtain ⟨k, ta, tb, σ, p, hta, htb, ha, hb⟩ := hc
  exact ⟨k, tb, ta, σ, p, htb, hta, hb, ha⟩

/-- One structural forth step. Source consistency and generic covering produce a lawful
donor over the literal root; target consistency and receiving transfer it with one strict
block drop. No receiving on the source or covering on the target is needed. -/
theorem extend_commonChart (α : Ordinal.{0}) {M : Type w} {N : Type w'}
    (W : KnightRealization (blockStage (α + 1)) M)
    (W' : KnightRealization (blockStage (α + 1)) N)
    (hc : W.IsExactParentConsistent) (hcover : W.IsCovering)
    (hc' : W'.IsExactParentConsistent) (hr' : FiniteCutReceiving W')
    {n : ℕ} {a : Fin n → M} {b : Fin n → N} (seed : HasCommonChart W W' a b) (x : M) :
    ∃ y : N, HasCommonChart (W.reduct (blockStage_le_succ α))
      (W'.reduct (blockStage_le_succ α)) (Fin.snoc a x) (Fin.snoc b y) := by
  obtain ⟨k, ta, tb, σ, p, hta, htb, ha, hb⟩ := seed
  by_cases hmem : x ∈ Set.range ta
  · obtain ⟨j, hj⟩ := hmem
    refine ⟨tb j, lowerChart (blockStage_le_succ α) ?_⟩
    refine ⟨k, ta, tb, Fin.snoc σ j, p, hta, htb, ?_, ?_⟩
    · rw [Fin.comp_snoc, ha, hj]
    · rw [Fin.comp_snoc, hb]
  · obtain ⟨l, s, f, hfs, hsome⟩ := hcover (snoc ta x hmem)
    obtain ⟨P, hP⟩ := Option.isSome_iff_exists.mp hsome
    let g : Fin k ↪ Fin l := Fin.castSuccEmb.trans f
    have hseg : g.trans s = ta := by
      change (Fin.castSuccEmb.trans f).trans s = ta
      rw [Function.Embedding.trans_assoc, hfs, castSuccEmb_trans_snoc]
    have hface : typeMap g P = some p := by
      have he := hc s P g hP
      rw [hseg, hta] at he
      exact he.symm
    obtain ⟨ub, Q, hroot, hub, hred⟩ :=
      receive_donor_uniform α hc' hr' P g tb p hface htb
    have hx : s (f (Fin.last k)) = x := by
      have he := congrArg (fun t : Fin (k + 1) ↪ M => t (Fin.last k)) hfs
      simpa only [Function.Embedding.trans_apply, snoc_apply_last] using he
    have hsource : (s : Fin l → M) ∘ (fun i => g (σ i)) = a := by
      funext i
      have hi := congrArg (fun t : Fin k ↪ M => t (σ i)) hseg
      exact hi.trans (congrFun ha i)
    have htarget : (ub : Fin l → N) ∘ (fun i => g (σ i)) = b := by
      funext i
      have hi := congrArg (fun t : Fin k ↪ N => t (σ i)) hroot
      exact hi.trans (congrFun hb i)
    refine ⟨ub (f (Fin.last k)), ?_⟩
    refine ⟨l, s, ub, Fin.snoc (fun i => g (σ i)) (f (Fin.last k)),
      reduceType (blockStage α).2 (blockStage_le_succ α) P, ?_, ?_, ?_, ?_⟩
    · rw [Realization.reduct_eval, hP]; rfl
    · rw [Realization.reduct_eval, hub, ← hred]; rfl
    · rw [Fin.comp_snoc, hsource, hx]
    · rw [Fin.comp_snoc, htarget]

/-- Structural expansions with fixed bases and an actual common chart. Consistency,
covering and receiving are supplied directly; the carrier universes are independent. -/
structure Receipt (M : Type w) (N : Type w')
    (baseM : baseLang.Structure M) (baseN : baseLang.Structure N)
    (α : Ordinal.{0}) (n : ℕ) (a : Fin n → M) (b : Fin n → N) where
  source : KnightRealization (blockStage α) M
  target : KnightRealization (blockStage α) N
  source_consistent : source.IsExactParentConsistent
  target_consistent : target.IsExactParentConsistent
  source_covering : source.IsCovering
  target_covering : target.IsCovering
  source_receiving : FiniteCutReceiving source
  target_receiving : FiniteCutReceiving target
  source_base : stageStructureOf (source.reduct (blockStage_zero_le α)) = baseM
  target_base : stageStructureOf (target.reduct (blockStage_zero_le α)) = baseN
  chart : HasCommonChart source target a b

namespace Receipt

variable {M : Type w} {N : Type w'}
variable {baseM : baseLang.Structure M} {baseN : baseLang.Structure N}

/-- Lower every structural input with its existing reduct law, keeping the bases and tuples.
The receiving law is capped repair, not exact lifting of arbitrary lower donors. -/
noncomputable def lower {α β : Ordinal.{0}} (h : β ≤ α)
    {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (r : Receipt M N baseM baseN α n a b) : Receipt M N baseM baseN β n a b where
  source := r.source.reduct (blockStage_mono h)
  target := r.target.reduct (blockStage_mono h)
  source_consistent := r.source_consistent.reduct _
  target_consistent := r.target_consistent.reduct _
  source_covering := r.source_covering.reduct _
  target_covering := r.target_covering.reduct _
  source_receiving := FiniteCutReceiving.reduct r.source_receiving _
  target_receiving := FiniteCutReceiving.reduct r.target_receiving _
  source_base := by rw [Realization.reduct_reduct]; exact r.source_base
  target_base := by rw [Realization.reduct_reduct]; exact r.target_base
  chart := lowerChart _ r.chart

/-- Read back the complete atomic base diagram at the actual tuples, including repetitions. -/
theorem atomic {α : Ordinal.{0}} {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (r : Receipt M N baseM baseN α n a b) :
    @SameAtomicType baseLang M baseM n N baseN a b := by
  have he := sameAtomicType_of_commonChart
    (r.source_consistent.reduct (blockStage_zero_le α))
    (r.target_consistent.reduct (blockStage_zero_le α))
    (lowerChart (blockStage_zero_le α) r.chart)
  rw [r.source_base, r.target_base] at he
  exact he

/-- Receive one requested source point and retain a structural receipt one block lower. -/
theorem forth {α : Ordinal.{0}} {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (r : Receipt M N baseM baseN (α + 1) n a b) (x : M) :
    ∃ y : N, Nonempty (Receipt M N baseM baseN α (n + 1)
      (Fin.snoc a x) (Fin.snoc b y)) := by
  obtain ⟨y, he⟩ := extend_commonChart α r.source r.target
    r.source_consistent r.source_covering r.target_consistent r.target_receiving r.chart x
  let low := r.lower (show α ≤ α + 1 from le_self_add)
  exact ⟨y, ⟨{
    source := low.source
    target := low.target
    source_consistent := low.source_consistent
    target_consistent := low.target_consistent
    source_covering := low.source_covering
    target_covering := low.target_covering
    source_receiving := low.source_receiving
    target_receiving := low.target_receiving
    source_base := low.source_base
    target_base := low.target_base
    chart := he }⟩⟩

/-- Exchange sides for the back step. This does not assume the matching relation is symmetric. -/
def symm {α : Ordinal.{0}} {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (r : Receipt M N baseM baseN α n a b) : Receipt N M baseN baseM α n b a where
  source := r.target
  target := r.source
  source_consistent := r.target_consistent
  target_consistent := r.source_consistent
  source_covering := r.target_covering
  target_covering := r.source_covering
  source_receiving := r.target_receiving
  target_receiving := r.source_receiving
  source_base := r.target_base
  target_base := r.source_base
  chart := reverseChart r.chart

end Receipt

/-- Structural receipts form the existing graded family. The library, not this adapter,
owns the ordinal induction; an actual seed is still required for every comparison. -/
noncomputable def rankedFamily {M : Type w} {N : Type w'} [baseM : baseLang.Structure M]
    [baseN : baseLang.Structure N] (height : Ordinal.{0}) :
    RankedMatchingFamily baseLang M N height where
  Receipt := Receipt M N baseM baseN
  atomic := Receipt.atomic
  lower := fun h _ r => ⟨r.lower h⟩
  forth := fun _ r x => r.forth x
  back := by
    intro α n a b _ r y
    obtain ⟨x, ⟨r'⟩⟩ := r.symm.forth y
    exact ⟨x, ⟨r'.symm⟩⟩

/-- An explicit structural expansion/chart receipt gives bounded BF of the fixed bases. -/
theorem bfEquiv_of_receipt {M : Type w} {N : Type w'}
    [baseM : baseLang.Structure M] [baseN : baseLang.Structure N]
    {α : Ordinal.{0}} {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (r : Receipt M N baseM baseN α n a b) : BFEquiv (L := baseLang) α n a b :=
  (rankedFamily α).bfEquiv le_rfl r

/-- Exactly parent-consistent, covering, receiving realizations with an initial common
chart compare through their block index. No modelhood, countability or nonempty instance
is assumed, and the carriers may live in different universes. -/
theorem bfEquiv_of_commonChart (α : Ordinal.{0}) {M : Type w} {N : Type w'}
    (W : KnightRealization (blockStage α) M) (W' : KnightRealization (blockStage α) N)
    (hc : W.IsExactParentConsistent) (hcover : W.IsCovering) (hr : FiniteCutReceiving W)
    (hc' : W'.IsExactParentConsistent) (hcover' : W'.IsCovering) (hr' : FiniteCutReceiving W')
    {n : ℕ} {a : Fin n → M} {b : Fin n → N} (seed : HasCommonChart W W' a b) :
    @BFEquiv baseLang M (stageStructureOf (W.reduct (blockStage_zero_le α)))
      N (stageStructureOf (W'.reduct (blockStage_zero_le α))) α n a b := by
  let : baseLang.Structure M := stageStructureOf (W.reduct (blockStage_zero_le α))
  let : baseLang.Structure N := stageStructureOf (W'.reduct (blockStage_zero_le α))
  exact bfEquiv_of_receipt {
    source := W
    target := W'
    source_consistent := hc
    target_consistent := hc'
    source_covering := hcover
    target_covering := hcover'
    source_receiving := hr
    target_receiving := hr'
    source_base := rfl
    target_base := rfl
    chart := seed }

end VaughtConjecture.Knight.StructuralChartComparison

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.TopFreeTerminal
section _Consolidated_004

/-! # Elementary terminality of top-free realizations

High-grade dominance in a higher model produces a label above the old stage;
reduction turns that label into top. This is the existing elementary top-witness
argument, not the stable-continuation criterion. One defined tuple suffices.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.KnightRealization
open TypeTower
universe w
variable {α : LimitStage} {M : Type w} {R : KnightRealization α M}

theorem noProlongation_of_topFree {β : LimitStage} (hαβ : α < β)
    (htop : ∀ {n} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
      ∀ d, p.label d ≠ ⊤)
    {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n) (hp : R.eval t = some p) :
    R.NoProlongationToIn IsModelClass hαβ.le := by
  intro hprol
  obtain ⟨y, hy, q, hq, d, _, hd⟩ := sourceTopProduction_of_prolongsToIn hαβ hprol t p hp
  exact htop _ q hq d hd

theorem IsModel.noProlongation_of_topFree (hR : R.IsModel) {β : LimitStage} (hαβ : α < β)
    (htop : ∀ {n} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
      ∀ d, p.label d ≠ ⊤) : R.NoProlongationToIn IsModelClass hαβ.le := by
  obtain ⟨k, t, _, ht⟩ := hR.covering (Function.Embedding.ofIsEmpty : Fin 0 ↪ M)
  obtain ⟨p, hp⟩ := Option.isSome_iff_exists.mp ht
  exact KnightRealization.noProlongation_of_topFree hαβ htop t p hp

end VaughtConjecture.Knight.KnightRealization

end

end _Consolidated_004
