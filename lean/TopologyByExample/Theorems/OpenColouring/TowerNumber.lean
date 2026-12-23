/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompletelyNormalTightness
public import TopologyByExample.Theorems.TowerPerfectlyNormal
public import TopologyByExample.Theorems.OpenColouring.SigmaCentred
import all TopologyByExample.Spaces.CompactHausdorffBatch13SuslinNSV

/-!
# NSV towers, the tower number and the open colouring axiom at `ℵ₁`

If `ℵ₁ < 𝔱` and the posets `P(A, C)` of an increasing `ω₁`-tower `A` are `σ`-centred for every club
`C`, then the space `γ(A)` is completely normal. Hence `ℵ₁ < 𝔱` and the Open Colouring Axiom for
sets of reals of size `ℵ₁` together imply that there is no NSV tower.

`Spaces/CompactHausdorffBatch13SuslinNSV.lean` proves complete normality from Martin's axiom for
`σ`-centred posets and the failure of the continuum hypothesis; the reduction to the unbounded case
below is the one given there. The remaining step uses a pseudo-intersection and a bound in the
order of eventual domination in place of Martin's axiom. Countably many centred pieces give disjoint
pairs `(U n, V n)` of sets of integers. A pseudo-intersection gives a sequence of indices such that
every set `u i` to be separated from the sets `v j` is almost contained in almost all `U n` of the
sequence, and likewise for the sets `v j`. A function dominating the corresponding `ℵ₁` moduli
glues the pairs together.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set TopologicalSpace Topology

namespace TopologyByExample

namespace NSVTowers

open CardinalCharacteristics GammaNSpace OrdinalCombinatorics

/-- Two families of at most `ℵ₁` sets of integers are separated modulo finite sets, if `ℵ₁ < 𝔭` and
countably many disjoint pairs separate all pairs of finite subfamilies. -/
theorem exists_separating_set {I J : Type} (hp : ℵ₁ < pseudoIntersectionNumber)
    (hI : #I ≤ ℵ₁) (hJ : #J ≤ ℵ₁) {u : I → Set ℕ} {v : J → Set ℕ} {U V : ℕ → Set ℕ}
    (hUV : ∀ n, Disjoint (U n) (V n))
    (h : ∀ (a : Finset I) (b : Finset J), ∃ n, (∀ i ∈ a, (u i \ U n).Finite) ∧
      ∀ j ∈ b, (v j \ V n).Finite) :
    ∃ W : Set ℕ, (∀ i, (u i \ W).Finite) ∧ ∀ j, (v j ∩ W).Finite := by
  classical
  let w : I ⊕ J → Set ℕ := Sum.elim u v
  let X : I ⊕ J → ℕ → Set ℕ := Sum.elim (fun _ ↦ U) fun _ ↦ V
  have h' (t : Finset (I ⊕ J)) : ∃ n, ∀ i ∈ t, (w i \ X i n).Finite := by
    obtain ⟨n, hn, hn'⟩ := h t.toLeft t.toRight
    refine ⟨n, fun i hi ↦ ?_⟩
    rcases i with i | j
    · exact hn i (Finset.mem_toLeft.mpr hi)
    · exact hn' j (Finset.mem_toRight.mpr hi)
  have hIJ : #(I ⊕ J) ≤ ℵ₁ := by
    rw [mk_sum, lift_id, lift_id]
    exact (add_le_add hI hJ).trans (add_eq_self (aleph0_le_aleph 1)).le
  -- Indices, each repeated infinitely often, of the pairs that are good for `i`.
  let N (i : I ⊕ J) : Set ℕ := {n | (w i \ X i n.unpair.1).Finite}
  have hN : HasSFIP (range N) := fun G hG ↦ by
    choose f hf using fun x : G ↦ hG x.property
    obtain ⟨n, hn⟩ := h' (Finset.univ.image f)
    refine (infinite_range_of_injective (f := fun k ↦ Nat.pair n k) fun k l hkl ↦
      (Nat.pair_eq_pair.mp hkl).2).mono ?_
    rintro _ ⟨k, rfl⟩
    refine mem_iInter₂.mpr fun x hx ↦ ?_
    change Nat.pair n k ∈ x
    rw [← show N (f ⟨x, hx⟩) = x from hf ⟨x, hx⟩]
    simpa [N] using hn (f ⟨x, hx⟩) (Finset.mem_image_of_mem f (Finset.mem_univ _))
  obtain ⟨S, hS, hSN⟩ := hasPseudoIntersection_of_mk_lt hN ((mk_range_le.trans hIJ).trans_lt hp)
  obtain ⟨e, hem, he⟩ := extraction_of_frequently_atTop (Nat.frequently_atTop_iff_infinite.mpr hS)
  let s (k : ℕ) : ℕ := (e k).unpair.1
  have hev (i : I ⊕ J) : ∀ᶠ k in atTop, (w i \ X i (s k)).Finite := by
    have hfin : (e ⁻¹' (S \ N i)).Finite := (hSN _ (mem_range_self i)).preimage hem.injective.injOn
    obtain ⟨m, hm⟩ := hfin.bddAbove
    filter_upwards [eventually_gt_atTop m] with k hk
    by_contra hc
    exact hk.not_ge (hm ⟨he k, hc⟩)
  -- One function dominates all moduli.
  have hmod (i : I ⊕ J) : ∃ g : ℕ → ℕ, ∀ᶠ k in atTop, ∀ m ∈ w i, g k ≤ m → m ∈ X i (s k) := by
    have (k : ℕ) : ∃ b, (w i \ X i (s k)).Finite → ∀ m ∈ w i, b ≤ m → m ∈ X i (s k) := by
      by_cases hk : (w i \ X i (s k)).Finite
      · obtain ⟨b, hb⟩ := hk.bddAbove
        refine ⟨b + 1, fun _ m hm hbm ↦ ?_⟩
        by_contra hc
        exact (Nat.lt_of_succ_le hbm).not_ge (hb ⟨hm, hc⟩)
      · exact ⟨0, fun h ↦ (hk h).elim⟩
    choose g hg using this
    exact ⟨g, (hev i).mono fun k hk ↦ hg k hk⟩
  choose g hg using hmod
  obtain ⟨G, hG⟩ := isEventuallyBounded_of_cardinal_lt (F := range g)
    ((mk_range_le.trans hIJ).trans_lt (hp.trans_le pseudoIntersectionNumber_le_boundingNumber))
  let κ (m : ℕ) : ℕ := Nat.findGreatest (fun k ↦ G k ≤ m) m
  have hκ (i : I ⊕ J) : ∀ᶠ m in atTop, m ∈ w i → m ∈ X i (s (κ m)) := by
    obtain ⟨K, hK⟩ := eventually_atTop.mp ((hg i).and (hG _ (mem_range_self i)))
    filter_upwards [eventually_ge_atTop (max K (G K))] with m hm hmw
    have hKm : K ≤ m := (le_max_left _ _).trans hm
    have hGm : G K ≤ m := (le_max_right _ _).trans hm
    have h₁ : K ≤ κ m := Nat.le_findGreatest hKm hGm
    have h₂ : G (κ m) ≤ m := Nat.findGreatest_spec (P := fun k ↦ G k ≤ m) hKm hGm
    exact (hK _ h₁).1 m hmw ((hK _ h₁).2.trans h₂)
  refine ⟨{m | m ∈ U (s (κ m))}, fun i ↦ ?_, fun j ↦ ?_⟩
  · obtain ⟨M, hM⟩ := eventually_atTop.mp (hκ (Sum.inl i))
    refine (finite_lt_nat M).subset fun m hm ↦ ?_
    by_contra hc
    exact hm.2 (hM m (not_lt.mp hc) hm.1)
  · obtain ⟨M, hM⟩ := eventually_atTop.mp (hκ (Sum.inr j))
    refine (finite_lt_nat M).subset fun m hm ↦ ?_
    by_contra hc
    exact disjoint_left.mp (hUV _) hm.2 (hM m (not_lt.mp hc) hm.1)

variable {A : OmegaOne → Set ℕ}

/-- The triple with its last entry replaced by `k`. -/
private def raise {C : Set OmegaOne} (x : nsvTriples C) (k : ℕ) : nsvTriples C :=
  ⟨(x.val.1, x.val.2.1, k), x.property.1, x.property.2⟩

/-- The sets of integers attached to intervals `(ξ, α]` and `(η, β]` are almost disjoint if
neither interval contains the right endpoint of the other. -/
private theorem finite_inter_of_disjoint_intervals (hA : IsIncreasingOmega1Tower A)
    {ξ α η β : OmegaOne} (h₁ : β ∉ Ioc ξ α) (h₂ : α ∉ Ioc η β) :
    ((A α \ A ξ) ∩ (A β \ A η)).Finite := by
  rcases le_total α β with hle | hle
  · have : α ≤ η := not_lt.mp fun h ↦ h₂ ⟨h, hle⟩
    exact (tower_almostSubset_le hA this).subset fun n hn ↦ ⟨hn.1.1, hn.2.2⟩
  · have : β ≤ ξ := not_lt.mp fun h ↦ h₁ ⟨h, hle⟩
    exact (tower_almostSubset_le hA this).subset fun n hn ↦ ⟨hn.2.1, hn.1.2⟩

/-- If `ℵ₁ < 𝔭` and all posets `P(A, C)` of an increasing `ω₁`-tower `A` are `σ`-centred, then
`γ(A)` is completely normal. -/
theorem completelyNormalSpace_gammaN_of_lt_pseudoIntersectionNumber
    (hp : ℵ₁ < pseudoIntersectionNumber) (hA : IsIncreasingOmega1Tower A)
    (hSC : ∀ C : Set OmegaOne, IsClub C → SetTheory.IsSigmaCentred (nsvPoset A C)) :
    CompletelyNormalSpace (GammaN A) := by
  classical
  have : T2Space (GammaN A) := t2Space hA
  refine ⟨fun E F hEF hFE ↦ separatedNhds_iff_disjoint.1 ?_⟩
  let W₀ : Set (GammaN A) := downSet A ⊥
  have hW₀o : IsOpen W₀ := isOpen_downSet hA ⊥
  have hW₀c : IsClosed W₀ := isClosed_basic hA ⊥ ⊥ ∅
  obtain ⟨U₀, V₀, hU₀o, hV₀o, hEU₀, hFV₀, hUV₀⟩ :=
    sep_in_downSet' hA ⊥ inter_subset_right inter_subset_right
      (hEF.mono (closure_mono inter_subset_left) inter_subset_left)
      (hFE.mono inter_subset_left (closure_mono inter_subset_left))
  suffices hrest : ∃ U₁ V₁ : Set (GammaN A), IsOpen U₁ ∧ IsOpen V₁ ∧
      E ∩ W₀ᶜ ⊆ U₁ ∧ F ∩ W₀ᶜ ⊆ V₁ ∧ Disjoint U₁ V₁ by
    obtain ⟨U₁, V₁, hU₁o, hV₁o, hEU₁, hFV₁, hUV₁⟩ := hrest
    refine ⟨(U₀ ∩ W₀) ∪ (U₁ ∩ W₀ᶜ), (V₀ ∩ W₀) ∪ (V₁ ∩ W₀ᶜ),
      (hU₀o.inter hW₀o).union (hU₁o.inter hW₀c.isOpen_compl),
      (hV₀o.inter hW₀o).union (hV₁o.inter hW₀c.isOpen_compl), fun x hx ↦ ?_, fun x hx ↦ ?_, ?_⟩
    · by_cases hxW : x ∈ W₀
      · exact Or.inl ⟨hEU₀ ⟨hx, hxW⟩, hxW⟩
      · exact Or.inr ⟨hEU₁ ⟨hx, hxW⟩, hxW⟩
    · by_cases hxW : x ∈ W₀
      · exact Or.inl ⟨hFV₀ ⟨hx, hxW⟩, hxW⟩
      · exact Or.inr ⟨hFV₁ ⟨hx, hxW⟩, hxW⟩
    · rw [disjoint_left]
      rintro x (⟨hxU, hxW⟩ | ⟨hxU, hxW⟩) (⟨hxV, hxW'⟩ | ⟨hxV, hxW'⟩)
      · exact disjoint_left.1 hUV₀ hxU hxV
      · exact hxW' hxW
      · exact hxW hxW'
      · exact disjoint_left.1 hUV₁ hxU hxV
  let E' : Set (GammaN A) := E ∩ W₀ᶜ
  let F' : Set (GammaN A) := F ∩ W₀ᶜ
  have hE'F' : Disjoint (closure E') F' :=
    hEF.mono (closure_mono inter_subset_left) inter_subset_left
  have hF'E' : Disjoint E' (closure F') :=
    hFE.mono inter_subset_left (closure_mono inter_subset_left)
  let E₁ : Set OmegaOne := {α | idx α ∈ E'}
  let F₁ : Set OmegaOne := {α | idx α ∈ F'}
  let E₀ : Set ℕ := {n | nat n ∈ E'}
  let F₀ : Set ℕ := {n | nat n ∈ F'}
  have hgt {G : Set (GammaN A)} {α : OmegaOne} (hα : idx α ∈ G ∩ W₀ᶜ) : ⊥ < α := by
    refine bot_lt_iff_ne_bot.2 fun hbot ↦ hα.2 ?_
    rw [hbot]
    exact idx_mem_basic.2 ⟨WithBot.bot_lt_coe ⊥, le_rfl⟩
  by_cases hE₁ : BddAbove E₁
  · obtain ⟨β₀, hβ₀⟩ := hE₁
    exact sep_of_bddAbove_ord' hA hE'F' hF'E' hβ₀
  by_cases hF₁ : BddAbove F₁
  · obtain ⟨β₀, hβ₀⟩ := hF₁
    obtain ⟨V₁, U₁, hV₁o, hU₁o, hFV₁, hEU₁, hVU₁⟩ :=
      sep_of_bddAbove_ord' hA hF'E'.symm hE'F'.symm hβ₀
    exact ⟨U₁, V₁, hU₁o, hV₁o, hEU₁, hFV₁, hVU₁.symm⟩
  let C : Set OmegaOne := {α | idx α ∈ closure E' ∧ idx α ∈ closure F'}
  have hC : IsClosed C :=
    (isClosed_closure.preimage (continuous_idx hA)).inter
      (isClosed_closure.preimage (continuous_idx hA))
  obtain ⟨𝒞, h𝒞, h𝒞c, h𝒞u⟩ := hSC C (isClub_common_closure' hA hE₁ hF₁)
  have h𝒞ne : 𝒞.Nonempty := by
    obtain ⟨c, hc, -⟩ := mem_sUnion.mp (h𝒞u ▸ mem_univ (Classical.arbitrary (nsvPoset A C)))
    exact ⟨c, hc⟩
  obtain ⟨Q, rfl⟩ := h𝒞.exists_eq_range h𝒞ne
  -- One triple for each point of the two sets.
  choose t htα htF htF₀ _ using fun α : E₁ ↦
    nsv_exists_extending_triple' hA hC (hgt α.property)
      (fun h ↦ disjoint_left.1 hF'E' α.property h.2) (disjoint_left.1 hF'E' α.property) ∅ (by simp)
  choose r hrβ hrE hrE₀ _ using fun β : F₁ ↦
    nsv_exists_extending_triple' hA hC (hgt β.property)
      (fun h ↦ disjoint_right.1 hE'F' β.property h.1) (disjoint_right.1 hE'F' β.property) ∅
      (by simp)
  let set (x : nsvTriples C) : Set ℕ := A x.val.2.1 \ A x.val.1
  have hset (x : nsvTriples C) (k : ℕ) {s : Finset (nsvTriples C)} (hs : raise x k ∈ s) :
      set x \ nsvUnion A s ⊆ Iio k := fun n hn ↦ by
    by_contra hnk
    have : n ∈ nsvBasicSet A x.val.1 x.val.2.1 k :=
      ⟨hn.1, fun h ↦ hnk (Finset.mem_range.mp (Finset.mem_coe.mp h))⟩
    exact hn.2 (mem_iUnion₂.mpr ⟨_, hs, this⟩)
  let U (n : ℕ) : Set ℕ := ⋃ p ∈ Q n, nsvUnion A p.val.1
  let V (n : ℕ) : Set ℕ := ⋃ p ∈ Q n, nsvUnion A p.val.2
  have hUV (n : ℕ) : Disjoint (U n) (V n) := by
    simp only [U, V, disjoint_iUnion_left, disjoint_iUnion_right]
    intro p hp q hq
    obtain ⟨x, hx⟩ := h𝒞c _ (mem_range_self n) {q, p} (by simp [insert_subset_iff, hp, hq])
    have hd := disjoint_nsvUnion_iff.mpr x.property
    exact hd.mono (nsvUnion_mono (hx q (by simp)).1) (nsvUnion_mono (hx p (by simp)).2)
  have hcross (α : E₁) (β : F₁) : (set (t α) ∩ set (r β)).Finite := by
    refine finite_inter_of_disjoint_intervals hA ?_ ?_
    · rw [hrβ β]
      exact disjoint_right.mp (htF α) β.property
    · rw [htα α]
      exact disjoint_right.mp (hrE β) α.property
  have hω (S : Set OmegaOne) : #S ≤ ℵ₁ :=
    (mk_set_le S).trans OrdinalCardinalities.omegaOne.le
  obtain ⟨W, hWE, hWF⟩ := exists_separating_set hp (hω E₁) (hω F₁) (u := fun α ↦ set (t α))
      (v := fun β ↦ set (r β)) hUV (fun a b ↦ by
    have hfin : (⋃ α ∈ a, ⋃ β ∈ b, set (t α) ∩ set (r β)).Finite :=
      a.finite_toSet.biUnion fun α _ ↦ b.finite_toSet.biUnion fun β _ ↦ hcross α β
    obtain ⟨k, hk⟩ := hfin.bddAbove
    let p : nsvPoset A C := ⟨(a.image fun α ↦ raise (t α) (k + 1),
        b.image fun β ↦ raise (r β) (k + 1)), by
      intro x hx y hy
      obtain ⟨α, hα, rfl⟩ := Finset.mem_image.mp hx
      obtain ⟨β, hβ, rfl⟩ := Finset.mem_image.mp hy
      refine disjoint_left.mpr fun n hn hn' ↦ hn.2 ?_
      have : n ≤ k := hk (mem_iUnion₂.mpr ⟨α, hα, mem_iUnion₂.mpr ⟨β, hβ, hn.1, hn'.1⟩⟩)
      exact Finset.mem_coe.mpr (Finset.mem_range.mpr (Nat.lt_succ_of_le this))⟩
    obtain ⟨_, ⟨n, rfl⟩, hpn⟩ := mem_sUnion.mp (h𝒞u ▸ mem_univ p)
    have hE : ∀ α ∈ a, raise (t α) (k + 1) ∈ p.val.1 := fun α hα ↦
      Finset.mem_image.mpr ⟨α, hα, rfl⟩
    have hF : ∀ β ∈ b, raise (r β) (k + 1) ∈ p.val.2 := fun β hβ ↦
      Finset.mem_image.mpr ⟨β, hβ, rfl⟩
    refine ⟨n, fun α hα ↦ ?_, fun β hβ ↦ ?_⟩
    · exact (finite_lt_nat (k + 1)).subset ((sdiff_subset_sdiff_right
        (subset_biUnion_of_mem (u := fun p : nsvPoset A C ↦ nsvUnion A p.val.1) hpn)).trans
        (hset (t α) (k + 1) (hE α hα)))
    · exact (finite_lt_nat (k + 1)).subset ((sdiff_subset_sdiff_right
        (subset_biUnion_of_mem (u := fun p : nsvPoset A C ↦ nsvUnion A p.val.2) hpn)).trans
        (hset (r β) (k + 1) (hF β hβ))))
  let BE (α : E₁) : Set (GammaN A) := basic A (t α).val.1 (t α).val.2.1
    ((hWE α).toFinset ∪ Finset.range (t α).val.2.2)
  let BF (β : F₁) : Set (GammaN A) := basic A (r β).val.1 (r β).val.2.1
    ((hWF β).toFinset ∪ Finset.range (r β).val.2.2)
  refine ⟨(⋃ α, BE α) ∪ nat '' E₀, (⋃ β, BF β) ∪ nat '' F₀,
    (isOpen_iUnion fun α ↦ isOpen_basic hA _ _ _).union (isOpen_image_nat hA E₀),
    (isOpen_iUnion fun β ↦ isOpen_basic hA _ _ _).union (isOpen_image_nat hA F₀), ?_, ?_, ?_⟩
  · rintro (n | α) hx
    · exact Or.inr ⟨n, hx, rfl⟩
    · refine Or.inl (mem_iUnion.mpr ⟨⟨α, hx⟩, idx_mem_basic.2 ⟨?_, (htα ⟨α, hx⟩).ge⟩⟩)
      exact WithBot.coe_lt_coe.2 ((t ⟨α, hx⟩).property.1.trans_eq (htα ⟨α, hx⟩))
  · rintro (n | β) hx
    · exact Or.inr ⟨n, hx, rfl⟩
    · refine Or.inl (mem_iUnion.mpr ⟨⟨β, hx⟩, idx_mem_basic.2 ⟨?_, (hrβ ⟨β, hx⟩).ge⟩⟩)
      exact WithBot.coe_lt_coe.2 ((r ⟨β, hx⟩).property.1.trans_eq (hrβ ⟨β, hx⟩))
  · have hnE {α : E₁} {n : ℕ} (hn : nat n ∈ BE α) :
        n ∈ W ∧ n ∈ nsvBasicSet A (t α).val.1 (t α).val.2.1 (t α).val.2.2 := by
      obtain ⟨h₁, h₂, h₃⟩ := nat_mem_basic.1 hn
      rw [Finset.mem_union, not_or, Finite.mem_toFinset] at h₃
      exact ⟨not_not.mp fun h ↦ h₃.1 ⟨⟨h₁, h₂⟩, h⟩, ⟨h₁, h₂⟩, h₃.2⟩
    have hnF {β : F₁} {n : ℕ} (hn : nat n ∈ BF β) :
        n ∉ W ∧ n ∈ nsvBasicSet A (r β).val.1 (r β).val.2.1 (r β).val.2.2 := by
      obtain ⟨h₁, h₂, h₃⟩ := nat_mem_basic.1 hn
      rw [Finset.mem_union, not_or, Finite.mem_toFinset] at h₃
      exact ⟨fun h ↦ h₃.1 ⟨⟨h₁, h₂⟩, h⟩, ⟨h₁, h₂⟩, h₃.2⟩
    rw [disjoint_left]
    rintro x (hxE | ⟨n, hn, rfl⟩) (hxF | ⟨m, hm, hmn⟩)
    · obtain ⟨α, hα⟩ := mem_iUnion.mp hxE
      obtain ⟨β, hβ⟩ := mem_iUnion.mp hxF
      rcases x with n | γ
      · exact (hnF hβ).1 (hnE hα).1
      · obtain ⟨h₁, h₂⟩ := idx_mem_basic.1 hα
        obtain ⟨h₃, h₄⟩ := idx_mem_basic.1 hβ
        rw [WithBot.coe_lt_coe] at h₁ h₃
        rcases le_total (t α).val.2.1 (r β).val.2.1 with hle | hle
        · exact disjoint_left.mp (hrE β) ⟨h₃.trans_le h₂, hle⟩ (htα α ▸ α.property)
        · exact disjoint_left.mp (htF α) ⟨h₁.trans_le h₄, hle⟩ (hrβ β ▸ β.property)
    · subst hmn
      obtain ⟨α, hα⟩ := mem_iUnion.mp hxE
      exact disjoint_left.mp (htF₀ α) (hnE hα).2 hm
    · obtain ⟨β, hβ⟩ := mem_iUnion.mp hxF
      exact disjoint_left.mp (hrE₀ β) (hnF hβ).2 hn
    · rw [nat_injective hmn] at hm
      exact disjoint_left.1 hE'F' (subset_closure hn) hm

/-- If `ℵ₁ < 𝔱` and there is a `σ`-centred NSV tower, then the open colouring axiom at `ℵ₁`
fails. -/
theorem not_ocaAleph1_of_existsSigmaCentredNSVTower (ht : ℵ₁ < towerNumber)
    (h : ExistsSigmaCentredNSVTower) : ¬SetTheory.OCAAleph1 := by
  obtain ⟨A, hA, hc⟩ := h
  have := completelyNormalSpace_gammaN_of_lt_pseudoIntersectionNumber
    (aleph_one_lt_pseudoIntersectionNumber_of_lt_towerNumber ht) hA hc
  exact fun ho ↦ not_separableCompletelyNormalTightness_iff.mpr ⟨A, hA, this⟩
    (separableCompletelyNormalTightness_of_ocaAlephOne ho)

/-- If `ℵ₁ < 𝔱`, then under the open colouring axiom at `ℵ₁` there is no NSV tower. -/
theorem not_existsNSVTower_of_ocaAleph1 (ht : ℵ₁ < towerNumber) (h : SetTheory.OCAAleph1) :
    ¬ExistsNSVTower := fun hn ↦
  not_ocaAleph1_of_existsSigmaCentredNSVTower ht
    ((existsSigmaCentredNSVTower_iff_of_ocaAleph1 h).mpr hn) h

end NSVTowers

end TopologyByExample
