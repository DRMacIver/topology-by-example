/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WatsonBounds

/-!
# The tree construction for Anderson's bound

Give each edge of a tree a direction and a colour. A common open set
contains two siblings of each of the relevant colours, so its complement
is almost contained in two disjoint subtrees outside either colour.
At a single vertex the directions nevertheless give disjoint branches.

See B. A. Anderson, Families of mutually complementary topologies,
Proc. Amer. Math. Soc. 29 (1971), 362–368 for the cardinal bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Cardinal Set TopologicalSpace

namespace TopologyByExample.Watson
namespace Tree

variable {I : Type}

private abbrev Word (I : Type) := List (I × I × ℕ)

private def marked (i : I) (x : Word I) : Prop := ∃ a n w, x = (a, i, n) :: w

private theorem same {x : Word I} {i j : I} (hi : marked i x) (hj : marked j x) :
    i = j := by
  obtain ⟨a, n, w, rfl⟩ := hi
  obtain ⟨b, m, t, h⟩ := hj
  exact (congrArg Prod.fst (congrArg Prod.snd (List.cons.inj h).1))

private def demand (i : I) (x : Word I) : Set (Word I) :=
  {y | (∃ j n, j ≠ i ∧ y = (i, j, n) :: x) ∨
       (marked i x ∧ ¬marked i y ∧ ¬x <:+ y)}

private abbrev space (i : I) : TopologicalSpace (Word I) where
  IsOpen U := ∀ x ∈ U, (demand i x \ U).Finite
  isOpen_univ := by simp
  isOpen_inter U V h g x hx := by
    apply ((h x hx.1).union (g x hx.2)).subset
    rintro y ⟨hy, hn⟩
    by_cases hu : y ∈ U
    · exact Or.inr ⟨hy, fun hv ↦ hn ⟨hu, hv⟩⟩
    · exact Or.inl ⟨hy, hu⟩
  isOpen_sUnion S h x hx := by
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    exact (h U hu x hxu).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hu))

private def region (i : I) (x : Word I) : Set (Word I) :=
  {y | x = y ∨ ¬marked i y ∧ ((∃ b n, (i, b, n) :: x <:+ y) ∨ (marked i x ∧ ¬x <:+ y))}

private theorem open_region (i : I) (x : Word I) : @IsOpen _ (space i) (region i x) := by
  intro y hy
  suffices demand i y ⊆ region i x by rw [sdiff_eq_empty.mpr this]; exact finite_empty
  rintro z (⟨j, n, hne, rfl⟩ | ⟨hm, hn, hs⟩)
  · right
    refine ⟨fun h ↦ hne (same ⟨i, n, y, rfl⟩ h), ?_⟩
    rcases hy with rfl | ⟨_, ⟨a, m, ha⟩ | ⟨hm, hxy⟩⟩
    · exact Or.inl ⟨j, n, List.suffix_refl _⟩
    · exact Or.inl ⟨a, m, ha.trans (List.suffix_cons _ _)⟩
    · refine Or.inr ⟨hm, fun h ↦ ?_⟩
      rcases List.suffix_cons_iff.mp h with he | he
      · exact hne (same ⟨i, n, y, he⟩ hm)
      · exact hxy he
  · rcases hy with rfl | h
    · exact Or.inr ⟨hn, Or.inr ⟨hm, hs⟩⟩
    · exact (h.1 hm).elim

private theorem siblings {x z : Word I} {p q : I × I × ℕ} (hp : p :: x <:+ z)
    (hq : q :: x <:+ z) : p = q := by
  have he : p :: x = q :: x := (List.suffix_or_suffix_of_suffix hp hq).elim
    (fun h ↦ h.eq_of_length rfl) (fun h ↦ (h.eq_of_length rfl).symm)
  exact (List.cons.inj he).1

private theorem apart {i j : I} (h : i ≠ j) (x : Word I) :
    region i x ∩ region j x = {x} := by
  ext z
  constructor
  · rintro ⟨hx | ⟨_, hi⟩, hz⟩
    · exact hx.symm
    rcases hz with hx | ⟨_, hj⟩
    · exact hx.symm
    exfalso
    rcases hi with ⟨b, n, hb⟩ | ⟨hi, hs⟩ <;> rcases hj with ⟨c, m, hc⟩ | ⟨hj, ht⟩
    · exact h (congrArg Prod.fst (siblings hb hc))
    · exact ht ((List.suffix_cons _ _).trans hb)
    · exact hs ((List.suffix_cons _ _).trans hc)
    · exact h (same hi hj)
  · rintro rfl
    exact ⟨Or.inl rfl, Or.inl rfl⟩

private theorem few {i j : I} (h : i ≠ j) {U : Set (Word I)}
    (hi : @IsOpen _ (space i) U) (hj : @IsOpen _ (space j) U) {x : Word I} (hx : x ∈ U) :
    {z | z ∉ U ∧ ¬marked i z}.Finite := by
  let f (n : ℕ) := (j, i, n) :: x
  have hf : Function.Injective f := fun a b hab ↦
    congrArg (fun p ↦ p.2.2) (List.cons.inj hab).1
  have good : (f ⁻¹' U).Infinite := by
    have bad : (f ⁻¹' U)ᶜ.Finite := ((hj x hx).preimage hf.injOn).subset
      fun n hn ↦ ⟨Or.inl ⟨i, n, h, rfl⟩, hn⟩
    simpa using bad.infinite_compl
  obtain ⟨n, hn⟩ := good.nonempty
  obtain ⟨m, hm, hnm⟩ := (good.sdiff (finite_singleton n)).nonempty
  have hne : n ≠ m := fun e ↦ hnm e.symm
  apply ((hi (f n) hn).union (hi (f m) hm)).subset
  rintro z ⟨hz, hcol⟩
  by_cases hs : f n <:+ z
  · refine Or.inr ⟨Or.inr ⟨⟨j, m, x, rfl⟩, hcol, fun ht ↦ ?_⟩, hz⟩
    exact hne (congrArg (fun p ↦ p.2.2) (siblings hs ht))
  · exact Or.inl ⟨Or.inr ⟨⟨j, n, x, rfl⟩, hcol, hs⟩, hz⟩

private theorem common {i j : I} (h : i ≠ j) {U : Set (Word I)}
    (hi : @IsOpen _ (space i) U) (hj : @IsOpen _ (space j) U) (hx : U.Nonempty) :
    Uᶜ.Finite := by
  obtain ⟨x, hx⟩ := hx
  apply ((few h hi hj hx).union (few h.symm hj hi hx)).subset
  intro z hz
  by_cases hm : marked i z
  · exact Or.inr ⟨hz, fun hh ↦ h (same hm hh)⟩
  · exact Or.inl ⟨hz, hm⟩

private theorem transfer (e : I ≃ Word I) :
    Complementary (fun i ↦ (space i).coinduced e.symm) := by
  have cof (i : I) (U : Set I) (h : Uᶜ.Finite) :
      @IsOpen I ((space i).coinduced e.symm) U := by
    intro x _
    exact (h.preimage e.symm.injective.injOn).subset (fun z hz ↦ hz.2)
  refine ⟨fun i ↦ @T1Space.mk I ((space i).coinduced e.symm) fun x ↦
    @IsClosed.mk I ((space i).coinduced e.symm) {x} (cof i _ (by simp)),
    fun i j h ↦ ⟨?_, fun U ↦ ⟨?_, ?_⟩⟩⟩
  · apply eq_bot_of_singletons_open
    intro x
    have op (a : I) : @IsOpen I ((space a).coinduced e.symm) (e ⁻¹' region a (e x)) := by
      change @IsOpen _ (space a) (e.symm ⁻¹' (e ⁻¹' region a (e x)))
      simpa only [preimage_preimage, Equiv.apply_symm_apply, preimage_id'] using open_region a (e x)
    have H := (((space i).coinduced e.symm) ⊓ ((space j).coinduced e.symm)).isOpen_inter _ _
      (TopologicalSpace.le_def.mp inf_le_left _ (op i))
      (TopologicalSpace.le_def.mp inf_le_right _ (op j))
    have hs : e ⁻¹' {e x} = {x} := by ext y; simp
    rwa [← preimage_inter, apart h, hs] at H
  · rintro ⟨hi, hj⟩
    rcases U.eq_empty_or_nonempty with hu | ⟨x, hx⟩
    · exact Or.inl hu
    right
    have hf := common h (U := e.symm ⁻¹' U) hi hj ⟨e x, by simpa using hx⟩
    simpa only [← preimage_compl, preimage_preimage, Equiv.symm_apply_apply, preimage_id']
      using hf.preimage e.injective.injOn
  · rintro (rfl | hU)
    · exact ⟨@isOpen_empty _ ((space i).coinduced e.symm),
        @isOpen_empty _ ((space j).coinduced e.symm)⟩
    · exact ⟨cof i _ hU, cof j _ hU⟩

end Tree

variable {X I : Type}

/-- Anderson's lower bound. Every infinite set carries a pairwise T₁-complementary
family indexed by any set of at most the same size. -/
public theorem anderson [Infinite X] (h : #I ≤ #X) :
    ∃ t : I → TopologicalSpace X, Complementary t := by
  have he : #(Tree.Word X) = #X := by
    unfold Tree.Word
    rw [mk_list_eq_mk, mk_prod, mk_prod, mk_nat]
    simp only [lift_id, mul_eq_left (aleph0_le_mk X) (aleph0_le_mk X) aleph0_ne_zero,
      Cardinal.mul_eq_self (aleph0_le_mk X)]
  obtain ⟨e⟩ := Cardinal.eq.mp he.symm
  obtain ⟨f⟩ := h
  have hh := Tree.transfer e
  exact ⟨fun i ↦ (Tree.space (f i)).coinduced e.symm, fun i ↦ hh.1 _,
    fun i j hij ↦ hh.2 _ _ (f.injective.ne hij)⟩

/-- From the power set of the continuum onwards, the maximum equals the ground cardinal,
without any restriction on its cofinality. -/
public theorem large_spectrum [Infinite X] (h : 2 ^ 𝔠 ≤ #X) :
    (∃ t : I → TopologicalSpace X, Complementary t) ↔ #I ≤ #X := by
  refine ⟨?_, anderson⟩
  rintro ⟨t, ht⟩
  exact ht.trace_bound.trans (max_le le_rfl h)

end TopologyByExample.Watson
