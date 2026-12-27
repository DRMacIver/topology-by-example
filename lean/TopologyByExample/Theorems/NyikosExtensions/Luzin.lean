/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.NyikosExtensions.Bounding

/-!
# A small separable nonnormal space from a Luzin family

A Luzin almost disjoint family on ℕ is indexed by ω₁ so that, at each
ordinal, all but finitely many earlier members meet the present member
above any prescribed bound. Two uncountable disjoint subfamilies cannot
be separated modulo finite sets. The associated Mrówka space is therefore
nonnormal and has cardinality at most ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Nyikos

namespace Luzin

open MrowkaBounding

/-- Add an infinite set to a countably infinite almost disjoint family,
choosing one point above n from the nth member and avoiding earlier members. -/
private theorem diagonal {ι : Type} [Countable ι] [Infinite ι] (U : ι → Set ℕ)
    (hi : ∀ i, (U i).Infinite) (hd : Pairwise fun i j ↦ (U i ∩ U j).Finite) :
    ∃ L : Set ℕ, L.Infinite ∧ (∀ i, (L ∩ U i).Finite) ∧
      ∀ k, {i | L ∩ U i ⊆ Iic k}.Finite := by
  have hc : #ℕ = #ι := mk_nat.trans (le_antisymm (aleph0_le_mk ι) mk_le_aleph0)
  obtain ⟨e⟩ := Cardinal.eq.mp hc
  have he (n : ℕ) : ∃ x ∈ U (e n), n < x ∧ ∀ j < n, x ∉ U (e j) := by
    have hf : (Iic n ∪ ⋃ j < n, U (e n) ∩ U (e j)).Finite :=
      (finite_Iic _).union ((finite_Iio n).biUnion fun j hj ↦
        hd (e.injective.ne (show j < n from hj).ne'))
    obtain ⟨x, hx, h⟩ := (hi (e n)).exists_notMem_finite hf
    exact ⟨x, hx, lt_of_not_ge (fun hn ↦ h (Or.inl hn)), fun j hj hy ↦
      h (Or.inr (mem_iUnion₂.mpr ⟨j, hj, hx, hy⟩))⟩
  choose a ha hgt havoid using he
  refine ⟨range a, ?_, ?_, ?_⟩
  · intro hf
    obtain ⟨n, hn⟩ := hf.bddAbove
    exact (hgt n).not_ge (hn (mem_range_self _))
  · intro i
    obtain ⟨j, rfl⟩ := e.surjective i
    refine ((finite_Iic j).image a).subset ?_
    rintro _ ⟨⟨n, rfl⟩, hx⟩
    exact ⟨n, le_of_not_gt fun h ↦ havoid n j h hx, rfl⟩
  · intro k
    refine ((finite_Iic k).image e).subset fun i hi ↦ ?_
    obtain ⟨j, rfl⟩ := e.surjective i
    exact ⟨j, (hgt j).le.trans (hi ⟨mem_range_self j, ha j⟩), rfl⟩

/-- The required properties at one stage. The columns keep the list of
previous sets infinite even at finite stages. -/
private structure Step {a : OmegaOne} (u : Iio a → Set ℕ) (L : Set ℕ) : Prop where
  infinite : L.Infinite
  columns : ∀ i, (L ∩ col i).Finite
  almost : ∀ b, (L ∩ u b).Finite
  crossing : ∀ k, {b | L ∩ u b ⊆ Iic k}.Finite

private def History {a : OmegaOne} (u : Iio a → Set ℕ) : Prop :=
  ∀ b : Iio a, Step (a := b.val) (fun c ↦ u ⟨c.val,
    lt_trans (show c.val < b.val from c.property) (show b.val < a from b.property)⟩) (u b)

private theorem next_stage (a : OmegaOne) (u : Iio a → Set ℕ) (h : History u) :
    ∃ L, Step u L := by
  let U : ℕ ⊕ Iio a → Set ℕ := Sum.elim col u
  have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  have hinf : ∀ i, (U i).Infinite := by
    rintro (n | b)
    · exact infinite_col n
    exact (h b).infinite
  have had : Pairwise fun i j ↦ (U i ∩ U j).Finite := by
    rintro (n | b) (m | c) hne
    · exact finite_inter_col_col fun he ↦ hne (congrArg Sum.inl he)
    · rw [inter_comm]
      exact (h c).columns n
    · exact (h b).columns m
    · rcases (show b ≠ c from fun he ↦ hne (congrArg Sum.inr he)).lt_or_gt with hbc | hcb
      · rw [inter_comm]
        exact (h c).almost ⟨b, hbc⟩
      exact (h b).almost ⟨c, hcb⟩
  obtain ⟨L, hinf, had, hc⟩ := diagonal U hinf had
  exact ⟨L, hinf, fun n ↦ had (.inl n), fun b ↦ had (.inr b),
    fun k ↦ (hc k).preimage Sum.inr_injective.injOn⟩

/-- A Luzin family, with auxiliary columns, of length ω₁. -/
private theorem exists_luzin :
    ∃ L : OmegaOne → Set ℕ, ∀ a, Step (a := a) (fun b ↦ L b) (L a) := by
  have he (a : OmegaOne) (u : Iio a → Set ℕ) : ∃ A, History u → Step u A := by
    by_cases h : History u
    · obtain ⟨A, hA⟩ := next_stage a u h
      exact ⟨A, fun _ ↦ hA⟩
    exact ⟨∅, fun hu ↦ (h hu).elim⟩
  choose F hF using he
  let G (a : OmegaOne) (r : ∀ b, b < a → Set ℕ) := F a (fun b ↦ r b b.property)
  let L : OmegaOne → Set ℕ := wellFounded_lt.fix G
  have hstep (a : OmegaOne) : L a = F a (fun b ↦ L b) :=
    WellFounded.fix_eq wellFounded_lt G a
  refine ⟨L, fun a ↦ wellFounded_lt.induction
    (C := fun b ↦ Step (a := b) (fun c ↦ L c) (L b)) a ?_⟩
  intro b ih
  rw [hstep b]
  exact hF b _ fun c ↦ ih c c.property

private theorem ad {L : OmegaOne → Set ℕ}
    (h : ∀ a, Step (a := a) (fun b ↦ L b) (L a)) :
    Pairwise fun i j ↦ (L i ∩ L j).Finite := by
  intro i j hne
  rcases hne.lt_or_gt with h' | h'
  · rw [inter_comm]
    exact (h j).almost ⟨i, h'⟩
  exact (h i).almost ⟨j, h'⟩

private theorem no_separation {L : OmegaOne → Set ℕ}
    (h : ∀ a, Step (a := a) (fun b ↦ L b) (L a))
    (l r : OmegaOne → OmegaOne) (hl : Function.Injective l) (hr : Function.Injective r)
    {C D : Set ℕ} (hcd : Disjoint C D)
    (hc : ∀ a, (L (l a) \ C).Finite) (hd : ∀ a, (L (r a) \ D).Finite) : False := by
  choose k hk using fun a ↦ (hc a).bddAbove
  have he : ∃ n, {a | k a = n}.Infinite := by
    by_contra! hfin
    exact (not_countable_univ (α := OmegaOne)) ((countable_iUnion
      (fun n ↦ (hfin n).countable)).mono fun a _ ↦ mem_iUnion.mpr ⟨_, rfl⟩)
  obtain ⟨n, hn⟩ := he
  obtain ⟨T, ht, hct, hit⟩ := hn.exists_subset_countable_infinite
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (hct.image l)
  have h' : ∃ b, a < r b := by
    by_contra! hle
    exact (not_countable_univ (α := OmegaOne)) (((OmegaOne.countable_Iic a).preimage hr).mono
      fun b _ ↦ hle b)
  obtain ⟨b, hb⟩ := h'
  obtain ⟨m, hm⟩ := (hd b).bddAbove
  refine (hit.image hl.injOn) (((h (r b)).crossing (max n m)).image Subtype.val |>.subset ?_)
  rintro _ ⟨i, hi, rfl⟩
  refine ⟨⟨l i, (ha (mem_image_of_mem _ hi)).trans_lt hb⟩, ?_, rfl⟩
  intro x hx
  by_cases hc : x ∈ C
  · exact (hm ⟨hx.1, disjoint_left.mp hcd hc⟩).trans (le_max_right _ _)
  exact (hk i ⟨hx.2, hc⟩).trans ((show k i = n from ht hi).le.trans (le_max_left _ _))

open PsiSpace

private theorem not_normal {L : OmegaOne → Set ℕ}
    (h : ∀ a, Step (a := a) (fun b ↦ L b) (L a)) :
    ¬ NormalSpace (PsiSpace (range L)) := by
  intro hn
  have hc : #(Bool × OmegaOne) ≤ #OmegaOne := by
    simp only [mk_prod, lift_id]
    exact mul_le_of_le (aleph0_le_mk _) (mk_le_aleph0.trans (aleph0_le_mk _)) le_rfl
  obtain ⟨e⟩ := hc
  let i (b : Bool) (a : OmegaOne) := e (b, a)
  let p (b : Bool) (a : OmegaOne) : range L := ⟨L (i b a), mem_range_self _⟩
  have hi (b : Bool) : Function.Injective (i b) :=
    fun _ _ he ↦ (Prod.mk.inj (e.injective he)).2
  have hL : Function.Injective L := by
    intro a b he
    by_contra hne
    exact (h a).infinite ((ad h hne).subset fun _ hx ↦ ⟨hx, he ▸ hx⟩)
  have hd : Disjoint (point '' range (p false)) (point '' range (p true)) := by
    refine disjoint_left.mpr ?_
    rintro _ ⟨_, ⟨a, rfl⟩, rfl⟩ ⟨_, ⟨b, rfl⟩, he⟩
    have h₁ : i true b = i false a := hL (congrArg Subtype.val (point.inj he))
    exact Bool.noConfusion (Prod.mk.inj (e.injective h₁)).1
  obtain ⟨U, V, hu, hv, hU, hV, hdis⟩ :=
    normal_separation (isClosed_image_point _) (isClosed_image_point _) hd
  exact no_separation h (i false) (i true) (hi false) (hi true) (hdis.preimage nat)
    (fun a ↦ isOpen_iff.mp hu _ (hU (mem_image_of_mem _ (mem_range_self a))))
    (fun a ↦ isOpen_iff.mp hv _ (hV (mem_image_of_mem _ (mem_range_self a))))

end Luzin

/-- A separable first countable nonnormal zero-dimensional Hausdorff space
of size at most ℵ₁, in ZFC. -/
public theorem exists_small_nonnormal :
    ∃ (X : Type) (_ : TopologicalSpace X), T2Space X ∧ ZeroDimensionalSpace X ∧
      FirstCountableTopology X ∧ SeparableSpace X ∧ ¬ NormalSpace X ∧ #X ≤ ℵ₁ := by
  obtain ⟨L, hL⟩ := Luzin.exists_luzin
  have hd : (range L).Pairwise (fun A B ↦ (A ∩ B).Finite) := by
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hn
    exact Luzin.ad hL fun he ↦ hn (congrArg L he)
  have hc : #OmegaOne = ℵ₁ := by
    change #(Ordinal.omega 1).ToType = _
    rw [mk_toType, Ordinal.card_omega]
  exact ⟨PsiSpace (range L), inferInstance, PsiSpace.t2Space hd,
    PsiSpace.zeroDimensionalSpace hd, inferInstance, separable_psiSpace _,
    Luzin.not_normal hL, mk_psiSpace_le aleph0_lt_aleph_one.le (mk_range_le.trans hc.le)⟩

end TopologyByExample.Nyikos
