/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.UpperBoundOrder
public import TopologyByExample.Theorems.FiniteT0

/-!
# Biconnected finite T₀ spaces without extremal disconnectedness

Every finite T₀ biconnected space that is not extremally disconnected has a dispersion point
and is semiregular. In the specialization order, a finite biconnected poset is either a chain
(hence extremally disconnected) or has a star centre `p` (giving a dispersion point). When it is
not extremally disconnected, `p` must be the unique least point with at least two maximal points
above it, every other point is maximal, and semiregularity follows from the common-upper-bound
criterion.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.FiniteT0

variable {X : Type*} [TopologicalSpace X]

/-- Every finite T₀ biconnected space that is not extremally disconnected has a dispersion
point. -/
theorem hasDispersionPoint_of_finite_t0_biconnected_not_ed [Finite X] [T0Space X]
    [BiconnectedSpace X] (hned : ¬ExtremallyDisconnected X) : HasDispersionPoint X := by
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := isUpperSet_specializationOrder X
  rcases FinitePoset.BiconnectedSpace.star_or_chain (α := X) with ⟨p, hp⟩ | hch
  · exact FinitePoset.hasDispersionPoint_of_star hp
  · exfalso
    refine hned (extremallyDisconnected_iff_unique_maximum_above.mpr
      fun _ a b ha hb _ _ ↦ ?_)
    rcases hch a b with h | h
    · exact ha.eq_of_le h
    · exact (hb.eq_of_le h).symm

/-- Every finite T₀ biconnected space that is not extremally disconnected is semiregular. -/
theorem semiregularSpace_of_finite_t0_biconnected_not_ed [Finite X] [T0Space X]
    [BiconnectedSpace X] (hned : ¬ExtremallyDisconnected X) : SemiregularSpace X := by
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := isUpperSet_specializationOrder X
  have hed' : ¬∀ x a b : X, IsMax a → IsMax b → x ≤ a → x ≤ b → a = b :=
    fun h ↦ hned (extremallyDisconnected_iff_unique_maximum_above.mpr h)
  push Not at hed'
  obtain ⟨x₀, a, b, ha, hb, hxa, hxb, hab⟩ := hed'
  have hstar : ∃ p : X, FinitePoset.IsStarCentre p := by
    rcases FinitePoset.BiconnectedSpace.star_or_chain (α := X) with h | hch
    · exact h
    · exfalso
      rcases hch a b with h | h
      · exact hab (ha.eq_of_le h)
      · exact hab (hb.eq_of_le h).symm
  obtain ⟨p, hp⟩ := hstar
  have hleast : ∀ x : X, p ≤ x := by
    rcases hp.least_or_greatest with hl | hg
    · exact hl
    · exact absurd ((ha.eq_of_le (hg a)).trans (hb.eq_of_le (hg b)).symm) hab
  have hmax_ne : ∀ x : X, x ≠ p → IsMax x := fun x hx y hxy ↦ by
    have hy : y ≠ p := by
      rintro rfl
      exact hx (le_antisymm hxy (hleast x))
    exact (hp x y hx hy hxy).ge
  refine semiregularSpace_iff_common_upper_bounds.mpr fun x y H ↦ ?_
  by_cases hy : y = p
  · by_cases hx : x = y
    · exact hx.le
    have hxm : IsMax x := hmax_ne x (hy ▸ hx)
    have hx₀ : x₀ = y := by
      by_contra hne
      have hne' : x₀ ≠ p := hy ▸ hne
      exact hab (((hmax_ne x₀ hne').eq_of_le hxa).symm.trans
        ((hmax_ne x₀ hne').eq_of_le hxb))
    obtain ⟨w, hxw, haw⟩ := H a (hx₀ ▸ hxa)
    obtain ⟨w', hxw', hbw'⟩ := H b (hx₀ ▸ hxb)
    have hxa' : x = a := (hxm.eq_of_le hxw).trans (ha.eq_of_le haw).symm
    have hxb' : x = b := (hxm.eq_of_le hxw').trans (hb.eq_of_le hbw').symm
    exact absurd (hxa'.symm.trans hxb') hab
  · obtain ⟨w, hxw, hyw⟩ := H y le_rfl
    rw [(hmax_ne y hy).eq_of_le hyw]
    exact hxw

/-! ### Non-extremally-disconnected finite biconnected spaces are T₀ -/

/-- A two-point set `{s, t}` with `s ⤳ t` is preconnected. -/
private theorem isPreconnected_pair_of_specializes {s t : X} (h : s ⤳ t) :
    IsPreconnected ({s, t} : Set X) := by
  intro U V hU hV hcov ⟨x, hx, hxU⟩ ⟨y, hy, hyV⟩
  rcases hcov (mem_insert_of_mem s rfl) with htU | htV
  · have hsU : s ∈ U := h.mem_open hU htU
    rcases mem_insert_iff.mp hy with hy | hy
    · exact ⟨y, mem_insert_iff.mpr (Or.inl hy), hy ▸ hsU, hyV⟩
    · rw [mem_singleton_iff] at hy
      exact ⟨y, mem_insert_of_mem s (mem_singleton_iff.mpr hy), hy ▸ htU, hyV⟩
  · have hsV : s ∈ V := h.mem_open hV htV
    rcases mem_insert_iff.mp hx with hx | hx
    · exact ⟨x, mem_insert_iff.mpr (Or.inl hx), hxU, hx ▸ hsV⟩
    · rw [mem_singleton_iff] at hx
      exact ⟨x, mem_insert_of_mem s (mem_singleton_iff.mpr hx), hxU, hx ▸ htV⟩

/-- In a finite connected space, two disjoint nontrivial preconnected subsets refute
biconnectedness (by extending one maximally away from the other). -/
private theorem not_biconnected_of_disjoint_nontrivial [Finite X] [PreconnectedSpace X]
    {S T : Set X} (hS : IsPreconnected S) (hT : IsPreconnected T)
    (hSnt : S.Nontrivial) (hTnt : T.Nontrivial) (hd : Disjoint S T) :
    ¬BiconnectedSpace X := by
  classical
  cases nonempty_fintype X
  intro hbc
  let P : Finset X → Prop := fun A ↦
    S ⊆ (A : Set X) ∧ Disjoint (A : Set X) T ∧ IsPreconnected (A : Set X)
  let cands : Finset (Finset X) := Finset.univ.filter P
  have hSmem : S.toFinset ∈ cands := by
    simp only [cands, Finset.mem_filter, Finset.mem_univ, true_and, P, Set.coe_toFinset]
    exact ⟨Subset.rfl, hd, hS⟩
  obtain ⟨A, hAmem, hAmax⟩ := Finset.exists_max_image cands Finset.card ⟨S.toFinset, hSmem⟩
  obtain ⟨hSA, hAT, hAconn⟩ := (Finset.mem_filter.mp hAmem).2
  have hBconn : IsPreconnected (A : Set X)ᶜ := by
    by_contra hnot
    simp only [IsPreconnected, not_forall] at hnot
    obtain ⟨U, V, hU, hV, hcov, ⟨bU, hbU, hbUU⟩, ⟨bV, hbV, hbVV⟩, hdisj⟩ := hnot
    have hdisj' : Disjoint ((A : Set X)ᶜ ∩ U) ((A : Set X)ᶜ ∩ V) := by
      rw [Set.disjoint_iff_inter_eq_empty]
      ext z
      simp only [mem_inter_iff, mem_empty_iff_false, iff_false]
      rintro ⟨⟨hzA, hzU⟩, ⟨_, hzV⟩⟩
      exact hdisj ⟨z, hzA, hzU, hzV⟩
    have hTsub : T ⊆ (A : Set X)ᶜ := hAT.subset_compl_left
    have hTsplit : T ⊆ U ∨ T ⊆ V := by
      by_contra hsp
      push Not at hsp
      obtain ⟨h1, h2⟩ := hsp
      obtain ⟨t₁, ht₁T, ht₁U⟩ := Set.not_subset.mp h1
      obtain ⟨t₂, ht₂T, ht₂V⟩ := Set.not_subset.mp h2
      have ht₁V : t₁ ∈ V := (hcov (hTsub ht₁T)).resolve_left ht₁U
      have ht₂U : t₂ ∈ U := (hcov (hTsub ht₂T)).resolve_right ht₂V
      obtain ⟨z, hzT, hzU, hzV⟩ := hT U V hU hV (hTsub.trans hcov) ⟨t₂, ht₂T, ht₂U⟩ ⟨t₁, ht₁T, ht₁V⟩
      exact hdisj ⟨z, hTsub hzT, hzU, hzV⟩
    suffices hgrow : ∀ (W₁ W₂ : Set X), IsOpen W₁ → IsOpen W₂ →
        (A : Set X)ᶜ ⊆ W₁ ∪ W₂ → ((A : Set X)ᶜ ∩ W₂).Nonempty →
        Disjoint ((A : Set X)ᶜ ∩ W₁) ((A : Set X)ᶜ ∩ W₂) → T ⊆ W₁ → False by
      rcases hTsplit with hTU | hTV
      · exact hgrow U V hU hV hcov ⟨bV, hbV, hbVV⟩ hdisj' hTU
      · exact hgrow V U hV hU (by rwa [union_comm]) ⟨bU, hbU, hbUU⟩ hdisj'.symm hTV
    intro W₁ W₂ hW₁ hW₂ hcovW ⟨x₀, hx₀A, hx₀W₂⟩ hdisjW hTW₁
    let A' : Finset X := A ∪ ((A : Set X)ᶜ ∩ W₂).toFinset
    have hA'coe : (A' : Set X) = (A : Set X) ∪ ((A : Set X)ᶜ ∩ W₂) := by
      simp [A', Finset.coe_union, Set.coe_toFinset]
    have hA'conn : IsPreconnected (A' : Set X) := by
      intro U₁ V₁ hU₁ hV₁ hcov₁ ⟨y₁, hy₁, hy₁U₁⟩ ⟨y₂, hy₂, hy₂V₁⟩
      by_contra hsep
      have hsub₁ : (A : Set X) ⊆ (A' : Set X) := by rw [hA'coe]; exact subset_union_left
      have hAsplit : (A : Set X) ⊆ U₁ ∨ (A : Set X) ⊆ V₁ := by
        by_contra hsp
        push Not at hsp
        obtain ⟨h1, h2⟩ := hsp
        obtain ⟨a₁, ha₁A, ha₁U⟩ := Set.not_subset.mp h1
        obtain ⟨a₂, ha₂A, ha₂V⟩ := Set.not_subset.mp h2
        have ha₁V : a₁ ∈ V₁ := (hcov₁ (hsub₁ ha₁A)).resolve_left ha₁U
        have ha₂U : a₂ ∈ U₁ := (hcov₁ (hsub₁ ha₂A)).resolve_right ha₂V
        obtain ⟨z, hzA, hzU, hzV⟩ :=
          hAconn U₁ V₁ hU₁ hV₁ (hsub₁.trans hcov₁) ⟨a₂, ha₂A, ha₂U⟩ ⟨a₁, ha₁A, ha₁V⟩
        exact hsep ⟨z, hsub₁ hzA, hzU, hzV⟩
      suffices hcontra : ∀ (P₁ P₂ : Set X), IsOpen P₁ → IsOpen P₂ →
          (A' : Set X) ⊆ P₁ ∪ P₂ → (A : Set X) ⊆ P₁ →
          ((A' : Set X) ∩ P₂).Nonempty → ¬((A' : Set X) ∩ (P₁ ∩ P₂)).Nonempty → False by
        rcases hAsplit with hAU | hAV
        · exact hcontra U₁ V₁ hU₁ hV₁ hcov₁ hAU ⟨y₂, hy₂, hy₂V₁⟩ hsep
        · exact hcontra V₁ U₁ hV₁ hU₁ (by rwa [union_comm]) hAV ⟨y₁, hy₁, hy₁U₁⟩
            fun ⟨z, hz, hzV, hzU⟩ ↦ hsep ⟨z, hz, hzU, hzV⟩
      intro P₁ P₂ hP₁ hP₂ hcovP hAP₁ ⟨w, hwA', hwP₂⟩ hsepP
      have hdisjP : ∀ z ∈ (A' : Set X), z ∈ P₁ → z ∈ P₂ → False :=
        fun z hz h1 h2 ↦ hsepP ⟨z, hz, h1, h2⟩
      have hwB : w ∈ (A : Set X)ᶜ ∩ W₂ := by
        rw [hA'coe] at hwA'
        rcases hwA' with hwA | hwB
        · exact (hdisjP w (hsub₁ hwA) (hAP₁ hwA) hwP₂).elim
        · exact hwB
      have hcov_univ : (univ : Set X) ⊆ (P₁ ∪ W₁) ∪ (W₂ ∩ P₂) := by
        intro z _
        by_cases hzA : z ∈ (A : Set X)
        · exact Or.inl (Or.inl (hAP₁ hzA))
        · rcases hcovW hzA with hzW₁ | hzW₂
          · exact Or.inl (Or.inr hzW₁)
          · have hzA' : z ∈ (A' : Set X) := by rw [hA'coe]; exact Or.inr ⟨hzA, hzW₂⟩
            rcases hcovP hzA' with hzP₁ | hzP₂
            · exact Or.inl (Or.inl hzP₁)
            · exact Or.inr ⟨hzW₂, hzP₂⟩
      obtain ⟨s₀, hs₀⟩ := hSnt.nonempty
      have hne1 : (univ ∩ (P₁ ∪ W₁)).Nonempty :=
        ⟨s₀, trivial, Or.inl (hAP₁ (hSA hs₀))⟩
      have hne2 : (univ ∩ (W₂ ∩ P₂)).Nonempty :=
        ⟨w, trivial, hwB.2, hwP₂⟩
      obtain ⟨z, _, hz1, hzW₂, hzP₂⟩ :=
        isPreconnected_univ (P₁ ∪ W₁) (W₂ ∩ P₂) (hP₁.union hW₁) (hW₂.inter hP₂)
          hcov_univ hne1 hne2
      by_cases hzA : z ∈ (A : Set X)
      · exact hdisjP z (hsub₁ hzA) (hAP₁ hzA) hzP₂
      · rcases hz1 with hzP₁ | hzW₁
        · have hzA' : z ∈ (A' : Set X) := by rw [hA'coe]; exact Or.inr ⟨hzA, hzW₂⟩
          exact hdisjP z hzA' hzP₁ hzP₂
        · exact Set.disjoint_left.mp hdisjW ⟨hzA, hzW₁⟩ ⟨hzA, hzW₂⟩
    have hA'mem : A' ∈ cands := by
      simp only [cands, Finset.mem_filter, Finset.mem_univ, true_and, P]
      refine ⟨hA'coe ▸ hSA.trans subset_union_left, ?_, hA'conn⟩
      rw [hA'coe, Set.disjoint_union_left]
      exact ⟨hAT, Set.disjoint_left.mpr fun z hzB hzT ↦
        Set.disjoint_left.mp hdisjW ⟨hzB.1, hTW₁ hzT⟩ hzB⟩
    have hle : A'.card ≤ A.card := hAmax A' hA'mem
    have hx₀_not : x₀ ∉ A := hx₀A
    have hx₀_in : x₀ ∈ A' := Finset.mem_union_right A (Set.mem_toFinset.mpr ⟨hx₀A, hx₀W₂⟩)
    have hlt : A.card < A'.card :=
      Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr
        ⟨Finset.subset_union_left, fun h ↦ hx₀_not (h ▸ hx₀_in)⟩)
    omega
  have hpart := hbc.partition_subsingleton (A : Set X) (A : Set X)ᶜ hAconn hBconn
    disjoint_compl_right (union_compl_self _)
  rcases hpart with hAsub | hBsub
  · exact hSnt.not_subsingleton (hAsub.anti hSA)
  · exact hTnt.not_subsingleton (hBsub.anti hAT.subset_compl_left)

/-- Every finite biconnected space that is not extremally disconnected is T₀. -/
theorem t0Space_of_finite_biconnected_not_ed [Finite X] [hbc : BiconnectedSpace X]
    (hned : ¬ExtremallyDisconnected X) : T0Space X := by
  classical
  cases nonempty_fintype X
  let N : X → Set X := fun y ↦ {x | x ⤳ y}
  have hN_open : ∀ y : X, IsOpen (N y) := fun y ↦ by
    have heq : N y = ⋂ (U : {U : Set X // IsOpen U ∧ y ∈ U}), U.val := by
      ext x
      simp only [N, mem_ofPred_eq, mem_iInter, Subtype.forall]
      constructor
      · intro h U ⟨hU, hyU⟩
        exact h.mem_open hU hyU
      · intro h
        rw [specializes_iff_forall_open]
        exact fun U hU hyU ↦ h U ⟨hU, hyU⟩
    rw [heq]
    exact isOpen_iInter_of_finite fun U ↦ U.property.1
  have hcl_iff : ∀ (U : Set X) (y : X), y ∈ closure U ↔ ∃ u ∈ U, u ⤳ y := fun U y ↦ by
    constructor
    · intro hy
      obtain ⟨u, huy, huU⟩ := (mem_closure_iff.mp hy) (N y) (hN_open y) specializes_rfl
      exact ⟨u, huU, huy⟩
    · rintro ⟨u, huU, huy⟩
      exact huy.mem_closed isClosed_closure (subset_closure huU)
  let IsSpecMin : X → Prop := fun m ↦ ∀ z : X, z ⤳ m → m ⤳ z
  have hexists_min : ∀ y : X, ∃ m, IsSpecMin m ∧ m ⤳ y := fun y ↦ by
    let S : Finset X := Finset.univ.filter (fun x ↦ x ⤳ y)
    have hSne : S.Nonempty := ⟨y, Finset.mem_filter.mpr ⟨Finset.mem_univ _, specializes_rfl⟩⟩
    obtain ⟨m, hmS, hmin⟩ := Finset.exists_min_image S
      (fun x ↦ (Finset.univ.filter (fun w ↦ w ⤳ x)).card) hSne
    have hmy : m ⤳ y := (Finset.mem_filter.mp hmS).2
    refine ⟨m, fun z hzm ↦ ?_, hmy⟩
    have hzS : z ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hzm.trans hmy⟩
    have hsub : Finset.univ.filter (fun w ↦ w ⤳ z) ⊆ Finset.univ.filter (fun w ↦ w ⤳ m) :=
      fun w hw ↦ Finset.mem_filter.mpr ⟨Finset.mem_univ _,
        (Finset.mem_filter.mp hw).2.trans hzm⟩
    have heq := Finset.eq_of_subset_of_card_le hsub (hmin z hzS)
    have hm_in : m ∈ Finset.univ.filter (fun w ↦ w ⤳ z) := by
      rw [heq]
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, specializes_rfl⟩
    exact (Finset.mem_filter.mp hm_in).2
  have hnot_uniq : ¬∀ y a b : X, IsSpecMin a → IsSpecMin b → a ⤳ y → b ⤳ y → a ⤳ b := by
    intro huniq
    refine hned ⟨fun U hU ↦ ?_⟩
    rw [isOpen_iff_forall_mem_open]
    intro y hy
    refine ⟨N y, fun x hxy ↦ ?_, hN_open y, specializes_rfl⟩
    obtain ⟨u, huU, huy⟩ := (hcl_iff U y).mp hy
    obtain ⟨m₁, hm₁, hm₁u⟩ := hexists_min u
    obtain ⟨m₂, hm₂, hm₂x⟩ := hexists_min x
    have hm₁m₂ : m₁ ⤳ m₂ := huniq y m₁ m₂ hm₁ hm₂ (hm₁u.trans huy) (hm₂x.trans hxy)
    have hm₂m₁ : m₂ ⤳ m₁ := hm₂ m₁ hm₁m₂
    have hm₁U : m₁ ∈ U := hm₁u.mem_open hU huU
    have hm₂U : m₂ ∈ U := hm₂m₁.mem_open hU hm₁U
    exact (hcl_iff U x).mpr ⟨m₂, hm₂U, hm₂x⟩
  push Not at hnot_uniq
  obtain ⟨x₀, a, b, ha, hb, hax₀, hbx₀, hab⟩ := hnot_uniq
  have hba : ¬(b ⤳ a) := fun h ↦ hab (ha b h)
  have hne_ab : a ≠ b := fun h ↦ hab (h ▸ specializes_rfl)
  have hne_ax : a ≠ x₀ := fun h ↦ hba (h ▸ hbx₀)
  have hne_bx : b ≠ x₀ := fun h ↦ hab (h ▸ hax₀)
  by_contra hnt0
  rw [t0Space_iff_inseparable] at hnt0
  push Not at hnt0
  obtain ⟨u, v, huv, hne_uv⟩ := hnt0
  have huv_conn : IsPreconnected ({u, v} : Set X) :=
    isPreconnected_pair_of_specializes huv.specializes
  have hax_conn : IsPreconnected ({a, x₀} : Set X) := isPreconnected_pair_of_specializes hax₀
  have hbx_conn : IsPreconnected ({b, x₀} : Set X) := isPreconnected_pair_of_specializes hbx₀
  by_cases h1 : Disjoint ({u, v} : Set X) {a, x₀}
  · exact not_biconnected_of_disjoint_nontrivial huv_conn hax_conn
      ⟨u, mem_insert _ _, v, mem_insert_of_mem _ rfl, hne_uv⟩
      ⟨a, mem_insert _ _, x₀, mem_insert_of_mem _ rfl, hne_ax⟩ h1 hbc
  · by_cases h2 : Disjoint ({u, v} : Set X) {b, x₀}
    · exact not_biconnected_of_disjoint_nontrivial huv_conn hbx_conn
        ⟨u, mem_insert _ _, v, mem_insert_of_mem _ rfl, hne_uv⟩
        ⟨b, mem_insert _ _, x₀, mem_insert_of_mem _ rfl, hne_bx⟩ h2 hbc
    · have hw : ∃ w : X, w ≠ x₀ ∧ x₀ ⤳ w := by
        rw [Set.not_disjoint_iff] at h1 h2
        obtain ⟨z₁, hz₁uv, hz₁ax⟩ := h1
        obtain ⟨z₂, hz₂uv, hz₂bx⟩ := h2
        simp only [mem_insert_iff, mem_singleton_iff] at hz₁uv hz₁ax hz₂uv hz₂bx
        rcases hz₁ax with rfl | rfl
        · rcases hz₂bx with rfl | rfl
          · rcases hz₁uv with rfl | rfl <;> rcases hz₂uv with h | h
            · exact (hne_ab h.symm).elim
            · exact (hab (h ▸ huv.specializes)).elim
            · exact (hba (h ▸ huv.specializes)).elim
            · exact (hne_ab h.symm).elim
          · rcases hz₁uv with rfl | rfl <;> rcases hz₂uv with h | h
            · exact (hne_ax h.symm).elim
            · exact (hba (hbx₀.trans (h ▸ huv.symm.specializes))).elim
            · exact (hba (hbx₀.trans (h ▸ huv.specializes))).elim
            · exact (hne_ax h.symm).elim
        · rcases hz₁uv with rfl | rfl
          · exact ⟨v, hne_uv.symm, huv.specializes⟩
          · exact ⟨u, hne_uv, huv.symm.specializes⟩
      obtain ⟨w, hwx, hx₀w⟩ := hw
      have hwa : w ≠ a := fun h ↦ hba (hbx₀.trans (h ▸ hx₀w))
      have hwb : w ≠ b := fun h ↦ hab (hax₀.trans (h ▸ hx₀w))
      have hbw : b ⤳ w := hbx₀.trans hx₀w
      have hdisj : Disjoint ({a, x₀} : Set X) {b, w} := by
        refine Set.disjoint_left.mpr fun z hz1 hz2 ↦ ?_
        simp only [mem_insert_iff, mem_singleton_iff] at hz1 hz2
        rcases hz1 with rfl | rfl <;> rcases hz2 with h | h
        · exact hne_ab h
        · exact hwa h.symm
        · exact hne_bx h.symm
        · exact hwx h.symm
      exact not_biconnected_of_disjoint_nontrivial hax_conn
        (isPreconnected_pair_of_specializes hbw)
        ⟨a, mem_insert _ _, x₀, mem_insert_of_mem _ rfl, hne_ax⟩
        ⟨b, mem_insert _ _, w, mem_insert_of_mem _ rfl, hwb.symm⟩ hdisj hbc

end TopologyByExample.FiniteT0
