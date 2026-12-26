/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
import TopologyByExample.Cardinals.SpacesGchFrontier
import TopologyByExample.OpenProblems.Resolved.RemainderExtension
import TopologyByExample.OpenProblems.Resolved.RemainderPoints

/-!
# Homeomorphisms of `ℕ*` and sets of P-points

* TBE-OP-4084: under the continuum hypothesis, homeomorphisms of pairwise disjoint clopen pieces
  of `ℕ*` onto themselves extend to a homeomorphism of `ℕ*`.
* TBE-OP-3681: under the continuum hypothesis, `RT(1)` implies `RT(ω)`. Two sequences of P-points
  have neighbourhoods which are pairwise disjoint clopen sets. By `RT(1)` there are homeomorphisms
  between smaller neighbourhoods, and these have a common extension.
* TBE-OP-4618: under the continuum hypothesis, `RH(κ)` implies `RT(κ)`. For countable `κ` this does
  not need the continuum hypothesis, since a permutation of the pieces of a partition of `ℕ`
  permutes copies of a P-point. If `κ ≥ 𝔠`, then `RH(κ)` fails or there are fewer than `κ`
  P-points, since some set of `κ` P-points is dense and another one is not.
* TBE-OP-4619: if there is a P-point, then `RH(κ)` does not imply `RH(μ)` for all `μ ≤ κ`. Here `μ`
  is the number of all P-points and `κ` is larger, so that `RH(κ)` holds vacuously. This does not
  answer the question for cardinals `κ` which are at most the number of P-points.

The questions are due to J. Steprāns, in *Open Problems in Topology*.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.PPointHomogeneity

open RemainderStars SetTheory

/-- **TBE-OP-4084**, the positive half, under the continuum hypothesis. -/
theorem op4084_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    BetaNatAndUltrafilters.ExtendDisjointClopenAutohomeomorphismsBetaNatRemainder :=
  fun _ hAi hA h ↦ RemainderExtension.exists_extension hCH hA hA hAi hAi h

/-- The free ultrafilter `p` is a P-point. -/
private abbrev IsP (p : BetaNatRemainder) : Prop := IsPPointUltrafilter p.val

/-! ### Images under injective maps -/

/-- The image of a free ultrafilter under an injective map. -/
private def push (f : ℕ → ℕ) (hf : Function.Injective f) (p : BetaNatRemainder) :
    BetaNatRemainder :=
  ⟨p.val.map f, (Filter.map_mono p.property).trans hf.tendsto_cofinite⟩

private theorem mem_push {f : ℕ → ℕ} {hf : Function.Injective f} {p : BetaNatRemainder}
    {A : Set ℕ} : A ∈ (push f hf p).val ↔ f ⁻¹' A ∈ p.val := Iff.rfl

private theorem range_mem_push {f : ℕ → ℕ} {hf : Function.Injective f} {p : BetaNatRemainder} :
    range f ∈ (push f hf p).val := by
  rw [mem_push, preimage_range]
  exact Filter.univ_mem

private theorem push_injective {f : ℕ → ℕ} (hf : Function.Injective f) :
    Function.Injective (push f hf) := by
  intro p q hpq
  refine Subtype.ext (Ultrafilter.ext fun A ↦ ?_)
  have h1 : f '' A ∈ (push f hf p).val ↔ f '' A ∈ (push f hf q).val := by rw [hpq]
  rwa [mem_push, mem_push, preimage_image_eq _ hf] at h1

private theorem isP_push {f : ℕ → ℕ} {hf : Function.Injective f} {p : BetaNatRemainder}
    (hp : IsP p) : IsP (push f hf p) := by
  refine ⟨(push f hf p).property, fun u hu ↦ ?_⟩
  have h1 : IsIndexedPartition fun n ↦ f ⁻¹' u n := by
    refine ⟨?_, fun m n hmn ↦ ?_⟩
    · rw [← preimage_iUnion, hu.1, preimage_univ]
    · rw [← preimage_inter, hu.2 m n hmn, preimage_empty]
  rcases hp.2 _ h1 with h2 | ⟨x, hx, h2⟩
  · exact Or.inl h2
  · refine Or.inr ⟨f '' x, ?_, fun n ↦ ?_⟩
    · exact mem_push.2 (mem_of_superset hx (subset_preimage_image f x))
    · rw [← image_inter_preimage]
      exact (h2 n).image f

/-- A permutation of `ℕ` induces a homeomorphism of `ℕ*`. -/
private def permute (σ : Equiv.Perm ℕ) : BetaNatRemainder ≃ₜ BetaNatRemainder := by
  have hcont (σ : Equiv.Perm ℕ) : Continuous (push σ σ.injective) := by
    refine continuous_iff_continuousAt.2 fun p G hG ↦ ?_
    obtain ⟨O, hO, hOo, hpO⟩ := mem_nhds_iff.1 hG
    obtain ⟨A, hA, hAO⟩ := exists_star_subset hOo hpO
    exact Filter.mem_map.2 (mem_of_superset
      ((isClopen_star (σ ⁻¹' A)).isOpen.mem_nhds (mem_push.1 hA)) fun q hq ↦ hO (hAO hq))
  refine ⟨⟨push σ σ.injective, push σ.symm σ.symm.injective, fun p ↦ ?_, fun p ↦ ?_⟩, hcont σ,
    hcont σ.symm⟩
  · refine Subtype.ext (Ultrafilter.ext fun A ↦ ?_)
    rw [mem_push, mem_push, ← preimage_comp]
    simp
  · refine Subtype.ext (Ultrafilter.ext fun A ↦ ?_)
    rw [mem_push, mem_push, ← preimage_comp]
    simp

private theorem mem_permute {σ : Equiv.Perm ℕ} {p : BetaNatRemainder} {A : Set ℕ} :
    A ∈ (permute σ p).val ↔ σ ⁻¹' A ∈ p.val := Iff.rfl

/-! ### Sequences of P-points -/

/-- Distinct P-points have pairwise disjoint members. -/
private theorem exists_disjoint {a : ℕ → BetaNatRemainder} (ha : Function.Injective a)
    (hP : ∀ n, IsP (a n)) :
    ∃ A : ℕ → Set ℕ, (∀ n, A n ∈ (a n).val) ∧ Pairwise fun m n ↦ Disjoint (A m) (A n) := by
  have h1 (n m : ℕ) : ∃ C ∈ (a n).val, m ≠ n → C ∉ (a m).val := by
    by_cases hmn : m = n
    · exact ⟨Set.univ, Filter.univ_mem, fun h ↦ absurd hmn h⟩
    · by_contra! h
      refine hmn (ha (Subtype.ext (Ultrafilter.ext fun C ↦ ⟨fun hC ↦ ?_, fun hC ↦ (h C hC).2⟩)))
      by_contra hCn
      exact Ultrafilter.compl_mem_iff_notMem.1 (h _ (Ultrafilter.compl_mem_iff_notMem.2 hCn)).2 hC
  choose C hC hCm using h1
  have h2 (n : ℕ) := RemainderPoints.exists_almost_subset (hP n) (C n) (hC n)
  choose G hG hGC using h2
  have hGm {m n : ℕ} (hmn : m ≠ n) : G n ∉ (a m).val := fun h ↦
    hCm n m hmn (star_subset_iff.2 (hGC n m) h)
  refine ⟨fun n ↦ G n \ ⋃ m ∈ Iio n, G m, fun n ↦ ?_, fun m n hmn ↦ ?_⟩
  · refine inter_mem (hG n) (Ultrafilter.compl_mem_iff_notMem.2 fun h ↦ ?_)
    obtain ⟨m, hm, h⟩ := (Ultrafilter.finite_biUnion_mem_iff (finite_Iio n)).1 h
    exact hGm (ne_of_gt hm) h
  · rcases lt_or_gt_of_ne hmn with h | h
    · exact disjoint_left.2 fun x hx hx' ↦ hx'.2 (mem_iUnion₂.2 ⟨m, h, hx.1⟩)
    · exact disjoint_left.2 fun x hx hx' ↦ hx.2 (mem_iUnion₂.2 ⟨n, h, hx'.1⟩)

/-- **TBE-OP-3681**, the positive half, under the continuum hypothesis. -/
theorem op3681_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    Opit1SetTheoretic.StepransRudinTransitivityOneImpliesOmega := by
  intro hRT a b ha hb hPa hPb
  obtain ⟨A, hA, hAd⟩ := exists_disjoint ha hPa
  obtain ⟨B, hB, hBd⟩ := exists_disjoint hb hPb
  have h1 (n : ℕ) : ∃ g : BetaNatRemainder ≃ₜ BetaNatRemainder, ∃ A' ⊆ A n, ∃ B' ⊆ B n,
      A' ∈ (a n).val ∧ g (a n) = b n ∧ ∀ u : BetaNatRemainder, A' ∈ u.val ↔ B' ∈ (g u).val := by
    obtain ⟨g, hg⟩ := hRT (a n) (b n) (hPa n) (hPb n)
    obtain ⟨C, hC⟩ := exists_star_eq ((isClopen_star (B n)).preimage g.continuous)
    obtain ⟨C', hC'⟩ := exists_star_eq ((isClopen_star (A n)).preimage g.symm.continuous)
    have h2 (u : BetaNatRemainder) : B n ∈ (g u).val ↔ C ∈ u.val := by
      rw [← mem_star, ← mem_star, ← hC]
      rfl
    have h3 (u : BetaNatRemainder) : A n ∈ u.val ↔ C' ∈ (g u).val := by
      rw [← mem_star, ← mem_star, ← hC', mem_preimage, g.symm_apply_apply]
    refine ⟨g, A n ∩ C, inter_subset_left, B n ∩ C', inter_subset_left, ?_, hg, fun u ↦ ?_⟩
    · exact inter_mem (hA n) ((h2 _).1 (hg ▸ hB n))
    · constructor
      · intro h
        exact inter_mem ((h2 u).2 (mem_of_superset h inter_subset_right))
          ((h3 u).1 (mem_of_superset h inter_subset_left))
      · intro h
        exact inter_mem ((h3 u).2 (mem_of_superset h inter_subset_right))
          ((h2 u).1 (mem_of_superset h inter_subset_left))
  choose g A' hA' B' hB' hmem hg hiff using h1
  obtain ⟨H, hH⟩ := RemainderExtension.exists_extension hCH
    (fun m n hmn ↦ (hAd hmn).mono (hA' m) (hA' n)) (fun m n hmn ↦ (hBd hmn).mono (hB' m) (hB' n))
    (fun n ↦ infinite_of_mem (hmem n)) (fun n ↦ infinite_of_mem ((hiff n _).1 (hmem n)))
    fun n ↦ (g n).subtype (hiff n)
  exact ⟨H, fun n ↦ (hH n (a n) (hmem n)).trans (hg n)⟩

/-! ### Sets of P-points of the same size -/

/-- Any two sets of `κ` P-points are related by a homeomorphism. -/
private def RH (κ : Cardinal.{0}) : Prop :=
  ∀ A B : Set BetaNatRemainder, (∀ p ∈ A, IsP p) → (∀ q ∈ B, IsP q) → #A = κ → #B = κ →
    ∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, h '' A = B

/-- For countable `κ`, sets of `κ` P-points can be mapped to each other in any order. -/
private theorem exists_map_of_countable {ι : Type} [Countable ι] (hRH : RH #ι)
    {a b : ι → BetaNatRemainder} (ha : Function.Injective a) (hb : Function.Injective b)
    (hPa : ∀ i, IsP (a i)) (hPb : ∀ i, IsP (b i)) :
    ∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, ∀ i, h (a i) = b i := by
  rcases isEmpty_or_nonempty ι with hι | ⟨⟨i₀⟩⟩
  · exact ⟨Homeomorph.refl _, fun i ↦ hι.elim i⟩
  obtain ⟨w⟩ : Nonempty (ι × ℕ ≃ ℕ) := by
    have : Nonempty ι := ⟨i₀⟩
    exact nonempty_equiv_of_countable
  have hw (i : ι) : Function.Injective fun n ↦ w (i, n) := fun m n hmn ↦
    congrArg Prod.snd (w.injective hmn)
  let s (i : ι) : BetaNatRemainder := push (fun n ↦ w (i, n)) (hw i) (a i₀)
  have hs : Function.Injective s := fun i j hij ↦ by
    have h1 : range (fun n ↦ w (i, n)) ∈ (s j).val := hij ▸ range_mem_push
    obtain ⟨_, ⟨m, rfl⟩, n, hn⟩ := Filter.nonempty_of_mem
      (inter_mem h1 (range_mem_push (hf := hw j) (p := a i₀)))
    exact (congrArg Prod.fst (w.injective hn)).symm
  have hsP (i : ι) : IsP (s i) := isP_push (hPa i₀)
  have key {c : ι → BetaNatRemainder} (hc : Function.Injective c) (hPc : ∀ i, IsP (c i)) :
      ∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, ∃ σ : Equiv.Perm ι, ∀ i, h (c i) = s (σ i) := by
    obtain ⟨h, hh⟩ := hRH (range c) (range s) (forall_mem_range.2 hPc) (forall_mem_range.2 hsP)
      (mk_range_eq c hc) (mk_range_eq s hs)
    have h1 (i : ι) : ∃ j, s j = h (c i) := hh.subset (mem_image_of_mem h (mem_range_self i))
    choose f hf using h1
    refine ⟨h, Equiv.ofBijective f ⟨fun i j hij ↦ ?_, fun j ↦ ?_⟩, fun i ↦ (hf i).symm⟩
    · exact hc (h.injective (by rw [← hf i, ← hf j, hij]))
    · obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hh.superset (mem_range_self j)
      exact ⟨i, hs ((hf i).trans hi)⟩
  obtain ⟨h, σ, h1⟩ := key ha hPa
  obtain ⟨h', σ', h2⟩ := key hb hPb
  -- the permutation of the pieces
  let τ : Equiv.Perm ι := σ.symm.trans σ'
  let π : Equiv.Perm ℕ := (w.symm.trans (τ.prodCongr (Equiv.refl ℕ))).trans w
  have hπ (i : ι) : permute π (s i) = s (τ i) := by
    refine Subtype.ext (Ultrafilter.ext fun A ↦ ?_)
    rw [mem_permute]
    change (fun n ↦ w (i, n)) ⁻¹' (π ⁻¹' A) ∈ (a i₀).val ↔ (fun n ↦ w (τ i, n)) ⁻¹' A ∈ (a i₀).val
    rw [← preimage_comp]
    have h3 : (π ∘ fun n ↦ w (i, n)) = fun n ↦ w (τ i, n) := by
      funext n
      simp [π]
    rw [h3]
  refine ⟨(h.trans (permute π)).trans h'.symm, fun i ↦ ?_⟩
  change h'.symm (permute π (h (a i))) = b i
  rw [h1, hπ, Homeomorph.symm_apply_eq, h2]
  simp [τ]

/-- A dense set is not mapped onto a set contained in a proper clopen set. -/
private theorem not_image_eq {D' F : Set BetaNatRemainder}
    (hD : ∀ A : Set ℕ, A.Infinite → ∃ p ∈ D', A ∈ p.val) {E : Set ℕ} (hE : Eᶜ.Infinite)
    (hF : ∀ p ∈ F, E ∈ p.val) (h : BetaNatRemainder ≃ₜ BetaNatRemainder) : h '' D' ≠ F := by
  rintro rfl
  obtain ⟨C, hC⟩ := exists_star_eq ((isClopen_star Eᶜ).preimage h.continuous)
  obtain ⟨u, hu⟩ := star_nonempty hE
  have h1 : h.symm u ∈ star C := by
    rw [← hC, mem_preimage, h.apply_symm_apply]
    exact hu
  obtain ⟨p, hp, hpC⟩ := hD C (infinite_of_mem h1)
  have h2 : p ∈ h ⁻¹' star Eᶜ := hC ▸ hpC
  exact Ultrafilter.compl_mem_iff_notMem.1 h2 (hF _ (mem_image_of_mem h hp))

/-- Every infinite set belongs to an image of a given free ultrafilter. -/
private theorem exists_push_mem (p : BetaNatRemainder) {A : Set ℕ} (hA : A.Infinite) :
    ∃ f hf, A ∈ (push f hf p).val :=
  ⟨Nat.nth (· ∈ A), Nat.nth_injective hA, mem_of_superset range_mem_push
    (range_subset_iff.2 fun n ↦ Nat.nth_mem_of_infinite hA n)⟩

private theorem two_mul_injective : Function.Injective fun n : ℕ ↦ 2 * n := fun m n h ↦ by
  simpa using h

private theorem infinite_compl_range : (range fun n : ℕ ↦ 2 * n)ᶜ.Infinite := by
  refine infinite_of_injective_forall_mem (f := fun n : ℕ ↦ 2 * n + 1)
    (fun m n h ↦ by simpa using h) ?_
  rintro n ⟨m, hm⟩
  simp only at hm
  omega

/-- If there are at least `κ ≥ 𝔠` P-points, then `RH(κ)` fails. -/
private theorem not_RH {S : Set BetaNatRemainder} (hS : ∀ p ∈ S, IsP p) (hc : 𝔠 ≤ #S) :
    ¬ RH #S := by
  intro hRH
  obtain ⟨p, hp⟩ : S.Nonempty := by
    rw [← nonempty_coe_sort, ← mk_ne_zero_iff]
    exact (continuum_pos.trans_le hc).ne'
  choose f hf hfm using fun A : {A : Set ℕ // A.Infinite} ↦ exists_push_mem p A.property
  let T : Set BetaNatRemainder := S ∪ range fun A ↦ push (f A) (hf A) p
  have hT : #T = #S := by
    refine le_antisymm ((mk_union_le _ _).trans ?_) (mk_le_mk_of_subset subset_union_left)
    refine add_le_of_le (aleph0_le_continuum.trans hc) le_rfl (mk_range_le.trans ?_)
    refine ((mk_subtype_le _).trans ?_).trans hc
    rw [mk_set, mk_nat, two_power_aleph0]
  have hF : #(push _ two_mul_injective '' S) = #S := mk_image_eq (push_injective _)
  obtain ⟨h, hh⟩ := hRH T (push _ two_mul_injective '' S) (by
    rintro q (hq | ⟨A, rfl⟩)
    exacts [hS q hq, isP_push (hS p hp)]) (by
    rintro _ ⟨q, hq, rfl⟩
    exact isP_push (hS q hq)) hT hF
  refine not_image_eq (fun A hA ↦ ⟨_, Or.inr ⟨⟨A, hA⟩, rfl⟩, hfm ⟨A, hA⟩⟩) infinite_compl_range ?_
    h hh
  rintro _ ⟨q, -, rfl⟩
  exact range_mem_push

/-- **TBE-OP-4618**, the positive half, under the continuum hypothesis. -/
theorem op4618_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    Opit1SetTheoretic.StepransRudinHomogeneityImpliesTransitivity := by
  intro ι hRH a b ha hb hPa hPb
  rcases le_or_gt #ι ℵ₀ with hι | hι
  · have : Countable ι := mk_le_aleph0_iff.1 hι
    exact exists_map_of_countable hRH ha hb hPa hPb
  · refine (not_RH (S := range a) (forall_mem_range.2 hPa) ?_ ?_).elim
    · rw [mk_range_eq a ha, hCH, ← succ_aleph0]
      exact Order.succ_le_of_lt hι
    · rwa [mk_range_eq a ha]

/-- **TBE-OP-4619** fails if there is a P-point. -/
theorem not_op4619 (hP : ExistsPPointUltrafilter) :
    ¬ Opit1SetTheoretic.StepransRudinHomogeneityMonotonicity := by
  intro hall
  obtain ⟨U, hU⟩ := hP
  let p : BetaNatRemainder := ⟨U, hU.1⟩
  let S : Set BetaNatRemainder := {q | IsP q}
  -- all P-points and the P-points in a clopen set
  have hF : #(push _ two_mul_injective '' S) = #S := mk_image_eq (push_injective _)
  have hvac : RH (Order.succ #S) := fun A _ hA _ hAc _ ↦
    absurd (mk_le_mk_of_subset (show A ⊆ S from hA)) (not_le.2 (hAc ▸ Order.lt_succ #S))
  obtain ⟨h, hh⟩ := hall _ #S (Order.le_succ _) hvac S (push _ two_mul_injective '' S)
    (fun _ hq ↦ hq) (by
      rintro _ ⟨q, hq, rfl⟩
      exact isP_push hq) rfl hF
  refine not_image_eq (fun A hA ↦ ?_) infinite_compl_range ?_ h hh
  · obtain ⟨f, hf, h1⟩ := exists_push_mem p hA
    exact ⟨_, isP_push (p := p) hU, h1⟩
  · rintro _ ⟨q, -, rfl⟩
    exact range_mem_push

/-- **TBE-OP-4619** fails under the continuum hypothesis. -/
theorem not_op4619_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ Opit1SetTheoretic.StepransRudinHomogeneityMonotonicity :=
  not_op4619 (existsPPointUltrafilter_of_ch hCH)

end TopologyByExample.OpenProblems.Resolved.PPointHomogeneity

end
