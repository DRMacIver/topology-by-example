/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Stable
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Capture.Mixed.Cuts.Suborder
import TopologyByExample.Forcing.Forces.Semantic
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Complete embeddings of two-step iterations

Let one forcing be completely embedded in another one. Suppose that, in every generic extension,
the second iterand of the smaller iteration is a suborder of the other one, with the same
compatibility, and that its predense sets in the smaller extension remain predense. Then the
two-step iteration is completely embedded as well. The embedding extends the given one and sends
names to names with the same value.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Project

open Forcing Forcing.TransitiveModel SplitModel

variable {M : CTM.{u}} {R P : ForcingPoset M.carrier} {i : CompleteEmbedding R P}
  {Q₀ : ForcedPosetData M R} {Q : ForcedPosetData M P} {G : Set ZFSet.{u}}
  {p q r s σ τ : ZFSet.{u}}

section General

/-- A condition of an iteration evaluates to a condition of the second iterand. -/
theorem val_condition (hG : IsGeneric P G) (h : ZFSet.pair p τ ∈ twoStepP M P Q) (hp : p ∈ G) :
    val G τ ∈ (Q.eval hG).P := by
  obtain ⟨-, hτ, hf⟩ := mem_twoStepP.1 h
  rw [Q.eval_P hG]
  exact (truth_mem hG (trans Q.B_mem hτ) Q.Q_P_mem (Q.B_names _ hτ) Q.Q_P_name).2 ⟨p, hp, hf⟩

/-- The order of an iteration evaluates to the order of the second iterand. -/
theorem val_le (hG : IsGeneric P G)
    (h : (twoStepPoset M P Q).Le (ZFSet.pair p τ) (ZFSet.pair q σ)) (hp : p ∈ G) :
    (Q.eval hG).Le (val G τ) (val G σ) := by
  obtain ⟨h1, h2, -, hf⟩ := twoStepPoset_le_iff.1 h
  obtain ⟨-, hτ, -⟩ := mem_twoStepP.1 h1
  obtain ⟨-, hσ, -⟩ := mem_twoStepP.1 h2
  change ZFSet.pair (val G τ) (val G σ) ∈ (Q.eval hG).le
  rw [Q.eval_le hG, ← val_opairName hG.one_mem]
  exact (truth_mem hG (opairName_mem P.one_mem (trans Q.B_mem hτ) (trans Q.B_mem hσ)) Q.Q_le_mem
    (isName_opairName P.one_mem_P (Q.B_names _ hτ) (Q.B_names _ hσ)) Q.Q_le_name).2 ⟨p, hp, hf⟩

/-- Strengthening the first coordinate. -/
theorem first_le (h : ZFSet.pair p τ ∈ twoStepP M P Q) (hq : P.Le q p) :
    (twoStepPoset M P Q).Le (ZFSet.pair q τ) (ZFSet.pair p τ) := by
  obtain ⟨-, hτ, hf⟩ := mem_twoStepP.1 h
  have h1 := (twoStepPoset_le_iff.1 ((twoStepPoset M P Q).le_refl _ h)).2.2.2
  exact twoStepPoset_le_iff.2 ⟨mem_twoStepP.2 ⟨hq.mem_left, hτ, hf.mono hq⟩, h, hq, h1.mono hq⟩

/-- Conditions with compatible values are compatible. -/
theorem compat_of_val (hG : IsGeneric P G) (h : ZFSet.pair p τ ∈ twoStepP M P Q)
    (h' : ZFSet.pair q σ ∈ twoStepP M P Q) (hp : p ∈ G) (hq : q ∈ G)
    (hc : (Q.eval hG).Compat (val G τ) (val G σ)) :
    (twoStepPoset M P Q).Compat (ZFSet.pair p τ) (ZFSet.pair q σ) := by
  obtain ⟨-, hτ, hf⟩ := mem_twoStepP.1 h
  obtain ⟨-, hσ, hf'⟩ := mem_twoStepP.1 h'
  obtain ⟨y, hy, h1, h2⟩ := hc
  obtain ⟨μ, hμ, rfl⟩ := Successor.representative Q hG hy
  obtain ⟨r, hr, h3⟩ := Successor.force_below Q hG hp hτ hμ h1 hf
  obtain ⟨s, hs, h4⟩ := Successor.force_below Q hG hq hσ hμ h2 hf'
  obtain ⟨t, ht, htr, hts⟩ := hG.directed hr hs
  have h5 := first_le (twoStepPoset_le_iff.1 h3).1 htr
  have h6 := first_le (twoStepPoset_le_iff.1 h4).1 hts
  exact ⟨_, h5.mem_left, h5.trans h3, h6.trans h4⟩

end General

/-- The second iterands are nested in every generic extension. -/
structure Nested (i : CompleteEmbedding R P) (Q₀ : ForcedPosetData M R) (Q : ForcedPosetData M P) :
    Prop where
  one : ∀ G, ∀ hG : IsGeneric P G,
    (Q₀.eval (i.preimage_isGeneric hG)).one = (Q.eval hG).one
  le : ∀ G, ∀ hG : IsGeneric P G, ∀ p q,
    (Q₀.eval (i.preimage_isGeneric hG)).Le p q → (Q.eval hG).Le p q
  compat : ∀ G, ∀ hG : IsGeneric P G, ∀ p ∈ (Q₀.eval (i.preimage_isGeneric hG)).P,
    ∀ q ∈ (Q₀.eval (i.preimage_isGeneric hG)).P, (Q.eval hG).Compat p q →
      (Q₀.eval (i.preimage_isGeneric hG)).Compat p q
  predense : ∀ G, ∀ hG : IsGeneric P G, ∀ D ∈ (M.extend R (i.preimage_isGeneric hG)).carrier,
    D ⊆ (Q₀.eval (i.preimage_isGeneric hG)).P →
    (∀ p ∈ (Q₀.eval (i.preimage_isGeneric hG)).P,
      ∃ d ∈ D, (Q₀.eval (i.preimage_isGeneric hG)).Compat d p) →
    ∀ q ∈ (Q.eval hG).P, ∃ d ∈ D, (Q.eval hG).Compat d q

/-- The relation between a condition and its image. -/
def Lifts (i : CompleteEmbedding R P) (Q₀ : ForcedPosetData M R) (Q : ForcedPosetData M P)
    (v w : ZFSet.{u}) : Prop :=
  ∃ r ∈ R.P, ∃ σ ∈ Q₀.B, v = ZFSet.pair r σ ∧ ∃ τ ∈ Q.B, w = ZFSet.pair (apply i.fn r) τ ∧
    (∃ μ ∈ M.carrier, Translate.Rel R i.fn σ μ ∧ ForcesEq P (apply i.fn r) τ μ) ∧
    (σ = Q₀.qOne → τ = Q.qOne)

theorem def_lifts : Definable2 M.carrier (Lifts i Q₀ Q) := by
  have h1 := R.P_mem
  have h2 := Q₀.B_mem
  have h3 := Q.B_mem
  have h4 := Q₀.Q_one_mem
  have h5 := Q.Q_one_mem
  have h6 := i.fn_mem
  unfold Lifts
  zfdef [Translate.def_rel R, definable3_forcesEq P]

/-- A map which respects values. -/
structure Respects (i : CompleteEmbedding R P) (Q₀ : ForcedPosetData M R)
    (Q : ForcedPosetData M P) (f : ZFSet.{u}) : Prop where
  mem : f ∈ M.carrier
  func : ZFSet.IsFunc (twoStepP M R Q₀) (twoStepP M P Q) f
  one : ∀ r ∈ R.P, apply f (ZFSet.pair r Q₀.qOne) = ZFSet.pair (apply i.fn r) Q.qOne
  value : ∀ r σ, ZFSet.pair r σ ∈ twoStepP M R Q₀ → ∃ τ ∈ Q.B,
    apply f (ZFSet.pair r σ) = ZFSet.pair (apply i.fn r) τ ∧
    ∀ G, IsGeneric P G → apply i.fn r ∈ G → val G τ = val (i.preimage G) σ

namespace Nested

variable (h : Nested i Q₀ Q)
include h

theorem sub (hG : IsGeneric P G) (hp : p ∈ (Q₀.eval (i.preimage_isGeneric hG)).P) :
    p ∈ (Q.eval hG).P := (h.le G hG p p (ForcingPoset.le_refl _ _ hp)).mem_left

/-- There is a map of the iterations which respects values. -/
theorem exists_map : ∃ f, Respects i Q₀ Q f := by
  have hE := twoStepP_mem M R Q₀
  have hF := twoStepP_mem M P Q
  have hex (v) (hv : v ∈ twoStepP M R Q₀) : ∃ w ∈ twoStepP M P Q, Lifts i Q₀ Q v w := by
    obtain ⟨r, hr, σ, hσ, rfl⟩ := ZFSet.mem_prod.1 (ZFSet.sep_subset hv)
    have hir := i.apply_mem_P hr
    have hσM := trans Q₀.B_mem hσ
    have hσN := Q₀.B_names _ hσ
    have hμ := i.mapName_mem hσM
    have hμN := i.isName_mapName hσN
    have hval (G) (hG : IsGeneric P G) (hrG : apply i.fn r ∈ G) :
        val G (i.mapName σ) ∈ val G Q.qP := by
      have hH := i.preimage_isGeneric hG
      rw [i.val_mapName hσN, ← Q.eval_P hG]
      exact h.sub hG (val_condition hH hv ⟨hr, hrG⟩)
    have h1 : ForcesMem P (apply i.fn r) (i.mapName σ) Q.qP :=
      (forcesMem_iff_forall_generic M P hir hμ Q.Q_P_mem hμN Q.Q_P_name).2 hval
    obtain ⟨τ, hτ, hτe, hτ1⟩ : ∃ τ ∈ Q.B, ForcesEq P (apply i.fn r) τ (i.mapName σ) ∧
        (σ = Q₀.qOne → τ = Q.qOne) := by
      by_cases he : σ = Q₀.qOne
      · refine ⟨_, Q.Q_one_mem_B, ?_, fun _ ↦ rfl⟩
        refine (forcesEq_iff_forall_generic M P hir Q.Q_one_mem hμ Q.Q_one_name hμN).2
          fun G hG _ ↦ ?_
        rw [i.val_mapName hσN, he, ← Q.eval_one hG, ← h.one G hG,
          Q₀.eval_one (i.preimage_isGeneric hG)]
      obtain ⟨τ, hτ, hτe⟩ := Q.B_full _ hir _ hμ hμN h1
      exact ⟨τ, hτ, hτe, fun h ↦ (he h).elim⟩
    refine ⟨_, mem_twoStepP.2 ⟨hir, hτ, ?_⟩, r, hr, σ, hσ, rfl, τ, hτ, rfl,
      ⟨_, hμ, Translate.exists_rel i hσM, hτe⟩, hτ1⟩
    refine (forcesMem_iff_forall_generic M P hir (trans Q.B_mem hτ) Q.Q_P_mem
      (Q.B_names _ hτ) Q.Q_P_name).2 fun G hG hrG ↦ ?_
    rw [(forcesEq_iff_forall_generic M P hir (trans Q.B_mem hτ) hμ (Q.B_names _ hτ) hμN).1 hτe
      G hG hrG]
    exact hval G hG hrG
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hE hF def_lifts hex
  refine ⟨f, hf, hff, fun r hr ↦ ?_, fun r σ hv ↦ ?_⟩
  · obtain ⟨r', -, σ, -, he, τ, -, hw, -, h1⟩ := hfs _ (pair_one_mem_twoStepP hr)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 he
    rw [hw, h1 rfl]
  obtain ⟨r', hr, σ', hσ, he, τ, hτ, hw, ⟨μ, hμ, hrel, hf⟩, -⟩ := hfs _ hv
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 he
  obtain rfl := Translate.unique i (trans Q₀.B_mem hσ) hμ hrel
  refine ⟨τ, hτ, hw, fun G hG hrG ↦ ?_⟩
  rw [(forcesEq_iff_forall_generic M P (i.apply_mem_P hr) (trans Q.B_mem hτ) hμ (Q.B_names _ hτ)
    (i.isName_mapName (Q₀.B_names _ hσ))).1 hf G hG hrG, i.val_mapName (Q₀.B_names _ hσ)]

end Nested

namespace Respects

variable {f : ZFSet.{u}} (hf : Respects i Q₀ Q f) (h : Nested i Q₀ Q)
include hf h

theorem mono {v w : ZFSet.{u}} (hvw : (twoStepPoset M R Q₀).Le v w) :
    (twoStepPoset M P Q).Le (apply f v) (apply f w) := by
  have hv : v ∈ twoStepP M R Q₀ := hvw.mem_left
  have hw : w ∈ twoStepP M R Q₀ := hvw.mem_right
  obtain ⟨r, -, σ, -, rfl⟩ := ZFSet.mem_prod.1 (ZFSet.sep_subset hv)
  obtain ⟨s, -, τ, -, rfl⟩ := ZFSet.mem_prod.1 (ZFSet.sep_subset hw)
  obtain ⟨σ', hσ, h1, h2⟩ := hf.value _ _ hv
  obtain ⟨τ', hτ, h3, h4⟩ := hf.value _ _ hw
  have h5 : apply f _ ∈ twoStepP M P Q := apply_mem_codomain hf.func hv
  have h6 : apply f _ ∈ twoStepP M P Q := apply_mem_codomain hf.func hw
  have hrs := (twoStepPoset_le_iff.1 hvw).2.2.1
  have hir := i.mono _ hrs.mem_left _ hrs.mem_right hrs
  rw [h1] at h5 ⊢
  rw [h3] at h6 ⊢
  refine twoStepPoset_le_iff.2 ⟨h5, h6, hir, (forcesMem_iff_forall_generic M P hir.mem_left
    (opairName_mem P.one_mem (trans Q.B_mem hσ) (trans Q.B_mem hτ)) Q.Q_le_mem
    (isName_opairName P.one_mem_P (Q.B_names _ hσ) (Q.B_names _ hτ)) Q.Q_le_name).2
    fun G hG hrG ↦ ?_⟩
  rw [val_opairName hG.one_mem, h2 G hG hrG, h4 G hG (hG.upward hrG hir.mem_right hir),
    ← Q.eval_le hG]
  exact h.le G hG _ _ (val_le (i.preimage_isGeneric hG) hvw ⟨hrs.mem_left, hrG⟩)

theorem compat {v w : ZFSet.{u}} (hv : v ∈ twoStepP M R Q₀) (hw : w ∈ twoStepP M R Q₀)
    (hc : (twoStepPoset M P Q).Compat (apply f v) (apply f w)) :
    (twoStepPoset M R Q₀).Compat v w := by
  obtain ⟨r, hr, σ, -, rfl⟩ := ZFSet.mem_prod.1 (ZFSet.sep_subset hv)
  obtain ⟨s, hs, τ, -, rfl⟩ := ZFSet.mem_prod.1 (ZFSet.sep_subset hw)
  obtain ⟨σ', hσ, h1, h2⟩ := hf.value _ _ hv
  obtain ⟨τ', hτ, h3, h4⟩ := hf.value _ _ hw
  rw [h1, h3] at hc
  obtain ⟨z, hz, h5, h6⟩ := hc
  obtain ⟨p, hp, μ, hμ, rfl⟩ := ZFSet.mem_prod.1
    (ZFSet.sep_subset (show z ∈ twoStepP M P Q from hz))
  obtain ⟨G, hG, hpG⟩ := exists_generic M P hp
  have hr' := hG.upward hpG (i.apply_mem_P hr) (twoStepPoset_le_iff.1 h5).2.2.1
  have hs' := hG.upward hpG (i.apply_mem_P hs) (twoStepPoset_le_iff.1 h6).2.2.1
  have h7 := val_le hG h5 hpG
  have h8 := val_le hG h6 hpG
  rw [h2 G hG hr'] at h7
  rw [h4 G hG hs'] at h8
  have hH := i.preimage_isGeneric hG
  exact compat_of_val hH hv hw ⟨hr, hr'⟩ ⟨hs, hs'⟩ (h.compat G hG _
    (val_condition hH hv ⟨hr, hr'⟩) _ (val_condition hH hw ⟨hs, hs'⟩) ⟨_, h7.mem_left, h7, h8⟩)

theorem reduction {x : ZFSet.{u}} (hx : x ∈ twoStepP M P Q) : ∃ v ∈ twoStepP M R Q₀,
    ∀ w ∈ twoStepP M R Q₀, (twoStepPoset M R Q₀).Le w v →
      (twoStepPoset M P Q).Compat (apply f w) x := by
  by_contra! hno
  obtain ⟨p, hp, τ, hτ, rfl⟩ := ZFSet.mem_prod.1 (ZFSet.sep_subset hx)
  have hE := twoStepP_mem M R Q₀
  have hxM := trans (twoStepP_mem M P Q) hx
  have hfM := hf.mem
  have hRP := R.P_mem
  have hB := Q₀.B_mem
  -- a name for the values of the conditions which are incompatible with the given one
  let Bad (v : ZFSet.{u}) := v ∈ twoStepP M R Q₀ ∧
    ¬ (twoStepPoset M P Q).Compat (apply f v) (ZFSet.pair p τ)
  have hbad : Definable1 M.carrier Bad := by
    have hc : Definable2 M.carrier (twoStepPoset M P Q).Compat := CaptureCuts.def_compat _
    unfold Bad
    zfdef [hc]
  let N := ZFSet.pairSep (fun σ r ↦ Bad (ZFSet.pair r σ)) Q₀.B R.P
  have hN : N ∈ M.carrier := pairSep_mem (by zfdef [hbad]) hB hRP
  have hNn : IsName R.P N := isName_iff.2 fun z hz ↦ by
    obtain ⟨σ, hσ, r, hr, rfl, -⟩ := ZFSet.mem_pairSep.1 hz
    exact ⟨σ, r, rfl, hr, Q₀.B_names _ hσ⟩
  obtain ⟨G, hG, hpG⟩ := exists_generic M P hp
  have hH := i.preimage_isGeneric hG
  have hq := val_condition hG hx hpG
  have hmem {y} : y ∈ val (i.preimage G) N ↔ ∃ r ∈ i.preimage G, ∃ σ,
      Bad (ZFSet.pair r σ) ∧ val (i.preimage G) σ = y := by
    rw [mem_val]
    constructor
    · rintro ⟨σ, r, hz, hr, rfl⟩
      exact ⟨r, hr, σ, (pair_mem_pairSep.1 hz).2.2, rfl⟩
    rintro ⟨r, hr, σ, hb, rfl⟩
    exact ⟨σ, r, pair_mem_pairSep.2 ⟨(mem_twoStepP.1 hb.1).2.1, hr.1, hb⟩, hr, rfl⟩
  obtain ⟨d, hd, hdc⟩ := h.predense G hG (val (i.preimage G) N) ⟨N, hN, hNn, rfl⟩
    (fun y hy ↦ by
      obtain ⟨r, hr, σ, hb, rfl⟩ := hmem.1 hy
      exact val_condition hH hb.1 hr)
    (fun y hy ↦ by
      obtain ⟨σ, hσ, rfl⟩ := Successor.representative Q₀ hH hy
      have hσM := trans Q₀.B_mem hσ
      rw [Q₀.eval_P hH] at hy
      obtain ⟨r, hr, hrσ⟩ := (truth_mem hH hσM Q₀.Q_P_mem (Q₀.B_names _ hσ) Q₀.Q_P_name).1 hy
      have hv : ZFSet.pair r σ ∈ twoStepP M R Q₀ := mem_twoStepP.2 ⟨hr.1, hσ, hrσ⟩
      have hvM := trans hE hv
      obtain ⟨s, hs, ⟨μ, hμ, hb, hle⟩, -⟩ := hH.meets_definable_denseBelow hr
        (Q := fun s ↦ ∃ μ ∈ Q₀.B, Bad (ZFSet.pair s μ) ∧
          (twoStepPoset M R Q₀).Le (ZFSet.pair s μ) (ZFSet.pair r σ))
        (by zfdef [hbad, definable_le (twoStepPoset M R Q₀)]) fun s _ hsr ↦ by
          have h1 := first_le hv hsr
          obtain ⟨w, hw, hws, hwc⟩ := hno _ h1.mem_left
          obtain ⟨t, ht, μ, hμ, rfl⟩ := ZFSet.mem_prod.1 (ZFSet.sep_subset hw)
          exact ⟨t, ht, (twoStepPoset_le_iff.1 hws).2.2.1, μ, hμ, ⟨hw, hwc⟩, hws.trans h1⟩
      exact ⟨_, hmem.2 ⟨s, hs, μ, hb, rfl⟩, ForcingPoset.Compat.of_le (val_le hH hle hs)⟩)
    _ hq
  obtain ⟨r, hr, σ, hb, rfl⟩ := hmem.1 hd
  obtain ⟨τ', hτ', h1, h2⟩ := hf.value _ _ hb.1
  have h3 : apply f _ ∈ twoStepP M P Q := apply_mem_codomain hf.func hb.1
  rw [h1] at h3
  refine hb.2 ?_
  rw [h1]
  refine compat_of_val hG h3 hx hr.2 hpG ?_
  rwa [h2 G hG hr.2]

/-- The complete embedding given by a map which respects values. -/
def embedding : CompleteEmbedding (twoStepPoset M R Q₀) (twoStepPoset M P Q) where
  fn := f
  fn_mem := hf.mem
  isFunc := hf.func
  map_one := by
    change apply f (ZFSet.pair R.one Q₀.qOne) = ZFSet.pair P.one Q.qOne
    rw [hf.one _ R.one_mem_P, i.map_one]
  mono _ _ _ _ hvw := hf.mono h hvw
  incompat v hv w hw hn hc := hn (hf.compat h hv hw hc)
  reduction _ hx := hf.reduction h hx

end Respects

/-- **The complete embedding of the iterations.** It extends the given embedding, and it sends the
name of a condition of the smaller iterand to a name with the same value. -/
theorem Nested.exists_embedding (h : Nested i Q₀ Q) :
    ∃ j : CompleteEmbedding (twoStepPoset M R Q₀) (twoStepPoset M P Q),
      (∀ r ∈ R.P, apply j.fn (apply (twoStepFstEmbedding M R Q₀).fn r) =
        apply (twoStepFstEmbedding M P Q).fn (apply i.fn r)) ∧
      ∀ r σ, ZFSet.pair r σ ∈ twoStepP M R Q₀ → ∃ τ ∈ Q.B,
        apply j.fn (ZFSet.pair r σ) = ZFSet.pair (apply i.fn r) τ ∧
        ∀ G, IsGeneric P G → apply i.fn r ∈ G → val G τ = val (i.preimage G) σ := by
  obtain ⟨f, hf⟩ := h.exists_map
  refine ⟨hf.embedding h, fun r hr ↦ ?_, hf.value⟩
  rw [twoStepFstEmbedding_apply hr, twoStepFstEmbedding_apply (i.apply_mem_P hr)]
  exact hf.one r hr

assert_standard_axioms Nested.exists_embedding

end TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Project
