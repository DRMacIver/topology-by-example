/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.PairedSpace
public import TopologyByExample.Spaces.LayeredSpaces
import TopologyByExample.Theorems.Consolidated.HomogeneousED

/-!
# Pairs of points of a compact extremally disconnected space

Let `K` be a compact extremally disconnected Hausdorff space without isolated points and of weight
at most the continuum. By transfinite recursion we choose an involution `σ` of `K` such that for
each sequence `a` in `K` there is a free ultrafilter along which `a` converges to some point `z` and
`σ ∘ a` converges to `σ z`. The space of the orbits of `σ` is countably compact, sequentially
discrete and of the second category. It is strongly connected, as every space of pairs. We apply
this to the absolute of the Cantor space, where the space of pairs is separable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace Cardinal

namespace TopologyByExample

namespace PairedCompact

open LayerBases OpenProblems.Solutions.HomogeneousED

/-- Pairs chosen from sets that avoid small sets can be chosen pairwise disjoint. -/
theorem exists_disjoint_choice {ι Z : Type} {κ : Cardinal} (hκ : ℵ₀ < κ) (hι : #ι ≤ κ)
    (S : ι → Set (Z × Z)) (h : ∀ i, ∀ F : Set Z, #F < κ → ∃ p ∈ S i, p.1 ∉ F ∧ p.2 ∉ F) :
    ∃ f : ι → Z × Z, (∀ i, f i ∈ S i) ∧ ∀ i j, i ≠ j →
      Disjoint ({(f i).1, (f i).2} : Set Z) {(f j).1, (f j).2} := by
  classical
  obtain ⟨r, hr, hord⟩ := exists_ord_eq ι
  have hlt (i : ι) (g : ∀ j, r j i → Z × Z) : ∃ p ∈ S i, ∀ j hj,
      Disjoint ({p.1, p.2} : Set Z) {(g j hj).1, (g j hj).2} := by
    let F : Set Z := ⋃ j : {j // r j i}, {(g j.val j.property).1, (g j.val j.property).2}
    have hF : #F < κ := by
      have hs : #{j // r j i} < #ι := card_typein_lt (r := r) i hord
      refine (mk_iUnion_le_sum_mk.trans (sum_le_sum _ (fun _ ↦ ℵ₀) fun j ↦
        (toFinite _).countable.le_aleph0)).trans_lt ?_
      rw [sum_const']
      exact mul_lt_of_lt hκ.le (hs.trans_le hι) hκ
    obtain ⟨p, hp, h1, h2⟩ := h i F hF
    refine ⟨p, hp, fun j hj ↦ disjoint_left.2 fun z hz hz' ↦ ?_⟩
    have hzF : z ∈ F := mem_iUnion.2 ⟨⟨j, hj⟩, hz'⟩
    rcases hz with rfl | rfl
    exacts [h1 hzF, h2 hzF]
  choose c hcS hc using hlt
  let f : ι → Z × Z := hr.wf.fix c
  have hf (i : ι) : f i = c i fun j _ ↦ f j := hr.wf.fix_eq c i
  refine ⟨f, fun i ↦ hf i ▸ hcS i _, fun i j hij ↦ ?_⟩
  rcases trichotomous_of r i j with hr' | h' | hr'
  · have := hc j (fun j _ ↦ f j) i hr'
    rw [← hf j] at this
    exact this.symm
  · exact absurd h' hij
  · have := hc i (fun j _ ↦ f j) j hr'
    rwa [← hf i] at this

/-- The two members of each of a family of disjoint pairs are interchanged by an involution. -/
theorem exists_swap {ι Z : Type} {f : ι → Z × Z} (hf : ∀ i j, i ≠ j →
    Disjoint ({(f i).1, (f i).2} : Set Z) {(f j).1, (f j).2}) :
    ∃ σ : Z → Z, (∀ z, σ (σ z) = z) ∧ ∀ i, σ (f i).1 = (f i).2 := by
  classical
  have huniq {i j : ι} {z : Z} (hi : z = (f i).1 ∨ z = (f i).2) (hj : z = (f j).1 ∨ z = (f j).2) :
      i = j := by
    by_contra h
    exact disjoint_left.1 (hf i j h) hi hj
  let σ (z : Z) : Z := if h : ∃ i, z = (f i).1 ∨ z = (f i).2 then
    if z = (f h.choose).1 then (f h.choose).2 else (f h.choose).1 else z
  have h1 (i : ι) : σ (f i).1 = (f i).2 := by
    have h : ∃ j, (f i).1 = (f j).1 ∨ (f i).1 = (f j).2 := ⟨i, .inl rfl⟩
    have hi : h.choose = i := huniq h.choose_spec (.inl rfl)
    simp only [σ, dite_eq_left h, hi, ite_true]
  have h2 (i : ι) : σ (f i).2 = (f i).1 := by
    have h : ∃ j, (f i).2 = (f j).1 ∨ (f i).2 = (f j).2 := ⟨i, .inr rfl⟩
    have hi : h.choose = i := huniq h.choose_spec (.inr rfl)
    simp only [σ, dite_eq_left h, hi]
    split_ifs with h'
    exacts [h', rfl]
  refine ⟨σ, fun z ↦ ?_, h1⟩
  by_cases h : ∃ i, z = (f i).1 ∨ z = (f i).2
  · obtain ⟨i, rfl | rfl⟩ := h
    · rw [h1, h2]
    · rw [h2, h1]
  · have : σ z = z := dite_eq_right h
    rw [this, this]

variable (K : Type) [TopologicalSpace K] [Ground K]

variable {K} in
/-- Two injective sequences have limits outside a given small set along one free ultrafilter. -/
theorem exists_limits {a b : ℕ → K} (ha : Function.Injective a) (hb : Function.Injective b)
    {F : Set K} (hF : #F < 2 ^ 𝔠) : ∃ u : Ultrafilter ℕ, (u : Filter ℕ) ≤ cofinite ∧
      ∃ z w, Tendsto a u (𝓝 z) ∧ Tendsto b u (𝓝 w) ∧ z ∉ F ∧ w ∉ F := by
  have sub {c : ℕ → K} (hc : Function.Injective c) :
      ∃ k : ℕ → ℕ, Function.Injective k ∧ IsDiscreteSeq (c ∘ k) := by
    obtain ⟨d, hd, hdc⟩ := IsDiscreteSeq.exists_of_infinite (infinite_range_of_injective hc)
    choose k hk using hdc
    have : c ∘ k = d := funext hk
    exact ⟨k, fun m n h ↦ hd.injective (by rw [← hk, ← hk, h]), this ▸ hd⟩
  obtain ⟨k, hk, hak⟩ := sub ha
  obtain ⟨l, hl, hbl⟩ := sub (hb.comp hk)
  have hal : IsDiscreteSeq (a ∘ k ∘ l) := fun n ↦ by
    obtain ⟨U, hU, h⟩ := hak (l n)
    exact ⟨U, hU, fun m hm ↦ hl (h _ hm)⟩
  have hlim (c : ℕ → K) (u : Ultrafilter ℕ) : ∃ z, Tendsto c u (𝓝 z) := by
    obtain ⟨z, -, hz⟩ := isCompact_univ.ultrafilter_le_nhds (u.map c) (by simp)
    exact ⟨z, hz⟩
  choose A hA using hlim (a ∘ k ∘ l)
  choose B hB using hlim (b ∘ k ∘ l)
  have inj {c : ℕ → K} (hc : IsDiscreteSeq c) {C : Ultrafilter ℕ → K}
      (hC : ∀ u : Ultrafilter ℕ, Tendsto c u (𝓝 (C u))) : Function.Injective C := fun u v h ↦ by
    refine Ultrafilter.coe_le_coe.1 fun S hS ↦ ?_
    refine mem_of_mem_closure_image hc (hC u) ?_
    rw [h]
    exact mem_closure_image_of_tendsto (hC v) hS
  have hsmall : #(A ⁻¹' F ∪ B ⁻¹' F ∪ range (pure : ℕ → Ultrafilter ℕ) : Set (Ultrafilter ℕ)) <
      #(Ultrafilter ℕ) := by
    rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]
    have h0 : ℵ₀ ≤ 2 ^ 𝔠 := aleph0_le_continuum.trans (cantor _).le
    refine (mk_union_le _ _).trans_lt (add_lt_of_lt h0 ((mk_union_le _ _).trans_lt
      (add_lt_of_lt h0 ?_ ?_)) ?_)
    · exact (mk_preimage_of_injective _ _ (inj hal hA)).trans_lt hF
    · exact (mk_preimage_of_injective _ _ (inj hbl hB)).trans_lt hF
    · exact (countable_range _).le_aleph0.trans_lt (aleph0_lt_continuum.trans (cantor _))
  obtain ⟨u, hu⟩ : ∃ u, u ∉ A ⁻¹' F ∪ B ⁻¹' F ∪ range (pure : ℕ → Ultrafilter ℕ) := by
    by_contra! h
    rw [eq_univ_of_forall h, mk_univ] at hsmall
    exact hsmall.false
  simp only [mem_union, not_or] at hu
  have hfree : (u : Filter ℕ) ≤ cofinite := by
    rcases u.le_cofinite_or_eq_pure with h | ⟨n, h⟩
    exacts [h, absurd ⟨n, h.symm⟩ hu.2]
  refine ⟨u.map (k ∘ l), ?_, A u, B u, ?_, ?_, hu.1.1, hu.1.2⟩
  · exact (map_mono hfree).trans (hk.comp hl).tendsto_cofinite
  · exact hA u
  · exact hB u

theorem mk_eq : #K = 2 ^ 𝔠 := card_eq Ground.weight

/-- The involution that gives the pairs. -/
theorem exists_partner : ∃ σ : K → K, (∀ z, σ (σ z) = z) ∧
    ∀ a b : ℕ → K, Function.Injective a → Function.Injective b → ∃ u : Ultrafilter ℕ,
      (u : Filter ℕ) ≤ cofinite ∧ ∃ z, Tendsto a u (𝓝 z) ∧ Tendsto b u (𝓝 (σ z)) := by
  let ι := {c : (ℕ → K) × (ℕ → K) // Function.Injective c.1 ∧ Function.Injective c.2}
  have hc : #ι ≤ 2 ^ 𝔠 := by
    refine (mk_subtype_le _).trans ?_
    have h : #(ℕ → K) = 2 ^ 𝔠 := by
      rw [← power_def, mk_nat, mk_eq, ← power_mul, continuum_mul_aleph0]
    simp only [mk_prod, lift_id, h]
    rw [mul_eq_self (aleph0_le_continuum.trans (cantor _).le)]
  have hκ : ℵ₀ < 2 ^ 𝔠 := aleph0_lt_continuum.trans (cantor _)
  obtain ⟨f, hfS, hf⟩ := exists_disjoint_choice hκ hc
    (fun i : ι ↦ {p : K × K | ∃ u : Ultrafilter ℕ, (u : Filter ℕ) ≤ cofinite ∧
      Tendsto i.val.1 u (𝓝 p.1) ∧ Tendsto i.val.2 u (𝓝 p.2)}) fun i F hF ↦ by
        obtain ⟨u, hu, z, w, hz, hw, h1, h2⟩ := exists_limits i.property.1 i.property.2 hF
        exact ⟨(z, w), ⟨u, hu, hz, hw⟩, h1, h2⟩
  obtain ⟨σ, hσ, h⟩ := exists_swap hf
  refine ⟨σ, hσ, fun a b ha hb ↦ ?_⟩
  obtain ⟨u, hu, h1, h2⟩ := hfS ⟨(a, b), ha, hb⟩
  exact ⟨u, hu, _, h1, by rwa [h]⟩

theorem exists_injective_mem {U : Set K} (hU : IsOpen U) (hn : U.Nonempty) :
    ∃ a : ℕ → K, Function.Injective a ∧ ∀ n, a n ∈ U := by
  obtain ⟨x, hx⟩ := hn
  have := (infinite_of_mem_nhds x (hU.mem_nhds hx)).to_subtype
  exact ⟨fun n ↦ (Infinite.natEmbedding U n).val,
    Subtype.val_injective.comp (Infinite.natEmbedding U).injective, fun n ↦ Subtype.property _⟩

/-- The pairing of the space. -/
noncomputable def pairing : Pairing K where
  partner := (exists_partner K).choose
  partner_partner := (exists_partner K).choose_spec.1
  dense U V hU hV hUn hVn := by
    obtain ⟨x, hx⟩ := hUn
    obtain ⟨y, hy⟩ := hVn
    obtain ⟨A, ⟨hA, hAc⟩, hAU⟩ := (closed_nhds_basis x).mem_iff.1 (hU.mem_nhds hx)
    obtain ⟨B, ⟨hB, hBc⟩, hBV⟩ := (closed_nhds_basis y).mem_iff.1 (hV.mem_nhds hy)
    obtain ⟨a, ha, haA⟩ := exists_injective_mem K isOpen_interior
      ⟨x, mem_interior_iff_mem_nhds.2 hA⟩
    obtain ⟨b, hb, hbB⟩ := exists_injective_mem K isOpen_interior
      ⟨y, mem_interior_iff_mem_nhds.2 hB⟩
    obtain ⟨u, -, z, hz, hz'⟩ := (exists_partner K).choose_spec.2 a b ha hb
    exact ⟨z, hAU (hAc.mem_of_tendsto hz (.of_forall fun n ↦ interior_subset (haA n))),
      hBV (hBc.mem_of_tendsto hz' (.of_forall fun n ↦ interior_subset (hbB n)))⟩

variable {K}

/-- Along some free ultrafilter a sequence and the sequence of the partners of its terms converge to
a point and its partner. -/
theorem exists_limit (a : ℕ → K) : ∃ u : Ultrafilter ℕ, (u : Filter ℕ) ≤ cofinite ∧
    ∃ z, Tendsto a u (𝓝 z) ∧
      Tendsto (fun n ↦ (pairing K).partner (a n)) u (𝓝 ((pairing K).partner z)) := by
  have hinj : Function.Injective (pairing K).partner := fun x y h ↦ by
    rw [← (pairing K).partner_partner x, h, (pairing K).partner_partner]
  by_cases hr : (range a).Finite
  · obtain ⟨z, hz⟩ : ∃ z, (a ⁻¹' {z}).Infinite := by
      by_contra! h
      have := hr.biUnion (t := fun z ↦ a ⁻¹' {z}) fun z _ ↦ h z
      exact infinite_univ (this.subset fun n _ ↦ mem_biUnion (mem_range_self n) rfl)
    obtain ⟨u, hu⟩ : ∃ u : Ultrafilter ℕ, (u : Filter ℕ) ≤ cofinite ⊓ 𝓟 (a ⁻¹' {z}) := by
      have : (cofinite ⊓ 𝓟 (a ⁻¹' {z})).NeBot := cofinite_inf_principal_neBot_iff.2 hz
      exact Ultrafilter.exists_le _
    have hm : ∀ᶠ n in (u : Filter ℕ), a n = z := (hu.trans inf_le_right) (mem_principal_self _)
    refine ⟨u, hu.trans inf_le_left, z, tendsto_const_nhds.congr' ?_, tendsto_const_nhds.congr' ?_⟩
    · filter_upwards [hm] with n hn using hn.symm
    · filter_upwards [hm] with n hn
      rw [hn]
  · have : Infinite (range a) := Set.Infinite.to_subtype hr
    let e := Infinite.natEmbedding (range a)
    choose k hk using fun n ↦ (e n).property
    have hak : Function.Injective (a ∘ k) := fun m n h ↦
      e.injective (Subtype.ext ((hk m).symm.trans (h.trans (hk n))))
    obtain ⟨u, hu, z, hz, hz'⟩ := (exists_partner K).choose_spec.2 (a ∘ k)
      (fun n ↦ (pairing K).partner (a (k n))) hak (hinj.comp hak)
    exact ⟨u.map k, (map_mono hu).trans (Function.Injective.of_comp hak).tendsto_cofinite,
      z, hz, hz'⟩

theorem countablyCompactSpace : CountablyCompactSpace (Paired (pairing K)) := by
  refine isCountablyCompact_univ_iff.1 (isCountablyCompact_iff_seq_clusterPt.2 fun q _ ↦ ?_)
  choose a ha using fun n ↦ Paired.mk_surjective (q n)
  obtain ⟨u, hu, z, hz, hz'⟩ := exists_limit a
  refine ⟨Paired.mk _ z, mem_univ _, ?_⟩
  have ht : Tendsto q u (𝓝 (Paired.mk (pairing K) z)) := fun A hA ↦ by
    obtain ⟨U, hU, hq, hUA⟩ := Paired.mem_nhds_iff.1 hA
    have hq' := Paired.mk_mem_inside.1 hq
    change ∀ᶠ n in (u : Filter ℕ), q n ∈ A
    filter_upwards [hz (hU.mem_nhds hq'.1), hz' (hU.mem_nhds hq'.2)] with n h1 h2
    exact hUA (ha n ▸ Paired.mk_mem_inside.2 ⟨h1, h2⟩)
  exact ht.mapClusterPt.mono (hu.trans Nat.cofinite_eq_atTop.le)

theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace (Paired (pairing K)) := by
  refine ⟨fun u q hu ↦ ?_⟩
  let E : Set K := {z | Paired.mk (pairing K) z ≠ q ∧ ∃ n, Paired.mk _ z = u n}
  have key : ∀ U : Set K, IsOpen U → q ∈ Paired.inside (pairing K) U → (E \ U).Finite := by
    intro U hU hq
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hu ((Paired.isOpen_inside hU).mem_nhds hq))
    refine (((finite_lt_nat N).image u).preimage' (f := Paired.mk (pairing K)) fun r _ ↦ ?_).subset
      fun z hz ↦ ?_
    · obtain ⟨a, rfl⟩ := Paired.mk_surjective r
      refine (toFinite {a, (pairing K).partner a}).subset fun z hz ↦ ?_
      exact Paired.mk_eq_mk.1
        (show Paired.mk _ a = Paired.mk _ z from (mem_singleton_iff.1 hz).symm)
    · obtain ⟨⟨-, n, hn⟩, hzU⟩ := hz
      refine ⟨n, ?_, hn.symm⟩
      by_contra hn'
      exact hzU (hN n (not_lt.1 hn') z hn)
  obtain ⟨c, rfl⟩ := Paired.mk_surjective q
  have hE : E.Finite := by
    by_contra hE
    have : Infinite E := Set.Infinite.to_subtype hE
    let e := Infinite.natEmbedding E
    have he : Function.Injective fun n ↦ (e n).val := Subtype.val_injective.comp e.injective
    have hs : #({c, (pairing K).partner c} : Set K) < 2 ^ 𝔠 :=
      (toFinite _).countable.le_aleph0.trans_lt (aleph0_lt_continuum.trans (cantor _))
    obtain ⟨v, hv, z, -, hz, -, hzc, -⟩ := exists_limits he he hs
    obtain ⟨A, ⟨hA, hAc⟩, hAc'⟩ := (closed_nhds_basis z).mem_iff.1
      ((toFinite {c, (pairing K).partner c}).isClosed.isOpen_compl.mem_nhds hzc)
    have hf := key Aᶜ hAc.isOpen_compl (Paired.mk_mem_inside.2
      ⟨fun h ↦ hAc' h (.inl rfl), fun h ↦ hAc' h (.inr rfl)⟩)
    have hf' : {n | (e n).val ∈ A}.Finite :=
      (hf.preimage he.injOn).subset fun n hn ↦ ⟨(e n).property, fun h ↦ h hn⟩
    have h1 : ∀ᶠ n in (v : Filter ℕ), (e n).val ∈ A := hz hA
    have h2 : ∀ᶠ n in (v : Filter ℕ), (e n).val ∉ A := hv hf'.compl_mem_cofinite
    obtain ⟨n, h, h'⟩ := (h1.and h2).exists
    exact h' h
  have hq : Paired.mk (pairing K) c ∈ Paired.inside (pairing K) Eᶜ :=
    fun z hz hzE ↦ hzE.1 hz
  filter_upwards [hu ((Paired.isOpen_inside hE.isClosed.isOpen_compl).mem_nhds hq)] with n hn
  by_contra hne
  obtain ⟨z, hz⟩ := Paired.mk_surjective (u n)
  exact hn z hz ⟨hz ▸ hne, n, hz⟩

theorem not_isMeagre_univ : ¬IsMeagre (univ : Set (Paired (pairing K))) := fun h ↦ by
  obtain ⟨S, hS, hSc, hSu⟩ := isMeagre_iff_countable_union_isNowhereDense.1 h
  obtain ⟨N, hN⟩ : ∃ N : ℕ → Set (Paired (pairing K)),
      (∀ n, IsNowhereDense (N n)) ∧ ⋃ n, N n = Set.univ := by
    have hne : S.Nonempty := by
      by_contra h0
      rw [not_nonempty_iff_eq_empty.1 h0, sUnion_empty] at hSu
      exact (hSu (mem_univ (Paired.mk _ (Classical.arbitrary K)))).elim
    obtain ⟨N, rfl⟩ := hSc.exists_eq_range hne
    exact ⟨N, fun n ↦ hS _ (mem_range_self n), univ_subset_iff.1 (sUnion_range N ▸ hSu)⟩
  let T := {V : Set K // IsOpen V ∧ V.Nonempty}
  have step (n : ℕ) (V : T) : ∃ W : T, closure W.val ⊆ V.val ∧
      Disjoint (Paired.inside (pairing K) W.val) (N n) := by
    obtain ⟨V, hV, hVn⟩ := V
    obtain ⟨z, hz, hz'⟩ := (pairing K).dense V V hV hV hVn hVn
    have hd : ((Paired.inside (pairing K) V) \ closure (N n)).Nonempty := by
      by_contra h0
      have hsub := sdiff_eq_empty.1 (not_nonempty_iff_eq_empty.1 h0)
      have := interior_maximal hsub (Paired.isOpen_inside hV)
        (Paired.mk_mem_inside.2 ⟨hz, hz'⟩)
      rw [hN.1 n] at this
      exact this
    obtain ⟨q, hq, hqN⟩ := hd
    obtain ⟨U, hU, hqU, hUN⟩ := Paired.mem_nhds_iff.1
      ((isClosed_closure (s := N n)).isOpen_compl.mem_nhds hqN)
    obtain ⟨x, rfl⟩ := Paired.mk_surjective q
    obtain ⟨A, ⟨hA, hAc⟩, hAU⟩ := (closed_nhds_basis x).mem_iff.1
      ((hU.inter hV).mem_nhds ⟨hqU x rfl, hq x rfl⟩)
    have hW : closure (interior A) ⊆ U ∩ V := (hAc.closure_interior_subset).trans hAU
    refine ⟨⟨interior A, isOpen_interior, x, mem_interior_iff_mem_nhds.2 hA⟩,
      hW.trans inter_subset_right, disjoint_left.2 fun p hp hpN ↦ ?_⟩
    exact hUN (Paired.inside_mono ((subset_closure.trans hW).trans inter_subset_left) hp)
      (subset_closure hpN)
  choose W hWs hWd using step
  let V : ℕ → T := fun n ↦ Nat.rec ⟨univ, isOpen_univ, univ_nonempty⟩ (fun n V ↦ W n V) n
  have hanti : Antitone fun n ↦ (V n).val :=
    antitone_nat_of_succ_le fun n ↦ subset_closure.trans (hWs n (V n))
  have hp (n : ℕ) : ∃ z ∈ (V n).val, (pairing K).partner z ∈ (V n).val :=
    have hv := (V n).property
    (pairing K).dense _ _ hv.1 hv.1 hv.2 hv.2
  choose a ha ha' using hp
  obtain ⟨u, hu, z, hz, hz'⟩ := exists_limit a
  have hlarge (n : ℕ) : ∀ᶠ m in (u : Filter ℕ), n ≤ m :=
    (hu.trans Nat.cofinite_eq_atTop.le) (eventually_ge_atTop n)
  have hmem (n : ℕ) : Paired.mk (pairing K) z ∈ Paired.inside (pairing K) (V n).val := by
    refine Paired.mk_mem_inside.2 ⟨hWs n (V n) ?_, hWs n (V n) ?_⟩
    · refine mem_closure_of_tendsto hz ?_
      filter_upwards [hlarge (n + 1)] with m hm using hanti hm (ha m)
    · refine mem_closure_of_tendsto hz' ?_
      filter_upwards [hlarge (n + 1)] with m hm using hanti hm (ha' m)
  obtain ⟨n, hn⟩ := mem_iUnion.1 (hN.2 ▸ mem_univ (Paired.mk (pairing K) z))
  exact disjoint_left.1 (hWd n (V n)) (hmem (n + 1)) hn

theorem mk_pairs : #(Paired (pairing K)) = 2 ^ 𝔠 := by
  have h0 : ℵ₀ < 2 ^ 𝔠 := aleph0_lt_continuum.trans (cantor _)
  refine le_antisymm (mk_eq K ▸ mk_le_of_surjective Paired.mk_surjective) ?_
  by_contra! hlt
  have h : #K ≤ #(Paired (pairing K)) * ℵ₀ :=
    mk_le_mk_mul_of_mk_preimage_le (Paired.mk (pairing K)) fun q ↦ by
      obtain ⟨a, rfl⟩ := Paired.mk_surjective q
      refine ((toFinite {a, (pairing K).partner a}).subset fun z hz ↦ ?_).countable.le_aleph0
      exact Paired.mk_eq_mk.1
        (show Paired.mk _ a = Paired.mk _ z from (mem_singleton_iff.1 hz).symm)
  exact (h.trans_lt (mul_lt_of_lt h0.le hlt h0)).ne (mk_eq K)

theorem separableSpace [CountablePiWeight K] : SeparableSpace (Paired (pairing K)) := by
  obtain ⟨B, ⟨hB, hBr⟩, hBc⟩ := CountablePiWeight.out (X := K)
  have := hBc.to_subtype
  have h (b : B) : ∃ z ∈ b.val, (pairing K).partner z ∈ b.val :=
    have hb := hB _ b.property
    (pairing K).dense _ _ hb.1 hb.1 hb.2 hb.2
  choose z hz hz' using h
  refine ⟨range fun b ↦ Paired.mk _ (z b), countable_range _, dense_iff_inter_open.2 ?_⟩
  rintro A hA ⟨q, hq⟩
  obtain ⟨U, hU, hqU, hUA⟩ := hA q hq
  obtain ⟨b, hb, hbU⟩ := hBr U hU (Paired.nonempty_of_mem_inside hqU)
  exact ⟨_, hUA (Paired.mk_mem_inside.2 ⟨hbU (hz ⟨b, hb⟩), hbU (hz' ⟨b, hb⟩)⟩),
    mem_range_self _⟩

end PairedCompact

namespace PairedCantorAbsolute

open LayerBases PairedCompact

/-- The space of pairs of points of the absolute of the Cantor space. -/
abbrev Pairs := Paired (pairing CantorAbsolute)

instance : Nonempty Pairs := ⟨Paired.mk _ (Classical.arbitrary _)⟩

theorem mk_pairs : #Pairs = 2 ^ 𝔠 := PairedCompact.mk_pairs

instance : Nontrivial Pairs := by
  rw [← one_lt_iff_nontrivial, mk_pairs]
  exact one_lt_aleph0.trans (aleph0_lt_continuum.trans (cantor _))

instance countablyCompactSpace : CountablyCompactSpace Pairs := PairedCompact.countablyCompactSpace

instance sequentiallyDiscreteSpace : SequentiallyDiscreteSpace Pairs :=
  PairedCompact.sequentiallyDiscreteSpace

instance separableSpace : SeparableSpace Pairs := PairedCompact.separableSpace

theorem not_isMeagre_univ : ¬IsMeagre (univ : Set Pairs) := PairedCompact.not_isMeagre_univ

theorem not_t25Space : ¬T25Space Pairs := Paired.not_t25Space

end PairedCantorAbsolute

end TopologyByExample
