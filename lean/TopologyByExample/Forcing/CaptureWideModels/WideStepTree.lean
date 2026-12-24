/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.PairPush
public import TopologyByExample.Forcing.CaptureWideModels.PairStepId
public import TopologyByExample.Forcing.CaptureWideModels.TreeStep
public import TopologyByExample.Forcing.CaptureBorelStep.PrincipalTable

/-!
# Case 1 (`S`) and Case 2 (`C_l ↾ B`) successor steps on `PairIter`

We supply the concrete tree-destruction successor steps for
`PairIter C B f j`:

1. `pairTreeTest` and `PairIter.pushTree`: pushes a Case 1 Souslin-tree
   coordinate given a `I.poset`-name `μ` assigning tree regions to guide
   indices `n ∈ C.indices` (with `meet` witnessed by `ζ := ∅`, mirroring
   `CaptureTheta.iter_pushTree`).
2. `PairIter.pushTree_pull`: lifts a base `pairTreeTest` row from `I₀` to
   `I₁` along any `StepProjData` using `StepProjData.push_id`.
3. `PairIter.pushBorelCone`: pushes a Case 2 `C_l ↾ B` coordinate via
   `PairIter.pushBorel` given a principal-table name closed under forced
   binary meets within each guide index.
4. `case2_kills_tree_strong`: packages `CaptureBorelStep.case2_kills_tree`
   directly into `TreeKilledStrong` for `no_tree_wide_strong`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureBranch
open CaptureBorelStep CapturePatterns CaptureIteration CaptureIteration.Plan
open CaptureTheta

variable {M : CTM.{u}} {C : Plan M.carrier true} {B B₀ B₁ : ForcingPoset M.carrier}
  {j f f₀ f₁ g π μ : ZFSet.{u}}

/-! ### 1. Case 1 (`S`) step on `PairIter` -/

/-- Comparison test for a Case 1 Souslin-tree coordinate on `PairIter`:
depends only on the guide index (first component of `e`) and is forced in `I.poset`. -/
def pairTreeTest (I : PairIter C B f j) (μ a u e e' : ZFSet.{u}) : Prop :=
  treeTest I.poset μ (ZFSet.pair a u) e e'

/-- Definability of `pairTreeTest` inside `M.carrier`. -/
theorem pairTreeTest_def (I : PairIter C B f j) (hμ : Name I.poset μ) :
    Definable3 M.carrier fun p e e' ↦
      ∃ a ∈ B.P, ∃ u ∈ C.pool j, p = ZFSet.pair a u ∧ pairTreeTest I μ a u e e' := by
  have _ := B.P_mem
  have _ := C.pool_mem I.mem
  have hd := treeTest_def I.poset hμ
  exact (by zfdef [hd] : Definable3 M.carrier fun p e e' ↦
    ∃ a ∈ B.P, ∃ u ∈ C.pool j, p = ZFSet.pair a u ∧ treeTest I.poset μ p e e').of_iff
    fun _ _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦ exists_congr fun _ ↦
      and_congr_right fun _ ↦ and_congr_right fun hp ↦ by rw [hp]; exact Iff.rfl

/-- Extend `I : PairIter C B f j` by a Case 1 Souslin-tree coordinate given any
`I.poset`-name `μ` indexing regions by `aleph1In M.carrier`. -/
theorem PairIter.pushTree (I : PairIter C B f j) (hj : j ∈ C.κ)
    (hμ : Name I.poset μ) :
    ∃ y ∈ M.carrier,
      PairIter C B (insert (ZFSet.pair j y) (restrict f j)) (insert j j) ∧
      ∀ a ∈ B.P, ∀ u ∈ C.pool j,
        ∀ e ∈ entries M.carrier true, ∀ e' ∈ entries M.carrier true,
        PairTest (insert (ZFSet.pair j y) (restrict f j)) j a u e e' ↔
          pairTreeTest I μ a u e e' := by
  have hd := pairTreeTest_def I hμ
  have hP := I.poset.P_mem
  have hE := entries_mem (V := M.carrier) true
  let y := ZFSet.sep (fun z ↦ ∃ p ∈ I.poset.P, ∃ e ∈ entries M.carrier true,
    ∃ e' ∈ entries M.carrier true, z = ZFSet.pair p (ZFSet.pair e e') ∧
    ∃ a ∈ B.P, ∃ u ∈ C.pool j, p = ZFSet.pair a u ∧ pairTreeTest I μ a u e e')
    (ZFSet.prod I.poset.P (ZFSet.prod (entries M.carrier true) (entries M.carrier true)))
  have hy_mem : y ∈ M.carrier := sep_mem_of_definable (by zfdef [hd]) (prod_mem hP (prod_mem hE hE))
  have hmem_y : ∀ {a u e e'}, a ∈ B.P → u ∈ C.pool j →
      e ∈ entries M.carrier true → e' ∈ entries M.carrier true →
      (ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e') ∈ y ↔ pairTreeTest I μ a u e e') := by
    intro a u e e' ha hu he he'
    simp only [y, ZFSet.mem_sep]
    constructor
    · rintro ⟨_, p, _, e₁, _, e₁', _, hp, a₁, _, u₁, _, hpu, ht⟩
      obtain ⟨rfl, hpe⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpu
      exact ht
    · intro ht
      exact ⟨ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, ZFSet.pair_mem_prod.mpr ⟨he, he'⟩⟩,
        ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, e, he, e', he', rfl,
        a, ha, u, hu, rfl, ht⟩
  have hlaw : PairLaw C B (insert (ZFSet.pair j y) (restrict f j)) j := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro a u e ha hu he
      rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he he]
      obtain ⟨n, _, ξ, _, rfl⟩ := ZFSet.mem_prod.mp he
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hu⟩, n, ξ, rfl, n, ξ, rfl,
        fun _ _ _ _ hx ↦ hx⟩
    · intro a u e e' e'' ha hu he he' he'' h1 h2
      rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he he'']
      rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he he'] at h1
      rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he' he''] at h2
      obtain ⟨hp, n₁, ξ₁, rfl, n₂, ξ₂, rfl, hf₁⟩ := h1
      obtain ⟨_, n₂', ξ₂', heq, n₃, ξ₃, rfl, hf₂⟩ := h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hp, n₁, ξ₁, rfl, n₃, ξ₃, rfl, fun G hG hGmem x hx ↦
        hf₁ G hG hGmem (hf₂ G hG hGmem hx)⟩
    · intro a b u v e e' hab hu hv huv he he' h1
      rw [PairTest, apply_insert_restrict_self_pp I,
        hmem_y hab.mem_left (mem_pool.mpr hu) he he']
      rw [PairTest, apply_insert_restrict_self_pp I,
        hmem_y hab.mem_right (mem_pool.mpr hv) he he'] at h1
      obtain ⟨hp, n₁, ξ₁, rfl, n₂, ξ₂, rfl, hf₁⟩ := h1
      have hlt : ∀ l ∈ j, apply f l = apply (insert (ZFSet.pair j y) (restrict f j)) l :=
        fun l hl ↦ (apply_insert_restrict_lt_pp I hl).symm
      have hle : I.poset.Le (ZFSet.pair a u) (ZFSet.pair b v) :=
        I.le_iff.mpr ⟨hab.mem_left, mem_pool.mpr hu, hab.mem_right, mem_pool.mpr hv, hab,
          (pairExtends_congr_lt hlt hv).mpr huv⟩
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hab.mem_left, mem_pool.mpr hu⟩,
        n₁, ξ₁, rfl, n₂, ξ₂, rfl, fun G hG hGmem ↦ hf₁ G hG (hG.upward hGmem hp hle)⟩
    · intro n ξ η hn hξ hη
      refine ⟨∅, ZFSet.omega_zero |> fun h ↦ omega_subset_aleph1In h, fun a ha u hu ↦ ?_⟩
      have hidx : n ∈ letters M.carrier true := hn
      have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
      have hξe : ZFSet.pair n ξ ∈ entries M.carrier true := ZFSet.pair_mem_prod.mpr ⟨hidx, hξ⟩
      have hηe : ZFSet.pair n η ∈ entries M.carrier true := ZFSet.pair_mem_prod.mpr ⟨hidx, hη⟩
      have hζe : ZFSet.pair n ∅ ∈ entries M.carrier true := ZFSet.pair_mem_prod.mpr ⟨hidx, h0⟩
      rw [PairTest, PairTest, apply_insert_restrict_self_pp I,
        hmem_y ha hu hζe hξe, hmem_y ha hu hζe hηe]
      exact ⟨⟨ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, n, ∅, rfl, n, ξ, rfl, fun _ _ _ _ hx ↦ hx⟩,
        ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, n, ∅, rfl, n, η, rfl, fun _ _ _ _ hx ↦ hx⟩⟩
  refine ⟨y, hy_mem, I.pushLaw hj hy_mem hlaw, fun a ha u hu e he e' he' ↦ ?_⟩
  rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha hu he he']

/-- Lift a base `PairIter` row `y₀` across a `StepProjData` with identity
projection at the new coordinate `j`. -/
theorem PairIter.pushTree_pull
    (I₀ : PairIter C B₀ f₀ j) (I₁ : PairIter C B₁ f₁ j)
    (S : PairIter.StepProjData I₀ I₁ g π) (hπ_fn : IsFunction π) (hπ_dom : j ⊆ dom π)
    (honto : ∀ q ∈ C.pool j, ∃ p ∈ C.pool j, PairIter.mapCond M π p = q)
    (hj : j ∈ C.κ) {y₀ : ZFSet.{u}} (hy₀ : y₀ ∈ M.carrier)
    (hlaw₀ : PairLaw C B₀ (insert (ZFSet.pair j y₀) (restrict f₀ j)) j) :
    let f₀' := insert (ZFSet.pair j y₀) (restrict f₀ j)
    let y₁ := pullRow I₀ I₁ g π y₀
    let f₁' := insert (ZFSet.pair j y₁) (restrict f₁ j)
    let π' := extendProjId M π j
    ∃ (I₀' : PairIter C B₀ f₀' (insert j j)) (I₁' : PairIter C B₁ f₁' (insert j j)),
      I₀'.StepProjData I₁' g π' ∧
      (∀ q ∈ C.pool (insert j j), ∃ p ∈ C.pool (insert j j), PairIter.mapCond M π' p = q) ∧
      ∀ a ∈ B₁.P, ∀ u ∈ C.pool j, ∀ e ∈ entries M.carrier true,
        ∀ e' ∈ entries M.carrier true,
        PairTest f₁' j a u e e' ↔ PairTest f₀' j (apply g a) (PairIter.mapCond M π u) e e' :=
  StepProjData.push_id S hπ_fn hπ_dom honto hj hy₀ hlaw₀

/-! ### 2. Case 2 (`C_l ↾ B`) step on `PairIter` -/

/-- Extend `I : PairIter C B f j` by a Case 2 `C_l ↾ B` coordinate via
`PairIter.pushBorel` given a `I.poset`-name `μ` closed under forced binary
meets within each guide index. -/
theorem PairIter.pushBorelCone (I : PairIter C B f j) (hj : j ∈ C.κ)
    (hμ : Name I.poset μ)
    (hmeet : ∀ n ∈ C.indices, ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
      ∃ ζ ∈ aleph1In M.carrier, ∀ a ∈ B.P, ∀ u ∈ C.pool j,
        pairBorelTest I μ a u (ZFSet.pair n ζ) (ZFSet.pair n ξ) ∧
        pairBorelTest I μ a u (ZFSet.pair n ζ) (ZFSet.pair n η)) :
    ∃ y ∈ M.carrier,
      PairIter C B (insert (ZFSet.pair j y) (restrict f j)) (insert j j) ∧
      ∀ a ∈ B.P, ∀ u ∈ C.pool j,
        ∀ e ∈ entries M.carrier true, ∀ e' ∈ entries M.carrier true,
        PairTest (insert (ZFSet.pair j y) (restrict f j)) j a u e e' ↔
          pairBorelTest I μ a u e e' :=
  I.pushBorel hj hμ hmeet

/-! ### 3. Packaging Case 2 tree destruction into `TreeKilledStrong` -/

/-- Package `CaptureBorelStep.case2_kills_tree` directly into `TreeKilledStrong`
for use with `no_tree_wide_strong`. -/
theorem case2_kills_tree_strong {W : Set ZFSet.{u}} [TransitiveModel W]
    {X m B_c Ω π_t : ZFSet.{u}} {G : Set ZFSet.{u}}
    {hx : X ∈ M.carrier} {hm : m ∈ M.carrier}
    {hp : Positive M.carrier X m (tuples M.carrier X m)}
    {hB : B_c ∈ positives M.carrier X m}
    (H : Tall M.carrier Ω π_t)
    (hforce : ∀ G', ∀ hG' : IsGeneric (positiveOrder hx hm hp) G', B_c ∈ G' →
      ¬ HasCCC (M.extend _ hG').carrier (H.poset.lift (subset_genericExtension _ hG'.one_mem)))
    (hG : IsGeneric (restrictBelow hx hm hB) G)
    (hW : (M.extend _ hG).carrier ⊆ W)
    (hoW : aleph1In W = aleph1In (M.extend _ hG).carrier)
    (hoM : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier)
    (hΩeq : Ω = aleph1In M.carrier) (hπeq : π_t = decode M.carrier Ω X) :
    TreeKilledStrong M.carrier W X :=
  .inr fun _ _ _ hd ↦ case2_kills_tree H hforce hG hW hoW hoM hΩeq hπeq hd

end TopologyByExample.Forcing.CaptureWideModels
