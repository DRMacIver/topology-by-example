/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Homology

/-!
# Homology vanishes above the height of a locally finite T₀ space

A chain of specializations of length `k` in a space is a list of `k + 1` distinct points,
each in the closure of the next. If a finite T₀ space has no such chain of length `k`, its
singular homology vanishes in degrees at least `k`. This is the familiar statement that the
homology of a finite space vanishes above its height, proved here by induction on the number
of points with the Mayer–Vietoris sequence for the open star of a minimal point and the
complement of that point; the overlap has shorter chains.

Singular chains have compact support. In a T₀ space where every point has a finite open
neighbourhood, a compact set lies in a finite open subspace, so the same vanishing holds
without finiteness.

For finite spaces the bound also follows from McCord's theorem and the dimension of the order
complex (Barmak, *Algebraic Topology of Finite Topological Spaces and Applications*, §1.4; not
checked against the source).

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory CategoryTheory.Limits Convexity Set Topology

namespace TopologyByExample.FiniteT0

universe u

/-- No `k + 1` distinct points of the space form a chain of specializations. -/
def NoSpecializationChain (X : Type*) [TopologicalSpace X] (k : ℕ) : Prop :=
  ∀ c : Fin (k + 1) → X, Function.Injective c → ¬ ∀ i j, i ≤ j → c j ⤳ c i

/-- A space with no chain of length zero is empty. -/
theorem NoSpecializationChain.isEmpty {X : Type*} [TopologicalSpace X]
    (h : NoSpecializationChain X 0) : IsEmpty X :=
  ⟨fun x ↦ h (fun _ ↦ x) (fun i j _ ↦ Fin.ext (by have := i.isLt; have := j.isLt; omega))
    fun _ _ _ ↦ specializes_rfl⟩

/-- Chains in a subspace are chains in the ambient space. -/
theorem NoSpecializationChain.subtype {X : Type*} [TopologicalSpace X] {k : ℕ}
    (h : NoSpecializationChain X k) (S : Set X) : NoSpecializationChain S k :=
  fun c hc hchain ↦ h (Subtype.val ∘ c) (Subtype.val_injective.comp hc)
    fun i j hij ↦ (hchain i j hij).map continuous_subtypeVal

/-- A finite space with `m` points has no chain of length `m`. -/
theorem noSpecializationChain_card (X : Type*) [TopologicalSpace X] [Finite X] :
    NoSpecializationChain X (Nat.card X) := fun c hc _ ↦ by
  have := Nat.card_le_card_of_injective c hc
  simp at this

/-- A map injective near every point reflects chains of specializations. -/
theorem NoSpecializationChain.of_locallyInjective {Y X : Type*} [TopologicalSpace Y]
    [TopologicalSpace X] {f : Y → X} (hc : Continuous f) (hf : ∀ y, ∃ U ∈ 𝓝 y, InjOn f U)
    {k : ℕ} (h : NoSpecializationChain X k) : NoSpecializationChain Y k := by
  intro c hinj hchain
  refine h (f ∘ c) ?_ fun i j hij ↦ (hchain i j hij).map hc
  intro i j hij
  rcases le_total i j with hle | hle
  · obtain ⟨U, hU, hU'⟩ := hf (c i)
    exact hinj (hU' (mem_of_mem_nhds ((hchain i j hle) hU)) (mem_of_mem_nhds hU) hij.symm).symm
  · obtain ⟨U, hU, hU'⟩ := hf (c j)
    exact hinj (hU' (mem_of_mem_nhds ((hchain j i hle) hU)) (mem_of_mem_nhds hU) hij)

private theorem exists_min_openCover {Y : Type u} [TopologicalSpace Y]
    [PartialOrder Y] [Topology.IsUpperSet Y] [Finite Y] [Nonempty Y] :
    ∃ b : Y, IsOpen (Ici b) ∧ IsOpen ({b}ᶜ : Set Y) ∧ Ici b ∪ {b}ᶜ = univ := by
  classical
  obtain ⟨x⟩ := (inferInstance : Nonempty Y)
  obtain ⟨a, _, ha⟩ := Finite.exists_le_maximal
    (α := Yᵒᵈ) (p := fun _ ↦ True) (a := OrderDual.toDual x) trivial
  let b : Y := OrderDual.ofDual a
  have hb : IsMin b := fun _ h ↦ ha.2 trivial h
  refine ⟨b, Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici b),
    ((isClosed_singleton_iff_isMin b).2 hb).isOpen_compl, eq_univ_of_forall ?_⟩
  intro y
  by_cases h : y = b
  · subst y
    exact Or.inl (mem_Ici.mpr le_rfl)
  · exact Or.inr (by simpa using h)

/-- Removing the bottom of the open star of a point shortens every chain. -/
private theorem noSpecializationChain_star {Y : Type u} [TopologicalSpace Y] [T0Space Y]
    {k : ℕ} (h : NoSpecializationChain Y (k + 1)) (b : Y) :
    NoSpecializationChain
      (((letI := specializationOrder Y; Ici b) ∩ ({b}ᶜ : Set Y) : Set Y)) k := by
  let _ := specializationOrder Y
  intro c hc hchain
  let c' : Fin (k + 2) → Y := Fin.cons b fun i ↦ (c i).val
  refine h c' ?_ ?_
  · refine Fin.cons_injective_iff.mpr ⟨?_, Subtype.val_injective.comp hc⟩
    rintro ⟨i, hi⟩
    exact (c i).property.2 hi
  · intro i j hij
    induction j using Fin.cases with
    | zero =>
      rw [Fin.le_zero_iff.mp hij]
    | succ j =>
      induction i using Fin.cases with
      | zero => exact (c j).property.1
      | succ i =>
        exact (hchain i j (Fin.succ_le_succ_iff.mp hij)).map continuous_subtypeVal

/-- A finite T₀ space with no chain of specializations of length `k` has no singular
homology in degrees at least `k`. -/
theorem singularHomology_subsingleton_of_noSpecializationChain {X : Type u}
    [TopologicalSpace X] [Finite X] [T0Space X] (R : Type) [CommRing R] {k n : ℕ}
    (hX : NoSpecializationChain X k) (hn : k ≤ n) : Subsingleton (SingularHomology R X n) := by
  classical
  let P (m : ℕ) := ∀ (Y : Type u) [TopologicalSpace Y] [Finite Y] [T0Space Y],
    Nat.card Y = m → ∀ k, NoSpecializationChain Y k → ∀ n, k ≤ n →
      Subsingleton (SingularHomology R Y n)
  suffices h : ∀ m, P m by exact h _ X rfl k hX n hn
  intro m
  induction m using Nat.strong_induction_on with
  | ind m ih =>
    intro Y _ _ _ hm k hk n hn
    cases isEmpty_or_nonempty Y with
    | inl hE =>
      let _ := hE
      exact isEmpty_singularHomology_subsingleton R n
    | inr hN =>
      let _ := hN
      obtain ⟨y⟩ := hN
      obtain ⟨k, rfl⟩ : ∃ k', k = k' + 1 := by
        rcases k with _ | k
        · exact (hk.isEmpty.false y).elim
        · exact ⟨k, rfl⟩
      obtain ⟨n, rfl⟩ : ∃ n', n = n' + 1 := ⟨n - 1, by omega⟩
      let _ := specializationOrder Y
      let _ := isUpperSet_specializationOrder Y
      obtain ⟨b, hU, hV, hUV⟩ := exists_min_openCover (Y := Y)
      let U := Ici b
      let V : Set Y := {b}ᶜ
      let : ContractibleSpace U := FinitePoset.contractibleSpace_Ici b
      let : Subsingleton (SingularHomology R U (n + 1)) :=
        contractible_singularHomology_subsingleton R (Nat.succ_pos _)
      let _ := Fintype.ofFinite Y
      have card_lt (S : Set Y) (hs : b ∉ S) : Nat.card S < m := by
        let _ := Fintype.ofFinite S
        rw [← hm, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
        exact Fintype.card_subtype_lt hs
      let : Subsingleton (SingularHomology R V (n + 1)) :=
        ih _ (card_lt V (by simp [V])) V rfl (k + 1) (hk.subtype V) _ hn
      let : Subsingleton (SingularHomology R (U ∩ V : Set Y) n) :=
        ih _ (card_lt (U ∩ V) (by simp [V])) (U ∩ V : Set Y) rfl k
          (noSpecializationChain_star hk b) _ (by omega)
      refine ⟨fun x y ↦ sub_eq_zero.mp ?_⟩
      obtain ⟨p, hp⟩ := (mayerVietoris_exact_right R hU hV hUV n (x - y)).mp
        (Subsingleton.elim _ _)
      rw [show p = 0 from Subsingleton.elim _ _, map_zero] at hp
      exact hp.symm

/-- Every cycle of positive degree bounds once the singular homology vanishes. -/
private theorem exists_boundary_of_subsingleton {X : Type u} [TopologicalSpace X]
    (R : Type) [CommRing R] (n : ℕ) [Subsingleton (SingularHomology R X (n + 1))]
    (c : ConcreteChain R X (n + 1)) (hc : concreteBoundary R X n c = 0) :
    ∃ b : ConcreteChain R X (n + 2), concreteBoundary R X (n + 1) b = c := by
  let K := concreteSingularChainComplex R X
  have hz : IsZero (K.homology (n + 1)) :=
    (singularHomologyIsoConcrete R X (n + 1)).isZero_iff.mp
      (ModuleCat.isZero_of_subsingleton _)
  have hex : K.ExactAt (n + 1) := (K.exactAt_iff_isZero_homology (n + 1)).mpr hz
  rw [K.exactAt_iff' (n + 2) (n + 1) n (by simp) (by simp),
    ShortComplex.moduleCat_exact_iff] at hex
  obtain ⟨b, hb⟩ := hex c (by
    change (K.d (n + 1) n) c = 0
    rwa [concreteSingularChainComplex_d_succ])
  refine ⟨b, ?_⟩
  change K.d (n + 2) (n + 1) b = c at hb
  rwa [concreteSingularChainComplex_d_succ] at hb

/-- The singular homology vanishes in positive degrees once every cycle bounds. -/
private theorem subsingleton_of_forall_exists_boundary {X : Type u} [TopologicalSpace X]
    (R : Type) [CommRing R] (n : ℕ)
    (h : ∀ c : ConcreteChain R X (n + 1), concreteBoundary R X n c = 0 →
      ∃ b : ConcreteChain R X (n + 2), concreteBoundary R X (n + 1) b = c) :
    Subsingleton (SingularHomology R X (n + 1)) := by
  apply ModuleCat.isZero_iff_subsingleton.mp
  apply (singularHomologyIsoConcrete R X (n + 1)).isZero_iff.mpr
  let K := concreteSingularChainComplex R X
  have hex : K.ExactAt (n + 1) := by
    rw [K.exactAt_iff' (n + 2) (n + 1) n (by simp) (by simp),
      ShortComplex.moduleCat_exact_iff]
    intro c hc
    change (K.d (n + 1) n) c = 0 at hc
    rw [concreteSingularChainComplex_d_succ] at hc
    obtain ⟨b, hb⟩ := h c hc
    refine ⟨b, ?_⟩
    change K.d (n + 2) (n + 1) b = c
    rwa [concreteSingularChainComplex_d_succ]
  exact hex.isZero_homology

/-- A singular chain lies in an open subspace containing the images of its simplices. -/
private theorem exists_chain_subtype {X : Type u} [TopologicalSpace X] (R : Type) [CommRing R]
    {n : ℕ} (W : Set X) (c : ConcreteChain R X n)
    (hc : ∀ s ∈ c.support, range s ⊆ W) :
    ∃ c' : ConcreteChain R W n,
      concreteMapChain R ⟨Subtype.val, continuous_subtypeVal⟩ n c' = c := by
  let f : C(StdSimplex ℝ (Fin (n + 1)), W) → C(StdSimplex ℝ (Fin (n + 1)), X) :=
    fun s ↦ (⟨Subtype.val, continuous_subtypeVal⟩ : C(W, X)).comp s
  have hmem : c ∈ Finsupp.supported R R (f '' univ) := by
    intro s hs
    refine ⟨⟨Set.codRestrict s W fun t ↦ hc s hs (mem_range_self t),
      s.continuous.codRestrict _⟩, mem_univ _, ?_⟩
    ext t
    rfl
  rw [← Finsupp.lmapDomain_supported, Finsupp.supported_univ] at hmem
  obtain ⟨c', -, hc'⟩ := hmem
  exact ⟨c', hc'⟩

/-- It suffices to fill cycles carried by finite subspaces when each point has a finite
open neighbourhood. The filling itself can use points outside the subspace. -/
theorem subsingleton_of_finite_cycles {X : Type u} [TopologicalSpace X]
    (hfin : ∀ x : X, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V.Finite)
    (R : Type) [CommRing R] (n : ℕ)
    (fill : ∀ (W : Set X) [Finite W] (c : ConcreteChain R W (n + 1)),
      concreteBoundary R W n c = 0 → ∃ b : ConcreteChain R X (n + 2),
        concreteBoundary R X (n + 1) b =
          concreteMapChain R ⟨Subtype.val, continuous_subtypeVal⟩ (n + 1) c) :
    Subsingleton (SingularHomology R X (n + 1)) := by
  classical
  refine subsingleton_of_forall_exists_boundary R n fun c hc ↦ ?_
  choose V hVo hxV hVf using hfin
  let K := ⋃ s ∈ c.support, range s
  have hK : IsCompact K :=
    c.support.isCompact_biUnion fun s _ ↦ isCompact_range s.continuous
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover V hVo fun y _ ↦ mem_iUnion.mpr ⟨y, hxV y⟩
  let W := ⋃ y ∈ t, V y
  let : Finite W := (t.finite_toSet.biUnion fun y _ ↦ hVf y).to_subtype
  let i : C(W, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  obtain ⟨c', rfl⟩ := exists_chain_subtype R W c fun s hs _ hz ↦
    ht (mem_iUnion₂.mpr ⟨s, hs, hz⟩)
  have hinj : Function.Injective (concreteMapChain R i n) :=
    Finsupp.mapDomain_injective fun s s' h ↦ ContinuousMap.ext fun t ↦
      Subtype.val_injective (DFunLike.congr_fun h t)
  have hc' : concreteBoundary R W n c' = 0 := by
    apply hinj
    rw [map_zero, ← LinearMap.comp_apply, ← concreteBoundary_comp_mapChain]
    exact hc
  exact fill W c' hc'

/-- A T₀ space in which every point has a finite open neighbourhood and with no chain of
specializations of length `k` has no singular homology in degrees at least `k`. -/
theorem singularHomology_subsingleton_of_finite_nhds {X : Type u} [TopologicalSpace X]
    [T0Space X] (hfin : ∀ x : X, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V.Finite)
    (R : Type) [CommRing R] {k n : ℕ} (hX : NoSpecializationChain X k) (hn : k ≤ n) :
    Subsingleton (SingularHomology R X n) := by
  classical
  cases isEmpty_or_nonempty X with
  | inl hE => exact isEmpty_singularHomology_subsingleton R n
  | inr hN =>
    obtain ⟨x⟩ := hN
    obtain ⟨n, rfl⟩ : ∃ n', n = n' + 1 := by
      rcases k with _ | k
      · exact (hX.isEmpty.false x).elim
      · exact ⟨n - 1, by omega⟩
    refine subsingleton_of_finite_cycles hfin R n ?_
    intro W _ c' hc'
    let i : C(W, X) := ⟨Subtype.val, continuous_subtypeVal⟩
    let : Subsingleton (SingularHomology R W (n + 1)) :=
      singularHomology_subsingleton_of_noSpecializationChain R (hX.subtype W) hn
    obtain ⟨b, hb⟩ := exists_boundary_of_subsingleton R n c' hc'
    refine ⟨concreteMapChain R i (n + 2) b, ?_⟩
    rw [← LinearMap.comp_apply, concreteBoundary_comp_mapChain, LinearMap.comp_apply, hb]

end TopologyByExample.FiniteT0
