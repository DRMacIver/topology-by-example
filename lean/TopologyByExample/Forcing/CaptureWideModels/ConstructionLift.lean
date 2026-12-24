/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.Ground
public import TopologyByExample.Forcing.CaptureTheta.ExtraStart
public import TopologyByExample.Forcing.CaptureTheta.RegularOpen
import TopologyByExample.Forcing.CapturePatterns.Chain
import TopologyByExample.Forcing.Constructible.Axioms

/-!
# Lifting ground Sacks constructions `extraZero c n` across the wide preparation

In `notes/forcing/eight-models/extensions.md`, the perfect-tree construction
`c : Construction M₀.carrier` is built in the ground model `M₀` (where
`DiamondIn M₀.carrier` holds) rather than after the wide preparation
`prep aleph2In_mem true`. We prove:

1. `extraZeroLift s c n`: the lifted base order `(extraZero c n).lift hsub`
   inside `s.middle.carrier`.
2. `extraZeroLift_ccc`: `HasCCC s.middle.carrier (extraZeroLift s c n)`
   directly via `ccc_closed` on `prep aleph2In_mem true`.
3. `extraZeroLift_hasProjection`: `forgetZero c n k` remains a forcing
   projection `extraZeroLift s c (n + k) → extraZeroLift s c n` in `s.middle`.
4. `padRightEmbed`: `padRight n k` defines a genuine
   `CompleteEmbedding (extraZero c n) (extraZero c (n + k))` in `M₀`, and
   `padRightEmbedLift` lifts it to `s.middle` (ready for
   `PairLimitEmbed.completeEmbed_of_pad`!).
5. `WideSource.exists_ground_construction`: from `exists_ctm_constructible`,
   produces `s : WideSource.{u}` together with `c : Construction s.ground.carrier`
   such that `c.X = s.X` and `2^ℵ₁ = ℵ₂` holds in `s.middle`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureTheta CaptureWide

/-- Inclusion `s.ground.carrier ⊆ s.middle.carrier` for any `WideSource`. -/
theorem WideSource.ground_sub (s : WideSource.{u}) :
    s.ground.carrier ⊆ s.middle.carrier :=
  subset_genericExtension (prep (aleph2In_mem (M := s.ground.carrier)) true) s.generic.one_mem

/-- Lift the ground Sacks product `extraZero c n` into `s.middle.carrier`. -/
def extraZeroLift (s : WideSource.{u}) (c : Construction s.ground.carrier) (n : ℕ) :
    ForcingPoset s.middle.carrier :=
  (extraZero c n).lift s.ground_sub

/-- Every lifted Sacks product `extraZeroLift s c n` keeps `HasCCC` in `s.middle`
because `prep aleph2In_mem true` is countably closed. -/
theorem extraZeroLift_ccc (s : WideSource.{u}) (c : Construction s.ground.carrier) (n : ℕ) :
    HasCCC s.middle.carrier (extraZeroLift s c n) :=
  ccc_closed (chain_prep aleph2In_mem) s.generic (extraZero_ccc c n)

/-- `forgetZero c n k` remains a forcing projection between the lifted Sacks
products in `s.middle`. -/
theorem extraZeroLift_hasProjection (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (n k : ℕ) :
    HasProjection (extraZeroLift s c n) (extraZeroLift s c (n + k)) (forgetZero c n k) := by
  have hπ := hasProjection_extraZero c n k
  exact ⟨s.ground_sub hπ.mem, hπ.func, hπ.map_one, hπ.mono, hπ.onto, hπ.lift⟩

/-- Internal graph of `padRight n k : extraZero c n → extraZero c (n + k)`. -/
def padZeroGraph {M : CTM.{u}} (c : Construction M.carrier) (n k : ℕ) : ZFSet.{u} :=
  ZFSet.pairSep (fun p q ↦ q = padRight n k p) (extraZero c n).P (extraZero c (n + k)).P

/-- `padZeroGraph` belongs to `M.carrier`. -/
theorem padZeroGraph_mem {M : CTM.{u}} (c : Construction M.carrier) (n k : ℕ) :
    padZeroGraph c n k ∈ M.carrier := by
  have hfull : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have hdef_val : ∀ (i : ℕ), Definable2 M.carrier fun p y ↦
      (i < n → y = apply p (zfNat i)) ∧ (¬ i < n → y = rndBinSeqs.{u}) := fun i ↦ by
    have _ : zfNat.{u} i ∈ M.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega i)
    by_cases hi : i < n
    · have h1 : Definable2 M.carrier fun p y ↦ y = apply p (zfNat i) := by
        zfdef [def_app, app_mem]
      exact h1.of_iff fun _ _ ↦ by simp [hi]
    · exact (by zfdef : Definable2 M.carrier fun _ y ↦ y = rndBinSeqs.{u}).of_iff
        fun _ _ ↦ by simp [hi]
  have hfin : ∀ (m : ℕ), Definable2 M.carrier fun p q ↦
      ∀ i : Fin m, apply q (zfNat i.val) =
        if i.val < n then apply p (zfNat i.val) else rndBinSeqs.{u} := by
    intro m; induction m with
    | zero =>
      exact (by zfdef : Definable2 M.carrier fun _ _ ↦ True).of_iff
        fun _ _ ↦ ⟨fun _ i ↦ Fin.elim0 i, fun _ ↦ trivial⟩
    | succ m ih =>
      have hdv := hdef_val m
      have _ : zfNat.{u} m ∈ M.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega m)
      have hlast : Definable2 M.carrier fun p q ↦
          ∃ y ∈ M.carrier, y = apply q (zfNat m) ∧
            ((m < n → y = apply p (zfNat m)) ∧ (¬ m < n → y = rndBinSeqs.{u})) := by
        zfdef [def_app, app_mem, hdv]
      have hboth := ih.and hlast
      exact hboth.of_iff fun ρ hρ ↦ by
        dsimp only; constructor
        · rintro ⟨h1, _, _, hq, hl⟩ i
          refine Fin.lastCases ?_ (fun j ↦ h1 j) i
          dsimp only [Fin.last]
          rw [← hq]; split_ifs with hm
          · exact hl.1 hm
          · exact hl.2 hm
        · intro hall
          refine ⟨fun j ↦ hall j.castSucc, apply (ρ 1) (zfNat m),
            apply_mem (hρ 1) (TransitiveModel.trans omega_mem (zfNat_mem_omega m)),
            rfl, fun hm ↦ by simpa [hm] using hall (Fin.last m),
            fun hm ↦ by simpa [hm] using hall (Fin.last m)⟩
  have hdef : Definable2 M.carrier fun p q ↦
      p ∈ (extraZero c n).P ∧ q ∈ (extraZero c (n + k)).P ∧ q = padRight n k p := by
    have _ := (extraZero c n).P_mem
    have _ := (extraZero c (n + k)).P_mem
    have hd := (by zfdef [hfin (n + k)] : Definable2 M.carrier fun p q ↦
      p ∈ (extraZero c n).P ∧ q ∈ (extraZero c (n + k)).P ∧
        ∀ i : Fin (n + k), apply q (zfNat i.val) =
          if i.val < n then apply p (zfNat i.val) else rndBinSeqs.{u})
    exact hd.of_iff fun _ _ ↦ and_congr_right fun hp ↦ and_congr_right fun hq ↦ by
      have hpf := c.forest.mem_power.mp hp
      have hqf := c.forest.mem_power.mp hq
      constructor
      · intro hall
        refine func_ext hqf (padRight_func c hpf) fun i hi ↦ ?_
        obtain ⟨j, rfl⟩ := index_cases hi
        change apply _ (zfNat j.val) = apply (zfFinSeq (n + k) fun r : Fin (n + k) ↦
          if r.val < n then apply _ (zfNat r.val) else rndBinSeqs.{u}) (zfNat j.val)
        rw [tuple_apply]; exact hall j
      · intro he i; rw [he]; unfold padRight; rw [tuple_apply]
  have heq : padZeroGraph c n k = ZFSet.pairSep
      (fun p q ↦ p ∈ (extraZero c n).P ∧ q ∈ (extraZero c (n + k)).P ∧ q = padRight n k p)
      (extraZero c n).P (extraZero c (n + k)).P := by
    ext z; simp only [padZeroGraph, ZFSet.mem_pairSep]
    refine exists_congr fun p ↦ and_congr_right fun hp ↦ exists_congr fun q ↦
      and_congr_right fun hq ↦ and_congr_right fun _ ↦ ⟨fun h ↦ ⟨hp, hq, h⟩, fun h ↦ h.2.2⟩
  rw [heq]
  exact pairSep_mem hdef (extraZero c n).P_mem (extraZero c (n + k)).P_mem

/-- `padZeroGraph` is a total function `(extraZero c n).P → (extraZero c (n + k)).P`. -/
theorem padZeroGraph_func {M : CTM.{u}} (c : Construction M.carrier) (n k : ℕ) :
    ZFSet.IsFunc (extraZero c n).P (extraZero c (n + k)).P (padZeroGraph c n k) := by
  refine ⟨Filling.pairSep_subset, fun p hp ↦ ?_⟩
  have hpad : padRight n k p ∈ (extraZero c (n + k)).P :=
    c.forest.mem_power.mpr (padRight_func c (c.forest.mem_power.mp hp))
  exact ⟨padRight n k p, Filling.pair_mem_pairSep.mpr ⟨hp, hpad, rfl⟩,
    fun _ hq ↦ (Filling.pair_mem_pairSep.mp hq).2.2⟩

/-- Evaluation of `padZeroGraph`. -/
theorem apply_padZeroGraph {M : CTM.{u}} (c : Construction M.carrier) {n k : ℕ}
    {p : ZFSet.{u}} (hp : p ∈ (extraZero c n).P) :
    apply (padZeroGraph c n k) p = padRight n k p :=
  apply_eq_of_mem (isFunction_of_isFunc (padZeroGraph_func c n k))
    (Filling.pair_mem_pairSep.mpr ⟨hp,
      c.forest.mem_power.mpr (padRight_func c (c.forest.mem_power.mp hp)), rfl⟩)

/-- `padRight n k` is a genuine `CompleteEmbedding (extraZero c n) (extraZero c (n + k))`. -/
def padRightEmbed {M : CTM.{u}} (c : Construction M.carrier) (n k : ℕ) :
    CompleteEmbedding (extraZero c n) (extraZero c (n + k)) where
  fn := padZeroGraph c n k
  fn_mem := padZeroGraph_mem c n k
  isFunc := padZeroGraph_func c n k
  map_one := by
    rw [apply_padZeroGraph c (extraZero c n).one_mem_P]
    refine func_ext (padRight_func c (c.forest.mem_power.mp (extraZero c n).one_mem_P))
      (c.forest.mem_power.mp (extraZero c (n + k)).one_mem_P) fun i hi ↦ ?_
    obtain ⟨j, rfl⟩ := index_cases hi
    change apply (zfFinSeq (n + k) fun r : Fin (n + k) ↦
      if r.val < n then apply (extraZero c n).one (zfNat r.val) else rndBinSeqs) (zfNat j.val) =
      apply (extraZero c (n + k)).one (zfNat j.val)
    rw [tuple_apply]
    split_ifs with h
    · exact (tuple_apply (f := fun _ : Fin n ↦ rndBinSeqs) ⟨j.val, h⟩).trans
        (tuple_apply (f := fun _ : Fin (n + k) ↦ rndBinSeqs) j).symm
    · exact (tuple_apply (f := fun _ : Fin (n + k) ↦ rndBinSeqs) j).symm
  mono := fun p hp q hq hle ↦ by
    rw [apply_padZeroGraph c hp, apply_padZeroGraph c hq]
    obtain ⟨hpf, hqf, hsub⟩ := c.forest.le_iff.mp hle
    refine c.forest.le_iff.mpr ⟨padRight_func c hpf, padRight_func c hqf, fun i hi ↦ ?_⟩
    obtain ⟨j, rfl⟩ := index_cases hi
    change apply (zfFinSeq (n + k) fun r : Fin (n + k) ↦
      if r.val < n then apply p (zfNat r.val) else rndBinSeqs) (zfNat j.val) ⊆
      apply (zfFinSeq (n + k) fun r : Fin (n + k) ↦
        if r.val < n then apply q (zfNat r.val) else rndBinSeqs) (zfNat j.val)
    rw [tuple_apply, tuple_apply]
    split_ifs with h
    · exact hsub (zfNat j.val) (index_mem ⟨j.val, h⟩)
    · exact fun _ hx ↦ hx
  incompat := fun p hp q hq hnc ⟨r, hr, hrp, hrq⟩ ↦ by
    rw [apply_padZeroGraph c hp] at hrp
    rw [apply_padZeroGraph c hq] at hrq
    have hrf := c.forest.mem_power.mp hr
    have hpf := c.forest.mem_power.mp hp
    have hqf := c.forest.mem_power.mp hq
    refine hnc ⟨dropLast n r, c.forest.mem_power.mpr (dropLast_func hrf), ?_, ?_⟩
    · refine c.forest.le_iff.mpr ⟨dropLast_func hrf, hpf, fun i hi ↦ ?_⟩
      obtain ⟨j, rfl⟩ := index_cases hi
      rw [apply_dropLast hrf hi]
      have := (c.forest.le_iff.mp hrp).2.2 (zfNat j.val) (index_mem (Fin.castAdd k j))
      change apply r (zfNat j.val) ⊆ apply (zfFinSeq (n + k) fun r' : Fin (n + k) ↦
        if r'.val < n then apply p (zfNat r'.val) else rndBinSeqs) (zfNat j.val) at this
      rw [show j.val = (Fin.castAdd k j).val from rfl, tuple_apply] at this
      simpa [j.isLt] using this
    · refine c.forest.le_iff.mpr ⟨dropLast_func hrf, hqf, fun i hi ↦ ?_⟩
      obtain ⟨j, rfl⟩ := index_cases hi
      rw [apply_dropLast hrf hi]
      have := (c.forest.le_iff.mp hrq).2.2 (zfNat j.val) (index_mem (Fin.castAdd k j))
      change apply r (zfNat j.val) ⊆ apply (zfFinSeq (n + k) fun r' : Fin (n + k) ↦
        if r'.val < n then apply q (zfNat r'.val) else rndBinSeqs) (zfNat j.val) at this
      rw [show j.val = (Fin.castAdd k j).val from rfl, tuple_apply] at this
      simpa [j.isLt] using this
  reduction := fun y hy ↦ by
    have hyf := c.forest.mem_power.mp hy
    refine ⟨dropLast n y, c.forest.mem_power.mpr (dropLast_func hyf), fun z hz hle ↦ ?_⟩
    rw [apply_padZeroGraph c hz]
    have hzf := c.forest.mem_power.mp hz
    have hgf := gluePair_func c hzf hyf
    refine ⟨gluePair n k z y, c.forest.mem_power.mpr hgf, ?_, ?_⟩
    · refine c.forest.le_iff.mpr ⟨hgf, padRight_func c hzf, fun i hi ↦ ?_⟩
      obtain ⟨j, rfl⟩ := index_cases hi
      change apply (zfFinSeq (n + k) fun r : Fin (n + k) ↦
        if r.val < n then apply z (zfNat r.val) else apply y (zfNat r.val)) (zfNat j.val) ⊆
        apply (zfFinSeq (n + k) fun r : Fin (n + k) ↦
          if r.val < n then apply z (zfNat r.val) else rndBinSeqs) (zfNat j.val)
      rw [tuple_apply, tuple_apply]
      split_ifs with h
      · exact fun _ hx ↦ hx
      · exact (mem_sacksP.mp (c.forest.sub (apply_mem_codomain hyf hi))).2.1
    · refine c.forest.le_iff.mpr ⟨hgf, hyf, fun i hi ↦ ?_⟩
      obtain ⟨j, rfl⟩ := index_cases hi
      change apply (zfFinSeq (n + k) fun r : Fin (n + k) ↦
        if r.val < n then apply z (zfNat r.val) else apply y (zfNat r.val)) (zfNat j.val) ⊆
        apply y (zfNat j.val)
      rw [tuple_apply]
      split_ifs with h
      · have := (c.forest.le_iff.mp hle).2.2 (zfNat j.val) (index_mem ⟨j.val, h⟩)
        rwa [apply_dropLast hyf (index_mem ⟨j.val, h⟩)] at this
      · exact fun _ hx ↦ hx

/-- Lift `padRightEmbed` from `s.ground` to `s.middle`. -/
def padRightEmbedLift (s : WideSource.{u}) (c : Construction s.ground.carrier) (n k : ℕ) :
    CompleteEmbedding (extraZeroLift s c n) (extraZeroLift s c (n + k)) where
  fn := (padRightEmbed c n k).fn
  fn_mem := s.ground_sub (padRightEmbed c n k).fn_mem
  isFunc := (padRightEmbed c n k).isFunc
  map_one := (padRightEmbed c n k).map_one
  mono := (padRightEmbed c n k).mono
  incompat := (padRightEmbed c n k).incompat
  reduction := (padRightEmbed c n k).reduction

/-- From `exists_ctm_constructible`, build a `WideSource` together with its
ground Sacks `Construction` (`c.X = s.X`) and `2^ℵ₁ = ℵ₂` in `s.middle`. -/
theorem WideSource.exists_ground_construction :
    ∃ (s : WideSource.{u}) (c : Construction s.ground.carrier),
      c.X = s.X ∧
      HasInjectionIn s.middle.carrier
        (powersetIn s.middle.carrier (aleph1In s.middle.carrier))
        (aleph2In s.middle.carrier) := by
  obtain ⟨M, -, h, -, hd⟩ := exists_ctm_constructible.{u}
  obtain ⟨c⟩ := exists_construction hd
  have hsetup : Setup M.carrier c.X :=
    ⟨diamondIn_implies_chIn hd, c.mem_X, c.reals, c.uncountable,
      CaptureTraces.indexed c, CaptureTraces.traceCCC c,
      CaptureTraces.sections c, CaptureTraces.localizes c⟩
  let P := prep (aleph2In_mem (M := M.carrier)) true
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let s : WideSource.{u} := ⟨M, c.X, hsetup, G, hG⟩
  exact ⟨s, c, rfl, s.small (h _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In)⟩

end TopologyByExample.Forcing.CaptureWideModels
