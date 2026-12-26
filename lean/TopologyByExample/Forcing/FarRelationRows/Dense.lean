/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreePoset.Model
public import TopologyByExample.Forcing.FarRelationRows.Poset
import TopologyByExample.Forcing.Examples.OCADefs
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.TreePoset.Params

/-!
# Meeting dense sets

Let `p` be a condition and `D` a dense set. Assuming `CH`, there are a countable subset `T` of `D`
below `p` and a countable ordinal `β` with the following property: if some ultrafilter containing
the set with number `β` of the sequence is inside `W`, then `W` belongs to all new ultrafilters of
some member of `T`. Otherwise, choosing a counterexample `W` for each of `ω₁` countable subsets
of `D`, we obtain a promise which no member of `D` below `p` can keep.

For a countable elementary submodel this gives, for each good set `O`, a member of `D` below `p`
in the submodel, all of whose new ultrafilters contain `O`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel TreePoset PPointLimit PartitionTight

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k B : ZFSet.{u}}
variable {D K O T W Z δ θ α β ζ η ξ f g p q : ZFSet.{u}}

namespace Setting

variable (S : Setting V R k B)

include S

/-- Promises can be added to a condition. -/
theorem insert_promise (hp : p ∈ conds V R k B) (hf : f ∈ proms V R k B) :
    cond V R k B (sup p) (ht p) (insert f (pro p)) ∈ conds V R k B ∧
      CondLe k B (cond V R k B (sup p) (ht p) (insert f (pro p))) p := by
  obtain ⟨h1, h2, h3, h4⟩ := mem_conds hp
  obtain ⟨h5, h6, h7⟩ := (mem_ctbl S.proms_mem).mp h3
  have hfV := trans S.proms_mem hf
  refine ⟨mk_mem.mpr ⟨h1, h2, (mem_ctbl S.proms_mem).mpr ⟨insert_mem hfV h5, fun g hg ↦ ?_,
    isCountableIn_insert hfV h5 h7⟩, h4⟩, ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hg with rfl | hg
    exacts [hf, h6 hg]
  · refine ⟨by rw [sup_mk], by rw [ht_mk], fun ξ hξ hn ↦ ?_,
      fun g hg ↦ ?_⟩
    · rw [sup_mk] at hξ
      exact (hn hξ).elim
    · rw [sup_mk, pro_mk, restr_self]
      exact ZFSet.mem_insert_of_mem _ hg

/-- **Dense sets.** Below a condition a dense set has a countable subset whose members add
ultrafilters containing any given set around the late ultrafilters. -/
theorem exists_countable_catch (hCH : CHIn V) (hp : p ∈ conds V R k B) (hDV : D ∈ V)
    (hDs : D ⊆ conds V R k B) (hd : ∀ q ∈ conds V R k B, ∃ r ∈ D, CondLe k B r q) :
    ∃ T ∈ V, T ⊆ D ∧ IsCountableIn V T ∧ ∃ β ∈ aleph1In V, ∀ ξ ∈ aleph1In V,
      In k ξ (apply B β) → ∀ W ∈ reals V, Inside V R k ξ W →
        ∃ q ∈ T, CondLe k B q p ∧ ∀ η ∈ sup q, η ∉ sup p → In k η W := by
  by_contra! hno
  have h1 := aleph1In_mem (M := V)
  have hP := reals_mem (V := V)
  have hk := S.filt_mem
  have hB := S.seq_mem
  have hpV := trans S.conds_mem hp
  have hsV := sup_mem hpV
  have hin := S.definable_inside
  have hle := S.definable_condLe
  have hSV := supps_mem (V := V)
  have hE : cntSubsetsIn V (aleph1In V) = supps V := ZFSet.ext fun a ↦ by
    rw [mem_cntSubsetsIn h1, mem_ctbl h1]
  obtain ⟨e, he, hes⟩ := hasSurjectionIn_of_hasInjectionIn hSV h1
    ((mem_ctbl h1).mpr ⟨empty_mem V, ZFSet.empty_subset _, empty_countable⟩)
    (hE ▸ oca_ch_cntSubsets_aleph1_inj hCH)
  have heF := isFunction_of_isFunc hes.1
  -- one condition for each possible set of new ultrafilters
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable h1 hDV
    (P := fun ζ q ↦ CondLe k B q p ∧ ∀ Z ∈ supps V, ZFSet.pair ζ Z ∈ e →
      (∃ r ∈ D, CondLe k B r p ∧ ∀ η ∈ aleph1In V, η ∈ Z ↔ η ∈ sup r ∧ η ∉ sup p) →
        ∀ η ∈ aleph1In V, η ∈ Z ↔ η ∈ sup q ∧ η ∉ sup p)
    (by zfdef [hle, definable_sup] <;> exact fun _ ↦ sup_mem) fun ζ hζ ↦ by
      by_cases h : ∃ r ∈ D, CondLe k B r p ∧ ∀ η ∈ aleph1In V,
          η ∈ apply e ζ ↔ η ∈ sup r ∧ η ∉ sup p
      · obtain ⟨r, hr, hrp, h⟩ := h
        exact ⟨r, hr, hrp, fun Z _ hZ _ ↦ apply_eq_of_mem heF hZ ▸ h⟩
      · obtain ⟨r, hr, hrp⟩ := hd p hp
        exact ⟨r, hr, hrp, fun Z _ hZ h' ↦ (h (apply_eq_of_mem heF hZ ▸ h')).elim⟩
  have hFF := isFunction_of_isFunc hFf
  have hFm {ζ} (hζ : ζ ∈ aleph1In V) : ZFSet.pair ζ (apply F ζ) ∈ F :=
    pair_apply_mem hFF ((dom_eq_of_isFunc hFf).symm ▸ hζ)
  -- the counterexamples
  obtain ⟨G, hG, hGf, hGs⟩ := exists_selector_of_definable h1 hP
    (P := fun γ W ↦ (∃ ξ ∈ aleph1In V, ZFSet.pair ξ (apply B γ) ∈ k ∧ Inside V R k ξ W) ∧
      ∀ ζ ∈ γ, ∀ q ∈ D, ZFSet.pair ζ q ∈ F → ∃ η ∈ sup q, η ∉ sup p ∧ ZFSet.pair η W ∉ k)
    (by
      zfdef [hin, definable_sup, definable_apply hB] <;>
        first | exact fun _ ↦ sup_mem | exact fun _ ↦ apply_mem hB) fun γ hγ ↦ by
      have hγV := trans h1 hγ
      let T := ZFSet.sep (fun q ↦ ∃ ζ ∈ γ, ZFSet.pair ζ q ∈ F) D
      have hT : T ∈ V := sep_mem_of_definable (by zfdef) hDV
      have hγs := isOrdinal_aleph1In.isTransitive _ hγ
      have hTc : IsCountableIn V T := by
        rcases ZFSet.eq_empty_or_nonempty T with h | ⟨q, hq⟩
        · exact h ▸ empty_countable
        refine isCountableIn_of_hasSurjectionIn hT hγV ⟨restrict F γ, restrict_mem hF hγV,
          ⟨fun z hz ↦ ?_, fun ζ hζ ↦ ?_⟩, fun q hq ↦ ?_⟩ (isCountableIn_of_mem_aleph1In hγ)
        · obtain ⟨hz, ζ, hζ, q, rfl⟩ := mem_restrict.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hζ, ZFSet.mem_sep.mpr
            ⟨(ZFSet.pair_mem_prod.mp (hFf.1 hz)).2, ζ, hζ, hz⟩⟩
        · exact ⟨_, pair_mem_restrict.mpr ⟨hFm (hγs hζ), hζ⟩, fun y hy ↦
            (apply_eq_of_mem hFF (pair_mem_restrict.mp hy).1).symm⟩
        · obtain ⟨-, ζ, hζ, h⟩ := ZFSet.mem_sep.mp hq
          exact ⟨ζ, hζ, pair_mem_restrict.mpr ⟨h, hζ⟩⟩
      obtain ⟨ξ, hξ, hξB, W, hW, hi, h⟩ := hno T hT ZFSet.sep_subset hTc γ hγ
      refine ⟨W, hW, ⟨ξ, hξ, hξB, hi⟩, fun ζ hζ q hq hζq ↦ ?_⟩
      refine h q (ZFSet.mem_sep.mpr ⟨hq, ζ, hζ, hζq⟩) ?_
      exact apply_eq_of_mem hFF hζq ▸ (hFs ζ (hγs hζ)).1
  have hGF := isFunction_of_isFunc hGf
  have hGp : G ∈ proms V R k B := by
    refine mem_proms.mpr ⟨hG, hGf.1, fun α hα W _ h ↦ ?_, fun γ hγ ↦ ?_⟩
    · obtain ⟨ξ, hξ, h1, h2⟩ := (hGs α hα).1
      exact ⟨ξ, hξ, h1, apply_eq_of_mem hGF h ▸ h2⟩
    · obtain ⟨α, hα, hγα⟩ : ∃ α ∈ aleph1In V, γ ∈ α :=
        ⟨insert γ γ, isLimitOrdinal_aleph1In.2.2 γ hγ, ZFSet.mem_insert _ _⟩
      exact ⟨α, hα, apply G α, apply_mem_codomain hGf hα,
        pair_apply_mem hGF ((dom_eq_of_isFunc hGf).symm ▸ hα), trivial, hγα⟩
  -- a member of the dense set which keeps the promise
  obtain ⟨hp', hle'⟩ := S.insert_promise hp hGp
  obtain ⟨q, hq, hqp⟩ := hd _ hp'
  have hqp' := S.condLe_trans hp hp' hqp hle'
  have hqc := mem_conds (hDs hq)
  have hsq := (mem_ctbl h1).mp hqc.1
  have hkeep := hqp.2.2.2 G (by rw [pro_mk]; exact ZFSet.mem_insert _ _)
  rw [sup_mk] at hkeep
  have hZ : sup q \ sup p ∈ supps V := by
    have h := sdiff_mem hsq.1 hsV
    have hs : sup q \ sup p ⊆ sup q := fun _ h ↦ (ZFSet.mem_sdiff.mp h).1
    exact (mem_ctbl h1).mpr ⟨h, fun _ h ↦ hsq.2.1 (hs h),
      isCountableIn_of_subset h hsq.1 hs hsq.2.2⟩
  obtain ⟨ζ, hζ, hζe⟩ := hes.2 _ hZ
  obtain ⟨-, -, -, hoft⟩ := mem_proms.mp (((mem_ctbl S.proms_mem).mp hqc.2.2.1).2.1 hkeep)
  obtain ⟨α, hα, W, hW, h, -, hζα⟩ := hoft ζ hζ
  obtain ⟨hαW, h⟩ := pair_mem_restr.mp h
  have hr := (hFs ζ hζ).2 _ hZ hζe ⟨q, hq, hqp', fun η _ ↦ ZFSet.mem_sdiff⟩
  have hFD := apply_mem_codomain hFf hζ
  obtain ⟨η, hη, hηp, hηW⟩ := (hGs α hα).2 ζ hζα _ hFD (hFm hζ)
  rw [apply_eq_of_mem hGF hαW] at hηW
  have hη1 := ((mem_ctbl h1).mp (mem_conds (hDs hFD)).1).2.1 hη
  obtain ⟨h3, h4⟩ := ZFSet.mem_sdiff.mp ((hr η hη1).mpr ⟨hη, hηp⟩)
  exact hηW (h η h3 h4)

/-! ### Elementary submodels -/

omit S in
/-- The parameters belong to each elementary submodel containing a condition. -/
theorem pars_mem_model (hK : Model V θ K) (hp : p ∈ conds V R k B) (hpK : p ∈ K) :
    (R ∈ K ∧ k ∈ K ∧ B ∈ K ∧ reals V ∈ K) ∧ pars V R k B ∈ K ∧ sup p ∈ K ∧ ht p ∈ K ∧
      pro p ∈ K := by
  rw [eq_mk hp] at hpK
  obtain ⟨h1, h2⟩ := hK.unpair hpK
  obtain ⟨h3, h4⟩ := hK.unpair h2
  obtain ⟨h5, h6⟩ := hK.unpair h3
  obtain ⟨h7, h8⟩ := hK.unpair h4
  obtain ⟨h9, h10⟩ := hK.unpair h1
  obtain ⟨h11, h12⟩ := hK.unpair h10
  exact ⟨⟨h5, h6, h7, h8⟩, h2, h9, h11, h12⟩

/-- The pairs `(q, η)` such that `q` belongs to `D` and `η` is an ultrafilter of `q`. -/
private def points (V : Set ZFSet.{u}) [TransitiveModel V] (D : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ q η, z = ZFSet.pair q η ∧ ∃ a b, q = ZFSet.pair a b ∧
    ∃ s t, a = ZFSet.pair s t ∧ η ∈ s) (ZFSet.prod D (aleph1In V))

omit S in
private theorem mem_points : ZFSet.pair q η ∈ points V D ↔ q ∈ D ∧ η ∈ aleph1In V ∧ η ∈ sup q := by
  rw [points, ZFSet.mem_sep, ZFSet.pair_mem_prod, and_assoc]
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  constructor
  · rintro ⟨_, _, h, _, _, rfl, _, _, rfl, hη⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    simpa [sup] using hη
  · intro h
    obtain ⟨s, t, he, hη⟩ := mem_fst.mp h
    have hs : ({s, t} : ZFSet.{u}) ∈ fst q := by
      rw [he]
      exact ZFSet.mem_pair.mpr (.inr rfl)
    obtain ⟨a, b, rfl, -⟩ := mem_fst.mp hs
    rw [fst_pair] at he
    exact ⟨_, _, rfl, a, b, rfl, s, t, he, hη⟩

omit S in
private theorem points_mem_model (hK : Model V θ K) (hD : D ∈ K) : points V D ∈ K :=
  hK.sep (model_prod_mem hK hD (hK.aleph1 hD)) (R := fun ρ ↦ ∃ q η, ρ 0 = ZFSet.pair q η ∧
      ∃ a b, q = ZFSet.pair a b ∧ ∃ s t, a = ZFSet.pair s t ∧ η ∈ s)
    (.bex_pair 0 (.bex_pair 1 (.bex_pair 1 (PureDelta0.mem 4 1)))) [] (by simp) fun _ _ ↦ Iff.rfl

omit S in
theorem inside_iff (hW : W ∈ reals V) : Inside V R k ξ W ↔ ∃ F ∈ reals V, ZFSet.pair ξ F ∈ k ∧
    ∃ C ∈ reals V, (∀ n ∈ ZFSet.omega.{u}, (n ∈ C → n ∉ W) ∧ (n ∉ W → n ∈ C)) ∧
      ZFSet.pair C F ∈ R := by
  constructor
  · rintro ⟨F, hF, hFk, h⟩
    exact ⟨F, hF, hFk, co W, co_mem hW, fun n hn ↦ ⟨fun h ↦ (mem_co.mp h).2,
      fun h ↦ mem_co.mpr ⟨hn, h⟩⟩, h⟩
  · rintro ⟨F, hF, hFk, C, hC, h, h'⟩
    obtain rfl : C = co W := ZFSet.ext fun n ↦ ⟨fun hn ↦ mem_co.mpr ⟨sub_omega hC hn,
      (h n (sub_omega hC hn)).1 hn⟩, fun hn ↦ (h n (mem_co.mp hn).1).2 (mem_co.mp hn).2⟩
    exact ⟨F, hF, hFk, h'⟩

theorem in_apply_iff (hβ : β ∈ aleph1In V) : In k ξ (apply B β) ↔
    ∃ b ∈ reals V, ZFSet.pair β b ∈ B ∧ ZFSet.pair ξ b ∈ k := by
  have hF := isFunction_of_isFunc S.seq_func
  constructor
  · exact fun h ↦ ⟨_, S.seq_reals hβ, pair_apply_mem hF
      ((dom_eq_of_isFunc S.seq_func).symm ▸ hβ), h⟩
  · rintro ⟨b, -, h, h'⟩
    rwa [← apply_eq_of_mem hF h] at h'

/-- The bound of a promise of the submodel can be found in the submodel. -/
theorem exists_bound_model (hC : Close V R k B) (hK : Model V θ K) (hp : p ∈ conds V R k B)
    (hpK : p ∈ K) (hf : f ∈ proms V R k B) (hfK : f ∈ K) :
    ∃ β ∈ Model.height V K, ∀ ξ ∈ aleph1In V, In k ξ (apply B β) →
      Often V (Inside V R k ξ) f := by
  obtain ⟨⟨hR, hk, hB, hP⟩, -⟩ := pars_mem_model hK hp hpK
  have h1 := hK.aleph1 hpK
  have hω := hK.omega_mem hpK
  have hne : ∃ x, x ∈ K := ⟨p, hpK⟩
  obtain ⟨hfV, -, hfp⟩ := mem_proms.mp hf
  obtain ⟨β, hβ, h⟩ := S.exists_bound hC hfV hfp
  have hm := sep_mem_model hK h1 (R := fun β ↦ ∀ ξ ∈ aleph1In V,
    (∃ b ∈ reals V, ZFSet.pair β b ∈ B ∧ ZFSet.pair ξ b ∈ k) → ∀ γ ∈ aleph1In V,
      ∃ α ∈ aleph1In V, ∃ W ∈ reals V, ZFSet.pair α W ∈ f ∧ (∃ F ∈ reals V, ZFSet.pair ξ F ∈ k ∧
        ∃ C ∈ reals V, (∀ n ∈ ZFSet.omega.{u}, (n ∈ C → n ∉ W) ∧ (n ∉ W → n ∈ C)) ∧
          ZFSet.pair C F ∈ R) ∧ γ ∈ α) (by bdef hne)
  have hiff {β} (hβ : β ∈ aleph1In V) : (∀ ξ ∈ aleph1In V, In k ξ (apply B β) →
      Often V (Inside V R k ξ) f) ↔ _ := forall₂_congr fun ξ hξ ↦ imp_congr (S.in_apply_iff hβ)
    (forall₂_congr fun γ _ ↦ exists_congr fun α ↦ and_congr_right fun _ ↦ exists_congr fun W ↦
      and_congr_right fun hW ↦ and_congr_right fun _ ↦
        and_congr_left fun _ ↦ inside_iff hW)
  obtain ⟨β', hβ'K, hβ'⟩ := hK.pick hm ⟨β, ZFSet.mem_sep.mpr ⟨hβ, (hiff hβ).mp h⟩⟩
  obtain ⟨hβ', h'⟩ := ZFSet.mem_sep.mp hβ'
  exact ⟨β', ZFSet.mem_inter.mpr ⟨hβ'K, hβ'⟩, (hiff hβ').mpr h'⟩

/-- **Dense sets of a submodel.** For a good set `O` there is an extension in the dense set and in
the submodel all of whose new ultrafilters contain `O`. -/
theorem exists_dense_step (hCH : CHIn V) (hK : Model V θ K) (hL : S.poset.le ∈ K)
    (hp : p ∈ conds V R k B) (hpK : p ∈ K) (hDK : D ∈ K) (hDs : D ⊆ conds V R k B)
    (hd : ∀ q ∈ conds V R k B, ∃ r ∈ D, CondLe k B r q) (h0 : ∅ ∈ Model.height V K)
    (hO : O ∈ reals V) (hOg : Good V R B (Model.height V K) O) :
    ∃ q ∈ D, q ∈ K ∧ CondLe k B q p ∧ ∀ η ∈ sup q, η ∉ sup p → In k η O := by
  obtain ⟨⟨hR, hk, hB, hP⟩, hpa, hs, -, -⟩ := pars_mem_model hK hp hpK
  have h1 := hK.aleph1 hpK
  have hω := hK.omega_mem hpK
  have hne : ∃ x, x ∈ K := ⟨p, hpK⟩
  obtain ⟨T, hT, hTD, ⟨j, hj, hjf, hji⟩, β, hβ, h⟩ :=
    S.exists_countable_catch hCH hp (hK.trans hDK) hDs hd
  have hE := points_mem_model hK hDK
  have hsup {q η} (hq : q ∈ D) : ZFSet.pair q η ∈ points V D ↔ η ∈ sup q := by
    rw [mem_points, and_iff_right hq, and_iff_right_of_imp]
    exact fun h ↦ ((mem_ctbl aleph1In_mem).mp (mem_conds (hDs hq)).1).2.1 h
  set E := points V D
  let R₁ (β g : ZFSet.{u}) : Prop := ∀ ξ ∈ aleph1In V,
    (∃ b ∈ reals V, ZFSet.pair β b ∈ B ∧ ZFSet.pair ξ b ∈ k) → ∀ W ∈ reals V,
      (∃ F ∈ reals V, ZFSet.pair ξ F ∈ k ∧ ∃ C ∈ reals V,
        (∀ n ∈ ZFSet.omega.{u}, (n ∈ C → n ∉ W) ∧ (n ∉ W → n ∈ C)) ∧ ZFSet.pair C F ∈ R) →
      ∃ n ∈ ZFSet.omega.{u}, ∃ q ∈ D, ZFSet.pair n q ∈ g ∧ ZFSet.pair q p ∈ S.poset.le ∧
        ∀ η ∈ aleph1In V, η ∉ sup p → ZFSet.pair q η ∈ E → ZFSet.pair η W ∈ k
  let R₂ (g : ZFSet.{u}) : Prop := (∀ n ∈ ZFSet.omega.{u}, ∀ q ∈ D, ∀ q' ∈ D,
    ZFSet.pair n q ∈ g → ZFSet.pair n q' ∈ g → q = q') ∧ ∃ β ∈ aleph1In V, R₁ β g
  let g₀ := ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ q ∈ T, z = ZFSet.pair n q ∧
    ZFSet.pair q n ∈ j) (ZFSet.prod ZFSet.omega D)
  have hDV := hK.trans hDK
  have hg₀ : g₀ ∈ V := by
    have hω' : ZFSet.omega.{u} ∈ V := omega_mem
    exact sep_mem_of_definable (by zfdef) (prod_mem hω' hDV)
  have hgm {n q} : ZFSet.pair n q ∈ g₀ ↔ q ∈ T ∧ ZFSet.pair q n ∈ j := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨-, n', -, q', hq, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hq, h⟩
    · rintro ⟨hq, h⟩
      have hn := (ZFSet.pair_mem_prod.mp (hjf.1 h)).2
      exact ⟨⟨hn, hTD hq⟩, n, hn, q, hq, rfl, h⟩
  have hprod := model_prod_mem hK hω hDK
  obtain ⟨g, hgK, hgu, hgβ⟩ := exists_mem_model hK hprod (R := R₂)
    (by unfold R₂ R₁; bdef hne) hg₀ ZFSet.sep_subset ⟨fun n hn q _ q' _ h h' ↦ by
      obtain ⟨h1, h2⟩ := hgm.mp h
      obtain ⟨h3, h4⟩ := hgm.mp h'
      exact hji q h1 q' h3 n hn h2 h4, β, hβ, fun ξ hξ hb W hW hi ↦ by
      obtain ⟨q, hqT, hqp, hη⟩ := h ξ hξ ((S.in_apply_iff hβ).mpr hb) W hW
        ((inside_iff hW).mpr hi)
      obtain ⟨n, hn, -⟩ := hjf.2 q hqT
      exact ⟨n, (ZFSet.pair_mem_prod.mp (hjf.1 hn)).2, q, hTD hqT, hgm.mpr ⟨hqT, hn⟩,
        S.le_iff.mpr ⟨hDs (hTD hqT), hp, hqp⟩, fun η _ hηp hηq ↦
          hη η ((hsup (hTD hqT)).mp hηq) hηp⟩⟩
  obtain ⟨β', hβ'K, hβ'⟩ := hK.pick (sep_mem_model hK h1 (R := fun β ↦ R₁ β g)
    (by unfold R₁; bdef hne)) (let ⟨β, hβ, h⟩ := hgβ; ⟨β, ZFSet.mem_sep.mpr ⟨hβ, h⟩⟩)
  obtain ⟨hβ', h'⟩ := ZFSet.mem_sep.mp hβ'
  obtain ⟨K₀, hK₀, hOK, hm⟩ := hOg
  obtain ⟨ξ, hξ, hξK, hξB⟩ := S.exists_point hK.height_mem h0 hK₀ hm
  obtain ⟨n, hn, q, hqD, hnq, hqp, hη⟩ := h' ξ hξ
    ((S.in_apply_iff hβ').mp (hξB β' (ZFSet.mem_inter.mpr ⟨hβ'K, hβ'⟩))) O hO
    ((inside_iff hO).mp ⟨K₀, hK₀, hξK, hOK⟩)
  have hnK := hK.countable_subset hω isCountableIn_omega hn
  obtain ⟨q', hq'K, hq'⟩ := hK.pick (sep_mem_model hK hDK (R := fun q ↦ ZFSet.pair n q ∈ g)
    (by bdef hne)) ⟨q, ZFSet.mem_sep.mpr ⟨hqD, hnq⟩⟩
  obtain ⟨hq'D, hnq'⟩ := ZFSet.mem_sep.mp hq'
  obtain rfl := hgu n hn q hqD q' hq'D hnq hnq'
  exact ⟨q, hqD, hq'K, (S.le_iff.mp hqp).2.2, fun η hηq hηp ↦ hη η
    (((mem_ctbl aleph1In_mem).mp (mem_conds (hDs hqD)).1).2.1 hηq) hηp ((hsup hqD).mpr hηq)⟩

end Setting

end TopologyByExample.Forcing.FarRelationRows
