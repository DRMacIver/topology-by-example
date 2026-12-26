/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
public import TopologyByExample.Forcing.FreePoints.Proper
import TopologyByExample.Forcing.NoNewReals.Chain
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import TopologyByExample.Forcing.TreePoset.Fusion

/-!
# The poset for point families is totally proper

Let `h : K₁ ≅ K₂` be an isomorphism of countable elementary submodels which fixes the poset, and let
`y₁` and `y₂` be the limits given by `Setting.exists_limits`. We build a decreasing sequence of
conditions `pₙ ∈ K₁` together with finite sets of rows of `y₁` and `y₂`. The points added after step
`n` are near the rows of `y₁` which were chosen before, and their images under `h` are near the
chosen rows of `y₂`. The sequence has a lower bound, which is also below the images of its members.
Hence the poset is totally proper, and it satisfies Shelah's isomorphism condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct

open TransitiveModel TreePoset PPointLimit ProperIteration PartitionTight
open FarRelationRows (fst snd fst_pair snd_pair fst_mem snd_mem definable_fst definable_snd
  defTerm_fst defTerm_snd definable_apply)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {X τ φ J K K₁ K₂ O a' g g' h k p q r t x y y₁ y₂ z θ ξ η : ZFSet.{u}}

/-! ### The fusion -/

/-- One step of the construction, for the element `z` of the submodel. -/
def Core (V : Set ZFSet.{u}) [TransitiveModel V] (X τ φ J K h y₁ y₂ z p g g' p' e e' :
    ZFSet.{u}) : Prop :=
  (CondLe V X p' p ∧ Adds V X y₁ g (sup p) (sup p') ∧
    Adds V X y₂ g' (sup (apply h p)) (sup (apply h p')) ∧ g ⊆ e ∧ g' ⊆ e') ∧
  ((z ⊆ conds V X τ φ J ∧ ∀ a ∈ conds V X τ φ J, ∃ b ∈ z, CondLe V X b a) →
    ∃ r ∈ z, r ∈ K ∧ CondLe V X p' r) ∧
  (∀ ξ ∈ X, ∀ k ∈ ZFSet.omega, z = ZFSet.pair ξ k → ZFSet.pair ξ k ∈ e ∧
    ZFSet.pair (apply h ξ) k ∈ e') ∧
  ∀ u ∈ conds V X τ φ J, ∀ O ∈ pro u, z = ZFSet.pair u O → CondLe V X p u →
    ¬ Lost V X J y₁ O (sup u) (sup p') e ∧
      ¬ Lost V X J y₂ (apply h O) (sup (apply h u)) (sup (apply h p')) e'

/-- One step of the construction, in terms of the stages. -/
def Step (V : Set ZFSet.{u}) [TransitiveModel V] (X τ φ J K G G' h y₁ y₂ z x y :
    ZFSet.{u}) : Prop :=
  ∃ p ∈ conds V X τ φ J, ∃ g ∈ G, ∃ g' ∈ G', ∃ p' ∈ conds V X τ φ J, ∃ e ∈ G, ∃ e' ∈ G',
    x = ZFSet.pair p (ZFSet.pair g g') ∧ y = ZFSet.pair p' (ZFSet.pair e e') ∧
      Core V X τ φ J K h y₁ y₂ z p g g' p' e e'

namespace Setting

variable (S : Setting V X τ φ J)

include S

private theorem definable_step {G G' : ZFSet.{u}} (hK : K ∈ V) (hG : G ∈ V) (hG' : G' ∈ V)
    (hh : h ∈ V) (hy₁ : y₁ ∈ V) (hy₂ : y₂ ∈ V) :
    Definable3 V (Step V X τ φ J K G G' h y₁ y₂) := by
  have hX := S.fams.index_mem
  have hJ := S.ideal.mem
  have hP := S.conds_mem
  have h1 := definable_condLe hX
  have h2 := definable_adds hX hy₁
  have h3 := definable_adds hX hy₂
  have h4 := definable_held hX hy₁
  have h5 := definable_held hX hy₂
  have h6 := definable_fits hX
  unfold Step Core Lost
  zfdef [h1, h2, h3, h4, h5, h6, definable_sup, definable_pro, definable_apply hh] <;>
    first
    | exact fun _ ↦ sup_mem
    | exact fun _ ↦ pro_mem
    | exact fun _ ↦ apply_mem hh

/-- What we need to know about the isomorphism and the limits. -/
structure Frame (V : Set ZFSet.{u}) [TransitiveModel V] (X τ φ J θ K₁ K₂ h y₁ y₂ : ZFSet.{u}) :
    Prop where
  fixes : Fixes V X τ φ J θ K₁ K₂ h
  map_cond : ∀ p ∈ conds V X τ φ J, p ∈ K₁ → apply h p ∈ conds V X τ φ J ∧
    sup (apply h p) = apply h (sup p) ∧ pro (apply h p) = apply h (pro p)
  map_le : ∀ p ∈ conds V X τ φ J, p ∈ K₁ → ∀ q ∈ conds V X τ φ J, q ∈ K₁ → CondLe V X q p →
    CondLe V X (apply h q) (apply h p)
  left : Avoids V X τ J K₁ y₁
  right : Avoids V X τ J K₂ y₂
  near : ∀ g₁ ∈ gds V (X ∩ K₁), ∀ g₂ ∈ gds V (X ∩ K₂), ∀ O ∈ J, O ∈ K₁ → ∃ x ∈ pts V X τ,
    x ∈ K₁ ∧ ¬ InSome V X x O ∧ NearG X y₁ g₁ x ∧ NearG X y₂ g₂ (apply h x)

private theorem exists_frame (H : IsoPair V θ K₁ K₂ h) (hP : conds V X τ φ J ∈ K₁)
    (hh : apply h (conds V X τ φ J) = conds V X τ φ J) (hL : S.poset.le ∈ K₁)
    (hhL : apply h S.poset.le = S.poset.le) (hp : p ∈ conds V X τ φ J) (hpK : p ∈ K₁) :
    ∃ y₁ y₂, Frame V X τ φ J θ K₁ K₂ h y₁ y₂ := by
  obtain ⟨F, -, -⟩ := fixes_of_conds H hP hh hp hpK
  obtain ⟨y₁, y₂, h1, h2, h3⟩ := S.exists_limits F
  refine ⟨y₁, y₂, F, fun p hp hpK ↦ ?_, fun p hp hpK q hq hqK hqp ↦ ?_, h1, h2, h3⟩
  · obtain ⟨-, he, h⟩ := fixes_of_conds H hP hh hp hpK
    exact ⟨h, by rw [he, sup_mk], by rw [he, pro_mk]⟩
  · have h1 := (H.mem_iff (H.model₁.pair hqK hpK) hL).mp (S.le_iff.mpr ⟨hq, hp, hqp⟩)
    rw [hhL, H.map_pair hqK hpK] at h1
    exact (S.le_iff.mp h1).2.2

omit S in
private theorem gds_insert {u : ZFSet.{u}} (hu : u ∈ V) (hg : g ∈ gds V u) (hξ : ξ ∈ u)
    (hk : k ∈ ZFSet.omega) : insert (ZFSet.pair ξ k) g ∈ gds V u := by
  obtain ⟨h1, h2⟩ := (mem_gds hu).mp hg
  refine (mem_gds hu).mpr ⟨fun x hx ↦ ?_, (h2.insert (ZFSet.pair ξ k)).subset fun x hx ↦
    ZFSet.mem_insert_iff.mp hx⟩
  rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
  exacts [ZFSet.pair_mem_prod.mpr ⟨hξ, hk⟩, h1 hx]

private theorem exists_step (F : Frame V X τ φ J θ K₁ K₂ h y₁ y₂) (hL : S.poset.le ∈ K₁)
    (hz : z ∈ K₁) (hp : p ∈ conds V X τ φ J) (hpK : p ∈ K₁) (hg : g ∈ gds V (X ∩ K₁))
    (hg' : g' ∈ gds V (X ∩ K₂)) : ∃ p' ∈ conds V X τ φ J, p' ∈ K₁ ∧ ∃ e ∈ gds V (X ∩ K₁),
      ∃ e' ∈ gds V (X ∩ K₂), Core V X τ φ J K₁ h y₁ y₂ z p g g' p' e e' := by
  have H := F.fixes.iso
  have hK := H.model₁
  have hX := S.fams.index_mem
  obtain ⟨hu₁, -, -⟩ := idx_mem hX H.left
  obtain ⟨hu₂, -, -⟩ := idx_mem hX H.right
  -- the dense set
  obtain ⟨q, hq, hqK, hqp, hq1, hq2, hqd⟩ : ∃ q ∈ conds V X τ φ J, q ∈ K₁ ∧ CondLe V X q p ∧
      Adds V X y₁ g (sup p) (sup q) ∧ Adds V X y₂ g' (sup (apply h p)) (sup (apply h q)) ∧
        ((z ⊆ conds V X τ φ J ∧ ∀ a ∈ conds V X τ φ J, ∃ b ∈ z, CondLe V X b a) → q ∈ z) := by
    by_cases hD : z ⊆ conds V X τ φ J ∧ ∀ a ∈ conds V X τ φ J, ∃ b ∈ z, CondLe V X b a
    · obtain ⟨q, hq, hqK, h1, h2, h3⟩ := S.exists_dense_step F.fixes hL
        (fun p hp hpK ↦ (F.map_cond p hp hpK).2.1) F.near hp hpK hg hg' hz hD.1 hD.2
      exact ⟨q, hD.1 hq, hqK, h1, h2, h3, fun _ ↦ hq⟩
    · exact ⟨p, hp, hpK,
        .refl, .refl, .refl, fun h ↦ (hD h).elim⟩
  -- the row
  obtain ⟨e₁, he₁, e₁', he₁', hge, hge', hrow⟩ : ∃ e ∈ gds V (X ∩ K₁), ∃ e' ∈ gds V (X ∩ K₂),
      g ⊆ e ∧ g' ⊆ e' ∧ ∀ ξ ∈ X, ∀ k ∈ ZFSet.omega, z = ZFSet.pair ξ k → ZFSet.pair ξ k ∈ e ∧
        ZFSet.pair (apply h ξ) k ∈ e' := by
    by_cases hr : ∃ ξ ∈ X, ∃ k ∈ ZFSet.omega, z = ZFSet.pair ξ k
    · obtain ⟨ξ, hξ, k, hk, rfl⟩ := hr
      have hξK := (hK.unpair hz).1
      refine ⟨_, gds_insert hu₁ hg (ZFSet.mem_inter.mpr ⟨hξ, hξK⟩) hk, _, gds_insert hu₂ hg'
        (ZFSet.mem_inter.mpr ⟨(F.fixes.map_mem F.fixes.left.index F.fixes.index hξK).mp hξ,
          H.image hξK⟩) hk, fun _ h ↦ ZFSet.mem_insert_of_mem _ h,
            fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun ξ' _ k' _ he ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩
    · exact ⟨g, hg, g', hg', fun _ h ↦ h, fun _ h ↦ h, fun ξ hξ k hk he ↦
        (hr ⟨ξ, hξ, k, hk, he⟩).elim⟩
  -- the promise
  by_cases hf : ∃ u ∈ conds V X τ φ J, ∃ O ∈ pro u, z = ZFSet.pair u O ∧ CondLe V X p u
  swap
  · exact ⟨q, hq, hqK, e₁, he₁, e₁', he₁', ⟨hqp, hq1, hq2, hge, hge'⟩, fun h ↦ ⟨q, hqd h, hqK,
      .refl⟩, hrow, fun u hu O hO he hpu ↦ (hf ⟨u, hu, O, hO, he, hpu⟩).elim⟩
  obtain ⟨u, hu, O, hO, rfl, hpu⟩ := hf
  obtain ⟨huK, hOK⟩ := hK.unpair hz
  have hqu := hqp.trans hpu
  obtain ⟨e, he, hee, hlost⟩ := S.exists_kept hK F.fixes.left H.left F.left hq hqK hqu hO he₁
  obtain ⟨hu', hus, hup⟩ := F.map_cond u hu huK
  have hO' : apply h O ∈ pro (apply h u) :=
    hup ▸ (H.mem_iff hOK (pars_model hK hu huK).2.2.1).mp hO
  obtain ⟨e', he', hee', hlost'⟩ := S.exists_kept H.model₂ F.fixes.right H.right F.right
    (F.map_cond q hq hqK).1 (H.image hqK) (F.map_le u hu huK q hq hqK hqu) hO' he₁'
  refine ⟨q, hq, hqK, e, he, e', he', ⟨hqp, hq1, hq2, fun _ h ↦ hee (hge h),
    fun _ h ↦ hee' (hge' h)⟩, fun h ↦ ⟨q, hqd h, hqK, .refl⟩, fun ξ hξ k hk h ↦
      ⟨hee (hrow ξ hξ k hk h).1, hee' (hrow ξ hξ k hk h).2⟩, fun u' _ O' _ h _ ↦ ?_⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  exact ⟨hlost, hlost'⟩

omit S in
private theorem definable_restr (hX : X ∈ V) (ha' : a' ∈ V) : Definable2 V
    fun w O ↦ O = restr V X (snd w) (sup (fst w)) a' := by
  have hf := definable_fits hX
  have h : Definable2 V fun w O ↦ (∀ b ∈ O, b ∈ snd w ∧ Fits V X (sup (fst w)) a' b) ∧
      ∀ b ∈ snd w, Fits V X (sup (fst w)) a' b → b ∈ O := by
    zfdef [hf, definable_sup, definable_fst, definable_snd] <;>
      first | exact fun _ ↦ sup_mem | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨h1, h2⟩ ↦ ZFSet.ext fun b ↦ ?_, fun he ↦ ?_⟩
  · exact ⟨fun h ↦ mem_restr.mpr (h1 b h), fun h ↦ h2 b (mem_restr.mp h).1 (mem_restr.mp h).2⟩
  · change ρ 1 = _ at he
    rw [he]
    exact ⟨fun b hb ↦ mem_restr.mp hb, fun b h1 h2 ↦ mem_restr.mpr ⟨h1, h2⟩⟩

/-- **Total properness together with the isomorphism condition.** Below each condition `p` of `K₁`
there is a condition which is below a member of each dense set of `K₁` and below its image. -/
theorem exists_master (H : IsoPair V θ K₁ K₂ h) (hP : conds V X τ φ J ∈ K₁)
    (hh : apply h (conds V X τ φ J) = conds V X τ φ J) (hL : S.poset.le ∈ K₁)
    (hhL : apply h S.poset.le = S.poset.le) (hp : p ∈ conds V X τ φ J) (hpK : p ∈ K₁) :
    ∃ q, S.poset.Le q p ∧ ∀ D ∈ K₁, D ⊆ conds V X τ φ J → S.poset.IsDense D →
      ∃ r ∈ D, r ∈ K₁ ∧ S.poset.Le q r ∧ S.poset.Le q (apply h r) := by
  obtain ⟨y₁, y₂, F⟩ := S.exists_frame H hP hh hL hhL hp hpK
  have S₀ := S.fams
  have hK := H.model₁
  have hK' := H.model₂
  have hKV := H.left.1
  have hKV' := H.right.1
  have hX := S₀.index_mem
  have hτ := S₀.points_mem
  have hPV := S.conds_mem
  have hω := omega_mem (M := V)
  have hprV := proms_mem hX S.ideal.mem
  obtain ⟨hu₁, -, -⟩ := idx_mem hX H.left
  obtain ⟨hu₂, -, -⟩ := idx_mem hX H.right
  have hG₁ : gds V (X ∩ K₁) ∈ V := b3FinSubsetsIn_mem (prod_mem hu₁ hω)
  have hG₂ : gds V (X ∩ K₂) ∈ V := b3FinSubsetsIn_mem (prod_mem hu₂ hω)
  have hy₁V := TransitiveModel.trans S₀.pts_mem F.left.1
  have hy₂V := TransitiveModel.trans S₀.pts_mem F.right.1
  have h0 {u} (hu : u ∈ V) : ∅ ∈ gds V u := (mem_gds hu).mpr ⟨ZFSet.empty_subset _,
    Set.finite_empty.subset fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨f, hfV, -, s, v, hran, hsA, hs0, hsR, hv⟩ := exists_run
    (prod_mem (inter_mem hPV hKV) (prod_mem hG₁ hG₂))
    (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_inter.mpr ⟨hp, hpK⟩, ZFSet.pair_mem_prod.mpr
      ⟨h0 hu₁, h0 hu₂⟩⟩) hKV H.left.2.1 hpK
    (S.definable_step hKV hG₁ hG₂ H.map_mem hy₁V hy₂V) fun z hz x hx ↦ by
      obtain ⟨p, hp, w, hw, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨g, hg, g', hg', rfl⟩ := ZFSet.mem_prod.mp hw
      obtain ⟨hp, hpK⟩ := ZFSet.mem_inter.mp hp
      obtain ⟨p', hp', hp'K, e, he, e', he', hc⟩ := S.exists_step F hL hz hp hpK hg hg'
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_inter.mpr ⟨hp', hp'K⟩, ZFSet.pair_mem_prod.mpr
        ⟨he, he'⟩⟩, p, hp, g, hg, g', hg', p', hp', e, he, e', he', rfl, rfl, hc⟩
  -- the components of the run
  have hc (n) : ∃ p g g', s n = ZFSet.pair p (ZFSet.pair g g') ∧ p ∈ conds V X τ φ J ∧
      p ∈ K₁ := by
    obtain ⟨p, hp, w, hw, he⟩ := ZFSet.mem_prod.mp (hsA n)
    obtain ⟨g, hg, g', hg', rfl⟩ := ZFSet.mem_prod.mp hw
    exact ⟨p, g, g', he, ZFSet.mem_inter.mp hp⟩
  choose P G G' hs hPc hPK using hc
  have hstep (n) : Core V X τ φ J K₁ h y₁ y₂ (v n) (P n) (G n) (G' n) (P (n + 1)) (G (n + 1))
      (G' (n + 1)) := by
    obtain ⟨p, -, g, -, g', -, p', -, e, -, e', -, h1, h2, h3⟩ := hsR n
    rw [hs] at h1 h2
    simp only [ZFSet.pair_inj] at h1 h2
    obtain ⟨rfl, rfl, rfl⟩ := h1
    obtain ⟨rfl, rfl, rfl⟩ := h2
    exact h3
  have hP0 : P 0 = p := (ZFSet.pair_inj.mp ((hs 0).symm.trans hs0)).1
  have hle {m n : ℕ} (hmn : m ≤ n) : CondLe V X (P n) (P m) := by
    induction n, hmn using Nat.le_induction with
    | base => exact .refl
    | succ n _ ih => exact (hstep n).1.1.trans ih
  have hmap (n) := F.map_cond _ (hPc n) (hPK n)
  have hmem (n) := mem_sup_map S₀ F.fixes (hPc n) (hPK n) (hmap n).2.1
  have hsup (n) := (mem_ctbl hτ).mp (mem_conds (hPc n)).1
  have hsup' (n) := (mem_ctbl hτ).mp (mem_conds (hmap n).1).1
  have hsupK (n) : sup (P n) ⊆ K₁ :=
    hK.countable_subset (pars_model hK (hPc n) (hPK n)).2.1 (hsup n).2.2
  have hsupK' (n) : sup (apply h (P n)) ⊆ K₂ :=
    hK'.countable_subset (pars_model hK' (hmap n).1 (H.image (hPK n))).2.1 (hsup' n).2.2
  have hproK (n) : pro (P n) ⊆ K₁ := hK.countable_subset (pars_model hK (hPc n) (hPK n)).2.2.1
    ((mem_ctbl hprV).mp (mem_conds (hPc n)).2.1).2.2
  have hproK' (n) : pro (apply h (P n)) ⊆ K₂ :=
    hK'.countable_subset (pars_model hK' (hmap n).1 (H.image (hPK n))).2.2.1
      ((mem_ctbl hprV).mp (mem_conds (hmap n).1).2.1).2.2
  -- the points of the lower bound
  have hhV := H.map_mem
  have hfr := ran_mem hfV
  let a' := ZFSet.sep (fun w ↦ ∃ x ∈ ran f, w ∈ sup (fst x) ∨ w ∈ sup (apply h (fst x))) τ
  have ha'V : a' ∈ V := sep_mem_of_definable (by
    zfdef [definable_sup, definable_fst, definable_apply hhV] <;>
      first | exact fun _ ↦ sup_mem | exact fun _ ↦ fst_mem | exact fun _ ↦ apply_mem hhV) hτ
  have ha' {w} : w ∈ a' ↔ ∃ n, w ∈ sup (P n) ∨ w ∈ sup (apply h (P n)) := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, x, hx, h⟩
      obtain ⟨n, rfl⟩ := (hran x).mp hx
      rw [hs, fst_pair] at h
      exact ⟨n, h⟩
    · rintro ⟨n, h⟩
      refine ⟨h.elim ((hsup n).2.1 ·) ((hsup' n).2.1 ·), s n, (hran _).mpr ⟨n, rfl⟩, ?_⟩
      rwa [hs, fst_pair]
  have hUV : K₁ ∪ K₂ ∈ V := union_mem hKV hKV'
  have hUc := isCountableIn_union hKV hKV' H.left.2.1 H.right.2.1
  have ha'K : a' ⊆ K₁ ∪ K₂ := fun w hw ↦ by
    obtain ⟨n, h | h⟩ := ha'.mp hw
    exacts [ZFSet.mem_union.mpr (.inl (hsupK n h)), ZFSet.mem_union.mpr (.inr (hsupK' n h))]
  have hcov₁ (ξ) (hξ : ξ ∈ K₁) (t) (ht : ZFSet.pair ξ t ∈ a') :
      ∃ n, ZFSet.pair ξ t ∈ sup (P n) := by
    obtain ⟨n, h | h⟩ := ha'.mp ht
    · exact ⟨n, h⟩
    obtain ⟨η, hη, hηX, rfl, hηt⟩ := (hmem n).2 ξ t h
    have hξX := (F.fixes.map_mem F.fixes.left.index F.fixes.index hη).mp hηX
    have he := F.fixes.index_eq S₀ hξX hξ (H.image hη)
    exact ⟨n, (H.inj hξ hη he).symm ▸ hηt⟩
  have hcov₂ (ξ) (hξ : ξ ∈ K₂) (t) (ht : ZFSet.pair ξ t ∈ a') :
      ∃ n, ZFSet.pair ξ t ∈ sup (apply h (P n)) := by
    obtain ⟨n, h | h⟩ := ha'.mp ht
    · have hξX := (ZFSet.pair_mem_prod.mp (S₀.points_sub ((hsup n).2.1 h))).1
      have he := F.fixes.index_eq S₀ hξX (hK.unpair (hsupK n h)).1 hξ
      exact ⟨n, he ▸ (hmem n).1 ξ t h⟩
    · exact ⟨n, h⟩
  have hfm (q) (hq : q ∈ conds V X τ φ J) (O) (hO : O ∈ pro q) : O ∈ fms V X :=
    (mem_proms.mp (((mem_ctbl hprV).mp (mem_conds hq).2.1).2.1 hO)).1
  have hkeep (n) (O) (hO : O ∈ pro (P n)) : ∃ m ≥ n,
      ¬ Lost V X J y₁ O (sup (P n)) (sup (P m)) (G m) ∧
        ¬ Lost V X J y₂ (apply h O) (sup (apply h (P n))) (sup (apply h (P m))) (G' m) := by
    obtain ⟨m, hnm, hvm⟩ := hv _ (hK.pair (hPK n) (hproK n hO)) n
    exact ⟨m + 1, by omega, (hstep m).2.2.2 _ (hPc n) O hO hvm (hle hnm.le)⟩
  have C₁ : Chain V X τ φ J K₁ y₁ a' P G := by
    refine ⟨hPc, fun n ↦ (hstep n).1.1, fun n ↦ (hstep n).1.2.1, fun n ↦ (hstep n).1.2.2.2.1,
      fun ξ hξ hξK k hk ↦ ?_, fun n O hO ↦ ?_, fun n w hw ↦ ha'.mpr ⟨n, .inl hw⟩, hcov₁,
        fun n O hO b hb ↦ F.fixes.left.onSet hK (hfm _ (hPc n) O hO) (hproK n hO) hb⟩
    · obtain ⟨n, -, hn⟩ := hv _ (hK.pair hξK (F.fixes.nat hk).1) 0
      exact ⟨n + 1, ((hstep n).2.2.1 ξ hξ k hk hn).1⟩
    · obtain ⟨m, hm, h, -⟩ := hkeep n O hO
      exact ⟨m, hm, h⟩
  have C₂ : Chain V X τ φ J K₂ y₂ a' (fun n ↦ apply h (P n)) G' := by
    refine ⟨fun n ↦ (hmap n).1, fun n ↦ F.map_le _ (hPc n) (hPK n) _ (hPc _) (hPK _) (hstep n).1.1,
      fun n ↦ (hstep n).1.2.2.1, fun n ↦ (hstep n).1.2.2.2.2, fun ξ hξ hξK k hk ↦ ?_,
        fun n O hO ↦ ?_, fun n w hw ↦ ha'.mpr ⟨n, .inr hw⟩, hcov₂, fun n O hO b hb ↦
          F.fixes.right.onSet hK' (hfm _ (hmap n).1 O hO) (hproK' n hO) hb⟩
    · obtain ⟨η, hη, rfl⟩ := H.preimage hξK
      obtain ⟨n, -, hn⟩ := hv _ (hK.pair hη (F.fixes.nat hk).1) 0
      exact ⟨n + 1, ((hstep n).2.2.1 η ((F.fixes.map_mem F.fixes.left.index F.fixes.index
        hη).mpr hξ) k hk hn).2⟩
    · rw [(hmap n).2.2, H.mem_image (pars_model hK (hPc n) (hPK n)).2.2.1
        ((mem_ctbl hprV).mp (mem_conds (hPc n)).2.1).2.2] at hO
      obtain ⟨O, hO, rfl⟩ := hO
      obtain ⟨m, hm, -, h⟩ := hkeep n O hO
      exact ⟨m, hm, h⟩
  have hsmall : Small V X τ φ a' := fun ξ hξ ↦ by
    have hsub : a' ⊆ τ := ZFSet.sep_subset
    by_cases h1 : ξ ∈ K₁
    · exact C₁.small S₀ F.left.1 hsub hξ h1
    by_cases h2 : ξ ∈ K₂
    · exact C₂.small S₀ F.right.1 hsub hξ h2
    obtain ⟨c, hc, h3, h4, h5⟩ := small_empty (V := V) (τ := τ) (φ := φ) ξ hξ
    refine ⟨c, hc, h3, h4, fun s hs ↦ (h5 s hs).imp_right fun ⟨m, hm, _⟩ ↦
      ⟨m, hm, fun t _ ht ↦ ?_⟩⟩
    obtain ⟨n, h | h⟩ := ha'.mp ht
    exacts [(h1 (hK.unpair (hsupK n h)).1).elim, (h2 (hK'.unpair (hsupK' n h)).1).elim]
  -- the promises of the lower bound
  have hAV := prod_mem hUV hUV
  have hAc := isCountableIn_prod hUV hUV hUc hUc
  let Φ := ZFSet.sep (fun O ↦ ∃ w ∈ ZFSet.prod (K₁ ∪ K₂) (K₁ ∪ K₂),
    O = restr V X (snd w) (sup (fst w)) a') (proms V X J)
  have hres := definable_restr hX ha'V
  have hΦV : Φ ∈ V := sep_mem_of_definable (by zfdef [hres]) hprV
  have hΦc : IsCountableIn V Φ := by
    obtain ⟨Z, hZ, hZc, hZm⟩ := NoNewReals.exists_countable_image hres hAV hAc fun t ht ↦
      ⟨_, ⟨restr_mem hX (snd_mem (TransitiveModel.trans hAV ht)) (sup_mem (fst_mem
        (TransitiveModel.trans hAV ht))) ha'V, rfl⟩, fun y hy ↦ hy.2⟩
    exact isCountableIn_of_subset hΦV hZ (fun g hg ↦ (hZm g).mpr ⟨TransitiveModel.trans hΦV hg,
      (ZFSet.mem_sep.mp hg).2⟩) hZc
  have hkey {q O} (hq : q ∈ conds V X τ φ J) (hqU : q ∈ K₁ ∪ K₂) (hO : O ∈ pro q)
      (hOU : O ∈ K₁ ∪ K₂) (hJ : restr V X O (sup q) a' ∉ J) : restr V X O (sup q) a' ∈ Φ := by
    have hOf := hfm q hq O hO
    refine ZFSet.mem_sep.mpr ⟨mem_proms.mpr ⟨fms_subset hX hOf (restr_mem hX
      (TransitiveModel.trans (fms_mem hX) hOf) (sup_mem (TransitiveModel.trans hPV hq)) ha'V)
        restr_subset, hJ⟩, ZFSet.pair q O, ZFSet.pair_mem_prod.mpr ⟨hqU, hOU⟩, ?_⟩
    rw [snd_pair, fst_pair]
  -- the lower bound
  have hq : cond V X τ φ J a' Φ ∈ conds V X τ φ J := mk_mem.mpr ⟨(mem_ctbl hτ).mpr ⟨ha'V,
    ZFSet.sep_subset, isCountableIn_of_subset ha'V hUV ha'K hUc⟩, (mem_ctbl hprV).mpr ⟨hΦV,
      ZFSet.sep_subset, hΦc⟩, hsmall⟩
  have hqP (n) : CondLe V X (cond V X τ φ J a' Φ) (P n) ∧
      CondLe V X (cond V X τ φ J a' Φ) (apply h (P n)) := by
    refine ⟨⟨?_, fun O hO ↦ ?_⟩, ?_, fun O hO ↦ ?_⟩ <;> simp only [sup_mk, pro_mk]
    · exact C₁.sub n
    · exact hkey (hPc n) (ZFSet.mem_union.mpr (.inl (hPK n))) hO
        (ZFSet.mem_union.mpr (.inl (hproK n hO))) (C₁.promise hO)
    · exact C₂.sub n
    · exact hkey (hmap n).1 (ZFSet.mem_union.mpr (.inr (H.image (hPK n)))) hO
        (ZFSet.mem_union.mpr (.inr (hproK' n hO))) (C₂.promise (n := n) hO)
  refine ⟨_, S.le_iff.mpr ⟨hq, hp, hP0 ▸ (hqP 0).1⟩, fun D hD hDs hd ↦ ?_⟩
  obtain ⟨n, -, hn⟩ := hv D hD 0
  obtain ⟨r, hr, hrK, hle'⟩ := (hstep n).2.1 (hn ▸ ⟨hDs, fun a ha ↦ by
    obtain ⟨b, hb, h⟩ := hd a ha
    exact ⟨b, hb, (S.le_iff.mp h).2.2⟩⟩)
  rw [hn] at hr
  have hrc := hDs hr
  exact ⟨r, hr, hrK, S.le_iff.mpr ⟨hq, hrc, (hqP (n + 1)).1.trans hle'⟩, S.le_iff.mpr ⟨hq,
    (F.map_cond r hrc hrK).1, (hqP (n + 1)).2.trans (F.map_le r hrc hrK _ (hPc _) (hPK _) hle')⟩⟩

/-- **The poset is totally proper.** -/
theorem totallyProper : RowHitting.TotallyProper V S.poset := by
  intro θ hθ hr hl _ N hN hP hL p hp hpN
  obtain ⟨i, I, hI⟩ := IsoPair.refl hθ hr hl hN
  obtain ⟨q, hq, h⟩ := S.exists_master I hP (hI _ hP) hL (hI _ hL) hp hpN
  exact ⟨q, hq, fun D hD hDs hd ↦
    let ⟨r, h1, h2, h3, _⟩ := h D hD hDs hd
    ⟨r, h1, h2, h3⟩⟩

/-- **The poset satisfies the isomorphism condition.** -/
theorem isPicIn : IsPicIn V S.poset := by
  intro θ K₁ K₂ h H _ hP hL hhP hhL p hp hpK
  obtain ⟨q, hq, hD⟩ := S.exists_master H hP hhP hL hhL hp hpK
  let F : Set ZFSet.{u} := {r | S.poset.Le q r ∧ S.poset.Le q (apply h r)}
  have hF (D) (hDK : D ∈ K₁) (hs : D ⊆ S.poset.P) (hd : S.poset.IsDense D) :
      ∃ p ∈ F, p ∈ D ∧ p ∈ K₁ :=
    let ⟨r, h1, h2, h3, h4⟩ := hD D hDK hs hd
    ⟨r, ⟨h3, h4⟩, h1, h2⟩
  exact ⟨q, hq, generic_of_filter hq.mem_left hF fun _ h ↦ h.1,
    moves_of_filter H hP hL hhL hF (fun _ h ↦ h.1) fun _ h ↦ h.2⟩

end Setting

end TopologyByExample.Forcing.PointProduct
