/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ContactDimension

/-!
# Contacts of decreasing sequences of closed sets

If every neighbourhood of each set of a decreasing closed sequence
pulls back densely on a second-countable domain, three disjoint closed
sets can be selected with the same property. This contradicts dimension
at most one. Thus, for a light map, the intersection of the contact
sets contains no nondegenerate continuum when the original intersection
is empty.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.MonotoneLight

variable {X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z]
  {B : ℕ → Set X} (hm : Antitone B) (he : ∀ x, ∃ n, x ∉ B n)

omit [TopologicalSpace X] in
/-- Choose at successively deeper levels so that the choices are all distinct. -/
private theorem select {S : ℕ → Set X} (hs : ∀ i n, (S i ∩ B n).Nonempty)
    (hm : Antitone B) (he : ∀ x, ∃ n, x ∉ B n) :
    ∃ u : ℕ → X, Injective u ∧ ∀ n, u n ∈ S n ∩ B n := by
  choose v hv using hs
  choose k hk using he
  let L : ℕ → ℕ := Nat.rec 0 (fun i n ↦ max (n + 1) (k (v i n)))
  have hl : StrictMono L := strictMono_nat_of_lt_succ fun i ↦
    lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_left _ _)
  let u (i) := v i (L i)
  have hu (i) : u i ∈ B (L i) := (hv _ _).2
  have hne (i j : ℕ) (h : i < j) : u i ≠ u j := by
    intro h'
    have hx := h'.symm ▸ hu j
    exact hk (u i) (hm ((le_max_right _ _).trans (hl.monotone h)) hx)
  exact ⟨u, fun i j h ↦ le_antisymm (not_lt.mp fun hji ↦ hne _ _ hji h.symm)
    (not_lt.mp fun hij ↦ hne _ _ hij h), fun i ↦ ⟨(hv _ _).1, hm (hl.id_le _) (hu _)⟩⟩

include hm he in
private theorem closed_choice [T1Space X] (hc : ∀ n, IsClosed (B n)) {u : ℕ → X}
    (hu : ∀ n, u n ∈ B n) (S : Set ℕ) : IsClosed (u '' S) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨n, hn⟩ := he x
  let F := u '' (S ∩ Iio n)
  have hf : IsClosed F :=
    ((finite_Iio n).subset (inter_subset_right (s := S))).image u |>.isClosed
  have hxf : x ∉ F := fun h ↦ hx (image_mono inter_subset_left h)
  refine Filter.mem_of_superset (((hc n).union hf).isOpen_compl.mem_nhds
    (show x ∉ B n ∪ F from fun h ↦ h.elim hn hxf)) (compl_subset_compl.mpr ?_)
  rintro _ ⟨i, hi, rfl⟩
  rcases lt_or_ge i n with h | h
  · exact Or.inr ⟨i, ⟨hi, h⟩, rfl⟩
  · exact Or.inl (hm h (hu i))

include hm he in
private theorem three_choices [SecondCountableTopology Z] [Nonempty Z] [T1Space X]
    (g : C(Z, X)) (hc : ∀ n, IsClosed (B n))
    (hd : ∀ n U, IsOpen U → B n ⊆ U → Dense (g ⁻¹' U)) :
    ∃ E : Fin 3 → Set X, (∀ i, IsClosed (E i)) ∧ Pairwise (Disjoint on E) ∧
      ∀ i U, IsOpen U → E i ⊆ U → Dense (g ⁻¹' U) := by
  obtain ⟨z⟩ := ‹Nonempty Z›
  obtain ⟨W, hw, -, -⟩ := (isBasis_countableBasis Z).exists_subset_of_mem_open
    (mem_univ z) isOpen_univ
  have : Nonempty (countableBasis Z) := ⟨⟨W, hw⟩⟩
  obtain ⟨e, hs⟩ := exists_surjective_nat (Fin 3 × countableBasis Z)
  let S (i : ℕ) := closure (g '' (e i).2.val)
  have hS (i n) : (S i ∩ B n).Nonempty := by
    by_contra h
    have hs : B n ⊆ (S i)ᶜ := fun x hx hy ↦ h ⟨x, hy, hx⟩
    obtain ⟨x, hx, hn⟩ := dense_iff_inter_open.mp (hd n _ isClosed_closure.isOpen_compl hs)
      _ (isOpen_of_mem_countableBasis (e i).2.property)
      (nonempty_of_mem_countableBasis (e i).2.property)
    exact hn (subset_closure (mem_image_of_mem _ hx))
  obtain ⟨u, hi, hu⟩ := select hS hm he
  let E (i : Fin 3) := u '' {n | (e n).1 = i}
  refine ⟨E, fun _ ↦ closed_choice hm he hc (fun n ↦ (hu n).2) _, ?_, ?_⟩
  · intro i j hij
    refine disjoint_image_of_injective hi (disjoint_left.mpr ?_)
    exact fun n hn hn' ↦ hij ((show (e n).1 = i from hn).symm.trans hn')
  · intro i U ho hU
    refine dense_iff_inter_open.mpr fun V hv hvn ↦ ?_
    obtain ⟨x, hx⟩ := hvn
    obtain ⟨D, hd, -, hDV⟩ := (isBasis_countableBasis Z).exists_subset_of_mem_open hx hv
    obtain ⟨n, hn⟩ := hs (i, ⟨D, hd⟩)
    have hmem : u n ∈ U := hU ⟨n, by simp [hn], rfl⟩
    have hcl : u n ∈ closure (g '' D) := by simpa [S, hn] using (hu n).1
    obtain ⟨_, h, y, hy, rfl⟩ := mem_closure_iff.mp hcl _ ho hmem
    exact ⟨y, hDV hy, h⟩

variable [T1Space X] [DimAtMostOneSpace X]

include hm he in
/-- For decreasing closed sets with empty intersection, some neighbourhood
of some term fails to have dense inverse image on a given nonempty
second-countable space. -/
theorem exists_not_dense [SecondCountableTopology Z] [Nonempty Z]
    (g : C(Z, X)) (hc : ∀ n, IsClosed (B n)) :
    ∃ n U, IsOpen U ∧ B n ⊆ U ∧ ¬ Dense (g ⁻¹' U) := by
  by_contra! h
  obtain ⟨E, hE, hp, hd⟩ := three_choices hm he g hc h
  have h01 := disjoint_left.mp (hp (by decide : (0 : Fin 3) ≠ 1))
  have h02 := disjoint_left.mp (hp (by decide : (0 : Fin 3) ≠ 2))
  have h12 := disjoint_left.mp (hp (by decide : (1 : Fin 3) ≠ 2))
  have hcov (x : X) : x ∈ (E 1 ∪ E 2)ᶜ ∨ x ∈ (E 0 ∪ E 2)ᶜ ∨ x ∈ (E 0 ∪ E 1)ᶜ := by
    by_cases h0 : x ∈ E 0
    · exact .inl fun h ↦ h.elim (h01 h0) (h02 h0)
    by_cases h1 : x ∈ E 1
    · exact .inr (.inl fun h ↦ h.elim h0 (h12 h1))
    exact .inr (.inr fun h ↦ h.elim h0 h1)
  obtain ⟨U, V, W, hu, hv, hw, hU, hV, hW, hcov, hdis⟩ :=
    shrink_three ((hE 1).union (hE 2)).isOpen_compl ((hE 0).union (hE 2)).isOpen_compl
      ((hE 0).union (hE 1)).isOpen_compl hcov
  have du := hd 0 U hu fun x hx ↦ (hcov x).resolve_right fun h ↦ h.elim
    (fun h ↦ hV h (.inl hx)) (fun h ↦ hW h (.inl hx))
  have dv := hd 1 V hv fun x hx ↦ ((hcov x).resolve_left
    (fun h ↦ hU h (.inl hx))).resolve_right fun h ↦ hW h (.inr hx)
  have dw := hd 2 W hw fun x hx ↦ ((hcov x).resolve_left
    (fun h ↦ hU h (.inr hx))).resolve_left fun h ↦ hV h (.inr hx)
  obtain ⟨z, ⟨ha, hb⟩, hc⟩ := ((du.inter_of_isOpen_right dv
    (hv.preimage g.continuous)).inter_of_isOpen_right dw (hw.preimage g.continuous)).nonempty
  exact hdis _ ha hb hc

include hm he in
/-- For a light map from a compact second-countable Hausdorff space, the
limiting contact set of an escaping decreasing closed sequence is totally
disconnected. -/
theorem totallyDisconnected_iInter_contact [CompactSpace Z] [SecondCountableTopology Z]
    [T2Space Z] {f : C(Z, X)} (hf : ∀ x, IsTotallyDisconnected (f ⁻¹' {x}))
    (hc : ∀ n, IsClosed (B n)) : IsTotallyDisconnected (⋂ n, contact f (B n)) := by
  refine totallyDisconnected_of_no_continuum (isClosed_iInter fun _ ↦ isClosed_contact _ _) ?_
  intro C hC hk hp hn
  obtain ⟨n, U, ho, hs, hd⟩ := exists_not_dense hm he
    (f.comp (ContinuousMap.subtypeVal C)) hc
  exact hd (dense_on_contact hf (hc n) (hC.trans (iInter_subset _ n)) ho hs)

end TopologyByExample.MonotoneLight
