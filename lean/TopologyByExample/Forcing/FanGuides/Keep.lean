/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.FanStep
public import TopologyByExample.Forcing.Sacks.Splitting
import TopologyByExample.Forcing.FanGuides.GenericRun
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.TestSystems.Tables

/-!
# Forcings which keep guides

Let `b` and `v` be a guide for a countable elementary submodel `N`: the path `b` is generic over
`N`, and `v` almost contains the narrow sequences read from `b` by functions in `N`. A forcing
*keeps guides* if below each condition in `N` there is a condition which forces that the path is
generic over the extension of `N`, that `v` almost contains the narrow sequences read from the path
by names in `N`, and that one given name, which has an interpretation contained in `v`, keeps its
bound.

We prove that the forcing with perfect trees and promises keeps guides, and that Sacks forcing
keeps guides.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionPromise

open TransitiveModel PartitionForcing PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {b v : ℕ → ZFSet.{u}}
  {A B C D D' E F F₀ H K L N P S T T₀ W X Y Z Z₀ Ψ c f i j k p r t w x x' x₀ y z θ β γ : ZFSet.{u}}

/-! ### The relation between a state and its successors -/

/-- The set of states: fans in `N` with values contained in the sets coded by `γ` along the path
coded by `β`. -/
noncomputable def fanStates (V : Set ZFSet.{u}) [TransitiveModel V] (E A W N β γ : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ T ∈ V, ∃ F ∈ V, ∃ z ∈ V, ∃ Y ∈ V, ∃ Ψ ∈ V,
    x = code T F z (ZFSet.pair Y Ψ) ∧ (∃ j ∈ ZFSet.omega.{u}, NameIn V E A W j Y) ∧
    FanIn V E A Y Y T F z Ψ Ψ ∧ ∀ n ∈ V, ∀ t ∈ V, ZFSet.pair n t ∈ β → ∀ X ∈ V,
      ZFSet.pair t X ∈ Ψ → ∀ U ∈ V, ZFSet.pair n U ∈ γ → X ⊆ U) N

/-- The successor at time `k` meets the member of `N` with the number `k`, if this is a dense set,
and takes care of it, if it is a name. The number of a member of `N` is given by `f`. -/
def FanRel (V : Set ZFSet.{u}) [TransitiveModel V] (E A W N f β γ k x x' : ZFSet.{u}) : Prop :=
  ∃ T ∈ V, ∃ F ∈ V, ∃ z ∈ V, ∃ Y ∈ V, ∃ Ψ ∈ V, ∃ T' ∈ V, ∃ F' ∈ V, ∃ z' ∈ V, ∃ Y' ∈ V, ∃ Ψ' ∈ V,
    x = code T F z (ZFSet.pair Y Ψ) ∧ x' = code T' F' z' (ZFSet.pair Y' Ψ') ∧
    (∀ c ∈ N, ZFSet.pair c k ∈ f →
      (c ⊆ ZFSet.prod E (finSeqs A) → DensePairs V E A c → ∃ n ∈ V, ∃ t ∈ V, ZFSet.pair n t ∈ β ∧
        ∃ r ∈ E, ZFSet.pair (ZFSet.pair T' F') r ∈ (promisePoset V).le ∧ ZFSet.pair r t ∈ c) ∧
      ∀ j ∈ ZFSet.omega.{u}, NameIn V E A W j c → ∃ m ∈ ZFSet.omega.{u}, Above V m c Y') ∧
    Above V ∅ Y Y' ∧ ∀ n ∈ k, ∀ t ∈ V, ZFSet.pair n t ∈ β → ∃ X ∈ V,
      ZFSet.pair (ZFSet.pair T' F') (ZFSet.pair t X) ∈ Y ∧ ∃ U ∈ V, ZFSet.pair n U ∈ γ ∧ X ⊆ U

private theorem fanStates_mem (hE : Stock V E) (hW : Widths V A B K W) (hN : N ∈ V) (hβ : β ∈ V)
    (hγ : γ ∈ V) : fanStates V E A W N β γ ∈ V := by
  have hS := finSeqs_mem_of_mem hW.base
  have hWV := hW.mem
  have hEV := hE.mem
  have hle := (promisePoset V).le_mem
  have hCu := curves_mem (V := V)
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hb : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  have hbr := definable_branch (V := V)
  refine sep_mem_of_definable ?_ hN
  unfold NameIn FanIn Off code IsPoint
  zfdef [hbr]

private theorem definable_fanRel (hE : Stock V E) (hW : Widths V A B K W) (hN : N ∈ V)
    (hf : f ∈ V) (hβ : β ∈ V) (hγ : γ ∈ V) : Definable3 V (FanRel V E A W N f β γ) := by
  have hS := finSeqs_mem_of_mem hW.base
  have hWV := hW.mem
  have hEV := hE.mem
  have hle := (promisePoset V).le_mem
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hES := prod_mem hEV hS
  unfold FanRel NameIn DensePairs Above code
  zfdef

/-- The conditions in `G` have members in `N` which meet all dense sets in `N`, give all names in
`N` values contained in `v` along the path from some place on, and give the name `Y` such values at
all places. -/
structure Guarded (V : Set ZFSet.{u}) [TransitiveModel V] (E A W N : ZFSet.{u})
    (b v : ℕ → ZFSet.{u}) (Y : ZFSet.{u}) (G : Set ZFSet.{u}) : Prop where
  meets : ∀ D ∈ N, D ⊆ ZFSet.prod E (finSeqs A) → DensePairs V E A D →
    ∃ n, ∃ r ∈ G, r ∈ N ∧ ZFSet.pair r (b n) ∈ D
  covers : ∀ Z ∈ N, ∀ j ∈ ZFSet.omega.{u}, Name V E A W j Z → ∃ m, ∀ n ≥ m, ∃ r ∈ G, r ∈ N ∧
    ∃ X, X ⊆ v n ∧ ZFSet.pair r (ZFSet.pair (b n) X) ∈ Z
  keeps : ∀ n, ∃ r ∈ G, r ∈ N ∧ ∃ X, X ⊆ v n ∧ ZFSet.pair r (ZFSet.pair (b n) X) ∈ Y

omit [TransitiveModel V] in
private theorem Above.comp (h : Above V k Z Y) (h' : Above V ∅ Y X) :
    Above V k Z X := by
  intro r hr t ht U hU hm hk
  obtain ⟨U₁, hU₁, h1, h2⟩ := h' r hr t ht U hU hm (ZFSet.empty_subset _)
  obtain ⟨U₂, hU₂, h3, h4⟩ := h r hr t ht U₁ hU₁ h2 hk
  exact ⟨U₂, hU₂, fun _ h ↦ h1 (h3 h), h4⟩

omit [TransitiveModel V] in
private theorem Above.rfl' : Above V ∅ Y Y := fun _ _ _ _ U hU h _ ↦ ⟨U, hU, fun _ h ↦ h, h⟩

/-- **The fusion for guides.** Below each interpretation with values contained in `v` there is a
condition which follows runs of steps, and the conditions of each run guard the guide. -/
private theorem exists_guarding (hm : Model V θ N) (hE : Stock V E) (hW : Widths V A B K W)
    (hN : Reflects V E A K W N) (g : Guide V N A W b v) (hi : i ∈ ZFSet.omega.{u})
    (hY : Name V E A W i Y) (hf : Interp V False E A Y T₀ F₀ z Ψ) (hYN : Y ∈ N) (hTN : T₀ ∈ N)
    (hFN : F₀ ∈ N) (hzN : z ∈ N) (hΨN : Ψ ∈ N)
    (hv : ∀ n X, ZFSet.pair (b n) X ∈ Ψ → X ⊆ v n) :
    ∃ S H L Z₀ R x₀ A₀, States V L Z₀ ∧ Definable3 V R ∧ Follows V L R x₀ S H A₀ ∧
      (promisePoset V).Le (ZFSet.pair S H) (ZFSet.pair T₀ F₀) ∧
      ∀ s : ℕ → ZFSet.{u}, s 0 = x₀ → (∀ k, s k ∈ L ∧ R (zfNat k) (s k) (s (k + 1))) →
        ∀ G : Set ZFSet.{u}, (∀ c ∈ G, ∀ r ∈ E, (promisePoset V).Le c r → r ∈ G) →
          (∀ k T F y d, s k = code T F y d → ZFSet.pair T F ∈ E → ZFSet.pair T F ∈ G) →
            Guarded V E A W N b v Y G := by
  have hNV : N ∈ V := hm.elem.1
  obtain ⟨β, hβ, hβs⟩ := g.path
  obtain ⟨γ, hγ, hγs⟩ := g.sets
  obtain ⟨f, hfV, hff, hfi⟩ := hm.elem.2.1
  have hfn := isFunction_of_isFunc hff
  have hne : ∃ a, a ∈ N := ⟨_, hYN⟩
  have proj {x y} (h : ZFSet.pair x y ∈ N) : x ∈ N ∧ y ∈ N :=
    elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
  have mk {x y} (hx : x ∈ N) (hy : y ∈ N) : ZFSet.pair x y ∈ N :=
    elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2 hx hy
  have hbV (n : ℕ) : b n ∈ V := hm.trans (g.inN n)
  have hnV (n : ℕ) : zfNat.{u} n ∈ V := trans omega_mem (zfNat_mem_omega n)
  have hvV (n : ℕ) : v n ∈ V := (pair_mem_parts (trans hγ ((hγs _ _).mpr ⟨n, rfl, rfl⟩))).2
  -- the trivial dense set
  have hES := Model.prod_mem hm hN.stock hN.seqs
  have hESd : DensePairs V E A (ZFSet.prod E (finSeqs A)) := fun r hr t ht ↦
    ⟨r, hr, t, ht, ForcingPoset.Le.refl (hE.sub _ hr), fun _ h ↦ h,
      ZFSet.pair_mem_prod.mpr ⟨hr, ht⟩⟩
  let L := fanStates V E A W N β γ
  let R := FanRel V E A W N f β γ
  -- the members of the set of states
  have hL {x} : x ∈ L ↔ ∃ T F z Y Ψ, x = code T F z (ZFSet.pair Y Ψ) ∧ x ∈ N ∧
      (∃ j ∈ ZFSet.omega.{u}, Name V E A W j Y) ∧ Fan V E A Y Y T F z Ψ Ψ ∧
        ∀ n X, ZFSet.pair (b n) X ∈ Ψ → X ⊆ v n := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨hxN, T, -, F, -, z, -, Y, hY, Ψ, hΨ, rfl, ⟨j, hj, h1⟩, h2, h3⟩
      exact ⟨T, F, z, Y, Ψ, rfl, hxN, ⟨j, hj, (nameIn_iff hY).mp h1⟩,
        (fanIn_iff hE.mem hΨ hΨ).mp h2, fun n X h ↦ h3 _ (hnV n) _ (hbV n)
          ((hβs _ _).mpr ⟨n, rfl, rfl⟩) X (pair_mem_parts (trans hΨ h)).2 h _ (hvV n)
            ((hγs _ _).mpr ⟨n, rfl, rfl⟩)⟩
    · rintro ⟨T, F, z, Y, Ψ, rfl, hxN, ⟨j, hj, h1⟩, h2, h3⟩
      obtain ⟨h4, h5⟩ := pair_mem_parts (hm.trans hxN)
      obtain ⟨h4, h6⟩ := pair_mem_parts h4
      obtain ⟨h7, h8⟩ := pair_mem_parts h5
      obtain ⟨h8, h9⟩ := pair_mem_parts h8
      refine ⟨hxN, T, h4, F, h6, z, h7, Y, h8, Ψ, h9, rfl, ⟨j, hj, (nameIn_iff h8).mpr h1⟩,
        (fanIn_iff hE.mem h9 h9).mpr h2, fun n _ t _ hnt X _ hX U _ hU ↦ ?_⟩
      obtain ⟨n₁, rfl, rfl⟩ := (hβs _ _).mp hnt
      obtain ⟨n₂, h10, rfl⟩ := (hγs _ _).mp hU
      obtain rfl := zfNat_injective h10
      exact h3 _ X hX
  have hSt : States V L N := by
    have key {T F y d} (h : code T F y d ∈ L) : ∃ Y Ψ, d = ZFSet.pair Y Ψ ∧
        Fan V E A Y Y T F y Ψ Ψ := by
      obtain ⟨T', F', z', Y, Ψ, he, -, -, h1, -⟩ := hL.mp h
      obtain ⟨rfl, rfl, rfl, rfl⟩ := code_inj he
      exact ⟨Y, Ψ, rfl, h1⟩
    refine ⟨fanStates_mem hE hW hNV hβ hγ, hNV, fun x hx ↦ ?_, fun h ↦ ?_, fun h ↦ ?_, fun h ↦ ?_,
      fun h ↦ ?_⟩
    · obtain ⟨T, F, z, Y, Ψ, rfl, hxN, -⟩ := hL.mp hx
      exact ⟨T, F, z, _, (proj (proj hxN).2).2, rfl⟩
    all_goals obtain ⟨Y, Ψ, -, h⟩ := key h
    · exact hE.sub _ h.cond
    · exact h.curve
    · exact h.point
    · exact h.branch
  have hRd : Definable3 V R := definable_fanRel hE hW hNV hfV hβ hγ
  have hsteps : Steps L R := by
    intro k hk T F z d hx t ht hty
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨T₂, F₂, z₂, Y, Ψ, he, hxN, ⟨j, hj, hY⟩, hf, hv⟩ := hL.mp hx
    obtain ⟨rfl, rfl, rfl, rfl⟩ := code_inj he
    obtain ⟨hTF, hzd⟩ := proj hxN
    obtain ⟨hTN, hFN⟩ := proj hTF
    obtain ⟨hzN, hd⟩ := proj hzd
    obtain ⟨hYN, hΨN⟩ := proj hd
    obtain ⟨l, hl, -⟩ := exists_isFunc_of_mem_rndBinSeqs ht
    -- the requirement with the number `k`
    obtain ⟨D, hDN, hDs, hDd, hD⟩ : ∃ D ∈ N, D ⊆ ZFSet.prod E (finSeqs A) ∧ DensePairs V E A D ∧
        ∀ c ∈ N, ZFSet.pair c (zfNat k) ∈ f → c ⊆ ZFSet.prod E (finSeqs A) →
          DensePairs V E A c → D = c := by
      by_cases h : ∃ c ∈ N, ZFSet.pair c (zfNat k) ∈ f ∧ c ⊆ ZFSet.prod E (finSeqs A) ∧
          DensePairs V E A c
      · obtain ⟨c, hc, h1, h2, h3⟩ := h
        exact ⟨c, hc, h2, h3, fun c' hc' h4 _ _ ↦ hfi c hc c' hc' _ hk h1 h4⟩
      · exact ⟨_, hES, fun _ h ↦ h, hESd, fun c hc h1 h2 h3 ↦ (h ⟨c, hc, h1, h2, h3⟩).elim⟩
    obtain ⟨Z, hZN, j', hj', hZ, hZs⟩ : ∃ Z ∈ N, ∃ j ∈ ZFSet.omega.{u}, Name V E A W j Z ∧
        ∀ c ∈ N, ZFSet.pair c (zfNat k) ∈ f → (∃ j ∈ ZFSet.omega.{u}, Name V E A W j c) →
          Z = c := by
      by_cases h : ∃ c ∈ N, ZFSet.pair c (zfNat k) ∈ f ∧ ∃ j ∈ ZFSet.omega.{u}, Name V E A W j c
      · obtain ⟨c, hc, h1, j, hj, h2⟩ := h
        exact ⟨c, hc, j, hj, h2, fun c' hc' h4 _ ↦ hfi c hc c' hc' _ hk h1 h4⟩
      · exact ⟨Y, hYN, j, hj, hY, fun c hc h1 h2 ↦ (h ⟨c, hc, h1, h2⟩).elim⟩
    obtain ⟨T', hT', F', hF', z', hz', Y', hY', Ψ', hΨ', hYn, hf', hv', h1, -, h2, h3,
      ⟨n, r, hr, hle, hrD⟩, ⟨m, hmω, hab⟩, hab', h4⟩ := exists_step hm hE hW hN g hj hj' hY hZ
        hf.interp hDd hDs hYN hZN hDN hTN hFN hzN hΨN hv (max l k)
    obtain ⟨h5, u, hu, huz, hcomp, hin⟩ := h2 trivial
    refine ⟨T', F', z', _, hL.mpr ⟨T', F', z', Y', Ψ', rfl,
      mk (mk hT' hF') (mk hz' (mk hY' hΨ')), hYn, hf', hv'⟩, ?_, h5, h1,
      ⟨u, hu, hin t ht hty (hl ▸ zfNat_subset_iff.mpr (le_max_left _ _)), huz, hcomp⟩, h3⟩
    refine ⟨T, hm.trans hTN, F, hm.trans hFN, z, hm.trans hzN, Y, hm.trans hYN, Ψ, hm.trans hΨN,
      T', hm.trans hT', F', hm.trans hF', z', hm.trans hz', Y', hm.trans hY', Ψ', hm.trans hΨ',
      rfl, rfl, fun c hc hck ↦ ⟨fun hcs hcd ↦ ?_, fun j hj hcn ↦ ?_⟩, hab',
      fun n hn t _ hnt ↦ ?_⟩
    · obtain rfl := hD c hc hck hcs hcd
      exact ⟨_, hnV n, _, hbV n, (hβs _ _).mpr ⟨n, rfl, rfl⟩, r, hr, hle, hrD⟩
    · obtain rfl := hZs c hc hck ⟨j, hj, (nameIn_iff (hm.trans hc)).mp hcn⟩
      exact ⟨m, hmω, hab⟩
    · obtain ⟨n, rfl, rfl⟩ := (hβs _ _).mp hnt
      obtain ⟨X, hX, hXY⟩ := h4 n ((zfNat_mem_iff.mp hn).trans_le (le_max_right _ _))
      exact ⟨X, (hY.mem_parts (hm.trans hYN) hXY).2.2, hXY, _, hvV n,
        (hγs _ _).mpr ⟨n, rfl, rfl⟩, hX⟩
  -- the first fan
  obtain ⟨T₁, hT₁, F₁, hF₁, z₁, hz₁, Y₁, hY₁, Ψ₁, hΨ₁, hYn, hf₁, hv₁, h1, h2, -, -, -, -, hab, -⟩ :=
    exists_step hm hE hW hN g hi hi hY hY hf hESd (fun _ h ↦ h) hYN hYN hES hTN hFN hzN hΨN hv 0
  have hx₁ : code T₁ F₁ z₁ (ZFSet.pair Y₁ Ψ₁) ∈ L := hL.mpr ⟨T₁, F₁, z₁, Y₁, Ψ₁, rfl,
    mk (mk hT₁ hF₁) (mk hz₁ (mk hY₁ hΨ₁)), hYn, hf₁, hv₁⟩
  obtain ⟨S, H, A₀, hle, hfol⟩ := exists_follows hSt hRd hsteps hx₁
  have hc₁ := mem_iff.mp (hE.sub _ hf₁.cond)
  refine ⟨S, H, L, N, R, _, A₀, hSt, hRd, hfol,
    hle.trans (le_of_subset (hE.sub _ hf.cond) hc₁.1 hc₁.2 h2 h1), fun s hs0 hs G hup hG ↦ ?_⟩
  -- the conditions of a run
  choose T F z Y' Ψ' hsc hsN hsn hsf hsv using fun k ↦ hL.mp (hs k).1
  have hcN (k) : ZFSet.pair (T k) (F k) ∈ N := (proj (hsc k ▸ hsN k)).1
  have hcG (k) : ZFSet.pair (T k) (F k) ∈ G := hG k _ _ _ _ (hsc k) (hsf k).cond
  have hrel (k) : (∀ c ∈ N, ZFSet.pair c (zfNat k) ∈ f →
      (c ⊆ ZFSet.prod E (finSeqs A) → DensePairs V E A c → ∃ n ∈ V, ∃ t ∈ V, ZFSet.pair n t ∈ β ∧
        ∃ r ∈ E, ZFSet.pair (ZFSet.pair (T (k + 1)) (F (k + 1))) r ∈ (promisePoset V).le ∧
          ZFSet.pair r t ∈ c) ∧
      ∀ j ∈ ZFSet.omega.{u}, NameIn V E A W j c → ∃ m ∈ ZFSet.omega.{u},
        Above V m c (Y' (k + 1))) ∧ Above V ∅ (Y' k) (Y' (k + 1)) ∧
      ∀ n ∈ zfNat k, ∀ t ∈ V, ZFSet.pair n t ∈ β → ∃ X ∈ V,
        ZFSet.pair (ZFSet.pair (T (k + 1)) (F (k + 1))) (ZFSet.pair t X) ∈ Y' k ∧
          ∃ U ∈ V, ZFSet.pair n U ∈ γ ∧ X ⊆ U := by
    obtain ⟨T₂, -, F₂, -, z₂, -, Y₂, -, Ψ₂, -, T₃, -, F₃, -, z₃, -, Y₃, -, Ψ₃, -, h3, h4, h5⟩ :=
      (hs k).2
    rw [hsc] at h3 h4
    obtain ⟨-, -, -, h6⟩ := code_inj h3
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp h6
    obtain ⟨rfl, rfl, -, h7⟩ := code_inj h4
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp h7
    exact h5
  have hchain {k l : ℕ} (h : k ≤ l) : Above V ∅ (Y' k) (Y' l) := by
    induction h with
    | refl => exact Above.rfl'
    | step _ ih => exact Above.comp ih (hrel _).2.1
  have hnum {c} (hc : c ∈ N) : ∃ k : ℕ, ZFSet.pair c (zfNat k) ∈ f := by
    obtain ⟨n, hn, -⟩ := hff.2 c hc
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hff.1 hn)).2
    exact ⟨k, hn⟩
  -- the values of a name below the names of the run
  have hval {Z : ZFSet.{u}} (m : ℕ) (k : ℕ) (h : Above V (zfNat m) Z (Y' k)) (n : ℕ) (hn : m ≤ n) :
      ∃ r ∈ G, r ∈ N ∧ ∃ X, X ⊆ v n ∧ ZFSet.pair r (ZFSet.pair (b n) X) ∈ Z := by
    let J := max k (n + 1)
    obtain ⟨X, hX, h1, U, -, h2, h3⟩ := (hrel J).2.2 (zfNat n)
      (zfNat_mem_iff.mpr ((Nat.lt_succ_self n).trans_le (le_max_right _ _))) (b n) (hbV n)
        ((hβs _ _).mpr ⟨n, rfl, rfl⟩)
    obtain ⟨n', h4, rfl⟩ := (hγs _ _).mp h2
    obtain rfl := zfNat_injective h4
    have hrV := hm.trans (hcN (J + 1))
    obtain ⟨X₁, hX₁, h5, h6⟩ := hchain (le_max_left k (n + 1)) _ hrV _ (hbV n) X hX h1
      (ZFSet.empty_subset _)
    obtain ⟨X₂, -, h7, h8⟩ := h _ hrV _ (hbV n) X₁ hX₁ h6
      (by rw [g.length]; exact zfNat_subset_iff.mpr hn)
    exact ⟨_, hcG (J + 1), hcN (J + 1), X₂, fun _ h ↦ h3 (h5 (h7 h)), h8⟩
  refine ⟨fun D hD hDs hDd ↦ ?_, fun Z hZ j hj hZn ↦ ?_, fun n ↦ hval 0 0 ?_ n (Nat.zero_le _)⟩
  · obtain ⟨k, hk⟩ := hnum hD
    obtain ⟨n, -, t, -, hnt, r, hr, hle, hrD⟩ := ((hrel k).1 D hD hk).1 hDs hDd
    obtain ⟨n, rfl, rfl⟩ := (hβs _ _).mp hnt
    have hc := hcN (k + 1)
    have hbn := g.inN n
    have hEN := hN.stock
    have hleN := hN.order
    have hs := PartitionTight.sep_mem_model hm hEN
      (R := fun r ↦ ZFSet.pair (ZFSet.pair (T (k + 1)) (F (k + 1))) r ∈ (promisePoset V).le ∧
        ZFSet.pair r (b n) ∈ D) (by bdef hne)
    obtain ⟨r', hr', h⟩ := hm.pick hs ⟨r, ZFSet.mem_sep.mpr ⟨hr, hle, hrD⟩⟩
    obtain ⟨hrE, h3, h4⟩ := ZFSet.mem_sep.mp h
    exact ⟨n, r', hup _ (hcG _) r' hrE h3, hr', h4⟩
  · obtain ⟨k, hk⟩ := hnum hZ
    obtain ⟨m, hmω, h⟩ := ((hrel k).1 Z hZ hk).2 j hj ((nameIn_iff (hm.trans hZ)).mpr hZn)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmω
    exact ⟨m, hval m (k + 1) h⟩
  · have h : Y₁ = Y' 0 := by
      have h := hs0.symm.trans (hsc 0)
      obtain ⟨-, -, -, h⟩ := code_inj h
      exact (ZFSet.pair_inj.mp h).1
    exact h ▸ hab

/-! ### Forcings which keep guides -/

/-- The set `Y` is a name, over the forcing `Q`, for a function on the finite sequences in `A`
whose values have the width `j`. -/
structure NameOver (Q : ForcingPoset V) (A W j Y : ZFSet.{u}) : Prop where
  sub : ∀ w ∈ Y, ∃ r ∈ Q.P, ∃ t ∈ finSeqs A, ∃ X, w = ZFSet.pair r (ZFSet.pair t X)
  width : ∀ {r t X}, ZFSet.pair r (ZFSet.pair t X) ∈ Y → ZFSet.pair j (ZFSet.pair t X) ∈ W
  dense : ∀ r ∈ Q.P, ∀ t ∈ finSeqs A, ∃ r' ∈ Q.P, Q.Le r' r ∧
    ∃ X, ZFSet.pair r' (ZFSet.pair t X) ∈ Y
  down : ∀ {r r' t X}, ZFSet.pair r (ZFSet.pair t X) ∈ Y → r' ∈ Q.P → Q.Le r' r →
    ZFSet.pair r' (ZFSet.pair t X) ∈ Y
  unique : ∀ {r t X X'}, ZFSet.pair r (ZFSet.pair t X) ∈ Y → ZFSet.pair r (ZFSet.pair t X') ∈ Y →
    X = X'

/-- The function `Ψ` interprets the name `Y` below `p`: for each finite sequence `t` a condition
below `p` decides the name at all initial segments of `t` with the values of `Ψ`. -/
structure Interprets (Q : ForcingPoset V) (A Y p Ψ : ZFSet.{u}) : Prop where
  func : ∀ {t X X'}, ZFSet.pair t X ∈ Ψ → ZFSet.pair t X' ∈ Ψ → X = X'
  sub : ∀ w ∈ Ψ, ∃ t ∈ finSeqs A, ∃ X, w = ZFSet.pair t X
  decides : ∀ t ∈ finSeqs A, ∃ r, Q.Le r p ∧ ∀ s ∈ finSeqs A, s ⊆ t →
    ∃ X, ZFSet.pair s X ∈ Ψ ∧ ZFSet.pair r (ZFSet.pair s X) ∈ Y

/-- The filter `G` keeps the guide `b`, `v` for the submodel `N`, and the bound of the name `Y`: the
pair of `G` and the path is generic over `N`, the sequence `v` almost contains the narrow sequences
which are read from the path by names in `N`, and it contains the values of `Y` at all places. -/
structure KeepsAt (Q : ForcingPoset V) (A W N : ZFSet.{u}) (b v : ℕ → ZFSet.{u}) (Y : ZFSet.{u})
    (G : Set ZFSet.{u}) : Prop where
  meets : ∀ D ∈ N, D ⊆ ZFSet.prod Q.P (finSeqs A) → (∀ r ∈ Q.P, ∀ t ∈ finSeqs A, ∃ r' ∈ Q.P,
    ∃ e ∈ finSeqs A, Q.Le r' r ∧ t ⊆ e ∧ ZFSet.pair r' e ∈ D) →
      ∃ n, ∃ r ∈ G, r ∈ N ∧ ZFSet.pair r (b n) ∈ D
  covers : ∀ Z ∈ N, ∀ j ∈ ZFSet.omega.{u}, NameOver Q A W j Z → ∃ m, ∀ n ≥ m, ∃ r ∈ G, r ∈ N ∧
    ∃ X, X ⊆ v n ∧ ZFSet.pair r (ZFSet.pair (b n) X) ∈ Z
  keeps : ∀ n, ∃ r ∈ G, r ∈ N ∧ ∃ X, X ⊆ v n ∧ ZFSet.pair r (ZFSet.pair (b n) X) ∈ Y

/-- The forcing `Q` keeps guides: below each condition in a submodel which contains one parameter,
and for each name with an interpretation contained in `v` along the path, there is a condition which
forces that the guide is kept. -/
def KeepsGuides (Q : ForcingPoset V) (A W : ZFSet.{u}) : Prop :=
  ∃ P ∈ V, ∀ θ N, Model V θ N → P ∈ N → ∀ b v : ℕ → ZFSet.{u}, Guide V N A W b v →
    ∀ p ∈ Q.P, p ∈ N → ∀ i ∈ ZFSet.omega.{u}, ∀ Y ∈ N, NameOver Q A W i Y → ∀ Ψ ∈ N,
      Interprets Q A Y p Ψ → (∀ n X, ZFSet.pair (b n) X ∈ Ψ → X ⊆ v n) →
        ∃ q, Q.Le q p ∧ ∀ G : Set ZFSet.{u}, IsGeneric Q G → q ∈ G → KeepsAt Q A W N b v Y G

private theorem interp_of_decides (hE : Stock V E) (hT : ZFSet.pair T F ∈ E) (hz : z ∈ V)
    (hzp : IsPoint z) (hYd : ∀ {r r' t X}, ZFSet.pair r (ZFSet.pair t X) ∈ Y → r' ∈ E →
      (promisePoset V).Le r' r → ZFSet.pair r' (ZFSet.pair t X) ∈ Y)
    (h1 : ∀ {t X X'}, ZFSet.pair t X ∈ Ψ → ZFSet.pair t X' ∈ Ψ → X = X')
    (h2 : ∀ w ∈ Ψ, ∃ t ∈ finSeqs A, ∃ X, w = ZFSet.pair t X)
    (h3 : ∀ t ∈ finSeqs A, ∃ r ∈ E, (promisePoset V).Le r (ZFSet.pair T F) ∧
      ∀ s ∈ finSeqs A, s ⊆ t → ∃ X, ZFSet.pair s X ∈ Ψ ∧ ZFSet.pair r (ZFSet.pair s X) ∈ Y) :
    Interp V False E A Y T F z Ψ := by
  refine ⟨hT, hz, hzp, h1, h2, fun t ht ↦ ?_⟩
  obtain ⟨r, hr, hle, h⟩ := h3 t ht
  obtain ⟨S, H, rfl⟩ := exists_pair (hE.sub _ hr)
  have hE' := hE.union hT hr hle
  have hc := mem_iff.mp (hE.sub _ hE')
  refine ⟨S, F ∪ H, hE', fun _ h ↦ ZFSet.mem_union.mpr (.inl h), (le_iff.mp hle).2.2.1,
    fun h ↦ h.elim, fun s hs hst ↦ ?_⟩
  obtain ⟨X, h4, h5⟩ := h s hs hst
  exact ⟨X, h4, hYd h5 hE' (le_of_subset (hE.sub _ hr) hc.1 hc.2 (fun _ h ↦ h)
    fun _ h ↦ ZFSet.mem_union.mpr (.inr h))⟩

private theorem name_promise (h : NameOver (promisePoset V) A W j Y) :
    Name V (promisePoset V).P A W j Y := ⟨h.sub, h.width, h.dense, h.down, h.unique⟩

/-- **The forcing with perfect trees and promises keeps guides.** -/
theorem keepsGuides_promise (hW : Widths V A B K W) : KeepsGuides (promisePoset V) A W := by
  have hE := stock_promise (V := V)
  obtain ⟨P, hP, hr⟩ := exists_reflects hE hW
  refine ⟨P, hP, fun θ N hm hPN b v g p hp hpN i hi Y hYN hY Ψ hΨN hint hv ↦ ?_⟩
  have hN := hr θ N hm hPN
  obtain ⟨T, F, rfl⟩ := exists_pair hp
  obtain ⟨hTN, hFN⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hpN
  obtain ⟨z, hzN, hz⟩ := hN.point
  have hY' := name_promise hY
  have hf : Interp V False (promisePoset V).P A Y T F z Ψ := by
    refine interp_of_decides hE hp (hm.trans hzN) hz hY'.down hint.func hint.sub fun t ht ↦ ?_
    obtain ⟨r, hr, h⟩ := hint.decides t ht
    exact ⟨r, hr.mem_left, hr, h⟩
  obtain ⟨S, H, L, Z₀, R, x₀, A₀, hSt, hRd, hfol, hle, h⟩ :=
    exists_guarding hm hE hW hN g hi hY' hf hYN hTN hFN hzN hΨN hv
  refine ⟨_, hle, fun G hG hq ↦ ?_⟩
  obtain ⟨s, hs0, hs⟩ := hfol.exists_run hSt hRd hG hq
  have hgu := h s hs0 (fun k ↦ ⟨(hs k).1, (hs k).2.1⟩) G
    (fun c hc r hr hcr ↦ hG.upward hc hr hcr) fun k T F y d hsk _ ↦ by
      obtain ⟨-, -, T', F', y', d', he, hT⟩ := hs k
      obtain ⟨rfl, rfl, -, -⟩ := code_inj (hsk.symm.trans he)
      exact hT
  exact ⟨hgu.meets, fun Z hZ j hj hZn ↦ hgu.covers Z hZ j hj (name_promise hZn), hgu.keeps⟩

/-! ### Sacks forcing -/

/-- The set `D'` consists of the pairs `((T, ∅), w)` with `(T, w)` in `D`. -/
private def Star (V : Set ZFSet.{u}) [TransitiveModel V] (D D' : ZFSet.{u}) : Prop :=
  ∀ c ∈ V, c ∈ D' ↔ ∃ T ∈ nodeSets V, ∃ w ∈ V, c = ZFSet.pair (ZFSet.pair T ∅) w ∧
    ZFSet.pair T w ∈ D

private theorem exists_star (hC : C ∈ V) (hD : D ⊆ ZFSet.prod (sacksPoset V).P C) (hDV : D ∈ V) :
    ∃ D' ∈ V, Star V D D' := by
  have hN := nodeSets_mem (V := V)
  have h0 := empty_mem V
  refine ⟨ZFSet.sep (fun c ↦ ∃ T ∈ nodeSets V, ∃ w ∈ V, c = ZFSet.pair (ZFSet.pair T ∅) w ∧
    ZFSet.pair T w ∈ D) (ZFSet.prod (ZFSet.prod (nodeSets V) {∅}) C),
    sep_mem_of_definable (by zfdef) (prod_mem (prod_mem hN
      (by simpa using upair_mem h0 h0)) hC),
    fun c _ ↦ ZFSet.mem_sep.trans (and_iff_right_of_imp ?_)⟩
  rintro ⟨T, hT, w, -, rfl, h⟩
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hT, ZFSet.mem_singleton.mpr rfl⟩,
    (ZFSet.pair_mem_prod.mp (hD h)).2⟩

private theorem Star.iff (hD : D ∈ V) (hD' : D' ∈ V) (h : Star V D D')
    (hs : ∀ r w, ZFSet.pair r w ∈ D → r ∈ (sacksPoset V).P) :
    ZFSet.pair r w ∈ D' ↔ ∃ T, r = ZFSet.pair T ∅ ∧ ZFSet.pair T w ∈ D := by
  constructor
  · intro hw
    obtain ⟨T, -, w', -, he, h'⟩ := (h _ (trans hD' hw)).mp hw
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨T, rfl, h'⟩
  · rintro ⟨T, rfl, hw⟩
    have hT := mem_sacksP.mp (hs _ _ hw)
    have hTV := mem_nodeSets.mpr ⟨hT.1, hT.2.1⟩
    have hwV := (pair_mem_parts (trans hD hw)).2
    exact (h _ (pair_mem (pair_mem hT.1 (empty_mem V)) hwV)).mpr ⟨T, hTV, w, hwV, rfl, hw⟩

private theorem sacks_le {T T' : ZFSet.{u}} : (promisePoset V).Le (ZFSet.pair T' ∅) (ZFSet.pair T ∅)
    ↔ (sacksPoset V).Le T' T := by
  rw [le_iff, sacksPoset_le_iff]
  have h {T : ZFSet.{u}} : Rows V ∅ ∧ Thin V ∅ T ↔ IsSacksTree V T :=
    ⟨fun h ↦ h.2.1, fun h ↦ ⟨rows_empty, h, fun a ha ↦ (ZFSet.notMem_empty a ha).elim⟩⟩
  rw [h, h]
  exact and_congr_right fun _ ↦ and_congr_right fun _ ↦ ⟨fun h ↦ h.1, fun h ↦ ⟨h, fun _ _ h ↦ h⟩⟩

private theorem exists_of_stock (h : r ∈ sacksStock V) : ∃ T, r = ZFSet.pair T ∅ ∧
    T ∈ (sacksPoset V).P := by
  obtain ⟨T, F, rfl⟩ := exists_pair (stock_sacks.sub _ h)
  obtain ⟨hT, rfl⟩ := mem_sacksStock.mp h
  exact ⟨T, rfl, mem_sacksP.mpr hT⟩

private theorem stock_of_mem (h : T ∈ (sacksPoset V).P) : ZFSet.pair T ∅ ∈ sacksStock V :=
  mem_sacksStock.mpr ⟨mem_sacksP.mp h, rfl⟩

private theorem NameOver.cond (h : NameOver (sacksPoset V) A W j Y) (r w : ZFSet.{u})
    (hw : ZFSet.pair r w ∈ Y) : r ∈ (sacksPoset V).P := by
  obtain ⟨r', hr, t, -, X, he⟩ := h.sub _ hw
  exact (ZFSet.pair_inj.mp he).1 ▸ hr

private theorem name_star (h : NameOver (sacksPoset V) A W j Y) (hY : Y ∈ V) {Y' : ZFSet.{u}}
    (hY' : Y' ∈ V) (hs : Star V Y Y') : Name V (sacksStock V) A W j Y' := by
  have key {r w} := hs.iff (r := r) (w := w) hY hY' h.cond
  refine ⟨fun c hc ↦ ?_, fun hr ↦ ?_, fun r hr t ht ↦ ?_, fun hr hr' hle ↦ ?_, fun hr hr' ↦ ?_⟩
  · obtain ⟨T, hT, w, -, rfl, hw⟩ := (hs c (trans hY' hc)).mp hc
    obtain ⟨r, hr, t, ht, X, he⟩ := h.sub _ hw
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨_, stock_of_mem hr, t, ht, X, rfl⟩
  · obtain ⟨T, -, hw⟩ := key.mp hr
    exact h.width hw
  · obtain ⟨T, rfl, hT⟩ := exists_of_stock hr
    obtain ⟨T', hT', hle, X, hX⟩ := h.dense T hT t ht
    exact ⟨_, stock_of_mem hT', sacks_le.mpr hle, X, key.mpr ⟨T', rfl, hX⟩⟩
  · obtain ⟨T, rfl, hw⟩ := key.mp hr
    obtain ⟨T', rfl, hT'⟩ := exists_of_stock hr'
    exact key.mpr ⟨T', rfl, h.down hw hT' (sacks_le.mp hle)⟩
  · obtain ⟨T, rfl, hw⟩ := key.mp hr
    obtain ⟨T', he, hw'⟩ := key.mp hr'
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
    exact h.unique hw hw'

/-- **Sacks forcing keeps guides.** -/
theorem keepsGuides_sacks (hW : Widths V A B K W) : KeepsGuides (sacksPoset V) A W := by
  have hE := stock_sacks (V := V)
  have hS := finSeqs_mem_of_mem hW.base
  have hSB := prod_mem hS hW.values
  have hSP := (sacksPoset V).P_mem
  have hN' := nodeSets_mem (V := V)
  have h0 := empty_mem V
  have hst : Definable2 V (Star V) := by
    unfold Star
    zfdef
  have hC₁ := prod_mem hSP hSB
  have hC₂ := prod_mem hSP hS
  obtain ⟨P, hP, hr⟩ := exists_reflects hE hW
  obtain ⟨P₁, hP₁, hr₁⟩ := exists_reflecting hst (powersetIn_mem hC₁)
  obtain ⟨P₂, hP₂, hr₂⟩ := exists_reflecting hst (powersetIn_mem hC₂)
  refine ⟨_, pair_mem hP (pair_mem hP₁ hP₂), fun θ N hm hPN b v g p hp hpN i hi Y hYN hY Ψ hΨN hint
    hv ↦ ?_⟩
  have proj {x y} (h : ZFSet.pair x y ∈ N) : x ∈ N ∧ y ∈ N :=
    elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
  have hN := hr θ N hm (proj hPN).1
  have hname {j Z} (hZ : NameOver (sacksPoset V) A W j Z) (hZN : Z ∈ N) :
      ∃ Z' ∈ N, Star V Z Z' := by
    have hZV := hm.trans hZN
    have hsub : Z ⊆ ZFSet.prod (sacksPoset V).P (ZFSet.prod (finSeqs A) B) := fun w hw ↦ by
      obtain ⟨r, hr, t, ht, X, rfl⟩ := hZ.sub w hw
      obtain ⟨_, -, _, -, _, hX, he⟩ := hW.sub _ (hZ.width hw)
      exact ZFSet.pair_mem_prod.mpr ⟨hr, ZFSet.pair_mem_prod.mpr ⟨ht,
        (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).2).2 ▸ hX⟩⟩
    exact hr₁ θ N hm (proj (proj hPN).2).1 Z hZN ((mem_powersetIn hC₁).mpr ⟨hZV, hsub⟩)
      (exists_star hSB hsub hZV)
  have h0N : (∅ : ZFSet.{u}) ∈ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega
    hm.elem.2.2 ⟨_, hYN⟩ (zfNat_mem_omega 0)
  obtain ⟨Y', hYN', hYs⟩ := hname hY hYN
  have hYV := hm.trans hYN
  have hYV' := hm.trans hYN'
  have hY' := name_star hY hYV hYV' hYs
  obtain ⟨z, hzN, hz⟩ := hN.point
  have hf : Interp V False (sacksStock V) A Y' p ∅ z Ψ := by
    refine interp_of_decides hE (stock_of_mem hp) (hm.trans hzN) hz hY'.down hint.func hint.sub
      fun t ht ↦ ?_
    obtain ⟨r, hr, h⟩ := hint.decides t ht
    refine ⟨_, stock_of_mem hr.mem_left, sacks_le.mpr hr, fun s hs hst ↦ ?_⟩
    obtain ⟨X, h1, h2⟩ := h s hs hst
    exact ⟨X, h1, (hYs.iff hYV hYV' hY.cond).mpr ⟨r, rfl, h2⟩⟩
  obtain ⟨S, H, L, Z₀, R, x₀, A₀, hSt, hRd, hfol, hle, h⟩ :=
    exists_guarding hm hE hW hN g hi hY' hf hYN' hpN h0N hzN hΨN hv
  obtain ⟨h1, h2, h3, -⟩ := le_iff.mp hle
  refine ⟨S, sacksPoset_le_iff.mpr ⟨h1.2.1, h2.2.1, h3⟩, fun G hG hq ↦ ?_⟩
  obtain ⟨s, hs0, hs⟩ := hfol.exists_run_sacks hSt hRd hG hq
  have hgu := h s hs0 (fun k ↦ ⟨(hs k).1, (hs k).2.1⟩) {c | ∃ T ∈ G, c = ZFSet.pair T ∅}
    (fun c hc r hr hcr ↦ by
      obtain ⟨T, hT, rfl⟩ := hc
      obtain ⟨T', rfl, hT'⟩ := exists_of_stock hr
      exact ⟨T', hG.upward hT hT' (sacks_le.mp hcr), rfl⟩) fun k T F y d hsk hTE ↦ by
      obtain ⟨-, -, T', F', y', d', he, hT⟩ := hs k
      obtain ⟨rfl, rfl, -, -⟩ := code_inj (hsk.symm.trans he)
      exact ⟨T, hT, by rw [(mem_sacksStock.mp hTE).2]⟩
  refine ⟨fun D hDN hDs hDd ↦ ?_, fun Z hZN j hj hZ ↦ ?_, fun n ↦ ?_⟩
  · have hDV := hm.trans hDN
    obtain ⟨D', hDN', hD'⟩ := hr₂ θ N hm (proj (proj hPN).2).2 D hDN
      ((mem_powersetIn hC₂).mpr ⟨hDV, hDs⟩) (exists_star hS hDs hDV)
    have hcond (r w) (h : ZFSet.pair r w ∈ D) : r ∈ (sacksPoset V).P :=
      (ZFSet.pair_mem_prod.mp (hDs h)).1
    have key {r w} := hD'.iff (r := r) (w := w) hDV (hm.trans hDN') hcond
    obtain ⟨n, r, ⟨T, hT, rfl⟩, hrN, h'⟩ := hgu.meets D' hDN' (fun c hc ↦ by
      obtain ⟨T, -, w, -, rfl, hw⟩ := (hD' c (trans (hm.trans hDN') hc)).mp hc
      obtain ⟨h4, h5⟩ := ZFSet.pair_mem_prod.mp (hDs hw)
      exact ZFSet.pair_mem_prod.mpr ⟨stock_of_mem h4, h5⟩) fun r hr t ht ↦ by
        obtain ⟨T, rfl, hT⟩ := exists_of_stock hr
        obtain ⟨T', hT', e, he, hle, hte, hD⟩ := hDd T hT t ht
        exact ⟨_, stock_of_mem hT', e, he, sacks_le.mpr hle, hte, key.mpr ⟨T', rfl, hD⟩⟩
    obtain ⟨T', he, h'⟩ := key.mp h'
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
    exact ⟨n, T, hT, (proj hrN).1, h'⟩
  · obtain ⟨Z', hZN', hZs⟩ := hname hZ hZN
    have hZV := hm.trans hZN
    have hZV' := hm.trans hZN'
    obtain ⟨m, hm'⟩ := hgu.covers Z' hZN' j hj (name_star hZ hZV hZV' hZs)
    refine ⟨m, fun n hn ↦ ?_⟩
    obtain ⟨r, ⟨T, hT, rfl⟩, hrN, X, hX, h'⟩ := hm' n hn
    obtain ⟨T', he, h'⟩ := (hZs.iff hZV hZV' hZ.cond).mp h'
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
    exact ⟨T, hT, (proj hrN).1, X, hX, h'⟩
  · obtain ⟨r, ⟨T, hT, rfl⟩, hrN, X, hX, h'⟩ := hgu.keeps n
    obtain ⟨T', he, h'⟩ := (hYs.iff hYV hYV' hY.cond).mp h'
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
    exact ⟨T, hT, (proj hrN).1, X, hX, h'⟩

end TopologyByExample.Forcing.PartitionPromise
