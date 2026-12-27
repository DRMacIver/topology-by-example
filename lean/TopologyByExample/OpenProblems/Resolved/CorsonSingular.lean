/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CorsonClub

/-!
# Compacta with a dense set of singular size which split over the Corson compacta

Let `X` be a compact Hausdorff space which splits over the Corson compacta. For a family of at most
`κ` sets `T j`, each of size at least `κ ≥ ℵ₁`, we construct models `N j` with `#(N j) ≤ #(T j)`,
such that inclusions `T j ⊆ T j'` and unions of the sets `T j` are respected. The construction has
`ω₁` steps. In each step the set constructed so far for `j'` is enumerated by `T j'`, and the part
of this enumeration on `T j ∩ T j'` is added to the set for `j`. This is applied to initial segments
of a well-order given by a small cofinal set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.CorsonGluing

open Models CorsonSplitting ClosingOff

/-- Countable subsets of a well-order of type `ω₁` are bounded. -/
private theorem exists_bound_omegaOne :
    ∃ (Ω : Type) (_ : LinearOrder Ω) (_ : WellFoundedLT Ω), #Ω = ℵ₁ ∧
      ∀ a : ℕ → Ω, ∃ b, ∀ n, a n < b := by
  refine ⟨(ℵ₁ : Cardinal.{0}).ord.ToType, inferInstance, inferInstance, by simp, fun a ↦ ?_⟩
  by_contra hcon
  push Not at hcon
  have h1 : (univ : Set (ℵ₁ : Cardinal.{0}).ord.ToType) ⊆ ⋃ n, Iic (a n) := fun b _ ↦
    mem_iUnion.2 (hcon b)
  have h2 (n : ℕ) : (Iic (a n)).Countable := by
    rw [← insert_Iio]
    refine Countable.insert _ (le_aleph0_iff_set_countable.1 ?_)
    rw [← Order.lt_succ_iff, succ_aleph0]
    simpa using mk_Iio_lt (a n) (by simp)
  have h3 := le_aleph0_iff_set_countable.2 ((countable_iUnion h2).mono h1)
  rw [mk_univ, mk_ord_toType] at h3
  exact absurd h3 (not_le.2 (aleph0_lt_aleph_one))

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

omit [CompactSpace X] [T2Space X] in
private theorem mk_pts_le (A : Set (X ⊕ C(X, ℝ))) : #(pts A) ≤ #A :=
  mk_le_of_injective (f := fun x : pts A ↦ (⟨Sum.inl x.val, x.property⟩ : A)) fun _ _ hxy ↦
    Subtype.ext (Sum.inl_injective (congrArg Subtype.val hxy))

/-- Models which respect inclusions and unions of index sets. -/
theorem exists_models (h : Splits X) {Λ J : Type} (T : J → Set Λ) {κ : Cardinal.{0}}
    (hκ : ℵ₁ ≤ κ) (hJ : #J ≤ κ) (hT : ∀ j, κ ≤ #(T j)) (c : Λ → X ⊕ C(X, ℝ)) :
    ∃ N : J → Set (X ⊕ C(X, ℝ)), (∀ j, IsModel (N j)) ∧ (∀ j, #(N j) ≤ #(T j)) ∧
      (∀ j, c '' T j ⊆ N j) ∧ (∀ j j', T j ⊆ T j' → N j ⊆ N j') ∧
      ∀ j (J' : Set J), T j ⊆ ⋃ j' ∈ J', T j' → N j ⊆ ⋃ j' ∈ J', N j' := by
  classical
  obtain ⟨Ω, _, _, hΩ, hΩb⟩ := exists_bound_omegaOne
  have hΩne : Nonempty Ω := mk_ne_zero_iff.1 (by rw [hΩ]; exact (aleph_pos 1).ne')
  have hlt (ξ : Ω) : ∃ ξ', ξ < ξ' := by
    obtain ⟨b, hb⟩ := hΩb fun _ ↦ ξ
    exact ⟨b, hb 0⟩
  have hω (j) : ℵ₀ ≤ #(T j) := (aleph0_lt_aleph_one.le.trans hκ).trans (hT j)
  choose sep hsepc hsep using h.exists_separating
  have henum (j : J) (A : Set (X ⊕ C(X, ℝ))) :
      ∃ e : Λ → X ⊕ C(X, ℝ), #A ≤ #(T j) → A ⊆ e '' T j := by
    by_cases hA : #A ≤ #(T j)
    · obtain ⟨φ⟩ := hA
      refine ⟨fun t ↦ if ht : ∃ a, (φ a).val = t then ht.choose.val else c t, fun _ a ha ↦ ?_⟩
      refine ⟨φ ⟨a, ha⟩, (φ ⟨a, ha⟩).property, ?_⟩
      have hex : ∃ a', (φ a').val = (φ ⟨a, ha⟩).val := ⟨_, rfl⟩
      change (if ht : _ then _ else _) = a
      rw [dite_eq_left hex]
      exact congrArg Subtype.val (φ.injective (Subtype.ext hex.choose_spec))
    · exact ⟨c, fun h' ↦ absurd h' hA⟩
  choose enum henum using henum
  let sec (M : Set (J × (X ⊕ C(X, ℝ)))) (j : J) : Set (X ⊕ C(X, ℝ)) := {s | (j, s) ∈ M}
  let F (M : Set (J × (X ⊕ C(X, ℝ)))) (j : J) : Set (X ⊕ C(X, ℝ)) :=
    hull op ((sec M j ∪ c '' T j) ∪ (Sum.inr '' sep (pts (sec M j)) ∪
      ⋃ j', enum j' (sec M j') '' (T j ∩ T j')))
  obtain ⟨P, hP⟩ := exists_rec_iUnion fun (_ : Ω) M ↦ {p | p.2 ∈ F M p.1}
  let M (ξ : Ω) (j : J) : Set (X ⊕ C(X, ℝ)) := ⋃ η ∈ Iio ξ, sec (P η) j
  have hsecM (ξ j) : sec (⋃ η ∈ Iio ξ, P η) j = M ξ j := by
    ext s
    simp only [sec, M, mem_iUnion, mem_ofPred_eq]
  have hPF (ξ j) : sec (P ξ) j = hull op ((M ξ j ∪ c '' T j) ∪ (Sum.inr '' sep (pts (M ξ j)) ∪
      ⋃ j', enum j' (M ξ j') '' (T j ∩ T j'))) := by
    have h1 : sec (P ξ) j = F (⋃ η ∈ Iio ξ, P η) j := by
      ext s
      change (j, s) ∈ P ξ ↔ _
      rw [hP ξ]
      rfl
    rw [h1]
    simp only [F, hsecM]
  have hsub (ξ j) : (M ξ j ∪ c '' T j) ∪ (Sum.inr '' sep (pts (M ξ j)) ∪
      ⋃ j', enum j' (M ξ j') '' (T j ∩ T j')) ⊆ sec (P ξ) j := by
    rw [hPF]
    exact subset_hull _
  have hPM {η ξ : Ω} (hηξ : η < ξ) (j) : sec (P η) j ⊆ M ξ j := fun s hs ↦
    mem_iUnion₂.2 ⟨η, hηξ, hs⟩
  have hmono (j) : Monotone fun ξ ↦ sec (P ξ) j := fun η ξ hηξ ↦ by
    rcases hηξ.eq_or_lt with rfl | hηξ
    · exact Subset.rfl
    · exact (hPM hηξ j).trans ((subset_union_left.trans subset_union_left).trans (hsub ξ j))
  have hsize (ξ : Ω) : ∀ j, #(sec (P ξ) j) ≤ #(T j) := by
    induction ξ using WellFoundedLT.induction with
    | ind ξ ih =>
      intro j
      have hM (i) : #(M ξ i) ≤ #(T i) := by
        have h1 : M ξ i = ⋃ η : Iio ξ, sec (P η) i := biUnion_eq_iUnion _ _
        rw [h1]
        refine (mk_iUnion_le _).trans (mul_le_of_le (hω i) ?_ (ciSup_le' fun η ↦ ih η η.property i))
        exact ((mk_set_le _).trans hΩ.le).trans (hκ.trans (hT i))
      rw [hPF]
      refine (mk_hull_le countable_op _).trans (max_le ?_ (hω j))
      refine (mk_union_le _ _).trans (add_le_of_le (hω j) ((mk_union_le _ _).trans
        (add_le_of_le (hω j) (hM j) mk_image_le)) ((mk_union_le _ _).trans
          (add_le_of_le (hω j) (mk_image_le.trans ((hsepc _).trans
            (max_le ((mk_pts_le _).trans (hM j)) (hω j)))) ?_)))
      refine (mk_iUnion_le _).trans (mul_le_of_le (hω j) (hJ.trans (hT j)) (ciSup_le' fun j' ↦ ?_))
      exact mk_image_le.trans (mk_le_mk_of_subset inter_subset_left)
  have hMsize (ξ j) : #(M ξ j) ≤ #(T j) := by
    refine (mk_le_mk_of_subset ?_).trans (hsize ξ j)
    exact (subset_union_left.trans subset_union_left).trans (hsub ξ j)
  have hkey (j : J) (s : X ⊕ C(X, ℝ)) (hs : s ∈ ⋃ ξ, sec (P ξ) j) :
      ∃ t ∈ T j, ∀ j', t ∈ T j' → s ∈ ⋃ ξ, sec (P ξ) j' := by
    obtain ⟨ξ, hξ⟩ := mem_iUnion.1 hs
    obtain ⟨ξ', hξ'⟩ := hlt ξ
    obtain ⟨t, ht, hts⟩ := henum j _ (hMsize ξ' j) (hPM hξ' j hξ)
    exact ⟨t, ht, fun j' ht' ↦ mem_iUnion.2 ⟨ξ', hsub ξ' j'
      (Or.inr (Or.inr (mem_iUnion.2 ⟨j, t, ⟨ht', ht⟩, hts⟩)))⟩⟩
  refine ⟨fun j ↦ ⋃ ξ, sec (P ξ) j, fun j ↦ ⟨?_, ?_⟩, fun j ↦ ?_, fun j ↦ ?_,
    fun j j' hjj' s hs ↦ ?_, fun j J' hJ' s hs ↦ ?_⟩
  · refine closed_iUnion (fun ξ ↦ ?_) (hmono j).directed_le
    rw [hPF]
    exact closed_hull _
  · have hseq (x) (hx : x ∈ closure (pts (⋃ ξ, sec (P ξ) j))) :
        ∃ ξ, ∀ ξ' ≥ ξ, x ∈ closure (pts (M ξ' j)) := by
      obtain ⟨a, ha, hax⟩ := h.exists_seq hx
      choose b hb using fun n ↦ mem_iUnion.1 (ha n)
      obtain ⟨ξ, hξ⟩ := hΩb b
      exact ⟨ξ, fun ξ' hξ' ↦ mem_closure_of_tendsto hax (Eventually.of_forall fun n ↦
        hPM ((hξ n).trans_le hξ') j (hb n))⟩
    intro x hx y hy hxy
    obtain ⟨ξ, hξ⟩ := hseq x hx
    obtain ⟨η, hη⟩ := hseq y hy
    refine hsep _ x (hξ _ (le_max_left ξ η)) y (hη _ (le_max_right ξ η)) fun g hg ↦ hxy g ?_
    exact mem_iUnion.2 ⟨max ξ η, hsub _ j (Or.inr (Or.inl (mem_image_of_mem _ hg)))⟩
  · refine (mk_iUnion_le _).trans (mul_le_of_le (hω j) ?_ (ciSup_le' fun ξ ↦ hsize ξ j))
    exact hΩ.le.trans (hκ.trans (hT j))
  · obtain ⟨ξ⟩ := hΩne
    exact ((subset_union_right.trans subset_union_left).trans (hsub ξ j)).trans
      (subset_iUnion (fun ξ ↦ sec (P ξ) j) ξ)
  · obtain ⟨t, ht, htj⟩ := hkey j s hs
    exact htj j' (hjj' ht)
  · obtain ⟨t, ht, htj⟩ := hkey j s hs
    obtain ⟨j', hj', ht'⟩ := mem_iUnion₂.1 (hJ' ht)
    exact mem_iUnion₂.2 ⟨j', hj', htj j' ht'⟩

/-- The singular case. -/
theorem hasFamily_of_singular (h : Splits X) {Λ : Type} [LinearOrder Λ] [WellFoundedLT Λ]
    (hω : ℵ₀ < #Λ) (hI : ∀ i : Λ, #(Iio i) < #Λ) {S : Set Λ} (hS : #S < #Λ)
    (hcof : ∀ b, ∃ s ∈ S, b ≤ s) (d : Λ → X) (hd : DenseRange d)
    (IH : ∀ A : Set X, #A < #Λ → HasFamily (closure A)) : HasFamily (univ : Set X) := by
  classical
  have hIic (i : Λ) : #(Iic i) < #Λ := by
    rw [← insert_Iio]
    exact (mk_insert_le).trans_lt (add_lt_of_lt hω.le (hI i) (one_lt_aleph0.trans hω))
  have h1 : ℵ₁ < #Λ := by
    have h2 : ℵ₁ ≤ #Λ := by
      rw [← succ_aleph0]
      exact Order.succ_le_of_lt hω
    refine h2.lt_of_ne fun h3 ↦ ?_
    have hc (c : Cardinal.{0}) (hc : c < #Λ) : c ≤ ℵ₀ := by
      rwa [← h3, ← succ_aleph0, Order.lt_succ_iff] at hc
    have h4 : (univ : Set Λ) ⊆ ⋃ s ∈ S, Iic s := fun b _ ↦ by
      obtain ⟨s, hs, hbs⟩ := hcof b
      exact mem_iUnion₂.2 ⟨s, hs, hbs⟩
    have h5 : (univ : Set Λ).Countable := Countable.mono h4
      ((le_aleph0_iff_set_countable.1 (hc _ hS)).biUnion fun s _ ↦
        le_aleph0_iff_set_countable.1 (hc _ (hIic s)))
    have h6 := le_aleph0_iff_set_countable.2 h5
    rw [mk_univ] at h6
    exact absurd h6 (not_le.2 hω)
  let κ := max #S ℵ₁
  have hκ : κ < #Λ := max_lt hS h1
  have hκω : ℵ₀ ≤ κ := aleph0_lt_aleph_one.le.trans (le_max_right _ _)
  obtain ⟨T₀, hT₀⟩ := le_mk_iff_exists_set.1 hκ.le
  obtain ⟨G, hGc, hG⟩ := h.exists_separating (range d)
  have hGc' : #G ≤ #Λ := hGc.trans (max_le mk_range_le hω.le)
  obtain ⟨g⟩ := hGc'
  have hΛ : Nonempty Λ := mk_ne_zero_iff.1 (aleph0_pos.trans hω).ne'
  obtain ⟨p⟩ : Nonempty (Λ ≃ Λ ⊕ Λ) := Cardinal.eq.1 (by simp [add_eq_self hω.le])
  let c : Λ → X ⊕ C(X, ℝ) := fun t ↦ Sum.elim (fun i ↦ Sum.inl (d i))
    (fun i ↦ if hi : ∃ a, g a = i then Sum.inr hi.choose.val else Sum.inl (d i)) (p t)
  have hcd (i : Λ) : ∃ t, c t = Sum.inl (d i) := ⟨p.symm (Sum.inl i), by simp [c]⟩
  have hcg (a : G) : ∃ t, c t = Sum.inr a.val := by
    refine ⟨p.symm (Sum.inr (g a)), ?_⟩
    have hex : ∃ a', g a' = g a := ⟨a, rfl⟩
    simp only [c, Equiv.apply_symm_apply, Sum.elim_inr, dite_eq_left hex]
    rw [g.injective hex.choose_spec]
  let T : Option (S ⊕ S) → Set Λ := fun j ↦ T₀ ∪ j.elim ∅
    (Sum.elim (fun s ↦ ⋃ s' : Iio s, Iic s'.val.val) fun s ↦ Iic s.val)
  have hTL (s : S) : T (some (Sum.inl s)) ⊆ T₀ ∪ Iic s.val :=
    union_subset_union_right _ (iUnion_subset fun s' ↦ Iic_subset_Iic.2 (le_of_lt s'.property))
  have hTlt (j) : #(T j) < #Λ := by
    have h2 (s : S) : #(T₀ ∪ Iic s.val : Set Λ) < #Λ :=
      (mk_union_le _ _).trans_lt (add_lt_of_lt hω.le (hT₀.trans_lt hκ) (hIic s))
    rcases j with _ | s | s
    · simpa [T, hT₀] using hκ
    · exact (mk_le_mk_of_subset (hTL s)).trans_lt (h2 s)
    · exact h2 s
  obtain ⟨N, hNm, hNs, hNc, hNmono, hNU⟩ := exists_models h T (κ := κ) (le_max_right _ _) (by
      have h2 : #S ≤ κ := le_max_left _ _
      rw [mk_option, mk_sum, lift_id]
      exact add_le_of_le hκω (add_le_of_le hκω h2 h2) (one_lt_aleph0.le.trans hκω))
    (fun j ↦ hT₀.ge.trans (mk_le_mk_of_subset subset_union_left)) c
  have hall (t : Λ) : ∃ s : S, c t ∈ N (some (Sum.inr s)) := by
    obtain ⟨s, hs, hts⟩ := hcof t
    exact ⟨⟨s, hs⟩, hNc _ (mem_image_of_mem c (Or.inr hts))⟩
  have hNlt (j) : #(pts (N j)) < #Λ := ((mk_pts_le _).trans (hNs j)).trans_lt (hTlt j)
  let C : Chain X := {
    I := S
    Z := N none
    L := fun s ↦ N (some (Sum.inl s))
    R := fun s ↦ N (some (Sum.inr s))
    model_Z := hNm _
    model_L := fun _ ↦ hNm _
    model_R := fun _ ↦ hNm _
    Z_subset_L := fun s ↦ hNmono _ _ (union_subset_union_right _ (empty_subset _))
    L_subset_R := fun s ↦ hNmono _ _ (hTL s)
    R_subset_L := fun {j i} hji ↦ hNmono _ _ (union_subset_union_right _
      (subset_iUnion (fun s' : Iio i ↦ Iic s'.val.val) ⟨j, hji⟩))
    mem_L := by
      intro i s hs
      have h2 := hNU (some (Sum.inl i)) (insert none ((fun s ↦ some (Sum.inr s)) '' Iio i)) (by
        rintro t (ht | ht)
        · exact mem_iUnion₂.2 ⟨none, mem_insert _ _, Or.inl ht⟩
        · obtain ⟨s', hs'⟩ := mem_iUnion.1 ht
          exact mem_iUnion₂.2 ⟨_, mem_insert_of_mem _ (mem_image_of_mem _ s'.property),
            Or.inr hs'⟩) hs
      obtain ⟨j, hj, hsj⟩ := mem_iUnion₂.1 h2
      rcases hj with rfl | ⟨s', hs', rfl⟩
      · exact Or.inl hsj
      · exact Or.inr ⟨s', hs', hsj⟩
    dense := by
      intro x
      refine closure_mono (Subset.trans ?_ subset_union_right) (hd x)
      rintro _ ⟨i, rfl⟩
      obtain ⟨t, ht⟩ := hcd i
      obtain ⟨s, hs⟩ := hall t
      exact mem_iUnion.2 ⟨s, show Sum.inl (d i) ∈ _ from ht ▸ hs⟩
    separates := by
      intro x y _ hxy
      refine hG x (hd x) y (hd y) fun a ha ↦ ?_
      obtain ⟨t, ht⟩ := hcg ⟨a, ha⟩
      obtain ⟨s, hs⟩ := hall t
      exact hxy s a (show Sum.inr a ∈ _ from ht ▸ hs) }
  exact C.hasFamily (fun A x hx ↦ h.exists_seq hx) (IH _ (hNlt _)) fun s ↦ IH _ (hNlt _)

end TopologyByExample.OpenProblems.Resolved.CorsonGluing

end
