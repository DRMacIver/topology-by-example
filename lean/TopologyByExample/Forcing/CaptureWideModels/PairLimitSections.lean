/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.PairDirectLimit
public import TopologyByExample.Forcing.CaptureWideModels.WidePresent
public import TopologyByExample.Forcing.CaptureWideModels.PairInduced
public import TopologyByExample.Forcing.CaptureWideModels.PairLimitReduction
public import TopologyByExample.Forcing.CaptureWideModels.CoordRead
public import TopologyByExample.Forcing.CreatureQSet.Class

/-!
# Limit-stage `Sections` and `LocalizesIn` closures for `PairIter`

We supply the limit-stage trace and localization closures for
pattern-guided extra-vertex iterations `PairIter C B f δ`:

1. `PairIter.sections_omega2`: `CaptureTraces.Sections` at the final
   uncountable-cofinality limit `δ = aleph2In M.carrier`, directly via
   `PairIter.directSystem_generic_eq` and `limit_sections_uncountable_cof`.
2. `PairIter.localizes_in_omega2`: `LocalizesIn (widths M.carrier)
   (Bound M.carrier) M.carrier W` at `δ = aleph2In M.carrier` whenever every
   earlier stage satisfies `LocalizesIn` (every function `f ⊆ F` for a
   `BoundedIn` relation `F ∈ M.carrier` already lies in an earlier stage!).
3. `PairIter.sections_cf_omega`: `CaptureTraces.Sections` at a countable-
   cofinality limit cut via `CaptureTheta.limit_sections_countable_cof`.
4. `PairIter.localizes_in_of_stage_family`: countable union of ground lists
   from earlier cuts via `Localization.wide_union_of_lists`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureWide
open CaptureIteration CaptureIteration.Plan CaptureTheta CreatureQSet PartitionForcing

variable {M : CTM.{u}} {C : Plan M.carrier true}
  {B : ForcingPoset M.carrier} {δ f X : ZFSet.{u}} {G : Set ZFSet.{u}}

namespace PairIter

/-- Cast `Sections` across an equality of transitive models. -/
private theorem cast_sections {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
    (h : W₁ = W₂) (hs : CaptureTraces.Sections W₁ X) : CaptureTraces.Sections W₂ X := by
  subst h; exact hs

/-- Cast `LocalizesIn` across an equality of transitive models. -/
@[nolint unusedArguments]
private theorem cast_localizesIn {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
    {𝒲 : WidthClass M.carrier} {𝓑 : (ℕ → ℕ) → Prop}
    (h : W₁ = W₂) (hl : LocalizesIn 𝒲 𝓑 M.carrier W₁) :
    LocalizesIn 𝒲 𝓑 M.carrier W₂ := by
  subst h; exact hl

/-- Cast Borel membership across an equality of transitive models. -/
private theorem cast_borel {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
    {k A : ZFSet.{u}} (h : W₁ = W₂) :
    A ∈ borel W₁ X k ↔ A ∈ borel W₂ X k := by
  subst h; rfl

/-- Extract the generic-extension carrier equality between `(I.directSystem h0).stage k hk`
and `(I.stage k hk).poset` under `PairIter.directSystem_generic_eq`. -/
private theorem stage_carrier_eq (I : PairIter C B f δ)
    (h0 : (∅ : ZFSet.{u}) ∈ δ) (hG : IsGeneric I.poset G)
    {k : ZFSet.{u}} (hk : k ∈ δ)
    (hG' : IsGeneric (I.directSystem h0).poset (PairIter.toDS I h0 G))
    (hst : (I.directSystem h0).stageFilter k hk (PairIter.toDS I h0 G) =
      { x ∈ ZFSet.prod B.P (C.pool k) | x ∈ G }) :
    (M.extend ((I.directSystem h0).stage k hk)
      ((I.directSystem h0).stage_generic k hk hG')).carrier =
    (M.extend (I.stage k hk).poset
      (I.projFilter_generic (I.stage k hk) (I.ord.isTransitive k hk) hG)).carrier := by
  let J := I.stage k hk
  have hsub : k ⊆ δ := I.ord.isTransitive k hk
  have heq_f : (I.directSystem h0).stageFilter k hk (PairIter.toDS I h0 G) =
      I.projFilter J G := by
    rw [hst]; ext x
    constructor
    · rintro ⟨hxP, hxG⟩
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hxP
      refine ⟨hxP, ZFSet.pair a u, hxG, ?_⟩
      rw [PairIter.apply_cutGraph I J hsub ha (mem_pool.mpr ((mem_pool.mp hu).mono hsub)),
        (mem_pool.mp hu).cut_eq (fun _ z ↦ z)]
      exact J.poset.le_refl _ hxP
    · rintro ⟨hxP, q, hqG, hle⟩
      obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hqG)
      rw [PairIter.apply_cutGraph I J hsub hb hv] at hle
      have hres_v : C.Valid δ (restrict v k) := ((mem_pool.mp hv).cut J.mem).mono hsub
      have hq_res : I.poset.Le (ZFSet.pair b v) (ZFSet.pair b (restrict v k)) :=
        I.le_iff.mpr ⟨hb, hv, hb, mem_pool.mpr hres_v, B.le_refl b hb,
          I.extends_of_subset hb (mem_pool.mp hv) hres_v (fun _ h ↦ (mem_restrict.mp h).1)⟩
      have hresG : ZFSet.pair b (restrict v k) ∈ G :=
        hG.upward hqG (ZFSet.pair_mem_prod.mpr ⟨hb, mem_pool.mpr hres_v⟩) hq_res
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hxP
      have h1 := J.le_iff.mp hle
      have hxI_le : I.poset.Le (ZFSet.pair b (restrict v k)) (ZFSet.pair a u) :=
        I.le_iff.mpr ⟨hb, mem_pool.mpr hres_v, ha, mem_pool.mpr ((mem_pool.mp hu).mono hsub),
          h1.2.2.2.2.1, h1.2.2.2.2.2⟩
      exact ⟨hxP, hG.upward hresG
        (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono hsub)⟩) hxI_le⟩
  have hcast : ∀ {G₁ G₂ : Set ZFSet.{u}} (h : G₁ = G₂)
      (h1 : IsGeneric J.poset G₁) (h2 : IsGeneric J.poset G₂),
      (M.extend J.poset h1).carrier = (M.extend J.poset h2).carrier := by
    intro _ _ h _ _; subst h; rfl
  exact hcast heq_f _ _

/-- Every finite subset of `M.carrier` lying in `M.carrier` admits an injection
into a finite ordinal inside `M.carrier`. -/
private theorem finite_has_inj_omega {S : ZFSet.{u}} (hS : S ∈ M.carrier)
    (hfin : (S : Set ZFSet.{u}).Finite) :
    ∃ m ∈ ZFSet.omega.{u}, ∃ g ∈ M.carrier, IsInjection S m g := by
  have hset : ∀ (T : Set ZFSet.{u}), T.Finite → (∀ x ∈ T, x ∈ M.carrier) →
      ∃ m ∈ ZFSet.omega.{u}, ∃ g ∈ M.carrier,
        IsInjection (ZFSet.sep (fun x ↦ x ∈ T) S) m g := by
    intro T hT
    induction T, hT using Set.Finite.induction_on with
    | empty =>
      intro _
      refine ⟨∅, zfNat_mem_omega 0, ∅, empty_mem M.carrier,
        ⟨⟨ZFSet.empty_subset _, fun x hx ↦ ?_⟩,
         fun _ _ _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩
      exact ((ZFSet.mem_sep.mp hx).2).elim
    | @insert a T' ha _ ih =>
      intro hmem
      obtain ⟨m, hmω, g, hgM, hginj⟩ := ih fun x hx ↦ hmem x (.inr hx)
      by_cases haS : a ∈ S
      · let S' := ZFSet.sep (fun x ↦ x ∈ T') S
        let g' := insert (ZFSet.pair a m) g
        have hS'_m : S' ∈ M.carrier := by
          have hT'_eq : ZFSet.sep (fun x ↦ x ∈ T') S =
              ZFSet.sep (fun x ↦ x ∈ dom g) S := ZFSet.ext fun x ↦ by
            simp only [ZFSet.mem_sep]
            refine and_congr_right fun hxS ↦ ?_
            constructor
            · intro hxT; obtain ⟨y, hy, _⟩ := hginj.1.2 x (ZFSet.mem_sep.mpr ⟨hxS, hxT⟩)
              exact mem_dom.mpr ⟨y, hy⟩
            · intro hxD; obtain ⟨y, hy⟩ := mem_dom.mp hxD
              exact (ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp (hginj.1.1 hy)).1).2
          change ZFSet.sep (fun x ↦ x ∈ T') S ∈ M.carrier
          rw [hT'_eq]
          exact sep_mem_of_definable (by zfdef) hS
        have hmm : m ∈ M.carrier := TransitiveModel.trans omega_mem hmω
        have ham : a ∈ M.carrier := hmem a (.inl rfl)
        have h_eq : ZFSet.sep (fun x ↦ x ∈ insert a T') S = insert a S' := by
          ext x; simp only [S', ZFSet.mem_sep, ZFSet.mem_insert_iff, Set.mem_insert_iff]
          constructor
          · rintro ⟨hxS, rfl | hxT⟩
            · exact .inl rfl
            · exact .inr ⟨hxS, hxT⟩
          · rintro (rfl | ⟨hxS, hxT⟩)
            · exact ⟨haS, .inl rfl⟩
            · exact ⟨hxS, .inr hxT⟩
        rw [h_eq]
        refine ⟨insert m m, by
            obtain ⟨r, rfl⟩ := mem_omega_iff.mp hmω; exact zfNat_mem_omega (r + 1),
          g', insert_mem (pair_mem ham hmm) hgM, ⟨⟨?_, ?_⟩, ?_⟩⟩
        · intro z hz
          rcases ZFSet.mem_insert_iff.mp hz with rfl | hzg
          · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩
          · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hginj.1.1 hzg)
            exact ZFSet.pair_mem_prod.mpr
              ⟨ZFSet.mem_insert_of_mem _ hx, ZFSet.mem_insert_of_mem _ hy⟩
        · intro x hx
          rcases ZFSet.mem_insert_iff.mp hx with rfl | hx'
          · refine ⟨m, ZFSet.mem_insert _ _, fun y hy ↦ ?_⟩
            rcases ZFSet.mem_insert_iff.mp hy with heq | hyg
            · exact (ZFSet.pair_inj.mp heq).2
            · exact (ha (ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp (hginj.1.1 hyg)).1).2).elim
          · obtain ⟨y, hy, huniq⟩ := hginj.1.2 x hx'
            refine ⟨y, ZFSet.mem_insert_of_mem _ hy, fun y' hy' ↦ ?_⟩
            rcases ZFSet.mem_insert_iff.mp hy' with heq | hyg
            · have hxa : x = a := (ZFSet.pair_inj.mp heq).1
              exact (ha (hxa ▸ (ZFSet.mem_sep.mp hx').2)).elim
            · exact huniq y' hyg
        · intro x₁ hx₁ x₂ hx₂ y hy h1 h2
          rcases ZFSet.mem_insert_iff.mp h1 with he₁ | h1g <;>
          rcases ZFSet.mem_insert_iff.mp h2 with he₂ | h2g
          · exact (ZFSet.pair_inj.mp he₁).1.trans (ZFSet.pair_inj.mp he₂).1.symm
          · have hym : y = m := (ZFSet.pair_inj.mp he₁).2
            exact (ZFSet.mem_irrefl m (hym ▸ (ZFSet.pair_mem_prod.mp (hginj.1.1 h2g)).2)).elim
          · have hym : y = m := (ZFSet.pair_inj.mp he₂).2
            exact (ZFSet.mem_irrefl m (hym ▸ (ZFSet.pair_mem_prod.mp (hginj.1.1 h1g)).2)).elim
          · have hx1' : x₁ ∈ S' := (ZFSet.pair_mem_prod.mp (hginj.1.1 h1g)).1
            have hx2' : x₂ ∈ S' := (ZFSet.pair_mem_prod.mp (hginj.1.1 h2g)).1
            have hy' : y ∈ m := (ZFSet.pair_mem_prod.mp (hginj.1.1 h1g)).2
            exact hginj.2 x₁ hx1' x₂ hx2' y hy' h1g h2g
      · have h_eq : ZFSet.sep (fun x ↦ x ∈ insert a T') S =
            ZFSet.sep (fun x ↦ x ∈ T') S := by
          ext x; simp only [ZFSet.mem_sep, Set.mem_insert_iff]
          exact and_congr_right fun hxS ↦
            ⟨fun h ↦ h.elim (fun he ↦ (haS (he ▸ hxS)).elim) id, Or.inr⟩
        rw [h_eq]; exact ⟨m, hmω, g, hgM, hginj⟩
  obtain ⟨m, hm, g, hg, hgi⟩ := hset {x | x ∈ S} hfin fun x hx ↦ TransitiveModel.trans hS hx
  have heq : ZFSet.sep (fun x ↦ x ∈ ({x | x ∈ S} : Set ZFSet.{u})) S = S := by
    ext x; simp
  rw [heq] at hgi
  exact ⟨m, hm, g, hg, hgi⟩

/-- A `BoundedIn` relation `F ∈ M.carrier` inside `ω × X` has size at most
`ℵ₁` in `M.carrier` (it is a countable union of finite slices). -/
private theorem boundedIn_small {F X : ZFSet.{u}} (hF : F ∈ M.carrier)
    (hFX : F ⊆ ZFSet.prod ZFSet.omega.{u} X) (hX : X ∈ M.carrier)
    (hFb : BoundedIn (Bound M.carrier) F) :
    HasInjectionIn M.carrier F (aleph1In M.carrier) := by
  obtain ⟨b, -, hb⟩ := hFb
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  let sl (n : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun x ↦ ZFSet.pair n x ∈ F) X
  have hsl_m : ∀ n ∈ ZFSet.omega.{u}, sl n ∈ M.carrier := fun n hn ↦ by
    have _ : n ∈ M.carrier := TransitiveModel.trans hω hn
    exact sep_mem_of_definable (by zfdef) hX
  have hdef_sl : Definable2 M.carrier fun y n ↦ y = sl n := by
    have h1 : Definable2 M.carrier fun y n ↦
        ∀ x ∈ M.carrier, x ∈ y ↔ ZFSet.pair n x ∈ F := by zfdef
    refine h1.of_iff fun ρ hρ ↦ ?_
    have _ := hρ 1
    have hsm : sl (ρ 1) ∈ M.carrier := sep_mem_of_definable (by zfdef) hX
    constructor
    · intro hall; refine ZFSet.ext fun x ↦ ?_
      by_cases hx : x ∈ M.carrier
      · refine (hall x hx).trans ?_
        simp only [sl, ZFSet.mem_sep]
        exact ⟨fun h ↦ ⟨(ZFSet.pair_mem_prod.mp (hFX h)).2, h⟩, And.right⟩
      · exact ⟨fun h ↦ (hx (TransitiveModel.trans (hρ 0) h)).elim,
          fun h ↦ (hx (TransitiveModel.trans hsm h)).elim⟩
    · intro he x _; rw [he]
      simp only [sl, ZFSet.mem_sep]
      exact ⟨And.right, fun h ↦ ⟨(ZFSet.pair_mem_prod.mp (hFX h)).2, h⟩⟩
  have hdef_inj : Definable2 M.carrier fun n g ↦
      ∃ S ∈ M.carrier, S = sl n ∧ IsInjection S ZFSet.omega.{u} g := by
    unfold IsInjection
    zfdef [hdef_sl]
  obtain ⟨gfn, hgfn_m, hgfn_f, hgfn_spec⟩ :=
    exists_selector_of_definable hω (powersetIn_mem (prod_mem hX hω)) hdef_inj fun n hn ↦ by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      have hsl_eq : (sl (zfNat k) : Set ZFSet.{u}) = slice F k := by
        ext x; simp only [SetLike.mem_coe, sl, ZFSet.mem_sep, slice, Set.mem_ofPred_eq]
        exact ⟨And.right, fun h ↦ ⟨(ZFSet.pair_mem_prod.mp (hFX h)).2, h⟩⟩
      have hfin : (sl (zfNat k) : Set ZFSet.{u}).Finite :=
        hsl_eq ▸ Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (ENat.natCast_ne_top _) (hb k))
      obtain ⟨m, hmω, g, hgM, hgi⟩ := finite_has_inj_omega (hsl_m _ hn) hfin
      have hsub : m ⊆ ZFSet.omega.{u} := fun x hx ↦ by
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp hmω
        obtain ⟨s, rfl⟩ := index_cases hx
        exact zfNat_mem_omega s.val
      have hgi_ω : IsInjection (sl (zfNat k)) ZFSet.omega.{u} g :=
        ⟨⟨fun _ hz ↦ let ⟨x, hx, y, hy, he⟩ := ZFSet.mem_prod.mp (hgi.1.1 hz)
            he ▸ ZFSet.pair_mem_prod.mpr ⟨hx, hsub hy⟩,
          hgi.1.2⟩,
         fun x₁ hx₁ x₂ hx₂ y _ h1 h2 ↦
           hgi.2 x₁ hx₁ x₂ hx₂ y (ZFSet.pair_mem_prod.mp (hgi.1.1 h1)).2 h1 h2⟩
      have hgsub : g ⊆ ZFSet.prod X ZFSet.omega.{u} := fun _ hz ↦ by
        obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hgi_ω.1.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hx).1, hy⟩
      exact ⟨g, (mem_powersetIn (prod_mem hX hω)).mpr ⟨hgM, hgsub⟩,
        sl (zfNat k), hsl_m _ hn, rfl, hgi_ω⟩
  let h := ZFSet.pairSep (fun p q ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ x ∈ X,
      p = ZFSet.pair n x ∧ q = ZFSet.pair n (apply (apply gfn n) x))
    F (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hh_m : h ∈ M.carrier := by
    have _ := hgfn_m; have _ := hF; have _ := hX; have _ := hω
    exact pairSep_mem (by zfdef [def_app, app_mem]) hF (prod_mem hω hω)
  have hh_inj : IsInjection F (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) h := by
    refine ⟨⟨Filling.pairSep_subset, fun p hp ↦ ?_⟩, fun p₁ _ p₂ _ q _ h1 h2 ↦ ?_⟩
    · obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hFX hp)
      obtain ⟨_, _, rfl, hgi⟩ := hgfn_spec n hn
      have hy : apply (apply gfn n) x ∈ ZFSet.omega.{u} :=
        apply_mem_codomain hgi.1 (ZFSet.mem_sep.mpr ⟨hx, hp⟩)
      exact ⟨ZFSet.pair n (apply (apply gfn n) x), Filling.pair_mem_pairSep.mpr
        ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩, n, hn, x, hx, rfl, rfl⟩,
        fun _ hq ↦ by
          obtain ⟨_, _, _, _, he₁, he₂⟩ := (Filling.pair_mem_pairSep.mp hq).2.2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
          exact he₂⟩
    · obtain ⟨n₁, hn₁, x₁, hx₁, rfl, hq₁⟩ := (Filling.pair_mem_pairSep.mp h1).2.2
      obtain ⟨n₂, _, x₂, hx₂, rfl, hq₂⟩ := (Filling.pair_mem_pairSep.mp h2).2.2
      obtain ⟨hn_eq, hy_eq⟩ := ZFSet.pair_inj.mp (hq₁.symm.trans hq₂)
      subst hn_eq
      obtain ⟨_, _, rfl, hgi⟩ := hgfn_spec n₁ hn₁
      have hx1s : x₁ ∈ sl n₁ := ZFSet.mem_sep.mpr ⟨hx₁, (Filling.pair_mem_pairSep.mp h1).1⟩
      have hx2s : x₂ ∈ sl n₁ := ZFSet.mem_sep.mpr ⟨hx₂, (Filling.pair_mem_pairSep.mp h2).1⟩
      have hxe := hgi.2 x₁ hx1s x₂ hx2s _ (apply_mem_codomain hgi.1 hx1s)
        (pair_apply_mem (isFunction_of_isFunc hgi.1) ((dom_eq_of_isFunc hgi.1).symm ▸ hx1s))
        (hy_eq ▸ pair_apply_mem (isFunction_of_isFunc hgi.1)
          ((dom_eq_of_isFunc hgi.1).symm ▸ hx2s))
      subst hxe; rfl
  have hωω : HasInjectionIn M.carrier (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (aleph1In M.carrier) :=
    CapturePatterns.size_product 1 hω hω
      (hasInjectionIn_of_subset hω omega_subset_aleph1In)
      (hasInjectionIn_of_subset hω omega_subset_aleph1In)
  exact hasInjectionIn_trans hF (prod_mem hω hω) aleph1In_mem ⟨h, hh_m, hh_inj⟩ hωω

/-- `CaptureTraces.Sections` at the final uncountable-cofinality limit
`δ = aleph2In M.carrier` of a `PairIter`, whenever every Borel set already
appears at an earlier stage `k ∈ δ` satisfying `Sections`. -/
theorem sections_omega2 (I : PairIter C B f δ)
    (hδ : δ = aleph2In M.carrier) (h0 : (∅ : ZFSet.{u}) ∈ δ)
    (hx : X ∈ M.carrier) (hG : IsGeneric I.poset G)
    (hsec : ∀ k (hk : k ∈ δ) (H : Set ZFSet.{u}) (hH : IsGeneric (I.stage k hk).poset H),
      CaptureTraces.Sections (M.extend _ hH).carrier X)
    (hstage : ∀ n ∈ ZFSet.omega.{u},
      ∀ A ∈ borel (M.extend I.poset hG).carrier X (more n),
        ∃ k, ∃ hk : k ∈ δ,
          A ∈ borel (M.extend (I.stage k hk).poset
            (I.projFilter_generic (I.stage k hk) (I.ord.isTransitive k hk) hG)).carrier
            X (more n)) :
    CaptureTraces.Sections (M.extend I.poset hG).carrier X := by
  let DS := I.directSystem h0
  obtain ⟨hG', hExt, hst⟩ := I.directSystem_generic_eq hδ h0 hG
  have hsec_DS : CaptureTraces.Sections (M.extend DS.poset hG').carrier X := by
    refine limit_sections_uncountable_cof hx hG'
      (I := { k : ZFSet.{u} // k ∈ δ })
      (fun k ↦ DS.stage k.val k.property)
      (fun k ↦ DS.stageFilter k.val k.property (PairIter.toDS I h0 G))
      (fun k ↦ DS.stage_generic k.val k.property hG')
      (fun k ↦ DS.stage_ext_sub k.val k.property hG')
      (fun k ↦ hsec k.val k.property _ (DS.stage_generic k.val k.property hG'))
      fun n hn A hA ↦ ?_
    have hA' : A ∈ borel (M.extend I.poset hG).carrier X (more n) :=
      (cast_borel hExt).mp hA
    obtain ⟨k, hk, hAk⟩ := hstage n hn A hA'
    refine ⟨⟨k, hk⟩, ?_⟩
    exact (cast_borel (I.stage_carrier_eq h0 hG hk hG' (hst k hk))).mpr hAk
  exact cast_sections hExt hsec_DS

/-- `LocalizesIn (widths M.carrier) (Bound M.carrier)` at the final
uncountable-cofinality limit `δ = aleph2In M.carrier` of a ccc `PairIter`:
every function `g ⊆ F` (for a `BoundedIn` relation `F ∈ M.carrier`) already
appears in a single earlier stage `k ∈ δ` via `DirectSystem.subset_at_stage`. -/
theorem localizes_in_omega2 (I : PairIter C B f δ)
    (hδ : δ = aleph2In M.carrier) (h0 : (∅ : ZFSet.{u}) ∈ δ)
    (hccc : ∀ k (hk : k ∈ δ), HasCCC M.carrier (I.stage k hk).poset)
    (hG : IsGeneric I.poset G)
    (hloc : ∀ k (hk : k ∈ δ) (H : Set ZFSet.{u}) (hH : IsGeneric (I.stage k hk).poset H),
      LocalizesIn (widths M.carrier) (Bound M.carrier) M.carrier (M.extend _ hH).carrier) :
    LocalizesIn (widths M.carrier) (Bound M.carrier) M.carrier (M.extend I.poset hG).carrier := by
  let DS := I.directSystem h0
  obtain ⟨hG', hExt, hst⟩ := I.directSystem_generic_eq hδ h0 hG
  have hloc_DS : LocalizesIn (widths M.carrier) (Bound M.carrier) M.carrier
      (M.extend DS.poset hG').carrier := by
    intro c γ hc hg h1 hw Y hY F hF hFY hFb g hgm hgf hgF
    have hFs : HasInjectionIn M.carrier F (aleph1In M.carrier) :=
      boundedIn_small hF hFY hY hFb
    obtain ⟨k, hk, hgk⟩ := DS.subset_at_stage hδ hccc hG' hF hFs hgm hgF
    have hgk_st : g ∈ (M.extend (I.stage k hk).poset
        (I.projFilter_generic (I.stage k hk) (I.ord.isTransitive k hk) hG)).carrier :=
      (I.stage_carrier_eq h0 hG hk hG' (hst k hk)) ▸ hgk
    exact hloc k hk _ (I.projFilter_generic (I.stage k hk) (I.ord.isTransitive k hk) hG)
      c γ hc hg h1 hw Y hY F hF hFY hFb g hgk_st hgf hgF
  exact cast_localizesIn hExt hloc_DS

/-- `Sections` at a countable-cofinality limit cut `δ` of a `PairIter`,
wrapping `CaptureTheta.limit_sections_countable_cof`. -/
theorem sections_cf_omega (I : PairIter C B f δ)
    (hx : X ∈ M.carrier) (hG : IsGeneric I.poset G)
    {J : ZFSet.{u}} (hJ : J ∈ (M.extend I.poset hG).carrier)
    (hJc : IsCountableIn (M.extend I.poset hG).carrier J)
    (hcov : ∀ n ∈ ZFSet.omega.{u},
      ∀ A ∈ borel (M.extend I.poset hG).carrier X (more n),
        ∃ Y : ZFSet.{u} → ZFSet.{u},
          (∀ k ∈ J, Y k ∈ (M.extend I.poset hG).carrier) ∧
          Definable2 (M.extend I.poset hG).carrier (fun k y ↦ y = Y k) ∧
          (∀ k ∈ J, Y k ⊆ X) ∧
          (∀ k ∈ J, IsCountableIn (M.extend I.poset hG).carrier (Y k)) ∧
          ∀ t ∈ tuples (M.extend I.poset hG).carrier X (more n), t ∈ A →
            ∃ k ∈ J, ∃ u ∈ A, Same n t u ∧
              (apply u n ∈ Y k ∨ ∃ r ∈ n, apply u n = apply t r)) :
    CaptureTraces.Sections (M.extend I.poset hG).carrier X :=
  limit_sections_countable_cof hx hG hJ hJc hcov

/-- Union countably many ground lists (e.g., from earlier cuts of a
countable-cofinality limit) into a single ground list in `M.carrier`. -/
theorem localizes_in_of_stage_family (I : PairIter C B f δ)
    (hG : IsGeneric I.poset G)
    (hfix : FixedCounts M.carrier (M.extend I.poset hG).carrier)
    {J A : ZFSet.{u}} {L : ZFSet.{u} → ZFSet.{u}}
    (hJ : J ∈ M.carrier) (hJc : IsCountableIn M.carrier J) (hA : A ∈ M.carrier)
    (hL_def : Definable2 (M.extend I.poset hG).carrier fun k y ↦ y = L k)
    (hL_mem : ∀ k ∈ J, L k ∈ (M.extend I.poset hG).carrier)
    (hL_sub : ∀ k ∈ J, L k ⊆ A)
    (hL_cnt : ∀ k ∈ J, IsCountableIn (M.extend I.poset hG).carrier (L k)) :
    ∃ U ∈ M.carrier, U ⊆ A ∧ IsCountableIn M.carrier U ∧ ∀ k ∈ J, L k ⊆ U :=
  wide_union_of_lists hfix hJ hJc hA hL_def hL_mem hL_sub hL_cnt

end PairIter

end TopologyByExample.Forcing.CaptureWideModels
