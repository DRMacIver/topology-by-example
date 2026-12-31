/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarCovering
public import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Set.Finite.Powerset

/-!
# Finite families of images in strongly star-compact spaces

For any continuous map to a Hausdorff space, a locally finite family has
only finitely many distinct images. Otherwise one can choose infinitely many
different members and one point in each with all image values distinct.
The singleton closures are locally finite and disjoint. Separate the images
in finite blocks of increasing size to rule out a finite star selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.StarCover.StronglyStarCompact

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y]

private theorem closure_fibre {f : X → Y} (hf : Continuous f) (x : X) :
    closure ({x} : Set X) ⊆ f ⁻¹' {f x} :=
  closure_minimal (singleton_subset_iff.mpr rfl) (isClosed_singleton.preimage hf)

private theorem hit_neighbourhoods (h : StronglyStarCompact X) {f : X → Y} (hf : Continuous f)
    {p : ι → X} (hl : LocallyFinite fun i ↦ ({p i} : Set X)) (hi : Injective (f ∘ p))
    (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hs : ∀ i, closure {p i} ⊆ U i) :
    ∃ A : Set X, A.Finite ∧ ∀ i, (A ∩ U i).Nonempty := by
  let F (i) := closure ({p i} : Set X)
  have hF : LocallyFinite F := hl.closure
  have hval (i) {x : X} (hx : x ∈ F i) : f x = f (p i) := closure_fibre hf (p i) hx
  let B (i) := ⋃ j : {j // j ≠ i}, F j.val
  have hb (i) : IsClosed (B i) :=
    (hF.comp_injective Subtype.val_injective).isClosed_iUnion fun _ ↦ isClosed_closure
  let W (i) := U i \ B i
  have hw (i) : F i ⊆ W i := by
    refine fun x hx ↦ ⟨hs i hx, fun hx' ↦ ?_⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp hx'
    exact j.property (hi ((hval j.val hj).symm.trans (hval i hx)))
  let D := ⋃ i, F i
  let 𝒰 := insert Dᶜ (range W)
  have hopen : ∀ V ∈ 𝒰, IsOpen V := by
    rintro _ (rfl | ⟨i, rfl⟩)
    · exact (hF.isClosed_iUnion fun _ ↦ isClosed_closure).isOpen_compl
    exact (ho i).sdiff (hb i)
  have hcov : ⋃₀ 𝒰 = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ D
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      exact mem_sUnion.mpr ⟨_, Or.inr (mem_range_self i), hw i hi⟩
    exact mem_sUnion.mpr ⟨_, Or.inl rfl, hx⟩
  obtain ⟨A, ha, he⟩ := h 𝒰 hopen hcov
  refine ⟨A, ha, fun i ↦ ?_⟩
  have hx : p i ∈ F i := subset_closure rfl
  obtain ⟨V, hv, hiV, a, haA, haV⟩ :=
    mem_star.mp (he.symm ▸ mem_univ (p i) : p i ∈ star A 𝒰)
  rcases hv with rfl | ⟨j, rfl⟩
  · exact (hiV (mem_iUnion.mpr ⟨i, hx⟩)).elim
  have hij : i = j := by_contra fun hn ↦ hiV.2 (mem_iUnion.mpr ⟨⟨i, hn⟩, hx⟩)
  exact ⟨a, haA, hij.symm ▸ haV.1⟩

private theorem no_infinite_matching (h : StronglyStarCompact X) {f : X → Y}
    (hf : Continuous f) {x : ℕ → X} (hl : LocallyFinite fun i ↦ ({x i} : Set X))
    (hi : Injective (f ∘ x)) : False := by
  let I := Σ n : ℕ, Fin n
  obtain ⟨e, he⟩ := Countable.exists_injective_nat I
  let p := x ∘ e
  have hp : Injective (f ∘ p) := hi.comp he
  let g (n : ℕ) (i : Fin n) := f (p ⟨n, i⟩)
  choose V hv hd using fun n ↦ (finite_range (g n)).t2_separation
  let U (i : I) := f ⁻¹' V i.1 (f (p i))
  have hs (i) : closure {p i} ⊆ U i :=
    (closure_fibre hf (p i)).trans (preimage_mono (singleton_subset_iff.mpr (hv _ _).1))
  obtain ⟨A, ha, hh⟩ := hit_neighbourhoods h hf (hl.comp_injective he) hp U
    (fun _ ↦ (hv _ _).2.preimage hf) hs
  let := ha.fintype
  let m := Fintype.card A + 1
  choose a haA haU using fun i : Fin m ↦ hh ⟨m, i⟩
  let q (i : Fin m) := (⟨a i, haA i⟩ : A)
  have hq : Injective q := by
    intro i j hij
    have heq : a i = a j := congrArg Subtype.val hij
    have hv' : g m i = g m j := by
      by_contra hn
      exact disjoint_left.mp (hd m (mem_range_self i) (mem_range_self j) hn)
        (haU i) (heq.symm ▸ haU j)
    exact Sigma.mk.inj_iff.mp (hp hv') |>.2 |> eq_of_heq
  have hle := Fintype.card_le_of_injective q hq
  rw [Fintype.card_fin] at hle
  exact Nat.not_succ_le_self _ hle

/-- A locally finite family has only finitely many distinct images under a continuous
map from a strongly star-compact space into a Hausdorff space. -/
theorem finite_images (h : StronglyStarCompact X) {f : X → Y} (hf : Continuous f)
    {F : ι → Set X} (hl : LocallyFinite F) : (range fun i ↦ f '' F i).Finite := by
  by_contra hi
  let R (p q : ι × X) := p.1 ≠ q.1 ∧ f p.2 ≠ f q.2
  have : Std.Symm R := ⟨fun _ _ h ↦ ⟨h.1.symm, h.2.symm⟩⟩
  have step (S : Finset (ι × X)) (_ : ∀ p ∈ S, p.2 ∈ F p.1) :
      ∃ q : ι × X, q.2 ∈ F q.1 ∧ ∀ p ∈ S, R p q := by
    let A := Prod.fst '' (S : Set (ι × X))
    let B := (fun p ↦ f p.2) '' (S : Set (ι × X))
    have hfin := ((S.finite_toSet.image Prod.fst).image fun i ↦ f '' F i).union
      (S.finite_toSet.image (fun p ↦ f p.2)).powerset
    obtain ⟨_, ⟨i, rfl⟩, hn⟩ := not_subset.mp (fun hsub ↦ hi (hfin.subset hsub))
    have hnA : i ∉ A := fun hm ↦ hn (Or.inl (mem_image_of_mem _ hm))
    have hnB : ¬ f '' F i ⊆ B := fun hm ↦ hn (Or.inr hm)
    obtain ⟨_, ⟨x, hx, rfl⟩, hfx⟩ := not_subset.mp hnB
    exact ⟨(i, x), hx, fun p hp ↦
      ⟨fun he ↦ hnA ⟨p, hp, he⟩, fun he ↦ hfx ⟨p, hp, he⟩⟩⟩
  obtain ⟨p, hp, hr⟩ := exists_seq_of_forall_finset_exists' _ R step
  have he : Injective (fun n ↦ (p n).1) := fun _ _ he ↦ by_contra fun hn ↦ (hr hn).1 he
  have hq : Injective (fun n ↦ f (p n).2) := fun _ _ he ↦ by_contra fun hn ↦ (hr hn).2 he
  exact no_infinite_matching (x := fun n ↦ (p n).2) h hf
    ((hl.comp_injective he).subset fun n ↦ singleton_subset_iff.mpr (hp n)) hq

/-- A locally finite sequence of singletons takes only finitely many distinct values. -/
theorem finite_values (h : StronglyStarCompact X) {f : X → Y} (hf : Continuous f)
    {x : ι → X} (hl : LocallyFinite fun i ↦ ({x i} : Set X)) :
    (range fun i ↦ f (x i)).Finite := by
  have hs (i : ι) : (f '' {x i}).Finite := (finite_singleton _).image _
  refine ((h.finite_images hf hl).sUnion (by rintro _ ⟨i, rfl⟩; exact hs i)).subset ?_
  rintro _ ⟨i, rfl⟩
  exact mem_sUnion.mpr ⟨_, mem_range_self i, mem_image_of_mem _ rfl⟩

end TopologyByExample.StarCover.StronglyStarCompact
