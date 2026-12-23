/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.SealingTrees.Step

/-!
# The steps of the fusion

Let `K` be a countable elementary submodel of height `δ`. The fusion works with pairs `(r, E)` of a
condition `r` in `K` and a finite set `E` of colours. A smaller pair has a stronger condition and
more colours, and the colours of `E` remain free at all nodes which fit the height of `r`. We show
that the following can be achieved by passing to a smaller pair.

* `exists_colours`: the finite set contains large free colours for all nodes which fit;
* `exists_large_part`: for a promise `Z` of the condition and a finite set `G` of nodes outside `δ`,
  a set of demands in `Z` which is not killed by `G` will be satisfied by all smaller pairs, and
  is not killed by finitely many nodes outside a larger ordinal.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.SealingTree

open TransitiveModel CccPrecaliber PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T A E E' G K W Z a b c d e h p q r r' s t u v m n x y z θ δ : ZFSet.{u}}

/-- The colours in `E` which are free for `r` remain free for `r'`, at nodes which fit. -/
def KeepsFree (V : Set ZFSet.{u}) [TransitiveModel V] (T δ h E r r' : ZFSet.{u}) : Prop :=
  ∀ t ∈ aleph1In V, Fits T δ h t (hgt r) → ∀ n ∈ E, Fre T (col r) t n → Fre T (col r') t n

/-- The order of the pairs in the fusion. -/
def FusLe (V : Set ZFSet.{u}) [TransitiveModel V] (T δ h x y : ZFSet.{u}) : Prop :=
  Str (fstOf x) (fstOf y) ∧ sndOf y ⊆ sndOf x ∧ KeepsFree V T δ h (sndOf y) (fstOf y) (fstOf x)

@[simp] theorem fusLe_pair : FusLe V T δ h (ZFSet.pair r' E') (ZFSet.pair r E) ↔
    Str r' r ∧ E ⊆ E' ∧ KeepsFree V T δ h E r r' := by
  simp only [FusLe, fstOf_pair, sndOf_pair]

theorem FusLe.refl : FusLe V T δ h x x := ⟨.refl, fun _ h ↦ h, fun _ _ _ _ _ h ↦ h⟩

theorem FusLe.trans (h₁ : FusLe V T δ h x y) (h₂ : FusLe V T δ h y z) : FusLe V T δ h x z :=
  ⟨h₁.1.trans h₂.1, fun _ hx ↦ h₁.2.1 (h₂.2.1 hx), fun t ht hf n hn hfr ↦
    h₁.2.2 t ht (hf.mono h₂.1.2.1) n (h₂.2.1 hn) (h₂.2.2 t ht hf n hn hfr)⟩

theorem definable_keepsFree (hT : T ∈ V) (hδ : δ ∈ V) (hh : h ∈ V) :
    Definable3 V (KeepsFree V T δ h) := by
  unfold KeepsFree
  tvdef [defTerm_col, defTerm_hgt, definable_fits hT hδ hh, definable_fre hT]

theorem definable_fusLe (hT : T ∈ V) (hδ : δ ∈ V) (hh : h ∈ V) :
    Definable2 V (FusLe V T δ h) := by
  have h' : Definable2 V fun x y ↦ Str (fstOf x) (fstOf y) ∧ sndOf y ⊆ sndOf x ∧
      KeepsFree V T δ h (sndOf y) (fstOf y) (fstOf x) := by
    tvdef [defTerm_fstOf, defTerm_sndOf, definable_str, definable_keepsFree hT hδ hh]
  exact h'

/-- The height of a condition in the submodel is in the submodel. -/
theorem Rich.hgt_mem (hK : Rich V T A θ K) (hr : IsCond V T A r) (hrK : r ∈ K) :
    hgt r ∈ Model.height V K := by
  rw [hr.eq] at hrK
  exact ZFSet.mem_inter.mpr ⟨(hK.model.unpair (hK.model.unpair hrK).2).1, hr.hgt_mem⟩

/-- The promises of a condition in the submodel are in the submodel. -/
theorem Rich.pro_sub (hK : Rich V T A θ K) (hr : IsCond V T A r) (hrK : r ∈ K) : pro r ⊆ K := by
  rw [hr.eq] at hrK
  exact hK.model.countable_subset (hK.model.unpair (hK.model.unpair hrK).2).2 hr.countable

/-- Finitely many elements of the height have an upper bound in the height. -/
theorem exists_bound_height (hK : Rich V T A θ K) {S : Set ZFSet.{u}} (hS : S.Finite)
    (h : S ⊆ {x | x ∈ Model.height V K}) : ∃ a ∈ Model.height V K, ∀ x ∈ S, x ⊆ a := by
  have hδ := hK.model.height_mem
  have ho := (isOrdinal_aleph1In (M := V)).mem hδ
  induction S, hS using Set.Finite.induction_on with
  | empty =>
    exact ⟨ZFSet.omega, ZFSet.mem_inter.mpr ⟨hK.model.omega_mem hK.aleph1, omega_mem_aleph1In⟩,
      fun _ h ↦ h.elim⟩
  | @insert x S _ _ ih =>
    obtain ⟨a, ha, hSa⟩ := ih fun y hy ↦ h (.inr hy)
    have hx : x ∈ Model.height V K := h (.inl rfl)
    rcases subset_or_mem (mem_aleph1 hδ hx) (mem_aleph1 hδ ha) with hxa | hax
    · refine ⟨a, ha, ?_⟩
      rintro y (rfl | hy)
      exacts [hxa, hSa y hy]
    · refine ⟨x, hx, ?_⟩
      rintro y (rfl | hy)
      exacts [fun _ h ↦ h, fun z hz ↦ (ho.mem hx).isTransitive _ hax (hSa y hy hz)]

/-- **Large free colours.** Some smaller pair contains large free colours for all nodes for which
the relation `h` bounds the first predecessors from `a` on. -/
theorem Rich.exists_colours (hK : Rich V T A θ K) (hT : IsTree V T A)
    (hh : IsBound V T (Model.height V K) h) (hrK : r ∈ K) (hr : IsCond V T A r)
    (hE : E ∈ fins V ZFSet.omega) (ha : a ∈ Model.height V K) (hm : m ∈ ZFSet.omega.{u}) :
    ∃ r' ∈ K, IsCond V T A r' ∧ ∃ E' ∈ fins V ZFSet.omega,
      FusLe V T (Model.height V K) h (ZFSet.pair r' E') (ZFSet.pair r E) ∧ a ⊆ hgt r' ∧
        ∀ t ∈ aleph1In V, (∀ a' ∈ Model.height V K, a ⊆ a' → ∃ s, ZFSet.pair a' s ∈ h ∧ s ∉ a' ∧
          LeT T s t) → ∃ n ∈ E', m ∈ n ∧ Fre T (col r') t n := by
  have hδ := hK.model.height_mem
  obtain ⟨haK, haΩ⟩ := ZFSet.mem_inter.mp ha
  obtain ⟨r', hr'K, hr', hrr, har, hf⟩ := hK.taller r hrK hr E hE a haK haΩ
  have hg := hK.hgt_mem hr' hr'K
  have hex (s) (hs : ZFSet.pair (hgt r') s ∈ h) :=
    hr'.colouring.free s (mem_aleph1 hδ (hh.sub hs)) m hm
  choose! g hgω hmg hgf using hex
  have hfin := (hh.finite (hgt r')).image g
  obtain ⟨F, -, -, hF⟩ := CohenSymmetry.realise_finite (M := V) hfin (by
    rintro _ ⟨s, hs, rfl⟩
    exact TransitiveModel.trans omega_mem (hgω s hs))
  have hFf : F ∈ fins V ZFSet.omega := (mem_fin omega_mem).mpr ⟨fun n hn ↦ by
    obtain ⟨s, hs, rfl⟩ := (hF n).mp hn
    exact hgω s hs, hfin.subset fun n hn ↦ (hF n).mp hn⟩
  refine ⟨r', hr'K, hr', E ∪ F, union_mem_fins omega_mem hE hFf, fusLe_pair.mpr ⟨hrr,
    fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun t ht _ n hn h ↦ hf t ht n hn h⟩, har,
      fun t _ hta ↦ ?_⟩
  obtain ⟨s, hs, hsr, hst⟩ := hta _ hg har
  exact ⟨g s, ZFSet.mem_union.mpr (.inr ((hF _).mpr ⟨s, hs, rfl⟩)), hmg s hs,
    (fre_congr hT hr'.hgt_mem hr'.colouring.pairs hsr hst).mp (hgf s hs)⟩

/-- The set `W` is a part of `Z` which is not killed by `G`, is satisfied by `r` in such a way that
this remains true for smaller pairs, and is not killed by finitely many nodes outside `e`. -/
structure Part (V : Set ZFSet.{u}) [TransitiveModel V] (T A δ h e Z G r E W : ZFSet.{u}) :
    Prop where
  /-- The demands belong to `Z` and are satisfied. -/
  spec : ∀ b ∈ aleph1In V, ∀ u ∈ Dem V, ZFSet.pair b u ∈ W → ZFSet.pair b u ∈ Z ∧
    Avoid T (col r) u ∧ ¬ Kills T G u
  /-- The nodes fit the height, and the colours belong to `E`. -/
  fits : ∀ b ∈ aleph1In V, ∀ u ∈ Dem V, ZFSet.pair b u ∈ W → ∀ v ∈ aleph1In V,
    ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair v n ∈ u → n ∈ E ∧ Fits T δ h v (hgt r)
  /-- The set is not killed by finitely many nodes outside `e`. -/
  lives : Lives V T A W e

/-- The demands in `W` are satisfied by smaller pairs. -/
theorem Part.avoid (hp : Part V T A δ h e Z G r E W)
    (hle : FusLe V T δ h (ZFSet.pair r' E') (ZFSet.pair r E)) (hb : b ∈ aleph1In V)
    (hu : u ∈ Dem V) (hbu : ZFSet.pair b u ∈ W) : Avoid T (col r') u := by
  obtain ⟨-, -, hk⟩ := fusLe_pair.mp hle
  refine avoid_iff.mpr fun v n hn ↦ ?_
  obtain ⟨hv, hnω⟩ := pair_mem_dem hu hn
  obtain ⟨hnE, hf⟩ := hp.fits b hb u hu hbu v hv n hnω hn
  exact hk v hv hf n hnE (avoid_iff.mp (hp.spec b hb u hu hbu).2.1 v n hn)

/-- **Large parts of promises.** There is a countable ordinal `e`, at least the height of `K`, such
that parts as above exist for all finite sets `G` contained in `e`. -/
theorem Rich.exists_large_part (hK : Rich V T A θ K) (hT : IsTree V T A)
    (hh : IsBound V T (Model.height V K) h) :
    ∃ e ∈ aleph1In V, Model.height V K ⊆ e ∧ ∀ r ∈ K, IsCond V T A r →
      ∀ E ∈ fins V ZFSet.omega, ∀ Z ∈ pro r, ∀ G ∈ fins V A,
        (∀ s ∈ G, s ∉ Model.height V K ∧ s ∈ e) → ∃ r' ∈ K, IsCond V T A r' ∧
          ∃ E' ∈ fins V ZFSet.omega,
            FusLe V T (Model.height V K) h (ZFSet.pair r' E') (ZFSet.pair r E) ∧
              ∃ W ∈ V, Part V T A (Model.height V K) h e Z G r' E' W := by
  have hδ := hK.model.height_mem
  have hδV := TransitiveModel.trans aleph1In_mem hδ
  have ho := (isOrdinal_aleph1In (M := V)).mem hδ
  have hKV : K ∈ V := hK.model.elem.1
  have hKc : IsCountableIn V K := hK.model.elem.2.1
  have hfit := definable_fits hT.T_mem hδV hh.mem
  let R (x b u : ZFSet.{u}) := ∃ Z ∈ V, ∃ G ∈ V, ∃ E ∈ V, ∃ r ∈ V,
    x = ZFSet.pair (ZFSet.pair Z G) (ZFSet.pair E r) ∧ (ZFSet.pair b u ∈ Z ∧
      Avoid T (col r) u ∧ ¬ Kills T G u) ∧ ∀ v ∈ aleph1In V, ∀ n ∈ ZFSet.omega.{u},
        ZFSet.pair v n ∈ u → n ∈ E ∧ Fits T (Model.height V K) h v (hgt r)
  have hR : Definable3 V R := by
    tvdef [defTerm_col, defTerm_hgt, hfit, definable_avoid hT.T_mem, definable_kills hT.T_mem]
  obtain ⟨M, hM, hMK⟩ := exists_code hT (X := ZFSet.prod (ZFSet.prod K (fins V A))
    (ZFSet.prod (fins V ZFSet.omega) K)) (prod_mem (prod_mem hKV (fin_mem hT.A_mem))
      (prod_mem (fin_mem omega_mem) hKV)) hR
  obtain ⟨θ', K', hK', hs⟩ := exists_model (insert_mem hM hKV) (isCountableIn_insert hM hKV hKc)
  have hKK : K ⊆ K' := fun x hx ↦ hs (ZFSet.mem_insert_of_mem _ hx)
  have hMK' : M ∈ K' := hs (ZFSet.mem_insert _ _)
  have he := hK'.height_mem
  refine ⟨Model.height V K', he, fun x hx ↦ ZFSet.mem_inter.mpr
    ⟨hKK (ZFSet.mem_inter.mp hx).1, (ZFSet.mem_inter.mp hx).2⟩,
      fun r hrK hr E hE Z hZ G hG hGe ↦ ?_⟩
  have hgr := hK.hgt_mem hr hrK
  -- a demand of large index
  obtain ⟨b, hb, heb, u, hu, hbu, hav, hki⟩ := hr.keeps Z hZ G hG
    (fun s hs h ↦ (hGe s hs).1 (mem_of_mem hδ h hgr)) _ he
  obtain ⟨B, hB, hBm⟩ := exists_ran aleph1In_mem hu
  obtain ⟨D, hD, hDm⟩ := exists_dom aleph1In_mem hu
  obtain ⟨hDΩ, hDf⟩ := (mem_fin aleph1In_mem).mp hD
  have hfits (v) (hv : v ∈ D) := hh.fits v (hDΩ hv)
  choose! g hgδ hgf using hfits
  obtain ⟨a, ha, hga⟩ := exists_bound_height hK (hDf.image g) (by
    rintro _ ⟨v, hv, rfl⟩
    exact hgδ v hv)
  have hEB := union_mem_fins omega_mem hE hB
  obtain ⟨haK, haΩ⟩ := ZFSet.mem_inter.mp ha
  obtain ⟨r', hr'K, hr', hrr, har, hf⟩ := hK.taller r hrK hr _ hEB a haK haΩ
  have hZK := hK.pro_sub hr hrK hZ
  have hGK : G ∈ K' := hK'.finite_mem hMK' ((mem_fin hT.A_mem).mp hG).2
    fun s hs ↦ (ZFSet.mem_inter.mp (hGe s hs).2).1
  have hEK := hKK (hK.fin_omega_mem hEB)
  obtain ⟨W, hW, hWR, hWl⟩ := hMK θ' K' hK' hMK' (hKK hK.aleph1) _
    (hK'.pair (hK'.pair (hKK hZK) hGK) (hK'.pair hEK (hKK hr'K)))
    (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hZK, hG⟩,
      ZFSet.pair_mem_prod.mpr ⟨hEB, hr'K⟩⟩)
    ⟨b, hb, fun h ↦ ZFSet.mem_asymm h heb, u, hu, Z, hK'.trans (hKK hZK), G, hK'.trans hGK, _,
      hK'.trans hEK, r', hK'.trans (hKK hr'K), rfl, ⟨hbu, avoid_iff.mpr fun v n hn ↦
        hf v (pair_mem_dem hu hn).1 n (ZFSet.mem_union.mpr (.inr ((hBm n).mpr ⟨v, hn⟩)))
          (avoid_iff.mp hav v n hn), hki⟩, fun v _ n _ hn ↦
            ⟨ZFSet.mem_union.mpr (.inr ((hBm n).mpr ⟨v, hn⟩)), by
              have hvD := (hDm v).mpr ⟨n, hn⟩
              exact (hgf v hvD).mono fun x hx ↦ har (hga _ ⟨v, hvD, rfl⟩ hx)⟩⟩
  have hspec {b u : ZFSet.{u}} (hb : b ∈ aleph1In V) (hu : u ∈ Dem V)
      (hbu : ZFSet.pair b u ∈ W) : (ZFSet.pair b u ∈ Z ∧
      Avoid T (col r') u ∧ ¬ Kills T G u) ∧ ∀ v ∈ aleph1In V, ∀ n ∈ ZFSet.omega.{u},
        ZFSet.pair v n ∈ u → n ∈ E ∪ B ∧ Fits T (Model.height V K) h v (hgt r') := by
    obtain ⟨Z', -, G', -, E', -, r₁, -, h1, h2⟩ := (hWR b hb u hu).mp hbu
    obtain ⟨h3, h4⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h3
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h4
    exact h2
  exact ⟨r', hr'K, hr', _, hEB, fusLe_pair.mpr ⟨hrr, fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
    fun t ht _ n hn h ↦ hf t ht n (ZFSet.mem_union.mpr (.inl hn)) h⟩, W, hW,
      ⟨fun b hb u hu h ↦ (hspec hb hu h).1, fun b hb u hu h ↦ (hspec hb hu h).2, hWl⟩⟩

end TopologyByExample.Forcing.SealingTree
