/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.TowerStepAdapters
public import TopologyByExample.Forcing.CaptureWideModels.PairDirectLimit
public import TopologyByExample.Forcing.CaptureWideModels.SafeIter

/-!
# Coordinate amalgamation, generic membership, and limit ccc for `PairIter`

We supply the exact countable-support limit machinery for
`PairIter C B f δ` at any limit ordinal `δ ⊆ C.κ`:

1. `PairIter.union_guide_valid`: if `u, v ∈ C.pool δ` have agreeing guides on
   `dom u ∩ dom v` and `u, v` satisfy `PairLaw.meet` on `dom u ∩ dom v`, then
   they have a common extension `w ∈ C.pool δ` with `dom w = dom u ∪ dom v`
   and `guide w C.indices = guide u C.indices ∪ guide v C.indices`.
2. `PairIter.mem_generic_iff_cuts`: for any `PairIter C B f δ` generic `G`
   and any condition `ZFSet.pair a u ∈ I.poset.P`:
   `ZFSet.pair a u ∈ G ↔`
   `ZFSet.pair a ∅ ∈ G ∧ ∀ j ∈ dom u, ZFSet.pair a (restrict u (insert j j)) ∈ G`.
3. `PairIter.evalCodeOn_interCode_read`: given a deterministic reading code
   `F : ω → powersetIn W₀ (codeBase n)` for the coordinates of `ZFSet.pair a u`
   (including `rectCode` for `a`), `interCode W₀ n F` evaluates to exact
   membership `ZFSet.pair a u ∈ G` in every `T.order n`-generic projecting to `G₀`.
4. `pairIter_prepared_of_book_in_earlier` and `pairIter_limit_ccc_of_books`:
   lifted directly from `SafeIter.lean` and `TowerPlan.limit_ccc_of_coverage`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CapturePatterns CaptureWide
open CaptureIteration CaptureIteration.Plan CaptureTheta

variable {M : CTM.{u}} {C : Plan M.carrier true} {B : ForcingPoset M.carrier}
  {δ i j f a b u v w : ZFSet.{u}} {G : Set ZFSet.{u}}

namespace PairIter

/-! ### 1. Amalgamation of conditions with compatible guides -/

/-- The union of two patterns agreeing on their common domain is a valid pattern. -/
theorem patterns_union_of_agree {s t : ZFSet.{u}}
    (hs : s ∈ patterns M.carrier C.κ C.B true)
    (ht : t ∈ patterns M.carrier C.κ C.B true)
    (hagree : ∀ k x y, ZFSet.pair k x ∈ s → ZFSet.pair k y ∈ t → x = y) :
    s ∪ t ∈ patterns M.carrier C.κ C.B true := by
  have hmem_s := (ZFSet.mem_sep.mp hs).1
  have hmem_t := (ZFSet.mem_sep.mp ht).1
  obtain ⟨hsm, hss, hsf, hsc⟩ := (mem_assignments C.sys.coords).mp hmem_s
  obtain ⟨htm, hts, htf, htc⟩ := (mem_assignments C.sys.coords).mp hmem_t
  have hu_fn : IsFunction (s ∪ t) := by
    refine ⟨fun z hz ↦ (ZFSet.mem_union.mp hz).elim (hsf.1 z) (htf.1 z),
      fun k x y hx hy ↦ ?_⟩
    rcases ZFSet.mem_union.mp hx with hx | hx <;>
    rcases ZFSet.mem_union.mp hy with hy | hy
    · exact hsf.2 k x y hx hy
    · exact hagree k x y hx hy
    · exact (hagree k y x hy hx).symm
    · exact htf.2 k x y hx hy
  have hdom_u : dom (s ∪ t) = dom s ∪ dom t := ZFSet.ext fun k ↦ by
    simp only [mem_dom, ZFSet.mem_union]
    exact ⟨fun ⟨y, hy⟩ ↦ hy.elim (fun h ↦ .inl ⟨y, h⟩) (fun h ↦ .inr ⟨y, h⟩),
      fun h ↦ h.elim (fun ⟨y, hy⟩ ↦ ⟨y, .inl hy⟩) (fun ⟨y, hy⟩ ↦ ⟨y, .inr hy⟩)⟩
  have hu_ass : s ∪ t ∈ assignments M.carrier C.κ true :=
    (mem_assignments C.sys.coords).mpr
      ⟨union_mem hsm htm,
       fun z hz ↦ (ZFSet.mem_union.mp hz).elim (fun h ↦ hss h) (fun h ↦ hts h),
       hu_fn,
       hdom_u ▸ isCountableIn_union (dom_mem hsm) (dom_mem htm) hsc htc⟩
  refine ZFSet.mem_sep.mpr ⟨hu_ass, fun r hr ↦ ?_⟩
  obtain ⟨E₁, hE₁, hc₁⟩ := (ZFSet.mem_sep.mp hs).2 r hr
  obtain ⟨E₂, hE₂, hc₂⟩ := (ZFSet.mem_sep.mp ht).2 r hr
  have hE₁' := (mem_finSubsetsIn_iff C.sys.coords).mp hE₁
  have hE₂' := (mem_finSubsetsIn_iff C.sys.coords).mp hE₂
  refine ⟨E₁ ∪ E₂, (mem_finSubsetsIn_iff C.sys.coords).mpr
    ⟨fun x hx ↦ (ZFSet.mem_union.mp hx).elim (fun h ↦ hE₁'.1 h) (fun h ↦ hE₂'.1 h),
      (hE₁'.2.union hE₂'.2).subset fun _ h ↦ ZFSet.mem_union.mp h⟩,
    fun i hi hni j hj k hk hiu hir ↦ ?_⟩
  rcases ZFSet.mem_union.mp hiu with hiu | hiu
  · exact hc₁ i hi (fun h ↦ hni (ZFSet.mem_union.mpr (.inl h))) j hj k hk hiu hir
  · exact hc₂ i hi (fun h ↦ hni (ZFSet.mem_union.mpr (.inr h))) j hj k hk hiu hir

/-- Amalgamation of two `PairIter` conditions `(a, u)` and `(b, v)` whenever
`c ≤ a, b` in `B` and `guide u` agrees with `guide v` on `dom u ∩ dom v`! -/
theorem compat_of_guide_agree (I : PairIter C B f δ)
    {c : ZFSet.{u}} (hca : B.Le c a) (hcb : B.Le c b)
    (hu : C.Valid δ u) (hv : C.Valid δ v)
    (hagree : ∀ k x y, ZFSet.pair k x ∈ guide u C.indices →
      ZFSet.pair k y ∈ guide v C.indices → x = y) :
    I.poset.Compat (ZFSet.pair a u) (ZFSet.pair b v) := by
  have hcP := hca.mem_left
  let D_all := dom u ∪ dom v
  have hD_mem : D_all ∈ M.carrier := union_mem (dom_mem hu.mem) (dom_mem hv.mem)
  have hD_sub : D_all ⊆ δ := fun k hk ↦
    (ZFSet.mem_union.mp hk).elim (fun h ↦ hu.bound h) (fun h ↦ hv.bound h)
  have hE_mem : entries M.carrier true ∈ M.carrier := entries_mem (V := M.carrier) true
  have hguide_eq : ∀ k ∈ dom u ∩ dom v,
      ∃ n ∈ C.indices, ∃ ξ₁ ∈ aleph1In M.carrier, ∃ ξ₂ ∈ aleph1In M.carrier,
        apply u k = ZFSet.pair n ξ₁ ∧ apply v k = ZFSet.pair n ξ₂ := by
    intro k hk
    obtain ⟨hku, hkv⟩ := ZFSet.mem_inter.mp hk
    obtain ⟨n₁, hn₁, ξ₁, hξ₁, he₁⟩ := ZFSet.mem_prod.mp (hu.entry hku)
    obtain ⟨n₂, hn₂, ξ₂, hξ₂, he₂⟩ := ZFSet.mem_prod.mp (hv.entry hkv)
    have hg₁ : ZFSet.pair k n₁ ∈ guide u C.indices :=
      pair_mem_guide.mpr ⟨hn₁, ξ₁, he₁ ▸ pair_apply_mem hu.fn hku⟩
    have hg₂ : ZFSet.pair k n₂ ∈ guide v C.indices :=
      pair_mem_guide.mpr ⟨hn₂, ξ₂, he₂ ▸ pair_apply_mem hv.fn hkv⟩
    have hneq := hagree k n₁ n₂ hg₁ hg₂
    subst hneq
    exact ⟨n₁, hn₁, ξ₁, hξ₁, ξ₂, hξ₂, he₁, he₂⟩
  have hdef_sel : Definable2 M.carrier fun k e ↦
      (k ∈ dom u ∧ k ∉ dom v ∧ e = apply u k) ∨
      (k ∉ dom u ∧ k ∈ dom v ∧ e = apply v k) ∨
      (k ∈ dom u ∧ k ∈ dom v ∧
        ∃ n ∈ C.indices, ∃ ζ ∈ aleph1In M.carrier,
          ∃ ξ₁ ∈ aleph1In M.carrier, ∃ ξ₂ ∈ aleph1In M.carrier,
            e = ZFSet.pair n ζ ∧ apply u k = ZFSet.pair n ξ₁ ∧ apply v k = ZFSet.pair n ξ₂ ∧
            ∀ a' ∈ B.P, ∀ u' ∈ C.pool k,
              PairTest f k a' u' (ZFSet.pair n ζ) (ZFSet.pair n ξ₁) ∧
              PairTest f k a' u' (ZFSet.pair n ζ) (ZFSet.pair n ξ₂)) := by
    have _ := dom_mem hu.mem; have _ := dom_mem hv.mem
    have _ := hu.mem; have _ := hv.mem; have _ := I.book
    have _ := B.P_mem; have _ := C.indices_mem
    have _ : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
    have _ := C.pool_mem I.mem
    have hpool_d := C.pool_def
    have hpool_i := C.pool_internal
    unfold PairTest
    zfdef [def_app, app_mem, hpool_d, hpool_i]
  obtain ⟨w, hwm, hwf, hwspec⟩ :=
    exists_selector_of_definable hD_mem hE_mem hdef_sel fun k hk ↦ by
      by_cases hku : k ∈ dom u
      · by_cases hkv : k ∈ dom v
        · obtain ⟨n, hn, ξ₁, hξ₁, ξ₂, hξ₂, he₁, he₂⟩ :=
            hguide_eq k (ZFSet.mem_inter.mpr ⟨hku, hkv⟩)
          obtain ⟨ζ, hζ, hm⟩ := (I.laws k (hu.bound hku)).meet hn hξ₁ hξ₂
          have hidx : n ∈ letters M.carrier true := hn
          exact ⟨ZFSet.pair n ζ, ZFSet.pair_mem_prod.mpr ⟨hidx, hζ⟩,
            .inr (.inr ⟨hku, hkv, n, hn, ζ, hζ, ξ₁, hξ₁, ξ₂, hξ₂, rfl, he₁, he₂, hm⟩)⟩
        · exact ⟨apply u k, hu.entry hku, .inl ⟨hku, hkv, rfl⟩⟩
      · have hkv := (ZFSet.mem_union.mp hk).resolve_left hku
        exact ⟨apply v k, hv.entry hkv, .inr (.inl ⟨hku, hkv, rfl⟩)⟩
  have hgw_eq : guide w C.indices = guide u C.indices ∪ guide v C.indices := by
    ext z; constructor
    · intro hz
      obtain ⟨k, hk, n, hn, rfl, ξ, hkξ⟩ := ZFSet.mem_pairSep.mp hz
      have hkD := (dom_eq_of_isFunc hwf) ▸ hk
      have happ : apply w k = ZFSet.pair n ξ := apply_eq_of_mem (isFunction_of_isFunc hwf) hkξ
      rcases hwspec k hkD with ⟨hku, _, he⟩ | ⟨_, hkv, he⟩ |
          ⟨hku, hkv, n', _, _, _, ξ₁, _, ξ₂, _, he, he₁, _, _⟩
      · exact ZFSet.mem_union.mpr (.inl (pair_mem_guide.mpr
          ⟨hn, ξ, (he.symm.trans happ) ▸ pair_apply_mem hu.fn hku⟩))
      · exact ZFSet.mem_union.mpr (.inr (pair_mem_guide.mpr
          ⟨hn, ξ, (he.symm.trans happ) ▸ pair_apply_mem hv.fn hkv⟩))
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (he.symm.trans happ)
        exact ZFSet.mem_union.mpr (.inl (pair_mem_guide.mpr
          ⟨hn, ξ₁, he₁ ▸ pair_apply_mem hu.fn hku⟩))
    · intro hz
      rcases ZFSet.mem_union.mp hz with hz | hz
      · obtain ⟨k, hku, n, hn, rfl, ξ, hkξ⟩ := ZFSet.mem_pairSep.mp hz
        have hkD : k ∈ D_all := ZFSet.mem_union.mpr (.inl hku)
        have happu := apply_eq_of_mem hu.fn hkξ
        rcases hwspec k hkD with ⟨_, _, he⟩ | ⟨hnu, _, _⟩ |
            ⟨_, _, n', _, ζ, _, ξ₁, _, _, _, he, he₁, _, _⟩
        · exact pair_mem_guide.mpr ⟨hn, ξ, (happu.symm.trans he.symm) ▸
            pair_apply_mem (isFunction_of_isFunc hwf) ((dom_eq_of_isFunc hwf).symm ▸ hkD)⟩
        · exact (hnu hku).elim
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (he₁.symm.trans happu)
          exact pair_mem_guide.mpr ⟨hn, ζ, he ▸
            pair_apply_mem (isFunction_of_isFunc hwf) ((dom_eq_of_isFunc hwf).symm ▸ hkD)⟩
      · obtain ⟨k, hkv, n, hn, rfl, ξ, hkξ⟩ := ZFSet.mem_pairSep.mp hz
        have hkD : k ∈ D_all := ZFSet.mem_union.mpr (.inr hkv)
        have happv := apply_eq_of_mem hv.fn hkξ
        rcases hwspec k hkD with ⟨_, hnv, _⟩ | ⟨_, _, he⟩ |
            ⟨_, _, n', _, ζ, _, _, _, ξ₂, _, he, _, he₂, _⟩
        · exact (hnv hkv).elim
        · exact pair_mem_guide.mpr ⟨hn, ξ, (happv.symm.trans he.symm) ▸
            pair_apply_mem (isFunction_of_isFunc hwf) ((dom_eq_of_isFunc hwf).symm ▸ hkD)⟩
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (he₂.symm.trans happv)
          exact pair_mem_guide.mpr ⟨hn, ζ, he ▸
            pair_apply_mem (isFunction_of_isFunc hwf) ((dom_eq_of_isFunc hwf).symm ▸ hkD)⟩
  have hw_v : C.Valid δ w :=
    ⟨hwm, fun z hz ↦ by
        obtain ⟨k, hk, e, he, rfl⟩ := ZFSet.mem_prod.mp (hwf.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨I.sub (hD_sub hk), he⟩,
      isFunction_of_isFunc hwf, (dom_eq_of_isFunc hwf) ▸ hD_sub,
      hgw_eq ▸ patterns_union_of_agree hu.pattern hv.pattern hagree⟩
  have hcw_au : I.poset.Le (ZFSet.pair c w) (ZFSet.pair a u) := by
    refine I.le_iff.mpr ⟨hcP, mem_pool.mpr hw_v, hca.mem_right, mem_pool.mpr hu, hca,
      fun k hk ↦ (dom_eq_of_isFunc hwf).symm ▸ ZFSet.mem_union.mpr (.inl hk), fun k hk ↦ ?_⟩
    have hres_v : C.Valid k (restrict w k) := hw_v.cut (TransitiveModel.trans I.mem (hu.bound hk))
    have hkD : k ∈ D_all := ZFSet.mem_union.mpr (.inl hk)
    rcases hwspec k hkD with ⟨_, _, he⟩ | ⟨hnu, _, _⟩ |
        ⟨_, _, n, _, ζ, _, ξ₁, _, _, _, he, he₁, _, hm⟩
    · rw [he]; exact (I.laws k (hu.bound hk)).refl hcP hres_v (hu.entry hk)
    · exact (hnu hk).elim
    · rw [he, he₁]; exact (hm c hcP (restrict w k) (mem_pool.mpr hres_v)).1
  have hcw_bv : I.poset.Le (ZFSet.pair c w) (ZFSet.pair b v) := by
    refine I.le_iff.mpr ⟨hcP, mem_pool.mpr hw_v, hcb.mem_right, mem_pool.mpr hv, hcb,
      fun k hk ↦ (dom_eq_of_isFunc hwf).symm ▸ ZFSet.mem_union.mpr (.inr hk), fun k hk ↦ ?_⟩
    have hres_v : C.Valid k (restrict w k) := hw_v.cut (TransitiveModel.trans I.mem (hv.bound hk))
    have hkD : k ∈ D_all := ZFSet.mem_union.mpr (.inr hk)
    rcases hwspec k hkD with ⟨_, hnv, _⟩ | ⟨_, _, he⟩ |
        ⟨_, _, n, _, ζ, _, _, _, ξ₂, _, he, _, he₂, hm⟩
    · exact (hnv hk).elim
    · rw [he]; exact (I.laws k (hv.bound hk)).refl hcP hres_v (hv.entry hk)
    · rw [he, he₂]; exact (hm c hcP (restrict w k) (mem_pool.mpr hres_v)).2
  exact ⟨ZFSet.pair c w, ZFSet.pair_mem_prod.mpr ⟨hcP, mem_pool.mpr hw_v⟩, hcw_au, hcw_bv⟩

/-! ### 2. Coordinate characterization of membership in a `PairIter` generic -/

/-- A condition `ZFSet.pair a u ∈ I.poset.P` belongs to a `PairIter` generic `G`
iff its base condition `a` and every single-coordinate restriction
`restrict u (insert j j)` (`j ∈ dom u`) belong to `G`. -/
theorem mem_generic_iff_cuts (I : PairIter C B f δ) (hG : IsGeneric I.poset G)
    (ha : a ∈ B.P) (hu : u ∈ C.pool δ)
    (hagree_pair : ∀ k ∈ dom u, ∀ {b v}, b ∈ B.P → v ∈ C.pool δ →
      I.poset.Compat (ZFSet.pair b v) (ZFSet.pair a (restrict u (insert k k))) →
      ∀ x y, ZFSet.pair k x ∈ guide v C.indices →
        ZFSet.pair k y ∈ guide u C.indices → x = y) :
    ZFSet.pair a u ∈ G ↔
      ZFSet.pair a ∅ ∈ G ∧
      ∀ j ∈ dom u, ZFSet.pair a (restrict u (insert j j)) ∈ G := by
  have huv := mem_pool.mp hu
  constructor
  · intro hpG
    refine ⟨hG.upward hpG (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (C.empty_valid δ)⟩)
      (I.le_iff.mpr ⟨ha, hu, ha, mem_pool.mpr (C.empty_valid δ), B.le_refl a ha,
        I.extends_of_subset ha huv (C.empty_valid δ) (ZFSet.empty_subset _)⟩), fun j hj ↦ ?_⟩
    have hjδ := huv.bound hj
    have hres_v : C.Valid δ (restrict u (insert j j)) :=
      (huv.cut (insert_mem (TransitiveModel.trans I.mem hjδ)
          (TransitiveModel.trans I.mem hjδ))).mono
        fun k hk ↦ (ZFSet.mem_insert_iff.mp hk).elim (fun h ↦ h ▸ hjδ)
          (fun h ↦ I.ord.isTransitive j hjδ h)
    exact hG.upward hpG (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hres_v⟩)
      (I.le_iff.mpr ⟨ha, hu, ha, mem_pool.mpr hres_v, B.le_refl a ha,
        I.extends_of_subset ha huv hres_v (fun _ h ↦ (mem_restrict.mp h).1)⟩)
  · rintro ⟨haG, hcuts⟩
    have hD_m : ZFSet.sep (fun q ↦ I.poset.Le q (ZFSet.pair a u) ∨
        ¬ I.poset.Compat q (ZFSet.pair a u)) I.poset.P ∈ M.carrier := by
      have _ := I.poset.P_mem; have _ := I.poset.le_mem
      have _ := TransitiveModel.trans I.poset.P_mem (ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩)
      exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def I.poset, compat_def I.poset])
        I.poset.P_mem
    obtain ⟨q, hqG, hqD⟩ := hG.meets_dense _ hD_m fun r hr ↦ by
      by_cases hc : I.poset.Compat r (ZFSet.pair a u)
      · obtain ⟨w, hw, hwr, hwu⟩ := hc
        exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inl hwu⟩, hwr⟩
      · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr hc⟩, I.poset.le_refl r hr⟩
    rcases (ZFSet.mem_sep.mp hqD).2 with hle | hnc
    · exact hG.upward hqG (ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩) hle
    · exfalso
      obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hqG)
      obtain ⟨w₀, hw₀G, hw₀b, hw₀a⟩ := hG.directed hqG haG
      obtain ⟨c₀, _, _, _, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hw₀G)
      have hc₀b := (I.le_iff.mp hw₀b).2.2.2.2.1
      have hc₀a := (I.le_iff.mp hw₀a).2.2.2.2.1
      refine hnc (I.compat_of_guide_agree hc₀b hc₀a (mem_pool.mp hv) huv fun k x y hx hy ↦ ?_)
      have hku : k ∈ dom u := (Filling.pair_mem_pairSep.mp hy).1
      obtain ⟨w, hwG, hwv, hwu⟩ := hG.directed hqG (hcuts k hku)
      exact hagree_pair k hku hb hv ⟨w, hG.subset hwG, hwv, hwu⟩ x y hx hy

end PairIter

/-! ### 3. `PairIter.Safe` and `limit_ccc_of_books` over `WideSource` -/

/-- Limit `HasCCC` for a `PairIter` over `s.base` whenever every proper prefix
book lies in `d.earlier s.generic` and is ccc. -/
theorem pairIter_limit_ccc_of_books {s : WideSource.{u}}
    {B : ForcingPoset s.middle.carrier} {f f₀ : ZFSet.{u}}
    (I : PairIter s.base B f δ)
    (I₀ : s.base.Iter f₀ δ)
    (h0 : (∅ : ZFSet.{u}) ∈ δ) (hlim : ∀ k ∈ δ, insert k k ∈ δ)
    (hprep₀ : CaptureWide.Prepared (I₀.stage _ h0))
    (hS : ∀ j, ∀ hj : j ∈ δ, (I.stage j hj).Safe) :
    HasCCC s.middle.carrier I.poset :=
  I.limit_ccc_of_coverage I₀ h0 hlim hprep₀ hS

end TopologyByExample.Forcing.CaptureWideModels
