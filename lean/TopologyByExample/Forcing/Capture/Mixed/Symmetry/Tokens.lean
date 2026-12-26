/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.Action
import TopologyByExample.Forcing.Layer016

/-!
# Equivariant token bijections and slot permutations

From a generic filter `G` on `symPrep M.carrier κ hκ`, the `Add(ω₁, κ)` factor yields
an internal bijection `tokGraph` from `κ` onto a family `tokSetOf` of distinct subsets
of `ω₁`. Under the action of an internal bijection `π : κ ↔ κ`, the token family
`tokSetOf` is unchanged and the token map transforms equivariantly:
`tok_{π G}(π(ξ)) = tok_G(ξ)`.

We also prove that any ground set `C ⊆ κ \ a` of size at most `ℵ₁` can be moved
into `oddSet κ \ oddSet a` by an internal involution of `κ` fixing `a` pointwise.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel TreePoset CapturePatterns CaptureHorizontal

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {B C D E F K X Y Z a b c d e f g h i j k p q r s t u v w x y z α β γ κ π ξ : ZFSet.{u}}
  {G G' G₀ G₁ H : Set ZFSet.{u}}

/-! ### Splitting a `symPrep` generic -/

/-- Project a `symPrep` generic into its `prep` and `Add(ω₁, κ)` factors. -/
theorem split_symPrep_generic {hκ : κ ∈ M.carrier}
    (hG : IsGeneric (symPrep M.carrier κ hκ) G) :
    let G_prep := (prodInl (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G
    let G_tok := (prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G
    IsGeneric (prep hκ false) G_prep ∧ IsGeneric (tokPoset M.carrier κ hκ) G_tok ∧
      (∀ a q, ZFSet.pair a q ∈ G ↔ a ∈ G_prep ∧ q ∈ G_tok) :=
  prod_generic_split hG

/-- The second projection of a `symPrep` generic transforms by `actTok` under `actSym`. -/
theorem actSym_snd_image {hκ : κ ∈ V} (h : Bij V κ κ π)
    (hG : G ⊆ (symPrep V κ hκ).P) :
    (prodInr (prep hκ false) (tokPoset V κ hκ)).preimage (actSym V κ π '' G) =
      actTok V κ π '' (prodInr (prep hκ false) (tokPoset V κ hκ)).preimage G := by
  let P₁ := prep hκ false
  let P₂ := tokPoset V κ hκ
  have happR : ∀ q ∈ P₂.P, apply (prodInr P₁ P₂).fn q = ZFSet.pair P₁.one q := fun q hq => by
    refine apply_eq_of_mem (isFunction_of_isFunc (prodInr P₁ P₂).isFunc) ?_
    dsimp only [prodInr]
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hq, ZFSet.pair_mem_prod.mpr ⟨P₁.one_mem_P, hq⟩⟩, q, hq, rfl⟩
  have h1_fix : actPrep π P₁.one = P₁.one := by
    change Bij.relabelSet π ∅ = ∅
    ext t; simp [Bij.mem_relabelSet]
  have h1_inv : actPrep (Bij.inv π) P₁.one = P₁.one := by
    change Bij.relabelSet (Bij.inv π) ∅ = ∅
    ext t; simp [Bij.mem_relabelSet]
  ext q
  constructor
  · rintro ⟨hq, hmem⟩
    rw [happR q hq] at hmem
    obtain ⟨r, hr, he⟩ := hmem
    obtain ⟨a₀, ha₀, q₀, hq₀, rfl⟩ := ZFSet.mem_prod.mp (hG hr)
    simp only [actSym, fst_pair, snd_pair, ZFSet.pair_inj] at he
    have ha₀_eq : a₀ = P₁.one := by
      have := congrArg (actPrep (Bij.inv π)) he.1
      rwa [actPrep_inv h ha₀, h1_inv] at this
    refine ⟨q₀, ⟨hq₀, ?_⟩, he.2⟩
    rw [happR q₀ hq₀]
    rwa [← ha₀_eq]
  · rintro ⟨q₀, ⟨hq₀, hmem⟩, rfl⟩
    rw [happR q₀ hq₀] at hmem
    refine ⟨actTok_mem h hq₀, ?_⟩
    rw [happR _ (actTok_mem h hq₀)]
    exact ⟨ZFSet.pair P₁.one q₀, hmem, by simp [actSym, fst_pair, snd_pair, h1_fix]⟩

/-! ### Generic tokens from `Add(ω₁, κ)` -/

/-- The subset of `ω₁` coded at coordinate `ξ` by a filter `H` on `Add(ω₁, κ)`. -/
def tokVal (V : Set ZFSet.{u}) [TransitiveModel V] (H : Set ZFSet.{u}) (ξ : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun γ ↦ ∃ q ∈ H, ZFSet.pair (ZFSet.pair ξ γ) (zfNat 1) ∈ q) (aleph1In V)

/-- Membership in `tokVal`. -/
theorem mem_tokVal :
    γ ∈ tokVal V H ξ ↔
      γ ∈ aleph1In V ∧ ∃ q ∈ H, ZFSet.pair (ZFSet.pair ξ γ) (zfNat 1) ∈ q :=
  ZFSet.mem_sep

/-- Every `tokVal` belongs to the generic extension. -/
theorem tokVal_mem {hκ : κ ∈ M.carrier}
    (hG : IsGeneric (tokPoset M.carrier κ hκ) G) (hξ : ξ ∈ κ) :
    tokVal M.carrier G ξ ∈ (M.extend _ hG).carrier := by
  let htr : TransitiveModel (M.extend _ hG).carrier := (M.extend _ hG).model
  have hMW := subset_genericExtension _ hG.one_mem
  let Gset := genericSet (tokPoset M.carrier κ hκ) G
  have hGset : Gset ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  let one : ZFSet.{u} := zfNat 1
  have h1 : one ∈ (M.extend _ hG).carrier :=
    hMW (TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega 1))
  have hξW : ξ ∈ (M.extend _ hG).carrier :=
    hMW (TransitiveModel.trans (M := M.carrier) hκ hξ)
  have hdef : Definable1 (M.extend _ hG).carrier
      (fun γ ↦ ∃ q ∈ Gset, ZFSet.pair (ZFSet.pair ξ γ) one ∈ q) := by zfdef
  have heq : tokVal M.carrier G ξ =
      ZFSet.sep (fun γ ↦ ∃ q ∈ genericSet (tokPoset M.carrier κ hκ) G,
        ZFSet.pair (ZFSet.pair ξ γ) (zfNat 1) ∈ q) (aleph1In M.carrier) := by
    ext γ
    rw [mem_tokVal, ZFSet.mem_sep]
    exact and_congr_right fun _ ↦ exists_congr fun q ↦
      and_congr_left fun _ ↦ (mem_genericSet hG.subset).symm
  rw [heq]
  exact sep_mem_of_definable hdef (hMW aleph1In_mem)

/-- Different coordinates receive distinct subsets of `ω₁` by density. -/
theorem tokVal_inj {hκ : κ ∈ M.carrier}
    (hG : IsGeneric (tokPoset M.carrier κ hκ) G)
    {ξ₁ ξ₂ : ZFSet.{u}} (h₁ : ξ₁ ∈ κ) (h₂ : ξ₂ ∈ κ) (hne : ξ₁ ≠ ξ₂) :
    tokVal M.carrier G ξ₁ ≠ tokVal M.carrier G ξ₂ := by
  let P := tokPoset M.carrier κ hκ
  let D := ZFSet.sep (fun q ↦ ∃ γ ∈ aleph1In M.carrier,
      ZFSet.pair (ZFSet.pair ξ₁ γ) (zfNat 1) ∈ q ∧
      ZFSet.pair (ZFSet.pair ξ₂ γ) (zfNat 0) ∈ q) P.P
  have hξ₁M : ξ₁ ∈ M.carrier := TransitiveModel.trans hκ h₁
  have hξ₂M : ξ₂ ∈ M.carrier := TransitiveModel.trans hκ h₂
  have h0M : zfNat 0 ∈ M.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have h1M : zfNat 1 ∈ M.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have ha1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hDm : D ∈ M.carrier := by
    have hd : Definable1 M.carrier (fun q ↦ ∃ γ ∈ aleph1In M.carrier,
        ZFSet.pair (ZFSet.pair ξ₁ γ) (zfNat 1) ∈ q ∧
        ZFSet.pair (ZFSet.pair ξ₂ γ) (zfNat 0) ∈ q) := by zfdef
    exact sep_mem_of_definable hd P.P_mem
  have hDd : P.IsDense D := fun p hp ↦ by
    obtain ⟨hpm, hpsub, hpfn, hpcnt⟩ := (mem_addOmega1Poset_P hκ).mp hp
    have hused : ZFSet.range (fun z : dom p ↦ snd z.val) ∈ M.carrier := by
      obtain ⟨B, hB, hBiff⟩ := replacement_of_definable (definable_snd (V := M.carrier))
        (dom_mem hpm) (fun z hz ↦ ⟨snd z, ⟨snd_mem (TransitiveModel.trans (dom_mem hpm) hz), rfl⟩,
          fun _ h ↦ h.2⟩)
      have he : ZFSet.range (fun z : dom p ↦ snd z.val) = B := by
        ext γ; rw [ZFSet.mem_range, hBiff]
        exact ⟨fun ⟨⟨z, hz⟩, he'⟩ ↦ ⟨he' ▸ snd_mem (TransitiveModel.trans (dom_mem hpm) hz),
            z, hz, he'.symm⟩, fun ⟨_, z, hz, he'⟩ ↦ ⟨⟨z, hz⟩, he'.symm⟩⟩
      rwa [he]
    have hused_c : IsCountableIn M.carrier (ZFSet.range (fun z : dom p ↦ snd z.val)) :=
      SouslinPair.countable_of_relation hused (dom_mem hpm) hpcnt
        (R := fun γ z ↦ γ = snd z)
        (definable_snd.reindex (fun | 0 => 1 | 1 => 0 | _ => 0) |>.of_iff fun _ _ ↦ Iff.rfl)
        (fun _ hγ ↦ by
          obtain ⟨⟨z, hz⟩, rfl⟩ := ZFSet.mem_range.mp hγ
          exact ⟨z, hz, rfl⟩)
        (fun _ _ _ _ _ _ h₁' h₂' ↦ h₁'.trans h₂'.symm)
    have hnot : ¬ aleph1In M.carrier ⊆ ZFSet.range (fun z : dom p ↦ snd z.val) := fun hsub ↦
      not_isCountableIn_aleph1In (isCountableIn_of_hasInjectionIn aleph1In_mem hused
        (hasInjectionIn_of_subset aleph1In_mem hsub) hused_c)
    obtain ⟨γ, hγ, hγnot⟩ := Set.not_subset.mp hnot
    let x₁ := ZFSet.pair ξ₁ γ
    let x₂ := ZFSet.pair ξ₂ γ
    have hx₁_fresh : x₁ ∉ dom p := fun hm ↦
      hγnot (ZFSet.mem_range.mpr ⟨⟨x₁, hm⟩, snd_pair ξ₁ γ⟩)
    have hx₂_fresh : x₂ ∉ dom p := fun hm ↦
      hγnot (ZFSet.mem_range.mpr ⟨⟨x₂, hm⟩, snd_pair ξ₂ γ⟩)
    have hne_x : x₁ ≠ x₂ := fun he ↦ hne (ZFSet.pair_inj.mp he).1
    let e₁ := ZFSet.pair x₁ (zfNat 1)
    let e₂ := ZFSet.pair x₂ (zfNat 0)
    let q := insert e₁ (insert e₂ p)
    have hγM : γ ∈ M.carrier := TransitiveModel.trans aleph1In_mem hγ
    have he₁m : e₁ ∈ M.carrier := pair_mem (pair_mem hξ₁M hγM) h1M
    have he₂m : e₂ ∈ M.carrier := pair_mem (pair_mem hξ₂M hγM) h0M
    have hqm : q ∈ M.carrier := insert_mem he₁m (insert_mem he₂m hpm)
    have hqP : q ∈ P.P := by
      refine (mem_addOmega1Poset_P hκ).mpr ⟨hqm, ?_, ?_, ?_⟩
      · intro z hz
        rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
        · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h₁, hγ⟩,
            by simpa using (show zfNat 1 ∈ zfNat 2 by simp [zfNat])⟩
        rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
        · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h₂, hγ⟩,
            by simpa using (show zfNat 0 ∈ zfNat 2 by simp [zfNat])⟩
        exact hpsub hz
      · refine ⟨fun z hz ↦ ?_, fun x v₁ v₂ hv₁ hv₂ ↦ ?_⟩
        · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
          · exact ⟨x₁, zfNat 1, rfl⟩
          rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
          · exact ⟨x₂, zfNat 0, rfl⟩
          exact hpfn.1 z hz
        · rcases ZFSet.mem_insert_iff.mp hv₁ with r₁ | hv₁ <;>
            rcases ZFSet.mem_insert_iff.mp hv₂ with r₂ | hv₂
          · exact (ZFSet.pair_inj.mp (r₁.trans r₂.symm)).2
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp r₁
            rcases ZFSet.mem_insert_iff.mp hv₂ with r₂' | hv₂'
            · exact (hne_x (ZFSet.pair_inj.mp r₂').1).elim
            · exact (hx₁_fresh (mem_dom.mpr ⟨v₂, hv₂'⟩)).elim
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp r₂
            rcases ZFSet.mem_insert_iff.mp hv₁ with r₁' | hv₁'
            · exact (hne_x (ZFSet.pair_inj.mp r₁').1).elim
            · exact (hx₁_fresh (mem_dom.mpr ⟨v₁, hv₁'⟩)).elim
          · rcases ZFSet.mem_insert_iff.mp hv₁ with r₁' | hv₁' <;>
              rcases ZFSet.mem_insert_iff.mp hv₂ with r₂' | hv₂'
            · exact (ZFSet.pair_inj.mp (r₁'.trans r₂'.symm)).2
            · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp r₁'
              exact (hx₂_fresh (mem_dom.mpr ⟨v₂, hv₂'⟩)).elim
            · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp r₂'
              exact (hx₂_fresh (mem_dom.mpr ⟨v₁, hv₁'⟩)).elim
            · exact hpfn.2 x v₁ v₂ hv₁' hv₂'
      · have hdom_q : dom q = insert x₁ (insert x₂ (dom p)) := by
          ext x
          simp only [q, e₁, e₂, mem_dom, ZFSet.mem_insert_iff, ZFSet.pair_inj]
          constructor
          · rintro ⟨v, ⟨rfl, -⟩ | ⟨rfl, -⟩ | h⟩
            · exact .inl rfl
            · exact .inr (.inl rfl)
            · exact .inr (.inr ⟨v, h⟩)
          · rintro (rfl | rfl | ⟨v, h⟩)
            · exact ⟨zfNat 1, .inl ⟨rfl, rfl⟩⟩
            · exact ⟨zfNat 0, .inr (.inl ⟨rfl, rfl⟩)⟩
            · exact ⟨v, .inr (.inr h)⟩
        rw [hdom_q]
        exact isCountableIn_insert (pair_mem hξ₁M hγM)
          (insert_mem (pair_mem hξ₂M hγM) (dom_mem hpm))
          (isCountableIn_insert (pair_mem hξ₂M hγM) (dom_mem hpm) hpcnt)
    refine ⟨q, ZFSet.mem_sep.mpr ⟨hqP, γ, hγ, ZFSet.mem_insert _ _,
        ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)⟩,
      (addOmega1Poset_le_iff hκ).mpr ⟨hqP, hp, fun _ hz ↦
        ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hz)⟩⟩
  obtain ⟨q, hqG, hqD⟩ := hG.meets_dense D hDm hDd
  obtain ⟨-, γ, hγ, hq1, hq0⟩ := ZFSet.mem_sep.mp hqD
  intro heq
  have hmem1 : γ ∈ tokVal M.carrier G ξ₁ := mem_tokVal.mpr ⟨hγ, q, hqG, hq1⟩
  rw [heq] at hmem1
  obtain ⟨-, q', hq'G, hq'1⟩ := mem_tokVal.mp hmem1
  obtain ⟨r, hrG, hr1, hr2⟩ := hG.directed hqG hq'G
  have hrfn := ((mem_addOmega1Poset_P hκ).mp (hG.subset hrG)).2.2.1
  have h01 := hrfn.2 (ZFSet.pair ξ₂ γ) (zfNat 0) (zfNat 1)
    ((addOmega1Poset_le_iff hκ).mp hr1 |>.2.2 hq0)
    ((addOmega1Poset_le_iff hκ).mp hr2 |>.2.2 hq'1)
  have h01' : (∅ : ZFSet.{u}) ∈ zfNat 0 ↔ (∅ : ZFSet.{u}) ∈ zfNat 1 :=
    iff_of_eq (congrArg (fun s ↦ (∅ : ZFSet.{u}) ∈ s) h01)
  simp [zfNat] at h01'

/-- Equivariance of `tokVal` under `actTok`. -/
theorem tokVal_actTok {hκ : κ ∈ V} (h : Bij V κ κ π)
    {η : ZFSet.{u}} (hpair : ZFSet.pair ξ η ∈ π) :
    tokVal V (actTok V κ π '' G) η = tokVal V G ξ := by
  have hp := permPair_bij hκ h
  ext γ
  rw [mem_tokVal, mem_tokVal]
  refine and_congr_right fun hγ ↦ ?_
  have hξκ := (ZFSet.pair_mem_prod.mp (h.inj.1.1 hpair)).1
  have hηκ := (ZFSet.pair_mem_prod.mp (h.inj.1.1 hpair)).2
  have hpp : ZFSet.pair (ZFSet.pair ξ γ) (ZFSet.pair η γ) ∈ permPair V κ π :=
    pair_mem_permPair.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξκ, hγ⟩, ZFSet.pair_mem_prod.mpr ⟨hηκ, hγ⟩,
      ξ, hξκ, γ, hγ, by rwa [fst_pair], rfl, by rw [fst_pair]⟩
  constructor
  · rintro ⟨_, ⟨q, hq, rfl⟩, hmem⟩
    obtain ⟨w, hwp, hwq⟩ := hp.pair_mem_relabel.mp hmem
    have he := hp.inj.2 w (ZFSet.pair_mem_prod.mp (hp.inj.1.1 hwp)).1
      (ZFSet.pair ξ γ) (ZFSet.pair_mem_prod.mpr ⟨hξκ, hγ⟩)
      (ZFSet.pair η γ) (ZFSet.pair_mem_prod.mpr ⟨hηκ, hγ⟩) hwp hpp
    exact ⟨q, hq, he ▸ hwq⟩
  · rintro ⟨q, hq, hmem⟩
    exact ⟨actTok V κ π q, ⟨q, hq, rfl⟩, hp.pair_mem_relabel.mpr ⟨ZFSet.pair ξ γ, hpp, hmem⟩⟩

/-- The set of tokens generated by `H`. -/
def tokSetOf (V : Set ZFSet.{u}) [TransitiveModel V] (κ : ZFSet.{u}) (H : Set ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.range (fun ξ : κ ↦ tokVal V H ξ.val)

/-- The graph of the token bijection `κ ↔ tokSetOf`. -/
def tokGraph (V : Set ZFSet.{u}) [TransitiveModel V] (κ : ZFSet.{u}) (H : Set ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.pairSep (fun ξ t ↦ t = tokVal V H ξ) κ (tokSetOf V κ H)

/-- Membership in `tokSetOf`. -/
theorem mem_tokSetOf : t ∈ tokSetOf V κ H ↔ ∃ ξ ∈ κ, t = tokVal V H ξ := by
  rw [tokSetOf, ZFSet.mem_range]
  exact ⟨fun ⟨⟨ξ, hξ⟩, he⟩ ↦ ⟨ξ, hξ, he.symm⟩, fun ⟨ξ, hξ, he⟩ ↦ ⟨⟨ξ, hξ⟩, he.symm⟩⟩

/-- Membership in `tokGraph`. -/
theorem pair_mem_tokGraph :
    ZFSet.pair ξ t ∈ tokGraph V κ H ↔ ξ ∈ κ ∧ t = tokVal V H ξ := by
  rw [tokGraph, Filling.pair_mem_pairSep, mem_tokSetOf]
  exact ⟨fun ⟨h1, _, h3⟩ ↦ ⟨h1, h3⟩, fun ⟨h1, h3⟩ ↦ ⟨h1, ⟨ξ, h1, h3⟩, h3⟩⟩

/-- `tokSetOf` is invariant under `actTok`. -/
theorem tokSetOf_actTok {hκ : κ ∈ V} (h : Bij V κ κ π) :
    tokSetOf V κ (actTok V κ π '' G) = tokSetOf V κ G := by
  ext t
  rw [mem_tokSetOf, mem_tokSetOf]
  constructor
  · rintro ⟨η, hη, rfl⟩
    obtain ⟨ξ, hξ, hxy⟩ := h.onto η hη
    exact ⟨ξ, hξ, tokVal_actTok (hκ := hκ) h hxy⟩
  · rintro ⟨ξ, hξ, rfl⟩
    obtain ⟨η, hη, -⟩ := h.inj.1.2 ξ hξ
    have hηκ := (ZFSet.pair_mem_prod.mp (h.inj.1.1 hη)).2
    exact ⟨η, hηκ, (tokVal_actTok (hκ := hκ) h hη).symm⟩

/-- `tokSetOf` and `tokGraph` belong to the generic extension and form an internal bijection. -/
theorem tokGraph_bij {hκ : κ ∈ M.carrier}
    (hG : IsGeneric (tokPoset M.carrier κ hκ) G) :
    Bij (M.extend _ hG).carrier κ (tokSetOf M.carrier κ G) (tokGraph M.carrier κ G) := by
  let W := (M.extend _ hG).carrier
  have htr : TransitiveModel W := (M.extend _ hG).model
  have hMW := subset_genericExtension _ hG.one_mem
  let Gset := genericSet (tokPoset M.carrier κ hκ) G
  have hGset : Gset ∈ W := genericSet_mem_genericExtension _ hG.toIsFilter
  let one : ZFSet.{u} := zfNat 1
  have h1 : one ∈ W :=
    hMW (TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega 1))
  let a1 := aleph1In M.carrier
  have ha1 : a1 ∈ W := hMW aleph1In_mem
  have hdef_val : Definable2 W (fun ξ t ↦ t = tokVal M.carrier G ξ) := by
    have hd : Definable2 W (fun ξ t ↦ ∀ γ ∈ W, γ ∈ t ↔
        γ ∈ a1 ∧ ∃ q ∈ Gset, ZFSet.pair (ZFSet.pair ξ γ) one ∈ q) := by zfdef
    refine hd.of_iff fun ρ hρ ↦ ?_
    change _ ↔ ρ 1 = tokVal M.carrier G (ρ 0)
    constructor
    · intro heq; ext γ
      by_cases hγ : γ ∈ W
      · rw [heq γ hγ, mem_tokVal]
        exact and_congr_right fun _ ↦ exists_congr fun q ↦
          and_congr_left fun _ ↦ mem_genericSet hG.subset
      · exact ⟨fun h ↦ (hγ (TransitiveModel.trans (hρ 1) h)).elim,
          fun h ↦ (hγ (TransitiveModel.trans ha1 (mem_tokVal.mp h).1)).elim⟩
    · intro heq γ _; rw [heq, mem_tokVal]
      exact and_congr_right fun _ ↦ exists_congr fun q ↦
        and_congr_left fun _ ↦ (mem_genericSet hG.subset).symm
  obtain ⟨S, hSm, hSiff⟩ := replacement_of_definable hdef_val (hMW hκ) fun ξ hξ ↦
    ⟨tokVal M.carrier G ξ, ⟨tokVal_mem hG hξ, rfl⟩, fun _ h ↦ h.2⟩
  have hSeq : tokSetOf M.carrier κ G = S := by
    ext t; rw [mem_tokSetOf, hSiff]
    exact ⟨fun ⟨ξ, hξ, he⟩ ↦ ⟨he ▸ tokVal_mem hG hξ, ξ, hξ, he⟩,
      fun ⟨_, ξ, hξ, he⟩ ↦ ⟨ξ, hξ, he⟩⟩
  have hTm : tokSetOf M.carrier κ G ∈ W := hSeq ▸ hSm
  have hGm : tokGraph M.carrier κ G ∈ W := pairSep_mem hdef_val (hMW hκ) hTm
  refine ⟨hGm, ⟨⟨Filling.pairSep_subset, ?_⟩, ?_⟩, ?_⟩
  · intro ξ hξ
    exact ⟨tokVal M.carrier G ξ, pair_mem_tokGraph.mpr ⟨hξ, rfl⟩,
      fun _ h ↦ (pair_mem_tokGraph.mp h).2⟩
  · intro ξ₁ hξ₁ ξ₂ hξ₂ _ _ h₁ h₂
    by_contra hne
    exact tokVal_inj hG hξ₁ hξ₂ hne
      ((pair_mem_tokGraph.mp h₁).2.symm.trans (pair_mem_tokGraph.mp h₂).2)
  · intro t ht
    obtain ⟨ξ, hξ, rfl⟩ := mem_tokSetOf.mp ht
    exact ⟨ξ, hξ, pair_mem_tokGraph.mpr ⟨hξ, rfl⟩⟩

/-- Pushing a relabelled family forward by the transformed token map cancels `π`. -/
theorem relabelSet_tok_actTok {hκ : κ ∈ M.carrier} (h : Bij M.carrier κ κ π)
    (hG : IsGeneric (tokPoset M.carrier κ hκ) G)
    (hG' : IsGeneric (tokPoset M.carrier κ hκ) (actTok M.carrier κ π '' G))
    (hB : ∀ s ∈ B, IsFunction s ∧ dom s ⊆ κ) :
    Bij.relabelSet (tokGraph M.carrier κ (actTok M.carrier κ π '' G)) (Bij.relabelSet π B) =
      Bij.relabelSet (tokGraph M.carrier κ G) B := by
  have ht := tokGraph_bij hG
  have ht' := tokGraph_bij hG'
  ext u
  rw [Bij.mem_relabelSet, Bij.mem_relabelSet]
  have hcomp (s : ZFSet.{u}) (hs : s ∈ B) :
      Bij.relabel (tokGraph M.carrier κ (actTok M.carrier κ π '' G)) (Bij.relabel π s) =
        Bij.relabel (tokGraph M.carrier κ G) s := by
    obtain ⟨-, hdsub⟩ := hB s hs
    ext z
    constructor
    · intro hz
      obtain ⟨_, t, v, -, -, hez⟩ := ht'.mem_relabel.mp hz
      rw [hez] at hz ⊢
      obtain ⟨η, hηt, hηv⟩ := ht'.pair_mem_relabel.mp hz
      obtain ⟨ξ, hξη, hξv⟩ := h.pair_mem_relabel.mp hηv
      have hξκ := hdsub (mem_dom.mpr ⟨v, hξv⟩)
      have he := (pair_mem_tokGraph.mp hηt).2.trans (tokVal_actTok (hκ := hκ) h hξη)
      exact ht.pair_mem_relabel.mpr ⟨ξ, pair_mem_tokGraph.mpr ⟨hξκ, he⟩, hξv⟩
    · intro hz
      obtain ⟨_, t, v, -, -, hez⟩ := ht.mem_relabel.mp hz
      rw [hez] at hz ⊢
      obtain ⟨ξ, hξt, hξv⟩ := ht.pair_mem_relabel.mp hz
      have hξκ := (pair_mem_tokGraph.mp hξt).1
      obtain ⟨η, hξη, -⟩ := h.inj.1.2 ξ hξκ
      have hηκ := (ZFSet.pair_mem_prod.mp (h.inj.1.1 hξη)).2
      have he := (pair_mem_tokGraph.mp hξt).2.trans (tokVal_actTok (hκ := hκ) h hξη).symm
      exact ht'.pair_mem_relabel.mpr
        ⟨η, pair_mem_tokGraph.mpr ⟨hηκ, he⟩, h.pair_mem_relabel.mpr ⟨ξ, hξη, hξv⟩⟩
  constructor
  · rintro ⟨s', hs', rfl⟩
    obtain ⟨s, hs, rfl⟩ := Bij.mem_relabelSet.mp hs'
    exact ⟨s, hs, (hcomp s hs).symm⟩
  · rintro ⟨s, hs, rfl⟩
    exact ⟨Bij.relabel π s, Bij.mem_relabelSet.mpr ⟨s, hs, rfl⟩, hcomp s hs⟩

/-! ### Moving a small unused subset into the odd coordinates -/

/-- For every ordinal `α`, `α ⊆ oddIdx α`. -/
theorem subset_oddIdx (hα : α.IsOrdinal) : α ⊆ oddIdx α := by
  obtain ⟨hl, hfin, heq⟩ := splitOrd_spec hα
  have hlo : (limPart α).IsOrdinal := hl.elim (fun h ↦ h ▸ ZFSet.isOrdinal_empty) (fun h ↦ h.1)
  have hno : (finPart α).IsOrdinal := isOrdinal_omega.mem hfin
  have hrank_add {x y : ZFSet.{u}} (hx : x.IsOrdinal) (hy : y.IsOrdinal) :
      (ordAdd x y).rank = x.rank + y.rank := by
    rw [ordAdd_eq_toZFSet hx hy, Ordinal.rank_toZFSet]
  have hlt : α.rank < (oddIdx α).rank := by
    have hri : (insert (evenIdx α) (evenIdx α)).rank = (evenIdx α).rank + 1 := by
      have h := ZFSet.rank_insert (evenIdx α) (evenIdx α)
      rw [← Order.succ_eq_add_one]
      exact h.trans (by
        rw [Order.succ_eq_add_one]
        exact max_eq_left (le_of_lt (Order.lt_succ _)))
    have h1 : (oddIdx α).rank = (limPart α).rank + ((finPart α).rank + (finPart α).rank) + 1 := by
      rw [oddIdx, hri, evenIdx, hrank_add hlo (isOrdinal_ordAdd hno hno), hrank_add hno hno]
    have h2 : α.rank = (limPart α).rank + (finPart α).rank := by
      calc α.rank = (ordAdd (limPart α) (finPart α)).rank := congrArg ZFSet.rank heq.symm
        _ = (limPart α).rank + (finPart α).rank := hrank_add hlo hno
    rw [h1, h2]
    have hle : (finPart α).rank ≤ (finPart α).rank + (finPart α).rank :=
      le_add_of_nonneg_right bot_le
    exact lt_of_le_of_lt (add_le_add_right hle _) (Order.lt_succ _)
  have hmem : α ∈ oddIdx α := by
    have hlt' : α.rank.toZFSet ∈ (oddIdx α).rank.toZFSet :=
      Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt
    rwa [hα.toZFSet_rank_eq, (isOrdinal_oddIdx hα).toZFSet_rank_eq] at hlt'
  exact (isOrdinal_oddIdx hα).subset_of_mem hmem

private theorem ord_trichotomy {x y : ZFSet.{u}} (hx : x.IsOrdinal) (hy : y.IsOrdinal) :
    x ∈ y ∨ x = y ∨ y ∈ x := by
  rcases lt_trichotomy x.rank y.rank with h | h | h
  · exact .inl (by
      have := Ordinal.toZFSet_mem_toZFSet_iff.mpr h
      rwa [hx.toZFSet_rank_eq, hy.toZFSet_rank_eq] at this)
  · exact .inr (.inl (by
      have := congrArg Ordinal.toZFSet h
      rwa [hx.toZFSet_rank_eq, hy.toZFSet_rank_eq] at this))
  · exact .inr (.inr (by
      have := Ordinal.toZFSet_mem_toZFSet_iff.mpr h
      rwa [hx.toZFSet_rank_eq, hy.toZFSet_rank_eq] at this))

/-- Any ground subset `C ⊆ κ \ a` of size at most `ℵ₁` (for `κ = ω₂^V` and `a ∈ κ`)
can be moved into `oddSet κ \ oddSet a` by an internal involution of `κ` fixing `a` pointwise. -/
theorem exists_perm_moving_to_odd {a C : ZFSet.{u}}
    (ha : a ∈ aleph2In V) (hCm : C ∈ V) (hCsub : C ⊆ aleph2In V \ a)
    (hCsz : HasInjectionIn V C (aleph1In V)) :
    ∃ π, Bij V (aleph2In V) (aleph2In V) π ∧
      (∀ α ∈ a, ZFSet.pair α α ∈ π) ∧
      (∀ c ∈ C, ∃ β ∈ oddSet (aleph2In V) \ oddSet a, ZFSet.pair c β ∈ π) := by
  let κ := aleph2In V
  have hκm : κ ∈ V := aleph2In_mem
  have hκ_ord : κ.IsOrdinal := isOrdinal_aleph2In
  have hκ_lim : IsLimitOrdinal κ := isLimitOrdinal_aleph2In
  -- Find a bound `β ∈ κ` strictly above `a ∪ C`.
  have hU_m : a ∪ C ∈ V := union_mem (TransitiveModel.trans hκm ha) hCm
  have hU_sub : a ∪ C ⊆ κ := fun x hx ↦ (ZFSet.mem_union.mp hx).elim
    (fun h ↦ hκ_ord.mem_trans h ha) (fun h ↦ (ZFSet.mem_sdiff.mp (hCsub h)).1)
  have hU_sz : HasInjectionIn V (a ∪ C) (aleph1In V) := by
    have ha_sz : HasInjectionIn V a (aleph1In V) :=
      hasInjectionIn_of_mem_cardSuccIn aleph1In_mem ha
    exact hasInjectionIn_union_of_card aleph1In_mem isCardinalIn_aleph1In
      omega_subset_aleph1In (TransitiveModel.trans hκm ha) hCm ha_sz hCsz
  obtain ⟨β, hβκ, hβ_above⟩ : ∃ β ∈ κ, ∀ x ∈ a ∪ C, x ∈ β := by
    rcases ZFSet.eq_empty_or_nonempty (a ∪ C) with hempty | ⟨u, hu⟩
    · exact ⟨∅, hκ_ord.mem_trans ZFSet.omega_zero
          (hκ_ord.mem_trans omega_mem_aleph1In aleph1In_mem_aleph2In),
        fun x hx ↦ (ZFSet.notMem_empty x (hempty ▸ hx)).elim⟩
    · have hreg := (isRegularCardinalIn_cardSuccIn (M := V) aleph1In_mem
        isCardinalIn_aleph1In omega_subset_aleph1In).1
      obtain ⟨f, hfm, hfs⟩ := hasSurjectionIn_of_hasInjectionIn hU_m aleph1In_mem hu hU_sz
      have hfk : (aleph1In V).IsFunc κ f :=
        ⟨fun z hz ↦ by
          obtain ⟨α, hα, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hfs.1.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hα, hU_sub hx⟩, hfs.1.2⟩
      obtain ⟨β, hβκ, hbd⟩ := hreg.2.2 (aleph1In V) aleph1In_mem_aleph2In f hfm hfk
      refine ⟨β, hβκ, fun x hx ↦ ?_⟩
      obtain ⟨α, hα, hαx⟩ := hfs.2 x hx
      have heq := apply_eq_of_mem (isFunction_of_isFunc hfs.1) hαx
      rw [← heq]
      exact hbd α hα
  have hβm := TransitiveModel.trans hκm hβκ
  have htail_m : κ \ β ∈ V := sdiff_mem hκm hβm
  have htail_not_small : ¬ HasInjectionIn V (κ \ β) (aleph1In V) := fun hts ↦ by
    have hcov : κ = β ∪ (κ \ β) := by
      ext x; rw [ZFSet.mem_union, ZFSet.mem_sdiff]
      exact ⟨fun hx ↦ or_iff_not_imp_left.mpr fun hn ↦ ⟨hx, hn⟩,
        fun h ↦ h.elim (fun h' ↦ hκ_ord.mem_trans h' hβκ) And.left⟩
    have hβ_sz : HasInjectionIn V β (aleph1In V) :=
      hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hβκ
    have hκ_sz := hasInjectionIn_union_of_card aleph1In_mem isCardinalIn_aleph1In
      omega_subset_aleph1In hβm htail_m hβ_sz hts
    rw [← hcov] at hκ_sz
    exact not_hasInjectionIn_cardSuccIn aleph1In_mem hκ_sz
  obtain ⟨e₁, he₁m, he₁i⟩ := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn htail_m
    aleph1In_mem htail_not_small
  obtain ⟨e₀, he₀m, he₀i⟩ := hCsz
  have hodd_sub_tail : ∀ α ∈ κ \ β, oddIdx α ∈ oddSet κ \ oddSet a ∧ oddIdx α ∉ a ∧
      oddIdx α ∉ C := by
    intro α hα
    obtain ⟨hακ, hαβ⟩ := ZFSet.mem_sdiff.mp hα
    have hβα : β ⊆ α := by
      rcases ord_trichotomy (hκ_ord.mem hβκ) (hκ_ord.mem hακ) with h | rfl | h
      · exact (hκ_ord.mem hακ).subset_of_mem h
      · exact fun _ hx ↦ hx
      · exact (hαβ h).elim
    have hβ_le_odd : β ⊆ oddIdx α := fun x hx ↦ subset_oddIdx (hκ_ord.mem hακ) (hβα hx)
    have hnot_a : oddIdx α ∉ a := fun ha' ↦
      ZFSet.mem_irrefl _ (hβ_le_odd (hβ_above _ (ZFSet.mem_union.mpr (.inl ha'))))
    have hnot_C : oddIdx α ∉ C := fun hc' ↦
      ZFSet.mem_irrefl _ (hβ_le_odd (hβ_above _ (ZFSet.mem_union.mpr (.inr hc'))))
    refine ⟨ZFSet.mem_sdiff.mpr ⟨mem_oddSet.mpr ⟨α, hακ, rfl⟩, fun ho' ↦ ?_⟩, hnot_a, hnot_C⟩
    obtain ⟨γ, hγa, heq⟩ := mem_oddSet.mp ho'
    have hγα : γ = α := oddIdx_inj (hκ_ord.mem (hκ_ord.mem_trans hγa ha)) (hκ_ord.mem hακ) heq
    rw [hγα] at hγa
    exact hαβ (hβ_above _ (ZFSet.mem_union.mpr (.inl hγa)))
  -- Build the involution `π` on `κ` swapping `c ↔ oddIdx (e₁ (e₀ c))`.
  let ι := ZFSet.pairSep
    (fun c y ↦ ∃ x ∈ aleph1In V, ∃ α ∈ κ \ β,
      ZFSet.pair c x ∈ e₀ ∧ ZFSet.pair x α ∈ e₁ ∧ y = oddIdx α) C κ
  have ha1m : aleph1In V ∈ V := aleph1In_mem
  have hι_mem : ι ∈ V := pairSep_mem (by zfdef [definable_oddIdx (V := V)]) hCm hκm
  have hι_inj : IsInjection C κ ι := by
    refine ⟨⟨Filling.pairSep_subset, fun c hc ↦ ?_⟩, fun c₁ hc₁ c₂ hc₂ y hy h₁ h₂ ↦ ?_⟩
    · obtain ⟨x, hx, hux⟩ := he₀i.1.2 c hc
      have hx1 := (ZFSet.pair_mem_prod.mp (he₀i.1.1 hx)).2
      have hx2 := hκ_ord.mem_trans hx1 aleph1In_mem_aleph2In
      obtain ⟨α, hα, huα⟩ := he₁i.1.2 x hx2
      have hαt := (ZFSet.pair_mem_prod.mp (he₁i.1.1 hα)).2
      have ho_κ := oddIdx_mem_limit hκ_lim (ZFSet.mem_sdiff.mp hαt).1
      refine ⟨oddIdx α, Filling.pair_mem_pairSep.mpr ⟨hc, ho_κ, x, hx1, α, hαt, hx, hα, rfl⟩,
        fun y' hy' ↦ ?_⟩
      obtain ⟨-, -, x', _, α', _, hcx', hx'α', rfl⟩ := Filling.pair_mem_pairSep.mp hy'
      rw [hux x' hcx'] at hx'α'
      rw [huα α' hx'α']
    · obtain ⟨-, -, x₁, hx₁, α₁, hα₁, hc₁x, hx₁α, rfl⟩ := Filling.pair_mem_pairSep.mp h₁
      obtain ⟨-, -, x₂, hx₂, α₂, hα₂, hc₂x, hx₂α, he⟩ := Filling.pair_mem_pairSep.mp h₂
      have hαeq := oddIdx_inj (hκ_ord.mem (ZFSet.mem_sdiff.mp hα₁).1)
        (hκ_ord.mem (ZFSet.mem_sdiff.mp hα₂).1) he
      have hxeq := he₁i.2 x₁ (hκ_ord.mem_trans hx₁ aleph1In_mem_aleph2In)
        x₂ (hκ_ord.mem_trans hx₂ aleph1In_mem_aleph2In) α₁ hα₁ hx₁α (hαeq ▸ hx₂α)
      exact he₀i.2 c₁ hc₁ c₂ hc₂ x₁ hx₁ hc₁x (hxeq ▸ hc₂x)
  let R := ran ι
  have hRm : R ∈ V := ran_mem hι_mem
  have hCR_disj : ∀ z, z ∈ C → z ∉ R := fun z hz hzr ↦ by
    obtain ⟨c, hc⟩ := mem_ran.mp hzr
    obtain ⟨-, -, _, _, α, hα, -, -, he⟩ := Filling.pair_mem_pairSep.mp hc
    exact (hodd_sub_tail α hα).2.2 (he ▸ hz)
  let π := ZFSet.pairSep
    (fun x y ↦ ZFSet.pair x y ∈ ι ∨ ZFSet.pair y x ∈ ι ∨ (x ∉ C ∧ x ∉ R ∧ x = y)) κ κ
  have hπ_mem : π ∈ V := pairSep_mem (by zfdef) hκm hκm
  refine ⟨π, ⟨hπ_mem, ?_, ?_⟩, ?_, ?_⟩
  · refine ⟨⟨Filling.pairSep_subset, fun x hx ↦ ?_⟩, fun x₁ hx₁ x₂ hx₂ y hy h₁ h₂ ↦ ?_⟩
    · by_cases hxC : x ∈ C
      · obtain ⟨y, hy, huy⟩ := hι_inj.1.2 x hxC
        refine ⟨y, Filling.pair_mem_pairSep.mpr ⟨hx, (ZFSet.pair_mem_prod.mp (hι_inj.1.1 hy)).2,
          .inl hy⟩, fun y' hy' ↦ ?_⟩
        rcases (Filling.pair_mem_pairSep.mp hy').2.2 with h' | h' | ⟨hnc, -, -⟩
        · exact huy y' h'
        · exact (hCR_disj x hxC (mem_ran.mpr ⟨y', h'⟩)).elim
        · exact (hnc hxC).elim
      · by_cases hxR : x ∈ R
        · obtain ⟨c, hc⟩ := mem_ran.mp hxR
          have hcC := (ZFSet.pair_mem_prod.mp (hι_inj.1.1 hc)).1
          have hcκ := (ZFSet.mem_sdiff.mp (hCsub hcC)).1
          refine ⟨c, Filling.pair_mem_pairSep.mpr ⟨hx, hcκ, .inr (.inl hc)⟩, fun y' hy' ↦ ?_⟩
          rcases (Filling.pair_mem_pairSep.mp hy').2.2 with h' | h' | ⟨-, hnr, -⟩
          · exact (hxC (ZFSet.pair_mem_prod.mp (hι_inj.1.1 h')).1).elim
          · exact hι_inj.2 y' (ZFSet.pair_mem_prod.mp (hι_inj.1.1 h')).1 c hcC x hx h' hc
          · exact (hnr hxR).elim
        · refine ⟨x, Filling.pair_mem_pairSep.mpr ⟨hx, hx, .inr (.inr ⟨hxC, hxR, rfl⟩)⟩,
            fun y' hy' ↦ ?_⟩
          rcases (Filling.pair_mem_pairSep.mp hy').2.2 with h' | h' | ⟨-, -, he⟩
          · exact (hxC (ZFSet.pair_mem_prod.mp (hι_inj.1.1 h')).1).elim
          · exact (hxR (mem_ran.mpr ⟨y', h'⟩)).elim
          · exact he.symm
    · have h1 := (Filling.pair_mem_pairSep.mp h₁).2.2
      have h2 := (Filling.pair_mem_pairSep.mp h₂).2.2
      rcases h1 with ha1 | hb1 | ⟨hc1, hr1, rfl⟩ <;> rcases h2 with ha2 | hb2 | ⟨hc2, hr2, he⟩
      · exact hι_inj.2 x₁ (ZFSet.pair_mem_prod.mp (hι_inj.1.1 ha1)).1
          x₂ (ZFSet.pair_mem_prod.mp (hι_inj.1.1 ha2)).1 y hy ha1 ha2
      · exact (hCR_disj y (ZFSet.pair_mem_prod.mp (hι_inj.1.1 hb2)).1
          (mem_ran.mpr ⟨x₁, ha1⟩)).elim
      · exact (hr2 (he ▸ mem_ran.mpr ⟨x₁, ha1⟩)).elim
      · exact (hCR_disj y (ZFSet.pair_mem_prod.mp (hι_inj.1.1 hb1)).1
          (mem_ran.mpr ⟨x₂, ha2⟩)).elim
      · exact (hι_inj.1.2 y (ZFSet.pair_mem_prod.mp (hι_inj.1.1 hb1)).1).choose_spec.2 x₁ hb1
          |>.trans ((hι_inj.1.2 y (ZFSet.pair_mem_prod.mp (hι_inj.1.1 hb1)).1).choose_spec.2
            x₂ hb2).symm
      · exact (hc2 (he ▸ (ZFSet.pair_mem_prod.mp (hι_inj.1.1 hb1)).1)).elim
      · exact (hr1 (mem_ran.mpr ⟨x₂, ha2⟩)).elim
      · exact (hc1 (ZFSet.pair_mem_prod.mp (hι_inj.1.1 hb2)).1).elim
      · exact he.symm
  · intro y hy
    by_cases hyC : y ∈ C
    · obtain ⟨x, hx, -⟩ := hι_inj.1.2 y hyC
      have hxκ := (ZFSet.pair_mem_prod.mp (hι_inj.1.1 hx)).2
      exact ⟨x, hxκ, Filling.pair_mem_pairSep.mpr ⟨hxκ, hy, .inr (.inl hx)⟩⟩
    · by_cases hyR : y ∈ R
      · obtain ⟨c, hc⟩ := mem_ran.mp hyR
        have hcC := (ZFSet.pair_mem_prod.mp (hι_inj.1.1 hc)).1
        have hcκ := (ZFSet.mem_sdiff.mp (hCsub hcC)).1
        exact ⟨c, hcκ, Filling.pair_mem_pairSep.mpr ⟨hcκ, hy, .inl hc⟩⟩
      · exact ⟨y, hy, Filling.pair_mem_pairSep.mpr ⟨hy, hy, .inr (.inr ⟨hyC, hyR, rfl⟩)⟩⟩
  · intro α hα
    have hακ := hκ_ord.mem_trans hα ha
    have hnotC : α ∉ C := fun hc ↦ (ZFSet.mem_sdiff.mp (hCsub hc)).2 hα
    have hnotR : α ∉ R := fun hr ↦ by
      obtain ⟨c, hc⟩ := mem_ran.mp hr
      obtain ⟨-, -, _, _, γ, hγ, -, -, he⟩ := Filling.pair_mem_pairSep.mp hc
      exact (hodd_sub_tail γ hγ).2.1 (he ▸ hα)
    exact Filling.pair_mem_pairSep.mpr ⟨hακ, hακ, .inr (.inr ⟨hnotC, hnotR, rfl⟩)⟩
  · intro c hc
    obtain ⟨y, hy, -⟩ := hι_inj.1.2 c hc
    obtain ⟨-, -, _, _, α, hα, -, -, rfl⟩ := Filling.pair_mem_pairSep.mp hy
    have hcκ := (ZFSet.mem_sdiff.mp (hCsub hc)).1
    have hoκ := oddIdx_mem_limit hκ_lim (ZFSet.mem_sdiff.mp hα).1
    exact ⟨oddIdx α, (hodd_sub_tail α hα).1,
      Filling.pair_mem_pairSep.mpr ⟨hcκ, hoκ, .inl hy⟩⟩

end TopologyByExample.Forcing.CaptureSymmetry
