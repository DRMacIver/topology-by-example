/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.IndependentSplitting.NewBranch
import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# The covering property after a stage which adds new reals

Let `α < ω₂` be a limit stage of a finite support iteration of `σ`-centred posets, at which new
reals are added. Then the covering property holds in `V_{α+1}` for the data along each pair of
subsets of `ω₁` in `V_α`, provided that it holds in `V_α` for the pairs which belong to an earlier
limit stage.

If all initial segments of the pair belong to earlier limit stages and the pair does not, then the
levels are unbounded in `α`, and the covering property holds in `V_α`. If some initial segment does
not belong to an earlier limit stage, then the data are given by the new reals from this point on.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.Book CccPrecaliber
open TopologyByExample.Forcing (mem_aleph1In_trans)

variable {M : CTM.{u}} {U : BookFrame M} {B : Book M U} {G : Set ZFSet.{u}}
  {α β a s r d c e h h' δ n g : ZFSet.{u}}

/-! ### The set of data -/

/-- The set which codes the data along the branch `(s, r)`. -/
noncomputable def dataSet (M : CTM.{u}) (d c g s r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun δ n ↦ ¬(DataAt M d c g (s ∩ δ) (r ∩ δ) δ n ↔ δ ∈ s))
    (aleph1In M.carrier) ZFSet.omega

theorem isDataSet_dataSet : IsDataSet M d c g s r (dataSet M d c g s r) := fun _ hδ _ hn ↦
  pair_mem_pairSep.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hδ, hn, h⟩⟩

section Definable

variable {N : Set ZFSet.{u}} [TransitiveModel N]

theorem definable_dataAt (hN : M.carrier ⊆ N) (hg : g ∈ N) (hd : d ∈ N) (hc : c ∈ N) (hs : s ∈ N)
    (hr : r ∈ N) : Definable2 N (fun δ n ↦ DataAt M d c g (s ∩ δ) (r ∩ δ) δ n) := by
  have h1 := definable_lives_inter hN hg hs
  have h2 := definable_lives_inter hN hg hr
  have h3 := hN (aleph1In_mem (M := M.carrier))
  have h4 := hN (aleph2In_mem (M := M.carrier))
  have h5 := hN (cohen_mem (N := M.carrier))
  have h6 := definable_isLim (N := N)
  have h7 := one_mem N
  unfold DataAt IsLevel BitAt
  generalize aleph1In M.carrier = O, aleph2In M.carrier = A, cohen M.carrier = Q at *
  tvdef [h1, h2, h6]

theorem dataSet_mem (hN : M.carrier ⊆ N) (hg : g ∈ N) (hd : d ∈ N) (hc : c ∈ N) (hs : s ∈ N)
    (hr : r ∈ N) : dataSet M d c g s r ∈ N := by
  have h1 := definable_dataAt hN hg hd hc hs hr
  exact pairSep_mem (by tvdef [h1]) (hN aleph1In_mem) omega_mem

/-- The covering property depends only on the values of the coded sets of numbers. -/
theorem coveringIn_congr {O : ZFSet.{u}} (hO : aleph1In N = O)
    (h1 : ∀ δ ∈ O, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair δ n ∈ h ↔ ZFSet.pair δ n ∈ h')
    (hc : StationaryCoveringIn N e h) : StationaryCoveringIn N e h' := by
  subst hO
  intro S hS hSs
  obtain ⟨F, hF, hw⟩ := hc S hS hSs
  refine ⟨F, hF, fun β hβ ↦ ?_⟩
  obtain ⟨T, hT, hTS, hcov⟩ := hw β hβ
  refine ⟨T, hT, hTS, ?_⟩
  have hTO := subset_of_mem_finSubsetsIn aleph1In_mem hT
  intro W hW hβW
  have hst {γ : ZFSet.{u}} (hγ : γ ∈ aleph1In N) :
      Hits (· ∈ ·) (idx e) (fun γ n ↦ ZFSet.pair γ (zfNat n) ∈ h') W γ ↔
        Hits (· ∈ ·) (idx e) (fun γ n ↦ ZFSet.pair γ (zfNat n) ∈ h) W γ := by
    unfold Hits
    simp only [h1 γ hγ _ (zfNat_mem_omega _)]
  exact (hcov W ⟨hW.subset, fun γ hγ h2 ↦ hW.mem_of_hits γ hγ ((hst hγ).mpr h2)⟩ hβW).imp_right
    fun ⟨γ, hγ, h2⟩ ↦ ⟨γ, hγ, (hst (hTO hγ)).mpr h2⟩

end Definable

/-- The data do not depend on the stage in which they are computed. -/
theorem dataSet_eq (hG : IsGeneric (B.poset B.index_top) G) (hβ : B.Index β)
    (hs : s ⊆ aleph1In M.carrier) (hr : r ⊆ aleph1In M.carrier)
    (h : ∀ δ ∈ aleph1In M.carrier, ∃ a ∈ β, IsLevel M (gs (G := G) B.index_top) a (s ∩ δ) (r ∩ δ)) :
    dataSet M d c (gs (G := G) hβ) s r = dataSet M d c (gs (G := G) B.index_top) s r := by
  ext z
  refine ZFSet.mem_pairSep.trans (Iff.trans ?_ ZFSet.mem_pairSep.symm)
  refine exists_congr fun δ ↦ and_congr_right fun hδ ↦ exists_congr fun n ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  obtain ⟨a, ha, hl⟩ := h δ hδ
  have ha' := B.index_of_mem hβ ha
  rw [dataAt_iff hG hβ ha ((isLevel_congr hG hβ ha' (B.subset_of_mem hβ ha) (inter_sub hs)
    (inter_sub hr)).mpr hl), dataAt_iff hG B.index_top (B.index_subset hβ ha) hl]

/-- The pairs of initial segments of members of a limit stage have levels up to this stage. -/
theorem exists_isLevel_inter (hG : IsGeneric (B.poset B.index_top) G) (ha : B.Index a)
    (hl : IsLim a) (hs : s ⊆ aleph1In M.carrier) (hr : r ⊆ aleph1In M.carrier)
    (hsa : s ∈ St hG ha) (hra : r ∈ St hG ha) (hδ : δ ∈ aleph1In M.carrier) :
    ∃ b ∈ insert a a, IsLevel M (gs (G := G) B.index_top) b (s ∩ δ) (r ∩ δ) := by
  have hδN := ground_subset hG ha (trans aleph1In_mem hδ)
  obtain ⟨b, -, hb, h⟩ := exists_isLevel hG ha hl (inter_sub hs) (inter_sub hr)
    (inter_mem hsa hδN) (inter_mem hra hδN)
  exact ⟨b, ZFSet.mem_insert_iff.mpr hb.symm, h⟩

/-- The data along a pair from a limit stage belong to the next stage. -/
theorem dataSet_mem_succ (hG : IsGeneric (B.poset B.index_top) G) (hd : IsBlocks M.carrier d)
    (hc : IsCohenCode M c U.frame.W) (ha : a ∈ aleph2In M.carrier) (hl : IsLim a)
    (hs : s ⊆ aleph1In M.carrier) (hr : r ⊆ aleph1In M.carrier)
    (hsa : s ∈ St hG (B.index_lt ha)) (hra : r ∈ St hG (B.index_lt ha)) :
    dataSet M d c (gs (G := G) B.index_top) s r ∈ St hG (B.index_succ ha) := by
  have hi := B.index_succ ha
  have hN := ground_subset hG hi
  have hm := st_mono hG hi (B.index_lt ha) fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  rw [← dataSet_eq hG hi hs hr fun δ hδ ↦
    exists_isLevel_inter hG (B.index_lt ha) hl hs hr hsa hra hδ]
  exact dataSet_mem hN (gs_mem hG hi) (hN hd.mem) (hN hc.mem) (hm hsa) (hm hra)

/-! ### The new stage -/

/-- Blocks remain blocks in a larger model with the same `ω₁`. -/
theorem IsBlocks.up {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
    (hd : IsBlocks N d) (hN : N ⊆ N') (h : aleph1In N' = aleph1In N) : IsBlocks N' d :=
  ⟨hN hd.mem, h.symm ▸ hd.func, hd.inj⟩

theorem cohen_eq {N : Set ZFSet.{u}} [TransitiveModel N] (h : aleph1In N = aleph1In M.carrier) :
    cohen N = cohen M.carrier := by
  ext p
  rw [mem_cohen, mem_cohen, h]

/-- The next stage as an extension by finite partial functions. -/
theorem isGenExt_cohen [Book.Ccc B]
    (hG : IsGeneric (B.poset B.index_top) G) (hc : IsCohenCode M c U.frame.W)
    (hα : α ∈ aleph2In M.carrier) (hg : B.Good α) (hC : CohenAt B c hα) :
    ∃ H, IsGenExt (St hG (B.index_lt hα)) (St hG (B.index_succ hα))
      (cohen (St hG (B.index_lt hα))) (cohenLe (St hG (B.index_lt hα))) H ∧
      (∃ X ∈ St hG (B.index_succ hα), ∀ p, p ∈ X ↔ p ∈ H) ∧
        ∀ (d : ZFSet.{u}), IsBlocks M.carrier d → ∀ δ ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega.{u},
          (Bit H (place d δ n) {∅} ↔ BitAt M d c (gs (G := G) B.index_top) α δ n) := by
  have hl := B.index_lt hα
  have hi := B.index_succ hα
  have ht := B.index_top
  have hX := isGenExt_step hG hα hg
  have hN := ground_subset hG hl
  have he := cohen_eq (M := M) (aleph1_st hG hl)
  have hK := res_gen hG hl
  have hQ := cohen_mem (N := St hG hl)
  have hrel := hC _ hK
  refine ⟨_, hX.of_copy (Q := cohen (St hG hl)) (L := cohenLe (St hG hl)) hQ
    cohenLe_mem (hN hc.mem) (he ▸ hc.total) (he ▸ hc.surj) fun ξ hξ η hη p hp q hq h1 h2 ↦ ?_,
      ?_, fun d hd δ hδ n hn ↦ ?_⟩
  · rw [hrel ξ hξ η hη p (he ▸ hp) q (he ▸ hq) h1 h2, pair_mem_cohenLe]
    exact ⟨fun h ↦ ⟨hp, hq, h⟩, fun h ↦ h.2.2⟩
  · obtain ⟨X, hX', hXm⟩ := exists_filter_step hG hα
    have hQ' := hX.subset_model hQ
    have hc' := hX.subset_model (hN hc.mem)
    refine ⟨ZFSet.sep (fun q ↦ ∃ ξ ∈ X, ZFSet.pair ξ q ∈ c) (cohen (St hG hl)),
      sep_mem_of_definable (by tvdef) hQ', fun p ↦ ZFSet.mem_sep.trans ?_⟩
    exact and_congr_right fun _ ↦ exists_congr fun ξ ↦ and_congr_left fun _ ↦ hXm ξ
  · have hpl := (hd.pair_iff hδ (natural_mem_slot hn) (ξ := place d δ n)).mpr rfl
    have hpm := hd.place_mem hδ (natural_mem_slot hn)
    constructor
    · rintro ⟨q, ⟨hq, w, ⟨hw, p, hp, hpd, hαp, hrw⟩, hwq⟩, hj⟩
      obtain ⟨h1, h2⟩ := dom_apply_label hi hpd hαp
      obtain ⟨q', hq', h3⟩ := hc.total _ h1
      exact ⟨p, (mem_gs hG ht).mpr ⟨hp, hG.subset hp⟩, _, U.upper h1, q', hq', h2, h3, _, hpm, hpl,
        (hrel _ h1 w hw q' hq' q (he ▸ hq) h3 hwq).mp hrw hj⟩
    · rintro ⟨p, hp, w, -, q, hq, h1, hwq, ξ, -, h2, hj⟩
      obtain rfl := (hd.pair_iff hδ (natural_mem_slot hn)).mp h2
      have hp' := restrict_mem_res ht hi (B.index_subset hi) hG ((mem_gs hG ht).mp hp).1
      have h3 : ZFSet.pair α w ∈ restrict p (insert α α) :=
        mem_restrict.mpr ⟨h1, α, ZFSet.mem_insert _ _, w, rfl⟩
      have hw : w ∈ U.frame.W :=
        (ZFSet.pair_mem_prod.mp (((U.frame.mem_conds (B.index_mem hi)).mp hp'.2).2.1 h3)).2
      refine ⟨q, ⟨he.symm ▸ hq, w, ⟨hw, _, hp'.1, hp'.2, mem_dom.mpr ⟨w, h3⟩, ?_⟩, hwq⟩, hj⟩
      rw [apply_eq hi hp'.2 h3]
      exact (hrel w hw w hw q hq q hq hwq hwq).mpr fun _ h ↦ h

/-- At the first limit stage containing a pair of branches the levels of their initial
segments are either cofinal below the stage or eventually constant at the stage. -/
theorem initial_levels [Book.Ccc B] (hG : IsGeneric (B.poset B.index_top) G)
    (hα : α ∈ aleph2In M.carrier) (hl : IsLim α)
    (hnb : ∀ a, ∀ ha : a ∈ aleph2In M.carrier, a ∈ α → NoBranchAt hG ha)
    (hs : s ⊆ aleph1In M.carrier) (hr : r ⊆ aleph1In M.carrier)
    (hsα : s ∈ St hG (B.index_lt hα)) (hrα : r ∈ St hG (B.index_lt hα))
    (hA : ¬ ∃ (a : ZFSet.{u}) (ha : a ∈ α), IsLim a ∧
      s ∈ St hG (B.index_of_mem (B.index_lt hα) ha) ∧
      r ∈ St hG (B.index_of_mem (B.index_lt hα) ha)) :
    (∀ δ ∈ aleph1In M.carrier, ∃ a ∈ α, IsLevel M (gs (G := G) B.index_top) a
      (s ∩ δ) (r ∩ δ)) ∧
    (∀ ξ ∈ α, ∃ δ ∈ aleph1In M.carrier, ∀ a ∈ α, IsLevel M (gs (G := G) B.index_top) a
      (s ∩ δ) (r ∩ δ) → ξ ∈ a) ∨
    ∃ γ ∈ aleph1In M.carrier, ∀ δ ∈ aleph1In M.carrier, γ ∈ δ →
      IsLevel M (gs (G := G) B.index_top) α (s ∩ δ) (r ∩ δ) := by
  have hα' := B.index_lt hα
  have hN := ground_subset hG hα'
  by_cases hB : ∀ δ ∈ aleph1In M.carrier, ∃ a ∈ α, IsLevel M (gs (G := G) B.index_top) a
      (s ∩ δ) (r ∩ δ)
  · refine .inl ⟨hB, fun ξ hξ ↦ ?_⟩
    by_contra! hno
    have hξ' := B.index_of_mem hα' hξ
    have ho := B.index_ordinal hα'
    have hoξ := B.index_ordinal hξ'
    -- the supremum of the limits up to `ξ`
    let μ := ZFSet.sep (fun η ↦ ∃ a ∈ insert ξ ξ, IsLim a ∧ η ∈ a) ξ
    have hsub {a : ZFSet.{u}} (ha : a ∈ insert ξ ξ) : a ⊆ ξ :=
      (ZFSet.mem_insert_iff.mp ha).elim (· ▸ fun _ h ↦ h) (hoξ.isTransitive _ ·)
    have haμ {a : ZFSet.{u}} (ha : a ∈ insert ξ ξ) (hal : IsLim a) : a ⊆ μ := fun z hz ↦
      ZFSet.mem_sep.mpr ⟨hsub ha hz, a, ha, hal, hz⟩
    have hμ : μ ∈ α := (mem_or_eq_of_transitive hξ' ZFSet.sep_subset fun x hx y hy ↦ by
      obtain ⟨hxξ, a, ha, hal, hxa⟩ := ZFSet.mem_sep.mp hx
      have ha' : B.Index a := (ZFSet.mem_insert_iff.mp ha).elim (· ▸ hξ')
        (B.index_of_mem hξ' ·)
      exact haμ ha hal ((B.index_ordinal ha').isTransitive _ hxa hy)).elim
        (B.subset_of_mem hα' hξ ·)
          fun h ↦ (show μ = ξ from h) ▸ hξ
    have hμl : IsLim μ := fun x hx ↦
      let ⟨_, a, ha, hal, hxa⟩ := ZFSet.mem_sep.mp hx; haμ ha hal (hal x hxa)
    have hμ' := B.index_of_mem hα' hμ
    have hμs := B.subset_of_mem hα' hμ
    have key {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In M.carrier) :
        s ∩ δ ∈ St hG hμ' ∧ r ∩ δ ∈ St hG hμ' := by
      obtain ⟨a, ha, hla, hξa⟩ := hno δ hδ
      have ha' := B.index_of_mem hα' ha
      have h2 := (isLevel_iff hG B.index_top ha' (B.index_subset ha') (inter_sub hs)
        (inter_sub hr)).mp hla
      have haξ : a ∈ insert ξ ξ := by
        rcases (ho.mem ha).mem_trichotomous (ho.mem hξ) with h | h | h
        · exact ZFSet.mem_insert_of_mem _ h
        · exact h ▸ ZFSet.mem_insert _ _
        · exact (hξa h).elim
      have h3 := st_mono hG hμ' ha' (haμ haξ h2.1)
      exact ⟨h3 h2.2.1, h3 h2.2.2.1⟩
    have hinit {x : ZFSet.{u}} (hx : x ⊆ aleph1In M.carrier) (hxα : x ∈ St hG hα')
        (h : ∀ δ ∈ aleph1In M.carrier, x ∩ δ ∈ St hG hμ') : x ∈ St hG hμ' :=
      mem_of_initial_of_noBranch hG hα hμ' hμs hnb hx hxα
        fun δ hδ ↦ ⟨_, h δ hδ, fun η hη ↦ ZFSet.mem_inter.trans (and_iff_left hη)⟩
    exact hA ⟨μ, hμ, hμl, hinit hs hsα fun δ hδ ↦ (key hδ).1, hinit hr hrα fun δ hδ ↦ (key hδ).2⟩
  · push Not at hB
    obtain ⟨γ₀, hγ₀, hno⟩ := hB
    refine .inr ⟨γ₀, hγ₀, fun δ hδ hγδ ↦ ?_⟩
    have hδN := hN (trans aleph1In_mem hδ)
    refine (isLevel_iff hG B.index_top hα' (B.index_subset hα') (inter_sub hs)
      (inter_sub hr)).mpr ⟨hl, inter_mem hsα hδN, inter_mem hrα hδN, fun b hb hbl h2 ↦ ?_⟩
    have hb' := B.index_of_mem hα' hb
    obtain ⟨a, ha, hla⟩ := exists_isLevel_inter hG hb' hbl (inter_sub hs) (inter_sub hr)
      h2.1 h2.2 hγ₀
    have he {x : ZFSet.{u}} : (x ∩ δ) ∩ γ₀ = x ∩ γ₀ := by
      ext z
      simp only [ZFSet.mem_inter]
      exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, mem_aleph1In_trans hδ h.2 hγδ⟩, h.2⟩⟩
    rw [he, he] at hla
    exact hno a ((ZFSet.mem_insert_iff.mp ha).elim (· ▸ hb) (B.subset_of_mem hα' hb ·)) hla

/-- The covering property after a stage which adds new reals. -/
theorem cohenStep_stationaryCoveringIn_of_noBranch [Book.Ccc B]
    (hG : IsGeneric (B.poset B.index_top) G)
    (hi : IsIndexing (aleph1In M.carrier) e) (he : e ∈ M.carrier) (hd : IsBlocks M.carrier d)
    (hc : IsCohenCode M c U.frame.W) (hα : α ∈ aleph2In M.carrier) (hl : IsLim α) (hg : B.Good α)
    (hC : CohenAt B c hα) (hC' : ∀ (a : ZFSet.{u}) (ha : a ∈ aleph2In M.carrier), a ∈ α →
      B.Good a ∧ NoBranchAt hG ha ∧ (IsLim a → CohenAt B c ha))
    (hs : s ⊆ aleph1In M.carrier) (hr : r ⊆ aleph1In M.carrier) (hsα : s ∈ St hG (B.index_lt hα))
    (hrα : r ∈ St hG (B.index_lt hα))
    (hind : ∀ (a : ZFSet.{u}) (ha : a ∈ α), IsLim a →
      s ∈ St hG (B.index_of_mem (B.index_lt hα) ha) →
      r ∈ St hG (B.index_of_mem (B.index_lt hα) ha) → StationaryCoveringIn (St hG (B.index_lt hα)) e
        (dataSet M d c (gs (G := G) B.index_top) s r)) :
    StationaryCoveringIn (St hG (B.index_succ hα)) e
      (dataSet M d c (gs (G := G) B.index_top) s r) := by
  have hα' := B.index_lt hα
  have hN := ground_subset hG hα'
  have h1 := aleph1_st hG hα'
  obtain ⟨H, hX, hH, hbit⟩ := isGenExt_cohen hG hc hα hg hC
  have hstep (hh : dataSet M d c (gs (G := G) B.index_top) s r ∈ St hG hα')
      (h : StationaryCoveringIn (St hG hα') e (dataSet M d c (gs (G := G) B.index_top) s r)) :=
    hX.cohen_stationaryCoveringIn hH (h1.symm ▸ hi) (hN he) hh h
  by_cases hA : ∃ (a : ZFSet.{u}) (ha : a ∈ α), IsLim a ∧ s ∈ St hG (B.index_of_mem hα' ha) ∧
      r ∈ St hG (B.index_of_mem hα' ha)
  · obtain ⟨a, ha, hal, hsa, hra⟩ := hA
    have ha2 := B.index_subset hα' ha
    exact hstep (st_mono hG hα' (B.index_succ ha2) (fun z hz ↦ by
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
      exacts [ha, B.subset_of_mem hα' ha hz])
        (dataSet_mem_succ hG hd hc ha2 hal hs hr hsa hra)) (hind a ha hal hsa hra)
  rcases initial_levels hG hα hl (fun a ha h ↦ (hC' a ha h).2.1) hs hr hsα hrα hA with
    ⟨hB, hlarge⟩ | ⟨γ₀, hγ₀, hhigh⟩
  · refine hstep ?_ (newBranch_stationaryCoveringIn hG hi he hd hc hα hl (fun a ha h h' ↦
      ⟨(hC' a ha h).1, (hC' a ha h).2.2 h'⟩) hs hr hsα hrα isDataSet_dataSet hB hlarge)
    rw [← dataSet_eq hG hα' hs hr hB]
    exact dataSet_mem hN (gs_mem hG hα') (hN hd.mem) (hN hc.mem) hsα hrα
  · refine hX.cohen_new hH (h1.symm ▸ hi) (hN he) (γ₀ := γ₀) (d := d) ?_ hsα (h1.symm ▸ hγ₀)
      fun δ hδ hγδ n hn ↦ ?_
    · exact hd.up hN h1
    · rw [h1] at hδ
      have hlev := hhigh δ hδ hγδ
      rw [isDataSet_dataSet δ hδ n hn, dataAt_iff hG B.index_top hα hlev, hbit d hd δ hδ n hn]

/-- The covering property after a stage which adds new reals. -/
theorem cohenStep_stationaryCoveringIn [Book.Ccc B] (hG : IsGeneric (B.poset B.index_top) G)
    (hi : IsIndexing (aleph1In M.carrier) e) (he : e ∈ M.carrier) (hd : IsBlocks M.carrier d)
    (hc : IsCohenCode M c U.frame.W) (hα : α ∈ aleph2In M.carrier) (hl : IsLim α) (hg : B.Good α)
    (hC : CohenAt B c hα) (hC' : ∀ (a : ZFSet.{u}) (ha : a ∈ aleph2In M.carrier), a ∈ α →
      B.Good a ∧ CentredAt hG ha ∧ (IsLim a → CohenAt B c ha))
    (hs : s ⊆ aleph1In M.carrier) (hr : r ⊆ aleph1In M.carrier) (hsα : s ∈ St hG (B.index_lt hα))
    (hrα : r ∈ St hG (B.index_lt hα))
    (hind : ∀ (a : ZFSet.{u}) (ha : a ∈ α), IsLim a →
      s ∈ St hG (B.index_of_mem (B.index_lt hα) ha) →
      r ∈ St hG (B.index_of_mem (B.index_lt hα) ha) → StationaryCoveringIn (St hG (B.index_lt hα)) e
        (dataSet M d c (gs (G := G) B.index_top) s r)) :
    StationaryCoveringIn (St hG (B.index_succ hα)) e
      (dataSet M d c (gs (G := G) B.index_top) s r) :=
  cohenStep_stationaryCoveringIn_of_noBranch hG hi he hd hc hα hl hg hC
    (fun a ha h ↦ ⟨(hC' a ha h).1, (hC' a ha h).2.1.noBranchAt hG ha (hC' a ha h).1,
      (hC' a ha h).2.2⟩) hs hr hsα hrα hind

end TopologyByExample.IndependentSplitting
