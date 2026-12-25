/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
import all TopologyByExample.OpenProblems.Resolved.Hyperspaces
import TopologyByExample.OpenProblems.Resolved.Hyperspaces
import TopologyByExample.OpenProblems.Resolved.OrderArcs
import Mathlib.Tactic

/-!
# Subcontinua through a point after the replacement of an end point

Let `f` be a map of a continuum `X` onto `T` which is one-to-one except that the preimage `P` of
one point `e` may be large. If every subcontinuum of `X` which meets `P` and its complement contains
`P`, then for `p ∉ P` the subcontinua of `X` through `p` correspond to those of `T` through `f p`.
If moreover `e` is the end of a leg of `T` and the subcontinua of `P` through a point `p` form a
chain, then the subcontinua of `X` through `p` correspond to those of `T` through `e`: the chain is
an arc, and it lengthens the arc of the pieces of the leg.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.EndReplacement

open Hyperspaces SemiKelley

/-- The subcontinua through a point. -/
public abbrev Through {X : Type} [TopologicalSpace X] (p : X) : Type :=
  {A : SubcontinuumHyperspace X // p ∈ A.val.val}

/-- A closed connected set as a point of the hyperspace. -/
private def mk {X : Type} [TopologicalSpace X] (K : Set X) (hK : IsClosed K) (hc : IsConnected K)
    (p : X) (hp : p ∈ K) : Through p := ⟨⟨⟨K, hK, hc.nonempty⟩, hc⟩, hp⟩

private theorem ext' {X : Type} [TopologicalSpace X] {p : X} {K L : Through p}
    (h : K.val.val.val = L.val.val.val) : K = L := Subtype.ext (Subtype.ext (Subtype.ext h))

private theorem compactSpace_through {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (p : X) : CompactSpace (Through p) := by
  have h : Continuous fun A : SubcontinuumHyperspace X ↦ (p, A.val) := by fun_prop
  have h1 : IsClosed {A : SubcontinuumHyperspace X | p ∈ A.val.val} := isClosed_mem.preimage h
  exact isCompact_iff_compactSpace.1 h1.isCompact

private theorem continuous_union {W T : Type} [TopologicalSpace W] [TopologicalSpace T]
    {a b c : W → VietorisHyperspace T} (ha : Continuous a) (hb : Continuous b)
    (hc : ∀ w, (c w).val = (a w).val ∪ (b w).val) : Continuous c := by
  refine continuous_generateFrom_iff.2 ?_
  rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
  · have : c ⁻¹' {F | F.val ⊆ U} = a ⁻¹' {F | F.val ⊆ U} ∩ b ⁻¹' {F | F.val ⊆ U} := by
      ext w
      simp only [mem_preimage, mem_ofPred_eq, mem_inter_iff, hc, union_subset_iff]
    rw [this]
    exact ((isOpen_subset hU).preimage ha).inter ((isOpen_subset hU).preimage hb)
  · have : c ⁻¹' {F | (F.val ∩ U).Nonempty} =
        a ⁻¹' {F | (F.val ∩ U).Nonempty} ∪ b ⁻¹' {F | (F.val ∩ U).Nonempty} := by
      ext w
      simp only [mem_preimage, mem_ofPred_eq, mem_union, hc, union_inter_distrib_right,
        union_nonempty]
    rw [this]
    exact ((isOpen_meets hU).preimage ha).union ((isOpen_meets hU).preimage hb)

/-- The pieces of the leg depend continuously on their first point. -/
private theorem continuous_segments {W T : Type} [TopologicalSpace W] [TopologicalSpace T]
    {leg : I → T} (hleg : Continuous leg) {ρ : W → I} (hρ : Continuous ρ)
    {b : W → VietorisHyperspace T} (hb : ∀ w, (b w).val = leg '' Ici (ρ w)) : Continuous b := by
  refine continuous_image_param (X := I) (κ := fun _ ↦
    (⟨univ, isClosed_univ, univ_nonempty⟩ : VietorisHyperspace I)) continuous_const
    (g := fun q : W × I ↦ leg (max (ρ q.1) q.2)) (by fun_prop) fun K ↦ ?_
  rw [hb]
  ext y
  constructor
  · rintro ⟨t, ht, rfl⟩
    exact ⟨t, mem_univ t, congrArg leg (max_eq_right ht)⟩
  · rintro ⟨t, -, rfl⟩
    exact ⟨_, le_max_left _ _, rfl⟩

private theorem continuous_toNonemptyCompacts {X : Type} [MetricSpace X] [CompactSpace X] :
    Continuous fun F : VietorisHyperspace X ↦
      (⟨⟨F.val, F.property.1.isCompact⟩, F.property.2⟩ : NonemptyCompacts X) := by
  have h : IsEmbedding (NonemptyCompacts.toCompacts (α := X)) :=
    NonemptyCompacts.isEmbedding_toCompacts
  exact h.continuous_iff.2 isClosedEmbedding_toCompacts.continuous

/-- The smallest value of a function on a closed set depends continuously on the set. -/
private theorem exists_min {X : Type} [TopologicalSpace X] [CompactSpace X] {g : X → ℝ}
    (hg : Continuous g) : ∃ m : VietorisHyperspace X → ℝ, Continuous m ∧
      ∀ K, (∃ x ∈ K.val, g x = m K) ∧ ∀ x ∈ K.val, m K ≤ g x := by
  choose x hx hmin using fun K : VietorisHyperspace X ↦
    K.property.1.isCompact.exists_isMinOn K.property.2 hg.continuousOn
  refine ⟨fun K ↦ g (x K), OrderTopology.continuous_iff.2 fun a ↦ ⟨?_, ?_⟩,
    fun K ↦ ⟨⟨x K, hx K, rfl⟩, fun y hy ↦ hmin K hy⟩⟩
  · have : (fun K ↦ g (x K)) ⁻¹' Ioi a = {K | K.val ⊆ g ⁻¹' Ioi a} := by
      ext K
      exact ⟨fun h y hy ↦ lt_of_lt_of_le h (hmin K hy), fun h ↦ h (hx K)⟩
    rw [this]
    exact isOpen_subset (isOpen_Ioi.preimage hg)
  · have : (fun K ↦ g (x K)) ⁻¹' Iio a = {K | (K.val ∩ g ⁻¹' Iio a).Nonempty} := by
      ext K
      exact ⟨fun h ↦ ⟨x K, hx K, h⟩, fun ⟨y, hy, h⟩ ↦ lt_of_le_of_lt (hmin K hy) h⟩
    rw [this]
    exact isOpen_meets (isOpen_Iio.preimage hg)

variable {X T : Type} [MetricSpace X] [CompactSpace X] [TopologicalSpace T] [CompactSpace T]
  [T2Space T] {f : X → T} {e : T}

/-- The subcontinua through a point outside the large fibre. -/
public theorem nonempty_homeomorph_off (hf : Continuous f) (hs : Function.Surjective f)
    (hconn : ∀ L : Set T, IsClosed L → IsConnected L → IsConnected (f ⁻¹' L))
    (hfull : ∀ K : Set X, IsClosed K → IsPreconnected K → (∃ x ∈ K, f x = e) →
      (∃ x ∈ K, f x ≠ e) → f ⁻¹' (f '' K) ⊆ K)
    (hinj : ∀ x y, f x = f y → f x ≠ e → x = y) {p : X} (hp : f p ≠ e) :
    Nonempty (Through p ≃ₜ Through (f p)) := by
  have := compactSpace_through p
  let h (K : Through p) : Through (f p) := mk (f '' K.val.val.val)
    (K.val.val.property.1.isCompact.image hf).isClosed (K.val.property.image f hf.continuousOn)
    (f p) (mem_image_of_mem f K.property)
  have hh : Continuous h := by
    refine Continuous.subtype_mk (Continuous.subtype_mk (?_ : Continuous fun K : Through p ↦
      (h K).val.val) _) _
    refine continuous_image_param (κ := fun K : Through p ↦ K.val.val) (by fun_prop)
      (g := fun q : Through p × X ↦ f q.2) (by fun_prop) fun K ↦ rfl
  have hfull' (K : Through p) : f ⁻¹' (f '' K.val.val.val) = K.val.val.val := by
    refine subset_antisymm ?_ (subset_preimage_image f _)
    by_cases hK : ∃ x ∈ K.val.val.val, f x = e
    · exact hfull _ K.val.val.property.1 K.val.property.isPreconnected hK ⟨p, K.property, hp⟩
    · rintro x ⟨y, hy, hxy⟩
      rwa [← hinj y x hxy fun h ↦ hK ⟨y, hy, h⟩]
  refine ⟨(Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective h ⟨fun K L hKL ↦ ext' ?_,
    fun L ↦ ⟨mk (f ⁻¹' L.val.val.val) (L.val.val.property.1.preimage hf)
      (hconn _ L.val.val.property.1 L.val.property) p L.property,
      ext' (image_preimage_eq _ hs)⟩⟩) hh)⟩
  have h1 : f '' K.val.val.val = f '' L.val.val.val :=
    congrArg (fun M : Through (f p) ↦ M.val.val.val) hKL
  rw [← hfull' K, ← hfull' L, h1]

/-- A height function on the subcontinua through a point of a set in which they form a chain. -/
private theorem exists_height {P : Set X} (hP : IsClosed P) (hPc : IsConnected P)
    (hPn : P.Nontrivial) {p : X} (hp : p ∈ P)
    (hnest : ∀ A B : Set X, IsClosed A → IsClosed B → IsPreconnected A → IsPreconnected B →
      A ⊆ P → B ⊆ P → p ∈ A → p ∈ B → A ⊆ B ∨ B ⊆ A) :
    ∃ ν : VietorisHyperspace X → ℝ, Continuous ν ∧ (∀ K, 0 ≤ ν K ∧ ν K ≤ 1) ∧
      (∀ K, P ⊆ K.val → ν K = 1) ∧
      (∀ K L : VietorisHyperspace X, IsPreconnected K.val → IsPreconnected L.val →
        K.val ⊆ P → L.val ⊆ P → p ∈ K.val → p ∈ L.val → ν K = ν L → K = L) ∧
      ∀ s : ℝ, 0 ≤ s → s ≤ 1 → ∃ K : VietorisHyperspace X, IsConnected K.val ∧ K.val ⊆ P ∧
        p ∈ K.val ∧ ν K = s := by
  have : Nonempty X := ⟨p⟩
  obtain ⟨μ, hμ, hm⟩ := exists_strictMono (X := X)
  let A : NonemptyCompacts X := ⟨⟨{p}, isCompact_singleton⟩, singleton_nonempty p⟩
  let B : NonemptyCompacts X := ⟨⟨P, hP.isCompact⟩, hPc.nonempty⟩
  have hAB : A < B := by
    refine lt_of_le_of_ne (show ({p} : Set X) ⊆ P from singleton_subset_iff.2 hp) fun h ↦ ?_
    have h1 : ({p} : Set X) = P := congrArg (fun K : NonemptyCompacts X ↦ (K : Set X)) h
    exact hPn.ne_singleton h1.symm
  have hD : 0 < μ B - μ A := sub_pos.2 (hm hAB)
  let c (F : VietorisHyperspace X) : NonemptyCompacts X :=
    ⟨⟨F.val, F.property.1.isCompact⟩, F.property.2⟩
  have hc : Continuous c := continuous_toNonemptyCompacts
  have hle {F G : VietorisHyperspace X} (h : F.val ⊆ G.val) : μ (c F) ≤ μ (c G) :=
    hm.monotone (show c F ≤ c G from h)
  let ν (K : VietorisHyperspace X) : ℝ := max 0 (min 1 ((μ (c K) - μ A) / (μ B - μ A)))
  have hν (K : VietorisHyperspace X) (h1 : p ∈ K.val) (h2 : K.val ⊆ P) :
      ν K = (μ (c K) - μ A) / (μ B - μ A) := by
    have h3 : μ A ≤ μ (c K) := hm.monotone (show ({p} : Set X) ⊆ K.val from
      singleton_subset_iff.2 h1)
    have h4 : μ (c K) ≤ μ B := hm.monotone (show K.val ⊆ P from h2)
    change max 0 (min 1 _) = _
    rw [min_eq_right ((div_le_one hD).2 (by linarith)),
      max_eq_right (div_nonneg (by linarith) hD.le)]
  refine ⟨ν, by fun_prop, fun K ↦ ⟨le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩,
    fun K hK ↦ ?_, fun K L hK hL hKP hLP hpK hpL h ↦ ?_, fun s h0 h1 ↦ ?_⟩
  · have h4 : μ B ≤ μ (c K) := hm.monotone (show P ⊆ K.val from hK)
    change max 0 (min 1 _) = _
    rw [min_eq_left ((one_le_div hD).2 (by linarith)),
      max_eq_right zero_le_one]
  · rw [hν K hpK hKP, hν L hpL hLP, div_left_inj₀ hD.ne'] at h
    have h1 : μ (c K) = μ (c L) := by linarith
    have h2 : c K = c L := by
      rcases hnest _ _ K.property.1 L.property.1 hK hL hKP hLP hpK hpL with h2 | h2
      · by_contra hne
        exact (hm (lt_of_le_of_ne (show c K ≤ c L from h2) hne)).ne h1
      · by_contra hne
        exact (hm (lt_of_le_of_ne (show c L ≤ c K from h2) (Ne.symm hne))).ne h1.symm
    exact Subtype.ext (congrArg (fun K : NonemptyCompacts X ↦ (K : Set X)) h2)
  · obtain ⟨φ, -, hmono, hF, hφ0, hφ1, hφ⟩ := exists_orderArc hμ hm isClosed_continua
      (fun A hA B hB h ↦ exists_between hA hB h) (A := A) (B := B)
      (show IsPreconnected ({p} : Set X) from isPreconnected_singleton) hPc.isPreconnected hAB.le
    let s' : I := ⟨s, h0, h1⟩
    have h2 : ({p} : Set X) ⊆ φ s' := by
      have : φ 0 ≤ φ s' := hmono s'.property.1
      rwa [hφ0] at this
    have h3 : (φ s' : Set X) ⊆ P := by
      have : φ s' ≤ φ 1 := hmono s'.property.2
      rwa [hφ1] at this
    let K : VietorisHyperspace X := ⟨φ s', (φ s').isCompact.isClosed, (φ s').nonempty⟩
    have hpK : p ∈ K.val := h2 rfl
    refine ⟨K, ⟨(φ s').nonempty, hF s'⟩, h3, hpK, ?_⟩
    rw [hν K hpK h3, div_eq_iff hD.ne']
    have h4 : μ (c K) = _ := hφ s'
    rw [h4]
    change (1 - s) * μ A + s * μ B - μ A = _
    ring

/-- The subcontinua through a point of the large fibre. -/
public theorem nonempty_homeomorph_on (hf : Continuous f) (hs : Function.Surjective f)
    (hconn : ∀ L : Set T, IsClosed L → IsConnected L → IsConnected (f ⁻¹' L))
    (hfull : ∀ K : Set X, IsClosed K → IsPreconnected K → (∃ x ∈ K, f x = e) →
      (∃ x ∈ K, f x ≠ e) → f ⁻¹' (f '' K) ⊆ K)
    (hPn : (f ⁻¹' {e}).Nontrivial) {p : X} (hp : f p = e)
    (hnest : ∀ A B : Set X, IsClosed A → IsClosed B → IsPreconnected A → IsPreconnected B →
      A ⊆ f ⁻¹' {e} → B ⊆ f ⁻¹' {e} → p ∈ A → p ∈ B → A ⊆ B ∨ B ⊆ A)
    {leg : I → T} (hleg : Continuous leg) {c : T → I} (hc : Continuous c)
    (hcl : ∀ t, c (leg t) = t) (hl1 : leg 1 = e)
    (hlc : ∀ y, 0 < c y → leg (c y) = y)
    (hL : ∀ L : Set T, IsClosed L → IsPreconnected L → e ∈ L → ∀ y ∈ L, leg '' Ici (c y) ⊆ L) :
    Nonempty (Through p ≃ₜ Through e) := by
  have := compactSpace_through p
  have hce : c e = 1 := by rw [← hl1, hcl]
  have hPcl : IsClosed (f ⁻¹' {e}) := isClosed_singleton.preimage hf
  have hP : IsConnected (f ⁻¹' {e}) := hconn _ isClosed_singleton isConnected_singleton
  obtain ⟨ν, hν, hν01, hνP, hνinj, hνsurj⟩ := exists_height hPcl hP hPn hp hnest
  obtain ⟨m, hm, hmin⟩ := exists_min (g := fun x ↦ (c (f x) : ℝ)) (by fun_prop)
  have hm01 (K) : 0 ≤ m K ∧ m K ≤ 1 := by
    obtain ⟨x, -, hx⟩ := (hmin K).1
    exact hx ▸ (c (f x)).property
  -- the two types of subcontinua
  have hcase (K : Through p) : K.val.val.val ⊆ f ⁻¹' {e} ∨ f ⁻¹' {e} ⊆ K.val.val.val ∧
      f ⁻¹' (f '' K.val.val.val) = K.val.val.val := by
    by_cases hK : ∃ x ∈ K.val.val.val, f x ≠ e
    · have h1 := hfull _ K.val.val.property.1 K.val.property.isPreconnected ⟨p, K.property, hp⟩ hK
      exact Or.inr ⟨fun x hx ↦ h1 ⟨p, K.property, hp.trans (Eq.symm hx)⟩,
        subset_antisymm h1 (subset_preimage_image f _)⟩
    · push Not at hK
      exact Or.inl hK
  have hmP (K : Through p) (hK : K.val.val.val ⊆ f ⁻¹' {e}) : m K.val.val = 1 := by
    obtain ⟨x, hx, h⟩ := (hmin K.val.val).1
    rw [← h, show f x = e from hK hx, hce]; rfl
  let ρ (K : Through p) : I := ⟨(1 + m K.val.val - ν K.val.val) / 2,
    by linarith [(hm01 K.val.val).1, (hν01 K.val.val).2],
    by linarith [(hm01 K.val.val).2, (hν01 K.val.val).1]⟩
  have hρ : Continuous ρ := by fun_prop
  -- the pieces of the leg
  have hseg (r : I) : IsConnected (leg '' Ici r) :=
    (isConnected_Ici (a := r)).image leg hleg.continuousOn
  have hsegcl (r : I) : IsClosed (leg '' Ici r) :=
    (isClosed_Ici.isCompact.image hleg).isClosed
  have he (r : I) : e ∈ leg '' Ici r := ⟨1, r.property.2, hl1⟩
  have hfe (K : Through p) : e ∈ f '' K.val.val.val := ⟨p, K.property, hp⟩
  let h (K : Through p) : Through e := mk (f '' K.val.val.val ∪ leg '' Ici (ρ K))
    ((K.val.val.property.1.isCompact.image hf).isClosed.union (hsegcl _))
    ((K.val.property.image f hf.continuousOn).union ⟨e, hfe K, he _⟩ (hseg _)) e
    (Or.inl (hfe K))
  have hh : Continuous h := by
    refine Continuous.subtype_mk (Continuous.subtype_mk (?_ : Continuous fun K : Through p ↦
      (h K).val.val) _) _
    let a (K : Through p) : VietorisHyperspace T := ⟨f '' K.val.val.val,
      (K.val.val.property.1.isCompact.image hf).isClosed, K.val.val.property.2.image f⟩
    let b (K : Through p) : VietorisHyperspace T := ⟨leg '' Ici (ρ K), hsegcl _, (hseg _).nonempty⟩
    refine continuous_union (a := a) (b := b) ?_ ?_ fun K ↦ rfl
    · exact continuous_image_param (κ := fun K : Through p ↦ K.val.val) (by fun_prop)
        (g := fun q : Through p × X ↦ f q.2) (by fun_prop) fun K ↦ rfl
    · exact continuous_segments hleg hρ fun K ↦ rfl
  -- a subcontinuum through the end is determined by its smallest value, if this is positive
  have hdet (L : Set T) (hLc : IsClosed L) (hLp : IsPreconnected L) (heL : e ∈ L) (y : T)
      (hy : y ∈ L) (hy0 : 0 < c y) (hmy : ∀ z ∈ L, c y ≤ c z) : L = leg '' Ici (c y) := by
    refine subset_antisymm (fun z hz ↦ ?_) (hL L hLc hLp heL y hy)
    exact ⟨c z, hmy z hz, hlc z (hy0.trans_le (hmy z hz))⟩
  -- the smallest value for the image
  have hval1 (K : Through p) (hK : K.val.val.val ⊆ f ⁻¹' {e}) :
      (h K).val.val.val = leg '' Ici (ρ K) ∧ (ρ K : ℝ) = 1 - ν K.val.val / 2 := by
    refine ⟨union_eq_right.2 ?_, ?_⟩
    · rintro _ ⟨x, hx, rfl⟩
      rw [show f x = e from hK hx]
      exact he _
    · change (1 + m K.val.val - ν K.val.val) / 2 = _
      rw [hmP K hK]; ring
  have hval2 (K : Through p) (hK : f ⁻¹' {e} ⊆ K.val.val.val) :
      (ρ K : ℝ) = m K.val.val / 2 := by
    change (1 + m K.val.val - ν K.val.val) / 2 = _
    rw [hνP _ hK]; ring
  have hρmin (K : Through p) : leg (ρ K) ∈ (h K).val.val.val ∧
      ∀ z ∈ (h K).val.val.val, ρ K ≤ c z := by
    refine ⟨Or.inr ⟨ρ K, le_rfl, rfl⟩, ?_⟩
    rintro z (⟨x, hx, rfl⟩ | ⟨t, ht, rfl⟩)
    · have h1 := (hmin K.val.val).2 x hx
      change (1 + m K.val.val - ν K.val.val) / 2 ≤ (c (f x) : ℝ)
      rcases hcase K with hK | hK
      · rw [show f x = e from hK hx, hce]
        have := hm01 K.val.val
        have := hν01 K.val.val
        change _ ≤ (1 : ℝ)
        linarith
      · rw [hνP _ hK.1]
        linarith [(hm01 K.val.val).1]
    · rw [hcl]; exact ht
  have hsmall (K : Through p) (hK : ¬ K.val.val.val ⊆ f ⁻¹' {e}) : m K.val.val < 1 := by
    refine lt_of_le_of_ne (hm01 _).2 fun h1 ↦ hK fun x hx ↦ ?_
    have h2 : c (f x) = 1 := le_antisymm (c (f x)).property.2 (by
      have := (hmin K.val.val).2 x hx
      rw [h1] at this; exact this)
    have h3 := hlc (f x) (by rw [h2]; exact zero_lt_one)
    rw [h2, hl1] at h3
    exact h3.symm
  have himg (K : Through p) : IsClosed (f '' K.val.val.val) ∧ IsPreconnected (f '' K.val.val.val) :=
    ⟨(K.val.val.property.1.isCompact.image hf).isClosed,
      K.val.property.isPreconnected.image f hf.continuousOn⟩
  have hbig (K : Through p) (hK : ¬ K.val.val.val ⊆ f ⁻¹' {e}) :
      f '' K.val.val.val = if ρ K = 0 then (h K).val.val.val else
        leg '' {t : I | 2 * (ρ K : ℝ) ≤ t} := by
    have h1 := hval2 K ((hcase K).resolve_left hK).1
    obtain ⟨x, hx, hxm⟩ := (hmin K.val.val).1
    have h2 := hL _ (himg K).1 (himg K).2 (hfe K) (f x) (mem_image_of_mem f hx)
    split_ifs with h0
    · refine (union_eq_left.2 (subset_trans (image_mono ?_) h2)).symm
      have h3 : c (f x) = 0 := Subtype.ext (by
        rw [h0] at h1
        change (0 : ℝ) = _ at h1
        rw [hxm]; change _ = (0 : ℝ); linarith)
      rw [h3, h0]
    · have h3 : 0 < c (f x) := by
        refine lt_of_le_of_ne (c (f x)).property.1 fun h4 ↦ h0 (Subtype.ext ?_)
        rw [h1, ← hxm, ← h4]; simp
      rw [hdet _ (himg K).1 (himg K).2 (hfe K) (f x) (mem_image_of_mem f hx) h3 ?_]
      · congr 1
        ext t
        change (c (f x) : ℝ) ≤ t ↔ _ ≤ _
        rw [hxm, h1]
        constructor <;> intro h <;> linarith
      · rintro _ ⟨z, hz, rfl⟩
        exact hxm.trans_le ((hmin K.val.val).2 z hz)
  refine ⟨(Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective h
    ⟨fun K L hKL ↦ ?_, fun L ↦ ?_⟩) hh)⟩
  · have hset : (h K).val.val.val = (h L).val.val.val := by rw [hKL]
    have hρe : ρ K = ρ L := by
      refine le_antisymm ?_ ?_
      · have := (hρmin K).2 _ (hset ▸ (hρmin L).1)
        rwa [hcl] at this
      · have := (hρmin L).2 _ (hset ▸ (hρmin K).1)
        rwa [hcl] at this
    have hhalf (K : Through p) : K.val.val.val ⊆ f ⁻¹' {e} ↔ 1 / 2 ≤ (ρ K : ℝ) := by
      refine ⟨fun hK ↦ ?_, fun h1 ↦ by_contra fun hK ↦ ?_⟩
      · rw [(hval1 K hK).2]; linarith [(hν01 K.val.val).2]
      · rw [hval2 K ((hcase K).resolve_left hK).1] at h1
        linarith [hsmall K hK]
    by_cases hK : K.val.val.val ⊆ f ⁻¹' {e}
    · have hL' := (hhalf L).2 (hρe ▸ (hhalf K).1 hK)
      refine Subtype.ext (Subtype.ext (hνinj _ _ K.val.property.isPreconnected
        L.val.property.isPreconnected hK hL' K.property L.property ?_))
      have h1 := (hval1 K hK).2
      have h2 := (hval1 L hL').2
      rw [hρe] at h1
      linarith
    · have hL' : ¬ L.val.val.val ⊆ f ⁻¹' {e} := fun h1 ↦
        hK ((hhalf K).2 (hρe ▸ (hhalf L).1 h1))
      refine ext' ?_
      rw [← ((hcase K).resolve_left hK).2, ← ((hcase L).resolve_left hL').2, hbig K hK, hbig L hL',
        hρe, hset]
  · obtain ⟨y, hy, hym⟩ := L.val.val.property.1.isCompact.exists_isMinOn L.val.val.property.2
      hc.continuousOn
    have hLcl := L.val.val.property.1
    have hLc := L.val.property.isPreconnected
    have hpre {M : Set T} (hM : IsClosed M) (hMc : IsConnected M) (heM : e ∈ M) :
        ∃ K : Through p, K.val.val.val = f ⁻¹' M ∧ f '' K.val.val.val = M ∧
          f ⁻¹' {e} ⊆ K.val.val.val :=
      ⟨mk (f ⁻¹' M) (hM.preimage hf) (hconn _ hM hMc) p (by rw [mem_preimage, hp]; exact heM), rfl,
        image_preimage_eq _ hs, fun x hx ↦ by
          change f x ∈ M
          rw [show f x = e from hx]; exact heM⟩
    rcases eq_or_lt_of_le (c y).property.1 with h0 | h0
    · obtain ⟨K, -, hK, -⟩ := hpre hLcl L.val.property L.property
      refine ⟨K, ext' ?_⟩
      change f '' K.val.val.val ∪ leg '' Ici (ρ K) = _
      rw [hK]
      refine union_eq_left.2 (subset_trans (image_mono fun t _ ↦ ?_)
        (hL _ hLcl hLc L.property y hy))
      exact h0.symm.trans_le t.property.1
    · have hdet' := hdet _ hLcl hLc L.property y hy h0 hym
      by_cases hhalf : 1 / 2 ≤ (c y : ℝ)
      · obtain ⟨K, hKc, hKP, hpK, hK⟩ := hνsurj (2 * (1 - c y))
          (by linarith [(c y).property.2]) (by linarith)
        refine ⟨⟨⟨K, hKc⟩, hpK⟩, ext' ?_⟩
        have h1 := hval1 ⟨⟨K, hKc⟩, hpK⟩ hKP
        rw [h1.1, hdet']
        have h2 : ρ ⟨⟨K, hKc⟩, hpK⟩ = c y := Subtype.ext (by
          rw [h1.2]; change 1 - ν K / 2 = _; rw [hK]; ring)
        rw [h2]
      · let r : I := ⟨2 * c y, by linarith [(c y).property.1], by linarith⟩
        obtain ⟨K, hK1, hK, hKP⟩ := hpre (hsegcl r) (hseg r) (he r)
        refine ⟨K, ext' ?_⟩
        have hmK : m K.val.val = r := by
          refine le_antisymm ?_ ?_
          · obtain ⟨x, hx⟩ := hs (leg r)
            have := (hmin K.val.val).2 x (by rw [hK1, mem_preimage, hx]; exact ⟨r, le_rfl, rfl⟩)
            rwa [hx, hcl] at this
          · obtain ⟨x, hx, hxm⟩ := (hmin K.val.val).1
            rw [hK1] at hx
            obtain ⟨t, ht, htx⟩ := hx
            rw [← hxm, ← htx, hcl]
            exact ht
        have h2 : ρ K = c y := Subtype.ext (by
          rw [hval2 K hKP, hmK]; change 2 * (c y : ℝ) / 2 = _; ring)
        change f '' K.val.val.val ∪ leg '' Ici (ρ K) = _
        rw [hK, h2, hdet', union_eq_right]
        refine image_mono fun t ht ↦ ?_
        have h3 : 2 * (c y : ℝ) ≤ t := ht
        have h4 : (0 : ℝ) < c y := h0
        change (c y : ℝ) ≤ t
        linarith

end TopologyByExample.OpenProblems.Resolved.EndReplacement
