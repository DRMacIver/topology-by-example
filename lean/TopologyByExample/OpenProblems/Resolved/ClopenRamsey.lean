/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# A common infinite set for countably many clopen colourings

Classify finite subsets using trees whose sets of successors belong to a
fixed free ultrafilter. The classification persists along sufficiently many
successors to perform a diagonal construction for countably many clopen
sets. This gives the lower bound `ℵ₁` for the Galvin–Prikry number. A
splitting family gives an upper bound, settling the equality under CH.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ClopenRamsey

private abbrev InfNat := {s : ℕ → Bool // {n : ℕ | s n = true}.Infinite}

private def support (x : InfNat) := {n : ℕ | x.val n = true}

private theorem realize (A : Set ℕ) (hA : A.Infinite) : ∃ x : InfNat, support x = A := by
  classical
  have he : {n : ℕ | decide (n ∈ A) = true} = A := by ext; simp
  exact ⟨⟨fun n ↦ decide (n ∈ A), he.symm ▸ hA⟩, he⟩

/-- Membership in `U` is forced by the values of a stem on finitely many coordinates. -/
private def known (U : Set InfNat) (s : Finset ℕ) : Prop :=
  ∃ I : Finset ℕ, ∀ x : InfNat, (∀ i ∈ I, i ∈ support x ↔ i ∈ s) → x ∈ U

private theorem incompatible {U : Set InfNat} {s : Finset ℕ}
    (h : known U s) (hc : known Uᶜ s) : False := by
  obtain ⟨I, hi⟩ := h
  obtain ⟨J, hj⟩ := hc
  have hinf : ((↑s : Set ℕ) ∪ (↑(I ∪ J) : Set ℕ)ᶜ).Infinite :=
    (I ∪ J).finite_toSet.infinite_compl.mono subset_union_right
  obtain ⟨x, hx⟩ := realize _ hinf
  exact hj x (fun i h ↦ by simp [hx, h]) (hi x fun i h ↦ by simp [hx, h])

private theorem finite_evidence {U : Set InfNat} (ho : IsOpen U) {x : InfNat} (hx : x ∈ U) :
    ∃ s : Finset ℕ, ↑s ⊆ support x ∧ known U s := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨I, W, hw, hsub⟩ := isOpen_pi_iff.mp hv x.val hx
  refine ⟨I.filter (fun i ↦ x.val i = true), fun i hi ↦ (Finset.mem_filter.mp hi).2,
    I, fun y hy ↦ hsub ?_⟩
  intro i hi
  have hi' : i ∈ I := hi
  have hxy : y.val i = x.val i := by simpa [support, hi'] using hy i hi'
  rw [hxy]
  exact (hw i hi).2

private noncomputable def p : Ultrafilter ℕ := Ultrafilter.of atTop

private theorem known_next {U : Set InfNat} {s : Finset ℕ} (h : known U s) :
    ∀ᶠ a in p, known U (insert a s) := by
  obtain ⟨I, hI⟩ := h
  have hlarge : ∀ᶠ a in p, ∀ i ∈ I, a ≠ i :=
    (I.eventually_all).mpr fun i _ ↦ (eventually_ne_atTop i).filter_mono (Ultrafilter.of_le atTop)
  filter_upwards [hlarge] with a ha
  exact ⟨I, fun x hx ↦ hI x fun i hi ↦ by simpa [(ha i hi).symm] using hx i hi⟩

/-- A stem is bad if some tree through it avoids all finite evidence for `U`. -/
private def bad (U : Set InfNat) (s : Finset ℕ) : Prop :=
  ∃ T : Set (Finset ℕ), s ∈ T ∧ ∀ t ∈ T, ¬ known U t ∧ ∀ᶠ a in p, insert a t ∈ T

private theorem bad_next {U : Set InfNat} {s : Finset ℕ} (h : bad U s) :
    ¬ known U s ∧ ∀ᶠ a in p, bad U (insert a s) := by
  obtain ⟨T, hs, ht⟩ := h
  exact ⟨(ht s hs).1, (ht s hs).2.mono fun _ ha ↦ ⟨T, ha, ht⟩⟩

private theorem bad_of_known_compl {U : Set InfNat} {s : Finset ℕ} (h : known Uᶜ s) :
    bad U s :=
  ⟨{t | known Uᶜ t}, h, fun _ ht ↦ ⟨fun hu ↦ incompatible hu ht, known_next ht⟩⟩

private theorem stable (U : Set InfNat) (s : Finset ℕ) :
    ∀ᶠ a in p, bad U (insert a s) ↔ bad U s := by
  by_cases hb : bad U s
  · exact (bad_next hb).2.mono fun _ ha ↦ iff_of_true ha hb
  suffices h : ∀ᶠ a in p, ¬ bad U (insert a s) from h.mono fun _ ha ↦ iff_of_false ha hb
  by_cases hk : known U s
  · exact (known_next hk).mono fun _ ha h ↦ (bad_next h).1 ha
  apply Ultrafilter.eventually_not.mpr
  intro he
  apply hb
  refine ⟨insert s {t | bad U t}, mem_insert _ _, ?_⟩
  rintro t (rfl | ht)
  · exact ⟨hk, he.mono fun _ ha ↦ Or.inr ha⟩
  · exact ⟨(bad_next ht).1, (bad_next ht).2.mono fun _ ha ↦ Or.inr ha⟩

/-- Choose a single set preserving each of the first `n` decisions at stage `n`. -/
private theorem diagonal (U : ℕ → Set InfNat) : ∃ A : Set ℕ, A.Infinite ∧
    ∀ i, ∃ N, ∀ s : Finset ℕ, ↑s ⊆ A \ Iio N → (bad (U i) s ↔ bad (U i) ∅) := by
  have pick (n : ℕ) (s : Finset ℕ) : ∃ a : ℕ, n < a ∧
      ∀ i ∈ Finset.range (n + 1), ∀ t ∈ s.powerset, (bad (U i) (insert a t) ↔ bad (U i) t) := by
    have he : ∀ᶠ a in p, ∀ i ∈ Finset.range (n + 1), ∀ t ∈ s.powerset,
        (bad (U i) (insert a t) ↔ bad (U i) t) :=
      (eventually_all_finset _).mpr fun i _ ↦
        (eventually_all_finset _).mpr fun t _ ↦ stable (U i) t
    exact (((eventually_gt_atTop n).filter_mono (Ultrafilter.of_le atTop)).and he).exists
  choose a ha hs using pick
  let S : ℕ → Finset ℕ := Nat.rec ∅ fun n s ↦ insert (a n s) s
  have hmono : Monotone S := monotone_nat_of_le_succ fun n ↦ Finset.subset_insert _ _
  let A : Set ℕ := ⋃ n : ℕ, {x | x ∈ S n}
  refine ⟨A, infinite_of_not_bddAbove ?_, fun i ↦ ⟨(S i).sup id + 1, ?_⟩⟩
  · rintro ⟨b, hb⟩
    exact (ha b (S b)).not_ge (hb (mem_iUnion.mpr ⟨b + 1, Finset.mem_insert_self _ _⟩))
  intro s hsub
  have he : ∀ᶠ n : ℕ in atTop, ∀ x ∈ s, x ∈ S n := by
    rw [eventually_all_finset]
    intro x hx
    obtain ⟨k, hk⟩ := mem_iUnion.mp (hsub hx).1
    exact (eventually_ge_atTop k).mono fun _ hn ↦ hmono hn hk
  obtain ⟨n, hn⟩ := he.exists
  clear he
  induction n generalizing s with
  | zero =>
    have he : s = ∅ := Finset.eq_empty_of_forall_notMem fun x hx ↦
      Finset.notMem_empty x (hn x hx)
    rw [he]
  | succ n ih =>
    let b := a n (S n)
    have htail (x : ℕ) (hx : x ∈ s) (hxb : x ≠ b) : x ∈ S n :=
      (Finset.mem_insert.mp (hn x hx)).resolve_left hxb
    by_cases hb : b ∈ s
    · have hin : i ≤ n := by
        by_contra! hlt
        have hbi : b ∈ S i := hmono hlt (hn b hb)
        exact (hsub hb).2 (Nat.lt_succ_of_le (Finset.le_sup (f := id) hbi))
      have ht : s.erase b ⊆ S n := by
        intro x hx
        exact htail _ (Finset.mem_of_mem_erase hx) (Finset.ne_of_mem_erase hx)
      have hh := hs n (S n) i (Finset.mem_range.mpr (Nat.lt_succ_of_le hin))
        _ (Finset.mem_powerset.mpr ht)
      rw [show a n (S n) = b from rfl, Finset.insert_erase hb] at hh
      exact hh.trans (ih (s.erase b) (fun _ hx ↦ hsub (Finset.mem_of_mem_erase hx))
        fun _ hx ↦ ht hx)
    · exact ih s hsub fun x hx ↦ htail x hx fun h ↦ hb (h ▸ hx)

private def monochrome (U : Set InfNat) (A : Set ℕ) :=
  ∃ N : ℕ, (∀ x : InfNat, support x ⊆ A \ Iio N → x ∈ U) ∨
    (∀ x : InfNat, support x ⊆ A \ Iio N → x ∉ U)

/-- Every countable family of clopen sets has a common infinite set on
which each colouring is constant after discarding a finite initial segment. -/
private theorem countable_ramsey {𝒞 : Set (Set InfNat)} (hc : 𝒞.Countable)
    (ho : ∀ U ∈ 𝒞, IsClopen U) : ∃ A : Set ℕ, A.Infinite ∧ ∀ U ∈ 𝒞, monochrome U A := by
  rcases 𝒞.eq_empty_or_nonempty with rfl | hne
  · exact ⟨univ, infinite_univ, by simp⟩
  obtain ⟨U, rfl⟩ := hc.exists_eq_range hne
  obtain ⟨A, ha, h⟩ := diagonal U
  refine ⟨A, ha, ?_⟩
  rintro _ ⟨i, rfl⟩
  obtain ⟨N, hn⟩ := h i
  have hu := ho _ (mem_range_self i)
  refine ⟨N, ?_⟩
  by_cases hb : bad (U i) ∅
  · right
    intro x hx hu'
    obtain ⟨s, hs, he⟩ := finite_evidence hu.isOpen hu'
    exact (bad_next ((hn s (hs.trans hx)).mpr hb)).1 he
  · left
    intro x hx
    by_contra hu'
    obtain ⟨s, hs, he⟩ := finite_evidence hu.compl.isOpen hu'
    exact hb ((hn s (hs.trans hx)).mp (bad_of_known_compl he))

open scoped Topology

private def firstPoint (x : InfNat) : ℕ := Nat.find x.property.nonempty

private theorem firstPoint_mem (x : InfNat) : firstPoint x ∈ support x :=
  Nat.find_spec x.property.nonempty

private theorem firstPoint_le (x : InfNat) {n : ℕ} (hn : n ∈ support x) : firstPoint x ≤ n :=
  Nat.find_min' x.property.nonempty hn

private theorem continuous_firstPoint : Continuous firstPoint := by
  apply continuous_iff_continuousAt.mpr
  intro x
  have he : ∀ᶠ y : InfNat in 𝓝 x, ∀ n ∈ Iic (firstPoint x), y.val n = x.val n := by
    refine (eventually_all_finite (finite_Iic _)).mpr fun n _ ↦ ?_
    exact ((continuous_apply n).comp continuous_subtypeVal).continuousAt.eventually_mem
      ((isOpen_discrete {x.val n}).mem_nhds rfl)
  refine tendsto_const_nhds.congr' (he.mono fun y hy ↦ ?_)
  have hle : firstPoint y ≤ firstPoint x := by
    apply firstPoint_le
    change y.val (firstPoint x) = true
    rw [hy _ (mem_Iic.mpr le_rfl)]
    exact firstPoint_mem x
  refine le_antisymm (firstPoint_le x ?_) hle
  change x.val (firstPoint y) = true
  rw [← hy _ hle]
  exact firstPoint_mem y

private def sizes : Set Cardinal.{0} :=
  {κ | ∃ 𝒞 : Set (Set InfNat), #𝒞 = κ ∧ (∀ U ∈ 𝒞, IsClopen U) ∧
    ¬ ∃ A : Set ℕ, A.Infinite ∧ ∀ U ∈ 𝒞, monochrome U A}

/-- Colouring by the first point of an infinite set converts a splitting
family into an obstruction. -/
private theorem obstruction :
    ∃ κ ∈ sizes, κ ≤ CardinalCharacteristics.splittingNumber := by
  obtain ⟨S, hS, hs⟩ := CardinalCharacteristics.splittingNumber_exists_witness
  let c := fun s : Set ℕ ↦ firstPoint ⁻¹' s
  refine ⟨#(c '' S), ⟨c '' S, rfl, ?_, ?_⟩, (mk_image_le).trans hs.le⟩
  · rintro _ ⟨s, _, rfl⟩
    exact (isClopen_discrete s).preimage continuous_firstPoint
  · rintro ⟨A, ha, h⟩
    obtain ⟨s, hs, h₁, h₂⟩ := hS.2 A ha
    obtain ⟨N, hN⟩ := h _ (mem_image_of_mem c hs)
    rcases hN with hyes | hno
    · obtain ⟨x, hx⟩ := realize _ (h₂.sdiff (finite_Iio N))
      have hm := firstPoint_mem x
      rw [hx] at hm
      exact hm.1.2 (hyes x (by rw [hx]; exact sdiff_subset_sdiff_left sdiff_subset))
    · obtain ⟨x, hx⟩ := realize _ (h₁.sdiff (finite_Iio N))
      have hm := firstPoint_mem x
      rw [hx] at hm
      exact hno x (by rw [hx]; exact sdiff_subset_sdiff_left inter_subset_left) hm.1.2

private theorem splitting_eq : splittingNumber = CardinalCharacteristics.splittingNumber := by
  obtain ⟨S, hS, hs⟩ := CardinalCharacteristics.splittingNumber_exists_witness
  unfold splittingNumber
  apply le_antisymm
  · exact csInf_le' ⟨S, hS, hs⟩
  · refine le_csInf ⟨_, ⟨S, hS, hs⟩⟩ ?_
    rintro _ ⟨T, ht, rfl⟩
    exact CardinalCharacteristics.splittingNumber_le_of_witness ht

private theorem bounding_lower : ℵ₁ ≤ boundingNumber := by
  unfold boundingNumber
  apply le_csInf
  · refine ⟨_, univ, rfl, fun g ↦ ⟨fun n ↦ g n + 1, mem_univ _, ?_⟩⟩
    rintro ⟨N, hn⟩
    exact Nat.not_succ_le_self _ (hn N le_rfl)
  · rintro _ ⟨F, rfl, hu⟩
    refine CardinalCharacteristics.aleph_one_le_boundingNumber.trans
      (CardinalCharacteristics.IsUnbounded.boundingNumber_le ?_)
    rintro ⟨g, hg⟩
    obtain ⟨f, hf, hng⟩ := hu g
    exact hng (eventually_atTop.1 (hg f hf))

/-- TBE-OP-1666, the positive side under the continuum hypothesis. -/
public theorem op1666_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PorterWoodsMonkSetTheory.GalvinPrikryNumberEqualsMinBoundingSplitting := by
  change sInf sizes = min boundingNumber splittingNumber
  rw [splitting_eq, CardinalCharacteristics.splittingNumber_eq_aleph_one_of_ch hch,
    min_eq_right bounding_lower]
  obtain ⟨κ, hk, hle⟩ := obstruction
  apply le_antisymm
  · exact (csInf_le' hk).trans
      (hle.trans (CardinalCharacteristics.splittingNumber_eq_aleph_one_of_ch hch).le)
  · refine le_csInf ⟨κ, hk⟩ ?_
    rintro _ ⟨𝒞, rfl, ho, hf⟩
    by_contra! h
    exact hf (countable_ramsey (le_aleph0_iff_set_countable.mp
      (lt_aleph_one_iff.mp h)) ho)

end TopologyByExample.OpenProblems.Resolved.ClopenRamsey
