/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeFinish

/-!
# Statements 2 & 3 closure (`indGenAt_tree_step`, `elemExtAt_tree_step`, `hasIndExt_tree_step`)

Completes Statements 2 & 3 preservation across a Case 1 Souslin-tree (`S`)
successor step `δ → insert δ δ` of `RemapStageData.push_tree_remap`,
preserving the forbidden vertex set `V₀' = V₀`:

1. `indGenAt_tree_step`: preserves `IndGenAt` by coupling `G_x ∈ s.middle[G₀]`
   with `treeBranchNodes Ω π K` via `coupleTreeFilter`.
2. `elem_Bq_hit`: for any `q = (a_q, u_q) ∈ (S'.iters (n + k)).poset.P ∩ N`
   with `δ ∈ dom u_q` compatible with `G_x' = coupleTreeFilter ... G_x b_K`,
   finds `node₀ ∈ b_K ∩ N` and `r ∈ (S.iters (n + k)).poset.P ∩ N` below
   `(a_q, restrict u_q δ)` forcing `node₀ ∈ apply (X (n + k)) (apply u_q δ)`
   and compatible with all of `G_x` along `S.emb n k`.
3. `elemExtAt_tree_step`: preserves `ElemExtAt` with `V₀' = V₀` by recovering
   `G_x ∈ s.middle[G₀]` via `FixedCounts.old`, applying `ElemExtAt S` to
   `r` (or `(a_q, restrict u_q δ)` if `δ ∉ dom u_q`), and recoupling with `b_K`.
4. `hasIndExt_tree_step`: packages both statements.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBranch
open CreatureQSet TagPartition ZFFormula CaptureGuides

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. `IndGenAt` preservation -/

set_option linter.longDeclaration false in
/-- Case 1 Souslin-tree (`S`) step preserves `IndGenAt` with the exact same
countable forbidden set `V₀' = V₀`. -/
theorem indGenAt_tree_step {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (hδ : δ ∈ s.base.κ)
    (hkind_fn : IsFunction S.kinds) (hkind_dom : δ ⊆ dom S.kinds)
    (hkinds' : S'.kinds = insert (ZFSet.pair δ CoordKind.tree.toZF) (restrict S.kinds δ))
    (hres : ∀ n, restrict (S'.books n) δ = restrict (S.books n) δ)
    {U X : ℕ → ZFSet.{u}}
    (H : ∀ n, CaptureBranch.Table (normPoset (S.iters n).poset) (U n) (X n))
    (hval : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      ∀ e ∈ entries s.middle.carrier true,
        val (normFilter (S.iters (n + (k + 1))).poset G) (apply (X (n + (k + 1))) e) =
        val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (apply (X n) e))
    (horder_eq : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      val (normFilter (S.iters (n + (k + 1))).poset G) (U (n + (k + 1))) =
      val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (U n))
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (X n) true)
    (hccc : ∀ n, HasCCC s.middle.carrier (S.iters n).poset)
    (hccc' : ∀ n, HasCCC s.middle.carrier (S'.iters n).poset)
    (hUN : ∀ n, U n ∈ gm.middleSubmodel) (hXN : ∀ n, X n ∈ gm.middleSubmodel)
    (hiterP'N : ∀ n, (S'.iters n).poset.P ∈ gm.middleSubmodel)
    (hiterLe'N : ∀ n, (S'.iters n).poset.le ∈ gm.middleSubmodel)
    (hpair_emb_N : ∀ n, ∀ p ∈ (S'.iters 0).poset.P, p ∈ gm.middleSubmodel →
      apply (S'.emb 0 n).fn p ∈ gm.middleSubmodel)
    {G₀' : Set ZFSet.{u}} (hG₀' : IsGeneric (S'.iters 0).poset G₀')
    {V₀ : ZFSet.{u}}
    (hIG : ∀ hG₀ : IsGeneric (S.iters 0).poset { p | p ∈ (S.iters 0).poset.P ∧ p ∈ G₀' },
      IndGenAt S gm { p | p ∈ (S.iters 0).poset.P ∧ p ∈ G₀' } hG₀ V₀) :
    IndGenAt S' gm G₀' hG₀' V₀ := by
  let G₀ : Set ZFSet.{u} := { p | p ∈ (S.iters 0).poset.P ∧ p ∈ G₀' }
  obtain ⟨hG₀, hK, hExt_W, _⟩ := pair_tree_extension hδ hres H htest_iff 0 hG₀'
  let hGn := normFilter_generic hG₀
  let Ω := aleph1In s.middle.carrier
  let π := apply (val (normFilter (S.iters 0).poset G₀) (U 0)) Ω
  let K : Set ZFSet.{u} :=
    { R | R ∈ ((H 0).tree.poset hGn).P ∧
      ∃ a u, ZFSet.pair a u ∈ G₀' ∧ δ ∈ dom u ∧
        val (normFilter (S.iters 0).poset G₀) (apply (X 0) (apply u δ)) ⊆ R }
  let b_K := treeBranchNodes Ω π K
  let N := gm.middleSubmodel
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hEl := mp.elem.2.2
  have hsub_W0 : (s.middle.extend (S.iters 0).poset hG₀).carrier ⊆
      (s.middle.extend (S'.iters 0).poset hG₀').carrier := by
    rw [hExt_W, ← genericExtension_normFilter_eq hG₀]
    exact subset_genericExtension _ hK.one_mem
  have hsub_M : s.middle.carrier ⊆ (s.middle.extend (S'.iters 0).poset hG₀').carrier :=
    subset_genericExtension _ hG₀'.one_mem
  have hG₀N := elem_generic_inter hθM hθReg h1θ hEl (hccc 0)
    (mp.iterP_mem 0) (mp.iterLe_mem 0) (iter_one_mem_elem mp 0) hG₀
  have hG₀_eq := G₀'_elem_eq_couple mp hδ hres H horder_eq htest_iff hccc hccc'
    hUN hXN hiterP'N hiterLe'N hG₀'
  have hbK_m : ∃ b ∈ (s.middle.extend (S'.iters 0).poset hG₀').carrier,
      ∀ node, node ∈ b_K ↔ node ∈ b := by
    have hπ0 : π ∈ (s.middle.extend (normPoset (S.iters 0).poset) hGn).carrier :=
      apply_mem ⟨U 0, (H 0).tree.mem, (H 0).tree.isName, rfl⟩
        (subset_genericExtension _ hGn.one_mem aleph1In_mem)
    have hK0 := genericSet_mem_genericExtension ((H 0).tree.poset hGn) hK.toIsFilter
    rw [hExt_W]
    exact treeBranchNodes_mem_ext ((H 0).tree.system hGn).levels hK
      (subset_genericExtension _ hK.one_mem (subset_genericExtension _ hGn.one_mem aleph1In_mem))
      (subset_genericExtension _ hK.one_mem hπ0) hK0
  intro n x hx hxd hxN hxV
  obtain ⟨G_x, ⟨gx, hgxW, hgx⟩, hGx_gen, hGx_base, hGx_ext⟩ := hIG hG₀ n x hx hxd hxN hxV
  let G_x' := coupleTreeFilter S S' X n N G_x b_K
  refine ⟨G_x', ?_, ?_, ?_, ?_⟩
  · have hδW := hsub_M ((mem_heredCardLtIn hθM hθReg.1).mp
      (hEl.1 (gm.M₀_subset_middleSubmodel (by
        have hfix := fixed_closed (chain_prep aleph2In_mem) s.generic
        rw [← hfix.aleph1]; exact h1θ) mp.delta_mem))).1
    exact coupleTreeFilter_mem_ext S S' X n
      (hsub_M (S'.iters n).poset.P_mem)
      (hsub_M mp.elem.1)
      (hsub_M (extraZeroLift s c n).P_mem)
      (hsub_M (s.base.pool_mem (by
        have hδM : δ ∈ s.middle.carrier :=
          ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 (gm.M₀_subset_middleSubmodel (by
            have hfix := fixed_closed (chain_prep aleph2In_mem) s.generic
            rw [← hfix.aleph1]; exact h1θ) mp.delta_mem))).1
        exact insert_mem hδM hδM)))
      hδW
      (hsub_M ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 (hXN n))).1)
      (hsub_M (S.iters n).poset.P_mem)
      (hsub_M (S.iters n).poset.le_mem)
      (hsub_M (S.iters n).poset.one_mem)
      (hsub_M (normPoset (S.iters n).poset).P_mem)
      (hsub_M (normPoset (S.iters n).poset).le_mem)
      ⟨gx, hsub_W0 hgxW, hgx⟩ hbK_m
  · exact coupleTreeFilter_isElemGeneric mp hδ hres H horder_eq htest_iff hccc'
      hUN hXN hiterP'N hiterLe'N hG₀ hK hGx_gen
      (fun p hp hpN ↦ by simpa only [G₀, Nat.zero_add] using hGx_ext p hp hpN)
  · intro a ha haN
    have h0N := empty_mem_elem mp
    have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
    have hpN := elemSubmodel_pair_mem hθM hθReg hωθ hEl haN h0N
    have hpP : ZFSet.pair a ∅ ∈ (S'.iters n).poset.P :=
      ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (s.base.empty_valid _)⟩
    have hre : restrict (∅ : ZFSet.{u}) δ = ∅ := ZFSet.ext fun z ↦ by simp [mem_restrict]
    constructor
    · rintro ⟨_, _, a₁, u₁, he, hgx_in, _⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rw [hre] at hgx_in
      exact (hGx_base a ha haN).mp hgx_in
    · intro hon
      exact ⟨hpP, hpN, a, ∅, rfl, by rw [hre]; exact (hGx_base a ha haN).mpr hon,
        fun hd ↦ by obtain ⟨y, hy⟩ := mem_dom.mp hd; exact (ZFSet.notMem_empty _ hy).elim⟩
  · have hExt' := coupleTreeFilter_extendsElem (b_K := b_K) mp hkind_fn hkind_dom hkinds' hres H
      hval htest_iff hXN hG₀N (by simpa only [Nat.zero_add] using hGx_gen)
      (fun p hp hpN ↦ by
        have := hGx_ext p hp hpN
        simpa only [G₀, Set.mem_ofPred_eq, hp, hpN, true_and, and_true, Nat.zero_add] using this)
      (by simpa only [Nat.zero_add] using hpair_emb_N n)
    intro p hpP hpN
    have hpG : p ∈ G₀' ↔ p ∈ coupleTreeFilter S S' X 0 N { r | r ∈ G₀ ∧ r ∈ N } b_K := by
      have : p ∈ G₀' ↔ p ∈ { r | r ∈ G₀' ∧ r ∈ N } := ⟨fun h ↦ ⟨h, hpN⟩, fun h ↦ h.1⟩
      rw [this, hG₀_eq]
    rw [hpG]
    simpa only [Nat.zero_add] using hExt' p hpP hpN

/-! ### 2. `elem_Bq_hit` and `elemExtAt_tree_step` -/

set_option linter.longDeclaration false in
/-- Helper: if `q = (a_q, u_q) ∈ (S'.iters (n + k)).poset.P ∩ N` with `δ ∈ dom u_q`
is compatible with every element of `G_x' = coupleTreeFilter S S' X n N G_x b_K`,
then there exist `node₀ ∈ b_K ∩ N` and `r ∈ (S.iters (n + k)).poset.P ∩ N` below
`(a_q, restrict u_q δ)` forcing `node₀ ∈ apply (X (n + k)) (apply u_q δ)` and
compatible with every element of `G_x` along `S.emb n k`. -/
theorem elem_Bq_hit {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (hδ : δ ∈ s.base.κ)
    (hkind_fn : IsFunction S.kinds) (hkind_dom : δ ⊆ dom S.kinds)
    (hkinds' : S'.kinds = insert (ZFSet.pair δ CoordKind.tree.toZF) (restrict S.kinds δ))
    (hres : ∀ m, restrict (S'.books m) δ = restrict (S.books m) δ)
    {U X : ℕ → ZFSet.{u}}
    (H : ∀ m, CaptureBranch.Table (normPoset (S.iters m).poset) (U m) (X m))
    (hval : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      ∀ e ∈ entries s.middle.carrier true,
        val (normFilter (S.iters (n + (k + 1))).poset G) (apply (X (n + (k + 1))) e) =
        val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (apply (X n) e))
    (horder_eq : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      val (normFilter (S.iters (n + (k + 1))).poset G) (U (n + (k + 1))) =
      val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (U n))
    (htest_iff : ∀ m, ∀ a ∈ (extraZeroLift s c m).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books m) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters m).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters m).poset).P
            (normPoset (S.iters m).poset).le (X m) true)
    (hccc : ∀ m, HasCCC s.middle.carrier (S.iters m).poset)
    (hUN : ∀ m, U m ∈ gm.middleSubmodel) (hXN : ∀ m, X m ∈ gm.middleSubmodel)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric ((H 0).tree.poset (normFilter_generic hG₀)) K)
    {n k : ℕ} (hembN : (S.emb n k).fn ∈ gm.middleSubmodel)
    {G_x : Set ZFSet.{u}} (hGx : IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x)
    (_hExt0n : ExtendsElem S 0 n gm.middleSubmodel G₀ G_x)
    {a_q u_q : ZFSet.{u}}
    (hqP : ZFSet.pair a_q u_q ∈ (S'.iters (n + k)).poset.P)
    (hqN : ZFSet.pair a_q u_q ∈ gm.middleSubmodel)
    (hδq : δ ∈ dom u_q)
    (hcompat : ∀ p ∈ coupleTreeFilter S S' X n gm.middleSubmodel G_x
        (treeBranchNodes (aleph1In s.middle.carrier)
          (apply (val (normFilter (S.iters 0).poset G₀) (U 0)) (aleph1In s.middle.carrier)) K),
      (S'.iters (n + k)).poset.Compat (apply (S'.emb n k).fn p) (ZFSet.pair a_q u_q)) :
    let Ω := aleph1In s.middle.carrier
    let π := apply (val (normFilter (S.iters 0).poset G₀) (U 0)) Ω
    ∃ node₀ ∈ treeBranchNodes Ω π K, node₀ ∈ gm.middleSubmodel ∧
      ∃ r ∈ (S.iters (n + k)).poset.P, r ∈ gm.middleSubmodel ∧
        (S.iters (n + k)).poset.Le r (ZFSet.pair a_q (restrict u_q δ)) ∧
        ForcesMem (normPoset (S.iters (n + k)).poset)
          (normElem (S.iters (n + k)).poset.one r)
          (check (normPoset (S.iters (n + k)).poset).one node₀)
          (apply (X (n + k)) (apply u_q δ)) ∧
        ∀ r' ∈ G_x, (S.iters (n + k)).poset.Compat (apply (S.emb n k).fn r') r := by
  intro Ω π
  let P_n := (S.iters n).poset
  let P_nk := (S.iters (n + k)).poset
  let PN_nk := normPoset P_nk
  let N := gm.middleSubmodel
  let Hr := heredCardLtIn s.middle.carrier θ
  let b_K := treeBranchNodes Ω π K
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hT : IsTransitiveClass { z | z ∈ Hr } := fun _ _ hu hv ↦ hHTrans _ hu hv
  have hEl := mp.elem.2.2
  have h1θ_g : aleph1In s.ground.carrier ∈ θ := by
    have hfix := fixed_closed (chain_prep aleph2In_mem) s.generic
    rw [← hfix.aleph1]; exact h1θ
  have hδN : δ ∈ N := gm.M₀_subset_middleSubmodel h1θ_g mp.delta_mem
  have h0N := empty_mem_elem mp
  have hωN := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨_, mp.iterP_mem (n + k)⟩
  have hPN_nk := mp.iterP_mem (n + k)
  have hLN_nk := mp.iterLe_mem (n + k)
  have h1PN_nk := iter_one_mem_elem mp (n + k)
  have hQPN_nk := normPoset_P_mem_N hθM hθReg hωθ hEl P_nk hPN_nk h1PN_nk
  have hQLN_nk := normPoset_le_mem_N hθM hθReg hωθ hEl P_nk hPN_nk hLN_nk h1PN_nk
  have h1eq : PN_nk.one = ∅ := normPoset_one P_nk
  have hlt_eq : ∀ m, ∀ l ∈ δ, apply (S'.books m) l = apply (S.books m) l := fun m l hl ↦ by
    have hm := pair_apply_mem (S.iters m).fn ((S.iters m).domain hl)
    have h2 : ZFSet.pair l (apply (S.books m) l) ∈ restrict (S'.books m) δ := by
      rw [hres m]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
    exact apply_eq_of_mem (S'.iters m).fn (mem_restrict.mp h2).1
  obtain ⟨ha_q, hu_q⟩ := ZFSet.pair_mem_prod.mp hqP
  have ⟨haqN, huqN⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hqN
  have hqresP : ZFSet.pair a_q (restrict u_q δ) ∈ P_nk.P :=
    ZFSet.pair_mem_prod.mpr ⟨ha_q, mem_pool.mpr ((mem_pool.mp hu_q).cut (S.iters (n + k)).mem)⟩
  have hqresN : ZFSet.pair a_q (restrict u_q δ) ∈ N :=
    elemSubmodel_pair_mem hθM hθReg hωθ hEl haqN
      (elemSubmodel_restrict_mem_h hθM hθReg hEl huqN hδN)
  have heq_u := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu_q).sub
    (pair_apply_mem (mem_pool.mp hu_q).fn hδq))).2
  have hequN := elemSubmodel_apply_mem_h hθM hθReg hEl huqN hδN
  have hRN := elemSubmodel_apply_mem_h hθM hθReg hEl (hXN (n + k)) hequN
  -- Step 1: Pick `γ₀ ∈ Ω ∩ N` with `fromAbove` dense on `apply (X (n+k)) (apply u_q δ)`.
  have h𝒜qN : ({ZFSet.pair a_q u_q} : ZFSet.{u}) ∈ N :=
    elemSubmodel_insert_mem_h hθM hθReg hωθ hEl hqN h0N
  have h𝒜qcnt : IsCountableIn s.middle.carrier ({ZFSet.pair a_q u_q} : ZFSet.{u}) :=
    isCountableIn_of_hasInjectionIn
      (singleton_mem (TransitiveModel.trans (S'.iters (n + k)).poset.P_mem hqP)) omega_mem
      ⟨{ZFSet.pair (ZFSet.pair a_q u_q) ∅},
        singleton_mem (pair_mem (TransitiveModel.trans (S'.iters (n + k)).poset.P_mem hqP)
          (empty_mem _)),
        ⟨⟨fun _ hz ↦ by
            rw [ZFSet.mem_singleton.mp hz]
            exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, zfNat_mem_omega 0⟩,
          fun _ hz ↦ by
            rw [ZFSet.mem_singleton.mp hz]
            exact ⟨∅, ZFSet.mem_singleton.mpr rfl,
              fun _ hy ↦ (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2⟩⟩,
          fun _ h1 _ h2 _ _ _ _ ↦
            (ZFSet.mem_singleton.mp h1).trans (ZFSet.mem_singleton.mp h2).symm⟩⟩
      isCountableIn_omega
  obtain ⟨γ₀, hγ₀Ω, hγ₀N, hfa_d⟩ := exists_elem_from_bound mp (H (n + k))
    (hUN (n + k)) (hXN (n + k)) h𝒜qN
    (fun _ hz ↦ (ZFSet.mem_singleton.mp hz) ▸ hqP) h𝒜qcnt
  have hL := ((H 0).tree.system (normFilter_generic hG₀)).levels
  obtain ⟨l₀, hl₀ω, hnb₀⟩ := treeBranchNodes_exists_level hL hK hγ₀Ω
  have hl₀N : l₀ ∈ N :=
    elemSubmodel_countable_subset hθM hθReg hωθ hEl hωN isCountableIn_omega hl₀ω
  let node₀ := ZFSet.pair γ₀ l₀
  have hnode₀M : node₀ ∈ s.middle.carrier :=
    pair_mem (TransitiveModel.trans aleph1In_mem hγ₀Ω) (TransitiveModel.trans omega_mem hl₀ω)
  have hnode₀N : node₀ ∈ N := elemSubmodel_pair_mem hθM hθReg hωθ hEl hγ₀N hl₀N
  have hcknN := check_mem_N hθM hθReg hωθ hEl h0N hnode₀N
  -- Step 2: Define `B_q ∈ N` and its dense completion `E_q ∈ N`, take max antichain `𝒜_e ∈ N`.
  let ρ₀ := envCons (check PN_nk.one node₀) (fun _ ↦ apply (X (n + k)) (apply u_q δ))
  let B_q := ZFSet.sep (fun r ↦ P_nk.Le r (ZFSet.pair a_q (restrict u_q δ)) ∧
    (D0F.mem 0 1).Forces PN_nk (normElem P_nk.one r) ρ₀) P_nk.P
  have hB_qM : B_q ∈ s.middle.carrier := by
    have hne := definable2_normElem_tg P_nk.one P_nk.one_mem
    have hf := D0F.definable_forces PN_nk PN_nk.P_mem PN_nk.le_mem PN_nk.one_mem (D0F.mem 0 1)
    have hleP := CapturePatterns.le_def P_nk
    have hρM : ∀ i, ρ₀ i ∈ s.middle.carrier := fun i ↦ by
      cases i
      · exact check_mem PN_nk.one_mem hnode₀M
      · exact apply_mem (H (n + k)).mem (TransitiveModel.trans (entries_mem true) heq_u)
    have hcore : DefinablePred s.middle.carrier fun env ↦
        (D0F.mem 0 1).Forces PN_nk (normElem P_nk.one (env 0)) (fun i ↦ env (i + 1)) :=
      (DefinablePred.ex ((hne.reindex fun | 0 => 0 | 1 => 1 | m => m).and
        (hf.reindex fun | 0 => 0 | j + 1 => j + 2))).of_iff fun env henv ↦
        ⟨fun ⟨_, _, hx, h⟩ ↦ hx ▸ h, fun h ↦
          ⟨normElem P_nk.one (env 0),
            by unfold normElem; split_ifs
               · exact empty_mem _
               · exact singleton_mem (henv 0), rfl, h⟩⟩
    have hf1 : Definable1 s.middle.carrier fun p ↦
        (D0F.mem 0 1).Forces PN_nk (normElem P_nk.one p) ρ₀ :=
      (definable1_of_pred_params hcore hρM).of_iff fun _ _ ↦ Iff.rfl
    have _ : ZFSet.pair a_q (restrict u_q δ) ∈ s.middle.carrier :=
      TransitiveModel.trans P_nk.P_mem hqresP
    exact sep_mem_of_definable (by zfdef [hleP, hf1]) P_nk.P_mem
  have hB_qN : B_q ∈ N := by
    obtain ⟨φ₁, hφ₁⟩ := exists_formula_d0f_forces_H (M := s.middle.carrier) (D0F.mem 0 1)
    have hPF1 : PureFormula (fun T σ ↦ Realize T φ₁ σ) := ⟨φ₁, fun _ _ _ _ ↦ Iff.rfl⟩
    let hPF_b := (PureFormula.ex ((pfNormElemTG.reindex fun | 0 => 0 | 1 => 6 | 2 => 1 | _ => 7).and
      (hPF1.reindex fun | 0 => 2 | 1 => 3 | 2 => 0 | 3 => 8 | _ => 9))).and
      (⟨.ex (.and (isPair 1 5 0) (.mem 0 4)), fun _ _ _ _ ↦ Iff.rfl⟩ : PureFormula _)
    obtain ⟨φB, hφB⟩ := hPF_b
    let pvec : ℕ → ZFSet.{u} := fun i ↦ match i with
      | 0 => PN_nk.P | 1 => PN_nk.le | 2 => P_nk.le | 3 => ZFSet.pair a_q (restrict u_q δ)
      | 4 => ∅ | 5 => P_nk.one | 6 => check ∅ node₀ | _ => apply (X (n + k)) (apply u_q δ)
    have hpvN : ∀ i, pvec i ∈ N := fun i ↦ by
      rcases i with _ | _ | _ | _ | _ | _ | _ | _ <;> assumption
    have hBH : B_q ∈ Hr :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hB_qM (hEl.1 hPN_nk) ZFSet.sep_subset
    refine elemSubmodel_sep_mem hEl hHTrans (φ := φB) (ρ := pvec) hpvN hPN_nk hBH
      ZFSet.sep_subset fun r hrP ↦ ?_
    have hrH := hHTrans _ (hEl.1 hPN_nk) hrP
    have hnrH := normElem_mem_Hr_tg hθM hθReg hωθ P_nk (hEl.1 hPN_nk) hrP
    rw [ZFSet.mem_sep, hφB { z | z ∈ Hr } hT (envCons r pvec)
      (fun i ↦ by cases i with | zero => exact hrH | succ j => exact hEl.1 (hpvN j))]
    have hre_ne : ∀ x, envCons x (envCons r pvec) ∘
        (fun | 0 => 0 | 1 => 6 | 2 => 1 | _ => 7) =
        envCons x (envCons ∅ (envCons r (fun _ ↦ P_nk.one))) :=
      fun _ ↦ by funext i; rcases i with _ | _ | _ | _ <;> rfl
    have hre_F : ∀ x, envCons x (envCons r pvec) ∘
        (fun | 0 => 2 | 1 => 3 | 2 => 0 | 3 => 8 | _ => 9) =
        envCons PN_nk.P (envCons PN_nk.le (envCons x (envCons (check ∅ node₀)
          (fun _ ↦ apply (X (n + k)) (apply u_q δ))))) :=
      fun _ ↦ by funext i; rcases i with _ | _ | _ | _ | _ <;> rfl
    have hle_iff : (∃ z ∈ Hr, Realize { w | w ∈ Hr } (isPair 1 5 0)
        (envCons z (envCons r pvec)) ∧ z ∈ P_nk.le) ↔
        P_nk.Le r (ZFSet.pair a_q (restrict u_q δ)) :=
      ⟨fun ⟨z, hzH, hp, hm⟩ ↦ by
          have he : z = ZFSet.pair r (ZFSet.pair a_q (restrict u_q δ)) := by
            simpa only [pvec, envCons_zero, envCons_succ] using
              (realize_isPair hT (x := 1) (y := 5) (p := 0) hzH).mp hp
          change ZFSet.pair r (ZFSet.pair a_q (restrict u_q δ)) ∈ P_nk.le; rwa [← he],
       fun h ↦ by
          have hm : ZFSet.pair r (ZFSet.pair a_q (restrict u_q δ)) ∈ P_nk.le := h
          have hzH := hHTrans _ (hEl.1 hLN_nk) hm
          exact ⟨_, hzH, (realize_isPair hT (x := 1) (y := 5) (p := 0) hzH).mpr rfl, hm⟩⟩
    constructor
    · rintro ⟨_, hle, hf⟩
      refine ⟨⟨normElem P_nk.one r, hnrH, ?_, ?_⟩, ?_⟩
      · rw [hre_ne]; simpa only [envCons_zero, envCons_succ, Set.mem_ofPred_eq] using
          (pfNormElemTG_iff hθM hθReg hnrH hrH).mpr rfl
      · rw [hre_F]
        have hallH : ∀ i, envCons PN_nk.P (envCons PN_nk.le (envCons (normElem P_nk.one r)
            (envCons (check ∅ node₀) (fun _ ↦ apply (X (n + k)) (apply u_q δ))))) i ∈ Hr :=
          fun i ↦ by rcases i with _ | _ | _ | _ | _ <;>
            first | exact hEl.1 hQPN_nk | exact hEl.1 hQLN_nk | exact hnrH
                  | exact hEl.1 hcknN | exact hEl.1 hRN
        exact (hφ₁ hθM hθReg hωθ PN_nk (hEl.1 hQPN_nk) (hEl.1 hQLN_nk) _ rfl rfl hallH).mpr
          (by simpa only [ρ₀, h1eq, envCons_zero, envCons_succ] using hf)
      · exact hle_iff.mpr hle
    · rintro ⟨⟨x, hxH, hxeq, hf⟩, hle⟩
      have hxe' : (r = P_nk.one ∧ x = ∅) ∨ (r ≠ P_nk.one ∧ ∀ z ∈ Hr, z ∈ x ↔ z = r) := by
        rw [hre_ne] at hxeq; simpa only [envCons_zero, envCons_succ, Set.mem_ofPred_eq] using hxeq
      have heq := (pfNormElemTG_iff hθM hθReg hxH hrH).mp hxe'
      rw [heq] at hxH hf; rw [hre_F] at hf
      have hallH : ∀ i, envCons PN_nk.P (envCons PN_nk.le (envCons (normElem P_nk.one r)
          (envCons (check ∅ node₀) (fun _ ↦ apply (X (n + k)) (apply u_q δ))))) i ∈ Hr :=
        fun i ↦ by rcases i with _ | _ | _ | _ | _ <;>
          first | exact hEl.1 hQPN_nk | exact hEl.1 hQLN_nk | exact hxH
                | exact hEl.1 hcknN | exact hEl.1 hRN
      exact ⟨hrP, hle_iff.mp hle,
        by simpa only [ρ₀, h1eq, envCons_zero, envCons_succ] using
          (hφ₁ hθM hθReg hωθ PN_nk (hEl.1 hQPN_nk) (hEl.1 hQLN_nk) _ rfl rfl hallH).mp hf⟩
  let E_q := ZFSet.sep (fun r ↦ r ∈ B_q ∨ ∀ r' ∈ P_nk.P, P_nk.Le r' r → r' ∉ B_q) P_nk.P
  have hE_qM : E_q ∈ s.middle.carrier := by
    have _ : B_q ∈ s.middle.carrier := hB_qM
    have _ := P_nk.P_mem
    have hleP := CapturePatterns.le_def P_nk
    have hE_def : Definable1 s.middle.carrier fun r ↦
        r ∈ B_q ∨ ∀ r' ∈ P_nk.P, P_nk.Le r' r → r' ∉ B_q := by zfdef [hleP]
    exact sep_mem_of_definable hE_def P_nk.P_mem
  have hE_qN : E_q ∈ N := by
    have hEH : E_q ∈ Hr :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hE_qM (hEl.1 hPN_nk) ZFSet.sep_subset
    let φE : ZFFormula :=
      .or (.mem 0 1)
          (.all (.imp (.mem 0 3) (.imp (.ex (.and (isPair 1 2 0) (.mem 0 5)))
            (.not (.mem 0 2)))))
    refine elemSubmodel_sep_mem hEl hHTrans (φ := φE)
      (ρ := envCons B_q (envCons P_nk.P (fun _ ↦ P_nk.le)))
      (fun i ↦ by rcases i with _ | _ | _ <;> assumption)
      hPN_nk hEH ZFSet.sep_subset fun r hrP ↦ ?_
    rw [ZFSet.mem_sep]
    simp only [φE, realize_or, realize_mem, realize_all, realize_imp, realize_ex, realize_and,
      realize_not, envCons_zero, envCons_succ]
    constructor
    · rintro ⟨_, h⟩
      refine h.imp id fun hno r' _ hr'P ⟨z, hzH, hp, hm⟩ ↦ ?_
      have he : z = ZFSet.pair r' r := by
        simpa only [envCons_zero, envCons_succ] using
          (realize_isPair hT (x := 1) (y := 2) (p := 0) hzH).mp hp
      exact hno r' hr'P (by change ZFSet.pair r' r ∈ P_nk.le; rwa [← he])
    · intro h
      refine ⟨hrP, h.imp id fun hno r' hr'P hle ↦ ?_⟩
      have hm : ZFSet.pair r' r ∈ P_nk.le := hle
      have hzH := hHTrans _ (hEl.1 hLN_nk) hm
      exact fun hr'B ↦ hno r' (hHTrans _ (hEl.1 hPN_nk) hr'P) hr'P
        ⟨_, hzH, (realize_isPair hT (x := 1) (y := 2) (p := 0) hzH).mpr rfl, hm⟩ hr'B
  have hE_qD : P_nk.IsDense E_q := fun r hr ↦ by
    by_cases h : ∃ r' ∈ P_nk.P, P_nk.Le r' r ∧ r' ∈ B_q
    · obtain ⟨r', hr'P, hr'r, hr'B⟩ := h
      exact ⟨r', ZFSet.mem_sep.mpr ⟨hr'P, .inl hr'B⟩, hr'r⟩
    · push Not at h
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr h⟩, P_nk.le_refl r hr⟩
  obtain ⟨𝒜_e, h𝒜eN, h𝒜eE, h𝒜esubN, _, h𝒜eanti, h𝒜emax⟩ :=
    exists_elem_max_antichain_countable (hccc (n + k)) hθM hθReg h1θ hEl hPN_nk hLN_nk
      hE_qN ZFSet.sep_subset hE_qD
  let 𝒜_b := 𝒜_e ∩ B_q
  have h𝒜bM : 𝒜_b ∈ s.middle.carrier := by
    have _ : 𝒜_e ∈ s.middle.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 h𝒜eN)).1
    have heq : 𝒜_b = ZFSet.sep (fun r ↦ r ∈ B_q) 𝒜_e :=
      ZFSet.ext fun r ↦ by simp [𝒜_b, ZFSet.mem_inter]
    rw [heq]; exact sep_mem_of_definable (by zfdef) ‹_›
  have h𝒜bN : 𝒜_b ∈ N := by
    have hBH : 𝒜_b ∈ Hr :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 h𝒜bM (hEl.1 h𝒜eN)
        fun _ hz ↦ (ZFSet.mem_inter.mp hz).1
    refine elemSubmodel_sep_mem hEl hHTrans (φ := .mem 0 1) (ρ := fun _ ↦ B_q)
      (fun _ ↦ hB_qN) h𝒜eN hBH (fun _ hz ↦ (ZFSet.mem_inter.mp hz).1) fun r _ ↦ by
      simp only [𝒜_b, ZFSet.mem_inter, realize_mem, envCons_zero, envCons_succ]
      exact ⟨fun h ↦ h.2, fun h ↦ ⟨‹_›, h⟩⟩
  -- Step 3: Define `D_b ∈ N` using `(S.emb n k).fn ∈ N` and hit it with `G_x`.
  let emb := S.emb n k
  let D_b := ZFSet.sep (fun t ↦
    (∀ r ∈ 𝒜_b, ¬ P_nk.Compat (apply emb.fn t) r) ∨
    ∃ r ∈ 𝒜_b, ∀ t' ∈ P_n.P, P_n.Le t' t → P_nk.Compat (apply emb.fn t') r) P_n.P
  have hD_bM : D_b ∈ s.middle.carrier := by
    have _ := P_nk.P_mem; have _ := P_n.P_mem; have _ := h𝒜bM; have _ := emb.fn_mem
    have hleP := CapturePatterns.le_def P_nk
    have hlePn := CapturePatterns.le_def P_n
    have hcp : Definable2 s.middle.carrier P_nk.Compat := by
      unfold ForcingPoset.Compat; zfdef [hleP]
    have hD_def : Definable1 s.middle.carrier fun t ↦
        (∀ r ∈ 𝒜_b, ¬ P_nk.Compat (apply emb.fn t) r) ∨
        ∃ r ∈ 𝒜_b, ∀ t' ∈ P_n.P, P_n.Le t' t → P_nk.Compat (apply emb.fn t') r := by
      zfdef [hlePn, hcp, def_app, app_mem]
    exact sep_mem_of_definable hD_def P_n.P_mem
  have hD_bN : D_b ∈ N := by
      have hDH : D_b ∈ Hr :=
        subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hD_bM (hEl.1 (mp.iterP_mem n)) ZFSet.sep_subset
      have happ_emb : ∀ t ∈ P_n.P, t ∈ Hr → apply emb.fn t ∈ Hr :=
        fun t ht _ ↦ hHTrans _ (hEl.1 hPN_nk) (emb.apply_mem_P ht)
      let φD : ZFFormula :=
        .or (.all (.imp (.mem 0 2) (.not (.ex (.and (.ex (.and (isPair 3 1 0) (.mem 0 5)))
              (.ex (.and (.mem 0 8) (.and (.ex (.and (isPair 1 2 0) (.mem 0 10)))
                (.ex (.and (.mem 0 10) (isPair 1 3 0)))))))))))
            (.ex (.and (.mem 0 2) (.all (.imp (.mem 0 5)
              (.imp (.ex (.and (isPair 1 3 0) (.mem 0 7)))
                (.ex (.and (.ex (.and (isPair 2 1 0) (.mem 0 6)))
                  (.ex (.and (.mem 0 9) (.and (.ex (.and (isPair 1 2 0) (.mem 0 11)))
                    (.ex (.and (.mem 0 11) (isPair 1 4 0)))))))))))))
      refine elemSubmodel_sep_mem hEl hHTrans (φ := φD)
        (ρ := envCons 𝒜_b (envCons emb.fn (envCons P_n.P (envCons P_n.le
          (envCons P_nk.P (fun _ ↦ P_nk.le))))))
        (fun i ↦ by rcases i with _ | _ | _ | _ | _ | _ <;>
          first | exact h𝒜bN | exact hembN | exact mp.iterP_mem n
                | exact mp.iterLe_mem n | exact hPN_nk | exact hLN_nk)
        (mp.iterP_mem n) hDH ZFSet.sep_subset fun t htP ↦ ?_
      have htH := hHTrans _ (hEl.1 (mp.iterP_mem n)) htP
      rw [ZFSet.mem_sep]
      simp only [φD, realize_or, realize_all, realize_imp, realize_not, realize_ex, realize_and,
        realize_mem, envCons_zero, envCons_succ]
      refine ⟨fun ⟨_, h⟩ ↦ h.imp ?_ ?_, fun h ↦ ⟨htP, h.imp ?_ ?_⟩⟩
      · intro hall r hrH hr ⟨x, hxH, ⟨z, hzH, hzp, hzm⟩, w, hwH, hw,
          ⟨z1, hz1H, h1p, h1m⟩, ⟨z2, hz2H, h2m, h2p⟩⟩
        have ez : z = ZFSet.pair t x := by
          simpa only [envCons_zero, envCons_succ] using
            (realize_isPair hT (x := 3) (y := 1) (p := 0) hzH).mp hzp
        have hxe : x = apply emb.fn t :=
          (apply_eq_of_mem (isFunction_of_isFunc emb.isFunc) (ez ▸ hzm)).symm
        have e1 : z1 = ZFSet.pair w x := by
          simpa only [envCons_zero, envCons_succ] using
            (realize_isPair hT (x := 1) (y := 2) (p := 0) hz1H).mp h1p
        have e2 : z2 = ZFSet.pair w r := by
          simpa only [envCons_zero, envCons_succ] using
            (realize_isPair hT (x := 1) (y := 3) (p := 0) hz2H).mp h2p
        exact hall r hr ⟨w, hw, by change ZFSet.pair w _ ∈ P_nk.le; rw [← hxe, ← e1]; exact h1m,
          by change ZFSet.pair w r ∈ P_nk.le; rw [← e2]; exact h2m⟩
      · rintro ⟨r, hr, hall⟩
        have hrH := hHTrans _ (hEl.1 h𝒜bN) hr
        refine ⟨r, hrH, hr, fun t' ht'H ht'P ⟨z, hzH, hzp, hzm⟩ ↦ ?_⟩
        have hle : P_n.Le t' t := by
          have ez : z = ZFSet.pair t' t := by
            simpa only [envCons_zero, envCons_succ] using
              (realize_isPair hT (x := 1) (y := 3) (p := 0) hzH).mp hzp
          change ZFSet.pair t' t ∈ P_n.le; rw [← ez]; exact hzm
        obtain ⟨w, hw, h1, h2⟩ := hall t' ht'P hle
        have hxH := happ_emb t' ht'P ht'H
        have hwH := hHTrans _ (hEl.1 hPN_nk) hw
        have h1m : ZFSet.pair w (apply emb.fn t') ∈ P_nk.le := h1
        have h2m : ZFSet.pair w r ∈ P_nk.le := h2
        have hzm' : ZFSet.pair t' (apply emb.fn t') ∈ emb.fn :=
          by obtain ⟨y, hy, _⟩ := emb.isFunc.2 t' ht'P
             exact (apply_eq_of_mem (isFunction_of_isFunc emb.isFunc) hy).symm ▸ hy
        exact ⟨apply emb.fn t', hxH,
          ⟨_, hHTrans _ (hEl.1 hembN) hzm',
            (realize_isPair hT (x := 2) (y := 1) (p := 0) (hHTrans _ (hEl.1 hembN) hzm')).mpr rfl,
            hzm'⟩,
          w, hwH, hw,
          ⟨_, hHTrans _ (hEl.1 hLN_nk) h1m,
            (realize_isPair hT (x := 1) (y := 2) (p := 0) (hHTrans _ (hEl.1 hLN_nk) h1m)).mpr rfl,
            h1m⟩,
          ⟨_, hHTrans _ (hEl.1 hLN_nk) h2m, h2m,
            (realize_isPair hT (x := 1) (y := 4) (p := 0) (hHTrans _ (hEl.1 hLN_nk) h2m)).mpr rfl⟩⟩
      · intro hall r hr hc
        have hrH := hHTrans _ (hEl.1 h𝒜bN) hr
        apply hall r hrH hr
        obtain ⟨w, hw, h1, h2⟩ := hc
        have hxH := happ_emb t htP htH
        have hwH := hHTrans _ (hEl.1 hPN_nk) hw
        have h1m : ZFSet.pair w (apply emb.fn t) ∈ P_nk.le := h1
        have h2m : ZFSet.pair w r ∈ P_nk.le := h2
        have hzm : ZFSet.pair t (apply emb.fn t) ∈ emb.fn :=
          by obtain ⟨y, hy, _⟩ := emb.isFunc.2 t htP
             exact (apply_eq_of_mem (isFunction_of_isFunc emb.isFunc) hy).symm ▸ hy
        exact ⟨apply emb.fn t, hxH,
          ⟨_, hHTrans _ (hEl.1 hembN) hzm,
            (realize_isPair hT (x := 3) (y := 1) (p := 0) (hHTrans _ (hEl.1 hembN) hzm)).mpr rfl,
            hzm⟩,
          w, hwH, hw,
          ⟨_, hHTrans _ (hEl.1 hLN_nk) h1m,
            (realize_isPair hT (x := 1) (y := 2) (p := 0) (hHTrans _ (hEl.1 hLN_nk) h1m)).mpr rfl,
            h1m⟩,
          ⟨_, hHTrans _ (hEl.1 hLN_nk) h2m, h2m,
            (realize_isPair hT (x := 1) (y := 3) (p := 0) (hHTrans _ (hEl.1 hLN_nk) h2m)).mpr rfl⟩⟩
      · rintro ⟨r, _, hr, hall⟩
        refine ⟨r, hr, fun t' ht'P hle ↦ ?_⟩
        have ht'H := hHTrans _ (hEl.1 (mp.iterP_mem n)) ht'P
        have hlem : ZFSet.pair t' t ∈ P_n.le := hle
        have hleH := hHTrans _ (hEl.1 (mp.iterLe_mem n)) hlem
        obtain ⟨x, _, ⟨z, hzH, hzp, hzm⟩, w, _, hw,
          ⟨z1, hz1H, h1p, h1m⟩, ⟨z2, hz2H, h2m, h2p⟩⟩ :=
          hall t' ht'H ht'P
            ⟨_, hleH, (realize_isPair hT (x := 1) (y := 3) (p := 0) hleH).mpr rfl, hlem⟩
        have ez : z = ZFSet.pair t' x := by
          simpa only [envCons_zero, envCons_succ] using
            (realize_isPair hT (x := 2) (y := 1) (p := 0) hzH).mp hzp
        have hxe : x = apply emb.fn t' :=
          (apply_eq_of_mem (isFunction_of_isFunc emb.isFunc) (ez ▸ hzm)).symm
        have e1 : z1 = ZFSet.pair w x := by
          simpa only [envCons_zero, envCons_succ] using
            (realize_isPair hT (x := 1) (y := 2) (p := 0) hz1H).mp h1p
        have e2 : z2 = ZFSet.pair w r := by
          simpa only [envCons_zero, envCons_succ] using
            (realize_isPair hT (x := 1) (y := 4) (p := 0) hz2H).mp h2p
        exact ⟨w, hw, by change ZFSet.pair w _ ∈ P_nk.le; rw [← hxe, ← e1]; exact h1m,
          by change ZFSet.pair w r ∈ P_nk.le; rw [← e2]; exact h2m⟩
  have hD_bD : P_n.IsDense D_b := fun t₀ ht₀ ↦ by
    by_cases h : ∃ t₁ ∈ P_n.P, P_n.Le t₁ t₀ ∧ ∃ r ∈ 𝒜_b, P_nk.Compat (apply emb.fn t₁) r
    · obtain ⟨t₁, ht₁P, ht₁0, r, hr𝒜, w, hwP, hwt₁, hwr⟩ := h
      obtain ⟨t₂, ht₂P, hred⟩ := emb.reduction w hwP
      have hcomp12 : P_n.Compat t₁ t₂ := by
        by_contra hnc
        obtain ⟨v, hvP, hvt₂, hvw⟩ := hred t₂ ht₂P (P_n.le_refl t₂ ht₂P)
        exact emb.incompat t₁ ht₁P t₂ ht₂P hnc ⟨v, hvP, hvw.trans hwt₁, hvt₂⟩
      obtain ⟨t₃, ht₃P, ht₃1, ht₃2⟩ := hcomp12
      exact ⟨t₃, ZFSet.mem_sep.mpr ⟨ht₃P, .inr ⟨r, hr𝒜, fun t' ht'P ht'3 ↦ by
        obtain ⟨v, hvP, hvt', hvw⟩ := hred t' ht'P (ht'3.trans ht₃2)
        exact ⟨v, hvP, hvt', hvw.trans hwr⟩⟩⟩, ht₃1.trans ht₁0⟩
    · push Not at h
      exact ⟨t₀, ZFSet.mem_sep.mpr ⟨ht₀, .inl fun r hr𝒜 ↦ h t₀ ht₀ (P_n.le_refl t₀ ht₀) r hr𝒜⟩,
        P_n.le_refl t₀ ht₀⟩
  obtain ⟨t_hit, htG, htD⟩ := hGx.meets_dense D_b hD_bN hD_bD
  rcases (ZFSet.mem_sep.mp htD).2 with hno | ⟨r, hr𝒜, hgood⟩
  · -- Contradict `hno` using `exists_entry_cone_in_gx` at stage `n`.
    exfalso
    obtain ⟨r_c, hrcG, e_c, he_c, he_cN, hfc⟩ :=
      exists_entry_cone_in_gx mp (H n) (hUN n) (hXN n) hGx hγ₀Ω hγ₀N hl₀ω
    obtain ⟨t_m, htmG, htm_t, htm_c⟩ := hGx.directed htG hrcG
    obtain ⟨a_m, ha_m, u_m, hu_m, rfl⟩ := ZFSet.mem_prod.mp (hGx.subset t_m htmG).1
    have hpc_ins := le_insert_entry_iet (S'.iters n) hδ ha_m hu_m he_c
    have ⟨hamN, humN⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl (hGx.subset _ htmG).2
    have hpcN : ZFSet.pair a_m (insert (ZFSet.pair δ e_c) u_m) ∈ N :=
      elemSubmodel_pair_mem hθM hθReg hωθ hEl hamN
        (elemSubmodel_insert_mem_h hθM hθReg hωθ hEl
          (elemSubmodel_pair_mem hθM hθReg hωθ hEl hδN he_cN) humN)
    have hfc_m := hfc.mono ((normPoset_le (hGx.subset _ htmG).1 (hGx.subset r_c hrcG).1).mpr htm_c)
    have hpc_in : ZFSet.pair a_m (insert (ZFSet.pair δ e_c) u_m) ∈
        coupleTreeFilter S S' X n N G_x b_K :=
      ⟨hpc_ins.1, hpcN, a_m, insert (ZFSet.pair δ e_c) u_m, rfl,
        by rw [restrict_insert_self_iet hu_m]; exact htmG,
        fun _ ↦ ⟨node₀, hnb₀, hnode₀N, ZFSet.pair a_m u_m, htmG,
          by rw [apply_insert_self_iet hu_m]
             exact forces_mem_of_cone (H n) (hGx.subset _ htmG).1 he_c hγ₀Ω hl₀ω hfc_m⟩⟩
    obtain ⟨cw, hcwP, hcw_pc, hcw_q⟩ := hcompat _ hpc_in
    obtain ⟨b, hb, w, hw, rfl⟩ := ZFSet.mem_prod.mp hcwP
    have hwr : restrict w δ ∈ s.base.pool δ :=
      mem_pool.mpr ((mem_pool.mp hw).cut (S.iters (n + k)).mem)
    have hbrP : ZFSet.pair b (restrict w δ) ∈ P_nk.P := ZFSet.pair_mem_prod.mpr ⟨hb, hwr⟩
    obtain ⟨r₁, hr₁P, hr₁_br, hfa₁⟩ := hfa_d a_q u_q (ZFSet.mem_singleton.mpr rfl) hδq _ hbrP
    obtain ⟨b₂, hb₂, w₂, hw₂, rfl⟩ := ZFSet.mem_prod.mp hr₁P
    obtain ⟨a_cn, u_cn, hpe1, hpe2, hδ_eq⟩ := tree_emb_pair_eq hkind_fn hkind_dom hkinds' n k
      ha_m (ZFSet.pair_mem_prod.mp hpc_ins.1).2
    rw [restrict_insert_self_iet hu_m] at hpe2
    obtain ⟨hδ_cn, hcn_eq⟩ := hδ_eq (mem_dom.mpr ⟨e_c, ZFSet.mem_insert _ _⟩)
    rw [apply_insert_self_iet hu_m] at hcn_eq
    have hδw : δ ∈ dom w := ((S'.iters (n + k)).le_iff.mp hcw_q).2.2.2.2.2.1 hδq
    have hew := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hw).sub
      (pair_apply_mem (mem_pool.mp hw).fn hδw))).2
    have hsub_u0 : ZFSet.pair (normElem P_nk.one (ZFSet.pair b (restrict w δ)))
        (ZFSet.pair (apply w δ) (apply u_q δ)) ∈
        row s.middle.carrier PN_nk.P PN_nk.le (X (n + k)) true :=
      (htest_iff (n + k) b hb (restrict w δ) hwr (apply w δ) hew (apply u_q δ) heq_u).mp
        (((S'.iters (n + k)).le_iff.mp hcw_q).2.2.2.2.2.2 δ hδq)
    have hsub_c0 : ZFSet.pair (normElem P_nk.one (ZFSet.pair b (restrict w δ)))
        (ZFSet.pair (apply w δ) e_c) ∈
        row s.middle.carrier PN_nk.P PN_nk.le (X (n + k)) true :=
      (htest_iff (n + k) b hb (restrict w δ) hwr (apply w δ) hew e_c he_c).mp
        (hcn_eq ▸ ((S'.iters (n + k)).le_iff.mp (hpe1 ▸ hcw_pc)).2.2.2.2.2.2 δ hδ_cn)
    have hrow_mono : ∀ {e₁ e₂}, e₁ ∈ entries s.middle.carrier true →
        e₂ ∈ entries s.middle.carrier true →
        ZFSet.pair (normElem P_nk.one (ZFSet.pair b (restrict w δ))) (ZFSet.pair e₁ e₂) ∈
          row s.middle.carrier PN_nk.P PN_nk.le (X (n + k)) true →
        ZFSet.pair (normElem P_nk.one (ZFSet.pair b₂ w₂)) (ZFSet.pair e₁ e₂) ∈
          row s.middle.carrier PN_nk.P PN_nk.le (X (n + k)) true := fun h1 h2 hr ↦
      ((H (n + k)).row_iff (mem_normDom.mpr ⟨_, hr₁P, rfl⟩) h1 h2).mpr fun G₁ hG₁ hm ↦
        ((H (n + k)).row_iff (mem_normDom.mpr ⟨_, hbrP, rfl⟩) h1 h2).mp hr G₁ hG₁
          (hG₁.upward hm (mem_normDom.mpr ⟨_, hbrP, rfl⟩) ((normPoset_le hr₁P hbrP).mpr hr₁_br))
    have hbr_emb : P_nk.Le (ZFSet.pair b (restrict w δ))
        (apply emb.fn (ZFSet.pair a_m u_m)) := by
      have hembP := apply_mem_codomain emb.isFunc (hGx.subset _ htmG).1
      rw [hpe2] at hembP ⊢
      obtain ⟨hac', huc'⟩ := ZFSet.pair_mem_prod.mp hembP
      have h1 := (S'.iters (n + k)).le_iff.mp (hpe1 ▸ hcw_pc)
      exact (S.iters (n + k)).le_iff.mpr ⟨hb, hwr, hac', huc', h1.2.2.2.2.1,
        fun l hl ↦ by
          have hld := (mem_pool.mp huc').bound hl
          have hlu : l ∈ dom u_cn := by
            obtain ⟨z, hz⟩ := mem_dom.mp hl; exact mem_dom.mpr ⟨z, (mem_restrict.mp hz).1⟩
          obtain ⟨y, hy⟩ := mem_dom.mp (h1.2.2.2.2.2.1 hlu)
          exact mem_dom.mpr ⟨y, pair_mem_restrict.mpr ⟨hy, hld⟩⟩,
        fun l hl ↦ by
          have hld := (mem_pool.mp huc').bound hl
          have hlu : l ∈ dom u_cn := by
            obtain ⟨z, hz⟩ := mem_dom.mp hl; exact mem_dom.mpr ⟨z, (mem_restrict.mp hz).1⟩
          have hrl : restrict (restrict w δ) l = restrict w l := by
            ext z; simp only [mem_restrict]
            exact ⟨fun ⟨⟨h1, _⟩, j, hj, y, he⟩ ↦ ⟨h1, j, hj, y, he⟩,
              fun ⟨h1, j, hj, y, he⟩ ↦
                ⟨⟨h1, j, (S.iters (n + k)).ord.isTransitive l hld hj, y, he⟩, j, hj, y, he⟩⟩
          have hwl := apply_eq_of_mem (mem_pool.mp hwr).fn
            (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp hw).fn
              (h1.2.2.2.2.2.1 hlu), hld⟩)
          have huc_l := apply_eq_of_mem (mem_pool.mp huc').fn
            (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp h1.2.2.2.1).fn hlu, hld⟩)
          rw [hrl, hwl, huc_l]; simpa only [PairTest, hlt_eq (n + k) l hld] using
            h1.2.2.2.2.2.2 l hlu⟩
    have hr₁_emb : P_nk.Le (ZFSet.pair b₂ w₂) (apply emb.fn (ZFSet.pair a_m u_m)) :=
      hr₁_br.trans hbr_emb
    have hnorm_inj : ∀ {p q : ZFSet.{u}}, normElem P_nk.one p = normElem P_nk.one q → p = q := by
      intro p q he
      by_cases h1 : p = P_nk.one <;> by_cases h2 : q = P_nk.one
      · exact h1.trans h2.symm
      · exfalso; simp only [normElem, ite_eq_left h1, ite_eq_right h2] at he
        exact ZFSet.notMem_empty q (by rw [he]; exact ZFSet.mem_singleton.mpr rfl)
      · exfalso; simp only [normElem, ite_eq_right h1, ite_eq_left h2] at he
        exact ZFSet.notMem_empty p (by rw [← he]; exact ZFSet.mem_singleton.mpr rfl)
      · simp only [normElem, ite_eq_right h1, ite_eq_right h2] at he
        exact ZFSet.mem_singleton.mp (by rw [← he]; exact ZFSet.mem_singleton.mpr rfl)
    have hfm_r₁ := forces_node_of_cone_sub_and_fromAbove (H (n + k)) hr₁P heq_u hew hγ₀Ω hl₀ω
      hfa₁ (hrow_mono hew heq_u hsub_u0) fun G₁ hG₁n hr₁G₁ ↦ by
        let G₁_raw : Set ZFSet.{u} :=
          { z | z ∈ P_nk.P ∧ normElem P_nk.one z ∈ G₁ }
        have hG₁_raw : IsGeneric P_nk G₁_raw := by
          refine ⟨⟨fun _ h ↦ h.1, ⟨P_nk.one_mem_P, by
              have : normElem P_nk.one P_nk.one = PN_nk.one := by
                change normElem P_nk.one P_nk.one = ∅; simp [normElem]
              rw [this]; exact hG₁n.one_mem⟩,
            fun {p q} hp hq hle ↦ ⟨hq, hG₁n.upward hp.2 (mem_normDom.mpr ⟨_, hq, rfl⟩)
              ((normPoset_le hp.1 hq).mpr hle)⟩,
            fun {p q} hp hq ↦ by
              obtain ⟨z, hz, hzp, hzq⟩ := hG₁n.directed hp.2 hq.2
              obtain ⟨s₁, hs₁, rfl⟩ := mem_normDom.mp (hG₁n.subset hz)
              exact ⟨s₁, ⟨hs₁, hz⟩, (normPoset_le hs₁ hp.1).mp hzp,
                (normPoset_le hs₁ hq.1).mp hzq⟩⟩,
            fun D hDM hDD ↦ by
              let DN := ZFSet.sep (fun z ↦ ∃ s₁ ∈ D, z = normElem P_nk.one s₁) PN_nk.P
              have hDNM : DN ∈ s.middle.carrier := by
                have hne := definable2_normElem_tg P_nk.one P_nk.one_mem
                exact sep_mem_of_definable (by zfdef [hne]) PN_nk.P_mem
              obtain ⟨z, hzG, hzD⟩ := hG₁n.meets_dense DN hDNM fun z hz ↦ by
                obtain ⟨q₀, hq₀, rfl⟩ := mem_normDom.mp hz
                obtain ⟨s₁, hs₁D, hs₁q⟩ := hDD q₀ hq₀
                exact ⟨normElem P_nk.one s₁,
                  ZFSet.mem_sep.mpr ⟨mem_normDom.mpr ⟨s₁, hs₁q.mem_left, rfl⟩, s₁, hs₁D, rfl⟩,
                  (normPoset_le hs₁q.mem_left hq₀).mpr hs₁q⟩
              obtain ⟨s₁, hs₁D, rfl⟩ := (ZFSet.mem_sep.mp hzD).2
              obtain ⟨s', hs', he⟩ := mem_normDom.mp (hG₁n.subset hzG)
              exact ⟨s₁, ⟨(hnorm_inj he.symm) ▸ hs', hzG⟩, hs₁D⟩⟩
        have hG₁_eq : normFilter P_nk G₁_raw = G₁ := Set.ext fun z ↦
          ⟨fun ⟨_, hr, he⟩ ↦ he ▸ hr.2,
           fun hz ↦ by
             obtain ⟨s₁, hs₁, rfl⟩ := mem_normDom.mp (hG₁n.subset hz)
             exact ⟨s₁, ⟨hs₁, hz⟩, rfl⟩⟩
        rw [← hG₁_eq] at hr₁G₁ ⊢
        have hr₁_in : ZFSet.pair b₂ w₂ ∈ G₁_raw := by
          obtain ⟨s₁, hs₁, he⟩ := hr₁G₁
          exact (hnorm_inj he.symm) ▸ hs₁
        have hsub_ec := ((H (n + k)).row_iff (mem_normDom.mpr ⟨_, hr₁P, rfl⟩) hew he_c).mp
          (hrow_mono hew he_c hsub_c0) _ (normFilter_generic hG₁_raw) hr₁G₁
        have hρMc : ∀ i, envCons (check (normPoset P_n).one Ω)
            (envCons (U n) (envCons (apply (X n) e_c)
              (envCons (check (normPoset P_n).one γ₀)
                (envCons (check (normPoset P_n).one l₀)
                  (fun _ ↦ check (normPoset P_n).one ZFSet.omega.{u}))))) i ∈
            s.middle.carrier := fun i ↦ by
          rcases i with _ | _ | _ | _ | _ | _ <;>
            first | exact check_mem (normPoset _).one_mem aleph1In_mem | exact (H n).tree.mem
                  | exact apply_mem (H n).mem (TransitiveModel.trans (entries_mem true) he_c)
                  | exact check_mem (normPoset _).one_mem (TransitiveModel.trans aleph1In_mem hγ₀Ω)
                  | exact check_mem (normPoset _).one_mem (TransitiveModel.trans omega_mem hl₀ω)
                  | exact check_mem (normPoset _).one_mem omega_mem
        have hρNc : ∀ i, IsName (normPoset P_n).P
            (envCons (check (normPoset P_n).one Ω)
              (envCons (U n) (envCons (apply (X n) e_c)
                (envCons (check (normPoset P_n).one γ₀)
                  (envCons (check (normPoset P_n).one l₀)
                    (fun _ ↦ check (normPoset P_n).one ZFSet.omega.{u}))))) i) :=
          fun i ↦ by
            rcases i with _ | _ | _ | _ | _ | _ <;>
              first | exact isName_check (normPoset _).one_mem_P Ω | exact (H n).tree.isName
                    | exact ((H n).name he_c).isName | exact isName_check (normPoset _).one_mem_P γ₀
                    | exact isName_check (normPoset _).one_mem_P l₀
                    | exact isName_check (normPoset _).one_mem_P ZFSet.omega.{u}
        have heq_ec : val (normFilter P_nk G₁_raw) (apply (X (n + k)) e_c) =
            cone Ω (apply (val (normFilter P_nk G₁_raw) (U (n + k))) Ω) γ₀ l₀ := by
          cases k with
          | zero =>
            have htm_in : ZFSet.pair a_m u_m ∈ G₁_raw :=
              hG₁_raw.upward hr₁_in (hGx.subset _ htmG).1
                (by rwa [S.apply_emb_zero n (hGx.subset _ htmG).1] at hr₁_emb)
            have hG₁n' := normFilter_generic hG₁_raw
            have hcomp_c : val (normFilter P_n G₁_raw) ∘
                envCons (check (normPoset P_n).one Ω) (envCons (U n) (envCons (apply (X n) e_c)
                  (envCons (check (normPoset P_n).one γ₀)
                    (envCons (check (normPoset P_n).one l₀)
                      (fun _ ↦ check (normPoset P_n).one ZFSet.omega.{u}))))) =
                envCons Ω (envCons (val (normFilter P_n G₁_raw) (U n))
                  (envCons (val (normFilter P_n G₁_raw) (apply (X n) e_c))
                    (envCons γ₀ (envCons l₀ (fun _ ↦ ZFSet.omega.{u}))))) := by
              funext i; rcases i with _ | _ | _ | _ | _ | _ <;>
                first | exact val_check (one := (normPoset _).one) hG₁n'.one_mem _ | rfl
            have hev := (D0F.truth_lemma hG₁n' D0F.coneEqRecordD0 hρMc hρNc).mpr
              ⟨_, ⟨ZFSet.pair a_m u_m, htm_in, rfl⟩, hfc_m⟩
            rw [hcomp_c] at hev
            exact (D0F.eval_coneEqRecordD0 ((H n).tree.system hG₁n').levels hγ₀Ω hl₀ω).mp hev
          | succ m =>
            rw [hval n m G₁_raw hG₁_raw e_c he_c, horder_eq n m G₁_raw hG₁_raw]
            have hGpre := (S.emb n (m + 1)).preimage_isGeneric hG₁_raw
            have hGpren := normFilter_generic hGpre
            have htm_in : ZFSet.pair a_m u_m ∈ (S.emb n (m + 1)).preimage G₁_raw :=
              ⟨(hGx.subset _ htmG).1, hG₁_raw.upward hr₁_in hr₁_emb.mem_right hr₁_emb⟩
            have hcomp_c : val (normFilter P_n ((S.emb n (m + 1)).preimage G₁_raw)) ∘
                envCons (check (normPoset P_n).one Ω) (envCons (U n) (envCons (apply (X n) e_c)
                  (envCons (check (normPoset P_n).one γ₀)
                    (envCons (check (normPoset P_n).one l₀)
                      (fun _ ↦ check (normPoset P_n).one ZFSet.omega.{u}))))) =
                envCons Ω (envCons (val (normFilter P_n ((S.emb n (m + 1)).preimage G₁_raw)) (U n))
                  (envCons (val (normFilter P_n ((S.emb n (m + 1)).preimage G₁_raw))
                    (apply (X n) e_c)) (envCons γ₀ (envCons l₀ (fun _ ↦ ZFSet.omega.{u}))))) := by
              funext i; rcases i with _ | _ | _ | _ | _ | _ <;>
                first | exact val_check (one := (normPoset _).one) hGpren.one_mem _ | rfl
            have hev := (D0F.truth_lemma hGpren D0F.coneEqRecordD0 hρMc hρNc).mpr
              ⟨_, ⟨ZFSet.pair a_m u_m, htm_in, rfl⟩, hfc_m⟩
            rw [hcomp_c] at hev
            exact (D0F.eval_coneEqRecordD0 ((H n).tree.system hGpren).levels hγ₀Ω hl₀ω).mp hev
        exact heq_ec ▸ hsub_ec
    have hr₁_q : P_nk.Le (ZFSet.pair b₂ w₂) (ZFSet.pair a_q (restrict u_q δ)) := by
      have h1 := (S'.iters (n + k)).le_iff.mp hcw_q
      have hbr_q : P_nk.Le (ZFSet.pair b (restrict w δ)) (ZFSet.pair a_q (restrict u_q δ)) :=
        (S.iters (n + k)).le_iff.mpr ⟨hb, hwr, ha_q,
          mem_pool.mpr ((mem_pool.mp hu_q).cut (S.iters (n + k)).mem), h1.2.2.2.2.1,
          fun l hl ↦ by
            have hld := ((mem_pool.mp hu_q).cut (S.iters (n + k)).mem).bound hl
            have hlu : l ∈ dom u_q := by
              obtain ⟨z, hz⟩ := mem_dom.mp hl; exact mem_dom.mpr ⟨z, (mem_restrict.mp hz).1⟩
            obtain ⟨y, hy⟩ := mem_dom.mp (h1.2.2.2.2.2.1 hlu)
            exact mem_dom.mpr ⟨y, pair_mem_restrict.mpr ⟨hy, hld⟩⟩,
          fun l hl ↦ by
            have hld := ((mem_pool.mp hu_q).cut (S.iters (n + k)).mem).bound hl
            have hlu : l ∈ dom u_q := by
              obtain ⟨z, hz⟩ := mem_dom.mp hl; exact mem_dom.mpr ⟨z, (mem_restrict.mp hz).1⟩
            have hrl : restrict (restrict w δ) l = restrict w l := by
              ext z; simp only [mem_restrict]
              exact ⟨fun ⟨⟨h1, _⟩, j, hj, y, he⟩ ↦ ⟨h1, j, hj, y, he⟩,
                fun ⟨h1, j, hj, y, he⟩ ↦
                  ⟨⟨h1, j, (S.iters (n + k)).ord.isTransitive l hld hj, y, he⟩, j, hj, y, he⟩⟩
            have hwl := apply_eq_of_mem (mem_pool.mp hwr).fn
              (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp hw).fn
                (h1.2.2.2.2.2.1 hlu), hld⟩)
            have hul := apply_eq_of_mem (mem_pool.mp (mem_pool.mpr ((mem_pool.mp hu_q).cut
              (S.iters (n + k)).mem))).fn
              (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp hu_q).fn hlu, hld⟩)
            rw [hrl, hwl, hul]; simpa only [PairTest, hlt_eq (n + k) l hld] using
              h1.2.2.2.2.2.2 l hlu⟩
      exact hr₁_br.trans hbr_q
    have hd0f_r₁ : (D0F.mem 0 1).Forces PN_nk (normElem P_nk.one (ZFSet.pair b₂ w₂)) ρ₀ := by
      refine D0F.Forces.of_dense (mem_normDom.mpr ⟨_, hr₁P, rfl⟩) fun z hz hzr ↦ ?_
      obtain ⟨s₁, hs₁P, rfl⟩ := mem_normDom.mp hz
      obtain ⟨G₁, hG₁, hs₁G⟩ := exists_generic s.middle P_nk hs₁P
      have hG₁n := normFilter_generic hG₁
      have hρM0 : ∀ i, ρ₀ i ∈ s.middle.carrier := fun i ↦ by
        cases i
        · exact check_mem PN_nk.one_mem hnode₀M
        · exact apply_mem (H (n + k)).mem (TransitiveModel.trans (entries_mem true) heq_u)
      have hρN0 : ∀ i, IsName PN_nk.P (ρ₀ i) := fun i ↦ by
        cases i
        · exact isName_check PN_nk.one_mem_P _
        · exact ((H (n + k)).name heq_u).isName
      have htr := truth_mem hG₁n (hρM0 0) (hρM0 1) (hρN0 0) (hρN0 1)
      simp only [ρ₀, envCons_zero, envCons_succ] at htr
      rw [val_check hG₁n.one_mem] at htr
      have hin := htr.mpr ⟨_, ⟨ZFSet.pair b₂ w₂, hG₁.upward hs₁G hr₁P
        ((normPoset_le hs₁P hr₁P).mp hzr), rfl⟩, hfm_r₁⟩
      obtain ⟨w₀, hw₀G, hw₀f⟩ := (D0F.truth_lemma hG₁n (D0F.mem 0 1) hρM0 hρN0).mp (by
        simpa only [D0F.eval, ρ₀, Function.comp_apply, envCons_zero, envCons_succ,
          val_check (one := PN_nk.one) hG₁n.one_mem] using hin)
      obtain ⟨z₀, hz₀G, hz₀s, hz₀w⟩ := hG₁n.directed ⟨s₁, hs₁G, rfl⟩ hw₀G
      exact ⟨z₀, hG₁n.subset hz₀G, hz₀s, hw₀f.mono hz₀w⟩
    have hr₁_B : ZFSet.pair b₂ w₂ ∈ B_q := ZFSet.mem_sep.mpr ⟨hr₁P, hr₁_q, hd0f_r₁⟩
    obtain ⟨r₀, hr₀e, u₀, hu₀P, hu₀1, hu₀0⟩ := h𝒜emax (ZFSet.pair b₂ w₂) hr₁P
    have hr₀B : r₀ ∈ B_q := by
      rcases (ZFSet.mem_sep.mp (h𝒜eE hr₀e)).2 with hB | hnoB
      · exact hB
      · exact (hnoB u₀ hu₀P hu₀0 (ZFSet.mem_sep.mpr ⟨hu₀P,
          (hu₀1.trans hr₁_q),
          (hd0f_r₁.mono ((normPoset_le hu₀P hr₁P).mpr hu₀1))⟩)).elim
    have hu₀_emb : P_nk.Le u₀ (apply emb.fn (ZFSet.pair a_m u_m)) := hu₀1.trans hr₁_emb
    exact hno r₀ (ZFSet.mem_inter.mpr ⟨hr₀e, hr₀B⟩)
      ⟨u₀, hu₀P, hu₀_emb.trans (emb.mono _ (hGx.subset _ htmG).1 _ (hGx.subset _ htG).1 htm_t),
        hu₀0⟩
  · have hrB := (ZFSet.mem_inter.mp hr𝒜).2
    have hrP := ZFSet.sep_subset hrB
    have hrN := h𝒜esubN (ZFSet.mem_inter.mp hr𝒜).1
    have hspec := (ZFSet.mem_sep.mp hrB).2
    refine ⟨node₀, hnb₀, hnode₀N, r, hrP, hrN, hspec.1,
      forcesMem_of_d0f_mem (H (n + k)) hrP hnode₀M heq_u hspec.2, fun r' hr'G ↦ ?_⟩
    obtain ⟨t', ht'G, ht't, ht'r'⟩ := hGx.directed htG hr'G
    obtain ⟨v, hvP, hvt', hvr⟩ := hgood t' (hGx.subset _ ht'G).1 ht't
    exact ⟨v, hvP, hvt'.trans (emb.mono _ (hGx.subset _ ht'G).1 _ (hGx.subset _ hr'G).1 ht'r'), hvr⟩

set_option linter.longDeclaration false in
/-- Case 1 Souslin-tree (`S`) step preserves `ElemExtAt` with `V₀' = V₀`. -/
theorem elemExtAt_tree_step {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (hδ : δ ∈ s.base.κ)
    (hkind_fn : IsFunction S.kinds) (hkind_dom : δ ⊆ dom S.kinds)
    (hkinds' : S'.kinds = insert (ZFSet.pair δ CoordKind.tree.toZF) (restrict S.kinds δ))
    (hres : ∀ m, restrict (S'.books m) δ = restrict (S.books m) δ)
    {U X : ℕ → ZFSet.{u}}
    (H : ∀ m, CaptureBranch.Table (normPoset (S.iters m).poset) (U m) (X m))
    (hval : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      ∀ e ∈ entries s.middle.carrier true,
        val (normFilter (S.iters (n + (k + 1))).poset G) (apply (X (n + (k + 1))) e) =
        val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (apply (X n) e))
    (horder_eq : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      val (normFilter (S.iters (n + (k + 1))).poset G) (U (n + (k + 1))) =
      val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (U n))
    (htest_iff : ∀ m, ∀ a ∈ (extraZeroLift s c m).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books m) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters m).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters m).poset).P
            (normPoset (S.iters m).poset).le (X m) true)
    (hccc : ∀ m, HasCCC s.middle.carrier (S.iters m).poset)
    (hccc' : ∀ m, HasCCC s.middle.carrier (S'.iters m).poset)
    (hUN : ∀ m, U m ∈ gm.middleSubmodel) (hXN : ∀ m, X m ∈ gm.middleSubmodel)
    (hiterP'N : ∀ m, (S'.iters m).poset.P ∈ gm.middleSubmodel)
    (hiterLe'N : ∀ m, (S'.iters m).poset.le ∈ gm.middleSubmodel)
    (hembN : ∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel)
    (hpair_emb_N : ∀ n k, ∀ p ∈ (S'.iters n).poset.P, p ∈ gm.middleSubmodel →
      apply (S'.emb n k).fn p ∈ gm.middleSubmodel)
    {G₀' : Set ZFSet.{u}} (hG₀' : IsGeneric (S'.iters 0).poset G₀')
    {V₀ : ZFSet.{u}}
    (hEE : ∀ hG₀ : IsGeneric (S.iters 0).poset { p | p ∈ (S.iters 0).poset.P ∧ p ∈ G₀' },
      ElemExtAt S gm { p | p ∈ (S.iters 0).poset.P ∧ p ∈ G₀' } hG₀ V₀) :
    ElemExtAt S' gm G₀' hG₀' V₀ := by
  let G₀ : Set ZFSet.{u} := { p | p ∈ (S.iters 0).poset.P ∧ p ∈ G₀' }
  obtain ⟨hG₀, hK, hExt_W, hfix⟩ := pair_tree_extension hδ hres H htest_iff 0 hG₀'
  let hGn := normFilter_generic hG₀
  let Ω := aleph1In s.middle.carrier
  let π := apply (val (normFilter (S.iters 0).poset G₀) (U 0)) Ω
  let K : Set ZFSet.{u} :=
    { R | R ∈ ((H 0).tree.poset hGn).P ∧
      ∃ a u, ZFSet.pair a u ∈ G₀' ∧ δ ∈ dom u ∧
        val (normFilter (S.iters 0).poset G₀) (apply (X 0) (apply u δ)) ⊆ R }
  let b_K := treeBranchNodes Ω π K
  let N := gm.middleSubmodel
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have h1θ_g : aleph1In s.ground.carrier ∈ θ := by
    have hfix0 := fixed_closed (chain_prep aleph2In_mem) s.generic
    rw [← hfix0.aleph1]; exact h1θ
  have hδN : δ ∈ N := gm.M₀_subset_middleSubmodel h1θ_g mp.delta_mem
  have hδM : δ ∈ s.middle.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hδN)).1
  have hsub_W0 : (s.middle.extend (S.iters 0).poset hG₀).carrier ⊆
      (s.middle.extend (S'.iters 0).poset hG₀').carrier := by
    rw [hExt_W, ← genericExtension_normFilter_eq hG₀]
    exact subset_genericExtension _ hK.one_mem
  have hsub_M : s.middle.carrier ⊆ (s.middle.extend (S'.iters 0).poset hG₀').carrier :=
    subset_genericExtension _ hG₀'.one_mem
  have hlt_eq : ∀ m, ∀ l ∈ δ, apply (S'.books m) l = apply (S.books m) l := fun m l hl ↦ by
    have hm := pair_apply_mem (S.iters m).fn ((S.iters m).domain hl)
    have h2 : ZFSet.pair l (apply (S.books m) l) ∈ restrict (S'.books m) δ := by
      rw [hres m]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
    exact apply_eq_of_mem (S'.iters m).fn (mem_restrict.mp h2).1
  have hG₀_eq := G₀'_elem_eq_couple mp hδ hres H horder_eq htest_iff hccc hccc'
    hUN hXN hiterP'N hiterLe'N hG₀'
  have hbK_m : ∃ b ∈ (s.middle.extend (S'.iters 0).poset hG₀').carrier,
      ∀ node, node ∈ b_K ↔ node ∈ b := by
    have hπ0 : π ∈ (s.middle.extend (normPoset (S.iters 0).poset) hGn).carrier :=
      apply_mem ⟨U 0, (H 0).tree.mem, (H 0).tree.isName, rfl⟩
        (subset_genericExtension _ hGn.one_mem aleph1In_mem)
    have hK0 := genericSet_mem_genericExtension ((H 0).tree.poset hGn) hK.toIsFilter
    rw [hExt_W]
    exact treeBranchNodes_mem_ext ((H 0).tree.system hGn).levels hK
      (subset_genericExtension _ hK.one_mem (subset_genericExtension _ hGn.one_mem aleph1In_mem))
      (subset_genericExtension _ hK.one_mem hπ0) hK0
  intro n k q hqP hqN x hx hxd hxN hxV G_x' ⟨gx', hgx'W, hgx'⟩ hGx' hGx'base hExt0n' hcomp_q
    E₀ hE₀M hE₀X hE₀c
  let G_x : Set ZFSet.{u} := { p | p ∈ (S.iters n).poset.P ∧ p ∈ G_x' }
  obtain ⟨hGx, hExt0n, hGx'_eq⟩ := elem_generic_eq_couple_of_extends mp hδ hkind_fn hkind_dom
    hkinds' hres H hval horder_eq htest_iff hccc hccc' hUN hXN hiterP'N hiterLe'N hG₀' hGx' hExt0n'
  -- Recover `G_x ∈ s.middle[G₀]` via `FixedCounts.old`.
  have hGx_m : ∃ g ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
      ∀ p, p ∈ G_x ↔ p ∈ g := by
    have hsub_M0 : s.middle.carrier ⊆ (s.middle.extend (S.iters 0).poset hG₀).carrier :=
      subset_genericExtension _ hG₀.one_mem
    let g_raw := ZFSet.sep (fun p ↦ p ∈ gx') (S.iters n).poset.P
    have hg_raw_m : g_raw ∈ (s.middle.extend (S'.iters 0).poset hG₀').carrier :=
      sep_mem_of_definable (by zfdef) (hsub_M (S.iters n).poset.P_mem)
    have hsub_FN : g_raw ⊆ (S.iters n).poset.P ∩ N := fun p hp ↦
      let ⟨hpP, hpg⟩ := ZFSet.mem_sep.mp hp
      ZFSet.mem_inter.mpr ⟨hpP, (hGx'.subset p ((hgx' p).mpr hpg)).2⟩
    have hFN_M : (S.iters n).poset.P ∩ N ∈ s.middle.carrier := by
      have heq : (S.iters n).poset.P ∩ N = ZFSet.sep (fun p ↦ p ∈ N) (S.iters n).poset.P :=
        ZFSet.ext fun _ ↦ by simp [ZFSet.mem_inter, and_comm]
      have _ := mp.elem.1
      rw [heq]; exact sep_mem_of_definable (by zfdef) (S.iters n).poset.P_mem
    have hFN_cnt : IsCountableIn (s.middle.extend (S'.iters 0).poset hG₀').carrier
        ((S.iters n).poset.P ∩ N) := by
      have hsub_cnt : ∀ {A B : ZFSet.{u}}, A ∈ s.middle.carrier →
          A ⊆ B → IsCountableIn s.middle.carrier B → IsCountableIn s.middle.carrier A := by
        intro A B hA hAB ⟨inj, hinjM, hinj⟩
        have _ : ZFSet.omega.{u} ∈ s.middle.carrier := omega_mem
        exact isCountableIn_of_hasInjectionIn hA omega_mem
          ⟨ZFSet.sep (fun z ↦ ∃ a ∈ A, ∃ m ∈ ZFSet.omega.{u}, z = ZFSet.pair a m) inj,
            sep_mem_of_definable (by zfdef) hinjM,
            ⟨⟨fun z hz ↦ by
                obtain ⟨_, a, ha, m, hm, rfl⟩ := ZFSet.mem_sep.mp hz
                exact ZFSet.pair_mem_prod.mpr ⟨ha, hm⟩,
              fun a ha ↦ by
                obtain ⟨m, hm, hu⟩ := hinj.1.2 a (hAB ha)
                exact ⟨m, ZFSet.mem_sep.mpr ⟨hm, a, ha, m,
                  (ZFSet.pair_mem_prod.mp (hinj.1.1 hm)).2, rfl⟩,
                  fun m' hm' ↦ hu m' (ZFSet.sep_subset hm')⟩⟩,
             fun a₁ ha₁ a₂ ha₂ m hm h1 h2 ↦
               hinj.2 a₁ (hAB ha₁) a₂ (hAB ha₂) m hm (ZFSet.sep_subset h1) (ZFSet.sep_subset h2)⟩⟩
          isCountableIn_omega
      obtain ⟨inj, hinjM, hinj⟩ := hsub_cnt hFN_M (fun _ h ↦ (ZFSet.mem_inter.mp h).2) mp.elem.2.1
      exact ⟨inj, hsub_M hinjM, hinj⟩
    have hg_W0 := hfix.old _ (hsub_M0 hFN_M) g_raw hg_raw_m hsub_FN (by
      obtain ⟨inj, hinjM, hinj⟩ := hFN_cnt
      have _ : ZFSet.omega.{u} ∈ (s.middle.extend (S'.iters 0).poset hG₀').carrier := omega_mem
      exact isCountableIn_of_hasInjectionIn hg_raw_m omega_mem
        ⟨ZFSet.sep (fun z ↦ ∃ a ∈ g_raw, ∃ m ∈ ZFSet.omega.{u}, z = ZFSet.pair a m) inj,
          sep_mem_of_definable (by zfdef) hinjM,
          ⟨⟨fun z hz ↦ by
              obtain ⟨_, a, ha, m, hm, rfl⟩ := ZFSet.mem_sep.mp hz
              exact ZFSet.pair_mem_prod.mpr ⟨ha, hm⟩,
            fun a ha ↦ by
              obtain ⟨m, hm, hu⟩ := hinj.1.2 a (hsub_FN ha)
              exact ⟨m, ZFSet.mem_sep.mpr ⟨hm, a, ha, m,
                (ZFSet.pair_mem_prod.mp (hinj.1.1 hm)).2, rfl⟩,
                fun m' hm' ↦ hu m' (ZFSet.sep_subset hm')⟩⟩,
           fun a₁ ha₁ a₂ ha₂ m hm h1 h2 ↦
             hinj.2 a₁ (hsub_FN ha₁) a₂ (hsub_FN ha₂) m hm
               (ZFSet.sep_subset h1) (ZFSet.sep_subset h2)⟩⟩
        isCountableIn_omega)
    exact ⟨g_raw, hg_W0, fun p ↦ ⟨fun ⟨h1, h2⟩ ↦ ZFSet.mem_sep.mpr ⟨h1, (hgx' p).mp h2⟩,
      fun h ↦ let ⟨h1, h2⟩ := ZFSet.mem_sep.mp h; ⟨h1, (hgx' p).mpr h2⟩⟩⟩
  have hGx_base : MatchesBase S n N x G_x := fun a ha haN ↦ by
    have h0N := empty_mem_elem mp
    have hpN := elemSubmodel_pair_mem hθM hθReg hωθ hEl haN h0N
    have hpP : ZFSet.pair a ∅ ∈ (S.iters n).poset.P :=
      ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (s.base.empty_valid _)⟩
    exact ⟨fun h ↦ (hGx'base a ha haN).mp h.2, fun hon ↦ ⟨hpP, (hGx'base a ha haN).mpr hon⟩⟩
  obtain ⟨a_q, ha_q, u_q, hu_q, rfl⟩ := ZFSet.mem_prod.mp hqP
  have ⟨haqN, huqN⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hqN
  have hqresP : ZFSet.pair a_q (restrict u_q δ) ∈ (S.iters (n + k)).poset.P :=
    ZFSet.pair_mem_prod.mpr ⟨ha_q, mem_pool.mpr ((mem_pool.mp hu_q).cut (S.iters (n + k)).mem)⟩
  have hqresN : ZFSet.pair a_q (restrict u_q δ) ∈ N :=
    elemSubmodel_pair_mem hθM hθReg hωθ hEl haqN
      (elemSubmodel_restrict_mem_h hθM hθReg hEl huqN hδN)
  have hmk_out : ∀ {r_t : ZFSet.{u}} (hr_tP : r_t ∈ (S.iters (n + k)).poset.P)
      (hr_tN : r_t ∈ N) (hr_tle : (S.iters (n + k)).poset.Le r_t (ZFSet.pair a_q (restrict u_q δ)))
      (hr_tcompat : ∀ r' ∈ G_x, (S.iters (n + k)).poset.Compat (apply (S.emb n k).fn r') r_t)
      (hnode_hit : δ ∈ dom u_q → ∃ node₀ ∈ b_K, node₀ ∈ N ∧
        ForcesMem (normPoset (S.iters (n + k)).poset)
          (normElem (S.iters (n + k)).poset.one r_t)
          (check (normPoset (S.iters (n + k)).poset).one node₀)
          (apply (X (n + k)) (apply u_q δ))),
      ∃ y ∈ tuples s.middle.carrier c.X (zfNat k), Distinct (zfNat k) y ∧
        CaptureVertices.Avoids (zfNat k) y E₀ ∧
        CaptureVertices.Avoids (zfNat k) y N ∧
        CaptureVertices.Avoids (zfNat k) y V₀ ∧
        (∀ i ∈ zfNat n, ∀ j ∈ zfNat k, apply x i ≠ apply y j) ∧
        ∃ G_xy' : Set ZFSet.{u},
          (∃ g ∈ (s.middle.extend (S'.iters 0).poset hG₀').carrier, ∀ p, p ∈ G_xy' ↔ p ∈ g) ∧
          IsElemGeneric (S'.iters (n + k)).poset N G_xy' ∧
          MatchesBase S' (n + k) N (concatTuple n k x y) G_xy' ∧
          ExtendsElem S' 0 (n + k) N G₀' G_xy' ∧
          ZFSet.pair a_q u_q ∈ G_xy' ∧
          ExtendsElem S' n k N G_x' G_xy' := by
    intro r_t hr_tP hr_tN hr_tle hr_tcompat hnode_hit
    obtain ⟨y, hy, hyd, hyE, hyN, hyV, hdisj, G_xy, ⟨gxy, hgxyW, hgxy⟩, hGxy, hGxy_base,
      hGxy_0, hrt_in, hGxy_n⟩ :=
      hEE hG₀ n k r_t hr_tP hr_tN x hx hxd hxN hxV G_x hGx_m hGx hGx_base hExt0n hr_tcompat
        E₀ hE₀M hE₀X hE₀c
    let G_xy' := coupleTreeFilter S S' X (n + k) N G_xy b_K
    refine ⟨y, hy, hyd, hyE, hyN, hyV, hdisj, G_xy', ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact coupleTreeFilter_mem_ext S S' X (n + k)
        (hsub_M (S'.iters (n + k)).poset.P_mem) (hsub_M mp.elem.1)
        (hsub_M (extraZeroLift s c (n + k)).P_mem)
        (hsub_M (s.base.pool_mem (insert_mem hδM hδM)))
        (hsub_M hδM) (hsub_M ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 (hXN (n + k)))).1)
        (hsub_M (S.iters (n + k)).poset.P_mem) (hsub_M (S.iters (n + k)).poset.le_mem)
        (hsub_M (S.iters (n + k)).poset.one_mem)
        (hsub_M (normPoset (S.iters (n + k)).poset).P_mem)
        (hsub_M (normPoset (S.iters (n + k)).poset).le_mem)
        ⟨gxy, hsub_W0 hgxyW, hgxy⟩ hbK_m
    · exact coupleTreeFilter_isElemGeneric mp hδ hres H horder_eq htest_iff hccc'
        hUN hXN hiterP'N hiterLe'N hG₀ hK hGxy hGxy_0
    · intro a ha haN
      have h0N := empty_mem_elem mp
      have hpN := elemSubmodel_pair_mem hθM hθReg hωθ hEl haN h0N
      have hpP : ZFSet.pair a ∅ ∈ (S'.iters (n + k)).poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (s.base.empty_valid _)⟩
      have hre : restrict (∅ : ZFSet.{u}) δ = ∅ := ZFSet.ext fun z ↦ by simp [mem_restrict]
      constructor
      · rintro ⟨_, _, a₁, u₁, he, hgin, _⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; rw [hre] at hgin
        exact (hGxy_base a ha haN).mp hgin
      · intro hon
        exact ⟨hpP, hpN, a, ∅, rfl, by rw [hre]; exact (hGxy_base a ha haN).mpr hon,
          fun hd ↦ by obtain ⟨z, hz⟩ := mem_dom.mp hd; exact (ZFSet.notMem_empty _ hz).elim⟩
    · have h0N := elem_generic_inter hθM hθReg h1θ hEl (hccc 0)
        (mp.iterP_mem 0) (mp.iterLe_mem 0) (iter_one_mem_elem mp 0) hG₀
      have hExt' := coupleTreeFilter_extendsElem (b_K := b_K) mp hkind_fn hkind_dom hkinds' hres H
        hval htest_iff hXN h0N (by simpa only [Nat.zero_add] using hGxy)
        (fun p hp hpN ↦ by
          simpa only [Set.mem_ofPred_eq, hpN, and_true, Nat.zero_add] using hGxy_0 p hp hpN)
        (by simpa only [Nat.zero_add] using hpair_emb_N 0 (n + k))
      intro p hpP hpN
      have hpG : p ∈ G₀' ↔ p ∈ coupleTreeFilter S S' X 0 N { r | r ∈ G₀ ∧ r ∈ N } b_K := by
        have : p ∈ G₀' ↔ p ∈ { r | r ∈ G₀' ∧ r ∈ N } := ⟨fun h ↦ ⟨h, hpN⟩, fun h ↦ h.1⟩
        rw [this, hG₀_eq]
      rw [hpG]; simpa only [Nat.zero_add] using hExt' p hpP hpN
    · refine ⟨hqP, hqN, a_q, u_q, rfl, hGxy.upward hrt_in hqresP hqresN hr_tle, fun hδq ↦ ?_⟩
      obtain ⟨node₀, hnb₀, hnN, hfm⟩ := hnode_hit hδq
      exact ⟨node₀, hnb₀, hnN, r_t, hrt_in, hfm⟩
    · rw [hGx'_eq]
      exact coupleTreeFilter_extendsElem (b_K := b_K) mp hkind_fn hkind_dom hkinds' hres H hval
        htest_iff hXN hGx hGxy hGxy_n (hpair_emb_N n k)
  by_cases hδq : δ ∈ dom u_q
  · obtain ⟨node₀, hnb₀, hnN, r_t, hr_tP, hr_tN, hr_tle, hfm, hr_tcompat⟩ :=
      elem_Bq_hit mp hδ hkind_fn hkind_dom hkinds' hres H hval horder_eq htest_iff hccc
        hUN hXN hG₀ hK (hembN n k) hGx hExt0n hqP hqN hδq (hGx'_eq ▸ hcomp_q)
    exact hmk_out hr_tP hr_tN hr_tle hr_tcompat fun _ ↦ ⟨node₀, hnb₀, hnN, hfm⟩
  · refine hmk_out hqresP hqresN ((S.iters (n + k)).poset.le_refl _ hqresP) ?_
      fun h ↦ (hδq h).elim
    intro r' hr'G
    obtain ⟨cw, hcwP, hcw_r, hcw_q⟩ := hcomp_q r'
      (by rw [hGx'_eq]; obtain ⟨ar, har, ur, hur, rfl⟩ := ZFSet.mem_prod.mp (hGx.subset r' hr'G).1
          refine ⟨ZFSet.pair_mem_prod.mpr ⟨har,
            mem_pool.mpr ((mem_pool.mp hur).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h)⟩,
            (hGx.subset _ hr'G).2, ar, ur, rfl, ?_,
            fun h ↦ (ZFSet.mem_irrefl δ ((mem_pool.mp hur).bound h)).elim⟩
          have hru : restrict ur δ = ur := ZFSet.ext fun z ↦
            ⟨fun h ↦ (mem_restrict.mp h).1, fun h ↦ by
              obtain ⟨l, y, rfl⟩ := (mem_pool.mp hur).fn.1 z h
              exact pair_mem_restrict.mpr ⟨h, (mem_pool.mp hur).bound (mem_dom.mpr ⟨y, h⟩)⟩⟩
          rw [hru]; exact hr'G)
    obtain ⟨b, hb, w, hw, rfl⟩ := ZFSet.mem_prod.mp hcwP
    have hwr : restrict w δ ∈ s.base.pool δ :=
      mem_pool.mpr ((mem_pool.mp hw).cut (S.iters (n + k)).mem)
    obtain ⟨ar, har, ur, hur, rfl⟩ := ZFSet.mem_prod.mp (hGx.subset r' hr'G).1
    have hru : restrict ur δ = ur := ZFSet.ext fun z ↦
      ⟨fun h ↦ (mem_restrict.mp h).1, fun h ↦ by
        obtain ⟨l, y, rfl⟩ := (mem_pool.mp hur).fn.1 z h
        exact pair_mem_restrict.mpr ⟨h, (mem_pool.mp hur).bound (mem_dom.mpr ⟨y, h⟩)⟩⟩
    obtain ⟨a', u', hpe1, hpe2, _⟩ := tree_emb_pair_eq hkind_fn hkind_dom hkinds' n k har
      (mem_pool.mpr ((mem_pool.mp hur).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h))
    rw [hru] at hpe2
    have hle_res_of : ∀ z ∈ (S.iters (n + k)).poset.P,
        (S'.iters (n + k)).poset.Le (ZFSet.pair b w) z →
        (S.iters (n + k)).poset.Le (ZFSet.pair b (restrict w δ)) z := fun z hzP hle' ↦ by
      obtain ⟨az, haz, uz, huz, rfl⟩ := ZFSet.mem_prod.mp hzP
      have h1 := (S'.iters (n + k)).le_iff.mp hle'
      exact (S.iters (n + k)).le_iff.mpr ⟨hb, hwr, haz, huz, h1.2.2.2.2.1,
        fun l hl ↦ by
          have hld := (mem_pool.mp huz).bound hl
          obtain ⟨y, hy⟩ := mem_dom.mp (h1.2.2.2.2.2.1 hl)
          exact mem_dom.mpr ⟨y, pair_mem_restrict.mpr ⟨hy, hld⟩⟩,
        fun l hl ↦ by
          have hld := (mem_pool.mp huz).bound hl
          have hrl : restrict (restrict w δ) l = restrict w l := by
            ext zz; simp only [mem_restrict]
            exact ⟨fun ⟨⟨h1, _⟩, j, hj, y, he⟩ ↦ ⟨h1, j, hj, y, he⟩,
              fun ⟨h1, j, hj, y, he⟩ ↦
                ⟨⟨h1, j, (S.iters (n + k)).ord.isTransitive l hld hj, y, he⟩, j, hj, y, he⟩⟩
          have hwl := apply_eq_of_mem (mem_pool.mp hwr).fn
            (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp hw).fn
              (h1.2.2.2.2.2.1 hl), hld⟩)
          rw [hrl, hwl]; simpa only [PairTest, hlt_eq (n + k) l hld] using
            h1.2.2.2.2.2.2 l hl⟩
    have hbw_r : (S.iters (n + k)).poset.Le (ZFSet.pair b (restrict w δ))
        (apply (S.emb n k).fn (ZFSet.pair ar ur)) := by
      have hembP := apply_mem_codomain (S.emb n k).isFunc (hGx.subset _ hr'G).1
      rw [hpe2] at hembP ⊢
      obtain ⟨hac', huc'⟩ := ZFSet.pair_mem_prod.mp hembP
      have h1 := (S'.iters (n + k)).le_iff.mp (hpe1 ▸ hcw_r)
      exact (S.iters (n + k)).le_iff.mpr ⟨hb, hwr, hac', huc', h1.2.2.2.2.1,
        fun l hl ↦ by
          have hld := (mem_pool.mp huc').bound hl
          have hlu : l ∈ dom u' := by
            obtain ⟨z, hz⟩ := mem_dom.mp hl; exact mem_dom.mpr ⟨z, (mem_restrict.mp hz).1⟩
          obtain ⟨y, hy⟩ := mem_dom.mp (h1.2.2.2.2.2.1 hlu)
          exact mem_dom.mpr ⟨y, pair_mem_restrict.mpr ⟨hy, hld⟩⟩,
        fun l hl ↦ by
          have hld := (mem_pool.mp huc').bound hl
          have hlu : l ∈ dom u' := by
            obtain ⟨z, hz⟩ := mem_dom.mp hl; exact mem_dom.mpr ⟨z, (mem_restrict.mp hz).1⟩
          have hrl : restrict (restrict w δ) l = restrict w l := by
            ext zz; simp only [mem_restrict]
            exact ⟨fun ⟨⟨h1, _⟩, j, hj, y, he⟩ ↦ ⟨h1, j, hj, y, he⟩,
              fun ⟨h1, j, hj, y, he⟩ ↦
                ⟨⟨h1, j, (S.iters (n + k)).ord.isTransitive l hld hj, y, he⟩, j, hj, y, he⟩⟩
          have hwl := apply_eq_of_mem (mem_pool.mp hwr).fn
            (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp hw).fn
              (h1.2.2.2.2.2.1 hlu), hld⟩)
          have huc_l := apply_eq_of_mem (mem_pool.mp huc').fn
            (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp h1.2.2.2.1).fn hlu, hld⟩)
          rw [hrl, hwl, huc_l]; simpa only [PairTest, hlt_eq (n + k) l hld] using
            h1.2.2.2.2.2.2 l hlu⟩
    have hbw_q : (S.iters (n + k)).poset.Le (ZFSet.pair b (restrict w δ))
        (ZFSet.pair a_q (restrict u_q δ)) := by
      have h1 := (S'.iters (n + k)).le_iff.mp hcw_q
      exact (S.iters (n + k)).le_iff.mpr ⟨hb, hwr, ha_q,
        mem_pool.mpr ((mem_pool.mp hu_q).cut (S.iters (n + k)).mem), h1.2.2.2.2.1,
        fun l hl ↦ by
          have hld := ((mem_pool.mp hu_q).cut (S.iters (n + k)).mem).bound hl
          have hlu : l ∈ dom u_q := by
            obtain ⟨z, hz⟩ := mem_dom.mp hl; exact mem_dom.mpr ⟨z, (mem_restrict.mp hz).1⟩
          obtain ⟨y, hy⟩ := mem_dom.mp (h1.2.2.2.2.2.1 hlu)
          exact mem_dom.mpr ⟨y, pair_mem_restrict.mpr ⟨hy, hld⟩⟩,
        fun l hl ↦ by
          have hld := ((mem_pool.mp hu_q).cut (S.iters (n + k)).mem).bound hl
          have hlu : l ∈ dom u_q := by
            obtain ⟨z, hz⟩ := mem_dom.mp hl; exact mem_dom.mpr ⟨z, (mem_restrict.mp hz).1⟩
          have hrl : restrict (restrict w δ) l = restrict w l := by
            ext zz; simp only [mem_restrict]
            exact ⟨fun ⟨⟨h1, _⟩, j, hj, y, he⟩ ↦ ⟨h1, j, hj, y, he⟩,
              fun ⟨h1, j, hj, y, he⟩ ↦
                ⟨⟨h1, j, (S.iters (n + k)).ord.isTransitive l hld hj, y, he⟩, j, hj, y, he⟩⟩
          have hwl := apply_eq_of_mem (mem_pool.mp hwr).fn
            (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp hw).fn
              (h1.2.2.2.2.2.1 hlu), hld⟩)
          have hul := apply_eq_of_mem (mem_pool.mp (mem_pool.mpr ((mem_pool.mp hu_q).cut
            (S.iters (n + k)).mem))).fn
            (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp hu_q).fn hlu, hld⟩)
          rw [hrl, hwl, hul]; simpa only [PairTest, hlt_eq (n + k) l hld] using
            h1.2.2.2.2.2.2 l hlu⟩
    exact ⟨ZFSet.pair b (restrict w δ), ZFSet.pair_mem_prod.mpr ⟨hb, hwr⟩, hbw_r, hbw_q⟩

end TopologyByExample.Forcing.CaptureWideModels
