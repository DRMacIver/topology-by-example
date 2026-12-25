/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.RemapStepFan
public import TopologyByExample.Forcing.CaptureWideModels.WideStageBorel
public import TopologyByExample.Forcing.CaptureWideModels.WideStageBorelDecide
public import TopologyByExample.Forcing.CaptureBorelStep.Link

/-!
# Case 2 Borel-cone (`C_l ↾ B`) successor step on `RemapStageData`

Packages the complete Case 2 `C_l ↾ B` successor transition
`RemapStageData s c P_tag δ → RemapStageData s c P_tag (insert δ δ)`
(with `kd := .borel`, so `remapEntryAt` uses projection level `n + 1`!):

1. `PairIter.pushBorelOfTable`: pushes a caller-supplied
   `BorelTable (normPoset I.poset) X_b l B T` onto `I : PairIter`, yielding
   the exact `PairTest ↔ row` equivalence.
2. `borel_eval_remap_eq_succ`: exact evaluation preservation at level `n + 1`
   along `S.emb n (k + 1)` for a coherent sequence of `BorelTable`s whose
   `baseTag` and out-of-slice tags (outside `InSliceUpTo (n + 1)`) evaluate
   to the top cone `B_n`.
3. `RemapStageData.borel_mono_remap`, `RemapStageData.borel_compat_meet_remap`,
   and `RemapStageData.push_borel_remap`: full Case 2 successor transition
   using `borel_max_antichain_stays_max`, `predense_push_remap_of_fiber`,
   and `exists_disjoint_fiber_force`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CapturePatterns CaptureEvents CaptureStart
open CaptureIteration CaptureIteration.Plan CaptureTheta CaptureWide
open CaptureBorelStep CaptureTraces TagPartition

/-! ### 1. Pushing a caller-supplied `BorelTable` onto `PairIter` -/

/-- Helper: definability of `x = normElem one p` inside `M.carrier`. -/
private theorem def_normElem_rsb {M : CTM.{u}} (one : ZFSet.{u}) (hone : one ∈ M.carrier) :
    Definable2 M.carrier fun x p ↦ x = normElem one p :=
  def_normElem_eq_rf one hone

/-- Extend `I : PairIter C B₀ f j` by a Case 2 `C_l ↾ B` row built from a
caller-supplied `BorelTable (normPoset I.poset) X_b l B T`. -/
theorem PairIter.pushBorelOfTable {M : CTM.{u}} {C : Plan M.carrier true}
    {B₀ : ForcingPoset M.carrier} {j f X_b l B T : ZFSet.{u}}
    (I : PairIter C B₀ f j) (hj : j ∈ C.κ)
    (tbl : BorelTable (normPoset I.poset) X_b l B T) :
    ∃ y ∈ M.carrier,
      PairIter C B₀ (insert (ZFSet.pair j y) (restrict f j)) (insert j j) ∧
      (∀ {a u e e'},
        PairTest (insert (ZFSet.pair j y) (restrict f j)) j a u e e' →
        u ∈ C.pool j ∧ e ∈ entries M.carrier true ∧ e' ∈ entries M.carrier true) ∧
      ∀ a ∈ B₀.P, ∀ u ∈ C.pool j, ∀ e ∈ entries M.carrier true,
        ∀ e' ∈ entries M.carrier true,
        PairTest (insert (ZFSet.pair j y) (restrict f j)) j a u e e' ↔
          ZFSet.pair (normElem I.poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
            row M.carrier (normPoset I.poset).P (normPoset I.poset).le T true := by
  let R := row M.carrier (normPoset I.poset).P (normPoset I.poset).le T true
  have _ : R ∈ M.carrier :=
    row_mem (normPoset I.poset).P_mem (normPoset I.poset).le_mem tbl.mem true
  let y := ZFSet.sep (fun z ↦ ∃ p ∈ I.poset.P, ∃ e ∈ entries M.carrier true,
    ∃ e' ∈ entries M.carrier true, z = ZFSet.pair p (ZFSet.pair e e') ∧
      ZFSet.pair (normElem I.poset.one p) (ZFSet.pair e e') ∈ R)
    (ZFSet.prod I.poset.P (ZFSet.prod (entries M.carrier true) (entries M.carrier true)))
  have hy_mem : y ∈ M.carrier := by
    have _ := I.poset.P_mem; have _ := entries_mem (V := M.carrier) true
    have hne := def_normElem_rsb I.poset.one I.poset.one_mem
    have hd : Definable1 M.carrier fun z ↦
        ∃ p ∈ I.poset.P, ∃ e ∈ entries M.carrier true, ∃ e' ∈ entries M.carrier true,
          z = ZFSet.pair p (ZFSet.pair e e') ∧
          ∃ x ∈ (normPoset I.poset).P, x = normElem I.poset.one p ∧
            ZFSet.pair x (ZFSet.pair e e') ∈ R := by
      have _ := (normPoset I.poset).P_mem
      zfdef [hne]
    exact sep_mem_of_definable
      (hd.of_iff fun _ _ ↦ exists_congr fun _ ↦ and_congr_right fun hp ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦ exists_congr fun _ ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦
          ⟨fun ⟨_, _, he, hr⟩ ↦ he ▸ hr,
           fun hr ↦ ⟨_, mem_normDom.mpr ⟨_, hp, rfl⟩, rfl, hr⟩⟩)
      (prod_mem I.poset.P_mem (prod_mem (entries_mem true) (entries_mem true)))
  have hmem_y : ∀ {a u e e'}, a ∈ B₀.P → u ∈ C.pool j →
      e ∈ entries M.carrier true → e' ∈ entries M.carrier true →
      (ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e') ∈ y ↔
        ZFSet.pair (normElem I.poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈ R) := by
    intro a u e e' ha hu he he'
    simp only [y, ZFSet.mem_sep]
    constructor
    · rintro ⟨_, p, _, e₁, _, e₁', _, hp, hr⟩
      obtain ⟨rfl, hpe⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
      exact hr
    · intro hr
      exact ⟨ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, ZFSet.pair_mem_prod.mpr ⟨he, he'⟩⟩,
        ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, e, he, e', he', rfl, hr⟩
  have hlaw : PairLaw C B₀ (insert (ZFSet.pair j y) (restrict f j)) j := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro a u e ha hu he
      rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he he]
      have hp : normElem I.poset.one (ZFSet.pair a u) ∈ (normPoset I.poset).P :=
        mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hu⟩, rfl⟩
      exact (tbl.row_iff hp he he).mpr fun _ _ _ _ hx ↦ hx
    · intro a u e e' e'' ha hu he he' he'' h1 h2
      rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he he'']
      rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he he'] at h1
      rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he' he''] at h2
      have hp : normElem I.poset.one (ZFSet.pair a u) ∈ (normPoset I.poset).P :=
        mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hu⟩, rfl⟩
      refine (tbl.row_iff hp he he'').mpr fun G hG hGm x hx ↦ ?_
      exact (tbl.row_iff hp he' he'').mp h2 G hG hGm ((tbl.row_iff hp he he').mp h1 G hG hGm hx)
    · intro a b u v e e' hab hu hv huv he he' h1
      rw [PairTest, apply_insert_restrict_self_pp I,
        hmem_y hab.mem_left (mem_pool.mpr hu) he he']
      rw [PairTest, apply_insert_restrict_self_pp I,
        hmem_y hab.mem_right (mem_pool.mpr hv) he he'] at h1
      have hlt : ∀ l₀ ∈ j, apply f l₀ = apply (insert (ZFSet.pair j y) (restrict f j)) l₀ :=
        fun l₀ hl₀ ↦ (apply_insert_restrict_lt_pp I hl₀).symm
      have hle : I.poset.Le (ZFSet.pair a u) (ZFSet.pair b v) :=
        I.le_iff.mpr ⟨hab.mem_left, mem_pool.mpr hu, hab.mem_right, mem_pool.mpr hv, hab,
          (pairExtends_congr_lt hlt hv).mpr huv⟩
      have hp₁ := ZFSet.pair_mem_prod.mpr ⟨hab.mem_left, mem_pool.mpr hu⟩
      have hp₂ := ZFSet.pair_mem_prod.mpr ⟨hab.mem_right, mem_pool.mpr hv⟩
      refine (tbl.row_iff (mem_normDom.mpr ⟨_, hp₁, rfl⟩) he he').mpr fun G hG hGm ↦
        (tbl.row_iff (mem_normDom.mpr ⟨_, hp₂, rfl⟩) he he').mp h1 G hG
          (hG.upward hGm (mem_normDom.mpr ⟨_, hp₂, rfl⟩) ((normPoset_le hp₁ hp₂).mpr hle))
    · intro n ξ η hn hξ hη
      obtain ⟨ζ, hζ, hm⟩ := tbl.meet hn hξ hη
      refine ⟨ζ, hζ, fun a ha u hu ↦ ?_⟩
      have hidx : n ∈ letters M.carrier true := hn
      have hξe := ZFSet.pair_mem_prod.mpr ⟨hidx, hξ⟩
      have hηe := ZFSet.pair_mem_prod.mpr ⟨hidx, hη⟩
      have hζe := ZFSet.pair_mem_prod.mpr ⟨hidx, hζ⟩
      have hp : normElem I.poset.one (ZFSet.pair a u) ∈ (normPoset I.poset).P :=
        mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, rfl⟩
      rw [PairTest, PairTest, apply_insert_restrict_self_pp I,
        hmem_y ha hu hζe hξe, hmem_y ha hu hζe hηe]
      exact ⟨(tbl.row_iff hp hζe hξe).mpr fun G hG _ x hx ↦
          (ZFSet.mem_inter.mp (hm G hG ▸ hx)).1,
        (tbl.row_iff hp hζe hηe).mpr fun G hG _ x hx ↦
          (ZFSet.mem_inter.mp (hm G hG ▸ hx)).2⟩
  refine ⟨y, hy_mem, I.pushLaw hj hy_mem hlaw, ?_, fun a ha u hu e he e' he' ↦ ?_⟩
  · intro a u e e' hpt
    rw [PairTest, apply_insert_restrict_self_pp I] at hpt
    obtain ⟨hmem, -⟩ := ZFSet.mem_sep.mp hpt
    obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp hmem
    exact ⟨(ZFSet.pair_mem_prod.mp h1).2, (ZFSet.pair_mem_prod.mp h2).1,
      (ZFSet.pair_mem_prod.mp h2).2⟩
  · rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha hu he he']

/-! ### 2. Level `n + 1` evaluation preservation for Borel tables -/

/-- Exact evaluation preservation across arbitrary `k : ℕ` at projection level
`n + 1` for any coherent sequence of `BorelTable`s whose `baseTag` and
out-of-slice tags (outside `InSliceUpTo (n + 1)`) evaluate to `val G (B n)`. -/
theorem borel_eval_remap_eq_succ {M : CTM.{u}} (P_tag : TagPartition M) {kinds δ : ZFSet.{u}}
    (hborel : apply kinds δ = CoordKind.borel.toZF)
    {Q : ℕ → ForcingPoset M.carrier} {B T : ℕ → ZFSet.{u}}
    (emb : ∀ n k, CompleteEmbedding (Q n) (Q (n + k)))
    (hemb0 : ∀ n, ∀ p ∈ (Q n).P, apply (emb n 0).fn p = p)
    (hcomm : ∀ n k r, ∀ p ∈ (Q n).P,
      apply (emb n (k + r)).fn p = apply (emb (n + k) r).fn (apply (emb n k).fn p))
    (hT_base : ∀ n, ∀ r ∈ aleph1In M.carrier, ∀ G, IsGeneric (Q n) G →
      val G (apply (T n) (ZFSet.pair r P_tag.baseTag)) = val G (B n))
    (hT_out : ∀ n, ∀ r ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier,
      ¬ P_tag.InSliceUpTo (n + 1) ξ → ∀ G, IsGeneric (Q n) G →
        val G (apply (T n) (ZFSet.pair r ξ)) = val G (B n))
    (hstep : ∀ n, ∀ r ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier,
      P_tag.InSliceUpTo (n + 1) ξ → ∀ G, IsGeneric (Q (n + 1)) G →
        val G (apply (T (n + 1)) (ZFSet.pair r ξ)) =
          val ((emb n 1).preimage G) (apply (T n) (ZFSet.pair r ξ)))
    (n k : ℕ) {e : ZFSet.{u}} (he : e ∈ entries M.carrier true)
    (G : Set ZFSet.{u}) (hG : IsGeneric (Q (n + k)) G) :
    val G (apply (T (n + k)) (remapEntryAt P_tag kinds (n + 1) δ e)) =
      val ((emb n k).preimage G) (apply (T n) e) := by
  obtain ⟨r, hr, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp he
  rw [remapEntryAt_borel P_tag kinds (n + 1) hborel, P_tag.remapEntry_pair]
  have hpre0 : ∀ H, IsGeneric (Q n) H → (emb n 0).preimage H = H := fun H hH ↦ by
    ext p; constructor
    · rintro ⟨hp, h⟩; rwa [hemb0 n p hp] at h
    · intro hp; exact ⟨hH.subset hp, by rwa [hemb0 n p (hH.subset hp)]⟩
  have hpreS : ∀ a b H, (emb a b).preimage ((emb (a + b) 1).preimage H) =
      (emb a (b + 1)).preimage H := fun a b H ↦ by
    ext p; constructor
    · rintro ⟨hp, _, h⟩; exact ⟨hp, by rwa [hcomm a b 1 p hp]⟩
    · rintro ⟨hp, h⟩; exact ⟨hp, (emb a b).apply_mem_P hp, by rwa [← hcomm a b 1 p hp]⟩
  have hstay : ∀ (t : ℕ) (ζ : ZFSet.{u}), ζ ∈ aleph1In M.carrier →
      P_tag.InSliceUpTo (n + 1) ζ →
      ∀ H, IsGeneric (Q (n + t)) H →
        val H (apply (T (n + t)) (ZFSet.pair r ζ)) =
          val ((emb n t).preimage H) (apply (T n) (ZFSet.pair r ζ)) := by
    intro t
    induction t with
    | zero =>
      intro ζ _ _ H hH
      change val H (apply (T n) (ZFSet.pair r ζ)) = val ((emb n 0).preimage H) _
      rw [hpre0 H hH]
    | succ t ih =>
      intro ζ hζ hζs H hH
      have h1 := hstep (n + t) r hr ζ hζ
        (hζs.mono P_tag (Nat.add_le_add_right (Nat.le_add_right n t) 1)) H hH
      have h2 := ih ζ hζ hζs ((emb (n + t) 1).preimage H) ((emb (n + t) 1).preimage_isGeneric hH)
      exact h1.trans (h2.trans (congrArg (fun F ↦ val F (apply (T n) (ZFSet.pair r ζ)))
        (hpreS n t H)))
  by_cases hξs : P_tag.InSliceUpTo (n + 1) ξ
  · rw [P_tag.projTag_eq_of_inSlice (n + 1) hξs]
    exact hstay k ξ hξ hξs G hG
  · have hproj : P_tag.projTag (n + 1) ξ = P_tag.baseTag := by
      unfold TagPartition.projTag; simp [hξs]
    rw [hproj, hstay k P_tag.baseTag P_tag.baseTag_mem (P_tag.baseTag_inSlice (n + 1)) G hG]
    rw [hT_base n r hr ((emb n k).preimage G) ((emb n k).preimage_isGeneric hG),
      hT_out n r hr ξ hξ hξs ((emb n k).preimage G) ((emb n k).preimage_isGeneric hG)]

/-! ### 3. Case 2 `C_l ↾ B` successor step on `RemapStageData` -/

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

namespace RemapStageData

/-- Helper: `S.emb n (k + 1)` sends `(a, u)` to `(pad a, remapCondAt P_tag S.kinds (n + 1) u)`. -/
private theorem apply_emb_succ_pair_borel (S : RemapStageData s c P_tag δ) (n k : ℕ)
    {a u : ZFSet.{u}} (ha : a ∈ (extraZeroLift s c n).P) (hu : u ∈ s.base.pool δ) :
    apply (S.emb n (k + 1)).fn (ZFSet.pair a u) =
      ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn a)
        (remapCondAt P_tag S.kinds (n + 1) u) := by
  rw [S.apply_emb_succ n k (ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩)]
  exact apply_remapGraph P_tag S.kinds_mem (n + 1) (S.iters n) (S.iters (n + (k + 1)))
    (padRightEmbedLift s c n (k + 1)) ha hu

/-- Forward monotonicity of `BorelTable` comparison rows along `S.emb n (k + 1)`. -/
theorem borel_mono_remap (S : RemapStageData s c P_tag δ)
    (X_b l : ZFSet.{u}) (B T : ℕ → ZFSet.{u})
    (tbl : ∀ n, BorelTable (normPoset (S.iters n).poset) X_b l (B n) (T n))
    (hval : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      ∀ e ∈ entries s.middle.carrier true,
        val (normFilter (S.iters (n + (k + 1))).poset G)
          (apply (T (n + (k + 1)))
            (remapEntryAt P_tag (insert (ZFSet.pair δ CoordKind.borel.toZF) (restrict S.kinds δ))
              (n + 1) δ e)) =
        val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (apply (T n) e))
    (n k : ℕ) :
    ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
        row s.middle.carrier (normPoset (S.iters n).poset).P
          (normPoset (S.iters n).poset).le (T n) true →
      ZFSet.pair (normElem (S.iters (n + (k + 1))).poset.one
          (ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn a)
            (remapCondAt P_tag S.kinds (n + 1) u)))
        (ZFSet.pair
          (remapEntryAt P_tag (insert (ZFSet.pair δ CoordKind.borel.toZF) (restrict S.kinds δ))
            (n + 1) δ e)
          (remapEntryAt P_tag (insert (ZFSet.pair δ CoordKind.borel.toZF) (restrict S.kinds δ))
            (n + 1) δ e')) ∈
        row s.middle.carrier (normPoset (S.iters (n + (k + 1))).poset).P
          (normPoset (S.iters (n + (k + 1))).poset).le (T (n + (k + 1))) true := by
  intro a ha u hu e he e' he' hr
  let kinds' := insert (ZFSet.pair δ CoordKind.borel.toZF) (restrict S.kinds δ)
  have hp : ZFSet.pair a u ∈ (S.iters n).poset.P := ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩
  have hpp := ZFSet.pair_mem_prod.mpr
    ⟨apply_mem_codomain (padRightEmbedLift s c n (k + 1)).isFunc ha,
      mem_pool.mpr (valid_remapCondAt P_tag S.kinds_mem (n + 1) (mem_pool.mp hu) (S.iters n).mem)⟩
  have hnp : normElem (S.iters n).poset.one (ZFSet.pair a u) ∈
      (normPoset (S.iters n).poset).P := mem_normDom.mpr ⟨ZFSet.pair a u, hp, rfl⟩
  have hnpp : normElem (S.iters (n + (k + 1))).poset.one
      (ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn a)
        (remapCondAt P_tag S.kinds (n + 1) u)) ∈
      (normPoset (S.iters (n + (k + 1))).poset).P := mem_normDom.mpr ⟨_, hpp, rfl⟩
  have hre := remapEntryAt_mem P_tag kinds' (n + 1) δ he
  have hre' := remapEntryAt_mem P_tag kinds' (n + 1) δ he'
  refine ((tbl (n + (k + 1))).row_iff hnpp hre hre').mpr fun G' hG' hmem ↦ ?_
  let G := unnormFilter (S.iters (n + (k + 1))).poset G'
  have hG := unnormFilter_generic hG'
  have hG'_eq := normFilter_unnormFilter hG'
  have hemb_in : apply (S.emb n (k + 1)).fn (ZFSet.pair a u) ∈ G := by
    rw [S.apply_emb_succ_pair_borel n k ha hu]; exact ⟨hpp, hmem⟩
  have hG₀' := normFilter_generic ((S.emb n (k + 1)).preimage_isGeneric hG)
  have hsub := ((tbl n).row_iff hnp he he').mp hr _ hG₀' ⟨ZFSet.pair a u, ⟨hp, hemb_in⟩, rfl⟩
  rw [← hG'_eq, hval n k G hG e he, hval n k G hG e' he']
  exact hsub

set_option linter.longDeclaration false in
/-- Inter-guide compatibility absoluteness for `BorelTable` along
`S.emb n (k + 1)` with `remapEntryAt` at level `n + 1`. -/
theorem borel_compat_meet_remap (S : RemapStageData s c P_tag δ)
    (X_b l : ZFSet.{u}) (B T : ℕ → ZFSet.{u})
    (tbl : ∀ n, BorelTable (normPoset (S.iters n).poset) X_b l (B n) (T n))
    (hW₀W₁ : ∀ n k, ∀ G, ∀ hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      (s.middle.extend (normPoset (S.iters n).poset)
        (normFilter_generic ((S.emb n (k + 1)).preimage_isGeneric hG))).carrier ⊆
      (s.middle.extend (normPoset (S.iters (n + (k + 1))).poset) (normFilter_generic hG)).carrier)
    (hval : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      ∀ e ∈ entries s.middle.carrier true,
        val (normFilter (S.iters (n + (k + 1))).poset G)
          (apply (T (n + (k + 1)))
            (remapEntryAt P_tag (insert (ZFSet.pair δ CoordKind.borel.toZF) (restrict S.kinds δ))
              (n + 1) δ e)) =
        val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (apply (T n) e))
    (n k : ℕ) :
    ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ b ∈ (extraZeroLift s c n).P, ∀ v ∈ s.base.pool δ,
      ∀ e₁ ∈ entries s.middle.carrier true, ∀ e₂ ∈ entries s.middle.carrier true,
      ∀ c₁ ∈ (extraZeroLift s c (n + (k + 1))).P, ∀ w₁ ∈ s.base.pool δ, ∀ e_w,
        (S.iters (n + (k + 1))).poset.Le (ZFSet.pair c₁ w₁)
          (ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn a)
            (remapCondAt P_tag S.kinds (n + 1) u)) →
        (S.iters (n + (k + 1))).poset.Le (ZFSet.pair c₁ w₁)
          (ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn b)
            (remapCondAt P_tag S.kinds (n + 1) v)) →
        ZFSet.pair (normElem (S.iters (n + (k + 1))).poset.one (ZFSet.pair c₁ w₁))
          (ZFSet.pair e_w
            (remapEntryAt P_tag (insert (ZFSet.pair δ CoordKind.borel.toZF) (restrict S.kinds δ))
              (n + 1) δ e₁)) ∈
          row s.middle.carrier (normPoset (S.iters (n + (k + 1))).poset).P
            (normPoset (S.iters (n + (k + 1))).poset).le (T (n + (k + 1))) true →
        ZFSet.pair (normElem (S.iters (n + (k + 1))).poset.one (ZFSet.pair c₁ w₁))
          (ZFSet.pair e_w
            (remapEntryAt P_tag (insert (ZFSet.pair δ CoordKind.borel.toZF) (restrict S.kinds δ))
              (n + 1) δ e₂)) ∈
          row s.middle.carrier (normPoset (S.iters (n + (k + 1))).poset).P
            (normPoset (S.iters (n + (k + 1))).poset).le (T (n + (k + 1))) true →
        ∃ c₀ ∈ (extraZeroLift s c n).P, ∃ w₀ ∈ s.base.pool δ,
          ∃ e₃ ∈ entries s.middle.carrier true,
          (S.iters n).poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair a u) ∧
          (S.iters n).poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair b v) ∧
          ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair c₀ w₀))
            (ZFSet.pair e₃ e₁) ∈
            row s.middle.carrier (normPoset (S.iters n).poset).P
              (normPoset (S.iters n).poset).le (T n) true ∧
          ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair c₀ w₀))
            (ZFSet.pair e₃ e₂) ∈
            row s.middle.carrier (normPoset (S.iters n).poset).P
              (normPoset (S.iters n).poset).le (T n) true := by
  intro a ha u hu b hb v hv e₁ he₁ e₂ he₂ c₁ hc₁ w₁ hw₁ e_w hle1 hle2 hr1 hr2
  let kinds' := insert (ZFSet.pair δ CoordKind.borel.toZF) (restrict S.kinds δ)
  have hp_a := ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩
  have hp_b := ZFSet.pair_mem_prod.mpr ⟨hb, hv⟩
  have hp_c := ZFSet.pair_mem_prod.mpr ⟨hc₁, hw₁⟩
  have hew : e_w ∈ entries s.middle.carrier true :=
    (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hr1)).2).1
  have hre₁ := remapEntryAt_mem P_tag kinds' (n + 1) δ he₁
  have hre₂ := remapEntryAt_mem P_tag kinds' (n + 1) δ he₂
  obtain ⟨G₁, hG₁, hc₁G⟩ := exists_generic s.middle (S.iters (n + (k + 1))).poset hp_c
  let G₁' := normFilter (S.iters (n + (k + 1))).poset G₁
  have hG₁' := normFilter_generic hG₁
  let G₀ := (S.emb n (k + 1)).preimage G₁
  have hG₀ := (S.emb n (k + 1)).preimage_isGeneric hG₁
  let G₀' := normFilter (S.iters n).poset G₀
  have hG₀' := normFilter_generic hG₀
  have hsubW := hW₀W₁ n k G₁ hG₁
  have ha_G₀ : ZFSet.pair a u ∈ G₀ := ⟨hp_a, by
    rw [S.apply_emb_succ_pair_borel n k ha hu]; exact hG₁.upward hc₁G hle1.mem_right hle1⟩
  have hb_G₀ : ZFSet.pair b v ∈ G₀ := ⟨hp_b, by
    rw [S.apply_emb_succ_pair_borel n k hb hv]; exact hG₁.upward hc₁G hle2.mem_right hle2⟩
  have hnc : normElem (S.iters (n + (k + 1))).poset.one (ZFSet.pair c₁ w₁) ∈
      (normPoset (S.iters (n + (k + 1))).poset).P := mem_normDom.mpr ⟨ZFSet.pair c₁ w₁, hp_c, rfl⟩
  have hsub₁ := ((tbl (n + (k + 1))).row_iff hnc hew hre₁).mp hr1 _ hG₁' ⟨_, hc₁G, rfl⟩
  have hsub₂ := ((tbl (n + (k + 1))).row_iff hnc hew hre₂).mp hr2 _ hG₁' ⟨_, hc₁G, rfl⟩
  rw [hval n k G₁ hG₁ e₁ he₁] at hsub₁
  rw [hval n k G₁ hG₁ e₂ he₂] at hsub₂
  have hA₁ := mem_restrictBelow.mp ((tbl n).cond G₀' hG₀' he₁)
  have hA₂ := mem_restrictBelow.mp ((tbl n).cond G₀' hG₀' he₂)
  have hAw := mem_restrictBelow.mp ((tbl (n + (k + 1))).cond G₁' hG₁' hew)
  let W₀ := (s.middle.extend _ hG₀').carrier
  let W₁ := (s.middle.extend _ hG₁').carrier
  have hx₀ : X_b ∈ W₀ := subset_genericExtension _ hG₀'.one_mem (tbl n).cone.hx
  have hl₀ : l ∈ W₀ := subset_genericExtension _ hG₀'.one_mem
    (s.middle.model.trans omega_mem (tbl n).cone.hl)
  have h12_b : val G₀' (apply (T n) e₁) ∩ val G₀' (apply (T n) e₂) ∈ borel W₀ X_b l :=
    borel_inter hx₀ hl₀ (mem_positives.mp hA₁.1).1 (mem_positives.mp hA₂.1).1
  have h12_pos : Positive W₀ X_b l (val G₀' (apply (T n) e₁) ∩ val G₀' (apply (T n) e₂)) := by
    intro D hDm hDX hDc
    obtain ⟨z, hzt, hzd, hza, hzW⟩ := (mem_positives.mp hAw.1).2 D (hsubW hDm) hDX
      (let ⟨g, gm, gi⟩ := hDc; ⟨g, hsubW gm, gi⟩)
    exact ⟨z, borel_sub hx₀ hl₀ (mem_positives.mp hA₁.1).1 (hsub₁ hzW),
      hzd, hza, ZFSet.mem_inter.mpr ⟨hsub₁ hzW, hsub₂ hzW⟩⟩
  have h12_P : val G₀' (apply (T n) e₁) ∩ val G₀' (apply (T n) e₂) ∈
      ((tbl n).cone.poset hG₀').P :=
    mem_restrictBelow.mpr ⟨mem_positives.mpr ⟨h12_b, h12_pos⟩,
      fun _ hz ↦ hA₁.2 (ZFSet.mem_inter.mp hz).1⟩
  obtain ⟨e₃, he₃, he₃_eq⟩ := (tbl n).entry G₀' hG₀' _ h12_P
  obtain ⟨x₁, hx₁G, hxr₁⟩ := ((tbl n).row_truth hG₀' he₃ he₁).mp
    (by rw [he₃_eq]; exact fun _ h ↦ (ZFSet.mem_inter.mp h).1)
  obtain ⟨x₂, hx₂G, hxr₂⟩ := ((tbl n).row_truth hG₀' he₃ he₂).mp
    (by rw [he₃_eq]; exact fun _ h ↦ (ZFSet.mem_inter.mp h).2)
  obtain ⟨p₁, hp₁, rfl⟩ := hx₁G
  obtain ⟨p₂, hp₂, rfl⟩ := hx₂G
  obtain ⟨q₁, hq₁G, hq₁a, hq₁b⟩ := hG₀.directed ha_G₀ hb_G₀
  obtain ⟨q₂, hq₂G, hq₂1, hq₂2⟩ := hG₀.directed hp₁ hp₂
  obtain ⟨q₀, hq₀G, hq₀a, hq₀b⟩ := hG₀.directed hq₁G hq₂G
  obtain ⟨c₀, hc₀, w₀, hw₀, rfl⟩ := ZFSet.mem_prod.mp (hG₀.subset hq₀G)
  have hq₀_norm : normElem (S.iters n).poset.one (ZFSet.pair c₀ w₀) ∈
      (normPoset (S.iters n).poset).P := mem_normDom.mpr ⟨_, hG₀.subset hq₀G, rfl⟩
  have hmono_row : ∀ {p e_a e_b}, p ∈ (S.iters n).poset.P →
      (S.iters n).poset.Le (ZFSet.pair c₀ w₀) p →
      e_a ∈ entries s.middle.carrier true → e_b ∈ entries s.middle.carrier true →
      ZFSet.pair (normElem (S.iters n).poset.one p) (ZFSet.pair e_a e_b) ∈
        row s.middle.carrier (normPoset (S.iters n).poset).P
          (normPoset (S.iters n).poset).le (T n) true →
      ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair c₀ w₀)) (ZFSet.pair e_a e_b) ∈
        row s.middle.carrier (normPoset (S.iters n).poset).P
          (normPoset (S.iters n).poset).le (T n) true := by
    intro p e_a e_b hp hle hea heb hrow
    have hnp : normElem (S.iters n).poset.one p ∈ (normPoset (S.iters n).poset).P :=
      mem_normDom.mpr ⟨p, hp, rfl⟩
    exact ((tbl n).row_iff hq₀_norm hea heb).mpr fun G' hG' hm ↦
      ((tbl n).row_iff hnp hea heb).mp hrow G' hG'
        (hG'.upward hm hnp ((normPoset_le (hG₀.subset hq₀G) hp).mpr hle))
  exact ⟨c₀, hc₀, w₀, hw₀, e₃, he₃,
    hq₀a.trans hq₁a, hq₀a.trans hq₁b,
    hmono_row (hG₀.subset hp₁) (hq₀b.trans hq₂1) he₃ he₁ hxr₁,
    hmono_row (hG₀.subset hp₂) (hq₀b.trans hq₂2) he₃ he₂ hxr₂⟩

set_option linter.longDeclaration false in
/-- Complete Case 2 Borel-cone (`C_l ↾ B`) successor transition on
`RemapStageData`, extending `S` to `insert δ δ` with `kd := .borel`
(zero `GuideFixed`!). -/
theorem push_borel_remap (S : RemapStageData s c P_tag δ)
    (hδ : δ ∈ s.base.κ) (hδ0 : δ ∈ s.ground.carrier) (hkind_fn : IsFunction S.kinds)
    (X_b l : ZFSet.{u}) (hl0 : (∅ : ZFSet.{u}) ∈ l)
    (hreals : ∀ x ∈ X_b, x ∈ ZFSet.funs ZFSet.omega.{u} ZFSet.omega.{u})
    (B T : ℕ → ZFSet.{u})
    (tbl : ∀ n, BorelTable (normPoset (S.iters n).poset) X_b l (B n) (T n))
    (hB_eq : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      val (normFilter (S.iters (n + (k + 1))).poset G) (B (n + (k + 1))) =
      val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (B n))
    (hT_base : ∀ n, ∀ r ∈ aleph1In s.middle.carrier,
      ∀ G, IsGeneric (normPoset (S.iters n).poset) G →
        val G (apply (T n) (ZFSet.pair r P_tag.baseTag)) = val G (B n))
    (hT_out : ∀ n, ∀ r ∈ aleph1In s.middle.carrier, ∀ ξ ∈ aleph1In s.middle.carrier,
      ¬ P_tag.InSliceUpTo (n + 1) ξ →
      ∀ G, IsGeneric (normPoset (S.iters n).poset) G →
        val G (apply (T n) (ZFSet.pair r ξ)) = val G (B n))
    (hT_step : ∀ n, ∀ r ∈ aleph1In s.middle.carrier, ∀ ξ ∈ aleph1In s.middle.carrier,
      P_tag.InSliceUpTo (n + 1) ξ →
      ∀ G, IsGeneric (normPoset (S.iters (n + 1)).poset) G →
        val G (apply (T (n + 1)) (ZFSet.pair r ξ)) =
          val ((normConjEmbed (S.emb n 1)).preimage G) (apply (T n) (ZFSet.pair r ξ)))
    (hQ_ccc : ∀ n, ∀ G, ∀ hG : IsGeneric (S.iters n).poset G,
      HasCCC (s.middle.extend _ (normFilter_generic hG)).carrier
        ((tbl n).cone.poset (normFilter_generic hG)))
    (hmix : ∀ n, ∀ r ∈ s.base.indices,
      ∀ A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
      Definable3 s.middle.carrier A →
      (∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
        ∀ e ∈ entries s.middle.carrier true, A a u e →
          ∃ ξ ∈ aleph1In s.middle.carrier, e = ZFSet.pair r ξ) →
      (∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
        ∀ b ∈ (extraZeroLift s c n).P, ∀ v ∈ s.base.pool δ,
        (S.iters n).poset.Compat (ZFSet.pair a u) (ZFSet.pair b v) →
        ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
        A a u e → A b v e' → e = e') →
      ∃ ξ ∈ aleph1In s.middle.carrier, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
        ∀ e ∈ entries s.middle.carrier true, A a u e →
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u))
          (ZFSet.pair (ZFSet.pair r ξ) e) ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (T n) true ∧
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u))
          (ZFSet.pair e (ZFSet.pair r ξ)) ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (T n) true)
    (hW₀W₁ : ∀ n k, ∀ G, ∀ hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      (s.middle.extend (normPoset (S.iters n).poset)
        (normFilter_generic ((S.emb n (k + 1)).preimage_isGeneric hG))).carrier ⊆
      (s.middle.extend (normPoset (S.iters (n + (k + 1))).poset) (normFilter_generic hG)).carrier)
    (hanswers_top : ∀ n, ∀ m', ∀ J : PairIter s.base (extraZeroLift s c n) (S.books n) m',
      m' ⊆ δ → PairIter.Answers J (S.iters n))
    (hbook_δ : ∀ n, restrict (S.books n) δ ∈
      (Division.cut (hD := aleph2In_mem) hδ0 (S.iters n).sub |>.earlier s.generic).carrier)
    (hcccs' : ∀ n, ∀ y,
      (∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
        ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
        PairTest (insert (ZFSet.pair δ y) (restrict (S.books n) δ)) δ a u e e' ↔
          ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
            row s.middle.carrier (normPoset (S.iters n).poset).P
              (normPoset (S.iters n).poset).le (T n) true) →
      ∀ (I' : PairIter s.base (extraZeroLift s c n)
        (insert (ZFSet.pair δ y) (restrict (S.books n) δ)) (insert δ δ)),
      HasCCC s.middle.carrier I'.poset) :
    ∃ (S' : RemapStageData s c P_tag (insert δ δ)),
      S'.kinds = insert (ZFSet.pair δ CoordKind.borel.toZF) (restrict S.kinds δ) ∧
      (∀ n, restrict (S'.books n) δ = restrict (S.books n) δ) ∧
      (∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
        ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
        PairTest (S'.books n) δ a u e e' ↔
          ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
            row s.middle.carrier (normPoset (S.iters n).poset).P
              (normPoset (S.iters n).poset).le (T n) true) := by
  classical
  let kinds' := insert (ZFSet.pair δ CoordKind.borel.toZF) (restrict S.kinds δ)
  have hborel_self : apply kinds' δ = CoordKind.borel.toZF :=
    apply_insert_kind_self hkind_fn .borel
  let embN : ∀ n k, CompleteEmbedding (normPoset (S.iters n).poset)
      (normPoset (S.iters (n + k)).poset) := fun n k ↦ normConjEmbed (S.emb n k)
  have hval : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      ∀ e ∈ entries s.middle.carrier true,
        val (normFilter (S.iters (n + (k + 1))).poset G)
          (apply (T (n + (k + 1))) (remapEntryAt P_tag kinds' (n + 1) δ e)) =
        val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (apply (T n) e) := by
    intro n k G hG e he
    have hemb0 : ∀ a, ∀ p ∈ (normPoset (S.iters a).poset).P,
        apply (embN a 0).fn p = p := fun a p hp ↦ by
      obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hp
      rw [apply_normConjEmbed (S.emb a 0) hq, S.apply_emb_zero a hq]
    have hcomm : ∀ a b r, ∀ p ∈ (normPoset (S.iters a).poset).P,
        apply (embN a (b + r)).fn p =
          apply (embN (a + b) r).fn (apply (embN a b).fn p) := fun a b r p hp ↦ by
      obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hp
      rw [apply_normConjEmbed (S.emb a (b + r)) hq,
          apply_normConjEmbed (S.emb a b) hq,
          apply_normConjEmbed (S.emb (a + b) r) ((S.emb a b).apply_mem_P hq)]
      have hcomm_one : ∀ x y, x = y → (S.iters x).poset.one = (S.iters y).poset.one := by
        rintro x _ rfl; rfl
      rw [hcomm_one (a + (b + r)) (a + b + r) (Nat.add_assoc a b r).symm]
      exact congrArg (normElem _) (S.emb_comm a b r hq)
    have h := borel_eval_remap_eq_succ P_tag hborel_self embN hemb0 hcomm
      hT_base hT_out hT_step n (k + 1) he
      (normFilter (S.iters (n + (k + 1))).poset G) (normFilter_generic hG)
    rwa [preimage_normConjEmbed (S.emb n (k + 1)) hG] at h
  have hmk : ∀ n, _ := fun n ↦ (S.iters n).pushBorelOfTable hδ (tbl n)
  let y : ℕ → ZFSet.{u} := fun n ↦ (hmk n).choose
  let books' : ℕ → ZFSet.{u} := fun n ↦ insert (ZFSet.pair δ (y n)) (restrict (S.books n) δ)
  let iters' : ∀ n, PairIter s.base (extraZeroLift s c n) (books' n) (insert δ δ) :=
    fun n ↦ (hmk n).choose_spec.2.1
  have htest_sub : ∀ n, ∀ {a u e e'}, PairTest (books' n) δ a u e e' →
      u ∈ s.base.pool δ ∧ e ∈ entries s.middle.carrier true ∧
        e' ∈ entries s.middle.carrier true :=
    fun n ↦ (hmk n).choose_spec.2.2.1
  have htest_iff := fun n ↦ (hmk n).choose_spec.2.2.2
  have hres : ∀ n, restrict (books' n) δ = restrict (S.books n) δ := fun n ↦
    ZFSet.ext fun z ↦ ⟨fun hz ↦ by
        obtain ⟨hz1, l₀, hl₀, v, heq⟩ := mem_restrict.mp hz
        rcases ZFSet.mem_insert_iff.mp hz1 with h | h
        · exact (ZFSet.mem_irrefl δ (((ZFSet.pair_inj.mp (heq.symm.trans h)).1) ▸ hl₀)).elim
        · exact h,
      fun hz ↦ by
        obtain ⟨_, l₀, hl₀, v, heq⟩ := mem_restrict.mp hz
        exact mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hz, l₀, hl₀, v, heq⟩⟩
  have hlt_eq : ∀ n, ∀ l₀ ∈ δ, apply (books' n) l₀ = apply (S.books n) l₀ := fun n l₀ hl₀ ↦ by
    have hm := pair_apply_mem (S.iters n).fn ((S.iters n).domain hl₀)
    have h2' : ZFSet.pair l₀ (apply (S.books n) l₀) ∈ restrict (books' n) δ := by
      rw [hres n]; exact pair_mem_restrict.mpr ⟨hm, hl₀⟩
    exact apply_eq_of_mem (iters' n).fn (mem_restrict.mp h2').1
  have hpos_eq : ∀ n, ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset = (S.iters n).poset := by
    intro n
    have hle_eq : ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset.le =
        (S.iters n).poset.le := by
      refine ZFSet.ext fun z ↦ ?_
      change z ∈ ((iters' n).stage δ (ZFSet.mem_insert _ _)).rel ↔ z ∈ (S.iters n).rel
      unfold PairIter.rel; simp only [ZFSet.mem_pairSep]
      refine exists_congr fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun hv ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦
          pairExtends_congr_lt (hlt_eq n) (mem_pool.mp hv)
    have hP : ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset.P = (S.iters n).poset.P := rfl
    have h1 : ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset.one = (S.iters n).poset.one := rfl
    cases a : ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset
    cases b : (S.iters n).poset
    rw [a, b] at hP hle_eq h1; cases hP; cases hle_eq; cases h1; rfl
  have hmix_new : ∀ n, PairMixes ((iters' n).stage δ (ZFSet.mem_insert _ _)) := fun n ↦ by
    intro idx hidx A hA hnum huniq
    obtain ⟨ξ, hξ, h⟩ := hmix n idx hidx A hA hnum
      (fun a ha u hu b hb v hv hcomp ↦ huniq a ha u hu b hb v hv (by rwa [hpos_eq n]))
    have hξe := ZFSet.pair_mem_prod.mpr ⟨hidx, hξ⟩
    exact ⟨ξ, hξ, fun a ha u hu e he hAU ↦ by
      rw [htest_iff n a ha u hu (ZFSet.pair idx ξ) hξe e he,
          htest_iff n a ha u hu e he (ZFSet.pair idx ξ) hξe]
      exact h a ha u hu e he hAU⟩
  have hmono_new : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (books' n) δ a u e e' →
      PairTest (books' (n + (k + 1))) δ
        (apply (padRightEmbedLift s c n (k + 1)).fn a)
        (remapCondAt P_tag S.kinds (n + 1) u)
        (remapEntryAt P_tag kinds' (n + 1) δ e)
        (remapEntryAt P_tag kinds' (n + 1) δ e') := by
    intro n k a ha u hu e he e' he' hpt
    have hpa := apply_mem_codomain (padRightEmbedLift s c n (k + 1)).isFunc ha
    have hru := mem_pool.mpr
      (valid_remapCondAt P_tag S.kinds_mem (n + 1) (mem_pool.mp hu) (S.iters n).mem)
    have hre := remapEntryAt_mem P_tag kinds' (n + 1) δ he
    have hre' := remapEntryAt_mem P_tag kinds' (n + 1) δ he'
    exact (htest_iff (n + (k + 1)) _ hpa _ hru _ hre _ hre').mpr
      (S.borel_mono_remap X_b l B T tbl hval n k
        a ha u hu e he e' he' ((htest_iff n a ha u hu e he e' he').mp hpt))
  have hcompat_new : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ b ∈ (extraZeroLift s c n).P, ∀ v ∈ s.base.pool δ,
      ∀ e₁ ∈ entries s.middle.carrier true, ∀ e₂ ∈ entries s.middle.carrier true,
      ∀ c₁ ∈ (extraZeroLift s c (n + (k + 1))).P, ∀ w₁ ∈ s.base.pool δ, ∀ e_w,
        (S.iters (n + (k + 1))).poset.Le (ZFSet.pair c₁ w₁)
          (ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn a)
            (remapCondAt P_tag S.kinds (n + 1) u)) →
        (S.iters (n + (k + 1))).poset.Le (ZFSet.pair c₁ w₁)
          (ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn b)
            (remapCondAt P_tag S.kinds (n + 1) v)) →
        PairTest (books' (n + (k + 1))) δ c₁ w₁ e_w (remapEntryAt P_tag kinds' (n + 1) δ e₁) →
        PairTest (books' (n + (k + 1))) δ c₁ w₁ e_w (remapEntryAt P_tag kinds' (n + 1) δ e₂) →
        ∃ c₀ ∈ (extraZeroLift s c n).P, ∃ w₀ ∈ s.base.pool δ,
          ∃ e₃ ∈ entries s.middle.carrier true,
          (S.iters n).poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair a u) ∧
          (S.iters n).poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair b v) ∧
          PairTest (books' n) δ c₀ w₀ e₃ e₁ ∧
          PairTest (books' n) δ c₀ w₀ e₃ e₂ := by
    intro n k a ha u hu b hb v hv e₁ he₁ e₂ he₂ c₁ hc₁ w₁ hw₁ e_w h1 h2 ht1 ht2
    have hew := (htest_sub (n + (k + 1)) ht1).2.1
    have hre₁ := remapEntryAt_mem P_tag kinds' (n + 1) δ he₁
    have hre₂ := remapEntryAt_mem P_tag kinds' (n + 1) δ he₂
    obtain ⟨c₀, hc₀, w₀, hw₀, e₃, he₃, hla, hlb, hr1, hr2⟩ :=
      S.borel_compat_meet_remap X_b l B T tbl hW₀W₁ hval n k
        a ha u hu b hb v hv e₁ he₁ e₂ he₂ c₁ hc₁ w₁ hw₁ e_w h1 h2
        ((htest_iff (n + (k + 1)) c₁ hc₁ w₁ hw₁ e_w hew _ hre₁).mp ht1)
        ((htest_iff (n + (k + 1)) c₁ hc₁ w₁ hw₁ e_w hew _ hre₂).mp ht2)
    exact ⟨c₀, hc₀, w₀, hw₀, e₃, he₃, hla, hlb,
      (htest_iff n c₀ hc₀ w₀ hw₀ e₃ he₃ e₁ he₁).mpr hr1,
      (htest_iff n c₀ hc₀ w₀ hw₀ e₃ he₃ e₂ he₂).mpr hr2⟩
  have hpred_new : ∀ n k, ∀ 𝒜 ∈ s.middle.carrier, (iters' n).poset.IsAntichain 𝒜 →
      (∀ x ∈ (iters' n).poset.P, ∃ d ∈ 𝒜, (iters' n).poset.Compat x d) →
      ∀ y ∈ (iters' (n + (k + 1))).poset.P, ∃ d ∈ 𝒜,
        (iters' (n + (k + 1))).poset.Compat
          (apply (remapGraph P_tag kinds' (n + 1) (iters' n) (iters' (n + (k + 1)))
            (padRightEmbedLift s c n (k + 1)).fn) d) y := by
    intro n k
    refine predense_push_remap_of_fiber P_tag S.kinds_mem (n + 1)
      (padRightEmbedLift s c n (k + 1)) (S.iters n) (S.iters (n + (k + 1)))
      (iters' n) (iters' (n + (k + 1))) hkind_fn .borel (hres n) (hres (n + (k + 1)))
      (S.reduction_pres n k) (S.emb n (k + 1)) rfl
      (hmono_new n k) (fun a ha u hu e e' hpt ↦ (htest_sub n hpt).2) ?_
    intro 𝒜 h𝒜m h𝒜ac h𝒜max G₁ hG₁ _G₀ hnoδ e_tgt he_tgt
    let G₀ := (S.emb n (k + 1)).preimage G₁
    have hG₀ := (S.emb n (k + 1)).preimage_isGeneric hG₁
    let G₀' := normFilter (S.iters n).poset G₀
    let G₁' := normFilter (S.iters (n + (k + 1))).poset G₁
    have hG₀' := normFilter_generic hG₀
    have hG₁' := normFilter_generic hG₁
    let W₀ := (s.middle.extend _ hG₀').carrier
    let W₁ := (s.middle.extend _ hG₁').carrier
    have hsubW := hW₀W₁ n k G₁ hG₁
    have hδM : δ ∈ s.middle.carrier := s.middle.model.trans s.base.sys.coords hδ
    let Q₀ := (tbl n).cone.poset hG₀'
    let Q₁ := (tbl (n + (k + 1))).cone.poset hG₁'
    let D_fib : ZFSet.{u} := ZFSet.sep (fun r ↦
      ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool (insert δ δ),
        ZFSet.pair a u ∈ 𝒜 ∧ δ ∈ dom u ∧ ZFSet.pair a (restrict u δ) ∈ G₀ ∧
        r = val G₀' (apply (T n) (apply u δ))) Q₀.P
    have hD_m : D_fib ∈ W₀ := by
      have hG₀_in : ZFSet.sep (fun p ↦ p ∈ G₀) (S.iters n).poset.P ∈ W₀ :=
        generic_sub_mem_ext (S.iters n).poset hG₀
      obtain ⟨ev, hev_m, hev_fn, hev_pair⟩ := exists_val_map_in_ext (S.iters n).poset hG₀
        (entries_mem true) (tbl n).mem (fun _ he ↦ (tbl n).name he)
      let : TransitiveModel W₀ := (s.middle.extend _ hG₀').model
      have _ : (extraZeroLift s c n).P ∈ W₀ :=
        subset_genericExtension _ hG₀'.one_mem (extraZeroLift s c n).P_mem
      have _ : s.base.pool δ ∈ W₀ :=
        subset_genericExtension _ hG₀'.one_mem (s.base.pool_mem (S.iters n).mem)
      have _ : s.base.pool (insert δ δ) ∈ W₀ :=
        subset_genericExtension _ hG₀'.one_mem (s.base.pool_mem (iters' n).mem)
      have _ : 𝒜 ∈ W₀ := subset_genericExtension _ hG₀'.one_mem h𝒜m
      have _ : δ ∈ W₀ := subset_genericExtension _ hG₀'.one_mem hδM
      have _ : entries s.middle.carrier true ∈ W₀ :=
        subset_genericExtension _ hG₀'.one_mem (entries_mem (V := s.middle.carrier) true)
      have _ : ZFSet.sep (fun p ↦ p ∈ G₀) (S.iters n).poset.P ∈ W₀ := hG₀_in
      have _ : ev ∈ W₀ := hev_m
      have hdom_d : Definable2 W₀ fun x y ↦ x ∈ dom y := by
        have h : Definable2 W₀ fun x y ↦ ∃ z ∈ W₀, ZFSet.pair x z ∈ y := by zfdef
        exact h.of_iff fun ρ hρ ↦
          ⟨fun ⟨z, _, hz⟩ ↦ mem_dom.mpr ⟨z, hz⟩,
           fun h ↦ by
             obtain ⟨z, hz⟩ := mem_dom.mp h
             exact ⟨z, (s.middle.extend _ hG₀').model.trans (ran_mem (hρ 1))
               (mem_ran.mpr ⟨ρ 0, hz⟩), hz⟩⟩
      have hres_d : Definable2 W₀ fun ur u ↦ ur = restrict u δ := by
        let : TransitiveModel W₀ := (s.middle.extend _ hG₀').model
        have _ : δ ∈ W₀ := subset_genericExtension _ hG₀'.one_mem hδM
        have h : Definable2 W₀ fun ur u ↦ ∀ z ∈ W₀,
            z ∈ ur ↔ z ∈ u ∧ ∃ l₀ ∈ δ, ∃ y ∈ W₀, z = ZFSet.pair l₀ y := by zfdef
        refine h.of_iff fun ρ hρ ↦ ?_
        have hrm := restrict_mem (hρ 1) (subset_genericExtension _ hG₀'.one_mem hδM)
        dsimp only
        rw [internal_ext (hρ 0) hrm]
        exact forall₂_congr fun z _ ↦ iff_congr Iff.rfl (by
          rw [mem_restrict]
          exact and_congr_right fun hzu ↦ exists_congr fun l₀ ↦ and_congr_right fun _ ↦
            exists_congr fun y ↦ ⟨fun ⟨_, he⟩ ↦ he, fun he ↦
              ⟨(s.middle.extend _ hG₀').model.trans (ran_mem (hρ 1))
                (mem_ran.mpr ⟨l₀, he ▸ hzu⟩), he⟩⟩)
      have hd_raw : Definable1 W₀ fun r ↦
          ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool (insert δ δ),
            ZFSet.pair a u ∈ 𝒜 ∧ δ ∈ dom u ∧
            (∃ ur ∈ s.base.pool δ, ur = restrict u δ ∧
              ZFSet.pair a ur ∈ ZFSet.sep (fun p ↦ p ∈ G₀) (S.iters n).poset.P) ∧
            ∃ e ∈ entries s.middle.carrier true, ZFSet.pair δ e ∈ u ∧
              ZFSet.pair e r ∈ ev := by
        let : TransitiveModel W₀ := (s.middle.extend _ hG₀').model
        zfdef [hdom_d, hres_d]
      refine sep_mem_of_definable (hd_raw.of_iff fun ρ _ ↦
        exists_congr fun a ↦ and_congr_right fun ha ↦
        exists_congr fun u ↦ and_congr_right fun hu ↦
        and_congr_right fun _ ↦ and_congr_right fun hδu ↦ by
          have huv := mem_pool.mp hu
          have hur_p : restrict u δ ∈ s.base.pool δ := mem_pool.mpr (huv.cut (S.iters n).mem)
          have hpair_u := pair_apply_mem huv.fn hδu
          have heu_m : apply u δ ∈ entries s.middle.carrier true :=
            (ZFSet.pair_mem_prod.mp (huv.sub hpair_u)).2
          exact and_congr
            ⟨fun ⟨ur, _, hreq, hm⟩ ↦ hreq ▸ (ZFSet.mem_sep.mp hm).2,
             fun hm ↦ ⟨restrict u δ, hur_p, rfl,
               ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hur_p⟩, hm⟩⟩⟩
            ⟨fun ⟨e, he, hpe, hrev⟩ ↦ by
                have hee : e = apply u δ := (apply_eq_of_mem huv.fn hpe).symm
                have huniq := hev_fn.2 e (val G₀' (apply (T n) e)) (ρ 0)
                  (hev_pair e he) hrev
                rw [hee] at huniq; exact huniq.symm,
             fun hr ↦ ⟨apply u δ, heu_m, hpair_u, hr ▸ hev_pair _ heu_m⟩⟩)
        Q₀.P_mem
    have hD_pred : ∀ q ∈ Q₀.P, ∃ r ∈ D_fib, Q₀.Compat q r := by
      intro q hq
      obtain ⟨e_q, he_q, he_q_val⟩ := (tbl n).entry G₀' hG₀' q hq
      by_contra hno; push Not at hno
      have hcontra := exists_disjoint_fiber_force (S.iters n) (iters' n) (hres n) hG₀
        h𝒜m h𝒜ac.1 he_q hnoδ fun a ha u hu hdu𝒜 hδu hauG
          ⟨e₃, he₃, a', ha', u', hu', hpG, ht1, ht2⟩ ↦ by
          have he_u : apply u δ ∈ entries s.middle.carrier true :=
            (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
              (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
          have hnp : normElem (S.iters n).poset.one (ZFSet.pair a' u') ∈
              (normPoset (S.iters n).poset).P :=
            mem_normDom.mpr ⟨ZFSet.pair a' u', ZFSet.pair_mem_prod.mpr ⟨ha', hu'⟩, rfl⟩
          have hr1 := (htest_iff n a' ha' u' hu' e₃ he₃ _ he_u).mp ht1
          have hr2 := (htest_iff n a' ha' u' hu' e₃ he₃ e_q he_q).mp ht2
          have hs1 := ((tbl n).row_iff hnp he₃ he_u).mp hr1 _ hG₀' ⟨ZFSet.pair a' u', hpG, rfl⟩
          have hs2 := ((tbl n).row_iff hnp he₃ he_q).mp hr2 _ hG₀' ⟨ZFSet.pair a' u', hpG, rfl⟩
          have hq_u := (tbl n).cond G₀' hG₀' he_u
          have hq_3 := (tbl n).cond G₀' hG₀' he₃
          have hm_u := mem_restrictBelow.mp hq_u
          have hm_q := mem_restrictBelow.mp hq
          have hm_3 := mem_restrictBelow.mp hq_3
          refine hno _ (ZFSet.mem_sep.mpr ⟨hq_u, a, ha, u, hu, hdu𝒜, hδu, hauG, rfl⟩)
            ⟨val G₀' (apply (T n) e₃), hq_3,
              restrictBelow_le.mpr ⟨hm_3.1, hm_3.2, hm_q.1, hm_q.2, he_q_val ▸ hs2⟩,
              restrictBelow_le.mpr ⟨hm_3.1, hm_3.2, hm_u.1, hm_u.2, hs1⟩⟩
      obtain ⟨a, ha, u, hu, _, hinc⟩ := hcontra
      have hwf := PairStageData.valid_insert_entry_pub hδ (mem_pool.mp hu) he_q
      obtain ⟨d, hd𝒜, hcomp⟩ := h𝒜max _ (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hwf⟩)
      exact hinc d hd𝒜 hcomp
    have hx₀ : X_b ∈ W₀ := subset_genericExtension _ hG₀'.one_mem (tbl n).cone.hx
    have hl₀ : l ∈ W₀ := subset_genericExtension _ hG₀'.one_mem
      (s.middle.model.trans omega_mem (tbl n).cone.hl)
    have hB_eq' : val G₁' (B (n + (k + 1))) = val G₀' (B n) := hB_eq n k G₁ hG₁
    have hB₀_pos : val G₀' (B n) ∈ positives W₀ X_b l := (tbl n).cone.pos G₀' hG₀'
    have hstay : ∀ p ∈ Q₁.P, ∃ d ∈ D_fib, Q₁.Compat d p := by
      let E := ZFSet.sep (fun q ↦ ∃ d ∈ D_fib, Q₀.Le q d) Q₀.P
      have hEm : E ∈ W₀ := by
        have _ := hD_m; have _ := Q₀.P_mem; have _ := Q₀.le_mem
        exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def Q₀]) Q₀.P_mem
      obtain ⟨𝒜', h𝒜'a, h𝒜'E, h𝒜'max⟩ := exists_max_antichain_in_subset Q₀ hEm ZFSet.sep_subset
      obtain ⟨h𝒜'm, h𝒜'ac⟩ := (mem_antichainsIn Q₀).mp h𝒜'a
      have h𝒜'_all : ∀ q ∈ Q₀.P, ∃ D ∈ 𝒜', Q₀.Compat q D := fun q hq ↦ by
        obtain ⟨d, hd, w, hw, hwq, hwd⟩ := hD_pred q hq
        obtain ⟨D, hD𝒜', z, hz, hzw, hzD⟩ := h𝒜'max w (ZFSet.mem_sep.mpr ⟨hw, d, hd, hwd⟩)
        exact ⟨D, hD𝒜', z, hz, hzw.trans hwq, hzD⟩
      have hB_eq' : val G₁' (B (n + (k + 1))) = val G₀' (B n) := hB_eq n k G₁ hG₁
      have hB₀_pos : val G₀' (B n) ∈ positives W₀ X_b l := (tbl n).cone.pos G₀' hG₀'
      have hl_nat : l ∈ ZFSet.omega.{u} := (tbl n).cone.hl
      have hl₀ : l ∈ W₀ := (s.middle.extend _ hG₀').model.trans omega_mem hl_nat
      intro A hA
      obtain ⟨hAp, hAB₁⟩ := mem_restrictBelow.mp hA
      obtain ⟨D, hD𝒜', hAD_pos⟩ := borel_max_antichain_stays_max hsubW hx₀ hl_nat hB₀_pos
        (hQ_ccc n G₀ hG₀) h𝒜'm h𝒜'ac h𝒜'_all (TransitiveModel.trans Q₁.P_mem hA)
        hAp (hB_eq' ▸ hAB₁)
      obtain ⟨hDQ₀, d, hdD, hDd⟩ := ZFSet.mem_sep.mp (h𝒜'E hD𝒜')
      have hdQ₀ : d ∈ Q₀.P := hDd.mem_right
      have hdb₀ : d ∈ borel W₀ X_b l := (mem_positives.mp (mem_restrictBelow.mp hdQ₀).1).1
      have hdb₁ : d ∈ borel W₁ X_b l := borel_upward_of_sub hsubW hx₀ hl_nat hl0 hreals hdb₀
      have hDd_sub : D ⊆ d := (restrictBelow_le.mp hDd).2.2.2.2
      have hAd_b : A ∩ d ∈ borel W₁ X_b l := borel_inter (hsubW hx₀) (hsubW hl₀)
        (mem_positives.mp hAp).1 hdb₁
      have hAd_pos : Positive W₁ X_b l (A ∩ d) := positive_mono hAD_pos fun z hz ↦
        ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp hz).1, hDd_sub (ZFSet.mem_inter.mp hz).2⟩
      have hAd_P : A ∩ d ∈ Q₁.P := mem_restrictBelow.mpr
        ⟨mem_positives.mpr ⟨hAd_b, hAd_pos⟩, fun _ hz ↦ hAB₁ (ZFSet.mem_inter.mp hz).1⟩
      have hd_P₁ : d ∈ Q₁.P := mem_restrictBelow.mpr
        ⟨mem_positives.mpr ⟨hdb₁, positive_mono hAd_pos fun _ hz ↦ (ZFSet.mem_inter.mp hz).2⟩,
          hB_eq'.symm ▸ (mem_restrictBelow.mp hdQ₀).2⟩
      exact ⟨d, hdD, A ∩ d, hAd_P,
        restrictBelow_le.mpr ⟨(mem_restrictBelow.mp hAd_P).1, (mem_restrictBelow.mp hAd_P).2,
          (mem_restrictBelow.mp hd_P₁).1, (mem_restrictBelow.mp hd_P₁).2,
          fun _ hz ↦ (ZFSet.mem_inter.mp hz).2⟩,
        restrictBelow_le.mpr ⟨(mem_restrictBelow.mp hAd_P).1, (mem_restrictBelow.mp hAd_P).2,
          hAp, hAB₁, fun _ hz ↦ (ZFSet.mem_inter.mp hz).1⟩⟩
    have ht_P := (tbl (n + (k + 1))).cond G₁' hG₁' he_tgt
    obtain ⟨r_d, hr_d, Tw, hTw, hwd, hwt⟩ := hstay _ ht_P
    obtain ⟨_, a, ha, u, hu, hdu𝒜, hδu, hauG, hr_eq'⟩ := ZFSet.mem_sep.mp hr_d
    have he_u : apply u δ ∈ entries s.middle.carrier true :=
      (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
    have hre_u := remapEntryAt_mem P_tag kinds' (n + 1) δ he_u
    obtain ⟨e₃, he₃, he₃_eq⟩ := (tbl (n + (k + 1))).entry G₁' hG₁' Tw hTw
    have hw_sub_u : val G₁' (apply (T (n + (k + 1))) e₃) ⊆
        val G₁' (apply (T (n + (k + 1)))
          (remapEntryAt P_tag kinds' (n + 1) δ (apply u δ))) := by
      rw [he₃_eq, hval n k G₁ hG₁ _ he_u, ← hr_eq']
      exact (restrictBelow_le.mp hwd).2.2.2.2
    have hw_sub_t : val G₁' (apply (T (n + (k + 1))) e₃) ⊆
        val G₁' (apply (T (n + (k + 1))) e_tgt) := by
      rw [he₃_eq]; exact (restrictBelow_le.mp hwt).2.2.2.2
    obtain ⟨x₁, hx₁G, hxr₁⟩ := ((tbl (n + (k + 1))).row_truth hG₁' he₃ hre_u).mp hw_sub_u
    obtain ⟨x₂, hx₂G, hxr₂⟩ := ((tbl (n + (k + 1))).row_truth hG₁' he₃ he_tgt).mp hw_sub_t
    obtain ⟨p₁, hp₁, rfl⟩ := hx₁G
    obtain ⟨p₂, hp₂, rfl⟩ := hx₂G
    obtain ⟨q, hqG, hq1, hq2⟩ := hG₁.directed hp₁ hp₂
    obtain ⟨c₁, hc₁, w₁, hw₁, rfl⟩ := ZFSet.mem_prod.mp (hG₁.subset hqG)
    have hq_norm : normElem (S.iters (n + (k + 1))).poset.one (ZFSet.pair c₁ w₁) ∈
        (normPoset (S.iters (n + (k + 1))).poset).P :=
      mem_normDom.mpr ⟨_, hG₁.subset hqG, rfl⟩
    have hmono_r : ∀ {p e_b}, p ∈ (S.iters (n + (k + 1))).poset.P →
        (S.iters (n + (k + 1))).poset.Le (ZFSet.pair c₁ w₁) p →
        e_b ∈ entries s.middle.carrier true →
        ZFSet.pair (normElem (S.iters (n + (k + 1))).poset.one p) (ZFSet.pair e₃ e_b) ∈
          row s.middle.carrier (normPoset (S.iters (n + (k + 1))).poset).P
            (normPoset (S.iters (n + (k + 1))).poset).le (T (n + (k + 1))) true →
        ZFSet.pair (normElem (S.iters (n + (k + 1))).poset.one (ZFSet.pair c₁ w₁))
          (ZFSet.pair e₃ e_b) ∈
          row s.middle.carrier (normPoset (S.iters (n + (k + 1))).poset).P
            (normPoset (S.iters (n + (k + 1))).poset).le (T (n + (k + 1))) true := by
      intro p e_b hp hle heb hr
      have hnp : normElem (S.iters (n + (k + 1))).poset.one p ∈
          (normPoset (S.iters (n + (k + 1))).poset).P := mem_normDom.mpr ⟨p, hp, rfl⟩
      exact ((tbl (n + (k + 1))).row_iff hq_norm he₃ heb).mpr fun G' hG' hm ↦
        ((tbl (n + (k + 1))).row_iff hnp he₃ heb).mp hr G' hG'
          (hG'.upward hm hnp ((normPoset_le (hG₁.subset hqG) hp).mpr hle))
    exact ⟨a, ha, u, hu, hdu𝒜, hδu, hauG, c₁, hc₁, w₁, hw₁, hqG, e₃, he₃,
      (htest_iff (n + (k + 1)) c₁ hc₁ w₁ hw₁ e₃ he₃ _ hre_u).mpr
        (hmono_r (hG₁.subset hp₁) hq1 hre_u hxr₁),
      (htest_iff (n + (k + 1)) c₁ hc₁ w₁ hw₁ e₃ he₃ _ he_tgt).mpr
        (hmono_r (hG₁.subset hp₂) hq2 he_tgt hxr₂)⟩
  have hanswers_top' : ∀ n, ∀ m', ∀ J : PairIter s.base (extraZeroLift s c n) (books' n) m',
      m' ⊆ δ → PairIter.Answers J ((iters' n).stage δ (ZFSet.mem_insert _ _)) := by
    intro n m' J hmj
    let J₀ : PairIter s.base (extraZeroLift s c n) (S.books n) m' :=
      ⟨J.mem, J.ord, J.sub, (S.iters n).book, (S.iters n).fn,
        fun l₀ hl₀ ↦ (S.iters n).domain (hmj hl₀), fun l₀ hl₀ ↦ (S.iters n).laws l₀ (hmj hl₀)⟩
    have hJ_eq : J.poset = J₀.poset := by
      have hle_eq : J.poset.le = J₀.poset.le := by
        refine ZFSet.ext fun z ↦ ?_
        change z ∈ J.rel ↔ z ∈ J₀.rel
        unfold PairIter.rel; simp only [ZFSet.mem_pairSep]
        refine exists_congr fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun hv ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ and_congr_right fun _ ↦
            pairExtends_congr_lt (fun l₀ hl₀ ↦ hlt_eq n l₀ (hmj hl₀)) (mem_pool.mp hv)
      have hP : J.poset.P = J₀.poset.P := rfl
      have h1 : J.poset.one = J₀.poset.one := rfl
      cases a : J.poset; cases b : J₀.poset
      rw [a, b] at hP hle_eq h1; cases hP; cases hle_eq; cases h1; rfl
    have haug_eq : ((iters' n).stage δ (ZFSet.mem_insert _ _)).augmented =
        (S.iters n).augmented := by unfold PairIter.augmented; rw [hpos_eq n]
    intro s' hs' G hG T' E t hT' ht hE
    have h := hanswers_top n m' J₀ hmj hs' (hJ_eq ▸ hG) hT' ht (haug_eq ▸ hE)
    have hcw : ∀ {E' : ZFSet.{u}},
        PairIter.Witness (S.iters n) m' G s' E' t →
        PairIter.Witness ((iters' n).stage δ (ZFSet.mem_insert _ _)) m' G s' E' t := by
      rintro E' ⟨a, ha, u, hu, hgu, hm', w, hw, hws, hf⟩
      exact ⟨a, ha, u, hu, hgu, hm', w, hw, hws, by rwa [haug_eq]⟩
    exact h.imp hcw fun hn ↦ haug_eq ▸ hcw hn
  exact ⟨S.push_row_remap hδ hδ0 hkind_fn .borel books' iters' hres hbook_δ
    (fun n ↦ hcccs' n (y n) (htest_iff n) (iters' n))
    hmix_new (fun n a ha u hu e e' hpt ↦ (htest_sub n hpt).2)
    hmono_new hcompat_new hpred_new hanswers_top', rfl, hres, htest_iff⟩

end RemapStageData

end TopologyByExample.Forcing.CaptureWideModels
