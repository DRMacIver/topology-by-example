/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreePoints.Limits
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# Extending conditions near the limits

Let `h : K₁ ≅ K₂` be an isomorphism of countable elementary submodels which fixes the poset, and let
`y₁` and `y₂` be the limits given by `Setting.exists_limits`. For a dense set in `K₁` we extend a
condition in `K₁` such that the new points are near given rows of `y₁`, and their images under `h`
are near given rows of `y₂`. The limits are not bad for the promises in the submodels. So for each
promise we can choose finitely many rows such that the boxes which contain all points near these
rows still form a promise.

If the conditions of a decreasing sequence only add points near more and more rows of a limit, then
all their points together are small, and the promises are kept.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct

open TransitiveModel TreePoset PPointLimit ProperIteration PartitionTight
open FarRelationRows (fst snd fst_pair snd_pair fst_mem snd_mem definable_fst definable_snd
  definable_apply defTerm_apply)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {X τ φ A D J K K₁ K₂ O W a a' b g g' h k m p q r t x y y₁ y₂ z θ ξ η : ZFSet.{u}}

/-- The points in `a'` which are not in `a` are near the rows of `y` given by `g`. -/
@[expose] def Adds (V : Set ZFSet.{u}) [TransitiveModel V] (X y g a a' : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ X, ∀ t ∈ rlsq V, ZFSet.pair ξ t ∈ a' → ZFSet.pair ξ t ∉ a → ∀ k ∈ ZFSet.omega,
    ZFSet.pair ξ k ∈ g → NearIn t fun j ↦ ZFSet.pair ξ (ZFSet.pair k j) ∈ y

/-- The rows of `y` given by `g` show that `y` belongs to the box `b`. -/
@[expose] def Held (V : Set ZFSet.{u}) [TransitiveModel V] (X y g b : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ X, ∀ A ∈ rls V, ZFSet.pair ξ A ∈ b → ∃ k ∈ ZFSet.omega, ZFSet.pair ξ k ∈ g ∧
    ∀ j ∈ ZFSet.omega, ZFSet.pair ξ (ZFSet.pair k j) ∈ y → j ∈ A

/-- The boxes in `O` which contain the new points and all points near the rows given by `g` form a
subfamily of a member of the ideal. -/
@[expose] def Lost (V : Set ZFSet.{u}) [TransitiveModel V] (X J y O a a' g : ZFSet.{u}) : Prop :=
  ∃ S ∈ J, ∀ b ∈ O, Fits V X a a' b → Held V X y g b → b ∈ S

private theorem Adds.fits (h : Adds V X y g a a') (h' : Held V X y g b) : Fits V X a a' b :=
  fun ξ hξ A hA hb t ht h1 h2 ↦
    let ⟨k, hk, hkg, hj⟩ := h' ξ hξ A hA hb
    let ⟨m, hm, hmt⟩ := h ξ hξ t ht h1 h2 k hk hkg
    ⟨m, hm, fun j hjω hjt ↦ hj j hjω (hmt j hjω hjt)⟩

private theorem Adds.trans {a'' : ZFSet.{u}} (h : Adds V X y g a a')
    (h' : Adds V X y g' a' a'') (hg : g ⊆ g') : Adds V X y g a a'' :=
    fun ξ hξ t ht h1 h2 k hk hkg ↦ by
  by_cases h3 : ZFSet.pair ξ t ∈ a'
  exacts [h ξ hξ t ht h3 h2 k hk hkg, h' ξ hξ t ht h1 h3 k hk (hg hkg)]

/-- No points are new for equal sets of points. -/
theorem Adds.refl : Adds V X y g a a := fun _ _ _ _ h h' ↦ (h' h).elim

private theorem Held.mono (h : Held V X y g b) (hg : g ⊆ g') : Held V X y g' b :=
  fun ξ hξ A hA hb ↦ let ⟨k, hk, hkg, hj⟩ := h ξ hξ A hA hb; ⟨k, hk, hg hkg, hj⟩

private theorem Lost.anti (h : Lost V X J y O a a' g') (hg : g ⊆ g') : Lost V X J y O a a' g :=
  let ⟨S, hS, h⟩ := h
  ⟨S, hS, fun b hb h1 h2 ↦ h b hb h1 (h2.mono hg)⟩

/-- `Adds` is definable. -/
theorem definable_adds (hX : X ∈ V) (hy : y ∈ V) : Definable3 V (Adds V X y) := by
  have h1 := rlsq_mem (V := V)
  unfold Adds NearIn
  zfdef

/-- `Held` is definable. -/
theorem definable_held (hX : X ∈ V) (hy : y ∈ V) : Definable2 V (Held V X y) := by
  have h1 := rls_mem (V := V)
  unfold Held
  zfdef

/-- The graph of a function contains each argument with its value. -/
theorem apply_of_pair {f B C : ZFSet.{u}} (hf : ZFSet.IsFunc B C f)
    (hx : x ∈ B) :
    ZFSet.pair x (apply f x) ∈ f :=
  pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hx)

namespace Setting

variable (S : Setting V X τ φ J)

include S

/-! ### Keeping a promise -/

/-- A promise is kept with finitely many additional rows of the limit. -/
theorem exists_kept (hK : Model V θ K) (P : HasPars V X τ φ J K)
    (hKc : IsCountableElemSubmodel V K (heredCardLtIn V θ)) (hy : Avoids V X τ J K y)
    (hq : q ∈ conds V X τ φ J) (hqK : q ∈ K) (hqp : CondLe V X q p) (hO : O ∈ pro p)
    (hg : g ∈ gds V (X ∩ K)) :
    ∃ g' ∈ gds V (X ∩ K), g ⊆ g' ∧ ¬ Lost V X J y O (sup p) (sup q) g' := by
  by_contra! hno
  have I := S.ideal
  have S₀ := S.fams
  have hX := S₀.index_mem
  have hJ := I.mem
  have hω := omega_mem (M := V)
  have hne : ∃ x, x ∈ K := ⟨X, P.index⟩
  have hωK := hK.omega_mem P.index
  obtain ⟨hu, huX, huc⟩ := idx_mem hX hKc
  have hPV := proms_mem hX hJ
  obtain ⟨-, hs, hc⟩ := (mem_ctbl hPV).mp (mem_conds hq).2.1
  have hO' := hqp.2 O hO
  have hO'K := hK.countable_subset (pars_model hK hq hqK).2.2.1 hc hO'
  set O' := restr V X O (sup p) (sup q)
  obtain ⟨hO'f, hO'J⟩ := mem_proms.mp (hs hO')
  have hO'V := TransitiveModel.trans (fms_mem hX) hO'f
  -- the limit is not bad
  have hgood : ¬ Bad V X J O' y := by
    obtain ⟨W, hW, hWc⟩ := I.exists_covers_bad S₀ hO'f hO'J
    have hin {ρ₁ ρ₂ : (ℕ → ZFSet.{u}) → ZFSet.{u}} (h1 : BTerm K ρ₁) (h2 : BTerm K ρ₂) :=
      P.bdef_inBox hωK h1 h2
    have h2 := P.ideal
    have hH := heredCardLtIn_isTransitive hK.mem hK.regular.1
    have hBH := hK.elem.2.2.1 (model_prod_mem hK P.index (model_prod_mem hK hωK hωK))
    have hzH {z} (hz : z ∈ pts V X τ) : z ∈ heredCardLtIn V θ :=
      subset_mem_heredCardLtIn_of_mem hK.mem hK.regular.1 (TransitiveModel.trans S₀.pts_mem hz) hBH
        (S₀.mem_pts.mp hz).2.1
    obtain ⟨W', hW'K, hW'⟩ := exists_mem_model_all hK (R := fun z W ↦ W ∈ J ∧
      (PtF X τ (rlsq V) z → (∃ S ∈ J, ∀ b ∈ O', InBox V X z b → b ∈ S) → InSome V X z W))
      (.and (.mem (.var hne 1) (.const h2)) (.imp (P.bdef_ptF (.var hne 0))
        (.imp (.bex (.const h2) (.ball (.const hO'K) (.imp (hin (.var hne 2) (.var hne 0))
          (.mem (.var hne 0) (.var hne 1))))) (P.bdef_inSome hωK (.var hne 0) (.var hne 1)))))
      (hH _ (hK.elem.2.2.1 h2) hW) fun z hz ↦ ⟨hW, fun h ↦ hWc z ((ptF_iff hX
        (TransitiveModel.trans (heredCardLtIn_mem hK.mem) hz)).mp h)⟩
    have hW'J := (hW' y (hzH hy.1)).1
    have hW'c := (hW' y (hzH hy.1)).2 ((ptF_iff hX (TransitiveModel.trans S₀.pts_mem hy.1)).mpr
      hy.1)
    exact fun h ↦ hy.2 W' hW'J hW'K (hW'c h)
  have hG : gds V (X ∩ K) ∈ V := b3FinSubsetsIn_mem (prod_mem hu hω)
  have hyV := TransitiveModel.trans S₀.pts_mem hy.1
  have hheld := definable_held hX hyV
  obtain ⟨c, hc, hcf, hcv⟩ := exists_selector_of_definable (I := gds V (X ∩ K)) (B := J)
    (P := fun e S ↦ ∀ b ∈ O', Held V X y e b → b ∈ S) hG hJ (by zfdef [hheld]) fun e he ↦ by
      have hge : g ∪ e ∈ gds V (X ∩ K) := by
        obtain ⟨h1, h2⟩ := (mem_gds hu).mp hg
        obtain ⟨h3, h4⟩ := (mem_gds hu).mp he
        refine (mem_gds hu).mpr ⟨fun x hx ↦ (ZFSet.mem_union.mp hx).elim (h1 ·) (h3 ·),
          (h2.union h4).subset fun x hx ↦ ZFSet.mem_union.mp hx⟩
      obtain ⟨S, hS, h⟩ := hno _ hge fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
      exact ⟨S, hS, fun b hb hh ↦ h b (mem_restr.mp hb).1 (mem_restr.mp hb).2
        (hh.mono fun _ h ↦ ZFSet.mem_union.mpr (.inr h))⟩
  have hr := ran_mem hc
  refine hgood ⟨ZFSet.sUnion (ran c), I.sUnion S₀ hr (hasInjectionIn_trans hr hG hω
    (hasInjectionIn_ran_of_func hG hc hcf) (gds_countable hu huc)) fun S hS ↦ ?_,
      fun b hb hyb ↦ ?_⟩
  · obtain ⟨g, hg⟩ := mem_ran.mp hS
    exact (ZFSet.pair_mem_prod.mp (hcf.1 hg)).2
  · obtain ⟨e, he, h⟩ := exists_nhds hX hu (((mem_fms hX).mp hO'f).2.1 hb)
      (P.onSet hK hO'f hO'K hb) hyb
    exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨e, apply_of_pair hcf he⟩, hcv e he b hb h⟩

/-! ### Images of conditions -/

omit S in
/-- The points of the image of a condition. -/
theorem mem_sup_map (S₀ : Fams V X τ φ) (F : Fixes V X τ φ J θ K₁ K₂ h)
    (hp : p ∈ conds V X τ φ J) (hpK : p ∈ K₁) (he : sup (apply h p) = apply h (sup p)) :
    (∀ ξ t, ZFSet.pair ξ t ∈ sup p → ZFSet.pair (apply h ξ) t ∈ sup (apply h p)) ∧
      ∀ ξ t, ZFSet.pair ξ t ∈ sup (apply h p) →
        ∃ η ∈ K₁, η ∈ X ∧ apply h η = ξ ∧ ZFSet.pair η t ∈ sup p := by
  have H := F.iso
  have hK := H.model₁
  obtain ⟨-, hsK, -⟩ := pars_model hK hp hpK
  obtain ⟨-, hs, hsc⟩ := (mem_ctbl S₀.points_mem).mp (mem_conds hp).1
  have hsub := hK.countable_subset hsK hsc
  have hm {η t} (hx : ZFSet.pair η t ∈ sup p) :
      η ∈ K₁ ∧ η ∈ X ∧ apply h (ZFSet.pair η t) = ZFSet.pair (apply h η) t := by
    obtain ⟨h1, h2⟩ := hK.unpair (hsub hx)
    obtain ⟨h3, h4⟩ := ZFSet.pair_mem_prod.mp (S₀.points_sub (hs hx))
    exact ⟨h1, h3, by rw [H.map_pair h1 h2, H.fix h2 (rlsq_hered h4)]⟩
  rw [he]
  constructor
  · exact fun ξ t hx ↦ (H.mem_image hsK hsc).mpr ⟨_, hx, (hm hx).2.2⟩
  · intro ξ t hx
    obtain ⟨x, hxp, hxe⟩ := (H.mem_image hsK hsc).mp hx
    obtain ⟨η, -, t', -, rfl⟩ := ZFSet.mem_prod.mp (S₀.points_sub (hs hxp))
    obtain ⟨h1, h2, h3⟩ := hm hxp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (h3.symm.trans hxe)
    exact ⟨η, h1, h2, rfl, hxp⟩

/-! ### Dense sets -/

omit S in
private theorem mem_sup_iff : x ∈ sup p ↔ ∃ a b, p = ZFSet.pair a b ∧ ∃ s t, a = ZFSet.pair s t ∧
    x ∈ s := by
  constructor
  · intro hxp
    obtain ⟨s, t, he, hx⟩ := FarRelationRows.mem_fst.mp hxp
    have hs : ({s, t} : ZFSet.{u}) ∈ fst p := by
      rw [he]
      exact ZFSet.mem_pair.mpr (.inr rfl)
    obtain ⟨a, b, rfl, -⟩ := FarRelationRows.mem_fst.mp hs
    rw [fst_pair] at he
    exact ⟨a, b, rfl, s, t, he, hx⟩
  · rintro ⟨_, _, rfl, _, _, rfl, hx⟩
    rwa [sup, fst_pair, fst_pair]

/-- **The step for a dense set.** -/
theorem exists_dense_step (F : Fixes V X τ φ J θ K₁ K₂ h) (hL : S.poset.le ∈ K₁)
    (hcond : ∀ p ∈ conds V X τ φ J, p ∈ K₁ → sup (apply h p) = apply h (sup p))
    (hy : ∀ g₁ ∈ gds V (X ∩ K₁), ∀ g₂ ∈ gds V (X ∩ K₂), ∀ O ∈ J, O ∈ K₁ → ∃ x ∈ pts V X τ,
      x ∈ K₁ ∧ ¬ InSome V X x O ∧ NearG X y₁ g₁ x ∧ NearG X y₂ g₂ (apply h x))
    (hp : p ∈ conds V X τ φ J) (hpK : p ∈ K₁) (hg : g ∈ gds V (X ∩ K₁))
    (hg' : g' ∈ gds V (X ∩ K₂)) (hDK : D ∈ K₁) (hDs : D ⊆ conds V X τ φ J)
    (hd : ∀ q ∈ conds V X τ φ J, ∃ r ∈ D, CondLe V X r q) :
    ∃ q ∈ D, q ∈ K₁ ∧ CondLe V X q p ∧ Adds V X y₁ g (sup p) (sup q) ∧
      Adds V X y₂ g' (sup (apply h p)) (sup (apply h q)) := by
  have I := S.ideal
  have S₀ := S.fams
  have P := F.left
  have H := F.iso
  have hK := H.model₁
  have hX := S₀.index_mem
  have hω := omega_mem (M := V)
  have hωK := F.omega₁
  have hne : ∃ x, x ∈ K₁ := ⟨X, P.index⟩
  obtain ⟨hu₁, -, -⟩ := idx_mem hX H.left
  obtain ⟨hu₂, -, -⟩ := idx_mem hX H.right
  obtain ⟨hgs, hgf⟩ := (mem_gds hu₁).mp hg
  obtain ⟨hgs', hgf'⟩ := (mem_gds hu₂).mp hg'
  -- the finite set of indices
  let u := ZFSet.sep (fun ξ ↦ (∃ k, ZFSet.pair ξ k ∈ g) ∨ ∃ k, ZFSet.pair (apply h ξ) k ∈ g')
    (X ∩ K₁)
  have huf : {ξ | ξ ∈ u}.Finite := by
    have h1 : {ξ | ξ ∈ K₁ ∧ ∃ k, ZFSet.pair (apply h ξ) k ∈ g'}.Finite :=
      Set.Finite.of_finite_image (f := apply h) ((hgf'.image fst).subset (by
        rintro _ ⟨ξ, ⟨-, k, hk⟩, rfl⟩
        exact ⟨_, hk, fst_pair⟩)) fun a ha b hb he ↦ H.inj ha.1 hb.1 he
    refine ((hgf.image fst).union h1).subset fun ξ hξ ↦ ?_
    obtain ⟨hξ, ⟨k, hk⟩ | hk⟩ := ZFSet.mem_sep.mp hξ
    exacts [.inl ⟨_, hk, fst_pair⟩, .inr ⟨(ZFSet.mem_inter.mp hξ).2, hk⟩]
  have huK₁ : u ⊆ K₁ := fun ξ hξ ↦ (ZFSet.mem_inter.mp (ZFSet.mem_sep.mp hξ).1).2
  have huX : u ⊆ X := fun ξ hξ ↦ (ZFSet.mem_inter.mp (ZFSet.mem_sep.mp hξ).1).1
  have huK := hK.finite_mem P.index huf fun ξ hξ ↦ huK₁ hξ
  have hu := hK.trans huK
  have hB := S.dense_mem_ideal hp (hK.trans hDK) hDs hd hu huX
    (CccPrecaliber.isCountableIn_of_finite hu huf)
  -- the points of the members of the dense set
  let E := ZFSet.sep (fun z ↦ ∃ q x, z = ZFSet.pair q x ∧ ∃ a b, q = ZFSet.pair a b ∧ ∃ s t,
    a = ZFSet.pair s t ∧ x ∈ s) (ZFSet.prod D τ)
  have hE : E ∈ K₁ := hK.sep (model_prod_mem hK hDK P.points) (R := fun ρ ↦ ∃ q x,
    ρ 0 = ZFSet.pair q x ∧ ∃ a b, q = ZFSet.pair a b ∧ ∃ s t, a = ZFSet.pair s t ∧ x ∈ s)
    (.bex_pair 0 (.bex_pair 1 (.bex_pair 1 (PureDelta0.mem 4 1)))) [] (by simp) fun _ _ ↦ Iff.rfl
  have hEm {q x} (hq : q ∈ D) : ZFSet.pair q x ∈ E ↔ x ∈ sup q := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod, mem_sup_iff]
    constructor
    · rintro ⟨-, _, _, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · exact fun h ↦ ⟨⟨hq, ((mem_ctbl S₀.points_mem).mp (mem_conds (hDs hq)).1).2.1
        (mem_sup_iff.mpr h)⟩, _, _, rfl, h⟩
  let R (b q : ZFSet.{u}) : Prop := ZFSet.pair q p ∈ S.poset.le ∧ ∀ ξ ∈ X, ∀ A ∈ rls V,
    ZFSet.pair ξ A ∈ b → ∀ t ∈ rlsq V, ZFSet.pair q (ZFSet.pair ξ t) ∈ E →
      ZFSet.pair ξ t ∉ sup p → ∃ m ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ZFSet.pair m j ∈ t → j ∈ A
  have hR {b q} (hq : q ∈ D) : R b q ↔ CondLe V X q p ∧ Fits V X (sup p) (sup q) b := by
    refine and_congr ⟨fun h ↦ (S.le_iff.mp h).2.2, fun h ↦ S.le_iff.mpr ⟨hDs hq, hp, h⟩⟩ ?_
    refine forall₂_congr fun ξ _ ↦ forall₂_congr fun A _ ↦ imp_congr_right fun _ ↦
      forall₂_congr fun t _ ↦ ?_
    rw [hEm hq]
    exact Iff.rfl
  obtain ⟨-, hsK, -⟩ := pars_model hK hp hpK
  have k1 := P.index
  have k2 := P.reals
  have k3 := P.squares
  have hBK := sep_mem_model hK P.boxes (R := fun b ↦ OnSet V X b u ∧ ¬ ∃ q ∈ D, R b q)
    (.and (P.bdef_onSet (.var hne 0) (.const huK)) (by unfold R; bdef hne))
  have hBe : ZFSet.sep (fun b ↦ OnSet V X b u ∧ ¬ ∃ q ∈ D, R b q) (bxs V X) =
      ZFSet.sep (fun b ↦ OnSet V X b u ∧ ¬ ∃ q ∈ D, CondLe V X q p ∧ Fits V X (sup p) (sup q) b)
        (bxs V X) := ZFSet.ext fun b ↦ by
    rw [ZFSet.mem_sep, ZFSet.mem_sep]
    exact and_congr_right fun _ ↦ and_congr_right fun _ ↦ not_congr (exists_congr fun q ↦
      and_congr_right fun hq ↦ hR hq)
  rw [hBe] at hBK
  obtain ⟨x, hx, hxK, hxB, hxg, hxg'⟩ := hy g hg g' hg' _ hB hBK
  -- rows of the point
  have c₁ (w : {w // w ∈ g}) : ∃ r ∈ ZFSet.prod u ZFSet.omega, ∃ ξ k m, w.val = ZFSet.pair ξ k ∧
      r = ZFSet.pair ξ m ∧ m ∈ ZFSet.omega ∧ ∀ j ∈ ZFSet.omega,
        ZFSet.pair ξ (ZFSet.pair m j) ∈ x → ZFSet.pair ξ (ZFSet.pair k j) ∈ y₁ := by
    obtain ⟨w, hw⟩ := w
    obtain ⟨ξ, hξ, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hgs hw)
    obtain ⟨m, hm, h⟩ := hxg ξ (ZFSet.mem_inter.mp hξ).1 k hk hw
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hξ, .inl ⟨k, hw⟩⟩, hm⟩, ξ, k, m, rfl,
      rfl, hm, h⟩
  have c₂ (w : {w // w ∈ g'}) : ∃ r ∈ ZFSet.prod u ZFSet.omega, ∃ ξ k m, ξ ∈ K₁ ∧
      w.val = ZFSet.pair (apply h ξ) k ∧ r = ZFSet.pair ξ m ∧ m ∈ ZFSet.omega ∧
        ∀ j ∈ ZFSet.omega, ZFSet.pair ξ (ZFSet.pair m j) ∈ x →
          ZFSet.pair (apply h ξ) (ZFSet.pair k j) ∈ y₂ := by
    obtain ⟨w, hw⟩ := w
    obtain ⟨ξ, hξ, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hgs' hw)
    obtain ⟨hξX, hξK⟩ := ZFSet.mem_inter.mp hξ
    obtain ⟨m, hm, h'⟩ := hxg' ξ hξX k hk hw
    obtain ⟨η, hη, rfl⟩ := H.preimage hξK
    refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨ZFSet.mem_inter.mpr
      ⟨(F.map_mem P.index F.index hη).mpr hξX, hη⟩, .inr ⟨k, hw⟩⟩, hm⟩, η, k, m, hη, rfl, rfl, hm,
        fun j hj hj' ↦ h' j hj ((F.map_row hxK hη hm hj).mp hj')⟩
  choose r₁ hr₁ hv₁ using c₁
  choose r₂ hr₂ hv₂ using c₂
  have : Finite {w // w ∈ g} := hgf
  have : Finite {w // w ∈ g'} := hgf'
  have hrf : (Set.range r₁ ∪ Set.range r₂).Finite :=
    (Set.finite_range r₁).union (Set.finite_range r₂)
  obtain ⟨g₀, hg₀, hgm⟩ := CccPrecaliber.exists_finite_mem (M := V) (prod_mem hu hω)
    hrf.toFinset fun x hx ↦ by
      rcases hrf.mem_toFinset.mp hx with ⟨w, rfl⟩ | ⟨w, rfl⟩
      exacts [hr₁ w, hr₂ w]
  -- the box of the point
  obtain ⟨b, hb, hbu, hbn, hbm, hbm'⟩ := exists_nhds_box hX hu huX (TransitiveModel.trans
    S₀.pts_mem hx) hg₀
  have hbK : b ∈ K₁ := by
    refine hK.finite_mem P.index ((mem_bxs hX).mp hb).2 fun w hw ↦ ?_
    obtain ⟨ξ, k, hk, rfl⟩ := hbm w hw
    obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (((mem_gds hu).mp hg₀).1 hk)
    have h3 := huK₁ h1
    have h4 := (F.nat h2).1
    exact hK.pair h3 (sep_mem_model hK hωK (R := fun j ↦ ZFSet.pair ξ (ZFSet.pair k j) ∈ x)
      (by bdef hne))
  have hxb : InBox V X x b := (hbn x).mpr fun ξ _ k hk _ ↦ Fams.near_row hk
  obtain ⟨q, hq, hqR⟩ : ∃ q ∈ D, R b q := by
    by_contra hn
    refine hxB ⟨b, ?_, hxb⟩
    rw [← hBe]
    exact ZFSet.mem_sep.mpr ⟨hb, hbu, hn⟩
  obtain ⟨q', hq'K, hq'⟩ := hK.pick (sep_mem_model hK hDK (R := R b) (by unfold R; bdef hne))
    ⟨q, ZFSet.mem_sep.mpr ⟨hq, hqR⟩⟩
  obtain ⟨hq'D, hq'R⟩ := ZFSet.mem_sep.mp hq'
  obtain ⟨hle, hfit⟩ := (hR hq'D).mp hq'R
  have hnear {ξ m t} (hξ : ξ ∈ X) (hm : ZFSet.pair ξ m ∈ g₀) (ht : t ∈ rlsq V)
      (h1 : ZFSet.pair ξ t ∈ sup q') (h2 : ZFSet.pair ξ t ∉ sup p) :
      ∃ n ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ZFSet.pair n j ∈ t →
        ZFSet.pair ξ (ZFSet.pair m j) ∈ x := by
    have hA := (ZFSet.pair_mem_prod.mp (((mem_bxs hX).mp hb).1 (hbm' ξ m hm))).2
    obtain ⟨n, hn, h⟩ := hfit ξ hξ _ hA (hbm' ξ m hm) t ht h1 h2
    exact ⟨n, hn, fun j hj hjt ↦ (ZFSet.mem_sep.mp (h j hj hjt)).2⟩
  refine ⟨q', hq'D, hq'K, hle, fun ξ hξ t ht h1 h2 k hk hkg ↦ ?_,
    fun ξ hξ t ht h1 h2 k hk hkg ↦ ?_⟩
  · obtain ⟨ξ', k', m, he, he', -, hj⟩ := hv₁ ⟨_, hkg⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨n, hn, h⟩ := hnear hξ ((hgm _).mpr (hrf.mem_toFinset.mpr (.inl ⟨_, he'⟩))) ht h1 h2
    exact ⟨n, hn, fun j hjω hjt ↦ hj j hjω (h j hjω hjt)⟩
  · obtain ⟨ξ', k', m, hξ'K, he, he', -, hj⟩ := hv₂ ⟨_, hkg⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have hq'c := hDs hq'D
    obtain ⟨η, hη, hηX, he, hηt⟩ := (mem_sup_map S₀ F hq'c hq'K (hcond _ hq'c hq'K)).2 _ _ h1
    obtain rfl := H.inj hη hξ'K he
    obtain ⟨n, hn, h⟩ := hnear hηX ((hgm _).mpr (hrf.mem_toFinset.mpr (.inr ⟨_, he'⟩))) ht hηt
      fun h ↦ h2 ((mem_sup_map S₀ F hp hpK (hcond _ hp hpK)).1 _ _ h)
    exact ⟨n, hn, fun j hjω hjt ↦ hj j hjω (h j hjω hjt)⟩

end Setting

/-! ### Lower bounds of a sequence -/

/-- A decreasing sequence of conditions `Q n` and sets `G n` of rows of `y`, together with a set
`a'` of points which contains exactly the points of the conditions at the indices in `K`. -/
structure Chain (V : Set ZFSet.{u}) [TransitiveModel V] (X τ φ J K y a' : ZFSet.{u})
    (Q G : ℕ → ZFSet.{u}) : Prop where
  cond : ∀ n, Q n ∈ conds V X τ φ J
  le : ∀ n, CondLe V X (Q (n + 1)) (Q n)
  adds : ∀ n, Adds V X y (G n) (sup (Q n)) (sup (Q (n + 1)))
  rows : ∀ n, G n ⊆ G (n + 1)
  all : ∀ ξ ∈ X, ξ ∈ K → ∀ k ∈ ZFSet.omega, ∃ n, ZFSet.pair ξ k ∈ G n
  kept : ∀ n, ∀ O ∈ pro (Q n), ∃ m ≥ n, ¬ Lost V X J y O (sup (Q n)) (sup (Q m)) (G m)
  sub : ∀ n, sup (Q n) ⊆ a'
  cov : ∀ ξ ∈ K, ∀ t, ZFSet.pair ξ t ∈ a' → ∃ n, ZFSet.pair ξ t ∈ sup (Q n)
  onSet : ∀ n, ∀ O ∈ pro (Q n), ∀ b ∈ O, OnSet V X b (X ∩ K)

namespace Chain

variable {Q G : ℕ → ZFSet.{u}} (C : Chain V X τ φ J K y a' Q G)

include C

theorem le_of {m n : ℕ} (hmn : m ≤ n) : CondLe V X (Q n) (Q m) := by
  induction n, hmn using Nat.le_induction with
  | base => exact .refl
  | succ n _ ih => exact (C.le n).trans ih

theorem rows_of {m n : ℕ} (hmn : m ≤ n) : G m ⊆ G n := by
  induction n, hmn using Nat.le_induction with
  | base => exact fun _ h ↦ h
  | succ n _ ih => exact fun _ h ↦ C.rows n (ih h)

theorem adds_of {m n : ℕ} (hmn : m ≤ n) : Adds V X y (G m) (sup (Q m)) (sup (Q n)) := by
  induction n, hmn using Nat.le_induction with
  | base => exact .refl
  | succ n hmn ih => exact ih.trans (C.adds n) (C.rows_of hmn)

/-- The new points of `a'` at an index in `K` are near the chosen rows. -/
theorem adds_all (n : ℕ) (hξ : ξ ∈ X) (hξK : ξ ∈ K) (ht : t ∈ rlsq V)
    (h1 : ZFSet.pair ξ t ∈ a') (h2 : ZFSet.pair ξ t ∉ sup (Q n)) (hk : k ∈ ZFSet.omega)
    (hkg : ZFSet.pair ξ k ∈ G n) : NearIn t fun j ↦ ZFSet.pair ξ (ZFSet.pair k j) ∈ y := by
  obtain ⟨m, hm⟩ := C.cov ξ hξK t h1
  exact C.adds_of (le_max_right m n) ξ hξ t ht ((C.le_of (le_max_left m n)).1 hm) h2 k hk hkg

/-- The points in `a'` are small at the indices in `K`. -/
theorem small (S₀ : Fams V X τ φ) (hy : y ∈ pts V X τ) (ha' : a' ⊆ τ) (hξ : ξ ∈ X)
    (hξK : ξ ∈ K) : SmallAt V φ a' ξ (sec V sq τ ξ) := by
  have T := S₀.family ξ hξ
  obtain ⟨t₀, ht₀, hpk⟩ := S₀.exists_pick hy hξ
  obtain ⟨n₀, hn₀, A, hA, hsep⟩ := T.separated t₀ ht₀
  obtain ⟨N, hN⟩ := C.all ξ hξ hξK n₀ hn₀
  obtain ⟨c, hc, hcc, hcφ, hcs⟩ := (mem_conds (C.cond N)).2.2 ξ hξ
  obtain ⟨hAr, hAφ⟩ := ZFSet.mem_sep.mp hA
  have hAV := TransitiveModel.trans rls_mem hAr
  obtain ⟨hcV, hcr⟩ := (mem_powersetIn rls_mem).mp hc
  refine ⟨insert A c, (mem_powersetIn rls_mem).mpr ⟨insert_mem hAV hcV, fun B hB ↦ ?_⟩,
    isCountableIn_insert hAV hcV hcc, fun B hB ↦ ?_, fun s hs ↦ ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hB with rfl | hB
    exacts [hAr, hcr hB]
  · rcases ZFSet.mem_insert_iff.mp hB with rfl | hB
    exacts [hAφ, hcφ B hB]
  rcases hsep s hs with h | ⟨m₁, hm₁, h1⟩
  · exact .inl ⟨A, ZFSet.mem_insert _ _, h⟩
  rcases hcs s hs with ⟨B, hB, h⟩ | ⟨m₂, hm₂, h2⟩
  · exact .inl ⟨B, ZFSet.mem_insert_of_mem _ hB, h⟩
  have hrow {s m n j} (hs : s ∈ sec V sq τ ξ) (hn : n ∈ ZFSet.omega) (hj : j ∈ ZFSet.omega)
      (hmn : m = n ∨ m ∈ n) (h : ZFSet.pair n j ∈ s) : ZFSet.pair m j ∈ s := by
    rcases hmn with rfl | hmn
    exacts [h, T.antitone s hs n hn m hmn j hj h]
  obtain ⟨m, hm, hmm₁, hmm₂⟩ := Fams.max_omega hm₁ hm₂
  refine .inr ⟨m, hm, fun t ht hta hts ↦ ?_⟩
  by_cases hN' : ZFSet.pair ξ t ∈ sup (Q N)
  · obtain ⟨i, hi, h⟩ := hts
    exact h2 t ht hN' ⟨i, hi, fun j hj hjt ↦ hrow hs hm hj hmm₂ (h j hj hjt)⟩
  obtain ⟨i, hi, h3⟩ := hts
  obtain ⟨i', hi', h4⟩ := C.adds_all N hξ hξK ht hta hN' hn₀ hN
  have htT : t ∈ sec V sq τ ξ := ZFSet.mem_sep.mpr ⟨ht, ha' hta⟩
  obtain ⟨l, hl, hil, hil'⟩ := Fams.max_omega hi hi'
  obtain ⟨j, hj, hjt⟩ := T.row_nonempty t htT l hl
  exact h1 j hj (hrow hs hm hj hmm₁ (h3 j hj (hrow htT hl hj hil hjt)))
    ((hpk.row_iff hn₀ hj).mp (h4 j hj (hrow htT hl hj hil' hjt)))

/-- The promises of the conditions are kept by `a'`. -/
theorem promise {n : ℕ} (hO : O ∈ pro (Q n)) : restr V X O (sup (Q n)) a' ∉ J := by
  intro hJ
  obtain ⟨m, hnm, hk⟩ := C.kept n O hO
  refine hk ⟨_, hJ, fun b hb hf hh ↦ mem_restr.mpr ⟨hb, fun ξ hξ A hA hp t ht h1 h2 ↦ ?_⟩⟩
  have hξK := (ZFSet.mem_inter.mp (C.onSet n O hO b hb ξ hξ A hA hp)).2
  by_cases h3 : ZFSet.pair ξ t ∈ sup (Q m)
  · exact hf ξ hξ A hA hp t ht h3 h2
  · obtain ⟨k, hk, hkg, hj⟩ := hh ξ hξ A hA hp
    obtain ⟨i, hi, h⟩ := C.adds_all m hξ hξK ht h1 h3 hk hkg
    exact ⟨i, hi, fun j hjω hjt ↦ hj j hjω (h j hjω hjt)⟩

end Chain

end TopologyByExample.Forcing.PointProduct
