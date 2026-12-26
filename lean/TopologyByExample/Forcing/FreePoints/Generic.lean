/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreePoints.Fusion
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer029
import TopologyByExample.Forcing.NoNewReals.Chain
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.RandomGuess.TotallyProper

/-!
# Uncountable free sets in the extension by the poset for point families

Let `H` be a generic filter for the poset, and for an index `ξ` let `A` be the set of all points
which some condition of `H` has at `ξ`. The poset adds no countable sequences. Each countable subset
of `A` belongs to one condition, so it is small. Each countable part of the cover leaves out a
member of `A`. By recursion of length `ω₁` we choose points `t_v` in `A` and countable parts `c_v`
of the cover, increasing in `v`, such that `c_v` shows that the set of the points `t_w`, for
`w < v`, is small, and `t_v` is near no member of `c_v`. These points are an uncountable free set.

* `Setting.exists_point`: a condition has an extension with a point which is near no member of a
  given countable part of the cover.
* `Setting.exists_free`: the uncountable free set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PointProduct

open TransitiveModel TreePoset RowHitting
open FarRelationRows (fst snd fst_pair snd_pair fst_mem snd_mem definable_fst definable_snd
  definable_apply)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {X τ φ A J O T F C a b c m n p q s t ξ : ZFSet.{u}}

omit [TransitiveModel V] in
/-- Rows with larger numbers are smaller. -/
theorem near_row_mono (hT : IsPointFamilyIn V T F) (ht : t ∈ T) (hm : m ∈ ZFSet.omega)
    (hn : n = m ∨ n ∈ m) (h : NearIn s fun j ↦ ZFSet.pair m j ∈ t) :
    NearIn s fun j ↦ ZFSet.pair n j ∈ t := by
  rcases hn with rfl | hn
  · exact h
  · obtain ⟨k, hk, h⟩ := h
    exact ⟨k, hk, fun j hj hjs ↦ hT.antitone t ht m hm n hn j hj (h j hj hjs)⟩

omit [TransitiveModel V] in
/-- Of two rows one is contained in the other, and no row is empty. -/
theorem not_near_of_disjoint (hT : IsPointFamilyIn V T F) (hs : s ∈ T) {P : ZFSet.{u} → Prop}
    (h : NearIn s P) (h' : NearIn s fun j ↦ ¬ P j) : False := by
  obtain ⟨m, hm, h⟩ := h
  obtain ⟨n, hn, h'⟩ := h'
  obtain ⟨k, hk, hmk, hnk⟩ := Fams.max_omega hm hn
  obtain ⟨j, hj, hjs⟩ := hT.row_nonempty s hs k hk
  have hrow {i} (hik : i = k ∨ i ∈ k) : ZFSet.pair i j ∈ s := by
    rcases hik with rfl | hik
    exacts [hjs, hT.antitone s hs k hk i hik j hj hjs]
  exact h' j hj (hrow hnk) (h j hj (hrow hmk))

/-- One more point does not change that the points are small. -/
theorem Small.insert (S₀ : Fams V X τ φ) (h : Small V X τ φ a) (hξ : ξ ∈ X)
    (ht : t ∈ sec V sq τ ξ) : Small V X τ φ (insert (ZFSet.pair ξ t) a) := by
  intro η hη
  obtain ⟨c, hc, hcc, hcφ, hcs⟩ := h η hη
  by_cases he : η = ξ
  swap
  · refine ⟨c, hc, hcc, hcφ, fun s hs ↦ (hcs s hs).imp_right fun ⟨m, hm, h⟩ ↦
      ⟨m, hm, fun t' ht' hta ↦ h t' ht' ?_⟩⟩
    exact (ZFSet.mem_insert_iff.mp hta).resolve_left fun h ↦ he (ZFSet.pair_inj.mp h).1
  subst he
  have T := S₀.family η hη
  obtain ⟨n, hn, A, hA, hsep⟩ := T.separated t ht
  obtain ⟨hAr, hAφ⟩ := ZFSet.mem_sep.mp hA
  have hAV := TransitiveModel.trans rls_mem hAr
  obtain ⟨hcV, hcr⟩ := (mem_powersetIn rls_mem).mp hc
  refine ⟨_, (mem_powersetIn rls_mem).mpr ⟨insert_mem hAV hcV, fun B hB ↦ ?_⟩,
    isCountableIn_insert hAV hcV hcc, fun B hB ↦ ?_, fun s hs ↦ ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hB with rfl | hB
    exacts [hAr, hcr hB]
  · rcases ZFSet.mem_insert_iff.mp hB with rfl | hB
    exacts [hAφ, hcφ B hB]
  rcases hsep s hs with h | ⟨m₁, hm₁, h1⟩
  · exact .inl ⟨A, ZFSet.mem_insert _ _, h⟩
  rcases hcs s hs with ⟨B, hB, h⟩ | ⟨m₂, hm₂, h2⟩
  · exact .inl ⟨B, ZFSet.mem_insert_of_mem _ hB, h⟩
  obtain ⟨m, hm, hmm₁, hmm₂⟩ := Fams.max_omega hm₁ hm₂
  refine .inr ⟨m, hm, fun t' ht' hta hnear ↦ ?_⟩
  rcases ZFSet.mem_insert_iff.mp hta with he | hta
  · obtain rfl := (ZFSet.pair_inj.mp he).2
    refine not_near_of_disjoint T ht (P := fun j ↦ ZFSet.pair n j ∈ t') ⟨n, hn, fun _ _ h ↦ h⟩ ?_
    obtain ⟨i, hi, h⟩ := near_row_mono T hs hm hmm₁ hnear
    exact ⟨i, hi, fun j hj hjt ↦ h1 j hj (h j hj hjt)⟩
  · exact h2 t' ht' hta (near_row_mono T hs hm hmm₂ hnear)

namespace Setting

section Extend

variable (S : Setting V X τ φ J)

include S

/-- **New points.** Each condition has an extension with a point at the index `ξ` which is near no
member of a given countable part of the cover. -/
theorem exists_point (hp : p ∈ conds V X τ φ J) (hξ : ξ ∈ X) (hcV : c ∈ V)
    (hcs : c ⊆ sec V ZFSet.omega φ ξ) (hcc : IsCountableIn V c) :
    ∃ q ∈ conds V X τ φ J, CondLe V X q p ∧ ∃ t ∈ sec V sq τ ξ, ZFSet.pair ξ t ∈ sup q ∧
      ∀ A ∈ c, ¬ NearIn t (· ∈ A) := by
  have S₀ := S.fams
  have I := S.ideal
  have hX := S₀.index_mem
  have hJ := I.mem
  have hτ := S₀.points_mem
  have hY := S₀.pts_mem
  have hPV := proms_mem hX hJ
  have hξV := TransitiveModel.trans hX hξ
  obtain ⟨h1, h2, h3⟩ := mem_conds hp
  obtain ⟨haV, has, hac⟩ := (mem_ctbl hτ).mp h1
  obtain ⟨hΦV, hΦs, hΦc⟩ := (mem_ctbl hPV).mp h2
  -- a point which is not bad for the promises
  have hone : Definable2 V fun y x : ZFSet.{u} ↦ y = {x} := by
    have h : Definable2 V fun y x : ZFSet.{u} ↦ x ∈ y ∧ ∀ z ∈ y, z = x := by zfdef
    refine h.of_iff fun ρ _ ↦ ⟨fun ⟨h1, h2⟩ ↦ ZFSet.ext fun z ↦ 
      Iff.trans ⟨h2 z, fun h ↦ h ▸ h1⟩ ZFSet.mem_singleton.symm, fun h ↦ ?_⟩
    change ρ 0 = _ at h
    rw [h]
    exact ⟨ZFSet.mem_singleton.mpr rfl, fun z hz ↦ ZFSet.mem_singleton.mp hz⟩
  have hsome := definable_inSome hX
  have hbad := definable_bad hX hJ
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (P := fun O W ↦
    ∀ z ∈ pts V X τ, Bad V X J O z → InSome V X z W) hΦV hJ (by zfdef [hsome, hbad])
      fun O hO ↦ I.exists_covers_bad S₀ (mem_proms.mp (hΦs hO)).1 (mem_proms.mp (hΦs hO)).2
  obtain ⟨Z, hZ, hZc, hZm⟩ := NoNewReals.exists_countable_image (P := fun O W ↦ W = apply f O)
    (by zfdef [definable_apply hf]) hΦV hΦc fun O hO ↦
      ⟨_, ⟨apply_mem hf (TransitiveModel.trans hΦV hO), rfl⟩, fun _ h ↦ h.2⟩
  obtain ⟨Z', hZ', hZc', hZm'⟩ := NoNewReals.exists_countable_image
    (P := fun A W ↦ ∃ x ∈ V, x = ZFSet.pair ξ A ∧ ∃ b ∈ V, b = {x} ∧ W = {b})
    (by zfdef [hone]) hcV hcc fun A hA ↦ by
      have hx := pair_mem hξV (TransitiveModel.trans hcV hA)
      have h := singleton_mem hx
      refine ⟨{{ZFSet.pair ξ A}}, ⟨singleton_mem h, _, hx, rfl, _, h, rfl, rfl⟩, ?_⟩
      rintro _ ⟨-, _, -, rfl, _, -, rfl, rfl⟩
      rfl
  obtain ⟨z, hz, hzn⟩ := I.exists_avoid (I.sUnion S₀ (union_mem hZ hZ')
    (isCountableIn_union hZ hZ' hZc hZc') fun W hW ↦ by
      rcases ZFSet.mem_union.mp hW with hW | hW
      · obtain ⟨-, O, hO, rfl⟩ := (hZm W).mp hW
        exact apply_mem_codomain hff hO
      · obtain ⟨-, A, hA, _, -, rfl, _, -, rfl, rfl⟩ := (hZm' W).mp hW
        obtain ⟨hAr, hAφ⟩ := ZFSet.mem_sep.mp (hcs hA)
        exact I.cover ξ hξ A hAr hAφ)
  have hzO (O) (hO : O ∈ pro p) : ¬ Bad V X J O z := fun h ↦ by
    obtain ⟨b, hb, h⟩ := hfs O hO z hz h
    exact hzn ⟨b, ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_union.mpr (.inl ((hZm _).mpr
      ⟨apply_mem hf (TransitiveModel.trans hΦV hO), O, hO, rfl⟩)), hb⟩, h⟩
  obtain ⟨t, ht, hzt⟩ := S₀.exists_pick hz hξ
  obtain ⟨htr, htτ⟩ := ZFSet.mem_sep.mp ht
  have htA (A) (hA : A ∈ c) : ¬ NearIn t (· ∈ A) := fun h ↦ by
    have hAr := (ZFSet.mem_sep.mp (hcs hA)).1
    obtain ⟨b, hb, h⟩ := (inSome_single hξ hAr).mpr (hzt.near_iff.mpr h)
    have hx := pair_mem hξV (TransitiveModel.trans hcV hA)
    have hm := singleton_mem hx
    exact hzn ⟨b, ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_union.mpr (.inr ((hZm' _).mpr
      ⟨singleton_mem hm, A, hA, _, hx, rfl, _, hm, rfl, rfl⟩)), hb⟩, h⟩
  -- the extension
  have hptV := TransitiveModel.trans hτ htτ
  let a' := insert (ZFSet.pair ξ t) (sup p)
  have ha'V : a' ∈ V := insert_mem hptV haV
  have hfit := definable_fits hX
  have hR : Definable2 V fun O O' ↦ O' = restr V X O (sup p) a' := by
    have h : Definable2 V fun O O' ↦ (∀ b ∈ O', b ∈ O ∧ Fits V X (sup p) a' b) ∧
        ∀ b ∈ O, Fits V X (sup p) a' b → b ∈ O' := by zfdef [hfit]
    refine h.of_iff fun ρ _ ↦ ⟨fun ⟨h1, h2⟩ ↦ ZFSet.ext fun b ↦ ?_, fun he ↦ ?_⟩
    · exact ⟨fun h ↦ mem_restr.mpr (h1 b h), fun h ↦ h2 b (mem_restr.mp h).1 (mem_restr.mp h).2⟩
    · change ρ 1 = _ at he
      rw [he]
      exact ⟨fun b hb ↦ mem_restr.mp hb, fun b h1 h2 ↦ mem_restr.mpr ⟨h1, h2⟩⟩
  have hresV {O} (hO : O ∈ pro p) : restr V X O (sup p) a' ∈ V :=
    restr_mem hX (TransitiveModel.trans hΦV hO) haV ha'V
  obtain ⟨Φ, hΦ', hΦc', hΦm⟩ := NoNewReals.exists_countable_image hR hΦV hΦc fun O hO ↦
    ⟨_, ⟨hresV hO, rfl⟩, fun _ h ↦ h.2⟩
  refine ⟨cond V X τ φ J a' Φ, mk_mem.mpr ⟨(mem_ctbl hτ).mpr ⟨ha'V, fun w hw ↦ ?_,
    isCountableIn_insert hptV haV hac⟩, (mem_ctbl hPV).mpr ⟨hΦ', fun O' hO' ↦ ?_, hΦc'⟩,
      h3.insert S₀ hξ ht⟩, ⟨?_, fun O hO ↦ ?_⟩, t, ht, ?_, htA⟩
  · rcases ZFSet.mem_insert_iff.mp hw with rfl | hw
    exacts [htτ, has hw]
  · obtain ⟨-, O, hO, rfl⟩ := (hΦm O').mp hO'
    refine mem_proms.mpr ⟨fms_subset hX (mem_proms.mp (hΦs hO)).1 (hresV hO) restr_subset,
      fun hr ↦ hzO O hO ⟨_, hr, fun b hb hzb ↦ mem_restr.mpr ⟨hb, fun η hη B hB hp t' _ h h' ↦ ?_⟩⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((ZFSet.mem_insert_iff.mp h).resolve_right h')
    exact hzt.near_iff.mp (hzb _ hη B hB hp)
  · rw [sup_mk]
    exact fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  · rw [sup_mk, pro_mk]
    exact (hΦm _).mpr ⟨hresV hO, O, hO, rfl⟩
  · rw [sup_mk]
    exact ZFSet.mem_insert _ _

end Extend

variable {N : CTM.{u}} (S : Setting N.carrier X τ φ J) {H : Set ZFSet.{u}}
  (hH : IsGeneric S.poset H)

include hH

/-- Countable subsets of a set in the ground model belong to the ground model. -/
private theorem countable_down {Y Z : ZFSet.{u}} (hY : Y ∈ (N.extend _ hH).carrier)
    (hZ : Z ∈ N.carrier) (hYZ : Y ⊆ Z) (hc : IsCountableIn (N.extend _ hH).carrier Y) :
    Y = ∅ ∨ ∃ e ∈ N.carrier, ZFSet.IsFunc ZFSet.omega Y e ∧ ∀ y ∈ Y, ∃ i ∈ ZFSet.omega,
      ZFSet.pair i y ∈ e := by
  rcases ZFSet.eq_empty_or_nonempty Y with h | ⟨y, hy⟩
  · exact .inl h
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hY omega_mem hy hc
  refine .inr ⟨e, (RandomGuess.hasMasters_of_totallyProper S.totallyProper).sequence_mem hH hZ he
    ⟨fun z hz ↦ ?_, hef.2⟩, hef, hes⟩
  obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hef.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨hi, hYZ hy⟩

private theorem countable_mem {Y Z : ZFSet.{u}} (hY : Y ∈ (N.extend _ hH).carrier)
    (hZ : Z ∈ N.carrier) (hYZ : Y ⊆ Z) (hc : IsCountableIn (N.extend _ hH).carrier Y) :
    Y ∈ N.carrier ∧ IsCountableIn N.carrier Y := by
  rcases S.countable_down hH hY hZ hYZ hc with rfl | ⟨e, he, hef, hes⟩
  · exact ⟨empty_mem _, isCountableIn_empty⟩
  have hr : ran e = Y := ZFSet.ext fun y ↦ ⟨fun h ↦ by
    obtain ⟨i, hi⟩ := mem_ran.mp h
    exact (ZFSet.pair_mem_prod.mp (hef.1 hi)).2, fun h ↦
      let ⟨i, _, hi⟩ := hes y h
      mem_ran.mpr ⟨i, hi⟩⟩
  have hYN : Y ∈ N.carrier := hr ▸ ran_mem he
  exact ⟨hYN, hasInjectionIn_of_hasSurjectionIn hYN omega_mem ⟨e, he, hef, hes⟩⟩

/-- Countably many points at an index belong to one condition of the generic filter. -/
private theorem exists_common (hξ : ξ ∈ X) (hC : C ∈ (N.extend _ hH).carrier)
    (hCs : C ⊆ sec N.carrier sq τ ξ) (hc : IsCountableIn (N.extend _ hH).carrier C)
    (h : ∀ t ∈ C, ∃ p ∈ H, ZFSet.pair ξ t ∈ sup p) :
    ∃ q ∈ H, ∀ t ∈ C, ZFSet.pair ξ t ∈ sup q := by
  have hX := S.fams.index_mem
  have hτ := S.fams.points_mem
  have hP := S.conds_mem
  have hsV : sec N.carrier sq τ ξ ∈ N.carrier := by
    have := TransitiveModel.trans hX hξ
    exact sep_mem_of_definable (by zfdef) rlsq_mem
  rcases S.countable_down hH hC hsV hCs hc with rfl | ⟨e, he, hef, hes⟩
  · exact ⟨_, hH.one_mem, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  have hξN := TransitiveModel.trans hX hξ
  let D := ZFSet.pairSep (fun p i ↦ ∃ x ∈ sup p, x = ZFSet.pair ξ (apply e i))
    (conds N.carrier X τ φ J) ZFSet.omega
  have hD : D ∈ N.carrier := pairSep_mem (by
    have h1 : Definable2 N.carrier fun p i ↦ ∃ x ∈ sup p, ∃ t ∈ N.carrier, t = apply e i ∧
        x = ZFSet.pair ξ t := by
      zfdef [definable_sup, definable_apply he]
      exact fun _ ↦ sup_mem
    exact h1.of_iff fun ρ hρ ↦ ⟨fun ⟨x, hx, _, _, rfl, h⟩ ↦ ⟨x, hx, h⟩,
      fun ⟨x, hx, h⟩ ↦ ⟨x, hx, _, apply_mem he (hρ 1), rfl, h⟩⟩) hP omega_mem
  have hDm {p i} : ZFSet.pair p i ∈ D ↔ p ∈ conds N.carrier X τ φ J ∧ i ∈ ZFSet.omega ∧
      ZFSet.pair ξ (apply e i) ∈ sup p := pair_mem_sep.trans (by simp)
  have hset : Definable1 N.carrier (RowHitting.Settles S.poset D) := by
    have h1 := S.poset.P_mem
    have h2 := S.poset.le_mem
    unfold RowHitting.Settles ForcingPoset.Le
    zfdef
  obtain ⟨q, hq, hqs, -⟩ := hH.meets_definable_denseBelow hH.one_mem hset fun p hp _ ↦ by
    obtain ⟨q, hq, hqs⟩ := S.totallyProper.exists_settles hD hp
    exact ⟨q, hq.mem_left, hq, hqs⟩
  refine ⟨q, hq, fun t ht ↦ ?_⟩
  obtain ⟨i, hi, hit⟩ := hes t ht
  have hei := apply_eq_of_mem (isFunction_of_isFunc hef) hit
  rcases hqs i hi with ⟨a, -, hqa, h⟩ | h'
  · exact (S.le_iff.mp hqa).2.2.1 (hei ▸ (hDm.mp h).2.2)
  · obtain ⟨p, hp, hpt⟩ := h t ht
    obtain ⟨r, hr, hrp, hrq⟩ := hH.directed hp hq
    exact (h' r (hH.subset hr) hrq (hDm.mpr ⟨hH.subset hr, hi, hei.symm ▸
      (S.le_iff.mp hrp).2.2.1 hpt⟩)).elim

/-- **Uncountable free sets.** In the extension by the poset, the family with index `ξ` has an
uncountable free set of points. -/
theorem exists_free (hξ : ξ ∈ X) : ∃ D ∈ (N.extend _ hH).carrier, D ⊆ sec N.carrier sq τ ξ ∧
    ¬ IsCountableIn (N.extend _ hH).carrier D ∧ IsFreeIn D := by
  have hs : N.carrier ⊆ (N.extend _ hH).carrier := subset_genericExtension _ hH.one_mem
  have hX := S.fams.index_mem
  have hτ := S.fams.points_mem
  have hφ := S.fams.cover_mem
  have hξN := TransitiveModel.trans hX hξ
  have hF := S.fams.family ξ hξ
  let T := sec N.carrier sq τ ξ
  let F := sec N.carrier ZFSet.omega φ ξ
  have hTN : T ∈ N.carrier := sep_mem_of_definable (by zfdef) rlsq_mem
  have hFN : F ∈ N.carrier := sep_mem_of_definable (by zfdef) rls_mem
  have hF : IsPointFamilyIn N.carrier T F := hF
  have hTm {t} (ht : t ∈ T) : t ∈ rlsq N.carrier ∧ ZFSet.pair ξ t ∈ τ := ZFSet.mem_sep.mp ht
  have hT := hs hTN
  have hPN := powersetIn_mem hFN
  let Z := ZFSet.prod T (powersetIn N.carrier F)
  have hZ : Z ∈ (N.extend _ hH).carrier := hs (prod_mem hTN hPN)
  let g := genericSet S.poset H
  have hg : g ∈ (N.extend _ hH).carrier := genericSet_mem_genericExtension _ hH.toIsFilter
  have hgm {p : ZFSet.{u}} : p ∈ g ↔ p ∈ H := mem_genericSet hH.subset
  have h1 := aleph1In_mem (M := (N.extend _ hH).carrier)
  have hO := isOrdinal_aleph1In (M := (N.extend _ hH).carrier)
  have hξE := hs hξN
  -- points near no member of a countable part of the cover
  have hdense {c} (hc : c ∈ N.carrier) (hcF : c ⊆ F) (hcc : IsCountableIn N.carrier c) :
      ∃ t ∈ T, (∃ q ∈ g, ZFSet.pair ξ t ∈ sup q) ∧ ∀ A ∈ c, ¬ NearIn t (· ∈ A) := by
    have hd : Definable1 N.carrier fun q ↦ ∃ t ∈ T, ZFSet.pair ξ t ∈ sup q ∧
        ∀ A ∈ c, ¬ NearIn t (· ∈ A) := by
      unfold NearIn
      zfdef [definable_sup]
      exact fun _ ↦ sup_mem
    obtain ⟨q, hq, ⟨t, ht, h1, h2⟩, -⟩ := hH.meets_definable_denseBelow hH.one_mem hd
      fun p hp _ ↦ by
        obtain ⟨q, hq, hqp, h⟩ := S.exists_point hp hξ hc hcF hcc
        exact ⟨q, hq, S.le_iff.mpr ⟨hq, hp, hqp⟩, h⟩
    exact ⟨t, ht, ⟨q, hgm.mpr hq, h1⟩, h2⟩
  -- the recursion
  let St (α r y : ZFSet.{u}) : Prop :=
    (IsCountableIn (N.extend _ hH).carrier (snd y) ∧ (∃ q ∈ g, ZFSet.pair ξ (fst y) ∈ sup q) ∧
      ∀ A ∈ snd y, ¬ NearIn (fst y) (· ∈ A)) ∧
    (∀ v ∈ α, ∀ z ∈ Z, ZFSet.pair v z ∈ r → snd z ⊆ snd y) ∧
    ∀ s ∈ T, (∃ A ∈ snd y, NearIn s (· ∈ A)) ∨ ∃ m ∈ ZFSet.omega, ∀ v ∈ α, ∀ z ∈ Z,
      ZFSet.pair v z ∈ r → ¬ NearIn (fst z) fun j ↦ ZFSet.pair m j ∈ s
  have hSt : Definable3 (N.extend _ hH).carrier St := by
    have hcd := definable1_isCountableIn (M := (N.extend _ hH).carrier)
    unfold St NearIn
    zfdef [hcd, definable_fst, definable_snd, definable_sup] <;>
      first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem | exact fun _ ↦ sup_mem
  obtain ⟨t₀, ht₀⟩ := hF.nonempty
  have hz₀ : ZFSet.pair t₀ ∅ ∈ Z := ZFSet.pair_mem_prod.mpr ⟨ht₀,
    (mem_powersetIn hFN).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩⟩
  have hZm {z} (hz : z ∈ Z) : fst z ∈ T ∧ snd z ∈ N.carrier ∧ snd z ⊆ F := by
    obtain ⟨t, ht, c, hc, rfl⟩ := ZFSet.mem_prod.mp hz
    rw [fst_pair, snd_pair]
    exact ⟨ht, (mem_powersetIn hFN).mp hc⟩
  obtain ⟨f, hf, hstep⟩ := exists_ord_seq_of_step h1 hO hZ hz₀ hSt fun α hα r hr hrf hprev ↦ by
    have hrF := isFunction_of_isFunc hrf
    have hαV := TransitiveModel.trans h1 hα
    have hαc := isCountableIn_of_mem_aleph1In hα
    have hrZ {v} (hv : v ∈ α) : apply r v ∈ Z := apply_mem_codomain hrf hv
    have hrE {v} (hv : v ∈ α) := TransitiveModel.trans hZ (hrZ hv)
    have ha := definable_apply hr
    -- the points and the parts of the cover chosen before
    obtain ⟨C, hC, hCc, hCm⟩ := NoNewReals.exists_countable_image
      (P := fun v t ↦ ∃ z ∈ Z, z = apply r v ∧ t = fst z)
      (by zfdef [ha, definable_fst])
      hαV hαc fun v hv ↦ ⟨_, ⟨fst_mem (hrE hv), _, hrZ hv, rfl, rfl⟩, by
        rintro _ ⟨-, _, -, rfl, rfl⟩; rfl⟩
    obtain ⟨E, hE, hEc, hEm⟩ := NoNewReals.exists_countable_image
      (P := fun v t ↦ ∃ z ∈ Z, z = apply r v ∧ t = snd z)
      (by zfdef [ha, definable_snd])
      hαV hαc fun v hv ↦ ⟨_, ⟨snd_mem (hrE hv), _, hrZ hv, rfl, rfl⟩, by
        rintro _ ⟨-, _, -, rfl, rfl⟩; rfl⟩
    obtain ⟨hc₀, hc₀c⟩ := S.countable_mem hH (sUnion_mem hE) hFN (fun A hA ↦ by
        obtain ⟨e, he, hA⟩ := ZFSet.mem_sUnion.mp hA
        obtain ⟨-, v, hv, _, hz, -, rfl⟩ := (hEm e).mp he
        exact (hZm hz).2.2 hA)
      (isCountableIn_sUnion_of_isCountableIn hE hEc fun e he ↦ by
        obtain ⟨-, v, hv, _, -, rfl, rfl⟩ := (hEm e).mp he
        exact (hprev v hv).1.1)
    obtain ⟨q, hq, hqC⟩ := S.exists_common hH hξ hC (fun t ht ↦ by
        obtain ⟨-, v, hv, _, hz, -, rfl⟩ := (hCm t).mp ht
        exact (hZm hz).1) hCc fun t ht ↦ by
      obtain ⟨-, v, hv, _, -, rfl, rfl⟩ := (hCm t).mp ht
      obtain ⟨p, hp, h⟩ := (hprev v hv).1.2.1
      exact ⟨p, hgm.mp hp, h⟩
    obtain ⟨c₁, hc₁, hc₁c, hc₁φ, hc₁s⟩ := (mem_conds (hH.subset hq)).2.2 ξ hξ
    obtain ⟨hc₁N, hc₁r⟩ := (mem_powersetIn rls_mem).mp hc₁
    have hcN := union_mem hc₀ hc₁N
    have hcF : ZFSet.sUnion E ∪ c₁ ⊆ F := fun A hA ↦ by
      rcases ZFSet.mem_union.mp hA with hA | hA
      · obtain ⟨e, he, hA⟩ := ZFSet.mem_sUnion.mp hA
        obtain ⟨-, v, hv, _, hz, -, rfl⟩ := (hEm e).mp he
        exact (hZm hz).2.2 hA
      · exact ZFSet.mem_sep.mpr ⟨hc₁r hA, hc₁φ A hA⟩
    have hcc := isCountableIn_union hc₀ hc₁N hc₀c hc₁c
    obtain ⟨t, ht, htg, htc⟩ := hdense hcN hcF hcc
    refine ⟨ZFSet.pair t (ZFSet.sUnion E ∪ c₁), ZFSet.pair_mem_prod.mpr ⟨ht,
      (mem_powersetIn hFN).mpr ⟨hcN, hcF⟩⟩, ?_, fun v hv z hz hvz ↦ ?_, fun s hs' ↦ ?_⟩
    · rw [fst_pair, snd_pair]
      exact ⟨let ⟨e, he, h⟩ := hcc; ⟨e, hs he, h⟩, htg, htc⟩
    · rw [snd_pair]
      obtain rfl := apply_eq_of_mem hrF hvz
      exact fun A hA ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_sUnion.mpr ⟨_, (hEm _).mpr
        ⟨snd_mem (hrE hv), v, hv, _, hz, rfl, rfl⟩, hA⟩))
    · rw [snd_pair]
      refine (hc₁s s hs').imp (fun ⟨A, hA, h⟩ ↦ ⟨A, ZFSet.mem_union.mpr (.inr hA), h⟩)
        fun ⟨m, hm, h⟩ ↦ ⟨m, hm, fun v hv z hz hvz ↦ ?_⟩
      obtain rfl := apply_eq_of_mem hrF hvz
      exact h _ (hTm (hZm hz).1).1 (hqC _ ((hCm _).mpr ⟨fst_mem (hrE hv), v, hv, _, hz, rfl, rfl⟩))
  obtain ⟨hfE, hff⟩ := (mem_funsIn h1 hZ).mp hf
  have hfF := isFunction_of_isFunc hff
  set κ := aleph1In (N.extend _ hH).carrier
  have hfZ {v} (hv : v ∈ κ) : apply f v ∈ Z := apply_mem_codomain hff hv
  have hfp {v} (hv : v ∈ κ) : ZFSet.pair v (apply f v) ∈ f :=
    pair_apply_mem hfF ((dom_eq_of_isFunc hff).symm ▸ hv)
  have hfr {v w} (hw : w ∈ κ) (hv : v ∈ w) : ZFSet.pair v (apply f v) ∈ restrict f w :=
    pair_mem_restrict.mpr ⟨hfp (hO.isTransitive.mem_trans hv hw), hv⟩
  have hup {v w} (hw : w ∈ κ) (hv : v ∈ w) : snd (apply f v) ⊆ snd (apply f w) :=
    (hstep w hw).2.1 v hv _ (hfZ (hO.isTransitive.mem_trans hv hw)) (hfr hw hv)
  have hwit {w s} (hw : w ∈ κ) (hs : s ∈ T) : (∃ A ∈ snd (apply f w), NearIn s (· ∈ A)) ∨
      ∃ m ∈ ZFSet.omega, ∀ v ∈ w, ¬ NearIn (fst (apply f v)) fun j ↦ ZFSet.pair m j ∈ s :=
    ((hstep w hw).2.2 s hs).imp_right fun ⟨m, hm, h⟩ ↦ ⟨m, hm, fun v hv ↦
      h v hv _ (hfZ (hO.isTransitive.mem_trans hv hw)) (hfr hw hv)⟩
  have hnot {v A} (hv : v ∈ κ) (hA : A ∈ snd (apply f v)) : ¬ NearIn (fst (apply f v)) (· ∈ A) :=
    (hstep v hv).1.2.2 A hA
  -- an earlier point is near a later part of the cover
  have hnear {v w} (hw : w ∈ κ) (hv : v ∈ w) :
      ∃ A ∈ snd (apply f w), NearIn (fst (apply f v)) (· ∈ A) :=
    (hwit hw (hZm (hfZ (hO.isTransitive.mem_trans hv hw))).1).resolve_right fun ⟨m, hm, h⟩ ↦
      h v hv ⟨m, hm, fun _ _ h ↦ h⟩
  have hne {v w} (hw : w ∈ κ) (hv : v ∈ w) : fst (apply f v) ≠ fst (apply f w) := fun he ↦ by
    obtain ⟨A, hA, h⟩ := hnear hw hv
    exact hnot hw hA (he ▸ h)
  have hR : Definable2 (N.extend _ hH).carrier fun t v ↦ ∃ z ∈ Z, z = apply f v ∧ t = fst z := by
    zfdef [definable_apply hfE, definable_fst]
  let D := ZFSet.sep (fun t ↦ ∃ v ∈ κ, ∃ z ∈ Z, z = apply f v ∧ t = fst z) T
  have hDV : D ∈ (N.extend _ hH).carrier := sep_mem_of_definable (by zfdef [hR]) hT
  have hDm {t} (ht : t ∈ D) : ∃ v ∈ κ, t = fst (apply f v) := by
    obtain ⟨-, v, hv, _, -, rfl, h⟩ := ZFSet.mem_sep.mp ht
    exact ⟨v, hv, h⟩
  refine ⟨D, hDV, ZFSet.sep_subset, fun hc ↦ not_isCountableIn_aleph1In (hasInjectionIn_trans h1 hDV
    omega_mem (hasInjectionIn_of_uniqueCode h1 hDV (R := fun v t ↦ ∃ z ∈ Z, z = apply f v ∧
      t = fst z) (by zfdef [hR]) (fun v hv ↦ ?_) fun v hv w hw t _ h h' ↦ ?_) hc), fun t ht ↦ ?_⟩
  · exact ⟨_, ZFSet.mem_sep.mpr ⟨(hZm (hfZ hv)).1, v, hv, _, hfZ hv, rfl, rfl⟩, _, hfZ hv, rfl,
      rfl⟩
  · obtain ⟨_, -, rfl, rfl⟩ := h
    obtain ⟨_, -, rfl, he⟩ := h'
    rcases (hO.mem hv).mem_trichotomous (hO.mem hw) with h | h | h
    exacts [(hne hw h he).elim, h, (hne hv h he.symm).elim]
  · obtain ⟨v, hv, rfl⟩ := hDm ht
    have htT := (hZm (hfZ hv)).1
    have hv' := IndependentSplitting.succ_mem_aleph1 hv
    obtain ⟨m₁, hm₁, h₁⟩ := (hwit hv htT).resolve_left fun ⟨A, hA, h⟩ ↦ hnot hv hA h
    obtain ⟨A, hA, m₂, hm₂, h₂⟩ := hnear hv' (ZFSet.mem_insert _ _)
    obtain ⟨m, hm, hmm₁, hmm₂⟩ := Fams.max_omega hm₁ hm₂
    refine ⟨m, hm, fun s hs' hst ↦ ?_⟩
    obtain ⟨w, hw, rfl⟩ := hDm hs'
    rcases (hO.mem hw).mem_trichotomous (hO.mem hv) with h | rfl | h
    · exact (h₁ w h (near_row_mono hF htT hm hmm₁ hst)).elim
    · rfl
    · obtain ⟨i, hi, h'⟩ := near_row_mono hF htT hm hmm₂ hst
      have hAw : A ∈ snd (apply f w) := by
        have hs' : insert v v ⊆ w := fun x hx ↦ by
          rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
          exacts [h, (hO.mem hw).isTransitive.mem_trans hx h]
        rcases ((hO.mem hv').subset_iff_eq_or_mem (hO.mem hw)).mp hs' with he | he
        exacts [he ▸ hA, hup hw he hA]
      exact (hnot hw hAw ⟨i, hi, fun j hj hjs ↦ h₂ j hj (h' j hj hjs)⟩).elim

end Setting

end TopologyByExample.Forcing.PointProduct
