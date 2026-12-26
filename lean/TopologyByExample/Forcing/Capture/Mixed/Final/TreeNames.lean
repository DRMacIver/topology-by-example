/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Final.ReflectCut
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Bounding and naming binary Souslin trees below proper cuts

Consolidates:
- `bounded_below_aleph2_mem`, `not_short_aleph2`, `exists_hor_cut_below`, `exists_ord_cut_below`,
- `exists_nice_name_of_small_subset`, `exists_name_in_tc_of_mem_val`,
  `exists_cond_name_in_tc_of_record`, `exists_hor_cut_of_small_subset`,
  `exists_ord_cut_of_small_subset`,
- `ground_cover_three_step`, `exists_nice_hor_names`, `push_pair_antichain`,
- `ran_name_small`, `isName_nice_of_subset`, `union_size_aleph1`, `singleton_size_aleph1`,
  `func_on_aleph1_size`, `souslin_subset_binPairs_ground`, `descend_nice_tree_name`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel Elementary CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset FormulaMeta

variable {M : CTM.{u}}

/-- Any subset of `aleph2In V` in `V` of size at most `aleph1In V` is bounded below `aleph2In V`. -/
theorem bounded_below_aleph2_mem {V : Set ZFSet.{u}} [TransitiveModel V] {S : ZFSet.{u}}
    (hSM : S ∈ V) (hSsub : S ⊆ aleph2In V) (hSsz : HasInjectionIn V S (aleph1In V)) :
    ∃ β ∈ aleph2In V, S ⊆ β := by
  rcases ZFSet.eq_empty_or_nonempty S with rfl | ⟨x₀, hx₀⟩
  · exact ⟨∅, isOrdinal_aleph2In.mem_trans omega_mem_aleph1In aleph1In_mem_aleph2In |>
      isOrdinal_aleph2In.mem_trans ZFSet.omega_zero, ZFSet.empty_subset _⟩
  · obtain ⟨h2reg, -⟩ := isRegularCardinalIn_cardSuccIn (M := V)
      aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
    obtain ⟨g, hgV, hgf, hgs⟩ := hasSurjectionIn_of_hasInjectionIn hSM aleph1In_mem hx₀ hSsz
    have hg2 : ZFSet.IsFunc (aleph1In V) (aleph2In V) g :=
      ⟨fun _ hz ↦ let ⟨a, ha, b, hb, e⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
        e ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hSsub hb⟩, hgf.2⟩
    obtain ⟨β, hβ, hβub⟩ := h2reg.2.2 (aleph1In V) aleph1In_mem_aleph2In g hgV hg2
    exact ⟨β, hβ, fun s hs ↦ let ⟨ξ, hξ, hξs⟩ := hgs s hs
      (apply_eq_of_mem (isFunction_of_isFunc hg2) hξs).symm ▸ hβub ξ hξ⟩

/-- `aleph2In V` is never of countable cofinality in `V`. -/
theorem not_short_aleph2 {V : Set ZFSet.{u}} [TransitiveModel V] : ¬ Short V (aleph2In V) := by
  rintro ⟨X, hXV, hXsub, hXcnt, hU⟩
  obtain ⟨β, hβ, hXβ⟩ := bounded_below_aleph2_mem hXV hXsub
    (hasInjectionIn_trans hXV omega_mem aleph1In_mem hXcnt
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))
  obtain ⟨x, hxX, hβx⟩ := ZFSet.mem_sUnion.mp (hU ▸ hβ)
  exact ZFSet.mem_irrefl β ((isOrdinal_aleph2In.mem hβ).mem_trans hβx (hXβ hxX))

/-- Every condition in `d.horPoset hκδ` appears at some proper cut `j ∈ d.κ`. -/
theorem exists_hor_cut_below {N : CTM.{u}} (d : CaptureHorizontal.ChainData N)
    (hκ : d.κ = aleph2In N.carrier) {p : ZFSet.{u}}
    (hp : p ∈ (d.horPoset (ZFSet.mem_insert d.κ d.κ)).P) :
    ∃ j, ∃ hj : j ∈ d.κ, p ∈ (d.horPoset (d.δ_ord.mem_trans hj (ZFSet.mem_insert d.κ d.κ))).P :=
  d.continuous d.κ (ZFSet.mem_insert d.κ d.κ)
    ⟨(ZFSet.isOrdinal_empty.subset_iff_eq_or_mem d.κ_limit.1).mp (ZFSet.empty_subset _)
        |>.resolve_left (Ne.symm d.κ_limit.2.1),
      fun h ↦ ZFSet.mem_irrefl d.κ.sUnion (ZFSet.mem_sUnion.mpr
        ⟨insert d.κ.sUnion d.κ.sUnion, d.κ_limit.2.2 _ h, ZFSet.mem_insert _ _⟩)⟩
    (hκ ▸ not_short_aleph2) p hp

/-- Every condition in `L.order hH` at `κ` appears at some proper cut `j ∈ κ`. -/
theorem exists_ord_cut_below {N : CTM.{u}} {L : Layout N}
    (hκ : aleph2In N.carrier ∈ L.δ) (hκlim : Limit (aleph2In N.carrier))
    {H : Set ZFSet.{u}} (hH : IsGeneric (L.hor hκ) H)
    (h2 : aleph2In (L.world hH).carrier = aleph2In N.carrier)
    {r : ZFSet.{u}} (hr : r ∈ (L.order hH).P) :
    ∃ j, ∃ hj : j ∈ aleph2In N.carrier,
      r ∈ (L.old hH (L.ord.mem_trans hj hκ) ((L.ord.mem hκ).subset_of_mem hj)).P :=
  L.direct hH hκlim (fun h ↦ not_short_aleph2 (V := (L.world hH).carrier) (h2.symm ▸ h)) hr

private theorem check_inj_local (one : ZFSet.{u}) {x y : ZFSet.{u}}
    (h : check one x = check one y) : x = y := by
  induction x using ZFSet.inductionOn generalizing y with
  | h x ih =>
    exact ZFSet.ext fun z ↦
      ⟨fun hz ↦ let ⟨w, hwy, he⟩ := mem_check.mp (h ▸ mem_check.mpr ⟨z, hz, rfl⟩)
          (ih z hz (ZFSet.pair_inj.mp he).1) ▸ hwy,
       fun hz ↦ let ⟨w, hwx, he⟩ := mem_check.mp (h.symm ▸ mem_check.mpr ⟨z, hz, rfl⟩)
          (ih w hwx (ZFSet.pair_inj.mp he).1.symm) ▸ hwx⟩

/-- Nice `P`-name of size `≤ ℵ₁` for any subset `T ⊆ B` of size `≤ ℵ₁` in an `ℵ₂`-cc extension
preserving `ℵ₁`. -/
theorem exists_nice_name_of_small_subset (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    {B T : ZFSet.{u}} (hBM : B ∈ M.carrier)
    (hTW : T ∈ (M.extend P hG).carrier) (hTB : T ⊆ B)
    (hTsz : HasInjectionIn (M.extend P hG).carrier T (aleph1In (M.extend P hG).carrier)) :
    ∃ S ∈ M.carrier, S ⊆ B ∧ HasInjectionIn M.carrier S (aleph1In M.carrier) ∧
      ∃ τ ∈ M.carrier, IsName P.P τ ∧ val G τ = T ∧
        (∀ z ∈ τ, ∃ x ∈ S, ∃ p ∈ P.P, z = ZFSet.pair (check P.one x) p) ∧
        HasInjectionIn M.carrier τ (aleph1In M.carrier) := by
  obtain ⟨S, hSM, hSB, hTS, hSsz⟩ := exists_ground_cover_of_aleph2CC M P hcc hG h1 hBM hTW hTB hTsz
  obtain ⟨σ, hσM, hσN, hσVal⟩ := hTW
  have hOneM := TransitiveModel.trans P.P_mem P.one_mem_P
  let hck := definable2_check hOneM
  have happ : Definable3 M.carrier (fun f x y ↦ y = apply f x) :=
    CaptureIteration.apply_def.reindex fun | 0 => 2 | 1 => 0 | _ => 1
  have hcp_d : Definable2 M.carrier (fun a c ↦ P.Compat a c) := by
    have := P.P_mem; have := P.le_mem; unfold ForcingPoset.Compat ForcingPoset.Le; zfdef
  let fullA (x : ZFSet.{u}) := ZFSet.sep (fun p ↦ ForcesMem P p (check P.one x) σ) P.P
  let pickDef : ZFSet.{u} → ZFSet.{u} → Prop := fun x A ↦
    A ⊆ fullA x ∧ (∀ p ∈ A, ∀ q ∈ A, p ≠ q → ¬ P.Compat p q) ∧
    (∀ p ∈ fullA x, ∃ q ∈ A, P.Compat p q)
  have hFM := definable3_forcesMem P
  have hpick_def : Definable2 M.carrier pickDef :=
    have hmem : Definable2 M.carrier (fun x p ↦ p ∈ fullA x) :=
      (by have := P.P_mem; have := hσM; zfdef [hFM, hck] : Definable2 M.carrier fun x p ↦
        p ∈ P.P ∧ ∃ c ∈ M.carrier, c = check P.one x ∧ ForcesMem P p c σ).of_iff fun ρ hρ ↦ by
        change _ ↔ ρ 1 ∈ ZFSet.sep _ P.P; rw [ZFSet.mem_sep]
        exact and_congr_right fun _ ↦ ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h,
          fun h ↦ ⟨_, check_mem hOneM (hρ 0), rfl, h⟩⟩
    ((by zfdef [hmem] : Definable2 M.carrier fun x A ↦ ∀ p ∈ A, p ∈ fullA x).and
      ((by zfdef [hcp_d] : Definable2 M.carrier fun _ A ↦
          ∀ p ∈ A, ∀ q ∈ A, p ≠ q → ¬ P.Compat p q).and
        ((by have := P.P_mem; have := hσM; zfdef [hFM, hck, hcp_d] :
            Definable2 M.carrier fun x A ↦ ∀ p ∈ P.P, ∀ c ∈ M.carrier, c = check P.one x →
              ForcesMem P p c σ → ∃ q ∈ A, P.Compat p q).of_iff fun ρ hρ ↦
            forall_congr' fun _ ↦ imp_congr_right fun _ ↦
      ⟨fun h hF ↦ h _ (check_mem hOneM (hρ 0)) rfl hF,
       fun h _ _ he hF ↦ h (he ▸ hF)⟩))).of_iff
      fun _ _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        ⟨fun h p hp ↦ h p (ZFSet.sep_subset hp) (ZFSet.mem_sep.mp hp).2,
         fun h p hp hF ↦ h p (ZFSet.mem_sep.mpr ⟨hp, hF⟩)⟩
  obtain ⟨U, hUM, hUcov⟩ := collection_of_definable hpick_def hSM fun x hx ↦ by
    have _ := check_mem hOneM (TransitiveModel.trans hSM hx)
    obtain ⟨A, hAant, hAsub, hAmax⟩ := exists_max_antichain_in_subset P
      (sep_mem_of_definable (by zfdef [hFM]) P.P_mem : fullA x ∈ M.carrier) ZFSet.sep_subset
    exact ⟨A, ((mem_antichainsIn P).mp hAant).1, hAsub, ((mem_antichainsIn P).mp hAant).2.2, hAmax⟩
  obtain ⟨F, hFM', hFf, hFrel⟩ := exists_selector_of_definable hSM hUM hpick_def hUcov
  obtain ⟨R, hRm, hRiff⟩ := replacement_of_definable hck hSM fun x hx ↦
    ⟨_, ⟨check_mem hOneM (TransitiveModel.trans hSM hx), rfl⟩, fun _ h ↦ h.2⟩
  have hRM : (ZFSet.range fun x : S ↦ check P.one x.val) ∈ M.carrier := by
    have hReq : R = ZFSet.range fun x : S ↦ check P.one x.val := ZFSet.ext fun c ↦ by
      rw [hRiff, ZFSet.mem_range]; exact
        ⟨fun ⟨_, x, hx, hcx⟩ ↦ ⟨⟨x, hx⟩, hcx.symm⟩,
         fun ⟨⟨x, hx⟩, hcx⟩ ↦
           ⟨hcx ▸ check_mem hOneM (TransitiveModel.trans hSM hx), x, hx, hcx.symm⟩⟩
    exact hReq ▸ hRm
  let slices := ZFSet.sep (fun pr ↦ ∃ x ∈ S, ∃ p ∈ apply F x, pr = ZFSet.pair (check P.one x) p)
    (ZFSet.prod (ZFSet.range fun x : S ↦ check P.one x.val) P.P)
  have hslicesM : slices ∈ M.carrier := sep_mem_of_definable
    ((by zfdef [happ, hck] : Definable1 M.carrier fun pr ↦ ∃ x ∈ S, ∃ A ∈ M.carrier,
      A = apply F x ∧ ∃ p ∈ A, ∃ c ∈ M.carrier, c = check P.one x ∧ pr = ZFSet.pair c p).of_iff
      fun _ _ ↦ exists_congr fun x ↦ and_congr_right fun hx ↦
        ⟨fun ⟨_, _, rfl, p, hp, _, _, rfl, he⟩ ↦ ⟨p, hp, he⟩,
         fun ⟨p, hp, he⟩ ↦ ⟨_, apply_mem hFM' (TransitiveModel.trans hSM hx), rfl, p, hp,
           _, check_mem hOneM (TransitiveModel.trans hSM hx), rfl, he⟩⟩) (prod_mem hRM P.P_mem)
  have hslicesN : IsName P.P slices := isName_iff.mpr fun _ hz ↦
    let ⟨_, _, hx, p, hp, he⟩ := ZFSet.mem_sep.mp hz
    ⟨_, p, he, ZFSet.sep_subset ((hFrel _ hx).1 hp), isName_check P.one_mem_P _⟩
  have hslices_val : val G slices = T := ZFSet.ext fun y ↦ ⟨fun hy ↦ by
      obtain ⟨c, p, hcp, hpG, rfl⟩ := mem_val.mp hy
      obtain ⟨_, x, hx, _, hp', he⟩ := ZFSet.mem_sep.mp hcp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      have hv := (truth_lemma hG (.mem 0 1) (ρ := fun | 0 => check P.one x | _ => σ)
        (fun i ↦ by cases i <;> [exact check_mem hOneM (TransitiveModel.trans hSM hx); exact hσM])
        (fun i ↦ by cases i <;> [exact isName_check P.one_mem_P _; exact hσN])).mpr
        ⟨p, hpG, (ZFSet.mem_sep.mp ((hFrel x hx).1 hp')).2⟩
      change val G (check P.one x) ∈ val G σ at hv
      rw [val_check hG.one_mem, hσVal] at hv; rwa [val_check hG.one_mem],
    fun hy ↦ by
      have hyS := hTS hy
      obtain ⟨r, hrG, hrF⟩ := (truth_lemma hG (.mem 0 1) (ρ := fun | 0 => check P.one y | _ => σ)
        (fun i ↦ by cases i <;> [exact check_mem hOneM (TransitiveModel.trans hSM hyS); exact hσM])
        (fun i ↦ by cases i <;> [exact isName_check P.one_mem_P _; exact hσN])).mp
        (show val G (check P.one y) ∈ val G σ by rwa [val_check hG.one_mem, hσVal])
      have hDm : ZFSet.sep (fun u ↦ (∃ q ∈ apply F y, P.Le u q) ∨ ¬ P.Compat u r) P.P ∈
          M.carrier := by
        have := apply_mem hFM' (TransitiveModel.trans hSM hyS)
        have := TransitiveModel.trans P.P_mem (hG.subset hrG); have := P.le_mem
        have hle : Definable2 M.carrier (fun a c ↦ P.Le a c) := by unfold ForcingPoset.Le; zfdef
        exact sep_mem_of_definable (by zfdef [hcp_d, hle]) P.P_mem
      obtain ⟨u, huG, huD⟩ := hG.meets_dense _ hDm fun v hv ↦ by
        by_cases hc : P.Compat v r
        · obtain ⟨w, hw, hwv, hwr⟩ := hc
          obtain ⟨q, hqA, t, ht, htw, htq⟩ := (hFrel y hyS).2.2 w
            (ZFSet.mem_sep.mpr ⟨hw, hrF.mono hwr⟩)
          exact ⟨t, ZFSet.mem_sep.mpr ⟨ht, .inl ⟨q, hqA, htq⟩⟩, htw.trans hwv⟩
        · exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, .inr hc⟩, P.le_refl v hv⟩
      rcases (ZFSet.mem_sep.mp huD).2 with ⟨q, hqA, huq⟩ | hnc
      · exact mem_val.mpr ⟨check P.one y, q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.mem_range.mpr ⟨⟨y, hyS⟩, rfl⟩, ZFSet.sep_subset ((hFrel y hyS).1 hqA)⟩,
            y, hyS, q, hqA, rfl⟩,
          hG.upward huG (ZFSet.sep_subset ((hFrel y hyS).1 hqA)) huq, val_check hG.one_mem _⟩
      · exact (hnc (hG.compat huG hrG)).elim⟩
  -- Bound `|slices| ≤ ℵ₁` via `idx = {(x, p) | x ∈ S, p ∈ apply F x}`.
  let idx := ZFSet.pairSep (fun x p ↦ p ∈ apply F x) S P.P
  have hidxM : idx ∈ M.carrier := pairSep_mem
    ((by zfdef [happ] :
        Definable2 M.carrier fun x p ↦ ∃ A ∈ M.carrier, A = apply F x ∧ p ∈ A).of_iff
      fun ρ hρ ↦ ⟨fun ⟨_, _, rfl, h⟩ ↦ h, fun h ↦ ⟨_, apply_mem hFM' (hρ 0), rfl, h⟩⟩) hSM P.P_mem
  let fam := ZFSet.pairSep (fun x B ↦ B = ZFSet.prod {x} (apply F x)) S (powersetIn M.carrier idx)
  have hfamM : fam ∈ M.carrier := pairSep_mem
    ((by zfdef [happ] : Definable2 M.carrier fun x B ↦ ∃ A ∈ M.carrier, A = apply F x ∧
        ∀ z ∈ M.carrier, z ∈ B ↔ ∃ b ∈ A, z = ZFSet.pair x b).of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, rfl, hiff⟩ ↦ (CaptureIteration.internal_ext (hρ 1)
          (prod_mem (singleton_mem (hρ 0)) (apply_mem hFM' (hρ 0)))).mpr fun z hz ↦ by
          rw [hiff z hz, ZFSet.mem_prod]
          exact ⟨fun ⟨b, hb, he⟩ ↦ ⟨ρ 0, ZFSet.mem_singleton.mpr rfl, b, hb, he⟩,
            fun ⟨_, ha, b, hb, he⟩ ↦ ⟨b, hb, (ZFSet.mem_singleton.mp ha) ▸ he⟩⟩,
       fun he ↦ ⟨_, apply_mem hFM' (hρ 0), rfl, fun _ _ ↦ by
          rw [he, ZFSet.mem_prod]
          exact ⟨fun ⟨_, ha, b, hb, he⟩ ↦ ⟨b, hb, (ZFSet.mem_singleton.mp ha) ▸ he⟩,
            fun ⟨b, hb, he⟩ ↦ ⟨ρ 0, ZFSet.mem_singleton.mpr rfl, b, hb, he⟩⟩⟩⟩)
    hSM (powersetIn_mem hidxM)
  have hfam_fn : IsFunction fam := ⟨fun _ hz ↦ let ⟨x, _, B, _, e, _⟩ := ZFSet.mem_pairSep.mp hz
    ⟨x, B, e⟩, fun _ _ _ h1 h2 ↦ (Filling.pair_mem_pairSep.mp h1).2.2.trans
      (Filling.pair_mem_pairSep.mp h2).2.2.symm⟩
  have hBm {x : ZFSet.{u}} (hx : x ∈ S) : ZFSet.prod {x} (apply F x) ∈ powersetIn M.carrier idx :=
    (mem_powersetIn hidxM).mpr ⟨prod_mem (singleton_mem (TransitiveModel.trans hSM hx))
      (apply_mem hFM' (TransitiveModel.trans hSM hx)), fun _ hz ↦ by
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
        rw [ZFSet.mem_singleton.mp ha]
        exact ZFSet.mem_pairSep.mpr ⟨x, hx, b, ZFSet.sep_subset ((hFrel x hx).1 hb), rfl, hb⟩⟩
  have hidx_eq : idx = ZFSet.sUnion (ran fam) := ZFSet.ext fun pr ↦ by
    simp only [ZFSet.mem_sUnion, mem_ran]; constructor
    · intro hpr; obtain ⟨x, hx, p, _, rfl, hpA⟩ := ZFSet.mem_pairSep.mp hpr
      exact ⟨_, ⟨x, Filling.pair_mem_pairSep.mpr ⟨hx, hBm hx, rfl⟩⟩,
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hpA⟩⟩
    · rintro ⟨_, ⟨x, hB⟩, hprB⟩
      exact ((mem_powersetIn hidxM).mp (Filling.pair_mem_pairSep.mp hB).2.1).2
        ((Filling.pair_mem_pairSep.mp hB).2.2 ▸ hprB)
  have hidx_sz : HasInjectionIn M.carrier idx (aleph1In M.carrier) := hidx_eq ▸
    hasInjectionIn_sUnion_of_indexed_card aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
      hSM hSsz hfamM hfam_fn (ZFSet.ext fun x ↦ mem_dom.trans
        ⟨fun ⟨_, hB⟩ ↦ (ZFSet.pair_mem_prod.mp (Filling.pairSep_subset hB)).1,
         fun hx ↦ ⟨_, Filling.pair_mem_pairSep.mpr ⟨hx, hBm hx, rfl⟩⟩⟩) fun x hx ↦ by
      rw [apply_eq_of_mem hfam_fn (Filling.pair_mem_pairSep.mpr ⟨hx, hBm hx, rfl⟩)]
      obtain ⟨e, heM, hei⟩ := hcc (apply F x) (apply_mem hFM' (TransitiveModel.trans hSM hx))
        ⟨fun _ hp ↦ ZFSet.sep_subset ((hFrel x hx).1 hp), (hFrel x hx).2.1⟩
      exact ⟨ZFSet.pairSep (fun pr α ↦ ∃ b ∈ apply F x, pr = ZFSet.pair x b ∧ ZFSet.pair b α ∈ e)
          (ZFSet.prod {x} (apply F x)) (aleph1In M.carrier),
        pairSep_mem (by have := apply_mem hFM' (TransitiveModel.trans hSM hx)
                        have := TransitiveModel.trans hSM hx; zfdef)
          (prod_mem (singleton_mem (TransitiveModel.trans hSM hx))
            (apply_mem hFM' (TransitiveModel.trans hSM hx))) aleph1In_mem,
        ⟨Filling.pairSep_subset, fun pr hpr ↦ by
          obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hpr
          rw [ZFSet.mem_singleton.mp ha] at hpr ⊢
          obtain ⟨α, hα, hαu⟩ := hei.1.2 b hb
          exact ⟨α, Filling.pair_mem_pairSep.mpr ⟨hpr, (ZFSet.pair_mem_prod.mp (hei.1.1 hα)).2,
            b, hb, rfl, hα⟩, fun β hβ ↦ let ⟨_, _, he', hb'⟩ := (Filling.pair_mem_pairSep.mp hβ).2.2
              hαu β ((ZFSet.pair_inj.mp he').2 ▸ hb')⟩⟩,
        fun _ _ _ _ α _ h1 h2 ↦ by
          obtain ⟨b₁, hb₁, h1e, he₁⟩ := (Filling.pair_mem_pairSep.mp h1).2.2
          obtain ⟨b₂, hb₂, h2e, he₂⟩ := (Filling.pair_mem_pairSep.mp h2).2.2
          rw [h1e, h2e]
          exact congrArg (ZFSet.pair x) (hei.2 b₁ hb₁ b₂ hb₂ α
            (ZFSet.pair_mem_prod.mp (hei.1.1 he₁)).2 he₁ he₂)⟩
  have hdef_sl : Definable2 M.carrier (fun z pr ↦ ∃ x p, pr = ZFSet.pair x p ∧
      z = ZFSet.pair (check P.one x) p) :=
    (by zfdef [hck] : Definable2 M.carrier fun z pr ↦ ∃ x ∈ M.carrier, ∃ p ∈ M.carrier,
      pr = ZFSet.pair x p ∧ ∃ c ∈ M.carrier, c = check P.one x ∧ z = ZFSet.pair c p).of_iff
      fun ρ hρ ↦ ⟨fun ⟨x, _, p, _, h1, _, _, rfl, h2⟩ ↦ ⟨x, p, h1, h2⟩,
        fun ⟨x, p, h1, h2⟩ ↦
          have ha := TransitiveModel.trans (h1 ▸ hρ 1) (ZFSet.mem_pair.mpr (.inr rfl))
          ⟨x, TransitiveModel.trans ha (ZFSet.mem_pair.mpr (.inl rfl)),
           p, TransitiveModel.trans ha (ZFSet.mem_pair.mpr (.inr rfl)), h1,
           _, check_mem hOneM (TransitiveModel.trans ha (ZFSet.mem_pair.mpr (.inl rfl))), rfl, h2⟩⟩
  have hslices_sz := hasInjectionIn_trans hslicesM hidxM aleph1In_mem
    ⟨ZFSet.pairSep (fun z pr ↦ ∃ x p, pr = ZFSet.pair x p ∧ z = ZFSet.pair (check P.one x) p)
        slices idx, pairSep_mem hdef_sl hslicesM hidxM,
      ⟨Filling.pairSep_subset, fun _ hz ↦ by
        obtain ⟨_, x, hx, p, hpA, rfl⟩ := ZFSet.mem_sep.mp hz
        exact ⟨ZFSet.pair x p, Filling.pair_mem_pairSep.mpr
          ⟨hz, ZFSet.mem_pairSep.mpr ⟨x, hx, p, ZFSet.sep_subset ((hFrel x hx).1 hpA), rfl, hpA⟩,
           x, p, rfl, rfl⟩,
          fun _ hw ↦ by
            obtain ⟨_, _, rfl, he⟩ := (Filling.pair_mem_pairSep.mp hw).2.2
            obtain ⟨hc, rfl⟩ := ZFSet.pair_inj.mp he
            exact congrArg (fun a ↦ ZFSet.pair a p) (check_inj_local P.one hc.symm)⟩⟩,
      fun _ _ _ _ _ _ h1 h2 ↦ by
        obtain ⟨_, _, rfl, rfl⟩ := (Filling.pair_mem_pairSep.mp h1).2.2
        obtain ⟨_, _, he, rfl⟩ := (Filling.pair_mem_pairSep.mp h2).2.2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; rfl⟩ hidx_sz
  exact ⟨S, hSM, hSB, hSsz, slices, hslicesM, hslicesN, hslices_val,
    fun _ hz ↦ let ⟨_, x, hx, p, hp, he⟩ := ZFSet.mem_sep.mp hz
      ⟨x, hx, p, ZFSet.sep_subset ((hFrel x hx).1 hp), he⟩, hslices_sz⟩

/-- Every element of `val G τ` has a `P`-name inside `tc τ`. -/
theorem exists_name_in_tc_of_mem_val {P : ZFSet.{u}} {G : Set ZFSet.{u}}
    {τ x : ZFSet.{u}} (hτN : IsName P τ) (hx : x ∈ val G τ) :
    ∃ σ ∈ tc τ, IsName P σ ∧ val G σ = x := by
  obtain ⟨σ, p, hσp, -, rfl⟩ := mem_val.mp hx
  obtain ⟨_, _, he, -, hσN⟩ := isName_iff.mp hτN _ hσp
  exact ⟨σ, mem_tc_iff.mpr (.inr ⟨ZFSet.pair σ p, hσp, mem_tc_iff.mpr (.inr ⟨{σ},
    ZFSet.mem_pair.mpr (.inl rfl), mem_tc_iff.mpr (.inl (ZFSet.mem_singleton.mpr rfl))⟩)⟩),
    (ZFSet.pair_inj.mp he).1 ▸ hσN, rfl⟩

/-- Every condition in `P.P` has a name inside `tc τ` whenever `val G τ = record P`. -/
theorem exists_cond_name_in_tc_of_record {V : Set ZFSet.{u}} [TransitiveModel V]
    {Q : ZFSet.{u}} {G : Set ZFSet.{u}} {P : ForcingPoset V} {τ r : ZFSet.{u}}
    (hτN : IsName Q τ) (hval : val G τ = record P) (hr : r ∈ P.P) :
    ∃ ν ∈ tc τ, IsName Q ν ∧ val G ν = r := by
  have h1' : ({P.P} : ZFSet.{u}) ∈ val G τ := by rw [hval]; exact ZFSet.mem_pair.mpr (.inl rfl)
  obtain ⟨σ₁, h1, h1N, h1v⟩ := exists_name_in_tc_of_mem_val hτN h1'
  have h2' : P.P ∈ val G σ₁ := by rw [h1v]; exact ZFSet.mem_singleton.mpr rfl
  obtain ⟨σ₂, h2, h2N, h2v⟩ := exists_name_in_tc_of_mem_val h1N h2'
  have h3' : r ∈ val G σ₂ := by rw [h2v]; exact hr
  obtain ⟨ν, h3, h3N, h3v⟩ := exists_name_in_tc_of_mem_val h2N h3'
  exact ⟨ν, tc_mem_trans h1 (tc_mem_trans h2 h3), h3N, h3v⟩

private theorem definable2_cut_mem {V : Set ZFSet.{u}} [TransitiveModel V]
    {K T : ZFSet.{u}} (hKV : K ∈ V) (hTV : T ∈ V) :
    Definable2 V fun p j ↦ j ∈ K ∧ ∃ r ∈ V,
      ZFSet.pair j r ∈ T ∧ ∃ P' q', r = ZFSet.pair P' q' ∧ p ∈ P' :=
  (by zfdef : Definable2 V fun p j ↦ j ∈ K ∧ ∃ r ∈ V, ZFSet.pair j r ∈ T ∧
      ∃ P' ∈ V, ∃ q' ∈ V, r = ZFSet.pair P' q' ∧ p ∈ P').of_iff fun _ _ ↦
    and_congr_right fun _ ↦ exists_congr fun r ↦ and_congr_right fun hr ↦
      and_congr_right fun _ ↦ ⟨fun ⟨P', _, q', _, h1, h2⟩ ↦ ⟨P', q', h1, h2⟩,
        fun ⟨P', q', h1, h2⟩ ↦ ⟨P', TransitiveModel.trans (TransitiveModel.trans (h1 ▸ hr)
            (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl),
          q', TransitiveModel.trans (TransitiveModel.trans (h1 ▸ hr)
            (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl)), h1, h2⟩⟩

/-- Every subset of `(d.horPoset hκδ).P` of size `≤ ℵ₁` sits inside `(d.horPoset hj).P` for some
proper cut `j ∈ d.κ`. -/
theorem exists_hor_cut_of_small_subset {N : CTM.{u}} (d : CaptureHorizontal.ChainData N)
    (hκ : d.κ = aleph2In N.carrier) {U : ZFSet.{u}} (hUN : U ∈ N.carrier)
    (hUsub : U ⊆ (d.horPoset (ZFSet.mem_insert d.κ d.κ)).P)
    (hUsz : HasInjectionIn N.carrier U (aleph1In N.carrier)) :
    ∃ j, ∃ hj : j ∈ d.κ,
      U ⊆ (d.horPoset (d.δ_ord.mem_trans hj (ZFSet.mem_insert d.κ d.κ))).P := by
  have hE_iff {j r : ZFSet.{u}} : ZFSet.pair j r ∈ d.E_table ↔
      ∃ hjδ : j ∈ d.δ, r = record (d.horPoset hjδ) := by
    change ZFSet.pair j r ∈ ZFSet.pairSep _ d.δ _ ↔ _; rw [Filling.pair_mem_pairSep]
    exact ⟨fun h ↦ h.2.2, fun ⟨hjδ, hr⟩ ↦ ⟨hjδ, ZFSet.mem_range.mpr ⟨⟨j, hjδ⟩, hr.symm⟩, hjδ, hr⟩⟩
  have hdef := definable2_cut_mem d.κ_mem d.toLayout.horizontal
  obtain ⟨B, hBM, hBcov⟩ := collection_of_definable hdef hUN fun p hp ↦ by
    obtain ⟨j, hj, hpj⟩ := exists_hor_cut_below d hκ (hUsub hp)
    have hjδ := d.δ_ord.mem_trans hj (ZFSet.mem_insert d.κ d.κ)
    exact ⟨j, TransitiveModel.trans d.κ_mem hj, hj, record (d.horPoset hjδ),
      record_mem (d.horPoset hjδ), hE_iff.mpr ⟨hjδ, rfl⟩, _, _, rfl, hpj⟩
  obtain ⟨f, hfm, hff, hfr⟩ := exists_selector_of_definable hUN hBM hdef hBcov
  obtain ⟨β, hβκ, hβsub⟩ := bounded_below_aleph2_mem (ran_mem hfm)
    (fun _ hj ↦ let ⟨p, hp⟩ := mem_ran.mp hj
      hκ ▸ apply_eq_of_mem (isFunction_of_isFunc hff) hp ▸
        (hfr p (ZFSet.pair_mem_prod.mp (hff.1 hp)).1).1)
    (hasInjectionIn_trans (ran_mem hfm) hUN aleph1In_mem
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hfm) hUN
        ⟨f, hfm, ⟨fun _ hz ↦ by
            obtain ⟨p, hp, y, _, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
            exact ZFSet.pair_mem_prod.mpr ⟨hp, mem_ran.mpr ⟨p, hz⟩⟩, hff.2⟩,
          fun _ hj ↦ let ⟨p, hp⟩ := mem_ran.mp hj
            ⟨p, (ZFSet.pair_mem_prod.mp (hff.1 hp)).1, hp⟩⟩) hUsz)
  have hβd : β ∈ d.κ := hκ ▸ hβκ
  refine ⟨β, hβd, fun p hp ↦ ?_⟩
  obtain ⟨_, _, _, hEr, _, _, rfl, hpP'⟩ := hfr p hp
  obtain ⟨hjδ, heq⟩ := hE_iff.mp hEr
  exact (d.hor_cut hjδ (d.δ_ord.mem_trans hβd (ZFSet.mem_insert d.κ d.κ))
    ((d.δ_ord.mem (d.δ_ord.mem_trans hβd (ZFSet.mem_insert d.κ d.κ))).subset_of_mem
      (hβsub (mem_ran.mpr ⟨p, pair_apply_mem (isFunction_of_isFunc hff)
        ((dom_eq_of_isFunc hff).symm ▸ hp)⟩)))).sub ((ZFSet.pair_inj.mp heq).1 ▸ hpP')

/-- Every subset of `(L.order hH).P` at `κ` of size `≤ ℵ₁` sits inside `(L.order hH_j).P` for
some proper cut `j ∈ κ`. -/
theorem exists_ord_cut_of_small_subset {N : CTM.{u}} {L : Layout N}
    (hκ : aleph2In N.carrier ∈ L.δ) (hκlim : Limit (aleph2In N.carrier))
    {H : Set ZFSet.{u}} (hH : IsGeneric (L.hor hκ) H)
    (h2 : aleph2In (L.world hH).carrier = aleph2In N.carrier)
    {U : ZFSet.{u}} (hUW : U ∈ (L.world hH).carrier) (hUsub : U ⊆ (L.order hH).P)
    (hUsz : HasInjectionIn (L.world hH).carrier U (aleph1In (L.world hH).carrier)) :
    ∃ j, ∃ hj : j ∈ aleph2In N.carrier,
      U ⊆ (L.order ((L.cut (L.ord.mem_trans hj hκ) hκ
        ((L.ord.mem hκ).subset_of_mem hj)).generic hH)).P := by
  let W := (L.world hH).carrier; let : TransitiveModel W := (L.world hH).model
  let Tprev := val H (L.previousNames (aleph2In N.carrier))
  have hTprevW : Tprev ∈ W := ⟨L.previousNames (aleph2In N.carrier),
    CaptureStages.pack_mem (TransitiveModel.trans L.mem hκ)
      (table_mem L.recipe L.horizontal L.patterns (TransitiveModel.trans L.mem hκ)),
    (L.previous_name hκ).isName, rfl⟩
  have hκW : aleph2In N.carrier ∈ W := h2 ▸ aleph2In_mem
  have hprev_iff {j r : ZFSet.{u}} : ZFSet.pair j r ∈ Tprev ↔
      ∃ hj : j ∈ aleph2In N.carrier,
        r = record (L.old hH (L.ord.mem_trans hj hκ) ((L.ord.mem hκ).subset_of_mem hj)) := by
    rw [mem_values (L.empty hH)]
    exact ⟨fun ⟨_, hk, he⟩ ↦ let ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
        ⟨h1 ▸ hk, by subst h1; rw [h2, table_apply L.recipe L.horizontal L.patterns hk]
                     exact (L.old_live hH _ _).code⟩,
      fun ⟨hj, hr⟩ ↦ ⟨j, hj, by rw [hr, table_apply L.recipe L.horizontal L.patterns hj]
                                exact congrArg (ZFSet.pair j) (L.old_live hH _ _).code.symm⟩⟩
  have hdef := definable2_cut_mem hκW hTprevW
  obtain ⟨B, hBM, hBcov⟩ := collection_of_definable hdef hUW fun p hp ↦ by
    obtain ⟨j, hj, hpj⟩ := exists_ord_cut_below hκ hκlim hH h2 (hUsub hp)
    let Q := L.old hH (L.ord.mem_trans hj hκ) ((L.ord.mem hκ).subset_of_mem hj)
    exact ⟨j, TransitiveModel.trans hκW hj, hj, record Q, record_mem Q,
      hprev_iff.mpr ⟨hj, rfl⟩, _, _, rfl, hpj⟩
  obtain ⟨f, hfm, hff, hfr⟩ := exists_selector_of_definable hUW hBM hdef hBcov
  obtain ⟨β, hβW, hβsub⟩ := bounded_below_aleph2_mem (ran_mem hfm)
    (fun _ hj ↦ let ⟨p, hp⟩ := mem_ran.mp hj
      h2.symm ▸ apply_eq_of_mem (isFunction_of_isFunc hff) hp ▸
        (hfr p (ZFSet.pair_mem_prod.mp (hff.1 hp)).1).1)
    (hasInjectionIn_trans (ran_mem hfm) hUW aleph1In_mem
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hfm) hUW
        ⟨f, hfm, ⟨fun _ hz ↦ by
            obtain ⟨p, hp, y, _, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
            exact ZFSet.pair_mem_prod.mpr ⟨hp, mem_ran.mpr ⟨p, hz⟩⟩, hff.2⟩,
          fun _ hj ↦ let ⟨p, hp⟩ := mem_ran.mp hj
            ⟨p, (ZFSet.pair_mem_prod.mp (hff.1 hp)).1, hp⟩⟩) hUsz)
  have hβκ : β ∈ aleph2In N.carrier := h2 ▸ hβW
  refine ⟨β, hβκ, fun p hp ↦ ?_⟩
  obtain ⟨_, _, _, hTr, _, _, rfl, hpP'⟩ := hfr p hp
  obtain ⟨hj, heq⟩ := hprev_iff.mp hTr
  let s := L.earlier hH fun _ _ ↦ L.valid _
  have h1s : s.order hj = L.old hH (L.ord.mem_trans hj hκ) ((L.ord.mem hκ).subset_of_mem hj) :=
    record_inj (((s.code hj).symm.trans (L.previous_value (L.empty hH) hj)).trans
      (L.old_live hH _ _).code)
  have h2s : s.order hβκ = L.old hH (L.ord.mem_trans hβκ hκ) ((L.ord.mem hκ).subset_of_mem hβκ) :=
    record_inj (((s.code hβκ).symm.trans (L.previous_value (L.empty hH) hβκ)).trans
      (L.old_live hH _ _).code)
  have hpβ : p ∈ (L.old hH (L.ord.mem_trans hβκ hκ) ((L.ord.mem hκ).subset_of_mem hβκ)).P :=
    h2s ▸ (s.chain hj hβκ ((L.ord.mem (L.ord.mem_trans hβκ hκ)).subset_of_mem
      (hβsub (mem_ran.mpr ⟨p, pair_apply_mem (isFunction_of_isFunc hff)
        ((dom_eq_of_isFunc hff).symm ▸ hp)⟩))) (s.order hj) (s.order hβκ) (s.code hj)
      (s.code hβκ)).sub (h1s.symm ▸ (ZFSet.pair_inj.mp heq).1 ▸ hpP')
  rwa [L.old_eq hH (L.ord.mem_trans hβκ hκ) ((L.ord.mem hκ).subset_of_mem hβκ)] at hpβ

/-- Cover a subset `S ⊆ B` (`B ∈ M`) of size `≤ ℵ₁` in `U_a` by a ground set `C ∈ M`. -/
theorem ground_cover_three_step {hP : PowerBase M} (sd : SourceData hP) {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {X₁ : ZFSet.{u}} (hX₁ : (sd.toSource.layout hg).Guided X₁) {a : ZFSet.{u}}
    (ha : a ∈ aleph2In M.carrier) {H_a : Set ZFSet.{u}}
    (hH_a : IsGeneric ((sd.toSource.layout hg).hor
      ((sd.toSource.layout hg).ord.mem_trans ha (sd.toSource.last hg))) H_a)
    {J_a : Set ZFSet.{u}} (hJ_a : IsGeneric ((sd.toSource.layout hg).order hH_a) J_a)
    {B S : ZFSet.{u}} (hBM : B ∈ M.carrier)
    (hSU : S ∈ (((sd.toSource.layout hg).world hH_a).extend _ hJ_a).carrier) (hSB : S ⊆ B)
    (hSsz : HasInjectionIn (((sd.toSource.layout hg).world hH_a).extend _ hJ_a).carrier S
      (aleph1In (((sd.toSource.layout hg).world hH_a).extend _ hJ_a).carrier)) :
    ∃ C ∈ M.carrier, C ⊆ B ∧ S ⊆ C ∧ HasInjectionIn M.carrier C (aleph1In M.carrier) := by
  let L₁ := sd.toSource.layout hg; let N₁ := M.extend _ hg
  let haδ := L₁.ord.mem_trans ha (sd.toSource.last hg)
  have hhor_ccc := (sd.chainAt hg).hor_ccc haδ
  obtain ⟨C₁, hC₁W, hC₁B, hSC₁, hC₁sz⟩ := exists_ground_cover_of_aleph2CC (L₁.world hH_a)
    (L₁.order hH_a) (layout_order_aleph2CC sd hg hX₁ haδ
      (by rw [sd.toSource.second hg]; exact isOrdinal_aleph2In.subset_of_mem ha) hH_a) hJ_a
    ((hX₁.preserved haδ).quiet hH_a _ hJ_a).aleph1
    (subset_genericExtension _ hH_a.one_mem (subset_genericExtension _ hg.one_mem hBM)) hSU hSB hSsz
  obtain ⟨C₂, hC₂N, hC₂B, hC₁C₂, hC₂sz⟩ := exists_ground_cover_of_aleph2CC N₁ (L₁.hor haδ)
    (hasAleph2CC_of_hasCCC hhor_ccc) hH_a (ccc_aleph1In_eq _ _ hhor_ccc hH_a)
    (subset_genericExtension _ hg.one_mem hBM) hC₁W hC₁B hC₁sz
  obtain ⟨C₃, hC₃M, hC₃B, hC₂C₃, hC₃sz⟩ := exists_ground_cover_of_aleph2CC M _ sd.toSource.cc hg
    (sd.toSource.first hg) hBM hC₂N hC₂B hC₂sz
  exact ⟨C₃, hC₃M, hC₃B, fun _ hx ↦ hC₂C₃ (hC₁C₂ (hSC₁ hx)), hC₃sz⟩

/-- Push a pair-antichain `A₀ ⊆ T × P.P` along an incompatibility-reflecting map `g ∈ U`. -/
theorem push_pair_antichain {U : CTM.{u}} {P Q : ForcingPoset U.carrier}
    {T A₀ F C g : ZFSet.{u}} (hTU : T ∈ U.carrier) (hA₀U : A₀ ∈ U.carrier) (hgU : g ∈ U.carrier)
    (hA₀pair : IsPairAntichain P T A₀) (hA₀unc : ¬ IsCountableIn U.carrier (dom A₀))
    (hA₀sub : ∀ x ∈ T, ∀ t ∈ P.P, ZFSet.pair x t ∈ A₀ → apply F t ⊆ C)
    (hg_mem : ∀ t ∈ P.P, apply F t ⊆ C → apply g t ∈ Q.P)
    (hg_refl : ∀ t ∈ P.P, apply F t ⊆ C → ∀ u ∈ P.P, apply F u ⊆ C →
      Q.Compat (apply g t) (apply g u) → P.Compat t u) :
    ∃ A' ∈ U.carrier, IsPairAntichain Q T A' ∧ ¬ IsCountableIn U.carrier (dom A') := by
  let : TransitiveModel U.carrier := U.model
  let A' := ZFSet.sep (fun z ↦ ∃ x ∈ T, ∃ t ∈ P.P,
    ZFSet.pair x t ∈ A₀ ∧ z = ZFSet.pair x (apply g t)) (ZFSet.prod T Q.P)
  have hA'U : A' ∈ U.carrier := sep_mem_of_definable
    ((by have := P.P_mem; zfdef [CaptureIteration.apply_def (V := U.carrier)] :
      Definable1 U.carrier fun z ↦ ∃ x ∈ T, ∃ t ∈ P.P, ZFSet.pair x t ∈ A₀ ∧
        ∃ q ∈ U.carrier, q = apply g t ∧ z = ZFSet.pair x q).of_iff fun _ _ ↦
      exists_congr fun _ ↦ and_congr_right fun _ ↦ exists_congr fun t ↦ and_congr_right fun ht ↦
        and_congr_right fun _ ↦ ⟨fun ⟨_, _, hq, hz⟩ ↦ hq ▸ hz,
          fun hz ↦ ⟨_, apply_mem hgU (TransitiveModel.trans P.P_mem ht), rfl, hz⟩⟩)
    (prod_mem hTU Q.P_mem)
  have hdom : dom A' = dom A₀ := ZFSet.ext fun x ↦ by
    simp only [mem_dom]
    exact ⟨fun ⟨_, hq⟩ ↦ let ⟨_, _, _, t, _, hxt, he⟩ := ZFSet.mem_sep.mp hq
        ⟨t, (ZFSet.pair_inj.mp he).1 ▸ hxt⟩,
      fun ⟨t, hxt⟩ ↦ let ⟨_, haT, _, hbP, hab⟩ := ZFSet.mem_prod.mp (hA₀pair.1 hxt)
        let ⟨h1, h2⟩ := ZFSet.pair_inj.mp hab
        ⟨apply g t, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨h1 ▸ haT, hg_mem t (h2 ▸ hbP) (hA₀sub x (h1 ▸ haT) t (h2 ▸ hbP) hxt)⟩,
          x, h1 ▸ haT, t, h2 ▸ hbP, hxt, rfl⟩⟩⟩
  exact ⟨A', hA'U, ⟨ZFSet.sep_subset, fun x₁ hx₁ _ _ x₂ hx₂ _ _ h₁ h₂ hne hc hcq ↦ by
      obtain ⟨_, _, _, t₁, ht₁, hxt₁, e₁⟩ := ZFSet.mem_sep.mp h₁
      obtain ⟨_, _, _, t₂, ht₂, hxt₂, e₂⟩ := ZFSet.mem_sep.mp h₂
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e₁; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e₂
      exact hA₀pair.2 x₁ hx₁ t₁ ht₁ x₂ hx₂ t₂ ht₂ hxt₁ hxt₂ hne hc
        (hg_refl t₁ ht₁ (hA₀sub x₁ hx₁ t₁ ht₁ hxt₁) t₂ ht₂ (hA₀sub x₂ hx₂ t₂ ht₂ hxt₂) hcq)⟩,
    hdom ▸ hA₀unc⟩

/-- Collect the forcing conditions appearing in a name `η` of size `≤ ℵ₁`. -/
theorem ran_name_small {V : Set ZFSet.{u}} [TransitiveModel V] {P η : ZFSet.{u}}
    (hηV : η ∈ V) (hηN : IsName P η) (hηsz : HasInjectionIn V η (aleph1In V)) :
    ran η ∈ V ∧ ran η ⊆ P ∧ HasInjectionIn V (ran η) (aleph1In V) :=
  ⟨ran_mem hηV, fun _ hp ↦ let ⟨_, hσp⟩ := mem_ran.mp hp
      let ⟨_, _, he, hp', _⟩ := isName_iff.mp hηN _ hσp; (ZFSet.pair_inj.mp he).2 ▸ hp',
    hasInjectionIn_trans (ran_mem hηV) hηV aleph1In_mem
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hηV) hηV
        ⟨ZFSet.pairSep (fun pr p ↦ ∃ σ ∈ V, pr = ZFSet.pair σ p) η (ran η),
          pairSep_mem (by zfdef) hηV (ran_mem hηV),
          ⟨Filling.pairSep_subset, fun _ hpr ↦ by
            obtain ⟨σ, p, rfl, _, _⟩ := isName_iff.mp hηN _ hpr
            have hσV := TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans hηV hpr)
              (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
            exact ⟨p, Filling.pair_mem_pairSep.mpr ⟨hpr, mem_ran.mpr ⟨σ, hpr⟩, σ, hσV, rfl⟩,
              fun _ hp' ↦ (ZFSet.pair_inj.mp
                (Filling.pair_mem_pairSep.mp hp').2.2.choose_spec.2).2.symm⟩⟩,
          fun p hp ↦ by
            obtain ⟨σ, hσp⟩ := mem_ran.mp hp
            have hσV := TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans hηV hσp)
              (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
            exact ⟨ZFSet.pair σ p, hσp, Filling.pair_mem_pairSep.mpr ⟨hσp, hp, σ, hσV, rfl⟩⟩⟩)
      hηsz⟩

/-- A nice name with pairs `(check one x, p)`, `p ∈ Q`, is a `Q`-name whenever `one ∈ Q`. -/
theorem isName_nice_of_subset {Q one η : ZFSet.{u}} (ho : one ∈ Q)
    (hpair : ∀ z ∈ η, ∃ x, ∃ p ∈ Q, z = ZFSet.pair (check one x) p) : IsName Q η :=
  isName_iff.mpr fun z hz ↦ let ⟨x, p, hp, he⟩ := hpair z hz
    ⟨check one x, p, he, hp, isName_check ho x⟩

/-- Union of two sets of size `≤ ℵ₁` has size `≤ ℵ₁`. -/
theorem union_size_aleph1 {V : Set ZFSet.{u}} [TransitiveModel V] {A B : ZFSet.{u}}
    (hAV : A ∈ V) (hBV : B ∈ V)
    (hAsz : HasInjectionIn V A (aleph1In V)) (hBsz : HasInjectionIn V B (aleph1In V)) :
    HasInjectionIn V (A ∪ B) (aleph1In V) :=
  hasInjectionIn_union_of_card aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
    hAV hBV hAsz hBsz

/-- Every singleton in `V` has size `≤ ℵ₁`. -/
theorem singleton_size_aleph1 {V : Set ZFSet.{u}} [TransitiveModel V] {x : ZFSet.{u}}
    (hxV : x ∈ V) : HasInjectionIn V {x} (aleph1In V) :=
  hasInjectionIn_trans (singleton_mem hxV) omega_mem aleph1In_mem
    (isCountableIn_singleton hxV) (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)

/-- A partial function with domain inside `aleph1In V` has size at most `aleph1In V`. -/
theorem func_on_aleph1_size {V : Set ZFSet.{u}} [TransitiveModel V] {f : ZFSet.{u}}
    (hfV : f ∈ V) (hf_fn : IsFunction f) (hf_dom : dom f ⊆ aleph1In V) :
    HasInjectionIn V f (aleph1In V) :=
  ⟨ZFSet.pairSep (fun p ξ ↦ ∃ b ∈ V, p = ZFSet.pair ξ b) f (aleph1In V),
    pairSep_mem (by zfdef) hfV aleph1In_mem, ⟨Filling.pairSep_subset, fun p hp ↦ by
      obtain ⟨ξ, b, rfl⟩ := hf_fn.1 p hp
      have hbV := TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans hfV hp)
        (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl))
      exact ⟨ξ, Filling.pair_mem_pairSep.mpr ⟨hp, hf_dom (mem_dom.mpr ⟨b, hp⟩), b, hbV, rfl⟩,
        fun _ hξ' ↦ (ZFSet.pair_inj.mp
          (Filling.pair_mem_pairSep.mp hξ').2.2.choose_spec.2).1.symm⟩⟩,
    fun _ _ _ _ ξ _ h₁ h₂ ↦ by
      obtain ⟨b₁, _, h1e⟩ := (Filling.pair_mem_pairSep.mp h₁).2.2
      obtain ⟨b₂, _, h2e⟩ := (Filling.pair_mem_pairSep.mp h₂).2.2
      rw [h1e, h2e]
      exact congrArg (ZFSet.pair ξ) (hf_fn.2 ξ b₁ b₂
        (h1e ▸ (Filling.pair_mem_pairSep.mp h₁).1)
        (h2e ▸ (Filling.pair_mem_pairSep.mp h₂).1))⟩

private theorem pairSep_mem_pair_left {U : Set ZFSet.{u}} [TransitiveModel U]
    {t α : ZFSet.{u}} (htU : t ∈ U) (hαU : α ∈ U) :
    ZFSet.pairSep (fun p β ↦ ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair β b) t α ∈ U :=
  pairSep_mem (by have := TransitiveModel.trans (M := U) omega_mem (zfNat_mem_omega 2); zfdef)
    htU hαU

/-- Every binary Souslin tree added by a `NoNew` forcing preserving `ω₁` is a subset of
`binPairs V`. -/
theorem souslin_subset_binPairs_ground {V : CTM.{u}} {Q : ForcingPoset V.carrier}
    (hno : NoNewReals.NoNew Q) {J : Set ZFSet.{u}} (hJ : IsGeneric Q J)
    (h1 : aleph1In (V.extend Q hJ).carrier = aleph1In V.carrier)
    {T : ZFSet.{u}} (hTU : T ∈ (V.extend Q hJ).carrier)
    (hT : IsBinarySouslinTreeIn (V.extend Q hJ).carrier T) : T ⊆ binPairs V.carrier := by
  let U := (V.extend Q hJ).carrier; let : TransitiveModel V.carrier := V.model
  let : TransitiveModel U := (V.extend Q hJ).model
  have hsub := subset_genericExtension Q hJ.one_mem
  intro t ht; obtain ⟨α, hα1, hf⟩ := hT.1 t ht
  have hαV := TransitiveModel.trans aleph1In_mem (h1 ▸ hα1)
  have htU := TransitiveModel.trans hTU ht
  have ht_cnt : IsCountableIn U t :=
    isCountableIn_of_hasInjectionIn htU (hsub hαV)
      ⟨ZFSet.pairSep (fun p β ↦ ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair β b) t α,
        pairSep_mem_pair_left htU (hsub hαV),
        ⟨Filling.pairSep_subset, fun p hp ↦ by
          obtain ⟨β, hβ, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
          exact ⟨β, Filling.pair_mem_pairSep.mpr ⟨hp, hβ, b, hb, rfl⟩,
            fun _ hγ ↦ (ZFSet.pair_inj.mp
              (Filling.pair_mem_pairSep.mp hγ).2.2.choose_spec.2).1.symm⟩⟩,
        fun _ hp₁ _ hp₂ β _ h₁ h₂ ↦ by
          obtain ⟨b₁, _, h1e⟩ := (Filling.pair_mem_pairSep.mp h₁).2.2
          obtain ⟨b₂, _, h2e⟩ := (Filling.pair_mem_pairSep.mp h₂).2.2
          rw [h1e, h2e]; rw [h1e] at hp₁; rw [h2e] at hp₂
          have hβd := (ZFSet.pair_mem_prod.mp (hf.1 hp₁)).1
          exact congrArg (ZFSet.pair β)
            ((hf.2 β hβd).choose_spec.2 b₁ hp₁ |>.trans
              ((hf.2 β hβd).choose_spec.2 b₂ hp₂).symm)⟩
      (hasInjectionIn_of_mem_cardSuccIn omega_mem hα1)
  have ht_sub : t ⊆ ZFSet.prod (aleph1In V.carrier) (zfNat.{u} 2) := fun _ hz ↦
    let ⟨β, hβ, b, hb, e⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    e ▸ ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.mem_trans hβ (h1 ▸ hα1), hb⟩
  have hPV : ZFSet.prod (aleph1In V.carrier) (zfNat.{u} 2) ∈ V.carrier :=
    prod_mem (M := V.carrier) aleph1In_mem
      (TransitiveModel.trans (M := V.carrier) omega_mem (zfNat_mem_omega 2))
  exact (mem_powersetIn hPV).mpr ⟨hno J hJ _ hPV t htU ht_sub ht_cnt, ht_sub⟩

private theorem definable2_matchZ {W : Set ZFSet.{u}} [TransitiveModel W]
    {S P1P gT fS one : ZFSet.{u}} (hSW : S ∈ W) (hP1W : P1P ∈ W) (hgTW : gT ∈ W)
    (hfSW : fS ∈ W) (honeW : one ∈ W) :
    Definable2 W fun ξ ζ ↦ ∃ x ∈ S, ∃ r ∈ P1P,
      apply gT ξ = ZFSet.pair (check one x) r ∧ apply fS ζ = x :=
  let hck := definable2_check honeW
  let happ := CaptureIteration.apply_def (V := W)
  (by zfdef [happ, hck] :
    Definable2 W fun ξ ζ ↦ ∃ x ∈ S, ∃ r ∈ P1P, ∃ g ∈ W, g = apply gT ξ ∧
      ∃ c ∈ W, c = check one x ∧ g = ZFSet.pair c r ∧
      ∃ fx ∈ W, fx = apply fS ζ ∧ fx = x).of_iff fun ρ hρ ↦
    exists_congr fun x ↦ and_congr_right fun hx ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
      ⟨fun ⟨_, _, rfl, _, _, rfl, h1, _, _, rfl, h2⟩ ↦ ⟨h1, h2⟩,
       fun ⟨h1, h2⟩ ↦ ⟨_, apply_mem hgTW (hρ 0), rfl,
         _, check_mem honeW (TransitiveModel.trans hSW hx), rfl, h1,
         _, apply_mem hfSW (hρ 1), rfl, h2⟩⟩

private theorem definable2_matchN {W : Set ZFSet.{u}} [TransitiveModel W]
    {S P1P gT etc one : ZFSet.{u}} (hSW : S ∈ W) (hP1W : P1P ∈ W) (hgTW : gT ∈ W)
    (hetcW : etc ∈ W) (honeW : one ∈ W) :
    Definable2 W fun ξ ν ↦ ∃ x ∈ S, ∃ r ∈ P1P,
      apply gT ξ = ZFSet.pair (check one x) r ∧ ZFSet.pair ν r ∈ etc :=
  let hck := definable2_check honeW
  let happ := CaptureIteration.apply_def (V := W)
  (by zfdef [happ, hck] :
    Definable2 W fun ξ ν ↦ ∃ x ∈ S, ∃ r ∈ P1P, ∃ g ∈ W, g = apply gT ξ ∧
      ∃ c ∈ W, c = check one x ∧ g = ZFSet.pair c r ∧ ZFSet.pair ν r ∈ etc).of_iff fun ρ hρ ↦
    exists_congr fun x ↦ and_congr_right fun hx ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
      ⟨fun ⟨_, _, rfl, _, _, rfl, h1, h2⟩ ↦ ⟨h1, h2⟩,
       fun ⟨h1, h2⟩ ↦ ⟨_, apply_mem hgTW (hρ 0), rfl,
         _, check_mem honeW (TransitiveModel.trans hSW hx), rfl, h1, h2⟩⟩

private theorem reconstruct_tree_name_mem {W_κ W_star : Set ZFSet.{u}}
    [TransitiveModel W_κ] [TransitiveModel W_star]
    {A1 S P1P fS gT τ_T one S_flat ζ_graph ν_graph e_tc tcC : ZFSet.{u}}
    (h1_W : aleph1In W_κ = A1) (h1_mem_s : aleph1In W_κ ∈ W_star)
    (h2_mem_s : zfNat.{u} 2 ∈ W_star) (hone_s : one ∈ W_star)
    (hP1_s : P1P ∈ W_star) (hetc_s : e_tc ∈ W_star)
    (hSbp : S ⊆ binPairs W_κ)
    (hfSf : (aleph1In W_κ).IsFunc S fS) (hfSs : ∀ x ∈ S, ∃ ξ ∈ aleph1In W_κ, ZFSet.pair ξ x ∈ fS)
    (hgTf : (aleph1In W_κ).IsFunc τ_T gT)
    (hgTs : ∀ z ∈ τ_T, ∃ ξ ∈ aleph1In W_κ, ZFSet.pair ξ z ∈ gT)
    (hτPairs : ∀ z ∈ τ_T, ∃ x ∈ S, ∃ r ∈ P1P, z = ZFSet.pair (check one x) r)
    (hSf_star : S_flat ∈ W_star) (hζ_star : ζ_graph ∈ W_star) (hν_star : ν_graph ∈ W_star)
    (hSf_iff : ∀ z, z ∈ S_flat ↔
      z ∈ ZFSet.prod A1 (ZFSet.prod A1 (zfNat.{u} 2)) ∧
      ∃ ζ ∈ aleph1In W_κ, ∃ q ∈ apply fS ζ, z = ZFSet.pair ζ q)
    (hζ_iff : ∀ pr, pr ∈ ζ_graph ↔ pr ∈ ZFSet.prod (aleph1In W_κ) (aleph1In W_κ) ∧
      ∃ ξ ∈ aleph1In W_κ, ∃ ζ ∈ aleph1In W_κ, pr = ZFSet.pair ξ ζ ∧
        (∃ x ∈ S, ∃ r ∈ P1P, apply gT ξ = ZFSet.pair (check one x) r ∧ apply fS ζ = x) ∧
        ∀ ζ' ∈ ζ, ¬ (∃ x ∈ S, ∃ r ∈ P1P, apply gT ξ = ZFSet.pair (check one x) r ∧ apply fS ζ' = x))
    (hνf : (aleph1In W_κ).IsFunc tcC ν_graph)
    (hνrel : ∀ ξ ∈ aleph1In W_κ, ∃ x ∈ S, ∃ r ∈ P1P,
      apply gT ξ = ZFSet.pair (check one x) r ∧ ZFSet.pair (apply ν_graph ξ) r ∈ e_tc)
    (he_tc_inj : ∀ ν r₁ r₂, ZFSet.pair ν r₁ ∈ e_tc → ZFSet.pair ν r₂ ∈ e_tc → r₁ = r₂) :
    τ_T ∈ W_star := by
  have h1W_mem : aleph1In W_κ ∈ W_κ := aleph1In_mem
  have h2W_mem : zfNat.{u} 2 ∈ W_κ := TransitiveModel.trans (M := W_κ) omega_mem (zfNat_mem_omega 2)
  let hck_s := definable2_check hone_s
  let recP (ξ pr : ZFSet.{u}) :=
    ∃ ζ ∈ aleph1In W_κ, ZFSet.pair ξ ζ ∈ ζ_graph ∧
    ∃ x ∈ W_star, (∀ q ∈ W_star, q ∈ x ↔ q ∈ ZFSet.prod (aleph1In W_κ) (zfNat.{u} 2) ∧
      ZFSet.pair ζ q ∈ S_flat) ∧
    ∃ ν ∈ W_star, ZFSet.pair ξ ν ∈ ν_graph ∧
    ∃ r ∈ P1P, ZFSet.pair ν r ∈ e_tc ∧ pr = ZFSet.pair (check one x) r
  have hrec_def : Definable2 W_star recP :=
    (by have := prod_mem h1_mem_s h2_mem_s; zfdef [hck_s] :
      Definable2 W_star fun ξ pr ↦
        ∃ ζ ∈ aleph1In W_κ, ZFSet.pair ξ ζ ∈ ζ_graph ∧
        ∃ x ∈ W_star, (∀ q ∈ W_star, q ∈ x ↔ q ∈ ZFSet.prod (aleph1In W_κ) (zfNat.{u} 2) ∧
          ZFSet.pair ζ q ∈ S_flat) ∧
        ∃ ν ∈ W_star, ZFSet.pair ξ ν ∈ ν_graph ∧
        ∃ r ∈ P1P, ZFSet.pair ν r ∈ e_tc ∧ ∃ c ∈ W_star, c = check one x ∧
          pr = ZFSet.pair c r).of_iff fun _ _ ↦
      exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      exists_congr fun x ↦ and_congr_right fun hx ↦ and_congr_right fun _ ↦
      exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        ⟨fun ⟨_, _, he, hpr⟩ ↦ he ▸ hpr, fun hpr ↦ ⟨_, check_mem hone_s hx, rfl, hpr⟩⟩
  have hrec_iff {ξ pr : ZFSet.{u}} (hξ : ξ ∈ aleph1In W_κ) : recP ξ pr ↔ pr = apply gT ξ :=
    ⟨fun ⟨ζ, hζ1, hξζ, x, hxS', hxiff, ν, _, hξν, r, _, hνr, hpr⟩ ↦ by
      subst hpr
      obtain ⟨_, _, _, _, _, he, ⟨x₀, _, r₀, _, hg₀, hfx₀⟩, _⟩ := (hζ_iff _).mp hξζ
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      have hfx : x = apply fS ζ := by
        have hfx_sub := ((mem_powersetIn (prod_mem h1W_mem h2W_mem)).mp
          (hSbp (apply_mem_codomain hfSf hζ1))).2
        have hfx_eq : apply fS ζ = ZFSet.sep (fun q ↦ ZFSet.pair ζ q ∈ S_flat)
            (ZFSet.prod (aleph1In W_κ) (zfNat.{u} 2)) := ZFSet.ext fun q ↦ by
          rw [ZFSet.mem_sep]
          exact ⟨fun hq ↦ ⟨hfx_sub hq, (hSf_iff _).mpr
              ⟨ZFSet.pair_mem_prod.mpr ⟨h1_W ▸ hζ1, h1_W ▸ hfx_sub hq⟩, ζ, hζ1, q, hq, rfl⟩⟩,
            fun ⟨_, hs⟩ ↦ by
              obtain ⟨_, ζ', _, q', hq', he⟩ := (hSf_iff _).mp hs
              obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he; exact h1 ▸ h2 ▸ hq'⟩
        have hfx_W : apply fS ζ ∈ W_star := hfx_eq ▸ sep_mem_of_definable
          (by have := TransitiveModel.trans h1_mem_s hζ1; zfdef) (prod_mem h1_mem_s h2_mem_s)
        exact (CaptureIteration.internal_ext hxS' hfx_W).mpr fun q hq ↦ by
          rw [hfx_eq, ZFSet.mem_sep]; exact hxiff q hq
      have hνeq := (apply_eq_of_mem (isFunction_of_isFunc hνf) hξν).symm
      obtain ⟨_, _, r₁, _, hg₁, hνe⟩ := hνrel ξ hξ
      have hreq := (he_tc_inj ν r r₁ hνr (hνeq ▸ hνe)).trans
        (ZFSet.pair_inj.mp (hg₁.symm.trans hg₀)).2
      rw [hfx, hfx₀, hreq, hg₀],
     fun hpr ↦ by
      subst hpr
      have hm_ex : ∃ ζ ∈ aleph1In W_κ,
          ∃ x ∈ S, ∃ r ∈ P1P, apply gT ξ = ZFSet.pair (check one x) r ∧ apply fS ζ = x := by
        obtain ⟨x, hxS, r, hrP, hge⟩ := hτPairs _ (apply_mem_codomain hgTf hξ)
        obtain ⟨ζ, hζ1, hζx⟩ := hfSs x hxS
        exact ⟨ζ, hζ1, x, hxS, r, hrP, hge, apply_eq_of_mem (isFunction_of_isFunc hfSf) hζx⟩
      obtain ⟨ζ, hζ1, ⟨x, hxS, r, hrP, hge, hfx⟩, hζmin⟩ :=
        exists_mem_min_ord isOrdinal_aleph1In hm_ex
      let x_rec := ZFSet.sep (fun q ↦ ZFSet.pair ζ q ∈ S_flat)
        (ZFSet.prod (aleph1In W_κ) (zfNat.{u} 2))
      have hx_sub := ((mem_powersetIn (prod_mem h1W_mem h2W_mem)).mp (hSbp hxS)).2
      have hx_eq : x_rec = x := ZFSet.ext fun q ↦ by
        rw [ZFSet.mem_sep]
        exact ⟨fun ⟨_, hs⟩ ↦ by
            obtain ⟨_, ζ', _, q', hq', he⟩ := (hSf_iff _).mp hs
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact hfx ▸ hq',
          fun hq ↦ ⟨hx_sub hq, (hSf_iff _).mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨h1_W ▸ hζ1, h1_W ▸ hx_sub hq⟩, ζ, hζ1, q, hfx.symm ▸ hq, rfl⟩⟩⟩
      let ν := apply ν_graph ξ
      have hξν := pair_apply_mem (isFunction_of_isFunc hνf) ((dom_eq_of_isFunc hνf).symm ▸ hξ)
      obtain ⟨_, _, r', _, hge', hνr'⟩ := hνrel ξ hξ
      exact ⟨ζ, hζ1, (hζ_iff _).mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hζ1⟩, ξ, hξ, ζ, hζ1, rfl,
          ⟨x, hxS, r, hrP, hge, hfx⟩, hζmin⟩,
        x_rec, sep_mem_of_definable (by have := TransitiveModel.trans h1_mem_s hζ1; zfdef)
          (prod_mem h1_mem_s h2_mem_s), fun _ _ ↦ ZFSet.mem_sep,
        ν, TransitiveModel.trans (ran_mem hν_star) (mem_ran.mpr ⟨ξ, hξν⟩), hξν,
        r, hrP, (ZFSet.pair_inj.mp (hge.symm.trans hge')).2 ▸ hνr', by rw [hx_eq, hge]⟩⟩
  obtain ⟨Rτ, hRτ_star, hRτ_iff⟩ := replacement_of_definable hrec_def h1_mem_s fun ξ hξ ↦ by
    obtain ⟨g, hge⟩ := mem_dom.mp ((dom_eq_of_isFunc hgTf).symm ▸ hξ)
    have hgeq := (apply_eq_of_mem (isFunction_of_isFunc hgTf) hge).symm
    obtain ⟨ζ, hζ1, hξζ, x, hxS', hxiff, ν, hνW', hξν, r, hrP, hνr, hpr⟩ := (hrec_iff hξ).mpr hgeq
    exact ⟨g, ⟨hpr ▸ pair_mem (check_mem hone_s hxS') (TransitiveModel.trans hP1_s hrP),
      ζ, hζ1, hξζ, x, hxS', hxiff, ν, hνW', hξν, r, hrP, hνr, hpr⟩,
      fun _ ⟨_, hg'⟩ ↦ ((hrec_iff hξ).mp hg').trans hgeq.symm⟩
  have hτ_eq : Rτ = τ_T := ZFSet.ext fun pr ↦ by
    rw [hRτ_iff]; exact ⟨fun ⟨_, ξ, hξ, hr⟩ ↦ (hrec_iff hξ).mp hr ▸ apply_mem_codomain hgTf hξ,
      fun hpr ↦ by
        obtain ⟨ξ, hξ, hξpr⟩ := hgTs pr hpr
        have hgeq := (apply_eq_of_mem (isFunction_of_isFunc hgTf) hξpr).symm
        obtain ⟨ζ, hζ1, hξζ, x, hxS', hxiff, ν, hνW', hξν, r, hrP, hνr, hpe⟩ :=
          (hrec_iff hξ).mpr hgeq
        exact ⟨hpe ▸ pair_mem (check_mem hone_s hxS') (TransitiveModel.trans hP1_s hrP),
          ξ, hξ, ζ, hζ1, hξζ, x, hxS', hxiff, ν, hνW', hξν, r, hrP, hνr, hpe⟩⟩
  exact hτ_eq ▸ hRτ_star

/-- Descend a nice `order_{i₁}`-name `τ_T ∈ W_κ` supported on `S ⊆ binPairs` of size `≤ ℵ₁`
to a proper cut `i_* ∈ κ` above `i₁` such that `τ_T ∈ W_{i_*}` and `p₀_raw ∈ (hor_{i_*}).P`. -/
theorem descend_nice_tree_name {hP : PowerBase M} (sd : SourceData hP) {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {H_κ : Set ZFSet.{u}}
    (hH_κ : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H_κ)
    (h1_W : aleph1In ((sd.toSource.layout hg).world hH_κ).carrier =
      aleph1In (M.extend _ hg).carrier)
    {i₁ : ZFSet.{u}} (hi₁ : i₁ ∈ aleph2In M.carrier) {S τ_T p₀_raw : ZFSet.{u}}
    (hSW : S ∈ ((sd.toSource.layout hg).world hH_κ).carrier)
    (hSbp : S ⊆ binPairs ((sd.toSource.layout hg).world hH_κ).carrier)
    (hSsz : HasInjectionIn ((sd.toSource.layout hg).world hH_κ).carrier S
      (aleph1In ((sd.toSource.layout hg).world hH_κ).carrier))
    (hSne : ∃ s, s ∈ S) (hτW : τ_T ∈ ((sd.toSource.layout hg).world hH_κ).carrier)
    (hτsz : HasInjectionIn ((sd.toSource.layout hg).world hH_κ).carrier τ_T
      (aleph1In ((sd.toSource.layout hg).world hH_κ).carrier))
    (hτne : ∃ z, z ∈ τ_T)
    (hτPairs : ∀ z ∈ τ_T, ∃ x ∈ S, ∃ r ∈ ((sd.toSource.layout hg).order
        (((sd.toSource.layout hg).cut ((sd.toSource.layout hg).ord.mem_trans hi₁
          (sd.toSource.last hg)) (sd.toSource.last hg)
          (isOrdinal_aleph2In.subset_of_mem hi₁)).generic hH_κ)).P,
      z = ZFSet.pair (check ((sd.toSource.layout hg).order hH_κ).one x) r)
    (hp₀_in : p₀_raw ∈ ((sd.toSource.layout hg).hor (sd.toSource.last hg)).P) :
    let L₁ := sd.toSource.layout hg; let hκδ := sd.toSource.last hg
    ∃ i_star, ∃ hi_star : i_star ∈ aleph2In M.carrier, ∃ hi_star_δ : i_star ∈ L₁.δ,
      i₁ ⊆ i_star ∧
      τ_T ∈ (L₁.world ((L₁.cut hi_star_δ hκδ (isOrdinal_aleph2In.subset_of_mem hi_star)).generic
        hH_κ)).carrier ∧ p₀_raw ∈ (L₁.hor hi_star_δ).P := by
  let L₁ := sd.toSource.layout hg; let N₁ := M.extend _ hg; let d := sd.chainAt hg
  let κ := aleph2In M.carrier; let hκδ := sd.toSource.last hg; let W_κ := (L₁.world hH_κ).carrier
  let : TransitiveModel N₁.carrier := N₁.model; let : TransitiveModel W_κ := (L₁.world hH_κ).model
  have hκ_eq : d.κ = κ := (sd.chain hg).choose_spec.1
  have hhor_2cc := hasAleph2CC_of_hasCCC (d.hor_ccc hκδ)
  have hi₁δ := L₁.ord.mem_trans hi₁ hκδ
  let hH_i₁ := (L₁.cut hi₁δ hκδ (isOrdinal_aleph2In.subset_of_mem hi₁)).generic hH_κ
  let P₁ := L₁.order hH_i₁
  obtain ⟨fS, hfSW, hfSf, hfSs⟩ :=
    hasSurjectionIn_of_hasInjectionIn hSW aleph1In_mem hSne.choose_spec hSsz
  obtain ⟨gT, hgTW, hgTf, hgTs⟩ :=
    hasSurjectionIn_of_hasInjectionIn hτW aleph1In_mem hτne.choose_spec hτsz
  have h1W_mem : aleph1In W_κ ∈ W_κ := aleph1In_mem
  have h2W_mem : zfNat.{u} 2 ∈ W_κ := TransitiveModel.trans (M := W_κ) omega_mem (zfNat_mem_omega 2)
  have h2N : zfNat.{u} 2 ∈ N₁.carrier :=
    TransitiveModel.trans (M := N₁.carrier) omega_mem (zfNat_mem_omega 2)
  let BS := ZFSet.prod (aleph1In N₁.carrier) (ZFSet.prod (aleph1In N₁.carrier) (zfNat.{u} 2))
  have hBS_N :=
    prod_mem (M := N₁.carrier) aleph1In_mem (prod_mem (M := N₁.carrier) aleph1In_mem h2N)
  have hBS_W : BS = ZFSet.prod (aleph1In W_κ) (ZFSet.prod (aleph1In W_κ) (zfNat.{u} 2)) := by
    dsimp only [BS]; rw [h1_W]
  have hBS_Wm : BS ∈ W_κ :=
    hBS_W ▸ prod_mem (M := W_κ) h1W_mem (prod_mem (M := W_κ) h1W_mem h2W_mem)
  let S_flat := ZFSet.sep (fun z ↦ ∃ ξ ∈ aleph1In W_κ, ∃ p ∈ apply fS ξ, z = ZFSet.pair ξ p) BS
  have hSf_W : S_flat ∈ W_κ := sep_mem_of_definable
    ((by have := hfSW; have := h1W_mem; zfdef [CaptureIteration.apply_def (V := W_κ)] :
      Definable1 W_κ fun z ↦ ∃ ξ ∈ aleph1In W_κ, ∃ X ∈ W_κ, X = apply fS ξ ∧ ∃ p ∈ X,
        z = ZFSet.pair ξ p).of_iff fun _ _ ↦ exists_congr fun ξ ↦ and_congr_right fun hξ ↦
      ⟨fun ⟨_, _, rfl, h⟩ ↦ h,
       fun h ↦ ⟨_, apply_mem hfSW (TransitiveModel.trans h1W_mem hξ), rfl, h⟩⟩)
    hBS_Wm
  have hSf_sz : HasInjectionIn W_κ S_flat (aleph1In W_κ) :=
    hasInjectionIn_trans hSf_W hBS_Wm h1W_mem (hasInjectionIn_of_subset hSf_W ZFSet.sep_subset)
      (hBS_W ▸ size_product 1 h1W_mem (prod_mem (M := W_κ) h1W_mem h2W_mem)
        (hasInjectionIn_refl h1W_mem)
        (size_product 1 h1W_mem h2W_mem (hasInjectionIn_refl h1W_mem)
          (hasInjectionIn_of_subset h2W_mem fun _ h ↦
            omega_subset_aleph1In (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) h))))
  let one := (L₁.order hH_κ).one
  have honeW := TransitiveModel.trans (L₁.order hH_κ).P_mem (L₁.order hH_κ).one_mem_P
  have hP1W := (L₁.cut hi₁δ hκδ (isOrdinal_aleph2In.subset_of_mem hi₁)).extension H_κ P₁.P_mem
  let matchZ (ξ ζ : ZFSet.{u}) :=
    ∃ x ∈ S, ∃ r ∈ P₁.P, apply gT ξ = ZFSet.pair (check one x) r ∧ apply fS ζ = x
  have hmatchZ_def : Definable2 W_κ matchZ := definable2_matchZ hSW hP1W hgTW hfSW honeW
  let ζ_graph := ZFSet.sep (fun pr ↦ ∃ ξ ∈ aleph1In W_κ, ∃ ζ ∈ aleph1In W_κ,
      pr = ZFSet.pair ξ ζ ∧ matchZ ξ ζ ∧ ∀ ζ' ∈ ζ, ¬ matchZ ξ ζ')
    (ZFSet.prod (aleph1In W_κ) (aleph1In W_κ))
  have hζ_W : ζ_graph ∈ W_κ := sep_mem_of_definable (by zfdef [hmatchZ_def])
    (prod_mem h1W_mem h1W_mem)
  have hζ_fn : IsFunction ζ_graph :=
    ⟨fun _ h ↦ let ⟨_, ξ, _, ζ, _, e, _⟩ := ZFSet.mem_sep.mp h; ⟨ξ, ζ, e⟩,
     fun ξ ζ₁ ζ₂ h₁ h₂ ↦ by
       obtain ⟨_, _, _, h1ζ₁, he₁, hm₁, hn₁⟩ := (ZFSet.mem_sep.mp h₁).2
       obtain ⟨_, _, _, h1ζ₂, he₂, hm₂, hn₂⟩ := (ZFSet.mem_sep.mp h₂).2
       obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
       rcases (isOrdinal_aleph1In.mem h1ζ₁).mem_trichotomous (isOrdinal_aleph1In.mem h1ζ₂)
         with hlt | rfl | hgt
       · exact (hn₂ ζ₁ hlt hm₁).elim
       · rfl
       · exact (hn₁ ζ₂ hgt hm₂).elim⟩
  have hζ_sz := func_on_aleph1_size hζ_W hζ_fn fun _ hξ ↦
    let ⟨_, hζ⟩ := mem_dom.mp hξ; (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hζ)).1
  let tcC := tc (L₁.code i₁); have htcC_N := tc_mem (L₁.name hi₁δ).mem
  obtain ⟨E_tc, hE_tc_N, hE_tc_isN, hE_tc_val⟩ := exists_evalGraph_name (L₁.hor hi₁δ) htcC_N
  let e_tc := val (part (L₁.hor hi₁δ) H_κ) E_tc
  have he_tc_Wi₁ : e_tc ∈ (L₁.world hH_i₁).carrier := ⟨E_tc, hE_tc_N, hE_tc_isN, rfl⟩
  have he_tc_W := (L₁.cut hi₁δ hκδ (isOrdinal_aleph2In.subset_of_mem hi₁)).extension H_κ he_tc_Wi₁
  let matchN (ξ ν : ZFSet.{u}) :=
    ∃ x ∈ S, ∃ r ∈ P₁.P, apply gT ξ = ZFSet.pair (check one x) r ∧ ZFSet.pair ν r ∈ e_tc
  have hmatchN_def : Definable2 W_κ matchN := definable2_matchN hSW hP1W hgTW he_tc_W honeW
  obtain ⟨Bν, hBνW, hBνcov⟩ := collection_of_definable hmatchN_def h1W_mem fun ξ hξ ↦ by
    obtain ⟨x, hxS, r, hrP, he⟩ := hτPairs _ (apply_mem_codomain hgTf hξ)
    obtain ⟨ν, hνtc, hνN, hνv⟩ := exists_cond_name_in_tc_of_record (L₁.name hi₁δ).isName
      (L₁.live hH_i₁).code hrP
    exact ⟨ν, (L₁.cut hi₁δ hκδ (isOrdinal_aleph2In.subset_of_mem hi₁)).extension H_κ
      (subset_genericExtension _ hH_i₁.one_mem (TransitiveModel.trans htcC_N hνtc)),
      x, hxS, r, hrP, he, (hE_tc_val hH_i₁.one_mem _).mpr ⟨ν, hνtc, hνN, hνv ▸ rfl⟩⟩
  obtain ⟨ν_graph, hνW, hνf, hνrel⟩ := exists_selector_of_definable h1W_mem hBνW hmatchN_def hBνcov
  have hν_sub : ν_graph ⊆ ZFSet.prod (aleph1In N₁.carrier) tcC := fun _ hz ↦ by
    obtain ⟨ξ, hξ, _, _, rfl⟩ := ZFSet.mem_prod.mp (hνf.1 hz)
    obtain ⟨_, _, _, _, _, he⟩ := hνrel ξ hξ
    obtain ⟨_, hν'tc, -, hpe⟩ := (hE_tc_val hH_i₁.one_mem _).mp
      ((apply_eq_of_mem (isFunction_of_isFunc hνf) hz).symm ▸ he)
    exact ZFSet.pair_mem_prod.mpr ⟨h1_W ▸ hξ, (ZFSet.pair_inj.mp hpe).1 ▸ hν'tc⟩
  have hν_sz := func_on_aleph1_size hνW (isFunction_of_isFunc hνf) fun _ hξ ↦
    let ⟨_, hν⟩ := mem_dom.mp hξ; (ZFSet.pair_mem_prod.mp (hνf.1 hν)).1
  obtain ⟨_, _, _, _, η_S, hηSN, hηSisN, hηSv, hηSp, hηSsz⟩ :=
    exists_nice_name_of_small_subset N₁ (L₁.hor hκδ) hhor_2cc hH_κ h1_W
      hBS_N hSf_W ZFSet.sep_subset hSf_sz
  obtain ⟨_, _, _, _, η_ζ, hηζN, hηζisN, hηζv, hηζp, hηζsz⟩ :=
    exists_nice_name_of_small_subset N₁ (L₁.hor hκδ) hhor_2cc hH_κ h1_W
      (prod_mem aleph1In_mem aleph1In_mem) hζ_W (fun _ hz ↦
        let ⟨a, ha, b, hb, e⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
        e ▸ ZFSet.pair_mem_prod.mpr ⟨h1_W ▸ ha, h1_W ▸ hb⟩) hζ_sz
  obtain ⟨_, _, _, _, η_ν, hηνN, hηνisN, hηνv, hηνp, hηνsz⟩ :=
    exists_nice_name_of_small_subset N₁ (L₁.hor hκδ) hhor_2cc hH_κ h1_W
      (prod_mem aleph1In_mem htcC_N) hνW hν_sub hν_sz
  obtain ⟨hrS_N, hrS_sub, hrS_sz⟩ := ran_name_small hηSN hηSisN hηSsz
  obtain ⟨hrζ_N, hrζ_sub, hrζ_sz⟩ := ran_name_small hηζN hηζisN hηζsz
  obtain ⟨hrν_N, hrν_sub, hrν_sz⟩ := ran_name_small hηνN hηνisN hηνsz
  let U_cond := ({p₀_raw} ∪ ran η_S) ∪ (ran η_ζ ∪ ran η_ν)
  have hp₀N := TransitiveModel.trans (L₁.hor hκδ).P_mem hp₀_in
  obtain ⟨j, hjd, hU_j⟩ := exists_hor_cut_of_small_subset d
    (hκ_eq.trans (sd.toSource.second hg).symm)
    (union_mem (union_mem (singleton_mem hp₀N) hrS_N) (union_mem hrζ_N hrν_N))
    (fun p hp ↦ by
      have hcast : ∀ {a b} (hab : a = b) (ha : a ∈ d.δ) (hb : b ∈ d.δ),
          d.horPoset ha = d.horPoset hb := by rintro _ _ rfl _ _; rfl
      rw [hcast hκ_eq (ZFSet.mem_insert d.κ d.κ) hκδ]
      rcases ZFSet.mem_union.mp hp with hp | hp <;> rcases ZFSet.mem_union.mp hp with hp | hp
      · exact (ZFSet.mem_singleton.mp hp) ▸ hp₀_in
      · exact hrS_sub hp
      · exact hrζ_sub hp
      · exact hrν_sub hp)
    (union_size_aleph1 (union_mem (singleton_mem hp₀N) hrS_N) (union_mem hrζ_N hrν_N)
      (union_size_aleph1 (singleton_mem hp₀N) hrS_N (singleton_size_aleph1 hp₀N) hrS_sz)
      (union_size_aleph1 hrζ_N hrν_N hrζ_sz hrν_sz))
  let i_star := i₁ ∪ j
  have hi_star : i_star ∈ κ := by
    have hjκ : j ∈ κ := hκ_eq ▸ hjd
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem hi₁)
      (isOrdinal_aleph2In.mem hjκ) with hlt | rfl | hgt
    · exact (ZFSet.ext fun _ ↦ ⟨fun h ↦ (ZFSet.mem_union.mp h).elim
          (fun hx ↦ (isOrdinal_aleph2In.mem hjκ).isTransitive _ hlt hx) id,
        fun h ↦ ZFSet.mem_union.mpr (.inr h)⟩ : i_star = j) ▸ hjκ
    · exact (ZFSet.ext fun _ ↦ by simp [i_star] : i_star = i₁) ▸ hi₁
    · exact (ZFSet.ext fun _ ↦ ⟨fun h ↦ (ZFSet.mem_union.mp h).elim id
          (fun hx ↦ (isOrdinal_aleph2In.mem hi₁).isTransitive _ hgt hx),
        fun h ↦ ZFSet.mem_union.mpr (.inl h)⟩ : i_star = i₁) ▸ hi₁
  have hi_star_δ := L₁.ord.mem_trans hi_star hκδ
  have hi₁_le : i₁ ⊆ i_star := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  have hUc_star : U_cond ⊆ (L₁.hor hi_star_δ).P := fun _ hp ↦
    (d.hor_cut (d.δ_ord.mem_trans hjd (ZFSet.mem_insert d.κ d.κ)) hi_star_δ
      fun _ h ↦ ZFSet.mem_union.mpr (.inr h)).sub (hU_j hp)
  have hone_eq := (d.hor_top hκδ).trans (d.hor_top hi_star_δ).symm
  let hH_star := (L₁.cut hi_star_δ hκδ (isOrdinal_aleph2In.subset_of_mem hi_star)).generic hH_κ
  let W_star := (L₁.world hH_star).carrier; let : TransitiveModel W_star := (L₁.world hH_star).model
  have hsub_i₁_star : (L₁.world hH_i₁).carrier ⊆ W_star := by
    have h1 := (L₁.cut hi₁δ hi_star_δ hi₁_le).extension (part (L₁.hor hi_star_δ) H_κ)
    rwa [(Set.ext fun _ ↦ ⟨fun ⟨a, _, c⟩ ↦ ⟨a, c⟩,
      fun ⟨a, c⟩ ↦ ⟨a, (L₁.cut hi₁δ hi_star_δ hi₁_le).sub a, c⟩⟩ :
      part (L₁.hor hi₁δ) (part (L₁.hor hi_star_δ) H_κ) = part (L₁.hor hi₁δ) H_κ)] at h1
  have hlift_mem {B₀ η v : ZFSet.{u}} (hηN : η ∈ N₁.carrier)
      (hp : ∀ z ∈ η, ∃ x ∈ B₀, ∃ p ∈ (L₁.hor hκδ).P, z = ZFSet.pair (check (L₁.hor hκδ).one x) p)
      (hr : ran η ⊆ U_cond) (hv : val H_κ η = v) : v ∈ W_star := by
    have hNs : IsName (L₁.hor hi_star_δ).P η := isName_nice_of_subset (L₁.hor hi_star_δ).one_mem_P
      fun z hz ↦ let ⟨x, _, p, _, he⟩ := hp z hz
        ⟨x, p, hUc_star (hr (mem_ran.mpr ⟨_, he ▸ hz⟩)), hone_eq ▸ he⟩
    exact (CaptureStages.lift (L₁.cut hi_star_δ hκδ (isOrdinal_aleph2In.subset_of_mem hi_star))
      hNs (G := H_κ)).2.trans hv ▸ ⟨η, hηN, hNs, rfl⟩
  have hSf_star := hlift_mem hηSN hηSp
    (fun _ h ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr h)))) hηSv
  have hζ_star := hlift_mem hηζN hηζp
    (fun _ h ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl h)))) hηζv
  have hν_star := hlift_mem hηνN hηνp
    (fun _ h ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr h)))) hηνv
  have h1_star_eq : aleph1In W_star = aleph1In W_κ :=
    (ccc_aleph1In_eq _ _ (d.hor_ccc hi_star_δ) hH_star).trans h1_W.symm
  have h1_mem_s : aleph1In W_κ ∈ W_star := h1_star_eq ▸ aleph1In_mem
  have h2_mem_s : zfNat.{u} 2 ∈ W_star :=
    TransitiveModel.trans (M := W_star) omega_mem (zfNat_mem_omega 2)
  have hone_s : one ∈ W_star := by
    change (L₁.order hH_κ).one ∈ W_star; rw [(L₁.live hH_κ).top]; exact empty_mem W_star
  exact ⟨i_star, hi_star, hi_star_δ, hi₁_le,
    reconstruct_tree_name_mem (W_κ := W_κ) (W_star := W_star) h1_W h1_mem_s h2_mem_s hone_s
      (hsub_i₁_star P₁.P_mem) (hsub_i₁_star he_tc_Wi₁) hSbp hfSf hfSs hgTf hgTs hτPairs
      hSf_star hζ_star hν_star (fun _ ↦ ZFSet.mem_sep) (fun _ ↦ ZFSet.mem_sep) hνf hνrel
      (fun ν r₁ r₂ h₁ h₂ ↦ by
        obtain ⟨ν₁, _, _, he₁⟩ := (hE_tc_val hH_i₁.one_mem _).mp h₁
        obtain ⟨ν₂, _, _, he₂⟩ := (hE_tc_val hH_i₁.one_mem _).mp h₂
        have hνeq := (ZFSet.pair_inj.mp he₁).1.symm.trans (ZFSet.pair_inj.mp he₂).1
        exact (ZFSet.pair_inj.mp he₁).2.trans (hνeq ▸ (ZFSet.pair_inj.mp he₂).2.symm)),
    hUc_star (ZFSet.mem_union.mpr
      (.inl (ZFSet.mem_union.mpr (.inl (ZFSet.mem_singleton.mpr rfl)))))⟩

end TopologyByExample.Forcing.CaptureFinal
