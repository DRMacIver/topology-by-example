/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
import Mathlib.NumberTheory.Padics.ProperSpace
import TopologyByExample.Spaces.OmegaOne

/-!
# An extension of 2-pseudocompact paratopological groups that is not 2-pseudocompact

Let `J = ω₁ × ω₁`. The group `A` consists of the pairs `(σ, m)` of a function `σ` from `J` to the
`2`-adic integers with countable support and a function `m` from `ω₁` to the integers with finite
support. The homomorphism `φ` that takes `(σ, m)` to the function with the values
`σ (ξ, η) + m ξ` is injective, and on a countable set of coordinates `φ (σ, m)` can be prescribed
for every `m`. A basic neighbourhood of zero in `A` consists of zero and the pairs `a = (σ, m)` for
which the last nonzero value of `m` is positive and `φ a` is small at finitely many coordinates.
This makes `A` a Hausdorff paratopological group, and `A` is 2-pseudocompact: a cluster point of the
functions `φ (u n)` can be realised on countably many coordinates by an element whose support in
`ω₁` ends after the supports of all `u n`.

In `A × A` we take as basic neighbourhoods the sets of the pairs `(a, b)` of members of a basic
neighbourhood such that the support of `a` ends at `α` or later if `b` is not zero. Here `α` is a
fixed index. The kernel and the image of the second projection are `A`, but `A × A` is not
2-pseudocompact with this topology. This refutes TBE-OP-4585, the Hausdorff case of Problem 5.7 of
Tkachenko's survey of paratopological groups in *Recent Progress in General Topology III*.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology Filter
open TopologyByExample.OpenProblems.RecentProgress3Part2

namespace TopologyByExample.OpenProblems.Resolved.TwoPseudocompactExtension

/-! ### Topologies given by submonoids -/

/-- A directed family of submonoids of an abelian group. -/
private structure Base (G : Type) [AddCommGroup G] where
  /-- The indices. -/
  ι : Type
  /-- The submonoids. -/
  B : ι → AddSubmonoid G
  nonempty : Nonempty ι
  directed : ∀ i j, ∃ k, B k ≤ B i ⊓ B j

namespace Base

variable {G : Type} [AddCommGroup G] (β : Base G)

/-- The group, written multiplicatively, with the topology for which the submonoids are a base at
the identity. -/
@[nolint unusedArguments]
private def Grp (_ : Base G) : Type := Multiplicative G

private instance : CommGroup β.Grp := inferInstanceAs (CommGroup (Multiplicative G))

/-- The point of the topological group that belongs to an element of the group. -/
private def pt (g : G) : β.Grp := Multiplicative.ofAdd g

private theorem pt_surjective : Surjective β.pt := fun g ↦ ⟨Multiplicative.toAdd g, rfl⟩

private theorem pt_add (g h : G) : β.pt (g + h) = β.pt g * β.pt h := rfl

private theorem pt_neg (g : G) : β.pt (-g) = (β.pt g)⁻¹ := rfl

private instance : TopologicalSpace β.Grp where
  IsOpen U := ∀ g, β.pt g ∈ U → ∃ i, ∀ q ∈ β.B i, β.pt (g + q) ∈ U
  isOpen_univ _ _ := ⟨β.nonempty.some, fun _ _ ↦ mem_univ _⟩
  isOpen_inter U V hU hV g hg := by
    obtain ⟨i, hi⟩ := hU g hg.1
    obtain ⟨j, hj⟩ := hV g hg.2
    obtain ⟨k, hk⟩ := β.directed i j
    exact ⟨k, fun q hq ↦ ⟨hi q (hk hq).1, hj q (hk hq).2⟩⟩
  isOpen_sUnion S hS g := by
    rintro ⟨U, hU, hg⟩
    obtain ⟨i, hi⟩ := hS U hU g hg
    exact ⟨i, fun q hq ↦ ⟨U, hU, hi q hq⟩⟩

private theorem isOpen_iff {U : Set β.Grp} :
    IsOpen U ↔ ∀ g, β.pt g ∈ U → ∃ i, ∀ q ∈ β.B i, β.pt (g + q) ∈ U := Iff.rfl

/-- The basic neighbourhood of a point. -/
private def coset (g : G) (i : β.ι) : Set β.Grp := {y | ∃ q ∈ β.B i, β.pt (g + q) = y}

private theorem mem_coset (g : G) (i : β.ι) : β.pt g ∈ β.coset g i :=
  ⟨0, zero_mem _, by rw [add_zero]⟩

private theorem isOpen_coset (g : G) (i : β.ι) : IsOpen (β.coset g i) := by
  rintro _ ⟨q, hq, rfl⟩
  exact ⟨i, fun r hr ↦ ⟨q + r, add_mem hq hr, congrArg β.pt (add_assoc g q r).symm⟩⟩

private theorem isParatopologicalGroup : IsParatopologicalGroup β.Grp := by
  refine continuous_def.2 fun U hU ↦ isOpen_prod_iff.2 fun g h hgh ↦ ?_
  obtain ⟨g, rfl⟩ := β.pt_surjective g
  obtain ⟨h, rfl⟩ := β.pt_surjective h
  obtain ⟨i, hi⟩ := hU (g + h) hgh
  refine ⟨_, _, β.isOpen_coset g i, β.isOpen_coset h i, β.mem_coset g i, β.mem_coset h i, ?_⟩
  rintro ⟨_, _⟩ ⟨⟨p, hp, rfl⟩, ⟨q, hq, rfl⟩⟩
  have := hi _ (add_mem hp hq)
  rwa [add_add_add_comm] at this

private theorem t2Space (h : ∀ g ≠ 0, ∃ i, ∀ p ∈ β.B i, ∀ q ∈ β.B i, g + p ≠ q) :
    T2Space β.Grp := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨x, rfl⟩ := β.pt_surjective x
  obtain ⟨y, rfl⟩ := β.pt_surjective y
  obtain ⟨i, hi⟩ := h (x - y) fun h ↦ hxy (congrArg β.pt (sub_eq_zero.1 h))
  refine ⟨_, _, β.isOpen_coset x i, β.isOpen_coset y i, β.mem_coset x i, β.mem_coset y i, ?_⟩
  refine Set.disjoint_left.2 ?_
  rintro _ ⟨p, hp, rfl⟩ ⟨q, hq, h⟩
  have h' : y + q = x + p := h
  exact hi p hp q hq (by rw [sub_add_eq_add_sub, ← h', add_sub_cancel_left])

private theorem isTwoPseudocompact (h : ∀ U : ℕ → Set β.Grp, Antitone U →
    (∀ n, IsOpen (U n) ∧ (U n).Nonempty) → ∃ x, ∀ n i, ∃ p ∈ β.B i, β.pt (x - p) ∈ U n) :
    IsTwoPseudocompact β.Grp := by
  constructor
  · intro U hU hU'
    obtain ⟨x, hx⟩ := h U hU hU'
    refine ⟨β.pt x, mem_iInter.2 fun n ↦ (@mem_closure_iff _ (_) _ _).2 ?_⟩
    rintro _ ⟨t, ht, rfl⟩ hxt
    obtain ⟨i, hi⟩ := ht (-x) hxt
    obtain ⟨p, hp, hpU⟩ := hx n i
    refine ⟨_, ?_, hpU⟩
    have := hi p hp
    rwa [show -x + p = -(x - p) by abel] at this
  · intro V hV hV'
    obtain ⟨x, hx⟩ := h (fun n ↦ (fun g ↦ g⁻¹) ⁻¹' V n) (fun m n hmn ↦ preimage_mono (hV hmn))
      fun n ↦ by
        obtain ⟨⟨t, ht, htV⟩, y, hy⟩ := hV' n
        refine ⟨?_, y⁻¹, by rwa [mem_preimage, inv_inv]⟩
        have : (fun g ↦ g⁻¹) ⁻¹' V n = t := by
          rw [← htV]
          ext g
          simp
        exact this ▸ ht
    refine ⟨β.pt (-x), mem_iInter.2 fun n ↦ mem_closure_iff.2 fun o ho hxo ↦ ?_⟩
    obtain ⟨i, hi⟩ := ho (-x) hxo
    obtain ⟨p, hp, hpU⟩ := hx n i
    refine ⟨_, hi p hp, ?_⟩
    have h1 : β.pt (-(x - p)) ∈ V n := hpU
    rwa [show -(x - p) = -x + p by abel] at h1

private theorem exists_of_isTwoPseudocompact (h : IsTwoPseudocompact β.Grp) (U : ℕ → Set β.Grp)
    (hU : Antitone U) (hU' : ∀ n, IsOpen (U n) ∧ (U n).Nonempty) :
    ∃ x, ∀ n i, ∃ p ∈ β.B i, β.pt (x - p) ∈ U n := by
  obtain ⟨x, hx⟩ := h.1 U hU hU'
  obtain ⟨x, rfl⟩ := β.pt_surjective x
  refine ⟨x, fun n i ↦ ?_⟩
  obtain ⟨y, ⟨p, hp, hpy⟩, hy⟩ := (@mem_closure_iff _ (_) _ _).1 (mem_iInter.1 hx n)
    ((fun g ↦ g⁻¹) ⁻¹' β.coset (-x) i) ⟨_, β.isOpen_coset (-x) i, rfl⟩ (β.mem_coset (-x) i)
  refine ⟨p, hp, ?_⟩
  have : β.pt (x - p) = y := by
    have h1 : β.pt (-(-x + p)) = y := by
      rw [pt_neg, hpy]
      exact inv_inv y
    rw [← h1]
    exact congrArg β.pt (by abel)
  exact this ▸ hy

end Base

/-- A continuous homomorphic image of a 2-pseudocompact group is 2-pseudocompact. -/
private theorem isTwoPseudocompact_of_surjective {G H : Type} [Group G] [tG : TopologicalSpace G]
    [Group H] [tH : TopologicalSpace H] (f : G →* H) (hf : Continuous f) (hs : Surjective f)
    (h : IsTwoPseudocompact G) : IsTwoPseudocompact H := by
  have hf' : @Continuous _ _ (conjugateTopology tG) (conjugateTopology tH) f := by
    refine (continuous_induced_rng (t₁ := conjugateTopology tG) (t₂ := tH)).2 ?_
    have : ((fun x : H ↦ x⁻¹) ∘ f) = f ∘ fun x ↦ x⁻¹ := funext fun x ↦ (map_inv f x).symm
    rw [this]
    exact @Continuous.comp _ _ _ (_) _ _ _ _ hf continuous_induced_dom
  constructor
  · intro U hU hU'
    obtain ⟨x, hx⟩ := h.1 (fun n ↦ f ⁻¹' U n) (fun m n hmn ↦ preimage_mono (hU hmn))
      fun n ↦ ⟨(hU' n).1.preimage hf, (hU' n).2.preimage hs⟩
    exact ⟨f x, mem_iInter.2 fun n ↦ @map_mem_closure _ _ (_) (_) _ _ _ _ hf'
      (mem_iInter.1 hx n) fun _ h ↦ h⟩
  · intro U hU hU'
    obtain ⟨x, hx⟩ := h.2 (fun n ↦ f ⁻¹' U n) (fun m n hmn ↦ preimage_mono (hU hmn))
      fun n ↦ ⟨@IsOpen.preimage _ _ (_) (_) _ hf' _ (hU' n).1, (hU' n).2.preimage hs⟩
    exact ⟨f x, mem_iInter.2 fun n ↦ map_mem_closure hf (mem_iInter.1 hx n) fun _ h ↦ h⟩

/-! ### The group `A` -/

/-- The coordinates. -/
private abbrev J : Type := OmegaOne × OmegaOne

/-- The functions with countable support. -/
private def Sig : AddSubgroup (J → ℤ_[2]) where
  carrier := {f | {j | f j ≠ 0}.Countable}
  zero_mem' := by simp
  add_mem' {f g} hf hg := (Countable.union hf hg).mono fun j hj ↦ by
    by_contra h
    rw [mem_union, not_or, mem_ofPred_eq, mem_ofPred_eq, not_not, not_not] at h
    exact hj (by rw [Pi.add_apply, h.1, h.2, add_zero])
  neg_mem' {f} hf := by simpa using hf

/-- The group `A`. -/
private def A : Type := Sig × (OmegaOne →₀ ℤ)

private noncomputable instance : AddCommGroup A :=
  inferInstanceAs (AddCommGroup (Sig × (OmegaOne →₀ ℤ)))

/-- The second part of an element of `A`. -/
private noncomputable def deg : A →+ (OmegaOne →₀ ℤ) := AddMonoidHom.snd Sig (OmegaOne →₀ ℤ)

/-- The homomorphism from `A` to a power of the `2`-adic integers. -/
private noncomputable def φ : A →+ (J → ℤ_[2]) where
  toFun a j := a.1.val j + ((a.2 j.1 : ℤ) : ℤ_[2])
  map_zero' := funext fun j ↦ by
    change (0 : ℤ_[2]) + ((0 : ℤ) : ℤ_[2]) = 0
    simp
  map_add' a b := funext fun j ↦ by
    change (a.1.val j + b.1.val j) + ((a.2 j.1 + b.2 j.1 : ℤ) : ℤ_[2]) = _ + _
    push_cast
    ring

private theorem exists_eq {C : Set J} (hC : C.Countable) (z : J → ℤ_[2]) (m : OmegaOne →₀ ℤ) :
    ∃ a : A, deg a = m ∧ ∀ j ∈ C, φ a j = z j := by
  classical
  refine ⟨(⟨fun j ↦ if j ∈ C then z j - ((m j.1 : ℤ) : ℤ_[2]) else 0, ?_⟩, m), rfl,
    fun j hj ↦ ?_⟩
  · refine hC.mono fun j hj ↦ ?_
    by_contra h
    exact hj (ite_eq_right h)
  · change (if j ∈ C then z j - ((m j.1 : ℤ) : ℤ_[2]) else 0) + ((m j.1 : ℤ) : ℤ_[2]) = z j
    rw [ite_eq_left hj, sub_add_cancel]

private theorem φ_ne_zero {a : A} (ha : a ≠ 0) : ∃ j, φ a j ≠ 0 := by
  by_contra! h
  obtain ⟨⟨σ, hσ⟩, m⟩ := a
  have h1 (j : J) : σ j + ((m j.1 : ℤ) : ℤ_[2]) = 0 := h j
  have h2 : m = 0 := by
    ext ξ
    by_contra hξ
    have h3 : range (fun η : OmegaOne ↦ ((ξ, η) : J)) ⊆ {j | σ j ≠ 0} := by
      rintro _ ⟨η, rfl⟩ h4
      have := h1 (ξ, η)
      rw [h4, zero_add, Int.cast_eq_zero] at this
      exact hξ this
    exact not_countable (α := OmegaOne)
      (countable_univ_iff.1 (countable_of_injective_of_countable_image (f := fun η ↦ ((ξ, η) : J))
        (fun _ _ _ _ h ↦ (Prod.mk.inj h).2) (by rw [image_univ]; exact Countable.mono h3 hσ)))
  subst h2
  have h4 : σ = 0 := funext fun j ↦ by simpa using h1 j
  subst h4
  exact ha rfl

/-- The last nonzero value is at `α` and it is positive. -/
private def Pos (α : OmegaOne) (m : OmegaOne →₀ ℤ) : Prop := 0 < m α ∧ ∀ γ > α, m γ = 0

private theorem Pos.add {α γ : OmegaOne} {m m' : OmegaOne →₀ ℤ} (h : Pos α m) (h' : Pos γ m') :
    Pos (max α γ) (m + m') := by
  refine ⟨?_, fun δ hδ ↦ ?_⟩
  · rcases lt_trichotomy α γ with h1 | rfl | h1
    · rw [max_eq_right h1.le, Finsupp.add_apply, h.2 _ h1, zero_add]
      exact h'.1
    · rw [max_self, Finsupp.add_apply]
      exact add_pos h.1 h'.1
    · rw [max_eq_left h1.le, Finsupp.add_apply, h'.2 _ h1, add_zero]
      exact h.1
  · rw [Finsupp.add_apply, h.2 _ ((le_max_left _ _).trans_lt hδ),
      h'.2 _ ((le_max_right _ _).trans_lt hδ), add_zero]

private theorem pos_single (α : OmegaOne) : Pos α (.single α 1) :=
  ⟨by simp, fun γ hγ ↦ Finsupp.single_eq_of_ne hγ.ne'⟩

/-- Zero and the elements for which the last nonzero value of the second part is positive. -/
private noncomputable def Cone : AddSubmonoid A where
  carrier := {a | a = 0 ∨ ∃ α, Pos α (deg a)}
  zero_mem' := .inl rfl
  add_mem' := by
    rintro a b (rfl | ⟨α, ha⟩) (rfl | ⟨γ, hb⟩)
    · exact .inl (add_zero 0)
    · exact .inr ⟨γ, by rwa [zero_add]⟩
    · exact .inr ⟨α, by rwa [add_zero]⟩
    · exact .inr ⟨_, by rw [map_add]; exact ha.add hb⟩

private theorem exists_pos_add {α : OmegaOne} {a b : A} (ha : Pos α (deg a)) (hb : b ∈ Cone) :
    ∃ γ ≥ α, Pos γ (deg (a + b)) := by
  rcases hb with rfl | ⟨γ, hb⟩
  · exact ⟨α, le_rfl, by rwa [add_zero]⟩
  · exact ⟨_, le_max_left _ _, by rw [map_add]; exact ha.add hb⟩

/-- The indices of the basic neighbourhoods. -/
private abbrev Idx : Type := Finset J × {ε : ℝ // 0 < ε}

/-- The elements with small values at finitely many coordinates. -/
private noncomputable def Small (i : Idx) : AddSubmonoid A where
  carrier := {a | ∀ j ∈ i.1, ‖φ a j‖ < i.2}
  zero_mem' j _ := by simpa using i.2.property
  add_mem' {a b} ha hb j hj := by
    rw [map_add, Pi.add_apply]
    exact (PadicInt.nonarchimedean _ _).trans_lt (max_lt (ha j hj) (hb j hj))

private theorem exists_small_le (i j : Idx) : ∃ k, Small k ≤ Small i ⊓ Small j := by
  classical
  refine ⟨(i.1 ∪ j.1, ⟨min i.2 j.2, lt_min i.2.property j.2.property⟩), fun a ha ↦ ⟨fun l hl ↦
    ?_, fun l hl ↦ ?_⟩⟩
  · exact (ha l (Finset.mem_union_left _ hl)).trans_le (min_le_left _ _)
  · exact (ha l (Finset.mem_union_right _ hl)).trans_le (min_le_right _ _)

/-- The base of `A`. -/
private noncomputable def α₁ : Base A where
  ι := Idx
  B i := Small i ⊓ Cone
  nonempty := ⟨(∅, ⟨1, one_pos⟩)⟩
  directed i j := by
    obtain ⟨k, hk⟩ := exists_small_le i j
    exact ⟨k, fun a ha ↦ ⟨⟨(hk ha.1).1, ha.2⟩, (hk ha.1).2, ha.2⟩⟩

private theorem exists_separating {a : A} (ha : a ≠ 0) :
    ∃ i, ∀ p ∈ Small i, ∀ q ∈ Small i, a + p ≠ q := by
  obtain ⟨j, hj⟩ := φ_ne_zero ha
  refine ⟨({j}, ⟨_, norm_pos_iff.2 hj⟩), fun p hp q hq h ↦ ?_⟩
  have h1 : a = q + -p := by rw [← h, add_neg_cancel_right]
  have h2 : ‖φ a j‖ < ‖φ a j‖ := by
    conv_lhs => rw [h1, map_add, map_neg, Pi.add_apply, Pi.neg_apply]
    refine (PadicInt.nonarchimedean _ _).trans_lt (max_lt (hq j (Finset.mem_singleton_self j)) ?_)
    rw [norm_neg]
    exact hp j (Finset.mem_singleton_self j)
  exact lt_irrefl _ h2

private instance : T2Space α₁.Grp := α₁.t2Space fun a ha ↦ by
  obtain ⟨i, hi⟩ := exists_separating ha
  exact ⟨i, fun p hp q hq ↦ hi p hp.1 q hq.1⟩

private theorem exists_gt_support {C : Set A} (hC : C.Countable) :
    ∃ γ, ∀ a ∈ C, ∀ δ ≥ γ, deg a δ = 0 := by
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable
    (hC.biUnion fun a _ ↦ (deg a).support.countable_toSet)
  obtain ⟨γ', hγ'⟩ := exists_gt γ
  refine ⟨γ', fun a ha δ hδ ↦ ?_⟩
  by_contra h
  exact (hγ (mem_iUnion₂.2 ⟨a, ha, Finsupp.mem_support_iff.2 h⟩)).not_gt (hγ'.trans_le hδ)

private theorem isTwoPseudocompact_α₁ : IsTwoPseudocompact α₁.Grp := by
  classical
  refine α₁.isTwoPseudocompact fun U hU hU' ↦ ?_
  have h1 (n : ℕ) : ∃ u, α₁.pt u ∈ U n := by
    obtain ⟨u, hu⟩ := (hU' n).2
    obtain ⟨u, rfl⟩ := α₁.pt_surjective u
    exact ⟨u, hu⟩
  choose u hu using h1
  choose i hi using fun n ↦ (hU' n).1 (u n) (hu n)
  let C : Set J := ⋃ n, ((i n).1 : Set J)
  have hC : C.Countable := countable_iUnion fun n ↦ (i n).1.countable_toSet
  obtain ⟨γ, hγ⟩ := exists_gt_support (countable_range u)
  obtain ⟨γ', hγ'⟩ := exists_gt γ
  obtain ⟨z, -, hz⟩ := isCompact_univ (X := J → ℤ_[2]).exists_mapClusterPt
    (f := atTop) (u := fun n ↦ φ (u n)) (by simp)
  obtain ⟨x, hxd, hx⟩ := exists_eq hC z (.single γ' 1)
  refine ⟨x, fun n k ↦ ?_⟩
  have hO : {y : J → ℤ_[2] | ∀ j ∈ k.1, ‖z j - y j‖ < k.2} ∈ 𝓝 z := by
    have : IsOpen {y : J → ℤ_[2] | ∀ j ∈ k.1, ‖z j - y j‖ < k.2} := by
      have h2 : {y : J → ℤ_[2] | ∀ j ∈ k.1, ‖z j - y j‖ < k.2} =
          ⋂ j ∈ k.1, {y | ‖z j - y j‖ < k.2} := by
        ext y
        simp
      rw [h2]
      exact isOpen_biInter_finset fun j _ ↦
        isOpen_lt (continuous_const.sub (continuous_apply j)).norm continuous_const
    exact this.mem_nhds fun j _ ↦ by simpa using k.2.property
  obtain ⟨m, hm, hnm⟩ := ((hz.frequently hO).and_eventually (eventually_ge_atTop n)).exists
  obtain ⟨o, hod, ho⟩ := exists_eq (hC.union k.1.countable_toSet)
    (fun j ↦ if j ∈ C then 0 else φ x j - φ (u m) j) (.single γ 1)
  have h2 : o ∈ α₁.B (i m) := by
    refine ⟨fun j hj ↦ ?_, .inr ⟨γ, hod ▸ pos_single γ⟩⟩
    have hjC : j ∈ C := mem_iUnion.2 ⟨m, hj⟩
    rw [ho j (.inl hjC), ite_eq_left hjC, norm_zero]
    exact (i m).2.property
  refine ⟨x - u m - o, ⟨fun j hj ↦ ?_, .inr ⟨γ', ?_, fun δ hδ ↦ ?_⟩⟩, ?_⟩
  · rw [map_sub, map_sub, Pi.sub_apply, Pi.sub_apply, ho j (.inr hj)]
    split_ifs with hjC
    · rw [sub_zero, hx j hjC]
      exact hm j hj
    · rw [sub_self, norm_zero]
      exact k.2.property
  · rw [map_sub, map_sub, hxd, hod, Finsupp.sub_apply, Finsupp.sub_apply,
      hγ _ (mem_range_self m) _ hγ'.le, Finsupp.single_eq_same, Finsupp.single_eq_of_ne hγ'.ne']
    norm_num
  · rw [map_sub, map_sub, hxd, hod, Finsupp.sub_apply, Finsupp.sub_apply,
      hγ _ (mem_range_self m) _ (hγ'.trans hδ).le, Finsupp.single_eq_of_ne hδ.ne',
      Finsupp.single_eq_of_ne (hγ'.trans hδ).ne', sub_zero, sub_zero]
  · refine hU hnm ?_
    have := hi m o h2
    rwa [show u m + o = x - (x - u m - o) by abel] at this

/-! ### The extension -/

/-- The basic neighbourhoods of zero in `A × A`. -/
private noncomputable def PairB (i : Idx × OmegaOne) : AddSubmonoid (A × A) where
  carrier := {g | g.1 ∈ α₁.B i.1 ∧ g.2 ∈ α₁.B i.1 ∧ (g.2 ≠ 0 → ∃ γ ≥ i.2, Pos γ (deg g.1))}
  zero_mem' := ⟨zero_mem _, zero_mem _, fun h ↦ absurd rfl h⟩
  add_mem' {g h} hg hh := by
    refine ⟨add_mem hg.1 hh.1, add_mem hg.2.1 hh.2.1, fun h1 ↦ ?_⟩
    by_cases hg0 : g.2 = 0
    · have hh0 : h.2 ≠ 0 := fun h2 ↦ h1 (by rw [Prod.snd_add, hg0, h2, add_zero])
      obtain ⟨γ, hγ, h3⟩ := hh.2.2 hh0
      obtain ⟨δ, hδ, h4⟩ := exists_pos_add h3 hg.1.2
      exact ⟨δ, hγ.trans hδ, by rwa [Prod.fst_add, add_comm]⟩
    · obtain ⟨γ, hγ, h3⟩ := hg.2.2 hg0
      obtain ⟨δ, hδ, h4⟩ := exists_pos_add h3 hh.1.2
      exact ⟨δ, hγ.trans hδ, h4⟩

/-- The base of `A × A`. -/
private noncomputable def α₂ : Base (A × A) where
  ι := Idx × OmegaOne
  B := PairB
  nonempty := ⟨((∅, ⟨1, one_pos⟩), Classical.arbitrary _)⟩
  directed i j := by
    obtain ⟨k, hk⟩ := α₁.directed i.1 j.1
    refine ⟨(k, max i.2 j.2), fun g hg ↦ ⟨⟨(hk hg.1).1, (hk hg.2.1).1, fun h ↦ ?_⟩,
      (hk hg.1).2, (hk hg.2.1).2, fun h ↦ ?_⟩⟩
    · obtain ⟨γ, hγ, h1⟩ := hg.2.2 h
      exact ⟨γ, (le_max_left _ _).trans hγ, h1⟩
    · obtain ⟨γ, hγ, h1⟩ := hg.2.2 h
      exact ⟨γ, (le_max_right _ _).trans hγ, h1⟩

private instance : T2Space α₂.Grp := α₂.t2Space fun g hg ↦ by
  by_cases h1 : g.1 = 0
  · have h2 : g.2 ≠ 0 := fun h2 ↦ hg (Prod.ext h1 h2)
    obtain ⟨i, hi⟩ := exists_separating h2
    exact ⟨(i, Classical.arbitrary _), fun p hp q hq h ↦
      hi _ hp.2.1.1 _ hq.2.1.1 (congrArg Prod.snd h)⟩
  · obtain ⟨i, hi⟩ := exists_separating h1
    exact ⟨(i, Classical.arbitrary _), fun p hp q hq h ↦
      hi _ hp.1.1 _ hq.1.1 (congrArg Prod.fst h)⟩

/-- The second projection. -/
private noncomputable def π : α₂.Grp →* α₁.Grp := AddMonoidHom.toMultiplicative
    (AddMonoidHom.snd A A)

private theorem π_pt (g : A × A) : π (α₂.pt g) = α₁.pt g.2 := rfl

private theorem continuous_π : Continuous π := by
  refine continuous_def.2 fun U hU g hg ↦ ?_
  obtain ⟨i, hi⟩ := hU g.2 hg
  exact ⟨(i, Classical.arbitrary _), fun q hq ↦ hi _ hq.2.1⟩

private theorem isOpenMap_π : IsOpenMap π := by
  classical
  rintro U hU b ⟨g, hg, hgb⟩
  obtain ⟨g, rfl⟩ := α₂.pt_surjective g
  obtain ⟨⟨i, γ⟩, hi⟩ := hU g hg
  have hb : g.2 = b := hgb
  refine ⟨i, fun q hq ↦ ?_⟩
  suffices h : ∃ p, (p, q) ∈ PairB (i, γ) by
    obtain ⟨p, hp⟩ := h
    exact ⟨_, hi _ hp, by rw [π_pt, Prod.snd_add, hb]⟩
  obtain ⟨p, hpd, hp⟩ := exists_eq i.1.countable_toSet 0 (.single γ 1)
  refine ⟨p, ⟨fun j hj ↦ ?_, .inr ⟨γ, hpd ▸ pos_single γ⟩⟩, hq,
    fun _ ↦ ⟨γ, le_rfl, hpd ▸ pos_single γ⟩⟩
  rw [hp j hj, Pi.zero_apply, norm_zero]
  exact i.2.property

private theorem surjective_π : Surjective π := fun b ↦ ⟨α₂.pt (0, b), rfl⟩

/-- The first inclusion. -/
private noncomputable def incl : α₁.Grp →* π.ker :=
  MonoidHom.codRestrict (AddMonoidHom.toMultiplicative (AddMonoidHom.inl A A) : α₁.Grp →* α₂.Grp)
    π.ker fun _ ↦ rfl

private theorem isTwoPseudocompact_ker : IsTwoPseudocompact π.ker := by
  refine isTwoPseudocompact_of_surjective incl ?_ ?_ isTwoPseudocompact_α₁
  · refine continuous_induced_rng.2 (continuous_def.2 fun U hU ↦ α₁.isOpen_iff.2 fun a ha ↦ ?_)
    obtain ⟨i, hi⟩ := hU (a, 0) ha
    refine ⟨i.1, fun q hq ↦ ?_⟩
    have := hi (q, 0) ⟨hq, zero_mem _, fun h ↦ absurd rfl h⟩
    rwa [Prod.mk_add_mk, add_zero] at this
  · rintro ⟨g, hg⟩
    obtain ⟨⟨a, b⟩, rfl⟩ := α₂.pt_surjective g
    have hb : b = 0 := hg
    subst hb
    exact ⟨α₁.pt a, rfl⟩

private theorem not_isTwoPseudocompact : ¬ IsTwoPseudocompact α₂.Grp := by
  intro h
  let γ₀ : OmegaOne := Classical.arbitrary _
  let j : J := (γ₀, γ₀)
  have h2 (n : ℕ) : ‖(2 : ℤ_[2]) ^ n‖ = (2 : ℝ)⁻¹ ^ n := by
    rw [norm_pow]
    exact congrArg (· ^ n) (PadicInt.norm_p (p := 2))
  have hpos (n : ℕ) : 0 < ‖(2 : ℤ_[2]) ^ n‖ := by rw [h2]; positivity
  choose b hbd hb using fun n : ℕ ↦
    exists_eq (countable_singleton j) (fun _ ↦ (2 : ℤ_[2]) ^ n) 0
  let i (n : ℕ) : α₂.ι := (({j}, ⟨_, hpos n⟩), γ₀)
  obtain ⟨x, hx⟩ := α₂.exists_of_isTwoPseudocompact h
    (fun n ↦ ⋃ m ≥ n, α₂.coset (0, b m) (i m))
    (fun m n hmn ↦ iUnion_mono fun k ↦ iUnion_mono' fun hk ↦ ⟨hmn.trans hk, subset_rfl⟩) fun n ↦
      ⟨isOpen_iUnion fun m ↦ isOpen_iUnion fun _ ↦ α₂.isOpen_coset _ _,
        _, mem_iUnion₂.2 ⟨n, le_rfl, α₂.mem_coset _ _⟩⟩
  obtain ⟨γ, hγ⟩ := exists_gt_support (countable_singleton x.1)
  have key (n : ℕ) : ∃ m ≥ n, ‖φ (x.2 - b m) j‖ < ‖(2 : ℤ_[2]) ^ m‖ := by
    obtain ⟨p, hp, hpx⟩ := hx n ((∅, ⟨1, one_pos⟩), γ)
    obtain ⟨m, hm, o, ho, hox⟩ := mem_iUnion₂.1 hpx
    have hox' : (0, b m) + o = x - p := hox
    have h3 : x = (0, b m) + o + p := by rw [hox', sub_add_cancel]
    have hp0 : p.2 = 0 := by
      by_contra hp0
      obtain ⟨δ, hδ, h4⟩ := hp.2.2 hp0
      obtain ⟨δ', hδ', h5⟩ := exists_pos_add h4 ho.1.2
      have h6 : p.1 + o.1 = x.1 := by rw [h3]; simp [add_comm]
      rw [h6] at h5
      exact h5.1.ne' (hγ x.1 rfl δ' (hδ.trans hδ'))
    have h7 : x.2 - b m = o.2 := by rw [h3]; simp [hp0]
    refine ⟨m, hm, ?_⟩
    rw [h7]
    exact ho.2.1.1 j (Finset.mem_singleton_self j)
  obtain ⟨m, -, hm⟩ := key 0
  obtain ⟨n, hn, hn'⟩ := key (m + 1)
  have h3 : ‖(2 : ℤ_[2]) ^ n‖ < ‖(2 : ℤ_[2]) ^ m‖ := by
    rw [h2, h2]
    exact pow_lt_pow_right_of_lt_one₀ (by norm_num) (by norm_num) hn
  have h4 : φ (x.2 - b n) j + (-φ (x.2 - b m) j + (2 : ℤ_[2]) ^ n) = (2 : ℤ_[2]) ^ m := by
    rw [map_sub, map_sub, Pi.sub_apply, Pi.sub_apply, hb n j rfl, hb m j rfl]
    ring
  have h5 : ‖(2 : ℤ_[2]) ^ m‖ < ‖(2 : ℤ_[2]) ^ m‖ := by
    conv_lhs => rw [← h4]
    refine (PadicInt.nonarchimedean _ _).trans_lt (max_lt (hn'.trans h3) ?_)
    refine (PadicInt.nonarchimedean _ _).trans_lt (max_lt ?_ h3)
    rwa [norm_neg]
  exact lt_irrefl _ h5

/-- TBE-OP-4585 is false: 2-pseudocompactness is not a three-space property in the class of
Hausdorff paratopological groups. -/
public theorem op4585 : ¬ TkachenkoTwoPseudocompactThreeSpaceHausdorffParatop := fun h ↦
  not_isTwoPseudocompact <| h α₂.Grp α₁.Grp π.ker π α₂.isParatopologicalGroup inferInstance
    α₁.isParatopologicalGroup continuous_π isOpenMap_π surjective_π (fun _ ↦ Iff.rfl)
    (isClosed_singleton.preimage continuous_π) isTwoPseudocompact_ker isTwoPseudocompact_α₁

end TopologyByExample.OpenProblems.Resolved.TwoPseudocompactExtension
