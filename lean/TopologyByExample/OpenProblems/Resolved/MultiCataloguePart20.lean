/-
Copyright (c) 2026 Deklan Webster, Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman, Evgenii Pavlov
-/
module

public import Mathlib.Topology.Maps.Proper.Basic
public import TopologyByExample.OpenProblems.ContinuaAndDimension
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.HomeomorphismProfiles
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralPart03
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp0172
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp0696
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart07
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart17
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart18
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart19
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch18To37Part02
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ2Part05
public import TopologyByExample.OpenProblems.Resolved.RecentProgress3Part1Part03
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWComplexes.Bundle03
public import TopologyByExample.Theorems.CWComplexes.Bundle02
public import TopologyByExample.Theorems.Consolidated.GeneralPart12
public import TopologyByExample.Theorems.Consolidated.TbeOp0049
public import TopologyByExample.Theorems.Consolidated.TbeOp0049Part02
public import TopologyByExample.Theorems.Consolidated.TreeLikePart02
public import TopologyByExample.Theorems.IndecomposableInverseLimits
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
import all TopologyByExample.Spaces.CompactHausdorffBatch8Fedorchuk77

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.MultiCataloguePart20`

Consolidated from 32 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0928/Read.lean
section _Consolidated_001

/-!
# Reading the direction on the positive-radius part

A graph interval with endpoints s and t belongs to block k at
offset v when s+t = 3+2(k+v). Intervals with an earlier centre
are assigned to the initial point. We clear denominators so the
relation extends over the limiting triod, where only the normalized
deficits determine the angular coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric Filter
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

open scoped Fin.CommRing
open Knaster54.Winding hiding L

/-- Direction of a parameter. -/
def way (d : Code) := dir d.1 (mix d)

theorem way_c : Continuous way := dir_c.comp (continuous_fst.prodMk mix_c)

theorem way_eq (d e : Code) : way d = way e ↔ Coincide d e := by
  rw [way, way, dir_eq_iff]
  constructor
  · rintro (⟨hd, he, hw⟩ | ⟨k, l, hd, he, h⟩)
    · rw [mix_lim hd, mix_lim he] at hw
      exact Or.inl ⟨hd, he, hw⟩
    · exact Or.inr ⟨k, l, d.2.1, d.2.2, e.2.1, e.2.2, Prod.ext hd rfl, Prod.ext he rfl, h⟩
  · rintro (⟨hd, he, hw⟩ | ⟨k, l, t, u, s, v, rfl, rfl, h⟩)
    · exact Or.inl ⟨hd, he, by rw [mix_lim hd, mix_lim he]; exact hw⟩
    · exact Or.inr ⟨k, l, rfl, rfl, h⟩

/-- The two bounds prevent spurious extra solutions at vanishing heights. -/
def Regular (a : P) (d : Code) : Prop :=
  lo a.val ≤ R d.1 ∧ R d.1 ≤ 6 * lo a.val ∧ vec a = bary d ∧
    R d.1 * (lo a.val + hi a.val) =
      lo a.val * hi a.val * (2 + R d.1 * (3 + 2 * d.2.1))

/-- Clip the initial interval of centres to the start of the winding ray. -/
def Early (a : P) (d : Code) : Prop :=
  d = code 0 0 0 ∧ 1 ≤ 4 * lo a.val ∧ lo a.val + hi a.val ≤ 5 * lo a.val * hi a.val

/-- All valid descriptions of a direction. -/
def Reads (a : P) (d : Code) : Prop := Regular a d ∨ Early a d

theorem reads_closed : IsClosed {p : P × Code | Reads p.1 p.2} := by
  have cl : Continuous (fun p : P × Code => lo p.1.val) :=
    lo_c.comp (continuous_subtypeVal.comp continuous_fst)
  have ch : Continuous (fun p : P × Code => hi p.1.val) :=
    hi_c.comp (continuous_subtypeVal.comp continuous_fst)
  have cr : Continuous (fun p : P × Code => R p.2.1) := R_c.comp continuous_snd.fst
  have ct : Continuous (fun p : P × Code => (p.2.2.1 : ℝ)) :=
    continuous_subtypeVal.comp continuous_snd.snd.fst
  exact ((isClosed_le cl cr).inter ((isClosed_le cr (continuous_const.mul cl)).inter
    ((isClosed_eq (vec_c.comp continuous_fst) (bary_c.comp continuous_snd)).inter
      (isClosed_eq (cr.mul (cl.add ch)) ((cl.mul ch).mul
        (continuous_const.add (cr.mul (continuous_const.add (continuous_const.mul ct))))))))).union
    ((isClosed_eq continuous_snd continuous_const).inter
      ((isClosed_le continuous_const (continuous_const.mul cl)).inter
        (isClosed_le (cl.add ch) ((continuous_const.mul cl).mul ch))))

private theorem regular_eq {a : P} {s t : ℝ} (h : Segment a.val s t)
    (k : ℕ) (v : unitInterval) :
    z k * (lo a.val + hi a.val) = lo a.val * hi a.val * (2 + z k * (3 + 2 * v)) ↔
      s + t = 3 + 2 * ((k : ℝ) + v) := by
  rw [h.first, h.last]
  have hs := h.start
  have ht := hs.trans h.order
  unfold z
  field_simp
  constructor <;> intro he <;> linarith

theorem regular_iff {a : P} {s t : ℝ} (h : Segment a.val s t)
    (k : ℕ) (v u : unitInterval) :
    Regular a (code k v u) ↔ s + t = 3 + 2 * ((k : ℝ) + v) ∧ vec a = weights k u := by
  constructor
  · rintro ⟨_, _, hw, he⟩
    exact ⟨(regular_eq h k v).mp he, hw⟩
  · rintro ⟨he, hw⟩
    refine ⟨?_, ?_, hw, (regular_eq h k v).mpr he⟩
    · rw [h.last]
      exact z_anti.antitoneOn (by exact Nat.cast_nonneg k) (h.start.trans h.order)
        (by linarith [v.property.1, h.order])
    · change z k ≤ 6 * lo a.val
      rw [h.last]
      have hs := h.start
      have ht := hs.trans h.order
      unfold z
      field_simp
      linarith [v.property.2]

private theorem early_iff {a : P} {s t : ℝ} (h : Segment a.val s t) (d : Code) :
    Early a d ↔ d = code 0 0 0 ∧ s + t ≤ 3 := by
  unfold Early
  rw [h.first, h.last]
  have hs := h.start
  have ht := hs.trans h.order
  unfold z
  field_simp
  constructor
  · rintro ⟨e, _, hh⟩
    exact ⟨e, by linarith⟩
  · rintro ⟨e, hh⟩
    exact ⟨e, by linarith, by linarith⟩

theorem reads_exists (a : P) : ∃ d, Reads a d := by
  rcases (hi_nn a.val).eq_or_lt with h0 | h0
  · obtain ⟨i, u, hu⟩ := vec_exists a
    have hl : lo a.val = 0 := le_antisymm (h0 ▸ lo_hi a.val) (lo_nn a.val)
    refine ⟨(rim i, 0, u), Or.inl ⟨by rw [hl]; exact le_rfl, ?_, hu, ?_⟩⟩ <;> simp [hl]
  obtain ⟨s, t, h⟩ := segment_exists (lo_pos h0 (loss_pos a))
  by_cases he : s + t ≤ 3
  · exact ⟨_, Or.inr ((early_iff h _).mpr ⟨rfl, he⟩)⟩
  let c := (s + t - 3) / 2
  have hc : 0 ≤ c := by unfold c; linarith
  let k := ⌊c⌋₊
  have hl : (k : ℝ) ≤ c := Nat.floor_le hc
  have hu : c < k + 1 := Nat.lt_floor_add_one c
  let v : unitInterval := ⟨c - k, by constructor <;> linarith⟩
  have hlen := len h (loss_small a)
  have hh : (↑(k + 2 : ℕ) : ℝ) ∈ Icc s t := by
    unfold c at hl hu
    push_cast
    constructor <;> linarith
  have hw := tip_hit (n := k + 2) (h.mem hh)
  rw [Nat.cast_add, Nat.cast_ofNat] at hw
  obtain ⟨u, hu⟩ := vec_at a k hw
  refine ⟨_, Or.inl ((regular_iff h k v u).mpr ⟨?_, hu⟩)⟩
  change s + t = 3 + 2 * ((k : ℝ) + (c - k))
  unfold c
  ring

private theorem regular_early {a : P} {d e : Code} (hd : Regular a d) (he : Early a e) :
    Coincide d e := by
  have hl : 0 < lo a.val := by linarith [he.2.1]
  obtain ⟨s, t, h⟩ := segment_exists hl
  obtain ⟨rfl, he⟩ := (early_iff h e).mp he
  rcases code_cases d with h0 | ⟨k, v, u, rfl⟩
  · exact (hl.not_ge (hd.1.trans h0.le)).elim
  obtain ⟨hc, hw⟩ := (regular_iff h k v u).mp hd
  have hk : k = 0 := by exact_mod_cast (show (k : ℝ) = 0 by linarith [v.property.1])
  subst k
  rw [Nat.cast_zero] at hc hw
  have hv : v = 0 := Subtype.ext (show (v : ℝ) = 0 by linarith [v.property.1])
  subst v
  have hlen := len h (loss_small a)
  have h1 : loss a.val ((2 : L) + 2) = 0 := by
    have e : (2 : L) + 2 = ↑(1 : ℕ) := by decide
    rw [e]
    apply tip_hit
    apply h.mem
    change s ≤ ↑(1 : ℕ) ∧ ↑(1 : ℕ) ≤ t
    norm_num at hc ⊢
    constructor <;> linarith
  obtain ⟨w, ew⟩ := vec_at a 2 h1
  have h' : weights 2 w = weights (2 + 1) u := ew.symm.trans hw
  obtain ⟨_, rfl⟩ := weights_next h'
  exact Or.inr ⟨0, 0, 0, 0, 0, 0, rfl, rfl, rfl⟩

theorem reads_unique (a : P) (d e : Code) (hd : Reads a d) (he : Reads a e) :
    Coincide d e := by
  rcases hd with hd | hd <;> rcases he with he | he
  · rcases (lo_nn a.val).eq_or_lt with hl | hl
    · have nn (d : Code) : 0 ≤ R d.1 := d.1.val.1.property.1
      exact Or.inl ⟨by linarith [hd.2.1, nn d], by linarith [he.2.1, nn e],
        hd.2.2.1.symm.trans he.2.2.1⟩
    obtain ⟨s, t, h⟩ := segment_exists hl
    rcases code_cases d with h0 | ⟨k, v, u, rfl⟩
    · exact (hl.not_ge (hd.1.trans h0.le)).elim
    rcases code_cases e with h0 | ⟨l, x, y, rfl⟩
    · exact (hl.not_ge (he.1.trans h0.le)).elim
    obtain ⟨hc, hw⟩ := (regular_iff h k v u).mp hd
    obtain ⟨hc', hw'⟩ := (regular_iff h l x y).mp he
    exact coincide_finite (by linarith) (hw.symm.trans hw')
  · exact regular_early hd he
  · exact (regular_early he hd).symm
  · rw [hd.1, he.1, ← way_eq]

theorem direction_exists :
    ∃ g : P → S, Continuous g ∧ ∀ a d, Reads a d → g a = way d :=
  factor_closed Reads reads_closed reads_exists way way_c
    (fun a d e hd he => (way_eq d e).mpr (reads_unique a d e hd he))

end TopologyByExample.OpenProblems.Solutions.TbeOp0928

end
end _Consolidated_001

-- Source: TbeOp0562.lean
section _Consolidated_002


/-!
# TBE-OP-0562, Šapirovskiĭ's compact Hausdorff trilemma

The theorem `models0562` gives two countable transitive models of ZFC that
disagree on a first-order sentence about Cantor cube images. The CH model
verifies the sentence. Model 9 refutes it via a compact resolution constructed
inside the model. The certificate `independent0562` combines these models
with the equivalence to the trilemma proved in the ambient universe.

In the ambient universe, `𝔰 = ℵ₁` makes the trilemma equivalent to CH.
The positive implication is Šapirovskiĭ's mapping theorem. For the converse
we use a closed fibre in the zero-dimensional Fedorchuk construction.
Every countable family of nonempty open sets is split by a fresh binary
coordinate, and each point of each subspace has a local base of size at
most `ℵ₁`. This excludes `βℕ` when CH fails, since some nonempty closed
subspace of `βℕ` has π-character at least `𝔠` at every point.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0562

open Cardinal Function Set TopologicalSpace Topology Sapirovskii
open PearlTopologyProceedings1 Forcing
open scoped TopologyByExample

/-- Under CH the first two alternatives suffice. -/
theorem of_ch (hCH : continuum.{0} = aleph 1) :
    PearlC52CompactContainsBetaNatOrPiCharOrConvSeq := by
  intro X _ _ _ _
  rcases exists_isClosedEmbedding_ultrafilter_or_topPiCharacterAt_le_aleph0 (X := X) hCH with
    ⟨f, hf⟩ | hx
  · exact Or.inl ⟨f, hf.isEmbedding⟩
  · exact Or.inr (Or.inl hx)

open Fedorchuk77Internal

private abbrev Ambient := (ℕ → Bool) × (OmegaOne → Bool)

variable (hs : CardinalCharacteristics.splittingNumber = aleph 1)

/-- Every subspace of the inverse limit has π-character at most `ℵ₁`.
Pull back a countable neighbourhood basis at each stage. -/
private theorem subspace_bound {X : Type} [t : TopologicalSpace X] {e : X → Ambient}
    (he : @IsEmbedding X Ambient t (topTop (zdStepH hs)) e) (x : X) :
    topPiCharacterAt X x ≤ aleph 1 := by
  let : TopologicalSpace Ambient := topTop (zdStepH hs)
  let τ : ∀ α : OmegaOne, TopologicalSpace (Carrier (ℕ → Bool) Bool α) := stageTop (zdStepH hs)
  have : ∀ α : OmegaOne, FirstCountableTopology (Carrier (ℕ → Bool) Bool α) :=
    fun α ↦ (zdStage_invariants hs α).2.2.1
  let π := fun α : OmegaOne ↦ restrictTop α ∘ e
  have hπ : ∀ α, Continuous (π α) := by
    intro α
    have h : Continuous (restrictTop (X₀ := ℕ → Bool) (F := Bool) α) :=
      continuous_iff_le_induced.2 (iInf_le _ α)
    exact h.comp he.continuous
  choose B hB hbase using fun α ↦ (nhds_basis_opens (π α x)).exists_antitone_subbasis
  let U : OmegaOne × ℕ → Set X := fun i ↦ π i.1 ⁻¹' B i.1 i.2
  have hU : IsLocalPiBase x (range U) := by
    constructor
    · rintro _ ⟨⟨α, n⟩, rfl⟩
      exact ⟨(hB α n).2.preimage (hπ α), x, (hB α n).1⟩
    intro V hV hx
    rw [he.eq_induced, isOpen_induced_iff] at hV
    obtain ⟨W, hW, rfl⟩ := hV
    obtain ⟨α, D, hD, hxD, hDW⟩ := exists_factor_open_of_directed_iInf τ restrictTop
      (fun i j h ↦ ⟨Fedorchuk77Internal.restrict h, (zdStage_invariants hs j).2.2.2.2 i h, rfl⟩)
      hW (show e x ∈ W from hx)
    obtain ⟨n, hn⟩ := (hbase α).mem_iff.mp (hD.mem_nhds hxD)
    exact ⟨_, mem_range_self (f := U) (α, n), fun y hy ↦ hDW (hn hy)⟩
  refine (topPiCharacterAt_le_mk hU).trans (mk_range_le.trans ?_)
  rw [mk_prod, lift_id, lift_id, mk_nat, Fedorchuk77Internal.mk_omegaOne,
    mul_eq_left aleph0_lt_aleph_one.le aleph0_lt_aleph_one.le aleph0_ne_zero]

/-- Fix the initial Cantor coordinate of the resolution. -/
private def fibre : Set Ambient := {x | x.1 = fun _ ↦ false}

private theorem fibre_closed : @IsClosed _ (topTop (zdStepH hs)) fibre := by
  let : TopologicalSpace Ambient := topTop (zdStepH hs)
  have h : @Continuous Ambient _ _ (stageTop (zdStepH hs) ⊥) (restrictTop ⊥) :=
    continuous_iff_le_induced.2 (iInf_le _ ⊥)
  rw [stageTop_bot] at h
  exact isClosed_singleton.preimage (continuous_fst.comp h)

/-- Each Watson resolution over stage zero restricts to an ordinary binary
coordinate on the fibre. -/
private theorem fibre_open (ξ : OmegaOne) (b : Bool) :
    let _ : TopologicalSpace Ambient := topTop (zdStepH hs)
    IsOpen {x : fibre | x.val.2 (pair (⊥, ξ)) = b} := by
  let : TopologicalSpace Ambient := topTop (zdStepH hs)
  let β := pair (⊥, ξ)
  let α := (unpair β).1
  have hα : α = ⊥ := congrArg Prod.fst (unpair_pair (⊥, ξ))
  let t := stageTop (zdStepH hs) α
  let g := zdStepH hs α (unpair β).2 t
  let p : Carrier (ℕ → Bool) Bool α := (fun _ ↦ false, fun _ ↦ false)
  let W : Set Ambient := toResTop β ⁻¹' resNbhd g p univ {b}
  have hW : IsOpen W :=
    isOpen_preimage_top _ _ (zdTop_continuous_toResTop hs β)
      (@isOpen_resNbhd _ Bool t _ g p _ _ (@isOpen_univ _ t) (mem_univ _) (isOpen_discrete _))
  refine isOpen_induced_iff.2 ⟨W, hW, ?_⟩
  ext x
  have he : restrictTop α x.val = p := by
    refine Prod.ext x.property (funext fun i ↦ ?_)
    exact (not_lt_bot (lt_of_lt_of_eq i.property hα)).elim
  exact ⟨fun h ↦ h.elim (fun k ↦ k.2) (fun k ↦ (k.2.1 he).elim),
    fun h ↦ Or.inl ⟨he, h⟩⟩

/-- A nonempty open set in the fibre allows arbitrary changes past some countable stage. -/
private theorem fibre_cylinder :
    let _ : TopologicalSpace Ambient := topTop (zdStepH hs)
    ∀ U : Set fibre, IsOpen U → U.Nonempty →
      ∃ (α : OmegaOne) (x : fibre), ∀ y : fibre,
        (∀ i < α, y.val.2 i = x.val.2 i) → y ∈ U := by
  intro t U hU hne
  obtain ⟨x, hx⟩ := hne
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨α, D, -, hxD, hDW⟩ := exists_factor_open_of_directed_iInf
    (stageTop (zdStepH hs)) restrictTop
    (fun i j h ↦ ⟨Fedorchuk77Internal.restrict h, (zdStage_invariants hs j).2.2.2.2 i h, rfl⟩)
    hW (show x.val ∈ W from hx)
  refine ⟨α, x, fun y h ↦ hDW ?_⟩
  have he : restrictTop α y.val = restrictTop α x.val :=
    Prod.ext (Eq.trans y.property (Eq.symm x.property)) (funext fun i ↦ h i.val i.property)
  change restrictTop α y.val ∈ D
  rwa [he]

/-- There is a coordinate over stage zero above any given stage. -/
private theorem fresh_index (α : OmegaOne) : ∃ ξ : OmegaOne, α ≤ pair (⊥, ξ) := by
  by_contra! h
  have hinj : Injective (fun ξ : OmegaOne ↦ pair (⊥, ξ)) :=
    fun _ _ he ↦ congrArg Prod.snd (pair_injective he)
  exact not_countable_univ (((OmegaOne.countable_Iio α).preimage hinj).mono fun ξ _ ↦ h ξ)

/-- Given a countable family of nonempty opens in the fibre, choose a coordinate
later than all their cylinder stages. Neither side of the coordinate can contain
a member of the family. -/
private theorem fibre_lower :
    let _ : TopologicalSpace Ambient := topTop (zdStepH hs)
    ∀ x : fibre, ¬ topPiCharacterAt fibre x ≤ ℵ₀ := by
  intro t x hx
  obtain ⟨P, hP, hPc⟩ := topPiCharacterAt_le_aleph0_iff.mp hx
  have := hPc.to_subtype
  choose α z hz using fun U : P ↦
    fibre_cylinder hs U.val (hP.1 U U.property).1 (hP.1 U U.property).2
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable (countable_range α)
  obtain ⟨ξ, hξ⟩ := fresh_index δ
  let β := pair (⊥, ξ)
  obtain ⟨U, hU, hsub⟩ := hP.2 _ (fibre_open hs ξ (x.val.2 β)) (show x.val.2 β = _ from rfl)
  let u : P := ⟨U, hU⟩
  let y : fibre := ⟨((z u).val.1, update (z u).val.2 β (!x.val.2 β)), (z u).property⟩
  have hy : y ∈ U := hz u y fun i hi ↦
    update_of_ne (hi.trans_le ((hδ (mem_range_self u)).trans hξ)).ne _ _
  have : y.val.2 β = x.val.2 β := hsub hy
  simp [y] at this

/-- The fibre is an infinite compact Hausdorff space without nontrivial convergent
sequences, of constant π-character `ℵ₁`, with the same upper bound in every subspace. -/
theorem exists_compactum_of_splittingNumber_eq_aleph_one
    (h : CardinalCharacteristics.splittingNumber = aleph 1) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ CompactSpace X ∧ T2Space X ∧
      ¬ HasNontrivialConvergentSequence X ∧
      (∀ x : X, topPiCharacterAt X x = aleph 1) ∧
      ∀ (Y : Type) [TopologicalSpace Y] (e : Y → X), IsEmbedding e →
        ∀ y : Y, topPiCharacterAt Y y ≤ aleph 1 := by
  let : TopologicalSpace Ambient := topTop (zdStepH h)
  have : CompactSpace Ambient := zdTop_compactSpace h
  have : T2Space Ambient := zdTop_t2Space h
  refine ⟨fibre, inferInstance, ?_, isCompact_iff_compactSpace.mp (fibre_closed h).isCompact,
    inferInstance, ?_, ?_, ?_⟩
  · let j : OmegaOne → fibre := fun α ↦ ⟨(fun _ ↦ false, fun i ↦ decide (α = i)), rfl⟩
    refine Infinite.of_injective j fun α β hEq ↦ ?_
    have hv := congrArg (fun x : fibre ↦ x.val.2 β) hEq
    simpa [j] using hv
  · rintro ⟨⟨f, x, hi, ht⟩⟩
    exact zdTop_not_hasNontrivialConvergentSequence h
      ⟨⟨Subtype.val ∘ f, x.val, Subtype.val_injective.comp hi,
        (continuous_subtypeVal.tendsto x).comp ht⟩⟩
  · intro x
    refine (subspace_bound h IsEmbedding.subtypeVal x).antisymm ?_
    rw [← Fedorchuk77Internal.mk_omegaOne]
    exact mk_omegaOne_le_topPiCharacterAt_iff.mpr (fibre_lower h x)
  · intro Y _ e he y
    exact subspace_bound h (IsEmbedding.subtypeVal.comp he) y

/-- Failure of CH together with `𝔰 = ℵ₁` produces a counterexample to all
three alternatives. No additional equation on power sets is required. -/
theorem not_of_small_splitting (h : CardinalCharacteristics.splittingNumber = aleph 1)
    (hn : continuum.{0} ≠ aleph 1) : ¬ PearlC52CompactContainsBetaNatOrPiCharOrConvSeq := by
  intro hP
  obtain ⟨X, _, hi, hc, ht, hseq, hπ, hsub⟩ := exists_compactum_of_splittingNumber_eq_aleph_one h
  rcases hP X hi hc ht with ⟨⟨e, he⟩⟩ | ⟨x, hx⟩ | hs'
  · obtain ⟨K, -, ⟨p, hp⟩, hK⟩ := exists_isClosed_continuum_le_topPiCharacterAt
    have hle := hsub K _ (he.comp IsEmbedding.subtypeVal) ⟨p, hp⟩
    exact hn (((hK _).trans hle).antisymm aleph_one_le_continuum)
  · exact aleph0_lt_aleph_one.not_ge (hπ x ▸ hx)
  · exact hseq hs'

/-- Under `𝔰 = ℵ₁`, Šapirovskiĭ's trilemma is equivalent to CH. -/
theorem iff_ch_of_small_splitting (h : CardinalCharacteristics.splittingNumber = aleph 1) :
    PearlC52CompactContainsBetaNatOrPiCharOrConvSeq ↔ continuum.{0} = aleph 1 :=
  ⟨fun hp ↦ by_contra fun hn ↦ not_of_small_splitting h hn hp, of_ch⟩

/-- The two cardinal hypotheses used in the counterexample hold together in Model 9. -/
def counterexampleHypotheses :
    ConsistentWithZFC (CardinalCharacteristics.splittingNumber = aleph 1 ∧
      continuum.{0} ≠ aleph 1) :=
  splittingNumberEqAleph1IndependentOfZFC.toConsistentWithZFC.and
    chIndependentOfZFC.consistentNot (by
      obtain ⟨M, hn, -, -, -, -, -, -, -, hs', -⟩ := exists_ctm_model9_random_aleph2.{0}
      exact ⟨M, satisfies_splittingNumberEqAleph1Sentence_iff.mpr hs',
        fun h ↦ hn (satisfies_chSentence_iff.mp h)⟩)

/-- Opposite answers follow from two hypotheses certified consistent with ZFC.
The model certificates concern the cardinal hypotheses, and the two implications
to the answers are theorems in the ambient Lean universe. -/
def split : SplitByConsistentHypotheses PearlC52CompactContainsBetaNatOrPiCharOrConvSeq where
  pos := continuum.{0} = aleph 1
  neg := CardinalCharacteristics.splittingNumber = aleph 1 ∧ continuum.{0} ≠ aleph 1
  posConsistent := chIndependentOfZFC.toConsistentWithZFC
  negConsistent := counterexampleHypotheses
  of_pos := of_ch
  not_of_neg := fun h ↦ not_of_small_splitting h.1 h.2

end TopologyByExample.OpenProblems.Solutions.TbeOp0562

end
end _Consolidated_002

-- Source: TbeOp0172.lean
section _Consolidated_003

/-!
# A homogeneous indecomposable curve with two independent circle maps

Form a tower of finite connected graphs and connected epimorphisms as in
Panagiotopoulos and Solecki, *A combinatorial model for the Menger curve*.
At each stage take a connected finite cover so that the resulting tower
eventually dominates every prescribed pointed finite cover. The example
is the quotient of its vertex inverse limit by coordinatewise adjacency.

The pointed extension property after contracting an adjacency class, together
with an approximate lifting argument, yields homogeneity. A two-sheeted cover
splitting away from one vertex forces every proper subcontinuum to have empty
interior. Two disjoint cycles in a finite test graph obstruct arbitrarily fine
maps to the circle and yield two independent circle maps.

The first conclusion, `disproved` in `Example`, answers Lewis's Question 10.
For the three versions of Rogers's question, the obstruction is that an open and
closed map to a solenoid with tree-like fibers would force a nontrivial integral
relation between every pair of circle maps up to maps with real lifts.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

/-- The same example refutes the three solenoid decomposition assertions. -/
theorem three_consequences :
    (¬Opit1GeneralContinuaAlgCp.RogersHomogeneousIndecomposableCurveSolenoidDecomposition) ∧
    (¬PearlTopologyProceedings2.Lewis91RogersCyclicIndecomposableHomogeneousCurveSolenoidQuotient) ∧
    (¬PearlTopologyProceedings1.PearlF21IndecompCyclicHomogCurveSolenoidDecomp) := by
  obtain ⟨T, hT, h0⟩ := Tower.exists_generic
  obtain ⟨C, hc⟩ := CoverTower.exists_cofinal T
  have hi := C.indecomp hT hc (C.adj_trans hT)
  obtain ⟨h1, hz⟩ := C.dim_one hT hc (C.adj_trans hT)
  exact C.no_solenoid_decompositions hT h0 (C.seq.q (C.adj_trans hT)) (C.seq.isQuotientMap_q _)
    (fun _ _ ↦ C.seq.q_eq_iff _) ⟨hi.1, inferInstance⟩ (C.homogeneous hT h0 hc) hi h1 hz

/-- The essential-map version of Rogers's question. -/
theorem disproved0339 :
    ¬ Opit1GeneralContinuaAlgCp.RogersHomogeneousIndecomposableCurveSolenoidDecomposition :=
  three_consequences.1

/-- The cyclic curve version in Lewis's list. -/
theorem disproved0721 :
    ¬ PearlTopologyProceedings2.Lewis91RogersCyclicIndecomposableHomogeneousCurveSolenoidQuotient :=
  three_consequences.2.1

/-- The solenoid decomposition statement in Problem F21. -/
theorem disproved1225 :
    ¬ PearlTopologyProceedings1.PearlF21IndecompCyclicHomogCurveSolenoidDecomp :=
  three_consequences.2.2

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_003

-- Source: IntervalTimesCountableStar.lean
section _Consolidated_004

/-!
# The unit interval times the countable CW-star

Let `S` be the countable CW-star, the wedge of countably many unit intervals at `0` with the weak
topology, and let `X = [0, 1] × S`. Since `[0, 1]` is a locally compact CW-complex, `X` is a
CW-complex by Whitehead's product theorem.

`X` is not Fréchet–Urysohn. Let `A` be the set of points `(1/(m+1), p_{m,n})`, where `p_{m,n}`
is the point at height `1/(n+1)` on the `m`-th spoke. Every product neighbourhood `[0, δ) × V`
of `(0, centre)` meets `A`: choose `m` with `1/(m+1) < δ`, then `n` so that `p_{m,n} ∈ V`. A
sequence in `A` converging to `(0, centre)` has first coordinates `1/(m_k+1) → 0`, so each spoke
index `m` occurs only finitely often among the `m_k`; choosing on spoke `m` a radius below the
finitely many heights used there gives a neighbourhood of the centre that contains no term of
the sequence.

`X` is a Baire space: every nonempty open set of `X` meets the image of
`[0, 1] × (0, 1)` under `(t, s) ↦ (t, point at height s on spoke i)` for some `i`, which is a
continuous open map from a locally compact Hausdorff space.

This settles `TBE-OP-10823` (a Baire CW-complex that is not Fréchet–Urysohn).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology
open scoped unitInterval

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.IntervalTimesCountableStar

open CWStar

/-- The point `1 / (n + 1)` of the unit interval. -/
noncomputable def inv (n : ℕ) : I :=
  ⟨1 / ((n : ℝ) + 1), by positivity, by
    rw [div_le_one (by positivity)]; linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]⟩

theorem inv_pos (n : ℕ) : 0 < (inv n).val := by
  simp only [inv]; positivity

theorem tendsto_inv : Tendsto inv atTop (𝓝 0) := by
  refine tendsto_subtype_rng.mpr ?_
  change Tendsto (fun n : ℕ ↦ 1 / ((n : ℝ) + 1)) atTop (𝓝 ((0 : I) : ℝ))
  rw [Set.Icc.coe_zero]
  exact tendsto_one_div_add_atTop_nhds_zero_nat

/-- The set `A` of points `(1/(m+1), p_{m,n})`. -/
noncomputable def A : Set (I × CountableStar) :=
  range fun p : ℕ × ℕ ↦ (inv p.1, spoke p.1 (inv p.2))

theorem mem_closure_A : ((0 : I), (center : CountableStar)) ∈ closure A := by
  rw [mem_closure_iff]
  intro U hU h0U
  obtain ⟨u, v, hu, hv, h0u, hcv, huv⟩ := isOpen_prod_iff.mp hU _ _ h0U
  obtain ⟨m, hm⟩ := (tendsto_inv.eventually (hu.mem_nhds h0u)).exists
  have hsv : IsOpen (spoke m ⁻¹' v) := (isOpen_iff v).mp hv m
  have h0 : (0 : I) ∈ spoke m ⁻¹' v := by simpa [spoke_zero] using hcv
  obtain ⟨n, hn⟩ := (tendsto_inv.eventually (hsv.mem_nhds h0)).exists
  exact ⟨_, huv ⟨hm, hn⟩, ⟨(m, n), rfl⟩⟩

/-- `[0, 1] × S` is not Fréchet–Urysohn. -/
theorem not_frechetUrysohnSpace : ¬FrechetUrysohnSpace (I × CountableStar) := by
  intro hfu
  obtain ⟨u, huA, hu⟩ := hfu.closure_subset_seqClosure A mem_closure_A
  choose p hp using huA
  set m : ℕ → ℕ := fun k ↦ (p k).1
  set n : ℕ → ℕ := fun k ↦ (p k).2
  -- The spoke indices tend to infinity.
  have hfst : Tendsto (fun k ↦ (inv (m k)).val) atTop (𝓝 0) := by
    have h := ((continuous_subtypeVal.comp continuous_fst).tendsto _).comp hu
    refine h.congr fun k ↦ ?_
    simp only [Function.comp_apply, ← hp k, m]
  have hK : ∀ M : ℕ, ∃ K : ℕ, ∀ k, K ≤ k → M < m k := by
    intro M
    obtain ⟨K, hK⟩ := eventually_atTop.mp
      (hfst.eventually (gt_mem_nhds (inv_pos M)))
    refine ⟨K, fun k hk ↦ ?_⟩
    have h := hK k hk
    simp only [inv] at h
    by_contra hle
    have hle := not_lt.mp hle
    have : ((m k : ℝ) + 1) ≤ (M : ℝ) + 1 := by exact_mod_cast Nat.add_le_add_right hle 1
    exact absurd h (not_lt.mpr (one_div_le_one_div_of_le (by positivity) this))
  choose K hKspec using hK
  -- The radius on spoke `M` lies below every height used there.
  let N : ℕ → ℕ := fun M ↦ (Finset.range (K M)).sup n
  let δ : ℕ → ℝ := fun M ↦ 1 / ((N M : ℝ) + 2)
  have hδ : ∀ M, 0 < δ M := fun M ↦ by positivity
  have hnbhd : univ ×ˢ starNbhd δ ∈ 𝓝 ((0 : I), (center : CountableStar)) :=
    (isOpen_univ.prod (isOpen_starNbhd hδ)).mem_nhds ⟨trivial, trivial⟩
  obtain ⟨k, hk⟩ := (hu.eventually hnbhd).exists
  have hmem : spoke (m k) (inv (n k)) ∈ starNbhd δ := by
    have := hk.2
    simp only [← hp k] at this
    exact this
  rw [spoke_of_pos _ (inv_pos _)] at hmem
  change (inv (n k)).val < δ (m k) at hmem
  have hkK : k < K (m k) := by
    by_contra hle
    exact lt_irrefl _ (hKspec (m k) k (not_lt.mp hle))
  have hnN : n k ≤ N (m k) := Finset.le_sup (f := n) (Finset.mem_range.mpr hkK)
  simp only [inv, δ] at hmem
  have : ((n k : ℝ) + 1) ≤ (N (m k) : ℝ) + 2 := by
    have : (n k : ℝ) ≤ N (m k) := by exact_mod_cast hnN
    linarith
  exact absurd hmem (not_lt.mpr (one_div_le_one_div_of_le (by positivity) this))

/-- The open chart `[0, 1] × (0, 1) → [0, 1] × S` along spoke `i`. -/
noncomputable def chart (i : ℕ) (q : I × Ioo (0 : ℝ) 1) : I × CountableStar :=
  (q.1, pt i ⟨q.2.val, q.2.property.1, q.2.property.2.le⟩)

theorem pt_eq_spoke (i : ℕ) (s : Ioo (0 : ℝ) 1) :
    (pt i ⟨s.val, s.property.1, s.property.2.le⟩ : CountableStar) =
      spoke i ⟨s.val, s.property.1.le, s.property.2.le⟩ :=
  (spoke_of_pos i (t := ⟨s.val, s.property.1.le, s.property.2.le⟩) s.property.1).symm

theorem continuous_chart (i : ℕ) : Continuous (chart i) := by
  have : chart i = fun q ↦ (q.1, spoke i ⟨q.2.val, q.2.property.1.le, q.2.property.2.le⟩) := by
    funext q; simp only [chart, pt_eq_spoke]
  rw [this]
  exact continuous_fst.prodMk ((continuous_spoke i).comp
    ((continuous_subtypeVal.comp continuous_snd).subtype_mk _))

/-- The image of an open subset of `(0, 1)` on spoke `i` is open in `S`. -/
theorem isOpenMap_pt (i : ℕ) :
    IsOpenMap (fun s : Ioo (0 : ℝ) 1 ↦
      (pt i ⟨s.val, s.property.1, s.property.2.le⟩ : CountableStar)) := by
  classical
  intro U hU
  rw [CWStar.isOpen_iff]
  intro j
  have hUo : IsOpen ((↑) '' U : Set ℝ) := isOpen_Ioo.isOpenMap_subtypeVal U hU
  by_cases hj : j = i
  · subst hj
    have heq : spoke j ⁻¹' ((fun s : Ioo (0 : ℝ) 1 ↦
        (pt j ⟨s.val, s.property.1, s.property.2.le⟩ : CountableStar)) '' U) =
          (↑) ⁻¹' ((↑) '' U : Set ℝ) := by
      ext t
      simp only [mem_preimage, mem_image]
      constructor
      · rintro ⟨s, hs, hst⟩
        refine ⟨s, hs, ?_⟩
        by_cases ht : t.val = 0
        · simp [spoke, ht] at hst
        · simp only [spoke, ht, ↓reduceDIte, pt.injEq, true_and] at hst
          exact congrArg Subtype.val hst
      · rintro ⟨s, hs, hst⟩
        refine ⟨s, hs, ?_⟩
        rw [spoke_of_pos j (hst ▸ s.property.1)]
        simp only [pt.injEq, true_and]
        exact Subtype.ext hst
    rw [heq]
    exact hUo.preimage continuous_subtypeVal
  · have heq : spoke j ⁻¹' ((fun s : Ioo (0 : ℝ) 1 ↦
        (pt i ⟨s.val, s.property.1, s.property.2.le⟩ : CountableStar)) '' U) = ∅ := by
      ext t
      simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro s _ hst
      by_cases ht : t.val = 0
      · simp [spoke, ht] at hst
      · simp [spoke, ht, Ne.symm hj] at hst
    rw [heq]
    exact isOpen_empty

theorem isOpenMap_chart (i : ℕ) : IsOpenMap (chart i) :=
  IsOpenMap.id.prodMap (isOpenMap_pt i)

theorem dense_Ioo : Dense {t : I | 0 < t.val ∧ t.val < 1} := by
  rw [dense_iff_inter_open]
  rintro O hO ⟨t, ht⟩
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hO t ht
  set r : ℝ := min (ε / 2) (1 / 4)
  have hr : 0 < r := lt_min (by linarith) (by norm_num)
  have hr2 : r ≤ 1 / 4 := min_le_right _ _
  have hrε : r < ε := lt_of_le_of_lt (min_le_left _ _) (by linarith)
  have h0 := t.property.1
  have h1 := t.property.2
  by_cases hlt : t.val < 1 / 2
  · refine ⟨⟨t.val + r, by linarith, by linarith⟩, hball ?_, by
      constructor <;> dsimp only <;> linarith⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    simp only [add_sub_cancel_left]
    rw [abs_of_pos hr]; exact hrε
  · refine ⟨⟨t.val - r, by linarith, by linarith⟩, hball ?_, by
      constructor <;> dsimp only <;> linarith⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    simp only [sub_sub_cancel_left, abs_neg]
    rw [abs_of_pos hr]; exact hrε

/-- `[0, 1] × S` is a Baire space. -/
theorem baireSpace : BaireSpace (I × CountableStar) := by
  refine TbeOp2703.baireSpace_of_local fun V hV ⟨⟨a, x⟩, hax⟩ ↦ ?_
  obtain ⟨i, t, rfl⟩ : ∃ i t, spoke i t = x := by
    cases x with
    | center => exact ⟨0, 0, spoke_zero 0⟩
    | pt i r => exact ⟨i, ⟨r.val, r.property.1.le, r.property.2⟩, spoke_of_pos i r.property.1⟩
  have hO : IsOpen {s : I | (a, spoke i s) ∈ V} :=
    hV.preimage (continuous_const.prodMk (continuous_spoke i))
  obtain ⟨s, hsV, hs0, hs1⟩ := dense_Ioo.inter_open_nonempty _ hO ⟨t, hax⟩
  have : LocallyCompactSpace (Ioo (0 : ℝ) 1) := isOpen_Ioo.locallyCompactSpace
  refine ⟨I × Ioo (0 : ℝ) 1, inferInstance, inferInstance, chart i, continuous_chart i,
    isOpenMap_chart i, ⟨_, ⟨(a, ⟨s.val, hs0, hs1⟩), rfl⟩, ?_⟩⟩
  simp only [chart]
  rw [pt_eq_spoke i ⟨s.val, hs0, hs1⟩]
  exact hsV

/-- `[0, 1] × S` is a CW-complex. -/
theorem cwComplexSpace : CWComplexSpace (I × CountableStar) := by
  have : CWComplexSpace I := CWManifolds.unitInterval_cwComplexSpace
  have : CWComplexSpace CountableStar := CWStar.cwComplexSpace
  exact CWComplexes.prod_cwComplex_of_locallyCompact_left

/-- TBE-OP-10823: a Baire CW-complex that is not Fréchet–Urysohn. -/
theorem op10823 : Curated100Frontier10823 :=
  ⟨I × CountableStar, inferInstance, baireSpace, cwComplexSpace, not_frechetUrysohnSpace⟩

end TopologyByExample.OpenProblems.Solutions.IntervalTimesCountableStar

end
end _Consolidated_004

-- Source: TbeOp0928/Unique.lean
section _Consolidated_005

/-!
# Uniqueness of the selected interval

At a common endpoint of two adjacent blocks, both descriptions give
the same graph interval. At the limiting triod the barycentric weights
determine all three deficits, and every arm has positive length.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

private theorem seam_eq {h t u s v : unitInterval} {k : ℕ} {a b : A}
    (hd : fits h (code k t u) a) (he : fits h (code (k + 1) s v) b)
    (ht : mix (code k t u) = 1) (hs : mix (code (k + 1) s v) = 0) : a = b := by
  obtain ⟨rfl, rfl⟩ := avg_one (block k).val.1 t u (z_pos (Nat.cast_nonneg k)) ht
  obtain ⟨rfl, rfl⟩ := avg_zero (block (k + 1)).val.1 s v
    (z_pos (Nat.cast_nonneg (k + 1))) hs
  apply pts_ext
  rw [(fits_segment hd).eq_image, (fits_segment he).eq_image]
  have hp := h.property.1
  have hq := h.property.2
  congr 2 <;> norm_num [left, right]
  · rw [min_eq_right (by linarith), min_eq_left (by linarith)]
    ring
  · rw [max_eq_right (by linarith), max_eq_left (by linarith)]
    ring

/-- A direction and radius specify a unique subcontinuum, independently of
the chosen code for the direction. -/
theorem fits_unique {h : unitInterval} {d e : Code} {a b : A}
    (hd : fits h d a) (he : fits h e b) (hc : Coincide d e) : a = b := by
  rcases hc with ⟨hr, hr', hb⟩ | ⟨k, l, t, u, s, v, rfl, rfl, hm⟩
  · apply limit_ext
    · rw [hd.2.1, hr, zero_div]
    · rw [he.2.1, hr', zero_div]
    · rw [hd.2.2.2, he.2.2.2, hb]
    · intro i
      rw [hd.2.2.2]
      have hp : 0 ≤ (h : ℝ) / 4 := div_nonneg h.property.1 (by norm_num)
      exact (mul_le_of_le_one_right hp (bary_mem d i).2).trans_lt (by linarith [h.property.2])
  · rcases blocks_eq hm with ⟨rfl, hts⟩ | ⟨rfl, ht, hs⟩ | ⟨rfl, ht, hs⟩
    · obtain ⟨rfl, rfl⟩ := path_unique (div_nonneg h.property.1 (by norm_num : (0 : ℝ) ≤ 8))
        (r := (block k).val.1) (t := t) (u := u) (t' := s) (u' := v)
        (z_pos (Nat.cast_nonneg k)) hd.1 he.1 hts
      exact pts_ext ((fits_segment hd).eq_image.trans (fits_segment he).eq_image.symm)
    · exact seam_eq hd he ht hs
    · exact (seam_eq he hd hs ht).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp0928

end
end _Consolidated_005

-- Source: TbeOp0928/Attach.lean
section _Consolidated_006

/-!
# Attaching the vertex of the cone

We realize the shifted angular parameter when the radius is
positive. Its height tends uniformly to zero at the vertex.
The closed relation therefore allows any limiting direction
at the vertex. All of these realize the full triod.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric Filter
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

open Knaster54.Winding hiding L

theorem fits_closed {Y : Type} [TopologicalSpace Y] {a : Y → A} {d : Y → Code}
    {h : Y → unitInterval} (ha : Continuous a) (hd : Continuous d) (hh : Continuous h) :
    IsClosed {y | fits (h y) (d y) (a y)} := by
  let ρ (y : Y) := (h y : ℝ) / 8
  let t (y : Y) := ((d y).2.1 : ℝ)
  let u (y : Y) := ((d y).2.2 : ℝ)
  let r (y : Y) := R (d y).1
  have hc : Continuous ρ := (continuous_subtypeVal.comp hh).div_const _
  have ht : Continuous t := continuous_subtypeVal.comp hd.snd.fst
  have hu : Continuous u := continuous_subtypeVal.comp hd.snd.snd
  have hr : Continuous r := R_c.comp hd.fst
  have cl : Continuous fun y => left (ρ y) (t y) (u y) := by unfold left; fun_prop
  have cr : Continuous fun y => right (ρ y) (t y) (u y) := by unfold right; fun_prop
  have hl (y : Y) : 0 ≤ left (ρ y) (t y) (u y) := by
    have hn : 0 ≤ t y := (d y).2.1.property.1
    have hv : 0 ≤ u y := (d y).2.2.property.1
    have hp : 0 ≤ ρ y := div_nonneg (h y).property.1 (by norm_num)
    have hq : 0 ≤ 1 - ρ y := by unfold ρ; linarith [(h y).property.2]
    unfold left
    positivity
  have hv (y : Y) : 0 ≤ right (ρ y) (t y) (u y) := by
    have hp : 0 ≤ ρ y := div_nonneg (h y).property.1 (by norm_num)
    have hq : 0 ≤ 3 - ρ y := by unfold ρ; linarith [(h y).property.2]
    have hn : 0 ≤ u y := (d y).2.2.property.1
    unfold right
    positivity
  have ce {f : Y → ℝ} (cf : Continuous f) (hf : ∀ y, 0 ≤ f y) :
      Continuous fun y => r y / (1 + r y * f y) := by
    apply hr.div (continuous_const.add (hr.mul cf))
    intro y
    change 1 + r y * f y ≠ 0
    have hn : 0 ≤ r y := (d y).1.val.1.property.1
    exact (add_pos_of_pos_of_nonneg zero_lt_one (mul_nonneg hn (hf y))).ne'
  have cp : IsClosed {y | PathData (ρ y) (t y) (u y)} :=
    ((isClosed_eq hu continuous_const).inter
      (isClosed_le (continuous_const.mul ht) (continuous_const.sub hc))).union
      ((isClosed_eq (continuous_const.mul ht)
        ((continuous_const.sub hc).add ((continuous_const.mul hc).mul hu))).union
      ((isClosed_eq hu continuous_const).inter
        (isClosed_le (continuous_const.add hc) (continuous_const.mul ht))))
  exact cp.inter ((isClosed_eq (hi_c.comp ha) (ce cl hl)).inter
    ((isClosed_eq (lo_c.comp ha) (ce cr hv)).inter
      (isClosed_eq (loss_c.comp ha)
        (((continuous_subtypeVal.comp hh).div_const _).smul (bary_c.comp hd)))))

/-- The relation used on the cylinder. -/
def Matches (p : S × unitInterval) (w : Code × A) : Prop :=
  fits p.2 w.1 w.2 ∧ H (way w.1) ≤ p.2 ∧ (p.2 ≠ 0 → way w.1 = shift p.1 p.2)

theorem matches_closed :
    IsClosed {q : (S × unitInterval) × Code × A | Matches q.1 q.2} := by
  have cw : Continuous (fun q : (S × unitInterval) × Code × A => way q.2.1) :=
    way_c.comp continuous_snd.fst
  change IsClosed ({q : (S × unitInterval) × Code × A | fits q.1.2 q.2.1 q.2.2} ∩
    ({q | H (way q.2.1) ≤ q.1.2} ∩ {q | q.1.2 ≠ 0 → way q.2.1 = shift q.1.1 q.1.2}))
  refine (fits_closed continuous_snd.snd continuous_snd.fst continuous_fst.snd).inter
    ((isClosed_le (Hc.comp cw) (continuous_subtypeVal.comp continuous_fst.snd)).inter ?_)
  apply isOpen_compl_iff.mp
  apply isOpen_iff_mem_nhds.mpr
  intro q hq
  change ¬(q.1.2 ≠ 0 → way q.2.1 = shift q.1.1 q.1.2) at hq
  obtain ⟨hp, hn⟩ := not_imp.mp hq
  have hm : {p : S × unitInterval | p.2 ≠ 0} ∈ 𝓝 q.1 :=
    (isClosed_singleton.isOpen_compl.preimage continuous_snd).mem_nhds hp
  have cs := (shift_c.continuousAt hm).comp (continuous_fst.continuousAt (x := q))
  filter_upwards [continuous_fst.continuousAt.preimage_mem_nhds hm,
    (cw.continuousAt.ne_iff_eventually_ne cs).mp hn] with y hy he
  exact fun h => he (h hy)

theorem matches_exists (p : S × unitInterval) : ∃ w, Matches p w := by
  have aux : ∃ x : S, H x ≤ p.2 ∧ (p.2 ≠ 0 → x = shift p.1 p.2) := by
    by_cases he : p.2 = 0
    · exact ⟨edge 0, p.2.property.1, fun h => (h he).elim⟩
    · exact ⟨_, shift_le p.1 he, fun _ => rfl⟩
  obtain ⟨x, hh, hx⟩ := aux
  obtain ⟨⟨b, v⟩, rfl⟩ := dir_surj x
  obtain ⟨t, u, hp, hv⟩ := path_exists (ρ := (p.2 : ℝ) / 8)
    (div_nonneg p.2.property.1 (by norm_num)) (by linarith [p.2.property.2]) b.val.1 v
  obtain ⟨a, ha⟩ := fits_exists p.2 (b, t, u) hp
  refine ⟨((b, t, u), a), ha, ?_⟩
  change H (dir b (avg b.val.1 t u)) ≤ p.2 ∧
    (p.2 ≠ 0 → dir b (avg b.val.1 t u) = _)
  rw [hv]
  exact ⟨hh, hx⟩

theorem matches_vertex {p : S × unitInterval} {w : Code × A} (hp : p.2 = 0)
    (h : Matches p w) : hi w.2 = 0 ∧ loss w.2 = 0 := by
  have he : H (way w.1) = 0 :=
    le_antisymm (h.2.1.trans_eq (congrArg Subtype.val hp)) (way w.1).val.1.property.1
  have hr := (dir_rim_iff ..).mp he
  exact ⟨by rw [h.1.2.1, hr]; simp, by rw [h.1.2.2.2, hp]; simp⟩

theorem vertex_unique {p q : S × unitInterval} {w v : Code × A}
    (hp : p.2 = 0) (hq : q.2 = 0) (h : Matches p w) (g : Matches q v) : w.2 = v.2 := by
  obtain ⟨ha, hb⟩ := matches_vertex hp h
  obtain ⟨hc, hd⟩ := matches_vertex hq g
  exact limit_ext ha hc (hb.trans hd.symm) (by simp [hb])

theorem fits_recovers {h : unitInterval} {d : Code} {a : A} (he : fits h d a) :
    rad a = h ∧ ∀ e : rad a ≠ 0, Reads ⟨a, e⟩ d := by
  obtain ⟨hr, hw⟩ := rad_weights (i := I d.1) (u := d.2.2) he.2.2.2
  refine ⟨hr, fun e => Or.inl ?_⟩
  have hb := hw e
  rcases code_cases d with h0 | ⟨k, t, u, rfl⟩
  · have hl : lo a = 0 := by simp [he.2.2.1, h0]
    refine ⟨hl.trans_le h0.ge, ?_, hb, ?_⟩ <;> simp [hl, h0]
  · apply (regular_iff (a := ⟨a, e⟩) (fits_segment he) k t u).mpr
    have hc := (path_bounds (div_nonneg h.property.1 (by norm_num : (0 : ℝ) ≤ 8))
      (by linarith [h.property.2]) t.property u.property he.1).1
    exact ⟨by linarith, hb⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0928

end
end _Consolidated_006

-- Source: TbeOp2656/CompactOpen.lean
section _Consolidated_007

/-!
# Compact-open continuity for the orbit and its labelled subgroups

Each self-homeomorphism acts on every complex coordinate by a fractional linear
transformation. The three-point formulas give joint continuity of evaluation and
inverse evaluation, which suffices for the compact-open group operations.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

open RecentProgress3Part1

attribute [local instance] orbitTopology

theorem orbit_embedding : IsEmbedding fun a : orbitGroup ↦ pt a :=
  .induced orbit_valid.1.injective

theorem orbit_strong : Strong label := strong_label orbit_embedding

theorem coord_injective (j : Bool) : Function.Injective fun a : orbitGroup ↦ pt a j :=
  fun a b he ↦ Subtype.ext
    ((orbit_valid.1.freeAt_zero j).eq_of_frac_eq a.property b.property he)

variable {I X : Type} [Group X] [TopologicalSpace X]

/-- A uniquely homogeneous group whose topology and multiplication are given
coordinatewise by the orbit construction. -/
structure System (p : I → X →* orbitGroup) : Prop where
  left : IsLeftTopologicalGroup X
  unique : IsUniquelyHomogeneous X
  inducing : IsInducing (fun x i ↦ p i x)
  contains : ∀ (i : I) (a : label.ker), ∃ x, p i x = a.val

variable {p : I → X →* orbitGroup}

theorem System.continuous (h : System p) (i : I) : Continuous (p i) :=
  (continuous_apply i).comp h.inducing.continuous

theorem System.coord_continuous (h : System p) (i : I) (j : Bool) :
    Continuous (fun x ↦ pt (p i x) j) :=
  (continuous_apply j).comp (orbit_embedding.continuous.comp (h.continuous i))

theorem System.translate (h : System p) (f : X ≃ₜ X) (x : X) : f x = f 1 * x := by
  have he : f = leftShift h.left (f 1) :=
    (h.unique 1 (f 1)).unique rfl (mul_one _)
  exact Homeomorph.ext_iff.mp he x

theorem System.coord_frac (h : System p) (i : I) (j : Bool) (f : X ≃ₜ X) (x : X) :
    pt (p i (f x)) j = frac (p i (f 1)) j (pt (p i x) j) := by
  rw [h.translate f x, map_mul, Subgroup.coe_mul, orbit_valid.1.pt_mul (p i x).property]
  rfl

theorem System.references (h : System p) (i : I) (j : Bool) :
    ∃ a b c : X, ∀ f : X ≃ₜ X,
      Triple (pt (p i (f a)) j) (pt (p i (f b)) j) (pt (p i (f c)) j) := by
  obtain ⟨u, v, huv⟩ := label_noncomm
  have hn : u.val * v.val ≠ v.val * u.val := fun he ↦ huv (Subtype.ext he)
  obtain ⟨a, ha⟩ := h.contains i u
  obtain ⟨b, hb⟩ := h.contains i v
  refine ⟨a, b, 1, ?_⟩
  intro f
  have hi : Function.Injective (fun x : orbitGroup ↦ pt (p i (f 1) * x) j) :=
    (coord_injective j).comp (show Function.Injective (fun x ↦ p i (f 1) * x) from
      fun _ _ he ↦ mul_left_cancel he)
  have he (x : X) : p i (f x) = p i (f 1) * p i x :=
    (congrArg (p i) (h.translate f x)).trans (map_mul _ _ _)
  rw [he 1, he a, he b, ha, hb, map_one (p i)]
  have huv : u.val ≠ v.val := fun e ↦ hn (by rw [e])
  have hu : u.val ≠ 1 := fun e ↦ hn (by rw [e, one_mul, mul_one])
  have hv : v.val ≠ 1 := fun e ↦ hn (by rw [e, one_mul, mul_one])
  exact ⟨hi.ne huv, hi.ne hu, hi.ne hv⟩

variable {Z : Type} [TopologicalSpace Z]

theorem System.fourth (h : System p) (i : I) (j : Bool)
    {F : Z → (X ≃ₜ X)} (hf : ∀ x, Continuous fun z ↦ F z x)
    {x : Z → X} (hx : Continuous x) :
    Continuous (fun z ↦ pt (p i (F z (x z))) j) ∧
      Continuous (fun z ↦ pt (p i ((F z).symm (x z))) j) := by
  obtain ⟨a, b, c, ht⟩ := h.references i j
  let u := fun x ↦ pt (p i x) j
  have hu : Continuous u := h.coord_continuous i j
  have ht₀ : Triple (u a) (u b) (u c) := ht (Homeomorph.refl X)
  have he (f : X ≃ₜ X) (x : X) :
      Balanced (u a) (u b) (u c) (u x) (u (f a)) (u (f b)) (u (f c)) (u (f x)) := by
    have hd (y : X) : den (p i (f 1)) j (u y) ≠ 0 :=
      orbit_valid.1.den_pt (p i (f 1)).property (p i y).property j
    unfold u
    rw [h.coord_frac i j f a, h.coord_frac i j f b, h.coord_frac i j f c, h.coord_frac i j f x]
    exact balanced_frac (hd a) (hd b) (hd c) (hd x)
  constructor
  · exact continuous_fourth continuous_const continuous_const continuous_const
      (hu.comp hx) (hu.comp (hf a)) (hu.comp (hf b)) (hu.comp (hf c))
      (fun _ ↦ ht₀) (fun z ↦ ht (F z)) (fun z ↦ he (F z) (x z))
  · apply continuous_fourth (hu.comp (hf a)) (hu.comp (hf b)) (hu.comp (hf c)) (hu.comp hx)
      continuous_const continuous_const continuous_const
      (fun z ↦ ht (F z)) (fun _ ↦ ht₀)
    intro z
    simpa only [Homeomorph.apply_symm_apply, Function.comp_apply] using
      (he (F z) ((F z).symm (x z))).symm

theorem System.evaluate (h : System p) {F : Z → (X ≃ₜ X)}
    (hf : ∀ x, Continuous fun z ↦ F z x) {x : Z → X} (hx : Continuous x) :
    Continuous (fun z ↦ F z (x z)) ∧ Continuous (fun z ↦ (F z).symm (x z)) := by
  constructor
  · apply h.inducing.continuous_iff.mpr
    apply continuous_pi
    intro i
    exact orbit_embedding.toIsInducing.continuous_iff.mpr
      (continuous_pi fun j ↦ (h.fourth i j hf hx).1)
  · apply h.inducing.continuous_iff.mpr
    apply continuous_pi
    intro i
    exact orbit_embedding.toIsInducing.continuous_iff.mpr
      (continuous_pi fun j ↦ (h.fourth i j hf hx).2)

theorem System.compactOpen (h : System p) : CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have he : IsInducing (Homeomorph.toContinuousMap (α := X) (β := X)) := .induced _
  have hf (x : X) : Continuous fun f : X ≃ₜ X ↦ f x := he.continuous.eval_const x
  constructor
  · apply he.continuous_iff.mpr
    apply ContinuousMap.continuous_of_continuous_uncurry
    let A := ((X ≃ₜ X) × (X ≃ₜ X)) × X
    have h₁ (x : X) : Continuous fun t : A ↦ t.1.1 x :=
      (hf x).comp (continuous_fst.comp continuous_fst)
    have h₂ (x : X) : Continuous fun t : A ↦ t.1.2 x :=
      (hf x).comp (continuous_snd.comp continuous_fst)
    exact (h.evaluate (F := fun t : A ↦ t.1.2) h₂
      (h.evaluate (F := fun t : A ↦ t.1.1) h₁ continuous_snd).1).1
  · apply he.continuous_iff.mpr
    apply ContinuousMap.continuous_of_continuous_uncurry
    exact (h.evaluate (F := fun t : (X ≃ₜ X) × X ↦ t.1)
      (fun x ↦ (hf x).comp continuous_fst) continuous_snd).2

end TopologyByExample.OpenProblems.Solutions.TbeOp2656

end
end _Consolidated_007

-- Source: TbeOp3385.lean
section _Consolidated_008

/-!
# Cao's Question 4.9 in the presentation by subbasic sets

This is J. Cao's Question 4.9 (*Three open problems on the Wijsman topology*): must a metrizable
space whose Vietoris hyperspace `(CL(X), T_V)` is Baire have a Baire Wijsman hyperspace
`(CL(X), T_W(d))` for every compatible metric `d`? It is the question of
`TopologyByExample.OpenProblems.Solutions.TbeOp2703`, stated with the hyperspace `NonemptyClosed X`
and the Wijsman and Vietoris topologies given by subbasic sets. The two Vietoris presentations are
homeomorphic by the identity on closed sets (`vietoris_same`), as are the two Wijsman presentations
(`TbeOp2536.same_hyperspace`), so the counterexample `TbeOp2703.Whole` answers this form
negatively as well (`disproved`).

The counterexample is the one of `TbeOp2703.lean`, written in part by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and completed by Claude. No published source recording this answer was found; it
is not claimed as new, and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3385

open TopologyByExample.OpenProblems TbeOp2703

/-- The two presentations of the Vietoris hyperspace are homeomorphic by the identity on closed
sets. -/
theorem vietoris_same (X : Type) [TopologicalSpace X] :
    Nonempty (@Homeomorph (VietorisHyperspace X) (SpmAndArxivSurveys.NonemptyClosed X)
      _ (SpmAndArxivSurveys.vietorisClosedTopology X)) := by
  let : TopologicalSpace (SpmAndArxivSurveys.NonemptyClosed X) :=
    SpmAndArxivSurveys.vietorisClosedTopology X
  refine ⟨{ toFun := fun F ↦ ⟨F.val, F.property.2, F.property.1⟩,
            invFun := fun F ↦ ⟨F.val, F.property.2, F.property.1⟩,
            left_inv := fun _ ↦ rfl, right_inv := fun _ ↦ rfl,
            continuous_toFun := ?_, continuous_invFun := ?_ }⟩
  · refine continuous_generateFrom_iff.2 ?_
    rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
    · exact WijsmanBaire.isOpen_upper hU
    · exact WijsmanBaire.isOpen_lower hU
  · refine continuous_generateFrom_iff.2 ?_
    rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
    · exact TopologicalSpace.GenerateOpen.basic _ (Or.inl ⟨U, hU, rfl⟩)
    · exact TopologicalSpace.GenerateOpen.basic _ (Or.inr ⟨U, hU, rfl⟩)

/-- Cao's Question 4.9, in the subbasic presentation, has a negative answer. -/
theorem disproved : ¬ SpmAndArxivSurveys.CaoVietorisBaireImpliesWijsmanAlwaysBaire := by
  intro h
  obtain ⟨hV⟩ := vietoris_same Whole
  obtain ⟨hW⟩ := TbeOp2536.same_hyperspace Whole
  have hb : @BaireSpace _ (SpmAndArxivSurveys.vietorisClosedTopology Whole) := by
    let := SpmAndArxivSurveys.vietorisClosedTopology Whole
    have := baireSpace_vietoris_whole
    exact hV.isOpenQuotientMap.baireSpace
  have hw := h Whole inferInstance hb inferInstance rfl
  let : TopologicalSpace (VietorisHyperspace Whole) := QagtPartQ2.wijsmanTopology Whole
  let : TopologicalSpace (SpmAndArxivSurveys.NonemptyClosed Whole) :=
    SpmAndArxivSurveys.wijsmanTopology Whole
  have := hw
  exact not_baire_wijsman hW.symm.isOpenQuotientMap.baireSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp3385

end
end _Consolidated_008

-- Source: TbeOp0928.lean
section _Consolidated_009

/-!
# A fixed-point-free self-map on the subcontinua of a tree-like continuum

We adapt Alejandro Illanes, *A tree-like continuum whose hyperspace
of subcontinua admits a fixed-point-free map*, Topology Proceedings 32
(2008), 55–74, especially the construction on pp. 57–58 and Theorems
3.1–3.2. The space is a ray accumulating on a triod. We give a direct
retraction onto a copy of the cone over a spiral, using the deficits at
the three tips to prescribe a radius and direction. The fixed-point-free
map on the cone comes from the KnasterHyperspace development.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric Filter
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

open Knaster54.Winding hiding L

/-- The cylinder parameter determines a unique subcontinuum. -/
theorem matches_unique (p : S × unitInterval) (w v : Code × A)
    (hw : Matches p w) (hv : Matches p v) : w.2 = v.2 := by
  by_cases hp : p.2 = 0
  · exact vertex_unique hp hp hw hv
  exact fits_unique hw.1 hv.1 ((way_eq ..).mp ((hw.2.2 hp).trans (hv.2.2 hp).symm))

/-- The radius and direction recover the parameters of the shifted
family, transferring failure of the fixed-point property to the hyperspace. -/
theorem not_fixed_point : ¬ HasFixedPointProperty A := by
  obtain ⟨j, cj, hj⟩ := factor_closed Matches matches_closed matches_exists
    Prod.snd continuous_snd matches_unique
  obtain ⟨g, cg, hg⟩ := direction_exists
  apply not_fpp rad rad_c g cg j cj
  · intro p
    obtain ⟨w, hw⟩ := matches_exists p
    rw [hj p w hw]
    exact (fits_recovers hw.1).1
  · intro p hp
    obtain ⟨w, hw⟩ := matches_exists p
    have eq : fits p.2 w.1 (j p) := by rw [hj p w hw]; exact hw.1
    obtain ⟨hr, he⟩ := fits_recovers eq
    exact (hg _ w.1 (he hp)).trans (hw.2.2 (fun h => hp (hr.trans h)))
  · intro x
    obtain ⟨w, hw⟩ := matches_exists (x, 0)
    obtain ⟨v, hv⟩ := matches_exists (pole, 0)
    rw [hj _ _ hw, hj _ _ hv]
    exact vertex_unique rfl rfl hw hv

/-- Rogers's question, in the first hyperspace convention. -/
theorem not_rogers :
    ¬ Opit1GeneralContinuaAlgCp.RogersTreeLikeSubcontinuaHyperspaceFPP :=
  disproved0928_of_not_fixed_point not_fixed_point

/-- The same negative answer in the second hyperspace convention. -/
theorem not_lewis :
    ¬ PearlTopologyProceedings2.Lewis109RogersTreeLikeSubcontinuaHyperspaceFpp :=
  disproved1655_of_not_fixed_point not_fixed_point

end TopologyByExample.OpenProblems.Solutions.TbeOp0928

end
end _Consolidated_009

-- Source: TbeOp0049.lean
section _Consolidated_010

/-!
# Schauder's conjecture for Hausdorff real topological vector spaces

The proof uses the strategy of controlled chain maps and a Lefschetz trace from
R. Cauty, *Rétractes absolus de voisinage algébriques* (2005). We work directly on
the compact convex set. The symmetric midpoint operation gives a degree bound on
local mod-two homology by the external square splitting and the higher diagonal.
Finiteness in each remaining degree yields a controlled finite-rank approximation
on singular chains. A trace argument then forces a fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Schauder

open Set EncyclopediaAndHandbook

variable {E : Type} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]

omit [TopologicalSpace E] in
/-- Conversion from the catalogue's segment convention to Mathlib convexity. -/
private theorem convex_of_segments {D : Set E} (hd : IsConvexSubset D) : Convex ℝ D := by
  intro x hx y hy a b ha hb hab
  have h : 1 - b = a := by linarith
  simpa only [h] using hd x hx y hy b hb (by linarith)

/-- Midpoint gives the required symmetric operation. -/
theorem hasMean_of_convex [ContinuousAdd E] [ContinuousSMul ℝ E]
    {D : Set E} (hd : Convex ℝ D) : PearlTopologyProceedings2.HasMean D := by
  refine ⟨fun p ↦ ⟨(1 / 2 : ℝ) • (p.1 : E) + (1 / 2 : ℝ) • (p.2 : E),
    hd p.1.property p.2.property (by norm_num) (by norm_num) (by norm_num)⟩, by fun_prop, ?_, ?_⟩
  · intro x
    apply Subtype.ext
    dsimp only
    rw [← add_smul, show (1 / 2 : ℝ) + 1 / 2 = 1 by norm_num, one_smul]
  · exact fun x y ↦ Subtype.ext (add_comm _ _)

/-- Apply the square vanishing bound to the midpoint on the original compact convex set. -/
theorem schauder_of_squareVanishing (h : SquareVanishing) :
    SchauderConjectureHausdorffTvs := by
  intro E _ _ _ hE _ C hc hd hn
  have : ContinuousAdd E := ⟨hE.1⟩
  have : ContinuousSMul ℝ E := ⟨hE.2⟩
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc
  have hconv := convex_of_segments hd
  have := hconv.contractibleSpace hn
  obtain ⟨m, hm, hdiag, hsym⟩ := hasMean_of_convex hconv
  have hv := localVanishing_of_squareVanishing h m hm hdiag hsym
  have hr := localFiniteRank_of_localVanishing (localContractions_of_convex hconv) hv
  exact fixedPoint_of_chainApproximation (chainApproximation_of_localFiniteRank hr)

open HigherDiagonal in
/-- Above a bound determined by the finite cover, a symmetric map on the union
of its squares kills small cycles after composition with the diagonal. -/
theorem squareVanishing : SquareVanishing := by
  apply vanishing_of_splitting
  intro P _ Q hQ
  exact (sing P).exists_splits Good good_closed good_inter (sing_detects P) Q hQ

/-- Every continuous self-map of a nonempty compact convex subset of a Hausdorff
real topological vector space has a fixed point. -/
theorem schauder : SchauderConjectureHausdorffTvs :=
  schauder_of_squareVanishing squareVanishing

end TopologyByExample.OpenProblems.Schauder

end
end _Consolidated_010

-- Source: TbeOp0718/Trees.lean
section _Consolidated_011

/-!
# Small retractions onto finite arc hulls through prescribed points

We adapt the Hull and Cover arguments of TBE-OP-0058, based on the method
of Cauty. Starting with a list of prescribed points, add one representative
of each connected core and take arcs to them from a common point. This hull
is already a tree, as any subtree through its generators contains every arc.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval
open TopologyByExample.OpenProblems.PearlTopologyProceedings2
open TopologyByExample.OpenProblems.Solutions.TbeOp0058

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0718

variable {X : Type} [MetricSpace X]

/-- A retraction onto a finite tree with an explicit cover by rooted arcs.
Degenerate arcs are allowed. -/
structure TreeMap (X : Type) [MetricSpace X] where
  /-- The image tree. -/
  carrier : Set X
  /-- The image has only finitely many endpoints. -/
  tree : IsFiniteTree ↥carrier
  /-- The retraction as a self-map. -/
  map : C(X, X)
  /-- The map takes values in the tree. -/
  mem : ∀ x, map x ∈ carrier
  /-- The map fixes the tree. -/
  fixes : EqOn map id carrier
  /-- The common starting point. -/
  root : X
  /-- Indices of the arcs. -/
  index : Type
  /-- The arcs form a finite family. -/
  finite : Finite index
  /-- Parametrizations from the root. -/
  path : index → I → X
  /-- Each path is continuous. -/
  cont : ∀ i, Continuous (path i)
  /-- Each path starts at the root. -/
  source : ∀ i, path i 0 = root
  /-- Every path is an arc or constant. -/
  simple : ∀ i, IsEmbedding (path i) ∨ ∀ t, path i t = path i 0
  /-- The paths cover exactly the tree. -/
  cover : carrier = ⋃ i, range (path i)

/-- A continuum containing every endpoint of each of the given arcs
contains their entire union. -/
private theorem contains_arcs (hX : IsDendroid X) {ι : Type} (p : ι → I → X)
    (he : ∀ i, IsEmbedding (p i) ∨ ∀ t, p i t = p i 0)
    {D : Set X} (hD : IsCompact D) (hc : IsConnected D)
    (h₀ : ∀ i, p i 0 ∈ D) (h₁ : ∀ i, p i 1 ∈ D) : (⋃ i, range (p i)) ⊆ D := by
  refine iUnion_subset fun i ↦ ?_
  rcases he i with hi | hi
  · exact arc_subset (hereditary hX) hD hc hi (h₀ i) (h₁ i)
  rintro _ ⟨t, rfl⟩
  rw [hi t]
  exact h₀ i

/-- Any subcontinuum through a suitable finite set contains the whole tree. -/
theorem TreeMap.generators (T : TreeMap X) (hX : IsDendroid X) :
    ∃ A : Set X, A.Finite ∧ ∀ D : Set X, IsCompact D → IsConnected D → A ⊆ D →
      T.carrier ⊆ D := by
  let : Finite T.index := T.finite
  refine ⟨insert T.root (range fun i ↦ T.path i 1), (finite_range _).insert _, ?_⟩
  intro D hD hc ha
  rw [T.cover]
  exact contains_arcs hX T.path T.simple hD hc
    (fun i ↦ by rw [T.source i]; exact ha (.inl rfl)) (fun i ↦ ha (.inr ⟨i, rfl⟩))

/-- A finite union of arcs with a common initial point is its own finite hull. -/
private theorem hull_properties (hX : IsDendroid X) {ι : Type} [Finite ι] [Nonempty ι]
    (p : ι → I → X) (hp : ∀ i, Continuous (p i)) (a : X) (hp0 : ∀ i, p i 0 = a)
    (he : ∀ i, IsEmbedding (p i) ∨ ∀ t, p i t = p i 0) :
    IsCompact (⋃ i, range (p i)) ∧ IsFiniteTree ↥(⋃ i, range (p i)) ∧
      SubtreeExtension (⋃ i, range (p i)) := by
  let T := ⋃ i, range (p i)
  obtain ⟨i⟩ := ‹Nonempty ι›
  have ha : a ∈ T := mem_iUnion.mpr ⟨i, 0, hp0 i⟩
  have hconn : IsConnected T :=
    ⟨⟨a, ha⟩, isPreconnected_iUnion ⟨a, mem_iInter.mpr fun j ↦ ⟨0, hp0 j⟩⟩
      (fun j ↦ isPreconnected_range (hp j))⟩
  let b : Option ι → X := fun j ↦ j.elim a fun k ↦ p k 1
  have hb : ∀ j, b j ∈ T := by
    rintro (_ | j)
    · exact ha
    · exact mem_iUnion.mpr ⟨j, 1, rfl⟩
  obtain ⟨D, hd, hD, ht, hext, hmem⟩ :=
    finite_hull hX (isCompact_iUnion fun j ↦ isCompact_range (hp j)) hconn b hb
  have hc : IsConnected D := isConnected_iff_connectedSpace.mpr ht.1.2.2.1
  have hTD : T = D := Subset.antisymm
    (contains_arcs hX p he hD hc (fun j ↦ by rw [hp0 j]; exact hmem none)
      (fun j ↦ hmem (some j))) hd
  rw [← hTD] at hD ht hext
  exact ⟨hD, ht, hext⟩

/-- A dendroid admits arbitrarily small retractions onto finite arc hulls
through any prescribed finite subset. -/
theorem exists_tree (hX : IsDendroid X) {A : Set X} (ha : A.Finite)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ T : TreeMap X, A ⊆ T.carrier ∧ ∀ x, dist x (T.map x) < ε := by
  classical
  let : CompactSpace X := hX.1.1.2.1
  let : ConnectedSpace X := hX.1.1.2.2.1
  obtain ⟨ι, hι, P, D, c, hA⟩ := prescribed_cores hX ha (show 0 < ε / 2 by positivity)
  let : Nonempty ι := (c.cover (Classical.arbitrary X)).nonempty
  let : Fintype ι := Fintype.ofFinite ι
  choose b hb using fun i ↦ (c.connected i).nonempty
  let F := A ∪ range b
  let : Finite F := ha.union (finite_range b)
  let : Nonempty F := ⟨⟨b (Classical.arbitrary ι), .inr (mem_range_self _)⟩⟩
  have hf : F ⊆ ⋃ i, D i := union_subset hA (range_subset_iff.mpr fun i ↦
    mem_iUnion.mpr ⟨i, hb i⟩)
  have hD := isCompact_iUnion c.compact
  have hc := c.connected_union
  obtain ⟨a, ha'⟩ := hc.nonempty
  have paths : ∀ i : F, ∃ p : I → X, Continuous p ∧ p 0 = a ∧ p 1 = i.val ∧
      (IsEmbedding p ∨ ∀ t, p t = p 0) ∧ range p ⊆ ⋃ j, D j := by
    intro i
    by_cases h : a = i.val
    · exact ⟨fun _ ↦ a, continuous_const, rfl, h, .inr (fun _ ↦ rfl), by simpa using ha'⟩
    obtain ⟨p, he⟩ := hX.2.1.exists_arc a i.val h
    exact ⟨p, p.continuous, p.source, p.target, .inl he, arc_subset (hereditary hX) hD hc he
      (p.source.symm ▸ ha') (p.target.symm ▸ hf i.property)⟩
  choose p hp hp0 hp1 he hsub using paths
  let T := ⋃ i, range (p i)
  have hFT : F ⊆ T := fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, 1, hp1 _⟩
  obtain ⟨hT, ht, hext⟩ := hull_properties hX p hp a hp0 he
  have htc : IsConnected T := isConnected_iff_connectedSpace.mpr ht.1.2.2.1
  let K := CoreCover.star P D
  have hfk : ∀ i ∈ (Finset.univ : Finset ι), MapsTo id (T ∩ P i) (K i) := by
    intro i _ x hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp (iUnion_subset hsub hx.1)
    exact mem_iUnion₂.mpr ⟨j, ⟨x, hx.2, c.sub j hj⟩, hj⟩
  have hposs : ∀ x ∈ (univ : Set X), ∃ y ∈ T, ∀ i ∈ (Finset.univ : Finset ι),
      x ∈ P i → y ∈ K i := by
    intro x _
    obtain ⟨j, hj⟩ := c.cover x
    exact ⟨b j, hFT (.inr (mem_range_self j)), fun i _ hi ↦
      mem_iUnion₂.mpr ⟨j, ⟨x, hi, hj⟩, hb j⟩⟩
  obtain ⟨g, hg, hgt, hgf, hgk⟩ :=
    hext.constrained (hereditary hX) P K c.closed (fun i ↦ (c.star_continuum i).1)
      (fun i ↦ (c.star_continuum i).2) Finset.univ isClosed_univ (Subset.refl T)
      hT htc.isPreconnected hT.isClosed (subset_univ T) id continuous_id.continuousOn
      (mapsTo_id T) hfk hposs
  refine ⟨⟨T, ht, ⟨g, continuousOn_univ.mp hg⟩, fun x ↦ hgt (mem_univ x), hgf, a, F,
      inferInstance, p, hp, hp0, he, rfl⟩, fun _ hx ↦ hFT (.inl hx), ?_⟩
  intro x
  obtain ⟨i, hi⟩ := c.cover x
  exact (c.dist_star hi (hgk i (Finset.mem_univ i) ⟨mem_univ _, hi⟩)).trans_eq
    (mul_div_cancel₀ ε two_ne_zero)

end TopologyByExample.OpenProblems.Solutions.TbeOp0718

end
end _Consolidated_011

-- Source: TbeOp2656/Properties.lean
section _Consolidated_012

/-!
# Shared properties of the two homeomorphism profiles

A single coordinate witnesses noncompactness, noncommutation and uncountability.
A label homomorphism onto the integers detects an element of infinite order.
A countable dense subset of the kernel obstructs countable dense homogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

attribute [local instance] orbitTopology

theorem kernel_size : 𝔠 ≤ #label.ker := by
  obtain ⟨w, -⟩ := window_exists isOpen_univ univ_nonempty
  choose i hi using fun r : ℝ ↦ request.surjective (.inr (w, 1, r))
  have h (r : ℝ) := generator_spec (hi r)
  let f : ℝ → label.ker := fun r ↦ ⟨generator (i r), (h r).2.1⟩
  apply mk_real.symm.le.trans
  apply mk_le_of_injective (f := f)
  intro x y he
  have he' : generator (i x) = generator (i y) := congrArg Subtype.val he
  rcases lt_trichotomy (i x) (i y) with hxy | hxy | hxy
  · exact ((h y).2.2.2 _ hxy (h x).2.2.1 (by rw [he'])).elim
  · have heq := (hi x).symm.trans ((congrArg request hxy).trans (hi y))
    exact (Prod.mk.inj (Prod.mk.inj (Sum.inr.inj heq)).2).2
  · exact ((h x).2.2.2 _ hxy (h y).2.2.1 (by rw [he'])).elim

variable {I X : Type} [Group X] [TopologicalSpace X] {p : I → X →* orbitGroup}

theorem System.notCompact (h : System p) (i : I) : ¬ CompactSpace X := by
  intro hc
  let f := fun x ↦ pt (p i x)
  have hf : Continuous f := orbit_embedding.continuous.comp (h.continuous i)
  have hd : Dense (range f) := by
    apply dense_kernel_orbit.mono
    rintro _ ⟨g, hg, rfl⟩
    obtain ⟨x, hx⟩ := h.contains i ⟨g, hg⟩
    exact ⟨x, by rw [show f x = pt (p i x) from rfl, hx]⟩
  have hk := isCompact_range hf
  have he : range f = Set.univ := hk.isClosed.closure_eq.symm.trans hd.closure_eq
  exact NoncompactSpace.noncompact_univ (he ▸ hk : IsCompact (Set.univ : Set Plane))

theorem System.notCountable (h : System p) (i : I) : ¬ CountableHomeomorphismGroup X := by
  intro hc
  have := hc.out
  choose x hx using h.contains i
  have hinj : Function.Injective fun a ↦ leftShift h.left (x a) := by
    intro a b he
    have he' : x a * 1 = x b * 1 := Homeomorph.ext_iff.mp he 1
    exact Subtype.ext ((hx a).symm.trans ((congrArg (p i) (mul_right_cancel he')).trans (hx b)))
  exact aleph0_lt_continuum.not_ge (kernel_size.trans
    ((mk_le_of_injective hinj).trans mk_le_aleph0))

theorem System.notAbelian (h : System p) (i : I) : ¬ AbelianHomeomorphismGroup X := by
  intro hc
  obtain ⟨a, b, hab⟩ := label_noncomm
  obtain ⟨x, hx⟩ := h.contains i a
  obtain ⟨y, hy⟩ := h.contains i b
  have he : x * (y * 1) = y * (x * 1) :=
    Homeomorph.ext_iff.mp (hc.out (leftShift h.left y) (leftShift h.left x)) 1
  rw [mul_one, mul_one] at he
  have he' := congrArg (p i) he
  rw [map_mul, map_mul, hx, hy] at he'
  exact hab (Subtype.ext he')

theorem System.notTorsion (h : System p) (d : X →* Label) {x : X}
    (hx : d x = Multiplicative.ofAdd 1) : ¬ TorsionHomeomorphismGroup X := by
  intro ht
  obtain ⟨n, hn, he⟩ := ht.out (leftShift h.left x)
  change (fun y ↦ x * y)^[n] = id at he
  rw [mul_left_iterate] at he
  have he' : x ^ n * 1 = 1 := congrFun he 1
  rw [mul_one] at he'
  have hl := congrArg d he'
  rw [map_pow, hx, ← ofAdd_nsmul, map_one] at hl
  have hz : n • (1 : ℤ) = 0 := Multiplicative.ofAdd.injective hl
  exact hn.ne' (by simpa [nsmul_eq_mul] using hz)

theorem System.notCDH (h : System p) (d : X →* Label) {x : X}
    (hx : d x = Multiplicative.ofAdd 1) {D : Set X}
    (hc : D.Countable) (hd : Dense D) (hs : ∀ a ∈ D, d a = 1) :
    ¬ CountableDenseHomogeneousSpace X := by
  intro hh
  have hD : Dense (insert 1 (insert x D)) :=
    hd.mono (fun _ ha ↦ mem_insert_of_mem _ (mem_insert_of_mem _ ha))
  obtain ⟨f, hf⟩ := hh.out D _ hc hd ((hc.insert x).insert 1) hD
  have hval (a : X) (ha : a ∈ insert 1 (insert x D)) : d a = d (f 1) := by
    rw [← hf] at ha
    obtain ⟨b, hb, rfl⟩ := ha
    rw [h.translate f b, map_mul, hs b hb, mul_one]
  have he := (hval x (mem_insert_of_mem _ (mem_insert _ _))).trans
    (hval 1 (mem_insert _ _)).symm
  rw [hx, map_one d] at he
  exact one_ne_zero (Multiplicative.ofAdd.injective he : (1 : ℤ) = 0)

end TopologyByExample.OpenProblems.Solutions.TbeOp2656

end
end _Consolidated_012

-- Source: TreeLike/PeriodicPointFree/Main.lean
section _Consolidated_013

/-!
# A tree-like continuum with a self-map without periodic points

The continuum `Xm` of `MincInstance` is tree-like: the maps `σt k` onto finite trees descend to
`Xm` (they respect the identifications made by `Φ`, `Φ_eq_iff`), are surjective, each determines
the previous one, and together they separate the points of `Xm`; so `Xm` has tree covers
(`hasTreeCovers_of_separating`). Its self-map `fm` has no periodic points (`fm_no_periodic`).
This answers negatively three catalogue questions: whether every self-map of a tree-like
continuum has a periodic point (TBE-OP-0122 and TBE-OP-2075), and whether every homeomorphism of
one does (TBE-OP-2518, through the natural extension of `fm` restricted to its eventual image,
`not_all_three_of_ppf`).

These questions were answered negatively by P. Minc, *A periodic point free homeomorphism of a
tree-like continuum*, Trans. Amer. Math. Soc. 348 (1996), no. 4, 1487-1519, Theorem 5.32, whose
introduction cites them (pp. 1487-1493 and the final propositions were read directly). That
construction is not formalized here: its building blocks are quoted from P. Minc, *A tree-like
continuum admitting fixed point free maps with arbitrarily small trajectories*, Topology Appl. 46
(1992), 99-106, a modification of D. P. Bellamy, *A tree-like continuum without the fixed-point
property*, Houston J. Math. 6 (1980), 1-13, and neither of those papers was obtained. The proof
here follows instead the plan of the construction in P. Minc, *A weakly chainable tree-like
continuum without the fixed point property*, Trans. Amer. Math. Soc. 351 (1999), no. 3,
1109-1121, §§2-4 (read in full), which gives, for each `j`, a map with no periodic points of
period at most `j`. The bonds of varying degree of the base, the fibre (the itinerary space `Hm`
with its maps `rm` and `wm`, which replace ingredients quoted there from the 1992 paper), the
parametrisation of the space without quotients and the simplified tree maps are the agents' own;
they make the map free of periodic points of every period. They are not claimed as new and have
not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.TreeLike.PeriodicPointFree

open TopologyByExample.OpenProblems

/-- The map `σt k`, read on the fibre type `Hm`. -/
def σm (k : ℕ) : C(Hm × unitInterval × A, tmT k) := σt k

/-- The map `σm k` respects the identifications made by `Φ`. -/
theorem σm_respects (k : ℕ) (p p' : Hm × unitInterval × A) (h : Φ wm p = Φ wm p') :
    σm k p = σm k p' := by
  obtain ⟨z, s, a⟩ := p
  obtain ⟨z', s', a'⟩ := p'
  rcases (Φ_eq_iff wm).mp h with h | ⟨hs, hs', hd⟩ | ⟨hs, hs', hz, -, he, ha, hw⟩
  · rw [h]
  · exact σt_eq_of_dEnd k hs hs' hd
  · exact σt_eq_of_eEnd k hs hs' hz he ha hw

/-- The tree map `σt k` descended to `Xm`. -/
def σX (k : ℕ) : C(Xm, tmT k) := descend wm (σm k) (σm_respects k)

/-- `σX k` is `σt k` read through `Φ`. -/
theorem σX_Φx (k : ℕ) (p : Hm × unitInterval × A) : σX k (Φx wm p) = σt k p :=
  descend_Φx wm (σm k) (σm_respects k) p

/-- The continuum `Xm` has tree covers. -/
theorem hasTreeCovers_Xm : HasTreeCovers Xm := by
  refine hasTreeCovers_of_separating σX (fun k y ↦ ?_) (fun k x x' h ↦ ?_) (fun x x' hne ↦ ?_)
    tmT_hasTreeCovers
  · obtain ⟨p, rfl⟩ := σt_surjective k y
    exact ⟨Φx wm p, σX_Φx k p⟩
  · obtain ⟨p, rfl⟩ := Φx_surjective wm x
    obtain ⟨p', rfl⟩ := Φx_surjective wm x'
    rw [σX_Φx, σX_Φx] at h ⊢
    exact σt_mono h
  · obtain ⟨⟨z, s, a⟩, rfl⟩ := Φx_surjective wm x
    obtain ⟨⟨z', s', a'⟩, rfl⟩ := Φx_surjective wm x'
    by_contra hall
    push Not at hall
    refine hne ((Φx_eq_iff wm).mpr ((Φ_eq_iff wm).mpr (σt_sep fun k ↦ ?_)))
    exact (σX_Φx k _).symm.trans ((hall k).trans (σX_Φx k _))

/-- The continuum `Xm` is a tree-like continuum. -/
theorem isTreeLikeContinuum_Xm : Opit1GeneralContinuaAlgCp.IsTreeLikeContinuum Xm :=
  isTreeLikeContinuum_of_hasTreeCovers hasTreeCovers_Xm

/-- The three periodic-point questions all have negative answers. -/
theorem not_periodicPoint_questions :
    ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint ∧
      ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint ∧
      ¬ Opit1GeneralContinuaAlgCp.CookIngramLelekTreeLikePeriodicPoint :=
  not_all_three_of_ppf isTreeLikeContinuum_Xm fm fm_no_periodic

/-- TBE-OP-0122: not every self-map of a tree-like continuum has a periodic point. -/
theorem not_cookIngramLelekTreeLikePeriodicPoint :
    ¬ Opit1GeneralContinuaAlgCp.CookIngramLelekTreeLikePeriodicPoint :=
  not_periodicPoint_questions.2.2

/-- TBE-OP-2075: not every self-map of a tree-like continuum has a periodic point. -/
theorem not_lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint :
    ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint :=
  not_periodicPoint_questions.2.1

/-- TBE-OP-2518: not every homeomorphism of a tree-like continuum has a periodic point. -/
theorem not_lewis35EdwardsTreeLikeHomeoHasPeriodicPoint :
    ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint :=
  not_periodicPoint_questions.1

end TopologyByExample.TreeLike.PeriodicPointFree

end
end
end _Consolidated_013

-- Source: TbeOp0718/Charts.lean
section _Consolidated_014

/-!
# Local real charts on a finite arc hull

For each ordered pair of arcs mark the last point of the first that
belongs to the second. Their intersection is an initial segment by
hereditary unicoherence. Away from the marks and the root, a point on
an arc therefore has a neighborhood in that arc open in the whole tree.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval
open TopologyByExample.OpenProblems.Solutions.TbeOp0058

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0718

variable {X : Type} [MetricSpace X]

private theorem chart_of_arc {Z : Type} [TopologicalSpace Z] {q : I → Z}
    (hq : IsEmbedding q) {t : I} (ht₀ : t ≠ 0) (ht₁ : t ≠ 1)
    {O : Set Z} (ho : IsOpen O) (ht : q t ∈ O) (hs : O ⊆ range q) :
    ∃ U : Set Z, IsOpen U ∧ q t ∈ U ∧ Nonempty (U ≃ₜ ℝ) := by
  obtain ⟨V, hv, he⟩ := IsInducing.subtypeVal.isOpen_iff.mp (ho.preimage hq.continuous)
  have htV : t.val ∈ V := show t ∈ (Subtype.val : I → ℝ) ⁻¹' V by rw [he]; exact ht
  have hm : t.val ∈ Ioo (0 : ℝ) 1 :=
    ⟨unitInterval.pos_iff_ne_zero.mpr ht₀, unitInterval.lt_one_iff_ne_one.mpr ht₁⟩
  obtain ⟨a, b, hab, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp
    ((hv.inter isOpen_Ioo).mem_nhds (show t.val ∈ V ∩ Ioo (0 : ℝ) 1 from ⟨htV, hm⟩))
  let J := (Subtype.val : I → ℝ) ⁻¹' Ioo a b
  have hJ : J ⊆ q ⁻¹' O := by
    rw [← he]
    exact fun _ hu ↦ (hsub hu).1
  obtain ⟨W, hw, heW⟩ := hq.isInducing.isOpen_iff.mp
    (show IsOpen J from isOpen_Ioo.preimage continuous_subtypeVal)
  have hU : q '' J = W ∩ O := by
    ext z
    constructor
    · rintro ⟨u, hu, rfl⟩
      exact ⟨show u ∈ q ⁻¹' W by rw [heW]; exact hu, hJ hu⟩
    · rintro ⟨hzw, hzo⟩
      obtain ⟨u, rfl⟩ := hs hzo
      exact ⟨u, by rw [← heW]; exact hzw, rfl⟩
  have hreal : (Subtype.val : I → ℝ) '' J = Ioo a b := by
    apply image_preimage_eq_of_subset
    intro x hx
    exact ⟨⟨x, Ioo_subset_Icc_self ((hsub hx).2)⟩, rfl⟩
  refine ⟨q '' J, hU.symm ▸ hw.inter ho, mem_image_of_mem _ hab, ⟨?_⟩⟩
  exact (hq.homeomorphImage J).symm.trans ((IsEmbedding.subtypeVal.homeomorphImage J).trans
    ((Homeomorph.setCongr hreal).trans
      (SeparatedRealSubsets.intervalReal a b (hab.1.trans hab.2))))

private theorem intersection_initial (T : TreeMap X) (hX : IsDendroid X)
    (j i : T.index) :
    ∃ m : I, T.path j ⁻¹' range (T.path i) = Iic m := by
  let S := T.path j ⁻¹' range (T.path i)
  have h₀ : (0 : I) ∈ S := ⟨0, (T.source i).trans (T.source j).symm⟩
  have hs : IsClosed S := (isCompact_range (T.cont i)).isClosed.preimage (T.cont j)
  obtain ⟨m, hm, hmax⟩ := hs.isCompact.exists_isGreatest ⟨0, h₀⟩
  refine ⟨m, Subset.antisymm (fun _ hx ↦ hmax hx) ?_⟩
  intro t ht
  rcases T.simple j with hj | hj
  · have h : IsPreconnected S := hj.isInducing.isPreconnected_image.mp (by
      unfold S
      rw [image_preimage_eq_inter_range]
      exact hereditary hX _ _ (isCompact_range (T.cont i)) (isPreconnected_range (T.cont i))
        (isCompact_range (T.cont j)) (isPreconnected_range (T.cont j)))
    exact h.ordConnected.out h₀ hm ⟨bot_le, ht⟩
  · change T.path j t ∈ range (T.path i)
    rw [hj t]
    exact h₀

/-- A finite rooted family of arcs in a dendroid admits local real charts
except at a finite set of vertices. -/
theorem TreeMap.charts (T : TreeMap X) (hX : IsDendroid X) :
    ∃ F : Set T.carrier, F.Finite ∧ ∀ x : T.carrier, x ∉ F →
      ∃ U : Set T.carrier, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ ℝ) := by
  let : Finite T.index := T.finite
  choose m hm using intersection_initial T hX
  let mark (p : T.index × T.index) := T.path p.1 (m p.1 p.2)
  let F := insert T.root (range mark)
  refine ⟨Subtype.val ⁻¹' F, ((finite_range mark).insert _).preimage Subtype.val_injective.injOn,
    ?_⟩
  intro x hx
  have hroot : x.val ≠ T.root := fun e ↦ hx (.inl e)
  have hmark (j i : T.index) : T.path j (m j i) ≠ x.val :=
    fun e ↦ hx (.inr ⟨(j, i), e⟩)
  obtain ⟨i, t, ht⟩ := mem_iUnion.mp (show x.val ∈ ⋃ i, range (T.path i) by
    rw [← T.cover]; exact x.property)
  have hi : IsEmbedding (T.path i) :=
    (T.simple i).resolve_right fun h ↦ hroot (ht.symm.trans ((h t).trans (T.source i)))
  have h₀ : t ≠ 0 := by
    rintro rfl
    exact hroot (ht.symm.trans (T.source i))
  have ht' (j : T.index) (u : I) (hu : T.path j u = x.val) : u ≤ m j i := by
    change u ∈ Iic (m j i)
    rw [← hm j i]
    exact ⟨t, ht.trans hu.symm⟩
  have h₁ : t ≠ 1 := by
    intro he
    have hti := (ht' i t ht).antisymm (he.symm ▸ (le_top : m i i ≤ (1 : I)))
    exact hmark i i (hti ▸ ht)
  let B := ⋃ j, T.path j '' Ici (m j i)
  have hb : IsClosed B := isClosed_iUnion_of_finite fun j ↦
    (T.cont j).isClosedMap _ isClosed_Ici
  have hxb : x.val ∉ B := by
    intro h
    obtain ⟨j, u, hu, he⟩ := mem_iUnion.mp h
    exact hmark j i ((ht' j u he).antisymm hu ▸ he)
  have hs (s : I) : T.path i s ∈ T.carrier := by
    rw [T.cover]
    exact mem_iUnion.mpr ⟨i, mem_range_self s⟩
  let q := codRestrict (T.path i) T.carrier hs
  have hqx : q t = x := Subtype.ext ht
  have hsub : (Subtype.val : T.carrier → X) ⁻¹' Bᶜ ⊆ range q := by
    intro y hy
    obtain ⟨j, u, he⟩ := mem_iUnion.mp (show y.val ∈ ⋃ j, range (T.path j) by
      rw [← T.cover]; exact y.property)
    have hu : u < m j i := lt_of_not_ge fun h ↦ hy (mem_iUnion.mpr ⟨j, u, h, he⟩)
    have hy' : u ∈ T.path j ⁻¹' range (T.path i) := by
      rw [hm j i]
      exact hu.le
    obtain ⟨s, he'⟩ := hy'
    exact ⟨s, Subtype.ext (he'.trans he)⟩
  rw [← hqx]
  exact chart_of_arc (hi.codRestrict _ hs) h₀ h₁
    (hb.isOpen_compl.preimage continuous_subtypeVal)
    (show q t ∈ Subtype.val ⁻¹' Bᶜ by rw [hqx]; exact hxb) hsub

/-- The encyclopedia formulation of a finite tree holds for every
nondegenerate finite arc hull in a dendroid. -/
theorem TreeMap.encyclopedia (T : TreeMap X) (hX : IsDendroid X)
    (hnt : Nontrivial T.carrier) : EncyclopediaAndHandbook.IsFiniteTree T.carrier := by
  obtain ⟨hk, hm, hc, hl, hn⟩ := T.tree.1
  refine ⟨⟨⟨⟨hnt, hk, hc, inferInstance⟩, hm⟩, hl⟩, hm, ?_, T.charts hX⟩
  rintro ⟨e, he⟩
  let f : Circle → EncyclopediaAndHandbook.UnitSphere 1 := fun z ↦
    ⟨![(z : ℂ).re, (z : ℂ).im], by
      rw [Fin.sum_univ_two]
      change (z : ℂ).re ^ 2 + (z : ℂ).im ^ 2 = 1
      rw [sq, sq, ← Complex.normSq_apply, Complex.normSq_eq_norm_sq, Circle.norm_coe, one_pow]⟩
  have hf : Continuous f := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    fin_cases i
    · exact Complex.continuous_re.comp continuous_subtypeVal
    · exact Complex.continuous_im.comp continuous_subtypeVal
  apply hn ⟨e ∘ f, he.continuous.comp hf⟩
  apply he.injective.comp (f := f)
  intro z w h
  exact Circle.ext (Complex.ext (congrArg (fun x ↦ x.val 0) h)
    (congrArg (fun x ↦ x.val 1) h))

end TopologyByExample.OpenProblems.Solutions.TbeOp0718

end
end _Consolidated_014

-- Source: TbeOp0718/Extension.lean
section _Consolidated_015

/-!
# Absolute extension into finite arc hulls

In a dendroid the intersection of one rooted arc with a union of other
rooted arcs is connected. Tietze extension on the arc and its subcontinua
therefore lets us glue extensions along that intersection. We use the
pasting argument implemented for TBE-OP-0058 in the ambient product of
the dendroid and the source of the map.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval
open TopologyByExample.OpenProblems.Solutions.TbeOp0058

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0718

variable {X Y : Type} [MetricSpace X] [MetricSpace Y]

private theorem extend_path {p : I → X} (hp : IsEmbedding p ∨ ∀ t, p t = p 0)
    {e : X → Y} (he : IsEmbedding e) {A : Set X} (hc : IsConnected A)
    (ha : A ⊆ range p) : ExtendsInto (e '' A) := by
  rcases hp with h | h
  · refine extendsInto_subarc (he.comp h) (hc.image _ he.continuous.continuousOn) ?_
    rw [range_comp]
    exact image_mono ha
  · have hs : A ⊆ {p 0} := by
      apply ha.trans
      rintro _ ⟨t, rfl⟩
      exact h t
    rw [hc.nonempty.subset_singleton_iff.mp hs, image_singleton]
    exact extendsInto_singleton _

/-- Extension into a finite tree within an arbitrary metric ambient space
containing the dendroid. -/
theorem TreeMap.extendsInto_image (T : TreeMap X) (hX : IsDendroid X)
    {e : X → Y} (he : IsEmbedding e) : ExtendsInto (e '' T.carrier) := by
  let D (i : T.index) := range (T.path i)
  have ha (i : T.index) : T.root ∈ D i := ⟨0, T.source i⟩
  have h (s : Set T.index) (hs : s.Finite) :
      IsCompact ({T.root} ∪ ⋃ i ∈ s, D i) ∧ IsConnected ({T.root} ∪ ⋃ i ∈ s, D i) ∧
        ExtendsInto (e '' ({T.root} ∪ ⋃ i ∈ s, D i)) := by
    induction s, hs using Set.Finite.induction_on with
    | empty =>
      rw [biUnion_empty, union_empty, image_singleton]
      exact ⟨isCompact_singleton, isConnected_singleton, extendsInto_singleton _⟩
    | @insert i s _ _ ih =>
      rw [biUnion_insert, union_left_comm, image_union]
      have hk := isCompact_range (T.cont i)
      have hc := isConnected_range (T.cont i)
      have hm : (D i ∩ ({T.root} ∪ ⋃ j ∈ s, D j)).Nonempty := ⟨T.root, ha i, .inl rfl⟩
      refine ⟨hk.union ih.1, IsConnected.union hm hc ih.2.1,
        (extend_path (T.simple i) he hc Subset.rfl).union ih.2.2
          (hk.image he.continuous).isClosed (ih.1.image he.continuous).isClosed ?_⟩
      rw [← image_inter he.injective]
      exact extend_path (T.simple i) he
        ⟨hm, hereditary hX _ _ hk hc.isPreconnected ih.1 ih.2.1.isPreconnected⟩
        inter_subset_left
  let : Finite T.index := T.finite
  have hr : T.root ∈ T.carrier := by
    obtain ⟨i, _⟩ := mem_iUnion.mp (T.cover ▸ T.mem T.root : T.map T.root ∈ ⋃ i, D i)
    rw [T.cover]
    exact mem_iUnion.mpr ⟨i, ha i⟩
  have ht := (h univ (toFinite _)).2.2
  rw [biUnion_univ, show (⋃ i, D i) = T.carrier from T.cover.symm,
    union_eq_self_of_subset_left (singleton_subset_iff.mpr hr)] at ht
  exact ht

/-- A map of a closed subset of a metric space into a finite arc hull extends
continuously over the whole space with values in that hull. -/
theorem TreeMap.extend (T : TreeMap X) (hX : IsDendroid X) {F : Set Y}
    (hF : IsClosed F) {f : Y → X} (hf : ContinuousOn f F) (hm : MapsTo f F T.carrier) :
    ∃ g : Y → X, Continuous g ∧ (∀ y, g y ∈ T.carrier) ∧ EqOn g f F := by
  rcases isEmpty_or_nonempty Y with h | h
  · exact ⟨f, continuous_of_discreteTopology, fun y ↦ isEmptyElim y, eqOn_refl _ _⟩
  obtain ⟨y₀⟩ := h
  let e : X → X × Y := fun x ↦ (x, y₀)
  have he : IsEmbedding e :=
    IsEmbedding.of_comp (continuous_id.prodMk continuous_const) continuous_fst IsEmbedding.id
  obtain ⟨k, hk, hkT, hkf⟩ := T.extendsInto_image hX he _ (hF.preimage continuous_snd)
    (e ∘ f ∘ Prod.snd)
    (he.continuous.comp_continuousOn (hf.comp continuous_snd.continuousOn (mapsTo_preimage _ _)))
    (fun _ hz ↦ mem_image_of_mem _ (hm hz))
  refine ⟨fun y ↦ (k (T.root, y)).1,
    (hk.comp (continuous_const.prodMk continuous_id)).fst, ?_, ?_⟩
  · intro y
    obtain ⟨x, hx, heq⟩ := hkT (T.root, y)
    change (k (T.root, y)).1 ∈ T.carrier
    rw [← heq]
    exact hx
  · intro y hy
    exact congrArg Prod.fst (hkf (x := (T.root, y)) hy)

end TopologyByExample.OpenProblems.Solutions.TbeOp0718

end
end _Consolidated_015

-- Source: TbeOp0718/Sequence.lean
section _Consolidated_016

/-!
# Uniform limits of composites of small retractions

Choose successively larger trees so that composing on the right by the new
retraction changes every previous composite by at most a summable bound.
The limit of each row of composites is a retraction onto the corresponding
tree. These limits satisfy the bonding equations exactly.

The uniform limit argument follows the approach to approximate inverse
systems in the project's InverseApproximationLimit module. Here we retain
each finite tree pointwise, which gives coordinate surjectivity directly.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0718

variable {X : Type} [MetricSpace X] [CompactSpace X]

/-- Nested finite trees with a uniformly controlled sequence of partial composites
in each row. The entry at row `i`, column `n` is the composite starting at the
`i`-th retraction and ending just before the `n`-th retraction. -/
structure TreeSequence (X : Type) [MetricSpace X] [CompactSpace X] where
  /-- The chosen retractions. -/
  tree : ℕ → TreeMap X
  /-- Each tree includes all earlier trees. -/
  nested : Monotone fun n ↦ (tree n).carrier
  /-- The partial composites. -/
  row : ℕ → ℕ → C(X, X)
  /-- Empty composites act as identities. -/
  diagonal : ∀ i, row i i = ContinuousMap.id X
  /-- Append the next retraction. -/
  append : ∀ i n, i ≤ n → row i (n + 1) = (row i n).comp (tree n).map
  /-- Appending a retraction changes all previous composites by a small amount. -/
  bound : ∀ i n, dist (row i n) (row i (n + 1)) ≤ 1 / 2 / 2 ^ n

private theorem next_tree (hX : IsDendroid X) (n : ℕ) (S : TreeMap X)
    (a : ℕ → C(X, X)) :
    ∃ T : TreeMap X, S.carrier ⊆ T.carrier ∧
      ∀ i ≤ n, dist (a i) ((a i).comp T.map) ≤ 1 / 2 / 2 ^ n := by
  let f : X → Fin (n + 1) → X := fun x i ↦ a i.val x
  have hf : Continuous f := continuous_pi fun i ↦ (a i.val).continuous
  have hu := CompactSpace.uniformContinuous_of_continuous hf
  obtain ⟨δ, hδ, hd⟩ := Metric.uniformContinuous_iff.mp hu (1 / 2 / 2 ^ n) (by positivity)
  obtain ⟨A, ha, hA⟩ := S.generators hX
  obtain ⟨T, hat, ht⟩ := exists_tree hX ha hδ
  have hsub := hA T.carrier (isCompact_iff_compactSpace.mpr T.tree.1.1)
    (isConnected_iff_connectedSpace.mpr T.tree.1.2.2.1) hat
  refine ⟨T, hsub, fun i hi ↦ (ContinuousMap.dist_le (by positivity)).mpr fun x ↦ ?_⟩
  exact (dist_le_pi_dist (f x) (f (T.map x)) ⟨i, Nat.lt_succ_of_le hi⟩).trans (hd (ht x)).le

/-- Every metric dendroid admits such a nested sequence. -/
theorem exists_sequence (hX : IsDendroid X) : Nonempty (TreeSequence X) := by
  obtain ⟨S, _, _⟩ := exists_tree hX (finite_empty : (∅ : Set X).Finite) zero_lt_one
  choose next hsub hd using next_tree hX
  let step (n : ℕ) (p : TreeMap X × (ℕ → C(X, X))) : TreeMap X × (ℕ → C(X, X)) :=
    let T := next n p.1 p.2
    (T, fun i ↦ if i ≤ n then (p.2 i).comp T.map else p.2 i)
  let stages : ℕ → TreeMap X × (ℕ → C(X, X)) :=
    Nat.rec (motive := fun _ ↦ TreeMap X × (ℕ → C(X, X))) (S, fun _ ↦ ContinuousMap.id X) step
  let T (n : ℕ) := (stages (n + 1)).1
  let a (i n : ℕ) := (stages n).2 i
  have hnext (n : ℕ) : T n = next n (stages n).1 (stages n).2 := rfl
  have ha (i n : ℕ) :
      a i (n + 1) = if i ≤ n then (a i n).comp (T n).map else a i n := rfl
  have hdiag (i n : ℕ) (hn : n ≤ i) : a i n = ContinuousMap.id X := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [ha, ite_eq_right (by omega : ¬ i ≤ n)]
      exact ih (by omega)
  refine ⟨T, monotone_nat_of_le_succ ?_, a, fun i ↦ hdiag i i le_rfl, ?_, ?_⟩
  · intro n
    rw [hnext (n + 1)]
    exact hsub (n + 1) (stages (n + 1)).1 (stages (n + 1)).2
  · intro i n hi
    rw [ha, ite_eq_left hi]
  · intro i n
    rw [ha]
    split
    · rename_i hi
      exact hd n (stages n).1 (stages n).2 i hi
    · rw [dist_self]
      positivity

namespace TreeSequence

variable (D : TreeSequence X)

/-- For a fixed row, the partial composites converge uniformly to a continuous map. -/
theorem row_limit (i : ℕ) : ∃ g : C(X, X), Tendsto (D.row i) atTop (𝓝 g) :=
  cauchySeq_tendsto_of_complete (cauchySeq_of_le_geometric_two (C := 1) (D.bound i))

/-- The limiting map of a row. -/
noncomputable def coord (i : ℕ) : C(X, X) := (D.row_limit i).choose

/-- Pointwise convergence of the partial composites. -/
theorem tendsto_coord (i : ℕ) (x : X) :
    Tendsto (fun n ↦ D.row i n x) atTop (𝓝 (D.coord i x)) :=
  (continuous_eval_const x).tendsto _ |>.comp (D.row_limit i).choose_spec

/-- Since the diagonal is the identity, the geometric tail estimate gives
uniform convergence of the limiting coordinates to the identity. -/
theorem coord_dist (i : ℕ) (x : X) : dist x (D.coord i x) ≤ 1 / 2 ^ i := by
  have h : dist (D.row i i) (D.coord i) ≤ 1 / 2 ^ i :=
    dist_le_of_le_geometric_two_of_tendsto (C := 1) (D.bound i) (D.row_limit i).choose_spec i
  rw [D.diagonal] at h
  exact ContinuousMap.dist_le (by positivity) |>.mp h x

/-- Each row factors through the following row by the appropriate retraction. -/
theorem row_factor (i n : ℕ) (hn : i + 1 ≤ n) :
    D.row i n = (D.tree i).map.comp (D.row (i + 1) n) := by
  induction n, hn using Nat.le_induction with
  | base =>
    rw [D.append i i le_rfl, D.diagonal, D.diagonal, ContinuousMap.id_comp,
      ContinuousMap.comp_id]
  | succ n hn ih =>
    rw [D.append i n (by omega), D.append (i + 1) n hn, ih, ContinuousMap.comp_assoc]

/-- The limiting maps satisfy the bonding equations. -/
theorem coord_bond (i : ℕ) (x : X) :
    (D.tree i).map (D.coord (i + 1) x) = D.coord i x := by
  have h := (D.tree i).map.continuous.continuousAt.tendsto.comp (D.tendsto_coord (i + 1) x)
  apply tendsto_nhds_unique _ (D.tendsto_coord i x)
  apply h.congr'
  filter_upwards [eventually_ge_atTop (i + 1)] with n hn
  rw [D.row_factor i n hn]
  rfl

/-- The limiting maps take values in their corresponding trees. -/
theorem coord_mem (i : ℕ) (x : X) : D.coord i x ∈ (D.tree i).carrier := by
  rw [← D.coord_bond]
  exact (D.tree i).mem _

/-- Each limiting map fixes its entire tree. -/
theorem coord_fixes (i : ℕ) {x : X} (hx : x ∈ (D.tree i).carrier) : D.coord i x = x := by
  apply tendsto_nhds_unique (D.tendsto_coord i x)
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_ge_atTop i] with n hn
  induction n, hn using Nat.le_induction with
  | base => rw [D.diagonal, ContinuousMap.id_apply]
  | succ n hn ih =>
    rw [D.append i n hn, ContinuousMap.comp_apply, (D.tree n).fixes (D.nested hn hx)]
    exact ih

/-- The stage spaces of the inverse sequence, with their subspace topologies. -/
abbrev Stage (n : ℕ) := ↥(D.tree n).carrier

/-- Bonding maps obtained by restricting the original retractions. -/
def bond (n : ℕ) : C(D.Stage (n + 1), D.Stage n) :=
  ⟨fun x ↦ ⟨(D.tree n).map x.val, (D.tree n).mem _⟩,
    ((D.tree n).map.continuous.comp continuous_subtypeVal).subtype_mk _⟩

/-- The map from the dendroid into the actual inverse limit. -/
noncomputable def lift : C(X, SequentialInverseLimit.Limit D.bond) :=
  SequentialInverseLimit.lift D.bond
    (fun i ↦ ⟨fun x ↦ ⟨D.coord i x, D.coord_mem i x⟩, (D.coord i).continuous.subtype_mk _⟩)
    (fun i x ↦ Subtype.ext (D.coord_bond i x))

/-- The limiting coordinates recover the original point. -/
theorem coord_tendsto (x : X) : Tendsto (fun i ↦ D.coord i x) atTop (𝓝 x) := by
  have h : Tendsto (fun i : ℕ ↦ 1 / (2 : ℝ) ^ i) atTop (𝓝 0) := by
    simpa only [div_pow, one_pow] using
      tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num)
  refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  filter_upwards [h.eventually (gt_mem_nhds hε)] with i hi
  rw [dist_comm]
  exact (D.coord_dist i x).trans_lt hi

/-- Compatibility and the uniform tail estimate give a continuous injection. -/
theorem injective_lift : Function.Injective D.lift := by
  intro x y h
  have he : (fun i ↦ D.coord i x) = fun i ↦ D.coord i y :=
    funext fun i ↦ congrArg (fun z : SequentialInverseLimit.Limit D.bond ↦ (z.val i).val) h
  exact tendsto_nhds_unique (he ▸ D.coord_tendsto x) (D.coord_tendsto y)

/-- A compact subset of the inverse limit with full coordinate projections is the
whole inverse limit. Each projection is full because each coordinate fixes its tree. -/
theorem surjective_lift : Function.Surjective D.lift := by
  intro z
  apply (SequentialInverseLimit.mem_compact_iff_projections D.bond
    (isCompact_range D.lift.continuous) z).mpr
  intro n
  exact ⟨D.lift (z.val n).val, mem_range_self _, Subtype.ext (D.coord_fixes n (z.val n).property)⟩

/-- The dendroid is homeomorphic to the inverse limit of the nested trees. -/
noncomputable def homeomorph : X ≃ₜ SequentialInverseLimit.Limit D.bond :=
  Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective D.lift ⟨D.injective_lift, D.surjective_lift⟩) D.lift.continuous

end TreeSequence

end TopologyByExample.OpenProblems.Solutions.TbeOp0718

end
end _Consolidated_016

-- Source: TbeOp2656/Profiles.lean
section _Consolidated_017

/-!
# Three nonabelian uniquely homogeneous homeomorphism profiles

The orbit itself is metrizable. The subgroup indexed by a well-order of size continuum
is separable, while a longer well-order produces a nonseparable subgroup. Neither
subgroup is first countable. The same coordinate projection arguments establish
the other requirements.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

open HomeomorphismProfiles TopologicalSpace

attribute [local instance] orbitTopology

local instance : MetrizableSpace orbitGroup := orbit_embedding.metrizableSpace

local instance : SecondCountableTopology orbitGroup := orbit_embedding.secondCountableTopology

local instance : SecondCountableTopology label.ker := IsEmbedding.subtypeVal.secondCountableTopology

theorem orbit_system : System (fun _ : Unit ↦ MonoidHom.id orbitGroup) := by
  refine ⟨orbit_strong.left, orbit_strong.unique, ?_, fun _ a ↦ ⟨a.val, rfl⟩⟩
  exact IsInducing.of_comp (continuous_pi fun _ ↦ continuous_id)
    (continuous_apply ()) IsInducing.id

/-- The metrizable homeomorphism profile TBE-OP-6178. -/
theorem metrizableProfile : HomeomorphismProfile00000110011100001101100 := by
  let d := (MonoidHom.fst Label Label).comp label
  obtain ⟨x, hx⟩ := label_onto (Multiplicative.ofAdd 1, 1)
  have hx' : d x = Multiplicative.ofAdd 1 := congrArg Prod.fst hx
  have hd : DenseRange (Subtype.val : label.ker → orbitGroup) := by
    change Dense (range _)
    rw [Subtype.range_val]
    exact orbit_strong.dense
  obtain ⟨D, hc, hD⟩ := exists_countable_dense label.ker
  have h := orbit_system
  refine ⟨orbitGroup, inferInstance, ⟨h.unique⟩, h.notCompact (), inferInstance, inferInstance,
    h.notCountable (), h.notAbelian (), h.notTorsion d hx', h.compactOpen, ?_⟩
  apply h.notCDH d hx' (hc.image Subtype.val) (hd.dense_image continuous_subtypeVal hD)
  rintro _ ⟨a, _, rfl⟩
  exact congrArg Prod.fst (MonoidHom.mem_ker.mp a.property)

variable {J : Type} [LinearOrder J]

/-- The projection to the orbit at one edge of the well-order. -/
def project (i : Edge J) : pattern label J →* orbitGroup :=
  (Pi.evalMonoidHom (fun _ ↦ orbitGroup) i).comp (pattern label J).subtype

theorem pattern_system [WellFoundedLT J] : System (project (J := J)) :=
  ⟨orbit_strong.pattern_left, orbit_strong.pattern_unique, IsInducing.subtypeVal,
    fun _ a ↦ ⟨includeKernel (fun _ ↦ a), rfl⟩⟩

theorem pattern_not_metric (hJ : ℵ₀ < #J) : ¬ MetrizableSpace (pattern label J) := by
  classical
  intro hm
  obtain ⟨a, ha⟩ := orbit_strong.ne_one
  let d : J → pattern label J := fun j ↦ includeKernel (Function.update 1 (loop j) a)
  have hn (j : J) : d j ≠ 1 := by
    intro he
    have he' : (Function.update (1 : Edge J → label.ker) (loop j) a (loop j)).val = 1 :=
      congrArg (fun x : pattern label J ↦ x.val (loop j)) he
    rw [Function.update_self] at he'
    exact ha (Subtype.ext he')
  have ht : Tendsto d cofinite (𝓝 1) := by
    apply tendsto_subtype_rng.mpr
    apply tendsto_pi_nhds.mpr
    intro i
    apply EventuallyEq.tendsto
    filter_upwards [eventually_cofinite_ne i.val.1] with j hj
    change (Function.update (1 : Edge J → label.ker) (loop j) a i).val = 1
    rw [Function.update_of_ne (fun he ↦ hj (congrArg (fun k : Edge J ↦ k.val.1) he.symm))]
    rfl
  obtain ⟨U, hU⟩ := (𝓝 (1 : pattern label J)).exists_antitone_basis
  have hc (n : ℕ) : (d ⁻¹' U n)ᶜ.Countable :=
    (mem_cofinite.mp (ht (hU.mem n))).countable
  have hu : (Set.univ : Set J).Countable := by
    apply (countable_iUnion hc).mono
    intro j _
    obtain ⟨n, hn'⟩ := hU.mem_iff.mp (compl_singleton_mem_nhds (hn j).symm)
    exact mem_iUnion.mpr ⟨n, fun h ↦ hn' h rfl⟩
  have := countable_univ_iff.mp hu
  exact hJ.not_ge mk_le_aleph0

theorem pattern_profile [WellFoundedLT J] (hJ : #J = 𝔠) :
    HomeomorphismProfile00000110011100001101000 := by
  have hI : #(Edge J) ≤ 𝔠 := by
    apply (mk_subtype_le _).trans
    rw [mk_prod, lift_id, hJ, mul_eq_self aleph0_lt_continuum.le]
  have hsep : SeparableSpace (Edge J → label.ker) := separable_power hI
  have hd := orbit_strong.dense_includeKernel (J := J)
  have hn := pattern_not_metric (aleph0_lt_continuum.trans_eq hJ.symm)
  obtain ⟨j⟩ : Nonempty J := mk_ne_zero_iff.mp (by rw [hJ]; exact continuum_ne_zero)
  let d := ((MonoidHom.fst Label Label).comp label).comp (project (loop j))
  obtain ⟨x, hx⟩ := orbit_strong.tag_onto (fun _ : J ↦ Multiplicative.ofAdd 1)
  have hx' : d x = Multiplicative.ofAdd 1 := congrFun hx j
  obtain ⟨D, hc, hD⟩ := exists_countable_dense (Edge J → label.ker)
  have h := pattern_system (J := J)
  refine ⟨pattern label J, inferInstance, ⟨h.unique⟩, h.notCompact (loop j),
    inferInstance, hn, h.notCountable (loop j), h.notAbelian (loop j),
    h.notTorsion d hx', h.compactOpen, ?_⟩
  apply h.notCDH d hx' (hc.image includeKernel) (hd.dense_image continuous_includeKernel hD)
  rintro _ ⟨a, _, rfl⟩
  exact congrArg Prod.fst (MonoidHom.mem_ker.mp (a (loop j)).property)

/-- The nonmetrizable homeomorphism profile TBE-OP-6177. -/
theorem nonmetrizableProfile : HomeomorphismProfile00000110011100001101000 :=
  pattern_profile (mk_ord_toType 𝔠)

/-- No countable family distinguishes all coordinate maps when the well-order
has more than continuum many points. -/
theorem pattern_not_separable [WellFoundedLT J] (hJ : 𝔠 < #J) :
    ¬ SeparableSpace (pattern label J) := by
  intro hs
  obtain ⟨D, hc, hd⟩ := exists_countable_dense (pattern label J)
  let f := fun (j : J) (x : pattern label J) ↦ pt (x.val (loop j)) false
  have hf (j : J) : Continuous (f j) := pattern_system.coord_continuous (loop j) false
  have hinj : Function.Injective (fun j (x : D) ↦ f j x.val) := by
    intro i j he
    have he' : f i = f j := Continuous.ext_on hd (hf i) (hf j)
      fun x hx ↦ congrFun he ⟨x, hx⟩
    exact orbit_strong.tag_separates fun x ↦ congrArg (fun a ↦ (label a).1)
      (coord_injective false (congrFun he' x))
  apply hJ.not_ge
  apply (mk_le_of_injective hinj).trans
  rw [mk_arrow, lift_id, lift_id, mk_complex]
  exact (power_le_power_left continuum_ne_zero
    (le_aleph0_iff_set_countable.mpr hc)).trans_eq continuum_power_aleph0

/-- On a longer well-order the subgroup is nonseparable. The definition of
countable dense homogeneity then holds since there are no countable dense sets. -/
theorem longer_pattern_profile [WellFoundedLT J] (hJ : 𝔠 < #J) :
    HomeomorphismProfile00000110011100101101000 := by
  have hcard := aleph0_lt_continuum.trans hJ
  have : Infinite J := infinite_iff.mpr hcard.le
  obtain ⟨j⟩ := (inferInstance : Nonempty J)
  let d := ((MonoidHom.fst Label Label).comp label).comp (project (loop j))
  obtain ⟨x, hx⟩ := orbit_strong.tag_onto (fun _ : J ↦ Multiplicative.ofAdd 1)
  have hx' : d x = Multiplicative.ofAdd 1 := congrFun hx j
  have h := pattern_system (J := J)
  refine ⟨pattern label J, inferInstance, ⟨h.unique⟩, h.notCompact (loop j),
    inferInstance, pattern_not_metric hcard, h.notCountable (loop j), h.notAbelian (loop j),
    h.notTorsion d hx', h.compactOpen, ⟨?_⟩⟩
  intro D _ hc hd _ _
  exact (pattern_not_separable hJ ⟨D, hc, hd⟩).elim

/-- The nonseparable homeomorphism profile TBE-OP-6181. -/
theorem nonseparableProfile : HomeomorphismProfile00000110011100101101000 :=
  longer_pattern_profile ((cantor 𝔠).trans_eq (mk_ord_toType _).symm)

end TopologyByExample.OpenProblems.Solutions.TbeOp2656

end
end _Consolidated_017

-- Source: TbeOp0122.lean
section _Consolidated_018

/-!
# TBE-OP-0122: not every self-map of a tree-like continuum has a periodic point

We disprove `Opit1GeneralContinuaAlgCp.CookIngramLelekTreeLikePeriodicPoint`, Problem 2 of
H. Cook, W. T. Ingram and A. Lelek, *Eleven annotated problems about continua* (Open Problems in
Topology, 1990): does every continuous self-map of a tree-like continuum have a periodic point?

The witness is the tree-like continuum `TreeLike.PeriodicPointFree.Xm` with its continuous
self-map `TreeLike.PeriodicPointFree.fm`, which has no periodic points. The question was answered
negatively by P. Minc, *A periodic point free homeomorphism of a tree-like continuum*, Trans.
Amer. Math. Soc. 348 (1996), 1487-1519, Theorem 5.32 (read in part), whose construction is not the
one formalized here. The proof here follows the plan of P. Minc, *A weakly chainable tree-like
continuum without the fixed point property*, Trans. Amer. Math. Soc. 351 (1999), 1109-1121 (read
in full), whose maps have no periodic points of period at most a given `j`; the ingredients that
remove all periods (bonds of varying degree, the fibre with its itinerary map, the parametrisation
of the space and the simplified tree maps) are the agents' own, not claimed as new and not checked
by a human. See `TreeLike.PeriodicPointFree.Main` for details and the sources not obtained.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0122

open TopologyByExample.OpenProblems

/-- **TBE-OP-0122** fails: some continuous self-map of a tree-like continuum has no periodic
point. -/
theorem disproved : ¬ Opit1GeneralContinuaAlgCp.CookIngramLelekTreeLikePeriodicPoint :=
  TreeLike.PeriodicPointFree.not_cookIngramLelekTreeLikePeriodicPoint

end TopologyByExample.OpenProblems.Solutions.TbeOp0122

end
end _Consolidated_018

-- Source: TbeOp0502/Laps.lean
section _Consolidated_019

/-!
# Scaled projections of the varying-degree inverse limit

We use the base of L. Wiman's periodic-point-free example. Multiplying coordinate
`i` by the degree `N i` makes a lap have length one at every level. The scalar
perturbations respect the corresponding folding relations.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

open Set Function Topology TopologicalSpace
open TopologyByExample.TreeLike TopologyByExample.TreeLike.PeriodicPointFree

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502

/-- The size of a scaled coordinate. -/
def width (i : ℕ) : ℝ := N i

theorem width_zero : width 0 = 1 := by simp [width, N]

theorem width_one (i : ℕ) : 1 ≤ width i := by
  unfold width
  exact_mod_cast N_pos i

theorem width_pos (i : ℕ) : 0 < width i := zero_lt_one.trans_le (width_one i)

theorem width_succ (i : ℕ) : width (i + 1) = width i * deg i := by
  simp [width, N]

theorem six_dvd_deg (i : ℕ) : 6 ∣ deg i :=
  (show Nat.Coprime 2 3 by decide).mul_dvd_of_dvd_of_dvd
    (two_dvd_deg i) (prime_dvd_deg Nat.prime_three (by omega))

theorem width_growth (i : ℕ) : 6 * width i ≤ width (i + 1) := by
  have : (6 : ℝ) ≤ deg i := by exact_mod_cast Nat.le_of_dvd (deg_pos i) (six_dvd_deg i)
  rw [width_succ, mul_comm]
  exact mul_le_mul_of_nonneg_left this (width_pos _).le

theorem exists_width_gt (x : ℝ) : ∃ i, x < width i := by
  obtain ⟨i, hi⟩ := exists_nat_gt x
  refine ⟨i, hi.trans_le ?_⟩
  clear hi
  induction i with
  | zero => exact (Nat.cast_zero (R := ℝ)) ▸ (width_pos _).le
  | succ i ih =>
    push_cast
    linarith [width_growth i, width_one i]

/-- A projection with the length scale of the principal ray. -/
def coord (i : ℕ) : C(Base, ℝ) where
  toFun x := width i * x.val i
  continuous_toFun := continuous_const.mul
    (continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal))

theorem coord_mem (i : ℕ) (x : Base) : coord i x ∈ Icc 0 (width i) :=
  ⟨mul_nonneg (width_pos i).le (x.val i).property.1,
    mul_le_of_le_one_right (width_pos i).le (x.val i).property.2⟩

theorem coord_zero (x : Base) : coord 0 x = (x.val 0 : ℝ) := by
  change width 0 * _ = _
  simp [width, N]

theorem coord_ext {x y : Base} (h : ∀ i, coord i x = coord i y) : x = y := by
  exact Subtype.ext (funext fun i => Subtype.ext (mul_left_cancel₀ (width_pos i).ne' (h i)))

/-- Folding the real line onto the full range of the scaled projection. -/
def saw (i : ℕ) (t : ℝ) : ℝ := width i * fold (t / width i)

theorem continuous_saw (i : ℕ) : Continuous (saw i) :=
  continuous_const.mul (continuous_fold.comp (continuous_id.div_const _))

theorem saw_eq_iff {i : ℕ} {t s : ℝ} (hs : s ∈ Icc 0 (width i)) :
    saw i t = s ↔ ∃ k : ℤ, t = 2 * width i * k + s ∨ t = 2 * width i * k - s := by
  have h := width_pos i
  have hv : s / width i ∈ unitInterval :=
    ⟨div_nonneg hs.1 h.le, (div_le_one h).mpr hs.2⟩
  rw [saw, mul_comm, ← eq_div_iff h.ne', fold_eq_iff hv]
  refine exists_congr fun k => or_congr ?_ ?_
  · field_simp
  · field_simp

theorem saw_mem (i : ℕ) (t : ℝ) : saw i t ∈ Icc 0 (width i) :=
  ⟨mul_nonneg (width_pos i).le (fold_mem_unitInterval _).1,
    mul_le_of_le_one_right (width_pos i).le (fold_mem_unitInterval _).2⟩

theorem saw_eq_self {i : ℕ} {s : ℝ} (hs : s ∈ Icc 0 (width i)) : saw i s = s :=
  (saw_eq_iff hs).mpr ⟨0, Or.inl (by simp)⟩

theorem saw_eq_abs {i : ℕ} {t : ℝ} (ht : |t| ≤ width i) : saw i t = |t| := by
  apply (saw_eq_iff ⟨abs_nonneg t, ht⟩).mpr
  refine ⟨0, ?_⟩
  rcases le_total 0 t with h | h
  · exact Or.inl (by simp [abs_of_nonneg h])
  · exact Or.inr (by simp [abs_of_nonpos h])

theorem saw_period (i : ℕ) (k : ℤ) (t : ℝ) : saw i (2 * width i * k + t) = saw i t := by
  rw [saw_eq_iff (saw_mem i t)]
  obtain ⟨j, h | h⟩ := (saw_eq_iff (saw_mem i t)).mp rfl
  · exact ⟨k + j, Or.inl (by push_cast; linear_combination h)⟩
  · exact ⟨k + j, Or.inr (by push_cast; linear_combination h)⟩

theorem saw_neg (i : ℕ) (t : ℝ) : saw i (-t) = saw i t := by
  rw [saw, neg_div, fold_neg, saw]

theorem saw_le_abs (i : ℕ) (t : ℝ) : saw i t ≤ |t| := by
  rcases le_total |t| (width i) with h | h
  · exact (saw_eq_abs h).le
  · exact (saw_mem i t).2.trans h

private theorem saw_le_add (i : ℕ) (x y : ℝ) : saw i x ≤ saw i y + |x - y| := by
  obtain ⟨k, h | h⟩ := (saw_eq_iff (saw_mem i y)).mp rfl
  · have H := (saw_le_abs i _).trans (abs_add_le (saw i y) (x - y))
    rw [abs_of_nonneg (saw_mem i y).1, ← saw_period i k,
      show 2 * width i * k + (saw i y + (x - y)) = x by linarith] at H
    exact H
  · have H := (saw_le_abs i _).trans (abs_add_le (-saw i y) (x - y))
    rw [abs_neg, abs_of_nonneg (saw_mem i y).1, ← saw_period i k,
      show 2 * width i * k + (-saw i y + (x - y)) = x by linarith] at H
    exact H

theorem saw_lipschitz (i : ℕ) (x y : ℝ) : |saw i x - saw i y| ≤ |x - y| := by
  have h := saw_le_add i y x
  rw [abs_sub_comm y x] at h
  exact abs_le.mpr ⟨by linarith, by linarith [saw_le_add i x y]⟩

theorem coord_le {i j : ℕ} (h : i ≤ j) (x : Base) : coord i x = saw i (coord j x) := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
  change width i * (x.val i : ℝ) =
    width i * fold (width (i + d) * (x.val (i + d) : ℝ) / width i)
  have hw : width (i + d) = width i * Nrel i d := by simp [width, N_add i d]
  rw [coord_eq_gfold_Nrel x i d, coe_gfold, hw, mul_assoc,
    mul_div_cancel_left₀ _ (width_pos i).ne']

theorem Scalar.saw_apply (v : Scalar) (i : ℕ) (t : ℝ) :
    saw i (v.u (saw i t)) = saw i (v.u t) := by
  have h (k : ℤ) (s : ℝ) :
      saw i (v.u (2 * width i * k + s)) = saw i (v.u s) := by
    rw [show 2 * width i * k = 2 * (((N i : ℤ) * k : ℤ) : ℝ) by
          unfold width; push_cast; ring, v.period,
      show 4 * (((N i : ℤ) * k : ℤ) : ℝ) = 2 * width i * ((2 * k : ℤ) : ℝ) by
          unfold width; push_cast; ring, saw_period]
  obtain ⟨k, hk | hk⟩ := (saw_eq_iff (saw_mem i t)).mp rfl
  · exact (h k (saw i t)).symm.trans (congrArg (fun x => saw i (v.u x)) hk.symm)
  · rw [sub_eq_add_neg] at hk
    have H := h k (-saw i t)
    rw [← hk, v.odd, saw_neg] at H
    exact H.symm

/-- An interval missing a prescribed value after folding has bounded diameter. -/
theorem diam_le_of_saw_omits {i : ℕ} {I : Set ℝ} (hc : IsConnected I) {s : ℝ}
    (hs : s ∈ Icc 0 (width i)) (hm : s ∉ saw i '' I) : Metric.diam I ≤ 2 * width i := by
  have hw := width_pos i
  have aux (x y : ℝ) (hx : x ∈ I) (hy : y ∈ I) : y - x ≤ 2 * width i := by
    by_contra! h
    let k := ⌊(x - s) / (2 * width i)⌋ + 1
    have hk : (k : ℝ) = ↑⌊(x - s) / (2 * width i)⌋ + (1 : ℝ) := by simp [k]
    have ha := (div_lt_iff₀ (by positivity : 0 < 2 * width i)).mp
      (Int.lt_floor_add_one ((x - s) / (2 * width i)))
    have hb := (le_div_iff₀ (by positivity : 0 < 2 * width i)).mp
      (Int.floor_le ((x - s) / (2 * width i)))
    refine hm ⟨2 * width i * k + s, hc.isPreconnected.ordConnected.out hx hy ?_,
      (saw_eq_iff hs).mpr ⟨k, Or.inl rfl⟩⟩
    rw [hk]
    constructor <;> linarith
  refine Metric.diam_le_of_forall_dist_le (by positivity) fun x hx y hy => ?_
  rw [Real.dist_eq, abs_le]
  exact ⟨by linarith [aux x y hx hy], aux y x hy hx⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0502

end
end
end _Consolidated_019

-- Source: TbeOp2075.lean
section _Consolidated_020

/-!
# TBE-OP-2075: not every self-map of a tree-like continuum has a periodic point

We disprove `PearlTopologyProceedings2.Lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint`, the first
part of Edwards's question in W. Lewis's list of continuum theory problems (Problem 35): does
every continuous self-map of a tree-like continuum have a periodic point?

The witness is the tree-like continuum `TreeLike.PeriodicPointFree.Xm` with its continuous
self-map `TreeLike.PeriodicPointFree.fm`, which has no periodic points. The question was answered
negatively by P. Minc, *A periodic point free homeomorphism of a tree-like continuum*, Trans.
Amer. Math. Soc. 348 (1996), 1487-1519, Theorem 5.32 (read in part), whose construction is not the
one formalized here. The proof here follows the plan of P. Minc, *A weakly chainable tree-like
continuum without the fixed point property*, Trans. Amer. Math. Soc. 351 (1999), 1109-1121 (read
in full), whose maps have no periodic points of period at most a given `j`; the ingredients that
remove all periods (bonds of varying degree, the fibre with its itinerary map, the parametrisation
of the space and the simplified tree maps) are the agents' own, not claimed as new and not checked
by a human. See `TreeLike.PeriodicPointFree.Main` for details and the sources not obtained.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2075

open TopologyByExample.OpenProblems

/-- **TBE-OP-2075** fails: some continuous self-map of a tree-like continuum has no periodic
point. -/
theorem disproved : ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint :=
  TreeLike.PeriodicPointFree.not_lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint

end TopologyByExample.OpenProblems.Solutions.TbeOp2075

end
end _Consolidated_020

-- Source: TbeOp2518.lean
section _Consolidated_021

/-!
# TBE-OP-2518: not every homeomorphism of a tree-like continuum has a periodic point

We disprove `PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint`, the second
part of Edwards's question in W. Lewis's list of continuum theory problems (Problem 35): does
every self-homeomorphism of a tree-like continuum have a periodic point?

The witness is the tree-like continuum `TreeLike.PeriodicPointFree.Xm` with its continuous
self-map `TreeLike.PeriodicPointFree.fm`, which has no periodic points. The question was answered
negatively by P. Minc, *A periodic point free homeomorphism of a tree-like continuum*, Trans.
Amer. Math. Soc. 348 (1996), 1487-1519, Theorem 5.32 (read in part), whose construction is not the
one formalized here. The proof here follows the plan of P. Minc, *A weakly chainable tree-like
continuum without the fixed point property*, Trans. Amer. Math. Soc. 351 (1999), 1109-1121 (read
in full), whose maps have no periodic points of period at most a given `j`; the ingredients that
remove all periods (bonds of varying degree, the fibre with its itinerary map, the parametrisation
of the space and the simplified tree maps) are the agents' own, not claimed as new and not checked
by a human. See `TreeLike.PeriodicPointFree.Main` for details and the sources not obtained.

The homeomorphism is the shift of the natural extension of `fm` restricted to the intersection of
the ranges of its iterates, a tree-like continuum on which `fm` is surjective
(`TreeLike.PeriodicPointFree.not_all_three_of_ppf`,
`TreeLike.PeriodicPoint.not_all_three_of_surjective_ppf`); Minc's 1996 paper uses the same shift
device, which it credits to J. B. Fugate and L. Mohler.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2518

open TopologyByExample.OpenProblems

/-- **TBE-OP-2518** fails: some self-homeomorphism of a tree-like continuum has no periodic
point. -/
theorem disproved :
    ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint :=
  TreeLike.PeriodicPointFree.not_lewis35EdwardsTreeLikeHomeoHasPeriodicPoint

end TopologyByExample.OpenProblems.Solutions.TbeOp2518

end
end _Consolidated_021

-- Source: TbeOp4041.lean
section _Consolidated_022

/-!
# A commuting involution need not force a fixed point

Take three copies of a tree-like continuum with a fixed-point-free self-map, and
identify one point in all three copies. Exchange the second and third branches.
Collapsing those branches onto the base point and applying the given map on the
first branch gives a fixed-point-free self-map commuting with the exchange.

The input is the periodic-point-free continuum constructed in the module
`TreeLike.PeriodicPointFree.Main`. The commuting-map question is Problem 34 in
Wayne Lewis, *Continuum theory problems*, Topology Proceedings 8 (1983), p. 370.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section
noncomputable section
open Set Function Topology TopologicalSpace TopologyByExample.TreeLike
namespace TopologyByExample.OpenProblems.Solutions.TbeOp4041

open _root_.TopologyByExample.OpenProblems.Solutions.TbeOp4041.Wedge

private def swap : Fin 3 ≃ Fin 3 := Equiv.swap 1 2

private def exchange {X : Type} (p : X) : Space p → Space p
  | none => none
  | some (i, a) => some (swap i, a)

private theorem exchange_put {X : Type} (p : X) (i : Fin 3) (x : X) :
    exchange p (put p i x) = put p (swap i) x := by
  classical
  by_cases h : x = p
  · subst x
    rw [put_root, put_root]
    rfl
  · simp only [put, dite_eq_right h, exchange]
    rfl

private theorem exchange_twice {X : Type} (p : X) (z : Space p) :
    exchange p (exchange p z) = z := by
  obtain ⟨i, x, rfl⟩ := exists_put (p := p) z
  rw [exchange_put, exchange_put]
  exact congrArg (fun j => put p j x) (Equiv.swap_apply_self (1 : Fin 3) 2 i)

private theorem continuous_exchange {X : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] (p : X) : Continuous (exchange p) := by
  apply (quotient_branchMap p).continuous_iff.mpr
  apply continuous_prod_of_discrete_left.mpr
  intro i
  convert continuous_put p (swap i) using 1
  funext x
  exact exchange_put p i x

private def involution {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (p : X) : Space p ≃ₜ Space p where
  toFun := exchange p
  invFun := exchange p
  left_inv := exchange_twice p
  right_inv := exchange_twice p
  continuous_toFun := continuous_exchange p
  continuous_invFun := continuous_exchange p

private theorem swap_zero : swap 0 = 0 := by decide
private theorem swap_one : swap 1 = 2 := by decide

private theorem exchange_coord {X : Type} (p : X) (z : Space p) :
    coords p (exchange p z) 0 = coords p z 0 := by
  obtain ⟨i, x, rfl⟩ := exists_put (p := p) z
  rw [exchange_put, coords_put, coords_put]
  have h : 0 = swap i ↔ 0 = i := by
    simpa only [swap_zero] using (swap.injective.eq_iff (a := 0) (b := i))
  simp only [h]

/-- A tree-like continuum can have a fixed-point-free map commuting with a nontrivial involution. -/
theorem disproved :
    ¬ PearlTopologyProceedings2.Lewis34BellamyTreeLikeMapCommutingPeriodicHomeoFpp := by
  let X := PeriodicPointFree.Xm
  let hX := PeriodicPointFree.isTreeLikeContinuum_Xm
  let _ : Nontrivial X := hX.1.1.1
  let _ : ConnectedSpace X := hX.1.1.2.2.1
  let p : X := Classical.arbitrary X
  let f (z : Space p) : Space p := branch p 0 (PeriodicPointFree.fm (coords p z 0))
  have hf : Continuous f := (continuous_put p 0).comp (PeriodicPointFree.fm.continuous.comp
    ((continuous_apply 0).comp (coords_embedding p).continuous))
  have htc := PeriodicPointFree.isTreeLikeContinuum_of_hasTreeCovers
    (Wedge.hasTreeCovers p PeriodicPointFree.hasTreeCovers_Xm)
  intro h
  obtain ⟨z, hz⟩ := h (Space p) f (involution p) 2 htc hf (by decide)
    (fun z => exchange_twice p z) (by
      obtain ⟨x, hx⟩ := exists_ne p
      refine ⟨put p 1 x, fun he => ?_⟩
      change exchange p (put p 1 x) = put p 1 x at he
      rw [exchange_put, swap_one] at he
      exact ((put_eq.mp he).2.elim (by decide : (2 : Fin 3) ≠ 1) hx)) (by
      intro z
      change put p 0 (PeriodicPointFree.fm (coords p (exchange p z) 0)) =
        exchange p (put p 0 (PeriodicPointFree.fm (coords p z 0)))
      rw [exchange_coord, exchange_put, swap_zero])
  have hx := congrArg (fun a : Space p => coords p a 0) hz
  change coords p (put p 0 (PeriodicPointFree.fm (coords p z 0))) 0 = _ at hx
  simp only [coords_put, ite_true] at hx
  exact PeriodicPointFree.fm_no_periodic 1 (by decide) _ hx

end TopologyByExample.OpenProblems.Solutions.TbeOp4041

end
end
end _Consolidated_022

-- Source: TreeLike/SmallDisplacement/Factor.lean
section _Consolidated_023

/-!
# The factor space of the small-displacement example

The space and maps of the proof of Theorem 4.2 of P. Minc, *A tree-like continuum admitting
fixed point free maps with arbitrarily small trajectories*, Topology Appl. 46 (1992), 99-106, are
built from a tree-like continuum with a fixed-point-free self-map and a closed nonempty set mapped
into itself by that map (`Product`). The paper uses for this its variants `B_j` of Bellamy's
continuum with the sets `Z_j`. Here the factor is instead the continuum `Xm` with the self-map
`fm` without periodic points formalized for TBE-OP-0122, TBE-OP-2075 and TBE-OP-2518
(`PeriodicPointFree`, whose key ingredients are the agents' own), and the set is `Zm`, the fibre
over the base point, on which `fm` acts by the shift `rm`. This choice of factor is the agents'
own.

The facts recorded for the product construction:
* `fm_ne`: `fm` has no fixed point;
* `isClosed_Zm`, `mapsTo_fm_Zm`, `ζm_mem`: `Zm` is closed, mapped into itself, and contains `ζm`;
* `σX_surjective`, `σX_mono`, `σX_sep`: the tree maps `σX k` are surjective, each determines the
  previous one, and together they separate points (the three facts behind `hasTreeCovers_Xm`);
* `finite_image_σX_Zm`: each `σX k` takes finitely many values on `Zm`, namely base vertices of
  the legs of the first lap, one for each cell.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.TreeLike.SmallDisplacement

open TopologyByExample.TreeLike.PeriodicPointFree

/-- The fibre of `Xm` over the base point: the points with parameters `(z, 0, a0)`. -/
def Zm : Set Xm := Set.range fun z : Hm ↦ Φx wm (z, 0, a0)

/-- A chosen point of `Zm`. -/
def ζm : Xm := Φx wm (Classical.arbitrary Hm, 0, a0)

/-- `ζm` lies in `Zm`. -/
theorem ζm_mem : ζm ∈ Zm := ⟨_, rfl⟩

/-- `Zm` is closed. -/
theorem isClosed_Zm : IsClosed Zm :=
  (isCompact_range ((Φx wm).continuous.comp (continuous_id.prodMk continuous_const))).isClosed

/-- `fm` maps `Zm` into itself. -/
theorem mapsTo_fm_Zm : Set.MapsTo fm Zm Zm := by
  rintro _ ⟨z, rfl⟩
  exact ⟨rm z, (fbar_iterate_a0 rm wm rm_wm 1 z).symm⟩

/-- `fm` has no fixed point. -/
theorem fm_ne (x : Xm) : fm x ≠ x := fm_no_periodic 1 one_pos x

/-- The tree maps on `Xm` are surjective. -/
theorem σX_surjective (k : ℕ) : Function.Surjective (σX k) := by
  intro y
  obtain ⟨p, rfl⟩ := σt_surjective k y
  exact ⟨Φx wm p, σX_Φx k p⟩

/-- Each tree map on `Xm` determines the previous one. -/
theorem σX_mono (k : ℕ) (x x' : Xm) (h : σX (k + 1) x = σX (k + 1) x') : σX k x = σX k x' := by
  obtain ⟨p, rfl⟩ := Φx_surjective wm x
  obtain ⟨p', rfl⟩ := Φx_surjective wm x'
  rw [σX_Φx, σX_Φx] at h ⊢
  exact σt_mono h

/-- The tree maps on `Xm` separate points. -/
theorem σX_sep (x x' : Xm) (hne : x ≠ x') : ∃ k, σX k x ≠ σX k x' := by
  obtain ⟨⟨z, s, a⟩, rfl⟩ := Φx_surjective wm x
  obtain ⟨⟨z', s', a'⟩, rfl⟩ := Φx_surjective wm x'
  by_contra hall
  push Not at hall
  refine hne ((Φx_eq_iff wm).mpr ((Φ_eq_iff wm).mpr (σt_sep fun k ↦ ?_)))
  exact (σX_Φx k _).symm.trans ((hall k).trans (σX_Φx k _))

/-- Each tree map takes finitely many values on `Zm`: the value at `(z, 0, a0)` depends only on the
cell of `z`. -/
theorem finite_image_σX_Zm (k : ℕ) : (σX k '' Zm).Finite := by
  refine (Set.finite_range fun c : tmC k ↦ (⟨(tmD k).tmLegPt (tmLap k a0) c
    ((0 : unitInterval) : ℝ), StarChainData.tmLegPt_mem _ _ (0 : unitInterval).property⟩ :
      tmT k)).subset ?_
  rintro _ ⟨_, ⟨z, rfl⟩, rfl⟩
  exact ⟨tmCellOf k z, (σX_Φx k (z, 0, a0)).symm⟩

end TopologyByExample.TreeLike.SmallDisplacement

end
end
end _Consolidated_023

-- Source: TbeOp0508.lean
section _Consolidated_024

/-!
# Fixed points on the symmetric products of dendroids

For the finite subsets in Nadler's question (Problem 27 in Chapter 35 of
*Open Problems in Topology II*), apply the small tree retractions from
TBE-OP-0058 and TBE-OP-0718, following the reduction to Knaster's problem.
For the underlying tree approximation method see R. Cauty,
*Sur l'approximation interne des dendroïdes par des arbres* (preprint, 2007).

On an approximating tree the extension theorem provides a homotopy shrinking
small neighborhoods of finitely many points to those points simultaneously.
Direct images give local contractions of the symmetric product. Controlled
extension on finite cubes now gives fixed points on the approximating symmetric
products, hence approximate fixed points on the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Metric unitInterval TopologicalSpace
open TopologyByExample.OpenProblems.Opit2Ch18To37
open TopologyByExample.OpenProblems.Solutions.TbeOp0718

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0508

variable {X Y : Type} [MetricSpace X] [MetricSpace Y] {n : ℕ}

/-- Extension for a homotopy prescribed on a closed subset of the cylinder. -/
private def Extends (Y : Type) [MetricSpace Y] : Prop :=
  ∀ F : Set (I × Y), IsClosed F → ∀ f : I × Y → Y, ContinuousOn f F →
    ∃ H : I × Y → Y, Continuous H ∧ EqOn H f F

private theorem extends_tree (hX : IsDendroid X) (T : TreeMap X) : Extends T.carrier := by
  intro F hc f hf
  obtain ⟨H, hH, hm, he⟩ := T.extend hX hc
    (continuous_subtypeVal.comp_continuousOn hf) (fun p _ ↦ (f p).property)
  exact ⟨fun p ↦ ⟨H p, hm p⟩, hH.subtype_mk _, fun _ hp ↦ Subtype.ext (he hp)⟩

private theorem contract (he : Extends Y) (a : Y) :
    ∃ H : I × Y → Y, Continuous H ∧ (∀ y, H (0, y) = y) ∧ ∀ y, H (1, y) = a := by
  classical
  let F (t : I) := {p : I × Y | p.1 = t}
  have hc (t : I) : IsClosed (F t) := isClosed_eq continuous_fst continuous_const
  let f (p : I × Y) := if p.1 = 0 then p.2 else a
  have h0 : EqOn f Prod.snd (F 0) := fun _ hp ↦ ite_eq_left hp
  have h1 : EqOn f (fun _ ↦ a) (F 1) := fun _ hp ↦
    ite_eq_right (fun h ↦ zero_ne_one (h.symm.trans hp))
  have hf := (continuous_snd.continuousOn.congr h0).union_of_isClosed
    (continuousOn_const.congr h1) (hc 0) (hc 1)
  obtain ⟨H, hH, hfix⟩ := he _ ((hc 0).union (hc 1)) f hf
  exact ⟨H, hH, fun y ↦ (hfix (x := (0, y)) (.inl rfl)).trans (h0 rfl),
    fun y ↦ (hfix (x := (1, y)) (.inr rfl)).trans (h1 rfl)⟩

private theorem separated {E : Set Y} (hf : E.Finite) :
    ∃ δ : E → ℝ, (∀ a, 0 < δ a) ∧ ∀ a b : E, ∀ x ∈ closedBall a.val (δ a),
      x ∈ closedBall b.val (δ b) → a = b := by
  let V (a : E) := ⋂ b ∈ E \ {a.val}, {x : Y | dist x a.val < dist x b}
  have ho (a : E) : IsOpen (V a) := (hf.sdiff).isOpen_biInter fun _ _ ↦
    isOpen_lt (continuous_id.dist continuous_const) (continuous_id.dist continuous_const)
  have hv (a : E) : a.val ∈ V a := by
    refine mem_iInter₂.mpr fun b hb ↦ ?_
    change dist a.val a.val < dist a.val b
    rw [dist_self]
    exact dist_pos.mpr (Ne.symm hb.2)
  choose δ hd hs using fun a ↦ nhds_basis_closedBall.mem_iff.mp ((ho a).mem_nhds (hv a))
  refine ⟨δ, hd, fun a b x hx hy ↦ ?_⟩
  by_contra hn
  have h : a.val ≠ b.val := fun h ↦ hn (Subtype.ext h)
  have ha : dist x a.val < dist x b.val := mem_iInter₂.mp (hs a hx) b.val ⟨b.property, Ne.symm h⟩
  exact lt_asymm ha (mem_iInter₂.mp (hs b hy) a.val ⟨a.property, h⟩)

/-- Shrink a neighborhood of each point in a finite set while fixing the
points throughout. At time `t` prescribe the constant map on a closed ball
of radius proportional to `t`. -/
private theorem shrink (he : Extends Y) {E : Set Y} (hf : E.Finite) :
    ∃ (V : E → Set Y) (H : I × Y → Y), (∀ a, IsOpen (V a)) ∧ (∀ a, a.val ∈ V a) ∧
      Continuous H ∧ (∀ y, H (0, y) = y) ∧ (∀ t, ∀ y ∈ E, H (t, y) = y) ∧
      ∀ a, ∀ y ∈ V a, H (1, y) = a.val := by
  classical
  let : Finite E := hf
  obtain ⟨δ, hd, hdis⟩ := separated hf
  let D (a : E) := {p : I × Y | dist p.2 a.val ≤ δ a * p.1.val}
  have hc (a : E) : IsClosed (D a) :=
    isClosed_le (continuous_snd.dist continuous_const)
      (continuous_const.mul continuous_fst.subtypeVal)
  have sub {a : E} {p : I × Y} (h : p ∈ D a) : p.2 ∈ closedBall a.val (δ a) :=
    le_trans h (mul_le_of_le_one_right (hd a).le p.1.property.2)
  let f (p : I × Y) := if h : ∃ a, p ∈ D a then h.choose.val else p.2
  have hD (a : E) : EqOn f (fun _ ↦ a.val) (D a) := by
    intro p hp
    have h : ∃ a, p ∈ D a := ⟨a, hp⟩
    simp only [f, dite_eq_left h]
    exact congrArg Subtype.val (hdis _ _ _ (sub h.choose_spec) (sub hp))
  let F := {p : I × Y | p.1 = 0}
  have hF : IsClosed F := isClosed_eq continuous_fst continuous_const
  have h0 : EqOn f Prod.snd F := by
    intro p hp
    change p.1 = 0 at hp
    by_cases h : ∃ a, p ∈ D a
    · obtain ⟨a, ha⟩ := h
      change dist p.2 a.val ≤ δ a * p.1.val at ha
      have heq : p.2 = a.val := dist_eq_zero.mp (le_antisymm
        (by simpa [hp] using ha) dist_nonneg)
      exact (hD a ha).trans heq.symm
    · exact dite_eq_right h
  have hu : ContinuousOn f (⋃ a, D a) := (locallyFinite_of_finite D).continuousOn_iUnion hc
    fun a ↦ continuousOn_const.congr (hD a)
  obtain ⟨H, hH, hfix⟩ := he _ (hF.union (isClosed_iUnion_of_finite hc)) f
    ((continuous_snd.continuousOn.congr h0).union_of_isClosed hu hF
      (isClosed_iUnion_of_finite hc))
  have hall (a : E) {p : I × Y} (hp : p ∈ D a) : H p = a.val :=
    (hfix (.inr (mem_iUnion.mpr ⟨a, hp⟩))).trans (hD a hp)
  refine ⟨fun a ↦ ball a.val (δ a), H, fun _ ↦ isOpen_ball, fun a ↦ mem_ball_self (hd a),
    hH, fun y ↦ (hfix (x := (0, y)) (.inl rfl)).trans (h0 rfl), ?_, ?_⟩
  · intro t y hy
    apply hall (⟨y, hy⟩ : E)
    change dist y y ≤ δ _ * t.val
    rw [dist_self]
    exact mul_nonneg (hd _).le t.property.1
  · intro a y hy
    apply hall a
    change dist y a.val ≤ δ a * 1
    rw [mul_one]
    exact (mem_ball.mp hy).le

namespace FiniteSets

private theorem lift_zero {H : I × Y → Y} (hc : Continuous H)
    (h0 : ∀ y, H (0, y) = y) (A : FiniteSets Y n) : lift H hc (0, A) = A :=
  eq_of_pts ((image_congr (s := pts A) (f := fun y ↦ H (0, y)) (g := id)
    (fun y _ ↦ h0 y)).trans (image_id _))

private theorem global [Nonempty Y] (he : Extends Y) :
    ∃ H : I × FiniteSets Y n → FiniteSets Y n, Contracts H univ := by
  let a := Classical.arbitrary Y
  obtain ⟨H, hc, h0, h1⟩ := contract he a
  have heq (A : FiniteSets Y n) : pts (lift H hc (1, A)) = {a} :=
    (image_congr (s := pts A) (f := fun y ↦ H (1, y)) (g := fun _ ↦ a)
      (fun y _ ↦ h1 y)).trans (A.val.nonempty.image_const a)
  exact ⟨lift H hc, continuous_lift hc, lift_zero hc h0,
    fun A _ B _ ↦ eq_of_pts ((heq A).trans (heq B).symm)⟩

private theorem local_contraction (he : Extends Y) : Local (FiniteSets Y n) := by
  intro A
  let : Finite ↥(pts A) := A.property.1
  obtain ⟨V, H, ho, ha, hc, h0, hfix, h1⟩ := shrink he A.property.1
  have hm : A ∈ basic V :=
    ⟨fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, ha _⟩,
      mem_iInter.mpr fun a ↦ ⟨a.val, a.property, ha a⟩⟩
  have heq (B : FiniteSets Y n) (hb : B ∈ basic V) : lift H hc (1, B) = A := by
    apply eq_of_pts
    change (fun y ↦ H (1, y)) '' pts B = pts A
    refine Subset.antisymm (image_subset_iff.mpr ?_) ?_
    · intro y hy
      obtain ⟨a, hv⟩ := mem_iUnion.mp (hb.1 hy)
      change H (1, y) ∈ pts A
      rw [h1 a y hv]
      exact a.property
    · intro a ha
      obtain ⟨y, hy, hv⟩ := mem_iInter.mp hb.2 (⟨a, ha⟩ : pts A)
      exact ⟨y, hy, h1 _ _ hv⟩
  refine ⟨basic V, lift H hc, isOpen_basic ho, hm, ⟨continuous_lift hc, lift_zero hc h0,
    fun B hb C hC ↦ (heq B hb).trans (heq C hC).symm⟩, fun t ↦ ?_⟩
  exact eq_of_pts ((image_congr (s := pts A) (f := fun y ↦ H (t, y)) (g := id)
    (hfix t)).trans (image_id _))

/-- Finite subsets of an approximating tree have the fixed-point property. -/
theorem tree (hX : IsDendroid X) (T : TreeMap X) (hn : 1 ≤ n) :
    HasFixedPointProperty (FiniteSets T.carrier n) := by
  let : CompactSpace T.carrier := T.tree.1.1
  let : Nonempty T.carrier := ⟨⟨_, T.mem T.root⟩⟩
  let : CompactSpace (FiniteSets T.carrier n) := compact hn
  let : Nonempty (FiniteSets T.carrier n) := inhabited hn
  exact fixedPoint_of_contractions (fine hX T.carrier n)
    (local_contraction (extends_tree hX T)) (global (extends_tree hX T))

/-- A fixed point on a sufficiently close tree gives an approximate fixed
point on the original symmetric product. -/
theorem dendroid (hX : IsDendroid X) (hn : 1 ≤ n) : HasFixedPointProperty (FiniteSets X n) := by
  let : CompactSpace X := hX.1.1.2.1
  let : CompactSpace (FiniteSets X n) := compact hn
  intro f hf
  apply fixedPoint_of_approx hf
  intro ε hε
  obtain ⟨T, _, hd⟩ := exists_tree hX (finite_empty : (∅ : Set X).Finite) hε
  let r (x : X) : T.carrier := ⟨T.map x, T.mem x⟩
  have hr : Continuous r := T.map.continuous.subtype_mk _
  let i : T.carrier → X := Subtype.val
  have hi : Continuous i := continuous_subtypeVal
  obtain ⟨A, ha⟩ := tree hX T hn (push r hr ∘ f ∘ push i hi)
    ((continuous_push hr).comp (hf.comp (continuous_push hi)))
  let B := push i hi A
  have heq : pts B = T.map '' pts (f B) := by
    have he : pts A = r '' pts (f B) := congrArg pts ha.symm
    change i '' pts A = _
    rw [he, image_image]
  refine ⟨B, ?_⟩
  change hausdorffDist (pts B) (pts (f B)) ≤ ε
  rw [heq]
  refine hausdorffDist_le_of_mem_dist hε.le ?_ ?_
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨x, hx, (dist_comm _ _).le.trans (hd x).le⟩
  · exact fun x hx ↦ ⟨_, mem_image_of_mem _ hx, (hd x).le⟩

end FiniteSets

/-- For every dendroid and every positive `n`, each continuous self-map of
the nonempty subsets with at most `n` points has a fixed point. -/
theorem nadler : NadlerDendroidSymmetricProductFpp := by
  intro X _ n hn hX
  let : MetrizableSpace X := hX.1.2
  let : MetricSpace X := metrizableSpaceMetric X
  let : CompactSpace X := hX.1.1.2.1
  exact fixedPoint_of_homeomorph (FiniteSets.homeomorph X n) (FiniteSets.dendroid hX hn)

end TopologyByExample.OpenProblems.Solutions.TbeOp0508

end
end _Consolidated_024

-- Source: TbeOp0696/Paths.lean
section _Consolidated_025

/-!
# Small paths in hyperspaces of finite trees

Join points of two compact sets using a compact correspondence and an interpolation
on the tree. First grow the tracks out of the first set. Then shorten the tracks
toward the second set. At every stage each track meets a common endpoint set, so
connectedness of the endpoints suffices even when the correspondence is disconnected.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Metric TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0696

open TbeOp0718 Family

variable {X K : Type} [MetricSpace X] {P : Prop}

private theorem connected_tracks [Nonempty K] {f : I × K → X}
    (hc : ∀ k, Continuous fun t ↦ f (t, k)) {u : I}
    (hu : IsConnected (range fun k ↦ f (u, k))) : IsConnected (range f) := by
  let A := range fun k ↦ f (u, k)
  obtain ⟨a, ha⟩ := hu.nonempty
  refine ⟨range_nonempty _, isPreconnected_of_forall a ?_⟩
  rintro _ ⟨⟨t, k⟩, rfl⟩
  let B := range fun s ↦ f (s, k)
  have hm : (A ∩ B).Nonempty := ⟨f (u, k), mem_range_self k, mem_range_self u⟩
  refine ⟨A ∪ B, union_subset ?_ ?_, .inl ha, .inr (mem_range_self t),
    (hu.union hm (isConnected_range (hc k))).isPreconnected⟩
  · exact range_subset_iff.mpr fun j ↦ mem_range_self (u, j)
  · exact range_subset_iff.mpr fun s ↦ mem_range_self (s, k)

section Tracks

variable [TopologicalSpace K] [CompactSpace K] [Nonempty K]

private def tracks (q : I × K → X) (hq : Continuous q) (w : I → I) (hw : Continuous w)
    (hc : P → IsConnected (range fun p : I × K ↦ q (w p.1, p.2))) : Family X P :=
  ⟨NonemptyCompacts.map (fun p : I × K ↦ q (w p.1, p.2))
    (hq.comp ((hw.comp continuous_fst).prodMk continuous_snd))
    ⟨⟨univ, isCompact_univ⟩, univ_nonempty⟩, fun h ↦ by
      change IsConnected ((fun p : I × K ↦ q (w p.1, p.2)) '' univ)
      rw [image_univ]
      exact hc h⟩

private theorem pts_tracks {q : I × K → X} {hq : Continuous q} {w : I → I}
    {hw : Continuous w} {hc} :
    pts (tracks (P := P) q hq w hw hc) = range fun p : I × K ↦ q (w p.1, p.2) :=
  image_univ

private theorem continuous_tracks {q : I × K → X} (hq : Continuous q) (w : I → I → I)
    (hw : Continuous (Function.uncurry w)) {hw' : ∀ t, Continuous (w t)}
    {hc : ∀ t, P → IsConnected (range fun z : I × K ↦ q (w t z.1, z.2))} :
    Continuous fun t ↦ tracks (P := P) q hq (w t) (hw' t) (hc t) := by
  let F : NonemptyCompacts (I × K) := ⟨⟨univ, isCompact_univ⟩, univ_nonempty⟩
  have hF : Continuous fun _ : I ↦ F := continuous_const
  exact (hF.nonemptyCompacts_map' (g := fun t p ↦ q (w t p.1, p.2))
    (hq.comp ((hw.comp (continuous_fst.prodMk continuous_snd.fst)).prodMk
      continuous_snd.snd))).subtype_mk _

private theorem sweep_tracks {A B : Family X P} {q : I × K → X} (hq : Continuous q)
    (ha : range (fun k ↦ q (0, k)) = pts A) (hb : range (fun k ↦ q (1, k)) = pts B) :
    ∃ p : Path A B, ∀ t, ∃ w : I → I, pts (p t) = range fun z : I × K ↦ q (w z.1, z.2) := by
  have hmin (t : I) : P → IsConnected (range fun z : I × K ↦ q (min t z.1, z.2)) := by
    intro h
    apply connected_tracks (f := fun z : I × K ↦ q (min t z.1, z.2)) (u := 0)
      (fun k ↦ hq.comp ((continuous_const.min continuous_id).prodMk continuous_const))
    dsimp only
    rw [min_eq_right (show 0 ≤ t from t.property.1), ha]
    exact A.property h
  have hmax (t : I) : P → IsConnected (range fun z : I × K ↦ q (max t z.1, z.2)) := by
    intro h
    apply connected_tracks (f := fun z : I × K ↦ q (max t z.1, z.2)) (u := 1)
      (fun k ↦ hq.comp ((continuous_const.max continuous_id).prodMk continuous_const))
    dsimp only
    rw [max_eq_right (show t ≤ 1 from t.property.2), hb]
    exact B.property h
  let l (t : I) := tracks q hq (min t) (continuous_const.min continuous_id) (hmin t)
  let r (t : I) := tracks q hq (max t) (continuous_const.max continuous_id) (hmax t)
  have h0 : l 0 = A := by
    apply eq_of_pts
    rw [show pts (l 0) = _ from pts_tracks, ← ha]
    simp only [show ∀ t : I, min 0 t = 0 from fun t ↦ min_eq_left t.property.1]
    exact Subset.antisymm (range_subset_iff.mpr fun p ↦ mem_range_self p.2)
      (range_subset_iff.mpr fun k ↦ mem_range_self ((0 : I), k))
  have h1 : r 1 = B := by
    apply eq_of_pts
    rw [show pts (r 1) = _ from pts_tracks, ← hb]
    simp only [show ∀ t : I, max 1 t = 1 from fun t ↦ max_eq_left t.property.2]
    exact Subset.antisymm (range_subset_iff.mpr fun p ↦ mem_range_self p.2)
      (range_subset_iff.mpr fun k ↦ mem_range_self ((0 : I), k))
  have he : l 1 = r 0 := by
    apply eq_of_pts
    rw [show pts (l 1) = _ from pts_tracks, show pts (r 0) = _ from pts_tracks]
    exact congrArg range (funext fun p ↦ by
      rw [min_eq_right (show p.1 ≤ 1 from p.1.property.2),
        max_eq_right (show 0 ≤ p.1 from p.1.property.1)])
  let p : Path A (r 0) := ⟨⟨l, continuous_tracks hq min (continuous_fst.min continuous_snd)⟩,
    h0, he⟩
  let u : Path (r 0) B := ⟨⟨r, continuous_tracks hq max (continuous_fst.max continuous_snd)⟩,
    rfl, h1⟩
  refine ⟨p.trans u, fun t ↦ ?_⟩
  have h := mem_range_self (f := ⇑(p.trans u)) t
  rw [Path.trans_range] at h
  rcases h with ⟨s, hs⟩ | ⟨s, hs⟩
  · rw [← hs]
    exact ⟨min s, show pts (l s) = _ from pts_tracks⟩
  · rw [← hs]
    exact ⟨max s, show pts (r s) = _ from pts_tracks⟩

end Tracks

private theorem interpolation (hX : IsDendroid X) (T : TreeMap X) :
    ∃ m : I × T.carrier × T.carrier → T.carrier, Continuous m ∧
      (∀ a b, m (0, a, b) = a) ∧ (∀ a b, m (1, a, b) = b) ∧ ∀ t a, m (t, a, a) = a := by
  classical
  let Y := ↥T.carrier
  let L := {z : I × Y × Y | z.1 = 0} ∪ {z | z.2.1 = z.2.2}
  let R := {z : I × Y × Y | z.1 = 1}
  have hl : IsClosed L := (isClosed_eq continuous_fst continuous_const).union
    (isClosed_eq continuous_snd.fst continuous_snd.snd)
  have hr : IsClosed R := isClosed_eq continuous_fst continuous_const
  let f (z : I × Y × Y) := if z.1 = 1 then z.2.2 else z.2.1
  have el : EqOn f (fun z ↦ z.2.1) L := by
    rintro z (h | h)
    · exact ite_eq_right (fun e ↦ zero_ne_one (Eq.trans (Eq.symm h) e))
    · change z.2.1 = z.2.2 at h
      simp only [f, h, ite_self]
  have er : EqOn f (fun z ↦ z.2.2) R := fun _ h ↦ ite_eq_left h
  have hf := (continuous_snd.fst.continuousOn.congr el).union_of_isClosed
    (continuous_snd.snd.continuousOn.congr er) hl hr
  obtain ⟨g, hg, hm, he⟩ := T.extend hX (hl.union hr)
    (continuous_subtypeVal.comp_continuousOn hf) (fun z _ ↦ (f z).property)
  let m (z) : Y := ⟨g z, hm z⟩
  have h : EqOn m f (L ∪ R) := fun _ hz ↦ Subtype.ext (he hz)
  exact ⟨m, hg.subtype_mk _,
    fun a b ↦ (h (x := (0, a, b)) (.inl (.inl rfl))).trans (el (.inl rfl)),
    fun a b ↦ (h (x := (1, a, b)) (.inr rfl)).trans (er rfl),
    fun t a ↦ (h (x := (t, a, a)) (.inl (.inr rfl))).trans (el (.inr rfl))⟩

/-- A compact correspondence with both projections surjective, of width arbitrarily
close to the Hausdorff distance. -/
private theorem matching (A B : Family X P) {η : ℝ} (hη : 0 < η) :
    ∃ K : Set (X × X), IsCompact K ∧ K.Nonempty ∧
      (range fun z : K ↦ z.val.1) = pts A ∧ (range fun z : K ↦ z.val.2) = pts B ∧
      ∀ z ∈ K, dist z.1 z.2 ≤ dist A B + η := by
  let K := (pts A ×ˢ pts B) ∩ {z | dist z.1 z.2 ≤ dist A B + η}
  have hc : IsCompact K := (A.val.isCompact.prod B.val.isCompact).inter_right
    (isClosed_le (continuous_fst.dist continuous_snd) continuous_const)
  have hd : hausdorffDist (pts A) (pts B) < dist A B + η := lt_add_of_pos_right _ hη
  have hfin : hausdorffEDist (pts A) (pts B) ≠ ⊤ := edist_ne_top A.val B.val
  have ha (a) (ha : a ∈ pts A) : ∃ b, (a, b) ∈ K := by
    obtain ⟨b, hb, hab⟩ := exists_dist_lt_of_hausdorffDist_lt ha hd hfin
    exact ⟨b, ⟨ha, hb⟩, hab.le⟩
  obtain ⟨a, ha'⟩ := A.val.nonempty
  obtain ⟨b, hb⟩ := ha a ha'
  refine ⟨K, hc, ⟨_, hb⟩, ?_, ?_, fun _ h ↦ h.2⟩
  · refine Subset.antisymm (range_subset_iff.mpr fun z ↦ z.property.1.1) ?_
    intro x hx
    obtain ⟨y, hy⟩ := ha x hx
    exact ⟨⟨_, hy⟩, rfl⟩
  · refine Subset.antisymm (range_subset_iff.mpr fun z ↦ z.property.1.2) ?_
    intro y hy
    obtain ⟨x, hx, hxy⟩ := exists_dist_lt_of_hausdorffDist_lt' hy hd hfin
    exact ⟨⟨(x, y), ⟨hx, hy⟩, hxy.le⟩, rfl⟩

private theorem small_paths_of_interpolation [CompactSpace X]
    {m : I × X × X → X} (hm : Continuous m)
    (h0 : ∀ a b, m (0, a, b) = a) (h1 : ∀ a b, m (1, a, b) = b)
    (hdiag : ∀ t a, m (t, a, a) = a) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ A B : Family X P, ∃ p : Path A B,
      dist A B < δ → ∀ t, dist (p t) A ≤ ε := by
  obtain ⟨δ, hδ, hu⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous hm) ε hε
  refine ⟨δ / 2, half_pos hδ, fun A B ↦ ?_⟩
  obtain ⟨K, hk, hn, ha, hb, hd⟩ := matching A B (half_pos hδ)
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : Nonempty K := hn.to_subtype
  let q (z : I × K) := m (z.1, z.2.val)
  have hq : Continuous q := hm.comp (continuous_fst.prodMk continuous_snd.subtypeVal)
  have hqa : range (fun k ↦ q (0, k)) = pts A := by simpa only [q, h0] using ha
  have hqb : range (fun k ↦ q (1, k)) = pts B := by simpa only [q, h1] using hb
  obtain ⟨p, hp⟩ := sweep_tracks hq hqa hqb
  refine ⟨p, fun h t ↦ ?_⟩
  have close (u : I) (k : K) : dist (q (u, k)) k.val.1 ≤ ε := by
    have hd' : dist k.val.2 k.val.1 < δ := by
      rw [dist_comm]
      exact (hd _ k.property).trans_lt ((add_lt_add_left h _).trans_eq (add_halves δ))
    have hlt : dist (u, k.val) (u, k.val.1, k.val.1) < δ := by
      simpa [Prod.dist_eq, hδ] using hd'
    simpa only [hdiag] using (hu hlt).le
  obtain ⟨w, hw⟩ := hp t
  change hausdorffDist (pts (p t)) (pts A) ≤ ε
  rw [hw, ← ha]
  refine hausdorffDist_le_of_mem_dist hε.le ?_ ?_
  · rintro _ ⟨⟨u, k⟩, rfl⟩
    exact ⟨_, mem_range_self k, close _ _⟩
  · rintro _ ⟨k, rfl⟩
    exact ⟨_, mem_range_self ((0 : I), k), (dist_comm _ _).le.trans (close _ _)⟩

/-- In either hyperspace of the tree, any two members can be joined by a path,
and one can keep the whole path small when the endpoints are sufficiently close. -/
theorem small_paths (hX : IsDendroid X) (T : TreeMap X) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ A B : Family T.carrier P, ∃ p : Path A B,
      dist A B < δ → ∀ t, dist (p t) A ≤ ε := by
  have : CompactSpace T.carrier := T.tree.1.1
  obtain ⟨m, hm, h0, h1, hd⟩ := interpolation hX T
  exact small_paths_of_interpolation hm h0 h1 hd hε

end TopologyByExample.OpenProblems.Solutions.TbeOp0696

end
end _Consolidated_025

-- Source: TbeOp0718.lean
section _Consolidated_026

/-!
# Small retractions of dendroids and their consequences

J. J. Charatonik, *On an old problem of Knaster*, asks whether every dendroid
has small retractions onto trees. This is the displacement formulation of
TBE-OP-0058. A point and its image belong to the same fiber.

For Questions 2 and 3 we retain the arc hulls in the proof of TBE-OP-0058
and allow an arbitrary prescribed finite set. For the prescribed-tree
strengthening see R. Cauty, *Sur l'approximation interne des dendroïdes par des arbres*
(2007), Theorem 1. Extension into the tree gives
the approximative absolute retract property. Uniform limits of partial
composites give the coordinates of a homeomorphism onto an inverse limit of
nested finite trees. The same construction gives the displacement result
with the local chart convention for trees from the Encyclopedia of General Topology.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology
open TopologyByExample.OpenProblems.PearlTopologyProceedings2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0718

/-- Every metric dendroid admits arbitrarily small retractions onto finite trees. -/
theorem knaster : CharatonikKnasterDendroidSmallRetractionsOntoTrees := by
  intro X _ hX ε hε
  obtain ⟨T, r, _, hT, hr, hfix, hfib⟩ := TbeOp0058.knaster X hX ε hε
  exact ⟨T, r, hT, hr, hfix, fun x ↦ hfib (r x) x (r x).val rfl (hfix (r x))⟩

/-- Every metric dendroid is an approximative absolute retract
(Charatonik and Prajs, Question 2). -/
theorem aar : CharatonikEveryDendroidIsAar := by
  intro X _ hX
  let : CompactSpace X := hX.1.1.2.1
  let : Nonempty X := hX.1.1.2.2.1.toNonempty
  refine ⟨inferInstance, inferInstance, ?_⟩
  intro Y _ e he ε hε
  obtain ⟨T, _, hd⟩ := exists_tree hX (finite_empty : (∅ : Set X).Finite) hε
  let f : Y → X := Function.extend e T.map (fun _ ↦ T.root)
  have heq (x : X) : f (e x) = T.map x := he.injective.extend_apply T.map _ x
  have hf : ContinuousOn f (range e) := by
    rw [← image_univ, he.isInducing.continuousOn_image_iff, show f ∘ e = T.map from funext heq]
    exact T.map.continuous.continuousOn
  have hm : MapsTo f (range e) T.carrier := by
    rintro _ ⟨x, rfl⟩
    exact (heq x).symm ▸ T.mem x
  obtain ⟨g, hg, _, hgf⟩ := T.extend hX (isCompact_range he.continuous).isClosed hf hm
  refine ⟨g, hg, fun x ↦ ?_⟩
  rw [hgf (mem_range_self x), heq x]
  exact hd x

/-- The displacement theorem with the finite-tree convention of the
Encyclopedia of General Topology, including nondegeneracy and real charts. -/
theorem encyclopedia : EncyclopediaAndHandbook.DendroidEpsilonRetractionOntoTree := by
  intro X _ hX ε hε
  obtain ⟨x, y, hxy⟩ := hX.1.1.1.exists_pair_ne
  obtain ⟨T, hT, hd⟩ := exists_tree hX ((finite_singleton y).insert x) hε
  have hnt : Nontrivial T.carrier :=
    ⟨⟨⟨x, hT (.inl rfl)⟩, ⟨y, hT (.inr rfl)⟩, fun he ↦ hxy (congrArg Subtype.val he)⟩⟩
  exact ⟨T.carrier, fun z ↦ ⟨T.map z, T.mem z⟩, T.encyclopedia hX hnt,
    T.map.continuous.subtype_mk _, fun t ↦ Subtype.ext (T.fixes t.property), hd⟩

/-- Every dendroid is an inverse limit of nested finite trees with
retractions as bonding maps (Charatonik and Prajs, Question 3). -/
theorem inverseLimit : CharatonikDendroidInverseLimitNestedTreesRetractions := by
  intro X _ hX
  let : TopologicalSpace.MetrizableSpace X := hX.1.2
  let : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  let : CompactSpace X := hX.1.1.2.1
  obtain ⟨D⟩ := exists_sequence hX
  have hsub (n : ℕ) : (D.tree n).carrier ⊆ (D.tree (n + 1)).carrier :=
    D.nested (Nat.le_succ n)
  refine ⟨D.Stage, fun _ ↦ inferInstance, fun n ↦ inclusion (hsub n), fun n ↦ D.bond n,
    ?_, ⟨D.homeomorph⟩⟩
  exact fun n ↦ ⟨(D.tree n).tree, IsEmbedding.inclusion _, (D.bond n).continuous,
    fun t ↦ Subtype.ext ((D.tree n).fixes t.property)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0718

end
end _Consolidated_026

-- Source: TbeOp2656.lean
section _Consolidated_027

/-!
# Uniquely homogeneous spaces with noncommuting homeomorphisms

The problems in Chapter 1 of *Recent Progress in General Topology III* are from
Arhangel'skii and van Mill, *Topological Homogeneity*. The construction uses paired
fractional linear maps of the complex plane, an orbit of zero, and a transfinite
diagonalization of continuous maps. All results are in
`TopologyByExample.OpenProblems.Solutions.TbeOp2656`.

* `uniquelyHomogeneous` answers Problem 17.18 (TBE-OP-2656) affirmatively.
* `notCoset` refutes the semitopological version of Problem 13.13 (TBE-OP-2204).
* `largeWeight` answers Problem 17.13(a) (TBE-OP-3806) affirmatively.

The same orbit and subgroups of powers also give `metrizableProfile` (TBE-OP-6178),
`nonmetrizableProfile` (TBE-OP-6177) and `nonseparableProfile` (TBE-OP-6181).
Continuity of the compact-open group
operations follows from three-point recovery of each fractional linear map.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

end _Consolidated_027

-- Source: TbeOp0502/Folding.lean
section _Consolidated_028

/-!
# Folding the real line through a crooked walk

We fold the parameter periodically into the unit interval, then traverse a
symmetric crooked walk. A short interval contains a subinterval on which the
fold is isometric. A second restriction gives a full-speed piece in the walk.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

open Set Metric TopologyByExample.PseudoArcChains

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502.Bend

theorem fold_bound (t : ℝ) : saw 0 t ∈ Icc (0 : ℝ) 1 := by
  simpa only [width_zero] using saw_mem 0 t

theorem period (k : ℤ) (t : ℝ) : saw 0 (2 * k + t) = saw 0 t := by
  simpa only [width_zero, mul_one] using saw_period 0 k t

private theorem translate {x : ℝ} (k : ℤ) (hx : x ∈ Icc (0 : ℝ) 1) :
    saw 0 (2 * k + x) = x := by
  rw [period]
  apply saw_eq_self
  rwa [width_zero]

private theorem reflect {x : ℝ} (k : ℤ) (hx : x ∈ Icc (0 : ℝ) 1) :
    saw 0 (2 * k - x) = x := by
  rw [sub_eq_add_neg, period, saw_neg]
  apply saw_eq_self
  rwa [width_zero]

theorem mirror (t : ℝ) : saw 0 (1 - t) = 1 - saw 0 t := by
  have h := (saw_eq_iff (saw_mem 0 t)).mp rfl
  rw [width_zero] at h
  simp only [mul_one] at h
  have hm : 1 - saw 0 t ∈ Icc (0 : ℝ) 1 :=
    ⟨sub_nonneg.mpr (fold_bound t).2, sub_le_self _ (fold_bound t).1⟩
  obtain ⟨k,h | h⟩ := h
  · rw [show 1 - t = 2 * ((-k : ℤ) : ℝ) + (1 - saw 0 t) by push_cast; linarith]
    exact translate _ hm
  rw [show 1 - t = 2 * ((1 - k : ℤ) : ℝ) - (1 - saw 0 t) by push_cast; linarith]
  exact reflect _ hm

theorem lap {d : ℝ} (hd : 0 ≤ d) (hs : d ≤ 1 / 2) (t : ℝ) :
    ∃ u ∈ Icc (t - d) (t + d), |saw 0 u - saw 0 t| = d := by
  have h := (saw_eq_iff (saw_mem 0 t)).mp rfl
  rw [width_zero] at h
  simp only [mul_one] at h
  have aux : ∃ y ∈ Icc (0 : ℝ) 1, |y - saw 0 t| = d := by
    obtain ⟨ha,hb⟩ := fold_bound t
    rcases le_total (saw 0 t) (1 / 2) with a | a
    · refine ⟨saw 0 t + d, ⟨by linarith, by linarith⟩, ?_⟩
      rw [add_sub_cancel_left, abs_of_nonneg hd]
    refine ⟨saw 0 t - d, ⟨by linarith, by linarith⟩, ?_⟩
    rw [sub_right_comm, sub_self, zero_sub, abs_neg, abs_of_nonneg hd]
  obtain ⟨y,hy,e⟩ := aux
  obtain ⟨h₁,h₂⟩ := abs_le.mp e.le
  obtain ⟨k,h | h⟩ := h
  · refine ⟨2 * k + y, ⟨by linarith, by linarith⟩, ?_⟩
    rwa [translate k hy]
  refine ⟨2 * k - y, ⟨by linarith, by linarith⟩, ?_⟩
  rwa [reflect k hy]

theorem hit {y : ℝ} (hy : y ∈ Icc (0 : ℝ) 1) (t : ℝ) :
    ∃ u ∈ Icc t (t + 2), saw 0 u = y := by
  let k := ⌈(t - y) / 2⌉
  have a : (t - y) / 2 ≤ k := Int.le_ceil _
  have b : (k : ℝ) < (t - y) / 2 + 1 := Int.ceil_lt_add_one _
  exact ⟨2 * k + y, ⟨by linarith, by linarith⟩, translate k hy⟩

variable {n : ℕ} {w : CrookedWalk n}

private theorem wiggle {x y : ℝ} (hr : Regular w) (hn : 0 < n)
    (hx : 0 ≤ x) (hy : y ≤ w.length) (h : x ≤ y) :
    ∃ a ∈ Icc x y, ∃ b ∈ Icc x y,
      min 1 (y - x) ≤ 2 * |w.realization a - w.realization b| := by
  obtain ⟨i, hi, hi₁, hi₂⟩ := cell (w.length_pos hn) (show x ∈ Icc (0 : ℝ) w.length
    from ⟨hx,h.trans hy⟩)
  by_cases h₁ : y ≤ i + 1
  · refine ⟨x, left_mem_Icc.mpr h, y, right_mem_Icc.mpr h, ?_⟩
    rw [speed hr i hi ⟨hi₁,hi₂⟩ ⟨hi₁.trans h,h₁⟩, abs_of_nonpos (sub_nonpos.mpr h)]
    linarith [min_le_right (1 : ℝ) (y - x)]
  have hle : i + 1 < w.length := by
    have : (↑(i + 1 : ℕ) : ℝ) < w.length := by push_cast; linarith
    exact_mod_cast this
  have hmid : (i : ℝ) + 1 ∈ Icc x y := ⟨hi₂,by linarith⟩
  by_cases h₂ : min 1 (y - x) ≤ 2 * (i + 1 - x)
  · refine ⟨i + 1,hmid,x,left_mem_Icc.mpr h,?_⟩
    rwa [speed hr i hi (right_mem_Icc.mpr (by linarith)) ⟨hi₁,hi₂⟩,
      abs_of_nonneg (sub_nonneg.mpr hi₂)]
  let z := min y ((i : ℝ) + 1 + 1)
  have hz : z ∈ Icc ((i : ℝ) + 1) (i + 1 + 1) :=
    ⟨le_min hmid.2 (by linarith), min_le_right _ _⟩
  refine ⟨z, ⟨hi₂.trans hz.1, min_le_left _ _⟩, i + 1, hmid, ?_⟩
  have he := speed hr (i+1) hle (x := z) (y := i + 1) (by push_cast; exact hz)
    (by push_cast; constructor <;> linarith)
  rw [he, abs_of_nonneg (sub_nonneg.mpr hz.1)]
  dsimp only [z]
  rcases min_choice y ((i : ℝ) + 1 + 1) with e | e <;> rw [e] <;>
    linarith [min_le_left (1 : ℝ) (y - x), min_le_right (1 : ℝ) (y - x)]

/-- Horizontal period is twice the reciprocal frequency, and vertical step size
is at least 64 reciprocal frequencies. -/
structure Wave where
  /-- The chosen traversal height. -/
  n : ℕ
  /-- A nonconstant traversal. -/
  hn : 0 < n
  /-- Reciprocal half-period. -/
  q : ℕ
  /-- The vertical step size. -/
  t : ℝ
  /-- Positive scale. -/
  ht : 0 < t
  /-- The short laps have sufficient slope. -/
  fast : 64 ≤ t * q

namespace Wave

variable (p : Wave)

/-- Total vertical swing. -/
def swing : ℝ := p.t * p.n

/-- Horizontal span of the walk before rescaling. -/
def len : ℝ := (crookedWalk p.n).length

theorem positive : 0 < (p.q : ℝ) := by
  by_contra! h
  linarith [mul_nonpos_of_nonneg_of_nonpos p.ht.le h, p.fast]

theorem long : 1 ≤ p.len := by
  unfold len
  exact_mod_cast (crookedWalk p.n).length_pos p.hn

/-- Parameter of the repeated traversal. -/
def phase (x : ℝ) : ℝ := p.len * saw 0 (p.q * x + 1 / 2)

/-- Periodic perturbation of the identity. -/
def move (x : ℝ) : ℝ :=
  x + p.t * ((crookedWalk p.n).realization (p.phase x) - p.n / 2)

theorem phase_mem (x : ℝ) : p.phase x ∈ Icc 0 p.len := by
  obtain ⟨a,b⟩ := fold_bound (p.q * x + 1 / 2)
  have h : 0 ≤ p.len := zero_le_one.trans p.long
  exact ⟨mul_nonneg h a, mul_le_of_le_one_right h b⟩

theorem phase_continuous : Continuous p.phase :=
  continuous_const.mul ((continuous_saw 0).comp ((continuous_const.mul continuous_id).add
    continuous_const))

theorem move_bound (x : ℝ) : |p.move x - x| ≤ p.swing / 2 := by
  obtain ⟨h,k⟩ := (crookedWalk p.n).realization_mem (p.phase x)
  rw [move, add_sub_cancel_left, abs_mul, abs_of_pos p.ht, swing]
  rw [mul_div_assoc]
  exact mul_le_mul_of_nonneg_left (abs_le.mpr ⟨by linarith, by linarith⟩) p.ht.le

theorem lip : ∃ s, LipschitzWith s p.move := by
  have hl := zero_le_one.trans p.long
  have ht := p.ht
  refine ⟨⟨1 + p.t * p.len * p.q, by positivity⟩, LipschitzWith.of_dist_le_mul ?_⟩
  intro x y
  have e₁ : |p.phase x - p.phase y| ≤ p.len * (p.q * |x - y|) := by
    rw [phase, phase, ← mul_sub, abs_mul, abs_of_nonneg hl]
    apply mul_le_mul_of_nonneg_left _ hl
    have h := saw_lipschitz 0 (p.q * x + 1 / 2) (p.q * y + 1 / 2)
    rwa [add_sub_add_right_eq_sub, ← mul_sub, abs_mul, abs_of_nonneg p.positive.le] at h
  let r := (crookedWalk p.n).realization
  have e₂ : |r (p.phase x) - r (p.phase y)| ≤ |p.phase x - p.phase y| := by
    simpa only [r, Real.dist_eq, NNReal.coe_one, one_mul] using
      (crookedWalk p.n).lipschitz_realization.dist_le_mul (p.phase x) (p.phase y)
  simp only [Real.dist_eq, move]
  change |x + p.t * (r (p.phase x) - p.n / 2) - (y + p.t * (r (p.phase y) - p.n / 2))| ≤
    (1 + p.t * p.len * p.q) * |x - y|
  rw [show x + p.t * (r (p.phase x) - p.n / 2) - (y + p.t * (r (p.phase y) - p.n / 2)) =
    x - y + p.t * (r (p.phase x) - r (p.phase y)) by ring]
  refine (abs_add_le _ _).trans ?_
  rw [abs_mul, abs_of_pos ht]
  linarith [mul_le_mul_of_nonneg_left (e₂.trans e₁) ht.le]

theorem cont : Continuous p.move := p.lip.choose_spec.continuous

theorem odd (x : ℝ) : p.move (-x) = -p.move x := by
  have h : p.phase (-x) = p.len - p.phase x := by
    rw [phase, phase, show p.q * -x + 1 / 2 = 1 - (p.q * x + 1 / 2) by ring, mirror]
    ring
  have e : (crookedWalk p.n).realization (p.len - p.phase x) +
      (crookedWalk p.n).realization (p.phase x) = p.n := symmetry (reg p.n) p.hn (p.phase_mem x)
  rw [move, move, h, eq_sub_of_add_eq e]
  ring

theorem periodic (k : ℤ) (x : ℝ) : p.move (2 * k + x) = 2 * k + p.move x := by
  have h : p.phase (2 * k + x) = p.phase x := by
    rw [phase, phase, show p.q * (2 * k + x) + 1 / 2 =
      2 * ((p.q * k : ℤ) : ℝ) + (p.q * x + 1 / 2) by push_cast; ring, period]
  rw [move, move, h, add_assoc]

private theorem small {I : Set ℝ} (hI : IsConnected I)
    {x y : ℝ} (hx : x ∈ I) (hy : y ∈ I) (hxy : x ≤ y) (hs : p.q * (y - x) ≤ 4) :
    y - x ≤ diam (p.move '' I) ∨ ¬ Bornology.IsBounded (p.move '' I) := by
  by_cases bounded : Bornology.IsBounded (p.move '' I)
  swap
  · exact .inr bounded
  left
  let m := (x + y) / 2
  let a := p.q * m + 1 / 2
  let d := p.q * (y - x) / 8
  have hd : 0 ≤ d := by unfold d; exact div_nonneg (mul_nonneg p.positive.le
    (sub_nonneg.mpr hxy)) (by norm_num)
  have hsmall : d ≤ 1 / 2 := by unfold d; linarith
  obtain ⟨u,⟨hu,hv⟩,he⟩ := lap hd hsmall a
  let z := (u - 1 / 2) / p.q
  have hz : p.q * z + 1 / 2 = u := by
    unfold z
    rw [mul_div_cancel₀ _ p.positive.ne']
    ring
  have q := p.positive
  have hmid : m ∈ Icc x y := by unfold m; constructor <;> linarith
  have hsub : z ∈ Icc x y := by
    dsimp [a,m,d] at hu hv
    constructor
    · apply le_of_mul_le_mul_left _ q
      linarith [mul_le_mul_of_nonneg_left hxy q.le]
    · apply le_of_mul_le_mul_left _ q
      linarith [mul_le_mul_of_nonneg_left hxy q.le]
  have hdiff : d ≤ |p.phase z - p.phase m| := by
    rw [phase, phase, hz, ← mul_sub, abs_mul, abs_of_nonneg (zero_le_one.trans p.long)]
    change d ≤ p.len * |saw 0 u - saw 0 a|
    rw [he]
    exact le_mul_of_one_le_left hd p.long
  let S := p.phase '' Icc x y
  have hs' : IsConnected S :=
    (isConnected_Icc hxy).image _ p.phase_continuous.continuousOn
  have hs'' : S ⊆ Icc 0 p.len := image_subset_iff.mpr fun v _ ↦ p.phase_mem v
  have pick : ∃ r ∈ S, ∃ s ∈ S, d ≤ s - r := by
    rcases le_total (p.phase z) (p.phase m) with h | h
    · rw [abs_of_nonpos (sub_nonpos.mpr h)] at hdiff
      exact ⟨_, mem_image_of_mem _ hsub, _, mem_image_of_mem _ hmid, by linarith⟩
    rw [abs_of_nonneg (sub_nonneg.mpr h)] at hdiff
    exact ⟨_, mem_image_of_mem _ hmid, _, mem_image_of_mem _ hsub, hdiff⟩
  obtain ⟨r,hr,s,hss,e⟩ := pick
  obtain ⟨b,hb,c,hc,k⟩ := wiggle (reg p.n) p.hn (hs'' hr).1 (hs'' hss).2 (by linarith : r ≤ s)
  have h₁ := hs'.isPreconnected.ordConnected.out hr hss
  obtain ⟨v,hv,rfl⟩ := h₁ hb
  obtain ⟨w,hw,rfl⟩ := h₁ hc
  have h₂ := hI.isPreconnected.ordConnected.out hx hy
  have h₃ := dist_le_diam_of_mem bounded (mem_image_of_mem p.move (h₂ hv))
    (mem_image_of_mem _ (h₂ hw))
  rw [Real.dist_eq, move, move] at h₃
  have h₄ := abs_le.mp h₃
  have h₅ : |v - w| ≤ y - x := abs_le.mpr ⟨by linarith [hv.1,hw.2],by linarith [hw.1,hv.2]⟩
  have h₆ := le_trans (le_min (hsmall.trans (by norm_num : (1:ℝ)/2 ≤ 1)) e) k
  have h₇ := mul_le_mul_of_nonneg_left h₆ p.ht.le
  have h₈ := mul_le_mul_of_nonneg_right p.fast (sub_nonneg.mpr hxy)
  dsimp only [d] at h₇
  rcases abs_cases ((crookedWalk p.n).realization (p.phase v) -
      (crookedWalk p.n).realization (p.phase w)) with hp | hp <;>
    rw [hp.1] at h₇ <;> linarith [h₄.1,h₄.2,(abs_le.mp h₅).1,(abs_le.mp h₅).2]

private theorem low (x : ℝ) : ∃ z ∈ Icc x (x + 2 / p.q),
    p.move z = z - p.swing / 2 := by
  obtain ⟨u,⟨ha,hb⟩,e⟩ := hit (show (0 : ℝ) ∈ Icc 0 1 from ⟨le_rfl,zero_le_one⟩)
    (p.q * x + 1 / 2)
  let z := (u - 1 / 2) / p.q
  have hz : p.q * z + 1 / 2 = u := by unfold z; rw [mul_div_cancel₀ _ p.positive.ne']; ring
  have hq := mul_div_cancel₀ (2 : ℝ) p.positive.ne'
  refine ⟨z, ⟨le_of_mul_le_mul_left (by linarith) p.positive,
    le_of_mul_le_mul_left (by linarith) p.positive⟩, ?_⟩
  have er : (crookedWalk p.n).realization 0 = 0 := by
    simpa [(crookedWalk p.n).start] using
      (crookedWalk p.n).realization_vertex 0 (Nat.zero_le _)
  rw [move, phase, hz, e, mul_zero, er, swing]
  ring

private theorem high (x : ℝ) : ∃ z ∈ Icc (x - 2 / p.q) x,
    p.move z = z + p.swing / 2 := by
  obtain ⟨z,⟨ha,hb⟩,e⟩ := p.low (-x)
  exact ⟨-z,⟨by linarith, by linarith⟩,by rw [p.odd,e]; ring⟩

theorem swing_le : p.t ≤ p.swing := le_mul_of_one_le_right p.ht.le
  (by exact_mod_cast p.hn)

theorem short : 4 / p.q ≤ p.t / 2 := by
  rw [div_le_iff₀ p.positive]
  linarith [p.fast]

private theorem spread {I : Set ℝ} (hc : IsCompact I) (hi : IsConnected I)
    {x y : ℝ} (hx : x ∈ I) (hy : y ∈ I) (h : 2 / p.q ≤ y - x) :
    y - x + p.swing / 2 ≤ diam (p.move '' I) := by
  obtain ⟨a,⟨ha,hb⟩,e⟩ := p.low x
  obtain ⟨b,⟨hc',hd⟩,e'⟩ := p.high y
  have hsub := hi.isPreconnected.ordConnected.out hx hy
  have h₀ := dist_le_diam_of_mem (hc.image p.cont).isBounded
    (mem_image_of_mem p.move (hsub (show b ∈ Icc x y from ⟨by linarith,hd⟩)))
    (mem_image_of_mem p.move (hsub (show a ∈ Icc x y from ⟨ha,by linarith⟩)))
  rw [Real.dist_eq,e,e'] at h₀
  have hq := p.short
  rw [show (4:ℝ) / p.q = 2 * (2 / p.q) by ring] at hq
  linarith [p.swing_le, (abs_le.mp h₀).2]

theorem extremes {I : Set ℝ} (hc : IsCompact I) (hi : IsConnected I) :
    ∃ x ∈ I, ∃ y ∈ I, x ≤ y ∧ diam I = y - x := by
  obtain ⟨x,hx⟩ := hc.exists_isLeast hi.nonempty
  obtain ⟨y,hy⟩ := hc.exists_isGreatest hi.nonempty
  have e := hx.2 hy.1
  refine ⟨x,hx.1,y,hy.1,e,le_antisymm (diam_le_of_forall_dist_le (sub_nonneg.mpr e) ?_) ?_⟩
  · intro a ha b hb
    rw [Real.dist_eq,abs_le]
    constructor <;> linarith [hx.2 ha,hx.2 hb,hy.2 ha,hy.2 hb]
  · have h := dist_le_diam_of_mem hc.isBounded hy.1 hx.1
    rwa [Real.dist_eq, abs_of_nonneg (sub_nonneg.mpr e)] at h

theorem stretch {I : Set ℝ} (hc : IsCompact I) (hi : IsConnected I) :
    diam I ≤ diam (p.move '' I) := by
  obtain ⟨x,hx,y,hy,h,e⟩ := extremes hc hi
  rw [e]
  rcases le_total (2 / (p.q : ℝ)) (y - x) with h' | h'
  · linarith [p.spread hc hi hx hy h', p.swing_le, p.ht]
  rw [le_div_iff₀ p.positive] at h'
  exact (p.small hi hx hy h (by linarith)).resolve_right (not_not.mpr (hc.image p.cont).isBounded)

theorem grow {I : Set ℝ} (hc : IsCompact I) (hi : IsConnected I) (hI : p.t ≤ diam I) :
    p.swing / 2 ≤ diam (p.move '' I) := by
  obtain ⟨x,hx,y,hy,h,e⟩ := extremes hc hi
  have h₁ := p.short
  rw [show (4:ℝ) / p.q = 2 * (2 / p.q) by ring] at h₁
  linarith [p.spread hc hi hx hy (by linarith [p.ht])]

theorem enlarge {I : Set ℝ} (hi : IsConnected I) (hc : IsCompact I) (hI : p.t ≤ diam I)
    {x : ℝ} (hx : x ∈ I) {y : ℝ} {r : ℝ} (h : |y - x| ≤ r) :
    ∃ z ∈ p.move '' I, |p.move y - z| ≤ r + p.t := by
  obtain ⟨a,ha⟩ := hc.exists_isLeast hi.nonempty
  obtain ⟨b,hb⟩ := hc.exists_isGreatest hi.nonempty
  obtain ⟨u,hu,v,hv,_,e⟩ := extremes hc hi
  have hq := p.short
  rw [show (4:ℝ) / p.q = 2 * (2 / p.q) by ring] at hq
  have hgap : 2 / p.q ≤ b - a := by linarith [p.ht, ha.2 hu, hb.2 hv]
  have hsub := hi.isPreconnected.ordConnected.out ha.1 hb.1
  obtain ⟨c,⟨h₁,h₂⟩,ec⟩ := p.low a
  obtain ⟨d,⟨h₃,h₄⟩,ed⟩ := p.high b
  have cm := mem_image_of_mem p.move (hsub (show c ∈ Icc a b from ⟨h₁,by linarith⟩))
  have dm := mem_image_of_mem p.move (hsub (show d ∈ Icc a b from ⟨by linarith,h₄⟩))
  obtain ⟨h₅,h₆⟩ := abs_le.mp (p.move_bound y)
  obtain ⟨h₇,h₈⟩ := abs_le.mp h
  by_cases low : p.move y < p.move c
  · exact ⟨_,cm,by rw [abs_of_neg (sub_neg.mpr low)]; linarith [ha.2 hx,p.ht]⟩
  by_cases high : p.move d < p.move y
  · exact ⟨_,dm,by rw [abs_of_pos (sub_pos.mpr high)]; linarith [hb.2 hx,p.ht]⟩
  have hinside := (hi.image _ p.cont.continuousOn).isPreconnected.ordConnected.out cm dm
  exact ⟨p.move y,hinside ⟨le_of_not_gt low, le_of_not_gt high⟩, by
    rw [sub_self,abs_zero]; linarith [p.ht]⟩

private theorem contained {I J : Set ℝ} (hc : IsCompact (I ∪ J))
    (hs : diam (I ∪ J) ≤ 2 * p.t)
    (he : Inside 3 ((crookedWalk p.n).realization '' (p.phase '' I))
      ((crookedWalk p.n).realization '' (p.phase '' J))) :
    Inside (5 * p.t) (p.move '' I) (p.move '' J) := by
  rintro _ ⟨x,hx,rfl⟩
  obtain ⟨_,⟨_,⟨y,hy,rfl⟩,rfl⟩,h⟩ :=
    he _ (mem_image_of_mem _ (mem_image_of_mem p.phase hx))
  have h₁ := (dist_le_diam_of_mem hc.isBounded (mem_union_left _ hx)
    (mem_union_right _ hy)).trans hs
  rw [Real.dist_eq] at h₁
  refine ⟨_,mem_image_of_mem _ hy,?_⟩
  rw [move, move, abs_le]
  constructor <;> linarith [(abs_le.mp h₁).1,(abs_le.mp h₁).2,
    mul_le_mul_of_nonneg_left (abs_le.mp h).1 p.ht.le,
    mul_le_mul_of_nonneg_left (abs_le.mp h).2 p.ht.le]

theorem bend {I J : Set ℝ} (ci : IsCompact I) (hi : IsConnected I)
    (cj : IsCompact J) (hj : IsConnected J) (hz : (I ∩ J).Nonempty)
    (hs : diam (I ∪ J) ≤ 2 * p.t) : Comparable (5 * p.t) (p.move '' I) (p.move '' J) := by
  obtain ⟨z,hz⟩ := hz
  have h := nested (w := crookedWalk p.n) (hi.image _ p.phase_continuous.continuousOn)
    (hj.image _ p.phase_continuous.continuousOn)
    (image_subset_iff.mpr fun x _ ↦ p.phase_mem x)
    (image_subset_iff.mpr fun x _ ↦ p.phase_mem x)
    ⟨p.phase z, mem_image_of_mem _ hz.1, mem_image_of_mem _ hz.2⟩
  exact h.imp (p.contained (ci.union cj) hs) (p.contained (cj.union ci) (by rwa [union_comm]))

end Wave
end TopologyByExample.OpenProblems.Solutions.TbeOp0502.Bend

end
end
end _Consolidated_028

-- Source: TbeOp0502/Ray.lean
section _Consolidated_029

/-!
# The distinguished ray and its canonical lift

In L. Wiman's labelled continuum, the zero locus of the signed distance
coordinate has single-point fibres away from the initial lap of the ray.
We take the closure of the unique lifts of all later points of the ray.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

open Set Function Topology TopologicalSpace
open TopologyByExample.TreeLike TopologyByExample.TreeLike.PeriodicPointFree

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502

/-- The principal ray with its even parametrisation. -/
def ray (t : ℝ) : Base :=
  ⟨fun i => ⟨fold (t / width i), fold_mem_unitInterval _⟩, fun i => by
    apply Subtype.ext
    change fold (deg i * fold (t / width (i + 1))) = fold (t / width i)
    rw [fold_natCast_mul_fold, width_succ]
    have hd : (deg i : ℝ) ≠ 0 := by exact_mod_cast (deg_pos i).ne'
    have hw := width_pos i
    congr 1
    field_simp⟩

theorem continuous_ray : Continuous ray :=
  (continuous_pi fun i => (continuous_fold.comp
    (continuous_id.div_const (width i))).subtype_mk _).subtype_mk _

theorem coord_ray (i : ℕ) (t : ℝ) : coord i (ray t) = saw i t := rfl

theorem ray_double (t : ℝ) : gmap (ray t) = ray (2 * t) := by
  apply Subtype.ext
  funext i
  apply Subtype.ext
  change fold (((2 : ℕ) : ℝ) * fold (t / width i)) = fold (2 * t / width i)
  rw [fold_natCast_mul_fold, Nat.cast_ofNat, mul_div_assoc]

theorem ray_even (k : ℤ) : ray (2 * k) ∈ E := by
  change fold (2 * k / width 0) = 0
  simp [width_zero, fold_intCast_mul_two]

theorem ray_ne_e {t : ℝ} (ht : 0 < t) : ray t ≠ e := by
  obtain ⟨i, hi⟩ := exists_width_gt t
  intro h
  have h' := congrArg (coord i) h
  rw [coord_ray, saw_eq_self ⟨ht.le, hi.le⟩] at h'
  change t = width i * (0 : ℝ) at h'
  exact ht.ne' (by simpa using h')

private theorem exists_ray_arc {t : ℝ} (ht : 0 ≤ t) :
    ∃ (s : unitInterval) (a : A), arc s a = ray t := by
  let m := ⌊t⌋₊
  let u : ℝ := m + 1 / 2
  have hm : (m : ℝ) ≤ t := Nat.floor_le ht
  have ht' : t < m + (1 : ℝ) := Nat.lt_floor_add_one _
  have hu : ray u ∈ A := by
    change fold (u / width 0) = 1 / 2
    rw [width_zero, div_one, fold_eq_of_mem_Icc m (by unfold u; linarith) (by unfold u; linarith)]
    unfold u
    ring
  let s : unitInterval := ⟨fold t, fold_mem_unitInterval t⟩
  have hf : m + (1 / 2 : ℝ) + (-1) ^ m * ((s : ℝ) - 1 / 2) = t := by
    change _ + _ * (fold t - _) = _
    rw [fold_eq_of_mem_Icc m hm ht'.le]
    rcases neg_one_pow_eq_or ℝ m with h | h <;> rw [h] <;> ring
  refine ⟨s, ⟨ray u, hu⟩, coord_ext fun i => ?_⟩
  obtain ⟨j, hj⟩ := exists_width_gt (max (width i) (m + 1 : ℝ))
  have hji : i ≤ j := by
    have h : Monotone width := monotone_nat_of_le_succ fun k => by
      linarith [width_pos k, width_growth k]
    exact le_of_not_gt fun h' => (max_lt_iff.mp hj).1.not_ge (h h'.le)
  rw [coord_le hji, coord_le hji (ray t)]
  congr 1
  have hmid : coord j (ray u) = u := by
    rw [coord_ray]
    apply saw_eq_self
    unfold u
    exact ⟨by positivity, by linarith [(max_lt_iff.mp hj).2]⟩
  have hidx : lapIdx (ray u) j = m := by
    have h : coord j (ray u) = lapIdx (ray u) j + (1 / 2 : ℝ) := mul_coord_of_mem_A hu j
    unfold u at hmid
    exact_mod_cast (show (lapIdx (ray u) j : ℝ) = m by linarith)
  rw [coord_ray, saw_eq_self ⟨ht, by linarith [(max_lt_iff.mp hj).2]⟩]
  change (N j : ℝ) * ((arc s ⟨ray u, hu⟩).val j : ℝ) = _
  rwa [arc_coord, mul_lapPoint (N_pos j), hidx]

/-- The distinguished point on each branch away from the split fibre. -/
def central (x : Xm) : Prop := x.val.2.2 = 0

theorem closed_central : IsClosed {x : Xm | central x} :=
  isClosed_eq (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal)) continuous_const

/-- The common length parameter of all branches above a given base point. -/
def height : C(Xm, ℝ) := (coord 0).comp (baseProj wm)

theorem height_Φ (z : Hm) (s : unitInterval) (a : A) :
    height (Φx wm (z, s, a)) = s := by
  change coord 0 (arc s a) = (s : ℝ)
  rw [coord_zero, arc_coord_zero]

theorem height_mem (x : Xm) : height x ∈ unitInterval := by
  change coord 0 (baseProj wm x) ∈ unitInterval
  rw [coord_zero]
  exact ((baseProj wm x).val 0).property

/-- A label read from a point of the existing embedded continuum. -/
def Tagged (x : Xm) (z : Hm) : Prop := x.val.2.1 = (1 - height x) • ι z

theorem tagged_Φ (z : Hm) (s : unitInterval) (a : A) :
    Tagged (Φx wm (z, s, a)) z := by
  rw [Tagged, height_Φ]
  rfl

theorem exists_tag (x : Xm) : ∃ z, Tagged x z := by
  obtain ⟨⟨z, s, a⟩, rfl⟩ := Φx_surjective wm x
  exact ⟨z, tagged_Φ z s a⟩

theorem Tagged.unique {x : Xm} {z w : Hm} (hz : Tagged x z) (hw : Tagged x w)
    (h : height x < 1) : z = w :=
  ι_injective (smul_right_injective _ (sub_ne_zero.mpr h.ne') (hz.symm.trans hw))

theorem central_ext {x y : Xm} (hx : central x) (hy : central y)
    (h : baseProj wm x = baseProj wm y) {z : Hm} (hz : Tagged x z) (hw : Tagged y z) :
    x = y := by
  have he : height x = height y := congrArg (coord 0) h
  exact Subtype.ext (Prod.ext h (Prod.ext (hz.trans (by rw [he]; exact hw.symm))
    (hx.trans hy.symm)))

theorem centre_coord {a : A} {s : unitInterval} (i : ℕ) :
    |coord i (eEnd a) - coord i (arc s a)| = (s : ℝ) := by
  change |(N i : ℝ) * ((eEnd a).val i : ℝ) - (N i : ℝ) * ((arc s a).val i : ℝ)| = _
  rw [eEnd_coord, arc_coord, mul_lapPoint (N_pos i), mul_lapPoint (N_pos i)]
  rcases neg_one_pow_eq_or ℝ (lapIdx a i) with h | h <;> rw [h] <;>
    ring_nf <;> simp [abs_of_nonneg s.property.1]

theorem centre_unique {b c : Base} (hb : b ∈ E) (hc : c ∈ E)
    (h : ∀ i, |coord i b - coord i c| < 2) : b = c := by
  apply coord_ext
  intro i
  have aux {x : Base} (hx : x ∈ E) : ∃ n : ℕ, coord i x = 2 * n := by
    obtain ⟨n, -, hn⟩ := exists_nat_coord_of_mem_E hx i
    refine ⟨n, ?_⟩
    change width i * (x.val i : ℝ) = _
    rw [hn]
    exact mul_div_cancel₀ _ (width_pos i).ne'
  obtain ⟨m, hm⟩ := aux hb
  obtain ⟨n, hn⟩ := aux hc
  have H := h i
  rw [hm, hn, abs_lt] at H
  rw [hm, hn]
  have H₁ : m < n + 1 := by exact_mod_cast (show (m : ℝ) < n + 1 by linarith)
  have H₂ : n < m + 1 := by exact_mod_cast (show (n : ℝ) < m + 1 by linarith)
  rw [show n = m by omega]

theorem centre_from_close {a : A} {s : unitInterval} {b : Base} (hb : b ∈ E)
    (h : ∀ i, |coord i b - coord i (arc s a)| < 1) : eEnd a = b := by
  apply centre_unique (eEnd_mem_E _) hb
  intro i
  have H := abs_sub_le (coord i (eEnd a)) (coord i (arc s a)) (coord i b)
  rw [centre_coord, abs_sub_comm (coord i (arc s a)) (coord i b)] at H
  linarith [h i, s.property.2]

theorem tagged_of_close {x : Xm} (hx : central x) (b : E')
    (hs : height x < 1) (h : ∀ i, |coord i b.val - coord i (baseProj wm x)| < 1) :
    Tagged x (wm b) := by
  obtain ⟨⟨z, s, a⟩, rfl⟩ := Φx_surjective wm x
  rw [height_Φ] at hs
  have he : eEnd a = b.val := centre_from_close b.property.1 h
  have ha : a ≠ a0 := fun H => b.property.2 (he.symm.trans (eEnd_eq_e_iff.mpr H))
  change ρ wm (z, s, a) = 0 at hx
  rw [ρ_of_ne wm ha] at hx
  have hz : z = wm b := by
    have hsig : sideSign a ≠ 0 := abs_pos.mp (by rw [abs_sideSign]; norm_num)
    have hw : dist z (wm (eEndPt a ha)) = 0 := by
      by_contra hn
      exact (mul_ne_zero (mul_ne_zero (mul_ne_zero hsig hn) (sub_ne_zero.mpr hs.ne'))
        (by positivity)) hx
    rw [dist_eq_zero.mp hw, show eEndPt a ha = b from Subtype.ext he]
  rw [← hz]
  exact tagged_Φ z s a

theorem central_ambiguity {x y : Xm} (hx : central x) (hy : central y)
    (h : baseProj wm x = baseProj wm y) (hne : x ≠ y) :
    ∀ i, coord i (baseProj wm x) = height x ∧ height x < 1 := by
  obtain ⟨⟨z, s, a⟩, rfl⟩ := Φx_surjective wm x
  have hp := tagged_Φ z s a
  have hs : height (Φx wm (z, s, a)) < 1 := by
    by_contra! hh
    apply hne
    apply central_ext hx hy h hp
    have he : height (Φx wm (z, s, a)) = height y := congrArg (coord 0) h
    have H := le_antisymm (height_mem _).2 hh
    obtain ⟨w, hw⟩ := exists_tag y
    simp only [Tagged, ← he, H, sub_self, zero_smul] at hw ⊢
    exact hw
  have ha : a = a0 := by
    by_contra ha
    have H : ∀ i, |coord i (eEnd a) - coord i (baseProj wm (Φx wm (z, s, a)))| < 1 := by
      rw [height_Φ] at hs
      exact fun i => (centre_coord i).trans_lt hs
    apply hne
    apply central_ext hx hy h (tagged_of_close hx (eEndPt a ha) hs H)
    rw [h] at H
    exact tagged_of_close hy (eEndPt a ha) (by rwa [show height y =
      height (Φx wm (z, s, a)) from congrArg (coord 0) h.symm]) H
  intro i
  refine ⟨?_, hs⟩
  rw [height_Φ, ha]
  change (N i : ℝ) * ((arc s a0).val i : ℝ) = _
  rw [arc_coord, lapIdx_a0, mul_lapPoint (N_pos i)]
  ring

/-- The part of the ray on which the lift is unique. -/
abbrev Tail := Set.Ioi (1 : ℝ)

theorem exists_lift (t : Tail) : ∃ x, central x ∧ baseProj wm x = ray t := by
  obtain ⟨s, a, h⟩ := exists_ray_arc (show 0 ≤ (t : ℝ) from zero_le_one.trans t.property.le)
  by_cases ha : a = a0
  · subst a
    obtain ⟨z⟩ := (inferInstance : Nonempty Hm)
    exact ⟨Φx wm (z, s, a0), ρ_a0 wm z s, h⟩
  · exact ⟨Φx wm (wm (eEndPt a ha), s, a), ρ_eq_zero_of_eq wm ha rfl, h⟩

/-- The unique central lift of a point on the tail of the principal ray. -/
def tailLift (t : Tail) : Xm := (exists_lift t).choose

theorem central_tailLift (t : Tail) : central (tailLift t) := (exists_lift t).choose_spec.1

theorem base_tailLift (t : Tail) : baseProj wm (tailLift t) = ray t :=
  (exists_lift t).choose_spec.2

theorem eq_tailLift {t : Tail} {x : Xm} (hx : central x) (h : baseProj wm x = ray t) :
    x = tailLift t := by
  by_contra hn
  obtain ⟨i, hi⟩ := exists_width_gt t
  obtain ⟨he, hb⟩ := central_ambiguity hx (central_tailLift t) (h.trans (base_tailLift t).symm)
    hn i
  have ht : 1 < (t : ℝ) := t.property
  rw [h, coord_ray, saw_eq_self ⟨by linarith, hi.le⟩] at he
  linarith

theorem continuous_tailLift : Continuous tailLift := by
  apply continuous_of_isClosed_graph
  have eq : graph tailLift = {p : Tail × Xm | central p.2} ∩
      {p : Tail × Xm | baseProj wm p.2 = ray p.1} := by
    ext ⟨t, x⟩
    change tailLift t = x ↔ central x ∧ baseProj wm x = ray t
    exact ⟨by rintro rfl; exact ⟨central_tailLift t, base_tailLift t⟩,
      fun h => (eq_tailLift h.1 h.2).symm⟩
  rw [eq]
  exact (closed_central.preimage continuous_snd).inter
    (isClosed_eq ((baseProj wm).continuous.comp continuous_snd)
      (continuous_ray.comp (continuous_subtypeVal.comp continuous_fst)))

/-- The closure of the lifted tail in the tree-like continuum `Xm`. -/
def core : Set Xm := closure (range tailLift)

theorem closed_core : IsClosed core := isClosed_closure

theorem connected_core : IsConnected core := by
  have : ConnectedSpace Tail := isConnected_iff_connectedSpace.mp
    (isConnected_Ioi (a := (1 : ℝ)))
  exact (isConnected_range continuous_tailLift).closure

theorem core_central (x : core) : central x.val :=
  closure_minimal (range_subset_iff.mpr central_tailLift) closed_central x.property

/-- Base projection on the closed subcontinuum. -/
def base : C(core, Base) := (baseProj wm).comp ⟨Subtype.val, continuous_subtypeVal⟩

/-- Scaled projection on the closed subcontinuum. -/
def atLevel (i : ℕ) : C(core, ℝ) := (coord i).comp base

theorem atLevel_mem (i : ℕ) (x : core) : atLevel i x ∈ Icc 0 (width i) :=
  coord_mem _ _

theorem atLevel_le {i j : ℕ} (h : i ≤ j) (x : core) :
    atLevel i x = saw i (atLevel j x) := coord_le h _

/-- The tail of the ray as a map to its closure. -/
def tailPt (t : Tail) : core := ⟨tailLift t, subset_closure (mem_range_self _)⟩

theorem atLevel_tailPt (i : ℕ) (t : Tail) : atLevel i (tailPt t) = saw i t := by
  change coord i (baseProj wm (tailLift t)) = _
  rw [base_tailLift, coord_ray]

theorem denseRange_tailPt : DenseRange tailPt := by
  rw [DenseRange, Subtype.dense_iff, ← range_comp]
  exact subset_rfl

theorem atLevel_full (i : ℕ) : Icc 0 (width i) ⊆ range (atLevel i) := by
  intro t ht
  have : 1 < 2 * width i * ((1 : ℤ) : ℝ) + t := by
    push_cast
    linarith [ht.1, width_one i]
  refine ⟨tailPt ⟨_, this⟩, ?_⟩
  rw [atLevel_tailPt]
  exact (saw_eq_iff ht).mpr ⟨1, Or.inl rfl⟩

instance : CompactSpace core := isCompact_iff_compactSpace.mp closed_core.isCompact

instance : Nontrivial core := by
  obtain ⟨x, hx⟩ := atLevel_full 0 (show 0 ∈ Icc 0 (width 0) from ⟨le_rfl, (width_pos 0).le⟩)
  obtain ⟨y, hy⟩ := atLevel_full 0 (show 1 ∈ Icc 0 (width 0) from ⟨zero_le_one, width_one 0⟩)
  exact ⟨x, y, fun e => zero_ne_one (hx.symm.trans ((congrArg _ e).trans hy))⟩

theorem core_treeLike : Opit1GeneralContinuaAlgCp.IsTreeLikeContinuum core :=
  isTreeLikeContinuum_of_hasTreeCovers
    (hasTreeCovers_of_isClosed hasTreeCovers_Xm closed_core connected_core)

/-- Inclusion of all finite projections detects membership after projecting to the base. -/
theorem exists_matching {K : Set core} (hK : IsCompact K) {x : core}
    (h : ∀ i, atLevel i x ∈ atLevel i '' K) : ∃ y ∈ K, base y = base x := by
  let S := fun i => K ∩ {y : core | atLevel i y = atLevel i x}
  have closed (i : ℕ) : IsClosed (S i) :=
    hK.isClosed.inter (isClosed_eq (atLevel i).continuous continuous_const)
  have nonempty (i : ℕ) : (S i).Nonempty := by
    obtain ⟨y, hy, he⟩ := h i
    exact ⟨y, hy, he⟩
  have dec (i : ℕ) : S (i + 1) ⊆ S i := by
    rintro y ⟨hy, he : atLevel (i + 1) y = _⟩
    refine ⟨hy, ?_⟩
    change atLevel i y = atLevel i x
    rw [atLevel_le (Nat.le_succ i), atLevel_le (Nat.le_succ i) x, he]
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    S dec nonempty (closed 0).isCompact closed
  exact ⟨y, (mem_iInter.mp hy 0).1, coord_ext (fun i => (mem_iInter.mp hy i).2)⟩

/-- A compact subset projecting onto every level contains all points of the dense ray. -/
theorem eq_univ_of_full {K : Set core} (hK : IsCompact K)
    (h : ∀ i, Icc 0 (width i) ⊆ atLevel i '' K) : K = univ := by
  have sub : range tailPt ⊆ K := by
    rintro _ ⟨t, rfl⟩
    obtain ⟨y, hy, he⟩ := exists_matching hK (x := tailPt t) (fun i => h i (atLevel_mem i _))
    have he' : baseProj wm y.val = ray t := he.trans (base_tailLift t)
    exact (show y = tailPt t from Subtype.ext (eq_tailLift (core_central y) he')) ▸ hy
  exact eq_univ_of_forall fun x => closure_minimal sub hK.isClosed (denseRange_tailPt x)

end TopologyByExample.OpenProblems.Solutions.TbeOp0502

end
end
end _Consolidated_029

-- Source: TbeOp3369.lean
section _Consolidated_030

/-!
# TBE-OP-3369: small-displacement fixed-point-free maps on a tree-like continuum

Bellamy asked whether every tree-like continuum `X` admits `ε > 0` such that every self-map of
`X` moving each point less than `ε` has a fixed point. The answer is no: P. Minc, *A tree-like
continuum admitting fixed point free maps with arbitrarily small trajectories*, Topology Appl. 46
(1992), 99-106, Theorem 4.2, constructs a tree-like continuum with, for every `ε > 0`, a
fixed-point-free self-map whose trajectories all have diameter less than `ε`; the paper presents
this as the answer to Bellamy's question, Problem 28 of W. Lewis's list of continuum theory
problems (Topology Proc. 8 (1983)).

The proof here follows the space and maps of the proof of Minc's Theorem 4.2: a closed subset of a
countable power of a factor space, with maps that act by a fixed-point-free map in one coordinate,
keep the earlier coordinates and send the later ones to a point of an invariant set
(`not_lewis28_of_fpf_of_stair`). It departs from the paper in two ways. The factor space is the
continuum formalized for TBE-OP-0122, TBE-OP-2075 and TBE-OP-2518, whose key ingredients are the
agents' own, in place of the paper's variants of Bellamy's continuum. The proof that the space is
tree-like is the agents' own (maps onto finite staircases of trees glued at single points,
`hasTreeCovers_stair`, `hasTreeCovers_union`), in place of the paper's Proposition 4.1, whose proof
rests on results of Case-Chamberlin and Sher that were not obtained. D. P. Bellamy's 1980 paper
was not obtained. The proof has not been checked by a human and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3369

open TopologyByExample.TreeLike.SmallDisplacement TopologyByExample.TreeLike.PeriodicPointFree
  TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-- TBE-OP-3369: some tree-like metric continuum has, for every `ε > 0`, a fixed-point-free
continuous self-map moving every point by less than `ε`. -/
theorem disproved :
    ¬ Lewis28BellamyTreeLikeSmallDisplacementFpp :=
  not_lewis28_of_fpf_of_stair fm fm_ne isClosed_Zm mapsTo_fm_Zm ζm_mem σX σX_surjective σX_mono
    σX_sep fun m ↦ hasTreeCovers_stair (tmT_hasTreeCovers m) (finite_image_σX_Zm m) _ m

end TopologyByExample.OpenProblems.Solutions.TbeOp3369

end
end _Consolidated_030

-- Source: TbeOp0696/Cover.lean
section _Consolidated_031

/-!
# Fixed points on the hyperspaces of a finite arc hull

Use a finite cover by small metric balls. Small paths suffice to fill every
one-dimensional face with prescribed control. The union construction fills all
higher-dimensional faces without further increasing the error.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Metric TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0696

open TbeOp0508 TbeOp0718

variable {X ι : Type} [MetricSpace X] {P : Prop}

private theorem edge {s : Finset ι} (hs : s.card = 2) :
    ∃ (i : ι) (a b : ι → I), a ∈ rim s ∧ b ∈ rim s ∧ a i = 0 ∧ b i = 1 ∧
      ∀ x ∈ rim s, x = a ∨ x = b := by
  classical
  obtain ⟨i, j, hij, rfl⟩ := Finset.card_eq_two.mp hs
  let v (k l : ι) : I := if k = l then 1 else 0
  have hi : i ∈ ({i, j} : Finset ι) := by simp
  have hj : j ∈ ({i, j} : Finset ι) := by simp
  have ho (k) (hk : k ∈ ({i, j} : Finset ι)) (l) (hl : l ∉ ({i, j} : Finset ι)) :
      v k l = 0 := ite_eq_right (fun h : k = l ↦ hl (h ▸ hk))
  refine ⟨i, v j, v i, ⟨⟨ho _ hj, j, hj, ite_eq_left rfl⟩, i, hi, ite_eq_right hij.symm⟩,
    ⟨⟨ho _ hi, i, hi, ite_eq_left rfl⟩, j, hj, ite_eq_right hij⟩, ite_eq_right hij.symm,
    ite_eq_left rfl, ?_⟩
  rintro x ⟨⟨hx, k, hk, hk1⟩, l, hl, hl0⟩
  have hkl : k ≠ l := fun h ↦ zero_ne_one (hl0.symm.trans (h ▸ hk1))
  have he : x = v k := by
    funext m
    by_cases h : k = m
    · exact (h ▸ hk1).trans (ite_eq_left h).symm
    rw [show v k m = 0 from ite_eq_right h]
    by_cases hm : m ∈ ({i, j} : Finset ι)
    · have hml : m = l := by
        simp only [Finset.mem_insert, Finset.mem_singleton] at hk hl hm
        grind
      exact hml.symm ▸ hl0
    exact hx m hm
  rcases (Finset.mem_insert.mp hk).imp_right Finset.mem_singleton.mp with h | h
  · exact Or.inr (h ▸ he)
  · exact Or.inl (h ▸ he)

private theorem controlled (U : ι → Set (Family X P)) {δ η ε : ℝ}
    (hη : η ≤ ε / 2) (hδ : 2 * η < δ)
    (hpath : ∀ A B : Family X P, ∃ p : Path A B, dist A B < δ → ∀ t, dist (p t) A ≤ ε / 2) :
    Fill U (fun k ↦ if k ≤ 1 then η else ε) := by
  intro s hs f hf hd
  simp only [ite_eq_right (show ¬s.card ≤ 1 by omega)]
  by_cases h2 : s.card = 2
  · obtain ⟨i, a, b, ha, hb, ha0, hb1, hall⟩ := edge h2
    obtain ⟨p, hp⟩ := hpath (f a) (f b)
    refine ⟨fun x ↦ p (x i), (p.continuous.comp (continuous_apply i)).continuousOn, ?_, ?_⟩
    · intro x hx
      rcases hall x hx with rfl | rfl
      · exact (congrArg p ha0).trans p.source
      · exact (congrArg p hb1).trans p.target
    · intro x _ z hz
      simp only [h2, Nat.reduceSub, le_refl, ite_true] at hd
      have hza := hd a ha z hz
      have hzb := hd b hb z hz
      have hab : dist (f a) (f b) < δ :=
        (dist_triangle_right _ _ z).trans_lt (by linarith)
      exact (dist_triangle _ (f a) _).trans
        ((add_le_add (hp hab _) (hza.trans hη)).trans_eq (add_halves ε))
  · obtain ⟨g, hg, he, hbound⟩ := fill (s := s) (by omega) hf
    simp only [ite_eq_right (show ¬s.card - 1 ≤ 1 by omega)] at hd
    exact ⟨g, hg, he, fun x hx z hz ↦ hbound x hx z _ fun y hy ↦ hd y hy z hz⟩

/-- The hyperspaces of every approximating tree have the fixed-point property. -/
theorem tree (hX : IsDendroid X) (T : TreeMap X) : HasFixedPointProperty (Family T.carrier P) := by
  have : CompactSpace T.carrier := T.tree.1.1
  have : Nonempty T.carrier := ⟨⟨_, T.mem T.root⟩⟩
  have : CompactSpace (Family T.carrier P) := Family.compact
  have : Nonempty (Family T.carrier P) := Family.inhabited
  apply fixedPoint_of_faces
  intro ε hε
  obtain ⟨δ, hδ, hp⟩ := small_paths (P := P) hX T (half_pos hε)
  let η := min (ε / 2) (δ / 3)
  have hpη : 0 < η := lt_min (half_pos hε) (by positivity)
  have hη : η ≤ ε / 2 := min_le_left _ _
  have hd : 2 * η < δ := by linarith [show η ≤ δ / 3 from min_le_right _ _]
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover
    (fun y : Family T.carrier P ↦ ball y η) (fun _ ↦ isOpen_ball)
    (fun y _ ↦ mem_iUnion.mpr ⟨y, mem_ball_self hpη⟩)
  refine ⟨↥s, inferInstance, fun i ↦ ball i.val η, fun k ↦ if k ≤ 1 then η else ε,
    fun _ ↦ isOpen_ball, ?_, ?_, ?_, controlled _ hη hd hp⟩
  · intro y
    obtain ⟨i, hi, hy⟩ := mem_iUnion₂.mp (hs (mem_univ y))
    exact ⟨⟨i, hi⟩, hy⟩
  · intro k
    dsimp only
    split
    · exact hη.trans (half_lt_self hε).le
    · exact le_rfl
  · intro i
    refine ⟨i.val, fun z hz ↦ ?_⟩
    rw [dist_comm]
    exact (mem_ball.mp hz).le

end TopologyByExample.OpenProblems.Solutions.TbeOp0696

end
end _Consolidated_031

-- Source: TbeOp0696.lean
section _Consolidated_032

/-!
# The fixed-point property for both hyperspaces of a dendroid

R. Cauty, *Sur l'approximation interne des dendroïdes par des arbres* (preprint, 2007),
p. 1, Corollary 1, states both conclusions as applications of the approximation
theorem (Theorem 1). See also R. Mańka, *Results and Problems in Fixed Point
Theory for Tree-Like Continua*, Topology Proceedings 39 (2012), 113–130,
Corollary 3.7 on p. 120.

We use the small retractions proved for TBE-OP-0058 and TBE-OP-0718. On a finite
arc hull, small paths and unions over connected parameter spaces yield the
controlled fillings needed to apply Brouwer's theorem. Pushing compact sets
forward along the small retractions then gives approximate fixed points on
the original hyperspace. Compactness gives a fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Metric TopologicalSpace
open TopologyByExample.OpenProblems.ContinuaAndDimension

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0696

open TbeOp0508 TbeOp0718 Family

/-- Taking direct images under small tree retractions gives approximate fixed
points in either hyperspace of the dendroid. -/
theorem dendroid {X : Type} [MetricSpace X] {P : Prop} (hX : IsDendroid X) :
    HasFixedPointProperty (Family X P) := by
  have : CompactSpace X := hX.1.1.2.1
  have : CompactSpace (Family X P) := Family.compact
  intro f hf
  apply fixedPoint_of_approx hf
  intro ε hε
  obtain ⟨T, _, hd⟩ := exists_tree hX (finite_empty : (∅ : Set X).Finite) hε
  let r (x : X) : T.carrier := ⟨T.map x, T.mem x⟩
  have hr : Continuous r := T.map.continuous.subtype_mk _
  let i : T.carrier → X := Subtype.val
  have hi : Continuous i := continuous_subtypeVal
  obtain ⟨A, hA⟩ := tree hX T (push r hr ∘ f ∘ push i hi)
    ((continuous_push hr).comp (hf.comp (continuous_push hi)))
  let B := push i hi A
  have heq : pts B = T.map '' pts (f B) := by
    have he : pts A = r '' pts (f B) := congrArg pts hA.symm
    change i '' pts A = _
    rw [he, image_image]
  refine ⟨B, ?_⟩
  change hausdorffDist (pts B) (pts (f B)) ≤ ε
  rw [heq]
  refine hausdorffDist_le_of_mem_dist hε.le ?_ ?_
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨x, hx, (dist_comm _ _).le.trans (hd x).le⟩
  · exact fun x hx ↦ ⟨_, mem_image_of_mem _ hx, (hd x).le⟩

/-- The hyperspace of subcontinua of a dendroid has the fixed-point property. -/
theorem subcontinua : DendroidSubcontinuaHyperspaceFPP := by
  intro X _ hX
  have : MetrizableSpace X := hX.1.2
  let : MetricSpace X := metrizableSpaceMetric X
  have : CompactSpace X := hX.1.1.2.1
  exact fixedPoint_of_homeomorph (Family.connected X) (dendroid hX)

/-- The full Vietoris hyperspace of a dendroid has the fixed-point property. -/
theorem full : DendroidVietorisHyperspaceFPP := by
  intro X _ hX
  have : MetrizableSpace X := hX.1.2
  let : MetricSpace X := metrizableSpaceMetric X
  have : CompactSpace X := hX.1.1.2.1
  exact fixedPoint_of_homeomorph (Family.all X) (dendroid hX)

end TopologyByExample.OpenProblems.Solutions.TbeOp0696

end
end _Consolidated_032
