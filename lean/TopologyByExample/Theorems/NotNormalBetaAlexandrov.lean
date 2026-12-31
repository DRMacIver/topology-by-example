/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Topology.AlexandrovDiscrete
import Mathlib.Topology.TietzeExtension
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GenericPoints
import Mathlib.Tactic.TypeStar

/-!
# Non-normality of products of compact `βℕ`-containing spaces with non-compact Alexandrov spaces

Let `X` be a compact Hausdorff space containing a copy of `βℕ` (`Ultrafilter ℕ`), and let `Y` be
a non-compact Alexandrov space of weight at most `𝔠` that possesses a generic point `g`
(for example, the left ray topology on `ω₁`). Then `X × Y` is not normal.

The proof factors `X × Y → Z × Y` through a compact Hausdorff closed image `Z ⊆ [0, 1]^S`
containing the Cantor cube `{0, 1}^S`, where `S` is the set of minimal open neighbourhoods
in `Y` (`|S| ≤ 𝔠`). Because every nonempty open subset of `Y` contains `g`, separating the
disjoint closed sets `{(z, y) | ∀ s ∋ y, z(s) = 0}` and `{(z, y) | ∀ s ∋ y, z(s) = 1}` in
`({0, 1}^S) × Y` would give disjoint open sets over `g` separating two dense subsets of
`{0, 1}^S`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal Function
open scoped unitInterval

namespace TopologyByExample

universe u v

section Helpers

private def minOpen {Y : Type*} [TopologicalSpace Y] (y : Y) : Set Y :=
  ⋂₀ {U : Set Y | IsOpen U ∧ y ∈ U}

private theorem mem_minOpen {Y : Type*} [TopologicalSpace Y] (y : Y) : y ∈ minOpen y :=
  fun _ ⟨_, hy⟩ ↦ hy

private theorem isOpen_minOpen {Y : Type*} [TopologicalSpace Y] [AlexandrovDiscrete Y] (y : Y) :
    IsOpen (minOpen y) :=
  isOpen_sInter fun _ h ↦ h.1

private theorem minOpen_subset {Y : Type*} [TopologicalSpace Y] {U : Set Y}
    (hU : IsOpen U) {y : Y} (hy : y ∈ U) : minOpen y ⊆ U :=
  sInter_subset_of_mem ⟨hU, hy⟩

private theorem not_finset_iUnion_minOpen {Y : Type*} [TopologicalSpace Y]
    (hnc : ¬CompactSpace Y) (F : Finset Y) : (⋃ y ∈ F, minOpen y) ≠ Set.univ := by
  classical
  intro huniv
  apply hnc
  refine isCompact_univ_iff.mp (isCompact_of_finite_subcover fun {ι} U hUo hcov ↦ ?_)
  have hpick : ∀ y : Y, ∃ i : ι, y ∈ U i := fun y ↦ mem_iUnion.mp (hcov (mem_univ y))
  choose idx hidx using hpick
  refine ⟨F.image idx, fun z _ ↦ ?_⟩
  have hz : z ∈ ⋃ y ∈ F, minOpen y := huniv.symm ▸ mem_univ z
  obtain ⟨y, hyF, hyz⟩ := mem_iUnion₂.mp hz
  exact mem_iUnion₂.mpr ⟨idx y, Finset.mem_image_of_mem idx hyF,
    minOpen_subset (hUo (idx y)) (hidx y) hyz⟩

private def codeEval {S : Type*} (j : S → (ℕ → Bool)) (n : ℕ) (φ : (Fin n → Bool) → Bool)
    (s : S) : Bool :=
  φ fun k ↦ j s k

private def codeUnit {S : Type*} (j : S → (ℕ → Bool)) (n : ℕ) (φ : (Fin n → Bool) → Bool)
    (s : S) : unitInterval :=
  if codeEval j n φ s then 1 else 0

private def boolToUnit (z : Bool) : unitInterval :=
  if z then 1 else 0

private theorem boolToUnit_injective : Injective boolToUnit := by
  intro a b h
  cases a <;> cases b <;> simp [boolToUnit] at h ⊢

private theorem exists_ext_of_beta_alexandrov {X : Type*} {S : Type*}
    [TopologicalSpace X] [CompactSpace X] [T2Space X] [ContainsBetaNat X]
    (j : S → (ℕ → Bool)) (hj : Injective j) :
    ∃ π : X → (S → unitInterval), Continuous π ∧
      ∀ z : S → Bool, ∃ x : X, π x = fun s ↦ boolToUnit (z s) := by
  classical
  have _ : NormalSpace X := inferInstance
  obtain ⟨e, he⟩ := ContainsBetaNat.out (X := X)
  let Code := (n : ℕ) × ((Fin n → Bool) → Bool)
  have _ : Nonempty Code := ⟨⟨0, fun _ ↦ false⟩⟩
  have _ : Countable Code := inferInstance
  obtain ⟨enum, henum⟩ := exists_surjective_nat Code
  let bij : Ultrafilter ℕ ≃ range e := Equiv.ofBijective (rangeFactorization e)
    ⟨fun _ _ h ↦ he.injective (congrArg Subtype.val h), fun ⟨_, y, rfl⟩ ↦ ⟨y, rfl⟩⟩
  let toBeta : Ultrafilter ℕ ≃ₜ range e :=
    { toEquiv := bij
      continuous_toFun := he.continuous.subtype_mk _
      continuous_invFun := by
        rw [continuous_iff_isClosed]
        intro F hFc
        have hFcl : IsClosed (e '' F) := he.continuous.isClosedMap F hFc
        have hpre : bij.symm ⁻¹' F = Subtype.val ⁻¹' (e '' F) := by
          ext ⟨x, u, rfl⟩
          simp only [mem_preimage]
          constructor
          · intro hu
            exact ⟨bij.symm ⟨e u, u, rfl⟩, hu,
              congrArg Subtype.val (bij.apply_symm_apply ⟨e u, u, rfl⟩)⟩
          · rintro ⟨v, hv, hev⟩
            have hinv := bij.apply_symm_apply ⟨e u, u, rfl⟩
            have hue : bij.symm ⟨e u, u, rfl⟩ = u :=
              he.injective (congrArg Subtype.val hinv)
            simpa [hue] using (he.injective hev) ▸ hv
        change IsClosed (⇑bij.symm ⁻¹' F)
        rw [hpre]
        exact hFcl.preimage continuous_subtypeVal }
  let d : ℕ → S → unitInterval := fun m s ↦ codeUnit j (enum m).1 (enum m).2 s
  let ψ : Ultrafilter ℕ → (S → unitInterval) := fun u s ↦
    Ultrafilter.extend (fun m ↦ d m s) u
  have hψ_cont : Continuous ψ := continuous_pi fun s ↦ continuous_ultrafilter_extend _
  have hψ_pure (m : ℕ) (s : S) : ψ (pure m) s = d m s := ultrafilter_extend_pure _ m
  have hcl_e : IsClosed (range e) := by
    rw [← image_univ]
    exact (isCompact_univ.image he.continuous).isClosed
  have hext : ∀ s : S, ∃ g : C(X, unitInterval), ∀ u : Ultrafilter ℕ, g (e u) = ψ u s := by
    intro s
    let fc : C(range e, ℝ) :=
      ⟨fun x ↦ (ψ (toBeta.symm x) s : ℝ),
        continuous_subtypeVal.comp
          (((continuous_apply s).comp hψ_cont).comp toBeta.symm.continuous)⟩
    obtain ⟨g₀, hg₀, hgres⟩ := fc.exists_restrict_eq_forall_mem_of_closed
      (t := unitInterval) (fun x ↦ (ψ (toBeta.symm x) s).property) ⟨0, by simp⟩ hcl_e
    refine ⟨⟨fun x ↦ ⟨g₀ x, hg₀ x⟩, g₀.continuous.subtype_mk _⟩, fun u ↦ ?_⟩
    have h1 := congrArg (fun k : C(range e, ℝ) ↦ k ⟨e u, mem_range_self u⟩) hgres
    have hbu : toBeta.symm ⟨e u, mem_range_self u⟩ = u := toBeta.symm_apply_apply u
    apply Subtype.ext
    simpa [fc, hbu] using h1
  choose π₀ hπ₀ using hext
  let π : X → (S → unitInterval) := fun x s ↦ π₀ s x
  refine ⟨π, continuous_pi fun s ↦ (π₀ s).continuous, fun z ↦ ?_⟩
  let Z : S → unitInterval := fun s ↦ boolToUnit (z s)
  have hZcl : Z ∈ closure (range ψ) := by
    rw [mem_closure_iff]
    intro U hUo hZU
    obtain ⟨K, A, hA, hAU⟩ := isOpen_pi_iff.mp hUo Z hZU
    let n : ℕ := 1 + K.sup fun s₁ ↦ K.sup fun s₂ ↦
      if h : s₁ = s₂ then 0 else Nat.find (Function.ne_iff.mp (hj.ne h))
    have hinjK : ∀ s₁ ∈ K, ∀ s₂ ∈ K,
        (fun k : Fin n ↦ j s₁ k) = (fun k : Fin n ↦ j s₂ k) → s₁ = s₂ := by
      intro s₁ hs₁ s₂ hs₂ hfun
      by_contra hne
      let k₀ : ℕ := Nat.find (Function.ne_iff.mp (hj.ne hne))
      have hk₀ : j s₁ k₀ ≠ j s₂ k₀ := Nat.find_spec (Function.ne_iff.mp (hj.ne hne))
      have hk_le : k₀ ≤ K.sup fun s₂ ↦ if h : s₁ = s₂ then 0 else
          Nat.find (Function.ne_iff.mp (hj.ne h)) := by
        have hle := Finset.le_sup (f := fun s₂ ↦ if h : s₁ = s₂ then 0 else
          Nat.find (Function.ne_iff.mp (hj.ne h))) hs₂
        simpa [hne, k₀] using hle
      have hk_lt : k₀ < n := by
        have hle' := Finset.le_sup (f := fun s₁ ↦ K.sup fun s₂ ↦
          if h : s₁ = s₂ then 0 else Nat.find (Function.ne_iff.mp (hj.ne h))) hs₁
        have hsum : k₀ ≤ K.sup fun s₁ ↦ K.sup fun s₂ ↦
            if h : s₁ = s₂ then 0 else Nat.find (Function.ne_iff.mp (hj.ne h)) := hk_le.trans hle'
        dsimp only [n]
        omega
      exact hk₀ (congrFun hfun ⟨k₀, hk_lt⟩)
    let φ : (Fin n → Bool) → Bool := fun v ↦
      if h : ∃ s ∈ K, (fun k : Fin n ↦ j s k) = v then z h.choose else false
    obtain ⟨m, hm⟩ := henum ⟨n, φ⟩
    refine ⟨ψ (pure m), hAU ?_, mem_range_self _⟩
    intro s hsK
    have hsK' : s ∈ K := Finset.mem_coe.mp hsK
    have hhex : ∃ s' ∈ K, (fun k : Fin n ↦ j s' k) = fun k : Fin n ↦ j s k :=
      ⟨s, hsK', rfl⟩
    have hφ_eq : φ (fun k : Fin n ↦ j s k) = z s :=
      dite_eq_iff.mpr
        (.inl ⟨hhex, congrArg z (hinjK _ hhex.choose_spec.1 s hsK' hhex.choose_spec.2)⟩)
    have hval : ψ (pure m) s = Z s := by
      rw [hψ_pure]
      dsimp only [d]
      rw [hm]
      change (if φ (fun k : Fin n ↦ j s k) = true then 1 else 0) =
        if z s = true then 1 else 0
      rw [hφ_eq]
    exact hval ▸ (hA s hsK).2
  have hcl_eq : closure (range ψ) = range ψ := by
    rw [← image_univ]
    exact (isCompact_univ.image hψ_cont).isClosed.closure_eq
  rw [hcl_eq] at hZcl
  obtain ⟨u, hu⟩ := hZcl
  refine ⟨e u, funext fun s ↦ ?_⟩
  change π₀ s (e u) = Z s
  rw [hπ₀ s u, hu]

private theorem not_normal_prod_cantor_alexandrov {Y : Type*} [TopologicalSpace Y]
    [AlexandrovDiscrete Y] [HasGenericPoint Y] (hnc : ¬CompactSpace Y) :
    ¬NormalSpace ((range (minOpen : Y → Set Y) → Bool) × Y) := by
  classical
  let S := range (minOpen : Y → Set Y)
  let G₁ : Set ((S → Bool) × Y) := {p | ∀ s : S, p.2 ∈ s.val → p.1 s = false}
  let G₂ : Set ((S → Bool) × Y) := {p | ∀ s : S, p.2 ∈ s.val → p.1 s = true}
  have hs_open : ∀ s : S, IsOpen s.val := fun s ↦ by
    obtain ⟨y, hy⟩ := s.property
    exact hy ▸ isOpen_minOpen y
  have hG₁ : IsClosed G₁ := by
    rw [← isOpen_compl_iff]
    refine isOpen_iff_forall_mem_open.mpr fun ⟨w, y⟩ hmem ↦ ?_
    simp only [G₁, mem_compl_iff, mem_ofPred_eq, not_forall, Bool.not_eq_false] at hmem
    obtain ⟨s, hys, hws⟩ := hmem
    refine ⟨((fun u : S → Bool ↦ u s) ⁻¹' {true}) ×ˢ s.val, ?_, ?_, ⟨hws, hys⟩⟩
    · rintro ⟨u, y'⟩ ⟨hus, hy's⟩ hbad
      have hff := hbad s hy's
      exact Bool.false_ne_true (hff.symm.trans hus)
    · exact ((isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply s)).prod (hs_open s)
  have hG₂ : IsClosed G₂ := by
    rw [← isOpen_compl_iff]
    refine isOpen_iff_forall_mem_open.mpr fun ⟨w, y⟩ hmem ↦ ?_
    simp only [G₂, mem_compl_iff, mem_ofPred_eq, not_forall, Bool.not_eq_true] at hmem
    obtain ⟨s, hys, hws⟩ := hmem
    refine ⟨((fun u : S → Bool ↦ u s) ⁻¹' {false}) ×ˢ s.val, ?_, ?_, ⟨hws, hys⟩⟩
    · rintro ⟨u, y'⟩ ⟨hus, hy's⟩ hbad
      have htt := hbad s hy's
      exact Bool.false_ne_true (hus.symm.trans htt)
    · exact ((isOpen_discrete ({false} : Set Bool)).preimage (continuous_apply s)).prod (hs_open s)
  have hdisj : Disjoint G₁ G₂ := by
    rw [disjoint_left]
    rintro ⟨w, y⟩ h1 h2
    let s₀ : S := ⟨minOpen y, mem_range_self y⟩
    have hy : y ∈ s₀.val := mem_minOpen y
    exact Bool.false_ne_true ((h1 s₀ hy).symm.trans (h2 s₀ hy))
  intro hn
  obtain ⟨U₁, U₂, hU₁o, hU₂o, hGU₁, hGU₂, hU₁₂⟩ := normal_separation hG₁ hG₂ hdisj
  obtain ⟨g, hg⟩ := HasGenericPoint.out (X := Y)
  let W₁ : Set (S → Bool) := {w | (w, g) ∈ U₁}
  let W₂ : Set (S → Bool) := {w | (w, g) ∈ U₂}
  have hcont : Continuous (fun w : S → Bool ↦ (w, g)) := continuous_id.prodMk continuous_const
  have hW₁o : IsOpen W₁ := hU₁o.preimage hcont
  have hW₂o : IsOpen W₂ := hU₂o.preimage hcont
  have hW₁₂ : Disjoint W₁ W₂ := by
    rw [disjoint_left]
    intro w hw1 hw2
    exact disjoint_left.mp hU₁₂ hw1 hw2
  have hmem₁ : ∀ {w : S → Bool} {y : Y}, (∀ s : S, y ∈ s.val → w s = false) → w ∈ W₁ := by
    intro w y hy
    have hspec : (w, g) ⤳ (w, y) := specializes_prod.mpr ⟨specializes_refl w, hg y⟩
    exact show (w, g) ∈ U₁ from mem_of_mem_nhds (hspec (hU₁o.mem_nhds (hGU₁ hy)))
  have hmem₂ : ∀ {w : S → Bool} {y : Y}, (∀ s : S, y ∈ s.val → w s = true) → w ∈ W₂ := by
    intro w y hy
    have hspec : (w, g) ⤳ (w, y) := specializes_prod.mpr ⟨specializes_refl w, hg y⟩
    exact show (w, g) ∈ U₂ from mem_of_mem_nhds (hspec (hU₂o.mem_nhds (hGU₂ hy)))
  have hW₂_ne : (fun _ : S ↦ true) ∈ W₂ := hmem₂ (y := g) fun _ _ ↦ rfl
  obtain ⟨K, A, hA, hKW₂⟩ := isOpen_pi_iff.mp hW₂o (fun _ ↦ true) hW₂_ne
  let F : Finset Y := K.image fun s ↦ s.property.choose
  have hneq := not_finset_iUnion_minOpen hnc F
  obtain ⟨y₀, hy₀⟩ := (ne_univ_iff_exists_notMem _).mp hneq
  have hy₀_not : ∀ s ∈ K, y₀ ∉ s.val := by
    intro s hsK hmem
    apply hy₀
    refine mem_iUnion₂.mpr ⟨s.property.choose, Finset.mem_image_of_mem _ hsK, ?_⟩
    simpa [s.property.choose_spec] using hmem
  let w₁ : S → Bool := fun s ↦ if s ∈ K then true else false
  have hw₁_W₂ : w₁ ∈ W₂ := by
    apply hKW₂
    intro s hsK
    have hsK' : s ∈ K := Finset.mem_coe.mp hsK
    have hw_eq : w₁ s = true := by simp [w₁, hsK']
    rw [hw_eq]
    exact (hA s hsK).2
  have hw₁_W₁ : w₁ ∈ W₁ := hmem₁ (y := y₀) fun s hys ↦ by
    have hsK : s ∉ K := fun hs ↦ hy₀_not s hs hys
    simp [w₁, hsK]
  exact disjoint_left.mp hW₁₂ hw₁_W₁ hw₁_W₂

private theorem normalSpace_of_closed_surj {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [NormalSpace A] {p : A → B} (hc : Continuous p) (hs : Surjective p) (hcl : IsClosedMap p) :
    NormalSpace B := by
  refine ⟨fun F G hFc hGc hFG ↦ ?_⟩
  obtain ⟨U, V, hUo, hVo, hFU, hGV, hUV⟩ :=
    normal_separation (hFc.preimage hc) (hGc.preimage hc) (hFG.preimage p)
  refine ⟨(p '' Uᶜ)ᶜ, (p '' Vᶜ)ᶜ, (hcl _ hUo.isClosed_compl).isOpen_compl,
    (hcl _ hVo.isClosed_compl).isOpen_compl, ?_, ?_, ?_⟩
  · intro b hb ⟨a, haU, hab⟩
    exact haU (hFU (by rw [mem_preimage, hab]; exact hb))
  · intro b hb ⟨a, haV, hab⟩
    exact haV (hGV (by rw [mem_preimage, hab]; exact hb))
  · rw [disjoint_left]
    intro b hbU hbV
    obtain ⟨a, rfl⟩ := hs b
    have haU : a ∈ U := by_contra fun ha ↦ hbU ⟨a, ha, rfl⟩
    have haV : a ∈ V := by_contra fun ha ↦ hbV ⟨a, ha, rfl⟩
    exact disjoint_left.mp hUV haU haV

private theorem normalSpace_of_isClosedEmbedding {A B : Type*} [TopologicalSpace A]
    [TopologicalSpace B] [NormalSpace B] {i : A → B} (hi : IsClosedEmbedding i) :
    NormalSpace A := by
  refine ⟨fun F G hFc hGc hFG ↦ ?_⟩
  obtain ⟨U, V, hUo, hVo, hFU, hGV, hUV⟩ :=
    normal_separation (hi.isClosedMap _ hFc) (hi.isClosedMap _ hGc)
      (by
        rw [disjoint_left]
        rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, hab⟩
        exact disjoint_left.mp hFG ha ((hi.injective hab) ▸ hb))
  exact ⟨i ⁻¹' U, i ⁻¹' V, hUo.preimage hi.continuous, hVo.preimage hi.continuous,
    fun a ha ↦ hFU ⟨a, ha, rfl⟩, fun a ha ↦ hGV ⟨a, ha, rfl⟩, hUV.preimage i⟩

end Helpers

/-- If `X` is compact Hausdorff and contains `βℕ`, and `Y` is a non-compact Alexandrov space of
weight at most `𝔠` with a generic point, then `X × Y` is not normal. -/
theorem compact_t2_containsBetaNat_prod_alexandrov_not_normal {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [T2Space X] [ContainsBetaNat X]
    [AlexandrovDiscrete Y] [HasGenericPoint Y] (hnc : ¬CompactSpace Y)
    [WeightAtMostContinuum Y] : ¬NormalSpace (X × Y) := by
  intro hn
  let S := range (minOpen : Y → Set Y)
  obtain ⟨B, hBb, hBc⟩ := WeightAtMostContinuum.out (X := Y)
  have hSB : S ⊆ B := by
    rintro _ ⟨y, rfl⟩
    obtain ⟨b, hbB, hyb, hbsub⟩ := hBb.mem_nhds_iff.mp ((isOpen_minOpen y).mem_nhds (mem_minOpen y))
    have heq : minOpen y = b :=
      Subset.antisymm (minOpen_subset (hBb.isOpen hbB) hyb) hbsub
    exact heq ▸ hbB
  have hSc : #S ≤ Cardinal.continuum.{v} := (mk_le_mk_of_subset hSB).trans hBc
  have hle : #S ≤ #(ULift.{v} (ℕ → Bool)) := by
    simp only [mk_uLift, mk_arrow, mk_nat, mk_bool, lift_uzero,
      two_power_aleph0, lift_continuum]
    exact hSc
  obtain ⟨j₀⟩ := (Cardinal.le_def S (ULift.{v} (ℕ → Bool))).mp hle
  let j : S → (ℕ → Bool) := fun s ↦ (j₀ s).down
  have hj : Injective j := fun _ _ h ↦ j₀.injective (ULift.ext h)
  obtain ⟨π, hπ_cont, hπ_cover⟩ := exists_ext_of_beta_alexandrov (X := X) j hj
  let Z := range π
  let p : X × Y → Z × Y := fun q ↦ (⟨π q.1, mem_range_self q.1⟩, q.2)
  have hp_cont : Continuous p :=
    (hπ_cont.subtype_mk _).comp continuous_fst |>.prodMk continuous_snd
  have hp_surj : Surjective p := fun ⟨⟨z, x, hx⟩, y⟩ ↦ ⟨(x, y), by simp [p, hx]⟩
  have hp_closed : IsClosedMap p := by
    intro F hFc
    rw [← isOpen_compl_iff]
    refine isOpen_iff_forall_mem_open.mpr fun ⟨⟨z, x₀, hx₀⟩, y⟩ hnot ↦ ?_
    have hV : ∀ x : X, π x = z → ∃ V : Set X, IsOpen V ∧ x ∈ V ∧
        (V ×ˢ minOpen y) ⊆ Fᶜ := fun x hx ↦ by
      have hxyF : (x, y) ∈ Fᶜ := fun hmem ↦ hnot ⟨(x, y), hmem, by simp [p, hx]⟩
      obtain ⟨V, U, hVo, hUo, hxV, hyU, hsub⟩ := isOpen_prod_iff.mp hFc.isOpen_compl x y hxyF
      exact ⟨V, hVo, hxV, (prod_mono Subset.rfl (minOpen_subset hUo hyU)).trans hsub⟩
    let V : Set X := ⋃ q : {x : X // π x = z}, (hV q.val q.property).choose
    have hVo : IsOpen V := isOpen_iUnion fun q ↦ (hV q.val q.property).choose_spec.1
    have hfib : ∀ x : X, π x = z → x ∈ V := fun x hx ↦
      mem_iUnion.mpr ⟨⟨x, hx⟩, (hV x hx).choose_spec.2.1⟩
    have hVdisj : (V ×ˢ minOpen y) ⊆ Fᶜ := by
      rintro ⟨x, y'⟩ ⟨hxV, hy'⟩
      obtain ⟨q, hx_mem⟩ := mem_iUnion.mp hxV
      exact (hV q.val q.property).choose_spec.2.2 ⟨hx_mem, hy'⟩
    have hW₀o : IsOpen (π '' Vᶜ)ᶜ := (hπ_cont.isClosedMap _ hVo.isClosed_compl).isOpen_compl
    have hzW₀ : z ∈ (π '' Vᶜ)ᶜ := fun ⟨x, hxV, hxz⟩ ↦ hxV (hfib x hxz)
    refine ⟨(Subtype.val ⁻¹' (π '' Vᶜ)ᶜ) ×ˢ minOpen y, ?_, ?_, ⟨hzW₀, mem_minOpen y⟩⟩
    · rintro ⟨w, y'⟩ ⟨hw, hy'⟩ ⟨⟨x, y''⟩, hy''F, hpeq⟩
      have hwx : π x = w.val := congrArg (fun t : Z × Y ↦ t.1.val) hpeq
      have hyy : y'' = y' := congrArg Prod.snd hpeq
      have hxV : x ∈ V := by_contra fun hx ↦ hw ⟨x, hx, hwx⟩
      exact hVdisj ⟨hxV, hyy ▸ hy'⟩ hy''F
    · exact (hW₀o.preimage continuous_subtypeVal).prod (isOpen_minOpen y)
  have _ : NormalSpace (Z × Y) := normalSpace_of_closed_surj hp_cont hp_surj hp_closed
  let ι : (S → Bool) → Z := fun w ↦
    ⟨fun s ↦ boolToUnit (w s), ⟨(hπ_cover w).choose, (hπ_cover w).choose_spec⟩⟩
  have hι_cont : Continuous ι := Continuous.subtype_mk
    (continuous_pi fun s ↦ (continuous_of_discreteTopology (f := boolToUnit)).comp
      (continuous_apply s)) _
  have hι_inj : Injective ι := fun a b hab ↦ funext fun s ↦
    boolToUnit_injective (congrFun (congrArg Subtype.val hab) s)
  have hι_emb : IsClosedEmbedding ι :=
    hι_cont.isClosedEmbedding hι_inj
  have hprod_emb : IsClosedEmbedding (Prod.map ι (id : Y → Y)) :=
    hι_emb.prodMap IsClosedEmbedding.id
  have _ : NormalSpace ((S → Bool) × Y) := normalSpace_of_isClosedEmbedding hprod_emb
  exact not_normal_prod_cantor_alexandrov hnc inferInstance

/-- Exchanged-factor version of `compact_t2_containsBetaNat_prod_alexandrov_not_normal`. -/
theorem alexandrov_prod_compact_t2_containsBetaNat_not_normal {Y : Type v} {X : Type u}
    [TopologicalSpace Y] [TopologicalSpace X] [AlexandrovDiscrete Y] [HasGenericPoint Y]
    (hnc : ¬CompactSpace Y) [WeightAtMostContinuum Y]
    [CompactSpace X] [T2Space X] [ContainsBetaNat X] : ¬NormalSpace (Y × X) := by
  intro _
  have hn : NormalSpace (X × Y) :=
    normalSpace_of_isClosedEmbedding (_root_.Homeomorph.prodComm X Y).isClosedEmbedding
  exact compact_t2_containsBetaNat_prod_alexandrov_not_normal (X := X) (Y := Y) hnc hn

/-- Neither product of a compact Hausdorff space containing `βℕ` with a non-compact Alexandrov
space of weight at most `𝔠` with a generic point is normal. -/
theorem compact_t2_containsBetaNat_alexandrov_products_not_normal {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [T2Space X] [ContainsBetaNat X]
    [AlexandrovDiscrete Y] [HasGenericPoint Y] (hnc : ¬CompactSpace Y)
    [WeightAtMostContinuum Y] : ¬NormalSpace (X × Y) ∧ ¬NormalSpace (Y × X) :=
  ⟨compact_t2_containsBetaNat_prod_alexandrov_not_normal hnc,
    alexandrov_prod_compact_t2_containsBetaNat_not_normal hnc⟩

end TopologyByExample
