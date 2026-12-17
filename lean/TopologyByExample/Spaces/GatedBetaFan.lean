/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.StoneCech
public import TopologyByExample.Operators.ColimitPower
public import TopologyByExample.Spaces.GatedContinuum
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties

/-!
# The gated βℕ-fan and colimit powers of the gated continuum

`GatedBetaFan.Space` is the quotient of `Gated.Space × Ultrafilter ℕ` obtained by collapsing
`{o} × Ultrafilter ℕ` to a single apex point, where `o : Gated.Space` is an arbitrary basepoint.
It is a compact, Hausdorff, separable, connected, sequentially discrete space of cardinality `2^𝔠`
that contains `βℕ` and is not locally connected (its open subspace `(Gated.Space \ {o}) × βℕ`
fails local connectedness at non-principal ultrafilters).

Applying `ColimitPower` to `Gated.Space` yields a σ-compact, non-compact, meagre, separable,
connected, locally connected, sequentially discrete space of cardinality `2^𝔠` containing `βℕ`,
while applying `ColimitPower` to `GatedBetaFan.Space` yields its non-locally-connected counterpart.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace
open scoped TopologyByExample

namespace TopologyByExample.GatedBetaFan

/-- Basepoint of `Gated.Space`. -/
def baseG : Gated.Space := Classical.arbitrary Gated.Space

/-- Equivalence relation on `Gated.Space × Ultrafilter ℕ` collapsing `{baseG} × Ultrafilter ℕ`. -/
def rel : Setoid (Gated.Space × Ultrafilter ℕ) where
  r a b := a = b ∨ (a.1 = baseG ∧ b.1 = baseG)
  iseqv :=
    ⟨fun _ ↦ Or.inl rfl,
     fun h ↦ h.elim (fun e ↦ Or.inl e.symm) (fun ⟨h1, h2⟩ ↦ Or.inr ⟨h2, h1⟩),
     fun h1 h2 ↦ match h1, h2 with
       | Or.inl e1, Or.inl e2 => Or.inl (e1.trans e2)
       | Or.inl e1, Or.inr h => Or.inr ⟨e1 ▸ h.1, h.2⟩
       | Or.inr h, Or.inl e2 => Or.inr ⟨h.1, e2 ▸ h.2⟩
       | Or.inr h1, Or.inr h2 => Or.inr ⟨h1.1, h2.2⟩⟩

/-- The gated `βℕ`-fan: `(Gated.Space × βℕ) / ({baseG} × βℕ)`. -/
def Space : Type := Quotient rel

instance : TopologicalSpace Space := inferInstanceAs (TopologicalSpace (Quotient rel))

/-- Quotient map `Gated.Space × βℕ → Space`. -/
def mkQ (p : Gated.Space × Ultrafilter ℕ) : Space := Quotient.mk rel p

/-- The collapsed apex point `{baseG} × βℕ`. -/
def apex : Space := mkQ (baseG, pure 0)

instance : Nonempty Space := ⟨apex⟩

theorem isQuotientMap_mkQ : IsQuotientMap mkQ := by
  let : Setoid (Gated.Space × Ultrafilter ℕ) := rel
  exact isQuotientMap_quotient_mk'

theorem continuous_mkQ : Continuous mkQ := isQuotientMap_mkQ.continuous

theorem mkQ_surjective : Function.Surjective mkQ := isQuotientMap_mkQ.surjective

theorem mkQ_eq_apex_iff {p : Gated.Space × Ultrafilter ℕ} :
    mkQ p = apex ↔ p.1 = baseG := by
  constructor
  · intro h
    rcases Quotient.exact h with heq | ⟨h1, _⟩
    · exact congrArg Prod.fst heq
    · exact h1
  · intro h
    exact Quotient.sound (Or.inr ⟨h, rfl⟩)

theorem mkQ_eq_mkQ_iff {a b : Gated.Space × Ultrafilter ℕ} :
    mkQ a = mkQ b ↔ a = b ∨ (a.1 = baseG ∧ b.1 = baseG) :=
  Quotient.eq

instance : CompactSpace Space :=
  isCompact_univ_iff.mp (by
    rw [← mkQ_surjective.range_eq, ← image_univ]
    exact isCompact_univ.image continuous_mkQ)

instance : SeparableSpace Space := by
  have : SeparableSpace (Ultrafilter ℕ) :=
    denseRange_pure.separableSpace continuous_of_discreteTopology
  exact mkQ_surjective.denseRange.separableSpace continuous_mkQ

instance : T2Space Space := by
  constructor
  intro x y hne
  obtain ⟨⟨gx, ux⟩, rfl⟩ := mkQ_surjective x
  obtain ⟨⟨gy, uy⟩, rfl⟩ := mkQ_surjective y
  by_cases hxg : gx = baseG
  · have hyg : gy ≠ baseG := fun h ↦ hne (Quotient.sound (Or.inr ⟨hxg, h⟩))
    obtain ⟨U, V, hUo, hVo, h1, h2, hdisj⟩ := t2_separation hyg.symm
    let U' : Set Space := {q | ∀ p, mkQ p = q → p.1 ∈ U}
    let V' : Set Space := {q | ∀ p, mkQ p = q → p.1 ∈ V}
    have hU'pre : mkQ ⁻¹' U' = U ×ˢ Set.univ := by
      ext ⟨g, u⟩
      simp only [U', mem_preimage, mem_ofPred_eq, mem_prod]
      constructor
      · intro h; exact ⟨h (g, u) rfl, trivial⟩
      · intro hg p hp
        rcases mkQ_eq_mkQ_iff.mp hp with rfl | ⟨h1', h2'⟩
        · exact hg.1
        · exact h1'.symm ▸ h2' ▸ hg.1
    have hV'pre : mkQ ⁻¹' V' = V ×ˢ Set.univ := by
      ext ⟨g, u⟩
      simp only [V', mem_preimage, mem_ofPred_eq, mem_prod]
      constructor
      · intro h; exact ⟨h (g, u) rfl, trivial⟩
      · intro hg p hp
        rcases mkQ_eq_mkQ_iff.mp hp with rfl | ⟨h1', h2'⟩
        · exact hg.1
        · exact h1'.symm ▸ h2' ▸ hg.1
    have hU'o : IsOpen U' := isQuotientMap_mkQ.isOpen_preimage.mp
      (hU'pre.symm ▸ hUo.prod isOpen_univ)
    have hV'o : IsOpen V' := isQuotientMap_mkQ.isOpen_preimage.mp
      (hV'pre.symm ▸ hVo.prod isOpen_univ)
    refine ⟨U', V', hU'o, hV'o, ?_, ?_, ?_⟩
    · change (gx, ux) ∈ mkQ ⁻¹' U'; rw [hU'pre]; exact ⟨hxg ▸ h1, trivial⟩
    · change (gy, uy) ∈ mkQ ⁻¹' V'; rw [hV'pre]; exact ⟨h2, trivial⟩
    · rw [Set.disjoint_left]
      intro q hqU hqV
      obtain ⟨p, rfl⟩ := mkQ_surjective q
      exact disjoint_left.mp hdisj (hqU p rfl) (hqV p rfl)
  · by_cases hyg : gy = baseG
    · obtain ⟨U, V, hUo, hVo, h1, h2, hdisj⟩ := t2_separation hxg
      let U' : Set Space := {q | ∀ p, mkQ p = q → p.1 ∈ U}
      let V' : Set Space := {q | ∀ p, mkQ p = q → p.1 ∈ V}
      have hU'pre : mkQ ⁻¹' U' = U ×ˢ Set.univ := by
        ext ⟨g, u⟩
        simp only [U', mem_preimage, mem_ofPred_eq, mem_prod]
        constructor
        · intro h; exact ⟨h (g, u) rfl, trivial⟩
        · intro hg p hp
          rcases mkQ_eq_mkQ_iff.mp hp with rfl | ⟨h1', h2'⟩
          · exact hg.1
          · exact h1'.symm ▸ h2' ▸ hg.1
      have hV'pre : mkQ ⁻¹' V' = V ×ˢ Set.univ := by
        ext ⟨g, u⟩
        simp only [V', mem_preimage, mem_ofPred_eq, mem_prod]
        constructor
        · intro h; exact ⟨h (g, u) rfl, trivial⟩
        · intro hg p hp
          rcases mkQ_eq_mkQ_iff.mp hp with rfl | ⟨h1', h2'⟩
          · exact hg.1
          · exact h1'.symm ▸ h2' ▸ hg.1
      have hU'o : IsOpen U' := isQuotientMap_mkQ.isOpen_preimage.mp
        (hU'pre.symm ▸ hUo.prod isOpen_univ)
      have hV'o : IsOpen V' := isQuotientMap_mkQ.isOpen_preimage.mp
        (hV'pre.symm ▸ hVo.prod isOpen_univ)
      refine ⟨U', V', hU'o, hV'o, ?_, ?_, ?_⟩
      · change (gx, ux) ∈ mkQ ⁻¹' U'; rw [hU'pre]; exact ⟨h1, trivial⟩
      · change (gy, uy) ∈ mkQ ⁻¹' V'; rw [hV'pre]; exact ⟨hyg ▸ h2, trivial⟩
      · rw [Set.disjoint_left]
        intro q hqU hqV
        obtain ⟨p, rfl⟩ := mkQ_surjective q
        exact disjoint_left.mp hdisj (hqU p rfl) (hqV p rfl)
    · have hpne : (gx, ux) ≠ (gy, uy) := fun h ↦ hne (congrArg mkQ h)
      obtain ⟨O1, O2, hO1o, hO2o, h1, h2, hdisj⟩ := t2_separation hpne
      let O1' : Set (Gated.Space × Ultrafilter ℕ) := O1 ∩ ({p | p.1 ≠ baseG})
      let O2' : Set (Gated.Space × Ultrafilter ℕ) := O2 ∩ ({p | p.1 ≠ baseG})
      have hne_o : IsOpen {p : Gated.Space × Ultrafilter ℕ | p.1 ≠ baseG} :=
        isOpen_ne.preimage continuous_fst
      have hsat : ∀ S : Set (Gated.Space × Ultrafilter ℕ),
          (∀ p ∈ S, p.1 ≠ baseG) → mkQ ⁻¹' (mkQ '' S) = S := by
        intro S hS
        ext a
        simp only [mem_preimage, mem_image]
        constructor
        · rintro ⟨b, hbS, heq⟩
          rcases mkQ_eq_mkQ_iff.mp heq with rfl | ⟨hb, _⟩
          · exact hbS
          · exact (hS b hbS hb).elim
        · intro haS; exact ⟨a, haS, rfl⟩
      have h1o : IsOpen (mkQ '' O1') := isQuotientMap_mkQ.isOpen_preimage.mp
        (by rw [hsat O1' fun _ h ↦ h.2]; exact hO1o.inter hne_o)
      have h2o : IsOpen (mkQ '' O2') := isQuotientMap_mkQ.isOpen_preimage.mp
        (by rw [hsat O2' fun _ h ↦ h.2]; exact hO2o.inter hne_o)
      refine ⟨mkQ '' O1', mkQ '' O2', h1o, h2o, ⟨(gx, ux), ⟨h1, hxg⟩, rfl⟩,
        ⟨(gy, uy), ⟨h2, hyg⟩, rfl⟩, ?_⟩
      rw [Set.disjoint_left]
      rintro _ ⟨a, ⟨ha1, han⟩, rfl⟩ ⟨b, ⟨hb2, hbn⟩, heq⟩
      rcases mkQ_eq_mkQ_iff.mp heq with rfl | ⟨hbg, _⟩
      · exact disjoint_left.mp hdisj ha1 hb2
      · exact hbn hbg

instance : ConnectedSpace Space := by
  have hpre : PreconnectedSpace Space := ⟨by
    have huniv : (Set.univ : Set Space) = ⋃ u : Ultrafilter ℕ, mkQ '' (Set.univ ×ˢ {u}) := by
      ext q
      simp only [mem_univ, mem_iUnion, mem_image, mem_prod, mem_singleton_iff, true_iff]
      obtain ⟨⟨g, u⟩, rfl⟩ := mkQ_surjective q
      exact ⟨u, (g, u), ⟨trivial, rfl⟩, rfl⟩
    rw [huniv]
    refine isPreconnected_iUnion ⟨apex, mem_iInter.mpr fun u ↦
        ⟨(baseG, u), ⟨trivial, rfl⟩, mkQ_eq_apex_iff.mpr rfl⟩⟩ fun u ↦ ?_
    exact (isPreconnected_univ.prod isPreconnected_singleton).image mkQ continuous_mkQ.continuousOn⟩
  exact { toPreconnectedSpace := hpre, toNonempty := inferInstance }

/-- The first-coordinate projection `Space → Gated.Space`. -/
def projG : Space → Gated.Space :=
  Quotient.lift Prod.fst fun _ _ h ↦ h.elim (congrArg Prod.fst) fun ⟨h1, h2⟩ ↦ h1.trans h2.symm

theorem continuous_projG : Continuous projG :=
  continuous_fst.quotient_lift _

theorem isOpenEmbedding_compl :
    IsOpenEmbedding
      (fun p : {g : Gated.Space // g ≠ baseG} × Ultrafilter ℕ ↦ mkQ (p.1.val, p.2)) := by
  let f := fun p : {g : Gated.Space // g ≠ baseG} × Ultrafilter ℕ ↦ mkQ (p.1.val, p.2)
  have hf_cont : Continuous f :=
    continuous_mkQ.comp ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd)
  have hf_inj : Function.Injective f := by
    intro ⟨⟨g1, h1⟩, u1⟩ ⟨⟨g2, h2⟩, u2⟩ heq
    rcases mkQ_eq_mkQ_iff.mp heq with h | ⟨hg, _⟩
    · rcases Prod.mk.inj h with ⟨rfl, rfl⟩; rfl
    · exact (h1 hg).elim
  have hf_open : IsOpenMap f := by
    intro U hUo
    let emb : {g : Gated.Space // g ≠ baseG} × Ultrafilter ℕ → Gated.Space × Ultrafilter ℕ :=
      fun p ↦ (p.1.val, p.2)
    have hemb_open : IsOpenEmbedding emb :=
      (isOpen_ne.isOpenEmbedding_subtypeVal).prodMap IsOpenEmbedding.id
    have hsat : mkQ ⁻¹' (f '' U) = emb '' U := by
      ext a
      simp only [mem_preimage, mem_image]
      constructor
      · rintro ⟨p, hpU, heq⟩
        rcases mkQ_eq_mkQ_iff.mp heq with h | ⟨hp1, _⟩
        · exact ⟨p, hpU, h⟩
        · exact (p.1.property hp1).elim
      · rintro ⟨p, hpU, rfl⟩
        exact ⟨p, hpU, rfl⟩
    rw [← isQuotientMap_mkQ.isOpen_preimage, hsat]
    exact hemb_open.isOpenMap U hUo
  exact IsOpenEmbedding.of_continuous_injective_isOpenMap hf_cont hf_inj hf_open

/-- `Space` is not locally connected. -/
theorem not_locallyConnected : ¬LocallyConnectedSpace Space := by
  intro hlc
  obtain ⟨g₁, hg₁⟩ := exists_ne baseG
  let u : Ultrafilter ℕ := Ultrafilter.of cofinite
  have hu_nonprinc : ∀ n : ℕ, u ≠ pure n := fun n heq ↦ by
    have hmem : ({n}ᶜ : Set ℕ) ∈ (u : Filter ℕ) :=
      Ultrafilter.of_le cofinite (mem_cofinite.mpr (by simp))
    rw [heq] at hmem
    exact hmem rfl
  let f : {g : Gated.Space // g ≠ baseG} × Ultrafilter ℕ → Space := fun p ↦ mkQ (p.1.val, p.2)
  let p₀ : {g : Gated.Space // g ≠ baseG} × Ultrafilter ℕ := (⟨g₁, hg₁⟩, u)
  have hcomp_open : IsOpen ({apex}ᶜ : Set Space) := isClosed_singleton.isOpen_compl
  have hp₀_ne : f p₀ ≠ apex := fun h ↦ hg₁ (mkQ_eq_apex_iff.mp h)
  obtain ⟨V, hVn, hVconn, hVsub⟩ := (locallyConnectedSpace_iff_connected_subsets.mp hlc)
    (f p₀) ({apex}ᶜ) (hcomp_open.mem_nhds hp₀_ne)
  obtain ⟨W, hWV, hWo, hp₀W⟩ := mem_nhds_iff.mp hVn
  have hV_range : V ⊆ range f := by
    intro q hqV
    obtain ⟨⟨g, v⟩, rfl⟩ := mkQ_surjective q
    have hg : g ≠ baseG := fun h ↦ hVsub hqV (mkQ_eq_apex_iff.mpr h)
    exact ⟨(⟨g, hg⟩, v), rfl⟩
  have hpre_conn : IsPreconnected (f ⁻¹' V) := by
    have heq : f '' (f ⁻¹' V) = V := image_preimage_eq_iff.mpr hV_range
    exact isOpenEmbedding_compl.isInducing.isPreconnected_image.mp (by
      change IsPreconnected (f '' (f ⁻¹' V)); rw [heq]; exact hVconn)
  have hsnd_conn : IsPreconnected (Prod.snd '' (f ⁻¹' V)) :=
    hpre_conn.image Prod.snd continuous_snd.continuousOn
  have hu_mem : u ∈ Prod.snd '' (f ⁻¹' V) := ⟨p₀, hWV hp₀W, rfl⟩
  have hsnd_nhd : Prod.snd '' (f ⁻¹' V) ∈ 𝓝 u := by
    have hpreW_o : IsOpen (f ⁻¹' W) := hWo.preimage isOpenEmbedding_compl.continuous
    have himg_o : IsOpen (Prod.snd '' (f ⁻¹' W)) := isOpenMap_snd _ hpreW_o
    exact Filter.mem_of_superset (himg_o.mem_nhds ⟨p₀, hp₀W, rfl⟩)
      (image_mono (preimage_mono hWV))
  have hsnd_sub : (Prod.snd '' (f ⁻¹' V)).Subsingleton :=
    TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hsnd_conn
  have hu_open : IsOpen ({u} : Set (Ultrafilter ℕ)) := by
    have heq : Prod.snd '' (f ⁻¹' V) = {u} :=
      subset_antisymm (fun v hv ↦ hsnd_sub hv hu_mem) (singleton_subset_iff.mpr hu_mem)
    rw [isOpen_iff_mem_nhds]
    intro v hv
    rw [mem_singleton_iff.mp hv, ← heq]
    exact hsnd_nhd
  obtain ⟨n, hn⟩ := denseRange_pure.exists_mem_open hu_open ⟨u, rfl⟩
  exact hu_nonprinc n (mem_singleton_iff.mp hn).symm

/-- `Space` is sequentially discrete. -/
instance : SequentiallyDiscreteSpace Space := by
  constructor
  intro seq a hseq
  by_cases ha : a = apex
  · subst ha
    have hG : Tendsto (projG ∘ seq) atTop (𝓝 baseG) := by
      have h0 : projG apex = baseG := rfl
      rw [← h0]
      exact continuous_projG.continuousAt.tendsto.comp hseq
    have hev : ∀ᶠ k in atTop, projG (seq k) = baseG :=
      SequentiallyDiscreteSpace.eventually_eq_of_tendsto (projG ∘ seq) baseG hG
    filter_upwards [hev] with k hk
    obtain ⟨p, hp⟩ := mkQ_surjective (seq k)
    rw [← hp] at hk ⊢
    exact mkQ_eq_apex_iff.mpr hk
  · have hopen : IsOpen ({apex}ᶜ : Set Space) := isClosed_singleton.isOpen_compl
    have hev_ne : ∀ᶠ k in atTop, seq k ≠ apex := hseq.eventually (hopen.mem_nhds ha)
    let f : {g : Gated.Space // g ≠ baseG} × Ultrafilter ℕ → Space := fun p ↦ mkQ (p.1.val, p.2)
    have hrange : ∀ q : Space, q ≠ apex → ∃ p, f p = q := fun q hq ↦ by
      obtain ⟨⟨g, u⟩, rfl⟩ := mkQ_surjective q
      exact ⟨(⟨g, fun h ↦ hq (mkQ_eq_apex_iff.mpr h)⟩, u), rfl⟩
    obtain ⟨pa, hpa⟩ := hrange a ha
    have hseq_p : ∀ k, ∃ p, seq k ≠ apex → f p = seq k := fun k ↦ by
      by_cases hk : seq k = apex
      · exact ⟨pa, fun h ↦ (h hk).elim⟩
      · obtain ⟨p, hp⟩ := hrange (seq k) hk
        exact ⟨p, fun _ ↦ hp⟩
    choose ps hps using hseq_p
    have hps_lim : Tendsto ps atTop (𝓝 pa) := by
      rw [isOpenEmbedding_compl.isInducing.tendsto_nhds_iff]
      change Tendsto (f ∘ ps) atTop (𝓝 (f pa))
      rw [hpa]
      refine hseq.congr' ?_
      filter_upwards [hev_ne] with k hk
      exact (hps k hk).symm
    have h1 : ∀ᶠ k in atTop, (ps k).1.val = pa.1.val :=
      SequentiallyDiscreteSpace.eventually_eq_of_tendsto
        (fun k ↦ (ps k).1.val) pa.1.val
        ((continuous_subtypeVal.comp continuous_fst).continuousAt.tendsto.comp hps_lim)
    have h2 : ∀ᶠ k in atTop, (ps k).2 = pa.2 := by
      have : ExtremallyDisconnected (Ultrafilter ℕ) := StoneCechNaturals.extremallyDisconnected
      have : SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
        SequentiallyDiscreteSpace.of_extremallyDisconnected
      exact SequentiallyDiscreteSpace.eventually_eq_of_tendsto
        (fun k ↦ (ps k).2) pa.2
        (continuous_snd.continuousAt.tendsto.comp hps_lim)
    filter_upwards [hev_ne, h1, h2] with k hk h1k h2k
    rw [← hps k hk, ← hpa]
    congr 1
    exact Prod.ext (Subtype.ext h1k) h2k

/-- `Space` contains a copy of `βℕ`. -/
theorem containsBetaNat : ContainsBetaNat Space := by
  obtain ⟨g₁, hg₁⟩ := exists_ne baseG
  refine ⟨fun u ↦ mkQ (g₁, u), ?_⟩
  have hcont : Continuous (fun u : Ultrafilter ℕ ↦ mkQ (g₁, u)) :=
    continuous_mkQ.comp (continuous_const.prodMk continuous_id)
  have hinj : Function.Injective (fun u : Ultrafilter ℕ ↦ mkQ (g₁, u)) := fun u₁ u₂ h ↦ by
    rcases mkQ_eq_mkQ_iff.mp h with heq | ⟨hg, _⟩
    · exact congrArg Prod.snd heq
    · exact (hg₁ hg).elim
  exact (hcont.isClosedEmbedding hinj).isEmbedding

/-- `Space` has cardinality `2 ^ 𝔠`. -/
theorem card_eq : #Space = 2 ^ 𝔠 := by
  have hβ : #(Ultrafilter ℕ) = 2 ^ 𝔠 := by
    rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]
  apply le_antisymm
  · refine (mk_le_of_surjective mkQ_surjective).trans ?_
    rw [mk_prod, lift_id, lift_id, Gated.card, hβ]
    exact mul_le_of_le (aleph0_le_continuum.trans (cantor 𝔠).le) le_rfl le_rfl
  · obtain ⟨e, he⟩ := containsBetaNat
    rw [← hβ]
    exact mk_le_of_injective he.injective

/-- `ColimitPower` of the gated continuum: σ-compact, meagre, separable, connected, locally
connected, sequentially discrete, cardinality `2^𝔠`. -/
abbrev ColimitGated := ColimitPower.Space Gated.Space baseG

/-- `ColimitPower` of the gated `βℕ`-fan: σ-compact, meagre, separable, connected, non-locally
connected, sequentially discrete, cardinality `2^𝔠`. -/
abbrev ColimitFan := ColimitPower.Space Space apex

theorem not_isOpen_baseG : ¬IsOpen ({baseG} : Set Gated.Space) := by
  intro ho
  obtain ⟨g₁, hg₁⟩ := exists_ne baseG
  have hcl : IsClopen ({baseG} : Set Gated.Space) := ⟨isClosed_singleton, ho⟩
  have heq := isClopen_iff.mp hcl
  rcases heq with h0 | h1
  · exact (Set.eq_empty_iff_forall_notMem.mp h0 baseG rfl).elim
  · exact hg₁ (mem_singleton_iff.mp (h1.symm ▸ mem_univ g₁))

theorem not_isOpen_apex : ¬IsOpen ({apex} : Set Space) := by
  intro ho
  obtain ⟨g₁, hg₁⟩ := exists_ne baseG
  have hne : mkQ (g₁, pure 0) ≠ apex := fun h ↦ hg₁ (mkQ_eq_apex_iff.mp h)
  have hcl : IsClopen ({apex} : Set Space) := ⟨isClosed_singleton, ho⟩
  rcases isClopen_iff.mp hcl with h0 | h1
  · exact (Set.eq_empty_iff_forall_notMem.mp h0 apex rfl).elim
  · exact hne (mem_singleton_iff.mp (h1.symm ▸ mem_univ (mkQ (g₁, pure 0))))

theorem colimitGated_normal : NormalSpace ColimitGated := ColimitPower.normalSpace baseG
theorem colimitGated_meagre : IsMeagre (univ : Set ColimitGated) :=
  ColimitPower.isMeagre not_isOpen_baseG
theorem colimitGated_not_compact : ¬CompactSpace ColimitGated :=
  ColimitPower.not_compactSpace not_isOpen_baseG
theorem colimitGated_separable : SeparableSpace ColimitGated := ColimitPower.separableSpace baseG
theorem colimitGated_connected : ConnectedSpace ColimitGated := ColimitPower.connectedSpace baseG
theorem colimitGated_locallyConnected : LocallyConnectedSpace ColimitGated :=
  ColimitPower.locallyConnectedSpace baseG
theorem colimitGated_seqDiscrete : SequentiallyDiscreteSpace ColimitGated :=
  ColimitPower.sequentiallyDiscrete baseG
theorem colimitGated_beta : ContainsBetaNat ColimitGated :=
  ColimitPower.containsBetaNat baseG Gated.beta
theorem colimitGated_card : #ColimitGated = 2 ^ 𝔠 := by
  have : Infinite Gated.Space := by
    rw [← Cardinal.aleph0_le_mk_iff, Gated.card]
    exact aleph0_le_continuum.trans (cantor 𝔠).le
  rw [ColimitPower.card_eq baseG, Gated.card]

theorem colimitFan_normal : NormalSpace ColimitFan := ColimitPower.normalSpace apex
theorem colimitFan_meagre : IsMeagre (univ : Set ColimitFan) :=
  ColimitPower.isMeagre not_isOpen_apex
theorem colimitFan_not_compact : ¬CompactSpace ColimitFan :=
  ColimitPower.not_compactSpace not_isOpen_apex
theorem colimitFan_separable : SeparableSpace ColimitFan := ColimitPower.separableSpace apex
theorem colimitFan_connected : ConnectedSpace ColimitFan := ColimitPower.connectedSpace apex
theorem colimitFan_not_locallyConnected : ¬LocallyConnectedSpace ColimitFan :=
  fun h ↦ not_locallyConnected (ColimitPower.locallyConnected_of_colimit apex h)
theorem colimitFan_seqDiscrete : SequentiallyDiscreteSpace ColimitFan :=
  ColimitPower.sequentiallyDiscrete apex
theorem colimitFan_beta : ContainsBetaNat ColimitFan :=
  ColimitPower.containsBetaNat apex containsBetaNat
theorem colimitFan_card : #ColimitFan = 2 ^ 𝔠 := by
  have : Infinite Space := by
    rw [← Cardinal.aleph0_le_mk_iff, card_eq]
    exact aleph0_le_continuum.trans (cantor 𝔠).le
  rw [ColimitPower.card_eq apex, card_eq]

end TopologyByExample.GatedBetaFan
