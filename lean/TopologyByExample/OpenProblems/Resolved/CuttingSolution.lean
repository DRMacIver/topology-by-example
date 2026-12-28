/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CuttingStep
public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# Selections on compact subsets of separable spaces

Let `X` be a separable Hausdorff space with a continuous weak selection. A compact set is cut
successively at the points of a dense sequence. The intersection of the resulting decreasing
sequence of compact sets has a least element, and choosing this least element is a continuous
selection on the space of nonempty compact subsets of `X` with the Vietoris topology. This is the
separable case of a question of M. Hrušák and I. Martínez-Ruiz.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CompactSelection

namespace Tournament

variable {X : Type} [TopologicalSpace X] [T2Space X] (T : Tournament X) (D : ℕ → X)

/-- The successive cuts of a set at the points of a sequence. -/
noncomputable def cuts (K : Set X) : ℕ → Set X
  | 0 => K
  | n + 1 => T.cut (cuts K n) (D n)

/-- What remains after all the cuts. -/
noncomputable def core (K : Set X) : Set X := ⋂ n, T.cuts D K n

variable {T D}

theorem isCompact_cuts {K : Set X} (hK : IsCompact K) : ∀ n, IsCompact (T.cuts D K n)
  | 0 => hK
  | n + 1 => isCompact_cut (isCompact_cuts hK n)

omit [T2Space X] in
theorem cuts_nonempty {K : Set X} (hK : K.Nonempty) : ∀ n, (T.cuts D K n).Nonempty
  | 0 => hK
  | n + 1 => cut_nonempty (cuts_nonempty hK n)

theorem antitone_cuts {K : Set X} (hK : IsCompact K) : Antitone (T.cuts D K) :=
  antitone_nat_of_succ_le fun n ↦ cut_subset (isCompact_cuts hK n).isClosed

/-- The core meets the lower part of every splitting of one of the cuts. -/
theorem core_inter_nonempty {K P Q : Set X} (hK : IsCompact K) {n : ℕ} (hP : IsClosed P)
    (hQ : IsClosed Q) (hPn : P.Nonempty) (hPQ : T.Before P Q) (h : T.cuts D K n = P ∪ Q) :
    (T.core D K ∩ P).Nonempty := by
  have key (m : ℕ) : ∃ P' Q', IsClosed P' ∧ IsClosed Q' ∧ P'.Nonempty ∧ P' ⊆ P ∧ Q' ⊆ Q ∧
      T.cuts D K (n + m) = P' ∪ Q' := by
    induction m with
    | zero => exact ⟨P, Q, hP, hQ, hPn, subset_rfl, subset_rfl, h⟩
    | succ m ih =>
      obtain ⟨P', Q', hP', hQ', hn, hs, hs', he⟩ := ih
      have hc := isCompact_cuts (T := T) (D := D) hK (n + m)
      have hPc : IsCompact P' := hc.of_isClosed_subset hP' (he ▸ subset_union_left)
      have hcc : IsCompact (T.cut (P' ∪ Q') (D (n + m))) := isCompact_cut (he ▸ hc)
      refine ⟨T.cut P' (D (n + m)), T.cut (P' ∪ Q') (D (n + m)) ∩ Q', (isCompact_cut hPc).isClosed,
        hcc.isClosed.inter hQ', cut_nonempty hn, (cut_subset hP').trans hs,
        inter_subset_right.trans hs', ?_⟩
      change T.cut (T.cuts D K (n + m)) (D (n + m)) = _
      rw [he, ← cut_union_inter hP' hn (hPQ.mono hs hs'), ← inter_union_distrib_left]
      exact (inter_eq_left.mpr (cut_subset (hP'.union hQ'))).symm
  have hne (m : ℕ) : (T.cuts D K m ∩ P).Nonempty := by
    obtain ⟨P', Q', -, -, hn, hs, -, he⟩ := key m
    refine (hn.mono fun x hx ↦ ⟨?_, hs hx⟩)
    exact antitone_cuts hK (Nat.le_add_left m n) (he ▸ Or.inl hx)
  have := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun m ↦ T.cuts D K m ∩ P)
    (fun m ↦ inter_subset_inter_left _ (antitone_cuts hK (Nat.le_succ m))) hne
    ((isCompact_cuts hK 0).inter_right hP)
    fun m ↦ (isCompact_cuts hK m).isClosed.inter hP
  rwa [← iInter_inter] at this

theorem core_nonempty {K : Set X} (hK : IsCompact K) (hn : K.Nonempty) :
    (T.core D K).Nonempty :=
  (core_inter_nonempty (T := T) (D := D) (n := 0) hK hK.isClosed isClosed_empty hn
    (fun _ _ _ h ↦ h.elim) (union_empty K).symm).mono inter_subset_left

/-- The core contains no three points in increasing order. -/
theorem no_path (hD : DenseRange D) {K : Set X} {x y z : X}
    (hx : x ∈ T.core D K) (hy : y ∈ T.core D K) (hz : z ∈ T.core D K) (hxy : T.lt x y)
    (hyz : T.lt y z) : False := by
  have hstep {a b : X} (ha : a ∈ T.core D K) (hb : b ∈ T.core D K) (n : ℕ)
      (h1 : a ∈ T.lower (D n)) (h2 : b ∈ T.upper (D n)) : False := by
    have ha' := mem_iInter.mp ha n
    have ha'' : a ∈ T.cut (T.cuts D K n) (D n) := mem_iInter.mp ha (n + 1)
    have hb'' : b ∈ T.cut (T.cuts D K n) (D n) := mem_iInter.mp hb (n + 1)
    by_cases hd : D n ∈ T.cuts D K n
    · rw [cut_of_mem hd ⟨a, ha', h1⟩] at hb''
      rcases closure_lower_subset _ _ hb'' with h | h
      · exact (disjoint_lower_upper _).le_bot ⟨h, h2⟩
      · exact notMem_upper (D n) (h ▸ h2)
    · by_cases hg : T.Good (T.cuts D K n) (D n)
      · rw [cut_of_good hd hg] at ha''
        exact (disjoint_lower_upper _).le_bot ⟨h1, ha''.2⟩
      · rw [cut_of_not_good hd hg] at hb''
        exact (disjoint_lower_upper _).le_bot ⟨hb''.2, h2⟩
  have hV : IsOpen (T.upper x ∩ T.lower z) := (isOpen_upper x).inter (isOpen_lower z)
  have hDV (n : ℕ) (hn : D n ∈ T.upper x ∩ T.lower z) : D n = y := by
    by_contra hne
    rcases mem_lower_or_upper (T := T) hne with h | h
    · exact hstep hx hy n hn.1 h
    · exact hstep hy hz n h hn.2
  have hsub : T.upper x ∩ T.lower z ⊆ {y} := by
    by_contra hc
    obtain ⟨w, hw, hwy⟩ := not_subset.mp hc
    obtain ⟨_, ⟨h1, h2⟩, n, rfl⟩ := hD.inter_open_nonempty _ (hV.inter isOpen_compl_singleton)
      ⟨w, hw, hwy⟩
    exact h2 (hDV n h1)
  have hyV : y ∈ T.upper x ∩ T.lower z := ⟨hxy, hyz⟩
  obtain ⟨_, h1, n, rfl⟩ := hD.inter_open_nonempty _ hV ⟨y, hyV⟩
  have hy' : D n = y := hDV n h1
  have hyn : y ∈ T.cut (T.cuts D K n) (D n) := mem_iInter.mp hy (n + 1)
  rw [cut_of_mem (hy' ▸ mem_iInter.mp hy n) ⟨x, mem_iInter.mp hx n, hy'.symm ▸ hxy⟩] at hyn
  obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hyn _ hV hyV
  have hwD : w = D n := (hsub hw).trans hy'.symm
  exact notMem_lower (T := T) (D n) (hwD ▸ hw'.2)

/-- The core of a nonempty compact set has a least element. -/
theorem exists_least (hD : DenseRange D) {K : Set X} (hK : IsCompact K) (hn : K.Nonempty) :
    ∃ m ∈ T.core D K, ∀ x ∈ T.core D K, x ≠ m → T.lt m x := by
  by_contra! hc
  have hnext {m} (hm : m ∈ T.core D K) : ∃ x ∈ T.core D K, T.lt x m := by
    obtain ⟨x, hx, hne, hlt⟩ := hc m hm
    exact ⟨x, hx, (T.total hne).resolve_right hlt⟩
  obtain ⟨z, hz⟩ := core_nonempty (T := T) (D := D) hK hn
  obtain ⟨y, hy, hyz⟩ := hnext hz
  obtain ⟨x, hx, hxy⟩ := hnext hy
  exact no_path hD hx hy hz hxy hyz

/-- The least element of the core lies in the lower part of every splitting of one of the cuts. -/
theorem least_mem {K P Q : Set X} (hK : IsCompact K) {m : X} (hm : m ∈ T.core D K)
    (hl : ∀ x ∈ T.core D K, x ≠ m → T.lt m x) {n : ℕ} (hP : IsClosed P) (hQ : IsClosed Q)
    (hPn : P.Nonempty) (hPQ : T.Before P Q) (h : T.cuts D K n = P ∪ Q) : m ∈ P := by
  obtain ⟨p, hp, hpP⟩ := core_inter_nonempty hK hP hQ hPn hPQ h
  refine (h ▸ mem_iInter.mp hm n : m ∈ P ∪ Q).resolve_right fun hmQ ↦ ?_
  have h1 : T.lt p m := hPQ p hpP m hmQ
  exact T.asymm h1 (hl p hp fun he ↦ T.irrefl m (he ▸ h1))

/-- The successive cuts of nearby compact sets split off a part close to the original cut. -/
theorem cuts_near {K U : Set X} (hK : IsCompact K) (hU : IsOpen U) {m : X}
    (hm : m ∈ T.core D K) (hl : ∀ x ∈ T.core D K, x ≠ m → T.lt m x) (hmU : m ∈ U) (n : ℕ) :
    ∀ 𝒲 ∈ near (T.cuts D K n),
      ∀ᶠ K' in near K, IsCompact K' → K'.Nonempty → T.Splits 𝒲 U (T.cuts D K' n) := by
  induction n with
  | zero =>
    intro 𝒲 h
    filter_upwards [h] with K' h' hc hn
    exact splits_of hc.isClosed hn (Or.inl h')
  | succ n ih =>
    intro 𝒲 h
    have hd : D n ∈ T.cuts D K n → ¬(T.cuts D K n ∩ T.lower (D n)).Nonempty → D n ∈ U := by
      intro h1 h2
      have hleast (j : ℕ) : D n ∈ T.cuts D K (n + j) := by
        induction j with
        | zero => exact h1
        | succ j ihj =>
          refine least_mem_cut ihj fun x hx hne ↦ ?_
          exact (mem_lower_or_upper hne).resolve_left fun h ↦
            h2 ⟨x, antitone_cuts hK (Nat.le_add_right n j) hx, h⟩
      have hcore : D n ∈ T.core D K := mem_iInter.mpr fun j ↦
        antitone_cuts hK (Nat.le_add_left j n) (hleast j)
      have : D n = m := by
        by_contra hne
        exact h2 ⟨m, mem_iInter.mp hm n, hl _ hcore hne⟩
      exact this ▸ hmU
    have h1 := cut_near (U := U) (isCompact_cuts hK n) hU hd h
    filter_upwards [ih _ h1] with K' h2 hc hn
    exact (h2 hc hn).cut (isCompact_cuts hc n) fun P hP ↦ hP

/-- The least element of the core depends continuously on the compact set. -/
theorem least_near (hD : DenseRange D) {K U : Set X} (hK : IsCompact K) (hU : IsOpen U) {m : X}
    (hm : m ∈ T.core D K) (hl : ∀ x ∈ T.core D K, x ≠ m → T.lt m x) (hmU : m ∈ U) :
    ∀ᶠ K' in near K, IsCompact K' → K'.Nonempty → ∀ m' ∈ T.core D K',
      (∀ x ∈ T.core D K', x ≠ m' → T.lt m' x) → m' ∈ U := by
  have hZ : IsCompact (T.core D K \ {m}) := by
    refine Set.Subsingleton.isCompact fun x hx y hy ↦ ?_
    by_contra hne
    rcases T.total hne with h | h
    · exact no_path hD hm hx.1 hy.1 (hl x hx.1 hx.2) h
    · exact no_path hD hm hy.1 hx.1 (hl y hy.1 hy.2) h
  obtain ⟨A, B, hA, hB, hmA, hZB, hAB⟩ := Before.exists_open (T := T) (A := {m})
    (B := T.core D K \ {m}) (by rintro _ rfl x hx; exact hl x hx.1 hx.2) isCompact_singleton hZ
  have hcov : T.core D K ⊆ A ∩ U ∪ B := fun x hx ↦ by
    by_cases h : x = m
    · exact Or.inl (h ▸ ⟨hmA rfl, hmU⟩)
    · exact Or.inr (hZB ⟨hx, h⟩)
  obtain ⟨n, hn⟩ : ∃ n, T.cuts D K n ⊆ A ∩ U ∪ B :=
    exists_subset_nhds_of_isCompact (antitone_cuts hK).directed_ge (isCompact_cuts hK)
      (((hA.inter hU).union hB).mem_nhdsSet.mpr hcov)
  have h𝒲 := (near_subset ((hA.inter hU).union hB) hn).and
    (near_meets (hA.inter hU) ⟨m, mem_iInter.mp hm n, hmA rfl, hmU⟩)
  filter_upwards [cuts_near hK hU hm hl hmU n _ h𝒲] with K' h hc hne m' hm' hl'
  obtain ⟨P, Q, hP, hQ, hPn, hPQ, he, hW | hW⟩ := h hc hne
  · have hPc : IsCompact P :=
      (isCompact_cuts hc n).of_isClosed_subset hP (he ▸ subset_union_left)
    have hb : T.Before (A ∩ U) B := hAB.mono inter_subset_left subset_rfl
    obtain ⟨h1, h2, h3⟩ := isClosed_parts hPc (hA.inter hU) hB hb hW.1
    have h4 : T.cuts D K' n = P ∩ (A ∩ U) ∪ (P ∩ B ∪ Q) := by
      rw [← union_assoc, ← h3, he]
    refine (least_mem hc hm' hl' h1 (h2.union hQ) hW.2 ?_ h4).2.2
    rintro x hx y (hy | hy)
    · exact hb x hx.2 y hy.2
    · exact hPQ x hx.1 y hy
  · exact hW (least_mem hc hm' hl' hP hQ hPn hPQ he)

end Tournament

/-- TBE-OP-2619. Every separable Hausdorff space with a continuous weak selection has a continuous
selection on its nonempty compact subsets. -/
theorem op2619 :
    RecentProgress3Part2.HrusakMartinezRuizSeparableWeakSelectionImpliesCompactSelection := by
  intro X _ _ _ ⟨f, hf, hs, hm⟩
  rcases isEmpty_or_nonempty X with hX | hX
  · have hE (K : RecentProgress3Part2.CompactSubsetHyperspace X) : False :=
      hX.false K.val.property.2.some
    exact ⟨fun K ↦ (hE K).elim, continuous_iff_continuousAt.mpr fun K ↦ (hE K).elim,
      fun K ↦ (hE K).elim⟩
  let T := Tournament.ofSelection f hf hs hm
  let D := TopologicalSpace.denseSeq X
  have hD : DenseRange D := TopologicalSpace.denseRange_denseSeq X
  choose s hs hl using fun K : RecentProgress3Part2.CompactSubsetHyperspace X ↦
    Tournament.exists_least (T := T) hD K.property K.val.property.2
  refine ⟨s, continuous_iff_continuousAt.mpr fun K ↦ ?_, fun K ↦ mem_iInter.mp (hs K) 0⟩
  rw [ContinuousAt, tendsto_nhds]
  intro U hU hKU
  have ht : Tendsto (fun K : RecentProgress3Part2.CompactSubsetHyperspace X ↦ K.val.val) (𝓝 K)
      (near K.val.val) := by
    refine tendsto_near (fun O hO h ↦ ?_) fun O hO h ↦ ?_
    · have h1 : IsOpen {F : VietorisHyperspace X | F.val ⊆ O} :=
        TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨O, hO, rfl⟩)
      have h2 : K ∈ Subtype.val ⁻¹' {F : VietorisHyperspace X | F.val ⊆ O} := h
      exact (h1.preimage continuous_subtypeVal).mem_nhds h2
    · have h1 : IsOpen {F : VietorisHyperspace X | (F.val ∩ O).Nonempty} :=
        TopologicalSpace.isOpen_generateFrom_of_mem (Or.inr ⟨O, hO, rfl⟩)
      have h2 : K ∈ Subtype.val ⁻¹' {F : VietorisHyperspace X | (F.val ∩ O).Nonempty} := h
      exact (h1.preimage continuous_subtypeVal).mem_nhds h2
  filter_upwards [ht (Tournament.least_near hD K.property hU (hs K) (hl K) hKU)] with K' h
  exact h K'.property K'.val.property.2 _ (hs K') (hl K')

end TopologyByExample.OpenProblems.Resolved.CompactSelection
