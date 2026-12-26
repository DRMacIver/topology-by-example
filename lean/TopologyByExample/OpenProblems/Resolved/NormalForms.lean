/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.Resolved.UltrametricLength

/-!
# Partitions of groups defined by normal forms

Normal forms with respect to an ordinal-valued length give functions from a group to the natural
numbers with large images.

* TBE-OP-4182: every infinite group `G` is a union of countably many disjoint sets none of which
  is left `|G|`-large. The question comes from Protasov and Slobodianiuk.
* TBE-OP-2426: the product of two non-discrete Hausdorff topological groups is resolvable. The
  question is due to Protasov.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.NormalForms

open UltrametricLength

/-! ### A partition into sets that are not large -/

/-- The number of values of the length just below `α`. -/
private noncomputable def col (R : Set Ordinal.{0}) (α : Ordinal.{0}) : ℕ :=
  {s ∈ R | s < α ∧ (Ico s α ∩ R).Finite}.ncard

private theorem finite_col (R : Set Ordinal.{0}) (α : Ordinal.{0}) :
    {s ∈ R | s < α ∧ (Ico s α ∩ R).Finite}.Finite := by
  rcases {s ∈ R | s < α ∧ (Ico s α ∩ R).Finite}.eq_empty_or_nonempty with h | h
  · rw [h]
    exact finite_empty
  · obtain ⟨s, hs, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := Ordinal.{0})) _ h
    exact hs.2.2.subset fun t ht ↦ ⟨⟨not_lt.1 (hmin t ht), ht.2.1⟩, ht.1⟩

/-- If `R` has no largest element between `β` and `θ`, then the colours are unbounded there. -/
private theorem exists_col {R : Set Ordinal.{0}} {β θ : Ordinal.{0}} (hβ : β < θ)
    (hR : ∀ α < θ, ∃ r ∈ R, α < r ∧ r < θ) (n : ℕ) :
    ∃ r ∈ R, β < r ∧ r < θ ∧ n ≤ col R r := by
  classical
  -- the first elements after `β`
  have step : ∀ α < θ, ∃ r ∈ R, α < r ∧ r < θ ∧ ∀ s ∈ R, α < s → r ≤ s := fun α hα ↦ by
    obtain ⟨r₀, h1, h2, h3⟩ := hR α hα
    obtain ⟨r, ⟨hr1, hr2⟩, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := Ordinal.{0}))
      {r | r ∈ R ∧ α < r} ⟨r₀, h1, h2⟩
    exact ⟨r, hr1, hr2, (not_lt.1 (hmin r₀ ⟨h1, h2⟩)).trans_lt h3,
      fun s hs hs' ↦ not_lt.1 (hmin s ⟨hs, hs'⟩)⟩
  have key : ∀ k : ℕ, ∃ r ∈ R, β < r ∧ r < θ ∧ (Ioo β r ∩ R).Finite ∧
      k ≤ (Ioo β r ∩ R).ncard := by
    intro k
    induction k with
    | zero =>
      obtain ⟨r, h1, h2, h3, h4⟩ := step β hβ
      have : Ioo β r ∩ R = ∅ := eq_empty_of_forall_notMem fun s hs ↦
        hs.1.2.not_ge (h4 s hs.2 hs.1.1)
      exact ⟨r, h1, h2, h3, this ▸ finite_empty, Nat.zero_le _⟩
    | succ k ih =>
      obtain ⟨r, h1, h2, h3, h4, h5⟩ := ih
      obtain ⟨r', h6, h7, h8, h9⟩ := step r h3
      have h10 : Ioo β r' ∩ R = insert r (Ioo β r ∩ R) := by
        ext s
        constructor
        · rintro ⟨⟨h11, h12⟩, h13⟩
          rcases lt_trichotomy s r with h | h | h
          · exact Or.inr ⟨⟨h11, h⟩, h13⟩
          · exact Or.inl h
          · exact (h12.not_ge (h9 s h13 h)).elim
        · rintro (rfl | ⟨⟨h11, h12⟩, h13⟩)
          · exact ⟨⟨h2, h7⟩, h1⟩
          · exact ⟨⟨h11, h12.trans h7⟩, h13⟩
      refine ⟨r', h6, h2.trans h7, h8, h10 ▸ h4.insert r, ?_⟩
      rw [h10, ncard_insert_of_notMem (fun h : r ∈ Ioo β r ∩ R ↦ lt_irrefl _ h.1.2) h4]
      omega
  obtain ⟨r, h1, h2, h3, h4, h5⟩ := key n
  refine ⟨r, h1, h2, h3, h5.trans (ncard_le_ncard (fun s hs ↦ ⟨hs.2, hs.1.2, ?_⟩)
    (finite_col R r))⟩
  exact h4.subset fun t ht ↦ ⟨⟨hs.1.1.trans_le ht.1.1, ht.1.2⟩, ht.2⟩

private theorem exists_partition (G : Type) [Group G] [Infinite G] :
    ∃ c : G → ℕ, ∀ F : Set G, #F < #G → ∀ n, ∃ v, ∀ f ∈ F, c (f⁻¹ * v) ≠ n := by
  classical
  rcases (aleph0_le_mk G).eq_or_lt with hG | hG
  · have : Countable G := mk_le_aleph0_iff.1 hG.ge
    obtain ⟨c, hc⟩ := exists_injective_nat G
    refine ⟨c, fun F hF n ↦ ?_⟩
    have hFf : F.Finite := lt_aleph0_iff_set_finite.1 (hG ▸ hF)
    have h1 : {v | ∃ f ∈ F, c (f⁻¹ * v) = n}.Finite := by
      have : {v | ∃ f ∈ F, c (f⁻¹ * v) = n} = ⋃ f ∈ F, {v | c (f⁻¹ * v) = n} := by
        ext v; simp
      rw [this]
      refine hFf.biUnion fun f _ ↦ Set.Subsingleton.finite fun v hv w hw ↦ ?_
      exact mul_left_cancel (hc (Eq.trans (show _ = n from hv) (show _ = n from hw).symm))
    obtain ⟨v, hv⟩ := h1.infinite_compl.nonempty
    exact ⟨v, fun f hf h ↦ hv ⟨f, hf, h⟩⟩
  · obtain ⟨L, -, -, hL⟩ := exists_length G
    obtain ⟨c, hc1, hc⟩ := L.exists_rec 0 fun x m ↦ max (col (range L.rk) (L.rk x)) m
    have hcx : ∀ x, x ≠ 1 → col (range L.rk) (L.rk x) ≤ c x := fun x hx ↦
      (hc x hx) ▸ le_max_left _ _
    refine ⟨c, fun F hF n ↦ ?_⟩
    let θ : Cardinal.{0} := Order.succ (max #F ℵ₀)
    have hθ : ℵ₀ < θ := (le_max_right _ _).trans_lt (Order.lt_succ _)
    have hθG : θ ≤ #G := Order.succ_le_of_lt (max_lt hF hG)
    have hreg : θ.IsRegular := isRegular_succ (le_max_right _ _)
    have hθ0 : 0 < θ.ord := (isSuccLimit_ord hθ.le).bot_lt
    choose h h1 h2 using fun b ↦ L.exists_low b hθ0 (fun x y ↦ c y ≤ c x) (fun _ ↦ le_rfl)
      fun x y hx hy ↦ hy.trans (hc x hx ▸ le_max_right _ _)
    have hβ : ⨆ f : F, L.rk (h f.val⁻¹) < θ.ord := by
      refine Ordinal.iSup_lt_of_lt_cof ?_ fun f ↦ h1 _
      rw [hreg.cof_ord]
      exact (le_max_left _ _).trans_lt (Order.lt_succ _)
    obtain ⟨_, ⟨v, rfl⟩, hv1, hv2, hv3⟩ := exists_col (R := range L.rk) hβ (fun α hα ↦ by
      obtain ⟨x, hx1, hx2⟩ := hL θ hθ hθG α hα
      exact ⟨_, ⟨x, rfl⟩, hx1, hx2⟩) (n + 1)
    refine ⟨v, fun f hf hn ↦ ?_⟩
    have h3 : L.rk (h f⁻¹) < L.rk v :=
      (Ordinal.le_iSup (fun f : F ↦ L.rk (h f.val⁻¹)) ⟨f, hf⟩).trans_lt hv1
    have h4 := L.rk_mul_of_lt' h3
    have h5 : h f⁻¹ * v ≠ 1 := fun h' ↦ by
      rw [h', (L.rk_eq_zero 1).2 rfl] at h4
      exact not_lt_zero (h4 ▸ h3)
    have h6 := (hcx _ h5).trans (h2 f⁻¹ v hv2)
    rw [h4, hn] at h6
    omega

/-- Every infinite group `G` is a union of countably many disjoint sets, none of which is left
`|G|`-large. -/
public theorem op4182 : QagtPartQ2.ProtasovSlobodianiukPartitionCountablyManyNotLeftKappaLarge := by
  intro G _ _
  obtain ⟨c, hc⟩ := exists_partition G
  refine ⟨fun n ↦ c ⁻¹' {n}, fun m n hmn ↦ ?_, ?_, fun n ↦ ?_⟩
  · exact Disjoint.preimage c (disjoint_singleton.2 hmn)
  · exact eq_univ_of_forall fun x ↦ mem_iUnion.2 ⟨c x, rfl⟩
  · rintro ⟨F, hF, hFA⟩
    obtain ⟨v, hv⟩ := hc F hF n
    obtain ⟨f, hf, a, ha, rfl⟩ := mem_iUnion₂.1 (hFA ▸ mem_univ v : v ∈ ⋃ g ∈ F, _)
    exact hv f hf (by simpa using ha)

/-! ### Functions with infinite images on open sets -/

variable {G : Type} [Group G]

private theorem exists_count (L : Length G) (j : Ordinal.{0}) : ∃ ℓ : G → ℕ,
    (∀ x, L.rk x ≤ j → ℓ x = 0) ∧ ∀ x, j < L.rk x → ℓ x = ℓ (L.tail x) + 1 := by
  classical
  obtain ⟨c, hc1, hc⟩ := L.exists_rec 0 fun x m ↦ if j < L.rk x then m + 1 else 0
  refine ⟨c, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · by_cases h : x = 1
    · exact h ▸ hc1
    · rw [hc x h, ite_eq_right hx.not_gt]
  · rw [hc x fun h ↦ ?_, ite_eq_left hx]
    rw [h, (L.rk_eq_zero 1).2 rfl] at hx
    exact not_lt_zero hx

/-- Either there is room for a new factor of the length of `v` in the normal form of `x`, or the
number of levels above `L.rk v` is smaller. -/
private theorem count_step (L : Length G) {j : Ordinal.{0}} {v : G} (hv : j < L.rk v)
    {ℓ ℓ' : G → ℕ} (h0 : ∀ x, L.rk x ≤ j → ℓ x = 0)
    (h1 : ∀ x, j < L.rk x → ℓ x = ℓ (L.tail x) + 1) (h0' : ∀ x, L.rk x ≤ L.rk v → ℓ' x = 0)
    (h1' : ∀ x, L.rk v < L.rk x → ℓ' x = ℓ' (L.tail x) + 1) (x : G) :
    ℓ' x ≤ ℓ x ∧ (L.rk x ≤ j ∨ ℓ x + 1 ≤ ℓ (x * v) ∨ ℓ' x + 1 ≤ ℓ x) := by
  refine L.induction (P := fun x ↦ ℓ' x ≤ ℓ x ∧
    (L.rk x ≤ j ∨ ℓ x + 1 ≤ ℓ (x * v) ∨ ℓ' x + 1 ≤ ℓ x)) ?_ (fun x hx ih ↦ ?_) x
  · have : L.rk (1 : G) = 0 := (L.rk_eq_zero 1).2 rfl
    exact ⟨by rw [h0' 1 (this ▸ zero_le)]; exact Nat.zero_le _, Or.inl (this ▸ zero_le)⟩
  · by_cases hxj : L.rk x ≤ j
    · exact ⟨by rw [h0' x (hxj.trans hv.le)]; exact Nat.zero_le _, Or.inl hxj⟩
    have hxj' := not_le.1 hxj
    by_cases hxv : L.rk x ≤ L.rk v
    · rw [h0' x hxv, h1 x hxj']
      exact ⟨Nat.zero_le _, Or.inr (Or.inr (by omega))⟩
    have hxv' := not_le.1 hxv
    obtain ⟨ih1, ih2⟩ := ih
    rw [h1' x hxv', h1 x hxj']
    refine ⟨by omega, Or.inr ?_⟩
    have h2 : ℓ (x * v) = ℓ (L.tail x * v) + 1 := by
      rw [h1 _ (by rwa [L.rk_mul_of_lt hxv']), L.tail_mul hxv']
    rcases ih2 with h | h | h
    · left
      have h3 : L.rk (L.tail x * v) = L.rk v := L.rk_mul_of_lt' (h.trans_lt hv)
      rw [h2, h0 _ h, h1 (L.tail x * v) (by rwa [h3])]
      omega
    · left; omega
    · right; omega

variable [TopologicalSpace G]

/-- The function counts the factors of the normal form. -/
private theorem exists_function_of_small [IsTopologicalGroup G] [Infinite G]
    (hnd : ¬ DiscreteTopology G)
    (hsub : ∀ H : Subgroup G, #H < #G → DiscreteTopology H) (hG : ℵ₀ < #G) :
    ∃ ψ : G → ℕ, ∀ O : Set G, IsOpen O → O.Nonempty → (ψ '' O).Infinite := by
  classical
  obtain ⟨L, hL1, hL2, -⟩ := exists_length G
  choose ℓ h0 h1 using exists_count L
  -- the short elements do not accumulate at the identity
  have hdisc : ∀ j < (#G).ord, ∃ V : Set G, IsOpen V ∧ 1 ∈ V ∧ ∀ v ∈ V, L.rk v ≤ j → v = 1 := by
    intro j hj
    let H : Subgroup G := L.ball (Order.succ j)
    have hH : ∀ x, x ∈ H ↔ L.rk x ≤ j := fun x ↦ by
      rw [L.mem_ball, Order.lt_succ_iff]
      refine ⟨fun h ↦ h.elim (fun h ↦ ?_) id, Or.inr⟩
      rw [h, (L.rk_eq_zero 1).2 rfl]
      exact zero_le
    have hcard : #H < #G := by
      have : (H : Set G) = {x | L.rk x ≤ j} := Set.ext hH
      calc #H = #{x | L.rk x ≤ j} := by rw [← this]; rfl
        _ ≤ _ := hL2 j
        _ < #G := max_lt (lt_ord.1 hj) hG
    have := hsub H hcard
    obtain ⟨V, hV, hV'⟩ := isOpen_induced_iff.1 (isOpen_discrete ({1} : Set H))
    refine ⟨V, hV, ?_, fun v hv hvj ↦ ?_⟩
    · have : (1 : H) ∈ Subtype.val ⁻¹' V := hV' ▸ rfl
      exact this
    · have : (⟨v, (hH v).2 hvj⟩ : H) ∈ Subtype.val ⁻¹' V := hv
      rw [hV'] at this
      exact congrArg Subtype.val this
  have hnot : ∀ V : Set G, IsOpen V → 1 ∈ V → ∃ v ∈ V, v ≠ 1 := fun V hV h1V ↦ by
    by_contra! h
    have : V = {1} := Subset.antisymm h (singleton_subset_iff.2 h1V)
    exact hnd (discreteTopology_of_isOpen_singleton_one (this ▸ hV))
  -- no function can be bounded on an open set
  have key : ∀ n : ℕ, ∀ j < (#G).ord, ∀ O : Set G, IsOpen O → O.Nonempty →
      ¬ ∀ x ∈ O, ℓ j x ≤ n := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro j hj O hO ⟨x₀, hx₀⟩ hb
      obtain ⟨V₀, hV₀, h1V₀, hV₀j⟩ := hdisc j hj
      have hc : Continuous fun p : G × G ↦ x₀ * p.1 * p.2 :=
        (continuous_const.mul continuous_fst).mul continuous_snd
      obtain ⟨V₁, V₂, hV₁, hV₂, h1V₁, h1V₂, hVV⟩ := isOpen_prod_iff.1 (hO.preimage hc) 1 1
        (by simpa using hx₀)
      let V : Set G := V₀ ∩ V₁ ∩ V₂
      have hVo : IsOpen V := (hV₀.inter hV₁).inter hV₂
      obtain ⟨v, ⟨hvV, hv1⟩, hmin⟩ := WellFounded.has_min (InvImage.wf L.rk wellFounded_lt)
        {v | v ∈ V ∧ v ≠ 1} (hnot V hVo ⟨⟨h1V₀, h1V₁⟩, h1V₂⟩)
      have hvj : j < L.rk v := not_le.1 fun h ↦ hv1 (hV₀j v hvV.1.1 h)
      have hO₁ : IsOpen ((x₀⁻¹ * ·) ⁻¹' V) := hVo.preimage (continuous_const.mul continuous_id)
      have hO₁ne : ((x₀⁻¹ * ·) ⁻¹' V).Nonempty :=
        ⟨x₀, by simpa [V] using ⟨⟨h1V₀, h1V₁⟩, h1V₂⟩⟩
      have hbound : ∀ x ∈ (x₀⁻¹ * ·) ⁻¹' V, ℓ (L.rk v) x ≤ n - 1 ∧
          (n = 0 → L.rk x ≤ j) := by
        intro x hx
        have hxO : ℓ j x ≤ n := hb x (by
          have := hVV (show (x₀⁻¹ * x, (1 : G)) ∈ V₁ ×ˢ V₂ from ⟨hx.1.2, h1V₂⟩)
          simpa using this)
        have hxv : ℓ j (x * v) ≤ n := hb _ (by
          have := hVV (show (x₀⁻¹ * x, v) ∈ V₁ ×ˢ V₂ from ⟨hx.1.2, hvV.2⟩)
          simpa [mul_assoc] using this)
        obtain ⟨h2, h3⟩ := count_step L hvj (h0 j) (h1 j) (h0 (L.rk v)) (h1 (L.rk v)) x
        refine ⟨?_, fun hn ↦ ?_⟩
        · rcases h3 with h | h | h
          · rw [h0 (L.rk v) x (h.trans hvj.le)]
            exact Nat.zero_le _
          · omega
          · omega
        · by_contra h
          have := h1 j x (not_le.1 h)
          omega
      rcases Nat.eq_zero_or_pos n with hn | hn
      · -- the elements of a neighbourhood of the identity are short
        obtain ⟨W, hW, h1W, hWj⟩ := hdisc j hj
        have h1 : IsOpen {w : G | w ∈ W ∧ x₀ * w ∈ (x₀⁻¹ * ·) ⁻¹' V} :=
          hW.inter (hO₁.preimage (continuous_const.mul continuous_id))
        obtain ⟨w, ⟨hw1, hw2⟩, hw3⟩ := hnot _ h1
          ⟨h1W, by simpa [V] using ⟨⟨h1V₀, h1V₁⟩, h1V₂⟩⟩
        refine hw3 (hWj w hw1 ?_)
        have h4 := (hbound _ hw2).2 hn
        have h5 := (hbound x₀ (by simpa [V] using ⟨⟨h1V₀, h1V₁⟩, h1V₂⟩)).2 hn
        have h6 := L.rk_mul x₀⁻¹ (x₀ * w)
        rw [inv_mul_cancel_left, L.rk_inv] at h6
        exact h6.trans (max_le h5 h4)
      · exact ih (n - 1) (by omega) (L.rk v) (hL1 v) _ hO₁ hO₁ne fun x hx ↦ (hbound x hx).1
  refine ⟨ℓ 0, fun O hO hOne hfin ↦ ?_⟩
  obtain ⟨n, hn⟩ := hfin.bddAbove
  have hpos : (0 : Ordinal.{0}) < (#G).ord := (isSuccLimit_ord hG.le).bot_lt
  exact key n 0 hpos O hO hOne fun x hx ↦ hn (mem_image_of_mem _ hx)

private theorem exists_function [IsTopologicalGroup G] [T2Space G] (hnd : ¬ DiscreteTopology G) :
    ∃ ψ : G → ℕ, ∀ O : Set G, IsOpen O → O.Nonempty → (ψ '' O).Infinite := by
  classical
  -- a non-discrete subgroup of the least cardinality
  obtain ⟨H, hH, hmin⟩ := WellFounded.has_min
    (InvImage.wf (fun H : Subgroup G ↦ #H) wellFounded_lt) {H : Subgroup G | ¬ DiscreteTopology H}
    ⟨⊤, fun h ↦ hnd (DiscreteTopology.of_continuous_injective
      (f := fun g : G ↦ (⟨g, Subgroup.mem_top g⟩ : (⊤ : Subgroup G)))
      (continuous_id.subtype_mk _) fun _ _ h' ↦ congrArg Subtype.val h')⟩
  have hinf : Infinite H := by
    by_contra h
    have := not_infinite_iff_finite.1 h
    exact hH inferInstance
  obtain ⟨ψ, hψ⟩ : ∃ ψ : H → ℕ, ∀ O : Set H, IsOpen O → O.Nonempty → (ψ '' O).Infinite := by
    rcases (aleph0_le_mk H).eq_or_lt with hc | hc
    · have : Countable H := mk_le_aleph0_iff.1 hc.ge
      obtain ⟨ψ, hψ⟩ := exists_injective_nat H
      refine ⟨ψ, fun O hO ⟨x, hx⟩ hfin ↦ hH ?_⟩
      have hOf : O.Finite := hfin.of_finite_image hψ.injOn
      have h1 : IsOpen ({x} : Set H) := by
        have : ({x} : Set H) = O \ (O \ {x}) := by
          ext y
          simp only [mem_singleton_iff, mem_sdiff, not_and, not_not]
          exact ⟨fun h ↦ ⟨h ▸ hx, fun _ ↦ h⟩, fun h ↦ h.2 h.1⟩
        rw [this]
        exact hO.sdiff (hOf.subset sdiff_subset).isClosed
      refine discreteTopology_of_isOpen_singleton_one ?_
      have h2 := h1.preimage (f := fun y ↦ x * y) (continuous_const.mul continuous_id)
      convert h2 using 1
      ext y
      simp
    · refine exists_function_of_small hH (fun S hS ↦ ?_) hc
      have h1 : #(S.map H.subtype) = #S :=
        (mk_congr (S.equivMapOfInjective _ H.subtype_injective).toEquiv).symm
      have h2 : DiscreteTopology (S.map H.subtype) := not_not.1 fun h ↦ hmin _ h (by
        change #(S.map H.subtype) < #H
        rwa [h1])
      let f : S → S.map H.subtype := fun s ↦ ⟨s.val.val, s.val, s.property, rfl⟩
      have hf : Continuous f := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
      exact DiscreteTopology.of_continuous_injective hf fun s t h ↦
        Subtype.ext (Subtype.ext (show s.val.val = t.val.val from
          congrArg (fun z : S.map H.subtype ↦ z.val) h))
  have hout : ∀ g : G, (g : G ⧸ H).out⁻¹ * g ∈ H := fun g ↦
    QuotientGroup.eq.1 (QuotientGroup.out_eq' _)
  refine ⟨fun g ↦ ψ ⟨_, hout g⟩, fun O hO ⟨x, hx⟩ ↦ ?_⟩
  set t : G := (x : G ⧸ H).out with ht
  have h1 : IsOpen {h : H | t * h.val ∈ O} :=
    hO.preimage (continuous_const.mul continuous_subtypeVal)
  refine (hψ _ h1 ⟨⟨_, hout x⟩, by simpa [ht] using hx⟩).mono ?_
  rintro _ ⟨h, hh, rfl⟩
  refine ⟨t * h.val, hh, ?_⟩
  have h2 : ((t * h.val : G) : G ⧸ H) = (x : G ⧸ H) := by
    rw [QuotientGroup.mk_mul_of_mem _ h.property]
    exact QuotientGroup.out_eq' _
  refine congrArg ψ (Subtype.ext ?_)
  change ((t * h.val : G) : G ⧸ H).out⁻¹ * (t * h.val) = h.val
  rw [h2, ← ht, inv_mul_cancel_left]

/-- The product of two non-discrete topological groups is resolvable. -/
public theorem op2426 : RecentProgress2.ProtasovProductTwoNondiscreteGroupsResolvable := by
  intro G H _ _ _ _ _ _ hG _ _ hH
  obtain ⟨φ, hφ⟩ := exists_function hG
  obtain ⟨ψ, hψ⟩ := exists_function hH
  refine ⟨{p | φ p.1 < ψ p.2}, {p | ψ p.2 ≤ φ p.1}, ?_, ?_,
    disjoint_left.2 fun p (h1 : φ p.1 < ψ p.2) h2 ↦ (not_le.2 h1) h2⟩
  · refine dense_iff_inter_open.2 fun O hO ⟨⟨g, h⟩, hp⟩ ↦ ?_
    obtain ⟨U, W, hU, hW, hg, hh, hUW⟩ := isOpen_prod_iff.1 hO g h hp
    obtain ⟨_, ⟨h', hh', rfl⟩, hlt⟩ := (hψ W hW ⟨h, hh⟩).exists_gt (φ g)
    exact ⟨(g, h'), hUW ⟨hg, hh'⟩, hlt⟩
  · refine dense_iff_inter_open.2 fun O hO ⟨⟨g, h⟩, hp⟩ ↦ ?_
    obtain ⟨U, W, hU, hW, hg, hh, hUW⟩ := isOpen_prod_iff.1 hO g h hp
    obtain ⟨_, ⟨g', hg', rfl⟩, hlt⟩ := (hφ U hU ⟨g, hg⟩).exists_gt (ψ h)
    exact ⟨(g', h), hUW ⟨hg', hh⟩, hlt.le⟩

end TopologyByExample.OpenProblems.Resolved.NormalForms
