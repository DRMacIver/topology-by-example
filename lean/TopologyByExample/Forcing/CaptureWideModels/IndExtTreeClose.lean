/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeMain
public import TopologyByExample.Forcing.CaptureWideModels.RemapSuccSteps

/-!
# `coupleTreeFilter_extendsElem`, `indGenAt_tree_step`, and `elemExtAt_tree_step`

Completes Statements 2 & 3 (`IndGenAt`, `ElemExtAt`, `HasIndExt`) for a
Case 1 Souslin-tree (`S`) successor step `δ → insert δ δ` of
`RemapStageData.push_tree_remap`, preserving the forbidden vertex set
`V₀' = V₀`:

1. `elem_decide_node_in_region`: for any `node ∈ N` and `e ∈ entries ∩ N`,
   any `N`-generic `G_n` contains a condition forcing either `node ∈ R_e` or
   `node ∉ R_e`.
2. `coupleTreeFilter_extendsElem`: preserves `ExtendsElem` across `S'.emb n k`.
3. `G₀'_elem_eq_couple`: identifies `G₀' ∩ N` with
   `coupleTreeFilter S S' X 0 N (G₀ ∩ N) b_K`.
4. `indGenAt_tree_step`, `elemExtAt_tree_step`, `hasIndExt_tree_step`:
   full Statement 2 & 3 preservation with `V₀' = V₀`.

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

/-! ### 1. Deciding `node ∈ R_e` inside `N` and `coupleTreeFilter_extendsElem` -/

set_option linter.longDeclaration false in
/-- Every `N`-generic `G_n` on `(S.iters n).poset` decides `node ∈ R_e`
for any `node ∈ N` and `e ∈ entries s.middle.carrier true ∩ N`. -/
theorem elem_decide_node_in_region {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    {U X : ℕ → ZFSet.{u}} {n : ℕ}
    (H : CaptureBranch.Table (normPoset (S.iters n).poset) (U n) (X n))
    (hXN : X n ∈ gm.middleSubmodel)
    {G_n : Set ZFSet.{u}} (hGn : IsElemGeneric (S.iters n).poset gm.middleSubmodel G_n)
    {node e : ZFSet.{u}} (hnodeM : node ∈ s.middle.carrier) (hnodeN : node ∈ gm.middleSubmodel)
    (he : e ∈ entries s.middle.carrier true) (heN : e ∈ gm.middleSubmodel) :
    ∃ r ∈ G_n,
      (D0F.mem 0 1).Forces (normPoset (S.iters n).poset)
        (normElem (S.iters n).poset.one r)
        (envCons (check (normPoset (S.iters n).poset).one node) (fun _ ↦ apply (X n) e)) ∨
      (D0F.mem 0 1).not.Forces (normPoset (S.iters n).poset)
        (normElem (S.iters n).poset.one r)
        (envCons (check (normPoset (S.iters n).poset).one node) (fun _ ↦ apply (X n) e)) := by
  let P := (S.iters n).poset
  let PN := normPoset P
  let N := gm.middleSubmodel
  let Hr := heredCardLtIn s.middle.carrier θ
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hT : IsTransitiveClass { z | z ∈ Hr } := fun _ _ hu hv ↦ hHTrans _ hu hv
  have hEl := mp.elem.2.2
  have hPN := mp.iterP_mem n
  have h1PN := iter_one_mem_elem mp n
  have h0N := empty_mem_elem mp
  have hQPN := normPoset_P_mem_N hθM hθReg hωθ hEl P hPN h1PN
  have hQLN := normPoset_le_mem_N hθM hθReg hωθ hEl P hPN (mp.iterLe_mem n) h1PN
  have hcknN := check_mem_N hθM hθReg hωθ hEl h0N hnodeN
  have hRN := elemSubmodel_apply_mem_h hθM hθReg hEl hXN heN
  have h1eq : PN.one = ∅ := normPoset_one P
  let ρ := envCons (check PN.one node) (fun _ ↦ apply (X n) e)
  have hρM : ∀ i, ρ i ∈ s.middle.carrier := fun i ↦ by
    cases i
    · exact check_mem PN.one_mem hnodeM
    · exact apply_mem H.mem (TransitiveModel.trans (entries_mem true) he)
  have hρN : ∀ i, IsName PN.P (ρ i) := fun i ↦ by
    cases i
    · exact isName_check PN.one_mem_P node
    · exact (H.name he).isName
  let D := ZFSet.sep (fun r ↦ (D0F.mem 0 1).Forces PN (normElem P.one r) ρ ∨
    (D0F.mem 0 1).not.Forces PN (normElem P.one r) ρ) P.P
  have hDM : D ∈ s.middle.carrier := by
    have hne := definable2_normElem_tg P.one P.one_mem
    have hf1 := D0F.definable_forces PN PN.P_mem PN.le_mem PN.one_mem (D0F.mem 0 1)
    have hf2 := D0F.definable_forces PN PN.P_mem PN.le_mem PN.one_mem (D0F.mem 0 1).not
    have hcore : DefinablePred s.middle.carrier fun env ↦
        (D0F.mem 0 1).Forces PN (normElem P.one (env 0)) (fun i ↦ env (i + 1)) ∨
        (D0F.mem 0 1).not.Forces PN (normElem P.one (env 0)) (fun i ↦ env (i + 1)) :=
      (DefinablePred.ex ((hne.reindex fun | 0 => 0 | 1 => 1 | m => m).and
        ((hf1.reindex fun | 0 => 0 | j + 1 => j + 2).or
         (hf2.reindex fun | 0 => 0 | j + 1 => j + 2)))).of_iff fun env henv ↦ by
        constructor
        · rintro ⟨x, _, hx, hf⟩; exact hx ▸ hf
        · intro hf
          have hxm : normElem P.one (env 0) ∈ s.middle.carrier := by
            unfold normElem; split_ifs
            · exact empty_mem _
            · exact singleton_mem (henv 0)
          exact ⟨normElem P.one (env 0), hxm, rfl, hf⟩
    exact sep_mem_of_definable (definable1_of_pred_params hcore hρM) P.P_mem
  have hDN : D ∈ N := by
    obtain ⟨φ₁, hφ₁⟩ := exists_formula_d0f_forces_H (M := s.middle.carrier) (D0F.mem 0 1)
    obtain ⟨φ₂, hφ₂⟩ := exists_formula_d0f_forces_H (M := s.middle.carrier) (D0F.mem 0 1).not
    have hPF1 : PureFormula (fun T σ ↦ Realize T φ₁ σ) := ⟨φ₁, fun _ _ _ _ ↦ Iff.rfl⟩
    have hPF2 : PureFormula (fun T σ ↦ Realize T φ₂ σ) := ⟨φ₂, fun _ _ _ _ ↦ Iff.rfl⟩
    let hPF_d := PureFormula.ex
      ((pfNormElemTG.reindex fun | 0 => 0 | 1 => 4 | 2 => 1 | _ => 5).and
      ((hPF1.reindex fun | 0 => 2 | 1 => 3 | 2 => 0 | 3 => 6 | _ => 7).or
       (hPF2.reindex fun | 0 => 2 | 1 => 3 | 2 => 0 | 3 => 6 | _ => 7)))
    obtain ⟨φD, hφD⟩ := hPF_d
    let pvec : ℕ → ZFSet.{u} := fun i ↦ match i with
      | 0 => PN.P | 1 => PN.le | 2 => ∅ | 3 => P.one | 4 => check ∅ node | _ => apply (X n) e
    have hpvN : ∀ i, pvec i ∈ N := fun i ↦ by
      rcases i with _ | _ | _ | _ | _ | _ <;> assumption
    have hDH : D ∈ Hr :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hDM (hEl.1 hPN) ZFSet.sep_subset
    refine elemSubmodel_sep_mem hEl hHTrans (φ := φD) (ρ := pvec) hpvN hPN hDH
      ZFSet.sep_subset fun r hrP ↦ ?_
    have hrH := hHTrans _ (hEl.1 hPN) hrP
    have hnrH := normElem_mem_Hr_tg hθM hθReg hωθ P (hEl.1 hPN) hrP
    rw [ZFSet.mem_sep, hφD { z | z ∈ Hr } hT (envCons r pvec)
      (fun i ↦ by cases i with | zero => exact hrH | succ j => exact hEl.1 (hpvN j))]
    simp only [pvec]
    have hre_ne : ∀ x, envCons x (envCons r pvec) ∘ (fun | 0 => 0 | 1 => 4 | 2 => 1 | _ => 5) =
        envCons x (envCons ∅ (envCons r (fun _ ↦ P.one))) :=
      fun _ ↦ by funext i; rcases i with _ | _ | _ | _ <;> rfl
    have hre_F : ∀ x, envCons x (envCons r pvec) ∘
        (fun | 0 => 2 | 1 => 3 | 2 => 0 | 3 => 6 | _ => 7) =
        envCons PN.P (envCons PN.le (envCons x (envCons (check ∅ node) (fun _ ↦ apply (X n) e)))) :=
      fun _ ↦ by funext i; rcases i with _ | _ | _ | _ | _ <;> rfl
    constructor
    · rintro ⟨_, hd⟩
      refine ⟨normElem P.one r, hnrH, ?_, ?_⟩
      · rw [hre_ne]; simpa only [envCons_zero, envCons_succ, Set.mem_ofPred_eq] using
          (pfNormElemTG_iff hθM hθReg hnrH hrH).mpr rfl
      · rw [hre_F]
        have hallH : ∀ i, envCons PN.P (envCons PN.le (envCons (normElem P.one r)
            (envCons (check ∅ node) (fun _ ↦ apply (X n) e)))) i ∈ Hr := fun i ↦ by
          rcases i with _ | _ | _ | _ | _ <;>
            first | exact hEl.1 hQPN | exact hEl.1 hQLN | exact hnrH
                  | exact hEl.1 hcknN | exact hEl.1 hRN
        exact hd.imp
          (fun h ↦ (hφ₁ hθM hθReg hωθ PN (hEl.1 hQPN) (hEl.1 hQLN) _ rfl rfl hallH).mpr
            (by simpa only [ρ, h1eq, envCons_zero, envCons_succ] using h))
          (fun h ↦ (hφ₂ hθM hθReg hωθ PN (hEl.1 hQPN) (hEl.1 hQLN) _ rfl rfl hallH).mpr
            (by simpa only [ρ, h1eq, envCons_zero, envCons_succ] using h))
    · rintro ⟨x, hxH, hxeq, hd⟩
      have hxe' : (r = P.one ∧ x = ∅) ∨ (r ≠ P.one ∧ ∀ z ∈ Hr, z ∈ x ↔ z = r) := by
        rw [hre_ne] at hxeq; simpa only [envCons_zero, envCons_succ, Set.mem_ofPred_eq] using hxeq
      have heq := (pfNormElemTG_iff hθM hθReg hxH hrH).mp hxe'
      rw [heq] at hxH hd; rw [hre_F] at hd
      have hallH : ∀ i, envCons PN.P (envCons PN.le (envCons (normElem P.one r)
          (envCons (check ∅ node) (fun _ ↦ apply (X n) e)))) i ∈ Hr := fun i ↦ by
        rcases i with _ | _ | _ | _ | _ <;>
          first | exact hEl.1 hQPN | exact hEl.1 hQLN | exact hxH
                | exact hEl.1 hcknN | exact hEl.1 hRN
      refine ⟨hrP, hd.imp ?_ ?_⟩
      · intro h; simpa only [ρ, h1eq, envCons_zero, envCons_succ] using
          (hφ₁ hθM hθReg hωθ PN (hEl.1 hQPN) (hEl.1 hQLN) _ rfl rfl hallH).mp h
      · intro h; simpa only [ρ, h1eq, envCons_zero, envCons_succ] using
          (hφ₂ hθM hθReg hωθ PN (hEl.1 hQPN) (hEl.1 hQLN) _ rfl rfl hallH).mp h
  have hDD : P.IsDense D := fun q hq ↦ by
    obtain ⟨G, hG, hqG⟩ := exists_generic s.middle P hq
    have hGn' := normFilter_generic hG
    by_cases hev : (D0F.mem 0 1).eval (val (normFilter P G) ∘ ρ)
    · obtain ⟨w, hwG, hwf⟩ := (D0F.truth_lemma hGn' (D0F.mem 0 1) hρM hρN).mp hev
      obtain ⟨z, hzG, hzq, hzw⟩ := hGn'.directed ⟨q, hqG, rfl⟩ hwG
      obtain ⟨r, hrG, rfl⟩ := hzG
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hG.subset hrG, .inl (hwf.mono hzw)⟩,
        (normPoset_le (hG.subset hrG) hq).mp hzq⟩
    · obtain ⟨w, hwG, hwf⟩ := (D0F.truth_lemma hGn' (D0F.mem 0 1).not hρM hρN).mp hev
      obtain ⟨z, hzG, hzq, hzw⟩ := hGn'.directed ⟨q, hqG, rfl⟩ hwG
      obtain ⟨r, hrG, rfl⟩ := hzG
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hG.subset hrG, .inr (hwf.mono hzw)⟩,
        (normPoset_le (hG.subset hrG) hq).mp hzq⟩
  obtain ⟨r, hrG, hrD⟩ := hGn.meets_dense D hDN hDD
  exact ⟨r, hrG, (ZFSet.mem_sep.mp hrD).2⟩

/-- Helper: `D0F.mem 0 1` forcing yields `ForcesMem` for `(check node, apply X e)`. -/
theorem forcesMem_of_d0f_mem {P : ForcingPoset s.middle.carrier} {U X : ZFSet.{u}}
    (H : CaptureBranch.Table (normPoset P) U X)
    {r node e : ZFSet.{u}} (hr : r ∈ P.P) (hnodeM : node ∈ s.middle.carrier)
    (he : e ∈ entries s.middle.carrier true)
    (hf : (D0F.mem 0 1).Forces (normPoset P) (normElem P.one r)
      (envCons (check (normPoset P).one node) (fun _ ↦ apply X e))) :
    ForcesMem (normPoset P) (normElem P.one r) (check (normPoset P).one node) (apply X e) := by
  let PN := normPoset P
  have hnr : normElem P.one r ∈ PN.P := mem_normDom.mpr ⟨r, hr, rfl⟩
  have hρM : ∀ i, envCons (check PN.one node) (fun _ ↦ apply X e) i ∈ s.middle.carrier :=
    fun i ↦ by cases i
               · exact check_mem PN.one_mem hnodeM
               · exact apply_mem H.mem (TransitiveModel.trans (entries_mem true) he)
  have hρN : ∀ i, IsName PN.P (envCons (check PN.one node) (fun _ ↦ apply X e) i) :=
    fun i ↦ by cases i
               · exact isName_check PN.one_mem_P node
               · exact (H.name he).isName
  refine ForcesMem.of_dense hnr fun z hz hzr ↦ ?_
  obtain ⟨t, ht, rfl⟩ := mem_normDom.mp hz
  obtain ⟨G, hG, htG⟩ := exists_generic s.middle P ht
  have hGn := normFilter_generic hG
  have hrG : normElem P.one r ∈ normFilter P G :=
    ⟨r, hG.upward htG hr ((normPoset_le ht hr).mp hzr), rfl⟩
  have hev := (D0F.truth_lemma hGn (D0F.mem 0 1) hρM hρN).mpr ⟨_, hrG, hf⟩
  have hin : node ∈ val (normFilter P G) (apply X e) := by
    have := hev
    simp only [D0F.eval, Function.comp_apply, envCons_zero, envCons_succ] at this
    rwa [val_check (one := PN.one) hGn.one_mem] at this
  have htr := truth_mem hGn (hρM 0) (hρM 1) (hρN 0) (hρN 1)
  simp only [envCons_zero, envCons_succ] at htr
  rw [val_check hGn.one_mem] at htr
  obtain ⟨v, hvG, hvf⟩ := htr.mp hin
  obtain ⟨w, hwG, hwt, hwv⟩ := hGn.directed ⟨t, htG, rfl⟩ hvG
  exact ⟨w, hGn.subset hwG, hwt, hvf.mono hwv⟩

/-- Helper: `S'.emb n k` sends `(a, u)` to `(pad a, remapCondAt ... u)` fixing `δ` verbatim
and commuting with `restrict · δ`! -/
theorem tree_emb_pair_eq {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    (hkind_fn : IsFunction S.kinds) (hkind_dom : δ ⊆ dom S.kinds)
    (hkinds' : S'.kinds = insert (ZFSet.pair δ CoordKind.tree.toZF) (restrict S.kinds δ))
    (n k : ℕ) {a u : ZFSet.{u}}
    (ha : a ∈ (extraZeroLift s c n).P) (hu : u ∈ s.base.pool (insert δ δ)) :
    ∃ a' u',
      apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' ∧
      apply (S.emb n k).fn (ZFSet.pair a (restrict u δ)) = ZFSet.pair a' (restrict u' δ) ∧
      (δ ∈ dom u → δ ∈ dom u' ∧ apply u' δ = apply u δ) := by
  have hur : restrict u δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)
  cases k with
  | zero =>
    refine ⟨a, u, S'.apply_emb_zero n (ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩),
      S.apply_emb_zero n (ZFSet.pair_mem_prod.mpr ⟨ha, hur⟩), fun h ↦ ⟨h, rfl⟩⟩
  | succ m =>
    have hp1 := S'.apply_emb_succ n m (ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩)
    have hp2 := S.apply_emb_succ n m (ZFSet.pair_mem_prod.mpr ⟨ha, hur⟩)
    rw [apply_remapGraph P_tag S'.kinds_mem (n + 1) (S'.iters n) (S'.iters (n + (m + 1)))
      (padRightEmbedLift s c n (m + 1)) ha hu] at hp1
    rw [apply_remapGraph P_tag S.kinds_mem (n + 1) (S.iters n) (S.iters (n + (m + 1)))
      (padRightEmbedLift s c n (m + 1)) ha hur] at hp2
    have htree_fix : ∀ e, remapEntryAt P_tag S'.kinds (n + 1) δ e = e := fun e ↦ by
      rw [hkinds']; exact remapEntryAt_tree P_tag _ (n + 1)
        (RemapStageData.apply_insert_kind_self hkind_fn .tree) e
    have hres_fn : IsFunction (restrict S.kinds δ) :=
      ⟨fun z hz ↦ hkind_fn.1 z (mem_restrict.mp hz).1,
       fun l x y hx hy ↦ hkind_fn.2 l x y (mem_restrict.mp hx).1 (mem_restrict.mp hy).1⟩
    have hlt_fix : ∀ l ∈ δ, ∀ e,
        remapEntryAt P_tag S'.kinds (n + 1) l e = remapEntryAt P_tag S.kinds (n + 1) l e := by
      intro l hl e
      have hkeq : apply S'.kinds l = apply S.kinds l := by
        rw [hkinds']
        have hkfn' : IsFunction
            (insert (ZFSet.pair δ CoordKind.tree.toZF) (restrict S.kinds δ)) :=
          ⟨fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim
              (fun he ↦ ⟨δ, _, he⟩) (fun h ↦ hres_fn.1 z h),
           fun j x y hx hy ↦ by
             rcases ZFSet.mem_insert_iff.mp hx with hx | hx <;>
             rcases ZFSet.mem_insert_iff.mp hy with hy | hy
             · exact (ZFSet.pair_inj.mp hx).2.trans (ZFSet.pair_inj.mp hy).2.symm
             · exact (ZFSet.mem_irrefl δ
                 ((ZFSet.pair_inj.mp hx).1 ▸ (pair_mem_restrict.mp hy).2)).elim
             · exact (ZFSet.mem_irrefl δ
                 ((ZFSet.pair_inj.mp hy).1 ▸ (pair_mem_restrict.mp hx).2)).elim
             · exact hres_fn.2 j x y hx hy⟩
        have hmem : ZFSet.pair l (apply S.kinds l) ∈ restrict S.kinds δ :=
          pair_mem_restrict.mpr ⟨pair_apply_mem hkind_fn (hkind_dom hl), hl⟩
        exact apply_eq_of_mem hkfn' (ZFSet.mem_insert_of_mem _ hmem)
      unfold remapEntryAt; rw [hkeq]
    have hur_fn : IsFunction (restrict u δ) := (mem_pool.mp hur).fn
    have hres_eq : restrict (remapCondAt P_tag S'.kinds (n + 1) u) δ =
        remapCondAt P_tag S.kinds (n + 1) (restrict u δ) := by
      ext z; simp only [mem_restrict, mem_remapCondAt (mem_pool.mp hu).fn, mem_remapCondAt hur_fn]
      constructor
      · rintro ⟨⟨l, e, hle, rfl⟩, j, hj, y, he⟩
        have hld : l ∈ δ := (ZFSet.pair_inj.mp he).1 ▸ hj
        refine ⟨l, e, ⟨hle, l, hld, e, rfl⟩, ?_⟩
        rw [hlt_fix l hld e]
      · rintro ⟨l, e, ⟨hlu, j, hj, y, he⟩, rfl⟩
        have hld : l ∈ δ := (ZFSet.pair_inj.mp he).1 ▸ hj
        exact ⟨⟨l, e, hlu, by rw [hlt_fix l hld e]⟩, l, hld, _, rfl⟩
    refine ⟨apply (padRightEmbedLift s c n (m + 1)).fn a,
      remapCondAt P_tag S'.kinds (n + 1) u, hp1, by rw [hres_eq]; exact hp2, fun hδu ↦ ?_⟩
    have hmem : ZFSet.pair δ (apply u δ) ∈ remapCondAt P_tag S'.kinds (n + 1) u := by
      rw [mem_remapCondAt (mem_pool.mp hu).fn]
      exact ⟨δ, apply u δ, pair_apply_mem (mem_pool.mp hu).fn hδu, by rw [htree_fix]⟩
    have hwf := valid_remapCondAt P_tag S'.kinds_mem (n + 1) (mem_pool.mp hu) (S'.iters n).mem
    exact ⟨mem_dom.mpr ⟨_, hmem⟩, apply_eq_of_mem hwf.fn hmem⟩

set_option linter.longDeclaration false in
/-- `coupleTreeFilter` preserves `ExtendsElem` across `S'.emb n k`. -/
theorem coupleTreeFilter_extendsElem {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (hkind_fn : IsFunction S.kinds) (hkind_dom : δ ⊆ dom S.kinds)
    (hkinds' : S'.kinds = insert (ZFSet.pair δ CoordKind.tree.toZF) (restrict S.kinds δ))
    (hres : ∀ n, restrict (S'.books n) δ = restrict (S.books n) δ)
    {U X : ℕ → ZFSet.{u}}
    (H : ∀ n, CaptureBranch.Table (normPoset (S.iters n).poset) (U n) (X n))
    (hval : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      ∀ e ∈ entries s.middle.carrier true,
        val (normFilter (S.iters (n + (k + 1))).poset G) (apply (X (n + (k + 1))) e) =
        val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (apply (X n) e))
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (X n) true)
    (hXN : ∀ n, X n ∈ gm.middleSubmodel)
    {n k : ℕ} {G_n G_nk b_K : Set ZFSet.{u}}
    (hGn : IsElemGeneric (S.iters n).poset gm.middleSubmodel G_n)
    (hGnk : IsElemGeneric (S.iters (n + k)).poset gm.middleSubmodel G_nk)
    (hExt : ExtendsElem S n k gm.middleSubmodel G_n G_nk)
    (hpair_emb_N : ∀ p ∈ (S'.iters n).poset.P, p ∈ gm.middleSubmodel →
      apply (S'.emb n k).fn p ∈ gm.middleSubmodel) :
    ExtendsElem S' n k gm.middleSubmodel
      (coupleTreeFilter S S' X n gm.middleSubmodel G_n b_K)
      (coupleTreeFilter S S' X (n + k) gm.middleSubmodel G_nk b_K) := by
  let N := gm.middleSubmodel
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have h1θ_g : aleph1In s.ground.carrier ∈ θ := by
    have hfix := fixed_closed (chain_prep aleph2In_mem) s.generic
    rw [← hfix.aleph1]; exact h1θ
  have hδN : δ ∈ N := gm.M₀_subset_middleSubmodel h1θ_g mp.delta_mem
  have hval_all : ∀ G, ∀ _hG : IsGeneric (S.iters (n + k)).poset G,
      ∀ e ∈ entries s.middle.carrier true,
        val (normFilter (S.iters (n + k)).poset G) (apply (X (n + k)) e) =
        val (normFilter (S.iters n).poset ((S.emb n k).preimage G)) (apply (X n) e) := by
    cases k with
    | zero =>
      intro G hG e _
      have hGeq : (S.emb n 0).preimage G = G := Set.ext fun p ↦ ⟨fun h ↦ by
          have := h.2; rw [S.apply_emb_zero n h.1] at this; exact this,
        fun h ↦ ⟨hG.subset h, by rw [S.apply_emb_zero n (hG.subset h)]; exact h⟩⟩
      rw [hGeq]; rfl
    | succ m => exact hval n m
  have hlt_eq : ∀ l ∈ δ, apply (S'.books (n + k)) l = apply (S.books (n + k)) l := fun l hl ↦ by
    have hm := pair_apply_mem (S.iters (n + k)).fn ((S.iters (n + k)).domain hl)
    have h2 : ZFSet.pair l (apply (S.books (n + k)) l) ∈ restrict (S'.books (n + k)) δ := by
      rw [hres (n + k)]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
    exact apply_eq_of_mem (S'.iters (n + k)).fn (mem_restrict.mp h2).1
  intro p hpP hpN
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpP
  obtain ⟨a', u', hpe1, hpe2, hδ_eq⟩ := tree_emb_pair_eq hkind_fn hkind_dom hkinds' n k ha hu
  have hur : restrict u δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)
  have hprP : ZFSet.pair a (restrict u δ) ∈ (S.iters n).poset.P :=
    ZFSet.pair_mem_prod.mpr ⟨ha, hur⟩
  have ⟨haN, huN⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hpN
  have hprN := elemSubmodel_pair_mem hθM hθReg hωθ hEl haN
    (elemSubmodel_restrict_mem_h hθM hθReg hEl huN hδN)
  have hp'_emb_P : ZFSet.pair a' u' ∈ (S'.iters (n + k)).poset.P :=
    hpe1 ▸ apply_mem_codomain (S'.emb n k).isFunc hpP
  have hp'_emb_N : ZFSet.pair a' u' ∈ N := hpe1 ▸ hpair_emb_N _ hpP hpN
  obtain ⟨ha', hu'⟩ := ZFSet.pair_mem_prod.mp hp'_emb_P
  constructor
  · rintro ⟨_, _, a₁, u₁, he, hgx, hhit⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨q, hqG, hqle⟩ := (hExt _ hprP hprN).mp hgx
    rw [hpe2] at hqle
    have hemb_res_P : ZFSet.pair a' (restrict u' δ) ∈ (S.iters (n + k)).poset.P :=
      hpe2 ▸ apply_mem_codomain (S.emb n k).isFunc hprP
    have hemb_res_N : ZFSet.pair a' (restrict u' δ) ∈ N := by
      have ⟨ha'N, hu'N⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hp'_emb_N
      exact elemSubmodel_pair_mem hθM hθReg hωθ hEl ha'N
        (elemSubmodel_restrict_mem_h hθM hθReg hEl hu'N hδN)
    have hemb_in : ZFSet.pair a' (restrict u' δ) ∈ G_nk :=
      hGnk.upward hqG hemb_res_P hemb_res_N hqle
    refine ⟨ZFSet.pair a' u', ⟨hp'_emb_P, hp'_emb_N, a', u', rfl, hemb_in, fun hδu' ↦ ?_⟩, ?_⟩
    · have hδu : δ ∈ dom u := by
        by_contra hnd
        have hno : ¬ δ ∈ dom u' := by
          intro h; exact hnd (by
            have h2 := hpe1; cases k with
            | zero =>
              rw [S'.apply_emb_zero n hpP] at h2
              exact (ZFSet.pair_inj.mp h2).2 ▸ h
            | succ m =>
              rw [S'.apply_emb_succ n m hpP,
                apply_remapGraph P_tag S'.kinds_mem (n + 1) (S'.iters n)
                  (S'.iters (n + (m + 1))) (padRightEmbedLift s c n (m + 1)) ha hu] at h2
              have hmu := (ZFSet.pair_inj.mp h2).2
              rw [← hmu] at h; obtain ⟨y, hy⟩ := mem_dom.mp h
              rw [mem_remapCondAt (mem_pool.mp hu).fn] at hy
              obtain ⟨l, e, hle, hpe⟩ := hy
              have hld : l = δ := (ZFSet.pair_inj.mp hpe).1.symm
              exact hld ▸ mem_dom.mpr ⟨e, hle⟩)
        exact hno hδu'
      obtain ⟨_, ha_eq⟩ := hδ_eq hδu
      obtain ⟨node, hnb, hnN, r, hrG, hfm⟩ := hhit hδu
      obtain ⟨s', hs'G, hs'le⟩ := (hExt r (hGn.subset r hrG).1 (hGn.subset r hrG).2).mp hrG
      have hfm' : ForcesMem (normPoset (S.iters (n + k)).poset)
          (normElem (S.iters (n + k)).poset.one s')
          (check (normPoset (S.iters (n + k)).poset).one node)
          (apply (X (n + k)) (apply u' δ)) := by
        rw [ha_eq]
        have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
          (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
        have hnodeM : node ∈ s.middle.carrier :=
          ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hnN)).1
        refine ForcesMem.of_dense (mem_normDom.mpr ⟨s', (hGnk.subset s' hs'G).1, rfl⟩)
          fun z hz hzs ↦ ?_
        obtain ⟨t, ht, rfl⟩ := mem_normDom.mp hz
        obtain ⟨G₁, hG₁, htG₁⟩ := exists_generic s.middle (S.iters (n + k)).poset ht
        have hG₁n := normFilter_generic hG₁
        have hG₀ := (S.emb n k).preimage_isGeneric hG₁
        have hG₀n := normFilter_generic hG₀
        have hrG₀ : normElem (S.iters n).poset.one r ∈
            normFilter (S.iters n).poset ((S.emb n k).preimage G₁) :=
          ⟨r, ⟨(hGn.subset r hrG).1, hG₁.upward htG₁ hs'le.mem_right
            (((normPoset_le ht (hGnk.subset s' hs'G).1).mp hzs).trans hs'le)⟩, rfl⟩
        have hckM := check_mem (normPoset (S.iters n).poset).one_mem hnodeM
        have htr0 := truth_mem hG₀n hckM
          (apply_mem (H n).mem (TransitiveModel.trans (entries_mem true) heu))
          (isName_check (normPoset (S.iters n).poset).one_mem_P node) ((H n).name heu).isName
        rw [val_check hG₀n.one_mem] at htr0
        have hin0 : node ∈ val (normFilter (S.iters n).poset ((S.emb n k).preimage G₁))
            (apply (X n) (apply u δ)) :=
          htr0.mpr ⟨_, hrG₀, hfm⟩
        have hin1 : node ∈ val (normFilter (S.iters (n + k)).poset G₁)
            (apply (X (n + k)) (apply u δ)) := by rwa [hval_all G₁ hG₁ _ heu]
        have htr1 := truth_mem hG₁n
          (check_mem (normPoset (S.iters (n + k)).poset).one_mem hnodeM)
          (apply_mem (H (n + k)).mem (TransitiveModel.trans (entries_mem true) heu))
          (isName_check (normPoset (S.iters (n + k)).poset).one_mem_P node)
          ((H (n + k)).name heu).isName
        rw [val_check hG₁n.one_mem] at htr1
        obtain ⟨v, hvG, hvf⟩ := htr1.mp hin1
        obtain ⟨w, hwG, hwt, hwv⟩ := hG₁n.directed ⟨t, htG₁, rfl⟩ hvG
        exact ⟨w, hG₁n.subset hwG, hwt, hvf.mono hwv⟩
      exact ⟨node, hnb, hnN, s', hs'G, hfm'⟩
    · rw [hpe1]; exact (S'.iters (n + k)).poset.le_refl _ hp'_emb_P
  · rintro ⟨q, ⟨hqP, hqN, b, v, rfl, hqgx, hqhit⟩, hqle⟩
    rw [hpe1] at hqle
    have h1 := (S'.iters (n + k)).le_iff.mp hqle
    have hvr : restrict v δ ∈ s.base.pool δ :=
      mem_pool.mpr ((mem_pool.mp h1.2.1).cut (S.iters (n + k)).mem)
    have hu'r : restrict u' δ ∈ s.base.pool δ :=
      mem_pool.mpr ((mem_pool.mp h1.2.2.2.1).cut (S.iters (n + k)).mem)
    have hle_res : (S.iters (n + k)).poset.Le (ZFSet.pair b (restrict v δ))
        (apply (S.emb n k).fn (ZFSet.pair a (restrict u δ))) := by
      rw [hpe2]
      refine (S.iters (n + k)).le_iff.mpr ⟨h1.1, hvr, h1.2.2.1, hu'r, h1.2.2.2.2.1,
        fun l hl ↦ ?_, fun l hl ↦ ?_⟩
      · obtain ⟨y, hy⟩ := mem_dom.mp hl
        obtain ⟨hyu, j, hj, v', he⟩ := mem_restrict.mp hy
        have hld : l ∈ δ := (ZFSet.pair_inj.mp he).1 ▸ hj
        obtain ⟨y', hy'⟩ := mem_dom.mp (h1.2.2.2.2.2.1 (mem_dom.mpr ⟨y, hyu⟩))
        exact mem_dom.mpr ⟨y', pair_mem_restrict.mpr ⟨hy', hld⟩⟩
      · obtain ⟨y, hy⟩ := mem_dom.mp hl
        obtain ⟨hyu, j, hj, v', he⟩ := mem_restrict.mp hy
        have hld : l ∈ δ := (ZFSet.pair_inj.mp he).1 ▸ hj
        have hlu : l ∈ dom u' := mem_dom.mpr ⟨y, hyu⟩
        have hpt := h1.2.2.2.2.2.2 l hlu
        have hrl : restrict (restrict v δ) l = restrict v l := by
          ext z; simp only [mem_restrict]
          exact ⟨fun ⟨⟨h1, _⟩, j', hj', y', he'⟩ ↦ ⟨h1, j', hj', y', he'⟩,
            fun ⟨h1, j', hj', y', he'⟩ ↦
              ⟨⟨h1, j', (S.iters (n + k)).ord.isTransitive l hld hj', y', he'⟩, j', hj', y', he'⟩⟩
        have hvl := apply_eq_of_mem (mem_pool.mp hvr).fn
          (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp h1.2.1).fn
            (h1.2.2.2.2.2.1 hlu), hld⟩)
        have hul := apply_eq_of_mem (mem_pool.mp hu'r).fn
          (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp h1.2.2.2.1).fn hlu, hld⟩)
        rw [hrl, hvl, hul]; simpa only [PairTest, hlt_eq l hld] using hpt
    have hpr_in : ZFSet.pair a (restrict u δ) ∈ G_n := (hExt _ hprP hprN).mpr ⟨_, hqgx, hle_res⟩
    refine ⟨hpP, hpN, a, u, rfl, hpr_in, fun hδu ↦ ?_⟩
    obtain ⟨hδu', ha_eq⟩ := hδ_eq hδu
    have hδv : δ ∈ dom v := h1.2.2.2.2.2.1 hδu'
    obtain ⟨node, hnb, hnN, r_v, hrvG, hfm_v⟩ := hqhit hδv
    obtain ⟨r_b, hrbG, hrb_v, hrb_q⟩ := hGnk.directed hrvG hqgx
    have hrbP := (hGnk.subset r_b hrbG).1
    have hev := (ZFSet.pair_mem_prod.mp ((mem_pool.mp h1.2.1).sub
      (pair_apply_mem (mem_pool.mp h1.2.1).fn hδv))).2
    have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
      (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
    have hnodeM : node ∈ s.middle.carrier :=
      ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hnN)).1
    have hrow_q := (htest_iff (n + k) b h1.1 (restrict v δ) hvr (apply v δ) hev
      (apply u δ) heu).mp (ha_eq ▸ h1.2.2.2.2.2.2 δ hδu')
    have hrow_b := ((H (n + k)).row_iff (mem_normDom.mpr ⟨r_b, hrbP, rfl⟩) hev heu).mpr
      fun G' hG' hm ↦ ((H (n + k)).row_iff
        (mem_normDom.mpr ⟨ZFSet.pair b (restrict v δ), (hGnk.subset _ hqgx).1, rfl⟩) hev heu).mp
        hrow_q G' hG' (hG'.upward hm
          (mem_normDom.mpr ⟨ZFSet.pair b (restrict v δ), (hGnk.subset _ hqgx).1, rfl⟩)
          ((normPoset_le hrbP (hGnk.subset _ hqgx).1).mpr hrb_q))
    have hfm_b := forces_mem_of_row (H (n + k)) hrbP hev heu hnodeM
      (ForcesMem.mono hfm_v ((normPoset_le hrbP (hGnk.subset r_v hrvG).1).mpr hrb_v)) hrow_b
    have heuN := elemSubmodel_apply_mem_h hθM hθReg hEl huN hδN
    obtain ⟨r_d, hrdG, hdec⟩ := elem_decide_node_in_region mp (H n) (hXN n) hGn hnodeM hnN heu heuN
    rcases hdec with hpos | hneg
    · exact ⟨node, hnb, hnN, r_d, hrdG,
        forcesMem_of_d0f_mem (H n) (hGn.subset r_d hrdG).1 hnodeM heu hpos⟩
    · exfalso
      obtain ⟨s_d, hsdG, hsd_le⟩ :=
        (hExt r_d (hGn.subset r_d hrdG).1 (hGn.subset r_d hrdG).2).mp hrdG
      obtain ⟨w, hwG, hwb, hwd⟩ := hGnk.directed hrbG hsdG
      have hwP := (hGnk.subset w hwG).1
      obtain ⟨G₁, hG₁, hwG₁⟩ := exists_generic s.middle (S.iters (n + k)).poset hwP
      have hG₁n := normFilter_generic hG₁
      have hG₀ := (S.emb n k).preimage_isGeneric hG₁
      have hG₀n := normFilter_generic hG₀
      have hckM := check_mem (normPoset (S.iters n).poset).one_mem hnodeM
      have hρM0 : ∀ i, envCons (check (normPoset (S.iters n).poset).one node)
          (fun _ ↦ apply (X n) (apply u δ)) i ∈ s.middle.carrier := fun i ↦ by
        cases i
        · exact hckM
        · exact apply_mem (H n).mem (TransitiveModel.trans (entries_mem true) heu)
      have hρN0 : ∀ i, IsName (normPoset (S.iters n).poset).P
          (envCons (check (normPoset (S.iters n).poset).one node)
            (fun _ ↦ apply (X n) (apply u δ)) i) := fun i ↦ by
        cases i
        · exact isName_check (normPoset (S.iters n).poset).one_mem_P node
        · exact ((H n).name heu).isName
      have hnot0 := (D0F.truth_lemma hG₀n (D0F.mem 0 1).not hρM0 hρN0).mpr
        ⟨_, ⟨r_d, ⟨(hGn.subset r_d hrdG).1, hG₁.upward hwG₁ hsd_le.mem_right (hwd.trans hsd_le)⟩,
          rfl⟩, hneg⟩
      have htr1 := truth_mem hG₁n
        (check_mem (normPoset (S.iters (n + k)).poset).one_mem hnodeM)
        (apply_mem (H (n + k)).mem (TransitiveModel.trans (entries_mem true) heu))
        (isName_check (normPoset (S.iters (n + k)).poset).one_mem_P node)
        ((H (n + k)).name heu).isName
      rw [val_check hG₁n.one_mem] at htr1
      have hin1 : node ∈ val (normFilter (S.iters (n + k)).poset G₁)
          (apply (X (n + k)) (apply u δ)) :=
        htr1.mpr ⟨_, ⟨r_b, hG₁.upward hwG₁ hrbP hwb, rfl⟩, hfm_b⟩
      rw [hval_all G₁ hG₁ _ heu] at hin1
      exact hnot0 (by
        simpa only [D0F.eval, Function.comp_apply, envCons_zero, envCons_succ,
          val_check (one := (normPoset (S.iters n).poset).one) hG₀n.one_mem] using hin1)

end TopologyByExample.Forcing.CaptureWideModels
