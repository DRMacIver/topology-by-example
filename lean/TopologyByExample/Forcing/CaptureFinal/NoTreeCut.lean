/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.NoTreeReflect
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# Bounding a putative final binary Souslin tree below a proper cut

Proves that any binary Souslin tree `T` in the final model `W_final = N₁[H_κ][J_κ]` has:
- a `P`-name `τ_T ∈ W_{i_*}` for some cut `i_* < κ` with `T = val J_{i_*} τ_T`,
- a `hor_{i_*}`-name `η_T ∈ N₁` for `τ_T`,
- a condition `r₀ ∈ (L.order hH_{i_*}).P` with a `hor_{i_*}`-name `η_r₀ ∈ N₁` forcing
  `IsBinarySouslinTreeIn`,
- a condition `p₀ ∈ (L.hor h_{i_*}).P` forcing that `r₀` forces `IsBinarySouslinTreeIn`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull CaptureSymmetry CaptureMixed CaptureStages
open TreePoset

/-- Any subset of `aleph2In V` in `V` of size at most `aleph1In V` is bounded strictly below
`aleph2In V`. -/
theorem bounded_below_aleph2_mem {V : Set ZFSet.{u}} [TransitiveModel V] {S : ZFSet.{u}}
    (hSM : S ∈ V) (hSsub : S ⊆ aleph2In V)
    (hSsz : HasInjectionIn V S (aleph1In V)) :
    ∃ β ∈ aleph2In V, S ⊆ β := by
  rcases ZFSet.eq_empty_or_nonempty S with rfl | ⟨x₀, hx₀⟩
  · exact ⟨∅, isOrdinal_aleph2In.mem_trans (by simp)
      (isOrdinal_aleph2In.mem_trans omega_mem_aleph1In aleph1In_mem_aleph2In), ZFSet.empty_subset _⟩
  · obtain ⟨h2reg, -⟩ := isRegularCardinalIn_cardSuccIn (M := V)
      aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
    obtain ⟨g, hgV, hgf, hgs⟩ :=
      hasSurjectionIn_of_hasInjectionIn hSM aleph1In_mem hx₀ hSsz
    have hg2 : ZFSet.IsFunc (aleph1In V) (aleph2In V) g := ⟨fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hSsub hb⟩, hgf.2⟩
    obtain ⟨β, hβ, hβub⟩ := h2reg.2.2 (aleph1In V) aleph1In_mem_aleph2In g hgV hg2
    refine ⟨β, hβ, fun s hs ↦ ?_⟩
    obtain ⟨ξ, hξ, hξs⟩ := hgs s hs
    exact (apply_eq_of_mem (isFunction_of_isFunc hg2) hξs).symm ▸ hβub ξ hξ

/-- `aleph2In V` is never of countable cofinality in `V`. -/
theorem not_short_aleph2 {V : Set ZFSet.{u}} [TransitiveModel V] :
    ¬ Short V (aleph2In V) := by
  rintro ⟨X, hXV, hXsub, hXcnt, hU⟩
  have hXsz : HasInjectionIn V X (aleph1In V) :=
    hasInjectionIn_trans hXV omega_mem aleph1In_mem hXcnt
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  obtain ⟨β, hβ, hXβ⟩ := bounded_below_aleph2_mem hXV hXsub hXsz
  have hβ_in : β ∈ aleph2In V := hβ
  have hmem : β ∈ ZFSet.sUnion X := hU ▸ hβ_in
  obtain ⟨x, hxX, hβx⟩ := ZFSet.mem_sUnion.mp hmem
  exact ZFSet.mem_irrefl β ((isOrdinal_aleph2In.mem hβ).mem_trans hβx (hXβ hxX))

/-- Every condition in `d.horPoset hκδ` appears at some proper cut `j ∈ d.κ`. -/
theorem exists_hor_cut_below {N : CTM.{u}} (d : CaptureHorizontal.ChainData N)
    (hκ : d.κ = aleph2In N.carrier) {p : ZFSet.{u}}
    (hp : p ∈ (d.horPoset (ZFSet.mem_insert d.κ d.κ)).P) :
    ∃ j, ∃ hj : j ∈ d.κ, p ∈ (d.horPoset (d.δ_ord.mem_trans hj (ZFSet.mem_insert d.κ d.κ))).P :=
  d.continuous d.κ (ZFSet.mem_insert d.κ d.κ)
    ⟨(ZFSet.isOrdinal_empty.subset_iff_eq_or_mem d.κ_limit.1).mp (ZFSet.empty_subset _)
        |>.resolve_left (Ne.symm d.κ_limit.2.1),
      fun h ↦ ZFSet.mem_irrefl d.κ.sUnion
        (ZFSet.mem_sUnion.mpr ⟨insert d.κ.sUnion d.κ.sUnion, d.κ_limit.2.2 _ h,
          ZFSet.mem_insert _ _⟩)⟩
    (hκ ▸ not_short_aleph2) p hp

/-- Every condition in `L.order hH` at the final cut `κ` appears at some proper cut `j ∈ κ`. -/
theorem exists_ord_cut_below {N : CTM.{u}} {L : Layout N}
    (hκ : aleph2In N.carrier ∈ L.δ) (hκlim : Limit (aleph2In N.carrier))
    {H : Set ZFSet.{u}} (hH : IsGeneric (L.hor hκ) H)
    (h1 : aleph1In (L.world hH).carrier = aleph1In N.carrier)
    (h2 : aleph2In (L.world hH).carrier = aleph2In N.carrier)
    {r : ZFSet.{u}} (hr : r ∈ (L.order hH).P) :
    ∃ j, ∃ hj : j ∈ aleph2In N.carrier,
      r ∈ (L.old hH (L.ord.mem_trans hj hκ) ((L.ord.mem hκ).subset_of_mem hj)).P := by
  have _ := h1
  have hns : ¬ Short (L.world hH).carrier (aleph2In N.carrier) :=
    fun h ↦ not_short_aleph2 (V := (L.world hH).carrier) (by rw [h2]; exact h)
  exact L.direct hH hκlim hns hr

/-- Every binary Souslin tree in `V` has size at most `aleph1In V`. -/
theorem souslin_tree_has_inj_aleph1 {V : Set ZFSet.{u}} [TransitiveModel V] {T : ZFSet.{u}}
    (hT : IsBinarySouslinTreeIn V T) (hTV : T ∈ V) :
    HasInjectionIn V T (aleph1In V) := by
  have hdom_def : Definable2 V (fun t α ↦ dom t = α) := by zfdef
  let lvl (α : ZFSet.{u}) := ZFSet.sep (fun t ↦ dom t = α) T
  have hldef : Definable2 V (fun α L ↦ L = lvl α) := by
    have : Definable2 V (fun α L ↦ ∀ t ∈ V, t ∈ L ↔ t ∈ T ∧ dom t = α) := by zfdef [hdom_def]
    exact this.of_iff fun ρ hρ ↦ by
      constructor
      · intro h; ext t; rw [ZFSet.mem_sep]
        exact ⟨fun ht ↦ (h t (TransitiveModel.trans (hρ 1) ht)).mp ht,
          fun ht ↦ (h t (TransitiveModel.trans hTV ht.1)).mpr ht⟩
      · intro he; change ρ 1 = lvl (ρ 0) at he; rw [he]; intro t _; rw [ZFSet.mem_sep]
  have hlm {α : ZFSet.{u}} (_ : α ∈ V) : lvl α ∈ V :=
    sep_mem_of_definable (by zfdef [hdom_def]) hTV
  obtain ⟨R, hRm, hRiff⟩ := replacement_of_definable hldef aleph1In_mem fun α hα ↦
    ⟨lvl α, ⟨hlm (TransitiveModel.trans aleph1In_mem hα), rfl⟩, fun _ h ↦ h.2⟩
  let G := ZFSet.pairSep (fun α L ↦ L = lvl α) (aleph1In V) R
  have hGm : G ∈ V := pairSep_mem hldef aleph1In_mem hRm
  have hGf : IsFunction G :=
    ⟨fun p hp ↦ let ⟨α, _, L, _, e, _⟩ := ZFSet.mem_pairSep.mp hp; ⟨α, L, e⟩,
     fun _ _ _ h₁ h₂ ↦
       (Filling.pair_mem_pairSep.mp h₁).2.2.trans (Filling.pair_mem_pairSep.mp h₂).2.2.symm⟩
  have hGd : dom G = aleph1In V := by
    ext α; rw [mem_dom]; constructor
    · rintro ⟨L, hL⟩; exact (ZFSet.pair_mem_prod.mp (Filling.pairSep_subset hL)).1
    · intro hα
      have hLR : lvl α ∈ R := (hRiff _).mpr
        ⟨hlm (memT' aleph1In_mem hα), α, hα, rfl⟩
      exact ⟨lvl α, Filling.pair_mem_pairSep.mpr ⟨hα, hLR, rfl⟩⟩
  have hT_eq : T = ZFSet.sUnion (ran G) := by
    ext t; constructor
    · intro ht
      obtain ⟨α, hα, hf⟩ := hT.1 t ht
      have hdt : dom t = α := dom_eq_of_isFunc hf
      have hLR : lvl α ∈ R := (hRiff _).mpr
        ⟨hlm (memT' aleph1In_mem hα), α, hα, rfl⟩
      exact ZFSet.mem_sUnion.mpr ⟨lvl α,
        mem_ran.mpr ⟨α, Filling.pair_mem_pairSep.mpr ⟨hα, hLR, rfl⟩⟩,
        ZFSet.mem_sep.mpr ⟨ht, hdt⟩⟩
    · intro ht
      obtain ⟨L, hL, htL⟩ := ZFSet.mem_sUnion.mp ht
      obtain ⟨α, hα⟩ := mem_ran.mp hL
      have he := (Filling.pair_mem_pairSep.mp hα).2.2
      exact (ZFSet.mem_sep.mp (he ▸ htL)).1
  rw [hT_eq]
  refine hasInjectionIn_sUnion_of_indexed_card aleph1In_mem isCardinalIn_aleph1In
    omega_subset_aleph1In aleph1In_mem (hasInjectionIn_refl aleph1In_mem) hGm hGf hGd fun α hα ↦ ?_
  have hLR : lvl α ∈ R := (hRiff _).mpr ⟨hlm (TransitiveModel.trans aleph1In_mem hα), α, hα, rfl⟩
  have he : apply G α = lvl α :=
    apply_eq_of_mem hGf (Filling.pair_mem_pairSep.mpr ⟨hα, hLR, rfl⟩)
  rw [he]
  have hcnt : IsCountableIn V (lvl α) :=
    hT.2.2.2.2.2 (lvl α) (hlm (TransitiveModel.trans aleph1In_mem hα)) ZFSet.sep_subset
      fun s hs t ht hne hsub ↦ by
        have h1 := (ZFSet.mem_sep.mp hs).2
        have h2 := (ZFSet.mem_sep.mp ht).2
        obtain ⟨α₁, _, hfs⟩ := hT.1 s (ZFSet.mem_sep.mp hs).1
        obtain ⟨α₂, _, hft⟩ := hT.1 t (ZFSet.mem_sep.mp ht).1
        have hs1 : ZFSet.IsFunc α (zfNat.{u} 2) s := by rwa [← h1, dom_eq_of_isFunc hfs]
        have ht1 : ZFSet.IsFunc α (zfNat.{u} 2) t := by rwa [← h2, dom_eq_of_isFunc hft]
        have hpair : ∀ {a₁ a₂ b₁ b₂ : ZFSet.{u}},
            ZFSet.pair a₁ b₁ = ZFSet.pair a₂ b₂ → b₁ = b₂ := fun h ↦ (ZFSet.pair_inj.mp h).2
        refine hne (ZFSet.ext fun p ↦ ⟨fun h ↦ hsub h, fun h ↦ ?_⟩)
        obtain ⟨ξ, hξ, b, _, rfl⟩ := ZFSet.mem_prod.mp (ht1.1 h)
        obtain ⟨b', hb', -⟩ := hs1.2 ξ hξ
        have h' : ZFSet.pair ξ b' ∈ t := hsub hb'
        have hb_eq : b = b' := by
          obtain ⟨y, _, hyu⟩ := ht1.2 ξ hξ
          exact (hyu b h).trans (hyu b' h').symm
        exact hb_eq ▸ hb'
  exact hasInjectionIn_trans (hlm (TransitiveModel.trans aleph1In_mem hα)) omega_mem aleph1In_mem
    hcnt (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)

/-- `check one` is injective. -/
private theorem check_inj_local (one : ZFSet.{u}) {x y : ZFSet.{u}}
    (h : check one x = check one y) : x = y := by
  induction x using ZFSet.inductionOn generalizing y with
  | h x ih =>
    ext z; constructor
    · intro hz
      obtain ⟨w, hwy, he⟩ := mem_check.mp (h ▸ mem_check.mpr ⟨z, hz, rfl⟩)
      exact (ih z hz (ZFSet.pair_inj.mp he).1) ▸ hwy
    · intro hz
      obtain ⟨w, hwx, he⟩ := mem_check.mp (h.symm ▸ mem_check.mpr ⟨z, hz, rfl⟩)
      exact (ih w hwx (ZFSet.pair_inj.mp he).1.symm) ▸ hwx

/-- Helper: given a selector `F` assigning to each `x ∈ S` an antichain `F(x) ⊆ P.P`, the nice
name `slices = {(check one x, p) | x ∈ S, p ∈ F(x)}` has size `≤ ℵ₁`. -/
private theorem slices_size_aleph1_of_selector (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier P) {S F slices : ZFSet.{u}}
    (hSM : S ∈ M.carrier) (hSsz : HasInjectionIn M.carrier S (aleph1In M.carrier))
    (hFM : F ∈ M.carrier)
    (hFrel : ∀ x ∈ S, apply F x ⊆ P.P ∧
      (∀ p ∈ apply F x, ∀ q ∈ apply F x, p ≠ q → ¬ P.Compat p q))
    (hslicesM : slices ∈ M.carrier)
    (hslices_mem : ∀ z, z ∈ slices ↔ ∃ x ∈ S, ∃ p ∈ apply F x,
      z = ZFSet.pair (check P.one x) p) :
    HasInjectionIn M.carrier slices (aleph1In M.carrier) := by
  have hOneM : P.one ∈ M.carrier := memT' P.P_mem P.one_mem_P
  let hck : Definable2 M.carrier (fun x c ↦ c = check P.one x) := definable2_check hOneM
  have happ : Definable3 M.carrier (fun f x y ↦ y = apply f x) :=
    CaptureIteration.apply_def.reindex (fun | 0 => 2 | 1 => 0 | _ => 1)
  let idx := ZFSet.pairSep (fun x p ↦ p ∈ apply F x) S P.P
  have hidxM : idx ∈ M.carrier := by
    have hd : Definable2 M.carrier (fun x p ↦ ∃ A ∈ M.carrier, A = apply F x ∧ p ∈ A) := by
      have := hFM; zfdef [happ]
    exact pairSep_mem (hd.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, rfl, h⟩ ↦ h, fun h ↦ ⟨apply F (ρ 0), apply_mem hFM (hρ 0), rfl, h⟩⟩)
      hSM P.P_mem
  have hidx_eq : idx = ZFSet.sUnion (ZFSet.sep (fun B ↦ ∃ x ∈ S, B = ZFSet.prod {x} (apply F x))
      (powersetIn M.carrier idx)) := by
    ext pr; constructor
    · intro hpr
      obtain ⟨x, hx, p, hp, rfl, hpA⟩ := ZFSet.mem_pairSep.mp hpr
      refine ZFSet.mem_sUnion.mpr ⟨ZFSet.prod {x} (apply F x), ZFSet.mem_sep.mpr
        ⟨(mem_powersetIn hidxM).mpr ⟨prod_mem (singleton_mem (memT' hSM hx))
          (apply_mem hFM (memT' hSM hx)), fun z hz ↦ by
            obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
            rw [ZFSet.mem_singleton.mp ha]
            exact ZFSet.mem_pairSep.mpr ⟨x, hx, b, (hFrel x hx).1 hb, rfl, hb⟩⟩,
          x, hx, rfl⟩,
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hpA⟩⟩
    · intro hpr
      obtain ⟨B, hB, hprB⟩ := ZFSet.mem_sUnion.mp hpr
      exact ((mem_powersetIn hidxM).mp (ZFSet.mem_sep.mp hB).1).2 hprB
  have hidx_sz : HasInjectionIn M.carrier idx (aleph1In M.carrier) := by
    let fam := ZFSet.pairSep (fun x B ↦ B = ZFSet.prod {x} (apply F x)) S
      (powersetIn M.carrier idx)
    have hfamM : fam ∈ M.carrier := by
      have hd : Definable2 M.carrier (fun x B ↦
          ∃ A ∈ M.carrier, A = apply F x ∧
            ∀ z ∈ M.carrier, z ∈ B ↔ ∃ b ∈ A, z = ZFSet.pair x b) := by
        have := hFM; zfdef [happ]
      refine pairSep_mem (hd.of_iff fun ρ hρ ↦ ?_) hSM (powersetIn_mem hidxM)
      constructor
      · rintro ⟨_, _, rfl, hiff⟩
        ext z; by_cases hz : z ∈ M.carrier
        · rw [hiff z hz, ZFSet.mem_prod]; constructor
          · rintro ⟨b, hb, rfl⟩; exact ⟨ρ 0, ZFSet.mem_singleton.mpr rfl, b, hb, rfl⟩
          · rintro ⟨a, ha, b, hb, rfl⟩; rw [ZFSet.mem_singleton.mp ha]; exact ⟨b, hb, rfl⟩
        · exact ⟨fun h ↦ (hz (memT' (hρ 1) h)).elim,
            fun h ↦ (hz (memT' (prod_mem (singleton_mem (hρ 0))
              (apply_mem hFM (hρ 0))) h)).elim⟩
      · intro he
        refine ⟨apply F (ρ 0), apply_mem hFM (hρ 0), rfl, fun z _ ↦ ?_⟩
        rw [he, ZFSet.mem_prod]; constructor
        · rintro ⟨a, ha, b, hb, rfl⟩; rw [ZFSet.mem_singleton.mp ha]; exact ⟨b, hb, rfl⟩
        · rintro ⟨b, hb, rfl⟩; exact ⟨ρ 0, ZFSet.mem_singleton.mpr rfl, b, hb, rfl⟩
    have hfam_fn : IsFunction fam :=
      ⟨fun z hz ↦ let ⟨x, _, B, _, e, _⟩ := ZFSet.mem_pairSep.mp hz; ⟨x, B, e⟩,
       fun _ _ _ h₁ h₂ ↦
         (Filling.pair_mem_pairSep.mp h₁).2.2.trans
           (Filling.pair_mem_pairSep.mp h₂).2.2.symm⟩
    have hfam_dom : dom fam = S := by
      ext x; rw [mem_dom]; constructor
      · rintro ⟨B, hB⟩; exact (ZFSet.pair_mem_prod.mp (Filling.pairSep_subset hB)).1
      · intro hx
        have hBm : ZFSet.prod {x} (apply F x) ∈ powersetIn M.carrier idx :=
          (mem_powersetIn hidxM).mpr ⟨prod_mem (singleton_mem (memT' hSM hx))
            (apply_mem hFM (memT' hSM hx)), fun z hz ↦ by
              obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
              rw [ZFSet.mem_singleton.mp ha]
              exact ZFSet.mem_pairSep.mpr ⟨x, hx, b, (hFrel x hx).1 hb, rfl, hb⟩⟩
        exact ⟨_, Filling.pair_mem_pairSep.mpr ⟨hx, hBm, rfl⟩⟩
    have hidx_eq' : idx = ZFSet.sUnion (ran fam) := by
      rw [hidx_eq]; congr 1; ext B; rw [ZFSet.mem_sep, mem_ran]; constructor
      · rintro ⟨hBp, x, hx, rfl⟩; exact ⟨x, Filling.pair_mem_pairSep.mpr ⟨hx, hBp, rfl⟩⟩
      · rintro ⟨x, hxB⟩
        obtain ⟨hx, hBp, rfl⟩ := (Filling.pair_mem_pairSep.mp hxB)
        exact ⟨hBp, x, hx, rfl⟩
    rw [hidx_eq']
    refine hasInjectionIn_sUnion_of_indexed_card aleph1In_mem isCardinalIn_aleph1In
      omega_subset_aleph1In hSM hSsz hfamM hfam_fn hfam_dom fun x hx ↦ ?_
    have he : apply fam x = ZFSet.prod {x} (apply F x) := by
      have hBm : ZFSet.prod {x} (apply F x) ∈ powersetIn M.carrier idx :=
        (mem_powersetIn hidxM).mpr ⟨prod_mem (singleton_mem (memT' hSM hx))
          (apply_mem hFM (memT' hSM hx)), fun z hz ↦ by
            obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
            rw [ZFSet.mem_singleton.mp ha]
            exact ZFSet.mem_pairSep.mpr ⟨x, hx, b, (hFrel x hx).1 hb, rfl, hb⟩⟩
      exact apply_eq_of_mem hfam_fn (Filling.pair_mem_pairSep.mpr ⟨hx, hBm, rfl⟩)
    rw [he]
    have hAsz : HasInjectionIn M.carrier (apply F x) (aleph1In M.carrier) :=
      hcc (apply F x) (apply_mem hFM (memT' hSM hx)) (hFrel x hx)
    obtain ⟨e, heM, hei⟩ := hAsz
    let e' := ZFSet.pairSep (fun pr α ↦ ∃ b ∈ apply F x, pr = ZFSet.pair x b ∧
        ZFSet.pair b α ∈ e) (ZFSet.prod {x} (apply F x)) (aleph1In M.carrier)
    have he'M : e' ∈ M.carrier := by
      have := apply_mem hFM (memT' hSM hx); have := memT' hSM hx; have := heM
      exact pairSep_mem (by zfdef) (prod_mem (singleton_mem (memT' hSM hx))
        (apply_mem hFM (memT' hSM hx))) aleph1In_mem
    refine ⟨e', he'M,
      ⟨Filling.pairSep_subset, fun pr hpr ↦ ?_⟩, fun pr₁ _ pr₂ _ α _ h₁ h₂ ↦ ?_⟩
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hpr
      rw [ZFSet.mem_singleton.mp ha] at hpr ⊢
      obtain ⟨α, hα, hαu⟩ := hei.1.2 b hb
      exact ⟨α, Filling.pair_mem_pairSep.mpr ⟨hpr, (ZFSet.pair_mem_prod.mp (hei.1.1 hα)).2,
        b, hb, rfl, hα⟩, fun β hβ ↦ by
          obtain ⟨b', -, he', hb'⟩ := (Filling.pair_mem_pairSep.mp hβ).2.2
          obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he'
          exact hαu β hb'⟩
    · obtain ⟨b₁, hb₁, rfl, he₁⟩ := (Filling.pair_mem_pairSep.mp h₁).2.2
      obtain ⟨b₂, hb₂, rfl, he₂⟩ := (Filling.pair_mem_pairSep.mp h₂).2.2
      exact congrArg (ZFSet.pair x) (hei.2 b₁ hb₁ b₂ hb₂ α
        (ZFSet.pair_mem_prod.mp (hei.1.1 he₁)).2 he₁ he₂)
  have hinj_sl : HasInjectionIn M.carrier slices idx := by
    let g := ZFSet.pairSep (fun z pr ↦ ∃ x p, pr = ZFSet.pair x p ∧
        z = ZFSet.pair (check P.one x) p) slices idx
    have hgM : g ∈ M.carrier := by
      have hdef : Definable2 M.carrier (fun z pr ↦ ∃ x p, pr = ZFSet.pair x p ∧
          z = ZFSet.pair (check P.one x) p) := by
        have hd : Definable2 M.carrier (fun z pr ↦
            ∃ x ∈ M.carrier, ∃ p ∈ M.carrier, pr = ZFSet.pair x p ∧
              ∃ c ∈ M.carrier, c = check P.one x ∧ z = ZFSet.pair c p) := by
          zfdef [hck]
        refine hd.of_iff fun ρ hρ ↦ ?_
        constructor
        · rintro ⟨x, _, p, _, h1, c, -, rfl, h2⟩; exact ⟨x, p, h1, h2⟩
        · rintro ⟨x, p, h1, h2⟩
          have hxp : x ∈ M.carrier ∧ p ∈ M.carrier := by
            have hpair : ZFSet.pair x p ∈ M.carrier := h1 ▸ hρ 1
            have ha := memT' hpair (ZFSet.mem_pair.mpr (.inr rfl))
            exact ⟨memT' ha (ZFSet.mem_pair.mpr (.inl rfl)),
              memT' ha (ZFSet.mem_pair.mpr (.inr rfl))⟩
          exact ⟨x, hxp.1, p, hxp.2, h1, check P.one x, check_mem hOneM hxp.1, rfl, h2⟩
      exact pairSep_mem hdef hslicesM hidxM
    refine ⟨g, hgM, ⟨Filling.pairSep_subset, fun z hz ↦ ?_⟩, fun z₁ _ z₂ _ pr _ h₁ h₂ ↦ ?_⟩
    · obtain ⟨x, hx, p, hpA, rfl⟩ := (hslices_mem z).mp hz
      have hpr : ZFSet.pair x p ∈ idx :=
        ZFSet.mem_pairSep.mpr ⟨x, hx, p, (hFrel x hx).1 hpA, rfl, hpA⟩
      refine ⟨ZFSet.pair x p, Filling.pair_mem_pairSep.mpr ⟨hz, hpr, x, p, rfl, rfl⟩,
        fun w hw ↦ ?_⟩
      obtain ⟨x', p', rfl, he⟩ := (Filling.pair_mem_pairSep.mp hw).2.2
      obtain ⟨hce, rfl⟩ := ZFSet.pair_inj.mp he
      exact congrArg (fun a ↦ ZFSet.pair a p) (check_inj_local P.one hce.symm)
    · obtain ⟨x₁, p₁, rfl, rfl⟩ := (Filling.pair_mem_pairSep.mp h₁).2.2
      obtain ⟨x₂, p₂, he, rfl⟩ := (Filling.pair_mem_pairSep.mp h₂).2.2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; rfl
  exact hasInjectionIn_trans hslicesM hidxM aleph1In_mem hinj_sl hidx_sz

/-- In an `ℵ₂`-cc forcing extension preserving `ℵ₁`, any subset `T` of a ground set `B`
of size `≤ ℵ₁` has a nice `P`-name `τ ∈ M` of size `≤ ℵ₁` supported on a ground subset
`S ⊆ B` of size `≤ ℵ₁`. -/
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
  -- Use `exists_max_antichain_in_subset` for each `x ∈ S` to shrink `τ` to size `≤ ℵ₁`.
  let fullA (x : ZFSet.{u}) := ZFSet.sep (fun p ↦ ForcesMem P p (check P.one x) σ) P.P
  have hfullM {x : ZFSet.{u}} (hx : x ∈ S) : fullA x ∈ M.carrier := by
    have hFM := definable3_forcesMem P
    have hcm := check_mem (TransitiveModel.trans P.P_mem P.one_mem_P)
      (TransitiveModel.trans hSM hx)
    exact sep_mem_of_definable (by zfdef [hFM]) P.P_mem
  let pickDef : ZFSet.{u} → ZFSet.{u} → Prop := fun x A ↦
    A ⊆ fullA x ∧
    (∀ p ∈ A, ∀ q ∈ A, p ≠ q → ¬ P.Compat p q) ∧
    (∀ p ∈ fullA x, ∃ q ∈ A, P.Compat p q)
  have hpick_ex : ∀ x ∈ S, ∃ A ∈ M.carrier, pickDef x A := fun x hx ↦ by
    obtain ⟨A, hAant, hAsub, hAmax⟩ := exists_max_antichain_in_subset P (hfullM hx) ZFSet.sep_subset
    exact ⟨A, (mem_antichainsIn P).mp hAant |>.1, hAsub, ((mem_antichainsIn P).mp hAant).2.2,
      hAmax⟩
  let hck : Definable2 M.carrier (fun x c ↦ c = check P.one x) :=
    definable2_check (memT' P.P_mem P.one_mem_P)
  have hOneM : P.one ∈ M.carrier := memT' P.P_mem P.one_mem_P
  have happ : Definable3 M.carrier (fun f x y ↦ y = apply f x) :=
    CaptureIteration.apply_def.reindex (fun | 0 => 2 | 1 => 0 | _ => 1)
  have hcp_d : Definable2 M.carrier (fun a c ↦ P.Compat a c) := by
    have := P.P_mem; have := P.le_mem
    unfold ForcingPoset.Compat ForcingPoset.Le; zfdef
  have hpick_def : Definable2 M.carrier pickDef := by
    have hFM := definable3_forcesMem P
    have hmem_full : Definable2 M.carrier (fun x p ↦ p ∈ fullA x) := by
      have hd : Definable2 M.carrier (fun x p ↦
          p ∈ P.P ∧ ∃ c ∈ M.carrier, c = check P.one x ∧ ForcesMem P p c σ) := by
        have := P.P_mem; have := hσM; zfdef [hFM, hck]
      refine hd.of_iff fun ρ hρ ↦ ?_
      change _ ↔ ρ 1 ∈ ZFSet.sep _ P.P
      rw [ZFSet.mem_sep]
      exact and_congr_right fun _ ↦
        ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h,
         fun h ↦ ⟨check P.one (ρ 0), check_mem hOneM (hρ 0), rfl, h⟩⟩
    have h1 : Definable2 M.carrier (fun x A ↦ ∀ p ∈ A, p ∈ fullA x) := by zfdef [hmem_full]
    have h2 : Definable2 M.carrier (fun _ A ↦
        ∀ p ∈ A, ∀ q ∈ A, p ≠ q → ¬ P.Compat p q) := by zfdef [hcp_d]
    have h3 : Definable2 M.carrier (fun x A ↦
        ∀ p ∈ P.P, ForcesMem P p (check P.one x) σ → ∃ q ∈ A, P.Compat p q) := by
      have hd : Definable2 M.carrier (fun x A ↦
          ∀ p ∈ P.P, ∀ c ∈ M.carrier, c = check P.one x →
            ForcesMem P p c σ → ∃ q ∈ A, P.Compat p q) := by
        have := P.P_mem; have := hσM; zfdef [hFM, hck, hcp_d]
      exact hd.of_iff fun ρ hρ ↦ forall_congr' fun p ↦ imp_congr_right fun _ ↦
        ⟨fun h hF ↦ h _ (check_mem hOneM (hρ 0)) rfl hF,
         fun h _ _ he hF ↦ h (he ▸ hF)⟩
    exact (h1.and (h2.and h3)).of_iff fun _ _ ↦
      and_congr_right fun _ ↦ and_congr_right fun _ ↦
        ⟨fun h p hp ↦ h p (ZFSet.sep_subset hp) (ZFSet.mem_sep.mp hp).2,
         fun h p hp hF ↦ h p (ZFSet.mem_sep.mpr ⟨hp, hF⟩)⟩
  obtain ⟨U, hUM, hUcov⟩ := collection_of_definable hpick_def hSM hpick_ex
  obtain ⟨F, hFM, hFf, hFrel⟩ := exists_selector_of_definable hSM hUM hpick_def hUcov
  have hF_dom : dom F = S := by
    ext x; rw [mem_dom]; constructor
    · rintro ⟨A, hA⟩; exact (ZFSet.pair_mem_prod.mp (hFf.1 hA)).1
    · intro hx; exact let ⟨A, hA, _⟩ := hFf.2 x hx; ⟨A, hA⟩
  let slices := ZFSet.sep (fun pr ↦ ∃ x ∈ S, ∃ p ∈ apply F x,
      pr = ZFSet.pair (check P.one x) p)
    (ZFSet.prod (ZFSet.range fun x : S ↦ check P.one x.val) P.P)
  have hRM : (ZFSet.range fun x : S ↦ check P.one x.val) ∈ M.carrier := by
    obtain ⟨R, hRm, hRiff⟩ := replacement_of_definable hck hSM
      fun x hx ↦ ⟨check P.one x, ⟨check_mem hOneM (memT' hSM hx), rfl⟩, fun _ h ↦ h.2⟩
    have heq : R = ZFSet.range fun x : S ↦ check P.one x.val := by
      ext c; rw [hRiff, ZFSet.mem_range]; constructor
      · rintro ⟨-, x, hx, rfl⟩; exact ⟨⟨x, hx⟩, rfl⟩
      · rintro ⟨⟨x, hx⟩, rfl⟩
        exact ⟨check_mem hOneM (memT' hSM hx), x, hx, rfl⟩
    exact heq ▸ hRm
  have hslicesM : slices ∈ M.carrier := by
    have hd : Definable1 M.carrier (fun pr ↦ ∃ x ∈ S, ∃ A ∈ M.carrier, A = apply F x ∧
        ∃ p ∈ A, ∃ c ∈ M.carrier, c = check P.one x ∧ pr = ZFSet.pair c p) := by
      have := hSM; have := hFM; zfdef [happ, hck]
    exact sep_mem_of_definable (hd.of_iff fun _ _ ↦ exists_congr fun x ↦ and_congr_right fun hx ↦
      ⟨fun ⟨_, _, rfl, p, hp, _, _, rfl, he⟩ ↦ ⟨p, hp, he⟩,
       fun ⟨p, hp, he⟩ ↦ ⟨apply F x, apply_mem hFM (memT' hSM hx), rfl, p, hp,
         check P.one x, check_mem hOneM (memT' hSM hx), rfl, he⟩⟩) (prod_mem hRM P.P_mem)
  have hslicesN : IsName P.P slices := isName_iff.mpr fun z hz ↦ by
    obtain ⟨-, x, hx, p, hp, rfl⟩ := ZFSet.mem_sep.mp hz
    exact ⟨check P.one x, p, rfl, ZFSet.sep_subset ((hFrel x hx).1 hp),
      isName_check P.one_mem_P _⟩
  have hslices_val : val G slices = T := by
    ext y; constructor
    · intro hy
      obtain ⟨c, p, hcp, hpG, rfl⟩ := mem_val.mp hy
      obtain ⟨-, x, hx, p', hp', he⟩ := ZFSet.mem_sep.mp hcp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      have hF : ForcesMem P p (check P.one x) σ := (ZFSet.mem_sep.mp ((hFrel x hx).1 hp')).2
      have hval := (truth_lemma hG (.mem 0 1)
        (ρ := fun | 0 => check P.one x | _ => σ)
        (fun i ↦ by
          cases i
          · exact check_mem hOneM (memT' hSM hx)
          · exact hσM)
        (fun i ↦ by cases i <;> [exact isName_check P.one_mem_P _; exact hσN])).mpr ⟨p, hpG, hF⟩
      change val G (check P.one x) ∈ val G σ at hval
      rw [val_check hG.one_mem, hσVal] at hval
      rwa [val_check hG.one_mem]
    · intro hy
      have hyS : y ∈ S := hTS hy
      have hmem : val G (check P.one y) ∈ val G σ := by rwa [val_check hG.one_mem, hσVal]
      obtain ⟨r, hrG, hrF⟩ := (truth_lemma hG (.mem 0 1)
        (ρ := fun | 0 => check P.one y | _ => σ)
        (fun i ↦ by
          cases i
          · exact check_mem hOneM (memT' hSM hyS)
          · exact hσM)
        (fun i ↦ by cases i <;> [exact isName_check P.one_mem_P _; exact hσN])).mp hmem
      have hD_m : ZFSet.sep (fun u ↦ (∃ q ∈ apply F y, P.Le u q) ∨ ¬ P.Compat u r) P.P ∈
          M.carrier := by
        have := apply_mem hFM (memT' hSM hyS)
        have := memT' P.P_mem (hG.subset hrG)
        have := P.le_mem
        have hle : Definable2 M.carrier (fun a c ↦ P.Le a c) := by
          unfold ForcingPoset.Le; zfdef
        exact sep_mem_of_definable (by zfdef [hcp_d, hle]) P.P_mem
      obtain ⟨u, huG, huD⟩ := hG.meets_dense _ hD_m fun v hv ↦ by
        by_cases hc : P.Compat v r
        · obtain ⟨w, hw, hwv, hwr⟩ := hc
          have hwf : w ∈ fullA y := ZFSet.mem_sep.mpr ⟨hw, hrF.mono hwr⟩
          obtain ⟨q, hqA, t, ht, htw, htq⟩ := (hFrel y hyS).2.2 w hwf
          exact ⟨t, ZFSet.mem_sep.mpr ⟨ht, .inl ⟨q, hqA, htq⟩⟩, htw.trans hwv⟩
        · exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, .inr hc⟩, P.le_refl v hv⟩
      rcases (ZFSet.mem_sep.mp huD).2 with ⟨q, hqA, huq⟩ | hnc
      · have hqG := hG.upward huG (ZFSet.sep_subset ((hFrel y hyS).1 hqA)) huq
        exact mem_val.mpr ⟨check P.one y, q,
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.mem_range.mpr ⟨⟨y, hyS⟩, rfl⟩, ZFSet.sep_subset ((hFrel y hyS).1 hqA)⟩,
            y, hyS, q, hqA, rfl⟩, hqG, val_check hG.one_mem _⟩
      · exact (hnc (hG.compat huG hrG)).elim
  have hslices_sz : HasInjectionIn M.carrier slices (aleph1In M.carrier) :=
    slices_size_aleph1_of_selector M P hcc hSM hSsz hFM
      (fun x hx ↦ ⟨fun p hp ↦ ZFSet.sep_subset ((hFrel x hx).1 hp), (hFrel x hx).2.1⟩)
      hslicesM fun z ↦ by
        rw [ZFSet.mem_sep]; constructor
        · rintro ⟨-, x, hx, p, hp, he⟩; exact ⟨x, hx, p, hp, he⟩
        · rintro ⟨x, hx, p, hp, he⟩
          exact ⟨he ▸ ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.mem_range.mpr ⟨⟨x, hx⟩, rfl⟩, ZFSet.sep_subset ((hFrel x hx).1 hp)⟩,
            x, hx, p, hp, he⟩
  exact ⟨S, hSM, hSB, hSsz, slices, hslicesM, hslicesN, hslices_val,
    fun z hz ↦ let ⟨_, x, hx, p, hp, he⟩ := ZFSet.mem_sep.mp hz;
      ⟨x, hx, p, ZFSet.sep_subset ((hFrel x hx).1 hp), he⟩,
    hslices_sz⟩

end TopologyByExample.Forcing.CaptureFinal
