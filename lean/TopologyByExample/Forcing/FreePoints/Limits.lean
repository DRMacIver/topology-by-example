/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Closure
public import TopologyByExample.Forcing.TreePoset.Iso
public import TopologyByExample.Forcing.TreePoset.Model
public import TopologyByExample.Forcing.FreePoints.Poset
import TopologyByExample.Forcing.Internal.FiniteBound
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# Limits of points of a submodel

Let `h : K₁ ≅ K₂` be an isomorphism of countable elementary submodels which fixes the poset. There
are a sequence of points in `K₁` which leaves each member of the ideal in `K₁`, and points `y₁` and
`y₂` such that the sequence converges to `y₁` at all indices in `K₁`, and its image converges to
`y₂` at all indices in `K₂`. The limits belong to no box of a member of the ideal in the respective
submodel. Given neighbourhoods of both limits we find a point of `K₁` in the first neighbourhood
such that its image is in the second one.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct

open TransitiveModel TreePoset PPointLimit ProperIteration PartitionTight

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {X τ φ A J K K₁ K₂ O W b g h k m p t x y θ ξ η : ZFSet.{u}}

/-- The point `y` belongs to no box of a member of the ideal in the submodel. -/
@[expose] def Avoids (V : Set ZFSet.{u}) [TransitiveModel V] (X τ J K y : ZFSet.{u}) : Prop :=
  y ∈ pts V X τ ∧ ∀ O ∈ J, O ∈ K → ¬ InSome V X y O

/-! ### Parameters in the submodel -/

/-- The parameters of the poset belong to the submodel. -/
structure HasPars (V : Set ZFSet.{u}) [TransitiveModel V] (X τ φ J K : ZFSet.{u}) : Prop where
  index : X ∈ K
  points : τ ∈ K
  cover : φ ∈ K
  ideal : J ∈ K
  reals : rls V ∈ K
  squares : rlsq V ∈ K
  boxes : bxs V X ∈ K

theorem pars_model (hK : Model V θ K) (hp : p ∈ conds V X τ φ J) (hpK : p ∈ K) :
    HasPars V X τ φ J K ∧ sup p ∈ K ∧ pro p ∈ K ∧ pars V X τ φ J ∈ K := by
  rw [eq_mk hp] at hpK
  obtain ⟨h1, h2⟩ := hK.unpair hpK
  obtain ⟨h3, h4⟩ := hK.unpair h1
  obtain ⟨h5, h6⟩ := hK.unpair h2
  obtain ⟨h7, h8⟩ := hK.unpair h5
  obtain ⟨h9, h10⟩ := hK.unpair h7
  obtain ⟨h11, h12⟩ := hK.unpair h8
  obtain ⟨h13, h14⟩ := hK.unpair h6
  obtain ⟨h15, h16⟩ := hK.unpair h13
  exact ⟨⟨h9, h10, h11, h12, h15, h16, h14⟩, h3, h4, h2⟩

/-- The bounded formula for the points of the product. -/
def PtF (X τ R x : ZFSet.{u}) : Prop :=
  (∀ z ∈ x, ∃ ξ ∈ X, ∃ s ∈ R, ∃ w ∈ s, z = ZFSet.pair ξ w) ∧
    ∀ ξ ∈ X, ∃ t ∈ R, ZFSet.pair ξ t ∈ τ ∧ ∀ s ∈ R, ∀ w ∈ s,
      (ZFSet.pair ξ w ∈ x → w ∈ t) ∧ (w ∈ t → ZFSet.pair ξ w ∈ x)

theorem ptF_iff (hX : X ∈ V) (hx : x ∈ V) : PtF X τ (rlsq V) x ↔ x ∈ pts V X τ := by
  have hs := sq_mem (V := V)
  have hw {w : ZFSet.{u}} : (∃ s ∈ rlsq V, w ∈ s) ↔ w ∈ sq :=
    ⟨fun ⟨s, h, h'⟩ ↦ ((mem_powersetIn hs).mp h).2 h', fun h ↦
      ⟨sq, (mem_powersetIn hs).mpr ⟨hs, fun _ h ↦ h⟩, h⟩⟩
  rw [pts, ZFSet.mem_sep, mem_powersetIn (prod_mem hX hs), and_iff_right hx]
  refine and_congr ⟨fun h z hz ↦ ?_, fun h z hz ↦ ?_⟩ (forall₂_congr fun ξ _ ↦ exists_congr fun t ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦ ⟨fun h z hz ↦ ?_, fun h s hs z hz ↦
      iff_def.mp (h z (hw.mp ⟨s, hs, hz⟩))⟩)
  · obtain ⟨ξ, hξ, s, hs, w, hws, rfl⟩ := h z hz
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hw.mp ⟨s, hs, hws⟩⟩
  · obtain ⟨ξ, hξ, w, hws, rfl⟩ := ZFSet.mem_prod.mp (h hz)
    obtain ⟨s, hs, hws⟩ := hw.mpr hws
    exact ⟨ξ, hξ, s, hs, w, hws, rfl⟩
  · obtain ⟨s, hs, hzs⟩ := hw.mpr hz
    exact iff_def.mpr (h s hs z hzs)

theorem HasPars.bdef_ptF (h : HasPars V X τ φ J K) {t : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : BTerm K t) : BDef K fun ρ ↦ PtF X τ (rlsq V) (t ρ) := by
  have hne : ∃ x, x ∈ K := ⟨X, h.index⟩
  have h1 := h.index
  have h2 := h.points
  have h3 := h.squares
  have ht' := ht.shift.shift.shift.shift
  unfold PtF
  bdef hne [ht, ht']

/-- **Two variables.** If some set of the large set has a bounded property together with all other
members of the large set, then the submodel contains such a set. -/
theorem exists_mem_model_all (hK : Model V θ K) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : BDef K fun ρ ↦ R (ρ 0) (ρ 1)) (hW : W ∈ heredCardLtIn V θ)
    (h : ∀ z ∈ heredCardLtIn V θ, R z W) : ∃ W ∈ K, ∀ z ∈ heredCardLtIn V θ, R z W := by
  obtain ⟨R', ν, hd, hν, e⟩ := hR
  have ht := heredCardLtIn_isTransitive hK.mem hK.regular.1
  obtain ⟨φ, -, hφ⟩ := hd.reindex fun n ↦ if n % 2 = 0 then (if n = 2 then 1 else 0) else n / 2 + 2
  have key {z W : ZFSet.{u}} (hz : z ∈ heredCardLtIn V θ) (hW : W ∈ heredCardLtIn V θ) :
      Realize {z | z ∈ heredCardLtIn V θ} φ (envCons z (envCons W ν)) ↔ R z W := by
    refine (hφ _ (fun _ _ hu hv ↦ ht _ hu hv) _ fun i ↦ ?_).trans
      (Iff.trans (Iff.of_eq (congrArg R' ?_)) (e (envCons z (envCons W fun _ ↦ z))).symm)
    · rcases i with _ | _ | i
      exacts [hz, hW, hK.elem.2.2.1 (hν i)]
    · funext n
      simp only [Function.comp_apply, interleave]
      split_ifs with h1 h2
      · subst h2
        rfl
      · obtain ⟨m, rfl⟩ : ∃ m, n = 2 * m := ⟨n / 2, by omega⟩
        rcases m with _ | _ | m
        · rfl
        · exact (h2 rfl).elim
        · rw [show 2 * (m + 1 + 1) / 2 = m + 2 by omega]
          rfl
      · rfl
  obtain ⟨W', hW', h'⟩ := elemSubmodel_witness hK.elem.2.2 (φ := .all φ) hν
    ⟨W, hW, (realize_all _ _ _).mpr fun z hz ↦ (key hz hW).mpr (h z hz)⟩
  exact ⟨W', hW', fun z hz ↦ (key hz (hK.elem.2.2.1 hW')).mp ((realize_all _ _ _).mp h' z hz)⟩

theorem HasPars.bdef_onSet (h : HasPars V X τ φ J K) {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : BTerm K t) (hs : BTerm K s) : BDef K fun ρ ↦ OnSet V X (t ρ) (s ρ) := by
  have hne : ∃ x, x ∈ K := ⟨X, h.index⟩
  have h1 := h.index
  have h2 := h.reals
  have ht' := ht.shift.shift
  have hs' := hs.shift.shift
  unfold OnSet
  bdef hne [ht', hs']

theorem HasPars.bdef_inBox (h : HasPars V X τ φ J K) (hω : ZFSet.omega ∈ K)
    {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : BTerm K t) (hs : BTerm K s) :
    BDef K fun ρ ↦ InBox V X (t ρ) (s ρ) := by
  have hne : ∃ x, x ∈ K := ⟨X, h.index⟩
  have h1 := h.index
  have h2 := h.reals
  have ht' := ht.shift.shift.shift.shift
  have hs' := hs.shift.shift
  unfold InBox NearAt
  bdef hne [ht', hs']

theorem HasPars.bdef_inSome (h : HasPars V X τ φ J K) (hω : ZFSet.omega ∈ K)
    {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : BTerm K t) (hs : BTerm K s) :
    BDef K fun ρ ↦ InSome V X (t ρ) (s ρ) :=
  .bex hs (h.bdef_inBox hω ht.shift (.var ⟨X, h.index⟩ 0))

/-- The indices of a family of boxes in the submodel belong to the submodel. -/
theorem HasPars.onSet (h : HasPars V X τ φ J K) (hK : Model V θ K) (hO : O ∈ fms V X)
    (hOK : O ∈ K) (hb : b ∈ O) : OnSet V X b (X ∩ K) := by
  have hne : ∃ x, x ∈ K := ⟨X, h.index⟩
  have h1 := h.index
  have h2 := h.reals
  have hXV := hK.trans h1
  obtain ⟨-, -, u, hu, -, huc, hOu⟩ := (mem_fms hXV).mp hO
  have hs := sep_mem_model hK h1 (R := fun ξ ↦ ∃ b ∈ O, ∃ A ∈ rls V, ZFSet.pair ξ A ∈ b)
    (by bdef hne)
  have hsub := hK.countable_subset hs (isCountableIn_of_subset (hK.trans hs) hu (fun ξ hξ ↦ by
    obtain ⟨hξ, b, hb, A, hA, hp⟩ := ZFSet.mem_sep.mp hξ
    exact hOu b hb ξ hξ A hA hp) huc)
  exact fun ξ hξ A hA hp ↦ ZFSet.mem_inter.mpr ⟨hξ, hsub (ZFSet.mem_sep.mpr
    ⟨hξ, b, hb, A, hA, hp⟩)⟩

/-- The indices in the submodel. -/
theorem idx_mem (hX : X ∈ V) (hK : IsCountableElemSubmodel V K (heredCardLtIn V θ)) :
    X ∩ K ∈ V ∧ X ∩ K ⊆ X ∧ IsCountableIn V (X ∩ K) := by
  have h := inter_mem hX hK.1
  exact ⟨h, fun _ h ↦ (ZFSet.mem_inter.mp h).1, isCountableIn_of_subset h hK.1
    (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hK.2.1⟩

/-- Subsets of the square of `ω` are hereditarily countable. -/
theorem rlsq_hered (ht : t ∈ rlsq V) : t ∈ heredCardLtIn V (aleph1In V) := by
  obtain ⟨htV, hs⟩ := (mem_powersetIn sq_mem).mp ht
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have hc := isCardinalIn_aleph1In (M := V)
  have hω := ordinal_mem_heredCardLtIn h1 hc (omega_mem_aleph1In (M := V))
  exact subset_mem_heredCardLtIn_of_mem h1 hc htV
    (prod_mem_heredCardLtIn h1 isRegularCardinalIn_aleph1In omega_mem_aleph1In hω hω) hs

/-- Sets of natural numbers are hereditarily countable. -/
theorem rls_hered (ht : t ∈ rls V) : t ∈ heredCardLtIn V (aleph1In V) := by
  obtain ⟨htV, hs⟩ := (mem_powersetIn omega_mem).mp ht
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have hc := isCardinalIn_aleph1In (M := V)
  exact subset_mem_heredCardLtIn_of_mem h1 hc htV
    (ordinal_mem_heredCardLtIn h1 hc (omega_mem_aleph1In (M := V))) hs

/-! ### Isomorphisms -/

/-- An isomorphism of submodels which fixes the parameters. -/
structure Fixes (V : Set ZFSet.{u}) [TransitiveModel V] (X τ φ J θ K₁ K₂ h : ZFSet.{u}) : Prop
    where
  iso : IsoPair V θ K₁ K₂ h
  left : HasPars V X τ φ J K₁
  right : HasPars V X τ φ J K₂
  index : apply h X = X
  points : apply h τ = τ
  cover : apply h φ = φ
  ideal : apply h J = J
  reals : apply h (rls V) = rls V
  squares : apply h (rlsq V) = rlsq V

/-- An isomorphism which fixes the set of conditions fixes the parameters. -/
theorem fixes_of_conds (H : IsoPair V θ K₁ K₂ h) (hP : conds V X τ φ J ∈ K₁)
    (hh : apply h (conds V X τ φ J) = conds V X τ φ J) (hp : p ∈ conds V X τ φ J)
    (hpK : p ∈ K₁) : Fixes V X τ φ J θ K₁ K₂ h ∧
      apply h p = cond V X τ φ J (apply h (sup p)) (apply h (pro p)) ∧
      apply h p ∈ conds V X τ φ J := by
  have hK := H.model₁
  obtain ⟨h1, h2, h3, h4⟩ := pars_model hK hp hpK
  have hq := hh ▸ (H.mem_iff hpK hP).mp hp
  have hqK := H.image hpK
  obtain ⟨h5, h6, h7, h8⟩ := pars_model H.model₂ hq hqK
  have he : apply h p = ZFSet.pair (ZFSet.pair (apply h (sup p)) (apply h (pro p)))
      (apply h (pars V X τ φ J)) := by
    conv_lhs => rw [eq_mk hp, cond]
    rw [H.map_pair (hK.pair h2 h3) h4, H.map_pair h2 h3]
  have hpars : apply h (pars V X τ φ J) = pars V X τ φ J :=
    (ZFSet.pair_inj.mp (he.symm.trans (eq_mk hq))).2
  have hx := hpars
  unfold pars at hx
  have a1 := hK.pair h1.index h1.points
  have a2 := hK.pair h1.cover h1.ideal
  have a3 := hK.pair h1.reals h1.squares
  rw [H.map_pair (hK.pair a1 a2) (hK.pair a3 h1.boxes), H.map_pair a1 a2, H.map_pair a3 h1.boxes,
    H.map_pair h1.index h1.points, H.map_pair h1.cover h1.ideal,
    H.map_pair h1.reals h1.squares] at hx
  simp only [ZFSet.pair_inj] at hx
  obtain ⟨⟨⟨e1, e2⟩, e3, e4⟩, ⟨e5, e6⟩, -⟩ := hx
  exact ⟨⟨H, h1, h5, e1, e2, e3, e4, e5, e6⟩, by rw [he, hpars, cond], hq⟩

namespace Fixes

variable (F : Fixes V X τ φ J θ K₁ K₂ h)

include F

theorem omega₁ : ZFSet.omega ∈ K₁ := F.iso.model₁.omega_mem F.left.index
theorem omega₂ : ZFSet.omega ∈ K₂ := F.iso.model₂.omega_mem F.right.index

/-- Natural numbers are fixed. -/
theorem nat (hm : m ∈ ZFSet.omega) : m ∈ K₁ ∧ m ∈ K₂ ∧ apply h m = m := by
  have h1 := F.iso.model₁.countable_subset F.omega₁ isCountableIn_omega hm
  have h2 := F.iso.model₂.countable_subset F.omega₂ isCountableIn_omega hm
  exact ⟨h1, h2, F.iso.fix h1 (ordinal_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In
    (omega_subset_aleph1In hm))⟩

theorem map_mem {B : ZFSet.{u}} (hB : B ∈ K₁) (he : apply h B = B) (hx : x ∈ K₁) :
    x ∈ B ↔ apply h x ∈ B := by
  have := F.iso.mem_iff hx hB
  rwa [he] at this

/-- The rows of points are mapped to the rows of their images. -/
theorem map_row (hx : x ∈ K₁) (hξ : ξ ∈ K₁) (hm : m ∈ ZFSet.omega) (hk : k ∈ ZFSet.omega) :
    ZFSet.pair ξ (ZFSet.pair m k) ∈ x ↔ ZFSet.pair (apply h ξ) (ZFSet.pair m k) ∈ apply h x := by
  obtain ⟨h1, -, h2⟩ := F.nat hm
  obtain ⟨h3, -, h4⟩ := F.nat hk
  have hK := F.iso.model₁
  rw [F.iso.mem_iff (hK.pair hξ (hK.pair h1 h3)) hx, F.iso.map_pair hξ (hK.pair h1 h3),
    F.iso.map_pair h1 h3, h2, h4]

/-- Points are mapped to points. -/
theorem map_pts (hxK : x ∈ K₁) (hx : x ∈ pts V X τ) : apply h x ∈ pts V X τ := by
  have hR : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ PtF (ρ 1) (ρ 2) (ρ 3) (ρ 0) := by
    unfold PtF
    exact (PureDelta0.ball 0 (.bex 2 (.bex 5 (.bex 0 (PureDelta0.isPair 2 0 3))))).and
      (.ball 1 (.bex 4 ((PureDelta0.pair_mem 1 0 4).and (.ball 5 (.ball 0
        (((PureDelta0.pair_mem 3 0 4).imp (PureDelta0.mem 0 2)).and
          ((PureDelta0.mem 0 2).imp (PureDelta0.pair_mem 3 0 4))))))))
  have hX := F.iso.model₁.trans F.left.index
  have h1 := (F.iso.transfer hR (ρ := fun | 0 => x | 1 => X | 2 => τ | _ => rlsq V) fun i ↦ by
    rcases i with _ | _ | _ | i
    exacts [hxK, F.left.index, F.left.points, F.left.squares]).mp
      ((ptF_iff hX (F.iso.model₁.trans hxK)).mpr hx)
  change PtF (apply h X) (apply h τ) (apply h (rlsq V)) (apply h x) at h1
  rw [F.index, F.points, F.squares] at h1
  exact (ptF_iff hX (F.iso.model₂.trans (F.iso.image hxK))).mp h1

/-- The isomorphism preserves the relation between points and families of boxes. -/
theorem map_inSome (hx : x ∈ K₁) (hO : O ∈ K₁) :
    InSome V X x O ↔ InSome V X (apply h x) (apply h O) := by
  have hR : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∃ b ∈ ρ 1, ∀ ξ ∈ ρ 2, ∀ A ∈ ρ 3,
      ZFSet.pair ξ A ∈ b → ∃ m ∈ ρ 4, ∀ j ∈ ρ 4, ZFSet.pair ξ (ZFSet.pair m j) ∈ ρ 0 → j ∈ A :=
    .bex 1 (.ball 3 (.ball 5 ((PureDelta0.pair_mem 1 0 2).imp (.bex 7 (.ball 8
      (PureDelta0.imp (P := fun ρ ↦ ZFSet.pair (ρ 3) (ZFSet.pair (ρ 1) (ρ 0)) ∈ ρ 5)
        ((PureDelta0.bex 5 (PureDelta0.bex 0 (PureDelta0.bex 0
          ((PureDelta0.isPair 4 3 0).and (PureDelta0.isPair 6 0 2))))).of_iff fun ρ ↦ ?_)
        (PureDelta0.mem 0 2)))))))
  · have := F.iso.transfer_list hR [x, O, X, rls V, ZFSet.omega]
      (by simp [hx, hO, F.left.index, F.left.reals, F.omega₁]) hx
    simp only [List.map_cons, List.map_nil, F.index, F.reals, F.iso.omega_eq F.omega₁] at this
    exact this
  · constructor
    · rintro ⟨z, hz, u, -, q, -, h1, h2⟩
      change q = ZFSet.pair (ρ 1) (ρ 0) at h1
      change z = ZFSet.pair (ρ 3) q at h2
      rwa [← h1, ← h2]
    · intro h
      refine ⟨_, h, {ρ 3, ZFSet.pair (ρ 1) (ρ 0)}, ?_, _, ?_, rfl, rfl⟩
      · change _ ∈ ZFSet.pair _ _
        simp [ZFSet.pair]
      · exact ZFSet.mem_pair.mpr (.inr rfl)

/-- **Common indices are fixed.** -/
theorem index_eq (S₀ : Fams V X τ φ) (hξ : ξ ∈ X) (h1 : ξ ∈ K₁) (h2 : ξ ∈ K₂) :
    apply h ξ = ξ := by
  have hK := F.iso.model₂
  have hξ' := (F.map_mem F.left.index F.index h1).mp hξ
  have hξ'K := F.iso.image h1
  have hne : ∃ x, x ∈ K₂ := ⟨X, F.right.index⟩
  have key {B τ' W : ZFSet.{u}} (hB : B = powersetIn V W) (hBK₁ : B ∈ K₁) (hBK : B ∈ K₂)
      (hBh : apply h B = B) (hτ : τ' ∈ K₁) (hτ₂ : τ' ∈ K₂) (hτh : apply h τ' = τ')
      (hc : ∀ t ∈ B, t ∈ heredCardLtIn V (aleph1In V)) :
      sec V W τ' (apply h ξ) = sec V W τ' ξ := by
    have hiff {t} (ht : t ∈ B) (htK : t ∈ K₂) :
        ZFSet.pair (apply h ξ) t ∈ τ' ↔ ZFSet.pair ξ t ∈ τ' := by
      have htK₁ := F.iso.mem_left htK (hc t ht)
      have := F.map_mem hτ hτh (F.iso.model₁.pair h1 htK₁)
      rw [F.iso.map_pair h1 htK₁, F.iso.fix htK₁ (hc t ht)] at this
      exact this.symm
    subst hB
    refine ZFSet.ext fun t ↦ ?_
    rw [sec, sec, ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun ht ↦ ?_
    by_contra hn
    have hs := sep_mem_model hK hBK (R := fun t ↦
      ¬ ((ZFSet.pair (apply h ξ) t ∈ τ' → ZFSet.pair ξ t ∈ τ') ∧
        (ZFSet.pair ξ t ∈ τ' → ZFSet.pair (apply h ξ) t ∈ τ'))) (by bdef hne)
    obtain ⟨s, hsK, hs⟩ := hK.pick hs ⟨t, ZFSet.mem_sep.mpr ⟨ht, fun h ↦ hn ⟨h.1, h.2⟩⟩⟩
    obtain ⟨hs, hs'⟩ := ZFSet.mem_sep.mp hs
    exact hs' ⟨(hiff hs hsK).mp, (hiff hs hsK).mpr⟩
  exact S₀.ext _ hξ' _ hξ
    (key rfl F.left.squares F.right.squares F.squares F.left.points F.right.points F.points
      fun _ ↦ rlsq_hered)
    (key rfl F.left.reals F.right.reals F.reals F.left.cover F.right.cover F.cover
      fun _ ↦ rls_hered)

end Fixes

/-! ### The limits -/

/-- The limit of a sequence which leaves a family of boxes belongs to no box of this family. -/
private theorem not_inSome_limit {σ N : ZFSet.{u}} (hK : Model V θ K) (hKc : X ∩ K ∈ V)
    (P : HasPars V X τ φ J K) (hNi : IsInfiniteSubOmega N) (hc : ConvOn σ N y (X ∩ K))
    (hO : O ∈ fms V X) (hOK : O ∈ K)
    (ht : ∃ m ∈ ZFSet.omega, ∀ l ∈ N, m ∈ l → ¬ InSome V X (apply σ l) O) : ¬ InSome V X y O := by
  rintro ⟨b, hb, hyb⟩
  have hX := hK.trans P.index
  obtain ⟨m, hm, h1⟩ := hc.inBox hNi.1 hKc hX (((mem_fms hX).mp hO).2.1 hb)
    (P.onSet hK hO hOK hb) hyb
  obtain ⟨n, hn, h2⟩ := ht
  obtain ⟨k, hk, h3⟩ := exists_omega_bound_finite (T := {m, n}) (Set.toFinite _)
    (by rintro _ (rfl | rfl) <;> assumption)
  obtain ⟨l, hl, hkl⟩ := hNi.2 k hk
  have hlt := (isOrdinal_omega.mem (hNi.1 hl)).isTransitive _ hkl
  exact h2 l hl (hlt (h3 n (.inr rfl))) ⟨b, hb, h1 l hl (hlt (h3 m (.inl rfl)))⟩

/-- **The limits.** There are points `y₁` and `y₂` as described above. -/
theorem Setting.exists_limits (S : Setting V X τ φ J) (F : Fixes V X τ φ J θ K₁ K₂ h) :
    ∃ y₁ y₂, Avoids V X τ J K₁ y₁ ∧ Avoids V X τ J K₂ y₂ ∧
      ∀ g₁ ∈ gds V (X ∩ K₁), ∀ g₂ ∈ gds V (X ∩ K₂), ∀ O ∈ J, O ∈ K₁ → ∃ x ∈ pts V X τ, x ∈ K₁ ∧
        ¬ InSome V X x O ∧ NearG X y₁ g₁ x ∧ NearG X y₂ g₂ (apply h x) := by
  have I := S.ideal
  have S₀ := S.fams
  have hX := S₀.index_mem
  have hY := S₀.pts_mem
  have hJ := I.mem
  have hω := omega_mem (M := V)
  have H := F.iso
  have hK := H.model₁
  have hKV := H.left.1
  have hne : ∃ x, x ∈ K₁ := ⟨X, F.left.index⟩
  have hsome := definable_inSome hX
  obtain ⟨hu₁, hu₁X, hu₁c⟩ := idx_mem hX H.left
  obtain ⟨hu₂, hu₂X, hu₂c⟩ := idx_mem hX H.right
  have hJK : J ∩ K₁ ∈ V := inter_mem hJ hKV
  have h0 : ∅ ∈ J ∩ K₁ := ZFSet.mem_inter.mpr ⟨I.empty_mem' S₀,
    elemSubmodel_empty_mem hK.mem hK.regular hK.omega hK.elem.2.2 hne⟩
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hJK hω h0
    (isCountableIn_of_subset hJK hKV (fun _ h ↦ (ZFSet.mem_inter.mp h).2) H.left.2.1)
  have heF := isFunction_of_isFunc hef
  -- the sequence
  obtain ⟨σ, hσ, hσf, hσv⟩ := exists_selector_of_definable (I := ZFSet.omega) (B := pts V X τ)
    (P := fun l x ↦ x ∈ K₁ ∧ ∀ k ∈ l, ∀ O ∈ J, ZFSet.pair k O ∈ e → ¬ InSome V X x O) hω hY
    (by zfdef [hsome]) fun l hl ↦ by
      have hls := isOrdinal_omega.isTransitive _ hl
      let w := ZFSet.sep (fun O ↦ O ∈ apply e '' {k | k ∈ l}) (J ∩ K₁)
      have hwf : {O | O ∈ w}.Finite := ((finite_of_mem_omega hl).image (apply e)).subset
        fun O hO ↦ (ZFSet.mem_sep.mp hO).2
      have hwK := hK.finite_mem F.left.index hwf fun O hO ↦
        (ZFSet.mem_inter.mp (ZFSet.mem_sep.mp hO).1).2
      have hwV := hK.trans hwK
      have hU := I.sUnion S₀ hwV (CccPrecaliber.isCountableIn_of_finite hwV hwf) fun O hO ↦
        (ZFSet.mem_inter.mp (ZFSet.mem_sep.mp hO).1).1
      have hUK := hK.sUnion_mem hwK
      obtain ⟨x, hx, hxU⟩ := I.exists_avoid hU
      have hxV := TransitiveModel.trans hY hx
      obtain ⟨x', hx'K, hx', hx'U⟩ := exists_mem_model hK (B := ZFSet.prod X sq)
        (model_prod_mem hK F.left.index (model_prod_mem hK F.omega₁ F.omega₁))
        (R := fun x ↦ PtF X τ (rlsq V) x ∧ ¬ InSome V X x (ZFSet.sUnion w))
        (.and (F.left.bdef_ptF (.var hne 0))
          (.not (F.left.bdef_inSome F.omega₁ (.var hne 0) (.const hUK)))) hxV
            ((S₀.mem_pts.mp hx).2.1) ⟨(ptF_iff hX hxV).mpr hx, hxU⟩
      replace hx' := (ptF_iff hX (hK.trans hx'K)).mp hx'
      refine ⟨x', hx', hx'K, fun k hk O hO hkO ⟨b, hb, h⟩ ↦ hx'U ⟨b, ZFSet.mem_sUnion.mpr
        ⟨O, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hef.1 hkO)).2, k, hk,
          apply_eq_of_mem heF hkO⟩, hb⟩, h⟩⟩
  have hσF := isFunction_of_isFunc hσf
  have hσp {l} (hl : l ∈ ZFSet.omega) : ZFSet.pair l (apply σ l) ∈ σ :=
    pair_apply_mem hσF ((dom_eq_of_isFunc hσf).symm ▸ hl)
  have hhV := H.map_mem
  have hhY {x} (hx : x ∈ pts V X τ) (hxK : x ∈ K₁) : apply h x ∈ pts V X τ := F.map_pts hxK hx
  obtain ⟨σ', hσ', hσ'f, hσ'v⟩ := exists_selector_of_definable (I := ZFSet.omega)
    (B := pts V X τ) (P := fun l x' ↦ ∃ x ∈ K₁, ZFSet.pair l x ∈ σ ∧ ZFSet.pair x x' ∈ h) hω hY
    (by zfdef) fun l hl ↦ ⟨_, hhY (apply_mem_codomain hσf hl) (hσv l hl).1, _, (hσv l hl).1,
      hσp hl, H.pair_mem (hσv l hl).1⟩
  have hσe {l} (hl : l ∈ ZFSet.omega) : apply σ' l = apply h (apply σ l) := by
    obtain ⟨x, hx, h1, h2⟩ := hσ'v l hl
    rw [apply_eq_of_mem hσF h1]
    exact (H.pair_mem_iff.mp h2).2.symm
  have hωi : IsInfiniteSubOmega ZFSet.omega.{u} :=
    ⟨fun _ h ↦ h, fun n hn ↦ ⟨_, ZFSet.omega_succ hn, ZFSet.mem_insert _ _⟩⟩
  obtain ⟨N₁, hN₁, hN₁i, -, y₁, hy₁, hc₁⟩ := S₀.exists_conv hσ hσf hω hωi hu₁ hu₁X hu₁c
  obtain ⟨N, hN, hNi, hNN, y₂, hy₂, hc₂⟩ := S₀.exists_conv hσ' hσ'f hN₁ hN₁i hu₂ hu₂X hu₂c
  replace hc₂ : ConvOn σ' N y₂ (X ∩ K₂) := hc₂
  replace hc₁ : ConvOn σ N y₁ (X ∩ K₁) := fun ξ hξ k hk ↦
    let ⟨m, hm, h⟩ := hc₁ ξ hξ k hk
    ⟨m, hm, fun l hl ↦ h l (hNN hl)⟩
  have htail {O} (hO : O ∈ J) (hOK : O ∈ K₁) :
      ∃ m ∈ ZFSet.omega, ∀ l ∈ N, m ∈ l → ¬ InSome V X (apply σ l) O := by
    obtain ⟨m, hm, hmO⟩ := hes O (ZFSet.mem_inter.mpr ⟨hO, hOK⟩)
    exact ⟨m, hm, fun l hl hml ↦ (hσv l (hNi.1 hl)).2 m hml O hO hmO⟩
  refine ⟨y₁, y₂, ⟨hy₁, fun O hO hOK ↦ not_inSome_limit hK hu₁ F.left hNi hc₁ (I.sub hO) hOK
    (htail hO hOK)⟩, ⟨hy₂, fun O hO hOK ↦ not_inSome_limit H.model₂ hu₂ F.right hNi hc₂
      (I.sub hO) hOK ?_⟩, fun g₁ hg₁ g₂ hg₂ O hO hOK ↦ ?_⟩
  · obtain ⟨O, hOK', rfl⟩ := H.preimage hOK
    obtain ⟨m, hm, h'⟩ := htail ((F.map_mem F.left.ideal F.ideal hOK').mpr hO) hOK'
    refine ⟨m, hm, fun l hl hml h1 ↦ h' l hl hml ?_⟩
    rw [hσe (hNi.1 hl)] at h1
    exact (F.map_inSome (hσv l (hNi.1 hl)).1 hOK').mpr h1
  · obtain ⟨m₁, hm₁, h1⟩ := hc₁.nearG (X := X) hNi.1 hu₁ hg₁
    obtain ⟨m₂, hm₂, h2⟩ := hc₂.nearG (X := X) hNi.1 hu₂ hg₂
    obtain ⟨m₃, hm₃, h3⟩ := htail hO hOK
    obtain ⟨k, hk, h4⟩ := exists_omega_bound_finite (T := {m₁, m₂, m₃}) (Set.toFinite _)
      (by rintro _ (rfl | rfl | rfl) <;> assumption)
    obtain ⟨l, hl, hkl⟩ := hNi.2 k hk
    have hlt := (isOrdinal_omega.mem (hNi.1 hl)).isTransitive _ hkl
    have hl' := hNi.1 hl
    exact ⟨_, apply_mem_codomain hσf hl', (hσv l hl').1, h3 l hl (hlt (h4 _ (.inr (.inr rfl)))),
      h1 l hl (hlt (h4 _ (.inl rfl))), hσe hl' ▸ h2 l hl (hlt (h4 _ (.inr (.inl rfl))))⟩

end TopologyByExample.Forcing.PointProduct
