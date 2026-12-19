/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PortBouquetSeparation

/-!
# Separation axioms of product-collar bouquets

Let `Y` be a space with a set `P` of ports all of whose subsets are closed, and let `B` be a
space. The product-collar bouquet `SharpBouquet.Space B p₀ p₁ false` attaches a copy of `Y` at
every point of `B`. We show that it is regular or completely regular as soon as `B` and `Y` are.

Closed neighbourhoods of base points are closures of collars, closed neighbourhoods of shared
ports are tubes over closed sets, and separating functions are products of functions on the
fibre and on the model near a base point.

## Main declarations

* `TopologyByExample.SharpBouquet.regularSpace`, `.completelyRegularSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Filter Function unitInterval

namespace TopologyByExample

namespace SharpBouquet

section Separation

open PortBouquet (Other)

variable {Y : Type} {P : Set Y} (B : Type*) (p₀ : P) (p₁ : Other p₀) (loose : Bool)

/-- A function on the product-collar bouquet given by its values on the fibre, on the shared
ports and on the copies. -/
def labelFun {T : Type*} (g : B → T) (c : Other p₀ → T) (φ : B → Y → T) :
    Space B p₀ p₁ loose → T :=
  fun x ↦ PortBouquet.labelFun B p₀ g c φ x.val

theorem labelFun_copy {T : Type*} {g : B → T} {c : Other p₀ → T} {φ : B → Y → T}
    (hp : ∀ e, φ e p₀.val = g e) (hq : ∀ e q, φ e q.point.val = c q) (e : B) (y : Y) :
    labelFun B p₀ p₁ loose g c φ (copy B p₀ p₁ loose e y) = φ e y :=
  PortBouquet.labelFun_copy B p₀ g c φ hp hq e y

variable [TopologicalSpace Y] [TopologicalSpace B]

/-- A function on the product-collar bouquet is continuous if it is continuous on each copy,
jointly continuous in the fibre and the model at the attaching port, and constant along a
uniform tube around each shared port. -/
theorem continuous_labelFun {T : Type*} [TopologicalSpace T] {g : B → T} {c : Other p₀ → T}
    {φ : B → Y → T} (hp : ∀ e, φ e p₀.val = g e) (hq : ∀ e q, φ e q.point.val = c q)
    (hφ : ∀ e, Continuous (φ e))
    (hbase : ∀ d, ContinuousAt (fun z : B × Y ↦ φ z.1 z.2) (d, p₀.val))
    (hshared : ∀ q : Other p₀, ∃ U, IsOpen U ∧ q.point.val ∈ U ∧ ∀ e, ∀ y ∈ U, φ e y = c q)
    (hP : ∀ s ⊆ P, IsClosed s) : Continuous (labelFun B p₀ p₁ false g c φ) := by
  have hcopy := labelFun_copy B p₀ p₁ false hp hq
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  rcases cases_point B p₀ p₁ false x with ⟨d, rfl⟩ | ⟨q, rfl⟩ | ⟨b, y, hyP, rfl⟩
  · intro N hN
    rw [← copy_base, hcopy] at hN
    obtain ⟨V, hV, U, hU, hVU⟩ := mem_nhds_prod_iff.mp (hbase d hN)
    let G := interior U ∩ (P \ {p₀.val})ᶜ
    have hGo : IsOpen G := isOpen_interior.inter (hP _ sdiff_subset).isOpen_compl
    have hGP : G ∩ P ⊆ {p₀.val} := fun z hz ↦ by_contra fun h ↦ hz.1.2 ⟨hz.2, h⟩
    refine Filter.mem_map.mpr (mem_of_superset ((isOpen_collar B p₀ p₁ false hGo isOpen_interior
      hGP).mem_nhds ⟨d, mem_interior_iff_mem_nhds.mpr hV, p₀.val,
        ⟨mem_interior_iff_mem_nhds.mpr hU, fun h ↦ h.2 rfl⟩, (copy_base _ _ _ _ _).symm⟩) ?_)
    rintro _ ⟨e, he, z, hz, rfl⟩
    rw [mem_preimage, hcopy]
    exact hVU (show (e, z) ∈ V ×ˢ U from ⟨interior_subset he, interior_subset hz.1⟩)
  · obtain ⟨U, hU, hqU, hc⟩ := hshared q
    let G := U ∩ (P \ {q.point.val})ᶜ
    have hGo : IsOpen G := hU.inter (hP _ sdiff_subset).isOpen_compl
    have hGP : G ∩ P ⊆ {q.point.val} := fun z hz ↦ by_contra fun h ↦ hz.1.2 ⟨hz.2, h⟩
    have : labelFun B p₀ p₁ false g c φ =ᶠ[𝓝 (shared B p₀ p₁ false q)] fun _ ↦ c q := by
      filter_upwards [(isOpen_tube B p₀ p₁ false q hGo ⟨hqU, fun h ↦ h.2 rfl⟩ hGP).mem_nhds
        (mem_insert _ _)] with w hw
      rcases hw with rfl | ⟨e, z, hz, rfl⟩
      · rfl
      · rw [hcopy]
        exact hc e z hz.1
    exact continuousAt_const.congr this.symm
  · have : labelFun B p₀ p₁ false g c φ =ᶠ[𝓝 (copy B p₀ p₁ false b y)]
        (φ b ∘ project B p₀ p₁ false) := by
      filter_upwards [(open_copy B p₀ p₁ false b (hP P Subset.rfl).isOpen_compl
        fun _ h ↦ h).mem_nhds ⟨y, hyP, rfl⟩] with w hw
      obtain ⟨z, -, rfl⟩ := hw
      rw [hcopy, comp_apply, project_copy]
    exact ((hφ b).continuousAt.comp (continuous_project B p₀ p₁ false).continuousAt).congr
      this.symm

/-- A set inside the preimage of a closed set of the model is closed if its traces on the copies
are closed and the closed set avoids the attaching port and the shared ports outside it. -/
theorem isClosed_of_subset_preimage_project {K : Set Y} (hK : IsClosed K)
    {t : Set (Space B p₀ p₁ false)} (ht : t ⊆ project B p₀ p₁ false ⁻¹' K) (hp : p₀.val ∉ K)
    (hq : ∀ r : Other p₀, shared B p₀ p₁ false r ∉ t → r.point.val ∉ K)
    (hc : ∀ d, IsClosed (copy B p₀ p₁ false d ⁻¹' t)) : IsClosed t := by
  rw [← isOpen_compl_iff]
  refine ⟨fun d ↦ (hc d).isOpen_compl, fun d _ ↦ ⟨Kᶜ, univ, hK.isOpen_compl, isOpen_univ, hp,
    trivial, fun e _ y hy hmem ↦ hy ?_⟩, fun r hr ↦ Or.inr ⟨Kᶜ, hK.isOpen_compl, hq r hr,
    fun e y hy hmem ↦ hy ?_⟩⟩
  · simpa using ht hmem
  · simpa using ht hmem

/-- The product-collar bouquet of copies of a regular model along a set of ports all of whose
subsets are closed over a regular fibre is regular. -/
theorem regularSpace [RegularSpace B] [RegularSpace Y] (hP : ∀ s ⊆ P, IsClosed s) :
    RegularSpace (Space B p₀ p₁ false) := by
  refine .of_exists_mem_nhds_isClosed_subset fun x s hs ↦ ?_
  obtain ⟨O, hOs, hOo, hxO⟩ := mem_nhds_iff.mp hs
  rcases cases_point B p₀ p₁ false x with ⟨b, rfl⟩ | ⟨q, rfl⟩ | ⟨b, y, hyP, rfl⟩
  · obtain ⟨U₀, V₀, hU₀, hV₀, hp₀, hb₀, hsub⟩ := hOo.2.1 b hxO
    obtain ⟨C, hC, hCc, hCV⟩ := exists_mem_nhds_isClosed_subset (hV₀.mem_nhds hb₀)
    have hO' : IsOpen (U₀ ∩ (P \ {p₀.val})ᶜ) := hU₀.inter (hP _ sdiff_subset).isOpen_compl
    obtain ⟨K, hK, hKc, hKO⟩ :=
      exists_mem_nhds_isClosed_subset (hO'.mem_nhds ⟨hp₀, fun h ↦ h.2 rfl⟩)
    have hKP : K ∩ P ⊆ {p₀.val} := fun z hz ↦ by_contra fun h ↦ (hKO hz.1).2 ⟨hz.2, h⟩
    have hint : interior K ∩ P ⊆ {p₀.val} := fun z hz ↦ hKP ⟨interior_subset hz.1, hz.2⟩
    have hcl : closure (interior K) ∩ P ⊆ {p₀.val} := fun z hz ↦
      hKP ⟨closure_minimal interior_subset hKc hz.1, hz.2⟩
    refine ⟨closure (collar B p₀ p₁ false (interior K) (interior C)),
      mem_of_superset ((isOpen_collar B p₀ p₁ false isOpen_interior isOpen_interior hint).mem_nhds
        ⟨b, mem_interior_iff_mem_nhds.mpr hC, p₀.val, mem_interior_iff_mem_nhds.mpr hK,
          (copy_base B p₀ p₁ false b).symm⟩) subset_closure, isClosed_closure, ?_⟩
    refine (closure_collar_subset B p₀ p₁ false hcl hP).trans ?_
    rintro _ ⟨d, hd, z, hz, rfl⟩
    exact hOs (hsub d (hCV (closure_minimal interior_subset hCc hd)) z
      (hKO (closure_minimal interior_subset hKc hz)).1)
  · rcases hOo.2.2 q hxO with ⟨h, -⟩ | ⟨U₀, hU₀, hq₀, hsub⟩
    · exact absurd h Bool.false_ne_true
    have hO' : IsOpen (U₀ ∩ (P \ {q.point.val})ᶜ) := hU₀.inter (hP _ sdiff_subset).isOpen_compl
    obtain ⟨K, hK, hKc, hKO⟩ :=
      exists_mem_nhds_isClosed_subset (hO'.mem_nhds ⟨hq₀, fun h ↦ h.2 rfl⟩)
    have hKP : K ∩ P ⊆ {q.point.val} := fun z hz ↦ by_contra fun h ↦ (hKO hz.1).2 ⟨hz.2, h⟩
    have hint : interior K ∩ P ⊆ {q.point.val} := fun z hz ↦ hKP ⟨interior_subset hz.1, hz.2⟩
    have hqK : q.point.val ∈ K := mem_of_mem_nhds hK
    refine ⟨tube B p₀ p₁ false q K, mem_of_superset ((isOpen_tube B p₀ p₁ false q isOpen_interior
      (mem_interior_iff_mem_nhds.mpr hK) hint).mem_nhds (mem_insert _ _)) ?_, ?_, ?_⟩
    · rintro w (rfl | ⟨d, z, hz, rfl⟩)
      · exact mem_insert _ _
      · exact Or.inr ⟨d, z, interior_subset hz, rfl⟩
    · refine isClosed_of_subset_preimage_project B p₀ p₁ hKc
        (tube_subset_preimage_project B p₀ p₁ false q hqK)
        (fun h ↦ q.ne (Subtype.ext (hKP ⟨h, p₀.property⟩).symm)) (fun r hr hrK ↦ hr ?_)
        fun d ↦ ?_
      · obtain rfl := PortBouquet.Other.ext_val p₀ (hKP ⟨hrK, r.point.property⟩)
        exact mem_insert _ _
      · have : copy B p₀ p₁ false d ⁻¹' tube B p₀ p₁ false q K = K := by
          ext y
          constructor
          · rintro (h | ⟨e, z, hz, he⟩)
            · rw [(copy_eq_shared_iff B p₀ p₁ false).mp h]
              exact hqK
            · have : y = z := by simpa using congrArg (project B p₀ p₁ false) he
              exact this ▸ hz
          · exact fun hy ↦ Or.inr ⟨d, y, hy, rfl⟩
        rw [this]
        exact hKc
    · rintro _ (rfl | ⟨d, z, hz, rfl⟩)
      · exact hOs hxO
      · exact hOs (hsub d z (hKO hz).1)
  · have hO' : IsOpen (copy B p₀ p₁ false b ⁻¹' O ∩ Pᶜ) :=
      ((continuous_copy B p₀ p₁ false b).isOpen_preimage _ hOo).inter
        (hP P Subset.rfl).isOpen_compl
    obtain ⟨K, hK, hKc, hKO⟩ := exists_mem_nhds_isClosed_subset (hO'.mem_nhds ⟨hxO, hyP⟩)
    refine ⟨copy B p₀ p₁ false b '' K, mem_of_superset ((open_copy B p₀ p₁ false b isOpen_interior
      fun z hz ↦ (hKO (interior_subset hz)).2).mem_nhds
        ⟨y, mem_interior_iff_mem_nhds.mpr hK, rfl⟩) (image_mono interior_subset), ?_, ?_⟩
    · refine isClosed_of_subset_preimage_project B p₀ p₁ hKc ?_
        (fun h ↦ (hKO h).2 p₀.property) (fun r _ h ↦ (hKO h).2 r.point.property) fun d ↦ ?_
      · rintro _ ⟨z, hz, rfl⟩
        simpa using hz
      · have : copy B p₀ p₁ false d ⁻¹' (copy B p₀ p₁ false b '' K) = {z | d = b ∧ z ∈ K} := by
          ext z
          constructor
          · rintro ⟨k, hk, he⟩
            obtain ⟨rfl, rfl⟩ := sameCopy B p₀ p₁ false he (hKO hk).2
            exact ⟨rfl, hk⟩
          · rintro ⟨rfl, hz⟩
            exact ⟨z, hz, rfl⟩
        rw [this]
        exact isClosed_setOf_and hKc
    · rintro _ ⟨z, hz, rfl⟩
      exact hOs (hKO hz).1

/-- The product-collar bouquet of copies of a completely regular model along a set of ports all
of whose subsets are closed over a completely regular fibre is completely regular. -/
theorem completelyRegularSpace [Nonempty B] [CompletelyRegularSpace B]
    [CompletelyRegularSpace Y] (hP : ∀ s ⊆ P, IsClosed s) :
    CompletelyRegularSpace (Space B p₀ p₁ false) := by
  classical
  refine ⟨fun x F hF hxF ↦ ?_⟩
  have hFo : IsOpen Fᶜ := hF.isOpen_compl
  rcases cases_point B p₀ p₁ false x with ⟨b, rfl⟩ | ⟨q, rfl⟩ | ⟨b, y, hyP, rfl⟩
  · obtain ⟨U₀, V₀, hU₀, hV₀, hp₀, hb₀, hsub⟩ := hFo.2.1 b hxF
    obtain ⟨g, hg, hgb, hg1⟩ := CompletelyRegularSpace.completely_regular b V₀ᶜ
      hV₀.isClosed_compl (not_not.mpr hb₀)
    have hO' : IsOpen (U₀ ∩ (P \ {p₀.val})ᶜ) := hU₀.inter (hP _ sdiff_subset).isOpen_compl
    obtain ⟨K, hK, hKc, hKO⟩ :=
      exists_mem_nhds_isClosed_subset (hO'.mem_nhds ⟨hp₀, fun h ↦ h.2 rfl⟩)
    obtain ⟨ψ, hψ, hψp, hψ1⟩ := CompletelyRegularSpace.completely_regular p₀.val (interior K)ᶜ
      isOpen_interior.isClosed_compl (not_not.mpr (mem_interior_iff_mem_nhds.mpr hK))
    have hψK : ∀ z ∉ K, ψ z = 1 := fun z hz ↦ hψ1 fun h ↦ hz (interior_subset h)
    have hqK : ∀ q : Other p₀, q.point.val ∉ K := fun q h ↦
      (hKO h).2 ⟨q.point.property, fun h' ↦ q.ne (Subtype.ext h')⟩
    have hp : ∀ e, max (g e) (ψ p₀.val) = g e := fun e ↦ by
      rw [hψp]
      exact max_eq_left nonneg'
    have hq : ∀ e (q : Other p₀), max (g e) (ψ q.point.val) = 1 := fun e q ↦ by
      rw [hψK _ (hqK q)]
      exact max_eq_right le_one'
    refine ⟨labelFun B p₀ p₁ false g (fun _ ↦ 1) (fun e z ↦ max (g e) (ψ z)),
      continuous_labelFun B p₀ p₁ hp hq (fun e ↦ continuous_const.max hψ)
        (fun d ↦ ((hg.comp continuous_fst).max (hψ.comp continuous_snd)).continuousAt)
        (fun q ↦ ⟨Kᶜ, hKc.isOpen_compl, hqK q, fun e z hz ↦ by
          rw [hψK z hz]
          exact max_eq_right le_one'⟩) hP, hgb, ?_⟩
    intro w hw
    obtain ⟨d, z, rfl⟩ := exists_copy B p₀ p₁ false w
    rw [labelFun_copy B p₀ p₁ false hp hq]
    by_cases hd : d ∈ V₀
    · by_cases hz : z ∈ interior K
      · exact absurd hw (hsub d hd z (hKO (interior_subset hz)).1)
      · rw [hψ1 hz]
        exact max_eq_right le_one'
    · rw [hg1 hd]
      exact max_eq_left le_one'
  · rcases hFo.2.2 q hxF with ⟨h, -⟩ | ⟨U₀, hU₀, hq₀, hsub⟩
    · exact absurd h Bool.false_ne_true
    obtain ⟨ψ, hψ, hψq, hψ1⟩ := CompletelyRegularSpace.completely_regular q.point.val
      (U₀ ∩ (P \ {q.point.val})ᶜ)ᶜ (hU₀.inter (hP _ sdiff_subset).isOpen_compl).isClosed_compl
      (not_not.mpr ⟨hq₀, fun h ↦ h.2 rfl⟩)
    refine ⟨ψ ∘ project B p₀ p₁ false, hψ.comp (continuous_project B p₀ p₁ false),
      by simpa using hψq, ?_⟩
    intro w hw
    obtain ⟨d, z, rfl⟩ := exists_copy B p₀ p₁ false w
    rw [comp_apply, project_copy]
    by_contra hne
    exact hsub d z (not_not.mp fun h ↦ hne (hψ1 h)).1 hw
  · have hO' : IsOpen (copy B p₀ p₁ false b ⁻¹' Fᶜ ∩ Pᶜ) :=
      ((continuous_copy B p₀ p₁ false b).isOpen_preimage _ hFo).inter
        (hP P Subset.rfl).isOpen_compl
    obtain ⟨K, hK, hKc, hKO⟩ := exists_mem_nhds_isClosed_subset (hO'.mem_nhds ⟨hxF, hyP⟩)
    obtain ⟨φ, hφ, hφy, hφ1⟩ := CompletelyRegularSpace.completely_regular y (interior K)ᶜ
      isOpen_interior.isClosed_compl (not_not.mpr (mem_interior_iff_mem_nhds.mpr hK))
    have hφK : ∀ z ∉ K, φ z = 1 := fun z hz ↦ hφ1 fun h ↦ hz (interior_subset h)
    have h1 : ∀ e (z : Y), z ∉ K → (if e = b then φ z else 1) = 1 := fun e z hz ↦ by
      split_ifs
      · exact hφK z hz
      · rfl
    have hp₀K : p₀.val ∉ K := fun h ↦ (hKO h).2 p₀.property
    refine ⟨labelFun B p₀ p₁ false (fun _ ↦ 1) (fun _ ↦ 1) (fun e z ↦ if e = b then φ z else 1),
      continuous_labelFun B p₀ p₁ (fun e ↦ h1 e _ hp₀K)
        (fun e q ↦ h1 e _ fun h ↦ (hKO h).2 q.point.property) (fun e ↦ by
          split_ifs
          · exact hφ
          · exact continuous_const)
        (fun d ↦ (continuousAt_const : ContinuousAt (fun _ : B × Y ↦ (1 : I)) _).congr ?_)
        (fun q ↦ ⟨Kᶜ, hKc.isOpen_compl, fun h ↦ (hKO h).2 q.point.property,
          fun e z hz ↦ h1 e z hz⟩) hP, ?_, ?_⟩
    · filter_upwards [prod_mem_nhds univ_mem (hKc.isOpen_compl.mem_nhds hp₀K)] with w hw
      exact (h1 w.1 w.2 hw.2).symm
    · rw [labelFun_copy B p₀ p₁ false (fun e ↦ h1 e _ hp₀K)
        (fun e q ↦ h1 e _ fun h ↦ (hKO h).2 q.point.property)]
      simpa using hφy
    · intro w hw
      obtain ⟨d, z, rfl⟩ := exists_copy B p₀ p₁ false w
      rw [labelFun_copy B p₀ p₁ false (fun e ↦ h1 e _ hp₀K)
        (fun e q ↦ h1 e _ fun h ↦ (hKO h).2 q.point.property)]
      split_ifs with hd
      · subst hd
        by_cases hz : z ∈ interior K
        · exact absurd hw (hKO (interior_subset hz)).1
        · exact hφ1 hz
      · rfl

end Separation

end SharpBouquet

end TopologyByExample
