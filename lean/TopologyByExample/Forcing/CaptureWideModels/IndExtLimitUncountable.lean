/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtLimitQuot
public import TopologyByExample.Forcing.CaptureTheta.TupleTree
public import TopologyByExample.Forcing.CaptureTheta.FanReadLift
public import TopologyByExample.Forcing.CaptureWideModels.RemapFibers

/-!
# Uncountable-cofinality limit step on `IndExtState`

Proves `IndExtState.limit_uncountable_cof` for any limit cut `δ` whose
cofinality in `s.middle.carrier` is uncountable: every countable subset of `δ`
in `s.middle.carrier` is bounded below some `j ∈ δ`.

1. `boundedIn_isCountableIn`: every `BoundedIn` relation `F ⊆ ω × X` in `M`
   is countable in `M`.
2. `stabilize_borel_eval`: stabilizes a Borel code `C` and its countable-rank
   evaluation `IsCodeEval` (via `hasEval_countable_rank`,
   `ccc_preserves_aleph1`, `stabilize_subset_of_countable`, and
   `TupleTree.exists_eval_of_rank`) to a single stage `j ∈ δ`.
3. `localizes_limit_uncountable_cof`, `sections_limit_uncountable_cof`, and
   `hasPosExt_limit_uncountable_cof`: direct closures from stage `IndExtState`s.
4. `code_nonpos_false_limit_uncountable_cof`,
   `code_pos_mem_quotient_limit_uncountable_cof`,
   `read_cond_limit_uncountable_cof`, and
   `towerRO_limit_uncountable_cof`: complete `TowerRO S` closure via
   `exists_ro_cut_of_ccc_hcof`, `towerRO_quotient_of_code_laws`, and
   `towerRO_read_tab_of_read_cond`.
5. `IndExtState.limit_uncountable_cof`: packages all five fields (taking
   `ind_ext` or deriving it via `hasIndExt_limit_uncountable_cof`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep
open CreatureQSet PartitionForcing

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Countability of `BoundedIn` relations and Borel-eval stabilization -/

/-- Every finite `S ∈ M.carrier` admits an injection into some `m ∈ ω` inside `M.carrier`. -/
private theorem finite_has_inj_omega {M : CTM.{u}} {S : ZFSet.{u}} (hS : S ∈ M.carrier)
    (hfin : (S : Set ZFSet.{u}).Finite) :
    ∃ m ∈ ZFSet.omega.{u}, ∃ g ∈ M.carrier, IsInjection S m g := by
  have haux : ∀ (T : Set ZFSet.{u}), T.Finite → (∀ x ∈ T, x ∈ M.carrier) →
      ∃ T_zf ∈ M.carrier, (∀ x, x ∈ T_zf ↔ x ∈ T) ∧
      ∃ m ∈ ZFSet.omega.{u}, ∃ g ∈ M.carrier, IsInjection T_zf m g := by
    intro T hT
    induction T, hT using Set.Finite.induction_on with
    | empty =>
      intro _
      refine ⟨∅, empty_mem M.carrier, fun _ ↦ by simp,
        ∅, zfNat_mem_omega 0, ∅, empty_mem M.carrier,
        ⟨⟨ZFSet.empty_subset _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩,
         fun _ _ _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩
    | @insert a T' ha _ ih =>
      intro hmem
      obtain ⟨Tz, hTzm, hTz, m, hmω, g, hgm, hgi⟩ := ih fun x hx ↦ hmem x (.inr hx)
      have ham : a ∈ M.carrier := hmem a (.inl rfl)
      have hmm : m ∈ M.carrier := TransitiveModel.trans omega_mem hmω
      have hm' : insert m m ∈ ZFSet.omega.{u} := by
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp hmω; exact zfNat_mem_omega (r + 1)
      have haTz : a ∉ Tz := fun h ↦ ha ((hTz a).mp h)
      refine ⟨insert a Tz, insert_mem ham hTzm,
        fun x ↦ by rw [ZFSet.mem_insert_iff, hTz]; rfl,
        insert m m, hm', insert (ZFSet.pair a m) g,
        insert_mem (pair_mem ham hmm) hgm, ⟨⟨?_, ?_⟩, ?_⟩⟩
      · intro z hz
        rcases ZFSet.mem_insert_iff.mp hz with rfl | hzg
        · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩
        · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hgi.1.1 hzg)
          exact ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.mem_insert_of_mem _ hx, ZFSet.mem_insert_of_mem _ hy⟩
      · intro x hx
        rcases ZFSet.mem_insert_iff.mp hx with rfl | hx'
        · refine ⟨m, ZFSet.mem_insert _ _, fun y hy ↦ ?_⟩
          rcases ZFSet.mem_insert_iff.mp hy with heq | hyg
          · exact (ZFSet.pair_inj.mp heq).2
          · exact (haTz (ZFSet.pair_mem_prod.mp (hgi.1.1 hyg)).1).elim
        · obtain ⟨y, hy, huniq⟩ := hgi.1.2 x hx'
          refine ⟨y, ZFSet.mem_insert_of_mem _ hy, fun y' hy' ↦ ?_⟩
          rcases ZFSet.mem_insert_iff.mp hy' with heq | hy'g
          · exact (haTz ((ZFSet.pair_inj.mp heq).1 ▸ hx')).elim
          · exact huniq y' hy'g
      · intro x₁ _ x₂ _ y _ h1 h2
        rcases ZFSet.mem_insert_iff.mp h1 with e1 | g1 <;>
        rcases ZFSet.mem_insert_iff.mp h2 with e2 | g2
        · exact (ZFSet.pair_inj.mp e1).1.trans (ZFSet.pair_inj.mp e2).1.symm
        · have hyx := (ZFSet.pair_inj.mp e1).2
          exact (ZFSet.mem_irrefl m (hyx ▸ (ZFSet.pair_mem_prod.mp (hgi.1.1 g2)).2)).elim
        · have hyx := (ZFSet.pair_inj.mp e2).2
          exact (ZFSet.mem_irrefl m (hyx ▸ (ZFSet.pair_mem_prod.mp (hgi.1.1 g1)).2)).elim
        · exact hgi.2 x₁ (ZFSet.pair_mem_prod.mp (hgi.1.1 g1)).1
            x₂ (ZFSet.pair_mem_prod.mp (hgi.1.1 g2)).1
            y (ZFSet.pair_mem_prod.mp (hgi.1.1 g1)).2 g1 g2
  obtain ⟨Tz, _, hTz, m, hmω, g, hgm, hgi⟩ := haux (S : Set ZFSet.{u}) hfin
    fun x hx ↦ TransitiveModel.trans hS hx
  have hSeq : Tz = S := ZFSet.ext fun x ↦ hTz x
  exact ⟨m, hmω, g, hgm, hSeq ▸ hgi⟩

/-- Every `F ∈ M.carrier` with `F ⊆ ω × X` and `BoundedIn 𝓑 F` (finite slices)
is countable in `M.carrier`. -/
theorem boundedIn_isCountableIn {M : CTM.{u}} {𝓑 : (ℕ → ℕ) → Prop}
    {X F : ZFSet.{u}} (hX : X ∈ M.carrier) (hF : F ∈ M.carrier)
    (hFX : F ⊆ ZFSet.prod ZFSet.omega.{u} X) (hFb : BoundedIn 𝓑 F) :
    IsCountableIn M.carrier F := by
  obtain ⟨_, _, hb⟩ := hFb
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  let sl (n : ZFSet.{u}) := ZFSet.sep (fun x ↦ ZFSet.pair n x ∈ F) X
  have hsl_m (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega.{u}) : sl n ∈ M.carrier := by
    have _ := TransitiveModel.trans hω hn
    exact sep_mem_of_definable (by zfdef) hX
  have hdef_sl : Definable2 M.carrier fun n S ↦ S = sl n := by
    have h1 : Definable2 M.carrier fun n S ↦
        ∀ x ∈ M.carrier, x ∈ S ↔ x ∈ X ∧ ZFSet.pair n x ∈ F := by zfdef
    exact h1.of_iff fun ρ hρ ↦ by
      have hsm : sl (ρ 0) ∈ M.carrier :=
        sep_mem_of_definable (by have _ := hρ 0; zfdef) hX
      constructor
      · intro hall; refine ZFSet.ext fun x ↦ ?_
        by_cases hx : x ∈ M.carrier
        · exact (hall x hx).trans (ZFSet.mem_sep (p := fun x ↦ ZFSet.pair (ρ 0) x ∈ F)).symm
        · exact ⟨fun h ↦ (hx (TransitiveModel.trans (hρ 1) h)).elim,
            fun h ↦ (hx (TransitiveModel.trans hsm h)).elim⟩
      · intro he x _; rw [he]
        exact ZFSet.mem_sep (p := fun x ↦ ZFSet.pair (ρ 0) x ∈ F)
  have hdef_inj : Definable2 M.carrier fun n g ↦
      ∃ S ∈ M.carrier, S = sl n ∧ IsInjection S ZFSet.omega.{u} g := by
    unfold IsInjection; zfdef [hdef_sl]
  obtain ⟨gfn, hgfn_m, hgfn_f, hgfn_spec⟩ :=
    exists_selector_of_definable hω (powersetIn_mem (prod_mem hX hω)) hdef_inj fun n hn ↦ by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      have hsl_eq : (sl (zfNat k) : Set ZFSet.{u}) = slice F k := by
        ext x; simp only [SetLike.mem_coe, sl, ZFSet.mem_sep, slice, Set.mem_ofPred_eq]
        exact ⟨And.right, fun h ↦ ⟨(ZFSet.pair_mem_prod.mp (hFX h)).2, h⟩⟩
      have hfin : (sl (zfNat k) : Set ZFSet.{u}).Finite :=
        hsl_eq ▸ Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (ENat.natCast_ne_top _) (hb k))
      obtain ⟨m, hmω, g, hgM, hgi⟩ := finite_has_inj_omega (hsl_m _ hn) hfin
      have hsub : m ⊆ ZFSet.omega.{u} := fun x hx ↦ by
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp hmω
        obtain ⟨t, rfl⟩ := index_cases hx
        exact zfNat_mem_omega t.val
      have hgi_ω : IsInjection (sl (zfNat k)) ZFSet.omega.{u} g :=
        ⟨⟨fun _ hz ↦ let ⟨x, hx, y, hy, he⟩ := ZFSet.mem_prod.mp (hgi.1.1 hz)
            he ▸ ZFSet.pair_mem_prod.mpr ⟨hx, hsub hy⟩, hgi.1.2⟩,
         fun x₁ hx₁ x₂ hx₂ y _ h1 h2 ↦
           hgi.2 x₁ hx₁ x₂ hx₂ y (ZFSet.pair_mem_prod.mp (hgi.1.1 h1)).2 h1 h2⟩
      have hgsub : g ⊆ ZFSet.prod X ZFSet.omega.{u} := fun _ hz ↦ by
        obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hgi_ω.1.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hx).1, hy⟩
      exact ⟨g, (mem_powersetIn (prod_mem hX hω)).mpr ⟨hgM, hgsub⟩,
        sl (zfNat k), hsl_m _ hn, rfl, hgi_ω⟩
  let h := ZFSet.pairSep (fun p q ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ x ∈ X,
      p = ZFSet.pair n x ∧ q = ZFSet.pair n (apply (apply gfn n) x))
    F (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hh_m : h ∈ M.carrier := by
    have _ := hgfn_m; have _ := hF; have _ := hX; have _ := hω
    exact pairSep_mem (by zfdef [def_app, app_mem]) hF (prod_mem hω hω)
  have hh_inj : IsInjection F (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) h := by
    refine ⟨⟨Filling.pairSep_subset, fun p hp ↦ ?_⟩, fun p₁ _ p₂ _ q _ h1 h2 ↦ ?_⟩
    · obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hFX hp)
      obtain ⟨_, _, rfl, hgi⟩ := hgfn_spec n hn
      have hy := apply_mem_codomain hgi.1 (ZFSet.mem_sep.mpr ⟨hx, hp⟩)
      exact ⟨ZFSet.pair n (apply (apply gfn n) x), Filling.pair_mem_pairSep.mpr
        ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩, n, hn, x, hx, rfl, rfl⟩,
        fun _ hq ↦ by
          obtain ⟨_, _, _, _, he₁, he₂⟩ := (Filling.pair_mem_pairSep.mp hq).2.2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
          exact he₂⟩
    · obtain ⟨n₁, hn₁, x₁, hx₁, rfl, hq₁⟩ := (Filling.pair_mem_pairSep.mp h1).2.2
      obtain ⟨n₂, _, x₂, hx₂, rfl, hq₂⟩ := (Filling.pair_mem_pairSep.mp h2).2.2
      obtain ⟨hn_eq, hy_eq⟩ := ZFSet.pair_inj.mp (hq₁.symm.trans hq₂)
      subst hn_eq
      obtain ⟨_, _, rfl, hgi⟩ := hgfn_spec n₁ hn₁
      have hx1s : x₁ ∈ sl n₁ := ZFSet.mem_sep.mpr ⟨hx₁, (Filling.pair_mem_pairSep.mp h1).1⟩
      have hx2s : x₂ ∈ sl n₁ := ZFSet.mem_sep.mpr ⟨hx₂, (Filling.pair_mem_pairSep.mp h2).1⟩
      have hxe := hgi.2 x₁ hx1s x₂ hx2s _ (apply_mem_codomain hgi.1 hx1s)
        (pair_apply_mem (isFunction_of_isFunc hgi.1) ((dom_eq_of_isFunc hgi.1).symm ▸ hx1s))
        (hy_eq ▸ pair_apply_mem (isFunction_of_isFunc hgi.1)
          ((dom_eq_of_isFunc hgi.1).symm ▸ hx2s))
      subst hxe; rfl
  have hωω : IsCountableIn M.carrier (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) :=
    isCountableIn_prod hω hω (hasInjectionIn_of_subset hω fun _ hx ↦ hx)
      (hasInjectionIn_of_subset hω fun _ hx ↦ hx)
  exact isCountableIn_of_hasInjectionIn hF (prod_mem hω hω) ⟨h, hh_m, hh_inj⟩ hωω

/-- Stabilize a ground-space Borel code `C` and its evaluation `HasEval W X (zfNat k) C A`
to a single earlier stage `j ∈ δ` under `HasCCC` and uncountable cofinality `hcof`. -/
theorem stabilize_borel_eval_ground {M : CTM.{u}} {C_pl : Plan M.carrier true}
    {B_base : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I : PairIter C_pl B_base f δ)
    (hccc : HasCCC M.carrier I.poset)
    (hcof : ∀ Z ∈ M.carrier, Z ⊆ δ → IsCountableIn M.carrier Z →
      ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j)
    {G : Set ZFSet.{u}} (hG : IsGeneric I.poset G)
    {X : ZFSet.{u}} (hXM : X ∈ M.carrier)
    {k : ℕ} {C A : ZFSet.{u}}
    (hCm : C ∈ (M.extend I.poset hG).carrier)
    (hEv : HasEval (M.extend I.poset hG).carrier X (zfNat k) C A) :
    ∃ j, ∃ hj : j ∈ δ,
      let hGj := I.projFilter_generic (I.stage j hj) (I.ord.isTransitive j hj) hG
      C ∈ (M.extend (I.stage j hj).poset hGj).carrier ∧
      A ∈ (M.extend (I.stage j hj).poset hGj).carrier ∧
      HasEval (M.extend (I.stage j hj).poset hGj).carrier X (zfNat k) C A := by
  let W := (M.extend I.poset hG).carrier
  have hMW : M.carrier ⊆ W := subset_genericExtension I.poset hG.one_mem
  obtain ⟨E, hEm, α, hα1, r, hrm, hce, hd0, hval⟩ := hasEval_countable_rank hEv
  have hα1_M : α ∈ aleph1In M.carrier :=
    (CaptureFinal.ccc_preserves_aleph1 I.poset hccc hG) ▸ hα1
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph1In_mem hα1_M
  have hαc : IsCountableIn M.carrier α := isCountableIn_of_mem_aleph1In hα1_M
  have hF_m : ZFSet.prod (finSeqs ZFSet.omega.{u}) α ∈ M.carrier :=
    prod_mem (finSeqs_mem_of_mem omega_mem) hαM
  have hF_c : IsCountableIn M.carrier (ZFSet.prod (finSeqs ZFSet.omega.{u}) α) :=
    isCountableIn_prod (finSeqs_mem_of_mem omega_mem) hαM
      isCountableIn_finSeqs_omega hαc
  have hr_sub : r ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) α := fun z hz ↦ by
    obtain ⟨t, y, rfl⟩ := hce.rFun.1 z hz
    have htE : t ∈ dom E := hce.dom_eq.symm ▸ mem_dom.mpr ⟨y, hz⟩
    have hyα : y ∈ α := (apply_eq_of_mem hce.rFun hz) ▸ hce.rank_mem t htE
    have ht_fin : t ∈ finSeqs ZFSet.omega.{u} := by
      rcases hce.node t htE with ⟨_, _, _, _, _, _, hC, _⟩ | ⟨hC, _, _, _⟩ | ⟨hC, _, _⟩ <;>
        exact (ZFSet.pair_mem_prod.mp (hEv.1 hC)).1
    exact ZFSet.pair_mem_prod.mpr ⟨ht_fin, hyα⟩
  obtain ⟨j₁, hj₁, hCj₁⟩ := stabilize_borel_code I hccc hcof hG hCm hEv.1
  obtain ⟨j₂, hj₂, hrj₂⟩ := stabilize_subset_of_countable I hccc hcof hG hF_m hF_c hrm hr_sub
  have hj_ex : ∃ j, ∃ hj : j ∈ δ, j₁ ⊆ j ∧ j₂ ⊆ j := by
    rcases (I.ord.mem hj₁).mem_trichotomous (I.ord.mem hj₂) with hlt | heq | hgt
    · exact ⟨j₂, hj₂, (I.ord.mem hj₂).subset_of_mem hlt, fun _ h ↦ h⟩
    · subst heq; exact ⟨j₁, hj₁, fun _ h ↦ h, fun _ h ↦ h⟩
    · exact ⟨j₁, hj₁, fun _ h ↦ h, (I.ord.mem hj₁).subset_of_mem hgt⟩
  obtain ⟨j, hj, h1j, h2j⟩ := hj_ex
  let hGj := I.projFilter_generic (I.stage j hj) (I.ord.isTransitive j hj) hG
  let Wj := (M.extend (I.stage j hj).poset hGj).carrier
  have hproj_iff : ∀ {a : ZFSet.{u}} (ha : a ∈ δ) (p : ZFSet.{u}),
      p ∈ (I.stage a ha).poset.P →
      (p ∈ I.projFilter (I.stage a ha) G ↔ p ∈ G) := fun {a} ha p hp ↦ by
    have hsub_a := I.ord.isTransitive a ha
    constructor
    · rintro ⟨_, q, hqG, hqle⟩
      obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hqG)
      rw [PairIter.apply_cutGraph I (I.stage a ha) hsub_a hb hv] at hqle
      have hrv : C_pl.Valid δ (restrict v a) :=
        ((mem_pool.mp hv).cut (I.stage a ha).mem).mono hsub_a
      have hrG := hG.upward hqG (ZFSet.pair_mem_prod.mpr ⟨hb, mem_pool.mpr hrv⟩)
        (I.le_iff.mpr ⟨hb, hv, hb, mem_pool.mpr hrv, B_base.le_refl b hb,
          I.extends_of_subset hb (mem_pool.mp hv) hrv (fun _ h ↦ (mem_restrict.mp h).1)⟩)
      obtain ⟨a', ha', u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
      have h1 := (I.stage a ha).le_iff.mp hqle
      exact hG.upward hrG (ZFSet.pair_mem_prod.mpr
          ⟨ha', mem_pool.mpr ((mem_pool.mp hu).mono hsub_a)⟩)
        (I.le_iff.mpr ⟨hb, mem_pool.mpr hrv, ha',
          mem_pool.mpr ((mem_pool.mp hu).mono hsub_a), h1.2.2.2.2.1, h1.2.2.2.2.2⟩)
    · intro hpG
      obtain ⟨a', ha', u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
      have huδ : u ∈ C_pl.pool δ := mem_pool.mpr ((mem_pool.mp hu).mono hsub_a)
      refine ⟨hp, ZFSet.pair a' u, hpG, ?_⟩
      rw [PairIter.apply_cutGraph I (I.stage a ha) hsub_a ha' huδ,
        (mem_pool.mp hu).cut_eq (fun _ z ↦ z)]
      exact (I.stage a ha).poset.le_refl _ hp
  have hval_agree : ∀ {P₁ P₂ : ZFSet.{u}} {F₁ F₂ : Set ZFSet.{u}},
      (∀ p ∈ P₁, p ∈ F₁ ↔ p ∈ F₂) → ∀ {τ : ZFSet.{u}}, IsName P₁ τ → val F₁ τ = val F₂ τ := by
    intro P₁ P₂ F₁ F₂ hiff τ
    induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
    | ind _ ih =>
      intro hN; ext z; simp only [mem_val]
      refine exists_congr fun σ ↦ exists_congr fun p ↦ ?_
      constructor
      · rintro ⟨hsp, hp1, rfl⟩
        obtain ⟨σ', p', he, hpP, hσN⟩ := (isName_iff.mp hN) _ hsp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨hsp, (hiff p hpP).mp hp1,
          (ih σ.rank (by rw [← hr]; exact rank_lt_of_pair_mem_left hsp) rfl hσN).symm⟩
      · rintro ⟨hsp, hp2, rfl⟩
        obtain ⟨σ', p', he, hpP, hσN⟩ := (isName_iff.mp hN) _ hsp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨hsp, (hiff p hpP).mpr hp2,
          ih σ.rank (by rw [← hr]; exact rank_lt_of_pair_mem_left hsp) rfl hσN⟩
  have hname_mono : ∀ {P₁ P₂ : ZFSet.{u}}, P₁ ⊆ P₂ → ∀ {τ : ZFSet.{u}},
      IsName P₁ τ → IsName P₂ τ := by
    intro P₁ P₂ hsub τ
    induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
    | ind _ ih =>
      intro hN
      refine isName_iff.mpr fun z hz ↦ ?_
      obtain ⟨σ, p, he, hp, hσN⟩ := (isName_iff.mp hN) z hz
      exact ⟨σ, p, he, hsub hp,
        ih σ.rank (by rw [← hr]; exact rank_lt_of_pair_mem_left (he ▸ hz)) rfl hσN⟩
  have hsub_ext : ∀ {a b : ZFSet.{u}} (ha : a ∈ δ) (hb : b ∈ δ) (hab : a ⊆ b),
      (M.extend (I.stage a ha).poset
        (I.projFilter_generic (I.stage a ha) (I.ord.isTransitive a ha) hG)).carrier ⊆
      (M.extend (I.stage b hb).poset
        (I.projFilter_generic (I.stage b hb) (I.ord.isTransitive b hb) hG)).carrier := by
    intro a b ha hb hab x hx
    obtain ⟨τ, hτm, hτN, rfl⟩ := hx
    have hPsub : (I.stage a ha).poset.P ⊆ (I.stage b hb).poset.P := fun p hp ↦ by
      obtain ⟨a', ha', u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨ha', mem_pool.mpr ((mem_pool.mp hu).mono hab)⟩
    refine ⟨τ, hτm, hname_mono hPsub hτN, (hval_agree (P₂ := (I.stage b hb).poset.P) (fun p hp ↦ by
      rw [hproj_iff ha p hp, hproj_iff hb p (hPsub hp)]) hτN).symm⟩
  have hCj : C ∈ Wj := hsub_ext hj₁ hj h1j hCj₁
  have hrj : r ∈ Wj := hsub_ext hj₂ hj h2j hrj₂
  have hsub_WjW : Wj ⊆ W := fun x hx ↦ by
    obtain ⟨τ, hτm, hτN, rfl⟩ := hx
    have hPsub : (I.stage j hj).poset.P ⊆ I.poset.P := fun p hp ↦ by
      obtain ⟨a', ha', u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨ha',
        mem_pool.mpr ((mem_pool.mp hu).mono (I.ord.isTransitive j hj))⟩
    exact ⟨τ, hτm, hname_mono hPsub hτN,
      hval_agree (P₂ := I.poset.P) (fun p hp ↦ (hproj_iff hj p hp).symm) hτN⟩
  have hMWj : M.carrier ⊆ Wj := subset_genericExtension _ hGj.one_mem
  have hDm : dom r ∈ Wj := dom_mem hrj
  obtain ⟨Ej, hEjm, hcej, hdomEj⟩ := exists_eval_of_rank (W := Wj) (Y := X) (l := zfNat k)
    (C := C) (D := dom r) (α := α) (r := r)
    (hMWj hXM) (zfNat_mem_omega k) hCj hDm (hMWj hαM) hrj
    hce.ord hce.rFun rfl (fun t ht ↦ hce.rank_mem t (hce.dom_eq ▸ ht))
    (fun t ht ↦ by
      rcases hce.node t (hce.dom_eq ▸ ht) with
          ⟨i, hi, j', hj', b, hb, hC, _⟩ | ⟨hC, hsn, hr', _⟩ | ⟨hC, hall, _⟩
      · exact .inl ⟨i, hi, j', hj', b, hb, hC⟩
      · exact .inr (.inl ⟨hC, hce.dom_eq.symm ▸ hsn, hr'⟩)
      · exact .inr (.inr ⟨hC, fun m hm ↦ ⟨hce.dom_eq.symm ▸ (hall m hm).1, (hall m hm).2⟩⟩))
    hEv.2.1
  have hEj_W : IsCodeEval W X (zfNat k) C Ej α r := by
    have hteq : tuples W X (zfNat k) = tuples Wj X (zfNat k) :=
      CaptureEvents.tuples_ext hsub_WjW (hMWj hXM) (zfNat_mem_omega k)
    refine ⟨hcej.ord, hcej.eFun, hcej.rFun, hcej.dom_eq, hcej.rank_mem, fun t ht ↦ ?_⟩
    rcases hcej.node t ht with
        ⟨i, hi, j', hj', b, hb, hC, he⟩ | ⟨hC, hsn, hr', he⟩ | ⟨hC, hall, he⟩
    · refine .inl ⟨i, hi, j', hj', b, hb, hC, ?_⟩
      rw [he]; ext z; simp only [cylSet, ZFSet.mem_sep, hteq]
    · refine .inr (.inl ⟨hC, hsn, hr', ?_⟩)
      rw [he]; ext z; simp only [CaptureTraces.neg, hteq]
    · refine .inr (.inr ⟨hC, hall, ?_⟩)
      rw [he]; ext z; simp only [ZFSet.mem_sep, hteq]
  have hd0j : (∅ : ZFSet.{u}) ∈ dom Ej := by rw [hdomEj, hce.dom_eq]; exact hd0
  have hAeq : apply Ej ∅ = A :=
    (IsCodeEval.unique hEv.2.1 hEj_W hce ∅ hd0j hd0).trans hval
  exact ⟨j, hj, hCj, hAeq ▸ apply_mem hEjm (TransitiveModel.trans (dom_mem hEjm) hd0j),
    hEv.1, hEv.2.1, Ej, hEjm, α, hMWj hαM, r, hrj, hcej, hd0j, hAeq⟩

/-! ### 2. Stage projection monotonicity and Cantor-code stabilization -/

/-- Projection membership agrees with full-filter membership on stage conditions. -/
theorem pair_projFilter_mem_iff {M : CTM.{u}} {C_pl : Plan M.carrier true}
    {B_base : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I : PairIter C_pl B_base f δ) {G : Set ZFSet.{u}} (hG : IsGeneric I.poset G)
    {j : ZFSet.{u}} (hj : j ∈ δ) {p : ZFSet.{u}} (hp : p ∈ (I.stage j hj).poset.P) :
    p ∈ I.projFilter (I.stage j hj) G ↔ p ∈ G := by
  have hsub_j := I.ord.isTransitive j hj
  constructor
  · rintro ⟨_, q, hqG, hqle⟩
    obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hqG)
    rw [PairIter.apply_cutGraph I (I.stage j hj) hsub_j hb hv] at hqle
    have hrv : C_pl.Valid δ (restrict v j) := ((mem_pool.mp hv).cut (I.stage j hj).mem).mono hsub_j
    have hrG := hG.upward hqG (ZFSet.pair_mem_prod.mpr ⟨hb, mem_pool.mpr hrv⟩)
      (I.le_iff.mpr ⟨hb, hv, hb, mem_pool.mpr hrv, B_base.le_refl b hb,
        I.extends_of_subset hb (mem_pool.mp hv) hrv (fun _ h ↦ (mem_restrict.mp h).1)⟩)
    obtain ⟨a', ha', u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
    have h1 := (I.stage j hj).le_iff.mp hqle
    exact hG.upward hrG (ZFSet.pair_mem_prod.mpr
        ⟨ha', mem_pool.mpr ((mem_pool.mp hu).mono hsub_j)⟩)
      (I.le_iff.mpr ⟨hb, mem_pool.mpr hrv, ha',
        mem_pool.mpr ((mem_pool.mp hu).mono hsub_j), h1.2.2.2.2.1, h1.2.2.2.2.2⟩)
  · intro hpG
    obtain ⟨a', ha', u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
    have huδ : u ∈ C_pl.pool δ := mem_pool.mpr ((mem_pool.mp hu).mono hsub_j)
    refine ⟨hp, ZFSet.pair a' u, hpG, ?_⟩
    rw [PairIter.apply_cutGraph I (I.stage j hj) hsub_j ha' huδ,
      (mem_pool.mp hu).cut_eq (fun _ z ↦ z)]
    exact (I.stage j hj).poset.le_refl _ hp

/-- For `j ∈ δ`, `M[G_j] ⊆ M[G]`. -/
theorem pair_stage_carrier_sub {M : CTM.{u}} {C_pl : Plan M.carrier true}
    {B_base : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I : PairIter C_pl B_base f δ) {G : Set ZFSet.{u}} (hG : IsGeneric I.poset G)
    {j : ZFSet.{u}} (hj : j ∈ δ) :
    (M.extend (I.stage j hj).poset
      (I.projFilter_generic (I.stage j hj) (I.ord.isTransitive j hj) hG)).carrier ⊆
    (M.extend I.poset hG).carrier := by
  have hPsub : (I.stage j hj).poset.P ⊆ I.poset.P := fun p hp ↦ by
    obtain ⟨a', ha', u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨ha',
      mem_pool.mpr ((mem_pool.mp hu).mono (I.ord.isTransitive j hj))⟩
  have hval_eq : ∀ {τ : ZFSet.{u}}, IsName (I.stage j hj).poset.P τ →
      val (I.projFilter (I.stage j hj) G) τ = val G τ := by
    intro τ
    induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
    | ind _ ih =>
      intro hN; ext z; simp only [mem_val]
      refine exists_congr fun σ ↦ exists_congr fun p ↦ ?_
      constructor
      · rintro ⟨hsp, hp1, rfl⟩
        obtain ⟨_, _, he, hpP, hσN⟩ := (isName_iff.mp hN) _ hsp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨hsp, (pair_projFilter_mem_iff I hG hj hpP).mp hp1,
          (ih σ.rank (by rw [← hr]; exact rank_lt_of_pair_mem_left hsp) rfl hσN).symm⟩
      · rintro ⟨hsp, hp2, rfl⟩
        obtain ⟨_, _, he, hpP, hσN⟩ := (isName_iff.mp hN) _ hsp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨hsp, (pair_projFilter_mem_iff I hG hj hpP).mpr hp2,
          ih σ.rank (by rw [← hr]; exact rank_lt_of_pair_mem_left hsp) rfl hσN⟩
  intro x ⟨τ, hτm, hτN, hx⟩
  have hN_δ : IsName I.poset.P τ := by
    have hmono : ∀ σ, IsName (I.stage j hj).poset.P σ → IsName I.poset.P σ := by
      intro σ
      induction hr : σ.rank using WellFoundedLT.induction generalizing σ with
      | ind _ ih =>
        intro hN
        refine isName_iff.mpr fun z hz ↦ ?_
        obtain ⟨ρ, p, he, hp, hρN⟩ := (isName_iff.mp hN) z hz
        exact ⟨ρ, p, he, hPsub hp,
          ih ρ.rank (by rw [← hr]; exact rank_lt_of_pair_mem_left (he ▸ hz)) ρ rfl hρN⟩
    exact hmono τ hτN
  exact ⟨τ, hτm, hN_δ, hx ▸ (hval_eq hτN).symm⟩

/-- `pair_projFilter_mem_iff` for `roPoset`: `A ∈ G ↔ A_j ∈ G_j` lifted via
`roClose (I.poset) A_j`. -/
theorem ro_proj_mem_iff_of_stage {M : CTM.{u}} {C_pl : Plan M.carrier true}
    {B_base : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I : PairIter C_pl B_base f δ) {j : ZFSet.{u}} (hj : j ∈ δ)
    {A_j : ZFSet.{u}} (hAj : A_j ∈ (roPoset (I.stage j hj).poset).P) :
    let A := roClose I.poset A_j
    A ∈ (roPoset I.poset).P ∧
      ∀ (G : Set ZFSet.{u}) (_hG : IsGeneric I.poset G),
        A ∈ roFilter I.poset G ↔
          A_j ∈ roFilter (I.stage j hj).poset (I.projFilter (I.stage j hj) G) := by
  have hsub_j := I.ord.isTransitive j hj
  have hPsub : (I.stage j hj).poset.P ⊆ I.poset.P := fun p hp ↦ by
    obtain ⟨a', ha', u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨ha', mem_pool.mpr ((mem_pool.mp hu).mono hsub_j)⟩
  have hAjM : A_j ∈ M.carrier := (mem_roCarrier.mp hAj).1
  have hAj_ne : ∃ p ∈ I.poset.P, p ∈ A_j := by
    obtain ⟨p, hp⟩ := ro_nonempty hAj
    exact ⟨p, hPsub ((mem_roCarrier.mp hAj).2.1 hp), hp⟩
  have hA_ro : roClose I.poset A_j ∈ (roPoset I.poset).P := roClose_mem_ro hAjM hAj_ne
  refine ⟨hA_ro, fun G hG ↦ ?_⟩
  let hGj := I.projFilter_generic (I.stage j hj) hsub_j hG
  constructor
  · rintro ⟨_, p, hpG, hpA⟩
    let D := ZFSet.sep (fun r ↦ (∃ a ∈ A_j, I.poset.Le r a) ∨ ¬ I.poset.Compat r p) I.poset.P
    have hDm : D ∈ M.carrier := by
      have _ : p ∈ M.carrier := TransitiveModel.trans I.poset.P_mem (hG.subset hpG)
      exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def I.poset, compat_def I.poset])
        I.poset.P_mem
    obtain ⟨r, hrG, hrD⟩ := hG.meets_dense D hDm fun q hq ↦ by
      by_cases hc : I.poset.Compat q p
      · obtain ⟨w, hw, hwq, hwp⟩ := hc
        obtain ⟨a, haA, z, hz, hzw, hza⟩ := (mem_roClose.mp hpA).2 w hw hwp
        exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, .inl ⟨a, haA, hza⟩⟩, hzw.trans hwq⟩
      · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr hc⟩, I.poset.le_refl q hq⟩
    rcases (ZFSet.mem_sep.mp hrD).2 with ⟨a, haA, hra⟩ | hnc
    · have haP := hPsub ((mem_roCarrier.mp hAj).2.1 haA)
      have haG : a ∈ G := hG.upward hrG haP hra
      have haGj : a ∈ I.projFilter (I.stage j hj) G :=
        (pair_projFilter_mem_iff I hG hj ((mem_roCarrier.mp hAj).2.1 haA)).mpr haG
      exact ⟨hAj, a, haGj, haA⟩
    · obtain ⟨w, hwG, hwr, hwp⟩ := hG.directed hrG hpG
      exact (hnc ⟨w, hG.subset hwG, hwr, hwp⟩).elim
  · rintro ⟨_, a, haGj, haA⟩
    have haG : a ∈ G := (pair_projFilter_mem_iff I hG hj ((mem_roCarrier.mp hAj).2.1 haA)).mp haGj
    have haP := hPsub ((mem_roCarrier.mp hAj).2.1 haA)
    exact ⟨hA_ro, a, haG, mem_roClose.mpr ⟨haP, fun q hq hqa ↦
      ⟨a, haA, q, hq, I.poset.le_refl q hq, hqa⟩⟩⟩

/-- Stabilize a Cantor-space Borel code `C` and its evaluation
`HasEval W (cantorRealsIn W) (zfNat k) C B` to a single stage `j ∈ δ`. -/
theorem stabilize_borel_eval_cantor {M : CTM.{u}} {C_pl : Plan M.carrier true}
    {B_base : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I : PairIter C_pl B_base f δ)
    (hccc : HasCCC M.carrier I.poset)
    (hcof : ∀ Z ∈ M.carrier, Z ⊆ δ → IsCountableIn M.carrier Z →
      ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j)
    {G : Set ZFSet.{u}} (hG : IsGeneric I.poset G)
    {k : ℕ} {C B : ZFSet.{u}}
    (hCm : C ∈ (M.extend I.poset hG).carrier)
    (hEv : HasEval (M.extend I.poset hG).carrier
      (cantorRealsIn (M.extend I.poset hG).carrier) (zfNat k) C B) :
    ∃ j, ∃ hj : j ∈ δ,
      let hGj := I.projFilter_generic (I.stage j hj) (I.ord.isTransitive j hj) hG
      C ∈ (M.extend (I.stage j hj).poset hGj).carrier ∧
      ∃ B_j ∈ (M.extend (I.stage j hj).poset hGj).carrier,
        HasEval (M.extend (I.stage j hj).poset hGj).carrier
          (cantorRealsIn (M.extend (I.stage j hj).poset hGj).carrier) (zfNat k) C B_j := by
  let W := (M.extend I.poset hG).carrier
  obtain ⟨E, _, α, hα1, r, hrm, hce, hd0, _⟩ := hasEval_countable_rank hEv
  have hα1_M : α ∈ aleph1In M.carrier :=
    (CaptureFinal.ccc_preserves_aleph1 I.poset hccc hG) ▸ hα1
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph1In_mem hα1_M
  have hαc : IsCountableIn M.carrier α := isCountableIn_of_mem_aleph1In hα1_M
  have hF_m : ZFSet.prod (finSeqs ZFSet.omega.{u}) α ∈ M.carrier :=
    prod_mem (finSeqs_mem_of_mem omega_mem) hαM
  have hF_c : IsCountableIn M.carrier (ZFSet.prod (finSeqs ZFSet.omega.{u}) α) :=
    isCountableIn_prod (finSeqs_mem_of_mem omega_mem) hαM isCountableIn_finSeqs_omega hαc
  have hr_sub : r ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) α := fun z hz ↦ by
    obtain ⟨t, y, rfl⟩ := hce.rFun.1 z hz
    have htE : t ∈ dom E := hce.dom_eq.symm ▸ mem_dom.mpr ⟨y, hz⟩
    have hyα : y ∈ α := (apply_eq_of_mem hce.rFun hz) ▸ hce.rank_mem t htE
    have ht_fin : t ∈ finSeqs ZFSet.omega.{u} := by
      rcases hce.node t htE with ⟨_, _, _, _, _, _, hC, _⟩ | ⟨hC, _, _, _⟩ | ⟨hC, _, _⟩ <;>
        exact (ZFSet.pair_mem_prod.mp (hEv.1 hC)).1
    exact ZFSet.pair_mem_prod.mpr ⟨ht_fin, hyα⟩
  obtain ⟨j₁, hj₁, hCj₁⟩ := stabilize_borel_code I hccc hcof hG hCm hEv.1
  obtain ⟨j₂, hj₂, hrj₂⟩ := stabilize_subset_of_countable I hccc hcof hG hF_m hF_c hrm hr_sub
  have hj_ex : ∃ j, ∃ hj : j ∈ δ, j₁ ⊆ j ∧ j₂ ⊆ j := by
    rcases (I.ord.mem hj₁).mem_trichotomous (I.ord.mem hj₂) with hlt | heq | hgt
    · exact ⟨j₂, hj₂, (I.ord.mem hj₂).subset_of_mem hlt, fun _ h ↦ h⟩
    · subst heq; exact ⟨j₁, hj₁, fun _ h ↦ h, fun _ h ↦ h⟩
    · exact ⟨j₁, hj₁, fun _ h ↦ h, (I.ord.mem hj₁).subset_of_mem hgt⟩
  obtain ⟨j, hj, h1j, h2j⟩ := hj_ex
  let hGj := I.projFilter_generic (I.stage j hj) (I.ord.isTransitive j hj) hG
  let Wj := (M.extend (I.stage j hj).poset hGj).carrier
  have hsub_ab : ∀ {a b : ZFSet.{u}} (ha : a ∈ δ) (hb : b ∈ δ) (hab : a ⊆ b),
      (M.extend (I.stage a ha).poset
        (I.projFilter_generic (I.stage a ha) (I.ord.isTransitive a ha) hG)).carrier ⊆
      (M.extend (I.stage b hb).poset
        (I.projFilter_generic (I.stage b hb) (I.ord.isTransitive b hb) hG)).carrier := by
    intro a b ha hb hab x ⟨τ, hτm, hτN, hx⟩
    have hPsub : (I.stage a ha).poset.P ⊆ (I.stage b hb).poset.P := fun p hp ↦ by
      obtain ⟨a', ha', u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨ha', mem_pool.mpr ((mem_pool.mp hu).mono hab)⟩
    have hval_eq : ∀ {σ : ZFSet.{u}}, IsName (I.stage a ha).poset.P σ →
        val (I.projFilter (I.stage a ha) G) σ = val (I.projFilter (I.stage b hb) G) σ := by
      intro σ
      induction hr : σ.rank using WellFoundedLT.induction generalizing σ with
      | ind _ ih =>
        intro hN; ext z; simp only [mem_val]
        refine exists_congr fun ρ ↦ exists_congr fun p ↦ ?_
        constructor
        · rintro ⟨hsp, hp1, rfl⟩
          obtain ⟨_, _, he, hpP, hρN⟩ := (isName_iff.mp hN) _ hsp
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact ⟨hsp, (pair_projFilter_mem_iff I hG hb (hPsub hpP)).mpr
            ((pair_projFilter_mem_iff I hG ha hpP).mp hp1),
            (ih ρ.rank (by rw [← hr]; exact rank_lt_of_pair_mem_left hsp) rfl hρN).symm⟩
        · rintro ⟨hsp, hp2, rfl⟩
          obtain ⟨_, _, he, hpP, hρN⟩ := (isName_iff.mp hN) _ hsp
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact ⟨hsp, (pair_projFilter_mem_iff I hG ha hpP).mpr
            ((pair_projFilter_mem_iff I hG hb (hPsub hpP)).mp hp2),
            ih ρ.rank (by rw [← hr]; exact rank_lt_of_pair_mem_left hsp) rfl hρN⟩
    have hN_b : IsName (I.stage b hb).poset.P τ := by
      have hmono : ∀ σ, IsName (I.stage a ha).poset.P σ → IsName (I.stage b hb).poset.P σ := by
        intro σ
        induction hr : σ.rank using WellFoundedLT.induction generalizing σ with
        | ind _ ih =>
          intro hN
          refine isName_iff.mpr fun z hz ↦ ?_
          obtain ⟨ρ, p, he, hp, hρN⟩ := (isName_iff.mp hN) z hz
          exact ⟨ρ, p, he, hPsub hp,
            ih ρ.rank (by rw [← hr]; exact rank_lt_of_pair_mem_left (he ▸ hz)) ρ rfl hρN⟩
      exact hmono τ hτN
    exact ⟨τ, hτm, hN_b, hx ▸ (hval_eq hτN).symm⟩
  have hCj : C ∈ Wj := hsub_ab hj₁ hj h1j hCj₁
  have hrj : r ∈ Wj := hsub_ab hj₂ hj h2j hrj₂
  have hMWj : M.carrier ⊆ Wj := subset_genericExtension _ hGj.one_mem
  obtain ⟨Ej, hEjm, hcej, hdomEj⟩ := exists_eval_of_rank (W := Wj) (Y := cantorRealsIn Wj)
    (l := zfNat k) (C := C) (D := dom r) (α := α) (r := r)
    cantorRealsIn_mem (zfNat_mem_omega k) hCj (dom_mem hrj) (hMWj hαM) hrj
    hce.ord hce.rFun rfl (fun t ht ↦ hce.rank_mem t (hce.dom_eq ▸ ht))
    (fun t ht ↦ by
      rcases hce.node t (hce.dom_eq ▸ ht) with
          ⟨i, hi, j', hj', b, hb, hC, _⟩ | ⟨hC, hsn, hr', _⟩ | ⟨hC, hall, _⟩
      · exact .inl ⟨i, hi, j', hj', b, hb, hC⟩
      · exact .inr (.inl ⟨hC, hce.dom_eq.symm ▸ hsn, hr'⟩)
      · exact .inr (.inr ⟨hC, fun m hm ↦ ⟨hce.dom_eq.symm ▸ (hall m hm).1, (hall m hm).2⟩⟩))
    hEv.2.1
  have hd0j : (∅ : ZFSet.{u}) ∈ dom Ej := by rw [hdomEj, hce.dom_eq]; exact hd0
  exact ⟨j, hj, hCj, apply Ej ∅,
    apply_mem hEjm (TransitiveModel.trans (dom_mem hEjm) hd0j),
    hEv.1, hEv.2.1, Ej, hEjm, α, hMWj hαM, r, hrj, hcej, hd0j, rfl⟩

/-! ### 3. `LocalizesIn`, `Sections`, and `HasPosExt` at uncountable cofinality -/

/-- `LocalizesIn` at any uncountable-cofinality limit cut `δ` of `S : RemapStageData`. -/
theorem localizes_limit_uncountable_cof (S : RemapStageData s c P_tag δ)
    (hcof : ∀ Z ∈ s.middle.carrier, Z ⊆ δ → IsCountableIn s.middle.carrier Z →
      ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j)
    (hloc : ∀ j, ∀ hj : j ∈ δ, ∀ G, ∀ hG : IsGeneric ((S.iters 0).stage j hj).poset G,
      LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier) s.middle.carrier
        (s.middle.extend ((S.iters 0).stage j hj).poset hG).carrier)
    (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀) :
    LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier) s.middle.carrier
      (s.middle.extend (S.iters 0).poset hG₀).carrier := by
  intro d γ hd hg h1 hw Y hY F hF hFY hFb f hf hff hfF
  have hFc := boundedIn_isCountableIn hY hF hFY hFb
  obtain ⟨j, hj, hfj⟩ := stabilize_subset_of_countable (S.iters 0) (S.cccs 0) hcof hG₀
    hF hFc hf hfF
  exact hloc j hj _ ((S.iters 0).projFilter_generic _ ((S.iters 0).ord.isTransitive j hj) hG₀)
    d γ hd hg h1 hw Y hY F hF hFY hFb f hfj hff hfF

/-- `CaptureTraces.Sections` at any uncountable-cofinality limit cut `δ` of `S`. -/
theorem sections_limit_uncountable_cof (S : RemapStageData s c P_tag δ)
    (hcof : ∀ Z ∈ s.middle.carrier, Z ⊆ δ → IsCountableIn s.middle.carrier Z →
      ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j)
    (hsec : ∀ j, ∀ hj : j ∈ δ, ∀ G, ∀ hG : IsGeneric ((S.iters 0).stage j hj).poset G,
      CaptureTraces.Sections (s.middle.extend ((S.iters 0).stage j hj).poset hG).carrier c.X)
    (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀) :
    CaptureTraces.Sections (s.middle.extend (S.iters 0).poset hG₀).carrier c.X := by
  let W₀ := (s.middle.extend (S.iters 0).poset hG₀).carrier
  have hMW₀ : s.middle.carrier ⊆ W₀ := subset_genericExtension _ hG₀.one_mem
  have hXM : c.X ∈ s.middle.carrier := s.ground_sub c.mem_X
  have hXW₀ : c.X ∈ W₀ := hMW₀ hXM
  have hXsubW₀ : c.X ⊆ cantorRealsIn W₀ := fun z hz ↦ by
    obtain ⟨hzm, hzf⟩ := mem_cantorRealsIn.mp ((baseTowerLift s c).X_sub_cantor hz)
    exact mem_cantorRealsIn.mpr ⟨hMW₀ hzm, hzf⟩
  refine limit_sections_uncountable_cof hXM hG₀
    (I := { j : ZFSet.{u} // j ∈ δ })
    (fun j ↦ ((S.iters 0).stage j.val j.property).poset)
    (fun j ↦ (S.iters 0).projFilter ((S.iters 0).stage j.val j.property) G₀)
    (fun j ↦ (S.iters 0).projFilter_generic _ ((S.iters 0).ord.isTransitive j.val j.property) hG₀)
    (fun j ↦ pair_stage_carrier_sub (S.iters 0) hG₀ j.property)
    (fun j ↦ hsec j.val j.property _ _)
    fun n hn A hA ↦ ?_
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  have hmore : more (zfNat k) = zfNat (k + 1) := rfl
  rw [hmore] at hA
  obtain ⟨C, hCm, B, _, hEv, hBA⟩ := exists_cantor_code_of_borel hXW₀ hXsubW₀ (Nat.succ_pos k) hA
  have hEvX := hasEval_trace hXW₀ hXsubW₀ hEv
  rw [hBA] at hEvX
  obtain ⟨j, hj, _, hAj, hEvj⟩ :=
    stabilize_borel_eval_ground (S.iters 0) (S.cccs 0) hcof hG₀ hXM hCm hEvX
  refine ⟨⟨j, hj⟩, ?_⟩
  rw [hmore]
  obtain ⟨_, _, E, hEm, _, _, _, _, hce, hroot, hval⟩ := hEvj
  have hGj := (S.iters 0).projFilter_generic ((S.iters 0).stage j hj)
    ((S.iters 0).ord.isTransitive j hj) hG₀
  have hsub_M := subset_genericExtension ((S.iters 0).stage j hj).poset hGj.one_mem
  have hb := IsCodeEval.borel (V := (s.middle.extend ((S.iters 0).stage j hj).poset hGj).carrier)
    (hsub_M hXM) (TransitiveModel.trans omega_mem (zfNat_mem_omega (k + 1))) hEm hce ∅ hroot
  rwa [hval] at hb

/-- `HasPosExt` at any uncountable-cofinality limit cut `δ` of `S`. -/
theorem hasPosExt_limit_uncountable_cof (S : RemapStageData s c P_tag δ)
    (hcof : ∀ Z ∈ s.middle.carrier, Z ⊆ δ → IsCountableIn s.middle.carrier Z →
      ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j)
    (hpos_ext : ∀ j, ∀ hj : j ∈ δ, ∀ G, ∀ hG : IsGeneric ((S.iters 0).stage j hj).poset G,
      HasPosExt (s.middle.extend ((S.iters 0).stage j hj).poset hG).carrier c.X)
    (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀) :
    HasPosExt (s.middle.extend (S.iters 0).poset hG₀).carrier c.X := by
  let W₀ := (s.middle.extend (S.iters 0).poset hG₀).carrier
  have hMW₀ : s.middle.carrier ⊆ W₀ := subset_genericExtension _ hG₀.one_mem
  have hXM : c.X ∈ s.middle.carrier := s.ground_sub c.mem_X
  have hXW₀ : c.X ∈ W₀ := hMW₀ hXM
  have hXsubW₀ : c.X ⊆ cantorRealsIn W₀ := fun z hz ↦ by
    obtain ⟨hzm, hzf⟩ := mem_cantorRealsIn.mp ((baseTowerLift s c).X_sub_cantor hz)
    exact mem_cantorRealsIn.mpr ⟨hMW₀ hzm, hzf⟩
  intro r l A hA
  cases hrl : r + l with
  | zero =>
    have hr0 : r = 0 := by omega
    have hl0 : l = 0 := by omega
    subst hr0 hl0
    refine ⟨∅, empty_mem W₀, fun _ h ↦ (ZFSet.notMem_empty _ h).elim, isCountableIn_empty,
      fun x hx ↦ ?_⟩
    constructor
    · intro hpos
      obtain ⟨y, hy, hd, ha, hyS⟩ := hpos ∅ (empty_mem W₀)
        (fun _ h ↦ (ZFSet.notMem_empty _ h).elim) isCountableIn_empty
      exact ⟨y, hy, hd, ha, fun i hi ↦ (ZFSet.notMem_empty i hi).elim,
        (ZFSet.mem_sep.mp hyS).2⟩
    · rintro ⟨y, hy, _, _, _, hyS⟩ E₀ hE₀m hE₀X hE₀c
      exact ⟨y, hy, fun i hi ↦ (ZFSet.notMem_empty i hi).elim,
        fun i hi ↦ (ZFSet.notMem_empty i hi).elim, ZFSet.mem_sep.mpr ⟨hy, hyS⟩⟩
  | succ m =>
    have hpos_rl : 0 < r + l := by rw [hrl]; exact Nat.succ_pos m
    rw [← hrl] at *
    obtain ⟨C, hCm, B, _, hEv, hBA⟩ :=
      exists_cantor_code_of_borel hXW₀ hXsubW₀ hpos_rl hA
    have hEvX := hasEval_trace hXW₀ hXsubW₀ hEv
    rw [hBA] at hEvX
    obtain ⟨j, hj, _, hAj, hEvj⟩ :=
      stabilize_borel_eval_ground (S.iters 0) (S.cccs 0) hcof hG₀ hXM hCm hEvX
    have hGj := (S.iters 0).projFilter_generic ((S.iters 0).stage j hj)
      ((S.iters 0).ord.isTransitive j hj) hG₀
    let Wj := (s.middle.extend ((S.iters 0).stage j hj).poset hGj).carrier
    have hsub_j : Wj ⊆ W₀ := pair_stage_carrier_sub (S.iters 0) hG₀ hj
    have hMWj : s.middle.carrier ⊆ Wj := subset_genericExtension _ hGj.one_mem
    have hAj_b : A ∈ borel Wj c.X (zfNat (r + l)) := by
      obtain ⟨_, _, E, hEm, _, _, _, _, hce, hroot, hval⟩ := hEvj
      have hb := IsCodeEval.borel (hMWj hXM)
        (TransitiveModel.trans omega_mem (zfNat_mem_omega (r + l))) hEm hce ∅ hroot
      rwa [hval] at hb
    obtain ⟨D₀, hD₀j, hD₀X, hD₀c, hiff⟩ := hpos_ext j hj _ hGj r l A hAj_b
    have hteq := CaptureEvents.tuples_ext hsub_j (hMWj hXM) (zfNat_mem_omega r)
    have hteq_l := CaptureEvents.tuples_ext hsub_j (hMWj hXM) (zfNat_mem_omega l)
    have hD₀c₀ : IsCountableIn W₀ D₀ := by
      obtain ⟨e, he, hi⟩ := hD₀c; exact ⟨e, hsub_j he, hi⟩
    refine ⟨D₀, hsub_j hD₀j, hD₀X, hD₀c₀, fun x hx ↦ ?_⟩
    have hxj : x ∈ tuples Wj c.X (zfNat r) := hteq ▸ hx
    have hfib_eq : ZFSet.sep (fun y ↦ concatTuple r l x y ∈ A) (tuples W₀ c.X (zfNat l)) =
        ZFSet.sep (fun y ↦ concatTuple r l x y ∈ A) (tuples Wj c.X (zfNat l)) := by
      ext y; simp only [ZFSet.mem_sep, hteq_l]
    rw [hfib_eq, positive_iff_submodel_of_ccc (S.cccs 0) hG₀ hMWj hsub_j hXM l]
    exact (hiff x hxj).trans (exists_congr fun y ↦ and_congr (by rw [hteq_l]) Iff.rfl)

/-! ### 4. `TowerRO` at uncountable cofinality -/

/-- Lift a `HasEval` witness from `X ⊆ cantorRealsIn W₀` to `cantorRealsIn W₀`
for the exact same Borel code `C`. -/
theorem hasEval_lift_to_cantor {W₀ : Set ZFSet.{u}} [TransitiveModel W₀]
    {X : ZFSet.{u}} {k : ℕ} {C B : ZFSet.{u}}
    (hX₀ : X ∈ W₀) (hXsub₀ : X ⊆ cantorRealsIn W₀)
    (hCm : C ∈ W₀) (hCB : HasEval W₀ X (zfNat k) C B) :
    ∃ Bc ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat k) C Bc ∧
      Bc ∩ tuples W₀ X (zfNat k) = B := by
  obtain ⟨hCsub, hdet, Ev, hEvm, α, hαm, r', hrm, hce, hd0, hval⟩ := hCB
  obtain ⟨Ec, hEcm, hcec, hdomc⟩ := exists_eval_of_rank
    cantorRealsIn_mem (zfNat_mem_omega k) hCm (dom_mem hEvm) hαm hrm hce.ord hce.rFun
    hce.dom_eq hce.rank_mem
    (fun t ht ↦ by
      rcases hce.node t ht with ⟨i, hi, j, hj, b, hb, hc, _⟩ | ⟨hc, ht', hr, _⟩ |
          ⟨hc, hall, _⟩
      · exact .inl ⟨i, hi, j, hj, b, hb, hc⟩
      · exact .inr (.inl ⟨hc, ht', hr⟩)
      · exact .inr (.inr ⟨hc, hall⟩))
    hdet
  have htr_c : ∀ β, ∀ t ∈ dom Ev, apply r' t = β →
      apply Ec t ∩ tuples W₀ X (zfNat k) = apply Ev t := by
    intro β; induction β using ZFSet.inductionOn with
    | h β ih =>
      intro t ht hβ
      have htc : t ∈ dom Ec := hdomc.symm ▸ ht
      rcases hce.node t ht with ⟨i, hi, j, hj, b, hb, hc, hE⟩ | ⟨hc, ht', hr, hE⟩ |
          ⟨hc, hall, hE⟩ <;>
      rcases hcec.node t htc with ⟨i', _, j', _, b', _, hc', hE'⟩ | ⟨hc', ht'', _, hE'⟩ |
          ⟨hc', hall', hE'⟩
      · obtain ⟨_, hq⟩ := ZFSet.pair_inj.mp (hdet t _ _ hc hc')
        obtain ⟨rfl, hq'⟩ := ZFSet.pair_inj.mp hq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq'
        rw [hE, hE']; ext z; simp only [ZFSet.mem_inter, cylSet, ZFSet.mem_sep]
        exact ⟨fun ⟨⟨_, h⟩, hz⟩ ↦ ⟨hz, h⟩,
          fun ⟨hz, h⟩ ↦ ⟨⟨tuples_sub_cantor hX₀ hXsub₀ _ (zfNat_mem_omega k) hz, h⟩, hz⟩⟩
      · exfalso; have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
          (hdet t _ _ hc' hc) ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
        simp [zfNat] at hm
      · exfalso; have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
          (hdet t _ _ hc' hc) ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
        have he : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
        exact ZFSet.notMem_empty _ (he ▸ ZFSet.mem_singleton.mpr rfl)
      · exfalso; have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
          (hdet t _ _ hc hc') ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
        simp [zfNat] at hm
      · rw [hE, hE']; ext z; simp only [ZFSet.mem_inter, CaptureTraces.mem_neg]
        have hih := ih _ (hβ ▸ hr) _ ht' rfl
        exact ⟨fun ⟨⟨_, hn⟩, hz⟩ ↦ ⟨hz, fun h ↦ hn (ZFSet.mem_inter.mp (hih.symm ▸ h)).1⟩,
          fun ⟨hz, hn⟩ ↦ ⟨⟨tuples_sub_cantor hX₀ hXsub₀ _ (zfNat_mem_omega k) hz,
            fun h ↦ hn (hih ▸ ZFSet.mem_inter.mpr ⟨h, hz⟩)⟩, hz⟩⟩
      · exfalso; have := zfNat_injective (hdet t _ _ hc hc'); omega
      · exfalso; have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
          (hdet t _ _ hc hc') ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
        have he : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
        exact ZFSet.notMem_empty _ (he ▸ ZFSet.mem_singleton.mpr rfl)
      · exfalso; have := zfNat_injective (hdet t _ _ hc' hc); omega
      · rw [hE, hE']; ext z; simp only [ZFSet.mem_inter, ZFSet.mem_sep]
        exact ⟨fun ⟨⟨_, m, hm, hzm⟩, hz⟩ ↦ ⟨hz, m, hm,
            (ih _ (hβ ▸ (hall m hm).2) _ (hall m hm).1 rfl) ▸ ZFSet.mem_inter.mpr ⟨hzm, hz⟩⟩,
          fun ⟨hz, m, hm, hzm⟩ ↦ ⟨⟨tuples_sub_cantor hX₀ hXsub₀ _ (zfNat_mem_omega k) hz,
            m, hm, (ZFSet.mem_inter.mp ((ih _ (hβ ▸ (hall m hm).2) _
              (hall m hm).1 rfl).symm ▸ hzm)).1⟩, hz⟩⟩
  exact ⟨apply Ec ∅, apply_mem hEcm (empty_mem W₀),
    ⟨hCsub, hdet, Ec, hEcm, α, hαm, r', hrm, hcec, hdomc.symm ▸ hd0, rfl⟩,
    by rw [htr_c _ ∅ hd0 rfl, hval]⟩

/-- Helper: `roProjImage` agrees on a stage cut when `S` and `Sj` agree below `j`. -/
private theorem stage_roProj_eq (S : RemapStageData s c P_tag δ)
    {j : ZFSet.{u}} (Sj : RemapStageData s c P_tag j) (hj : j ∈ δ)
    (hkinds : restrict S.kinds j = restrict Sj.kinds j)
    (hres : ∀ m, restrict (S.books m) j = restrict (Sj.books m) j)
    {n k : ℕ} {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀)
    {F₀ : Set ZFSet.{u}} (hF₀ : IsGeneric (S.iters n).poset F₀)
    (hF₀ro : roFilter (S.iters n).poset F₀ = G₀)
    {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁)
    {F₁ : Set ZFSet.{u}} (hF₁ : IsGeneric (S.iters (n + k)).poset F₁)
    (_hF₁ro : roFilter (S.iters (n + k)).poset F₁ = G₁)
    (hF₁_eq : roPreFilter (S.iters (n + k)).poset G₁ = F₁)
    (hproj : projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀)
    (hG₀j : IsGeneric (roPoset (Sj.iters n).poset)
      (roFilter (Sj.iters n).poset ((S.iters n).projFilter ((S.iters n).stage j hj) F₀)))
    (hG₁j : IsGeneric (roPoset (Sj.iters (n + k)).poset)
      (roFilter (Sj.iters (n + k)).poset
        ((S.iters (n + k)).projFilter ((S.iters (n + k)).stage j hj) F₁)))
    (hF₀j' : IsGeneric (Sj.iters n).poset
      ((S.iters n).projFilter ((S.iters n).stage j hj) F₀))
    (hF₁j' : IsGeneric (Sj.iters (n + k)).poset
      ((S.iters (n + k)).projFilter ((S.iters (n + k)).stage j hj) F₁)) :
    projImage (roPoset (Sj.iters n).poset) (roProjGraph (Sj.emb n k))
      (roFilter (Sj.iters (n + k)).poset
        ((S.iters (n + k)).projFilter ((S.iters (n + k)).stage j hj) F₁)) =
      roFilter (Sj.iters n).poset ((S.iters n).projFilter ((S.iters n).stage j hj) F₀) := by
  have _ := hG₀; have _ := hG₀j
  have hpeq_n := pair_stage_poset_eq_of_res (S.iters n) (Sj.iters n) hj (hres n)
  have hpeq_nk := pair_stage_poset_eq_of_res (S.iters (n + k)) (Sj.iters (n + k)) hj (hres (n + k))
  have hpre_full : (S.emb n k).preimage F₁ = F₀ := by
    have h1 := roProjImage_eq_roFilter_preimage (S.emb n k) hG₁
    rw [hproj] at h1
    have h2 := congrArg (roPreFilter (S.iters n).poset) h1
    have hpre_g : IsGeneric (S.iters n).poset ((S.emb n k).preimage F₁) :=
      (S.emb n k).preimage_isGeneric hF₁
    rw [hF₁_eq, roPreFilter_roFilter_eq hpre_g, ← hF₀ro, roPreFilter_roFilter_eq hF₀] at h2
    exact h2.symm
  have hpre_j : (Sj.emb n k).preimage
      ((S.iters (n + k)).projFilter ((S.iters (n + k)).stage j hj) F₁) =
      (S.iters n).projFilter ((S.iters n).stage j hj) F₀ := by
    have h1 := stage_preimage_eq (S := S) (Sj := Sj) hj hkinds hres n k (G := F₁)
    have hproj_sj : ∀ {x : ZFSet.{u}}, x ∈ (Sj.iters (n + k)).poset.P →
        (x ∈ (S.iters (n + k)).projFilter ((S.iters (n + k)).stage j hj) F₁ ↔ x ∈ F₁) :=
      fun hx ↦ pair_projFilter_mem_iff (S.iters (n + k)) hF₁ hj (by rw [hpeq_nk]; exact hx)
    have hpre_eq_def : (Sj.emb n k).preimage
        ((S.iters (n + k)).projFilter ((S.iters (n + k)).stage j hj) F₁) =
        (Sj.emb n k).preimage { q | q ∈ (Sj.iters (n + k)).poset.P ∧ q ∈ F₁ } := by
      ext p; constructor
      · rintro ⟨hpP, hq⟩
        have hqP : apply (Sj.emb n k).fn p ∈ (Sj.iters (n + k)).poset.P :=
          (Sj.emb n k).apply_mem_P hpP
        exact ⟨hpP, hqP, (hproj_sj hqP).mp (by
          change _ ∈ ((S.iters (n + k)).stage j hj).poset.P ∧ _
          exact ⟨by rw [hpeq_nk]; exact hqP, hq.2⟩)⟩
      · rintro ⟨hpP, hqP, hq⟩
        exact ⟨hpP, ((hproj_sj hqP).mpr hq)⟩
    rw [hpre_eq_def, h1]
    ext p; constructor
    · rintro ⟨hpP, hp_full⟩
      exact (pair_projFilter_mem_iff (S.iters n) hF₀ hj (by rw [hpeq_n]; exact hpP)).mpr
        (hpre_full ▸ hp_full)
    · intro hp
      have hpP : p ∈ (Sj.iters n).poset.P := hF₀j'.subset hp
      exact ⟨hpP, hpre_full.symm ▸
        (pair_projFilter_mem_iff (S.iters n) hF₀ hj (by rw [hpeq_n]; exact hpP)).mp hp⟩
  refine (roProjImage_eq_roFilter_preimage (Sj.emb n k) hG₁j).trans ?_
  have hF₁j_ro : roPreFilter (Sj.iters (n + k)).poset
      (roFilter (Sj.iters (n + k)).poset
        ((S.iters (n + k)).projFilter ((S.iters (n + k)).stage j hj) F₁)) =
      (S.iters (n + k)).projFilter ((S.iters (n + k)).stage j hj) F₁ :=
    roPreFilter_roFilter_eq hF₁j'
  rw [hF₁j_ro, hpre_j]

/-- `code_nonpos_false` at any uncountable-cofinality limit cut `δ` of `S`. -/
theorem code_nonpos_false_limit_uncountable_cof (S : RemapStageData s c P_tag δ)
    (Sj : ∀ j, ∀ _hj : j ∈ δ, RemapStageData s c P_tag j)
    (hkinds : ∀ j, ∀ hj : j ∈ δ, restrict S.kinds j = restrict (Sj j hj).kinds j)
    (hres : ∀ j, ∀ hj : j ∈ δ, ∀ m, restrict (S.books m) j = restrict ((Sj j hj).books m) j)
    (hcof : ∀ Z ∈ s.middle.carrier, Z ⊆ δ → IsCountableIn s.middle.carrier Z →
      ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j)
    (hnonpos_j : ∀ j, ∀ hj : j ∈ δ,
      ∀ (n k : ℕ) (G₀ : Set ZFSet.{u})
        (hG₀ : IsGeneric (roPoset ((Sj j hj).iters n).poset) G₀) (C B : ZFSet.{u}),
        C ∈ (s.middle.extend (roPoset ((Sj j hj).iters n).poset) hG₀).carrier →
        HasEval (s.middle.extend (roPoset ((Sj j hj).iters n).poset) hG₀).carrier
          c.X (zfNat k) C B →
        ¬ Positive (s.middle.extend (roPoset ((Sj j hj).iters n).poset) hG₀).carrier
          c.X (zfNat k) B →
        ∀ (G₁ : Set ZFSet.{u})
          (hG₁ : IsGeneric (roPoset ((Sj j hj).iters (n + k)).poset) G₁),
          projImage (roPoset ((Sj j hj).iters n).poset)
            (roProjGraph ((Sj j hj).emb n k)) G₁ = G₀ →
          ¬ evalCodeOn (s.middle.extend (roPoset ((Sj j hj).iters (n + k)).poset) hG₁).carrier
            k C (dropFirst n k (val G₁ (iterZName (Sj j hj) (n + k))))) :
    ∀ (n k : ℕ) (G₀ : Set ZFSet.{u})
      (hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀) (C B : ZFSet.{u}),
      C ∈ (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier →
      HasEval (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) C B →
      ¬ Positive (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) B →
      ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁),
        projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
        ¬ evalCodeOn (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier k C
          (dropFirst n k (val G₁ (iterZName S (n + k)))) := by
  intro n k G₀ hG₀ C B hCm hEv hnp G₁ hG₁ hproj hev
  let F₀ := roPreFilter (S.iters n).poset G₀
  obtain ⟨hF₀, hF₀ro, hCE₀⟩ := roPreFilter_generic hG₀
  let F₁ := roPreFilter (S.iters (n + k)).poset G₁
  obtain ⟨hF₁, hF₁ro, hCE₁⟩ := roPreFilter_generic hG₁
  have hXM : c.X ∈ s.middle.carrier := s.ground_sub c.mem_X
  have hCE₀' : (s.middle.extend (S.iters n).poset hF₀).carrier =
      (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier := hCE₀
  have hCE₁' : (s.middle.extend (S.iters (n + k)).poset hF₁).carrier =
      (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier := hCE₁
  have hCm_r : C ∈ (s.middle.extend (S.iters n).poset hF₀).carrier := hCE₀'.symm ▸ hCm
  have hEv_r : HasEval (s.middle.extend (S.iters n).poset hF₀).carrier c.X (zfNat k) C B := by
    have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
        V₁ = V₂ → HasEval V₁ c.X (zfNat k) C B → HasEval V₂ c.X (zfNat k) C B := by
      rintro _ _ _ _ rfl h; exact h
    exact aux hCE₀'.symm hEv
  obtain ⟨j, hj, hCj, hBj, hEvj⟩ :=
    stabilize_borel_eval_ground (S.iters n) (S.cccs n) hcof hF₀ hXM hCm_r hEv_r
  have hpeq_n := pair_stage_poset_eq_of_res (S.iters n) ((Sj j hj).iters n) hj (hres j hj n)
  have hpeq_nk := pair_stage_poset_eq_of_res (S.iters (n + k)) ((Sj j hj).iters (n + k))
    hj (hres j hj (n + k))
  let F₀j := (S.iters n).projFilter ((S.iters n).stage j hj) F₀
  have hF₀j := (S.iters n).projFilter_generic ((S.iters n).stage j hj)
    ((S.iters n).ord.isTransitive j hj) hF₀
  let F₁j := (S.iters (n + k)).projFilter ((S.iters (n + k)).stage j hj) F₁
  have hF₁j := (S.iters (n + k)).projFilter_generic ((S.iters (n + k)).stage j hj)
    ((S.iters (n + k)).ord.isTransitive j hj) hF₁
  have hF₀j' : IsGeneric ((Sj j hj).iters n).poset F₀j := hpeq_n ▸ hF₀j
  have hF₁j' : IsGeneric ((Sj j hj).iters (n + k)).poset F₁j := hpeq_nk ▸ hF₁j
  let G₀j := roFilter ((Sj j hj).iters n).poset F₀j
  let G₁j := roFilter ((Sj j hj).iters (n + k)).poset F₁j
  obtain ⟨hG₀j, hCE₀j⟩ := ro_generic_of hF₀j'
  obtain ⟨hG₁j, hCE₁j⟩ := ro_generic_of hF₁j'
  have hsub_n : (s.middle.extend ((S.iters n).stage j hj).poset hF₀j).carrier ⊆
      (s.middle.extend (S.iters n).poset hF₀).carrier :=
    pair_stage_carrier_sub (S.iters n) hF₀ hj
  have hMWnj : s.middle.carrier ⊆ (s.middle.extend ((S.iters n).stage j hj).poset hF₀j).carrier :=
    subset_genericExtension _ hF₀j.one_mem
  have hnpj : ¬ Positive (s.middle.extend ((S.iters n).stage j hj).poset hF₀j).carrier
      c.X (zfNat k) B := by
    rw [← positive_iff_submodel_of_ccc (S.cccs n) hF₀ hMWnj hsub_n hXM k]
    intro hp; apply hnp
    have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
        V₁ = V₂ → Positive V₁ c.X (zfNat k) B → Positive V₂ c.X (zfNat k) B := by
      rintro _ _ _ _ rfl h; exact h
    exact aux hCE₀' hp
  have hproj_j : projImage (roPoset ((Sj j hj).iters n).poset)
      (roProjGraph ((Sj j hj).emb n k)) G₁j = G₀j :=
    stage_roProj_eq S (Sj j hj) hj (hkinds j hj) (hres j hj) hG₀ hF₀ hF₀ro hG₁ hF₁ hF₁ro rfl
      hproj hG₀j hG₁j hF₀j' hF₁j'
  have hz_eq : val G₁j (iterZName (Sj j hj) (n + k)) = val G₁ (iterZName S (n + k)) := by
    have hF₁j_set : F₁j = { p | p ∈ ((Sj j hj).iters (n + k)).poset.P ∧ p ∈ F₁ } := by
      ext p; constructor
      · intro hp
        have hpP : p ∈ ((Sj j hj).iters (n + k)).poset.P := hF₁j'.subset hp
        exact ⟨hpP, (pair_projFilter_mem_iff (S.iters (n + k)) hF₁ hj
          (by rw [hpeq_nk]; exact hpP)).mp hp⟩
      · rintro ⟨hpP, hpF⟩
        exact (pair_projFilter_mem_iff (S.iters (n + k)) hF₁ hj
          (by rw [hpeq_nk]; exact hpP)).mpr hpF
    have h1 := val_iterZName_stage_eq (S := S) (Sj := Sj j hj) hj (n + k) (hres j hj (n + k))
      hF₁ (hF₁j_set ▸ hF₁j')
    have h2 : val G₁j (iterZName (Sj j hj) (n + k)) =
        val (roFilter ((Sj j hj).iters (n + k)).poset
          { p | p ∈ ((Sj j hj).iters (n + k)).poset.P ∧ p ∈ F₁ })
          (iterZName (Sj j hj) (n + k)) :=
      congrArg (fun F ↦ val (roFilter ((Sj j hj).iters (n + k)).poset F) _) hF₁j_set
    have h3 : val G₁ (iterZName S (n + k)) =
        val (roFilter (S.iters (n + k)).poset F₁) (iterZName S (n + k)) :=
      congrArg (fun F ↦ val F _) hF₁ro.symm
    exact h2.trans (h1.symm.trans h3.symm)
  have hsub_nk : (s.middle.extend (roPoset ((Sj j hj).iters (n + k)).poset) hG₁j).carrier ⊆
      (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier := by
    rw [← hCE₁', hCE₁j]
    exact pair_stage_carrier_sub (S.iters (n + k)) hF₁ hj
  have hCj_ro : C ∈ (s.middle.extend (roPoset ((Sj j hj).iters n).poset) hG₀j).carrier :=
    hCE₀j.symm ▸ hCj
  have hsub_0nk_j : (s.middle.extend (roPoset ((Sj j hj).iters n).poset) hG₀j).carrier ⊆
      (s.middle.extend (roPoset ((Sj j hj).iters (n + k)).poset) hG₁j).carrier := by
    have ⟨hK, hCE⟩ := quotient_generic_of_proj (hasProjection_roProj ((Sj j hj).emb n k)) hG₁j
    have hsub := subset_genericExtension
      (quotientPoset _ _ _ (hasProjection_roProj ((Sj j hj).emb n k))
        (projImage_generic (hasProjection_roProj ((Sj j hj).emb n k)) hG₁j)) hK.one_mem
    have hEq : (s.middle.extend (roPoset ((Sj j hj).iters n).poset) hG₀j).carrier =
        (s.middle.extend (roPoset ((Sj j hj).iters n).poset)
          (projImage_generic (hasProjection_roProj ((Sj j hj).emb n k)) hG₁j)).carrier := by
      have aux : ∀ {H' : Set ZFSet.{u}} (_hh : H' = G₀j)
          (h1g : IsGeneric (roPoset ((Sj j hj).iters n).poset) H')
          (h2g : IsGeneric (roPoset ((Sj j hj).iters n).poset) G₀j),
          (s.middle.extend (roPoset ((Sj j hj).iters n).poset) h2g).carrier =
            (s.middle.extend (roPoset ((Sj j hj).iters n).poset) h1g).carrier := by
        rintro _ rfl _ _; rfl
      exact aux hproj_j (projImage_generic (hasProjection_roProj ((Sj j hj).emb n k)) hG₁j) hG₀j
    exact fun x hx ↦ hCE ▸ hsub (hEq ▸ hx)
  have hEvj_ro : HasEval (s.middle.extend (roPoset ((Sj j hj).iters n).poset) hG₀j).carrier
      c.X (zfNat k) C B := by
    have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
        V₁ = V₂ → HasEval V₁ c.X (zfNat k) C B → HasEval V₂ c.X (zfNat k) C B := by
      rintro _ _ _ _ rfl h; exact h
    exact aux hCE₀j.symm hEvj
  have hnpj_ro : ¬ Positive (s.middle.extend (roPoset ((Sj j hj).iters n).poset) hG₀j).carrier
      c.X (zfNat k) B := by
    intro hp; apply hnpj
    have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
        V₁ = V₂ → Positive V₁ c.X (zfNat k) B → Positive V₂ c.X (zfNat k) B := by
      rintro _ _ _ _ rfl h; exact h
    exact aux hCE₀j hp
  have hMW₀j := subset_genericExtension _ hG₀j.one_mem
  have hXsub₀j : c.X ⊆
      cantorRealsIn (s.middle.extend (roPoset ((Sj j hj).iters n).poset) hG₀j).carrier :=
    fun z hz ↦ by
      obtain ⟨hzm, hzf⟩ := mem_cantorRealsIn.mp ((baseTowerLift s c).X_sub_cantor hz)
      exact mem_cantorRealsIn.mpr ⟨hMW₀j hzm, hzf⟩
  have hev_j : evalCodeOn (s.middle.extend (roPoset ((Sj j hj).iters (n + k)).poset) hG₁j).carrier
      k C (dropFirst n k (val G₁j (iterZName (Sj j hj) (n + k)))) := by
    let W₀j := (s.middle.extend (roPoset ((Sj j hj).iters n).poset) hG₀j).carrier
    obtain ⟨Bj_c, _, hEv_c, _⟩ :=
      hasEval_lift_to_cantor (W₀ := W₀j) (hMW₀j hXM) hXsub₀j hCj_ro hEvj_ro
    obtain ⟨Bnk_c, _, hEv_nk⟩ := hasEval_cantor_lift hsub_0nk_j hCj_ro hEv_c
    have hz_in_j : dropFirst n k (val G₁j (iterZName (Sj j hj) (n + k))) ∈
        tuples (s.middle.extend (roPoset ((Sj j hj).iters (n + k)).poset) hG₁j).carrier
          (cantorRealsIn (s.middle.extend (roPoset ((Sj j hj).iters (n + k)).poset) hG₁j).carrier)
          (zfNat k) := by
      have hzt := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (n + k))).mp
        (iterZName_mem_tuples (Sj j hj) (n + k) hG₁j)
      exact (mem_tuples cantorRealsIn_mem (zfNat_mem_omega k)).mpr
        (tuple_func fun i ↦ apply_mem_codomain hzt (zfNat_mem_iff.mpr (by omega)))
    exact (evalCodeOn_iff_of_sub_cantor hsub_nk (hsub_0nk_j hCj_ro) hEv_nk hz_in_j).mp
      (hz_eq.symm ▸ hev)
  exact hnonpos_j j hj n k G₀j hG₀j C B hCj_ro hEvj_ro hnpj_ro G₁j hG₁j hproj_j hev_j

set_option linter.longDeclaration false in
/-- `code_pos_mem_quotient` at any uncountable-cofinality limit cut `δ` of `S`. -/
theorem code_pos_mem_quotient_limit_uncountable_cof (S : RemapStageData s c P_tag δ)
    (Sj : ∀ j, ∀ _hj : j ∈ δ, RemapStageData s c P_tag j)
    (hkinds : ∀ j, ∀ hj : j ∈ δ, restrict S.kinds j = restrict (Sj j hj).kinds j)
    (hres : ∀ j, ∀ hj : j ∈ δ, ∀ m, restrict (S.books m) j = restrict ((Sj j hj).books m) j)
    (hcof : ∀ Z ∈ s.middle.carrier, Z ⊆ δ → IsCountableIn s.middle.carrier Z →
      ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j)
    (hpos_j : ∀ j, ∀ hj : j ∈ δ,
      ∀ (n k : ℕ) (G₀ : Set ZFSet.{u})
        (hG₀ : IsGeneric (roPoset ((Sj j hj).iters n).poset) G₀) (C B : ZFSet.{u}),
        C ∈ (s.middle.extend (roPoset ((Sj j hj).iters n).poset) hG₀).carrier →
        HasEval (s.middle.extend (roPoset ((Sj j hj).iters n).poset) hG₀).carrier
          c.X (zfNat k) C B →
        Positive (s.middle.extend (roPoset ((Sj j hj).iters n).poset) hG₀).carrier
          c.X (zfNat k) B →
        ∃ r ∈ quotientCarrier (roPoset ((Sj j hj).iters n).poset)
            (roPoset ((Sj j hj).iters (n + k)).poset)
            (roProjGraph ((Sj j hj).emb n k)) G₀,
          ∀ (G₁ : Set ZFSet.{u})
            (hG₁ : IsGeneric (roPoset ((Sj j hj).iters (n + k)).poset) G₁),
            r ∈ G₁ →
            projImage (roPoset ((Sj j hj).iters n).poset)
              (roProjGraph ((Sj j hj).emb n k)) G₁ = G₀ →
            evalCodeOn (s.middle.extend (roPoset ((Sj j hj).iters (n + k)).poset) hG₁).carrier
              k C (dropFirst n k (val G₁ (iterZName (Sj j hj) (n + k))))) :
    ∀ (n k : ℕ) (G₀ : Set ZFSet.{u})
      (hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀) (C B : ZFSet.{u}),
      C ∈ (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier →
      HasEval (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) C B →
      Positive (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) B →
      ∃ r ∈ quotientCarrier (roPoset (S.iters n).poset) (roPoset (S.iters (n + k)).poset)
          (roProjGraph (S.emb n k)) G₀,
        ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁),
          r ∈ G₁ →
          projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
          evalCodeOn (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier k C
            (dropFirst n k (val G₁ (iterZName S (n + k)))) := by
  intro n k G₀ hG₀ C B hCm hEv hpos
  let F₀ := roPreFilter (S.iters n).poset G₀
  obtain ⟨hF₀, hF₀ro, hCE₀⟩ := roPreFilter_generic hG₀
  have hXM : c.X ∈ s.middle.carrier := s.ground_sub c.mem_X
  have hCE₀' : (s.middle.extend (S.iters n).poset hF₀).carrier =
      (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier := hCE₀
  have hCm_r : C ∈ (s.middle.extend (S.iters n).poset hF₀).carrier := hCE₀'.symm ▸ hCm
  have hEv_r : HasEval (s.middle.extend (S.iters n).poset hF₀).carrier c.X (zfNat k) C B := by
    have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
        V₁ = V₂ → HasEval V₁ c.X (zfNat k) C B → HasEval V₂ c.X (zfNat k) C B := by
      rintro _ _ _ _ rfl h; exact h
    exact aux hCE₀'.symm hEv
  obtain ⟨j, hj, hCj, hBj, hEvj⟩ :=
    stabilize_borel_eval_ground (S.iters n) (S.cccs n) hcof hF₀ hXM hCm_r hEv_r
  have hpeq_n := pair_stage_poset_eq_of_res (S.iters n) ((Sj j hj).iters n) hj (hres j hj n)
  have hpeq_nk := pair_stage_poset_eq_of_res (S.iters (n + k)) ((Sj j hj).iters (n + k))
    hj (hres j hj (n + k))
  let F₀j := (S.iters n).projFilter ((S.iters n).stage j hj) F₀
  have hF₀j := (S.iters n).projFilter_generic ((S.iters n).stage j hj)
    ((S.iters n).ord.isTransitive j hj) hF₀
  have hF₀j' : IsGeneric ((Sj j hj).iters n).poset F₀j := hpeq_n ▸ hF₀j
  let G₀j := roFilter ((Sj j hj).iters n).poset F₀j
  obtain ⟨hG₀j, hCE₀j⟩ := ro_generic_of hF₀j'
  have hsub_n := pair_stage_carrier_sub (S.iters n) hF₀ hj
  have hMWnj := subset_genericExtension _ hF₀j.one_mem
  have hposj : Positive (s.middle.extend ((S.iters n).stage j hj).poset hF₀j).carrier
      c.X (zfNat k) B := by
    let Wnj := (s.middle.extend ((S.iters n).stage j hj).poset hF₀j).carrier
    have h := positive_iff_submodel_of_ccc (S.cccs n) hF₀ (W₁ := Wnj) hMWnj hsub_n hXM (B := B) k
    rw [← h]
    have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
        V₁ = V₂ → Positive V₁ c.X (zfNat k) B → Positive V₂ c.X (zfNat k) B := by
      rintro _ _ _ _ rfl h; exact h
    exact aux hCE₀'.symm hpos
  have hCj_ro : C ∈ (s.middle.extend (roPoset ((Sj j hj).iters n).poset) hG₀j).carrier :=
    hCE₀j.symm ▸ hCj
  have hEvj_ro : HasEval (s.middle.extend (roPoset ((Sj j hj).iters n).poset) hG₀j).carrier
      c.X (zfNat k) C B := by
    have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
        V₁ = V₂ → HasEval V₁ c.X (zfNat k) C B → HasEval V₂ c.X (zfNat k) C B := by
      rintro _ _ _ _ rfl h; exact h
    exact aux hCE₀j.symm hEvj
  have hposj_ro : Positive (s.middle.extend (roPoset ((Sj j hj).iters n).poset) hG₀j).carrier
      c.X (zfNat k) B := by
    have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
        V₁ = V₂ → Positive V₁ c.X (zfNat k) B → Positive V₂ c.X (zfNat k) B := by
      rintro _ _ _ _ rfl h; exact h
    exact aux hCE₀j.symm hposj
  obtain ⟨r_j, hrj_q, hforce_j⟩ := hpos_j j hj n k G₀j hG₀j C B hCj_ro hEvj_ro hposj_ro
  have hπj := hasProjection_roProj ((Sj j hj).emb n k)
  obtain ⟨hrj_ro, hAj_G₀j⟩ := (mem_quotientCarrier (hπ := hπj) hG₀j).mp hrj_q
  let A_j := apply (roProjGraph ((Sj j hj).emb n k)) r_j
  have hAj_ro : A_j ∈ (roPoset ((Sj j hj).iters n).poset).P :=
    apply_mem_codomain hπj.func hrj_ro
  let r := roClose (S.iters (n + k)).poset r_j
  have hrj_ro' : r_j ∈ (roPoset ((S.iters (n + k)).stage j hj).poset).P := hpeq_nk.symm ▸ hrj_ro
  have ⟨hr_ro, hr_iff⟩ := ro_proj_mem_iff_of_stage (S.iters (n + k)) hj hrj_ro'
  have hAj_ro' : A_j ∈ (roPoset ((S.iters n).stage j hj).poset).P := hpeq_n.symm ▸ hAj_ro
  have ⟨hA_ro, hA_iff⟩ := ro_proj_mem_iff_of_stage (S.iters n) hj hAj_ro'
  have hsub_jδ : j ⊆ δ := (S.iters n).ord.isTransitive j hj
  have hπ := hasProjection_roProj (S.emb n k)
  have hA_le_proj : (roPoset (S.iters n).poset).Le (roClose (S.iters n).poset A_j)
      (apply (roProjGraph (S.emb n k)) r) := by
    have hproj_ro := apply_mem_codomain hπ.func hr_ro
    refine roPoset_le.mpr ⟨hA_ro, hproj_ro, fun q hqA ↦ ?_⟩
    have hAj_sub_proj : A_j ⊆ apply (roProjGraph (S.emb n k)) r := fun p hpA ↦ by
      have hpP_j : p ∈ ((Sj j hj).iters n).poset.P := (mem_roCarrier.mp hAj_ro).2.1 hpA
      have hpP : p ∈ (S.iters n).poset.P := by
        obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpP_j
        exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono hsub_jδ)⟩
      rw [roProjGraph_apply (S.emb n k) hr_ro, mem_roProjFn]
      refine ⟨hpP, fun p' hp' hp'p ↦ ?_⟩
      obtain ⟨a', ha', u', hu', rfl⟩ := ZFSet.mem_prod.mp hp'
      have hcut_p' : ZFSet.pair a' (restrict u' j) ∈ ((Sj j hj).iters n).poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨ha',
          mem_pool.mpr ((mem_pool.mp hu').cut ((S.iters n).stage j hj).mem)⟩
      have hcut_le : ((Sj j hj).iters n).poset.Le (ZFSet.pair a' (restrict u' j)) p := by
        obtain ⟨a₀, ha₀, u₀, hu₀, rfl⟩ := ZFSet.mem_prod.mp hpP_j
        have hl := (S.iters n).le_iff.mp hp'p
        have hcut_eq_u₀ : restrict u₀ j = u₀ := (mem_pool.mp hu₀).cut_eq (fun _ z ↦ z)
        have hce := hl.2.2.2.2.2.cut (mem_pool.mp hu').fn (mem_pool.mp hu₀).fn
          ((S.iters n).ord.mem hj)
        rw [hcut_eq_u₀] at hce
        have hcongr := (pairExtends_congr
          (f := S.books n) (g := (Sj j hj).books n) fun l hl ↦ by
            have hlj : l ∈ j := (mem_pool.mp hu₀).bound hl
            have hl_b : ∀ {x}, ZFSet.pair l x ∈ S.books n ↔ ZFSet.pair l x ∈ (Sj j hj).books n :=
              fun {x} ↦ ⟨fun h ↦ (mem_restrict.mp (hres j hj n ▸ pair_mem_restrict.mpr ⟨h, hlj⟩)).1,
                fun h ↦ (mem_restrict.mp ((hres j hj n).symm ▸ pair_mem_restrict.mpr ⟨h, hlj⟩)).1⟩
            change ZFSet.sUnion (ZFSet.sep (fun y ↦ ZFSet.pair l y ∈ S.books n) (ran (S.books n))) =
              ZFSet.sUnion (ZFSet.sep (fun y ↦ ZFSet.pair l y ∈ (Sj j hj).books n)
                (ran ((Sj j hj).books n)))
            congr 1; ext y; simp only [ZFSet.mem_sep, mem_ran]
            exact ⟨fun ⟨_, h⟩ ↦ ⟨⟨l, hl_b.mp h⟩, hl_b.mp h⟩,
              fun ⟨_, h⟩ ↦ ⟨⟨l, hl_b.mpr h⟩, hl_b.mpr h⟩⟩).mp hce
        exact ((Sj j hj).iters n).le_iff.mpr
          ⟨ha', (ZFSet.pair_mem_prod.mp hcut_p').2,
           ha₀, hu₀, hl.2.2.2.2.1, hcongr⟩
      have hpA_fn : p ∈ roProjFn ((Sj j hj).emb n k) r_j := by
        rwa [← roProjGraph_apply ((Sj j hj).emb n k) hrj_ro]
      rw [mem_roProjFn] at hpA_fn
      obtain ⟨b, hb_rj, hcomp_j⟩ := hpA_fn.2 _ hcut_p' hcut_le
      have hb_P : b ∈ (S.iters (n + k)).poset.P := by
        obtain ⟨bb, hbb, bv, hbv, rfl⟩ := ZFSet.mem_prod.mp ((mem_roCarrier.mp hrj_ro).2.1 hb_rj)
        exact ZFSet.pair_mem_prod.mpr ⟨hbb, mem_pool.mpr ((mem_pool.mp hbv).mono hsub_jδ)⟩
      have hb_r : b ∈ r := mem_roClose.mpr ⟨hb_P, fun q' hq' hq'b ↦
        ⟨b, hb_rj, q', hq', (S.iters (n + k)).poset.le_refl q' hq', hq'b⟩⟩
      let emb_p' := apply (S.emb n k).fn (ZFSet.pair a' u')
      have hemb_P : emb_p' ∈ (S.iters (n + k)).poset.P := (S.emb n k).apply_mem_P hp'
      obtain ⟨ea, hea, eu, heu, hemb_eq⟩ := ZFSet.mem_prod.mp hemb_P
      obtain ⟨bb, hbb, bv, hbv, hb_eq⟩ := ZFSet.mem_prod.mp ((mem_roCarrier.mp hrj_ro).2.1 hb_rj)
      have hcut_emb : ZFSet.pair ea (restrict eu j) =
          apply ((Sj j hj).emb n k).fn (ZFSet.pair a' (restrict u' j)) := by
        cases k with
        | zero =>
          dsimp only [emb_p'] at hemb_eq
          rw [S.apply_emb_zero n hp'] at hemb_eq
          rw [(Sj j hj).apply_emb_zero n hcut_p']
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hemb_eq; rfl
        | succ k' =>
          have h1 := apply_remapGraph P_tag S.kinds_mem (n + 1) (S.iters n) (S.iters (n + (k' + 1)))
            (padRightEmbedLift s c n (k' + 1)) ha' hu'
          have h2 := apply_remapGraph P_tag (Sj j hj).kinds_mem (n + 1) ((Sj j hj).iters n)
            ((Sj j hj).iters (n + (k' + 1))) (padRightEmbedLift s c n (k' + 1)) ha'
            (ZFSet.pair_mem_prod.mp hcut_p').2
          have h1' : ZFSet.pair ea eu =
              ZFSet.pair (apply (padRightEmbedLift s c n (k' + 1)).fn a')
                (remapCondAt P_tag S.kinds (n + 1) u') := hemb_eq.symm.trans h1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1'
          refine (congrArg (ZFSet.pair _) ?_).trans h2.symm
          ext z; rw [mem_restrict, mem_remapCondAt (mem_pool.mp hu').fn,
            mem_remapCondAt (mem_pool.mp (ZFSet.pair_mem_prod.mp hcut_p').2).fn]
          have hkind_eq : ∀ {l}, l ∈ j →
              apply S.kinds l = apply (Sj j hj).kinds l := fun {l} hl ↦ by
            have hl_k : ∀ {x}, ZFSet.pair l x ∈ S.kinds ↔ ZFSet.pair l x ∈ (Sj j hj).kinds :=
              fun {x} ↦ ⟨fun h ↦ (mem_restrict.mp (hkinds j hj ▸ pair_mem_restrict.mpr ⟨h, hl⟩)).1,
                fun h ↦ (mem_restrict.mp ((hkinds j hj).symm ▸ pair_mem_restrict.mpr ⟨h, hl⟩)).1⟩
            change ZFSet.sUnion (ZFSet.sep (fun y ↦ ZFSet.pair l y ∈ S.kinds) (ran S.kinds)) =
              ZFSet.sUnion (ZFSet.sep (fun y ↦ ZFSet.pair l y ∈ (Sj j hj).kinds)
                (ran (Sj j hj).kinds))
            congr 1; ext y; simp only [ZFSet.mem_sep, mem_ran]
            exact ⟨fun ⟨_, h⟩ ↦ ⟨⟨l, hl_k.mp h⟩, hl_k.mp h⟩,
              fun ⟨_, h⟩ ↦ ⟨⟨l, hl_k.mpr h⟩, hl_k.mpr h⟩⟩
          constructor
          · rintro ⟨⟨l, e, hle, rfl⟩, l', hl', y, heq⟩
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
            exact ⟨l, e, pair_mem_restrict.mpr ⟨hle, hl'⟩,
              congrArg (ZFSet.pair l) (by unfold remapEntryAt; rw [hkind_eq hl'])⟩
          · rintro ⟨l, e, hle, rfl⟩
            obtain ⟨hle', l', hl'j, e', heq⟩ := mem_restrict.mp hle
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
            exact ⟨⟨l, e, hle', congrArg (ZFSet.pair l)
              (by unfold remapEntryAt; rw [hkind_eq hl'j])⟩, l, hl'j, _, rfl⟩
      have hcomp_full : (S.iters (n + k)).poset.Compat emb_p' b := by
        rw [hemb_eq, hb_eq]
        refine (S.iters (n + k)).compat_of_prefix_compat hj hea hbb (mem_pool.mp heu)
          ((mem_pool.mp hbv).mono hsub_jδ)
          (fun l _ _ hlj _ h2 ↦ (hlj ((mem_pool.mp hbv).bound
            (Filling.pair_mem_pairSep.mp h2).1)).elim) ?_
        rw [hcut_emb, (mem_pool.mp hbv).cut_eq (fun _ z ↦ z), ← hb_eq]
        exact (show ∀ {P₁ P₂ : ForcingPoset s.middle.carrier} {a b : ZFSet.{u}},
          P₁ = P₂ → P₁.Compat a b → P₂.Compat a b from by rintro _ _ _ _ rfl h; exact h)
          hpeq_nk.symm hcomp_j
      exact ⟨b, hb_r, hcomp_full⟩
    -- Regular-open closure property: `A_j ⊆ proj` implies `roClose A_j ⊆ proj`.
    obtain ⟨hqP, hq_d⟩ := mem_roClose.mp hqA
    exact (mem_roCarrier.mp hproj_ro).2.2.2 q hqP fun q' hq' hq'q ↦ by
      obtain ⟨a, haA, z, hz, hzq', hza⟩ := hq_d q' hq' hq'q
      exact ⟨a, hAj_sub_proj haA, z, hz, hzq', hza⟩
  have hA_in_G₀ : roClose (S.iters n).poset A_j ∈ G₀ := by
    rw [show G₀ = roFilter (S.iters n).poset F₀ from hF₀ro.symm]
    have h1 : A_j ∈ roFilter ((S.iters n).stage j hj).poset
        ((S.iters n).projFilter ((S.iters n).stage j hj) F₀) :=
      (show ∀ {P₁ P₂ : ForcingPoset s.middle.carrier} {F : Set ZFSet.{u}} {A : ZFSet.{u}},
        P₁ = P₂ → A ∈ roFilter P₁ F → A ∈ roFilter P₂ F from by rintro _ _ _ _ rfl h; exact h)
        hpeq_n.symm hAj_G₀j
    exact (hA_iff F₀ hF₀).mpr h1
  have hr_q : r ∈ quotientCarrier (roPoset (S.iters n).poset) (roPoset (S.iters (n + k)).poset)
      (roProjGraph (S.emb n k)) G₀ :=
    (mem_quotientCarrier (hπ := hπ) hG₀).mpr ⟨hr_ro,
      hG₀.upward hA_in_G₀ (apply_mem_codomain hπ.func hr_ro) hA_le_proj⟩
  refine ⟨r, hr_q, fun G₁ hG₁ hrG₁ hproj ↦ ?_⟩
  let F₁ := roPreFilter (S.iters (n + k)).poset G₁
  obtain ⟨hF₁, hF₁ro, hCE₁⟩ := roPreFilter_generic hG₁
  have hCE₁' : (s.middle.extend (S.iters (n + k)).poset hF₁).carrier =
      (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier := hCE₁
  let F₁j := (S.iters (n + k)).projFilter ((S.iters (n + k)).stage j hj) F₁
  have hF₁j := (S.iters (n + k)).projFilter_generic ((S.iters (n + k)).stage j hj)
    ((S.iters (n + k)).ord.isTransitive j hj) hF₁
  have hF₁j' : IsGeneric ((Sj j hj).iters (n + k)).poset F₁j := hpeq_nk ▸ hF₁j
  let G₁j := roFilter ((Sj j hj).iters (n + k)).poset F₁j
  obtain ⟨hG₁j, hCE₁j⟩ := ro_generic_of hF₁j'
  have hrj_G₁j : r_j ∈ G₁j := by
    have hr_roF : r ∈ roFilter (S.iters (n + k)).poset F₁ := by rwa [hF₁ro]
    exact (show ∀ {P₁ P₂ : ForcingPoset s.middle.carrier} {F : Set ZFSet.{u}} {x : ZFSet.{u}},
      P₁ = P₂ → x ∈ roFilter P₁ F → x ∈ roFilter P₂ F from by rintro _ _ _ _ rfl h; exact h)
      hpeq_nk ((hr_iff F₁ hF₁).mp hr_roF)
  have hproj_j := stage_roProj_eq S (Sj j hj) hj (hkinds j hj) (hres j hj) hG₀ hF₀ hF₀ro
    hG₁ hF₁ hF₁ro rfl hproj hG₀j hG₁j hF₀j' hF₁j'
  have hev_j := hforce_j G₁j hG₁j hrj_G₁j hproj_j
  have hsub_nk : (s.middle.extend (roPoset ((Sj j hj).iters (n + k)).poset) hG₁j).carrier ⊆
      (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier := by
    rw [← hCE₁', hCE₁j]; exact pair_stage_carrier_sub (S.iters (n + k)) hF₁ hj
  have hsub_0nk_j : (s.middle.extend (roPoset ((Sj j hj).iters n).poset) hG₀j).carrier ⊆
      (s.middle.extend (roPoset ((Sj j hj).iters (n + k)).poset) hG₁j).carrier := by
    have ⟨hK, hCE⟩ := quotient_generic_of_proj hπj hG₁j
    have hsub := subset_genericExtension
      (quotientPoset _ _ _ hπj (projImage_generic hπj hG₁j)) hK.one_mem
    have hEq : (s.middle.extend (roPoset ((Sj j hj).iters n).poset) hG₀j).carrier =
        (s.middle.extend (roPoset ((Sj j hj).iters n).poset)
          (projImage_generic hπj hG₁j)).carrier := by
      have aux : ∀ {H' : Set ZFSet.{u}} (_hh : H' = G₀j)
          (h1g : IsGeneric (roPoset ((Sj j hj).iters n).poset) H')
          (h2g : IsGeneric (roPoset ((Sj j hj).iters n).poset) G₀j),
          (s.middle.extend (roPoset ((Sj j hj).iters n).poset) h2g).carrier =
            (s.middle.extend (roPoset ((Sj j hj).iters n).poset) h1g).carrier := by
        rintro _ rfl _ _; rfl
      exact aux hproj_j (projImage_generic hπj hG₁j) hG₀j
    exact fun x hx ↦ hCE ▸ hsub (hEq ▸ hx)
  have hMW₀j := subset_genericExtension _ hG₀j.one_mem
  have hXsub₀j : c.X ⊆
      cantorRealsIn (s.middle.extend (roPoset ((Sj j hj).iters n).poset) hG₀j).carrier :=
    fun z hz ↦ by
      obtain ⟨hzm, hzf⟩ := mem_cantorRealsIn.mp ((baseTowerLift s c).X_sub_cantor hz)
      exact mem_cantorRealsIn.mpr ⟨hMW₀j hzm, hzf⟩
  let W₀j := (s.middle.extend (roPoset ((Sj j hj).iters n).poset) hG₀j).carrier
  obtain ⟨Bj_c, _, hEv_c, _⟩ :=
    hasEval_lift_to_cantor (W₀ := W₀j) (hMW₀j hXM) hXsub₀j hCj_ro hEvj_ro
  obtain ⟨Bnk_c, _, hEv_nk⟩ := hasEval_cantor_lift hsub_0nk_j hCj_ro hEv_c
  have hz_eq : val G₁j (iterZName (Sj j hj) (n + k)) = val G₁ (iterZName S (n + k)) := by
    have hF₁j_set : F₁j = { p | p ∈ ((Sj j hj).iters (n + k)).poset.P ∧ p ∈ F₁ } := by
      ext p; constructor
      · intro hp
        have hpP : p ∈ ((Sj j hj).iters (n + k)).poset.P := hF₁j'.subset hp
        exact ⟨hpP, (pair_projFilter_mem_iff (S.iters (n + k)) hF₁ hj
          (by rw [hpeq_nk]; exact hpP)).mp hp⟩
      · rintro ⟨hpP, hpF⟩
        exact (pair_projFilter_mem_iff (S.iters (n + k)) hF₁ hj
          (by rw [hpeq_nk]; exact hpP)).mpr hpF
    have h1 := val_iterZName_stage_eq (S := S) (Sj := Sj j hj) hj (n + k) (hres j hj (n + k))
      hF₁ (hF₁j_set ▸ hF₁j')
    have h2 : val G₁j (iterZName (Sj j hj) (n + k)) =
        val (roFilter ((Sj j hj).iters (n + k)).poset
          { p | p ∈ ((Sj j hj).iters (n + k)).poset.P ∧ p ∈ F₁ })
          (iterZName (Sj j hj) (n + k)) :=
      congrArg (fun F ↦ val (roFilter ((Sj j hj).iters (n + k)).poset F) _) hF₁j_set
    have h3 : val G₁ (iterZName S (n + k)) =
        val (roFilter (S.iters (n + k)).poset F₁) (iterZName S (n + k)) :=
      congrArg (fun F ↦ val F _) hF₁ro.symm
    exact h2.trans (h1.symm.trans h3.symm)
  have hz_in_j : dropFirst n k (val G₁j (iterZName (Sj j hj) (n + k))) ∈
      tuples (s.middle.extend (roPoset ((Sj j hj).iters (n + k)).poset) hG₁j).carrier
        (cantorRealsIn (s.middle.extend (roPoset ((Sj j hj).iters (n + k)).poset) hG₁j).carrier)
        (zfNat k) := by
    have hzt := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (n + k))).mp
      (iterZName_mem_tuples (Sj j hj) (n + k) hG₁j)
    exact (mem_tuples cantorRealsIn_mem (zfNat_mem_omega k)).mpr
      (tuple_func fun i ↦ apply_mem_codomain hzt (zfNat_mem_iff.mpr (by omega)))
  rw [← hz_eq]
  exact (evalCodeOn_iff_of_sub_cantor hsub_nk (hsub_0nk_j hCj_ro) hEv_nk hz_in_j).mpr hev_j

/-- `read_cond` at any uncountable-cofinality limit cut `δ` of `S`. -/
theorem read_cond_limit_uncountable_cof (S : RemapStageData s c P_tag δ)
    (Sj : ∀ j, ∀ _hj : j ∈ δ, RemapStageData s c P_tag j)
    (hkinds : ∀ j, ∀ hj : j ∈ δ, restrict S.kinds j = restrict (Sj j hj).kinds j)
    (hres : ∀ j, ∀ hj : j ∈ δ, ∀ m, restrict (S.books m) j = restrict ((Sj j hj).books m) j)
    (hcof : ∀ Z ∈ s.middle.carrier, Z ⊆ δ → IsCountableIn s.middle.carrier Z →
      ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j)
    (hread_j : ∀ j, ∀ hj : j ∈ δ, ∀ (n : ℕ), 0 < n → ∀ (q : ZFSet.{u}),
      q ∈ (roPoset ((Sj j hj).iters n).poset).P → ∀ (G₀ : Set ZFSet.{u})
      (hG₀ : IsGeneric (roPoset ((Sj j hj).iters 0).poset) G₀),
      ∃ C ∈ (s.middle.extend (roPoset ((Sj j hj).iters 0).poset) hG₀).carrier,
        C ⊆ codeBase (zfNat n) ∧
        (∃ B ∈ (s.middle.extend (roPoset ((Sj j hj).iters 0).poset) hG₀).carrier,
          HasEval (s.middle.extend (roPoset ((Sj j hj).iters 0).poset) hG₀).carrier
            (cantorRealsIn (s.middle.extend (roPoset ((Sj j hj).iters 0).poset) hG₀).carrier)
            (zfNat n) C B) ∧
        ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (roPoset ((Sj j hj).iters n).poset) G),
          projImage (roPoset ((Sj j hj).iters 0).poset) (roProjGraph ((Sj j hj).emb 0 n)) G = G₀ →
          (q ∈ G ↔ evalCodeOn (s.middle.extend (roPoset ((Sj j hj).iters n).poset) hG).carrier n C
            (val G (iterZName (Sj j hj) n)))) :
    ∀ (n : ℕ), 0 < n → ∀ (q : ZFSet.{u}),
      q ∈ (roPoset (S.iters n).poset).P → ∀ (G₀ : Set ZFSet.{u})
      (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀),
      ∃ C ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
        C ⊆ codeBase (zfNat n) ∧
        (∃ B ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
          HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
            (cantorRealsIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
            (zfNat n) C B) ∧
        ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (roPoset (S.iters n).poset) G),
          projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) G = G₀ →
          (q ∈ G ↔ evalCodeOn (s.middle.extend (roPoset (S.iters n).poset) hG).carrier n C
            (val G (iterZName S n))) := by
  intro n hn q hq G₀ hG₀
  obtain ⟨j, hj, q_j, hqj_ro, hq_iff⟩ :=
    exists_ro_cut_of_ccc_hcof (S.iters n) (S.cccs n) hcof hq
  let F₀ := roPreFilter (S.iters 0).poset G₀
  obtain ⟨hF₀, hF₀ro, hCE₀⟩ := roPreFilter_generic hG₀
  have hpeq_0 := pair_stage_poset_eq_of_res (S.iters 0) ((Sj j hj).iters 0) hj (hres j hj 0)
  have hpeq_n := pair_stage_poset_eq_of_res (S.iters n) ((Sj j hj).iters n) hj (hres j hj n)
  let F₀j := (S.iters 0).projFilter ((S.iters 0).stage j hj) F₀
  have hF₀j := (S.iters 0).projFilter_generic ((S.iters 0).stage j hj)
    ((S.iters 0).ord.isTransitive j hj) hF₀
  have hF₀j' : IsGeneric ((Sj j hj).iters 0).poset F₀j := hpeq_0 ▸ hF₀j
  let G₀j := roFilter ((Sj j hj).iters 0).poset F₀j
  obtain ⟨hG₀j, hCE₀j⟩ := ro_generic_of hF₀j'
  obtain ⟨C, hCj, hCsub, ⟨Bj, hBjm, hEvj⟩, hiff_j⟩ :=
    hread_j j hj n hn q_j (hpeq_n ▸ hqj_ro) G₀j hG₀j
  have hsub_0 : (s.middle.extend (roPoset ((Sj j hj).iters 0).poset) hG₀j).carrier ⊆
      (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier := by
    rw [← hCE₀, hCE₀j]; exact pair_stage_carrier_sub (S.iters 0) hF₀ hj
  obtain ⟨B₀, hB₀m, hEv₀⟩ := hasEval_cantor_lift hsub_0 hCj hEvj
  refine ⟨C, hsub_0 hCj, hCsub, ⟨B₀, hB₀m, hEv₀⟩, fun G hG hproj ↦ ?_⟩
  let F := roPreFilter (S.iters n).poset G
  obtain ⟨hF, hFro, hCE⟩ := roPreFilter_generic hG
  let Fj := (S.iters n).projFilter ((S.iters n).stage j hj) F
  have hFj := (S.iters n).projFilter_generic ((S.iters n).stage j hj)
    ((S.iters n).ord.isTransitive j hj) hF
  have hFj' : IsGeneric ((Sj j hj).iters n).poset Fj := hpeq_n ▸ hFj
  let Gj := roFilter ((Sj j hj).iters n).poset Fj
  obtain ⟨hGj, hCEj⟩ := ro_generic_of hFj'
  have hq_G : q ∈ G ↔ q_j ∈ Gj := by
    have heqG : G = roFilter (S.iters n).poset F := hFro.symm
    have h1 := hq_iff F hF
    rw [← heqG] at h1
    have h2 : q_j ∈ roFilter ((S.iters n).stage j hj).poset Fj ↔ q_j ∈ Gj :=
      (show ∀ {P₁ P₂ : ForcingPoset s.middle.carrier} {F : Set ZFSet.{u}} {x : ZFSet.{u}},
        P₁ = P₂ → (x ∈ roFilter P₁ F ↔ x ∈ roFilter P₂ F) from by rintro _ _ _ _ rfl; exact Iff.rfl)
        hpeq_n
    exact h1.trans h2
  have hproj_j : projImage (roPoset ((Sj j hj).iters 0).poset)
      (roProjGraph ((Sj j hj).emb 0 n)) Gj = G₀j := by
    have h0n : 0 + n = n := Nat.zero_add n
    have haux : ∀ m (hm : m = 0 + n)
        (hGm : IsGeneric (roPoset (S.iters m).poset) G)
        (hFm : IsGeneric (S.iters m).poset F),
        roFilter (S.iters m).poset F = G →
        roPreFilter (S.iters m).poset G = F →
        projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) G = G₀ →
        projImage (roPoset ((Sj j hj).iters 0).poset) (roProjGraph ((Sj j hj).emb 0 n))
          (roFilter ((Sj j hj).iters m).poset
            ((S.iters m).projFilter ((S.iters m).stage j hj) F)) = G₀j := by
      rintro _ rfl hGm hFm hFmr hFmeq hpm
      have hp_eq_m := pair_stage_poset_eq_of_res (S.iters (0 + n)) ((Sj j hj).iters (0 + n))
        hj (hres j hj (0 + n))
      let hFm_j : IsGeneric ((Sj j hj).iters (0 + n)).poset
          ((S.iters (0 + n)).projFilter ((S.iters (0 + n)).stage j hj) F) :=
        hp_eq_m ▸ (S.iters (0 + n)).projFilter_generic _
          ((S.iters (0 + n)).ord.isTransitive j hj) hFm
      obtain ⟨hGm_j, _⟩ := ro_generic_of hFm_j
      exact stage_roProj_eq S (Sj j hj) hj (hkinds j hj) (hres j hj) hG₀ hF₀ hF₀ro
        hGm hFm hFmr hFmeq hpm hG₀j hGm_j hF₀j' hFm_j
    exact haux n h0n.symm hG hF hFro rfl hproj
  have hz_eq : val Gj (iterZName (Sj j hj) n) = val G (iterZName S n) := by
    have hFj_set : Fj = { p | p ∈ ((Sj j hj).iters n).poset.P ∧ p ∈ F } := by
      ext p; constructor
      · intro hp
        have hpP : p ∈ ((Sj j hj).iters n).poset.P := hFj'.subset hp
        exact ⟨hpP, (pair_projFilter_mem_iff (S.iters n) hF hj
          (by rw [hpeq_n]; exact hpP)).mp hp⟩
      · rintro ⟨hpP, hpF⟩
        exact (pair_projFilter_mem_iff (S.iters n) hF hj (by rw [hpeq_n]; exact hpP)).mpr hpF
    have h1 := val_iterZName_stage_eq (S := S) (Sj := Sj j hj) hj n (hres j hj n) hF
      (hFj_set ▸ hFj')
    have h2 : val Gj (iterZName (Sj j hj) n) =
        val (roFilter ((Sj j hj).iters n).poset { p | p ∈ ((Sj j hj).iters n).poset.P ∧ p ∈ F })
          (iterZName (Sj j hj) n) :=
      congrArg (fun F' ↦ val (roFilter ((Sj j hj).iters n).poset F') _) hFj_set
    have h3 : val G (iterZName S n) = val (roFilter (S.iters n).poset F) (iterZName S n) :=
      congrArg (fun F' ↦ val F' _) hFro.symm
    exact h2.trans (h1.symm.trans h3.symm)
  have hsub_n : (s.middle.extend (roPoset ((Sj j hj).iters n).poset) hGj).carrier ⊆
      (s.middle.extend (roPoset (S.iters n).poset) hG).carrier := by
    rw [← hCE, hCEj]; exact pair_stage_carrier_sub (S.iters n) hF hj
  have hsub_0n_j : (s.middle.extend (roPoset ((Sj j hj).iters 0).poset) hG₀j).carrier ⊆
      (s.middle.extend (roPoset ((Sj j hj).iters n).poset) hGj).carrier := by
    have haux_sub : ∀ m (hm : m = 0 + n)
        (hGmj : IsGeneric (roPoset ((Sj j hj).iters m).poset) Gj),
        projImage (roPoset ((Sj j hj).iters 0).poset)
          (roProjGraph ((Sj j hj).emb 0 n)) Gj = G₀j →
        (s.middle.extend (roPoset ((Sj j hj).iters 0).poset) hG₀j).carrier ⊆
          (s.middle.extend (roPoset ((Sj j hj).iters m).poset) hGmj).carrier := by
      rintro _ rfl hGmj hpm
      have hπj := hasProjection_roProj ((Sj j hj).emb 0 n)
      obtain ⟨hK, hCEk⟩ := quotient_generic_of_proj hπj hGmj
      have hsub := subset_genericExtension
        (quotientPoset _ _ _ hπj (projImage_generic hπj hGmj)) hK.one_mem
      have hEq : (s.middle.extend (roPoset ((Sj j hj).iters 0).poset) hG₀j).carrier =
          (s.middle.extend (roPoset ((Sj j hj).iters 0).poset)
            (projImage_generic hπj hGmj)).carrier := by
        have aux : ∀ {H' : Set ZFSet.{u}} (_hh : H' = G₀j)
            (h1g : IsGeneric (roPoset ((Sj j hj).iters 0).poset) H')
            (h2g : IsGeneric (roPoset ((Sj j hj).iters 0).poset) G₀j),
            (s.middle.extend (roPoset ((Sj j hj).iters 0).poset) h2g).carrier =
              (s.middle.extend (roPoset ((Sj j hj).iters 0).poset) h1g).carrier := by
          rintro _ rfl _ _; rfl
        exact aux hpm (projImage_generic hπj hGmj) hG₀j
      exact fun x hx ↦ hCEk ▸ hsub (hEq ▸ hx)
    exact haux_sub n (Nat.zero_add n).symm hGj hproj_j
  obtain ⟨Bn, _, hEvn⟩ := hasEval_cantor_lift hsub_0n_j hCj hEvj
  have hz_in_j := iterZName_mem_tuples (Sj j hj) n hGj
  rw [hq_G, hiff_j Gj hGj hproj_j, ← hz_eq]
  exact (evalCodeOn_iff_of_sub_cantor hsub_n (hsub_0n_j hCj) hEvn hz_in_j).symm

/-- Finite-prefix padding of a `ZFSet` sequence with `∅`. -/
private def padEmpty (n : ℕ) (ρ : ℕ → ZFSet.{u}) (i : ℕ) : ZFSet.{u} :=
  if i < n then ρ i else ∅

/-- Definability of `Forces QP φ (ρ 0) (fun i ↦ padEmpty (n + 1) ρ (i + 1))`. -/
private theorem definable_forces_pad {W : CTM.{u}} (QP : ForcingPoset W.carrier)
    (φ : ZFFormula) (n : ℕ) :
    DefinablePred W.carrier fun ρ ↦ Forces QP φ (ρ 0) (fun i ↦ padEmpty (n + 1) ρ (i + 1)) := by
  obtain ⟨ψ, σ, hσM, hψ⟩ := definable_forces QP φ
  refine ⟨ψ.reindex (fun m ↦ if m % 2 = 0 then
      let k := m / 2
      if k < n + 1 then 2 * k else 2 * 0 + 1
    else 2 * (m / 2 + 1) + 1),
    envCons ∅ σ, fun i ↦ by cases i with | zero => exact empty_mem _ | succ j => exact hσM j,
    fun ρ hρ ↦ ?_⟩
  rw [realize_reindex]
  have hcomp : interleave ρ (envCons ∅ σ) ∘
      (fun m ↦ if m % 2 = 0 then
        let k := m / 2
        if k < n + 1 then 2 * k else 2 * 0 + 1
      else 2 * (m / 2 + 1) + 1) = interleave (padEmpty (n + 1) ρ) σ := by
    funext m
    by_cases hp : m % 2 = 0
    · have hm : m = 2 * (m / 2) := by omega
      have hpad : padEmpty (n + 1) ρ (m / 2) = if m / 2 < n + 1 then ρ (m / 2) else ∅ := rfl
      have hdiv : 2 * (m / 2) / 2 = m / 2 := by omega
      simp only [Function.comp_apply, hp, ↓reduceIte]
      rw [hm]; simp only [hdiv, interleave_even, hpad]
      by_cases hk : m / 2 < n + 1
      · simp only [hk, ↓reduceIte, interleave_even]
      · simp only [hk, ↓reduceIte, interleave_odd, envCons_zero]
    · have hm : m = 2 * (m / 2) + 1 := by omega
      have hdiv : (2 * (m / 2) + 1) / 2 = m / 2 := by omega
      simp only [Function.comp_apply, hp, ↓reduceIte]
      rw [hm]; simp only [hdiv, interleave_odd, envCons_succ]
  rw [hcomp]
  have hgM : ∀ i, padEmpty (n + 1) ρ i ∈ W.carrier := fun i ↦ by
    unfold padEmpty; split_ifs with h
    · exact hρ i
    · exact empty_mem _
  have heq0 : padEmpty (n + 1) ρ 0 = ρ 0 := by unfold padEmpty; simp
  simpa [heq0] using hψ (padEmpty (n + 1) ρ) hgM

set_option linter.longDeclaration false in
/-- Universal derivation of `TowerRO.read_tab` from `TowerRO.read_cond` on any
`RemapStageData`, via `Singular.select_rel` and `pointwiseEvalZFF`. -/
theorem read_tab_of_read_cond (S : RemapStageData s c P_tag δ)
    (hread_cond : ∀ (n : ℕ), 0 < n → ∀ (q : ZFSet.{u}),
      q ∈ (roPoset (S.iters n).poset).P → ∀ (G₀ : Set ZFSet.{u})
      (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀),
      ∃ C ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
        C ⊆ codeBase (zfNat n) ∧
        (∃ B ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
          HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
            (cantorRealsIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
            (zfNat n) C B) ∧
        ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (roPoset (S.iters n).poset) G),
          projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) G = G₀ →
          (q ∈ G ↔ evalCodeOn (s.middle.extend (roPoset (S.iters n).poset) hG).carrier n C
            (val G (iterZName S n)))) :
    ∀ (n : ℕ), 0 < n → ∀ (G₀ : Set ZFSet.{u})
      (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀),
      ∃ f_read ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
        ZFSet.IsFunc (roPoset (S.iters n).poset).P
          (powersetIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
            (codeBase (zfNat n))) f_read ∧
        (∀ q ∈ (roPoset (S.iters n).poset).P,
          ∃ B ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
            HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
              (cantorRealsIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
              (zfNat n) (apply f_read q) B) ∧
        ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (roPoset (S.iters n).poset) G),
          projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) G = G₀ →
          ∀ q ∈ (roPoset (S.iters n).poset).P, q ∈ G ↔
            evalCodeOn (s.middle.extend (roPoset (S.iters n).poset) hG).carrier n
              (apply f_read q) (val G (iterZName S n)) := by
  intro n hn G₀ hG₀
  have hmain : ∀ m (hm : m = 0 + n) (h0m : 0 < m),
      (∀ (q : ZFSet.{u}), q ∈ (roPoset (S.iters m).poset).P →
        ∃ C ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
          C ⊆ codeBase (zfNat m) ∧
          (∃ B ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
            HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
              (cantorRealsIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
              (zfNat m) C B) ∧
          ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (roPoset (S.iters m).poset) G),
            projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) G = G₀ →
            (q ∈ G ↔ evalCodeOn (s.middle.extend (roPoset (S.iters m).poset) hG).carrier m C
              (val G (iterZName S m)))) →
      ∃ f_read ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
        ZFSet.IsFunc (roPoset (S.iters m).poset).P
          (powersetIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
            (codeBase (zfNat m))) f_read ∧
        (∀ q ∈ (roPoset (S.iters m).poset).P,
          ∃ B ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
            HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
              (cantorRealsIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
              (zfNat m) (apply f_read q) B) ∧
        ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (roPoset (S.iters m).poset) G),
          projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) G = G₀ →
          ∀ q ∈ (roPoset (S.iters m).poset).P, q ∈ G ↔
            evalCodeOn (s.middle.extend (roPoset (S.iters m).poset) hG).carrier m
              (apply f_read q) (val G (iterZName S m)) := by
    rintro _ rfl h0m hrc_m
    let P := roPoset (S.iters 0).poset
    let Q := roPoset (S.iters (0 + n)).poset
    let π := roProjGraph (S.emb 0 n)
    let hπ : HasProjection P Q π := hasProjection_roProj (S.emb 0 n)
    let QP := quotientPoset P Q π hπ hG₀
    let W₀ := s.middle.extend P hG₀
    have hMW₀ : s.middle.carrier ⊆ W₀.carrier := subset_genericExtension P hG₀.one_mem
    have hcb_m : codeBase.{u} (zfNat (0 + n)) ∈ W₀.carrier :=
      codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + n)))
    let τ_z := restrictNameL QP.P (iterZName S (0 + n))
    have hτ_z_m : τ_z ∈ W₀.carrier :=
      restrictNameL_mem QP.P_mem (hMW₀ (iterZName_isName S (0 + n)).mem)
    have hτ_z_N : IsName QP.P τ_z := restrictNameL_isName
    let τ_G := ZFSet.sep (fun z ↦ ∃ p ∈ QP.P, z = ZFSet.pair (check QP.one p) p)
      (ZFSet.prod (RandomGuess.checks QP.one QP.P) QP.P)
    have hτ_G_m : τ_G ∈ W₀.carrier := by
      have hck : Definable2 W₀.carrier fun x y ↦ y = check QP.one x :=
        definable2_check (M := W₀.carrier) QP.one_mem
      have hpair : DefinablePred W₀.carrier fun ρ ↦
          ∃ p ∈ QP.P, ∃ cp ∈ W₀.carrier, cp = check QP.one p ∧ ρ 0 = ZFSet.pair cp p := by
        have hck' : DefinablePred W₀.carrier fun ρ ↦ ρ 0 = check QP.one (ρ 1) :=
          hck.reindex (fun | 0 => 1 | _ => 0)
        have heq_p : DefinablePred W₀.carrier fun ρ ↦ ρ 2 = ZFSet.pair (ρ 0) (ρ 1) := by zfdef
        exact DefinablePred.bex_const (TransitiveModel.trans (M := W₀.carrier)) QP.P_mem
          (DefinablePred.ex (hck'.and heq_p))
      exact sep_mem_of_definable (hpair.of_iff fun ρ _ ↦ by
        constructor
        · rintro ⟨p, hp, cp, _, rfl, he⟩; exact ⟨p, hp, he⟩
        · rintro ⟨p, hp, he⟩
          exact ⟨p, hp, check QP.one p,
            check_mem QP.one_mem (TransitiveModel.trans QP.P_mem hp), rfl, he⟩)
        (prod_mem (RandomGuess.checks_mem QP.one_mem QP.P_mem) QP.P_mem)
    have hτ_G_N : IsName QP.P τ_G := isName_iff.mpr fun z hz ↦ by
      obtain ⟨_, p, hp, rfl⟩ := ZFSet.mem_sep.mp hz
      exact ⟨check QP.one p, p, rfl, hp, isName_check QP.one_mem_P p⟩
    have hval_G : ∀ {K : Set ZFSet.{u}} (hK : IsGeneric QP K),
        ∀ q ∈ QP.P, q ∈ val K τ_G ↔ q ∈ K := fun hK q hq ↦ by
      rw [mem_val]; constructor
      · rintro ⟨σ, p, hsp, hpK, rfl⟩
        obtain ⟨_, p', _, he⟩ := ZFSet.mem_sep.mp hsp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        rwa [val_check hK.one_mem]
      · intro hqK
        exact ⟨check QP.one q, q, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨RandomGuess.mem_checks.mpr ⟨q, hq, rfl⟩, hq⟩, q, hq, rfl⟩,
          hqK, val_check hK.one_mem q⟩
    let envEval (C : ZFSet.{u}) : ℕ → ZFSet.{u} :=
      fun i ↦ padEmpty 8 (envCons ∅ (envCons (check QP.one C)
        (envCons (check QP.one (zfNat (0 + n))) (envCons τ_z
          (envCons (check QP.one (zfNat 0)) (envCons (check QP.one (zfNat 1))
            (envCons (check QP.one (zfNat 2))
              (fun _ ↦ check QP.one ZFSet.omega.{u})))))))) (i + 1)
    let envMem (q : ZFSet.{u}) : ℕ → ZFSet.{u} :=
      fun i ↦ padEmpty 3 (envCons ∅ (envCons (check QP.one q) (fun _ ↦ τ_G))) (i + 1)
    let Rel (q C : ZFSet.{u}) : Prop :=
      (∃ B ∈ W₀.carrier, HasEval W₀.carrier (cantorRealsIn W₀.carrier) (zfNat (0 + n)) C B) ∧
      ∀ r ∈ QP.P, Forces QP (.mem 0 1) r (envMem q) ↔ Forces QP pointwiseEvalZFF r (envEval C)
    have hRel_def : Definable2 W₀.carrier Rel := by
      have hhe : Definable2 W₀.carrier fun _ C ↦
          ∃ B ∈ W₀.carrier, HasEval W₀.carrier (cantorRealsIn W₀.carrier) (zfNat (0 + n)) C B := by
        have hnw : zfNat.{u} (0 + n) ∈ W₀.carrier :=
          TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + n))
        have hdef_ev := CaptureBorelStep.def_hasEval (V := W₀.carrier) cantorRealsIn_mem hnw
        have hPB : powersetIn W₀.carrier
            (tuples W₀.carrier (cantorRealsIn W₀.carrier) (zfNat (0 + n))) ∈ W₀.carrier :=
          powersetIn_mem (tuples_mem _ cantorRealsIn_mem _ hnw)
        exact (DefinablePred.bex_const (TransitiveModel.trans (M := W₀.carrier)) hPB
          (hdef_ev.reindex (fun | 0 => 2 | _ => 0))).of_iff fun ρ _ ↦
          ⟨fun ⟨B, hB, hE⟩ ↦
            ⟨B, (mem_powersetIn (tuples_mem _ cantorRealsIn_mem _ hnw)).mp hB |>.1, hE⟩,
           fun ⟨B, hBm, hE⟩ ↦ by
             have hBsub : B ⊆ tuples W₀.carrier (cantorRealsIn W₀.carrier) (zfNat (0 + n)) := by
               obtain ⟨_, _, E, hEm, _, _, _, _, hce, hroot, hval⟩ := hE
               rw [← hval]
               exact borel_sub cantorRealsIn_mem hnw
                 (IsCodeEval.borel cantorRealsIn_mem hnw hEm hce ∅ hroot)
             exact ⟨B, (mem_powersetIn (tuples_mem _ cantorRealsIn_mem _ hnw)).mpr ⟨hBm, hBsub⟩,
               hE⟩⟩
      have hf_ev := definable_forces_pad QP pointwiseEvalZFF 7
      have hf_mem := definable_forces_pad QP (.mem 0 1) 2
      have hck := definable2_check (M := W₀.carrier) QP.one_mem
      have hfev_d : Definable2 W₀.carrier fun r C ↦ Forces QP pointwiseEvalZFF r (envEval C) := by
        have h1 : Definable2 W₀.carrier fun r C ↦
            ∃ cC ∈ W₀.carrier, cC = check QP.one C ∧
            ∃ cn ∈ W₀.carrier, cn = check QP.one (zfNat (0 + n)) ∧
            ∃ c0 ∈ W₀.carrier, c0 = check QP.one (zfNat 0) ∧
            ∃ c1 ∈ W₀.carrier, c1 = check QP.one (zfNat 1) ∧
            ∃ c2 ∈ W₀.carrier, c2 = check QP.one (zfNat 2) ∧
            ∃ cw ∈ W₀.carrier, cw = check QP.one ZFSet.omega.{u} ∧
            ∃ tz ∈ W₀.carrier, tz = τ_z ∧
            Forces QP pointwiseEvalZFF r
              (fun i ↦ padEmpty 8 (envCons r (envCons cC (envCons cn (envCons tz
                (envCons c0 (envCons c1 (envCons c2 fun _ ↦ cw))))))) (i + 1)) := by
          have _ : zfNat.{u} (0 + n) ∈ W₀.carrier :=
            TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + n))
          have _ : zfNat.{u} 0 ∈ W₀.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
          have _ : zfNat.{u} 1 ∈ W₀.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
          have _ : zfNat.{u} 2 ∈ W₀.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
          have _ : ZFSet.omega.{u} ∈ W₀.carrier := omega_mem
          have _ := hτ_z_m
          have hF : DefinablePred W₀.carrier fun ρ ↦
              Forces QP pointwiseEvalZFF (ρ 7)
                (fun i ↦ padEmpty 8 (envCons (ρ 7) (envCons (ρ 6) (envCons (ρ 5) (envCons (ρ 0)
                  (envCons (ρ 4) (envCons (ρ 3) (envCons (ρ 2) fun _ ↦ ρ 1))))))) (i + 1)) :=
            (hf_ev.reindex (fun
              | 0 => 7 | 1 => 6 | 2 => 5 | 3 => 0 | 4 => 4 | 5 => 3 | 6 => 2 | _ => 1)).of_iff
              fun ρ _ ↦ iff_of_eq (congrArg (Forces QP pointwiseEvalZFF (ρ 7)) (funext fun i ↦ by
                match i with
                | 0 | 1 | 2 | 3 | 4 | 5 | 6 => simp [padEmpty]
                | k + 7 => simp [padEmpty]))
          zfdef [hck, hF]
        exact h1.of_iff fun ρ hρ ↦ by
          have heq : ∀ C, (fun i ↦ padEmpty 8 (envCons (ρ 0) (envCons (check QP.one C)
              (envCons (check QP.one (zfNat (0 + n))) (envCons τ_z
                (envCons (check QP.one (zfNat 0)) (envCons (check QP.one (zfNat 1))
                  (envCons (check QP.one (zfNat 2))
                    fun _ ↦ check QP.one ZFSet.omega.{u}))))))) (i + 1)) = envEval C :=
            fun C ↦ funext fun i ↦ by
              match i with
              | 0 | 1 | 2 | 3 | 4 | 5 | 6 => rfl
              | k + 7 => simp [padEmpty, envEval]
          constructor
          · rintro ⟨_, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl, h⟩
            rwa [heq (ρ 1)] at h
          · intro h
            refine ⟨_, check_mem QP.one_mem (hρ 1), rfl,
              _, check_mem QP.one_mem
                (TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + n))), rfl,
              _, check_mem QP.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 0)), rfl,
              _, check_mem QP.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 1)), rfl,
              _, check_mem QP.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)), rfl,
              _, check_mem QP.one_mem omega_mem, rfl, τ_z, hτ_z_m, rfl, ?_⟩
            rwa [heq (ρ 1)]
      have hfmem_d : Definable2 W₀.carrier fun r q ↦ Forces QP (.mem 0 1) r (envMem q) := by
        have h1 : Definable2 W₀.carrier fun r q ↦
            ∃ cq ∈ W₀.carrier, cq = check QP.one q ∧
            ∃ tg ∈ W₀.carrier, tg = τ_G ∧
            Forces QP (.mem 0 1) r
              (fun i ↦ padEmpty 3 (envCons r (envCons cq fun _ ↦ tg)) (i + 1)) := by
          have _ := hτ_G_m
          have hF : DefinablePred W₀.carrier fun ρ ↦
              Forces QP (.mem 0 1) (ρ 2)
                (fun i ↦ padEmpty 3 (envCons (ρ 2) (envCons (ρ 1) fun _ ↦ ρ 0)) (i + 1)) :=
            (hf_mem.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).of_iff fun ρ _ ↦
              iff_of_eq (congrArg (Forces QP (.mem 0 1) (ρ 2)) (funext fun i ↦ by
                match i with | 0 | 1 => simp [padEmpty] | k + 2 => simp [padEmpty]))
          zfdef [hck, hF]
        exact h1.of_iff fun ρ hρ ↦ by
          have heq : ∀ q, (fun i ↦ padEmpty 3 (envCons (ρ 0) (envCons (check QP.one q)
              fun _ ↦ τ_G)) (i + 1)) = envMem q :=
            fun q ↦ funext fun i ↦ by
              match i with | 0 | 1 => rfl | k + 2 => simp [padEmpty, envMem]
          constructor
          · rintro ⟨_, _, rfl, _, _, rfl, h⟩; rwa [heq (ρ 1)] at h
          · intro h
            refine ⟨_, check_mem QP.one_mem (hρ 1), rfl, τ_G, hτ_G_m, rfl, ?_⟩
            rwa [heq (ρ 1)]
      have hall : Definable2 W₀.carrier fun q C ↦
          ∀ r ∈ QP.P, Forces QP (.mem 0 1) r (envMem q) ↔
            Forces QP pointwiseEvalZFF r (envEval C) :=
        DefinablePred.ball_const (TransitiveModel.trans (M := W₀.carrier)) QP.P_mem
          ((hfmem_d.reindex (fun | 0 => 0 | _ => 1)).iff (hfev_d.reindex (fun | 0 => 0 | _ => 2)))
      exact hhe.and hall
    have htr_ev : ∀ {C B} (hCm : C ∈ W₀.carrier)
        (hEv : HasEval W₀.carrier (cantorRealsIn W₀.carrier) (zfNat (0 + n)) C B)
        (K : Set ZFSet.{u}) (hK : IsGeneric QP K),
        let hK_Q := (generic_of_quotientPoset_generic hπ hG₀ hK).choose
        Realize (W₀.extend QP hK).carrier pointwiseEvalZFF (val K ∘ envEval C) ↔
          evalCodeOn (s.middle.extend Q hK_Q).carrier (0 + n) C (val K (iterZName S (0 + n))) := by
      intro C B hCm hEv K hK
      have hK_Q := generic_of_quotientPoset_generic hπ hG₀ hK
      have hCE : (W₀.extend QP hK).carrier = (s.middle.extend Q hK_Q.choose).carrier :=
        hK_Q.choose_spec.2
      have hsubK : W₀.carrier ⊆ (W₀.extend QP hK).carrier := subset_genericExtension QP hK.one_mem
      have hCW_k : C ∈ (W₀.extend QP hK).carrier := hsubK hCm
      have hzv : val K τ_z = val K (iterZName S (0 + n)) := val_restrictNameL hK.subset
      have hz_mem : val K (iterZName S (0 + n)) ∈
          tuples (W₀.extend QP hK).carrier (cantorRealsIn (W₀.extend QP hK).carrier)
            (zfNat (0 + n)) := by
        have h := iterZName_mem_tuples S (0 + n) hK_Q.choose
        have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
            V₁ = V₂ → ∀ {z}, z ∈ tuples V₁ (cantorRealsIn V₁) (zfNat (0 + n)) →
              z ∈ tuples V₂ (cantorRealsIn V₂) (zfNat (0 + n)) := by
          rintro _ _ _ _ rfl _ hz; exact hz
        exact aux hCE.symm h
      have hval_eq : (val K ∘ envEval C) =
          envCons C (envCons (zfNat (0 + n)) (envCons (val K (iterZName S (0 + n)))
            (envCons (zfNat 0) (envCons (zfNat 1) (envCons (zfNat 2)
              (envCons ZFSet.omega.{u} (fun _ ↦ ∅))))))) := by
        funext i; match i with
        | 0 => simp [envEval, padEmpty, val_check hK.one_mem]
        | 1 => simp [envEval, padEmpty, val_check hK.one_mem]
        | 2 => simp [envEval, padEmpty, hzv]
        | 3 => simp [envEval, padEmpty, val_check hK.one_mem]
        | 4 => simp [envEval, padEmpty, val_check hK.one_mem]
        | 5 => simp [envEval, padEmpty, val_check hK.one_mem]
        | 6 => simp [envEval, padEmpty, val_check hK.one_mem]
        | _ + 7 =>
          simp only [envEval, padEmpty]
          exact ZFSet.ext fun z ↦
            ⟨fun h ↦ by
                obtain ⟨_, _, h', _, _⟩ := mem_val.mp h
                exact (ZFSet.notMem_empty _ h').elim,
             fun h ↦ (ZFSet.notMem_empty z h).elim⟩
      rw [hval_eq, realize_pointwiseEvalZFF hCW_k hz_mem]
      obtain ⟨BW, _, hEvW⟩ := hasEval_cantor_lift hsubK hCm hEv
      have hiff := (evalCodeOn_iff_pointwiseEvalRk hEvW hz_mem).symm
      refine hiff.trans ?_
      have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
          V₁ = V₂ → ∀ (z : ZFSet.{u}), evalCodeOn V₁ (0 + n) C z ↔ evalCodeOn V₂ (0 + n) C z := by
        rintro _ _ _ _ rfl _; exact Iff.rfl
      exact aux hCE _
    have htr_mem : ∀ {q} (_hq : q ∈ Q.P) (K : Set ZFSet.{u}) (hK : IsGeneric QP K),
        Realize (W₀.extend QP hK).carrier (.mem 0 1) (val K ∘ envMem q) ↔ q ∈ K := by
      intro q _hq K hK
      have hval_eq : (val K ∘ envMem q) 0 = q ∧ (val K ∘ envMem q) 1 = val K τ_G :=
        ⟨by simp [envMem, padEmpty, val_check hK.one_mem], by simp [envMem, padEmpty]⟩
      change (val K ∘ envMem q) 0 ∈ (val K ∘ envMem q) 1 ↔ q ∈ K
      rw [hval_eq.1, hval_eq.2]
      by_cases hqQP : q ∈ QP.P
      · exact hval_G hK q hqQP
      · constructor
        · intro hm
          obtain ⟨_, p, hsp, _, heq⟩ := mem_val.mp hm
          obtain ⟨_, p', hp', he⟩ := ZFSet.mem_sep.mp hsp
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          rw [val_check hK.one_mem] at heq; subst heq; exact (hqQP hp').elim
        · intro hqK; exact (hqQP (hK.subset hqK)).elim
    have hRel_ex : ∀ q ∈ Q.P, ∃ C ∈ powersetIn W₀.carrier (codeBase (zfNat (0 + n))), Rel q C := by
      intro q hq
      obtain ⟨C, hCm, hCsub, ⟨B, hBm, hEv⟩, hiff_q⟩ := hrc_m q hq
      refine ⟨C, (mem_powersetIn hcb_m).mpr ⟨hCm, hCsub⟩, ⟨B, hBm, hEv⟩, fun r hr ↦ ?_⟩
      have hρ1M : ∀ i, envMem q i ∈ W₀.carrier := fun
        | 0 => check_mem QP.one_mem (TransitiveModel.trans (hMW₀ Q.P_mem) hq) | 1 => hτ_G_m
        | _ + 2 => empty_mem _
      have hρ1N : ∀ i, IsName QP.P (envMem q i) := fun
        | 0 => isName_check QP.one_mem_P q | 1 => hτ_G_N
        | _ + 2 => isName_iff.mpr fun _ h ↦ (ZFSet.notMem_empty _ h).elim
      have hρ2M : ∀ i, envEval C i ∈ W₀.carrier := fun
        | 0 => check_mem QP.one_mem hCm
        | 1 => check_mem QP.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + n)))
        | 2 => hτ_z_m
        | 3 => check_mem QP.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))
        | 4 => check_mem QP.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))
        | 5 => check_mem QP.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))
        | 6 => check_mem QP.one_mem omega_mem
        | _ + 7 => empty_mem _
      have hρ2N : ∀ i, IsName QP.P (envEval C i) := fun
        | 0 => isName_check QP.one_mem_P C | 1 => isName_check QP.one_mem_P (zfNat (0 + n))
        | 2 => hτ_z_N | 3 => isName_check QP.one_mem_P (zfNat 0)
        | 4 => isName_check QP.one_mem_P (zfNat 1) | 5 => isName_check QP.one_mem_P (zfNat 2)
        | 6 => isName_check QP.one_mem_P ZFSet.omega.{u}
        | _ + 7 => isName_iff.mpr fun _ h ↦ (ZFSet.notMem_empty _ h).elim
      rw [forces_iff_forall_generic W₀ QP (.mem 0 1) hr hρ1M hρ1N,
        forces_iff_forall_generic W₀ QP pointwiseEvalZFF hr hρ2M hρ2N]
      refine forall_congr' fun K ↦ imp_congr_right fun hK ↦ imp_congr_right fun _ ↦ ?_
      have hK_Q := generic_of_quotientPoset_generic hπ hG₀ hK
      have h1 := htr_mem hq K hK
      have h2 := htr_ev hCm hEv K hK
      exact h1.trans ((hiff_q K hK_Q.choose hK_Q.choose_spec.1).trans h2.symm)
    obtain ⟨f_read, hfm, hff, hfS⟩ :=
      Singular.select_rel (hMW₀ Q.P_mem) (powersetIn_mem hcb_m) hRel_def hRel_ex
    refine ⟨f_read, hfm, hff, fun q hq ↦
      (hfS q (apply f_read q) (pair_apply_mem (isFunction_of_isFunc hff)
        ((dom_eq_of_isFunc hff).symm ▸ hq))).1,
      fun G hG hproj q hq ↦ ?_⟩
    let C := apply f_read q
    have hCp := apply_mem_codomain hff hq
    have hCm := ((mem_powersetIn hcb_m).mp hCp).1
    obtain ⟨⟨B, _, hEv⟩, hfeq⟩ :=
      hfS q C (pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hq))
    have ⟨hK, _⟩ := quotient_generic_of_proj hπ hG
    have hK' : IsGeneric QP G := by
      have aux : ∀ {H' : Set ZFSet.{u}} (_hh : H' = G₀)
          (h1g : IsGeneric P H') (h2g : IsGeneric P G₀),
          IsGeneric (quotientPoset P Q π hπ h1g) G → IsGeneric (quotientPoset P Q π hπ h2g) G := by
        rintro _ rfl h1g h2g hk; cases Subsingleton.elim h1g h2g; exact hk
      exact aux hproj (projImage_generic hπ hG) hG₀ hK
    have hρ1M : ∀ i, envMem q i ∈ W₀.carrier := fun
      | 0 => check_mem QP.one_mem (TransitiveModel.trans (hMW₀ Q.P_mem) hq) | 1 => hτ_G_m
      | _ + 2 => empty_mem _
    have hρ1N : ∀ i, IsName QP.P (envMem q i) := fun
      | 0 => isName_check QP.one_mem_P q | 1 => hτ_G_N
      | _ + 2 => isName_iff.mpr fun _ h ↦ (ZFSet.notMem_empty _ h).elim
    have hρ2M : ∀ i, envEval C i ∈ W₀.carrier := fun
      | 0 => check_mem QP.one_mem hCm
      | 1 => check_mem QP.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + n)))
      | 2 => hτ_z_m
      | 3 => check_mem QP.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))
      | 4 => check_mem QP.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))
      | 5 => check_mem QP.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))
      | 6 => check_mem QP.one_mem omega_mem
      | _ + 7 => empty_mem _
    have hρ2N : ∀ i, IsName QP.P (envEval C i) := fun
      | 0 => isName_check QP.one_mem_P C | 1 => isName_check QP.one_mem_P (zfNat (0 + n))
      | 2 => hτ_z_N | 3 => isName_check QP.one_mem_P (zfNat 0)
      | 4 => isName_check QP.one_mem_P (zfNat 1) | 5 => isName_check QP.one_mem_P (zfNat 2)
      | 6 => isName_check QP.one_mem_P ZFSet.omega.{u}
      | _ + 7 => isName_iff.mpr fun _ h ↦ (ZFSet.notMem_empty _ h).elim
    rw [← htr_mem hq G hK', show Realize (W₀.extend QP hK').carrier (.mem 0 1) (val G ∘ envMem q) ↔
      ∃ r ∈ G, Forces QP (.mem 0 1) r (envMem q) from truth_lemma hK' (.mem 0 1) hρ1M hρ1N]
    have heq_f : (∃ r ∈ G, Forces QP (.mem 0 1) r (envMem q)) ↔
        (∃ r ∈ G, Forces QP pointwiseEvalZFF r (envEval C)) :=
      exists_congr fun r ↦ and_congr_right fun hr ↦ hfeq r (hK'.subset hr)
    rw [heq_f, ← truth_lemma hK' pointwiseEvalZFF hρ2M hρ2N]
    exact htr_ev hCm hEv G hK'
  exact hmain n (Nat.zero_add n).symm hn fun q hq ↦ hread_cond n hn q hq G₀ hG₀

/-- Complete `TowerRO S` at any uncountable-cofinality limit cut `δ` of `S`. -/
@[nolint defsWithUnderscore]
def towerRO_limit_uncountable_cof (S : RemapStageData s c P_tag δ)
    (Sj : ∀ j, ∀ _hj : j ∈ δ, RemapStageData s c P_tag j)
    (Rj : ∀ j, ∀ hj : j ∈ δ, TowerRO (Sj j hj))
    (hkinds : ∀ j, ∀ hj : j ∈ δ, restrict S.kinds j = restrict (Sj j hj).kinds j)
    (hres : ∀ j, ∀ hj : j ∈ δ, ∀ m, restrict (S.books m) j = restrict ((Sj j hj).books m) j)
    (hcof : ∀ Z ∈ s.middle.carrier, Z ⊆ δ → IsCountableIn s.middle.carrier Z →
      ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j) :
    TowerRO S :=
  let hnp := code_nonpos_false_limit_uncountable_cof S Sj hkinds hres hcof
    (fun j hj ↦ (Rj j hj).code_nonpos_false)
  let hpq := code_pos_mem_quotient_limit_uncountable_cof S Sj hkinds hres hcof
    (fun j hj ↦ (Rj j hj).code_pos_mem_quotient)
  let hrc := read_cond_limit_uncountable_cof S Sj hkinds hres hcof
    (fun j hj ↦ (Rj j hj).read_cond)
  { quotient := towerRO_quotient_of_code_laws S hnp hpq
    code_nonpos_false := hnp
    code_pos_mem_quotient := hpq
    read_cond := hrc
    read_tab := read_tab_of_read_cond S hrc }

/-! ### 5. `IndExtState.limit_uncountable_cof` -/

/-- Uncountable-cofinality limit step on `IndExtState`. -/
@[nolint defsWithUnderscore]
def IndExtState.limit_uncountable_cof (S : RemapStageData s c P_tag δ)
    (params : ZFSet.{u}) (hparams : params ∈ s.middle.carrier)
    (stj : ∀ j, ∀ _hj : j ∈ δ, IndExtState s c P_tag j θ)
    (hstage_eq : ∀ j, ∀ hj : j ∈ δ,
      restrict S.kinds j = restrict (stj j hj).stage.kinds j ∧
      ∀ m, restrict (S.books m) j = restrict ((stj j hj).stage.books m) j)
    (hcof : ∀ Z ∈ s.middle.carrier, Z ⊆ δ → IsCountableIn s.middle.carrier Z →
      ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j)
    (hind_ext : HasIndExt S params θ) :
    IndExtState s c P_tag δ θ where
  stage := S
  params := params
  params_mem := hparams
  towerRO := towerRO_limit_uncountable_cof S (fun j hj ↦ (stj j hj).stage)
    (fun j hj ↦ (stj j hj).towerRO) (fun j hj ↦ (hstage_eq j hj).1)
    (fun j hj ↦ (hstage_eq j hj).2) hcof
  hasPosExt := hasPosExt_limit_uncountable_cof S hcof fun j hj G hG ↦ by
    have hpeq := pair_stage_poset_eq_of_res (S.iters 0) ((stj j hj).stage.iters 0) hj
      ((hstage_eq j hj).2 0)
    have hGj : IsGeneric ((stj j hj).stage.iters 0).poset G := hpeq ▸ hG
    exact (stj j hj).hasPosExt G hGj
  sections := sections_limit_uncountable_cof S hcof fun j hj G hG ↦ by
    have hpeq := pair_stage_poset_eq_of_res (S.iters 0) ((stj j hj).stage.iters 0) hj
      ((hstage_eq j hj).2 0)
    have hGj : IsGeneric ((stj j hj).stage.iters 0).poset G := hpeq ▸ hG
    exact (stj j hj).sections G hGj
  localizes := localizes_limit_uncountable_cof S hcof fun j hj G hG ↦ by
    have hpeq := pair_stage_poset_eq_of_res (S.iters 0) ((stj j hj).stage.iters 0) hj
      ((hstage_eq j hj).2 0)
    have hGj : IsGeneric ((stj j hj).stage.iters 0).poset G := hpeq ▸ hG
    exact (stj j hj).localizes G hGj
  ind_ext := hind_ext

end TopologyByExample.Forcing.CaptureWideModels

