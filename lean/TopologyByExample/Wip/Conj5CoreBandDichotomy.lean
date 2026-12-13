/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5QuasicomponentDescent
public import Mathlib.Topology.UrysohnsLemma

/-!
# Ambient biconnected Urysohn band dichotomy for the canonical core

Combining the first-splitting-stage theorem of `Conj5QuasicomponentDescent` with
Urysohn's lemma and ambient biconnectedness, we establish a structural
dichotomy in the non-closed-core regime (`hno`: no good Polish subspace admits a
closed countable dispersion set):

Given a nontrivial Polish biconnected space `X` without a dispersion point satisfying
`hno`, the first clopen split `Q α = A ∪ B` of the transfinite quasicomponent chain
separating `canonicalCore \ D` yields a closed countable subset `S₁ ⊆ X`, a good
Polish surviving component `Y := survivingComponent hX hno S₁` (closed in `S₁ᶜ`), and
a continuous map `f : S₁ᶜ → ℝ` into `[0, 1]` such that:

1. `f` maps `Y` onto `[0, 1]`;
2. the open band `f ⁻¹' Ioo 0 1` is **totally disconnected**;
3. every interior fiber `f ⁻¹' {t} ∩ Y` (`t ∈ Ioo 0 1`) is **closed in `Y`, totally
   disconnected, and uncountable**;
4. **Ambient biconnectedness dichotomy
   (`exists_urysohn_td_band_dichotomy_of_no_closedCountableCore`):**
   * **Outcome I (Continuum of closed uncountable TD dispersion fibers):** after
     deleting at most two points (`F₀ ∪ F₁`, each a subsingleton), on the good Polish
     subspace `Y' := Y \ (F₀ ∪ F₁)` every nondegenerate connected subset has image
     under `f` containing `Ioo 0 1`, every interior fiber `f ⁻¹' {t} ∩ Y'`
     (`t ∈ Ioo 0 1`) is a closed uncountable totally disconnected **dispersion set**
     of `Y'`, and every closed half-band `Y' ∩ {f ≤ t}` and `Y' ∩ {f ≥ t}`
     (`t ∈ Ioo 0 1`) is totally disconnected; or
   * **Outcome II (Closed subcandidate dispersed by one end):** there exist
     `t₀ ∈ Ioo 0 1` and a good Polish subspace `W ⊆ Y` (closed in `S₁ᶜ`,
     automatically proper because `f` maps `Y` onto `[0, 1]`) contained in either
     `{f ≤ t₀}` (dispersed by the closed set `W ∩ {f = 0}`) or `{t₀ ≤ f}` (dispersed
     by the closed set `W ∩ {f = 1}`), with `Y \ W` totally disconnected.

This file was written by Gemini (Google's AI model) via Antigravity working
under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Filter
open TopologyByExample.Conj5Restoration
open TopologyByExample.Conj5ClosedCoreObstruction
open TopologyByExample.Conj5QuasicomponentDescent

namespace TopologyByExample.Conj5CoreBandDichotomy

variable {X : Type*} [TopologicalSpace X]

/-- If `S` is closed in `X` and `E` is closed in `Sᶜ`, then `S ∪ Subtype.val '' E`
is closed in `X`. -/
private theorem isClosed_union_image_compl {S : Set X} (hSc : IsClosed S)
    {E : Set (Sᶜ : Set X)} (hEc : IsClosed E) :
    IsClosed (S ∪ Subtype.val '' E) := by
  rw [← isOpen_compl_iff]
  have hEq : (S ∪ Subtype.val '' E)ᶜ = Subtype.val '' Eᶜ := by
    ext x
    constructor
    · intro hx
      have hxS : x ∈ Sᶜ := fun h ↦ hx (Or.inl h)
      exact ⟨⟨x, hxS⟩, fun hE ↦ hx (Or.inr ⟨⟨x, hxS⟩, hE, rfl⟩), rfl⟩
    · rintro ⟨z, hzEc, rfl⟩ (hzS | ⟨w, hwE, hwEq⟩)
      · exact z.property hzS
      · exact hzEc ((Subtype.ext hwEq) ▸ hwE)
  rw [hEq]
  exact hSc.isOpen_compl.isOpenMap_subtypeVal Eᶜ hEc.isOpen_compl

/-- In a biconnected `T₁` space, if every member of a directed family `U i` is `Small`,
then a single subsingleton set `F` simultaneously disperses every `U i`. -/
private theorem exists_common_subsingleton_dispersion_of_directed [T1Space X] [BiconnectedSpace X]
    {ι : Type*} {U : ι → Set X}
    (hdir : ∀ i j, ∃ k, U i ⊆ U k ∧ U j ⊆ U k)
    (hsmall : ∀ i, Conj5Restoration.Small (U i)) :
    ∃ F : Set X, F.Subsingleton ∧ ∀ i, IsTotallyDisconnected (U i \ F) := by
  by_cases hall : ∀ i, IsTotallyDisconnected (U i)
  · exact ⟨∅, subsingleton_empty, fun i ↦ by simpa using hall i⟩
  push Not at hall
  obtain ⟨i₀, hi₀⟩ := hall
  obtain ⟨C₀, hC₀U, hC₀c, hC₀n, _, _⟩ := exists_maximal_component hi₀
  obtain ⟨p, hpC₀, hpdisp₀⟩ :=
    (hasDispersionPoint_iff_exists hC₀c).mp
      (hasDispersionPoint_of_small hC₀c hC₀n ((hsmall i₀).mono hC₀U))
  refine ⟨{p}, subsingleton_singleton, fun i ↦ ?_⟩
  intro B hBU hBc
  by_contra hBn
  have hBn' : B.Nontrivial := Set.not_subsingleton_iff.mp hBn
  have hBUi : B ⊆ U i := hBU.trans sdiff_subset
  have hpnotB : p ∉ B := fun hpB ↦ (hBU hpB).2 (mem_singleton p)
  obtain ⟨k, hi₀k, hik⟩ := hdir i₀ i
  have hmeet : (C₀ ∩ B).Nonempty := by
    by_contra hEmpty
    rw [Set.not_nonempty_iff_eq_empty] at hEmpty
    have hdisj : Disjoint C₀ B := Set.disjoint_iff_inter_eq_empty.mpr hEmpty
    exact (BiconnectedSpace.subsingleton_or_subsingleton hC₀c hBc hdisj).elim
      hC₀n.not_subsingleton hBn'.not_subsingleton
  obtain ⟨w, hwC₀, hwB⟩ := hmeet
  have hUconn : IsPreconnected (C₀ ∪ B) := hC₀c.union w hwC₀ hwB hBc
  have hUsub : C₀ ∪ B ⊆ U k := union_subset (hC₀U.trans hi₀k) (hBUi.trans hik)
  have hUnontriv : (C₀ ∪ B).Nontrivial := hC₀n.mono subset_union_left
  obtain ⟨q, hqU, hqdisp⟩ :=
    (hasDispersionPoint_iff_exists hUconn).mp
      (hasDispersionPoint_of_small hUconn hUnontriv ((hsmall k).mono hUsub))
  have hqC₀ : q ∈ C₀ := by
    by_contra hqnot
    have hsub : C₀ ⊆ (C₀ ∪ B) \ {q} := fun z hz ↦ ⟨Or.inl hz, fun hEq ↦ hqnot (hEq ▸ hz)⟩
    obtain ⟨a, ha, b, hb, hab⟩ := hC₀n
    exact hab (hqdisp C₀ hsub hC₀c ha hb)
  have hqp : q = p := by
    by_contra hne
    have hqdispC₀ : IsTotallyDisconnected (C₀ \ {q}) :=
      totallyDisconnected_mono hqdisp (sdiff_subset_sdiff subset_union_left Subset.rfl)
    let : BiconnectedSpace C₀ := biconnectedSpace_of_isPreconnected hC₀c
    have hqC₀_sub : (⟨q, hqC₀⟩ : C₀) ≠ ⟨p, hpC₀⟩ := fun h ↦ hne (congrArg Subtype.val h)
    have htd_p : IsTotallyDisconnected (({⟨p, hpC₀⟩} : Set C₀)ᶜ) := by
      intro s hs hsc
      have himg : Subtype.val '' s ⊆ C₀ \ {p} := by
        rintro _ ⟨z, hzs, rfl⟩
        exact ⟨z.property, fun hEq ↦ hs hzs (Subtype.ext hEq)⟩
      have hss := hpdisp₀ _ himg (hsc.image _ continuous_subtypeVal.continuousOn)
      intro a ha b hb
      exact Subtype.ext (hss ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)
    have htd_q : IsTotallyDisconnected (({⟨q, hqC₀⟩} : Set C₀)ᶜ) := by
      intro s hs hsc
      have himg : Subtype.val '' s ⊆ C₀ \ {q} := by
        rintro _ ⟨z, hzs, rfl⟩
        exact ⟨z.property, fun hEq ↦ hs hzs (Subtype.ext hEq)⟩
      have hss := hqdispC₀ _ himg (hsc.image _ continuous_subtypeVal.continuousOn)
      intro a ha b hb
      exact Subtype.ext (hss ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)
    have hcomp : connectedComponentIn ({⟨p, hpC₀⟩} : Set C₀)ᶜ ⟨q, hqC₀⟩ = {⟨q, hqC₀⟩} := by
      have hmem : (⟨q, hqC₀⟩ : C₀) ∈ ({⟨p, hpC₀⟩} : Set C₀)ᶜ := hqC₀_sub
      apply Subset.antisymm
      · intro z hz
        exact htd_p _ (connectedComponentIn_subset _ _) isPreconnected_connectedComponentIn
          hz (mem_connectedComponentIn hmem)
      · exact singleton_subset_iff.mpr (mem_connectedComponentIn hmem)
    have hconn_compl : IsPreconnected (({⟨q, hqC₀⟩} : Set C₀)ᶜ) := by
      have h := isPreconnected_compl_connectedComponentIn_compl (X := C₀)
        isPreconnected_singleton (x := ⟨q, hqC₀⟩) hqC₀_sub
      rwa [hcomp] at h
    have hss_q : (({⟨q, hqC₀⟩} : Set C₀)ᶜ).Subsingleton :=
      htd_q _ Subset.rfl hconn_compl
    -- Since `C₀` is nontrivial and `C₀ \ {q}` has at most 1 point (`p`), `C₀ = {p, q}` is a
    -- 2-point T₁ connected space, impossible!
    have htwo : ∀ z : C₀, z = ⟨p, hpC₀⟩ ∨ z = ⟨q, hqC₀⟩ := fun z ↦ by
      by_cases hzq : z = ⟨q, hqC₀⟩
      · exact Or.inr hzq
      · exact Or.inl (hss_q hzq (Ne.symm hqC₀_sub))
    have hopen_p : IsOpen ({⟨p, hpC₀⟩} : Set C₀) := by
      have hEq : ({⟨p, hpC₀⟩} : Set C₀) = ({⟨q, hqC₀⟩} : Set C₀)ᶜ := by
        ext z
        simp only [mem_singleton_iff, mem_compl_iff]
        constructor
        · rintro rfl; exact Ne.symm hqC₀_sub
        · intro hzq; exact (htwo z).resolve_right hzq
      rw [hEq]
      exact isClosed_singleton.isOpen_compl
    have hopen_q : IsOpen ({⟨q, hqC₀⟩} : Set C₀) := by
      have hEq : ({⟨q, hqC₀⟩} : Set C₀) = ({⟨p, hpC₀⟩} : Set C₀)ᶜ := by
        ext z
        simp only [mem_singleton_iff, mem_compl_iff]
        constructor
        · rintro rfl; exact hqC₀_sub
        · intro hzp; exact (htwo z).resolve_left hzp
      rw [hEq]
      exact isClosed_singleton.isOpen_compl
    have hC₀pre : PreconnectedSpace C₀ := BiconnectedSpace.toPreconnectedSpace
    obtain ⟨z, _, hzp, hzq⟩ := hC₀pre.isPreconnected_univ
      {⟨p, hpC₀⟩} {⟨q, hqC₀⟩} hopen_p hopen_q
      (fun z _ ↦ htwo z) ⟨⟨p, hpC₀⟩, mem_univ _, rfl⟩ ⟨⟨q, hqC₀⟩, mem_univ _, rfl⟩
    exact hqC₀_sub (hzq.symm.trans hzp)
  subst hqp
  have hBsub : B ⊆ (C₀ ∪ B) \ {q} := fun z hz ↦ ⟨Or.inr hz, fun hEq ↦ hpnotB (hEq ▸ hz)⟩
  obtain ⟨a, ha, b, hb, hab⟩ := hBn'
  exact hab (hqdisp B hBsub hBc ha hb)

/-- In a `T₁` Polish biconnected space, `survivingComponent hX hno S` is `Good`. -/
theorem good_survivingComponent [PolishSpace X] [BiconnectedSpace X]
    (hX : Good (Set.univ : Set X))
    (hno : ∀ C : Set X, Good C → ¬HasClosedCountableCore C)
    (S : ClosedCountable X) :
    Good (survivingComponent hX hno S) := by
  have hSopen : IsOpen S.valᶜ := S.property.1.isOpen_compl
  have hnotSmall : ¬Conj5Restoration.Small S.valᶜ :=
    not_small_compl_of_no_closedCountableCore hX hno S
  obtain ⟨x, hxSc, hGoodx⟩ := exists_good_connectedComponentIn hSopen.isGδ hnotSmall
  have hEq : connectedComponentIn S.valᶜ x = survivingComponent hX hno S := by
    obtain ⟨y, _, hQeq⟩ := survivingComponent_eq_connectedComponentIn hX hno S
    have hsub : connectedComponentIn S.valᶜ x ⊆ survivingComponent hX hno S :=
      survivingComponent_max hX hno S (connectedComponentIn_subset _ _)
        isPreconnected_connectedComponentIn hGoodx.nontrivial
    have hxQ : x ∈ connectedComponentIn S.valᶜ y := hQeq ▸ hsub (mem_connectedComponentIn hxSc)
    rw [hQeq, connectedComponentIn_eq hxQ]
  exact hEq ▸ hGoodx

/-- Every `survivingComponent hX hno S` is relatively closed in `Sᶜ`. -/
theorem isClosed_preimage_survivingComponent [PolishSpace X] [BiconnectedSpace X]
    (hX : Good (Set.univ : Set X))
    (hno : ∀ C : Set X, Good C → ¬HasClosedCountableCore C)
    (S : ClosedCountable X) :
    IsClosed (Subtype.val ⁻¹' survivingComponent hX hno S : Set (S.valᶜ : Set X)) := by
  have hEq : (Subtype.val ⁻¹' survivingComponent hX hno S : Set (S.valᶜ : Set X)) =
      Subtype.val ⁻¹' closure (survivingComponent hX hno S) := by
    ext ⟨z, hzSc⟩
    simp only [mem_preimage]
    constructor
    · exact fun h ↦ subset_closure h
    · intro hcl
      have : z ∈ closure (survivingComponent hX hno S) \ S.val := ⟨hcl, hzSc⟩
      exact (closure_survivingComponent_diff hX hno S) ▸ this
  rw [hEq]
  exact isClosed_closure.preimage continuous_subtypeVal

/-- Helper: any interior fiber of a continuous map `f : S₁ᶜ → ℝ` taking values `0` and `1`
at two points of `canonicalCore \ S₁` meets `survivingComponent hX hno S₁` uncountably. -/
private theorem not_countable_interior_fiber_survivingComponent
    [PolishSpace X] [BiconnectedSpace X]
    (hX : Good (Set.univ : Set X))
    (hno : ∀ C : Set X, Good C → ¬HasClosedCountableCore C)
    (S₁ : ClosedCountable X) (f : (S₁.valᶜ : Set X) → ℝ) (hf_cont : Continuous f)
    {a₁ b₁ : (S₁.valᶜ : Set X)} (haK : a₁.val ∈ canonicalCore hX hno)
    (hbK : b₁.val ∈ canonicalCore hX hno) (hfa : f a₁ = 0) (hfb : f b₁ = 1)
    {t : ℝ} (ht : t ∈ Set.Ioo (0 : ℝ) 1) :
    ¬({z : (S₁.valᶜ : Set X) | z.val ∈ survivingComponent hX hno S₁ ∧ f z = t}).Countable := by
  intro hFcount
  let Ft : Set (S₁.valᶜ : Set X) :=
    {z | z.val ∈ survivingComponent hX hno S₁ ∧ f z = t}
  have hFtc : IsClosed Ft :=
    (isClosed_preimage_survivingComponent hX hno S₁).inter
      (isClosed_singleton.preimage hf_cont)
  let St_set : Set X := S₁.val ∪ Subtype.val '' Ft
  have hStc : IsClosed St_set := isClosed_union_image_compl S₁.property.1 hFtc
  have hStcount : St_set.Countable := S₁.property.2.union (hFcount.image _)
  let St : ClosedCountable X := ⟨St_set, hStc, hStcount⟩
  have haSt : a₁.val ∉ St.val := by
    rintro (h | ⟨w, ⟨_, hwt⟩, hwEq⟩)
    · exact a₁.property h
    · have : w = a₁ := Subtype.ext hwEq
      rw [this, hfa] at hwt
      exact (ne_of_lt ht.1) hwt
  have hbSt : b₁.val ∉ St.val := by
    rintro (h | ⟨w, ⟨_, hwt⟩, hwEq⟩)
    · exact b₁.property h
    · have : w = b₁ := Subtype.ext hwEq
      rw [this, hfb] at hwt
      exact (ne_of_gt ht.2) hwt
  have hQSt_subY : survivingComponent hX hno St ⊆ survivingComponent hX hno S₁ :=
    survivingComponent_anti hX hno subset_union_left
  have haQSt : a₁ ∈ (Subtype.val ⁻¹' survivingComponent hX hno St : Set (S₁.valᶜ : Set X)) :=
    canonicalCore_diff_subset_survivingComponent hX hno St ⟨haK, haSt⟩
  have hbQSt : b₁ ∈ (Subtype.val ⁻¹' survivingComponent hX hno St : Set (S₁.valᶜ : Set X)) :=
    canonicalCore_diff_subset_survivingComponent hX hno St ⟨hbK, hbSt⟩
  have hQSt_pre : IsPreconnected
      (Subtype.val ⁻¹' survivingComponent hX hno St : Set (S₁.valᶜ : Set X)) := by
    have hEq : Subtype.val ''
        (Subtype.val ⁻¹' survivingComponent hX hno St : Set (S₁.valᶜ : Set X)) =
        survivingComponent hX hno St :=
      image_preimage_eq_iff.mpr (by
        rw [Subtype.range_coe]
        exact hQSt_subY.trans (survivingComponent_subset hX hno S₁))
    exact Topology.IsInducing.subtypeVal.isPreconnected_image.mp
      (hEq.symm ▸ survivingComponent_isPreconnected hX hno St)
  have htMem : t ∈ f '' (Subtype.val ⁻¹' survivingComponent hX hno St) :=
    (hQSt_pre.image f hf_cont.continuousOn).Icc_subset ⟨a₁, haQSt, hfa⟩ ⟨b₁, hbQSt, hfb⟩
      ⟨le_of_lt ht.1, le_of_lt ht.2⟩
  obtain ⟨z, hzQSt, hzft⟩ := htMem
  exact survivingComponent_subset hX hno St hzQSt (Or.inr ⟨z, ⟨hQSt_subY hzQSt, hzft⟩, rfl⟩)

/-- **Urysohn Band Construction from the First Quasicomponent Split:**
under `hno`, there exist a closed countable set `S₁ ⊆ X`, its good surviving component
`Y := survivingComponent hX hno S₁`, and a continuous map `f : S₁ᶜ → ℝ` into `[0, 1]`
such that:
* `f` maps `Y` onto `[0, 1]` (with `canonicalCore \ S₁` hitting both `0` and `1`);
* the open band `f ⁻¹' Ioo 0 1` is **totally disconnected**;
* every interior fiber `f ⁻¹' {t} ∩ Y` (`t ∈ Ioo 0 1`) is **closed in `Y`, totally
  disconnected, and uncountable**. -/
theorem exists_urysohn_td_band_of_no_closedCountableCore
    [PolishSpace X] [BiconnectedSpace X]
    (hX : Good (Set.univ : Set X))
    (hno : ∀ C : Set X, Good C → ¬HasClosedCountableCore C) :
    ∃ (S₁ : ClosedCountable X) (f : (S₁.valᶜ : Set X) → ℝ),
      Continuous f ∧
      (∀ z, f z ∈ Set.Icc (0 : ℝ) 1) ∧
      (∃ a : (S₁.valᶜ : Set X), a.val ∈ canonicalCore hX hno ∧ f a = 0) ∧
      (∃ b : (S₁.valᶜ : Set X), b.val ∈ canonicalCore hX hno ∧ f b = 1) ∧
      Set.Icc (0 : ℝ) 1 ⊆ f '' (Subtype.val ⁻¹' survivingComponent hX hno S₁) ∧
      IsTotallyDisconnected (Subtype.val '' (f ⁻¹' Set.Ioo (0 : ℝ) 1)) ∧
      ∀ t ∈ Set.Ioo (0 : ℝ) 1,
        ¬({z : (S₁.valᶜ : Set X) | z.val ∈ survivingComponent hX hno S₁ ∧ f z = t}).Countable := by
  classical
  obtain ⟨D, hDc, hTd⟩ := exists_countable_dispersion_set_of_polishSpace_biconnected (X := X)
  have hKne : (canonicalCore hX hno \ D).Nonempty := by
    by_contra hEmpty
    rw [Set.not_nonempty_iff_eq_empty] at hEmpty
    exact not_countable_canonicalCore hX hno (hDc.mono fun x hx ↦ by
      by_contra hxD
      have : x ∈ (∅ : Set X) := hEmpty ▸ ⟨hx, hxD⟩
      exact this)
  obtain ⟨x, hxK, hxD⟩ := hKne
  let x₀ : (Dᶜ : Set X) := ⟨x, hxD⟩
  obtain ⟨α, _, _, hKQ, hKnotQ1, _, _, _, _, _, _⟩ :=
    exists_first_splitting_stage_not_countably_separable hX hno hDc hTd x₀ hxK
  set Q := transfiniteQuasicomponent x₀ α
  have hQc : IsClosed Q := isClosed_transfiniteQuasicomponent x₀ α
  have hQ1eq : transfiniteQuasicomponent x₀ (α + 1) = quasicomponentIn Q x₀ :=
    transfiniteQuasicomponent_add_one x₀ α
  obtain ⟨y₀, hyK, hynot⟩ := Set.not_subset.mp (hQ1eq ▸ hKnotQ1)
  have hx₀Q : x₀ ∈ Q := hKQ hxK
  have hy₀Q : y₀ ∈ Q := hKQ hyK
  have hsplit : ∃ P : Set Q, IsClopen P ∧ (⟨x₀, hx₀Q⟩ : Q) ∈ P ∧ (⟨y₀, hy₀Q⟩ : Q) ∉ P := by
    by_contra hall
    push Not at hall
    exact hynot ⟨hy₀Q, fun P hPcl ⟨_, hxP⟩ _ ↦ hall P hPcl hxP⟩
  obtain ⟨P, hPcl, hxP, hyP⟩ := hsplit
  let A_T : Set (Dᶜ : Set X) := Subtype.val '' P
  let B_T : Set (Dᶜ : Set X) := Subtype.val '' Pᶜ
  have hATc : IsClosed A_T := hQc.isClosedMap_subtypeVal P hPcl.isClosed
  have hBTc : IsClosed B_T := hQc.isClosedMap_subtypeVal Pᶜ hPcl.compl.isClosed
  have hABT : Disjoint A_T B_T := by
    rw [disjoint_left]
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, hEq⟩
    exact hb ((Subtype.ext hEq) ▸ ha)
  have hQT : A_T ∪ B_T = Q := by
    rw [← image_union, union_compl_self, image_univ, Subtype.range_coe]
  let A : Set X := Subtype.val '' A_T
  let B : Set X := Subtype.val '' B_T
  let S₀ : Set X := closure A ∩ closure B
  have hS₀c : IsClosed S₀ := isClosed_closure.inter isClosed_closure
  have hS₀subD : S₀ ⊆ D := by
    intro z ⟨hzA, hzB⟩
    by_contra hzD
    obtain ⟨FA, hFAc, hFAeq⟩ := isClosed_induced_iff.mp hATc
    obtain ⟨FB, hFBc, hFBeq⟩ := isClosed_induced_iff.mp hBTc
    have hAsubFA : A ⊆ FA := by
      rintro _ ⟨w, hw, rfl⟩
      exact (hFAeq ▸ hw : w ∈ Subtype.val ⁻¹' FA)
    have hBsubFB : B ⊆ FB := by
      rintro _ ⟨w, hw, rfl⟩
      exact (hFBeq ▸ hw : w ∈ Subtype.val ⁻¹' FB)
    have hzAT : (⟨z, hzD⟩ : (Dᶜ : Set X)) ∈ A_T :=
      hFAeq ▸ (closure_minimal hAsubFA hFAc hzA)
    have hzBT : (⟨z, hzD⟩ : (Dᶜ : Set X)) ∈ B_T :=
      hFBeq ▸ (closure_minimal hBsubFB hFBc hzB)
    exact Set.disjoint_left.mp hABT hzAT hzBT
  have hS₀count : S₀.Countable := hDc.mono hS₀subD
  let FA₀ : Set (S₀ᶜ : Set X) := Subtype.val ⁻¹' closure A
  let FB₀ : Set (S₀ᶜ : Set X) := Subtype.val ⁻¹' closure B
  have hFA₀c : IsClosed FA₀ := isClosed_closure.preimage continuous_subtypeVal
  have hFB₀c : IsClosed FB₀ := isClosed_closure.preimage continuous_subtypeVal
  have hFAB₀ : Disjoint FA₀ FB₀ := by
    rw [disjoint_left]
    intro z hzA hzB
    exact z.property ⟨hzA, hzB⟩
  let : NormalSpace (S₀ᶜ : Set X) := inferInstance
  obtain ⟨f₀, hf₀0, hf₀1, hf₀range⟩ :=
    exists_continuous_zero_one_of_isClosed hFA₀c hFB₀c hFAB₀
  let M : Set X := Subtype.val '' (f₀ ⁻¹' Set.Ioo (0 : ℝ) 1)
  have hMo : IsOpen M :=
    hS₀c.isOpen_compl.isOpenMap_subtypeVal _ (isOpen_Ioo.preimage f₀.continuous)
  have hMKsubD : M ∩ canonicalCore hX hno ⊆ D := by
    rintro z ⟨⟨w, hwIoo, rfl⟩, hwK⟩
    by_contra hwD
    have hwQ : (⟨w.val, hwD⟩ : (Dᶜ : Set X)) ∈ Q := hKQ hwK
    rcases (hQT.symm ▸ hwQ) with hwA | hwB
    · have hw0 : f₀ w = 0 := hf₀0 (subset_closure ⟨⟨w.val, hwD⟩, hwA, rfl⟩)
      exact (ne_of_gt hwIoo.1) hw0
    · have hw1 : f₀ w = 1 := hf₀1 (subset_closure ⟨⟨w.val, hwD⟩, hwB, rfl⟩)
      exact (ne_of_lt hwIoo.2) hw1
  have hSmallM : Conj5Restoration.Small M := by
    by_contra hnotSmall
    obtain ⟨C, hCM, hCgood⟩ := exists_good_component hMo.isGδ hnotSmall
    obtain ⟨Fcore, hFcore_sub, _, hFcore_td⟩ :=
      exists_atMostOne_puncture_canonicalCore_dispersion hX hno
    let SC : Set X := C ∩ (canonicalCore hX hno ∪ Fcore)
    have hSCcore : HasClosedCountableCore C := by
      refine ⟨SC, inter_subset_left, ?_, ?_, ?_⟩
      · have hEq : (Subtype.val ⁻¹' SC : Set C) =
            Subtype.val ⁻¹' (canonicalCore hX hno ∪ Fcore) := by
          ext z; simp [SC]
        rw [hEq]
        exact ((isClosed_canonicalCore hX hno).union hFcore_sub.finite.isClosed).preimage
          continuous_subtypeVal
      · have hsub : SC ⊆ D ∪ Fcore := by
          rintro z ⟨hzC, hzK | hzF⟩
          · exact Or.inl (hMKsubD ⟨hCM hzC, hzK⟩)
          · exact Or.inr hzF
        exact (hDc.union hFcore_sub.countable).mono hsub
      · refine totallyDisconnected_mono hFcore_td ?_
        rintro z ⟨hzC, hznot⟩ (hzK | hzF)
        · exact hznot ⟨hzC, Or.inl hzK⟩
        · exact hznot ⟨hzC, Or.inr hzF⟩
    exact hno C hCgood hSCcore
  obtain ⟨Fband, hFband_sub, hFband_td⟩ := small_iff_subsingleton_dispersion.mp hSmallM
  let Fband' : Set X := Fband ∩ M
  have hFband'_sub : Fband'.Subsingleton := hFband_sub.anti inter_subset_left
  have hMdiff_td : IsTotallyDisconnected (M \ Fband') := by
    have hEq : M \ Fband' = M \ Fband := by ext z; simp [Fband']
    rw [hEq]
    exact hFband_td
  let S₁_set : Set X := S₀ ∪ Fband'
  have hS₁c : IsClosed S₁_set := hS₀c.union hFband'_sub.finite.isClosed
  have hS₁count : S₁_set.Countable := hS₀count.union hFband'_sub.countable
  let S₁ : ClosedCountable X := ⟨S₁_set, hS₁c, hS₁count⟩
  have hS₀S₁ : S₀ ⊆ S₁.val := subset_union_left
  let incl : (S₁.valᶜ : Set X) → (S₀ᶜ : Set X) := fun z ↦ ⟨z.val, fun h ↦ z.property (hS₀S₁ h)⟩
  have hincl_cont : Continuous incl := Continuous.subtype_mk continuous_subtypeVal _
  let f : (S₁.valᶜ : Set X) → ℝ := fun z ↦ f₀ (incl z)
  have hf_cont : Continuous f := f₀.continuous.comp hincl_cont
  have hx₀notM : x₀.val ∉ M := by
    rintro ⟨w, hwIoo, hwEq⟩
    have hw0 : f₀ w = 0 := hf₀0 (by
      change w.val ∈ closure A
      rw [hwEq]
      exact subset_closure ⟨x₀, ⟨⟨x₀, hx₀Q⟩, hxP, rfl⟩, rfl⟩)
    exact (ne_of_gt hwIoo.1) hw0
  have hy₀notM : y₀.val ∉ M := by
    rintro ⟨w, hwIoo, hwEq⟩
    have hw1 : f₀ w = 1 := hf₀1 (by
      change w.val ∈ closure B
      rw [hwEq]
      exact subset_closure ⟨y₀, ⟨⟨y₀, hy₀Q⟩, hyP, rfl⟩, rfl⟩)
    exact (ne_of_lt hwIoo.2) hw1
  have hx₀notS₁ : x₀.val ∉ S₁.val := by
    rintro (h | h)
    · exact x₀.property (hS₀subD h)
    · exact hx₀notM h.2
  have hy₀notS₁ : y₀.val ∉ S₁.val := by
    rintro (h | h)
    · exact y₀.property (hS₀subD h)
    · exact hy₀notM h.2
  let a₁ : (S₁.valᶜ : Set X) := ⟨x₀.val, hx₀notS₁⟩
  let b₁ : (S₁.valᶜ : Set X) := ⟨y₀.val, hy₀notS₁⟩
  have hfa : f a₁ = 0 := hf₀0 (subset_closure ⟨x₀, ⟨⟨x₀, hx₀Q⟩, hxP, rfl⟩, rfl⟩)
  have hfb : f b₁ = 1 := hf₀1 (subset_closure ⟨y₀, ⟨⟨y₀, hy₀Q⟩, hyP, rfl⟩, rfl⟩)
  have haY : a₁ ∈ (Subtype.val ⁻¹' survivingComponent hX hno S₁ : Set (S₁.valᶜ : Set X)) :=
    canonicalCore_diff_subset_survivingComponent hX hno S₁ ⟨hxK, hx₀notS₁⟩
  have hbY : b₁ ∈ (Subtype.val ⁻¹' survivingComponent hX hno S₁ : Set (S₁.valᶜ : Set X)) :=
    canonicalCore_diff_subset_survivingComponent hX hno S₁ ⟨hyK, hy₀notS₁⟩
  have hYpre : IsPreconnected
      (Subtype.val ⁻¹' survivingComponent hX hno S₁ : Set (S₁.valᶜ : Set X)) := by
    have hEq : Subtype.val ''
        (Subtype.val ⁻¹' survivingComponent hX hno S₁ : Set (S₁.valᶜ : Set X)) =
        survivingComponent hX hno S₁ :=
      image_preimage_eq_iff.mpr
        (by rw [Subtype.range_coe]; exact survivingComponent_subset hX hno S₁)
    exact Topology.IsInducing.subtypeVal.isPreconnected_image.mp
      (hEq.symm ▸ survivingComponent_isPreconnected hX hno S₁)
  have hsurj : Set.Icc (0 : ℝ) 1 ⊆ f '' (Subtype.val ⁻¹' survivingComponent hX hno S₁) := by
    have hconnImg : IsPreconnected (f '' (Subtype.val ⁻¹' survivingComponent hX hno S₁)) :=
      hYpre.image f hf_cont.continuousOn
    exact hconnImg.Icc_subset ⟨a₁, haY, hfa⟩ ⟨b₁, hbY, hfb⟩
  have hband_td : IsTotallyDisconnected (Subtype.val '' (f ⁻¹' Set.Ioo (0 : ℝ) 1)) := by
    refine totallyDisconnected_mono hMdiff_td ?_
    rintro _ ⟨z, hzIoo, rfl⟩
    refine ⟨⟨incl z, hzIoo, rfl⟩, fun hF ↦ z.property (Or.inr hF)⟩
  refine ⟨S₁, f, hf_cont, fun z ↦ hf₀range (incl z), ⟨a₁, hxK, hfa⟩, ⟨b₁, hyK, hfb⟩,
    hsurj, hband_td, fun t ht ↦
      not_countable_interior_fiber_survivingComponent hX hno S₁ f hf_cont (a₁ := a₁) (b₁ := b₁)
        hxK hyK hfa hfb ht⟩

/-- Helper for Outcome II: a nonsmall closed half-band inside `Y = survivingComponent hX hno S₁`
contains a good connected component `W ⊆ Y` that is relatively closed in `S₁ᶜ`, with `Y \ W`
totally disconnected. -/
private theorem exists_good_closed_halfband_component [PolishSpace X] [BiconnectedSpace X]
    (hX : Good (Set.univ : Set X))
    (hno : ∀ C : Set X, Good C → ¬HasClosedCountableCore C)
    (S₁ : ClosedCountable X) (f : (S₁.valᶜ : Set X) → ℝ) (hf_cont : Continuous f)
    {I : Set ℝ} (hIc : IsClosed I)
    (hnotSmall :
      ¬Conj5Restoration.Small (survivingComponent hX hno S₁ ∩ Subtype.val '' (f ⁻¹' I))) :
    ∃ W : Set X,
      W ⊆ survivingComponent hX hno S₁ ∧ W ⊆ Subtype.val '' (f ⁻¹' I) ∧
      Good W ∧ IsClosed (Subtype.val ⁻¹' W : Set (S₁.valᶜ : Set X)) ∧
      IsTotallyDisconnected (survivingComponent hX hno S₁ \ W) := by
  set Y := survivingComponent hX hno S₁
  have hYsub : Y ⊆ S₁.valᶜ := survivingComponent_subset hX hno S₁
  let U : Set X := Y ∩ Subtype.val '' (f ⁻¹' I)
  have hUcl : IsClosed (Subtype.val ⁻¹' U : Set (S₁.valᶜ : Set X)) := by
    have hEq : (Subtype.val ⁻¹' U : Set (S₁.valᶜ : Set X)) =
        (Subtype.val ⁻¹' Y) ∩ (f ⁻¹' I) := by
      ext z
      simp only [U, mem_preimage, mem_inter_iff, mem_image]
      constructor
      · rintro ⟨hzY, ⟨w, hwf, hwEq⟩⟩
        exact ⟨hzY, (Subtype.ext hwEq) ▸ hwf⟩
      · rintro ⟨hzY, hzf⟩
        exact ⟨hzY, ⟨z, hzf, rfl⟩⟩
    rw [hEq]
    exact (isClosed_preimage_survivingComponent hX hno S₁).inter (hIc.preimage hf_cont)
  have hUgdelta : IsGδ U := by
    obtain ⟨F, hFc, hFeq⟩ := isClosed_induced_iff.mp hUcl
    have hEq : U = F ∩ S₁.valᶜ := by
      ext z
      constructor
      · intro hz
        have hzS₁ : z ∈ S₁.valᶜ := hYsub hz.1
        have hzF : (⟨z, hzS₁⟩ : (S₁.valᶜ : Set X)) ∈ Subtype.val ⁻¹' F :=
          hFeq.symm ▸ (show (⟨z, hzS₁⟩ : (S₁.valᶜ : Set X)) ∈ Subtype.val ⁻¹' U from hz)
        exact ⟨hzF, hzS₁⟩
      · rintro ⟨hzF, hzS₁⟩
        exact show (⟨z, hzS₁⟩ : (S₁.valᶜ : Set X)) ∈ Subtype.val ⁻¹' U from
          hFeq ▸ (show (⟨z, hzS₁⟩ : (S₁.valᶜ : Set X)) ∈ Subtype.val ⁻¹' F from hzF)
    rw [hEq]
    exact hFc.isGδ.inter S₁.property.1.isOpen_compl.isGδ
  obtain ⟨x, hxU, hGoodW⟩ := exists_good_connectedComponentIn hUgdelta hnotSmall
  let W : Set X := connectedComponentIn U x
  have hWU : W ⊆ U := connectedComponentIn_subset U x
  have hWY : W ⊆ Y := hWU.trans inter_subset_left
  have hWcl : IsClosed (Subtype.val ⁻¹' W : Set (S₁.valᶜ : Set X)) := by
    let x' : (S₁.valᶜ : Set X) := ⟨x, hYsub hxU.1⟩
    have hx'U : x' ∈ (Subtype.val ⁻¹' U : Set (S₁.valᶜ : Set X)) := hxU
    have hEq : (Subtype.val ⁻¹' W : Set (S₁.valᶜ : Set X)) =
        connectedComponentIn (Subtype.val ⁻¹' U : Set (S₁.valᶜ : Set X)) x' := by
      apply Subset.antisymm
      · have hWpre : IsPreconnected (Subtype.val ⁻¹' W : Set (S₁.valᶜ : Set X)) := by
          have himg : Subtype.val '' (Subtype.val ⁻¹' W : Set (S₁.valᶜ : Set X)) = W :=
            image_preimage_eq_iff.mpr (by rw [Subtype.range_coe]; exact hWY.trans hYsub)
          exact Topology.IsInducing.subtypeVal.isPreconnected_image.mp
            (himg.symm ▸ isPreconnected_connectedComponentIn)
        exact hWpre.subset_connectedComponentIn (mem_connectedComponentIn hxU) (preimage_mono hWU)
      · have hCimg : Subtype.val ''
            connectedComponentIn (Subtype.val ⁻¹' U : Set (S₁.valᶜ : Set X)) x' ⊆ W := by
          refine (isPreconnected_connectedComponentIn.image Subtype.val
            continuous_subtypeVal.continuousOn).subset_connectedComponentIn
            ⟨x', mem_connectedComponentIn hx'U, rfl⟩ ?_
          rintro _ ⟨w, hw, rfl⟩
          exact connectedComponentIn_subset (Subtype.val ⁻¹' U) x' hw
        intro z hz
        exact hCimg ⟨z, hz, rfl⟩
    rw [hEq, connectedComponentIn_eq_image hx'U]
    exact hUcl.isClosedMap_subtypeVal _ isClosed_connectedComponent
  have hYdiffW_td : IsTotallyDisconnected (Y \ W) := by
    intro C hC hCc
    by_contra hCn
    have hCn' : C.Nontrivial := Set.not_subsingleton_iff.mp hCn
    have hdisj : Disjoint C W := disjoint_left.mpr fun z hzC hzW ↦ (hC hzC).2 hzW
    exact (BiconnectedSpace.subsingleton_or_subsingleton hCc hGoodW.2.1 hdisj).elim
      hCn'.not_subsingleton hGoodW.nontrivial.not_subsingleton
  exact ⟨W, hWY, hWU.trans inter_subset_right, hGoodW, hWcl, hYdiffW_td⟩

/-- **Ambient Biconnectedness Dichotomy for the Urysohn Band:**
given any `S₁` and `f : S₁ᶜ → ℝ` into `[0, 1]` as produced by
`exists_urysohn_td_band_of_no_closedCountableCore`, with `Y := survivingComponent hX hno S₁`,
either:
* **Outcome I:** there exist two subsingleton sets `F₀, F₁ ⊆ X` (at most 2 points total)
  such that `Y' := Y \ (F₀ ∪ F₁)` is `Good`, every closed half-band `Y' ∩ {f ≤ t}` and
  `Y' ∩ {f ≥ t}` (`t ∈ Ioo 0 1`) is totally disconnected, every nondegenerate connected
  subset `C ⊆ Y'` satisfies `Ioo 0 1 ⊆ f '' (Subtype.val ⁻¹' C)`, and every interior fiber
  `Y' ∩ {f = t}` (`t ∈ Ioo 0 1`) is a closed uncountable totally disconnected dispersion
  set of `Y'`; or
* **Outcome II:** there exist `t₀ ∈ Ioo 0 1` and a good Polish subspace `W ⊆ Y` (closed in
  `S₁ᶜ`) with `IsTotallyDisconnected (Y \ W)` such that `W` lies entirely in either
  `{f ≤ t₀}` (and is dispersed by the closed set `W ∩ {f = 0}`) or `{t₀ ≤ f}` (and is
  dispersed by the closed set `W ∩ {f = 1}`). -/
theorem urysohn_band_dichotomy [PolishSpace X] [BiconnectedSpace X]
    (hX : Good (Set.univ : Set X))
    (hno : ∀ C : Set X, Good C → ¬HasClosedCountableCore C)
    (S₁ : ClosedCountable X) (f : (S₁.valᶜ : Set X) → ℝ)
    (hf_cont : Continuous f) (hf_range : ∀ z, f z ∈ Set.Icc (0 : ℝ) 1)
    (hband_td : IsTotallyDisconnected (Subtype.val '' (f ⁻¹' Set.Ioo (0 : ℝ) 1)))
    (hfib_unc : ∀ t ∈ Set.Ioo (0 : ℝ) 1,
      ¬({z : (S₁.valᶜ : Set X) | z.val ∈ survivingComponent hX hno S₁ ∧ f z = t}).Countable) :
    (∃ F₀ F₁ : Set X, F₀.Subsingleton ∧ F₁.Subsingleton ∧
      Good (survivingComponent hX hno S₁ \ (F₀ ∪ F₁)) ∧
      (∀ t ∈ Set.Ioo (0 : ℝ) 1,
        IsTotallyDisconnected
          ((survivingComponent hX hno S₁ \ (F₀ ∪ F₁)) ∩ Subtype.val '' (f ⁻¹' Set.Iic t)) ∧
        IsTotallyDisconnected
          ((survivingComponent hX hno S₁ \ (F₀ ∪ F₁)) ∩ Subtype.val '' (f ⁻¹' Set.Ici t))) ∧
      (∀ C : Set X, C ⊆ survivingComponent hX hno S₁ \ (F₀ ∪ F₁) →
        IsPreconnected C → C.Nontrivial →
        Set.Ioo (0 : ℝ) 1 ⊆ f '' (Subtype.val ⁻¹' C)) ∧
      (∀ t ∈ Set.Ioo (0 : ℝ) 1,
        IsTotallyDisconnected
          ((survivingComponent hX hno S₁ \ (F₀ ∪ F₁)) \ Subtype.val '' (f ⁻¹' {t})) ∧
        ¬(((survivingComponent hX hno S₁ \ (F₀ ∪ F₁)) ∩ Subtype.val '' (f ⁻¹' {t})).Countable)))
    ∨
    (∃ t₀ ∈ Set.Ioo (0 : ℝ) 1, ∃ W : Set X,
      W ⊆ survivingComponent hX hno S₁ ∧ Good W ∧
      IsClosed (Subtype.val ⁻¹' W : Set (S₁.valᶜ : Set X)) ∧
      IsTotallyDisconnected (survivingComponent hX hno S₁ \ W) ∧
      ((W ⊆ Subtype.val '' (f ⁻¹' Set.Iic t₀) ∧
          IsTotallyDisconnected (W \ Subtype.val '' (f ⁻¹' {0}))) ∨
       (W ⊆ Subtype.val '' (f ⁻¹' Set.Ici t₀) ∧
          IsTotallyDisconnected (W \ Subtype.val '' (f ⁻¹' {1}))))) := by
  classical
  set Y := survivingComponent hX hno S₁
  have hYgood : Good Y := good_survivingComponent hX hno S₁
  have hYsub : Y ⊆ S₁.valᶜ := survivingComponent_subset hX hno S₁
  by_cases hsmall :
      (∀ t ∈ Set.Ioo (0 : ℝ) 1, Conj5Restoration.Small (Y ∩ Subtype.val '' (f ⁻¹' Set.Iic t))) ∧
      (∀ t ∈ Set.Ioo (0 : ℝ) 1, Conj5Restoration.Small (Y ∩ Subtype.val '' (f ⁻¹' Set.Ici t)))
  · left
    obtain ⟨hsmall_lo, hsmall_hi⟩ := hsmall
    obtain ⟨F₀, hF₀sub, hF₀td⟩ := exists_common_subsingleton_dispersion_of_directed
      (ι := Set.Ioo (0 : ℝ) 1)
      (U := fun t ↦ Y ∩ Subtype.val '' (f ⁻¹' Set.Iic t.val))
      (fun i j ↦ ⟨⟨max i.val j.val,
        lt_max_of_lt_left i.property.1, max_lt i.property.2 j.property.2⟩,
        inter_subset_inter_right _
          (image_mono (preimage_mono (Iic_subset_Iic.mpr (le_max_left _ _)))),
        inter_subset_inter_right _
          (image_mono (preimage_mono (Iic_subset_Iic.mpr (le_max_right _ _))))⟩)
      (fun t ↦ hsmall_lo t.val t.property)
    obtain ⟨F₁, hF₁sub, hF₁td⟩ := exists_common_subsingleton_dispersion_of_directed
      (ι := Set.Ioo (0 : ℝ) 1)
      (U := fun t ↦ Y ∩ Subtype.val '' (f ⁻¹' Set.Ici t.val))
      (fun i j ↦ ⟨⟨min i.val j.val,
        lt_min i.property.1 j.property.1, min_lt_of_left_lt i.property.2⟩,
        inter_subset_inter_right _
          (image_mono (preimage_mono (Ici_subset_Ici.mpr (min_le_left _ _)))),
        inter_subset_inter_right _
          (image_mono (preimage_mono (Ici_subset_Ici.mpr (min_le_right _ _))))⟩)
      (fun t ↦ hsmall_hi t.val t.property)
    let Y' : Set X := Y \ (F₀ ∪ F₁)
    have hY'good : Good Y' := hYgood.diff_finite (hF₀sub.finite.union hF₁sub.finite)
    have hhalf : ∀ t ∈ Set.Ioo (0 : ℝ) 1,
        IsTotallyDisconnected (Y' ∩ Subtype.val '' (f ⁻¹' Set.Iic t)) ∧
        IsTotallyDisconnected (Y' ∩ Subtype.val '' (f ⁻¹' Set.Ici t)) := by
      intro t ht
      refine ⟨totallyDisconnected_mono (hF₀td ⟨t, ht⟩) ?_,
        totallyDisconnected_mono (hF₁td ⟨t, ht⟩) ?_⟩
      · rintro z ⟨⟨hzY, hzF⟩, hzI⟩
        exact ⟨⟨hzY, hzI⟩, fun h ↦ hzF (Or.inl h)⟩
      · rintro z ⟨⟨hzY, hzF⟩, hzI⟩
        exact ⟨⟨hzY, hzI⟩, fun h ↦ hzF (Or.inr h)⟩
    have hsurjC : ∀ C : Set X, C ⊆ Y' → IsPreconnected C → C.Nontrivial →
        Set.Ioo (0 : ℝ) 1 ⊆ f '' (Subtype.val ⁻¹' C) := by
      intro C hCY' hCc hCn t ht
      have hCsubS₁ : C ⊆ S₁.valᶜ := hCY'.trans (sdiff_subset.trans hYsub)
      have hCpre : IsPreconnected (Subtype.val ⁻¹' C : Set (S₁.valᶜ : Set X)) := by
        have hEq : Subtype.val '' (Subtype.val ⁻¹' C : Set (S₁.valᶜ : Set X)) = C :=
          image_preimage_eq_iff.mpr (by rw [Subtype.range_coe]; exact hCsubS₁)
        exact Topology.IsInducing.subtypeVal.isPreconnected_image.mp (hEq.symm ▸ hCc)
      have hnot_lo : ¬(C ⊆ Y' ∩ Subtype.val '' (f ⁻¹' Set.Iic t)) := fun hsub ↦ by
        obtain ⟨a, ha, b, hb, hab⟩ := hCn
        exact hab ((hhalf t ht).1 C hsub hCc ha hb)
      have hnot_hi : ¬(C ⊆ Y' ∩ Subtype.val '' (f ⁻¹' Set.Ici t)) := fun hsub ↦ by
        obtain ⟨a, ha, b, hb, hab⟩ := hCn
        exact hab ((hhalf t ht).2 C hsub hCc ha hb)
      obtain ⟨a, haC, hanot⟩ := Set.not_subset.mp hnot_lo
      obtain ⟨b, hbC, hbnot⟩ := Set.not_subset.mp hnot_hi
      have hfa_gt : t < f ⟨a, hCsubS₁ haC⟩ := by
        by_contra hle
        exact hanot ⟨hCY' haC, ⟨⟨a, hCsubS₁ haC⟩, not_lt.mp hle, rfl⟩⟩
      have hfb_lt : f ⟨b, hCsubS₁ hbC⟩ < t := by
        by_contra hge
        exact hbnot ⟨hCY' hbC, ⟨⟨b, hCsubS₁ hbC⟩, not_lt.mp hge, rfl⟩⟩
      exact (hCpre.image f hf_cont.continuousOn).Icc_subset
        ⟨⟨b, hCsubS₁ hbC⟩, hbC, rfl⟩ ⟨⟨a, hCsubS₁ haC⟩, haC, rfl⟩
        ⟨le_of_lt hfb_lt, le_of_lt hfa_gt⟩
    refine ⟨F₀, F₁, hF₀sub, hF₁sub, hY'good, hhalf, hsurjC, ?_⟩
    intro t ht
    refine ⟨?_, ?_⟩
    · intro C hC hCc
      by_contra hCn
      have hCn' : C.Nontrivial := Set.not_subsingleton_iff.mp hCn
      obtain ⟨z, hzC, hzft⟩ := hsurjC C (hC.trans sdiff_subset) hCc hCn' ht
      exact (hC hzC).2 ⟨z, hzft, rfl⟩
    · intro hcnt
      have hFsub : {z : (S₁.valᶜ : Set X) | z.val ∈ Y ∧ f z = t} ⊆
          Subtype.val ⁻¹' ((Y' ∩ Subtype.val '' (f ⁻¹' {t})) ∪ (F₀ ∪ F₁)) := by
        intro z ⟨hzY, hzft⟩
        by_cases hzF : z.val ∈ F₀ ∪ F₁
        · exact Or.inr hzF
        · exact Or.inl ⟨⟨hzY, hzF⟩, ⟨z, hzft, rfl⟩⟩
      have htot : ((Y' ∩ Subtype.val '' (f ⁻¹' {t})) ∪ (F₀ ∪ F₁)).Countable :=
        hcnt.union (hF₀sub.countable.union hF₁sub.countable)
      exact hfib_unc t ht ((htot.preimage Subtype.val_injective).mono hFsub)
  · right
    rw [not_and_or] at hsmall
    rcases hsmall with hlo | hhi
    · push Not at hlo
      obtain ⟨t₀, ht₀, hnotSmall⟩ := hlo
      obtain ⟨W, hWY, hWsub, hGoodW, hWcl, hYdiffW_td⟩ :=
        exists_good_closed_halfband_component hX hno S₁ f hf_cont isClosed_Iic hnotSmall
      have hWdisp : IsTotallyDisconnected (W \ Subtype.val '' (f ⁻¹' {0})) := by
        refine totallyDisconnected_mono hband_td ?_
        rintro z ⟨hzW, hznot0⟩
        obtain ⟨w, hwf, rfl⟩ := hWsub hzW
        have hwpos : 0 < f w := lt_of_le_of_ne (hf_range w).1 (fun h ↦ hznot0 ⟨w, h.symm, rfl⟩)
        exact ⟨w, ⟨hwpos, lt_of_le_of_lt hwf ht₀.2⟩, rfl⟩
      exact ⟨t₀, ht₀, W, hWY, hGoodW, hWcl, hYdiffW_td, Or.inl ⟨hWsub, hWdisp⟩⟩
    · push Not at hhi
      obtain ⟨t₀, ht₀, hnotSmall⟩ := hhi
      obtain ⟨W, hWY, hWsub, hGoodW, hWcl, hYdiffW_td⟩ :=
        exists_good_closed_halfband_component hX hno S₁ f hf_cont isClosed_Ici hnotSmall
      have hWdisp : IsTotallyDisconnected (W \ Subtype.val '' (f ⁻¹' {1})) := by
        refine totallyDisconnected_mono hband_td ?_
        rintro z ⟨hzW, hznot1⟩
        obtain ⟨w, hwf, rfl⟩ := hWsub hzW
        have hwlt : f w < 1 := lt_of_le_of_ne (hf_range w).2 (fun h ↦ hznot1 ⟨w, h, rfl⟩)
        exact ⟨w, ⟨lt_of_lt_of_le ht₀.1 hwf, hwlt⟩, rfl⟩
      exact ⟨t₀, ht₀, W, hWY, hGoodW, hWcl, hYdiffW_td, Or.inr ⟨hWsub, hWdisp⟩⟩

/-- **Combined Theorem (`hno` ⇒ Urysohn Band Dichotomy):**
combines `exists_urysohn_td_band_of_no_closedCountableCore` and `urysohn_band_dichotomy`
into a single top-level statement for any nontrivial Polish biconnected space without a
dispersion point satisfying `hno`. -/
theorem exists_urysohn_td_band_dichotomy_of_no_closedCountableCore
    [PolishSpace X] [BiconnectedSpace X]
    (hX : Good (Set.univ : Set X))
    (hno : ∀ C : Set X, Good C → ¬HasClosedCountableCore C) :
    ∃ (S₁ : ClosedCountable X) (f : (S₁.valᶜ : Set X) → ℝ),
      Continuous f ∧
      (∀ z, f z ∈ Set.Icc (0 : ℝ) 1) ∧
      Set.Icc (0 : ℝ) 1 ⊆ f '' (Subtype.val ⁻¹' survivingComponent hX hno S₁) ∧
      IsTotallyDisconnected (Subtype.val '' (f ⁻¹' Set.Ioo (0 : ℝ) 1)) ∧
      (∀ t ∈ Set.Ioo (0 : ℝ) 1,
        ¬({z : (S₁.valᶜ : Set X) | z.val ∈ survivingComponent hX hno S₁ ∧ f z = t}).Countable) ∧
      ((∃ F₀ F₁ : Set X, F₀.Subsingleton ∧ F₁.Subsingleton ∧
        Good (survivingComponent hX hno S₁ \ (F₀ ∪ F₁)) ∧
        (∀ t ∈ Set.Ioo (0 : ℝ) 1,
          IsTotallyDisconnected
            ((survivingComponent hX hno S₁ \ (F₀ ∪ F₁)) ∩ Subtype.val '' (f ⁻¹' Set.Iic t)) ∧
          IsTotallyDisconnected
            ((survivingComponent hX hno S₁ \ (F₀ ∪ F₁)) ∩ Subtype.val '' (f ⁻¹' Set.Ici t))) ∧
        (∀ C : Set X, C ⊆ survivingComponent hX hno S₁ \ (F₀ ∪ F₁) →
          IsPreconnected C → C.Nontrivial →
          Set.Ioo (0 : ℝ) 1 ⊆ f '' (Subtype.val ⁻¹' C)) ∧
        (∀ t ∈ Set.Ioo (0 : ℝ) 1,
          IsTotallyDisconnected
            ((survivingComponent hX hno S₁ \ (F₀ ∪ F₁)) \ Subtype.val '' (f ⁻¹' {t})) ∧
          ¬(((survivingComponent hX hno S₁ \ (F₀ ∪ F₁)) ∩ Subtype.val '' (f ⁻¹' {t})).Countable)))
      ∨
      (∃ t₀ ∈ Set.Ioo (0 : ℝ) 1, ∃ W : Set X,
        W ⊆ survivingComponent hX hno S₁ ∧ Good W ∧
        IsClosed (Subtype.val ⁻¹' W : Set (S₁.valᶜ : Set X)) ∧
        IsTotallyDisconnected (survivingComponent hX hno S₁ \ W) ∧
        ((W ⊆ Subtype.val '' (f ⁻¹' Set.Iic t₀) ∧
            IsTotallyDisconnected (W \ Subtype.val '' (f ⁻¹' {0}))) ∨
         (W ⊆ Subtype.val '' (f ⁻¹' Set.Ici t₀) ∧
            IsTotallyDisconnected (W \ Subtype.val '' (f ⁻¹' {1})))))) := by
  obtain ⟨S₁, f, hf_cont, hf_range, _, _, hsurj, hband_td, hfib_unc⟩ :=
    exists_urysohn_td_band_of_no_closedCountableCore hX hno
  exact ⟨S₁, f, hf_cont, hf_range, hsurj, hband_td, hfib_unc,
    urysohn_band_dichotomy hX hno S₁ f hf_cont hf_range hband_td hfib_unc⟩

end TopologyByExample.Conj5CoreBandDichotomy
