/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.CopyForm

/-!
# Copies of a poset on a large set of pairs

Let `κ` be a set which contains all pairs of its members and into which the power set of `ω₁`
injects. For instance, `κ` may be the set of all sets of hereditary size at most `ℵ₁` of a ground
model. A poset whose hereditary elements inject into `κ` has a copy whose conditions are pairs of
members of `κ`. The copy satisfies the isomorphism condition or is totally proper if the poset has
this property. For `κ = ω₂` this is `FarRelationRows.exists_copy`. The general form does not need
an assumption on the size of the power set of `ω₁`.

* `exists_copy_of_size`: the copy.
* `exists_large`: the hereditary elements of a set inject into `κ` if the set belongs to `H(l)` for
  some regular cardinal `l` such that `H(ω₂)` belongs to `H(l)`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PointProduct.FreeCopy

open TransitiveModel ProperIteration PartitionForcing NamedOrder RowHitting

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ x : ZFSet.{u}}

/-! ### The copy -/

/-- A set whose hereditary elements inject into `κ` is listed by a function on `κ`. -/
theorem exists_lists_of_size (hκ : κ ∈ V) (hxV : x ∈ V)
    (hi : HasInjectionIn V (tc ({x} : ZFSet.{u})) κ) : ∃ s ∈ V, Lists κ s x := by
  let D := tc ({x} : ZFSet.{u})
  have hD : D ∈ V := tc_mem (singleton_mem hxV)
  have hxD : x ∈ D := subset_tc _ (ZFSet.mem_singleton.mpr rfl)
  have hDx {y : ZFSet.{u}} (hy : y ∈ D) : y = x ∨ y ∈ tc x := by
    rcases mem_tc_iff.mp hy with h | ⟨z, hz, h⟩
    · exact .inl (ZFSet.mem_singleton.mp h)
    · exact .inr (ZFSet.mem_singleton.mp hz ▸ h)
  obtain ⟨s, hs, hsf, hso⟩ := hasSurjectionIn_of_hasInjectionIn hD hκ hxD hi
  have hr : ran s = D := by
    ext y
    rw [mem_ran]
    constructor
    · rintro ⟨ξ, h⟩
      exact (ZFSet.pair_mem_prod.mp (hsf.1 h)).2
    · intro hy
      obtain ⟨ξ, -, h⟩ := hso y hy
      exact ⟨ξ, h⟩
  refine ⟨s, hs, hr.symm ▸ hsf, hr ▸ hxD, ?_, ?_, ?_⟩ <;> rw [hr]
  · exact fun y hy z hz ↦ isTransitive_tc _ _ hy hz
  · exact fun y hy hne ↦ (exists_above hy).resolve_left fun h ↦ hne (ZFSet.mem_singleton.mp h)
  · intro y hy hxy
    have h1 := ZFSet.rank_lt_of_mem hxy
    rcases hDx hy with rfl | hy
    · exact lt_irrefl _ h1
    · exact lt_asymm h1 (rank_lt_of_mem_tc hy)

/-- The listing, the poset and the map are definable from the set of
conditions of the copy. -/
theorem definable_copy_data {Q : ForcingPoset V} {s : ZFSet.{u}} (hκ : κ ∈ V) (hs : s ∈ V)
    (L : Lists κ s (code Q)) {θ K₁ K₂ h : ZFSet.{u}} (H : IsoPair V θ K₁ K₂ h)
    (hK : coded s κ ∈ K₁) (hf : apply h (coded s κ) = coded s κ) :
    κ ∈ K₁ ∧ s ∈ K₁ ∧ code Q ∈ K₁ ∧ Q.one ∈ K₁ ∧
    (standsMap Q s κ ∈ K₁ ∧ apply h (standsMap Q s κ) = standsMap Q s κ) ∧
      (Q.P ∈ K₁ ∧ apply h Q.P = Q.P) ∧ Q.le ∈ K₁ ∧ apply h Q.le = Q.le := by
  let P := coded s κ
  have hPV : P ∈ V := coded_mem hκ hs
  have hθ := H.mem
  have hr := H.regular
  have hHt := heredCardLtIn_isTransitive hθ hr.1
  have hPH : P ∈ heredCardLtIn V θ := H.left.2.2.1 hK
  have hκP : κ ⊆ tc P := fun ξ hξ ↦ by
    have h1 := isTransitive_tc P _ (subset_tc _ (Lists.diag_mem_coded (s := s).mpr hξ))
    rw [ZFSet.pair] at h1
    exact isTransitive_tc P _ (h1 (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
  obtain ⟨-, μ, hμ, hi⟩ := (mem_heredCardLtIn hθ hr.1).mp hPH
  have hμV := trans hθ hμ
  have hsmall {a : ZFSet.{u}} (ha : a ∈ V) (h : a ⊆ tc P) : HasInjectionIn V a μ :=
    hasInjectionIn_trans ha (tc_mem hPV) hμV (hasInjectionIn_of_subset ha h) hi
  have hκH : κ ∈ heredCardLtIn V θ := (mem_heredCardLtIn hθ hr.1).mpr ⟨hκ, μ, hμ,
    hsmall (tc_mem hκ) (tc_subset_of_isTransitive hκP (isTransitive_tc P))⟩
  have hDH : ran s ∈ heredCardLtIn V θ := by
    have hD := ran_mem hs
    refine (mem_heredCardLtIn hθ hr.1).mpr ⟨hD, μ, hμ, hasInjectionIn_trans (tc_mem hD) hD hμV
      (hasInjectionIn_of_subset (tc_mem hD) (tc_subset_of_isTransitive (fun _ h ↦ h) L.closed))
        (hasInjectionIn_trans hD hκ hμV
          (hasInjectionIn_of_hasSurjectionIn hD hκ ⟨s, hs, L.func, fun y hy ↦ ?_⟩)
            (hsmall hκ hκP))⟩
    obtain ⟨ξ, h⟩ := mem_ran.mp hy
    exact ⟨ξ, (ZFSet.pair_mem_prod.mp (L.func.1 h)).1, h⟩
  have hsH : s ∈ heredCardLtIn V θ := subset_mem_heredCardLtIn_of_mem hθ hr.1 hs
    (prod_mem_heredCardLtIn hθ hr H.omega hκH hDH) L.func.1
  have hAH := hHt _ hDH L.poset_mem.1
  have hoH := hHt _ hAH Q.one_mem_P
  have h1 := mem_and_fixed H Lists.delta_kapF (ρ := fun _ ↦ P) (fun _ ↦ hK) (fun _ ↦ hf) hκH
    fun x ↦ L.kapF_iff
  have h2 := mem_and_fixed H Lists.delta_surF (ρ := fun | 0 => κ | _ => P)
    (fun i ↦ by rcases i with _ | i <;> [exact h1.1; exact hK])
    (fun i ↦ by rcases i with _ | i <;> [exact h1.2; exact hf]) hsH fun x ↦ L.surF_iff
  have h3 := mem_and_fixed H ((PureDelta0.mem_ran 0 1).and (PureDelta0.ball_ran 1
    (PureDelta0.mem 1 0).not)) (ρ := fun _ ↦ s) (fun _ ↦ h2.1) (fun _ ↦ h2.2) (hHt _ hDH L.root)
      fun x ↦ L.root_iff
  have h4 := mem_and_fixed H (PureDelta0.tagged_mem 0 0 1) (ρ := fun _ ↦ code Q) (fun _ ↦ h3.1)
    (fun _ ↦ h3.2) hAH fun x ↦ tag_mem_code.1
  have h5 := mem_and_fixed H (PureDelta0.tagged_mem 1 0 1) (ρ := fun _ ↦ code Q) (fun _ ↦ h3.1)
    (fun _ ↦ h3.2) (hHt _ hDH L.poset_mem.2) fun x ↦ tag_mem_code.2.1
  have h6 := mem_and_fixed H (PureDelta0.tagged_mem 2 0 1) (ρ := fun _ ↦ code Q) (fun _ ↦ h3.1)
    (fun _ ↦ h3.2) hoH fun x ↦ tag_mem_code.2.2
  refine ⟨h1.1, h2.1, h3.1, h6.1, mem_and_fixed H Lists.delta_mapF
    (ρ := fun | 0 => P | 1 => Q.P | 2 => κ | 3 => s | _ => Q.one)
    (fun i ↦ by rcases i with _ | _ | _ | _ | i <;> [exact hK; exact h4.1; exact h1.1; exact h2.1;
      exact h6.1])
    (fun i ↦ by rcases i with _ | _ | _ | _ | i <;> [exact hf; exact h4.2; exact h1.2; exact h2.2;
      exact h6.2]) ?_ fun x ↦ Lists.mapF_iff, h4, h5⟩
  exact subset_mem_heredCardLtIn_of_mem hθ hr.1 (standsMap_mem hκ hs)
    (prod_mem_heredCardLtIn hθ hr H.omega hPH hAH) L.isFunc_standsMap.1

/-- The poset and the map are definable from the set of conditions of the copy. -/
theorem definable_copy {Q : ForcingPoset V} {s : ZFSet.{u}} (hκ : κ ∈ V) (hs : s ∈ V)
    (L : Lists κ s (code Q)) {θ K₁ K₂ h : ZFSet.{u}} (H : IsoPair V θ K₁ K₂ h)
    (hK : coded s κ ∈ K₁) (hf : apply h (coded s κ) = coded s κ) :
    (standsMap Q s κ ∈ K₁ ∧ apply h (standsMap Q s κ) = standsMap Q s κ) ∧
      (Q.P ∈ K₁ ∧ apply h Q.P = Q.P) ∧ Q.le ∈ K₁ ∧ apply h Q.le = Q.le :=
  (definable_copy_data hκ hs L H hK hf).2.2.2.2

/-- **Copies on pairs.** A poset whose hereditary elements inject into `κ` has a copy whose
conditions are pairs of members of `κ`. The copy inherits the isomorphism condition and total
properness. -/
theorem exists_copy_of_size (hκ : κ ∈ V) (Q : ForcingPoset V)
    (hQ : HasInjectionIn V (tc ({code Q} : ZFSet.{u})) κ) :
    ∃ r ∈ V, IsOrderOn (pairs κ) r ∧ FarRelationRows.CopyF V r Q.P Q.le := by
  obtain ⟨s, hs, L⟩ := exists_lists_of_size hκ (code_mem Q) hQ
  have C := L.isCopy hκ hs
  have hP : (orderPoset (pairs_mem hκ) (codedOrder_mem hκ hs) L.isOrderOn).P = coded s κ := by
    ext a
    rw [mem_orderPoset, L.mem_codedOrder]
    exact ⟨fun h ↦ h.2.1, fun h ↦ ⟨(ZFSet.mem_sep.mp h).1, h, h,
      Q.le_refl _ (apply_mem_codomain L.isFunc_standsMap h)⟩⟩
  refine ⟨_, codedOrder_mem hκ hs, L.isOrderOn, (FarRelationRows.copyF_iff (pairs_mem hκ)
    (codedOrder_mem hκ hs) L.isOrderOn Q).mpr ⟨⟨_, C⟩, C.transfersPic ?_,
      fun h ↦ FarRelationRows.totallyProper_of_copy C h ?_⟩⟩ <;>
  · rw [hP]
    exact fun θ K₁ K₂ h H _ h2 _ h3 _ ↦ definable_copy hκ hs L H h2 h3

/-! ### Sizes -/

/-- If the power set of `ω₁` injects into `κ`, then the small sets inject into `κ`. -/
theorem small_inject (hκ : κ ∈ V) (hpair : ∀ a ∈ κ, ∀ b ∈ κ, ZFSet.pair a b ∈ κ)
    (hpw : HasInjectionIn V (powersetIn V (aleph1In V)) κ) :
    HasInjectionIn V (PartitionForcing.Small V) κ := by
  have h1 := aleph1In_mem (M := V)
  have h11 := prod_mem h1 h1
  have htc := definable_tc (V := V)
  have htm : ∀ x ∈ V, tc x ∈ V := fun _ ↦ tc_mem
  have hinj := definable_isInjection (V := V)
  have hpow {X : ZFSet.{u}} (hX : X ∈ V) (h : HasInjectionIn V X (aleph1In V)) :
      HasInjectionIn V (powersetIn V X) κ :=
    hasInjectionIn_trans (powersetIn_mem hX) (powersetIn_mem h1) hκ
      (hasInjectionIn_powersetIn_of_hasInjectionIn hX h1 h) hpw
  have hA := powersetIn_mem h11
  have hB := powersetIn_mem h1
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable (P := Code V) small_mem
    (prod_mem hA hB) (by unfold Code; zfdef [htc, htm, hinj]) (fun x hx ↦ by
      obtain ⟨e, he, hei⟩ := small_size hx
      have hxV := trans small_mem hx
      have htx := tc_mem hxV
      have hr : ZFSet.pairSep (fun ξ η ↦ ∃ y ∈ tc x, ∃ z ∈ y, ZFSet.pair z ξ ∈ e ∧
          ZFSet.pair y η ∈ e) (aleph1In V) (aleph1In V) ∈ V := pairSep_mem (by zfdef) h1 h1
      have hm : ZFSet.sep (fun ξ ↦ ∃ y ∈ x, ZFSet.pair y ξ ∈ e) (aleph1In V) ∈ V :=
        sep_mem_of_definable (by zfdef) h1
      refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn h11).mpr ⟨hr, ?_⟩,
        (mem_powersetIn h1).mpr ⟨hm, ZFSet.sep_subset⟩⟩, e, he, hei, _, hr, _, hm, rfl, ?_, ?_⟩
      · intro z hz
        obtain ⟨ξ, hξ, η, hη, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩
      · intro ξ hξ η hη
        rw [ZFSet.mem_pairSep]
        constructor
        · rintro ⟨_, -, _, -, h, h'⟩
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
          exact h'
        · exact fun h ↦ ⟨ξ, hξ, η, hη, rfl, h⟩
      · exact fun ξ hξ ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hξ, h⟩⟩)
  have hi : HasInjectionIn V (PartitionForcing.Small V) (ZFSet.prod (powersetIn V
      (ZFSet.prod (aleph1In V) (aleph1In V))) (powersetIn V (aleph1In V))) := by
    refine ⟨F, hF, hFf, fun x hx x' hx' c hc h h' ↦ ?_⟩
    have hn := isFunction_of_isFunc hFf
    have hs := hFs x hx
    have hs' := hFs x' hx'
    rw [apply_eq_of_mem hn h] at hs
    rw [apply_eq_of_mem hn h'] at hs'
    exact ZFSet.ext fun _ ↦ ⟨fun h ↦ hs.subset hs' h, fun h ↦ hs'.subset hs h⟩
  refine hasInjectionIn_trans small_mem (prod_mem hA hB) hκ hi
    (hasInjectionIn_trans (prod_mem hA hB) (prod_mem hκ hκ) hκ
      (hasInjectionIn_prod_map hA hB hκ hκ (hpow h11 ?_) hpw)
        (hasInjectionIn_of_subset (prod_mem hκ hκ) fun z hz ↦ ?_))
  · exact hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
  · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    exact hpair a ha b hb

/-- **A large set of sets which inject into `κ`.** For some regular uncountable cardinal `l` the set
of all small sets belongs to `H(l)`, and the hereditary elements of each member of `H(l)` inject
into `κ`. -/
theorem exists_large (hκ : κ ∈ V) (hpair : ∀ a ∈ κ, ∀ b ∈ κ, ZFSet.pair a b ∈ κ)
    (hpw : HasInjectionIn V (powersetIn V (aleph1In V)) κ) :
    ∃ l ∈ V, IsRegularCardinalIn V l ∧ ZFSet.omega ∈ l ∧
      PartitionForcing.Small V ∈ heredCardLtIn V l ∧
        ∀ x ∈ heredCardLtIn V l, HasInjectionIn V (tc x) κ := by
  have h1 := aleph1In_mem (M := V)
  have hS := small_mem (V := V)
  let ν := cardIn V κ
  have hν : ν ∈ V := cardIn_mem hκ
  have hνc : IsCardinalIn V ν := isCardinalIn_cardIn hκ
  have hκν : HasInjectionIn V κ ν := hasInjectionIn_cardIn hκ
  have hνκ : HasInjectionIn V ν κ := by
    obtain ⟨θ, hθ, hθo, f, hf, hfb⟩ := exists_hasBijectionIn_ordinal hκ
    have hsub := cardIn_le_of_hasInjectionIn hκ hθ hθo
      (hasInjectionIn_of_hasSurjectionIn hκ hθ ⟨f, hf, hfb.1.1, fun y hy ↦ hfb.2.2 y hy⟩)
    exact hasInjectionIn_trans hν hθ hκ (hasInjectionIn_of_subset hν hsub) ⟨f, hf, hfb.1⟩
  have hSν := hasInjectionIn_trans hS hκ hν (small_inject hκ hpair hpw) hκν
  have h1ν : aleph1In V ⊆ ν := by
    have hi : HasInjectionIn V (aleph1In V) ν := by
      refine hasInjectionIn_trans h1 hS hν (hasInjectionIn_of_subset h1 fun α hα ↦ ?_) hSν
      exact ordinal_mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In
        (isOrdinal_aleph2In.isTransitive.mem_trans hα aleph1In_mem_aleph2In)
    rcases hνc.1.mem_trichotomous (isOrdinal_aleph1In (M := V)) with h | h | h
    · exact (isCardinalIn_aleph1In.2 ν h hi).elim
    · exact h ▸ fun _ h ↦ h
    · exact hνc.1.isTransitive _ h
  obtain ⟨hr, hω⟩ := isRegularCardinalIn_cardSuccIn hν hνc
    ((omega_subset_alephNatIn 1).trans h1ν)
  have hl := cardSuccIn_mem (M := V) hν
  have hνl := mem_cardSuccIn_of_isOrdinal hν hνc.1
  refine ⟨_, hl, hr, hω, mem_heredCardLtIn_of_subset hl hr hω hS (fun x hx ↦ ?_) ⟨_, hνl, hSν⟩,
    fun x hx ↦ ?_⟩
  · obtain ⟨e, he, hei⟩ := small_size hx
    have hxV := trans hS hx
    exact (mem_heredCardLtIn hl hr.1).mpr ⟨hxV, ν, hνl, hasInjectionIn_trans (tc_mem hxV) h1 hν
      ⟨e, he, hei⟩ (hasInjectionIn_of_subset h1 h1ν)⟩
  · obtain ⟨hxV, μ, hμ, hi⟩ := (mem_heredCardLtIn hl hr.1).mp hx
    have hμV := trans hl hμ
    exact hasInjectionIn_trans (tc_mem hxV) hμV hκ hi
      (hasInjectionIn_trans hμV hν hκ (hasInjectionIn_of_mem_cardSuccIn hν hμ) hνκ)

/-- A listing of a forcing is small as soon as its set of conditions is small. -/
theorem tc_injection {l : ZFSet.{u}} (hl : l ∈ V) (hr : IsRegularCardinalIn V l)
    (hω : ZFSet.omega ∈ l) (hlt : ∀ x ∈ heredCardLtIn V l, HasInjectionIn V (tc x) κ)
    {Q : ForcingPoset V} (hP : Q.P ∈ heredCardLtIn V l) :
    HasInjectionIn V (tc ({code Q} : ZFSet.{u})) κ := by
  have hle : Q.le ∈ heredCardLtIn V l := subset_mem_heredCardLtIn_of_mem hl hr.1
    Q.le_mem (prod_mem_heredCardLtIn hl hr hω hP hP) Q.le_subset
  have ho := heredCardLtIn_isTransitive hl hr.1 _ hP Q.one_mem_P
  have hn (n : ℕ) : zfNat.{u} n ∈ heredCardLtIn V l :=
    heredCardLtIn_isTransitive hl hr.1 _ (omega_mem_heredCardLtIn hl hr.1 hω) (zfNat_mem_omega n)
  have hp {a b : ZFSet.{u}} (ha : a ∈ heredCardLtIn V l) (hb : b ∈ heredCardLtIn V l) :
      ZFSet.pair a b ∈ heredCardLtIn V l := pair_mem_heredCardLtIn hl hr hω ha hb
  exact hlt _ (singleton_mem_heredCardLtIn hl hr hω (insert_mem_heredCardLtIn hl hr hω
    (hp (hn 0) hP) (insert_mem_heredCardLtIn hl hr hω (hp (hn 1) hle)
      (singleton_mem_heredCardLtIn hl hr hω (hp (hn 2) ho)))))

end TopologyByExample.Forcing.PointProduct.FreeCopy
