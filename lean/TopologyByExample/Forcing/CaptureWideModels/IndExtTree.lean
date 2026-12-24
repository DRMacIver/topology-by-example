/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeIso
public import TopologyByExample.Forcing.CaptureWideModels.PosExtPreserve
public import TopologyByExample.Forcing.CaptureWideModels.LimitTraces
public import TopologyByExample.Forcing.CaptureWideModels.IndExtSuccShared
public import TopologyByExample.Forcing.CaptureFormula.Logic

/-!
# Case 1 Souslin-tree (`S`) preservation of `IndExtState` (Part 1)

Proves the two-step forcing decomposition and preservation of `HasPosExt`,
`Sections`, and `LocalizesIn` across a Case 1 Souslin-tree (`S`) successor
step `δ → insert δ δ` of `RemapStageData.push_tree_remap`:

1. `le_insert_of_pairTest_iet`: exact characterization of extending `(a, u)`
   by inserting `(δ, e)` above a prefix extension `(b, v₀) ≤ (a, restrict u δ)`.
2. `pair_tree_extension`: decomposes any generic `G'` of `(S'.iters n).poset`
   into the restricted generic `G` of `(S.iters n).poset` followed by the
   tree generic `K` of `(H n).tree.poset hG_norm`, yielding
   `s.middle[G'] = s.middle[G][K]` and `FixedCounts s.middle[G] s.middle[G']`.
3. `hasPosExt_tree_step`: preserves `HasPosExt` via
   `LimitTraces.tree_preserves_traceCCC` and
   `PosExtPreserve.hasPosExt_of_fixed_borel`.
4. `sections_tree_step`: preserves `CaptureTraces.Sections` via
   `LimitTraces.tree_preserves_sections`.
5. `localizes_tree_step`: preserves `LocalizesIn (widths s.middle) (Bound s.middle)`
   via `CaptureBranch.Tall.fixed`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBranch
open CreatureQSet TagPartition

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

/-! ### 1. Reusable `PairIter` helpers for a Case 1 `S` step -/

/-- `apply (insert (pair δ e) u) δ = e` for `u ∈ s.base.pool δ`. -/
theorem apply_insert_self_iet {u e : ZFSet.{u}} (hu : u ∈ s.base.pool δ) :
    apply (insert (ZFSet.pair δ e) u) δ = e := by
  have huv := mem_pool.mp hu
  refine apply_eq_of_mem ⟨fun z hz ↦ ?_, fun k x y hx hy ↦ ?_⟩ (ZFSet.mem_insert _ _)
  · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact ⟨δ, e, rfl⟩
    · exact huv.fn.1 z hz
  · rcases ZFSet.mem_insert_iff.mp hx with hx | hx <;>
    rcases ZFSet.mem_insert_iff.mp hy with hy | hy
    · exact (ZFSet.pair_inj.mp hx).2.trans (ZFSet.pair_inj.mp hy).2.symm
    · exact (ZFSet.mem_irrefl δ
        ((ZFSet.pair_inj.mp hx).1 ▸ huv.bound (mem_dom.mpr ⟨y, hy⟩))).elim
    · exact (ZFSet.mem_irrefl δ
        ((ZFSet.pair_inj.mp hy).1 ▸ huv.bound (mem_dom.mpr ⟨x, hx⟩))).elim
    · exact huv.fn.2 k x y hx hy

/-- `restrict (insert (pair δ e) u) δ = u` for `u ∈ s.base.pool δ`. -/
theorem restrict_insert_self_iet {u e : ZFSet.{u}} (hu : u ∈ s.base.pool δ) :
    restrict (insert (ZFSet.pair δ e) u) δ = u := by
  have huv := mem_pool.mp hu
  refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
  · obtain ⟨hz1, l, hl, v, heq⟩ := mem_restrict.mp hz
    rcases ZFSet.mem_insert_iff.mp hz1 with h | h
    · exact (ZFSet.mem_irrefl δ ((ZFSet.pair_inj.mp (heq.symm.trans h)).1 ▸ hl)).elim
    · exact h
  · obtain ⟨l, v, rfl⟩ := huv.fn.1 z hz
    exact mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hz, l, huv.bound (mem_dom.mpr ⟨v, hz⟩),
      v, rfl⟩

/-- `restrict (insert (pair δ e) u) l = restrict u l` for `l ∈ δ`. -/
theorem restrict_insert_lt_iet {u e l : ZFSet.{u}} (hord : δ.IsOrdinal) (hl : l ∈ δ) :
    restrict (insert (ZFSet.pair δ e) u) l = restrict u l := by
  refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
  · obtain ⟨hz1, j, hj, v, heq⟩ := mem_restrict.mp hz
    rcases ZFSet.mem_insert_iff.mp hz1 with h | h
    · exact (ZFSet.mem_irrefl δ
        (hord.isTransitive l hl ((ZFSet.pair_inj.mp (heq.symm.trans h)).1 ▸ hj))).elim
    · exact mem_restrict.mpr ⟨h, j, hj, v, heq⟩
  · obtain ⟨hz1, j, hj, v, heq⟩ := mem_restrict.mp hz
    exact mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hz1, j, hj, v, heq⟩

/-- `(a, insert (δ, e) u)` extends `(a, u)` in `I₁`. -/
theorem le_insert_entry_iet {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I₁ : PairIter C B f (insert δ δ)) (hδ : δ ∈ C.κ)
    {a u e : ZFSet.{u}} (ha : a ∈ B.P) (hu : u ∈ C.pool δ) (he : e ∈ entries M.carrier true) :
    ZFSet.pair a (insert (ZFSet.pair δ e) u) ∈ I₁.poset.P ∧
    I₁.poset.Le (ZFSet.pair a (insert (ZFSet.pair δ e) u)) (ZFSet.pair a u) := by
  have hwf := PairStageData.valid_insert_entry_pub hδ (mem_pool.mp hu) he
  have hsub : δ ⊆ insert δ δ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hup : u ∈ C.pool (insert δ δ) := mem_pool.mpr ((mem_pool.mp hu).mono hsub)
  refine ⟨ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hwf⟩,
    I₁.le_iff.mpr ⟨ha, mem_pool.mpr hwf, ha, hup, B.le_refl a ha,
      I₁.extends_of_subset ha hwf (mem_pool.mp hup) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h)⟩⟩

/-- Extending `(a, u)` by `(b, insert (δ, e) v₀)` given `(b, v₀) ≤ (a, restrict u δ)`
and `PairTest` at `δ` when `δ ∈ dom u`. -/
theorem le_insert_of_pairTest_iet {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {δ f f' : ZFSet.{u}}
    (I₀ : PairIter C B f δ) (I₁ : PairIter C B f' (insert δ δ))
    (hδ : δ ∈ C.κ)
    (hres : ∀ l ∈ δ, apply f' l = apply f l)
    {b v₀ a u e : ZFSet.{u}}
    (hb : b ∈ B.P) (hv₀ : v₀ ∈ C.pool δ) (ha : a ∈ B.P) (hu : u ∈ C.pool (insert δ δ))
    (he : e ∈ entries M.carrier true)
    (hle0 : I₀.poset.Le (ZFSet.pair b v₀) (ZFSet.pair a (restrict u δ)))
    (hpt : δ ∈ dom u → PairTest f' δ b v₀ e (apply u δ)) :
    I₁.poset.Le (ZFSet.pair b (insert (ZFSet.pair δ e) v₀)) (ZFSet.pair a u) := by
  have hv1 := PairStageData.valid_insert_entry_pub hδ (mem_pool.mp hv₀) he
  have huv := mem_pool.mp hu
  have hv0v := mem_pool.mp hv₀
  have h1 := I₀.le_iff.mp hle0
  have hdom_u : dom u ⊆ dom (insert (ZFSet.pair δ e) v₀) := fun l hl ↦ by
    rcases ZFSet.mem_insert_iff.mp (huv.bound hl) with rfl | hld
    · exact mem_dom.mpr ⟨e, ZFSet.mem_insert _ _⟩
    · have hlu0 : l ∈ dom (restrict u δ) := by
        obtain ⟨y, hy⟩ := mem_dom.mp hl
        exact mem_dom.mpr ⟨y, pair_mem_restrict.mpr ⟨hy, hld⟩⟩
      obtain ⟨y, hy⟩ := mem_dom.mp (h1.2.2.2.2.2.1 hlu0)
      exact mem_dom.mpr ⟨y, ZFSet.mem_insert_of_mem _ hy⟩
  have htests : ∀ l ∈ dom u,
      PairTest f' l b (restrict (insert (ZFSet.pair δ e) v₀) l)
        (apply (insert (ZFSet.pair δ e) v₀) l) (apply u l) := fun l hl ↦ by
    rcases ZFSet.mem_insert_iff.mp (huv.bound hl) with rfl | hld
    · have hr_self : restrict (insert (ZFSet.pair l e) v₀) l = v₀ := by
        refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
        · obtain ⟨hz1, j, hj, v, heq⟩ := mem_restrict.mp hz
          rcases ZFSet.mem_insert_iff.mp hz1 with h | h
          · exact (ZFSet.mem_irrefl l ((ZFSet.pair_inj.mp (heq.symm.trans h)).1 ▸ hj)).elim
          · exact h
        · obtain ⟨j, v, rfl⟩ := hv0v.fn.1 z hz
          exact mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hz, j,
            hv0v.bound (mem_dom.mpr ⟨v, hz⟩), v, rfl⟩
      have ha_self : apply (insert (ZFSet.pair l e) v₀) l = e :=
        apply_eq_of_mem hv1.fn (ZFSet.mem_insert _ _)
      rw [hr_self, ha_self]; exact hpt hl
    · have hlu0 : l ∈ dom (restrict u δ) := by
        obtain ⟨y, hy⟩ := mem_dom.mp hl
        exact mem_dom.mpr ⟨y, pair_mem_restrict.mpr ⟨hy, hld⟩⟩
      have hlv0 : l ∈ dom v₀ := h1.2.2.2.2.2.1 hlu0
      have hpt0 := h1.2.2.2.2.2.2 l hlu0
      have hr_lt : restrict (insert (ZFSet.pair δ e) v₀) l = restrict v₀ l := by
        refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
        · obtain ⟨hz1, j, hj, v, heq⟩ := mem_restrict.mp hz
          rcases ZFSet.mem_insert_iff.mp hz1 with h | h
          · exact (ZFSet.mem_irrefl δ
              (I₀.ord.isTransitive l hld ((ZFSet.pair_inj.mp (heq.symm.trans h)).1 ▸ hj))).elim
          · exact mem_restrict.mpr ⟨h, j, hj, v, heq⟩
        · obtain ⟨hz1, j, hj, v, heq⟩ := mem_restrict.mp hz
          exact mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hz1, j, hj, v, heq⟩
      have ha_v : apply (insert (ZFSet.pair δ e) v₀) l = apply v₀ l :=
        apply_eq_of_mem hv1.fn
          (ZFSet.mem_insert_of_mem _ (pair_apply_mem hv0v.fn hlv0))
      have ha_u : apply (restrict u δ) l = apply u l :=
        apply_eq_of_mem (huv.cut I₀.mem).fn
          (pair_mem_restrict.mpr ⟨pair_apply_mem huv.fn hl, hld⟩)
      rw [hr_lt, ha_v, ← ha_u]
      simpa only [PairTest, hres l hld] using hpt0
  exact I₁.le_iff.mpr ⟨hb, mem_pool.mpr hv1, ha, hu, h1.2.2.2.2.1, hdom_u, htests⟩

/-- Helper: `val_map` for `entries s.middle.carrier true` in a `normPoset` extension. -/
theorem exists_val_map_norm {P : ForcingPoset s.middle.carrier} {X : ZFSet.{u}}
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hXm : X ∈ s.middle.carrier) (hXf : ZFSet.IsFunc (entries s.middle.carrier true)
      (CaptureBranch.pool s.middle.carrier (normPoset P).P) X) :
    ∃ ev ∈ (s.middle.extend P hG).carrier,
      IsFunction ev ∧
      ∀ e ∈ entries s.middle.carrier true,
        apply ev e = val (normFilter P G) (apply X e) := by
  have hEq : (s.middle.extend (normPoset P) (normFilter_generic hG)).carrier =
      (s.middle.extend P hG).carrier := genericExtension_normFilter_eq hG
  obtain ⟨ev, hevm, hevf, hevp⟩ := exists_val_map_in_ext P hG
    (entries_mem true) hXm fun e he ↦
      CaptureBranch.pool_name (P := normPoset P) (normPoset_one P) (apply_mem_codomain hXf he)
  exact ⟨ev, hEq ▸ hevm, hevf, fun e he ↦ apply_eq_of_mem hevf (hevp e he)⟩

/-! ### 2. Two-step decomposition `M[G'] = M[G][K]` for Case 1 `S` -/

/-- Helper: `def_normElem_eq` inside `s.middle.carrier`. -/
private theorem def_normElem_iet (one : ZFSet.{u}) (hone : one ∈ s.middle.carrier) :
    Definable2 s.middle.carrier fun x p ↦ x = normElem one p := by
  have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
  have hsing : Definable2 s.middle.carrier fun x p ↦
      ∀ z ∈ s.middle.carrier, z ∈ x ↔ z = p := by zfdef
  have hd : Definable2 s.middle.carrier fun x p ↦
      (p = one ∧ x = ∅) ∨ (p ≠ one ∧ ∀ z ∈ s.middle.carrier, z ∈ x ↔ z = p) := by
    zfdef [hsing]
  exact hd.of_iff fun ρ hρ ↦ by
    have hs_iff : (∀ z ∈ s.middle.carrier, z ∈ ρ 0 ↔ z = ρ 1) ↔ ρ 0 = {ρ 1} := by
      constructor
      · intro h; refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ s.middle.carrier
        · rw [ZFSet.mem_singleton]; exact h z hz
        · exact ⟨fun hm ↦ (hz (TransitiveModel.trans (hρ 0) hm)).elim,
            fun hm ↦ (hz ((ZFSet.mem_singleton.mp hm) ▸ hρ 1)).elim⟩
      · intro he z _; rw [he, ZFSet.mem_singleton]
    change (_ ∨ _) ↔ ρ 0 = normElem one (ρ 1)
    unfold normElem
    by_cases h1 : ρ 1 = one
    · simp [h1]
    · simp [h1, hs_iff]

/-- Helper: `PairTest` membership of `p ∈ (S.iters n).poset.P` yields
inclusion of interpreted tree regions in any `normFilter` extension containing `p`. -/
private theorem tree_sub_of_pairTest {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)} {U X : ℕ → ZFSet.{u}}
    (H : ∀ n, CaptureBranch.Table (normPoset (S.iters n).poset) (U n) (X n))
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (X n) true)
    (n : ℕ) {G : Set ZFSet.{u}} (hG : IsGeneric (S.iters n).poset G)
    {a u e e' : ZFSet.{u}} (ha : a ∈ (extraZeroLift s c n).P) (hu : u ∈ s.base.pool δ)
    (he : e ∈ entries s.middle.carrier true) (he' : e' ∈ entries s.middle.carrier true)
    (hGmem : ZFSet.pair a u ∈ G) (hpt : PairTest (S'.books n) δ a u e e') :
    val (normFilter (S.iters n).poset G) (apply (X n) e) ⊆
      val (normFilter (S.iters n).poset G) (apply (X n) e') := by
  have hnp := mem_normDom (P := (S.iters n).poset) |>.mpr
    ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, rfl⟩
  exact ((H n).row_iff hnp he he').mp ((htest_iff n a ha u hu e he e' he').mp hpt)
    _ (normFilter_generic hG) ⟨ZFSet.pair a u, hGmem, rfl⟩

set_option linter.longDeclaration false in
/-- Two-step forcing decomposition for a Case 1 Souslin-tree (`S`) successor step:
every generic `G'` of `(S'.iters n).poset` splits into the restricted generic `G`
of `(S.iters n).poset` and the tree generic `K` of `(H n).tree.poset hG_norm`,
with `s.middle[G'] = s.middle[G][K]` and `FixedCounts s.middle[G] s.middle[G']`. -/
theorem pair_tree_extension {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)} {U X : ℕ → ZFSet.{u}}
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ n, restrict (S'.books n) δ = restrict (S.books n) δ)
    (H : ∀ n, CaptureBranch.Table (normPoset (S.iters n).poset) (U n) (X n))
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (X n) true)
    (n : ℕ) {G' : Set ZFSet.{u}} (hG' : IsGeneric (S'.iters n).poset G') :
    ∃ (hG : IsGeneric (S.iters n).poset { p | p ∈ (S.iters n).poset.P ∧ p ∈ G' }),
      let hGn := normFilter_generic hG
      let K : Set ZFSet.{u} :=
        { R | R ∈ ((H n).tree.poset hGn).P ∧
          ∃ a u, ZFSet.pair a u ∈ G' ∧ δ ∈ dom u ∧
            val (normFilter (S.iters n).poset { p | p ∈ (S.iters n).poset.P ∧ p ∈ G' })
              (apply (X n) (apply u δ)) ⊆ R }
      ∃ (hK : IsGeneric ((H n).tree.poset hGn) K),
        (s.middle.extend (S'.iters n).poset hG').carrier =
          ((s.middle.extend (normPoset (S.iters n).poset) hGn).extend
            ((H n).tree.poset hGn) hK).carrier ∧
        FixedCounts (s.middle.extend (S.iters n).poset hG).carrier
          (s.middle.extend (S'.iters n).poset hG').carrier := by
  have hlt_eq : ∀ l ∈ δ, apply (S'.books n) l = apply (S.books n) l := fun l hl ↦ by
    have hm := pair_apply_mem (S.iters n).fn ((S.iters n).domain hl)
    have h2 : ZFSet.pair l (apply (S.books n) l) ∈ restrict (S'.books n) δ := by
      rw [hres n]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
    exact apply_eq_of_mem (S'.iters n).fn (mem_restrict.mp h2).1
  obtain ⟨hG, hsubWV⟩ := pair_succ_proj_generic (S.iters n) (S'.iters n) (hres n) hG'
  let G : Set ZFSet.{u} := { p | p ∈ (S.iters n).poset.P ∧ p ∈ G' }
  let hGn := normFilter_generic hG
  let W := (s.middle.extend (normPoset (S.iters n).poset) hGn).carrier
  let V := (s.middle.extend (S'.iters n).poset hG').carrier
  let T := (H n).tree.poset hGn
  have hEqN : W = (s.middle.extend (S.iters n).poset hG).carrier :=
    genericExtension_normFilter_eq hG
  have hsubWV' : W ⊆ V := hEqN ▸ hsubWV
  let K : Set ZFSet.{u} :=
    { R | R ∈ T.P ∧ ∃ a u, ZFSet.pair a u ∈ G' ∧ δ ∈ dom u ∧
      val (normFilter (S.iters n).poset G) (apply (X n) (apply u δ)) ⊆ R }
  have hδM : δ ∈ s.middle.carrier := s.middle.model.trans s.base.sys.coords hδ
  have hG_of_G' : ∀ {a u}, ZFSet.pair a u ∈ G' →
      a ∈ (extraZeroLift s c n).P ∧ restrict u δ ∈ s.base.pool δ ∧
      ZFSet.pair a (restrict u δ) ∈ G := fun {a u} hmem ↦ by
    obtain ⟨ha, hu⟩ := ZFSet.pair_mem_prod.mp (hG'.subset hmem)
    have hur : restrict u δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)
    have hle : (S'.iters n).poset.Le (ZFSet.pair a u) (ZFSet.pair a (restrict u δ)) :=
      (S'.iters n).le_iff.mpr ⟨ha, hu, ha,
        mem_pool.mpr ((mem_pool.mp hur).mono (fun _ h ↦ ZFSet.mem_insert_of_mem _ h)),
        (extraZeroLift s c n).le_refl a ha,
        (S'.iters n).extends_of_subset ha (mem_pool.mp hu)
          ((mem_pool.mp hur).mono (fun _ h ↦ ZFSet.mem_insert_of_mem _ h))
          (fun _ h ↦ (mem_restrict.mp h).1)⟩
    have hrG' := hG'.upward hmem
      (ZFSet.pair_mem_prod.mpr ⟨ha,
        mem_pool.mpr ((mem_pool.mp hur).mono (fun _ h ↦ ZFSet.mem_insert_of_mem _ h))⟩) hle
    exact ⟨ha, hur, ZFSet.pair_mem_prod.mpr ⟨ha, hur⟩, hrG'⟩
  have h0_al : (∅ : ZFSet.{u}) ∈ aleph1In s.middle.carrier := by
    have hz := ((H n).tree.system hGn).levels.zero
    rwa [((H n).tree.system hGn).height, ccc_aleph1In_eq s.middle _ (H n).tree.ccc hGn] at hz
  have h0e : ZFSet.pair (∅ : ZFSet.{u}) ∅ ∈ entries s.middle.carrier true :=
    ZFSet.pair_mem_prod.mpr ⟨h0_al, h0_al⟩
  -- Nonemptiness of `K`: `δ ∈ dom u` is dense in `(S'.iters n).poset`.
  have hK_one : T.one ∈ K := by
    let D := ZFSet.sep (fun p ↦ ∃ a ∈ (extraZeroLift s c n).P,
      ∃ u ∈ s.base.pool (insert δ δ), p = ZFSet.pair a u ∧ δ ∈ dom u) (S'.iters n).poset.P
    have hDm : D ∈ s.middle.carrier := by
      have _ := (extraZeroLift s c n).P_mem
      have _ := s.base.pool_mem (S'.iters n).mem
      have _ := hδM
      have hd : Definable1 s.middle.carrier fun p ↦
          ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool (insert δ δ),
            p = ZFSet.pair a u ∧ ∃ y ∈ s.middle.carrier, ZFSet.pair δ y ∈ u := by zfdef
      exact sep_mem_of_definable (hd.of_iff fun _ _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦ exists_congr fun u ↦
        and_congr_right fun hu ↦ and_congr_right fun _ ↦
          ⟨fun ⟨y, _, hy⟩ ↦ mem_dom.mpr ⟨y, hy⟩,
           fun h ↦ by
             obtain ⟨y, hy⟩ := mem_dom.mp h
             exact ⟨y, TransitiveModel.trans
               (ran_mem (TransitiveModel.trans (s.base.pool_mem (S'.iters n).mem) hu))
               (mem_ran.mpr ⟨δ, hy⟩), hy⟩⟩) (S'.iters n).poset.P_mem
    have hDd : (S'.iters n).poset.IsDense D := fun p hp ↦ by
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
      by_cases hδu : δ ∈ dom u
      · exact ⟨ZFSet.pair a u, ZFSet.mem_sep.mpr ⟨hp, a, ha, u, hu, rfl, hδu⟩,
          (S'.iters n).poset.le_refl _ hp⟩
      · have hur : restrict u δ ∈ s.base.pool δ :=
          mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)
        have hup_eq : restrict u δ = u := ZFSet.ext fun z ↦
          ⟨fun h ↦ (mem_restrict.mp h).1, fun h ↦ by
            obtain ⟨l, v, rfl⟩ := (mem_pool.mp hu).fn.1 z h
            rcases ZFSet.mem_insert_iff.mp ((mem_pool.mp hu).bound (mem_dom.mpr ⟨v, h⟩)) with
              rfl | hld
            · exact (hδu (mem_dom.mpr ⟨v, h⟩)).elim
            · exact mem_restrict.mpr ⟨h, l, hld, v, rfl⟩⟩
        obtain ⟨hp1, hle⟩ := le_insert_entry_iet (S'.iters n) hδ ha hur h0e
        rw [hup_eq] at hp1 hle
        exact ⟨_, ZFSet.mem_sep.mpr ⟨hp1, a, ha, insert (ZFSet.pair δ (ZFSet.pair ∅ ∅)) u,
            (ZFSet.pair_mem_prod.mp hp1).2, rfl,
            mem_dom.mpr ⟨ZFSet.pair ∅ ∅, ZFSet.mem_insert _ _⟩⟩, hle⟩
    obtain ⟨p, hpG', hpD⟩ := hG'.meets_dense D hDm hDd
    obtain ⟨_, a, ha, u, hu, rfl, hδu⟩ := ZFSet.mem_sep.mp hpD
    have heu : apply u δ ∈ entries s.middle.carrier true :=
      (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
    exact ⟨T.one_mem_P, a, u, hpG', hδu,
      ((mem_order ((H n).tree.system hGn).levels).mp ((H n).condition hGn heu)).2.1⟩
  -- `K` is a filter meeting every dense set in `W`.
  have hK : IsGeneric T K := by
    refine ⟨⟨fun _ hR ↦ hR.1, hK_one, ?_, ?_⟩, fun D hDW hDd ↦ ?_⟩
    · rintro R₁ R₂ ⟨_, a, u, hau, hδu, hsub⟩ hR₂ hle
      exact ⟨hR₂, a, u, hau, hδu,
        hsub.trans ((CaptureBranch.le_order ((H n).tree.data _ hGn).system.levels).mp hle).2.2⟩
    · rintro R₁ R₂ ⟨hR₁, a₁, u₁, h1, hδ1, hs1⟩ ⟨hR₂, a₂, u₂, h2, hδ2, hs2⟩
      obtain ⟨q, hqG', hq1, hq2⟩ := hG'.directed h1 h2
      obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hG'.subset hqG')
      obtain ⟨_, hvr, hqG⟩ := hG_of_G' hqG'
      have h1e := ((S'.iters n).le_iff.mp hq1).2.2.2.2.2
      have h2e := ((S'.iters n).le_iff.mp hq2).2.2.2.2.2
      have hδv : δ ∈ dom v := h1e.1 hδ1
      have hpt1 := h1e.2 δ hδ1
      have hpt2 := h2e.2 δ hδ2
      have hev := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hv).sub
        (pair_apply_mem (mem_pool.mp hv).fn hδv))).2
      have he1 := (ZFSet.pair_mem_prod.mp ((mem_pool.mp (ZFSet.pair_mem_prod.mp
        (hG'.subset h1)).2).sub (pair_apply_mem (mem_pool.mp (ZFSet.pair_mem_prod.mp
          (hG'.subset h1)).2).fn hδ1))).2
      have he2 := (ZFSet.pair_mem_prod.mp ((mem_pool.mp (ZFSet.pair_mem_prod.mp
        (hG'.subset h2)).2).sub (pair_apply_mem (mem_pool.mp (ZFSet.pair_mem_prod.mp
          (hG'.subset h2)).2).fn hδ2))).2
      have hsub1 := (tree_sub_of_pairTest H htest_iff n hG hb hvr hev he1 hqG hpt1).trans hs1
      have hsub2 := (tree_sub_of_pairTest H htest_iff n hG hb hvr hev he2 hqG hpt2).trans hs2
      have hRv := (H n).condition hGn hev
      exact ⟨_, ⟨hRv, b, v, hqG', hδv, fun _ h ↦ h⟩,
        (CaptureBranch.le_order ((H n).tree.data _ hGn).system.levels).mpr ⟨hRv, hR₁, hsub1⟩,
        (CaptureBranch.le_order ((H n).tree.data _ hGn).system.levels).mpr ⟨hRv, hR₂, hsub2⟩⟩
    · -- `D ∈ W = M[G_norm]` is dense in `T`: build a dense set `E_D ∈ M` in `(S'.iters n).poset`.
      obtain ⟨τ, hτm, hτn, hτv⟩ := hDW
      let PN := normPoset (S.iters n).poset
      have hreq_def : ∃ φ : ZFFormula, ∀ (U_m : Set ZFSet.{u}) [TransitiveModel U_m]
          (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ U_m) →
          (Realize U_m φ ρ ↔ ∀ R ∈ regions U_m (aleph1In U_m) (apply (ρ 1) (aleph1In U_m)),
            ∃ R' ∈ ρ 0, R' ∈ regions U_m (aleph1In U_m) (apply (ρ 1) (aleph1In U_m)) ∧
              R' ⊆ R) := by
        let req : Requirement.{u} :=
          { test := fun U_m _ τ U _ _ ↦
              ∀ R ∈ regions U_m (aleph1In U_m) (apply U (aleph1In U_m)),
                ∃ R' ∈ τ, R' ∈ regions U_m (aleph1In U_m) (apply U (aleph1In U_m)) ∧ R' ⊆ R
            uniform := by
              uform [CaptureBranch.Formula.conditions, CaptureFormula.Term.value] }
        exact req.uniform
      obtain ⟨φ_D, hφ_D⟩ := hreq_def
      let ρ_D : ℕ → ZFSet.{u} := fun | 0 => τ | _ => U n
      have hρm : ∀ i, ρ_D i ∈ s.middle.carrier := fun | 0 => hτm | _ + 1 => (H n).tree.mem
      have hρN : ∀ i, IsName PN.P (ρ_D i) :=
        fun | 0 => hτn | _ + 1 => (H n).tree.toName.isName
      have hreal_D : Realize (s.middle.extend PN hGn).carrier φ_D
          (val (normFilter (S.iters n).poset G) ∘ ρ_D) := by
        refine (hφ_D _ (val (normFilter (S.iters n).poset G) ∘ ρ_D) (fun i ↦
          show val (normFilter (S.iters n).poset G) (ρ_D i) ∈ (s.middle.extend PN hGn).carrier from
            ⟨ρ_D i, hρm i, hρN i, rfl⟩)).mpr ?_
        simp only [Function.comp_apply, ρ_D]
        intro R hR
        have hR' : R ∈ T.P := by
          rw [← ((H n).tree.system hGn).height] at hR; exact hR
        obtain ⟨R', hR'D, hle⟩ := hDd R hR'
        have hR'reg : R' ∈ regions (s.middle.extend PN hGn).carrier
            (aleph1In (s.middle.extend PN hGn).carrier)
            (apply (val (normFilter (S.iters n).poset G) (U n))
              (aleph1In (s.middle.extend PN hGn).carrier)) := by
          rw [← ((H n).tree.system hGn).height]; exact hle.mem_left
        exact ⟨R', hτv.symm ▸ hR'D, hR'reg,
          ((CaptureBranch.le_order ((H n).tree.data _ hGn).system.levels).mp hle).2.2⟩
      obtain ⟨p₀_n, hp₀nG, hf_D⟩ := (truth_lemma hGn φ_D hρm hρN).mp hreal_D
      obtain ⟨p₀, hp₀G, rfl⟩ := hp₀nG
      let E_D := ZFSet.sep (fun p ↦
        ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool (insert δ δ),
          p = ZFSet.pair a u ∧
          (¬ (S.iters n).poset.Compat (ZFSet.pair a (restrict u δ)) p₀ ∨
           ((S.iters n).poset.Le (ZFSet.pair a (restrict u δ)) p₀ ∧ δ ∈ dom u ∧
            ∃ e ∈ entries s.middle.carrier true, ZFSet.pair δ e ∈ u ∧
              ForcesMem PN (normElem (S.iters n).poset.one (ZFSet.pair a (restrict u δ)))
                (apply (X n) e) τ))) (S'.iters n).poset.P
      have hED_m : E_D ∈ s.middle.carrier := by
        have _ := (extraZeroLift s c n).P_mem
        have _ := s.base.pool_mem (S'.iters n).mem
        have _ := (S.iters n).poset.P_mem; have _ := (S.iters n).poset.le_mem
        have _ := entries_mem (V := s.middle.carrier) true
        have _ := (H n).mem
        have _ : p₀ ∈ s.middle.carrier :=
          TransitiveModel.trans (S.iters n).poset.P_mem (hG.subset hp₀G)
        have hne := def_normElem_iet (S.iters n).poset.one (S.iters n).poset.one_mem
        have hfm : Definable3 s.middle.carrier fun q σ t ↦ ForcesMem PN q σ t := by
          have hd := definable_forces PN (.mem 0 1)
          exact hd.of_iff fun _ _ ↦ by
            simp only [Forces]
        have hres_d : Definable2 s.middle.carrier fun ur u ↦ ur = restrict u δ := by
          have hd : Definable2 s.middle.carrier fun ur u ↦ ∀ z ∈ s.middle.carrier,
              z ∈ ur ↔ z ∈ u ∧ ∃ l ∈ δ, ∃ y ∈ s.middle.carrier, z = ZFSet.pair l y := by zfdef
          exact hd.of_iff fun ρ hρ ↦ by
            have hrm := restrict_mem (hρ 1) hδM
            dsimp only; rw [internal_ext (hρ 0) hrm]
            exact forall₂_congr fun z _ ↦ iff_congr Iff.rfl (by
              rw [mem_restrict]
              exact and_congr_right fun hzu ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
                exists_congr fun y ↦ ⟨fun ⟨_, he⟩ ↦ he, fun he ↦
                  ⟨TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨l, he ▸ hzu⟩), he⟩⟩)
        have hdom_d : Definable1 s.middle.carrier fun u ↦ δ ∈ dom u := by
          have hd : Definable1 s.middle.carrier fun u ↦
              ∃ y ∈ s.middle.carrier, ZFSet.pair δ y ∈ u := by zfdef
          exact hd.of_iff fun ρ hρ ↦
            ⟨fun ⟨y, _, hy⟩ ↦ mem_dom.mpr ⟨y, hy⟩,
             fun h ↦ by
               obtain ⟨y, hy⟩ := mem_dom.mp h
               exact ⟨y, TransitiveModel.trans (ran_mem (hρ 0)) (mem_ran.mpr ⟨δ, hy⟩), hy⟩⟩
        have hd_raw : Definable1 s.middle.carrier fun p ↦
            ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool (insert δ δ),
              p = ZFSet.pair a u ∧
              ∃ ur ∈ s.base.pool δ, ur = restrict u δ ∧
              (¬ (S.iters n).poset.Compat (ZFSet.pair a ur) p₀ ∨
               ((S.iters n).poset.Le (ZFSet.pair a ur) p₀ ∧ δ ∈ dom u ∧
                ∃ e ∈ entries s.middle.carrier true, ZFSet.pair δ e ∈ u ∧
                  ∃ q ∈ PN.P, q = normElem (S.iters n).poset.one (ZFSet.pair a ur) ∧
                    ∃ σ ∈ s.middle.carrier, σ = apply (X n) e ∧ ForcesMem PN q σ τ)) := by
          have _ := s.base.pool_mem (S.iters n).mem
          have _ := PN.P_mem
          zfdef [hres_d, hdom_d, hne, hfm, compat_def (S.iters n).poset,
            CapturePatterns.le_def (S.iters n).poset, def_app, app_mem]
        exact sep_mem_of_definable (hd_raw.of_iff fun _ _ ↦
          exists_congr fun a ↦ and_congr_right fun ha ↦
          exists_congr fun u ↦ and_congr_right fun hu ↦
          and_congr_right fun _ ↦ by
            have hur := mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)
            have hap : ZFSet.pair a (restrict u δ) ∈ (S.iters n).poset.P :=
              ZFSet.pair_mem_prod.mpr ⟨ha, hur⟩
            have hnm := mem_normDom.mpr ⟨ZFSet.pair a (restrict u δ), hap, rfl⟩
            exact ⟨fun ⟨ur, _, hreq, hr⟩ ↦ by
                subst hreq
                exact hr.imp id fun ⟨hle, hδu, e, he, hpe, _, _, hq, _, _, hσ, hfm'⟩ ↦
                  ⟨hle, hδu, e, he, hpe, by rwa [← hq, ← hσ]⟩,
              fun hr ↦ ⟨restrict u δ, hur, rfl,
                hr.imp id fun ⟨hle, hδu, e, he, hpe, hfm'⟩ ↦
                  ⟨hle, hδu, e, he, hpe, _, hnm, rfl, apply (X n) e,
                    TransitiveModel.trans
                      (CaptureBranch.pool_mem (normPoset (S.iters n).poset).P_mem)
                      (apply_mem_codomain (H n).indexes.1 he), rfl, hfm'⟩⟩⟩)
          (S'.iters n).poset.P_mem
      have hED_d : (S'.iters n).poset.IsDense E_D := fun p hp ↦ by
        obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
        have hur : restrict u δ ∈ s.base.pool δ :=
          mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)
        by_cases hc : (S.iters n).poset.Compat (ZFSet.pair a (restrict u δ)) p₀
        · obtain ⟨p₁, hp₁, hp₁u, hp₁0⟩ := hc
          obtain ⟨G₁, hG₁, hp₁G₁⟩ := exists_generic s.middle (S.iters n).poset hp₁
          have hG₁n := normFilter_generic hG₁
          have htr_D := (forces_iff_forall_generic s.middle PN φ_D
            (mem_normDom.mpr ⟨p₀, hG.subset hp₀G, rfl⟩) hρm hρN).mp hf_D
            _ hG₁n ⟨p₀, hG₁.upward hp₁G₁ (hG.subset hp₀G) hp₁0, rfl⟩
          have htr_D' := (hφ_D _ (val (normFilter (S.iters n).poset G₁) ∘ ρ_D) (fun i ↦
            show val (normFilter (S.iters n).poset G₁) (ρ_D i) ∈
                (s.middle.extend PN hG₁n).carrier from
              ⟨ρ_D i, hρm i, hρN i, rfl⟩)).mp htr_D
          simp only [Function.comp_apply, ρ_D] at htr_D'
          have hR_init : ∃ R ∈ regions (s.middle.extend PN hG₁n).carrier
              (aleph1In (s.middle.extend PN hG₁n).carrier)
              (apply (val (normFilter (S.iters n).poset G₁) (U n))
                (aleph1In (s.middle.extend PN hG₁n).carrier)),
              (δ ∈ dom u →
                R = val (normFilter (S.iters n).poset G₁) (apply (X n) (apply u δ))) := by
            by_cases hδu : δ ∈ dom u
            · have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
                (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
              exact ⟨val (normFilter (S.iters n).poset G₁) (apply (X n) (apply u δ)),
                by rw [← ((H n).tree.system hG₁n).height]; exact (H n).condition hG₁n heu,
                fun _ ↦ rfl⟩
            · exact ⟨nodes (aleph1In s.middle.carrier),
                by rw [← ((H n).tree.system hG₁n).height]
                   exact top_mem ((H n).tree.system hG₁n).levels,
                fun h ↦ (hδu h).elim⟩
          obtain ⟨R_init, hRi, hRi_eq⟩ := hR_init
          obtain ⟨R', hR'τ, hR'reg, hR'_sub⟩ := htr_D' R_init hRi
          have hR'P : R' ∈ ((H n).tree.poset hG₁n).P := by
            rw [← ((H n).tree.system hG₁n).height] at hR'reg; exact hR'reg
          obtain ⟨e', he', he'_val⟩ := (H n).entry hG₁n hR'P
          have hmem_τ := truth_mem hG₁n ((H n).name he').mem hτm ((H n).name he').isName hτn
          rw [he'_val] at hmem_τ
          obtain ⟨q₁, hq₁G, hf_mem⟩ := hmem_τ.mp hR'τ
          obtain ⟨r_mem, hr_memG, rfl⟩ := hq₁G
          obtain ⟨r_sub, hr_subG, hr_sub_row⟩ : ∃ r_s ∈ G₁,
              ∀ hδu : δ ∈ dom u,
                ZFSet.pair (normElem (S.iters n).poset.one r_s)
                  (ZFSet.pair e' (apply u δ)) ∈
                  row s.middle.carrier PN.P PN.le (X n) true := by
            by_cases hδu : δ ∈ dom u
            · have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
                (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
              have hsub_ev : val (normFilter (S.iters n).poset G₁) (apply (X n) e') ⊆
                  val (normFilter (S.iters n).poset G₁) (apply (X n) (apply u δ)) := by
                rw [he'_val, ← hRi_eq hδu]; exact hR'_sub
              obtain ⟨x_s, hx_sG, hx_row⟩ := ((H n).row_truth hG₁n he' heu).mp hsub_ev
              obtain ⟨r_s, hr_sG, rfl⟩ := hx_sG
              exact ⟨r_s, hr_sG, fun _ ↦ hx_row⟩
            · exact ⟨p₁, hp₁G₁, fun h ↦ (hδu h).elim⟩
          obtain ⟨r₁, hr₁G, hr₁a, hr₁b⟩ := hG₁.directed hp₁G₁ hr_memG
          obtain ⟨r₂, hr₂G, hr₂a, hr₂b⟩ := hG₁.directed hr₁G hr_subG
          obtain ⟨b, hb, v₀, hv₀, rfl⟩ := ZFSet.mem_prod.mp (hG₁.subset hr₂G)
          have hfm_b := ForcesMem.mono hf_mem
            ((normPoset_le (hG₁.subset hr₂G) (hG₁.subset hr_memG)).mpr (hr₂a.trans hr₁b))
          have hle_b := le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq
            hb hv₀ ha hu he' ((hr₂a.trans hr₁a).trans hp₁u)
            fun hδu ↦ by
              have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
                (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
              have hnb := mem_normDom.mpr ⟨ZFSet.pair b v₀, hG₁.subset hr₂G, rfl⟩
              have hns := mem_normDom.mpr ⟨r_sub, hG₁.subset hr_subG, rfl⟩
              refine (htest_iff n b hb v₀ hv₀ e' he' _ heu).mpr
                (((H n).row_iff hnb he' heu).mpr fun G₂ hG₂ hm ↦
                  ((H n).row_iff hns he' heu).mp (hr_sub_row hδu) G₂ hG₂
                    (hG₂.upward hm hns ((normPoset_le (hG₁.subset hr₂G)
                      (hG₁.subset hr_subG)).mpr hr₂b)))
          refine ⟨ZFSet.pair b (insert (ZFSet.pair δ e') v₀),
            ZFSet.mem_sep.mpr ⟨hle_b.mem_left, b, hb, _, (ZFSet.pair_mem_prod.mp hle_b.mem_left).2,
              rfl, .inr ⟨by rw [restrict_insert_self_iet hv₀]; exact (hr₂a.trans hr₁a).trans hp₁0,
                mem_dom.mpr ⟨e', ZFSet.mem_insert _ _⟩, e', he', ZFSet.mem_insert _ _,
                by rw [restrict_insert_self_iet hv₀]; exact hfm_b⟩⟩, hle_b⟩
        · exact ⟨ZFSet.pair a u, ZFSet.mem_sep.mpr ⟨hp, a, ha, u, hu, rfl, .inl hc⟩,
            (S'.iters n).poset.le_refl _ hp⟩
      obtain ⟨p, hpG', hpD⟩ := hG'.meets_dense E_D hED_m hED_d
      obtain ⟨_, a, ha, u, hu, rfl, hcase⟩ := ZFSet.mem_sep.mp hpD
      obtain ⟨_, hur, hprG⟩ := hG_of_G' hpG'
      rcases hcase with hnc | ⟨-, hδu, e, he, hpe, hfm⟩
      · obtain ⟨w, hwG, hw1, hw2⟩ := hG.directed hprG hp₀G
        exact (hnc ⟨w, hG.subset hwG, hw1, hw2⟩).elim
      · have heq_e : e = apply u δ := (apply_eq_of_mem (mem_pool.mp hu).fn hpe).symm
        subst heq_e
        have htr := truth_mem hGn ((H n).name he).mem hτm ((H n).name he).isName hτn
        rw [hτv] at htr
        have hR_in_D : val (normFilter (S.iters n).poset G) (apply (X n) (apply u δ)) ∈ D :=
          htr.mpr ⟨normElem (S.iters n).poset.one (ZFSet.pair a (restrict u δ)),
            ⟨ZFSet.pair a (restrict u δ), hprG, rfl⟩, hfm⟩
        exact ⟨_, ⟨(H n).condition hGn he, a, u, hpG', hδu, fun _ h ↦ h⟩, hR_in_D⟩
  have hExt_eq : V = ((s.middle.extend (normPoset (S.iters n).poset) hGn).extend T hK).carrier := by
    let WK := ((s.middle.extend (normPoset (S.iters n).poset) hGn).extend T hK).carrier
    refine Set.Subset.antisymm ?_ ?_
    · refine genericExtension_subset_of_mem (S'.iters n).poset hG'.subset ?_ ?_
      · exact (subset_genericExtension (normPoset (S.iters n).poset) hGn.one_mem).trans
          (subset_genericExtension T hK.one_mem)
      · have hK_in : genericSet T K ∈ WK := genericSet_mem_genericExtension T hK.toIsFilter
        have hG_in : genericSet (S.iters n).poset G ∈ WK :=
          subset_genericExtension T hK.one_mem
            (show genericSet (S.iters n).poset G ∈ W from
              hEqN.symm ▸ genericSet_mem_genericExtension (S.iters n).poset hG.toIsFilter)
        obtain ⟨ev, hevm, _, hevp⟩ := exists_val_map_norm hG (H n).mem (H n).indexes.1
        have hev_in : ev ∈ WK := subset_genericExtension T hK.one_mem
          (show ev ∈ W from hEqN.symm ▸ hevm)
        have heq_G' : genericSet (S'.iters n).poset G' =
            ZFSet.sep (fun p ↦ ∃ a ∈ (extraZeroLift s c n).P,
              ∃ u ∈ s.base.pool (insert δ δ), p = ZFSet.pair a u ∧
                ZFSet.pair a (restrict u δ) ∈ genericSet (S.iters n).poset G ∧
                (δ ∈ dom u → apply ev (apply u δ) ∈ genericSet T K))
              (S'.iters n).poset.P := by
          ext p; rw [mem_genericSet hG'.subset, ZFSet.mem_sep]
          constructor
          · intro hpG'
            obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hG'.subset hpG')
            obtain ⟨-, -, hprG⟩ := hG_of_G' hpG'
            refine ⟨hG'.subset hpG', a, ha, u, hu, rfl,
              (mem_genericSet hG.subset).mpr hprG, fun hδu ↦ ?_⟩
            have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
              (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
            rw [hevp _ heu, mem_genericSet hK.subset]
            exact ⟨(H n).condition hGn heu, a, u, hpG', hδu, fun _ h ↦ h⟩
          · rintro ⟨hpP, a, ha, u, hu, rfl, hprG, hhit⟩
            rw [mem_genericSet hG.subset] at hprG
            let D_dec := ZFSet.sep (fun q ↦
              (S'.iters n).poset.Le q (ZFSet.pair a u) ∨
              ¬ (S'.iters n).poset.Compat q (ZFSet.pair a u)) (S'.iters n).poset.P
            have hDd_m : D_dec ∈ s.middle.carrier := by
              have _ : ZFSet.pair a u ∈ s.middle.carrier :=
                TransitiveModel.trans (S'.iters n).poset.P_mem hpP
              have _ := (S'.iters n).poset.P_mem; have _ := (S'.iters n).poset.le_mem
              exact sep_mem_of_definable
                (by zfdef [CapturePatterns.le_def (S'.iters n).poset,
                  compat_def (S'.iters n).poset]) (S'.iters n).poset.P_mem
            have hDd_d : (S'.iters n).poset.IsDense D_dec := fun q hq ↦ by
              by_cases hc : (S'.iters n).poset.Compat q (ZFSet.pair a u)
              · obtain ⟨w, hw, hwq, hwa⟩ := hc
                exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inl hwa⟩, hwq⟩
              · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr hc⟩, (S'.iters n).poset.le_refl q hq⟩
            obtain ⟨q, hqG', hqD⟩ := hG'.meets_dense D_dec hDd_m hDd_d
            rcases (ZFSet.mem_sep.mp hqD).2 with hle | hnc
            · exact hG'.upward hqG' hpP hle
            · exfalso
              by_cases hδu : δ ∈ dom u
              · have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
                  (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
                have hR_in := hhit hδu
                rw [hevp _ heu, mem_genericSet hK.subset] at hR_in
                obtain ⟨_, a₁, u₁, h1G', hδ1, hsub1⟩ := hR_in
                obtain ⟨q₁, hq₁G', hq₁q, hq₁1⟩ := hG'.directed hqG' h1G'
                obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hG'.subset hq₁G')
                obtain ⟨_, hvr, hq₁G⟩ := hG_of_G' hq₁G'
                obtain ⟨r, hrG, hr1, hr2⟩ := hG.directed hq₁G hprG
                obtain ⟨c₀, hc₀, w₀, hw₀, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hrG)
                have hδv := ((S'.iters n).le_iff.mp hq₁1).2.2.2.2.2.1 hδ1
                have hpt1 := ((S'.iters n).le_iff.mp hq₁1).2.2.2.2.2.2 δ hδ1
                have hev_m := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hv).sub
                  (pair_apply_mem (mem_pool.mp hv).fn hδv))).2
                have he1_m := (ZFSet.pair_mem_prod.mp ((mem_pool.mp (ZFSet.pair_mem_prod.mp
                  (hG'.subset h1G')).2).sub (pair_apply_mem (mem_pool.mp (ZFSet.pair_mem_prod.mp
                    (hG'.subset h1G')).2).fn hδ1))).2
                have hsub_vu := (tree_sub_of_pairTest H htest_iff n hG hb hvr hev_m he1_m
                  hq₁G hpt1).trans hsub1
                obtain ⟨x_pt, hx_ptG, hx_row⟩ := ((H n).row_truth hGn hev_m heu).mp hsub_vu
                obtain ⟨p_r, hp_rG, rfl⟩ := hx_ptG
                obtain ⟨r', hr'G, hr'1, hr'2⟩ := hG.directed hrG hp_rG
                obtain ⟨d, hd, w, hw, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hr'G)
                have hpt_du : PairTest (S'.books n) δ d w (apply v δ) (apply u δ) :=
                  (htest_iff n d hd w hw _ hev_m _ heu).mpr
                    (((H n).row_iff (mem_normDom.mpr ⟨_, hG.subset hr'G, rfl⟩) hev_m heu).mpr
                      fun G₁ hG₁ hm ↦
                        ((H n).row_iff (mem_normDom.mpr ⟨_, hG.subset hp_rG, rfl⟩) hev_m heu).mp
                          hx_row G₁ hG₁
                          (hG₁.upward hm (mem_normDom.mpr ⟨_, hG.subset hp_rG, rfl⟩)
                            ((normPoset_le (hG.subset hr'G) (hG.subset hp_rG)).mpr hr'2)))
                have hle_du : (S'.iters n).poset.Le
                    (ZFSet.pair d (insert (ZFSet.pair δ (apply v δ)) w)) (ZFSet.pair a u) :=
                  le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq
                    hd hw ha hu hev_m ((hr'1.trans hr2)) (fun _ ↦ hpt_du)
                have hpt_dv : PairTest (S'.books n) δ d w (apply v δ) (apply v δ) :=
                  (htest_iff n d hd w hw _ hev_m _ hev_m).mpr
                    (((H n).row_iff (mem_normDom.mpr ⟨_, hG.subset hr'G, rfl⟩) hev_m hev_m).mpr
                      fun _ _ _ _ hx ↦ hx)
                have hle_dv : (S'.iters n).poset.Le
                    (ZFSet.pair d (insert (ZFSet.pair δ (apply v δ)) w)) (ZFSet.pair b v) :=
                  le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq
                    hd hw hb hv hev_m (hr'1.trans hr1) (fun _ ↦ hpt_dv)
                exact hnc ⟨_, hle_du.mem_left, hle_dv.trans hq₁q, hle_du⟩
              · obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hG'.subset hqG')
                obtain ⟨r, hrG, hrq, hru⟩ := hG.directed (hG_of_G' hqG').2.2 hprG
                obtain ⟨d, hd, w, hw, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hrG)
                have he_ch : ∃ e ∈ entries s.middle.carrier true,
                    (δ ∈ dom v → PairTest (S'.books n) δ d w e (apply v δ)) := by
                  by_cases hδv : δ ∈ dom v
                  · have hev_m := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hv).sub
                      (pair_apply_mem (mem_pool.mp hv).fn hδv))).2
                    refine ⟨apply v δ, hev_m, fun _ ↦
                      (htest_iff n d hd w hw _ hev_m _ hev_m).mpr
                        (((H n).row_iff (mem_normDom.mpr ⟨_, hG.subset hrG, rfl⟩)
                          hev_m hev_m).mpr fun _ _ _ _ hx ↦ hx)⟩
                  · exact ⟨ZFSet.pair ∅ ∅, h0e, fun h ↦ (hδv h).elim⟩
                obtain ⟨e, he, hpt_v⟩ := he_ch
                have hle_dv := le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq
                  hd hw hb hv he hrq hpt_v
                have hle_du := le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq
                  hd hw ha hu he hru (fun h ↦ (hδu h).elim)
                exact hnc ⟨_, hle_du.mem_left, hle_dv, hle_du⟩
        rw [heq_G']
        have hPm : (S'.iters n).poset.P ∈ WK :=
          subset_genericExtension _ hK.one_mem
            (subset_genericExtension _ hGn.one_mem (S'.iters n).poset.P_mem)
        have hBPm : (extraZeroLift s c n).P ∈ WK :=
          subset_genericExtension _ hK.one_mem
            (subset_genericExtension _ hGn.one_mem (extraZeroLift s c n).P_mem)
        have hpoolm : s.base.pool (insert δ δ) ∈ WK :=
          subset_genericExtension _ hK.one_mem
            (subset_genericExtension _ hGn.one_mem (s.base.pool_mem (S'.iters n).mem))
        have hδWK : δ ∈ WK :=
          subset_genericExtension _ hK.one_mem (subset_genericExtension _ hGn.one_mem hδM)
        have hres_d : Definable2 WK fun ur u ↦ ur = restrict u δ := by
          let : TransitiveModel WK :=
            ((s.middle.extend (normPoset (S.iters n).poset) hGn).extend T hK).model
          have hd : Definable2 WK fun ur u ↦ ∀ z ∈ WK,
              z ∈ ur ↔ z ∈ u ∧ ∃ l ∈ δ, ∃ y ∈ WK, z = ZFSet.pair l y := by zfdef
          refine hd.of_iff fun ρ hρ ↦ ?_
          have hrm := restrict_mem (hρ 1) hδWK
          dsimp only; rw [internal_ext (hρ 0) hrm]
          exact forall₂_congr fun z _ ↦ iff_congr Iff.rfl (by
            rw [mem_restrict]
            exact and_congr_right fun hzu ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
              exists_congr fun y ↦ ⟨fun ⟨_, he⟩ ↦ he, fun he ↦
                ⟨TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨l, he ▸ hzu⟩), he⟩⟩)
        have hdom_d : Definable1 WK fun u ↦ δ ∈ dom u := by
          let : TransitiveModel WK :=
            ((s.middle.extend (normPoset (S.iters n).poset) hGn).extend T hK).model
          have hd : Definable1 WK fun u ↦ ∃ y ∈ WK, ZFSet.pair δ y ∈ u := by zfdef
          exact hd.of_iff fun ρ hρ ↦
            ⟨fun ⟨y, _, hy⟩ ↦ mem_dom.mpr ⟨y, hy⟩,
             fun h ↦ by
               obtain ⟨y, hy⟩ := mem_dom.mp h
               exact ⟨y, TransitiveModel.trans (ran_mem (hρ 0)) (mem_ran.mpr ⟨δ, hy⟩), hy⟩⟩
        have hdef : Definable1 WK fun p ↦ ∃ a ∈ (extraZeroLift s c n).P,
            ∃ u ∈ s.base.pool (insert δ δ), p = ZFSet.pair a u ∧
              (∃ ur ∈ WK, ur = restrict u δ ∧ ZFSet.pair a ur ∈ genericSet (S.iters n).poset G) ∧
              (δ ∈ dom u → apply ev (apply u δ) ∈ genericSet T K) := by
          let : TransitiveModel WK :=
            ((s.middle.extend (normPoset (S.iters n).poset) hGn).extend T hK).model
          zfdef [hres_d, hdom_d, def_app, app_mem]
        exact sep_mem_of_definable (hdef.of_iff fun _ _ ↦
          exists_congr fun a ↦ and_congr_right fun _ ↦
          exists_congr fun u ↦ and_congr_right fun hu ↦
          and_congr_right fun _ ↦ and_congr_left fun _ ↦
            ⟨fun ⟨ur, _, hreq, hm⟩ ↦ hreq ▸ hm,
             fun hm ↦ ⟨restrict u δ, restrict_mem (TransitiveModel.trans hpoolm hu) hδWK,
               rfl, hm⟩⟩) hPm
    · refine genericExtension_subset_of_mem T hK.subset hsubWV' ?_
      obtain ⟨ev, hevm, _, hevp⟩ := exists_val_map_norm hG (H n).mem (H n).indexes.1
      have hG'_in : genericSet (S'.iters n).poset G' ∈ V :=
        genericSet_mem_genericExtension (S'.iters n).poset hG'.toIsFilter
      have hTPm : T.P ∈ V := hsubWV' T.P_mem
      have hBPm : (extraZeroLift s c n).P ∈ V :=
        subset_genericExtension _ hG'.one_mem (extraZeroLift s c n).P_mem
      have hpoolm : s.base.pool (insert δ δ) ∈ V :=
        subset_genericExtension _ hG'.one_mem (s.base.pool_mem (S'.iters n).mem)
      have hevV : ev ∈ V := hsubWV' (hEqN ▸ hevm)
      have hδV : δ ∈ V := subset_genericExtension _ hG'.one_mem hδM
      have hdom_d : Definable1 V fun u ↦ δ ∈ dom u := by
        have hd : Definable1 V fun u ↦ ∃ y ∈ V, ZFSet.pair δ y ∈ u := by zfdef
        exact hd.of_iff fun ρ hρ ↦
          ⟨fun ⟨y, _, hy⟩ ↦ mem_dom.mpr ⟨y, hy⟩,
           fun h ↦ by
             obtain ⟨y, hy⟩ := mem_dom.mp h
             exact ⟨y, TransitiveModel.trans (ran_mem (hρ 0)) (mem_ran.mpr ⟨δ, hy⟩), hy⟩⟩
      have heq_K : genericSet T K =
          ZFSet.sep (fun R ↦ ∃ a ∈ (extraZeroLift s c n).P,
            ∃ u ∈ s.base.pool (insert δ δ),
              ZFSet.pair a u ∈ genericSet (S'.iters n).poset G' ∧
              δ ∈ dom u ∧ apply ev (apply u δ) ⊆ R) T.P := by
        ext R; rw [mem_genericSet hK.subset, ZFSet.mem_sep]
        refine ⟨fun ⟨hRP, a, u, hau, hδu, hsub⟩ ↦ ?_,
          fun ⟨hRP, a, ha, u, hu, hau, hδu, hsub⟩ ↦ ?_⟩
        · obtain ⟨ha, hu⟩ := ZFSet.pair_mem_prod.mp (hG'.subset hau)
          have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
            (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
          exact ⟨hRP, a, ha, u, hu, (mem_genericSet hG'.subset).mpr hau, hδu,
            by rwa [hevp _ heu]⟩
        · have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
            (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
          exact ⟨hRP, a, u, (mem_genericSet hG'.subset).mp hau, hδu,
            by rwa [← hevp _ heu]⟩
      rw [heq_K]
      exact sep_mem_of_definable (by zfdef [hdom_d, def_app, app_mem]) hTPm
  refine ⟨hG, hK, hExt_eq, ?_⟩
  have hf := ((H n).tree.system hGn).fixed hK
  exact ⟨hsubWV, fun A hA Y hY hYA hYc ↦
    hEqN ▸ hf.old A (show A ∈ W from hEqN.symm ▸ hA) Y (hExt_eq ▸ hY) hYA (hExt_eq ▸ hYc)⟩

end TopologyByExample.Forcing.CaptureWideModels
