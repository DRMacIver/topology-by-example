/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Testing implications between α-properties on countable Fréchet spaces

At a fixed point keep the original converging sets and isolate all
other points. This gives a Hausdorff Fréchet–Urysohn topology without
changing the amalgamation problem at the chosen point. A countable
family of countable sets only needs a countable subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Filter Function

namespace TopologyByExample.Alpha

variable {X : Type} [t : TopologicalSpace X] {k l : Kind}

@[instance_reducible] private def focus (x : X) : TopologicalSpace X where
  IsOpen U := x ∈ U → ∀ A, Converges x A → (A \ U).Finite
  isOpen_univ := by simp
  isOpen_inter U V hu hv h A ha := by
    rw [sdiff_inter]
    exact (hu h.1 A ha).union (hv h.2 A ha)
  isOpen_sUnion S hs h A ha := by
    obtain ⟨U, hu, hx⟩ := h
    exact (hs U hu hx A ha).subset (sdiff_subset_sdiff Subset.rfl (subset_sUnion_of_mem hu))

private theorem focus_iff (x : X) (A : Set X) :
    @Converges X (focus x) x A ↔ Converges x A := by
  let := focus x
  constructor
  · intro ha U hu
    have ho : IsOpen U := fun _ B hb ↦ hb U hu
    exact ha _ (ho.mem_nhds (@mem_of_mem_nhds _ t _ _ hu))
  · intro ha U hu
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    exact (ho hx A ha).subset (sdiff_subset_sdiff Subset.rfl hv)

private theorem focus_t2 (x : X) : @T2Space X (focus x) := by
  let := focus x
  constructor
  intro a b hab
  have hc (y : X) : IsOpen ({y} : Set X)ᶜ := by
    intro _ A _
    exact (finite_singleton y).subset (by simp)
  by_cases h : a = x
  · have ho : IsOpen {b} := fun hb ↦ (hab (h.trans hb)).elim
    exact ⟨_, _, hc b, ho, hab, rfl, disjoint_compl_left⟩
  · have ho : IsOpen {a} := fun ha ↦ (h (Eq.symm ha)).elim
    exact ⟨_, _, ho, hc a, rfl, hab.symm, disjoint_compl_right⟩

private theorem focus_frechet (x : X) : @FrechetUrysohnSpace X (focus x) := by
  let := focus x
  constructor
  intro S y hy
  by_cases h : y ∈ S
  · exact ⟨fun _ ↦ y, fun _ ↦ h, tendsto_const_nhds⟩
  have hxy : y = x := by
    by_contra hn
    have ho : IsOpen {y} := fun hm ↦ (hn (Eq.symm hm)).elim
    obtain ⟨z, hz, hzS⟩ := mem_closure_iff.mp hy _ ho rfl
    exact h ((show z = y from hz) ▸ hzS)
  subst y
  have hn : ¬IsOpen Sᶜ := by
    intro hc
    obtain ⟨z, hz, hzS⟩ := mem_closure_iff.mp hy _ hc h
    exact hz hzS
  have he : ∃ A, @Converges X t x A ∧ (A ∩ S).Infinite := by
    by_contra! ha
    apply hn
    intro _ A hA
    simpa using ha A hA
  obtain ⟨A, ha, hi⟩ := he
  let e : ℕ ↪ (A ∩ S : Set X) := hi.natEmbedding _
  let f : ℕ → X := fun n ↦ (e n).val
  have hf : Injective f := Subtype.val_injective.comp e.injective
  refine ⟨f, fun n ↦ (e n).property.2, tendsto_def.mpr fun U hu ↦ ?_⟩
  have ht := (((@focus_iff X t x _).mpr ha U hu).preimage hf.injOn).eventually_cofinite_notMem
  rw [Nat.cofinite_eq_atTop] at ht
  exact ht.mono fun n hn ↦ Classical.byContradiction fun hu' ↦ hn ⟨(e n).property.1, hu'⟩

private theorem focus_space (x : X) (h : Space k X) : @Space k X (focus x) := by
  let := focus x
  constructor
  intro y s hs hd
  by_cases hy : y = x
  · subst y
    obtain ⟨A, ha, hc, hi, ht, hk⟩ := h.out x s (fun n ↦
      ⟨(hs n).1, (hs n).2.1, (@focus_iff X t x _).mp (hs n).2.2⟩) hd
    exact ⟨A, ha, hc, hi, (@focus_iff X t x _).mpr ht, hk⟩
  · have ho : IsOpen {y} := fun hm ↦ (hy (Eq.symm hm)).elim
    exact ((hs 0).2.1 (((hs 0).2.2 _ (ho.mem_nhds rfl)).of_sdiff (finite_singleton y))).elim

private theorem of_frechet_test [Countable X]
    (h : ∀ (Y : Type) [Countable Y] [TopologicalSpace Y] [T2Space Y] [FrechetUrysohnSpace Y],
      Space k Y → Space l Y) (hp : Space k X) : Space l X := by
  constructor
  intro x s hs hd
  have h' := @h X _ (focus x) (focus_t2 x) (focus_frechet x) (focus_space x hp)
  obtain ⟨A, ha, hc, hi, ht, hk⟩ := h'.out x s (fun n ↦
    ⟨(hs n).1, (hs n).2.1, (@focus_iff X t x _).mpr (hs n).2.2⟩) hd
  exact ⟨A, ha, hc, hi, (@focus_iff X t x _).mp ht, hk⟩

omit [TopologicalSpace X] in
private theorem captures_map {Y : Type} {f : Y → X} (hi : Injective f)
    {s : ℕ → Set Y} {A : Set Y} (h : Captures s A k) :
    Captures (fun n ↦ f '' s n) (f '' A) k := by
  cases k <;> simpa only [Captures, ← image_sdiff hi, ← image_inter hi,
    finite_image_iff hi.injOn, infinite_image_iff hi.injOn, image_nonempty] using h

/-- An implication between any two of the five α-properties holds for all
spaces exactly when it holds for countable Hausdorff Fréchet–Urysohn spaces. -/
theorem frechet_test_iff :
    (∀ (Y : Type) [TopologicalSpace Y], Space k Y → Space l Y) ↔
    (∀ (Y : Type) [Countable Y] [TopologicalSpace Y] [T2Space Y] [FrechetUrysohnSpace Y],
      Space k Y → Space l Y) := by
  refine ⟨fun h Y _ _ _ _ ↦ h Y, ?_⟩
  intro h X t hp
  constructor
  intro x s hs hd
  let D := insert x (⋃ i, s i)
  have : Countable D := ((countable_iUnion fun i ↦ (hs i).1).insert x).to_subtype
  let f : D → X := Subtype.val
  have hf : IsEmbedding f := IsEmbedding.subtypeVal
  have hi := hf.injective
  let v (i : ℕ) := f ⁻¹' s i
  have he (i : ℕ) : f '' v i = s i :=
    image_preimage_eq_of_subset fun y hy ↦ ⟨⟨y, Or.inr (mem_iUnion.mpr ⟨i, hy⟩)⟩, rfl⟩
  let y : D := ⟨x, mem_insert _ _⟩
  have hv (i : ℕ) : (v i).Countable ∧ (v i).Infinite ∧ Converges y (v i) := by
    refine ⟨to_countable _, .of_image f (by rw [he]; exact (hs i).2.1), ?_⟩
    intro U hu
    rw [hf.isInducing.nhds_eq_comap] at hu
    obtain ⟨V, hv, hvu⟩ := mem_comap.mp hu
    exact (((hs i).2.2 V hv).preimage hi.injOn).subset fun z hz ↦
      ⟨hz.1, fun h ↦ hz.2 (hvu h)⟩
  have hD : Space l D := of_frechet_test h (of_embedding hf)
  obtain ⟨A, ha, hc, hinf, ht, hk⟩ := hD.out y v hv (fun e i j hij ↦
    disjoint_left.mpr fun _ ha hb ↦ disjoint_left.mp (hd e hij) ha hb)
  refine ⟨f '' A, ?_, hc.image f, hinf.image hi.injOn, ?_, ?_⟩
  · rintro _ ⟨z, hz, rfl⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (ha hz)
    exact mem_iUnion.mpr ⟨i, hi⟩
  · intro U hu
    refine ((ht _ (hf.continuous.continuousAt.preimage_mem_nhds hu)).image f).subset ?_
    rintro _ ⟨⟨z, hz, rfl⟩, hz'⟩
    exact ⟨z, ⟨hz, hz'⟩, rfl⟩
  · simpa only [he] using captures_map hi hk

end TopologyByExample.Alpha
