/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.ForbiddenTriples.GamesMenger
import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.CpFanIndexed

/-!
# Monotone dual countability and small cardinals

A Lindelöf space with at most `ℵ₁` points is monotonically dually countable: enumerate it in type
`ω₁` and take the least initial segment that is a kernel. If `𝔟 > ℵ₁`, a monotone operator with
countable values on the functions `X → ℕ` reflects to a set of at most `ℵ₁` points. It follows
that a first-countable `T₁` space with more than `ℵ₁` points is not monotonically dually
countable, and that every monotonically dually countable `T₁` space is a D-space.

The notion and the questions are due to J. E. Porter, Q&A Gen. Topology 28 (2010).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal
open TopologyByExample.CardinalCharacteristics
open TopologyByExample.OpenProblems.QagtPartQ1

namespace TopologyByExample.OpenProblems.Resolved.MonotoneDualCountability

variable {X : Type}

private theorem mk_omegaOne : #OmegaOne = ℵ₁ := by
  rw [OmegaOne, Cardinal.mk_toType, Ordinal.card_omega]

/-- A Lindelöf space with at most `ℵ₁` points is monotonically dually countable. -/
theorem of_card_le [TopologicalSpace X] [LindelofSpace X] (hX : #X ≤ ℵ₁) :
    IsMonotonicallyDuallyCountable X := by
  rw [← mk_omegaOne] at hX
  obtain ⟨r⟩ := (Cardinal.le_def X OmegaOne).mp hX
  let K (U : X → Set X) (a : OmegaOne) : Prop := ⋃ x ∈ {x | r x < a}, U x = Set.univ
  refine ⟨fun U ↦ {x | ∀ a, K U a → r x < a}, fun U hU ↦ ?_, fun U V _ _ hVU x hx a ha ↦ ?_⟩
  · have hex : ∃ a, K U a := by
      obtain ⟨t, ht, hc⟩ := countable_cover_nhds fun x ↦ (hU x).1.mem_nhds (hU x).2
      obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (ht.image r)
      obtain ⟨a, ha⟩ := exists_gt b
      refine ⟨a, eq_univ_of_univ_subset (hc.ge.trans ?_)⟩
      exact biUnion_subset_biUnion_left fun x hx ↦ (hb (mem_image_of_mem r hx)).trans_lt ha
    let a := wellFounded_lt.min {a | K U a} hex
    have ha : K U a := wellFounded_lt.min_mem {a | K U a} hex
    have he : {x | ∀ a, K U a → r x < a} = {x | r x < a} := by
      ext x
      exact ⟨fun h ↦ h a ha, fun h b hb ↦ lt_of_lt_of_le h
        (not_lt.mp (wellFounded_lt.not_lt_min {a | K U a} hb))⟩
    change {x | ∀ a, K U a → r x < a}.Countable ∧ ⋃ x ∈ {x | ∀ a, K U a → r x < a}, U x = _
    rw [he]
    exact ⟨(OmegaOne.countable_Iio a).preimage r.injective, ha⟩
  · exact hx a (eq_univ_of_univ_subset (ha.ge.trans (iUnion₂_mono fun y _ ↦ hVU y)))

/-- Monotone dual countability gives the Lindelöf property. -/
theorem lindelofSpace [TopologicalSpace X] (h : IsMonotonicallyDuallyCountable X) :
    LindelofSpace X := by
  obtain ⟨s, hs, -⟩ := h
  refine ⟨isLindelof_of_countable_subcover fun {ι} U hU hc ↦ ?_⟩
  choose i hi using fun x ↦ mem_iUnion.mp (hc (mem_univ x))
  obtain ⟨hd, hk⟩ := hs (fun x ↦ U (i x)) fun x ↦ ⟨hU _, hi x⟩
  exact ⟨i '' s _, hd.image i, by rw [biUnion_image]; exact hk.ge⟩

section Reflection

open Classical in
/-- Replace a function by zero outside `C`. -/
private noncomputable def cut (C : Set X) (f : X → ℕ) (x : X) : ℕ := if x ∈ C then f x else 0

private theorem cut_le (C : Set X) (f : X → ℕ) : cut C f ≤ f := fun x ↦ by
  unfold cut
  split_ifs
  exacts [le_rfl, zero_le]

private theorem cut_mono (C : Set X) {f g : X → ℕ} (h : ∀ x ∈ C, f x ≤ g x) :
    cut C f ≤ cut C g := fun x ↦ by
  unfold cut
  split_ifs with hx
  exacts [h x hx, le_rfl]

variable {D : (X → ℕ) → Set X}

private theorem countable_plus (hb : ℵ₁ < CardinalCharacteristics.boundingNumber) (hD : Monotone D)
    (hc : ∀ f, (D f).Countable) {C : Set X} (hC : C.Countable) :
    (⋃ f, D (cut C f)).Countable := by
  classical
  by_contra hn
  have hle : ℵ₁ ≤ #(⋃ f, D (cut C f)) := by
    rw [← succ_aleph0]
    exact Order.succ_le_of_lt (not_le.mp fun h ↦ hn (le_aleph0_iff_set_countable.mp h))
  obtain ⟨T, hT, hcard⟩ := le_mk_iff_exists_subset.mp hle
  choose f hf using fun t : T ↦ mem_iUnion.mp (hT t.property)
  have := hC.to_subtype
  obtain ⟨e, he⟩ := exists_injective_nat C
  let φ (t : T) : ℕ → ℕ := Function.extend e (fun c ↦ f t c) 0
  have hsmall : #(range φ) < CardinalCharacteristics.boundingNumber :=
    (mk_range_le.trans hcard.le).trans_lt hb
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt hsmall
  let G (k : ℕ) (x : X) : ℕ := if h : x ∈ C then g (e ⟨x, h⟩) + k else 0
  have hsub : T ⊆ ⋃ k, D (cut C (G k)) := by
    intro t ht
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hg _ (mem_range_self ⟨t, ht⟩))
    refine mem_iUnion.mpr ⟨(Finset.range N).sup (φ ⟨t, ht⟩), hD (cut_mono C fun x hx ↦ ?_)
      (hf ⟨t, ht⟩)⟩
    have hval : φ ⟨t, ht⟩ (e ⟨x, hx⟩) = f ⟨t, ht⟩ x := he.extend_apply _ _ _
    simp only [G, dite_eq_left hx]
    rw [← hval]
    by_cases hlt : e ⟨x, hx⟩ < N
    · exact (Finset.le_sup (f := φ ⟨t, ht⟩) (Finset.mem_range.mpr hlt)).trans
        (Nat.le_add_left _ _)
    · exact (hN _ (not_lt.mp hlt)).trans (Nat.le_add_right _ _)
  have hct : T.Countable := (countable_iUnion fun k ↦ hc _).mono hsub
  exact (aleph0_lt_aleph_one.trans_eq hcard.symm).not_ge (le_aleph0_iff_set_countable.mpr hct)

/-- If `𝔟 > ℵ₁`, a monotone operator with countable values on the functions `X → ℕ` reflects to
a set `Z` of at most `ℵ₁` points: below each `f` there is `f'` whose value lies in `Z` and on
whose value `f'` agrees with `f`. -/
theorem exists_reflecting (hb : ℵ₁ < CardinalCharacteristics.boundingNumber) (hD : Monotone D)
    (hc : ∀ f, (D f).Countable) :
    ∃ Z : Set X, #Z ≤ ℵ₁ ∧ ∀ f : X → ℕ, ∃ f' : X → ℕ, D f' ⊆ Z ∧ ∀ c ∈ D f', f' c = f c := by
  classical
  let step (a : OmegaOne) (prev : ∀ b, b < a → Set X) : Set X :=
    ⋃ b : Iio a, (prev b.val b.property ∪ ⋃ f, D (cut (prev b.val b.property) f))
  let C : OmegaOne → Set X := WellFoundedLT.fix step
  have hC (a : OmegaOne) : C a = ⋃ b : Iio a, (C b ∪ ⋃ f, D (cut (C b) f)) :=
    WellFoundedLT.fix_eq step a
  have hcount (a : OmegaOne) : (C a).Countable := by
    induction a using WellFoundedLT.induction with
    | ind a ih =>
      rw [hC]
      have := (OmegaOne.countable_Iio a).to_subtype
      exact countable_iUnion fun b ↦ (ih b b.property).union
        (countable_plus hb hD hc (ih b b.property))
  have hstep {a b : OmegaOne} (h : a < b) : C a ∪ ⋃ f, D (cut (C a) f) ⊆ C b := by
    rw [hC b]
    exact subset_iUnion (fun b' : Iio b ↦ C b' ∪ ⋃ f, D (cut (C b') f)) ⟨a, h⟩
  have hmono : Monotone C := fun a b h ↦ h.eq_or_lt.elim (fun h ↦ h ▸ Subset.rfl)
    fun h ↦ subset_union_left.trans (hstep h)
  refine ⟨⋃ a, C a, ?_, fun f ↦ ?_⟩
  · calc
      #(⋃ a, C a) ≤ #OmegaOne * ⨆ a, #(C a) := mk_iUnion_le _
      _ ≤ ℵ₁ * ℵ₁ := mul_le_mul' mk_omegaOne.le (ciSup_le' fun a ↦
          (le_aleph0_iff_set_countable.mpr (hcount a)).trans aleph0_lt_aleph_one.le)
      _ = ℵ₁ := mul_eq_self aleph0_lt_aleph_one.le
  have hpick (c : ↥(D f ∩ ⋃ a, C a)) : ∃ a, c.val ∈ C a := mem_iUnion.mp c.property.2
  choose i hi using hpick
  have := ((hc f).mono inter_subset_left : (D f ∩ ⋃ a, C a).Countable).to_subtype
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (countable_range i)
  obtain ⟨b, hab⟩ := exists_gt a
  have hZ : D (cut (C a) f) ⊆ ⋃ a, C a := fun x hx ↦
    mem_iUnion.mpr ⟨b, hstep hab (Or.inr (mem_iUnion.mpr ⟨f, hx⟩))⟩
  refine ⟨cut (C a) f, hZ, fun c hcD ↦ ite_eq_left ?_⟩
  exact hmono (ha (mem_range_self _)) (hi ⟨c, hD (cut_le _ _) hcD, hZ hcD⟩)

end Reflection

section Applications

variable [TopologicalSpace X]

/-- A monotone dual countability operator, evaluated along neighbourhood assignments that are
indexed by functions `X → ℕ` and decrease with the function. -/
private theorem exists_reflecting_kernel (hb : ℵ₁ < CardinalCharacteristics.boundingNumber)
    (h : IsMonotonicallyDuallyCountable X) (B : X → ℕ → Set X)
    (hB : ∀ x n, IsOpen (B x n) ∧ x ∈ B x n) (hanti : ∀ x, Antitone (B x)) :
    ∃ Z : Set X, #Z ≤ ℵ₁ ∧ ∀ f : X → ℕ, ∀ y, ∃ z ∈ Z, y ∈ B z (f z) := by
  obtain ⟨s, hs, hm⟩ := h
  have hU (f : X → ℕ) (x : X) := hB x (f x)
  obtain ⟨Z, hZ, hr⟩ := exists_reflecting (D := fun f ↦ s fun x ↦ B x (f x)) hb
    (fun f g hfg ↦ hm _ _ (hU f) (hU g) fun x ↦ hanti x (hfg x)) fun f ↦ (hs _ (hU f)).1
  refine ⟨Z, hZ, fun f y ↦ ?_⟩
  obtain ⟨f', hsub, he⟩ := hr f
  obtain ⟨z, hz, hy⟩ := mem_iUnion₂.mp ((hs _ (hU f')).2.ge (mem_univ y))
  exact ⟨z, hsub hz, he z hz ▸ hy⟩

/-- If `𝔟 > ℵ₁`, a first-countable `T₁` space with more than `ℵ₁` points is not monotonically
dually countable. -/
theorem not_of_lt_card [T1Space X] [FirstCountableTopology X]
    (hb : ℵ₁ < CardinalCharacteristics.boundingNumber) (hX : ℵ₁ < #X) :
    ¬ IsMonotonicallyDuallyCountable X := by
  intro h
  choose b hbasis using fun x : X ↦ (𝓝 x).exists_antitone_basis
  obtain ⟨Z, hZ, hr⟩ := exists_reflecting_kernel hb h (fun x n ↦ interior (b x n))
    (fun x n ↦ ⟨isOpen_interior, mem_interior_iff_mem_nhds.mpr ((hbasis x).mem n)⟩)
    fun x _ _ hmn ↦ interior_mono ((hbasis x).antitone hmn)
  have hne : Z ≠ Set.univ := by
    rintro rfl
    exact (hX.trans_le (mk_univ.symm.le.trans hZ)).false
  obtain ⟨y, hy⟩ := (ne_univ_iff_exists_notMem Z).mp hne
  have hex (z : X) : ∃ n, z ∈ Z → y ∉ b z n := by
    by_cases hz : z ∈ Z
    · obtain ⟨n, hn⟩ := (hbasis z).mem_iff.mp
        (isClosed_singleton.isOpen_compl.mem_nhds (show z ∈ ({y}ᶜ : Set X) from
          fun h ↦ hy (h ▸ hz)))
      exact ⟨n, fun _ hyn ↦ hn hyn rfl⟩
    · exact ⟨0, fun h ↦ (hz h).elim⟩
  choose f hf using hex
  obtain ⟨z, hz, hyz⟩ := hr f y
  exact hf z hz (interior_subset hyz)

/-- If `𝔟 > ℵ₁`, a monotonically dually countable space is a Menger space. -/
theorem menger (hb : ℵ₁ < CardinalCharacteristics.boundingNumber)
    (h : IsMonotonicallyDuallyCountable X) :
    CoverGames.Wins .point .fin .sequence X := by
  have := lindelofSpace h
  apply CoverGames.Wins.of_selections
  intro U hU
  have hcov (n : ℕ) : ∃ u : ℕ → Set X, (∀ k, u k ∈ U n) ∧ ∀ x, ∃ k, x ∈ u k := by
    obtain ⟨hne, ho, -, hc⟩ := hU n
    have hx (x : X) : ∃ v ∈ U n, x ∈ v := by
      obtain ⟨v, hv, hsub⟩ := hc {x} ⟨x, rfl⟩
      exact ⟨v, hv, hsub rfl⟩
    choose v hv hxv using hx
    obtain ⟨t, ht, htc⟩ := countable_cover_nhds fun x ↦ (ho _ (hv x)).mem_nhds (hxv x)
    obtain ⟨w, hw⟩ := hne
    obtain ⟨u, hu⟩ := ((ht.image v).insert w).exists_eq_range (insert_nonempty _ _)
    refine ⟨u, fun k ↦ ?_, fun x ↦ ?_⟩
    · obtain he | ⟨x, -, he⟩ := hu.ge (mem_range_self k)
      · exact he ▸ hw
      · exact he ▸ hv x
    · obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (htc.ge (mem_univ x))
      obtain ⟨k, hk⟩ := hu.le (Or.inr (mem_image_of_mem v hy))
      exact ⟨k, hk ▸ hxy⟩
  choose u huU hux using hcov
  choose φ hφ using fun x n ↦ hux n x
  let W (n m : ℕ) : Set X := ⋃ k ≤ m, u n k
  have hWo (n m : ℕ) : IsOpen (W n m) :=
    isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ (hU n).2.1 _ (huU n k)
  obtain ⟨Z, hZ, hr⟩ := exists_reflecting_kernel hb h (fun x i ↦ ⋂ n ∈ Iic i, W n (φ x n))
    (fun x i ↦ ⟨(finite_Iic i).isOpen_biInter fun n _ ↦ hWo _ _,
      mem_iInter₂.mpr fun n _ ↦ mem_iUnion₂.mpr ⟨φ x n, le_rfl, hφ x n⟩⟩)
    fun x _ _ hij ↦ biInter_subset_biInter_left (Iic_subset_Iic.mpr hij)
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt
    ((mk_image_le (f := φ) (s := Z)).trans hZ |>.trans_lt hb)
  refine ⟨fun n ↦ u n '' Iic (g n), fun n ↦ ⟨?_, (finite_Iic _).image _⟩, ?_⟩
  · rintro _ ⟨k, -, rfl⟩
    exact huU n k
  rintro _ ⟨y, rfl⟩
  by_contra hn
  have hout (n k : ℕ) (hk : k ≤ g n) : y ∉ u n k := fun hy ↦
    hn ⟨u n k, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hk⟩, singleton_subset_iff.mpr hy⟩
  have hex (z : X) : ∃ n, z ∈ Z → φ z n ≤ g n := by
    by_cases hz : z ∈ Z
    · obtain ⟨n, hn⟩ := (hg _ (mem_image_of_mem φ hz)).exists
      exact ⟨n, fun _ ↦ hn⟩
    · exact ⟨0, fun h ↦ (hz h).elim⟩
  choose f hf using hex
  obtain ⟨z, hz, hyz⟩ := hr f y
  obtain ⟨k, hk, hyk⟩ := mem_iUnion₂.mp (mem_iInter₂.mp hyz (f z) self_mem_Iic)
  exact hout _ k (hk.trans (hf z hz)) hyk

/-- If `𝔟 > ℵ₁`, a monotonically dually countable `T₁` space is a D-space. -/
theorem isDSpace [T1Space X] (hb : ℵ₁ < CardinalCharacteristics.boundingNumber)
    (h : IsMonotonicallyDuallyCountable X) :
    IsDSpace X :=
  Classical.byContradiction (ForbiddenTriples.k6_1 _ inferInstance (menger hb h))

end Applications

end TopologyByExample.OpenProblems.Resolved.MonotoneDualCountability
