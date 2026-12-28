/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
import Mathlib.SetTheory.Cardinal.Cofinality.Basic
import Mathlib.SetTheory.Cardinal.Pigeonhole
import Mathlib.Topology.ExtremallyDisconnected
import TopologyByExample.Spaces.StoneCechNaturals
import TopologyByExample.Theorems.SparseTwin007

/-!
# A point of `ℕ*` that forces `βℕ` into all compactifications

There is a free ultrafilter `p` on `ℕ` such that every Hausdorff compactification of the subspace
`ℕ ∪ {p}` of `βℕ` contains a copy of `βℕ`. This is a theorem of Dow and Zhou.

Extend a sequence that is dense in the Cantor cube `2^𝔠` to a map `f` from `βℕ`. It maps `ℕ*` onto
the cube, and there is a closed subset `S` of `ℕ*` that is minimal with this property. Every point
`p` of `S` works. For let `g` be the map from `βℕ` to a compactification `K` of `ℕ ∪ {p}`. For each
coordinate `ξ` the point `g p` has an open neighbourhood `U ξ` that is disjoint from a neighbourhood
of the image of the clopen set of points `u` with `f u ξ ≠ f p ξ`. By minimality, `g` maps to `U ξ`
all points `u` of `S` for which `f u` agrees with a certain point on a finite set `I ξ`, and this
set must contain `ξ`. There is a set `H` of `𝔠` coordinates such that `ξ` is the only member of `H`
in `I ξ`, and the finite conditions for `ξ ∈ H` are contained in one point `d` of the cube. On the
set of points `u` of `S` for which `f u` agrees with `d` outside `H`, the restriction of `f u` to
`H` only depends on `g u` and is an arbitrary point of `2^H`. As `βℕ` is projective and embeds in
`2^H`, it embeds in `K`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.IrreduciblePoints

/-- The index set of the cube. -/
abbrev I : Type := ℕ → Bool

/-- The Cantor cube of weight `𝔠`. -/
abbrev Q : Type := I → Bool

theorem mk_I : #I = 𝔠 := by simp [I]

instance : PerfectSpace Q := perfectSpace_pi_of_infinite

theorem exists_seq : ∃ D : ℕ → Q, DenseRange D := by
  have : TopologicalSpace.SeparableSpace Q :=
    OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective id fun _ _ h ↦ h
  exact TopologicalSpace.exists_dense_seq Q

/-- Every point of the cube is the limit of a dense sequence along a free ultrafilter. -/
theorem exists_free {D : ℕ → Q} (hD : DenseRange D) (y : Q) :
    ∃ u : BetaNatRemainder, Ultrafilter.extend D u.val = y := by
  have : NeBot (comap D (𝓝 y) ⊓ cofinite) := by
    refine inf_neBot_iff.mpr fun s hs s' hs' ↦ ?_
    obtain ⟨U, hU, hUs⟩ := mem_comap.mp hs
    obtain ⟨V, hVU, hV, hy⟩ := mem_nhds_iff.mp hU
    have hd : Dense (range D \ D '' s'ᶜ) := hD.sdiff_finite ((mem_cofinite.mp hs').image D)
    obtain ⟨_, hz, ⟨n, rfl⟩, hn⟩ := hd.inter_open_nonempty V hV ⟨y, hy⟩
    exact ⟨n, hUs (hVU hz), by_contra fun h ↦ hn (mem_image_of_mem D h)⟩
  let u := Ultrafilter.of (comap D (𝓝 y) ⊓ cofinite)
  have hu : (u : Filter ℕ) ≤ comap D (𝓝 y) ⊓ cofinite := Ultrafilter.of_le _
  exact ⟨⟨u, hu.trans inf_le_right⟩, ultrafilter_extend_eq_iff.mpr
    (map_le_iff_le_comap.mpr (hu.trans inf_le_left))⟩

/-- If finite sets are assigned to the indices, then some set of `𝔠` indices with the same value of
a function to a countable type is free. -/
theorem exists_free_set (A : I → Finset I) (m : I → ℕ) :
    ∃ (H : Set I) (k : ℕ), 𝔠 ≤ #H ∧ (∀ ξ ∈ H, m ξ = k) ∧ ∀ ξ ∈ H, ∀ η ∈ H, η ∈ A ξ → η = ξ := by
  classical
  have hn (ξ : I) : ∃ n, ∀ η ∈ A ξ, η ≠ ξ → ∃ i < n, η i ≠ ξ i := by
    have h (η : I) : ∃ i, η ≠ ξ → η i ≠ ξ i := by
      by_cases h : η = ξ
      · exact ⟨0, fun h' ↦ absurd h h'⟩
      · obtain ⟨i, hi⟩ := Function.ne_iff.mp h
        exact ⟨i, fun _ ↦ hi⟩
    choose i hi using h
    exact ⟨(A ξ).sup i + 1, fun η hη h ↦ ⟨i η, Nat.lt_succ_of_le (Finset.le_sup hη), hi η h⟩⟩
  choose n hn using hn
  let c (ξ : I) : ℕ × Σ n, Fin n → Bool := (m ξ, ⟨n ξ, fun i ↦ ξ i⟩)
  obtain ⟨⟨k, l, s⟩, hs⟩ := infinite_pigeonhole c (mk_I ▸ aleph0_le_continuum) (by
    rw [mk_I]
    refine mk_le_aleph0.trans_lt ?_
    rw [← two_power_aleph0]
    exact lt_cof_ord_power le_rfl one_lt_two)
  refine ⟨c ⁻¹' {(k, ⟨l, s⟩)}, k, (hs.trans mk_I).ge, fun ξ hξ ↦ congrArg Prod.fst hξ,
    fun ξ hξ η hη hA ↦ by_contra fun hne ↦ ?_⟩
  obtain ⟨i, hi, h⟩ := hn ξ η hA hne
  have he : (⟨n η, fun i ↦ η i⟩ : Σ n, Fin n → Bool) = ⟨n ξ, fun i ↦ ξ i⟩ :=
    congrArg Prod.snd ((show c η = _ from hη).trans (show c ξ = _ from hξ).symm)
  have key : ∀ {a b : Σ n, Fin n → Bool}, a = b → ∀ i (ha : i < a.1) (hb : i < b.1),
      a.2 ⟨i, ha⟩ = b.2 ⟨i, hb⟩ := by
    rintro a _ rfl i _ _
    rfl
  exact h (key he i ((congrArg Sigma.fst he).symm ▸ hi) hi)

/-- The space `βℕ` embeds in every space that is related in the following way to a compact space
which maps onto a cube with at least `𝔠` factors. -/
theorem containsBetaNat_of_cube {E K H : Type} [TopologicalSpace E] [CompactSpace E] [T2Space E]
    [TopologicalSpace K] [T2Space K] (hH : 𝔠 ≤ #H) {ψ : E → H → Bool} (hψ : Continuous ψ)
    (hs : Function.Surjective ψ) {g : E → K} (hg : Continuous g)
    (h : ∀ x y, g x = g y → ψ x = ψ y) : ContainsBetaNat K := by
  classical
  have hc : #(Set ℕ) ≤ #H := by simpa using hH
  obtain ⟨r, hr⟩ : ∃ r : H → Set ℕ, Function.Surjective r := by
    obtain ⟨i⟩ := hc
    exact ⟨Function.invFun i, Function.invFun_surjective i.injective⟩
  let j (u : Ultrafilter ℕ) (ξ : H) : Bool := decide (r ξ ∈ u)
  have hj : Continuous j := by
    refine continuous_pi fun ξ ↦ continuous_bool_rng true |>.mpr ?_
    have he : (fun u ↦ j u ξ) ⁻¹' {true} = {u | r ξ ∈ u} := by
      ext u
      exact decide_eq_true_iff
    rw [he]
    exact ⟨ultrafilter_isClosed_basic _, ultrafilter_isOpen_basic _⟩
  have hji : Function.Injective j := fun u v he ↦ Ultrafilter.ext fun s ↦ by
    obtain ⟨ξ, rfl⟩ := hr s
    exact decide_eq_decide.mp (congrFun he ξ)
  let Y : Type := {q : E × Ultrafilter ℕ // ψ q.1 = j q.2}
  have hY : IsClosed {q : E × Ultrafilter ℕ | ψ q.1 = j q.2} :=
    isClosed_eq (hψ.comp continuous_fst) (hj.comp continuous_snd)
  have : CompactSpace Y := isCompact_iff_compactSpace.mp hY.isCompact
  obtain ⟨l, hl, hl'⟩ := projective_ultrafilter ℕ (f := id)
    (g := fun q : Y ↦ q.val.2) continuous_id (continuous_snd.comp continuous_subtypeVal) fun u ↦ by
      obtain ⟨x, hx⟩ := hs (j u)
      exact ⟨⟨(x, u), hx⟩, rfl⟩
  have hgl : Continuous fun u ↦ g (l u).val.1 :=
    hg.comp (continuous_fst.comp (continuous_subtypeVal.comp hl))
  refine ⟨⟨_, (hgl.isClosedEmbedding fun u v he ↦ hji ?_).isEmbedding⟩⟩
  have hu (u : Ultrafilter ℕ) : ψ (l u).val.1 = j u :=
    (l u).prop.trans (congrArg j (congrFun hl' u))
  rw [← hu u, ← hu v]
  exact h _ _ he

/-- There is a free ultrafilter `p` such that every Hausdorff compactification of `ℕ ∪ {p}` contains
a copy of `βℕ`. -/
public theorem op1694 : Opit1SetTheoretic.HartVanMillPointEveryCompactificationContainsBetaNat := by
  classical
  obtain ⟨D, hD⟩ := exists_seq
  let f : Ultrafilter ℕ → Q := Ultrafilter.extend D
  have hf : Continuous f := continuous_ultrafilter_extend D
  have hcomp : CompactSpace BetaNatRemainder := by
    refine isCompact_iff_compactSpace.mp
      (IsClosed.isCompact (s := {u : Ultrafilter ℕ | SetTheory.IsFreeUltrafilter u}) ?_)
    have : {u : Ultrafilter ℕ | SetTheory.IsFreeUltrafilter u} =
        ⋂ a : ℕ, {u : Ultrafilter ℕ | ({a}ᶜ : Set ℕ) ∈ u} := by
      ext u
      simp only [SetTheory.IsFreeUltrafilter, le_cofinite_iff_compl_singleton_mem,
        mem_ofPred_eq, mem_iInter]
      rfl
    rw [this]
    exact isClosed_iInter fun a ↦ ultrafilter_isClosed_basic _
  obtain ⟨S, hS, hSs, hSm⟩ := exists_compact_surjective_zorn_subset
    (X := fun u : BetaNatRemainder ↦ f u.val) (hf.comp continuous_subtypeVal)
    (fun y ↦ exists_free hD y)
  obtain ⟨p, hpS, -⟩ : (fun _ ↦ false : Q) ∈ (fun u : BetaNatRemainder ↦ f u.val) '' S :=
    hSs ▸ mem_univ _
  refine ⟨p, fun K _ e _ _ he _ ↦ ?_⟩
  let ι (n : ℕ) : {u : Ultrafilter ℕ // (∃ n : ℕ, u = pure n) ∨ u = p.val} :=
    ⟨pure n, .inl ⟨n, rfl⟩⟩
  let g : Ultrafilter ℕ → K := Ultrafilter.extend (e ∘ ι)
  have hg : Continuous g := continuous_ultrafilter_extend _
  let p' : {u : Ultrafilter ℕ // (∃ n : ℕ, u = pure n) ∨ u = p.val} := ⟨p.val, .inr rfl⟩
  have hgp (q : Ultrafilter ℕ) : g q = e p' ↔ q = p.val := by
    have h₁ : g q = e p' ↔ Tendsto (e ∘ ι) q (𝓝 (e p')) := ultrafilter_extend_eq_iff
    rw [h₁, ← he.tendsto_nhds_iff, tendsto_subtype_rng]
    refine ⟨fun h ↦ tendsto_nhds_unique (Ultrafilter.tendsto_pure_self q) h, ?_⟩
    rintro rfl
    exact Ultrafilter.tendsto_pure_self _
  -- The neighbourhoods of the point.
  let B (ξ : I) : Set (Ultrafilter ℕ) := {u | f u ξ ≠ f p.val ξ}
  have hB (ξ : I) : IsClosed (B ξ) := by
    have h : Continuous fun u ↦ f u ξ := (continuous_apply ξ).comp hf
    exact (isOpen_discrete ({f p.val ξ} : Set Bool)).preimage h |>.isClosed_compl
  have hsep (ξ : I) : SeparatedNhds {g p.val} (g '' B ξ) := by
    refine SeparatedNhds.of_isCompact_isCompact isCompact_singleton
      ((hB ξ).isCompact.image hg) (disjoint_singleton_left.mpr ?_)
    rintro ⟨q, hq, h⟩
    exact hq (by rw [(hgp q).mp (h.trans ((hgp p.val).mpr rfl))])
  choose U V hU hV hpU hBV hUV using hsep
  -- The finite conditions given by minimality.
  have hmin (ξ : I) : ∃ (A : Finset I) (z : Q),
      ∀ u ∈ S, (∀ i ∈ A, f u.val i = z i) → g u.val ∈ U ξ := by
    let E₀ : Set S := {u | g u.val.val ∈ U ξ}ᶜ
    have hE₀ : IsClosed E₀ := ((hU ξ).preimage
      (hg.comp (continuous_subtypeVal.comp continuous_subtypeVal))).isClosed_compl
    have hne : E₀ ≠ Set.univ := fun h ↦
      (h ▸ mem_univ (⟨p, hpS⟩ : S) : (⟨p, hpS⟩ : S) ∈ E₀) (hpU ξ rfl)
    have him := hSm E₀ hne hE₀
    have hc : IsClosed (S.domRestrict (fun u : BetaNatRemainder ↦ f u.val) '' E₀) :=
      (hE₀.isCompact.image (hf.comp (continuous_subtypeVal.comp continuous_subtypeVal))).isClosed
    obtain ⟨z, hz⟩ := (ne_univ_iff_exists_notMem _).mp him
    obtain ⟨A, v, hv, hA⟩ := isOpen_pi_iff.mp hc.isOpen_compl z hz
    refine ⟨A, z, fun u hu h ↦ by_contra fun hn ↦ hA (a := f u.val) (fun i hi ↦ ?_) ?_⟩
    · rw [h i hi]
      exact (hv i hi).2
    · exact ⟨⟨u, hu⟩, hn, rfl⟩
  choose A z hAz using hmin
  have hsurj (y : Q) : ∃ u ∈ S, f u.val = y := (hSs ▸ mem_univ y :
    y ∈ (fun u : BetaNatRemainder ↦ f u.val) '' S)
  have hξ (ξ : I) : ξ ∈ A ξ ∧ z ξ ξ = f p.val ξ := by
    by_contra h
    obtain ⟨u, hu, hfu⟩ := hsurj (Function.update (z ξ) ξ (!f p.val ξ))
    have h₁ : g u.val ∈ U ξ := hAz ξ u hu fun i hi ↦ by
      rw [hfu]
      by_cases hi' : i = ξ
      · subst hi'
        rw [Function.update_self]
        cases h₂ : z i i <;> cases h₃ : f p.val i <;> simp_all
      · rw [Function.update_of_ne hi']
    have h₂ : u.val ∈ B ξ := by
      change f u.val ξ ≠ f p.val ξ
      rw [hfu, Function.update_self]
      exact Bool.not_ne_self _
    exact disjoint_left.mp (hUV ξ) h₁ (hBV ξ (mem_image_of_mem g h₂))
  -- Thinning out.
  have hm (ξ : I) : ∃ m, ∀ i ∈ A ξ, D m i = z ξ i := by
    have ho : IsOpen (⋂ i ∈ A ξ, {y : Q | y i = z ξ i}) := isOpen_biInter_finset fun i _ ↦
      (isOpen_discrete ({z ξ i} : Set Bool)).preimage (continuous_apply (A := fun _ : I ↦ Bool) i)
    obtain ⟨m, hm⟩ := hD.exists_mem_open ho ⟨z ξ, by simp⟩
    exact ⟨m, by simpa using hm⟩
  choose m hm using hm
  obtain ⟨H, k, hH, hk, hfree⟩ := exists_free_set A m
  let E : Set (Ultrafilter ℕ) := (Subtype.val '' S) ∩ {u | ∀ η ∉ H, f u η = D k η}
  have hE : IsClosed E := by
    refine IsClosed.inter ?_ ?_
    · exact ((isCompact_iff_compactSpace.mpr hS).image continuous_subtypeVal).isClosed
    · simp only [ofPred_forall]
      exact isClosed_iInter fun η ↦ isClosed_iInter fun _ ↦
        isClosed_eq ((continuous_apply η).comp hf) continuous_const
  have : CompactSpace E := isCompact_iff_compactSpace.mp hE.isCompact
  refine containsBetaNat_of_cube (E := E) (H := H) (ψ := fun u ξ ↦ f u.val ξ.val)
    (g := fun u ↦ g u.val) hH ?_ (fun y ↦ ?_) (hg.comp continuous_subtypeVal) fun x y hxy ↦ ?_
  · exact continuous_pi fun ξ ↦ (continuous_apply ξ.val).comp (hf.comp continuous_subtypeVal)
  · obtain ⟨u, hu, hfu⟩ := hsurj fun i ↦ if h : i ∈ H then y ⟨i, h⟩ else D k i
    refine ⟨⟨u.val, ⟨u, hu, rfl⟩, fun η hη ↦ ?_⟩, funext fun ξ ↦ ?_⟩
    · rw [hfu]
      exact dite_eq_right hη
    · change f u.val ξ.val = y ξ
      rw [hfu]
      exact dite_eq_left ξ.prop
  · have key (x : E) (ξ : H) : f x.val ξ.val = f p.val ξ.val ↔ g x.val ∈ U ξ.val := by
      obtain ⟨⟨u, hu, hux⟩, hxE⟩ := x.prop
      refine ⟨fun h ↦ hux ▸ hAz _ u hu fun i hi ↦ ?_, fun h ↦ by_contra fun hn ↦ ?_⟩
      · rw [hux]
        by_cases hi' : i ∈ H
        · rw [hfree _ ξ.prop i hi' hi, h]
          exact (hξ ξ.val).2.symm
        · rw [hxE i hi', ← hm _ i hi, hk _ ξ.prop]
      · exact disjoint_left.mp (hUV _) h (hBV _ (mem_image_of_mem g hn))
    funext ξ
    have h : f x.val ξ.val = f p.val ξ.val ↔ f y.val ξ.val = f p.val ξ.val :=
      (key x ξ).trans ((show g x.val = g y.val from hxy) ▸ (key y ξ).symm)
    change f x.val ξ.val = f y.val ξ.val
    cases h₁ : f x.val ξ.val <;> cases h₂ : f y.val ξ.val <;> cases h₃ : f p.val ξ.val <;> simp_all

end TopologyByExample.OpenProblems.Resolved.IrreduciblePoints
